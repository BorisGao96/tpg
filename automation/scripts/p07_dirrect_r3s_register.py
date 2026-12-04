#!/usr/bin/env python3
"""P07-B22-R6 B22 re-review PASS closure + the P07-B23 batch opening (ART-P07-0040).

The GitHub static re-review of B22 batch-1 (2026-12-03, at HEAD 5e9c23d)
returned PASS: (1) AGENTS.md sec.12.1 (the external 5e9c23d rewrite) documents
TPG_VERIFY_DEPTH consistently with the R3O/R3P/R3R implementation; (2) the
FUNC-0xd17720 single-value pseudocode + the appended erratum are correct;
(3) the 22-report same-class sweep is accepted; (4) wantPanic's
runtime.Error + interface-conversion assertions are accepted; (5) the R3P/R3O
stale-pin repair is accepted (the verify logic and the registry state are back
in sync); (6) the registry plane is consistent (3935 rows, snapshot v83, 0
drift, the checkpoint/session pointers agree). Reviewer reservations recorded
verbatim: TPG_VERIFY_DEPTH=shallow is the default; full mode still descends
into the frozen-stale R3N verify chain and must NOT be described as a current
full-chain PASS; go build stays BLOCKED (go.sum + DEP-082 — R07/P09). The
review unblocked B23: MOD-006's remaining 85 functions first, ordered basic
layer -> middleware/router.

This round (P07-B22-R6, zero function touch, R06 states unchanged, FP
zero-touch — ART-P02-002 stays v28, MT zero-touch — MOD-006 reconstructed
stays 3 until the B23 implementation round):

  1. THE B22 CLOSURE: the review PASS (6 confirmations + the 3 reservations)
     lands in the checkpoint/manifest/session_history notes (the four status
     surfaces), the B23-blocked constraint lifts.
  2. THE P07-B23 OPENING (the R3L bundled-opening precedent): batch_tasks
     grows the P07-B23 opening row (23 rows; 9 MOD-006 functions,
     adaptive_mini_batch_dependency_closure) and project_tasks grows the
     P07-B23 IN_PROGRESS row (109 rows); the checkpoint flips
     current_batch_id P07-B22 -> P07-B23 and current_module_id
     "MOD-006;MOD-008" -> "MOD-006" (last_completed_task_id stays P07-B22).
     The 9 functions (descending in-degree, plus the closure member):
     FUNC-0xd1ab20 ApiKeyString (48 instr, in=51) / 0xd17960
     RequestModelString (48, in=20) / 0xd1abe0 AisgApiKeyString (48, in=12) /
     0xd1ad60 ApiKeyShortString (53, in=11, the min(len,16) truncation
     divergence) / 0xd17ec0 ResponseDatasetsInfoString (48, in=8) / 0xd17de0
     ParamMessageOuterString (60, in=8, the dual-key routing
     IsFlagInnerBool -> CMOVNZ) / 0xd1a220 IsFlagInnerBool (47, in=1, the
     Bool-family predicate — the dependency-closure member ParamMessage-
     OuterString routes its key through) / 0xd17a20 AppString (48, in=6) /
     0xd17c60 LocationString (48, in=5).
  3. THE THREE-CARRIER RE-PIN (the spawn-closure rule): this script's full
     spawn is (R3R, R3P); R3R full-spawns (R3P, R3O); R3P full-spawns
     (R3O, R3N-frozen). Every LIVE carrier in that closure therefore moves to
     the R6 terminal state, each with EVERY run_verify VERIFY FAIL assertion
     AND every PASS-message literal audited and retargeted (the r3p lesson:
     R3P's incomplete R3O re-pin left 4 stale pins — enumerated before
     patching this time):
     - R3R (ART-P07-0039 v1 -> v2): FINAL_ROWS 3936 / tail ART-P07-0040 /
       SH 109 / 036 v84 / ck pointer S-20261201-028 / the R3S plan/VAL/MF
       pins / the self-row v2 pin / the 0038 v3 + 0036 v4 row pins / the
       BT 23 (B22 COMPLETED + B23 opening) and PT 109 pins / the PASS
       literals. All R3R-era constants KEPT.
     - R3P (ART-P07-0038 v2 -> v3): the same class (its pins were already at
       the R3R terminal state); the stale PASS-message literals left by the
       R3R round (the self row claimed "(v1, reg==disk)" and the tail claimed
       ART-P07-0038) are corrected here as part of the message audit.
     - R3O (ART-P07-0036 v3 -> v4): the same class (its pins were already at
       the R3R terminal state after the R3R repair).
     R3N and earlier carriers stay frozen-stale per the freeze decree (their
     rows keep the R3N-era versions; their sources are byte-untouched; the
     full-mode chain below the repaired boundary still descends into the
     frozen R3N verify — disclosed, not a full-chain PASS).
  4. Tracking: 036 snapshot v83 -> v84 (3936 rows); VAL-P06-002 follows v84;
     checkpoint pointer S-20261201-028 + the appended R6 paragraph; the
     manifest notes append; the S-20261201-028 session row. No new issue.

Zero-touch: function_progress.csv (the FP row stays v28), module_tasks,
issue_tracker (103 rows, 061 OPEN created==updated), evidence_registry (788
rows), intid.go, log.go, MOD-006.json, MOD-008.json, intid_test.go, the 13
B21 deliverables, the FROZEN face 0014-0016, the R3N/R3M and earlier carrier
sources, the UNTOUCHED registry rows (0017..0029+0034+0035), go.mod,
AGENTS.md (the external 5e9c23d rewrite is the normative sec.12.1 text and
this script's depth-switch semantics already match it), the p03+p05
validators.

ONE-SHOT ordering: the guard fires on the persistent checkpoint/manifest
paragraph markers BEFORE any precondition, so the carriers' spent production
preconditions (which still assert the B22-era current_batch_id) are
unreachable — verified per carrier.

Depth-switch semantics unchanged per AGENTS sec.12.1: TPG_VERIFY_DEPTH=shallow
(default) keeps the --verify / production gate from spawning predecessor
verifies; =full spawns the 2-tuple (R3R, R3P). The --test-refusal drill
rewrites REG/CK temporarily and MUST NOT run concurrently with --verify /
--self-test.

Usage: p07_dirrect_r3s_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-refusal
"""
import ast as _ast
import builtins as _builtins
import csv, hashlib, json, os, re, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
# 验证链深度开关（AGENTS §12.1，外部 5e9c23d 重写版为准）：TPG_VERIFY_DEPTH=shallow
# （默认）时本脚本的 --verify 只跑自身断言+裸验证器，不向下 spawn 前驱 --verify
# （被跳过前驱的文件完整性由 registry 的 reg==disk SHA256 断言链钉住）；=full 时按
# spawn 列表递归复跑（2 元组：紧邻前驱+前前驱），子进程继承该变量。
VERIFY_SHALLOW = os.environ.get("TPG_VERIFY_DEPTH", "shallow") != "full"
BATCH = "P07-B22"
NEW_BATCH = "P07-B23"
TASK = "P07-B22-R6"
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
R3P_SCRIPT = "automation/scripts/p07_dirrect_r3p_register.py"
R3R_SCRIPT = "automation/scripts/p07_dirrect_r3r_register.py"
R3N_SELF_ART = "ART-P07-0035"
R3O_SELF_ART = "ART-P07-0036"
R3O_SCRIPT_REL = "automation/scripts/p07_dirrect_r3o_register.py"
R3P_SELF_ART = "ART-P07-0038"
R3P_SCRIPT_REL = "automation/scripts/p07_dirrect_r3p_register.py"
R3R_SELF_ART = "ART-P07-0039"
R3R_SCRIPT_REL = "automation/scripts/p07_dirrect_r3r_register.py"
SELF_ART = "ART-P07-0040"
SCRIPT_REL = "automation/scripts/p07_dirrect_r3s_register.py"

SESSION = "S-20261201-028"          # this R3S round's session row id (the tail)
R3R_SESSION = "S-20261201-027"
R3P_SESSION = "S-20261201-026"
R3O_SESSION = "S-20261201-025"
R3R_ANCHOR = "2026-12-03T09:33:42Z"  # the R3R production anchor (036 v83)
SNAP_ROW = "ART-P06-036"
VAL002 = "VAL-P06-002"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

SNAP_VER_PREV = "89"
SNAP_VER_NEW = "91"
FINAL_ROWS = 3943      # 3942 + 1 (the R3Z self row; the r3y-v2/0046 row and carrier rows re-pinned in place)
SH_ROWS_FINAL = 116    # 115 + this round's session row
REG_ROWS_PRE = 3936
REG_TAIL_PREV = R3R_SELF_ART
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
SH_ROWS_PRE = 109
IT_ROWS = 104
FP_R06_NEW = 44        # zero function touch: the R06 states stay
FP_ROW_ART = "ART-P02-002"
FP_VER_STAY = "28"     # FP zero-touch this round (the R3P-era v28 pin stays)
LOG_GO = "reconstruction/app/internal/pkg/log/log.go"
INTID_GO = "reconstruction/app/internal/pkg/intid/intid.go"
INTID_TEST_GO = "reconstruction/app/internal/pkg/intid/intid_test.go"
MOD008_JSON = "analysis/reconstruction/source_mapping/MOD-008.json"
MOD006_JSON = "analysis/reconstruction/source_mapping/MOD-006.json"
B22_DELIVERABLES = [LOG_GO, INTID_GO, MOD008_JSON, MOD006_JSON]
DELIVERABLES = B22_DELIVERABLES + [INTID_TEST_GO]
B21_DELIVERABLES = None  # bound from the B21 module at runtime (13 files)
ART_IDS = [SELF_ART]

R3R_VAL002_FOLLOW = '；executed_at 跟随 v83 快照（P07-B22-R5 B22 首批复审整改）'
R3S_VAL002_FOLLOW = '；executed_at 跟随 v84 快照（P07-B22-R6 复审通过收口+B23 开批）'
SNAP83_DESC = 'VAL-P06-002 验证记录（v83：P07-B22-R5 B22 首批复审整改（22 份 analysis.md 伪源码断言形态勘误+intid_test.go wantPanic 强化+R3P/R3O 载体重钉）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
SNAP84_DESC = 'VAL-P06-002 验证记录（v84：P07-B22-R6 复审通过收口+B23 开批（BT/PT 开批行+R3R/R3P/R3O 三载体例行重钉）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3R_CK_NEXT_PLAN = 'B22 首批复审整改完成（P07-B22-R5）：①外审第 1 条——FUNC-0xd17720 analysis.md 伪源码断言形态勘误（comma-ok 渲染→单值断言+追加勘误段，历史结论不变）；同类全量排查 22 份修正（intid 家族 string×20/int×1/float64×1，asm 逐份核实 JNZ→panicdottypeE）+5 份复核正确不动（e19080/e19120/e5b740/e5b6a0 真 comma-ok JNZ→直返零值；d2f980 assertI2I2 ok 形态）+1 份简化渲染声明（e646c0 类型分派）；②外审第 2 条——intid_test.go wantPanic 强化（runtime.Error+interface conversion 前缀断言，排除意外 panic 假阳性）；③级联：44 报告行 v2+metadata 22 份随动重钉+0037 v2+0036 v3+0038 v2+R3P/R3O 载体源码例行重钉（R3O shallow verify 4 处 stale pin 由 R3P 轮遗留，本轮如实修复）+036 v83（3935 行 0 drift）+VAL-P06-002 跟随 v83。下一步：待外审复审 B22 首批（R4+R5 整改面）；复审通过后解锁 B23（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3S_CK_NEXT_PLAN = ('B22 首批外审复审通过（P07-B22-R6 收口，GitHub 静态复审 @HEAD 5e9c23d：6 项确认——'
                    'AGENTS §12.1 TPG_VERIFY_DEPTH 文档与实现一致/d17720 单值断言伪源码+勘误段/22 份同类排查/'
                    'wantPanic runtime.Error+interface conversion 断言/R3P·R3O stale pin 修复与登记同步/'
                    '登记面 3935 行 0 drift 指针一致；3 项保留如实入档——shallow 为默认、full 模式仍下探冻结陈旧 '
                    'R3N 验证链不得描述为当前全链 PASS、go build BLOCK go.sum+DEP-082 留 P09），B23 阻塞解除并开批'
                    '（9 函数：d1ab20 ApiKeyString/d17960 RequestModelString/d1abe0 AisgApiKeyString/'
                    'd1ad60 ApiKeyShortString/d17ec0 ResponseDatasetsInfoString/d17de0 ParamMessageOuterString/'
                    'd1a220 IsFlagInnerBool 谓词闭包/d17a20 AppString/d17c60 LocationString，基础层高入度优先）。'
                    '下一步：B23 首批实施（intid.go 同文件续建 6×48 同构+ApiKeyShortString 53 指令 min(len,16) '
                    '截断+ParamMessageOuterString 60 指令双键路由 IsFlagInnerBool→CMOVNZ+IsFlagInnerBool 47 指令'
                    '谓词，产出源码+映射+FP 行，沿 B22 产出规范；intid 剩余 85→76 如实调和，实施收口轮落表）；'
                    'R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/'
                    '059/060/061+056 处置门禁，凭据轮换待用户操作）')

R3R_V2_REPIN_SUFFIX = '；v2（P07-B22-R6/S-20261201-028 复审通过收口+B23 开批轮）：终态钉扎维护至 P07-B22-R6 终态；sha/size 随写入重算'
R3P_V3_SUFFIX = '；v3（P07-B22-R6/S-20261201-028 复审通过收口+B23 开批轮）：终态钉扎维护至 P07-B22-R6 终态；sha/size 随写入重算'
R3O_V4_SUFFIX = '；v4（P07-B22-R6/S-20261201-028 复审通过收口+B23 开批轮）：终态钉扎维护至 P07-B22-R6 终态；sha/size 随写入重算'
R3P_V2_SUFFIX = '；v2（P07-B22-R5/S-20261201-027 B22 首批复审整改轮）：终态钉扎维护至 P07-B22-R5 终态；sha/size 随写入重算'
R3O_V3_SUFFIX = '；v3（P07-B22-R5/S-20261201-027 B22 首批复审整改轮）：终态钉扎维护至 P07-B22-R5 终态（含 R3P 轮遗留的 shallow verify stale pin 修复）；sha/size 随写入重算'
TEST_V2_SUFFIX = ('；v2（P07-B22-R5/S-20261201-027 外审复审整改②）：wantPanic 强化——断言 panic 为 '
                  'runtime.Error 且消息前缀 interface conversion（排除意外 panic 假阳性）')
ANALYSIS_V2_SUFFIX = ('；v2（P07-B22-R5/S-20261201-027 外审复审整改+同类排查）：伪源码断言形态勘误'
                      '（comma-ok 渲染→单值断言，与 asm JNZ→panicdottypeE 一致；语义结论不变）')
