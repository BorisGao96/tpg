#!/usr/bin/env python3
"""P05-004b: call-graph CONSISTENCY review of the 113 CONFLICT classification
rows (function_classification.csv review_status=CONFLICT).

R1 REMEDIATION (external audit S-20261125-009, audit finding 1): the first
version of this script promoted 91 rows to CONFIRMED_P05_CALLGRAPH — 73 of
them on the argument "THIRD_PARTY with no business neighbors", which is mere
absence of counter-evidence, not positive attribution evidence; the 18
GO_STDLIB rows rested on neighborhood consistency while the determined call
graph is itself incomplete (10,435 unresolved indirect callsites). That
promotion was RETRACTED: function_classification.csv was restored bit-identical
to its registered v2 content (sha256 verified against ART-P03-001 v2), and
this script NO LONGER WRITES ANY TRACKING CSV. It only records per-row
consistency observations for future reference.

Verdicts (descriptive only; they never change classification):
 - CONSISTENT_NOT_DECISIVE : determined-edge neighborhood shows no direction
                             that would contradict the attribution, but the
                             graph's incompleteness (unresolved indirect
                             dispatch) means consistency cannot confirm
                             attribution. Positive/closing evidence must come
                             from P03's own signals or the ISSUE-P02-001
                             pclntab line-table backfill.
 - NO_EDGE_EVIDENCE        : zero determined edges.
 - CONTRADICTED            : a neighbor direction that conflicts with the
                             attribution (none observed in this binary).

All 113 per-row results land in analysis/modules/p05_conflict_review.json.
The 22 rows the previous version left open and the 91 rows it promoted are
all treated identically here: CONFLICT in the CSV until ISSUE-P02-001 (or
other independent positive evidence) resolves them.
"""
import csv
import gzip
import hashlib
import json
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
BINARY = ROOT / "original/app"
MANIFEST = ROOT / "config/project_manifest.json"
DB = ROOT / "analysis/disassembly/db"
MASTER = ROOT / "tracking/csv/function_master.csv"
CLASS = ROOT / "tracking/csv/function_classification.csv"
GRAPH = ROOT / "analysis/modules/call_graph_determined.jsonl.gz"
OUT = ROOT / "analysis/modules/p05_conflict_review.json"

EXPECTED_BIN_SHA256 = "774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"


def sha256_file(p: Path) -> str:
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for c in iter(lambda: f.read(1 << 20), b""):
            h.update(c)
    return h.hexdigest()


def check_pins():
    if sha256_file(BINARY) != EXPECTED_BIN_SHA256:
        raise SystemExit("FATAL: binary pin mismatch")
    if json.loads(MANIFEST.read_text())["binary_id"] != "sha256:" + EXPECTED_BIN_SHA256:
        raise SystemExit("FATAL: manifest pin mismatch")
    meta = json.loads((DB / "db_metadata.json").read_text())
    if meta["db_version"] != "v1.2" or sha256_file(MASTER) != meta["input_pins"]["function_master_sha256"]:
        raise SystemExit("FATAL: DB v1.2 / master pin mismatch")
    print("input pins OK")


def main():
    check_pins()
    rows = list(csv.DictReader(open(CLASS, newline="", encoding="utf-8")))
    conflicts = [r for r in rows if r["review_status"] == "CONFLICT"]
    print(f"CONFLICT rows: {len(conflicts)}")

    cat = {r["function_id"]: r["code_category"] for r in rows}
    pkg = {r["function_id"]: r["package_path"] for r in rows}

    neigh = {r["function_id"]: set() for r in conflicts}
    ids = {r["function_id"] for r in conflicts}
    with gzip.open(GRAPH, "rt", encoding="utf-8") as f:
        for line in f:
            d = json.loads(line)
            a, b = d.get("from_function_id"), d.get("to_function_id")
            if b in ids and a:
                neigh[b].add(a)
            if a in ids and b:
                neigh[a].add(b)

    results = []
    verdicts = Counter()
    for r in conflicts:
        fid = r["function_id"]
        self_cat = r["code_category"]
        nbrs = [(n, cat.get(n, "?")) for n in sorted(neigh[fid])]
        cats = {c for _, c in nbrs}
        if not nbrs:
            v = "NO_EDGE_EVIDENCE"
        else:
            # direction rules for CONTRADICTION only (never for promotion):
            # a business-attributed row whose only user-code neighbors are
            # third-party-only would be surprising; anything else consistent.
            contradictory = False
            if self_cat == "PROJECT_BUSINESS" and cats and \
                    cats <= {"THIRD_PARTY"}:
                contradictory = True
            v = "CONTRADICTED" if contradictory else "CONSISTENT_NOT_DECISIVE"
        verdicts[v] += 1
        results.append({
            "function_id": fid, "package": pkg.get(fid), "attributed": self_cat,
            "method": r["classification_method"], "verdict": v,
            "neighbor_count": len(nbrs),
            "neighbor_categories": sorted(cats),
            "neighbors": [{"id": n, "cat": c} for n, c in nbrs][:40],
        })

    out = {
        "binary_id": "sha256:" + EXPECTED_BIN_SHA256,
        "version": "v2 (R1 remediation S-20261125-009)",
        "method": ("determined-edge neighborhood consistency ONLY; this review "
                   "does not and must not change function_classification.csv "
                   "(R1: v1 promotion of 91 rows retracted as absence-of-"
                   "counter-evidence, not positive attribution evidence)"),
        "conflict_rows_total": len(conflicts),
        "verdict_counts": dict(verdicts),
        "csv_mutations": "NONE (by design since v2 of this script)",
        "closing_condition": ("rows stay CONFLICT until ISSUE-P02-001 pclntab "
                              "line-table backfill or other independent "
                              "positive evidence resolves them"),
        "rows": results,
    }
    OUT.write_text(json.dumps(out, ensure_ascii=False, indent=1))
    print("verdicts:", dict(verdicts))
    print("classification csv untouched:", sha256_file(CLASS)[:16], "(v2 registered hash prefix)")
    print("written:", OUT)


if __name__ == "__main__":
    main()
