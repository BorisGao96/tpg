#!/usr/bin/env python3
"""P06-B19-R2 registration: the external re-review of B19-R1 (the R1
remediation commit 92943d1) CONFIRMED remediations (1)-(3) fixed and raised
finding (4) — automation/scripts/p06_b19_register.py's run_verify() calls
verify_all() but NOT scan_writing_plane(), while its docstring/output claimed
a "clean §12 scan" — verification output claiming a check that never
executed. THIS script closes the remediation in ONE transactional envelope:
the carrier edits (authorized by the remediation-4 scope: the run_verify
section, the self-test section, and the three state pins — registration
logic and template texts untouched) are already on disk, and this script
pins and registers them.

THE CARRIER EDITS ON DISK (bytes pinned, asserted before any write):
  A. run_verify() now calls scan_writing_plane("VERIFY") immediately after
     verify_all(): the scan scope file count (script source + all 255 batch
     report files = 256; the ONLY exclusion is the P01 frozen strings census
     ART-P01-008) and the result line are printed explicitly, and any hit is
     a non-zero exit; the run_verify docstring is rewritten so EVERY claimed
     check has a corresponding executed statement (外审整改④-① + ③);
  B. the three run_verify state pins advance to the R2 TERMINAL state
     (036 version 54 -> 56, FINAL_ROWS 3389 -> 3391, registry tail
     ART-P06-3311 -> ART-P06-3313): the function self-describes as
     "post-state read-only verification (re-runnable)", so its pins must
     point at the currently registered terminal state — this makes --verify
     genuinely green after the R2 registration, with the §12 scan included
     (外审整改④-B, a maintainability update);
  C. a new --test-verify-scan negative drill (外审整改④-②): inside an
     ISOLATED tree (255 report-file copies; the real tree is never written)
     a runtime-assembled synthetic credential body (ak_TEST…/32-char
     high-entropy) is injected into a copy of a deliverable OUTSIDE the
     three §12-sanitized pseudocode exports (FUNC-0xd1dd20/analysis.md);
     the --verify scan path must DETECT and REJECT it (non-zero exit naming
     the file), and the same scan section over the REAL tree must find ZERO
     hits; the carrier --self-test gains the same-shape negative case.
     On-disk: 187387 B / sha256 81c159e2dff5ad60dcbd520ac8adb1ef6d2cd9a5f8
     fd82fbdfd8d4f35c8a942d (asserted == the constant pin).

Registration plane (exactly what this script writes; TOUCHED = [REG, SNAP,
VR, SH, CK, MF] — issue_tracker is NOT touched):
  - artifact_registry.csv: ART-P06-3311 (the b19 carrier row) upgraded IN
    PLACE v2 -> v3 (size/sha recomputed from disk and asserted == the pin;
    description gains the v3 note; created_at/created_by move to THIS
    session's anchor; verification_status stays VERIFIED; related untouched)
    — plus the self-registration row ART-P06-3313 (REMEDIATION_SCRIPT per
    the 1894/1996/2439/2832/2833/3055/3312 precedent, sha/size == this
    script's own bytes, tail verified ART-P06-3312 with 3313 free before
    hard-coding);
  - 036 (ART-P06-036) snapshot row v55 -> v56: the validation snapshot is
    regenerated over the final file set (3391 rows = 3390 + 1 self row,
    0 drift) via the bare validator --json-out + p06_txn.snapshot_gate, then
    the 036 row is re-pinned;
  - validation_results.csv: VAL-P06-002 single row follows the v56 snapshot
    (executed_at := anchor, notes gain the follow marker — the ISSUE-P06-024
    single-row follow policy; the v53/v54/v55 follow markers are history and
    stay; VAL-P03-002 stays the single 04:35:34Z row);
  - session_history.csv: +1 row S-20261130-014 (14 columns, the R-round
    shape: zero functions touched);
  - session_checkpoint.json: last_completed_task_id=P06-B19-R2,
    last_session_id=S-20261130-014, current_batch_id stays P06-B19 (B13-R1
    convention), current_module_id/open_issue_ids/pending/blocked/status/
    current_phase unchanged, last_checkpoint_time := anchor, notes gain the
    Chinese R2 paragraph, next_session_plan := "B19-R2 待外部复审。…";
  - config/project_manifest.json: notes gain the English R2 paragraph
    (status untouched).
  - issue_tracker.csv: ZERO touch (102 rows); the ISSUE-P06-060 row's
    B19-R1 sentence and created_at == updated_at are asserted READ-ONLY.

The carrier --verify gate: run_verify now pins the R2 terminal state, so
after THIS registration the main-checkout carrier --verify is genuinely
green (L1+L2 over 51 functions, the NEW §12 writing-plane scan, the
stale-caliber plane, 3391/v56/3313 pins, bare validator) — the R2 script's
own --verify runs that full carrier surface as one of its gates. Pre-R2 the
carrier --verify reported the documented state-advance failure; post-R2 it
passes. (Pre-registration, the carrier's own --test-refusal/--test-rollback
cannot run — their R16 overlay check requires executed carrier bytes ==
registered row bytes, which only holds again after this registration; that
is the R1-documented structural consequence, and both drills run green in
the post-registration verification.)

Explicitly NOT done here: no function-plane work of any kind (R-round =
zero functions; NO L1/L2 rel32 verification, NO p03_validate_classification.py);
function_progress / analysis.md / evidence.json / module_tasks / batch_tasks /
project_tasks / issue_tracker / strings_census.txt / .gitignore byte-untouched;
ART-P02-002 untouched; no git commit (main session). Existing
ISSUE-P06-050/051/052/055/056/057/058/059/060 all stay OPEN.

Discipline (P06-B13-R1..B19-R1 lineage): ONE-SHOT guard over the
registration-plane record classes BEFORE any write; full pre-write
precondition block (checkpoint pinned at the P06-B19-R1/S-20261130-013 state
with the R1 plan and the nine-issue open list and current_batch_id=P06-B19;
registry 3390 rows tail ART-P06-3312; the carrier row at its exact pinned v2
state with the OLD sha/size pins while the disk bytes sit at the NEW pin;
snapshot v55 PASS 0-drift with executed_at == 036 created_at == the R1
anchor; VAL-P06-002 coupled to the snapshot with the R1 follow marker and no
R2 marker; issue plane at the post-R1 state; overlay pins 035/046; the R1
script row 3312 reg==disk; bare-validator drift set EXACTLY {ART-P06-3311});
ONE transactional envelope (the snapshot gate INSIDE; the final gate the
sole success confirmation INSIDE; BaseException rollback restores pre-run
bytes of every touched file); --self-test (assert_cols negatives/positives,
upgrade_row pure positives on the carrier v2->v3 shape + mutants, CRED_RE
boundary, the LIVE rectified carrier scanner driven against production data
with positive and negative cases incl. the analysis.md injection shape, the
carrier remediation source-level assertions, the carrier --test-verify-scan
drill end-to-end, the read-only issue-plane helpers, CK / MF / VR-follow /
session-row helpers, snapshot arithmetic) / --verify (read-only post-state;
gates the carrier's full --verify surface) / --check-deliverables (read-only
pre-state report; exit 0 iff production may proceed) / --test-refusal
(eight scenarios) / --test-rollback (isolated tree = git archive 92943d18 +
version-pinned overlay 035/046 + the edited carrier + THIS script; injected
final-gate failure rolls back byte-identically; the clean round ends with
THIS script's own in-tree --verify PASS — whose gates include the carrier's
full --verify at the R2 terminal state, the B15-R1 lesson; third run refused
by the one-shot guard) / --test-no-post-envelope-exit; all record
timestamps == the anchor (argv[1]).

Usage: p06_b19_r2_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --check-deliverables |
            --test-no-post-envelope-exit | --test-refusal | --test-rollback |
            --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, re, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261130-014"
TASK = "P06-B19-R2"
BATCH = "P06-B19"
PREV_SESSION = "S-20261130-013"
PREV_TASK = "P06-B19-R1"
CK_BATCH_PREV = "P06-B19"   # current_batch_id stays the batch through R rounds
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
BASE_COMMIT = "92943d18be3cb6672d8cc48fb85334a2a8b94254"  # post-B19-R1 tree (HEAD at build time)
SCRIPT_REL = "automation/scripts/p06_b19_r2_register.py"
CARRIER_REL = "automation/scripts/p06_b19_register.py"
R1_SCRIPT_REL = "automation/scripts/p06_b19_r1_register.py"

REG_ROWS = 3390             # pre-run registry data rows
REG_TAIL_PREV = "ART-P06-3312"
CARRIER_AID = "ART-P06-3311"  # the b19 carrier row (upgraded v2 -> v3 here)
R1_SELF_AID = "ART-P06-3312"  # the R1 script's self row (reg==disk asserted, untouched)
SELF_AID = "ART-P06-3313"     # this script's self-registration row
FINAL_ROWS = 3391             # REG_ROWS + 1 self row
SNAP_VER_PREV = "55"
SNAP_VER_NEW = "56"
VR_P03 = "VAL-P03-002"
VR_P03_TS = "2026-11-30T04:35:34Z"
VAL002 = "VAL-P06-002"
VR_FOLLOW = "；executed_at 跟随 v56 快照（B19-R2）"
VR_FOLLOW_R1 = "；executed_at 跟随 v55 快照（B19-R1）"  # history, asserted present
PREV_ANCHOR = "2026-11-30T15:44:21Z"  # the B19-R1 anchor (036/VR coupling pre-state)

PREV_PLAN = ("B19-R1 待外部复审。下一批：剩余小模块 sweep 批与 MOD-028（19）随 B20 推进；"
             "MOD-040 按 AGENTS §5 版本级识别不入函数批；P10 候选清单随 notes 维护"
             "（059 log.New 并发+050/051/052/057/058+056 处置门禁+060 凭据处置门禁）")
NEW_PLAN = ("B19-R2 待外部复审。下一批：剩余小模块 sweep 批与 MOD-028（19）随 B20 推进；"
            "MOD-040 按 AGENTS §5 版本级识别不入函数批；P10 候选清单随 notes 维护"
            "（059 log.New 并发+050/051/052/057/058+056 处置门禁+060 凭据处置门禁）")
OPEN_ISSUE_IDS = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052",
                  "ISSUE-P06-055", "ISSUE-P06-056", "ISSUE-P06-057",
                  "ISSUE-P06-058", "ISSUE-P06-059", "ISSUE-P06-060"]
ISSUE_060 = "ISSUE-P06-060"
ISSUE_056_MARKER = "P10 门禁约束（B18"  # the B18-appended gate constraint (read-only)
# the R1 single-cell append (asserted read-only: created_at==updated_at and
# the tail are the post-R1 state this round continues from)
ISSUE_060_R1_TAIL = ("；B19-R1（S-20261130-013）：三个伪代码导出件内联凭据字面量已按 §12 脱敏"
                     "（<redacted> 标记保留长度与坐标），本批撰写面+新导出件值暴露清零；"
                     "剩余暴露面=P01 strings_census（ART-P01-008 冻结件）与 git 历史"
                     "（既有条件）；轮换+配置迁移处置与 P10 门禁句不变")
# AGENTS §12 security boundary: a REAL key body (6+ alnum/_/- chars after sk-)
# matches CRED_RE and is refused in every row this script writes; the
# "Bearer sk-…" shape mention with the ellipsis passes.
CRED_RE = re.compile(r"sk-[A-Za-z0-9_-]{6,}")

# ---- the one in-place upgrade (the carrier edit, pinned) --------------------

TARGET_CARRIER = {
    "aid": "ART-P06-3311", "path": CARRIER_REL,
    "task_id": BATCH, "batch_id": BATCH,
    "type": "REGISTRATION_SCRIPT", "fmt": "PYTHON",
    "related": "ART-P06-035;ART-P06-046",
    "old_ver": "2", "new_ver": "3",
    "old_size": "177888",
    "old_sha": "d595c7347e6c0a2014c43cb65dad9f8307f8d818aab1dc9e80e30600a73e87c5",
    "new_size": 187387,
    "new_sha": "81c159e2dff5ad60dcbd520ac8adb1ef6d2cd9a5f8fd82fbdfd8d4f35c8a942d",
    # the description pin: the v2 row's description ENDS with the R1 append
    "old_note": ("；v2（P06-B19-R1/S-20261130-013 外审整改②）：CRED_RE 扫描范围整改——"
                 "排除面收敛至 P01 冻结 census，新增导出件（asm/伪代码）全覆盖+"
                 "合成凭据负向测试；sha/size 随写入重算"),
    "new_note": ("；v3（P06-B19-R2/S-20261130-014 外审整改④）：run_verify 加入 "
                 "scan_writing_plane 全量 §12 扫描+合成凭据负向测试+验证输出如实化；"
                 "状态钉扎维护性更新至 R2 终态（036 v56/3391 行/尾 3313）；"
                 "sha/size 随写入重算"),
}
TARGETS = (TARGET_CARRIER,)
DRIFT_WANT = {s["aid"] for s in TARGETS}
assert DRIFT_WANT == {"ART-P06-3311"}
assert len(TARGET_CARRIER["old_sha"]) == 64 and len(TARGET_CARRIER["new_sha"]) == 64
assert TARGET_CARRIER["old_sha"] != TARGET_CARRIER["new_sha"]
assert TARGET_CARRIER["old_ver"] == "2" and TARGET_CARRIER["new_ver"] == "3"

# ---- record texts -----------------------------------------------------------

SCRIPT_DESC = (
    "P06-B19-R2 外审整改④登记脚本（本 R2 载体，沿 3055/3312 惯例同轮自登记，sha/size "
    "实算==本文件磁盘字节）。外审复审 B19-R1：整改①②③确认修复，新发现④——b19 载体 "
    "run_verify() 调用 verify_all() 但不调用 scan_writing_plane()，而 docstring/输出"
    "声称 clean §12 scan（验证输出声称了未执行的检查）。本脚本一次事务完成载体三点编辑"
    "的登记面收口（编辑范围=外审整改④授权的 run_verify/自测/钉扎三点，登记逻辑与模板"
    "文本零改动）：①ART-P06-3311 升 v3（2438/3055 先例）：run_verify 在 verify_all() "
    "之后加入 scan_writing_plane(\"VERIFY\") 全量 §12 扫描（显式输出扫描范围文件数="
    "脚本自身+255 交付件=256 文件、唯一排除面=P01 冻结 census ART-P01-008、结果行 "
    "PASS/命中清单、命中即非零退出）+docstring 如实化（声称的每项检查都有对应执行语句）"
    "+新增 --test-verify-scan 负向演练（隔离树向非三脱敏伪代码的交付件副本 "
    "FUNC-0xd1dd20/analysis.md 注入运行期拼接合成凭据形体→--verify 扫描路径断言检出"
    "并拒绝→真树扫描段断言零命中）+--self-test 增补同形负向用例；187387B/81c159e2… "
    "盘面实算==pin 断言；②run_verify 三处状态钉扎维护性更新至 R2 终态（036 v54→56、"
    "FINAL_ROWS 3389→3391、registry 尾 3311→3313）——该函数自述 post-state read-only "
    "verification (re-runnable)，钉扎应指向当前已登记终态，--verify 在 R2 后真实可绿"
    "且含 §12 扫描；③ART-P06-3313 自登记本脚本（REMEDIATION_SCRIPT）；④036 快照 "
    "v55→v56（3391 行=3390+1 本自登记行，0 drift，snapshot_gate 全字段校验）；"
    "⑤VAL-P06-002 executed_at 跟随 v56=锚点（ISSUE-P06-024 单行跟随策略，历史跟随"
    "标记保留）；⑥session_history S-20261130-014 行；⑦checkpoint（task=P06-B19-R2/"
    "last_session=S-20261130-014/notes 追加 R2 段/plan=B19-R2 待外部复审；"
    "current_batch_id=P06-B19 不变沿 B13-R1 先例）与 manifest notes（英文 R2 段）更新。"
    "issue_tracker 102 行零触碰；ART-P02-002 不动；零函数触碰；事务载体：一次性守卫+"
    "写入前全量预检（裸验证器 drift 集=={3311} 单行断言）+最终门禁在包络内+包络外零"
    "验证器+BaseException 字节回滚；CRED_RE 凭据守卫（AGENTS §12）；自带升级正负自测/"
    "活体载体扫描器正负用例（--self-test 经 importlib 驱动整改后载体 cred_shape_hits"
    "+子进程驱动 --test-verify-scan）/060 只读预态断言/CK/MF/VR/会话行助手用例/"
    "--test-rollback（92943d1 基树+整改后载体+本脚本覆盖层，清跑后树内本脚本 --verify "
    "PASS——其内部门禁含整改后载体全量 --verify=含 §12 扫描与 3391/v56/3313 新钉扎）/"
    "拒绝演练；既有 ISSUE-P06-050/051/052/055/056/057/058/059/060 保持 OPEN")

SH_GOAL = ("P06-B19-R2 外审整改④登记收口：b19 载体 run_verify 补 scan_writing_plane "
           "全量 §12 扫描+合成凭据负向测试+验证输出如实化+状态钉扎维护至 R2 终态+"
           "自登记（B19-R2 复审前置）")
SH_FIDS = ("零函数触碰（纯验证载体整改+登记面：ART-P06-3311 v3+ART-P06-3313 自登记+"
           "036 v56）")
SH_WORK = (
    "B19-R1 外审复审：整改①②③确认修复，新发现④——b19 登记脚本 run_verify() 调用 "
    "verify_all() 但不调用 scan_writing_plane()，而 docstring/输出声称 clean §12 scan"
    "（验证输出声称了未执行的检查）。整改三项由本 R2 一次事务收口（载体编辑范围=外审"
    "整改④授权的 run_verify/自测/钉扎三点，登记逻辑与模板文本零改动）：①--verify 加入"
    "完整 §12 扫描——run_verify 在 verify_all() 之后调用 scan_writing_plane(\"VERIFY\")，"
    "显式输出扫描范围文件数（脚本自身+本批 255 交付件=256 文件，唯一排除面=P01 冻结 "
    "census ART-P01-008）与结果行（PASS/命中清单），命中即非零退出，docstring 改写为"
    "如实描述（声称的每项检查都有对应执行语句）；②负向测试——载体新增 --test-verify-scan "
    "演练：隔离树（255 交付件副本，真树绝不触碰）向非三脱敏伪代码的交付件 "
    "FUNC-0xd1dd20/analysis.md 注入运行期拼接合成凭据形体（ak_TEST…/32 字符高熵）→以 "
    "--verify 的扫描路径（scan_writing_plane）运行→断言检出并拒绝（非零退出且报文点名"
    "注入文件）→再对真树跑同一扫描段断言零命中；--self-test 同步增补 analysis.md 注入形"
    "负向用例；③验证输出如实化——run_verify 的 docstring 与 PASS 行逐项对应实际执行的"
    "检查（verify_all L1+L2/§12 全量扫描/陈旧口径面/036/VR/issue/会话行/裸验证器），"
    "不再声称未执行的检查；④状态钉扎维护性更新（外审整改④-B 授权）——run_verify 三处"
    "钉扎升至 R2 终态（036 v54→56、FINAL_ROWS 3389→3391、registry 尾 3311→3313），使"
    "该自述 re-runnable 的函数在 R2 后真实可绿且含 §12 扫描。登记面：①ART-P06-3311 升 "
    "v3（187387B/81c159e2… 实算==磁盘，description 追加 v3 注记，created_at/created_by="
    "本会话锚点）；②ART-P06-3313 自登记本脚本（REMEDIATION_SCRIPT 沿 3055/3312 惯例）；"
    "③036 快照 v55→v56（3391 行=3390+1 自登记，0 drift，snapshot_gate 全字段校验）；"
    "④VAL-P06-002 executed_at 跟随 v56=锚点（ISSUE-P06-024 单行跟随策略，历史跟随标记"
    "保留）；⑤session_history 本行；⑥checkpoint（last_completed_task_id=P06-B19-R2、"
    "last_session_id=S-20261130-014、notes 追加 R2 段、next_session_plan=B19-R2 待外部"
    "复审；current_batch_id=P06-B19/current_module_id/open_issue_ids 不变沿 B13-R1 "
    "先例）与 manifest notes（英文 R2 段落）。issue_tracker 102 行零触碰（060 行 R1 句"
    "在位只读断言、created_at==updated_at 保持）；ART-P02-002 不动；零函数触碰（R 轮"
    "不跑 L1/L2 rel32、绝不运行 p03_validate_classification.py）；既有 ISSUE-P06-050/"
    "051/052/055/056/057/058/059 保持 OPEN")
SH_ARTS = ("automation/scripts/p06_b19_r2_register.py;automation/scripts/"
           "p06_b19_register.py（run_verify/自测/钉扎三点整改）；tracking/csv/"
           "artifact_registry.csv（3311 v3+3313 自登记+036 v56）；automation/validators/"
           "p06_registry_validation.json（v56）；tracking/csv/validation_results.csv"
           "（VAL-P06-002 跟随）；tracking/csv/session_history.csv；tracking/session/"
           "session_checkpoint.json；config/project_manifest.json")
SH_ISSUES = ("本批零新增 issue；issue_tracker 102 行零触碰（060 行 B19-R1 句只读断言"
             "在位）；既有 ISSUE-P06-050/051/052/055/056/057/058/059/060 保持 OPEN")
SH_NOTES = ("复现命令：python3 automation/scripts/p06_b19_r2_register.py --self-test、"
            "--verify、--check-deliverables 与 --test-no-post-envelope-exit（应 PASS）；"
            "--test-refusal 与 --test-rollback（隔离树，依赖 git 历史 92943d1，应 "
            "PASS）；python3 -I automation/validators/p06_validate_registry.py（应 "
            "PASS 3391 行 0 drift）；python3 -I automation/validators/"
            "p05_validate_call_graph.py（应 7/7 PASS）；python3 -I automation/scripts/"
            "p06_b19_register.py --self-test 与 --test-verify-scan（整改后载体应 "
            "PASS）；python3 -I automation/scripts/p06_b19_register.py --verify（应"
            "全量 PASS：含 §12 扫描段执行与 3391/v56/3313 新钉扎）；3311 v3 sha 复算："
            "sha256sum automation/scripts/p06_b19_register.py（==81c159e2…）；本提交以 "
            "GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log")

CK_R2_NOTE = (
    " P06-B19-R2（S-20261130-014，2026-11-30）：B19-R1 复审新发现④整改一次事务登记"
    "收口——b19 登记脚本 run_verify() 调用 verify_all() 但不调用 scan_writing_plane()，"
    "而 docstring/输出声称 clean §12 scan（验证输出声称了未执行的检查）。整改三面由本 "
    "R2 载体编辑+登记面同轮完成（编辑范围=外审整改④授权的 run_verify/自测/钉扎三点，"
    "登记逻辑与模板文本零改动）：①run_verify 在 verify_all() 之后加入 "
    "scan_writing_plane(\"VERIFY\") 全量 §12 扫描——显式输出扫描范围文件数（脚本自身+"
    "255 交付件=256 文件，唯一排除面=P01 冻结 census ART-P01-008）与结果行（PASS/命中"
    "清单），命中即非零退出；docstring 改写为如实描述（声称的每项检查都有对应执行语句）；"
    "②负向测试：载体新增 --test-verify-scan——隔离树向非三脱敏伪代码的交付件副本"
    "（FUNC-0xd1dd20/analysis.md）注入运行期拼接合成凭据形体（ak_TEST…/32 字符高熵），"
    "--verify 扫描路径断言检出并拒绝，真树扫描段断言零命中；--self-test 同步增补同形"
    "负向用例；③验证输出如实化：docstring/PASS 行逐项对应实际执行的检查；④状态钉扎"
    "维护性更新至 R2 终态（036 v54→56、FINAL_ROWS 3389→3391、registry 尾 3311→3313）"
    "——该函数自述 post-state read-only verification (re-runnable)，钉扎应指向当前已"
    "登记终态，--verify 在 R2 后真实可绿且含 §12 扫描。登记面：ART-P06-3311 升 v3"
    "（187387B/81c159e2… 实算==pin 断言，description 追加 v3 注记）+ART-P06-3313 自"
    "登记（REMEDIATION_SCRIPT）+036 快照 v55→v56（3391 行 0 drift，snapshot_gate 全"
    "字段校验）+VAL-P06-002 跟随 v56+session_history S-20261130-014 行+checkpoint/"
    "manifest notes R2 段。issue_tracker 102 行零触碰；ART-P02-002 不动；零函数触碰；"
    "既有 ISSUE-P06-050/051/052/055/056/057/058/059/060 保持 OPEN。P06-B19-R2 待外部"
    "复审。")
MF_R2_NOTE = (
    " P06-B19-R2 (S-20261130-014, 2026-11-30): the B19-R1 re-review confirmed "
    "remediations (1)-(3) fixed and raised finding (4) — the b19 registrar's "
    "run_verify() called verify_all() but NOT scan_writing_plane() while its "
    "docstring/output claimed a clean §12 scan (verification output claiming a "
    "check that never executed). ONE transaction closes the remediation "
    "(carrier edits + registration plane; the edit scope is the "
    "remediation-4-authorized three points — run_verify/self-test/state pins — "
    "with registration logic and template texts untouched): (A) run_verify now "
    "calls scan_writing_plane(\"VERIFY\") after verify_all() — the scan scope "
    "file count (script source + 255 batch report files = 256; the ONLY "
    "exclusion is the P01 frozen strings census ART-P01-008) and the result "
    "line are printed explicitly, any hit is a non-zero exit, and the docstring "
    "is rewritten so every claimed check has a corresponding executed "
    "statement; (B) negative test: a new --test-verify-scan drill injects a "
    "runtime-assembled synthetic credential body (ak_TEST…/32-char "
    "high-entropy) into a copy of a deliverable OUTSIDE the three sanitized "
    "pseudocode exports (FUNC-0xd1dd20/analysis.md) inside an isolated tree — "
    "the --verify scan path must DETECT and REJECT it (non-zero exit naming "
    "the file), and the same scan section over the real tree must find ZERO "
    "hits; the carrier --self-test gains the same-shape negative case; (C) "
    "output honesty: the docstring/PASS line of run_verify now names only "
    "checks actually executed; (D) the three run_verify state pins advance to "
    "the R2 terminal state (036 v54->56, FINAL_ROWS 3389->3391, registry tail "
    "3311->3313) — the function self-describes as post-state read-only "
    "verification (re-runnable), so its pins point at the currently registered "
    "terminal state and --verify is genuinely green post-R2 with the §12 scan "
    "included. Registration plane: ART-P06-3311 upgraded v2->v3 (187387B/"
    "81c159e2… recomputed from disk, asserted == the pin; v3 note appended), "
    "ART-P06-3313 self-registered (REMEDIATION_SCRIPT), 036 snapshot v55->v56 "
    "(3391 rows, 0 drift, snapshot_gate full-field validation), VAL-P06-002 "
    "follows v56, session_history S-20261130-014 appended, checkpoint pointers "
    "moved to P06-B19-R2. issue_tracker untouched (102 rows; the 060 R1 "
    "sentence asserted read-only); ART-P02-002 untouched; zero function-plane "
    "touches; existing ISSUE-P06-050..060 stay OPEN. P06-B19-R2 awaits "
    "external re-review.")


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
    """Pure in-place version upgrade (2438/v-note append precedent) for the
    carrier row, v2 -> v3. Refuses anything but the exact pinned old state;
    every untouched column is carried over verbatim. size/sha_hex are passed
    in (the disk recompute lives at the call sites) so --self-test can
    exercise this production function on synthetic rows."""
    if row[0] != spec["aid"]:
        sys.exit(f"FATAL: upgrade_row called on {row[0]!r} != {spec['aid']}")
    if row[10] != spec["old_ver"]:
        sys.exit(f"FATAL: {spec['aid']} version {row[10]!r} != "
                 f"{spec['old_ver']} (target already upgraded, or drift)")
    if row[8] != spec["old_size"] or row[9] != spec["old_sha"]:
        sys.exit(f"FATAL: {spec['aid']} v2 pin mismatch (size/sha "
                 f"{row[8]!r}/{row[9][:12]}… != {spec['old_size']}/"
                 f"{spec['old_sha'][:12]}…)")
    if not row[13].endswith(spec["old_note"]):
        sys.exit(f"FATAL: {spec['aid']} description does not end at the v2 "
                 "append pin")
    if str(size) == spec["old_size"] and sha_hex == spec["old_sha"]:
        sys.exit(f"FATAL: {spec['aid']} recomputed bytes equal the v2 pin — "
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
    """The ART-P06-3313 self-registration row (3055/3312 column shape:
    REMEDIATION_SCRIPT/PYTHON, empty function_id/module_id, related
    035;046), sha/size == this script's own bytes."""
    blob = open(os.path.abspath(__file__), "rb").read()
    row = [SELF_AID, TASK, BATCH, "", "", "REMEDIATION_SCRIPT", SCRIPT_REL,
           "PYTHON", str(len(blob)), hashlib.sha256(blob).hexdigest(),
           "1", T, SESSION, SCRIPT_DESC, "VERIFIED",
           "ART-P06-035;ART-P06-046"]
    scan_cred([row], SELF_AID)
    return row