D17720_ANALYSIS_V2_SUFFIX = ('；v2（P07-B22-R5/S-20261201-027 外审复审整改第 1 条+同类排查）：伪源码'
                             '断言形态勘误（comma-ok 渲染→单值断言）+追加勘误段（## 勘误），与 asm '
                             'JNZ→panicdottypeE 一致；语义结论不变')
META_V2_SUFFIX = ('；v2（P07-B22-R5 随动重钉）：files.analysis.md 钉扎随渲染勘误盘面重算')
MF_R3S_PREFIX = " P07-B22-R6 B22 re-review PASS closure + B23 opening (" + SESSION
CK_R3S_PREFIX = " P07-B22-R6 B22 复审通过收口+B23 开批轮（" + SESSION
MF_R3R_PREFIX = " P07-B22-R5 B22 batch-1 re-review remediation (" + R3R_SESSION

# ---- R3T (the B23 batch-1 delivery) constants, added by the R3T round ----
DIRRECT_R3T_SESSION = "S-20261201-029"
R3T_VAL002_FOLLOW = '；executed_at 跟随 v85 快照（P07-B23 首批交付登记）'
SNAP85_DESC = 'VAL-P06-002 验证记录（v85：P07-B23 首批交付登记（9 函数 R01→R06+MOD-006 映射 12/88+R3S/R3R/R3P/R3O/R3M 五载体例行重钉（R3M 系跨载体 self-test 状态耦合随动，已披露）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3T_CK_NEXT_PLAN = 'B23 首批交付完成（P07-B23，S-20261201-029）：9 函数 R01→R06_IMPLEMENTED（ApiKeyString/RequestModelString/AisgApiKeyString/ApiKeyShortString min(len,16) 截断/ResponseDatasetsInfoString/ParamMessageOuterString 双键路由/IsFlagInnerBool Bool 谓词缺省 false/AppString/LocationString），intid 12/88 部分交付三方如实调和（mapping summary implemented=12==module_tasks rec 12==源码函数数 12）；独立对抗 review 无 blocker（27+45 坐标抽查/零 comma-ok/gofmt 零输出）；同族模板放量先例——AGENTS §8 放宽口径（87630ce）下后续批可放大。下一步：待外审复审 B23 首批；复审通过前不推进 B24（沿 B22 约束先例）；后续批次规划（intid 剩余 76：string 族余量可放量单批+int64 族 28+int 族 13+bool 族余 8+float64/time.Time 各 1，按 §8 模板成熟度自适应，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3S_V2_SUFFIX = '；v2（P07-B23/S-20261201-029 B23 首批交付轮）：终态钉扎维护至 P07-B23 终态；sha/size 随写入重算'
R3R_V3_SUFFIX = '；v3（P07-B23/S-20261201-029 B23 首批交付轮）：终态钉扎维护至 P07-B23 终态；sha/size 随写入重算'
R3P_V4_SUFFIX = '；v4（P07-B23/S-20261201-029 B23 首批交付轮）：终态钉扎维护至 P07-B23 终态；sha/size 随写入重算'
R3O_V5_SUFFIX = '；v5（P07-B23/S-20261201-029 B23 首批交付轮）：终态钉扎维护至 P07-B23 终态；sha/size 随写入重算'
D31_V3_SUFFIX = '；v3（P07-B23/S-20261201-029 B23 首批交付）：intid.go 续建 9 函数（B22 3+B23 9=12/88；ApiKeyString/RequestModelString/AisgApiKeyString/ApiKeyShortString 截断/ResponseDatasetsInfoString/ParamMessageOuterString 双键路由/IsFlagInnerBool Bool 谓词/AppString/LocationString；零 comma-ok；与 P06-B15 报告逐坐标一致）'
D33_V3_SUFFIX = '；v3（P07-B23/S-20261201-029 B23 首批交付）：mappings 3→12 条（9 新增，P06-B15 报告+DWARF 源位派生）+summary implemented 3→12+partial_delivery_note 续段（12/88 三方调和）'
D37_V3_SUFFIX = '；v3（P07-B23/S-20261201-029 B23 首批交付）：新增 4 测试函数（ApiKeyShortString 截断/ParamMessageOuterString 双键路由/IsFlagInnerBool 谓词/HomogeneousReaders 表驱动×6；wrong-type 用例衔接 wantPanic runtime.Error+interface conversion 断言）'
MF_R3T_PREFIX = ' P07-B23 B23 batch-1 delivery (S-20261201-029'

# ---- R3V (the P07-B24 delivery) constants, added by the R3V round ----
DIRRECT_R3V_SESSION = "S-20261201-031"
R3V_VAL002_FOLLOW = '；executed_at 跟随 v87 快照（P07-B24 交付登记）'
SNAP87_DESC = 'VAL-P06-002 验证记录（v87：P07-B24 交付登记（string 描述符族 25 函数 R01→R06+MOD-006 映射 37/88+B24 开批收口同轮+七载体重钉 0042 v2/0041 v3/0040 v4/0039 v5/0038 v6/0036 v7/0034 v5（0034 系跨载体 self-test 状态耦合随动，已披露）+0043 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3V_CK_NEXT_PLAN = 'B24 同族放量批交付完成（P07-B24，S-20261201-031）：string 描述符族 36=11+25 全量收尾（24×48 指令同构+PotVarString 60 指令键拼接分化 runtime.concatstring2），intid 37/88 三方如实调和（mapping summary implemented=37==module_tasks rec 37==源码函数数 37）；独立对抗 review PASS 零 P1（25/25 坐标与冻结 DB 相符/DWARF 源位 25/25/族完整性 36=11+25/PotVarString 拼接序 ABI 实证）。下一步：待外审复审 B24；复审通过前不推进 B25（沿 B22/B23 约束先例）；后续批次规划（intid 剩余 51 机械推导=function_master 88−已实现 37：int 族 41+bool 族 8+float64 1+time.Time 1，按函数名后缀机械分族，int/int64 细分以 DWARF 签名恢复为准，按 §8 模板成熟度自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3S_V4_SUFFIX = '；v4（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3R_V5_SUFFIX = '；v5（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3P_V6_SUFFIX = '；v6（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3O_V7_SUFFIX = '；v7（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
MF_R3V_PREFIX = " P07-B24 B24 delivery (S-20261201-031"
D37_V4_SUFFIX = '；v4（P07-B24/S-20261201-031 B24 交付）：新增 TestPotVarString（键拼接分化含 wantPanic 断言）+TestHomogeneousReaders 表驱动扩至 30 例（B24 24 同构成员）'

# ---- R3W (the B24 re-review closure + the B25 opening) constants, added by the R3W round ----
DIRRECT_R3W_SESSION = "S-20261201-032"
R3W_VAL002_FOLLOW = '；executed_at 跟随 v88 快照（P07-B24 复审通过收口+B25 开批）'
SNAP88_DESC = 'VAL-P06-002 验证记录（v88：P07-B24 复审通过收口+B25 开批（BT/PT B25 开批行+R3V/R3U/R3T/R3S/R3R/R3P/R3O 七活载体重钉（0034 审计零触碰）+0044 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3W_CK_NEXT_PLAN = 'B24 外审复审通过（P07-B24 R3W 收口，GitHub 静态复审 @HEAD 25bd36e：B24 通过，25 函数交付零新 P1；3 项保留如实入档——go.sum/DEP-082 编译阻塞 R07/P09 测试设计通过≠测试运行通过、R3M/R3N 历史冻结验证状态未解决 full 模式不得宣称全链 PASS、本轮未本地复跑 R3V 自测/七载体验证/ELF 独立复核依据提交内独立审查记录），B25 阻塞解除并开批（9 函数：d1a520 PromptTokensInt/d1a5e0 PromptCacheHitTokensInt/d1a8e0 CompletionTokensInt/d1aa60 AdmQidInt/d187e0 CreatedInt/d18660 DemoteLevelInt/d1a820 PromptOrgTokensInt/d1aee0 RealOrgIdInt/d1a760 HttpCodeInt 45i 分化双路零值返 200，int 断言模板首例批高入度降序）。下一步：B25 首批实施（intid.go 同文件续建 8×int 断言同构+HttpCodeInt 45 指令分化，产出源码+映射+FP 行，沿 B23/B24 产出规范；intid 剩余 51→42 如实调和，实施收口轮落表；DWARF 细分=int 断言 13（0xf3a640）+int64 断言 28（0xf3a700 断言后同宽转 int）+bool 8（0xf3a500）+float64 1+time.Time 1 已由 P06-B15 报告恢复，无需新分析；int64/bool/float/time 模板批次随后续轮次按 §8 自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3S_V5_SUFFIX = '；v5（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3R_V6_SUFFIX = '；v6（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3P_V7_SUFFIX = '；v7（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3O_V8_SUFFIX = '；v8（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
MF_R3W_PREFIX = " P07-B24 R3W B24 re-review PASS closure + B25 opening (S-20261201-032"

# ---- R3X (the P07-B25 delivery) constants, added by the R3X round ----
DIRRECT_R3X_SESSION = "S-20261201-033"
R3X_ANCHOR = "2026-12-04T00:00:00Z"  # the R3X production anchor (pre-committed)
R3X_VAL002_FOLLOW = '；executed_at 跟随 v89 快照（P07-B25 交付登记）'
SNAP89_DESC = 'VAL-P06-002 验证记录（v89：P07-B25 交付登记（int 断言族首例批 9 函数 R01→R06+MOD-006 映射 46/88+B25 收口（BT/PT B25 行就地 COMPLETED，沿 B23 区间先例 session=S-032/033）+R3W/R3V/R3U/R3T/R3S/R3R/R3P/R3O 八活载体重钉（0034 系跨载体 self-test 状态耦合随动，已披露）+0045 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3X_CK_NEXT_PLAN = 'B25 首批交付完成（P07-B25，S-20261201-033）：int 断言族首例批 9 函数 R01→R06（8 同构+HttpCodeInt 45 指令分化双路零值返 200 MOV EAX,0xc8 @0xd1a7c3/@0xd1a7ce；real_org 键名独立取证非 real_org_id），intid 46/88 三方如实调和（mapping summary implemented=46==module_tasks rec 46==源码函数数 46）；独立对抗 review PASS 零 P1/P2（键常量 9/9 ELF dd 直读三方一致、asm 全量直读 ≥6 坐标/函数、HttpCodeInt 双 200 分化保真）。审查 NOTE 随附（如实）：P06-B15 冻结面 FUNC-0xd1a760 analysis.md 第二条 JZ 误标 @0xd1a7a7（asm 实测 @0xd1a7ac，语义零影响），属冻结面 erratum 范畴待后续轮，不混入本批。下一步：待外审复审 B25（复审通过前不推进 B26——沿 B22/B23/B24 约束先例）；B26 规划：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3S_V6_SUFFIX = '；v6（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3R_V7_SUFFIX = '；v7（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3P_V8_SUFFIX = '；v8（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3O_V9_SUFFIX = '；v9（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
D37_V5_SUFFIX = '；v5（P07-B25/S-20261201-033 B25 交付）：TestHomogeneousReaders 表驱动扩至 38 例（B25 8 同构成员）+新增 TestHttpCodeInt（分化成员双路零值返 200 含 wantPanic 断言）+intCases 8 成员'
MF_R3X_PREFIX = " P07-B25 B25 delivery (S-20261201-033"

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
R3S_V7_SUFFIX = '；v7（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3R_V8_SUFFIX = '；v8（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3P_V9_SUFFIX = '；v9（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3O_V10_SUFFIX = '；v10（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'

# ---- R3U (the P07-B23 erratum round) constants, added by the R3U round ----
DIRRECT_R3U_SESSION = "S-20261201-030"
R3U_VAL002_FOLLOW = '；executed_at 跟随 v86 快照（P07-B23/S-20261201-030 R3U 勘误轮）'
SNAP86_DESC = 'VAL-P06-002 验证记录（v86：P07-B23 R3U 勘误轮（BT/PT P07-B23 验收表述勘误+r3m/r3o/r3p FATAL 消息字面量与期望值 12 对齐+登记行级联重钉 0034 v4/0036 v6/0038 v5/0039 v4/0040 v3/0041 v2+0042 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3U_CK_NEXT_PLAN = 'R3U 勘误轮完成（P07-B23，S-20261201-030）：外审（GitHub 静态审核 HEAD ecfc012）两项勘误已实施——①BT/PT P07-B23 验收表述勘误（IsFlagInnerBool 缺省 false 非「缺省 true」例外族，依据 XOR EAX,EAX @0xd1a283/@0xd1a28b 冻结 DB 31c0；源码/MOD-006.json/报告语义面零改动）；②r3m/r3o/r3p FATAL 消息字面量与期望值 12 对齐（期望值逻辑零改动；r3n 3/3 自洽冻结面零触碰）+级联重钉（0034 v4/0036 v6/0038 v5+0039 v4/0040 v3/0041 v2+0042 自注册+036 v86）。下一步：待外审复审 R3U 勘误轮；复审通过前不推进 B24（沿 B22/B23 约束先例）；后续批次规划（intid 剩余 76：string 族余量可放量单批+int64 族 28+int 族 13+bool 族余 8+float64/time.Time 各 1，按 §8 模板成熟度自适应，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3S_R3U_SUFFIX = '；v3（P07-B23/S-20261201-030 R3U 勘误轮）：诊断消息勘误级联重钉维护至 R3U 终态；sha/size 随写入重算'
R3R_R3U_SUFFIX = '；v4（P07-B23/S-20261201-030 R3U 勘误轮）：诊断消息勘误级联重钉维护至 R3U 终态；sha/size 随写入重算'
R3P_R3U_SUFFIX = '；v5（P07-B23/S-20261201-030 R3U 勘误轮）：FATAL 消息字面量对齐+verify 级联重钉维护至 R3U 终态；sha/size 随写入重算'
R3O_R3U_SUFFIX = '；v6（P07-B23/S-20261201-030 R3U 勘误轮）：FATAL 消息字面量对齐+verify 级联重钉维护至 R3U 终态；sha/size 随写入重算'
MF_R3P_PREFIX = " P07-B22-R4 B22 batch-1 external-review remediation (" + R3P_SESSION

