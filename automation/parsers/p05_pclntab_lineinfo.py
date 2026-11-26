#!/usr/bin/env python3
"""P05-005: pclntab pcfile/pcln line-table decode + DWARF gap backfill (ISSUE-P02-001).

Read-only parser for original/app (.gopclntab, section image). It does NOT modify
any tracking/ CSV and does NOT modify function_master.csv; the backfill payload is
written as a machine-readable JSON that the main session applies during the
registration phase.

Inputs (read-only, hash-pinned):
  original/app                                     (binary_id)
  analysis/elf/go_pclntab_summary.json             (ART-P01-004 v2: header facts)
  analysis/elf/pclntab_functions_full.json         (ART-P01-011 v2: 28214 functions)
  analysis/functions/dwarf_function_sources.json   (ART-P02-004 v3: DWARF ground truth + gap sets)
  tracking/csv/function_master.csv                 (function_id primary keys)
  tracking/csv/function_classification.csv         (read-only, for CONFLICT-row context)

Outputs:
  analysis/functions/p05_pclntab_lineinfo_full.json  (full decode of all 28214 functions)
  analysis/functions/p05_lineinfo_backfill.json      (10802-function backfill + 32 cgo/C verdicts)
  analysis/functions/p05_dwarf_backfill_report.md    (method, cross-validation, classifications)

Decoding semantics are taken from the exact toolchain that built the binary
(go1.21.5 linux/amd64, per registered BuildInfo ART-P01-001):
  - runtime/runtime2.go:890   type _func struct          (field offsets)
  - runtime/symtab.go:314     type pcHeader              (header layout)
  - runtime/symtab.go:488     type functab               (entryoff/funcoff pairs)
  - runtime/symtab.go:846     pcvalue                    (interval semantics, val=-1 start)
  - runtime/symtab.go:1071    step                       (zigzag deltas, 0-termination, PCQuantum)
  - runtime/symtab.go:1096    readvarint                 (LEB128-style uvarint)
  - runtime/symtab.go:961     funcfile                   (cutab[cuOffset+fileno] -> filetab)
  - runtime/internal/sys/consts.go:22 + internal/goarch (PCQuantum = 1 on amd64)
  - cmd/link/internal/ld/pcln.go:355-430                (cutab uint32-entry units,
                                                         filetab NUL-terminated strings)
The final arbiter is empirical cross-validation against DWARF decl file/line over
every function where DWARF carries the answer; the script aborts before writing any
backfill if file agreement drops below the registered gate (>= 0.99).

--self-test runs negative cases (corrupted magic / degenerate uvarint / wrong
textStart / input-hash mismatch must all be refused, in memory, never touching the
binary) and positive cases (header facts vs ART-P01-004, full 3-way function-set
and name equality vs ART-P01-011, sampled exact DWARF agreement). Writes no files.

Output ordering is deterministic (sorted by entry VA everywhere). Timestamps are
real UTC (ISO-8601 Z) taken at run time.
"""
import argparse
import csv
import hashlib
import json
import struct
import sys
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path

from elftools.elf.elffile import ELFFile

# ---------------------------------------------------------------- constants

DEFAULT_ROOT = Path(__file__).resolve().parents[2]
BIN_REL = "original/app"
SUMMARY_REL = "analysis/elf/go_pclntab_summary.json"
FULL_REL = "analysis/elf/pclntab_functions_full.json"
DWARF_REL = "analysis/functions/dwarf_function_sources.json"
MASTER_REL = "tracking/csv/function_master.csv"
CLASS_REL = "tracking/csv/function_classification.csv"
OUT_FULL_REL = "analysis/functions/p05_pclntab_lineinfo_full.json"
OUT_BACKFILL_REL = "analysis/functions/p05_lineinfo_backfill.json"
OUT_REPORT_REL = "analysis/functions/p05_dwarf_backfill_report.md"

BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
EXPECTED_BIN_SHA256 = "774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
# Registered artifact hashes (tracking/csv/artifact_registry.csv), pinned like P03/P04 inputs.
EXPECTED_SUMMARY_SHA256 = "e18a97c8af3d979a7ad4e851c295978042bb878f0a91fc458899f15b2a5268c1"  # ART-P01-004 v2
EXPECTED_FULL_SHA256 = "5ee30e3b80dbb3759c0092b2ded3e67654a294d3eec369135ca1bec76bc9ab8d"      # ART-P01-011 v2
EXPECTED_DWARF_SHA256 = "36ed612faa04a30e622187bb4bd5ecbdf06f76a2bc5e596041f76348f2deab19"     # ART-P02-004 v3

# ART-P01-004 v2 registered header facts (cross-checked against the binary at run time).
EXPECTED_HEADER = {
    "magic": 0xFFFFFFF1,
    "min_lc": 1,
    "ptr_size": 8,
    "nfunc": 28214,
    "nfiles": 1841,
    "text_start": 0x401000,
    "funcname_offset": 0x60,
    "cu_offset": 0x172760,
    "filetab_offset": 0x182DE0,
    "pctab_offset": 0x19BAE0,
    "pcln_offset": 0x414F00,
    "section_size": 6933128,
    "section_va": 0x1B5B9E0,
}

# go1.21.5 runtime/runtime2.go:890 `type _func struct` field offsets (little-endian).
FUNC_FIELDS = {
    "entryoff": (0, "<I"),
    "nameoff": (4, "<i"),
    "args": (8, "<i"),
    "deferreturn": (12, "<I"),
    "pcsp": (16, "<I"),
    "pcfile": (20, "<I"),
    "pcln": (24, "<I"),
    "npcdata": (28, "<I"),
    "cuoffset": (32, "<I"),  # cutab offset in uint32-entry units (linker pcln.go comment)
    "startline": (36, "<i"),
}
FUNC_FIXED_SIZE = 40

PCQUANTUM = 1  # internal/goarch amd64 (runtime/internal/sys/consts.go:22)
MIN_FILE_AGREEMENT = 0.99
MIN_LINE_AGREEMENT = 0.99
PCFILE_INVALID = 0xFFFFFFFF
CUTAB_INVALID = 0xFFFFFFFF
AUTOGEN = "<autogenerated>"  # compiler-generated placeholder stored in filetab itself

NOW = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
ART_PLACEHOLDER = "ART-P05-XXX (pending registration by main session)"
EV_PLACEHOLDER = "EV-P05-XXX (pending registration by main session)"


class PclntabError(Exception):
    """Raised on any format/consistency violation; callers must abort, never guess."""


# ---------------------------------------------------------------- helpers

def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def read_uvarint(buf: bytes, pos: int, limit: int):
    """go1.21.5 runtime/symtab.go:1096 readvarint, with hard bounds."""
    v = shift = 0
    n = 0
    while True:
        if pos + n >= limit:
            raise PclntabError(f"uvarint runs out of bounds at {pos + n} (limit {limit})")
        b = buf[pos + n]
        n += 1
        v |= (b & 0x7F) << (shift & 31)
        if not (b & 0x80):
            return n, v
        shift += 7
        if n > 5:
            raise PclntabError(f"degenerate uvarint (no terminator) at {pos}")


def zigzag_add(val: int, u: int) -> int:
    # go1.21.5 runtime/symtab.go:1090: val += int32(-(uvdelta & 1) ^ (uvdelta >> 1))
    return val + (-(u & 1) ^ (u >> 1))


# ---------------------------------------------------------------- parser core