def build_sh_row(T):
    """The S-20261130-014 session_history row (14 columns, the R-round
    shape)."""
    return [SESSION, T[:10], SH_GOAL, "P06", BATCH + ";" + TASK, SH_FIDS,
            SH_WORK, SH_ARTS, "0", "0", SH_ISSUES,
            f"{ROOT}/tracking/session/session_checkpoint.json",
            NEW_PLAN, SH_NOTES]


def validate_sh_row(row, tag, date):
    """Structural + content validation of the S-20261130-014 row (used before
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
        ("外审整改④" in row[6], "work_completed missing the remediation record"),
        ("ART-P06-3313" in row[6] and "v56" in row[6] and "ART-P06-3311" in row[6],
         "work_completed missing the self-row/carrier/snapshot records"),
        ("--test-verify-scan" in row[6],
         "work_completed missing the negative-drill record"),
        (row[8] == "0" and row[9] == "0", "function counts != 0/0"),
        (row[10] == SH_ISSUES, "issues_created drifted"),
        (row[11].endswith("tracking/session/session_checkpoint.json"),
         "checkpoint_path wrong"),
        (row[12] == NEW_PLAN, "next_session_plan != the R2 plan pin "
                              "(the checkpoint IS updated this round)"),
        ("--self-test" in row[13] and "3391" in row[13],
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


def _check_issue_056_row(r56, tag):
    """Read-only: the 056 row carries the B18 gate marker."""
    if ISSUE_056_MARKER not in r56[11]:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: ISSUE-P06-056 proposed_solution "
                 "missing the B18 gate-constraint marker")


def _check_issue_060_row(r60, tag):
    """Read-only: the 060 row is OPEN, discovered by the B19 session,
    created_at == updated_at, proposed_solution ends at the R1 append tail
    (the post-R1 state this round continues from; ZERO writes this round)."""
    if r60[8] != "OPEN":
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {ISSUE_060} status {r60[8]!r}")
    if r60[9] != "S-20261130-012":
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {ISSUE_060} discovered_session_id "
                 f"{r60[9]!r} != S-20261130-012")
    if r60[14] != r60[15]:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {ISSUE_060} created_at != "
                 "updated_at")
    if not r60[11].endswith(ISSUE_060_R1_TAIL):
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {ISSUE_060} proposed_solution "
                 "does not end at the R1 append tail")
    if "B19-R1（S-20261130-013）" not in r60[11]:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {ISSUE_060} missing the R1 "
                 "marker (post-R1 state)")


def check_issue_plane(rows, tag):
    """Read-only post-R1 pre-state of the issue tracker: 102 data rows x 17
    cols; the 056 row carries the B18 gate marker; the 060 row is at the R1
    appended state. ZERO writes this round."""
    assert_cols(rows, 17, tag)
    if len(rows) - 1 != 102:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: issue_tracker rows "
                 f"{len(rows) - 1} != 102")
    _check_issue_056_row(rows[_find_issue_row(rows, "ISSUE-P06-056", tag)], tag)
    _check_issue_060_row(rows[_find_issue_row(rows, ISSUE_060, tag)], tag)


def apply_checkpoint(ck, T):
    """Pure: the R2 checkpoint update (B13-R1 convention: batch/module/open/
    pending/blocked/status/current_phase unchanged). Refuses a partially
    executed run via the session marker."""
    if "（S-20261130-014" in ck.get("notes", ""):
        sys.exit("ONE-SHOT GUARD: checkpoint notes already carry the R2 marker")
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
    r["notes"] = ck.get("notes", "") + CK_R2_NOTE
    # §12 guard covers the ADDED paragraph only: the pre-existing notes are
    # the committed record (see the R1 registrar's apply_checkpoint comment)
    scan_cred([[CK_R2_NOTE]], "checkpoint-notes")
    return r


def apply_manifest(mf, T):
    """Pure: the manifest notes gain the English R2 paragraph (status
    untouched). Refuses a partially executed run."""
    if "(S-20261130-014" in mf.get("notes", ""):
        sys.exit("ONE-SHOT GUARD: manifest notes already carry the R2 marker")
    if not iso_ok(T):
        sys.exit("FATAL: production anchor not set")
    r = json.loads(json.dumps(mf))
    r["notes"] = mf.get("notes", "") + MF_R2_NOTE
    # §12 guard covers the ADDED paragraph only (see apply_checkpoint)
    scan_cred([[MF_R2_NOTE]], "manifest-notes")
    return r


# --------------------------- disk / prestate checks ---------------------------

def _disk_carrier_check(tag):
    """The remediated carrier bytes on disk must equal the constant R2 pin.
    Read-only."""
    p = os.path.join(ROOT, TARGET_CARRIER["path"])
    if not os.path.exists(p):
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {TARGET_CARRIER['path']} missing")
    blob = open(p, "rb").read()
    if len(blob) != TARGET_CARRIER["new_size"] \
            or hashlib.sha256(blob).hexdigest() != TARGET_CARRIER["new_sha"]:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {TARGET_CARRIER['path']} disk "
                 f"bytes ({len(blob)}B/{hashlib.sha256(blob).hexdigest()[:12]}…) "
                 f"!= the remediation pin ({TARGET_CARRIER['new_size']}B/"
                 f"{TARGET_CARRIER['new_sha'][:12]}…)")


def _assert_scripts_match_registry(reg_byid):
    """reg==disk for the self row when it already exists (pre-run skip), and
    for the R1 script's self row 3312 ALWAYS (R2 must not have touched the
    R1 script; its registered row pins the on-disk bytes)."""
    row = reg_byid.get(SELF_AID)
    if row is not None:
        blob = open(os.path.abspath(__file__), "rb").read()
        if row[9] != hashlib.sha256(blob).hexdigest() or row[8] != str(len(blob)):
            sys.exit(f"FATAL: executed script bytes differ from registered row "
                     f"{SELF_AID} (reg==disk assertion)")
    r1row = reg_byid.get(R1_SELF_AID)
    if r1row is None:
        sys.exit(f"FATAL: registry row {R1_SELF_AID} missing (post-R1 state)")
    r1blob = open(os.path.join(ROOT, R1_SCRIPT_REL), "rb").read()
    if r1row[9] != hashlib.sha256(r1blob).hexdigest() \
            or r1row[8] != str(len(r1blob)):
        sys.exit(f"FATAL: {R1_SCRIPT_REL} on disk differs from registered row "
                 f"{R1_SELF_AID} (R2 must not touch the R1 script)")


def _bare_validator_drift(tag):
    """Run the bare validator with a throwaway --json-out (never the tracked
    snapshot) and return (rc, drift artifact-id set). The tracked snapshot is
    not touched."""
    td = tempfile.mkdtemp(prefix="b19r2gate-")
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
    R1 follow marker present (history) and no marker for THIS round."""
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
    if VR_FOLLOW_R1 not in v2[0][15]:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {VAL002} missing the R1 follow "
                 "marker (post-R1 state)")
    if VR_FOLLOW in v2[0][15]:
        sys.exit(f"ONE-SHOT GUARD: {tag}: {VAL002} follow marker "
                 f"{VR_FOLLOW!r} already present")
    return v2[0]


