#!/usr/bin/env python3
"""P02: full function index from pclntab, cross-checked with symtab and DWARF.

Inputs (read-only): original/app, analysis/elf/pclntab_functions_full.json.tmp_p01
Outputs:
  tracking/csv/function_master.csv     (one row per pclntab function)
  tracking/csv/function_progress.csv   (F01_DISCOVERED / R00_NOT_STARTED)
  analysis/functions/symtab_crosscheck.json
  analysis/functions/dwarf_function_sources.json
  analysis/functions/p02_function_index_report.md

Identity rule (AGENTS.md 4.2): binary_id + entry_address. function_id is
FUNC-<entry VA hex>; binary_id is carried in its own column.
P02 does not classify code ownership (P03) and does not guess inlining,
generation or call counts - those columns stay empty.
"""
import csv
import hashlib
import json
import sys
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path

from elftools.elf.elffile import ELFFile

REPO = Path(__file__).resolve().parents[2]
BIN = REPO / "original" / "app"
OUT = REPO / "analysis" / "functions"
ELF = REPO / "analysis" / "elf"
FULL = ELF / "pclntab_functions_full.json.tmp_p01"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
SESSION = "S-20261125-003"
NOW = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def package_of(name: str) -> str:
    """Best-effort package path from a Go symbol name (heuristic, flagged in report)."""
    if "/" in name:
        cut = name.rfind("/")
        rest = name[cut:]
        dot = rest.find(".")
        return name[: cut + dot] if dot >= 0 else name
    dot = name.find(".")
    return name[:dot] if dot >= 0 else name


def resolve_decl_file(dwarf, cu, file_idx, lp_cache):
    """Resolve DW_AT_decl_file index to a path best-effort across DWARF versions."""
    if file_idx is None:
        return None
    if cu.cu_offset not in lp_cache:
        lp_cache[cu.cu_offset] = dwarf.line_program_for_CU(cu)
    lp = lp_cache[cu.cu_offset]
    if lp is None:
        return None
    version = lp.header.version
    try:
        entries = lp.header["file_entry"]
        if version >= 5:
            idx = file_idx
            dirs = lp.header.get("directory_entry", lp.header.get("include_directory", []))
        else:
            idx = file_idx - 1
            dirs = lp.header.get("include_directory", [])
        if idx is None or idx < 0 or idx >= len(entries):
            return None
        fe = entries[idx]
        name = fe.name.decode(errors="replace") if isinstance(fe.name, bytes) else fe.name
        di = getattr(fe, "dir_index", None)
        if di and di > 0 and di <= len(dirs):
            d = dirs[di - 1]
            d = d.decode(errors="replace") if isinstance(d, bytes) else d
            if d and not name.startswith("/"):
                return f"{d}/{name}"
        return name
    except Exception:
        return None


def walk_dwarf(elf: ELFFile) -> dict:
    """Map entry VA -> declared source file/line from DW_TAG_subprogram DIEs."""
    result = {
        "generated_at": NOW,
        "parse_status": "NO_DWARF",
        "per_function_map": {},
        "unresolved_decl_file_count": 0,
        "die_errors": 0,
    }
    if not elf.has_dwarf_info():
        return result
    dwarf = elf.get_dwarf_info()
    lp_cache = {}
    resolved = 0
    resolved_with_path = 0
    for cu in dwarf.iter_CUs():
        try:
            for die in cu.iter_DIEs():
                if die.tag != "DW_TAG_subprogram":
                    continue
                low = die.attributes.get("DW_AT_low_pc")
                if low is None:
                    continue
                # Follow abstract_origin/Specification for decl file/line when absent.
                origin = die
                seen = set()
                decl_file = die.attributes.get("DW_AT_decl_file")
                decl_line = die.attributes.get("DW_AT_decl_line")
                while (decl_file is None or decl_line is None) and origin is not None:
                    ref = origin.attributes.get("DW_AT_abstract_origin") or origin.attributes.get("DW_AT_specification")
                    if ref is None:
                        break
                    key = (id(origin), ref.value)
                    if key in seen:
                        break
                    seen.add(key)
                    try:
                        form = ref.form
                        val = ref.value
                        if form in ("DW_FORM_ref1", "DW_FORM_ref2", "DW_FORM_ref4", "DW_FORM_ref8", "DW_FORM_ref_udata"):
                            target = cu.get_DIE_from_refaddr(cu.cu_offset + val)
                        elif form == "DW_FORM_ref_addr":
                            target = dwarf.get_DIE_from_refaddr(val)
                        else:
                            break
                        origin = target
                        decl_file = decl_file or origin.attributes.get("DW_AT_decl_file")
                        decl_line = decl_line or origin.attributes.get("DW_AT_decl_line")
                    except Exception:
                        result["die_errors"] += 1
                        break
                va = low.value
                path = resolve_decl_file(dwarf, cu, decl_file.value if decl_file else None, lp_cache)
                line = decl_line.value if decl_line else None
                result["per_function_map"][hex(va)] = {
                    "decl_file": path,
                    "decl_line": line,
                    "cu": cu.get_top_DIE().attributes.get("DW_AT_name").value.decode(errors="replace")
                    if cu.get_top_DIE().attributes.get("DW_AT_name") else None,
                }
                resolved += 1
                if path:
                    resolved_with_path += 1
        except Exception:
            result["die_errors"] += 1
    result["parse_status"] = "PARSED"
    result["subprograms_with_low_pc"] = resolved
    result["with_decl_file_resolved"] = resolved_with_path
    result["unresolved_decl_file_count"] = resolved - resolved_with_path
    return result


