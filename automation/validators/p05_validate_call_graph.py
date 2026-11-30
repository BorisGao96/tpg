#!/usr/bin/env python3
"""VAL-P05-002: independent P05 call-graph validator (audit R3, S-20261125-009).

Recomputes every P05 invariant from repository files alone - the frozen DB,
the P05 derived artifacts, the tracking CSVs and the pinned binary - without
reusing any intermediate from the build scripts. Exit code 0 iff all checks
pass; any mismatch aborts with a nonzero exit and names the failed check.

Checks:
 C1 counts          : three call-edge kinds recounted from the DB ==
                      db_metadata == p05_call_graph_stats == derived artifacts
 C2 separation      : every determined-artifact row's (callsite_id, target)
                      maps to a DB CALL_DIRECT/DIRECT row; every candidate-
                      artifact row maps to CALL_COMPUTED or CALL_INDIRECT;
                      no cross-contamination
 C3 thunk records   : every determined edge whose original target is a
                      Ghidra thunk carries a thunk_chain/thunk_status, and
                      statuses are within the known set
 C4 business closure: business_call_graph node set == live master business
                      set ∪ the pinned ISSUE-P06-054 reclassification delta
                      (delta ∩ live == ∅, live total == frozen-704 - 4);
                      its edges are a subset of the determined artifact
 C5 module coverage : module_master business packages == master business
                      package set; function_count sums to the same live
                      total (700 = frozen 704 minus the pinned delta);
                      module ids unique; module_tasks rows correspond 1:1
 C6 route evidence  : re-read the five itabs from the pinned ELF, re-resolve
                      slot methods against function_master, re-read the path
                      literals; assert the recorded effective_route
 C7 db file pins    : sha256 of each consumed DB file == its artifact_registry
                      registration (ART-P04-007/008/009/010/016/017);
                      function_master == its ART-P02-001 registry row (sha256
                      AND size; P05-005-R1 migration - the db_metadata
                      build-time input pin is retained as provenance INFO,
                      no longer an assertion)
"""
import csv
import gzip
import hashlib
import json
import struct
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
BINARY = ROOT / "original/app"
MANIFEST = ROOT / "config/project_manifest.json"
DB = ROOT / "analysis/disassembly/db"
MASTER = ROOT / "tracking/csv/function_master.csv"
MODS = ROOT / "tracking/csv/module_master.csv"
MODTASKS = ROOT / "tracking/csv/module_tasks.csv"
REG = ROOT / "tracking/csv/artifact_registry.csv"
OUT = ROOT / "analysis/modules"

EXPECTED_BIN_SHA256 = "774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"

DB_PINS = {"functions_ghidra.jsonl": "ART-P04-007",
           "basic_blocks.jsonl.gz": "ART-P04-008",
           "call_edges.jsonl.gz": "ART-P04-009",
           "instructions.jsonl.gz": "ART-P04-010",
           "references.jsonl.gz": "ART-P04-016",
           "jump_edges.jsonl.gz": "ART-P04-017"}

# R4 (2nd external audit): registered-artifact pins - disk file must equal its
# artifact_registry sha256 field. Catches registration drift like the
# ART-P03-001 case where the description claimed a restoration but the hash
# field still carried the retracted version.
ARTIFACT_PINS = {"tracking/csv/function_classification.csv": "ART-P03-001",
                 "analysis/modules/call_graph_determined.jsonl.gz": "ART-P05-001",
                 "analysis/modules/call_graph_candidate.jsonl.gz": "ART-P05-002",
                 "analysis/modules/function_degree_stats.jsonl.gz": "ART-P05-003",
                 "analysis/modules/business_call_graph.json": "ART-P05-004",
                 "analysis/modules/package_call_matrix.json": "ART-P05-005",
                 "analysis/modules/indirect_call_inventory.json": "ART-P05-006",
                 "analysis/modules/p05_call_graph_stats.json": "ART-P05-007",
                 "analysis/modules/entry_trace.json": "ART-P05-008",
                 "analysis/modules/route_registration_evidence.json": "ART-P05-009",
                 "analysis/modules/p05_conflict_review.json": "ART-P05-011",
                 "analysis/modules/p05_module_callchain_report.md": "ART-P05-010",
                 "tracking/csv/module_master.csv": "ART-P05-012"}

ITABS = {"Mux": 0x1AFB838, "RouterGroup": 0x1B05FF8,
         "EngineIRoutes": 0x1B09090, "RouterGroupIRoutes": 0x1B09120,
         "Middleware": 0x1B13DE8}

# VAL-P05-010 (P06-B14-R1, user decision on ISSUE-P06-054, 2026-11-30): the
# four sync/atomic.(*Pointer[net/http.response]) generic wrappers were
# reclassified PROJECT_BUSINESS -> GO_STDLIB in both classification tables,
# shrinking the live business set 704 -> 700. The frozen P05 business
# artifacts (business_call_graph.json 704-node node set, ART-P05-004) keep
# the pre-reclassification caliber, so C4/C5 compare the frozen side against
# live ∪ RECLASS_DELTA_054. This list is the ONLY sanctioned difference -
# any live-vs-frozen business-set difference outside it must FAIL.
RECLASS_DELTA_054 = ("FUNC-0x7ccfa0", "FUNC-0x7cd000",
                     "FUNC-0x7cd060", "FUNC-0x7cd0c0")
RECLASS_DELTA_ISSUE = "ISSUE-P06-054"
PRE_RECLASS_BUSINESS_TOTAL = 704  # frozen P05 caliber (VAL-P05-002..009 era)
LIVE_BUSINESS_TOTAL = PRE_RECLASS_BUSINESS_TOTAL - len(RECLASS_DELTA_054)

CHECKS = {}


def check(name):
    def deco(fn):
        CHECKS[name] = fn
        return fn
    return deco


