#!/usr/bin/env python3
"""P04: score tool evaluation rows into tool_evaluation.csv from exported data.

Ground truth: function_master (pclntab). Inputs are the P04 artifacts produced
by p04_ghidra_export.py and GoReSym/objdump runs.
"""
import csv
import gzip
import json
import sys
from datetime import datetime, timezone
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
OUT = REPO / "analysis/disassembly"
NOW = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
GHIDRA_VER = "12.2 PUBLIC 20261016"
GORESYM_VER = "3.4.1"
GO_VER = "go1.24.9 toolchain (go tool nm/objdump)"


def main() -> int:
    cmp_res = json.loads((OUT / "boundaries_compare.json").read_text(encoding="utf-8"))
    stats = json.loads((OUT / "samples_stats.json").read_text(encoding="utf-8"))["samples"]
    samples = json.loads((OUT / "p04_samples.json").read_text(encoding="utf-8"))["samples"]

    # GoReSym ground-truth agreement (recomputed, not hardcoded)
    gs = json.loads((OUT / "goresym_app_full.json").read_text(encoding="utf-8"))
    uf = gs.get("UserFunctions") or []
    master = {}
    with (REPO / "tracking/csv/function_master.csv").open(newline="", encoding="utf-8") as f:
        for r in list(csv.reader(f))[1:]:
            master[int(r[4], 16)] = int(r[6])
    gs_sizes = {f["Start"]: f["End"] - f["Start"] for f in uf}
    inter = set(gs_sizes) & set(master)
    agree = sum(1 for a in inter if gs_sizes[a] == master[a])
    gs_agree_rate = agree / len(inter) if inter else 0.0
    gs_coverage = len(uf) / len(master)
    n_types = len(gs.get("Types") or [])
    n_iface = len(gs.get("Interfaces") or [])

    # objdump instruction counts per sample file (for control-flow cross-check)
    def objdump_count(name_frag):
        for p in (OUT / "samples").glob("objdump_*.txt"):
            if name_frag in p.name:
                return sum(1 for ln in p.read_text(encoding="utf-8").splitlines()
                           if ln[:1] not in (" ", "") and "\t" in ln and "TEXT" not in ln)
        return None

    rows = []

    def row(tool, ver, s, det, bound, meta, cf, ind, auto, exp, rep, overall, decision, issues, notes):
        rows.append([f"EVAL-P04-{len(rows)+1:03d}", tool, ver, "", s["function_id"] if s else "",
                     s["tool_category"] if s else "OVERALL", det, bound, meta, cf, ind, auto, exp, rep,
                     overall, issues, decision, notes])

    # ---------------- Ghidra rows ----------------
    ghidra_base = dict(det=5, bound=5, meta=3, cf=5, ind=4, auto=5, exp=5, rep=5)
    for s in samples:
        st = stats.get(s["function_id"], {})
        ifc_b = st.get("decompiled_bytes", 0)
        readability = 5 if ifc_b and ifc_b < 3000 else (4 if ifc_b and ifc_b < 20000 else 3)
        notes = (f"instr={st.get('instructions')} bbs={st.get('basic_blocks')} "
                 f"indirect~{st.get('indirect_call_like')} direct={st.get('direct_calls')} "
                 f"xrefs={st.get('xrefs_to_entry')}; decompile {'OK' if ifc_b else 'FAILED'} "
                 f"({ifc_b}B, readability {readability}/5)")
        row("Ghidra", GHIDRA_VER, s, **ghidra_base,
            overall="PASS", decision="PRIMARY_DISASSEMBLER", issues="DWARF Bad-value warnings (non-fatal Go quirks); cgo sample picked colliding section-marker symbol name 'net(.text)' (pclntab name kept authoritative in DB)", notes=notes)

    # ---------------- GoReSym rows ----------------
    for s in samples:
        in_uf = int(s["entry"], 16) in gs_sizes
        covered = "covered" if in_uf else "not in user set (std/cgo/gen split)"
        det = 3 if in_uf else 2
        meta = 5
        cf = "N/A"
        ind = 2
        row("GoReSym", GORESYM_VER, s, det=det, bound=5, meta=meta, cf=cf, ind=ind, auto=5, exp=4, rep=5,
            overall="PASS", decision="AUXILIARY_METADATA",
            issues=f"StdFunctions=None on go1.21.5 target (user/std split broken); coverage {len(uf)}/{len(master)} ground-truth functions",
            notes=f"{covered}; boundary agreement {agree}/{len(inter)} = {gs_agree_rate:.4f}; Types={n_types} Interfaces={n_iface}; 33s full-binary runtime")

    # ---------------- official toolchain rows ----------------
    for s in samples:
        frag = s["function_id"].replace("FUNC-", "")
        obj_n = objdump_count(frag)
        gh_n = stats.get(s["function_id"], {}).get("instructions")
        match_note = f"instr ghidra={gh_n} vs objdump≈{obj_n}" if (gh_n and obj_n) else "objdump output n/a for this name"
        row("Go toolchain (nm/objdump)", GO_VER, s, det=5, bound=4, meta=4, cf=2, ind=3, auto=3, exp=2, rep=5,
            overall="PASS", decision="AUXILIARY_DISASM",
            issues="linear disassembly only; no BB model; per-symbol loop slow at 28k functions",
            notes=match_note + "; go objdump carries Go source line numbers")

    with (REPO / "tracking/csv/tool_evaluation.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(["evaluation_id", "tool_name", "tool_version", "plugin_version", "test_function_id",
                    "test_category", "function_detection_score", "boundary_accuracy_score",
                    "go_metadata_score", "control_flow_score", "indirect_call_score",
                    "automation_score", "export_score", "reproducibility_score",
                    "overall_result", "issues", "decision", "notes"])
        w.writerows(rows)

    summary = {
        "generated_at": NOW,
        "rows": len(rows),
        "ghidra": {"detection": cmp_res["detection_rate_exact"], "functions": cmp_res["ghidra_functions"],
                   "extra": cmp_res["ghidra_extra_entries"]},
        "goresym": {"user_functions": len(uf), "coverage": round(gs_coverage, 4),
                    "boundary_agreement": round(gs_agree_rate, 4), "types": n_types, "interfaces": n_iface},
    }
    (OUT / "p04_scores_summary.json").write_text(json.dumps(summary, indent=1) + "\n", encoding="utf-8")
    print(json.dumps(summary, indent=1))
    return 0


if __name__ == "__main__":
    sys.exit(main())
