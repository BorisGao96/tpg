#!/usr/bin/env python3
"""P06-B14 registration: the P0 small-modules closing batch — five modules in
one adaptive batch, 20 functions in two delivered export groups:

  wiring group (ghidra_proj/export_p06_b14_a.log, 14):
    MOD-010 app/internal/router 4 (NewHTTPServer assembler 291 instr /
    setWebRouter full-route registration 153 / crontab goroutine pair func1 32
    + func1.1 recover 24) and MOD-039 main 10 (main.main 244 startup chain +
    ListenAndServe goroutine func1 88 + shutdown hooks func2 HTTP 87 /
    func3 DB 138 / func4 cache 77 + deferred Sync func9 21 + four
    sync/atomic.(*Pointer[net/http.response]) generic instances 26/24/24/11);
  config group (ghidra_proj/export_p06_b14_b.log, 6):
    MOD-001 app/configs 4 (Init orchestrator 121 / checkConfigValidation 19 /
    OnConfigChange hot-reload closure Init.func1 22 / package init 19),
    MOD-002 app/docs 1 (docs.init.0 swag.Register 15),
    MOD-005 app/internal/pkg/httplib_filter 1 (PrometheusBuilder.report 170).

20/20 decompiled OK. External review PASS-WITH-NOTES: full multiset 20/20
zero mismatch; the "whole service has EXACTLY ONE route" finding stands under
independent replay (setWebRouter 153/153 instruction ownership, ELF-wide itab
scan, plus the corroborating fact that the pprof registration chain is closed
off by WithDisablePProf); the "func3/func4 are runtime no-ops" finding stands
(*router.Server Db/Cache are permanently nil — the only constructor writes
Mux only; recorded as P10 material). Review findings remediated pre-entry:
P1-1 checkConfigValidation polarity correction (the exactly-one `validate:"`
hit in the whole ELF is configs.RedisConfig.Addr's required rule as RUNTIME
type metadata; validator v10.20.0 nested descent applies — empty redis
read/write addr -> err -> Init gopanic; the earlier DWARF-negative-evidence
"nil always" claim was retracted; fixed and spot-checked by the main
session); P2-1 d1d860 1032-byte text residual fixed (spot-checked); P2-2
CALL-count caliber (the circulated wiring "126" has no source — the two
calibers recorded are 122 all-CALL-edge-class / 107 rel32 direct, config 36
all-CALL-edge-class = 36 rel32 direct; briefing-number erratum per the
B12/B13 precedent); P2-3 the wiring group's claims-schema carries NO
confidence field -> registry normalization follows the post-R1 general rule
(missing surfaces 未提供, never a default A); P3 items (pprof closed-chain
note / functions_ghidra.size caliber note / MOD-039 notes wording).

ISSUE-P06-054 (new, OPEN, CLASSIFICATION_ERRATUM): the four
sync/atomic.(*Pointer[net/http.response]) wrappers carry GO_STDLIB evidence
(stdlib type.go source file / pure forwarding bodies / zero callsites repo-
wide / 20+ same-family siblings already registered GO_STDLIB); the proposed
denominator change 704->700 (P06 -4, MOD-039 10->6) is LEFT TO THE USER and
this batch changes NO classification registry row (function_master.csv /
function_classification.csv untouched).

Resident verification (re-runnable via --verify), B10-R1 caliber: L1 —
metadata entry/end/instruction_count re-derived from the asm (last-instruction
exclusive end), body == end-entry, slot caliber re-derived from
function_master adjacency and declared in size_caliber_note, the three
read-only file pins == disk, export-log letter == group, GO_STDLIB marker
present on the four wrappers; L2 — every E8 rel32 target recomputes
byte-exactly and the per-callsite set bidirectionally equals the frozen DB
CALL_DIRECT/DIRECT rows (call_edges ART-P04-009, sha-pinned before read),
totals asserted 143 = wiring 107 + config 36, all-CALL-edge-class group
totals asserted wiring 122 / config 36; plus the R1 EV-confidence resident
guard (EV row confidence column == schema-derived confidence, no-default).

Discipline (P06-B2-R1/R2/R3 + B3..B13 lineage, unchanged): ONE-SHOT guard
over six record classes + preconditions (checkpoint at the P06-B13-R1 state,
open==[050,051,052], pending empty, 036 v43, 002 v17, registry rows 1972);
pre-write refusal on backfill targets (any metadata.json/evidence.json
already carrying session_id -> refuse) and on missing delivered files; one
transactional envelope (snapshot gate INSIDE; final gate the sole success
confirmation INSIDE; BaseException rollback restores pre-run bytes of every
touched file); --test-refusal / --test-rollback (isolated tree = git archive
0943901 + version-pinned overlay 035/046/THIS script + the 20 pristine
report dirs); --self-test (production assert_cols negative+positive, DB
cross-check four negatives + positive control on real bytes, the R1
confidence-transparency negative); --test-no-post-envelope-exit; all record
timestamps == the pinned commit anchor (argv[1]).

Usage: p06_b14_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-no-post-envelope-exit |
            --test-refusal | --test-rollback | --inject-final-gate (test-only)
"""
import csv, gzip, hashlib, json, os, re, shutil, subprocess, sys, tempfile
from collections import Counter
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261130-002"
BATCH = "P06-B14"
TASK = "P06-B14"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
# (fid, short name, entry, end exclusive, ninstr, dwarf_source, module, delivered export log)
FUNCS = [
    ("FUNC-0x7ccfa0", "atomic.Pointer[net/http.response].CompareAndSwap", "0x7ccfa0", "0x7ccffa", 26, "type.go:63", "MOD-039", "ghidra_proj/export_p06_b14_a.log"),
    ("FUNC-0x7cd000", "atomic.Pointer[net/http.response].Swap", "0x7cd000", "0x7cd050", 24, "type.go:60", "MOD-039", "ghidra_proj/export_p06_b14_a.log"),
    ("FUNC-0x7cd060", "atomic.Pointer[net/http.response].Store", "0x7cd060", "0x7cd0b0", 24, "type.go:57", "MOD-039", "ghidra_proj/export_p06_b14_a.log"),
    ("FUNC-0x7cd0c0", "atomic.Pointer[net/http.response].Load", "0x7cd0c0", "0x7cd0df", 11, "type.go:54", "MOD-039", "ghidra_proj/export_p06_b14_a.log"),
    ("FUNC-0x8c0640", "configs.Init", "0x8c0640", "0x8c084a", 121, "/go/src/app/configs/configs.go:212", "MOD-001", "ghidra_proj/export_p06_b14_b.log"),
    ("FUNC-0x8c0860", "configs.checkConfigValidation", "0x8c0860", "0x8c08a8", 19, "/go/src/app/configs/configs.go:241", "MOD-001", "ghidra_proj/export_p06_b14_b.log"),
    ("FUNC-0x8c08c0", "configs.Init.func1", "0x8c08c0", "0x8c090d", 22, "/go/src/app/configs/configs.go:233", "MOD-001", "ghidra_proj/export_p06_b14_b.log"),
    ("FUNC-0x8c0920", "configs.init", "0x8c0920", "0x8c096a", 19, "/go/src/app/configs/configs.go:14", "MOD-001", "ghidra_proj/export_p06_b14_b.log"),
    ("FUNC-0x962940", "docs.init.0", "0x962940", "0x962976", 15, "/go/src/app/docs/docs.go:5057", "MOD-002", "ghidra_proj/export_p06_b14_b.log"),
    ("FUNC-0xd1d860", "httplib_filter.(*PrometheusBuilder).report", "0xd1d860", "0xd1dc68", 170, "/go/src/app/internal/pkg/httplib_filter/prometheus.go:40", "MOD-005", "ghidra_proj/export_p06_b14_b.log"),
    ("FUNC-0xea4e00", "router.NewHTTPServer", "0xea4e00", "0xea540f", 291, "router.go:30", "MOD-010", "ghidra_proj/export_p06_b14_a.log"),
    ("FUNC-0xea5420", "NewHTTPServer.func1", "0xea5420", "0xea54b8", 32, "router.go:88", "MOD-010", "ghidra_proj/export_p06_b14_a.log"),
    ("FUNC-0xea54c0", "NewHTTPServer.func1.1", "0xea54c0", "0xea5514", 24, "router.go:89", "MOD-010", "ghidra_proj/export_p06_b14_a.log"),
    ("FUNC-0xea55c0", "router.setWebRouter", "0xea55c0", "0xea5885", 153, "router_web.go:7", "MOD-010", "ghidra_proj/export_p06_b14_a.log"),
    ("FUNC-0xea9700", "main.main", "0xea9700", "0xea9c18", 244, "main.go:26", "MOD-039", "ghidra_proj/export_p06_b14_a.log"),
    ("FUNC-0xea9c20", "main.main.func4", "0xea9c20", "0xea9d98", 77, "main.go:93", "MOD-039", "ghidra_proj/export_p06_b14_a.log"),
    ("FUNC-0xea9da0", "main.main.func3", "0xea9da0", "0xeaa08c", 138, "main.go:76", "MOD-039", "ghidra_proj/export_p06_b14_a.log"),
    ("FUNC-0xeaa0a0", "main.main.func2", "0xeaa0a0", "0xeaa279", 87, "main.go:64", "MOD-039", "ghidra_proj/export_p06_b14_a.log"),
    ("FUNC-0xeaa280", "main.main.func1", "0xeaa280", "0xeaa438", 88, "main.go:55", "MOD-039", "ghidra_proj/export_p06_b14_a.log"),
    ("FUNC-0xeaa440", "main.main.func9", "0xeaa440", "0xeaa483", 21, "main.go:43", "MOD-039", "ghidra_proj/export_p06_b14_a.log"),
]
assert len(FUNCS) == 20
_entries = [int(f[2], 16) for f in FUNCS]
assert _entries == sorted(_entries) and len(set(_entries)) == 20, "FUNCS must be entry-VA ascending"
_mod = {}
for f in FUNCS:
    _mod.setdefault(f[6], []).append(f)
assert {k: len(v) for k, v in sorted(_mod.items())} == \
    {"MOD-001": 4, "MOD-002": 1, "MOD-005": 1, "MOD-010": 4, "MOD-039": 10}
WIRING = {f[0] for f in FUNCS if f[6] in ("MOD-010", "MOD-039")}   # export log a, 14
CONFIG = {f[0] for f in FUNCS if f[6] in ("MOD-001", "MOD-002", "MOD-005")}  # log b, 6
assert len(WIRING) == 14 and len(CONFIG) == 6 and not (WIRING & CONFIG)
assert {f[0]: f[7][-5] for f in FUNCS} == \
    {f[0]: ("a" if f[0] in WIRING else "b") for f in FUNCS}, "export-log letter != group"
MOD_OF = {f[0]: f[6] for f in FUNCS}
# the four GO_STDLIB reclassification-proposal wrappers (ISSUE-P06-054)
GO_STDLIB4 = ("FUNC-0x7ccfa0", "FUNC-0x7cd000", "FUNC-0x7cd060", "FUNC-0x7cd0c0")
assert {f[0] for f in FUNCS[:4]} == set(GO_STDLIB4) and set(GO_STDLIB4) <= WIRING
# functions whose selected (top-rank) claim is delivered PARTIAL_VERIFIED
PV_SET = ("FUNC-0xea9c20", "FUNC-0xea9da0")
assert set(PV_SET) <= WIRING
# sole function carrying a HYPOTHESIS secondary entry (slot-mapping inference)
HYP_FUNCS = ("FUNC-0xea9da0",)
ISSUE_054_FUNCS = GO_STDLIB4
CORROBORATION_PREFIXES = ("跨批互证", "P05 互证", "与 B")
ART_BASE = 1895  # 100 report rows -> ART-P06-1895..1994; script row -> ART-P06-1995
EV_BASE = 372    # 20 functions -> EV-P06-372..391
SCRIPT_REL = "automation/scripts/p06_b14_register.py"
REPORT_FILES = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
                for n in ("analysis.md", "disassembly.asm", "pseudocode_ghidra.c",
                          "metadata.json", "evidence.json")]