def sha256_file(p):
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for c in iter(lambda: f.read(1 << 20), b""):
            h.update(c)
    return h.hexdigest()


@check("C1_counts")
def c1_counts(ctx):
    kinds = Counter()
    with gzip.open(DB / "call_edges.jsonl.gz", "rt", encoding="utf-8") as f:
        for line in f:
            kinds[json.loads(line)["kind"]] += 1
    meta = json.loads((DB / "db_metadata.json").read_text())
    mk = meta["row_counts"]["call_stats"]["kind_counts"]
    assert kinds["CALL_DIRECT"] == mk["CALL_DIRECT"], f"DB vs metadata CALL_DIRECT {kinds} vs {mk}"
    assert kinds["CALL_COMPUTED"] == mk["CALL_COMPUTED"]
    assert kinds["CALL_INDIRECT"] == mk["CALL_INDIRECT"]
    stats = json.load(open(OUT / "p05_call_graph_stats.json"))
    assert stats["observed"]["CALL_DIRECT"] == kinds["CALL_DIRECT"]
    assert stats["observed"]["CALL_COMPUTED"] == kinds["CALL_COMPUTED"]
    assert stats["observed"]["CALL_INDIRECT"] == kinds["CALL_INDIRECT"]
    det = sum(1 for _ in gzip.open(OUT / "call_graph_determined.jsonl.gz", "rt"))
    cand = sum(1 for _ in gzip.open(OUT / "call_graph_candidate.jsonl.gz", "rt"))
    assert det == kinds["CALL_DIRECT"], f"determined artifact rows {det} != {kinds['CALL_DIRECT']}"
    assert cand == kinds["CALL_COMPUTED"] + kinds["CALL_INDIRECT"]
    return {"db_kinds": dict(kinds), "determined_rows": det, "candidate_rows": cand}


@check("C2_separation")
def c2_separation(ctx):
    """R4 (2nd external audit): row-level join, not just callsite-class lookup.
    Every artifact row must map to its exact DB (callsite_id, target_index)
    record with matching kind, resolution and target address; per-callsite
    row counts must be complete (no missing/duplicate/mispaired edges)."""
    db = {}
    with gzip.open(DB / "call_edges.jsonl.gz", "rt", encoding="utf-8") as f:
        for line in f:
            d = json.loads(line)
            db.setdefault(d["callsite_id"], []).append(d)
    thunks = set()
    with open(DB / "functions_ghidra.jsonl", encoding="utf-8") as f:
        for line in f:
            d = json.loads(line)
            if d.get("is_thunk"):
                thunks.add(d["entry_va"])

    det_callsites = set()
    with gzip.open(OUT / "call_graph_determined.jsonl.gz", "rt", encoding="utf-8") as f:
        det_rows = 0
        for line in f:
            d = json.loads(line)
            det_rows += 1
            cid = d["callsite_id"]
            # R7-a (5th review): explicit uniqueness, mirroring the unresolved branch
            assert cid not in det_callsites, f"duplicate DETERMINED row for callsite {cid}"
            det_callsites.add(cid)
            # R5 (3rd review): field-level assertions
            assert d["edge_class"] in ("DETERMINED", "DETERMINED_THUNK"), \
                f"{cid}: bad edge_class {d['edge_class']}"
            if d["edge_class"] == "DETERMINED_THUNK":
                assert d.get("thunk_chain") and d.get("thunk_status") \
                    and d.get("to_callsite_target") in thunks, \
                    f"{cid}: DETERMINED_THUNK without full thunk metadata"
            else:
                assert not d.get("thunk_chain"), \
                    f"{cid}: plain DETERMINED row carries thunk_chain"
            rows = db.get(cid)
            assert rows is not None, f"determined row {cid} absent from DB"
            assert len(rows) == 1, f"determined callsite {cid} has {len(rows)} DB rows"
            r = rows[0]
            assert r["kind"] == "CALL_DIRECT" and r["target_resolution"] == "DIRECT", cid
            assert d["target_index"] == r["target_index"] == 0, \
                f"{cid}: artifact target_index {d['target_index']} != DB {r['target_index']}"
            claimed = d.get("to_callsite_target") or d.get("to")
            assert claimed == r["to_fn"], f"{cid}: artifact target {claimed} != DB {r['to_fn']}"

    cand_callsites = {}
    cand_pairs = set()
    unresolved_callsites = set()  # R6-a (4th review): set-level completeness
    n_cand = n_unres = 0
    with gzip.open(OUT / "call_graph_candidate.jsonl.gz", "rt", encoding="utf-8") as f:
        for line in f:
            d = json.loads(line)
            cid = d["callsite_id"]
            if d["edge_class"] == "CANDIDATE":
                n_cand += 1
                # R5 (3rd review): field-level assertions on the artifact's own fields
                assert d["candidate_resolution"] == "COMPUTED_CANDIDATE", \
                    f"{cid}: candidate_resolution {d['candidate_resolution']}"
                rows = db.get(cid)
                assert rows is not None, f"candidate row {cid} absent from DB"
                match = [r for r in rows if r["kind"] == "CALL_COMPUTED"
                         and r["to_fn"] == d["to"]]
                assert len(match) == 1, f"{cid}/{d['to']}: no unique CALL_COMPUTED DB row with target {d['to']}"
                r = match[0]
                assert d["target_index"] == r["target_index"], \
                    f"{cid}: artifact target_index {d['target_index']} != DB {r['target_index']}"
                assert r["target_resolution"] == d["candidate_resolution"], \
                    f"{cid}: resolution mismatch artifact {d['candidate_resolution']} vs DB {r['target_resolution']}"
                key = (cid, d["target_index"])
                assert key not in cand_pairs, f"duplicate candidate edge {cid}#{d['target_index']}"
                cand_pairs.add(key)
                cand_callsites.setdefault(cid, set()).add(d["target_index"])
            else:
                assert d["edge_class"] == "UNRESOLVED", d["edge_class"]
                n_unres += 1
                rows = db.get(cid)
                assert rows is not None, f"unresolved row {cid} absent from DB"
                assert all(r["kind"] == "CALL_INDIRECT" and r["to"] is None
                           and r["to_fn"] is None for r in rows), f"{cid} not an unresolved DB callsite"
                assert len(rows) == 1, f"unresolved callsite {cid} has {len(rows)} DB rows"
                # R6-a: uniqueness within the artifact
                assert cid not in unresolved_callsites, \
                    f"duplicate UNRESOLVED row for callsite {cid}"
                unresolved_callsites.add(cid)

    # completeness: every DB callsite accounted for, exactly once, in its class
    n_multi = 0
    for cid, rows in db.items():
        kinds = {r["kind"] for r in rows}
        if kinds == {"CALL_DIRECT"}:
            assert cid in det_callsites, f"DB CALL_DIRECT callsite {cid} missing from determined artifact"
        elif kinds == {"CALL_INDIRECT"}:
            assert cid not in det_callsites, f"unresolved callsite {cid} leaked into determined artifact"
        elif kinds == {"CALL_COMPUTED"}:
            assert cid not in det_callsites, f"computed callsite {cid} leaked into determined artifact"
            got = cand_callsites.get(cid, set())
            want = {r["target_index"] for r in rows}
            assert got == want, f"computed callsite {cid}: target_index set {got} != DB {want}"
            if len(rows) > 1:
                n_multi += 1
        else:
            raise AssertionError(f"callsite {cid} has mixed kinds {kinds}")
    assert det_callsites & set(cand_callsites) == set(), "callsite in both artifacts"
    # R6-a: set-level completeness for UNRESOLVED callsites - exact equality
    # with the DB's CALL_INDIRECT set (a duplicate+missing pair keeps totals
    # equal, so a count check alone cannot lock this invariant)
    db_unresolved = {cid for cid, rows in db.items()
                     if {r["kind"] for r in rows} == {"CALL_INDIRECT"}}
    assert unresolved_callsites == db_unresolved, (
        f"unresolved callsite set mismatch: artifact-only "
        f"{sorted(unresolved_callsites - db_unresolved)[:5]}, "
        f"missing {sorted(db_unresolved - unresolved_callsites)[:5]}")
    # R7-a: explicit set equality for DETERMINED callsites as well
    db_direct = {cid for cid, rows in db.items()
                 if {r["kind"] for r in rows} == {"CALL_DIRECT"}}
    assert det_callsites == db_direct, (
        f"determined callsite set mismatch: artifact-only "
        f"{sorted(det_callsites - db_direct)[:5]}, "
        f"missing {sorted(db_direct - det_callsites)[:5]}")
    return {"determined_rows": det_rows, "candidate_rows": n_cand,
            "unresolved_rows": n_unres,
            "unresolved_callsite_set_equality": len(unresolved_callsites),
            "determined_callsite_set_equality": len(det_callsites),
            "multi_target_computed_callsites": n_multi,
            "join": "row-level (callsite_id, target_index, target address)"}


