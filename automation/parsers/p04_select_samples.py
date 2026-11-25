#!/usr/bin/env python3
"""P04: deterministic representative-sample selection per AGENTS section 6.

Eight categories, PROJECT_BUSINESS preferred, key runtime functions included.
Every pick is rule-based and recorded with its rationale + pclntab ground
truth (entry VA / approx size) so tool scores are auditable.
"""
import csv
import json
import sys
from datetime import datetime, timezone
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
MASTER = REPO / "tracking/csv/function_master.csv"
CLS = REPO / "tracking/csv/function_classification.csv"
OUT = REPO / "analysis/disassembly"
NOW = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def main() -> int:
    OUT.mkdir(parents=True, exist_ok=True)
    with MASTER.open(newline="", encoding="utf-8") as f:
        master = {r[0]: r for r in list(csv.reader(f))[1:]}

    with CLS.open(newline="", encoding="utf-8") as f:
        cls = list(csv.reader(f))
    ch = {n: i for i, n in enumerate(cls[0])}
    rows = []
    for r in cls[1:]:
        m = master[r[0]]
        rows.append({
            "function_id": r[0],
            "name": m[2],
            "pkg": m[3],
            "entry": m[4],
            "size": int(m[6]),
            "category": r[1],
            "dep": r[3],
            "conf": r[5],
            "review": r[7],
        })

    biz = sorted((r for r in rows if r["category"] == "PROJECT_BUSINESS"), key=lambda r: r["entry"])
    gen = sorted((r for r in rows if r["category"] == "GENERATED"), key=lambda r: r["entry"])
    runtime = sorted((r for r in rows if r["category"] == "GO_RUNTIME"), key=lambda r: r["entry"])
    samples = []

    def add(r, cat, why):
        samples.append({
            "function_id": r["function_id"], "name": r["name"], "pkg": r["pkg"],
            "entry": r["entry"], "size": r["size"], "tool_category": cat,
            "attribution_category": r["category"], "selection_rationale": why,
        })

    # 1 ordinary: small deterministic business function, non-generic
    ord_r = next((r for r in biz if 24 <= r["size"] <= 48 and "[" not in r["name"]), None)
    if ord_r:
        add(ord_r, "ordinary", "24-48B PROJECT_BUSINESS non-generic function; simple body")

    # 2 complex control flow: largest business function
    if biz:
        big = max(biz, key=lambda r: r["size"])
        add(big, "complex_control_flow", f"largest PROJECT_BUSINESS function ({big['size']}B)")

    # 3 interface dynamic dispatch: business name carries Handle/Serve
    iface_r = next((r for r in biz if any(k in r["name"] for k in ("Handle", "Serve", "handle"))), None)
    if iface_r:
        add(iface_r, "interface_dynamic", "business handler; expected itab-driven interface calls")

    # 4 closure: business .func name
    clo_r = next((r for r in biz if ".func" in r["name"]), None)
    if clo_r:
        add(clo_r, "closure", "PROJECT_BUSINESS function literal (.func)")

    # 5 generic instance: prefer a business-tree instance (app/...), else the
    # stdlib-template instance instantiated into the app tree
    gen_r = next((r for r in biz if "[" in r["name"] and r["name"].startswith("app/")), None)
    if not gen_r:
        gen_r = next((r for r in biz if "[" in r["name"]), None)
    if gen_r:
        add(gen_r, "generic_instance", "PROJECT_BUSINESS-tree generic instance")

    # 6 defer/panic/recover: business recover middleware; runtime.gopanic anyway
    rec_r = next((r for r in biz if "Recover" in r["name"] or "recover" in r["name"]), None)
    if rec_r:
        add(rec_r, "defer_panic_recover", "business recover helper (defer/recover user)")
    pan = next((r for r in runtime if r["name"] == "runtime.gopanic"), None)
    if pan:
        add(pan, "defer_panic_recover", "key runtime function runtime.gopanic")

    # 7 compiler generated: GENERATED row for an app type or app -fm wrapper
    gen_fn = next((r for r in gen if r["name"].startswith("type:.eq.app/")), None) or \
             next((r for r in gen if "app" in r["name"]), None) or (gen[0] if gen else None)
    if gen_fn:
        add(gen_fn, "compiler_generated", "GENERATED row (type eq/hash or wrapper)")

    # 8 cgo: cgo support function
    cgo = next((r for r in runtime if r["name"].startswith(("_cgo_", "x_cgo_")) ), None)
    if cgo:
        add(cgo, "cgo", "cgo support function (CGO_ENABLED=1 binary)")

    extra_runtime = next((r for r in runtime if r["name"] == "runtime.morestack_noctxt" or r["name"].startswith("runtime.morestack")), None)
    if extra_runtime:
        add(extra_runtime, "ordinary", "key runtime asm function (morestack)")

    out = {
        "generated_at": NOW,
        "rule": "AGENTS section 6 representative samples; deterministic picks with rationale",
        "sample_count": len(samples),
        "samples": samples,
    }
    (OUT / "p04_samples.json").write_text(json.dumps(out, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    for s in samples:
        print(f"{s['tool_category']:22s} {s['function_id']} {s['name'][:60]} ({s['size']}B)")
    print("total:", len(samples))
    return 0


if __name__ == "__main__":
    sys.exit(main())