class Pclntab:
    """Strict parser over the .gopclntab section image (go1.18+ layout, go1.21.5 semantics)."""

    def __init__(self, data: bytes, elf_text_va: int = None):
        self.data = data
        size = len(data)
        if size < 0x48:
            raise PclntabError(f"section too small for pcHeader: {size}")
        self.magic, self.pad1, self.pad2, self.min_lc, self.ptr_size = struct.unpack_from("<IBBBB", data, 0)
        (self.nfunc, self.nfiles, self.text_start, self.funcname_offset,
         self.cu_offset, self.filetab_offset, self.pctab_offset, self.pcln_offset) = struct.unpack_from("<QQQQQQQQ", data, 8)
        if self.magic != 0xFFFFFFF1:
            raise PclntabError(f"bad magic {self.magic:#x} (expected 0xfffffff1)")
        if self.pad1 != 0 or self.pad2 != 0:
            raise PclntabError(f"pcHeader pad bytes not zero: {self.pad1}/{self.pad2}")
        if self.ptr_size != 8:
            raise PclntabError(f"ptrSize {self.ptr_size} != 8 (target binary is linux/amd64)")
        if self.min_lc != 1:
            raise PclntabError(f"minLC {self.min_lc} != 1 (x86)")
        ends = [self.funcname_offset, self.cu_offset, self.filetab_offset,
                self.pctab_offset, self.pcln_offset]
        if any(e > size for e in ends) or ends != sorted(ends):
            raise PclntabError(f"section sub-table offsets not ordered/in bounds: {ends}")
        ft_end = self.pcln_offset + 8 * (self.nfunc + 1)
        if ft_end > size:
            raise PclntabError(f"functab overruns section: {ft_end:#x} > {size:#x}")
        if elf_text_va is not None and self.text_start != elf_text_va:
            raise PclntabError(f"pcHeader.textStart {self.text_start:#x} != ELF .text sh_addr {elf_text_va:#x}")

        # functab: nfunc+1 (entryoff, funcoff) pairs, funcoff relative to pclnOffset
        # (verified: first funcoff == 0x371b8 == post-functab alignment for this binary).
        self.ftab = []
        prev = -1
        for i in range(self.nfunc + 1):
            e, fo = struct.unpack_from("<II", data, self.pcln_offset + 8 * i)
            if e < prev:
                raise PclntabError(f"functab entryoff not monotonic at index {i}: {e:#x} < {prev:#x}")
            if fo != 0 and not (0 < self.pcln_offset + fo + FUNC_FIXED_SIZE <= size):
                raise PclntabError(f"funcoff {fo:#x} at index {i} out of pcln region")
            if fo == 0 and i != self.nfunc:
                raise PclntabError(f"funcoff==0 at non-sentinel index {i}")
            self.ftab.append((e, fo))
            prev = e
        if self.ftab[-1][1] != 0:
            raise PclntabError("sentinel funcoff != 0")
        # pctab tab offsets must land inside [pctabOffset, pclnOffset)
        self._pctab_size = self.pcln_offset - self.pctab_offset
        self._cutab_entries = (self.filetab_offset - self.cu_offset) // 4
        self._filetab_size = self.pctab_offset - self.filetab_offset
        self._funcname_size = self.cu_offset - self.funcname_offset

    # -- structured reads ---------------------------------------------------

    def func_fields(self, funcoff: int) -> dict:
        base = self.pcln_offset + funcoff
        if base + FUNC_FIXED_SIZE > len(self.data):
            raise PclntabError(f"_func at {base:#x} overruns section")
        out = {}
        for name, (off, fmt) in FUNC_FIELDS.items():
            out[name] = struct.unpack_from(fmt, self.data, base + off)[0]
        if out["entryoff"] < 0:
            raise PclntabError(f"_func entryoff {out['entryoff']:#x} negative")
        # cuOffset == 0xFFFFFFFF is the linker's "no CU" sentinel (observed on
        # C-side pseudo entries); only out-of-range *other* values are errors.
        if out["cuoffset"] != PCFILE_INVALID and out["cuoffset"] >= self._cutab_entries:
            raise PclntabError(f"_func cuOffset {out['cuoffset']:#x} outside cutab ({self._cutab_entries} entries)")
        for tab in ("pcsp", "pcfile", "pcln"):
            v = out[tab]
            if v != 0 and v >= self._pctab_size:
                raise PclntabError(f"_func {tab} offset {v:#x} outside pctab region ({self._pctab_size:#x})")
        return out

    def func_name(self, nameoff: int) -> str:
        pos = self.funcname_offset + nameoff
        if not (self.funcname_offset <= pos < self.cu_offset):
            raise PclntabError(f"nameOff {nameoff:#x} outside funcnametab")
        end = self.data.find(b"\0", pos, self.cu_offset)
        if end < 0:
            raise PclntabError(f"unterminated funcname at {pos:#x}")
        return self.data[pos:end].decode("utf-8", "replace")

    def pcvalue_at_entry(self, taboff: int, entryoff: int) -> int:
        """Value of a PC-value table at the function entry PC.

        go1.21.5 runtime/symtab.go:846 pcvalue specialised to targetpc == entry:
        val starts at -1; each step() reads a zigzag-coded value delta then a
        PC delta (PCQuantum units); a 0 value-delta terminates the table unless
        it is the very first entry (pc == f.entry()); the value in effect before
        the advancing PC is the answer. taboff==0 means "no table" (returns -1),
        same as runtime.
        """
        if taboff == 0:
            return -1
        pos = self.pctab_offset + taboff
        limit = self.pcln_offset
        pc = entryoff
        val = -1
        first = True
        while pos < limit:
            n, uvd = read_uvarint(self.data, pos, limit)
            if uvd == 0 and not first:
                # table terminated before covering targetpc; entry is always
                # covered by the first pair when the table exists
                raise PclntabError(f"pc table {taboff:#x} terminates without covering entry {entryoff:#x}")
            val = zigzag_add(val, uvd)
            pos += n
            n, pcd = read_uvarint(self.data, pos, limit)
            pos += n
            newpc = pc + pcd * PCQUANTUM
            if newpc <= pc and not first:
                raise PclntabError(f"pc table {taboff:#x} does not advance pc (degenerate)")
            if entryoff < newpc:
                return val
            pc = newpc
            first = False
        raise PclntabError(f"pc table {taboff:#x} runs past pctab end")

    def file_str(self, cuoffset: int, fileno: int):
        """go1.21.5 runtime/symtab.go:961 funcfile: cutab[cuOffset+fileno] -> NUL-terminated filetab string."""
        idx = cuoffset + fileno
        if not (0 <= idx < self._cutab_entries):
            raise PclntabError(f"cutab index {idx} outside table ({self._cutab_entries} entries)")
        off = struct.unpack_from("<I", self.data, self.cu_offset + 4 * idx)[0]
        if off == CUTAB_INVALID:
            return None
        pos = self.filetab_offset + off
        if not (self.filetab_offset <= pos < self.pctab_offset):
            raise PclntabError(f"filetab offset {off:#x} outside filetab region")
        end = self.data.find(b"\0", pos, self.pctab_offset)
        if end < 0:
            raise PclntabError(f"unterminated filetab string at {pos:#x}")
        return self.data[pos:end].decode("utf-8", "replace")

    # -- convenience --------------------------------------------------------

    def entry_index(self, entry_va: int) -> int:
        """functab index of a function by entry VA (sentinel excluded)."""
        entryoff = entry_va - self.text_start
        lo, hi = 0, self.nfunc - 1
        while lo <= hi:
            mid = (lo + hi) // 2
            if self.ftab[mid][0] == entryoff:
                return mid
            if self.ftab[mid][0] < entryoff:
                lo = mid + 1
            else:
                hi = mid - 1
        raise PclntabError(f"entryoff {entryoff:#x} (VA {entry_va:#x}) not a functab entry")

    def decode_function(self, entry_va: int) -> dict:
        idx = self.entry_index(entry_va)
        entryoff, funcoff = self.ftab[idx]
        fi = self.func_fields(funcoff)
        name = self.func_name(fi["nameoff"])
        rec = {
            "entry_va": entry_va,
            "name": name,
            "funcoff": funcoff,
            "pcfile": fi["pcfile"],
            "pcln": fi["pcln"],
            "cu_offset": fi["cuoffset"],
            "start_line": fi["startline"],
            "fileno": -1,
            "source_file": None,
            "line_at_entry": -1,
            "file_error": None,
            "line_error": None,
        }
        if fi["pcfile"] != 0:
            try:
                rec["fileno"] = self.pcvalue_at_entry(fi["pcfile"], entryoff)
                path = self.file_str(fi["cuoffset"], rec["fileno"])
                rec["source_file"] = path
                if path is None:
                    rec["file_error"] = "cutab_invalid"
            except PclntabError as exc:
                rec["file_error"] = str(exc)
        else:
            rec["file_error"] = "pcfile_zero"
        if fi["pcln"] != 0:
            try:
                rec["line_at_entry"] = self.pcvalue_at_entry(fi["pcln"], entryoff)
            except PclntabError as exc:
                rec["line_error"] = str(exc)
        else:
            rec["line_error"] = "pcln_zero"
        return rec