@check("C3_thunk_records")
def c3_thunk(ctx):
    thunks = set()
    with open(DB / "functions_ghidra.jsonl", encoding="utf-8") as f:
        for line in f:
            d = json.loads(line)
            if d.get("is_thunk"):
                thunks.add(d["entry_va"])
    allowed = {"INTERNAL", "EXTERNAL", "GOT_INDIRECT", "NONE", "DEPTH", "AMBIGUOUS"}
    n_thunk_edges = 0
    missing = 0
    chain_bad = 0
    statuses = Counter()
    with gzip.open(OUT / "call_graph_determined.jsonl.gz", "rt", encoding="utf-8") as f:
        for line in f:
            d = json.loads(line)
            orig = d.get("to_callsite_target")
            if orig is not None and orig in thunks:
                n_thunk_edges += 1
                st = d.get("thunk_status")
                if st is None or d.get("thunk_chain") is None:
                    missing += 1
                else:
                    statuses[st] += 1
                    assert st in allowed, f"unknown thunk_status {st}"
                    # resolved rows: final target must equal the chain tail
                    if d.get("to") is not None:
                        tail = d["thunk_chain"][-1]
                        if d["to"] != tail:
                            chain_bad += 1
            # R4: any row carrying a thunk_chain must be fully annotated
            if d.get("thunk_chain"):
                assert d.get("thunk_status") in allowed and \
                    d.get("to_callsite_target") in thunks, \
                    f"{d['callsite_id']}: thunk_chain present but metadata incomplete"
    assert missing == 0, f"{missing} thunk-targeted determined edges lack resolution records"
    assert chain_bad == 0, f"{chain_bad} resolved thunk edges whose 'to' != chain tail"
    return {"thunk_targeted_determined_edges": n_thunk_edges, "statuses": dict(statuses),
            "chain_tail_consistency": "verified"}


