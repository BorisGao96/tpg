#!/usr/bin/env python3
"""P07-B22-R3 勘误轮 (the R3N verify-assertion erratum round, ART-P07-0036).

Single-defect erratum: R3N's run_verify pinned the S-024 session row's col4
expectation to TASK ("P07-B22-R2") where the SH row carries BATCH ("P07-B22")
— a one-line typo that makes the post-closure `--verify` re-run exit 1. The
production envelope was NOT affected (its gate spawns the R3M+R3L verifies
and the fourteen self-tests, all PASS at closure).

Fix: build_r3n_v2 rewrites the R3N source (s24 col4 TASK -> BATCH) and
re-pins the live terminal pins to the P07-B22-R3 state (036 v81, FINAL_ROWS
3932, the S-20261201-025 session tail, SH_ROWS_FINAL 106, VAL-P06-002
follows v81). Registered this round: the bumped R3N row (ART-P07-0035
v1 -> v2, the R3N_V2_SUFFIX appended) + this script's self row ART-P07-0036
— no deliverables, zero function touch. R3M/R3L/R3K/R3J and earlier
carriers are byte-untouched this round (no recipe touches them; their
registry rows stay at the R3N-era versions).

Depth-switch semantics unchanged: TPG_VERIFY_DEPTH=shallow (default) keeps
the --verify / production gate from spawning predecessor verifies; =full
spawns the 2-tuple (R3N, R3M). AGENTS sec.12.1 rule 6 stays the freeze
decree.

Usage: p07_dirrect_r3o_register.py <ANCHOR_ISO8601Z> [--root DIR]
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
TASK = "P07-B22-R3"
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
R3L_SCRIPT = "automation/scripts/p07_dirrect_r3l_register.py"
R3L_SELF_ART = "ART-P07-0029"
R3M_SCRIPT = "automation/scripts/p07_dirrect_r3m_register.py"
R3M_SELF_ART = "ART-P07-0034"
R3N_SELF_ART = "ART-P07-0035"
R3N_SCRIPT = "automation/scripts/p07_dirrect_r3n_register.py"
SELF_ART = "ART-P07-0036"
SCRIPT_REL = "automation/scripts/p07_dirrect_r3o_register.py"

SESSION = "S-20261201-025"          # this R3O round's session row id (the tail)
R3K_SESSION = "S-20261201-021"
R3L_SESSION = "S-20261201-022"
R3M_SESSION = "S-20261201-023"
R3N_SESSION = "S-20261201-024"
DIRRECT_R3N_SESSION = R3N_SESSION   # the R3N-era needles name it this way
DIRRECT_R3L_SESSION = R3L_SESSION   # the carriers name it this way
DIRRECT_R3M_SESSION = R3M_SESSION   # the carriers name it this way
R3M_ANCHOR = "2026-12-03T02:57:21Z"  # the R3M production anchor (036 v79)
R3N_ANCHOR = "2026-12-03T07:08:46Z"  # the R3N production anchor (036 v80)
SNAP_ROW = "ART-P06-036"
VAL002 = "VAL-P06-002"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

SNAP_VER_PREV = "80"
SNAP_VER_NEW = "91"
FINAL_ROWS = 3943      # 3942 + 1 (the R3Z self row; the r3y-v2/0046 row and carrier rows re-pinned in place)
SH_ROWS_FINAL = 116    # 115 + this round's session row
REG_ROWS_PRE = 3931
REG_TAIL_PREV = R3N_SELF_ART
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
SH_ROWS_PRE = 106
IT_ROWS = 104
FP_R06_PRE = 44
FP_R06_NEW = 87        # the B25 delivery: 78 + the 9 R06 rows
FP_ROW_ART = "ART-P02-002"
FP_VER_PREV = "26"
FP_VER_NEW = "27"
LOG_GO = "reconstruction/app/internal/pkg/log/log.go"
INTID_GO = "reconstruction/app/internal/pkg/intid/intid.go"
MOD008_JSON = "analysis/reconstruction/source_mapping/MOD-008.json"
MOD006_JSON = "analysis/reconstruction/source_mapping/MOD-006.json"
B22_DELIVERABLES = [LOG_GO, INTID_GO, MOD008_JSON, MOD006_JSON]
DELIVERABLES = B22_DELIVERABLES  # alias used by scan_new_files / findings (the 4 new files)
B21_DELIVERABLES = None  # bound from the B21 module at runtime (13 files)
ART_IDS = [SELF_ART]
R3M_VAL002_FOLLOW = '；executed_at 跟随 v79 快照（P07-B22 首批重建登记）'
R3N_VAL002_FOLLOW = '；executed_at 跟随 v80 快照（P07-B22-R2 验证链死规则 v2 收敛）'
R3O_VAL002_FOLLOW = '；executed_at 跟随 v81 快照（P07-B22-R3 勘误轮）'
R3P_VAL002_FOLLOW = '；executed_at 跟随 v82 快照（P07-B22-R4 B22 首批外审整改）'
SNAP82_DESC = 'VAL-P06-002 验证记录（v82：P07-B22-R4 B22 首批外审整改（RequestIdString 单值断言修复+intid_test.go 行为测试）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3P_CK_NEXT_PLAN = 'B22 首批外审整改完成（P07-B22-R4）：RequestIdString 单值断言修复（comma-ok→单值，失配 panic 与原程序一致，asm @0xd17778 JNZ→panicdottypeE 证据链）+intid_test.go 行为测试（ART-P07-0037，错误类型输入必须 panic+string 正常+零值空串）+MOD-006 映射/FP 行勘误段落位+FP 行 ART-P02-002 v28 重钉。下一步：待外审复审 B22 首批；复审通过前不推进 B23（外审明令）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3O_V2_SUFFIX = '；v2（P07-B22-R4/S-20261201-026 B22 首批外审整改轮）：终态钉扎维护至 P07-B22-R4 终态；sha/size 随写入重算'
MF_R3P_PREFIX = ' P07-B22-R4 B22 batch-1 external-review remediation (S-20261201-026'
R3N_V2_SUFFIX = '；v2（P07-B22-R3/S-20261201-025 勘误轮）：run_verify s24 col4 期望 TASK→BATCH（一处笔误，生产门禁不受影响）；终态钉扎维护至 P07-B22-R3 终态；sha/size 随写入重算'

# ---- R3R (the B22 batch-1 re-review remediation) constants, added by the R3R round ----
DIRRECT_R3R_SESSION = "S-20261201-027"
R3R_VAL002_FOLLOW = '；executed_at 跟随 v83 快照（P07-B22-R5 B22 首批复审整改）'
SNAP83_DESC = 'VAL-P06-002 验证记录（v83：P07-B22-R5 B22 首批复审整改（22 份 analysis.md 伪源码断言形态勘误+intid_test.go wantPanic 强化+R3P/R3O 载体重钉）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3R_CK_NEXT_PLAN = 'B22 首批复审整改完成（P07-B22-R5）：①外审第 1 条——FUNC-0xd17720 analysis.md 伪源码断言形态勘误（comma-ok 渲染→单值断言+追加勘误段，历史结论不变）；同类全量排查 22 份修正（intid 家族 string×20/int×1/float64×1，asm 逐份核实 JNZ→panicdottypeE）+5 份复核正确不动（e19080/e19120/e5b740/e5b6a0 真 comma-ok JNZ→直返零值；d2f980 assertI2I2 ok 形态）+1 份简化渲染声明（e646c0 类型分派）；②外审第 2 条——intid_test.go wantPanic 强化（runtime.Error+interface conversion 前缀断言，排除意外 panic 假阳性）；③级联：44 报告行 v2+metadata 22 份随动重钉+0037 v2+0036 v3+0038 v2+R3P/R3O 载体源码例行重钉（R3O shallow verify 4 处 stale pin 由 R3P 轮遗留，本轮如实修复）+036 v83（3935 行 0 drift）+VAL-P06-002 跟随 v83。下一步：待外审复审 B22 首批（R4+R5 整改面）；复审通过后解锁 B23（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3R_V2_SUFFIX = '；v3（P07-B22-R5/S-20261201-027 B22 首批复审整改轮）：终态钉扎维护至 P07-B22-R5 终态（含 R3P 轮遗留的 shallow verify stale pin 修复）；sha/size 随写入重算'
MF_R3R_PREFIX = ' P07-B22-R5 B22 batch-1 re-review remediation (S-20261201-027'

# ---- R3S (the B22 re-review PASS closure + the B23 opening) constants, added by the R3S round ----
DIRRECT_R3S_SESSION = "S-20261201-028"
R3S_VAL002_FOLLOW = '；executed_at 跟随 v84 快照（P07-B22-R6 复审通过收口+B23 开批）'
SNAP84_DESC = 'VAL-P06-002 验证记录（v84：P07-B22-R6 复审通过收口+B23 开批（BT/PT 开批行+R3R/R3P/R3O 三载体例行重钉）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3S_CK_NEXT_PLAN = 'B22 首批外审复审通过（P07-B22-R6 收口，GitHub 静态复审 @HEAD 5e9c23d：6 项确认——AGENTS §12.1 TPG_VERIFY_DEPTH 文档与实现一致/d17720 单值断言伪源码+勘误段/22 份同类排查/wantPanic runtime.Error+interface conversion 断言/R3P·R3O stale pin 修复与登记同步/登记面 3935 行 0 drift 指针一致；3 项保留如实入档——shallow 为默认、full 模式仍下探冻结陈旧 R3N 验证链不得描述为当前全链 PASS、go build BLOCK go.sum+DEP-082 留 P09），B23 阻塞解除并开批（9 函数：d1ab20 ApiKeyString/d17960 RequestModelString/d1abe0 AisgApiKeyString/d1ad60 ApiKeyShortString/d17ec0 ResponseDatasetsInfoString/d17de0 ParamMessageOuterString/d1a220 IsFlagInnerBool 谓词闭包/d17a20 AppString/d17c60 LocationString，基础层高入度优先）。下一步：B23 首批实施（intid.go 同文件续建 6×48 同构+ApiKeyShortString 53 指令 min(len,16) 截断+ParamMessageOuterString 60 指令双键路由 IsFlagInnerBool→CMOVNZ+IsFlagInnerBool 47 指令谓词，产出源码+映射+FP 行，沿 B22 产出规范；intid 剩余 85→76 如实调和，实施收口轮落表）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3O_V4_SUFFIX = '；v4（P07-B22-R6/S-20261201-028 复审通过收口+B23 开批轮）：终态钉扎维护至 P07-B22-R6 终态；sha/size 随写入重算'
MF_R3S_PREFIX = ' P07-B22-R6 B22 re-review PASS closure + B23 opening (S-20261201-028'

# ---- R3T (the B23 batch-1 delivery) constants, added by the R3T round ----
DIRRECT_R3T_SESSION = "S-20261201-029"
R3T_VAL002_FOLLOW = '；executed_at 跟随 v85 快照（P07-B23 首批交付登记）'
SNAP85_DESC = 'VAL-P06-002 验证记录（v85：P07-B23 首批交付登记（9 函数 R01→R06+MOD-006 映射 12/88+R3S/R3R/R3P/R3O/R3M 五载体例行重钉（R3M 系跨载体 self-test 状态耦合随动，已披露）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3T_CK_NEXT_PLAN = 'B23 首批交付完成（P07-B23，S-20261201-029）：9 函数 R01→R06_IMPLEMENTED（ApiKeyString/RequestModelString/AisgApiKeyString/ApiKeyShortString min(len,16) 截断/ResponseDatasetsInfoString/ParamMessageOuterString 双键路由/IsFlagInnerBool Bool 谓词缺省 false/AppString/LocationString），intid 12/88 部分交付三方如实调和（mapping summary implemented=12==module_tasks rec 12==源码函数数 12）；独立对抗 review 无 blocker（27+45 坐标抽查/零 comma-ok/gofmt 零输出）；同族模板放量先例——AGENTS §8 放宽口径（87630ce）下后续批可放大。下一步：待外审复审 B23 首批；复审通过前不推进 B24（沿 B22 约束先例）；后续批次规划（intid 剩余 76：string 族余量可放量单批+int64 族 28+int 族 13+bool 族余 8+float64/time.Time 各 1，按 §8 模板成熟度自适应，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3O_V5_SUFFIX = '；v5（P07-B23/S-20261201-029 B23 首批交付轮）：终态钉扎维护至 P07-B23 终态；sha/size 随写入重算'
MF_R3T_PREFIX = ' P07-B23 B23 batch-1 delivery (S-20261201-029'

# ---- R3V (the P07-B24 delivery) constants, added by the R3V round ----
DIRRECT_R3V_SESSION = "S-20261201-031"
R3V_VAL002_FOLLOW = '；executed_at 跟随 v87 快照（P07-B24 交付登记）'
SNAP87_DESC = 'VAL-P06-002 验证记录（v87：P07-B24 交付登记（string 描述符族 25 函数 R01→R06+MOD-006 映射 37/88+B24 开批收口同轮+七载体重钉 0042 v2/0041 v3/0040 v4/0039 v5/0038 v6/0036 v7/0034 v5（0034 系跨载体 self-test 状态耦合随动，已披露）+0043 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3V_CK_NEXT_PLAN = 'B24 同族放量批交付完成（P07-B24，S-20261201-031）：string 描述符族 36=11+25 全量收尾（24×48 指令同构+PotVarString 60 指令键拼接分化 runtime.concatstring2），intid 37/88 三方如实调和（mapping summary implemented=37==module_tasks rec 37==源码函数数 37）；独立对抗 review PASS 零 P1（25/25 坐标与冻结 DB 相符/DWARF 源位 25/25/族完整性 36=11+25/PotVarString 拼接序 ABI 实证）。下一步：待外审复审 B24；复审通过前不推进 B25（沿 B22/B23 约束先例）；后续批次规划（intid 剩余 51 机械推导=function_master 88−已实现 37：int 族 41+bool 族 8+float64 1+time.Time 1，按函数名后缀机械分族，int/int64 细分以 DWARF 签名恢复为准，按 §8 模板成熟度自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
MF_R3V_PREFIX = " P07-B24 B24 delivery (S-20261201-031"
R3O_V7_SUFFIX = '；v7（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'

# ---- R3W (the B24 re-review closure + the B25 opening) constants, added by the R3W round ----
DIRRECT_R3W_SESSION = "S-20261201-032"
R3W_VAL002_FOLLOW = '；executed_at 跟随 v88 快照（P07-B24 复审通过收口+B25 开批）'
SNAP88_DESC = 'VAL-P06-002 验证记录（v88：P07-B24 复审通过收口+B25 开批（BT/PT B25 开批行+R3V/R3U/R3T/R3S/R3R/R3P/R3O 七活载体重钉（0034 审计零触碰）+0044 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3W_CK_NEXT_PLAN = 'B24 外审复审通过（P07-B24 R3W 收口，GitHub 静态复审 @HEAD 25bd36e：B24 通过，25 函数交付零新 P1；3 项保留如实入档——go.sum/DEP-082 编译阻塞 R07/P09 测试设计通过≠测试运行通过、R3M/R3N 历史冻结验证状态未解决 full 模式不得宣称全链 PASS、本轮未本地复跑 R3V 自测/七载体验证/ELF 独立复核依据提交内独立审查记录），B25 阻塞解除并开批（9 函数：d1a520 PromptTokensInt/d1a5e0 PromptCacheHitTokensInt/d1a8e0 CompletionTokensInt/d1aa60 AdmQidInt/d187e0 CreatedInt/d18660 DemoteLevelInt/d1a820 PromptOrgTokensInt/d1aee0 RealOrgIdInt/d1a760 HttpCodeInt 45i 分化双路零值返 200，int 断言模板首例批高入度降序）。下一步：B25 首批实施（intid.go 同文件续建 8×int 断言同构+HttpCodeInt 45 指令分化，产出源码+映射+FP 行，沿 B23/B24 产出规范；intid 剩余 51→42 如实调和，实施收口轮落表；DWARF 细分=int 断言 13（0xf3a640）+int64 断言 28（0xf3a700 断言后同宽转 int）+bool 8（0xf3a500）+float64 1+time.Time 1 已由 P06-B15 报告恢复，无需新分析；int64/bool/float/time 模板批次随后续轮次按 §8 自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
MF_R3W_PREFIX = " P07-B24 R3W B24 re-review PASS closure + B25 opening (S-20261201-032"
R3O_V8_SUFFIX = '；v8（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'

# ---- R3X (the P07-B25 delivery) constants, added by the R3X round ----
DIRRECT_R3X_SESSION = "S-20261201-033"
R3X_ANCHOR = "2026-12-04T00:00:00Z"  # the R3X production anchor (pre-committed)
R3X_VAL002_FOLLOW = '；executed_at 跟随 v89 快照（P07-B25 交付登记）'
SNAP89_DESC = 'VAL-P06-002 验证记录（v89：P07-B25 交付登记（int 断言族首例批 9 函数 R01→R06+MOD-006 映射 46/88+B25 收口（BT/PT B25 行就地 COMPLETED，沿 B23 区间先例 session=S-032/033）+R3W/R3V/R3U/R3T/R3S/R3R/R3P/R3O 八活载体重钉（0034 系跨载体 self-test 状态耦合随动，已披露）+0045 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3X_CK_NEXT_PLAN = 'B25 首批交付完成（P07-B25，S-20261201-033）：int 断言族首例批 9 函数 R01→R06（8 同构+HttpCodeInt 45 指令分化双路零值返 200 MOV EAX,0xc8 @0xd1a7c3/@0xd1a7ce；real_org 键名独立取证非 real_org_id），intid 46/88 三方如实调和（mapping summary implemented=46==module_tasks rec 46==源码函数数 46）；独立对抗 review PASS 零 P1/P2（键常量 9/9 ELF dd 直读三方一致、asm 全量直读 ≥6 坐标/函数、HttpCodeInt 双 200 分化保真）。审查 NOTE 随附（如实）：P06-B15 冻结面 FUNC-0xd1a760 analysis.md 第二条 JZ 误标 @0xd1a7a7（asm 实测 @0xd1a7ac，语义零影响），属冻结面 erratum 范畴待后续轮，不混入本批。下一步：待外审复审 B25（复审通过前不推进 B26——沿 B22/B23/B24 约束先例）；B26 规划：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
MF_R3X_PREFIX = " P07-B25 B25 delivery (S-20261201-033"
R3O_V9_SUFFIX = '；v9（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'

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
R3O_V10_SUFFIX = '；v10（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'

# ---- R3U (the P07-B23 erratum round) constants, added by the R3U round ----
DIRRECT_R3U_SESSION = "S-20261201-030"
R3U_VAL002_FOLLOW = '；executed_at 跟随 v86 快照（P07-B23/S-20261201-030 R3U 勘误轮）'
SNAP86_DESC = 'VAL-P06-002 验证记录（v86：P07-B23 R3U 勘误轮（BT/PT P07-B23 验收表述勘误+r3m/r3o/r3p FATAL 消息字面量与期望值 12 对齐+登记行级联重钉 0034 v4/0036 v6/0038 v5/0039 v4/0040 v3/0041 v2+0042 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3U_CK_NEXT_PLAN = 'R3U 勘误轮完成（P07-B23，S-20261201-030）：外审（GitHub 静态审核 HEAD ecfc012）两项勘误已实施——①BT/PT P07-B23 验收表述勘误（IsFlagInnerBool 缺省 false 非「缺省 true」例外族，依据 XOR EAX,EAX @0xd1a283/@0xd1a28b 冻结 DB 31c0；源码/MOD-006.json/报告语义面零改动）；②r3m/r3o/r3p FATAL 消息字面量与期望值 12 对齐（期望值逻辑零改动；r3n 3/3 自洽冻结面零触碰）+级联重钉（0034 v4/0036 v6/0038 v5+0039 v4/0040 v3/0041 v2+0042 自注册+036 v86）。下一步：待外审复审 R3U 勘误轮；复审通过前不推进 B24（沿 B22/B23 约束先例）；后续批次规划（intid 剩余 76：string 族余量可放量单批+int64 族 28+int 族 13+bool 族余 8+float64/time.Time 各 1，按 §8 模板成熟度自适应，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3O_R3U_SUFFIX = '；v6（P07-B23/S-20261201-030 R3U 勘误轮）：FATAL 消息字面量对齐+verify 级联重钉维护至 R3U 终态；sha/size 随写入重算'
SNAP79_DESC = ('VAL-P06-002 验证记录（v79：P07-B22 首批重建登记（log 包全量 5+intid 首批 3）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）')
SNAP80_DESC = ('VAL-P06-002 验证记录（v80：P07-B22-R2 验证链死规则 v2（2 元组）收敛（R3M/R3L/R3K/R3J 四载体 spawn 列表修剪为 2 元组；历史载体冻结令——R3I 及更早宽度不再追溯修剪）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）')
SNAP81_DESC = 'VAL-P06-002 验证记录（v81：P07-B22-R3 勘误轮（R3N verify s24 col4 期望 TASK→BATCH 一处笔误修复）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3M_CK_NEXT_PLAN = ('P07-B22 首批重建登记完成（log 包全量 5+intid 首批 3，MOD-006 部分交付 3/88 首例如实调和；ISSUE-P06-059 按用户裁决同步语义处置——log.New 读侧加锁+三处引用落位）。下一步：外部复审 B22 首批；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）')
R3N_CK_NEXT_PLAN = ('验证链死规则 v2（2 元组）收敛完成（P07-B22-R2）：R3M/R3L/R3K/R3J 四载体 spawn 列表（run_verify+生产包络双处）修剪为 2 元组；历史载体冻结令落地——R3I 及更早宽度不再追溯修剪，仅例行级联重钉；AGENTS §12.1 规则 6 改写为冻结条款。下一步：外部复审 B22 首批（含 R3N 收敛轮）；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）')

R3O_CK_NEXT_PLAN = 'R3N 轮 verify s24 col4 期望笔误勘误完成（P07-B22-R3，R3N v2）：外部复审 B22 首批（含 R3N 收敛轮+R3O 勘误轮）仍为下一步；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'

CK_R3O_PREFIX = " P07-B22-R3 勘误轮（" + SESSION
MF_R3N_PREFIX = " P07-B22-R2 verify-chain v2 convergence (" + SESSION
MF_R3O_PREFIX = " P07-B22-R3 erratum round (" + SESSION

ERRATUM_SENTENCE = ('0028 v2 desc 的 r3k Y/Z 分账（已保护 6/不可达 16）与读级实测'
                    '（已守卫 13/裸 9）存在记账偏差，方向保守（无未保护读被声称'
                    '已保护），以本轮 AST 复核为准')

CK_R3N_NOTE = (" P07-B22-R2 验证链 v2 收敛（" + SESSION + "，锚点 {T}）：验证链死规则由"
 "「≤3 跳」（R3M 轮）收紧为恒 2 元组（用户裁决 2026-12-03 收口）——run_verify 与生产包络"
 "最终门禁 --verify 复跑恰为（紧邻前驱+前前驱）两个载体；本轮修剪四载体双处：R3M 1→2 元组"
 "（R3L,R3K）、R3L 3→2 元组（R3K,R3J）、R3K 3→2 元组（R3J,R3I）、R3J 3→2 元组（R3I,R3H）。"
 "历史载体冻结令（同日裁决）：R3I 及更早载体的 8/7/6…元组旧列表宽度与措辞永久保留，"
 "仅做例行级联重钉（checkpoint 指针/FINAL_ROWS/SH_ROWS_FINAL/036 版本/跨载体行版本断言 +1）"
 "——重钉是验证链能通过的机制，不属于修改历史 verify。AGENTS §12.1 规则 6 由「下轮触碰强制"
 "修剪」改写为冻结条款（本轮事务内完成）。登记面：ART-P07-0035 自注册=1 行（3930→3931，"
 "零交付零函数触碰）；0017..0029+0034 十四载体 +1 终态级联重钉（活验证引脚随 036 v80/3931 行/"
 "S-024 会话尾/FP R06 44（不变）/B22 COMPLETED（不变）升位，沿 R3M 级联模式）；036 快照 "
 "v79→v80（3931 行 0 drift）；VAL-P06-002 跟随 v80。闭包成本如实：冻结旧宽度使 2 verify 门禁"
 "闭包仍 ≈2.2k 子进程（≈20-25 分钟）且随轮数按黄金比增长，用户知情接受此代价换历史面稳定。"
 "核验面：裸验证器全表 0 drift+四载体新 spawn 列表 AST 复核 2 元组+§12 扫描零命中；"
 "go build BLOCK（go.sum 未生成+DEP-082 内网模块——R07 编译验证属 P09 既有事项，如实记录）。"
 "本 checkpoint last_session_id=" + SESSION + "（恒等会话尾行）+last_completed_task_id=P07-B22"
 "（保持）+next_session_plan 更新+notes 追加本段（历史段落零改写）；manifest status 不动，"
 "notes 追加英文段；S-20261201-024 会话行。零触碰：B22 四交付物/十三份 B21 交付物/"
 "evidence_registry（788 行）/issue_tracker（103 行，061 OPEN created==updated）/go.mod/"
 "冻结面 0014-0016/历史载体 spawn 列表与措辞/p03+p05 验证器/census。")

MF_R3N_NOTE = (" P07-B22-R2 verify-chain v2 convergence (" + SESSION + ", anchor {T}): "
 "the dead rule tightens from <=3 hops (R3M) to EXACTLY 2 — the --verify re-run and "
 "the production envelope final gate spawn exactly (predecessor, predecessor's "
 "predecessor). Trimmed this round, both places, exactly 4 carriers: R3M 1->2 "
 "(R3L,R3K), R3L 3->2 (R3K,R3J), R3K 3->2 (R3J,R3I), R3J 3->2 (R3I,R3H). The "
 "historical-carrier freeze decree (same-day ruling): R3I and earlier keep their "
 "legacy 8/7/6...-wide spawn lists verbatim — only the routine cascade re-pin touches "
 "them (checkpoint pointer / FINAL_ROWS / SH_ROWS_FINAL / 036 version / cross-carrier "
 "row version assertions +1); the re-pin is the mechanism that keeps the chain "
 "verifiable, NOT a modify-historical-verify. AGENTS sec.12.1 rule 6 rewritten from "
 "the mandatory-next-touch-prune clause to the freeze decree (inside this round's "
 "transaction). Registered: ART-P07-0035 self row only (3930 -> 3931; zero "
 "deliverables, zero function touch); the 14 carriers 0017..0029 + 0034 each +1 "
 "version (their live verify terminal pins move to the P07-B22-R2 state: 036 v80 / "
 "3931 rows / the S-024 session tail / FP R06 44 unchanged / B22 COMPLETED unchanged); "
 "036 v79 -> v80 (3931 rows PASS 0 drift); VAL-P06-002 follows v80. Closure cost, "
 "recorded as-is: the frozen legacy widths keep the 2-verify gate closure at ~2.2k "
 "sub-processes (~20-25 min) growing by the golden ratio as rounds accrue — the user "
 "accepted this cost for the stability of the historical face. Verification: the bare "
 "validator full-table 0 drift + the four trimmed lists AST-checked 2-tuple + the "
 "sec.12 scan zero hits; go build BLOCKED (go.sum not yet generated + the DEP-082 "
 "internal module — R07 belongs to P09, recorded as-is, no compile claim). This "
 "checkpoint's last_session_id = " + SESSION + " (== the session_history tail), "
 "last_completed_task_id = P07-B22 (kept), next_session_plan updated, notes gained "
 "this appended paragraph (history zero-rewritten); the manifest status field NOT "
 "touched; the S-20261201-024 session row appended. Zero-touch: the 4 B22 deliverables "
 "/ the 13 earlier B21 deliverables / evidence_registry (788 rows) / issue_tracker "
 "(103 rows, 061 OPEN created==updated) / go.mod / the FROZEN face 0014-0016 / the "
 "legacy carriers' spawn lists and wording / the p03+p05 validators / any census. "
 "Registration erratum folded per the GitHub external review (2026-12-03, R3L "
 "conditional pass): ART-P07-0028's R3L-era segment cited the R3K tail-read "
 "classification as 6/6/16 — a mis-scoped count; the corrected figure is 13 "
 "guarded-protected / 9 bare, appended on this round's v4 segment (history "
 "zero-rewritten, no new unprotected path implied).")

SH_ROW_GOAL = ("验证链死规则 v2（2 元组）收敛（P07-B22-R2）：R3M/R3L/R3K/R3J 四载体 spawn 列表"
               "（run_verify+生产包络双处）修剪为 2 元组+历史载体冻结令（R3I 及更早宽度不再追溯"
               "修剪）+AGENTS §12.1 规则 6 改写为冻结条款+0017..0029/0034 十四载体例行级联重钉+036 v80")
SH_ROW_FIDS = ("")
SH_ROW_WORK = ("p07_dirrect_r3n_register.py 生产（ART-P07-0035 自注册，快照 v80@3931 行 0 drift，"
               "锚点 {T}）；验证链死规则 v2（用户裁决 2026-12-03 收口）：--verify 复跑与生产包络"
               "门禁恒 2 元组（前驱+前前驱）——本轮修剪 R3M 1→2 元组（R3L,R3K）、R3L 3→2 元组"
               "（R3K,R3J）、R3K 3→2 元组（R3J,R3I）、R3J 3→2 元组（R3I,R3H）双处同改；历史载体"
               "冻结令：R3I 及更早 8/7/6…元组列表永久保留，仅例行重钉；闭包成本如实：2 verify 门禁"
               "闭包 ≈2.2k 子进程（≈20-25 分钟）且随轮数按黄金比增长；全表一致性由裸验证器+"
               "reg==disk 哈希链承接；R3M+R3L 双跳 --verify+裸验证器+--test-refusal+十四脚本 "
               "--self-test 复跑 PASS；§12 扫描零命中；go build BLOCK（go.sum 未生成+DEP-082 "
               "内网模块，R07 属 P09——如实记录不虚报）")
SH_ROW_ARTS = ("ART-P07-0035（本脚本 REGISTRATION_SCRIPT，零交付零函数触碰）；ART-P07-0017 v15/"
               "0018 v14/0019 v13/0020 v13/0021 v11/0022 v10/0023 v12/0024 v8/0025 v7/0026 v6/"
               "0027 v5/0028 v4/0029 v3/0034 v2（P07-B22-R2 终态级联重钉）")
SH_ROW_PLAN = ("外部复审 B22 首批（含 R3N 收敛轮）；后续 B23 规划（intid 剩余 85 与 L1 层 "
               "middleware/router，沿基础层→主链推进）；R07 编译验证属 P09（go.sum 留 P09 生成）")
SH_ROW_NOTES = ("零函数触碰（纯验证链收敛+例行级联重钉）；历史载体冻结令落地（R3I 及更早宽度"
                "永久保留）；AGENTS §12.1 规则 6 改写为冻结条款；0028 登记勘误随其 v4 追加段落地"
                "（外审指出 R3L 期 R3K 尾读口径 6/6/16 有误，实际已保护 13/裸读 9，历史不改写）；"
                "闭包成本如实（≈2.2k 子进程/≈20-25 分钟，随轮数按黄金比增长）；锚点 {T}；"
                "issue_tracker 103 行零触碰")

SELF_DESC = ("P07-B22-R2 验证链死规则 v2（2 元组）收敛登记脚本（零交付零函数触碰）："
             "①登记面：ART-P07-0035 自注册=1 行（3930→3931）；②验证链收敛：R3M/R3L/R3K/R3J "
             "四载体 spawn 列表（run_verify+生产包络双处）修剪为 2 元组（R3M 1→2 (R3L,R3K)、"
             "R3L 3→2 (R3K,R3J)、R3K 3→2 (R3J,R3I)、R3J 3→2 (R3I,R3H)）；历史载体冻结令：R3I "
             "及更早宽度永久保留仅例行重钉（用户裁决 2026-12-03）；AGENTS §12.1 规则 6 改写为"
             "冻结条款（事务内）；③级联重钉：0017..0029+0034 十四载体 +1 版本（活验证终态引脚随 "
             "036 v80/3931 行/S-024 会话尾/FP R06 44（不变）/B22 COMPLETED（不变）同步升位，沿 "
             "R3M 级联模式，逐补丁器唯一锚拒绝自身输出）+036 快照 v79→v80（3931 行 0 drift）+"
             "VAL-P06-002 跟随 v80；checkpoint last_session_id=S-20261201-024（恒等会话尾行）+"
             "last_completed_task_id=P07-B22（保持）+next_session_plan 更新+notes 追加 R3N 段；"
             "manifest status 不动+notes 追加英文段；S-20261201-024 会话行。④核验面：裸验证器"
             "全表 0 drift+四载体新列表 AST 复核 2 元组+§12 扫描零命中；go build BLOCK（go.sum "
             "未生成+DEP-082 内网模块，R07 编译验证属 P09——既有事项，不虚报编译过）；闭包成本"
             "如实：2 verify 门禁闭包 ≈2.2k 子进程（≈20-25 分钟）随轮数按黄金比增长。IT 103 行"
             "零触碰。零触碰：B22 四交付物/十三份 B21 交付物/evidence_registry/go.mod/冻结面 "
             "0014-0016/历史载体 spawn 列表与措辞/session_history 已提交行/p03+p05 验证器/"
             "census；事务载体=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言；"
             "自带 --self-test/--verify/--test-refusal")

# per-carrier R3N desc suffixes; the four trimmed carriers carry the trim note
_R3N_BASE = ("；v{V}（P07-B22-R2/" + SESSION + " 验证链死规则 v2 收敛轮）：终态钉扎"
             "维护至 P07-B22-R2 终态；sha/size 随写入重算")
_R3N_TRIM = ("；spawn 列表（run_verify+生产包络双处）修剪为 2 元组 {PAIRS}，"
             "历史载体（R3I 及更早）宽度不再追溯修剪（用户裁决 2026-12-03）")
R3_V15_SUFFIX = _R3N_BASE.format(V=15)
R4_V14_SUFFIX = _R3N_BASE.format(V=14)
DIRRECT_V13_SUFFIX = _R3N_BASE.format(V=13)
R1REG_V13_SUFFIX = _R3N_BASE.format(V=13)
R2REG_V11_SUFFIX = _R3N_BASE.format(V=11)
R3REG_V10_SUFFIX = _R3N_BASE.format(V=10)
R3F_V12_SUFFIX = _R3N_BASE.format(V=12)
R3G_V8_SUFFIX = _R3N_BASE.format(V=8)
R3H_V7_SUFFIX = _R3N_BASE.format(V=7)
R3I_V6_SUFFIX = _R3N_BASE.format(V=6)
R3J_V5_SUFFIX = _R3N_BASE.format(V=5) + _R3N_TRIM.format(PAIRS="(R3I_SCRIPT, R3H_SCRIPT)")
R3K_V4_SUFFIX = (_R3N_BASE.format(V=4) + _R3N_TRIM.format(PAIRS="(R3J_SCRIPT, R3I_SCRIPT)")
                 + "；登记勘误（GitHub 外审 2026-12-03，随本行 v4 追加、不改写历史）：本行 v2 段"
                 "「守卫 6/已保护 6/不可达 16」系 R3K 尾读统计口径有误，实际为已保护 13/裸读 9，"
                 "非新增未保护活动路径")
R3L_V3_SUFFIX = _R3N_BASE.format(V=3) + _R3N_TRIM.format(PAIRS="(R3K_SCRIPT, R3J_SCRIPT)")
R3M_V2_SUFFIX = _R3N_BASE.format(V=2) + _R3N_TRIM.format(PAIRS="(R3L_SCRIPT, R3K_SCRIPT)")

# R3M-era suffix template (needle material only)
_R3M_SUFFIX_TEMPLATE = ("；v{V}（P07-B22 首批/S-20261201-023 B22 首批重建登记）：终态钉扎"
                        "维护至 B22 首批终态；sha/size 随写入重算")
# R3M-era constants kept ONLY as needle material for the builders (the on-disk
# carriers carry them; the R3N builders' old-side needles must reproduce them
# verbatim). Not used by the R3N live code.
R3_V14_SUFFIX = _R3M_SUFFIX_TEMPLATE.format(V=14)
R4_V13_SUFFIX = _R3M_SUFFIX_TEMPLATE.format(V=13)
DIRRECT_V12_SUFFIX = _R3M_SUFFIX_TEMPLATE.format(V=12)
R1REG_V12_SUFFIX = _R3M_SUFFIX_TEMPLATE.format(V=12)
R2REG_V10_SUFFIX = _R3M_SUFFIX_TEMPLATE.format(V=10)
R3REG_V9_SUFFIX = _R3M_SUFFIX_TEMPLATE.format(V=9)
R3F_V11_SUFFIX = _R3M_SUFFIX_TEMPLATE.format(V=11)
R3G_V7_SUFFIX = _R3M_SUFFIX_TEMPLATE.format(V=7)
R3H_V6_SUFFIX = _R3M_SUFFIX_TEMPLATE.format(V=6)
R3I_V5_SUFFIX = _R3M_SUFFIX_TEMPLATE.format(V=5)
R3J_V4_SUFFIX = (_R3M_SUFFIX_TEMPLATE.format(V=4)
                 + "；验证链死规则≤3 跳（用户裁决 2026-12-03）——run_verify 与生产包络最终门禁 10 元组 spawn 列表双处各修剪为当时点最近 3 个 (R3I_SCRIPT, R3H_SCRIPT, R3G_SCRIPT)")
R3K_V3_SUFFIX = (_R3M_SUFFIX_TEMPLATE.format(V=3)
                 + "；验证链死规则≤3 跳（用户裁决 2026-12-03）——run_verify 与生产包络最终门禁 11 元组 spawn 列表双处各修剪为当时点最近 3 个 (R3J_SCRIPT, R3I_SCRIPT, R3H_SCRIPT)")
R3L_V2_SUFFIX = ("；v2（P07-B22 首批/S-20261201-023 B22 首批重建登记）：终态钉扎维护至 B22 首批终态；sha/size 随写入重算；验证链死规则≤3 跳（用户裁决 2026-12-03）——run_verify 与生产包络最终门禁 12 元组 spawn 列表双处各修剪为当时点最近 3 个 (R3K_SCRIPT, R3J_SCRIPT, R3I_SCRIPT)，更早载体终态由 R3I 未修剪旧链+裸验证器+reg==disk 哈希链承接")


R3L_VAL002_FOLLOW = '；executed_at 跟随 v78 快照（P07-B21-DIRRECT-R3L IT 尾读与同类尾读全量守卫化+B22 开批）'
R3L_CK_NEXT_PLAN = ('IT 尾读与同类尾读全量守卫化完成+P07-B22 开批（P07-B21-DIRRECT-R3L）：12 活载体守卫化（AST 审计分类）+B22 首批行落表（MOD-006 intid 3+MOD-008 log 5，依赖闭包完整）。下一步：B22 首批实施（8 函数重建：log 包 5+intid 3，产出 2 源码+2 映射，沿 B21 产出规范；ISSUE-P06-059 按同步语义处置——用户裁决；MOD-006 部分交付 3/88 首例，summary 如实调和）；收口登记后外审。R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）')
R3L_ANCHOR = "2026-12-02T11:39:00Z"


def _r3m_constants(extra=""):
    """The R3M-era injection-block text reproduced for the builders' OLD-side
    needles (must byte-match what the R3M round wrote into each carrier)."""
    return (
        "# ---- R3M (the B22 batch-1 registration) constants, added by the "
        "R3M round ----\n"
        f'DIRRECT_R3M_SESSION = "{R3M_SESSION}"   # the R3M round session id ('
        "the tail)\n"
        f"R3M_VAL002_FOLLOW = {R3M_VAL002_FOLLOW!r}\n"
        f"SNAP79_DESC = {SNAP79_DESC!r}\n"
        f"R3M_CK_NEXT_PLAN = {R3M_CK_NEXT_PLAN!r}\n"
        f"{extra}"
    )


B21 = None
# DELIVERABLES keeps its module-level B22 alias (line ~148); no None rebind here.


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
    """AGENTS sec.12 guard over the 4 new deliverables + this script."""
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


def _r3n_constants(extra=""):
    return (
        "# ---- R3N (the verify-chain v2 convergence) constants, added by "
        "the R3N round ----\n"
        f'DIRRECT_R3N_SESSION = "{SESSION}"   # the R3N round session id ('
        "the tail)\n"
        f"R3N_VAL002_FOLLOW = {R3N_VAL002_FOLLOW!r}\n"
        f"SNAP80_DESC = {SNAP80_DESC!r}\n"
        f"R3N_CK_NEXT_PLAN = {R3N_CK_NEXT_PLAN!r}\n"
        f"{extra}"
    )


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
    for mid, rel, nmap, nrec in (("MOD-008", MOD008_JSON, 5, 5),
                                 ("MOD-006", MOD006_JSON, 46, None)):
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
    the REGISTRY CSV state."""
    out = []
    mods = load_mappings()
    go_texts = {LOG_GO: open(f"{ROOT}/{LOG_GO}", encoding="utf-8").read(),
                INTID_GO: open(f"{ROOT}/{INTID_GO}", encoding="utf-8").read()}
    # gofmt over the whole tree
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/app"],
                       capture_output=True, text=True)
    if r.returncode != 0:
        out.append(f"gofmt failed: {r.stderr[-200:]}")
    elif r.stdout.strip():
        out.append("gofmt -l reports unformatted file(s): " + r.stdout.strip()[:200])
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