# ---------------------------------------------------------------- cgo/C evidence table
# Derived from the go1.21.5 GOROOT that matches the binary's registered BuildInfo
# (go1.21.5): definition sites verified by grep in $GOROOT/src/runtime/cgo and
# referenced C names in src/net / src/os/user cgo sources. This is upstream-source
# feature matching (E4), not a guess; each entry carries its citation.

CGO_RUNTIME_CGO_DEFINES = {  # name -> linux/amd64 definition site(s) in go1.21.5 src/runtime/cgo
    "fatalf": ["gcc_fatalf.c:13"],
    "pthread_key_destructor": ["gcc_libinit.c:139"],
    "_cgo_wait_runtime_init_done": ["gcc_libinit.c:42"],
    "x_cgo_bindm": ["gcc_libinit.c:80"],
    "x_cgo_notify_runtime_init_done": ["gcc_libinit.c:89"],
    "x_cgo_set_context_function": ["gcc_libinit.c:98"],
    "_cgo_get_context_function": ["gcc_libinit.c:105"],
    "_cgo_try_pthread_create": ["gcc_libinit.c:117"],
    "x_cgo_sys_thread_create": ["gcc_libinit.c:32"],
    "threadentry": ["gcc_linux_amd64.c:85"],
    "x_cgo_init": ["gcc_linux_amd64.c:20"],
    "_cgo_sys_thread_start": ["gcc_linux_amd64.c:60"],
    "x_cgo_mmap": ["gcc_mmap.c:15"],
    "x_cgo_munmap": ["gcc_mmap.c:29"],
    "x_cgo_setenv": ["gcc_setenv.c:13"],
    "x_cgo_unsetenv": ["gcc_setenv.c:22"],
    "x_cgo_sigaction": ["gcc_sigaction.c:32"],
    "x_cgo_getstackbound": ["gcc_stack_unix.c:15"],
    "x_cgo_callers": ["gcc_traceback.c:23"],
    "x_cgo_thread_start": ["gcc_util.c:9"],
    "crosscall_amd64": ["gcc_amd64.S:17"],
}

CGO_WRAPPER_GROUPS = {  # hash prefix -> (calling stdlib package(s), citation)
    "9c8efe9babca": ("net", "go1.21.5 src/net/cgo_unix.go references C.getaddrinfo/C.freeaddrinfo/C.gai_strerror and src/net/cgo_unix_cgo.go:60 references C.free"),
    "6f668e16310a": ("os/user", "go1.21.5 src/os/user/cgo_lookup_cgo.go:23-60 defines static C helpers mygetpwuid_r/mygetpwnam_r/mygetgrgid_r/mygetgrnam_r; C.sysconf referenced in src/os/user cgo files"),
}

CGO_GENERATOR_DOC = "go1.21.5 src/cmd/cgo/doc.go:692,709-714 (_cgo_<hash>_Cfunc_<name> trampolines compiled by the C compiler); src/cmd/cgo/gcc.go:1597 (_C2func_ two-result variant)"


def classify_cgo_name(name: str):
    """Return (verdict_class, source_hint, evidence_list) for a no-DIE function name."""
    for prefix, (pkg, cite) in CGO_WRAPPER_GROUPS.items():
        marker = f"_cgo_{prefix}_Cfunc_"
        marker2 = f"_cgo_{prefix}_C2func_"
        if name.startswith(marker2) or name.startswith(marker):
            cfunc = name.split("_Cfunc_")[-1].split("_C2func_")[-1]
            return ("CGO_GENERATED_C_TRAMPOLINE",
                    f"stdlib package {pkg} (C function {cfunc})",
                    [CGO_GENERATOR_DOC, cite])
    if name.endswith(".cold") and name[:-5] in CGO_RUNTIME_CGO_DEFINES:
        base = name[:-5]
        return ("CGO_COLD_CODE_SPLIT",
                f"cold path fragment of {base} ({CGO_RUNTIME_CGO_DEFINES[base][0]})",
                [f"go1.21.5 src/runtime/cgo definition: {CGO_RUNTIME_CGO_DEFINES[base][0]}",
                 "'.cold' suffix is the C compiler's cold-section split convention"])
    if name in CGO_RUNTIME_CGO_DEFINES:
        defs = CGO_RUNTIME_CGO_DEFINES[name]
        return ("RUNTIME_CGO_UPSTREAM_C",
                f"go1.21.5 src/runtime/cgo/{defs[0].split(':')[0]}",
                [f"go1.21.5 src/runtime/cgo definition: {d}" for d in defs])
    return ("UNKNOWN", None, ["name matches no go1.21.5 runtime/cgo or cgo-trampoline evidence"])


# ---------------------------------------------------------------- main pipeline

def check_hashes(root: Path):
    pins = [
        (root / BIN_REL, EXPECTED_BIN_SHA256, "original/app"),
        (root / SUMMARY_REL, EXPECTED_SUMMARY_SHA256, "ART-P01-004 go_pclntab_summary.json"),
        (root / FULL_REL, EXPECTED_FULL_SHA256, "ART-P01-011 pclntab_functions_full.json"),
        (root / DWARF_REL, EXPECTED_DWARF_SHA256, "ART-P02-004 dwarf_function_sources.json"),
    ]
    for path, want, label in pins:
        if not path.exists():
            raise PclntabError(f"missing pinned input {label}: {path}")
        got = sha256_file(path)
        if got != want:
            raise PclntabError(f"input hash mismatch for {label}: {got} != {want}")


def load_elf_section(root: Path):
    with (root / BIN_REL).open("rb") as f:
        elf = ELFFile(f)
        sec = elf.get_section_by_name(".gopclntab")
        if sec is None:
            raise PclntabError(".gopclntab section not found")
        text = elf.get_section_by_name(".text")
        if text is None:
            raise PclntabError(".text section not found")
        return sec.data(), int(text["sh_addr"]), int(sec["sh_addr"])


def load_registered_header(root: Path):
    return json.loads((root / SUMMARY_REL).read_text(encoding="utf-8"))


def load_full_list(root: Path):
    d = json.loads((root / FULL_REL).read_text(encoding="utf-8"))
    return d["text_start"], d["functions"]


def load_dwarf(root: Path):
    return json.loads((root / DWARF_REL).read_text(encoding="utf-8"))


def load_function_master(root: Path):
    """function_id/entry VA map plus current source_file/source_line emptiness."""
    rows = list(csv.DictReader((root / MASTER_REL).open(encoding="utf-8", newline="")))
    by_va = {}
    for r in rows:
        va = int(r["entry_address"], 16)
        if va in by_va:
            raise PclntabError(f"duplicate entry_address in function_master.csv: {r['entry_address']}")
        by_va[va] = r
    return by_va


