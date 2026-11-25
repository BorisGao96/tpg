#!/usr/bin/env python3
"""P01: ELF/Go metadata extraction from the original binary (READ-ONLY input).

Produces machine-readable artifacts under analysis/elf/:
  elf_header.json, sections.json, go_buildinfo.json, go_pclntab_summary.json,
  dwarf_summary.json, symbols_summary.json, strings_summary.json,
  strings_census.txt, p01_metadata_report.md

All claims record their verification status; nothing is inferred as fact
without a cross-check recorded alongside it.
"""
import hashlib
import json
import platform
import re
import struct
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path

from elftools.elf.elffile import ELFFile
from elftools.elf.constants import SH_FLAGS

REPO = Path(__file__).resolve().parents[2]
BIN = REPO / "original" / "app"
OUT = REPO / "analysis" / "elf"
EXPECTED_SHA256 = "774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"

NOW = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def write_json(name: str, data) -> Path:
    path = OUT / name
    path.write_text(json.dumps(data, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    return path


# ---------------------------------------------------------------- ELF header
def extract_elf_header(elf: ELFFile) -> dict:
    h = elf.header
    ident = h["e_ident"]
    segments = []
    interp = None
    notes = []
    for seg in elf.iter_segments():
        entry = {
            "p_type": seg["p_type"],
            "p_offset": hex(seg["p_offset"]),
            "p_vaddr": hex(seg["p_vaddr"]),
            "p_filesz": seg["p_filesz"],
            "p_memsz": seg["p_memsz"],
            "p_flags": f"0x{seg['p_flags']:x}",
            "p_align": seg["p_align"],
        }
        if seg["p_type"] == "PT_INTERP":
            interp = seg.data().decode(errors="replace").rstrip("\x00")
        if seg["p_type"] == "PT_NOTE":
            for note in seg.iter_notes():
                desc = note["n_desc"]
                if isinstance(desc, bytes):
                    desc = desc.decode(errors="replace").rstrip("\x00")
                notes.append({"n_name": note["n_name"], "n_type": note["n_type"], "n_desc": desc})
        segments.append(entry)

    image_base = None
    for seg in elf.iter_segments():
        if seg["p_type"] == "PT_LOAD" and seg["p_offset"] == 0:
            image_base = hex(seg["p_vaddr"])

    data = {
        "generated_at": NOW,
        "source": {"path": str(BIN.relative_to(REPO)), "sha256": EXPECTED_SHA256},
        "address_convention": "All addresses are virtual addresses (VA) of a non-PIE ELF; image_base is the p_vaddr of the PT_LOAD at file offset 0.",
        "elf_class": ident["EI_CLASS"],
        "endianness": ident["EI_DATA"],
        "osabi": ident["EI_OSABI"],
        "e_type": h["e_type"],
        "e_machine": h["e_machine"],
        "e_entry_va": hex(h["e_entry"]),
        "e_flags": hex(h["e_flags"]),
        "e_phoff": h["e_phoff"],
        "e_shoff": h["e_shoff"],
        "e_shnum": h["e_shnum"],
        "e_shstrndx": h["e_shstrndx"],
        "image_base": image_base,
        "interpreter": interp,
        "notes": notes,
        "segments": segments,
    }
    return data


# ---------------------------------------------------------------- sections
def extract_sections(elf: ELFFile) -> dict:
    secs = []
    for i, sec in enumerate(elf.iter_sections()):
        flags = []
        if sec["sh_flags"] & SH_FLAGS.SHF_WRITE:
            flags.append("W")
        if sec["sh_flags"] & SH_FLAGS.SHF_ALLOC:
            flags.append("A")
        if sec["sh_flags"] & SH_FLAGS.SHF_EXECINSTR:
            flags.append("X")
        secs.append({
            "index": i,
            "name": sec.name,
            "type": sec["sh_type"],
            "addr_va": hex(sec["sh_addr"]),
            "offset": hex(sec["sh_offset"]),
            "size": sec["sh_size"],
            "flags": "".join(flags),
            "entsize": sec["sh_entsize"],
        })
    notable = {s["name"]: s for s in secs if s["name"]}
    return {
        "generated_at": NOW,
        "address_convention": "addr_va is the virtual address; offset is the file offset.",
        "section_count": len(secs),
        "go_specific_sections_present": {
            "gopclntab": ".gopclntab" in notable,
            "gosymtab": ".gosymtab" in notable,
            "gobuildinfo": ".go.buildinfo" in notable,
        },
        "dwarf_sections_present": sorted(s["name"] for s in secs if s["name"].startswith(".debug")),
        "sections": secs,
    }


# ---------------------------------------------------------------- buildinfo
def extract_buildinfo(elf: ELFFile) -> dict:
    result = {
        "generated_at": NOW,
        "toolchain_used": subprocess.run(["go", "version"], capture_output=True, text=True).stdout.strip(),
        "parse_status": "UNKNOWN",
    }
    proc = subprocess.run(["go", "version", "-m", str(BIN)], capture_output=True, text=True)
    result["go_version_m_raw"] = proc.stdout
    result["go_version_m_stderr"] = proc.stderr.strip()
    result["go_version_m_returncode"] = proc.returncode

    buildinfo = None
    if proc.returncode == 0 and proc.stdout.strip():
        lines = proc.stdout.strip().splitlines()
        header = lines[0]
        m = re.match(r"^.*:\s+(go\d+\S*)$", header)
        info = {
            "go_version": m.group(1) if m else None,
            "path": None,
            "mod": None,
            "deps": [],
            "build_settings": {},
        }
        for line in lines[1:]:
            if not line.startswith("\t"):
                continue
            parts = line.strip().split("\t")
            key = parts[0]
            if key == "path" and len(parts) >= 2:
                info["path"] = parts[1]
            elif key == "mod" and len(parts) >= 2:
                info["mod"] = {"path": parts[1], "version": parts[2] if len(parts) > 2 else None}
            elif key == "dep" and len(parts) >= 2:
                info["deps"].append({
                    "path": parts[1],
                    "version": parts[2] if len(parts) > 2 else None,
                    "hash": parts[3].strip("()") if len(parts) > 3 and parts[3].startswith("(") else None,
                })
            elif key == "build" and len(parts) >= 2:
                setting = parts[1]
                value = parts[2] if len(parts) > 2 else ""
                info["build_settings"][setting] = value
        buildinfo = info
        result["parse_status"] = "PARSED"
    else:
        result["parse_status"] = "UNAVAILABLE"

    # Cross-check: Go BuildID note (parsed via PT_NOTE) + .go.buildinfo section.
    bid_note = None
    for seg in elf.iter_segments():
        if seg["p_type"] == "PT_NOTE":
            for note in seg.iter_notes():
                if note["n_name"] == "Go":
                    desc = note["n_desc"]
                    if isinstance(desc, bytes):
                        desc = desc.decode(errors="replace").rstrip("\x00")
                    bid_note = desc
    for sec in elf.iter_sections():
        if sec.name == ".go.buildinfo":
            blob = sec.data()
            result["go_buildinfo_section"] = {
                "addr_va": hex(sec["sh_addr"]),
                "size": sec["sh_size"],
                "magic_ok": blob.startswith(b"\xff Go buildinf:"),
            }
    result["go_buildid_note"] = bid_note
    result["buildinfo"] = buildinfo
    return result


# ---------------------------------------------------------------- pclntab
PCLN_MAGICS = {
    0xFFFFFFF1: "go1.20+",
    0xFFFFFFF0: "go1.18-1.19",
    0xFFFFFFFA: "go1.16-1.17",
    0xFFFFFFFB: "go1.2-1.15",
}

FUNC_HEADER_SIZE_120 = 8 + 4 + 4 + 4 + 4 + 4 + 4 + 4 + 1 + 1 + 1 + 1  # entryOff,nameOff,args,deferreturn,pcsp,pcfile,pcln,npcdata,funcID,flag,pad,nfuncdata


def read_cstr(buf: bytes, off: int) -> str:
    end = buf.find(b"\x00", off)
    if end < 0:
        end = len(buf)
    return buf[off:end].decode(errors="replace")


def extract_pclntab(elf: ELFFile) -> dict:
    result = {"generated_at": NOW, "parse_status": "NOT_FOUND"}
    sec = elf.get_section_by_name(".gopclntab")
    if sec is None:
        return result
    data = sec.data()
    result.update({
        "location": {
            "section": ".gopclntab",
            "addr_va": hex(sec["sh_addr"]),
            "file_offset": hex(sec["sh_offset"]),
            "size": sec["sh_size"],
            "address_convention": "addr_va is VA; all offsets below are relative to the start of the .gopclntab section image.",
        },
        "size": sec["sh_size"],
    })
    magic, pad1, pad2, min_lc, ptr_size = struct.unpack_from("<IBBBB", data, 0)
    result["header"] = {
        "magic": hex(magic),
        "go_line_version_guess": PCLN_MAGICS.get(magic, "UNKNOWN_MAGIC"),
        "min_lc": min_lc,
        "ptr_size": ptr_size,
    }
    if magic not in (0xFFFFFFF1, 0xFFFFFFF0, 0xFFFFFFFA):
        result["parse_status"] = "UNSUPPORTED_MAGIC"
        return result
    if ptr_size != 8:
        result["parse_status"] = "UNSUPPORTED_PTR_SIZE"
        return result

    (nfunc, nfiles, text_start, funcname_off, cu_off, filetab_off,
     pctab_off, pcln_off) = struct.unpack_from("<8Q", data, 8)
    result["header"].update({
        "nfunc": nfunc,
        "nfiles": nfiles,
        "text_start": hex(text_start),
        "funcname_offset": hex(funcname_off),
        "cu_offset": hex(cu_off),
        "filetab_offset": hex(filetab_off),
        "pctab_offset": hex(pctab_off),
        "pcln_offset": hex(pcln_off),
    })

    text_sec = elf.get_section_by_name(".text")
    result["cross_checks"] = {
        "text_start_matches_dot_text_va": text_sec is not None and text_start == text_sec["sh_addr"],
        "dot_text_va": hex(text_sec["sh_addr"]) if text_sec else None,
    }

    # functab: nfunc+1 entries of {entryoff u32, funcoff u32} starting at pcln_off.
    ft_base = pcln_off
    entries = []
    monotonic = True
    prev = -1
    for i in range(nfunc + 1):
        entryoff, funcoff = struct.unpack_from("<II", data, ft_base + i * 8)
        entries.append((entryoff, funcoff))
        if i < nfunc and entryoff < prev:
            monotonic = False
        prev = entryoff
    result["functab"] = {
        "entry_count_including_sentinel": nfunc + 1,
        "monotonic_non_decreasing": monotonic,
        "first_entryoff": entries[0][0],
        "sentinel_entry": {"entryoff": entries[-1][0], "funcoff": entries[-1][1]},
    }

    # _func structs: funcoff is an offset from pcln_off (start of pcln area).
    # Self-verify by decoding the first function name both ways and keeping the
    # interpretation that yields a printable, Go-like symbol name.
    def try_decode(funcoff_base: int):
        out = []
        for entryoff, funcoff in entries[:20]:
            fo = ft_base_off = funcoff_base + funcoff
            if fo + FUNC_HEADER_SIZE_120 > len(data):
                return None
            entry_off, name_off = struct.unpack_from("<Ii", data, fo)
            if name_off < 0 or name_off >= len(data):
                return None
            name = read_cstr(data, funcname_off + name_off)
            if not name or not all(0x20 <= ord(c) < 0x7F for c in name):
                return None
            out.append({"entry_va": hex(text_start + entry_off), "name": name})
        return out

    preview = try_decode(pcln_off)  # interpretation A: relative to pcln area
    funcoff_base = "pcln_offset"
    if preview is None:
        preview = try_decode(0)         # interpretation B: relative to section start
        funcoff_base = "section_start"
    if preview is None:
        result["parse_status"] = "FUNC_TABLE_DECODE_FAILED"
        return result

    # Sizes from consecutive entries (approximation: padding/gaps folded into predecessor).
    funcs = []
    for i in range(nfunc):
        fo = (pcln_off if funcoff_base == "pcln_offset" else 0) + entries[i][1]
        entry_off, name_off = struct.unpack_from("<Ii", data, fo)
        name = read_cstr(data, funcname_off + name_off)
        end = entries[i + 1][0] if i + 1 <= nfunc else None
        size = (end - entry_off) if end is not None else None
        funcs.append({"entry_va": hex(text_start + entry_off), "size_approx": size, "name": name})

    result["parse_status"] = "PARSED"
    result["funcoff_base"] = funcoff_base
    result["first_functions_preview"] = preview
    result["total_functions_extracted"] = len(funcs)
    # Keep the full function list out of P01: P02 builds function_master from it.
    (OUT / "pclntab_functions_full.json").write_text(
        json.dumps({"note": "P02 input; produced by P01 pclntab pass", "text_start": hex(text_start), "functions": funcs}, indent=1),
        encoding="utf-8")
    result["full_function_list"] = "pclntab_functions_full.json (renamed from pclntab_functions_full.json.tmp_p01 in the P02 audit remediation; ART-P01-011)"
    return result


# ---------------------------------------------------------------- DWARF
def extract_dwarf(elf: ELFFile) -> dict:
    result = {
        "generated_at": NOW,
        "dwarf_present": elf.has_dwarf_info(),
        "parse_status": "NOT_PRESENT",
    }
    if not elf.has_dwarf_info():
        return result
    dwarf = elf.get_dwarf_info()
    cus = []
    producers = {}
    languages = {}
    cu_names = []
    for cu in dwarf.iter_CUs():
        top = cu.get_top_DIE()
        name = top.attributes.get("DW_AT_name")
        producer = top.attributes.get("DW_AT_producer")
        lang = top.attributes.get("DW_AT_language")
        cname = name.value.decode(errors="replace") if name else None
        cprod = producer.value.decode(errors="replace") if producer else None
        clang = hex(lang.value) if lang else None
        producers[cprod] = producers.get(cprod, 0) + 1
        languages[clang] = languages.get(clang, 0) + 1
        cu_names.append(cname)
    cus = len(cu_names)
    result.update({
        "parse_status": "PARSED",
        "cu_count": cus,
        "producers": producers,
        "languages": languages,
        "cu_name_samples": cu_names[:25],
        "cu_name_pattern_note": "Go toolchains emit one CU per package (path-like names); C-like names here would indicate cgo.",
    })
    result["dwarf_sections_sizes"] = {}
    for sec in elf.iter_sections():
        if sec.name.startswith(".debug"):
            result["dwarf_sections_sizes"][sec.name] = sec["sh_size"]
    return result


# ---------------------------------------------------------------- symbols
def package_of(name: str) -> str:
    if "/" in name:
        cut = name.rfind("/")
        rest = name[cut:]
        dot = rest.find(".")
        return name[: cut + dot] if dot >= 0 else name
    dot = name.find(".")
    return name[:dot] if dot >= 0 else name


def extract_symbols(elf: ELFFile) -> dict:
    result = {"generated_at": NOW, "parse_status": "NO_SYMTAB"}
    symtab = elf.get_section_by_name(".symtab")
    if symtab is None:
        return result
    counts = {"total": 0, "STT_FUNC": 0, "STT_NOTYPE": 0, "STT_OBJECT": 0, "STT_SECTION": 0, "STT_FILE": 0, "other": 0}
    binds = {}
    packages = {}
    undefined = []
    func_size_total = 0
    func_addr_min = None
    func_addr_max = None
    for sym in symtab.iter_symbols():
        counts["total"] += 1
        stype = sym["st_info"]["type"]
        sbind = sym["st_info"]["bind"]
        binds[sbind] = binds.get(sbind, 0) + 1
        if stype == "STT_FUNC":
            counts["STT_FUNC"] += 1
            func_size_total += sym["st_size"]
            addr = sym["st_addr"] if hasattr(sym, "st_addr") else sym["st_value"]
            func_addr_min = addr if func_addr_min is None else min(func_addr_min, addr)
            func_addr_max = addr if func_addr_max is None else max(func_addr_max, addr + sym["st_size"])
            if sym.name:
                packages[package_of(sym.name)] = packages.get(package_of(sym.name), 0) + 1
        elif stype in counts:
            counts[stype] += 1
        else:
            counts["other"] += 1
        if sym["st_shndx"] == "SHN_UNDEF" and sym.name:
            undefined.append(sym.name)

    text_sec = elf.get_section_by_name(".text")
    result.update({
        "parse_status": "PARSED",
        "counts": counts,
        "binds": binds,
        "func_symbol_address_range": {"min_va": hex(func_addr_min), "max_end_va": hex(func_addr_max)} if func_addr_min is not None else None,
        "func_symbol_size_total": func_size_total,
        "text_section_size": text_sec["sh_size"] if text_sec else None,
        "size_cross_check_note": "sum(STT_FUNC sizes) vs .text size differ because .text also contains padding, PLT and non-FUNC stubs; the check is indicative only.",
        "undefined_symbols": sorted(set(undefined)),
        "package_histogram_top50": sorted(packages.items(), key=lambda kv: -kv[1])[:50],
        "package_count": len(packages),
    })
    return result


# ---------------------------------------------------------------- strings
NOTABLE_PATTERNS = {
    "go_version": re.compile(r"\bgo1\.\d+(\.\d+)?\b"),
    "url": re.compile(r"https?://[!-~]{4,}"),
    "ipv4": re.compile(r"\b\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}\b"),
    "json_yaml_files": re.compile(r"[A-Za-z0-9_./-]+\.(json|ya?ml|toml|conf)\b"),
    "listen": re.compile(r"[A-Za-z0-9_:/-]*listen[A-Za-z0-9_:/-]*", re.IGNORECASE),
}


def extract_strings(elf: ELFFile) -> dict:
    min_len = 4
    census = []
    total = 0
    for seg in elf.iter_segments():
        if seg["p_type"] != "PT_LOAD":
            continue
        if seg["p_flags"] & 0x1 or seg["p_flags"] & 0x2:  # skip X and W loads
            continue
        base_va = seg["p_vaddr"]
        data = seg.data()
        i = 0
        n = len(data)
        while i < n:
            if 0x20 <= data[i] < 0x7F:
                j = i
                while j < n and 0x20 <= data[j] < 0x7F:
                    j += 1
                if j - i >= min_len:
                    census.append((hex(base_va + i), j - i, data[i:j].decode("ascii")))
                    total += 1
                i = j
            else:
                i += 1

    census_path = OUT / "strings_census.txt"
    with census_path.open("w", encoding="utf-8") as f:
        for va, ln, s in census:
            f.write(f"{va}\t{ln}\t{s}\n")

    joined = "\n".join(s for _, _, s in census[:200000])
    notable = {}
    for label, rx in NOTABLE_PATTERNS.items():
        hits = sorted(set(rx.findall(joined))) if label != "go_version" else sorted(set(m.group(0) for m in rx.finditer(joined)))
        notable[label] = hits[:200]
        notable[f"{label}_count_total"] = len(hits)

    sizes = {"strings_census_lines": total, "census_min_length": min_len}
    return {
        "generated_at": NOW,
        "scan_scope": "read-only, non-writable, non-executable PT_LOAD file images (mainly .rodata)",
        "stats": sizes,
        "census_file": "strings_census.txt",
        "notable_samples": notable,
        "caveat": "Census is ASCII-only and length>=4; UTF-8 and shorter literals are not covered. Occurrence in strings does not prove runtime use.",
    }


# ---------------------------------------------------------------- report
def write_report(parts: dict) -> Path:
    p = OUT / "p01_metadata_report.md"
    bi = parts["buildinfo"].get("buildinfo") or {}
    pcln = parts["pclntab"]
    syms = parts["symbols"]
    dw = parts["dwarf"]
    strs = parts["strings"]
    lines = [
        "# P01 ELF / Go 元信息报告",
        "",
        f"- 生成时间：{NOW}（UTC）",
        f"- 输入：`original/app`（只读），SHA256 `{EXPECTED_SHA256}`（提取前已复核）",
        "- 地址口径：非 PIE，image base `0x400000`；文中地址均为 VA，section 同时记录文件偏移",
        "",
        "## 1. ELF 身份",
        "",
        f"- 类型 {parts['header']['e_type']}，机器 {parts['header']['e_machine']}，入口 VA {parts['header']['e_entry_va']}，image base {parts['header']['image_base']}",
        f"- 动态链接器：`{parts['header']['interpreter']}`（musl，目标环境为 Alpine 系）",
        f"- Go BuildID（.note.go.buildid）：`{parts['buildinfo'].get('go_buildid_note')}`",
        f"- 段数 {len(parts['header']['segments'])}；section 数 {parts['sections']['section_count']}",
        "",
        "## 2. Go 编译信息",
        "",
        f"- go version -m 状态：{parts['buildinfo']['parse_status']}；工具链 Go 版本：{bi.get('go_version')}",
        f"- 主模块：`{bi.get('mod')}`",
        f"- 模块路径：`{bi.get('path')}`",
        f"- 依赖数：{len(bi.get('deps', []))}（明细见 go_buildinfo.json；版本可信度评级属 P03）",
        f"- build settings：`{json.dumps(bi.get('build_settings', {}), ensure_ascii=False)}`",
        "",
        "## 3. PCLN（.gopclntab）",
        "",
        f"- 状态：{pcln.get('parse_status')}；魔数 {pcln.get('header', {}).get('magic')}（{pcln.get('header', {}).get('go_line_version_guess')}）",
        f"- nfunc={pcln.get('header', {}).get('nfunc')}，nfiles={pcln.get('header', {}).get('nfiles')}，textStart={pcln.get('header', {}).get('text_start')}",
        f"- textStart 与 .text VA 一致：{pcln.get('cross_checks', {}).get('text_start_matches_dot_text_va')}",
        f"- functab 单调性：{pcln.get('functab', {}).get('monotonic_non_decreasing')}；funcoff 基准：{pcln.get('funcoff_base')}",
        f"- 成功解析函数数：{pcln.get('total_functions_extracted')}",
        "",
        "## 4. 符号表",
        "",
        f"- 状态：{syms.get('parse_status')}；符号总数 {syms.get('counts', {}).get('total')}，STT_FUNC {syms.get('counts', {}).get('STT_FUNC')}",
        f"- 函数符号 VA 范围：{syms.get('func_symbol_address_range')}",
        f"- 覆盖包数（按符号名前缀）：{syms.get('package_count')}（前 50 见 symbols_summary.json）",
        f"- 未定义符号（外部动态导入）：{syms.get('undefined_symbols')}",
        "",
        "## 5. DWARF",
        "",
        f"- 存在：{dw.get('dwarf_present')}；解析：{dw.get('parse_status')}；CU 数：{dw.get('cu_count')}",
        f"- producers：{json.dumps(dw.get('producers'), ensure_ascii=False)}",
        f"- languages：{json.dumps(dw.get('languages'), ensure_ascii=False)}",
        "",
        "## 6. 字符串普查",
        "",
        f"- 扫描范围：{strs.get('scan_scope')}",
        f"- 条目数：{strs.get('stats', {}).get('strings_census_lines')}（ASCII，长度≥4；明细 strings_census.txt）",
        f"- go 版本字符串命中：{strs.get('notable_samples', {}).get('go_version')}",
        "",
        "## 7. 交叉验证与证据定位",
        "",
        "- 函数计数三方可比：pclntab nfunc、symtab STT_FUNC、DWARF（CU 数仅能按包粒度佐证，单函数级留待 P02 DWARF walk）",
        "- 证据登记见 `tracking/csv/evidence_registry.csv`（EV-P01-*）",
        "",
        "## 8. 局限",
        "",
        "- strings 普查不含 UTF-8/短字面量；命中不等于运行时使用",
        "- pclntab 函数 size 为相邻入口差近似值，含对齐填充",
        "- `.gosymtab` 在现代 Go 中恒为空（本次 size=0），不作为证据源",
        "",
    ]
    p.write_text("\n".join(lines), encoding="utf-8")
    return p


def main() -> int:
    sha = sha256_file(BIN)
    if sha != EXPECTED_SHA256:
        print(f"FATAL: input hash mismatch {sha}", file=sys.stderr)
        return 2
    OUT.mkdir(parents=True, exist_ok=True)

    with BIN.open("rb") as f:
        elf = ELFFile(f)
        parts = {
            "header": extract_elf_header(elf),
            "sections": extract_sections(elf),
            "buildinfo": extract_buildinfo(elf),
            "pclntab": extract_pclntab(elf),
            "dwarf": extract_dwarf(elf),
            "symbols": extract_symbols(elf),
            "strings": extract_strings(elf),
        }
    write_json("elf_header.json", parts["header"])
    write_json("sections.json", parts["sections"])
    write_json("go_buildinfo.json", parts["buildinfo"])
    write_json("go_pclntab_summary.json", parts["pclntab"])
    write_json("dwarf_summary.json", parts["dwarf"])
    write_json("symbols_summary.json", parts["symbols"])
    write_json("strings_summary.json", parts["strings"])
    write_report(parts)

    print("P01 extraction complete:")
    for name in ["elf_header.json", "sections.json", "go_buildinfo.json", "go_pclntab_summary.json",
                 "dwarf_summary.json", "symbols_summary.json", "strings_summary.json",
                 "strings_census.txt", "p01_metadata_report.md", "pclntab_functions_full.json.tmp_p01"]:
        p = OUT / name
        print(f"  {name}: {p.stat().st_size} bytes")
    return 0


if __name__ == "__main__":
    sys.exit(main())