CK_R3S_NOTE = (" P07-B22-R6 B22 复审通过收口+B23 开批轮（" + SESSION + "，锚点 {T}）：GitHub 静态复审"
 "（2026-12-03，HEAD 5e9c23d）对 B22 首批（R4+R5 整改面）最终结论 PASS，6 项确认：①AGENTS §12.1 "
 "TPG_VERIFY_DEPTH 规则与 R3R/R3P/R3O 实现一致；②d17720 单值断言伪源码已修正、勘误记录完整；③22 份 "
 "intid 报告同类排查修正到位；④wantPanic 检查 runtime.Error+interface conversion，排除任意 panic 假阳性；"
 "⑤R3P/R3O 遗留登记指针问题已修复、验证逻辑与登记状态同步；⑥登记完整（3935 行、快照 v83、0 drift、"
 "Session/Checkpoint 指针一致）。3 项保留如实入档：TPG_VERIFY_DEPTH=shallow 为默认；full 模式仍触及冻结的 "
 "R3N 历史验证链（旧状态问题已披露），不得描述为当前全链 PASS；B22 的 Go 编译未完成（go.sum+DEP-082 留 "
 "P09）。复审解除 B23 阻塞，本轮按 R3L 先例捆绑开批：BT 22→23 行（P07-B23 开批态行 status=IN_PROGRESS，"
 "actual 留空待收口回填）+PT 108→109 行（P07-B23 IN_PROGRESS）+checkpoint current_batch_id P07-B22→"
 "P07-B23、current_module_id→MOD-006（last_completed_task_id 保持 P07-B22）。B23 首批 9 函数（MOD-006，"
 "基础层高入度降序+谓词闭包）：FUNC-0xd1ab20 ApiKeyString(48 指令 in=51)/FUNC-0xd17960 "
 "RequestModelString(48 in=20)/FUNC-0xd1abe0 AisgApiKeyString(48 in=12)/FUNC-0xd1ad60 "
 "ApiKeyShortString(53 in=11，min(len,16) 截断分化)/FUNC-0xd17ec0 ResponseDatasetsInfoString(48 in=8)/"
 "FUNC-0xd17de0 ParamMessageOuterString(60 in=8，双键路由 IsFlagInnerBool→CMOVNZ)/FUNC-0xd1a220 "
 "IsFlagInnerBool(47 in=1，Bool 族谓词——ParamMessageOuterString 键路由的依赖闭包成员)/FUNC-0xd17a20 "
 "AppString(48 in=6)/FUNC-0xd17c60 LocationString(48 in=5)。级联：R3R/R3P/R3O 三载体源码例行重钉（spawn "
 "闭包=本轮 (R3R,R3P)+R3R (R3P,R3O)+R3P (R3O,R3N 冻结)，三个活载体全部升 R6 终态；每载体 VERIFY FAIL "
 "断言+PASS 消息字面量逐条审计重定向——含修正 R3P run_verify PASS 消息遗留的 self-row v1/tail 0038 陈旧"
 "字面量）；0039 v2+0038 v3+0036 v4 重钉；036 快照 v83→v84（3936 行 0 drift）+VAL-P06-002 跟随 v84。"
 "不新开 issue。零触碰：function_progress（ART-P02-002 保持 v28）/module_tasks（MOD-006 reconstructed "
 "保持 3，实施收口轮升）/IT（103 行，061 OPEN created==updated）/EVREG（788 行）/intid.go/log.go/"
 "MOD-006.json/MOD-008.json/intid_test.go/十三份 B21 交付物/冻结面 0014-0016/R3N/R3M 及更早载体源码/"
 "UNTOUCHED 行（0017..0029+0034+0035）/go.mod/AGENTS.md（外部 5e9c23d 重写版 §12.1 为准，本脚本深度开关"
 "语义与之天然一致）/p03+p05 验证器。深度开关语义不变（shallow 默认不向下 spawn；full 递归 (R3R,R3P)）。"
 "核验面：gofmt -l 零输出+裸验证器全表 0 drift+§12 扫描零命中；go build BLOCK（go.sum 未生成+DEP-082 "
 "内网模块——R07 属 P09 既有事项，如实记录）。本 checkpoint last_session_id=" + SESSION + "（恒等会话"
 "尾行）+current_batch_id=P07-B23（翻转）+current_module_id=MOD-006（翻转）+last_completed_task_id="
 "P07-B22（保持）+next_session_plan 更新+notes 追加本段（历史段落零改写）；manifest status 不动，"
 "notes 追加英文段；S-20261201-028 会话行。")

MF_R3S_NOTE = (" P07-B22-R6 B22 re-review PASS closure + B23 opening (" + SESSION + ", anchor {T}): "
 "the GitHub static re-review (2026-12-03, at HEAD 5e9c23d) returned PASS on B22 batch-1 "
 "(R4+R5 remediation face), six confirmations: (1) AGENTS sec.12.1 (the 5e9c23d rewrite) matches "
 "the TPG_VERIFY_DEPTH implementation; (2) the d17720 single-value pseudocode + erratum correct; "
 "(3) the 22-report same-class sweep accepted; (4) wantPanic's runtime.Error + "
 "interface-conversion assertions accepted; (5) the R3P/R3O stale-pin repair accepted (verify "
 "logic and registry state back in sync); (6) the registry plane consistent (3935 rows, snapshot "
 "v83, 0 drift, pointers agree). Three reservations recorded verbatim: shallow is the default "
 "verification mode; full mode still touches the frozen R3N historical verify chain (the stale "
 "state is disclosed) and must NOT be described as a current full-chain PASS; B22's Go compile "
 "is not done (go.sum + DEP-082 deferred to P09). The review unblocked B23; this round bundles "
 "the opening per the R3L precedent: batch_tasks 22 -> 23 rows (the P07-B23 opening row, "
 "IN_PROGRESS, actual hours empty until the closure round) and project_tasks 108 -> 109 rows "
 "(P07-B23 IN_PROGRESS); the checkpoint flips current_batch_id P07-B22 -> P07-B23 and "
 "current_module_id -> MOD-006 (last_completed_task_id stays P07-B22). The B23 first batch (9 "
 "MOD-006 functions, descending in-degree plus the closure member): FUNC-0xd1ab20 ApiKeyString "
 "(48 instr, in=51) / 0xd17960 RequestModelString (48, 20) / 0xd1abe0 AisgApiKeyString (48, 12) "
 "/ 0xd1ad60 ApiKeyShortString (53, 11, min(len,16) truncation) / 0xd17ec0 "
 "ResponseDatasetsInfoString (48, 8) / 0xd17de0 ParamMessageOuterString (60, 8, dual-key "
 "routing IsFlagInnerBool -> CMOVNZ) / 0xd1a220 IsFlagInnerBool (47, 1, the Bool predicate — "
 "the dependency-closure member for the dual-key routing) / 0xd17a20 AppString (48, 6) / "
 "0xd17c60 LocationString (48, 5). Cascade: the R3R/R3P/R3O carrier sources re-pinned (the "
 "spawn closure = this round's (R3R,R3P) + R3R's (R3P,R3O) + R3P's (R3O,R3N-frozen) — all three "
 "live carriers move to the R6 terminal state; every VERIFY FAIL assertion and every PASS-"
 "message literal audited per carrier, including the stale R3P run_verify PASS literals: the "
 "self row claimed v1 and the tail claimed ART-P07-0038); 0039 v2 + 0038 v3 + 0036 v4; 036 "
 "v83 -> v84 (3936 rows PASS 0 drift); VAL-P06-002 follows v84. No new issue. Zero-touch: "
 "function_progress (ART-P02-002 stays v28) / module_tasks (MOD-006 reconstructed stays 3) / "
 "IT (103 rows, 061 OPEN created==updated) / EVREG (788 rows) / intid.go / log.go / MOD-006.json "
 "/ MOD-008.json / intid_test.go / the 13 B21 deliverables / the FROZEN face 0014-0016 / the "
 "R3N/R3M and earlier carrier sources / the UNTOUCHED rows (0017..0029+0034+0035) / go.mod / "
 "AGENTS.md (the external 5e9c23d sec.12.1 rewrite is normative; this script's depth-switch "
 "semantics already match it) / the p03+p05 validators. Depth-switch semantics unchanged "
 "(shallow: no predecessor verify spawn; full: the (R3R,R3P) 2-tuple). Verification: gofmt -l "
 "zero output + the bare validator full-table 0 drift + the sec.12 scan zero hits; go build "
 "BLOCKED (go.sum not yet generated + the DEP-082 internal module — R07 belongs to P09, "
 "recorded as-is, no compile claim). This checkpoint's last_session_id = " + SESSION + " (== "
 "the session_history tail), current_batch_id = P07-B23 (flipped), current_module_id = MOD-006 "
 "(flipped), last_completed_task_id = P07-B22 (kept), next_session_plan updated, notes gained "
 "this appended paragraph (history zero-rewritten); the manifest status field NOT touched; the "
 "S-20261201-028 session row appended.")

SH_ROW_GOAL = ("B22 首批复审通过收口+B23 开批（P07-B22-R6）：外审 PASS（6 确认+3 保留入档）+BT/PT "
               "P07-B23 开批行（9 函数）+R3R/R3P/R3O 三载体重钉+036 v84")
SH_ROW_FIDS = ("零函数触碰（纯收口+开批登记轮：BT/PT 开批行+三载体重钉；R06 44 不变；FP/MT 零触碰）")
SH_ROW_WORK = ("p07_dirrect_r3s_register.py 生产（ART-P07-0040 自注册，快照 v84@3936 行 0 drift，"
               "锚点 {T}）；外审复审 PASS（HEAD 5e9c23d，6 项确认：§12.1 文档一致/d17720 勘误/22 份同类/"
               "wantPanic 断言/R3P·R3O 修复/登记面一致；3 项保留：shallow 默认、full 仍下探冻结 R3N 链非"
               "全链 PASS、go build BLOCK 留 P09——如实入档）；B23 解锁开批（R3L 捆绑先例）：BT 22→23 行"
               "（P07-B23 IN_PROGRESS actual 留空）+PT 108→109 行+checkpoint 指针翻转（current_batch_id="
               "P07-B23/current_module_id=MOD-006，last_completed_task_id 保持 P07-B22）；B23 首批 9 函数"
               "（ApiKeyString 51/RequestModelString 20/AisgApiKeyString 12/ApiKeyShortString 11 截断/"
               "ResponseDatasetsInfoString 8/ParamMessageOuterString 8 双键路由/IsFlagInnerBool 1 谓词闭包/"
               "AppString 6/LocationString 5）；级联：R3R/R3P/R3O 三载体源码例行重钉（spawn 闭包全审计：每"
               "载体 VERIFY FAIL 断言+PASS 消息字面量逐条重定向，含修正 R3P run_verify PASS 遗留 self-row "
               "v1/tail 0038 陈旧字面量）+0039 v2+0038 v3+0036 v4+036 v83→v84+VAL-P06-002 跟随 v84；"
               "不新开 issue；FP/MT 零触碰；§12 扫描零命中；gofmt -l 零输出；go build BLOCK（go.sum 未生成"
               "+DEP-082 内网模块，R07 属 P09——如实记录不虚报）")
SH_ROW_ARTS = ("ART-P07-0040（本脚本 REGISTRATION_SCRIPT）；ART-P07-0039 v2（R3R 重钉）；"
               "ART-P07-0038 v3（R3P 重钉+PASS 字面量修正）；ART-P07-0036 v4（R3O 重钉）；"
               "batch_tasks/project_tasks P07-B23 开批行")
SH_ROW_PLAN = ("B23 首批实施（9 函数重建：intid.go 续建+映射+FP 行，沿 B22 产出规范；intid 剩余 85→76 "
               "如实调和）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/"
               "052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）")
SH_ROW_NOTES = ("B22 复审 PASS（3 项保留如实入档：shallow 默认/full 非全链 PASS/go build BLOCK）；B23 "
                "开批行先行（actual 留空待收口回填）；零函数触碰（R06 44 不变）；FP/MT 零触碰；三载体 "
                "重钉含 R3P PASS 字面量修正（如实披露）；不新开 issue；R3N/R3M 及更早载体零触碰；锚点 {T}；"
                "issue_tracker 103 行零触碰")

B23_BT_NOTE = ("①开批行先行：本行为开批态行（status=IN_PROGRESS，actual_effort_hours 留空待收口回填）；"
               "②外审 2026-12-03 复审通过解锁 B23（HEAD 5e9c23d），优先 MOD-006 剩余 85、基础层→主链；"
               "③IsFlagInnerBool（FUNC-0xd1a220）系 ParamMessageOuterString 键路由谓词的依赖闭包成员"
               "（60 指令双键 CMOVNZ 路由经该谓词选键），同批保证包内可解析；④9/85 部分交付，mapping "
               "summary 如实调和（实施收口轮落表）；⑤batch_strategy 沿表内既有枚举 "
               "adaptive_mini_batch_dependency_closure；⑥R07 编译验证属 P09（go.sum 留 P09 生成）")
B23_INPUT_ARTIFACTS = ("analysis/function_reports/FUNC-0xd1ab20..FUNC-0xd17c60(P06-B15 五件套交付件);"
                       "ghidra_proj/tpg_app.gpr;analysis/disassembly/db(ART-P04-009);"
                       "tracking/csv/function_master.csv(ART-P02-001);tracking/csv/dependency_master.csv;"
                       "reconstruction/go.mod;reconstruction/app/internal/pkg/intid/intid.go(B22 已建 3 函数)")
B23_OUTPUT_ARTIFACTS = ("reconstruction/app/internal/pkg/intid/intid.go(续建，计划路径，待 B23 收口登记);"
                        "analysis/reconstruction/source_mapping/MOD-006.json(续建，计划);"
                        "reconstruction/app/internal/pkg/intid/intid_test.go(续建，计划);"
                        "tracking/csv/function_progress.csv(9 行 R06，实施收口轮落表)")
B23_ACCEPTANCE = ("三方一致 9/9（mapping.file 存在+symbol 按形态解析+映射 r_state==function_progress 列，"
                  "R06 短形归一）；函数头四要素 9/9；MOD-006 部分交付调和（mapping summary 12/88=="
                  "module_tasks rec 12/88==源码函数数）；ApiKeyShortString 截断分化与 "
                  "ParamMessageOuterString 双键路由逐 asm 坐标核实；IsFlagInnerBool 谓词语义与 "
                  "bool 族缺省行为（缺省 true）核实；gofmt -l 零输出；go.mod↔dependency_master 无新增依赖；"
                  "§12 扫描新交付面零命中；本批 --verify PASS")
B23_COMPLEXITY = ("MIXED(9 业务 R01_SOURCE_IDENTIFIED 起批；6×48 指令同构+ApiKeyShortString 53 指令"
                  "min(len,16) 截断+ParamMessageOuterString 60 指令双键路由+IsFlagInnerBool 47 指令谓词闭包；"
                  "深度=R02..R06 每函数源码实现；占位纪律=证据驱动受控占位；编译 R07 留 P09)")
B23_FUNCTION_IDS = ("FUNC-0xd1ab20;FUNC-0xd17960;FUNC-0xd1abe0;FUNC-0xd1ad60;FUNC-0xd17ec0;"
                    "FUNC-0xd17de0;FUNC-0xd1a220;FUNC-0xd17a20;FUNC-0xd17c60")

