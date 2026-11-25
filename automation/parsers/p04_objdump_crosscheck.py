#!/usr/bin/env python3
"""P04: measured cross-check of go tool objdump vs the Ghidra unified DB
(AUDIT P04-D, ISSUE-P04-004).

Inputs (all registered repo artifacts or fresh tool runs stored in-repo):
 - analysis/disassembly/samples/objdump_fresh/*.txt   go1.24.9 `go tool objdump`
   single-symbol exports for the 9 P04 samples (fresh re-runs; two of them
   byte-identical to the v1 committed outputs, see report)
 - analysis/disassembly/db/instructions.jsonl.gz (v1; instruction stream
   unchanged by the v1.1 rebuild)
 - tracking/csv/function_master.csv (pclntab ground truth: entry/size/name)

Per sample it measures: entry agreement, instruction-address set equality,
per-address instruction-byte equality, direct jump/call target agreement
(numeric 0x targets compared directly; SYM(SB) targets resolved via
function_master), and Go source-line coverage (objdump-only capability).
Result: analysis/disassembly/objdump_crosscheck.json
"""
import csv
import gzip
import json
import re
from datetime import datetime, timezone
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
OUT = REPO / "analysis/disassembly"
NOW = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")

FRESH = OUT / "samples/objdump_fresh"
OBJDUMP_FILES = {
    "FUNC-0xa5e200": "cacheRepo_Client.txt",
    "FUNC-0xe07040": "processMain.txt",
    "FUNC-0xd2f980": "ServeHTTP.txt",
    "FUNC-0x8c08c0": "Init_func1.txt",
    "FUNC-0x7ccfa0": "atomic_CAS.txt",
    "FUNC-0x43cbc0": "runtime_gopanic.txt",
    "FUNC-0x8c0b40": "type_eq_RedisConfig.txt",
    "FUNC-0x401000": "cgo_getaddrinfo.txt",
    "FUNC-0x470400": "morestackc.txt",
}


def parse_objdump(path: Path):
    """Return (symbol, [(addr, bytes, mnemonic, operands, srcline), ...])."""
    sym = None
    rows = []
    for ln in path.read_text(encoding="utf-8").splitlines():
        if ln.startswith("TEXT "):
            m = re.match(r"TEXT (.+?)\(SB\)", ln)
            sym = m.group(1) if m else ln
            continue
        ln = ln.rstrip()
        if not ln.strip():
            continue
        parts = [p for p in ln.split("\t") if p.strip()]
        if len(parts) < 3:
            continue
        try:
            addr = int(parts[1].strip(), 16)
        except ValueError:
            continue  # not an instruction row (cgo rows carry loc ":-1"; gate on addr parse)
        loc = parts[0].strip()
        raw_bytes = parts[2].strip().lower()
        rest = parts[3].strip() if len(parts) > 3 else ""
        toks = rest.split(None, 1)
        mnem = toks[0] if toks else ""
        ops = toks[1] if len(toks) > 1 else ""
        rows.append((addr, raw_bytes, mnem, ops, loc))
    return sym, rows


def load_ghidra_instructions(entry_hex: str):
    rows = {}
    with gzip.open(REPO / "analysis/disassembly/db/instructions.jsonl.gz", "rt") as f:
        for line in f:
            r = json.loads(line)
            if r["func"] == entry_hex:
                rows[int(r["addr"], 16)] = (r["mnemonic"], r["bytes"], r["flows"])
    return rows


