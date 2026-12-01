#!/usr/bin/env python3
"""P06-B20-R1 registration: the external review of B20 (commit deb7fd3)
REJECTED the batch with two findings, and this script closes BOTH in ONE
transactional envelope. Finding (1) 证据数值自相矛盾 — FUNC-0xd1cca0/
evidence.json's boundary-evidence entry carried body 323B / 填充 37B while the
ASM/analysis.md/metadata truth is 139B/21B (a wrong evidence NUMERIC
CONCLUSION that no pre-R1 check could see: the metadata itself was correct,
only the evidence claim text contradicted it). Finding (2) 校验器缺口 — the
b20 carrier's check_deliverables()/verify_all() never cross-checked the
evidence numeric conclusions against the ASM/metadata/function_master plane,
so wrong evidence numbers passed every verification. The main session
already completed the FILE-plane remediation for finding (1) (14 d-group
evidence.json files' boundary-entry numbers corrected: the ±1 wrong values +
d40c00 4947->2898 + d2b9c0 1803->1810 + d1cca0 323->139 etc.; the registered
EV rows were checked and carry zero stale values) and the systematic
batch-wide numeric consistency sweep returned NONE; the remediated files are
on disk but their ART rows still pin the OLD v1 bytes (the bare validator
drift set is exactly those 14 rows). THIS script pins and registers that
file plane AND closes finding (2) by registering the enhanced carrier.

THE CARRIER EDITS ON DISK (bytes pinned, asserted before any write; the edit
scope is authorized by the remediation-(2) plus the B19-R2/R3 established
state-pin maintenance convention — registration logic, the scanner section
and the registered template texts untouched):
  A. the EVIDENCE NUMERIC-CONSISTENCY layer (外审整改②): a new
     evidence_num_findings() parses EVERY claim of ALL 100 delivered
     evidence.json files, extracts the three boundary-number tokens (「body
     NB」/「槽位 SB」/「填充 PB」) and asserts each extracted number against
     the authoritative plane — body == metadata.body_size_bytes (== the
     funcs_full.tsv last-instruction derived end − entry), 槽位 ==
     function_master.function_size, 填充 == slot − body; a function whose
     evidence carries no body token is itself a finding. Wired into BOTH
     check_deliverables() (problems list — the production refusal class)
     and verify_all() (--verify prints the explicit scope line "EVID-NUM
     CHECK: scope = 100 evidence files × numeric claims vs
     metadata+function_master" and the result; any mismatch is a non-zero
     exit);
  B. the carrier self-test gains the unit-level negative drill (证据数值
     校验-单元级): the live checker over the real tree must find ZERO
     findings, and runtime-injected wrong numbers into an ISOLATED copy (the
     reviewed 323B body defect value, a 37B padding mutant, a 999B slot
     mutant) are detected and rejected; --test-verify-scan gains tier-2
     shape (2d) — the reviewed wrong body number injected into the clone's
     copy of FUNC-0xd1cca0/evidence.json, the clone's own script launched as
     a SUBPROCESS with --verify must EXIT NON-ZERO with EVID-NUM CHECK FAIL
     naming the file, the injected value and the expected 139, with the
     de-injected same-clone end-to-end positive control (完整 --verify 端到
     端); the test output labels the two levels separately;
  C. run_verify's three state pins advance to the R1 TERMINAL state (036
     version 58 -> 59, FINAL_ROWS 3893 -> 3894, registry tail
     ART-P06-3815 -> ART-P06-3816, with the B20 carrier row ART-P06-3815
     pinned at v2 and the R1 self row pinned at v1, both at
     S-20261201-003): the function self-describes as post-state read-only
     verification (re-runnable) so its pins must point at the currently
     registered terminal state (the B19-R2/R3 maintenance convention); the
     coupled mechanically-dependent expectations follow the pins (the same
     edit class B19-R3 edit C made): run_test_verify_scan tier 2c's
     pre-registration stop is now the R1-pin 036-version check ("VERIFY
     FAIL: 036 version 58 != 59") and tier 2b is unconditional (the batch's
     EV rows exist, so the scan layer is the rejecting plane in both
     states); run_test_rollback's in-tree --verify expectation is the
     documented state advance in both its modes; the docstrings and PASS
     lines were updated in step so the claimed state stays the executed
     state;
     On-disk: 254340 B / sha256 1da2882e8db3dde88b92952b8087a83e4fd42366e
     ea7a697ec637a1f0031c4ef (asserted == the constant pin).
  D. py_compile clean.

Registration plane (exactly what this script writes; TOUCHED = [REG, SNAP,
VR, SH, CK, MF] — issue_tracker, function_progress, evidence_registry,
module_tasks/batch_tasks/project_tasks are NOT touched):
  - artifact_registry.csv: the FOURTEEN FUNCTION_EVIDENCE rows (row numbers
    located by file_path: ART-P06-3319 FUNC-0xd1cca0 / 3424 FUNC-0xd2b8a0 /
    3429 FUNC-0xd2b9c0 / 3474 FUNC-0xd40ae0 / 3479 FUNC-0xd40c00 / 3519
    FUNC-0xd44240 / 3524 FUNC-0xd442a0 / 3779 FUNC-0xe2b3e0 / 3784
    FUNC-0xe2b5a0 / 3794 FUNC-0xe438e0 / 3799 FUNC-0xe43a00 / 3804
    FUNC-0xea2ce0 / 3809 FUNC-0xea2da0 / 3814 FUNC-0xea37e0) upgraded IN
    PLACE v1 -> v2 per the 2438/v-note append precedent (size/sha recomputed
    from the corrected disk bytes and asserted == the embedded pins; the
    description gains, verbatim: "；v2（P06-B20-R1/S-20261201-003 外审整改
    ①）：边界证据条目数值勘误（body/填充按 metadata/ASM/冻结指令库一致化），
    sha/size 随写入重算"; created_at/created_by move to THIS session's
    anchor; verification_status stays VERIFIED; every other column verbatim)
    — plus the carrier row ART-P06-3815 upgraded IN PLACE v1 -> v2 (the
    remediation-(2) enhanced carrier, same append shape with the 整改②
    sentence) — plus the self-registration row ART-P06-3816 (REMEDIATION_
    SCRIPT per the 1894/1996/2439/2832/2833/3055/3312/3313/3314 precedent,
    sha/size == this script's own bytes, tail verified ART-P06-3815 with
    3816 free before hard-coding);
  - 036 (ART-P06-036) snapshot row v58 -> v59: the validation snapshot is
    regenerated over the final file set (3894 rows = 3893 + 1 self row,
    0 drift) via the bare validator --json-out + p06_txn.snapshot_gate, then
    the 036 row is re-pinned; ART-P02-002 untouched (function_progress is
    zero-touched this round);
  - validation_results.csv: VAL-P06-002 single row follows the v59 snapshot
    (executed_at := anchor, notes gain "；executed_at 跟随 v59 快照
    （B20-R1）" — the ISSUE-P06-024 single-row follow policy; the v58(B20)
    and earlier follow markers are history and stay; VAL-P03-002 stays the
    single 2026-11-30T04:35:34Z row);
  - session_history.csv: +1 row S-20261201-003 (14 columns, the R-round
    shape: zero functions touched; S-20261201-003 verified free);
  - session_checkpoint.json: last_completed_task_id=P06-B20-R1,
    last_session_id=S-20261201-003, current_batch_id stays P06-B20 (the
    B13-R1 R-round convention), current_module_id/open_issue_ids/pending/
    blocked/status/current_phase unchanged, last_checkpoint_time := anchor,
    notes gain the Chinese R1 paragraph, next_session_plan := the B20-R1
    plan;
  - config/project_manifest.json: notes gain the English R1 paragraph
    (status untouched);
  - issue_tracker.csv: ZERO touch (103 rows); the ISSUE-P06-061 row's gate
    sentence, OPEN status and created_at == updated_at are asserted
    READ-ONLY (as are the 056 B18 / 060 B19 gate sentences).

The carrier --verify gate: run_verify now pins the R1 terminal state, so
after THIS registration the main-checkout carrier --verify is genuinely
green — L1+L2 over 100 functions, the R1 evidence numeric-consistency layer
executed with 0 mismatch, the §12 writing-plane scan, the stale-caliber
plane, the v59/3894/3816 pins, the bare validator — and the R1 script's own
--verify runs that full carrier surface as one of its gates. Pre-R1 the
carrier --verify reports the documented state-advance failure ("VERIFY FAIL:
036 version 58 != 59"). (Pre-registration, the carrier's own
--test-refusal/--test-rollback cannot run — their R16 overlay check requires
executed carrier bytes == registered row bytes, which only holds again after
this registration; that is the R1/R2-documented structural consequence.)

Explicitly NOT done here: the deliverable CONTENT (the 14 evidence.json
files were already remediated by the main session — this script only asserts
the disk bytes == the embedded pins and runs the new numeric check over the
real tree); no function-plane work of any kind (R-round = zero functions; NO
L1/L2 rel32 re-verification by this script, NO p03_validate_classification
.py); function_progress / evidence_registry / module_tasks / batch_tasks /
project_tasks / issue_tracker / strings_census.txt / .gitignore
byte-untouched; ART-P02-002 untouched; no git commit (main session).
Existing ISSUE-P06-050/051/052/055/056/057/058/059/060/061 all stay OPEN.

Discipline (P06-B13-R1..B19-R3 lineage): ONE-SHOT guard over the
registration-plane record classes BEFORE any write; full pre-write
precondition block (checkpoint pinned at the P06-B20/S-20261201-002 state
with the B20 plan and the ten-issue open list and current_batch_id=P06-B20;
registry 3893 rows tail ART-P06-3815; the carrier row and all 14 evidence
rows at their exact pinned v1 states with the OLD sha/size pins while the
disk bytes sit at the NEW pins; snapshot v58 PASS 0-drift with executed_at
== 036 created_at == the B20 anchor; VAL-P06-002 coupled to the snapshot
with the v58 follow marker and no R1 marker; issue plane at the post-B20
state; overlay pins 035/046; the b19-r3 script row 3314 reg==disk; bare-
validator drift set EXACTLY the 15 target rows); ONE transactional envelope
(the snapshot gate INSIDE; the final gate the sole success confirmation
INSIDE; BaseException rollback restores pre-run bytes of every touched
file); --self-test (assert_cols negatives/positives, upgrade_row pure
positives on BOTH the evidence-row and carrier-row shapes + mutants, CRED_RE
boundary, the LIVE edited carrier driven against production data —
evidence_num_findings() zero findings on the real tree and the injected
323B copy detected in an isolated tree — plus the carrier source-level
asserts (the EVID-NUM wiring, the R1 terminal pins, the tier-2d label) and
the carrier --self-test run end-to-end as a subprocess, the read-only
issue-plane helpers, CK / MF / VR-follow / session-row helpers, snapshot
arithmetic) / --verify (read-only post-state; gates the carrier's full
--verify surface) / --check-deliverables (read-only pre-state report; exit
0 iff production may proceed; includes the new numeric check over the REAL
tree zero-mismatch assertion and the 14 rows' v1 old-value precheck) /
--test-refusal (eight scenarios) / --test-rollback (isolated tree = git
archive deb7fd3 + version-pinned overlay 035/046 + the edited carrier + the
14 corrected evidence files + THIS script; injected final-gate failure rolls
back byte-identically; the clean round ends with THIS script's own in-tree
--verify PASS — whose gates include the carrier's full --verify at the R1
terminal state, the B15-R1 lesson; third run refused by the one-shot guard)
/ --test-no-post-envelope-exit; all record timestamps == the anchor
(argv[1]).

Usage: p06_b20_r1_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --check-deliverables |
            --test-no-post-envelope-exit | --test-refusal | --test-rollback |
            --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, re, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261201-003"
TASK = "P06-B20-R1"
BATCH = "P06-B20"
PREV_SESSION = "S-20261201-002"
PREV_TASK = "P06-B20"
CK_BATCH_PREV = "P06-B20"   # current_batch_id stays the batch through R rounds
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
VR = "tracking/csv/validation_results.csv"
SH = "tracking/csv/session_history.csv"
IT = "tracking/csv/issue_tracker.csv"
CK = "tracking/session/session_checkpoint.json"
MF = "config/project_manifest.json"
TOUCHED = [REG, SNAP, VR, SH, CK, MF]
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "deb7fd35a58a6b4abf47e7698d095868db0310eb"  # post-B20 tree (HEAD at build time)
SCRIPT_REL = "automation/scripts/p06_b20_r1_register.py"
CARRIER_REL = "automation/scripts/p06_b20_register.py"
R3_SCRIPT_REL = "automation/scripts/p06_b19_r3_register.py"

REG_ROWS = 3893             # pre-run registry data rows
REG_TAIL_PREV = "ART-P06-3815"
CARRIER_AID = "ART-P06-3815"  # the b20 carrier row (upgraded v1 -> v2 here)
R3_SELF_AID = "ART-P06-3314"  # the last registered script row before this round
SELF_AID = "ART-P06-3816"     # this script's self-registration row
FINAL_ROWS = 3894             # REG_ROWS + 1 self row
SNAP_VER_PREV = "58"
SNAP_VER_NEW = "59"
VR_P03 = "VAL-P03-002"
VR_P03_TS = "2026-11-30T04:35:34Z"
VAL002 = "VAL-P06-002"
VR_FOLLOW = "；executed_at 跟随 v59 快照（B20-R1）"
VR_FOLLOW_B20 = "；executed_at 跟随 v58 快照（B20）"  # history, asserted present
PREV_ANCHOR = "2026-12-01T02:03:20Z"  # the B20 anchor (036/VR coupling pre-state)

PREV_PLAN = ("B20 待外部复审。P06 业务函数语义分析 700/700 全覆盖达成（ISSUE-P06-054 "
             "改册后口径，61 业务函数收官批落地）；MOD-040 按 AGENTS §5 仅版本级识别"
             "不入函数批；P07 未启动，待 P06 全模块外部复审收口后按 checkpoint 计划"
             "启动；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 "
             "处置门禁；060/061 轮换+配置迁移待用户处置）")
NEW_PLAN = ("B20-R1 待外部复审。P06 业务函数语义分析 700/700 全覆盖达成（ISSUE-P06-054 "
            "改册后口径，61 业务函数收官批落地）；MOD-040 按 AGENTS §5 仅版本级识别"
            "不入函数批；P07 未启动，待 P06 全模块外部复审收口后按 checkpoint 计划"
            "启动；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 "
            "处置门禁；060/061 轮换+配置迁移待用户处置）")
OPEN_ISSUE_IDS = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052",
                  "ISSUE-P06-055", "ISSUE-P06-056", "ISSUE-P06-057",
                  "ISSUE-P06-058", "ISSUE-P06-059", "ISSUE-P06-060",
                  "ISSUE-P06-061"]
ISSUE_056_MARKER = "P10 门禁约束（B18"  # the B18-appended gate constraint (read-only)
ISSUE_060_MARKER = "P10 门禁约束（B19"  # the B19-appended gate sentence (read-only)
ISSUE_061_GATE = "P10 门禁约束（B20"    # the 061 row's own gate sentence (read-only)
# AGENTS §12 security boundary: a REAL key body (6+ alnum/_/- chars after sk-)
# matches CRED_RE and is refused in every field of the rows this script
# writes; the "Bearer sk-…" shape mention with the ellipsis passes.
CRED_RE = re.compile(r"sk-[A-Za-z0-9_-]{6,}")

# ---- the fifteen in-place upgrades (the file plane + carrier, pinned) -------

EV_NOTE_V2 = ("；v2（P06-B20-R1/S-20261201-003 外审整改①）：边界证据条目数值勘误"
              "（body/填充按 metadata/ASM/冻结指令库一致化），sha/size 随写入重算")
EV_OLD_NOTE = "函数级证据登记"  # the v1 description of every FUNCTION_EVIDENCE row
CARRIER_V2_NOTE = ("；v2（P06-B20-R1/S-20261201-003 外审整改②校验器增强载体）：新增"
                   "证据数值一致性校验 evidence_num_findings（100 evidence.json 全条目 "
                   "claim 提取 body/槽位/填充，断言 body==metadata.body_size_bytes、"
                   "槽位==function_master.function_size、填充==slot−body，"
                   "check_deliverables 与 verify_all 双接入，--verify 显式输出检查范围"
                   "「100 evidence files × numeric claims vs metadata+function_master」"
                   "与结果，命中拒绝）；自测增补隔离树 323B 误值注入负测（证据数值校验-"
                   "单元级）+--test-verify-scan 端到端注入覆盖（完整 --verify 子进程 "
                   "rc≠0 且 EVID-NUM CHECK FAIL 点名 evidence 失配，去注入正控）；"
                   "状态钉扎维护性更新至 R1 终态（036 v58→59、FINAL_ROWS 3893→3894、"
                   "registry 尾 3815→3816）；sha/size 随写入重算")
CARRIER_OLD_NOTE = ("EV notes 每函数一条中性模块批行+role 由交付 metadata 派生"
                    "（9 函数含 PARTIAL_VERIFIED、1 函数含 HYPOTHESIS 条目如实保留）")
TARGET_CARRIER = {
    "aid": CARRIER_AID, "path": CARRIER_REL,
    "task_id": BATCH, "batch_id": BATCH,
    "type": "REGISTRATION_SCRIPT", "fmt": "PYTHON",
    "related": "ART-P06-035;ART-P06-046",
    "old_ver": "1", "new_ver": "2",
    "old_size": "240706",
    "old_sha": "0c09dbc5add99b8d557300481fd9aff8dad8ff989f634d4b6d5a1b5e2fdd255c",
    "new_size": 254340,
    "new_sha": "1da2882e8db3dde88b92952b8087a83e4fd42366eea7a697ec637a1f0031c4ef",
    "old_note": CARRIER_OLD_NOTE, "note_exact": False,
    "new_note": CARRIER_V2_NOTE,
}
TARGET_EVIDENCE = [
    {"aid": "ART-P06-3319", "fid": "FUNC-0xd1cca0",
     "path": "analysis/function_reports/FUNC-0xd1cca0/evidence.json",
     "old_size": "2281",
     "old_sha": "d73a0bf49a7d5991e805eeff3249db711254608b5f5031472bf56ccd51865934",
     "new_size": 2281,
     "new_sha": "aeb49b81bbcedcf07d414064fd627af372a7f7fb42639ce759bc7600ae246f48"},
    {"aid": "ART-P06-3424", "fid": "FUNC-0xd2b8a0",
     "path": "analysis/function_reports/FUNC-0xd2b8a0/evidence.json",
     "old_size": "2389",
     "old_sha": "57135f71bf922b5915b182047042b34ff5ca355ccf60290cb5b908df44647b14",
     "new_size": 2389,
     "new_sha": "e3da635842eb6fd42a54e8fd972b95140c75cd977b118d2aa55942141dad2320"},
    {"aid": "ART-P06-3429", "fid": "FUNC-0xd2b9c0",
     "path": "analysis/function_reports/FUNC-0xd2b9c0/evidence.json",
     "old_size": "3773",
     "old_sha": "03296302fd8c657660dd77400bfbf818a574c7a63bb71bf5f52733244177524d",
     "new_size": 3773,
     "new_sha": "07a3716a48afe46d3f85e98bd9e36361774d2d441c6dd256a117a9cec2623d9b"},
    {"aid": "ART-P06-3474", "fid": "FUNC-0xd40ae0",
     "path": "analysis/function_reports/FUNC-0xd40ae0/evidence.json",
     "old_size": "2039",
     "old_sha": "aa6c9deb2c5147adf579b576e678515e2b3895c6c99ca7da17b76bfe372647c0",
     "new_size": 2039,
     "new_sha": "b052e5d0ffe254ea74ca6444f0dc6a6ed92ab788056f6e6a9346c80a84690483"},
    {"aid": "ART-P06-3479", "fid": "FUNC-0xd40c00",
     "path": "analysis/function_reports/FUNC-0xd40c00/evidence.json",
     "old_size": "3316",
     "old_sha": "577fa3dc605a91bc3b48ccf0b2ed83513017e0aba454b86d3e64b9a37c0c4f1c",
     "new_size": 3316,
     "new_sha": "696295209c4b137f29f6b401dcc4542991becfa38177d1b344e9dd1ef1a2874f"},
    {"aid": "ART-P06-3519", "fid": "FUNC-0xd44240",
     "path": "analysis/function_reports/FUNC-0xd44240/evidence.json",
     "old_size": "2100",
     "old_sha": "db8e5067a5e054013f002d801dfde7f7fd1726a188e360b91e2c998b64a8ffe3",
     "new_size": 2100,
     "new_sha": "43b5e83403331d4b014dbedb520401e116cb80ed333bd19ebfcf75871b49883c"},
    {"aid": "ART-P06-3524", "fid": "FUNC-0xd442a0",
     "path": "analysis/function_reports/FUNC-0xd442a0/evidence.json",
     "old_size": "1863",
     "old_sha": "0488dfe05b9dedc4ad15e1bc148eb659194a4bf30f05e8174674c6e36f6721e0",
     "new_size": 1863,
     "new_sha": "4005f4abc5224cac63dbcd08a831b415346bec4534923e8d278e9a65cfa96abf"},
    {"aid": "ART-P06-3779", "fid": "FUNC-0xe2b3e0",
     "path": "analysis/function_reports/FUNC-0xe2b3e0/evidence.json",
     "old_size": "2678",
     "old_sha": "84c75e8d139fab122cea0093b7fd0973dc42a9dbf92cc0cea93420207544cbf8",
     "new_size": 2678,
     "new_sha": "8f204388496fd9eeb0f53e98a285c605d4475676a207194f1c5a7cc6f28d7e89"},
    {"aid": "ART-P06-3784", "fid": "FUNC-0xe2b5a0",
     "path": "analysis/function_reports/FUNC-0xe2b5a0/evidence.json",
     "old_size": "2174",
     "old_sha": "bbc590e1425ca010cf20d14791cb7d1d2065a89338ab5b134b3f6a29b4880a5f",
     "new_size": 2173,
     "new_sha": "0c11a40c415457bc27049ae0e050d6397b3b5555f3d58197c27b4ee21829c14b"},
    {"aid": "ART-P06-3794", "fid": "FUNC-0xe438e0",
     "path": "analysis/function_reports/FUNC-0xe438e0/evidence.json",
     "old_size": "2154",
     "old_sha": "34be38c22156b5bbfecfd6f7a65915883723b641e8701a485b91f410a06030b8",
     "new_size": 2154,
     "new_sha": "cba6eb989db68014f729b705458b0672da78679fe28f42c6a878ea4e753eef56"},
    {"aid": "ART-P06-3799", "fid": "FUNC-0xe43a00",
     "path": "analysis/function_reports/FUNC-0xe43a00/evidence.json",
     "old_size": "3383",
     "old_sha": "457f0dda0bf7263c459abf13eddd2121c22bfa2a186f9477fb4542b2dd2bfebc",
     "new_size": 3383,
     "new_sha": "58218c78390a0f10c5be09b1629917df35457250ef6c224c59bab89e6a16b7dc"},
    {"aid": "ART-P06-3804", "fid": "FUNC-0xea2ce0",
     "path": "analysis/function_reports/FUNC-0xea2ce0/evidence.json",
     "old_size": "2406",
     "old_sha": "15f6b0b33051eb829bba4a0c7efcac7f982742280b58c471b8e1db354565bd3b",
     "new_size": 2406,
     "new_sha": "6dc66901d5ab41e827a25ee386776518772284b36e6e1493e3537cc63f7ed5f8"},
    {"aid": "ART-P06-3809", "fid": "FUNC-0xea2da0",
     "path": "analysis/function_reports/FUNC-0xea2da0/evidence.json",
     "old_size": "3791",
     "old_sha": "d6c65d1338068d40cb648b2dc87d6ac09c6834ae460277f10446c49eee610cc9",
     "new_size": 3791,
     "new_sha": "e9c1f33da73098c903cc7c30b1ed2f2e9af2b89815392f57f561fa1d4e730ebd"},
    {"aid": "ART-P06-3814", "fid": "FUNC-0xea37e0",
     "path": "analysis/function_reports/FUNC-0xea37e0/evidence.json",
     "old_size": "1937",
     "old_sha": "037e3f393b6cff6bd20da3d6a7e0497916d2e6acb02db4f8c3bb9c89469ecedc",
     "new_size": 1937,
     "new_sha": "6af696894a18fb61049d2ec711c0350acaa481496c3e645ca6dfbb827b88d74a"},
]
for _s in TARGET_EVIDENCE:
    _s.update({"task_id": BATCH, "batch_id": BATCH, "type": "FUNCTION_EVIDENCE",
               "fmt": "JSON", "related": "", "old_ver": "1", "new_ver": "2",
               "old_note": EV_OLD_NOTE, "note_exact": True, "new_note": EV_NOTE_V2})
TARGETS = (TARGET_CARRIER,) + tuple(TARGET_EVIDENCE)
assert len(TARGETS) == 15
DRIFT_WANT = {s["aid"] for s in TARGETS}
assert len(DRIFT_WANT) == 15 and CARRIER_AID in DRIFT_WANT
assert all(len(s["old_sha"]) == 64 and len(s["new_sha"]) == 64
           and s["old_sha"] != s["new_sha"] for s in TARGETS)
assert all(s["old_ver"] == "1" and s["new_ver"] == "2" for s in TARGETS)

# ---- record texts -----------------------------------------------------------

SCRIPT_DESC = (
    "P06-B20-R1 外审整改①②登记脚本（本 R1 载体，沿 3055/3312/3313/3314 惯例同轮自"
    "登记，sha/size 实算==本文件磁盘字节）。B20（deb7fd3）外审不通过两项：①"
    "FUNC-0xd1cca0/evidence.json 边界证据条目 body 323B/填充 37B 与 ASM/analysis.md "
    "的 139B/21B 自相矛盾（证据数值结论错误，而 metadata 本身正确——整改前校验器"
    "看不见这类缺陷）；②b20 载体 check_deliverables()/verify_all() 不核对 evidence "
    "数值结论与 ASM/metadata/function_master 一致性，错误证据可通过验证。文件面"
    "整改①已由主会话完成（14 个 d 组 evidence.json 边界条目数值修正+全批残扫 "
    "NONE），其 ART 行仍钉 v1 旧字节（裸验证器 drift 集==恰该 14 行）。本脚本一次"
    "事务完成两项整改的登记面收口（载体编辑范围=外审整改②+R2/R3 已确立状态钉扎"
    "维护惯例授权的测试段/钉扎点，登记逻辑/扫描器段/模板文本零改动）："
    "①14 个 FUNCTION_EVIDENCE 行原地升 v2（行号按 file_path 实查 "
    "3319/3424/3429/3474/3479/3519/3524/3779/3784/3794/3799/3804/3809/3814；盘面"
    "重算 sha/size 断言==钉扎；description 按 2438/v2 句式追加「v2（P06-B20-R1/"
    "S-20261201-003 外审整改①）：边界证据条目数值勘误（body/填充按 metadata/ASM/"
    "冻结指令库一致化），sha/size 随写入重算」）；②载体 ART-P06-3815 升 v2（整改②"
    "校验器增强载体：evidence_num_findings 数值一致性校验 100 evidence.json 全条目 "
    "claim 提取 body/槽位/填充断言 metadata/function_master 平面，check_deliverables "
    "与 verify_all 双接入+--verify 显式输出检查范围；自测增补隔离树 323B 注入负测"
    "（单元级）+--test-verify-scan 端到端注入覆盖（完整 --verify 子进程 rc≠0 点名 "
    "EVID-NUM 失配+去注入正控）；状态钉扎维护至 R1 终态 036 v58→59/3894 行/尾 "
    "3816+耦合演练预期跟随）；③ART-P06-3816 自登记本脚本（REMEDIATION_SCRIPT）；"
    "④036 快照 v58→v59（3894 行=3893+1 本自登记行，0 drift，snapshot_gate 全字段"
    "校验）；⑤VAL-P06-002 executed_at 跟随 v59=锚点（ISSUE-P06-024 单行跟随策略，"
    "历史跟随标记保留）；⑥session_history S-20261201-003 行；⑦checkpoint（task="
    "P06-B20-R1/last_session=S-20261201-003/notes 追加 R1 段/plan=B20-R1 待外部"
    "复审；current_batch_id=P06-B20 不变沿 B13-R1 先例）与 manifest notes（英文 R1 "
    "段）更新。issue_tracker 103 行零触碰（061 门禁句/OPEN/created==updated 只读"
    "断言，056 B18/060 B19 门禁句只读断言）；ART-P02-002 不动（function_progress "
    "零触碰）；evidence_registry/module_tasks/batch_tasks/project_tasks 零触碰；"
    "14 个 evidence.json 交付件零触碰（主会话已修好，本脚本只断言盘面==钉扎+新"
    "校验过真树零失配）；零函数触碰；事务载体：一次性守卫+写入前全量预检（裸验证器 "
    "drift 集==恰 15 行目标断言）+最终门禁在包络内+包络外零验证器+BaseException "
    "字节回滚；CRED_RE 凭据守卫（AGENTS §12）；自带升级正负自测/活体载体数值校验"
    "正负用例（--self-test 经 importlib 驱动整改后载体 evidence_num_findings：真树"
    "零失配+隔离树注入检出）/载体 --self-test 子进程端到端/IT 只读预态断言/CK/MF/"
    "VR/会话行助手用例/--test-rollback（deb7fd3 基树+整改后载体+14 修正件+本脚本"
    "覆盖层，清跑后树内本脚本 --verify PASS——其内部门禁含整改后载体全量 --verify="
    "含数值校验层与 v59/3894/3816 新钉扎）/拒绝演练八场景；既有 ISSUE-P06-050/051/"
    "052/055/056/057/058/059/060/061 保持 OPEN")

SH_GOAL = ("P06-B20-R1 外审整改①②登记收口：14 个 evidence.json ART 行升 v2（数值"
           "勘误）+b20 载体升 v2（证据数值一致性校验器+状态钉扎 R1 终态）+自登记"
           "（B20-R1 复审前置）")
SH_FIDS = ("零函数触碰（纯验证载体整改+登记面：14 个 FUNCTION_EVIDENCE 行 v2+"
           "ART-P06-3815 v2+ART-P06-3816 自登记+036 v59）")
SH_WORK = (
    "B20（deb7fd3）外审不通过两项整改一次事务登记收口（文件面整改①由主会话完成并"
    "定稿，六个修改文件=14 个 d 组 evidence.json；本会话完成整改②载体编辑+登记面）："
    "①外审整改①登记收口——FUNC-0xd1cca0/evidence.json 边界证据条目 body 323B/填充 "
    "37B 与 ASM/analysis.md 的 139B/21B 自相矛盾（同族 ±1 误值+d40c00 4947→2898+"
    "d2b9c0 1803→1810），主会话已修正 14 个 d 组 evidence.json 并全批数值残扫 NONE；"
    "本脚本把 14 个 FUNCTION_EVIDENCE 行（file_path 实查 3319/3424/3429/3474/3479/"
    "3519/3524/3779/3784/3794/3799/3804/3809/3814）原地升 v2（盘面重算 sha/size "
    "断言==钉扎，description 按 2438/v2 句式追加勘误注记）；②外审整改②载体编辑——"
    "b20 载体 check_deliverables()/verify_all() 此前不核对 evidence 数值结论与 "
    "metadata/function_master 一致性：新增 evidence_num_findings（100 evidence.json "
    "全条目 claim 提取「body NB」「槽位 SB」「填充 PB」，断言 body==metadata."
    "body_size_bytes、槽位==function_master.function_size、填充==slot−body，无 body "
    "边界 claim 亦为失配），check_deliverables 与 verify_all 双接入（verify 显式输出"
    "检查范围「100 evidence files × numeric claims vs metadata+function_master」与"
    "结果，命中拒绝）；自测增补隔离树 323B 误值注入负测（证据数值校验-单元级，另含"
    "37B 填充/999B 槽位变异体）+--test-verify-scan 端到端注入覆盖（TIER 2d：完整 "
    "--verify 子进程 rc≠0 且 EVID-NUM CHECK FAIL 点名文件/注入值/期望值，去注入正控；"
    "测试输出区分单元级与端到端两级）；状态钉扎维护性更新至 R1 终态（036 v58→59、"
    "FINAL_ROWS 3893→3894、registry 尾 3815→3816）+耦合演练预期跟随（run_test_"
    "verify_scan 2c 预注册停止点=R1 钉扎 036 版本检查、2b 无条件化、run_test_rollback "
    "in-tree --verify 预期=文档化状态推进，沿 B19-R3 edit-C 同类）——--verify 在 R1 "
    "后真实可绿且含数值校验层。登记面：①14 行升 v2+载体 ART-P06-3815 升 v2（254340B/"
    "1da2882e… 实算==磁盘，description 追加整改②句，created_at/created_by=本会话"
    "锚点）；②ART-P06-3816 自登记本脚本（REMEDIATION_SCRIPT 沿 3055/3312/3313/3314 "
    "惯例）；③036 快照 v58→v59（3894 行=3893+1 自登记，0 drift，snapshot_gate 全字段"
    "校验）；④VAL-P06-002 executed_at 跟随 v59=锚点（ISSUE-P06-024 单行跟随策略，"
    "历史跟随标记保留）；⑤session_history 本行；⑥checkpoint（last_completed_task_id="
    "P06-B20-R1、last_session_id=S-20261201-003、notes 追加 R1 段、next_session_plan="
    "B20-R1 待外部复审；current_batch_id=P06-B20/current_module_id/open_issue_ids "
    "不变沿 B13-R1 先例）与 manifest notes（英文 R1 段落）。issue_tracker 103 行零"
    "触碰（061 门禁句/OPEN/created==updated 只读断言在位）；ART-P02-002 不动；"
    "evidence_registry/function_progress/module_tasks/batch_tasks/project_tasks 零"
    "触碰；14 个 evidence.json 交付件与全部函数报告零触碰（零函数触碰：R 轮不跑 "
    "L1/L2 rel32、绝不运行 p03_validate_classification.py）；既有 ISSUE-P06-050/051/"
    "052/055/056/057/058/059/060/061 保持 OPEN")
SH_ARTS = ("automation/scripts/p06_b20_r1_register.py;automation/scripts/"
           "p06_b20_register.py（证据数值一致性校验+R1 终态钉扎）；analysis/"
           "function_reports/FUNC-0xd1cca0 等 14 个 evidence.json（主会话已修正，"
           "本轮登记随动）；tracking/csv/artifact_registry.csv（14 行 v2+3815 v2+"
           "3816 自登记+036 v59）；automation/validators/p06_registry_validation.json"
           "（v59）；tracking/csv/validation_results.csv（VAL-P06-002 跟随）；tracking/"
           "csv/session_history.csv；tracking/session/session_checkpoint.json；config/"
           "project_manifest.json")
SH_ISSUES = ("本批零新增 issue；issue_tracker 103 行零触碰（061 行 B20 门禁句只读"
             "断言在位）；既有 ISSUE-P06-050/051/052/055/056/057/058/059/060/061 "
             "保持 OPEN")
SH_NOTES = ("复现命令：python3 automation/scripts/p06_b20_r1_register.py --self-test、"
            "--verify、--check-deliverables 与 --test-no-post-envelope-exit（应 "
            "PASS）；--test-refusal 与 --test-rollback（隔离树，依赖 git 历史 "
            "deb7fd3，应 PASS）；python3 -I automation/validators/p06_validate_registry"
            ".py（应 PASS 3894 行 0 drift）；python3 -I automation/validators/"
            "p05_validate_call_graph.py（应 7/7 PASS）；python3 -I automation/scripts/"
            "p06_b20_register.py --self-test 与 --test-verify-scan（整改后载体应 "
            "PASS：含证据数值校验-单元级负测与 TIER 2d 完整 --verify 端到端注入）；"
            "python3 -I automation/scripts/p06_b20_register.py --verify（应全量 "
            "PASS：含 EVID-NUM CHECK 执行零失配与 v59/3894/3816 新钉扎）；3815 v2 "
            "sha 复算：sha256sum automation/scripts/p06_b20_register.py"
            "（==1da2882e…）；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 "
            "git log")

CK_R1_NOTE = (
    " P06-B20-R1（S-20261201-003，2026-12-01）：B20（deb7fd3）外审不通过两项整改一次"
    "事务登记收口（文件面整改①由主会话完成并定稿；本会话完成整改②载体编辑+登记面）："
    "①外审整改①——FUNC-0xd1cca0/evidence.json 边界证据条目 body 323B/填充 37B 与 "
    "ASM/analysis.md 的 139B/21B 自相矛盾（同族 ±1 误值+d40c00 4947→2898+d2b9c0 "
    "1803→1810 等）：主会话已修正 14 个 d 组 evidence.json（d1cca0/d2b8a0/d2b9c0/"
    "d40ae0/d40c00/d44240/d442a0/e2b3e0/e2b5a0/e438e0/e43a00/ea2ce0/ea2da0/ea37e0）"
    "并全批数值一致性残扫 NONE；本轮把 14 个 FUNCTION_EVIDENCE 行（file_path 实查 "
    "3319/3424/3429/3474/3479/3519/3524/3779/3784/3794/3799/3804/3809/3814）原地升 "
    "v2（盘面重算 sha/size 断言==钉扎，description 按 2438/v2 句式追加勘误注记）；"
    "②外审整改②——b20 载体 check_deliverables()/verify_all() 不核对 evidence 数值"
    "结论与 metadata/function_master 一致性（错误证据可通过验证）：新增 "
    "evidence_num_findings（100 evidence.json 全条目 claim 提取 body/槽位/填充断言 "
    "metadata/function_master 平面，无 body 边界 claim 亦为失配），check_deliverables "
    "与 verify_all 双接入（verify 显式输出检查范围与结果，命中拒绝）；自测增补隔离树 "
    "323B 误值注入负测（证据数值校验-单元级）+--test-verify-scan 端到端注入覆盖"
    "（TIER 2d 完整 --verify 子进程 rc≠0 且 EVID-NUM CHECK FAIL 点名，去注入正控；"
    "输出区分单元级与端到端两级）；状态钉扎维护性更新至 R1 终态（036 v58→59、"
    "FINAL_ROWS 3893→3894、registry 尾 3815→3816）+耦合演练预期跟随（沿 B19-R3 "
    "edit-C 同类）。登记面：14 行升 v2+载体 ART-P06-3815 升 v2（254340B/1da2882e… "
    "实算==磁盘）+ART-P06-3816 自登记（REMEDIATION_SCRIPT）+036 快照 v58→v59（3894 "
    "行 0 drift，snapshot_gate 全字段校验）+VAL-P06-002 跟随 v59+session_history "
    "S-20261201-003 行+checkpoint/manifest notes R1 段。issue_tracker 103 行零触碰"
    "（061 门禁句/OPEN/created==updated 只读断言）；ART-P02-002 不动；"
    "evidence_registry/function_progress/module_tasks/batch_tasks/project_tasks 零"
    "触碰；14 个 evidence.json 交付件与全部函数报告零触碰；零函数触碰；既有 "
    "ISSUE-P06-050/051/052/055/056/057/058/059/060/061 保持 OPEN。P06-B20-R1 待"
    "外部复审。")
MF_R1_NOTE = (
    " P06-B20-R1 (S-20261201-003, 2026-12-01): the B20 (deb7fd3) external review "
    "REJECTED the batch with two findings, closed in ONE transaction. Finding (1) "
    "evidence-number self-contradiction — FUNC-0xd1cca0/evidence.json's boundary "
    "entry carried body 323B/padding 37B against the ASM/analysis.md truth "
    "139B/21B (a wrong evidence numeric conclusion invisible to the pre-R1 "
    "checks, since the metadata itself was correct); the main session already "
    "corrected the 14 d-group evidence.json files (FUNC-0xd1cca0/d2b8a0/d2b9c0/"
    "d40ae0/d40c00/d44240/d442a0/e2b3e0/e2b5a0/e438e0/e43a00/ea2ce0/ea2da0/"
    "ea37e0: the +-1 wrong values, d40c00 4947->2898, d2b9c0 1803->1810, d1cca0 "
    "323->139) with a batch-wide numeric sweep returning NONE; THIS round "
    "upgrades the 14 FUNCTION_EVIDENCE rows (located by file_path: ART-P06-3319/"
    "3424/3429/3474/3479/3519/3524/3779/3784/3794/3799/3804/3809/3814) to v2 in "
    "place (size/sha recomputed from disk, asserted == the pins; description "
    "gains the 2438-style v2 erratum note). Finding (2) verifier gap — the "
    "b20 carrier's check_deliverables()/verify_all() never cross-checked evidence "
    "numeric conclusions against the metadata/function_master plane: the "
    "enhanced carrier adds evidence_num_findings (parses EVERY claim of ALL "
    "100 evidence.json files for the body/slot/padding tokens and asserts "
    "body == metadata.body_size_bytes, slot == function_master.function_size, "
    "padding == slot-body; a missing boundary claim is itself a finding), "
    "wired into BOTH check_deliverables() and verify_all() (--verify prints "
    "the explicit scope and the result; any mismatch exits non-zero), with "
    "the unit-level negative drill (the reviewed 323B defect injected into an "
    "isolated copy is detected) and the tier-2d end-to-end drill (the FULL "
    "--verify CLI launched as a SUBPROCESS against the injected clone exits "
    "non-zero with EVID-NUM CHECK FAIL naming the file/value; the de-injected "
    "positive control; the two levels labeled separately). run_verify's state "
    "pins advance to the R1 terminal state (036 v58->59, FINAL_ROWS "
    "3893->3894, registry tail 3815->3816) with the coupled drill expectations "
    "following (the B19-R3 edit-C class). Registration plane: the 14 rows + "
    "the carrier ART-P06-3815 upgraded v2 (254340B/1da2882e... recomputed == "
    "disk), ART-P06-3816 self-registered (REMEDIATION_SCRIPT), 036 snapshot "
    "v58->v59 (3894 rows, 0 drift, snapshot_gate full-field validation), "
    "VAL-P06-002 follows v59, session_history S-20261201-003 appended, "
    "checkpoint pointers moved to P06-B20-R1. issue_tracker untouched (103 "
    "rows; the 061 gate sentence/OPEN/created==updated asserted read-only); "
    "ART-P02-002 untouched; evidence_registry/function_progress/module_tasks/"
    "batch_tasks/project_tasks untouched; the 14 evidence.json deliverables "
    "and all function reports untouched (zero function-plane touches). "
    "Existing ISSUE-P06-050..061 stay OPEN. P06-B20-R1 awaits external "
    "re-review.")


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


def scan_cred(rows, tag):
    """AGENTS §12 guard: no credential body in any field of the rows this
    script writes (the shape mention with the ellipsis passes CRED_RE)."""
    for r in rows:
        for j, v in enumerate(r):
            if CRED_RE.search(v):
                sys.exit(f"FATAL: {tag} row {r[0]} col {j}: credential-body "
                         "pattern present (AGENTS §12 — value must never be "
                         "reproduced)")


# --------------------------- row construction helpers -------------------------

def upgrade_row(row, spec, T, size, sha_hex):
    """Pure in-place version upgrade (2438/v-note append precedent), v1 -> v2,
    for one evidence row (note_exact: the v1 description is exactly the short
    "函数级证据登记") or the carrier row (endswith the v1 tail). Refuses
    anything but the exact pinned old state; every untouched column is
    carried over verbatim. size/sha_hex are passed in (the disk recompute
    lives at the call sites) so --self-test can exercise this production
    function on synthetic rows."""
    if row[0] != spec["aid"]:
        sys.exit(f"FATAL: upgrade_row called on {row[0]!r} != {spec['aid']}")
    if row[10] != spec["old_ver"]:
        sys.exit(f"FATAL: {spec['aid']} version {row[10]!r} != "
                 f"{spec['old_ver']} (target already upgraded, or drift)")
    if row[8] != spec["old_size"] or row[9] != spec["old_sha"]:
        sys.exit(f"FATAL: {spec['aid']} v1 pin mismatch (size/sha "
                 f"{row[8]!r}/{row[9][:12]}… != {spec['old_size']}/"
                 f"{spec['old_sha'][:12]}…)")
    if spec["note_exact"]:
        if row[13] != spec["old_note"]:
            sys.exit(f"FATAL: {spec['aid']} description {row[13]!r} != the "
                     "v1 pin")
    elif not row[13].endswith(spec["old_note"]):
        sys.exit(f"FATAL: {spec['aid']} description does not end at the v1 "
                 "append pin")
    if str(size) == spec["old_size"] and sha_hex == spec["old_sha"]:
        sys.exit(f"FATAL: {spec['aid']} recomputed bytes equal the v1 pin — "
                 "nothing to upgrade")
    r = list(row)
    r[8] = str(size)
    r[9] = sha_hex
    r[10] = spec["new_ver"]
    r[11] = T
    r[12] = SESSION
    r[13] = row[13] + spec["new_note"]
    scan_cred([r], spec["aid"])
    return r


def build_self_row(T):
    """The ART-P06-3816 self-registration row (3055/3312/3313/3314 column
    shape: REMEDIATION_SCRIPT/PYTHON, empty function_id/module_id, related
    035;046), sha/size == this script's own bytes."""
    blob = open(os.path.abspath(__file__), "rb").read()
    row = [SELF_AID, TASK, BATCH, "", "", "REMEDIATION_SCRIPT", SCRIPT_REL,
           "PYTHON", str(len(blob)), hashlib.sha256(blob).hexdigest(),
           "1", T, SESSION, SCRIPT_DESC, "VERIFIED",
           "ART-P06-035;ART-P06-046"]
    scan_cred([row], SELF_AID)
    return row


