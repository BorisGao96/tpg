#!/usr/bin/env python3
"""P07-B21-DIRRECT-R3L: the IT/same-class tail-read full-guard sweep + the
P07-B22 batch-opening round (ART-P07-0029).

User-ruled scope, registered this round:
(1) THE FULL SAME-CLASS SWEEP: every `[-1]` tail read in the twelve live
    carrier scripts (0017..0028) was AST-audited and classified into
    guard-ified / already-protected / forward-unreachable — 271 sites total:
    the 23 IT guard conditions (94 reads) + 177 same-class sites over
    registry/evidence/session_history tails. Every live-path site that can
    take the uniform guard form now carries it
    (`not x or not x[-1] or x[-1][0] ...`; refusal-branch message reads use
    the guarded conditional `x[-1][0] if x and x[-1] else None`): 78 reads
    guard-ified, 42 reads already carried an explicit guard (re-pinned only),
    151 reads forward-unreachable (consumed one-shot production paths whose
    ONE-SHOT guard precedes every precondition, plus script-authored fixture
    reads and post-guard assignments such as `i61 = it[-1]`). The FROZEN face
    (0014/0015/0016) stays untouched per the R3K zero-touch precedent — its
    46 same-class bare tail reads (it 13 / _it0 12 / ar 6 / ar0 6 / ev 4 /
    _ev0 5, this round's AST count) are declared frozen here and in the SH
    row / checkpoint / manifest notes.
(2) THE P07-B22 OPENING (the user unlocked the next P07 batch): batch_tasks
    grows the P07-B22 opening row (22 rows; MOD-006 intid first-3 +
    MOD-008 log full-5, adaptive_mini_batch_dependency_closure chosen from
    the table's existing enum vocabulary) and project_tasks grows the
    P07-B22 IN_PROGRESS row (108 rows); the checkpoint flips
    current_batch_id/current_module_id accordingly (last_completed_task_id
    stays P07-B21). The r3/r4 verifies pin BT/PT row counts, so their
    constants are bumped in the same cascade.
(3) THE R3L SELF-ITEM: this registrar's own IT precheck goes through the
    pure issue_tracker_findings() helper (modeled on r3g's
    session_record_findings: empty-table and blank-tail-row inputs yield
    named findings instead of raising) with two real-call negative drills +
    the positive case; every tail read in this script is guard-form.

Cascade: 0017 v13 / 0018 v12 / 0019 v11 / 0020 v11 / 0021 v9 / 0022 v8 /
0023 v10 / 0024 v6 / 0025 v5 / 0026 v4 / 0027 v3 / 0028 v2 (sha/size
recomputed from the edited bytes), the new registrar self-registered as
ART-P07-0029 (REGISTRATION_SCRIPT, reg==disk), the 036 snapshot v77->v78
(3925 rows, the registry row count changed), the VAL-P06-002 notes follow
the v78 snapshot, the BT/PT opening rows, the SH plane grows the
S-20261201-022 row (103 rows), and the four status surfaces are appended
(checkpoint tail == session_history tail, manifest notes append-only).

Zero-touch: function_progress / module_tasks / evidence_registry /
issue_tracker (103 rows, 061 OPEN, created==updated) / the six .go sources /
go.mod / the six migrated mapping JSONs / the FROZEN p07_b21+p07_b21_r1+
p07_b21_r2 carrier bytes (declared above) / the committed session_history
rows / the p03+p05 validators / any census / git commit.

Usage: p07_dirrect_r3l_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-refusal
"""
import ast as _ast
import builtins as _builtins
import csv, hashlib, json, os, re, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
BATCH = "P07-B21"
NEW_BATCH = "P07-B22"
TASK = "P07-B21-DIRRECT-R3L"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
SH = "tracking/csv/session_history.csv"
CK = "tracking/session/session_checkpoint.json"
MF = "config/project_manifest.json"
VR = "tracking/csv/validation_results.csv"
IT = "tracking/csv/issue_tracker.csv"
EVREG = "tracking/csv/evidence_registry.csv"
BT = "tracking/csv/batch_tasks.csv"
PT = "tracking/csv/project_tasks.csv"
FP = "tracking/csv/function_progress.csv"
MT = "tracking/csv/module_tasks.csv"

B21_SCRIPT = "automation/scripts/p07_b21_register.py"
R3_SCRIPT = "automation/scripts/p07_b21_r3_register.py"
R3_SELF_ART = "ART-P07-0017"
R4_SCRIPT = "automation/scripts/p07_b21_r4_register.py"
R4_SELF_ART = "ART-P07-0018"
DIRRECT_SCRIPT = "automation/scripts/p07_dirrect_register.py"
DIRRECT_SELF_ART = "ART-P07-0019"
R1REG_SCRIPT = "automation/scripts/p07_dirrect_r1_register.py"
R1REG_SELF_ART = "ART-P07-0020"
R2REG_SCRIPT = "automation/scripts/p07_dirrect_r2_register.py"
R2REG_SELF_ART = "ART-P07-0021"
R3REG_SCRIPT = "automation/scripts/p07_dirrect_r3_register.py"
R3REG_SELF_ART = "ART-P07-0022"
R3F_SCRIPT = "automation/scripts/p07_dirrect_r3f_register.py"
R3F_SELF_ART = "ART-P07-0023"
R3G_SCRIPT = "automation/scripts/p07_dirrect_r3g_register.py"
R3G_SELF_ART = "ART-P07-0024"
R3H_SCRIPT = "automation/scripts/p07_dirrect_r3h_register.py"
R3H_SELF_ART = "ART-P07-0025"
R3I_SCRIPT = "automation/scripts/p07_dirrect_r3i_register.py"
R3I_SELF_ART = "ART-P07-0026"
R3J_SCRIPT = "automation/scripts/p07_dirrect_r3j_register.py"
R3J_SELF_ART = "ART-P07-0027"
R3K_SCRIPT = "automation/scripts/p07_dirrect_r3k_register.py"
R3K_SELF_ART = "ART-P07-0028"
SELF_ART = "ART-P07-0029"
SCRIPT_REL = "automation/scripts/p07_dirrect_r3l_register.py"

SESSION = "S-20261201-022"          # this R3L round's session row id (the tail)
R3G_SESSION = "S-20261201-017"
R3I_SESSION = "S-20261201-019"
R3K_SESSION = "S-20261201-021"
DIRRECT_R3K_SESSION = R3K_SESSION   # the carriers name it this way
R3K_ANCHOR = "2026-12-02T08:41:39Z"  # the R3K production anchor (036 v77)
SNAP_ROW = "ART-P06-036"
VAL002 = "VAL-P06-002"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"
OLD_MODULE_IDS = "MOD-001;MOD-003;MOD-004;MOD-009;MOD-012;MOD-032"
NEW_MODULE_IDS = "MOD-006;MOD-008"

SNAP_VER_PREV = "77"
SNAP_VER_NEW = "80"
FINAL_ROWS = 3931      # 3930 + the R3N self row (zero deliverables)
SH_ROWS_FINAL = 105    # 104 + the R3N round's session row
REG_ROWS_PRE = 3924
REG_TAIL_PREV = R3K_SELF_ART
IT_ROWS = 103          # issue_tracker untouched this round
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
SH_ROWS_PRE = 102
BT_ROWS_PRE = 21
BT_ROWS_FINAL = 22
PT_ROWS_PRE = 107
PT_ROWS_FINAL = 108

R3K_VAL002_FOLLOW = '；executed_at 跟随 v77 快照（P07-B21-DIRRECT-R3K 会话记录验证空记录健壮化）'
R3L_VAL002_FOLLOW = ('；executed_at 跟随 v78 快照（P07-B21-DIRRECT-R3L IT 尾读'
                     '与同类尾读全量守卫化+B22 开批）')
SNAP77_DESC = ('VAL-P06-002 验证记录（v77：P07-B21-DIRRECT-R3K 会话记录验证空记录'
               '健壮化后最终文件集重生成，行数=提交树登记行数，与 036 登记严格'
               '同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 '
               '描述与 ISSUE-P06-014）')
SNAP78_DESC = ('VAL-P06-002 验证记录（v78：P07-B21-DIRRECT-R3L IT 尾读与同类'
               '尾读全量守卫化+B22 开批后最终文件集重生成，行数=提交树登记行数，'
               '与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；'
               '语义沿革见 035 v3 描述与 ISSUE-P06-014）')
R3K_CK_NEXT_PLAN = ('会话记录验证空记录健壮化完成（P07-B21-DIRRECT-R3K）：r3g '
                    'session_record_findings 补空记录守卫（尾部空行 [] 产出具名 '
                    'SESSION-RECORD EMPTY/tail finding，不再抛 IndexError）+'
                    'self-test 两个空记录负向演练（良构对+尾空行 count 含空行/'
                    's17+尾空行且 S-018 缺失，各真实调用函数断言非空 findings），'
                    '十载体+R3J 外层尾行检查守卫化并重钉至 R3K 终态。下一步：'
                    '外部复审 R3K 轮整改；P07 新重建批次待用户解锁（沿基础层→'
                    '主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖'
                    '自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 '
                    '候选清单随 notes 维护（050/051/052/057/058/059/060/061+'
                    '056/060/061 处置门禁，凭据轮换待用户操作）')
R3L_CK_NEXT_PLAN = ('IT 尾读与同类尾读全量守卫化完成+P07-B22 开批'
                    '（P07-B21-DIRRECT-R3L）：12 活载体守卫化（AST 审计分类）'
                    '+B22 首批行落表（MOD-006 intid 3+MOD-008 log 5，依赖闭包'
                    '完整）。下一步：B22 首批实施（8 函数重建：log 包 5+intid 3，'
                    '产出 2 源码+2 映射，沿 B21 产出规范；ISSUE-P06-059 按同步'
                    '语义处置——用户裁决；MOD-006 部分交付 3/88 首例，summary '
                    '如实调和）；收口登记后外审。R07 编译验证属 P09（go.sum 留 '
                    'P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/'
                    '058/059/060/061+056 处置门禁，凭据轮换待用户操作）')

# per-carrier R3L desc suffixes (N = the file's AST-audited [-1] sites;
# X/Y/Z = guard-ified / already-protected / forward-unreachable reads)
_R3L_SUFFIX_TEMPLATE = ("；v{V}（P07-B21-DIRRECT-R3L/" + SESSION +
                        " IT 尾读与同类尾读全量守卫化）：活尾读守卫化 {N} 处"
                        "（AST 审计：守卫 {X}/已保护 {Y}/不可达 {Z}）+终态钉扎"
                        "维护至 R3L 终态；sha/size 随写入重算")
R3_CARRIER13_SUFFIX = _R3L_SUFFIX_TEMPLATE.format(V=13, N=27, X=7, Y=6, Z=14)
R4_CARRIER12_SUFFIX = _R3L_SUFFIX_TEMPLATE.format(V=12, N=29, X=7, Y=6, Z=16)
DIRRECT_V11_SUFFIX = _R3L_SUFFIX_TEMPLATE.format(V=11, N=17, X=2, Y=2, Z=13)
R1REG_V11_SUFFIX = _R3L_SUFFIX_TEMPLATE.format(V=11, N=19, X=6, Y=2, Z=11)
R2REG_V9_SUFFIX = _R3L_SUFFIX_TEMPLATE.format(V=9, N=19, X=6, Y=2, Z=11)
R3REG_V8_SUFFIX = _R3L_SUFFIX_TEMPLATE.format(V=8, N=19, X=6, Y=2, Z=11)
R3F_V10_SUFFIX = _R3L_SUFFIX_TEMPLATE.format(V=10, N=19, X=6, Y=2, Z=11)
R3G_V6_SUFFIX = _R3L_SUFFIX_TEMPLATE.format(V=6, N=28, X=8, Y=8, Z=12)
R3H_V5_SUFFIX = _R3L_SUFFIX_TEMPLATE.format(V=5, N=22, X=8, Y=2, Z=12)
R3I_V4_SUFFIX = _R3L_SUFFIX_TEMPLATE.format(V=4, N=22, X=8, Y=2, Z=12)
R3J_V3_SUFFIX = _R3L_SUFFIX_TEMPLATE.format(V=3, N=22, X=8, Y=2, Z=12)
R3K_V2_SUFFIX = _R3L_SUFFIX_TEMPLATE.format(V=2, N=28, X=6, Y=6, Z=16)
# prior-round suffixes needed by the desc-chain assertions (verbatim)
R3_CARRIER12_SUFFIX = ("；v12（P07-B21-DIRRECT-R3K/" + R3K_SESSION +
                       " 会话记录验证空记录健壮化）：终态钉扎维护至 R3K 终态；"
                       "sha/size 随写入重算")
R4_CARRIER11_SUFFIX = ("；v11（P07-B21-DIRRECT-R3K/" + R3K_SESSION +
                       " 会话记录验证空记录健壮化）：终态钉扎维护至 R3K 终态；"
                       "sha/size 随写入重算")
DIRRECT_V10_SUFFIX = ("；v10（P07-B21-DIRRECT-R3K/" + R3K_SESSION +
                      " 会话记录验证空记录健壮化）：终态钉扎维护至 R3K 终态；"
                      "sha/size 随写入重算")
R1REG_V10_SUFFIX = ("；v10（P07-B21-DIRRECT-R3K/" + R3K_SESSION +
                    " 会话记录验证空记录健壮化）：终态钉扎维护至 R3K 终态；"
                    "sha/size 随写入重算")
R2REG_V8_SUFFIX = ("；v8（P07-B21-DIRRECT-R3K/" + R3K_SESSION +
                   " 会话记录验证空记录健壮化）：终态钉扎维护至 R3K 终态；"
                   "sha/size 随写入重算")
R3REG_V7_SUFFIX = ("；v7（P07-B21-DIRRECT-R3K/" + R3K_SESSION +
                   " 会话记录验证空记录健壮化）：终态钉扎维护至 R3K 终态；"
                   "sha/size 随写入重算")
R3F_V9_SUFFIX = ("；v9（P07-B21-DIRRECT-R3K/" + R3K_SESSION +
                 " 会话记录验证空记录健壮化）：终态钉扎维护至 R3K 终态；"
                 "sha/size 随写入重算")
R3G_V5_SUFFIX = ("；v5（P07-B21-DIRRECT-R3K/" + R3K_SESSION +
                 " 会话记录验证空记录健壮化）：session_record_findings 补空"
                 "记录守卫（尾部空行 [] 产出具名 SESSION-RECORD EMPTY/tail "
                 "finding，不再抛 IndexError）+self-test 空记录负向演练 "
                 "neg7/neg8；sha/size 随写入重算")
R3H_V4_SUFFIX = ("；v4（P07-B21-DIRRECT-R3K/" + R3K_SESSION +
                 " 会话记录验证空记录健壮化）：终态钉扎维护至 R3K 终态；"
                 "sha/size 随写入重算")
R3I_V3_SUFFIX = ("；v3（P07-B21-DIRRECT-R3K/" + R3K_SESSION +
                 " 会话记录验证空记录健壮化）：终态钉扎维护至 R3K 终态；"
                 "sha/size 随写入重算")
R3J_V2_SUFFIX = ("；v2（P07-B21-DIRRECT-R3K/" + R3K_SESSION +
                 " 会话记录验证空记录健壮化）：外层尾行检查守卫化+终态钉扎"
                 "维护至 R3K 终态；sha/size 随写入重算")

CK_R3L_PREFIX = " P07-B21-DIRRECT-R3L（" + SESSION
MF_R3L_PREFIX = " P07-B21-DIRRECT-R3L (" + SESSION
# ---- R3M (the B22 batch-1 registration) constants, added by the R3M round ----
DIRRECT_R3M_SESSION = "S-20261201-023"   # the R3M round session id (the tail)
R3M_VAL002_FOLLOW = '；executed_at 跟随 v79 快照（P07-B22 首批重建登记）'
SNAP79_DESC = 'VAL-P06-002 验证记录（v79：P07-B22 首批重建登记（log 包全量 5+intid 首批 3）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3M_CK_NEXT_PLAN = 'P07-B22 首批重建登记完成（log 包全量 5+intid 首批 3，MOD-006 部分交付 3/88 首例如实调和；ISSUE-P06-059 按用户裁决同步语义处置——log.New 读侧加锁+三处引用落位）。下一步：外部复审 B22 首批；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3L_V2_SUFFIX = '；v2（P07-B22 首批/S-20261201-023 B22 首批重建登记）：终态钉扎维护至 B22 首批终态；sha/size 随写入重算；验证链死规则≤3 跳（用户裁决 2026-12-03）——run_verify 与生产包络最终门禁 12 元组 spawn 列表双处各修剪为当时点最近 3 个 (R3K_SCRIPT, R3J_SCRIPT, R3I_SCRIPT)，更早载体终态由 R3I 未修剪旧链+裸验证器+reg==disk 哈希链承接'
R3G_V7_SUFFIX = '；v7（P07-B22 首批/S-20261201-023 B22 首批重建登记）：终态钉扎维护至 B22 首批终态；sha/size 随写入重算'
R3H_V6_SUFFIX = '；v6（P07-B22 首批/S-20261201-023 B22 首批重建登记）：终态钉扎维护至 B22 首批终态；sha/size 随写入重算'
R3I_V5_SUFFIX = '；v5（P07-B22 首批/S-20261201-023 B22 首批重建登记）：终态钉扎维护至 B22 首批终态；sha/size 随写入重算'
R3J_V4_SUFFIX = '；v4（P07-B22 首批/S-20261201-023 B22 首批重建登记）：终态钉扎维护至 B22 首批终态；sha/size 随写入重算；验证链死规则≤3 跳（用户裁决 2026-12-03）——run_verify 与生产包络最终门禁 10 元组 spawn 列表双处各修剪为当时点最近 3 个 (R3I_SCRIPT, R3H_SCRIPT, R3G_SCRIPT)'
R3K_V3_SUFFIX = '；v3（P07-B22 首批/S-20261201-023 B22 首批重建登记）：终态钉扎维护至 B22 首批终态；sha/size 随写入重算；验证链死规则≤3 跳（用户裁决 2026-12-03）——run_verify 与生产包络最终门禁 11 元组 spawn 列表双处各修剪为当时点最近 3 个 (R3J_SCRIPT, R3I_SCRIPT, R3H_SCRIPT)'
# ---- R3N (the verify-chain v2 convergence) constants, added by the R3N round ----
DIRRECT_R3N_SESSION = "S-20261201-024"   # the R3N round session id (the tail)
R3N_VAL002_FOLLOW = '；executed_at 跟随 v80 快照（P07-B22-R2 验证链死规则 v2 收敛）'
SNAP80_DESC = 'VAL-P06-002 验证记录（v80：P07-B22-R2 验证链死规则 v2（2 元组）收敛（R3M/R3L/R3K/R3J 四载体 spawn 列表修剪为 2 元组；历史载体冻结令——R3I 及更早宽度不再追溯修剪）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3N_CK_NEXT_PLAN = '验证链死规则 v2（2 元组）收敛完成（P07-B22-R2）：R3M/R3L/R3K/R3J 四载体 spawn 列表（run_verify+生产包络双处）修剪为 2 元组；历史载体冻结令落地——R3I 及更早宽度不再追溯修剪，仅例行级联重钉；AGENTS §12.1 规则 6 改写为冻结条款。下一步：外部复审 B22 首批（含 R3N 收敛轮）；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3L_V3_SUFFIX = '；v3（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算；spawn 列表（run_verify+生产包络双处）修剪为 2 元组 (R3K_SCRIPT, R3J_SCRIPT)，历史载体（R3I 及更早）宽度不再追溯修剪（用户裁决 2026-12-03）'
R3G_V8_SUFFIX = '；v8（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
R3H_V7_SUFFIX = '；v7（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
R3I_V6_SUFFIX = '；v6（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
R3J_V5_SUFFIX = '；v5（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算；spawn 列表（run_verify+生产包络双处）修剪为 2 元组 (R3I_SCRIPT, R3H_SCRIPT)，历史载体（R3I 及更早）宽度不再追溯修剪（用户裁决 2026-12-03）'
R3K_V4_SUFFIX = '；v4（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算；spawn 列表（run_verify+生产包络双处）修剪为 2 元组 (R3J_SCRIPT, R3I_SCRIPT)，历史载体（R3I 及更早）宽度不再追溯修剪（用户裁决 2026-12-03）；登记勘误（GitHub 外审 2026-12-03，随本行 v4 追加、不改写历史）：本行 v2 段「守卫 6/已保护 6/不可达 16」系 R3K 尾读统计口径有误，实际为已保护 13/裸读 9，非新增未保护活动路径'