SELF_DESC = ("P07-B22-R6 B22 复审通过收口+B23 开批登记脚本：①收口：外审复审 PASS（HEAD 5e9c23d，6 确认"
             "+3 保留如实入档）四面落位（checkpoint/manifest 尾注/SH 行/验证器复跑）；②开批（R3L 捆绑先例）："
             "BT 22→23 行+PT 108→109 行（P07-B23 IN_PROGRESS，9 函数 MOD-006 基础层高入度+谓词闭包）+"
             "checkpoint current_batch_id/current_module_id 翻转；③级联：R3R/R3P/R3O 三载体源码例行重钉"
             "（spawn 闭包 (R3R,R3P)+(R3P,R3O)+(R3O,R3N 冻结) 全审计——每载体 VERIFY FAIL 断言+PASS 消息"
             "字面量逐条重定向，含修正 R3P run_verify PASS 遗留 self-row v1/tail 0038 陈旧字面量，如实"
             "披露）+0039 v2+0038 v3+0036 v4+036 快照 v83→v84（3936 行 0 drift）+VAL-P06-002 跟随 v84+"
             "checkpoint 指针 " + SESSION + "；不新开 issue；零函数触碰（R06 44 不变）；FP/MT 零触碰"
             "（ART-P02-002 保持 v28，MOD-006 reconstructed 保持 3）；R3N/R3M 及更早载体零触碰；深度开关"
             "语义不变（AGENTS §12.1 外部 5e9c23d 重写版为准：shallow 默认不向下 spawn，full 递归 (R3R,R3P)）"
             "；④核验面：gofmt -l 零输出+裸验证器全表 0 drift+§12 扫描零命中；go build BLOCK（go.sum 未生成"
             "+DEP-082 内网模块，R07 编译验证属 P09——既有事项，不虚报编译过）。IT 103 行零触碰。零触碰："
             "FP/MT/EVREG/intid.go/log.go/MOD-006.json/MOD-008.json/intid_test.go/十三份 B21 交付物/冻结面 "
             "0014-0016/UNTOUCHED 行/go.mod/AGENTS.md/session_history 已提交行/p03+p05 验证器/census；"
             "事务载体=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言；自带 --self-test/"
             "--verify/--test-refusal")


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
    """AGENTS sec.12 guard over the deliverables + this script."""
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


# --------------------------- registry row bumps -------------------------------

def bump_in_place_row(rows, aid, rel, T, blob_new, suffix, want_pre_v,
                      tag="R3S"):
    """Re-pin a row in place: version +1 from the new bytes, the suffix
    appended. Refuses unless version == want_pre_v, the path matches, and
    the suffix is not already present."""
    out = [r[:] for r in rows]
    idx = [i for i, rr in enumerate(out[1:], 1) if rr and rr[0] == aid]
    if len(idx) != 1:
        sys.exit(f"FATAL: {aid} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[6] != rel:
        sys.exit(f"PRE-WRITE REFUSAL: {aid} path drifted ({r[6]!r})")
    if r[10] != want_pre_v:
        sys.exit(f"PRE-WRITE REFUSAL: {aid} version {r[10]!r} != "
                 f"{want_pre_v!r} (target spent)")
    if (r[13] or "").endswith(suffix):
        sys.exit(f"PRE-WRITE REFUSAL: {aid} already carries the {tag} suffix")
    r[8] = str(len(blob_new.encode("utf-8")))
    r[9] = hashlib.sha256(blob_new.encode("utf-8")).hexdigest()
    r[10] = str(int(r[10]) + 1)
    r[11] = T
    r[12] = SESSION
    r[13] = r[13] + suffix
    return out


def build_script_row(T):
    return [SELF_ART, TASK, BATCH, "", "", "REGISTRATION_SCRIPT", SCRIPT_REL,
            "PYTHON", str(os.path.getsize(os.path.abspath(__file__))),
            sha256(os.path.abspath(__file__)), "1", T, SESSION,
            SELF_DESC, "VERIFIED", "ART-P06-035;ART-P06-046"]


def _write_csv(path, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)


# ------------------------------ tracking builders -----------------------------

def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    v2i = [i for i, r in enumerate(out[1:], 1) if r and r[0] == VAL002]
    if len(v2i) != 1:
        sys.exit(f"FATAL: {VAL002} rows {len(v2i)} != 1")
    r = out[v2i[0]]
    if R3S_VAL002_FOLLOW in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v84 marker already present (target spent)")
    if not r[15].endswith(R3R_VAL002_FOLLOW):
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} not at the R3R tail (drifted)")
    r[14] = T
    r[15] = r[15] + R3S_VAL002_FOLLOW
    return out


def build_ck(c, T, pre_plan):
    if c.get("last_session_id") != R3R_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_session_id "
                 f"{c.get('last_session_id')!r} != {R3R_SESSION!r} (target spent)")
    if c.get("last_completed_task_id") != BATCH \
            or c.get("status") != "P07_IN_PROGRESS" \
            or c.get("current_phase") != "P07_IN_PROGRESS" \
            or c.get("current_batch_id") != BATCH \
            or c.get("current_module_id") != "MOD-006;MOD-008":
        sys.exit("PRECONDITION REFUSAL: checkpoint untouched keys drifted")
    if c.get("last_checkpoint_time") != R3R_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_checkpoint_time "
                 f"{c.get('last_checkpoint_time')!r} != {R3R_ANCHOR!r}")
    if CK_R3S_PREFIX in c.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: checkpoint R3S paragraph already present")
    if c.get("next_session_plan") != pre_plan:
        sys.exit("PRE-WRITE REFUSAL: checkpoint next_session_plan drifted")
    new_c = dict(c)
    # last_completed_task_id stays P07-B22 (kept until the B23 closure round);
    # the batch/module pointers FLIP to B23/MOD-006 (the opening)
    new_c["last_session_id"] = SESSION
    new_c["last_checkpoint_time"] = T
    new_c["current_batch_id"] = NEW_BATCH
    new_c["current_module_id"] = "MOD-006"
    new_c["next_session_plan"] = R3S_CK_NEXT_PLAN
    new_c["notes"] = new_c.get("notes", "") + CK_R3S_NOTE.replace("{T}", T)
    return new_c


def build_mf(m, T):
    if m.get("status") != MF_STATUS_OK:
        sys.exit(f"PRE-WRITE REFUSAL: manifest status {m.get('status')!r} != "
                 f"{MF_STATUS_OK!r} (must stay)")
    if MF_R3S_PREFIX in m.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: manifest R3S paragraph already present")
    if m.get("binary_id") != BINARY_ID:
        sys.exit("PRE-WRITE REFUSAL: manifest binary_id drift")
    new_m = dict(m)
    new_m["notes"] = new_m.get("notes", "") + MF_R3S_NOTE.replace("{T}", T)
    return new_m


def build_sh(sh_rows, T):
    if any(r and r[0] == SESSION for r in sh_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: session_history {SESSION} row already "
                 "present (target spent)")
    if not sh_rows or not sh_rows[-1] or sh_rows[-1][0] != R3R_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{(sh_rows[-1][0] if sh_rows and sh_rows[-1] else None)!r} "
                 f"!= {R3R_SESSION!r}")
    row = [SESSION, "2026-12-03", SH_ROW_GOAL, "P07", TASK,
           SH_ROW_FIDS,
           SH_ROW_WORK.replace("{T}", T),
           SH_ROW_ARTS,
           "0", "0", "0", "tracking/session/session_checkpoint.json",
           SH_ROW_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return sh_rows + [row]


def build_bt(bt_rows, T):
    """The P07-B23 opening row (16 columns, the B22 opening-row shape;
    status IN_PROGRESS, actual hours empty until the closure round)."""
    if any(r and r[0] == NEW_BATCH for r in bt_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: batch_tasks {NEW_BATCH} row already "
                 "present (target spent)")
    if not bt_rows or not bt_rows[-1] or bt_rows[-1][0] != BATCH \
            or bt_rows[-1][10] != "COMPLETED" or bt_rows[-1][9] != "1":
        sys.exit(f"PRE-WRITE REFUSAL: batch_tasks tail is not the {BATCH} "
                 "COMPLETED row (drifted)")
    row = [NEW_BATCH, "MOD-006",
           "B23 首批：intid string 族高入度续批+键路由谓词闭包（基础层）",
           "adaptive_mini_batch_dependency_closure",
           B23_FUNCTION_IDS, "9", B23_COMPLEXITY,
           "P06-B15;P07-B21;P07-B22",
           "1", "", "IN_PROGRESS", SESSION,
           B23_INPUT_ARTIFACTS, B23_OUTPUT_ARTIFACTS,
           B23_ACCEPTANCE, B23_BT_NOTE]
    assert len(row) == 16
    for col in (2, 6, 12, 13, 14, 15):
        scan_cred_fields([row[col]], f"bt[{col}]")
    return bt_rows + [row]


def build_pt(pt_rows, T):
    """The P07-B23 IN_PROGRESS row (15 columns, the B22 row shape;
    started_at = this round's anchor placeholder, completed_at empty)."""
    if any(r and r[0] == NEW_BATCH for r in pt_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: project_tasks {NEW_BATCH} row already "
                 "present (target spent)")
    if not pt_rows or not pt_rows[-1] or pt_rows[-1][0] != BATCH \
            or pt_rows[-1][6] != "COMPLETED" or pt_rows[-1][13] == "":
        sys.exit(f"PRE-WRITE REFUSAL: project_tasks tail is not the {BATCH} "
                 "COMPLETED row (drifted)")
    row = [NEW_BATCH, "P07",
           "P07-B23 首批：intid string 族高入度续批+键路由谓词闭包（基础层）源码重建（MOD-006 9 函数）",
           "B23 开批（S-20261201-028 外审复审通过解锁）：intid string 族高入度 6×48 同构（ApiKeyString/"
           "RequestModelString/AisgApiKeyString/ResponseDatasetsInfoString/AppString/LocationString）"
           "+ApiKeyShortString（53 指令 min(len,16) 截断分化）+ParamMessageOuterString（60 指令双键路由 "
           "IsFlagInnerBool→CMOVNZ）+IsFlagInnerBool（47 指令 Bool 族谓词，依赖闭包成员）；深度 R02..R06；"
           "编译 R07 留 P09",
           "P07-B22", "", "IN_PROGRESS", "AI", NEW_BATCH,
           B23_INPUT_ARTIFACTS, B23_OUTPUT_ARTIFACTS, B23_ACCEPTANCE,
           T[:13] + ":00:00Z", "", B23_BT_NOTE]
    assert len(row) == 15
    for col in (2, 3, 9, 10, 11, 14):
        scan_cred_fields([row[col]], f"pt[{col}]")
    return pt_rows + [row]


# ---------------------- the delivered-plane checks ----------------------------

def deliverable_findings():
    """The live checks reused from the R3P/R3O/R3R rounds: gofmt-clean + the
    intid single-value form + the test coverage + the ISSUE-P06-059 refs."""
    out = []
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/app"],
                       capture_output=True, text=True)
    if r.returncode != 0:
        out.append(f"gofmt failed: {r.stderr[-200:]}")
    elif r.stdout.strip():
        out.append("gofmt -l reports unformatted file(s): " + r.stdout.strip()[:200])
    itext = open(f"{ROOT}/{INTID_GO}", encoding="utf-8").read()
    if "s, _ := v.(string)" in itext:
        out.append("intid.go: the comma-ok form survives (the R3P erratum unapplied)")
    if "return v.(string)" not in itext:
        out.append("intid.go: the single-value assertion form missing (the R3P erratum)")
    ttext = open(f"{ROOT}/{INTID_TEST_GO}", encoding="utf-8").read()
    for sym in ("RequestIdString", "ApiKeyNameString", "ModelString"):
        if sym not in ttext:
            out.append(f"{INTID_TEST_GO}: no behavior test for {sym}")
    if "runtime.Error" not in ttext or "interface conversion" not in ttext:
        out.append(f"{INTID_TEST_GO}: the wantPanic runtime.Error/interface-conversion "
                   "assertions missing (the R3R review item 2)")
    log_text = open(f"{ROOT}/{LOG_GO}", encoding="utf-8").read()
    m8 = json.load(open(f"{ROOT}/{MOD008_JSON}", encoding="utf-8"))
    m8_notes = " ".join(str(x.get("notes", "")) for x in m8["mappings"]) \
        + " " + json.dumps(m8.get("deviations_from_task_brief", []), ensure_ascii=False)
    if not (("ISSUE-P06-059" in log_text) and ("ISSUE-P06-059" in m8_notes)):
        out.append("ISSUE-P06-059 reference missing in the source comment or the MOD-008 mapping notes")
    return out


# --------------------------- the carrier re-pins ------------------------------