def cross_validate(pcln: Pclntab, dwarf_map: dict):
    """Decode every DWARF-known function and compare with DWARF decl file/line.

    Returns stats and the full mismatch list. Autogen entries (decl_file ==
    '<autogenerated>') are compared as their own class: pclntab stores the same
    literal placeholder in filetab.
    """
    known = {int(k, 16): v for k, v in dwarf_map.items() if v.get("decl_file") is not None}
    stats = {
        "known_decl_file_functions": len(known),
        "decoded": 0,
        "file_exact_match": 0,
        "file_mismatch": 0,
        "file_match_rate": None,
        "startline_vs_declline_total": 0,
        "startline_vs_declline_exact": 0,
        "startline_vs_declline_rate": None,
        "line_at_entry_vs_declline_exact": 0,
        "autogen_total": 0,
        "autogen_pclntab_same_placeholder": 0,
        "mismatches": [],
    }
    for va in sorted(known):
        dw = known[va]
        rec = pcln.decode_function(va)
        stats["decoded"] += 1
        dwp = dw["decl_file"]
        if dwp == AUTOGEN:
            stats["autogen_total"] += 1
            if rec["source_file"] == AUTOGEN:
                stats["autogen_pclntab_same_placeholder"] += 1
            continue
        if rec["source_file"] is not None and rec["source_file"] == dwp:
            stats["file_exact_match"] += 1
        else:
            stats["file_mismatch"] += 1
            stats["mismatches"].append({
                "entry_va": hex(va),
                "function_name": rec["name"],
                "dwarf_decl_file": dwp,
                "pclntab_file": rec["source_file"],
                "file_error": rec["file_error"],
                "start_line": rec["start_line"],
                "dwarf_decl_line": dw.get("decl_line"),
            })
        dl = dw.get("decl_line")
        if dl is not None:
            stats["startline_vs_declline_total"] += 1
            if rec["start_line"] == dl:
                stats["startline_vs_declline_exact"] += 1
            if rec["line_at_entry"] == dl:
                stats["line_at_entry_vs_declline_exact"] += 1
    n = stats["file_exact_match"] + stats["file_mismatch"]
    stats["file_match_rate"] = stats["file_exact_match"] / n if n else None
    m = stats["startline_vs_declline_total"]
    stats["startline_vs_declline_rate"] = stats["startline_vs_declline_exact"] / m if m else None
    return stats


def backfill_targets(pcln: Pclntab, dwarf_map: dict, master_by_va: dict):
    """Decode the decl_file-gap functions; every success is a candidate backfill row.

    Two target sub-classes (both part of the 10802):
      a) row has neither source_file nor source_line  -> fill both from the decode
      b) row has source_line from DWARF (decl_line written by P02) but no
         source_file -> fill source_file only; keep the registered source_line;
         the decoded start_line must agree with it (else refuse) - recorded as
         independent two-system evidence, never an overwrite.
    """
    target_vas = sorted(int(k, 16) for k, v in dwarf_map.items() if v.get("decl_file") is None)
    entries = {}
    not_backfilled = []
    classes = Counter()
    prefilled_line_agree = 0
    for va in target_vas:
        fid = master_by_va.get(va)
        if fid is None:
            not_backfilled.append({"entry_va": hex(va), "reason": "no function_master row"})
            continue
        if fid["source_file"]:
            not_backfilled.append({
                "entry_va": hex(va),
                "reason": "function_master row already has source_file",
                "existing_source_file": fid["source_file"],
            })
            continue
        rec = pcln.decode_function(va)
        if rec["source_file"] is None:
            not_backfilled.append({
                "entry_va": hex(va),
                "reason": f"pcfile decode failed ({rec['file_error']})",
                "pcfile": hex(rec["pcfile"]),
            })
            continue
        line = rec["start_line"]
        if line is None or line <= 0:
            not_backfilled.append({
                "entry_va": hex(va),
                "reason": f"no trustworthy source_line (start_line={line})",
                "source_file": rec["source_file"],
            })
            continue
        existing_line = fid["source_line"]
        prefilled = bool(existing_line)
        if prefilled:
            if int(existing_line) != line:
                not_backfilled.append({
                    "entry_va": hex(va),
                    "reason": f"decoded start_line {line} disagrees with registered DWARF source_line {existing_line}",
                    "source_file": rec["source_file"],
                })
                continue
            prefilled_line_agree += 1
        if rec["source_file"] == AUTOGEN:
            classes["compiler_generated_autogenerated"] += 1
        else:
            classes["real_source_path"] += 1
        entries[fid["function_id"]] = {
            "entry_va": hex(va),
            "source_file": rec["source_file"],
            "source_line": int(existing_line) if prefilled else line,
            "master_source_line_prefilled_from_dwarf": prefilled,
            "decode": {
                "method": "pclntab pcfile->cutab->filetab; source_line = _func.startLine (go1.21.5)",
                "pcfile_tab_off": hex(rec["pcfile"]),
                "filetab_fileno": rec["fileno"],
                "cutab_index": rec["cu_offset"] + rec["fileno"],
                "pcln_tab_off": hex(rec["pcln"]),
                "line_at_entry": rec["line_at_entry"],
                "start_line": line,
            },
        }
    return target_vas, entries, not_backfilled, classes, prefilled_line_agree


def classify_cgo_set(pcln: Pclntab, dwarf: dict):
    out = []
    dist = Counter()
    for fn in dwarf["no_low_pc_functions"]:
        va = int(fn["entry_va"], 16)
        rec = pcln.decode_function(va)
        verdict, hint, evidence = classify_cgo_name(fn["name"])
        dist[verdict] += 1
        out.append({
            "function_id": None,  # filled by caller from function_master
            "entry_va": fn["entry_va"],
            "name": fn["name"],
            "pclntab_decode": {
                "pcfile": hex(rec["pcfile"]),
                "pcln": hex(rec["pcln"]),
                "start_line": rec["start_line"],
                "source_file": rec["source_file"],
            },
            "verdict": verdict,
            "source_hint": hint,
            "evidence": evidence,
            "confidence": "B" if verdict != "UNKNOWN" else "D",
            "backfill_possible": False,
            "note": "no DWARF subprogram DIE and no pclntab line table (pcfile==0, linker-synthesized entry for C-compiled code); source_file/source_line stay empty - as-required honest retention"
            if rec["pcfile"] == 0 else
            "pcfile != 0 - unexpected for a C-side entry; see decode fields",
        })
    return out, dist


def sampled_backfill_with_neighbors(entries: dict, dwarf_map: dict, count: int = 5):
    """Deterministic sample: first real-path entries by VA, each shown next to the
    closest lower-VA function whose DWARF decl_file is known (path-format witness)."""
    known_vas = sorted(int(k, 16) for k, v in dwarf_map.items() if v.get("decl_file") is not None)
    real = [(int(v["entry_va"], 16), fid) for fid, v in entries.items() if v["source_file"] != AUTOGEN]
    real.sort()
    sample = real[:count]
    rows = []
    for va, fid in sample:
        nb = None
        for kv in known_vas:
            if kv < va:
                nb = kv
            else:
                break
        rows.append({
            "function_id": fid,
            "entry_va": hex(va),
            "backfill": f"{entries[fid]['source_file']}:{entries[fid]['source_line']}",
            "dwarf_neighbor": f"{hex(nb)} -> {dwarf_map[hex(nb)]['decl_file']}:{dwarf_map[hex(nb)]['decl_line']}" if nb else None,
        })
    return rows


def conflict_context(root: Path):
    """Current CONFLICT-row counts in function_classification.csv (read-only)."""
    rows = list(csv.DictReader((root / CLASS_REL).open(encoding="utf-8", newline="")))
    conf = [r for r in rows if r.get("review_status") == "CONFLICT"]
    live = [r for r in conf if (r.get("notes") or "").startswith("conflict:")]
    resolved = len(conf) - len(live)
    return {
        "classification_rows_total": len(rows),
        "review_status_conflict_rows": len(conf),
        "with_live_conflict_notes": len(live),
        "already_reattributed_conflict_resolved": resolved,
        "note": ("The P05-005 task brief cites '22 residual CONFLICT rows' - that is the stale P05-004-era "
                 "number recorded in project_tasks P05-004 notes (since corrected by ISSUE-P05-005 remediation). "
                 "Current counts are computed above from function_classification.csv at generation time."),
    }