@check("C4_business_closure")
def c4_business(ctx):
    master_biz = set()
    for r in csv.DictReader(open(MASTER, newline="", encoding="utf-8")):
        if r["code_category"] == "PROJECT_BUSINESS":
            master_biz.add(r["function_id"])
    g = json.load(open(OUT / "business_call_graph.json"))
    nodes = {n["function_id"] for n in g["nodes"]}
    # VAL-P05-010 (ISSUE-P06-054 user-adopted reclassification): frozen graph
    # keeps the pre-reclassification 704-node set; the live master dropped
    # the four pinned wrappers to GO_STDLIB. Sanctioned shape:
    # nodes == master_biz ∪ RECLASS_DELTA_054, master_biz ∩ delta == ∅.
    delta = set(RECLASS_DELTA_054)
    assert not (master_biz & delta), (
        f"{len(master_biz & delta)} pinned {RECLASS_DELTA_ISSUE} delta functions "
        f"are still PROJECT_BUSINESS in the live master")
    assert nodes == master_biz | delta, (
        f"business graph nodes != master business set ∪ pinned {RECLASS_DELTA_ISSUE} "
        f"delta (graph {len(nodes)} vs master {len(master_biz)}, "
        f"only-graph {len(nodes - master_biz - delta)}, "
        f"only-master {len(master_biz - nodes)}, "
        f"delta-missing {len(delta - master_biz - nodes)})")
    assert len(master_biz) == LIVE_BUSINESS_TOTAL, (
        f"live business set {len(master_biz)} != {LIVE_BUSINESS_TOTAL} "
        f"(frozen {PRE_RECLASS_BUSINESS_TOTAL} - len(delta))")
    det_pairs = set()
    with gzip.open(OUT / "call_graph_determined.jsonl.gz", "rt", encoding="utf-8") as f:
        for line in f:
            d = json.loads(line)
            if d.get("from_function_id") and d.get("to_function_id"):
                det_pairs.add((d["from_function_id"], d["to_function_id"], d["at"]))
    bad = sum(1 for e in g["edges"]
              if (e["from"], e["to"], e["at"]) not in det_pairs)
    assert bad == 0, f"{bad} business-graph edges not present in determined artifact"
    return {"business_nodes": len(nodes), "business_edges": len(g["edges"]),
            "live_master_business": len(master_biz),
            "reclass_delta": f"{RECLASS_DELTA_ISSUE} ({len(delta)} functions, pinned)"}


@check("C5_module_coverage")
def c5_modules(ctx):
    master_pkgs = Counter()
    for r in csv.DictReader(open(MASTER, newline="", encoding="utf-8")):
        if r["code_category"] == "PROJECT_BUSINESS":
            master_pkgs[r["package_path"]] += 1
    mods = list(csv.DictReader(open(MODS, newline="", encoding="utf-8")))
    tasks = list(csv.DictReader(open(MODTASKS, newline="", encoding="utf-8")))
    ids = [m["module_id"] for m in mods]
    assert len(ids) == len(set(ids)), "duplicate module_id"
    biz = {m["module_name"]: int(m["function_count"]) for m in mods
           if m["module_kind"] in ("BUSINESS_PKG", "MAIN_ENTRY")}
    assert set(biz) == set(master_pkgs), ("module_master business packages != master "
                                          f"packages (only-mods {set(biz)-set(master_pkgs)}, "
                                          f"only-master {set(master_pkgs)-set(biz)})")
    for m, n in biz.items():
        assert n == master_pkgs[m], f"{m}: module_master count {n} != master {master_pkgs[m]}"
    # VAL-P05-010: live total must equal frozen caliber minus the pinned
    # ISSUE-P06-054 delta (same-source constants with C4)
    assert sum(biz.values()) == sum(master_pkgs.values()) == LIVE_BUSINESS_TOTAL, (
        f"live business function total {sum(biz.values())}/{sum(master_pkgs.values())} "
        f"!= {LIVE_BUSINESS_TOTAL} (frozen {PRE_RECLASS_BUSINESS_TOTAL} minus "
        f"{len(RECLASS_DELTA_054)} pinned {RECLASS_DELTA_ISSUE} delta)")
    assert {t["module_id"] for t in tasks} == set(ids), "module_tasks ids != module_master ids"
    assert len(tasks) == len(mods), "module_tasks row count != module_master"
    return {"modules": len(mods), "business_modules": len(biz),
            "functions": sum(biz.values()),
            "frozen_caliber": PRE_RECLASS_BUSINESS_TOTAL}