def _final_rows_def(src, tag):
    return _sub1(src,
                 'FINAL_ROWS = 3930      # 3929 + the R3M round\'s deliverables+self row (maintained by R3M)',
                 'FINAL_ROWS = 3931      # 3930 + the R3N self row (maintained by R3N)',
                 f"{tag} final rows def")


def _snap_def(src, tag):
    return _sub1(src, '\nSNAP_VER_NEW = "79"\n', '\nSNAP_VER_NEW = "80"\n', f"{tag} snap version def")


def _cksh_pin(src, tag, old_session_expr, indent="    "):
    """Standard ck/sh pointer re-pin: DIRRECT_R3M_SESSION -> DIRRECT_R3N_SESSION."""
    old = (f'if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\\n'
           f'{indent}        or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:')
    new = (f'if ck.get("last_session_id") != DIRRECT_R3N_SESSION \\\n'
           f'{indent}        or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3N_SESSION:')
    return _sub1(src, old, new, f"{tag} ck/sh pin")


def _plan_pin(src, tag, indent="    "):
    old = f'if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:'
    new = f'if ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:'
    return _sub1(src, old, new, f"{tag} ck plan pin")


def _vr_pin(src, tag):
    old = "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):"
    new = "or not _v2[0][15].endswith(R3N_VAL002_FOLLOW):"
    return _sub1(src, old, new, f"{tag} VR tail pin")