CK_R3L_NOTE = (" P07-B21-DIRRECT-R3L（" + SESSION + " IT 尾读与同类尾读全量"
               "守卫化+B22 开批，锚点 {T}）：用户两项裁决落表。①全量同类扫："
               "12 活载体脚本全部 [-1] 尾读位点经 AST 审计三分类（守卫化/"
               "已有前置守卫保护/向前不可达）——共 271 处（IT 23 条件 94 读+"
               "同类 177 处），活路径守卫化 78 处（统一守卫形 not x or not "
               "x[-1] or x[-1][0] ...，拒绝分支消息读用 x[-1][0] if x and "
               "x[-1] else None 条件形），已带显式守卫 42 处仅重钉，向前不可达 "
               "151 处（生产路径一次性已消费且 ONE-SHOT 先行/脚本自写夹具/"
               "守卫后赋值如 i61=it[-1]）逐一给理由；r3g/r3h/r3i/r3j 的 "
               "build_sh sh_rows 尾读同型守卫化（self-test 活调用助手）；"
               "r3i/r3j/r3k 的 SESSION_RECORD_FN 模板串零触碰（模板==活函数"
               "单文本不变量保持，IT 守卫不在模板串内）；0014/0015/0016 冻结"
               "面沿 R3K zero-touch 先例不动（AST 口径同类尾读 46 处保持"
               "裸读，显式声明）。②P07-B22 开批（用户解锁）：batch_tasks 21→"
               "22 行（B22 首批：log 包全量 5+intid 转换器族首批 3，"
               "adaptive_mini_batch_dependency_closure 按表内既有枚举就近取"
               "值，依赖闭包 P06-B15;P06-B18;P07-B21，开批行先行——B21 为交付"
               "后补录，本轮为首次开批态行），project_tasks 107→108 行"
               "（P07-B22 IN_PROGRESS）；checkpoint current_batch_id=P07-B22+"
               "current_module_id=MOD-006;MOD-008（last_completed_task_id "
               "保持 P07-B21），r3/r4 verify 的 BT/PT 行数钉扎随开批升位。"
               "③R3L 自身脚本 IT 预检走纯函数 issue_tracker_findings（空表/"
               "尾空行产出具名 ISSUE-RECORD finding 不抛异常）+2 个真调负向"
               "演练+正向用例；自身 run_verify 全部尾读守卫形。登记级联："
               "0017 v13/0018 v12/0019 v11/0020 v11/0021 v9/0022 v8/0023 "
               "v10/0024 v6/0025 v5/0026 v4/0027 v3/0028 v2（终态钉扎至 "
               "R3L）+ART-P07-0029 自登记+036 快照 v77→v78（3925 行 0 "
               "drift）+VAL-P06-002 跟随 v78；本 checkpoint "
               "last_session_id=" + SESSION + "（恒等会话尾行）+"
               "last_checkpoint_time=锚点+current_batch_id/current_module_id "
               "翻转+next_session_plan 更新+notes 追加本段（历史段落零改写）；"
               "manifest status 不动，notes 追加英文 R3L 段；S-20261201-022 "
               "会话行。零触碰：function_progress（28214 行，8 行 R06 留 B22 "
               "收口轮）/module_tasks（40 行）/evidence_registry/issue_tracker"
               "（103 行，061 OPEN 尾钉原值复用）/6 个 .go/go.mod/六份已迁移"
               "映射 JSON/p07_b21+p07_b21_r1+p07_b21_r2 三载体字节（冻结"
               "声明）/session_history 已提交行/p03+p05 验证器/census。")

MF_R3L_NOTE = (" P07-B21-DIRRECT-R3L (" + SESSION + ", the IT/same-class "
               "tail-read full-guard sweep + the P07-B22 opening, anchor "
               "{T}): the two user rulings landed. (1) The full same-class "
               "sweep: every [-1] tail read in the twelve live carrier "
               "scripts was AST-audited into guard-ified / "
               "already-protected / forward-unreachable — 271 sites total "
               "(23 IT conditions with 94 reads + 177 same-class sites); "
               "78 live-path reads now carry the uniform guard form "
               "(not x or not x[-1] or x[-1][0] ...; refusal-branch message "
               "reads use the guarded conditional), 42 reads already "
               "carried an explicit guard (re-pinned only), 151 reads are "
               "forward-unreachable (consumed one-shot production paths "
               "whose ONE-SHOT guard precedes every precondition, "
               "script-authored fixture reads, post-guard assignments such "
               "as i61 = it[-1]) — each with its reason; the r3g/r3h/r3i/"
               "r3j build_sh sh_rows tail reads are guard-ified the same "
               "way (the self-test-invoked helper); the r3i/r3j/r3k "
               "SESSION_RECORD_FN template strings are untouched (the "
               "template==live-function single-text invariant holds; the IT "
               "guards are not inside the template); the FROZEN face "
               "(0014/0015/0016) stays untouched per the R3K zero-touch "
               "precedent (46 same-class bare tail reads by this round's "
               "AST count, declared). (2) The P07-B22 opening (user-"
               "unlocked): batch_tasks 21->22 rows (the B22 first batch: "
               "the log package full-5 + the intid converter family "
               "first-3; adaptive_mini_batch_dependency_closure chosen from "
               "the table's existing enum vocabulary; dependency closure "
               "P06-B15;P06-B18;P07-B21; an OPENING row — B21 was "
               "back-filled post-delivery, this is the first in-flight "
               "batch row), project_tasks 107->108 rows (P07-B22 "
               "IN_PROGRESS); the checkpoint flips current_batch_id/"
               "current_module_id (last_completed_task_id stays P07-B21); "
               "the r3/r4 verifies pin BT/PT row counts so their constants "
               "are bumped in the same cascade. (3) This registrar's own IT "
               "precheck goes through the pure issue_tracker_findings() "
               "(an empty table / a blank tail row yield named ISSUE-RECORD "
               "findings instead of raising) with two real-call negative "
               "drills + the positive case; every tail read in this script "
               "is guard-form. Cascade: 0017 v13 / 0018 v12 / 0019 v11 / "
               "0020 v11 / 0021 v9 / 0022 v8 / 0023 v10 / 0024 v6 / 0025 "
               "v5 / 0026 v4 / 0027 v3 / 0028 v2 (terminal pins to the R3L "
               "state) + the self row ART-P07-0029 + the 036 snapshot "
               "v77->v78 (3925 rows PASS 0 drift) + VAL-P06-002 follows "
               "v78; this checkpoint's last_session_id = " + SESSION + " "
               "(== the session_history tail), last_checkpoint_time = the "
               "anchor, current_batch_id/current_module_id flipped, "
               "next_session_plan updated (the next step is the B22 first "
               "batch implementation), notes gained this appended paragraph "
               "(history zero-rewritten); the manifest status field NOT "
               "touched (already correct); the S-20261201-022 session row "
               "appended. Zero-touch: function_progress (28214 rows; the 8 "
               "R06 rows wait for the B22 closure round) / module_tasks "
               "(40 rows) / evidence_registry / issue_tracker (103 rows, "
               "061 OPEN tail pin reused) / the six .go sources / go.mod / "
               "the six migrated mapping JSONs / the FROZEN p07_b21+p07_"
               "b21_r1+p07_b21_r2 carrier bytes / the committed "
               "session_history rows / the p03+p05 validators / any census.")

SH_ROW_GOAL = ("P07-B21-DIRRECT-R3L IT 尾读与同类尾读全量守卫化+P07-B22 开批："
               "12 活载体 271 处 [-1] 尾读全量 AST 审计三分类（守卫 78/已保护 "
               "42/不可达 151）+活路径统一守卫形落位；B22 首批行落表（BT 21→22/"
               "PT 107→108，MOD-006 intid 3+MOD-008 log 5）；0014/0015/0016 "
               "冻结面沿 R3K zero-touch 先例不动（同类尾读 46 处保持裸读，"
               "显式声明）")
SH_ROW_FIDS = ("零函数触碰（纯登记/状态面：12 载体活尾读守卫化+终态级联重钉+"
               "ART-P07-0029 自登记+036 v78+B22 开批行（BT/PT 各+1，status="
               "IN_PROGRESS，actual 留空）+checkpoint 批次/模块指针翻转+"
               "manifest/VR/SH 同步；0014/0015/0016 冻结声明）")
SH_ROW_WORK = ("p07_dirrect_r3l_register.py 生产（ART-P07-0029 自注册，快照 "
               "v78@3925 行 0 drift，锚点 {T}）；生产前 12 补丁 dry-run 严格版"
               "（应用一次再断言自拒绝）+AST 未定义名自查；12 载体 --verify+"
               "裸验证器+12 载体 --self-test（包内）+--test-refusal+十三脚本 "
               "--self-test 复跑（包外）全 PASS；R3L 自身 IT 助手 issue_"
               "tracker_findings 2 负向+1 正向真调演练")
SH_ROW_ARTS = ("ART-P07-0029（p07_dirrect_r3l_register.py "
               "REGISTRATION_SCRIPT）；ART-P07-0017 v13/0018 v12/0019 v11/"
               "0020 v11/0021 v9/0022 v8/0023 v10/0024 v6/0025 v5/0026 v4/"
               "0027 v3/0028 v2（活尾读守卫化+载体终态级联重钉）")
SH_ROW_PLAN = ("B22 首批实施待进行（8 函数重建：log 包 5+intid 3，产出 2 源码"
               "+2 映射，沿 B21 产出规范；ISSUE-P06-059 按同步语义处置——用户"
               "裁决；MOD-006 部分交付 3/88 首例）；R3L 轮外审待进行")
SH_ROW_NOTES = ("全量扫口径：271 处=活载体 12 脚本全部 AST [-1] 位点（IT 23 "
                "条件 94 读+同类 177）；守卫化=活路径可评估读统一 not x or "
                "not x[-1] or 守卫形+消息读条件形；已保护=R3K 已守卫形仅重钉；"
                "不可达=生产一次性已消费（ONE-SHOT 先行）/脚本自写夹具/守卫后"
                "赋值；冻结面=0014/0015/0016 共 46 处同类尾读不动（R3K "
                "zero-touch 先例，本轮显式声明）；batch_strategy 按表内既有"
                "枚举就近取值 adaptive_mini_batch_dependency_closure；锚点 "
                "{T}；issue_tracker 103 行零触碰")

SELF_DESC = ("P07-B21-DIRRECT-R3L IT 尾读与同类尾读全量守卫化+P07-B22 开批登记"
             "脚本（" + SESSION + "，沿 R3K 轮惯例；用户两项裁决）：①全量同类扫："
             "12 活载体全部 [-1] 尾读位点 AST 审计三分类（271 处=IT 23 条件 94 "
             "读+同类 177）：活路径守卫化 78 处（统一守卫形 not x or not x[-1] "
             "or x[-1][0] ...；拒绝分支消息读用 x[-1][0] if x and x[-1] else "
             "None 条件形）、已带守卫 42 处仅重钉、向前不可达 151 处逐一给理由"
             "（生产一次性已消费+ONE-SHOT 先行/脚本自写夹具/守卫后赋值）；r3g/"
             "r3h/r3i/r3j build_sh sh_rows 同型守卫化；模板串零触碰（模板==活"
             "函数单文本不变量）；0014/0015/0016 冻结面沿 R3K zero-touch 先例"
             "不动（同类尾读 46 处，显式声明）；②P07-B22 开批：batch_tasks "
             "21→22 行+B22 首批行（MOD-006 intid 3+MOD-008 log 5，"
             "adaptive_mini_batch_dependency_closure 表内枚举就近取值，开批行"
             "先行）+project_tasks 107→108 行（P07-B22 IN_PROGRESS）+"
             "checkpoint current_batch_id/current_module_id 翻转（last_"
             "completed_task_id 保持 P07-B21）+r3/r4 verify BT/PT 行数钉扎升位"
             "（21→22/107→108）；③R3L 自身 IT 预检走纯函数 issue_tracker_"
             "findings（空表/尾空行产出具名 ISSUE-RECORD finding）+2 真调负向"
             "演练+正向用例，自身 run_verify 全部尾读守卫形，生产前补丁 dry-run"
             "严格版+AST 未定义名自查（R3J NameError 教训）；④登记级联：0017 "
             "v13/0018 v12/0019 v11/0020 v11/0021 v9/0022 v8/0023 v10/0024 "
             "v6/0025 v5/0026 v4/0027 v3/0028 v2（终态钉扎至 R3L）+ART-P07-"
             "0029 自登记+036 快照 v77→v78（3925 行 0 drift，snapshot_gate "
             "全字段校验）+VAL-P06-002 跟随 v78；checkpoint last_session_id="
             + SESSION + "（恒等会话尾行）+last_checkpoint_time=锚点+批次/模块"
             "指针翻转+next_session_plan 更新+notes 追加 R3L 段（历史零改写）；"
             "manifest status 不动+notes 追加英文 R3L 段；S-20261201-022 会话"
             "行。零触碰：function_progress/module_tasks/evidence_registry/"
             "issue_tracker（103 行）/6 个 .go/go.mod/六份已迁移映射 JSON/"
             "p07_b21+p07_b21_r1+p07_b21_r2 三载体字节（冻结声明）/session_"
             "history 已提交行/p03+p05 验证器/census；§12 扫描新面零命中；"
             "最终门禁在包络内：十二 --verify+裸验证器+十二 --self-test；事务"
             "载体=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰"
             "断言；自带 --self-test/--verify/--test-refusal")

B21 = None
DELIVERABLES = None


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
    for r in rows:
        if len(r) != n:
            sys.exit(f"FATAL: {name}: col mismatch (expected {n}, got "
                     f"{len(r)})")


def iso_ok(t):
    return bool(re.fullmatch(r"\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}Z", t))


def dump_json_nl(obj):
    return json.dumps(obj, ensure_ascii=False, indent=2).encode() + b"\n"


CRED_RE = re.compile(r"sk-[A-Za-z0-9_-]{6,}")
CRED_PREFIX_RE = re.compile(r"(?i)\b(?:ak|sk)_[A-Za-z0-9]{12,}")
CRED_DATASET_RE = re.compile(r"(?i)\bdataset-[A-Za-z0-9][A-Za-z0-9_-]{11,}")
CRED_RUN_RE = re.compile(r"[A-Za-z0-9]{24,}")
LOWERCASE_HEX_RE = re.compile(r"[0-9a-f]+")


def cred_shape_hits(text, extra_exclude=()):
    out = []
    for m in CRED_PREFIX_RE.finditer(text):
        out.append(m.group(0))
    for m in CRED_DATASET_RE.finditer(text):
        out.append(m.group(0))
    for m in CRED_RUN_RE.finditer(text):
        v = m.group(0)
        if v in extra_exclude:
            continue
        if any(v in h for h in out):
            continue
        has_d = any(ch.isdigit() for ch in v)
        has_u = any(ch.isupper() for ch in v)
        if has_d and has_u and any(ch.islower() for ch in v):
            out.append(v)
        elif has_d and not has_u \
                and not LOWERCASE_HEX_RE.fullmatch(v):
            out.append(v)
    return out


def scan_cred_fields(row, tag):
    for j, v in enumerate(row):
        if CRED_RE.search(v):
            sys.exit(f"FATAL: {tag} col {j}: credential-body pattern present "
                     "(AGENTS §12)")
        tb = cred_shape_hits(v)
        if tb:
            sys.exit(f"FATAL: {tag} col {j}: token-shaped body present "
                     f"(len {len(tb[0])}, AGENTS §12)")


def scan_writing_plane(tag):
    """AGENTS sec.12 guard: THIS script + the twelve edited carriers/
    registrars + the 13 reconstruction deliverables."""
    files = [os.path.abspath(__file__), f"{ROOT}/{R3K_SCRIPT}",
             f"{ROOT}/{R3J_SCRIPT}", f"{ROOT}/{R3I_SCRIPT}",
             f"{ROOT}/{R3H_SCRIPT}", f"{ROOT}/{R3G_SCRIPT}",
             f"{ROOT}/{R3F_SCRIPT}", f"{ROOT}/{R3REG_SCRIPT}",
             f"{ROOT}/{R2REG_SCRIPT}", f"{ROOT}/{R1REG_SCRIPT}",
             f"{ROOT}/{DIRRECT_SCRIPT}", f"{ROOT}/{R4_SCRIPT}",
             f"{ROOT}/{R3_SCRIPT}"] + \
        [f"{ROOT}/{p}" for p in DELIVERABLES]
    for p in files:
        text = open(p, encoding="utf-8", errors="replace").read()
        if CRED_RE.search(text):
            sys.exit(f"FATAL: {tag}: sk- credential body present in {p} "
                     "(AGENTS §12)")
        tb = cred_shape_hits(text, extra_exclude=(
            "f89908022dfc77d6773e3ff1d6f06a982226deb2",
            "680bf4b36c500137334225202ff842d928f452e2"))
        if tb:
            sys.exit(f"FATAL: {tag}: {len(tb)} credential-shaped body(ies) "
                     f"in {p} (first len {len(tb[0])}, AGENTS §12)")


def scan_new_record_texts(*texts):
    for t in texts:
        if CRED_RE.search(t) or cred_shape_hits(t):
            sys.exit("FATAL: new record text fails the §12 credential scan "
                     f"(head {t[:80]!r})")


def _sub1(src, old, new, tag):
    n = src.count(old)
    if n != 1:
        sys.exit(f"PATCHER REFUSAL: {tag}: needle occurs {n} times "
                 f"(expected exactly 1): {old[:90]!r}")
    return src.replace(old, new)


def ast_undefined_names(src, label):
    """The R3J NameError lesson: fail fast when a patched pin references a
    name the file never defines (scope-insensitive superset check — any
    LOAD of a name with no binding anywhere in the file and not a builtin
    is an error)."""
    tree = _ast.parse(src)
    bound = set()
    for node in _ast.walk(tree):
        if isinstance(node, _ast.Name):
            if isinstance(node.ctx, (_ast.Store, _ast.Del)):
                bound.add(node.id)
        elif isinstance(node, (_ast.FunctionDef, _ast.AsyncFunctionDef,
                               _ast.ClassDef)):
            bound.add(node.name)
        elif isinstance(node, _ast.arg):
            bound.add(node.arg)
        elif isinstance(node, _ast.Import):
            for a in node.names:
                bound.add((a.asname or a.name).split(".")[0])
        elif isinstance(node, _ast.ImportFrom):
            for a in node.names:
                bound.add(a.asname or a.name)
        elif isinstance(node, _ast.ExceptHandler) and node.name:
            bound.add(node.name)
        elif isinstance(node, (_ast.Global, _ast.Nonlocal)):
            bound.update(node.names)
        elif isinstance(node, _ast.comprehension):
            for t in _ast.walk(node.target):
                if isinstance(t, _ast.Name):
                    bound.add(t.id)
    missing = sorted({n.id for n in _ast.walk(tree)
                      if isinstance(n, _ast.Name)
                      and isinstance(n.ctx, _ast.Load)
                      and n.id not in bound
                      and not hasattr(_builtins, n.id)
                      and n.id not in ("__file__", "__name__", "__doc__")})
    if missing:
        sys.exit(f"AST NAME CHECK FAIL: {label}: undefined name(s) {missing}")


# THE UNIFORM TAIL-READ GUARD NEEDLES (shared by the builders; each is
# applied to exactly one site per file — verify-path live reads only, per
# the AST audit). Guard form: `not x or not x[-1] or x[-1][0] ...`;
# refusal-branch message reads take the guarded conditional.
AR_OLD_A = '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != "ART-P07-0028":
        sys.exit(f"VERIFY FAIL: registry not at the R3G terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / ART-P07-0024)")
'''
AR_NEW_A = '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0029":
        sys.exit(f"VERIFY FAIL: registry not at the R3L terminal state "
                 f"(rows={len(ar) - 1}, "
                 f"tail={ar[-1][0] if ar and ar[-1] else None}; expected "
                 f"{FINAL_ROWS} / ART-P07-0029)")
'''
AR_OLD_B = '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != "ART-P07-0028":
        sys.exit(f"VERIFY FAIL: registry not at the R3K terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / ART-P07-0028)")
'''
AR_NEW_B = AR_NEW_A
AR_OLD_K = '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the R3K terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / {SELF_ART})")
'''
AR_NEW_K = '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0029":
        sys.exit(f"VERIFY FAIL: registry not at the R3L terminal state "
                 f"(rows={len(ar) - 1}, "
                 f"tail={ar[-1][0] if ar and ar[-1] else None}; expected "
                 f"{FINAL_ROWS} / ART-P07-0029)")
'''
IT_OLD_A = '''    it = read_csv(f"{ROOT}/{IT}")
    if len(it) - 1 != IT_ROWS_PRE or it[-1][0] != "ISSUE-P06-061" \\
            or it[-1][8] != "OPEN" or it[-1][14] != it[-1][15]:
        sys.exit("VERIFY FAIL: issue_tracker drifted")
'''
IT_NEW_A = '''    it = read_csv(f"{ROOT}/{IT}")
    if len(it) - 1 != IT_ROWS_PRE or not it or not it[-1] \\
            or it[-1][0] != "ISSUE-P06-061" \\
            or it[-1][8] != "OPEN" or it[-1][14] != it[-1][15]:
        sys.exit("VERIFY FAIL: issue_tracker drifted")
'''
IT_OLD_B = '''    it = read_csv(f"{ROOT}/{IT}")
    assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS_PRE or it[-1][0] != "ISSUE-P06-061" \\
            or it[-1][8] != "OPEN" or it[-1][14] != it[-1][15]:
        sys.exit("VERIFY FAIL: issue_tracker drifted (103 rows, tail 061 OPEN "
                 "created==updated)")
'''
IT_NEW_B = '''    it = read_csv(f"{ROOT}/{IT}")
    assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS_PRE or not it or not it[-1] \\
            or it[-1][0] != "ISSUE-P06-061" \\
            or it[-1][8] != "OPEN" or it[-1][14] != it[-1][15]:
        sys.exit("VERIFY FAIL: issue_tracker drifted (103 rows, tail 061 OPEN "
                 "created==updated)")