@check("C6_route_evidence")
def c6_route(ctx):
    """R4 (2nd external audit): full independent ELF re-derivation, not just
    comparison against the evidence JSON's own recorded conclusions.
    - 3 conclusion itabs re-read from the ELF (7 key slots: Middleware x5,
      Mux.Group, RouterGroup.POST) plus 2 auxiliary gin IRoutes exclusion
      itabs with FULL slot tables re-read; every recorded slot (method name
      AND code_va) re-resolved against function_master;
    - path literal bytes re-read from the ELF at the recorded (VA, length);
    - instruction-level byte checks at every recorded dispatch coordinate
      (LEAQ/MOV imm32/CALL encodings must match the claimed instructions)."""
    names = {r["entry_address"]: r["function_name"]
             for r in csv.DictReader(open(MASTER, newline="", encoding="utf-8"))}
    data = open(BINARY, "rb").read()
    ev = json.load(open(OUT / "route_registration_evidence.json"))

    def read_slot(itab_va, offset):
        v = struct.unpack_from("<Q", data, itab_va - 0x400000 + offset)[0]
        return hex(v), names.get(hex(v))

    def rec_itab(label):
        return next(v for k, v in ev["itabs"].items() if label in k)

    # 1) itab slots: ELF read must match evidence JSON records and master names.
    #    R5 (3rd review): precise scope = the 3 conclusion-bearing itabs (7 key
    #    slots re-read) PLUS the 2 auxiliary gin IRoutes itabs (full tables
    #    re-read; they carried the EXCLUSION reasoning during analysis).
    #    R6-b (4th review): the ELF slot ADDRESS is also compared against the
    #    recorded code_va for every verified slot, not just the method name.
    def recorded_slot(label, offset):
        rec = rec_itab(label)
        return next(s for s in rec["slots"] if s["itab_offset"] == offset)

    mw_label = "app middleware.Middleware (middleware.New return)"
    mw_off = rec_itab(mw_label)["itab_va"]
    for c in next(s["middleware_chain"] for s in ev["registration_chain"]
                  if "middleware_chain" in s):
        off = int(c["itab_offset"], 16)
        va, nm = read_slot(int(mw_off, 16), off)
        rs = recorded_slot(mw_label, off)
        assert nm == c["middleware_method"], f"middleware slot +{hex(off)}: ELF {nm} != recorded {c['middleware_method']}"
        assert va == rs["code_va"], f"middleware slot +{hex(off)}: ELF addr {va} != recorded code_va {rs['code_va']}"
    for key, off, want in (("Mux", 0x18, "v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).Group"),
                           ("RouterGroup", 0x50, "v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*router).POST")):
        va, nm = read_slot(ITABS[key], off)
        assert nm == want, f"{key} slot +{hex(off)}: ELF {nm} != {want}"
        label = ("go-lego Mux (gin-core.New return)" if key == "Mux"
                 else "go-lego RouterGroup (Mux.Group return)")
        rs = recorded_slot(label, off)
        assert va == rs["code_va"], f"{key} slot +{hex(off)}: ELF addr {va} != recorded code_va {rs['code_va']}"
    # auxiliary exclusion itabs: full slot tables re-read from the ELF and
    # compared against the analysis-time records in the evidence JSON
    # (R6-b: both the method name AND the slot address / code_va)
    aux_verified = 0
    for key in ("EngineIRoutes", "RouterGroupIRoutes"):
        fresh = {}
        off = ITABS[key] - 0x400000
        i = 0
        while True:
            v = struct.unpack_from("<Q", data, off + 24 + 8 * i)[0]
            if v == 0:
                break
            fresh[24 + 8 * i] = (hex(v), names.get(hex(v)))
            i += 1
        rec = rec_itab("gin Engine -> gin.IRoutes" if key == "EngineIRoutes"
                       else "gin RouterGroup -> gin.IRoutes")
        assert rec["slot_count"] == len(fresh), \
            f"{key}: recorded slot_count {rec['slot_count']} != ELF {len(fresh)}"
        for s2 in rec["slots"]:
            addr, nm = fresh[s2["itab_offset"]]
            assert nm == s2["method"], \
                f"{key} slot +{hex(s2['itab_offset'])}: ELF {nm} != recorded {s2['method']}"
            assert addr == s2["code_va"], \
                f"{key} slot +{hex(s2['itab_offset'])}: ELF addr {addr} != recorded code_va {s2['code_va']}"
        # the dispatch offsets used in setWebRouter map to gin-native PATCH/Any
        # on these tables - confirming they were NOT the dispatch path taken
        aux_verified += len(fresh)

    # 2) path literals: bytes re-read from the pinned ELF at recorded (VA, len)
    grp = next(s for s in ev["registration_chain"] if s.get("path_literal"))
    rte = [s for s in ev["registration_chain"] if s.get("path_literal")][1]
    for rec in (grp, rte):
        va = rec["path_va"]
        va = va if isinstance(va, int) else int(va, 16)
        ln = rec["path_len"]
        lit = data[va - 0x400000: va - 0x400000 + ln].decode()
        assert lit == rec["path_literal"], f"path literal at {hex(va)}: ELF {lit!r} != recorded {rec['path_literal']!r}"

    # 3) instruction bytes at recorded dispatch coordinates (x86-64 encodings)
    #    parsed independently of the JSON: each tuple is (address, expected
    #    bytes, what the instruction must be for the recorded claim to hold)
    lea = lambda at, target: ("48 8d 1d", at, target)  # LEAQ rel32(IP), BX
    coords = [
        ("0xea56bc", "48 8b 92 f0 00 00 00", "MOVQ 0xf0(DX),DX  middleware getter slot InitParam"),
        ("0xea56dd", "48 8b 92 70 02 00 00", "MOVQ 0x270(DX),DX middleware getter slot Whitelist"),
        ("0xea56fe", "48 8b 52 20",          "MOVQ 0x20(DX),DX  middleware getter slot FreqLimit"),
        ("0xea571c", "48 8b 92 08 01 00 00", "MOVQ 0x108(DX),DX middleware getter slot ModelRedirect"),
        ("0xea573d", "48 8b 92 18 01 00 00", "MOVQ 0x118(DX),DX middleware getter slot ParamValidate"),
        ("0xea56c6", "ff d2", "CALL DX (middleware getter #1)"),
        ("0xea56e7", "ff d2", "CALL DX (middleware getter #2)"),
        ("0xea5705", "ff d2", "CALL DX (middleware getter #3)"),
        ("0xea5726", "ff d2", "CALL DX (middleware getter #4)"),
        ("0xea5747", "ff d2", "CALL DX (middleware getter #5)"),
        ("0xea57cc", "4c 8b 0a",              "MOVQ 0(DX),R9   load Mux itab"),
        ("0xea57d3", "4d 8b 49 18",           "MOVQ 0x18(R9),R9 itab slot +0x18 = Group"),
        ("0xea57de", "b9 02 00 00 00",        "MOVL $0x2,CX    group path length"),
        ("0xea57f1", "41 ff d1",              "CALL R9 (mux.Group)"),
        ("0xea5841", "48 8b 52 50",           "MOVQ 0x50(DX),DX itab slot +0x50 = POST"),
        ("0xea584c", "b9 11 00 00 00",        "MOVL $0x11,CX   route path length 17"),
        ("0xea5861", "ff d2",                 "CALL DX (routergroup.POST)"),
    ]
    for at_s, expect_bytes, what in coords:
        at = int(at_s, 16)
        got = data[at - 0x400000: at - 0x400000 + len(expect_bytes.split())].hex(" ")
        assert got == expect_bytes, f"{at_s} ({what}): ELF bytes {got} != expected {expect_bytes}"
    # LEAQ rip-relative targets resolve to the recorded path VAs
    for at_s, nxt_s, want in (("0xea57d7", "0xea57de", 0x10E8DFF),
                              ("0xea5845", "0xea584c", 0x10FF27A)):
        at, nxt = int(at_s, 16), int(nxt_s, 16)
        assert data[at - 0x400000: at - 0x400000 + 3] == b"\x48\x8d\x1d", at_s
        rel = struct.unpack_from("<i", data, at - 0x400000 + 3)[0]
        assert nxt + rel == want, f"{at_s}: LEAQ resolves to {hex(nxt+rel)} != {hex(want)}"

    eff = ev["effective_route"]
    assert eff["method"] == "POST" and eff["path"] == "/v1/chat/completions"
    assert eff["middleware_order"] == [c["middleware_method"].rsplit(".", 1)[-1]
                                       for c in next(s["middleware_chain"]
                                                     for s in ev["registration_chain"]
                                                     if "middleware_chain" in s)]
    return {"middleware_chain": eff["middleware_order"],
            "route": f"{eff['method']} {eff['path']}",
            "instruction_byte_checks": len(coords) + 2,
            "itab_scope": ("3 conclusion itabs: 7 key slots re-read (Middleware x5, "
                           "Mux.Group, RouterGroup.POST); 2 auxiliary gin IRoutes "
                           "exclusion itabs: full tables re-read and matched"),
            "auxiliary_slots_verified": aux_verified,
            "path_literals_re_read": 2}


