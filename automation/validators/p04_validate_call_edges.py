#!/usr/bin/env python3
"""Independent validator for call_edges.jsonl.gz (3rd AUDIT P04-B3, VAL-P04-001).

Recomputes every structural invariant from the DB alone and cross-checks the
counts against db_metadata.json call_stats. Reads only the two committed DB
files - no Ghidra, no export-script involvement. Exits non-zero on any
violation; writes analysis/disassembly/call_edges_validation.json.

Checks (per 3rd-round audit requirement):
 V1 callsite_id uniqueness: each id appears in >=1 edge; unique ids ==
    callsite_count; every edge of a callsite shares from/mnemonic
 V2 target_index contiguous from 0 within each callsite
 V3 multi-target callsites (index>0 present) are ALL COMPUTED_CALL and
    their count == multi_target_callsite_count
 V4 kind <-> target_resolution <-> reference_type <-> to/to_fn consistency:
    CALL_INDIRECT   <=> UNRESOLVED <=> reference_type None <=> to None <=> to_fn None
    CALL_COMPUTED   <=> COMPUTED_CANDIDATE <=> reference_type startswith COMPUTED
    CALL_UNRESOLVED <=> DIRECT <=> to_fn None (direct ref, non-function target)
    CALL_DIRECT     <=> DIRECT <=> to_fn not None
 V5 kind/reference_type/resolution counts and edge_count == db_metadata
 V6 determined edges: every CALL_DIRECT row has target_resolution=DIRECT and
    to_fn non-null; determined_count == kind_counts.CALL_DIRECT
"""
import gzip
import json
import sys
from collections import Counter, defaultdict
from datetime import datetime, timezone
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
DB = REPO / "analysis/disassembly/db"
NOW = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def main() -> int:
    meta = json.loads((DB / "db_metadata.json").read_text(encoding="utf-8"))
    stats = meta["row_counts"]["call_stats"]

    edges = []
    with gzip.open(DB / "call_edges.jsonl.gz", "rt") as f:
        for line in f:
            edges.append(json.loads(line))

    failures = []
    by_callsite = defaultdict(list)
    for e in edges:
        by_callsite[e["callsite_id"]].append(e)

    # V1 uniqueness / non-emptiness / intra-callsite coherence
    v1_bad = []
    for cid, group in by_callsite.items():
        if not group:
            v1_bad.append(cid)
        if len({(g["from"], g["mnemonic"]) for g in group}) > 1:
            v1_bad.append(cid)
    unique_ids = len(by_callsite)
    if unique_ids != stats["callsite_count"]:
        failures.append(f"V1: unique callsite ids {unique_ids} != callsite_count {stats['callsite_count']}")
    if v1_bad:
        failures.append(f"V1: {len(v1_bad)} callsites empty or incoherent")

    # V2 target_index contiguous from 0
    v2_bad = sum(1 for group in by_callsite.values()
                 if sorted(g["target_index"] for g in group) != list(range(len(group))))
    if v2_bad:
        failures.append(f"V2: {v2_bad} callsites with non-contiguous target_index")

    # V3 multi-target callsites are all COMPUTED_CALL, count matches
    multi = {cid: g for cid, g in by_callsite.items() if len(g) > 1}
    v3_bad = {cid: sorted({g["reference_type"] for g in g_})
              for cid, g_ in multi.items() if any(g["reference_type"] != "COMPUTED_CALL" for g in g_)}
    if v3_bad:
        failures.append(f"V3: {len(v3_bad)} multi-target callsites with non-COMPUTED_CALL refs")
    if len(multi) != stats["multi_target_callsite_count"]:
        failures.append(f"V3: multi-target callsites {len(multi)} != "
                        f"multi_target_callsite_count {stats['multi_target_callsite_count']}")

    # V4 kind <-> resolution <-> reference_type <-> to/to_fn
    v4_bad = Counter()
    for e in edges:
        k, r, rt, to, to_fn = (e["kind"], e["target_resolution"], e["reference_type"],
                               e["to"], e["to_fn"])
        if k == "CALL_INDIRECT":
            ok = r == "UNRESOLVED" and rt is None and to is None and to_fn is None
        elif k == "CALL_COMPUTED":
            ok = r == "COMPUTED_CANDIDATE" and rt is not None and rt.startswith("COMPUTED")
        elif k == "CALL_UNRESOLVED":
            ok = r == "DIRECT" and rt is not None and not rt.startswith("COMPUTED") and to_fn is None
        elif k == "CALL_DIRECT":
            ok = r == "DIRECT" and rt is not None and not rt.startswith("COMPUTED") and to_fn is not None
        else:
            ok = False
        if not ok:
            v4_bad[k] += 1
    if v4_bad:
        failures.append(f"V4: kind/resolution/reference_type/to_fn inconsistencies: {dict(v4_bad)}")

    # V5 counts == db_metadata
    kind_counts = Counter(e["kind"] for e in edges)
    res_counts = Counter(e["target_resolution"] for e in edges)
    # normalize JSON null to the "null" string key used in db_metadata
    rt_counts = Counter((e["reference_type"] or "null") for e in edges)
    if len(edges) != stats["edge_count"]:
        failures.append(f"V5: edge_count {len(edges)} != {stats['edge_count']}")
    if dict(kind_counts) != stats["kind_counts"]:
        failures.append(f"V5: kind counts {dict(kind_counts)} != {stats['kind_counts']}")
    if dict(res_counts) != stats["target_resolution_counts"]:
        failures.append(f"V5: resolution counts {dict(res_counts)} != {stats['target_resolution_counts']}")
    if dict(rt_counts) != stats["reference_type_counts"]:
        failures.append(f"V5: reference_type counts {dict(rt_counts)} != {stats['reference_type_counts']}")

    # V6 determined edges
    determined = [e for e in edges if e["kind"] == "CALL_DIRECT"
                  and e["target_resolution"] == "DIRECT" and e["to_fn"] is not None]
    v6_bad = [e for e in edges if e["kind"] == "CALL_DIRECT"
              and not (e["target_resolution"] == "DIRECT" and e["to_fn"] is not None)]
    if v6_bad:
        failures.append(f"V6: {len(v6_bad)} CALL_DIRECT rows without DIRECT resolution + to_fn")
    if len(determined) != stats["kind_counts"].get("CALL_DIRECT", 0):
        failures.append("V6: determined count != kind_counts.CALL_DIRECT")

    result = {
        "validation_id": "VAL-P04-001",
        "generated_at": NOW,
        "validator": "automation/validators/p04_validate_call_edges.py",
        "inputs": ["analysis/disassembly/db/call_edges.jsonl.gz",
                   "analysis/disassembly/db/db_metadata.json"],
        "independent_recount": True,
        "edges_read": len(edges),
        "unique_callsites": unique_ids,
        "multi_target_callsites": len(multi),
        "kind_counts_recomputed": dict(kind_counts),
        "target_resolution_counts_recomputed": dict(res_counts),
        "reference_type_counts_recomputed": dict(rt_counts),
        "determined_edges": len(determined),
        "checks": {
            "V1_callsite_uniqueness": "PASS" if not v1_bad and unique_ids == stats["callsite_count"] else "FAIL",
            "V2_target_index_contiguous": "PASS" if not v2_bad else "FAIL",
            "V3_multi_target_all_computed": "PASS" if not v3_bad and len(multi) == stats["multi_target_callsite_count"] else "FAIL",
            "V4_field_consistency": "PASS" if not v4_bad else "FAIL",
            "V5_counts_match_metadata": "PASS" if not failures or all(not f.startswith("V5") for f in failures) else "FAIL",
            "V6_determined_edges": "PASS" if not v6_bad else "FAIL",
        },
        "failures": failures,
        "verdict": "PASS" if not failures else "FAIL",
    }
    (REPO / "analysis/disassembly/call_edges_validation.json").write_text(
        json.dumps(result, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    print(json.dumps({k: v for k, v in result.items() if k != "validator"}, indent=1, ensure_ascii=False))
    return 0 if not failures else 1


if __name__ == "__main__":
    sys.exit(main())