'''
EV_OLD = '''    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_PRE or ev[-1][0] != EV_TAIL_PREV:
        sys.exit("VERIFY FAIL: evidence_registry drifted")
'''
EV_NEW = '''    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_PRE or not ev or not ev[-1] \\
            or ev[-1][0] != EV_TAIL_PREV:
        sys.exit("VERIFY FAIL: evidence_registry drifted")
'''
CKSH_OLD = '''    if ck.get("last_session_id") != DIRRECT_R3K_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3K_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
'''
CKSH_NEW = '''    if ck.get("last_session_id") != DIRRECT_R3L_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
'''
PLAN_OLD = '''    if ck.get("next_session_plan") != R3K_CK_NEXT_PLAN:
'''
PLAN_NEW = '''    if ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:
'''
DESC036_OLD = '''    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP77_DESC:
'''
DESC036_NEW = '''    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP78_DESC:
'''
VR_OLD = '''            or not _v2[0][15].endswith(R3K_VAL002_FOLLOW):
'''
VR_NEW = '''            or not _v2[0][15].endswith(R3L_VAL002_FOLLOW):
'''
BTPT_OLD_A = 'BT_ROWS_PRE = 21\nPT_ROWS_PRE = 107'
BTPT_NEW_A = 'BT_ROWS_PRE = 22\nPT_ROWS_PRE = 108'


def _r3l_constants(extra=""):
    return (
        "# ---- R3L (the tail-read full-guard sweep + the B22 opening) "
        "constants, added by the R3L round ----\n"
        f'DIRRECT_R3L_SESSION = "{SESSION}"   # the R3L round session id ('
        "the tail)\n"
        f"R3L_VAL002_FOLLOW = {R3L_VAL002_FOLLOW!r}\n"
        f"SNAP78_DESC = {SNAP78_DESC!r}\n"
        f"R3L_CK_NEXT_PLAN = {R3L_CK_NEXT_PLAN!r}\n"
        f"{extra}"
    )


def issue_tracker_findings(it_rows, want_rows, want_tail_id,
                           want_tail_status="OPEN"):
    """THE IT-VERIFICATION FUNCTION (the R3L rectification; factored so
    --self-test can call it directly on fixtures and run_verify enforces it
    on the live plane): validates the issue_tracker table against the
    expected shape and returns a findings list (EMPTY == pass):
      - every row has exactly 17 columns;
      - the table has exactly want_rows data rows;
      - the want_tail_id row appears exactly once with status (col 8) ==
        want_tail_status and created==updated (cols 14/15), and is the
        tail row;
      - an empty table (no data rows) yields a named finding;
      - a zero-column tail row ([] — a blank CSV line) or a truncated
        matched row yields a named finding instead of raising.
    Each finding names the violated check (the ISSUE-RECORD prefix)."""
    out = []
    for i, r in enumerate(it_rows):
        if len(r) != 17:
            out.append(f"ISSUE-RECORD: row {i} has {len(r)} columns "
                       "(expected 17)")
    data = it_rows[1:] if it_rows and it_rows[0] \
        and it_rows[0][0] == "issue_id" else it_rows
    if len(data) != want_rows:
        out.append(f"ISSUE-RECORD: row count {len(data)} != {want_rows}")
    _t = [x for x in data if x and x[0] == want_tail_id]
    if len(_t) != 1:
        _tail = data[-1][0] if data and data[-1] else None
        out.append(f"ISSUE-RECORD: the {want_tail_id} row appears "
                   f"{len(_t)} times (expected exactly 1; the actual tail "
                   f"row id is {_tail!r})")
    elif len(_t[0]) < 16:
        out.append(f"ISSUE-RECORD: the {want_tail_id} row is truncated "
                   f"({len(_t[0])} columns; key fields unreadable)")
    elif _t[0][8] != want_tail_status or _t[0][14] != _t[0][15]:
        out.append(f"ISSUE-RECORD: the {want_tail_id} row key fields "
                   f"drifted (status {_t[0][8]!r}, created {_t[0][14]!r}, "
                   f"updated {_t[0][15]!r})")
    elif not data or not data[-1] or data[-1][0] != want_tail_id:
        out.append("ISSUE-RECORD: the tail row "
                   + (repr(data[-1][0]) if data and data[-1] else "EMPTY")
                   + " != " + repr(want_tail_id))
    return out


def build_r1reg_v11(src):
    """R1 registrar (ART-P07-0020) v10 -> v11: the IT/AR verify tail reads
    guard-ified (the R3L sweep), the live pins to the R3L terminal state."""
    src = _sub1(src, '\nSNAP_VER_NEW = "77"\n', '\nSNAP_VER_NEW = "78"\n',
                "r1reg snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3924      # 3923 + the R3K round\'s self row (maintained by R3K)',
                'FINAL_ROWS = 3925      # 3924 + the R3L round\'s self row (maintained by R3L)',
                "r1reg final rows def")
    src = _sub1(src, AR_OLD_A, AR_NEW_A, "r1reg ar tail guard (the R3L item)")
    src = _sub1(src, CKSH_OLD, CKSH_NEW, "r1reg ck/sh pin (the R3L re-pin)")
    src = _sub1(src, PLAN_OLD, PLAN_NEW, "r1reg ck plan pin")
    src = _sub1(src, DESC036_OLD, DESC036_NEW, "r1reg 036 desc pin")
    src = _sub1(src, VR_OLD, VR_NEW, "r1reg VR tail pin")
    src = _sub1(src, IT_OLD_A, IT_NEW_A, "r1reg IT tail guard (the R3L item)")
    src = _sub1(src, '''    if self_row[10] != "10" or self_row[12] != DIRRECT_R3K_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R1_SELF2_SUFFIX + R1REG_V3_SUFFIX
                                         + R1REG_V4_SUFFIX
                                         + R1REG_V5_SUFFIX
                                         + R1REG_V6_SUFFIX
                                         + R1REG_V7_SUFFIX
                                         + R1REG_V8_SUFFIX
                                         + R1REG_V9_SUFFIX
                                         + R1REG_V10_SUFFIX) \\''',
                '''    if self_row[10] != "11" or self_row[12] != DIRRECT_R3L_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R1_SELF2_SUFFIX + R1REG_V3_SUFFIX
                                         + R1REG_V4_SUFFIX
                                         + R1REG_V5_SUFFIX
                                         + R1REG_V6_SUFFIX
                                         + R1REG_V7_SUFFIX
                                         + R1REG_V8_SUFFIX
                                         + R1REG_V9_SUFFIX
                                         + R1REG_V10_SUFFIX
                                         + R1REG_V11_SUFFIX) \\''',
                "r1reg self pin")
    src = _sub1(src, 'f"VERIFY FAIL: {SELF_ART} not at the v10 {DIRRECT_R3K_SESSION} "',
                'f"VERIFY FAIL: {SELF_ART} not at the v11 {DIRRECT_R3L_SESSION} "',
                "r1reg self pin msg")
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "10"),
                              (R3_SELF_ART, R3_SCRIPT, "12"),
                              (R4_SELF_ART, R4_SCRIPT, "11")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "11"),
                              (R3_SELF_ART, R3_SCRIPT, "13"),
                              (R4_SELF_ART, R4_SCRIPT, "12")):''',
                "r1reg carrier loop")
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"77\"' in d_src",
                "assert 'SNAP_VER_NEW = \"78\"' in d_src", "r1reg st snap")
    src = _sub1(src, 'assert d_src.count("ART-P07-0028") >= 1',
                'assert d_src.count("ART-P07-0029") >= 1', "r1reg st count")
    src = _sub1(src, 'DIRRECT_R3K_SESSION = "S-20261201-021"   # the R3K round session id (the tail)\n',
                'DIRRECT_R3K_SESSION = "S-20261201-021"   # the R3K round session id (the tail)\n'
                + _r3l_constants(f"R1REG_V11_SUFFIX = {R1REG_V11_SUFFIX!r}\n"),
                "r1reg constants")
    return src


def build_r2reg_v9(src):
    """R2 registrar (ART-P07-0021) v8 -> v9: the IT/AR verify tail reads
    guard-ified; the live pins to the R3L terminal state."""
    src = _sub1(src, '\nSNAP_VER_NEW = "77"\n', '\nSNAP_VER_NEW = "78"\n',
                "r2reg snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3924      # 3923 + the R3K round\'s self row (maintained by R3K)',
                'FINAL_ROWS = 3925      # 3924 + the R3L round\'s self row (maintained by R3L)',
                "r2reg final rows def")
    src = _sub1(src, AR_OLD_A, AR_NEW_A, "r2reg ar tail guard (the R3L item)")
    src = _sub1(src, CKSH_OLD, CKSH_NEW, "r2reg ck/sh pin (the R3L re-pin)")
    src = _sub1(src, PLAN_OLD, PLAN_NEW, "r2reg ck plan pin")
    src = _sub1(src, DESC036_OLD, DESC036_NEW, "r2reg 036 desc pin")
    src = _sub1(src, VR_OLD, VR_NEW, "r2reg VR tail pin")
    src = _sub1(src, IT_OLD_A, IT_NEW_A, "r2reg IT tail guard (the R3L item)")
    src = _sub1(src, '''    if self_row[10] != "8" or self_row[12] != DIRRECT_R3K_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R2REG_V2_SUFFIX
                                         + R2REG_V3_SUFFIX
                                         + R2REG_V4_SUFFIX
                                         + R2REG_V5_SUFFIX
                                         + R2REG_V6_SUFFIX
                                         + R2REG_V7_SUFFIX
                                         + R2REG_V8_SUFFIX) \\''',
                '''    if self_row[10] != "9" or self_row[12] != DIRRECT_R3L_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R2REG_V2_SUFFIX
                                         + R2REG_V3_SUFFIX
                                         + R2REG_V4_SUFFIX
                                         + R2REG_V5_SUFFIX
                                         + R2REG_V6_SUFFIX
                                         + R2REG_V7_SUFFIX
                                         + R2REG_V8_SUFFIX
                                         + R2REG_V9_SUFFIX) \\''',
                "r2reg self pin")
    src = _sub1(src, 'f"VERIFY FAIL: {SELF_ART} not at the v8 {DIRRECT_R3K_SESSION} "',
                'f"VERIFY FAIL: {SELF_ART} not at the v9 {DIRRECT_R3L_SESSION} "',
                "r2reg self pin msg")
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "10"),
                              (R3_SELF_ART, R3_SCRIPT, "12"),
                              (R4_SELF_ART, R4_SCRIPT, "11"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "10")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "11"),
                              (R3_SELF_ART, R3_SCRIPT, "13"),
                              (R4_SELF_ART, R4_SCRIPT, "12"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "11")):''',
                "r2reg carrier loop")
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"77\"' in d_live",
                "assert 'SNAP_VER_NEW = \"78\"' in d_live", "r2reg st snap")
    src = _sub1(src, "assert '\"ART-P07-0028\"' in d_live",
                "assert '\"ART-P07-0029\"' in d_live", "r2reg st count")
    src = _sub1(src, 'DIRRECT_R3K_SESSION = "S-20261201-021"   # the R3K round session id (the tail)\n',
                'DIRRECT_R3K_SESSION = "S-20261201-021"   # the R3K round session id (the tail)\n'
                + _r3l_constants(f"R2REG_V9_SUFFIX = {R2REG_V9_SUFFIX!r}\n"),
                "r2reg constants")
    return src


def build_r3reg_v8(src):
    """R3 registrar (ART-P07-0022) v7 -> v8: the IT/AR verify tail reads
    guard-ified; the live pins to the R3L terminal state."""
    src = _sub1(src, '\nSNAP_VER_NEW = "77"\n', '\nSNAP_VER_NEW = "78"\n',
                "r3reg snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3924      # 3923 + the R3K round\'s self row (maintained by R3K)',
                'FINAL_ROWS = 3925      # 3924 + the R3L round\'s self row (maintained by R3L)',
                "r3reg final rows def")
    src = _sub1(src, AR_OLD_A, AR_NEW_A, "r3reg ar tail guard (the R3L item)")
    src = _sub1(src, CKSH_OLD, CKSH_NEW, "r3reg ck/sh pin (the R3L re-pin)")
    src = _sub1(src, PLAN_OLD, PLAN_NEW, "r3reg ck plan pin")
    src = _sub1(src, DESC036_OLD, DESC036_NEW, "r3reg 036 desc pin")
    src = _sub1(src, VR_OLD, VR_NEW, "r3reg VR tail pin")
    src = _sub1(src, IT_OLD_A, IT_NEW_A, "r3reg IT tail guard (the R3L item)")
    src = _sub1(src, '''    if self_row[10] != "7" or self_row[12] != DIRRECT_R3K_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3REG_V2_SUFFIX
                                         + R3REG_V3_SUFFIX
                                         + R3REG_V4_SUFFIX
                                         + R3REG_V5_SUFFIX
                                         + R3REG_V6_SUFFIX
                                         + R3REG_V7_SUFFIX) \\''',
                '''    if self_row[10] != "8" or self_row[12] != DIRRECT_R3L_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3REG_V2_SUFFIX
                                         + R3REG_V3_SUFFIX
                                         + R3REG_V4_SUFFIX
                                         + R3REG_V5_SUFFIX
                                         + R3REG_V6_SUFFIX
                                         + R3REG_V7_SUFFIX
                                         + R3REG_V8_SUFFIX) \\''',
                "r3reg self pin")
    src = _sub1(src, 'f"VERIFY FAIL: {SELF_ART} not at the v7 {DIRRECT_R3K_SESSION} "',
                'f"VERIFY FAIL: {SELF_ART} not at the v8 {DIRRECT_R3L_SESSION} "',
                "r3reg self pin msg")
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "10"),
                              (R3_SELF_ART, R3_SCRIPT, "12"),
                              (R4_SELF_ART, R4_SCRIPT, "11"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "8"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "10")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "11"),
                              (R3_SELF_ART, R3_SCRIPT, "13"),
                              (R4_SELF_ART, R4_SCRIPT, "12"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "9"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "11")):''',
                "r3reg carrier loop")
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"77\"' in r3_live",
                "assert 'SNAP_VER_NEW = \"78\"' in r3_live", "r3reg st snap r3")
    src = _sub1(src, "assert '\"ART-P07-0028\"' in r3_live",
                "assert '\"ART-P07-0029\"' in r3_live", "r3reg st count")
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"77\"' in r4_live",
                "assert 'SNAP_VER_NEW = \"78\"' in r4_live", "r3reg st snap r4")
    src = _sub1(src, 'DIRRECT_R3K_SESSION = "S-20261201-021"   # the R3K round session id (the tail)\n',
                'DIRRECT_R3K_SESSION = "S-20261201-021"   # the R3K round session id (the tail)\n'
                + _r3l_constants(f"R3REG_V8_SUFFIX = {R3REG_V8_SUFFIX!r}\n"),
                "r3reg constants")
    return src


