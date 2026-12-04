#!/usr/bin/env python3
"""P07-B23-R3U erratum registration round (ART-P07-0042, S-20261201-030).

Two corrections from the external static review (GitHub, HEAD ecfc012) of the
B23 batch-1 delivery, both independently verified by the main session, plus
the empirically-bounded cascade re-pin. NO new batch, NO B24 progress.

  1. THE WORDING ERRATUM (the CSV text was wrong; the semantic surfaces were
     already correct and stay ZERO-TOUCH): the BT/PT P07-B23 rows' acceptance
     text said "bool 族缺省行为（缺省 true）核实" — contradicted by the
     frozen DB facts (IsFlagInnerBool FUNC-0xd1a220 returns FALSE on every
     zero-value path: the missing-key/nil/ContextIsNil routes XOR EAX,EAX
     @0xd1a283/@0xd1a28b, bytes 31c0). Both rows are rewritten IN PLACE to
     the unambiguous "（IsFlagInnerBool 缺省 false，非「缺省 true」例外族）"
     and gain an erratum note (the R3U round, the evidence coordinates).
     NOT touched: module_tasks MOD-006's "例外三 bool 缺省 true"
     (IsRetrievalEmptyBool/IsPrivateBool/IsContentFilterBool — MOV EAX,1
     returns, correct), the P06-era checkpoint paragraph (same three
     functions, correct), the committed session_history rows, FUNC-0xdf6760.
  2. THE DIAGNOSTIC SYNC: the FATAL literals at r3m:555 / r3o:541 / r3p:487
     read "expected total=88/implemented=3/placeholder=0" while each
     script's ACTUAL expectation is 12 (the comparison dicts were already
     updated to 12 by earlier rounds; only the message text lagged). The
     message literals now say 12. The expectation LOGIC is untouched. r3n
     (expects 3, says 3 — self-consistent) is a FROZEN face (R3N and
     earlier carriers zero-touch decree) and is NOT touched.
  3. THE CASCADE RE-PIN (the boundary determined EMPIRICALLY: after the
     edit every carrier's --verify ran; every carrier failing BECAUSE of
     this round was re-pinned at source level — every VERIFY FAIL
     assertion AND every PASS-message literal audited, the R3P lesson —
     until the whole chain went shallow-green):
     - byte-changed rows: ART-P07-0034 (r3m) v3 -> v4 / ART-P07-0036 (r3o)
       v5 -> v6 / ART-P07-0038 (r3p) v4 -> v5;
     - live-carrier verify-assertion cascade: ART-P07-0039 (r3r) v3 -> v4 /
       ART-P07-0040 (r3s) v2 -> v3 / ART-P07-0041 (r3t) v1 -> v2 (each
       pins 0034/0036/0038 sha+version, its own row version, the 036
       v85/SNAP85_DESC pin, the ck pointer/plan, the VR follow tail, the
       registry tail/row counts — all redirected to the S-030 state);
     - ART-P07-0042 self-registration; 036 snapshot v85 -> v86 (3938 rows);
       VAL-P06-002 follows v86.
     r3m's own run_verify stays FROZEN-STALE per the R3T precedent (it
     expects the R3M-era terminal 3931/0034; its FAIL is pre-existing and
     disclosed — NOT introduced by this round and NOT repaired).
  4. Tracking: the checkpoint pointer S-20261201-030 (an ERRATUM round —
     last_completed_task_id STAYS P07-B23, no flip; current pointers kept);
     next_session_plan -> the R3U plan (the R3T planning points preserved);
     the notes append (history zero-rewritten); the manifest notes append
     (status untouched); the S-20261201-030 session row. No new issue (the
     B22-R5/B18-R1 precedent: errata recorded in notes).

Zero-touch: function_progress, MOD-006.json, intid.go, intid_test.go,
log.go, MOD-008.json, AGENTS.md, evidence_registry (788 rows), issue_tracker
(103 rows, 061 OPEN created==updated), the FROZEN face 0014-0016, the R3N
source, the UNTOUCHED rows (0017..0029+0035), the 44 R3R-era report rows
(v2), go.mod, the p03+p05 validators, module_tasks.

ONE-SHOT ordering: the guard fires on the persistent checkpoint/manifest
paragraph markers, the registry self-row existence, and the erratum-text
presence BEFORE any precondition. The erratum round has NO deliverable
files pre-written out-of-band — the guard keys on REGISTRY ROW existence
and the spent text markers, never on file existence alone.

Depth-switch semantics unchanged per AGENTS sec.12.1: TPG_VERIFY_DEPTH=
shallow (default) keeps --verify / the production gate from spawning
predecessor verifies; =full spawns the 2-tuple (R3T, R3S). The --test-
refusal drill rewrites REG/CK/MF temporarily and MUST NOT run concurrently
with --verify / --self-test.

Usage: p07_dirrect_r3u_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-refusal
"""
import ast as _ast
import builtins as _builtins
import csv, hashlib, json, os, re, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
# 验证链深度开关（AGENTS §12.1）：shallow（默认）时 --verify 只跑自身断言+裸验证器；
# full 时按 spawn 列表递归复跑（2 元组：R3T+R3S），子进程继承该变量。
VERIFY_SHALLOW = os.environ.get("TPG_VERIFY_DEPTH", "shallow") != "full"
BATCH = "P07-B23"
TASK = "P07-B23"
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
DIRRECT_SCRIPT = "automation/scripts/p07_dirrect_register.py"
R3_SCRIPT = "automation/scripts/p07_b21_r3_register.py"
R4_SCRIPT = "automation/scripts/p07_b21_r4_register.py"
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
R3S_SCRIPT = "automation/scripts/p07_dirrect_r3s_register.py"
R3T_SCRIPT = "automation/scripts/p07_dirrect_r3t_register.py"
R3M_ART = "ART-P07-0034"
R3O_SELF_ART = "ART-P07-0036"
R3P_SELF_ART = "ART-P07-0038"
R3R_SELF_ART = "ART-P07-0039"
R3S_SELF_ART = "ART-P07-0040"
R3T_SELF_ART = "ART-P07-0041"
SELF_ART = "ART-P07-0042"
SCRIPT_REL = "automation/scripts/p07_dirrect_r3u_register.py"

SESSION = "S-20261201-030"          # this R3U round's session row id (the tail)
R3T_SESSION = "S-20261201-029"
R3S_SESSION = "S-20261201-028"
R3T_ANCHOR = "2026-12-03T11:22:00Z"  # the R3T production anchor (036 v85)
SNAP_ROW = "ART-P06-036"
VAL002 = "VAL-P06-002"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

SNAP_VER_PREV = "89"
SNAP_VER_NEW = "91"
FINAL_ROWS = 3943      # 3942 + 1 (the R3Z self row; the r3y-v2/0046 row and carrier rows re-pinned in place)
SH_ROWS_FINAL = 116    # 115 + this round's session row
REG_ROWS_PRE = 3937
REG_TAIL_PREV = R3T_SELF_ART
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
SH_ROWS_PRE = 110
IT_ROWS = 104
FP_ROW_ART = "ART-P02-002"
FP_VER_STAY = "31"     # the B25 delivery re-pin (v30 -> v31)
MT_M6 = "46"
LOG_GO = "reconstruction/app/internal/pkg/log/log.go"
INTID_GO = "reconstruction/app/internal/pkg/intid/intid.go"
INTID_TEST_GO = "reconstruction/app/internal/pkg/intid/intid_test.go"
MOD008_JSON = "analysis/reconstruction/source_mapping/MOD-008.json"
MOD006_JSON = "analysis/reconstruction/source_mapping/MOD-006.json"
DELIVERABLES = [LOG_GO, INTID_GO, MOD008_JSON, MOD006_JSON, INTID_TEST_GO]
B21_DELIVERABLES = None  # bound from the B21 module at runtime (13 files)
ART_IDS = [SELF_ART]

# ---- the R3T-era literals (the pre-round state this round pins against) ----
R3T_VAL002_FOLLOW = '；executed_at 跟随 v85 快照（P07-B23 首批交付登记）'
R3T_CK_NEXT_PLAN = ('B23 首批交付完成（P07-B23，S-20261201-029）：9 函数 R01→R06_IMPLEMENTED（ApiKeyString/'
                    'RequestModelString/AisgApiKeyString/ApiKeyShortString min(len,16) 截断/'
                    'ResponseDatasetsInfoString/ParamMessageOuterString 双键路由/IsFlagInnerBool Bool 谓词'
                    '缺省 false/AppString/LocationString），intid 12/88 部分交付三方如实调和（mapping summary '
                    'implemented=12==module_tasks rec 12==源码函数数 12）；独立对抗 review 无 blocker（27+45 '
                    '坐标抽查/零 comma-ok/gofmt 零输出）；同族模板放量先例——AGENTS §8 放宽口径（87630ce）下'
                    '后续批可放大。下一步：待外审复审 B23 首批；复审通过前不推进 B24（沿 B22 约束先例）；后续'
                    '批次规划（intid 剩余 76：string 族余量可放量单批+int64 族 28+int 族 13+bool 族余 8+'
                    'float64/time.Time 各 1，按 §8 模板成熟度自适应，批宽不写死数值）；R07 编译验证属 P09'
                    '（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 '
                    '处置门禁，凭据轮换待用户操作）')
CK_R3T_PREFIX = " P07-B23 B23 首批交付轮（S-20261201-029"
MF_R3T_PREFIX = " P07-B23 B23 batch-1 delivery (S-20261201-029"
# the R3T-era desc suffix tails (the pre-round endswith pins)
R3T_TAIL_SUFFIX = '终态钉扎维护至 P07-B23 终态；sha/size 随写入重算'
R3M_TAIL_SUFFIX = '（历史 verify 引脚不触碰）；sha/size 随写入重算'
D37_TAIL_SUFFIX = 'wrong-type 用例衔接 wantPanic runtime.Error+interface conversion 断言）'

# ---- this round's constants ----
R3U_VAL002_FOLLOW = '；executed_at 跟随 v86 快照（P07-B23/S-20261201-030 R3U 勘误轮）'
SNAP86_DESC = 'VAL-P06-002 验证记录（v86：P07-B23 R3U 勘误轮（BT/PT P07-B23 验收表述勘误+r3m/r3o/r3p FATAL 消息字面量与期望值 12 对齐+登记行级联重钉 0034 v4/0036 v6/0038 v5/0039 v4/0040 v3/0041 v2+0042 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3U_CK_NEXT_PLAN = ('R3U 勘误轮完成（P07-B23，S-20261201-030）：外审（GitHub 静态审核 HEAD ecfc012）两项勘误'
                    '已实施——①BT/PT P07-B23 验收表述勘误（IsFlagInnerBool 缺省 false 非「缺省 true」例外族，'
                    '依据 XOR EAX,EAX @0xd1a283/@0xd1a28b 冻结 DB 31c0；源码/MOD-006.json/报告语义面零改动）；'
                    '②r3m/r3o/r3p FATAL 消息字面量与期望值 12 对齐（期望值逻辑零改动；r3n 3/3 自洽冻结面'
                    '零触碰）+级联重钉（0034 v4/0036 v6/0038 v5+0039 v4/0040 v3/0041 v2+0042 自注册+036 v86）。'
                    '下一步：待外审复审 R3U 勘误轮；复审通过前不推进 B24（沿 B22/B23 约束先例）；后续批次规划'
                    '（intid 剩余 76：string 族余量可放量单批+int64 族 28+int 族 13+bool 族余 8+float64/'
                    'time.Time 各 1，按 §8 模板成熟度自适应，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 '
                    'P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，'
                    '凭据轮换待用户操作）')
CK_R3U_PREFIX = " P07-B23 R3U 勘误轮（S-20261201-030"
MF_R3U_PREFIX = " P07-B23 R3U erratum round (S-20261201-030"

# ---- R3V (the P07-B24 delivery) constants, added by the R3V round ----
DIRRECT_R3V_SESSION = "S-20261201-031"
R3V_VAL002_FOLLOW = '；executed_at 跟随 v87 快照（P07-B24 交付登记）'
SNAP87_DESC = 'VAL-P06-002 验证记录（v87：P07-B24 交付登记（string 描述符族 25 函数 R01→R06+MOD-006 映射 37/88+B24 开批收口同轮+七载体重钉 0042 v2/0041 v3/0040 v4/0039 v5/0038 v6/0036 v7/0034 v5（0034 系跨载体 self-test 状态耦合随动，已披露）+0043 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3V_CK_NEXT_PLAN = 'B24 同族放量批交付完成（P07-B24，S-20261201-031）：string 描述符族 36=11+25 全量收尾（24×48 指令同构+PotVarString 60 指令键拼接分化 runtime.concatstring2），intid 37/88 三方如实调和（mapping summary implemented=37==module_tasks rec 37==源码函数数 37）；独立对抗 review PASS 零 P1（25/25 坐标与冻结 DB 相符/DWARF 源位 25/25/族完整性 36=11+25/PotVarString 拼接序 ABI 实证）。下一步：待外审复审 B24；复审通过前不推进 B25（沿 B22/B23 约束先例）；后续批次规划（intid 剩余 51 机械推导=function_master 88−已实现 37：int 族 41+bool 族 8+float64 1+time.Time 1，按函数名后缀机械分族，int/int64 细分以 DWARF 签名恢复为准，按 §8 模板成熟度自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
MF_R3V_PREFIX = " P07-B24 B24 delivery (S-20261201-031"
R3U_V2_SUFFIX = '；v2（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3T_R3V_SUFFIX = '；v3（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3S_R3V_SUFFIX = '；v4（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3R_R3V_SUFFIX = '；v5（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3P_R3V_SUFFIX = '；v6（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3O_R3V_SUFFIX = '；v7（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3M_R3V_SUFFIX = '；v5（P07-B24/S-20261201-031 B24 交付轮）：跨载体 self-test 状态耦合随动——load_mappings 接受 37 映射/summary 37（历史 verify 引脚不触碰）；sha/size 随写入重算'