def main() -> int:
    samples = {s["function_id"]: s for s in
               json.loads((OUT / "p04_samples.json").read_text(encoding="utf-8"))["samples"]}
    master = {}
    name_to_entry = {}
    with (REPO / "tracking/csv/function_master.csv").open(newline="", encoding="utf-8") as f:
        for r in list(csv.reader(f))[1:]:
            master[int(r[4], 16)] = (r[0], r[2], int(r[6]))
            name_to_entry.setdefault(r[2], int(r[4], 16))

    results = {}
    for fid, fname in sorted(OBJDUMP_FILES.items()):
        s = samples[fid]
        entry = int(s["entry"], 16)
        sym, orows = parse_objdump(FRESH / fname)
        grows = load_ghidra_instructions(s["entry"])

        o_addrs = {r[0] for r in orows}
        g_addrs = set(grows)
        common = o_addrs & g_addrs
        only_o = sorted(o_addrs - g_addrs)
        only_g = sorted(g_addrs - o_addrs)

        bytes_cmp = 0
        bytes_mis = []
        ob_bytes = {r[0]: r[1] for r in orows}
        for a in sorted(common):
            gb = grows[a][1]
            bytes_cmp += 1
            if ob_bytes[a] != gb:
                bytes_mis.append({"addr": hex(a), "objdump": ob_bytes[a], "ghidra": gb})

        # direct jump/call target agreement
        tgt_checked = 0
        tgt_agree = 0
        tgt_bad = []
        flows_by_addr = {a: grows[a][2] for a in common}
        for (a, raw_b, mnem, ops, loc) in orows:
            if a not in common or not (mnem.startswith("J") or mnem.startswith("CALL")):
                continue
            m = re.search(r"0x([0-9a-f]+)", ops)
            targets = []
            if m:
                targets = [int(m.group(1), 16)]
            else:
                msym = re.search(r"([A-Za-z0-9_./\[\]\*\(\)\-\u0080-￿]+)\(SB\)", ops)
                if msym and msym.group(1) in name_to_entry:
                    targets = [name_to_entry[msym.group(1)]]
            for t in targets:
                tgt_checked += 1
                if hex(t) in flows_by_addr.get(a, []):
                    tgt_agree += 1
                else:
                    tgt_bad.append({"at": hex(a), "mnemonic": mnem, "objdump_target": hex(t),
                                    "ghidra_flows": flows_by_addr.get(a, [])})

        src_lines = sum(1 for r in orows if not r[4].endswith(":-1") or r[4].startswith("<autogenerated>:") is False)
        src_real = sum(1 for r in orows if re.match(r"^[^:<]+\.go:-?\d+$", r[4]))
        entry_agrees = bool(orows) and orows[0][0] == entry

        addr_equal = not only_o and not only_g
        # classify objdump-only rows: NOP padding vs real instructions Ghidra's
        # body omits (measured difference characterization, AUDIT P04-D)
        ob_by_addr = {r[0]: r for r in orows}
        only_detail = [{"addr": hex(a), "mnemonic": ob_by_addr[a][2], "bytes": ob_by_addr[a][1],
                        "src": ob_by_addr[a][4]} for a in only_o[:20]]
        only_nops = sum(1 for a in only_o if ob_by_addr[a][2].startswith(("NOP", "NOPL", "NOPW")))
        only_real = len(only_o) - only_nops
        ok = addr_equal and not bytes_mis and not tgt_bad
        results[fid] = {
            "category": s["tool_category"],
            "symbol": sym,
            "pclntab_name": s["name"],
            "objdump_file": f"analysis/disassembly/samples/objdump_fresh/{fname}",
            "objdump_entry_agrees": entry_agrees,
            "objdump_instructions": len(orows),
            "ghidra_instructions": len(g_addrs),
            "address_sets_equal": addr_equal,
            "common_addresses": len(common),
            "only_in_objdump": [hex(a) for a in only_o[:10]],
            "only_in_ghidra": [hex(a) for a in only_g[:10]],
            "only_in_objdump_count": len(only_o),
            "only_in_ghidra_count": len(only_g),
            "only_in_objdump_nop_padding": only_nops,
            "only_in_objdump_real_instructions": only_real,
            "only_in_objdump_detail": only_detail,
            "difference_nature": ("no difference" if addr_equal else
                                  ("ghidra function body excludes NOP padding / trailing bytes that go objdump "
                                   "decodes within the pclntab extent" if only_real == 0 else
                                   "real instruction divergence: Ghidra body omits decodable non-NOP instructions "
                                   "inside the pclntab extent (see detail)")),
            "bytes_compared": bytes_cmp,
            "bytes_mismatch_count": len(bytes_mis),
            "bytes_mismatch_samples": bytes_mis[:5],
            "direct_targets_checked": tgt_checked,
            "direct_targets_agree": tgt_agree,
            "target_disagreements": tgt_bad[:10],
            "objdump_source_line_rows": src_real,
            "ghidra_source_lines_in_export": 0,
            "verdict": "PASS" if ok else "MISMATCHES_RECORDED",
        }
        print(f"{fid} {s['tool_category']}: {results[fid]['verdict']} "
              f"(addrs {len(orows)} vs {len(g_addrs)}, bytes_mis {len(bytes_mis)}, "
              f"targets {tgt_agree}/{tgt_checked})", flush=True)

    doc = {
        "generated_at": NOW,
        "go_tool": "go1.24.9 linux/amd64 `go tool objdump -s <anchored regexp>` on original/app",
        "ghidra_side": "analysis/disassembly/db/instructions.jsonl.gz (DB v1 stream; unchanged in v1.1)",
        "target_resolution": ("numeric 0x targets compared directly; SYM(SB) targets resolved via "
                              "function_master name map (first occurrence; ambiguous names noted below)"),
        "reproducibility": ("fresh runs of runtime.gopanic and cacheRepo.Client are byte-identical "
                            "(modulo trailing whitespace) to the committed v1 outputs objdump_runtime_gopanic.txt "
                            "and objdump_*_cacheRepo_*_Client.txt"),
        "summary": {
            "samples_measured": len(results),
            "verdict_pass": sum(1 for r in results.values() if r["verdict"] == "PASS"),
            "total_bytes_mismatch": sum(r["bytes_mismatch_count"] for r in results.values()),
            "total_target_disagreements": sum(len(r["target_disagreements"]) for r in results.values()),
            "total_only_in_objdump": sum(r["only_in_objdump_count"] for r in results.values()),
            "total_only_in_objdump_nop_padding": sum(r["only_in_objdump_nop_padding"] for r in results.values()),
            "total_real_instruction_divergence": sum(r["only_in_objdump_real_instructions"] for r in results.values()),
            "note_ghidra_source_lines": ("go objdump carries Go source file:line; the Ghidra DB export does not "
                                         "record DWARF line info (pclntab line-table backfill is ISSUE-P02-001, P05/P06)"),
        },
        "results": results,
    }
    (OUT / "objdump_crosscheck.json").write_text(json.dumps(doc, indent=1, ensure_ascii=False) + "\n",
                                                 encoding="utf-8")
    print(json.dumps(doc["summary"], indent=1))
    return 0


if __name__ == "__main__":
    import sys
    sys.exit(main())