def _036_pin(src, tag):
    old = 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:'
    new = 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP80_DESC:'
    return _sub1(src, old, new, f"{tag} 036 desc pin")


def _ar_tail(src, tag, old_tail, new_tail, old_v=None, new_v=None):
    old = (f'if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n'
           f'            or ar[-1][0] != "{old_tail}":')
    new = (f'if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n'
           f'            or ar[-1][0] != "{new_tail}":')
    return _sub1(src, old, new, f"{tag} ar tail")


def _fp36_pin(src, tag):
    # R3N: FP untouched this round — the R3M-era 44 pin stays; this helper
    # now re-asserts the unchanged 44 as a doc-only no-op and is UNUSED.
    raise NotImplementedError("R3N does not bump the FP R06 count")


def _sh_rows_def(src, tag, old_comment, new_comment):
    return _sub1(src,
                 f'SH_ROWS_FINAL = 104    # {old_comment}',
                 f'SH_ROWS_FINAL = 105    # {new_comment}',
                 f"{tag} sh rows def")


def _sh_final_def_plain(src, tag):
    return _sub1(src, '\nSH_ROWS_FINAL = 104\n', '\nSH_ROWS_FINAL = 105\n', f"{tag} sh rows def")



CK_R3O_NOTE = ' P07-B22-R3 勘误轮（S-20261201-025，锚点 {T}）：R3N 轮唯一缺陷勘误——p07_dirrect_r3n_register.py run_verify 的 S-024 会话行 col4 期望被误写为 TASK（"P07-B22-R2"），实际 SH 行 col4=BATCH（"P07-B22"），致收口后 --verify 复跑 rc=1；生产门禁不受影响（门禁只跑 R3M+R3L --verify 与 14 载体 self-test，收口时全 PASS）。本轮 R3N 源码 s24 col4 期望 TASK→BATCH（build_r3n_v2 配方，一处）+0035 行 v1→v2 重钉（R3N_V2_SUFFIX 追加）+本行 ART-P07-0036 自注册=1 行（3931→3932，零交付零函数触碰）+036 快照 v80→v81（3932 行 0 drift）+VAL-P06-002 跟随 v81；R3M/R3L/R3K/R3J 及更早载体本轮零触碰（无配方触及，registry 行保持 R3N 时点版本）；深度开关语义不变（shallow 默认不向下 spawn，full 递归 R3N+R3M）；§12 扫描零命中；go build BLOCK（go.sum 未生成+DEP-082 内网模块——R07 属 P09 既有事项，如实记录）。本 checkpoint last_session_id=S-20261201-025（恒等会话尾行）+last_completed_task_id=P07-B22（保持）+next_session_plan 更新+notes 追加本段（历史段落零改写）；manifest status 不动，notes 追加英文段；S-20261201-025 会话行。零触碰：B22 四交付物/十三份 B21 交付物/R3M/R3L/R3K/R3J 及更早载体源码/evidence_registry（788 行）/issue_tracker（103 行，061 OPEN created==updated）/go.mod/冻结面 0014-0016/AGENTS.md（规则 6 已为冻结条款）/p03+p05 验证器/census。'

