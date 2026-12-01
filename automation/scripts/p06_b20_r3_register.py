#!/usr/bin/env python3
"""P06-B20-R3 registration: the R2 round (S-20261201-004) closed the R1
out-of-scope observation (the 「排他端」 token) and its external re-review
confirmed the four repaired dimensions but surfaced a NEW finding — the
carrier's evidence_num_findings() checks the slot/padding tokens VALUE-ONLY
(「有则校值」): a claim whose 「槽位…填充…」 clause is DELETED entirely
passes the sweep, and the negative drills covered only wrong VALUES, never
the missing scenario. The remediation rule (the team-lead's ruling): ANY
claim carrying the body token is a BOUNDARY claim and must carry ALL FOUR
tokens (排他端/body/槽位/填充) — presence completeness. The main session
fixed the FILE plane: the 27 evidence.json files whose boundary claims
lacked the slot/padding clause (the d-group GENERATED-dense phrase-form
difference) now carry 「；槽位 SB（function_master 口径，含对齐填充 PB）」
and the batch-wide four-token sweep over all 100 files returns clean. The
remediated files are on disk; their ART rows pin the pre-fix bytes (16 rows
still at v1 — never touched by R1/R2, 11 rows at v3 — the R2-upgraded set).
THIS script pins and registers that file plane AND registers the carrier's
presence verifier.

THE CARRIER EDITS ON DISK (bytes pinned, asserted before any write; the
edit scope is authorized by the R3 外审整改 presence dimension plus the
B19-R2/R3 + R1/R2 established state-pin maintenance convention —
registration logic, the scanner section and the registered template texts
untouched):
  A. evidence_num_findings() gains the PRESENCE rejection: a claim carrying
     the body token must simultaneously contain 排他端/body/槽位/填充 —
     missing any one is a finding naming the missing dimensions and the
     function (all four VALUE checks stay; presence closes the deletion
     hole); the verify_all scope line now declares the presence+value dual
     semantics ("four-token presence enforced; values asserted against
     metadata+function_master"); the check_deliverables and module
     docstrings declare the presence surface;
  B. the negative drills gain the MISSING scenario: the unit-level drill
     (证据数值校验-单元级) deletes the whole 「槽位…填充…」 clause from an
     isolated evidence copy and the checker must report the missing
     槽位/填充 declaration naming the function; --test-verify-scan gains
     TIER 2e (声明缺失端到端): the clause deleted in the clone's copy of
     FUNC-0xd1cca0/evidence.json -> the SUBPROCESS --verify exits non-zero
     with EVID-NUM CHECK FAIL naming the file and the missing dimensions,
     and the de-injected same-clone control stays the positive end (the
     two-tier labeling discipline preserved; numbered 2e alongside the
     existing 2a/2b/2d);
  C. run_verify's state pins advance to the R3 TERMINAL state (036 version
     60 -> 61, FINAL_ROWS 3895 -> 3896, registry tail ART-P06-3817 ->
     ART-P06-3818, with the B20 carrier row ART-P06-3815 pinned at v4 and
     the R3 self row pinned at v1, both at S-20261201-005; the round-scoped
     constant renamed B20_R2_SESSION -> B20_R3_SESSION with the R1/R2
     session rows kept as checked history pins; the coupled mechanically-
     dependent expectations follow the pins, the same edit class the
     B19-R3 edit C made: run_test_verify_scan tier 2c's pre-registration
     stop is now the R3-pin 036-version check ("VERIFY FAIL: 036 version
     60 != 61" — the clone sits at the R2 state pre-registration);
     run_test_rollback's in-tree --verify expectation is the documented
     state advance at the simulated B20 post-state ("VERIFY FAIL: 036
     version 58 != 61")); the docstrings and PASS lines were updated in
     step so the claimed state stays the executed state. On-disk:
     264651 B / sha256 edfc08669f5802c22fd08efd0a986edcfed58cccbd7cd491236
     61a4156b1ed9d (asserted == the constant pin).

Registration plane (exactly what this script writes; TOUCHED = [REG, SNAP,
VR, SH, CK, MF] — issue_tracker, function_progress, evidence_registry,
module_tasks/batch_tasks/project_tasks are NOT touched):
  - artifact_registry.csv: the TWENTY-SEVEN FUNCTION_EVIDENCE rows (row
    numbers located by file_path: ART-P06-3324 FUNC-0xd1cd40 / 3329
    FUNC-0xd1ce40 / 3334 FUNC-0xd1cf00 / 3339 FUNC-0xd1cfc0 / 3344
    FUNC-0xd1d100 / 3349 FUNC-0xd1d240 / 3354 FUNC-0xd1d260 / 3359
    FUNC-0xd1d2e0 / 3364 FUNC-0xd1d3a0 / 3369 FUNC-0xd1d440 / 3374
    FUNC-0xd1d600 / 3379 FUNC-0xd1d680 / 3384 FUNC-0xd1d720 / 3389
    FUNC-0xd1d780 / 3394 FUNC-0xd1d800 / 3399 FUNC-0xd257c0 / 3429
    FUNC-0xd2b9c0 / 3479 FUNC-0xd40c00 / 3514 FUNC-0xd438a0 / 3519
    FUNC-0xd44240 / 3524 FUNC-0xd442a0 / 3779 FUNC-0xe2b3e0 / 3784
    FUNC-0xe2b5a0 / 3799 FUNC-0xe43a00 / 3804 FUNC-0xea2ce0 / 3809
    FUNC-0xea2da0 / 3814 FUNC-0xea37e0) upgraded IN PLACE to v4 (11 rows
    v3->v4, 16 rows v1->v4 — the version surface read off the live table,
    per the git-diff modification set) per the 2438/v-note append
    precedent (size/sha recomputed from the remediated disk bytes and
    asserted == the embedded pins; the description gains, verbatim:
    "；v4（P06-B20-R3/S-20261201-005 外审整改）：边界声明补齐槽位/填充
    声明子句（presence 完备性），sha/size 随写入重算"; created_at/created_by
    move to THIS session's anchor; verification_status stays VERIFIED;
    every other column verbatim)
    — plus the carrier row ART-P06-3815 upgraded IN PLACE v3 -> v4 (the
    presence verifier carrier, same append shape) — plus the
    self-registration row ART-P06-3818 (REMEDIATION_SCRIPT per the
    1894/1996/2439/2832/2833/3055/3312/3313/3314/3816/3817 precedent,
    sha/size == this script's own bytes, tail verified ART-P06-3817 with
    3818 free before hard-coding);
  - 036 (ART-P06-036) snapshot row v60 -> v61: the validation snapshot is
    regenerated over the final file set (3896 rows = 3895 + 1 self row,
    0 drift) via the bare validator --json-out + p06_txn.snapshot_gate,
    then the 036 row is re-pinned; ART-P02-002 untouched (function_progress
    is zero-touched this round);
  - validation_results.csv: VAL-P06-002 single row follows the v61 snapshot
    (executed_at := anchor, notes gain "；executed_at 跟随 v61 快照
    （B20-R3）" — the ISSUE-P06-024 single-row follow policy; the v58(B20)
    /v59(B20-R1)/v60(B20-R2) follow markers are history and stay;
    VAL-P03-002 stays the single 2026-11-30T04:35:34Z row);
  - session_history.csv: +1 row S-20261201-005 (14 columns, the R-round
    shape: zero functions touched; S-20261201-005 verified free);
  - session_checkpoint.json: last_completed_task_id=P06-B20-R3,
    last_session_id=S-20261201-005, current_batch_id stays P06-B20 (the
    B13-R1 R-round convention), current_module_id/open_issue_ids/pending/
    blocked/status/current_phase unchanged, last_checkpoint_time := anchor,
    notes gain the Chinese R3 paragraph, next_session_plan := the B20-R3
    plan;
  - config/project_manifest.json: notes gain the English R3 paragraph
    (status untouched);
  - issue_tracker.csv: ZERO touch (103 rows); the ISSUE-P06-061 row's gate
    sentence, OPEN status and created_at == updated_at are asserted
    READ-ONLY (as are the 056 B18 / 060 B19 gate sentences).

The carrier --verify gate: run_verify now pins the R3 terminal state, so
after THIS registration the main-checkout carrier --verify is genuinely
green — L1+L2 over 100 functions, the evidence numeric-consistency layer
executed over all FOUR tokens with presence enforced and 0 mismatch, the
§12 writing-plane scan, the stale-caliber plane, the v61/3896/3818 pins,
the bare validator — and the R3 script's own --verify runs that full
carrier surface as one of its gates. Pre-R3 the carrier --verify reports
the documented state-advance failure ("VERIFY FAIL: 036 version 60 != 61").
(Pre-registration, the carrier's own --test-refusal/--test-rollback cannot
run — their R16 overlay check requires executed carrier bytes ==
registered row bytes, which only holds again after this registration; that
is the R1/R2-documented structural consequence. Post-registration the
carrier --test-rollback's prod_ran branch remains structurally superseded —
its drill tree reaches the B20 state while production sits at the R3
state, the same lineage-consistent situation as the b19/b20 carriers
post-R-rounds; the CURRENT round's script owns the post-state rollback
drill.)

Explicitly NOT done here: the deliverable CONTENT (the 27 evidence.json
files were already remediated by the main session — this script only
asserts the disk bytes == the embedded pins and runs the four-token
presence+value check over the real tree); no function-plane work of any
kind (R-round = zero functions; NO L1/L2 rel32 re-verification by this
script, NO p03_validate_classification.py); function_progress /
evidence_registry / module_tasks / batch_tasks / project_tasks /
issue_tracker / strings_census.txt / .gitignore byte-untouched;
ART-P02-002 untouched; the R1 self row ART-P06-3816 and the R2 self row
ART-P06-3817 and the R1/R2 script bytes reg==disk (untouched); no git
commit (main session). Existing
ISSUE-P06-050/051/052/055/056/057/058/059/060/061 all stay OPEN.

Discipline (P06-B13-R1..B20-R2 lineage): ONE-SHOT guard over the
registration-plane record classes BEFORE any write; full pre-write
precondition block (checkpoint pinned at the P06-B20-R2/S-20261201-004
state with the B20-R2 plan and the ten-issue open list and
current_batch_id=P06-B20; registry 3895 rows tail ART-P06-3817; the carrier
row at its exact pinned v3 state and the 27 evidence rows at their exact
pinned v1/v3 states with the OLD sha/size pins while the disk bytes sit at
the NEW pins; snapshot v60 PASS 0-drift with executed_at == 036 created_at
== the R2 anchor; VAL-P06-002 coupled to the snapshot with the v60 follow
marker and no R3 marker; issue plane at the post-B20 state; overlay pins
035/046; the R1/R2 script rows 3816/3817 reg==disk; bare-validator drift
set EXACTLY the 28 target rows); ONE transactional envelope (the snapshot
gate INSIDE; the final gate the sole success confirmation INSIDE;
BaseException rollback restores pre-run bytes of every touched file);
--self-test (assert_cols negatives/positives, upgrade_row pure positives on
the v3->v4 evidence-row, v1->v4 evidence-row and v3->v4 carrier-row shapes
+ mutants, CRED_RE boundary, the LIVE edited carrier driven against
production data — evidence_num_findings() zero findings on the real tree
over all four tokens with presence enforced and the injected 323B body,
exclusive-end ±1 AND missing-clause-deletion copies detected in an isolated
tree — plus the carrier source-level asserts (the presence wiring, the R3
terminal pins, the unit deletion mutant, the 2e tier) and the carrier
--self-test run end-to-end as a subprocess, the read-only issue-plane
helpers, CK / MF / VR-follow / session-row helpers, snapshot arithmetic) /
--verify (read-only post-state; gates the carrier's full --verify surface)
/ --check-deliverables (read-only pre-state report; exit 0 iff production
may proceed; includes the four-token presence+value check over the REAL
tree zero-mismatch assertion and the 27 rows' old-value precheck) /
--test-refusal (eight scenarios) / --test-rollback (isolated tree = git
archive b6c09d5 + version-pinned overlay 035/046 + the R1/R2 script rows
version-pinned via their registry rows + the R2-state tracking plane from
the real tree + the edited carrier + the 27 on-disk evidence files + THIS
script; injected final-gate failure rolls back byte-identically; the clean
round ends with THIS script's own in-tree --verify PASS — whose gates
include the carrier's full --verify at the R3 terminal state, the B15-R1
lesson; third run refused by the one-shot guard) / --test-no-post-envelope-
exit; all record timestamps == the anchor (argv[1]).

Usage: p06_b20_r3_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --check-deliverables |
            --test-no-post-envelope-exit | --test-refusal | --test-rollback |
            --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, re, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261201-005"
TASK = "P06-B20-R3"
BATCH = "P06-B20"
PREV_SESSION = "S-20261201-004"
PREV_TASK = "P06-B20-R2"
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
BASE_COMMIT = "b6c09d5a9ba81ae2068dc6b05175d2d64d485148"  # post-R2 tree (the
# R3 base; the 27 evidence files + the edited carrier + THIS script are
# uncommitted working-tree state)
SCRIPT_REL = "automation/scripts/p06_b20_r3_register.py"
CARRIER_REL = "automation/scripts/p06_b20_register.py"
R1_SCRIPT_REL = "automation/scripts/p06_b20_r1_register.py"
R2_SCRIPT_REL = "automation/scripts/p06_b20_r2_register.py"
# the tracking plane sits at the R2 state in the real tree (identical to the
# committed b6c09d5 state — the R3 file plane is uncommitted), so the drill
# overlays it from the real tree; the 27 remediated evidence files are
# likewise on disk only and must be overlaid for the in-tree numeric check
# to pass
DRILL_TRACKING = [REG, SNAP, VR, SH, CK, MF]

REG_ROWS = 3895             # pre-run registry data rows
REG_TAIL_PREV = "ART-P06-3817"
CARRIER_AID = "ART-P06-3815"  # the b20 carrier row (upgraded v3 -> v4 here)
R1_SELF_AID = "ART-P06-3816"  # the R1 script's self row (reg==disk, untouched)
R2_SELF_AID = "ART-P06-3817"  # the R2 script's self row (reg==disk, untouched)
SELF_AID = "ART-P06-3818"     # this script's self-registration row
FINAL_ROWS = 3896             # REG_ROWS + 1 self row
SNAP_VER_PREV = "60"
SNAP_VER_NEW = "61"
VR_P03 = "VAL-P03-002"
VR_P03_TS = "2026-11-30T04:35:34Z"
VAL002 = "VAL-P06-002"
VR_FOLLOW = "；executed_at 跟随 v61 快照（B20-R3）"
VR_FOLLOW_R2 = "；executed_at 跟随 v60 快照（B20-R2）"  # history, asserted present
VR_FOLLOW_R1 = "；executed_at 跟随 v59 快照（B20-R1）"  # history, asserted present
VR_FOLLOW_B20 = "；executed_at 跟随 v58 快照（B20）"    # history, asserted present
PREV_ANCHOR = "2026-12-01T03:09:32Z"  # the R2 anchor (036/VR coupling pre-state)

PREV_PLAN = ("B20-R2 待外部复审。P06 业务函数语义分析 700/700 全覆盖达成（ISSUE-P06-054 "
             "改册后口径，61 业务函数收官批落地）；MOD-040 按 AGENTS §5 仅版本级识别"
             "不入函数批；P07 未启动，待 P06 全模块外部复审收口后按 checkpoint 计划"
             "启动；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 "
             "处置门禁；060/061 轮换+配置迁移待用户处置）")
NEW_PLAN = ("B20-R3 待外部复审。P06 业务函数语义分析 700/700 全覆盖达成（ISSUE-P06-054 "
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

# ---- the twenty-eight in-place upgrades (the file plane + carrier, pinned) ---

EV_NOTE_V4 = ("；v4（P06-B20-R3/S-20261201-005 外审整改）：边界声明补齐槽位/填充"
              "声明子句（presence 完备性），sha/size 随写入重算")
EV_NOTE_V3 = ("；v3（P06-B20-R2/S-20261201-004 外审整改①续）：证据条目「排他端」"
              "token 勘误至 metadata/TSV 权威值（四维数值一致性收口），sha/size "
              "随写入重算")
EV_OLD_NOTE = "函数级证据登记"  # the v1 description of a FUNCTION_EVIDENCE row
CARRIER_V4_NOTE = ("；v4（P06-B20-R3/S-20261201-005 外审整改校验器补维）："
                   "evidence_num_findings 增加 presence 缺失拒绝（凡含 body token "
                   "的边界声明必须排他端/body/槽位/填充四 token 齐备，缺任一即 "
                   "finding——R2 只对已有槽位/填充 token 校值，删除声明可滑过），"
                   "verify_all 范围行 presence+value 双语义，check_deliverables/"
                   "模块 docstring 同步；自测负测增补槽位/填充子句删除变异体（单元"
                   "级）+TIER 2e 声明缺失端到端（克隆内删子句→子进程 --verify rc≠0 "
                   "输出缺失 finding、去注入正控 rc==0）；状态钉扎维护性更新至 R3 "
                   "终态（036 v60→61、FINAL_ROWS 3895→3896、registry 尾 3817→3818、"
                   "B20_R2_SESSION→B20_R3_SESSION= S-20261201-005 +R1/R2 历史会话"
                   "行钉扎、载体行 3815 钉 v4）；sha/size 随写入重算")
CARRIER_OLD_NOTE = ("；v3（P06-B20-R2/S-20261201-004 外审整改①续校验器补维）："
                    "evidence_num_findings 增加第四维「排他端 0x…」token==metadata."
                    "end_va_exclusive 断言（该 token 类恰为 R1 三 token 校验滑过的"
                    "数字类，15 条 claim ±1 失配），无排他端 token 亦为失配，verify_all "
                    "范围行与 docstring 同步四维；自测负测增补排他端 ±1 变异体（单元级"
                    "；层的端到端拒绝由既有 TIER 2d 同函数同接线证明）；状态钉扎维护性"
                    "更新至 R2 终态（036 v59→60、FINAL_ROWS 3894→3895、registry 尾 "
                    "3816→3817）；sha/size 随写入重算")
TARGET_CARRIER = {
    "aid": CARRIER_AID, "path": CARRIER_REL,
    "task_id": BATCH, "batch_id": BATCH,
    "type": "REGISTRATION_SCRIPT", "fmt": "PYTHON",
    "related": "ART-P06-035;ART-P06-046",
    "old_ver": "3", "new_ver": "4",
    "old_size": "256844",
    "old_sha": "1cb3c1828136f46b5e4160073441ad58b6cfe7c56a88b1f7ef4953444a6e4541",
    "new_size": 264651,
    "new_sha": "edfc08669f5802c22fd08efd0a986edcfed58cccbd7cd49123661a4156b1ed9d",
    "old_note": CARRIER_OLD_NOTE, "note_exact": False,
    "old_anchor": PREV_ANCHOR, "old_session": PREV_SESSION,
    "new_note": CARRIER_V4_NOTE,
}
TARGET_EVIDENCE = [
    {"aid": "ART-P06-3324", "fid": "FUNC-0xd1cd40",
     "path": "analysis/function_reports/FUNC-0xd1cd40/evidence.json",
     "old_ver": "1", "old_size": "2158",
     "old_sha": "b2bf142c38ac0d362690fb7ee14b655fc9388d50549a30da80c24c5bcddb3d36",
     "new_size": 2222,
     "new_sha": "c9dffd4f3c6d64fb2b0d23a0ab1ab5fee6b05b1e0263af22ffcfcf921dda5135"},
    {"aid": "ART-P06-3329", "fid": "FUNC-0xd1ce40",
     "path": "analysis/function_reports/FUNC-0xd1ce40/evidence.json",
     "old_ver": "1", "old_size": "2342",
     "old_sha": "46da40535bad1ad94697e773a8ceee2c646da5b5a16c747ec0af5b139b7e9da3",
     "new_size": 2405,
     "new_sha": "1a21fad740d769ab106aa3ba4e7ad11ba29814d47916ca56a79016e6161d360a"},
    {"aid": "ART-P06-3334", "fid": "FUNC-0xd1cf00",
     "path": "analysis/function_reports/FUNC-0xd1cf00/evidence.json",
     "old_ver": "3", "old_size": "1886",
     "old_sha": "5cc424c0f50c8fbee22311382e0b03004c42962e53aacdd71ad8cdbb3c9ba719",
     "new_size": 1949,
     "new_sha": "99e6e8550aaa134fd5282832e719bfb394140a14c1285d82ff1f3d0d33228dcc"},
    {"aid": "ART-P06-3339", "fid": "FUNC-0xd1cfc0",
     "path": "analysis/function_reports/FUNC-0xd1cfc0/evidence.json",
     "old_ver": "1", "old_size": "2096",
     "old_sha": "83b17f15b9644da4c2d57dd21ae246168e5190648bb318b1658d9c0d3308bafd",
     "new_size": 2160,
     "new_sha": "89653b05770edf8caf260764d8d61444b55100d53180ce8c56d3a509e4f4d6f2"},
    {"aid": "ART-P06-3344", "fid": "FUNC-0xd1d100",
     "path": "analysis/function_reports/FUNC-0xd1d100/evidence.json",
     "old_ver": "1", "old_size": "1814",
     "old_sha": "daf19e833903b61794bbe1791eb873ffd0eaaaa6775a71388fe204600d49c7d2",
     "new_size": 1878,
     "new_sha": "b787fb49e986d3458eb66ed5110c5b462fc754b43f684180a403bd942b01df07"},
    {"aid": "ART-P06-3349", "fid": "FUNC-0xd1d240",
     "path": "analysis/function_reports/FUNC-0xd1d240/evidence.json",
     "old_ver": "1", "old_size": "1871",
     "old_sha": "8dd73dc2bd6de85b556644d848672dbdb48b403e7f3a2e4eeddd385cf81eb11a",
     "new_size": 1933,
     "new_sha": "4dfcb45e12bf3970f0e875af39b0d24b8906b341b7d6380fdc7ba8c4b461daad"},
    {"aid": "ART-P06-3354", "fid": "FUNC-0xd1d260",
     "path": "analysis/function_reports/FUNC-0xd1d260/evidence.json",
     "old_ver": "1", "old_size": "1838",
     "old_sha": "1e5287011f9dd5a0142e27fe1236ccd576187ff1463754ec1228acde6c49cd59",
     "new_size": 1902,
     "new_sha": "13db7e9e0db6b962e26155104cca04d4f1f9867aa93703bdda35329156dadabd"},
    {"aid": "ART-P06-3359", "fid": "FUNC-0xd1d2e0",
     "path": "analysis/function_reports/FUNC-0xd1d2e0/evidence.json",
     "old_ver": "1", "old_size": "2166",
     "old_sha": "bf5a132b71d6729857313d4eeddab81fb12a82032445221c1475e6efeae61fdd",
     "new_size": 2230,
     "new_sha": "62204b61f649f15124b056e592f3815f82562fc102cbd464406847d0bd338a19"},
    {"aid": "ART-P06-3364", "fid": "FUNC-0xd1d3a0",
     "path": "analysis/function_reports/FUNC-0xd1d3a0/evidence.json",
     "old_ver": "1", "old_size": "1945",
     "old_sha": "b0baf2c854c10c602c2978fb6d365ce8c7df83887175427084bf209e8af1eefb",
     "new_size": 2009,
     "new_sha": "169294b0b34e9c92aa2333fa881314427bcc194c5e2de97a5ea01cc505570855"},
    {"aid": "ART-P06-3369", "fid": "FUNC-0xd1d440",
     "path": "analysis/function_reports/FUNC-0xd1d440/evidence.json",
     "old_ver": "1", "old_size": "2120",
     "old_sha": "03672d1c9b2c4d52c2cb5f27924feaf214e712d9a0bd767338a2ef2ff8b5d50d",
     "new_size": 2184,
     "new_sha": "f91ed761955803e4cb0b8077ed311728d07223b058c5e3e9915c36aff64c72fe"},
    {"aid": "ART-P06-3374", "fid": "FUNC-0xd1d600",
     "path": "analysis/function_reports/FUNC-0xd1d600/evidence.json",
     "old_ver": "1", "old_size": "1907",
     "old_sha": "6b0a9e0362f4d1d9f4774d2136deebe5348619a1bd386fa1e1786491e478643e",
     "new_size": 1971,
     "new_sha": "89c0f3f5668bf69479d7ea424a75d1cdb00cb39d6901442a77179833086a4fc8"},
    {"aid": "ART-P06-3379", "fid": "FUNC-0xd1d680",
     "path": "analysis/function_reports/FUNC-0xd1d680/evidence.json",
     "old_ver": "1", "old_size": "1835",
     "old_sha": "4e7a6e2d68a4db4d578c4cc26e58a7804428b26e74760e30b986989de8617860",
     "new_size": 1899,
     "new_sha": "f4b55fbb4120928d85fa65d3aab987c5ee872a78f027b645bad8f82deef44a88"},
    {"aid": "ART-P06-3384", "fid": "FUNC-0xd1d720",
     "path": "analysis/function_reports/FUNC-0xd1d720/evidence.json",
     "old_ver": "1", "old_size": "1870",
     "old_sha": "09625b6359a281f42c7cf7ac034b19173c59baad634807f3d8ec608f556b2f50",
     "new_size": 1932,
     "new_sha": "525d9a624dec7bacfa575df0d75966d9169b4df9c8e4b0a458c4b95b7d343088"},
    {"aid": "ART-P06-3389", "fid": "FUNC-0xd1d780",
     "path": "analysis/function_reports/FUNC-0xd1d780/evidence.json",
     "old_ver": "1", "old_size": "1910",
     "old_sha": "c183d337c5cf451fda3278025e49a91ce089944b0deb523b4d7a8de091b91e4e",
     "new_size": 1974,
     "new_sha": "27a4fdf0f49f84a9aa80fdbb75e9da0ba0568da7f3eb92daff3cb897f2765379"},
    {"aid": "ART-P06-3394", "fid": "FUNC-0xd1d800",
     "path": "analysis/function_reports/FUNC-0xd1d800/evidence.json",
     "old_ver": "1", "old_size": "1979",
     "old_sha": "4b0d0be1592d4244e31b63a3db9be730c9ce4f8cc5a4275791d335b7f0e6e246",
     "new_size": 2041,
     "new_sha": "d22e0d5eed4364e1875064ad5e730060586cf7ea8a50df29f1143628f84d8cbc"},
    {"aid": "ART-P06-3399", "fid": "FUNC-0xd257c0",
     "path": "analysis/function_reports/FUNC-0xd257c0/evidence.json",
     "old_ver": "1", "old_size": "2327",
     "old_sha": "ef31c013e71118caef9ea4d29ca58246cb19dd508803546c0935a908ab0f0f63",
     "new_size": 2390,
     "new_sha": "841503eb4366693f895d2cd8c96b9a7d56cc82275903ed83c8778c46a249e173"},
    {"aid": "ART-P06-3429", "fid": "FUNC-0xd2b9c0",
     "path": "analysis/function_reports/FUNC-0xd2b9c0/evidence.json",
     "old_ver": "3", "old_size": "3773",
     "old_sha": "46d2d188a787b6817eb889250f1b1aaa9d5786d85ddad3c4889fc8dc33c652c0",
     "new_size": 3838,
     "new_sha": "21c8abf8b072aa7684b81a513ef7612b2fe463f42be420a131eb8535a149d717"},
    {"aid": "ART-P06-3479", "fid": "FUNC-0xd40c00",
     "path": "analysis/function_reports/FUNC-0xd40c00/evidence.json",
     "old_ver": "3", "old_size": "3316",
     "old_sha": "9f99a87c01f72ecc515a011f4bca66d5d34258bd64d9e2db7d72ce5eabf0c9e0",
     "new_size": 3381,
     "new_sha": "2febc6e5255c5cfbf05f0cc335183cd5d5a8326e2d9ee8c1e8b3a67c75d43bdf"},
    {"aid": "ART-P06-3514", "fid": "FUNC-0xd438a0",
     "path": "analysis/function_reports/FUNC-0xd438a0/evidence.json",
     "old_ver": "1", "old_size": "3478",
     "old_sha": "26c6a2531029bf14b5c2e5dfa5d51e184ea4032c960ae9e354c32c70ed7f73f8",
     "new_size": 3543,
     "new_sha": "53dc0ac8af0801a92a335365c581f6f194ee1d32d0b534887a967d26a904cef9"},
    {"aid": "ART-P06-3519", "fid": "FUNC-0xd44240",
     "path": "analysis/function_reports/FUNC-0xd44240/evidence.json",
     "old_ver": "3", "old_size": "2100",
     "old_sha": "6f440e5b5efa19ee4ff4943951aea88d447eb5a005be5c87b899098abedb68f9",
     "new_size": 2163,
     "new_sha": "a4cd6bd726754fee6cfec381d777edff40798c4ba56cb7188285ab2df4c13587"},
    {"aid": "ART-P06-3524", "fid": "FUNC-0xd442a0",
     "path": "analysis/function_reports/FUNC-0xd442a0/evidence.json",
     "old_ver": "3", "old_size": "1863",
     "old_sha": "53a308a1853f012a4aec1d41c36005608b2567c088c5373dca15b312e36658e5",
     "new_size": 1925,
     "new_sha": "9fe00c49bdd12ce9a113acac54bedce5613139df1477114c1442b56a4e817a55"},
    {"aid": "ART-P06-3779", "fid": "FUNC-0xe2b3e0",
     "path": "analysis/function_reports/FUNC-0xe2b3e0/evidence.json",
     "old_ver": "3", "old_size": "2678",
     "old_sha": "cc8fe77cd3643180feaba771cac73a77d158d8e821cca983c80531b21820bdc8",
     "new_size": 2742,
     "new_sha": "18ed5c017796dbd5308433dec40bdc1cae3060d8db7f204826c864cf96b01741"},
    {"aid": "ART-P06-3784", "fid": "FUNC-0xe2b5a0",
     "path": "analysis/function_reports/FUNC-0xe2b5a0/evidence.json",
     "old_ver": "3", "old_size": "2173",
     "old_sha": "931251641839d49a18e28077ce58636408f310e9832e72124fe8522b861bbcb1",
     "new_size": 2237,
     "new_sha": "fa104947e54b8836daa0e1d4a6389164e939ba692dd6a8fb77bf658c63f8e80a"},
    {"aid": "ART-P06-3799", "fid": "FUNC-0xe43a00",
     "path": "analysis/function_reports/FUNC-0xe43a00/evidence.json",
     "old_ver": "3", "old_size": "3383",
     "old_sha": "c15cdd263d445953c001c9c6a4c147023ac0596a12705983005b22db247d4f1b",
     "new_size": 3448,
     "new_sha": "539c3b245fcf364b2a6c2a75ddaab6bb12a47e6c9203716b7f6cd58839a36492"},
    {"aid": "ART-P06-3804", "fid": "FUNC-0xea2ce0",
     "path": "analysis/function_reports/FUNC-0xea2ce0/evidence.json",
     "old_ver": "3", "old_size": "2406",
     "old_sha": "f2a9b6b3c45519e73250b2076598c660655b871b55920363a1d659f0be1af5bb",
     "new_size": 2469,
     "new_sha": "a48687d5f75f35e033462d34c9cfeba376a399dbbbecf241c8384539bd65afc9"},
    {"aid": "ART-P06-3809", "fid": "FUNC-0xea2da0",
     "path": "analysis/function_reports/FUNC-0xea2da0/evidence.json",
     "old_ver": "3", "old_size": "3791",
     "old_sha": "92d15302b34715120f0efd5773e981f65f205b73aa34edae842564878c0d0578",
     "new_size": 3856,
     "new_sha": "42a4f843f7f369076f94e9e54a9449d347ac724127788db7c4ddc241dee8076d"},
    {"aid": "ART-P06-3814", "fid": "FUNC-0xea37e0",
     "path": "analysis/function_reports/FUNC-0xea37e0/evidence.json",
     "old_ver": "3", "old_size": "1937",
     "old_sha": "85535cda1de25cef0767a579e44471dd2d7424848403d5dca48b43c4039444ba",
     "new_size": 2001,
     "new_sha": "ac22d3273980c7c123eff88a224444c11c2f461a515874d89aaf1f269f023bed"},
]
for _s in TARGET_EVIDENCE:
    _v1 = _s["old_ver"] == "1"
    _s.update({"task_id": BATCH, "batch_id": BATCH, "type": "FUNCTION_EVIDENCE",
               "fmt": "JSON", "related": "", "new_ver": "4",
               "old_note": EV_OLD_NOTE if _v1 else EV_NOTE_V3,
               "note_exact": _v1,
               "old_anchor": "2026-12-01T02:03:20Z" if _v1 else PREV_ANCHOR,
               "old_session": "S-20261201-002" if _v1 else PREV_SESSION,
               "new_note": EV_NOTE_V4})
TARGETS = (TARGET_CARRIER,) + tuple(TARGET_EVIDENCE)
DRIFT_WANT = {s["aid"] for s in TARGETS}
assert len(TARGETS) == 28
assert len(DRIFT_WANT) == 28 and CARRIER_AID in DRIFT_WANT
assert sum(1 for s in TARGET_EVIDENCE if s["old_ver"] == "1") == 16
assert sum(1 for s in TARGET_EVIDENCE if s["old_ver"] == "3") == 11
assert all(len(s["old_sha"]) == 64 and len(s["new_sha"]) == 64
           and s["old_sha"] != s["new_sha"] for s in TARGETS)
assert all(s["old_ver"] in ("1", "3") and s["new_ver"] == "4" for s in TARGETS)

# ---- record texts -----------------------------------------------------------

SCRIPT_DESC = (
    "P06-B20-R3 外审整改（槽位/填充声明缺失/presence）登记脚本（本 R3 载体，沿 "
    "3055/3312/3313/3314/3816/3817 惯例同轮自登记，sha/size 实算==本文件磁盘字节）。"
    "R2（S-20261201-004）收口 B20 外审整改①续后，外审复审确认四项修复并新发现：载体 "
    "evidence_num_findings() 对槽位/填充 token 只「有则校值」不查「应存缺失」，整条"
    "删除「槽位…填充…」子句的声明可滑过检，负测也未覆盖缺失场景。整改规则（主会话"
    "裁决）：凡含 body token 的边界声明必须排他端/body/槽位/填充四 token 齐备"
    "（presence 完备性）。文件面整改已由主会话完成：27 个边界声明缺槽位/填充子句的 "
    "evidence.json（d 组 GENERATED 密集模块短语形态差异所致）已补「；槽位 SB"
    "（function_master 口径，含对齐填充 PB）」子句，100 件四维残扫全 clean。本脚本"
    "一次事务完成文件面+载体 presence 补维的登记面收口（载体编辑范围=外审整改 "
    "presence 校验器补维+R 轮已确立状态钉扎维护惯例授权的测试段/钉扎点，登记逻辑/"
    "扫描器段/模板文本零改动）：①27 个 FUNCTION_EVIDENCE 行原地升 v4（行号按 "
    "file_path 实查 3324/3329/3334/3339/3344/3349/3354/3359/3364/3369/3374/3379/"
    "3384/3389/3394/3399/3429/3479/3514/3519/3524/3779/3784/3799/3804/3809/3814；"
    "版本面按实表 11 行 v3→v4+16 行 v1→v4；盘面重算 sha/size 断言==钉扎；"
    "description 追加「v4（P06-B20-R3/S-20261201-005 外审整改）：边界声明补齐槽位/"
    "填充声明子句（presence 完备性），sha/size 随写入重算」）；②载体 ART-P06-3815 "
    "升 v4（evidence_num_findings 增加 presence 缺失拒绝——含 body token 的边界"
    "声明必须四 token 齐备缺任一即 finding+verify_all 范围行 presence+value 双语义+"
    "check_deliverables/模块 docstring 同步+自测增补子句删除变异体（单元级）+TIER 2e "
    "声明缺失端到端+状态钉扎维护至 R3 终态 036 v60→61/3896 行/尾 3818+耦合演练预期"
    "跟随）；③ART-P06-3818 自登记本脚本（REMEDIATION_SCRIPT）；④036 快照 v60→v61"
    "（3896 行=3895+1 本自登记行，0 drift，snapshot_gate 全字段校验）；⑤VAL-P06-002 "
    "executed_at 跟随 v61=锚点（ISSUE-P06-024 单行跟随策略，v58/v59/v60 历史跟随"
    "标记保留）；⑥session_history S-20261201-005 行；⑦checkpoint（task=P06-B20-R3/"
    "last_session=S-20261201-005/notes 追加 R3 段/plan=B20-R3 待外部复审；"
    "current_batch_id=P06-B20 不变沿 B13-R1 先例）与 manifest notes（英文 R3 段）"
    "更新。issue_tracker 103 行零触碰（061 门禁句/OPEN/created==updated 只读断言）；"
    "ART-P02-002 不动；evidence_registry/function_progress/module_tasks/batch_tasks/"
    "project_tasks 零触碰；27 个 evidence.json 交付件零触碰（主会话已补齐，本脚本只"
    "断言盘面==钉扎+四 token presence+value 校验过真树零失配）；R1/R2 自行 3816/3817 "
    "与 R1/R2 脚本字节 reg==disk（不触碰）；零函数触碰；事务载体：一次性守卫+写入前"
    "全量预检（裸验证器 drift 集==恰 28 行目标断言）+最终门禁在包络内+包络外零验证器+"
    "BaseException 字节回滚；CRED_RE 凭据守卫（AGENTS §12）；自带升级正负自测（v3→v4/"
    "v1→v4/载体三形态）/活体载体四 token presence+value 校验正负用例（--self-test 经 "
    "importlib 驱动整改后载体 evidence_num_findings：真树零失配+隔离树 323B/排他端 "
    "±1/子句删除（缺失场景）三类注入检出）/载体 --self-test 子进程端到端/IT 只读预态"
    "断言/CK/MF/VR/会话行助手用例/--test-rollback（b6c09d5 基树+R2 态跟踪面覆盖+"
    "整改后载体+27 个在盘 evidence+R1/R2 脚本+本脚本覆盖层，清跑后树内本脚本 "
    "--verify PASS——其内部门禁含整改后载体全量 --verify=含 presence+value 四 token "
    "校验层与 v61/3896/3818 新钉扎）/拒绝演练八场景；既有 ISSUE-P06-050/051/052/055/"
    "056/057/058/059/060/061 保持 OPEN")

SH_GOAL = ("P06-B20-R3 外审整改（槽位/填充声明缺失/presence）登记收口：27 个 "
           "evidence.json ART 行升 v4（边界声明补齐槽位/填充子句，11 行 v3→v4+16 行 "
           "v1→v4）+b20 载体升 v4（presence 缺失拒绝+状态钉扎 R3 终态）+自登记"
           "（B20-R3 复审前置）")
SH_FIDS = ("零函数触碰（纯验证载体整改+登记面：27 个 FUNCTION_EVIDENCE 行 v4+"
           "ART-P06-3815 v4+ART-P06-3818 自登记+036 v61）")
SH_WORK = (
    "R2（S-20261201-004）收口 B20 外审整改①续后，外审复审确认四项修复并新发现：载体 "
    "evidence_num_findings() 对槽位/填充只「有则校值」不查「应存缺失」，删除声明仍可"
    "过检，负测未覆盖缺失场景。整改规则：凡含 body token 的边界声明必须排他端/body/"
    "槽位/填充四 token 齐备。主会话完成文件面：27 个 evidence.json 补「；槽位 SB"
    "（function_master 口径，含对齐填充 PB）」子句，100 件四维残扫全 clean。本脚本"
    "一次事务收口（载体编辑范围=presence 校验器补维+状态钉扎维护惯例授权的测试段/"
    "钉扎点，登记逻辑/扫描器段/模板文本零改动）：①27 个 FUNCTION_EVIDENCE 行原地升 "
    "v4（file_path 实查 3324/3329/3334/3339/3344/3349/3354/3359/3364/3369/3374/"
    "3379/3384/3389/3394/3399/3429/3479/3514/3519/3524/3779/3784/3799/3804/3809/"
    "3814；11 行 v3→v4+16 行 v1→v4；盘面重算 sha/size 断言==钉扎，description 追加 "
    "v4 补子句注记）；②载体校验器补维——evidence_num_findings 增加 presence 缺失"
    "拒绝：含 body token 的边界声明必须同时含排他端/body/槽位/填充四 token，缺任一"
    "即 finding（文案点名缺失维度+函数名；R2 缺陷=只对已有槽位/填充 token 校值，"
    "删除声明滑过），verify_all 范围行更新为 presence+value 双语义（four-token "
    "presence enforced; values asserted against metadata+function_master），"
    "check_deliverables/模块 docstring 同步；负测两级——单元级自测增补「整条删除"
    "槽位/填充子句」变异体（缺失场景非错值，检出且文案点名缺失维度+函数名），"
    "--test-verify-scan 增补 TIER 2e 声明缺失端到端（克隆内删子句→子进程 --verify "
    "rc≠0 输出 EVID-NUM CHECK FAIL 缺失 finding，去注入正控 rc==0，与既有 2a/2b/2d "
    "并列编号、两级标注纪律保持）；状态钉扎维护性更新至 R3 终态（036 v60→61、"
    "FINAL_ROWS 3895→3896、registry 尾 3817→3818；B20_R2_SESSION→B20_R3_SESSION="
    "S-20261201-005 轮次改名+R1/R2 历史会话行钉扎保留、载体行 3815 钉 v4）+耦合演练"
    "预期跟随（run_test_verify_scan 2c 预注册停止点=R3 钉扎 036 版本检查「60 != 61」、"
    "run_test_rollback in-tree --verify 预期=模拟 B20 态对 R3 钉扎的文档化状态推进"
    "「58 != 61」，沿 B19-R3 edit-C 同类）——--verify 在 R3 后真实可绿且含 "
    "presence+value 校验层。登记面：①27 行升 v4+载体 ART-P06-3815 升 v4（264651B/"
    "edfc0866… 实算==磁盘，description 追加 presence 校验句，created_at/created_by="
    "本会话锚点）；②ART-P06-3818 自登记本脚本（REMEDIATION_SCRIPT 沿 3055/3312/"
    "3313/3314/3816/3817 惯例）；③036 快照 v60→v61（3896 行=3895+1 自登记，0 drift，"
    "snapshot_gate 全字段校验）；④VAL-P06-002 executed_at 跟随 v61=锚点（"
    "ISSUE-P06-024 单行跟随策略，v58/v59/v60 历史跟随标记保留）；⑤session_history "
    "本行；⑥checkpoint（last_completed_task_id=P06-B20-R3、last_session_id="
    "S-20261201-005、notes 追加 R3 段、next_session_plan=B20-R3 待外部复审；"
    "current_batch_id=P06-B20/current_module_id/open_issue_ids 不变沿 B13-R1 先例）"
    "与 manifest notes（英文 R3 段落）。issue_tracker 103 行零触碰（061 门禁句/OPEN/"
    "created==updated 只读断言在位）；ART-P02-002 不动；evidence_registry/"
    "function_progress/module_tasks/batch_tasks/project_tasks 零触碰；27 个 "
    "evidence.json 交付件与全部函数报告零触碰（零函数触碰：R 轮不跑 L1/L2 rel32、"
    "绝不运行 p03_validate_classification.py）；R1/R2 自行 3816/3817 与 R1/R2 脚本"
    "字节 reg==disk 不触碰；既有 ISSUE-P06-050/051/052/055/056/057/058/059/060/061 "
    "保持 OPEN")
SH_ARTS = ("automation/scripts/p06_b20_r3_register.py;automation/scripts/"
           "p06_b20_register.py（presence 缺失拒绝+R3 终态钉扎）；analysis/"
           "function_reports/FUNC-0xd1cd40 等 27 个 evidence.json（主会话已补齐"
           "子句，本轮登记随动）；tracking/csv/artifact_registry.csv（27 行 v4+"
           "3815 v4+3818 自登记+036 v61）；automation/validators/"
           "p06_registry_validation.json（v61）；tracking/csv/validation_results.csv"
           "（VAL-P06-002 跟随）；tracking/csv/session_history.csv；tracking/"
           "session/session_checkpoint.json；config/project_manifest.json")
SH_ISSUES = ("本批零新增 issue；issue_tracker 103 行零触碰（061 行 B20 门禁句只读"
             "断言在位）；既有 ISSUE-P06-050/051/052/055/056/057/058/059/060/061 "
             "保持 OPEN")
SH_NOTES = ("复现命令：python3 automation/scripts/p06_b20_r3_register.py --self-test、"
            "--verify、--check-deliverables 与 --test-no-post-envelope-exit（应 "
            "PASS）；--test-refusal 与 --test-rollback（隔离树，依赖 git 历史 "
            "b6c09d5+真树 R2 态跟踪面覆盖，应 PASS）；python3 -I automation/validators/"
            "p06_validate_registry.py（应 PASS 3896 行 0 drift）；python3 -I "
            "automation/validators/p05_validate_call_graph.py（应 7/7 PASS）；"
            "python3 -I automation/scripts/p06_b20_register.py --self-test 与 "
            "--test-verify-scan（整改后载体应 PASS：含证据数值校验-单元级五变异体"
            "负测（含子句删除缺失场景）与 TIER 2a/2b/2d/2e 完整 --verify 端到端注入）；"
            "python3 -I automation/scripts/p06_b20_register.py --verify（应全量 "
            "PASS：含 EVID-NUM CHECK 四 token presence+value 执行零失配与 v61/3896/"
            "3818 新钉扎）；3815 v4 sha 复算：sha256sum automation/scripts/"
            "p06_b20_register.py（==edfc0866…）；本提交以 GIT_*_DATE 定点使记录时间"
            "==提交时间；SHA 见 git log")

CK_R3_NOTE = (
    " P06-B20-R3（S-20261201-005，2026-12-01）：R2 收口 B20 外审整改①续后，外审复审"
    "确认四项修复并新发现——载体 evidence_num_findings() 对槽位/填充只「有则校值」"
    "不查「应存缺失」，整条删除「槽位…填充…」子句的声明可滑过检，负测未覆盖缺失"
    "场景。整改规则：凡含 body token 的边界声明必须排他端/body/槽位/填充四 token "
    "齐备（presence 完备性）。主会话完成文件面：27 个边界声明缺槽位/填充子句的 "
    "evidence.json（d 组 GENERATED 密集模块短语形态差异所致）补「；槽位 SB"
    "（function_master 口径，含对齐填充 PB）」子句，100 件四维残扫全 clean。本脚本"
    "一次事务登记收口（载体编辑范围=presence 校验器补维+状态钉扎维护惯例授权的测试"
    "段/钉扎点，登记逻辑/扫描器段/模板文本零改动）：①27 个 FUNCTION_EVIDENCE 行原地"
    "升 v4（file_path 实查 3324/3329/3334/3339/3344/3349/3354/3359/3364/3369/3374/"
    "3379/3384/3389/3394/3399/3429/3479/3514/3519/3524/3779/3784/3799/3804/3809/"
    "3814；11 行 v3→v4+16 行 v1→v4；盘面重算 sha/size 断言==钉扎，description 追加 "
    "v4 补子句注记）；②载体校验器补维：evidence_num_findings 增加 presence 缺失"
    "拒绝（含 body token 的边界声明必须四 token 齐备，缺任一即 finding，verify_all "
    "范围行 presence+value 双语义）；自测增补子句删除变异体（单元级）+TIER 2e 声明"
    "缺失端到端（克隆内删子句→子进程 --verify rc≠0 输出缺失 finding、去注入正控 "
    "rc==0）；③状态钉扎维护性更新至 R3 终态（036 v60→61、FINAL_ROWS 3895→3896、"
    "registry 尾 3817→3818、B20_R3_SESSION=S-20261201-005+R1/R2 历史行钉扎）+耦合"
    "演练预期跟随（沿 B19-R3 edit-C 同类）。登记面：27 行升 v4+载体 ART-P06-3815 升 "
    "v4（264651B/edfc0866… 实算==磁盘）+ART-P06-3818 自登记（REMEDIATION_SCRIPT）+"
    "036 快照 v60→v61（3896 行 0 drift，snapshot_gate 全字段校验）+VAL-P06-002 跟随 "
    "v61+session_history S-20261201-005 行+checkpoint/manifest notes R3 段。"
    "issue_tracker 103 行零触碰；ART-P02-002 不动；evidence_registry/function_"
    "progress/module_tasks/batch_tasks/project_tasks 零触碰；27 个 evidence.json "
    "交付件与全部函数报告零触碰；R1/R2 自行 3816/3817 与 R1/R2 脚本字节 reg==disk "
    "不触碰；零函数触碰；既有 ISSUE-P06-050/051/052/055/056/057/058/059/060/061 "
    "保持 OPEN。P06-B20-R3 待外部复审。")
MF_R3_NOTE = (
    " P06-B20-R3 (S-20261201-005, 2026-12-01): the R2 external re-review "
    "confirmed the four repaired dimensions and surfaced a NEW finding — the "
    "carrier's evidence_num_findings() checks the slot/padding tokens "
    "VALUE-ONLY (present tokens are value-checked, absent ones are not "
    "required), so a claim whose slot/padding clause was deleted entirely "
    "passed the sweep, and the negative drills covered wrong values only. "
    "Remediation rule: ANY claim carrying the body token is a BOUNDARY claim "
    "and must carry ALL FOUR tokens (exclusive-end/body/slot/padding) — "
    "presence completeness. The main session fixed the file plane: the 27 "
    "evidence.json files whose boundary claims lacked the slot/padding "
    "clause (the d-group GENERATED-dense phrase-form difference) now carry "
    "the 「；槽位 SB（function_master 口径，含对齐填充 PB）」 clause, and the "
    "batch-wide four-token sweep over all 100 files returns clean. ONE "
    "transaction registers the file plane and the carrier presence verifier "
    "(the carrier edit scope is the remediation presence dimension plus the "
    "established state-pin maintenance convention; registration logic, the "
    "scanner section and the registered template texts untouched): (1) the "
    "27 FUNCTION_EVIDENCE rows (located by file_path: ART-P06-3324/3329/"
    "3334/3339/3344/3349/3354/3359/3364/3369/3374/3379/3384/3389/3394/3399/"
    "3429/3479/3514/3519/3524/3779/3784/3799/3804/3809/3814) upgraded to v4 "
    "in place (11 rows v3->v4 and 16 rows v1->v4 — the version surface read "
    "off the live table; size/sha recomputed from disk, asserted == the "
    "pins; description gains the v4 clause-completion note); (2) the carrier "
    "gains the PRESENCE rejection in evidence_num_findings: a body-token "
    "claim missing any of 排他端/body/槽位/填充 is itself a finding naming "
    "the missing dimensions and the function, the verify_all scope line "
    "declares the presence+value dual semantics, and the negative drills "
    "gain the missing scenario at BOTH levels (the unit-level clause-"
    "deletion mutant and TIER 2e — the clause deleted in the drill clone, "
    "the SUBPROCESS --verify exiting non-zero with the missing finding "
    "named, the de-injected same-clone control green); (3) run_verify's "
    "state pins advance to the R3 terminal state (036 v60->61, FINAL_ROWS "
    "3895->3896, registry tail 3817->3818, the R1/R2 session rows kept as "
    "checked history) with the coupled drill expectations following (the "
    "B19-R3 edit-C class). Registration plane: the 27 rows + the carrier "
    "ART-P06-3815 upgraded v4 (264651B/edfc0866... recomputed == disk), "
    "ART-P06-3818 self-registered (REMEDIATION_SCRIPT), 036 snapshot v60->"
    "v61 (3896 rows, 0 drift, snapshot_gate full-field validation), "
    "VAL-P06-002 follows v61, session_history S-20261201-005 appended, "
    "checkpoint pointers moved to P06-B20-R3. issue_tracker untouched (103 "
    "rows; the 061 gate sentence/OPEN/created==updated asserted read-only); "
    "ART-P02-002 untouched; evidence_registry/function_progress/module_"
    "tasks/batch_tasks/project_tasks untouched; the 27 evidence.json "
    "deliverables and all function reports untouched (zero function-plane "
    "touches); the R1/R2 self rows 3816/3817 and the R1/R2 script bytes "
    "reg==disk (untouched). Existing ISSUE-P06-050..061 stay OPEN. "
    "P06-B20-R3 awaits external re-review.")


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
    """Pure in-place version upgrade (2438/v-note append precedent) to v4:
    an evidence row from v1 (note_exact: the short v1 description) or v3
    (endswith the R2 v3 note), or the carrier row from v3 (endswith the R2
    carrier-note tail). Refuses anything but the exact pinned old state;
    every untouched column is carried over verbatim. size/sha_hex are passed
    in (the disk recompute lives at the call sites) so --self-test can
    exercise this production function on synthetic rows."""
    if row[0] != spec["aid"]:
        sys.exit(f"FATAL: upgrade_row called on {row[0]!r} != {spec['aid']}")
    if row[10] != spec["old_ver"]:
        sys.exit(f"FATAL: {spec['aid']} version {row[10]!r} != "
                 f"{spec['old_ver']} (target already upgraded, or drift)")
    if row[8] != spec["old_size"] or row[9] != spec["old_sha"]:
        sys.exit(f"FATAL: {spec['aid']} v{spec['old_ver']} pin mismatch "
                 f"(size/sha {row[8]!r}/{row[9][:12]}… != {spec['old_size']}/"
                 f"{spec['old_sha'][:12]}…)")
    if spec["note_exact"]:
        if row[13] != spec["old_note"]:
            sys.exit(f"FATAL: {spec['aid']} description {row[13]!r} != the "
                     "v1 pin")
    elif not row[13].endswith(spec["old_note"]):
        sys.exit(f"FATAL: {spec['aid']} description does not end at the "
                 f"v{spec['old_ver']} append pin")
    if row[11] != spec["old_anchor"] or row[12] != spec["old_session"]:
        sys.exit(f"FATAL: {spec['aid']} stamps {row[11]!r}/{row[12]!r} != the "
                 f"v{spec['old_ver']} pin {spec['old_anchor']!r}/"
                 f"{spec['old_session']!r}")
    if str(size) == spec["old_size"] and sha_hex == spec["old_sha"]:
        sys.exit(f"FATAL: {spec['aid']} recomputed bytes equal the "
                 f"v{spec['old_ver']} pin — nothing to upgrade")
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
    """The ART-P06-3818 self-registration row (3055/3312/3313/3314/3816/3817
    column shape: REMEDIATION_SCRIPT/PYTHON, empty function_id/module_id,
    related 035;046), sha/size == this script's own bytes."""
    blob = open(os.path.abspath(__file__), "rb").read()
    row = [SELF_AID, TASK, BATCH, "", "", "REMEDIATION_SCRIPT", SCRIPT_REL,
           "PYTHON", str(len(blob)), hashlib.sha256(blob).hexdigest(),
           "1", T, SESSION, SCRIPT_DESC, "VERIFIED",
           "ART-P06-035;ART-P06-046"]
    scan_cred([row], SELF_AID)
    return row