@check("C7_db_file_pins")
def c7_pins(ctx):
    """R4 (2nd external audit): registered-artifact disk-hash pins.
    P05-005-R1 (VAL-P05-009, user-decided post-freeze disposition): the
    function_master comparison basis is the ART-P02-001 artifact_registry row
    (sha256 AND file_size), replacing the db_metadata build-time input pin -
    that pin is a P05 build-time snapshot which the sanctioned P05-005
    backfill legitimately changed, so it is retained as build provenance,
    reported as INFO, and no longer an assertion."""
    if sha256_file(BINARY) != EXPECTED_BIN_SHA256:
        raise SystemExit("FATAL: binary pin mismatch")
    manifest = json.loads(MANIFEST.read_text())
    assert manifest["binary_id"] == "sha256:" + EXPECTED_BIN_SHA256
    meta = json.loads((DB / "db_metadata.json").read_text())
    assert meta["db_version"] == "v1.2"
    reg = {r["artifact_id"]: r for r in csv.DictReader(open(REG, newline="", encoding="utf-8"))}
    fm_entry = reg["ART-P02-001"]
    assert fm_entry["file_path"] == str(MASTER.relative_to(ROOT)), "ART-P02-001 path drift"
    fm_sha = sha256_file(MASTER)
    assert fm_sha == fm_entry["sha256"], (
        f"function_master on disk {fm_sha[:16]} != registered ART-P02-001 "
        f"{fm_entry['sha256'][:16]} (registration drift)")
    assert MASTER.stat().st_size == int(fm_entry["file_size"]), (
        f"function_master size {MASTER.stat().st_size} != registered ART-P02-001 "
        f"{fm_entry['file_size']}")
    fm_meta_pin = meta["input_pins"]["function_master_sha256"]
    for fname, aid in DB_PINS.items():
        path = DB / fname
        entry = reg[aid]
        assert entry["file_path"] == str(path.relative_to(ROOT)), f"{aid} path drift"
        assert sha256_file(path) == entry["sha256"], f"{fname} != registered {aid}"
    for rel, aid in ARTIFACT_PINS.items():
        path = ROOT / rel
        entry = reg[aid]
        assert entry["file_path"] == rel, f"{aid} path drift"
        actual = sha256_file(path)
        assert actual == entry["sha256"], (
            f"{rel} on disk {actual[:16]} != registered {aid} {entry['sha256'][:16]} "
            f"(registration drift)")
    return {"pinned_db_files": len(DB_PINS),
            "binary_pin": True,
            "function_master_pin": "ART-P02-001 registry row (sha256+file_size)",
            "pinned_registered_artifacts": len(ARTIFACT_PINS),
            "db_metadata_input_pin_info": {
                "p05_build_time_function_master_sha256": fm_meta_pin,
                "matches_current_master": fm_sha == fm_meta_pin,
                "status": ("INFO provenance only (P05-005-R1): assertion moved "
                           "to the ART-P02-001 registry row")}}