def build_sh_row(T):
    """The S-20261201-003 session_history row (14 columns, the R-round
    shape)."""
    return [SESSION, T[:10], SH_GOAL, "P06", BATCH + ";" + TASK, SH_FIDS,
            SH_WORK, SH_ARTS, "0", "0", SH_ISSUES,
            f"{ROOT}/tracking/session/session_checkpoint.json",
            NEW_PLAN, SH_NOTES]


def validate_sh_row(row, tag, date):
    """Structural + content validation of the S-20261201-003 row (used before
    writing, in --verify, and in --self-test)."""
    if len(row) != 14:
        sys.exit(f"{tag}: session row has {len(row)} columns != 14")
    checks = [
        (row[0] == SESSION, f"session_id {row[0]!r} != {SESSION}"),
        (row[1] == date, f"session_date {row[1]!r} != {date}"),
        (row[2] == SH_GOAL, "session_goal drifted"),
        (row[3] == "P06", "phase_id != P06"),
        (row[4] == BATCH + ";" + TASK, "batch_ids drifted"),
        ("零函数触碰" in row[5], "function_ids missing the zero-touch marker"),
        (row[6] == SH_WORK, "work_completed drifted"),
        ("外审整改①" in row[6] and "外审整改②" in row[6],
         "work_completed missing the remediation records"),
        ("ART-P06-3816" in row[6] and "v59" in row[6] and "ART-P06-3815" in row[6],
         "work_completed missing the self-row/carrier/snapshot records"),
        ("evidence_num_findings" in row[6],
         "work_completed missing the numeric-check record"),
        (row[8] == "0" and row[9] == "0", "function counts != 0/0"),
        (row[10] == SH_ISSUES, "issues_created drifted"),
        (row[11].endswith("tracking/session/session_checkpoint.json"),
         "checkpoint_path wrong"),
        (row[12] == NEW_PLAN, "next_session_plan != the R1 plan pin "
                              "(the checkpoint IS updated this round)"),
        ("--self-test" in row[13] and "3894" in row[13],
         "notes missing reproduction commands"),
    ]
    bad = [m for ok, m in checks if not ok]
    if bad:
        sys.exit(f"{tag}: session row invalid: " + "; ".join(bad))
    scan_cred([row], tag)