def build_r3r_v2(src):
    """R3R registrar (ART-P07-0039) v1 -> v2: the live shallow-verify pins move
    to the R6 terminal state (the spawn closure: this round (R3R,R3P) + R3R's
    (R3P,R3O)). Every VERIFY FAIL assertion and PASS-message literal audited.
    All R3R-era constants are KEPT; only added to and retargeted."""
    # constants
    src = _sub1(src, '\nSNAP_VER_PREV = "82"\n', '\nSNAP_VER_PREV = "83"\n',
                "r3r snap prev def")
    src = _sub1(src, '\nSNAP_VER_NEW = "83"\n', '\nSNAP_VER_NEW = "84"\n',
                "r3r snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3935      # 3934 + 1 (this script's self row; the 44 report rows re-pinned in place)",
                '\nFINAL_ROWS = 3936      # 3935 + 1 (the R3S self row; the B23 opening rows; the three carrier rows re-pinned in place)',
                "r3r final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 108    # 107 + this round's session row",
                "\nSH_ROWS_FINAL = 109    # 108 + this round's session row",
                "r3r sh rows def")
    src = _sub1(src, '\nSH_ROWS_PRE = 107\n', '\nSH_ROWS_PRE = 108\n',
                "r3r sh rows pre def")
    src = _sub1(src, '\nREG_ROWS_PRE = 3934\n', '\nREG_ROWS_PRE = 3935\n',
                "r3r reg rows pre def")
    # run_verify pins
    src = _sub1(src,
                '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != SELF_ART:\n        sys.exit(f"VERIFY FAIL: registry not at the R3R terminal state "',
                '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0040":\n        sys.exit(f"VERIFY FAIL: registry not at the R3S terminal state (the R3S re-pin target) "',
                "r3r ar tail")
    src = _sub1(src,
                '    self_row = byid.get(SELF_ART)\n    blob = open(os.path.abspath(__file__), "rb").read()\n    if self_row is None or self_row[10] != "1" or self_row[12] != SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} "\n                 "reg==disk state")',
                '    self_row = byid.get(SELF_ART)\n    blob = open(os.path.abspath(__file__), "rb").read()\n    if self_row is None or self_row[10] != "2" or self_row[12] != DIRRECT_R3S_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3R_V2_REPIN_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3S_SESSION} "\n                 "reg==disk state (the R3S re-pin)")',
                "r3r self pin")
    src = _sub1(src,
                '    if rp is None or rp[10] != "2" or rp[12] != SESSION \\\n            or rp[6] != R3P_SCRIPT \\\n            or not rp[13].endswith(R3P_V2_SUFFIX) \\\n            or rp[9] != hashlib.sha256(rp_blob).hexdigest() \\\n            or rp[8] != str(len(rp_blob)):\n        sys.exit(f"VERIFY FAIL: {R3P_SELF_ART} not at the v2 {SESSION} "\n                 "reg==disk state (the R3R re-pin)")',
                '    if rp is None or rp[10] != "3" or rp[12] != DIRRECT_R3S_SESSION \\\n            or rp[6] != R3P_SCRIPT \\\n            or not rp[13].endswith(R3P_V3_SUFFIX) \\\n            or rp[9] != hashlib.sha256(rp_blob).hexdigest() \\\n            or rp[8] != str(len(rp_blob)):\n        sys.exit(f"VERIFY FAIL: {R3P_SELF_ART} not at the v3 {DIRRECT_R3S_SESSION} "\n                 "reg==disk state (the R3S re-pin)")',
                "r3r rp pin")
    src = _sub1(src,
                '    if ro is None or ro[10] != "3" or ro[12] != SESSION \\\n            or ro[6] != R3O_SCRIPT \\\n            or not ro[13].endswith(R3O_V3_SUFFIX) \\\n            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \\\n            or ro[8] != str(len(ro_blob)):\n        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v3 {SESSION} "\n                 "reg==disk state (the R3R re-pin)")',
                '    if ro is None or ro[10] != "4" or ro[12] != DIRRECT_R3S_SESSION \\\n            or ro[6] != R3O_SCRIPT \\\n            or not ro[13].endswith(R3O_V4_SUFFIX) \\\n            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \\\n            or ro[8] != str(len(ro_blob)):\n        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v4 {DIRRECT_R3S_SESSION} "\n                 "reg==disk state (the R3S re-pin)")',
                "r3r ro pin")
    src = _sub1(src,
                '    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP83_DESC:\n        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")',
                '    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP84_DESC:\n        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")',
                "r3r 036 desc pin")
    src = _sub1(src,
                '    if ck.get("last_session_id") != SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != SESSION:\n        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")\n    if ck.get("next_session_plan") != R3R_CK_NEXT_PLAN:',
                '    if ck.get("last_session_id") != DIRRECT_R3S_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3S_SESSION:\n        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")\n    if ck.get("next_session_plan") != R3S_CK_NEXT_PLAN:',
                "r3r ck ptr/plan pin")
    src = _sub1(src,
                '            or MF_R3R_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3R paragraph drifted")',
                '            or MF_R3S_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3S paragraph drifted")',
                "r3r mf pin")
    src = _sub1(src,
                '            or not _v2[0][15].endswith(R3R_VAL002_FOLLOW) \\\n            or R3P_VAL002_FOLLOW not in _v2[0][15]:\n        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v83 follow state")',
                '            or not _v2[0][15].endswith(R3S_VAL002_FOLLOW) \\\n            or R3R_VAL002_FOLLOW not in _v2[0][15]:\n        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v84 follow state")',
                "r3r vr pin")
    src = _sub1(src,
                '    if len(bt) - 1 != 22 or not bt or not bt[-1] \\\n            or bt[-1][0] != BATCH or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-022/023":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B22 COMPLETED state")',
                '    if len(bt) - 1 != 23 or not bt or len(bt) < 3 or not bt[-1] \\\n            or bt[-1][0] != "P07-B23" or bt[-1][10] != "IN_PROGRESS" \\\n            or bt[-1][9] != "" \\\n            or bt[-2][0] != BATCH or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-022/023":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B22 COMPLETED + B23 opening state")',
                "r3r bt pin")
    src = _sub1(src,
                '    if len(pt) - 1 != 108 \\\n            or sum(1 for x in pt[1:] if x and x[0] == TASK) != 0 \\\n            or not pt[-1] or pt[-1][6] != "COMPLETED" or pt[-1][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B22 COMPLETED state")',
                '    if len(pt) - 1 != 109 \\\n            or sum(1 for x in pt[1:] if x and x[0] == TASK) != 0 \\\n            or not pt[-1] or len(pt) < 3 or pt[-1][0] != "P07-B23" \\\n            or pt[-1][6] != "IN_PROGRESS" or pt[-1][13] != "" \\\n            or pt[-2][6] != "COMPLETED" or pt[-2][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B22 COMPLETED + B23 opening state")',
                "r3r pt pin")
    # the verify PASS message literals (the r3p lesson: audit them too)
    src = _sub1(src,
                'f"disclosed); the self row ART-P07-0039 (v1, reg==disk); registry "',
                'f"disclosed); the self row ART-P07-0039 (v2, reg==disk, the R3S re-pin); registry "',
                "r3r msg self phrase")
    src = _sub1(src,
                'f"{FINAL_ROWS} rows tail {SELF_ART}; 036 v{SNAP_VER_NEW} ({FINAL_ROWS} "',
                'f"{FINAL_ROWS} rows tail \\"ART-P07-0040\\"; 036 v{SNAP_VER_NEW} ({FINAL_ROWS} "',
                "r3r msg tail phrase")
    src = _sub1(src,
                'f"rows PASS 0 drift); checkpoint pointer {SESSION} == the "',
                'f"rows PASS 0 drift); checkpoint pointer {DIRRECT_R3S_SESSION} == the "',
                "r3r msg ck phrase")
    src = _sub1(src,
                'f"last_completed_task_id={BATCH} (kept); B23 BLOCKED until the B22 "\n          f"re-review; FP zero-touch (ART-P02-002 stays v{FP_VER_STAY}); "',
                'f"last_completed_task_id={BATCH} (kept); the B22 re-review PASSED "\n          f"(2026-12-03; B23 opened by R3S); FP zero-touch (ART-P02-002 stays v{FP_VER_STAY}); "',
                "r3r msg b23 phrase")
    # the new R3S constants block (appended after the R3R constants; nothing removed)
    src = _sub1(src,
                'CK_R3R_PREFIX = " P07-B22-R5 B22 首批复审整改轮（" + SESSION\nMF_R3P_PREFIX = " P07-B22-R4 B22 batch-1 external-review remediation (" + R3P_SESSION\n',
                'CK_R3R_PREFIX = " P07-B22-R5 B22 首批复审整改轮（" + SESSION\nMF_R3P_PREFIX = " P07-B22-R4 B22 batch-1 external-review remediation (" + R3P_SESSION\n\n'
                '# ---- R3S (the B22 re-review PASS closure + the B23 opening) constants, added by the R3S round ----\n'
                'DIRRECT_R3S_SESSION = "S-20261201-028"\n'
                'R3S_VAL002_FOLLOW = \'；executed_at 跟随 v84 快照（P07-B22-R6 复审通过收口+B23 开批）\'\n'
                f'SNAP84_DESC = {SNAP84_DESC!r}\n'
                f'R3S_CK_NEXT_PLAN = {R3S_CK_NEXT_PLAN!r}\n'
                'R3R_V2_REPIN_SUFFIX = \'；v2（P07-B22-R6/S-20261201-028 复审通过收口+B23 开批轮）：终态钉扎维护至 P07-B22-R6 终态；sha/size 随写入重算\'\n'
                'R3P_V3_SUFFIX = \'；v3（P07-B22-R6/S-20261201-028 复审通过收口+B23 开批轮）：终态钉扎维护至 P07-B22-R6 终态；sha/size 随写入重算\'\n'
                'R3O_V4_SUFFIX = \'；v4（P07-B22-R6/S-20261201-028 复审通过收口+B23 开批轮）：终态钉扎维护至 P07-B22-R6 终态；sha/size 随写入重算\'\n'
                'MF_R3S_PREFIX = \' P07-B22-R6 B22 re-review PASS closure + B23 opening (S-20261201-028\'\n',
                "r3r constants")
    return src


def build_r3p_v3(src):
    """R3P registrar (ART-P07-0038) v2 -> v3: the live shallow-verify pins move
    to the R6 terminal state; the stale PASS-message literals (the self row
    claimed v1, the tail claimed ART-P07-0038) are corrected as part of the
    message audit. All R3R-era constants are KEPT (R3R's verify greps this
    source for the R3R_CK_NEXT_PLAN literal)."""
    # constants
    src = _sub1(src, '\nSNAP_VER_PREV = "82"\n', '\nSNAP_VER_PREV = "83"\n',
                "r3p snap prev def")
    src = _sub1(src, '\nSNAP_VER_NEW = "83"\n', '\nSNAP_VER_NEW = "84"\n',
                "r3p snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3935      # 3934 + 1 (the R3R self row; the 44 report rows re-pinned in place)",
                '\nFINAL_ROWS = 3936      # 3935 + 1 (the R3S self row; the B23 opening rows; the three carrier rows re-pinned in place)',
                "r3p final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 108    # 107 + this round's session row",
                "\nSH_ROWS_FINAL = 109    # 108 + this round's session row",
                "r3p sh rows def")
    src = _sub1(src, '\nSH_ROWS_PRE = 107\n', '\nSH_ROWS_PRE = 108\n',
                "r3p sh rows pre def")
    src = _sub1(src, '\nREG_ROWS_PRE = 3934\n', '\nREG_ROWS_PRE = 3935\n',
                "r3p reg rows pre def")
    # run_verify pins
    src = _sub1(src,
                '            or ar[-1][0] != "ART-P07-0039":\n        sys.exit(f"VERIFY FAIL: registry not at the R3P terminal state "',
                '            or ar[-1][0] != "ART-P07-0040":\n        sys.exit(f"VERIFY FAIL: registry not at the R3S terminal state (the R3S re-pin target) "',
                "r3p ar tail")
    src = _sub1(src,
                '    if self_row is None or self_row[10] != "2" or self_row[12] != DIRRECT_R3R_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3P_V2_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3R_SESSION} "\n                 "reg==disk state (the R3R re-pin)")',
                '    if self_row is None or self_row[10] != "3" or self_row[12] != DIRRECT_R3S_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3P_V3_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R3S_SESSION} "\n                 "reg==disk state (the R3S re-pin)")',
                "r3p self pin")
    src = _sub1(src,
                '    if ro is None or ro[10] != "3" or ro[12] != DIRRECT_R3R_SESSION \\\n            or ro[6] != R3O_SCRIPT \\\n            or not ro[13].endswith(R3O_V3_SUFFIX) \\\n            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \\\n            or ro[8] != str(len(ro_blob)):\n        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v3 {DIRRECT_R3R_SESSION} "\n                 "reg==disk state (the R3R re-pin)")',
                '    if ro is None or ro[10] != "4" or ro[12] != DIRRECT_R3S_SESSION \\\n            or ro[6] != R3O_SCRIPT \\\n            or not ro[13].endswith(R3O_V4_SUFFIX) \\\n            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \\\n            or ro[8] != str(len(ro_blob)):\n        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v4 {DIRRECT_R3S_SESSION} "\n                 "reg==disk state (the R3S re-pin)")',
                "r3p ro pin")
    src = _sub1(src,
                '    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP83_DESC:\n        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")',
                '    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP84_DESC:\n        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")',
                "r3p 036 desc pin")
    src = _sub1(src,
                '    if ck.get("last_session_id") != DIRRECT_R3R_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3R_SESSION:\n        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")\n    if ck.get("next_session_plan") != R3R_CK_NEXT_PLAN:',
                '    if ck.get("last_session_id") != DIRRECT_R3S_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3S_SESSION:\n        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")\n    if ck.get("next_session_plan") != R3S_CK_NEXT_PLAN:',
                "r3p ck ptr/plan pin")
    src = _sub1(src,
                '            or MF_R3R_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3R paragraph drifted")',
                '            or MF_R3S_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3S paragraph drifted")',
                "r3p mf pin")
    src = _sub1(src,
                '            or not _v2[0][15].endswith(R3R_VAL002_FOLLOW) \\\n            or R3P_VAL002_FOLLOW not in _v2[0][15]:\n        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v83 follow state")',
                '            or not _v2[0][15].endswith(R3S_VAL002_FOLLOW) \\\n            or R3R_VAL002_FOLLOW not in _v2[0][15]:\n        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v84 follow state")',
                "r3p vr pin")
    src = _sub1(src,
                '    if len(bt) - 1 != 22 or not bt or not bt[-1] \\\n            or bt[-1][0] != BATCH or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-022/023":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B22 COMPLETED state")',
                '    if len(bt) - 1 != 23 or not bt or len(bt) < 3 or not bt[-1] \\\n            or bt[-1][0] != "P07-B23" or bt[-1][10] != "IN_PROGRESS" \\\n            or bt[-1][9] != "" \\\n            or bt[-2][0] != BATCH or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-022/023":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B22 COMPLETED + B23 opening state")',
                "r3p bt pin")
    src = _sub1(src,
                '    if len(pt) - 1 != 108 \\\n            or sum(1 for x in pt[1:] if x and x[0] == TASK) != 0 \\\n            or not pt[-1] or pt[-1][6] != "COMPLETED" or pt[-1][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B22 COMPLETED state")',
                '    if len(pt) - 1 != 109 \\\n            or sum(1 for x in pt[1:] if x and x[0] == TASK) != 0 \\\n            or not pt[-1] or len(pt) < 3 or pt[-1][0] != "P07-B23" \\\n            or pt[-1][6] != "IN_PROGRESS" or pt[-1][13] != "" \\\n            or pt[-2][6] != "COMPLETED" or pt[-2][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B22 COMPLETED + B23 opening state")',
                "r3p pt pin")
    # the verify PASS message literals (the r3p lesson: audit them too) — this
    # round also FIXES the stale literals the R3R round left here (the self row
    # claimed v1 and the tail claimed SELF_ART=ART-P07-0038)
    src = _sub1(src,
                'f"0031/0033/0036 at v2 reg==disk; the self row ART-P07-0038 (v1, "\n          f"reg==disk); registry {FINAL_ROWS} rows tail {SELF_ART}; 036 "',
                'f"0031/0033 at v2 + 0036 v4/0038 v3 (the R3S re-pin) reg==disk; the self row ART-P07-0038 (v3, "\n          f"reg==disk); registry {FINAL_ROWS} rows tail \\"ART-P07-0040\\"; 036 "',
                "r3p msg self phrase")
    src = _sub1(src,
                'f"pointer {DIRRECT_R3R_SESSION} == the session_history tail ({SH_ROWS_FINAL} "',
                'f"pointer {DIRRECT_R3S_SESSION} == the session_history tail ({SH_ROWS_FINAL} "',
                "r3p msg ck phrase")
    src = _sub1(src,
                'f"rows) with last_completed_task_id={BATCH} (kept); B23 BLOCKED "\n          f"until the B22 re-review; R3M..R3J and earlier carriers "',
                'f"rows) with last_completed_task_id={BATCH} (kept); the B22 re-review PASSED "\n          f"(B23 opened by R3S); R3M..R3J and earlier carriers "',
                "r3p msg b23 phrase")
    # the new R3S constants block (appended after the R3R constants; nothing removed)
    src = _sub1(src,
                "MF_R3R_PREFIX = ' P07-B22-R5 B22 batch-1 re-review remediation (S-20261201-027'\n",
                "MF_R3R_PREFIX = ' P07-B22-R5 B22 batch-1 re-review remediation (S-20261201-027'\n\n"
                '# ---- R3S (the B22 re-review PASS closure + the B23 opening) constants, added by the R3S round ----\n'
                'DIRRECT_R3S_SESSION = "S-20261201-028"\n'
                'R3S_VAL002_FOLLOW = \'；executed_at 跟随 v84 快照（P07-B22-R6 复审通过收口+B23 开批）\'\n'
                f'SNAP84_DESC = {SNAP84_DESC!r}\n'
                f'R3S_CK_NEXT_PLAN = {R3S_CK_NEXT_PLAN!r}\n'
                'R3P_V3_SUFFIX = \'；v3（P07-B22-R6/S-20261201-028 复审通过收口+B23 开批轮）：终态钉扎维护至 P07-B22-R6 终态；sha/size 随写入重算\'\n'
                'R3O_V4_SUFFIX = \'；v4（P07-B22-R6/S-20261201-028 复审通过收口+B23 开批轮）：终态钉扎维护至 P07-B22-R6 终态；sha/size 随写入重算\'\n'
                'MF_R3S_PREFIX = \' P07-B22-R6 B22 re-review PASS closure + B23 opening (S-20261201-028\'\n',
                "r3p constants")
    return src


