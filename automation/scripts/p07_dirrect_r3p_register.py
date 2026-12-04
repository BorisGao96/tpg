#!/usr/bin/env python3
"""P07-B22-R4 B22 batch-1 external-review remediation (ART-P07-0038).

The GitHub static review of B22 batch-1 (2026-12-03) found ONE substantive
reversing error: reconstruction/app/internal/pkg/intid/intid.go RequestIdString()
(FUNC-0xd17720) was written as the comma-ok form `s, _ := v.(string)` (mismatch
returns ""), but the asm evidence (FUNC-0xd17720/disassembly.asm @0xd17778
`JNZ 0x00d1779b` -> `CALL panicdottypeE` @0xd177a5) is the single-value form
(mismatch MUST panic). An observable behavior difference; review verdict:
NOT PASSED until fixed.

This round (P07-B22-R4, zero new functions, R06 states unchanged):
  1. intid.go: the comma-ok block -> the single-value form `return v.(string)`
     (build_intid_v2; same shape as ApiKeyNameString/ModelString).
  2. intid_test.go (NEW deliverable, ART-P07-0037): behavior tests for the
     wrong-type input — the three key readers MUST panic on a non-string value;
     string returns the value; !exist/nil return "".
  3. MOD-006.json: the FUNC-0xd17720 mapping notes gain the appended erratum
     segment (history zero-rewritten) (build_mod006_v2).
  4. function_progress.csv: the FUNC-0xd17720 row notes gain the same erratum
     reference; the FP file bytes change -> ART-P02-002 re-pinned v27 -> v28.
  5. Same-class screening recorded (per the review item 2): ApiKeyNameString /
     ModelString are single-value assertions (correct); log.go's comma-ok
     `v.(string)` (@0xd1bc2f mismatch -> 0xd1be22 direct return, E5) and the
     `os.Hostname()` err discard (@0xd1baf8) both carry direct-return asm
     evidence — semantically correct, no same-class deviation.

Cascade: the R3O row ART-P07-0036 v1 -> v2 (the R3O_V2_SUFFIX appended; the
routine terminal re-pin); this script's self row ART-P07-0038. registry
3932 -> 3934 rows (0037 + 0038 appended; 0031/0033 re-pinned in place).
036 snapshot v81 -> v82; VAL-P06-002 follows v82; checkpoint pointer
S-20261201-026 (== the session_history tail); BT/PT stay B22 COMPLETED
(a remediation round does not flip the batch state). R3M..R3J and earlier
carriers are byte-untouched this round (their registry rows stay at the
R3N-era versions).

Review constraint carried forward: the next reconstruction batch (B23) stays
BLOCKED until the re-review of B22 passes (written into next_session_plan).

Depth-switch semantics unchanged: TPG_VERIFY_DEPTH=shallow (default) keeps
the --verify / production gate from spawning predecessor verifies; =full
spawns the 2-tuple (R3O, R3N). AGENTS sec.12.1 rule 6 stays the freeze decree.

Usage: p07_dirrect_r3p_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-refusal
"""
import ast as _ast
import builtins as _builtins
import csv, hashlib, json, os, re, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
# 验证链深度开关（用户裁决 2026-12-03）：TPG_VERIFY_DEPTH=shallow（默认）时本脚本的
# --verify 只跑自身断言+裸验证器，不再向下 spawn 前驱 --verify（递归闭包截断在调用层，
# 前驱终态由 reg==disk SHA256 断言链承接）；=full 时按 spawn 列表递归复跑（历史口径，
# 供一次性全链复核）。子进程继承该变量，shallow 语义随调用链传播。
VERIFY_SHALLOW = os.environ.get("TPG_VERIFY_DEPTH", "shallow") != "full"
BATCH = "P07-B22"
TASK = "P07-B22-R4"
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
R4_SCRIPT = "automation/scripts/p07_b21_r4_register.py"
DIRRECT_SCRIPT = "automation/scripts/p07_dirrect_register.py"
R1REG_SCRIPT = "automation/scripts/p07_dirrect_r1_register.py"
R2REG_SCRIPT = "automation/scripts/p07_dirrect_r2_register.py"
R3REG_SCRIPT = "automation/scripts/p07_dirrect_r3_register.py"
R3F_SCRIPT = "automation/scripts/p07_dirrect_r3f_register.py"
R3G_SCRIPT = "automation/scripts/p07_dirrect_r3g_register.py"
R3H_SCRIPT = "automation/scripts/p07_dirrect_r3h_register.py"
R3I_SCRIPT = "automation/scripts/p07_dirrect_r3i_register.py"
R3J_SCRIPT = "automation/scripts/p07_dirrect_r3j_register.py"
R3K_SCRIPT = "automation/scripts/p07_dirrect_r3k_register.py"
R3L_SCRIPT = "automation/scripts/p07_dirrect_r3l_register.py"
R3M_SCRIPT = "automation/scripts/p07_dirrect_r3m_register.py"
R3N_SCRIPT = "automation/scripts/p07_dirrect_r3n_register.py"
R3O_SCRIPT = "automation/scripts/p07_dirrect_r3o_register.py"
R3M_SELF_ART = "ART-P07-0034"
R3N_SELF_ART = "ART-P07-0035"
R3O_SELF_ART = "ART-P07-0036"
R3O_SCRIPT_REL = "automation/scripts/p07_dirrect_r3o_register.py"
SELF_ART = "ART-P07-0038"
SCRIPT_REL = "automation/scripts/p07_dirrect_r3p_register.py"

SESSION = "S-20261201-026"          # this R3P round's session row id (the tail)
R3M_SESSION = "S-20261201-023"
R3N_SESSION = "S-20261201-024"
R3O_SESSION = "S-20261201-025"
R3M_ANCHOR = "2026-12-03T02:57:21Z"  # the R3M production anchor (036 v79)
R3N_ANCHOR = "2026-12-03T07:08:46Z"  # the R3N production anchor (036 v80)
R3O_ANCHOR = "2026-12-03T07:27:49Z"  # the R3O production anchor (036 v81)
SNAP_ROW = "ART-P06-036"
VAL002 = "VAL-P06-002"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

SNAP_VER_PREV = "83"
SNAP_VER_NEW = "91"
FINAL_ROWS = 3943      # 3942 + 1 (the R3Z self row; the r3y-v2/0046 row and carrier rows re-pinned in place)
SH_ROWS_FINAL = 116    # 115 + this round's session row
REG_ROWS_PRE = 3936
REG_TAIL_PREV = R3O_SELF_ART
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
SH_ROWS_PRE = 109
IT_ROWS = 104
FP_R06_PRE = 44
FP_R06_NEW = 87        # the B25 delivery: 78 + the 9 R06 rows
FP_ROW_ART = "ART-P02-002"
FP_VER_PREV = "27"
FP_VER_NEW = "31"
LOG_GO = "reconstruction/app/internal/pkg/log/log.go"
INTID_GO = "reconstruction/app/internal/pkg/intid/intid.go"
INTID_TEST_GO = "reconstruction/app/internal/pkg/intid/intid_test.go"
MOD008_JSON = "analysis/reconstruction/source_mapping/MOD-008.json"
MOD006_JSON = "analysis/reconstruction/source_mapping/MOD-006.json"
B22_DELIVERABLES = [LOG_GO, INTID_GO, MOD008_JSON, MOD006_JSON]
DELIVERABLES = B22_DELIVERABLES + [INTID_TEST_GO]  # the scan face gains the test
B21_DELIVERABLES = None  # bound from the B21 module at runtime (13 files)
ART_IDS = [SELF_ART, "ART-P07-0037"]
R3M_VAL002_FOLLOW = '；executed_at 跟随 v79 快照（P07-B22 首批重建登记）'
R3N_VAL002_FOLLOW = '；executed_at 跟随 v80 快照（P07-B22-R2 验证链死规则 v2 收敛）'
R3O_VAL002_FOLLOW = '；executed_at 跟随 v81 快照（P07-B22-R3 勘误轮）'
R3P_VAL002_FOLLOW = '；executed_at 跟随 v82 快照（P07-B22-R4 B22 首批外审整改）'
R3O_V2_SUFFIX = '；v2（P07-B22-R4/S-20261201-026 B22 首批外审整改轮）：终态钉扎维护至 P07-B22-R4 终态；sha/size 随写入重算'
SNAP79_DESC = ('VAL-P06-002 验证记录（v79：P07-B22 首批重建登记（log 包全量 5+intid 首批 3）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）')
SNAP80_DESC = ('VAL-P06-002 验证记录（v80：P07-B22-R2 验证链死规则 v2（2 元组）收敛（R3M/R3L/R3K/R3J 四载体 spawn 列表修剪为 2 元组；历史载体冻结令——R3I 及更早宽度不再追溯修剪）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）')
SNAP81_DESC = ('VAL-P06-002 验证记录（v81：P07-B22-R3 勘误轮（R3N verify s24 col4 期望 TASK→BATCH 一处笔误修复）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）')
SNAP82_DESC = 'VAL-P06-002 验证记录（v82：P07-B22-R4 B22 首批外审整改（RequestIdString 单值断言修复+intid_test.go 行为测试）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3M_CK_NEXT_PLAN = ('P07-B22 首批重建登记完成（log 包全量 5+intid 首批 3，MOD-006 部分交付 3/88 首例如实调和；ISSUE-P06-059 按用户裁决同步语义处置——log.New 读侧加锁+三处引用落位）。下一步：外部复审 B22 首批；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）')
R3N_CK_NEXT_PLAN = ('验证链死规则 v2（2 元组）收敛完成（P07-B22-R2）：R3M/R3L/R3K/R3J 四载体 spawn 列表（run_verify+生产包络双处）修剪为 2 元组；历史载体冻结令落地——R3I 及更早宽度不再追溯修剪，仅例行级联重钉；AGENTS §12.1 规则 6 改写为冻结条款。下一步：外部复审 B22 首批（含 R3N 收敛轮）；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）')
R3O_CK_NEXT_PLAN = 'R3N 轮 verify s24 col4 期望笔误勘误完成（P07-B22-R3，R3N v2）：外部复审 B22 首批（含 R3N 收敛轮+R3O 勘误轮）仍为下一步；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'

R3P_CK_NEXT_PLAN = 'B22 首批外审整改完成（P07-B22-R4）：RequestIdString 单值断言修复（comma-ok→单值，失配 panic 与原程序一致，asm @0xd17778 JNZ→panicdottypeE 证据链）+intid_test.go 行为测试（ART-P07-0037，错误类型输入必须 panic+string 正常+零值空串）+MOD-006 映射/FP 行勘误段落位+FP 行 ART-P02-002 v28 重钉。下一步：待外审复审 B22 首批；复审通过前不推进 B23（外审明令）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'

CK_R3P_PREFIX = " P07-B22-R4 B22 首批外审整改轮（" + SESSION
MF_R3P_PREFIX = " P07-B22-R4 B22 batch-1 external-review remediation (" + SESSION

# ---- R3R (the B22 batch-1 re-review remediation) constants, added by the R3R round ----
DIRRECT_R3R_SESSION = "S-20261201-027"
R3R_VAL002_FOLLOW = '；executed_at 跟随 v83 快照（P07-B22-R5 B22 首批复审整改）'
SNAP83_DESC = 'VAL-P06-002 验证记录（v83：P07-B22-R5 B22 首批复审整改（22 份 analysis.md 伪源码断言形态勘误+intid_test.go wantPanic 强化+R3P/R3O 载体重钉）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3R_CK_NEXT_PLAN = 'B22 首批复审整改完成（P07-B22-R5）：①外审第 1 条——FUNC-0xd17720 analysis.md 伪源码断言形态勘误（comma-ok 渲染→单值断言+追加勘误段，历史结论不变）；同类全量排查 22 份修正（intid 家族 string×20/int×1/float64×1，asm 逐份核实 JNZ→panicdottypeE）+5 份复核正确不动（e19080/e19120/e5b740/e5b6a0 真 comma-ok JNZ→直返零值；d2f980 assertI2I2 ok 形态）+1 份简化渲染声明（e646c0 类型分派）；②外审第 2 条——intid_test.go wantPanic 强化（runtime.Error+interface conversion 前缀断言，排除意外 panic 假阳性）；③级联：44 报告行 v2+metadata 22 份随动重钉+0037 v2+0036 v3+0038 v2+R3P/R3O 载体源码例行重钉（R3O shallow verify 4 处 stale pin 由 R3P 轮遗留，本轮如实修复）+036 v83（3935 行 0 drift）+VAL-P06-002 跟随 v83。下一步：待外审复审 B22 首批（R4+R5 整改面）；复审通过后解锁 B23（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3P_V2_SUFFIX = '；v2（P07-B22-R5/S-20261201-027 B22 首批复审整改轮）：终态钉扎维护至 P07-B22-R5 终态；sha/size 随写入重算'
R3O_V3_SUFFIX = '；v3（P07-B22-R5/S-20261201-027 B22 首批复审整改轮）：终态钉扎维护至 P07-B22-R5 终态（含 R3P 轮遗留的 shallow verify stale pin 修复）；sha/size 随写入重算'
TEST_V2_SUFFIX = '；v2（P07-B22-R5/S-20261201-027 外审复审整改②）：wantPanic 强化——断言 panic 为 runtime.Error 且消息前缀 interface conversion（排除意外 panic 假阳性）'
MF_R3R_PREFIX = ' P07-B22-R5 B22 batch-1 re-review remediation (S-20261201-027'