# --------------------------- issue/checkpoint/manifest helpers ----------------

def _find_issue_row(rows, iid, tag):
    hits = [i for i, r in enumerate(rows[1:], 1) if r and r[0] == iid]
    if len(hits) != 1:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {iid} rows {len(hits)} != 1")
    return hits[0]


def _check_issue_row_open_marker(r, iid, marker, tag, disc_session):
    """Read-only: one OPEN row carrying the gate marker, created_at ==
    updated_at, discovered by the registered session."""
    if r[8] != "OPEN":
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {iid} status {r[8]!r}")
    if r[9] != disc_session:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {iid} discovered_session_id "
                 f"{r[9]!r} != {disc_session}")
    if r[14] != r[15]:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {iid} created_at != updated_at")
    if marker not in r[11]:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {iid} proposed_solution "
                 f"missing the gate marker {marker!r}")


def check_issue_plane(rows, tag, expect=103):
    """Read-only post-B20 pre-state of the issue tracker: 103 data rows x 17
    cols (expect overridable for the synthetic --self-test rows only;
    production callers use the default); the 056 row carries the B18 gate
    marker, the 060 row the B19 gate sentence, the 061 row its own B20 gate
    sentence (OPEN, discovered by the B20 session, created_at == updated_at).
    ZERO writes this round."""
    assert_cols(rows, 17, tag)
    if len(rows) - 1 != expect:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: issue_tracker rows "
                 f"{len(rows) - 1} != {expect}")
    _check_issue_row_open_marker(rows[_find_issue_row(rows, "ISSUE-P06-056", tag)],
                                 "ISSUE-P06-056", ISSUE_056_MARKER, tag,
                                 "S-20261130-008")
    _check_issue_row_open_marker(rows[_find_issue_row(rows, "ISSUE-P06-060", tag)],
                                 "ISSUE-P06-060", ISSUE_060_MARKER, tag,
                                 "S-20261130-012")
    _check_issue_row_open_marker(rows[_find_issue_row(rows, "ISSUE-P06-061", tag)],
                                 "ISSUE-P06-061", ISSUE_061_GATE, tag,
                                 "S-20261201-002")


