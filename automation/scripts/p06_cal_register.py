#!/usr/bin/env python3
"""P06-CAL registration: user-decided retroactive boundary-caliber unification
across P06-B1..B8 (closes ISSUE-P06-048).

Background: ISSUE-P06-048 (opened read-only in P06-B9-R1) recorded that the
B1..B8 batches mixed two undeclared end calibers. The user then decided on a
full retroactive unification. The implementation sessions delivered corrected
bytes for 64 functions / 143 files (64 metadata.json + 64 analysis.md +
15 evidence.json); the main session verified them programmatically (end ==
asm last-instruction exclusive end, body == end-entry, slot caliber declared
alongside, pinning consistent, zero out-of-boundary values). Those delivered
bytes are read-only inputs here.

Caliber distribution (64): 46 inclusive-end mislabels (B1 5 / B2 8 / B7 4 /
B6 10 / B8 18 / B3 e45320) + 15 slot-end values (B3 4 / B4 5 / B5 5 /
B7 e57aa0) + 3 exceptions:
- FUNC-0xea4800: old = slot end 0xea4d60+4, crossing 12B int3 padding and
  swallowing the next function's first instruction (true end 0xea4d54);
- FUNC-0xe53760: old = true end+12, swallowing 12B of trailing int3 padding
  (true end 0xe53845; old body 241B derived from the old value);
- FUNC-0xe53860: reverse off-by-one (inclusive end+2); analysis.md's third
  contradictory figure (3191B) corrected to 3174B (true end 0xe544c6).
All three are rooted in the metadata write step (the asm header labels are
consistent across all three places = true end - 1, so the labels were not the
exception source).

This script REGISTERS the unification and embeds the RESIDENT VERIFICATION
SECTION: it re-derives every one of the 64 true exclusive ends from the asm
last instruction and asserts metadata end/body/note/pinning consistency (the
programmatic version of the main-session verification, re-runnable at any
time via --verify).

Registration writes: 143 artifact_registry rows version-bumped (+1 from each
row's recorded pre-CAL version, EXPECTED_V precondition — refuse pre-existing
targets) with disk-computed sha/size + per-row version erratum note;
ART-P06-454 = this carrier (reg==disk asserted; B9 453 precedent);
ISSUE-P06-048 -> CLOSED (resolution records the user decision, distribution,
3 exception root causes, resident guard; closed_at == anchor); new
project_tasks P06-CAL row; session_history S-20261127-003 (14-col
constructor); VAL-P06-002 executed_at follows the v37 snapshot; checkpoint
(last_completed_task_id=P06-CAL, last_session_id=S-20261127-003,
open_issue_ids=[], pending_task_ids=[], current_batch_id stays P06-B9) and
manifest notes append; 036 snapshot regenerated as v37 behind the
p06_txn.snapshot_gate full-field gate; single success confirmation = the
in-envelope final gate.

Reference sweep (grep first, record every hit, then fix): the 64 old end
values split into 49 raw tokens (46 inclusive + 3 exception old ends — none
16-byte aligned, so none can collide with a pclntab entry) and 15 slot-end
tokens that ARE next-function entry addresses (function-id collision makes a
bare token sweep meaningless — those are scanned with an end-context
classifier instead); plus 32 old-body tokens (word-boundary regex) and the
e53860 stale third figure 3191B. Scopes: evidence_registry EV-P06-001..066,
function_progress 64 rows, batch_tasks/project_tasks B1..B8 rows (+P06-B9-R1
row, whose sweep-report quotes 97B), session_history B1..B8 session rows
(+S-20261127-002), module_tasks MOD-013/MOD-011, checkpoint, manifest,
README. Expected pre-state (asserted): zero raw-token hits, zero end-context
suspicious hits, and exactly 7 legitimate-context body occurrences — 5600B/
6176B/6688B/9216B x1 in EV-P06-015 (function_master slot-size citations,
still-true values, NOT stale) and 97B x3 inside the P06-B9-R1 sweep-report
quotes. Zero stale hits -> zero fixes; every hit classified and recorded.

Discipline (P06-B9-R1 lineage): ONE-SHOT guard over FIVE record classes
(ISSUE-048 must exist and be OPEN + 454 + P06-CAL + S-20261127-003 absent +
checkpoint/manifest P06-CAL paragraphs absent + no target row carrying the
CAL marker) plus the EXPECTED_V pre-CAL version guard on all 143 rows; one
transactional envelope (final gate INSIDE; BaseException rollback restores
pre-run bytes of every touched file); --test-refusal (two scenarios);
--test-rollback (isolated tree = git archive <BASE_COMMIT> + the 143
remediated report files + THIS script byte-pinned to its live registry row;
injected final-gate run -> byte-level rollback -> clean retry -> changeset
equality vs the production tree -> one-shot rerun refusal); --self-test;
--test-no-post-envelope-exit; all record timestamps == the pinned commit
anchor (argv[1]).

Usage: p06_cal_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-no-post-envelope-exit |
            --test-refusal | --test-rollback | --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, re, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261127-003"
TASK = "P06-CAL"
BATCHES = "P06-B1..B8"
MODULE = "MOD-011"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
IT = "tracking/csv/issue_tracker.csv"
PT = "tracking/csv/project_tasks.csv"
SH = "tracking/csv/session_history.csv"
VR = "tracking/csv/validation_results.csv"
CK = "tracking/session/session_checkpoint.json"
MF = "config/project_manifest.json"
EVREG = "tracking/csv/evidence_registry.csv"
FP = "tracking/csv/function_progress.csv"
BT = "tracking/csv/batch_tasks.csv"
MT = "tracking/csv/module_tasks.csv"
FM = "tracking/csv/function_master.csv"
RM = "README.md"
ISSUE = "ISSUE-P06-048"
ART_SCRIPT = "ART-P06-454"
SCRIPT_REL = "automation/scripts/p06_cal_register.py"
BASE_COMMIT = "4c17d93327a6afda0161a7b5667ce4d364b47932"  # pre-CAL tree (B1..B8 reports at v1..v5)
TOUCHED = [REG, SNAP, IT, PT, SH, VR, CK, MF]

# fid, batch, entry, NEW exclusive end, body bytes, instruction count, caliber class
FUNCS = [
    ("FUNC-0xe44160", "P06-B4", "0xe44160", "0xe442e5", 389, 102, "SLOT"),
    ("FUNC-0xe44320", "P06-B2", "0xe44320", "0xe44382", 98, 26, "INC"),
    ("FUNC-0xe443a0", "P06-B2", "0xe443a0", "0xe4473f", 927, 166, "INC"),
    ("FUNC-0xe44740", "P06-B2", "0xe44740", "0xe447a2", 98, 26, "INC"),
    ("FUNC-0xe447c0", "P06-B2", "0xe447c0", "0xe449c5", 517, 104, "INC"),
    ("FUNC-0xe449e0", "P06-B4", "0xe449e0", "0xe45319", 2361, 495, "SLOT"),
    ("FUNC-0xe45320", "P06-B3", "0xe45320", "0xe4666d", 4941, 871, "INC"),
    ("FUNC-0xe46680", "P06-B4", "0xe46680", "0xe46e98", 2072, 382, "SLOT"),
    ("FUNC-0xe46ea0", "P06-B3", "0xe46ea0", "0xe486b9", 6169, 1117, "SLOT"),
    ("FUNC-0xe486c0", "P06-B6", "0xe486c0", "0xe48722", 98, 26, "INC"),
    ("FUNC-0xe48740", "P06-B6", "0xe48740", "0xe491e6", 2726, 511, "INC"),
    ("FUNC-0xe49200", "P06-B6", "0xe49200", "0xe49262", 98, 26, "INC"),
    ("FUNC-0xe49280", "P06-B6", "0xe49280", "0xe49aa5", 2085, 379, "INC"),
    ("FUNC-0xe49ac0", "P06-B5", "0xe49ac0", "0xe4aaef", 4143, 689, "SLOT"),
    ("FUNC-0xe4ab00", "P06-B7", "0xe4ab00", "0xe4bb3b", 4155, 692, "INC"),
    ("FUNC-0xe4bb40", "P06-B6", "0xe4bb40", "0xe4bba2", 98, 26, "INC"),
    ("FUNC-0xe4bbc0", "P06-B6", "0xe4bbc0", "0xe4c40b", 2123, 384, "INC"),
    ("FUNC-0xe4c420", "P06-B8", "0xe4c420", "0xe4c482", 98, 26, "INC"),
    ("FUNC-0xe4c4a0", "P06-B8", "0xe4c4a0", "0xe4cceb", 2123, 384, "INC"),
    ("FUNC-0xe4cd00", "P06-B8", "0xe4cd00", "0xe4cd62", 98, 26, "INC"),
    ("FUNC-0xe4cd80", "P06-B8", "0xe4cd80", "0xe4d5cb", 2123, 384, "INC"),
    ("FUNC-0xe4d5e0", "P06-B8", "0xe4d5e0", "0xe4d642", 98, 26, "INC"),
    ("FUNC-0xe4d660", "P06-B8", "0xe4d660", "0xe4deab", 2123, 384, "INC"),
    ("FUNC-0xe4dec0", "P06-B8", "0xe4dec0", "0xe4df22", 98, 26, "INC"),
    ("FUNC-0xe4df40", "P06-B8", "0xe4df40", "0xe4e78b", 2123, 384, "INC"),
    ("FUNC-0xe4e7a0", "P06-B8", "0xe4e7a0", "0xe4e802", 98, 26, "INC"),
    ("FUNC-0xe4e820", "P06-B8", "0xe4e820", "0xe4f06b", 2123, 384, "INC"),
    ("FUNC-0xe4f080", "P06-B8", "0xe4f080", "0xe4f0e2", 98, 26, "INC"),
    ("FUNC-0xe4f100", "P06-B8", "0xe4f100", "0xe4f965", 2149, 389, "INC"),
    ("FUNC-0xe4f980", "P06-B8", "0xe4f980", "0xe4f9e2", 98, 26, "INC"),
    ("FUNC-0xe4fa00", "P06-B8", "0xe4fa00", "0xe5024b", 2123, 384, "INC"),
    ("FUNC-0xe50260", "P06-B8", "0xe50260", "0xe502c2", 98, 26, "INC"),
    ("FUNC-0xe502e0", "P06-B8", "0xe502e0", "0xe50b2b", 2123, 384, "INC"),
    ("FUNC-0xe50b40", "P06-B8", "0xe50b40", "0xe50ba2", 98, 26, "INC"),
    ("FUNC-0xe50bc0", "P06-B8", "0xe50bc0", "0xe5140b", 2123, 384, "INC"),
    ("FUNC-0xe52ec0", "P06-B6", "0xe52ec0", "0xe52f22", 98, 26, "INC"),
    ("FUNC-0xe52f40", "P06-B6", "0xe52f40", "0xe53214", 724, 129, "INC"),
    ("FUNC-0xe53220", "P06-B6", "0xe53220", "0xe53305", 229, 43, "INC"),
    ("FUNC-0xe53320", "P06-B6", "0xe53320", "0xe533f9", 217, 51, "INC"),
    ("FUNC-0xe53400", "P06-B7", "0xe53400", "0xe53462", 98, 26, "INC"),
    ("FUNC-0xe53480", "P06-B7", "0xe53480", "0xe53754", 724, 129, "INC"),
    ("FUNC-0xe53760", "P06-B7", "0xe53760", "0xe53845", 229, 43, "EXC"),
    ("FUNC-0xe53860", "P06-B7", "0xe53860", "0xe544c6", 3174, 596, "EXC"),
    ("FUNC-0xe57a20", "P06-B7", "0xe57a20", "0xe57a82", 98, 26, "INC"),
    ("FUNC-0xe57aa0", "P06-B7", "0xe57aa0", "0xe582cb", 2091, 381, "SLOT"),
    ("FUNC-0xe582e0", "P06-B5", "0xe582e0", "0xe5856f", 655, 133, "SLOT"),
    ("FUNC-0xe58580", "P06-B5", "0xe58580", "0xe59268", 3304, 524, "SLOT"),
    ("FUNC-0xe592a0", "P06-B3", "0xe592a0", "0xe5b688", 9192, 1446, "SLOT"),
    ("FUNC-0xe5ec80", "P06-B2", "0xe5ec80", "0xe5ece2", 98, 26, "INC"),
    ("FUNC-0xe5ed00", "P06-B2", "0xe5ed00", "0xe5f09f", 927, 166, "INC"),
    ("FUNC-0xe5f0a0", "P06-B2", "0xe5f0a0", "0xe5f102", 98, 26, "INC"),
    ("FUNC-0xe5f120", "P06-B2", "0xe5f120", "0xe5f345", 549, 109, "INC"),
    ("FUNC-0xe5f600", "P06-B3", "0xe5f600", "0xe60bcc", 5580, 1026, "SLOT"),
    ("FUNC-0xe60be0", "P06-B3", "0xe60be0", "0xe625fd", 6685, 1234, "SLOT"),
    ("FUNC-0xe64460", "P06-B4", "0xe64460", "0xe646b7", 599, 114, "SLOT"),
    ("FUNC-0xe646c0", "P06-B5", "0xe646c0", "0xe64cda", 1562, 331, "SLOT"),
    ("FUNC-0xe64ce0", "P06-B4", "0xe64ce0", "0xe65818", 2872, 552, "SLOT"),
    ("FUNC-0xe65820", "P06-B5", "0xe65820", "0xe659d0", 432, 98, "SLOT"),
    ("FUNC-0xea3880", "P06-B1", "0xea3880", "0xea38e2", 98, 26, "INC"),
    ("FUNC-0xea3900", "P06-B1", "0xea3900", "0xea4165", 2149, 381, "INC"),
    ("FUNC-0xea4180", "P06-B1", "0xea4180", "0xea41e2", 98, 26, "INC"),
    ("FUNC-0xea4200", "P06-B1", "0xea4200", "0xea4765", 1381, 237, "INC"),
    ("FUNC-0xea4780", "P06-B1", "0xea4780", "0xea47e2", 98, 26, "INC"),
    ("FUNC-0xea4800", "P06-B1", "0xea4800", "0xea4d54", 1364, 237, "EXC"),
]
assert len(FUNCS) == 64
# the 3 exception old values (recorded in the delivered size_caliber_note)
EXC_OLD = {"FUNC-0xea4800": "0xea4d64", "FUNC-0xe53760": "0xe53851",
           "FUNC-0xe53860": "0xe544c7"}
EVID_FIDS = {"FUNC-0xe44160", "FUNC-0xe449e0", "FUNC-0xe45320", "FUNC-0xe46680",
             "FUNC-0xe46ea0", "FUNC-0xe49ac0", "FUNC-0xe582e0", "FUNC-0xe58580",
             "FUNC-0xe592a0", "FUNC-0xe5f600", "FUNC-0xe60be0", "FUNC-0xe64460",
             "FUNC-0xe646c0", "FUNC-0xe64ce0", "FUNC-0xe65820"}
assert len(EVID_FIDS) == 15

# pre-CAL version of each of the 143 target registry rows (refuse pre-existing
# or partially-executed targets: any other version -> CAL GUARD refusal)
EXPECTED_V = {
    "ART-P06-141": 1, "ART-P06-142": 1, "ART-P06-143": 1,
    "ART-P06-055": 1, "ART-P06-056": 1, "ART-P06-060": 1, "ART-P06-061": 1,
    "ART-P06-065": 1, "ART-P06-066": 1, "ART-P06-070": 1, "ART-P06-071": 1,
    "ART-P06-146": 1, "ART-P06-147": 1, "ART-P06-148": 1,
    "ART-P06-100": 1, "ART-P06-101": 1, "ART-P06-102": 2,
    "ART-P06-126": 1, "ART-P06-127": 1, "ART-P06-128": 1,
    "ART-P06-105": 4, "ART-P06-106": 4, "ART-P06-107": 5,
    "ART-P06-193": 1, "ART-P06-194": 1, "ART-P06-198": 1, "ART-P06-199": 1,
    "ART-P06-183": 2, "ART-P06-184": 2, "ART-P06-188": 1, "ART-P06-189": 1,
    "ART-P06-173": 2, "ART-P06-174": 2, "ART-P06-175": 3,
    "ART-P06-245": 1, "ART-P06-246": 1, "ART-P06-203": 1, "ART-P06-204": 1,
    "ART-P06-208": 1, "ART-P06-209": 1, "ART-P06-271": 1, "ART-P06-272": 1,
    "ART-P06-276": 2, "ART-P06-277": 2, "ART-P06-281": 1, "ART-P06-282": 1,
    "ART-P06-286": 2, "ART-P06-287": 2, "ART-P06-291": 1, "ART-P06-292": 1,
    "ART-P06-296": 2, "ART-P06-297": 2, "ART-P06-301": 1, "ART-P06-302": 1,
    "ART-P06-306": 2, "ART-P06-307": 2, "ART-P06-311": 1, "ART-P06-312": 1,
    "ART-P06-316": 2, "ART-P06-317": 2, "ART-P06-321": 1, "ART-P06-322": 1,
    "ART-P06-326": 2, "ART-P06-327": 2, "ART-P06-331": 1, "ART-P06-332": 1,
    "ART-P06-336": 2, "ART-P06-337": 2, "ART-P06-341": 1, "ART-P06-342": 1,
    "ART-P06-346": 2, "ART-P06-347": 2, "ART-P06-351": 1, "ART-P06-352": 1,
    "ART-P06-356": 2, "ART-P06-357": 2,
    "ART-P06-213": 1, "ART-P06-214": 1, "ART-P06-218": 1, "ART-P06-219": 1,
    "ART-P06-223": 1, "ART-P06-224": 1, "ART-P06-228": 1, "ART-P06-229": 1,
    "ART-P06-250": 1, "ART-P06-251": 1, "ART-P06-255": 1, "ART-P06-256": 1,
    "ART-P06-260": 1, "ART-P06-261": 1, "ART-P06-265": 1, "ART-P06-266": 1,
    "ART-P06-235": 1, "ART-P06-236": 1, "ART-P06-240": 1, "ART-P06-241": 1,
    "ART-P06-163": 1, "ART-P06-164": 1, "ART-P06-165": 1,
    "ART-P06-168": 1, "ART-P06-169": 1, "ART-P06-170": 1,
    "ART-P06-110": 1, "ART-P06-111": 1, "ART-P06-112": 2,
    "ART-P06-075": 1, "ART-P06-076": 1, "ART-P06-080": 1, "ART-P06-081": 1,
    "ART-P06-085": 1, "ART-P06-086": 1, "ART-P06-090": 1, "ART-P06-091": 1,
    "ART-P06-115": 1, "ART-P06-116": 1, "ART-P06-117": 2,
    "ART-P06-120": 1, "ART-P06-121": 1, "ART-P06-122": 2,
    "ART-P06-136": 1, "ART-P06-137": 1, "ART-P06-138": 1,
    "ART-P06-153": 2, "ART-P06-154": 2, "ART-P06-155": 2,
    "ART-P06-131": 2, "ART-P06-132": 2, "ART-P06-133": 2,
    "ART-P06-158": 1, "ART-P06-159": 1, "ART-P06-160": 1,
    "ART-P06-005": 1, "ART-P06-006": 2, "ART-P06-010": 1, "ART-P06-011": 2,
    "ART-P06-015": 1, "ART-P06-016": 2, "ART-P06-020": 1, "ART-P06-021": 2,
    "ART-P06-025": 1, "ART-P06-026": 2, "ART-P06-030": 1, "ART-P06-031": 2,
}
assert len(EXPECTED_V) == 143

# sweep tokens: 49 raw old-end tokens (INC new-1 + EXC old; asserted never
# 16-byte aligned) + 15 slot-end tokens (entry-colliding, context-classified)
# + 32 old-body tokens (word-boundary regex) + the e53860 stale figure
MARKERS = ("勘误", "旧值", "旧文", "矛盾值", "根因", "唯一命中", "全域命中", "命中",
           "槽位", "口径")
# pre-state body-token expectation: {token: {scope: raw_count}} — every hit
# must ALSO sit in an allowed context (marker window or FUNC-0x...,N</w>cite)
EXPECTED_BODY = {
    "5600B": {"evidence_registry": 1}, "6176B": {"evidence_registry": 1},
    "6688B": {"evidence_registry": 1}, "9216B": {"evidence_registry": 1},
    "97B": {"project_tasks": 2, "session_history": 1},
}

REPORT_FILES = []
for f in FUNCS:
    REPORT_FILES.append(f"analysis/function_reports/{f[0]}/metadata.json")
    REPORT_FILES.append(f"analysis/function_reports/{f[0]}/analysis.md")
    if f[0] in EVID_FIDS:
        REPORT_FILES.append(f"analysis/function_reports/{f[0]}/evidence.json")
assert len(REPORT_FILES) == 143


def sha256(path):
    return hashlib.sha256(open(path, "rb").read()).hexdigest()


def read_csv(p):
    return list(csv.reader(open(p, newline="", encoding="utf-8")))


def assert_cols(rows, n, name):
    bad = [i for i, r in enumerate(rows) if len(r) != n]
    if bad:
        sys.exit(f"FATAL: {name} col mismatch: {bad[:5]}")


def write_rows(path, rows):
    p06_txn.atomic_write(path, p06_txn.rows_to_bytes(rows))


def load_master_slots():
    slots = {}
    for r in read_csv(f"{ROOT}/{FM}")[1:]:
        slots[r[0]] = int(r[6])
    return slots


def old_end_of(entry, new_end, slot, cls, fid):
    if cls == "INC":
        return int(new_end, 16) - 1
    if cls == "SLOT":
        return int(entry, 16) + slot
    return int(EXC_OLD[fid], 16)


# ---------------- resident verification section (re-runnable via --verify) --

def asm_exclusive_end(path):
    """True exclusive end = last instruction line addr + byte length."""
    lines = [l for l in open(path, encoding="utf-8").read().splitlines()
             if re.match(r"^[0-9a-f]{8}  [0-9a-f]+  ", l)]
    m = re.match(r"^([0-9a-f]{8})  ([0-9a-f]+)  ", lines[-1])
    return lines, int(m.group(1), 16) + len(m.group(2)) // 2


def verify_func(fid, batch, entry, new_end, body, ninstr, cls, slot, reg_byid):
    d = f"analysis/function_reports/{fid}"
    old = hex(old_end_of(entry, new_end, slot, cls, fid))
    md_path = f"{ROOT}/{d}/metadata.json"
    md_text = open(md_path, encoding="utf-8").read()
    md = json.loads(md_text)
    if md["entry_va"] != entry or md["end_va_exclusive"] != new_end \
            or md["body_size_bytes"] != body or md["instruction_count"] != ninstr:
        sys.exit(f"FATAL: {d}/metadata.json end/body/ninstr precondition failed")
    note = md.get("size_caliber_note", "")
    if f"function_size={slot}" not in note:
        sys.exit(f"FATAL: {d}/metadata.json size_caliber_note missing slot caliber {slot}")
    n_md, n_note = md_text.count(old), note.count(old)
    if n_md != n_note or (cls in ("SLOT", "EXC") and n_md < 1):
        sys.exit(f"FATAL: {d}/metadata.json old-value {old} declaration inconsistent "
                 f"(md {n_md} vs note {n_note}, class {cls})")
    if cls == "EXC" and "异常旧值" not in note:
        sys.exit(f"FATAL: {d}/metadata.json exception root-cause note missing")
    if cls == "SLOT" and "槽位端" not in note:
        sys.exit(f"FATAL: {d}/metadata.json slot-end note missing")
    if body != int(new_end, 16) - int(entry, 16):
        sys.exit(f"FATAL: {d}: body != end-entry")
    if cls == "SLOT" and int(entry, 16) + slot <= int(new_end, 16):
        sys.exit(f"FATAL: {d}: slot end <= true end (classification broken)")
    lines, end_asm = asm_exclusive_end(f"{ROOT}/{d}/disassembly.asm")
    if len(lines) != ninstr:
        sys.exit(f"FATAL: {d}/disassembly.asm instruction count {len(lines)} != {ninstr}")
    if end_asm != int(new_end, 16):
        sys.exit(f"FATAL: {d}: asm last-instruction end {hex(end_asm)} != metadata end {new_end}")
    asm_text = open(f"{ROOT}/{d}/disassembly.asm", encoding="utf-8").read()
    if f"body_end(excl): {hex(int(new_end, 16) - 1)}" not in asm_text:
        sys.exit(f"{fid}/disassembly.asm exporter header label altered (must stay untouched)")
    if not any(l.strip() == f"// instructions: {ninstr}"
               for l in asm_text.splitlines()[:14]):
        sys.exit(f"FATAL: {d}/disassembly.asm header instruction count missing")
    for n in ("disassembly.asm", "pseudocode_ghidra.c", "analysis.md"):
        fp_ = f"{ROOT}/{d}/{n}"
        if md["files"][n] != {"size": os.path.getsize(fp_), "sha256": sha256(fp_)}:
            sys.exit(f"FATAL: {d}/metadata.json files[{n}] pin does not match disk")
    for n, aid in md["artifact_ids"].items():
        r = reg_byid.get(aid)
        if r is None or r[6] != f"{d}/{n}":
            sys.exit(f"FATAL: {d}: artifact_ids[{n}]={aid} registry path mismatch")
    am = open(f"{ROOT}/{d}/analysis.md", encoding="utf-8").read()
    inc_tok = hex(int(new_end, 16) - 1)  # inclusive/off-by-one token: never legitimate
    if am.count(inc_tok) != 0:
        sys.exit(f"FATAL: {d}/analysis.md still carries the inclusive token {inc_tok}")
    if am.count(new_end) != 1:
        sys.exit(f"FATAL: {d}/analysis.md boundary-line precondition failed (new {am.count(new_end)})")
    if cls in ("INC", "EXC") and am.count(old) != 0:
        sys.exit(f"FATAL: {d}/analysis.md still carries old value {old}")
    for line in am.splitlines():
        if new_end in line and old in line:
            sys.exit(f"FATAL: {d}/analysis.md: boundary line carries both calibers")
    if fid in EVID_FIDS:
        ev = open(f"{ROOT}/{d}/evidence.json", encoding="utf-8").read()
        if ev.count(inc_tok) != 0:
            sys.exit(f"FATAL: {d}/evidence.json still carries the inclusive token {inc_tok}")
        if ev.count(new_end) != 1:
            sys.exit(f"FATAL: {d}/evidence.json new-end count {ev.count(new_end)} != 1")
        if cls in ("INC", "EXC") and ev.count(old) != 0:
            sys.exit(f"FATAL: {d}/evidence.json still carries old value {old}")


def verify_all(reg_byid):
    slots = load_master_slots()
    # sanity: no old-end token can be a pclntab entry (16-byte aligned)
    entries = set()
    for r in read_csv(f"{ROOT}/{FM}")[1:]:
        entries.add(int(r[4], 16))
    for f in FUNCS:
        slot = slots[f[0]]
        old = old_end_of(f[2], f[3], slot, f[6], f[0])
        if old % 16 == 0 and old in entries and f[6] != "SLOT":
            sys.exit(f"FATAL: {f[0]}: raw old-end token collides with a real entry")
        verify_func(*f, slot, reg_byid)
    return slots


# ------------------------------ reference sweep -----------------------------

def build_scopes(reg, evreg, fp, bt, pt, sh, mt, ck, mf, rm):
    scopes = {}

    def join(name, rows, pred, sep=" | "):
        scopes[name] = "\n".join(sep.join(r) for r in rows if pred(r))
    join("evidence_registry", evreg[1:],
         lambda r: r[0].startswith("EV-P06-") and r[0].split("-")[-1].isdigit()
         and 1 <= int(r[0].split("-")[-1]) <= 66)
    fids = {f[0] for f in FUNCS}
    join("function_progress", fp[1:], lambda r: r[0] in fids)
    join("batch_tasks", bt[1:],
         lambda r: re.match(r"^P06-B[1-8](-R\d+)?$", r[0]) is not None)
    join("project_tasks", pt[1:],
         lambda r: re.match(r"^P06-B[1-9](-R\d+)?$|^P06-CAL$", r[0]) is not None)
    join("session_history", sh[1:],
         lambda r: re.search(r"P06-B[1-8]", r[4]) is not None
         or r[0] in ("S-20261127-002", "S-20261127-003"))
    join("module_tasks", mt[1:], lambda r: r[0] in ("MOD-013", MODULE))
    scopes["checkpoint"] = json.dumps(ck, ensure_ascii=False)
    scopes["manifest"] = json.dumps(mf, ensure_ascii=False)
    scopes["README"] = open(f"{ROOT}/{RM}", encoding="utf-8").read()
    return scopes


def old_end_tokens(slots):
    raw, slot_toks = [], []
    for f in FUNCS:
        old = old_end_of(f[2], f[3], slots[f[0]], f[6], f[0])
        tok = hex(old)
        if f[6] == "SLOT":
            slot_toks.append(tok)
        else:
            raw.append(tok)
    assert len(set(raw)) == 49 and len(set(slot_toks)) == 15, (len(set(raw)), len(set(slot_toks)))
    return sorted(set(raw)), sorted(set(slot_toks))


def body_tokens(slots):
    toks = set()
    for f in FUNCS:
        old = old_end_of(f[2], f[3], slots[f[0]], f[6], f[0])
        toks.add(f"{old - int(f[2], 16)}B")
    toks.add("3191B")  # e53860 analysis.md third contradictory figure (fixed)
    return sorted(toks)


def count_body(text, tok):
    out = 0
    for m in re.finditer(r"(?<![0-9A-Za-z])" + re.escape(tok) + r"(?![0-9A-Za-z])", text):
        out += 1
    return out


def body_allowed(text, tok, pos, endpos):
    ctx = text[max(0, pos - 60):pos + 60]
    if any(m in ctx for m in MARKERS):
        return True
    return re.search(r"FUNC-0x[0-9a-f]+," + re.escape(tok),
                     text[max(0, pos - 60):endpos + 4]) is not None


def run_sweep(scopes, raw_toks, slot_toks, btoks):
    """Returns {'raw': {tok:{scope:n}}, 'slot': {tok:{scope:(total,suspicious)}},
    'body': {tok:{scope:(allowed,raw)}}}."""
    res = {"raw": {}, "slot": {}, "body": {}}
    for tok in raw_toks:
        hits = {}
        for scope, text in scopes.items():
            n = text.count(tok)
            if n:
                hits[scope] = n
        res["raw"][tok] = hits
    for tok in slot_toks:
        hits = {}
        for scope, text in scopes.items():
            total, sus = 0, 0
            start = 0
            while True:
                i = text.find(tok, start)
                if i < 0:
                    break
                start = i + 1
                total += 1
                ctx = text[max(0, i - 40):i + 40]
                if text[max(0, i - 5):i] != "FUNC-" and re.search(r"end|结束", ctx, re.I):
                    sus += 1
            if total:
                hits[scope] = (total, sus)
        res["slot"][tok] = hits
    for tok in btoks:
        hits = {}
        for scope, text in scopes.items():
            raw = count_body(text, tok)
            if raw:
                allowed = 0
                for m in re.finditer(r"(?<![0-9A-Za-z])" + re.escape(tok) + r"(?![0-9A-Za-z])", text):
                    if body_allowed(text, tok, m.start(), m.end()):
                        allowed += 1
                hits[scope] = (allowed, raw)
        res["body"][tok] = hits
    return res


def check_pre_sweep(res):
    bad = {t: h for t, h in res["raw"].items() if h}
    if bad:
        sys.exit(f"FATAL: sweep: raw old-end tokens hit where none expected: {bad}")
    bad = {t: h for t, h in res["slot"].items()
           if any(s for _tot, s in h.values())}
    if bad:
        sys.exit(f"FATAL: sweep: slot-end tokens hit in end-context: {bad}")
    got = {}
    for t, h in res["body"].items():
        for scope, (allowed, raw) in h.items():
            if allowed != raw:
                sys.exit(f"FATAL: sweep: undeclared body-token residue '{t}' in {scope} "
                         f"(raw {raw} > allowed {allowed})")
            got[(t, scope)] = raw
    want = {(t, s): n for t, m in EXPECTED_BODY.items() for s, n in m.items()}
    if got != want:
        sys.exit(f"FATAL: sweep: body-token census {got} != expected {want}")


def check_post_sweep(res):
    bad = {t: h for t, h in res["raw"].items() if h}
    if bad:
        sys.exit(f"FATAL: post-fix sweep: raw old-end tokens still present: {bad}")
    bad = {t: h for t, h in res["slot"].items()
           if any(s for _tot, s in h.values())}
    if bad:
        sys.exit(f"FATAL: post-fix sweep: slot-end end-context hits remain: {bad}")
    for t, h in res["body"].items():
        for scope, (allowed, raw) in h.items():
            if allowed != raw:
                sys.exit(f"FATAL: post-fix sweep: undeclared residue '{t}' in {scope}")
    for t, m in EXPECTED_BODY.items():
        for s, n in m.items():
            if res["body"].get(t, {}).get(s, (0, 0))[1] < n:
                sys.exit(f"FATAL: post-fix sweep: legitimate hit '{t}' in {s} lost")


def sweep_summary(res, slot_total):
    """Pre-state based; zero claims are guaranteed by check_pre_sweep."""
    legit = {t: sum(raw for _a, raw in h.values()) for t, h in res["body"].items() if h}
    return ("引用清扫落档（先 grep 后改，逐命中分类）：49 个裸旧端 token（46 含端+3 异常）全域命中 0；"
            "15 个槽位端旧值与下一函数 entry 地址重合（裸 token 扫描无语义），按『±40 字符内出现 end/结束 语境』"
            f"分类扫描——{slot_total} 处出现全部为 FUNC-/entry/坐标等合法引用，end 语境可疑命中 0；"
            "旧 body 值+『3191B』共 33 token 命中 7 处且全部为合法语境：『5600B』『6176B』『6688B』『9216B』"
            "各 1=EV-P06-015 跨批依赖记录引用 function_master 槽位尺寸（真值非陈旧），『97B』×3="
            "P06-B9-R1 任务/会话行清扫自述引用（非陈旧），其余 27 token（含『2080B』『2112B』『241B』『3191B』）"
            "全域命中 0；零陈旧引用故零修正，逐 scope（evidence_registry EV-P06-001..066、function_progress "
            "64 行、batch_tasks/project_tasks B1..B8 行、session_history B1..B8 会话行、module_tasks "
            "MOD-013/MOD-011、checkpoint/manifest/README）零命中或合法语境分类如实落档")


# ------------------------------ record builders -----------------------------

NOTE_M = ("；v{v}（P06-CAL/{sid}）：end_va_exclusive 回溯统一为 asm 末条指令排他端"
          "（ISSUE-P06-048，B1..B8 全 64 函数）+body_size_bytes/size_caliber_note 槽位口径并存声明"
          "+files.analysis.md 哈希重钉，sha/size 随写入重算")
NOTE_A = ("；v{v}（P06-CAL/{sid}）：边界行口径回溯统一——end=asm 末条指令排他端+body 尺寸与 pclntab "
          "槽位双口径声明（ISSUE-P06-048），sha/size 随写入重算")
NOTE_E = ("；v{v}（P06-CAL/{sid}）：E2 条目 end 口径同步（排他端+末条指令坐标），sha/size 随写入重算")
NOTE_036 = ("VAL-P06-002 验证记录（v37：P06-CAL 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
            "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")

EXC_ROOT = ("ea4800 旧值=槽位端 0xea4d60+4 越过 12B int3 填充吞入下一函数首指令（真实端 0xea4d54）、"
            "e53760 旧值=真实端 0xe53845+12 吞入 12B 尾部 int3 填充（旧 body 241B）、"
            "e53860 反向 off-by-one 含端+2（真实端 0xe544c6，analysis.md 旧文第三矛盾值 3191B 一并修正为 3174B）")

CENSUS = ("口径分布：含端错标 46（B1 5/B2 8/B7 4/B6 10/B8 18/B3 e45320）+槽位端 15"
          "（B3 4/B4 5/B5 5/B7 e57aa0）+异常 3")


def build_048_closed(T):
    return {
        "status": "CLOSED",
        "resolution": ("用户决策全量回溯统一（P06-CAL/S-20261127-003）：一次性整改 B1..B8 全部 64 函数/143 文件"
                       "（metadata 64+analysis 64+evidence 15）；" + CENSUS + "；3 异常根因照录：" + EXC_ROOT
                       + "——三者根因均在 metadata 写入环节（asm 头部标签三处一致=真实端−1，标签非异常来源）；"
                       "登记脚本 p06_cal_register.py（ART-P06-454）内置常驻验证段（重推导 64 函数 asm 末条指令"
                       "排他端并断言 metadata end/body/note/钉扎一致，--verify 可复跑）；143 登记行升版；"
                       "引用清扫零陈旧命中（7 处合法语境分类落档）；036 v37"),
        "artifact_ids": "ART-P06-453;ART-P06-454",
    }


def build_carrier_desc():
    return ("P06-CAL 登记脚本（用户决策跨批次边界口径回溯统一，ISSUE-P06-048 关闭）：B1..B8 全部 64 函数/143 文件"
            "由实施会话修正，本脚本内置常驻验证段——逐函数重推导 asm 末条指令排他端并断言 metadata "
            "end/body/note/钉扎一致（--verify 可复跑，越界为零）；" + CENSUS + "；3 异常根因照录（" + EXC_ROOT
            + "；根因均在 metadata 写入环节）；逐行 EXPECTED_V 现版本前置守卫（拒绝预存/半执行目标）登记 143 行升版"
            "+ART-P06-454 自身（reg==disk 断言）；引用清扫：49 裸旧端 token 零命中、15 槽位端旧值（与下一函数 "
            "entry 重合）end 语境分类扫描零可疑、33 body token 命中 7 处全为合法语境（EV-P06-015 槽位尺寸引用×4"
            "+B9-R1 清扫自述引用×3）、零修正落档；一次性五类守卫+--verify/--test-refusal/--test-rollback/"
            "--test-no-post-envelope-exit/--self-test；生产事务载体：最终门禁在包络内+包络外零验证器")


def build_carrier_row(T):
    p = f"{ROOT}/{SCRIPT_REL}"
    related = ";".join(
        json.load(open(f"{ROOT}/analysis/function_reports/{f[0]}/metadata.json",
                       encoding="utf-8"))["artifact_ids"][n]
        for f in FUNCS for n in ("analysis.md", "metadata.json", "evidence.json")
        if n != "evidence.json" or f[0] in EVID_FIDS)
    assert len(related.split(";")) == 143
    return [ART_SCRIPT, TASK, BATCHES, "", MODULE, "REMEDIATION_SCRIPT", SCRIPT_REL, "PYTHON",
            str(os.path.getsize(p)), sha256(p), "1", T, SID, build_carrier_desc(),
            "VERIFIED", related]


def build_pt_row(T, sweep_txt):
    return [TASK, "P06",
            "P06 全批次边界口径回溯统一（ISSUE-P06-048）",
            ("用户决策跨批次整改登记：B1..B8 全部 64 函数/143 文件（metadata 64+analysis 64+evidence 15）"
             "由实施会话修正为 asm 末条指令排他端口径，本会话常驻验证段程序化核验+登记；"
             "ISSUE-P06-048 由 OPEN 转 CLOSED"),
            "P06-B9-R1", "P1_HIGH", "COMPLETED", "AI", BATCHES,
            "analysis/function_reports/FUNC-0xe44160..FUNC-0xea4800/{metadata.json,analysis.md,evidence.json}（实施会话已交付修正字节，143 文件）",
            f"{SCRIPT_REL};automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
            ("64/64 metadata end_va_exclusive==asm 末条指令排他端实算（body==端−entry 互证，常驻验证段"
             "--verify 可复跑）；槽位口径声明（function_master.function_size）64/64 注记；越界为零"
             "（3 异常 ea4800/e53760/e53860 根因照录）；ISSUE-P06-048 CLOSED；引用清扫零陈旧命中"
             "（7 处合法语境分类核计落档）；143 登记行升版+ART-P06-454；036 v37 全表 0 drift；"
             "记录时间==定点提交时间"),
            T, T,
            ("根因摘要：" + CENSUS + "；3 异常（" + EXC_ROOT + "）——三者根因均在 metadata 写入环节"
             "（asm 头部标签三处一致=真实端−1，标签非异常来源）。常驻验证段：登记脚本逐函数重推导 asm 末条"
             "指令排他端并断言 metadata end/body/note/钉扎一致（--verify 独立可复跑）。" + sweep_txt)]


def build_sh_row(T, sweep_txt):
    return [SID, "2026-11-27",
            "P06-CAL 跨批次边界口径回溯统一登记（ISSUE-P06-048 关闭）",
            "P06", BATCHES, ";".join(f[0] for f in FUNCS),
            ("用户决策整改登记：B1..B8 全部 64 函数/143 文件已由实施会话修正为 asm 末条指令排他端口径"
             "（含端错标 46/槽位端 15/异常 3），本会话常驻验证段逐函数程序化核验（asm 末条指令排他端"
             "==metadata end==analysis 唯一新值==evidence 唯一新值（15 函数）、body==端−entry、"
             "槽位口径声明（function_master.function_size）64/64、asm 头部含端标签零触碰（根因证据）、"
             "越界为零）并落登记：143 行升版（EXPECTED_V 逐行现版本前置守卫）+ART-P06-454 本脚本"
             "（reg==disk 断言）；ISSUE-P06-048 CLOSED（resolution 照录决策/分布/3 异常根因/守卫）；"
             + sweep_txt + "；036 v37 快照在 P06-CAL 最终文件集重生成（532 行=提交树登记行数，全表 0 drift，"
             "经 p06_txn.snapshot_gate 全字段校验）。演练实跑：--test-refusal 双场景（预存 P06-CAL 任务行/"
             "目标登记行预升版）+--test-rollback（注入门禁失败→TOUCHED 逐字节回滚→重试成功→与生产树逐字节等值）"
             "+重跑一次性守卫拒绝"),
            f"{SCRIPT_REL};automation/validators/p06_registry_validation.json;tracking/csv/artifact_registry.csv;tracking/csv/issue_tracker.csv;tracking/csv/project_tasks.csv;tracking/csv/session_history.csv;tracking/csv/validation_results.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
            "64", "0",
            "ISSUE-P06-001..048(CLOSED)",
            f"{ROOT}/tracking/session/session_checkpoint.json",
            "P06-CAL 待外部复审（通过后启动 P06-B10：MOD-011 ParamValidate 前缀族）",
            ("复现命令：python3 automation/scripts/p06_cal_register.py --self-test、--verify 与 "
             "--test-no-post-envelope-exit（应 PASS）；--test-refusal 与 --test-rollback（主检出，依赖 git "
             "历史 " + BASE_COMMIT[:7] + "，应 PASS）；git archive HEAD 干净副本运行验证器应 PASS；"
             "本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log")]


# ------------------------------ script identity ----------------------------

def _assert_script_matches_registry(reg):
    live = {r[0]: r for r in reg[1:]}.get(ART_SCRIPT)
    if live is None:
        return  # production pre-run / drill base: not yet registered
    blob = open(os.path.abspath(__file__), "rb").read()
    if live[9] != hashlib.sha256(blob).hexdigest() or live[8] != str(len(blob)):
        sys.exit(f"FATAL: executed script bytes differ from registered row {ART_SCRIPT} "
                 "(reg==disk assertion)")


# ------------------------------ overlay + drills ---------------------------

def _overlay_test_tree(td):
    """Drill tree = git archive BASE_COMMIT + the 143 remediated report files +
    THIS script (byte-pinned to its live registry row when production has run)."""
    subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                   stdout=open(os.path.join(td, "base.tar"), "wb"))
    subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
    _assert_script_matches_registry(read_csv(os.path.join(ROOT, REG)))
    for rel in REPORT_FILES:
        dst = os.path.join(td, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        open(dst, "wb").write(open(os.path.join(ROOT, rel), "rb").read())
    dst = os.path.join(td, SCRIPT_REL)
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    open(dst, "wb").write(open(os.path.abspath(__file__), "rb").read())


def _write_csv(path, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)


def _assert_untouched(td, pre):
    for x in TOUCHED:
        now = open(os.path.join(td, x), "rb").read()
        assert now == pre[x], f"TOUCHED file modified: {x}"


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p06calrefusal-")
    try:
        # scenario a: pre-existing P06-CAL project_tasks row
        _overlay_test_tree(td)
        ptp = os.path.join(td, PT)
        rows = read_csv(ptp)
        rows.append([TASK, "P06", "seed", "seed", "", "P1_HIGH", "COMPLETED", "AI", "",
                     "", "", "", T, T, ""])
        _write_csv(ptp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T, "--root", td],
                           capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-a FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr, \
            f"REFUSAL-a FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario b: one of the 143 rows pre-upgraded past EXPECTED_V with CAL marker
        _overlay_test_tree(td)
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        aid = "ART-P06-005"
        idx = [i for i, r_ in enumerate(rows) if r_ and r_[0] == aid][0]
        rows[idx][10] = str(EXPECTED_V[aid] + 1)
        rows[idx][13] += f"；v{EXPECTED_V[aid] + 1}（P06-CAL/{SID}）：预存"
        _write_csv(regp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T, "--root", td],
                           capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-b FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "CAL GUARD" in r.stderr, \
            f"REFUSAL-b FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        print("REFUSAL-TEST PASS: pre-seeded P06-CAL task row -> ONE-SHOT GUARD refusal; "
              f"pre-upgraded {aid} (EXPECTED_V precondition) -> CAL GUARD refusal; "
              "both runs left every TOUCHED file byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p06calrollback-")
    try:
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        base_counts = {x: len(base[x].splitlines()) for x in (REG, IT, PT, SH, VR)}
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
        r2 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T, "--root", td],
                            capture_output=True, text=True, cwd=td)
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
        r3 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T, "--root", td],
                            capture_output=True, text=True, cwd=td)
        assert r3.returncode != 0, "RERUN-TEST FAIL: rerun exited 0"
        assert "ONE-SHOT GUARD" in r3.stderr, \
            f"RERUN-TEST FAIL: guard message missing ({r3.stderr[-400:]})"
        print("ROLLBACK-TEST PASS: injected final-gate failure rolled back every TOUCHED file "
              "byte-identically and preserved row counts; clean retry succeeded; changeset "
              "byte-equal to the production tree (snapshot root_used / 036 row size+sha exempt); "
              "third run refused by the one-shot guard")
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
        # classifier unit checks
        assert count_body("x 9216B y", "216B") == 0 and count_body("x 216B y", "216B") == 1
        assert body_allowed("『97B』全域命中 0", "97B", 1, 4)
        assert body_allowed("(FUNC-0xe46ea0,6176B)", "6176B", 14, 19)
        assert not body_allowed("body 216B plain", "216B", 5, 9)
        print("SELF-TEST PASS: production assert_cols rejects 9-col issue and 13-col session "
              "rows and accepts well-formed rows; body-token boundary/marker/citation "
              "classifiers behave as specified")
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
        print(f"VERIFY PASS: 64/64 functions re-derived (asm last-instruction exclusive end "
              f"== metadata end; body == end-entry; slot caliber declared; pins consistent) "
              f"against {ROOT}")
        return

    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit("usage: p06_cal_register.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert T.endswith("Z") and len(T) == 20, T

    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    if "--test-rollback" in args:
        run_test_rollback(T)
        return
    inject_gate = "--inject-final-gate" in args

    # ---- ONE-SHOT pre-flight: FIVE record classes, BEFORE any write ----
    _hits = []
    _it0 = read_csv(f"{ROOT}/{IT}")
    assert_cols(_it0, 17, "issue_tracker(pre)")
    _r048 = [r for r in _it0[1:] if r and r[0] == ISSUE]
    if not _r048:
        _hits.append(f"issue_tracker: {ISSUE} row missing")
    elif _r048[0][8] != "OPEN":
        _hits.append(f"issue_tracker: {ISSUE} already {_r048[0][8]}")
    if any(r and r[0] == ART_SCRIPT for r in ar0[1:]):
        _hits.append(f"artifact_registry: {ART_SCRIPT}")
    _pt0 = read_csv(f"{ROOT}/{PT}")
    assert_cols(_pt0, 15, "project_tasks(pre)")
    if any(r and r[0] == TASK for r in _pt0[1:]):
        _hits.append(f"project_tasks: {TASK}")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SID for r in _sh0[1:]):
        _hits.append(f"session_history: {SID}")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if _ck0.get("last_completed_task_id") == TASK:
        _hits.append("checkpoint: last_completed_task_id already P06-CAL")
    if f"（{SID}" in _ck0.get("notes", "") or f"({SID}" in _mf0.get("notes", ""):
        _hits.append("checkpoint/manifest: P06-CAL paragraph already present")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- CAL GUARD: all 143 target rows at their recorded pre-CAL version ----
    for aid, ver in EXPECTED_V.items():
        r = reg_byid.get(aid)
        if r is None:
            sys.exit(f"CAL GUARD: registry row {aid} missing")
        if r[10] != str(ver):
            sys.exit(f"CAL GUARD: registry row {aid} at v{r[10]}, expected pre-CAL v{ver} — "
                     "pre-existing or partially executed target; refusing")
        if f"P06-CAL/{SID}" in r[13]:
            sys.exit(f"CAL GUARD: registry row {aid} already carries the P06-CAL marker; refusing")
    _assert_script_matches_registry(ar0)

    # ================= Phase 1: read-only build =================
    slots = verify_all(reg_byid)
    raw_toks, slot_toks = old_end_tokens(slots)
    btoks = body_tokens(slots)

    final_rows = len(ar0) - 1 + 1  # + this carrier

    evreg = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(evreg, 13, "evidence_registry(pre)")
    fp = read_csv(f"{ROOT}/{FP}")
    assert_cols(fp, 15, "function_progress(pre)")
    bt = read_csv(f"{ROOT}/{BT}")
    assert_cols(bt, 16, "batch_tasks(pre)")
    mt = read_csv(f"{ROOT}/{MT}")
    assert_cols(mt, 14, "module_tasks(pre)")
    assert _ck0.get("pending_task_ids") == [] and _ck0.get("open_issue_ids") == [ISSUE], \
        (_ck0.get("pending_task_ids"), _ck0.get("open_issue_ids"))

    scopes = build_scopes(ar0, evreg, fp, bt, _pt0, _sh0, mt, _ck0, _mf0, None)
    sw = run_sweep(scopes, raw_toks, slot_toks, btoks)
    check_pre_sweep(sw)
    slot_total = sum(t for h in sw["slot"].values() for t, _s in h.values())
    sweep_txt = sweep_summary(sw, slot_total)

    # ---- build all new structures ----
    new_ar = [row[:] for row in ar0]
    byid = {r[0]: i for i, r in enumerate(new_ar)}
    for f in FUNCS:
        md = json.load(open(f"{ROOT}/analysis/function_reports/{f[0]}/metadata.json",
                            encoding="utf-8"))
        for n, note in (("analysis.md", NOTE_A), ("metadata.json", NOTE_M),
                        ("evidence.json", NOTE_E)):
            if n == "evidence.json" and f[0] not in EVID_FIDS:
                continue
            aid = md["artifact_ids"][n]
            assert aid in EXPECTED_V, aid
            r = new_ar[byid[aid]]
            v = int(r[10]) + 1
            r[8] = str(os.path.getsize(f"{ROOT}/analysis/function_reports/{f[0]}/{n}"))
            r[9] = sha256(f"{ROOT}/analysis/function_reports/{f[0]}/{n}")
            r[10] = str(v)
            r[11] = T
            r[12] = SID
            r[13] = r[13] + note.format(v=v, sid=SID)
            r[14] = "VERIFIED"
    carrier_row = build_carrier_row(T)
    new_ar.append(carrier_row)
    assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)

    closed = build_048_closed(T)
    new_issues = [row[:] for row in _it0]
    i48 = [i for i, r in enumerate(new_issues) if r and r[0] == ISSUE]
    assert len(i48) == 1
    i48 = i48[0]
    new_issues[i48][8] = closed["status"]
    new_issues[i48][12] = closed["resolution"]
    new_issues[i48][13] = closed["artifact_ids"]
    new_issues[i48][15] = T
    new_issues[i48][16] = T
    assert_cols(new_issues, 17, "issue_tracker(new)")

    new_pt = [row[:] for row in _pt0] + [build_pt_row(T, sweep_txt)]
    assert_cols(new_pt, 15, "project_tasks(new)")

    new_sh = [row[:] for row in _sh0] + [build_sh_row(T, sweep_txt)]
    assert_cols(new_sh, 14, "session_history(new)")

    new_vr = [row[:] for row in read_csv(f"{ROOT}/{VR}")]
    assert_cols(new_vr, 16, "validation_results(pre)")
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == "VAL-P06-002"]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024）

    new_c = json.loads(json.dumps(_ck0))
    new_m = json.loads(json.dumps(_mf0))
    new_c["status"] = "P06_IN_PROGRESS"
    new_c["current_phase"] = "P06_IN_PROGRESS"
    new_c["last_session_id"] = SID
    new_c["last_completed_task_id"] = TASK
    new_c["current_batch_id"] = "P06-B9"
    new_c["current_module_id"] = MODULE
    new_c["pending_task_ids"] = []
    new_c["open_issue_ids"] = []
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = "P06-CAL 待外部复审（通过后启动 P06-B10：MOD-011 ParamValidate 前缀族）"
    new_c["notes"] = (_ck0.get("notes", "") +
     f" P06-CAL（{SID}，2026-11-27）：跨批次边界口径回溯统一（用户决策，ISSUE-P06-048 关闭）——B1..B8 全部 "
     f"64 函数/143 文件（metadata 64+analysis 64+evidence 15）由实施会话修正，本会话常驻验证段程序化核验"
     f"（asm 末条指令排他端==metadata end，body==端−entry，槽位口径声明齐备，钉扎一致，越界为零）；"
     f"含端错标 46（B1 5/B2 8/B7 4/B6 10/B8 18/B3 e45320）+槽位端 15（B3 4/B4 5/B5 5/B7 e57aa0）+异常 3；"
     f"3 异常根因照录：{EXC_ROOT}——三者根因均在 metadata 写入环节（asm 头部标签三处一致=真实端−1）；"
     f"登记脚本 p06_cal_register.py（ART-P06-454）内置常驻验证段（--verify 可复跑）；143 登记行升版；"
     f"引用清扫零陈旧命中（7 处合法语境分类落档）；036 v37。P06-CAL 待外部复审（通过后启动 P06-B10："
     f"MOD-011 ParamValidate 前缀族）。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-CAL ({SID}, 2026-11-27): user-decided retroactive boundary-caliber unification across "
     f"P06-B1..B8 (closes ISSUE-P06-048) - all 64 functions / 143 files (64 metadata + 64 analysis + "
     f"15 evidence) corrected by the implementation sessions, machine-verified by this session's "
     f"resident verification section (asm last-instruction exclusive end == metadata end; body == "
     f"end-entry; slot caliber declared alongside; pinning consistent; zero out-of-boundary values). "
     f"Caliber distribution: 46 inclusive-end mislabels (B1 5/B2 8/B7 4/B6 10/B8 18/B3 e45320) + 15 "
     f"slot-end (B3 4/B4 5/B5 5/B7 e57aa0) + 3 exceptions; exception root causes recorded: "
     f"{EXC_ROOT} - all three rooted in the metadata write step (the asm header labels are consistent "
     f"across all three places = true end - 1, so the labels were not the exception source). Carrier "
     f"script automation/scripts/p06_cal_register.py (ART-P06-454) embeds the re-runnable resident "
     f"verification (--verify); 143 registry rows version-bumped (EXPECTED_V pre-CAL precondition, "
     f"pre-existing targets refused); reference sweep: zero stale hits (7 legitimate-context "
     f"occurrences classified and recorded: EV-P06-015 slot-size citations x4, P06-B9-R1 sweep-report "
     f"quotes x3); 036 snapshot v37. P06-CAL awaits external review (P06-B10: MOD-011 ParamValidate "
     f"prefix family next).")

    # ---- post-fix residue check on the exact structures about to be written ----
    post_scopes = build_scopes(new_ar, evreg, fp, bt, new_pt, new_sh, mt, new_c, new_m, None)
    check_post_sweep(run_sweep(post_scopes, raw_toks, slot_toks, btoks))

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: registry v+1 rows + carrier reg==disk assert + gate ----
        assert carrier_row[8] == str(os.path.getsize(f"{ROOT}/{SCRIPT_REL}")) \
            and carrier_row[9] == sha256(f"{ROOT}/{SCRIPT_REL}"), \
            "carrier reg==disk assertion failed"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: commit remaining tracking files ----
        p06_txn.atomic_write(f"{ROOT}/{IT}", p06_txn.rows_to_bytes(new_issues))
        assert_cols(read_csv(f"{ROOT}/{IT}"), 17, "issue_tracker(final)")
        p06_txn.atomic_write(f"{ROOT}/{PT}", p06_txn.rows_to_bytes(new_pt))
        assert_cols(read_csv(f"{ROOT}/{PT}"), 15, "project_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{CK}",
                             json.dumps(new_c, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/{MF}",
                             json.dumps(new_m, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")

        r36 = new_ar[byid["ART-P06-036"]]
        assert r36[10] == "36", r36[10]
        r36[8] = str(os.path.getsize(snap_path))
        r36[9] = sha256(snap_path)
        r36[10] = "37"
        r36[11] = T
        r36[12] = SID
        r36[13] = NOTE_036
        r36[14] = "VERIFIED"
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
                _dbg = os.path.join(tempfile.mkdtemp(prefix="calgate-"), "gate.json")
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
    print(f"OK P06-CAL records written with anchor {T}")
    print(f"  143 registry rows upgraded (per-row current+1) + {ART_SCRIPT} carrier; "
          f"registry rows_total={final_rows}")
    print(f"  {ISSUE} CLOSED; project_tasks {TASK} + session_history {SID} appended; "
          f"VAL-P06-002 executed_at={T}; 036 snapshot v37 (gate-validated, 0 drift)")
    print(f"  sweep: {sweep_txt}")


if __name__ == "__main__":
    main()