# ---- R3S (the B22 re-review PASS closure + the B23 opening) constants, added by the R3S round ----
DIRRECT_R3S_SESSION = "S-20261201-028"
R3S_VAL002_FOLLOW = '；executed_at 跟随 v84 快照（P07-B22-R6 复审通过收口+B23 开批）'
SNAP84_DESC = 'VAL-P06-002 验证记录（v84：P07-B22-R6 复审通过收口+B23 开批（BT/PT 开批行+R3R/R3P/R3O 三载体例行重钉）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3S_CK_NEXT_PLAN = 'B22 首批外审复审通过（P07-B22-R6 收口，GitHub 静态复审 @HEAD 5e9c23d：6 项确认——AGENTS §12.1 TPG_VERIFY_DEPTH 文档与实现一致/d17720 单值断言伪源码+勘误段/22 份同类排查/wantPanic runtime.Error+interface conversion 断言/R3P·R3O stale pin 修复与登记同步/登记面 3935 行 0 drift 指针一致；3 项保留如实入档——shallow 为默认、full 模式仍下探冻结陈旧 R3N 验证链不得描述为当前全链 PASS、go build BLOCK go.sum+DEP-082 留 P09），B23 阻塞解除并开批（9 函数：d1ab20 ApiKeyString/d17960 RequestModelString/d1abe0 AisgApiKeyString/d1ad60 ApiKeyShortString/d17ec0 ResponseDatasetsInfoString/d17de0 ParamMessageOuterString/d1a220 IsFlagInnerBool 谓词闭包/d17a20 AppString/d17c60 LocationString，基础层高入度优先）。下一步：B23 首批实施（intid.go 同文件续建 6×48 同构+ApiKeyShortString 53 指令 min(len,16) 截断+ParamMessageOuterString 60 指令双键路由 IsFlagInnerBool→CMOVNZ+IsFlagInnerBool 47 指令谓词，产出源码+映射+FP 行，沿 B22 产出规范；intid 剩余 85→76 如实调和，实施收口轮落表）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3P_V3_SUFFIX = '；v3（P07-B22-R6/S-20261201-028 复审通过收口+B23 开批轮）：终态钉扎维护至 P07-B22-R6 终态；sha/size 随写入重算'
R3O_V4_SUFFIX = '；v4（P07-B22-R6/S-20261201-028 复审通过收口+B23 开批轮）：终态钉扎维护至 P07-B22-R6 终态；sha/size 随写入重算'
MF_R3S_PREFIX = ' P07-B22-R6 B22 re-review PASS closure + B23 opening (S-20261201-028'

# ---- R3T (the B23 batch-1 delivery) constants, added by the R3T round ----
DIRRECT_R3T_SESSION = "S-20261201-029"
R3T_VAL002_FOLLOW = '；executed_at 跟随 v85 快照（P07-B23 首批交付登记）'
SNAP85_DESC = 'VAL-P06-002 验证记录（v85：P07-B23 首批交付登记（9 函数 R01→R06+MOD-006 映射 12/88+R3S/R3R/R3P/R3O/R3M 五载体例行重钉（R3M 系跨载体 self-test 状态耦合随动，已披露）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3T_CK_NEXT_PLAN = 'B23 首批交付完成（P07-B23，S-20261201-029）：9 函数 R01→R06_IMPLEMENTED（ApiKeyString/RequestModelString/AisgApiKeyString/ApiKeyShortString min(len,16) 截断/ResponseDatasetsInfoString/ParamMessageOuterString 双键路由/IsFlagInnerBool Bool 谓词缺省 false/AppString/LocationString），intid 12/88 部分交付三方如实调和（mapping summary implemented=12==module_tasks rec 12==源码函数数 12）；独立对抗 review 无 blocker（27+45 坐标抽查/零 comma-ok/gofmt 零输出）；同族模板放量先例——AGENTS §8 放宽口径（87630ce）下后续批可放大。下一步：待外审复审 B23 首批；复审通过前不推进 B24（沿 B22 约束先例）；后续批次规划（intid 剩余 76：string 族余量可放量单批+int64 族 28+int 族 13+bool 族余 8+float64/time.Time 各 1，按 §8 模板成熟度自适应，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
D31_V3_SUFFIX = '；v3（P07-B23/S-20261201-029 B23 首批交付）：intid.go 续建 9 函数（B22 3+B23 9=12/88；ApiKeyString/RequestModelString/AisgApiKeyString/ApiKeyShortString 截断/ResponseDatasetsInfoString/ParamMessageOuterString 双键路由/IsFlagInnerBool Bool 谓词/AppString/LocationString；零 comma-ok；与 P06-B15 报告逐坐标一致）'
D33_V3_SUFFIX = '；v3（P07-B23/S-20261201-029 B23 首批交付）：mappings 3→12 条（9 新增，P06-B15 报告+DWARF 源位派生）+summary implemented 3→12+partial_delivery_note 续段（12/88 三方调和）'
D37_V3_SUFFIX = '；v3（P07-B23/S-20261201-029 B23 首批交付）：新增 4 测试函数（ApiKeyShortString 截断/ParamMessageOuterString 双键路由/IsFlagInnerBool 谓词/HomogeneousReaders 表驱动×6；wrong-type 用例衔接 wantPanic runtime.Error+interface conversion 断言）'
R3P_V4_SUFFIX = '；v4（P07-B23/S-20261201-029 B23 首批交付轮）：终态钉扎维护至 P07-B23 终态；sha/size 随写入重算'
R3O_V5_SUFFIX = '；v5（P07-B23/S-20261201-029 B23 首批交付轮）：终态钉扎维护至 P07-B23 终态；sha/size 随写入重算'
MF_R3T_PREFIX = ' P07-B23 B23 batch-1 delivery (S-20261201-029'

# ---- R3V (the P07-B24 delivery) constants, added by the R3V round ----
DIRRECT_R3V_SESSION = "S-20261201-031"
R3V_VAL002_FOLLOW = '；executed_at 跟随 v87 快照（P07-B24 交付登记）'
SNAP87_DESC = 'VAL-P06-002 验证记录（v87：P07-B24 交付登记（string 描述符族 25 函数 R01→R06+MOD-006 映射 37/88+B24 开批收口同轮+七载体重钉 0042 v2/0041 v3/0040 v4/0039 v5/0038 v6/0036 v7/0034 v5（0034 系跨载体 self-test 状态耦合随动，已披露）+0043 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3V_CK_NEXT_PLAN = 'B24 同族放量批交付完成（P07-B24，S-20261201-031）：string 描述符族 36=11+25 全量收尾（24×48 指令同构+PotVarString 60 指令键拼接分化 runtime.concatstring2），intid 37/88 三方如实调和（mapping summary implemented=37==module_tasks rec 37==源码函数数 37）；独立对抗 review PASS 零 P1（25/25 坐标与冻结 DB 相符/DWARF 源位 25/25/族完整性 36=11+25/PotVarString 拼接序 ABI 实证）。下一步：待外审复审 B24；复审通过前不推进 B25（沿 B22/B23 约束先例）；后续批次规划（intid 剩余 51 机械推导=function_master 88−已实现 37：int 族 41+bool 族 8+float64 1+time.Time 1，按函数名后缀机械分族，int/int64 细分以 DWARF 签名恢复为准，按 §8 模板成熟度自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
MF_R3V_PREFIX = " P07-B24 B24 delivery (S-20261201-031"
R3P_V6_SUFFIX = '；v6（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3O_V7_SUFFIX = '；v7（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
D31_V4_SUFFIX = '；v4（P07-B24/S-20261201-031 B24 交付）：intid.go 续建 25 函数（B22 3+B23 9+B24 25=37/88；string 描述符族 36=11+25 收尾；24 同构+PotVarString 键拼接分化；零 comma-ok；与 P06-B15 报告逐坐标一致）'
D33_V4_SUFFIX = '；v4（P07-B24/S-20261201-031 B24 交付）：mappings 12→37 条（25 新增，P06-B15 报告+DWARF 源位派生）+summary implemented 12→37+partial_delivery_note 续段（37/88 三方调和）'
D37_V4_SUFFIX = '；v4（P07-B24/S-20261201-031 B24 交付）：新增 TestPotVarString（键拼接分化含 wantPanic 断言）+TestHomogeneousReaders 表驱动扩至 30 例（B24 24 同构成员）'

# ---- R3W (the B24 re-review closure + the B25 opening) constants, added by the R3W round ----
DIRRECT_R3W_SESSION = "S-20261201-032"
R3W_VAL002_FOLLOW = '；executed_at 跟随 v88 快照（P07-B24 复审通过收口+B25 开批）'
SNAP88_DESC = 'VAL-P06-002 验证记录（v88：P07-B24 复审通过收口+B25 开批（BT/PT B25 开批行+R3V/R3U/R3T/R3S/R3R/R3P/R3O 七活载体重钉（0034 审计零触碰）+0044 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3W_CK_NEXT_PLAN = 'B24 外审复审通过（P07-B24 R3W 收口，GitHub 静态复审 @HEAD 25bd36e：B24 通过，25 函数交付零新 P1；3 项保留如实入档——go.sum/DEP-082 编译阻塞 R07/P09 测试设计通过≠测试运行通过、R3M/R3N 历史冻结验证状态未解决 full 模式不得宣称全链 PASS、本轮未本地复跑 R3V 自测/七载体验证/ELF 独立复核依据提交内独立审查记录），B25 阻塞解除并开批（9 函数：d1a520 PromptTokensInt/d1a5e0 PromptCacheHitTokensInt/d1a8e0 CompletionTokensInt/d1aa60 AdmQidInt/d187e0 CreatedInt/d18660 DemoteLevelInt/d1a820 PromptOrgTokensInt/d1aee0 RealOrgIdInt/d1a760 HttpCodeInt 45i 分化双路零值返 200，int 断言模板首例批高入度降序）。下一步：B25 首批实施（intid.go 同文件续建 8×int 断言同构+HttpCodeInt 45 指令分化，产出源码+映射+FP 行，沿 B23/B24 产出规范；intid 剩余 51→42 如实调和，实施收口轮落表；DWARF 细分=int 断言 13（0xf3a640）+int64 断言 28（0xf3a700 断言后同宽转 int）+bool 8（0xf3a500）+float64 1+time.Time 1 已由 P06-B15 报告恢复，无需新分析；int64/bool/float/time 模板批次随后续轮次按 §8 自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
MF_R3W_PREFIX = " P07-B24 R3W B24 re-review PASS closure + B25 opening (S-20261201-032"
R3P_V7_SUFFIX = '；v7（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3O_V8_SUFFIX = '；v8（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'

# ---- R3X (the P07-B25 delivery) constants, added by the R3X round ----
DIRRECT_R3X_SESSION = "S-20261201-033"
R3X_ANCHOR = "2026-12-04T00:00:00Z"  # the R3X production anchor (pre-committed)
R3X_VAL002_FOLLOW = '；executed_at 跟随 v89 快照（P07-B25 交付登记）'
SNAP89_DESC = 'VAL-P06-002 验证记录（v89：P07-B25 交付登记（int 断言族首例批 9 函数 R01→R06+MOD-006 映射 46/88+B25 收口（BT/PT B25 行就地 COMPLETED，沿 B23 区间先例 session=S-032/033）+R3W/R3V/R3U/R3T/R3S/R3R/R3P/R3O 八活载体重钉（0034 系跨载体 self-test 状态耦合随动，已披露）+0045 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3X_CK_NEXT_PLAN = 'B25 首批交付完成（P07-B25，S-20261201-033）：int 断言族首例批 9 函数 R01→R06（8 同构+HttpCodeInt 45 指令分化双路零值返 200 MOV EAX,0xc8 @0xd1a7c3/@0xd1a7ce；real_org 键名独立取证非 real_org_id），intid 46/88 三方如实调和（mapping summary implemented=46==module_tasks rec 46==源码函数数 46）；独立对抗 review PASS 零 P1/P2（键常量 9/9 ELF dd 直读三方一致、asm 全量直读 ≥6 坐标/函数、HttpCodeInt 双 200 分化保真）。审查 NOTE 随附（如实）：P06-B15 冻结面 FUNC-0xd1a760 analysis.md 第二条 JZ 误标 @0xd1a7a7（asm 实测 @0xd1a7ac，语义零影响），属冻结面 erratum 范畴待后续轮，不混入本批。下一步：待外审复审 B25（复审通过前不推进 B26——沿 B22/B23/B24 约束先例）；B26 规划：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
MF_R3X_PREFIX = " P07-B25 B25 delivery (S-20261201-033"
R3P_V8_SUFFIX = '；v8（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3O_V9_SUFFIX = '；v9（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
D31_V5_SUFFIX = '；v5（P07-B25/S-20261201-033 B25 交付）：intid.go 续建 9 函数（B22 3+B23 9+B24 25+B25 9=46/88；int 断言族首例批 8 同构+HttpCodeInt 45 指令分化双路零值返 200；real_org 键名独立取证；零 comma-ok；与 P06-B15 报告逐坐标一致）'
D33_V5_SUFFIX = '；v5（P07-B25/S-20261201-033 B25 交付）：mappings 37→46 条（9 新增，P06-B15 报告+DWARF 源位派生）+summary implemented 37→46+partial_delivery_note 续段（46/88 三方调和）'
D37_V5_SUFFIX = '；v5（P07-B25/S-20261201-033 B25 交付）：TestHomogeneousReaders 表驱动扩至 38 例（B25 8 同构成员）+新增 TestHttpCodeInt（分化成员双路零值返 200 含 wantPanic 断言）+intCases 8 成员'