def apply_checkpoint(ck, T):
    """Pure: the R1 checkpoint update (B13-R1 convention: batch/module/open/
    pending/blocked/status/current_phase unchanged). Refuses a partially
    executed run via the session marker."""
    if "（S-20261201-003" in ck.get("notes", ""):
        sys.exit("ONE-SHOT GUARD: checkpoint notes already carry the R1 marker")
    if not iso_ok(T):
        sys.exit("FATAL: production anchor not set")
    want_pre = {"last_completed_task_id": PREV_TASK,
                "last_session_id": PREV_SESSION,
                "current_batch_id": CK_BATCH_PREV}
    for k, v in want_pre.items():
        if ck.get(k) != v:
            sys.exit(f"PRECONDITION REFUSAL: checkpoint {k} {ck.get(k)!r} != {v!r}")
    r = json.loads(json.dumps(ck))
    r["last_session_id"] = SESSION
    r["last_completed_task_id"] = TASK
    r["last_checkpoint_time"] = T
    r["next_session_plan"] = NEW_PLAN
    r["notes"] = ck.get("notes", "") + CK_R1_NOTE
    # §12 guard covers the ADDED paragraph only: the pre-existing notes are
    # the committed record (see the R1/R2/R3 registrars' apply_checkpoint note)
    scan_cred([[CK_R1_NOTE]], "checkpoint-notes")
    return r


def apply_manifest(mf, T):
    """Pure: the manifest notes gain the English R1 paragraph (status
    untouched). Refuses a partially executed run."""
    if "(S-20261201-003" in mf.get("notes", ""):
        sys.exit("ONE-SHOT GUARD: manifest notes already carry the R1 marker")
    if not iso_ok(T):
        sys.exit("FATAL: production anchor not set")
    r = json.loads(json.dumps(mf))
    r["notes"] = mf.get("notes", "") + MF_R1_NOTE
    # §12 guard covers the ADDED paragraph only (see apply_checkpoint)
    scan_cred([[MF_R1_NOTE]], "manifest-notes")
    return r


# --------------------------- disk / prestate checks ---------------------------

def _disk_target_check(tag):
    """Every target file's disk bytes must equal the constant NEW pin (the
    remediated/carrier state this round registers). Read-only."""
    for spec in TARGETS:
        p = os.path.join(ROOT, spec["path"])
        if not os.path.exists(p):
            sys.exit(f"PRECONDITION REFUSAL: {tag}: {spec['path']} missing")
        blob = open(p, "rb").read()
        if len(blob) != spec["new_size"] \
                or hashlib.sha256(blob).hexdigest() != spec["new_sha"]:
            sys.exit(f"PRECONDITION REFUSAL: {tag}: {spec['path']} disk "
                     f"bytes ({len(blob)}B/"
                     f"{hashlib.sha256(blob).hexdigest()[:12]}…) != the "
                     f"remediation pin ({spec['new_size']}B/"
                     f"{spec['new_sha'][:12]}…)")


def _assert_scripts_match_registry(reg_byid):
    """reg==disk for the self row when it already exists (pre-run skip), and
    for the b19-r3 script's self row 3314 ALWAYS (this round must not have
    touched the earlier rounds' scripts; the registered row pins the on-disk
    bytes)."""
    row = reg_byid.get(SELF_AID)
    if row is not None:
        blob = open(os.path.abspath(__file__), "rb").read()
        if row[9] != hashlib.sha256(blob).hexdigest() or row[8] != str(len(blob)):
            sys.exit(f"FATAL: executed script bytes differ from registered row "
                     f"{SELF_AID} (reg==disk assertion)")
    prow = reg_byid.get(R3_SELF_AID)
    if prow is None:
        sys.exit(f"FATAL: registry row {R3_SELF_AID} missing (post-R3 state)")
    pblob = open(os.path.join(ROOT, R3_SCRIPT_REL), "rb").read()
    if prow[9] != hashlib.sha256(pblob).hexdigest() \
            or prow[8] != str(len(pblob)):
        sys.exit(f"FATAL: {R3_SCRIPT_REL} on disk differs from registered row "
                 f"{R3_SELF_AID} (R1 must not touch the earlier rounds' scripts)")


def _bare_validator_drift(tag):
    """Run the bare validator with a throwaway --json-out (never the tracked
    snapshot) and return (rc, drift artifact-id set). The tracked snapshot is
    not touched."""
    td = tempfile.mkdtemp(prefix="b20r1gate-")
    try:
        out = os.path.join(td, "drift.json")
        proc = subprocess.run([sys.executable, "-I",
                               f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", out,
                               "--executed-at", "2000-01-01T00:00:00Z"],
                              capture_output=True, text=True)
        try:
            j = json.load(open(out, encoding="utf-8"))
        except (json.JSONDecodeError, UnicodeDecodeError, OSError) as e:
            sys.exit(f"FATAL: {tag}: validator snapshot unreadable ({e}); "
                     f"stdout: {proc.stdout[-200:]}")
        return proc.returncode, {d["artifact_id"] for d in j.get("drift", [])}
    finally:
        shutil.rmtree(td, ignore_errors=True)


# --------------------------- VR follow helpers --------------------------------

T_ANCHOR = [""]


def _apply_vr_follow(row):
    """VAL-P06-002 single-row follow update (ISSUE-P06-024): executed_at :=
    anchor, notes += the follow marker. Refuses an already-marked row."""
    if VR_FOLLOW in row[15]:
        sys.exit(f"FATAL: {VAL002} follow marker already present "
                 "(partially executed run) — refusing to double-append")
    if not iso_ok(T_ANCHOR[0]):
        sys.exit("FATAL: production anchor not set")
    r = list(row)
    r[14] = T_ANCHOR[0]
    r[15] = r[15] + VR_FOLLOW
    return r


def _check_vr_pre(rows, snap_exec, tag):
    """Pure helper: the validation_results pre/post contract. Pre-state:
    VAL-P03-002 exactly one row at the 04:35:34Z PASS point; VAL-P06-002
    exactly one row, executed_at == the snapshot executed_at (coupled), the
    v58(B20) follow marker present (history) and no marker for THIS round."""
    p3 = [r for r in rows[1:] if r and r[0] == VR_P03]
    if len(p3) != 1 or p3[0][10] != "PASS" or p3[0][14] != VR_P03_TS:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {VR_P03} not at the single-row "
                 f"{VR_P03_TS} PASS state (rows={len(p3)}, "
                 f"result={p3 and p3[0][10]!r}, executed_at={p3 and p3[0][14]!r})")
    v2 = [r for r in rows[1:] if r and r[0] == VAL002]
    if len(v2) != 1:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {VAL002} rows {len(v2)} != 1")
    if v2[0][14] != snap_exec:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {VAL002} executed_at "
                 f"{v2[0][14]!r} != snapshot/036 executed_at {snap_exec!r} "
                 "(the ISSUE-P06-024 coupled state is broken)")
    if VR_FOLLOW_B20 not in v2[0][15]:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {VAL002} missing the B20 follow "
                 "marker (post-B20 state)")
    if VR_FOLLOW in v2[0][15]:
        sys.exit(f"ONE-SHOT GUARD: {tag}: {VAL002} follow marker "
                 f"{VR_FOLLOW!r} already present")
    return v2[0]


def _check_vr_post(rows, snap_exec, tag):
    """--verify surface: the coupled state moved to the v59 anchor; the
    v55/v56/v57/v58 follow markers stay as history."""
    p3 = [r for r in rows[1:] if r and r[0] == VR_P03]
    if len(p3) != 1 or p3[0][10] != "PASS" or p3[0][14] != VR_P03_TS:
        sys.exit(f"VERIFY FAIL: {VR_P03} drifted from the single-row "
                 f"{VR_P03_TS} PASS state")
    v2 = [r for r in rows[1:] if r and r[0] == VAL002]
    if len(v2) != 1 or v2[0][14] != snap_exec \
            or VR_FOLLOW not in v2[0][15] or VR_FOLLOW_B20 not in v2[0][15]:
        sys.exit(f"VERIFY FAIL: {VAL002} not at the coupled v59 follow state "
                 f"(rows={len(v2)}, executed_at={v2 and v2[0][14]!r} vs "
                 f"{snap_exec!r}, R1 marker="
                 f"{'present' if v2 and VR_FOLLOW in v2[0][15] else 'absent'}, "
                 f"B20 marker="
                 f"{'present' if v2 and VR_FOLLOW_B20 in v2[0][15] else 'absent'})")