# ---- R3W (the B24 re-review closure + the B25 opening) constants, added by the R3W round ----
DIRRECT_R3W_SESSION = "S-20261201-032"
R3V_SESSION = "S-20261201-031"
R3W_VAL002_FOLLOW = '；executed_at 跟随 v88 快照（P07-B24 复审通过收口+B25 开批）'
SNAP88_DESC = 'VAL-P06-002 验证记录（v88：P07-B24 复审通过收口+B25 开批（BT/PT B25 开批行+R3V/R3U/R3T/R3S/R3R/R3P/R3O 七活载体重钉（0034 审计零触碰）+0044 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3W_CK_NEXT_PLAN = 'B24 外审复审通过（P07-B24 R3W 收口，GitHub 静态复审 @HEAD 25bd36e：B24 通过，25 函数交付零新 P1；3 项保留如实入档——go.sum/DEP-082 编译阻塞 R07/P09 测试设计通过≠测试运行通过、R3M/R3N 历史冻结验证状态未解决 full 模式不得宣称全链 PASS、本轮未本地复跑 R3V 自测/七载体验证/ELF 独立复核依据提交内独立审查记录），B25 阻塞解除并开批（9 函数：d1a520 PromptTokensInt/d1a5e0 PromptCacheHitTokensInt/d1a8e0 CompletionTokensInt/d1aa60 AdmQidInt/d187e0 CreatedInt/d18660 DemoteLevelInt/d1a820 PromptOrgTokensInt/d1aee0 RealOrgIdInt/d1a760 HttpCodeInt 45i 分化双路零值返 200，int 断言模板首例批高入度降序）。下一步：B25 首批实施（intid.go 同文件续建 8×int 断言同构+HttpCodeInt 45 指令分化，产出源码+映射+FP 行，沿 B23/B24 产出规范；intid 剩余 51→42 如实调和，实施收口轮落表；DWARF 细分=int 断言 13（0xf3a640）+int64 断言 28（0xf3a700 断言后同宽转 int）+bool 8（0xf3a500）+float64 1+time.Time 1 已由 P06-B15 报告恢复，无需新分析；int64/bool/float/time 模板批次随后续轮次按 §8 自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
MF_R3W_PREFIX = " P07-B24 R3W B24 re-review PASS closure + B25 opening (S-20261201-032"
R3U_V3_SUFFIX = '；v3（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3T_R3W_SUFFIX = '；v4（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3S_R3W_SUFFIX = '；v5（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3R_R3W_SUFFIX = '；v6（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3P_R3W_SUFFIX = '；v7（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3O_R3W_SUFFIX = '；v8（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'

# ---- R3X (the P07-B25 delivery) constants, added by the R3X round ----
DIRRECT_R3X_SESSION = "S-20261201-033"
R3X_ANCHOR = "2026-12-04T00:00:00Z"  # the R3X production anchor (pre-committed)
R3X_VAL002_FOLLOW = '；executed_at 跟随 v89 快照（P07-B25 交付登记）'
SNAP89_DESC = 'VAL-P06-002 验证记录（v89：P07-B25 交付登记（int 断言族首例批 9 函数 R01→R06+MOD-006 映射 46/88+B25 收口（BT/PT B25 行就地 COMPLETED，沿 B23 区间先例 session=S-032/033）+R3W/R3V/R3U/R3T/R3S/R3R/R3P/R3O 八活载体重钉（0034 系跨载体 self-test 状态耦合随动，已披露）+0045 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3X_CK_NEXT_PLAN = 'B25 首批交付完成（P07-B25，S-20261201-033）：int 断言族首例批 9 函数 R01→R06（8 同构+HttpCodeInt 45 指令分化双路零值返 200 MOV EAX,0xc8 @0xd1a7c3/@0xd1a7ce；real_org 键名独立取证非 real_org_id），intid 46/88 三方如实调和（mapping summary implemented=46==module_tasks rec 46==源码函数数 46）；独立对抗 review PASS 零 P1/P2（键常量 9/9 ELF dd 直读三方一致、asm 全量直读 ≥6 坐标/函数、HttpCodeInt 双 200 分化保真）。审查 NOTE 随附（如实）：P06-B15 冻结面 FUNC-0xd1a760 analysis.md 第二条 JZ 误标 @0xd1a7a7（asm 实测 @0xd1a7ac，语义零影响），属冻结面 erratum 范畴待后续轮，不混入本批。下一步：待外审复审 B25（复审通过前不推进 B26——沿 B22/B23/B24 约束先例）；B26 规划：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
MF_R3X_PREFIX = " P07-B25 B25 delivery (S-20261201-033"
R3U_V4_SUFFIX = '；v4（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3T_R3X_SUFFIX = '；v5（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3S_R3X_SUFFIX = '；v6（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3R_R3X_SUFFIX = '；v7（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3P_R3X_SUFFIX = '；v8（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3O_R3X_SUFFIX = '；v9（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3M_R3X_SUFFIX = '；v6（P07-B25/S-20261201-033 B25 交付轮）：跨载体 self-test 状态耦合随动——load_mappings 接受 46 映射/summary 46+seen 集 51（历史 verify 引脚不触碰）；sha/size 随写入重算'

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
R3U_V5_SUFFIX = '；v5（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3T_R3Y_SUFFIX = '；v6（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3S_R3Y_SUFFIX = '；v7（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3R_R3Y_SUFFIX = '；v8（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3P_R3Y_SUFFIX = '；v9（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3O_R3Y_SUFFIX = '；v10（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3T_R3U_SUFFIX = '；v2（P07-B23/S-20261201-030 R3U 勘误轮）：诊断消息勘误级联重钉维护至 R3U 终态；sha/size 随写入重算'
R3S_R3U_SUFFIX = '；v3（P07-B23/S-20261201-030 R3U 勘误轮）：诊断消息勘误级联重钉维护至 R3U 终态；sha/size 随写入重算'
R3R_R3U_SUFFIX = '；v4（P07-B23/S-20261201-030 R3U 勘误轮）：诊断消息勘误级联重钉维护至 R3U 终态；sha/size 随写入重算'
R3P_R3U_SUFFIX = '；v5（P07-B23/S-20261201-030 R3U 勘误轮）：FATAL 消息字面量对齐+verify 级联重钉维护至 R3U 终态；sha/size 随写入重算'
R3O_R3U_SUFFIX = '；v6（P07-B23/S-20261201-030 R3U 勘误轮）：FATAL 消息字面量对齐+verify 级联重钉维护至 R3U 终态；sha/size 随写入重算'
R3M_R3U_SUFFIX = '；v4（P07-B23/S-20261201-030 R3U 勘误轮）：FATAL 消息字面量与期望值 12 对齐（诊断信息勘误，期望值逻辑零改动）；sha/size 随写入重算'
FATAL_OLD = ('sys.exit(f"FATAL: MOD-006 summary drift {s6!r} '
             '(expected total=88/implemented=3/placeholder=0)")')
FATAL_NEW = ('sys.exit(f"FATAL: MOD-006 summary drift {s6!r} '
             '(expected total=88/implemented=46/placeholder=0)")')

# ---- the wording-erratum texts ----
BT_WRONG_OLD = "bool 族缺省行为（缺省 true）核实"
BT_WRONG_NEW = "bool 族缺省行为（IsFlagInnerBool 缺省 false，非「缺省 true」例外族）核实"
R3U_ERRATUM_NOTE = ("；R3U 勘误（S-20261201-030，外审 GitHub 静态审核 HEAD ecfc012 提出、主会话独立核实"
                   "属实）：本行验收文字「bool 族缺省行为（缺省 true）」与事实矛盾——IsFlagInnerBool"
                   "（FUNC-0xd1a220）全部零值路径返回 false（缺键/nil/ContextIsNil 三路零值 XOR EAX,EAX "
                   "@0xd1a283/@0xd1a28b，冻结 DB 字节 31c0），该谓词缺省 false、非「缺省 true」例外族成员"
                   "（例外三 bool=IsRetrievalEmptyBool/IsPrivateBool/IsContentFilterBool 含 MOV EAX,1 返回，"
                   "不受影响）；验收文字已就地改为无歧义表述；语义结论面（源码/MOD-006.json/P06-B15 报告）"
                   "本就正确零改动")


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
    """AGENTS sec.12 guard over the zero-touch deliverables + this script."""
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
                      tag="R3U"):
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


# ---------------------- the wording-erratum builders --------------------------

def build_bt_erratum(bt_rows):
    """The B23 row wording erratum: the acceptance text (col 14) rewritten in
    place, the erratum note appended (col 15). Refuses on any drift."""
    out = [r[:] for r in bt_rows]
    idx = [i for i, r in enumerate(out[1:], 1) if r and r[0] == BATCH]
    if len(idx) != 1:
        sys.exit(f"FATAL: batch_tasks {BATCH} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[10] != "COMPLETED" or r[9] != "1" \
            or r[11] != "S-20261201-028/029":
        sys.exit(f"PRE-WRITE REFUSAL: batch_tasks {BATCH} not at the post-R3T "
                 f"closure state ({r[10]!r}/{r[9]!r}/{r[11]!r})")
    if r[14].count(BT_WRONG_OLD) != 1:
        sys.exit(f"PRE-WRITE REFUSAL: batch_tasks {BATCH} erratum target text "
                 f"missing or non-unique (count {r[14].count(BT_WRONG_OLD)}; "
                 "target spent)")
    if BT_WRONG_NEW in r[14] or R3U_ERRATUM_NOTE in r[15]:
        sys.exit("PRE-WRITE REFUSAL: batch_tasks already carries the R3U "
                 "erratum (target spent)")
    r[14] = r[14].replace(BT_WRONG_OLD, BT_WRONG_NEW)
    r[15] = r[15] + R3U_ERRATUM_NOTE
    return out


def build_pt_erratum(pt_rows):
    """The B23 row wording erratum (project_tasks shape): acceptance col 11,
    notes col 14."""
    out = [r[:] for r in pt_rows]
    idx = [i for i, r in enumerate(out[1:], 1) if r and r[0] == BATCH]
    if len(idx) != 1:
        sys.exit(f"FATAL: project_tasks {BATCH} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[6] != "COMPLETED" or r[13] != R3T_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: project_tasks {BATCH} not at the post-R3T "
                 f"closure state ({r[6]!r}/{r[13]!r})")
    if r[11].count(BT_WRONG_OLD) != 1:
        sys.exit(f"PRE-WRITE REFUSAL: project_tasks {BATCH} erratum target text "
                 f"missing or non-unique (count {r[11].count(BT_WRONG_OLD)}; "
                 "target spent)")
    if BT_WRONG_NEW in r[11] or R3U_ERRATUM_NOTE in r[14]:
        sys.exit("PRE-WRITE REFUSAL: project_tasks already carries the R3U "
                 "erratum (target spent)")
    r[11] = r[11].replace(BT_WRONG_OLD, BT_WRONG_NEW)
    r[14] = r[14] + R3U_ERRATUM_NOTE
    return out


# ---------------------- the tracking-file builders ----------------------------

def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    v2i = [i for i, r in enumerate(out[1:], 1) if r and r[0] == VAL002]
    if len(v2i) != 1:
        sys.exit(f"FATAL: {VAL002} rows {len(v2i)} != 1")
    r = out[v2i[0]]
    if R3U_VAL002_FOLLOW in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v86 marker already present (target spent)")
    if not r[15].endswith(R3T_VAL002_FOLLOW):
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} not at the R3T tail (drifted)")
    r[14] = T
    r[15] = r[15] + R3U_VAL002_FOLLOW
    return out


def build_ck(c, T, pre_plan):
    if c.get("last_session_id") != R3T_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_session_id "
                 f"{c.get('last_session_id')!r} != {R3T_SESSION!r} (target spent)")
    if c.get("last_completed_task_id") != BATCH \
            or c.get("status") != "P07_IN_PROGRESS" \
            or c.get("current_phase") != "P07_IN_PROGRESS" \
            or c.get("current_batch_id") != BATCH \
            or c.get("current_module_id") != "MOD-006":
        sys.exit("PRECONDITION REFUSAL: checkpoint untouched keys drifted")
    if c.get("last_checkpoint_time") != R3T_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_checkpoint_time "
                 f"{c.get('last_checkpoint_time')!r} != {R3T_ANCHOR!r}")
    if CK_R3U_PREFIX in c.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: checkpoint R3U paragraph already present")
    if c.get("next_session_plan") != pre_plan:
        sys.exit("PRE-WRITE REFUSAL: checkpoint next_session_plan drifted")
    new_c = dict(c)
    # the ERRATUM round: last_completed_task_id STAYS P07-B23 (no flip); the
    # batch/module pointers stay P07-B23/MOD-006
    new_c["last_session_id"] = SESSION
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = R3U_CK_NEXT_PLAN
    new_c["notes"] = new_c.get("notes", "") + CK_R3U_NOTE.replace("{T}", T)
    return new_c


def build_mf(m, T):
    if m.get("status") != MF_STATUS_OK:
        sys.exit(f"PRE-WRITE REFUSAL: manifest status {m.get('status')!r} != "
                 f"{MF_STATUS_OK!r} (must stay)")
    if MF_R3U_PREFIX in m.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: manifest R3U paragraph already present")
    if m.get("binary_id") != BINARY_ID:
        sys.exit("PRE-WRITE REFUSAL: manifest binary_id drift")
    new_m = dict(m)
    new_m["notes"] = new_m.get("notes", "") + MF_R3U_NOTE.replace("{T}", T)
    return new_m