# ---- R3Y (the P07-B25 re-review rework) constants, added by the R3Y round ----
DIRRECT_R3Y_SESSION = "S-20261204-034"
R3Y_ANCHOR = "2026-12-04T00:00:00Z"  # the R3Y production anchor (pre-committed; == the R3X anchor value)
R3Y_VAL002_FOLLOW = '；executed_at 跟随 v90 快照（P07-B25 外审复审整改登记）'
SNAP90_DESC = 'VAL-P06-002 验证记录（v90：P07-B25 外审复审整改登记（3 份函数报告 analysis.md v1→v2 伪源码顺序重排+勘误 bullet+metadata.json files.analysis.md 钉扎随动 3 行 v1→v2+BT/PT B25 行复审整改注记+九活载体重钉（0045 v2/0044 v3/0043 v4/0042 v5/0041 v6/0040 v7/0039 v8/0038 v9/0036 v10，0034 冻结零触碰审计）+0046 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3Y_CK_NEXT_PLAN = 'R3Y 外审复审整改轮完成（P07-B25，S-20261204-034）：B25 外审有条件通过（GitHub 静态复审 @HEAD 2c771b4），主体一致项全部核实（9 函数 R06、mapping/进度 46/88、HttpCodeInt 双路 200 分化、real_org 键名、B26 未提前开批）；唯一整改项已落地=3 份函数报告（FUNC-0xd1a8e0/0xd1aa60/0xd1aee0）analysis.md v1→v2（手写伪源码块 c.Get 置于 ContextIsNil 闸之前与本报告汇编坐标矛盾，已按汇编控制流重排为前置 if 块+勘误 bullet；metadata.json files.analysis.md 钉扎随动 v1→v2），其余 6 份逐份实测正确零触碰；外审举例 FUNC-0xd1a520 经逐份实测顺序正确（L16 ContextIsNil < L19 Get），外审举例有误已如实注明。下一步：待外审复审 R3Y 整改轮（复审通过前不推进 B26——沿 B22/B23/B24 约束先例）；复审通过后开 B26：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
MF_R3Y_PREFIX = " P07-B25 B25 external-review rework (S-20261204-034"

# ---- R3Z (the P07-B25 round-2 rework: self-test negatives + the
# table-driven re-pin) constants, added by the R3Z round ----
DIRRECT_R3Z_SESSION = "S-20261204-035"
R3Z_ANCHOR = "2026-12-04T00:00:00Z"  # the R3Z production anchor (pre-committed; == the R3Y anchor value)
R3Z_VAL002_FOLLOW = '；executed_at 跟随 v91 快照（P07-B25 外审二轮整改自测补强登记）'
SNAP91_DESC = 'VAL-P06-002 验证记录（v91：P07-B25 外审二轮整改自测补强登记（r3y 0046 v1→v2 run_self_test 补合成负向用例（错误顺序/正确块/缺勘误 bullet/丢坐标）+report_findings 抽纯函数 _go_block_findings+IT 新增 ISSUE-P07-001（登记脚本膨胀表驱动收敛，OPEN）+VR 新增 VAL-P07-001..008 执行实测记录+BT/PT B25 行整改随注+十活载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）+0047 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3Z_CK_NEXT_PLAN = 'R3Z 外审二轮整改登记轮完成（P07-B25，S-20261204-035）：外审二轮有条件通过 @HEAD 746d12e 三项发现全落地。①r3y 0046 v1→v2 自测负向补强：report_findings 每文件 go 块检查抽纯函数 _go_block_findings（盘面行为不变），run_self_test 补真实负向用例 4 条（合成错误顺序块（Get 前置+旧注释形闸行）断言 findings 非空且含顺序违规、合成正确块断言空、缺勘误 bullet、丢坐标）——修复 v1 自测注释声称负向而代码仅正对照的缺陷（外审二轮发现①）。②登记脚本膨胀 ISSUE-P07-001 登记（OPEN，AUDIT_FINDING）：R3Z 已践行 (a) 表驱动重钉+共享 helper（单表+通用确定性 patcher，needle 唯一/spent-missing 即 FATAL）；(b) B26 开批轮引入 automation/scripts/p07_register_common.py 公共模块（登记行 bump/needle 审计/状态面更新统一入口），历史冻结载体源码不再改写。③VR 执行实测记录 VAL-P07-001..008：r3y v2 self-test/refusal/verify+r3z self-test/生产/verify+裸验证器（3943 行 PASS 0 drift）+gofmt 零输出，r3z 写盘后顺序终门逐项复核 rc 与关键输出片段（预演副本逐字节实测，真仓收口复跑比对确认）。下一步：待外审复审 R3Z（复审通过前不推进 B26——沿 B22/B23/B24/B25 约束先例）；通过后开 B26：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值），且 B26 开批轮须践行 ISSUE-P07-001 公共模块收敛；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
MF_R3Z_PREFIX = ' P07-B25 B25 external-review round-2 rework: the r3y v2 self-test negatives + the table-driven ten-carrier re-pin (S-20261204-035'
CK_R3Z_PREFIX = ' P07-B25 B25 外审二轮整改自测补强轮（S-20261204-035'
R3Z_B25_NOTE = '；⑩外审二轮整改（S-20261204-035 R3Z 轮）：外审二轮有条件通过 @HEAD 746d12e，3 项发现全落地=r3y 0046 v2 自测负向补强（report_findings 抽纯函数 _go_block_findings+run_self_test 合成错误顺序/正确/缺 bullet/丢坐标 4 负向+正确正对照）+登记脚本膨胀 ISSUE-P07-001 登记（OPEN：(a) R3Z 表驱动重钉已践行 (b) B26 引入 p07_register_common.py 公共模块）+VR VAL-P07-001..008 执行实测记录（r3z 写盘后顺序终门逐一复核）；R3Z 表驱动十载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）；B26 仍锁（待 R3Z 复审通过）'
R3Y_V2_SUFFIX = '；v2（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：run_self_test 补真实负向用例+report_findings 抽纯函数+终态钉扎维护至 R3Z 终态；sha/size 随写入重算'
R3X_V3_SUFFIX = '；v3（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算'
R3W_V4_SUFFIX = '；v4（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算'
R3V_V5_SUFFIX = '；v5（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算'
R3U_V6_SUFFIX = '；v6（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算'
R3T_V7_SUFFIX = '；v7（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算'
R3S_V8_SUFFIX = '；v8（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算'
R3R_V9_SUFFIX = '；v9（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算'
R3P_V10_SUFFIX = '；v10（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算'
R3O_V11_SUFFIX = '；v11（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算'
R3P_V9_SUFFIX = '；v9（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3O_V10_SUFFIX = '；v10（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'

# ---- R3U (the P07-B23 erratum round) constants, added by the R3U round ----
DIRRECT_R3U_SESSION = "S-20261201-030"
R3U_VAL002_FOLLOW = '；executed_at 跟随 v86 快照（P07-B23/S-20261201-030 R3U 勘误轮）'
SNAP86_DESC = 'VAL-P06-002 验证记录（v86：P07-B23 R3U 勘误轮（BT/PT P07-B23 验收表述勘误+r3m/r3o/r3p FATAL 消息字面量与期望值 12 对齐+登记行级联重钉 0034 v4/0036 v6/0038 v5/0039 v4/0040 v3/0041 v2+0042 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3U_CK_NEXT_PLAN = 'R3U 勘误轮完成（P07-B23，S-20261201-030）：外审（GitHub 静态审核 HEAD ecfc012）两项勘误已实施——①BT/PT P07-B23 验收表述勘误（IsFlagInnerBool 缺省 false 非「缺省 true」例外族，依据 XOR EAX,EAX @0xd1a283/@0xd1a28b 冻结 DB 31c0；源码/MOD-006.json/报告语义面零改动）；②r3m/r3o/r3p FATAL 消息字面量与期望值 12 对齐（期望值逻辑零改动；r3n 3/3 自洽冻结面零触碰）+级联重钉（0034 v4/0036 v6/0038 v5+0039 v4/0040 v3/0041 v2+0042 自注册+036 v86）。下一步：待外审复审 R3U 勘误轮；复审通过前不推进 B24（沿 B22/B23 约束先例）；后续批次规划（intid 剩余 76：string 族余量可放量单批+int64 族 28+int 族 13+bool 族余 8+float64/time.Time 各 1，按 §8 模板成熟度自适应，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3P_R3U_SUFFIX = '；v5（P07-B23/S-20261201-030 R3U 勘误轮）：FATAL 消息字面量对齐+verify 级联重钉维护至 R3U 终态；sha/size 随写入重算'
R3O_R3U_SUFFIX = '；v6（P07-B23/S-20261201-030 R3U 勘误轮）：FATAL 消息字面量对齐+verify 级联重钉维护至 R3U 终态；sha/size 随写入重算'

CK_R3P_NOTE = (" P07-B22-R4 B22 首批外审整改轮（" + SESSION + "，锚点 {T}）：GitHub 静态审核"
 "（2026-12-03）对 B22 首批不通过——唯一实质逆向错误：intid.go RequestIdString()"
 "（FUNC-0xd17720）误写 comma-ok 形态（s, _ := v.(string)，失配返回空串），与 asm 证据"
 "（@0xd17778 JNZ→panicdottypeE @0xd177a5，单值断言失配必 panic）不符，属可观察行为差异。"
 "本轮整改四项：①intid.go 单值断言修复（comma-ok 两行块→return v.(string) 单值形态，与同文件"
 "ApiKeyNameString/ModelString 一致）；②新增 intid_test.go 行为测试（ART-P07-0037：三函数"
 "×错误类型输入必须 panic（recover 断言）+string 正常返回+!exist/nil 空串；mock 仅覆写 Get，"
 "ContextIsNil 对 mock 走 reflect 链返回 false 不触达嵌入接口；编译验证属 R07/P09 既有 BLOCK 口径）；"
 "③MOD-006.json FUNC-0xd17720 条目 notes 追加勘误段（历史不改写）+0033 行 v2 重钉；"
 "④function_progress FUNC-0xd17720 行 notes 追加勘误引用+FP 文件字节变化→ART-P02-002 v27→v28 重钉"
 "（R06 计数 44 不变，R06 状态不改——整改是行为对齐非状态降级）。同类排查结论（外审第 2 条，已核实）："
 "ApiKeyNameString/ModelString 为单值断言正确；log.go v.(string) comma-ok（@0xd1bc2f 失配→"
 "0xd1be22 直返，E5）与 os.Hostname() err 丢弃（@0xd1baf8）均有 asm 直返证据，语义正确，无同类偏差。"
 "登记面：0031 行 v2 重钉（源码勘误+0037 测试关联）+ART-P07-0037 新行（SOURCE_TEST）+0036 行 v1→v2"
 "（R3O_V2_SUFFIX 例行重钉）+本行 ART-P07-0038 自注册（3932→3934）+036 快照 v81→v82（3934 行 0 drift）"
 "+VAL-P06-002 跟随 v82。外审约束：复审通过前不推进 B23（next_session_plan 已写明）。"
 "R3M..R3J 及更早载体本轮零触碰（registry 行保持 R3N 时点版本）。深度开关语义不变（shallow 默认"
 "不向下 spawn，full 递归 R3O+R3N）。核验面：gofmt -l 零输出（含新测试文件）+裸验证器全表 0 drift"
 "+§12 扫描零命中；go build BLOCK（go.sum 未生成+DEP-082 内网模块——R07 属 P09 既有事项，如实记录）。"
 "本 checkpoint last_session_id=" + SESSION + "（恒等会话尾行）+last_completed_task_id=P07-B22"
 "（保持）+next_session_plan 更新+notes 追加本段（历史段落零改写）；manifest status 不动，"
 "notes 追加英文段；S-20261201-026 会话行。零触碰：log.go/十三份 B21 交付物/MOD-008.json/"
 "R3M..R3J 及更早载体源码/evidence_registry（788 行）/issue_tracker（103 行，061 OPEN "
 "created==updated）/go.mod/冻结面 0014-0016/AGENTS.md（规则 6 已为冻结条款）/p03+p05 验证器/census。")

MF_R3P_NOTE = (" P07-B22-R4 B22 batch-1 external-review remediation (" + SESSION + ", anchor {T}): "
 "the GitHub static review (2026-12-03) returned NOT PASSED on B22 batch-1 with ONE "
 "substantive reversing error: intid.go RequestIdString() (FUNC-0xd17720) was written as "
 "the comma-ok form (mismatch returns \"\") while the asm evidence (@0xd17778 JNZ -> "
 "panicdottypeE @0xd177a5) is the single-value form (mismatch MUST panic) — an observable "
 "behavior difference. This round: (1) the comma-ok block -> the single-value "
 "`return v.(string)` (the same shape as ApiKeyNameString/ModelString); (2) a NEW behavior "
 "test file intid_test.go (ART-P07-0037): all three key readers must panic on a non-string "
 "value, return the value for string, return \"\" for !exist/nil — the mock only overrides "
 "Get (ContextIsNil resolves it via the reflect chain, no embedded-interface call); the "
 "test's compile verification stays R07/P09 (the go.sum + DEP-082 BLOCK, recorded as-is); "
 "(3) MOD-006.json's FUNC-0xd17720 mapping notes gain the appended erratum segment (history "
 "zero-rewritten) + the ART-P07-0033 row re-pinned v2; (4) the function_progress "
 "FUNC-0xd17720 row notes gain the erratum reference + the FP file bytes change -> "
 "ART-P02-002 re-pinned v27 -> v28 (the R06 count stays 44; the R06 states are NOT "
 "downgraded — this is behavior alignment, not a state change). Same-class screening "
 "(review item 2, verified): ApiKeyNameString/ModelString are single-value (correct); "
 "log.go's comma-ok v.(string) (@0xd1bc2f mismatch -> 0xd1be22 direct return, E5) and the "
 "os.Hostname() err discard (@0xd1baf8) both carry direct-return asm evidence — no "
 "same-class deviation. Registered: ART-P07-0037 (SOURCE_TEST, new) + ART-P07-0038 (this "
 "script's self row) + 0031 v2 (the source erratum + the test linkage) + 0033 v2 + 0036 v2 "
 "(the R3O_V2_SUFFIX routine re-pin); registry 3932 -> 3934; 036 v81 -> v82 (3934 rows PASS "
 "0 drift); VAL-P06-002 follows v82. Review constraint: B23 stays BLOCKED until the B22 "
 "re-review passes (next_session_plan). R3M..R3J and earlier carriers byte-untouched (their "
 "rows stay at the R3N-era versions). Depth-switch semantics unchanged. Verification: "
 "gofmt -l zero output (the new test file included) + the bare validator full-table 0 drift "
 "+ the sec.12 scan zero hits; go build BLOCKED (go.sum + DEP-082 — R07/P09, recorded "
 "as-is). This checkpoint's last_session_id = " + SESSION + " (== the session_history "
 "tail), last_completed_task_id = P07-B22 (kept), next_session_plan updated, notes gained "
 "this appended paragraph (history zero-rewritten); the manifest status field NOT touched; "
 "the S-20261201-026 session row appended. Zero-touch: log.go / the 13 earlier B21 "
 "deliverables / MOD-008.json / the R3M..R3J and earlier carrier sources / evidence_registry "
 "(788 rows) / issue_tracker (103 rows, 061 OPEN created==updated) / go.mod / the FROZEN "
 "face 0014-0016 / AGENTS.md (rule 6 stays the freeze decree) / the p03+p05 validators / "
 "any census.")