# ------------------------------ self-test -----------------------------------

def _load_carrier():
    """Import the LIVE edited b20 carrier module (its numeric-consistency
    checker and the remediation additions are the objects of the
    verification). Module level is side-effect free (constants +
    self-asserts only)."""
    import importlib.util
    spec = importlib.util.spec_from_file_location(
        "p06_b20_register_carrier_r1", os.path.join(ROOT, CARRIER_REL))
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def run_self_test():
    # assert_cols: negatives then positives at the written widths
    for _rows, _n, _name in (([["h"] * 16, ["x"] * 15], 16, "neg-15col-reg"),
                             ([["h"] * 17, ["x"] * 16], 17, "neg-16col-it"),
                             ([["h"] * 14, ["x"] * 13], 14, "neg-13col-sh")):
        try:
            assert_cols(_rows, _n, "selftest-" + _name)
            sys.exit(f"SELF-TEST FAIL: short row accepted ({_name})")
        except SystemExit as e:
            if "col mismatch" not in str(e):
                raise
    try:
        assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-pos-16")
        assert_cols([["h"] * 17, ["ok"] * 17], 17, "selftest-pos-17")
        assert_cols([["h"] * 14, ["ok"] * 14], 14, "selftest-pos-14")
    except SystemExit as e:
        sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
    # upgrade_row (production function, pure entry): positives on BOTH the
    # evidence-row shape (note_exact) and the carrier-row shape (endswith),
    # then mutants
    T0 = "2026-12-31T00:00:00Z"
    _ev_spec = TARGET_EVIDENCE[0]
    ev1 = [_ev_spec["aid"], BATCH, BATCH, _ev_spec["fid"], "MOD-032",
           "FUNCTION_EVIDENCE", _ev_spec["path"], "JSON",
           _ev_spec["old_size"], _ev_spec["old_sha"], "1", PREV_ANCHOR,
           PREV_SESSION, EV_OLD_NOTE, "VERIFIED", ""]
    up = upgrade_row(ev1, _ev_spec, T0, _ev_spec["new_size"],
                     _ev_spec["new_sha"])
    assert up[0:8] == ev1[0:8], "identity columns drifted"
    assert up[4] == "MOD-032" and up[14] == "VERIFIED" and up[15] == "", \
        "VERIFIED/module/related drifted"
    assert up[8] == str(_ev_spec["new_size"]) and up[9] == _ev_spec["new_sha"]
    assert up[10] == "2" and up[11] == T0 and up[12] == SESSION
    assert up[13] == EV_OLD_NOTE + EV_NOTE_V2
    assert up[13].count("；v2（") == 1 \
        and up[13].endswith("sha/size 随写入重算")
    _car_spec = TARGET_CARRIER
    car1 = [_car_spec["aid"], BATCH, BATCH, "", "", "REGISTRATION_SCRIPT",
            CARRIER_REL, "PYTHON", _car_spec["old_size"], _car_spec["old_sha"],
            "1", PREV_ANCHOR, PREV_SESSION,
            "P06-B20 登记脚本（十六模块收官批沿 B14/B18/B19 先例……）" +
            _car_spec["old_note"], "VERIFIED", _car_spec["related"]]
    upc = upgrade_row(car1, _car_spec, T0, _car_spec["new_size"],
                      _car_spec["new_sha"])
    assert upc[0:8] == car1[0:8], "carrier identity columns drifted"
    assert upc[8] == str(_car_spec["new_size"]) \
        and upc[9] == _car_spec["new_sha"] and upc[10] == "2"
    assert upc[13] == car1[13] + _car_spec["new_note"]
    assert upc[15] == _car_spec["related"], "carrier related drifted"
    for _spec, _base, _tag in ((_ev_spec, ev1, "ev"), (_car_spec, car1, "car")):
        for _mtag, _mut, _msg in (
                ("wrong-id", lambda r: r.__setitem__(0, "ART-P06-9999"),
                 "upgrade_row called on"),
                ("already-v2", lambda r: r.__setitem__(10, "2"), "version"),
                ("old-sha-drift", lambda r: r.__setitem__(9, "0" * 64),
                 "v1 pin mismatch"),
                ("note-drift", lambda r: r.__setitem__(13, "x"),
                 "v1")):
            _r = _base[:]
            _mut(_r)
            try:
                upgrade_row(_r, _spec, T0, _spec["new_size"], _spec["new_sha"])
                sys.exit(f"SELF-TEST FAIL: upgrade mutant accepted "
                         f"({_tag}/{_mtag})")
            except SystemExit as e:
                if _msg not in str(e):
                    raise
        try:  # recomputed bytes == the v1 pin -> nothing to upgrade
            upgrade_row(_base, _spec, T0, int(_spec["old_size"]),
                        _spec["old_sha"])
            sys.exit(f"SELF-TEST FAIL: no-op upgrade accepted ({_tag})")
        except SystemExit as e:
            if "nothing to upgrade" not in str(e):
                raise
    # CRED_RE boundary (AGENTS §12): the shape mention passes, a real key
    # body is refused by the row scanner
    assert not CRED_RE.search("以 \"Bearer sk-…\" 形态硬编码")
    assert CRED_RE.search("Bearer sk-abc123DEFxyz456")
    scan_cred([["X", "fine"]], "selftest-cred-positive")
    try:
        scan_cred([["X", "body sk-abc123DEFxyz456"]], "selftest-cred-negative")
        sys.exit("SELF-TEST FAIL: credential body accepted")
    except SystemExit as e:
        if "credential-body" not in str(e):
            raise
    # 外审整改② carrier verification: drive the LIVE edited carrier's
    # numeric-consistency checker against PRODUCTION data — zero findings on
    # the real tree; runtime-injected wrong body numbers (the reviewed 323B
    # defect value) into an ISOLATED copy are detected and rejected
    carrier = _load_carrier()
    assert carrier.evidence_num_findings() == [], \
        "SELF-TEST FAIL: real-tree evidence numeric findings"
    _etd = tempfile.mkdtemp(prefix="p06b20r1evnum-")
    _saved_croot = carrier.ROOT
    try:
        os.makedirs(os.path.join(_etd, "tracking/csv"), exist_ok=True)
        shutil.copyfile(f"{ROOT}/tracking/csv/function_master.csv",
                        os.path.join(_etd, "tracking/csv/function_master.csv"))
        for f in carrier.FUNCS:
            for n in ("evidence.json", "metadata.json"):
                dst = os.path.join(_etd, "analysis/function_reports", f[0], n)
                os.makedirs(os.path.dirname(dst), exist_ok=True)
                shutil.copyfile(
                    f"{ROOT}/analysis/function_reports/{f[0]}/{n}", dst)
        _vp = os.path.join(_etd,
                           "analysis/function_reports/FUNC-0xd1cca0/evidence.json")
        _etxt = open(_vp, encoding="utf-8").read()
        assert "body 139B" in _etxt, \
            "SELF-TEST FAIL: the corrected 139B body missing from the copy"
        carrier.ROOT = _etd
        try:
            open(_vp, "w", encoding="utf-8").write(
                _etxt.replace("body 139B", "body 323B"))
            _f = carrier.evidence_num_findings()
            assert any(x[0] == "FUNC-0xd1cca0" and "body 323B" in x[1]
                       and "139" in x[1] for x in _f), _f
        finally:
            carrier.ROOT = _saved_croot
        assert carrier.evidence_num_findings() == []
    finally:
        shutil.rmtree(_etd, ignore_errors=True)
    # the remediation-(2) source-level asserts: the carrier really wires the
    # numeric layer into BOTH planes, really carries the R1 terminal pins,
    # and the tier-2 drill really contains the evidence-number injection
    csrc = open(os.path.join(ROOT, CARRIER_REL), encoding="utf-8").read()
    assert "problems.extend(evidence_num_findings())" in csrc, \
        "SELF-TEST FAIL: check_deliverables lacks the numeric wiring"
    _va = csrc.split("def verify_all", 1)[1].split("\ndef ", 1)[0]
    assert "evidence_num_findings(slots)" in _va \
        and "EVID-NUM CHECK" in _va, \
        "SELF-TEST FAIL: verify_all lacks the numeric layer/scope output"
    assert 'B20_SNAP_VER = "59"' in csrc and "B20_FINAL_ROWS = 3894" in csrc \
        and 'B20_REG_TAIL = "ART-P06-3816"' in csrc \
        and 'B20_R1_SESSION = "S-20261201-003"' in csrc, \
        "SELF-TEST FAIL: carrier run_verify lacks the R1 terminal pins"
    assert "证据数值校验端到端" in csrc and "TIER 2d" in csrc, \
        "SELF-TEST FAIL: the carrier drill lacks the evidence-number tier-2d"
    _drill = csrc.split("def run_test_verify_scan", 1)[1].split("\ndef ", 1)[0]
    assert '"--verify"' in _drill and "subprocess.run" in _drill \
        and "body 139B" in _drill and "body 323B" in _drill, \
        ("SELF-TEST FAIL: the carrier tier-2 drill does not launch the clone "
         "with an evidence-number injection (remediation ② unresolved)")
    # the carrier's --self-test, end-to-end (its numeric unit drill included)
    _r = subprocess.run([sys.executable, "-I",
                         os.path.join(ROOT, CARRIER_REL), "--self-test"],
                        capture_output=True, text=True)
    assert _r.returncode == 0 and "SELF-TEST PASS" in _r.stdout \
        and "证据数值校验-单元级" in _r.stdout, \
        (f"SELF-TEST FAIL: carrier --self-test failed: "
         f"{_r.stdout[-300:]} {_r.stderr[-300:]}")
    # read-only issue-plane helpers: positive on synthetic post-B20 rows,
    # negatives refused
    def _itrow(iid, disc):
        return [iid] + ["x"] * 7 + ["OPEN", disc, "",
                "sol " + (ISSUE_056_MARKER if iid == "ISSUE-P06-056" else
                          ISSUE_060_MARKER if iid == "ISSUE-P06-060" else
                          ISSUE_061_GATE), "", "arts",
                PREV_ANCHOR, PREV_ANCHOR, ""]
    _rows_ok = [["h"] * 17] + [_itrow("ISSUE-P06-056", "S-20261130-008"),
                               _itrow("ISSUE-P06-060", "S-20261130-012"),
                               _itrow("ISSUE-P06-061", "S-20261201-002")]
    check_issue_plane(_rows_ok, "selftest-it-positive", expect=3)
    for _tag, _iid, _mut in (
            ("061-closed", "ISSUE-P06-061", lambda r: r.__setitem__(8, "CLOSED")),
            ("061-created-ne-updated", "ISSUE-P06-061",
             lambda r: r.__setitem__(15, "x")),
            ("061-gate-missing", "ISSUE-P06-061",
             lambda r: r.__setitem__(11, "sol")),
            ("061-disc-drift", "ISSUE-P06-061",
             lambda r: r.__setitem__(9, "S-20261201-001")),
            ("060-gate-missing", "ISSUE-P06-060",
             lambda r: r.__setitem__(11, "sol")),
            ("056-gate-missing", "ISSUE-P06-056",
             lambda r: r.__setitem__(11, "sol"))):
        _rr = [_itrow(_iid, {"ISSUE-P06-056": "S-20261130-008",
                             "ISSUE-P06-060": "S-20261130-012",
                             "ISSUE-P06-061": "S-20261201-002"}[_iid])]
        _mut(_rr[0])
        try:
            check_issue_plane([["h"] * 17] + _rr, "selftest-it-" + _tag)
            sys.exit(f"SELF-TEST FAIL: issue-plane negative accepted ({_tag})")
        except SystemExit as e:
            if "PRECONDITION REFUSAL" not in str(e):
                raise
    # checkpoint apply: positive with exact field diff; negative on marker
    _ck = {"last_completed_task_id": PREV_TASK, "last_session_id": PREV_SESSION,
           "current_batch_id": CK_BATCH_PREV, "current_module_id": "MOD-028",
           "status": "P06_IN_PROGRESS", "notes": "seed", "next_session_plan":
           PREV_PLAN, "last_checkpoint_time": PREV_ANCHOR,
           "open_issue_ids": list(OPEN_ISSUE_IDS), "pending_task_ids": [],
           "blocked_task_ids": [], "current_phase": "P06_IN_PROGRESS"}
    T_ANCHOR[0] = T0
    _ckn = apply_checkpoint(_ck, T0)
    _diff = {k for k in set(_ck) | set(_ckn) if _ck.get(k) != _ckn.get(k)}
    assert _diff == {"last_session_id", "last_completed_task_id",
                     "last_checkpoint_time", "next_session_plan", "notes"}, _diff
    assert _ckn["current_batch_id"] == CK_BATCH_PREV \
        and _ckn["current_module_id"] == "MOD-028" \
        and _ckn["open_issue_ids"] == list(OPEN_ISSUE_IDS)
    _ck2 = json.loads(json.dumps(_ckn))
    try:
        apply_checkpoint(_ck2, T0)
        sys.exit("SELF-TEST FAIL: checkpoint R1 marker re-apply accepted")
    except SystemExit as e:
        if "already carry the R1 marker" not in str(e):
            raise
    _mf = {"status": "P06_IN_PROGRESS", "notes": "seed"}
    _mfn = apply_manifest(_mf, T0)
    assert _mf["status"] == _mfn["status"] and "(S-20261201-003" in _mfn["notes"]
    try:
        apply_manifest(_mfn, T0)
        sys.exit("SELF-TEST FAIL: manifest R1 marker re-apply accepted")
    except SystemExit as e:
        if "already carry the R1 marker" not in str(e):
            raise
    # production-data coverage: the LIVE pre-R1 checkpoint/manifest plus the
    # appended paragraphs (the drill-native path — catches §12 shapes in the
    # pre-existing record text interacting with this round's appends)
    _ck_live = json.load(open(f"{ROOT}/{CK}", encoding="utf-8"))
    _mf_live = json.load(open(f"{ROOT}/{MF}", encoding="utf-8"))
    assert "（S-20261201-003" not in _ck_live.get("notes", "")
    assert "(S-20261201-003" not in _mf_live.get("notes", "")
    assert apply_checkpoint(_ck_live, T0)["notes"].endswith(CK_R1_NOTE)
    assert apply_manifest(_mf_live, T0)["notes"].endswith(MF_R1_NOTE)
    # VR follow: positive + negatives on synthetic 16-col rows
    def _vr(vid, ts, result="PASS", notes="n"):
        return [vid, "STATIC_CONSISTENCY", "REPO", "", "t", "env", "bid", "rev",
                "exp", "act", result, "diff", "EV", "ART", ts, notes]
    _good = [["h"] * 16, _vr(VR_P03, VR_P03_TS),
             _vr(VAL002, PREV_ANCHOR,
                 notes="x" + VR_FOLLOW_B20)]
    got = _check_vr_pre(_good, PREV_ANCHOR, "selftest-vr-positive")
    assert got[14] == PREV_ANCHOR and VR_FOLLOW not in got[15]
    for _tag, _rows in (
            ("p03-wrong-ts", [["h"] * 16, _vr(VR_P03, "2026-11-30T04:35:35Z"),
                              _vr(VAL002, PREV_ANCHOR,
                                  notes="x" + VR_FOLLOW_B20)]),
            ("v2-decoupled", [["h"] * 16, _vr(VR_P03, VR_P03_TS),
                              _vr(VAL002, "2026-11-30T07:00:00Z",
                                  notes="x" + VR_FOLLOW_B20)]),
            ("v2-marked", [["h"] * 16, _vr(VR_P03, VR_P03_TS),
                           _vr(VAL002, PREV_ANCHOR,
                               notes="x" + VR_FOLLOW_B20 + VR_FOLLOW)]),
            ("b20-marker-missing", [["h"] * 16, _vr(VR_P03, VR_P03_TS),
                                    _vr(VAL002, PREV_ANCHOR, notes="x")]),
            ("v2-missing", [["h"] * 16, _vr(VR_P03, VR_P03_TS)])):
        try:
            _check_vr_pre(_rows, PREV_ANCHOR, "selftest-vr-" + _tag)
            sys.exit(f"SELF-TEST FAIL: VR negative accepted ({_tag})")
        except SystemExit as e:
            if "PRECONDITION REFUSAL" not in str(e) and "ONE-SHOT GUARD" not in str(e):
                raise
    _marked = _apply_vr_follow(_vr(VAL002, PREV_ANCHOR, notes="x" + VR_FOLLOW_B20))
    assert _marked[14] == T0 and VR_FOLLOW in _marked[15] \
        and VR_FOLLOW_B20 in _marked[15]
    try:
        _apply_vr_follow(_marked)
        sys.exit("SELF-TEST FAIL: double VR follow append accepted")
    except SystemExit as e:
        if "already present" not in str(e):
            raise
    T_ANCHOR[0] = ""
    # session row: production construction passes the validator; mutants refused
    T_ANCHOR[0] = "2026-12-01T00:00:00Z"
    row = build_sh_row("2026-12-01T00:00:00Z")
    validate_sh_row(row, "selftest-sh-positive", "2026-12-01")
    assert row[12] == NEW_PLAN and row[8] == row[9] == "0"
    for _tag, _mut in (
            ("wrong-session", lambda r: r.__setitem__(0, "S-20261201-002")),
            ("short", lambda r: r.__delitem__(13)),
            ("plan-drift", lambda r: r.__setitem__(12, PREV_PLAN)),
            ("counts-nonzero", lambda r: r.__setitem__(8, "3"))):
        _r = row[:]
        _mut(_r)
        try:
            validate_sh_row(_r, "selftest-sh-" + _tag, "2026-12-01")
            sys.exit(f"SELF-TEST FAIL: session-row mutant accepted ({_tag})")
        except SystemExit as e:
            if "session row invalid" not in str(e) and "columns != 14" not in str(e):
                raise
    T_ANCHOR[0] = ""
    # arithmetic pins
    assert FINAL_ROWS == REG_ROWS + 1
    assert SNAP_VER_NEW != SNAP_VER_PREV and SELF_AID == "ART-P06-3816"
    assert CARRIER_AID == "ART-P06-3815" and REG_TAIL_PREV == "ART-P06-3815"
    assert R3_SELF_AID == "ART-P06-3314"
    assert DRIFT_WANT == {s["aid"] for s in TARGETS} and len(DRIFT_WANT) == 15
    assert len(OPEN_ISSUE_IDS) == 10 and len(set(OPEN_ISSUE_IDS)) == 10
    assert iso_ok(PREV_ANCHOR) and PREV_ANCHOR == "2026-12-01T02:03:20Z"
    print("SELF-TEST PASS: assert_cols rejects 15/16/13-col rows and accepts "
          "well-formed 16/17/14-col rows; upgrade_row production function: "
          "the evidence-row v1->v2 positive (note_exact shape, module/"
          "VERIFIED/related verbatim) and the carrier-row v1->v2 positive "
          "(endswith shape) with four mutants + the no-op upgrade refused on "
          "both shapes; CRED_RE boundary: the 'Bearer sk-…' shape mention "
          "passes and a real key body is refused (AGENTS §12); 外审整改② "
          "carrier: the LIVE evidence_num_findings finds ZERO findings on the "
          "real tree and DETECTS the runtime-injected 323B body defect in an "
          "isolated copy (with the expected value named); the carrier source "
          "really wires the numeric layer into check_deliverables AND "
          "verify_all (explicit EVID-NUM scope output), carries the R1 "
          "terminal pins (036 v59/3894/ART-P06-3816/S-20261201-003) and the "
          "TIER 2d evidence-number end-to-end injection; the carrier "
          "--self-test passes end-to-end (subprocess, incl. the 证据数值校验-"
          "单元级 negative); issue-plane read-only helpers: positives pass and "
          "six negatives refused (061/060/056 gate sentences, OPEN, "
          "created==updated, discovered session); checkpoint/manifest applies "
          "move exactly the declared field sets and refuse the R1 marker "
          "re-apply; VR pre-contract: positive passes, five negatives refused "
          "and the single-row follow appends exactly once keeping the B20 "
          "marker; session row: production construction validates, four "
          "mutants refused; arithmetic 3894==3893+1, snapshot 58->59, tail "
          "3815->self 3816, carrier 3815, drift set == the 15 target rows, "
          "ten-issue open list")
    return