MF_R3O_NOTE = ' P07-B22-R3 erratum round (S-20261201-025, anchor {T}): single-defect erratum on the R3N round — R3N\'s run_verify pinned the S-024 session row\'s col4 expectation to TASK ("P07-B22-R2") where the SH row carries BATCH ("P07-B22"); a one-line typo making the post-closure --verify re-run exit 1. The production envelope was NOT affected (its gate spawns the R3M+R3L verifies and the fourteen self-tests, all PASS at closure). This round: the R3N source is rewritten (s24 col4 TASK -> BATCH, one needle, via build_r3n_v2) + the R3N row ART-P07-0035 re-pinned v1 -> v2 (the R3N_V2_SUFFIX appended) + this script\'s self row ART-P07-0036 (registry 3931 -> 3932; zero deliverables, zero function touch) + 036 v80 -> v81 (3932 rows PASS 0 drift) + VAL-P06-002 follows v81. R3M/R3L/R3K/R3J and earlier carriers are byte-untouched this round (no recipe touches them; their registry rows stay at the R3N-era versions). Depth-switch semantics unchanged: TPG_VERIFY_DEPTH=shallow (default) keeps the --verify / gate from spawning predecessor verifies; =full spawns the 2-tuple (R3N, R3M). Verification: the bare validator full-table 0 drift + the sec.12 scan zero hits; go build BLOCKED (go.sum not yet generated + the DEP-082 internal module — R07 belongs to P09, recorded as-is, no compile claim). This checkpoint\'s last_session_id = S-20261201-025 (== the session_history tail), last_completed_task_id = P07-B22 (kept), next_session_plan updated, notes gained this appended paragraph (history zero-rewritten); the manifest status field NOT touched; the S-20261201-025 session row appended. Zero-touch: the 4 B22 deliverables / the 13 earlier B21 deliverables / the R3M/R3L/R3K/R3J and earlier carrier sources / evidence_registry (788 rows) / issue_tracker (103 rows, 061 OPEN created==updated) / go.mod / the FROZEN face 0014-0016 / AGENTS.md (rule 6 stays the freeze decree) / the p03+p05 validators / any census.'