SH_ROW_GOAL = ("B22 首批外审整改（P07-B22-R4）：RequestIdString 单值断言修复（comma-ok→单值）+"
               "intid_test.go 行为测试+MOD-006 映射勘误+FP 行勘误引用+036 v82")
SH_ROW_FIDS = "FUNC-0xd17720"
SH_ROW_WORK = ("p07_dirrect_r3p_register.py 生产（ART-P07-0038 自注册，快照 v82@3934 行 0 drift，"
               "锚点 {T}）；外审不通过项整改四项：①intid.go RequestIdString comma-ok 两行块→"
               "return v.(string) 单值形态（asm @0xd17778 JNZ→panicdottypeE @0xd177a5 证据链，"
               "与同文件 ApiKeyNameString/ModelString 一致）；②intid_test.go 新增（ART-P07-0037："
               "三函数错误类型输入必须 panic+string 正常+零值空串；mock 嵌入接口仅覆写 Get，"
               "ContextIsNil reflect 链兼容；编译验证 R07/P09 既有 BLOCK 口径）；③MOD-006.json "
               "d17720 条目 notes 追加勘误段+0033 v2；④FP d17720 行 notes 追加勘误引用+FP 字节"
               "变化→ART-P02-002 v28 重钉（R06 44 不变）。同类排查（外审第 2 条）：ApiKeyNameString/"
               "ModelString 单值正确；log.go comma-ok 两处（@0xd1bc2f/@0xd1baf8）有 asm 直返证据"
               "语义正确。级联：0031 v2+0036 v2（R3O_V2_SUFFIX）+ART-P07-0037/0038 新行（3932→3934）"
               "+036 v81→v82+VAL-P06-002 跟随 v82；外审约束：复审通过前不推进 B23；R3M..R3J 及更早"
               "载体零触碰；深度开关语义不变；gofmt -l 零输出；§12 扫描零命中；go build BLOCK"
               "（go.sum 未生成+DEP-082 内网模块，R07 属 P09——如实记录不虚报）")
SH_ROW_ARTS = ("ART-P07-0038（本脚本 REGISTRATION_SCRIPT）；ART-P07-0037（intid_test.go SOURCE_TEST 新行）；"
               "ART-P07-0031 v2（intid.go 勘误重钉）；ART-P07-0033 v2（MOD-006.json 勘误重钉）；"
               "ART-P07-0036 v2（R3O_V2_SUFFIX 例行重钉）；ART-P02-002 v28（FP 字节重钉）")
SH_ROW_PLAN = ("待外审复审 B22 首批（复审通过前不推进 B23——外审明令）；R07 编译验证属 P09"
               "（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/"
               "060/061+056 处置门禁，凭据轮换待用户操作）")
SH_ROW_NOTES = ("B22 首批外审整改（唯一实质错误：RequestIdString comma-ok→单值断言，失配 panic "
                "与原程序一致）；同类排查无同类偏差（ApiKeyNameString/ModelString 单值正确；"
                "log.go comma-ok 有 asm 直返证据）；R06 状态不降级（44 不变）；R3M..R3J 及更早"
                "载体零触碰；锚点 {T}；issue_tracker 103 行零触碰")

SELF_DESC = ("P07-B22-R4 B22 首批外审整改登记脚本：①登记面：ART-P07-0038 自注册+ART-P07-0037 "
             "新行（intid_test.go SOURCE_TEST，3932→3934）+ART-P07-0031/0033/0036 各 v2 重钉+"
             "ART-P02-002 v27→v28（FP 字节重钉）；②整改四项：intid.go RequestIdString comma-ok"
             "→单值断言（失配 panic 与原程序一致，asm @0xd17778 证据链）+intid_test.go 行为测试"
             "（三函数×错误类型 panic+string 正常+零值空串）+MOD-006.json d17720 notes 勘误段+FP "
             "d17720 行 notes 勘误引用；③级联：036 快照 v81→v82（3934 行 0 drift）+VAL-P06-002 "
             "跟随 v82+checkpoint 指针 S-20261201-026；外审约束：复审通过前不推进 B23；R3M..R3J "
             "及更早载体零触碰；深度开关语义不变（shallow 默认不向下 spawn，full 递归 R3O+R3N）；"
             "④核验面：gofmt -l 零输出（含新测试文件）+裸验证器全表 0 drift+§12 扫描零命中；"
             "go build BLOCK（go.sum 未生成+DEP-082 内网模块，R07 编译验证属 P09——既有事项，"
             "不虚报编译过）。IT 103 行零触碰。零触碰：log.go/十三份 B21 交付物/MOD-008.json/"
             "R3M..R3J 及更早载体源码/evidence_registry/go.mod/冻结面 0014-0016/AGENTS.md/"
             "session_history 已提交行/p03+p05 验证器/census；事务载体=一次性守卫+严格前置状态"
             "断言+BaseException 字节回滚+零触碰断言；自带 --self-test/--verify/--test-refusal")


def _r3o_constants(extra=""):
    """The R3O-era injection-block text reproduced for the builder's OLD-side
    needle (must byte-match what the R3O round wrote into the R3N carrier)."""
    return (
        "R3O_VAL002_FOLLOW = '；executed_at 跟随 v81 快照（P07-B22-R3 勘误轮）'\n"
        "SNAP81_DESC = 'VAL-P06-002 验证记录（v81：P07-B22-R3 勘误轮（R3N verify s24 col4 期望 TASK→BATCH 一处笔误修复）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'\n"
        "R3O_CK_NEXT_PLAN = 'R3N 轮 verify s24 col4 期望笔误勘误完成（P07-B22-R3，R3N v2）：外部复审 B22 首批（含 R3N 收敛轮+R3O 勘误轮）仍为下一步；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'\n"
        "R3N_V2_SUFFIX = '；v2（P07-B22-R3/S-20261201-025 勘误轮）：run_verify s24 col4 期望 TASK→BATCH（一处笔误，生产门禁不受影响）；终态钉扎维护至 P07-B22-R3 终态；sha/size 随写入重算'\n"
        f"{extra}"
    )


B21 = None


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
            sys.exit(f"FATAL: {name}: col mismatch (expected {n}, got {len(r)})")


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
        elif has_d and not has_u and not LOWERCASE_HEX_RE.fullmatch(v):
            out.append(v)
    return out


def scan_cred_fields(row, tag):
    for j, v in enumerate(row):
        if CRED_RE.search(v):
            sys.exit(f"FATAL: {tag} col {j}: credential-body pattern present (AGENTS §12)")
        tb = cred_shape_hits(v)
        if tb:
            sys.exit(f"FATAL: {tag} col {j}: token-shaped body present (len {len(tb[0])}, AGENTS §12)")


def scan_new_files(tag):
    """AGENTS sec.12 guard over the 4 B22 deliverables + the new test file + this script."""
    files = [os.path.abspath(__file__)] + [f"{ROOT}/{p}" for p in DELIVERABLES]
    for p in files:
        text = open(p, encoding="utf-8", errors="replace").read()
        if CRED_RE.search(text):
            sys.exit(f"FATAL: {tag}: sk- credential body present in {p} (AGENTS §12)")
        tb = cred_shape_hits(text, extra_exclude=(BINARY_ID.split(":")[1],))
        if tb:
            sys.exit(f"FATAL: {tag}: {len(tb)} credential-shaped body(ies) in {p} "
                     f"(first len {len(tb[0])}, AGENTS §12)")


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
    tree = _ast.parse(src)
    bound = set()
    for node in _ast.walk(tree):
        if isinstance(node, _ast.Name):
            if isinstance(node.ctx, (_ast.Store, _ast.Del)):
                bound.add(node.id)
        elif isinstance(node, (_ast.FunctionDef, _ast.AsyncFunctionDef, _ast.ClassDef)):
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


# ---------------- delivered-plane verification helpers ----------------

METHOD_RE = re.compile(r"^(.*)\.\(\*(\w+)\)\.(\w+)$")
CLOSURE_RE = re.compile(r"^(.*)\.(\w+)\.func(\d+)$")


def symbol_missing(sym, fid, text):
    """The B21 shape rules (verbatim port): method / closure / init / plain /
    compiler-decomposition (fid annotation)."""
    if sym.startswith("type:.eq."):
        return None if fid in text else "GENERATED fid not annotated"
    m = METHOD_RE.match(sym)
    if m:
        typ, meth = m.group(2), m.group(3)
        if re.search(rf"func \(\w+ \*{re.escape(typ)}\) {re.escape(meth)}\(", text):
            return None
        return f"method decl func (*{typ}) {meth}( not found"
    m = CLOSURE_RE.match(sym)
    if m:
        base = m.group(2)
        if re.search(rf"func \(\w+ \*?\w+\) {re.escape(base)}\(", text) \
                or re.search(rf"func {re.escape(base)}\(", text):
            return None
        return f"closure base decl for {base} not found"
    short = sym.rsplit(".", 1)[1]
    if short == "init" and re.search(r"func init\(", text):
        return None
    if re.search(rf"func {re.escape(short)}\(", text):
        return None
    if fid in text:
        return None
    return "fid not annotated in file"


RSTATE_MAP = {"R06": "R06_IMPLEMENTED", "R06_IMPLEMENTED": "R06_IMPLEMENTED"}


def load_mappings():
    out = {}
    for mid, rel, nmap in (("MOD-008", MOD008_JSON, 5),
                           ("MOD-006", MOD006_JSON, 46)):
        j = json.load(open(f"{ROOT}/{rel}", encoding="utf-8"))
        if j.get("module_id") != mid:
            sys.exit(f"FATAL: {rel}: module_id {j.get('module_id')!r} != {mid}")
        ms = j.get("mappings")
        if not isinstance(ms, list) or len(ms) != nmap:
            sys.exit(f"FATAL: {rel}: mappings {len(ms) if isinstance(ms, list) else '?'} != {nmap}")
        out[mid] = j
    # the MOD-006 partial-delivery reconciliation
    s6 = out["MOD-006"].get("summary")
    if s6 != {"total": 88, "implemented": 46, "placeholder": 0}:
        sys.exit(f"FATAL: MOD-006 summary drift {s6!r} (expected total=88/implemented=46/placeholder=0)")
    s8 = out["MOD-008"].get("summary")
    if s8 != {"total": 5, "implemented": 5, "placeholder": 0}:
        sys.exit(f"FATAL: MOD-008 summary drift {s8!r}")
    return out