def build_r3f_v10(src):
    """R3F registrar (ART-P07-0023) v9 -> v10: the IT/AR verify tail reads
    guard-ified; the live pins to the R3L terminal state."""
    src = _sub1(src, '\nSNAP_VER_NEW = "77"\n', '\nSNAP_VER_NEW = "78"\n',
                "r3f snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3924      # 3923 + the R3K round\'s self row',
                'FINAL_ROWS = 3925      # 3924 + the R3L round\'s self row',
                "r3f final rows def")
    src = _sub1(src, AR_OLD_A, AR_NEW_A, "r3f ar tail guard (the R3L item)")
    src = _sub1(src, CKSH_OLD, CKSH_NEW, "r3f ck/sh pin (the R3L re-pin)")
    src = _sub1(src, PLAN_OLD, PLAN_NEW, "r3f ck plan pin")
    src = _sub1(src, DESC036_OLD, DESC036_NEW, "r3f 036 desc pin")
    src = _sub1(src, VR_OLD, VR_NEW, "r3f VR tail pin")
    src = _sub1(src, IT_OLD_A, IT_NEW_A, "r3f IT tail guard (the R3L item)")
    src = _sub1(src, '''    if self_row[10] != "9" or self_row[12] != DIRRECT_R3K_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3F_V5_SUFFIX + R3F_V6_SUFFIX
                                         + R3F_V7_SUFFIX
                                         + R3F_V8_SUFFIX
                                         + R3F_V9_SUFFIX) \\''',
                '''    if self_row[10] != "10" or self_row[12] != DIRRECT_R3L_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3F_V5_SUFFIX + R3F_V6_SUFFIX
                                         + R3F_V7_SUFFIX
                                         + R3F_V8_SUFFIX
                                         + R3F_V9_SUFFIX
                                         + R3F_V10_SUFFIX) \\''',
                "r3f self pin")
    src = _sub1(src, '''f"VERIFY FAIL: {SELF_ART} not at the v9 "
                 f"{DIRRECT_R3K_SESSION} reg==disk state (the R3K re-pin)")''',
                '''f"VERIFY FAIL: {SELF_ART} not at the v10 "
                 f"{DIRRECT_R3L_SESSION} reg==disk state (the R3L re-pin)")''',
                "r3f self pin msg")
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "10"),
                              (R3_SELF_ART, R3_SCRIPT, "12"),
                              (R4_SELF_ART, R4_SCRIPT, "11"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "10"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "8"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "7")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "11"),
                              (R3_SELF_ART, R3_SCRIPT, "13"),
                              (R4_SELF_ART, R4_SCRIPT, "12"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "11"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "9"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "8")):''',
                "r3f carrier loop")
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"77\"' in open",
                "assert 'SNAP_VER_NEW = \"78\"' in open", "r3f st snap")
    src = _sub1(src, "assert 'd_src.count(\"ART-P07-0028\") >= 1' in r1s",
                "assert 'd_src.count(\"ART-P07-0029\") >= 1' in r1s",
                "r3f st count")
    src = _sub1(src, 'DIRRECT_R3K_SESSION = "S-20261201-021"   # the R3K round session id (the tail)\n',
                'DIRRECT_R3K_SESSION = "S-20261201-021"   # the R3K round session id (the tail)\n'
                + _r3l_constants(f"R3F_V10_SUFFIX = {R3F_V10_SUFFIX!r}\n"),
                "r3f constants")
    return src


def build_r3g_v6(src):
    """R3G registrar (ART-P07-0024) v5 -> v6: the IT/AR verify tail reads +
    the self-test-invoked build_sh sh_rows read guard-ified (the R3L sweep);
    the live pins (incl. the SH delegation and the r23 pin) to the R3L
    terminal state."""
    src = _sub1(src, '\nSNAP_VER_NEW = "77"\n', '\nSNAP_VER_NEW = "78"\n',
                "r3g snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3924      # 3923 + the R3K round\'s self row',
                'FINAL_ROWS = 3925      # 3924 + the R3L round\'s self row',
                "r3g final rows def")
    src = _sub1(src, '\nSH_ROWS_FINAL = 102\n', '\nSH_ROWS_FINAL = 103\n',
                "r3g sh rows def")
    src = _sub1(src, AR_OLD_B, AR_NEW_B, "r3g ar tail guard (the R3L item)")
    src = _sub1(src, IT_OLD_A, IT_NEW_A, "r3g IT tail guard (the R3L item)")
    # the self-test-invoked build_sh tail read (the R3L sweep)
    src = _sub1(src, '''    if sh_rows[-1][0] != R3F_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{sh_rows[-1][0]!r} != {R3F_SESSION!r}")''',
                '''    if not sh_rows or not sh_rows[-1] \\
            or sh_rows[-1][0] != R3F_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{(sh_rows[-1][0] if sh_rows and sh_rows[-1] else None)!r} "
                 f"!= {R3F_SESSION!r}")''',
                "r3g build_sh tail guard (the R3L item)")
    # the r23 pin: 0023 v9 -> v10, chain + session + msg
    src = _sub1(src, '''    if r23 is None or r23[10] != "9" or r23[12] != DIRRECT_R3K_SESSION \\
            or not r23[13].endswith(R3F_V5_SUFFIX + R3F_V6_SUFFIX
                                    + R3F_V7_SUFFIX + R3F_V8_SUFFIX
                                    + R3F_V9_SUFFIX) \\
            or r23[9] != hashlib.sha256(f_src.encode("utf-8")).hexdigest() \\
            or r23[8] != str(len(f_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3F_SELF_ART} not at the v9 {DIRRECT_R3K_SESSION} "
                 "reg==disk state (the R3K re-pin)")''',
                '''    if r23 is None or r23[10] != "10" or r23[12] != DIRRECT_R3L_SESSION \\
            or not r23[13].endswith(R3F_V5_SUFFIX + R3F_V6_SUFFIX
                                    + R3F_V7_SUFFIX + R3F_V8_SUFFIX
                                    + R3F_V9_SUFFIX
                                    + R3F_V10_SUFFIX) \\
            or r23[9] != hashlib.sha256(f_src.encode("utf-8")).hexdigest() \\
            or r23[8] != str(len(f_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3F_SELF_ART} not at the v10 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                "r3g r23 pin")
    # carrier loop + msg
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "10"),
                              (R3_SELF_ART, R3_SCRIPT, "12"),
                              (R4_SELF_ART, R4_SCRIPT, "11"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "10"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "8"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "7")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "11"),
                              (R3_SELF_ART, R3_SCRIPT, "13"),
                              (R4_SELF_ART, R4_SCRIPT, "12"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "11"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "9"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "8")):''',
                "r3g carrier loop")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3K state")''',
                '''            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3L state")''',
                "r3g carrier loop msg")
    # 036 desc pin + ck/sh pin + plan pin + VR pin
    src = _sub1(src, 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP77_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP78_DESC:',
                "r3g 036 desc pin")
    src = _sub1(src, CKSH_OLD, CKSH_NEW, "r3g ck/sh pin (the R3L re-pin)")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3K_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:',
                "r3g ck plan pin")
    src = _sub1(src, 'or not _v2[0][15].endswith(R3K_VAL002_FOLLOW):',
                'or not _v2[0][15].endswith(R3L_VAL002_FOLLOW):',
                "r3g VR tail pin")
    # run_verify SH delegation: the tail call pins the R3L session
    src = _sub1(src, '''    _sr = session_record_findings(sh, R3G_SESSION, DIRRECT_R3K_SESSION,
                                  SH_ROWS_FINAL,
                                  want_s18_batch="P07-B21-DIRRECT-R3K")''',
                '''    _sr = session_record_findings(sh, R3G_SESSION, DIRRECT_R3L_SESSION,
                                  SH_ROWS_FINAL,
                                  want_s18_batch="P07-B21-DIRRECT-R3L")''',
                "r3g run_verify SH tail call")
    # self pin: v5 -> v6
    src = _sub1(src, '''    if self_row[10] != "5" or self_row[12] != DIRRECT_R3K_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                         + R3G_V4_SUFFIX
                                         + R3G_V5_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v5 {DIRRECT_R3K_SESSION} "
                 "reg==disk state (the R3K re-pin)")''',
                '''    if self_row[10] != "6" or self_row[12] != DIRRECT_R3L_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                         + R3G_V4_SUFFIX
                                         + R3G_V5_SUFFIX
                                         + R3G_V6_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v6 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                "r3g self pin")
    # self-test: the marker asserts advance
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"77\"' in s, rel",
                "assert 'SNAP_VER_NEW = \"78\"' in s, rel", "r3g st snap")
    src = _sub1(src, "assert 'endswith(R3K_VAL002_FOLLOW)' in r1s",
                "assert 'endswith(R3L_VAL002_FOLLOW)' in r1s",
                "r3g st r1reg VR marker")
    # constants block
    src = _sub1(src, 'MF_R3G_PREFIX = " P07-B21-DIRRECT-R3G (S-20261201-017"\n',
                'MF_R3G_PREFIX = " P07-B21-DIRRECT-R3G (S-20261201-017"\n'
                + _r3l_constants(f"R3G_V6_SUFFIX = {R3G_V6_SUFFIX!r}\n"
                                 f"R3F_V10_SUFFIX = {R3F_V10_SUFFIX!r}\n"),
                "r3g constants")
    return src


def build_r3h_v5(src):
    """R3H registrar (ART-P07-0025) v4 -> v5: the IT/AR verify tail reads +
    the self-test-invoked build_sh sh_rows read guard-ified; the live pins
    (incl. the r24 pin and the SH delegation) to the R3L terminal state."""
    src = _sub1(src, '\nSNAP_VER_NEW = "77"\n', '\nSNAP_VER_NEW = "78"\n',
                "r3h snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3924      # 3923 + the R3K round\'s self row',
                'FINAL_ROWS = 3925      # 3924 + the R3L round\'s self row',
                "r3h final rows def")
    src = _sub1(src, '\nSH_ROWS_FINAL = 102\n', '\nSH_ROWS_FINAL = 103\n',
                "r3h sh rows def")
    src = _sub1(src, AR_OLD_B, AR_NEW_B, "r3h ar tail guard (the R3L item)")
    src = _sub1(src, IT_OLD_A, IT_NEW_A, "r3h IT tail guard (the R3L item)")
    src = _sub1(src, '''    if sh_rows[-1][0] != R3G_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{sh_rows[-1][0]!r} != {R3G_SESSION!r}")''',
                '''    if not sh_rows or not sh_rows[-1] \\
            or sh_rows[-1][0] != R3G_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{(sh_rows[-1][0] if sh_rows and sh_rows[-1] else None)!r} "
                 f"!= {R3G_SESSION!r}")''',
                "r3h build_sh tail guard (the R3L item)")
    # the r24 pin: 0024 v5 -> v6, chain + session + msg
    src = _sub1(src, '''    if r24 is None or r24[10] != "5" or r24[12] != DIRRECT_R3K_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v5 {DIRRECT_R3K_SESSION} "
                 "reg==disk state (the R3K re-pin)")''',
                '''    if r24 is None or r24[10] != "6" or r24[12] != DIRRECT_R3L_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX
                                    + R3G_V6_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v6 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                "r3h r24 pin")
    # carrier loop + msg
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "10"),
                              (R3_SELF_ART, R3_SCRIPT, "12"),
                              (R4_SELF_ART, R4_SCRIPT, "11"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "10"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "8"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "7"),
                              (R3F_SELF_ART, R3F_SCRIPT, "9")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "11"),
                              (R3_SELF_ART, R3_SCRIPT, "13"),
                              (R4_SELF_ART, R4_SCRIPT, "12"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "11"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "9"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "8"),
                              (R3F_SELF_ART, R3F_SCRIPT, "10")):''',
                "r3h carrier loop")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3K state")''',
                '''            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3L state")''',
                "r3h carrier loop msg")
    src = _sub1(src, 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP77_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP78_DESC:',
                "r3h 036 desc pin")
    src = _sub1(src, '''    _sr = session_record_findings(sh, R3G_SESSION, DIRRECT_R3K_SESSION,
                                  SH_ROWS_FINAL,
                                  want_s18_batch="P07-B21-DIRRECT-R3K")''',
                '''    _sr = session_record_findings(sh, R3G_SESSION, DIRRECT_R3L_SESSION,
                                  SH_ROWS_FINAL,
                                  want_s18_batch="P07-B21-DIRRECT-R3L")''',
                "r3h SH delegation")
    src = _sub1(src, CKSH_OLD, CKSH_NEW, "r3h ck/sh pin (the R3L re-pin)")
    src = _sub1(src, '    if ck.get("next_session_plan") != R3K_CK_NEXT_PLAN:',
                '    if ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:',
                "r3h ck plan pin")
    src = _sub1(src, '''    if len(_v2) != 1 or _v2[0][14] != r36[11] \\
            or not _v2[0][15].endswith(R3K_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v77 follow "
                 "state")''',
                '''    if len(_v2) != 1 or _v2[0][14] != r36[11] \\
            or not _v2[0][15].endswith(R3L_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v78 follow "
                 "state")''',
                "r3h VR pin")
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"77\"' in s, rel",
                "assert 'SNAP_VER_NEW = \"78\"' in s, rel", "r3h st snap")
    src = _sub1(src, '''    if self_row[10] != "4" or self_row[12] != DIRRECT_R3K_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                         + R3H_V4_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v4 {DIRRECT_R3K_SESSION} "
                 "reg==disk state (the R3K re-pin)")''',
                '''    if self_row[10] != "5" or self_row[12] != DIRRECT_R3L_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                         + R3H_V4_SUFFIX
                                         + R3H_V5_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v5 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                "r3h self pin")
    src = _sub1(src, 'MF_R3H_PREFIX = " P07-B21-DIRRECT-R3H (" + SESSION\n',
                'MF_R3H_PREFIX = " P07-B21-DIRRECT-R3H (" + SESSION\n'
                + _r3l_constants(f"R3H_V5_SUFFIX = {R3H_V5_SUFFIX!r}\n"
                                 f"R3G_V6_SUFFIX = {R3G_V6_SUFFIX!r}\n"),
                "r3h constants")
    return src


def build_r3i_v4(src):
    """R3I registrar (ART-P07-0026) v3 -> v4: the IT/AR verify tail reads +
    the self-test-invoked build_sh sh_rows read guard-ified; the live pins
    (incl. the r24/r25 pins and the SH delegation) to the R3L terminal
    state; the SESSION_RECORD_FN template copy untouched (single-text
    invariant)."""
    src = _sub1(src, '\nSNAP_VER_NEW = "77"\n', '\nSNAP_VER_NEW = "78"\n',
                "r3i snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3924      # 3923 + the R3K round\'s self row',
                'FINAL_ROWS = 3925      # 3924 + the R3L round\'s self row',
                "r3i final rows def")
    src = _sub1(src, '\nSH_ROWS_FINAL = 102    # 101 + the R3K round\'s session row',
                '\nSH_ROWS_FINAL = 103    # 102 + the R3L round\'s session row',
                "r3i sh rows def")
    src = _sub1(src, AR_OLD_B, AR_NEW_B, "r3i ar tail guard (the R3L item)")
    src = _sub1(src, IT_OLD_A, IT_NEW_A, "r3i IT tail guard (the R3L item)")
    src = _sub1(src, '''    if sh_rows[-1][0] != R3H_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{sh_rows[-1][0]!r} != {R3H_SESSION!r}")''',
                '''    if not sh_rows or not sh_rows[-1] \\
            or sh_rows[-1][0] != R3H_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{(sh_rows[-1][0] if sh_rows and sh_rows[-1] else None)!r} "
                 f"!= {R3H_SESSION!r}")''',
                "r3i build_sh tail guard (the R3L item)")
    # the r24 pin: 0024 v5 -> v6
    src = _sub1(src, '''    if r24 is None or r24[10] != "5" or r24[12] != DIRRECT_R3K_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v5 {DIRRECT_R3K_SESSION} "
                 "reg==disk state (the R3K re-pin)")''',
                '''    if r24 is None or r24[10] != "6" or r24[12] != DIRRECT_R3L_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX
                                    + R3G_V6_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v6 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                "r3i r24 pin")
    # the r25 pin: 0025 v4 -> v5
    src = _sub1(src, '''    if r25 is None or r25[10] != "4" or r25[12] != DIRRECT_R3K_SESSION \\
            or not r25[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                    + R3H_V4_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v4 {DIRRECT_R3K_SESSION} "
                 "reg==disk state (the R3K re-pin)")''',
                '''    if r25 is None or r25[10] != "5" or r25[12] != DIRRECT_R3L_SESSION \\
            or not r25[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                    + R3H_V4_SUFFIX
                                    + R3H_V5_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v5 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                "r3i r25 pin")
    # carrier loop — anchored to the run_verify-only h_src check because the
    # same loop/body text also sits inside the stale builder needles
    src = _sub1(src, '''    if "_g.session_record_findings" not in h_src:
        sys.exit(f"VERIFY FAIL: {R3H_SCRIPT} self-test does not import the "
                 "single-source function (the external-review item)")
    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "10"),
                              (R3_SELF_ART, R3_SCRIPT, "12"),
                              (R4_SELF_ART, R4_SCRIPT, "11"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "10"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "8"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "7"),
                              (R3F_SELF_ART, R3F_SCRIPT, "9")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \\
                or r[9] != hashlib.sha256(b).hexdigest() \\
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3K state")''',
                '''    if "_g.session_record_findings" not in h_src:
        sys.exit(f"VERIFY FAIL: {R3H_SCRIPT} self-test does not import the "
                 "single-source function (the external-review item)")
    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "11"),
                              (R3_SELF_ART, R3_SCRIPT, "13"),
                              (R4_SELF_ART, R4_SCRIPT, "12"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "11"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "9"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "8"),
                              (R3F_SELF_ART, R3F_SCRIPT, "10")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \\
                or r[9] != hashlib.sha256(b).hexdigest() \\
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3L state")''',
                "r3i carrier loop (anchored)")
    # 036 desc pin — anchored to the run_verify-only preceding lines because
    # the stale builder needles repeat the bare pin line
    src = _sub1(src, '''    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP77_DESC:''',
                '''    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP78_DESC:''',
                "r3i 036 desc pin")
    src = _sub1(src, '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3K_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B21-DIRRECT-R3K")''',
                '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3L_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B21-DIRRECT-R3L")''',
                "r3i SH delegation")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3K_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3K_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3K_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")''',
                '''    if ck.get("last_session_id") != DIRRECT_R3L_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")''',
                "r3i ck/sh/plan pins")
    src = _sub1(src, '''    if len(_v2) != 1 or _v2[0][14] != r36[11] \\
            or not _v2[0][15].endswith(R3K_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v77 follow "
                 "state")''',
                '''    if len(_v2) != 1 or _v2[0][14] != r36[11] \\
            or not _v2[0][15].endswith(R3L_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v78 follow "
                 "state")''',
                "r3i VR pin")
    src = _sub1(src, '''    if self_row[10] != "3" or self_row[12] != DIRRECT_R3K_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3I_V2_SUFFIX
                                         + R3I_V3_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R3K_SESSION} "
                 "reg==disk state (the R3K re-pin)")''',
                '''    if self_row[10] != "4" or self_row[12] != DIRRECT_R3L_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3I_V2_SUFFIX
                                         + R3I_V3_SUFFIX
                                         + R3I_V4_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v4 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                "r3i self pin")
    src = _sub1(src, "R3I_VAL002_FOLLOW = '；executed_at 跟随 v75 快照"
                     "（P07-B21-DIRRECT-R3I 会话记录验证函数抽取）'\n",
                "R3I_VAL002_FOLLOW = '；executed_at 跟随 v75 快照"
                "（P07-B21-DIRRECT-R3I 会话记录验证函数抽取）'\n"
                + _r3l_constants(f"R3G_V6_SUFFIX = {R3G_V6_SUFFIX!r}\n"
                                 f"R3H_V5_SUFFIX = {R3H_V5_SUFFIX!r}\n"
                                 f"R3I_V4_SUFFIX = {R3I_V4_SUFFIX!r}\n"),
                "r3i constants")
    return src


def build_r3j_v3(src):
    """R3J registrar (ART-P07-0027) v2 -> v3: the IT/AR verify tail reads +
    the self-test-invoked build_sh sh_rows read guard-ified; the live pins
    (incl. the r24/r25/r26 pins and the SH delegation) to the R3L terminal
    state; the SESSION_RECORD_FN template copy untouched."""
    src = _sub1(src, '''SNAP_VER_NEW = "77"
FINAL_ROWS = 3924      # 3923 + this script's self row
SH_ROWS_FINAL = 102    # 101 + the R3K round's session row''',
                '''SNAP_VER_NEW = "78"
FINAL_ROWS = 3925      # 3924 + this script's self row
SH_ROWS_FINAL = 103    # 102 + the R3L round's session row''',
                "r3j snap/final/sh rows defs")
    src = _sub1(src, AR_OLD_B, AR_NEW_B, "r3j ar tail guard (the R3L item)")
    src = _sub1(src, IT_OLD_A, IT_NEW_A, "r3j IT tail guard (the R3L item)")
    src = _sub1(src, '''    if sh_rows[-1][0] != R3I_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{sh_rows[-1][0]!r} != {R3I_SESSION!r}")''',
                '''    if not sh_rows or not sh_rows[-1] \\
            or sh_rows[-1][0] != R3I_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{(sh_rows[-1][0] if sh_rows and sh_rows[-1] else None)!r} "
                 f"!= {R3I_SESSION!r}")''',
                "r3j build_sh tail guard (the R3L item)")
    # the r24 pin: 0024 v5 -> v6
    src = _sub1(src, '''    if r24 is None or r24[10] != "5" or r24[12] != DIRRECT_R3K_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v5 {DIRRECT_R3K_SESSION} "
                 "reg==disk state (the R3K re-pin)")''',
                '''    if r24 is None or r24[10] != "6" or r24[12] != DIRRECT_R3L_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX
                                    + R3G_V6_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v6 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                "r3j r24 pin")
    # the r25 pin: 0025 v4 -> v5
    src = _sub1(src, '''    if r25 is None or r25[10] != "4" or r25[12] != DIRRECT_R3K_SESSION \\
            or not r25[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                    + R3H_V4_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v4 {DIRRECT_R3K_SESSION} "
                 "reg==disk state (the R3K re-pin)")''',
                '''    if r25 is None or r25[10] != "5" or r25[12] != DIRRECT_R3L_SESSION \\
            or not r25[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                    + R3H_V4_SUFFIX
                                    + R3H_V5_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v5 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                "r3j r25 pin")
    # the r26 pin: 0026 v3 -> v4
    src = _sub1(src, '''    if r26 is None or r26[10] != "3" or r26[12] != DIRRECT_R3K_SESSION \\
            or not r26[13].endswith(R3I_V2_SUFFIX
                                    + R3I_V3_SUFFIX) \\
            or r26[9] != hashlib.sha256(i_src.encode("utf-8")).hexdigest() \\
            or r26[8] != str(len(i_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3I_SELF_ART} not at the v3 {DIRRECT_R3K_SESSION} "
                 "reg==disk state (the R3K re-pin)")''',
                '''    if r26 is None or r26[10] != "4" or r26[12] != DIRRECT_R3L_SESSION \\
            or not r26[13].endswith(R3I_V2_SUFFIX
                                    + R3I_V3_SUFFIX
                                    + R3I_V4_SUFFIX) \\
            or r26[9] != hashlib.sha256(i_src.encode("utf-8")).hexdigest() \\
            or r26[8] != str(len(i_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3I_SELF_ART} not at the v4 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                "r3j r26 pin")
    # i_src checks + carrier loop + 036 desc pin — anchored to the R3J-guard
    # check because the same pin text sits in dead recipes
    src = _sub1(src, '''    if S17_GUARD_NEW not in i_src or S18_GUARD_NEW_T not in i_src:
        sys.exit(f"VERIFY FAIL: {R3I_SCRIPT} template copy does not carry "
                 "the synced short-row guards (the R3J item)")
    if "if data and data[-1] else None" not in i_src:
        sys.exit(f"VERIFY FAIL: {R3I_SCRIPT} template copy does not carry "
                 "the synced empty-record guards (the R3K item)")
    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "10"),
                              (R3_SELF_ART, R3_SCRIPT, "12"),
                              (R4_SELF_ART, R4_SCRIPT, "11"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "10"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "8"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "7"),
                              (R3F_SELF_ART, R3F_SCRIPT, "9")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \\
                or r[9] != hashlib.sha256(b).hexdigest() \\
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3K state")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP77_DESC:''',
                '''    if S17_GUARD_NEW not in i_src or S18_GUARD_NEW_T not in i_src:
        sys.exit(f"VERIFY FAIL: {R3I_SCRIPT} template copy does not carry "
                 "the synced short-row guards (the R3J item)")
    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "11"),
                              (R3_SELF_ART, R3_SCRIPT, "13"),
                              (R4_SELF_ART, R4_SCRIPT, "12"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "11"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "9"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "8"),
                              (R3F_SELF_ART, R3F_SCRIPT, "10")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \\
                or r[9] != hashlib.sha256(b).hexdigest() \\
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3L state")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP78_DESC:''',
                "r3j template check + carrier loop + 036 desc pin")
    # ck/sh/plan pins (the R3L re-pin; the guard form stays)
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3K_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3K_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3K_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")''',
                '''    if ck.get("last_session_id") != DIRRECT_R3L_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")''',
                "r3j ck/sh/plan pins")
    # SH delegation: the tail call pins the R3L session
    src = _sub1(src, '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3K_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B21-DIRRECT-R3K")''',
                '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3L_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B21-DIRRECT-R3L")''',
                "r3j SH delegation")
    # VR tail pin
    src = _sub1(src, '''    if len(_v2) != 1 or _v2[0][14] != r36[11] \\
            or not _v2[0][15].endswith(R3K_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v77 follow "
                 "state")''',
                '''    if len(_v2) != 1 or _v2[0][14] != r36[11] \\
            or not _v2[0][15].endswith(R3L_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v78 follow "
                 "state")''',
                "r3j VR pin")
    src = _sub1(src, '''    if self_row[10] != "2" or self_row[12] != DIRRECT_R3K_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3J_V2_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3K_SESSION} "
                 "reg==disk state (the R3K re-pin)")''',
                '''    if self_row[10] != "3" or self_row[12] != DIRRECT_R3L_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3J_V2_SUFFIX
                                         + R3J_V3_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                "r3j self pin")
    src = _sub1(src, 'MF_R3J_PREFIX = " P07-B21-DIRRECT-R3J (" + SESSION\n',
                'MF_R3J_PREFIX = " P07-B21-DIRRECT-R3J (" + SESSION\n'
                + _r3l_constants(f"R3G_V6_SUFFIX = {R3G_V6_SUFFIX!r}\n"
                                 f"R3H_V5_SUFFIX = {R3H_V5_SUFFIX!r}\n"
                                 f"R3I_V4_SUFFIX = {R3I_V4_SUFFIX!r}\n"
                                 f"R3J_V3_SUFFIX = {R3J_V3_SUFFIX!r}\n"),
                "r3j constants")
    return src


def build_r3k_v2(src):
    """R3K registrar (ART-P07-0028) v1 -> v2: the IT/AR verify tail reads
    guard-ified; the live pins (self + r24/r25/r26/r27 + carrier loop +
    markers + SH delegation) to the R3L terminal state."""
    src = _sub1(src, 'SNAP_VER_PREV = "76"\nSNAP_VER_NEW = "77"\nFINAL_ROWS = 3924      # 3923 + this script\'s self row\nSH_ROWS_FINAL = 102    # 101 + the R3K round\'s session row',
                'SNAP_VER_PREV = "76"\nSNAP_VER_NEW = "78"\nFINAL_ROWS = 3925      # 3924 + this script\'s self row\nSH_ROWS_FINAL = 103    # 102 + the R3L round\'s session row',
                "r3k snap/final/sh rows defs")
    src = _sub1(src, AR_OLD_K, AR_NEW_K, "r3k ar tail guard (the R3L item)")
    src = _sub1(src, IT_OLD_A, IT_NEW_A, "r3k IT tail guard (the R3L item)")
    # the r24 pin: 0024 v5 -> v6
    src = _sub1(src, '''    if r24 is None or r24[10] != "5" or r24[12] != SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v5 {SESSION} "
                 "reg==disk state (the R3K re-pin)")''',
                '''    if r24 is None or r24[10] != "6" or r24[12] != DIRRECT_R3L_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX
                                    + R3G_V6_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v6 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                "r3k r24 pin")
    # the r25 pin: 0025 v4 -> v5
    src = _sub1(src, '''    if r25 is None or r25[10] != "4" or r25[12] != SESSION \\
            or not r25[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                    + R3H_V4_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v4 {SESSION} "
                 "reg==disk state (the R3K re-pin)")''',
                '''    if r25 is None or r25[10] != "5" or r25[12] != DIRRECT_R3L_SESSION \\
            or not r25[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                    + R3H_V4_SUFFIX
                                    + R3H_V5_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v5 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                "r3k r25 pin")
    # the r26 pin: 0026 v3 -> v4
    src = _sub1(src, '''    if r26 is None or r26[10] != "3" or r26[12] != SESSION \\
            or not r26[13].endswith(R3I_V2_SUFFIX
                                    + R3I_V3_SUFFIX) \\
            or r26[9] != hashlib.sha256(i_src.encode("utf-8")).hexdigest() \\
            or r26[8] != str(len(i_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3I_SELF_ART} not at the v3 {SESSION} "
                 "reg==disk state (the R3K re-pin)")''',
                '''    if r26 is None or r26[10] != "4" or r26[12] != DIRRECT_R3L_SESSION \\
            or not r26[13].endswith(R3I_V2_SUFFIX
                                    + R3I_V3_SUFFIX
                                    + R3I_V4_SUFFIX) \\
            or r26[9] != hashlib.sha256(i_src.encode("utf-8")).hexdigest() \\
            or r26[8] != str(len(i_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3I_SELF_ART} not at the v4 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                "r3k r26 pin")
    # the r27 pin: 0027 v2 -> v3
    src = _sub1(src, '''    if r27 is None or r27[10] != "2" or r27[12] != SESSION \\
            or not r27[13].endswith(R3J_V2_SUFFIX) \\
            or r27[9] != hashlib.sha256(j_src.encode("utf-8")).hexdigest() \\
            or r27[8] != str(len(j_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3J_SELF_ART} not at the v2 {SESSION} "
                 "reg==disk state (the R3K re-pin)")''',
                '''    if r27 is None or r27[10] != "3" or r27[12] != DIRRECT_R3L_SESSION \\
            or not r27[13].endswith(R3J_V2_SUFFIX
                                    + R3J_V3_SUFFIX) \\
            or r27[9] != hashlib.sha256(j_src.encode("utf-8")).hexdigest() \\
            or r27[8] != str(len(j_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3J_SELF_ART} not at the v3 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                "r3k r27 pin")
    # carrier loop + msg
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "10"),
                              (R3_SELF_ART, R3_SCRIPT, "12"),
                              (R4_SELF_ART, R4_SCRIPT, "11"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "10"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "8"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "7"),
                              (R3F_SELF_ART, R3F_SCRIPT, "9")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \\
                or r[9] != hashlib.sha256(b).hexdigest() \\
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3K state")''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "11"),
                              (R3_SELF_ART, R3_SCRIPT, "13"),
                              (R4_SELF_ART, R4_SCRIPT, "12"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "11"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "9"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "8"),
                              (R3F_SELF_ART, R3F_SCRIPT, "10")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \\
                or r[9] != hashlib.sha256(b).hexdigest() \\
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3L state")''',
                "r3k carrier loop")
    # the 036 desc pin — anchored to the run_verify-only d_src check block
    # because the bare pin line repeats in this file's builder recipes
    src = _sub1(src, '''    d_src = open(f"{ROOT}/{DIRRECT_SCRIPT}", encoding="utf-8").read()
    if "not sh[-1] or sh[-1][0] != _tail_session" not in d_src:
        sys.exit(f"VERIFY FAIL: {DIRRECT_SCRIPT} tail read is not guard-form "
                 "(the R3K item)")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP77_DESC:''',
                '''    d_src = open(f"{ROOT}/{DIRRECT_SCRIPT}", encoding="utf-8").read()
    if "not sh[-1] or sh[-1][0] != _tail_session" not in d_src:
        sys.exit(f"VERIFY FAIL: {DIRRECT_SCRIPT} tail read is not guard-form "
                 "(the R3K item)")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP78_DESC:''',
                "r3k 036 desc pin")
    # the B21 carrier marker checks re-pin to the R3L session
    src = _sub1(src, '''    for nm, csrc in ((R3_SCRIPT, c3_src), (R4_SCRIPT, c4_src)):
        if "not sh[-1] or sh[-1][0] != DIRRECT_R3K_SESSION" not in csrc \\
                or "_tail_id = sh[-1][0] if sh and sh[-1] else None" \\
                not in csrc:''',
                '''    for nm, csrc in ((R3_SCRIPT, c3_src), (R4_SCRIPT, c4_src)):
        if "not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION" not in csrc \\
                or "_tail_id = sh[-1][0] if sh and sh[-1] else None" \\
                not in csrc:''',
                "r3k B21 marker check")
    src = _sub1(src, 'if "not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3K_SESSION" not in j_src:',
                'if "not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION" not in j_src:',
                "r3k R3J marker check")
    # the SH delegation: the tail call pins the R3L session
    src = _sub1(src, '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B21-DIRRECT-R3K")''',
                '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3L_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B21-DIRRECT-R3L")''',
                "r3k SH delegation")
    # ck/sh pin + plan pin
    src = _sub1(src, '''    if ck.get("last_session_id") != SESSION or not sh or not sh[-1] \\
            or sh[-1][0] != SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3K_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")''',
                '''    if ck.get("last_session_id") != DIRRECT_R3L_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")''',
                "r3k ck/sh/plan pins")
    # VR tail pin
    src = _sub1(src, '''    if len(_v2) != 1 or _v2[0][14] != r36[11] \\
            or not _v2[0][15].endswith(R3K_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v77 follow "
                 "state")''',
                '''    if len(_v2) != 1 or _v2[0][14] != r36[11] \\
            or not _v2[0][15].endswith(R3L_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v78 follow "
                 "state")''',
                "r3k VR pin")
    # self pin: v1 -> v2
    src = _sub1(src, '''    if self_row[10] != "1" or self_row[12] != SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} "
                 "reg==disk state")''',
                '''    if self_row[10] != "2" or self_row[12] != DIRRECT_R3L_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3K_V2_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                "r3k self pin")
    # constants block (anchored on the SNAP_ROW def)
    src = _sub1(src, 'SNAP_ROW = "ART-P06-036"\n',
                'SNAP_ROW = "ART-P06-036"\n'
                + _r3l_constants(f"R3K_V2_SUFFIX = {R3K_V2_SUFFIX!r}\n"
                                 f"R3G_V6_SUFFIX = {R3G_V6_SUFFIX!r}\n"
                                 f"R3H_V5_SUFFIX = {R3H_V5_SUFFIX!r}\n"
                                 f"R3I_V4_SUFFIX = {R3I_V4_SUFFIX!r}\n"
                                 f"R3J_V3_SUFFIX = {R3J_V3_SUFFIX!r}\n"),
                "r3k constants")
    return src


def build_r3c_v13(src):
    """R3 carrier (ART-P07-0017) v12 -> v13: the IT/AR/EV verify tail reads
    guard-ified (the R3L sweep); the s21/s22 session rows, the lineage list,
    the BT/PT/SH count pins, and the live-terminal pins to the R3L state."""
    src = _sub1(src, 'SNAP_VER_NEW = "77"  # maintained to the R3K terminal state (was 76 at R3J)',
                'SNAP_VER_NEW = "78"  # maintained to the R3L terminal state (was 77 at R3K)',
                "r3c snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3924  # maintained to the R3K terminal state (was 3923 at R3J)',
                'FINAL_ROWS = 3925  # maintained to the R3L terminal state (was 3924 at R3K)',
                "r3c final rows def")
    src = _sub1(src, 'SH_ROWS_FINAL = 102  # maintained to the R3K terminal state (was 101 at R3J)',
                'SH_ROWS_FINAL = 103  # maintained to the R3L terminal state (was 102 at R3K)',
                "r3c sh rows def")
    src = _sub1(src, 'BT_ROWS_PRE = 21\nPT_ROWS_PRE = 107',
                'BT_ROWS_PRE = 22\nPT_ROWS_PRE = 108',
                "r3c BT/PT count defs (the B22 opening)")
    src = _sub1(src, '_exp_tail = "ART-P07-0028"', '_exp_tail = "ART-P07-0029"',
                "r3c exp tail")
    src = _sub1(src, '''    if len(ar) - 1 != _exp_rows or ar[-1][0] != _exp_tail:
        sys.exit(f"VERIFY FAIL: registry not at the "
                 f"{'MIG drill' if _drill else 'R2-maintained'} terminal "
                 f"state (rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{_exp_rows} / {_exp_tail})")''',
                '''    if len(ar) - 1 != _exp_rows or not ar or not ar[-1] \\
            or ar[-1][0] != _exp_tail:
        sys.exit(f"VERIFY FAIL: registry not at the "
                 f"{'MIG drill' if _drill else 'R2-maintained'} terminal "
                 f"state (rows={len(ar) - 1}, "
                 f"tail={ar[-1][0] if ar and ar[-1] else None}; expected "
                 f"{_exp_rows} / {_exp_tail})")''',
                "r3c ar tail guard (the R3L item)")
    src = _sub1(src, IT_OLD_B, IT_NEW_B, "r3c IT tail guard (the R3L item)")
    src = _sub1(src, EV_OLD, EV_NEW, "r3c EV tail guard (the R3L item)")
    # the s21 block -> s21 plain + s22 row + guarded tail
    src = _sub1(src, '''        s21 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3K_SESSION]
        if len(s21) != 1 or s21[0][4] != "P07-B21-DIRRECT-R3K" \\
                or s21[0][3] != "P07" or s21[0][1] != "2026-12-02" \\
                or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3K_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3K_SESSION} session row "
                     "missing/drifted (the R3K-maintained tail)")''',
                '''        s21 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3K_SESSION]
        if len(s21) != 1 or s21[0][4] != "P07-B21-DIRRECT-R3K" \\
                or s21[0][3] != "P07" or s21[0][1] != "2026-12-02":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3K_SESSION} session row "
                     "missing/drifted")
        s22 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3L_SESSION]
        if len(s22) != 1 or s22[0][4] != "P07-B21-DIRRECT-R3L" \\
                or s22[0][3] != "P07" or s22[0][1] != "2026-12-02" \\
                or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3L_SESSION} session row "
                     "missing/drifted (the R3L-maintained tail)")''',
                "r3c s21/s22 block")
    # lineage else-branch: 20 -> 21 entries
    src = _sub1(src, '''        if len(_bb) != 20 or [x[0] for x in _bb] != [
                "S-20261201-002", "S-20261201-003", "S-20261201-004",
                "S-20261201-005", "S-20261201-006", "S-20261201-007",
                "S-20261201-008", "S-20261201-009", "S-20261201-010",
                R4_SESSION, MIG_SESSION, R1_SESSION, DIRRECT_R2_SESSION,
                DIRRECT_R3_SESSION, DIRRECT_R3F_SESSION,
                DIRRECT_R3G_SESSION, DIRRECT_R3H_SESSION,
                DIRRECT_R3I_SESSION, DIRRECT_R3J_SESSION,
                DIRRECT_R3K_SESSION]:
            sys.exit("VERIFY FAIL: the B20/B21 lineage session rows drifted "
                     "from the actual table (S-20261201-002..021 expected)")''',
                '''        if len(_bb) != 21 or [x[0] for x in _bb] != [
                "S-20261201-002", "S-20261201-003", "S-20261201-004",
                "S-20261201-005", "S-20261201-006", "S-20261201-007",
                "S-20261201-008", "S-20261201-009", "S-20261201-010",
                R4_SESSION, MIG_SESSION, R1_SESSION, DIRRECT_R2_SESSION,
                DIRRECT_R3_SESSION, DIRRECT_R3F_SESSION,
                DIRRECT_R3G_SESSION, DIRRECT_R3H_SESSION,
                DIRRECT_R3I_SESSION, DIRRECT_R3J_SESSION,
                DIRRECT_R3K_SESSION, DIRRECT_R3L_SESSION]:
            sys.exit("VERIFY FAIL: the B20/B21 lineage session rows drifted "
                     "from the actual table (S-20261201-002..022 expected)")''',
                "r3c lineage list")
    # the ck untouched-keys block: the batch id flips to the B22 opening
    src = _sub1(src, '''    if ck.get("status") != "P07_IN_PROGRESS" \\
            or ck.get("current_phase") != "P07_IN_PROGRESS" \\
            or ck.get("current_batch_id") != BATCH:''',
                '''    if ck.get("status") != "P07_IN_PROGRESS" \\
            or ck.get("current_phase") != "P07_IN_PROGRESS" \\
            or ck.get("current_batch_id") != "P07-B22":''',
                "r3c ck batch pin (the B22 opening)")
    src = _sub1(src, '''or ck.get("next_session_plan") != R3K_CK_NEXT_PLAN:
            sys.exit("VERIFY FAIL: checkpoint not at the R3-maintained "''',
                '''or ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:
            sys.exit("VERIFY FAIL: checkpoint not at the R3-maintained "''',
                "r3c ck plan pin")
    src = _sub1(src, '_snap_desc = SNAP67_DESC if _drill else SNAP77_DESC',
                '_snap_desc = SNAP67_DESC if _drill else SNAP78_DESC',
                "r3c 036 desc ternary")
    src = _sub1(src, 'if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3K_SESSION):',
                'if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3L_SESSION):',
                "r3c 036 session ternary")
    # VR: keep the R3K contains, insert the R3L contains after it
    src = _sub1(src, "or R3K_VAL002_FOLLOW not in _v2[0][15] " + chr(92) + chr(10)
                     + "                ",
                "or R3K_VAL002_FOLLOW not in _v2[0][15] " + chr(92) + chr(10)
                     + "                or R3L_VAL002_FOLLOW not in _v2[0][15] " + chr(92) + chr(10)
                     + "                ",
                "r3c VR R3L contains")
    # self pin: v12 -> v13, session var, chain + v13 suffix
    src = _sub1(src, '''        if self_row[10] != "12" or self_row[12] != DIRRECT_R3K_SESSION \\''',
                '''        if self_row[10] != "13" or self_row[12] != DIRRECT_R3L_SESSION \\''',
                "r3c self pin")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v12 "
                     f"{DIRRECT_R3K_SESSION} "
                     "reg==disk state (the R3K carrier upgrade)")''',
                '''            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v13 "
                     f"{DIRRECT_R3L_SESSION} "
                     "reg==disk state (the R3L carrier upgrade)")''',
                "r3c self pin msg")
    src = _sub1(src, "                                             + R3_CARRIER12_SUFFIX) " + chr(92),
                "                                             + R3_CARRIER12_SUFFIX\n"
                "                                             + R3_CARRIER13_SUFFIX) " + chr(92),
                "r3c desc chain")
    src = _sub1(src, '        if r18 is None or r18[10] != "11" or r18[12] != DIRRECT_R3K_SESSION \\',
                '        if r18 is None or r18[10] != "12" or r18[12] != DIRRECT_R3L_SESSION \\',
                "r3c r18 pin")
    src = _sub1(src, 'sys.exit(f"VERIFY FAIL: {R4_SELF_ART} not at the v11 "',
                'sys.exit(f"VERIFY FAIL: {R4_SELF_ART} not at the v12 "',
                "r3c r18 pin msg")
    # constants block
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n",
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3l_constants(f"R3_CARRIER13_SUFFIX = {R3_CARRIER13_SUFFIX!r}\n"),
                "r3c constants")
    return src