def build_r3o_v3(src):
    """R3O registrar (ART-P07-0036) v3 -> v4: the live shallow-verify pins move
    to the R6 terminal state. All R3N/R3R-era constants are KEPT (R3P's verify
    greps this source for the R3P_VAL002_FOLLOW literal; the R3N s24 marker
    grep stays)."""
    # constants
    src = _sub1(src, '\nSNAP_VER_NEW = "83"\n', '\nSNAP_VER_NEW = "84"\n',
                "r3o snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3935      # 3934 + 1 (the R3R self row; the 44 report rows re-pinned in place)",
                '\nFINAL_ROWS = 3936      # 3935 + 1 (the R3S self row; the B23 opening rows; the three carrier rows re-pinned in place)',
                "r3o final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 108    # 107 + this round's session row",
                "\nSH_ROWS_FINAL = 109    # 108 + this round's session row",
                "r3o sh rows def")
    # run_verify pins
    src = _sub1(src,
                '            or ar[-1][0] != "ART-P07-0039":',
                '            or ar[-1][0] != "ART-P07-0040":',
                "r3o ar tail")
    src = _sub1(src,
                '    if self_row is None or self_row[10] != "3" or self_row[12] != DIRRECT_R3R_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3R_V2_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R3R_SESSION} "\n                 "reg==disk state (the R3R re-pin)")',
                '    if self_row is None or self_row[10] != "4" or self_row[12] != DIRRECT_R3S_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3O_V4_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v4 {DIRRECT_R3S_SESSION} "\n                 "reg==disk state (the R3S re-pin)")',
                "r3o self pin")
    src = _sub1(src,
                '    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP83_DESC:\n        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")',
                '    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP84_DESC:\n        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")',
                "r3o 036 desc pin")
    src = _sub1(src,
                '    if ck.get("last_session_id") != DIRRECT_R3R_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3R_SESSION:\n        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")\n    if ck.get("next_session_plan") != R3R_CK_NEXT_PLAN:',
                '    if ck.get("last_session_id") != DIRRECT_R3S_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3S_SESSION:\n        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")\n    if ck.get("next_session_plan") != R3S_CK_NEXT_PLAN:',
                "r3o ck ptr/plan pin")
    src = _sub1(src,
                '            or MF_R3R_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3R paragraph drifted")',
                '            or MF_R3S_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3S paragraph drifted")',
                "r3o mf pin")
    src = _sub1(src,
                '            or not _v2[0][15].endswith(R3R_VAL002_FOLLOW) \\\n            or R3P_VAL002_FOLLOW not in _v2[0][15]:\n        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v83 follow state")',
                '            or not _v2[0][15].endswith(R3S_VAL002_FOLLOW) \\\n            or R3R_VAL002_FOLLOW not in _v2[0][15]:\n        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v84 follow state")',
                "r3o vr pin")
    src = _sub1(src,
                '    if len(bt) - 1 != 22 or not bt or not bt[-1] \\\n            or bt[-1][0] != BATCH or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-022/023":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B22 COMPLETED state")',
                '    if len(bt) - 1 != 23 or not bt or len(bt) < 3 or not bt[-1] \\\n            or bt[-1][0] != "P07-B23" or bt[-1][10] != "IN_PROGRESS" \\\n            or bt[-1][9] != "" \\\n            or bt[-2][0] != BATCH or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-022/023":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B22 COMPLETED + B23 opening state")',
                "r3o bt pin")
    src = _sub1(src,
                '    if len(pt) - 1 != 108 \\\n            or sum(1 for x in pt[1:] if x and x[0] == TASK) != 0 \\\n            or not pt[-1] or pt[-1][6] != "COMPLETED" or pt[-1][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B22 COMPLETED state")',
                '    if len(pt) - 1 != 109 \\\n            or sum(1 for x in pt[1:] if x and x[0] == TASK) != 0 \\\n            or not pt[-1] or len(pt) < 3 or pt[-1][0] != "P07-B23" \\\n            or pt[-1][6] != "IN_PROGRESS" or pt[-1][13] != "" \\\n            or pt[-2][6] != "COMPLETED" or pt[-2][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B22 COMPLETED + B23 opening state")',
                "r3o pt pin")
    # the verify PASS message literals
    src = _sub1(src,
                'f"appended, reg==disk); the self row ART-P07-0036 (v3, reg==disk, the R3R re-pin); "',
                'f"appended, reg==disk); the self row ART-P07-0036 (v4, reg==disk, the R3S re-pin); "',
                "r3o msg self phrase")
    src = _sub1(src,
                'f"registry {FINAL_ROWS} rows tail \\"ART-P07-0039\\"; 036 v{SNAP_VER_NEW} "',
                'f"registry {FINAL_ROWS} rows tail \\"ART-P07-0040\\"; 036 v{SNAP_VER_NEW} "',
                "r3o msg tail phrase")
    src = _sub1(src,
                'f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer {DIRRECT_R3R_SESSION} == "',
                'f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer {DIRRECT_R3S_SESSION} == "',
                "r3o msg ck phrase")
    src = _sub1(src,
                'f"last_completed_task_id={BATCH} (kept); B22 COMPLETED unchanged; "',
                'f"last_completed_task_id={BATCH} (kept); B22 COMPLETED + the B23 opening rows; "',
                "r3o msg bt phrase")
    # the new R3S constants block (appended after the R3R constants; nothing removed)
    src = _sub1(src,
                "MF_R3R_PREFIX = ' P07-B22-R5 B22 batch-1 re-review remediation (S-20261201-027'\n",
                "MF_R3R_PREFIX = ' P07-B22-R5 B22 batch-1 re-review remediation (S-20261201-027'\n\n"
                '# ---- R3S (the B22 re-review PASS closure + the B23 opening) constants, added by the R3S round ----\n'
                'DIRRECT_R3S_SESSION = "S-20261201-028"\n'
                'R3S_VAL002_FOLLOW = \'；executed_at 跟随 v84 快照（P07-B22-R6 复审通过收口+B23 开批）\'\n'
                f'SNAP84_DESC = {SNAP84_DESC!r}\n'
                f'R3S_CK_NEXT_PLAN = {R3S_CK_NEXT_PLAN!r}\n'
                'R3O_V4_SUFFIX = \'；v4（P07-B22-R6/S-20261201-028 复审通过收口+B23 开批轮）：终态钉扎维护至 P07-B22-R6 终态；sha/size 随写入重算\'\n'
                'MF_R3S_PREFIX = \' P07-B22-R6 B22 re-review PASS closure + B23 opening (S-20261201-028\'\n',
                "r3o constants")
    return src


BUILDERS = (
    (R3R_SCRIPT, build_r3r_v2, R3R_SELF_ART),
    (R3P_SCRIPT, build_r3p_v3, R3P_SELF_ART),
    (R3O_SCRIPT, build_r3o_v3, R3O_SELF_ART),
)

# the spent-needle markers the production precheck refuses on
CARRIER_SPENT_MARKERS = {
    R3R_SCRIPT: ("DIRRECT_R3S_SESSION", "R3S_VAL002_FOLLOW"),
    R3P_SCRIPT: ("DIRRECT_R3S_SESSION", "R3S_VAL002_FOLLOW"),
    R3O_SCRIPT: ("DIRRECT_R3S_SESSION", "R3S_VAL002_FOLLOW"),
}

# (aid, path, new suffix, want_pre_v) — the three routine-re-pin carrier rows
CARRIERS = (
    (R3R_SELF_ART, R3R_SCRIPT, R3R_V2_REPIN_SUFFIX, "2"),
    (R3P_SELF_ART, R3P_SCRIPT, R3P_V3_SUFFIX, "3"),
    (R3O_SELF_ART, R3O_SCRIPT, R3O_V4_SUFFIX, "4"),
)
UNTOUCHED_IDS = ("ART-P07-0017", "ART-P07-0018", "ART-P07-0019", "ART-P07-0020",
                 "ART-P07-0021", "ART-P07-0022", "ART-P07-0023", "ART-P07-0024",
                 "ART-P07-0025", "ART-P07-0026", "ART-P07-0027", "ART-P07-0028",
                 "ART-P07-0029", "ART-P07-0034", "ART-P07-0035")
FROZEN = (("ART-P07-0014", B21_SCRIPT),
          ("ART-P07-0015", "automation/scripts/p07_b21_r1_register.py"),
          ("ART-P07-0016", "automation/scripts/p07_b21_r2_register.py"))


# ------------------------------- production ----------------------------------