def deliverable_findings(reg_byid=None):
    """The B22 carrier checks (used by --verify and preflight). Returns a list
    of finding strings (empty == clean). When reg_byid is given, the delivered
    r_state == the live function_progress column three-way check runs against
    the REGISTRY CSV state. Post-R3P: the RequestIdString single-value form is
    asserted (the external-review item)."""
    out = []
    mods = load_mappings()
    go_texts = {LOG_GO: open(f"{ROOT}/{LOG_GO}", encoding="utf-8").read(),
                INTID_GO: open(f"{ROOT}/{INTID_GO}", encoding="utf-8").read()}
    # gofmt over the whole tree (the new test file included)
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/app"],
                       capture_output=True, text=True)
    if r.returncode != 0:
        out.append(f"gofmt failed: {r.stderr[-200:]}")
    elif r.stdout.strip():
        out.append("gofmt -l reports unformatted file(s): " + r.stdout.strip()[:200])
    # the R3P erratum: the comma-ok form must be gone, the single-value form present
    itext = go_texts[INTID_GO]
    if "s, _ := v.(string)" in itext:
        out.append("intid.go: the comma-ok form survives (the R3P erratum unapplied)")
    if "return v.(string)" not in itext:
        out.append("intid.go: the single-value assertion form missing (the R3P erratum)")
    # the new behavior test file must exist and cover the three readers
    try:
        ttext = open(f"{ROOT}/{INTID_TEST_GO}", encoding="utf-8").read()
    except FileNotFoundError:
        ttext = ""
        out.append(f"{INTID_TEST_GO}: missing (the R3P review item 3)")
    for sym in ("RequestIdString", "ApiKeyNameString", "ModelString"):
        if sym not in ttext:
            out.append(f"{INTID_TEST_GO}: no behavior test for {sym}")
    # mapping-level checks
    for mid, j in mods.items():
        for m in j["mappings"]:
            fid, sym = m["function_id"], m["symbol"]
            grel = "reconstruction/" + m["file"]
            if grel not in go_texts:
                out.append(f"{mid}: {fid} file {m['file']!r} is not a B22 source")
                continue
            text = go_texts[grel]
            if fid not in text:
                out.append(f"{mid}: {fid} not annotated in the file")
                continue
            rs = symbol_missing(sym, fid, text)
            if rs:
                out.append(f"{mid}: {fid} symbol {sym!r} unresolved: {rs}")
            if m.get("r_state") not in RSTATE_MAP:
                out.append(f"{mid}: {fid} r_state {m.get('r_state')!r} outside the vocabulary")
            if not isinstance(m.get("evidence"), list) or not m["evidence"]:
                out.append(f"{mid}: {fid} evidence empty")
            # the function-header four elements: fid + batch + evidence + R-state
            for line in text.splitlines():
                if "Reconstruction of " + fid in line:
                    break
            else:
                out.append(f"{mid}: {fid} Reconstruction header missing")
    # the ISSUE-P06-059 three-reference check
    log_text = go_texts[LOG_GO]
    m8 = mods["MOD-008"]
    m8_notes = " ".join(str(x.get("notes", "")) for x in m8["mappings"]) \
        + " " + json.dumps(m8.get("deviations_from_task_brief", []), ensure_ascii=False)
    refs_ok = ("ISSUE-P06-059" in log_text) and ("ISSUE-P06-059" in m8_notes)
    if not refs_ok:
        out.append("ISSUE-P06-059 reference missing in the source comment or the MOD-008 mapping notes")
    # every Reconstruction header carries the full shape
    for grel, text in go_texts.items():
        for line in text.splitlines():
            if "Reconstruction of FUNC-" in line:
                if not ("(P06-B" in line and "evidence:" in line and "R-state:" in line):
                    out.append(f"{grel}: incomplete Reconstruction header: {line.strip()[:90]}")
    # three-way consistency vs the live function_progress rows
    if reg_byid is not None:
        fp = read_csv(f"{ROOT}/{FP}")
        assert_cols(fp, 15, "function_progress(verify)")
        fprow = {r[0]: r for r in fp[1:]}
        for mid, j in mods.items():
            for m in j["mappings"]:
                fid, rs = m["function_id"], m["r_state"]
                fr = fprow.get(fid)
                if fr is None:
                    out.append(f"{mid}: {fid} absent from function_progress")
                    continue
                if fr[2] != RSTATE_MAP[rs]:
                    out.append(f"{mid}: {fid} r_state {rs!r} (={RSTATE_MAP[rs]}) != "
                               f"progress column {fr[2]!r}")
                if fr[1] != "F06_SEMANTIC_ANALYZED":
                    out.append(f"{mid}: {fid} analysis_status {fr[1]!r} drifted (dual-track)")
    return out


# ------------------------------ patch builders ------------------------------

def build_r3o_v2(src):
    """R3O registrar (ART-P07-0036) v1 -> v2: the routine terminal re-pin to
    the R3P state (zero source change to R3O itself this round)."""
    src = _sub1(src,
        '\nSNAP_VER_NEW = "81"\n',
        '\nSNAP_VER_NEW = "82"\n',
        'r3o snap version def')
    src = _sub1(src,
        "\nFINAL_ROWS = 3932      # 3931 + 1 (this script's self row; zero deliverables)",
        '\nFINAL_ROWS = 3934      # 3932 + 2 (the intid_test.go row + the R3P self row)',
        'r3o final rows def')
    src = _sub1(src,
        "\nSH_ROWS_FINAL = 106    # 105 + this round's session row",
        "\nSH_ROWS_FINAL = 107    # 106 + this round's session row",
        'r3o sh rows def')
    src = _sub1(src,
        '\nSH_ROWS_PRE = 105\n',
        '\nSH_ROWS_PRE = 106\n',
        'r3o sh rows pre def')
    src = _sub1(src,
        '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != SELF_ART:',
        '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0038":',
        'r3o ar tail')
    src = _sub1(src,
        '    self_row = byid[SELF_ART]\n    blob = open(os.path.abspath(__file__), "rb").read()\n    if self_row[10] != "1" or self_row[12] != SESSION \\',
        '    self_row = byid.get(SELF_ART)\n    blob = open(os.path.abspath(__file__), "rb").read()\n    if self_row is None or self_row[10] != "2" or self_row[12] != SESSION \\',
        'r3o self pin guard')
    src = _sub1(src,
        '            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} "\n                 "reg==disk state")',
        '            or not self_row[13].endswith(R3O_V2_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {SESSION} "\n                 "reg==disk state (the R3P re-pin)")',
        'r3o self pin')
    src = _sub1(src,
        'if "s24[0][4] != BATCH" not in open(f"{ROOT}/{R3N_SCRIPT}",',
        'if "s24[0][4] != BATCH" not in open(f"{ROOT}/{R3N_SCRIPT}",  # noqa: the R3O erratum marker stays',
        'r3o s24 marker')
    src = _sub1(src,
        '    scan_new_files("VERIFY")\n    r36 = byid.get(SNAP_ROW)\n    snap_path = f"{ROOT}/{SNAP}"\n    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP81_DESC:',
        '    scan_new_files("VERIFY")\n    r36 = byid.get(SNAP_ROW)\n    snap_path = f"{ROOT}/{SNAP}"\n    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP82_DESC:',
        'r3o 036 desc pin')
    src = _sub1(src,
        '    if len(_v2) != 1 or _v2[0][14] != r36[11] \\\n            or not _v2[0][15].endswith(R3O_VAL002_FOLLOW) \\',
        '    if len(_v2) != 1 or _v2[0][14] != r36[11] \\\n            or not _v2[0][15].endswith(R3P_VAL002_FOLLOW) \\',
        'r3o VR tail pin')
    src = _sub1(src,
        '    if mf.get("status") != MF_STATUS_OK \\\n            or MF_R3O_PREFIX not in mf.get("notes", ""):',
        '    if mf.get("status") != MF_STATUS_OK \\\n            or MF_R3P_PREFIX not in mf.get("notes", ""):',
        'r3o mf pin')
    src = _sub1(src,
        'R3O_VAL002_FOLLOW = \'；executed_at 跟随 v81 快照（P07-B22-R3 勘误轮）\'',
        'R3O_VAL002_FOLLOW = \'；executed_at 跟随 v81 快照（P07-B22-R3 勘误轮）\'\n'
        'R3P_VAL002_FOLLOW = \'；executed_at 跟随 v82 快照（P07-B22-R4 B22 首批外审整改）\'\n'
        'SNAP82_DESC = \'VAL-P06-002 验证记录（v82：P07-B22-R4 B22 首批外审整改（RequestIdString 单值断言修复+intid_test.go 行为测试）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）\'\n'
        'R3P_CK_NEXT_PLAN = \'B22 首批外审整改完成（P07-B22-R4）：RequestIdString 单值断言修复（comma-ok→单值，失配 panic 与原程序一致，asm @0xd17778 JNZ→panicdottypeE 证据链）+intid_test.go 行为测试（ART-P07-0037，错误类型输入必须 panic+string 正常+零值空串）+MOD-006 映射/FP 行勘误段落位+FP 行 ART-P02-002 v28 重钉。下一步：待外审复审 B22 首批；复审通过前不推进 B23（外审明令）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）\'\n'
        'R3O_V2_SUFFIX = \'；v2（P07-B22-R4/S-20261201-026 B22 首批外审整改轮）：终态钉扎维护至 P07-B22-R4 终态；sha/size 随写入重算\'\n'
        'MF_R3P_PREFIX = \' P07-B22-R4 B22 batch-1 external-review remediation (S-20261201-026\'',
        'r3o constants')
    return src


INTID_OLD = ('\t\ts, _ := v.(string) // 单值断言形态：失配 → panicdottypeE（0x40f940）@0xd177a5\n'
             '\t\treturn s           // ptr=[RBX] @0xd1777a；len=[RBX+8] @0xd1777d\n')
INTID_NEW = ('\t\treturn v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd17775；失配 JNZ @0xd17778 → panicdottypeE（0x40f940）@0xd177a5\n')


def build_intid_v2(src):
    """intid.go (ART-P07-0031) v1 -> v2: the RequestIdString comma-ok block ->
    the single-value assertion form (the external-review item)."""
    src = _sub1(src, INTID_OLD, INTID_NEW, 'intid s24 comma-ok -> single-value')
    return src


MOD006_ERRATUM = ('；勘误（GitHub 外审 2026-12-03，P07-B22-R4）：初版源码误写 comma-ok 形态'
                  '（s, _ := v.(string)），与 asm 证据（@0xd17778 JNZ→panicdottypeE）不符，'
                  '已改单值断言 v.(string) 使失配 panic 与原程序一致')


def build_mod006_v2(src):
    """MOD-006.json (ART-P07-0033) v1 -> v2: the FUNC-0xd17720 mapping notes
    gain the appended erratum segment (history zero-rewritten)."""
    j = json.loads(src)
    ms = j.get("mappings")
    if not isinstance(ms, list) or len(ms) != 3:
        sys.exit(f"PATCHER REFUSAL: mod006 mappings drift ({len(ms) if isinstance(ms, list) else '?'})")
    hit = 0
    for m in ms:
        if m.get("function_id") == "FUNC-0xd17720":
            notes = m.get("notes") or ""
            if MOD006_ERRATUM in notes:
                sys.exit("PATCHER REFUSAL: mod006 erratum already present (spent)")
            m["notes"] = notes + MOD006_ERRATUM
            hit += 1
    if hit != 1:
        sys.exit(f"PATCHER REFUSAL: mod006 FUNC-0xd17720 rows {hit} (expected 1)")
    return json.dumps(j, ensure_ascii=False, indent=2) + "\n"


BUILDERS = (
    (R3O_SCRIPT, build_r3o_v2, "0036"),
    (INTID_GO, build_intid_v2, "0031"),
    (MOD006_JSON, build_mod006_v2, "0033"),
)

# (aid, path, new suffix, want_pre_v) — the single routine-re-pin row
CARRIERS = (
    (R3O_SELF_ART, R3O_SCRIPT, R3O_V2_SUFFIX, "2"),
)
# deliverable rows re-pinned in place this round (version +1, no new row)
IN_PLACE_ROWS = (
    ("ART-P07-0031", INTID_GO, D31_V5_SUFFIX),
    ("ART-P07-0033", MOD006_JSON, D33_V5_SUFFIX),
)
# untouched carriers (the R3N-era rows) — versions/hashes must NOT move
UNTOUCHED_IDS = ("ART-P07-0017", "ART-P07-0018", "ART-P07-0019", "ART-P07-0020",
                 "ART-P07-0021", "ART-P07-0022", "ART-P07-0023", "ART-P07-0024",
                 "ART-P07-0025", "ART-P07-0026", "ART-P07-0027", "ART-P07-0028",
                 "ART-P07-0029", "ART-P07-0034", "ART-P07-0035")
FROZEN = (("ART-P07-0014", B21_SCRIPT),
          ("ART-P07-0015", "automation/scripts/p07_b21_r1_register.py"),
          ("ART-P07-0016", "automation/scripts/p07_b21_r2_register.py"))


def bump_carrier_row(rows, aid, script_rel, T, size, sha, suffix, want_pre_v):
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
    if (r[13] or "").endswith(suffix):
        sys.exit(f"PRE-WRITE REFUSAL: {aid} already carries the R3P suffix")
    r[8], r[9] = size, sha
    r[10] = str(int(r[10]) + 1)
    r[11] = T
    r[12] = SESSION
    r[13] = r[13] + suffix
    return out


def bump_in_place_row(rows, aid, rel, T, blob_new, suffix):
    """Re-pin a deliverable row in place: version +1, sha/size recomputed from
    the new on-disk bytes, the erratum suffix appended."""
    out = [r[:] for r in rows]
    idx = [i for i, rr in enumerate(out[1:], 1) if rr and rr[0] == aid]
    if len(idx) != 1:
        sys.exit(f"FATAL: {aid} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[6] != rel:
        sys.exit(f"PRE-WRITE REFUSAL: {aid} path drifted ({r[6]!r})")
    if (r[13] or "").endswith(suffix):
        sys.exit(f"PRE-WRITE REFUSAL: {aid} already carries the R3P erratum suffix")
    r[8] = str(len(blob_new.encode("utf-8")))
    r[9] = hashlib.sha256(blob_new.encode("utf-8")).hexdigest()
    r[10] = str(int(r[10]) + 1)
    r[11] = T
    r[12] = SESSION
    r[13] = r[13] + suffix
    return out


def bump_fp_row(rows, T):
    """Re-pin the FP row (ART-P02-002) in place: the FP file bytes change this
    round (the d17720 notes erratum)."""
    out = [r[:] for r in rows]
    idx = [i for i, rr in enumerate(out[1:], 1) if rr and rr[0] == FP_ROW_ART]
    if len(idx) != 1:
        sys.exit(f"FATAL: {FP_ROW_ART} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[10] != FP_VER_PREV:
        sys.exit(f"PRE-WRITE REFUSAL: {FP_ROW_ART} version {r[10]!r} != {FP_VER_PREV!r}")
    r[8] = str(os.path.getsize(f"{ROOT}/{FP}"))
    r[9] = sha256(f"{ROOT}/{FP}")
    r[10] = FP_VER_NEW
    r[11] = T
    r[12] = SESSION
    return out


# ------------------------------ tracking builders -----------------------------

def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    v2i = [i for i, r in enumerate(out[1:], 1) if r and r[0] == VAL002]
    if len(v2i) != 1:
        sys.exit(f"FATAL: {VAL002} rows {len(v2i)} != 1")
    r = out[v2i[0]]
    if R3P_VAL002_FOLLOW in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v82 marker already present (target spent)")
    if not r[15].endswith(R3O_VAL002_FOLLOW):
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} not at the R3O tail (drifted)")
    r[14] = T
    r[15] = r[15] + R3P_VAL002_FOLLOW
    return out


def build_ck(c, T, pre_plan):
    if c.get("last_session_id") != R3O_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_session_id "
                 f"{c.get('last_session_id')!r} != {R3O_SESSION!r} (target spent)")
    if c.get("last_completed_task_id") != BATCH \
            or c.get("status") != "P07_IN_PROGRESS" \
            or c.get("current_phase") != "P07_IN_PROGRESS" \
            or c.get("current_batch_id") != BATCH \
            or c.get("current_module_id") != "MOD-006;MOD-008":
        sys.exit("PRECONDITION REFUSAL: checkpoint untouched keys drifted")
    if c.get("last_checkpoint_time") != R3O_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_checkpoint_time "
                 f"{c.get('last_checkpoint_time')!r} != {R3O_ANCHOR!r}")
    if CK_R3P_PREFIX in c.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: checkpoint R3P paragraph already present")
    if c.get("next_session_plan") != pre_plan:
        sys.exit("PRE-WRITE REFUSAL: checkpoint next_session_plan drifted")
    new_c = dict(c)
    # last_completed_task_id stays P07-B22 (kept, not flipped)
    new_c["last_session_id"] = SESSION
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = R3P_CK_NEXT_PLAN
    new_c["notes"] = new_c.get("notes", "") + CK_R3P_NOTE.replace("{T}", T)
    return new_c


