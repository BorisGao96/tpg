#!/usr/bin/env python3
"""P05-003: entry-point trace and route/middleware registration evidence.

Uses the P05 determined call graph (call_graph_determined.jsonl.gz) plus the
DB v1.2 references to reconstruct:
 - the determined-callable startup tree rooted at main.main (bounded depth);
 - function-value (handler/middleware) references inside the router functions
   (setWebRouter / NewHTTPServer / main.main and its closures);
 - route registration candidates: a registration call (gin/go-lego route API)
   paired with the handler function-value DATA references that precede it in
   the same function body, plus path literals resolved via the P01 strings
   census (VA -> string).

Heuristic scope note: route pairing is an argument-window heuristic; it
provides EVIDENCE for the P05 entry explanation, not a verified routes.csv
(that formal registration belongs to P08). Every candidate keeps its
callsite/reference addresses for re-checking.

Input pinning identical to p05_build_call_graph.py; aborts before any write.
"""
import csv
import gzip
import hashlib
import json
import sys
from collections import defaultdict, deque
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
BINARY = ROOT / "original/app"
MANIFEST = ROOT / "config/project_manifest.json"
DB = ROOT / "analysis/disassembly/db"
MASTER = ROOT / "tracking/csv/function_master.csv"
STRINGS = ROOT / "analysis/elf/strings_census.txt"
OUT = ROOT / "analysis/modules"

EXPECTED_BIN_SHA256 = "774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"

BIZ = "PROJECT_BUSINESS"
SEED_FIDS = ["FUNC-0xea9700"]  # main.main
ROUTER_FIDS = ["FUNC-0xea4e00", "FUNC-0xea5420", "FUNC-0xea54c0", "FUNC-0xea55c0",
               "FUNC-0xea5520", "FUNC-0xea58a0"]  # NewHTTPServer(+func1/func1.1/option closures), setWebRouter
REG_PATTERNS = ("GET", "POST", "PUT", "DELETE", "PATCH", "HEAD", "OPTIONS", "Any",
                "Handle", "Group", "Use", "Static", "StaticFile", "NoRoute")


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def check_pins():
    bin_sha = sha256_file(BINARY)
    if bin_sha != EXPECTED_BIN_SHA256:
        raise SystemExit(f"FATAL: binary pin mismatch {bin_sha}")
    manifest = json.loads(MANIFEST.read_text())
    if manifest["binary_id"] != "sha256:" + bin_sha:
        raise SystemExit("FATAL: manifest.binary_id mismatch")
    meta = json.loads((DB / "db_metadata.json").read_text())
    if meta["db_version"] != "v1.2":
        raise SystemExit("FATAL: DB is not the frozen v1.2 baseline")
    if sha256_file(MASTER) != meta["input_pins"]["function_master_sha256"]:
        raise SystemExit("FATAL: function_master != DB v1.2 pin")
    print("input pins OK", flush=True)


def load_master():
    rows = list(csv.DictReader(open(MASTER, newline="", encoding="utf-8")))
    by_id = {r["function_id"]: r for r in rows}
    by_entry = {r["entry_address"]: r for r in rows}
    return rows, by_id, by_entry