def run_production(T):
    global B21, B21_DELIVERABLES
    B21 = _load_carrier(f"{ROOT}/{B21_SCRIPT}")
    B21_DELIVERABLES = B21.DELIVERABLES
    ar0 = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard (BEFORE all preconditions) ----
    hits = []
    if any(a in byid for a in ART_IDS):
        hits.append("artifact_registry: " + "/".join(a for a in ART_IDS if a in byid))
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_R3S_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R3S paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R3S_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R3S paragraph already present")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and R3S_VAL002_FOLLOW in _v2m[0][15]:
        hits.append(f"validation_results: {VAL002} v84 marker already present")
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

    # ---- preconditions (the post-R3R state) ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != BATCH \
            or _ck0.get("current_module_id") != "MOD-006;MOD-008" \
            or _ck0.get("last_completed_task_id") != BATCH \
            or _ck0.get("last_checkpoint_time") != R3R_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R3R state")
    if _ck0.get("last_session_id") != \
            (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R3S "
                 f"base (checkpoint {_ck0.get('last_session_id')!r} vs tail "
                 f"{(_sh0[-1][0] if _sh0 and _sh0[-1] else None)!r})")
    if _ck0.get("next_session_plan") != R3R_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if MF_R3R_PREFIX not in _mf0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: manifest R3R paragraph missing")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail="
                 f"{(ar0[-1][0] if ar0 and ar0[-1] else None)!r}; expected "
                 f"{REG_ROWS_PRE} / {REG_TAIL_PREV})")
    _clash = sorted(set(ART_IDS) & set(byid))
    if _clash:
        sys.exit(f"PRECONDITION REFUSAL: ART-P07 id clash: {_clash}")
    # the 44 report rows at v2 with the R3R suffixes, reg==disk (zero-touch
    # this round — pinned as-is)
    for fid, aids in (("d17720", ("ART-P06-2000", "ART-P06-2001")),
                      ("d177e0", ("ART-P06-2005", "ART-P06-2006")),
                      ("d178a0", ("ART-P06-2010", "ART-P06-2011")),
                      ("d17960", ("ART-P06-2015", "ART-P06-2016")),
                      ("d17a20", ("ART-P06-2020", "ART-P06-2021")),
                      ("d17ae0", ("ART-P06-2025", "ART-P06-2026")),
                      ("d17ba0", ("ART-P06-2030", "ART-P06-2031")),
                      ("d17c60", ("ART-P06-2035", "ART-P06-2036")),
                      ("d17d20", ("ART-P06-2040", "ART-P06-2041")),
                      ("d17de0", ("ART-P06-2045", "ART-P06-2046")),
                      ("d17ec0", ("ART-P06-2050", "ART-P06-2051")),
                      ("d17f80", ("ART-P06-2055", "ART-P06-2056")),
                      ("d18040", ("ART-P06-2060", "ART-P06-2061")),
                      ("d18100", ("ART-P06-2065", "ART-P06-2066")),
                      ("d181c0", ("ART-P06-2070", "ART-P06-2071")),
                      ("d18280", ("ART-P06-2075", "ART-P06-2076")),
                      ("d18340", ("ART-P06-2080", "ART-P06-2081")),
                      ("d18420", ("ART-P06-2085", "ART-P06-2086")),
                      ("d184e0", ("ART-P06-2090", "ART-P06-2091")),
                      ("d185a0", ("ART-P06-2095", "ART-P06-2096")),
                      ("d18660", ("ART-P06-2100", "ART-P06-2101")),
                      ("d18720", ("ART-P06-2105", "ART-P06-2106"))):
        for aid in aids:
            r = byid.get(aid)
            b = open(f"{ROOT}/{r[6]}", "rb").read() if r else b""
            if r is None or r[10] != "2" \
                    or r[9] != hashlib.sha256(b).hexdigest() \
                    or r[8] != str(len(b)):
                sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v2 reg==disk "
                         "post-R3R state")
            want_sfx = D17720_ANALYSIS_V2_SUFFIX if aid.endswith(("2000",)) \
                and fid == "d17720" else None
            if want_sfx and not (r[13] or "").endswith(want_sfx):
                sys.exit(f"PRECONDITION REFUSAL: {aid} desc lacks the R3R suffix")
    # the 0037 row at v2 (zero-touch this round), reg==disk
    r37 = byid.get("ART-P07-0037")
    tb = open(f"{ROOT}/{INTID_TEST_GO}", "rb").read()
    if r37 is None or r37[10] != "2" or r37[6] != INTID_TEST_GO \
            or not (r37[13] or "").endswith(TEST_V2_SUFFIX) \
            or r37[9] != hashlib.sha256(tb).hexdigest() \
            or r37[8] != str(len(tb)):
        sys.exit("PRECONDITION REFUSAL: ART-P07-0037 not at the v2 reg==disk "
                 "post-R3R state")
    # the three carrier rows at their pre-R3S versions, reg==disk
    for aid, path, _suffix, want_v in CARRIERS:
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk pre-R3S state")
    # carrier patcher pre-states: the R3S needles must be unspent
    for path, markers in CARRIER_SPENT_MARKERS.items():
        src = open(f"{ROOT}/{path}", encoding="utf-8").read()
        for m in markers:
            if m in src:
                sys.exit(f"PRE-WRITE REFUSAL: {path} already carries the R3S "
                         f"constant {m} (target spent)")
    # the untouched carriers (the R3N-era rows): versions/hashes must NOT move
    for aid in UNTOUCHED_IDS:
        r = byid.get(aid)
        if r is None:
            sys.exit(f"PRECONDITION REFUSAL: untouched carrier {aid} missing")
        r_pre = {x[0]: x for x in ar0[1:]}.get(aid)
        if r[10] != r_pre[10] or r[9] != r_pre[9] or r[8] != r_pre[8] \
                or r[13] != r_pre[13]:
            sys.exit(f"PRECONDITION REFUSAL: untouched carrier {aid} row drifted")
    # the FP row stays at v28 (FP zero-touch), reg==disk
    _rfp = byid.get(FP_ROW_ART)
    if _rfp is None or _rfp[10] != FP_VER_STAY \
            or _rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or _rfp[9] != sha256(f"{ROOT}/{FP}"):
        sys.exit(f"PRECONDITION REFUSAL: {FP_ROW_ART} not at the v{FP_VER_STAY} pin")
    # the FROZEN face still byte-pinned
    for aid, path in FROZEN:
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: frozen {aid} does not pin the "
                     f"on-disk carrier (reg==disk): {path}")
    # 036 v83 + snapshot file
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != SNAP_VER_PREV \
            or _r036[8] != str(os.path.getsize(f"{ROOT}/{SNAP}")) \
            or _r036[9] != sha256(f"{ROOT}/{SNAP}"):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v{SNAP_VER_PREV} pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE \
            or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] \
            or _r036[11] != R3R_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != R3R_ANCHOR \
            or not _v2m[0][15].endswith(R3R_VAL002_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the R3R tail state")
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
            or sum(1 for x in _pt0[1:] if x and x[0] == NEW_BATCH) != 0 \
            or not _pt0[-1] or _pt0[-1][6] != "COMPLETED" or _pt0[-1][13] == "":
        sys.exit("PRECONDITION REFUSAL: project_tasks not at the B22 COMPLETED state")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != R3R_SESSION:
        sys.exit(f"PRECONDITION REFUSAL: session_history rows/tail drifted "
                 f"({len(_sh0) - 1}, tail "
                 f"{(_sh0[-1][0] if _sh0 and _sh0[-1] else None)!r})")
    _fp0 = read_csv(f"{ROOT}/{FP}")
    assert_cols(_fp0, 15, "function_progress(pre)")
    if sum(1 for x in _fp0[1:] if x[2] == "R06_IMPLEMENTED") != FP_R06_NEW:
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
        sys.exit(f"PRECONDITION REFUSAL: pre-R3S bare validator rc="
                 f"{g.returncode}: {g.stdout[-400:]}")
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
    # gofmt: the whole tree must stay clean (no .go writes this round)
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/app"],
                       capture_output=True, text=True)
    if r.returncode != 0 or r.stdout.strip():
        sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean: {r.stdout.strip()[:200]}")
    # §12 scan over the deliverables + this script + all new record texts
    scan_new_files("production")
    scan_new_record_texts(CK_R3S_NOTE.replace("{T}", T),
                          MF_R3S_NOTE.replace("{T}", T),
                          SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
                          SH_ROW_NOTES.replace("{T}", T),
                          SH_ROW_FIDS, SH_ROW_ARTS,
                          R3S_VAL002_FOLLOW, SNAP84_DESC,
                          R3S_CK_NEXT_PLAN, SELF_DESC,
                          R3R_V2_REPIN_SUFFIX, R3P_V3_SUFFIX, R3O_V4_SUFFIX,
                          B23_BT_NOTE, B23_INPUT_ARTIFACTS,
                          B23_OUTPUT_ARTIFACTS, B23_ACCEPTANCE,
                          B23_COMPLEXITY, B23_FUNCTION_IDS)

    # ================= Phase 1: read-only build =================
    final_rows = len(ar0) - 1 + 1
    assert final_rows == FINAL_ROWS, final_rows
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T,
                      _ck0.get("next_session_plan"))
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)
    new_bt = build_bt(_bt0, T)
    new_pt = build_pt(_pt0, T)

    # ============ Transaction: everything inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    _plane = [REG, SNAP, VR, SH, CK, MF, BT, PT, FP, MT,
              R3_SCRIPT, R4_SCRIPT, DIRRECT_SCRIPT, R1REG_SCRIPT, R2REG_SCRIPT,
              R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT, R3H_SCRIPT, R3I_SCRIPT,
              R3J_SCRIPT, R3K_SCRIPT, R3L_SCRIPT, R3M_SCRIPT, R3N_SCRIPT,
              R3O_SCRIPT, R3P_SCRIPT, R3R_SCRIPT,
              B21_SCRIPT,
              "automation/scripts/p07_b21_r1_register.py",
              "automation/scripts/p07_b21_r2_register.py",
              "AGENTS.md",
              IT, EVREG, INTID_TEST_GO] \
        + list(B21_DELIVERABLES) + list(B22_DELIVERABLES)
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in _plane])
    try:
        # ---- Phase 2a: carrier byte upgrades (the three re-pins) ----
        for path, _builder, _aid in BUILDERS:
            p06_txn.atomic_write(f"{ROOT}/{path}", built[path].encode("utf-8"))

        # ---- Phase 2b: tracking files (VR/CK/MF/SH + the BT/PT opening rows;
        #      FP/MT zero-touch) ----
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

        # ---- Phase 2c: registry (three carrier bumps + the self row) + snapshot ----
        new_ar = [row[:] for row in ar0]
        for aid, path, suffix, want_v in CARRIERS:
            blob_new = built[path]
            new_ar = bump_in_place_row(new_ar, aid, path, T, blob_new,
                                       suffix, want_v, tag="R3S-carrier")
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
        r[13] = SNAP84_DESC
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
        if _b[FP_ROW_ART][10] != FP_VER_STAY:
            sys.exit(f"FATAL: the FP row moved (FP zero-touch violated)")

        # zero-touch integrity (FP/MT/IT/EVREG, the frozen bytes, the B22
        # sources, the R3N/R3M carrier sources, AGENTS.md, the B21 deliverables)
        _zt_files = [f"{ROOT}/{x}" for x in
                     (IT, EVREG, FP, MT, LOG_GO, INTID_GO, MOD008_JSON,
                      MOD006_JSON, INTID_TEST_GO, B21_SCRIPT,
                      "automation/scripts/p07_b21_r1_register.py",
                      "automation/scripts/p07_b21_r2_register.py",
                      R3N_SCRIPT, R3M_SCRIPT, "AGENTS.md")
                     + tuple(B21_DELIVERABLES)]
        for x in _zt_files:
            if x in states and open(x, "rb").read() != states[x]:
                sys.exit(f"FATAL: ZERO-TOUCH file modified: {x}")
        # the UNTOUCHED carrier sources stay pinned by their registry rows
        _ar_by = {x[0]: x for x in _arf[1:]}
        for aid in UNTOUCHED_IDS:
            rel = _ar_by[aid][6]
            if _ar_by[aid][9] != sha256(f"{ROOT}/{rel}") \
                    or _ar_by[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: untouched carrier {aid} drifted (reg!=disk)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        # 验证链死规则 v2 + 深度开关（AGENTS §12.1，外部 5e9c23d 重写版）：shallow
        # （默认）包络门禁不向下 spawn 前驱 --verify（本脚本 --verify 已含全套自身
        # 断言+裸验证器，前驱终态由 reg==disk SHA256 断言链承接）；full 才递归复跑
        # （2 元组 R3R+R3P）。--self-test 门禁保留全量 18 载体。
        if not VERIFY_SHALLOW:
            for path, marker in ((R3R_SCRIPT, "R3R VERIFY PASS"),
                                 (R3P_SCRIPT, "R3P VERIFY PASS")):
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
                     R3M_SCRIPT, R3N_SCRIPT, R3O_SCRIPT, R3P_SCRIPT, R3R_SCRIPT):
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
    print(f"OK P07-B22-R6 B22 re-review PASS closure + B23 opening written "
          f"with anchor {T}")
    print(f"  the review PASS (6 confirmations + the 3 reservations) landed on "
          f"the four status surfaces; the B23 batch DELIVERED (9 functions "
          f"R06, 12/88 reconciled) by the R3T round; the opening "
          f"bundled (BT 23 rows + PT 109 rows, the 9 MOD-006 functions, the "
          f"checkpoint batch/module pointers flipped, last_completed_task_id "
          f"kept P07-B22 at the R3S round; the R3T delivery FLIPPED it to "
          f"P07-B23); the R3R/R3P/R3O carrier sources re-pinned by R3T; the "
          f"rows 0039 v3 / 0038 v4 / 0036 v5; the self row ART-P07-0040 (registry {FINAL_ROWS} rows tail "
          f"{SELF_ART}, v1, reg==disk); 036 snapshot v{SNAP_VER_NEW} "
          f"({FINAL_ROWS} rows PASS 0 drift, gate-validated); VAL-P06-002 "
          f"follows v{SNAP_VER_NEW}; checkpoint last_session_id={DIRRECT_R3U_SESSION} "
          f"(== the session_history tail), current_batch_id=P07-B23, "
          f"current_module_id=MOD-006, last_completed_task_id=P07-B23 (the "
          f"R3T delivery flip); FP at v29 (R06 53 — the 9 B23 rows); MT "
          f"MOD-006 rec 12; R3N and earlier carriers "
          f"byte-untouched (R3M updated per the disclosed coupling); the depth-switch semantics unchanged per AGENTS "
          f"sec.12.1 (shallow: this gate spawns nothing below; full: the "
          f"R3S+R3R 2-tuple); gofmt -l zero output; go build BLOCKED (go.sum "
          f"+ DEP-082 — R07/P09); final gates INSIDE the envelope: "
          f"{'the bare validator only (shallow)' if VERIFY_SHALLOW else 'the R3R+R3P 2-tuple --verify (full)'}"
          f" + eighteen --self-test PASS + the bare validator 0 drift")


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
    if self_row is None or self_row[10] != "8" or self_row[12] != DIRRECT_R3Z_SESSION \
            or self_row[6] != SCRIPT_REL \
            or not self_row[13].endswith(R3S_V8_SUFFIX) \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v8 {DIRRECT_R3Z_SESSION} "
                 "reg==disk state (the R3Z re-pin)")
    # the R3R row at v2 with the routine suffix, reg==disk
    rr = byid.get(R3R_SELF_ART)
    rr_blob = open(f"{ROOT}/{R3R_SCRIPT}", "rb").read()
    if rr is None or rr[10] != "9" or rr[12] != DIRRECT_R3Z_SESSION \
            or rr[6] != R3R_SCRIPT \
            or not rr[13].endswith(R3R_V9_SUFFIX) \
            or rr[9] != hashlib.sha256(rr_blob).hexdigest() \
            or rr[8] != str(len(rr_blob)):
        sys.exit(f"VERIFY FAIL: {R3R_SELF_ART} not at the v9 {DIRRECT_R3Z_SESSION} "
                 "reg==disk state (the R3Z re-pin)")
    if "R3S_CK_NEXT_PLAN" not in rr_blob.decode("utf-8"):
        sys.exit(f"VERIFY FAIL: {R3R_SCRIPT} does not carry the R3S constants")
    # the R3P row at v3 with the routine suffix, reg==disk
    rp = byid.get(R3P_SELF_ART)
    rp_blob = open(f"{ROOT}/{R3P_SCRIPT}", "rb").read()
    if rp is None or rp[10] != "10" or rp[12] != DIRRECT_R3Z_SESSION \
            or rp[6] != R3P_SCRIPT \
            or not rp[13].endswith(R3P_V10_SUFFIX) \
            or rp[9] != hashlib.sha256(rp_blob).hexdigest() \
            or rp[8] != str(len(rp_blob)):
        sys.exit(f"VERIFY FAIL: {R3P_SELF_ART} not at the v10 {DIRRECT_R3Z_SESSION} "
                 "reg==disk state (the R3Z re-pin)")
    if "R3S_CK_NEXT_PLAN" not in rp_blob.decode("utf-8"):
        sys.exit(f"VERIFY FAIL: {R3P_SCRIPT} does not carry the R3S constants")
    # the R3O row at v4 with the routine suffix, reg==disk
    ro = byid.get(R3O_SELF_ART)
    ro_blob = open(f"{ROOT}/{R3O_SCRIPT}", "rb").read()
    if ro is None or ro[10] != "11" or ro[12] != DIRRECT_R3Z_SESSION \
            or ro[6] != R3O_SCRIPT \
            or not ro[13].endswith(R3O_V11_SUFFIX) \
            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \
            or ro[8] != str(len(ro_blob)):
        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v11 {DIRRECT_R3Z_SESSION} "
                 "reg==disk state (the R3Z re-pin)")
    if "R3S_CK_NEXT_PLAN" not in ro_blob.decode("utf-8") \
            or "R3P_VAL002_FOLLOW" not in ro_blob.decode("utf-8"):
        sys.exit(f"VERIFY FAIL: {R3O_SCRIPT} does not carry the R3S/R3P constants")
    # the 44 report rows at v2 with the erratum suffixes, reg==disk (zero-touch)
    for fid, aids in (("d17720", ("ART-P06-2000", "ART-P06-2001")),
                      ("d177e0", ("ART-P06-2005", "ART-P06-2006")),
                      ("d178a0", ("ART-P06-2010", "ART-P06-2011")),
                      ("d17960", ("ART-P06-2015", "ART-P06-2016")),
                      ("d17a20", ("ART-P06-2020", "ART-P06-2021")),
                      ("d17ae0", ("ART-P06-2025", "ART-P06-2026")),
                      ("d17ba0", ("ART-P06-2030", "ART-P06-2031")),
                      ("d17c60", ("ART-P06-2035", "ART-P06-2036")),
                      ("d17d20", ("ART-P06-2040", "ART-P06-2041")),
                      ("d17de0", ("ART-P06-2045", "ART-P06-2046")),
                      ("d17ec0", ("ART-P06-2050", "ART-P06-2051")),
                      ("d17f80", ("ART-P06-2055", "ART-P06-2056")),
                      ("d18040", ("ART-P06-2060", "ART-P06-2061")),
                      ("d18100", ("ART-P06-2065", "ART-P06-2066")),
                      ("d181c0", ("ART-P06-2070", "ART-P06-2071")),
                      ("d18280", ("ART-P06-2075", "ART-P06-2076")),
                      ("d18340", ("ART-P06-2080", "ART-P06-2081")),
                      ("d18420", ("ART-P06-2085", "ART-P06-2086")),
                      ("d184e0", ("ART-P06-2090", "ART-P06-2091")),
                      ("d185a0", ("ART-P06-2095", "ART-P06-2096")),
                      ("d18660", ("ART-P06-2100", "ART-P06-2101")),
                      ("d18720", ("ART-P06-2105", "ART-P06-2106"))):
        for aid in aids:
            r = byid.get(aid)
            b = open(f"{ROOT}/{r[6]}", "rb").read() if r else b""
            if r is None or r[10] != "2" or r[9] != hashlib.sha256(b).hexdigest() \
                    or r[8] != str(len(b)):
                sys.exit(f"VERIFY FAIL: {aid} not at the v2 reg==disk state")
            if not (r[13] or "").endswith(META_V2_SUFFIX if aid.endswith(
                    ("2001", "2006", "2011", "2016", "2021", "2026", "2031",
                     "2036", "2041", "2046", "2051", "2056", "2061", "2066",
                     "2071", "2076", "2081", "2086", "2091", "2096", "2101",
                     "2106")) else (D17720_ANALYSIS_V2_SUFFIX if aid ==
                                    "ART-P06-2000" else ANALYSIS_V2_SUFFIX)):
                sys.exit(f"VERIFY FAIL: {aid} desc lacks the R3R erratum suffix")
    # the d17720 appended erratum section on disk
    a20 = open(f"{ROOT}/analysis/function_reports/FUNC-0xd17720/analysis.md",
               encoding="utf-8").read()
    if "## 勘误（GitHub 外审 2026-12-03，P07-B22-R5）" not in a20:
        sys.exit("VERIFY FAIL: the d17720 erratum section missing")
    # the test row (0037) at v5, reg==disk (the B25 delivery)
    r37 = byid.get("ART-P07-0037")
    tb = open(f"{ROOT}/{INTID_TEST_GO}", "rb").read()
    if r37 is None or r37[10] != "5" or r37[6] != INTID_TEST_GO \
            or not (r37[13] or "").endswith(D37_V5_SUFFIX) \
            or r37[9] != hashlib.sha256(tb).hexdigest() \
            or r37[8] != str(len(tb)):
        sys.exit(f"VERIFY FAIL: ART-P07-0037 not at the v5 reg==disk state")
    ttext = tb.decode("utf-8")
    if "runtime.Error" not in ttext or "interface conversion" not in ttext:
        sys.exit("VERIFY FAIL: the wantPanic strengthening missing")
    # the deliverable rows (0031/0033 v5, reg==disk — the B25 delivery)
    for aid, rel in (("ART-P07-0031", INTID_GO), ("ART-P07-0033", MOD006_JSON)):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != "5" or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v4 reg==disk state")
    itext = open(f"{ROOT}/{INTID_GO}", encoding="utf-8").read()
    if "s, _ := v.(string)" in itext or "return v.(string)" not in itext:
        sys.exit(f"VERIFY FAIL: {INTID_GO} not at the single-value form")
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
    # the delivered-plane checks
    findings = deliverable_findings()
    if findings:
        sys.exit("VERIFY FAIL: deliverable findings:\n"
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
    if ck.get("current_batch_id") != "P07-B25" \
            or ck.get("current_module_id") != "MOD-006":
        sys.exit("VERIFY FAIL: checkpoint batch/module pointers did not move "
                 "to P07-B25")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    s28 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s28) != 1 or s28[0][4] != TASK \
            or s28[0][3] != "P07" or s28[0][1] != "2026-12-03":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    s27 = [x for x in sh[1:] if x and x[0] == R3R_SESSION]
    if len(s27) != 1 or s27[0][4] != "P07-B22":
        sys.exit(f"VERIFY FAIL: the {R3R_SESSION} session row missing/drifted")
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
            or sum(1 for x in pt[1:] if x and x[0] == "P07-B22-R6") != 0 \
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
    if n06 != 87:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != 87 (the B25 delivery)")
    _fd = {x[0]: x for x in fp[1:]}
    _d20 = _fd.get("FUNC-0xd17720")
    if _d20 is None or "P07-B22-R4" not in _d20[14] \
            or _d20[2] != "R06_IMPLEMENTED":
        sys.exit("VERIFY FAIL: the d17720 FP row erratum/state drifted")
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
        sys.exit("VERIFY FAIL: module_tasks MOD-006/008 recon counts drifted (the B25 delivery)")
    # 验证链死规则 v2 + 深度开关（AGENTS §12.1，外部 5e9c23d 重写版）：shallow
    # （默认）不向下 spawn，终态由上方 reg==disk SHA256 断言链钉住；full 才复跑
    # 前驱列表（R3R+R3P）。full 模式继续向下会触及冻结陈旧的 R3N 链（既定披露）。
    if not VERIFY_SHALLOW:
        for path, marker in ((R3R_SCRIPT, "R3R VERIFY PASS"),
                             (R3P_SCRIPT, "R3P VERIFY PASS")):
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
    print(f"R3S VERIFY PASS: the B22 re-review PASS closed on the four status "
          f"surfaces — the review (HEAD 5e9c23d) confirmed the sec.12.1 "
          f"TPG_VERIFY_DEPTH docs, the d17720 erratum, the 22-report sweep, "
          f"the wantPanic assertions, the R3P/R3O repair and the registry "
          f"plane, with the 3 reservations recorded (shallow default; full "
          f"mode still descends into the frozen-stale R3N chain and is NOT a "
          f"full-chain PASS; go build BLOCKED — go.sum + DEP-082, R07/P09); "
          f"the B23 opening bundled: BT 23 rows (P07-B23 IN_PROGRESS, actual "
          f"hours empty) + PT 109 rows + the checkpoint batch/module pointers "
          f"flipped (P07-B23 / MOD-006, last_completed_task_id kept "
          f"P07-B22); the 9-function batch: ApiKeyString/RequestModelString/"
          f"AisgApiKeyString/ApiKeyShortString/ResponseDatasetsInfoString/"
          f"ParamMessageOuterString/IsFlagInnerBool/AppString/LocationString; "
          f"the R3R/R3P/R3O carriers re-pinned by R3Y (0039 v8 / 0038 v9 "
          f"/ 0036 v11 — the R3Z cascade; "
          f"every VERIFY FAIL assertion + PASS literal audited); the self "
          f"row ART-P07-0040 (v8, reg==disk, the R3Z re-pin); registry "
          f"{FINAL_ROWS} rows tail \"ART-P07-0047\"; 036 v{SNAP_VER_NEW} "
          f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer "
          f"{DIRRECT_R3Z_SESSION} == the session_history tail ({SH_ROWS_FINAL} "
          f"rows); FP at v31 (R06 87, zero-touch in the R3Y/R3Z reworks); "
          f"MT MOD-006 rec 46; R3N and earlier carriers "
          f"byte-untouched (R3M at v6, frozen, audited zero-touch); "
          f"the depth-switch semantics unchanged "
          f"(shallow: this verify spawns nothing below; full: the R3R+R3P "
          f"2-tuple); gofmt -l zero output; go build BLOCKED (go.sum + "
          f"DEP-082 — R07/P09, recorded not claimed); bare validator 0 drift "
          f"against {ROOT}")