def build_mf(m, T):
    if m.get("status") != MF_STATUS_OK:
        sys.exit(f"PRE-WRITE REFUSAL: manifest status {m.get('status')!r} != "
                 f"{MF_STATUS_OK!r} (must stay)")
    if MF_R3P_PREFIX in m.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: manifest R3P paragraph already present")
    if m.get("binary_id") != BINARY_ID:
        sys.exit("PRE-WRITE REFUSAL: manifest binary_id drift")
    new_m = dict(m)
    new_m["notes"] = new_m.get("notes", "") + MF_R3P_NOTE.replace("{T}", T)
    return new_m


def build_sh(sh_rows, T):
    if any(r and r[0] == SESSION for r in sh_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: session_history {SESSION} row already "
                 "present (target spent)")
    if not sh_rows or not sh_rows[-1] or sh_rows[-1][0] != R3O_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{(sh_rows[-1][0] if sh_rows and sh_rows[-1] else None)!r} "
                 f"!= {R3O_SESSION!r}")
    row = [SESSION, "2026-12-03", SH_ROW_GOAL, "P07", BATCH,
           SH_ROW_FIDS,
           SH_ROW_WORK.replace("{T}", T),
           SH_ROW_ARTS,
           "0", "0", "0", "tracking/session/session_checkpoint.json",
           SH_ROW_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return sh_rows + [row]


def build_fp(fp_rows, T):
    """function_progress: the FUNC-0xd17720 row notes gain the erratum
    reference (col 14 append; the dual-track columns untouched)."""
    out = [r[:] for r in fp_rows]
    idx = [i for i, r in enumerate(out[1:], 1) if r and r[0] == "FUNC-0xd17720"]
    if len(idx) != 1:
        sys.exit(f"FATAL: FUNC-0xd17720 rows {len(idx)} != 1")
    r = out[idx[0]]
    if "P07-B22-R4" in r[14]:
        sys.exit("PRE-WRITE REFUSAL: the d17720 FP notes already carry the R3P erratum")
    if r[1] != "F06_SEMANTIC_ANALYZED" or r[2] != "R06_IMPLEMENTED":
        sys.exit("PRE-WRITE REFUSAL: the d17720 dual-track columns drifted")
    r[14] = (r[14] + "；勘误（P07-B22-R4/S-20261201-026 B22 首批外审整改）：初版源码误写 "
             "comma-ok 形态，已改单值断言（失配 panic 与原程序一致，asm @0xd17778 证据链）；"
             "行为测试 intid_test.go（ART-P07-0037）；R06 状态不降级")
    return out


def build_script_row(T):
    return [SELF_ART, TASK, BATCH, "", "", "REGISTRATION_SCRIPT", SCRIPT_REL,
            "PYTHON", str(os.path.getsize(os.path.abspath(__file__))),
            sha256(os.path.abspath(__file__)), "1", T, SESSION,
            SELF_DESC, "VERIFIED", "ART-P06-035;ART-P06-046"]


def build_test_row(T):
    blob = open(f"{ROOT}/{INTID_TEST_GO}", "rb").read()
    return [ART_IDS[1], TASK, BATCH, "", "", "SOURCE_CODE", INTID_TEST_GO,
            "GO", str(len(blob)), hashlib.sha256(blob).hexdigest(), "1", T,
            SESSION,
            ("B22 首批外审整改行为测试 intid 包：intid_test.go（三键读取器 ×"
             "错误类型输入必须 panic（recover 断言，原程序 panicdottypeE 抛 "
             "runtime.Error）+string 正常返回+!exist/nil 空串；mock 嵌入 "
             "gin_core.Context 接口仅覆写 Get，ContextIsNil 对 mock 走 reflect "
             "链返回 false 不触达嵌入接口；gofmt 全净；编译验证 R07/P09 既有 "
             "BLOCK 口径）——整改源码行 ART-P07-0031 的外审第 3 条"),
            "VERIFIED", "ART-P07-0031;ART-P07-0033"]


def _write_csv(path, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)


# ------------------------------- production ----------------------------------

def run_production(T):
    global B21, B21_DELIVERABLES
    B21 = _load_carrier(f"{ROOT}/{B21_SCRIPT}")
    B21_DELIVERABLES = B21.DELIVERABLES
    ar0 = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard ----
    hits = []
    if any(a in byid for a in ART_IDS):
        hits.append("artifact_registry: " + "/".join(a for a in ART_IDS if a in byid))
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_R3P_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R3P paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R3P_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R3P paragraph already present")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and R3P_VAL002_FOLLOW in _v2m[0][15]:
        hits.append(f"validation_results: {VAL002} v82 marker already present")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _r036_0 = byid.get(SNAP_ROW)
    if _r036_0 is not None and _r036_0[10] == SNAP_VER_NEW:
        hits.append(f"artifact_registry: {SNAP_ROW} already at v{SNAP_VER_NEW}")
    if any(r and r[6] == INTID_TEST_GO for r in ar0[1:]):
        hits.append(f"artifact_registry: a row pinning {INTID_TEST_GO} already present")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions (the post-R3O state) ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != BATCH \
            or _ck0.get("current_module_id") != "MOD-006;MOD-008" \
            or _ck0.get("last_completed_task_id") != BATCH \
            or _ck0.get("last_checkpoint_time") != R3O_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R3O state")
    if _ck0.get("last_session_id") != \
            (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R3P "
                 f"base (checkpoint {_ck0.get('last_session_id')!r} vs tail "
                 f"{(_sh0[-1][0] if _sh0 and _sh0[-1] else None)!r})")
    if _ck0.get("next_session_plan") != R3O_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail="
                 f"{(ar0[-1][0] if ar0 and ar0[-1] else None)!r}; expected "
                 f"{REG_ROWS_PRE} / {REG_TAIL_PREV})")
    _clash = sorted(set(ART_IDS) & set(byid))
    if _clash:
        sys.exit(f"PRECONDITION REFUSAL: ART-P07 id clash: {_clash}")
    # the erratum target exists on disk (the comma-ok form), reg==disk
    _r31 = byid.get("ART-P07-0031")
    _intid_b = open(f"{ROOT}/{INTID_GO}", "rb").read()
    if _r31 is None or _r31[10] != "1" or _r31[6] != INTID_GO \
            or _r31[9] != hashlib.sha256(_intid_b).hexdigest() \
            or _r31[8] != str(len(_intid_b)):
        sys.exit("PRECONDITION REFUSAL: ART-P07-0031 not at the v1 reg==disk "
                 "pre-R3P state")
    if "s, _ := v.(string)" not in _intid_b.decode("utf-8"):
        sys.exit("PRECONDITION REFUSAL: the comma-ok form absent from intid.go "
                 "(the erratum target spent)")
    _r33 = byid.get("ART-P07-0033")
    _m6_b = open(f"{ROOT}/{MOD006_JSON}", "rb").read()
    if _r33 is None or _r33[10] != "1" or _r33[6] != MOD006_JSON \
            or _r33[9] != hashlib.sha256(_m6_b).hexdigest() \
            or _r33[8] != str(len(_m6_b)):
        sys.exit("PRECONDITION REFUSAL: ART-P07-0033 not at the v1 reg==disk "
                 "pre-R3P state")
    # the routine re-pin row (R3O) at v1, reg==disk
    for aid, path, _suffix, want_v in CARRIERS:
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk pre-R3P state")
    # the untouched carriers (the R3N-era rows): versions/hashes must NOT move
    for aid in UNTOUCHED_IDS:
        r = byid.get(aid)
        if r is None:
            sys.exit(f"PRECONDITION REFUSAL: untouched carrier {aid} missing")
        r_pre = {x[0]: x for x in ar0[1:]}.get(aid)
        if r[10] != r_pre[10] or r[9] != r_pre[9] or r[8] != r_pre[8] \
                or r[13] != r_pre[13]:
            sys.exit(f"PRECONDITION REFUSAL: untouched carrier {aid} row drifted")
    # the FP row at the pre-R3P version, reg==disk
    _rfp = byid.get(FP_ROW_ART)
    if _rfp is None or _rfp[10] != FP_VER_PREV \
            or _rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or _rfp[9] != sha256(f"{ROOT}/{FP}"):
        sys.exit(f"PRECONDITION REFUSAL: {FP_ROW_ART} not at the v{FP_VER_PREV} pin")
    # the FROZEN face still byte-pinned
    for aid, path in FROZEN:
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: frozen {aid} does not pin the "
                     f"on-disk carrier (reg==disk): {path}")
    # 036 v81 + snapshot file
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != SNAP_VER_PREV \
            or _r036[8] != str(os.path.getsize(f"{ROOT}/{SNAP}")) \
            or _r036[9] != sha256(f"{ROOT}/{SNAP}"):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v{SNAP_VER_PREV} pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE \
            or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] \
            or _r036[11] != R3O_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != R3O_ANCHOR \
            or not _v2m[0][15].endswith(R3O_VAL002_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the R3O tail state")
    _it0 = read_csv(f"{ROOT}/{IT}")
    assert_cols(_it0, 17, "issue_tracker(pre)")
    if len(_it0) - 1 != IT_ROWS or not _it0 or not _it0[-1] \
            or _it0[-1][0] != "ISSUE-P06-061" \
            or _it0[-1][8] != "OPEN" or _it0[-1][14] != _it0[-1][15]:
        sys.exit("PRECONDITION REFUSAL: issue_tracker drifted")
    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(pre)")
    if len(ev) - 1 != EVREG_ROWS_PRE or not ev or not ev[-1] \
            or ev[-1][0] != EV_TAIL_PREV:
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    _bt0 = read_csv(f"{ROOT}/{BT}")
    assert_cols(_bt0, 16, "batch_tasks(pre)")
    if len(_bt0) - 1 != 22 or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != BATCH or _bt0[-1][10] != "COMPLETED" \
            or _bt0[-1][9] != "1":
        sys.exit("PRECONDITION REFUSAL: batch_tasks not at the B22 COMPLETED state")
    _pt0 = read_csv(f"{ROOT}/{PT}")
    assert_cols(_pt0, 15, "project_tasks(pre)")
    if len(_pt0) - 1 != 108 \
            or sum(1 for x in _pt0[1:] if x and x[0] == TASK) != 0 \
            or not _pt0[-1] or _pt0[-1][6] != "COMPLETED" or _pt0[-1][13] == "":
        sys.exit("PRECONDITION REFUSAL: project_tasks not at the B22 COMPLETED state")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != R3O_SESSION:
        sys.exit(f"PRECONDITION REFUSAL: session_history rows/tail drifted "
                 f"({len(_sh0) - 1}, tail "
                 f"{(_sh0[-1][0] if _sh0 and _sh0[-1] else None)!r})")
    _fp0 = read_csv(f"{ROOT}/{FP}")
    assert_cols(_fp0, 15, "function_progress(pre)")
    if sum(1 for x in _fp0[1:] if x[2] == "R06_IMPLEMENTED") != FP_R06_PRE:
        sys.exit("PRECONDITION REFUSAL: function_progress R06 count drifted")
    _mt0 = read_csv(f"{ROOT}/{MT}")
    assert_cols(_mt0, 14, "module_tasks(pre)")
    _mtd = {x[0]: x for x in _mt0[1:]}
    for mid, nrec in (("MOD-006", "3"), ("MOD-008", "5")):
        x = _mtd.get(mid)
        if x is None or x[6] != nrec or x[9] != "IN_PROGRESS":
            sys.exit(f"PRECONDITION REFUSAL: module_tasks {mid} not at the "
                     f"rec={nrec}/IN_PROGRESS post-B22 state")
    # the bare validator: FULL PASS expected (0 drift)
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"PRECONDITION REFUSAL: pre-R3P bare validator rc="
                 f"{g.returncode}: {g.stdout[-400:]}")
    # patcher pre-states: the R3P needles must be unspent
    src = open(f"{ROOT}/{R3O_SCRIPT}", encoding="utf-8").read()
    if "DIRRECT_R3P_SESSION" in src or "R3P_VAL002_FOLLOW" in src:
        sys.exit(f"PRE-WRITE REFUSAL: {R3O_SCRIPT} already carries the R3P "
                 "constants (target spent)")
    # dry-run the patchers (strict round: apply once, assert self-refusal)
    built = {}
    for path, builder, _aid in BUILDERS:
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
        if path.endswith(".py"):  # Go/JSON deliverables are not Python-parseable
            ast_undefined_names(once, path)
        built[path] = once
    # gofmt: the whole tree must stay clean (the new test file included)
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/app"],
                       capture_output=True, text=True)
    if r.returncode != 0 or r.stdout.strip():
        sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean: {r.stdout.strip()[:200]}")
    # §12 scan over the deliverables + the new test + this script
    scan_new_files("production")
    scan_new_record_texts(CK_R3P_NOTE.replace("{T}", T),
                          MF_R3P_NOTE.replace("{T}", T),
                          SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
                          SH_ROW_NOTES.replace("{T}", T),
                          SH_ROW_FIDS, SH_ROW_ARTS,
                          R3P_VAL002_FOLLOW, SNAP82_DESC,
                          R3P_CK_NEXT_PLAN, SELF_DESC, R3O_V2_SUFFIX,
                          MOD006_ERRATUM)

    # ================= Phase 1: read-only build =================
    final_rows = len(ar0) - 1 + 2
    assert final_rows == FINAL_ROWS, final_rows
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T,
                      _ck0.get("next_session_plan"))
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)
    new_fp = build_fp(_fp0, T)

    # ============ Transaction: everything inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    _plane = [REG, SNAP, VR, SH, CK, MF, BT, PT, FP, MT,
              R3_SCRIPT, R4_SCRIPT, DIRRECT_SCRIPT, R1REG_SCRIPT, R2REG_SCRIPT,
              R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT, R3H_SCRIPT, R3I_SCRIPT,
              R3J_SCRIPT, R3K_SCRIPT, R3L_SCRIPT, R3M_SCRIPT, B21_SCRIPT,
              "automation/scripts/p07_b21_r1_register.py",
              "automation/scripts/p07_b21_r2_register.py",
              "AGENTS.md",
              IT, EVREG, INTID_GO, MOD006_JSON] \
        + list(B21_DELIVERABLES) + list(B22_DELIVERABLES)
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in _plane])
    try:
        # ---- Phase 2a: carrier/registrar + deliverable byte upgrades ----
        for path, _builder, _aid in BUILDERS:
            p06_txn.atomic_write(f"{ROOT}/{path}", built[path].encode("utf-8"))
        # the R3O registry row is re-pinned from the edited bytes below, so the
        # built R3O source must equal the on-disk bytes before the pin
        r3o_built = built[R3O_SCRIPT]

        # ---- Phase 2b: tracking files (VR/CK/MF/SH/FP; BT/PT/MT zero-touch) ----
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{CK}", dump_json_nl(new_ck))
        p06_txn.atomic_write(f"{ROOT}/{MF}", dump_json_nl(new_mf))
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/{FP}", p06_txn.rows_to_bytes(new_fp))
        assert_cols(read_csv(f"{ROOT}/{FP}"), 15, "function_progress(final)")

        # ---- Phase 2c: registry (bumped rows + new rows) + snapshot ----
        new_ar = [row[:] for row in ar0]
        for aid, path, suffix, want_v in CARRIERS:
            blob_new = built[path]
            new_ar = bump_carrier_row(new_ar, aid, path, T,
                                      str(len(blob_new.encode("utf-8"))),
                                      hashlib.sha256(
                                          blob_new.encode("utf-8")).hexdigest(),
                                      suffix, want_v)
        for aid, rel, suffix in IN_PLACE_ROWS:
            blob_new = open(f"{ROOT}/{rel}", "rb").read().decode("utf-8")
            new_ar = bump_in_place_row(new_ar, aid, rel, T, blob_new, suffix)
        # the FP file bytes changed (the d17720 notes erratum) -> re-pin
        new_ar = bump_fp_row(new_ar, T)
        new_ar.append(build_test_row(T))
        new_ar.append(build_script_row(T))
        assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I",
                               f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r = new_ar[byid2[SNAP_ROW]]
        assert r[10] == SNAP_VER_PREV, r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = SNAP_VER_NEW
        r[11] = T
        r[12] = SESSION
        r[13] = SNAP82_DESC
        r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")
        # 盘面重算断言
        _arf = read_csv(reg_path)
        _b = {x[0]: x for x in _arf[1:]}
        for aid, path, _suffix, _v in CARRIERS:
            if _b[aid][9] != sha256(f"{ROOT}/{path}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{path}")):
                sys.exit(f"FATAL: the bumped {aid} pin does not match the "
                         "on-disk carrier bytes (盘面重算 mismatch)")
        for aid, rel in (("ART-P07-0030", LOG_GO), ("ART-P07-0031", INTID_GO),
                         ("ART-P07-0032", MOD008_JSON), ("ART-P07-0033", MOD006_JSON),
                         ("ART-P07-0037", INTID_TEST_GO)):
            if _b[aid][9] != sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: {aid} pin does not match the on-disk bytes")
        if _b["ART-P07-0030"][10] != "1" or _b["ART-P07-0032"][10] != "1":
            sys.exit("FATAL: the zero-touch deliverable rows moved (0030/0032)")

        # zero-touch integrity (the FROZEN bytes, log.go, MOD-008.json, BT/PT/MT)
        _zt = (IT, EVREG, BT, PT, MT, LOG_GO, MOD008_JSON, B21_SCRIPT,
               "automation/scripts/p07_b21_r1_register.py",
               "automation/scripts/p07_b21_r2_register.py") \
            + tuple(B21_DELIVERABLES)
        for x in _zt:
            if open(f"{ROOT}/{x}", "rb").read() != states[f"{ROOT}/{x}"]:
                sys.exit(f"FATAL: ZERO-TOUCH file modified: {x}")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        # 验证链死规则 v2 + 深度开关（用户裁决 2026-12-03）：shallow（默认）包络门禁
        # 不向下 spawn 前驱 --verify（本脚本 --verify 已含全套自身断言+裸验证器，
        # 前驱终态由 reg==disk SHA256 断言链承接）；full 才递归复跑（历史口径）。
        # --self-test 门禁保留全量 15 载体。
        if not VERIFY_SHALLOW:
            for path, marker in ((R3O_SCRIPT, "R3O VERIFY PASS"),
                                 (R3N_SCRIPT, "R3N VERIFY PASS")):
                v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                                    "--verify"], capture_output=True, text=True,
                                   timeout=10800)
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
        for path in (DIRRECT_SCRIPT, R3_SCRIPT, R4_SCRIPT, R1REG_SCRIPT,
                     R2REG_SCRIPT, R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT,
                     R3H_SCRIPT, R3I_SCRIPT, R3J_SCRIPT, R3K_SCRIPT, R3L_SCRIPT,
                     R3M_SCRIPT, R3N_SCRIPT, R3O_SCRIPT):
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
    print(f"OK P07-B22-R4 remediation records written with anchor {T}")
    print(f"  the intid.go RequestIdString comma-ok block -> the single-value "
          f"form (the external-review item; the asm @0xd17778 JNZ->panicdottypeE "
          f"evidence chain); the NEW behavior test {INTID_TEST_GO} (ART-P07-0037: "
          f"the three key readers panic on a non-string value, string returns, "
          f"!exist/nil return empty); MOD-006.json d17720 notes + the erratum "
          f"segment (0033 v2); the FP d17720 row notes + the erratum reference "
          f"(ART-P02-002 v28, R06 stays 44); the R3O row ART-P07-0036 v1 -> v2 "
          f"(the R3O_V2_SUFFIX routine re-pin); the self row ART-P07-0038 "
          f"(registry {FINAL_ROWS} rows tail \"ART-P07-0039\", v2, reg==disk, the R3R re-pin); 036 "
          f"snapshot v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift, "
          f"gate-validated); VAL-P06-002 follows v{SNAP_VER_NEW}; checkpoint "
          f"last_session_id={DIRRECT_R3R_SESSION} (== the session_history tail), "
          f"last_completed_task_id=P07-B22 (kept); B23 BLOCKED until the B22 "
          f"re-review passes (next_session_plan); R3M..R3J and earlier carriers "
          f"byte-untouched (their rows stay at the R3N-era versions); the "
          f"depth-switch semantics unchanged; gofmt -l zero output (the new "
          f"test file included); go build BLOCKED (go.sum + DEP-082 — R07/P09); "
          f"final gates INSIDE the envelope: "
          f"{'the bare validator only (shallow)' if VERIFY_SHALLOW else 'the R3O+R3N 2-tuple --verify (full)'}"
          f" + sixteen --self-test PASS + the bare validator 0 drift")


