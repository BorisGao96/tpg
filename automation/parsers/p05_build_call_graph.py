#!/usr/bin/env python3
"""P05-001: static call graph construction from the frozen disassembly DB v1.2.

Three-class edge model (checkpoint P05 plan, per DB v1.2 call_edge_semantics):
 - DETERMINED  : kind=CALL_DIRECT (target_resolution=DIRECT, to_fn non-null).
                 CALL_DIRECT targets that are Ghidra thunks are followed through
                 their outgoing jump edges (bounded depth) to the final target;
                 the chain is recorded per edge. Thunk hops never create edges
                 of their own.
 - CANDIDATE   : kind=CALL_COMPUTED (Ghidra COMPUTED_CALL reference; candidate
                 even though Ghidra resolved a static target) plus the
                 JUMP_INDIRECT inventory (computed jump tables; no call edges).
 - UNRESOLVED  : kind=CALL_INDIRECT (to=null; never promoted to fact here).

Outputs (analysis/modules/):
 - call_graph_determined.jsonl.gz   determined edges, package/category annotated
 - call_graph_candidate.jsonl.gz    candidate edges (to_fn kept as CANDIDATE)
 - function_degree_stats.jsonl.gz   per-master-function determined in/out degree
 - business_call_graph.json         704 business functions + intra-business edges
 - package_call_matrix.json         package-level determined coupling matrix
 - indirect_call_inventory.json     candidate/unresolved/jump-indirect inventory
 - p05_call_graph_stats.json        counts cross-checkable against db_metadata

Input pinning (P03/P04 convention): binary == manifest == expected constant,
function_master == db_metadata.input_pins (frozen DB v1.2), db_version == v1.2.
Any mismatch aborts before writing anything.
"""
import csv
import gzip
import hashlib
import json
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
BINARY = ROOT / "original/app"
MANIFEST = ROOT / "config/project_manifest.json"
DB = ROOT / "analysis/disassembly/db"
MASTER = ROOT / "tracking/csv/function_master.csv"
OUT = ROOT / "analysis/modules"

EXPECTED_BIN_SHA256 = "774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
REQUIRED_DB_VERSION = "v1.2"
THUNK_CHAIN_DEPTH = 6

BIZ = "PROJECT_BUSINESS"


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def check_pins() -> dict:
    bin_sha = sha256_file(BINARY)
    if bin_sha != EXPECTED_BIN_SHA256:
        raise SystemExit(f"FATAL: original/app sha256 {bin_sha} != expected")
    manifest = json.loads(MANIFEST.read_text())
    if manifest["binary_id"] != "sha256:" + bin_sha:
        raise SystemExit("FATAL: manifest.binary_id mismatch")
    asset = next(a for a in manifest["original_assets"] if a["name"] == "app")
    if asset["sha256"] != bin_sha:
        raise SystemExit("FATAL: manifest original_assets[app].sha256 mismatch")
    meta = json.loads((DB / "db_metadata.json").read_text())
    if meta["db_version"] != REQUIRED_DB_VERSION:
        raise SystemExit(f"FATAL: db_version {meta['db_version']} != {REQUIRED_DB_VERSION}")
    master_sha = sha256_file(MASTER)
    if master_sha != meta["input_pins"]["function_master_sha256"]:
        raise SystemExit("FATAL: function_master != DB v1.2 input pin (ART-P02-001)")
    # R3 (external audit S-20261125-009): pin every consumed frozen-DB file
    # against its artifact_registry registration, so a silently swapped file
    # cannot pass just because row counts still match the metadata.
    registry = {}
    with open(ROOT / "tracking/csv/artifact_registry.csv", newline="",
              encoding="utf-8") as f:
        for row in csv.DictReader(f):
            registry[row["artifact_id"]] = row
    consumed = [(DB / "call_edges.jsonl.gz", "ART-P04-009"),
                (DB / "jump_edges.jsonl.gz", "ART-P04-017"),
                (DB / "functions_ghidra.jsonl", "ART-P04-007")]
    for path, aid in consumed:
        reg = registry.get(aid)
        if reg is None or reg["file_path"] != str(path.relative_to(ROOT)):
            raise SystemExit(f"FATAL: {aid} not registered for {path.name}")
        if sha256_file(path) != reg["sha256"]:
            raise SystemExit(f"FATAL: DB file {path.name} != registered {aid} sha256")
    print("input pins OK: binary==manifest==expected; function_master==DB v1.2 pin; "
          "db_version==v1.2; DB files==ART-P04-009/017/007", flush=True)
    return {"binary_sha256": bin_sha, "db_metadata": meta}