# ------------------------------ verify ---------------------------------------

def run_verify():
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != SELF_AID:
        sys.exit(f"VERIFY FAIL: registry not at the post-R1 state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]})")
    r36 = byid.get("ART-P06-036")
    if r36 is None or r36[10] != SNAP_VER_NEW:
        sys.exit(f"VERIFY FAIL: 036 version {r36 and r36[10]} != {SNAP_VER_NEW}")
    snap_path = f"{ROOT}/{SNAP}"
    if r36[8] != str(os.path.getsize(snap_path)) or r36[9] != sha256(snap_path):
        sys.exit("VERIFY FAIL: 036 row does not pin the on-disk snapshot")
    snap = json.load(open(snap_path, encoding="utf-8"))
    if snap.get("rows_total") != FINAL_ROWS or snap.get("result") != "PASS" \
            or snap.get("drift") != [] or snap.get("missing") != []:
        sys.exit(f"VERIFY FAIL: snapshot state "
                 f"({snap.get('rows_total')}/{snap.get('result')}/"
                 f"{len(snap.get('drift') or [])} drift)")
    anchor = r36[11]
    if snap.get("executed_at") != anchor:
        sys.exit("VERIFY FAIL: snapshot executed_at != 036 created_at")
    for spec in TARGETS:
        r = byid.get(spec["aid"])
        disk = open(os.path.join(ROOT, spec["path"]), "rb").read()
        if r is None or [r[8], r[9]] != [str(len(disk)),
                                         hashlib.sha256(disk).hexdigest()] \
                or r[10] != spec["new_ver"] or r[12] != SESSION or r[11] != anchor \
                or r[14] != "VERIFIED" or r[15] != spec["related"]:
            sys.exit(f"VERIFY FAIL: {spec['aid']} not at the expected upgraded "
                     "state (disk re-pin, session stamps, VERIFIED, related)")
        want_note = spec["new_note"]
        if not r[13].endswith(want_note) or spec["old_note"] not in r[13]:
            sys.exit(f"VERIFY FAIL: {spec['aid']} description append shape")
    if byid.get(SELF_AID) is None:
        sys.exit(f"VERIFY FAIL: {SELF_AID} missing")
    _assert_scripts_match_registry(byid)
    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results(verify)")
    _check_vr_post(vr, anchor, "VERIFY")
    it = read_csv(f"{ROOT}/{IT}")
    assert_cols(it, 17, "issue_tracker(verify)")
    check_issue_plane(it, "VERIFY")
    sh = read_csv(f"{ROOT}/{SH}")
    assert_cols(sh, 14, "session_history(verify)")
    shr = [r for r in sh[1:] if r and r[0] == SESSION]
    if len(shr) != 1:
        sys.exit(f"VERIFY FAIL: {SESSION} rows {len(shr)} != 1")
    validate_sh_row(shr[0], "VERIFY", anchor[:10])
    ck = json.load(open(f"{ROOT}/{CK}", encoding="utf-8"))
    if ck.get("last_completed_task_id") != TASK \
            or ck.get("last_session_id") != SESSION \
            or ck.get("current_batch_id") != CK_BATCH_PREV \
            or ck.get("next_session_plan") != NEW_PLAN \
            or ck.get("last_checkpoint_time") != anchor \
            or not ck.get("notes", "").endswith(CK_R1_NOTE) \
            or ck.get("open_issue_ids") != OPEN_ISSUE_IDS \
            or ck.get("pending_task_ids") != [] \
            or ck.get("blocked_task_ids") != []:
        sys.exit("VERIFY FAIL: checkpoint not at the R1 post-state")
    mf = json.load(open(f"{ROOT}/{MF}", encoding="utf-8"))
    if mf.get("status") != "P06_IN_PROGRESS" \
            or not mf.get("notes", "").endswith(MF_R1_NOTE):
        sys.exit("VERIFY FAIL: manifest not at the R1 post-state")
    scan_cred([shr[0]], "VERIFY")
    # the carrier's FULL --verify surface at the R1 terminal state (L1+L2,
    # the R1 evidence numeric-consistency layer executed with 0 mismatch, the
    # §12 writing-plane scan, the stale-caliber plane, the v59/3894/3816
    # pins, the bare validator) — remediation ② is only closed when the
    # negative drill exercises the REAL path AND the carrier --verify is
    # genuinely green at the current terminal state
    cv = subprocess.run([sys.executable, "-I", os.path.join(ROOT, CARRIER_REL),
                         "--verify", "--root", ROOT],
                        capture_output=True, text=True)
    if cv.returncode != 0:
        sys.exit(f"VERIFY FAIL: carrier --verify rc={cv.returncode}: "
                 f"{cv.stdout[-300:]} {cv.stderr[-300:]}")
    assert "EVID-NUM CHECK PASS" in cv.stdout, \
        ("VERIFY FAIL: the carrier --verify passed without executing the "
         "evidence numeric-consistency layer (EVID-NUM CHECK PASS missing)")
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: bare validator rc={g.returncode}: {g.stdout[-300:]}")
    print(f"VERIFY PASS: registry {FINAL_ROWS} rows tail {SELF_AID}; the 14 "
          f"FUNCTION_EVIDENCE rows and the carrier {CARRIER_AID} at v2 with "
          f"disk-recomputed size/sha, the appended v2 notes (整改① 勘误句/"
          f"整改② 校验器句), session stamps, VERIFIED and untouched columns "
          f"verbatim; {SELF_AID} self-registered (REMEDIATION_SCRIPT, "
          f"reg==disk) and the b19-r3 script row {R3_SELF_AID} reg==disk "
          f"(untouched); 036 v59 pinning the on-disk v59 snapshot "
          f"({FINAL_ROWS} rows PASS 0 drift); four-way anchor coupling at "
          f"{anchor}; VAL-P06-002 following v59 with the follow marker "
          f"(v58 history kept), VAL-P03-002 untouched; issue plane at the "
          f"post-B20 state read-only (103 rows, 061 gate sentence/OPEN/"
          f"created==updated, 056/060 markers); {SESSION} session row valid; "
          f"checkpoint/manifest at the R1 post-state; carrier --verify FULL "
          f"PASS at the R1 terminal state (incl. the EXECUTED evidence "
          f"numeric-consistency layer with 0 mismatch, the §12 writing-plane "
          f"scan and the v59/3894/3816 pins); bare validator 0 drift")


# --------------------------- read-only prestate report -----------------------