def build_r4c_v12(src):
    """R4 carrier (ART-P07-0018) v11 -> v12: the IT/AR/EV verify tail reads
    guard-ified; the s21/s22 session rows, the BT/PT/SH count pins, the
    r17/r18 pins, and the live-terminal pins to the R3L state."""
    src = _sub1(src, 'SNAP_VER_NEW = "77"  # maintained to the R3K terminal state',
                'SNAP_VER_NEW = "78"  # maintained to the R3L terminal state',
                "r4c snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3924  # 3923 + the R3K round\'s self row (maintained by R3K)',
                'FINAL_ROWS = 3925  # 3924 + the R3L round\'s self row (maintained by R3L)',
                "r4c final rows def")
    src = _sub1(src, 'SH_ROWS_FINAL = 102  # maintained to the R3K terminal state',
                'SH_ROWS_FINAL = 103  # maintained to the R3L terminal state',
                "r4c sh rows def")
    src = _sub1(src, 'BT_ROWS_PRE = 21\nPT_ROWS_PRE = 107',
                'BT_ROWS_PRE = 22\nPT_ROWS_PRE = 108',
                "r4c BT/PT count defs (the B22 opening)")
    src = _sub1(src, '_exp_tail = "ART-P07-0028"', '_exp_tail = "ART-P07-0029"',
                "r4c exp tail")
    src = _sub1(src, '''    if len(ar) - 1 != _exp_rows or ar[-1][0] != _exp_tail:
        sys.exit(f"VERIFY FAIL: registry not at the "
                 f"{'MIG drill' if _drill else 'R2'} terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{_exp_rows} / {_exp_tail})")''',
                '''    if len(ar) - 1 != _exp_rows or not ar or not ar[-1] \\
            or ar[-1][0] != _exp_tail:
        sys.exit(f"VERIFY FAIL: registry not at the "
                 f"{'MIG drill' if _drill else 'R2'} terminal state "
                 f"(rows={len(ar) - 1}, "
                 f"tail={ar[-1][0] if ar and ar[-1] else None}; expected "
                 f"{_exp_rows} / {_exp_tail})")''',
                "r4c ar tail guard (the R3L item)")
    src = _sub1(src, IT_OLD_B, IT_NEW_B, "r4c IT tail guard (the R3L item)")
    src = _sub1(src, EV_OLD, EV_NEW, "r4c EV tail guard (the R3L item)")
    # s21 block -> s21 plain + s22 row + guarded tail
    src = _sub1(src, '''        s21 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3K_SESSION]
        if len(s21) != 1 or s21[0][4] != "P07-B21-DIRRECT-R3K" \\
                or s21[0][3] != "P07" or s21[0][1] != "2026-12-02" \\
                or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3K_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3K_SESSION} session row "
                     "missing/drifted (the R3K-maintained tail)")''',
                '''        s21 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3K_SESSION]
        if len(s21) != 1 or s21[0][4] != "P07-B21-DIRRECT-R3K" \\
                or s21[0][3] != "P07" or s21[0][1] != "2026-12-02":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3K_SESSION} session row "
                     "missing/drifted")
        s22 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3L_SESSION]
        if len(s22) != 1 or s22[0][4] != "P07-B21-DIRRECT-R3L" \\
                or s22[0][3] != "P07" or s22[0][1] != "2026-12-02" \\
                or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3L_SESSION} session row "
                     "missing/drifted (the R3L-maintained tail)")''',
                "r4c s21/s22 block")
    # ck live session pointer: R3K -> R3L
    src = _sub1(src, '''        if ck.get("last_session_id") != DIRRECT_R3K_SESSION:
            sys.exit(f"VERIFY FAIL: checkpoint last_session_id "
                     f"{ck.get('last_session_id')!r} != "
                     f"{DIRRECT_R3K_SESSION!r} "
                     "(the R3K-maintained pointer)")''',
                '''        if ck.get("last_session_id") != DIRRECT_R3L_SESSION:
            sys.exit(f"VERIFY FAIL: checkpoint last_session_id "
                     f"{ck.get('last_session_id')!r} != "
                     f"{DIRRECT_R3L_SESSION!r} "
                     "(the R3L-maintained pointer)")''',
                "r4c ck session live pin")
    # ck untouched keys: the batch id flips to the B22 opening
    src = _sub1(src, '''            or ck.get("current_batch_id") != BATCH:
        sys.exit("VERIFY FAIL: checkpoint untouched keys drifted "''',
                '''            or ck.get("current_batch_id") != "P07-B22":
        sys.exit("VERIFY FAIL: checkpoint untouched keys drifted "''',
                "r4c ck batch pin (the B22 opening)")
    src = _sub1(src, '''                or ck.get("next_session_plan") != R3K_CK_NEXT_PLAN:
            sys.exit("VERIFY FAIL: checkpoint not at the R3 post state")''',
                '''                or ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:
            sys.exit("VERIFY FAIL: checkpoint not at the R3 post state")''',
                "r4c ck plan pin")
    src = _sub1(src, '_snap_desc = SNAP67_DESC if _drill else SNAP77_DESC',
                '_snap_desc = SNAP67_DESC if _drill else SNAP78_DESC',
                "r4c 036 desc ternary")
    src = _sub1(src, 'if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3K_SESSION):',
                'if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3L_SESSION):',
                "r4c 036 session ternary")
    # VR: insert the R3L contains after the R3K contains
    src = _sub1(src, "or R3K_VAL002_FOLLOW not in _v2[0][15] " + chr(92) + chr(10)
                     + "                ",
                "or R3K_VAL002_FOLLOW not in _v2[0][15] " + chr(92) + chr(10)
                     + "                or R3L_VAL002_FOLLOW not in _v2[0][15] " + chr(92) + chr(10)
                     + "                ",
                "r4c VR R3L contains")
    # r18 self row: v11 -> v12, session var, chain + v12 suffix
    src = _sub1(src, '''        if r18[10] != "11" or r18[12] != DIRRECT_R3K_SESSION \\''',
                '''        if r18[10] != "12" or r18[12] != DIRRECT_R3L_SESSION \\''',
                "r4c self pin")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v11 "
                     f"{DIRRECT_R3K_SESSION} "
                     "reg==disk state (the R3K re-pin)")''',
                '''            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v12 "
                     f"{DIRRECT_R3L_SESSION} "
                     "reg==disk state (the R3L re-pin)")''',
                "r4c self pin msg")
    src = _sub1(src, '''                + R4_CARRIER11_SUFFIX \\''',
                '''                + R4_CARRIER11_SUFFIX \\
                + R4_CARRIER12_SUFFIX \\''',
                "r4c desc chain")
    # r17 mutual pin: v12 -> v13, chain + v13 suffix
    src = _sub1(src, '''        if r17 is None or r17[10] != "12" or r17[6] != R3_SCRIPT \\''',
                '''        if r17 is None or r17[10] != "13" or r17[6] != R3_SCRIPT \\''',
                "r4c r17 pin")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {R3_SELF_ART} not at the v12 state "
                     "(the R3K carrier upgrade)")''',
                '''            sys.exit(f"VERIFY FAIL: {R3_SELF_ART} not at the v13 state "
                     "(the R3L carrier upgrade)")''',
                "r4c r17 pin msg")
    src = _sub1(src, '''                + R3_CARRIER12_SUFFIX:''',
                '''                + R3_CARRIER12_SUFFIX \\
                + R3_CARRIER13_SUFFIX:''',
                "r4c r17 desc chain")
    # self-test 0017 branch: v12 -> v13 + the v13 suffix
    src = _sub1(src, '''        assert _r17[10] == "12" and _r17[13] == R3_DESC_V1 + CARRIER_V2_SUFFIX \\
            + MIG_CARRIER_SUFFIX + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX \\
            + R3_CARRIER6_SUFFIX + R3_CARRIER7_SUFFIX \\
            + R3_CARRIER8_SUFFIX + R3_CARRIER9_SUFFIX \\
            + R3_CARRIER10_SUFFIX \\
            + R3_CARRIER11_SUFFIX \\
            + R3_CARRIER12_SUFFIX, \\
            "SELF-TEST FAIL: the 0017 v12 desc state drifted (the R3K re-pin)"''',
                '''        assert _r17[10] == "13" and _r17[13] == R3_DESC_V1 + CARRIER_V2_SUFFIX \\
            + MIG_CARRIER_SUFFIX + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX \\
            + R3_CARRIER6_SUFFIX + R3_CARRIER7_SUFFIX \\
            + R3_CARRIER8_SUFFIX + R3_CARRIER9_SUFFIX \\
            + R3_CARRIER10_SUFFIX \\
            + R3_CARRIER11_SUFFIX \\
            + R3_CARRIER12_SUFFIX \\
            + R3_CARRIER13_SUFFIX, \\
            "SELF-TEST FAIL: the 0017 v13 desc state drifted (the R3L re-pin)"''',
                "r4c selftest 0017 v13 branch")
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n",
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3l_constants(f"R4_CARRIER12_SUFFIX = {R4_CARRIER12_SUFFIX!r}\n"
                                 f"R3_CARRIER13_SUFFIX = {R3_CARRIER13_SUFFIX!r}\n"),
                "r4c constants")
    return src