def load_master():
    """entry VA -> master record; plus category/package lookups."""
    by_entry = {}
    with open(MASTER, newline="", encoding="utf-8") as f:
        for row in csv.DictReader(f):
            by_entry[row["entry_address"]] = {
                "function_id": row["function_id"],
                "name": row["function_name"],
                "package": row["package_path"],
                "category": row["code_category"],
            }
    return by_entry


def load_ghidra_functions():
    funcs = {}
    with open(DB / "functions_ghidra.jsonl", encoding="utf-8") as f:
        for line in f:
            d = json.loads(line)
            funcs[d["entry_va"]] = d
    return funcs


def load_thunk_jump_map(thunk_entries):
    """thunk entry -> list of jump targets (from jump_edges rows whose source
    function is the thunk). Only JUMP_DIRECT/JUMP_INDIRECT of thunks are kept."""
    want = set(thunk_entries)
    m = defaultdict(list)
    with gzip.open(DB / "jump_edges.jsonl.gz", "rt", encoding="utf-8") as f:
        for line in f:
            d = json.loads(line)
            src = d["from"]
            if src in want:
                m[src].append(d)
    return m


def resolve_thunk(entry, thunk_jumps, ghidra_funcs, depth=0):
    """Follow thunk jump edges to a final target.
    Returns (final_va or None, chain, status) where status in
    INTERNAL / EXTERNAL / GOT_INDIRECT / NONE / DEPTH / AMBIGUOUS.
    R3 (external audit S-20261125-009): if the thunk's jump edges carry more
    than one DISTINCT target, no target is silently chosen - the edge is
    recorded with status AMBIGUOUS instead."""
    if depth > THUNK_CHAIN_DEPTH:
        return None, [entry], "DEPTH"
    edges = thunk_jumps.get(entry, [])
    if not edges:
        return None, [entry], "NONE"
    distinct = {(bool(e.get("to_external")), e.get("to_fn") or e.get("to"))
                for e in edges}
    if len(distinct) > 1:
        return None, [entry], "AMBIGUOUS"
    chain = [entry]
    for e in edges:
        if e.get("to_external"):
            return None, chain + [e.get("to")], "EXTERNAL"
        to = e.get("to_fn") or e.get("to")
        if to is None:
            return None, chain, "GOT_INDIRECT"
        if to in thunk_jumps:  # chain through another thunk
            fin, sub, st = resolve_thunk(to, thunk_jumps, ghidra_funcs, depth + 1)
            return fin, chain + sub, st
        return to, chain + [to], "INTERNAL"
    return None, chain, "NONE"


def annotate(entry, master, ghidra_funcs):
    """master annotation for an address (function entry or external object)."""
    m = master.get(entry)
    if m:
        return {"to_function_id": m["function_id"], "to_package": m["package"],
                "to_category": m["category"], "to_name": m["name"], "to_master": True}
    g = ghidra_funcs.get(entry)
    if g is not None:
        if g.get("is_external"):
            return {"to_function_id": None, "to_package": None, "to_category": "EXTERNAL_SYMBOL",
                    "to_name": g["name"], "to_master": False}
        return {"to_function_id": None, "to_package": None, "to_category": "GHIDRA_EXTRA",
                "to_name": g["name"], "to_master": False}
    return {"to_function_id": None, "to_package": None, "to_category": "UNMAPPED",
            "to_name": None, "to_master": False}