def build_sh_row(T):
    """The S-20261201-005 session_history row (14 columns, the R-round
    shape)."""
    return [SESSION, T[:10], SH_GOAL, "P06", BATCH + ";" + TASK, SH_FIDS,
            SH_WORK, SH_ARTS, "0", "0", SH_ISSUES,
            f"{ROOT}/tracking/session/session_checkpoint.json",
            NEW_PLAN, SH_NOTES]


def validate_sh_row(row, tag, date):
    """Structural + content validation of the S-20261201-005 row (used before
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
        ("外审整改" in row[6], "work_completed missing the remediation record"),
        ("ART-P06-3818" in row[6] and "v61" in row[6] and "ART-P06-3815" in row[6],
         "work_completed missing the self-row/carrier/snapshot records"),
        ("evidence_num_findings" in row[6] and "槽位/填充" in row[6],
         "work_completed missing the presence record"),
        (row[8] == "0" and row[9] == "0", "function counts != 0/0"),
        (row[10] == SH_ISSUES, "issues_created drifted"),
        (row[11].endswith("tracking/session/session_checkpoint.json"),
         "checkpoint_path wrong"),
        (row[12] == NEW_PLAN, "next_session_plan != the R3 plan pin "
                              "(the checkpoint IS updated this round)"),
        ("--self-test" in row[13] and "3896" in row[13],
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
    """Pure: the R3 checkpoint update (B13-R1 convention: batch/module/open/
    pending/blocked/status/current_phase unchanged). Refuses a partially
    executed run via the session marker."""
    if "（S-20261201-005" in ck.get("notes", ""):
        sys.exit("ONE-SHOT GUARD: checkpoint notes already carry the R3 marker")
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
    r["notes"] = ck.get("notes", "") + CK_R3_NOTE
    # §12 guard covers the ADDED paragraph only: the pre-existing notes are
    # the committed record (see the R1/R2/R3/R1/R2 registrars' apply_checkpoint
    # note)
    scan_cred([[CK_R3_NOTE]], "checkpoint-notes")
    return r


def apply_manifest(mf, T):
    """Pure: the manifest notes gain the English R3 paragraph (status
    untouched). Refuses a partially executed run."""
    if "(S-20261201-005" in mf.get("notes", ""):
        sys.exit("ONE-SHOT GUARD: manifest notes already carry the R3 marker")
    if not iso_ok(T):
        sys.exit("FATAL: production anchor not set")
    r = json.loads(json.dumps(mf))
    r["notes"] = mf.get("notes", "") + MF_R3_NOTE
    # §12 guard covers the ADDED paragraph only (see apply_checkpoint)
    scan_cred([[MF_R3_NOTE]], "manifest-notes")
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
    for the R1/R2 scripts' self rows 3816/3817 ALWAYS (this round must not
    have touched the earlier rounds' scripts; the registered rows pin the
    on-disk bytes)."""
    row = reg_byid.get(SELF_AID)
    if row is not None:
        blob = open(os.path.abspath(__file__), "rb").read()
        if row[9] != hashlib.sha256(blob).hexdigest() or row[8] != str(len(blob)):
            sys.exit(f"FATAL: executed script bytes differ from registered row "
                     f"{SELF_AID} (reg==disk assertion)")
    for aid, rel in ((R1_SELF_AID, R1_SCRIPT_REL), (R2_SELF_AID, R2_SCRIPT_REL)):
        prow = reg_byid.get(aid)
        if prow is None:
            sys.exit(f"FATAL: registry row {aid} missing (post-R2 state)")
        pblob = open(os.path.join(ROOT, rel), "rb").read()
        if prow[9] != hashlib.sha256(pblob).hexdigest() \
                or prow[8] != str(len(pblob)):
            sys.exit(f"FATAL: {rel} on disk differs from registered row "
                     f"{aid} (R3 must not touch the earlier rounds' scripts)")


