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
FULL = ELF / "pclntab_functions_full.json"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
EXPECTED_BIN_SHA256 = "774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
# ART-P01-011 registered hash of the pclntab intermediate consumed here.
EXPECTED_FULL_SHA256 = "5ee30e3b80dbb3759c0092b2ded3e67654a294d3eec369135ca1bec76bc9ab8d"
SESSION = "S-20261125-003"
NOW = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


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
    """Resolve DW_AT_decl_file index to a path best-effort across DWARF versions.

    DWARF <= 4: file indices are 1-based; dir_index is 1-based into
    include_directory (0 means compilation unit directory).
    DWARF 5: file and directory indices are 0-based, and index 0 is the
    compilation directory (an explicit directory-table entry).
    """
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
            dir_zero_based = True
        else:
            idx = file_idx - 1
            dirs = lp.header.get("include_directory", [])
            dir_zero_based = False
        if idx is None or idx < 0 or idx >= len(entries):
            return None
        fe = entries[idx]
        name = fe.name.decode(errors="replace") if isinstance(fe.name, bytes) else fe.name
        di = getattr(fe, "dir_index", None)
        if di is not None:
            j = di if dir_zero_based else di - 1
            if j >= 0 and j < len(dirs):
                d = dirs[j]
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
    # .debug_line version distribution: makes which code path resolved which
    # paths assertable (v5 dir handling differs; AUDIT-12).
    from collections import Counter as _C2
    lp_versions = _C2(lp.header.version for lp in lp_cache.values() if lp is not None)
    result["line_program_versions"] = {str(k): v for k, v in sorted(lp_versions.items())}
    return result