def run_check_deliverables():
    """--check-deliverables: read-only report of the R1 pre-state (the 14
    evidence rows + the carrier row at their pinned v1 states while the disk
    bytes sit at the NEW pins, the new numeric check over the REAL tree, the
    whole registration plane, the read-only issue plane, idempotency
    markers). Exit 0 iff production may proceed."""
    ok = True

    def rep(name, cond, detail=""):
        nonlocal ok
        print(f"  [{'PASS' if cond else 'FAIL'}] {name}" + (f" — {detail}" if detail else ""))
        ok = ok and cond

    print(f"CHECK-DELIVERABLES against {ROOT}")
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar[1:]}
    r36 = byid.get("ART-P06-036")
    rep(f"registry rows == {REG_ROWS}", len(ar) - 1 == REG_ROWS, str(len(ar) - 1))
    rep(f"registry tail == {REG_TAIL_PREV}", ar[-1][0] == REG_TAIL_PREV, ar[-1][0])
    rep(f"{SELF_AID} free", SELF_AID not in byid)
    rep(f"036 v{SNAP_VER_PREV}", r36 is not None and r36[10] == SNAP_VER_PREV,
        r36 and r36[10])
    for spec in TARGETS:
        r = byid.get(spec["aid"])
        at_old = (r is not None and r[10] == spec["old_ver"]
                  and r[8] == spec["old_size"] and r[9] == spec["old_sha"]
                  and (r[13] == spec["old_note"] if spec["note_exact"]
                       else r[13].endswith(spec["old_note"]))
                  and r[14] == "VERIFIED" and r[15] == spec["related"]
                  and r[11] == PREV_ANCHOR and r[12] == PREV_SESSION)
        kind = "carrier row" if spec is TARGET_CARRIER else "evidence row"
        rep(f"{spec['aid']} ({kind}) at the pinned v1 pre-upgrade state "
            f"(the registered OLD bytes — the 14-row v1 old-value precheck)",
            at_old, r and f"v{r[10]} {r[8]}B")
    try:
        _disk_target_check("check-deliverables")
        rep("all 15 target files' disk bytes == the remediation pins (the "
            "corrected evidence bytes + the R1-edited carrier)", True)
    except SystemExit as e:
        rep("target disk pins", False, str(e))
    try:
        _assert_scripts_match_registry(byid)
        rep(f"b19-r3 script row {R3_SELF_AID} reg==disk (untouched)", True)
    except SystemExit as e:
        rep("earlier-round script integrity", False, str(e))
    snap_path = f"{ROOT}/{SNAP}"
    try:
        snap = json.load(open(snap_path, encoding="utf-8"))
    except (json.JSONDecodeError, UnicodeDecodeError, OSError):
        snap = {}
    rep(f"snapshot at v{SNAP_VER_PREV} PASS 0-drift {REG_ROWS}",
        snap.get("rows_total") == REG_ROWS and snap.get("result") == "PASS"
        and snap.get("drift") == [] and snap.get("missing") == [],
        f"{snap.get('rows_total')}/{snap.get('result')}")
    rep("snapshot executed_at == 036 created_at",
        snap.get("executed_at") == (r36 and r36[11]),
        f"{snap.get('executed_at')} vs {r36 and r36[11]}")
    if r36 is not None:
        rep("on-disk snapshot file == the 036 v58 pin",
            str(os.path.getsize(snap_path)) == r36[8] and sha256(snap_path) == r36[9])
    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results(pre)")
    try:
        _check_vr_pre(vr, snap.get("executed_at"), "check-deliverables")
        rep(f"VR coupling: {VR_P03} single row @{VR_P03_TS} PASS + {VAL002} "
            "executed_at == snapshot, B20 marker present, no R1 follow "
            "marker", True)
    except SystemExit as e:
        rep("VR coupling", False, str(e))
    it = read_csv(f"{ROOT}/{IT}")
    try:
        check_issue_plane(it, "check-deliverables")
        rep("issue plane at the post-B20 state (103 rows, 061 gate sentence/"
            "OPEN/created==updated, 056 B18 + 060 B19 markers) — READ-ONLY "
            "this round", True)
    except SystemExit as e:
        rep("issue plane pre-state", False, str(e))
    sh = read_csv(f"{ROOT}/{SH}")
    assert_cols(sh, 14, "session_history(pre)")
    rep(f"{SESSION} free in session_history",
        not any(r and r[0] == SESSION for r in sh[1:]))
    ck = json.load(open(f"{ROOT}/{CK}", encoding="utf-8"))
    rep(f"checkpoint at {PREV_TASK}/{PREV_SESSION}/{CK_BATCH_PREV}",
        ck.get("last_completed_task_id") == PREV_TASK
        and ck.get("last_session_id") == PREV_SESSION
        and ck.get("current_batch_id") == CK_BATCH_PREV,
        f"{ck.get('last_completed_task_id')}/{ck.get('last_session_id')}/"
        f"{ck.get('current_batch_id')}")
    rep("checkpoint open list == the ten issues, pending/blocked empty",
        ck.get("open_issue_ids") == OPEN_ISSUE_IDS
        and ck.get("pending_task_ids") == [] and ck.get("blocked_task_ids") == [])
    rep("checkpoint next_session_plan at the pre-R1 pin",
        ck.get("next_session_plan") == PREV_PLAN)
    mf = json.load(open(f"{ROOT}/{MF}", encoding="utf-8"))
    rep("manifest status P06_IN_PROGRESS without the R1 marker",
        mf.get("status") == "P06_IN_PROGRESS"
        and "(S-20261201-003" not in mf.get("notes", ""))
    live = byid
    for rel, aid in OVERLAY_PINNED:
        row = live.get(aid)
        blob = open(os.path.join(ROOT, rel), "rb").read()
        rep(f"overlay pin {rel}",
            row is not None and hashlib.sha256(blob).hexdigest() == row[9]
            and str(len(blob)) == row[8])
    # the NEW numeric check over the REAL tree (the live edited carrier's
    # implementation): zero mismatch asserted — remediation ② is real before
    # this round registers it
    try:
        carrier = _load_carrier()
        f = carrier.evidence_num_findings()
        rep("the R1 evidence numeric-consistency check over the REAL tree: "
            "100 evidence files × numeric claims vs metadata+function_master "
            "→ 0 mismatch", f == [], "; ".join(f"{a}: {b}" for a, b in f[:4]))
    except SystemExit as e:
        rep("live carrier numeric check", False, str(e))
    rc, drift = _bare_validator_drift("check-deliverables")
    rep(f"bare validator drift set == exactly the 15 target rows "
        f"(14 evidence + the carrier {CARRIER_AID})",
        rc != 0 and drift == DRIFT_WANT,
        f"rc={rc}, drift={sorted(drift)}")
    print("CHECK-DELIVERABLES: " + ("CLEAN — production run may proceed" if ok
                                    else "NOT CLEAN — fix the FAIL lines above first"))
    sys.exit(0 if ok else 1)


# ------------------------------ drills ---------------------------------------