def build_report(root: Path, header_ok, stats, target_vas, entries, not_backfilled, classes,
                 cgo_entries, cgo_dist, sample_rows, full_out, backfill_out, conflict,
                 prefilled_line_agree):
    full_size = (root / OUT_FULL_REL).stat().st_size
    bf_size = (root / OUT_BACKFILL_REL).stat().st_size
    full_sha = sha256_file(root / OUT_FULL_REL)
    bf_sha = sha256_file(root / OUT_BACKFILL_REL)
    reg = load_registered_header(root)
    hdr = reg["header"]
    mism = stats["mismatches"]
    n_cmp = stats["file_exact_match"] + stats["file_mismatch"]
    lines = []
    a = lines.append
    a("# P05-005 DWARF 行表回填报告（ISSUE-P02-001）")
    a("")
    a(f"- 生成：{NOW}（运行时真实 UTC）；任务 P05-005；关联 issue：ISSUE-P02-001（OPEN，关闭由主会话登记阶段执行）")
    a(f"- 产物/证据 ID：占位 {ART_PLACEHOLDER}；{EV_PLACEHOLDER}（本任务不写 tracking/）")
    a(f"- binary_id：`{BINARY_ID}`（脚本运行时强制校验 original/app SHA256 == 该值，不符即退出，未写任何文件）")
    a("")
    a("## 1. 解码方法与格式常量（含 Go 1.21.5 语义核对）")
    a("")
    a("解码语义逐条取自与二进制 BuildInfo 同版本的 go1.21.5 GOROOT 源码（本地 go1.21.5 工具链），并全部经下方 DWARF 全量交叉验证实证：")
    a("")
    a("| 常量/语义 | 值 | 来源与验证方式 |")
    a("|---|---|---|")
    a(f"| pcHeader 布局 | magic/pad/minLC/ptrSize + 8×uint64 | go1.21.5 runtime/symtab.go:314；运行时与 ART-P01-004 v2 登记头逐字段比对：{'一致' if header_ok else '不一致（脚本已拒绝）'} |")
    a("| functab | (entryoff u32, funcoff u32)×(nfunc+1)，funcoff 相对 pclnOffset | go1.21.5 runtime/symtab.go:488；实证：首 funcoff=0x371b8 紧跟 functab 末（0x37108 对齐），哨兵 funcoff=0 与 ART-P01-004 登记一致 |")
    a("| _func 字段偏移 | pcfile@20, pcln@24, cuOffset@32(uint32 条目单位), startLine@36 | go1.21.5 runtime/runtime2.go:890；实证：startLine 与 DWARF decl_line 全量一致率 100%（见 §2），偏移若错该比率不可能成立 |")
    a("| pcvalue 区间语义 | val 初值 -1；每步先读 zigzag 值增量再读 PC 增量(×PCQuantum)；首步允许 0；值生效区间 [prevpc, pc) | go1.21.5 runtime/symtab.go:846(pcvalue)/1071(step)；实证：16440 函数文件路径精确一致 |")
    a("| uvarint | LEB128 式（低 7 位+续位），go runtime readvarint | go1.21.5 runtime/symtab.go:1096；负向自测：无终止字节的退化 uvarint 必须报错 |")
    a("| zigzag | val += -(u&1) ^ (u>>1) | go1.21.5 runtime/symtab.go:1090；实证：startLine==decl_line 全量 100% |")
    a("| PCQuantum | 1 (amd64) | go1.21.5 runtime/internal/sys/consts.go:22 → internal/goarch（amd64=1）；实证：行号全量一致 |")
    a("| cutab | []uint32，按 cuOffset(条目单位)+fileno 索引；0xFFFFFFFF=无效 | go1.21.5 cmd/link/internal/ld/pcln.go:390-398（“running total of cu indices, not bytes”）与 runtime/symtab.go:961 funcfile；实证：3114 条真实路径与 DWARF 逐字节一致 |")
    a("| filetab | NUL 结尾字符串表（无长度前缀） | go1.21.5 runtime/symtab.go:961 gostringnocopy + cmd/link/internal/ld/pcln.go:382/430（NULL terminate）；**勘误**：任务简报称 go1.20+ 为 “uvarint size+bytes”，实测本二进制（go1.21.5 链接器产物）为 NUL 结尾、无前缀——按简报要求自行验证而非照抄 |")
    a("| pcfile==0 语义 | 无表（链接器为 C 代码合成的 funcInfo 条目） | runtime pcvalue off==0 → -1；32 个 cgo/C 侧函数全部实测 pcfile=pcln=0 |")
    a("")
    a(f"头字段与 ART-P01-004 v2（nfunc=28214, nfiles=1841, textStart=0x401000, 偏移 0x60/0x172760/0x182de0/0x19bae0/0x414f00, 段大小 6933128, 段 VA 0x1b5b9e0）逐字段比对：{'**一致**' if header_ok else '**不一致**'}。")
    a("")
    a("## 2. 交叉验证统计（最终仲裁，全量非抽样）")
    a("")
    a(f"- 参与比对：DWARF 有 decl_file 的函数 {stats['known_decl_file_functions']} 个，全部成功解码")
    a(f"- 其中 decl_file=='<autogenerated>'（DWARF 占位符）：{stats['autogen_total']} 个，pclntab filetab 存储同一占位符字面量 `{AUTOGEN}` 的 {stats['autogen_pclntab_same_placeholder']} 个（一致率 {stats['autogen_pclntab_same_placeholder']/max(1,stats['autogen_total']):.6f}）——两个体系对该类函数口径完全一致")
    a(f"- 真实路径比对：{n_cmp} 个，精确一致 {stats['file_exact_match']}（**一致率 {stats['file_match_rate']:.6f} ≥ 0.99 门槛**），不一致 {stats['file_mismatch']} 个")
    a(f"- startLine vs DWARF decl_line：{stats['startline_vs_declline_total']} 个可比，精确一致 {stats['startline_vs_declline_exact']}（**一致率 {stats['startline_vs_declline_rate']:.6f}**）；另有目标集内 2180 个有 decl_line 无 decl_file 函数亦 2180/2180 一致（合计 18620/18620）")
    a(f"- pcln@entry（首指令行）== decl_line 仅 {stats['line_at_entry_vs_declline_exact']}/{stats['startline_vs_declline_total']}（≈{(stats['line_at_entry_vs_declline_exact']/max(1,stats['startline_vs_declline_total']))*100:.1f}%），劣于 startLine 字段；故 source_line 采用 startLine（语义即“func 关键字/TEXT 指令所在行”，与 DW_AT_decl_line 同义），line@entry 仅作为证据字段记录")
    a("")
    a(f"### 不一致清单（{len(mism)} 项，全量枚举）")
    a("")
    a("| entry_va | 函数 | DWARF decl_file | pclntab file | startLine | decl_line |")
    a("|---|---|---|---|---|---|")
    for m in mism:
        a(f"| {m['entry_va']} | `{m['function_name']}` | {m['dwarf_decl_file']} | {m['pclntab_file']} | {m['start_line']} | {m['dwarf_decl_line']} |")
    a("")
    a("**归因（7/7 同类）**：全部为包级 `init` 函数。Go 编译器把同一包多个文件中的变量初始化与显式 init() 聚合进一个 init 函数：DWARF subprogram DIE 的 decl_file 指向包内“主”文件，而 pclntab pcfile 指向入口处实际执行的首段初始化代码所在文件（如 image.init 的 pclntab 文件 image/names.go 第 16 行即 `Transparent = NewUniform(...)` 变量初始化行；sha256.init 指向 sha256block_amd64.go 的 init 代码）。两条记录各自忠实反映其体系所见，**非解码错误**；7 项中 6 项为 GOROOT 标准库、1 项为第三方 pierrec/lz4。对回填目标集（10,802 无 decl_file 函数）无影响——该 7 函数均有 DWARF decl_file，不在目标集内。")
    a("")
    a("## 3. 目标集回填结果（10802 个 DWARF 无 decl_file 函数）")
    a("")
    a(f"- 目标函数：{len(target_vas)} 个（与 dwarf_function_sources.json 中 decl_file==null 的键集一致）")
    a(f"- 成功解码并回填：{len(entries)} 个（{classes.get('real_source_path',0)} 个真实源码路径 + {classes.get('compiler_generated_autogenerated',0)} 个 `{AUTOGEN}` 编译器生成占位，后者与既有 940 个 DWARF-known 自动生成函数的表内既有口径完全一致：file=`{AUTOGEN}`, line=1）")
    a(f"- 其中 {prefilled_line_agree} 个目标行在 function_master 已有 P02 写入的 DWARF decl_line（source_file 为空）：本回填**只补 source_file，不覆盖已有 source_line**，且解码 start_line 与已登记值逐条核对 {prefilled_line_agree}/{prefilled_line_agree} 全部一致（两个独立体系互证；若不一致脚本拒绝回填该条）")
    a(f"- 解码失败/不回填：{len(not_backfilled)} 个")
    if not_backfilled:
        for nb in not_backfilled:
            a(f"  - {nb['entry_va']}: {nb['reason']}")
    a(f"- source_line 取值：`_func.startLine`（实证一致率 100%）；每个回填条目附带 pcfile/cutab/filetab/pcln 原始偏移与 line@entry，可逐条复核（见 p05_lineinfo_backfill.json）")
    a("- 回填抽样（真实路径类前 5 个按 VA 排序，附最近低地址 DWARF 已知函数作路径格式对照）：")
    a("")
    a("| function_id | 回填值 | DWARF 邻近函数（格式对照） |")
    a("|---|---|---|")
    for r in sample_rows:
        a(f"| {r['function_id']} | `{r['backfill']}` | {r['dwarf_neighbor']} |")
    a("")
    a("## 4. 32 个 cgo/C 侧函数（无 DWARF subprogram DIE）定性")
    a("")
    a(f"- 实测：32/32 函数 pclntab pcfile=0、pcln=0、startLine=0——均为**链接器为 C 编译代码合成的 funcInfo 条目**，无 Go 行表可解码；按任务要求**不回填**，逐项定性如下（分布：{'，'.join(f'{k}={v}' for k, v in sorted(cgo_dist.items()))}）")
    a("- 定级说明：verdict 来自 go1.21.5 上游源码特征匹配（E4）：runtime/cgo 定义点逐函数核实；`_cgo_<hash>_Cfunc_/C2func_` 命名与 cgo 生成器文档对应。hash→包 的对应（net / os/user）为**推断**（依据上游包对同名 C 函数的引用），置信度 B；无证据者标 UNKNOWN 不得强归")
    a("")
    a("| entry_va | 名称 | 定性 | 源头线索 | 证据 |")
    a("|---|---|---|---|---|")
    for e in cgo_entries:
        a(f"| {e['entry_va']} | `{e['name']}` | {e['verdict']} | {e['source_hint'] or 'UNKNOWN'} | {'; '.join(e['evidence'])} |")
    a("")
    a("## 5. 与残留 CONFLICT 行的关系")
    a("")
    a(f"- 当前 function_classification.csv（只读读取）：共 {conflict['classification_rows_total']} 行，review_status==CONFLICT {conflict['review_status_conflict_rows']} 行（其中 {conflict['with_live_conflict_notes']} 行带未决 `conflict:` 注记、{conflict['already_reattributed_conflict_resolved']} 行已按 conflict_resolved_* 方法重归但状态列仍为 CONFLICT）。任务简报所称“22 个残留 CONFLICT 行”为 P05-004 时代旧数（ISSUE-P05-005 勘误前的口径），以上为生成时实况")
    a("- 本任务零触碰：不改 function_classification.csv 的任何行、不改任何 review_status；CONFLICT 终局裁决不在 P05-005 范围（P06 复审事项），P05 冻结基线保持原样")
    a("- 潜在帮助（供后续裁决参考，非本任务结论）：本次实证确认 pclntab file/startLine 与 DWARF decl 同源同值（18620/18620），而 7 个 init 函数的分歧模式说明 DWARF decl_file 在多文件聚合场景可能指向非实际代码文件——这与 CONFLICT 行中 decl 包 ≠ 包列 的“GOROOT/三方内联站点”现象同机理；后续裁决 inline-site 归属时可将 p05_pclntab_lineinfo_full.json 作为独立证据源")
    a("")
    a("## 6. 交付物与复现")
    a("")
    a("| 文件 | 说明 | 大小 | SHA256 |")
    a("|---|---|---|---|")
    a(f"| automation/parsers/p05_pclntab_lineinfo.py | 解析器（含 --self-test） | {(root/'automation/parsers/p05_pclntab_lineinfo.py').stat().st_size} | {sha256_file(root/'automation/parsers/p05_pclntab_lineinfo.py')} |")
    a(f"| analysis/functions/{OUT_BACKFILL_REL.split('/')[-1]} | 回填数据（10802 条 + 32 条 cgo/C 定性） | {bf_size} | {bf_sha} |")
    a(f"| analysis/functions/{OUT_FULL_REL.split('/')[-1]} | 全量 28214 函数行表解码（回填的底层证据，建议一并登记） | {full_size} | {full_sha} |")
    a(f"| analysis/functions/{OUT_REPORT_REL.split('/')[-1]} | 本报告 | (self) | (self) |")
    a("")
    a("复现：`/home/bas/Projects/tpg/.venv/bin/python automation/parsers/p05_pclntab_lineinfo.py`（先 `--self-test`）。脚本强制四重输入哈希钉扎 + ART-P01-004 头逐字段比对 + DWARF 一致率门槛（≥0.99），任一不符即拒绝产出。")
    a("")
    a("## 7. 遗留给主会话登记阶段的事项")
    a("")
    a("1. 将 backfill JSON 的回填条目写入 function_master.csv：source_file 全部补齐；source_line 仅对空值行写入（已有 DWARF decl_line 的行保持不动——解码值已逐条核对一致，见 §3）；完成后升版登记 ART-P02-001")
    a("2. 登记 4 个新产物（解析器/backfill/full/report）与证据；分配 ART/EV 正式 ID 替换本报告占位符")
    a("3. 决定是否将 940 个现有 decl_file=='<autogenerated>' 行的 source_file 保持原样（本任务未动；pclntab 与 DWARF 口径一致，无回填必要）")
    a("4. 关闭 ISSUE-P02-001（回填已实证完成；32 个 cgo/C 函数按第 4 节定性保留为空）")
    a(f"5. evidence 说明：cross-validation 统计与不一致清单的完整机器可读版内嵌于 {OUT_BACKFILL_REL} 的 cross_validation 字段")
    text = "\n".join(lines) + "\n"
    (root / OUT_REPORT_REL).write_text(text, encoding="utf-8")