assert len(REPORT_FILES) == 100
BACKFILLED = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
              for n in ("metadata.json", "evidence.json")]
assert len(BACKFILLED) == 40
IT = "tracking/csv/issue_tracker.csv"
TOUCHED = [REG, SNAP,
           "tracking/csv/evidence_registry.csv",
           "tracking/csv/function_progress.csv",
           "tracking/csv/module_tasks.csv",
           "tracking/csv/batch_tasks.csv",
           "tracking/csv/project_tasks.csv",
           "tracking/csv/session_history.csv",
           "tracking/csv/validation_results.csv",
           IT,
           "tracking/session/session_checkpoint.json",
           "config/project_manifest.json"] + BACKFILLED
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "094390134d40c11214a01214a178c196d4443132"  # pre-B14 tree (post P06-B13-R1)

REL32_TOTAL = 143
GROUP_REL32 = {"wiring": 107, "config": 36}
GROUP_CALLCLASS = {"wiring": 122, "config": 36}

DB_EDGES = "analysis/disassembly/db/call_edges.jsonl.gz"
DB_EDGES_ART = "ART-P04-009"  # frozen DB v1.2 call_edges registry row
EVREG = "tracking/csv/evidence_registry.csv"
FP = "tracking/csv/function_progress.csv"
MT = "tracking/csv/module_tasks.csv"
BT = "tracking/csv/batch_tasks.csv"
PT = "tracking/csv/project_tasks.csv"
SH = "tracking/csv/session_history.csv"
VR = "tracking/csv/validation_results.csv"
CK = "tracking/session/session_checkpoint.json"
MF = "config/project_manifest.json"

ART_TYPES = [("disassembly.asm", "DISASSEMBLY", "ASM", "Ghidra 12.2 listing 导出（E2）"),
             ("pseudocode_ghidra.c", "PSEUDOCODE", "C", "Ghidra 12.2 反编译输出（E2，非源码真相）"),
             ("analysis.md", "FUNCTION_ANALYSIS", "MD", "P06-B14 语义分析报告"),
             ("metadata.json", "FUNCTION_REPORT_METADATA", "JSON", "函数报告元数据（边界/来源/输入钉扎/文件哈希）"),
             ("evidence.json", "FUNCTION_EVIDENCE", "JSON", "函数级证据登记")]


def art_id(fi, i):
    return f"ART-P06-{ART_BASE + fi * 5 + i}"


def ev_id(fi):
    return f"EV-P06-{EV_BASE + fi:03d}"


def sha256(path):
    return hashlib.sha256(open(path, "rb").read()).hexdigest()


def read_csv(p):
    return list(csv.reader(open(p, newline="", encoding="utf-8")))


def assert_cols(rows, n, name):
    bad = [i for i, r in enumerate(rows) if len(r) != n]
    if bad:
        sys.exit(f"FATAL: {name} col mismatch: {bad[:5]}")


def iso_ok(t):
    return t.endswith("Z") and len(t) == 20


# ---------------- resident verification (re-runnable via --verify) ----------

ASM_RE = re.compile(r"^([0-9a-f]{8})  ([0-9a-f]+)  (.+)$")
# B14 asm dialect == B13: uppercase mnemonics, CALL targets 0x00xxxxxx
CALL_RE = re.compile(r"^([0-9a-f]{8})  (e8[0-9a-f]{8})\s+CALL (0x[0-9a-f]+)$")


def _norm(s):
    return int(s, 16)  # accepts 00e5b6f0 / 0xe5b6f0 alike (asm vs DB formats)


def load_db_direct(reg_byid):
    """L2 input: frozen-DB CALL_DIRECT/DIRECT edges for the batch functions,
    keyed by from-VA. The input file is pinned to its registry row
    (ART-P04-009, DB v1.2) before any read, so the cross-check is reproducible
    against exactly the registered frozen artifact."""
    row = reg_byid.get(DB_EDGES_ART)
    if row is None or row[6] != DB_EDGES:
        sys.exit(f"FATAL: DB pin row {DB_EDGES_ART} missing or path mismatch")
    raw = open(f"{ROOT}/{DB_EDGES}", "rb").read()
    if hashlib.sha256(raw).hexdigest() != row[9]:
        sys.exit(f"FATAL: {DB_EDGES} does not match registered row {DB_EDGES_ART} "
                 "(sha256) — refusing to cross-check against unpinned input")
    want = {f[2] for f in FUNCS}
    db = {}
    n = 0
    for l in gzip.decompress(raw).decode("utf-8").splitlines():
        r = json.loads(l)
        if r["from"] in want and r["kind"] == "CALL_DIRECT" \
                and r["target_resolution"] == "DIRECT":
            n += 1
            db.setdefault(r["from"], []).append((r["at"], r["to"]))
    return db, n


def check_db_callsites(fid, asm_cs, db_rows):
    """L2 (P06-B10-R1 caliber): bidirectional exact-set equality between the
    asm E8 rel32 callsites (callsite -> target) and the frozen DB
    CALL_DIRECT/DIRECT rows of this function. Candidate (CALL_COMPUTED) and
    unresolved (CALL_INDIRECT) edges are outside L2 by the frozen P05
    three-tier caliber. asm_cs: {cs_int: tgt_int}; db_rows: list of (at, to)."""
    dbcs = {}
    for at, to in db_rows:
        k = _norm(at)
        if k in dbcs:
            sys.exit(f"DB-XCHECK FAIL: {fid}: duplicate DB CALL_DIRECT rows at {at}")
        dbcs[k] = _norm(to)
    miss = sorted(set(asm_cs) - set(dbcs))
    extra = sorted(set(dbcs) - set(asm_cs))
    tmis = sorted(c for c in set(asm_cs) & set(dbcs) if asm_cs[c] != dbcs[c])
    if miss:
        sys.exit(f"DB-XCHECK FAIL: {fid}: {len(miss)} asm E8 callsite(s) missing from "
                 f"DB CALL_DIRECT: {[hex(c) for c in miss[:4]]}")
    if extra:
        sys.exit(f"DB-XCHECK FAIL: {fid}: {len(extra)} DB CALL_DIRECT callsite(s) not "
                 f"in asm E8: {[(hex(c), hex(dbcs[c])) for c in extra[:4]]}")
    if tmis:
        sys.exit(f"DB-XCHECK FAIL: {fid}: {len(tmis)} callsite(s) with asm-vs-DB target "
                 f"mismatch: {[(hex(c), hex(asm_cs[c]), hex(dbcs[c])) for c in tmis[:4]]}")


def load_master_slots():
    """function_master slot sizes (pclntab: entry..next entry incl. padding),
    plus the sorted entry list for the adjacency re-derivation."""
    rows = read_csv(f"{ROOT}/tracking/csv/function_master.csv")
    ei = rows[0].index("entry_address")
    si = rows[0].index("function_size")
    slots = {}
    entries = []
    for r in rows[1:]:
        e = int(r[ei], 16)
        slots[r[0]] = int(r[si])
        entries.append((e, r[0]))
    entries.sort()
    return slots, entries


def verify_func(fid, entry, end, ninstr, src, mod, log, slot, adjacency_ok, reg_byid):
    d = f"analysis/function_reports/{fid}"
    md = json.load(open(f"{ROOT}/{d}/metadata.json", encoding="utf-8"))
    if md["entry_va"] != entry or md["end_va_exclusive"] != end \
            or md["instruction_count"] != ninstr or md["dwarf_source"] != src:
        sys.exit(f"FATAL: {d}/metadata.json boundary/source precondition failed")
    if md["batch_id"] != BATCH or md["module_id"] != mod:
        sys.exit(f"FATAL: {d}/metadata.json batch/module mismatch")
    if not md["decompile_status"].startswith("OK"):
        sys.exit(f"FATAL: {d}: metadata decompile_status not OK (batch declares 20/20 OK)")
    if md["body_size_bytes"] != int(end, 16) - int(entry, 16):
        sys.exit(f"FATAL: {d}: body != end-entry")
    if adjacency_ok is not None and slot != adjacency_ok:
        sys.exit(f"FATAL: {d}: slot {slot} != entry..next-entry {adjacency_ok} "
                 "(pclntab adjacency re-derivation)")
    if "function_master.function_size" not in md.get("size_caliber_note", ""):
        sys.exit(f"FATAL: {d}/metadata.json size_caliber_note missing slot caliber declaration")
    if md["inputs"]["export_log"] != log:
        sys.exit(f"FATAL: {d}/metadata.json export_log != delivered {log}")
    if fid in GO_STDLIB4 and "泛型实例包装（stdlib，非业务）" not in md.get("role", ""):
        sys.exit(f"FATAL: {d}: GO_STDLIB marker missing from role (ISSUE-P06-054 evidence)")
    ms = []
    for l in open(f"{ROOT}/{d}/disassembly.asm", encoding="utf-8"):
        m = ASM_RE.match(l.rstrip("\n"))
        if m:
            ms.append(m)
    if len(ms) != ninstr:
        sys.exit(f"FATAL: {d}/disassembly.asm instruction count {len(ms)} != {ninstr}")
    last = ms[-1]
    if int(last.group(1), 16) + len(last.group(2)) // 2 != int(end, 16):
        sys.exit(f"FATAL: {d}: asm last-instruction end != metadata end")
    nrel = 0
    ncall = 0
    asm_cs = {}
    for m in ms:
        if m.group(3).split()[0] == "CALL":
            ncall += 1
        c = CALL_RE.match(m.group(1) + "  " + m.group(2) + "  " + m.group(3))
        if not c:
            continue
        nrel += 1
        rel = int.from_bytes(bytes.fromhex(c.group(2)[2:]), "little", signed=True)
        if int(c.group(1), 16) + 5 + rel != int(c.group(3), 16):
            sys.exit(f"FATAL: {d}: rel32 target recompute mismatch @ {c.group(1)}")
        asm_cs[int(c.group(1), 16)] = int(c.group(3), 16)
    for n in ("disassembly.asm", "pseudocode_ghidra.c", "analysis.md"):
        fp_ = f"{ROOT}/{d}/{n}"
        if md["files"][n] != {"size": os.path.getsize(fp_), "sha256": sha256(fp_)}:
            sys.exit(f"FATAL: {d}/metadata.json files[{n}] pin does not match disk")
    if md["artifact_ids"]:
        for n, aid in md["artifact_ids"].items():
            r = reg_byid.get(aid)
            if r is None or r[6] != f"{d}/{n}":
                sys.exit(f"FATAL: {d}: artifact_ids[{n}]={aid} registry path mismatch")
    return nrel, ncall, asm_cs


def verify_ev_confidence(evrows):
    """Post-R1 resident guard (ISSUE-P06-053 caliber): the EV rows' confidence
    column must equal the schema-derived confidence of the delivered evidence —
    the real field value where the schema carries one, BF_NOCONF where it does
    not; a default-A on a missing field is exactly the defect class this
    guards against. evrows: dict evidence_id -> row; --verify passes the live
    registry rows (post-production), the Phase-1 build passes the in-memory
    new_ev rows BEFORE anything is written."""
    bad = []
    for fi, (fid, *_r) in enumerate(FUNCS):
        row = evrows.get(ev_id(fi))
        if row is None or row[1] != fid:
            sys.exit(f"FATAL: EV row {ev_id(fi)} missing or function_id mismatch")
        want = load_best_claim(fid)[3]
        if row[9] != want:
            bad.append(f"{fid}: registry {row[9]!r} != derived {want!r}")
    if bad:
        sys.exit("FATAL: EV confidence column drift (default-A class): "
                 + "; ".join(bad[:6]))