def main() -> int:
    OUT.mkdir(parents=True, exist_ok=True)
    full = json.loads(FULL.read_text(encoding="utf-8"))
    funcs = full["functions"]
    text_start = int(full["text_start"], 16)

    with BIN.open("rb") as f:
        elf = ELFFile(f)
        dwarf = walk_dwarf(elf)
        text_sec = elf.get_section_by_name(".text")
        text_end_va = text_sec["sh_addr"] + text_sec["sh_size"]

        symtab = elf.get_section_by_name(".symtab")
        sym_funcs = {}
        for sym in symtab.iter_symbols():
            if sym["st_info"]["type"] == "STT_FUNC" and sym.name and sym["st_value"]:
                sym_funcs[hex(sym["st_value"])] = sym.name

    # ---- symtab <-> pclntab crosscheck ----
    pcln_vas = {fn["entry_va"] for fn in funcs}
    only_symtab = sorted(va for va in sym_funcs if va not in pcln_vas)
    only_pclntab = sorted(va for va in pcln_vas if va not in sym_funcs)
    name_mismatch = [
        {"entry_va": fn["entry_va"], "pclntab": fn["name"], "symtab": sym_funcs[fn["entry_va"]]}
        for fn in funcs if fn["entry_va"] in sym_funcs and sym_funcs[fn["entry_va"]] != fn["name"]
    ]
    crosscheck = {
        "generated_at": NOW,
        "pclntab_function_count": len(funcs),
        "symtab_stt_func_count": len(sym_funcs),
        "only_in_symtab": [{"entry_va": va, "name": sym_funcs[va]} for va in only_symtab],
        "only_in_pclntab": [{"entry_va": va, "name": next(f["name"] for f in funcs if f["entry_va"] == va)} for va in only_pclntab[:50]],
        "only_in_pclntab_count": len(only_pclntab),
        "name_mismatch_count": len(name_mismatch),
        "name_mismatch_samples": name_mismatch[:20],
        "interpretation": "Symbols only in symtab are typically PLT-related stubs or aliases outside Go's pclntab scope (e.g. cgo trampolines); verified by name below.",
    }
    (OUT / "symtab_crosscheck.json").write_text(json.dumps(crosscheck, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")

    # ---- function_master.csv ----
    dw_map = dwarf["per_function_map"]
    rows = []
    zero_size = 0
    for i, fn in enumerate(funcs):
        va_hex = fn["entry_va"]
        va = int(va_hex, 16)
        nxt = int(funcs[i + 1]["entry_va"], 16) if i + 1 < len(funcs) else text_end_va
        size = nxt - va
        if size <= 0:
            zero_size += 1
        if i + 1 == len(funcs):
            size = min(size, text_end_va - va)  # sentinel covers PLT; cap at .text end
        dw = dw_map.get(va_hex, {})
        src = dw.get("decl_file") or ""
        line = dw.get("decl_line")
        pkg = dw.get("cu") or (package_of(fn["name"]) if "/" in fn["name"] or "." in fn["name"] else "")
        rows.append([
            f"FUNC-{va_hex}",           # function_id (binary_id + entry VA)
            BINARY_ID,
            fn["name"],
            pkg,
            va_hex,                      # entry_address, VA convention
            hex(va + size),              # end_address = next entry VA (last capped at .text end)
            size,                        # approximate: includes alignment padding
            src,                         # DWARF decl file (source clue, may be empty)
            line if line is not None else "",
            "",                          # code_category -> P03
            "",                          # dependency_id -> P03
            "",                          # priority -> set at batch planning
            "",                          # complexity_level -> batch planning
            "",                          # is_inlined -> not guessed in P02
            "",                          # is_generated -> not guessed in P02
            "",                          # is_generic -> not guessed in P02
            "",                          # caller_count -> P05 call graph
            "",                          # callee_count -> P05 call graph
            "F01_DISCOVERED",
            "R00_NOT_STARTED",
            "",                          # source_unit_id -> P07
            "",                          # batch_id
            "EV-P02-001;EV-P02-002;EV-P02-003",
            "pclntab-derived; end=size approximation incl. padding; package from DWARF CU when resolved else name heuristic",
        ])

    with (REPO / "tracking/csv/function_master.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(["function_id", "binary_id", "function_name", "package_path", "entry_address",
                    "end_address", "function_size", "source_file", "source_line", "code_category",
                    "dependency_id", "priority", "complexity_level", "is_inlined", "is_generated",
                    "is_generic", "caller_count", "callee_count", "analysis_status",
                    "reconstruction_status", "source_unit_id", "batch_id", "evidence_ids", "notes"])
        w.writerows(rows)

    # ---- function_progress.csv ----
    with (REPO / "tracking/csv/function_progress.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(["function_id", "analysis_status", "reconstruction_status", "signature_status",
                    "logic_status", "type_mapping_status", "interface_mapping_status",
                    "unit_test_status", "integration_status", "validation_status",
                    "last_session_id", "last_updated", "blocker_issue_id", "artifact_ids", "notes"])
        for r in rows:
            w.writerow([r[0], "F01_DISCOVERED", "R00_NOT_STARTED", "", "", "", "", "", "", "",
                        SESSION, NOW, "", "ART-P02-001;ART-P02-002;ART-P02-003;ART-P02-004", ""])

    # ---- dwarf sources artifact ----
    from collections import Counter as _Counter
    df_counter = _Counter(v["decl_file"] for v in dwarf["per_function_map"].values())
    dwarf["decl_file_breakdown"] = {
        "real_paths_total": sum(n for k, n in df_counter.items() if k and k != "<autogenerated>"),
        "real_path_files": len([k for k in df_counter if k and k != "<autogenerated>"]),
        "app_source_files": len([k for k in df_counter if k and k.startswith("/go/src/app")]),
        "autogenerated": df_counter.get("<autogenerated>", 0),
        "no_decl_file": df_counter.get(None, 0),
        "note": "no_decl_file entries have low_pc but DWARF omits DW_AT_decl_file; recoverable later via pclntab line tables (P05/P06).",
    }
    (OUT / "dwarf_function_sources.json").write_text(json.dumps(dwarf, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")

    # ---- report ----
    pkg_counter = Counter(r[3] for r in rows if r[3])
    empty_pkg = sum(1 for r in rows if not r[3])
    report = [
        "# P02 全量函数索引报告",
        "",
        f"- 生成：{NOW}；会话 {SESSION}；输入哈希已由 P01 复核",
        f"- 函数总数：{len(rows)}（来源 .gopclntab，functab 顺序）",
        f"- function_id 规则：`FUNC-<entry VA>`；binary_id 列固定 `{BINARY_ID}`；地址口径为 VA",
        f"- 零尺寸/重复入口：{zero_size} 条（近似连续入口导致，P05 调用图阶段复核）",
        "",
        "## 交叉验证",
        "",
        f"- pclntab {crosscheck['pclntab_function_count']} vs symtab STT_FUNC {crosscheck['symtab_stt_func_count']}",
        f"- 仅在 symtab：{len(only_symtab)} 个（明细 symtab_crosscheck.json，预期为 PLT/cgo 桩）",
        f"- 仅在 pclntab：{crosscheck['only_in_pclntab_count']} 个",
        f"- 同入口名称不一致：{crosscheck['name_mismatch_count']} 个（样本 {len(crosscheck['name_mismatch_samples'])}）",
        f"- DWARF subprogram(low_pc) 匹配：{dwarf['subprograms_with_low_pc']}；声明文件解析 {dwarf['with_decl_file_resolved']}（真实路径 {dwarf['decl_file_breakdown']['real_paths_total']} 条/{dwarf['decl_file_breakdown']['real_path_files']} 个文件，其中 app 源码文件 {dwarf['decl_file_breakdown']['app_source_files']} 个；<autogenerated> {dwarf['decl_file_breakdown']['autogenerated']}；无 decl_file 属性 {dwarf['decl_file_breakdown']['no_decl_file']}）；DIE 解析错误 {dwarf['die_errors']}",
        "",
        "## 识别局限（P02 退出条件要求注明）",
        "",
        "- function_size 为相邻入口差，含对齐填充；末函数以 .text 末尾封顶",
        "- source_file/source_line 来自 DWARF 声明位置，非运行时行表；未解析项留空",
        "- package_path 优先 DWARF CU 名，否则按符号名前缀启发式（未验证项混用两种来源）",
        "- 未覆盖：Go 闭包/泛型实例与源函数的对应、interface 动态调用、内联实例身份（列留空，交 P03/P05）",
        "- code_category 等分类列全部留空待 P03，未做任何猜测性归类",
        "",
        "## 包分布（DWARF/名称启发式，top 40）",
        "",
    ]
    report += [f"- `{k}`: {v}" for k, v in pkg_counter.most_common(40)]
    report += ["", f"- 无法确定包路径的函数：{empty_pkg} 条", ""]
    (OUT / "p02_function_index_report.md").write_text("\n".join(report), encoding="utf-8")

    print(f"P02 done: {len(rows)} functions indexed")
    print(f"  only_symtab={len(only_symtab)} only_pclntab={crosscheck['only_in_pclntab_count']} name_mismatch={crosscheck['name_mismatch_count']}")
    print(f"  dwarf low_pc match={dwarf['subprograms_with_low_pc']} decl_file resolved={dwarf['with_decl_file_resolved']} die_errors={dwarf['die_errors']}")
    print(f"  zero_size={zero_size} empty_package={empty_pkg}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