def self_test():
    """R6-a/R7-a: prove the callsite set invariants actually bite.
    Positive control: unmodified copies pass C2. Negatives: duplicate one row
    and drop another (totals unchanged) in the unresolved set, then in the
    determined set - C2 must reject both.
    P05-005-R1: fourth negative - a mutated ART-P02-001 registry row (stale
    function_master sha) must be rejected by C7.
    VAL-P05-010: C4/C5 delta-awareness must bite - a live business-set
    divergence OUTSIDE the pinned ISSUE-P06-054 list (one extra row dropped
    from the live master) is refused by both C4 and C5, and a tampered delta
    list (one entry removed) is refused by C4; the aligned live state is the
    positive control."""
    import shutil
    import tempfile
    global OUT, REG, MASTER
    saved = {k: globals()[k] for k in ("OUT", "REG", "MASTER")}
    results = {}
    ok = True
    with tempfile.TemporaryDirectory() as td:
        tmp = Path(td)
        for f in ("call_graph_determined.jsonl.gz", "call_graph_candidate.jsonl.gz"):
            shutil.copy(OUT / f, tmp / f)
        OUT = tmp

        def mutate(fname, marker):
            """duplicate one marked row and drop another: totals unchanged"""
            rows = []
            with gzip.open(tmp / fname, "rt", encoding="utf-8") as f:
                for line in f:
                    rows.append(line)
            idx = [i for i, l in enumerate(rows) if marker in l]
            assert len(idx) >= 2, f"self-test needs >=2 rows matching {marker}"
            dup_line, drop_line = rows[idx[0]], rows[idx[1]]
            mutated = list(rows)
            mutated[idx[1]] = dup_line  # duplicate A, drop B: totals unchanged
            with gzip.open(tmp / fname, "wt", encoding="utf-8") as f:
                f.writelines(mutated)

        try:
            try:
                c2_separation({})
                results["positive_control"] = "PASS (accepted)"
            except AssertionError as e:
                results["positive_control"] = f"FAIL (rejected unmodified data: {str(e)[:100]})"
                ok = False
            # negative 1: unresolved duplicate+missing (totals unchanged)
            mutate("call_graph_candidate.jsonl.gz", '"edge_class": "UNRESOLVED"')
            try:
                c2_separation({})
                results["negative_unresolved_duplicate_plus_missing"] = "FAIL (validator did NOT catch the mutation - BAD)"
                ok = False
            except AssertionError as e:
                results["negative_unresolved_duplicate_plus_missing"] = f"PASS (rejected: {str(e)[:100]})"
            # restore, then negative 2: determined duplicate+missing
            shutil.copy(saved["OUT"] / "call_graph_candidate.jsonl.gz",
                        tmp / "call_graph_candidate.jsonl.gz")
            mutate("call_graph_determined.jsonl.gz", '"edge_class": "DETERMINED"')
            try:
                c2_separation({})
                results["negative_determined_duplicate_plus_missing"] = "FAIL (validator did NOT catch the mutation - BAD)"
                ok = False
            except AssertionError as e:
                results["negative_determined_duplicate_plus_missing"] = f"PASS (rejected: {str(e)[:100]})"
            # restore, then negative 3 (P05-005-R1): a stale/mutated ART-P02-001
            # registry row (function_master sha drifted) must be rejected by C7.
            # The mutation is applied to a temp COPY of the registry - simulating
            # exactly the registration-drift class this pin exists to catch.
            reg_rows = list(csv.reader(open(saved["REG"], newline="", encoding="utf-8")))
            hit = [i for i, r in enumerate(reg_rows) if r and r[0] == "ART-P02-001"]
            assert len(hit) == 1, "self-test needs exactly one ART-P02-001 row"
            reg_rows[hit[0]][9] = "0" * 64  # stale sha256 -> must mismatch disk
            reg_mut = tmp / "artifact_registry_mutated.csv"
            with open(reg_mut, "w", newline="", encoding="utf-8") as f:
                csv.writer(f, lineterminator="\n").writerows(reg_rows)
            REG = reg_mut
            try:
                c7_pins({})
                results["negative_function_master_vs_art_p02_001_mismatch"] = \
                    "FAIL (validator did NOT catch the mutation - BAD)"
                ok = False
            except AssertionError as e:
                results["negative_function_master_vs_art_p02_001_mismatch"] = \
                    f"PASS (rejected: {str(e)[:100]})"
            # ---- VAL-P05-010: C4/C5 delta-awareness ----
            # positive: the aligned live state (live business set == frozen
            # 704-node graph minus the pinned 4) passes C4 and C5
            shutil.copy(saved["OUT"] / "business_call_graph.json",
                        tmp / "business_call_graph.json")
            try:
                c4_business({})
                c5_modules({})
                results["positive_c4_c5_delta_aligned"] = "PASS (accepted)"
            except AssertionError as e:
                results["positive_c4_c5_delta_aligned"] = \
                    f"FAIL (rejected the aligned live state: {str(e)[:100]})"
                ok = False
            # negative: one MORE business row dropped from the live master
            # (an unlisted divergence) -> C4 and C5 must refuse
            mrows = list(csv.reader(open(saved["MASTER"], newline="", encoding="utf-8")))
            ci = mrows[0].index("code_category")
            flipped = 0
            for r in mrows[1:]:
                if r[ci] == "PROJECT_BUSINESS" and r[0] not in RECLASS_DELTA_054:
                    r[ci] = "GO_STDLIB"
                    flipped = 1
                    break
            assert flipped, "self-test needs a non-delta PROJECT_BUSINESS row"
            mtmp = tmp / "master_extraflip.csv"
            with open(mtmp, "w", newline="", encoding="utf-8") as f:
                csv.writer(f, lineterminator="\n").writerows(mrows)
            MASTER = mtmp
            try:
                try:
                    c4_business({})
                    results["negative_c4_unlisted_divergence"] = \
                        "FAIL (validator did NOT catch the unlisted divergence - BAD)"
                    ok = False
                except AssertionError as e:
                    results["negative_c4_unlisted_divergence"] = \
                        f"PASS (rejected: {str(e)[:100]})"
                try:
                    c5_modules({})
                    results["negative_c5_unlisted_divergence"] = \
                        "FAIL (validator did NOT catch the unlisted divergence - BAD)"
                    ok = False
                except AssertionError as e:
                    results["negative_c5_unlisted_divergence"] = \
                        f"PASS (rejected: {str(e)[:100]})"
                # negative: tampered delta list (one entry removed) -> C4 refuses
                MASTER = saved["MASTER"]
                _saved_delta = RECLASS_DELTA_054
                globals()["RECLASS_DELTA_054"] = _saved_delta[:3]
                try:
                    c4_business({})
                    results["negative_c4_delta_tampered"] = \
                        "FAIL (validator did NOT catch the tampered delta - BAD)"
                    ok = False
                except AssertionError as e:
                    results["negative_c4_delta_tampered"] = \
                        f"PASS (rejected: {str(e)[:100]})"
            finally:
                MASTER = saved["MASTER"]
                globals()["RECLASS_DELTA_054"] = _saved_delta
        finally:
            OUT = saved["OUT"]
            REG = saved["REG"]
    out = {"self_test": ("C2 callsite set invariants (unresolved + determined) + "
                         "C7 function_master registry pin (P05-005-R1) + "
                         "C4/C5 ISSUE-P06-054 delta-awareness (VAL-P05-010: "
                         "aligned-live positive, unlisted-divergence negative x2, "
                         "tampered-delta negative)"),
           "binary_id": "sha256:" + EXPECTED_BIN_SHA256,
           "scenarios": results, "overall": "PASS" if ok else "FAIL"}
    (ROOT / "analysis/modules/p05_validator_selftest.json").write_text(
        json.dumps(out, ensure_ascii=False, indent=1))
    print(json.dumps(results, ensure_ascii=False, indent=1))
    if not ok:
        sys.exit(1)