SH_ROW_GOAL = 'R3N verify 勘误（P07-B22-R3）：s24 col4 期望 TASK→BATCH 一处笔误修复+R3N 行 v1→v2 重钉+ART-P07-0036 自注册+036 v81'
SH_ROW_FIDS = ""
SH_ROW_WORK = 'p07_dirrect_r3o_register.py 生产（ART-P07-0036 自注册，快照 v81@3932 行 0 drift，锚点 {T}）；勘误内容：R3N run_verify 的 S-024 会话行 col4 期望误写 TASK，实际 SH 行 col4=BATCH，收口后 --verify 复跑 rc=1；生产门禁不受影响（门禁只跑 R3M+R3L verify 与 14 载体 self-test，收口时全 PASS）；本轮 R3N 源码 s24 TASK→BATCH 一处+0035 行 v2 重钉；R3M/R3L/R3K/R3J 及更早载体零触碰；深度开关语义不变；§12 扫描零命中；go build BLOCK（go.sum 未生成+DEP-082 内网模块，R07 属 P09——如实记录不虚报）'
SH_ROW_ARTS = 'ART-P07-0036（本脚本 REGISTRATION_SCRIPT，零交付零函数触碰）；ART-P07-0035 v2（R3N_V2_SUFFIX 追加重钉）'
SH_ROW_PLAN = '外部复审 B22 首批（含 R3N 收敛轮+R3O 勘误轮）；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进）；R07 编译验证属 P09（go.sum 留 P09 生成）'
SH_ROW_NOTES = '零函数触碰（纯登记面勘误）；R3N s24 col4 笔误 TASK→BATCH（生产门禁不受影响）；R3M/R3L/R3K/R3J 及更早载体零触碰；深度开关语义不变；锚点 {T}；issue_tracker 103 行零触碰'

SELF_DESC = 'P07-B22-R3 勘误登记脚本（零交付零函数触碰）：①登记面：ART-P07-0036 自注册=1 行（3931→3932）+ART-P07-0035 v1→v2 重钉（R3N_V2_SUFFIX 追加）；②勘误：R3N 源码 run_verify s24 col4 期望 TASK→BATCH（一处笔误——SH 行 col4=BATCH，收口后 --verify 复跑 rc=1；生产门禁不受影响，门禁只跑 R3M+R3L verify 与 14 载体 self-test 全 PASS）；③级联重钉：036 快照 v80→v81（3932 行 0 drift）+VAL-P06-002 跟随 v81+checkpoint 指针 S-20261201-025；R3M/R3L/R3K/R3J 及更早载体零触碰（registry 行保持 R3N 时点版本）；深度开关语义不变（shallow 默认不向下 spawn，full 递归 R3N+R3M）；④核验面：裸验证器全表 0 drift+§12 扫描零命中；go build BLOCK（go.sum 未生成+DEP-082 内网模块，R07 编译验证属 P09——既有事项，不虚报编译过）。IT 103 行零触碰。零触碰：B22 四交付物/十三份 B21 交付物/R3M/R3L/R3K/R3J 及更早载体源码/evidence_registry/go.mod/冻结面 0014-0016/AGENTS.md/session_history 已提交行/p03+p05 验证器/census；事务载体=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言；自带 --self-test/--verify/--test-refusal'