def verify_all(reg_byid, evrows="auto"):
    """Two verification layers (P06-B10-R1 caliber): L1 = ASM self-consistency
    (last-instruction exclusive end == metadata end; body == end-entry; slot
    caliber re-derived and declared; three read-only file pins == disk; export
    log letter == group; GO_STDLIB marker on the four wrappers); L2 =
    per-callsite bidirectional exact-set equality against the frozen DB
    CALL_DIRECT/DIRECT rows (ART-P04-009, sha-pinned), with totals asserted:
    rel32 143 = wiring 107 + config 36, all-CALL-edge-class wiring 122 /
    config 36. The R1 EV-confidence guard runs against evrows — "auto" (the
    --verify path) reads the live registry; None skips it (the pre-write
    Phase-1 build, where the EV rows do not exist yet); a dict checks that
    candidate row set."""
    slots, entries = load_master_slots()
    nxt = {entries[i][1]: entries[i + 1][0] - entries[i][0]
           for i in range(len(entries) - 1)}
    db, n_db = load_db_direct(reg_byid)
    total = 0
    grel = {"wiring": 0, "config": 0}
    gcall = {"wiring": 0, "config": 0}
    for fid, _name, entry, end, ninstr, src, mod, log in FUNCS:
        grp = "wiring" if fid in WIRING else "config"
        nrel, ncall, asm_cs = verify_func(fid, entry, end, ninstr, src, mod, log,
                                          slots[fid], nxt.get(fid), reg_byid)
        total += nrel
        grel[grp] += nrel
        gcall[grp] += ncall
        check_db_callsites(fid, asm_cs, db.get(entry, []))
    if total != REL32_TOTAL:
        sys.exit(f"FATAL: asm direct rel32 CALL total {total} != {REL32_TOTAL}")
    for g, n in GROUP_REL32.items():
        if grel[g] != n:
            sys.exit(f"FATAL: group {g} rel32 total {grel[g]} != {n}")
    for g, n in GROUP_CALLCLASS.items():
        if gcall[g] != n:
            sys.exit(f"FATAL: group {g} all-CALL-edge-class total {gcall[g]} != {n}")
    if n_db != REL32_TOTAL:
        sys.exit(f"FATAL: DB CALL_DIRECT/DIRECT rows for the batch {n_db} != "
                 f"{REL32_TOTAL}")
    if evrows == "auto":  # --verify path: check the live registry rows
        evrows = {r[0]: r for r in read_csv(f"{ROOT}/{EVREG}")[1:]}
    if evrows is not None:
        verify_ev_confidence(evrows)
    return slots


# ------------------------------ mechanical extraction -----------------------

RANK = {"E1": 1, "E2": 2, "E3": 3, "E4": 4, "E5": 5}
# B13-R1 (ISSUE-P06-053): explicit marker for a delivered schema that carries
# NO confidence field. Missing != A — no default anywhere.
BF_NOCONF = "未提供"
# delivered verification-status vocabulary of this batch (all 57 entries:
# VERIFIED 51 / PARTIAL_VERIFIED 3 / HYPOTHESIS 1); anything else is refused
ALLOWED_STATUSES = ("PARTIAL_VERIFIED", "HYPOTHESIS")


def normalize_evidence_entries(ev):
    """Schema-transparent normalization. entries-schema passes through as-is
    (real confidence fields); claims-schema keeps every delivered field and
    surfaces a MISSING confidence as the explicit BF_NOCONF marker — never a
    default (B13-R1: the get-default-A pattern is forbidden)."""
    if "claims" in ev:
        return [dict(claim=e["claim"], level=e["grade"],
                     verification_status=e["verification"],
                     confidence=e.get("confidence", BF_NOCONF))
                for e in ev["claims"]]
    return ev["entries"]


def load_best_claim(fid):
    """Mechanical extraction from the delivered evidence.json (no re-analysis).
    The batch delivers TWO schemas — claims[{claim,grade,source,verification}]
    (wiring 14, no confidence field) and entries[{claim,level,confidence,
    verification_status}] (config 6, confidence A) — normalized
    schema-transparently (normalize_evidence_entries). The confidence of the
    selected entry is returned VERBATIM: the real delivered value where the
    field exists, BF_NOCONF where the schema has none. Selection: the first
    entry whose rank (max E-token of the level/grade) equals the function's
    top rank; corroboration claims refused as the selected claim; every entry
    status must be VERIFIED-prefixed or in ALLOWED_STATUSES; a REAL confidence
    field must be A — a missing field is never assumed A.
    Returns (claim, top_level, status, confidence)."""
    ev = json.load(open(f"{ROOT}/analysis/function_reports/{fid}/evidence.json",
                        encoding="utf-8"))
    lst = normalize_evidence_entries(ev)
    ranks = [max(RANK.get(t, 0) for t in re.findall(r"E\d", e.get("level", "")))
             for e in lst]
    top = max(ranks)
    sel = [e for r, e in zip(ranks, lst) if r == top][0]
    if sel["claim"].startswith(CORROBORATION_PREFIXES):
        sys.exit(f"FATAL: {fid}: selected entry is a corroboration claim — "
                 "selection rule violated")
    for e in lst:
        conf = e.get("confidence", BF_NOCONF)
        ver = e.get("verification_status", "")
        if conf != BF_NOCONF:  # real delivered field -> assert it, never invent
            if conf != "A":
                sys.exit(f"FATAL: {fid}: entry confidence drifted: {conf}")
            if ver.startswith("VERIFIED") and conf != "A":
                sys.exit(f"FATAL: {fid}: VERIFIED entry with non-A confidence")
        if ver and not ver.startswith("VERIFIED") and ver not in ALLOWED_STATUSES:
            sys.exit(f"FATAL: {fid}: entry status outside the delivered vocabulary: {ver}")
    lvl = "E5" if top == 5 else {4: "E4", 3: "E3", 2: "E2", 1: "E1", 0: "E0"}[top]
    return sel["claim"], lvl, sel["verification_status"] or "VERIFIED", \
        sel.get("confidence", BF_NOCONF)


def cited_evs(fid, known):
    t = open(f"{ROOT}/analysis/function_reports/{fid}/analysis.md",
             encoding="utf-8").read()
    out = sorted(set(re.findall(r"EV-P06-\d+", t)))
    bad = [e for e in out if e not in known]
    if bad:
        sys.exit(f"FATAL: {fid}/analysis.md cites unknown evidence ids: {bad}")
    return out


# ------------------------------ record builders -----------------------------

MODULE_EV_NOTES = {
    "MOD-001": ("B14 配置组/MOD-001 app/configs（configs.Init 配置装载主编排：flag(configfile/"
                "configtype) 解析→viper SetConfigFile/SetConfigType→ReadInConfig/Unmarshal→"
                "checkConfigValidation 三段 panic(err) 错误闸→WatchConfig/OnConfigChange；"
                "checkConfigValidation 校验闸=P1-1 反相勘误后终判：全文件 ELF 扫描 validate:\" "
                "恰 1 处=RedisConfig.Addr required 运行时类型元数据、validator v10.20.0 嵌套下潜生效"
                "（原 DWARF 负证据推「恒 nil」已撤）；Init.func1 热重载闭包 Unmarshal 失败即 panic、"
                "不重跑校验；configs.init 包级 config=new(Config)）"),
    "MOD-002": ("B14 配置组/MOD-002 app/docs（docs.init.0 swag 文档注册：swag.Register(\"swagger\","
                " SwaggerInfo)，Spec 静态字面量 Title=\"API 接口文档\"/Host=\"api.360.cn\"/"
                "BasePath=\"/v1\"/Version=\"1.0\" 逐字段解码）"),
    "MOD-005": ("B14 配置组/MOD-005 httplib_filter（PrometheusBuilder.report 出站 HTTP 打点："
                "status=resp==nil?-1:StatusCode 哨兵；go-lego prometheus.Wrapper 单例 "
                "QpsCountLog(1.0,Api,Module,Method,status)+LatencyLog；打点失败 zap Error）"),
    "MOD-010": ("B14 wiring 组/MOD-010 app/internal/router（NewHTTPServer 装配器：nil-logger 校验"
                "(pkg/errors)→resource 装配(sse/cache/middleware)→gin-core.New(2 选项闭包)→"
                "go func1→setWebRouter→&Server{Mux}；setWebRouter 全量路由注册恰 1 条 POST "
                "/v1/chat/completions——153/153 指令归属完毕+ELF 全域 itab 扫描+pprof 注册链被 "
                "WithDisablePProf 关闭的补强事实，独立重放成立（P08 routes.csv 素材）；"
                "func1/func1.1 crontab 同步 goroutine 对 defer recover→zap.Fatal）"),
    "MOD-039": ("B14 wiring 组/MOD-039 main（main.main 进程启动链：configs.Init→logger.NewJSONLogger"
                "(4 选项)→NewHTTPServer→&http.Server{:8001,Mux}→go func1(ListenAndServe)→"
                "NewHook.Close 3 关闭钩子阻塞→func9 Sync defer；func2=HTTP 优雅关闭（唯一实际生效钩子）；"
                "func3(DB)/func4(cache) 运行时空转——*router.Server 唯一构造点仅写 Mux、Db/Cache 恒 nil"
                "（静态全覆盖推断 PARTIAL_VERIFIED 如实落档，P10 材料）；4 个 "
                "sync/atomic.Pointer[net/http.response] 泛型实例：stdlib 纯转发体/零调用点死实例，"
                "GO_STDLIB 归类勘误建议 ISSUE-P06-054 待用户决策）"),
}
EV_DISCLOSE_PV = "；选定 claim PARTIAL_VERIFIED 如实落档（空转=静态全覆盖推断，P10 隔离动态验证候选）"
EV_DISCLOSE_HYP = "；次要槽位映射条目 HYPOTHESIS 如实保留（db.Repo 为 runtime.iface 无静态方法表）"
EV_DISCLOSE_NOCONF = "；claims-schema 无 confidence 字段→未提供（B13-R1 后归一化规则，无默认 A）"
EV_DISCLOSE_054 = "；GO_STDLIB 归类勘误建议全文登记 ISSUE-P06-054（分母决策留用户，本批零改册）"

FP_NOTE = {
    "MOD-001": ("P06-B14：configs 四函数 F06（Init 编排+校验闸 P1-1 反相勘误终判 RedisConfig.Addr "
                "required 运行时元数据生效+热重载闭包+包级 init）；R02+ 留 P07"),
    "MOD-002": "P06-B14：docs.init.0 swag 注册 F06（SwaggerInfo 静态字面量四字段）；R02+ 留 P07",
    "MOD-005": "P06-B14：PrometheusBuilder.report 出站打点 F06（-1 哨兵+go-lego Wrapper 单例）；R02+ 留 P07",
    "MOD-010": ("P06-B14：router 四函数 F06（NewHTTPServer 装配器+setWebRouter 恰 1 路由独立重放成立"
                "+crontab goroutine 对）；R02+ 留 P07"),
    "MOD-039": ("P06-B14：main 十函数 F06（main.main 启动链+func1 ListenAndServe+func2 HTTP 优雅关闭"
                "+func3/func4 空转（Server Db/Cache 恒 nil）如实落档+func9 Sync+4 个 "
                "sync/atomic.Pointer[net/http.response] stdlib 泛型实例 ISSUE-P06-054）；R02+ 留 P07"),
}