def main():
    pins = check_pins()
    OUT.mkdir(parents=True, exist_ok=True)

    master = load_master()
    ghidra_funcs = load_ghidra_functions()
    thunk_entries = {va for va, d in ghidra_funcs.items() if d.get("is_thunk")}
    thunk_jumps = load_thunk_jump_map(thunk_entries)
    print(f"master={len(master)} ghidra={len(ghidra_funcs)} thunks={len(thunk_entries)}", flush=True)

    counts = Counter()
    thunk_resolutions = Counter()
    package_edges = Counter()          # (from_pkg_cat, to_pkg_cat_or_EXT) -> n
    biz_biz_edges = []                 # business -> business determined
    candidate_targets = Counter()      # from_cat -> to_cat candidate
    indirect_from = Counter()          # from_package for CALL_INDIRECT
    jump_indirect = []                 # JUMP_INDIRECT inventory
    candidate_rows = []

    deg_out = defaultdict(set)         # function_id -> set(determined callee ids)
    deg_in = defaultdict(set)

    det_path = OUT / "call_graph_determined.jsonl.gz"
    cand_path = OUT / "call_graph_candidate.jsonl.gz"

    with gzip.open(DB / "call_edges.jsonl.gz", "rt", encoding="utf-8") as fin, \
         gzip.open(det_path, "wt", encoding="utf-8") as fdet, \
         gzip.open(cand_path, "wt", encoding="utf-8") as fcand:
        for line in fin:
            d = json.loads(line)
            counts[d["kind"]] += 1
            fm = master.get(d["from"])
            from_pkg = fm["package"] if fm else None
            from_cat = fm["category"] if fm else "GHIDRA_EXTRA"
            from_fid = fm["function_id"] if fm else None

            if d["kind"] == "CALL_DIRECT":
                to = d["to_fn"]
                chain = None
                if to in thunk_entries:
                    fin_va, chain, status = resolve_thunk(to, thunk_jumps, ghidra_funcs)
                    thunk_resolutions[status] += 1
                    ann0 = {"to_callsite_target": d["to_fn"], "thunk_chain": chain,
                            "thunk_status": status, "edge_class": "DETERMINED_THUNK",
                            "target_index": d["target_index"]}
                    if fin_va is not None:
                        # R4 (2nd external audit): resolved thunk rows carry the
                        # same resolution metadata as unresolved ones; earlier
                        # v1/v2 rows here silently dropped thunk_status /
                        # to_callsite_target / the DETERMINED_THUNK class.
                        to = fin_va
                        ann = annotate(to, master, ghidra_funcs)
                        rec = {"callsite_id": d["callsite_id"], "at": d["at"],
                               "from": d["from"], "from_function_id": from_fid,
                               "from_package": from_pkg, "from_category": from_cat,
                               **ann0, "to": to, **ann}
                        fdet.write(json.dumps(rec, ensure_ascii=False) + "\n")
                    else:
                        ann = {"to_function_id": None, "to_package": None,
                               "to_category": f"THUNK_{status}", "to_name":
                               ghidra_funcs.get(d["to_fn"], {}).get("name"), "to_master": False}
                        rec = {"callsite_id": d["callsite_id"], "at": d["at"],
                               "from": d["from"], "from_function_id": from_fid,
                               "from_package": from_pkg, "from_category": from_cat,
                               **ann0, **ann}
                        fdet.write(json.dumps(rec, ensure_ascii=False) + "\n")
                    if from_fid and fin_va is not None:
                        to_ann = annotate(fin_va, master, ghidra_funcs)
                        pk = to_ann["to_category"]
                        if to_ann["to_master"]:
                            pk = to_ann["to_package"] if to_ann["to_category"] == BIZ else to_ann["to_category"]
                        package_edges[(from_cat if from_cat != BIZ else from_pkg, pk)] += 1
                        if from_cat == BIZ and to_ann["to_master"] and to_ann["to_category"] == BIZ:
                            biz_biz_edges.append({"from": from_fid, "to": to_ann["to_function_id"],
                                                  "at": d["at"], "from_pkg": from_pkg,
                                                  "to_pkg": to_ann["to_package"]})
                        if from_fid and to_ann["to_master"]:
                            deg_out[from_fid].add(to_ann["to_function_id"])
                            deg_in[to_ann["to_function_id"]].add(from_fid)
                    continue
                ann = annotate(to, master, ghidra_funcs)
                rec = {"callsite_id": d["callsite_id"], "at": d["at"], "from": d["from"],
                       "from_function_id": from_fid, "from_package": from_pkg,
                       "from_category": from_cat, "to": to,
                       "edge_class": "DETERMINED", "target_index": d["target_index"], **ann}
                fdet.write(json.dumps(rec, ensure_ascii=False) + "\n")
                if from_fid and ann["to_master"]:
                    deg_out[from_fid].add(ann["to_function_id"])
                    deg_in[ann["to_function_id"]].add(from_fid)
                pk = ann["to_category"]
                if ann["to_master"]:
                    pk = ann["to_package"] if ann["to_category"] == BIZ else ann["to_category"]
                package_edges[(from_cat if from_cat != BIZ else from_pkg, pk)] += 1
                if from_cat == BIZ and ann["to_master"] and ann["to_category"] == BIZ:
                    biz_biz_edges.append({"from": from_fid, "to": ann["to_function_id"],
                                          "at": d["at"], "from_pkg": from_pkg,
                                          "to_pkg": ann["to_package"]})
            elif d["kind"] == "CALL_COMPUTED":
                to = d["to_fn"]
                ann = annotate(to, master, ghidra_funcs)
                rec = {"callsite_id": d["callsite_id"], "at": d["at"], "from": d["from"],
                       "from_function_id": from_fid, "from_package": from_pkg,
                       "from_category": from_cat, "to": to,
                       "candidate_resolution": d["target_resolution"],
                       "target_index": d["target_index"], "edge_class": "CANDIDATE",
                       **ann}
                fcand.write(json.dumps(rec, ensure_ascii=False) + "\n")
                candidate_rows.append(rec)
                tpk = ann["to_package"] if ann["to_master"] and ann["to_category"] == BIZ \
                    else ann["to_category"]
                candidate_targets[(from_cat if from_cat != BIZ else from_pkg, tpk)] += 1
            else:  # CALL_INDIRECT
                indirect_from[(from_cat if from_cat != BIZ else from_pkg)] += 1
                rec = {"callsite_id": d["callsite_id"], "at": d["at"], "from": d["from"],
                       "from_function_id": from_fid, "from_package": from_pkg,
                       "from_category": from_cat, "edge_class": "UNRESOLVED"}
                fcand.write(json.dumps(rec, ensure_ascii=False) + "\n")

    with gzip.open(DB / "jump_edges.jsonl.gz", "rt", encoding="utf-8") as f:
        for line in f:
            d = json.loads(line)
            if d["kind"] == "JUMP_INDIRECT":
                fm = master.get(d["from"])
                jump_indirect.append({"from": d["from"], "at": d["at"],
                                      "from_function_id": fm["function_id"] if fm else None,
                                      "from_package": fm["package"] if fm else None,
                                      "from_category": fm["category"] if fm else "GHIDRA_EXTRA",
                                      "operand": d.get("operand")})

    # function degree stats (determined edges only, in-binary targets)
    deg_path = OUT / "function_degree_stats.jsonl.gz"
    with open(MASTER, newline="", encoding="utf-8") as f, \
         gzip.open(deg_path, "wt", encoding="utf-8") as fout:
        for row in csv.DictReader(f):
            fid = row["function_id"]
            rec = {"function_id": fid, "package": row["package_path"],
                   "category": row["code_category"],
                   "caller_count_determined": len(deg_in.get(fid, ())),
                   "callee_count_determined": len(deg_out.get(fid, ()))}
            fout.write(json.dumps(rec, ensure_ascii=False) + "\n")

    # business-only call graph
    biz_nodes = [{"function_id": r["function_id"], "name": r["function_name"],
                  "package": r["package_path"], "entry": r["entry_address"],
                  "source_file": r["source_file"],
                  "caller_count_determined": len(deg_in.get(r["function_id"], ())),
                  "callee_count_determined": len(deg_out.get(r["function_id"], ()))}
                 for r in csv.DictReader(open(MASTER, newline="", encoding="utf-8"))
                 if r["code_category"] == BIZ]
    business_graph = {
        "generated_at": "2026-11-25",
        "binary_id": "sha256:" + pins["binary_sha256"],
        "input": "disassembly DB v1.2 (frozen, ART-P04-009 v3)",
        "edge_class": "DETERMINED only (kind=CALL_DIRECT, PLT thunk chains resolved)",
        "node_count": len(biz_nodes),
        "edge_count": len(biz_biz_edges),
        "nodes": biz_nodes,
        "edges": biz_biz_edges,
    }
    (OUT / "business_call_graph.json").write_text(
        json.dumps(business_graph, ensure_ascii=False, indent=1))

    # package call matrix
    matrix = {
        "binary_id": "sha256:" + pins["binary_sha256"],
        "input": "disassembly DB v1.2 (frozen)",
        "edge_class": "DETERMINED only",
        "note": "business packages appear by package path; other targets bucketed by category",
        "edges": [{"from": a, "to": b, "determined_callsite_count": n}
                  for (a, b), n in sorted(package_edges.items(), key=lambda kv: -kv[1])],
    }
    (OUT / "package_call_matrix.json").write_text(
        json.dumps(matrix, ensure_ascii=False, indent=1))

    # indirect call inventory
    cand_by = defaultdict(list)
    for r in candidate_rows:
        cand_by[r["from_category"] if r["from_category"] != BIZ else r["from_package"]].append(r)
    inventory = {
        "binary_id": "sha256:" + pins["binary_sha256"],
        "input": "disassembly DB v1.2 (frozen)",
        "candidate_edges": {
            "count": len(candidate_rows),
            "note": "CALL_COMPUTED (Ghidra COMPUTED_CALL); targets are CANDIDATES, not facts",
            "from_bucket_to_target": [{"from": a, "to": b, "count": n} for (a, b), n in
                                      sorted(candidate_targets.items(), key=lambda kv: -kv[1])],
            "per_from_bucket": {k: len(v) for k, v in
                                sorted(cand_by.items(), key=lambda kv: -len(kv[1]))},
        },
        "unresolved_callsites": {
            "count": counts["CALL_INDIRECT"],
            "per_from_bucket": {k: v for k, v in
                                sorted(indirect_from.items(), key=lambda kv: -kv[1])},
            "note": "CALL_INDIRECT to=null; never usable as determined facts",
        },
        "jump_indirect": {
            "count": len(jump_indirect),
            "rows": jump_indirect,
            "note": "COMPUTED_JUMP inventory; switch-table style dispatch, no call edges",
        },
    }
    (OUT / "indirect_call_inventory.json").write_text(
        json.dumps(inventory, ensure_ascii=False, indent=1))

    # stats cross-check file
    stats = {
        "binary_id": "sha256:" + pins["binary_sha256"],
        "input_db": "DB v1.2 (frozen @ fd10521)",
        "db_metadata_counts": pins["db_metadata"]["row_counts"]["call_stats"],
        "observed": {
            "CALL_DIRECT": counts["CALL_DIRECT"],
            "CALL_COMPUTED": counts["CALL_COMPUTED"],
            "CALL_INDIRECT": counts["CALL_INDIRECT"],
            "total": sum(counts.values()),
            "thunks_flagged": len(thunk_entries),
            "thunk_resolution_status": dict(thunk_resolutions),
        },
        "derived": {
            "determined_edges_written": counts["CALL_DIRECT"],
            "candidate_edges_written": counts["CALL_COMPUTED"] + counts["CALL_INDIRECT"],
            "business_nodes": len(biz_nodes),
            "business_to_business_determined_edges": len(biz_biz_edges),
            "package_matrix_pairs": len(package_edges),
            "jump_indirect_rows": len(jump_indirect),
        },
        "consistency": {
            "matches_db_metadata":
                counts["CALL_DIRECT"] == pins["db_metadata"]["row_counts"]["call_stats"]["kind_counts"]["CALL_DIRECT"]
                and counts["CALL_COMPUTED"] == pins["db_metadata"]["row_counts"]["call_stats"]["kind_counts"]["CALL_COMPUTED"]
                and counts["CALL_INDIRECT"] == pins["db_metadata"]["row_counts"]["call_stats"]["kind_counts"]["CALL_INDIRECT"],
        },
    }
    (OUT / "p05_call_graph_stats.json").write_text(json.dumps(stats, ensure_ascii=False, indent=1))

    print(json.dumps(stats["observed"], indent=1), flush=True)
    print("consistency with DB v1.2 metadata:", stats["consistency"]["matches_db_metadata"])
    if not stats["consistency"]["matches_db_metadata"]:
        raise SystemExit("FATAL: observed counts do not match DB v1.2 metadata")
    print("outputs written to", OUT, flush=True)


if __name__ == "__main__":
    main()
