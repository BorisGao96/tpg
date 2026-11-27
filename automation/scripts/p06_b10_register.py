#!/usr/bin/env python3
"""P06-B10 registration: MOD-011 ParamValidate prefix family — 71 functions
(35 wrapper/func1 pairs + the Moderations nested delay-log closure 0xe7c4a0).

Batch scope (AGENTS §8 adaptive batch; P06-CAL review passed): the ParamValidate
prefix family of middle_param_validate.go, analyzed in three parallel groups —
A 12 pairs (24 fns, export_p06_b10_a.log), B 13 pairs + 1 nested closure
(27 fns, export_p06_b10_b.log), C 10 pairs (20 fns, export_p06_b10_c.log).
71/71 decompiled OK (E5); all 450 direct rel32 calls recompute byte-exactly to
their displayed targets (resident verification below, --verify re-runnable);
32 standard func1s share the 109-instruction skeleton of the B2 baseline
FUNC-0xe5f120; 35 wrappers are one 26-instruction closure-factory skeleton.
Three special cases pinned per-coordinate: ForEvaluate.func1 (104 instr,
200+failed envelope, OpenaiForEvaluateResponse 5-field runtime decode),
ForFiles.func1 (single RET passthrough — the Files path does no param
validation), Moderations.func1 (129 instr, open-coded defer variant,
byte-identical to B7 FUNC-0xe53480) + Moderations.func1.1 (43 instr, whose E1
decode closes the B7 FUNC-0xe53760 open item: prom global name = Wrapper,
symtab prometheus.Wrapper @0x22623b0, cf. EV-P06-047). Group C decoded 10
param-type schemas (E1; external review P1-1 type-column fix on 22 rows per
rtype kind/ExtraStar, independently spot-checked: value-type/real-pointer
fields correct, zero error-pattern residue, pinning 18/18 in sync). Decoder
anchor self-proof: nameOff base 0xeab000 reproduced via the B9 anchors
0x1073fa0/0x10740c0 (review confirmed valid).

DELTA vs the B9 template (discipline otherwise unchanged): the 355 report
files were delivered by the analysis sessions (analysis.md/disassembly.asm/
pseudocode_ghidra.c are read-only inputs here — never rewritten). The script
mechanically BACKFILLS metadata.json/evidence.json only (session_id,
artifact_ids, registered_evidence_ids, created_at=anchor); EV claims are
extracted mechanically from each evidence.json (the E5 entry; the Moderations
closure row additionally appends its E1 claim — no re-analysis). Pre-write
refusal guards the backfill targets: any metadata.json already carrying
session_id -> refuse; any of the 355 expected files missing -> refuse.

Resident verification (re-runnable via --verify): for all 71 functions,
metadata entry/end/body/ninstr re-derived from the asm (last-instruction
exclusive end), slot caliber declared (function_master.function_size),
asm/pseudocode/analysis pins == disk, and all 450 E8 rel32 call targets
recomputed from the raw bytes == displayed targets.

Discipline (P06-B2-R1/R2/R3 + B3..B9 lineage, unchanged): ONE-SHOT guard over
five record classes + preconditions (checkpoint at P06-CAL, open/pending
empty, 036 v37, 002 v12); one transactional envelope (final gate INSIDE the
envelope; BaseException rollback restores pre-run bytes of every touched
file); --test-refusal (two scenarios); --test-rollback (isolated tree =
git archive 72a36fe + version-pinned overlay 035/046/THIS script + the 71
pristine report dirs + injected run -> byte-level rollback -> clean retry ->
changeset equality vs the production tree -> one-shot rerun refusal);
--self-test (production assert_cols negative+positive); --test-no-post-
envelope-exit; all record timestamps == the pinned commit anchor (argv[1]).

Usage: p06_b10_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-no-post-envelope-exit |
            --test-refusal | --test-rollback | --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, re, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261127-004"
BATCH = "P06-B10"
TASK = "P06-B10"
MODULE = "MOD-011"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
# (fid, short name, entry, end exclusive, ninstr, dwarf_source, group A/B/C)
FUNCS = [
    ("FUNC-0xe5f360", "ParamValidateForEvaluate", "0xe5f360", "0xe5f3c2", 26, "middle_param_validate.go:75", "A"),
    ("FUNC-0xe5f3e0", "ParamValidateForEvaluate.func1", "0xe5f3e0", "0xe5f5e5", 104, "middle_param_validate.go:76", "A"),
    ("FUNC-0xe62600", "ParamValidateForOpenaiImagesGenerations", "0xe62600", "0xe62662", 26, "middle_param_validate.go:347", "A"),
    ("FUNC-0xe62680", "ParamValidateForOpenaiImagesGenerations.func1", "0xe62680", "0xe628a5", 109, "middle_param_validate.go:348", "A"),
    ("FUNC-0xe65ea0", "ParamValidateForImages", "0xe65ea0", "0xe65f02", 26, "middle_param_validate.go:876", "A"),
    ("FUNC-0xe65f20", "ParamValidateForImages.func1", "0xe65f20", "0xe66145", 109, "middle_param_validate.go:877", "A"),
    ("FUNC-0xe66160", "ParamValidateForFiles", "0xe66160", "0xe661c2", 26, "middle_param_validate.go:893", "A"),
    ("FUNC-0xe661e0", "ParamValidateForFiles.func1", "0xe661e0", "0xe661e1", 1, "middle_param_validate.go:907（DWARF；pclntab function_master 行 894 与之不一致 13 行，两源并存）", "A"),
    ("FUNC-0xe67320", "ParamValidateForImagesStyleTransfer", "0xe67320", "0xe67382", 26, "middle_param_validate.go:1043", "A"),
    ("FUNC-0xe673a0", "ParamValidateForImagesStyleTransfer.func1", "0xe673a0", "0xe675c5", 109, "middle_param_validate.go:1044", "A"),
    ("FUNC-0xe68680", "ParamValidateForImagesDoodle", "0xe68680", "0xe686e2", 26, "middle_param_validate.go:1167", "A"),
    ("FUNC-0xe68700", "ParamValidateForImagesDoodle.func1", "0xe68700", "0xe68925", 109, "middle_param_validate.go:1168", "A"),
    ("FUNC-0xe68940", "ParamValidateForImagesPanoramaGen", "0xe68940", "0xe689a2", 26, "middle_param_validate.go:1184", "A"),
    ("FUNC-0xe689c0", "ParamValidateForImagesPanoramaGen.func1", "0xe689c0", "0xe68be5", 109, "middle_param_validate.go:1185", "A"),
    ("FUNC-0xe68c00", "ParamValidateForImagesBoxTextGen", "0xe68c00", "0xe68c62", 26, "middle_param_validate.go:1201", "A"),
    ("FUNC-0xe68c80", "ParamValidateForImagesBoxTextGen.func1", "0xe68c80", "0xe68ea5", 109, "middle_param_validate.go:1202", "A"),
    ("FUNC-0xe68ec0", "ParamValidateForImagesDocument", "0xe68ec0", "0xe68f22", 26, "middle_param_validate.go:1218", "A"),
    ("FUNC-0xe68f40", "ParamValidateForImagesDocument.func1", "0xe68f40", "0xe69165", 109, "middle_param_validate.go:1219", "A"),
    ("FUNC-0xe69180", "ParamValidateForImagesIDPicture", "0xe69180", "0xe691e2", 26, "middle_param_validate.go:1235", "A"),
    ("FUNC-0xe69200", "ParamValidateForImagesIDPicture.func1", "0xe69200", "0xe69425", 109, "middle_param_validate.go:1236", "A"),
    ("FUNC-0xe69440", "ParamValidateForImagesAdsPicture", "0xe69440", "0xe694a2", 26, "middle_param_validate.go:1252", "A"),
    ("FUNC-0xe694c0", "ParamValidateForImagesAdsPicture.func1", "0xe694c0", "0xe696e5", 109, "middle_param_validate.go:1253", "A"),
    ("FUNC-0xe69700", "ParamValidateForImagesSR", "0xe69700", "0xe69762", 26, "middle_param_validate.go:1269", "A"),
    ("FUNC-0xe69780", "ParamValidateForImagesSR.func1", "0xe69780", "0xe699a5", 109, "middle_param_validate.go:1270", "A"),
    ("FUNC-0xe699c0", "ParamValidateForImagesInPaint", "0xe699c0", "0xe69a22", 26, "middle_param_validate.go:1286", "B"),
    ("FUNC-0xe69a40", "ParamValidateForImagesInPaint.func1", "0xe69a40", "0xe69c65", 109, "middle_param_validate.go:1287", "B"),
    ("FUNC-0xe69c80", "ParamValidateForImagesInfer", "0xe69c80", "0xe69ce2", 26, "middle_param_validate.go:1303", "B"),
    ("FUNC-0xe69d00", "ParamValidateForImagesInfer.func1", "0xe69d00", "0xe69f25", 109, "middle_param_validate.go:1304", "B"),
    ("FUNC-0xe69f40", "ParamValidateForImagesExtractImageFeature", "0xe69f40", "0xe69fa2", 26, "middle_param_validate.go:1320", "B"),
    ("FUNC-0xe69fc0", "ParamValidateForImagesExtractImageFeature.func1", "0xe69fc0", "0xe6a1e5", 109, "middle_param_validate.go:1321", "B"),
    ("FUNC-0xe6a200", "ParamValidateForImagesSamClickMatting", "0xe6a200", "0xe6a262", 26, "middle_param_validate.go:1337", "B"),
    ("FUNC-0xe6a280", "ParamValidateForImagesSamClickMatting.func1", "0xe6a280", "0xe6a4a5", 109, "middle_param_validate.go:1338", "B"),
    ("FUNC-0xe6a4c0", "ParamValidateForImagesSamAutoMask", "0xe6a4c0", "0xe6a522", 26, "middle_param_validate.go:1354", "B"),
    ("FUNC-0xe6a540", "ParamValidateForImagesSamAutoMask.func1", "0xe6a540", "0xe6a765", 109, "middle_param_validate.go:1355", "B"),
    ("FUNC-0xe7a500", "ParamValidateForAudioSpeech", "0xe7a500", "0xe7a562", 26, "middle_param_validate.go:2819", "B"),
    ("FUNC-0xe7a580", "ParamValidateForAudioSpeech.func1", "0xe7a580", "0xe7a7a5", 109, "middle_param_validate.go:2820", "B"),
    ("FUNC-0xe7c140", "ParamValidateForModerations", "0xe7c140", "0xe7c1a2", 26, "middle_param_validate.go:3204", "B"),
    ("FUNC-0xe7c1c0", "ParamValidateForModerations.func1", "0xe7c1c0", "0xe7c494", 129, "middle_param_validate.go:3205", "B"),
    ("FUNC-0xe7c4a0", "ParamValidateForModerations.func1.1", "0xe7c4a0", "0xe7c585", 43, "middle_param_validate.go:3207", "B"),
    ("FUNC-0xe7d1a0", "ParamValidateForImagesChangeBg", "0xe7d1a0", "0xe7d202", 26, "middle_param_validate.go:3311", "B"),
    ("FUNC-0xe7d220", "ParamValidateForImagesChangeBg.func1", "0xe7d220", "0xe7d445", 109, "middle_param_validate.go:3312", "B"),
    ("FUNC-0xe7d460", "ParamValidateForImagesColor", "0xe7d460", "0xe7d4c2", 26, "middle_param_validate.go:3328", "B"),
    ("FUNC-0xe7d4e0", "ParamValidateForImagesColor.func1", "0xe7d4e0", "0xe7d705", 109, "middle_param_validate.go:3329", "B"),
    ("FUNC-0xe7d720", "ParamValidateForImagesOcr", "0xe7d720", "0xe7d782", 26, "middle_param_validate.go:3345", "B"),
    ("FUNC-0xe7d7a0", "ParamValidateForImagesOcr.func1", "0xe7d7a0", "0xe7d9c5", 109, "middle_param_validate.go:3346", "B"),
    ("FUNC-0xe7d9e0", "ParamValidateForImagesAutoRmWatermark", "0xe7d9e0", "0xe7da42", 26, "middle_param_validate.go:3362", "B"),
    ("FUNC-0xe7da60", "ParamValidateForImagesAutoRmWatermark.func1", "0xe7da60", "0xe7dc85", 109, "middle_param_validate.go:3363", "B"),
    ("FUNC-0xe7dca0", "ParamValidateForImagesOcrTable", "0xe7dca0", "0xe7dd02", 26, "middle_param_validate.go:3379", "B"),
    ("FUNC-0xe7dd20", "ParamValidateForImagesOcrTable.func1", "0xe7dd20", "0xe7df45", 109, "middle_param_validate.go:3380", "B"),
    ("FUNC-0xe7df60", "ParamValidateForImagesSimpleDraw", "0xe7df60", "0xe7dfc2", 26, "middle_param_validate.go:3396", "B"),
    ("FUNC-0xe7dfe0", "ParamValidateForImagesSimpleDraw.func1", "0xe7dfe0", "0xe7e205", 109, "middle_param_validate.go:3397", "B"),
    ("FUNC-0xe7e220", "ParamValidateForCreateAssistant", "0xe7e220", "0xe7e282", 26, "middle_param_validate.go:3413", "C"),
    ("FUNC-0xe7e2a0", "ParamValidateForCreateAssistant.func1", "0xe7e2a0", "0xe7e4c5", 109, "middle_param_validate.go:3414", "C"),
    ("FUNC-0xe7fb60", "ParamValidateForListAssistants", "0xe7fb60", "0xe7fbc2", 26, "middle_param_validate.go:3529", "C"),
    ("FUNC-0xe7fbe0", "ParamValidateForListAssistants.func1", "0xe7fbe0", "0xe7fe05", 109, "middle_param_validate.go:3530", "C"),
    ("FUNC-0xe806a0", "ParamValidateForModifyAssistant", "0xe806a0", "0xe80702", 26, "middle_param_validate.go:3586", "C"),
    ("FUNC-0xe80720", "ParamValidateForModifyAssistant.func1", "0xe80720", "0xe80945", 109, "middle_param_validate.go:3587", "C"),
    ("FUNC-0xe81b20", "ParamValidateForCreateThread", "0xe81b20", "0xe81b82", 26, "middle_param_validate.go:3697", "C"),
    ("FUNC-0xe81ba0", "ParamValidateForCreateThread.func1", "0xe81ba0", "0xe81dc5", 109, "middle_param_validate.go:3698", "C"),
    ("FUNC-0xe82560", "ParamValidateForCreateMessage", "0xe82560", "0xe825c2", 26, "middle_param_validate.go:3754", "C"),
    ("FUNC-0xe825e0", "ParamValidateForCreateMessage.func1", "0xe825e0", "0xe82805", 109, "middle_param_validate.go:3755", "C"),
    ("FUNC-0xe82f20", "ParamValidateForListMessages", "0xe82f20", "0xe82f82", 26, "middle_param_validate.go:3803", "C"),
    ("FUNC-0xe82fa0", "ParamValidateForListMessages.func1", "0xe82fa0", "0xe831c5", 109, "middle_param_validate.go:3804", "C"),
    ("FUNC-0xe83ac0", "ParamValidateForCreateRun", "0xe83ac0", "0xe83b22", 26, "middle_param_validate.go:3860", "C"),
    ("FUNC-0xe83b40", "ParamValidateForCreateRun.func1", "0xe83b40", "0xe83d65", 109, "middle_param_validate.go:3861", "C"),
    ("FUNC-0xe84ec0", "ParamValidateForCreateThreadAndRun", "0xe84ec0", "0xe84f22", 26, "middle_param_validate.go:3950", "C"),
    ("FUNC-0xe84f40", "ParamValidateForCreateThreadAndRun.func1", "0xe84f40", "0xe85165", 109, "middle_param_validate.go:3951", "C"),
    ("FUNC-0xe86080", "ParamValidateForListRuns", "0xe86080", "0xe860e2", 26, "middle_param_validate.go:4044", "C"),
    ("FUNC-0xe86100", "ParamValidateForListRuns.func1", "0xe86100", "0xe86325", 109, "middle_param_validate.go:4045", "C"),
    ("FUNC-0xe86bc0", "ParamValidateForProxyModelPermission", "0xe86bc0", "0xe86c22", 26, "middle_param_validate.go:4101", "C"),
    ("FUNC-0xe86c40", "ParamValidateForProxyModelPermission.func1", "0xe86c40", "0xe86e65", 109, "middle_param_validate.go:4102", "C"),
]
assert len(FUNCS) == 71
_entries = [int(f[2], 16) for f in FUNCS]
assert _entries == sorted(_entries) and len(set(_entries)) == 71, "FUNCS must be entry-VA ascending"
assert sum(1 for f in FUNCS if f[4] == 26) == 35  # wrappers
NESTED = "FUNC-0xe7c4a0"  # Moderations.func1.1 (43 instr)
assert {f[0] for f in FUNCS if f[4] not in (26, 109)} == {
    "FUNC-0xe5f3e0",  # ForEvaluate.func1 (104)
    "FUNC-0xe661e0",  # ForFiles.func1 (1, single RET)
    "FUNC-0xe7c1c0",  # Moderations.func1 (129)
    NESTED,
}
_grp = {}
for f in FUNCS:
    _grp.setdefault(f[6], []).append(f)
assert {k: len(v) for k, v in sorted(_grp.items())} == {"A": 24, "B": 27, "C": 20}
# pair closure: every wrapper's func1 is in the batch
_names = {f[1] for f in FUNCS}
for f in FUNCS:
    if f[4] == 26:
        assert f[1] + ".func1" in _names, (f[0], "func1 pair missing")
ART_BASE = 455  # 355 report rows -> ART-P06-455..809; script row -> ART-P06-810
EV_BASE = 85    # 71 functions -> EV-P06-085..155
SCRIPT_REL = "automation/scripts/p06_b10_register.py"
REPORT_FILES = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
                for n in ("analysis.md", "disassembly.asm", "pseudocode_ghidra.c",
                          "metadata.json", "evidence.json")]
assert len(REPORT_FILES) == 355
BACKFILLED = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
              for n in ("metadata.json", "evidence.json")]
TOUCHED = [REG, SNAP,
           "tracking/csv/evidence_registry.csv",
           "tracking/csv/function_progress.csv",
           "tracking/csv/module_tasks.csv",
           "tracking/csv/batch_tasks.csv",
           "tracking/csv/project_tasks.csv",
           "tracking/csv/session_history.csv",
           "tracking/csv/validation_results.csv",
           "tracking/session/session_checkpoint.json",
           "config/project_manifest.json"] + BACKFILLED
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "72a36fe022b96c411086db03cb86cb5de1212ca4"  # pre-B10 tree (P06-CAL)
LOGS = {g: f"ghidra_proj/export_p06_b10_{g.lower()}.log" for g in "ABC"}
REL32_TOTAL = 450

ART_TYPES = [("disassembly.asm", "DISASSEMBLY", "ASM", "Ghidra 12.2 listing 导出（E2）"),
             ("pseudocode_ghidra.c", "PSEUDOCODE", "C", "Ghidra 12.2 反编译输出（E2，非源码真相）"),
             ("analysis.md", "FUNCTION_ANALYSIS", "MD", "P06-B10 语义分析报告"),
             ("metadata.json", "FUNCTION_REPORT_METADATA", "JSON", "函数报告元数据（边界/来源/输入钉扎/文件哈希）"),
             ("evidence.json", "FUNCTION_EVIDENCE", "JSON", "函数级证据登记")]


def art_id(fi, i):
    return f"ART-P06-{ART_BASE + fi * 5 + i}"


def ev_id(fi):
    return f"EV-P06-{EV_BASE + fi:03d}"


def cls_of(fid, ninstr):
    if ninstr == 26:
        return "wrapper"
    if fid == NESTED:
        return "nested"
    if ninstr == 104:
        return "evaluate"
    if ninstr == 1:
        return "files"
    if ninstr == 129:
        return "moderations"
    return "std"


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
CALL_RE = re.compile(r"^([0-9a-f]{8})  e8([0-9a-f]{8})\s+call 0x([0-9a-f]+)$")


def verify_func(fid, entry, end, ninstr, src, grp, slot, reg_byid):
    d = f"analysis/function_reports/{fid}"
    md = json.load(open(f"{ROOT}/{d}/metadata.json", encoding="utf-8"))
    if md["entry_va"] != entry or md["end_va_exclusive"] != end \
            or md["instruction_count"] != ninstr or md["dwarf_source"] != src:
        sys.exit(f"FATAL: {d}/metadata.json boundary/source precondition failed")
    if md["batch_id"] != BATCH or md["module_id"] != MODULE:
        sys.exit(f"FATAL: {d}/metadata.json batch/module mismatch")
    if md["body_size_bytes"] != int(end, 16) - int(entry, 16):
        sys.exit(f"FATAL: {d}: body != end-entry")
    if f"function_size={slot}" not in md.get("size_caliber_note", ""):
        sys.exit(f"FATAL: {d}/metadata.json size_caliber_note missing slot caliber {slot}")
    if md["inputs"]["export_log"] != LOGS[grp]:
        sys.exit(f"FATAL: {d}/metadata.json export_log != group {grp} log")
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
    for m in ms:
        c = CALL_RE.match((m.group(1) + "  " + m.group(2) + "  " + m.group(3)).lower())
        if not c:
            continue
        nrel += 1
        rel = int.from_bytes(bytes.fromhex(c.group(2)), "little", signed=True)
        if int(c.group(1), 16) + 5 + rel != int(c.group(3), 16):
            sys.exit(f"FATAL: {d}: rel32 target recompute mismatch @ {c.group(1)}")
    for n in ("disassembly.asm", "pseudocode_ghidra.c", "analysis.md"):
        fp_ = f"{ROOT}/{d}/{n}"
        if md["files"][n] != {"size": os.path.getsize(fp_), "sha256": sha256(fp_)}:
            sys.exit(f"FATAL: {d}/metadata.json files[{n}] pin does not match disk")
    if md["artifact_ids"]:
        for n, aid in md["artifact_ids"].items():
            r = reg_byid.get(aid)
            if r is None or r[6] != f"{d}/{n}":
                sys.exit(f"FATAL: {d}: artifact_ids[{n}]={aid} registry path mismatch")
    return nrel


def load_master_slots():
    slots = {}
    for r in read_csv(f"{ROOT}/tracking/csv/function_master.csv")[1:]:
        slots[r[0]] = int(r[6])
    return slots


def verify_all(reg_byid):
    slots = load_master_slots()
    total = 0
    for fid, _name, entry, end, ninstr, src, grp in FUNCS:
        total += verify_func(fid, entry, end, ninstr, src, grp, slots[fid], reg_byid)
    if total != REL32_TOTAL:
        sys.exit(f"FATAL: direct rel32 CALL total {total} != {REL32_TOTAL}")
    return slots


# ------------------------------ mechanical extraction -----------------------

def extract_claim(fid):
    """Mechanical extraction from the delivered evidence.json (no re-analysis):
    the E5 semantic entry; the Moderations closure row additionally appends its
    E1 claim (LatencyLog/LatencyRecord decode). Returns (claim, entity|None)."""
    ev = json.load(open(f"{ROOT}/analysis/function_reports/{fid}/evidence.json",
                        encoding="utf-8"))
    e5 = [e for e in ev["entries"] if e["level"] == "E5"]
    if len(e5) != 1:
        sys.exit(f"FATAL: {fid}: expected exactly one E5 entry, got {len(e5)}")
    claim = e5[0]["claim"]
    entity = None
    e1 = [e for e in ev["entries"] if e["level"] == "E1"]
    for e in e1:
        m = re.search(r"entity\.(\w+Param)（(\d+)B", e["claim"])
        if m:
            entity = (m.group(1), int(m.group(2)))
    if fid == NESTED:
        if len(e1) != 1:
            sys.exit(f"FATAL: {fid}: expected exactly one E1 entry, got {len(e1)}")
        claim += "；" + e1[0]["claim"]
    return claim, entity


def cited_evs(fid, known):
    t = open(f"{ROOT}/analysis/function_reports/{fid}/analysis.md",
             encoding="utf-8").read()
    out = sorted(set(re.findall(r"EV-P06-\d+", t)))
    bad = [e for e in out if e not in known]
    if bad:
        sys.exit(f"FATAL: {fid}/analysis.md cites unknown evidence ids: {bad}")
    return out


# ------------------------------ record builders -----------------------------

EV_NOTE = {
    "wrapper": ("B10 ParamValidate 前缀族 wrapper（闭包工厂，func1 装配 rel32 自证）；"
                "EV 编号沿用零填充惯例"),
    "std": ("校验门骨架：checker CALL rel32 自证==DB 边+200 放行/信封中止；核心 checker "
            "F01 留 B11；EV 编号沿用零填充惯例"),
    "evaluate": ("特例：104 指令 200+failed 信封变体（OpenaiForEvaluateResponse）；核心 F01 "
                 "留 B11；EV 编号沿用零填充惯例"),
    "files": ("特例：单条 RET 直通（Files 路径不做参数校验，DB 出边=0）；EV 编号沿用零填充惯例"),
    "moderations": ("特例：129 指令 open-coded defer 延时打点变体（与 B7 FUNC-0xe53480 逐字节"
                    "同构）；核心 F01 留 B11；EV 编号沿用零填充惯例"),
    "nested": ("Moderations 内嵌延时打点闭包；E1 解码闭合 B7 FUNC-0xe53760 未决 prom 全局名="
               "Wrapper（0x22623b0=symtab prometheus.Wrapper；EV-P06-047）"),
}

FP_HEAD = "P06-B10：asm+伪代码（71/71 反编译成功）+ELF 解码一致（E5）；"


def fp_note(cls, entity):
    if cls == "wrapper":
        return (FP_HEAD + "ParamValidate 前缀族 wrapper（闭包工厂，func1 装配 rel32 自证）；"
                "R02+ 留 P07")
    if cls == "std":
        return (FP_HEAD + "校验门 109 指令骨架（checker CALL rel32 自证==DB 边+200 放行/"
                "信封中止；与 B2 基线 FUNC-0xe5f120 逐指令同构）；核心 checker F01 留 B11；"
                "R02+ 留 P07")
    if cls == "evaluate":
        return (FP_HEAD + "特例变体 104 指令（200+failed 信封 OpenaiForEvaluateResponse "
                "5 字段运行时解码；与标准骨架结构差异 7 块）；核心 F01 留 B11；R02+ 留 P07")
    if cls == "files":
        return (FP_HEAD + "特例：单条 RET 直通（Files 路径不做参数校验，DB 出边=0）；R02+ 留 P07")
    if cls == "moderations":
        return (FP_HEAD + "特例：129 指令 open-coded defer 延时打点变体（与 B7 "
                "FUNC-0xe53480 逐字节同构）；核心 F01 留 B11；R02+ 留 P07")
    if cls == "nested":
        return (FP_HEAD + "内嵌延时打点闭包 43 指令（Now→Sub→LatencyLog；E1 解码闭合 B7 "
                "FUNC-0xe53760 未决 prom 全局名=Wrapper）；R02+ 留 P07")
    if entity:
        return (FP_HEAD + f"{entity[0]} 参数实体 E1 字段/tag 全解码（{entity[1]}B；类型列经复审 "
                "P1-1 按 rtype kind/ExtraStar 修正）；核心 F01 留 B11；R02+ 留 P07")
    return (FP_HEAD + "轻量变体无请求体绑定（ref_prom→Ref-Prom 头注入+apikey 权限门）；"
            "核心 F01 留 B11；R02+ 留 P07")


def ev_level(cls):
    return "E5+E1" if cls == "nested" else "E5"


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
    for fi, (fid, _n, _e, _d, ninstr, _s, _g) in enumerate(FUNCS):
        d = f"analysis/function_reports/{fid}"
        descs = {t[0]: t[3] for t in ART_TYPES}
        for i, (n, typ, fmt, _d) in enumerate(ART_TYPES):
            rows.append((art_id(fi, i), fid, d + "/" + n, typ, fmt, descs[n]))
    rows.append((art_id(len(FUNCS), 0), "", SCRIPT_REL, "REGISTRATION_SCRIPT", "PYTHON",
                 "P06-B10 登记脚本（MOD-011 ParamValidate 前缀族 71 函数：35 对 wrapper/func1+"
                 "Moderations 内嵌延时打点闭包 0xe7c4a0——26 指令闭包工厂 wrapper 35 个逐指令同构+"
                 "109 指令校验门骨架 32（==B2 基线 FUNC-0xe5f120）+特例 ForEvaluate 104（200+failed "
                 "信封）/ForFiles 单 RET 直通/Moderations 129 defer 变体；450 条直呼 rel32 由本脚本"
                 "常驻验证段逐条字节重算自证（--verify 可复跑）；C 组 10 参数型 schema E1 解码（复审 "
                 "P1-1 类型列 22 行按 rtype kind/ExtraStar 修正）；E1 解码闭合 B7 FUNC-0xe53760 未决 "
                 "prom 全局名=Wrapper；355 产物 ART-P06-455..809+本行 810（reg==disk 断言）；"
                 "EV-P06-085..155 从 evidence.json 机械提取；报告文件由分析会话交付、本脚本仅机械回填 "
                 "session_id/artifact_ids/created_at（写入前拒绝已回填目标）；登记纪律=五类预检+"
                 "回滚验证+拒绝负测；生产事务载体：最终门禁在包络内+包络外零验证器；自带双形状自测/"
                 "结构自检）"))
    return rows


def append_art_rows(new_ar, T):
    for aid, fid, path, typ, fmt, desc in build_art_rows(T):
        p = f"{ROOT}/{path}"
        new_ar.append([aid, TASK, BATCH, fid, MODULE, typ, path, fmt,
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

DELIVERED_AT = "2026-11-27T06:36:06Z"  # analyst-delivered created_at (cosmetic;
# the pristine reconstruction uses each file's live created_at via round-trip)


def _pristine_report(rel, blob):
    """Drill input reconstruction: pre-production the delivered bytes are already
    pristine (session_id null) — pass through; post-production reverse the
    mechanical backfill, round-trip verified (re-applying the backfill at the
    live values must reproduce the live bytes exactly, else hard-fail)."""
    d = json.loads(blob.decode("utf-8"))
    if d.get("session_id") is None:
        return blob
    rev = {}
    for k, v in d.items():
        if k == "session_id":
            rev[k] = None
        elif k in ("artifact_ids", "registered_evidence_ids"):
            rev[k] = {} if k == "artifact_ids" else []
        else:
            rev[k] = v
    rev["created_at"] = DELIVERED_AT
    fwd = json.loads(json.dumps(rev))
    fwd["session_id"] = SESSION
    fwd["artifact_ids"] = d["artifact_ids"]
    if rel.endswith("evidence.json"):
        fwd["registered_evidence_ids"] = d["registered_evidence_ids"]
    fwd["created_at"] = d["created_at"]
    if (json.dumps(fwd, ensure_ascii=False, indent=2) + "\n").encode("utf-8") != blob:
        sys.exit(f"DRILL FAIL: pristine reconstruction round-trip mismatch: {rel}")
    return (json.dumps(rev, ensure_ascii=False, indent=2) + "\n").encode("utf-8")


def _overlay_test_tree(td):
    """Drill tree = git archive BASE_COMMIT + version-pinned shared scripts +
    THIS script + the 71 pristine report dirs."""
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
    td = tempfile.mkdtemp(prefix="p06b10refusal-")
    try:
        # scenario a: pre-existing P06-B10 batch_tasks row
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
        sentinel = os.path.join(td, "analysis/function_reports/FUNC-0xe5f360/metadata.json")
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
        print("REFUSAL-TEST PASS: pre-seeded P06-B10 batch row -> ONE-SHOT GUARD refusal; "
              "pre-backfilled metadata target -> PRE-WRITE REFUSAL; both runs left every "
              "TOUCHED file byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p06b10rollback-")
    try:
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        base_counts = {x: len(base[x].splitlines()) for x in
                       (REG, "tracking/csv/evidence_registry.csv",
                        "tracking/csv/function_progress.csv",
                        "tracking/csv/batch_tasks.csv",
                        "tracking/csv/project_tasks.csv",
                        "tracking/csv/session_history.csv")}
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
            assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-positive-16col")
            assert_cols([["h"] * 14, ["ok"] * 14], 14, "selftest-positive-14col")
            assert_cols([["h"] * 15, ["ok"] * 15], 15, "selftest-positive-15col")
        except SystemExit as e:
            sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
        print("SELF-TEST PASS: production assert_cols rejects 9-col issue and 13-col "
              "session rows and accepts well-formed rows")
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
        print(f"VERIFY PASS: 71/71 functions re-derived (asm last-instruction exclusive "
              f"end == metadata end; body == end-entry; slot caliber declared; pins "
              f"consistent; {REL32_TOTAL}/{REL32_TOTAL} direct rel32 targets recompute "
              f"from raw bytes) against {ROOT}")
        return

    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit("usage: p06_b10_register.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert iso_ok(T), T

    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    if "--test-rollback" in args:
        run_test_rollback(T)
        return
    inject_gate = "--inject-final-gate" in args

    # ---- ONE-SHOT pre-flight: FIVE record classes + markers, BEFORE any write ----
    _hits = []
    _bt0 = read_csv(f"{ROOT}/tracking/csv/batch_tasks.csv")
    assert_cols(_bt0, 16, "batch_tasks(pre)")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        _hits.append(f"batch_tasks: {BATCH}")
    if any(r and r[0] == art_id(len(FUNCS), 0) for r in ar0[1:]):
        _hits.append(f"artifact_registry: {art_id(len(FUNCS), 0)}")
    _pt0 = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    assert_cols(_pt0, 15, "project_tasks(pre)")
    if any(r and r[0] == TASK for r in _pt0[1:]):
        _hits.append(f"project_tasks: {TASK}")
    _sh0 = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        _hits.append(f"session_history: {SESSION}")
    _ck0 = json.load(open(f"{ROOT}/tracking/session/session_checkpoint.json"))
    _mf0 = json.load(open(f"{ROOT}/config/project_manifest.json"))
    if _ck0.get("last_completed_task_id") == TASK:
        _hits.append("checkpoint: last_completed_task_id already P06-B10")
    if f"（{SESSION}" in _ck0.get("notes", "") or f"({SESSION}" in _mf0.get("notes", ""):
        _hits.append("checkpoint/manifest: P06-B10 paragraph already present")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: this run continues exactly from the P06-CAL state ----
    if _ck0.get("last_completed_task_id") != "P06-CAL" \
            or _ck0.get("current_batch_id") != "P06-B9":
        sys.exit(f"PRECONDITION REFUSAL: checkpoint not at the P06-CAL state "
                 f"(last_completed_task_id={_ck0.get('last_completed_task_id')}, "
                 f"current_batch_id={_ck0.get('current_batch_id')})")
    if _ck0.get("pending_task_ids") != [] or _ck0.get("open_issue_ids") != []:
        sys.exit(f"PRECONDITION REFUSAL: pending/open not empty "
                 f"(pending={_ck0.get('pending_task_ids')}, open={_ck0.get('open_issue_ids')})")
    _r036 = reg_byid.get("ART-P06-036")
    _r002 = reg_byid.get("ART-P02-002")
    if _r036 is None or _r036[10] != "37" or _r002 is None or _r002[10] != "12":
        sys.exit(f"PRECONDITION REFUSAL: registry base versions drifted "
                 f"(036={_r036 and _r036[10]}, 002={_r002 and _r002[10]})")
    _assert_script_matches_registry(ar0)

    # ---- pre-write refusal (B9 shape: backfill targets must be pristine) ----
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
    verify_all(reg_byid)

    ar_ids = set(reg_byid)
    _want = {art_id(fi, i) for fi in range(len(FUNCS) + 1) for i in range(5)
             if not (fi == len(FUNCS) and i > 0)}
    _clash = sorted(_want & ar_ids)
    assert not _clash, f"ART id clash: {_clash[:5]}"
    final_rows = len(ar0) - 1 + 356  # 355 report artifacts + script row

    it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    assert_cols(it, 17, "issue_tracker(pre)")  # zero new issues this batch

    ev = read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv")
    assert_cols(ev, 13, "evidence_registry(pre)")
    ev_ids = {r[0] for r in ev[1:]}
    _ev_clash = sorted({ev_id(i) for i in range(len(FUNCS))} & ev_ids)
    assert not _ev_clash, f"EV id clash: {_ev_clash}"
    new_ev = [row[:] for row in ev]

    fp = read_csv(f"{ROOT}/tracking/csv/function_progress.csv")
    assert_cols(fp, 15, "function_progress(pre)")
    new_fp = [row[:] for row in fp]

    mt = read_csv(f"{ROOT}/tracking/csv/module_tasks.csv")
    assert_cols(mt, 14, "module_tasks(pre)")
    new_mt = [row[:] for row in mt]

    new_bt = [row[:] for row in _bt0]
    new_pt = [row[:] for row in _pt0]
    new_sh = [row[:] for row in _sh0]

    vr = read_csv(f"{ROOT}/tracking/csv/validation_results.csv")
    assert_cols(vr, 16, "validation_results(pre)")
    new_vr = [row[:] for row in vr]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == "VAL-P06-002"]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024）

    new_c = json.loads(json.dumps(_ck0))
    new_m = json.loads(json.dumps(_mf0))

    # ---- mechanical extraction over the batch (stratification guard) ----
    EX = {f[0]: extract_claim(f[0]) for f in FUNCS}
    _entities = {fid: cc[1] for fid, cc in EX.items() if cc[1]}
    assert len(_entities) == 9, sorted(_entities)  # C-group param entities
    _nested = [f[0] for f in FUNCS if f[0] == NESTED]
    assert len(_nested) == 1
    _cited = {f[0]: cited_evs(f[0], ev_ids) for f in FUNCS}

    # ---- report backfill blobs (built read-only; writes in Phase 2) ----
    blobs = {}
    for fi, (fid, *_rest) in enumerate(FUNCS):
        d = f"analysis/function_reports/{fid}"
        art_ids = {n: art_id(fi, i) for i, n in
                   enumerate(("disassembly.asm", "pseudocode_ghidra.c",
                              "analysis.md", "metadata.json", "evidence.json"))}
        refs = sorted(set([ev_id(fi)] + _cited[fid]
                          + (["EV-P06-047"] if fid == NESTED else [])))
        blobs[f"{d}/metadata.json"] = build_metadata(fid, T, art_ids)
        blobs[f"{d}/evidence.json"] = build_evidence(fid, T, art_ids, refs)

    # ---- evidence registry rows (this batch; zero-padded) ----
    for fi, (fid, _name, _entry, _end, ninstr, _src, _grp) in enumerate(FUNCS):
        cc = EX[fid]
        cls = cls_of(fid, ninstr)
        new_ev.append([ev_id(fi), fid, MODULE,
                       "CALL_GRAPH" if cls == "wrapper" else "DATA_FLOW",
                       ev_level(cls), "original/app",
                       f"analysis/function_reports/{fid}/ (asm 逐坐标+analysis.md)",
                       ";".join(art_id(fi, i) for i in range(5)),
                       cc[0], "A", "VERIFIED", T, EV_NOTE[cls]])
    assert_cols(new_ev, 13, "evidence_registry(new)")

    # ---- function_progress rows ----
    fpid = {r[0]: i for i, r in enumerate(new_fp)}
    for fi, (fid, _name, _entry, _end, ninstr, _src, _grp) in enumerate(FUNCS):
        i = fpid[fid]
        r = new_fp[i]
        assert r[1] == "F01_DISCOVERED" and r[2] == "R00_NOT_STARTED", (fid, r[1], r[2])
        r[1] = "F06_SEMANTIC_ANALYZED"
        r[2] = "R01_SOURCE_IDENTIFIED"
        r[9] = "ANALYSIS_VERIFIED"
        r[10] = SESSION
        r[11] = T
        r[13] = ";".join(art_id(fi, k) for k in range(5))
        r[14] = fp_note(cls_of(fid, ninstr), EX[fid][1])
    assert_cols(new_fp, 15, "function_progress(new)")

    # ---- module_tasks MOD-011 ----
    mti = [i for i, r in enumerate(new_mt) if r and r[0] == MODULE]
    assert len(mti) == 1
    i = mti[0]
    assert new_mt[i][5] == "76", new_mt[i][5]
    new_mt[i][5] = "147"
    new_mt[i][13] = ("P06-B10/S-20261127-004：147/269 函数 F06_SEMANTIC_ANALYZED（B10 "
                     "ParamValidate 前缀族 71 函数完成：35 对 wrapper/func1+Moderations 内嵌"
                     "闭包 0xe7c4a0，A 12 对/B 13 对+1 内嵌/C 10 对；既往=B2 前缀族 8+五复杂核心 "
                     "5+已识别依赖 5+依赖闭合与限流核心 5+图片闭包族 10+7+18+18，其中 B2 已分析 "
                     "4 函数计入既往）；余量=44 个 checker 核心（middle_param_validate.go 内 "
                     "34 个 checkParamForXxx+10 个其他核心，F01）→ B11 核心子批；P07 重建未开始"
                     "故 IN_PROGRESS")
    assert_cols(new_mt, 14, "module_tasks(new)")

    # ---- batch_tasks P06-B10 ----
    new_bt.append([BATCH, MODULE, "MOD-011 ParamValidate 前缀族（35 对 wrapper/func1+1 内嵌闭包）",
                   "adaptive_mini_batch_param_validate_prefix_family",
                   ";".join(f[0] for f in FUNCS), 71,
                   "SMALL-MEDIUM(指令 1-129/body 1-724B；71/71 反编译成功)",
                   "P06-CAL", "1", "1", "COMPLETED", SESSION,
                   "analysis/disassembly/db v1.2(ART-P04-007..017);analysis/metadata/gin_core_interface_methods.json(ART-P06-094);tracking/csv/function_master.csv(ART-P02-001);B2..B9 批次报告;ghidra_proj/tpg_app.gpr",
                   f"analysis/function_reports/FUNC-0xe5f360..FUNC-0xe86c40(ART-P06-{ART_BASE}..ART-P06-{ART_BASE + 354});ghidra_proj/export_p06_b10_a.log;ghidra_proj/export_p06_b10_b.log;ghidra_proj/export_p06_b10_c.log;tracking/csv/function_progress.csv",
                   "71/71 asm+反编译+DB 三方一致；450 条直呼 rel32 全量自证==DB 边（登记脚本常驻"
                   "验证段逐条字节重算）；32 标准骨架（109 指令）==B2 基线逐指令同构；三特例"
                   "（ForEvaluate 104/ForFiles 单 RET/Moderations defer 129+内嵌闭包 43）逐坐标"
                   "钉扎；C 组 10 参数型 schema E1 解码；双轨状态 F06+R01 落表",
                   "P06-CAL 复审通过后启动；ParamValidate 前缀族余量=44 checker 核心"
                   "（middle_param_validate.go 34 checkParamForXxx+10 其他核心）留 B11 核心子批；"
                   "B2 已分析 4 函数计入既往"])
    assert_cols(new_bt, 16, "batch_tasks(new)")

    # ---- project_tasks P06-B10 ----
    new_pt.append([TASK, "P06",
                   "P06-B10 MOD-011 ParamValidate 前缀族语义分析（35 对+1 内嵌闭包，71 函数）",
                   "P06-CAL 复审通过后按 checkpoint 计划启动：middle_param_validate.go "
                   "ParamValidate 前缀族 71 函数三组并行分析（A 12 对/B 13 对+1 内嵌/C 10 对）；"
                   "71/71 反编译成功 E5；外部复审通过（P1 整改闭环）",
                   "P06-CAL", "", "COMPLETED", "AI", BATCH,
                   "ghidra_proj/export_p06_b10_a.log;ghidra_proj/export_p06_b10_b.log;ghidra_proj/export_p06_b10_c.log;analysis/disassembly/db v1.2(ART-P04-007..017);analysis/metadata/gin_core_interface_methods.json(ART-P06-094);B2..B9 批次报告",
                   f"{SCRIPT_REL};automation/validators/p06_registry_validation.json;analysis/function_reports/FUNC-0xe5f360..FUNC-0xe86c40;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "71/71 反编译成功；450 条直呼 rel32 全量自证==DB 边（脚本常驻验证段逐条字节"
                   "重算，--verify 可复跑）；32 标准骨架 109 指令==B2 基线 FUNC-0xe5f120；"
                   "三特例逐坐标钉扎；复审 P1 整改闭环（C 组类型列 22 行按 rtype kind/ExtraStar "
                   "修正，抽验错误模式残留 0、钉扎 18/18 同步）；71 全量程序化核验；双轨状态 "
                   "F06+R01 落表",
                   T, T,
                   "①任务书『13 对 25 函数』计数勘误：以范围表为准 B 组=13 对+1 内嵌闭包=27 函数，"
                   "B 组实做 27——主会话编排笔误如实记录；②三特例：ForFiles 单条 RET 直通壳（Files "
                   "路径无参数校验）/ForEvaluate 104 指令 200+failed 信封变体/Moderations 129 指令 "
                   "defer 变体+内嵌延时打点闭包 0xe7c4a0（LatencyLog/LatencyRecord E1 解码）；"
                   "③B11 计划=middle_param_validate.go checker 核心层 44 函数子批（34 个 "
                   "checkParamForXxx+10 个其他核心，F01）待批；④解码器锚点自证：nameOff 基址 "
                   "0xeab000 经 B9 锚点 0x1073fa0/0x10740c0 复现自证（复审确认有效）；"
                   "ART-P06-455..809 新登记+810 登记脚本；EV-P06-085..155（71 函数逐函数一条，"
                   "登记前空闲号断言）；function_progress 71 行 F06+R01；ART-P02-002 v13 重登记；"
                   "module_tasks 147/269；ISSUE 零新增"])
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- session_history S-20261127-004 ----
    new_sh.append([SESSION, "2026-11-27",
                   "P06-B10 MOD-011 ParamValidate 前缀族语义分析（35 对+1 内嵌闭包，71 函数）",
                   "P06", BATCH, ";".join(f[0] for f in FUNCS),
                   "P06-CAL 复审通过后启动：middle_param_validate.go ParamValidate 前缀族 71 函数"
                   "三组并行（A 12 对 24/B 13 对+1 内嵌 27/C 10 对 20）。71/71 反编译成功 E5；450 条"
                   "直呼 rel32 全量自证==DB 边（登记脚本常驻验证段逐条字节重算，--verify 可复跑）；"
                   "32 标准 func1=109 指令骨架与 B2 基线 FUNC-0xe5f120 逐指令同构（差异恰 1 处身份"
                   "操作数=核心 CALL VA）；三特例逐坐标钉扎：ForEvaluate 104 指令 200+failed 信封"
                   "（OpenaiForEvaluateResponse 5 字段运行时解码）/ForFiles 单条 RET 直通（Files "
                   "路径无参数校验）/Moderations 129 指令 open-coded defer 变体（与 B7 "
                   "FUNC-0xe53480 逐字节同构）+内嵌延时打点闭包 0xe7c4a0（43 指令，LatencyLog/"
                   "LatencyRecord E1 解码闭合 B7 FUNC-0xe53760 未决 prom 全局名=Wrapper，"
                   "EV-P06-047）；C 组 10 参数型 schema E1 解码（entity.XxxParam 9 型字段/tag 全"
                   "解码+ProxyModelPermission 无请求体绑定变体；复审 P1-1 类型列 22 行按 rtype "
                   "kind/ExtraStar 修正，主会话独立抽验错误模式残留 0、钉扎 18/18 同步）；35 wrapper "
                   "闭包工厂骨架逐指令一致。落登记：ART-P06-455..809+810 脚本；EV-P06-085..155；"
                   "function_progress 71 行 F06+R01；module_tasks 147/269；036 v38 快照。演练："
                   "--test-refusal 双场景+--test-rollback 两轮+一次性守卫重跑拒绝",
                   f"{SCRIPT_REL};ghidra_proj/export_p06_b10_a.log;ghidra_proj/export_p06_b10_b.log;ghidra_proj/export_p06_b10_c.log;analysis/function_reports/FUNC-0xe5f360..FUNC-0xe86c40;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "71", "0",
                   "无新增（ISSUE-P06-001..048 全部 CLOSED）",
                   f"{ROOT}/tracking/session/session_checkpoint.json",
                   "P06-B10 待外部复审（通过后启动 P06-B11：middle_param_validate.go checker "
                   "核心层 44 函数子批，34 个 checkParamForXxx+10 个其他核心；B10 各报告已留初始"
                   "钉扎）",
                   "复现命令：python3 automation/scripts/p06_b10_register.py --self-test、--verify "
                   "与 --test-no-post-envelope-exit（应 PASS）；--test-refusal 与 --test-rollback"
                   "（主检出，依赖 git 历史 " + BASE_COMMIT[:7] + "，应 PASS）；git archive HEAD "
                   "干净副本运行验证器应 PASS；Ghidra 导出命令与日志见 ghidra_proj/"
                   "export_p06_b10_{a,b,c}.log；本提交以 GIT_*_DATE 定点使记录时间==提交时间；"
                   "SHA 见 git log"])
    assert_cols(new_sh, 14, "session_history(new)")

    # ---- checkpoint / manifest ----
    new_c["status"] = "P06_IN_PROGRESS"
    new_c["current_phase"] = "P06_IN_PROGRESS"
    new_c["last_session_id"] = SESSION
    new_c["last_completed_task_id"] = TASK
    new_c["current_batch_id"] = BATCH
    new_c["current_module_id"] = MODULE
    new_c["pending_task_ids"] = []
    new_c["open_issue_ids"] = []
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = ("P06-B10 待外部复审（通过后启动 P06-B11：middle_param_validate.go "
                                  "checker 核心层 44 函数子批，34 个 checkParamForXxx+10 个其他核心；"
                                  "B10 各报告已留初始钉扎）")
    new_c["notes"] = (_ck0.get("notes", "") +
     f" P06-B10（{SESSION}，2026-11-27）：ParamValidate 前缀族 71 函数完成（35 对 wrapper/func1+"
     f"Moderations 内嵌闭包 0xe7c4a0；A 12 对/B 13 对+1 内嵌/C 10 对三组并行）——71/71 反编译成功 E5；"
     f"450 条直呼 rel32 全量自证==DB 边；32 标准骨架 109 指令==B2 基线；三特例（ForEvaluate 104/"
     f"200+failed 信封、ForFiles 单 RET 直通、Moderations 129 defer 变体+内嵌延时闭包，LatencyLog/"
     f"LatencyRecord E1 解码闭合 B7 prom 全局名=Wrapper）；C 组 10 参数型 schema E1 解码（复审 P1-1 "
     f"类型列 22 行修正）；ART-P06-455..810/EV-P06-085..155；MOD-011 147/269；余量=44 checker 核心"
     f"留 B11。036 v38 快照同步。B10 待外部复审。")

    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B10 ({SESSION}, 2026-11-27): MOD-011 ParamValidate prefix family - 71 functions "
     f"(35 wrapper/func1 pairs + the Moderations nested delay-log closure 0xe7c4a0; groups A 12 "
     f"pairs / B 13 pairs + 1 nested / C 10 pairs in parallel). 71/71 decompiled OK (E5); all 450 "
     f"direct rel32 calls byte-recompute to their displayed targets and match the frozen DB edges; "
     f"32 standard func1s share the 109-instruction skeleton of the B2 baseline FUNC-0xe5f120; "
     f"three special cases pinned per-coordinate (ForEvaluate 104-instr 200+failed envelope; "
     f"ForFiles single-RET passthrough; Moderations 129-instr open-coded defer variant + nested "
     f"closure whose E1 decode closes the B7 FUNC-0xe53760 open item - prom global name = Wrapper); "
     f"group C decoded 10 param-type schemas (E1; review P1-1 type-column fix on 22 rows verified: "
     f"zero error-pattern residue, pinning 18/18 in sync). ART-P06-455..809 + 810 carrier; "
     f"EV-P06-085..155; MOD-011 progress 147/269; remainder = 44 checker cores for B11. 036 "
     f"snapshot v38. P06-B10 awaits external review (P06-B11: middle_param_validate.go checker "
     f"core layer, 44 functions).")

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
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/evidence_registry.csv", p06_txn.rows_to_bytes(new_ev))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv"), 13, "evidence_registry(final)")
        fp_path = f"{ROOT}/tracking/csv/function_progress.csv"
        p06_txn.atomic_write(fp_path, p06_txn.rows_to_bytes(new_fp))
        assert_cols(read_csv(fp_path), 15, "function_progress(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/module_tasks.csv", p06_txn.rows_to_bytes(new_mt))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/module_tasks.csv"), 14, "module_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/batch_tasks.csv", p06_txn.rows_to_bytes(new_bt))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/batch_tasks.csv"), 16, "batch_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/project_tasks.csv", p06_txn.rows_to_bytes(new_pt))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/project_tasks.csv"), 15, "project_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/session_history.csv", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/session_history.csv"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/validation_results.csv", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/validation_results.csv"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/session/session_checkpoint.json",
                             json.dumps(new_c, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/config/project_manifest.json",
                             json.dumps(new_m, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")

        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r = new_ar[byid2["ART-P06-036"]]
        assert r[10] == "37", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "38"
        r[11] = T
        r[12] = SESSION
        r[13] = ("VAL-P06-002 验证记录（v38：P06-B10 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        fp_row = new_ar[byid2["ART-P02-002"]]
        assert fp_row[10] == "12", fp_row[10]
        fp_row[8] = str(os.path.getsize(fp_path))
        fp_row[9] = sha256(fp_path)
        fp_row[10] = "13"
        fp_row[11] = T
        fp_row[12] = SESSION
        fp_row[13] = ("28214 行 F01_DISCOVERED / R00_NOT_STARTED 起表；v13（P06-B10/S-20261127-004）："
                      "71 行 ParamValidate 前缀族（35 对 wrapper/func1+Moderations 内嵌闭包）升至 "
                      "F06_SEMANTIC_ANALYZED/R01_SOURCE_IDENTIFIED（MOD-011 累计 147 行 F06），"
                      "sha/size 随写入重算")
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
                import tempfile
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b10gate-"), "gate.json")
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
    print(f"OK P06-B10 records written with anchor {T}")
    print(f"  355 report artifacts ART-P06-455..809 + {art_id(len(FUNCS), 0)} carrier; "
          f"EV-P06-085..155; registry rows_total={final_rows}")
    print(f"  function_progress 71 rows F06+R01; module_tasks MOD-011 147/269; "
          f"batch_tasks/project_tasks {TASK}; session_history {SESSION}; "
          f"VAL-P06-002 executed_at={T}; 036 snapshot v38 (gate-validated, 0 drift)")


if __name__ == "__main__":
    main()