def _check_vr_post(rows, snap_exec, tag):
    """--verify surface: the coupled state moved to the v56 anchor; the
    v53/v54/v55 follow markers stay as history."""
    p3 = [r for r in rows[1:] if r and r[0] == VR_P03]
    if len(p3) != 1 or p3[0][10] != "PASS" or p3[0][14] != VR_P03_TS:
        sys.exit(f"VERIFY FAIL: {VR_P03} drifted from the single-row "
                 f"{VR_P03_TS} PASS state")
    v2 = [r for r in rows[1:] if r and r[0] == VAL002]
    if len(v2) != 1 or v2[0][14] != snap_exec \
            or VR_FOLLOW not in v2[0][15] or VR_FOLLOW_R1 not in v2[0][15]:
        sys.exit(f"VERIFY FAIL: {VAL002} not at the coupled v56 follow state "
                 f"(rows={len(v2)}, executed_at={v2 and v2[0][14]!r} vs "
                 f"{snap_exec!r}, R2 marker="
                 f"{'present' if v2 and VR_FOLLOW in v2[0][15] else 'absent'}, "
                 f"R1 marker="
                 f"{'present' if v2 and VR_FOLLOW_R1 in v2[0][15] else 'absent'})")


# ------------------------------ self-test -----------------------------------