# ------------------------------ patch builders ------------------------------

def build_r3n_v2(src):
    """R3N registrar (ART-P07-0035) v1 -> v2: the s24 col4 erratum (TASK ->
    BATCH) + the live terminal pins re-pinned to the R3O state."""
    src = _sub1(src,
        '\nSNAP_VER_NEW = "80"\n',
        '\nSNAP_VER_NEW = "81"\n',
        'r3n snap version def')
    src = _sub1(src,
        "\nFINAL_ROWS = 3931      # 3930 + 1 (this script's self row; zero deliverables)",
        '\nFINAL_ROWS = 3932      # 3931 + the R3O self row (zero deliverables)',
        'r3n final rows def')
    src = _sub1(src,
        "\nSH_ROWS_FINAL = 105    # 104 + this round's session row",
        "\nSH_ROWS_FINAL = 106    # 105 + this round's session row",
        'r3n sh rows def')
    src = _sub1(src,
        '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != SELF_ART:',
        '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0036":',
        'r3n ar tail')
    src = _sub1(src,
        '    if len(s24) != 1 or s24[0][4] != TASK \\',
        '    if len(s24) != 1 or s24[0][4] != BATCH \\',
        'r3n s24 col4 erratum')
    src = _sub1(src,
        '    self_row = byid[SELF_ART]\n    blob = open(os.path.abspath(__file__), "rb").read()\n    if self_row[10] != "1" or self_row[12] != SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} "\n                 "reg==disk state")',
        '    self_row = byid.get(SELF_ART)\n    blob = open(os.path.abspath(__file__), "rb").read()\n    if self_row is None or self_row[10] != "2" or self_row[12] != DIRRECT_R3O_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3N_V2_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3O_SESSION} "\n                 "reg==disk state (the R3O re-pin)")',
        'r3n self pin')
    src = _sub1(src,
        '    if ck.get("last_session_id") != SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != SESSION:',
        '    if ck.get("last_session_id") != DIRRECT_R3O_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3O_SESSION:',
        'r3n ck/sh pin')
    src = _sub1(src,
        'if ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:\n        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")\n    if ck.get("last_completed_task_id") != BATCH:',
        'if ck.get("next_session_plan") != R3O_CK_NEXT_PLAN:\n        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")\n    if ck.get("last_completed_task_id") != BATCH:',
        'r3n ck plan pin')
    src = _sub1(src,
        '    s24 = [x for x in sh[1:] if x and x[0] == SESSION]\n    if len(s24) != 1 or s24[0][4] != BATCH \\\n            or s24[0][3] != "P07" or s24[0][1] != "2026-12-03":\n        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")',
        '    s24 = [x for x in sh[1:] if x and x[0] == SESSION]\n    if len(s24) != 1 or s24[0][4] != BATCH \\\n            or s24[0][3] != "P07" or s24[0][1] != "2026-12-03":\n        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")\n    s25 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3O_SESSION]\n    if len(s25) != 1 or s25[0][4] != BATCH \\\n            or s25[0][3] != "P07" or s25[0][1] != "2026-12-03":\n        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3O_SESSION} session row missing/drifted")',
        'r3n session rows')
    src = _sub1(src,
        '    scan_new_files("VERIFY")\n    r36 = byid.get(SNAP_ROW)\n    snap_path = f"{ROOT}/{SNAP}"\n    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP80_DESC:',
        '    scan_new_files("VERIFY")\n    r36 = byid.get(SNAP_ROW)\n    snap_path = f"{ROOT}/{SNAP}"\n    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP81_DESC:',
        'r3n 036 desc pin')
    src = _sub1(src,
        '    if len(_v2) != 1 or _v2[0][14] != r36[11] \\\n            or not _v2[0][15].endswith(R3N_VAL002_FOLLOW) \\',
        '    if len(_v2) != 1 or _v2[0][14] != r36[11] \\\n            or not _v2[0][15].endswith(R3O_VAL002_FOLLOW) \\',
        'r3n VR tail pin')
    src = _sub1(src,
        '    if mf.get("status") != MF_STATUS_OK \\\n            or MF_R3N_PREFIX not in mf.get("notes", ""):',
        '    if mf.get("status") != MF_STATUS_OK \\\n            or MF_R3O_PREFIX not in mf.get("notes", ""):',
        'r3n mf pin')
    src = _sub1(src,
        "R3N_VAL002_FOLLOW = '；executed_at 跟随 v80 快照（P07-B22-R2 验证链死规则 v2 收敛）'",
        'R3N_VAL002_FOLLOW = \'；executed_at 跟随 v80 快照（P07-B22-R2 验证链死规则 v2 收敛）\'\nR3O_VAL002_FOLLOW = \'；executed_at 跟随 v81 快照（P07-B22-R3 勘误轮）\'\nSNAP81_DESC = \'VAL-P06-002 验证记录（v81：P07-B22-R3 勘误轮（R3N verify s24 col4 期望 TASK→BATCH 一处笔误修复）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）\'\nR3O_CK_NEXT_PLAN = \'R3N 轮 verify s24 col4 期望笔误勘误完成（P07-B22-R3，R3N v2）：外部复审 B22 首批（含 R3N 收敛轮+R3O 勘误轮）仍为下一步；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）\'\nR3N_V2_SUFFIX = \'；v2（P07-B22-R3/S-20261201-025 勘误轮）：run_verify s24 col4 期望 TASK→BATCH（一处笔误，生产门禁不受影响）；终态钉扎维护至 P07-B22-R3 终态；sha/size 随写入重算\'\nDIRRECT_R3O_SESSION = "S-20261201-025"'
        + '\nMF_R3O_PREFIX = \' P07-B22-R3 erratum round (S-20261201-025\''
        + '\nCK_R3O_PREFIX = \' P07-B22-R3 勘误轮（S-20261201-025\'',
        'r3n constants')
    return src
BUILDERS = (
    (R3N_SCRIPT, build_r3n_v2, "0035"),
)

# (aid, path, new suffix, want_pre_v) — the single erratum-target row
CARRIERS = (
    (R3N_SELF_ART, R3N_SCRIPT, R3N_V2_SUFFIX, "1"),
)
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
        sys.exit(f"PRE-WRITE REFUSAL: {aid} already carries the R3O suffix")
    r[8], r[9] = size, sha
    r[10] = str(int(r[10]) + 1)
    r[11] = T
    r[12] = SESSION
    r[13] = r[13] + suffix
    return out


# ------------------------------ tracking builders -----------------------------

def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    v2i = [i for i, r in enumerate(out[1:], 1) if r and r[0] == VAL002]
    if len(v2i) != 1:
        sys.exit(f"FATAL: {VAL002} rows {len(v2i)} != 1")
    r = out[v2i[0]]
    if R3O_VAL002_FOLLOW in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v81 marker already present (target spent)")
    if not r[15].endswith(R3N_VAL002_FOLLOW):
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} not at the R3N tail (drifted)")
    r[14] = T
    r[15] = r[15] + R3O_VAL002_FOLLOW
    return out


def build_ck(c, T, pre_plan):
    if c.get("last_session_id") != R3N_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_session_id "
                 f"{c.get('last_session_id')!r} != {R3N_SESSION!r} (target spent)")
    if c.get("last_completed_task_id") != BATCH \
            or c.get("status") != "P07_IN_PROGRESS" \
            or c.get("current_phase") != "P07_IN_PROGRESS" \
            or c.get("current_batch_id") != BATCH \
            or c.get("current_module_id") != "MOD-006;MOD-008":
        sys.exit("PRECONDITION REFUSAL: checkpoint untouched keys drifted")
    if c.get("last_checkpoint_time") != R3N_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_checkpoint_time "
                 f"{c.get('last_checkpoint_time')!r} != {R3N_ANCHOR!r}")
    if CK_R3O_PREFIX in c.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: checkpoint R3O paragraph already present")
    if c.get("next_session_plan") != pre_plan:
        sys.exit("PRE-WRITE REFUSAL: checkpoint next_session_plan drifted")
    new_c = dict(c)
    # last_completed_task_id stays P07-B22 (kept, not flipped)
    new_c["last_session_id"] = SESSION
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = R3O_CK_NEXT_PLAN
    new_c["notes"] = new_c.get("notes", "") + CK_R3O_NOTE.replace("{T}", T)
    return new_c


def build_mf(m, T):
    if m.get("status") != MF_STATUS_OK:
        sys.exit(f"PRE-WRITE REFUSAL: manifest status {m.get('status')!r} != "
                 f"{MF_STATUS_OK!r} (must stay)")
    if MF_R3O_PREFIX in m.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: manifest R3O paragraph already present")
    if m.get("binary_id") != BINARY_ID:
        sys.exit("PRE-WRITE REFUSAL: manifest binary_id drift")
    new_m = dict(m)
    new_m["notes"] = new_m.get("notes", "") + MF_R3O_NOTE.replace("{T}", T)
    return new_m