def _overlay_test_tree(td):
    """Drill tree = git archive BASE_COMMIT (the post-B20 tree) +
    version-pinned shared scripts + the EDITED b20 carrier + the 14 corrected
    evidence files + THIS script. The base tree's registry legitimately still
    pins the OLD (pre-remediation) bytes of exactly those 15 rows — that
    drift set IS the R1 pre-state; only the shared 035/046 scripts are
    pin-checked (R16 discipline applies to the shared infrastructure and to
    the self row, checked in main)."""
    subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                   stdout=open(os.path.join(td, "base.tar"), "wb"))
    subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
    live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
    overlay = list(OVERLAY_PINNED)
    overlay.append((CARRIER_REL, None))
    overlay.append((SCRIPT_REL, None))
    overlay += [(s["path"], None) for s in TARGET_EVIDENCE]
    for rel, aid in overlay:
        blob = open(os.path.join(ROOT, rel), "rb").read()
        if aid is not None:
            row = live[aid]
            if hashlib.sha256(blob).hexdigest() != row[9] \
                    or str(len(blob)) != row[8]:
                sys.exit(f"DRILL FAIL: version pinning: {rel} does not match "
                         f"registry row {aid} (sha256/size)")
        dst = os.path.join(td, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        open(dst, "wb").write(blob)


def _write_csv(path, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)


def _assert_untouched(td, pre):
    for x in TOUCHED:
        now = open(os.path.join(td, x), "rb").read()
        assert now == pre[x], f"TOUCHED file modified: {x}"


def _run_in_tree(td, T, *extra):
    return subprocess.run([sys.executable, "-I",
                           os.path.join(td, SCRIPT_REL),
                           T, "--root", td, *extra],
                          capture_output=True, text=True, cwd=td)


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p06b20r1refusal-")
    try:
        # scenario a: pre-existing ART-P06-3816 self row -> ONE-SHOT GUARD
        def fresh():
            shutil.rmtree(td, ignore_errors=True)
            os.makedirs(td)
            _overlay_test_tree(td)

        def expect_refusal(needle):
            # pre is snapshotted AFTER the scenario's mutation (the mutated
            # state is the state the refusal must leave untouched)
            pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
            r = _run_in_tree(td, T)
            assert r.returncode != 0, \
                f"REFUSAL FAIL: exit 0 (stderr={r.stderr[-400:]})"
            assert needle in r.stderr, \
                f"REFUSAL FAIL: message missing (stderr={r.stderr[-400:]})"
            _assert_untouched(td, pre)

        fresh()
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        rows.append([SELF_AID, TASK, BATCH, "", "", "REMEDIATION_SCRIPT",
                     SCRIPT_REL, "PYTHON", "1", "0" * 64, "1", T, SESSION,
                     "seed", "VERIFIED", ""])
        _write_csv(regp, rows)
        expect_refusal("ONE-SHOT GUARD")
        # scenario b: the carrier row ART-P06-3815 already v2 (partially
        # executed run)
        fresh()
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        for r_ in rows[1:]:
            if r_[0] == CARRIER_AID:
                r_[10] = "2"
        _write_csv(regp, rows)
        expect_refusal("ONE-SHOT GUARD")
        # scenario c: one evidence row already v2
        fresh()
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        for r_ in rows[1:]:
            if r_[0] == TARGET_EVIDENCE[0]["aid"]:
                r_[10] = "2"
        _write_csv(regp, rows)
        expect_refusal("ONE-SHOT GUARD")
        # scenario d: VAL-P06-002 R1 follow marker pre-present
        fresh()
        vrp = os.path.join(td, VR)
        rows = read_csv(vrp)
        for r_ in rows[1:]:
            if r_ and r_[0] == VAL002:
                r_[15] = r_[15] + VR_FOLLOW
        _write_csv(vrp, rows)
        expect_refusal("ONE-SHOT GUARD")
        # scenario e: checkpoint already at the R1 task
        fresh()
        ckp = os.path.join(td, CK)
        ckd = json.load(open(ckp, encoding="utf-8"))
        ckd["last_completed_task_id"] = TASK
        open(ckp, "w", encoding="utf-8").write(
            json.dumps(ckd, ensure_ascii=False, indent=2) + "\n")
        expect_refusal("ONE-SHOT GUARD")
        # scenario f: manifest notes already carry the R1 marker
        fresh()
        mfp = os.path.join(td, MF)
        mfd = json.load(open(mfp, encoding="utf-8"))
        mfd["notes"] = mfd.get("notes", "") + "(S-20261201-003"
        open(mfp, "w", encoding="utf-8").write(
            json.dumps(mfd, ensure_ascii=False, indent=2) + "\n")
        expect_refusal("ONE-SHOT GUARD")
        # scenario g: a target file's disk bytes drifted from the pin ->
        # PRECONDITION
        fresh()
        open(os.path.join(td, TARGET_EVIDENCE[0]["path"]), "ab").write(b"tampered\n")
        expect_refusal("PRECONDITION REFUSAL")
        # scenario h: the drift set grew beyond the 15 target rows (a
        # registered file OUTSIDE this round's scope and outside the reg==disk
        # assertions tampered — the b15 registrar row ART-P06-2438) ->
        # PRECONDITION from the drift-set check
        fresh()
        open(os.path.join(td, "automation/scripts/p06_b15_register.py"),
             "ab").write(b"tampered\n")
        expect_refusal("PRECONDITION REFUSAL")
        print("REFUSAL-TEST PASS: pre-seeded ART-P06-3816 row / ART-P06-3815 "
              "pre-upgraded to v2 / one evidence row pre-upgraded to v2 / "
              "VAL-P06-002 R1 follow marker pre-present / checkpoint already "
              "at P06-B20-R1 / manifest notes R1 marker pre-present -> "
              "ONE-SHOT GUARD; a target file's disk bytes drifted from the "
              "pin / the drift set grown beyond the 15 target rows -> "
              "PRECONDITION REFUSAL; all eight runs left every TOUCHED file "
              "byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def _norm_tree_bytes(blob, tree):
    return blob.replace(tree.encode(), b"<TREE>")


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p06b20r1rollback-a-")
    prod_ran = None
    td_b = None
    try:
        live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
        row = live.get(SELF_AID)
        prod_ran = (row is not None
                    and hashlib.sha256(open(os.path.abspath(__file__), "rb").read())
                    .hexdigest() == row[9])
        if not prod_ran:
            # pre-production: production-tree equality is impossible (the R1
            # records are not in the production tree yet) — assert determinism
            # across two independent drill trees instead, and say so
            td_b = tempfile.mkdtemp(prefix="p06b20r1rollback-b-")
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        base_counts = {x: len(base[x].splitlines()) for x in (REG, VR, SH)}
        assert base_counts[REG] == REG_ROWS + 1, base_counts  # header + 3893 rows
        # round 1: injected final-gate failure -> byte-level rollback
        r1 = _run_in_tree(td, T, "--inject-final-gate")
        assert r1.returncode != 0, "ROLLBACK-TEST FAIL: injected run exited 0"
        _assert_untouched(td, base)
        for x, n in base_counts.items():
            assert len(open(os.path.join(td, x), "rb").read().splitlines()) == n, \
                f"ROLLBACK-TEST FAIL: row count changed: {x}"
        # round 2: clean retry -> success; then the tree's own post-state
        # --verify must PASS — and THIS script's --verify gates the carrier's
        # full --verify surface at the R1 terminal state (L1+L2, the R1
        # numeric layer, the §12 scan, the v59/3894/3816 pins; the B15-R1
        # lesson; this in-tree verify is what catches a missed Phase-1
        # transform that determinism comparison alone cannot see)
        r2 = _run_in_tree(td, T)
        assert r2.returncode == 0, f"ROLLBACK-TEST FAIL: retry failed: {r2.stderr[-600:]}"
        rv = _run_in_tree(td, T, "--verify")
        assert rv.returncode == 0, \
            f"ROLLBACK-TEST FAIL: in-tree --verify failed: {rv.stderr[-600:]}"
        if prod_ran:
            for rel in TOUCHED:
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
                            if j in (8, 9):  # snapshot size/sha carry root
                                continue
                            assert xa[j] == xb[j], \
                                f"ROLLBACK-TEST FAIL: registry 036 row col{j}: {xa[j]!r} vs {xb[j]!r}"
                    continue
                if test != prod:
                    test2 = test.replace(td.encode(), ROOT.encode())
                    assert test2 == prod, \
                        f"ROLLBACK-TEST FAIL: changeset differs from production: {rel}"
        else:
            _overlay_test_tree(td_b)
            r2b = _run_in_tree(td_b, T)
            assert r2b.returncode == 0, \
                f"ROLLBACK-TEST FAIL: determinism tree run failed: {r2b.stderr[-600:]}"
            rvb = _run_in_tree(td_b, T, "--verify")
            assert rvb.returncode == 0, \
                f"ROLLBACK-TEST FAIL: determinism-tree in-tree --verify failed: {rvb.stderr[-600:]}"
            for rel in TOUCHED:
                ta = open(os.path.join(td, rel), "rb").read()
                tb = open(os.path.join(td_b, rel), "rb").read()
                if rel == SNAP:
                    aj = json.loads(ta)
                    bj = json.loads(tb)
                    aj.pop("root_used", None)
                    bj.pop("root_used", None)
                    assert aj == bj, f"ROLLBACK-TEST FAIL: snapshot determinism diff: {rel}"
                    continue
                if rel == REG:
                    ra = list(csv.reader(_norm_tree_bytes(ta, td).decode().splitlines()))
                    rb = list(csv.reader(_norm_tree_bytes(tb, td_b).decode().splitlines()))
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
                ta2 = _norm_tree_bytes(ta, td)
                tb2 = _norm_tree_bytes(tb, td_b)
                assert ta2 == tb2, f"ROLLBACK-TEST FAIL: determinism diff: {rel}"
        # round 3: one-shot guard rerun refusal
        r3 = _run_in_tree(td, T)
        assert r3.returncode != 0, "RERUN-TEST FAIL: rerun exited 0"
        assert "ONE-SHOT GUARD" in r3.stderr, \
            f"RERUN-TEST FAIL: guard message missing ({r3.stderr[-400:]})"
        if prod_ran:
            print("ROLLBACK-TEST PASS: injected final-gate failure rolled back every TOUCHED "
                  "file byte-identically and preserved row counts; clean retry succeeded with "
                  "the tree's own post-state --verify PASS (gating the carrier's full "
                  "--verify at the R1 terminal state, incl. the executed evidence "
                  "numeric-consistency layer); changeset byte-equal to the production "
                  "tree (root/path normalization only); third run refused by the "
                  "one-shot guard")
        else:
            print("ROLLBACK-TEST PASS (PRE-PRODUCTION MODE): injected final-gate failure "
                  "rolled back every TOUCHED file byte-identically and preserved row counts; "
                  "clean runs succeeded in two independent drill trees with byte-identical "
                  "changesets and in-tree post-state --verify PASS in BOTH trees (gating "
                  "the carrier's full --verify incl. the R1 numeric layer; determinism "
                  "proxy — production-tree equality deferred until the R1 runs in "
                  "production; path normalization only); third run refused by the "
                  "one-shot guard")
    finally:
        shutil.rmtree(td, ignore_errors=True)
        if td_b is not None:
            shutil.rmtree(td_b, ignore_errors=True)


# ---------------------------------- main ------------------------------------

def main():
    global ROOT
    args = sys.argv[1:]
    if "--self-test" in args:
        run_self_test()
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
        run_verify()
        return
    if "--check-deliverables" in args:
        run_check_deliverables()
        return

    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit("usage: p06_b20_r1_register.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert iso_ok(T), T
    TODAY = T[:10]

    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    if "--test-rollback" in args:
        run_test_rollback(T)
        return
    inject_gate = "--inject-final-gate" in args
    T_ANCHOR[0] = T

    # ---- ONE-SHOT pre-flight: registration-plane record classes, BEFORE any write ----
    _hits = []
    if SELF_AID in reg_byid:
        _hits.append(f"artifact_registry: {SELF_AID}")
    _r3815 = reg_byid.get(CARRIER_AID)
    if _r3815 is not None and _r3815[10] != "1":
        _hits.append(f"artifact_registry: {CARRIER_AID} already v{_r3815[10]}")
    _r14 = [r for r in ar0[1:] if r and r[0] in {s["aid"] for s in TARGET_EVIDENCE}
            and r[10] != "1"]
    if _r14:
        _hits.append("artifact_registry evidence rows already v2: "
                     + "/".join(r[0] for r in _r14))
    if any(r and r[0] == SESSION for r in read_csv(f"{ROOT}/{SH}")[1:]):
        _hits.append(f"session_history: {SESSION}")
    _ck0 = json.load(open(f"{ROOT}/{CK}", encoding="utf-8"))
    if _ck0.get("last_completed_task_id") == TASK:
        _hits.append(f"checkpoint: last_completed_task_id already {TASK}")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") == FINAL_ROWS or \
            (reg_byid.get("ART-P06-036") or ["", "", "", "", "", "", "", "", "", "", ""])[10] == SNAP_VER_NEW:
        _hits.append(f"snapshot/036: already at v{SNAP_VER_NEW}")
    _mf0 = json.load(open(f"{ROOT}/{MF}", encoding="utf-8"))
    if "(S-20261201-003" in _mf0.get("notes", ""):
        _hits.append("manifest: notes already carry the R1 marker")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: continue exactly from the P06-B20 post-registration state ----
    if _ck0.get("last_completed_task_id") != PREV_TASK \
            or _ck0.get("last_session_id") != PREV_SESSION \
            or _ck0.get("current_batch_id") != CK_BATCH_PREV:
        sys.exit(f"PRECONDITION REFUSAL: checkpoint not at the {PREV_TASK} state "
                 f"(last={_ck0.get('last_completed_task_id')}, "
                 f"session={_ck0.get('last_session_id')}, "
                 f"batch={_ck0.get('current_batch_id')})")
    if _ck0.get("pending_task_ids") != [] or _ck0.get("blocked_task_ids") != [] \
            or _ck0.get("open_issue_ids") != OPEN_ISSUE_IDS:
        sys.exit(f"PRECONDITION REFUSAL: pending/blocked/open drifted "
                 f"(pending={_ck0.get('pending_task_ids')}, "
                 f"blocked={_ck0.get('blocked_task_ids')}, "
                 f"open={_ck0.get('open_issue_ids')})")
    if _ck0.get("next_session_plan") != PREV_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint next_session_plan drifted "
                 "(not at the B20 pre-review pin)")
    if "（S-20261201-003" in _ck0.get("notes", ""):
        sys.exit("ONE-SHOT GUARD: checkpoint notes already carry the R1 marker")
    _r036 = reg_byid.get("ART-P06-036")
    if _r036 is None or _r036[10] != SNAP_VER_PREV:
        sys.exit(f"PRECONDITION REFUSAL: 036 snapshot version "
                 f"{_r036 and _r036[10]} != {SNAP_VER_PREV}")
    if len(ar0) - 1 != REG_ROWS or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={ar0[-1][0]}; expected "
                 f"{REG_ROWS} / {REG_TAIL_PREV})")
    if _snap0.get("rows_total") != REG_ROWS or _snap0.get("result") != "PASS" \
            or _snap0.get("drift") != [] or _snap0.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: VAL-P06-002 snapshot state drifted "
                 f"(rows_total={_snap0.get('rows_total')}, result={_snap0.get('result')}, "
                 f"drift={len(_snap0.get('drift') or [])}, missing={len(_snap0.get('missing') or [])}; "
                 f"expected v{SNAP_VER_PREV} {REG_ROWS}-row 0-drift PASS)")
    if _snap0.get("executed_at") != _r036[11]:
        sys.exit(f"PRECONDITION REFUSAL: snapshot executed_at "
                 f"{_snap0.get('executed_at')!r} != 036 created_at {_r036[11]!r}")
    # the recorded v58 snapshot is history now: the disk snapshot FILE must
    # still be the one 036 pins (size/sha), proving no one regenerated it
    if str(os.path.getsize(f"{ROOT}/{SNAP}")) != _r036[8] \
            or sha256(f"{ROOT}/{SNAP}") != _r036[9]:
        sys.exit("PRECONDITION REFUSAL: on-disk snapshot file does not match the "
                 "036 v58 pin (a stale or regenerated snapshot is in place)")
    if _r036[11] != PREV_ANCHOR or _r036[12] != PREV_SESSION:
        sys.exit(f"PRECONDITION REFUSAL: 036 stamps {_r036[11]!r}/{_r036[12]!r} "
                 f"!= the B20 anchor/session {PREV_ANCHOR!r}/{PREV_SESSION!r}")
    # every target row must sit at the exact pinned v1 pre-upgrade state
    for spec in TARGETS:
        r = reg_byid.get(spec["aid"])
        if r is None or r[1] != spec["task_id"] or r[2] != spec["batch_id"] \
                or r[5] != spec["type"] or r[6] != spec["path"] or r[7] != spec["fmt"] \
                or r[10] != spec["old_ver"] or r[8] != spec["old_size"] \
                or r[9] != spec["old_sha"] or r[14] != "VERIFIED" \
                or r[15] != spec["related"] or r[11] != PREV_ANCHOR \
                or r[12] != PREV_SESSION:
            sys.exit(f"PRECONDITION REFUSAL: {spec['aid']} not at the pinned "
                     f"v1 pre-upgrade state (row={r})")
        if spec["note_exact"]:
            if r[13] != spec["old_note"]:
                sys.exit(f"PRECONDITION REFUSAL: {spec['aid']} description "
                         f"{r[13]!r} != the v1 pin")
        elif not r[13].endswith(spec["old_note"]):
            sys.exit(f"PRECONDITION REFUSAL: {spec['aid']} description does "
                     "not end at the v1 append pin")
    # the remediated files + the edited carrier bytes must be on disk (the pins)
    _disk_target_check("production")
    # the issue plane must be at the post-B20 state (read-only; ZERO writes)
    check_issue_plane(read_csv(f"{ROOT}/{IT}"), "issue_tracker(pre)")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _check_vr_pre(_vr0, _snap0.get("executed_at"), "validation_results(pre)")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        sys.exit(f"PRECONDITION REFUSAL: session_history already carries {SESSION}")
    _assert_scripts_match_registry(reg_byid)
    for rel, aid in OVERLAY_PINNED:
        row = reg_byid.get(aid)
        blob = open(os.path.join(ROOT, rel), "rb").read()
        if row is None or hashlib.sha256(blob).hexdigest() != row[9] \
                or str(len(blob)) != row[8]:
            sys.exit(f"PRECONDITION REFUSAL: shared script {rel} does not match "
                     f"registry row {aid}")
    # the ONLY registry-plane drift allowed is the 15 target rows this script fixes
    gate_rc, drift = _bare_validator_drift("pre-flight")
    if drift != DRIFT_WANT:
        sys.exit(f"PRECONDITION REFUSAL: bare-validator drift set {sorted(drift)} "
                 f"!= exactly {sorted(DRIFT_WANT)} — the file plane has moved "
                 "beyond this script's registered scope; re-coordinate before "
                 "running")

    # ================= Phase 1: read-only build =================
    new_ar = [row[:] for row in ar0]
    for spec in TARGETS:
        i_t = next(i for i, rr in enumerate(new_ar) if rr[0] == spec["aid"])
        tdisk = open(os.path.join(ROOT, spec["path"]), "rb").read()
        new_ar[i_t] = upgrade_row(new_ar[i_t], spec, T, len(tdisk),
                                  hashlib.sha256(tdisk).hexdigest())
    assert sum(1 for rr in new_ar if rr[0] == SELF_AID) == 0
    new_ar.append(build_self_row(T))
    assert_cols(new_ar, 16, "artifact_registry(new)")
    assert len(new_ar) - 1 == FINAL_ROWS and new_ar[-1][0] == SELF_AID
    assert new_ar[-1][8] == str(os.path.getsize(os.path.abspath(__file__)))
    _r036n = next(rr for rr in new_ar if rr[0] == "ART-P06-036")
    assert _r036n[10] == SNAP_VER_PREV  # still v58 in the Phase-1 build

    new_ck = apply_checkpoint(_ck0, T)
    new_mf = apply_manifest(_mf0, T)

    new_vr = [row[:] for row in _vr0]
    v2i = [i for i, rr in enumerate(new_vr[1:], 1) if rr[0] == VAL002]
    assert len(v2i) == 1
    new_vr[v2i[0]] = _apply_vr_follow(new_vr[v2i[0]])
    assert_cols(new_vr, 16, "validation_results(new)")
    _chg = [(k, j) for k, (a, b) in enumerate(zip(_vr0, new_vr))
            for j in range(16) if a[j] != b[j]]
    assert _chg == [(v2i[0], 14), (v2i[0], 15)], \
        f"validation_results diff drifted (expected the single {VAL002} row): {_chg}"

    new_sh = [row[:] for row in _sh0]
    sh_row = build_sh_row(T)
    validate_sh_row(sh_row, "BUILD", TODAY)
    new_sh.append(sh_row)
    assert_cols(new_sh, 14, "session_history(new)")
    assert not any(rr[0] == SESSION for rr in new_sh[:-1])
    scan_cred(new_ar[-1:] + new_sh[-1:], "BUILD")

    # ============ Transaction: writes + snapshot + final gate in one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: registry with the 15 v2 rows + self row (036 still v58) ----
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final-1)")
        proc = subprocess.run([sys.executable, "-I",
                               f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, FINAL_ROWS, T)
        # ---- Phase 3: re-pin 036 -> v59, then VR + SH + CK + MF ----
        byid2 = {rr[0]: i for i, rr in enumerate(new_ar)}
        r36 = new_ar[byid2["ART-P06-036"]]
        assert r36[10] == SNAP_VER_PREV, r36[10]
        r36[8] = str(os.path.getsize(snap_path))
        r36[9] = sha256(snap_path)
        r36[10] = SNAP_VER_NEW
        r36[11] = T
        r36[12] = SESSION
        r36[13] = (f"VAL-P06-002 验证记录（v{SNAP_VER_NEW}：P06-B20-R1 最终文件集重生成，"
                   "行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate "
                   "全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r36[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final-2)")
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/{CK}",
                             json.dumps(new_ck, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/{MF}",
                             json.dumps(new_mf, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        # ---- Final gate: bare validator READ-ONLY, INSIDE the envelope; ----
        # ---- sole success confirmation (3894 rows, 0 drift)              ----
        gate_rc = 1  # test-only injection (identical production code path)
        if not inject_gate:
            gate = subprocess.run([sys.executable, "-I",
                                   f"{ROOT}/automation/validators/p06_validate_registry.py"],
                                  capture_output=True, text=True)
            gate_rc = gate.returncode
            if gate_rc != 0:
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b20r1gate-"), "gate.json")
                subprocess.run([sys.executable, "-I",
                                f"{ROOT}/automation/validators/p06_validate_registry.py",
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
    print(f"OK P06-B20-R1 records written with anchor {T} (session {SESSION})")
    print(f"  14 FUNCTION_EVIDENCE rows + {CARRIER_AID} upgraded v1->v2 in place "
          f"(disk-recomputed pins, appended v2 notes, VERIFIED/untouched "
          f"columns verbatim); {SELF_AID} self-registered (REMEDIATION_SCRIPT, "
          f"reg==disk); registry rows_total={FINAL_ROWS}")
    print(f"  036 snapshot v{SNAP_VER_PREV}->v{SNAP_VER_NEW} (gate-validated, "
          f"{FINAL_ROWS} rows 0 drift); VAL-P06-002 executed_at={T} (follows "
          f"v59, single-row policy, history kept); session_history {SESSION} "
          f"appended; checkpoint task={TASK} session={SESSION} plan=B20-R1 待"
          f"外部复审; manifest notes R1 paragraph appended; issue_tracker 103 "
          f"rows untouched; zero functions touched; the deliverable files were "
          f"NOT written by this script (the main session's remediated bytes "
          f"were only pinned)")


if __name__ == "__main__":
    main()