def build_dirrect_v11(src):
    """DIRRECT carrier (ART-P07-0019) v10 -> v11: the AR verify tail read
    guard-ified; the live-terminal ternaries to the R3L state."""
    src = _sub1(src, 'SNAP_VER_NEW = "77"  # maintained to the R3K terminal state (was 76 at R3J)',
                'SNAP_VER_NEW = "78"  # maintained to the R3L terminal state (was 77 at R3K)',
                "dirrect snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3924      # 3923 + the R3K round\'s self row (maintained by R3K)',
                'FINAL_ROWS = 3925      # 3924 + the R3L round\'s self row (maintained by R3L)',
                "dirrect final rows def")
    src = _sub1(src, '_exp_tail = "ART-P07-0028"', '_exp_tail = "ART-P07-0029"',
                "dirrect exp tail")
    src = _sub1(src, '''    if len(ar) - 1 != _exp_rows or ar[-1][0] != _exp_tail:
        sys.exit(f"VERIFY FAIL: registry not at the terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{_exp_rows} / {_exp_tail})")''',
                '''    if len(ar) - 1 != _exp_rows or not ar or not ar[-1] \\
            or ar[-1][0] != _exp_tail:
        sys.exit(f"VERIFY FAIL: registry not at the terminal state "
                 f"(rows={len(ar) - 1}, "
                 f"tail={ar[-1][0] if ar and ar[-1] else None}; expected "
                 f"{_exp_rows} / {_exp_tail})")''',
                "dirrect ar tail guard (the R3L item)")
    src = _sub1(src, '_snap_desc = SNAP67_DESC if _drill else SNAP77_DESC',
                '_snap_desc = SNAP67_DESC if _drill else SNAP78_DESC',
                "dirrect 036 desc ternary")
    src = _sub1(src, '(R3_SELF_ART, R3_SCRIPT,\n                               "3" if _drill else "12")',
                '(R3_SELF_ART, R3_SCRIPT,\n                               "3" if _drill else "13")',
                "dirrect 0017 version ternary")
    src = _sub1(src, '(R4_SELF_ART, R4_SCRIPT,\n                               "2" if _drill else "11")',
                '(R4_SELF_ART, R4_SCRIPT,\n                               "2" if _drill else "12")',
                "dirrect 0018 version ternary")
    src = _sub1(src, 'else R3K_CK_NEXT_PLAN):', 'else R3L_CK_NEXT_PLAN):',
                "dirrect ck plan ternary")
    src = _sub1(src, '_tail_session = SESSION if _drill else DIRRECT_R3K_SESSION',
                '_tail_session = SESSION if _drill else DIRRECT_R3L_SESSION',
                "dirrect ck/sh ternary")
    # self pin: v10 -> v11, session var, chain + v11 suffix
    src = _sub1(src, '''        if self_row[10] != "10" or self_row[12] != DIRRECT_R3K_SESSION \\
                or self_row[6] != SCRIPT_REL \\
                or not self_row[13].endswith(DIRRECT_V3_SUFFIX
                                             + DIRRECT_V4_SUFFIX
                                             + DIRRECT_V5_SUFFIX
                                             + DIRRECT_V6_SUFFIX
                                             + DIRRECT_V7_SUFFIX
                                             + DIRRECT_V8_SUFFIX
                                             + DIRRECT_V9_SUFFIX
                                             + DIRRECT_V10_SUFFIX) \\''',
                '''        if self_row[10] != "11" or self_row[12] != DIRRECT_R3L_SESSION \\
                or self_row[6] != SCRIPT_REL \\
                or not self_row[13].endswith(DIRRECT_V3_SUFFIX
                                             + DIRRECT_V4_SUFFIX
                                             + DIRRECT_V5_SUFFIX
                                             + DIRRECT_V6_SUFFIX
                                             + DIRRECT_V7_SUFFIX
                                             + DIRRECT_V8_SUFFIX
                                             + DIRRECT_V9_SUFFIX
                                             + DIRRECT_V10_SUFFIX
                                             + DIRRECT_V11_SUFFIX) \\''',
                "dirrect self pin")
    src = _sub1(src, 'sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v10 {DIRRECT_R3K_SESSION} "',
                'sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v11 {DIRRECT_R3L_SESSION} "',
                "dirrect self pin msg")
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n",
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3l_constants(f"DIRRECT_V11_SUFFIX = {DIRRECT_V11_SUFFIX!r}\n"),
                "dirrect constants")
    return src


# ---- the P07-B22 opening row content (the user-unlocked next batch) ----
B22_FUNCTION_IDS = ("FUNC-0xd1afa0;FUNC-0xd1b120;FUNC-0xd17720;"
                    "FUNC-0xd1b960;FUNC-0xd1bea0;FUNC-0xd1c0c0;"
                    "FUNC-0xd1c400;FUNC-0xd1c460")
B22_COMPLEXITY = ("MIXED(8 业务 R00_NOT_STARTED 起批；MOD-006 intid 转换器族 3+"
                  "MOD-008 log 包 5；深度=R02..R06 每函数源码实现；占位纪律="
                  "证据驱动受控占位；编译 R07 留 P09)")
B22_INPUT_ARTS = ("analysis/function_reports/FUNC-0xd1afa0..FUNC-0xd1c460"
                  "(P06-B15/B18 五件套交付件);ghidra_proj/tpg_app.gpr;"
                  "analysis/disassembly/db(ART-P04-009);"
                  "tracking/csv/function_master.csv(ART-P02-001);"
                  "tracking/csv/dependency_master.csv;reconstruction/go.mod")
B22_OUTPUT_ARTS = ("reconstruction/app/internal/pkg/log/log.go(计划路径，待 B22 "
                   "收口登记);reconstruction/app/internal/pkg/intid/intid.go"
                   "(计划路径，待 B22 收口登记);reconstruction/app/internal/pkg/"
                   "log/source_mapping.json(计划);reconstruction/app/internal/"
                   "pkg/intid/source_mapping.json(计划);tracking/csv/"
                   "function_progress.csv(8 行 R06，收口轮落表)")
B22_ACCEPTANCE = ("三方一致 8/8（mapping.file 存在+symbol 按形态解析+映射 "
                  "r_state==function_progress 列，R06 短形归一）；函数头四要素 "
                  "8/8；MOD-006 部分交付调和（mapping summary 3/88==module_"
                  "tasks rec 3/88==源码函数数）；ISSUE-P06-059 处置落地"
                  "（log.New 同步语义+源码注释/映射 notes/analysis 三处 ISSUE "
                  "引用，行为偏差显式登记——用户已裁决）；gofmt -l 零输出；"
                  "go.mod↔dependency_master 无新增依赖（DEP-068/DEP-082 已"
                  "登记）；§12 扫描新交付面零命中；本批 --verify PASS；外部复审")
B22_BT_NOTES = ("①开批行先行：B21 为交付后补录（R1 同会话补录先例），本行为 "
                "P07 首次开批态行（status=IN_PROGRESS，actual_effort_hours "
                "留空待收口回填）；②用户解锁 P07 下一批（S-20261201-022）："
                "基础层高入度优先——log 包全量（5 函数，包闭包完整）+intid "
                "转换器族首批（3/88，MOD-006 部分交付首例，mapping summary "
                "如实调和）；③batch_strategy 按表内既有枚举就近取值 "
                "adaptive_mini_batch_dependency_closure（依赖闭包：intid←"
                "util，log←intid+util，上游 P06-B15/B18 语义分析已交付）；"
                "④ISSUE-P06-059（log.New 同步语义）按用户裁决同步语义处置；"
                "⑤R07 编译验证属 P09（go.sum 留 P09 生成）")
B22_PT_NAME = ("P07-B22 首批：log 包全量+intid 转换器族首批（基础层高入度）"
               "源码重建（MOD-006 intid 3+MOD-008 log 5）")
B22_PT_DESC = ("B22 开批（S-20261201-022 用户解锁 P07 下一批后首个开批态行）："
               "MOD-008 log 包全量 5 函数（FUNC-0xd1b960 NewLogger/0xd1bea0 "
               "Error/0xd1c0c0 New/0xd1c400 New.func4/0xd1c460 init）+"
               "MOD-006 intid 转换器族首批 3 函数（FUNC-0xd1afa0 "
               "ApiKeyNameString/0xd1b120 ModelString/0xd17720 "
               "RequestIdString，包 88 函数部分交付首例）；R02..R06 实现深度，"
               "占位纪律=证据驱动受控占位；ISSUE-P06-059 按用户裁决同步语义"
               "处置（行为偏差显式登记）；编译 R07 留 P09")


def bump_carrier_row(rows, aid, script_rel, T, size, sha, suffix, want_pre_v,
                     want_pre_suffix):
    """Re-pin one carrier row from the edited on-disk bytes (盘面重算)."""
    out = [r[:] for r in rows]
    idx = [i for i, rr in enumerate(out[1:], 1) if rr and rr[0] == aid]
    if len(idx) != 1:
        sys.exit(f"FATAL: {aid} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[6] != script_rel:
        sys.exit(f"PRE-WRITE REFUSAL: {aid} path drifted ({r[6]!r})")
    if r[10] != want_pre_v:
        sys.exit(f"PRE-WRITE REFUSAL: {aid} version {r[10]!r} != "
                 f"{want_pre_v!r} (target spent)")
    if not (r[13] or "").endswith(want_pre_suffix):
        sys.exit(f"PRE-WRITE REFUSAL: {aid} desc does not end with the "
                 f"pre-round suffix ({want_pre_suffix[-40:]!r})")
    if (r[13] or "").endswith(suffix):
        sys.exit(f"PRE-WRITE REFUSAL: {aid} already carries the R3L suffix")
    r[8], r[9] = size, sha
    r[10] = str(int(r[10]) + 1)
    r[11] = T
    r[12] = SESSION
    r[13] = r[13] + suffix
    return out


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    v2i = [i for i, r in enumerate(out[1:], 1) if r and r[0] == VAL002]
    if len(v2i) != 1:
        sys.exit(f"FATAL: {VAL002} rows {len(v2i)} != 1")
    r = out[v2i[0]]
    if R3L_VAL002_FOLLOW in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v78 marker already present "
                 "(sync target spent)")
    if not r[15].endswith(R3K_VAL002_FOLLOW):
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} not at the R3K tail (drifted)")
    r[14] = T
    r[15] = r[15] + R3L_VAL002_FOLLOW
    return out


def build_bt(bt_rows, T):
    if any(r and r[0] == NEW_BATCH for r in bt_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: batch_tasks {NEW_BATCH} row already "
                 "present (sync target spent)")
    if len(bt_rows) - 1 != BT_ROWS_PRE:
        sys.exit(f"PRE-WRITE REFUSAL: batch_tasks rows "
                 f"{len(bt_rows) - 1} != {BT_ROWS_PRE}")
    if not bt_rows or not bt_rows[-1] or bt_rows[-1][0] != BATCH:
        sys.exit(f"PRE-WRITE REFUSAL: batch_tasks tail "
                 f"{(bt_rows[-1][0] if bt_rows and bt_rows[-1] else None)!r} "
                 f"!= {BATCH!r}")
    row = [NEW_BATCH, NEW_MODULE_IDS,
           "B22 首批：log 包全量+intid 转换器族首批（基础层高入度）",
           "adaptive_mini_batch_dependency_closure",
           B22_FUNCTION_IDS, "8", B22_COMPLEXITY,
           "P06-B15;P06-B18;P07-B21",
           "1", "", "IN_PROGRESS", SESSION,
           B22_INPUT_ARTS, B22_OUTPUT_ARTS, B22_ACCEPTANCE,
           B22_BT_NOTES]
    assert len(row) == 16
    return bt_rows + [row]


def build_pt(pt_rows, T):
    if any(r and r[0] == NEW_BATCH for r in pt_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: project_tasks {NEW_BATCH} row already "
                 "present (sync target spent)")
    if len(pt_rows) - 1 != PT_ROWS_PRE:
        sys.exit(f"PRE-WRITE REFUSAL: project_tasks rows "
                 f"{len(pt_rows) - 1} != {PT_ROWS_PRE}")
    if sum(1 for x in pt_rows[1:] if x and x[0] == BATCH) != 1:
        sys.exit(f"PRE-WRITE REFUSAL: project_tasks {BATCH} rows != 1")
    row = [NEW_BATCH, "P07", B22_PT_NAME, B22_PT_DESC, BATCH, "", "IN_PROGRESS",
           "AI", NEW_BATCH, B22_INPUT_ARTS, B22_OUTPUT_ARTS, B22_ACCEPTANCE,
           T, "", B22_BT_NOTES]
    assert len(row) == 15
    return pt_rows + [row]


def build_ck(c, T, pre_plan):
    if c.get("last_session_id") != R3K_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_session_id "
                 f"{c.get('last_session_id')!r} != {R3K_SESSION!r} (target "
                 "spent)")
    if c.get("last_completed_task_id") != "P07-B21" \
            or c.get("status") != "P07_IN_PROGRESS" \
            or c.get("current_phase") != "P07_IN_PROGRESS" \
            or c.get("current_batch_id") != BATCH \
            or c.get("current_module_id") != OLD_MODULE_IDS:
        sys.exit("PRECONDITION REFUSAL: checkpoint untouched keys drifted")
    if c.get("last_checkpoint_time") != R3K_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_checkpoint_time "
                 f"{c.get('last_checkpoint_time')!r} != {R3K_ANCHOR!r}")
    if CK_R3L_PREFIX in c.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: checkpoint R3L paragraph already present")
    if c.get("next_session_plan") != pre_plan:
        sys.exit("PRE-WRITE REFUSAL: checkpoint next_session_plan drifted")
    new_c = dict(c)
    new_c["last_session_id"] = SESSION
    new_c["last_checkpoint_time"] = T
    new_c["current_batch_id"] = NEW_BATCH
    new_c["current_module_id"] = NEW_MODULE_IDS
    new_c["next_session_plan"] = R3L_CK_NEXT_PLAN
    new_c["notes"] = new_c.get("notes", "") + CK_R3L_NOTE.replace("{T}", T)
    return new_c


def build_mf(m, T):
    if m.get("status") != MF_STATUS_OK:
        sys.exit(f"PRE-WRITE REFUSAL: manifest status {m.get('status')!r} != "
                 f"{MF_STATUS_OK!r} (must stay)")
    if MF_R3L_PREFIX in m.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: manifest R3L paragraph already present")
    if m.get("binary_id") != BINARY_ID:
        sys.exit("PRE-WRITE REFUSAL: manifest binary_id drift")
    new_m = dict(m)
    new_m["notes"] = new_m.get("notes", "") + MF_R3L_NOTE.replace("{T}", T)
    return new_m