def build_sh(sh_rows, T):
    if any(r and r[0] == SESSION for r in sh_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: session_history {SESSION} row already "
                 "present (target spent)")
    if not sh_rows or not sh_rows[-1] or sh_rows[-1][0] != R3N_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{(sh_rows[-1][0] if sh_rows and sh_rows[-1] else None)!r} "
                 f"!= {R3N_SESSION!r}")
    row = [SESSION, "2026-12-03", SH_ROW_GOAL, "P07", BATCH,
           SH_ROW_FIDS,
           SH_ROW_WORK.replace("{T}", T),
           SH_ROW_ARTS,
           "0", "0", "0", "tracking/session/session_checkpoint.json",
           SH_ROW_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return sh_rows + [row]


def build_script_row(T):
    return [SELF_ART, TASK, BATCH, "", "", "REGISTRATION_SCRIPT", SCRIPT_REL,
            "PYTHON", str(os.path.getsize(os.path.abspath(__file__))),
            sha256(os.path.abspath(__file__)), "1", T, SESSION,
            SELF_DESC, "VERIFIED", "ART-P06-035;ART-P06-046"]


def _assert_script_matches_registry(reg):
    live = {r[0]: r for r in reg[1:]}.get(SELF_ART)
    if live is None:
        return
    blob = open(os.path.abspath(__file__), "rb").read()
    if live[9] != hashlib.sha256(blob).hexdigest() or live[8] != str(len(blob)):
        sys.exit(f"FATAL: executed script bytes differ from registered row {SELF_ART} "
                 "(reg==disk assertion)")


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
    if CK_R3O_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R3O paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R3O_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R3O paragraph already present")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and R3O_VAL002_FOLLOW in _v2m[0][15]:
        hits.append(f"validation_results: {VAL002} v81 marker already present")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _r036_0 = byid.get(SNAP_ROW)
    if _r036_0 is not None and _r036_0[10] == SNAP_VER_NEW:
        hits.append(f"artifact_registry: {SNAP_ROW} already at v{SNAP_VER_NEW}")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions (the post-R3M state) ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != BATCH \
            or _ck0.get("current_module_id") != "MOD-006;MOD-008" \
            or _ck0.get("last_completed_task_id") != BATCH \
            or _ck0.get("last_checkpoint_time") != R3N_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R3N state")
    if _ck0.get("last_session_id") != \
            (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R3O "
                 f"base (checkpoint {_ck0.get('last_session_id')!r} vs tail "
                 f"{(_sh0[-1][0] if _sh0 and _sh0[-1] else None)!r})")
    if _ck0.get("next_session_plan") != R3N_CK_NEXT_PLAN:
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
    # the 14 carrier rows at their pre-R3N (R3M-era) versions, reg==disk
    for aid, path, _suffix, want_v in CARRIERS:
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk pre-R3N state")
    # the untouched carriers (the R3N-era rows): versions/hashes must NOT move
    for aid in ("ART-P07-0017", "ART-P07-0018", "ART-P07-0019", "ART-P07-0020",
                "ART-P07-0021", "ART-P07-0022", "ART-P07-0023", "ART-P07-0024",
                "ART-P07-0025", "ART-P07-0026", "ART-P07-0027", "ART-P07-0028",
                "ART-P07-0029", "ART-P07-0034"):
        r = byid.get(aid)
        if r is None:
            sys.exit(f"PRECONDITION REFUSAL: untouched carrier {aid} missing")
        r_pre = {x[0]: x for x in ar0[1:]}.get(aid)
        if r[10] != r_pre[10] or r[9] != r_pre[9] or r[8] != r_pre[8] \
                or r[13] != r_pre[13]:
            sys.exit(f"PRECONDITION REFUSAL: untouched carrier {aid} row drifted")
    # the FROZEN face still byte-pinned
    for aid, path in FROZEN:
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: frozen {aid} does not pin the "
                     f"on-disk carrier (reg==disk): {path}")
    # 036 v79 + snapshot file
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != SNAP_VER_PREV \
            or _r036[8] != str(os.path.getsize(f"{ROOT}/{SNAP}")) \
            or _r036[9] != sha256(f"{ROOT}/{SNAP}"):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v{SNAP_VER_PREV} pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE \
            or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] \
            or _r036[11] != R3N_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != R3N_ANCHOR \
            or not _v2m[0][15].endswith(R3N_VAL002_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the R3N tail state")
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
            or _sh0[-1][0] != R3N_SESSION:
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
        sys.exit(f"PRECONDITION REFUSAL: pre-R3N bare validator rc="
                 f"{g.returncode}: {g.stdout[-400:]}")
    # patcher pre-states: the R3N needles must be unspent
    for _aid, path, _sfx, _v in CARRIERS:
        src = open(f"{ROOT}/{path}", encoding="utf-8").read()
        if "DIRRECT_R3O_SESSION" in src:
            sys.exit(f"PRE-WRITE REFUSAL: {path} already carries the R3O "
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
        ast_undefined_names(once, path)
        built[path] = once
    # the deliverables must be schema-clean (zero-touch round: the R3M-era
    # state re-asserted — production refuses on ANY finding)
    findings = deliverable_findings(reg_byid=None)
    if findings:
        sys.exit("PRE-WRITE REFUSAL: deliverables precheck findings:\n"
                 + "\n".join(f"  {x}" for x in findings[:12]))
    # §12 scan over the deliverables + this script
    scan_new_files("production")
    scan_new_record_texts(CK_R3O_NOTE.replace("{T}", T),
                          MF_R3O_NOTE.replace("{T}", T),
                          SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
                          SH_ROW_NOTES.replace("{T}", T),
                          SH_ROW_FIDS, SH_ROW_ARTS,
                          R3O_VAL002_FOLLOW, SNAP81_DESC,
                          R3O_CK_NEXT_PLAN, SELF_DESC, R3N_V2_SUFFIX)

    # ================= Phase 1: read-only build =================
    final_rows = len(ar0) - 1 + 1
    assert final_rows == FINAL_ROWS, final_rows
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T,
                      _ck0.get("next_session_plan"))
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)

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
              IT, EVREG] + list(B21_DELIVERABLES) + list(B22_DELIVERABLES)
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in _plane])
    try:
        # ---- Phase 2a: carrier/registrar byte upgrades ----
        for path, _builder, _aid in BUILDERS:
            p06_txn.atomic_write(f"{ROOT}/{path}", built[path].encode("utf-8"))

        # ---- Phase 2b: tracking files (VR/CK/MF/SH only; BT/PT/FP/MT zero-touch) ----
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{CK}", dump_json_nl(new_ck))
        p06_txn.atomic_write(f"{ROOT}/{MF}", dump_json_nl(new_mf))
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")

        # ---- Phase 2c: registry (bumped carriers + self) + snapshot ----
        new_ar = [row[:] for row in ar0]
        for aid, path, suffix, want_v in CARRIERS:
            blob_new = built[path]
            new_ar = bump_carrier_row(new_ar, aid, path, T,
                                      str(len(blob_new.encode("utf-8"))),
                                      hashlib.sha256(
                                          blob_new.encode("utf-8")).hexdigest(),
                                      suffix, want_v)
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
        r[13] = SNAP81_DESC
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
                         ("ART-P07-0032", MOD008_JSON), ("ART-P07-0033", MOD006_JSON)):
            if _b[aid][9] != sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: {aid} pin does not match the on-disk bytes")

        # zero-touch integrity (incl. the FROZEN carrier bytes and BT/PT/FP/MT)
        _zt = (IT, EVREG, BT, PT, FP, MT, B21_SCRIPT,
               "automation/scripts/p07_b21_r1_register.py",
               "automation/scripts/p07_b21_r2_register.py") \
            + tuple(B21_DELIVERABLES) + tuple(B22_DELIVERABLES)
        for x in _zt:
            if open(f"{ROOT}/{x}", "rb").read() != states[f"{ROOT}/{x}"]:
                sys.exit(f"FATAL: ZERO-TOUCH file modified: {x}")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        # 验证链死规则 v2 + 深度开关（用户裁决 2026-12-03）：shallow（默认）包络门禁
        # 不向下 spawn 前驱 --verify（本脚本 --verify 已含全套自身断言+裸验证器，
        # 前驱终态由 reg==disk SHA256 断言链承接）；full 才递归复跑（历史口径）。
        # --self-test 门禁保留全量 13 载体。
        if not VERIFY_SHALLOW:
            for path, marker in ((R3N_SCRIPT, "R3N VERIFY PASS"),
                                 (R3M_SCRIPT, "R3M VERIFY PASS")):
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
                     R3M_SCRIPT, R3N_SCRIPT):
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
    print(f"OK P07-B22-R3 erratum records written with anchor {T}")
    print(f"  zero deliverables, zero function touch; the R3N row ART-P07-0035 "
          f"v1 -> v2 (the s24 col4 erratum TASK -> BATCH; the R3N_V2_SUFFIX "
          f"appended); the self row ART-P07-0036 (registry {FINAL_ROWS} rows "
          f"tail {SELF_ART}, v1, reg==disk); 036 snapshot v{SNAP_VER_NEW} "
          f"({FINAL_ROWS} rows PASS 0 drift, gate-validated); VAL-P06-002 "
          f"follows v{SNAP_VER_NEW}; checkpoint last_session_id={SESSION} "
          f"(== the session_history tail), last_completed_task_id=P07-B22 "
          f"(kept); the R3M/R3L/R3K/R3J and earlier carriers byte-untouched "
          f"this round (their registry rows stay at the R3N-era versions); "
          f"the depth-switch semantics unchanged; AGENTS.md untouched (rule 6 "
          f"stays the freeze decree); go build BLOCKED (go.sum + DEP-082 — "
          f"R07/P09); final gates INSIDE the envelope: "
          f"{'the bare validator only (shallow)' if VERIFY_SHALLOW else 'the R3N+R3M 2-tuple --verify (full)'}"
          f" + fifteen --self-test PASS + the bare validator 0 drift")