def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != "ART-P07-0047":
        sys.exit(f"VERIFY FAIL: registry not at the R3Z terminal state (the R3Z re-pin target) "
                 f"(rows={len(ar) - 1}, tail="
                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "
                 f"{FINAL_ROWS} / \"ART-P07-0047\")")
    self_row = byid.get(SELF_ART)
    blob = open(os.path.abspath(__file__), "rb").read()
    if self_row is None or self_row[10] != "10" or self_row[12] != DIRRECT_R3Z_SESSION \
            or self_row[6] != SCRIPT_REL \
            or not self_row[13].endswith(R3P_V10_SUFFIX) \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v10 {DIRRECT_R3Z_SESSION} "
                 "reg==disk state (the R3Z re-pin)")
    # the R3O row at v2 with the routine suffix, reg==disk
    ro = byid.get(R3O_SELF_ART)
    ro_blob = open(f"{ROOT}/{R3O_SCRIPT}", "rb").read()
    if ro is None or ro[10] != "11" or ro[12] != DIRRECT_R3Z_SESSION \
            or ro[6] != R3O_SCRIPT \
            or not ro[13].endswith(R3O_V11_SUFFIX) \
            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \
            or ro[8] != str(len(ro_blob)):
        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v11 {DIRRECT_R3Z_SESSION} "
                 "reg==disk state (the R3Z re-pin)")
    if "R3P_VAL002_FOLLOW" not in ro_blob.decode("utf-8"):
        sys.exit(f"VERIFY FAIL: {R3O_SCRIPT} does not carry the R3P constants")
    # the deliverable rows (0031/0033 at v5, reg==disk — the B25 delivery)
    for aid, rel, sfx in IN_PLACE_ROWS:
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != "5" or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v2 reg==disk state")
        if not (r[13] or "").endswith(sfx):
            sys.exit(f"VERIFY FAIL: {aid} desc lacks the R3P erratum suffix")
    # the test row (0037) at v5, reg==disk (the B25 delivery)
    r37 = byid.get(ART_IDS[1])
    tb = open(f"{ROOT}/{INTID_TEST_GO}", "rb").read()
    if r37 is None or r37[10] != "5" or r37[6] != INTID_TEST_GO \
            or not (r37[13] or "").endswith(D37_V5_SUFFIX) \
            or r37[9] != hashlib.sha256(tb).hexdigest() \
            or r37[8] != str(len(tb)):
        sys.exit(f"VERIFY FAIL: {ART_IDS[1]} not at the v5 reg==disk state (the R3X re-pin)")
    # the intid.go erratum form on disk
    itext = open(f"{ROOT}/{INTID_GO}", encoding="utf-8").read()
    if "s, _ := v.(string)" in itext or "return v.(string)" not in itext:
        sys.exit(f"VERIFY FAIL: {INTID_GO} not at the single-value form "
                 "(the R3P erratum)")
    # the untouched carriers: their registry rows stay at the R3N-era state
    for aid in UNTOUCHED_IDS:
        r = byid.get(aid)
        if r is None:
            sys.exit(f"VERIFY FAIL: untouched carrier {aid} missing")
        b = open(f"{ROOT}/{r[6]}", "rb").read()
        if r[9] != hashlib.sha256(b).hexdigest() or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: untouched carrier {aid} drifted (reg!=disk)")
    # log.go / MOD-008.json zero-touch pins
    for aid, rel in (("ART-P07-0030", LOG_GO), ("ART-P07-0032", MOD008_JSON)):
        r = byid.get(aid)
        if r is None or r[6] != rel:
            sys.exit(f"VERIFY FAIL: {aid} row missing or path drifted")
        if r[10] != "1" or r[8] != str(os.path.getsize(f"{ROOT}/{rel}")) \
                or r[9] != sha256(f"{ROOT}/{rel}"):
            sys.exit(f"VERIFY FAIL: {aid} moved (zero-touch violated)")
    # the FROZEN face still byte-pinned
    for aid, path in FROZEN:
        b = open(f"{ROOT}/{path}", "rb").read()
        r = byid.get(aid)
        if r is None or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: frozen {aid} drifted (reg!=disk)")
    # the B22 deliverable checks (three-way consistency etc.) + the R3P forms
    findings = deliverable_findings(reg_byid=byid)
    if findings:
        sys.exit("VERIFY FAIL: B22 deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in findings[:20]))
    scan_new_files("VERIFY")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP91_DESC:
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
    if ck.get("last_session_id") != DIRRECT_R3Z_SESSION or not sh or not sh[-1] \
            or sh[-1][0] != DIRRECT_R3Z_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3Z_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("last_completed_task_id") != "P07-B25":
        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id must stay "
                 "P07-B25 (the R3X delivery flip, kept by the R3Y/R3Z reworks)")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    s26 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s26) != 1 or s26[0][4] != BATCH \
            or s26[0][3] != "P07" or s26[0][1] != "2026-12-03":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    s25 = [x for x in sh[1:] if x and x[0] == R3O_SESSION]
    if len(s25) != 1 or s25[0][4] != "P07-B22":
        sys.exit(f"VERIFY FAIL: the {R3O_SESSION} session row missing/drifted")
    s33 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3X_SESSION]
    if len(s33) != 1 or s33[0][4] != "P07-B25" \
            or s33[0][3] != "P07" or s33[0][1] != "2026-12-04" \
            or s33[0][8] != "9":
        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3X_SESSION} session row missing/drifted")
    s34 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3Y_SESSION]
    if len(s34) != 1 or s34[0][4] != "P07-B25" \
            or s34[0][3] != "P07" or s34[0][1] != "2026-12-04" \
            or s34[0][8] != "0":
        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")
    s35 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3Z_SESSION]
    if len(s35) != 1 or s35[0][4] != "P07-B25" \
            or s35[0][3] != "P07" or s35[0][1] != "2026-12-04" \
            or s35[0][8] != "0":
        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Z_SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_OK \
            or MF_R3Z_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/R3Y paragraph drifted")
    vr = read_csv(f"{ROOT}/{VR}")
    _v2 = [x for x in vr[1:] if x and x[0] == VAL002]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(R3Z_VAL002_FOLLOW) \
            or R3Y_VAL002_FOLLOW not in _v2[0][15]:
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v91 follow state")
    it = read_csv(f"{ROOT}/{IT}")
    assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P07-001" \
            or it[-1][8] != "OPEN" or it[-1][14] != it[-1][15]:
        sys.exit("VERIFY FAIL: issue_tracker drifted")
    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_PRE or not ev or not ev[-1] \
            or ev[-1][0] != EV_TAIL_PREV:
        sys.exit("VERIFY FAIL: evidence_registry drifted")
    bt = read_csv(f"{ROOT}/{BT}")
    assert_cols(bt, 16, "batch_tasks(verify)")
    if len(bt) - 1 != 25 or not bt or len(bt) < 5 or not bt[-1] \
            or bt[-1][0] != "P07-B25" or bt[-1][10] != "COMPLETED" \
            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-032/033" \
            or bt[-2][0] != "P07-B24" or bt[-2][10] != "COMPLETED" \
            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-031" \
            or bt[-3][0] != "P07-B23" or bt[-3][10] != "COMPLETED" \
            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-028/029":
        sys.exit("VERIFY FAIL: batch_tasks not at the B23+B24+B25 COMPLETED "
                 "state")
    pt = read_csv(f"{ROOT}/{PT}")
    assert_cols(pt, 15, "project_tasks(verify)")
    if len(pt) - 1 != 111 \
            or not pt[-1] or len(pt) < 5 or pt[-1][0] != "P07-B25" \
            or pt[-1][6] != "COMPLETED" or pt[-1][13] != R3X_ANCHOR \
            or pt[-2][0] != "P07-B24" or pt[-2][6] != "COMPLETED" \
            or pt[-2][13] == "" \
            or pt[-3][6] != "COMPLETED" or pt[-3][13] == "":
        sys.exit("VERIFY FAIL: project_tasks not at the B23+B24+B25 "
                 "COMPLETED state")
    fp = read_csv(f"{ROOT}/{FP}")
    assert_cols(fp, 15, "function_progress(verify)")
    n06 = sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED")
    if n06 != FP_R06_NEW:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != {FP_R06_NEW}")
    _fd = {x[0]: x for x in fp[1:]}
    _d20 = _fd.get("FUNC-0xd17720")
    if _d20 is None or "P07-B22-R4" not in _d20[14] \
            or _d20[2] != "R06_IMPLEMENTED":
        sys.exit("VERIFY FAIL: the d17720 FP row erratum/state drifted")
    fp_row = byid.get(FP_ROW_ART)
    if fp_row is None or fp_row[10] != FP_VER_NEW \
            or fp_row[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or fp_row[9] != sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v{FP_VER_NEW} "
                 "reg==disk pin of function_progress.csv")
    mt = read_csv(f"{ROOT}/{MT}")
    assert_cols(mt, 14, "module_tasks(verify)")
    _mtd = {x[0]: x for x in mt[1:]}
    if _mtd.get("MOD-006", [""] * 14)[6] != "46" \
            or _mtd.get("MOD-008", [""] * 14)[6] != "5":
        sys.exit("VERIFY FAIL: module_tasks MOD-006/008 recon counts drifted")
    # 验证链死规则 v2 + 深度开关（用户裁决 2026-12-03）：shallow（默认）不向下 spawn，
    # 终态由上方 reg==disk SHA256 断言链钉住；full 才复跑前驱列表（R3O+R3N）。
    if not VERIFY_SHALLOW:
        for path, marker in ((R3O_SCRIPT, "R3O VERIFY PASS"),
                             (R3N_SCRIPT, "R3N VERIFY PASS")):
            v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                                "--verify"], capture_output=True, text=True)
            if v.returncode != 0 or marker not in (v.stdout + v.stderr):
                sys.exit(f"VERIFY FAIL: {path} --verify rc={v.returncode}: "
                         f"{(v.stdout + v.stderr)[-800:]}")
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: bare validator rc={g.returncode}: {g.stdout[-300:]}")
    print(f"R3P VERIFY PASS: the B22 batch-1 external-review remediation "
          f"closed — the intid.go RequestIdString comma-ok block -> the "
          f"single-value form (the asm @0xd17778 evidence chain, the review "
          f"item 1); the NEW behavior test {INTID_TEST_GO} (ART-P07-0037, the "
          f"review item 3); MOD-006.json + FP notes errata (the review item 4); "
          f"the same-class screening recorded (the review item 2, no deviation); "
          f"0031/0033 at v5 + 0036 v11/0038 v10 (the R3Z re-pin) reg==disk; the self row ART-P07-0038 (v10, "
          f"reg==disk); registry {FINAL_ROWS} rows tail \"ART-P07-0047\"; 036 "
          f"v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift); checkpoint "
          f"pointer {DIRRECT_R3Z_SESSION} == the session_history tail ({SH_ROWS_FINAL} "
          f"rows) with last_completed_task_id=P07-B25 (the R3X delivery "
          f"flip, kept by the R3Y/R3Z reworks); the B22 re-review PASSED "
          f"(B23 delivered by R3T); R3N and earlier carriers byte-untouched "
          f"(R3M at v6, frozen, audited zero-touch in the R3Y/R3Z reworks); "
          f"log.go/MOD-008.json zero-touch; the depth-switch "
          f"semantics unchanged (shallow: this verify spawns nothing below; "
          f"full: the 2-tuple R3O+R3N); gofmt -l zero output; go build BLOCKED "
          f"(go.sum + DEP-082 — R07/P09, recorded not claimed); bare validator "
          f"0 drift against {ROOT}")