def main():
    results = {}
    for name, fn in CHECKS.items():
        results[name] = fn(results)
        print(f"{name}: PASS {json.dumps(results[name], ensure_ascii=False)[:160]}")
    out = {"validation_id": "VAL-P05-010",
           "binary_id": "sha256:" + EXPECTED_BIN_SHA256,
           "input": "frozen DB v1.2 + P05 artifacts + tracking CSVs + pinned ELF (no build intermediates)",
           "history": ("VAL-P05-002 = first validator version (7 checks, weaker C2/C6); "
                       "VAL-P05-003 = strengthened per 2nd external audit R4: C2 row-level "
                       "(callsite_id, target_index, target address) join with per-callsite "
                       "completeness; C6 ELF re-derivation (path literal bytes re-read, "
                       "instruction-level byte checks at 19 recorded dispatch "
                       "coordinates); C7 adds 12 registered-artifact disk hash pins "
                       "(caught the ART-P03-001 registration drift class); "
                       "VAL-P05-004 = R5 field-level completion per 3rd review: C2 "
                       "asserts the artifact's own target_index / "
                       "candidate_resolution / edge_class fields against the DB "
                       "(artifacts now store target_index); C6 scope stated "
                       "precisely and extended: 3 conclusion itabs with 7 key slots "
                       "re-read PLUS 2 auxiliary gin IRoutes exclusion itabs with "
                       "full slot tables re-read; "
                       "VAL-P05-005 = R6 per 4th review: C2 unresolved-callsite "
                       "set-level completeness (per-row uniqueness + exact set "
                       "equality with the DB's CALL_INDIRECT set) proven by "
                       "--self-test negative cases (duplicate+missing mutation "
                       "with unchanged totals rejected); C6 additionally compares "
                       "every verified slot's ELF address against the recorded "
                       "code_va (5 itabs), not just names; "
                       "VAL-P05-006 = R7 per 5th review: C2 determined branch gets "
                       "the same explicit treatment (per-row uniqueness + exact "
                       "set equality with the DB's CALL_DIRECT callsite set), "
                       "self-test extended with a determined duplicate+missing "
                       "negative case; "
                       "VAL-P05-007 = R8 doc-sync per 6th review: this history "
                       "field itself brought up to date (R6/R7 entries were "
                       "missing here though the checks were present); no check "
                       "semantics changed; "
                       "VAL-P05-008 = R15 per 13th review: check-semantics "
                       "change (not doc-only) - C7's ARTIFACT_PINS grew from 12 "
                       "to 13 with the addition of ART-P05-010 (the report "
                       "artifact whose R13-era drift had escaped every previous "
                       "gate), so the validation record version is bumped per "
                       "audit rule; "
                       "VAL-P05-009 = P05-005-R1 (post-freeze disposition, "
                       "user decision): the P05-005 backfill (a9f7f1b) "
                       "legitimately changed function_master.csv (ART-P02-001 "
                       "v4, 845424d1... -> bcd03261...), so C7's assertion "
                       "against db_metadata's build-time "
                       "input_pins.function_master_sha256 necessarily failed "
                       "on every re-run (FAIL reproduced at a9f7f1b); C7's "
                       "function_master comparison basis migrated to the "
                       "ART-P02-001 artifact_registry row (sha256 AND "
                       "file_size asserted); the db_metadata pin is retained "
                       "as build provenance and reported as INFO inside C7's "
                       "PASS details, no longer an assertion; all other C7 "
                       "pins (6 DB files + 13 registered artifacts) and "
                       "C1-C6 check semantics unchanged; self-test extended "
                       "with a fourth negative case (function_master vs its "
                       "ART-P02-001 registry-row mismatch rejected; the three "
                       "existing cases retained); validation record bumped "
                       "per the audit rule that check-semantics changes "
                       "require a new record (VAL-P05-008 superseded, "
                       "retained); "
                       "VAL-P05-010 = P06-B14-R1 (user decision on "
                       "ISSUE-P06-054, 2026-11-30): the four "
                       "sync/atomic.(*Pointer[net/http.response]) wrappers "
                       "were reclassified PROJECT_BUSINESS -> GO_STDLIB in "
                       "the live tables (business 704 -> 700; MOD-039 10 -> "
                       "6), so C4/C5's frozen-vs-live comparisons necessarily "
                       "failed on the unmodified validator (FAIL reproduced "
                       "post-P06-B14-R1 at C4: graph 704 vs master 700); "
                       "C4 now asserts nodes == live ∪ RECLASS_DELTA_054 with "
                       "live ∩ delta == ∅ and live total == 700 (frozen 704 "
                       "minus the pinned 4), C5's total assertion uses the "
                       "same LIVE_BUSINESS_TOTAL constant; the frozen P05 "
                       "artifacts are untouched; C1-C3/C6/C7 check semantics "
                       "unchanged; self-test extended with the C4/C5 cases "
                       "(aligned-live positive; unlisted-divergence negative "
                       "on C4 and C5; tampered-delta negative on C4); "
                       "validation record bumped per the audit rule "
                       "(VAL-P05-009 superseded, retained)"),
           "checks_total": len(CHECKS), "checks_passed": len(CHECKS),
           "result": "PASS", "checks": results}
    (OUT / "p05_call_graph_validation.json").write_text(
        json.dumps(out, ensure_ascii=False, indent=1))
    print(f"VAL-P05-010: {len(CHECKS)}/{len(CHECKS)} PASS")


if __name__ == "__main__":
    if "--self-test" in sys.argv:
        self_test()
    else:
        try:
            main()
        except AssertionError as e:
            print(f"VAL-P05-010: FAIL - {e}", file=sys.stderr)
            sys.exit(1)