def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != "ART-P07-0047":
        sys.exit(f"VERIFY FAIL: registry not at the R3Z terminal state "
                 f"(rows={len(ar) - 1}, tail="
                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "
                 f"{FINAL_ROWS} / \"ART-P07-0047\")")
    self_row = byid.get(SELF_ART)
    blob = open(os.path.abspath(__file__), "rb").read()
    if self_row is None or self_row[10] != "11" or self_row[12] != DIRRECT_R3Z_SESSION \
            or self_row[6] != SCRIPT_REL \
            or not self_row[13].endswith(R3O_V11_SUFFIX) \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v11 {DIRRECT_R3Z_SESSION} "
                 "reg==disk state (the R3Z re-pin)")
    # the R3N row at v2 with the erratum suffix, reg==disk
    rn = byid.get(R3N_SELF_ART)
    rn_blob = open(f"{ROOT}/{R3N_SCRIPT}", "rb").read()
    if rn is None or rn[10] != "2" or rn[12] != SESSION \
            or rn[6] != R3N_SCRIPT \
            or not rn[13].endswith(R3N_V2_SUFFIX) \
            or rn[9] != hashlib.sha256(rn_blob).hexdigest() \
            or rn[8] != str(len(rn_blob)):
        sys.exit(f"VERIFY FAIL: {R3N_SELF_ART} not at the v2 {SESSION} "
                 "reg==disk state (the R3O re-pin)")
    if "s24[0][4] != BATCH" not in open(f"{ROOT}/{R3N_SCRIPT}",  # noqa: the R3O erratum marker stays
                                        encoding="utf-8").read():
        sys.exit(f"VERIFY FAIL: {R3N_SCRIPT} does not carry the s24 col4 "
                 "erratum (the R3O item)")
    # the untouched carriers: their registry rows stay at the R3N-era state
    for aid in ("ART-P07-0017", "ART-P07-0018", "ART-P07-0019", "ART-P07-0020",
                "ART-P07-0021", "ART-P07-0022", "ART-P07-0023", "ART-P07-0024",
                "ART-P07-0025", "ART-P07-0026", "ART-P07-0027", "ART-P07-0028",
                "ART-P07-0029", "ART-P07-0034"):
        r = byid.get(aid)
        b = open(f"{ROOT}/" + r[6] if r else "", "rb").read()
        if r is None or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: untouched carrier {aid} drifted (reg!=disk)")
    # the 4 B22 deliverable rows still pin the on-disk bytes (zero-touch)
    for aid, rel in (("ART-P07-0030", LOG_GO), ("ART-P07-0031", INTID_GO),
                     ("ART-P07-0032", MOD008_JSON), ("ART-P07-0033", MOD006_JSON)):
        r = byid.get(aid)
        if r is None or r[6] != rel:
            sys.exit(f"VERIFY FAIL: {aid} row missing or path drifted")
        if r[8] != str(os.path.getsize(f"{ROOT}/{rel}")) \
                or r[9] != sha256(f"{ROOT}/{rel}"):
            sys.exit(f"VERIFY FAIL: {aid} does not pin the on-disk {rel} (reg==disk)")
    # the erratum-target row (CARRIERS == the single 0035 row) at v2, reg==disk
    for aid, path, want_suffix, want_v in \
            ((a, p, s, str(int(v) + 1)) for a, p, s, v in CARRIERS):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3O state")
        if not (r[13] or "").endswith(want_suffix):
            sys.exit(f"VERIFY FAIL: {aid} desc lacks the R3O suffix")
    # the FROZEN face still byte-pinned
    for aid, path in FROZEN:
        b = open(f"{ROOT}/{path}", "rb").read()
        r = byid.get(aid)
        if r is None or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: frozen {aid} drifted (reg!=disk)")
        if "DIRRECT_R3N_SESSION" in open(f"{ROOT}/{path}",
                                         encoding="utf-8").read():
            sys.exit(f"VERIFY FAIL: frozen {path} carries R3N constants "
                     "(the frozen declaration violated)")
    # the B22 deliverable checks (three-way consistency etc.) — zero-touch round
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
    s25 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s25) != 1 or s25[0][4] != BATCH \
            or s25[0][3] != "P07" or s25[0][1] != "2026-12-03":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    s24 = [x for x in sh[1:] if x and x[0] == R3N_SESSION]
    if len(s24) != 1 or s24[0][4] != "P07-B22":
        sys.exit(f"VERIFY FAIL: the {R3N_SESSION} session row missing/drifted")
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
    fp_row = byid.get(FP_ROW_ART)
    if fp_row is None or fp_row[10] != "31" \
            or fp_row[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or fp_row[9] != sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v31 "
                 "reg==disk pin of function_progress.csv (the B25 delivery)")
    mt = read_csv(f"{ROOT}/{MT}")
    assert_cols(mt, 14, "module_tasks(verify)")
    _mtd = {x[0]: x for x in mt[1:]}
    if _mtd.get("MOD-006", [""] * 14)[6] != "46" \
            or _mtd.get("MOD-008", [""] * 14)[6] != "5":
        sys.exit("VERIFY FAIL: module_tasks MOD-006/008 recon counts drifted")
    # 验证链死规则 v2 + 深度开关（用户裁决 2026-12-03）：shallow（默认）不向下 spawn，
    # 终态由上方 reg==disk SHA256 断言链钉住；full 才复跑前驱列表（R3M+R3L）。
    if not VERIFY_SHALLOW:
        for path, marker in ((R3N_SCRIPT, "R3N VERIFY PASS"),
                             (R3M_SCRIPT, "R3M VERIFY PASS")):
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
    print(f"R3O VERIFY PASS: the R3N s24 col4 erratum closed — zero "
          f"deliverables, zero function touch; the R3N row ART-P07-0035 v2 "
          f"(the s24 col4 expectation TASK -> BATCH; the R3N_V2_SUFFIX "
          f"appended, reg==disk); the self row ART-P07-0036 (v11, reg==disk, the R3Z re-pin); "
          f"the untouched carriers 0017..0029+0035 byte-pinned (0034 follows its re-pinned row, "
          f"R3N-era rows; the FROZEN face 0014/0015/0016 byte-pinned; the "
          f"R3N source carries 's24[0][4] != BATCH'; §12 scan zero hits; "
          f"registry {FINAL_ROWS} rows tail \"ART-P07-0047\"; 036 v{SNAP_VER_NEW} "
          f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer {DIRRECT_R3Z_SESSION} == "
          f"the session_history tail ({SH_ROWS_FINAL} rows) with "
          f"last_completed_task_id=P07-B25 (the R3X delivery flip, kept by "
          f"the R3Y/R3Z reworks); B23+B24+B25 COMPLETED rows; "
          f"FP R06 {FP_R06_NEW} (the B25 delivery); VAL-P06-002 following "
          f"v{SNAP_VER_NEW}; issue_tracker {IT_ROWS} rows (061 OPEN + ISSUE-P07-001 "
          f"OPEN); go build BLOCKED (go.sum + DEP-082 — R07/P09, recorded not "
          f"claimed); the depth-switch semantics unchanged (shallow: this "
          f"verify spawns nothing below; full: the 2-tuple R3N+R3M); bare "
          f"validator 0 drift against {ROOT}")
def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R3O records; every
    run leaves all files byte-unchanged."""
    def _snapshot():
        files = [REG, SNAP, VR, SH, CK, MF, BT, PT, FP, MT] + \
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
    # (b) a pre-present R3O checkpoint paragraph
    ck = json.load(open(f"{ROOT}/{CK}"))
    ck["notes"] += CK_R3O_NOTE.replace("{T}", T)
    open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
        json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-b FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{CK}", pre[CK])
    _check(pre, "b")
    # (c) a pre-present R3O manifest paragraph
    mf = json.load(open(f"{ROOT}/{MF}"))
    mf["notes"] += MF_R3O_NOTE.replace("{T}", T)
    open(f"{ROOT}/{MF}", "w", encoding="utf-8").write(
        json.dumps(mf, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-c FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{MF}", pre[MF])
    _check(pre, "c")
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R3O "
          "checkpoint paragraph / pre-present R3O manifest paragraph -> "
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
    # symbol resolver per shape (unit level)
    _text_plain = "func NewLogger(c Context) *L {\n}\n"
    assert symbol_missing("app/internal/pkg/log.NewLogger", "FUNC-0x1", _text_plain) is None
    assert symbol_missing("app/internal/pkg/log.Error", "FUNC-0x2", _text_plain) \
        == "fid not annotated in file"
    _text_closure = "func New(module string) *L {\n\tdefer func() {\n\t}()\n}\n"
    assert symbol_missing("app/internal/pkg/log.New.func4", "FUNC-0x3", _text_closure) is None
    # ck/mf byte-round-trip format guards
    for p in (MF, CK):
        b = open(f"{ROOT}/{p}", "rb").read()
        obj = json.loads(b.decode("utf-8"))
        rt = json.dumps(obj, ensure_ascii=False, indent=2).encode() + b"\n"
        assert rt == b, f"SELF-TEST FAIL: {p} does not byte-round-trip"
    # builders on synthetic rows
    _t = "2026-12-01T00:00:00Z"
    _vr = [["h"] * 16, [VAL002] + ["x"] * 13 +
           [R3N_ANCHOR, "tail" + R3N_VAL002_FOLLOW]]
    _vr2 = build_vr(_vr, _t)
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(R3O_VAL002_FOLLOW)
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: duplicate VR marker accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _sh2 = build_sh([["h"] * 14,
                     [R3N_SESSION] + ["y"] * 13], _t)
    assert len(_sh2) == 3 and len(_sh2[2]) == 14 \
        and _sh2[2][0] == SESSION and _sh2[2][4] == BATCH \
        and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, _t)
        sys.exit("SELF-TEST FAIL: duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _ck = {"notes": "前文", "last_session_id": R3N_SESSION,
           "last_completed_task_id": BATCH, "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": BATCH,
           "current_module_id": "MOD-006;MOD-008",
           "last_checkpoint_time": R3N_ANCHOR,
           "next_session_plan": R3N_CK_NEXT_PLAN}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), _t, R3N_CK_NEXT_PLAN)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["last_completed_task_id"] == BATCH
    assert _ck2["next_session_plan"] == R3O_CK_NEXT_PLAN
    assert _ck2["notes"].startswith("前文") and CK_R3O_PREFIX in _ck2["notes"]
    _bad = json.loads(json.dumps(_ck))
    _bad["last_session_id"] = R3L_SESSION
    try:
        build_ck(_bad, _t, R3N_CK_NEXT_PLAN)
        sys.exit("SELF-TEST FAIL: spent ck base accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e) \
                and "PRECONDITION REFUSAL" not in str(e):
            raise
    _mf = {"status": MF_STATUS_OK, "notes": "lead text", "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), _t)
    assert _mf2["status"] == MF_STATUS_OK and _mf2["binary_id"] == BINARY_ID
    assert _mf2["notes"].endswith(MF_R3O_NOTE.replace("{T}", _t))
    try:
        build_mf(_mf2, _t)
        sys.exit("SELF-TEST FAIL: duplicate R3O paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert CRED_RE.search("Bearer " + _synth_cred)
    assert cred_shape_hits("digest " + "a1" * 32) == []
    assert cred_shape_hits("lowercaseconcatenatedruntimeidentifier") == []
    print("SELF-TEST PASS: assert_cols negative+positive; the "
          "patchers are deterministic transforms refusing their spent outputs "
          "with PATCHER REFUSAL and passing the AST undefined-name check; the "
          "AST name checker itself flags an undefined name and passes a sound "
          "snippet; the symbol resolver per shape positives/negatives; CK/MF "
          "byte-round-trip; the VR/SH/CK/MF builders append their markers/rows "
          "and refuse duplicates/spent states; §12 boundary "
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
        args = [a for i, a in enumerate(args)
                if a != "--root" and (i == 0 or args[i - 1] != "--root")]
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
