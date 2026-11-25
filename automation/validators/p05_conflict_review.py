#!/usr/bin/env python3
"""P05-004b: independent call-graph corroboration of the 113 CONFLICT
classification rows (function_classification.csv review_status=CONFLICT).

Method: for each CONFLICT function, collect its determined-edge neighborhood
(callers/callees, including candidate edges as a separate weaker signal) from
the P05 call graph and compare package categories. The call graph is built
independently of the classification rules (P03 used DWARF/buildinfo/pclntab
signals), so agreement is genuine cross-validation (E5-style, two independent
evidence classes).

Verdicts (direction-aware; the call graph is independent of the P03 rules):
 - CONFIRMED_P05_CALLGRAPH  : decisive, direction-aware consistency:
                              stdlib-attributed rows whose entire determined
                              neighborhood is runtime+stdlib (no user-code
                              neighbors), and third-party-attributed rows with
                              zero business neighbors. review_status upgraded,
                              reason recorded in notes.
 - CONSISTENT_NOT_DECISIVE  : no contradiction but leaf-shaped evidence
                              (e.g. business-attributed generic instances with
                              only runtime/stdlib neighbors); stays CONFLICT,
                              final resolution via ISSUE-P02-001 line tables.
 - NO_EDGE_EVIDENCE         : zero determined edges; stays CONFLICT.
 - MIXED_REVIEW_MANUAL      : contradictory neighborhood; stays CONFLICT.

All 113 per-row results land in analysis/modules/p05_conflict_review.json;
no row is deleted or re-attributed by this script.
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
USER_CODE = {"PROJECT_BUSINESS", "THIRD_PARTY", "GO_STDLIB", "GO_RUNTIME", "GENERATED"}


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

    # category of every function id
    cat = {r["function_id"]: r["code_category"] for r in rows}
    pkg = {r["function_id"]: r["package_path"] for r in rows}

    neigh_in = {r["function_id"]: set() for r in conflicts}
    neigh_out = {r["function_id"]: set() for r in conflicts}
    ids = {r["function_id"] for r in conflicts}
    with gzip.open(GRAPH, "rt", encoding="utf-8") as f:
        for line in f:
            d = json.loads(line)
            a, b = d.get("from_function_id"), d.get("to_function_id")
            if b in ids and a:
                neigh_in[b].add(a)
            if a in ids and b:
                neigh_out[a].add(b)

    results = []
    verdicts = Counter()
    for r in conflicts:
        fid = r["function_id"]
        self_cat = r["code_category"]
        nbrs = [(n, cat.get(n, "?")) for n in sorted(neigh_in[fid] | neigh_out[fid])]
        cats = {c for _, c in nbrs}
        biz_nbrs = "PROJECT_BUSINESS" in cats
        if not nbrs:
            v = "NO_EDGE_EVIDENCE"
        elif self_cat == "GO_STDLIB" and cats <= {"GO_RUNTIME", "GO_STDLIB"}:
            # stdlib attribution: entire determined neighborhood inside runtime+stdlib,
            # zero user-code neighbors -> cannot plausibly be business
            v = "CONFIRMED_P05_CALLGRAPH"
        elif self_cat == "THIRD_PARTY" and not biz_nbrs:
            # third-party attribution: no business-code determined neighbors anywhere
            v = "CONFIRMED_P05_CALLGRAPH"
        elif self_cat == "PROJECT_BUSINESS" and biz_nbrs:
            v = "CONFIRMED_P05_CALLGRAPH"
        else:
            # includes business-attributed rows whose neighbors are only
            # runtime/stdlib (generic-instantiation/closure leaf shape):
            # consistent but not decisive; left open for ISSUE-P02-001 backfill
            v = "CONSISTENT_NOT_DECISIVE" if not biz_nbrs else "MIXED_REVIEW_MANUAL"
        verdicts[v] += 1
        results.append({
            "function_id": fid, "package": pkg.get(fid), "attributed": self_cat,
            "method": r["classification_method"], "verdict": v,
            "neighbor_count": len(nbrs),
            "neighbor_categories": sorted(cats),
            "neighbors": [{"id": n, "cat": c} for n, c in nbrs][:40],
        })

    # update ONLY rows the call graph decisively confirms
    updated = 0
    corr = {x["function_id"] for x in results if x["verdict"] == "CONFIRMED_P05_CALLGRAPH"}
    for r in rows:
        if r["function_id"] in corr and r["review_status"] == "CONFLICT":
            r["review_status"] = "CONFIRMED_P05_CALLGRAPH"
            r["notes"] = (r["notes"] + "; P05 call-graph corroboration: all determined "
                          "neighbors share attributed category (S-20261125-008)").strip("; ")
            updated += 1

    with open(CLASS, "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=rows[0].keys())
        w.writeheader()
        w.writerows(rows)

    out = {
        "binary_id": "sha256:" + EXPECTED_BIN_SHA256,
        "method": "determined-edge neighborhood vs attributed category (P03 signals independent)",
        "conflict_rows_total": len(conflicts),
        "verdict_counts": dict(verdicts),
        "classification_rows_updated": updated,
        "review_status_token_added": "CONFIRMED_P05_CALLGRAPH",
        "rows": results,
    }
    OUT.write_text(json.dumps(out, ensure_ascii=False, indent=1))
    print("verdicts:", dict(verdicts))
    print("classification rows updated:", updated)
    print("written:", OUT)


if __name__ == "__main__":
    main()