def build_sh(sh_rows, T):
    if any(r and r[0] == SESSION for r in sh_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: session_history {SESSION} row already "
                 "present (target spent)")
    if not sh_rows or not sh_rows[-1] or sh_rows[-1][0] != R3T_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{(sh_rows[-1][0] if sh_rows and sh_rows[-1] else None)!r} "
                 f"!= {R3T_SESSION!r}")
    row = [SESSION, "2026-12-03", SH_ROW_GOAL, "P07", TASK,
           SH_ROW_FIDS,
           SH_ROW_WORK.replace("{T}", T),
           SH_ROW_ARTS,
           "0", "0", "0", "tracking/session/session_checkpoint.json",
           SH_ROW_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return sh_rows + [row]


# ---------------------- the carrier source re-pins ----------------------------

def build_r3m_v4(src):
    """R3M registrar (ART-P07-0034) v3 -> v4: THE DIAGNOSTIC ERRATUM — the
    FATAL message literal aligned with the actual expectation 12 (the
    comparison logic untouched; the live pins of this frozen-stale verify are
    NOT touched, per the R3T precedent)."""
    return _sub1(src, FATAL_OLD, FATAL_NEW, "r3m fatal msg")


def build_r3o_v6(src):
    """R3O registrar (ART-P07-0036) v5 -> v6: the diagnostic erratum + the
    live shallow-verify pins move to the S-030 state (the self row v6, the
    036 v86/SNAP86_DESC pin, the ck pointer/plan, the VR follow tail, the
    registry tail/row counts). Every VERIFY FAIL assertion and PASS-message
    literal audited."""
    src = _sub1(src, FATAL_OLD, FATAL_NEW, "r3o fatal msg")
    src = _sub1(src, '\nSNAP_VER_NEW = "85"\n', '\nSNAP_VER_NEW = "86"\n',
                "r3o snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3937      # 3936 + 1 (the R3T self row; the B23 delivery rows re-pinned in place)",
                '\nFINAL_ROWS = 3938      # 3937 + 1 (the R3U self row; the erratum cascade rows re-pinned in place)',
                "r3o final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 110    # 109 + this round's session row",
                "\nSH_ROWS_FINAL = 111    # 110 + this round's session row",
                "r3o sh rows def")
    src = _sub1(src,
                'if self_row is None or self_row[10] != "5" or self_row[12] != DIRRECT_R3T_SESSION',
                'if self_row is None or self_row[10] != "6" or self_row[12] != DIRRECT_R3U_SESSION',
                "r3o self pin ver")
    src = _sub1(src,
                'or not self_row[13].endswith(R3O_V5_SUFFIX) \\',
                'or not self_row[13].endswith(R3O_R3U_SUFFIX) \\',
                "r3o self pin suffix")
    src = _sub1(src,
                '        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v5 {DIRRECT_R3T_SESSION} "\n                 "reg==disk state (the R3S re-pin)")',
                '        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v6 {DIRRECT_R3U_SESSION} "\n                 "reg==disk state (the R3U re-pin)")',
                "r3o self pin msg")
    src = _sub1(src,
                '            or ar[-1][0] != "ART-P07-0041":\n        sys.exit(f"VERIFY FAIL: registry not at the R3O terminal state "',
                '            or ar[-1][0] != "ART-P07-0042":\n        sys.exit(f"VERIFY FAIL: registry not at the R3U terminal state "',
                "r3o ar tail")
    src = _sub1(src,
                'r36[13] != SNAP85_DESC:',
                'r36[13] != SNAP86_DESC:',
                "r3o 036 desc pin")
    src = _sub1(src,
                'if ck.get("last_session_id") != DIRRECT_R3T_SESSION or not sh or not sh[-1]',
                'if ck.get("last_session_id") != DIRRECT_R3U_SESSION or not sh or not sh[-1]',
                "r3o ck ptr pin")
    src = _sub1(src,
                'or sh[-1][0] != DIRRECT_R3T_SESSION:',
                'or sh[-1][0] != DIRRECT_R3U_SESSION:',
                "r3o sh tail pin")
    src = _sub1(src,
                'if ck.get("next_session_plan") != R3T_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3U_CK_NEXT_PLAN:',
                "r3o ck plan pin")
    src = _sub1(src,
                'not _v2[0][15].endswith(R3T_VAL002_FOLLOW)',
                'not _v2[0][15].endswith(R3U_VAL002_FOLLOW)',
                "r3o vr endswith pin")
    # the R3U constants block (appended after the R3T constants; nothing removed)
    src = _sub1(src,
                "MF_R3T_PREFIX = ' P07-B23 B23 batch-1 delivery (S-20261201-029'\n",
                "MF_R3T_PREFIX = ' P07-B23 B23 batch-1 delivery (S-20261201-029'\n\n"
                '# ---- R3U (the P07-B23 erratum round) constants, added by the R3U round ----\n'
                'DIRRECT_R3U_SESSION = "S-20261201-030"\n'
                'R3U_VAL002_FOLLOW = \'；executed_at 跟随 v86 快照（P07-B23/S-20261201-030 R3U 勘误轮）\'\n'
                f'SNAP86_DESC = {SNAP86_DESC!r}\n'
                f'R3U_CK_NEXT_PLAN = {R3U_CK_NEXT_PLAN!r}\n'
                f'R3O_R3U_SUFFIX = {R3O_R3U_SUFFIX!r}\n',
                "r3o constants")
    # the PASS message literals
    src = _sub1(src,
                'f"appended, reg==disk); the self row ART-P07-0036 (v5, reg==disk, the R3T re-pin); "',
                'f"appended, reg==disk); the self row ART-P07-0036 (v6, reg==disk, the R3U re-pin); "',
                "r3o msg self phrase")
    src = _sub1(src,
                'f"registry {FINAL_ROWS} rows tail \\"ART-P07-0041\\"; 036 v{SNAP_VER_NEW} "',
                'f"registry {FINAL_ROWS} rows tail \\"ART-P07-0042\\"; 036 v{SNAP_VER_NEW} "',
                "r3o msg rows tail")
    src = _sub1(src,
                'checkpoint pointer {DIRRECT_R3T_SESSION} == "',
                'checkpoint pointer {DIRRECT_R3U_SESSION} == "',
                "r3o msg ck phrase")
    src = _sub1(src,
                'f"the untouched carriers 0017..0029+0035 byte-pinned at their "',
                'f"the untouched carriers 0017..0029+0035 byte-pinned (0034 follows its re-pinned row, "',
                "r3o msg untouched phrase")
    return src


def build_r3p_v5(src):
    """R3P registrar (ART-P07-0038) v4 -> v5: the diagnostic erratum + the
    live shallow-verify pins move to the S-030 state (the self row v5, the
    R3O row v6, the 036 v86 pin, the ck pointer/plan, the VR follow tail)."""
    src = _sub1(src, FATAL_OLD, FATAL_NEW, "r3p fatal msg")
    src = _sub1(src, '\nSNAP_VER_NEW = "85"\n', '\nSNAP_VER_NEW = "86"\n',
                "r3p snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3937      # 3936 + 1 (the R3T self row; the B23 delivery rows re-pinned in place)",
                '\nFINAL_ROWS = 3938      # 3937 + 1 (the R3U self row; the erratum cascade rows re-pinned in place)',
                "r3p final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 110    # 109 + this round's session row",
                "\nSH_ROWS_FINAL = 111    # 110 + this round's session row",
                "r3p sh rows def")
    src = _sub1(src,
                'if self_row is None or self_row[10] != "4" or self_row[12] != DIRRECT_R3T_SESSION',
                'if self_row is None or self_row[10] != "5" or self_row[12] != DIRRECT_R3U_SESSION',
                "r3p self pin ver")
    src = _sub1(src,
                'or not self_row[13].endswith(R3P_V4_SUFFIX) \\',
                'or not self_row[13].endswith(R3P_R3U_SUFFIX) \\',
                "r3p self pin suffix")
    src = _sub1(src,
                '        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v4 {DIRRECT_R3T_SESSION} "\n                 "reg==disk state (the R3T re-pin)")',
                '        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v5 {DIRRECT_R3U_SESSION} "\n                 "reg==disk state (the R3U re-pin)")',
                "r3p self pin msg")
    src = _sub1(src,
                '            or ar[-1][0] != "ART-P07-0041":\n        sys.exit(f"VERIFY FAIL: registry not at the R3S terminal state (the R3S re-pin target) "',
                '            or ar[-1][0] != "ART-P07-0042":\n        sys.exit(f"VERIFY FAIL: registry not at the R3U terminal state (the R3U re-pin target) "',
                "r3p ar tail")
    src = _sub1(src,
                'if ro is None or ro[10] != "5" or ro[12] != DIRRECT_R3T_SESSION',
                'if ro is None or ro[10] != "6" or ro[12] != DIRRECT_R3U_SESSION',
                "r3p ro pin ver")
    src = _sub1(src,
                'or not ro[13].endswith(R3O_V5_SUFFIX) \\',
                'or not ro[13].endswith(R3O_R3U_SUFFIX) \\',
                "r3p ro pin suffix")
    src = _sub1(src,
                '        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v5 {DIRRECT_R3T_SESSION} "',
                '        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v6 {DIRRECT_R3U_SESSION} "',
                "r3p ro pin msg")
    src = _sub1(src,
                'r36[13] != SNAP85_DESC:',
                'r36[13] != SNAP86_DESC:',
                "r3p 036 desc pin")
    src = _sub1(src,
                'if ck.get("last_session_id") != DIRRECT_R3T_SESSION or not sh or not sh[-1]',
                'if ck.get("last_session_id") != DIRRECT_R3U_SESSION or not sh or not sh[-1]',
                "r3p ck ptr pin")
    src = _sub1(src,
                'or sh[-1][0] != DIRRECT_R3T_SESSION:',
                'or sh[-1][0] != DIRRECT_R3U_SESSION:',
                "r3p sh tail pin")
    src = _sub1(src,
                'if ck.get("next_session_plan") != R3T_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3U_CK_NEXT_PLAN:',
                "r3p ck plan pin")
    src = _sub1(src,
                'not _v2[0][15].endswith(R3T_VAL002_FOLLOW)',
                'not _v2[0][15].endswith(R3U_VAL002_FOLLOW)',
                "r3p vr endswith pin")
    # the R3U constants block (appended after the R3T constants; nothing removed)
    src = _sub1(src,
                "MF_R3T_PREFIX = ' P07-B23 B23 batch-1 delivery (S-20261201-029'\n",
                "MF_R3T_PREFIX = ' P07-B23 B23 batch-1 delivery (S-20261201-029'\n\n"
                '# ---- R3U (the P07-B23 erratum round) constants, added by the R3U round ----\n'
                'DIRRECT_R3U_SESSION = "S-20261201-030"\n'
                'R3U_VAL002_FOLLOW = \'；executed_at 跟随 v86 快照（P07-B23/S-20261201-030 R3U 勘误轮）\'\n'
                f'SNAP86_DESC = {SNAP86_DESC!r}\n'
                f'R3U_CK_NEXT_PLAN = {R3U_CK_NEXT_PLAN!r}\n'
                f'R3P_R3U_SUFFIX = {R3P_R3U_SUFFIX!r}\n'
                f'R3O_R3U_SUFFIX = {R3O_R3U_SUFFIX!r}\n',
                "r3p constants")
    # the PASS message literals
    src = _sub1(src,
                'f"0031/0033 at v3 + 0036 v5/0038 v4 (the R3T re-pin) reg==disk; the self row ART-P07-0038 (v4, "',
                'f"0031/0033 at v3 + 0036 v6/0038 v5 (the R3U re-pin) reg==disk; the self row ART-P07-0038 (v5, "',
                "r3p msg self phrase")
    src = _sub1(src,
                'f"reg==disk); registry {FINAL_ROWS} rows tail \\"ART-P07-0041\\"; 036 "',
                'f"reg==disk); registry {FINAL_ROWS} rows tail \\"ART-P07-0042\\"; 036 "',
                "r3p msg rows tail")
    src = _sub1(src,
                'f"pointer {DIRRECT_R3T_SESSION} == the session_history tail ({SH_ROWS_FINAL} "',
                'f"pointer {DIRRECT_R3U_SESSION} == the session_history tail ({SH_ROWS_FINAL} "',
                "r3p msg ck phrase")
    src = _sub1(src,
                'f"(R3M re-pinned v3, disclosed); log.go/MOD-008.json zero-touch; the depth-switch "',
                'f"(R3M re-pinned v4 in the R3U diagnostic erratum, disclosed); log.go/MOD-008.json zero-touch; the depth-switch "',
                "r3p msg untouched")
    return src


def build_r3r_v4(src):
    """R3R registrar (ART-P07-0039) v3 -> v4: the live shallow-verify pins move
    to the S-030 state (the self row v4, the R3P row v5, the R3O row v6, the
    036 v86 pin, the ck pointer/plan, the VR follow tail)."""
    src = _sub1(src, '\nSNAP_VER_PREV = "84"\n', '\nSNAP_VER_PREV = "85"\n',
                "r3r snap prev def")
    src = _sub1(src, '\nSNAP_VER_NEW = "85"\n', '\nSNAP_VER_NEW = "86"\n',
                "r3r snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3937      # 3936 + 1 (the R3T self row; the B23 delivery rows re-pinned in place)",
                '\nFINAL_ROWS = 3938      # 3937 + 1 (the R3U self row; the erratum cascade rows re-pinned in place)',
                "r3r final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 110    # 109 + this round's session row",
                "\nSH_ROWS_FINAL = 111    # 110 + this round's session row",
                "r3r sh rows def")
    src = _sub1(src,
                '            or ar[-1][0] != "ART-P07-0041":\n        sys.exit(f"VERIFY FAIL: registry not at the R3S terminal state (the R3S re-pin target) "',
                '            or ar[-1][0] != "ART-P07-0042":\n        sys.exit(f"VERIFY FAIL: registry not at the R3U terminal state (the R3U re-pin target) "',
                "r3r ar tail")
    src = _sub1(src,
                'if self_row is None or self_row[10] != "3" or self_row[12] != DIRRECT_R3T_SESSION \\',
                'if self_row is None or self_row[10] != "4" or self_row[12] != DIRRECT_R3U_SESSION \\',
                "r3r self pin ver")
    src = _sub1(src,
                'or not self_row[13].endswith(R3R_V3_SUFFIX) \\',
                'or not self_row[13].endswith(R3R_R3U_SUFFIX) \\',
                "r3r self pin suffix")
    src = _sub1(src,
                '        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R3T_SESSION} "\n                 "reg==disk state (the R3T re-pin)")',
                '        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v4 {DIRRECT_R3U_SESSION} "\n                 "reg==disk state (the R3U re-pin)")',
                "r3r self pin msg")
    src = _sub1(src,
                'if rp is None or rp[10] != "4" or rp[12] != DIRRECT_R3T_SESSION',
                'if rp is None or rp[10] != "5" or rp[12] != DIRRECT_R3U_SESSION',
                "r3r rp pin ver")
    src = _sub1(src,
                'or not rp[13].endswith(R3P_V4_SUFFIX) \\',
                'or not rp[13].endswith(R3P_R3U_SUFFIX) \\',
                "r3r rp pin suffix")
    src = _sub1(src,
                '        sys.exit(f"VERIFY FAIL: {R3P_SELF_ART} not at the v4 {DIRRECT_R3T_SESSION} "',
                '        sys.exit(f"VERIFY FAIL: {R3P_SELF_ART} not at the v5 {DIRRECT_R3U_SESSION} "',
                "r3r rp pin msg")
    src = _sub1(src,
                'if ro is None or ro[10] != "5" or ro[12] != DIRRECT_R3T_SESSION',
                'if ro is None or ro[10] != "6" or ro[12] != DIRRECT_R3U_SESSION',
                "r3r ro pin ver")
    src = _sub1(src,
                'or not ro[13].endswith(R3O_V5_SUFFIX) \\',
                'or not ro[13].endswith(R3O_R3U_SUFFIX) \\',
                "r3r ro pin suffix")
    src = _sub1(src,
                '        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v5 {DIRRECT_R3T_SESSION} "',
                '        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v6 {DIRRECT_R3U_SESSION} "',
                "r3r ro pin msg")
    src = _sub1(src,
                'r36[13] != SNAP85_DESC:',
                'r36[13] != SNAP86_DESC:',
                "r3r 036 desc pin")
    src = _sub1(src,
                'if ck.get("last_session_id") != DIRRECT_R3T_SESSION or not sh or not sh[-1]',
                'if ck.get("last_session_id") != DIRRECT_R3U_SESSION or not sh or not sh[-1]',
                "r3r ck ptr pin")
    src = _sub1(src,
                'or sh[-1][0] != DIRRECT_R3T_SESSION:',
                'or sh[-1][0] != DIRRECT_R3U_SESSION:',
                "r3r sh tail pin")
    src = _sub1(src,
                'if ck.get("next_session_plan") != R3T_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3U_CK_NEXT_PLAN:',
                "r3r ck plan pin")
    src = _sub1(src,
                'not _v2[0][15].endswith(R3T_VAL002_FOLLOW)',
                'not _v2[0][15].endswith(R3U_VAL002_FOLLOW)',
                "r3r vr endswith pin")
    # the R3U constants block (appended after the R3T constants; nothing removed)
    src = _sub1(src,
                "MF_R3T_PREFIX = ' P07-B23 B23 batch-1 delivery (S-20261201-029'\n",
                "MF_R3T_PREFIX = ' P07-B23 B23 batch-1 delivery (S-20261201-029'\n\n"
                '# ---- R3U (the P07-B23 erratum round) constants, added by the R3U round ----\n'
                'DIRRECT_R3U_SESSION = "S-20261201-030"\n'
                'R3U_VAL002_FOLLOW = \'；executed_at 跟随 v86 快照（P07-B23/S-20261201-030 R3U 勘误轮）\'\n'
                f'SNAP86_DESC = {SNAP86_DESC!r}\n'
                f'R3U_CK_NEXT_PLAN = {R3U_CK_NEXT_PLAN!r}\n'
                f'R3R_R3U_SUFFIX = {R3R_R3U_SUFFIX!r}\n'
                f'R3P_R3U_SUFFIX = {R3P_R3U_SUFFIX!r}\n'
                f'R3O_R3U_SUFFIX = {R3O_R3U_SUFFIX!r}\n',
                "r3r constants")
    # the PASS message literals
    src = _sub1(src,
                'f"recomputed; 0036 v5 / 0038 v4 reg==disk (the R3O stale-pin repair "\n          f"disclosed); the self row ART-P07-0039 (v3, reg==disk, the R3T re-pin); registry "\n          f"{FINAL_ROWS} rows tail \\"ART-P07-0041\\"; 036 v{SNAP_VER_NEW} ({FINAL_ROWS} "',
                'f"recomputed; 0036 v6 / 0038 v5 reg==disk (the R3U erratum re-pin "\n          f"disclosed); the self row ART-P07-0039 (v4, reg==disk, the R3U re-pin); registry "\n          f"{FINAL_ROWS} rows tail \\"ART-P07-0042\\"; 036 v{SNAP_VER_NEW} ({FINAL_ROWS} "',
                "r3r msg rows tail")
    src = _sub1(src,
                'checkpoint pointer {DIRRECT_R3T_SESSION} == the "',
                'checkpoint pointer {DIRRECT_R3U_SESSION} == the "',
                "r3r msg ck phrase")
    src = _sub1(src,
                'f"R3N and earlier carriers byte-untouched (R3M re-pinned v3, disclosed); "',
                'f"R3N and earlier carriers byte-untouched (R3M re-pinned v4 in the R3U diagnostic erratum, disclosed); "',
                "r3r msg untouched")
    return src


def build_r3s_v3(src):
    """R3S registrar (ART-P07-0040) v2 -> v3: the live shallow-verify pins move
    to the S-030 state (the self row v3, the R3R row v4, the R3P row v5, the
    R3O row v6, the 036 v86 pin, the ck pointer/plan, the VR follow tail)."""
    src = _sub1(src, '\nSNAP_VER_PREV = "84"\n', '\nSNAP_VER_PREV = "85"\n',
                "r3s snap prev def")
    src = _sub1(src, '\nSNAP_VER_NEW = "85"\n', '\nSNAP_VER_NEW = "86"\n',
                "r3s snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3937      # 3936 + 1 (the R3T self row; the B23 delivery rows re-pinned in place)",
                '\nFINAL_ROWS = 3938      # 3937 + 1 (the R3U self row; the erratum cascade rows re-pinned in place)',
                "r3s final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 110    # 109 + this round's session row",
                "\nSH_ROWS_FINAL = 111    # 110 + this round's session row",
                "r3s sh rows def")
    src = _sub1(src,
                '            or ar[-1][0] != "ART-P07-0041":\n        sys.exit(f"VERIFY FAIL: registry not at the R3T terminal state (the R3T re-pin target) "',
                '            or ar[-1][0] != "ART-P07-0042":\n        sys.exit(f"VERIFY FAIL: registry not at the R3U terminal state (the R3U re-pin target) "',
                "r3s ar tail")
    src = _sub1(src,
                'if self_row is None or self_row[10] != "2" or self_row[12] != DIRRECT_R3T_SESSION \\',
                'if self_row is None or self_row[10] != "3" or self_row[12] != DIRRECT_R3U_SESSION \\',
                "r3s self pin ver")
    src = _sub1(src,
                'or not self_row[13].endswith(R3S_V2_SUFFIX) \\',
                'or not self_row[13].endswith(R3S_R3U_SUFFIX) \\',
                "r3s self pin suffix")
    src = _sub1(src,
                '        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3T_SESSION} "\n                 "reg==disk state (the R3T re-pin)")',
                '        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R3U_SESSION} "\n                 "reg==disk state (the R3U re-pin)")',
                "r3s self pin msg")
    src = _sub1(src,
                'if rr is None or rr[10] != "3" or rr[12] != DIRRECT_R3T_SESSION \\',
                'if rr is None or rr[10] != "4" or rr[12] != DIRRECT_R3U_SESSION \\',
                "r3s rr pin ver")
    src = _sub1(src,
                'or not rr[13].endswith(R3R_V3_SUFFIX) \\',
                'or not rr[13].endswith(R3R_R3U_SUFFIX) \\',
                "r3s rr pin suffix")
    src = _sub1(src,
                '        sys.exit(f"VERIFY FAIL: {R3R_SELF_ART} not at the v3 {DIRRECT_R3T_SESSION} "',
                '        sys.exit(f"VERIFY FAIL: {R3R_SELF_ART} not at the v4 {DIRRECT_R3U_SESSION} "',
                "r3s rr pin msg")
    src = _sub1(src,
                'if rp is None or rp[10] != "4" or rp[12] != DIRRECT_R3T_SESSION \\',
                'if rp is None or rp[10] != "5" or rp[12] != DIRRECT_R3U_SESSION \\',
                "r3s rp pin ver")
    src = _sub1(src,
                'or not rp[13].endswith(R3P_V4_SUFFIX) \\',
                'or not rp[13].endswith(R3P_R3U_SUFFIX) \\',
                "r3s rp pin suffix")
    src = _sub1(src,
                '        sys.exit(f"VERIFY FAIL: {R3P_SELF_ART} not at the v4 {DIRRECT_R3T_SESSION} "',
                '        sys.exit(f"VERIFY FAIL: {R3P_SELF_ART} not at the v5 {DIRRECT_R3U_SESSION} "',
                "r3s rp pin msg")
    src = _sub1(src,
                'if ro is None or ro[10] != "5" or ro[12] != DIRRECT_R3T_SESSION \\',
                'if ro is None or ro[10] != "6" or ro[12] != DIRRECT_R3U_SESSION \\',
                "r3s ro pin ver")
    src = _sub1(src,
                'or not ro[13].endswith(R3O_V5_SUFFIX) \\',
                'or not ro[13].endswith(R3O_R3U_SUFFIX) \\',
                "r3s ro pin suffix")
    src = _sub1(src,
                '        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v5 {DIRRECT_R3T_SESSION} "',
                '        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v6 {DIRRECT_R3U_SESSION} "',
                "r3s ro pin msg")
    src = _sub1(src,
                'r36[13] != SNAP85_DESC:',
                'r36[13] != SNAP86_DESC:',
                "r3s 036 desc pin")
    src = _sub1(src,
                'if ck.get("last_session_id") != DIRRECT_R3T_SESSION or not sh or not sh[-1] \\',
                'if ck.get("last_session_id") != DIRRECT_R3U_SESSION or not sh or not sh[-1] \\',
                "r3s ck ptr pin")
    src = _sub1(src,
                'or sh[-1][0] != DIRRECT_R3T_SESSION:',
                'or sh[-1][0] != DIRRECT_R3U_SESSION:',
                "r3s sh tail pin")
    src = _sub1(src,
                'if ck.get("next_session_plan") != R3T_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3U_CK_NEXT_PLAN:',
                "r3s ck plan pin")
    src = _sub1(src,
                'not _v2[0][15].endswith(R3T_VAL002_FOLLOW)',
                'not _v2[0][15].endswith(R3U_VAL002_FOLLOW)',
                "r3s vr endswith pin")
    # the R3U constants block (appended after the R3T constants; nothing removed)
    src = _sub1(src,
                "MF_R3T_PREFIX = ' P07-B23 B23 batch-1 delivery (S-20261201-029'\n",
                "MF_R3T_PREFIX = ' P07-B23 B23 batch-1 delivery (S-20261201-029'\n\n"
                '# ---- R3U (the P07-B23 erratum round) constants, added by the R3U round ----\n'
                'DIRRECT_R3U_SESSION = "S-20261201-030"\n'
                'R3U_VAL002_FOLLOW = \'；executed_at 跟随 v86 快照（P07-B23/S-20261201-030 R3U 勘误轮）\'\n'
                f'SNAP86_DESC = {SNAP86_DESC!r}\n'
                f'R3U_CK_NEXT_PLAN = {R3U_CK_NEXT_PLAN!r}\n'
                f'R3S_R3U_SUFFIX = {R3S_R3U_SUFFIX!r}\n'
                f'R3R_R3U_SUFFIX = {R3R_R3U_SUFFIX!r}\n'
                f'R3P_R3U_SUFFIX = {R3P_R3U_SUFFIX!r}\n'
                f'R3O_R3U_SUFFIX = {R3O_R3U_SUFFIX!r}\n',
                "r3s constants")
    # the PASS message literals
    src = _sub1(src,
                'f"the R3R/R3P/R3O/R3M carriers re-pinned by R3T (0039 v3 / 0038 v4 "\n          f"/ 0036 v5 / 0034 v3 — the R3M state-coupling update disclosed; "\n          f"every VERIFY FAIL assertion + PASS literal audited); the self "\n          f"row ART-P07-0040 (v2, reg==disk, the R3T re-pin); registry "\n          f"{FINAL_ROWS} rows tail \\"ART-P07-0041\\"; 036 v{SNAP_VER_NEW} "\n          f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer "\n          f"{DIRRECT_R3T_SESSION} == the session_history tail ({SH_ROWS_FINAL} "',
                'f"the R3R/R3P/R3O/R3M carriers re-pinned by R3U (0039 v4 / 0038 v5 "\n          f"/ 0036 v6 / 0034 v4 — the R3U diagnostic-message erratum cascade; "\n          f"every VERIFY FAIL assertion + PASS literal audited); the self "\n          f"row ART-P07-0040 (v3, reg==disk, the R3U re-pin); registry "\n          f"{FINAL_ROWS} rows tail \\"ART-P07-0042\\"; 036 v{SNAP_VER_NEW} "\n          f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer "\n          f"{DIRRECT_R3U_SESSION} == the session_history tail ({SH_ROWS_FINAL} "',
                "r3s msg carriers phrase")
    src = _sub1(src,
                'f"follows v{SNAP_VER_NEW}; checkpoint last_session_id={DIRRECT_R3T_SESSION} "',
                'f"follows v{SNAP_VER_NEW}; checkpoint last_session_id={DIRRECT_R3U_SESSION} "',
                "r3s msg prod print")
    return src


def build_r3t_v2(src):
    """R3T registrar (ART-P07-0041) v1 -> v2: the live shallow-verify pins move
    to the S-030 state (the self row v2, the CARRIERS rows at the R3U
    versions, the 036 v86 pin, the ck pointer/plan, the VR follow tail, the
    registry tail)."""
    src = _sub1(src, '\nSNAP_VER_PREV = "84"\n', '\nSNAP_VER_PREV = "85"\n',
                "r3t snap prev def")
    src = _sub1(src, '\nSNAP_VER_NEW = "85"\n', '\nSNAP_VER_NEW = "86"\n',
                "r3t snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3937      # 3936 + 1 (this script's self row; the deliverable/carrier rows re-pinned in place)",
                '\nFINAL_ROWS = 3938      # 3937 + 1 (the R3U self row; the erratum cascade rows re-pinned in place)',
                "r3t final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 110    # 109 + this round's session row",
                "\nSH_ROWS_FINAL = 111    # 110 + this round's session row",
                "r3t sh rows def")
    src = _sub1(src,
                '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != SELF_ART:\n        sys.exit(f"VERIFY FAIL: registry not at the R3T terminal state "',
                '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0042":\n        sys.exit(f"VERIFY FAIL: registry not at the R3U terminal state "',
                "r3t ar tail")
    src = _sub1(src,
                '                 f"{FINAL_ROWS} / {SELF_ART})")',
                '                 f"{FINAL_ROWS} / \\"ART-P07-0042\\")")',
                "r3t ar tail msg")
    src = _sub1(src,
                '    if self_row is None or self_row[10] != "1" or self_row[12] != SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} "\n                 "reg==disk state")',
                '    if self_row is None or self_row[10] != "2" or self_row[12] != DIRRECT_R3U_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3T_R3U_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3U_SESSION} "\n                 "reg==disk state (the R3U re-pin)")',
                "r3t self pin")
    src = _sub1(src,
                '    if rs is None or rs[10] != "2" or rs[12] != SESSION \\\n            or rs[6] != R3S_SCRIPT \\\n            or not rs[13].endswith(R3S_V2_SUFFIX) \\\n            or rs[9] != hashlib.sha256(rs_blob).hexdigest() \\\n            or rs[8] != str(len(rs_blob)):\n        sys.exit(f"VERIFY FAIL: {R3S_SELF_ART} not at the v2 {SESSION} "\n                 "reg==disk state (the R3T re-pin)")',
                '    if rs is None or rs[10] != "3" or rs[12] != DIRRECT_R3U_SESSION \\\n            or rs[6] != R3S_SCRIPT \\\n            or not rs[13].endswith(R3S_R3U_SUFFIX) \\\n            or rs[9] != hashlib.sha256(rs_blob).hexdigest() \\\n            or rs[8] != str(len(rs_blob)):\n        sys.exit(f"VERIFY FAIL: {R3S_SELF_ART} not at the v3 {DIRRECT_R3U_SESSION} "\n                 "reg==disk state (the R3U re-pin)")',
                "r3t rs pin")
    src = _sub1(src,
                'CARRIERS = (\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_V2_SUFFIX, "1"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_V3_SUFFIX, "2"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_V4_SUFFIX, "3"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_V5_SUFFIX, "4"),\n    ("ART-P07-0034", R3M_SCRIPT, R3M_V3_SUFFIX, "2"),\n)',
                'CARRIERS = (\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_R3U_SUFFIX, "2"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_R3U_SUFFIX, "3"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_R3U_SUFFIX, "4"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_R3U_SUFFIX, "5"),\n    ("ART-P07-0034", R3M_SCRIPT, R3M_R3U_SUFFIX, "3"),\n)',
                "r3t carriers")
    src = _sub1(src,
                '        if r is None or r[10] != want_v or r[12] != SESSION \\',
                '        if r is None or r[10] != want_v or r[12] != DIRRECT_R3U_SESSION \\',
                "r3t carriers loop session")
    src = _sub1(src,
                '            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {SESSION} "',
                '            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3U_SESSION} "',
                "r3t carriers loop msg")
    src = _sub1(src,
                '    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP85_DESC:\n        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")\n    if r36[8] != str(os.path.getsize(snap_path)) \\',
                '    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP86_DESC:\n        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")\n    if r36[8] != str(os.path.getsize(snap_path)) \\',
                "r3t 036 desc pin")
    src = _sub1(src,
                '    if ck.get("last_session_id") != SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != SESSION:',
                '    if ck.get("last_session_id") != DIRRECT_R3U_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3U_SESSION:',
                "r3t ck ptr pin")
    src = _sub1(src,
                '    if ck.get("next_session_plan") != R3T_CK_NEXT_PLAN:\n        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")',
                '    if ck.get("next_session_plan") != R3U_CK_NEXT_PLAN:\n        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")',
                "r3t ck plan pin")
    src = _sub1(src,
                '            or not _v2[0][15].endswith(R3T_VAL002_FOLLOW) \\\n            or R3S_VAL002_FOLLOW not in _v2[0][15]:',
                '            or not _v2[0][15].endswith(R3U_VAL002_FOLLOW) \\\n            or R3S_VAL002_FOLLOW not in _v2[0][15]:',
                "r3t vr endswith pin")
    # the R3U constants block (appended after the R3T constants; nothing removed)
    src = _sub1(src,
                'CK_R3T_PREFIX = " P07-B23 B23 首批交付轮（" + SESSION\n',
                'CK_R3T_PREFIX = " P07-B23 B23 首批交付轮（" + SESSION\n\n'
                '# ---- R3U (the P07-B23 erratum round) constants, added by the R3U round ----\n'
                'DIRRECT_R3U_SESSION = "S-20261201-030"\n'
                'R3U_VAL002_FOLLOW = \'；executed_at 跟随 v86 快照（P07-B23/S-20261201-030 R3U 勘误轮）\'\n'
                f'SNAP86_DESC = {SNAP86_DESC!r}\n'
                f'R3U_CK_NEXT_PLAN = {R3U_CK_NEXT_PLAN!r}\n'
                f'R3T_R3U_SUFFIX = {R3T_R3U_SUFFIX!r}\n'
                f'R3S_R3U_SUFFIX = {R3S_R3U_SUFFIX!r}\n'
                f'R3R_R3U_SUFFIX = {R3R_R3U_SUFFIX!r}\n'
                f'R3P_R3U_SUFFIX = {R3P_R3U_SUFFIX!r}\n'
                f'R3O_R3U_SUFFIX = {R3O_R3U_SUFFIX!r}\n'
                f'R3M_R3U_SUFFIX = {R3M_R3U_SUFFIX!r}\n',
                "r3t constants")
    # the PASS message literals
    src = _sub1(src,
                'f"P07-B23); the five carriers re-pinned (0040 v2 / 0039 v3 / 0038 v4 "\n          f"/ 0036 v5 / 0034 v3 — the R3M state-coupling update disclosed; every "\n          f"VERIFY FAIL assertion + PASS literal audited); the self row "\n          f"ART-P07-0041 (v1, "\n          f"reg==disk); registry {FINAL_ROWS} rows tail {SELF_ART}; 036 "',
                'f"P07-B23); the six erratum rows re-pinned by R3U (0040 v3 / 0039 v4 "\n          f"/ 0038 v5 / 0036 v6 / 0034 v4 — the diagnostic-message erratum cascade; every "\n          f"VERIFY FAIL assertion + PASS literal audited); the self row "\n          f"ART-P07-0041 (v2, the R3U re-pin, "\n          f"reg==disk); registry {FINAL_ROWS} rows tail \\"ART-P07-0042\\"; 036 "',
                "r3t msg carriers phrase")
    src = _sub1(src,
                'f"follows v{SNAP_VER_NEW}; checkpoint last_session_id={SESSION} "\n          f"(== the session_history tail), current_batch_id=P07-B23 (kept), "\n          f"last_completed_task_id=P07-B23 (flipped); R3N and earlier "\n          f"carriers byte-untouched (R3M updated per the disclosed coupling); "',
                'f"follows v{SNAP_VER_NEW}; checkpoint last_session_id={DIRRECT_R3U_SESSION} "\n          f"(== the session_history tail), current_batch_id=P07-B23 (kept), "\n          f"last_completed_task_id=P07-B23 (kept at the R3U erratum round); R3N and earlier "\n          f"carriers byte-untouched (R3M re-pinned v4 in the R3U diagnostic erratum); "',
                "r3t msg ck phrase")
    return src


BUILDERS = (
    (R3M_SCRIPT, build_r3m_v4, R3M_ART),
    (R3O_SCRIPT, build_r3o_v6, R3O_SELF_ART),
    (R3P_SCRIPT, build_r3p_v5, R3P_SELF_ART),
    (R3R_SCRIPT, build_r3r_v4, R3R_SELF_ART),
    (R3S_SCRIPT, build_r3s_v3, R3S_SELF_ART),
    (R3T_SCRIPT, build_r3t_v2, R3T_SELF_ART),
)

# the spent-needle markers the production precheck refuses on
CARRIER_SPENT_MARKERS = {
    R3M_SCRIPT: (FATAL_NEW.strip(","),),
    R3O_SCRIPT: ("DIRRECT_R3U_SESSION", FATAL_NEW.strip(",")),
    R3P_SCRIPT: ("DIRRECT_R3U_SESSION", FATAL_NEW.strip(",")),
    R3R_SCRIPT: ("DIRRECT_R3U_SESSION",),
    R3S_SCRIPT: ("DIRRECT_R3U_SESSION",),
    R3T_SCRIPT: ("DIRRECT_R3U_SESSION",),
}

# (aid, path, new suffix, want_pre_v) — the erratum cascade carrier rows
CARRIERS = (
    (R3O_SELF_ART, R3O_SCRIPT, R3O_V11_SUFFIX, "10"),
    (R3P_SELF_ART, R3P_SCRIPT, R3P_V10_SUFFIX, "9"),
    (R3R_SELF_ART, R3R_SCRIPT, R3R_V9_SUFFIX, "8"),
    (R3S_SELF_ART, R3S_SCRIPT, R3S_V8_SUFFIX, "7"),
    (R3T_SELF_ART, R3T_SCRIPT, R3T_V7_SUFFIX, "6"),
)
UNTOUCHED_IDS = ("ART-P07-0017", "ART-P07-0018", "ART-P07-0019", "ART-P07-0020",
                 "ART-P07-0021", "ART-P07-0022", "ART-P07-0023", "ART-P07-0024",
                 "ART-P07-0025", "ART-P07-0026", "ART-P07-0027", "ART-P07-0028",
                 "ART-P07-0029", "ART-P07-0035")
FROZEN = (("ART-P07-0014", B21_SCRIPT),
          ("ART-P07-0015", "automation/scripts/p07_b21_r1_register.py"),
          ("ART-P07-0016", "automation/scripts/p07_b21_r2_register.py"))
# the deliverable/test rows re-pinned by earlier rounds — zero-touch here
STABLE_ROWS = (
    ("ART-P07-0030", LOG_GO, "1"),
    ("ART-P07-0031", INTID_GO, "5"),
    ("ART-P07-0032", MOD008_JSON, "1"),
    ("ART-P07-0033", MOD006_JSON, "5"),
    ("ART-P07-0037", INTID_TEST_GO, "5"),
)

SELF_DESC = ("P07-B23 R3U 勘误登记脚本：①外审两项勘误实施（均经主会话独立核实）：BT/PT P07-B23 行「bool 族缺省"
             "行为（缺省 true）」验收表述就地改为无歧义表述（IsFlagInnerBool 缺省 false——XOR EAX,EAX "
             "@0xd1a283/@0xd1a28b 冻结 DB 31c0）+勘误注记（语义面源码/MOD-006.json/报告零改动；module_tasks "
             "例外三 bool/P06 时代段落/session_history 已提交行正确不动）；r3m:555/r3o:541/r3p:487 FATAL 消息"
             "字面量 implemented=3→12（期望值逻辑零改动；r3n 3/3 自洽冻结面零触碰）；②级联重钉（经验定界）："
             "0034 v4/0036 v6/0038 v5（字节变更）+0039 v4/0040 v3/0041 v2（活载体 VERIFY FAIL 断言+PASS "
             "字面量全审计）+0042 自注册+036 快照 v85→v86（3938 行 0 drift）+VAL-P06-002 跟随 v86；checkpoint "
             "指针 S-20261201-030（勘误轮 last_completed_task_id 不翻转，current 保持 P07-B23/MOD-006）；不新开"
             " issue；r3m 冻结陈旧 verify FAIL 为 R3T 既定披露非本轮引入；深度开关语义不变（AGENTS §12.1：shallow "
             "默认不向下 spawn，full 递归 (R3T,R3S)，full 下探仍触及冻结陈旧 R3N 链——既定披露非全链 PASS）；"
             "③核验面：全链浅验证绿（r3u/r3t/r3s/r3r/r3p/r3o --verify+裸验证器全表 0 drift）；gofmt 不适用"
             "（无 Go 改动）；go build BLOCK（go.sum 未生成+DEP-082 内网模块，R07 编译验证属 P09——既有事项，"
             "不虚报编译过，测试未实际运行）。零触碰：function_progress/MOD-006.json/intid.go/intid_test.go/"
             "log.go/MOD-008.json/AGENTS.md/EVREG（788 行）/IT（103 行，061 OPEN created==updated）/冻结面 "
             "0014-0016/R3N 源码/UNTOUCHED 行（0017..0029+0035）/44 份 R3R 期报告行（v2）/go.mod/p03+p05 "
             "验证器/module_tasks；事务载体=一次性守卫（registry 行存在性判据）+严格前置状态断言+BaseException "
             "字节回滚+零触碰断言；自带 --self-test/--verify/--test-refusal")

CK_R3U_NOTE = (" P07-B23 R3U 勘误轮（" + SESSION + "，锚点 {T}）：外审（GitHub 静态审核，HEAD ecfc012）对 B23 "
 "首批交付两项修正，均经主会话独立核实属实，本登记轮实施：①语义表述勘误——BT/PT P07-B23 行验收文字「IsFlagInnerBool "
 "谓词语义与 bool 族缺省行为（缺省 true）核实」中「（缺省 true）」与事实矛盾（IsFlagInnerBool FUNC-0xd1a220 "
 "全部零值路径返回 false：缺键/nil/ContextIsNil 三路 XOR EAX,EAX @0xd1a283/@0xd1a28b，冻结 DB 字节 31c0），"
 "已就地改为「（IsFlagInnerBool 缺省 false，非「缺省 true」例外族）」并追加勘误注记；MOD-006.json/源码/报告"
 "语义本就正确零改动，module_tasks「例外三 bool 缺省 true」（IsRetrievalEmptyBool/IsPrivateBool/"
 "IsContentFilterBool，含 MOV EAX,1 返回）与本 checkpoint P06 时代段落指同三函数、均正确不动，session_history "
 "已提交行不动。②诊断信息同步——r3m:555/r3o:541/r3p:487 三处 FATAL 消息「expected total=88/implemented=3/"
 "placeholder=0」与各自实际期望值 12 不一致，消息字面量改 12（期望值逻辑零改动）；r3n 期望 3/消息 3 自洽属冻结面"
 "（R3N 及更早载体零触碰死规则）严禁触碰、未触碰。③级联重钉（经验测定界：改后逐个 --verify，凡因本次改动 FAIL "
 "的载体重钉直至全链浅验证绿）——字节变更三行 0034 v4/0036 v6/0038 v5+活载体 verify 断言级联 0039 v4/0040 v3/"
 "0041 v2（每处 VERIFY FAIL 断言+PASS 消息字面量逐一审计重定向，沿 R3P 不完整重钉教训）+0042 自注册；036 快照 "
 "v85→v86（3938 行 0 drift）+VAL-P06-002 跟随 v86；r3m 冻结陈旧 --verify FAIL 为 R3T 既有披露（期望 R3M 期"
 "终态 3931/0034），非本轮引入、不修复（沿 R3T 轮「R3M 冻结陈旧 verify 引脚不触碰」先例）。④B24 维持暂缓（沿 "
 "B22/B23 约束先例），待外审复审 R3U；不新开 issue（沿 B22-R5/B18-R1 先例，勘误 notes 落档）。零触碰："
 "function_progress/MOD-006.json/intid.go/intid_test.go/log.go/MOD-008.json/AGENTS.md/evidence_registry"
 "（788 行）/issue_tracker（103 行，061 OPEN created==updated）/冻结面 0014-0016/R3N 源码/UNTOUCHED 行"
 "（0017..0029+0035）/44 份 R3R 期报告行（v2）/go.mod/p03+p05 验证器/module_tasks。核验面：全链浅验证绿"
 "（r3u/r3t/r3s/r3r/r3p/r3o --verify 全 PASS+裸验证器全表 0 drift）；gofmt 不适用（无 Go 改动）；go build "
 "BLOCK（go.sum 未生成+DEP-082 内网模块——R07 属 P09 既有事项，如实记录，测试未实际运行）。本 checkpoint "
 "last_session_id=" + SESSION + "（恒等会话尾行）+current_batch_id=P07-B23（保持）+current_module_id="
 "MOD-006（保持）+last_completed_task_id=P07-B23（勘误轮不翻转）+next_session_plan 更新+notes 追加本段（历史"
 "段落零改写）；manifest status 不动，notes 追加英文段；S-20261201-030 会话行。")

MF_R3U_NOTE = (" P07-B23 R3U erratum round (" + SESSION + ", anchor {T}): two corrections from the external "
 "static review (GitHub, HEAD ecfc012), both independently verified by the main session, implemented as a "
 "registration round: (1) the wording erratum — the BT/PT P07-B23 acceptance text 'IsFlagInnerBool predicate "
 "semantics and the bool-family default behavior (default true) verified' contradicted the facts "
 "(IsFlagInnerBool FUNC-0xd1a220 returns FALSE on every zero-value path: the missing-key/nil/ContextIsNil "
 "routes XOR EAX,EAX @0xd1a283/@0xd1a28b, frozen DB bytes 31c0); the text was rewritten in place to "
 "'(IsFlagInnerBool defaults false, NOT a 「缺省 true」 exception member)' plus an erratum note; the semantic "
 "surfaces (the source, MOD-006.json, the P06-B15 reports) were already correct — zero changes there; "
 "module_tasks' 'exception three bools default true' (IsRetrievalEmptyBool/IsPrivateBool/IsContentFilterBool, "
 "MOV EAX,1 returns) and the P06-era checkpoint paragraph refer to those same three functions and stay "
 "untouched, as do the committed session_history rows. (2) the diagnostic sync — the FATAL literals at "
 "r3m:555 / r3o:541 / r3p:487 said 'expected total=88/implemented=3/placeholder=0' while each script's "
 "actual expectation is 12; the message literals now say 12 (the expectation LOGIC untouched); r3n (expects "
 "3, says 3, self-consistent) is a frozen face (R3N and earlier carriers zero-touch) and was NOT touched. "
 "(3) the cascade re-pin (the boundary determined empirically: after the edit every carrier's --verify ran; "
 "every carrier failing BECAUSE of this round was re-pinned at source level — every VERIFY FAIL assertion "
 "and PASS-message literal audited, per the R3P incomplete-re-pin lesson — until the whole chain went "
 "shallow-green): the three byte-changed rows 0034 v4 / 0036 v6 / 0038 v5, the live-carrier "
 "verify-assertion cascade 0039 v4 / 0040 v3 / 0041 v2, and the self row ART-P07-0042; the 036 snapshot "
 "v85 -> v86 (3938 rows PASS 0 drift) with VAL-P06-002 following v86; r3m's own frozen-stale --verify FAIL "
 "is the R3T-disclosed pre-existing state (it expects the R3M-era terminal 3931/0034), NOT introduced by "
 "this round and NOT repaired. B24 stays on hold pending the R3U re-review (the B22/B23 precedent); no new "
 "issue (the B22-R5/B18-R1 precedent: errata recorded in notes). Zero-touch: function_progress / "
 "MOD-006.json / intid.go / intid_test.go / log.go / MOD-008.json / AGENTS.md / evidence_registry (788 "
 "rows) / issue_tracker (103 rows, 061 OPEN created==updated) / the FROZEN face 0014-0016 / the R3N source "
 "/ the UNTOUCHED rows (0017..0029+0035) / the 44 R3R-era report rows (v2) / go.mod / the p03+p05 "
 "validators / module_tasks. Verification: the whole chain shallow-green (r3u/r3t/r3s/r3r/r3p/r3o --verify "
 "all PASS + the bare validator full-table 0 drift); gofmt N/A (no Go changes); go build BLOCKED (go.sum "
 "not yet generated + the DEP-082 internal module — R07 belongs to P09, recorded as-is; the tests are NOT "
 "claimed to have run). This checkpoint's last_session_id = " + SESSION + " (== the session_history tail), "
 "current_batch_id = P07-B23 (kept), current_module_id = MOD-006 (kept), last_completed_task_id = P07-B23 "
 "(an erratum round — no flip), next_session_plan updated (the R3T planning points preserved), notes gained "
 "this appended paragraph (history zero-rewritten); the manifest status field NOT touched; the "
 "S-20261201-030 session row appended.")

SH_ROW_GOAL = ("R3U 勘误登记轮（P07-B23）：BT/PT P07-B23 验收表述勘误（IsFlagInnerBool 缺省 false）+"
               "r3m/r3o/r3p FATAL 消息字面量 12 对齐+六登记行级联重钉+036 v86")
SH_ROW_FIDS = ("零函数触碰（纯任务 CSV 表述勘误+登记脚本诊断消息勘误+登记面级联重钉；R06 53 不变；FP 零触碰）")
SH_ROW_WORK = ("p07_dirrect_r3u_register.py 生产（ART-P07-0042 自注册，快照 v86@3938 行 0 drift，"
               "锚点 {T}）；外审（GitHub 静态审核 HEAD ecfc012）两项勘误实施：①语义表述勘误——BT/PT "
               "P07-B23 行「bool 族缺省行为（缺省 true）」就地改为「（IsFlagInnerBool 缺省 false，"
               "非「缺省 true」例外族）」+勘误注记（依据：XOR EAX,EAX @0xd1a283/@0xd1a28b 冻结 DB 31c0；"
               "源码/MOD-006.json/报告零改动——语义本就正确）；②诊断信息同步——r3m:555/r3o:541/r3p:487 FATAL "
               "消息「expected total=88/implemented=3/placeholder=0」字面量改 12（期望值逻辑零改动；r3n 期望 "
               "3/消息 3 自洽属冻结面零触碰）；级联重钉（经验定界）：0034 v4+0036 v6+0038 v5（字节变更）+"
               "0039 v4+0040 v3+0041 v2（活载体 verify 断言级联——每处 VERIFY FAIL 断言+PASS 字面量逐一审计"
               "重定向）+0042 自注册；036 v85→v86（3938 行 0 drift）+VAL-P06-002 跟随 v86；BT/PT 列数 16/15 "
               "不变、行序不变；checkpoint 指针 S-20261201-030（勘误轮 last_completed_task_id 不翻转）；不新开 "
               "issue（沿 B22-R5/B18-R1 先例，勘误 notes 落档）；§12 扫描零命中；gofmt 不适用（无 Go 改动）；"
               "go build BLOCK（go.sum 未生成+DEP-082 内网模块，R07 属 P09——如实记录，测试未实际运行）")
SH_ROW_ARTS = ("ART-P07-0042（本脚本 REGISTRATION_SCRIPT）；ART-P07-0034 v4（r3m 消息勘误）；"
               "ART-P07-0036 v6（r3o 消息勘误+verify 重钉）；ART-P07-0038 v5（r3p 消息勘误+verify 重钉）；"
               "ART-P07-0039 v4/ART-P07-0040 v3/ART-P07-0041 v2（活载体 verify 级联重钉）；"
               "ART-P06-036 v86（快照重生成）")
SH_ROW_PLAN = ("待外审复审 R3U 勘误轮；B24 维持暂缓（沿 B22/B23 约束先例）；后续批次规划（intid 剩余 76："
               "string 族余量可放量单批+int64 族 28+int 族 13+bool 族余 8+float64/time.Time 各 1，按 §8 "
               "模板成熟度自适应，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 "
               "notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）")
SH_ROW_NOTES = ("外审两项勘误+级联重钉闭包实证（r3t/r3s/r3r/r3p/r3o --verify 全绿；r3m 冻结陈旧 FAIL 为 R3T "
                "既定披露非本轮引入）；测试未实际运行（go build BLOCK，go.sum+DEP-082，R07 属 P09）；锚点 {T}；"
                "issue_tracker 103 行零触碰")

SELF_TEST_SWEEP = (DIRRECT_SCRIPT, R3_SCRIPT, R4_SCRIPT, R1REG_SCRIPT,
                   R2REG_SCRIPT, R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT,
                   R3H_SCRIPT, R3I_SCRIPT, R3J_SCRIPT, R3K_SCRIPT, R3L_SCRIPT,
                   R3M_SCRIPT, R3N_SCRIPT, R3O_SCRIPT, R3P_SCRIPT, R3R_SCRIPT,
                   R3S_SCRIPT, R3T_SCRIPT)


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
    if CK_R3U_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R3U paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R3U_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R3U paragraph already present")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and R3U_VAL002_FOLLOW in _v2m[0][15]:
        hits.append(f"validation_results: {VAL002} v86 marker already present")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _r036_0 = byid.get(SNAP_ROW)
    if _r036_0 is not None and _r036_0[10] == SNAP_VER_NEW:
        hits.append(f"artifact_registry: {SNAP_ROW} already at v{SNAP_VER_NEW}")
    _bt0 = read_csv(f"{ROOT}/{BT}")
    assert_cols(_bt0, 16, "batch_tasks(pre)")
    _btr0 = next((r for r in _bt0[1:] if r and r[0] == BATCH), None)
    if _btr0 is not None and (BT_WRONG_NEW in _btr0[14]
                              or R3U_ERRATUM_NOTE in _btr0[15]):
        hits.append(f"batch_tasks: {BATCH} already carries the R3U erratum")
    _pt0 = read_csv(f"{ROOT}/{PT}")
    assert_cols(_pt0, 15, "project_tasks(pre)")
    _ptr0 = next((r for r in _pt0[1:] if r and r[0] == BATCH), None)
    if _ptr0 is not None and (BT_WRONG_NEW in _ptr0[11]
                              or R3U_ERRATUM_NOTE in _ptr0[14]):
        hits.append(f"project_tasks: {BATCH} already carries the R3U erratum")
    for path, markers in CARRIER_SPENT_MARKERS.items():
        src = open(f"{ROOT}/{path}", encoding="utf-8").read()
        if any(m in src for m in markers):
            hits.append(f"{path}: already carries an R3U marker (target spent)")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions (the post-R3T state) ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != BATCH \
            or _ck0.get("current_module_id") != "MOD-006" \
            or _ck0.get("last_completed_task_id") != BATCH \
            or _ck0.get("last_checkpoint_time") != R3T_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R3T state")
    if _ck0.get("last_session_id") != \
            (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R3U "
                 f"base (checkpoint {_ck0.get('last_session_id')!r} vs tail "
                 f"{(_sh0[-1][0] if _sh0 and _sh0[-1] else None)!r})")
    if _ck0.get("next_session_plan") != R3T_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if CK_R3T_PREFIX not in _ck0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: checkpoint R3T paragraph missing")
    if "缺省 true" not in _ck0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: the checkpoint P06-era paragraph "
                 "(例外三 bool 缺省 true) is part of the zero-rewrite history "
                 "and must stay")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if MF_R3T_PREFIX not in _mf0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: manifest R3T paragraph missing")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail="
                 f"{(ar0[-1][0] if ar0 and ar0[-1] else None)!r}; expected "
                 f"{REG_ROWS_PRE} / {REG_TAIL_PREV})")
    _clash = sorted(set(ART_IDS) & set(byid))
    if _clash:
        sys.exit(f"PRECONDITION REFUSAL: ART-P07 id clash: {_clash}")
    # the six erratum-cascade rows at their pre-R3U versions, reg==disk,
    # session S-029, with the R3T-era suffix tails
    for aid, path, _suffix, want_v in CARRIERS:
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[12] != R3T_SESSION \
                or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk pre-R3U state")
        want_tail = R3M_TAIL_SUFFIX if aid == R3M_ART else (
            None if aid == R3T_SELF_ART else R3T_TAIL_SUFFIX)
        if want_tail is not None and not (r[13] or "").endswith(want_tail):
            sys.exit(f"PRECONDITION REFUSAL: {aid} desc lacks the R3T-era "
                     "suffix tail")
    # the erratum-target needles: exactly once in each erratum source, absent
    # in the fixed form; the frozen r3n keeps its self-consistent 3/3 message
    for path in (R3M_SCRIPT, R3O_SCRIPT, R3P_SCRIPT):
        src = open(f"{ROOT}/{path}", encoding="utf-8").read()
        if src.count(FATAL_OLD) != 1:
            sys.exit(f"PRE-WRITE REFUSAL: {path} erratum needle count "
                     f"{src.count(FATAL_OLD)} != 1 (target spent or drifted)")
    for path in (R3M_SCRIPT, R3O_SCRIPT, R3P_SCRIPT, R3R_SCRIPT,
                 R3S_SCRIPT, R3T_SCRIPT):
        src = open(f"{ROOT}/{path}", encoding="utf-8").read()
        if "DIRRECT_R3U_SESSION" in src:
            sys.exit(f"PRE-WRITE REFUSAL: {path} already carries the R3U "
                     "constant (target spent)")
    _r3n_src = open(f"{ROOT}/{R3N_SCRIPT}", encoding="utf-8").read()
    if _r3n_src.count(FATAL_OLD) != 1:
        sys.exit("PRECONDITION REFUSAL: the frozen r3n source no longer "
                 "carries its self-consistent 3/3 FATAL message (frozen face "
                 "violated)")
    # the stable deliverable rows (zero-touch here) at their versions, reg==disk
    for aid, rel, want_v in STABLE_ROWS:
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk state")
    # the untouched carriers (the R3N-era rows): versions/hashes must NOT move
    for aid in UNTOUCHED_IDS:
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
    # 036 v85 + snapshot file + the coupled VAL-P06-002 row
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != SNAP_VER_PREV \
            or not (_r036[13] or "").startswith("VAL-P06-002 验证记录（v85：") \
            or _r036[8] != str(os.path.getsize(f"{ROOT}/{SNAP}")) \
            or _r036[9] != sha256(f"{ROOT}/{SNAP}"):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v{SNAP_VER_PREV} pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE \
            or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] \
            or _r036[11] != R3T_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != R3T_ANCHOR \
            or not _v2m[0][15].endswith(R3T_VAL002_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the R3T tail state")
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
    if len(_bt0) - 1 != 23 or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != BATCH or _bt0[-1][10] != "COMPLETED" \
            or _bt0[-1][9] != "1" or _bt0[-1][11] != "S-20261201-028/029":
        sys.exit("PRECONDITION REFUSAL: batch_tasks not at the B23 closure state")
    if len(_pt0) - 1 != 109 \
            or not _pt0[-1] or _pt0[-1][0] != BATCH \
            or _pt0[-1][6] != "COMPLETED" or _pt0[-1][13] != R3T_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: project_tasks not at the B23 closure state")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != R3T_SESSION:
        sys.exit(f"PRECONDITION REFUSAL: session_history rows/tail drifted "
                 f"({len(_sh0) - 1}, tail "
                 f"{(_sh0[-1][0] if _sh0 and _sh0[-1] else None)!r})")
    _fp0 = read_csv(f"{ROOT}/{FP}")
    assert_cols(_fp0, 15, "function_progress(pre)")
    if sum(1 for x in _fp0[1:] if x[2] == "R06_IMPLEMENTED") != 53:
        sys.exit("PRECONDITION REFUSAL: function_progress R06 count drifted")
    _mt0 = read_csv(f"{ROOT}/{MT}")
    assert_cols(_mt0, 14, "module_tasks(pre)")
    _mtd = {x[0]: x for x in _mt0[1:]}
    for mid, nrec in (("MOD-006", MT_M6), ("MOD-008", "5")):
        x = _mtd.get(mid)
        if x is None or x[6] != nrec or x[9] != "IN_PROGRESS":
            sys.exit(f"PRECONDITION REFUSAL: module_tasks {mid} not at the "
                     f"rec={nrec}/IN_PROGRESS post-R3T state")
    if "例外三 bool 缺省 true" not in _mtd["MOD-006"][13]:
        sys.exit("PRECONDITION REFUSAL: the module_tasks MOD-006 exception "
                 "note (例外三 bool 缺省 true) must stay untouched")
    _rfp = byid.get(FP_ROW_ART)
    if _rfp is None or _rfp[10] != FP_VER_STAY \
            or _rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or _rfp[9] != sha256(f"{ROOT}/{FP}"):
        sys.exit(f"PRECONDITION REFUSAL: {FP_ROW_ART} not at the v{FP_VER_STAY} pin")
    # the bare validator: the pre-R3U plane is fully consistent (zero drift —
    # no out-of-band deliverables this round)
    import tempfile as _tf
    with _tf.NamedTemporaryFile(suffix=".json", delete=False) as _vh:
        _vjson = _vh.name
    try:
        g = subprocess.run([sys.executable, "-I",
                            f"{ROOT}/automation/validators/p06_validate_registry.py",
                            "--json-out", _vjson, "--executed-at", T],
                           capture_output=True, text=True)
        if g.returncode != 0:
            sys.exit(f"PRECONDITION REFUSAL: pre-R3U bare validator rc="
                     f"{g.returncode}: {g.stdout[-400:]}")
        _vres = json.load(open(_vjson, encoding="utf-8"))
    finally:
        os.unlink(_vjson)
    if _vres.get("drift") != [] or _vres.get("missing") != [] \
            or _vres.get("rows_total") != REG_ROWS_PRE:
        sys.exit(f"PRECONDITION REFUSAL: pre-R3U bare validator not clean "
                 f"(drift {_vres.get('drift')!r}, missing "
                 f"{_vres.get('missing')!r}, rows {_vres.get('rows_total')!r})")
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
    # dry-run the tracking builders on the live rows
    new_bt = build_bt_erratum(_bt0)
    new_pt = build_pt_erratum(_pt0)
    new_vr = build_vr(_vr0, T)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T,
                      _ck0.get("next_session_plan"))
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    # the BT/PT byte round-trip guard (the serializer must be exact)
    for rel, rows in ((BT, _bt0), (PT, _pt0)):
        b = open(f"{ROOT}/{rel}", "rb").read()
        rt = p06_txn.rows_to_bytes(rows)
        assert rt == b, f"DRY-RUN FAIL: {rel} does not byte-round-trip"
    # gofmt: the whole tree must stay clean (no .go writes this round)
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/app"],
                       capture_output=True, text=True)
    if r.returncode != 0 or r.stdout.strip():
        sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean: {r.stdout.strip()[:200]}")
    # §12 scan over the zero-touch deliverables + this script + all new texts
    scan_new_files("production")
    scan_new_record_texts(CK_R3U_NOTE.replace("{T}", T),
                          MF_R3U_NOTE.replace("{T}", T),
                          SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
                          SH_ROW_NOTES.replace("{T}", T),
                          SH_ROW_FIDS, SH_ROW_ARTS,
                          R3U_VAL002_FOLLOW, SNAP86_DESC,
                          R3U_CK_NEXT_PLAN, SELF_DESC,
                          R3T_R3U_SUFFIX, R3S_R3U_SUFFIX, R3R_R3U_SUFFIX,
                          R3P_R3U_SUFFIX, R3O_R3U_SUFFIX, R3M_R3U_SUFFIX,
                          R3U_ERRATUM_NOTE, BT_WRONG_NEW)
    for path in (R3M_SCRIPT, R3O_SCRIPT, R3P_SCRIPT):
        scan_new_record_texts(FATAL_NEW)

    # ================= Phase 1: read-only build =================
    final_rows = len(ar0) - 1 + 1
    assert final_rows == FINAL_ROWS, final_rows

    # ============ Transaction: everything inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    _plane = [REG, SNAP, VR, SH, CK, MF, BT, PT, FP, MT,
              R3M_SCRIPT, R3N_SCRIPT, R3O_SCRIPT, R3P_SCRIPT, R3R_SCRIPT,
              R3S_SCRIPT, R3T_SCRIPT, B21_SCRIPT,
              "automation/scripts/p07_b21_r1_register.py",
              "automation/scripts/p07_b21_r2_register.py",
              "AGENTS.md",
              IT, EVREG, INTID_GO, INTID_TEST_GO, MOD006_JSON, LOG_GO,
              MOD008_JSON] \
        + list(B21_DELIVERABLES)
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in _plane])
    try:
        # ---- Phase 2a: the six carrier source upgrades ----
        for path, _builder, _aid in BUILDERS:
            p06_txn.atomic_write(f"{ROOT}/{path}", built[path].encode("utf-8"))

        # ---- Phase 2b: tracking files (BT/PT/VR/CK/MF/SH) ----
        p06_txn.atomic_write(f"{ROOT}/{BT}", p06_txn.rows_to_bytes(new_bt))
        assert_cols(read_csv(f"{ROOT}/{BT}"), 16, "batch_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{PT}", p06_txn.rows_to_bytes(new_pt))
        assert_cols(read_csv(f"{ROOT}/{PT}"), 15, "project_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{CK}", dump_json_nl(new_ck))
        p06_txn.atomic_write(f"{ROOT}/{MF}", dump_json_nl(new_mf))
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")

        # ---- Phase 2c: registry (six carrier bumps + self row) + snapshot ----
        new_ar = [row[:] for row in ar0]
        for aid, path, suffix, want_v in CARRIERS:
            blob_new = built[path]
            new_ar = bump_in_place_row(new_ar, aid, path, T, blob_new,
                                       suffix, want_v, tag="R3U-carrier")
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
        r[13] = SNAP86_DESC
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
        for aid, rel, _v in STABLE_ROWS:
            if _b[aid][9] != sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: {aid} pin does not match the on-disk bytes")
        if _b[FP_ROW_ART][10] != FP_VER_STAY:
            sys.exit(f"FATAL: the FP row moved (zero-touch violated, expected "
                     f"v{FP_VER_STAY})")

        # zero-touch integrity (IT/EVREG, the frozen bytes, the R3N source,
        # AGENTS.md, the B21 deliverables, the delivered files, MT/FP)
        _zt_files = [f"{ROOT}/{x}" for x in
                     (IT, EVREG, FP, MT, LOG_GO, MOD008_JSON, INTID_GO,
                      INTID_TEST_GO, MOD006_JSON, B21_SCRIPT,
                      "automation/scripts/p07_b21_r1_register.py",
                      "automation/scripts/p07_b21_r2_register.py",
                      R3N_SCRIPT, "AGENTS.md")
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
        # 验证链死规则 v2 + 深度开关（AGENTS §12.1）：shallow（默认）包络门禁
        # 不向下 spawn 前驱 --verify；full 才递归复跑（2 元组 R3T+R3S）。
        # --self-test 门禁保留全量 20 载体（不受深度开关控制）。
        if not VERIFY_SHALLOW:
            for path, marker in ((R3T_SCRIPT, "R3T VERIFY PASS"),
                                 (R3S_SCRIPT, "R3S VERIFY PASS")):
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
        for path in SELF_TEST_SWEEP:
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
    print(f"OK P07-B23 R3U erratum round written with anchor {T}")
    print(f"  the two external-review corrections landed: (1) the BT/PT "
          f"P07-B23 acceptance wording rewritten in place (IsFlagInnerBool "
          f"defaults FALSE — XOR EAX,EAX @0xd1a283/@0xd1a28b, frozen DB "
          f"bytes 31c0) + the erratum note; the semantic surfaces (the "
          f"source, MOD-006.json, the P06-B15 reports) stay ZERO-TOUCH and "
          f"correct; (2) the FATAL message literals at r3m:555/r3o:541/"
          f"r3p:487 aligned with the actual expectation 12 (the expectation "
          f"logic untouched; the frozen r3n 3/3 message untouched); the "
          f"cascade re-pin (empirically bounded): 0034 v4 / 0036 v6 / 0038 "
          f"v5 (the byte changes) + 0039 v4 / 0040 v3 / 0041 v2 (the "
          f"live-carrier verify-assertion cascade, every VERIFY FAIL "
          f"assertion + PASS literal audited) + the self row {SELF_ART} "
          f"(registry {FINAL_ROWS} rows tail {SELF_ART}, v1, reg==disk); "
          f"036 snapshot v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift, "
          f"gate-validated); VAL-P06-002 follows v{SNAP_VER_NEW}; checkpoint "
          f"last_session_id={SESSION} (== the session_history tail), "
          f"current_batch_id=P07-B23 (kept), last_completed_task_id=P07-B23 "
          f"(an erratum round — no flip); r3m's own frozen-stale --verify "
          f"FAIL is the R3T-disclosed pre-existing state (expects the R3M-era "
          f"terminal 3931/0034), NOT introduced by this round; the "
          f"depth-switch semantics unchanged per AGENTS sec.12.1 (shallow: "
          f"this gate spawns nothing below; full: the R3T+R3S 2-tuple; full "
          f"below the repaired boundary still descends into the frozen-stale "
          f"R3N chain — disclosed, NOT a full-chain PASS); gofmt N/A (no Go "
          f"changes); the tests are NOT claimed to have run (compile R07/P09, "
          f"go build BLOCKED — go.sum + DEP-082); final gates INSIDE the "
          f"envelope: "
          f"{'the bare validator only (shallow)' if VERIFY_SHALLOW else 'the R3T+R3S 2-tuple --verify (full)'}"
          f" + twenty --self-test PASS + the bare validator 0 drift")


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
    if self_row is None or self_row[10] != "6" or self_row[12] != DIRRECT_R3Z_SESSION \
            or self_row[6] != SCRIPT_REL \
            or not self_row[13].endswith(R3U_V6_SUFFIX) \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v6 {DIRRECT_R3Z_SESSION} "
                 "reg==disk state (the R3Z re-pin)")
    # the six erratum-cascade rows at their R3U versions, reg==disk
    for aid, path, sfx, want_pre_v in CARRIERS:
        want_v = str(int(want_pre_v) + 1)  # the bump's post version
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[12] != DIRRECT_R3Z_SESSION \
                or r[6] != path \
                or not r[13].endswith(sfx) \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3Z_SESSION} "
                     "reg==disk state (the R3Z re-pin)")
    # the R3M row at v6 (the R3X disclosed load_mappings coupling;
    # its frozen-stale verify pins stay per the freeze decree)
    r34 = byid.get(R3M_ART)
    b34 = open(f"{ROOT}/{R3M_SCRIPT}", "rb").read()
    if r34 is None or r34[10] != "6" or r34[12] != DIRRECT_R3X_SESSION \
            or r34[6] != R3M_SCRIPT \
            or not r34[13].endswith(R3M_R3X_SUFFIX) \
            or r34[9] != hashlib.sha256(b34).hexdigest() \
            or r34[8] != str(len(b34)):
        sys.exit(f"VERIFY FAIL: {R3M_ART} not at the v6 {DIRRECT_R3X_SESSION} "
                 "reg==disk state (the R3M coupling pin)")
    # the re-pinned sources carry the R3U constants; the diagnostic erratum
    # landed exactly once per erratum source; the frozen r3n keeps 3/3
    for path in (R3T_SCRIPT, R3S_SCRIPT, R3R_SCRIPT, R3P_SCRIPT, R3O_SCRIPT):
        if "DIRRECT_R3U_SESSION" not in open(f"{ROOT}/{path}",
                                             encoding="utf-8").read():
            sys.exit(f"VERIFY FAIL: {path} does not carry the R3U constants")
    for path in (R3M_SCRIPT, R3O_SCRIPT, R3P_SCRIPT):
        src = open(f"{ROOT}/{path}", encoding="utf-8").read()
        if src.count(FATAL_NEW) != 1 or FATAL_OLD in src:
            sys.exit(f"VERIFY FAIL: {path} diagnostic erratum not at the "
                     "46-aligned state")
    if open(f"{ROOT}/{R3N_SCRIPT}", encoding="utf-8").read().count(FATAL_OLD) != 1:
        sys.exit("VERIFY FAIL: the frozen r3n 3/3 FATAL message moved "
                 "(frozen face violated)")
    # the stable deliverable rows at their versions, reg==disk (zero-touch)
    for aid, rel, want_v in STABLE_ROWS:
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk state")
    if "runtime.Error" not in open(f"{ROOT}/{INTID_TEST_GO}",
                                   encoding="utf-8").read():
        sys.exit("VERIFY FAIL: the wantPanic strengthening missing from "
                 "intid_test.go")
    # the untouched carriers: their registry rows stay at the R3N-era state
    for aid in UNTOUCHED_IDS:
        r = byid.get(aid)
        if r is None:
            sys.exit(f"VERIFY FAIL: untouched carrier {aid} missing")
        b = open(f"{ROOT}/{r[6]}", "rb").read()
        if r[9] != hashlib.sha256(b).hexdigest() or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: untouched carrier {aid} drifted (reg!=disk)")
    # the FROZEN face still byte-pinned
    for aid, path in FROZEN:
        b = open(f"{ROOT}/{path}", "rb").read()
        r = byid.get(aid)
        if r is None or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: frozen {aid} drifted (reg!=disk)")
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
    if CK_R3T_PREFIX not in ck.get("notes", "") \
            or "缺省 true" not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were "
                 "rewritten (the P06-era 缺省 true paragraph must stay)")
    s30 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s30) != 1 or s30[0][4] != TASK \
            or s30[0][3] != "P07" or s30[0][1] != "2026-12-03" \
            or s30[0][8] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    s29 = [x for x in sh[1:] if x and x[0] == R3T_SESSION]
    if len(s29) != 1 or s29[0][4] != TASK:
        sys.exit(f"VERIFY FAIL: the {R3T_SESSION} session row missing/drifted")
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
            or MF_R3Z_PREFIX not in mf.get("notes", "") \
            or MF_R3X_PREFIX not in mf.get("notes", ""):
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
            or bt[-3][0] != BATCH or bt[-3][10] != "COMPLETED" \
            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-028/029":
        sys.exit("VERIFY FAIL: batch_tasks not at the B23+B24+B25 COMPLETED "
                 "state")
    _btr = bt[-3]
    if BT_WRONG_NEW not in _btr[14] or BT_WRONG_OLD in _btr[14] \
            or not _btr[15].endswith(R3U_ERRATUM_NOTE):
        sys.exit("VERIFY FAIL: the batch_tasks B23 wording erratum not at the "
                 "corrected state")
    pt = read_csv(f"{ROOT}/{PT}")
    assert_cols(pt, 15, "project_tasks(verify)")
    if len(pt) - 1 != 111 \
            or not pt[-1] or len(pt) < 5 or pt[-1][0] != "P07-B25" \
            or pt[-1][6] != "COMPLETED" or pt[-1][13] != R3X_ANCHOR \
            or pt[-2][0] != "P07-B24" or pt[-2][6] != "COMPLETED" \
            or pt[-2][13] == "" \
            or pt[-3][0] != BATCH or pt[-3][6] != "COMPLETED" \
            or pt[-3][13] == "":
        sys.exit("VERIFY FAIL: project_tasks not at the B23+B24+B25 "
                 "COMPLETED state")
    _ptr = pt[-3]
    if BT_WRONG_NEW not in _ptr[11] or BT_WRONG_OLD in _ptr[11] \
            or not _ptr[14].endswith(R3U_ERRATUM_NOTE):
        sys.exit("VERIFY FAIL: the project_tasks B23 wording erratum not at "
                 "the corrected state")
    # the zero-rewrite faces: the correct 缺省 true statements stay
    mt = read_csv(f"{ROOT}/{MT}")
    assert_cols(mt, 14, "module_tasks(verify)")
    _mtd = {x[0]: x for x in mt[1:]}
    if _mtd.get("MOD-006", [""] * 14)[6] != MT_M6 \
            or _mtd.get("MOD-008", [""] * 14)[6] != "5":
        sys.exit("VERIFY FAIL: module_tasks MOD-006/008 recon counts drifted")
    if "例外三 bool 缺省 true" not in _mtd["MOD-006"][13]:
        sys.exit("VERIFY FAIL: the module_tasks MOD-006 exception note moved "
                 "(the correct 例外三 bool 缺省 true statement must stay)")
    fp = read_csv(f"{ROOT}/{FP}")
    assert_cols(fp, 15, "function_progress(verify)")
    n06 = sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED")
    if n06 != 87:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != 87 (the B25 delivery)")
    _fd = {x[0]: x for x in fp[1:]}
    _d20 = _fd.get("FUNC-0xd1a220")
    if _d20 is None or _d20[2] != "R06_IMPLEMENTED" \
            or _d20[10] != R3T_SESSION:
        sys.exit("VERIFY FAIL: the IsFlagInnerBool FP row drifted (zero-touch)")
    fp_row = byid.get(FP_ROW_ART)
    if fp_row is None or fp_row[10] != FP_VER_STAY \
            or fp_row[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or fp_row[9] != sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v{FP_VER_STAY} "
                 "reg==disk pin of function_progress.csv")
    # 验证链死规则 v2 + 深度开关（AGENTS §12.1）：shallow（默认）不向下 spawn，
    # 终态由上方 reg==disk SHA256 断言链钉住；full 才复跑前驱列表（R3T+R3S）。
    # full 继续下探仍触及冻结陈旧的 R3N 链（既定披露）。
    if not VERIFY_SHALLOW:
        for path, marker in ((R3T_SCRIPT, "R3T VERIFY PASS"),
                             (R3S_SCRIPT, "R3S VERIFY PASS")):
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
    print(f"R3U VERIFY PASS: the P07-B23 erratum round closed — the two "
          f"external-review corrections landed: (1) the BT/PT P07-B23 "
          f"acceptance wording rewritten in place (IsFlagInnerBool defaults "
          f"FALSE — XOR EAX,EAX @0xd1a283/@0xd1a28b, frozen DB bytes 31c0) "
          f"plus the erratum note; the semantic surfaces (the source, "
          f"MOD-006.json, the P06-B15 reports) zero-touch and correct; the "
          f"correct 例外三-bool 缺省 true statements preserved in "
          f"module_tasks and the checkpoint history; (2) the FATAL message "
          f"literals at r3m:555/r3o:541/r3p:487 aligned by R3U with the "
          f"then-actual expectation 12 — superseded by the R3V 37-alignment, "
          f"unchanged by R3W, superseded again by the R3X 46-alignment "
          f"(the expectation logic untouched; the frozen r3n "
          f"3/3 message untouched); the cascade re-pin (empirically "
          f"bounded); the R3Y rework round re-pinned the live cascade "
          f"(0046 v2 / 0045 v3 + 0044 v4 / 0043 v5 / 0042 v6 + 0041 v7 + "
          f"0040 v8 + 0039 v9 + 0038 v10 + 0036 v11) with 0034 audited zero-touch at "
          f"v6 + the self row ART-P07-0047 (registry {FINAL_ROWS} rows tail "
          f"\"ART-P07-0047\", v1, reg==disk); 036 v{SNAP_VER_NEW} "
          f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer "
          f"{DIRRECT_R3Z_SESSION} == the session_history tail "
          f"({SH_ROWS_FINAL} rows), "
          f"last_completed_task_id=P07-B25 (the R3X delivery flip kept "
          f"by the R3Y/R3Z reworks, current_batch_id kept P07-B25, the B26 plan "
          f"held for the R3Z re-review); r3m's "
          f"own frozen-stale --verify FAIL is the R3T-disclosed pre-existing "
          f"state (expects the R3M-era terminal 3931/0034), NOT introduced "
          f"by this round; the depth-switch semantics unchanged (shallow: "
          f"this verify spawns nothing below; full: the R3T+R3S 2-tuple; "
          f"full below the repaired boundary still descends into the "
          f"frozen-stale R3N chain — disclosed, NOT a full-chain PASS); "
          f"gofmt N/A (no Go changes); the tests NOT claimed to have run "
          f"(compile R07/P09, go build BLOCKED — go.sum + DEP-082, recorded "
          f"not claimed); bare validator 0 drift against {ROOT}")