def _load_carrier():
    """Import the LIVE edited b19 carrier module (its scanner and the
    remediation-4 additions are the objects of the verification). Module
    level is side-effect free (constants + self-asserts only)."""
    import importlib.util
    spec = importlib.util.spec_from_file_location(
        "p06_b19_register_carrier_r2", os.path.join(ROOT, CARRIER_REL))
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
    # upgrade_row (production function, pure entry): positive on the carrier
    # v2->v3 shape + mutants
    T0 = "2026-12-31T00:00:00Z"
    v2ca = ["ART-P06-3311", BATCH, BATCH, "", "", "REGISTRATION_SCRIPT",
            CARRIER_REL, "PYTHON", TARGET_CARRIER["old_size"],
            TARGET_CARRIER["old_sha"], "2", PREV_ANCHOR, PREV_SESSION,
            "P06-B19 登记脚本（六仓库模块批沿 B14/B18 先例……）" +
            TARGET_CARRIER["old_note"], "VERIFIED", TARGET_CARRIER["related"]]
    up = upgrade_row(v2ca, TARGET_CARRIER, T0, TARGET_CARRIER["new_size"],
                     TARGET_CARRIER["new_sha"])
    assert up[0:8] == v2ca[0:8], "identity columns drifted"
    assert up[8] == str(TARGET_CARRIER["new_size"]) and up[9] == TARGET_CARRIER["new_sha"]
    assert up[10] == "3" and up[11] == T0 and up[12] == SESSION
    assert up[13] == v2ca[13] + TARGET_CARRIER["new_note"]
    assert up[13].count("；v3（") == 1 and up[13].endswith("sha/size 随写入重算")
    assert up[14] == "VERIFIED" and up[15] == TARGET_CARRIER["related"], \
        "VERIFIED/related drifted"
    for _tag, _mut, _msg in (
            ("wrong-id", lambda r: r.__setitem__(0, "ART-P06-9999"),
             "upgrade_row called on"),
            ("already-v3", lambda r: r.__setitem__(10, "3"), "version"),
            ("old-sha-drift", lambda r: r.__setitem__(9, "0" * 64),
             "v2 pin mismatch"),
            ("note-drift", lambda r: r.__setitem__(13, "x"),
             "does not end at the v2 append pin")):
        _r = v2ca[:]
        _mut(_r)
        try:
            upgrade_row(_r, TARGET_CARRIER, T0, TARGET_CARRIER["new_size"],
                        TARGET_CARRIER["new_sha"])
            sys.exit(f"SELF-TEST FAIL: upgrade mutant accepted ({_tag})")
        except SystemExit as e:
            if _msg not in str(e):
                raise
    try:  # recomputed bytes == the v2 pin -> nothing to upgrade
        upgrade_row(v2ca, TARGET_CARRIER, T0, int(TARGET_CARRIER["old_size"]),
                    TARGET_CARRIER["old_sha"])
        sys.exit("SELF-TEST FAIL: no-op upgrade accepted")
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
    # 外审整改④ carrier verification: drive the LIVE edited carrier scanner
    # against PRODUCTION data — zero hits on a real sanitized export, a real
    # analysis.md and BOTH script sources; synthetic shapes (runtime-assembled
    # so neither source carries a matching literal) are caught, including the
    # analysis.md injection shape (a deliverable OUTSIDE the three sanitized
    # pseudocode exports)
    carrier = _load_carrier()
    real_pc = open(f"{ROOT}/analysis/function_reports/"
                   "FUNC-0xd448c0/pseudocode_ghidra.c", encoding="utf-8").read()
    assert carrier.cred_shape_hits(real_pc) == []
    assert carrier.cred_shape_hits(open(os.path.abspath(__file__),
                                        encoding="utf-8").read()) == []
    assert carrier.cred_shape_hits(open(os.path.join(ROOT, CARRIER_REL),
                                        encoding="utf-8").read()) == []
    _ak = "ak_" + "TESTSECRET" + "0123456789" + "abcdef"
    _he = "Qm8Xk2" + "Nv9Rt4Ww7" + "Yz3Bc6Ff1" + "Jj5Ll0Hd"
    _ds = "dataset-" + "9f8e7d6c5b4a3219"
    _tk = "A1b2C3" + "d4E5f6G7h8" + "J9k0L1m2Np4q6"
    assert carrier.cred_shape_hits("body " + _ak) == [_ak]
    assert carrier.cred_shape_hits("secret " + _he) == [_he]
    assert carrier.cred_shape_hits("id " + _ds) == [_ds]
    assert carrier.cred_shape_hits("token " + _tk) == [_tk]
    assert carrier.cred_shape_hits(
        "config gpu_usage_local_expire_second model 360gpt-S2-V9 path "
        "/apis/adm/v1 digest " + "a1" * 32 + " ident "
        "getPreReportActionResult marker <redacted:32B@0x1114145>") == []
    assert carrier.cred_shape_hits(real_pc + " body " + _ak) == [_ak]
    _real_am = open(f"{ROOT}/analysis/function_reports/FUNC-0xd1dd20/analysis.md",
                    encoding="utf-8").read() + " body " + _ak
    assert carrier.cred_shape_hits(_real_am) == [_ak]
    # the remediation-4 source-level assertions: the carrier run_verify really
    # contains the scan call and the R2 terminal pins
    csrc = open(os.path.join(ROOT, CARRIER_REL), encoding="utf-8").read()
    assert 'scan_writing_plane("VERIFY")' in csrc, \
        "SELF-TEST FAIL: carrier run_verify lacks the scan_writing_plane call"
    assert "R2_FINAL_ROWS = 3391" in csrc and 'R2_SNAP_VER = "56"' in csrc \
        and 'R2_REG_TAIL = "ART-P06-3313"' in csrc, \
        "SELF-TEST FAIL: carrier run_verify lacks the R2 terminal pins"
    # the carrier's new negative drill, end-to-end (isolated tree; it also
    # re-runs the real-tree scan section)
    _r = subprocess.run([sys.executable, "-I",
                         os.path.join(ROOT, CARRIER_REL), "--test-verify-scan"],
                        capture_output=True, text=True)
    assert _r.returncode == 0 and "VERIFY-SCAN PASS" in _r.stdout, \
        (f"SELF-TEST FAIL: carrier --test-verify-scan failed: "
         f"{_r.stdout[-300:]} {_r.stderr[-300:]}")
    # read-only issue-plane helpers: positive on synthetic post-R1 rows,
    # negatives refused
    _r56 = ["ISSUE-P06-056"] + ["x"] * 10 + ["sol " + ISSUE_056_MARKER,
            "", "a", PREV_ANCHOR, PREV_ANCHOR, ""]
    _r60 = [ISSUE_060] + ["x"] * 7 + ["OPEN", "S-20261130-012", "",
            "sol" + ISSUE_060_R1_TAIL, "", "arts", PREV_ANCHOR, PREV_ANCHOR, ""]
    assert len(_r56) == 17 and len(_r60) == 17
    _check_issue_056_row(_r56, "selftest-it-pos")
    _check_issue_060_row(_r60, "selftest-it-pos")
    for _tag, _mut in (
            ("060-closed", lambda r: r.__setitem__(8, "CLOSED")),
            ("060-created-ne-updated", lambda r: r.__setitem__(15, "x")),
            ("060-tail-drift", lambda r: r.__setitem__(11, "sol")),
            ("056-marker-missing", None)):
        try:
            if _mut is None:
                _check_issue_056_row(["ISSUE-P06-056"] + ["x"] * 10 +
                                     ["sol", "", "a", PREV_ANCHOR,
                                      PREV_ANCHOR, ""], "selftest-it-" + _tag)
            else:
                _rr = _r60[:]
                _mut(_rr)
                _check_issue_060_row(_rr, "selftest-it-" + _tag)
            sys.exit(f"SELF-TEST FAIL: issue-plane negative accepted ({_tag})")
        except SystemExit as e:
            if "PRECONDITION REFUSAL" not in str(e):
                raise
    # checkpoint apply: positive with exact field diff; negative on marker
    _ck = {"last_completed_task_id": PREV_TASK, "last_session_id": PREV_SESSION,
           "current_batch_id": CK_BATCH_PREV, "current_module_id": "MOD-014",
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
        and _ckn["current_module_id"] == "MOD-014" \
        and _ckn["open_issue_ids"] == list(OPEN_ISSUE_IDS)
    _ck2 = json.loads(json.dumps(_ckn))
    try:
        apply_checkpoint(_ck2, T0)
        sys.exit("SELF-TEST FAIL: checkpoint R2 marker re-apply accepted")
    except SystemExit as e:
        if "already carry the R2 marker" not in str(e):
            raise
    _mf = {"status": "P06_IN_PROGRESS", "notes": "seed"}
    _mfn = apply_manifest(_mf, T0)
    assert _mf["status"] == _mfn["status"] and "(S-20261130-014" in _mfn["notes"]
    try:
        apply_manifest(_mfn, T0)
        sys.exit("SELF-TEST FAIL: manifest R2 marker re-apply accepted")
    except SystemExit as e:
        if "already carry the R2 marker" not in str(e):
            raise
    # production-data coverage: the LIVE pre-R2 checkpoint/manifest plus the
    # appended paragraphs (the drill-native path — catches §12 shapes in the
    # pre-existing record text interacting with this round's appends)
    _ck_live = json.load(open(f"{ROOT}/{CK}", encoding="utf-8"))
    _mf_live = json.load(open(f"{ROOT}/{MF}", encoding="utf-8"))
    assert "（S-20261130-014" not in _ck_live.get("notes", "")
    assert "(S-20261130-014" not in _mf_live.get("notes", "")
    assert apply_checkpoint(_ck_live, T0)["notes"].endswith(CK_R2_NOTE)
    assert apply_manifest(_mf_live, T0)["notes"].endswith(MF_R2_NOTE)
    # VR follow: positive + negatives on synthetic 16-col rows
    def _vr(vid, ts, result="PASS", notes="n"):
        return [vid, "STATIC_CONSISTENCY", "REPO", "", "t", "env", "bid", "rev",
                "exp", "act", result, "diff", "EV", "ART", ts, notes]
    _good = [["h"] * 16, _vr(VR_P03, VR_P03_TS),
             _vr(VAL002, PREV_ANCHOR, notes="x" + VR_FOLLOW_R1)]
    got = _check_vr_pre(_good, PREV_ANCHOR, "selftest-vr-positive")
    assert got[14] == PREV_ANCHOR and VR_FOLLOW not in got[15]
    for _tag, _rows in (
            ("p03-wrong-ts", [["h"] * 16, _vr(VR_P03, "2026-11-30T04:35:35Z"),
                              _vr(VAL002, PREV_ANCHOR,
                                  notes="x" + VR_FOLLOW_R1)]),
            ("v2-decoupled", [["h"] * 16, _vr(VR_P03, VR_P03_TS),
                              _vr(VAL002, "2026-11-30T07:00:00Z",
                                  notes="x" + VR_FOLLOW_R1)]),
            ("v2-marked", [["h"] * 16, _vr(VR_P03, VR_P03_TS),
                           _vr(VAL002, PREV_ANCHOR,
                               notes="x" + VR_FOLLOW_R1 + VR_FOLLOW)]),
            ("r1-marker-missing", [["h"] * 16, _vr(VR_P03, VR_P03_TS),
                                   _vr(VAL002, PREV_ANCHOR)]),
            ("v2-missing", [["h"] * 16, _vr(VR_P03, VR_P03_TS)])):
        try:
            _check_vr_pre(_rows, PREV_ANCHOR, "selftest-vr-" + _tag)
            sys.exit(f"SELF-TEST FAIL: VR negative accepted ({_tag})")
        except SystemExit as e:
            if "PRECONDITION REFUSAL" not in str(e) and "ONE-SHOT GUARD" not in str(e):
                raise
    _marked = _apply_vr_follow(_vr(VAL002, PREV_ANCHOR, notes="x" + VR_FOLLOW_R1))
    assert _marked[14] == T0 and VR_FOLLOW in _marked[15] \
        and VR_FOLLOW_R1 in _marked[15]
    try:
        _apply_vr_follow(_marked)
        sys.exit("SELF-TEST FAIL: double VR follow append accepted")
    except SystemExit as e:
        if "already present" not in str(e):
            raise
    T_ANCHOR[0] = ""
    # session row: production construction passes the validator; mutants refused
    T_ANCHOR[0] = "2026-11-30T00:00:00Z"
    row = build_sh_row("2026-11-30T00:00:00Z")
    validate_sh_row(row, "selftest-sh-positive", "2026-11-30")
    assert row[12] == NEW_PLAN and row[8] == row[9] == "0"
    for _tag, _mut in (
            ("wrong-session", lambda r: r.__setitem__(0, "S-20261130-013")),
            ("short", lambda r: r.__delitem__(13)),
            ("plan-drift", lambda r: r.__setitem__(12, PREV_PLAN)),
            ("counts-nonzero", lambda r: r.__setitem__(8, "3"))):
        _r = row[:]
        _mut(_r)
        try:
            validate_sh_row(_r, "selftest-sh-" + _tag, "2026-11-30")
            sys.exit(f"SELF-TEST FAIL: session-row mutant accepted ({_tag})")
        except SystemExit as e:
            if "session row invalid" not in str(e) and "columns != 14" not in str(e):
                raise
    T_ANCHOR[0] = ""
    # arithmetic pins
    assert FINAL_ROWS == REG_ROWS + 1
    assert SNAP_VER_NEW != SNAP_VER_PREV and SELF_AID == "ART-P06-3313"
    assert CARRIER_AID == "ART-P06-3311" and REG_TAIL_PREV == "ART-P06-3312"
    assert DRIFT_WANT == {TARGET_CARRIER["aid"]}
    assert len(OPEN_ISSUE_IDS) == 9 and len(set(OPEN_ISSUE_IDS)) == 9
    assert iso_ok(PREV_ANCHOR)
    print("SELF-TEST PASS: assert_cols rejects 15/16/13-col rows and accepts "
          "well-formed 16/17/14-col rows; upgrade_row production function: the "
          "carrier v2->v3 positive (identity columns verbatim, only size/sha/"
          "version/created_at/created_by/description rewritten) and four "
          "mutants + the no-op upgrade refused; CRED_RE boundary: the 'Bearer "
          "sk-…' shape mention passes and a real key body is refused (AGENTS "
          "§12); 外审整改④ carrier: the LIVE edited carrier cred_shape_hits "
          "finds ZERO hits on the real FUNC-0xd448c0 pseudocode export, a real "
          "analysis.md and BOTH script sources, catches the ak_TESTSECRET… "
          "prefixed body, a 32-char high-entropy literal, a dataset- prefixed "
          "id and a >=24 mixed-case digit-bearing token, passes the allowlisted "
          "config-key/model-name/endpoint-path/digest/identifier/"
          "redaction-marker mentions, catches a synthetic body injected into "
          "the real export bytes AND into a real analysis.md outside the three "
          "sanitized pseudocode exports; the carrier source contains the "
          "scan_writing_plane(\"VERIFY\") statement and the R2 terminal pins; "
          "the carrier --test-verify-scan drill passes end-to-end (subprocess); "
          "issue-plane read-only helpers: positives pass and four negatives "
          "refused; checkpoint/manifest applies move exactly the declared "
          "field sets and refuse the R2 marker re-apply; VR pre-contract: "
          "positive passes, five negatives refused and the single-row follow "
          "appends exactly once keeping the R1 marker; session row: production "
          "construction validates, four mutants refused; arithmetic 3391=="
          "3390+1, snapshot 55->56, tail 3312->self 3313, carrier 3311, drift "
          "set == {ART-P06-3311}, nine-issue open list")
    return


# ------------------------------ verify ---------------------------------------

def run_verify():
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != SELF_AID:
        sys.exit(f"VERIFY FAIL: registry not at the post-R2 state "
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
    spec = TARGET_CARRIER
    r = byid.get(spec["aid"])
    disk = open(os.path.join(ROOT, spec["path"]), "rb").read()
    if r is None or [r[8], r[9]] != [str(len(disk)),
                                     hashlib.sha256(disk).hexdigest()] \
            or r[10] != spec["new_ver"] or r[12] != SESSION or r[11] != anchor \
            or r[14] != "VERIFIED" or r[15] != spec["related"]:
        sys.exit(f"VERIFY FAIL: {spec['aid']} not at the expected upgraded "
                 "state (disk re-pin, session stamps, VERIFIED, related)")
    if not (r[13].endswith(spec["new_note"]) and spec["old_note"] in r[13]):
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
            or not ck.get("notes", "").endswith(CK_R2_NOTE) \
            or ck.get("open_issue_ids") != OPEN_ISSUE_IDS \
            or ck.get("pending_task_ids") != [] \
            or ck.get("blocked_task_ids") != []:
        sys.exit("VERIFY FAIL: checkpoint not at the R2 post-state")
    mf = json.load(open(f"{ROOT}/{MF}", encoding="utf-8"))
    if mf.get("status") != "P06_IN_PROGRESS" \
            or not mf.get("notes", "").endswith(MF_R2_NOTE):
        sys.exit("VERIFY FAIL: manifest not at the R2 post-state")
    scan_cred([shr[0]], "VERIFY")
    # the carrier's FULL --verify surface at the R2 terminal state (L1+L2,
    # the NEW §12 writing-plane scan, the stale-caliber plane, the 3391/v56/
    # 3313 pins, the bare validator) — remediation ④ is only closed when the
    # verification output the review flagged is genuinely green
    cv = subprocess.run([sys.executable, "-I", os.path.join(ROOT, CARRIER_REL),
                         "--verify", "--root", ROOT],
                        capture_output=True, text=True)
    if cv.returncode != 0:
        sys.exit(f"VERIFY FAIL: carrier --verify rc={cv.returncode}: "
                 f"{cv.stdout[-300:]} {cv.stderr[-300:]}")
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: bare validator rc={g.returncode}: {g.stdout[-300:]}")
    print(f"VERIFY PASS: registry {FINAL_ROWS} rows tail {SELF_AID}; "
          f"{CARRIER_AID} at v3 with disk-recomputed size/sha, the appended "
          f"v3 note, session stamps, VERIFIED and related untouched; "
          f"{SELF_AID} self-registered (REMEDIATION_SCRIPT, reg==disk) and "
          f"the R1 script row {R1_SELF_AID} reg==disk (untouched); 036 v56 "
          f"pinning the on-disk v56 snapshot ({FINAL_ROWS} rows PASS 0 "
          f"drift); four-way anchor coupling at {anchor}; VAL-P06-002 "
          f"following v56 with the follow marker (v53/v54/v55 history kept), "
          f"VAL-P03-002 untouched; issue plane at the post-R1 state read-only "
          f"(102 rows, 056 marker, 060 R1 tail, created_at==updated_at); "
          f"{SESSION} session row valid; checkpoint/manifest at the R2 "
          f"post-state; carrier --verify FULL PASS at the R2 terminal state "
          f"(incl. the executed §12 writing-plane scan and the 3391/v56/3313 "
          f"pins); bare validator 0 drift")


# --------------------------- read-only prestate report -----------------------

def run_check_deliverables():
    """--check-deliverables: read-only report of the R2 pre-state (the carrier
    row + the remediated carrier bytes + the whole registration plane + the
    read-only issue plane + idempotency markers). Exit 0 iff production may
    proceed."""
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
    spec = TARGET_CARRIER
    r = byid.get(spec["aid"])
    rep(f"{spec['aid']} at the pinned v2 pre-upgrade state",
        r is not None and r[10] == spec["old_ver"] and r[8] == spec["old_size"]
        and r[9] == spec["old_sha"] and r[13].endswith(spec["old_note"])
        and r[14] == "VERIFIED" and r[15] == spec["related"]
        and r[11] == PREV_ANCHOR and r[12] == PREV_SESSION,
        r and f"v{r[10]} {r[8]}B")
    p = os.path.join(ROOT, spec["path"])
    disk_ok = os.path.exists(p) and os.path.getsize(p) == spec["new_size"] \
        and sha256(p) == spec["new_sha"]
    rep(f"{spec['path']} disk bytes == the remediation pin (the R2-edited "
        "carrier: run_verify scan + R2 pins + --test-verify-scan)", disk_ok)
    try:
        _assert_scripts_match_registry(byid)
        rep(f"R1 script row {R1_SELF_AID} reg==disk (untouched)", True)
    except SystemExit as e:
        rep("R1 script integrity", False, str(e))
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
        rep("on-disk snapshot file == the 036 v55 pin",
            str(os.path.getsize(snap_path)) == r36[8] and sha256(snap_path) == r36[9])
    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results(pre)")
    try:
        _check_vr_pre(vr, snap.get("executed_at"), "check-deliverables")
        rep(f"VR coupling: {VR_P03} single row @{VR_P03_TS} PASS + {VAL002} "
            "executed_at == snapshot, R1 marker present, no R2 follow marker", True)
    except SystemExit as e:
        rep("VR coupling", False, str(e))
    it = read_csv(f"{ROOT}/{IT}")
    try:
        check_issue_plane(it, "check-deliverables")
        rep("issue plane at the post-R1 state (102 rows, 056 B18 marker, 060 "
            "R1 tail, created_at==updated_at) — READ-ONLY this round", True)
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
    rep("checkpoint open list == the nine issues, pending/blocked empty",
        ck.get("open_issue_ids") == OPEN_ISSUE_IDS
        and ck.get("pending_task_ids") == [] and ck.get("blocked_task_ids") == [])
    rep("checkpoint next_session_plan at the pre-R2 pin",
        ck.get("next_session_plan") == PREV_PLAN)
    mf = json.load(open(f"{ROOT}/{MF}", encoding="utf-8"))
    rep("manifest status P06_IN_PROGRESS without the R2 marker",
        mf.get("status") == "P06_IN_PROGRESS"
        and "(S-20261130-014" not in mf.get("notes", ""))
    live = byid
    for rel, aid in OVERLAY_PINNED:
        row = live.get(aid)
        blob = open(os.path.join(ROOT, rel), "rb").read()
        rep(f"overlay pin {rel}",
            row is not None and hashlib.sha256(blob).hexdigest() == row[9]
            and str(len(blob)) == row[8])
    rc, drift = _bare_validator_drift("check-deliverables")
    rep(f"bare validator drift set == exactly the carrier row "
        f"{{{CARRIER_AID}}}",
        rc != 0 and drift == DRIFT_WANT,
        f"rc={rc}, drift={sorted(drift)}")
    print("CHECK-DELIVERABLES: " + ("CLEAN — production run may proceed" if ok
                                    else "NOT CLEAN — fix the FAIL lines above first"))
    sys.exit(0 if ok else 1)


# ------------------------------ drills ---------------------------------------

def _overlay_test_tree(td):
    """Drill tree = git archive BASE_COMMIT (the post-B19-R1 tree) +
    version-pinned shared scripts + the EDITED b19 carrier + THIS script.
    The base tree's registry legitimately still pins the carrier's OLD (R1)
    bytes — that single-row drift IS the R2 pre-state; only the shared
    035/046 scripts are pin-checked (R16 discipline applies to the shared
    infrastructure and to the self row, checked in main)."""
    subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                   stdout=open(os.path.join(td, "base.tar"), "wb"))
    subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
    live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
    overlay = list(OVERLAY_PINNED)
    overlay.append((CARRIER_REL, None))
    overlay.append((SCRIPT_REL, None))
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
    td = tempfile.mkdtemp(prefix="p06b19r2refusal-")
    try:
        # scenario a: pre-existing ART-P06-3313 self row -> ONE-SHOT GUARD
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
        # scenario b: ART-P06-3311 already v3 (partially executed run)
        fresh()
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        for r_ in rows[1:]:
            if r_[0] == CARRIER_AID:
                r_[10] = "3"
        _write_csv(regp, rows)
        expect_refusal("ONE-SHOT GUARD")
        # scenario c: session_history S-20261130-014 pre-seeded
        fresh()
        shp = os.path.join(td, SH)
        rows = read_csv(shp)
        rows.append([SESSION] + ["seed"] * 13)
        _write_csv(shp, rows)
        expect_refusal("ONE-SHOT GUARD")
        # scenario d: VAL-P06-002 R2 follow marker pre-present
        fresh()
        vrp = os.path.join(td, VR)
        rows = read_csv(vrp)
        for r_ in rows[1:]:
            if r_ and r_[0] == VAL002:
                r_[15] = r_[15] + VR_FOLLOW
        _write_csv(vrp, rows)
        expect_refusal("ONE-SHOT GUARD")
        # scenario e: checkpoint already at the R2 task
        fresh()
        ckp = os.path.join(td, CK)
        ckd = json.load(open(ckp, encoding="utf-8"))
        ckd["last_completed_task_id"] = TASK
        open(ckp, "w", encoding="utf-8").write(
            json.dumps(ckd, ensure_ascii=False, indent=2) + "\n")
        expect_refusal("ONE-SHOT GUARD")
        # scenario f: manifest notes already carry the R2 marker
        fresh()
        mfp = os.path.join(td, MF)
        mfd = json.load(open(mfp, encoding="utf-8"))
        mfd["notes"] = mfd.get("notes", "") + "(S-20261130-014"
        open(mfp, "w", encoding="utf-8").write(
            json.dumps(mfd, ensure_ascii=False, indent=2) + "\n")
        expect_refusal("ONE-SHOT GUARD")
        # scenario g: carrier disk bytes drifted from the R2 pin -> PRECONDITION
        fresh()
        open(os.path.join(td, CARRIER_REL), "ab").write(b"tampered\n")
        expect_refusal("PRECONDITION REFUSAL")
        # scenario h: checkpoint next_session_plan drifted -> PRECONDITION
        fresh()
        ckp = os.path.join(td, CK)
        ckd = json.load(open(ckp, encoding="utf-8"))
        ckd["next_session_plan"] = "another plan"
        open(ckp, "w", encoding="utf-8").write(
            json.dumps(ckd, ensure_ascii=False, indent=2) + "\n")
        expect_refusal("PRECONDITION REFUSAL")
        print("REFUSAL-TEST PASS: pre-seeded ART-P06-3313 row / ART-P06-3311 "
              "pre-upgraded to v3 / session_history S-20261130-014 pre-seeded / "
              "VAL-P06-002 R2 follow marker pre-present / checkpoint already at "
              "P06-B19-R2 / manifest notes R2 marker pre-present -> ONE-SHOT "
              "GUARD; carrier disk bytes drifted from the pin / checkpoint plan "
              "drifted -> PRECONDITION REFUSAL; all eight runs left every "
              "TOUCHED file byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def _norm_tree_bytes(blob, tree):
    return blob.replace(tree.encode(), b"<TREE>")


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p06b19r2rollback-a-")
    prod_ran = None
    td_b = None
    try:
        live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
        row = live.get(SELF_AID)
        prod_ran = (row is not None
                    and hashlib.sha256(open(os.path.abspath(__file__), "rb").read())
                    .hexdigest() == row[9])
        if not prod_ran:
            # pre-production: production-tree equality is impossible (the R2
            # records are not in the production tree yet) — assert determinism
            # across two independent drill trees instead, and say so
            td_b = tempfile.mkdtemp(prefix="p06b19r2rollback-b-")
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        base_counts = {x: len(base[x].splitlines()) for x in (REG, VR, SH)}
        assert base_counts[REG] == REG_ROWS + 1, base_counts  # header + 3390 rows
        # round 1: injected final-gate failure -> byte-level rollback
        r1 = _run_in_tree(td, T, "--inject-final-gate")
        assert r1.returncode != 0, "ROLLBACK-TEST FAIL: injected run exited 0"
        _assert_untouched(td, base)
        for x, n in base_counts.items():
            assert len(open(os.path.join(td, x), "rb").read().splitlines()) == n, \
                f"ROLLBACK-TEST FAIL: row count changed: {x}"
        # round 2: clean retry -> success; then the tree's own post-state
        # --verify must PASS — and THIS script's --verify gates the carrier's
        # full --verify surface at the R2 terminal state (the B15-R1 lesson;
        # this in-tree verify is what catches a missed Phase-1 transform that
        # determinism comparison alone cannot see)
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
                  "--verify at the R2 terminal state); changeset byte-equal to the "
                  "production tree (root/path normalization only); third run refused by "
                  "the one-shot guard")
        else:
            print("ROLLBACK-TEST PASS (PRE-PRODUCTION MODE): injected final-gate failure "
                  "rolled back every TOUCHED file byte-identically and preserved row counts; "
                  "clean runs succeeded in two independent drill trees with byte-identical "
                  "changesets and in-tree post-state --verify PASS in BOTH trees (gating "
                  "the carrier's full --verify; determinism proxy — production-tree "
                  "equality deferred until the R2 runs in production; path normalization "
                  "only); third run refused by the one-shot guard")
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
        sys.exit("usage: p06_b19_r2_register.py <ANCHOR_ISO8601Z>")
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
    _r3311 = reg_byid.get(CARRIER_AID)
    if _r3311 is not None and _r3311[10] != "2":
        _hits.append(f"artifact_registry: {CARRIER_AID} already v{_r3311[10]}")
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
    if "(S-20261130-014" in _mf0.get("notes", ""):
        _hits.append("manifest: notes already carry the R2 marker")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: continue exactly from the P06-B19-R1 post-registration state ----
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
                 "(not at the B19-R1 pre-review pin)")
    if "（S-20261130-014" in _ck0.get("notes", ""):
        sys.exit("ONE-SHOT GUARD: checkpoint notes already carry the R2 marker")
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
    # the recorded v55 snapshot is history now: the disk snapshot FILE must
    # still be the one 036 pins (size/sha), proving no one regenerated it
    if str(os.path.getsize(f"{ROOT}/{SNAP}")) != _r036[8] \
            or sha256(f"{ROOT}/{SNAP}") != _r036[9]:
        sys.exit("PRECONDITION REFUSAL: on-disk snapshot file does not match the "
                 "036 v55 pin (a stale or regenerated snapshot is in place)")
    # the carrier row must sit at the exact pinned v2 state
    spec = TARGET_CARRIER
    r = reg_byid.get(spec["aid"])
    if r is None or r[1] != spec["task_id"] or r[2] != spec["batch_id"] \
            or r[5] != spec["type"] or r[6] != spec["path"] or r[7] != spec["fmt"] \
            or r[10] != spec["old_ver"] or r[8] != spec["old_size"] \
            or r[9] != spec["old_sha"] or r[14] != "VERIFIED" \
            or r[15] != spec["related"] or r[11] != PREV_ANCHOR \
            or r[12] != PREV_SESSION:
        sys.exit(f"PRECONDITION REFUSAL: {spec['aid']} not at the pinned "
                 f"v2 pre-upgrade state (row={r})")
    if not r[13].endswith(spec["old_note"]):
        sys.exit(f"PRECONDITION REFUSAL: {spec['aid']} description does not "
                 "end at the v2 append pin")
    # the remediated carrier bytes must be on disk (the R2 pin)
    _disk_carrier_check("production")
    # the issue plane must be at the post-R1 state (read-only; ZERO writes)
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
    # the ONLY registry-plane drift allowed is the carrier row this script fixes
    gate_rc, drift = _bare_validator_drift("pre-flight")
    if drift != DRIFT_WANT:
        sys.exit(f"PRECONDITION REFUSAL: bare-validator drift set {sorted(drift)} "
                 f"!= exactly {sorted(DRIFT_WANT)} — the file plane has moved "
                 "beyond this script's registered scope; re-coordinate before "
                 "running")

    # ================= Phase 1: read-only build =================
    new_ar = [row[:] for row in ar0]
    i_ca = next(i for i, rr in enumerate(new_ar) if rr[0] == CARRIER_AID)
    cdisk = open(os.path.join(ROOT, CARRIER_REL), "rb").read()
    new_ar[i_ca] = upgrade_row(new_ar[i_ca], TARGET_CARRIER, T, len(cdisk),
                               hashlib.sha256(cdisk).hexdigest())
    assert sum(1 for rr in new_ar if rr[0] == SELF_AID) == 0
    new_ar.append(build_self_row(T))
    assert_cols(new_ar, 16, "artifact_registry(new)")
    assert len(new_ar) - 1 == FINAL_ROWS and new_ar[-1][0] == SELF_AID
    assert new_ar[-1][8] == str(os.path.getsize(os.path.abspath(__file__)))
    _r036n = next(rr for rr in new_ar if rr[0] == "ART-P06-036")
    assert _r036n[10] == SNAP_VER_PREV  # still v55 in the Phase-1 build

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
        # ---- Phase 2: registry with the v3 row + self row (036 still v55) ----
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final-1)")
        proc = subprocess.run([sys.executable, "-I",
                               f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, FINAL_ROWS, T)
        # ---- Phase 3: re-pin 036 -> v56, then VR + SH + CK + MF ----
        byid2 = {rr[0]: i for i, rr in enumerate(new_ar)}
        r36 = new_ar[byid2["ART-P06-036"]]
        assert r36[10] == SNAP_VER_PREV, r36[10]
        r36[8] = str(os.path.getsize(snap_path))
        r36[9] = sha256(snap_path)
        r36[10] = SNAP_VER_NEW
        r36[11] = T
        r36[12] = SESSION
        r36[13] = (f"VAL-P06-002 验证记录（v{SNAP_VER_NEW}：P06-B19-R2 最终文件集重生成，"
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
        # ---- sole success confirmation (3391 rows, 0 drift)              ----
        gate_rc = 1  # test-only injection (identical production code path)
        if not inject_gate:
            gate = subprocess.run([sys.executable, "-I",
                                   f"{ROOT}/automation/validators/p06_validate_registry.py"],
                                  capture_output=True, text=True)
            gate_rc = gate.returncode
            if gate_rc != 0:
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b19r2gate-"), "gate.json")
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
    print(f"OK P06-B19-R2 records written with anchor {T} (session {SESSION})")
    print(f"  {CARRIER_AID} upgraded v2->v3 in place (disk-recomputed pins, "
          f"appended v3 note, VERIFIED/related untouched); {SELF_AID} "
          f"self-registered (REMEDIATION_SCRIPT, reg==disk); registry "
          f"rows_total={FINAL_ROWS}")
    print(f"  036 snapshot v{SNAP_VER_PREV}->v{SNAP_VER_NEW} (gate-validated, "
          f"{FINAL_ROWS} rows 0 drift); VAL-P06-002 executed_at={T} (follows "
          f"v56, single-row policy, history kept); session_history {SESSION} "
          f"appended; checkpoint task={TASK} session={SESSION} plan=B19-R2 待"
          f"外部复审; manifest notes R2 paragraph appended; issue_tracker 102 "
          f"rows untouched; zero functions touched")


if __name__ == "__main__":
    main()
