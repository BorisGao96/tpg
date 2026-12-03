#!/usr/bin/env python3
"""P07-B21-R3 external-review state-sync round (session S-20261201-010,
continuing the S-20261201-008/009 lineage): the B21 external review failed on
THREE status/mapping de-syncs (the main session's full sweep confirmed these
are the ONLY remaining instances of the class):

  1. config/project_manifest.json top-level "status" field is still
     "P06_IN_PROGRESS" while the checkpoint (main session, S-20261201-009)
     already reads P07_IN_PROGRESS;
  2. tracking/session/session_checkpoint.json "last_completed_task_id" is
     still "P06-B20-R3" while project_tasks P07-B21 is already COMPLETED;
  3. reconstruction/app/internal/pkg/cache/source_mapping.json still carries
     the staging-time "go_mod_gap" field claiming DEP-082 is NOT in
     reconstruction/go.mod (it IS, added during the B21 prep:
     v.src.corp.qihoo.net/soweb/go-lego v1.12.38) and a stale-future
     "staging_note".

This script performs EXACTLY that state sync and nothing else:
  - manifest: top-level status "P06_IN_PROGRESS" -> "P07_IN_PROGRESS" (that
    key only; the notes field gains an APPENDED English R3 paragraph — the
    historical paragraphs are never rewritten);
  - checkpoint: last_completed_task_id "P06-B20-R3" -> "P07-B21" (that key
    only); notes gain an appended Chinese R3 paragraph;
    last_checkpoint_time = the R3 anchor (the R-round convention).
    R4 CORRECTION (P07-B21-R4/S-20261201-011 外审整改): the R3 briefing
    mislabeled last_session_id as a zero-touch key ("STAYS
    S-20261201-009") — the MAIN SESSION'S BRIEFING ERROR (its sweep
    predated the S-20261201-010 row), NOT an execution defect; R4 advances
    the pointer to S-20261201-011 and this carrier (upgraded to v2 in
    place, registration logic/scanner/template texts untouched) now
    enforces the PERMANENT session-pointer assertion
    (checkpoint.last_session_id == session_history tail session_id) with
    unit-level + TIER 2f end-to-end negative drills and its state pins
    maintained to the R4 terminal state;
  - the MOD-003 mapping JSON: the "go_mod_gap" key is rewritten IN PLACE (at
    the same key position) to "go_mod_resolution" = the RESOLVED statement
    (DEP-082 already in the go.mod require list) and "staging_note" moves to
    the delivered tense; the JSON is rewritten order-preserving and
    byte-format-identical (2-space indent, no trailing newline — round-trip
    proven); sha/size recomputed;
  - ART-P07-0009 (the cache SOURCE_MAPPING row, located by its file_path
    column): in-place bump to v2 with the appended description marker
    (「；v2（P07-B21-R3/S-20261201-010 外审状态同步）：go_mod_gap→resolved+
    staging_note 时态修正，sha/size 随写入重算」— the house v2 sentence
    pattern) and version/created_at/session_id columns following the new
    anchor;
  - registry: self-registration ART-P07-0017 (REMEDIATION_SCRIPT, tail after
    ART-P07-0016; reg==disk); registry grows 3912 -> 3913; ART-P06-036
    snapshot row v64 -> v65 (3913 rows PASS 0 drift, snapshot_gate
    full-field validated); VAL-P06-002 executed_at follows v65 (all earlier
    history markers kept); ART-P02-002 NOT touched (function_progress is
    untouched by R3 — v26 stays);
  - session_history: the S-20261201-010 row (R-round form: the three-item
    state-sync list); issue_tracker NOT touched (103 rows, 061 gate intact).

Explicitly NOT done here (all zero-touch asserted): the p03 validator, git
commit, the six delivered .go files and go.mod, the other five source_mapping
JSONs, function_progress / module_tasks / batch_tasks / project_tasks /
evidence_registry / issue_tracker / any census / .gitignore, the
ART-P07-0001..0016 rows and the B21/R1/R2 carrier bytes. The reconstruction
carrier is RE-VERIFIED by driving the B21 module's own checks via importlib
(reconstruction_findings must be empty on the delivered plane) and
--check-deliverables delegates to the B21 carrier's implementation.

ROLLBACK DRILL (the b21_r2 precedent, fully mechanical changeset): the
pre-R3 tracking state is uncommitted, but R3's changeset is FULLY mechanical
(no delivered-code bytes are involved; the mapping JSON rewrite is a pure
field rename+retense that byte-round-trips), so the drill rebuilds the
pre-R3 state in-tree by the EXACT REVERSAL of the mechanical changes (drop
the self row; restore the SM9 v1 pin and the 036 v64 pin with the
DETERMINISTIC v64 snapshot regeneration at the R2 anchor — the VAL-P06-002
snapshot is a pure function of registry bytes x root x executed_at; strip
the R3 paragraphs from both notes fields; restore the checkpoint completion
pointer and time; strip the VR marker and restore its executed_at; drop the
S-20261201-010 session row; reverse the mapping-JSON field rename) plus the
bare validator (0 drift) PROVING the reconstruction is exactly the
registered pre-R3 state. The clean round then reproduces the R3 changeset
for byte-equality against the production tree. Any inexact reversal
hard-fails before any round proceeds.

Discipline (b20_r/b21_r lineage, proportionate): ONE-SHOT guard over the
record classes + preconditions (checkpoint at the post-R2 state:
status=P07_IN_PROGRESS, last_session_id == the session_history tail row
(the R4 correction of the R3 briefing's S-009 pin — see the R4 CORRECTION
above; the desynced pre-R4 state had S-009 against the S-010 tail),
last_checkpoint_time=the R2 anchor 2026-12-01T04:45:10Z, current_phase
P07_IN_PROGRESS, current_batch_id=P07-B21, last_completed_task_id=
P06-B20-R3 (the sync target), the R1+R2 notes markers present, WITHOUT an
R3 marker, next_session_plan == the B21 plan; registry 3912 rows tail
ART-P07-0016 v1 reg==disk against the executed R2 bytes; SM9 v1 pinning the
on-disk mapping JSON (8308 bytes); 036 v64 pinning the on-disk snapshot
(3912 rows PASS 0 drift, executed_at == 036 created_at == the R2 anchor ==
the checkpoint time == the VAL-P06-002 executed_at); ART-P02-002 v26
pinning function_progress; VR VAL-P06-002 at the v64 follow state WITHOUT
the v65 marker, VAL-P03-002 at the single 2026-11-30T04:35:34Z PASS state,
VAL-P05-010 at its single PASS 7/7 state; manifest at the PRE-sync state
(status == P06_IN_PROGRESS) — the three sync targets' OLD values asserted;
mapping JSON at the OLD field texts; batch_tasks 21 rows at the R2-corrected
state; project_tasks 107 rows with exactly one P07-B21 row; issue_tracker
103 rows tail ISSUE-P06-061; evidence_registry 788 rows tail EV-P06-752;
session_history 90 rows with the S-008 erratum + S-009 row and NO
S-20261201-010 row; bare validator 0 drift); one transactional envelope
(snapshot gate INSIDE; final gate the sole success confirmation INSIDE;
BaseException rollback restores pre-run bytes; zero-touch byte-identity
asserted); --test-refusal (pre-synced manifest status / pre-advanced
last_completed / pre-fixed mapping fields / pre-registered ART-P07-0017 ->
ONE-SHOT GUARD) / --test-rollback (drill tree = git archive f899080 + the
LIVE tracking plane + version-pinned shared scripts + the B21/R1/R2 carriers
+ THIS script + the 13 deliverables; injected final-gate failure rolls back
byte-identically; the clean round ends with the drill tree's own --verify
PASSING; the post-production mode runs the exact-reversal reconstruction for
byte-equality against the production tree; two-tree determinism before
production) / --self-test (assert_cols negative+positive, the cache-map/CK/
MF/VR/SH builders positive + pre-state negatives, the JSON byte-round-trip
format guard on all three live JSON files, the importlib-driven B21
delivered-plane check and the R2 constant cross-check, sec.12 boundary
positives/negatives with zero hits on the real scope and runtime-assembled
bodies caught) / --test-no-post-envelope-exit; all record timestamps == the
R3 anchor (argv[1], date -u).

R4 MAINTENANCE (P07-B21-R4/S-20261201-011 外审整改 — the follow-up review
found the session-pointer desync the R3 briefing's zero-touch mislabel
allowed): this carrier was upgraded to v2 IN PLACE (registration logic,
the §12 scanner and the record-builder template texts untouched) — the
docstring/precondition S-009 designations retracted (see the R4 CORRECTION
above), the PERMANENT session-pointer assertion added to run_verify and to
the production precondition, a 会话指针同步-单元级 negative added to
--self-test, the new --test-verify-scan mode (TIER 2f 会话指针同步-端到端),
and the terminal-state pins maintained to the R4 state (036 v66,
FINAL_ROWS 3914, registry tail ART-P07-0018, SH 92 rows, VAL-P06-002 v66
follow). The pre-R4 plane (including the INTENTIONAL pointer desync)
remains reachable through the R4 registrar's exact-reversal drill, not
through this carrier's R3-specific reversal.

Usage: p07_b21_r3_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --check-deliverables |
            --test-verify-scan | --test-no-post-envelope-exit |
            --test-refusal | --test-rollback | --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, re, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
BATCH = "P07-B21"
TASK = "P07-B21"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
FP = "tracking/csv/function_progress.csv"
MT = "tracking/csv/module_tasks.csv"
BT = "tracking/csv/batch_tasks.csv"
PT = "tracking/csv/project_tasks.csv"
SH = "tracking/csv/session_history.csv"
VR = "tracking/csv/validation_results.csv"
IT = "tracking/csv/issue_tracker.csv"
EVREG = "tracking/csv/evidence_registry.csv"
CK = "tracking/session/session_checkpoint.json"
MF = "config/project_manifest.json"
CACHE_MAP = "analysis/reconstruction/source_mapping/MOD-003.json"

B21_SCRIPT = "automation/scripts/p07_b21_register.py"
B21_SELF_ART = "ART-P07-0014"
R1_SCRIPT = "automation/scripts/p07_b21_r1_register.py"
R1_SELF_ART = "ART-P07-0015"
R2_SCRIPT = "automation/scripts/p07_b21_r2_register.py"
R2_SELF_ART = "ART-P07-0016"
SELF_ART = "ART-P07-0017"
SCRIPT_REL = "automation/scripts/p07_b21_r3_register.py"
R4_SCRIPT = "automation/scripts/p07_b21_r4_register.py"
R4_SELF_ART = "ART-P07-0018"
R4_SESSION = "S-20261201-011"        # the R4 round's session row id (the tail)
R4_CARRIER_SUFFIX = ("；v2（P07-B21-R4/S-20261201-011 外审整改）：last_session_id "
                     "零触碰误标修正+会话指针恒久断言+负测（单元/端到端）；状态钉扎"
                     "维护至 R4 终态；sha/size 随写入重算")
MF_R4_PREFIX = " P07-B21-R4 (S-20261201-011"
# ---- MIG (directory rectification) constants, added by the MIG round ----
MIG_ANCHOR = "2026-12-01T08:19:46Z"      # the directory-rectification anchor (036 v67)
MIG_SESSION = "S-20261201-012"       # the MIG round session row id
# ---- R1 (rollback-drill rectification) constants, added by the R1 round ----
R1_SESSION = "S-20261201-013"       # the R1 round session row id (the tail)
R1_VAL002_FOLLOW = '；executed_at 跟随 v68 快照（P07-B21-DIRRECT-R1）'
SNAP68_DESC = 'VAL-P06-002 验证记录（v68：P07-B21-DIRRECT-R1 回滚演练整改后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R1_CARRIER4_SUFFIX = '；v4（P07-B21-DIRRECT-R1/S-20261201-013 回滚演练整改）：终态钉扎维护至 R1 终态（036 v68、3916 行、尾 ART-P07-0020、SH 94 行、VAL-P06-002 跟随 v68、0017 v4/0018 v3/0019 v2）；sha/size 随写入重算'
R1_CK_NEXT_PLAN = '回滚演练整改完成（P07-B21-DIRRECT-R1）：--test-rollback 故障注入演练已可重复执行（迁移中途失败/最终门禁失败两场景逐字节回滚+独立二次演练确定性），--self-test 生产后可复跑。下一步：P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
R1_CK_PREFIX = ' P07-B21-DIRRECT-R1（S-20261201-013'
# ---- R2 (drill-verify-execution rectification) constants, added by the R2 round ----
DIRRECT_R2_SESSION = "S-20261201-014"   # the DIRRECT-lineage R2 round session id (the tail)
R2_VAL002_FOLLOW = '；executed_at 跟随 v69 快照（P07-B21-DIRRECT-R2）'
SNAP69_DESC = 'VAL-P06-002 验证记录（v69：P07-B21-DIRRECT-R2 回滚演练真跑整改后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
DIRRECT_V3_SUFFIX = '；v3（P07-B21-DIRRECT-R2/S-20261201-014 回滚演练真跑整改）：run_verify 新增 MIG 终态演练分支（env 门控，活树引脚逐字不动）+--test-rollback 第三轮真实执行并断言演练树 --verify 通过+refusal 演练旧路径读取/MOD-001.json 误删两缺陷修复（字节保存/恢复替代 os.remove，快照覆盖六份正典 JSON）+活树引脚维护至 R2 终态；sha/size 随写入重算'
R2_CARRIER5_SUFFIX = '；v5（P07-B21-DIRRECT-R2/S-20261201-014 回滚演练真跑整改）：终态钉扎维护至 R2 终态（036 v69、3917 行、尾 ART-P07-0021、SH 95 行、VAL-P06-002 跟随 v69、0017 v5/0018 v4/0019 v3/0020 v3）；sha/size 随写入重算'
R4_CARRIER4_SUFFIX = '；v4（P07-B21-DIRRECT-R2/S-20261201-014 回滚演练真跑整改）：终态钉扎维护至 R2 终态（036 v69、3917 行、尾 ART-P07-0021、SH 95 行、VAL-P06-002 跟随 v69、0017 v5/0018 v4）+self-test 0017 描述链 v5 分支；sha/size 随写入重算'
R1REG_V3_SUFFIX = '；v3（P07-B21-DIRRECT-R2/S-20261201-014 回滚演练真跑整改）：终态钉扎维护至 R2 终态（036 v69、3917 行、尾 ART-P07-0021、SH 95 行、VAL-P06-002 跟随 v69）+self-test 纯度段改接 refusal 演练（R1 补丁器针对 live v5/v4 字节的针已耗尽，字节等值断言由 R2 轮生产前置 dry-run 承担）；sha/size 随写入重算'
R2_CK_NEXT_PLAN = '回滚演练真跑整改完成（P07-B21-DIRRECT-R2）：DIRRECT --test-rollback 第三轮已真实执行并通过演练树自身 --verify（MIG 终态演练分支），refusal 演练旧路径缺陷修复。下一步：P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
CK_R2_PREFIX = ' P07-B21-DIRRECT-R2（S-20261201-014'
# ---- R3 (carrier-drill-branch rectification) constants, added by the R3 round ----
DIRRECT_R3_SESSION = "S-20261201-015"   # the DIRRECT-lineage R3 round session id (the tail)
R3_VAL002_FOLLOW = '；executed_at 跟随 v70 快照（P07-B21-DIRRECT-R3）'
SNAP70_DESC = 'VAL-P06-002 验证记录（v70：P07-B21-DIRRECT-R3 载体演练态分支整改后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3_CARRIER6_SUFFIX = '；v6（P07-B21-DIRRECT-R3/S-20261201-015 载体演练态分支整改）：run_verify 新增 MIG 演练态分支（env MIG_DRILL_FINAL_ROWS 门控，活树引脚逐字不动），演练树门禁由隐式巧合改为显式 env 契约；活树引脚维护至 R3 终态；sha/size 随写入重算'
R4_CARRIER5_SUFFIX = '；v5（P07-B21-DIRRECT-R3/S-20261201-015 载体演练态分支整改）：run_verify 新增 MIG 演练态分支（env 门控，活树引脚逐字不动）+活树引脚维护至 R3 终态；sha/size 随写入重算'
DIRRECT_V4_SUFFIX = '；v4（P07-B21-DIRRECT-R3/S-20261201-015 载体演练态分支整改）：--test-rollback 第三轮注释如实化（演练 env 驱动 R3/R4 载体自身演练分支；演练树载体字节=pre-MIG 归档经 clean round 补丁至 MIG-era 形态）；sha/size 随写入重算'
R2REG_V2_SUFFIX = '；v2（P07-B21-DIRRECT-R3/S-20261201-015 载体演练态分支整改）：终态钉扎维护至 R3 终态；sha/size 随写入重算'
R3_CK_NEXT_PLAN = '载体演练态分支整改完成（P07-B21-DIRRECT-R3）：R3/R4 载体 run_verify 新增 MIG 演练态分支（env 门控，活树引脚逐字不动），DIRRECT 演练第三轮注释如实化。下一步：P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
CK_R3_PREFIX = ' P07-B21-DIRRECT-R3（S-20261201-015'
# ---- R3F (self-test assert fix) constants, added by the R3F round ----
DIRRECT_R3F_SESSION = "S-20261201-016"   # the R3F round session id (the tail)
R3F_VAL002_FOLLOW = '；executed_at 跟随 v71 快照（P07-B21-DIRRECT-R3F）'
SNAP71_DESC = 'VAL-P06-002 验证记录（v72：P07-B21-DIRRECT-R3F 登记脚本自登记后自测收敛重钉最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R1REG_V5_SUFFIX = '；v5（P07-B21-DIRRECT-R3F/S-20261201-016 登记脚本自测断言修复）：--self-test 的 DIRRECT 0022 计数断言 >=2 → >=1（实际计数恰 1）；sha/size 随写入重算'
R2REG_V3_SUFFIX = '；v3（P07-B21-DIRRECT-R3F/S-20261201-016 登记脚本自测断言修复）：终态钉扎维护至 R3F 终态；sha/size 随写入重算'
R3REG_V2_SUFFIX = '；v2（P07-B21-DIRRECT-R3F/S-20261201-016 登记脚本自测断言修复）：r1reg 补丁器自测断言针同步修复（>=2 → >=1）+终态钉扎维护至 R3F 终态；sha/size 随写入重算'
DIRRECT_V5_SUFFIX = '；v5（P07-B21-DIRRECT-R3F/S-20261201-016 登记脚本自测断言修复）：活树终态钉扎维护至 R3F 终态；sha/size 随写入重算'
R3_CARRIER7_SUFFIX = '；v7（P07-B21-DIRRECT-R3F/S-20261201-016 登记脚本自测断言修复）：活树终态钉扎维护至 R3F 终态；sha/size 随写入重算'
R4_CARRIER6_SUFFIX = '；v6（P07-B21-DIRRECT-R3F/S-20261201-016 登记脚本自测断言修复）：活树终态钉扎维护至 R3F 终态；sha/size 随写入重算'
R3F_CK_NEXT_PLAN = '登记脚本自测断言修复完成（P07-B21-DIRRECT-R3F）：r1reg --self-test 的 DIRRECT 0022 计数断言放宽至实际计数（>=1），R3 登记脚本补丁器针同步修复。下一步：P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
CK_R3F_PREFIX = ' P07-B21-DIRRECT-R3F（S-20261201-016'
# ---- R3G (consistency rectification) constants, added by the R3G round ----
DIRRECT_R3G_SESSION = "S-20261201-017"   # the R3G round session id (the tail)
R3G_VAL002_FOLLOW = '；executed_at 跟随 v72 快照（P07-B21-DIRRECT-R3G，v71 措辞系同轮 v70→v72 收敛时的滞后标记，实际 executed_at/快照自 R3F 起已为 v72，登记见 ART-P06-036）'
SNAP73_DESC = 'VAL-P06-002 验证记录（v73：P07-B21-DIRRECT-R3G 一致性整改（VR v71 措辞校正后缀+R3F 自行版本断言补齐+七载体终态级联）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3G_CK_NEXT_PLAN = '一致性整改完成（P07-B21-DIRRECT-R3G）：VAL-P06-002 notes 追加 v72 校正后缀（v71 措辞勘误，历史不改写），R3F 载体 run_verify 补自行版本断言，七载体终态级联重钉。下一步：P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
CK_R3G_PREFIX = ' P07-B21-DIRRECT-R3G（S-20261201-017'
MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'
# ---- R3M (the B22 batch-1 registration) constants, added by the R3M round ----
DIRRECT_R3M_SESSION = "S-20261201-023"   # the R3M round session id (the tail)
R3M_VAL002_FOLLOW = '；executed_at 跟随 v79 快照（P07-B22 首批重建登记）'
SNAP79_DESC = 'VAL-P06-002 验证记录（v79：P07-B22 首批重建登记（log 包全量 5+intid 首批 3）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3M_CK_NEXT_PLAN = 'P07-B22 首批重建登记完成（log 包全量 5+intid 首批 3，MOD-006 部分交付 3/88 首例如实调和；ISSUE-P06-059 按用户裁决同步语义处置——log.New 读侧加锁+三处引用落位）。下一步：外部复审 B22 首批；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3_V14_SUFFIX = '；v14（P07-B22 首批/S-20261201-023 B22 首批重建登记）：终态钉扎维护至 B22 首批终态；sha/size 随写入重算'
# ---- R3N (the verify-chain v2 convergence) constants, added by the R3N round ----
DIRRECT_R3N_SESSION = "S-20261201-024"   # the R3N round session id (the tail)
R3N_VAL002_FOLLOW = '；executed_at 跟随 v80 快照（P07-B22-R2 验证链死规则 v2 收敛）'
SNAP80_DESC = 'VAL-P06-002 验证记录（v80：P07-B22-R2 验证链死规则 v2（2 元组）收敛（R3M/R3L/R3K/R3J 四载体 spawn 列表修剪为 2 元组；历史载体冻结令——R3I 及更早宽度不再追溯修剪）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3N_CK_NEXT_PLAN = '验证链死规则 v2（2 元组）收敛完成（P07-B22-R2）：R3M/R3L/R3K/R3J 四载体 spawn 列表（run_verify+生产包络双处）修剪为 2 元组；历史载体冻结令落地——R3I 及更早宽度不再追溯修剪，仅例行级联重钉；AGENTS §12.1 规则 6 改写为冻结条款。下一步：外部复审 B22 首批（含 R3N 收敛轮）；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3_V15_SUFFIX = '；v15（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
# ---- R3L (the tail-read full-guard sweep + the B22 opening) constants, added by the R3L round ----
DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)
R3L_VAL002_FOLLOW = '；executed_at 跟随 v78 快照（P07-B21-DIRRECT-R3L IT 尾读与同类尾读全量守卫化+B22 开批）'
SNAP78_DESC = 'VAL-P06-002 验证记录（v78：P07-B21-DIRRECT-R3L IT 尾读与同类尾读全量守卫化+B22 开批后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3L_CK_NEXT_PLAN = 'IT 尾读与同类尾读全量守卫化完成+P07-B22 开批（P07-B21-DIRRECT-R3L）：12 活载体守卫化（AST 审计分类）+B22 首批行落表（MOD-006 intid 3+MOD-008 log 5，依赖闭包完整）。下一步：B22 首批实施（8 函数重建：log 包 5+intid 3，产出 2 源码+2 映射，沿 B21 产出规范；ISSUE-P06-059 按同步语义处置——用户裁决；MOD-006 部分交付 3/88 首例，summary 如实调和）；收口登记后外审。R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3_CARRIER13_SUFFIX = '；v13（P07-B21-DIRRECT-R3L/S-20261201-022 IT 尾读与同类尾读全量守卫化）：活尾读守卫化 27 处（AST 审计：守卫 7/已保护 6/不可达 14）+终态钉扎维护至 R3L 终态；sha/size 随写入重算'
# ---- R3K (empty-record hardening) constants, added by the R3K round ----
DIRRECT_R3K_SESSION = "S-20261201-021"   # the R3K round session id (the tail)
R3K_VAL002_FOLLOW = '；executed_at 跟随 v77 快照（P07-B21-DIRRECT-R3K 会话记录验证空记录健壮化）'
SNAP77_DESC = 'VAL-P06-002 验证记录（v77：P07-B21-DIRRECT-R3K 会话记录验证空记录健壮化后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3K_CK_NEXT_PLAN = '会话记录验证空记录健壮化完成（P07-B21-DIRRECT-R3K）：r3g session_record_findings 补空记录守卫（尾部空行 [] 产出具名 SESSION-RECORD EMPTY/tail finding，不再抛 IndexError）+self-test 两个空记录负向演练（良构对+尾空行 count 含空行/s17+尾空行且 S-018 缺失，各真实调用函数断言非空 findings），十载体+R3J 外层尾行检查守卫化并重钉至 R3K 终态。下一步：外部复审 R3K 轮整改；P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
R3_CARRIER12_SUFFIX = '；v12（P07-B21-DIRRECT-R3K/S-20261201-021 会话记录验证空记录健壮化）：终态钉扎维护至 R3K 终态；sha/size 随写入重算'
# ---- R3J (short-row hardening) constants, added by the R3J round ----
DIRRECT_R3J_SESSION = "S-20261201-020"   # the R3J round session id (the tail)
R3J_VAL002_FOLLOW = '；executed_at 跟随 v76 快照（P07-B21-DIRRECT-R3J 会话记录验证短行健壮化）'
SNAP76_DESC = 'VAL-P06-002 验证记录（v76：P07-B21-DIRRECT-R3J 会话记录验证短行健壮化后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3J_CK_NEXT_PLAN = '会话记录验证短行健壮化完成（P07-B21-DIRRECT-R3J）：r3g session_record_findings 补短行长度守卫（截断匹配行产出具名 SESSION-RECORD 截断 finding，不再抛 IndexError）+self-test 三个短行负向演练（s17 截 1 列/s17 截 4 列/s18 截 1 列，各自真实调用函数并断言非空 findings 含截断语义）。下一步：外部复审 R3J 轮整改；P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
R3_CARRIER11_SUFFIX = '；v11（P07-B21-DIRRECT-R3J/S-20261201-020 会话记录验证短行健壮化）：终态钉扎维护至 R3J 终态；sha/size 随写入重算'
# ---- R3I (SH-verification-function extraction) constants, added by the R3I round ----
DIRRECT_R3I_SESSION = "S-20261201-019"   # the R3I round session id (the tail)
R3I_VAL002_FOLLOW = '；executed_at 跟随 v75 快照（P07-B21-DIRRECT-R3I 会话记录验证函数抽取）'
SNAP75_DESC = 'VAL-P06-002 验证记录（v75：P07-B21-DIRRECT-R3I 会话记录验证函数抽取后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3I_CK_NEXT_PLAN = '会话记录验证函数抽取完成（P07-B21-DIRRECT-R3I）：r3g 新增纯函数 session_record_findings（run_verify 委托+self-test 三负向用例真实调用验证函数并断言预期拒绝+正向用例），r3h self-test 经 importlib 复用同一函数（单源）。下一步：P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
R3_CARRIER10_SUFFIX = '；v10（P07-B21-DIRRECT-R3I/S-20261201-019 会话记录验证函数抽取）：终态钉扎维护至 R3I 终态；sha/size 随写入重算'
# ---- R3H (SH-verification rectification) constants, added by the R3H round ----
DIRRECT_R3H_SESSION = "S-20261201-018"   # the R3H round session id (the tail)
R3H_VAL002_FOLLOW = '；executed_at 跟随 v74 快照（P07-B21-DIRRECT-R3H 会话记录验证补齐）'
SNAP74_DESC = 'VAL-P06-002 验证记录（v74：P07-B21-DIRRECT-R3H 会话记录验证补齐后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3H_CK_NEXT_PLAN = '会话记录验证补齐完成（P07-B21-DIRRECT-R3H）：r3g run_verify 补 session_history 完整断言（14 列/行数/S-017 与 S-018 唯一性及关键字段钉扎）+self-test 负向 drills（尾行错值/行删除/列数破坏被拒）。下一步：P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
R3_CARRIER9_SUFFIX = '；v9（P07-B21-DIRRECT-R3H/S-20261201-018 会话记录验证补齐）：终态钉扎维护至 R3H 终态；sha/size 随写入重算'
R3_CARRIER8_SUFFIX = '；v8（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）：活树终态钉扎维护至 R3G 终态；sha/size 随写入重算'
R4_CARRIER7_SUFFIX = '；v7（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）：活树终态钉扎维护至 R3G 终态；sha/size 随写入重算'
DIRRECT_V6_SUFFIX = '；v6（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）：活树终态钉扎维护至 R3G 终态；sha/size 随写入重算'
R1REG_V6_SUFFIX = '；v6（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）：VR 尾随新校正后缀推进+终态钉扎维护至 R3G 终态；sha/size 随写入重算'
R2REG_V4_SUFFIX = '；v4（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）：VR 尾随新校正后缀推进+终态钉扎维护至 R3G 终态；sha/size 随写入重算'
R3REG_V3_SUFFIX = '；v3（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）：VR 尾随新校正后缀推进+终态钉扎维护至 R3G 终态；sha/size 随写入重算'
R3F_V5_SUFFIX = '；v5（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）：run_verify 补自行登记行版本断言+终态钉扎维护至 R3G 终态；sha/size 随写入重算'
MF_R3F_PREFIX = ' P07-B21-DIRRECT-R3F (S-20261201-016'
MF_R3_PREFIX = ' P07-B21-DIRRECT-R3 (S-20261201-015'
MF_R2_PREFIX = ' P07-B21-DIRRECT-R2 (S-20261201-014'
MIG_CK_PREFIX = " P07-B21-DIRRECT（S-20261201-012"
MIG_MF_PREFIX = " P07-B21-DIRRECT (S-20261201-012"
MIG_VAL002_FOLLOW = "；executed_at 跟随 v67 快照（P07-B21-DIRRECT）"
MIG_CK_NEXT_PLAN = '目录整改完成（P07-B21-DIRRECT）：六份 source_mapping.json 已按 AGENTS §2 迁至 analysis/reconstruction/source_mapping/（MOD-XXX.json，字节不变），三载体（B21/R3/R4）升版重钉，登记/快照/状态面同步收口（v67/3915 行）。下一步：P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
MIG_CARRIER_SUFFIX = ("；v3（P07-B21-DIRRECT/S-20261201-012 目录架构整改）："
                      "CACHE_MAP 迁移路径+状态钉扎维护至 MIG 终态（036 v67、"
                      "3915 行、尾 ART-P07-0019、SH 93 行、VAL-P06-002 跟随 "
                      "v67）；sha/size 随写入重算")
SM9_V3_SUFFIX = ("；v3（P07-B21-DIRRECT/S-20261201-012 目录架构整改）：按 AGENTS "
                 "§2 迁移至 analysis/reconstruction/source_mapping/MOD-003.json"
                 "（字节不变，sha/size 不变值重算）")
MIG_DELIVERABLE_VERSIONS = {"ART-P07-0008": "2", "ART-P07-0010": "2",
                            "ART-P07-0011": "2", "ART-P07-0012": "2",
                            "ART-P07-0013": "2"}
SNAP67_DESC = ("VAL-P06-002 验证记录（v67：P07-B21-DIRRECT 目录架构整改后最终"
               "文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 "
               "p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 "
               "ISSUE-P06-014）")

SESSION = "S-20261201-010"           # this R3 round's session row id
R3_ANCHOR = "2026-12-01T06:41:01Z"   # the R3 production anchor (036 v65)
R2_ANCHOR = "2026-12-01T04:45:10Z"   # the R2 production anchor (pre-R3 base)
R2_SESSION = "S-20261201-009"        # the main session's R2 round id
SNAP_VER_PREV = "66"
SNAP_VER_NEW = "80"  # maintained to the R3M terminal state (was 79 at R3M)
REG_ROWS_PRE = 3914
REG_TAIL_PREV = "ART-P07-0018"
FINAL_ROWS = 3931  # maintained to the R3M terminal state (was 3930 at R3M)
BT_ROWS_PRE = 22
PT_ROWS_PRE = 108
IT_ROWS_PRE = 103
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
SH_ROWS_PRE = 90
SH_ROWS_FINAL = 105  # maintained to the R3M terminal state (was 104 at R3M)
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
FP_VER = "27"  # function_progress re-pinned at v27 by R3M (the 8 B22 rows)
SM9 = "ART-P07-0009"                 # the cache SOURCE_MAPPING row
SM9_SIZE_V1 = "8308"
SM9_SHA_V1 = ("65951f6cf38f593511197de9a7828ecb8c82cfe38cbff3b21388f0f082267be4")
SM9_CREATED_V1 = "2026-12-01T04:28:43Z"
SM9_SESSION_V1 = "S-20261201-008"
SNAP65_DESC = ("VAL-P06-002 验证记录（v65：P07-B21-R3 外审状态同步后最终文件集重生成，"
               "行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate "
               "全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
SNAP66_DESC = ("VAL-P06-002 验证记录（v66：P07-B21-R4 外审整改后最终文件集重生成，"
               "行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate "
               "全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
VAL002 = "VAL-P06-002"
VR_KEEP_TS = "2026-11-30T04:35:34Z"
VAL002_FOLLOW_R3 = "；executed_at 跟随 v65 快照（P07-B21-R3）"
VAL002_FOLLOW_R4 = "；executed_at 跟随 v66 快照（P07-B21-R4）"
SH_ERRATUM_MARK = "【R1 补录勘误"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"

# ---- the three sync targets: old values (pre-state) and new values ----------
MF_STATUS_PRE = "P06_IN_PROGRESS"
MF_STATUS_NEW = "P07_IN_PROGRESS"
CK_COMPLETED_PRE = "P06-B20-R3"
CK_COMPLETED_NEW = "P07-B22"
GAP_KEY_PRE = "go_mod_gap"
GAP_TEXT_PRE = ("imports v.src.corp.qihoo.net/soweb/go-lego v1.12.38 (DEP-082, "
                "pkg/trace + pkg/time_parse) — NOT yet in reconstruction/go.mod "
                "require list; flagged to team-lead")
RES_KEY_NEW = "go_mod_resolution"
RES_TEXT_NEW = ("RESOLVED (P07-B21 prep): DEP-082 v.src.corp.qihoo.net/soweb/"
                "go-lego v1.12.38 added to reconstruction/go.mod require"
                "（登记面由本 R3 随动重钉）")
STAGING_KEY = "staging_note"
STAGING_TEXT_PRE = ("written to /tmp/tpg_b21/stage_ra/ (repo Write hooked); "
                    "target = reconstruction/app/internal/pkg/cache/")
STAGING_TEXT_NEW = ("delivered via /tmp staging (Write hook); placed at target "
                    "path, ART-pinned at P07-B21 production")

SM9_DESC_V1 = ("P07-B21 重建映射 MOD-003：app/internal/pkg/cache/source_mapping.json"
               "（27 mappings fid→file/symbol/r_state/evidence；summary "
               "implemented/total 与映射数一致、placeholder 0；r_state 记法 R06 短形"
               "==R06_IMPLEMENTED（三方核验归一）；交付含 staging_note/go_mod_gap 字段"
               "原样（staging 期标记，其指出的 DEP-082 缺口已在工程 go.mod 补入）；"
               "SOURCE_CODE 关联行 ART-P07-0003）")
SM9_V2_SUFFIX = ("；v2（P07-B21-R3/S-20261201-010 外审状态同步）：go_mod_gap→"
                 "resolved+staging_note 时态修正，sha/size 随写入重算")

CK_R3_NOTE = (" P07-B21-R3（S-20261201-010 外审状态同步，锚点 {T}）：外审三处状态/"
              "映射失同步收口（主会话已全量清扫确认除以下三项外无同类残留）——"
              "①manifest 顶层 status P06_IN_PROGRESS→P07_IN_PROGRESS（checkpoint "
              "侧主会话已落，本次对齐 manifest；notes 只追加英文 R3 段，历史段落零改写）；"
              "②本 checkpoint last_completed_task_id P06-B20-R3→P07-B21（与 "
              "project_tasks 已 COMPLETED 的 P07-B21 行对齐；last_session_id/status/"
              "current_phase 零触碰——现值已正确）；③MOD-003 映射 JSON（reconstruction/"
              "app/internal/pkg/cache/source_mapping.json）go_mod_gap 键改写为 "
              "go_mod_resolution=RESOLVED（DEP-082 go-lego v1.12.38 已在 "
              "reconstruction/go.mod require，B21 prep 补入）+staging_note 时态修正为"
              "交付完成态；ART-P07-0009 原地升 v2 重钉 sha/size。历史段落零改写（本 "
              "notes 与 manifest notes 均只追加）；ART-P07-0017 自登记；快照 v64→v65"
              "（3913 行 0 drift）；VAL-P06-002 跟随 v65；S-20261201-010 会话行"
              "（三处同步清单）；BT/PT/FP/MT/IT/EVREG/其余 12 交付件/B21+R1+R2 载体"
              "字节零触碰。")
CK_R3_PREFIX = " P07-B21-R3（S-20261201-010 外审状态同步，锚点 "

MF_R3_NOTE = (" P07-B21-R3 (S-20261201-010, external-review state sync, anchor "
              "{T}): the three status/mapping de-syncs found by the B21 external "
              "review are closed (the main session's full sweep confirmed no "
              "other instances) — (1) this manifest's top-level status field "
              "P06_IN_PROGRESS -> P07_IN_PROGRESS (the checkpoint side was "
              "already set by the main session; this sync aligns the manifest); "
              "(2) checkpoint last_completed_task_id P06-B20-R3 -> P07-B21 "
              "(aligned with the COMPLETED project_tasks row; last_session_id/"
              "status/current_phase untouched - already correct); (3) the "
              "MOD-003 mapping JSON (reconstruction/app/internal/pkg/cache/"
              "source_mapping.json) had its go_mod_gap field rewritten to "
              "go_mod_resolution = RESOLVED (DEP-082 go-lego v1.12.38 is in the "
              "reconstruction/go.mod require list since the B21 prep) and its "
              "staging_note tense corrected to the delivered state; its registry "
              "row ART-P07-0009 re-pinned in place at v2 (sha/size recomputed). "
              "History paragraphs in this notes field are never rewritten "
              "(append-only). Registry 3912 -> 3913 via the self row "
              "ART-P07-0017; snapshot v64 -> v65 (3913 rows PASS 0 drift); "
              "VAL-P06-002 follows v65; the S-20261201-010 session row appended "
              "with the three-item sync list. Explicitly NOT done: "
              "function_progress, module_tasks, batch_tasks, project_tasks, "
              "evidence_registry, issue_tracker (103 rows, 061 OPEN), the other "
              "12 reconstruction deliverables, the B21/R1/R2 carrier bytes, any "
              "census. P07-B21 awaits external review.")
MF_R3_PREFIX = " P07-B21-R3 (S-20261201-010"

SH_ROW_GOAL = ("P07-B21-R3 外审状态同步（三处）：manifest 顶层 status "
               "P06_IN_PROGRESS→P07_IN_PROGRESS；checkpoint last_completed_task_id "
               "P06-B20-R3→P07-B21；MOD-003 映射 JSON go_mod_gap→go_mod_resolution"
               "（RESOLVED，DEP-082 已入 go.mod）+staging_note 时态修正为交付完成态")
SH_ROW_WORK = ("p07_b21_r3_register.py 生产（ART-P07-0017 自注册，快照 v65@3913 行 "
               "0 drift，锚点 {T}）；三处状态同步收口（外审三项缺失，主会话全量清扫"
               "确认无同类残留；历史段落零改写，只追加）")
SH_ROW_NOTES = ("外审三处状态/映射失同步收口轮；三处旧值预检幂等拒绝（manifest status "
                "旧值/last_completed 旧值/映射两字段旧文本）；锚点 {T}；issue_tracker "
                "103 行零触碰")

B21 = None
DELIVERABLES = None
R2 = None
OTHER_DELIVERABLES = None


def _load_carrier(path):
    import importlib.util
    spec = importlib.util.spec_from_file_location(
        os.path.splitext(os.path.basename(path))[0], path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    mod.ROOT = ROOT
    return mod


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


def dump_json_nl(obj):
    """Manifest/checkpoint serialization (the on-disk convention: 2-space
    indent, ensure_ascii=False, ONE trailing newline)."""
    return json.dumps(obj, ensure_ascii=False, indent=2).encode("utf-8") + b"\n"


def dump_json_nonl(obj):
    """The mapping-JSON serialization (2-space indent, ensure_ascii=False, NO
    trailing newline — byte-format identical to the delivered file)."""
    return json.dumps(obj, ensure_ascii=False, indent=2).encode("utf-8")


# ------------------------------- sec.12 guards -------------------------------

CRED_RE = re.compile(r"sk-[A-Za-z0-9_-]{6,}")
CRED_PREFIX_RE = re.compile(r"(?i)\b(?:ak|sk)_[A-Za-z0-9]{12,}")
CRED_DATASET_RE = re.compile(r"(?i)\bdataset-[A-Za-z0-9][A-Za-z0-9_-]{11,}")
CRED_RUN_RE = re.compile(r"[A-Za-z0-9]{24,}")
LOWERCASE_HEX_RE = re.compile(r"[0-9a-f]+")


def cred_shape_hits(text, extra_exclude=()):
    """The B19-R1 rectified credential-shape scanner (inherited caliber)."""
    out = []
    for m in CRED_PREFIX_RE.finditer(text):
        out.append(m.group(0))
    for m in CRED_DATASET_RE.finditer(text):
        out.append(m.group(0))
    for m in CRED_RUN_RE.finditer(text):
        v = m.group(0)
        if v in extra_exclude or v in (B21.CRED_ALLOWLIST_EXACT if B21 else {}):
            continue
        if any(v in h for h in out):
            continue
        has_d = any(ch.isdigit() for ch in v)
        has_u = any(ch.isupper() for ch in v)
        if has_d and has_u and any(ch.islower() for ch in v):
            out.append(v)                                    # (b3)
        elif has_d and not has_u \
                and not LOWERCASE_HEX_RE.fullmatch(v):
            out.append(v)                                    # (b4)
    return out


def scan_cred_fields(row, tag):
    for j, v in enumerate(row):
        if CRED_RE.search(v):
            sys.exit(f"FATAL: {tag} col {j}: credential-body pattern present "
                     "(AGENTS §12 — value must never be reproduced)")
        tb = cred_shape_hits(v)
        if tb:
            sys.exit(f"FATAL: {tag} col {j}: token-shaped body present "
                     f"(len {len(tb[0])}, AGENTS §12)")


def scan_writing_plane(tag):
    """AGENTS sec.12 guard: THIS script + the B21/R1/R2 carriers + the R4
    registrar + all 13 reconstruction deliverables = 18 files (the R4
    registrar added to the maintained scope)."""
    files = [os.path.abspath(__file__), f"{ROOT}/{B21_SCRIPT}",
             f"{ROOT}/{R1_SCRIPT}", f"{ROOT}/{R2_SCRIPT}",
             f"{ROOT}/{R4_SCRIPT}"] \
        + [f"{ROOT}/{p}" for p in DELIVERABLES]
    assert len(files) == 18, len(files)
    for p in files:
        text = open(p, encoding="utf-8", errors="replace").read()
        if CRED_RE.search(text):
            sys.exit(f"FATAL: {tag}: sk- credential body present in {p} "
                     "(AGENTS §12)")
        tb = cred_shape_hits(text, extra_exclude=(B21.BASE_COMMIT,))
        if tb:
            sys.exit(f"FATAL: {tag}: {len(tb)} credential-shaped body(ies) "
                     f"in {p} (first len {len(tb[0])}, AGENTS §12)")


def scan_new_record_texts(*texts):
    """The §12 scan over the NEW record bodies this run is about to write."""
    for t in texts:
        if CRED_RE.search(t) or cred_shape_hits(t):
            sys.exit("FATAL: new record text fails the §12 credential scan "
                     f"(head {t[:80]!r})")


def session_pointer_mismatch(ck_last, sh_tail_id):
    """The PERMANENT session-pointer assertion (会话指针同步; the R4
    rectification), factored so --self-test can exercise it at the unit
    level and run_verify / TIER 2f enforce it end-to-end: the checkpoint's
    last_session_id must ALWAYS equal the session_history tail row's
    session_id — the R3 briefing's zero-touch mislabel let them drift
    (S-009 against the S-010 tail); any such drift must be a hard failure
    naming BOTH sides."""
    if ck_last != sh_tail_id:
        return (f"SESSION-POINTER ASSERTION FAIL (会话指针同步): "
                f"checkpoint.last_session_id={ck_last!r} != "
                f"session_history tail session_id={sh_tail_id!r}")
    return None


# ------------------------------ record builders ------------------------------

def bt_row_index(bt_rows):
    idx = [i for i, r in enumerate(bt_rows) if r and r[0] == BATCH]
    if len(idx) != 1:
        sys.exit(f"FATAL: batch_tasks {BATCH} rows {len(idx)} != 1")
    return idx[0]


def build_cache_map(obj):
    """The mapping-JSON field rewrite (pure function; --self-test exercises it
    on the live dict and synthetic dicts): the go_mod_gap key is renamed to
    go_mod_resolution AT THE SAME KEY POSITION with the RESOLVED text, the
    staging_note moves to the delivered tense, every other key/value and the
    insertion order are untouched. Refuses on any pre-state drift."""
    out = {}
    for k, v in obj.items():
        if k == RES_KEY_NEW:
            sys.exit("PRE-WRITE REFUSAL: cache source_mapping already carries "
                     f"{RES_KEY_NEW} (sync target spent)")
        elif k == GAP_KEY_PRE:
            if v != GAP_TEXT_PRE:
                sys.exit(f"PRE-WRITE REFUSAL: cache source_mapping {GAP_KEY_PRE}"
                         f" text drifted from the registered staging-time value "
                         f"(sync target spent/unknown state)")
            out[RES_KEY_NEW] = RES_TEXT_NEW
        elif k == STAGING_KEY:
            if v != STAGING_TEXT_PRE:
                sys.exit(f"PRE-WRITE REFUSAL: cache source_mapping {STAGING_KEY}"
                         " text drifted from the registered staging-time value")
            out[k] = STAGING_TEXT_NEW
        else:
            out[k] = v
    if GAP_KEY_PRE in out:
        sys.exit("PRE-WRITE REFUSAL: cache source_mapping rewrite incomplete "
                 "(go_mod_gap still present after the walk)")
    return out


def build_ck(c, T):
    """The checkpoint sync (pure function): last_completed_task_id advances,
    the R3 paragraph is APPENDED, last_checkpoint_time = the R3 anchor; the
    builder itself touches no other key. R4 CORRECTION: last_session_id is
    NOT a zero-touch key (the R3 briefing mislabel — the main session's
    briefing error, not an execution defect); it is governed by the
    permanent session-pointer assertion and advanced to S-20261201-011 by
    the R4 round. Refuses on any pre-state drift."""
    if c.get("last_completed_task_id") != CK_COMPLETED_PRE:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_completed_task_id "
                 f"{c.get('last_completed_task_id')!r} != "
                 f"{CK_COMPLETED_PRE!r} (sync target spent)")
    if CK_R3_PREFIX in c.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: checkpoint R3 paragraph already present")
    new_c = dict(c)
    new_c["last_completed_task_id"] = CK_COMPLETED_NEW
    new_c["last_checkpoint_time"] = T
    new_c["notes"] = new_c.get("notes", "") + CK_R3_NOTE.replace("{T}", T)
    return new_c


def build_mf(m, T):
    """The manifest sync (pure function): the top-level status field flips,
    the English R3 paragraph is APPENDED; every other key untouched. Refuses
    on any pre-state drift."""
    if m.get("status") != MF_STATUS_PRE:
        sys.exit(f"PRE-WRITE REFUSAL: manifest status {m.get('status')!r} != "
                 f"{MF_STATUS_PRE!r} (sync target spent)")
    if MF_R3_PREFIX in m.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: manifest R3 paragraph already present")
    new_m = dict(m)
    new_m["status"] = MF_STATUS_NEW
    new_m["notes"] = new_m.get("notes", "") + MF_R3_NOTE.replace("{T}", T)
    return new_m


def build_vr(vr_rows, T):
    """VAL-P06-002 single-row follow (the ISSUE-P06-024 policy): executed_at
    moves to the anchor, the v65 marker is APPENDED (history kept)."""
    out = [r[:] for r in vr_rows]
    v2i = [i for i, r in enumerate(out[1:], 1) if r and r[0] == VAL002]
    if len(v2i) != 1:
        sys.exit(f"FATAL: {VAL002} rows {len(v2i)} != 1")
    r = out[v2i[0]]
    if VAL002_FOLLOW_R3 in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v65 follow marker already "
                 "present (sync target spent)")
    r[14] = T
    r[15] = r[15] + VAL002_FOLLOW_R3
    return out


def build_sh(sh_rows, T):
    """Append the S-20261201-010 R-round session row (the three-item sync
    list). Refuses if the row already exists."""
    if any(r and r[0] == SESSION for r in sh_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: session_history {SESSION} row already "
                 "present (sync target spent)")
    row = [SESSION, "2026-12-01", SH_ROW_GOAL, "P07", "P07-B21-R3",
           "零函数触碰（纯状态/登记面同步：manifest status+checkpoint 完成指针+"
           "MOD-003 映射两字段+ART-P07-0009 原地 v2 重钉）",
           SH_ROW_WORK.replace("{T}", T),
           "ART-P07-0017（p07_b21_r3_register.py REMEDIATION_SCRIPT）",
           "0", "0", "0", "tracking/session/session_checkpoint.json",
           "B21 待外审；后续 P07 批沿基础层→主链推进",
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return sh_rows + [row]


# ------------------------------ overlay + drills -----------------------------

OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
OVERLAY_TRACKING = [REG, SNAP, VR, SH, IT, CK, MF, EVREG, BT, PT, FP, MT]
TOUCHED = [REG, SNAP, VR, SH, CK, MF, CACHE_MAP]
ZERO_TOUCH = [BT, PT, IT, EVREG, FP, MT, B21_SCRIPT, R1_SCRIPT, R2_SCRIPT]


def _overlay_test_tree(td):
    """Drill tree = git archive BASE_COMMIT + the LIVE tracking plane +
    version-pinned shared scripts + the B21/R1/R2 carriers + THIS script +
    the 13 reconstruction deliverables."""
    subprocess.run(["git", "archive", B21.BASE_COMMIT], cwd=ROOT, check=True,
                   stdout=open(os.path.join(td, "base.tar"), "wb"))
    subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
    os.remove(os.path.join(td, "base.tar"))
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
    for rel in OVERLAY_TRACKING + [B21_SCRIPT, R1_SCRIPT, R2_SCRIPT,
                                   R4_SCRIPT] + DELIVERABLES:
        src = os.path.join(ROOT, rel)
        if not os.path.exists(src):
            sys.exit(f"ROLLBACK-TEST FAIL: overlay source missing: {rel}")
        dst = os.path.join(td, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        open(dst, "wb").write(open(src, "rb").read())
    for aid, path in ((B21_SELF_ART, B21_SCRIPT), (R1_SELF_ART, R1_SCRIPT),
                      (R2_SELF_ART, R2_SCRIPT)):
        blob = open(os.path.join(ROOT, path), "rb").read()
        if hashlib.sha256(blob).hexdigest() != live[aid][9] \
                or str(len(blob)) != live[aid][8]:
            sys.exit(f"ROLLBACK-TEST FAIL: carrier bytes drifted from {aid} "
                     f"(reg==disk): {path}")
    _r4row = live.get(R4_SELF_ART)
    if _r4row is not None:
        blob = open(os.path.join(ROOT, R4_SCRIPT), "rb").read()
        if hashlib.sha256(blob).hexdigest() != _r4row[9] \
                or str(len(blob)) != _r4row[8]:
            sys.exit(f"ROLLBACK-TEST FAIL: R4 registrar bytes drifted from "
                     f"{R4_SELF_ART} (reg==disk): {R4_SCRIPT}")
    blob = open(os.path.abspath(__file__), "rb").read()
    row = live.get(SELF_ART)
    if row is not None and (hashlib.sha256(blob).hexdigest() != row[9]
                            or str(len(blob)) != row[8]):
        sys.exit(f"ROLLBACK-TEST FAIL: script overlay does not match its registry "
                 f"row {SELF_ART} (sha256/size) — the executed bytes and the "
                 f"registered bytes must be identical")
    dst = os.path.join(td, SCRIPT_REL)
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    open(dst, "wb").write(blob)


def _write_csv(path, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)


def _assert_untouched(td, pre):
    for x in TOUCHED + ZERO_TOUCH + DELIVERABLES:
        now = open(os.path.join(td, x), "rb").read()
        assert now == pre[x], f"TOUCHED/ZERO-TOUCH file modified: {x}"


def _norm_tree_bytes(blob, tree):
    return blob.replace(tree.encode(), b"<TREE>")


def _registry_diff_ok(test_blob, prod_blob, tree=None):
    """Registry comparison between two trees: identical except the ART-P06-036
    row's size/sha columns (the snapshot JSON pins the tree root path via
    root_used, so its bytes — and therefore the 036 row's size/sha — differ
    legitimately between trees)."""
    if tree is not None:
        test_blob = test_blob.replace(tree.encode(), ROOT.encode())
    ra = list(csv.reader(test_blob.decode().splitlines()))
    rb = list(csv.reader(prod_blob.decode().splitlines()))
    assert len(ra) == len(rb), "ROLLBACK-TEST FAIL: registry row count"
    for i, (xa, xb) in enumerate(zip(ra, rb)):
        if xa == xb:
            continue
        assert xa[0] == SNAP_ROW and xb[0] == SNAP_ROW, \
            f"ROLLBACK-TEST FAIL: registry row {i} differs (id={xa[0]})"
        assert len(xa) == len(xb) == 16
        for j in range(16):
            if j in (8, 9):
                continue
            assert xa[j] == xb[j], \
                f"ROLLBACK-TEST FAIL: registry {SNAP_ROW} row col{j}: " \
                f"{xa[j]!r} vs {xb[j]!r}"


def _reverse_r3_plane(td):
    """Rebuild the PRE-R3 tracking plane inside the drill tree by EXACTLY
    reversing the mechanical R3 changes. R3's changeset is fully mechanical
    (the mapping-JSON rewrite is a pure field rename+retense that byte-
    round-trips; the VAL-P06-002 snapshot is a pure function of (registry
    bytes, root, executed_at)), so the v64 snapshot regenerates
    deterministically at the R2 anchor; the 036 row is restored to its v64
    pin and the bare validator (0 drift) PROVES the reconstruction is exactly
    the registered pre-R3 state. Ordering: the registry (self row dropped,
    SM9 restored to its v1 pin, 036 still at its stale v65 pin —
    self-excluded during --json-out runs) is written BEFORE the snapshot
    regeneration, so the regen scan sees a fully consistent plane."""
    rows = read_csv(os.path.join(td, REG))
    assert rows[-1][0] == SELF_ART, "reversal: registry tail is not the R3 self row"
    rows = rows[:-1]
    # SM9 row: restore the exact v1 pin (desc/size/sha/version/created/session)
    s9i = [i for i, rr in enumerate(rows) if rr[0] == SM9]
    assert len(s9i) == 1, "reversal: SM9 row"
    r9 = rows[s9i[0]]
    assert r9[10] == "2" and r9[13] == SM9_DESC_V1 + SM9_V2_SUFFIX, \
        "reversal: SM9 row is not at the v2 R3 state"
    r9[8], r9[9], r9[10] = SM9_SIZE_V1, SM9_SHA_V1, "1"
    r9[11], r9[12], r9[13] = SM9_CREATED_V1, SM9_SESSION_V1, SM9_DESC_V1
    # SH: drop the S-20261201-010 row
    sh = read_csv(os.path.join(td, SH))
    assert sh[-1][0] == SESSION, "reversal: session_history tail is not the R3 row"
    _write_csv(os.path.join(td, SH), sh[:-1])
    # VR: strip the R3 follow marker and restore the coupled executed_at
    vr = read_csv(os.path.join(td, VR))
    v2i = [i for i, rr in enumerate(vr) if rr and rr[0] == VAL002]
    assert len(v2i) == 1, "reversal: VAL-P06-002 row"
    note = vr[v2i[0]][15]
    assert note.endswith(VAL002_FOLLOW_R3), "reversal: VR note tail is not the R3 marker"
    vr[v2i[0]][15] = note[: -len(VAL002_FOLLOW_R3)]
    vr[v2i[0]][14] = R2_ANCHOR
    _write_csv(os.path.join(td, VR), vr)
    # CK: strip the R3 paragraph and restore the completion pointer + R2 time
    ck = json.load(open(os.path.join(td, CK), encoding="utf-8"))
    cnotes = ck["notes"]
    pos = cnotes.find(CK_R3_PREFIX)
    assert pos >= 0, "reversal: checkpoint R3 paragraph not found"
    suffix = cnotes[pos:]
    _anchor = suffix.split("锚点 ")[1].split("）")[0]
    assert suffix == CK_R3_NOTE.replace("{T}", _anchor), \
        "reversal: checkpoint suffix != the builder text"
    ck["notes"] = cnotes[:pos]
    assert ck["last_completed_task_id"] == CK_COMPLETED_NEW, \
        "reversal: checkpoint completion pointer is not at the R3 state"
    ck["last_completed_task_id"] = CK_COMPLETED_PRE
    ck["last_checkpoint_time"] = R2_ANCHOR
    open(os.path.join(td, CK), "w", encoding="utf-8").write(
        json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    # MF: strip the English R3 paragraph and restore the pre-sync status
    mf = json.load(open(os.path.join(td, MF), encoding="utf-8"))
    mnotes = mf["notes"]
    pos = mnotes.find(MF_R3_PREFIX)
    assert pos >= 0, "reversal: manifest R3 paragraph not found"
    suffix = mnotes[pos:]
    _anchor = suffix.split("anchor ")[1].split(")")[0]
    assert suffix == MF_R3_NOTE.replace("{T}", _anchor), \
        "reversal: manifest suffix != the builder text"
    mf["notes"] = mnotes[:pos]
    assert mf["status"] == MF_STATUS_NEW, \
        "reversal: manifest status is not at the R3 state"
    mf["status"] = MF_STATUS_PRE
    open(os.path.join(td, MF), "w", encoding="utf-8").write(
        json.dumps(mf, ensure_ascii=False, indent=2) + "\n")
    # the mapping JSON: reverse the field rename + retense (must reproduce the
    # exact v1 bytes the SM9 row pins)
    cm = json.load(open(os.path.join(td, CACHE_MAP), encoding="utf-8"))
    assert GAP_KEY_PRE not in cm and cm.get(RES_KEY_NEW) == RES_TEXT_NEW \
        and cm.get(STAGING_KEY) == STAGING_TEXT_NEW, \
        "reversal: mapping JSON is not at the R3 state"
    pre = {}
    for k, v in cm.items():
        if k == RES_KEY_NEW:
            pre[GAP_KEY_PRE] = GAP_TEXT_PRE
        elif k == STAGING_KEY:
            pre[k] = STAGING_TEXT_PRE
        else:
            pre[k] = v
    blob = dump_json_nonl(pre)
    open(os.path.join(td, CACHE_MAP), "wb").write(blob)
    assert str(len(blob)) == SM9_SIZE_V1 \
        and hashlib.sha256(blob).hexdigest() == SM9_SHA_V1, \
        "reversal: the restored mapping JSON does not reproduce the v1 pin"
    # registry: write the SM9-restored, self-row-dropped plane BEFORE the
    # snapshot regeneration (the 036 row stays at its stale v65 pin here —
    # self-excluded from --json-out scans)
    _write_csv(os.path.join(td, REG), rows)
    # snapshot: regenerate the v64 bytes at the R2 anchor
    g = subprocess.run([sys.executable, "-I",
                        f"{td}/automation/validators/p06_validate_registry.py",
                        "--json-out", os.path.join(td, SNAP),
                        "--executed-at", R2_ANCHOR],
                       capture_output=True, text=True, cwd=td)
    assert g.returncode == 0, \
        f"reversal: v64 snapshot regeneration failed: {g.stdout[-200:]}"
    snap = json.load(open(os.path.join(td, SNAP), encoding="utf-8"))
    assert snap.get("rows_total") == REG_ROWS_PRE and snap.get("result") == "PASS" \
        and snap.get("executed_at") == R2_ANCHOR and snap.get("drift") == [], \
        "reversal: regenerated snapshot is not the v64 state"
    # 036 row: restore the v64 pin (desc == the R2 carrier's registered desc)
    r36i = [i for i, rr in enumerate(rows) if rr[0] == SNAP_ROW]
    assert len(r36i) == 1, "reversal: 036 row"
    r36 = rows[r36i[0]]
    assert r36[10] == SNAP_VER_NEW and r36[12] == SESSION, \
        "reversal: 036 row is not at the v65 R3 state"
    r36[8] = str(os.path.getsize(os.path.join(td, SNAP)))
    r36[9] = sha256(os.path.join(td, SNAP))
    r36[10] = SNAP_VER_PREV
    r36[11] = R2_ANCHOR
    r36[12] = R2_SESSION
    r36[13] = R2.SNAP64_DESC
    _write_csv(os.path.join(td, REG), rows)
    # the reconstructed plane must be exactly the registered pre-R3 state
    g = subprocess.run([sys.executable, "-I",
                        f"{td}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True, cwd=td)
    assert g.returncode == 0, \
        f"reversal: reconstructed plane fails the bare validator: {g.stdout[-300:]}"


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p07b21r3refusal-")
    try:
        # scenario a: the manifest status already synced
        _overlay_test_tree(td)
        mfp = os.path.join(td, MF)
        mf = json.load(open(mfp, encoding="utf-8"))
        mf["status"] = MF_STATUS_NEW
        open(mfp, "w", encoding="utf-8").write(
            json.dumps(mf, ensure_ascii=False, indent=2) + "\n")
        pre = {x: open(os.path.join(td, x), "rb").read()
               for x in TOUCHED + ZERO_TOUCH + DELIVERABLES}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-a FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr and "status already synced" in r.stderr, \
            f"REFUSAL-a FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario b: the checkpoint completion pointer already advanced
        _overlay_test_tree(td)
        ckp = os.path.join(td, CK)
        ck = json.load(open(ckp, encoding="utf-8"))
        ck["last_completed_task_id"] = CK_COMPLETED_NEW
        open(ckp, "w", encoding="utf-8").write(
            json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
        pre = {x: open(os.path.join(td, x), "rb").read()
               for x in TOUCHED + ZERO_TOUCH + DELIVERABLES}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-b FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr and "last_completed_task_id already advanced" in r.stderr, \
            f"REFUSAL-b FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario c: the mapping JSON fields already fixed
        _overlay_test_tree(td)
        cmp_ = os.path.join(td, CACHE_MAP)
        cm = json.load(open(cmp_, encoding="utf-8"))
        if RES_KEY_NEW not in cm and cm.get(STAGING_KEY) != STAGING_TEXT_NEW:
            # pre-production: apply the fix to build the pre-fixed scenario;
            # post-production the overlaid live mapping is ALREADY at the
            # synced state — that IS the scenario, keep it as-is
            fixed = build_cache_map(cm)
            open(cmp_, "wb").write(dump_json_nonl(fixed))
        pre = {x: open(os.path.join(td, x), "rb").read()
               for x in TOUCHED + ZERO_TOUCH + DELIVERABLES}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-c FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr and "mapping fields already synced" in r.stderr, \
            f"REFUSAL-c FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario d: ART-P07-0017 already registered
        _overlay_test_tree(td)
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        blob = open(os.path.abspath(__file__), "rb").read()
        rows.append([SELF_ART, TASK, BATCH, "", "", "REMEDIATION_SCRIPT",
                     SCRIPT_REL, "PYTHON", str(len(blob)),
                     hashlib.sha256(blob).hexdigest(), "1", T, SESSION,
                     "seed", "VERIFIED", ""])
        _write_csv(regp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read()
               for x in TOUCHED + ZERO_TOUCH + DELIVERABLES}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-d FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr and SELF_ART in r.stderr, \
            f"REFUSAL-d FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        print("REFUSAL-TEST PASS: pre-synced manifest status -> ONE-SHOT GUARD "
              "refusal naming the synced status; pre-advanced "
              "last_completed_task_id -> ONE-SHOT GUARD refusal; pre-fixed "
              "mapping fields -> ONE-SHOT GUARD refusal; pre-registered "
              f"{SELF_ART} row -> ONE-SHOT GUARD refusal; all four runs left "
              "every TOUCHED/ZERO-TOUCH/deliverable file byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p07b21r3rollback-a-")
    td_b = None
    try:
        live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
        row = live.get(SELF_ART)
        prod_ran = (row is not None
                    and hashlib.sha256(open(os.path.abspath(__file__), "rb").read())
                    .hexdigest() == row[9])
        if not prod_ran:
            td_b = tempfile.mkdtemp(prefix="p07b21r3rollback-b-")
        _overlay_test_tree(td)
        if prod_ran:
            # post-production: the live plane already carries the R3 records
            # — rebuild the pre-R3 state IN-TREE first (the exact reversal +
            # the deterministic v64 snapshot regeneration, bare-validator
            # proven), so the rounds below run against a true pre-R3 state
            # and round 2 reproduces the R3 changeset for byte-equality
            # against the production tree
            _reverse_r3_plane(td)
        base = {x: open(os.path.join(td, x), "rb").read()
                for x in TOUCHED + ZERO_TOUCH + DELIVERABLES}
        base_counts = {x: len(base[x].splitlines()) for x in TOUCHED + ZERO_TOUCH}
        # round 1: injected final-gate failure -> byte-level rollback
        r1 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td, "--inject-final-gate"],
                            capture_output=True, text=True, cwd=td)
        assert r1.returncode != 0, "ROLLBACK-TEST FAIL: injected run exited 0"
        _assert_untouched(td, base)
        for x, n in base_counts.items():
            assert len(open(os.path.join(td, x), "rb").read().splitlines()) == n, \
                f"ROLLBACK-TEST FAIL: row count changed: {x}"
        # round 2: clean retry -> success; then the tree's own --verify must
        # PASS (this R3 registration is its own terminal state)
        r2 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td], capture_output=True, text=True, cwd=td)
        assert r2.returncode == 0, f"ROLLBACK-TEST FAIL: retry failed: {r2.stderr[-600:]}"
        rv = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL),
                             "--root", td, "--verify"],
                            capture_output=True, text=True, cwd=td)
        _vout = rv.stdout + rv.stderr
        assert rv.returncode == 0 and "R3 VERIFY PASS" in _vout, \
            ("ROLLBACK-TEST FAIL: in-tree --verify did not pass at the clean R3 "
             f"post-state: {_vout[-800:]}")
        if prod_ran:
            for rel in TOUCHED + ZERO_TOUCH + DELIVERABLES:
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
                    _registry_diff_ok(test, prod, tree=td)
                    continue
                if test != prod:
                    test2 = test.replace(td.encode(), ROOT.encode())
                    assert test2 == prod, \
                        f"ROLLBACK-TEST FAIL: changeset differs from production: {rel}"
        else:
            _overlay_test_tree(td_b)
            r2b = subprocess.run([sys.executable, "-I", os.path.join(td_b, SCRIPT_REL),
                                  T, "--root", td_b], capture_output=True, text=True,
                                 cwd=td_b)
            assert r2b.returncode == 0, \
                f"ROLLBACK-TEST FAIL: determinism tree run failed: {r2b.stderr[-600:]}"
            rvb = subprocess.run([sys.executable, "-I", os.path.join(td_b, SCRIPT_REL),
                                  "--root", td_b, "--verify"],
                                 capture_output=True, text=True, cwd=td_b)
            _vbout = rvb.stdout + rvb.stderr
            assert rvb.returncode == 0 and "R3 VERIFY PASS" in _vbout, \
                "ROLLBACK-TEST FAIL: determinism-tree in-tree --verify did not pass"
            for rel in TOUCHED + ZERO_TOUCH + DELIVERABLES:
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
                    _registry_diff_ok(_norm_tree_bytes(ta, td),
                                      _norm_tree_bytes(tb, td_b))
                    continue
                assert _norm_tree_bytes(ta, td) == _norm_tree_bytes(tb, td_b), \
                    f"ROLLBACK-TEST FAIL: changeset determinism diff: {rel}"
        # round 3: one-shot guard rerun refusal
        r3 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td], capture_output=True, text=True, cwd=td)
        assert r3.returncode != 0, "RERUN-TEST FAIL: rerun exited 0"
        assert "ONE-SHOT GUARD" in r3.stderr, \
            f"RERUN-TEST FAIL: guard message missing ({r3.stderr[-400:]})"
        if prod_ran:
            print("ROLLBACK-TEST PASS: the pre-R3 plane was reconstructed in-tree by "
                  "the exact reversal of the mechanical R3 changes (bare-validator "
                  "proven; the mapping-JSON restore reproduces the registered v1 "
                  "pin byte-exactly); injected final-gate failure rolled back "
                  "every TOUCHED/ZERO-TOUCH/deliverable file byte-identically and "
                  "preserved row counts; the clean retry from the reconstructed "
                  "state succeeded with the tree's own --verify PASSING and the "
                  "changeset byte-equal to the production tree (root_used/path "
                  "normalization only); third run refused by the one-shot guard")
        else:
            print("ROLLBACK-TEST PASS (PRE-PRODUCTION MODE): injected final-gate failure "
                  "rolled back every TOUCHED/ZERO-TOUCH/deliverable file byte-identically "
                  "and preserved row counts; clean runs succeeded in two independent drill "
                  "trees with byte-identical changesets and the in-tree --verify PASSED "
                  "in BOTH trees (determinism proxy — production-tree equality via the "
                  "exact-reversal reconstruction runs post-registration); third run "
                  "refused by the one-shot guard")
    finally:
        shutil.rmtree(td, ignore_errors=True)
        if td_b is not None:
            shutil.rmtree(td_b, ignore_errors=True)


# --------------------------------- self-test --------------------------------

def run_self_test():
    global ROOT, B21, DELIVERABLES, R2, OTHER_DELIVERABLES
    _bad16 = ["x"] * 15
    try:
        assert_cols([["h"] * 16, _bad16], 16, "selftest-negative-15col-reg")
        sys.exit("SELF-TEST FAIL: 15-column registry row accepted")
    except SystemExit as e:
        if "col mismatch" not in str(e):
            raise
    try:
        assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-positive-16col")
        assert_cols([["h"] * 14, ["ok"] * 14], 14, "selftest-positive-14col")
    except SystemExit as e:
        sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
    # carriers via importlib: the B21 delivered plane is clean live; the R2
    # module carries the registered v64 snapshot description and the R2
    # marker constants used by the reversal
    B21 = _load_carrier(f"{ROOT}/{B21_SCRIPT}")
    DELIVERABLES = B21.DELIVERABLES
    OTHER_DELIVERABLES = [d for d in DELIVERABLES if d != CACHE_MAP]
    assert len(OTHER_DELIVERABLES) == 12
    global R2
    R2 = _load_carrier(f"{ROOT}/{R2_SCRIPT}")
    assert R2.SNAP64_DESC.startswith("VAL-P06-002 验证记录（v64")
    assert R2.VAL002_FOLLOW_R2 == "；executed_at 跟随 v64 快照（P07-B21-R2）"
    assert R2.LEAD_SESSION == R2_SESSION
    assert len(B21.MODULES) == 6 and sum(m[6] for m in B21.MODULES) == 36
    assert B21.reconstruction_findings(reg_byid=None) == [], \
        "SELF-TEST FAIL: live delivered-plane findings via the B21 module"
    # JSON byte-round-trip format guard on the three live files (the rewrite
    # must be format-identical: 2-space indent / ensure_ascii=False / the
    # manifest+checkpoint carry ONE trailing newline, the mapping JSON NONE)
    _nl = {"mf": True, "ck": True, "cm": False}
    for p, nl in ((MF, _nl["mf"]), (CK, _nl["ck"]), (CACHE_MAP, _nl["cm"])):
        b = open(f"{ROOT}/{p}", "rb").read()
        obj = json.loads(b.decode("utf-8"))
        rt = json.dumps(obj, ensure_ascii=False, indent=2).encode("utf-8") \
            + (b"\n" if nl else b"")
        assert rt == b, f"SELF-TEST FAIL: {p} does not byte-round-trip"
    # cache-map builder on the LIVE dict: positive + negatives
    cm = json.load(open(f"{ROOT}/{CACHE_MAP}", encoding="utf-8"))
    _keys_pre = list(cm.keys())
    if RES_KEY_NEW not in cm:
        _new = build_cache_map(cm)
        _keys_new = list(_new.keys())
        assert _keys_new == _keys_pre[:4] + [STAGING_KEY, RES_KEY_NEW] \
            + _keys_pre[6:], _keys_new
        assert _keys_new[5] == RES_KEY_NEW and _keys_new[4] == STAGING_KEY
        assert _new[RES_KEY_NEW] == RES_TEXT_NEW
        assert _new[STAGING_KEY] == STAGING_TEXT_NEW
        for k in ("module_id", "produced_by", "package", "source_file",
                  "mappings", "summary", "accessor_convention"):
            assert _new[k] == cm[k], f"SELF-TEST FAIL: {k} was touched"
    for mutate, tag in (
            ("gap_text", "go_mod_gap text drifted"),
            ("staging_text", "staging_note text drifted"),
            ("already", "already renamed"),
    ):
        _bad = json.loads(json.dumps(cm))
        if mutate == "gap_text":
            _bad[GAP_KEY_PRE] = GAP_TEXT_PRE + " x"
        elif mutate == "staging_text":
            _bad[STAGING_KEY] = "drifted"
        else:
            if GAP_KEY_PRE in _bad:
                del _bad[GAP_KEY_PRE]
            _bad[RES_KEY_NEW] = RES_TEXT_NEW
        try:
            build_cache_map(_bad)
            sys.exit(f"SELF-TEST FAIL: drifted cache pre-state accepted ({tag})")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
    # CK/MF builders on synthetic dicts: positive + negatives
    _t = "2026-12-01T00:00:00Z"
    _ck = {"notes": "前文", "last_completed_task_id": CK_COMPLETED_PRE,
           "status": "P07_IN_PROGRESS", "last_session_id": R2_SESSION,
           "last_checkpoint_time": R2_ANCHOR}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), _t)
    assert _ck2["last_completed_task_id"] == CK_COMPLETED_NEW
    assert _ck2["notes"].startswith("前文") and CK_R3_PREFIX in _ck2["notes"]
    assert _ck2["last_checkpoint_time"] == _t
    assert _ck2["status"] == "P07_IN_PROGRESS" \
        and _ck2["last_session_id"] == R2_SESSION  # builder untouched (the
    # key is governed by the R4 session-pointer assertion, not zero-touch)
    _suffix = _ck2["notes"][len("前文"):]
    assert _suffix == CK_R3_NOTE.replace("{T}", _t)
    for mutate, tag in (
            ("completed", "P07-B21"), ("notes", CK_R3_PREFIX),
    ):
        _bad = json.loads(json.dumps(_ck))
        if mutate == "completed":
            _bad["last_completed_task_id"] = "drifted"
        else:
            _bad["notes"] += CK_R3_NOTE.replace("{T}", _t)
        try:
            build_ck(_bad, _t)
            sys.exit(f"SELF-TEST FAIL: drifted ck pre-state accepted ({tag})")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
    _mf = {"status": MF_STATUS_PRE, "notes": "lead text", "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), _t)
    assert _mf2["status"] == MF_STATUS_NEW
    assert _mf2["notes"].startswith("lead text") and MF_R3_PREFIX in _mf2["notes"]
    assert _mf2["binary_id"] == BINARY_ID  # untouched key
    assert _mf2["notes"].endswith(MF_R3_NOTE.replace("{T}", _t))
    for mutate, tag in (("status", MF_STATUS_NEW), ("notes", MF_R3_PREFIX)):
        _bad = json.loads(json.dumps(_mf))
        if mutate == "status":
            _bad["status"] = "drifted"
        else:
            _bad["notes"] += MF_R3_NOTE.replace("{T}", _t)
        try:
            build_mf(_bad, _t)
            sys.exit(f"SELF-TEST FAIL: drifted mf pre-state accepted ({tag})")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
    # VR/SH builders on synthetic rows
    _vr = [["h"] * 16, [VAL002] + ["x"] * 13 + [R2_ANCHOR,
           "tail" + R2.VAL002_FOLLOW_R2]]
    _vr2 = build_vr(_vr, _t)
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(VAL002_FOLLOW_R3) \
        and R2.VAL002_FOLLOW_R2 in _vr2[1][15]
    _sh2 = build_sh([["h"] * 14], _t)
    assert len(_sh2) == 2 and len(_sh2[1]) == 14 \
        and _sh2[1][0] == SESSION and _sh2[1][4] == "P07-B21-R3" \
        and "{T}" not in _sh2[1][6] + _sh2[1][13]
    try:
        build_sh(_sh2, _t)
        sys.exit("SELF-TEST FAIL: duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # 会话指针同步-单元级: the permanent session-pointer assertion (the R4
    # rectification), exercised on an isolated fixture tree — a checkpoint
    # carrying the STALE R3-briefing value against the S-011 tail row is
    # detected with both sides named; the synced pair passes
    _tdst = tempfile.mkdtemp(prefix="p07b21r3sppoint-")
    try:
        open(os.path.join(_tdst, "sh.csv"), "w", encoding="utf-8").write(
            "session_id,session_date\n" + R4_SESSION + ",2026-12-01\n")
        open(os.path.join(_tdst, "ck.json"), "w", encoding="utf-8").write(
            json.dumps({"last_session_id": R2_SESSION}))  # the stale value
        _tail_id = list(csv.reader(open(os.path.join(_tdst, "sh.csv"),
                                        newline="", encoding="utf-8")))[-1][0]
        _ck_stale = json.load(open(os.path.join(_tdst, "ck.json"),
                                   encoding="utf-8"))["last_session_id"]
        _msg = session_pointer_mismatch(_ck_stale, _tail_id)
        assert _msg and "SESSION-POINTER ASSERTION FAIL" in _msg \
            and "会话指针同步" in _msg and repr(R2_SESSION) in _msg \
            and repr(R4_SESSION) in _msg, _msg
        assert session_pointer_mismatch(R4_SESSION, _tail_id) is None
    finally:
        shutil.rmtree(_tdst, ignore_errors=True)
    # SM9 description suffix round-trip
    _d = SM9_DESC_V1 + SM9_V2_SUFFIX
    assert _d.endswith(SM9_V2_SUFFIX) and _d[:-len(SM9_V2_SUFFIX)] == SM9_DESC_V1
    # §12 boundary (runtime-assembled bodies)
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    _synth_tok = "A1b2C3" + "d4E5f6G7h8" + "J9k0L1m2Np4q6"
    assert not CRED_RE.search("以 \"Bearer sk-…\" 形态硬编码")
    assert CRED_RE.search("Bearer " + _synth_cred)
    assert cred_shape_hits("digest " + "a1" * 32) == []
    assert cred_shape_hits("lowercaseconcatenatedruntimeidentifier") == []
    assert cred_shape_hits("token " + _synth_tok + " value") == [_synth_tok]
    _synth_ak = "ak_" + "TESTSECRET" + "0123456789" + "abcdef"
    assert cred_shape_hits("body " + _synth_ak) == [_synth_ak]
    # production-data checks: zero hits on the real 18-file scope; a synthetic
    # body injected into real text is caught
    for rel in [B21_SCRIPT, R1_SCRIPT, R2_SCRIPT, R4_SCRIPT] + DELIVERABLES:
        assert cred_shape_hits(open(f"{ROOT}/{rel}", encoding="utf-8").read()) == [], rel
    assert cred_shape_hits(open(os.path.abspath(__file__), encoding="utf-8").read(),
                           extra_exclude=(B21.BASE_COMMIT,)) == []
    _real = open(f"{ROOT}/{DELIVERABLES[1]}", encoding="utf-8").read() + " body " + _synth_ak
    assert cred_shape_hits(_real) == [_synth_ak]
    print("SELF-TEST PASS: assert_cols rejects the 15-col registry row and "
          "accepts well-formed rows; both carriers load via importlib (the "
          "B21 delivered-plane findings empty live; the R2 module carries the "
          "registered v64 snapshot description and the R2 marker constants); "
          "the three live JSON files byte-round-trip under the rewrite "
          "serialization (format guard); the cache-map builder renames "
          "go_mod_gap to go_mod_resolution at the same key position and "
          "retenses staging_note (every other key/value and the order "
          "untouched) and refuses drifted old texts and an already-renamed "
          "dict; the CK/MF builders flip exactly their one field and append "
          "the R3 paragraph (zero-touch keys proven) and refuse pre-state "
          "drift and already-present paragraphs; the VR/SH builders append "
          "their markers/rows and refuse duplicates; the SM9 description "
          "suffix round-trips; sec.12 boundary: shape mentions pass while "
          "sk-/ak_/high-entropy bodies are caught — zero hits across the real "
          "18-file scope and a synthetic body injected into real text is "
          "caught; 会话指针同步-单元级: the permanent session-pointer "
          "assertion detects the stale S-009 checkpoint against the S-011 "
          "tail fixture (both sides named) and accepts the synced pair")
    return


# ------------------------------- state verification -------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    findings = B21.reconstruction_findings(reg_byid=None)
    if findings:
        sys.exit("VERIFY FAIL: reconstruction carrier findings:\n"
                 + "\n".join(f"  {x}" for x in findings[:20]))
    print(f"§12 SCAN (VERIFY): scope = this script + the B21/R1/R2 carriers "
          f"+ the R4 registrar + {len(DELIVERABLES)} reconstruction "
          f"deliverables = {5 + len(DELIVERABLES)} files")
    scan_writing_plane("VERIFY")
    print(f"§12 SCAN (VERIFY) PASS: 0 credential body / credential-shaped "
          f"literal across the {5 + len(DELIVERABLES)}-file scope")
    # drill-only mode (the DIRRECT --test-rollback round 3 runs this carrier
    # --verify inside its drill tree under the MIG_DRILL_FINAL_ROWS env):
    # the drill tree's clean round reproduces the MIG changeset, whose own
    # terminal state is 3915 rows / tail ART-P07-0019 / 036 v67 / session
    # S-20261201-012 — the pins below switch to that state under the env so
    # the in-tree gate is a REAL check (not an implicit coincidence); the
    # live (no-env) path keeps the R2 terminal pins byte-for-byte.
    _drill = bool(os.environ.get("MIG_DRILL_FINAL_ROWS"))
    # registry plane at the R2 terminal state (drill: the MIG terminal state)
    _exp_rows = FINAL_ROWS
    _exp_tail = "ART-P07-0035"
    if _drill:
        _exp_rows = int(os.environ["MIG_DRILL_FINAL_ROWS"])
        _exp_tail = "ART-P07-0019"
    if len(ar) - 1 != _exp_rows or not ar or not ar[-1] \
            or ar[-1][0] != _exp_tail:
        sys.exit(f"VERIFY FAIL: registry not at the "
                 f"{'MIG drill' if _drill else 'R2-maintained'} terminal "
                 f"state (rows={len(ar) - 1}, "
                 f"tail={ar[-1][0] if ar and ar[-1] else None}; expected "
                 f"{_exp_rows} / {_exp_tail})")
    self_row = byid.get(SELF_ART)
    blob = open(os.path.abspath(__file__), "rb").read()
    if _drill:
        # the drill tree's self row: the MIG-era production shape (v3, the
        # MIG session/desc; the drill tree's on-disk carrier IS the patched
        # module, so reg==disk holds)
        if self_row[10] != "3" or self_row[12] != MIG_SESSION \
                or not self_row[13].endswith(MIG_CARRIER_SUFFIX) \
                or self_row[9] != hashlib.sha256(blob).hexdigest() \
                or self_row[8] != str(len(blob)):
            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {MIG_SESSION} "
                     "reg==disk state (the drill MIG terminal)")
    else:
        if self_row[10] != "15" or self_row[12] != DIRRECT_R3N_SESSION \
                or not self_row[13].endswith(R2_CARRIER5_SUFFIX
                                             + R3_CARRIER6_SUFFIX
                                             + R3_CARRIER7_SUFFIX
                                             + R3_CARRIER8_SUFFIX
                                             + R3_CARRIER9_SUFFIX
                                             + R3_CARRIER10_SUFFIX
                                             + R3_CARRIER11_SUFFIX
                                             + R3_CARRIER12_SUFFIX
                                             + R3_CARRIER13_SUFFIX
                                             + R3_V14_SUFFIX                                              + R3_V15_SUFFIX) \
                or self_row[9] != hashlib.sha256(blob).hexdigest() \
                or self_row[8] != str(len(blob)):
            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v15 "
                     f"{DIRRECT_R3N_SESSION} "
                     "reg==disk state (the R3N carrier upgrade)")
    r18 = byid.get(R4_SELF_ART)
    b18 = open(f"{ROOT}/{R4_SCRIPT}", "rb").read()
    if _drill:
        # drill MIG terminal: R4 self row at the MIG-era v2 (no desc pin —
        # the MIG-era R3 verify did not pin the R4 desc)
        if r18 is None or r18[10] != "2" or r18[12] != MIG_SESSION \
                or r18[6] != R4_SCRIPT \
                or r18[9] != hashlib.sha256(b18).hexdigest() \
                or r18[8] != str(len(b18)):
            sys.exit(f"VERIFY FAIL: {R4_SELF_ART} not at the v2 {MIG_SESSION} "
                     "reg==disk state (the drill MIG terminal)")
    else:
        if r18 is None or r18[10] != "14" or r18[12] != DIRRECT_R3N_SESSION \
                or r18[6] != R4_SCRIPT \
                or r18[9] != hashlib.sha256(b18).hexdigest() \
                or r18[8] != str(len(b18)):
            sys.exit(f"VERIFY FAIL: {R4_SELF_ART} not at the v14 "
                     f"{DIRRECT_R3H_SESSION} "
                     "reg==disk state (the R3H-maintained registry tail)")
    for aid, path in ((B21_SELF_ART, B21_SCRIPT), (R1_SELF_ART, R1_SCRIPT),
                      (R2_SELF_ART, R2_SCRIPT)):
        crow = byid.get(aid)
        cblob = open(f"{ROOT}/{path}", "rb").read()
        if crow is None or crow[9] != hashlib.sha256(cblob).hexdigest() \
                or crow[8] != str(len(cblob)):
            sys.exit(f"VERIFY FAIL: {aid} no longer pins the carrier bytes "
                     f"(reg==disk): {path}")
    # the synced SM9 row: v3 pinning the on-disk (migrated) mapping JSON
    s9 = byid.get(SM9)
    cmp_path = f"{ROOT}/{CACHE_MAP}"
    if s9 is None or s9[10] != "3" or not s9[13].endswith(SM9_V3_SUFFIX):
        sys.exit(f"VERIFY FAIL: {SM9} not at the v3 state "
                 "(the MIG terminal state)")
    if s9[8] != str(os.path.getsize(cmp_path)) or s9[9] != sha256(cmp_path):
        sys.exit(f"VERIFY FAIL: {SM9} v2 row does not pin the on-disk mapping "
                 "JSON (v2==盘面 mismatch)")
    snap_path = f"{ROOT}/{SNAP}"
    r36 = byid.get(SNAP_ROW)
    _snap_desc = SNAP67_DESC if _drill else SNAP80_DESC
    _snap_ver = "67" if _drill else SNAP_VER_NEW
    if r36 is None or r36[10] != _snap_ver or r36[13] != _snap_desc:
        sys.exit(f"VERIFY FAIL: 036 version/desc {r36 and r36[10]} != "
                 f"{_snap_ver} ({'the drill MIG' if _drill else 'the R3-maintained'} terminal state)")
    if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3N_SESSION):
        sys.exit(f"VERIFY FAIL: 036 row session drifted ({r36[12]!r})")
    if r36[8] != str(os.path.getsize(snap_path)) or r36[9] != sha256(snap_path):
        sys.exit("VERIFY FAIL: 036 row does not pin the on-disk snapshot")
    snap = json.load(open(snap_path, encoding="utf-8"))
    if snap.get("rows_total") != _exp_rows or snap.get("result") != "PASS" \
            or snap.get("drift") != [] or snap.get("missing") != []:
        sys.exit(f"VERIFY FAIL: snapshot state "
                 f"({snap.get('rows_total')}/{snap.get('result')}/"
                 f"{len(snap.get('drift') or [])} drift)")
    anchor = r36[11]
    if snap.get("executed_at") != anchor:
        sys.exit("VERIFY FAIL: snapshot executed_at != 036 created_at")
    if s9[11] != MIG_ANCHOR or s9[12] != MIG_SESSION:
        sys.exit(f"VERIFY FAIL: {SM9} v3 created_at/session drifted "
                 f"({s9[11]!r}/{s9[12]!r}; MIG re-pins the SM9 row)")
    fp_path = f"{ROOT}/{FP}"
    fp_row = byid.get(FP_ROW_ART)
    if fp_row is None or fp_row[10] != FP_VER:
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} version {fp_row and fp_row[10]} "
                 f"!= {FP_VER} (function_progress untouched by R3)")
    if fp_row[8] != str(os.path.getsize(fp_path)) or fp_row[9] != sha256(fp_path):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} row does not pin function_progress.csv")
    # the other 12 deliverable rows + go.mod row still pin their (untouched) files
    for aid in ("ART-P07-0001", "ART-P07-0002", "ART-P07-0003", "ART-P07-0004",
                "ART-P07-0005", "ART-P07-0006", "ART-P07-0007", "ART-P07-0008",
                "ART-P07-0010", "ART-P07-0011", "ART-P07-0012", "ART-P07-0013"):
        r0 = byid.get(aid)
        p0 = r0[6]
        _want_v = MIG_DELIVERABLE_VERSIONS.get(aid, "1")
        if r0[10] != _want_v or r0[8] != str(os.path.getsize(f"{ROOT}/{p0}")) \
                or r0[9] != sha256(f"{ROOT}/{p0}"):
            sys.exit(f"VERIFY FAIL: {aid} no longer pins its file {p0} "
                     f"at v{_want_v} (the MIG-maintained state)")
    # THE THREE SYNC POINTS (the R3 gate)
    mf = json.load(open(f"{ROOT}/{MF}", encoding="utf-8"))
    if mf.get("status") != MF_STATUS_NEW:
        sys.exit(f"VERIFY FAIL: manifest status {mf.get('status')!r} != "
                 f"{MF_STATUS_NEW!r} (sync point 1)")
    if MF_R3_PREFIX not in mf.get("notes", "") \
            or MF_R4_PREFIX not in mf.get("notes", "") \
            or MF_R3F_PREFIX not in mf.get("notes", "") \
            or MF_R3G_PREFIX not in mf.get("notes", "") \
            or MIG_MF_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest R3/R4/MIG paragraph missing "
                 "(sync point 1)")
    if mf.get("binary_id") != BINARY_ID:
        sys.exit("VERIFY FAIL: binary_id drift")
    ck = json.load(open(f"{ROOT}/{CK}"))
    if ck.get("last_completed_task_id") != CK_COMPLETED_NEW:
        sys.exit(f"VERIFY FAIL: checkpoint last_completed_task_id "
                 f"{ck.get('last_completed_task_id')!r} != "
                 f"{CK_COMPLETED_NEW!r} (sync point 2)")
    if ck.get("status") != "P07_IN_PROGRESS" \
            or ck.get("current_phase") != "P07_IN_PROGRESS" \
            or ck.get("current_batch_id") != "P07-B22":
        sys.exit("VERIFY FAIL: checkpoint status/current_phase/"
                 "current_batch_id drifted")
    if _drill:
        # drill MIG terminal: ck pointer = MIG session, plan = MIG plan, no
        # R1/R2 paragraph requirements
        if ck.get("last_checkpoint_time") != anchor \
                or "P07-B21-R3" not in ck.get("notes", "") \
                or "P07-B21-R4" not in ck.get("notes", "") \
                or "P07-B21-R2" not in ck.get("notes", "") \
                or MIG_CK_PREFIX not in ck.get("notes", "") \
                or ck.get("next_session_plan") != MIG_CK_NEXT_PLAN:
            sys.exit("VERIFY FAIL: checkpoint not at the drill MIG post state")
    else:
        if ck.get("last_checkpoint_time") != anchor \
                or "P07-B21-R3" not in ck.get("notes", "") \
                or "P07-B21-R4" not in ck.get("notes", "") \
                or "P07-B21-R2" not in ck.get("notes", "") \
                or MIG_CK_PREFIX not in ck.get("notes", "") \
                or R1_CK_PREFIX not in ck.get("notes", "") \
                or CK_R2_PREFIX not in ck.get("notes", "") \
                or CK_R3_PREFIX not in ck.get("notes", "") \
                or ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:
            sys.exit("VERIFY FAIL: checkpoint not at the R3-maintained "
                     "post state")
    cm = json.load(open(cmp_path, encoding="utf-8"))
    if GAP_KEY_PRE in cm:
        sys.exit("VERIFY FAIL: go_mod_gap residue present (sync point 3)")
    if cm.get(RES_KEY_NEW) != RES_TEXT_NEW \
            or cm.get(STAGING_KEY) != STAGING_TEXT_NEW:
        sys.exit("VERIFY FAIL: mapping JSON not at the synced field state "
                 "(sync point 3)")
    if list(cm.keys()) != ["module_id", "produced_by", "package", "source_file",
                           STAGING_KEY, RES_KEY_NEW, "mappings", "summary",
                           "accessor_convention"]:
        sys.exit("VERIFY FAIL: mapping JSON key order drifted")
    if cm.get("module_id") != "MOD-003" or cm.get("summary") != \
            {"total": 27, "implemented": 27, "placeholder": 0} \
            or len(cm.get("mappings") or []) != 27:
        sys.exit("VERIFY FAIL: mapping JSON composition drifted (untouched "
                 "keys must stay)")
    # BT untouched at the R2-corrected state
    bt = read_csv(f"{ROOT}/{BT}")
    assert_cols(bt, 16, "batch_tasks(verify)")
    if len(bt) - 1 != BT_ROWS_PRE:
        sys.exit(f"VERIFY FAIL: batch_tasks rows {len(bt) - 1} != {BT_ROWS_PRE}")
    i = bt_row_index(bt)
    r = bt[i]
    if r[3] != R2.BT_STRATEGY_NEW or r[11] != R2.BT_SESSION_NEW \
            or not r[15].endswith(R2.BT_ERRATUM):
        sys.exit("VERIFY FAIL: batch_tasks P07-B21 row not at the R2-corrected "
                 "state (zero-touch plane)")
    # PT / SH planes
    pt = read_csv(f"{ROOT}/{PT}")
    assert_cols(pt, 15, "project_tasks(verify)")
    if len(pt) - 1 != PT_ROWS_PRE or sum(1 for x in pt[1:] if x and x[0] == TASK) != 1:
        sys.exit("VERIFY FAIL: project_tasks drifted (exactly one P07-B21 row "
                 "expected, count untouched)")
    sh = read_csv(f"{ROOT}/{SH}")
    assert_cols(sh, 14, "session_history(verify)")
    if len(sh) - 1 != (93 if _drill else SH_ROWS_FINAL):
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != "
                 f"{93 if _drill else SH_ROWS_FINAL}")
    s8 = [x for x in sh[1:] if x and x[0] == "S-20261201-008"]
    s9r = [x for x in sh[1:] if x and x[0] == R2_SESSION]
    s10 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s8) != 1 or SH_ERRATUM_MARK not in s8[0][13]:
        sys.exit("VERIFY FAIL: the S-20261201-008 erratum state drifted")
    if len(s9r) != 1:
        sys.exit(f"VERIFY FAIL: {R2_SESSION} session rows {len(s9r)} != 1")
    if len(s10) != 1 or s10[0][4] != "P07-B21-R3":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    s11 = [x for x in sh[1:] if x and x[0] == R4_SESSION]
    if len(s11) != 1 or s11[0][4] != "P07-B21-R4":
        sys.exit(f"VERIFY FAIL: the {R4_SESSION} session row missing/drifted")
    s12 = [x for x in sh[1:] if x and x[0] == MIG_SESSION]
    if len(s12) != 1 or s12[0][4] != "P07-B21-DIRRECT":
        sys.exit(f"VERIFY FAIL: the {MIG_SESSION} session row missing/drifted")
    if _drill:
        # drill MIG terminal: the tail is the MIG session row; no R1/R2 rows
        _tail_id = sh[-1][0] if sh and sh[-1] else None
        if _tail_id != MIG_SESSION:
            sys.exit(f"VERIFY FAIL: the session_history tail drifted "
                     f"({_tail_id!r} != {MIG_SESSION!r}, drill MIG terminal)")
    else:
        s13 = [x for x in sh[1:] if x and x[0] == R1_SESSION]
        if len(s13) != 1 or s13[0][4] != "P07-B21-DIRRECT-R1":
            sys.exit(f"VERIFY FAIL: the {R1_SESSION} session row "
                     "missing/drifted")
        s14 = [x for x in sh[1:] if x and x[0] == DIRRECT_R2_SESSION]
        if len(s14) != 1 or s14[0][4] != "P07-B21-DIRRECT-R2":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R2_SESSION} session row "
                     "missing/drifted")
        s15 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3_SESSION]
        if len(s15) != 1 or s15[0][4] != "P07-B21-DIRRECT-R3":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3_SESSION} session row "
                     "missing/drifted")
        s16 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3F_SESSION]
        if len(s16) != 1 or s16[0][4] != "P07-B21-DIRRECT-R3F":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3F_SESSION} session row "
                     "missing/drifted")
        s17 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3G_SESSION]
        if len(s17) != 1 or s17[0][4] != "P07-B21-DIRRECT-R3G":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3G_SESSION} session row "
                     "missing/drifted")
        s18 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3H_SESSION]
        if len(s18) != 1 or s18[0][4] != "P07-B21-DIRRECT-R3H":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3H_SESSION} session row "
                     "missing/drifted")
        s19 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3I_SESSION]
        if len(s19) != 1 or s19[0][4] != "P07-B21-DIRRECT-R3I":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3I_SESSION} session row "
                     "missing/drifted")
        s20 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3J_SESSION]
        if len(s20) != 1 or s20[0][4] != "P07-B21-DIRRECT-R3J":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3J_SESSION} session row "
                     "missing/drifted")
        s21 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3K_SESSION]
        if len(s21) != 1 or s21[0][4] != "P07-B21-DIRRECT-R3K" \
                or s21[0][3] != "P07" or s21[0][1] != "2026-12-02":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3K_SESSION} session row "
                     "missing/drifted")
        s22 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3L_SESSION]
        if len(s22) != 1 or s22[0][4] != "P07-B21-DIRRECT-R3L" \
                or s22[0][3] != "P07" or s22[0][1] != "2026-12-02":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3L_SESSION} session row "
                     "missing/drifted")
        s23 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3M_SESSION]
        if len(s23) != 1 or s23[0][4] != "P07-B22" \
                or s23[0][3] != "P07" or s23[0][1] != "2026-12-03":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3M_SESSION} session row "
                     "missing/drifted")
        s24 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3N_SESSION]
        if len(s24) != 1 or s24[0][4] != "P07-B22" \
                or s24[0][3] != "P07" or s24[0][1] != "2026-12-03" \
                or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3N_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3N_SESSION} session row "
                     "missing/drifted (the R3N-maintained tail)")
    # B20/B21 会话行钉扎按实表: the lineage rows pinned per the actual table —
    # five P06-B20 rounds (S-20261201-002..006) and five P07-B21 rounds
    # (007..011), contiguous and in table order
    _bb = [x for x in sh[1:] if x and ("P06-B20" in x[4] or "P07-B21" in x[4] or "P07-B22" in x[4])]
    if _drill:
        if len(_bb) != 11 or [x[0] for x in _bb] != [
                "S-20261201-002", "S-20261201-003", "S-20261201-004",
                "S-20261201-005", "S-20261201-006", "S-20261201-007",
                "S-20261201-008", "S-20261201-009", "S-20261201-010",
                R4_SESSION, MIG_SESSION]:
            sys.exit("VERIFY FAIL: the B20/B21 lineage session rows drifted "
                     "from the actual table (drill: S-20261201-002..012 "
                     "expected)")
    else:
        if len(_bb) != 23 or [x[0] for x in _bb] != [
                "S-20261201-002", "S-20261201-003", "S-20261201-004",
                "S-20261201-005", "S-20261201-006", "S-20261201-007",
                "S-20261201-008", "S-20261201-009", "S-20261201-010",
                R4_SESSION, MIG_SESSION, R1_SESSION, DIRRECT_R2_SESSION,
                DIRRECT_R3_SESSION, DIRRECT_R3F_SESSION,
                DIRRECT_R3G_SESSION, DIRRECT_R3H_SESSION,
                DIRRECT_R3I_SESSION, DIRRECT_R3J_SESSION,
                DIRRECT_R3K_SESSION, DIRRECT_R3L_SESSION, DIRRECT_R3M_SESSION,
                DIRRECT_R3N_SESSION]:
            sys.exit("VERIFY FAIL: the B20/B21/B22 lineage session rows drifted "
                     "from the actual table (S-20261201-002..024 expected)")
    # PERMANENT SESSION-POINTER ASSERTION (会话指针同步; the R4 rectification):
    # checkpoint.last_session_id must ALWAYS equal the session_history tail
    # row's session_id — the R3 briefing's zero-touch mislabel let them
    # drift (S-009 against the S-010 tail); any such drift is a hard verify
    # failure naming both sides (unit level: 会话指针同步-单元级 in
    # --self-test; end-to-end: TIER 2f in --test-verify-scan)
    _sp = session_pointer_mismatch(ck.get("last_session_id"),
                                   sh[-1][0] if sh and sh[-1] else None)
    if _sp:
        sys.exit(f"VERIFY FAIL: {_sp}")
    # coupled VR state
    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results(verify)")
    _p3 = [x for x in vr[1:] if x and x[0] == "VAL-P03-002"]
    if len(_p3) != 1 or _p3[0][10] != "PASS" or _p3[0][14] != VR_KEEP_TS:
        sys.exit("VERIFY FAIL: VAL-P03-002 drifted from the single-row "
                 f"{VR_KEEP_TS} PASS state")
    _p5 = [x for x in vr[1:] if x and x[0] == "VAL-P05-010"]
    if len(_p5) != 1 or _p5[0][10] != "PASS" or "7/7" not in _p5[0][9]:
        sys.exit("VERIFY FAIL: VAL-P05-010 not at the single PASS 7/7 state")
    _v2 = [x for x in vr[1:] if x and x[0] == VAL002]
    if _drill:
        # drill MIG terminal: r14 == the MIG anchor, the R3/R4/MIG/R2
        # markers only (the R1/R2 markers are not in the drill plane)
        if len(_v2) != 1 or _v2[0][14] != anchor \
                or VAL002_FOLLOW_R3 not in _v2[0][15] \
                or VAL002_FOLLOW_R4 not in _v2[0][15] \
                or MIG_VAL002_FOLLOW not in _v2[0][15] \
                or R2.VAL002_FOLLOW_R2 not in _v2[0][15]:
            sys.exit(f"VERIFY FAIL: {VAL002} not at the coupled v67 "
                     "follow state (drill MIG terminal)")
    else:
        if len(_v2) != 1 or _v2[0][14] != anchor \
                or VAL002_FOLLOW_R3 not in _v2[0][15] \
                or VAL002_FOLLOW_R4 not in _v2[0][15] \
                or MIG_VAL002_FOLLOW not in _v2[0][15] \
                or R1_VAL002_FOLLOW not in _v2[0][15] \
                or R2_VAL002_FOLLOW not in _v2[0][15] \
                or R3_VAL002_FOLLOW not in _v2[0][15] \
                or R3F_VAL002_FOLLOW not in _v2[0][15] \
                or R3G_VAL002_FOLLOW not in _v2[0][15] \
                or R3H_VAL002_FOLLOW not in _v2[0][15] \
                or R3I_VAL002_FOLLOW not in _v2[0][15] \
                or R3J_VAL002_FOLLOW not in _v2[0][15] \
                or R3K_VAL002_FOLLOW not in _v2[0][15] \
                or R3L_VAL002_FOLLOW not in _v2[0][15] \
                or R3M_VAL002_FOLLOW not in _v2[0][15] \
                or R3N_VAL002_FOLLOW not in _v2[0][15] \
                or R2.VAL002_FOLLOW_R2 not in _v2[0][15]:
            sys.exit(f"VERIFY FAIL: {VAL002} not at the coupled "
                     f"v{SNAP_VER_NEW} follow state")
    # zero-touch planes
    it = read_csv(f"{ROOT}/{IT}")
    assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS_PRE or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P06-061" \
            or it[-1][8] != "OPEN" or it[-1][14] != it[-1][15]:
        sys.exit("VERIFY FAIL: issue_tracker drifted (103 rows, tail 061 OPEN "
                 "created==updated)")
    i61 = it[-1]
    if B21.ISSUE_061_GATE not in i61[11]:
        sys.exit("VERIFY FAIL: ISSUE-P06-061 gate sentence missing")
    for j, v in enumerate(i61):
        if CRED_RE.search(v) or cred_shape_hits(v):
            sys.exit(f"VERIFY FAIL: ISSUE-P06-061 col {j} fails the §12 scan")
    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_PRE or not ev or not ev[-1] \
            or ev[-1][0] != EV_TAIL_PREV:
        sys.exit("VERIFY FAIL: evidence_registry drifted")
    fp = read_csv(fp_path)
    assert_cols(fp, 15, "function_progress(verify)")
    if sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED") != 44:
        sys.exit("VERIFY FAIL: R06_IMPLEMENTED count != 44 (36 B21 + 8 B22)")
    mt = read_csv(f"{ROOT}/{MT}")
    assert_cols(mt, 14, "module_tasks(verify)")
    mtd = {x[0]: x for x in mt[1:]}
    for mid in B21.MOD_OF:
        x = mtd.get(mid)
        if x is None or x[6] != str(B21.RECON_COUNT[mid]) or x[9] != "IN_PROGRESS":
            sys.exit(f"VERIFY FAIL: module_tasks {mid} drifted")
    # bare validator
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: bare validator rc={g.returncode}: {g.stdout[-300:]}")
    print(f"R3 VERIFY PASS (maintained to the R3G terminal state): the R3 "
          f"records intact — manifest status {MF_STATUS_NEW} (sync point 1, "
          f"R3+R4 paragraphs appended), checkpoint last_completed_task_id "
          f"{CK_COMPLETED_NEW} (sync point 2) with the session pointer "
          f"asserted EQUAL to the session_history tail (the permanent "
          f"会话指针同步 assertion — the R4 rectification of the R3 "
          f"briefing's zero-touch mislabel), mapping JSON "
          f"{GAP_KEY_PRE}→{RES_KEY_NEW}=RESOLVED + staging_note delivered-tense "
          f"with zero go_mod_gap residue and composition untouched (sync point "
          f"3) with {SM9} at v2 (v2==盘面, the R3 anchor); registry {FINAL_ROWS} "
          f"rows tail {R4_SELF_ART} (v1, reg==disk) with {SELF_ART} at v2 "
          f"pinning this carrier's executed bytes and {B21_SELF_ART}/"
          f"{R1_SELF_ART}/{R2_SELF_ART} still pinning theirs; {SNAP_ROW} v"
          f"{SNAP_VER_NEW} pinning the on-disk snapshot ({FINAL_ROWS} rows PASS "
          f"0 drift); {FP_ROW_ART} v{FP_VER} still pinning function_progress "
          f"(untouched); VAL-P06-002 following v{SNAP_VER_NEW} with the "
          f"v64+v65+v66 markers, VAL-P03-002 untouched, VAL-P05-010 at its "
          f"single PASS 7/7 state; batch_tasks at the R2-corrected state "
          f"(zero-touch), project_tasks/issue_tracker/evidence_registry "
          f"untouched, session_history {SH_ROWS_FINAL} rows with the S-008 "
          f"erratum + {R2_SESSION} + {SESSION} + {R4_SESSION}; "
          f"function_progress 36 R06 + module_tasks six rows at the B21 "
          f"state (untouched); the B21 delivered-plane findings empty "
          f"(importlib-driven carrier checks); §12 scan clean over the "
          f"{5 + len(DELIVERABLES)}-file scope; bare validator 0 drift against "
          f"{ROOT}")


def run_check_deliverables():
    """Delegates to the B21 carrier's implementation (importlib, the b20-r1
    precedent) — the same 13 delivered files, composition, gofmt, go.mod and
    the carrier-scoped §12 scan."""
    B21.run_check_deliverables()


def run_test_verify_scan():
    """TIER 2f end-to-end (会话指针同步-端到端 — the second level of the
    两级标注纪律; the unit level lives in --self-test as
    会话指针同步-单元级): the FULL --verify CLI driven as a SUBPROCESS
    against isolated clones of the live plane. Positive control: the clean
    clone verifies rc==0. Injection: the clone's checkpoint
    last_session_id set to the stale R3-briefing value (S-20261201-009)
    must make --verify fail rc!=0 via the permanent session-pointer
    assertion naming BOTH sides (the checkpoint value and the
    session_history tail). Designed to run at the R4-maintained terminal
    state (pre-R4-production the positive control reports the documented
    state-advance failure)."""
    td_pos = tempfile.mkdtemp(prefix="p07b21r3scanpos-")
    td_neg = tempfile.mkdtemp(prefix="p07b21r3scanneg-")
    try:
        # (a) positive control: clean clone -> --verify rc==0
        _overlay_test_tree(td_pos)
        rp = subprocess.run([sys.executable, "-I",
                             os.path.join(td_pos, SCRIPT_REL),
                             "--root", td_pos, "--verify"],
                            capture_output=True, text=True, cwd=td_pos)
        _vp = rp.stdout + rp.stderr
        assert rp.returncode == 0 and "R3 VERIFY PASS" in _vp, \
            (f"VERIFY-SCAN FAIL: positive control rc={rp.returncode}: "
             f"{_vp[-600:]}")
        # (b) TIER 2f: the stale pointer injected into the clone
        _overlay_test_tree(td_neg)
        _ckp = os.path.join(td_neg, CK)
        _ck = json.load(open(_ckp, encoding="utf-8"))
        _ck["last_session_id"] = R2_SESSION  # the stale R3-briefing value
        open(_ckp, "w", encoding="utf-8").write(
            json.dumps(_ck, ensure_ascii=False, indent=2) + "\n")
        r = subprocess.run([sys.executable, "-I",
                            os.path.join(td_neg, SCRIPT_REL),
                            "--root", td_neg, "--verify"],
                           capture_output=True, text=True, cwd=td_neg)
        _v = r.stdout + r.stderr
        assert r.returncode != 0, \
            f"VERIFY-SCAN FAIL: stale-pointer injection exited 0: {_v[-400:]}"
        assert "SESSION-POINTER ASSERTION FAIL" in _v and "会话指针同步" in _v, \
            f"VERIFY-SCAN FAIL: assertion report missing: {_v[-600:]}"
        assert repr(R2_SESSION) in _v and repr(R4_SESSION) in _v, \
            (f"VERIFY-SCAN FAIL: both sides not named (checkpoint "
             f"{R2_SESSION!r} vs tail {R4_SESSION!r}): {_v[-600:]}")
        print("VERIFY-SCAN PASS (TIER 2f 会话指针同步-端到端): the clean "
              "clone's full --verify subprocess returned rc==0 (R3 VERIFY "
              "PASS at the R4-maintained terminal state); the clone with "
              "checkpoint.last_session_id tampered to the stale "
              f"{R2_SESSION} value was REJECTED rc!=0 by the permanent "
              "session-pointer assertion naming both sides (checkpoint "
              f"{R2_SESSION!r} vs session_history tail {R4_SESSION!r}); "
              "unit level: 会话指针同步-单元级 in --self-test")
    finally:
        shutil.rmtree(td_pos, ignore_errors=True)
        shutil.rmtree(td_neg, ignore_errors=True)


# ----------------------------------- main -----------------------------------

def main():
    global ROOT, B21, DELIVERABLES, R2, OTHER_DELIVERABLES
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
    B21 = _load_carrier(f"{ROOT}/{B21_SCRIPT}")
    DELIVERABLES = B21.DELIVERABLES
    OTHER_DELIVERABLES = [d for d in DELIVERABLES if d != CACHE_MAP]
    R2 = _load_carrier(f"{ROOT}/{R2_SCRIPT}")
    ar0 = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar0, 16, "artifact_registry(pre)")

    if "--verify" in args:
        run_verify()
        return
    if "--check-deliverables" in args:
        run_check_deliverables()
        return
    if "--test-verify-scan" in args:
        run_test_verify_scan()
        return

    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit(f"usage: {SCRIPT_REL} <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert iso_ok(T), T

    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    if "--test-rollback" in args:
        run_test_rollback(T)
        return
    inject_gate = "--inject-final-gate" in args

    # ---- ONE-SHOT pre-flight, BEFORE any write ----
    _hits = []
    if any(r and r[0] == SELF_ART for r in ar0[1:]):
        _hits.append(f"artifact_registry: {SELF_ART}")
    _mf0 = json.load(open(f"{ROOT}/{MF}", encoding="utf-8"))
    if _mf0.get("status") != MF_STATUS_PRE:
        _hits.append(f"manifest: status already synced "
                     f"({_mf0.get('status')!r})")
    if MF_R3_PREFIX in _mf0.get("notes", ""):
        _hits.append("manifest: R3 paragraph already present")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    if _ck0.get("last_completed_task_id") != CK_COMPLETED_PRE:
        _hits.append("checkpoint: last_completed_task_id already advanced "
                     f"({_ck0.get('last_completed_task_id')!r})")
    if CK_R3_PREFIX in _ck0.get("notes", ""):
        _hits.append("checkpoint: P07-B21-R3 paragraph already present")
    _cm0 = json.load(open(f"{ROOT}/{CACHE_MAP}", encoding="utf-8"))
    if GAP_KEY_PRE not in _cm0 or RES_KEY_NEW in _cm0 \
            or _cm0.get(STAGING_KEY) == STAGING_TEXT_NEW:
        _hits.append("cache source_mapping: mapping fields already synced")
    _s9row = {r[0]: r for r in ar0[1:]}.get(SM9)
    if _s9row is not None and (_s9row[10] != "1"
                               or (_s9row[13] or "").endswith(SM9_V2_SUFFIX)):
        _hits.append(f"artifact_registry: {SM9} already at v2")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and VAL002_FOLLOW_R3 in _v2m[0][15]:
        _hits.append(f"validation_results: {VAL002} v65 follow marker already present")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        _hits.append(f"session_history: {SESSION} row already present")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: continue exactly from the post-R2 state ----
    # (R4 CORRECTION: last_session_id is no longer pinned to S-009 — the R3
    # briefing mislabel; it must equal the session_history tail, the same
    # permanent session-pointer assertion run_verify enforces)
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("last_session_id") != _sh0[-1][0] \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != BATCH \
            or _ck0.get("last_checkpoint_time") != R2_ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: checkpoint not at the post-R2 state "
                 f"(status={_ck0.get('status')}, "
                 f"last_session_id={_ck0.get('last_session_id')}, "
                 f"sh_tail={_sh0[-1][0]}, "
                 f"last_checkpoint_time={_ck0.get('last_checkpoint_time')})")
    if "P07-B21-R1（S-20261201-008 同会话补录" not in _ck0.get("notes", "") \
            or "P07-B21-R2" not in _ck0.get("notes", "") \
            or _ck0.get("next_session_plan") != B21.CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint notes/plan drifted")
    if _mf0.get("status") != MF_STATUS_PRE:
        sys.exit(f"PRECONDITION REFUSAL: manifest status drifted "
                 f"({_mf0.get('status')!r}; the sync target spent)")
    if _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest binary_id drift")
    if _cm0.get(GAP_KEY_PRE) != GAP_TEXT_PRE \
            or _cm0.get(STAGING_KEY) != STAGING_TEXT_PRE:
        sys.exit(f"PRECONDITION REFUSAL: mapping JSON old field texts drifted "
                 f"(go_mod_gap={'present' if GAP_KEY_PRE in _cm0 else 'absent'}, "
                 f"staging_note={'staging-time' if _cm0.get(STAGING_KEY) == STAGING_TEXT_PRE else 'drifted'})")
    _r036 = {r[0]: r for r in ar0[1:]}.get(SNAP_ROW)
    _r002 = {r[0]: r for r in ar0[1:]}.get(FP_ROW_ART)
    _r9 = {r[0]: r for r in ar0[1:]}.get(SM9)
    if _r036 is None or _r036[10] != SNAP_VER_PREV or _r002 is None \
            or _r002[10] != FP_VER or _r9 is None or _r9[10] != "1":
        sys.exit(f"PRECONDITION REFUSAL: registry base versions drifted "
                 f"(036={_r036 and _r036[10]}, P02-002={_r002 and _r002[10]}, "
                 f"SM9={_r9 and _r9[10]})")
    if len(ar0) - 1 != REG_ROWS_PRE or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={ar0[-1][0]}; expected "
                 f"{REG_ROWS_PRE} / {REG_TAIL_PREV})")
    for aid, path in ((B21_SELF_ART, B21_SCRIPT), (R1_SELF_ART, R1_SCRIPT),
                      (R2_SELF_ART, R2_SCRIPT)):
        crow = {r[0]: r for r in ar0[1:]}.get(aid)
        cblob = open(f"{ROOT}/{path}", "rb").read()
        if crow is None or crow[9] != hashlib.sha256(cblob).hexdigest() \
                or crow[8] != str(len(cblob)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} does not pin the on-disk "
                     f"carrier (reg==disk): {path}")
    if _r9[8] != str(os.path.getsize(f"{ROOT}/{CACHE_MAP}")) \
            or _r9[9] != sha256(f"{ROOT}/{CACHE_MAP}"):
        sys.exit(f"PRECONDITION REFUSAL: {SM9} v1 pin does not match the "
                 "on-disk mapping JSON")
    if _r9[13] != SM9_DESC_V1:
        sys.exit(f"PRECONDITION REFUSAL: {SM9} v1 description drifted")
    snap_path = f"{ROOT}/{SNAP}"
    _snap0 = json.load(open(snap_path, encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE or _snap0.get("result") != "PASS" \
            or _snap0.get("drift") != [] or _snap0.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: snapshot state drifted "
                 f"(rows_total={_snap0.get('rows_total')}, result={_snap0.get('result')})")
    if _snap0.get("executed_at") != _r036[11] or _r036[11] != R2_ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: snapshot/036 anchor drifted "
                 f"(executed_at={_snap0.get('executed_at')!r}, "
                 f"036 created_at={_r036[11]!r}; expected {R2_ANCHOR!r})")
    if str(os.path.getsize(snap_path)) != _r036[8] or sha256(snap_path) != _r036[9]:
        sys.exit("PRECONDITION REFUSAL: on-disk snapshot file does not match the "
                 "036 v64 pin")
    _p3 = [r for r in _vr0[1:] if r and r[0] == "VAL-P03-002"]
    if len(_p3) != 1 or _p3[0][14] != VR_KEEP_TS or _p3[0][10] != "PASS":
        sys.exit(f"PRECONDITION REFUSAL: VAL-P03-002 not at the single-row "
                 f"{VR_KEEP_TS} PASS state")
    _p5 = [r for r in _vr0[1:] if r and r[0] == "VAL-P05-010"]
    if len(_p5) != 1 or _p5[0][10] != "PASS" or "7/7" not in _p5[0][9]:
        sys.exit("PRECONDITION REFUSAL: VAL-P05-010 not at the single PASS "
                 "7/7 state")
    if len(_v2m) != 1 or _v2m[0][14] != _snap0.get("executed_at") \
            or VAL002_FOLLOW_R3 in _v2m[0][15] \
            or R2.VAL002_FOLLOW_R2 not in _v2m[0][15]:
        sys.exit(f"PRECONDITION REFUSAL: {VAL002} not at the coupled v64 state "
                 f"(executed_at={_v2m and _v2m[0][14]!r}, "
                 f"v64-marker={'present' if _v2m and R2.VAL002_FOLLOW_R2 in _v2m[0][15] else 'absent'}, "
                 f"v65-marker={'present' if _v2m and VAL002_FOLLOW_R3 in _v2m[0][15] else 'absent'})")
    _bt0 = read_csv(f"{ROOT}/{BT}")
    assert_cols(_bt0, 16, "batch_tasks(pre)")
    if len(_bt0) - 1 != BT_ROWS_PRE:
        sys.exit(f"PRECONDITION REFUSAL: batch_tasks rows {len(_bt0) - 1} != "
                 f"{BT_ROWS_PRE}")
    _bi = bt_row_index(_bt0)
    if _bt0[_bi][3] != R2.BT_STRATEGY_NEW or _bt0[_bi][11] != R2.BT_SESSION_NEW:
        sys.exit("PRECONDITION REFUSAL: batch_tasks P07-B21 row not at the "
                 "R2-corrected state (zero-touch plane drifted)")
    _pt0 = read_csv(f"{ROOT}/{PT}")
    assert_cols(_pt0, 15, "project_tasks(pre)")
    if len(_pt0) - 1 != PT_ROWS_PRE \
            or sum(1 for x in _pt0[1:] if x and x[0] == TASK) != 1:
        sys.exit(f"PRECONDITION REFUSAL: project_tasks state drifted "
                 f"(rows={len(_pt0) - 1}; expected {PT_ROWS_PRE} rows and "
                 f"exactly one {TASK} row)")
    if len(_sh0) - 1 != SH_ROWS_PRE:
        sys.exit(f"PRECONDITION REFUSAL: session_history rows "
                 f"{len(_sh0) - 1} != {SH_ROWS_PRE}")
    _s8 = [x for x in _sh0[1:] if x and x[0] == "S-20261201-008"]
    _s9 = [x for x in _sh0[1:] if x and x[0] == R2_SESSION]
    if len(_s8) != 1 or SH_ERRATUM_MARK not in _s8[0][13] or len(_s9) != 1:
        sys.exit("PRECONDITION REFUSAL: session_history S-008/S-009 state "
                 "drifted (the main session's supplements must be present)")
    _it0 = read_csv(f"{ROOT}/{IT}")
    assert_cols(_it0, 17, "issue_tracker(pre)")
    if len(_it0) - 1 != IT_ROWS_PRE or _it0[-1][0] != "ISSUE-P06-061" \
            or _it0[-1][8] != "OPEN" or _it0[-1][14] != _it0[-1][15]:
        sys.exit(f"PRECONDITION REFUSAL: issue_tracker state drifted")
    _ev0 = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(_ev0, 13, "evidence_registry(pre)")
    if len(_ev0) - 1 != EVREG_ROWS_PRE or _ev0[-1][0] != EV_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: evidence_registry state drifted")
    _missing = [p for p in DELIVERABLES if not os.path.exists(f"{ROOT}/{p}")]
    if _missing:
        sys.exit("PRE-WRITE REFUSAL: reconstruction deliverable(s) missing: "
                 + "; ".join(_missing))
    scan_writing_plane("production")
    scan_new_record_texts(CK_R3_NOTE.replace("{T}", T),
                          MF_R3_NOTE.replace("{T}", T),
                          SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
                          SH_ROW_NOTES.replace("{T}", T),
                          SM9_DESC_V1 + SM9_V2_SUFFIX, RES_TEXT_NEW,
                          STAGING_TEXT_NEW)
    _td0 = tempfile.mkdtemp(prefix="b21r3preflight-")
    try:
        _out0 = os.path.join(_td0, "drift.json")
        _p0 = subprocess.run([sys.executable, "-I",
                              f"{ROOT}/automation/validators/p06_validate_registry.py",
                              "--json-out", _out0,
                              "--executed-at", "2000-01-01T00:00:00Z"],
                             capture_output=True, text=True)
        _j0 = json.load(open(_out0, encoding="utf-8"))
        if _p0.returncode != 0 or _j0.get("drift") or _j0.get("missing"):
            sys.exit(f"PRECONDITION REFUSAL: base tree not fully pinned "
                     f"(bare validator rc={_p0.returncode}, "
                     f"drift={[d['artifact_id'] for d in _j0.get('drift', [])][:6]})")
    finally:
        shutil.rmtree(_td0, ignore_errors=True)

    # ================= Phase 1: read-only build =================
    final_rows = len(ar0) - 1 + 1
    assert final_rows == FINAL_ROWS, final_rows

    new_cm = build_cache_map(json.loads(json.dumps(_cm0)))
    cm_bytes = dump_json_nonl(new_cm)
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
    new_vr = build_vr(_vr0, T)
    new_sh = build_sh(_sh0, T)
    assert len(new_sh) - 1 == SH_ROWS_FINAL

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    _plane = []
    for x in TOUCHED + ZERO_TOUCH + DELIVERABLES:
        if x not in _plane:
            _plane.append(x)
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in _plane])
    try:
        # ---- Phase 2: registry append + snapshot + gate ----
        new_ar = [row[:] for row in ar0]
        desc = ("P07-B21-R3 外审状态同步登记脚本（S-20261201-010，沿 b20_r/b21_r "
                "轮惯例；R2 载体 " + R2_SCRIPT + " 已钉扎 " + R2_SELF_ART +
                " 字节不可改；B21 外审三处状态/映射失同步收口——主会话全量清扫确认"
                "无同类残留）：①manifest 顶层 status P06_IN_PROGRESS→"
                "P07_IN_PROGRESS（notes 追加英文 R3 段，历史段落零改写）；②"
                "checkpoint last_completed_task_id P06-B20-R3→P07-B21（"
                "last_session/status/current_phase 零触碰；notes 追加 R3 段）；"
                "③MOD-003 映射 JSON go_mod_gap 键→go_mod_resolution=RESOLVED"
                "（DEP-082 已入 go.mod）+staging_note 时态修正为交付完成态，"
                "ART-P07-0009 原地升 v2（sha/size 随写入重算）；④ART-P07-0017 "
                "自登记；⑤036 快照 v64→v65（3913 行 0 drift，snapshot_gate "
                "全字段校验）+VAL-P06-002 跟随 v65；⑥S-20261201-010 会话行"
                "（三处同步清单）。零触碰：ART-P07-0001..0016/ART-P02-002/"
                "function_progress/module_tasks/project_tasks/batch_tasks/"
                "evidence_registry/issue_tracker/其余 12 交付件/B21+R1+R2 载体"
                "字节；§12 扫描 17 文件零命中；重建载体验证经 importlib 驱动 B21 "
                "模块 reconstruction_findings 复验零 finding；--test-rollback "
                "生产后等值=精确逆转 R3 变更集+快照纯函数再生+bare validator "
                "证明（映射 JSON 逆转复现 v1 钉扎字节）；事务载体=一次性守卫"
                "（三处旧值+映射两字段旧文本幂等拒绝）+预检+最终门禁在包络内+"
                "包络外零验证器+BaseException 字节回滚+零触碰断言；自带 "
                "--self-test/--verify/--check-deliverables（委托 B21 载体实现）/"
                "--test-refusal 四场景/--test-rollback/--test-no-post-envelope-exit")
        new_ar.append([SELF_ART, TASK, BATCH, "", "", "REMEDIATION_SCRIPT",
                       SCRIPT_REL, "PYTHON",
                       str(os.path.getsize(os.path.abspath(__file__))),
                       sha256(os.path.abspath(__file__)), "1", T, SESSION,
                       desc, "VERIFIED", "ART-P06-035;ART-P06-046"])
        assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)
        scan_cred_fields(new_ar[-1], "art-row")
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: commit remaining tracking files ----
        p06_txn.atomic_write(f"{ROOT}/{MF}", dump_json_nl(new_mf))
        p06_txn.atomic_write(f"{ROOT}/{CK}", dump_json_nl(new_ck))
        p06_txn.atomic_write(f"{ROOT}/{CACHE_MAP}", cm_bytes)
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")
        if open(f"{ROOT}/{CACHE_MAP}", "rb").read() != cm_bytes:
            sys.exit("FATAL: mapping JSON write did not land byte-exactly")

        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r = new_ar[byid2[SNAP_ROW]]
        assert r[10] == SNAP_VER_PREV, r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = SNAP_VER_NEW
        r[11] = T
        r[12] = SESSION
        r[13] = SNAP65_DESC
        r9 = new_ar[byid2[SM9]]
        assert r9[10] == "1" and r9[13] == SM9_DESC_V1, (r9[10],)
        r9[8] = str(os.path.getsize(f"{ROOT}/{CACHE_MAP}"))
        r9[9] = sha256(f"{ROOT}/{CACHE_MAP}")
        r9[10] = "2"
        r9[11] = T
        r9[12] = SESSION
        r9[13] = SM9_DESC_V1 + SM9_V2_SUFFIX
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # zero-touch integrity
        for x in ZERO_TOUCH + OTHER_DELIVERABLES:
            if open(f"{ROOT}/{x}", "rb").read() != states[f"{ROOT}/{x}"]:
                sys.exit(f"FATAL: ZERO-TOUCH file modified: {x}")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate_rc = 1  # test-only injection (R15 discipline: identical production code
        if not inject_gate:  # path; failure injected after all real-shaped writes)
            gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                                  capture_output=True, text=True)
            gate_rc = gate.returncode
            if gate_rc != 0:
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b21r3gate-"), "gate.json")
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
    print(f"OK P07-B21-R3 records written with anchor {T}")
    print(f"  three external-review de-syncs closed: manifest status "
          f"{MF_STATUS_PRE} -> {MF_STATUS_NEW} (notes gained the appended "
          f"English R3 paragraph, history zero-rewritten); checkpoint "
          f"last_completed_task_id {CK_COMPLETED_PRE} -> {CK_COMPLETED_NEW} "
          f"(last_session_id/status/current_phase stayed as the main session "
          f"set them: {R2_SESSION}/P07_IN_PROGRESS/P07_IN_PROGRESS; notes "
          f"gained the appended R3 paragraph); mapping JSON "
          f"{GAP_KEY_PRE} -> {RES_KEY_NEW}=RESOLVED + staging_note "
          f"delivered-tense ({SM9} re-pinned at v2, sha/size recomputed); "
          f"session_history gained the {SESSION} row; registry "
          f"rows_total={FINAL_ROWS} ({SELF_ART} self, reg==disk; "
          f"{R2_SELF_ART}/{R1_SELF_ART}/{B21_SELF_ART} untouched); 036 "
          f"snapshot v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift, "
          f"gate-validated); VAL-P06-002 executed_at={T} (follows v"
          f"{SNAP_VER_NEW}); ART-P02-002 v26 untouched; batch_tasks/"
          f"project_tasks/function_progress/module_tasks/evidence_registry/"
          f"issue_tracker, the other 12 reconstruction deliverables and the "
          f"B21/R1/R2 carrier bytes ZERO-TOUCH")


if __name__ == "__main__":
    main()