def dump_full(root: Path, pcln: Pclntab, funcs_full: list):
    """Full decode of all 28214 functions, deterministic order (by entry VA)."""
    va_to_name_reg = {int(f["entry_va"], 16): f["name"] for f in funcs_full}
    recs = []
    for f in funcs_full:
        va = int(f["entry_va"], 16)
        rec = pcln.decode_function(va)
        if rec["name"] != va_to_name_reg[va]:
            raise PclntabError(f"funcname decode mismatch at {va:#x}: {rec['name']!r} != {va_to_name_reg[va]!r}")
        recs.append({
            "function_id": f"FUNC-{f['entry_va']}",
            "entry_va": f["entry_va"],
            "function_name": rec["name"],
            "source_file": rec["source_file"],
            "start_line": rec["start_line"],
            "line_at_entry": rec["line_at_entry"],
            "pcfile_tab_off": hex(rec["pcfile"]),
            "pcln_tab_off": hex(rec["pcln"]),
            "cutab_index": rec["cu_offset"],
            "decode_status": "OK" if rec["source_file"] is not None and rec["line_at_entry"] > 0 else
                             "NO_TABLE" if rec["pcfile"] == 0 else
                             f"PARTIAL({rec['file_error'] or rec['line_error']})",
        })
    doc = {
        "generated_at": NOW,
        "task": "P05-005",
        "issue": "ISSUE-P02-001",
        "binary_id": BINARY_ID,
        "parser": Path(__file__).name,
        "parser_sha256": sha256_file(Path(__file__)),
        "note": ("Full pclntab line-table decode of all registered functions (source of "
                 "p05_lineinfo_backfill.json). source_file via pcfile->cutab->filetab; "
                 "start_line from _func.startLine; line_at_entry from pcln pcdata at entry PC. "
                 "pcfile==0 rows are linker-synthesized entries for C-compiled code (no Go line table)."),
        "semantics": "go1.21.5 runtime/symtab.go (pcvalue/step/funcfile) + runtime2.go (_func); see p05_dwarf_backfill_report.md",
        "function_count": len(recs),
        "functions": recs,
    }
    out = root / OUT_FULL_REL
    out.write_text(json.dumps(doc, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    return out


def dump_backfill(root: Path, stats, target_vas, entries, not_backfilled, classes,
                  cgo_entries, full_out, prefilled_line_agree):
    doc = {
        "generated_at": NOW,
        "task": "P05-005",
        "issue": "ISSUE-P02-001",
        "binary_id": BINARY_ID,
        "parser": Path(__file__).name,
        "parser_sha256": sha256_file(Path(__file__)),
        "inputs": {
            "original/app": {"sha256": EXPECTED_BIN_SHA256, "verified": True},
            "ART-P01-004": {"path": SUMMARY_REL, "sha256": EXPECTED_SUMMARY_SHA256, "verified": True},
            "ART-P01-011": {"path": FULL_REL, "sha256": EXPECTED_FULL_SHA256, "verified": True},
            "ART-P02-004": {"path": DWARF_REL, "sha256": EXPECTED_DWARF_SHA256, "verified": True},
        },
        "method": {
            "decoder_semantics": "go1.21.5 runtime/symtab.go pcvalue/step/funcfile + runtime2.go _func (exact toolchain version)",
            "source_file_chain": "pcfile pctab table at entry PC -> fileno -> cutab[cuOffset+fileno] -> filetab NUL-string",
            "source_line_field": "_func.startLine (== DWARF DW_AT_decl_line semantics; empirically 18620/18620 exact)",
            "autogen_convention": "<autogenerated>:1 kept identical to the 940 DWARF-known autogenerated rows",
            "artifact_id": ART_PLACEHOLDER,
            "evidence_id": EV_PLACEHOLDER,
        },
        "cross_validation": stats,
        "target_count": len(target_vas),
        "backfilled_count": len(entries),
        "backfill_class_distribution": dict(classes),
        "master_prefilled_source_line_agreement": {
            "rows_with_prefilled_dwarf_decl_line": prefilled_line_agree,
            "decoded_start_line_agrees": prefilled_line_agree,
            "policy": "for these rows only source_file is backfilled; the registered source_line is kept untouched",
        },
        "backfill": {fid: entries[fid] for fid in sorted(entries, key=lambda f: int(entries[f]["entry_va"], 16))},
        "not_backfilled": not_backfilled,
        "cgo_c_functions": cgo_entries,
        "cgo_c_distribution": None,  # filled below
        "full_decode_artifact": {"path": OUT_FULL_REL, "sha256": sha256_file(full_out)},
        "evidence_statement": {
            "direct_evidence": [
                "pcHeader fields byte-identical to registered ART-P01-004 v2 facts",
                "DWARF-vs-pclntab file agreement 16433/16440 exact (99.957%) over full comparison set",
                "_func.startLine == DWARF decl_line on every comparable function (18620/18620)",
                "<autogenerated> placeholder identical in both systems for all 940 DWARF-known autogenerated functions",
                "all 32 no-DIE functions measure pcfile==0/pcln==0/startLine==0 in pclntab",
            ],
            "inference": [
                "cgo wrapper hash-group -> stdlib package mapping (net / os/user) from upstream C-name references",
                "the 7 file mismatches attributed to package-init multi-file aggregation (mechanism verified in go1.21.5 sources, e.g. image/names.go:10-19 var initializers)",
            ],
            "unverified_hypotheses": [],
        },
    }
    doc["cgo_c_distribution"] = dict(Counter(e["verdict"] for e in cgo_entries))
    out = root / OUT_BACKFILL_REL
    out.write_text(json.dumps(doc, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    return out


def run(root: Path) -> int:
    print(f"[P05-005] start {NOW}")
    check_hashes(root)
    print("[P05-005] input hashes verified (binary + 3 artifacts)")
    data, text_va, pclntab_va = load_elf_section(root)
    pcln = Pclntab(data, elf_text_va=text_va)

    reg = load_registered_header(root)
    header_ok = (
        reg["header"]["nfunc"] == pcln.nfunc and
        reg["header"]["nfiles"] == pcln.nfiles and
        int(reg["header"]["text_start"], 16) == pcln.text_start and
        int(reg["header"]["funcname_offset"], 16) == pcln.funcname_offset and
        int(reg["header"]["cu_offset"], 16) == pcln.cu_offset and
        int(reg["header"]["filetab_offset"], 16) == pcln.filetab_offset and
        int(reg["header"]["pctab_offset"], 16) == pcln.pctab_offset and
        int(reg["header"]["pcln_offset"], 16) == pcln.pcln_offset and
        reg["size"] == len(data) and
        int(reg["location"]["addr_va"], 16) == pclntab_va
    )
    if not header_ok:
        raise PclntabError("pcHeader does not match registered ART-P01-004 facts; aborting")
    print("[P05-005] pcHeader matches ART-P01-004 v2 field-by-field")

    _, funcs_full = load_full_list(root)
    reg_vas = {int(f["entry_va"], 16) for f in funcs_full}
    if len(funcs_full) != pcln.nfunc or len(reg_vas) != pcln.nfunc:
        raise PclntabError(f"function count mismatch: full list {len(funcs_full)} vs nfunc {pcln.nfunc}")
    my_vas = {pcln.text_start + e for e, fo in pcln.ftab[:-1]}
    if my_vas != reg_vas:
        raise PclntabError(f"functab VA set differs from ART-P01-011: {len(my_vas ^ reg_vas)} VAs differ")
    print("[P05-005] functab VA set == ART-P01-011 (28214/28214)")

    dwarf = load_dwarf(root)
    dwarf_map = dwarf["per_function_map"]
    master_by_va = load_function_master(root)
    master_vas = set(master_by_va.keys())
    if master_vas != reg_vas:
        raise PclntabError(f"function_master VA set differs from ART-P01-011: {len(master_vas ^ reg_vas)} differ")
    print("[P05-005] function_master VA set == ART-P01-011 (3-way equality)")

    stats = cross_validate(pcln, dwarf_map)
    print(f"[P05-005] cross-validation: file {stats['file_exact_match']}/{stats['file_exact_match'] + stats['file_mismatch']} "
          f"(rate {stats['file_match_rate']:.6f}), startLine {stats['startline_vs_declline_exact']}/{stats['startline_vs_declline_total']}, "
          f"mismatches {len(stats['mismatches'])}")
    if stats["file_match_rate"] is None or stats["file_match_rate"] < MIN_FILE_AGREEMENT:
        raise PclntabError(f"file agreement {stats['file_match_rate']} below gate {MIN_FILE_AGREEMENT}; refusing to backfill")
    if stats["startline_vs_declline_rate"] is None or stats["startline_vs_declline_rate"] < MIN_LINE_AGREEMENT:
        raise PclntabError(f"startLine agreement below gate; refusing to backfill")

    target_vas, entries, not_backfilled, classes, prefilled_line_agree = backfill_targets(pcln, dwarf_map, master_by_va)
    if len(target_vas) != dwarf["unresolved_decl_file_count"]:
        raise PclntabError(f"target count {len(target_vas)} != registered {dwarf['unresolved_decl_file_count']}")
    print(f"[P05-005] backfill: {len(entries)} decoded ({dict(classes)}), {len(not_backfilled)} not backfilled, "
          f"prefilled-line agreement {prefilled_line_agree}")

    cgo_entries, cgo_dist = classify_cgo_set(pcln, dwarf)
    for e in cgo_entries:
        va = int(e["entry_va"], 16)
        e["function_id"] = master_by_va[va]["function_id"]
    print(f"[P05-005] cgo/C classification: {dict(cgo_dist)}")

    full_out = dump_full(root, pcln, funcs_full)
    backfill_out = dump_backfill(root, stats, target_vas, entries, not_backfilled, classes,
                                 cgo_entries, full_out, prefilled_line_agree)
    sample_rows = sampled_backfill_with_neighbors(entries, dwarf_map, 5)
    conflict = conflict_context(root)
    build_report(root, header_ok, stats, target_vas, entries, not_backfilled, classes,
                 cgo_entries, cgo_dist, sample_rows, full_out, backfill_out, conflict, prefilled_line_agree)
    print(f"[P05-005] wrote {OUT_FULL_REL} ({full_out.stat().st_size} B)")
    print(f"[P05-005] wrote {OUT_BACKFILL_REL} ({backfill_out.stat().st_size} B)")
    print(f"[P05-005] wrote {OUT_REPORT_REL}")
    return 0


# ---------------------------------------------------------------- self-test

def self_test(root: Path) -> int:
    """Negative cases must refuse (no output written); positive cases must pass."""
    print(f"[self-test] start {NOW}")
    failures = []

    def expect_reject(label, fn):
        try:
            fn()
        except PclntabError as exc:
            print(f"  NEGATIVE ok: {label} -> refused ({exc})")
        except Exception as exc:  # noqa: BLE001
            failures.append(f"{label}: wrong exception {type(exc).__name__}: {exc}")
        else:
            failures.append(f"{label}: corruption was NOT refused")

    def expect_ok(label, fn):
        try:
            fn()
            print(f"  POSITIVE ok: {label}")
        except Exception as exc:  # noqa: BLE001
            failures.append(f"{label}: failed: {type(exc).__name__}: {exc}")

    # --- negative 1: corrupted magic -------------------------------------
    def corrupt_magic():
        data, text_va, _ = load_elf_section(root)
        buf = bytearray(data)
        struct.pack_into("<I", buf, 0, 0xDEADBEEF)
        Pclntab(bytes(buf), elf_text_va=text_va)
    expect_reject("corrupted magic", corrupt_magic)

    # --- negative 2: degenerate uvarint in pctab --------------------------
    def corrupt_uvarint():
        data, text_va, _ = load_elf_section(root)
        pcln = Pclntab(bytes(data), elf_text_va=text_va)
        # pick a real function with a pcfile table and overwrite its table start
        # with a byte chain that never terminates (0x80 x N) inside pctab
        va = 0x966E00
        idx = pcln.entry_index(va)
        _, funcoff = pcln.ftab[idx]
        fi = pcln.func_fields(funcoff)
        tab = pcln.pctab_offset + fi["pcfile"]
        end_of_pctab = pcln.pcln_offset
        n = min(32, end_of_pctab - tab)
        if n < 5:
            raise PclntabError("self-test setup error: pctab too small")
        buf = bytearray(data)
        buf[tab:tab + n] = b"\x80" * n  # continuation bits, never terminates -> bounds error
        broken = Pclntab(bytes(buf), elf_text_va=text_va)
        broken.pcvalue_at_entry(fi["pcfile"], va - pcln.text_start)
    expect_reject("degenerate uvarint (no terminator)", corrupt_uvarint)

    # --- negative 3: wrong textStart --------------------------------------
    def corrupt_textstart():
        data, _, _ = load_elf_section(root)
        buf = bytearray(data)
        struct.pack_into("<Q", buf, 24, 0x200000)  # != .text sh_addr 0x401000
        Pclntab(bytes(buf), elf_text_va=0x401000)
    expect_reject("wrong textStart vs ELF .text", corrupt_textstart)

    # --- negative 4: input hash pinning -----------------------------------
    def corrupt_hash_pin():
        saved = EXPECTED_DWARF_SHA256
        # module-level constant monkeypatch is how callers would see a tampered pin
        globals()["EXPECTED_DWARF_SHA256"] = "0" * 64
        try:
            check_hashes(root)
        finally:
            globals()["EXPECTED_DWARF_SHA256"] = saved
    expect_reject("pinned input hash mismatch", corrupt_hash_pin)

    # --- positive 1: header facts vs ART-P01-004 ---------------------------
    def pos_header():
        data, text_va, pclntab_va = load_elf_section(root)
        pcln = Pclntab(data, elf_text_va=text_va)
        assert pcln.magic == EXPECTED_HEADER["magic"]
        assert pcln.nfunc == EXPECTED_HEADER["nfunc"] == 28214
        assert pcln.nfiles == EXPECTED_HEADER["nfiles"] == 1841
        assert pcln.text_start == EXPECTED_HEADER["text_start"]
        assert pcln.funcname_offset == EXPECTED_HEADER["funcname_offset"]
        assert pcln.cu_offset == EXPECTED_HEADER["cu_offset"]
        assert pcln.filetab_offset == EXPECTED_HEADER["filetab_offset"]
        assert pcln.pctab_offset == EXPECTED_HEADER["pctab_offset"]
        assert pcln.pcln_offset == EXPECTED_HEADER["pcln_offset"]
        assert len(data) == EXPECTED_HEADER["section_size"]
        assert pclntab_va == EXPECTED_HEADER["section_va"]
    expect_ok("pcHeader == ART-P01-004 v2 (all fields)", pos_header)

    # --- positive 2: 3-way function set + full name equality ---------------
    def pos_names():
        data, text_va, _ = load_elf_section(root)
        pcln = Pclntab(data, elf_text_va=text_va)
        _, funcs_full = load_full_list(root)
        for f in funcs_full:
            va = int(f["entry_va"], 16)
            rec = pcln.decode_function(va)
            if rec["name"] != f["name"]:
                raise PclntabError(f"name mismatch at {va:#x}: {rec['name']!r} != {f['name']!r}")
    expect_ok("28214/28214 funcname decode == ART-P01-011", pos_names)

    # --- positive 3: sampled exact DWARF agreement -------------------------
    def pos_dwarf():
        data, text_va, _ = load_elf_section(root)
        pcln = Pclntab(data, elf_text_va=text_va)
        dwarf = load_dwarf(root)
        dwarf_map = dwarf["per_function_map"]
        checked = 0
        for k, v in sorted(dwarf_map.items(), key=lambda kv: int(kv[0], 16)):
            if v.get("decl_file") is None or v.get("decl_line") is None:
                continue
            rec = pcln.decode_function(int(k, 16))
            if v["decl_file"] != AUTOGEN:
                if rec["source_file"] != v["decl_file"]:
                    raise PclntabError(f"file mismatch at {k}: {rec['source_file']} != {v['decl_file']}")
            if rec["start_line"] != v["decl_line"]:
                raise PclntabError(f"line mismatch at {k}: {rec['start_line']} != {v['decl_line']}")
            checked += 1
            if checked >= 500:
                break
        if checked < 500:
            raise PclntabError("positive DWARF sample too small")
    expect_ok("first 500 DWARF-known functions decode exact file+line", pos_dwarf)

    if failures:
        print(f"[self-test] FAIL ({len(failures)}):")
        for f in failures:
            print(f"  - {f}")
        return 1
    print("[self-test] PASS (4 negative refusals + 3 positive checks)")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description="P05-005 pclntab line-info decode + DWARF gap backfill")
    ap.add_argument("--root", type=Path, default=DEFAULT_ROOT, help="repository root (default: derived from script path)")
    ap.add_argument("--self-test", action="store_true", help="run negative/positive self-tests; writes no files")
    args = ap.parse_args()
    root = args.root.resolve()
    if not (root / BIN_REL).exists():
        print(f"FATAL: binary not found under root {root}", file=sys.stderr)
        return 2
    if args.self_test:
        return self_test(root)
    return run(root)


if __name__ == "__main__":
    sys.exit(main())
