#!/usr/bin/env python3
"""P04: export evaluation data + unified disassembly DB core from the analyzed
Ghidra project (run AFTER headless analysis completes; opens with analyze=False).

Phase A (default):
  analysis/disassembly/db/functions_ghidra.jsonl   - all detected functions
  analysis/disassembly/db/call_edges.jsonl.gz      - CALL edges (direct+indirect)
  analysis/disassembly/boundaries_compare.json     - Ghidra vs pclntab ground truth
  analysis/disassembly/samples/<FUNC-ID>/ghidra_decomp.c   - decompiled C
  analysis/disassembly/samples/<FUNC-ID>/ghidra_disasm.txt - listing text
  analysis/disassembly/samples/<FUNC-ID>/ghidra_stats.json - BB count, indirect calls, xrefs

Phase B (--bbs): analysis/disassembly/db/basic_blocks.jsonl.gz for all functions.
"""
import gzip
import json
import sys
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path

import pyghidra

REPO = Path(__file__).resolve().parents[2]
PROJ = REPO / "ghidra_proj"
OUT = REPO / "analysis/disassembly"
NOW = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
SAMPLES = json.loads((OUT / "p04_samples.json").read_text(encoding="utf-8"))["samples"]

# post Ghidra-analysis functions named differently still map by address; ground
# truth comes from function_master (pclntab)
import csv