def main():
    check_pins()
    rows, by_id, by_entry = load_master()

    # --- determined adjacency for the whole graph (from/to function ids) ---
    adj = defaultdict(list)  # fid -> [(to_fid, callsite_at)]
    with gzip.open(OUT / "call_graph_determined.jsonl.gz", "rt", encoding="utf-8") as f:
        for line in f:
            d = json.loads(line)
            if d.get("from_function_id") and d.get("to_function_id"):
                adj[d["from_function_id"]].append((d["to_function_id"], d["at"]))

    # --- startup tree BFS from main.main (determined edges, dedup, bounded) ---
    MAX_DEPTH = 7
    tree_nodes = {}
    tree_edges = []
    q = deque([(fid, 0) for fid in SEED_FIDS])
    seen = set(SEED_FIDS)
    while q:
        fid, depth = q.popleft()
        r = by_id.get(fid)
        if r is None:
            continue
        tree_nodes[fid] = {"name": r["function_name"], "package": r["package_path"],
                           "category": r["code_category"], "depth": depth}
        if depth >= MAX_DEPTH:
            continue
        for to, at in sorted(adj.get(fid, []), key=lambda x: int(x[1], 16)):
            tree_edges.append({"from": fid, "to": to, "at": at, "depth": depth + 1})
            if to not in seen:
                seen.add(to)
                q.append((to, depth + 1))

    # --- references inside router function ranges ---
    ranges = {}
    for fid in ROUTER_FIDS:
        r = by_id[fid]
        ranges[fid] = (int(r["entry_address"], 16), int(r["end_address"], 16), r["function_name"])

    strings_by_va = {}
    for line in open(STRINGS, encoding="utf-8", errors="replace"):
        parts = line.rstrip("\n").split("\t")
        if len(parts) >= 3:
            strings_by_va[parts[0]] = parts[2]

    per_fn_refs = defaultdict(list)  # fid -> ordered refs
    with gzip.open(DB / "references.jsonl.gz", "rt", encoding="utf-8") as f:
        for line in f:
            d = json.loads(line)
            a = int(d["from"], 16)
            for fid, (lo, hi, _n) in ranges.items():
                if lo <= a < hi:
                    rec = {"at": d["from"], "type": d["type"], "to": d.get("to"),
                           "to_fn": d.get("to_fn")}
                    tf = by_entry.get(d.get("to_fn") or "")
                    if tf:
                        rec["to_fn_name"] = tf["function_name"]
                        rec["to_fn_category"] = tf["code_category"]
                        rec["to_fn_package"] = tf["package_path"]
                    if d["type"] == "DATA" and d.get("to"):
                        s = strings_by_va.get(d["to"])
                        if s is not None and len(s) <= 128:
                            rec["string"] = s
                    per_fn_refs[fid].append(rec)
                    break
    for fid in per_fn_refs:
        per_fn_refs[fid].sort(key=lambda r: int(r["at"], 16))

    # --- route registration pairing heuristic ---
    route_candidates = []
    middleware_candidates = []
    for fid, refs in per_fn_refs.items():
        pending = []  # function-value DATA refs since last call
        last_call = None
        for rec in refs:
            if rec["type"] in ("DATA", "READ") and rec.get("to_fn"):
                pending.append(rec)
            elif rec["type"].startswith("UNCONDITIONAL_CALL") or rec["type"] == "COMPUTED_CALL":
                tgt_name = rec.get("to_fn_name") or ""
                tail = tgt_name.rsplit(".", 1)[-1]
                is_reg = any(tail == p or tail.startswith(p + "_") for p in REG_PATTERNS) \
                    and ("gin" in tgt_name or "router" in tgt_name.lower()
                         or "go-lego" in (rec.get("to_fn_package") or ""))
                if is_reg:
                    handlers = [p for p in pending if p.get("to_fn_category") == BIZ]
                    paths = [p["string"] for p in pending if p.get("string", "").startswith("/")]
                    route_candidates.append({
                        "router_function_id": fid,
                        "router_function": ranges[fid][2],
                        "callsite_at": rec["at"],
                        "registration_target": tgt_name,
                        "registration_target_fn": rec.get("to_fn"),
                        "path_literals": paths,
                        "handler_refs": [{"at": p["at"], "to_fn": p["to_fn"],
                                          "to_fn_name": p.get("to_fn_name"),
                                          "to_fn_package": p.get("to_fn_package")}
                                         for p in handlers],
                    })
                biz_pending = [p for p in pending if p.get("to_fn_category") == BIZ]
                if biz_pending:
                    middleware_candidates.append({
                        "router_function_id": fid,
                        "callsite_at": rec["at"],
                        "called": tgt_name or rec.get("to_fn") or rec.get("to"),
                        "business_fnval_refs": [{"at": p["at"], "to_fn": p["to_fn"],
                                                 "to_fn_name": p.get("to_fn_name")}
                                                for p in biz_pending],
                    })
                pending = []
                last_call = rec
            elif rec["type"] in ("WRITE", "READ_WRITE"):
                pending = []

    # --- cross-package entry points per business package (determined callers) ---
    pkg_callers = defaultdict(set)
    for fid, edges in adj.items():
        src = by_id.get(fid)
        if src is None or src["code_category"] != BIZ:
            continue
        for to, _at in edges:
            t = by_id.get(to)
            if t and t["code_category"] == BIZ and t["package_path"] != src["package_path"]:
                pkg_callers[t["package_path"]].add(src["package_path"])

    result = {
        "binary_id": "sha256:" + EXPECTED_BIN_SHA256,
        "input": "DB v1.2 (frozen) + P05 determined call graph",
        "method_note": ("route/middleware pairing = argument-window heuristic over "
                        "references within router function bodies; evidence for P05 "
                        "entry explanation, not verified routes (formal routes.csv is P08)"),
        "startup_tree": {"root": "main.main", "max_depth": MAX_DEPTH,
                         "nodes": len(tree_nodes), "edges": len(tree_edges),
                         "node_details": tree_nodes, "edges": tree_edges},
        "router_body_references": {fid: per_fn_refs.get(fid, []) for fid in ROUTER_FIDS},
        "route_registration_candidates": route_candidates,
        "business_fnval_call_candidates": middleware_candidates[:200],
        "business_pkg_determined_callers": {k: sorted(v) for k, v in sorted(pkg_callers.items())},
    }
    path = OUT / "entry_trace.json"
    path.write_text(json.dumps(result, ensure_ascii=False, indent=1))
    print(f"startup tree: {len(tree_nodes)} nodes / {len(tree_edges)} edges")
    print(f"route candidates: {len(route_candidates)}")
    print(f"business fnval call sites: {len(middleware_candidates)}")
    print("written:", path)


if __name__ == "__main__":
    main()