def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R3U records; every
    run leaves all files byte-unchanged."""
    def _snapshot():
        files = [REG, SNAP, VR, SH, CK, MF, BT, PT, FP, MT, INTID_TEST_GO,
                 INTID_GO, MOD006_JSON] + \
            [R3_SCRIPT, R4_SCRIPT, DIRRECT_SCRIPT, R1REG_SCRIPT, R2REG_SCRIPT,
             R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT, R3H_SCRIPT, R3I_SCRIPT,
             R3J_SCRIPT, R3K_SCRIPT, R3L_SCRIPT, B21_SCRIPT, R3M_SCRIPT,
             R3N_SCRIPT, R3O_SCRIPT, R3P_SCRIPT, R3R_SCRIPT, R3S_SCRIPT,
             R3T_SCRIPT] + B21_DELIVERABLES + DELIVERABLES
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
    # (b) a pre-present R3U checkpoint paragraph
    ck = json.load(open(f"{ROOT}/{CK}"))
    ck["notes"] += CK_R3U_NOTE.replace("{T}", T)
    open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
        json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-b FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{CK}", pre[CK])
    _check(pre, "b")
    # (c) a pre-present R3U manifest paragraph
    mf = json.load(open(f"{ROOT}/{MF}"))
    mf["notes"] += MF_R3U_NOTE.replace("{T}", T)
    open(f"{ROOT}/{MF}", "w", encoding="utf-8").write(
        json.dumps(mf, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-c FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{MF}", pre[MF])
    _check(pre, "c")
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R3U "
          "checkpoint paragraph / pre-present R3U manifest paragraph -> "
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
    # the BT/PT byte round-trip guards (they are rewritten by rows_to_bytes)
    for p in (BT, PT):
        b = open(f"{ROOT}/{p}", "rb").read()
        rows = read_csv(f"{ROOT}/{p}")
        assert p06_txn.rows_to_bytes(rows) == b, \
            f"SELF-TEST FAIL: {p} does not byte-round-trip"
    # the wording-erratum builders on synthetic rows
    _t = "2026-12-01T00:00:00Z"
    _btt = [["h"] * 16,
            [BATCH, "MOD-006;MOD-008", "n", "s", "f", "8", "c", "d",
             "1", "1", "COMPLETED", "S-20261201-028/029", "i", "o",
             "前段；IsFlagInnerBool 谓词语义与 " + BT_WRONG_OLD +
             "；后段", "旧注记"]]
    _bt2 = build_bt_erratum(_btt)
    assert BT_WRONG_NEW in _bt2[1][14] and BT_WRONG_OLD not in _bt2[1][14] \
        and _bt2[1][15].endswith(R3U_ERRATUM_NOTE)
    try:
        build_bt_erratum(_bt2)
        sys.exit("SELF-TEST FAIL: the spent BT accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _ptt = [["h"] * 15,
            [BATCH, "P07", "n", "d", "P07-B22", "", "COMPLETED", "AI",
             BATCH, "i", "o",
             "前段；IsFlagInnerBool 谓词语义与 " + BT_WRONG_OLD + "；后段",
             "x", R3T_ANCHOR, "旧注记"]]
    _pt2 = build_pt_erratum(_ptt)
    assert BT_WRONG_NEW in _pt2[1][11] and BT_WRONG_OLD not in _pt2[1][11] \
        and _pt2[1][14].endswith(R3U_ERRATUM_NOTE)
    try:
        build_pt_erratum(_pt2)
        sys.exit("SELF-TEST FAIL: the spent PT accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _pt_bad = json.loads(json.dumps(_ptt))
    _pt_bad[1][13] = "2026-12-01T00:00:00Z"
    try:
        build_pt_erratum(_pt_bad)
        sys.exit("SELF-TEST FAIL: the drifted completed_at PT accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the VR builder on a synthetic row
    _vr = [["h"] * 16, [VAL002] + ["x"] * 13 +
           [R3T_ANCHOR, "tail" + R3T_VAL002_FOLLOW]]
    _vr2 = build_vr(_vr, _t)
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(R3U_VAL002_FOLLOW)
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: duplicate VR marker accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the ck builder (the erratum round keeps last_completed_task_id)
    _ck = {"notes": "前文" + CK_R3T_PREFIX, "last_session_id": R3T_SESSION,
           "last_completed_task_id": BATCH, "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": BATCH,
           "current_module_id": "MOD-006",
           "last_checkpoint_time": R3T_ANCHOR,
           "next_session_plan": R3T_CK_NEXT_PLAN}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), _t, R3T_CK_NEXT_PLAN)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["last_completed_task_id"] == BATCH  # the erratum NO-FLIP
    assert _ck2["current_batch_id"] == BATCH
    assert _ck2["next_session_plan"] == R3U_CK_NEXT_PLAN
    assert _ck2["notes"].startswith("前文") and CK_R3U_PREFIX in _ck2["notes"] \
        and CK_R3T_PREFIX in _ck2["notes"]
    _bad = json.loads(json.dumps(_ck))
    _bad["last_completed_task_id"] = "P07-B24"
    try:
        build_ck(_bad, _t, R3T_CK_NEXT_PLAN)
        sys.exit("SELF-TEST FAIL: the drifted completed ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e) \
                and "PRECONDITION REFUSAL" not in str(e):
            raise
    # the mf builder
    _mf = {"status": MF_STATUS_OK, "notes": "lead text" + MF_R3T_PREFIX,
           "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), _t)
    assert _mf2["status"] == MF_STATUS_OK and _mf2["binary_id"] == BINARY_ID
    assert _mf2["notes"].endswith(MF_R3U_NOTE.replace("{T}", _t))
    try:
        build_mf(_mf2, _t)
        sys.exit("SELF-TEST FAIL: duplicate R3U paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the sh builder on a synthetic tail
    _sh2 = build_sh([["h"] * 14,
                     [R3T_SESSION] + ["y"] * 13], _t)
    assert len(_sh2) == 3 and len(_sh2[2]) == 14 \
        and _sh2[2][0] == SESSION and _sh2[2][4] == TASK \
        and _sh2[2][8] == "0" \
        and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, _t)
        sys.exit("SELF-TEST FAIL: duplicate session row accepted")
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
    print("SELF-TEST PASS: assert_cols negative+positive; the six carrier "
          "patchers are deterministic transforms refusing their spent "
          "outputs with PATCHER REFUSAL and passing the AST undefined-name "
          "check; the AST name checker itself flags an undefined name and "
          "passes a sound snippet; CK/MF/BT/PT byte-round-trip; the "
          "BT/PT/VR/CK/MF/SH builders apply the erratum/markers/rows and "
          "refuse duplicates/spent/wrong-state inputs (incl. the erratum "
          "NO-FLIP ck shape); the in-place bump version/path guards; §12 "
          "boundary positives/negatives")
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