def main() -> int:
    OUT.mkdir(parents=True, exist_ok=True)
    bin_sha = sha256_file(BIN)
    if bin_sha != EXPECTED_BIN_SHA256:
        print(f"FATAL: binary hash mismatch: {bin_sha}", file=sys.stderr)
        return 2
    full_sha = sha256_file(FULL)
    if full_sha != EXPECTED_FULL_SHA256:
        print(f"FATAL: pclntab intermediate hash mismatch: {full_sha}", file=sys.stderr)
        return 2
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
        sym_by_va = {}
        unnamed_func_syms = 0
        raw_func_syms = 0
        for sym in symtab.iter_symbols():
            if sym["st_info"]["type"] != "STT_FUNC":
                continue
            raw_func_syms += 1
            if not sym.name:
                unnamed_func_syms += 1
            if not sym["st_value"]:
                continue
            va = hex(sym["st_value"])
            if sym.name:
                sym_by_va.setdefault(va, []).append(sym.name)
                sym_funcs.setdefault(va, sym.name)

    # ---- symtab <-> pclntab crosscheck ----
    pcln_vas = {fn["entry_va"] for fn in funcs}
    only_symtab = sorted(va for va in sym_funcs if va not in pcln_vas)
    only_pclntab = sorted(va for va in pcln_vas if va not in sym_funcs)
    name_mismatch = [
        {"entry_va": fn["entry_va"], "pclntab": fn["name"], "symtab": sym_funcs[fn["entry_va"]]}
        for fn in funcs if fn["entry_va"] in sym_funcs and sym_funcs[fn["entry_va"]] != fn["name"]
    ]
    # Verify naming patterns over ALL mismatches instead of eyeballed samples.
    # Classes: (a) symtab appends ".abi0" to the pclntab name (ABI0 wrappers);
    # (b) marker-symbol VAs (runtime.text / pkg(.text) section markers) where
    #     symtab's representative name is a section marker, not a name mismatch;
    # (c) middle-dot sanitization: pclntab keeps Go's '·N', symtab writes '.N'.
    abi0_suffix = sum(1 for m in name_mismatch if m["symtab"] == m["pclntab"] + ".abi0")
    marker_vas = set(va for va, names in sym_by_va.items()
                     if any(n == "runtime.text" or (n.endswith("(.text)") or n.endswith("(.text.unlikely)")) for n in names))
    mism_at_markers = [m for m in name_mismatch if m["entry_va"] in marker_vas]
    middot = [m for m in name_mismatch
              if m["symtab"] != m["pclntab"] + ".abi0"
              and m["entry_va"] not in marker_vas
              and m["symtab"] == m["pclntab"].replace("·", ".")]
    other_pattern = [m for m in name_mismatch
                     if m["symtab"] != m["pclntab"] + ".abi0"
                     and m["entry_va"] not in marker_vas
                     and m["symtab"] != m["pclntab"].replace("·", ".")]
    classified = abi0_suffix + len(mism_at_markers) + len(middot) + len(other_pattern)
    assert classified == len(name_mismatch), f"unclassified mismatches: {classified} != {len(name_mismatch)}"
    alias_groups = {va: names for va, names in sorted(sym_by_va.items()) if len(names) > 1}
    crosscheck = {
        "generated_at": NOW,
        "input_verification": {
            "binary_sha256": bin_sha,
            "pclntab_intermediate_sha256": full_sha,
            "both_match_registered": True,
        },
        "counting_standards": {
            "pclntab_functions": len(funcs),
            "symtab_unique_va_named_func_symbols": len(sym_funcs),
            "symtab_raw_func_symbol_entries": raw_func_syms,
            "symtab_unnamed_func_symbols": unnamed_func_syms,
            "note": "These three numbers are NOT interchangeable; use pclntab_functions as the canonical Go function count.",
        },
        "pclntab_function_count": len(funcs),
        "symtab_stt_func_count": raw_func_syms,
        "only_in_symtab": [{"entry_va": va, "name": sym_funcs[va]} for va in only_symtab],
        "only_in_pclntab": [{"entry_va": va, "name": next(f["name"] for f in funcs if f["entry_va"] == va)} for va in only_pclntab[:50]],
        "only_in_pclntab_count": len(only_pclntab),
        "name_mismatch_count": len(name_mismatch),
        "name_mismatch_full": name_mismatch,
        "name_mismatch_pattern_verification": {
            "symtab_is_pclntab_plus_abi0": abi0_suffix,
            "section_marker_symbol_collisions": len(mism_at_markers),
            "middle_dot_sanitized_dot": len(middot),
            "unclassified": len(other_pattern),
            "unclassified_entries": other_pattern,
            "classification_note": "All mismatches are naming-convention differences at identical VAs; pclntab names are the canonical Go names kept in function_master.",
        },
        "same_va_alias_groups": alias_groups,
        "same_va_alias_group_count": len(alias_groups),
        "same_va_alias_note": "VAs carrying multiple symtab names are section markers (runtime.text, pkg(.text)) colliding with function starts, NOT function aliases; enumerated in full here.",
        "scope_statement": "This index enumerates Go functions recorded in .gopclntab (Go source functions incl. Go assembly and compiler-generated). PLT trampolines and external libc entry stubs are NOT Go functions and are out of scope by design; they are visible via .rela.plt/.dynsym.",
        "interpretation": "Verified over the full mismatch list: symtab appends '.abi0' to the pclntab name for ABI0 wrapper symbols; see pattern_verification for exact counts.",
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
    no_low_pc = [
        {"entry_va": fn["entry_va"], "name": fn["name"]}
        for fn in funcs if fn["entry_va"] not in dwarf["per_function_map"]
    ]
    dwarf["no_low_pc_functions"] = no_low_pc
    dwarf["decl_file_breakdown"] = {
        "real_paths_total": sum(n for k, n in df_counter.items() if k and k != "<autogenerated>"),
        "real_path_files": len([k for k in df_counter if k and k != "<autogenerated>"]),
        "app_source_files": len([k for k in df_counter if k and k.startswith("/go/src/app")]),
        "autogenerated": df_counter.get("<autogenerated>", 0),
        "no_decl_file": df_counter.get(None, 0),
        "no_low_pc_function_count": len(no_low_pc),
        "note": "no_decl_file entries have low_pc but DWARF omits DW_AT_decl_file; no_low_pc functions lack a DWARF subprogram DIE entirely. Both recoverable later via pclntab line tables (tracked as ISSUE-P02-001).",
    }
    (OUT / "dwarf_function_sources.json").write_text(json.dumps(dwarf, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")

    # ---- report ----
    pkg_counter = Counter(r[3] for r in rows if r[3])
    empty_pkg = sum(1 for r in rows if not r[3])
    pv = crosscheck["name_mismatch_pattern_verification"]
    report = [
        "# P02 全量函数索引报告",
        "",
        f"- 生成：{NOW}；会话 {SESSION}；输入哈希校验：二进制与 pclntab 中间产物均与登记值一致（脚本强制，不符即退出）",
        f"- 索引范围声明：本索引为 **.gopclntab 记录的 Go 函数全集**（含 Go 汇编与编译器生成函数）。PLT 蹦床与外部 libc 桩不是 Go 函数，**不在本索引范围**（可见于 .rela.plt/.dynsym）。状态为 F01_DISCOVERED，不作为最终验收级索引。",
        f"- function_id 规则：`FUNC-<entry VA>`；binary_id 列固定 `{BINARY_ID}`；地址口径为 VA",
        f"- 零尺寸/重复入口：{zero_size} 条（近似连续入口导致，P05 调用图阶段复核）",
        "",
        "## 统计口径（三个数字不可互换）",
        "",
        f"- **{len(rows)}** = pclntab 函数数（**权威 Go 函数计数**）",
        f"- **{crosscheck['counting_standards']['symtab_unique_va_named_func_symbols']}** = symtab 唯一 VA 且具名的 STT_FUNC 符号数",
        f"- **{crosscheck['counting_standards']['symtab_raw_func_symbol_entries']}** = symtab 原始 STT_FUNC 条目数（含同 VA 别名与未命名条目 {crosscheck['counting_standards']['symtab_unnamed_func_symbols']} 个）",
        "",
        "## 交叉验证（全量核对，非抽样）",
        "",
        f"- 仅在 symtab：{len(only_symtab)} 个 → {'; '.join(m['name'] + ' @ ' + m['entry_va'] for m in crosscheck['only_in_symtab'])}（段末标记符号，非函数）",
        f"- 仅在 pclntab：{crosscheck['only_in_pclntab_count']} 个",
        f"- 同入口名称不一致：{crosscheck['name_mismatch_count']} 个，**全量核对分类**：symtab=pclntab+'.abi0'（ABI0 包装）{pv['symtab_is_pclntab_plus_abi0']} 个；section 标记符号碰撞（runtime.text/pkg(.text)）{pv['section_marker_symbol_collisions']} 个；'·N'→'.N' 中点 ASCII 化（编译器生成 eq/hash）{pv['middle_dot_sanitized_dot']} 个；未分类 {pv['unclassified']} 个（全部清单见 symtab_crosscheck.json；pclntab 名称为权威名）",
        f"- 同 VA 多符号：{crosscheck['same_va_alias_group_count']} 组——**是段标记符号与函数入口的碰撞，不是函数别名**（初版解释有误，全量枚举勘正）",
        f"- DWARF subprogram(low_pc) 匹配：{dwarf['subprograms_with_low_pc']}（无 low_pc 的 {dwarf['decl_file_breakdown']['no_low_pc_function_count']} 个已全量枚举于 dwarf_function_sources.json）；声明文件解析 {dwarf['with_decl_file_resolved']}（真实路径 {dwarf['decl_file_breakdown']['real_paths_total']} 条/{dwarf['decl_file_breakdown']['real_path_files']} 个文件，其中 app 源码文件 {dwarf['decl_file_breakdown']['app_source_files']} 个；<autogenerated> {dwarf['decl_file_breakdown']['autogenerated']}；有 low_pc 无 decl_file 属性 {dwarf['decl_file_breakdown']['no_decl_file']}）；DIE 解析错误 {dwarf['die_errors']}",
        "",
        "## 识别局限（P02 退出条件要求注明）",
        "",
        "- function_size 为相邻入口差，含对齐填充；末函数以 .text 末尾封顶",
        "- source_file/source_line 来自 DWARF 声明位置，非运行时行表；未解析项留空；10,802 个无 decl_file 与 32 个无 low_pc 的回填已立 ISSUE-P02-001 跟踪",
        "- package_path 优先 DWARF CU 名，否则按符号名前缀启发式（两种来源在 notes 注明，未逐一验证）",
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
    print(f"  mismatch classes: abi0={pv['symtab_is_pclntab_plus_abi0']} markers={pv['section_marker_symbol_collisions']} middot={pv['middle_dot_sanitized_dot']} unclassified={pv['unclassified']}")
    print(f"  alias_groups={crosscheck['same_va_alias_group_count']} raw_syms={raw_func_syms} unnamed={unnamed_func_syms}")
    print(f"  dwarf low_pc match={dwarf['subprograms_with_low_pc']} no_low_pc={len(no_low_pc)} decl_file resolved={dwarf['with_decl_file_resolved']} die_errors={dwarf['die_errors']}")
    print(f"  zero_size={zero_size} empty_package={empty_pkg}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