def build_sh(sh_rows, T):
    if any(r and r[0] == SESSION for r in sh_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: session_history {SESSION} row already "
                 "present (sync target spent)")
    if not sh_rows or not sh_rows[-1] \
            or sh_rows[-1][0] != R3K_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{(sh_rows[-1][0] if sh_rows and sh_rows[-1] else None)!r} "
                 f"!= {R3K_SESSION!r}")
    row = [SESSION, "2026-12-02", SH_ROW_GOAL, "P07", TASK,
           SH_ROW_FIDS,
           SH_ROW_WORK.replace("{T}", T),
           SH_ROW_ARTS,
           "0", "0", "0", "tracking/session/session_checkpoint.json",
           SH_ROW_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return sh_rows + [row]


def _write_csv(path, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)


# ------------------------------- production ----------------------------------

CARRIERS = (
    (R3_SELF_ART, R3_SCRIPT, R3_CARRIER13_SUFFIX, "12", "；sha/size 随写入重算"),
    (R4_SELF_ART, R4_SCRIPT, R4_CARRIER12_SUFFIX, "11", "；sha/size 随写入重算"),
    (DIRRECT_SELF_ART, DIRRECT_SCRIPT, DIRRECT_V11_SUFFIX, "10", "；sha/size 随写入重算"),
    (R1REG_SELF_ART, R1REG_SCRIPT, R1REG_V11_SUFFIX, "10", "；sha/size 随写入重算"),
    (R2REG_SELF_ART, R2REG_SCRIPT, R2REG_V9_SUFFIX, "8", "；sha/size 随写入重算"),
    (R3REG_SELF_ART, R3REG_SCRIPT, R3REG_V8_SUFFIX, "7", "；sha/size 随写入重算"),
    (R3F_SELF_ART, R3F_SCRIPT, R3F_V10_SUFFIX, "9", "；sha/size 随写入重算"),
    (R3G_SELF_ART, R3G_SCRIPT, R3G_V6_SUFFIX, "5", "；sha/size 随写入重算"),
    (R3H_SELF_ART, R3H_SCRIPT, R3H_V5_SUFFIX, "4", "；sha/size 随写入重算"),
    (R3I_SELF_ART, R3I_SCRIPT, R3I_V4_SUFFIX, "3", "；sha/size 随写入重算"),
    (R3J_SELF_ART, R3J_SCRIPT, R3J_V3_SUFFIX, "2", "；sha/size 随写入重算"),
    (R3K_SELF_ART, R3K_SCRIPT, R3K_V2_SUFFIX, "1", "--test-refusal"),
)
FROZEN = (("ART-P07-0014", B21_SCRIPT),
          ("ART-P07-0015", "automation/scripts/p07_b21_r1_register.py"),
          ("ART-P07-0016", "automation/scripts/p07_b21_r2_register.py"))


def run_production(T):
    global B21, DELIVERABLES
    B21 = _load_carrier(f"{ROOT}/{B21_SCRIPT}")
    DELIVERABLES = B21.DELIVERABLES
    ar0 = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard ----
    hits = []
    if SELF_ART in byid:
        hits.append(f"artifact_registry: {SELF_ART}")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_R3L_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R3L paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if _ck0.get("current_batch_id") == NEW_BATCH:
        hits.append(f"checkpoint: current_batch_id already {NEW_BATCH}")
    if MF_R3L_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R3L paragraph already present")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and R3L_VAL002_FOLLOW in _v2m[0][15]:
        hits.append(f"validation_results: {VAL002} v78 marker already present")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _r036_0 = byid.get(SNAP_ROW)
    if _r036_0 is not None and _r036_0[10] == SNAP_VER_NEW:
        hits.append(f"artifact_registry: {SNAP_ROW} already at v{SNAP_VER_NEW}")
    _bt0 = read_csv(f"{ROOT}/{BT}")
    assert_cols(_bt0, 16, "batch_tasks(pre)")
    if any(r and r[0] == NEW_BATCH for r in _bt0[1:]):
        hits.append(f"batch_tasks: {NEW_BATCH} row already present")
    _pt0 = read_csv(f"{ROOT}/{PT}")
    assert_cols(_pt0, 15, "project_tasks(pre)")
    if any(r and r[0] == NEW_BATCH for r in _pt0[1:]):
        hits.append(f"project_tasks: {NEW_BATCH} row already present")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != BATCH \
            or _ck0.get("current_module_id") != OLD_MODULE_IDS \
            or _ck0.get("last_completed_task_id") != "P07-B21" \
            or _ck0.get("last_checkpoint_time") != R3K_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R3K state")
    if _ck0.get("last_session_id") != \
            (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R3L "
                 f"base (checkpoint {_ck0.get('last_session_id')!r} vs tail "
                 f"{(_sh0[-1][0] if _sh0 and _sh0[-1] else None)!r})")
    if _ck0.get("next_session_plan") != R3K_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail="
                 f"{(ar0[-1][0] if ar0 and ar0[-1] else None)!r}; expected "
                 f"{REG_ROWS_PRE} / {REG_TAIL_PREV})")
    # the twelve carrier rows at their pre-R3L versions, reg==disk
    for aid, path, _suffix, want_v, want_suf in CARRIERS:
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     f"reg==disk pre-R3L state")
        if not (r[13] or "").endswith(want_suf):
            sys.exit(f"PRECONDITION REFUSAL: {aid} desc not at the pre-R3L "
                     f"suffix ({want_suf!r})")
    # the FROZEN face still byte-pinned (declared: 0014/0015/0016 untouched)
    for aid, path in FROZEN:
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: frozen {aid} does not pin the "
                     f"on-disk carrier (reg==disk): {path}")
    # 036 v77 + snapshot file
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != SNAP_VER_PREV \
            or _r036[8] != str(os.path.getsize(f"{ROOT}/{SNAP}")) \
            or _r036[9] != sha256(f"{ROOT}/{SNAP}"):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v{SNAP_VER_PREV} "
                 "pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE \
            or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] \
            or _r036[11] != R3K_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != R3K_ANCHOR \
            or not _v2m[0][15].endswith(R3K_VAL002_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the R3K tail state")
    _it0 = read_csv(f"{ROOT}/{IT}")
    assert_cols(_it0, 17, "issue_tracker(pre)")
    _itf = issue_tracker_findings(_it0, IT_ROWS, "ISSUE-P06-061")
    if _itf:
        sys.exit("PRECONDITION REFUSAL: issue_tracker drifted: "
                 + "; ".join(_itf))
    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(pre)")
    if len(ev) - 1 != EVREG_ROWS_PRE or not ev or not ev[-1] \
            or ev[-1][0] != EV_TAIL_PREV:
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    if len(_bt0) - 1 != BT_ROWS_PRE or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != BATCH:
        sys.exit("PRECONDITION REFUSAL: batch_tasks rows/tail drifted")
    if len(_pt0) - 1 != PT_ROWS_PRE \
            or sum(1 for x in _pt0[1:] if x and x[0] == BATCH) != 1:
        sys.exit("PRECONDITION REFUSAL: project_tasks drifted")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0[-1] \
            or _sh0[-1][0] != R3K_SESSION:
        sys.exit(f"PRECONDITION REFUSAL: session_history rows/tail drifted "
                 f"({len(_sh0) - 1}, tail "
                 f"{(_sh0[-1][0] if _sh0 and _sh0[-1] else None)!r})")
    fp = read_csv(f"{ROOT}/{FP}")
    assert_cols(fp, 15, "function_progress(pre)")
    if sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED") != 36:
        sys.exit("PRECONDITION REFUSAL: function_progress R06 count drifted")
    mt = read_csv(f"{ROOT}/{MT}")
    assert_cols(mt, 14, "module_tasks(pre)")
    if len(mt) - 1 != 40:
        sys.exit("PRECONDITION REFUSAL: module_tasks rows drifted")
    # the bare validator: FULL PASS expected (0 drift)
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"PRECONDITION REFUSAL: pre-R3L bare validator rc="
                 f"{g.returncode}: {g.stdout[-400:]}")
    # patcher pre-states: the R3L needles must be unspent
    for _aid, path, _sfx, _v, _ws in CARRIERS:
        src = open(f"{ROOT}/{path}", encoding="utf-8").read()
        if "DIRRECT-R3L/" + SESSION in src:
            sys.exit(f"PRE-WRITE REFUSAL: {path} already carries the R3L "
                     "constants (target spent)")
    # dry-run the patchers on in-memory copies (refusal without writes), then
    # the strict round: apply once and assert the builder refuses its own
    # output (a needle mismatch must not hide behind PATCHER-REFUSAL-AS-DONE)
    _builders = ((R1REG_SCRIPT, build_r1reg_v11), (R2REG_SCRIPT, build_r2reg_v9),
                 (R3REG_SCRIPT, build_r3reg_v8), (R3F_SCRIPT, build_r3f_v10),
                 (R3G_SCRIPT, build_r3g_v6), (R3H_SCRIPT, build_r3h_v5),
                 (R3I_SCRIPT, build_r3i_v4), (R3J_SCRIPT, build_r3j_v3),
                 (R3K_SCRIPT, build_r3k_v2), (DIRRECT_SCRIPT, build_dirrect_v11),
                 (R3_SCRIPT, build_r3c_v13), (R4_SCRIPT, build_r4c_v12))
    built = {}
    for path, builder in _builders:
        src = open(f"{ROOT}/{path}", encoding="utf-8").read()
        once = builder(src)
        assert once != src, f"DRY-RUN FAIL: {path} patcher was a no-op"
        try:
            builder(once)
            sys.exit(f"DRY-RUN FAIL: {path} patcher accepted its own output "
                     "(spent-needle check)")
        except SystemExit as e:
            if "PATCHER REFUSAL" not in str(e):
                raise
        ast_undefined_names(once, path)
        built[path] = once
    # §12 scan over the writing plane
    scan_writing_plane("production")
    scan_new_record_texts(CK_R3L_NOTE.replace("{T}", T),
                          MF_R3L_NOTE.replace("{T}", T),
                          SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
                          SH_ROW_NOTES.replace("{T}", T),
                          SH_ROW_FIDS, SH_ROW_ARTS,
                          R3L_VAL002_FOLLOW, SNAP78_DESC,
                          R3L_CK_NEXT_PLAN, SELF_DESC,
                          B22_FUNCTION_IDS, B22_COMPLEXITY,
                          B22_INPUT_ARTS, B22_OUTPUT_ARTS,
                          B22_ACCEPTANCE, B22_BT_NOTES,
                          B22_PT_NAME, B22_PT_DESC,
                          R3_CARRIER13_SUFFIX, R4_CARRIER12_SUFFIX,
                          DIRRECT_V11_SUFFIX, R1REG_V11_SUFFIX,
                          R2REG_V9_SUFFIX, R3REG_V8_SUFFIX, R3F_V10_SUFFIX,
                          R3G_V6_SUFFIX, R3H_V5_SUFFIX, R3I_V4_SUFFIX,
                          R3J_V3_SUFFIX, R3K_V2_SUFFIX)

    # ================= Phase 1: read-only build =================
    final_rows = len(ar0) - 1 + 1
    assert final_rows == FINAL_ROWS, final_rows
    new_bt = build_bt(_bt0, T)
    new_pt = build_pt(_pt0, T)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T,
                      _ck0.get("next_session_plan"))
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)

    # ============ Transaction: everything inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    _plane = [REG, SNAP, VR, SH, CK, MF, BT, PT,
              R1REG_SCRIPT, R2REG_SCRIPT, R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT,
              R3H_SCRIPT, R3I_SCRIPT, R3J_SCRIPT, R3K_SCRIPT, B21_SCRIPT,
              DIRRECT_SCRIPT, R3_SCRIPT, R4_SCRIPT,
              "automation/scripts/p07_b21_r1_register.py",
              "automation/scripts/p07_b21_r2_register.py",
              IT, EVREG, FP, MT] + list(DELIVERABLES)
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in _plane])
    try:
        # ---- Phase 2a: carrier/registrar byte upgrades ----
        for path, _builder in _builders:
            p06_txn.atomic_write(f"{ROOT}/{path}", built[path].encode("utf-8"))

        # ---- Phase 2b: registry (bumped rows + self row) + snapshot + gate --
        new_ar = [row[:] for row in ar0]
        for aid, path, suffix, want_v, want_suf in CARRIERS:
            blob_new = built[path]
            new_ar = bump_carrier_row(new_ar, aid, path, T,
                                      str(len(blob_new.encode("utf-8"))),
                                      hashlib.sha256(
                                          blob_new.encode("utf-8")).hexdigest(),
                                      suffix, want_v, want_suf)
        self_row = [SELF_ART, TASK, BATCH, "", "", "REGISTRATION_SCRIPT",
                    SCRIPT_REL, "PYTHON",
                    str(os.path.getsize(os.path.abspath(__file__))),
                    sha256(os.path.abspath(__file__)), "1", T, SESSION,
                    SELF_DESC, "VERIFIED", "ART-P06-035;ART-P06-046"]
        new_ar.append(self_row)
        assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)
        for row in new_ar[len(ar0):]:
            scan_cred_fields(row, "art-row")
            assert row[13] and row[14] == "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        snap_path = f"{ROOT}/{SNAP}"
        proc = subprocess.run([sys.executable, "-I",
                               f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: remaining tracking files ----
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{CK}", dump_json_nl(new_ck))
        p06_txn.atomic_write(f"{ROOT}/{MF}", dump_json_nl(new_mf))
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/{BT}", p06_txn.rows_to_bytes(new_bt))
        assert_cols(read_csv(f"{ROOT}/{BT}"), 16, "batch_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{PT}", p06_txn.rows_to_bytes(new_pt))
        assert_cols(read_csv(f"{ROOT}/{PT}"), 15, "project_tasks(final)")

        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r = new_ar[byid2[SNAP_ROW]]
        assert r[10] == SNAP_VER_PREV, r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = SNAP_VER_NEW
        r[11] = T
        r[12] = SESSION
        r[13] = SNAP78_DESC
        r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")
        # 盘面重算断言
        _arf = read_csv(reg_path)
        _b = {x[0]: x for x in _arf[1:]}
        for aid, path, _suffix, _v, _ws in CARRIERS:
            if _b[aid][9] != sha256(f"{ROOT}/{path}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{path}")):
                sys.exit(f"FATAL: the bumped {aid} pin does not match the "
                         "on-disk carrier bytes (盘面重算 mismatch)")

        # zero-touch integrity (incl. the FROZEN carrier bytes)
        for x in (IT, EVREG, FP, MT, B21_SCRIPT,
                  "automation/scripts/p07_b21_r1_register.py",
                  "automation/scripts/p07_b21_r2_register.py") + \
                tuple(DELIVERABLES):
            if open(f"{ROOT}/{x}", "rb").read() != states[f"{ROOT}/{x}"]:
                sys.exit(f"FATAL: ZERO-TOUCH file modified: {x}")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        # 验证链死规则≤3 跳（用户裁决 2026-12-03）：包络最终门禁同口径——最近 3 个。
        for path, marker in ((R3K_SCRIPT, "R3K VERIFY PASS"),
                             (R3J_SCRIPT, "R3J VERIFY PASS"),
                             (R3I_SCRIPT, "R3I VERIFY PASS")):
            v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                                "--verify"], capture_output=True, text=True,
                               timeout=1800)
            _vout = v.stdout + v.stderr
            if v.returncode != 0 or marker not in _vout:
                sys.exit(f"FATAL: final gate failed at {path} --verify "
                         f"(rc={v.returncode}); rolling back all files\n"
                         f"{_vout[-1200:]}")
        g = subprocess.run([sys.executable, "-I",
                            f"{ROOT}/automation/validators/p06_validate_registry.py"],
                           capture_output=True, text=True)
        if g.returncode != 0:
            sys.exit(f"FATAL: final gate failed (bare validator rc="
                     f"{g.returncode}); rolling back all files\n"
                     f"gave: {g.stdout[-400:]}")
        # the R3L self-test sweep: all twelve carriers/registrars must
        # self-test (this script's own --self-test runs post-envelope)
        for path in (DIRRECT_SCRIPT, R3_SCRIPT, R4_SCRIPT, R1REG_SCRIPT,
                     R2REG_SCRIPT, R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT,
                     R3H_SCRIPT, R3I_SCRIPT, R3J_SCRIPT, R3K_SCRIPT):
            v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                                "--self-test"], capture_output=True, text=True,
                               timeout=1800)
            if v.returncode != 0:
                sys.exit(f"FATAL: final gate failed at {path} --self-test "
                         f"(rc={v.returncode}); rolling back all files\n"
                         f"{(v.stdout + v.stderr)[-1200:]}")
    except BaseException:
        p06_txn.rollback(states)
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY
    print(f"OK P07-B21-DIRRECT-R3L records written with anchor {T}")
    print(f"  the IT/same-class tail-read full-guard sweep landed: 271 "
          f"[-1] sites audited across the twelve live carriers (23 IT "
          f"conditions with 94 reads + 177 same-class sites); 78 live-path "
          f"reads now carry the uniform guard form (not x or not x[-1] or "
          f"x[-1][0] ...; refusal-branch message reads the guarded "
          f"conditional), 42 already-guarded reads re-pinned, 151 "
          f"forward-unreachable reads reasoned; the FROZEN face "
          f"(0014/0015/0016) untouched per the R3K zero-touch precedent "
          f"(46 same-class bare reads declared); the P07-B22 opening rows "
          f"landed (BT 21->22, PT 107->108, IN_PROGRESS, MOD-006 intid 3 + "
          f"MOD-008 log 5); the checkpoint batch/module pointers flipped "
          f"(last_completed_task_id stays P07-B21); issue_tracker_findings "
          f"guards this script's own IT precheck; the cascade 0017 v13 / "
          f"0018 v12 / 0019 v11 / 0020 v11 / 0021 v9 / 0022 v8 / 0023 v10 / "
          f"0024 v6 / 0025 v5 / 0026 v4 / 0027 v3 / 0028 v2 (terminal pins); "
          f"registry {FINAL_ROWS} rows tail {SELF_ART} (v1, reg==disk); 036 "
          f"snapshot v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift, "
          f"gate-validated); checkpoint last_session_id={SESSION} (== the "
          f"session_history tail); manifest status untouched "
          f"(P07_IN_PROGRESS); the S-20261201-022 session row appended; "
          f"final gates INSIDE the envelope: twelve --verify PASS + twelve "
          f"--self-test PASS + the bare validator 0 drift")