def build_metadata(fid, T, art_ids):
    """Backfill the delivered metadata.json: session/artifact ids, anchor time;
    re-verify the embedded file hashes."""
    p = f"{ROOT}/analysis/function_reports/{fid}/metadata.json"
    md = json.load(open(p, encoding="utf-8"))
    md["session_id"] = SESSION
    md["artifact_ids"] = art_ids
    md["created_at"] = T
    for n in ("disassembly.asm", "pseudocode_ghidra.c", "analysis.md"):
        fp_ = f"{ROOT}/analysis/function_reports/{fid}/{n}"
        md["files"][n] = {"size": os.path.getsize(fp_), "sha256": sha256(fp_)}
    return (json.dumps(md, ensure_ascii=False, indent=2) + "\n").encode("utf-8")


def build_evidence(fid, T, art_ids, refs):
    p = f"{ROOT}/analysis/function_reports/{fid}/evidence.json"
    ev = json.load(open(p, encoding="utf-8"))
    ev["session_id"] = SESSION
    ev["registered_evidence_ids"] = refs
    ev["artifact_ids"] = art_ids
    ev["created_at"] = T
    return (json.dumps(ev, ensure_ascii=False, indent=2) + "\n").encode("utf-8")


def build_art_rows(T):
    rows = []
    for fi, (fid, _n, _e, _d, ninstr, _s, _m, _l) in enumerate(FUNCS):
        d = f"analysis/function_reports/{fid}"
        descs = {t[0]: t[3] for t in ART_TYPES}
        for i, (n, typ, fmt, _d) in enumerate(ART_TYPES):
            rows.append((art_id(fi, i), fid, d + "/" + n, typ, fmt, descs[n]))
    rows.append((art_id(len(FUNCS), 0), "", SCRIPT_REL, "REGISTRATION_SCRIPT", "PYTHON",
                 "P06-B14 登记脚本（P0 小模块收尾批五模块 20 函数两组并行：wiring 组 14="
                 "MOD-010 router 4+MOD-039 main 10（含 4 个 sync/atomic.Pointer[net/http.response]"
                 " 泛型实例），config 组 6=MOD-001 configs 4+MOD-002 docs 1+MOD-005 "
                 "httplib_filter 1——指令 11-291，20/20 反编译成功；143 条直呼 rel32 由本脚本常驻"
                 "验证段两层自证：L1 逐条字节重算==显示目标+L2 与冻结 DB CALL_DIRECT/DIRECT 逐调用点"
                 "双向集合相等==143（wiring 107/config 36），全 CALL 边类组界 wiring 122/config 36"
                 " 断言（--verify 可复跑）；外审 PASS-WITH-NOTES：恰 1 路由独立重放成立（153/153 指令"
                 "归属+ELF 全域 itab 扫描+pprof 链被 WithDisablePProf 关闭）、func3/func4 空转成立"
                 "（Server Db/Cache 恒 nil）、P1-1 checkConfigValidation 反相修正闭环（恰 1 规则="
                 "RedisConfig.Addr required 运行时元数据）、P2-2 CALL 两口径落档（主会话「126」勘误"
                 "沿先例）；EV-P06-372..391 双 schema（claims 14 无 confidence→未提供 R1 规则/"
                 "entries 6 real A）归一化机械提取+R1 EV confidence 常驻核验；ISSUE-P06-054 新建 "
                 "OPEN（GO_STDLIB 分类勘误建议，分母决策留用户，本批零改册）；100 产物 "
                 "ART-P06-1895..1994+本行 1995（reg==disk 断言）；报告文件由分析会话交付、本脚本仅"
                 "机械回填 session_id/artifact_ids/registered_evidence_ids/created_at（写入前拒绝"
                 "已回填目标）；登记纪律=六类预检+回滚验证+拒绝负测；生产事务载体：最终门禁在包络内+"
                 "包络外零验证器；自带双形状自测/结构自检）"))
    return rows


def append_art_rows(new_ar, T):
    for aid, fid, path, typ, fmt, desc in build_art_rows(T):
        p = f"{ROOT}/{path}"
        new_ar.append([aid, TASK, BATCH, fid, MOD_OF.get(fid, ""), typ, path, fmt,
                       str(os.path.getsize(p)), sha256(p),
                       "1", T, SESSION, desc, "VERIFIED",
                       "ART-P06-035;ART-P06-046" if fid == "" else ""])


# ------------------------------ script identity ----------------------------

def _assert_script_matches_registry(reg):
    aid = art_id(len(FUNCS), 0)
    live = {r[0]: r for r in reg[1:]}.get(aid)
    if live is None:
        return  # production pre-run / drill base: not yet registered
    blob = open(os.path.abspath(__file__), "rb").read()
    if live[9] != hashlib.sha256(blob).hexdigest() or live[8] != str(len(blob)):
        sys.exit(f"FATAL: executed script bytes differ from registered row {aid} "
                 "(reg==disk assertion)")


# ------------------------------ overlay + drills ---------------------------

def _pristine_report(rel, blob):
    """Drill input reconstruction: pre-production the delivered bytes are already
    pristine — pass through; post-production reverse the mechanical backfill in
    place, then round-trip verified: re-applying the backfill at the live values
    must reproduce the live bytes exactly, else hard-fail. This batch's
    delivered files are homogeneous in shape: session_id/registered_evidence_ids/
    artifact_ids exist pristine (in-place overwrite) and created_at exists in
    metadata (in-place) but is appended at the evidence tail when the schema
    lacks it — the appended suffix is re-derived from the live key order, so
    both shapes (and mixes) reverse exactly. created_at's delivered value is
    not recoverable post-run and no verification depends on it (the backfill
    overwrites it with the anchor)."""
    BF_KEYS = ("session_id", "registered_evidence_ids", "artifact_ids", "created_at")
    d = json.loads(blob.decode("utf-8"))
    if d.get("session_id") is None:
        return blob
    ks = list(d.keys())
    appended = set()
    for k in reversed(BF_KEYS):
        if ks and ks[-1] == k:
            appended.add(k)
            ks.pop()
        else:
            break
    rev = json.loads(json.dumps(d))
    for k in appended:
        del rev[k]
    if "session_id" in rev:
        rev["session_id"] = None
    if "registered_evidence_ids" in rev:
        rev["registered_evidence_ids"] = []
    if "artifact_ids" in rev:
        rev["artifact_ids"] = {}
    fwd = json.loads(json.dumps(rev))
    for k in BF_KEYS:
        if k in d:
            fwd[k] = d[k]
    if (json.dumps(fwd, ensure_ascii=False, indent=2) + "\n").encode("utf-8") != blob:
        sys.exit(f"DRILL FAIL: pristine reconstruction round-trip mismatch: {rel}")
    return (json.dumps(rev, ensure_ascii=False, indent=2) + "\n").encode("utf-8")


def _overlay_test_tree(td):
    """Drill tree = git archive BASE_COMMIT + version-pinned shared scripts +
    THIS script + the 20 pristine report dirs."""
    subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                   stdout=open(os.path.join(td, "base.tar"), "wb"))
    subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
    live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
    for rel, aid in OVERLAY_PINNED:
        row = live[aid]
        blob = open(os.path.join(ROOT, rel), "rb").read()
        if hashlib.sha256(blob).hexdigest() != row[9] or str(len(blob)) != row[8]:
            sys.exit(f"ROLLBACK-TEST FAIL: version pinning: {rel} does not match "
                     f"registry row {aid} (sha256/size)")
        dst = os.path.join(td, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        open(dst, "wb").write(blob)
    blob = open(os.path.abspath(__file__), "rb").read()
    row = live.get(art_id(len(FUNCS), 0))
    if row is not None and (hashlib.sha256(blob).hexdigest() != row[9]
                            or str(len(blob)) != row[8]):
        sys.exit(f"ROLLBACK-TEST FAIL: script overlay does not match its registry row "
                 f"{art_id(len(FUNCS), 0)} (sha256/size) — the executed bytes and the "
                 f"registered bytes must be identical (R16)")
    dst = os.path.join(td, SCRIPT_REL)
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    open(dst, "wb").write(blob)
    for fid, *_rest in FUNCS:
        for n in ("analysis.md", "disassembly.asm", "pseudocode_ghidra.c",
                  "metadata.json", "evidence.json"):
            rel = f"analysis/function_reports/{fid}/{n}"
            dst = os.path.join(td, rel)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            b = open(os.path.join(ROOT, rel), "rb").read()
            if n in ("metadata.json", "evidence.json"):
                b = _pristine_report(rel, b)
            open(dst, "wb").write(b)


def _write_csv(path, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)


def _assert_untouched(td, pre):
    for x in TOUCHED:
        now = open(os.path.join(td, x), "rb").read()
        assert now == pre[x], f"TOUCHED file modified: {x}"


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p06b14refusal-")
    try:
        # scenario a: pre-existing P06-B14 batch_tasks row
        _overlay_test_tree(td)
        btp = os.path.join(td, "tracking/csv/batch_tasks.csv")
        rows = read_csv(btp)
        rows.append([BATCH] + ["seed"] * 15)
        _write_csv(btp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-a FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr, \
            f"REFUSAL-a FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario b: one backfill target already registered (session_id non-null)
        _overlay_test_tree(td)
        sentinel = os.path.join(td, "analysis/function_reports/FUNC-0xea55c0/metadata.json")
        md = json.load(open(sentinel, encoding="utf-8"))
        md["session_id"] = SESSION  # simulate a completed backfill
        open(sentinel, "w", encoding="utf-8").write(
            json.dumps(md, ensure_ascii=False, indent=2) + "\n")
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-b FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRE-WRITE REFUSAL" in r.stderr, \
            f"REFUSAL-b FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        print("REFUSAL-TEST PASS: pre-seeded P06-B14 batch row -> ONE-SHOT GUARD refusal; "
              "pre-backfilled metadata target -> PRE-WRITE REFUSAL; both runs left every "
              "TOUCHED file byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p06b14rollback-")
    try:
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        base_counts = {x: len(base[x].splitlines()) for x in
                       (REG, EVREG, FP, MT, BT, PT, SH, VR, IT)}
        # round 1: injected final-gate failure -> byte-level rollback
        r1 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td, "--inject-final-gate"],
                            capture_output=True, text=True, cwd=td)
        assert r1.returncode != 0, "ROLLBACK-TEST FAIL: injected run exited 0"
        _assert_untouched(td, base)
        for x, n in base_counts.items():
            assert len(open(os.path.join(td, x), "rb").read().splitlines()) == n, \
                f"ROLLBACK-TEST FAIL: row count changed: {x}"
        # round 2: clean retry -> success; changeset equality vs production tree
        r2 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td], capture_output=True, text=True, cwd=td)
        assert r2.returncode == 0, f"ROLLBACK-TEST FAIL: retry failed: {r2.stderr[-600:]}"
        for rel in REPORT_FILES + TOUCHED:
            prod = open(os.path.join(ROOT, rel), "rb").read()
            test = open(os.path.join(td, rel), "rb").read()
            if rel == SNAP:
                pj = json.loads(prod)
                tj = json.loads(test)
                pj.pop("root_used", None)
                tj.pop("root_used", None)
                assert pj == tj, f"ROLLBACK-TEST FAIL: snapshot diff: {rel}"
                continue
            if rel == REG:
                ra = list(csv.reader(test.replace(td.encode(), ROOT.encode()).decode().splitlines()))
                rb = list(csv.reader(prod.decode().splitlines()))
                assert len(ra) == len(rb), f"ROLLBACK-TEST FAIL: registry row count: {rel}"
                for i, (xa, xb) in enumerate(zip(ra, rb)):
                    if xa == xb:
                        continue
                    assert xa[0] == "ART-P06-036" and xb[0] == "ART-P06-036", \
                        f"ROLLBACK-TEST FAIL: registry row {i} differs (id={xa[0]})"
                    assert len(xa) == len(xb) == 16
                    for j in range(16):
                        if j in (8, 9):
                            continue
                        assert xa[j] == xb[j], \
                            f"ROLLBACK-TEST FAIL: registry 036 row col{j}: {xa[j]!r} vs {xb[j]!r}"
                continue
            if test != prod:
                test2 = test.replace(td.encode(), ROOT.encode())
                assert test2 == prod, \
                    f"ROLLBACK-TEST FAIL: changeset differs from production: {rel}"
        # round 3: one-shot guard rerun refusal
        r3 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td], capture_output=True, text=True, cwd=td)
        assert r3.returncode != 0, "RERUN-TEST FAIL: rerun exited 0"
        assert "ONE-SHOT GUARD" in r3.stderr, \
            f"RERUN-TEST FAIL: guard message missing ({r3.stderr[-400:]})"
        print("ROLLBACK-TEST PASS: injected final-gate failure rolled back every TOUCHED "
              "file byte-identically and preserved row counts; clean retry succeeded; "
              "changeset byte-equal to the production tree "
              "(root_used/path normalization only); third run refused by the one-shot guard")
    finally:
        shutil.rmtree(td, ignore_errors=True)