def _bare_validator_drift(tag):
    """Run the bare validator with a throwaway --json-out (never the tracked
    snapshot) and return (rc, drift artifact-id set). The tracked snapshot is
    not touched."""
    td = tempfile.mkdtemp(prefix="b20r3gate-")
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
    v58(B20)/v59(B20-R1)/v60(B20-R2) follow markers present (history) and no
    marker for THIS round."""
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
    if VR_FOLLOW_R1 not in v2[0][15] or VR_FOLLOW_B20 not in v2[0][15] \
            or VR_FOLLOW_R2 not in v2[0][15]:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {VAL002} missing the "
                 "R2/R1/B20 follow markers (post-R2 state)")
    if VR_FOLLOW in v2[0][15]:
        sys.exit(f"ONE-SHOT GUARD: {tag}: {VAL002} follow marker "
                 f"{VR_FOLLOW!r} already present")
    return v2[0]


def _check_vr_post(rows, snap_exec, tag):
    """--verify surface: the coupled state moved to the v61 anchor; the
    v55..v60 follow markers stay as history."""
    p3 = [r for r in rows[1:] if r and r[0] == VR_P03]
    if len(p3) != 1 or p3[0][10] != "PASS" or p3[0][14] != VR_P03_TS:
        sys.exit(f"VERIFY FAIL: {VR_P03} drifted from the single-row "
                 f"{VR_P03_TS} PASS state")
    v2 = [r for r in rows[1:] if r and r[0] == VAL002]
    if len(v2) != 1 or v2[0][14] != snap_exec \
            or VR_FOLLOW not in v2[0][15] or VR_FOLLOW_R1 not in v2[0][15] \
            or VR_FOLLOW_B20 not in v2[0][15] or VR_FOLLOW_R2 not in v2[0][15]:
        sys.exit(f"VERIFY FAIL: {VAL002} not at the coupled v61 follow state "
                 f"(rows={len(v2)}, executed_at={v2 and v2[0][14]!r} vs "
                 f"{snap_exec!r}, R3 marker="
                 f"{'present' if v2 and VR_FOLLOW in v2[0][15] else 'absent'}, "
                 f"R2 marker="
                 f"{'present' if v2 and VR_FOLLOW_R2 in v2[0][15] else 'absent'}, "
                 f"R1 marker="
                 f"{'present' if v2 and VR_FOLLOW_R1 in v2[0][15] else 'absent'}, "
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
        "p06_b20_register_carrier_r3", os.path.join(ROOT, CARRIER_REL))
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
    # upgrade_row (production function, pure entry): positives on the THREE
    # shapes (v3->v4 evidence, v1->v4 evidence, v3->v4 carrier), then mutants
    T0 = "2026-12-31T00:00:00Z"
    _ev3_spec = next(s for s in TARGET_EVIDENCE if s["old_ver"] == "3")
    ev3 = [_ev3_spec["aid"], BATCH, BATCH, _ev3_spec["fid"], "MOD-015",
           "FUNCTION_EVIDENCE", _ev3_spec["path"], "JSON",
           _ev3_spec["old_size"], _ev3_spec["old_sha"], "3", PREV_ANCHOR,
           PREV_SESSION, EV_OLD_NOTE + EV_NOTE_V3, "VERIFIED", ""]
    up = upgrade_row(ev3, _ev3_spec, T0, _ev3_spec["new_size"],
                     _ev3_spec["new_sha"])
    assert up[0:8] == ev3[0:8], "identity columns drifted"
    assert up[4] == "MOD-015" and up[14] == "VERIFIED" and up[15] == "", \
        "VERIFIED/module/related drifted"
    assert up[8] == str(_ev3_spec["new_size"]) and up[9] == _ev3_spec["new_sha"]
    assert up[10] == "4" and up[11] == T0 and up[12] == SESSION
    assert up[13] == EV_OLD_NOTE + EV_NOTE_V3 + EV_NOTE_V4
    assert up[13].count("；v4（") == 1 \
        and up[13].endswith("sha/size 随写入重算")
    _ev1_spec = next(s for s in TARGET_EVIDENCE if s["old_ver"] == "1")
    ev1 = [_ev1_spec["aid"], BATCH, BATCH, _ev1_spec["fid"], "MOD-032",
           "FUNCTION_EVIDENCE", _ev1_spec["path"], "JSON",
           _ev1_spec["old_size"], _ev1_spec["old_sha"], "1",
           _ev1_spec["old_anchor"], _ev1_spec["old_session"],
           EV_OLD_NOTE, "VERIFIED", ""]
    up1 = upgrade_row(ev1, _ev1_spec, T0, _ev1_spec["new_size"],
                      _ev1_spec["new_sha"])
    assert up1[10] == "4" and up1[13] == EV_OLD_NOTE + EV_NOTE_V4, up1[13]
    _car_spec = TARGET_CARRIER
    car3 = [_car_spec["aid"], BATCH, BATCH, "", "", "REGISTRATION_SCRIPT",
            CARRIER_REL, "PYTHON", _car_spec["old_size"], _car_spec["old_sha"],
            "3", PREV_ANCHOR, PREV_SESSION,
            "P06-B20 登记脚本（十六模块收官批沿 B14/B18/B19 先例……）" +
            _car_spec["old_note"], "VERIFIED", _car_spec["related"]]
    upc = upgrade_row(car3, _car_spec, T0, _car_spec["new_size"],
                      _car_spec["new_sha"])
    assert upc[0:8] == car3[0:8], "carrier identity columns drifted"
    assert upc[8] == str(_car_spec["new_size"]) \
        and upc[9] == _car_spec["new_sha"] and upc[10] == "4"
    assert upc[13] == car3[13] + _car_spec["new_note"]
    assert upc[15] == _car_spec["related"], "carrier related drifted"
    for _spec, _base, _tag in ((_ev3_spec, ev3, "ev-v3"), (_ev1_spec, ev1, "ev-v1"),
                               (_car_spec, car3, "car")):
        _note_needle = ("!= the v1 pin" if _spec["note_exact"]
                        else f"does not end at the v{_spec['old_ver']} append pin")
        for _mtag, _mut, _msg in (
                ("wrong-id", lambda r: r.__setitem__(0, "ART-P06-9999"),
                 "upgrade_row called on"),
                ("already-v4", lambda r: r.__setitem__(10, "4"), "version"),
                ("old-sha-drift", lambda r: r.__setitem__(9, "0" * 64),
                 "pin mismatch"),
                ("note-drift", lambda r: r.__setitem__(13, "x"),
                 _note_needle)):
            _r = _base[:]
            _mut(_r)
            try:
                upgrade_row(_r, _spec, T0, _spec["new_size"], _spec["new_sha"])
                sys.exit(f"SELF-TEST FAIL: upgrade mutant accepted "
                         f"({_tag}/{_mtag})")
            except SystemExit as e:
                if _msg not in str(e):
                    raise
        try:  # recomputed bytes == the old pin -> nothing to upgrade
            upgrade_row(_base, _spec, T0, int(_spec["old_size"]),
                        _spec["old_sha"])
            sys.exit(f"SELF-TEST FAIL: no-op upgrade accepted ({_tag})")
        except SystemExit as e:
            if "nothing to upgrade" not in str(e):
                raise
    for _spec, _base, _tag in ((_ev3_spec, ev3, "ev-v3"),
                               (_car_spec, car3, "car")):
        _r = _base[:]
        _r[11] = "2026-11-30T00:00:00Z"  # stamps drift
        try:
            upgrade_row(_r, _spec, T0, _spec["new_size"], _spec["new_sha"])
            sys.exit(f"SELF-TEST FAIL: stamp-drift mutant accepted ({_tag})")
        except SystemExit as e:
            if "stamps" not in str(e):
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
    # 整改 presence carrier verification: drive the LIVE edited carrier's
    # numeric-consistency checker against PRODUCTION data — zero findings on
    # the real tree over all FOUR tokens (presence + values); runtime-injected
    # wrong numbers (the reviewed 323B body defect, the exclusive-end ±1
    # mutant) AND the missing scenario (the slot/padding clause DELETED) into
    # ISOLATED copies are detected and rejected
    carrier = _load_carrier()
    assert carrier.evidence_num_findings() == [], \
        "SELF-TEST FAIL: real-tree evidence numeric findings"
    _etd = tempfile.mkdtemp(prefix="p06b20r3evnum-")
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
        assert "body 139B" in _etxt and "排他端 0xd1cd2b" in _etxt \
            and "槽位 160B" in _etxt and "填充 21B" in _etxt, \
            "SELF-TEST FAIL: the corrected boundary numbers missing from the copy"
        carrier.ROOT = _etd
        try:
            open(_vp, "w", encoding="utf-8").write(
                _etxt.replace("body 139B", "body 323B"))
            _f = carrier.evidence_num_findings()
            assert any(x[0] == "FUNC-0xd1cca0" and "body 323B" in x[1]
                       and "139" in x[1] for x in _f), _f
            open(_vp, "w", encoding="utf-8").write(
                _etxt.replace("排他端 0xd1cd2b", "排他端 0xd1cd2c"))
            _f = carrier.evidence_num_findings()
            assert any(x[0] == "FUNC-0xd1cca0" and "排他端 0xd1cd2c" in x[1]
                       and "0xd1cd2b" in x[1] for x in _f), _f
            # the R3 presence rule: DELETING the whole slot/padding clause (a
            # missing scenario, NOT a wrong value) must be detected, naming
            # the missing dimensions and the function
            _nodel = _etxt.replace("；槽位 160B=entry..0xd1cd40 含填充 21B", "")
            assert _nodel != _etxt, \
                "SELF-TEST FAIL: the slot/padding clause to delete not found"
            open(_vp, "w", encoding="utf-8").write(_nodel)
            _f = carrier.evidence_num_findings()
            assert any(x[0] == "FUNC-0xd1cca0"
                       and "missing 槽位/填充 declaration" in x[1] for x in _f), _f
        finally:
            carrier.ROOT = _saved_croot
        assert carrier.evidence_num_findings() == []
    finally:
        shutil.rmtree(_etd, ignore_errors=True)
    # the 整改 source-level asserts: the carrier really wires the presence
    # rule into the checker and the scope output, really carries the R3
    # terminal pins, and the unit drill really contains the deletion mutant
    csrc = open(os.path.join(ROOT, CARRIER_REL), encoding="utf-8").read()
    assert "EVID_END_RE" in csrc and "排他端 0x" in csrc, \
        "SELF-TEST FAIL: the carrier lacks the exclusive-end regex"
    _va = csrc.split("def verify_all", 1)[1].split("\ndef ", 1)[0]
    assert "four-token presence enforced" in _va \
        and "排他端==end_va_exclusive" in _va and "EVID-NUM CHECK" in _va, \
        "SELF-TEST FAIL: verify_all lacks the presence+value scope output"
    _ck_fn = csrc.split("def evidence_num_findings", 1)[1].split("\ndef ", 1)[0]
    assert "EVID_END_RE.finditer" in _ck_fn \
        and "end_va_exclusive" in _ck_fn \
        and "claim missing " in _ck_fn \
        and "all FOUR tokens" in _ck_fn, \
        "SELF-TEST FAIL: the checker lacks the presence rejection"
    assert 'B20_SNAP_VER = "61"' in csrc and "B20_FINAL_ROWS = 3896" in csrc \
        and 'B20_REG_TAIL = "ART-P06-3818"' in csrc \
        and 'B20_R3_SESSION = "S-20261201-005"' in csrc \
        and 'B20_R2_SESSION = "S-20261201-004"' in csrc \
        and 'B20_R1_SESSION_HIST = "S-20261201-003"' in csrc, \
        "SELF-TEST FAIL: carrier run_verify lacks the R3 terminal pins"
    _st = csrc.split("def run_self_test", 1)[1].split("\ndef ", 1)[0]
    assert "missing 槽位/填充 declaration" in _st, \
        "SELF-TEST FAIL: the unit drill lacks the deletion mutant"
    assert "TIER 2e" in csrc and "missing-declaration injection" in csrc, \
        "SELF-TEST FAIL: the carrier lacks the 2e tier"
    assert "60 != 61" in csrc and "58 != 61" in csrc, \
        "SELF-TEST FAIL: the coupled drill expectations were not updated"
    # the carrier's --self-test, end-to-end (its five-mutant unit drill included)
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
            check_issue_plane([["h"] * 17] + _rr, "selftest-it-" + _tag, expect=1)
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
        sys.exit("SELF-TEST FAIL: checkpoint R3 marker re-apply accepted")
    except SystemExit as e:
        if "already carry the R3 marker" not in str(e):
            raise
    _mf = {"status": "P06_IN_PROGRESS", "notes": "seed"}
    _mfn = apply_manifest(_mf, T0)
    assert _mf["status"] == _mfn["status"] and "(S-20261201-005" in _mfn["notes"]
    try:
        apply_manifest(_mfn, T0)
        sys.exit("SELF-TEST FAIL: manifest R3 marker re-apply accepted")
    except SystemExit as e:
        if "already carry the R3 marker" not in str(e):
            raise
    # production-data coverage: the LIVE pre-R3 checkpoint/manifest plus the
    # appended paragraphs (the drill-native path — catches §12 shapes in the
    # pre-existing record text interacting with this round's appends)
    _ck_live = json.load(open(f"{ROOT}/{CK}", encoding="utf-8"))
    _mf_live = json.load(open(f"{ROOT}/{MF}", encoding="utf-8"))
    assert "（S-20261201-005" not in _ck_live.get("notes", "")
    assert "(S-20261201-005" not in _mf_live.get("notes", "")
    assert apply_checkpoint(_ck_live, T0)["notes"].endswith(CK_R3_NOTE)
    assert apply_manifest(_mf_live, T0)["notes"].endswith(MF_R3_NOTE)
    # VR follow: positive + negatives on synthetic 16-col rows
    def _vr(vid, ts, result="PASS", notes="n"):
        return [vid, "STATIC_CONSISTENCY", "REPO", "", "t", "env", "bid", "rev",
                "exp", "act", result, "diff", "EV", "ART", ts, notes]
    _good = [["h"] * 16, _vr(VR_P03, VR_P03_TS),
             _vr(VAL002, PREV_ANCHOR,
                 notes="x" + VR_FOLLOW_B20 + VR_FOLLOW_R1 + VR_FOLLOW_R2)]
    got = _check_vr_pre(_good, PREV_ANCHOR, "selftest-vr-positive")
    assert got[14] == PREV_ANCHOR and VR_FOLLOW not in got[15]
    for _tag, _rows in (
            ("p03-wrong-ts", [["h"] * 16, _vr(VR_P03, "2026-11-30T04:35:35Z"),
                              _vr(VAL002, PREV_ANCHOR,
                                  notes="x" + VR_FOLLOW_B20 + VR_FOLLOW_R1
                                        + VR_FOLLOW_R2)]),
            ("v2-decoupled", [["h"] * 16, _vr(VR_P03, VR_P03_TS),
                              _vr(VAL002, "2026-11-30T07:00:00Z",
                                  notes="x" + VR_FOLLOW_B20 + VR_FOLLOW_R1
                                        + VR_FOLLOW_R2)]),
            ("v2-marked", [["h"] * 16, _vr(VR_P03, VR_P03_TS),
                           _vr(VAL002, PREV_ANCHOR,
                               notes="x" + VR_FOLLOW_B20 + VR_FOLLOW_R1
                                     + VR_FOLLOW_R2 + VR_FOLLOW)]),
            ("r2-marker-missing", [["h"] * 16, _vr(VR_P03, VR_P03_TS),
                                   _vr(VAL002, PREV_ANCHOR,
                                       notes="x" + VR_FOLLOW_B20 + VR_FOLLOW_R1)]),
            ("r1-marker-missing", [["h"] * 16, _vr(VR_P03, VR_P03_TS),
                                   _vr(VAL002, PREV_ANCHOR,
                                       notes="x" + VR_FOLLOW_B20
                                             + VR_FOLLOW_R2)]),
            ("v2-missing", [["h"] * 16, _vr(VR_P03, VR_P03_TS)])):
        try:
            _check_vr_pre(_rows, PREV_ANCHOR, "selftest-vr-" + _tag)
            sys.exit(f"SELF-TEST FAIL: VR negative accepted ({_tag})")
        except SystemExit as e:
            if "PRECONDITION REFUSAL" not in str(e) and "ONE-SHOT GUARD" not in str(e):
                raise
    _marked = _apply_vr_follow(_vr(VAL002, PREV_ANCHOR,
                                   notes="x" + VR_FOLLOW_B20 + VR_FOLLOW_R1
                                         + VR_FOLLOW_R2))
    assert _marked[14] == T0 and VR_FOLLOW in _marked[15] \
        and VR_FOLLOW_R2 in _marked[15] and VR_FOLLOW_R1 in _marked[15] \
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
            ("wrong-session", lambda r: r.__setitem__(0, "S-20261201-004")),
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
    assert SNAP_VER_NEW != SNAP_VER_PREV and SELF_AID == "ART-P06-3818"
    assert CARRIER_AID == "ART-P06-3815" and REG_TAIL_PREV == "ART-P06-3817"
    assert R1_SELF_AID == "ART-P06-3816" and R2_SELF_AID == "ART-P06-3817"
    assert DRIFT_WANT == {s["aid"] for s in TARGETS} and len(DRIFT_WANT) == 28
    assert len(OPEN_ISSUE_IDS) == 10 and len(set(OPEN_ISSUE_IDS)) == 10
    assert iso_ok(PREV_ANCHOR) and PREV_ANCHOR == "2026-12-01T03:09:32Z"
    print("SELF-TEST PASS: assert_cols rejects 15/16/13-col rows and accepts "
          "well-formed 16/17/14-col rows; upgrade_row production function: "
          "the v3->v4 evidence-row positive, the v1->v4 evidence-row positive "
          "and the carrier-row v3->v4 positive with four mutants + the no-op "
          "upgrade + the stamp-drift mutant refused on all shapes; CRED_RE "
          "boundary: the 'Bearer sk-…' shape mention passes and a real key "
          "body is refused (AGENTS §12); 整改 presence carrier: the LIVE "
          "evidence_num_findings finds ZERO findings on the real tree over "
          "all FOUR tokens (presence + values) and DETECTS the "
          "runtime-injected 323B body defect, the exclusive-end ±1 mutant "
          "AND the slot/padding-clause DELETION (missing 槽位/填充 declaration "
          "named) in isolated copies (with the expected values/dimensions "
          "named); the carrier source really carries the exclusive-end "
          "regex, the presence rejection inside the checker, the "
          "presence+value verify_all scope output, the R3 terminal pins "
          "(036 v61/3896/ART-P06-3818/S-20261201-005 + the R1/R2 history "
          "pins), the unit deletion mutant, the TIER 2e tier and the "
          "coupled drill expectations (60 != 61 / 58 != 61); the carrier "
          "--self-test passes end-to-end (subprocess, incl. the five-mutant "
          "证据数值校验-单元级 negative); issue-plane read-only helpers: "
          "positives pass and six negatives refused (061/060/056 gate "
          "sentences, OPEN, created==updated, discovered session); "
          "checkpoint/manifest applies move exactly the declared field sets "
          "and refuse the R3 marker re-apply; VR pre-contract: positive "
          "passes, six negatives refused and the single-row follow appends "
          "exactly once keeping the R2/R1/B20 markers; session row: "
          "production construction validates, four mutants refused; "
          "arithmetic 3896==3895+1, snapshot 60->61, tail 3817->self 3818, "
          "carrier 3815, drift set == the 28 target rows, ten-issue open "
          "list")
    return


# ------------------------------ verify ---------------------------------------

def run_verify():
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != SELF_AID:
        sys.exit(f"VERIFY FAIL: registry not at the post-R3 state "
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
        if not r[13].endswith(spec["new_note"]) \
                or spec["old_note"] not in r[13]:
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
    for sid, tag in ((PREV_SESSION, "the R2 remediation session"),
                     ("S-20261201-003", "the R1 remediation session")):
        shr1 = [r for r in sh[1:] if r and r[0] == sid]
        if len(shr1) != 1:
            sys.exit(f"VERIFY FAIL: {sid} session rows {len(shr1)} != 1 ({tag})")
    ck = json.load(open(f"{ROOT}/{CK}", encoding="utf-8"))
    if ck.get("last_completed_task_id") != TASK \
            or ck.get("last_session_id") != SESSION \
            or ck.get("current_batch_id") != CK_BATCH_PREV \
            or ck.get("next_session_plan") != NEW_PLAN \
            or ck.get("last_checkpoint_time") != anchor \
            or not ck.get("notes", "").endswith(CK_R3_NOTE) \
            or ck.get("open_issue_ids") != OPEN_ISSUE_IDS \
            or ck.get("pending_task_ids") != [] \
            or ck.get("blocked_task_ids") != []:
        sys.exit("VERIFY FAIL: checkpoint not at the R3 post-state")
    mf = json.load(open(f"{ROOT}/{MF}", encoding="utf-8"))
    if mf.get("status") != "P06_IN_PROGRESS" \
            or not mf.get("notes", "").endswith(MF_R3_NOTE):
        sys.exit("VERIFY FAIL: manifest not at the R3 post-state")
    scan_cred([shr[0]], "VERIFY")
    # the carrier's FULL --verify surface at the R3 terminal state (L1+L2,
    # the evidence numeric-consistency layer executed over all FOUR tokens
    # with presence enforced and 0 mismatch, the §12 writing-plane scan, the
    # stale-caliber plane, the v61/3896/3818 pins, the bare validator) —
    # remediation is only closed when the negative drill exercises the REAL
    # path AND the carrier --verify is genuinely green at the current
    # terminal state
    cv = subprocess.run([sys.executable, "-I", os.path.join(ROOT, CARRIER_REL),
                         "--verify", "--root", ROOT],
                        capture_output=True, text=True)
    if cv.returncode != 0:
        sys.exit(f"VERIFY FAIL: carrier --verify rc={cv.returncode}: "
                 f"{cv.stdout[-300:]} {cv.stderr[-300:]}")
    assert "EVID-NUM CHECK PASS" in cv.stdout, \
        ("VERIFY FAIL: the carrier --verify passed without executing the "
         "evidence numeric-consistency layer (EVID-NUM CHECK PASS missing)")
    assert "four-token presence enforced" in cv.stdout \
        and "排他端==end_va_exclusive" in cv.stdout, \
        ("VERIFY FAIL: the carrier --verify scope line does not declare the "
         "presence+value semantics (the R3 verifier dimension not in the "
         "executed path)")
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: bare validator rc={g.returncode}: {g.stdout[-300:]}")
    print(f"VERIFY PASS: registry {FINAL_ROWS} rows tail {SELF_AID}; the 27 "
          f"FUNCTION_EVIDENCE rows and the carrier {CARRIER_AID} at v4 with "
          f"disk-recomputed size/sha, the appended v4 notes (整改 补子句句/"
          f"presence 校验句), session stamps, VERIFIED and untouched "
          f"columns verbatim; {SELF_AID} self-registered (REMEDIATION_SCRIPT, "
          f"reg==disk) and the R1/R2 script rows {R1_SELF_AID}/{R2_SELF_AID} "
          f"reg==disk (untouched); 036 v61 pinning the on-disk v61 snapshot "
          f"({FINAL_ROWS} rows PASS 0 drift); four-way anchor coupling at "
          f"{anchor}; VAL-P06-002 following v61 with the follow marker "
          f"(v58/v59/v60 history kept), VAL-P03-002 untouched; issue plane at "
          f"the post-B20 state read-only (103 rows, 061 gate sentence/OPEN/"
          f"created==updated, 056/060 markers); {SESSION} session row valid "
          f"with the R1/R2 session rows pinned as history; checkpoint/manifest "
          f"at the R3 post-state; carrier --verify FULL PASS at the R3 "
          f"terminal state (incl. the EXECUTED evidence numeric-consistency "
          f"layer over all four tokens with presence enforced and 0 mismatch, "
          f"the §12 writing-plane scan and the v61/3896/3818 pins); bare "
          f"validator 0 drift")


# --------------------------- read-only prestate report -----------------------

def run_check_deliverables():
    """--check-deliverables: read-only report of the R3 pre-state (the 27
    evidence rows + the carrier row at their pinned v1/v3 pre-upgrade states
    while the disk bytes sit at the NEW pins, the four-token presence+value
    check over the REAL tree, the whole registration plane, the read-only
    issue plane, idempotency markers). Exit 0 iff production may proceed."""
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
                  and r[11] == spec["old_anchor"] and r[12] == spec["old_session"])
        kind = "carrier row" if spec is TARGET_CARRIER else "evidence row"
        rep(f"{spec['aid']} ({kind}) at the pinned v{spec['old_ver']} "
            f"pre-upgrade state (the registered OLD bytes — the old-value "
            f"precheck)", at_old, r and f"v{r[10]} {r[8]}B")
    try:
        _disk_target_check("check-deliverables")
        rep("all 28 target files' disk bytes == the remediation pins (the "
            "clause-completed evidence bytes + the R3-edited carrier)", True)
    except SystemExit as e:
        rep("target disk pins", False, str(e))
    try:
        _assert_scripts_match_registry(byid)
        rep(f"R1/R2 script rows {R1_SELF_AID}/{R2_SELF_AID} reg==disk "
            "(untouched)", True)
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
        rep("on-disk snapshot file == the 036 v60 pin",
            str(os.path.getsize(snap_path)) == r36[8] and sha256(snap_path) == r36[9])
    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results(pre)")
    try:
        _check_vr_pre(vr, snap.get("executed_at"), "check-deliverables")
        rep(f"VR coupling: {VR_P03} single row @{VR_P03_TS} PASS + {VAL002} "
            "executed_at == snapshot, R2/R1/B20 markers present, no R3 follow "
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
    rep("checkpoint next_session_plan at the pre-R3 pin",
        ck.get("next_session_plan") == PREV_PLAN)
    mf = json.load(open(f"{ROOT}/{MF}", encoding="utf-8"))
    rep("manifest status P06_IN_PROGRESS without the R3 marker",
        mf.get("status") == "P06_IN_PROGRESS"
        and "(S-20261201-005" not in mf.get("notes", ""))
    live = byid
    for rel, aid in OVERLAY_PINNED:
        row = live.get(aid)
        blob = open(os.path.join(ROOT, rel), "rb").read()
        rep(f"overlay pin {rel}",
            row is not None and hashlib.sha256(blob).hexdigest() == row[9]
            and str(len(blob)) == row[8])
    # the FOUR-token presence+value check over the REAL tree (the live edited
    # carrier's implementation): zero mismatch asserted — the R3 verifier
    # dimension is real before this round registers it
    try:
        carrier = _load_carrier()
        f = carrier.evidence_num_findings()
        rep("the R3 evidence numeric-consistency check over the REAL tree: "
            "100 evidence files × numeric claims vs metadata+function_master "
            "over body/槽位/填充/排他端 with presence enforced → 0 mismatch",
            f == [],
            "; ".join(f"{a}: {b}" for a, b in f[:4]))
    except SystemExit as e:
        rep("live carrier numeric check", False, str(e))
    rc, drift = _bare_validator_drift("check-deliverables")
    rep(f"bare validator drift set == exactly the 28 target rows "
        f"(27 evidence + the carrier {CARRIER_AID})",
        rc != 0 and drift == DRIFT_WANT,
        f"rc={rc}, drift={sorted(drift)}")
    print("CHECK-DELIVERABLES: " + ("CLEAN — production run may proceed" if ok
                                    else "NOT CLEAN — fix the FAIL lines above first"))
    sys.exit(0 if ok else 1)


# ------------------------------ drills ---------------------------------------

def _overlay_test_tree(td):
    """Drill tree = git archive BASE_COMMIT (the post-R2 tree) +
    version-pinned shared scripts + the R1/R2 script rows version-pinned via
    their registry rows + the REAL TREE'S R2-STATE TRACKING PLANE (identical
    to the committed state; the R3 file plane is uncommitted) + the EDITED
    b20 carrier + the 27 on-disk evidence files (the clause-completed bytes)
    + THIS script. The overlaid registry legitimately still pins the pre-fix
    bytes of exactly the 28 target rows — that drift set IS the R3 pre-state;
    only the shared 035/046 scripts and the R1/R2 script rows are
    pin-checked (R16 discipline applies to the shared infrastructure and to
    the self row, checked in main)."""
    subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                   stdout=open(os.path.join(td, "base.tar"), "wb"))
    subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
    live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
    overlay = list(OVERLAY_PINNED)
    overlay += [(R1_SCRIPT_REL, R1_SELF_AID), (R2_SCRIPT_REL, R2_SELF_AID)]
    overlay += [(rel, None) for rel in DRILL_TRACKING]
    overlay += [(CARRIER_REL, None), (SCRIPT_REL, None)]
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
    td = tempfile.mkdtemp(prefix="p06b20r3refusal-")
    try:
        # scenario a: pre-existing ART-P06-3818 self row -> ONE-SHOT GUARD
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
        # scenario b: the carrier row ART-P06-3815 already v4 (partially
        # executed run)
        fresh()
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        for r_ in rows[1:]:
            if r_[0] == CARRIER_AID:
                r_[10] = "4"
        _write_csv(regp, rows)
        expect_refusal("ONE-SHOT GUARD")
        # scenario c: one evidence row already v4
        fresh()
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        for r_ in rows[1:]:
            if r_[0] == TARGET_EVIDENCE[0]["aid"]:
                r_[10] = "4"
        _write_csv(regp, rows)
        expect_refusal("ONE-SHOT GUARD")
        # scenario d: VAL-P06-002 R3 follow marker pre-present
        fresh()
        vrp = os.path.join(td, VR)
        rows = read_csv(vrp)
        for r_ in rows[1:]:
            if r_ and r_[0] == VAL002:
                r_[15] = r_[15] + VR_FOLLOW
        _write_csv(vrp, rows)
        expect_refusal("ONE-SHOT GUARD")
        # scenario e: checkpoint already at the R3 task
        fresh()
        ckp = os.path.join(td, CK)
        ckd = json.load(open(ckp, encoding="utf-8"))
        ckd["last_completed_task_id"] = TASK
        open(ckp, "w", encoding="utf-8").write(
            json.dumps(ckd, ensure_ascii=False, indent=2) + "\n")
        expect_refusal("ONE-SHOT GUARD")
        # scenario f: manifest notes already carry the R3 marker
        fresh()
        mfp = os.path.join(td, MF)
        mfd = json.load(open(mfp, encoding="utf-8"))
        mfd["notes"] = mfd.get("notes", "") + "(S-20261201-005"
        open(mfp, "w", encoding="utf-8").write(
            json.dumps(mfd, ensure_ascii=False, indent=2) + "\n")
        expect_refusal("ONE-SHOT GUARD")
        # scenario g: a target file's disk bytes drifted from the pin ->
        # PRECONDITION
        fresh()
        open(os.path.join(td, TARGET_EVIDENCE[0]["path"]), "ab").write(b"tampered\n")
        expect_refusal("PRECONDITION REFUSAL")
        # scenario h: the drift set grew beyond the 28 target rows (a
        # registered file OUTSIDE this round's scope and outside the reg==disk
        # assertions tampered — the b15 registrar row ART-P06-2438) ->
        # PRECONDITION from the drift-set check
        fresh()
        open(os.path.join(td, "automation/scripts/p06_b15_register.py"),
             "ab").write(b"tampered\n")
        expect_refusal("PRECONDITION REFUSAL")
        print("REFUSAL-TEST PASS: pre-seeded ART-P06-3818 row / ART-P06-3815 "
              "pre-upgraded to v4 / one evidence row pre-upgraded to v4 / "
              "VAL-P06-002 R3 follow marker pre-present / checkpoint already "
              "at P06-B20-R3 / manifest notes R3 marker pre-present -> "
              "ONE-SHOT GUARD; a target file's disk bytes drifted from the "
              "pin / the drift set grown beyond the 28 target rows -> "
              "PRECONDITION REFUSAL; all eight runs left every TOUCHED file "
              "byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def _norm_tree_bytes(blob, tree):
    return blob.replace(tree.encode(), b"<TREE>")


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p06b20r3rollback-a-")
    prod_ran = None
    td_b = None
    try:
        live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
        row = live.get(SELF_AID)
        prod_ran = (row is not None
                    and hashlib.sha256(open(os.path.abspath(__file__), "rb").read())
                    .hexdigest() == row[9])
        if not prod_ran:
            # pre-production: production-tree equality is impossible (the R3
            # records are not in the production tree yet) — assert determinism
            # across two independent drill trees instead, and say so
            td_b = tempfile.mkdtemp(prefix="p06b20r3rollback-b-")
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        base_counts = {x: len(base[x].splitlines()) for x in (REG, VR, SH)}
        assert base_counts[REG] == REG_ROWS + 1, base_counts  # header + 3895 rows
        # round 1: injected final-gate failure -> byte-level rollback
        r1 = _run_in_tree(td, T, "--inject-final-gate")
        assert r1.returncode != 0, "ROLLBACK-TEST FAIL: injected run exited 0"
        _assert_untouched(td, base)
        for x, n in base_counts.items():
            assert len(open(os.path.join(td, x), "rb").read().splitlines()) == n, \
                f"ROLLBACK-TEST FAIL: row count changed: {x}"
        # round 2: clean retry -> success; then the tree's own post-state
        # --verify must PASS — and THIS script's --verify gates the carrier's
        # full --verify surface at the R3 terminal state (L1+L2, the
        # four-token presence+value numeric layer, the §12 scan, the
        # v61/3896/3818 pins; the B15-R1 lesson; this in-tree verify is what
        # catches a missed Phase-1 transform that determinism comparison
        # alone cannot see)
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
                  "--verify at the R3 terminal state, incl. the executed four-token "
                  "presence+value numeric layer); changeset byte-equal to the production tree "
                  "(root/path normalization only); third run refused by the one-shot guard")
        else:
            print("ROLLBACK-TEST PASS (PRE-PRODUCTION MODE): injected final-gate failure "
                  "rolled back every TOUCHED file byte-identically and preserved row counts; "
                  "clean runs succeeded in two independent drill trees with byte-identical "
                  "changesets and in-tree post-state --verify PASS in BOTH trees (gating "
                  "the carrier's full --verify incl. the four-token presence+value numeric "
                  "layer; determinism proxy — production-tree equality deferred until the R3 "
                  "runs in production; path normalization only); third run refused by the "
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
        sys.exit("usage: p06_b20_r3_register.py <ANCHOR_ISO8601Z>")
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
    if _r3815 is not None and _r3815[10] != "3":
        _hits.append(f"artifact_registry: {CARRIER_AID} already v{_r3815[10]}")
    _r27 = [r for r in ar0[1:]
            if r and r[0] in {s["aid"] for s in TARGET_EVIDENCE}
            and r[10] != next(s["old_ver"] for s in TARGET_EVIDENCE
                              if s["aid"] == r[0])]
    if _r27:
        _hits.append("artifact_registry evidence rows already upgraded: "
                     + "/".join(r[0] for r in _r27))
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
    if "(S-20261201-005" in _mf0.get("notes", ""):
        _hits.append("manifest: notes already carry the R3 marker")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: continue exactly from the P06-B20-R2 post-registration state ----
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
                 "(not at the B20-R2 pre-review pin)")
    if "（S-20261201-005" in _ck0.get("notes", ""):
        sys.exit("ONE-SHOT GUARD: checkpoint notes already carry the R3 marker")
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
    # the recorded v60 snapshot is history now: the disk snapshot FILE must
    # still be the one 036 pins (size/sha), proving no one regenerated it
    if str(os.path.getsize(f"{ROOT}/{SNAP}")) != _r036[8] \
            or sha256(f"{ROOT}/{SNAP}") != _r036[9]:
        sys.exit("PRECONDITION REFUSAL: on-disk snapshot file does not match the "
                 "036 v60 pin (a stale or regenerated snapshot is in place)")
    if _r036[11] != PREV_ANCHOR or _r036[12] != PREV_SESSION:
        sys.exit(f"PRECONDITION REFUSAL: 036 stamps {_r036[11]!r}/{_r036[12]!r} "
                 f"!= the R2 anchor/session {PREV_ANCHOR!r}/{PREV_SESSION!r}")
    # every target row must sit at the exact pinned pre-upgrade state
    for spec in TARGETS:
        r = reg_byid.get(spec["aid"])
        if r is None or r[1] != spec["task_id"] or r[2] != spec["batch_id"] \
                or r[5] != spec["type"] or r[6] != spec["path"] or r[7] != spec["fmt"] \
                or r[10] != spec["old_ver"] or r[8] != spec["old_size"] \
                or r[9] != spec["old_sha"] or r[14] != "VERIFIED" \
                or r[15] != spec["related"] or r[11] != spec["old_anchor"] \
                or r[12] != spec["old_session"]:
            sys.exit(f"PRECONDITION REFUSAL: {spec['aid']} not at the pinned "
                     f"v{spec['old_ver']} pre-upgrade state (row={r})")
        if spec["note_exact"]:
            if r[13] != spec["old_note"]:
                sys.exit(f"PRECONDITION REFUSAL: {spec['aid']} description "
                         f"{r[13]!r} != the v1 pin")
        elif not r[13].endswith(spec["old_note"]):
            sys.exit(f"PRECONDITION REFUSAL: {spec['aid']} description does "
                     f"not end at the v{spec['old_ver']} append pin")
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
    # the ONLY registry-plane drift allowed is the 28 target rows this script fixes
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
    assert _r036n[10] == SNAP_VER_PREV  # still v60 in the Phase-1 build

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
        # ---- Phase 2: registry with the 28 v4 rows + self row (036 still v60) ----
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final-1)")
        proc = subprocess.run([sys.executable, "-I",
                               f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, FINAL_ROWS, T)
        # ---- Phase 3: re-pin 036 -> v61, then VR + SH + CK + MF ----
        byid2 = {rr[0]: i for i, rr in enumerate(new_ar)}
        r36 = new_ar[byid2["ART-P06-036"]]
        assert r36[10] == SNAP_VER_PREV, r36[10]
        r36[8] = str(os.path.getsize(snap_path))
        r36[9] = sha256(snap_path)
        r36[10] = SNAP_VER_NEW
        r36[11] = T
        r36[12] = SESSION
        r36[13] = (f"VAL-P06-002 验证记录（v{SNAP_VER_NEW}：P06-B20-R3 最终文件集重生成，"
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
        # ---- sole success confirmation (3896 rows, 0 drift)              ----
        gate_rc = 1  # test-only injection (identical production code path)
        if not inject_gate:
            gate = subprocess.run([sys.executable, "-I",
                                   f"{ROOT}/automation/validators/p06_validate_registry.py"],
                                  capture_output=True, text=True)
            gate_rc = gate.returncode
            if gate_rc != 0:
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b20r3gate-"), "gate.json")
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
    print(f"OK P06-B20-R3 records written with anchor {T} (session {SESSION})")
    print(f"  27 FUNCTION_EVIDENCE rows + {CARRIER_AID} upgraded to v4 in place "
          f"(11 rows v3->v4 + 16 rows v1->v4; disk-recomputed pins, appended v4 "
          f"notes, VERIFIED/untouched columns verbatim); {SELF_AID} "
          f"self-registered (REMEDIATION_SCRIPT, reg==disk); registry "
          f"rows_total={FINAL_ROWS}")
    print(f"  036 snapshot v{SNAP_VER_PREV}->v{SNAP_VER_NEW} (gate-validated, "
          f"{FINAL_ROWS} rows 0 drift); VAL-P06-002 executed_at={T} (follows "
          f"v61, single-row policy, history kept); session_history {SESSION} "
          f"appended; checkpoint task={TASK} session={SESSION} plan=B20-R3 待"
          f"外部复审; manifest notes R3 paragraph appended; issue_tracker 103 "
          f"rows untouched; zero functions touched; the deliverable files were "
          f"NOT written by this script (the main session's remediated bytes "
          f"were only pinned)")


if __name__ == "__main__":
    main()