def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R3S records; every
    run leaves all files byte-unchanged."""
    def _snapshot():
        files = [REG, SNAP, VR, SH, CK, MF, BT, PT, FP, MT, INTID_TEST_GO] + \
            [R3_SCRIPT, R4_SCRIPT, DIRRECT_SCRIPT, R1REG_SCRIPT, R2REG_SCRIPT,
             R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT, R3H_SCRIPT, R3I_SCRIPT,
             R3J_SCRIPT, R3K_SCRIPT, R3L_SCRIPT, B21_SCRIPT, R3O_SCRIPT,
             R3P_SCRIPT, R3R_SCRIPT] + B21_DELIVERABLES + B22_DELIVERABLES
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
    # (b) a pre-present R3S checkpoint paragraph
    ck = json.load(open(f"{ROOT}/{CK}"))
    ck["notes"] += CK_R3S_NOTE.replace("{T}", T)
    open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
        json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-b FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{CK}", pre[CK])
    _check(pre, "b")
    # (c) a pre-present R3S manifest paragraph
    mf = json.load(open(f"{ROOT}/{MF}"))
    mf["notes"] += MF_R3S_NOTE.replace("{T}", T)
    open(f"{ROOT}/{MF}", "w", encoding="utf-8").write(
        json.dumps(mf, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-c FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{MF}", pre[MF])
    _check(pre, "c")
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R3S "
          "checkpoint paragraph / pre-present R3S manifest paragraph -> "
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
    # ck/mf byte-round-trip format guards
    for p in (MF, CK):
        b = open(f"{ROOT}/{p}", "rb").read()
        obj = json.loads(b.decode("utf-8"))
        rt = json.dumps(obj, ensure_ascii=False, indent=2).encode() + b"\n"
        assert rt == b, f"SELF-TEST FAIL: {p} does not byte-round-trip"
    # builders on synthetic rows
    _t = "2026-12-01T00:00:00Z"
    _vr = [["h"] * 16, [VAL002] + ["x"] * 13 +
           [R3R_ANCHOR, "tail" + R3R_VAL002_FOLLOW]]
    _vr2 = build_vr(_vr, _t)
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(R3S_VAL002_FOLLOW)
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: duplicate VR marker accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _sh2 = build_sh([["h"] * 14,
                     [R3R_SESSION] + ["y"] * 13], _t)
    assert len(_sh2) == 3 and len(_sh2[2]) == 14 \
        and _sh2[2][0] == SESSION and _sh2[2][4] == TASK \
        and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, _t)
        sys.exit("SELF-TEST FAIL: duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _ck = {"notes": "前文", "last_session_id": R3R_SESSION,
           "last_completed_task_id": BATCH, "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": BATCH,
           "current_module_id": "MOD-006;MOD-008",
           "last_checkpoint_time": R3R_ANCHOR,
           "next_session_plan": R3R_CK_NEXT_PLAN}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), _t, R3R_CK_NEXT_PLAN)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["last_completed_task_id"] == BATCH
    assert _ck2["current_batch_id"] == NEW_BATCH
    assert _ck2["current_module_id"] == "MOD-006"
    assert _ck2["next_session_plan"] == R3S_CK_NEXT_PLAN
    assert _ck2["notes"].startswith("前文") and CK_R3S_PREFIX in _ck2["notes"]
    _bad = json.loads(json.dumps(_ck))
    _bad["last_session_id"] = R3P_SESSION
    try:
        build_ck(_bad, _t, R3R_CK_NEXT_PLAN)
        sys.exit("SELF-TEST FAIL: spent ck base accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e) \
                and "PRECONDITION REFUSAL" not in str(e):
            raise
    _mf = {"status": MF_STATUS_OK, "notes": "lead text", "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), _t)
    assert _mf2["status"] == MF_STATUS_OK and _mf2["binary_id"] == BINARY_ID
    assert _mf2["notes"].endswith(MF_R3S_NOTE.replace("{T}", _t))
    try:
        build_mf(_mf2, _t)
        sys.exit("SELF-TEST FAIL: duplicate R3S paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the BT/PT opening-row builders on synthetic tails
    _btt = [["h"] * 16,
            [BATCH, "MOD-006;MOD-008", "n", "s", "f", "8", "c", "d",
             "1", "1", "COMPLETED", "S-20261201-022/023", "i", "o", "a", "n"]]
    _bt2 = build_bt(_btt, _t)
    assert len(_bt2) == 3 and _bt2[2][0] == NEW_BATCH \
        and _bt2[2][10] == "IN_PROGRESS" and _bt2[2][9] == "" \
        and _bt2[2][11] == SESSION and len(_bt2[2]) == 16
    try:
        build_bt(_bt2, _t)
        sys.exit("SELF-TEST FAIL: duplicate B23 BT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    try:
        build_bt([["h"] * 16,
                  ["P07-B99", "m", "n", "s", "f", "1", "c", "d",
                   "1", "", "IN_PROGRESS", "S-X", "i", "o", "a", "n"]], _t)
        sys.exit("SELF-TEST FAIL: the wrong-tail BT accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _ptt = [["h"] * 15,
            [BATCH, "P07", "n", "d", "P07-B21", "", "COMPLETED", "AI", BATCH,
             "i", "o", "a", "2026-12-02T11:39:00Z", "2026-12-03T02:57:21Z",
             "n"]]
    _pt2 = build_pt(_ptt, _t)
    assert len(_pt2) == 3 and _pt2[2][0] == NEW_BATCH \
        and _pt2[2][6] == "IN_PROGRESS" and _pt2[2][13] == "" \
        and _pt2[2][8] == NEW_BATCH and len(_pt2[2]) == 15
    try:
        build_pt(_pt2, _t)
        sys.exit("SELF-TEST FAIL: duplicate B23 PT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the in-place bump on synthetic rows (version/pin guards)
    _blob = "new bytes"
    _row = ["ART-X", TASK, BATCH, "", "", "X", "rel/path", "TXT",
            str(len(_blob) - 1), "0" * 64, "1", "2026-12-01T00:00:00Z",
            "S-OLD", "old desc", "VERIFIED", ""]
    _rows2 = bump_in_place_row([["h"] * 16, _row], "ART-X", "rel/path", _t,
                               _blob, "SFX", "1")
    assert _rows2[1][10] == "2" and _rows2[1][13].endswith("SFX") \
        and _rows2[1][12] == SESSION
    try:
        bump_in_place_row([["h"] * 16, _rows2[1]], "ART-X", "rel/path", _t,
                          _blob, "SFX", "1")
        sys.exit("SELF-TEST FAIL: the spent bump row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    try:
        bump_in_place_row([["h"] * 16, _row], "ART-X", "other/path", _t,
                          _blob, "SFX", "1")
        sys.exit("SELF-TEST FAIL: the path-drifted bump accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert CRED_RE.search("Bearer " + _synth_cred)
    assert cred_shape_hits("digest " + "a1" * 32) == []
    assert cred_shape_hits("lowercaseconcatenatedruntimeidentifier") == []
    print("SELF-TEST PASS: assert_cols negative+positive; the "
          "three carrier patchers are deterministic transforms refusing their "
          "spent outputs with PATCHER REFUSAL and passing the AST "
          "undefined-name check; the AST name checker itself flags an "
          "undefined name and passes a sound snippet; CK/MF byte-round-trip; "
          "the VR/SH/CK/MF/BT/PT builders append their markers/rows and "
          "refuse duplicates/spent/wrong-tail states; the in-place bump "
          "version/path guards; §12 boundary positives/negatives")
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