# ---------------------------------- main ------------------------------------

def main():
    global ROOT
    args = sys.argv[1:]
    if "--self-test" in args:
        _bad9 = ["ISSUE-X", "T", "t", "d", "P1", "LOW", "s", "r", "a"]
        try:
            assert_cols([["h"] * 17, _bad9], 17, "selftest-negative-9col-issue")
            sys.exit("SELF-TEST FAIL: 9-column issue row accepted")
        except SystemExit as e:
            if "col mismatch" not in str(e):
                raise
        _bad13 = ["S-X", "2026-01-01", "g", "P06", "b", "f", "w", "a", "0", "0", "i", "c", "n"]
        try:
            assert_cols([["h"] * 14, _bad13], 14, "selftest-negative-13col-session")
            sys.exit("SELF-TEST FAIL: 13-column session row accepted")
        except SystemExit as e:
            if "col mismatch" not in str(e):
                raise
        try:
            assert_cols([["h"] * 17, ["ok"] * 17], 17, "selftest-positive-17col")
            assert_cols([["h"] * 14, ["ok"] * 14], 14, "selftest-positive-14col")
            assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-positive-16col")
            assert_cols([["h"] * 15, ["ok"] * 15], 15, "selftest-positive-15col")
            assert_cols([["h"] * 13, ["ok"] * 13], 13, "selftest-positive-13col")
        except SystemExit as e:
            sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
        # DB cross-check layer (P06-B10-R1 caliber): positive control on real B14
        # bytes (ea55c0 callsites 0xea5604->0xdf4ca0 = chat_service.New /
        # 0xea5620->0x412380, byte-recomputed) + four negatives
        _ga = {int("ea5604", 16): int("df4ca0", 16), int("ea5620", 16): int("412380", 16)}
        _gd = [("0xea5604", "0xdf4ca0"), ("0xea5620", "0x412380")]
        check_db_callsites("SELFTEST-positive", dict(_ga), list(_gd))
        _neg = [
            ("missing-edge", _gd[:1]),                                    # one DB edge deleted
            ("phantom-edge", _gd + [("0xea5677", "0xdead000")]),          # extra DB edge
            ("duplicate-edge", _gd + [("0xea5604", "0xdf4ca0")]),         # duplicate row
            ("target-tamper", [("0xea5604", "0xdf4ca1"), ("0xea5620", "0x412380")]),
        ]
        for _tag, _db in _neg:
            try:
                check_db_callsites("SELFTEST-" + _tag, dict(_ga), list(_db))
                sys.exit(f"SELF-TEST FAIL: DB-xcheck negative '{_tag}' was accepted")
            except SystemExit as e:
                if "DB-XCHECK FAIL" not in str(e):
                    raise
        # B13-R1 negative (ISSUE-P06-053): a claims-schema entry WITHOUT a
        # confidence field must surface the explicit marker — never a
        # default A; a delivered field passes through verbatim
        _nc = normalize_evidence_entries(
            {"claims": [{"claim": "c", "grade": "E2", "source": "s",
                         "verification": "VERIFIED"}]})
        assert _nc[0]["confidence"] == BF_NOCONF, \
            f"SELF-TEST FAIL: missing confidence defaulted to {_nc[0]['confidence']!r}"
        assert _nc[0]["confidence"] != "A", "SELF-TEST FAIL: default-A resurfaced"
        _wc = normalize_evidence_entries(
            {"claims": [{"claim": "c", "grade": "E2", "source": "s",
                         "verification": "VERIFIED", "confidence": "B"}]})
        assert _wc[0]["confidence"] == "B", \
            "SELF-TEST FAIL: delivered confidence field not passed through"
        print("SELF-TEST PASS: production assert_cols rejects 9-col issue and 13-col "
              "session rows and accepts well-formed rows; DB cross-check layer: positive "
              "control accepted and four negatives (missing-edge / phantom-edge / "
              "duplicate-edge / target-tamper) all refused with DB-XCHECK FAIL; "
              "confidence schema-transparency: claims-schema entry without the field "
              "surfaces 未提供 (never default A) and a delivered field passes through "
              "verbatim (ISSUE-P06-053 negative)")
        return
    if "--test-no-post-envelope-exit" in args:
        src = open(os.path.abspath(__file__), encoding="utf-8").read()
        tail = src.rsplit("# POST-ENVELOPE", 1)[1]
        if "subprocess.run" in tail:
            sys.exit("NO-POST-ENVELOPE-EXIT FAIL: a validator invocation exists after the transaction envelope")
        print("NO-POST-ENVELOPE-EXIT PASS: no validator invocation exists after the transaction envelope")
        return

    if "--root" in args:
        ROOT = args[args.index("--root") + 1]
        args = [a for i, a in enumerate(args)
                if a != "--root" and (i == 0 or args[i - 1] != "--root")]
    ar0 = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar0, 16, "artifact_registry(pre)")
    reg_byid = {r[0]: r for r in ar0[1:]}

    if "--verify" in args:
        verify_all(reg_byid)
        print(f"VERIFY PASS: 20/20 functions two-layer verified (L1 ASM self-consistency: "
              f"last-instruction exclusive end == metadata end; body == end-entry; slot "
              f"caliber re-derived (entry+slot==next-entry) and declared; three read-only "
              f"file pins == disk; export-log letter == group; GO_STDLIB marker asserted "
              f"on the four wrappers; 143/143 rel32 targets recompute from raw bytes; "
              f"L2 DB cross-check: 143/143 callsite/target pairs bidirectionally equal to "
              f"the frozen DB CALL_DIRECT/DIRECT rows of {DB_EDGES_ART}; group totals "
              f"rel32 wiring={GROUP_REL32['wiring']}/config={GROUP_REL32['config']}, "
              f"all-CALL-edge-class wiring={GROUP_CALLCLASS['wiring']}/"
              f"config={GROUP_CALLCLASS['config']}; EV confidence column == schema-derived "
              f"confidence for 20/20 (6 real A / 14 未提供, no-default guard per "
              f"ISSUE-P06-053)) against {ROOT}")
        return

    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit("usage: p06_b14_register.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert iso_ok(T), T

    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    if "--test-rollback" in args:
        run_test_rollback(T)
        return
    inject_gate = "--inject-final-gate" in args

    # ---- ONE-SHOT pre-flight: SIX record classes + markers, BEFORE any write ----
    _hits = []
    _bt0 = read_csv(f"{ROOT}/{BT}")
    assert_cols(_bt0, 16, "batch_tasks(pre)")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        _hits.append(f"batch_tasks: {BATCH}")
    if any(r and r[0] == art_id(len(FUNCS), 0) for r in ar0[1:]):
        _hits.append(f"artifact_registry: {art_id(len(FUNCS), 0)}")
    _pt0 = read_csv(f"{ROOT}/{PT}")
    assert_cols(_pt0, 15, "project_tasks(pre)")
    if any(r and r[0] == TASK for r in _pt0[1:]):
        _hits.append(f"project_tasks: {TASK}")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        _hits.append(f"session_history: {SESSION}")
    _it0 = read_csv(f"{ROOT}/{IT}")
    assert_cols(_it0, 17, "issue_tracker(pre)")
    if any(r and r[0] == "ISSUE-P06-054" for r in _it0[1:]):
        _hits.append("issue_tracker: ISSUE-P06-054")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if _ck0.get("last_completed_task_id") == TASK:
        _hits.append("checkpoint: last_completed_task_id already P06-B14")
    if f"（{SESSION}" in _ck0.get("notes", "") or f"({SESSION}" in _mf0.get("notes", ""):
        _hits.append("checkpoint/manifest: P06-B14 paragraph already present")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: this run continues exactly from the P06-B13-R1 state ----
    if _ck0.get("last_completed_task_id") != "P06-B13-R1" \
            or _ck0.get("current_batch_id") != "P06-B13":
        sys.exit(f"PRECONDITION REFUSAL: checkpoint not at the P06-B13-R1 state "
                 f"(last_completed_task_id={_ck0.get('last_completed_task_id')}, "
                 f"current_batch_id={_ck0.get('current_batch_id')})")
    if _ck0.get("pending_task_ids") != [] \
            or _ck0.get("open_issue_ids") != ["ISSUE-P06-050", "ISSUE-P06-051",
                                              "ISSUE-P06-052"]:
        sys.exit(f"PRECONDITION REFUSAL: pending/open drifted "
                 f"(pending={_ck0.get('pending_task_ids')}, "
                 f"open={_ck0.get('open_issue_ids')})")
    _r036 = reg_byid.get("ART-P06-036")
    _r002 = reg_byid.get("ART-P02-002")
    if _r036 is None or _r036[10] != "43" or _r002 is None or _r002[10] != "17":
        sys.exit(f"PRECONDITION REFUSAL: registry base versions drifted "
                 f"(036={_r036 and _r036[10]}, 002={_r002 and _r002[10]})")
    if len(ar0) - 1 != 1972:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry rows {len(ar0) - 1} != 1972")
    _assert_script_matches_registry(ar0)

    # ---- pre-write refusal (B9..B13 shape: backfill targets must be pristine) ----
    _backfilled = [p for p in BACKFILLED
                   if json.load(open(f"{ROOT}/{p}", encoding="utf-8")).get("session_id") is not None]
    if _backfilled:
        sys.exit("PRE-WRITE REFUSAL: backfill target(s) already registered (session_id "
                 "non-null — fully or partially executed run): " + "; ".join(_backfilled))
    _missing = [p for p in REPORT_FILES if not os.path.exists(f"{ROOT}/{p}")]
    if _missing:
        sys.exit("PRE-WRITE REFUSAL: expected delivered report file(s) missing: "
                 + "; ".join(_missing))

    # ================= Phase 1: read-only build =================
    verify_all(reg_byid, evrows=None)  # EV rows do not exist yet; guarded below

    ar_ids = set(reg_byid)
    _want = {art_id(fi, i) for fi in range(len(FUNCS) + 1) for i in range(5)
             if not (fi == len(FUNCS) and i > 0)}
    _clash = sorted(_want & ar_ids)
    assert not _clash, f"ART id clash: {_clash[:5]}"
    final_rows = len(ar0) - 1 + 101  # 100 report artifacts + script row
    assert final_rows == 2073, final_rows

    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(pre)")
    ev_ids = {r[0] for r in ev[1:]}
    _ev_clash = sorted({ev_id(i) for i in range(len(FUNCS))} & ev_ids)
    assert not _ev_clash, f"EV id clash: {_ev_clash}"
    new_ev = [row[:] for row in ev]

    fp = read_csv(f"{ROOT}/{FP}")
    assert_cols(fp, 15, "function_progress(pre)")
    new_fp = [row[:] for row in fp]

    mt = read_csv(f"{ROOT}/{MT}")
    assert_cols(mt, 14, "module_tasks(pre)")
    new_mt = [row[:] for row in mt]

    new_bt = [row[:] for row in _bt0]
    new_pt = [row[:] for row in _pt0]
    new_sh = [row[:] for row in _sh0]
    new_it = [row[:] for row in _it0]

    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results(pre)")
    new_vr = [row[:] for row in vr]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == "VAL-P06-002"]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024）

    new_c = json.loads(json.dumps(_ck0))
    new_m = json.loads(json.dumps(_mf0))

    # ---- mechanical extraction over the batch (stratification guard) ----
    RAW = {}
    LVL = {}
    ST = {}
    CONF = {}
    for f in FUNCS:
        c, lv, st, cf = load_best_claim(f[0])
        RAW[f[0]] = c
        LVL[f[0]] = lv
        ST[f[0]] = st
        CONF[f[0]] = cf
    _lvl_cnt = Counter(LVL.values())
    assert _lvl_cnt == Counter({"E5": 13, "E3": 2, "E2": 3, "E1": 2}), _lvl_cnt
    # confidence stratification: real A only in the entries-schema config group;
    # the claims-schema wiring 14 surface BF_NOCONF (never default A)
    _conf_cnt = Counter(CONF.values())
    assert _conf_cnt == Counter({"A": 6, BF_NOCONF: 14}), _conf_cnt
    assert {f[0] for f in FUNCS if CONF[f[0]] == "A"} == CONFIG, \
        "real-A membership must equal the entries-schema config group"
    # status stratification: the two PARTIAL_VERIFIED selections are the
    # disclosed no-op hooks; HYPOTHESIS entries exist only in func3
    _st_cnt = Counter(ST.values())
    assert _st_cnt == Counter({"VERIFIED": 18, "PARTIAL_VERIFIED": 2}), _st_cnt
    assert {f[0] for f in FUNCS if ST[f[0]] == "PARTIAL_VERIFIED"} == set(PV_SET)
    _hyp = set()
    for f in FUNCS:
        evj = json.load(open(f"{ROOT}/analysis/function_reports/{f[0]}/evidence.json",
                             encoding="utf-8"))
        lst = evj.get("claims") or evj["entries"]
        if any(e.get("verification", e.get("verification_status")) == "HYPOTHESIS"
               for e in lst):
            _hyp.add(f[0])
    assert _hyp == set(HYP_FUNCS), _hyp
    assert len(set(RAW.values())) == 20, "selected claims must be function-unique"
    _cited = {f[0]: cited_evs(f[0], ev_ids) for f in FUNCS}

    # ---- report backfill blobs (built read-only; writes in Phase 2) ----
    blobs = {}
    for fi, (fid, *_rest) in enumerate(FUNCS):
        d = f"analysis/function_reports/{fid}"
        art_ids = {n: art_id(fi, i) for i, n in
                   enumerate(("disassembly.asm", "pseudocode_ghidra.c",
                              "analysis.md", "metadata.json", "evidence.json"))}
        refs = sorted(set([ev_id(fi)] + _cited[fid]))
        blobs[f"{d}/metadata.json"] = build_metadata(fid, T, art_ids)
        blobs[f"{d}/evidence.json"] = build_evidence(fid, T, art_ids, refs)

    # ---- evidence registry rows (this batch; zero-padded) ----
    for fi, (fid, _name, _entry, _end, _ninstr, _src, mod, _log) in enumerate(FUNCS):
        note = MODULE_EV_NOTES[mod]
        if fid in PV_SET:
            note += EV_DISCLOSE_PV
        if fid in HYP_FUNCS:
            note += EV_DISCLOSE_HYP
        if fid in WIRING:
            note += EV_DISCLOSE_NOCONF
        if fid in GO_STDLIB4:
            note += EV_DISCLOSE_054
        new_ev.append([ev_id(fi), fid, mod,
                       "DATA_FLOW",
                       LVL[fid], "original/app",
                       f"analysis/function_reports/{fid}/ (asm 逐坐标+analysis.md)",
                       ";".join(art_id(fi, i) for i in range(5)),
                       RAW[fid], CONF[fid], ST[fid], T, note])
    assert_cols(new_ev, 13, "evidence_registry(new)")
    # R1 resident guard against the candidate rows, pre-write (ISSUE-P06-053)
    verify_ev_confidence({r[0]: r for r in new_ev[1:]})

    # ---- function_progress rows ----
    fpid = {r[0]: i for i, r in enumerate(new_fp)}
    for fi, (fid, _name, _entry, _end, _ninstr, _src, mod, _log) in enumerate(FUNCS):
        i = fpid[fid]
        r = new_fp[i]
        assert r[1] == "F01_DISCOVERED" and r[2] == "R00_NOT_STARTED", (fid, r[1], r[2])
        r[1] = "F06_SEMANTIC_ANALYZED"
        r[2] = "R01_SOURCE_IDENTIFIED"
        r[9] = "ANALYSIS_VERIFIED"
        r[10] = SESSION
        r[11] = T
        r[13] = ";".join(art_id(fi, k) for k in range(5))
        r[14] = FP_NOTE[mod]
    assert_cols(new_fp, 15, "function_progress(new)")

    # ---- module_tasks: five P0 modules reach full analyzed coverage ----
    MT_NOTES = {
        "MOD-001": ("P06-B14/S-20261130-002：4/4 函数 F06_SEMANTIC_ANALYZED（configs.Init "
                    "配置装载主编排+checkConfigValidation 校验闸（P1-1 反相勘误终判：恰 1 规则="
                    "RedisConfig.Addr validate:required 运行时元数据、validator v10.20.0 嵌套"
                    "下潜生效）+Init.func1 viper OnConfigChange 热重载闭包+configs.init 包级 "
                    "config=new(Config)）；P08 素材：redis addr validation_rule=required；"
                    "P07 重建未开始故 IN_PROGRESS，待外部复审"),
        "MOD-002": ("P06-B14/S-20261130-002：1/1 函数 F06_SEMANTIC_ANALYZED（docs.init.0 "
                    "swag.Register：SwaggerInfo 静态字面量 Title=\"API 接口文档\"/Host="
                    "\"api.360.cn\"/BasePath=\"/v1\"/Version=\"1.0\"）；P07 重建未开始故 "
                    "IN_PROGRESS，待外部复审"),
        "MOD-005": ("P06-B14/S-20261130-002：1/1 函数 F06_SEMANTIC_ANALYZED（"
                    "PrometheusBuilder.report 出站 HTTP 打点：status=-1 哨兵+go-lego "
                    "prometheus.Wrapper 单例 QpsCountLog/LatencyLog+失败 zap Error）；"
                    "P07 重建未开始故 IN_PROGRESS，待外部复审"),
        "MOD-010": ("P06-B14/S-20261130-002：4/4 函数 F06_SEMANTIC_ANALYZED（NewHTTPServer "
                    "装配器+setWebRouter 全量路由恰 1 条 POST /v1/chat/completions（153/153 "
                    "指令归属+ELF 全域 itab 扫描+pprof 链被 WithDisablePProf 关闭，独立重放成立→"
                    "P08 routes.csv）+crontab 同步 goroutine 对 func1/func1.1）；P07 重建未开始"
                    "故 IN_PROGRESS，待外部复审"),
        "MOD-039": ("module_id anchors main.go bootstrap; master package_path 'main' merges "
                    "inventory views 'app'(5, source-file) + 'main'(5, no-file); "
                    "P06-B14/S-20261130-002：10/10 函数 F06_SEMANTIC_ANALYZED（main.main 启动链+"
                    "func1 ListenAndServe goroutine+func2 HTTP 优雅关闭（唯一实际生效钩子）+"
                    "func3(DB)/func4(cache) 运行时空转——*router.Server 唯一构造点仅写 Mux、"
                    "Db/Cache 恒 nil（静态全覆盖推断如实落档，P10 材料）+func9 Sync defer+4 个 "
                    "sync/atomic.Pointer[net/http.response] 泛型实例：宿主类型为 go1.21.5 "
                    "net/http 标准库、纯转发体、本四独立副本全二进制零调用点（死实例），GO_STDLIB "
                    "归类勘误建议与分母变更（704→700）已登记 ISSUE-P06-054 待用户决策"
                    "（原 notes「4 generic … attributed PROJECT_BUSINESS (instantiated in "
                    "main.go code)」措辞按事实修正，册面数字未动）；P07 重建未开始故 IN_PROGRESS，"
                    "待外部复审"),
    }
    for m, note in MT_NOTES.items():
        mti = [i for i, r in enumerate(new_mt) if r and r[0] == m]
        assert len(mti) == 1, m
        i = mti[0]
        assert new_mt[i][9] == "NOT_STARTED", (m, new_mt[i][9])
        assert new_mt[i][5] == "0", (m, new_mt[i][5])
        assert new_mt[i][4] == str(len(_mod[m])), (m, new_mt[i][4])
        new_mt[i][5] = new_mt[i][4]
        new_mt[i][9] = "IN_PROGRESS"
        new_mt[i][13] = note
    assert_cols(new_mt, 14, "module_tasks(new)")

    # ---- batch_tasks P06-B14 ----
    FIDS = ";".join(f[0] for f in FUNCS)
    new_bt.append([BATCH, "MOD-001;MOD-002;MOD-005;MOD-010;MOD-039",
                   "P0 小模块收尾批（configs/docs/httplib_filter/router/main 五模块 20 函数："
                   "wiring 组 14+config 组 6，两组并行）",
                   "adaptive_multi_module_two_groups",
                   FIDS, 20,
                   "SMALL(指令 11-291；20/20 反编译成功)",
                   "P06-B13", "1", "1", "COMPLETED", SESSION,
                   "ghidra_proj/export_p06_b14_a.log;ghidra_proj/export_p06_b14_b.log;analysis/disassembly/db v1.2(ART-P04-009 call_edges 钉扎);tracking/csv/function_master.csv(ART-P02-001);B1..B13 批次报告;ghidra_proj/tpg_app.gpr",
                   f"analysis/function_reports/FUNC-0x7ccfa0..FUNC-0xeaa440(ART-P06-{ART_BASE}..ART-P06-{ART_BASE + 99});ghidra_proj/export_p06_b14_a.log;ghidra_proj/export_p06_b14_b.log;tracking/csv/function_progress.csv",
                   "20/20 asm+伪代码+ELF 解码一致（20/20 反编译成功）；143 条直呼 rel32 两层自证"
                   "==DB 边（wiring 107/config 36；L1 逐条字节重算+L2 与冻结 DB "
                   "CALL_DIRECT/DIRECT 逐调用点双向集合相等，--verify 可复跑）；P1-1 "
                   "checkConfigValidation 反相修正闭环（恰 1 规则=RedisConfig.Addr required "
                   "运行时元数据、validator 嵌套下潜生效）；「全服务恰 1 条路由」独立重放成立"
                   "（setWebRouter 153/153 指令归属+ELF 全域 itab 扫描+pprof 链被 "
                   "WithDisablePProf 关闭的补强事实）；「func3/func4 空转」成立（Server Db/Cache "
                   "恒 nil，P10 材料如实落档）；20 全量程序化核验；双轨状态 F06+R01 落表",
                   "①CALL 口径两口径落档：wiring 组全 CALL 边类 122（含 15 条接口分发/defer "
                   "间接 CALL）/rel32 直呼 107，config 组全 CALL 边类 36（全 rel32 直呼）——"
                   "主会话简报「wiring 126」勘误沿 B12/B13 先例；②setWebRouter 恰 1 路由全量"
                   "实证→P08 routes.csv 正式登记素材；③tpg_common_service.json=ext 外部配置"
                   "判定（P01-001 谱系素材，configs.Init 仅经 configfile/configtype flag "
                   "装载）；④config_dictionary 素材：redis addr validation_rule=required；"
                   "⑤pprof 关闭链附记：gin New Option WithDisablePProf.func2 funcval "
                   "0x19bf310→0xea58a0（functions_ghidra.size 口径注记沿 P3 整改）；⑥无操作"
                   "关闭钩子 func3/func4（Db/Cache 恒 nil）P10 候选；⑦ISSUE-P06-054 新建 OPEN："
                   "4 个 sync/atomic.Pointer[net/http.response] 泛型实例 GO_STDLIB 归类勘误"
                   "建议全文照录（stdlib type.go 源文件/纯转发体/零调用点死实例/20+ 同胞在册"
                   "先例），分母 704→700 决策留用户，本批零改册（function_master/"
                   "function_classification 册面数字不动）"])
    assert_cols(new_bt, 16, "batch_tasks(new)")

    # ---- project_tasks P06-B14 ----
    new_pt.append([TASK, "P06",
                   "P06-B14 P0 小模块收尾批（五模块 20 函数两组并行：configs 4+docs 1+"
                   "httplib_filter 1+router 4+main 10）",
                   "P06-B13-R1 后按 checkpoint 计划启动：P0 小模块五模块 20 函数一批完成；"
                   "20/20 反编译成功；外审 PASS-WITH-NOTES（P1-1 反相修正+恰 1 路由独立重放+"
                   "空转成立）",
                   "P06-B13-R1", "", "COMPLETED", "AI", BATCH,
                   "ghidra_proj/export_p06_b14_a.log;ghidra_proj/export_p06_b14_b.log;analysis/disassembly/db v1.2(ART-P04-009 call_edges 钉扎);B1..B13 批次报告",
                   f"{SCRIPT_REL};automation/validators/p06_registry_validation.json;analysis/function_reports/FUNC-0x7ccfa0..FUNC-0xeaa440;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "20/20 反编译成功；143 条直呼 rel32 两层自证==DB 边（wiring 107/config 36；"
                   "L1 字节重算+L2 与冻结 DB CALL_DIRECT/DIRECT 逐调用点双向集合相等，--verify "
                   "可复跑）；P1-1 checkConfigValidation 反相修正闭环；恰 1 路由独立重放成立；"
                   "空转声明成立（P10 材料落档）；ISSUE-P06-054 新建 OPEN（分母决策留用户）；"
                   "20 全量程序化核验；双轨状态 F06+R01 落表",
                   T, T,
                   "①CALL 两口径落档（wiring 122 全边类/107 rel32 直呼+config 36；主会话「126」"
                   "勘误沿先例）；②恰 1 路由全量实证→P08 routes.csv；③tpg_common_service.json="
                   "ext 配置判定（P01-001 谱系素材）；④config_dictionary redis addr "
                   "validation_rule=required；⑤pprof 关闭链附记；⑥无操作关闭钩子 P10 候选；"
                   "⑦ISSUE-P06-054 待决策零改册；⑧EV-P06-372..391（20 函数逐函数一条，登记前"
                   "空闲号断言）；function_progress 20 行 F06+R01；ART-P02-002 v18 重登记；"
                   "五模块 module_tasks analyzed 4/1/1/4/10 IN_PROGRESS 待复审；关联字段回填 "
                   "40 文件（20×metadata.json/evidence.json：session_id/artifact_ids/"
                   "registered_evidence_ids/created_at）"])
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- issue_tracker ISSUE-P06-054 (OPEN; zero registry change this batch) ----
    _art054 = ";".join(art_id(next(i for i, f in enumerate(FUNCS) if f[0] == fid), 2)
                       for fid in ISSUE_054_FUNCS)
    new_it.append(["ISSUE-P06-054", "CLASSIFICATION_ERRATUM",
                   "4 个 sync/atomic.(*Pointer[net/http.response]) 泛型实例归类勘误建议："
                   "PROJECT_BUSINESS→GO_STDLIB（分母 704→700 决策留用户，本批零改册）",
                   "分类勘误建议登记（证据全文照录；function_master.csv/function_classification.csv "
                   "册面数字本批不动）。对象：FUNC-0x7ccfa0/0x7cd000/0x7cd060/0x7cd0c0 = "
                   "sync/atomic.(*Pointer[net/http.response]) 的 CompareAndSwap/Swap/Store/Load "
                   "四个泛型实例（go1.21.5；宿主字段 net/http.conn.curReq；当前册面归属 "
                   "PROJECT_BUSINESS/MOD-039）。GO_STDLIB 证据链：①DWARF source=type.go:54/57/"
                   "60/63（标准库源文件）；②函数体为纯转发：CAS→sync/atomic.CompareAndSwapPointer"
                   "(0x46c540)、Swap→SwapPointer(0x46c500)、Store→StorePointer(0x46c4c0)、"
                   "Load=MOV RAX,[RAX] 叶函数——零业务逻辑；③零调用点：FUNC-0x7ccfa0/0x7cd000 "
                   "全二进制零调用点（objdump -d 全量无目标命中+冻结 DB 调用图无入边——链接器保留"
                   "的死实例），FUNC-0x7cd060/0x7cd0c0 本独立副本零调用点（stdlib conn.serve 实际"
                   "调用的是其他同型实例）；④先例：20+ 个同类 sync/atomic.Pointer[T] 泛型实例已按 "
                   "GO_STDLIB 在册，本四例归属与之不一致。改册建议（若采纳）：归属 "
                   "PROJECT_BUSINESS→GO_STDLIB；业务分母 704→700；P06 覆盖 -4；MOD-039 "
                   "function_count 10→6（master/tasks 行数与 notes 同步）",
                   ";".join(ISSUE_054_FUNCS), "MOD-039", "P2_HIGH", "MEDIUM", "OPEN",
                   SESSION, "",
                   "分母变更决策留用户：若采纳→按改册建议更新 function_classification/"
                   "function_master 归属与分母（704→700、P06 -4、MOD-039 10→6）并升版登记；"
                   "若不采纳→记录决策维持 PROJECT_BUSINESS 现状并关闭本 issue。两条路径均不"
                   "阻塞 P06 收官、P07 重建与 P08 映射推进",
                   "", _art054, T, T, ""])
    assert_cols(new_it, 17, "issue_tracker(new)")

    # ---- session_history S-20261130-002 ----
    new_sh.append([SESSION, "2026-11-30",
                   "P06-B14 P0 小模块收尾批（五模块 20 函数两组并行：wiring 组 14="
                   "router 4+main 10，config 组 6=configs 4+docs 1+httplib_filter 1；"
                   "P0 分析覆盖闭环）",
                   "P06", BATCH, FIDS,
                   "P06-B13-R1 后启动 P0 小模块收尾批：五模块 20 函数两组并行（wiring "
                   "a 组 14/config b 组 6）。20/20 反编译成功；143 条直呼 rel32 两层自证==DB 边"
                   "（L1 逐条字节重算+L2 与冻结 DB CALL_DIRECT/DIRECT 逐调用点双向集合相等；"
                   "wiring 107/config 36；全 CALL 边类组界 wiring 122/config 36 断言，--verify "
                   "可复跑）；外审 PASS-WITH-NOTES 全项处置：P1-1 checkConfigValidation 反相"
                   "修正闭环（全文件 ELF 扫描 validate:\" 恰 1 处=RedisConfig.Addr required "
                   "运行时类型元数据、validator v10.20.0 嵌套下潜生效，原 DWARF 负证据推「恒 nil」"
                   "已撤）、P2-1 d1d860 1032 文本残留已改（抽验）、P2-2 CALL 两口径落档（wiring "
                   "「126」无出处→122/107，config 36——主会话简报数字勘误沿 B12/B13 先例）、"
                   "P2-3 wiring claims-schema 无 confidence→登记归一化沿 R1 后通用规则（无默认 A）、"
                   "P3 三项（pprof 关闭链附记/functions_ghidra.size 口径注记/MOD-039 notes 措辞）；"
                   "「全服务恰 1 条路由」独立重放成立（setWebRouter 153/153 指令归属+ELF 全域 "
                   "itab 扫描+pprof 链被 WithDisablePProf 关闭的补强事实）→P08 routes.csv 素材；"
                   "「func3/func4 空转」成立（*router.Server 唯一构造点仅写 Mux、Db/Cache 恒 nil，"
                   "静态全覆盖推断 PARTIAL_VERIFIED 如实落档，P10 材料）；ISSUE-P06-054 新建 OPEN"
                   "（4 个 sync/atomic.Pointer[net/http.response] 泛型实例 GO_STDLIB 归类勘误建议"
                   "全文照录：stdlib type.go 源文件/纯转发体/零调用点死实例/20+ 同胞在册先例；分母 "
                   "704→700 决策留用户，本批零改册）；EV 双 schema（claims 14 无 confidence→未提供+"
                   "entries 6 real A）归一化机械提取：E5 13/E3 2/E2 3/E1 2；P08 素材："
                   "tpg_common_service.json=ext 配置判定（P01-001 谱系）+config_dictionary redis "
                   "addr validation_rule=required；P10 候选新增：无操作关闭钩子 func3/func4。"
                   "落登记：ART-P06-1895..1994+1995 脚本；EV-P06-372..391；function_progress 20 行 "
                   "F06+R01；module_tasks 五模块 4/1/1/4/10 IN_PROGRESS 待复审；ART-P02-002 v18；"
                   "036 v44 快照；关联字段回填 40 文件。演练：--self-test+--test-refusal 双场景+"
                   "--test-rollback 两轮+一次性守卫重跑拒绝",
                   f"{SCRIPT_REL};ghidra_proj/export_p06_b14_a.log;ghidra_proj/export_p06_b14_b.log;analysis/function_reports/FUNC-0x7ccfa0..FUNC-0xeaa440;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "20", "0",
                   "新增 ISSUE-P06-054（CLASSIFICATION_ERRATUM：4 个 sync/atomic.Pointer"
                   "[net/http.response] 泛型实例 GO_STDLIB 归类勘误建议，OPEN，P2_HIGH/MEDIUM，"
                   "分母决策留用户）；既有 ISSUE-P06-050/051/052 保持 OPEN",
                   f"{ROOT}/tracking/session/session_checkpoint.json",
                   "P06-B14 待外部复审（通过后 P0 八模块分析全部闭环：MOD-001/002/005/010/011/"
                   "013/033/039；MOD-011/013/033 等模块收官宣告与 ISSUE-P06-054 分类改册（分母 "
                   "704→700）均待用户决策；随后 P1_HIGH 模块按优先级分批：MOD-006 intid(88)/"
                   "MOD-038 sse(40)/MOD-022 openai_model(37) 等；P10 候选清单随 notes 维护）",
                   "复现命令：python3 automation/scripts/p06_b14_register.py --self-test、"
                   "--verify 与 --test-no-post-envelope-exit（应 PASS）；--test-refusal 与 "
                   "--test-rollback（主检出，依赖 git 历史 " + BASE_COMMIT[:7] + "，应 PASS）；"
                   "git archive HEAD 干净副本运行验证器应 PASS；Ghidra 导出命令与日志见 "
                   "ghidra_proj/export_p06_b14_{a,b}.log；本提交以 GIT_*_DATE 定点使记录"
                   "时间==提交时间；CALL 权威口径：wiring 全 CALL 边类 122/rel32 直呼 107+"
                   "config 36（主会话简报「126」勘误）；SHA 见 git log"])
    assert_cols(new_sh, 14, "session_history(new)")

    # ---- checkpoint / manifest ----
    new_c["status"] = "P06_IN_PROGRESS"
    new_c["current_phase"] = "P06_IN_PROGRESS"
    new_c["last_session_id"] = SESSION
    new_c["last_completed_task_id"] = TASK
    new_c["current_batch_id"] = BATCH
    new_c["current_module_id"] = "MOD-001;MOD-002;MOD-005;MOD-010;MOD-039"
    new_c["pending_task_ids"] = []
    new_c["open_issue_ids"] = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052",
                               "ISSUE-P06-054"]
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = ("P06-B14 待外部复审（通过后 P0 八模块分析全部闭环："
                                  "MOD-001/002/005/010/011/013/033/039；MOD-011/013/033 等"
                                  "模块收官宣告与 ISSUE-P06-054 分类改册（分母 704→700）均待"
                                  "用户决策；随后 P1_HIGH 模块按优先级分批：MOD-006 intid(88)/"
                                  "MOD-038 sse(40)/MOD-022 openai_model(37) 等；P10 候选清单"
                                  "随 notes 维护）")
    new_c["notes"] = (_ck0.get("notes", "") +
     f" P06-B14（{SESSION}，2026-11-30）：P0 小模块收尾批五模块 20 函数完成（两组并行：wiring 组 14="
     f"MOD-010 router 4+MOD-039 main 10，config 组 6=MOD-001 configs 4+MOD-002 docs 1+MOD-005 "
     f"httplib_filter 1）——20/20 反编译成功；143 条直呼 rel32 两层自证==DB 边（L1 字节重算+L2 逐调用点"
     f"双向集合相等；wiring 107/config 36；全 CALL 边类组界 wiring 122/config 36 断言）；外审 "
     f"PASS-WITH-NOTES 全项处置：P1-1 checkConfigValidation 反相修正闭环（恰 1 规则=RedisConfig.Addr "
     f"required 运行时元数据、validator v10.20.0 嵌套下潜生效——已改并抽验）、P2-1 d1d860 1032 文本残留"
     f"已改（抽验）、P2-2 CALL 两口径落档（wiring「126」无出处→122 全边类/107 rel32 直呼+config 36，"
     f"主会话简报数字勘误沿先例）、P2-3 wiring claims-schema 无 confidence→登记归一化沿 R1 后通用规则"
     f"（无默认 A）、P3 三项（pprof 关闭链附记/functions_ghidra.size 口径注记/MOD-039 notes 措辞）；"
     f"「全服务恰 1 条路由」独立重放成立（setWebRouter 153/153 指令归属+ELF 全域 itab 扫描+pprof 链被 "
     f"WithDisablePProf 关闭的补强事实）→P08 routes.csv 素材；「func3/func4 空转」成立（*router.Server "
     f"唯一构造点仅写 Mux、Db/Cache 恒 nil，静态全覆盖推断 PARTIAL_VERIFIED 如实落档，P10 材料）；"
     f"ISSUE-P06-054 新建 OPEN（4 个 sync/atomic.Pointer[net/http.response] 泛型实例 GO_STDLIB 归类"
     f"勘误建议全文照录：stdlib type.go 源文件/纯转发体/零调用点死实例/20+ 同胞在册先例；分母 704→700 "
     f"决策留用户，本批零改册）；既有 ISSUE-P06-050/051/052 保持 OPEN；P08 素材：tpg_common_service."
     f"json=ext 配置判定（P01-001 谱系）+config_dictionary redis addr validation_rule=required；"
     f"P10 候选新增：无操作关闭钩子 func3/func4；EV 双 schema（claims 14 无 confidence→未提供+entries 6 "
     f"real A）归一化机械提取：E5 13/E3 2/E2 3/E1 2；ART-P06-1895..1995/EV-P06-372..391；关联字段回填 "
     f"40 文件；五模块 4/1/1/4/10 IN_PROGRESS 待复审；ART-P02-002 v18。036 v44 快照同步。P06-B14 待"
     f"外部复审。")

    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B14 ({SESSION}, 2026-11-30): P0 small-modules closing batch - five modules, 20 "
     f"functions in two export groups (wiring a: MOD-010 router 4 + MOD-039 main 10 including "
     f"4 sync/atomic.Pointer[net/http.response] generic instances; config b: MOD-001 configs 4 "
     f"+ MOD-002 docs 1 + MOD-005 httplib_filter 1). 20/20 decompiled OK. External review "
     f"PASS-WITH-NOTES fully dispositioned: P1-1 checkConfigValidation polarity correction "
     f"closed (the exactly-one validate:\" hit in the whole ELF is configs.RedisConfig.Addr's "
     f"required rule as runtime type metadata; validator v10.20.0 nested descent applies - "
     f"fixed and spot-checked); P2-1 d1d860 1032-byte text residual fixed (spot-checked); "
     f"P2-2 CALL caliber: the circulated wiring \"126\" is unsourced - two calibers recorded "
     f"(122 all-CALL-edge-class / 107 rel32 direct; config 36), briefing-number erratum per "
     f"the B12/B13 precedent; P2-3 wiring claims-schema carries no confidence field -> "
     f"registry normalization per the post-R1 general rule (no default A); P3 items (pprof "
     f"closed-chain note, functions_ghidra.size caliber note, MOD-039 notes wording). The "
     f"exactly-one-route finding stands under independent replay (setWebRouter 153/153 "
     f"instruction ownership, ELF-wide itab scan, pprof registration chain closed off by "
     f"WithDisablePProf) -> P08 routes.csv material; the func3/func4 runtime no-op finding "
     f"stands (*router.Server Db/Cache permanently nil, static full-coverage inference "
     f"delivered PARTIAL_VERIFIED, P10 material). All 143 direct rel32 calls two-layer "
     f"verified: L1 byte-recompute == displayed target and L2 per-callsite bidirectional "
     f"exact-set equality against the frozen DB CALL_DIRECT/DIRECT rows (call_edges "
     f"ART-P04-009, sha-pinned before read); group totals asserted rel32 wiring 107/config 36 "
     f"and all-CALL-edge-class wiring 122/config 36. ISSUE-P06-054 new OPEN "
     f"(CLASSIFICATION_ERRATUM): the four sync/atomic.(*Pointer[net/http.response]) wrappers "
     f"carry GO_STDLIB evidence (stdlib type.go source / pure forwarding bodies / zero "
     f"callsites dead instances / 20+ same-family siblings already GO_STDLIB); the proposed "
     f"denominator change 704->700 (P06 -4, MOD-039 10->6) is LEFT TO THE USER and this batch "
     f"changes NO classification registry row. P08 material: tpg_common_service.json = ext "
     f"config determination (ISSUE-P01-001 lineage), config_dictionary redis addr "
     f"validation_rule=required. P10 candidates add the two no-op shutdown hooks "
     f"(func3/func4). EV dual schema (claims 14 no-confidence->未提供 + entries 6 real A) "
     f"normalized mechanically: E5 13 / E3 2 / E2 3 / E1 2. ART-P06-1895..1995; EV-P06-372..391; "
     f"40 report files session/artifact-id backfilled; five module_tasks rows reach full "
     f"analyzed coverage 4/1/1/4/10 IN_PROGRESS pending review. ART-P02-002 v18. 036 snapshot "
     f"v44. P06-B14 awaits external review.")

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: backfill report files + registry + gate ----
        for rel, blob in blobs.items():
            p06_txn.atomic_write(f"{ROOT}/{rel}", blob)
        new_ar = [row[:] for row in ar0]
        append_art_rows(new_ar, T)  # sizes/sha computed post-write
        assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: commit remaining tracking files ----
        p06_txn.atomic_write(f"{ROOT}/{EVREG}", p06_txn.rows_to_bytes(new_ev))
        assert_cols(read_csv(f"{ROOT}/{EVREG}"), 13, "evidence_registry(final)")
        fp_path = f"{ROOT}/{FP}"
        p06_txn.atomic_write(fp_path, p06_txn.rows_to_bytes(new_fp))
        assert_cols(read_csv(fp_path), 15, "function_progress(final)")
        p06_txn.atomic_write(f"{ROOT}/{MT}", p06_txn.rows_to_bytes(new_mt))
        assert_cols(read_csv(f"{ROOT}/{MT}"), 14, "module_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{BT}", p06_txn.rows_to_bytes(new_bt))
        assert_cols(read_csv(f"{ROOT}/{BT}"), 16, "batch_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{PT}", p06_txn.rows_to_bytes(new_pt))
        assert_cols(read_csv(f"{ROOT}/{PT}"), 15, "project_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/{IT}", p06_txn.rows_to_bytes(new_it))
        assert_cols(read_csv(f"{ROOT}/{IT}"), 17, "issue_tracker(final)")
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{CK}",
                             json.dumps(new_c, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/{MF}",
                             json.dumps(new_m, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")

        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r = new_ar[byid2["ART-P06-036"]]
        assert r[10] == "43", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "44"
        r[11] = T
        r[12] = SESSION
        r[13] = ("VAL-P06-002 验证记录（v44：P06-B14 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        fp_row = new_ar[byid2["ART-P02-002"]]
        assert fp_row[10] == "17", fp_row[10]
        fp_row[8] = str(os.path.getsize(fp_path))
        fp_row[9] = sha256(fp_path)
        fp_row[10] = "18"
        fp_row[11] = T
        fp_row[12] = SESSION
        fp_row[13] = fp_row[13] + ("；v18（P06-B14/S-20261130-002）：20 行 P0 小模块收尾批（configs 4+"
                                   "docs 1+httplib_filter 1+router 4+main 10，两组并行）升至 "
                                   "F06_SEMANTIC_ANALYZED/R01_SOURCE_IDENTIFIED，五模块 "
                                   "4/1/1/4/10 全覆盖，sha/size 随写入重算")
        fp_row[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate_rc = 1  # test-only injection (R15 discipline: identical production code
        if not inject_gate:  # path; failure injected after all real-shaped writes)
            gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                                  capture_output=True, text=True)
            gate_rc = gate.returncode
            if gate_rc != 0:
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b14gate-"), "gate.json")
                subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                                "--json-out", _dbg], capture_output=True, text=True)
                _det = ""
                try:
                    _j = json.load(open(_dbg, encoding="utf-8"))
                    _det = "\ndrift detail: " + json.dumps(_j.get("drift"))[:1600]
                except Exception:
                    pass
                sys.exit(f"FATAL: final gate failed (rc={gate_rc}); rolling back all files\n"
                         f"gate stdout: {gate.stdout[-400:]}{_det}\ngate stderr: {gate.stderr[-400:]}")
        if inject_gate:
            sys.exit("FATAL: final gate failure injected by --inject-final-gate (test mode); "
                     "rolling back all files")
    except BaseException:
        p06_txn.rollback(states)
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY (no validator invocation allowed
    # here — structurally asserted by --test-no-post-envelope-exit)
    print(f"OK P06-B14 records written with anchor {T}")
    print(f"  100 report artifacts ART-P06-{ART_BASE}..{ART_BASE + 99} + "
          f"{art_id(len(FUNCS), 0)} carrier; EV-P06-{EV_BASE}..{EV_BASE + 19}; "
          f"registry rows_total={final_rows}")
    print(f"  function_progress 20 rows F06+R01; module_tasks five modules 4/1/1/4/10 "
          f"IN_PROGRESS; batch_tasks/project_tasks {TASK}; session_history {SESSION}; "
          f"issue_tracker ISSUE-P06-054 OPEN (050/051/052 kept); "
          f"VAL-P06-002 executed_at={T}; 036 snapshot v44 (gate-validated, 0 drift); "
          f"40 report files backfilled (20x metadata.json/evidence.json)")


if __name__ == "__main__":
    main()