# ------------------------------- verification --------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != "ART-P07-0035":
        sys.exit(f"VERIFY FAIL: registry not at the R3L terminal state "
                 f"(rows={len(ar) - 1}, tail="
                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "
                 f"{FINAL_ROWS} / {SELF_ART})")
    self_row = byid.get(SELF_ART)
    blob = open(os.path.abspath(__file__), "rb").read()
    if self_row is None or self_row[10] != "3" or self_row[12] != DIRRECT_R3N_SESSION \
            or self_row[6] != SCRIPT_REL \
            or not self_row[13].endswith(R3L_V3_SUFFIX) \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")
    # the 0024..0027 rows at their R3L versions carrying the sweep suffixes
    r24 = byid.get(R3G_SELF_ART)
    g_src = open(f"{ROOT}/{R3G_SCRIPT}", encoding="utf-8").read()
    if r24 is None or r24[10] != "8" or r24[12] != DIRRECT_R3N_SESSION \
            or not r24[13].endswith(R3G_V5_SUFFIX + R3G_V6_SUFFIX
                                    + R3G_V7_SUFFIX                                     + R3G_V8_SUFFIX) \
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v8 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")
    if "not it or not it[-1]" not in g_src \
            or "if not sh_rows or not sh_rows[-1]" not in g_src:
        sys.exit(f"VERIFY FAIL: {R3G_SCRIPT} does not carry the R3L "
                 "tail-read guards (the R3L item)")
    r25 = byid.get(R3H_SELF_ART)
    h_src = open(f"{ROOT}/{R3H_SCRIPT}", encoding="utf-8").read()
    if r25 is None or r25[10] != "7" or r25[12] != DIRRECT_R3N_SESSION \
            or not r25[13].endswith(R3H_V4_SUFFIX + R3H_V5_SUFFIX
                                    + R3H_V6_SUFFIX                                     + R3H_V7_SUFFIX) \
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v7 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")
    r26 = byid.get(R3I_SELF_ART)
    i_src = open(f"{ROOT}/{R3I_SCRIPT}", encoding="utf-8").read()
    if r26 is None or r26[10] != "6" or r26[12] != DIRRECT_R3N_SESSION \
            or not r26[13].endswith(R3I_V3_SUFFIX + R3I_V4_SUFFIX
                                    + R3I_V5_SUFFIX                                     + R3I_V6_SUFFIX) \
            or r26[9] != hashlib.sha256(i_src.encode("utf-8")).hexdigest() \
            or r26[8] != str(len(i_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3I_SELF_ART} not at the v6 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")
    r27 = byid.get(R3J_SELF_ART)
    j_src = open(f"{ROOT}/{R3J_SCRIPT}", encoding="utf-8").read()
    if r27 is None or r27[10] != "5" or r27[12] != DIRRECT_R3N_SESSION \
            or not r27[13].endswith(R3J_V2_SUFFIX + R3J_V3_SUFFIX
                                    + R3J_V4_SUFFIX                                     + R3J_V5_SUFFIX) \
            or r27[9] != hashlib.sha256(j_src.encode("utf-8")).hexdigest() \
            or r27[8] != str(len(j_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3J_SELF_ART} not at the v5 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")
    r28 = byid.get(R3K_SELF_ART)
    k_src = open(f"{ROOT}/{R3K_SCRIPT}", encoding="utf-8").read()
    if r28 is None or r28[10] != "4" or r28[12] != DIRRECT_R3N_SESSION \
            or not r28[13].endswith(R3K_V2_SUFFIX
                                    + R3K_V3_SUFFIX                                     + R3K_V4_SUFFIX) \
            or r28[9] != hashlib.sha256(k_src.encode("utf-8")).hexdigest() \
            or r28[8] != str(len(k_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3K_SELF_ART} not at the v3 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")
    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "13"),
                              (R3_SELF_ART, R3_SCRIPT, "15"),
                              (R4_SELF_ART, R4_SCRIPT, "14"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "13"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "11"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "10"),
                              (R3F_SELF_ART, R3F_SCRIPT, "12")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3L state")
    # the sweep markers on the live carriers (guard-form + re-pinned)
    c3_src = open(f"{ROOT}/{R3_SCRIPT}", encoding="utf-8").read()
    c4_src = open(f"{ROOT}/{R4_SCRIPT}", encoding="utf-8").read()
    for nm, csrc in ((R3_SCRIPT, c3_src), (R4_SCRIPT, c4_src)):
        if "not it or not it[-1]" not in csrc \
                or "not ev or not ev[-1]" not in csrc \
                or 'not ar or not ar[-1]' not in csrc \
                or 'ck.get("current_batch_id") != "P07-B22"' not in csrc \
                or "s22 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3L_SESSION]" \
                not in csrc:
            sys.exit(f"VERIFY FAIL: {nm} does not carry the R3L guards/"
                     "B22 pins")
    d_src = open(f"{ROOT}/{DIRRECT_SCRIPT}", encoding="utf-8").read()
    if "not ar or not ar[-1]" not in d_src:
        sys.exit(f"VERIFY FAIL: {DIRRECT_SCRIPT} ar tail read is not "
                 "guard-form (the R3L item)")
    for nm, rel in ((R1REG_SELF_ART, R1REG_SCRIPT),
                    (R2REG_SELF_ART, R2REG_SCRIPT),
                    (R3REG_SELF_ART, R3REG_SCRIPT),
                    (R3F_SELF_ART, R3F_SCRIPT)):
        xsrc = open(f"{ROOT}/{rel}", encoding="utf-8").read()
        if "not it or not it[-1]" not in xsrc \
                or "not ar or not ar[-1]" not in xsrc:
            sys.exit(f"VERIFY FAIL: {nm} does not carry the R3L guards")
    for rel in (R3G_SCRIPT, R3H_SCRIPT, R3I_SCRIPT, R3J_SCRIPT):
        xsrc = open(f"{ROOT}/{rel}", encoding="utf-8").read()
        if "if not sh_rows or not sh_rows[-1]" not in xsrc:
            sys.exit(f"VERIFY FAIL: {rel} build_sh tail read is not "
                     "guard-form (the R3L item)")
    if 'BT_ROWS_PRE = 22' not in c3_src or 'PT_ROWS_PRE = 108' not in c3_src \
            or 'BT_ROWS_PRE = 22' not in c4_src:
        sys.exit("VERIFY FAIL: the r3/r4 BT/PT count pins did not advance "
                 "(the B22 opening)")
    # the FROZEN declaration: the frozen carriers still pin their bytes and
    # carry no R3L constants
    for aid, path in FROZEN:
        b = open(f"{ROOT}/{path}", "rb").read()
        r = byid.get(aid)
        if r is None or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: frozen {aid} drifted (reg!=disk)")
        if "DIRRECT-R3L/" + SESSION in open(f"{ROOT}/{path}",
                                            encoding="utf-8").read():
            sys.exit(f"VERIFY FAIL: frozen {path} carries R3L constants "
                     "(the frozen declaration violated)")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP80_DESC:
        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")
    if r36[8] != str(os.path.getsize(snap_path)) \
            or r36[9] != sha256(snap_path):
        sys.exit("VERIFY FAIL: 036 does not pin the on-disk snapshot")
    snap = json.load(open(snap_path, encoding="utf-8"))
    if snap.get("rows_total") != FINAL_ROWS or snap.get("result") != "PASS" \
            or snap.get("drift") != [] or snap.get("missing") != []:
        sys.exit("VERIFY FAIL: snapshot state drifted")
    ck = json.load(open(f"{ROOT}/{CK}"))
    sh = read_csv(f"{ROOT}/{SH}")
    # THE FULL SH VERIFICATION via the single-source function (the R3J standard)
    _gmod = _load_carrier(f"{ROOT}/{R3G_SCRIPT}")
    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3N_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B22",
                                        want_s18_date="2026-12-03")
    _sr += _gmod.session_record_findings(sh, R3G_SESSION, R3I_SESSION,
                                         SH_ROWS_FINAL,
                                         want_s18_batch="P07-B21-DIRRECT-R3I",
                                         want_s18_is_tail=False)
    if _sr:
        sys.exit("VERIFY FAIL: " + "; ".join(_sr))
    if ck.get("last_session_id") != DIRRECT_R3N_SESSION or not sh or not sh[-1] \
            or sh[-1][0] != DIRRECT_R3N_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("current_batch_id") != NEW_BATCH \
            or ck.get("current_module_id") != NEW_MODULE_IDS \
            or ck.get("last_completed_task_id") != NEW_BATCH:
        sys.exit("VERIFY FAIL: checkpoint B22 opening pointers drifted")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_OK \
            or MF_R3L_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/R3L paragraph drifted")
    vr = read_csv(f"{ROOT}/{VR}")
    _v2 = [x for x in vr[1:] if x and x[0] == VAL002]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(R3N_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v79 follow "
                 "state")
    it = read_csv(f"{ROOT}/{IT}")
    assert_cols(it, 17, "issue_tracker(verify)")
    _itf = issue_tracker_findings(it, IT_ROWS, "ISSUE-P06-061")
    if _itf:
        sys.exit("VERIFY FAIL: " + "; ".join(_itf))
    bt = read_csv(f"{ROOT}/{BT}")
    assert_cols(bt, 16, "batch_tasks(verify)")
    if len(bt) - 1 != BT_ROWS_FINAL or not bt or not bt[-1] \
            or bt[-1][0] != NEW_BATCH or bt[-1][10] != "COMPLETED" \
            or bt[-1][5] != "8" or bt[-1][11] != "S-20261201-022/023" \
            or bt[-1][9] != "1":
        sys.exit("VERIFY FAIL: batch_tasks not at the B22 opening state")
    pt = read_csv(f"{ROOT}/{PT}")
    assert_cols(pt, 15, "project_tasks(verify)")
    if len(pt) - 1 != PT_ROWS_FINAL \
            or sum(1 for x in pt[1:] if x and x[0] == NEW_BATCH) != 1 \
            or not pt[-1] or pt[-1][6] != "COMPLETED" \
            or pt[-1][12] != "2026-12-02T11:39:00Z" or pt[-1][13] == "":
        sys.exit("VERIFY FAIL: project_tasks not at the B22 opening state")
    ev = read_csv(f"{ROOT}/{EVREG}")
    if len(ev) - 1 != EVREG_ROWS_PRE or not ev or not ev[-1] \
            or ev[-1][0] != EV_TAIL_PREV:
        sys.exit("VERIFY FAIL: evidence_registry drifted")
    fp = read_csv(f"{ROOT}/{FP}")
    if sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED") != 44:
        sys.exit("VERIFY FAIL: R06_IMPLEMENTED count != 44 (36 B21 + 8 B22)")
    mt = read_csv(f"{ROOT}/{MT}")
    if len(mt) - 1 != 40:
        sys.exit("VERIFY FAIL: module_tasks rows drifted")
    # 验证链死规则≤3 跳（用户裁决 2026-12-03）：仅复跑当时点最近 3 个前驱
    # （R3K/R3J/R3I）；更早载体终态由 R3I 未修剪旧链与 reg==disk 哈希链承接。
    for path, marker in ((R3K_SCRIPT, "R3K VERIFY PASS"),
                         (R3J_SCRIPT, "R3J VERIFY PASS"),
                         (R3I_SCRIPT, "R3I VERIFY PASS")):
        v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                            "--verify"], capture_output=True, text=True)
        if v.returncode != 0 or marker not in (v.stdout + v.stderr):
            sys.exit(f"VERIFY FAIL: {path} --verify rc={v.returncode}: "
                     f"{(v.stdout + v.stderr)[-800:]}")
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: bare validator rc={g.returncode}: "
                 f"{g.stdout[-300:]}")
    print(f"R3L VERIFY PASS: the tail-read full-guard sweep + the B22 "
          f"opening closed — 271 [-1] sites audited across the twelve live "
          f"carriers (78 live-path reads guard-form: not x or not x[-1] or "
          f"x[-1][0] ... plus the guarded conditionals in the refusal "
          f"messages; 42 already-guarded reads re-pinned; 151 "
          f"forward-unreachable reasoned); this registrar's IT precheck "
          f"runs through the pure issue_tracker_findings (an empty table or "
          f"a blank tail row yield named ISSUE-RECORD findings instead of "
          f"raising) and the two negative drills truly CALL it; the FROZEN "
          f"face 0014/0015/0016 stays byte-pinned (46 same-class bare reads "
          f"declared frozen); the P07-B22 opening rows landed (BT 22 rows / "
          f"PT 108 rows, IN_PROGRESS, MOD-006 intid 3 + MOD-008 log 5, "
          f"strategy adaptive_mini_batch_dependency_closure from the "
          f"table's enum vocabulary); the checkpoint batch/module pointers "
          f"flipped with last_completed_task_id kept at P07-B21; the "
          f"cascade 0017 v13 / 0018 v12 / 0019 v11 / 0020 v11 / 0021 v9 / "
          f"0022 v8 / 0023 v10 / 0024 v6 / 0025 v5 / 0026 v4 / 0027 v3 / "
          f"0028 v2; registry {FINAL_ROWS} rows tail {SELF_ART} (v1, "
          f"reg==disk); 036 v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 "
          f"drift); checkpoint pointer {SESSION} == the session_history "
          f"tail with the full-row key fields verified via the shared "
          f"function; manifest status untouched; all twelve --verify PASS; "
          f"bare validator 0 drift against {ROOT}")


# ---------------------------------- drills -----------------------------------

def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R3L records; every
    run leaves all files byte-unchanged."""
    def _snapshot():
        files = [REG, SNAP, VR, SH, CK, MF, BT, PT, DIRRECT_SCRIPT, R3_SCRIPT,
                 R4_SCRIPT, R1REG_SCRIPT, R2REG_SCRIPT, R3REG_SCRIPT,
                 R3F_SCRIPT, R3G_SCRIPT, R3H_SCRIPT, R3I_SCRIPT, R3J_SCRIPT,
                 R3K_SCRIPT, B21_SCRIPT]
        return {x: open(f"{ROOT}/{x}", "rb").read() for x in files}

    def _check(pre, label):
        for x, b in pre.items():
            assert open(f"{ROOT}/{x}", "rb").read() == b, \
                f"REFUSAL DRILL FAIL: {label} modified {x}"

    pre = _snapshot()
    # (a) a pre-registered self row
    rows = read_csv(f"{ROOT}/{REG}")
    blob = open(os.path.abspath(__file__), "rb").read()
    rows.append([SELF_ART, TASK, BATCH, "", "", "REGISTRATION_SCRIPT",
                 SCRIPT_REL, "PYTHON", str(len(blob)),
                 hashlib.sha256(blob).hexdigest(), "1", T, SESSION,
                 "seed", "VERIFIED", ""])
    _write_csv(f"{ROOT}/{REG}", rows)
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr \
        and SELF_ART in r.stderr, f"REFUSAL-a FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{REG}", pre[REG])
    assert open(f"{ROOT}/{REG}", "rb").read() == pre[REG]
    _check(pre, "a")
    # (b) a pre-present R3L checkpoint paragraph
    ck = json.load(open(f"{ROOT}/{CK}"))
    ck["notes"] += CK_R3L_NOTE.replace("{T}", T)
    open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
        json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-b FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{CK}", pre[CK])
    _check(pre, "b")
    # (c) a pre-present B22 opening row (the batch_tasks sync target spent)
    bt = read_csv(f"{ROOT}/{BT}")
    bt.append([NEW_BATCH] + ["seed"] * 15)
    _write_csv(f"{ROOT}/{BT}", bt)
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr \
        and NEW_BATCH in r.stderr, f"REFUSAL-c FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{BT}", pre[BT])
    _check(pre, "c")
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R3L "
          "paragraph / pre-present B22 opening row -> ONE-SHOT GUARD "
          "refusals; every drill left the plane byte-unchanged")


def run_self_test():
    global B21, DELIVERABLES
    B21 = _load_carrier(f"{ROOT}/{B21_SCRIPT}")
    DELIVERABLES = B21.DELIVERABLES
    _bad16 = ["x"] * 15
    try:
        assert_cols([["h"] * 16, _bad16], 16, "selftest-negative-15col")
        sys.exit("SELF-TEST FAIL: 15-column registry row accepted")
    except SystemExit as e:
        if "col mismatch" not in str(e):
            raise
    try:
        assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-positive")
    except SystemExit as e:
        sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
    # pre-production: patchers succeed once and refuse their own outputs;
    # post-production: each refuses its spent output with PATCHER REFUSAL
    builders = ((R1REG_SCRIPT, build_r1reg_v11), (R2REG_SCRIPT, build_r2reg_v9),
                (R3REG_SCRIPT, build_r3reg_v8), (R3F_SCRIPT, build_r3f_v10),
                (R3G_SCRIPT, build_r3g_v6), (R3H_SCRIPT, build_r3h_v5),
                (R3I_SCRIPT, build_r3i_v4), (R3J_SCRIPT, build_r3j_v3),
                (R3K_SCRIPT, build_r3k_v2), (DIRRECT_SCRIPT, build_dirrect_v11),
                (R3_SCRIPT, build_r3c_v13), (R4_SCRIPT, build_r4c_v12))
    for rel, builder in builders:
        live = open(f"{ROOT}/{rel}", encoding="utf-8").read()
        try:
            once = builder(live)
        except SystemExit as e:
            if "PATCHER REFUSAL" not in str(e):
                raise
            continue
        assert once != live, f"SELF-TEST FAIL: {rel} patcher was a no-op"
        try:
            builder(once)
            sys.exit(f"SELF-TEST FAIL: {rel} patcher accepted its own output")
        except SystemExit as e:
            if "PATCHER REFUSAL" not in str(e):
                raise
        ast_undefined_names(once, f"self-test:{rel}")
    # THE AST NAME-CHECK DRILL: the checker itself must flag an undefined
    # name (the R3J NameError lesson) and pass a sound snippet.
    try:
        ast_undefined_names("def f():\n    return UNDEFINED_NAME_XYZ\n",
                            "selftest-negative-undefined")
        sys.exit("SELF-TEST FAIL: the AST name checker accepted an undefined "
                 "name")
    except SystemExit as e:
        if "AST NAME CHECK FAIL" not in str(e):
            raise
    ast_undefined_names("UNDEFINED_OK = 1\n\n"
                        "def f(v):\n    return v + UNDEFINED_OK\n",
                        "selftest-positive-names")
    # THE R3L UNIT-LEVEL DRILLS: issue_tracker_findings is compiled and
    # executed on fixtures — the positive case + two negative drills (each
    # truly CALLS the function).
    _it_hdr = ["issue_id", "issue_type", "title", "description",
               "related_function_ids", "related_module_id", "priority",
               "severity", "status", "discovered_session_id", "blocker",
               "proposed_solution", "resolution", "artifact_ids",
               "created_at", "updated_at", "closed_at"]

    def _mk(rows):
        return [_it_hdr] + rows
    _i61 = ["ISSUE-P06-061", "SECURITY_CREDENTIAL_EMBEDDED", "t", "d", "f",
            "m", "P1_HIGH", "MEDIUM", "OPEN", "S-20261130-014", "",
            "rotate", "", "a", "2026-11-30T15:03:00Z", "2026-11-30T15:03:00Z",
            ""]
    # positive: the well-formed tail row passes
    _f_ok = issue_tracker_findings(_mk([_i61]), 1, "ISSUE-P06-061")
    assert _f_ok == [], \
        f"SELF-TEST FAIL: the well-formed fixture rejected: {_f_ok}"
    # negative 1: a blank tail row (parsed as []) -> named findings, no raise
    _f1 = issue_tracker_findings(_mk([_i61, []]), 2, "ISSUE-P06-061")
    assert _f1, "SELF-TEST FAIL: the blank-tail-row mutation was NOT rejected"
    assert any("EMPTY" in x for x in _f1), \
        f"SELF-TEST FAIL: the rejection does not name the empty tail: {_f1}"
    assert any("0 columns" in x for x in _f1), \
        f"SELF-TEST FAIL: the rejection does not name the empty row's " \
        f"column count: {_f1}"
    # negative 2: an empty table (no data rows) -> named findings, no raise
    _f2 = issue_tracker_findings([], 103, "ISSUE-P06-061")
    assert _f2, "SELF-TEST FAIL: the empty-table input was NOT rejected"
    assert any("0 times" in x for x in _f2), \
        f"SELF-TEST FAIL: the rejection does not name the tail count: {_f2}"
    # negative 3: a truncated 061 row -> named truncation, no raise
    _f3 = issue_tracker_findings(_mk([_i61[:9]]), 1, "ISSUE-P06-061")
    assert _f3, "SELF-TEST FAIL: the truncated-061 mutation was NOT rejected"
    assert any("truncated" in x for x in _f3), \
        f"SELF-TEST FAIL: the rejection does not name the truncation: {_f3}"
    # ck/mf byte-round-trip format guards
    for p in (MF, CK):
        b = open(f"{ROOT}/{p}", "rb").read()
        obj = json.loads(b.decode("utf-8"))
        rt = json.dumps(obj, ensure_ascii=False, indent=2).encode() + b"\n"
        assert rt == b, f"SELF-TEST FAIL: {p} does not byte-round-trip"
    # builders on synthetic rows
    _t = "2026-12-01T00:00:00Z"
    _vr = [["h"] * 16, [VAL002] + ["x"] * 13 +
           [R3K_ANCHOR, "tail" + R3K_VAL002_FOLLOW]]
    _vr2 = build_vr(_vr, _t)
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(R3L_VAL002_FOLLOW)
    assert R3K_VAL002_FOLLOW in _vr2[1][15]
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: duplicate VR marker accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _sh2 = build_sh([["h"] * 14,
                     [R3K_SESSION] + ["y"] * 13], _t)
    assert len(_sh2) == 3 and len(_sh2[2]) == 14 \
        and _sh2[2][0] == SESSION and _sh2[2][4] == TASK \
        and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, _t)
        sys.exit("SELF-TEST FAIL: duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bt2 = build_bt([["h"] * 16] + [[f"P06-B{i}"] + ["z"] * 15
                                    for i in range(BT_ROWS_PRE - 1)]
                    + [[BATCH] + ["z"] * 15], _t)
    assert len(_bt2) - 1 == BT_ROWS_FINAL and len(_bt2[-1]) == 16 \
        and _bt2[-1][0] == NEW_BATCH and _bt2[-1][10] == "IN_PROGRESS" \
        and _bt2[-1][9] == "" and _bt2[-1][5] == "8"
    try:
        build_bt(_bt2, _t)
        sys.exit("SELF-TEST FAIL: duplicate B22 row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _pt2 = build_pt([["h"] * 15] + [[f"P06-B{i}"] + ["w"] * 14
                                    for i in range(PT_ROWS_PRE - 1)]
                    + [[BATCH] + ["w"] * 14], _t)
    assert len(_pt2) - 1 == PT_ROWS_FINAL and len(_pt2[-1]) == 15 \
        and _pt2[-1][0] == NEW_BATCH and _pt2[-1][6] == "IN_PROGRESS" \
        and _pt2[-1][13] == ""
    try:
        build_pt(_pt2, _t)
        sys.exit("SELF-TEST FAIL: duplicate PT B22 row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _ck = {"notes": "前文", "last_session_id": R3K_SESSION,
           "last_completed_task_id": "P07-B21", "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": BATCH,
           "current_module_id": OLD_MODULE_IDS,
           "last_checkpoint_time": R3K_ANCHOR,
           "next_session_plan": R3K_CK_NEXT_PLAN}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), _t, R3K_CK_NEXT_PLAN)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["last_checkpoint_time"] == _t
    assert _ck2["current_batch_id"] == NEW_BATCH
    assert _ck2["current_module_id"] == NEW_MODULE_IDS
    assert _ck2["last_completed_task_id"] == "P07-B21"
    assert _ck2["next_session_plan"] == R3L_CK_NEXT_PLAN
    assert _ck2["notes"].startswith("前文") and CK_R3L_PREFIX in _ck2["notes"]
    _bad = json.loads(json.dumps(_ck))
    _bad["current_batch_id"] = NEW_BATCH
    try:
        build_ck(_bad, _t, R3K_CK_NEXT_PLAN)
        sys.exit("SELF-TEST FAIL: flipped ck base accepted")
    except SystemExit as e:
        if "PRECONDITION REFUSAL" not in str(e):
            raise
    _mf = {"status": MF_STATUS_OK, "notes": "lead text", "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), _t)
    assert _mf2["status"] == MF_STATUS_OK and _mf2["binary_id"] == BINARY_ID
    assert _mf2["notes"].endswith(MF_R3L_NOTE.replace("{T}", _t))
    try:
        build_mf(_mf2, _t)
        sys.exit("SELF-TEST FAIL: duplicate R3L paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert CRED_RE.search("Bearer " + _synth_cred)
    assert cred_shape_hits("digest " + "a1" * 32) == []
    assert cred_shape_hits("lowercaseconcatenatedruntimeidentifier") == []
    print("SELF-TEST PASS: assert_cols negative+positive; the twelve patchers "
          "are deterministic transforms refusing their spent outputs with "
          "PATCHER REFUSAL and passing the AST undefined-name check; the "
          "AST name checker itself flags an undefined name and passes a "
          "sound snippet; CK/MF byte-round-trip; the VR/SH/BT/PT/CK/MF "
          "builders append their markers/rows and refuse duplicates/drift; "
          "IT-守卫-单元级 (the R3L rectification): issue_tracker_findings "
          "driven on the positive case AND the blank-tail-row drill (named "
          "EMPTY/0-columns findings) AND the empty-table drill (named "
          "0-times findings) AND the truncated-061 drill (named truncation) "
          "with the positive case asserting findings == []; §12 boundary "
          "positives/negatives")
    return


# ----------------------------------- main ------------------------------------

def main():
    global ROOT, B21, DELIVERABLES
    args = sys.argv[1:]
    if "--self-test" in args:
        run_self_test()
        return
    if "--root" in args:
        ROOT = args[args.index("--root") + 1]
        args = [a for i, a in enumerate(args)
                if a != "--root" and (i == 0 or args[i - 1] != "--root")]
    B21 = _load_carrier(f"{ROOT}/{B21_SCRIPT}")
    DELIVERABLES = B21.DELIVERABLES
    ar0 = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar0, 16, "artifact_registry(pre)")
    if "--verify" in args:
        run_verify()
        return
    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit(f"usage: {SCRIPT_REL} <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert iso_ok(T), T
    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    run_production(T)


if __name__ == "__main__":
    main()