def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R3P records; every
    run leaves all files byte-unchanged."""
    def _snapshot():
        files = [REG, SNAP, VR, SH, CK, MF, BT, PT, FP, MT, INTID_GO,
                 MOD006_JSON] + \
            [R3_SCRIPT, R4_SCRIPT, DIRRECT_SCRIPT, R1REG_SCRIPT, R2REG_SCRIPT,
             R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT, R3H_SCRIPT, R3I_SCRIPT,
             R3J_SCRIPT, R3K_SCRIPT, R3L_SCRIPT, B21_SCRIPT] + B21_DELIVERABLES \
            + B22_DELIVERABLES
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
    _check(pre, "a")
    # (b) a pre-present R3P checkpoint paragraph
    ck = json.load(open(f"{ROOT}/{CK}"))
    ck["notes"] += CK_R3P_NOTE.replace("{T}", T)
    open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
        json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-b FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{CK}", pre[CK])
    _check(pre, "b")
    # (c) a pre-present R3P manifest paragraph
    mf = json.load(open(f"{ROOT}/{MF}"))
    mf["notes"] += MF_R3P_NOTE.replace("{T}", T)
    open(f"{ROOT}/{MF}", "w", encoding="utf-8").write(
        json.dumps(mf, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-c FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{MF}", pre[MF])
    _check(pre, "c")
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R3P "
          "checkpoint paragraph / pre-present R3P manifest paragraph -> "
          "ONE-SHOT GUARD refusals; every drill left the plane "
          "byte-unchanged")


def run_self_test():
    global B21, B21_DELIVERABLES
    B21 = _load_carrier(f"{ROOT}/{B21_SCRIPT}")
    B21_DELIVERABLES = B21.DELIVERABLES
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
    for rel, builder, _aid in BUILDERS:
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
        if rel.endswith(".py"):  # Go/JSON deliverables are not Python-parseable
            ast_undefined_names(once, f"self-test:{rel}")
    # the AST name checker itself
    try:
        ast_undefined_names("def f():\n    return UNDEFINED_NAME_XYZ\n",
                            "selftest-negative-undefined")
        sys.exit("SELF-TEST FAIL: the AST name checker accepted an undefined name")
    except SystemExit as e:
        if "AST NAME CHECK FAIL" not in str(e):
            raise
    ast_undefined_names("UNDEFINED_OK = 1\n\ndef f(v):\n    return v + UNDEFINED_OK\n",
                        "selftest-positive-names")
    # ck/mf byte-round-trip format guards
    for p in (MF, CK):
        b = open(f"{ROOT}/{p}", "rb").read()
        obj = json.loads(b.decode("utf-8"))
        rt = json.dumps(obj, ensure_ascii=False, indent=2).encode() + b"\n"
        assert rt == b, f"SELF-TEST FAIL: {p} does not byte-round-trip"
    # the MOD-006.json round-trip guard (the patcher's serializer must be exact)
    m6b = open(f"{ROOT}/{MOD006_JSON}", "rb").read()
    m6rt = json.dumps(json.loads(m6b.decode("utf-8")),
                      ensure_ascii=False, indent=2).encode() + b"\n"
    assert m6rt == m6b, "SELF-TEST FAIL: MOD-006.json does not byte-round-trip"
    # builders on synthetic rows
    _t = "2026-12-01T00:00:00Z"
    _vr = [["h"] * 16, [VAL002] + ["x"] * 13 +
           [R3O_ANCHOR, "tail" + R3O_VAL002_FOLLOW]]
    _vr2 = build_vr(_vr, _t)
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(R3P_VAL002_FOLLOW)
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: duplicate VR marker accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _sh2 = build_sh([["h"] * 14,
                     [R3O_SESSION] + ["y"] * 13], _t)
    assert len(_sh2) == 3 and len(_sh2[2]) == 14 \
        and _sh2[2][0] == SESSION and _sh2[2][4] == BATCH \
        and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, _t)
        sys.exit("SELF-TEST FAIL: duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _ck = {"notes": "前文", "last_session_id": R3O_SESSION,
           "last_completed_task_id": BATCH, "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": BATCH,
           "current_module_id": "MOD-006;MOD-008",
           "last_checkpoint_time": R3O_ANCHOR,
           "next_session_plan": R3O_CK_NEXT_PLAN}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), _t, R3O_CK_NEXT_PLAN)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["last_completed_task_id"] == BATCH
    assert _ck2["next_session_plan"] == R3P_CK_NEXT_PLAN
    assert _ck2["notes"].startswith("前文") and CK_R3P_PREFIX in _ck2["notes"]
    _bad = json.loads(json.dumps(_ck))
    _bad["last_session_id"] = R3N_SESSION
    try:
        build_ck(_bad, _t, R3O_CK_NEXT_PLAN)
        sys.exit("SELF-TEST FAIL: spent ck base accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e) \
                and "PRECONDITION REFUSAL" not in str(e):
            raise
    _mf = {"status": MF_STATUS_OK, "notes": "lead text", "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), _t)
    assert _mf2["status"] == MF_STATUS_OK and _mf2["binary_id"] == BINARY_ID
    assert _mf2["notes"].endswith(MF_R3P_NOTE.replace("{T}", _t))
    try:
        build_mf(_mf2, _t)
        sys.exit("SELF-TEST FAIL: duplicate R3P paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the intid.go patcher on synthetic old/new shapes
    _synth = "package x\nfunc f() {\n\tif v, exist := g(); exist && v != nil {\n" \
        + INTID_OLD + "\t}\n}\n"
    _synth2 = build_intid_v2(_synth)
    assert "s, _ := v.(string)" not in _synth2 and INTID_NEW in _synth2
    try:
        build_intid_v2(_synth2)
        sys.exit("SELF-TEST FAIL: the spent intid shape accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    # the mod006 patcher on a synthetic mapping (append + spent refusal)
    _m6 = {"module_id": "MOD-006", "summary": {"total": 88, "implemented": 3,
                                               "placeholder": 0},
           "mappings": [{"function_id": "FUNC-0xd17720", "notes": "orig"},
                        {"function_id": "FUNC-0xd1afa0", "notes": ""},
                        {"function_id": "FUNC-0xd1b120", "notes": ""}]}
    _m6s = build_mod006_v2(json.dumps(_m6, ensure_ascii=False, indent=2) + "\n")
    _m6j = json.loads(_m6s)
    assert MOD006_ERRATUM in _m6j["mappings"][0]["notes"]
    assert _m6j["mappings"][1]["notes"] == ""
    try:
        build_mod006_v2(_m6s)
        sys.exit("SELF-TEST FAIL: the spent mod006 accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert CRED_RE.search("Bearer " + _synth_cred)
    assert cred_shape_hits("digest " + "a1" * 32) == []
    assert cred_shape_hits("lowercaseconcatenatedruntimeidentifier") == []
    print("SELF-TEST PASS: assert_cols negative+positive; the "
          "patchers are deterministic transforms refusing their spent outputs "
          "with PATCHER REFUSAL and passing the AST undefined-name check; the "
          "AST name checker itself flags an undefined name and passes a sound "
          "snippet; CK/MF/MOD-006 byte-round-trip; the VR/SH/CK/MF builders "
          "append their markers/rows and refuse duplicates/spent states; the "
          "intid/mod006 patchers on synthetic shapes; §12 boundary "
          "positives/negatives")
    return


# ----------------------------------- main ------------------------------------

def main():
    global ROOT, B21, B21_DELIVERABLES
    args = sys.argv[1:]
    if "--self-test" in args:
        run_self_test()
        return
    if "--root" in args:
        ROOT = args[args.index("--root") + 1]
        args = [a for a in args if a != "--root"]
    B21 = _load_carrier(f"{ROOT}/{B21_SCRIPT}")
    B21_DELIVERABLES = B21.DELIVERABLES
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