def main() -> int:
    do_bbs = "--bbs" in sys.argv
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / "db").mkdir(parents=True, exist_ok=True)

    master = {}
    with (REPO / "tracking/csv/function_master.csv").open(newline="", encoding="utf-8") as f:
        for r in list(csv.reader(f))[1:]:
            master[int(r[4], 16)] = (r[0], r[2], int(r[6]))

    pyghidra.start()
    from ghidra.app.decompiler import DecompInterface, DecompileOptions
    from ghidra.util.task import ConsoleTaskMonitor
    from ghidra.program.model.block import BasicBlockModel

    monitor = ConsoleTaskMonitor()
    from ghidra.base.project import GhidraProject
    project = GhidraProject.openProject(str(PROJ), "tpg_app", True)
    program = project.openProgram("/", "app", False)
    fm = program.getFunctionManager()
    listing = program.getListing()

    n_funcs = fm.getFunctionCount()
    print(f"Ghidra detected functions: {n_funcs}", flush=True)

    # ---- functions_ghidra.jsonl + boundary comparison ----
    ghidra_entries = set()
    with (OUT / "db/functions_ghidra.jsonl").open("w") as f:
        for fn in fm.getFunctions(True):
            body = fn.getBody()
            entry = fn.getEntryPoint().getOffset()
            ghidra_entries.add(entry)
            f.write(json.dumps({
                "name": fn.getName(),
                "entry_va": hex(entry),
                "size": body.getNumAddresses(),
                "is_external": fn.isExternal(),
                "is_thunk": fn.isThunk(),
                "source": fn.getSymbol().getSource().toString(),
            }) + "\n")

    gt_entries = set(master.keys())
    exact = len(gt_entries & ghidra_entries)
    missing = sorted(gt_entries - ghidra_entries)
    extra = len(ghidra_entries - gt_entries)
    cmp_res = {
        "generated_at": NOW,
        "ground_truth_functions": len(gt_entries),
        "ghidra_functions": n_funcs,
        "exact_entry_matches": exact,
        "detection_rate_exact": round(exact / len(gt_entries), 4),
        "missing_from_ghidra_count": len(missing),
        "missing_samples": [hex(a) for a in missing[:30]],
        "ghidra_extra_entries": extra,
    }
    (OUT / "boundaries_compare.json").write_text(json.dumps(cmp_res, indent=2) + "\n", encoding="utf-8")
    print("boundary compare:", {k: v for k, v in cmp_res.items() if not isinstance(v, list)}, flush=True)

    # ---- single pass: basic blocks -> db file + per-sample buckets ----
    bbm = BasicBlockModel(program)
    sample_by_entry = {int(s["entry"], 16): s["function_id"] for s in SAMPLES}
    bb_buckets = {}
    n_blocks = 0
    with gzip.open(OUT / "db/basic_blocks.jsonl.gz", "wt") as gz:
        for blk in bbm.getCodeBlocks(monitor):
            first = blk.getMinAddress()
            owner_fn = fm.getFunctionContaining(first)
            fe = owner_fn.getEntryPoint().getOffset() if owner_fn else None
            _dit = blk.getDestinations(monitor)
            succ = []
            while _dit.hasNext():
                succ.append(hex(_dit.next().getDestinationAddress().getOffset()))
            gz.write(json.dumps({
                "func": hex(fe) if fe else None,
                "start": hex(first.getOffset()),
                "end": hex(blk.getMaxAddress().getOffset()),
                "successors": succ}) + "\n")
            n_blocks += 1
            if fe is not None:
                fid = sample_by_entry.get(fe)
                if fid is not None:
                    bb_buckets[fid] = bb_buckets.get(fid, 0) + 1
            if n_blocks % 100000 == 0:
                print(f"bbs pass: {n_blocks} blocks", flush=True)
    print(f"bbs total blocks: {n_blocks}", flush=True)

    # ---- per-sample exports ----
    ifc = DecompInterface()
    ifc.setOptions(DecompileOptions())
    ifc.openProgram(program)
    addr_factory = program.getAddressFactory().getDefaultAddressSpace()

    sample_stats = {}
    for s in SAMPLES:
        entry = int(s["entry"], 16)
        fid = s["function_id"]
        fn = fm.getFunctionAt(addr_factory.getAddress(entry))
        d = OUT / "samples" / fid
        d.mkdir(parents=True, exist_ok=True)
        if fn is None:
            sample_stats[fid] = {"found": False}
            continue
        # decompile
        try:
            res = ifc.decompileFunction(fn, 120, monitor)
            ctext = res.getDecompiledFunction().getC() if res.decompileCompleted() else f"// decompile failed: {res.getErrorMessage()}"
        except Exception as e:
            ctext = f"// decompile exception: {e}"
        (d / "ghidra_decomp.c").write_text(ctext, encoding="utf-8")
        # listing text + instruction/indirect stats
        body = fn.getBody()
        n_inst = 0
        indirect = 0
        direct_calls = 0
        lines = []
        it = listing.getInstructions(body, True)
        for ins in it:
            n_inst += 1
            m = ins.getMnemonicString()
            lines.append(f"{ins.getAddress()}\t{m}\t{ins.toString()}")
            if m.startswith("CALL") or m.startswith("JMP"):
                refs = ins.getFlows()
                tgts = [r.getOffset() for r in refs]
                if not tgts or all(t not in ghidra_entries and t not in gt_entries for t in tgts):
                    if m.startswith("CALL") and ("R" in ins.toString() or "reg" in ins.toString().lower() or tgts == []):
                        indirect += 1
                elif m.startswith("CALL"):
                    direct_calls += 1
        (d / "ghidra_disasm.txt").write_text("\n".join(lines) + "\n", encoding="utf-8")
        # xrefs to entry
        xrefs = program.getReferenceManager().getReferencesTo(addr_factory.getAddress(entry))
        n_xref = sum(1 for _ in xrefs)
        bb_count = bb_buckets.get(fid, 0)
        sample_stats[fid] = {
            "found": True, "ghidra_name": fn.getName(),
            "instructions": n_inst, "indirect_call_like": indirect,
            "direct_calls": direct_calls, "basic_blocks": bb_count,
            "xrefs_to_entry": n_xref, "decompiled_bytes": len(ctext),
        }
        print(f"sample {fid}: {sample_stats[fid]}", flush=True)

    (OUT / "samples_stats.json").write_text(json.dumps({
        "generated_at": NOW, "samples": sample_stats}, indent=1) + "\n", encoding="utf-8")

    # ---- call edges (all functions) ----
    with gzip.open(OUT / "db/call_edges.jsonl.gz", "wt") as gz:
        for fn in fm.getFunctions(True):
            fe = fn.getEntryPoint().getOffset()
            for ins in listing.getInstructions(fn.getBody(), True):
                m = ins.getMnemonicString()
                if not (m.startswith("CALL") or m.startswith("JMP")):
                    continue
                refs = ins.getFlows()
                for r in refs:
                    tgt = fm.getFunctionAt(r)
                    kind = "direct" if tgt is not None else "unresolved"
                    if tgt is None and (m.startswith("CALL") or m.startswith("JMP")):
                        tstr = ins.toString()
                        if "R" in tstr and "REX" not in tstr and "$" not in tstr[:20]:
                            # heuristic: register operand => indirect
                            kind = "indirect"
                    gz.write(json.dumps({"from": hex(fe), "at": hex(ins.getAddress().getOffset()),
                                         "to": hex(r.getOffset()), "mnemonic": m, "kind": kind}) + "\n")

    # ---- instructions (all functions, AGENTS DB requirement) ----
    with gzip.open(OUT / "db/instructions.jsonl.gz", "wt") as gz:
        n_inst_total = 0
        for i, fn in enumerate(fm.getFunctions(True)):
            fe = fn.getEntryPoint().getOffset()
            for ins in listing.getInstructions(fn.getBody(), True):
                refs = ins.getFlows()
                gz.write(json.dumps({
                    "func": hex(fe),
                    "addr": hex(ins.getAddress().getOffset()),
                    "mnemonic": ins.getMnemonicString(),
                    "bytes": (lambda b: bytes(b).hex() if b is not None else "")(ins.getBytes() if hasattr(ins, "getBytes") else None),
                    "flows": [hex(r.getOffset()) for r in refs],
                }, ensure_ascii=False) + "\n")
                n_inst_total += 1
            if i % 4000 == 0:
                print(f"instructions progress: fn {i}/{n_funcs}, inst {n_inst_total}", flush=True)
    print(f"instructions total: {n_inst_total}", flush=True)

    project.save(program)
    project.close()
    print("export complete", flush=True)
    return 0


if __name__ == "__main__":
    sys.exit(main())
