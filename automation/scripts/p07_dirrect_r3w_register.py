#!/usr/bin/env python3
"""P07-B24 re-review PASS closure + the P07-B25 batch opening (ART-P07-0044).

The GitHub static re-review of the B24 homogeneous scale-up batch (this
session, at HEAD 25bd36e) returned PASS: B24 accepted, zero new P1 findings
across the 25 delivered functions. Three reviewer reservations recorded
verbatim on the status surfaces: (1) go.sum/DEP-082 keeps the compile blocked
(R07/P09) — test-design-passed != test-run-passed; (2) the R3M/R3N historical
frozen verify chains remain unresolved — full mode must NOT be described as a
current full-chain PASS; (3) this session did not re-run the R3V self-test /
seven-carrier verifies / the ELF independent re-check locally (the round
relies on the in-commit independent review records).

This round (the R3W round, zero function touch, R06 states unchanged, FP
zero-touch — ART-P02-002 stays v30, MT zero-touch — MOD-006 reconstructed
stays 37, MOD-006.json zero-touch):

  1. THE B24 CLOSURE: the review PASS (zero new P1 + the 3 reservations)
     lands on the four status surfaces (checkpoint / manifest notes /
     session_history / validator re-run); the B25-blocked constraint lifts.
  2. THE P07-B25 OPENING (the R3S bundled-opening precedent): batch_tasks
     grows the P07-B25 opening row (25 rows; 9 MOD-006 functions,
     adaptive_mini_batch_dependency_closure — the B23 opening enumeration)
     and project_tasks grows the P07-B25 IN_PROGRESS row (111 rows); the
     checkpoint moves current_batch_id P07-B24 -> P07-B25 and keeps
     last_completed_task_id = P07-B24 (the closure-round semantics; unlike
     the R3T/R3V delivery flips). The 9 functions (the int-assertion
     template's first batch, 8 homogeneous + 1 divergence, descending
     in-degree): FUNC-0xd1a520 PromptTokensInt (in=53) / 0xd1a5e0
     PromptCacheHitTokensInt (35) / 0xd1a8e0 CompletionTokensInt (25) /
     0xd1aa60 AdmQidInt (19) / 0xd187e0 CreatedInt (15) / 0xd18660
     DemoteLevelInt (10) / 0xd1a820 PromptOrgTokensInt (8) / 0xd1aee0
     RealOrgIdInt (7) / 0xd1a760 HttpCodeInt (3, the 45i divergence member —
     both zero-value paths return 200, not 0). DWARF subdivision facts go
     into the opening notes verbatim: the remaining 51 = int-assertion 13
     (descriptor 0xf3a640) + int64-assertion 28 (0xf3a700, same-width int
     after the assertion) + bool 8 (0xf3a500) + float64 1 + time.Time 1;
     the subdivision was recovered by the P06-B15 reports, no new analysis
     needed; the int64/bool/float/time template batches scale in later
     rounds per AGENTS sec.8.
  3. THE SEVEN-LIVE-CARRIER RE-PIN (the spawn-closure rule; every VERIFY
     FAIL assertion AND every PASS-message literal audited, the R3P/R3U
     lesson): this script's full spawn is (R3V, R3U); r3v full-spawns
     (R3U, R3T); r3u (R3T, R3S); r3t (R3S, R3R); r3s (R3R, R3P); r3r
     (R3P, R3O); r3p (R3O, R3N-frozen); r3o (R3N-frozen, R3M). The boundary
     is confirmed empirically after the edit:
     - R3V (ART-P07-0043 v1 -> v2) / R3U (0042 v2 -> v3) / R3T (0041 v3 ->
       v4) / R3S (0040 v4 -> v5) / R3R (0039 v5 -> v6) / R3P (0038 v6 ->
       v7) / R3O (0036 v7 -> v8): FINAL_ROWS 3940 / tail ART-P07-0044 /
       SH 113 / 036 v88 / ck pointer S-032 / the R3W plan/VAL/MF pins /
       the self-row +1 pins / the BT-25 (B24 COMPLETED + B25 IN_PROGRESS)
       and PT-111 pins / the ck current_batch P07-B25 move (the completed
       pin stays P07-B24) / the PASS literals. All prior-era constants are
       KEPT.
     - R3M (ART-P07-0034) audited and ZERO-TOUCH this round (disclosed):
       its self-test live pins track only the live MOD-006.json through
       load_mappings (37 mappings / summary 37 / the 42-fid seen-set) —
       this round touches zero functions and zero mappings, so every live
       pin still holds; its frozen-stale verify pins stay per the freeze
       decree; its row keeps v5 / S-20261201-031. The R3V/R3U/R3T re-pin
       loops that previously carried the 0034 entry now pin it with an
       explicit frozen-v5 check instead.
     - R3N and earlier carriers stay frozen-stale per the freeze decree.
  4. Tracking: 036 snapshot v87 -> v88 (3940 rows); VAL-P06-002 follows
     v88; the checkpoint pointer S-20261201-032 + the appended R3W
     paragraph; the manifest notes append; the S-20261201-032 session row.
     No new issue.

Zero-touch: function_progress.csv (the FP row stays v30, R06 78),
module_tasks, intid.go, intid_test.go, MOD-006.json, MOD-008.json, log.go,
issue_tracker (103 rows, 061 OPEN created==updated), evidence_registry (788
rows), the 13 B21 deliverables, the FROZEN face 0014-0016, the R3N and R3M
carrier sources, the UNTOUCHED registry rows (0017..0029+0034+0035), the 44
R3R-era report rows (v2), go.mod, AGENTS.md, the p03+p05 validators,
session_history committed rows.

ONE-SHOT ordering: the guard fires on the persistent checkpoint/manifest
paragraph markers and the registry self-row absence BEFORE any precondition.

Depth-switch semantics unchanged per AGENTS sec.12.1: TPG_VERIFY_DEPTH=shallow
(default) keeps --verify / the production gate from spawning predecessor
verifies; =full spawns the 2-tuple (R3V, R3U). The --test-refusal drill
rewrites REG/CK temporarily and MUST NOT run concurrently with --verify /
--self-test.

Usage: p07_dirrect_r3w_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-refusal
"""
import ast as _ast
import builtins as _builtins
import csv, hashlib, json, os, re, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
# 验证链深度开关（AGENTS §12.1）：shallow（默认）时本脚本的 --verify 只跑自身断言+
# 裸验证器，不向下 spawn 前驱 --verify（被跳过前驱的文件完整性由 registry 的
# reg==disk SHA256 断言链钉住）；=full 时按 spawn 列表递归复跑（2 元组：R3V+R3U），
# 子进程继承该变量。
VERIFY_SHALLOW = os.environ.get("TPG_VERIFY_DEPTH", "shallow") != "full"
BATCH = "P07-B24"          # the pre-round completed batch (the closure source)
NEW_BATCH = "P07-B25"      # this round's opening batch
TASK = "P07-B24"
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
R3U_SCRIPT = "automation/scripts/p07_dirrect_r3u_register.py"
R3V_SCRIPT = "automation/scripts/p07_dirrect_r3v_register.py"
R3M_ART = "ART-P07-0034"
R3O_SELF_ART = "ART-P07-0036"
R3P_SELF_ART = "ART-P07-0038"
R3R_SELF_ART = "ART-P07-0039"
R3S_SELF_ART = "ART-P07-0040"
R3T_SELF_ART = "ART-P07-0041"
R3U_SELF_ART = "ART-P07-0042"
R3V_SELF_ART = "ART-P07-0043"
SELF_ART = "ART-P07-0044"
SCRIPT_REL = "automation/scripts/p07_dirrect_r3w_register.py"

SESSION = "S-20261201-032"          # this R3W round's session row id (the tail)
R3V_SESSION = "S-20261201-031"
R3U_SESSION = "S-20261201-030"
R3T_SESSION = "S-20261201-029"
R3V_ANCHOR = "2026-12-03T14:53:45Z"  # the R3V production anchor (036 v87; the PT B24 completed_at)

# ---- R3X (the P07-B25 delivery) constants, added by the R3X round ----
DIRRECT_R3X_SESSION = "S-20261201-033"
R3X_ANCHOR = "2026-12-04T00:00:00Z"  # the R3X production anchor (pre-committed)
R3X_VAL002_FOLLOW = '；executed_at 跟随 v89 快照（P07-B25 交付登记）'
SNAP89_DESC = 'VAL-P06-002 验证记录（v89：P07-B25 交付登记（int 断言族首例批 9 函数 R01→R06+MOD-006 映射 46/88+B25 收口（BT/PT B25 行就地 COMPLETED，沿 B23 区间先例 session=S-032/033）+R3W/R3V/R3U/R3T/R3S/R3R/R3P/R3O 八活载体重钉（0034 系跨载体 self-test 状态耦合随动，已披露）+0045 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3X_CK_NEXT_PLAN = 'B25 首批交付完成（P07-B25，S-20261201-033）：int 断言族首例批 9 函数 R01→R06（8 同构+HttpCodeInt 45 指令分化双路零值返 200 MOV EAX,0xc8 @0xd1a7c3/@0xd1a7ce；real_org 键名独立取证非 real_org_id），intid 46/88 三方如实调和（mapping summary implemented=46==module_tasks rec 46==源码函数数 46）；独立对抗 review PASS 零 P1/P2（键常量 9/9 ELF dd 直读三方一致、asm 全量直读 ≥6 坐标/函数、HttpCodeInt 双 200 分化保真）。审查 NOTE 随附（如实）：P06-B15 冻结面 FUNC-0xd1a760 analysis.md 第二条 JZ 误标 @0xd1a7a7（asm 实测 @0xd1a7ac，语义零影响），属冻结面 erratum 范畴待后续轮，不混入本批。下一步：待外审复审 B25（复审通过前不推进 B26——沿 B22/B23/B24 约束先例）；B26 规划：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
MF_R3X_PREFIX = " P07-B25 B25 delivery (S-20261201-033"
CK_R3X_PREFIX = " P07-B25 B25 交付轮（S-20261201-033"
R3W_V2_SUFFIX = '；v2（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3V_V3_SUFFIX = '；v3（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3U_V4_SUFFIX = '；v4（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3T_V5_SUFFIX = '；v5（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3S_V6_SUFFIX = '；v6（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3R_V7_SUFFIX = '；v7（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3P_V8_SUFFIX = '；v8（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3O_V9_SUFFIX = '；v9（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3M_R3X_SUFFIX = '；v6（P07-B25/S-20261201-033 B25 交付轮）：跨载体 self-test 状态耦合随动——load_mappings 接受 46 映射/summary 46+seen 集 51（历史 verify 引脚不触碰）；sha/size 随写入重算'

# ---- R3Y (the P07-B25 re-review rework) constants, added by the R3Y round ----
DIRRECT_R3Y_SESSION = "S-20261204-034"
R3Y_ANCHOR = "2026-12-04T00:00:00Z"  # the R3Y production anchor (pre-committed; == the R3X anchor value)
R3Y_VAL002_FOLLOW = '；executed_at 跟随 v90 快照（P07-B25 外审复审整改登记）'
SNAP90_DESC = 'VAL-P06-002 验证记录（v90：P07-B25 外审复审整改登记（3 份函数报告 analysis.md v1→v2 伪源码顺序重排+勘误 bullet+metadata.json files.analysis.md 钉扎随动 3 行 v1→v2+BT/PT B25 行复审整改注记+九活载体重钉（0045 v2/0044 v3/0043 v4/0042 v5/0041 v6/0040 v7/0039 v8/0038 v9/0036 v10，0034 冻结零触碰审计）+0046 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3Y_CK_NEXT_PLAN = 'R3Y 外审复审整改轮完成（P07-B25，S-20261204-034）：B25 外审有条件通过（GitHub 静态复审 @HEAD 2c771b4），主体一致项全部核实（9 函数 R06、mapping/进度 46/88、HttpCodeInt 双路 200 分化、real_org 键名、B26 未提前开批）；唯一整改项已落地=3 份函数报告（FUNC-0xd1a8e0/0xd1aa60/0xd1aee0）analysis.md v1→v2（手写伪源码块 c.Get 置于 ContextIsNil 闸之前与本报告汇编坐标矛盾，已按汇编控制流重排为前置 if 块+勘误 bullet；metadata.json files.analysis.md 钉扎随动 v1→v2），其余 6 份逐份实测正确零触碰；外审举例 FUNC-0xd1a520 经逐份实测顺序正确（L16 ContextIsNil < L19 Get），外审举例有误已如实注明。下一步：待外审复审 R3Y 整改轮（复审通过前不推进 B26——沿 B22/B23/B24 约束先例）；复审通过后开 B26：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
MF_R3Y_PREFIX = " P07-B25 B25 external-review rework (S-20261204-034"
CK_R3Y_PREFIX = " P07-B25 B25 外审复审整改轮（S-20261204-034"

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
R3W_V3_SUFFIX = '；v3（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3V_V4_SUFFIX = '；v4（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3U_V5_SUFFIX = '；v5（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3T_V6_SUFFIX = '；v6（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3S_V7_SUFFIX = '；v7（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3R_V8_SUFFIX = '；v8（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3P_V9_SUFFIX = '；v9（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3O_V10_SUFFIX = '；v10（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
SNAP_ROW = "ART-P06-036"
VAL002 = "VAL-P06-002"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

SNAP_VER_PREV = "89"
SNAP_VER_NEW = "91"
FINAL_ROWS = 3943      # 3942 + 1 (the R3Z self row; the r3y-v2/0046 row and carrier rows re-pinned in place)
SH_ROWS_FINAL = 116    # 115 + this round's session row
REG_ROWS_PRE = 3939
REG_TAIL_PREV = R3V_SELF_ART
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
SH_ROWS_PRE = 112
IT_ROWS = 104
BT_ROWS_PRE = 24
BT_ROWS_NEW = 25
PT_ROWS_PRE = 110
PT_ROWS_NEW = 111
FP_R06_STAY = 87       # the B25 delivery re-pin (78 -> 87)
FP_ROW_ART = "ART-P02-002"
FP_VER_STAY = "31"     # the B25 delivery re-pin (v30 -> v31)
MT_M6_STAY = "46"      # the B25 delivery re-pin (37 -> 46)
LOG_GO = "reconstruction/app/internal/pkg/log/log.go"
INTID_GO = "reconstruction/app/internal/pkg/intid/intid.go"
INTID_TEST_GO = "reconstruction/app/internal/pkg/intid/intid_test.go"
MOD008_JSON = "analysis/reconstruction/source_mapping/MOD-008.json"
MOD006_JSON = "analysis/reconstruction/source_mapping/MOD-006.json"
B22_DELIVERABLES = [LOG_GO, INTID_GO, MOD008_JSON, MOD006_JSON]
DELIVERABLES = B22_DELIVERABLES + [INTID_TEST_GO]
B21_DELIVERABLES = None  # bound from the B21 module at runtime (13 files)
ART_IDS = [SELF_ART]

B25_FIDS = ("FUNC-0xd1a520", "FUNC-0xd1a5e0", "FUNC-0xd1a8e0",
            "FUNC-0xd1aa60", "FUNC-0xd187e0", "FUNC-0xd18660",
            "FUNC-0xd1a820", "FUNC-0xd1aee0", "FUNC-0xd1a760")
B24_FIDS = ("FUNC-0xd177e0", "FUNC-0xd178a0", "FUNC-0xd17ae0",
            "FUNC-0xd17ba0", "FUNC-0xd17d20", "FUNC-0xd17f80",
            "FUNC-0xd18040", "FUNC-0xd18100", "FUNC-0xd181c0",
            "FUNC-0xd18280", "FUNC-0xd18340", "FUNC-0xd18420",
            "FUNC-0xd184e0", "FUNC-0xd185a0", "FUNC-0xd19c20",
            "FUNC-0xd19ce0", "FUNC-0xd19da0", "FUNC-0xd1aca0",
            "FUNC-0xd1ae20", "FUNC-0xd1b060", "FUNC-0xd1b1e0",
            "FUNC-0xd1b2a0", "FUNC-0xd1b360", "FUNC-0xd1b420",
            "FUNC-0xd1b4e0")

# ---- this round's record texts ----
R3W_VAL002_FOLLOW = '；executed_at 跟随 v88 快照（P07-B24 复审通过收口+B25 开批）'
R3V_VAL002_FOLLOW = '；executed_at 跟随 v87 快照（P07-B24 交付登记）'
SNAP88_DESC = 'VAL-P06-002 验证记录（v88：P07-B24 复审通过收口+B25 开批（BT/PT B25 开批行+R3V/R3U/R3T/R3S/R3R/R3P/R3O 七活载体重钉（0034 审计零触碰）+0044 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3W_CK_NEXT_PLAN = ('B24 外审复审通过（P07-B24 R3W 收口，GitHub 静态复审 @HEAD 25bd36e：B24 通过，25 函数交付'
                    '零新 P1；3 项保留如实入档——go.sum/DEP-082 编译阻塞 R07/P09 测试设计通过≠测试运行通过、'
                    'R3M/R3N 历史冻结验证状态未解决 full 模式不得宣称全链 PASS、本轮未本地复跑 R3V 自测/七载体'
                    '验证/ELF 独立复核依据提交内独立审查记录），B25 阻塞解除并开批（9 函数：d1a520 '
                    'PromptTokensInt/d1a5e0 PromptCacheHitTokensInt/d1a8e0 CompletionTokensInt/d1aa60 '
                    'AdmQidInt/d187e0 CreatedInt/d18660 DemoteLevelInt/d1a820 PromptOrgTokensInt/d1aee0 '
                    'RealOrgIdInt/d1a760 HttpCodeInt 45i 分化双路零值返 200，int 断言模板首例批高入度降序）。'
                    '下一步：B25 首批实施（intid.go 同文件续建 8×int 断言同构+HttpCodeInt 45 指令分化，产出源码+'
                    '映射+FP 行，沿 B23/B24 产出规范；intid 剩余 51→42 如实调和，实施收口轮落表；DWARF 细分='
                    'int 断言 13（0xf3a640）+int64 断言 28（0xf3a700 断言后同宽转 int）+bool 8（0xf3a500）+'
                    'float64 1+time.Time 1 已由 P06-B15 报告恢复，无需新分析；int64/bool/float/time 模板批次'
                    '随后续轮次按 §8 自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；'
                    'P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）')
CK_R3W_PREFIX = " P07-B24 R3W B24 复审通过收口+B25 开批轮（" + SESSION
MF_R3W_PREFIX = " P07-B24 R3W B24 re-review PASS closure + B25 opening (" + SESSION
CK_R3V_PREFIX = " P07-B24 B24 交付轮（S-20261201-031"
MF_R3V_PREFIX = " P07-B24 B24 delivery (S-20261201-031"
CK_R3U_PREFIX = " P07-B23 R3U 勘误轮（S-20261201-030"
MF_R3U_PREFIX = " P07-B23 R3U erratum round (S-20261201-030"
CK_R3T_PREFIX = " P07-B23 B23 首批交付轮（S-20261201-029"
MF_R3T_PREFIX = " P07-B23 B23 batch-1 delivery (S-20261201-029"
R3U_VAL002_FOLLOW_PRE = '；executed_at 跟随 v86 快照（P07-B23/S-20261201-030 R3U 勘误轮）'

R3V_V2_SUFFIX = '；v2（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3U_V3_SUFFIX = '；v3（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3T_V4_SUFFIX = '；v4（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3S_V5_SUFFIX = '；v5（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3R_V6_SUFFIX = '；v6（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3P_V7_SUFFIX = '；v7（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3O_V8_SUFFIX = '；v8（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
# the R3V-era suffixes (the pre-round state the carrier rows carry; the
# preconditions pin them, the re-pin loops retarget past them)
R3U_V2_SUFFIX = '；v2（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3T_V3_SUFFIX = '；v3（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3S_V4_SUFFIX = '；v4（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3R_V5_SUFFIX = '；v5（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3P_V6_SUFFIX = '；v6（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3O_V7_SUFFIX = '；v7（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3M_V5_SUFFIX = '；v5（P07-B24/S-20261201-031 B24 交付轮）：跨载体 self-test 状态耦合随动——load_mappings 接受 37 映射/summary 37（历史 verify 引脚不触碰）；sha/size 随写入重算'

CK_R3W_NOTE = (" P07-B24 R3W B24 复审通过收口+B25 开批轮（" + SESSION + "，锚点 {T}）：GitHub 静态复审"
 "（HEAD 25bd36e）对 B24 同族放量批（25 函数交付面）最终结论 PASS——B24 通过，25 函数交付零新 P1。3 项保留"
 "如实入档：①go.sum/DEP-082 编译阻塞（R07/P09），测试设计通过≠测试运行通过；②R3M/R3N 历史冻结验证状态未解决，"
 "full 模式不得宣称全链 PASS；③本轮未本地复跑 R3V 自测/七载体验证/ELF 独立复核（依据提交内独立审查记录）。"
 "复审解除 B25 阻塞，本轮沿 R3S 先例捆绑开批：BT 24→25 行（P07-B25 开批态行 status=IN_PROGRESS，actual 留空待"
 "收口回填）+PT 110→111 行（P07-B25 IN_PROGRESS）+checkpoint current_batch_id P07-B24→P07-B25"
 "（last_completed_task_id 保持 P07-B24 收口轮语义，区别于 R3T/R3V 交付轮的翻转）。B25 首批 9 函数（MOD-006，"
 "int 断言模板首例批，8 同构+1 分化，高入度降序）：FUNC-0xd1a520 PromptTokensInt(in=53)/FUNC-0xd1a5e0 "
 "PromptCacheHitTokensInt(in=35)/FUNC-0xd1a8e0 CompletionTokensInt(in=25)/FUNC-0xd1aa60 AdmQidInt(in=19)/"
 "FUNC-0xd187e0 CreatedInt(in=15)/FUNC-0xd18660 DemoteLevelInt(in=10)/FUNC-0xd1a820 PromptOrgTokensInt"
 "(in=8)/FUNC-0xd1aee0 RealOrgIdInt(in=7)/FUNC-0xd1a760 HttpCodeInt(in=3，45i 分化成员——双路零值返 200 而非 0)。"
 "DWARF 细分事实（开批行 notes 照录）：intid 剩余 51=int 断言 13（描述符 0xf3a640）+int64 断言 28（0xf3a700，"
 "断言后同宽转 int）+bool 8（0xf3a500）+float64 1+time.Time 1，细分已由 P06-B15 报告恢复，无需新分析；int64/"
 "bool/float/time 模板批次随后续轮次按 §8 自适应放量。级联：七活载体源码例行重钉（spawn 闭包=本轮 (R3V,R3U)+"
 "r3v (R3U,R3T)+r3u (R3T,R3S)+r3t (R3S,R3R)+r3s (R3R,R3P)+r3r (R3P,R3O)+r3p (R3O,R3N 冻结)+r3o (R3N 冻结,"
 "R3M)，七个活载体全部升 S-032 终态；每载体 VERIFY FAIL 断言+PASS 消息字面量逐条审计重定向——含 ck 指针/plan/"
 "current_batch 移动断言、BT/PT B25 开批新形状、0034 稳态钉扎）；0043 v2+0042 v3+0041 v4+0040 v5+0039 v6+"
 "0038 v7+0036 v8 重钉；0034 审计后零触碰（self-test 活钉扎仅耦合 MOD-006.json——本轮零函数触碰零映射变更，"
 "活钉扎全部仍然成立；历史 verify 引脚冻结如旧；行保持 v5/S-20261201-031，如实披露审计结论）；036 快照 v87→v88"
 "（3940 行 0 drift）+VAL-P06-002 跟随 v88。不新开 issue。零触碰：function_progress（ART-P02-002 保持 v30，"
 "R06 78 不变）/module_tasks（MOD-006 reconstructed 保持 37）/intid.go/intid_test.go/MOD-006.json/"
 "MOD-008.json/log.go/十三份 B21 交付物/冻结面 0014-0016/R3N 及更早载体源码（0034 经审计零触碰）/UNTOUCHED 行"
 "（0017..0029+0035）/44 份 R3R 期报告行（v2）/IT（103 行，061 OPEN created==updated）/EVREG（788 行）/go.mod/"
 "AGENTS.md/p03+p05 验证器/session_history 已提交行。深度开关语义不变（AGENTS §12.1：shallow 默认不向下 spawn；"
 "full 递归 (R3V,R3U)；full 继续下探仍触及冻结陈旧 R3N 链——既定披露，非全链 PASS）。核验面：gofmt -l 零输出+"
 "裸验证器全表 0 drift+§12 扫描零命中；go build BLOCK（go.sum 未生成+DEP-082 内网模块——R07 属 P09 既有事项，"
 "如实记录不虚报，测试未实际运行）。本 checkpoint last_session_id=" + SESSION + "（恒等会话尾行）+"
 "current_batch_id=P07-B25（开批翻转）+current_module_id=MOD-006（保持）+last_completed_task_id=P07-B24"
 "（保持，收口轮语义）+next_session_plan 更新（B25 首批实施：intid 剩余 51→42 如实调和；DWARF 细分照录）+"
 "notes 追加本段（历史段落零改写）；manifest status 不动，notes 追加英文段；S-20261201-032 会话行。")

MF_R3W_NOTE = (" P07-B24 R3W B24 re-review PASS closure + B25 opening (" + SESSION + ", anchor {T}): "
 "the GitHub static re-review (at HEAD 25bd36e) returned PASS on the B24 homogeneous scale-up batch — "
 "B24 accepted, zero new P1 findings across the 25 delivered functions. Three reservations recorded "
 "verbatim: (1) go.sum/DEP-082 keeps the compile blocked (R07/P09) — test-design-passed != "
 "test-run-passed; (2) the R3M/R3N historical frozen verify chains remain unresolved — full mode must "
 "NOT be described as a current full-chain PASS; (3) this session did not re-run the R3V self-test / "
 "seven-carrier verifies / the ELF independent re-check locally (the round relies on the in-commit "
 "independent review records). The review unblocked B25; this round bundles the opening per the R3S "
 "precedent: batch_tasks 24 -> 25 rows (the P07-B25 opening row, IN_PROGRESS, actual hours empty until "
 "the closure round) and project_tasks 110 -> 111 rows (P07-B25 IN_PROGRESS); the checkpoint moves "
 "current_batch_id P07-B24 -> P07-B25 and keeps last_completed_task_id = P07-B24 (the closure-round "
 "semantics; unlike the R3T/R3V delivery flips). The B25 first batch (9 MOD-006 functions, the "
 "int-assertion template's first batch, 8 homogeneous + 1 divergence, descending in-degree): "
 "FUNC-0xd1a520 PromptTokensInt (in=53) / 0xd1a5e0 PromptCacheHitTokensInt (35) / 0xd1a8e0 "
 "CompletionTokensInt (25) / 0xd1aa60 AdmQidInt (19) / 0xd187e0 CreatedInt (15) / 0xd18660 "
 "DemoteLevelInt (10) / 0xd1a820 PromptOrgTokensInt (8) / 0xd1aee0 RealOrgIdInt (7) / 0xd1a760 "
 "HttpCodeInt (3, the 45i divergence member — both zero-value paths return 200, not 0). DWARF "
 "subdivision facts recorded in the opening notes: the remaining 51 = int-assertion 13 (descriptor "
 "0xf3a640) + int64-assertion 28 (0xf3a700, same-width int after the assertion) + bool 8 (0xf3a500) + "
 "float64 1 + time.Time 1; recovered by the P06-B15 reports, no new analysis needed; the "
 "int64/bool/float/time template batches scale in later rounds per AGENTS sec.8. Cascade: the seven "
 "live carrier sources re-pinned (the spawn closure = this round's (R3V,R3U) + r3v (R3U,R3T) + r3u "
 "(R3T,R3S) + r3t (R3S,R3R) + r3s (R3R,R3P) + r3r (R3P,R3O) + r3p (R3O,R3N-frozen) + r3o "
 "(R3N-frozen,R3M) — all seven live carriers move to the S-032 terminal state; every VERIFY FAIL "
 "assertion and every PASS-message literal audited per carrier, incl. the ck pointer/plan/"
 "current-batch-move assertions, the BT/PT B25-opening shapes and the 0034 frozen-stable pins); "
 "0043 v2 + 0042 v3 + 0041 v4 + 0040 v5 + 0039 v6 + 0038 v7 + 0036 v8; R3M (0034) audited ZERO-TOUCH "
 "this round and disclosed: its self-test live pins track only the live MOD-006.json (37 mappings / "
 "summary 37 / the 42-fid seen-set) — zero functions and zero mappings touched this round, every live "
 "pin still holds, its frozen-stale verify pins stay per the freeze decree, its row keeps v5 / "
 "S-20261201-031; 036 v87 -> v88 (3940 rows PASS 0 drift); VAL-P06-002 follows v88. No new issue. "
 "Zero-touch: function_progress (ART-P02-002 stays v30, R06 78) / module_tasks (MOD-006 reconstructed "
 "stays 37) / intid.go / intid_test.go / MOD-006.json / MOD-008.json / log.go / the 13 B21 deliverables "
 "/ the FROZEN face 0014-0016 / the R3N and earlier carrier sources (0034 audited zero-touch) / the "
 "UNTOUCHED rows (0017..0029+0035) / the 44 R3R-era report rows (v2) / IT (103 rows, 061 OPEN "
 "created==updated) / EVREG (788 rows) / go.mod / AGENTS.md / the p03+p05 validators / the committed "
 "session_history rows. Depth-switch semantics unchanged (shallow: no predecessor verify spawn; full: "
 "the (R3V,R3U) 2-tuple; full below the repaired boundary still descends into the frozen-stale R3N "
 "chain — disclosed, NOT a full-chain PASS). Verification: gofmt -l zero output + the bare validator "
 "full-table 0 drift + the sec.12 scan zero hits; go build BLOCKED (go.sum not yet generated + the "
 "DEP-082 internal module — R07 belongs to P09, recorded as-is; the tests are NOT claimed to have "
 "run). This checkpoint's last_session_id = " + SESSION + " (== the session_history tail), "
 "current_batch_id = P07-B25 (the opening move), current_module_id = MOD-006 (kept), "
 "last_completed_task_id = P07-B24 (kept, the closure-round semantics), next_session_plan updated "
 "(the B25 first batch: 51 -> 42 reconciled; the DWARF subdivision recorded), notes gained this "
 "appended paragraph (history zero-rewritten); the manifest status field NOT touched; the "
 "S-20261201-032 session row appended.")

SH_ROW_GOAL = ("B24 复审通过收口+B25 开批（P07-B24 R3W 轮）：外审 PASS（HEAD 25bd36e 零新 P1+3 保留入档）+"
               "BT/PT P07-B25 开批行（9 函数 int 断言族首例批）+七活载体重钉（0034 审计零触碰）+036 v88")
SH_ROW_FIDS = ("零函数触碰（纯收口+开批登记轮：BT/PT 开批行+七活载体重钉；R06 78 不变；FP/MT 零触碰）")
SH_ROW_WORK = ("p07_dirrect_r3w_register.py 生产（ART-P07-0044 自注册，快照 v88@3940 行 0 drift，锚点 {T}）；"
               "外审复审 PASS（GitHub 静态复审 HEAD 25bd36e：B24 通过，25 函数交付零新 P1；3 项保留如实入档——"
               "go.sum/DEP-082 编译阻塞 R07/P09 测试设计通过≠测试运行通过、R3M/R3N 历史冻结验证状态未解决 full "
               "模式不得宣称全链 PASS、本轮未本地复跑 R3V 自测/七载体验证/ELF 独立复核依据提交内独立审查记录）；"
               "B25 解锁开批（R3S 捆绑先例）：BT 24→25 行（P07-B25 IN_PROGRESS actual 留空）+PT 110→111 行+"
               "checkpoint current_batch_id 移至 P07-B25（last_completed_task_id 保持 P07-B24 收口轮语义）；"
               "B25 首批 9 函数（int 断言模板首例批：PromptTokensInt 53/PromptCacheHitTokensInt 35/"
               "CompletionTokensInt 25/AdmQidInt 19/CreatedInt 15/DemoteLevelInt 10/PromptOrgTokensInt 8/"
               "RealOrgIdInt 7/HttpCodeInt 3 分化双路零值返 200）；DWARF 细分照录开批行（int 13@0xf3a640+int64 "
               "28@0xf3a700+bool 8@0xf3a500+float64 1+time.Time 1，P06-B15 报告已恢复无需新分析）；级联：七活"
               "载体源码例行重钉（spawn 闭包全审计：每载体 VERIFY FAIL 断言+PASS 消息字面量逐条重定向）+0043 v2+"
               "0042 v3+0041 v4+0040 v5+0039 v6+0038 v7+0036 v8+0034 审计零触碰（self-test 活钉扎仅耦合 "
               "MOD-006.json 未变面，行保持 v5/S-031，已披露）+036 v87→v88+VAL-P06-002 跟随 v88；不新开 issue；"
               "FP/MT 零触碰；§12 扫描零命中；gofmt -l 零输出；go build BLOCK（go.sum 未生成+DEP-082 内网模块，"
               "R07 属 P09——如实记录不虚报，测试未实际运行）")
SH_ROW_ARTS = ("ART-P07-0044（本脚本 REGISTRATION_SCRIPT）；ART-P07-0043 v2/ART-P07-0042 v3/ART-P07-0041 v4/"
               "ART-P07-0040 v5/ART-P07-0039 v6/ART-P07-0038 v7/ART-P07-0036 v8（七活载体重钉）；"
               "batch_tasks/project_tasks P07-B25 开批行")
SH_ROW_PLAN = ("B25 首批实施（9 函数重建：intid.go 续建+映射+FP 行，沿 B23/B24 产出规范；intid 剩余 51→42 如实"
               "调和）；int64/bool/float/time 模板批次随后续轮次按 §8 自适应放量；R07 编译验证属 P09（go.sum 留 "
               "P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换"
               "待用户操作）")
SH_ROW_NOTES = ("B24 复审 PASS（3 项保留如实入档：go.sum/DEP-082 编译阻塞测试设计通过≠测试运行通过/R3M·R3N 冻结"
                "验证链 full 非全链 PASS/本轮未本地复跑 R3V 自测与七载体验证依据提交内独立审查记录）；B25 开批行"
                "先行（actual 留空待收口回填）；零函数触碰（R06 78 不变）；FP/MT 零触碰；七活载体重钉+0034 审计"
                "零触碰（self-test 活钉扎仅耦合 MOD-006.json 未变面，已披露）；不新开 issue；R3N 及更早载体零"
                "触碰；锚点 {T}；issue_tracker 103 行零触碰")

B25_BT_NOTE = ("①开批行先行：本行为开批态行（status=IN_PROGRESS，actual_effort_hours 留空待收口回填）；"
               "②外审 2026-12-03 复审通过解锁 B25（GitHub 静态复审 HEAD 25bd36e：B24 通过，25 函数交付零新 P1；"
               "3 项保留如实入档——go.sum/DEP-082 编译阻塞 R07/P09 测试设计通过≠测试运行通过、R3M/R3N 历史冻结"
               "验证状态未解决 full 模式不得宣称全链 PASS、本轮未本地复跑 R3V 自测/七载体验证/ELF 独立复核依据"
               "提交内独立审查记录），优先 MOD-006 剩余 51、int 断言族首例批；③HttpCodeInt（FUNC-0xd1a760）系"
               "分化成员（45 指令，双路零值返 200 而非 0），与 8 同构成员同批完成 int 断言模板首例验证；④DWARF "
               "细分事实（开批即录，无需新分析）：intid 剩余 51=int 断言 13（描述符 0xf3a640）+int64 断言 28"
               "（0xf3a700，断言后同宽转 int）+bool 8（0xf3a500）+float64 1+time.Time 1，已由 P06-B15 报告恢复；"
               "int64/bool/float/time 模板批次随后续轮次按 §8 自适应放量；⑤9/51 部分交付，mapping summary 如实"
               "调和（实施收口轮落表）；⑥batch_strategy 沿表内既有枚举 adaptive_mini_batch_dependency_closure；"
               "⑦R07 编译验证属 P09（go.sum 留 P09 生成）")
B25_INPUT_ARTIFACTS = ("analysis/function_reports/FUNC-0xd1a520..FUNC-0xd1a760(P06-B15 五件套交付件);"
                       "ghidra_proj/tpg_app.gpr;analysis/disassembly/db(ART-P04-009);"
                       "tracking/csv/function_master.csv(ART-P02-001);tracking/csv/dependency_master.csv;"
                       "reconstruction/go.mod;reconstruction/app/internal/pkg/intid/intid.go(B24 后 37 函数)")
B25_OUTPUT_ARTIFACTS = ("reconstruction/app/internal/pkg/intid/intid.go(续建，计划路径，待 B25 收口登记);"
                        "analysis/reconstruction/source_mapping/MOD-006.json(续建，计划);"
                        "reconstruction/app/internal/pkg/intid/intid_test.go(续建，计划);"
                        "tracking/csv/function_progress.csv(9 行 R06，实施收口轮落表)")
B25_ACCEPTANCE = ("三方一致 9/9（mapping.file 存在+symbol 按形态解析+映射 r_state==function_progress 列，"
                  "R06 短形归一）；函数头四要素 9/9；int 断言模板首例批同构成员坐标逐一相符；HttpCodeInt 双路零值"
                  "返 200 分化逐 asm 坐标核实；intid 剩余 51→42 如实调和（mapping summary==module_tasks rec=="
                  "源码函数数）；gofmt -l 零输出；go.mod↔dependency_master 无新增依赖；§12 扫描新交付面零命中；"
                  "本批 --verify PASS")
B25_COMPLEXITY = ("MIXED(9 业务 R01_SOURCE_IDENTIFIED 起批；8×int 断言模板同构+HttpCodeInt 45 指令分化"
                  "（双路零值返 200 而非 0）；DWARF 细分已恢复=int 断言 13（描述符 0xf3a640）+int64 断言 28"
                  "（0xf3a700，断言后同宽转 int）+bool 8（0xf3a500）+float64 1+time.Time 1；深度=R02..R06 "
                  "每函数源码实现；占位纪律=证据驱动受控占位；编译 R07 留 P09)")
B25_FUNCTION_IDS = ("FUNC-0xd1a520;FUNC-0xd1a5e0;FUNC-0xd1a8e0;FUNC-0xd1aa60;FUNC-0xd187e0;"
                    "FUNC-0xd18660;FUNC-0xd1a820;FUNC-0xd1aee0;FUNC-0xd1a760")

SELF_DESC = ("P07-B24 R3W 复审通过收口+B25 开批登记脚本：①收口：外审复审 PASS（GitHub 静态复审 HEAD 25bd36e："
             "B24 通过，25 函数交付零新 P1；3 保留如实入档——go.sum/DEP-082 编译阻塞 R07/P09 测试设计通过≠测试"
             "运行通过、R3M/R3N 历史冻结验证状态未解决 full 模式不得宣称全链 PASS、本轮未本地复跑 R3V 自测/七载体"
             "验证/ELF 独立复核依据提交内独立审查记录）四面落位（checkpoint/manifest 尾注/SH 行/验证器复跑）；"
             "②开批（R3S 捆绑先例）：BT 24→25 行+PT 110→111 行（P07-B25 IN_PROGRESS actual 留空，9 函数 int "
             "断言模板首例批 8 同构+HttpCodeInt 45i 分化双路零值返 200，高入度降序）+checkpoint "
             "current_batch_id P07-B24→P07-B25（last_completed_task_id 保持 P07-B24 收口轮语义）；③级联：七活"
             "载体源码例行重钉（r3v/r3u/r3t/r3s/r3r/r3p/r3o，spawn 闭包=本轮 (R3V,R3U)+r3v (R3U,R3T)+r3u "
             "(R3T,R3S)+r3t (R3S,R3R)+r3s (R3R,R3P)+r3r (R3P,R3O)+r3p (R3O,R3N 冻结)+r3o (R3N 冻结,R3M) 全"
             "审计——每载体 VERIFY FAIL 断言+PASS 消息字面量逐条重定向；0034 审计后零触碰：self-test 活钉扎仅"
             "耦合 MOD-006.json 本轮未变面+历史 verify 引脚冻结如旧，行保持 v5/S-031，已披露）+0043 v2+0042 v3+"
             "0041 v4+0040 v5+0039 v6+0038 v7+0036 v8+036 快照 v87→v88（3940 行 0 drift）+VAL-P06-002 跟随 "
             "v88+checkpoint 指针 S-20261201-032；不新开 issue；零函数触碰（R06 78 不变）；FP/MT 零触碰"
             "（ART-P02-002 保持 v30，MOD-006 reconstructed 保持 37）；R3N 及更早载体零触碰；深度开关语义不变"
             "（AGENTS §12.1：shallow 默认不向下 spawn，full 递归 (R3V,R3U)，full 下探仍触及冻结陈旧 R3N 链——"
             "既定披露非全链 PASS）；④核验面：gofmt -l 零输出+裸验证器全表 0 drift+§12 扫描零命中；go build "
             "BLOCK（go.sum 未生成+DEP-082 内网模块，R07 编译验证属 P09——既有事项，不虚报编译过，测试未实际"
             "运行）。IT 103 行零触碰。零触碰：FP/MT/EVREG/intid.go/intid_test.go/MOD-006.json/MOD-008.json/"
             "log.go/十三份 B21 交付物/冻结面 0014-0016/UNTOUCHED 行（0017..0029+0034+0035）/44 份 R3R 期报告行"
             "（v2）/go.mod/AGENTS.md/session_history 已提交行/p03+p05 验证器/census；事务载体=一次性守卫"
             "（registry 行存在性判据）+严格前置状态断言+BaseException 字节回滚+零触碰断言；自带 --self-test/"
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
                      tag="R3W"):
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
    if R3W_VAL002_FOLLOW in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v88 marker already present (target spent)")
    if not r[15].endswith(R3V_VAL002_FOLLOW):
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} not at the R3V tail (drifted)")
    r[14] = T
    r[15] = r[15] + R3W_VAL002_FOLLOW
    return out


def build_ck(c, T, pre_plan):
    if c.get("last_session_id") != R3V_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_session_id "
                 f"{c.get('last_session_id')!r} != {R3V_SESSION!r} (target spent)")
    if c.get("last_completed_task_id") != BATCH \
            or c.get("status") != "P07_IN_PROGRESS" \
            or c.get("current_phase") != "P07_IN_PROGRESS" \
            or c.get("current_batch_id") != BATCH \
            or c.get("current_module_id") != "MOD-006":
        sys.exit("PRECONDITION REFUSAL: checkpoint untouched keys drifted")
    if c.get("last_checkpoint_time") != R3V_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_checkpoint_time "
                 f"{c.get('last_checkpoint_time')!r} != {R3V_ANCHOR!r}")
    if CK_R3W_PREFIX in c.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: checkpoint R3W paragraph already present")
    if c.get("next_session_plan") != pre_plan:
        sys.exit("PRE-WRITE REFUSAL: checkpoint next_session_plan drifted")
    new_c = dict(c)
    # the CLOSURE+OPENING move (the R3S precedent): last_completed_task_id
    # STAYS P07-B24 (kept until the B25 closure round); the batch pointer
    # MOVES to P07-B25; the module pointer stays MOD-006
    new_c["last_session_id"] = SESSION
    new_c["last_checkpoint_time"] = T
    new_c["current_batch_id"] = NEW_BATCH
    new_c["next_session_plan"] = R3W_CK_NEXT_PLAN
    new_c["notes"] = new_c.get("notes", "") + CK_R3W_NOTE.replace("{T}", T)
    return new_c


def build_mf(m, T):
    if m.get("status") != MF_STATUS_OK:
        sys.exit(f"PRE-WRITE REFUSAL: manifest status {m.get('status')!r} != "
                 f"{MF_STATUS_OK!r} (must stay)")
    if MF_R3W_PREFIX in m.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: manifest R3W paragraph already present")
    if m.get("binary_id") != BINARY_ID:
        sys.exit("PRE-WRITE REFUSAL: manifest binary_id drift")
    new_m = dict(m)
    new_m["notes"] = new_m.get("notes", "") + MF_R3W_NOTE.replace("{T}", T)
    return new_m


def build_sh(sh_rows, T):
    if any(r and r[0] == SESSION for r in sh_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: session_history {SESSION} row already "
                 "present (target spent)")
    if not sh_rows or not sh_rows[-1] or sh_rows[-1][0] != R3V_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{(sh_rows[-1][0] if sh_rows and sh_rows[-1] else None)!r} "
                 f"!= {R3V_SESSION!r}")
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
    """The P07-B25 opening row (16 columns, the B23/B24 opening-row shape;
    status IN_PROGRESS, actual hours empty until the closure round)."""
    if any(r and r[0] == NEW_BATCH for r in bt_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: batch_tasks {NEW_BATCH} row already "
                 "present (target spent)")
    if not bt_rows or not bt_rows[-1] or bt_rows[-1][0] != BATCH \
            or bt_rows[-1][10] != "COMPLETED" or bt_rows[-1][9] != "1":
        sys.exit(f"PRE-WRITE REFUSAL: batch_tasks tail is not the {BATCH} "
                 "COMPLETED row (drifted)")
    row = [NEW_BATCH, "MOD-006",
           "B25 首批：intid int 断言族首例批（8 同构+HttpCodeInt 分化，高入度降序）",
           "adaptive_mini_batch_dependency_closure",
           B25_FUNCTION_IDS, "9", B25_COMPLEXITY,
           "P06-B15;P07-B21;P07-B22;P07-B23;P07-B24",
           "1", "", "IN_PROGRESS", SESSION,
           B25_INPUT_ARTIFACTS, B25_OUTPUT_ARTIFACTS,
           B25_ACCEPTANCE, B25_BT_NOTE]
    assert len(row) == 16
    for col in (2, 6, 12, 13, 14, 15):
        scan_cred_fields([row[col]], f"bt[{col}]")
    return bt_rows + [row]


def build_pt(pt_rows, T):
    """The P07-B25 IN_PROGRESS row (15 columns, the B23 opening-row shape;
    started_at = this round's anchor placeholder, completed_at empty)."""
    if any(r and r[0] == NEW_BATCH for r in pt_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: project_tasks {NEW_BATCH} row already "
                 "present (target spent)")
    if not pt_rows or not pt_rows[-1] or pt_rows[-1][0] != BATCH \
            or pt_rows[-1][6] != "COMPLETED" or pt_rows[-1][13] == "":
        sys.exit(f"PRE-WRITE REFUSAL: project_tasks tail is not the {BATCH} "
                 "COMPLETED row (drifted)")
    row = [NEW_BATCH, "P07",
           "P07-B25 首批：intid int 断言族首例批（MOD-006 9 函数）源码重建",
           "B25 开批（S-20261201-032 外审复审通过解锁）：intid int 断言族 8 同构（PromptTokensInt in=53/"
           "PromptCacheHitTokensInt in=35/CompletionTokensInt in=25/AdmQidInt in=19/CreatedInt in=15/"
           "DemoteLevelInt in=10/PromptOrgTokensInt in=8/RealOrgIdInt in=7）+HttpCodeInt（45 指令分化："
           "双路零值返 200 而非 0，in=3）；深度 R02..R06；编译 R07 留 P09",
           "P07-B24", "", "IN_PROGRESS", "AI", NEW_BATCH,
           B25_INPUT_ARTIFACTS, B25_OUTPUT_ARTIFACTS, B25_ACCEPTANCE,
           T[:13] + ":00:00Z", "", B25_BT_NOTE]
    assert len(row) == 15
    for col in (2, 3, 9, 10, 11, 14):
        scan_cred_fields([row[col]], f"pt[{col}]")
    return pt_rows + [row]


# --------------------------- the carrier re-pins ------------------------------

def build_r3v_v2(src):
    """R3V registrar (ART-P07-0043) v1 -> v2: the live shallow-verify pins move
    to the S-032 terminal state (the ck current_batch P07-B25 move with the
    completed pin kept, the BT/PT B25-opening shapes, the 0034 frozen-stable
    pin, the CARRIERS loop narrowed to the six live rows). Every VERIFY FAIL
    assertion and PASS-message literal audited. All R3V-era constants KEPT."""
    src = _sub1(src, '\nSNAP_VER_PREV = "86"\n', '\nSNAP_VER_PREV = "87"\n',
                "r3v snap prev def")
    src = _sub1(src, '\nSNAP_VER_NEW = "87"\n', '\nSNAP_VER_NEW = "88"\n',
                "r3v snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3939      # 3938 + 1 (this script's self row; the delivery/carrier rows re-pinned in place)",
                "\nFINAL_ROWS = 3940      # 3939 + 1 (the R3W self row; the opening/carrier rows re-pinned in place)",
                "r3v final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 112    # 111 + this round's session row",
                "\nSH_ROWS_FINAL = 113    # 112 + this round's session row",
                "r3v sh rows def")
    src = _sub1(src,
                "\nBT_ROWS_PRE = 23\nBT_ROWS_NEW = 24\nPT_ROWS_PRE = 109\nPT_ROWS_NEW = 110\n",
                "\nBT_ROWS_PRE = 24\nBT_ROWS_NEW = 25\nPT_ROWS_PRE = 110\nPT_ROWS_NEW = 111\n",
                "r3v bt/pt row defs")
    # run_verify pins
    src = _sub1(src,
                '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != SELF_ART:\n        sys.exit(f"VERIFY FAIL: registry not at the R3V terminal state "',
                '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0044":\n        sys.exit(f"VERIFY FAIL: registry not at the R3W terminal state (the R3W re-pin target) "',
                "r3v ar tail")
    src = _sub1(src,
                '                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / {SELF_ART})")',
                '                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / \\"ART-P07-0044\\")")',
                "r3v ar tail msg")
    src = _sub1(src,
                '    if self_row is None or self_row[10] != "1" or self_row[12] != SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} "\n                 "reg==disk state")',
                '    if self_row is None or self_row[10] != "2" or self_row[12] != DIRRECT_R3W_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3V_V2_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3W_SESSION} "\n                 "reg==disk state (the R3W re-pin)")',
                "r3v self pin")
    src = _sub1(src,
                'CARRIERS = (\n    (R3U_SELF_ART, R3U_SCRIPT, R3U_V2_SUFFIX, "1"),\n    (R3T_SELF_ART, R3T_SCRIPT, R3T_V3_SUFFIX, "2"),\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_V4_SUFFIX, "3"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_V5_SUFFIX, "4"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_V6_SUFFIX, "5"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_V7_SUFFIX, "6"),\n    (R3M_ART, R3M_SCRIPT, R3M_V5_SUFFIX, "4"),\n)',
                'CARRIERS = (\n    (R3U_SELF_ART, R3U_SCRIPT, R3U_V3_SUFFIX, "2"),\n    (R3T_SELF_ART, R3T_SCRIPT, R3T_V4_SUFFIX, "3"),\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_V5_SUFFIX, "4"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_V6_SUFFIX, "5"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_V7_SUFFIX, "6"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_V8_SUFFIX, "7"),\n)',
                "r3v carriers")
    src = _sub1(src,
                'want_v = str(int(want_pre_v) + 1)  # the bump\'s post version\n        r = byid.get(aid)\n        b = open(f"{ROOT}/{path}", "rb").read()\n        if r is None or r[10] != want_v or r[12] != SESSION \\',
                'want_v = str(int(want_pre_v) + 1)  # the bump\'s post version\n        r = byid.get(aid)\n        b = open(f"{ROOT}/{path}", "rb").read()\n        if r is None or r[10] != want_v or r[12] != DIRRECT_R3W_SESSION \\',
                "r3v carriers loop session")
    src = _sub1(src,
                '            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {SESSION} "\n                     "reg==disk state (the R3V re-pin)")',
                '            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3W_SESSION} "\n                     "reg==disk state (the R3W re-pin)")',
                "r3v carriers loop msg")
    # the 0034 frozen-stable pin replaces the CARRIERS entry (audited
    # zero-touch this round: its self-test live pins track only MOD-006.json)
    src = _sub1(src,
                '    # the re-pinned sources carry the R3V constants\n    for path in (R3U_SCRIPT, R3T_SCRIPT, R3S_SCRIPT, R3R_SCRIPT, R3P_SCRIPT,\n                 R3O_SCRIPT):\n        if "DIRRECT_R3V_SESSION" not in open(f"{ROOT}/{path}",\n                                             encoding="utf-8").read():\n            sys.exit(f"VERIFY FAIL: {path} does not carry the R3V constants")',
                '    # the R3M row stays frozen at v5 (audited zero-touch this round;\n'
                '    # its self-test live pins track only MOD-006.json, unchanged here)\n'
                '    r34 = byid.get(R3M_ART)\n'
                '    b34 = open(f"{ROOT}/{R3M_SCRIPT}", "rb").read()\n'
                '    if r34 is None or r34[10] != "5" or r34[12] != SESSION \\\n'
                '            or r34[6] != R3M_SCRIPT \\\n'
                '            or not r34[13].endswith(R3M_V5_SUFFIX) \\\n'
                '            or r34[9] != hashlib.sha256(b34).hexdigest() \\\n'
                '            or r34[8] != str(len(b34)):\n'
                '        sys.exit(f"VERIFY FAIL: {R3M_ART} not at the frozen v5 {SESSION} "\n'
                '                 "reg==disk state (the R3M zero-touch pin)")\n'
                '    # the re-pinned sources carry the R3W constants\n'
                '    for path in (R3U_SCRIPT, R3T_SCRIPT, R3S_SCRIPT, R3R_SCRIPT, R3P_SCRIPT,\n'
                '                 R3O_SCRIPT):\n'
                '        if "DIRRECT_R3W_SESSION" not in open(f"{ROOT}/{path}",\n'
                '                                             encoding="utf-8").read():\n'
                '            sys.exit(f"VERIFY FAIL: {path} does not carry the R3W constants")',
                "r3v 0034 pin + constants loop")
    src = _sub1(src,
                '    scan_new_files("VERIFY")\n    r36 = byid.get(SNAP_ROW)\n    snap_path = f"{ROOT}/{SNAP}"\n    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP87_DESC:',
                '    scan_new_files("VERIFY")\n    r36 = byid.get(SNAP_ROW)\n    snap_path = f"{ROOT}/{SNAP}"\n    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP88_DESC:',
                "r3v 036 desc pin")
    src = _sub1(src,
                '    if ck.get("last_session_id") != SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != SESSION:',
                '    if ck.get("last_session_id") != DIRRECT_R3W_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3W_SESSION:',
                "r3v ck ptr pin")
    src = _sub1(src,
                '    if ck.get("next_session_plan") != R3V_CK_NEXT_PLAN:\n        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")',
                '    if ck.get("next_session_plan") != R3W_CK_NEXT_PLAN:\n        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")',
                "r3v ck plan pin")
    src = _sub1(src,
                '    if ck.get("last_completed_task_id") != NEW_BATCH:\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id did not flip "\n                 "to P07-B24")',
                '    if ck.get("last_completed_task_id") != "P07-B24":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id must stay "\n                 "P07-B24 (the R3W closure round)")',
                "r3v ck completed pin")
    src = _sub1(src,
                '    if ck.get("current_batch_id") != NEW_BATCH \\\n            or ck.get("current_module_id") != "MOD-006":\n        sys.exit("VERIFY FAIL: checkpoint batch/module pointers did not move "\n                 "to P07-B24/MOD-006")',
                '    if ck.get("current_batch_id") != "P07-B25" \\\n            or ck.get("current_module_id") != "MOD-006":\n        sys.exit("VERIFY FAIL: checkpoint batch/module pointers did not move "\n                 "to P07-B25/MOD-006")',
                "r3v ck current pin")
    src = _sub1(src,
                '    if CK_R3U_PREFIX not in ck.get("notes", "") \\\n            or CK_R3T_PREFIX not in ck.get("notes", ""):\n        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")',
                '    if CK_R3W_PREFIX not in ck.get("notes", "") \\\n            or CK_R3V_PREFIX not in ck.get("notes", "") \\\n            or CK_R3T_PREFIX not in ck.get("notes", ""):\n        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")',
                "r3v ck history pin")
    src = _sub1(src,
                '    s30 = [x for x in sh[1:] if x and x[0] == R3U_SESSION]\n    if len(s30) != 1 or s30[0][4] != "P07-B23":\n        sys.exit(f"VERIFY FAIL: the {R3U_SESSION} session row missing/drifted")',
                '    s30 = [x for x in sh[1:] if x and x[0] == R3U_SESSION]\n    if len(s30) != 1 or s30[0][4] != "P07-B23":\n        sys.exit(f"VERIFY FAIL: the {R3U_SESSION} session row missing/drifted")\n    s32 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3W_SESSION]\n    if len(s32) != 1 or s32[0][4] != TASK \\\n            or s32[0][3] != "P07" or s32[0][1] != "2026-12-03" \\\n            or s32[0][8] != "0":\n        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3W_SESSION} session row missing/drifted")',
                "r3v s32 row pin")
    src = _sub1(src,
                '    if mf.get("status") != MF_STATUS_OK \\\n            or MF_R3V_PREFIX not in mf.get("notes", "") \\\n            or MF_R3U_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3V paragraph drifted")',
                '    if mf.get("status") != MF_STATUS_OK \\\n            or MF_R3W_PREFIX not in mf.get("notes", "") \\\n            or MF_R3V_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3W paragraph drifted")',
                "r3v mf pin")
    src = _sub1(src,
                '    if len(_v2) != 1 or _v2[0][14] != r36[11] \\\n            or not _v2[0][15].endswith(R3V_VAL002_FOLLOW) \\\n            or R3U_VAL002_FOLLOW not in _v2[0][15]:\n        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v87 follow state")',
                '    if len(_v2) != 1 or _v2[0][14] != r36[11] \\\n            or not _v2[0][15].endswith(R3W_VAL002_FOLLOW) \\\n            or R3V_VAL002_FOLLOW not in _v2[0][15]:\n        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v88 follow state")',
                "r3v vr pin")
    src = _sub1(src,
                '    if len(bt) - 1 != BT_ROWS_NEW or not bt or len(bt) < 4 or not bt[-1] \\\n            or bt[-1][0] != NEW_BATCH or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" or bt[-1][11] != SESSION \\\n            or bt[-2][0] != BATCH or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-028/029" \\\n            or bt[-3][0] != "P07-B22" or bt[-3][10] != "COMPLETED" \\\n            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-022/023":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B22+B23+B24 COMPLETED state")',
                '    if len(bt) - 1 != 25 or not bt or len(bt) < 5 or not bt[-1] \\\n            or bt[-1][0] != "P07-B25" or bt[-1][10] != "IN_PROGRESS" \\\n            or bt[-1][9] != "" or bt[-1][11] != DIRRECT_R3W_SESSION \\\n            or bt[-2][0] != "P07-B24" or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != SESSION \\\n            or bt[-3][0] != BATCH or bt[-3][10] != "COMPLETED" \\\n            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-028/029":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B23+B24 COMPLETED + B25 "\n                 "opening state")',
                "r3v bt pin")
    src = _sub1(src,
                '    if len(pt) - 1 != PT_ROWS_NEW \\\n            or not pt[-1] or len(pt) < 4 or pt[-1][0] != NEW_BATCH \\\n            or pt[-1][6] != "COMPLETED" or pt[-1][13] == "" \\\n            or pt[-2][0] != BATCH or pt[-2][6] != "COMPLETED" \\\n            or pt[-2][13] != R3T_ANCHOR \\\n            or pt[-3][6] != "COMPLETED" or pt[-3][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B22+B23+B24 COMPLETED state")',
                '    if len(pt) - 1 != 111 \\\n            or not pt[-1] or len(pt) < 5 or pt[-1][0] != "P07-B25" \\\n            or pt[-1][6] != "IN_PROGRESS" or pt[-1][13] != "" \\\n            or pt[-2][0] != "P07-B24" or pt[-2][6] != "COMPLETED" \\\n            or pt[-2][13] != R3V_ANCHOR \\\n            or pt[-3][0] != BATCH or pt[-3][6] != "COMPLETED" \\\n            or pt[-3][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B23+B24 COMPLETED + "\n                 "B25 opening state")',
                "r3v pt pin")
    # the verify PASS message literals (the r3p lesson: audit them too)
    src = _sub1(src,
                '    print(f"R3V VERIFY PASS: the B24 batch delivery closed — the 25 functions "\n          f"R01 -> R06_IMPLEMENTED (intid.go 37 functions = B22 3 + B23 9 + "\n          f"B24 25; the string-descriptor family complete at 36 = 11 + 25; "\n          f"37/88 reconciled three-way: the MOD-006 mapping summary "\n          f"implemented=37 == module_tasks rec 37 == the source function "\n          f"count 37); MOD-006.json in-transaction 12 -> 37 mappings (0033 "\n          f"v4); intid_test.go 8 tests incl. TestPotVarString + the 30-entry "\n          f"table (0037 v4); the FP 25 rows (R06 78, ART-P02-002 v30); the "\n          f"B24 batch opened AND closed in one round (BT/PT COMPLETED rows, "\n          f"actual=1, the ck last_completed_task_id flipped to P07-B24 and "\n          f"current_batch_id moved to P07-B24); the seven carriers re-pinned "\n          f"(0042 v2 / 0041 v3 / 0040 v4 / 0039 v5 / 0038 v6 / 0036 v7 / "\n          f"0034 v5 — the disclosed R3M coupling; every VERIFY FAIL assertion "\n          f"+ PASS literal audited); the self row ART-P07-0043 (v1, "\n          f"reg==disk); registry {FINAL_ROWS} rows tail \\"{SELF_ART}\\"; 036 "\n          f"v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift); checkpoint "\n          f"pointer {SESSION} == the session_history tail ({SH_ROWS_FINAL} "\n          f"rows); R3N and earlier carriers byte-untouched (0034 updated per "\n          f"the disclosed coupling); the depth-switch semantics unchanged "\n          f"(shallow: this verify spawns nothing below; full: the R3U+R3T "\n          f"2-tuple; full below the repaired boundary still descends into "\n          f"the frozen-stale R3N chain — disclosed, NOT a full-chain PASS); "\n          f"gofmt -l zero output; the tests NOT claimed to have run (compile "\n          f"R07/P09, go build BLOCKED — go.sum + DEP-082, recorded not "\n          f"claimed); bare validator 0 drift against {ROOT}")',
                '    print(f"R3W VERIFY PASS: the B24 re-review PASSED (the GitHub static "\n          f"review at HEAD 25bd36e — B24 accepted, zero new P1 across the 25 "\n          f"delivered functions; the 3 reservations recorded: go.sum/DEP-082 "\n          f"compile block R07/P09, test-design-passed != test-run-passed; the "\n          f"R3M/R3N frozen-stale verify chains unresolved, full mode is NOT a "\n          f"full-chain PASS; this round did not re-run the R3V self-test/the "\n          f"seven-carrier verifies/the ELF re-check locally, per the in-commit "\n          f"independent review records) and the B25 batch opened — intid.go 37 "\n          f"functions zero-touch (B22 3 + B23 9 + B24 25, 37/88 three-way "\n          f"reconciliation intact); the B25 opening rows (BT/PT IN_PROGRESS, "\n          f"actual hours empty, 9 int-assertion functions 8 homogeneous + "\n          f"HttpCodeInt the 45i divergence; the ck last_completed_task_id "\n          f"kept P07-B24 and current_batch_id moved to P07-B25); the seven live "\n          f"carriers re-pinned (0043 v2 / 0042 v3 / 0041 v4 / 0040 v5 / "\n          f"0039 v6 / 0038 v7 / 0036 v8 — the R3W cascade; 0034 audited "\n          f"zero-touch at v5; every VERIFY FAIL assertion + PASS literal "\n          f"audited); the self row ART-P07-0044 (v1, reg==disk); registry "\n          f"{FINAL_ROWS} rows tail \\"ART-P07-0044\\"; 036 "\n          f"v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift); checkpoint "\n          f"pointer {DIRRECT_R3W_SESSION} == the session_history tail ({SH_ROWS_FINAL} "\n          f"rows); R3N and earlier carriers byte-untouched (0034 frozen v5 "\n          f"per the audit); the depth-switch semantics unchanged "\n          f"(shallow: this verify spawns nothing below; full: the R3U+R3T "\n          f"2-tuple; full below the repaired boundary still descends into "\n          f"the frozen-stale R3N chain — disclosed, NOT a full-chain PASS); "\n          f"gofmt -l zero output; the tests NOT claimed to have run (compile "\n          f"R07/P09, go build BLOCKED — go.sum + DEP-082, recorded not "\n          f"claimed); bare validator 0 drift against {ROOT}")',
                "r3v pass msg")
    # the new R3W constants block (appended after the R3V-era constants)
    src = _sub1(src,
                'MOD006_BASE_FIDS = ("FUNC-0xd17720", "FUNC-0xd1afa0", "FUNC-0xd1b120")\n',
                'MOD006_BASE_FIDS = ("FUNC-0xd17720", "FUNC-0xd1afa0", "FUNC-0xd1b120")\n\n'
                '# ---- R3W (the B24 re-review closure + the B25 opening) constants, added by the R3W round ----\n'
                'DIRRECT_R3W_SESSION = "S-20261201-032"\n'
                'R3W_VAL002_FOLLOW = \'；executed_at 跟随 v88 快照（P07-B24 复审通过收口+B25 开批）\'\n'
                f'SNAP88_DESC = {SNAP88_DESC!r}\n'
                f'R3W_CK_NEXT_PLAN = {R3W_CK_NEXT_PLAN!r}\n'
                'MF_R3W_PREFIX = " P07-B24 R3W B24 re-review PASS closure + B25 opening (S-20261201-032"\n'
                'CK_R3W_PREFIX = " P07-B24 R3W B24 复审通过收口+B25 开批轮（S-20261201-032"\n'
                'R3V_ANCHOR = "2026-12-03T14:53:45Z"\n'
                f'R3V_V2_SUFFIX = {R3V_V2_SUFFIX!r}\n'
                f'R3U_V3_SUFFIX = {R3U_V3_SUFFIX!r}\n'
                f'R3T_V4_SUFFIX = {R3T_V4_SUFFIX!r}\n'
                f'R3S_V5_SUFFIX = {R3S_V5_SUFFIX!r}\n'
                f'R3R_V6_SUFFIX = {R3R_V6_SUFFIX!r}\n'
                f'R3P_V7_SUFFIX = {R3P_V7_SUFFIX!r}\n'
                f'R3O_V8_SUFFIX = {R3O_V8_SUFFIX!r}\n',
                "r3v constants")
    return src


def build_r3u_v3(src):
    """R3U registrar (ART-P07-0042) v2 -> v3: the live shallow-verify pins move
    to the S-032 terminal state (the ck P07-B25 move with the completed pin
    kept, the BT/PT B25-opening shapes incl. the erratum-row window shift
    -2 -> -3, the 0034 frozen-stable pin). Every VERIFY FAIL assertion and
    PASS-message literal audited. All R3U-era constants KEPT."""
    src = _sub1(src, '\nSNAP_VER_PREV = "86"\n', '\nSNAP_VER_PREV = "87"\n',
                "r3u snap prev def")
    src = _sub1(src, '\nSNAP_VER_NEW = "87"\n', '\nSNAP_VER_NEW = "88"\n',
                "r3u snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3939      # 3938 + 1 (the R3V self row; the B24 delivery rows re-pinned in place)",
                "\nFINAL_ROWS = 3940      # 3939 + 1 (the R3W self row; the opening/carrier rows re-pinned in place)",
                "r3u final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 112    # 111 + this round's session row",
                "\nSH_ROWS_FINAL = 113    # 112 + this round's session row",
                "r3u sh rows def")
    # run_verify pins
    src = _sub1(src,
                '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0043":\n        sys.exit(f"VERIFY FAIL: registry not at the R3V terminal state (the R3V re-pin target) "',
                '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0044":\n        sys.exit(f"VERIFY FAIL: registry not at the R3W terminal state (the R3W re-pin target) "',
                "r3u ar tail")
    src = _sub1(src,
                '                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / \\"ART-P07-0043\\")")',
                '                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / \\"ART-P07-0044\\")")',
                "r3u ar tail msg")
    src = _sub1(src,
                '    if self_row is None or self_row[10] != "2" or self_row[12] != DIRRECT_R3V_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3U_V2_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                '    if self_row is None or self_row[10] != "3" or self_row[12] != DIRRECT_R3W_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3U_V3_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R3W_SESSION} "\n                 "reg==disk state (the R3W re-pin)")',
                "r3u self pin")
    src = _sub1(src,
                'CARRIERS = (\n    (R3M_ART, R3M_SCRIPT, R3M_R3V_SUFFIX, "4"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_R3V_SUFFIX, "6"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_R3V_SUFFIX, "5"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_R3V_SUFFIX, "4"),\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_R3V_SUFFIX, "3"),\n    (R3T_SELF_ART, R3T_SCRIPT, R3T_R3V_SUFFIX, "2"),\n)',
                'CARRIERS = (\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_R3W_SUFFIX, "7"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_R3W_SUFFIX, "6"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_R3W_SUFFIX, "5"),\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_R3W_SUFFIX, "4"),\n    (R3T_SELF_ART, R3T_SCRIPT, R3T_R3W_SUFFIX, "3"),\n)',
                "r3u carriers")
    src = _sub1(src,
                '        if r is None or r[10] != want_v or r[12] != DIRRECT_R3V_SESSION \\',
                '        if r is None or r[10] != want_v or r[12] != DIRRECT_R3W_SESSION \\',
                "r3u carriers loop session")
    src = _sub1(src,
                '            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3V_SESSION} "\n                     "reg==disk state (the R3V re-pin)")',
                '            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3W_SESSION} "\n                     "reg==disk state (the R3W re-pin)")',
                "r3u carriers loop msg")
    # the 0034 frozen-stable pin (audited zero-touch this round)
    src = _sub1(src,
                '    # the re-pinned sources carry the R3U constants; the diagnostic erratum',
                '    # the R3M row stays frozen at v5 (audited zero-touch this round;\n'
                '    # its self-test live pins track only MOD-006.json, unchanged here)\n'
                '    r34 = byid.get(R3M_ART)\n'
                '    b34 = open(f"{ROOT}/{R3M_SCRIPT}", "rb").read()\n'
                '    if r34 is None or r34[10] != "5" or r34[12] != R3V_SESSION \\\n'
                '            or r34[6] != R3M_SCRIPT \\\n'
                '            or not r34[13].endswith(R3M_R3V_SUFFIX) \\\n'
                '            or r34[9] != hashlib.sha256(b34).hexdigest() \\\n'
                '            or r34[8] != str(len(b34)):\n'
                '        sys.exit(f"VERIFY FAIL: {R3M_ART} not at the frozen v5 {R3V_SESSION} "\n'
                '                 "reg==disk state (the R3M zero-touch pin)")\n'
                '    # the re-pinned sources carry the R3U constants; the diagnostic erratum',
                "r3u 0034 pin")
    src = _sub1(src,
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP87_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP88_DESC:',
                "r3u 036 desc pin")
    src = _sub1(src,
                '    if ck.get("last_session_id") != DIRRECT_R3V_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3V_SESSION:',
                '    if ck.get("last_session_id") != DIRRECT_R3W_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3W_SESSION:',
                "r3u ck ptr pin")
    src = _sub1(src,
                '    if ck.get("next_session_plan") != R3V_CK_NEXT_PLAN:\n        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")',
                '    if ck.get("next_session_plan") != R3W_CK_NEXT_PLAN:\n        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")',
                "r3u ck plan pin")
    src = _sub1(src,
                '    if ck.get("last_completed_task_id") != "P07-B24":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id did not flip "\n                 "to P07-B24")',
                '    if ck.get("last_completed_task_id") != "P07-B24":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id must stay "\n                 "P07-B24 (the R3W closure round)")',
                "r3u ck completed pin")
    src = _sub1(src,
                '    if ck.get("current_batch_id") != "P07-B24" \\\n            or ck.get("current_module_id") != "MOD-006":\n        sys.exit("VERIFY FAIL: checkpoint batch/module pointers did not move "\n                 "to P07-B24")',
                '    if ck.get("current_batch_id") != "P07-B25" \\\n            or ck.get("current_module_id") != "MOD-006":\n        sys.exit("VERIFY FAIL: checkpoint batch/module pointers did not move "\n                 "to P07-B25")',
                "r3u ck current pin")
    src = _sub1(src,
                '            or MF_R3V_PREFIX not in mf.get("notes", "") \\\n            or MF_R3U_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3V paragraph drifted")',
                '            or MF_R3W_PREFIX not in mf.get("notes", "") \\\n            or MF_R3V_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3W paragraph drifted")',
                "r3u mf pin")
    src = _sub1(src,
                'or not _v2[0][15].endswith(R3V_VAL002_FOLLOW) \\\n            or R3T_VAL002_FOLLOW not in _v2[0][15]:\n        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v86 follow state")',
                'or not _v2[0][15].endswith(R3W_VAL002_FOLLOW) \\\n            or R3V_VAL002_FOLLOW not in _v2[0][15]:\n        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v88 follow state")',
                "r3u vr pin")
    src = _sub1(src,
                '    if len(bt) - 1 != 24 or not bt or len(bt) < 4 or not bt[-1] \\\n            or bt[-1][0] != "P07-B24" or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-031" \\\n            or bt[-2][0] != BATCH or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-028/029":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B23+B24 COMPLETED state")\n    _btr = bt[-2]',
                '    if len(bt) - 1 != 25 or not bt or len(bt) < 5 or not bt[-1] \\\n            or bt[-1][0] != "P07-B25" or bt[-1][10] != "IN_PROGRESS" \\\n            or bt[-1][9] != "" or bt[-1][11] != DIRRECT_R3W_SESSION \\\n            or bt[-2][0] != "P07-B24" or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-031" \\\n            or bt[-3][0] != BATCH or bt[-3][10] != "COMPLETED" \\\n            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-028/029":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B23+B24 COMPLETED + B25 "\n                 "opening state")\n    _btr = bt[-3]',
                "r3u bt pin")
    src = _sub1(src,
                '    if len(pt) - 1 != 110 \\\n            or not pt[-1] or len(pt) < 4 or pt[-1][0] != "P07-B24" \\\n            or pt[-1][6] != "COMPLETED" or pt[-1][13] == "" \\\n            or pt[-2][0] != BATCH or pt[-2][6] != "COMPLETED" \\\n            or pt[-2][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B23+B24 COMPLETED state")\n    _ptr = pt[-2]',
                '    if len(pt) - 1 != 111 \\\n            or not pt[-1] or len(pt) < 5 or pt[-1][0] != "P07-B25" \\\n            or pt[-1][6] != "IN_PROGRESS" or pt[-1][13] != "" \\\n            or pt[-2][0] != "P07-B24" or pt[-2][6] != "COMPLETED" \\\n            or pt[-2][13] == "" \\\n            or pt[-3][0] != BATCH or pt[-3][6] != "COMPLETED" \\\n            or pt[-3][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B23+B24 COMPLETED + "\n                 "B25 opening state")\n    _ptr = pt[-3]',
                "r3u pt pin")
    # the PASS message literals
    src = _sub1(src,
                '          f"then-actual expectation 12 — superseded by the R3V 37-alignment "\n          f"(the expectation logic untouched; the frozen r3n "',
                '          f"then-actual expectation 12 — superseded by the R3V 37-alignment, "\n          f"unchanged by R3W (the expectation logic untouched; the frozen r3n "',
                "r3u msg fatal phrase")
    src = _sub1(src,
                '          f"bounded); the R3V B24 delivery re-pinned the cascade (0034 v5 / "\n          f"0036 v7 / 0038 v6 + 0039 v5 / 0040 v4 / 0041 v3 + 0042 v2) + the "\n          f"self row ART-P07-0043 (registry {FINAL_ROWS} rows tail "\n          f"\\"ART-P07-0043\\", v1, reg==disk); 036 v{SNAP_VER_NEW} "',
                '          f"bounded); the R3W closure+B25-opening round re-pinned the live "\n          f"cascade (0036 v8 / 0038 v7 + 0039 v6 / 0040 v5 / 0041 v4 + "\n          f"0042 v3 + 0043 v2) with 0034 audited zero-touch at v5 + the "\n          f"self row ART-P07-0044 (registry {FINAL_ROWS} rows tail "\n          f"\\"ART-P07-0044\\", v1, reg==disk); 036 v{SNAP_VER_NEW} "',
                "r3u msg rows phrase")
    src = _sub1(src,
                '          f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer "\n          f"{DIRRECT_R3V_SESSION} == the session_history tail "\n          f"({SH_ROWS_FINAL} rows), "',
                '          f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer "\n          f"{DIRRECT_R3W_SESSION} == the session_history tail "\n          f"({SH_ROWS_FINAL} rows), "',
                "r3u msg ck phrase")
    src = _sub1(src,
                '          f"last_completed_task_id=P07-B24 (the R3V delivery flip, "\n          f"current_batch_id moved to P07-B24); r3m\'s "',
                '          f"last_completed_task_id=P07-B24 kept (the R3W closure round, "\n          f"current_batch_id moved to P07-B25); r3m\'s "',
                "r3u msg completed phrase")
    # the new R3W constants block (appended after the R3V-era block; nothing removed)
    src = _sub1(src,
                "R3M_R3V_SUFFIX = '；v5（P07-B24/S-20261201-031 B24 交付轮）：跨载体 self-test 状态耦合随动——load_mappings 接受 37 映射/summary 37（历史 verify 引脚不触碰）；sha/size 随写入重算'\n",
                "R3M_R3V_SUFFIX = '；v5（P07-B24/S-20261201-031 B24 交付轮）：跨载体 self-test 状态耦合随动——load_mappings 接受 37 映射/summary 37（历史 verify 引脚不触碰）；sha/size 随写入重算'\n\n"
                '# ---- R3W (the B24 re-review closure + the B25 opening) constants, added by the R3W round ----\n'
                'DIRRECT_R3W_SESSION = "S-20261201-032"\n'
                'R3V_SESSION = "S-20261201-031"\n'
                'R3W_VAL002_FOLLOW = \'；executed_at 跟随 v88 快照（P07-B24 复审通过收口+B25 开批）\'\n'
                f'SNAP88_DESC = {SNAP88_DESC!r}\n'
                f'R3W_CK_NEXT_PLAN = {R3W_CK_NEXT_PLAN!r}\n'
                'MF_R3W_PREFIX = " P07-B24 R3W B24 re-review PASS closure + B25 opening (S-20261201-032"\n'
                f'R3U_V3_SUFFIX = {R3U_V3_SUFFIX!r}\n'
                f'R3T_R3W_SUFFIX = {R3T_V4_SUFFIX!r}\n'
                f'R3S_R3W_SUFFIX = {R3S_V5_SUFFIX!r}\n'
                f'R3R_R3W_SUFFIX = {R3R_V6_SUFFIX!r}\n'
                f'R3P_R3W_SUFFIX = {R3P_V7_SUFFIX!r}\n'
                f'R3O_R3W_SUFFIX = {R3O_V8_SUFFIX!r}\n',
                "r3u constants")
    return src


def build_r3t_v4(src):
    """R3T registrar (ART-P07-0041) v3 -> v4: the live shallow-verify pins move
    to the S-032 terminal state (the ck P07-B25 move with the completed pin
    kept, the BT/PT B25-opening shapes, the 0034 frozen-stable pin replacing
    the CARRIERS R3M entry). Every VERIFY FAIL assertion and PASS-message
    literal audited. All R3T-era constants KEPT."""
    src = _sub1(src, '\nSNAP_VER_PREV = "86"\n', '\nSNAP_VER_PREV = "87"\n',
                "r3t snap prev def")
    src = _sub1(src, '\nSNAP_VER_NEW = "87"\n', '\nSNAP_VER_NEW = "88"\n',
                "r3t snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3939      # 3938 + 1 (the R3V self row; the B24 delivery rows re-pinned in place)",
                "\nFINAL_ROWS = 3940      # 3939 + 1 (the R3W self row; the opening/carrier rows re-pinned in place)",
                "r3t final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 112    # 111 + this round's session row",
                "\nSH_ROWS_FINAL = 113    # 112 + this round's session row",
                "r3t sh rows def")
    # run_verify pins
    src = _sub1(src,
                '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0043":\n        sys.exit(f"VERIFY FAIL: registry not at the R3V terminal state (the R3V re-pin target) "',
                '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0044":\n        sys.exit(f"VERIFY FAIL: registry not at the R3W terminal state (the R3W re-pin target) "',
                "r3t ar tail")
    src = _sub1(src,
                '                 f"{FINAL_ROWS} / \\"ART-P07-0043\\")")',
                '                 f"{FINAL_ROWS} / \\"ART-P07-0044\\")")',
                "r3t ar tail msg")
    src = _sub1(src,
                '    if self_row is None or self_row[10] != "3" or self_row[12] != DIRRECT_R3V_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3T_V3_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                '    if self_row is None or self_row[10] != "4" or self_row[12] != DIRRECT_R3W_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3T_V4_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v4 {DIRRECT_R3W_SESSION} "\n                 "reg==disk state (the R3W re-pin)")',
                "r3t self pin")
    src = _sub1(src,
                '    if rs is None or rs[10] != "4" or rs[12] != DIRRECT_R3V_SESSION \\\n            or rs[6] != R3S_SCRIPT \\\n            or not rs[13].endswith(R3S_V4_SUFFIX) \\\n            or rs[9] != hashlib.sha256(rs_blob).hexdigest() \\\n            or rs[8] != str(len(rs_blob)):\n        sys.exit(f"VERIFY FAIL: {R3S_SELF_ART} not at the v4 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                '    if rs is None or rs[10] != "5" or rs[12] != DIRRECT_R3W_SESSION \\\n            or rs[6] != R3S_SCRIPT \\\n            or not rs[13].endswith(R3S_V5_SUFFIX) \\\n            or rs[9] != hashlib.sha256(rs_blob).hexdigest() \\\n            or rs[8] != str(len(rs_blob)):\n        sys.exit(f"VERIFY FAIL: {R3S_SELF_ART} not at the v5 {DIRRECT_R3W_SESSION} "\n                 "reg==disk state (the R3W re-pin)")',
                "r3t rs pin")
    src = _sub1(src,
                'CARRIERS = (\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_V4_SUFFIX, "3"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_V5_SUFFIX, "4"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_V6_SUFFIX, "5"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_V7_SUFFIX, "6"),\n    ("ART-P07-0034", R3M_SCRIPT, R3M_V5_SUFFIX, "4"),\n)',
                'CARRIERS = (\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_V5_SUFFIX, "4"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_V6_SUFFIX, "5"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_V7_SUFFIX, "6"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_V8_SUFFIX, "7"),\n)',
                "r3t carriers")
    src = _sub1(src,
                '        if r is None or r[10] != want_v or r[12] != DIRRECT_R3V_SESSION \\',
                '        if r is None or r[10] != want_v or r[12] != DIRRECT_R3W_SESSION \\',
                "r3t carriers loop session")
    src = _sub1(src,
                '            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3V_SESSION} "\n                     "reg==disk state (the R3T re-pin)")',
                '            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3W_SESSION} "\n                     "reg==disk state (the R3W re-pin)")',
                "r3t carriers loop msg")
    # the 0034 frozen-stable pin (audited zero-touch this round)
    src = _sub1(src,
                '    if "R3T_CK_NEXT_PLAN" not in open(f"{ROOT}/{R3R_SCRIPT}", encoding="utf-8").read() \\\n            or "R3T_CK_NEXT_PLAN" not in open(f"{ROOT}/{R3P_SCRIPT}", encoding="utf-8").read():',
                '    # the R3M row stays frozen at v5 (audited zero-touch this round;\n'
                '    # its self-test live pins track only MOD-006.json, unchanged here)\n'
                '    r34 = byid.get("ART-P07-0034")\n'
                '    b34 = open(f"{ROOT}/{R3M_SCRIPT}", "rb").read()\n'
                '    if r34 is None or r34[10] != "5" or r34[12] != DIRRECT_R3V_SESSION \\\n'
                '            or r34[6] != R3M_SCRIPT \\\n'
                '            or not r34[13].endswith(R3M_V5_SUFFIX) \\\n'
                '            or r34[9] != hashlib.sha256(b34).hexdigest() \\\n'
                '            or r34[8] != str(len(b34)):\n'
                '        sys.exit(f"VERIFY FAIL: ART-P07-0034 not at the frozen v5 {DIRRECT_R3V_SESSION} "\n'
                '                 "reg==disk state (the R3M zero-touch pin)")\n'
                '    if "R3T_CK_NEXT_PLAN" not in open(f"{ROOT}/{R3R_SCRIPT}", encoding="utf-8").read() \\\n            or "R3T_CK_NEXT_PLAN" not in open(f"{ROOT}/{R3P_SCRIPT}", encoding="utf-8").read():',
                "r3t 0034 pin")
    src = _sub1(src,
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP87_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP88_DESC:',
                "r3t 036 desc pin")
    src = _sub1(src,
                '    if ck.get("last_session_id") != DIRRECT_R3V_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3V_SESSION:',
                '    if ck.get("last_session_id") != DIRRECT_R3W_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3W_SESSION:',
                "r3t ck ptr pin")
    src = _sub1(src,
                '    if ck.get("next_session_plan") != R3V_CK_NEXT_PLAN:',
                '    if ck.get("next_session_plan") != R3W_CK_NEXT_PLAN:',
                "r3t ck plan pin")
    src = _sub1(src,
                '    if ck.get("last_completed_task_id") != "P07-B24":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id did not flip "\n                 "to P07-B24")',
                '    if ck.get("last_completed_task_id") != "P07-B24":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id must stay "\n                 "P07-B24 (the R3W closure round)")',
                "r3t ck completed pin")
    src = _sub1(src,
                '    if ck.get("current_batch_id") != "P07-B24" \\\n            or ck.get("current_module_id") != "MOD-006":\n        sys.exit("VERIFY FAIL: checkpoint batch/module pointers did not move "\n                 "to P07-B24")',
                '    if ck.get("current_batch_id") != "P07-B25" \\\n            or ck.get("current_module_id") != "MOD-006":\n        sys.exit("VERIFY FAIL: checkpoint batch/module pointers did not move "\n                 "to P07-B25")',
                "r3t ck current pin")
    src = _sub1(src,
                '            or MF_R3V_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3V paragraph drifted")',
                '            or MF_R3W_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3W paragraph drifted")',
                "r3t mf pin")
    src = _sub1(src,
                'not _v2[0][15].endswith(R3V_VAL002_FOLLOW) \\\n            or R3S_VAL002_FOLLOW not in _v2[0][15]:\n        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v85 follow state")',
                'not _v2[0][15].endswith(R3W_VAL002_FOLLOW) \\\n            or R3V_VAL002_FOLLOW not in _v2[0][15]:\n        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v88 follow state")',
                "r3t vr pin")
    src = _sub1(src,
                '    if len(bt) - 1 != 24 or not bt or len(bt) < 4 or not bt[-1] \\\n            or bt[-1][0] != "P07-B24" or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-031" \\\n            or bt[-2][0] != "P07-B23" or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-028/029" \\\n            or bt[-3][0] != "P07-B22" or bt[-3][10] != "COMPLETED" \\\n            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-022/023":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B22+B23+B24 COMPLETED state")',
                '    if len(bt) - 1 != 25 or not bt or len(bt) < 5 or not bt[-1] \\\n            or bt[-1][0] != "P07-B25" or bt[-1][10] != "IN_PROGRESS" \\\n            or bt[-1][9] != "" or bt[-1][11] != "S-20261201-032" \\\n            or bt[-2][0] != "P07-B24" or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-031" \\\n            or bt[-3][0] != "P07-B23" or bt[-3][10] != "COMPLETED" \\\n            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-028/029":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B23+B24 COMPLETED + B25 "\n                 "opening state")',
                "r3t bt pin")
    src = _sub1(src,
                '    if len(pt) - 1 != 110 \\\n            or not pt[-1] or len(pt) < 4 or pt[-1][0] != "P07-B24" \\\n            or pt[-1][6] != "COMPLETED" or pt[-1][13] == "" \\\n            or pt[-2][0] != "P07-B23" or pt[-2][6] != "COMPLETED" \\\n            or pt[-2][13] == "" \\\n            or pt[-3][6] != "COMPLETED" or pt[-3][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B22+B23+B24 COMPLETED state")',
                '    if len(pt) - 1 != 111 \\\n            or not pt[-1] or len(pt) < 5 or pt[-1][0] != "P07-B25" \\\n            or pt[-1][6] != "IN_PROGRESS" or pt[-1][13] != "" \\\n            or pt[-2][0] != "P07-B24" or pt[-2][6] != "COMPLETED" \\\n            or pt[-2][13] == "" \\\n            or pt[-3][0] != "P07-B23" or pt[-3][6] != "COMPLETED" \\\n            or pt[-3][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B23+B24 COMPLETED + "\n                 "B25 opening state")',
                "r3t pt pin")
    # the PASS message literals
    src = _sub1(src,
                '    print(f"R3T VERIFY PASS: the B23 batch-1 delivery closed and the B24 "\n          f"delivery re-pinned by R3V — intid.go 37 functions = B22 3 + "\n          f"B23 9 + B24 25; 37/88 reconciled three-way: the MOD-006 "',
                '    print(f"R3T VERIFY PASS: the B23 batch-1 delivery closed, the B24 "\n          f"delivery re-pinned by R3V, and the R3W closure+B25-opening "\n          f"state pinned — intid.go 37 functions = B22 3 + "\n          f"B23 9 + B24 25; 37/88 reconciled three-way: the MOD-006 "',
                "r3t msg head")
    src = _sub1(src,
                '          f"(R06 78 total, ART-P02-002 v30); the B23+B24 batches closed (BT/PT "',
                '          f"(R06 78 total, ART-P02-002 v30, zero-touch in R3W); the B23+B24 "\n          f"batches closed + the B25 opening rows (BT/PT "',
                "r3t msg fp phrase")
    src = _sub1(src,
                '          f"COMPLETED actual=1, the ck flipped to P07-B23 by R3T then to "\n          f"P07-B24 by R3V); the seven rows re-pinned by R3V "\n          f"(0042 v2 / 0041 v3 / 0040 v4 / 0039 v5 / 0038 v6 / 0036 v7 / 0034 v5 "\n          f"— the B24 delivery cascade incl. the disclosed R3M coupling; every "\n          f"VERIFY FAIL assertion + PASS literal audited); the self row "\n          f"ART-P07-0041 (v3, the R3V re-pin, "\n          f"reg==disk); registry {FINAL_ROWS} rows tail \\"ART-P07-0043\\"; 036 "',
                '          f"COMPLETED actual=1, the ck flipped to P07-B23 by R3T then to "\n          f"P07-B24 by R3V, R3W kept it and opened B25); the seven live rows "\n          f"re-pinned by R3W "\n          f"(0043 v2 / 0042 v3 / 0041 v4 / 0040 v5 / 0039 v6 / 0038 v7 / 0036 v8 "\n          f"— the R3W closure+B25-opening cascade; 0034 audited zero-touch "\n          f"at v5; every "\n          f"VERIFY FAIL assertion + PASS literal audited); the self row "\n          f"ART-P07-0041 (v4, the R3W re-pin, "\n          f"reg==disk); registry {FINAL_ROWS} rows tail \\"ART-P07-0044\\"; 036 "',
                "r3t msg carriers phrase")
    src = _sub1(src,
                '          f"v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift); checkpoint "\n          f"pointer {DIRRECT_R3V_SESSION} == the session_history tail ({SH_ROWS_FINAL} "',
                '          f"v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift); checkpoint "\n          f"pointer {DIRRECT_R3W_SESSION} == the session_history tail ({SH_ROWS_FINAL} "',
                "r3t msg ck phrase")
    src = _sub1(src,
                '          f"rows); R3N and earlier carriers byte-untouched (R3M re-pinned v5 "\n          f"per the disclosed coupling, the R3V delivery); the "',
                '          f"rows); R3N and earlier carriers byte-untouched (R3M frozen v5, "\n          f"audited zero-touch in the R3W round); the "',
                "r3t msg untouched")
    # the new R3W constants block (appended after the R3V-era block; nothing removed)
    src = _sub1(src,
                "D37_V4_SUFFIX = '；v4（P07-B24/S-20261201-031 B24 交付）：新增 TestPotVarString（键拼接分化含 wantPanic 断言）+TestHomogeneousReaders 表驱动扩至 30 例（B24 24 同构成员）'\n",
                "D37_V4_SUFFIX = '；v4（P07-B24/S-20261201-031 B24 交付）：新增 TestPotVarString（键拼接分化含 wantPanic 断言）+TestHomogeneousReaders 表驱动扩至 30 例（B24 24 同构成员）'\n\n"
                '# ---- R3W (the B24 re-review closure + the B25 opening) constants, added by the R3W round ----\n'
                'DIRRECT_R3W_SESSION = "S-20261201-032"\n'
                'R3W_VAL002_FOLLOW = \'；executed_at 跟随 v88 快照（P07-B24 复审通过收口+B25 开批）\'\n'
                f'SNAP88_DESC = {SNAP88_DESC!r}\n'
                f'R3W_CK_NEXT_PLAN = {R3W_CK_NEXT_PLAN!r}\n'
                'MF_R3W_PREFIX = " P07-B24 R3W B24 re-review PASS closure + B25 opening (S-20261201-032"\n'
                f'R3U_V3_SUFFIX = {R3U_V3_SUFFIX!r}\n'
                f'R3T_V4_SUFFIX = {R3T_V4_SUFFIX!r}\n'
                f'R3S_V5_SUFFIX = {R3S_V5_SUFFIX!r}\n'
                f'R3R_V6_SUFFIX = {R3R_V6_SUFFIX!r}\n'
                f'R3P_V7_SUFFIX = {R3P_V7_SUFFIX!r}\n'
                f'R3O_V8_SUFFIX = {R3O_V8_SUFFIX!r}\n',
                "r3t constants")
    return src


def build_r3s_v5(src):
    """R3S registrar (ART-P07-0040) v4 -> v5: the live shallow-verify pins move
    to the S-032 terminal state (the ck P07-B25 move with the completed pin
    kept, the BT/PT B25-opening shapes, the rr/rp/ro peer-row pins). Every
    VERIFY FAIL assertion and PASS-message literal audited. All R3S-era
    constants KEPT (r3r/r3p verify grep this source for R3S_CK_NEXT_PLAN)."""
    src = _sub1(src, '\nSNAP_VER_PREV = "86"\n', '\nSNAP_VER_PREV = "87"\n',
                "r3s snap prev def")
    src = _sub1(src, '\nSNAP_VER_NEW = "87"\n', '\nSNAP_VER_NEW = "88"\n',
                "r3s snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3939      # 3938 + 1 (the R3V self row; the B24 delivery rows re-pinned in place)",
                "\nFINAL_ROWS = 3940      # 3939 + 1 (the R3W self row; the opening/carrier rows re-pinned in place)",
                "r3s final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 112    # 111 + this round's session row",
                "\nSH_ROWS_FINAL = 113    # 112 + this round's session row",
                "r3s sh rows def")
    # run_verify pins
    src = _sub1(src,
                '            or ar[-1][0] != "ART-P07-0043":\n        sys.exit(f"VERIFY FAIL: registry not at the R3V terminal state (the R3V re-pin target) "',
                '            or ar[-1][0] != "ART-P07-0044":\n        sys.exit(f"VERIFY FAIL: registry not at the R3W terminal state (the R3W re-pin target) "',
                "r3s ar tail")
    src = _sub1(src,
                '    if self_row is None or self_row[10] != "4" or self_row[12] != DIRRECT_R3V_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3S_V4_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v4 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                '    if self_row is None or self_row[10] != "5" or self_row[12] != DIRRECT_R3W_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3S_V5_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v5 {DIRRECT_R3W_SESSION} "\n                 "reg==disk state (the R3W re-pin)")',
                "r3s self pin")
    src = _sub1(src,
                '    if rr is None or rr[10] != "5" or rr[12] != DIRRECT_R3V_SESSION \\\n            or rr[6] != R3R_SCRIPT \\\n            or not rr[13].endswith(R3R_V5_SUFFIX) \\\n            or rr[9] != hashlib.sha256(rr_blob).hexdigest() \\\n            or rr[8] != str(len(rr_blob)):\n        sys.exit(f"VERIFY FAIL: {R3R_SELF_ART} not at the v5 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                '    if rr is None or rr[10] != "6" or rr[12] != DIRRECT_R3W_SESSION \\\n            or rr[6] != R3R_SCRIPT \\\n            or not rr[13].endswith(R3R_V6_SUFFIX) \\\n            or rr[9] != hashlib.sha256(rr_blob).hexdigest() \\\n            or rr[8] != str(len(rr_blob)):\n        sys.exit(f"VERIFY FAIL: {R3R_SELF_ART} not at the v6 {DIRRECT_R3W_SESSION} "\n                 "reg==disk state (the R3W re-pin)")',
                "r3s rr pin")
    src = _sub1(src,
                '    if rp is None or rp[10] != "6" or rp[12] != DIRRECT_R3V_SESSION \\\n            or rp[6] != R3P_SCRIPT \\\n            or not rp[13].endswith(R3P_V6_SUFFIX) \\\n            or rp[9] != hashlib.sha256(rp_blob).hexdigest() \\\n            or rp[8] != str(len(rp_blob)):\n        sys.exit(f"VERIFY FAIL: {R3P_SELF_ART} not at the v6 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                '    if rp is None or rp[10] != "7" or rp[12] != DIRRECT_R3W_SESSION \\\n            or rp[6] != R3P_SCRIPT \\\n            or not rp[13].endswith(R3P_V7_SUFFIX) \\\n            or rp[9] != hashlib.sha256(rp_blob).hexdigest() \\\n            or rp[8] != str(len(rp_blob)):\n        sys.exit(f"VERIFY FAIL: {R3P_SELF_ART} not at the v7 {DIRRECT_R3W_SESSION} "\n                 "reg==disk state (the R3W re-pin)")',
                "r3s rp pin")
    src = _sub1(src,
                '    if ro is None or ro[10] != "7" or ro[12] != DIRRECT_R3V_SESSION \\\n            or ro[6] != R3O_SCRIPT \\\n            or not ro[13].endswith(R3O_V7_SUFFIX) \\\n            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \\\n            or ro[8] != str(len(ro_blob)):\n        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v7 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                '    if ro is None or ro[10] != "8" or ro[12] != DIRRECT_R3W_SESSION \\\n            or ro[6] != R3O_SCRIPT \\\n            or not ro[13].endswith(R3O_V8_SUFFIX) \\\n            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \\\n            or ro[8] != str(len(ro_blob)):\n        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v8 {DIRRECT_R3W_SESSION} "\n                 "reg==disk state (the R3W re-pin)")',
                "r3s ro pin")
    src = _sub1(src,
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP87_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP88_DESC:',
                "r3s 036 desc pin")
    src = _sub1(src,
                '    if ck.get("last_session_id") != DIRRECT_R3V_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3V_SESSION:',
                '    if ck.get("last_session_id") != DIRRECT_R3W_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3W_SESSION:',
                "r3s ck ptr pin")
    src = _sub1(src,
                '    if ck.get("next_session_plan") != R3V_CK_NEXT_PLAN:',
                '    if ck.get("next_session_plan") != R3W_CK_NEXT_PLAN:',
                "r3s ck plan pin")
    src = _sub1(src,
                '    if ck.get("last_completed_task_id") != "P07-B24":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id did not flip "\n                 "to P07-B24")',
                '    if ck.get("last_completed_task_id") != "P07-B24":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id must stay "\n                 "P07-B24 (the R3W closure round)")',
                "r3s ck completed pin")
    src = _sub1(src,
                '    if ck.get("current_batch_id") != "P07-B24" \\\n            or ck.get("current_module_id") != "MOD-006":\n        sys.exit("VERIFY FAIL: checkpoint batch/module pointers did not move "\n                 "to P07-B24")',
                '    if ck.get("current_batch_id") != "P07-B25" \\\n            or ck.get("current_module_id") != "MOD-006":\n        sys.exit("VERIFY FAIL: checkpoint batch/module pointers did not move "\n                 "to P07-B25")',
                "r3s ck current pin")
    src = _sub1(src,
                '            or MF_R3V_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3V paragraph drifted")',
                '            or MF_R3W_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3W paragraph drifted")',
                "r3s mf pin")
    src = _sub1(src,
                '            or not _v2[0][15].endswith(R3V_VAL002_FOLLOW) \\\n            or R3S_VAL002_FOLLOW not in _v2[0][15]:\n        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v85 follow state")',
                '            or not _v2[0][15].endswith(R3W_VAL002_FOLLOW) \\\n            or R3V_VAL002_FOLLOW not in _v2[0][15]:\n        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v88 follow state")',
                "r3s vr pin")
    src = _sub1(src,
                '    if len(bt) - 1 != 24 or not bt or len(bt) < 4 or not bt[-1] \\\n            or bt[-1][0] != "P07-B24" or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-031" \\\n            or bt[-2][0] != "P07-B23" or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-028/029" \\\n            or bt[-3][0] != "P07-B22" or bt[-3][10] != "COMPLETED" \\\n            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-022/023":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B22+B23+B24 "\n                 "COMPLETED state")',
                '    if len(bt) - 1 != 25 or not bt or len(bt) < 5 or not bt[-1] \\\n            or bt[-1][0] != "P07-B25" or bt[-1][10] != "IN_PROGRESS" \\\n            or bt[-1][9] != "" or bt[-1][11] != "S-20261201-032" \\\n            or bt[-2][0] != "P07-B24" or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-031" \\\n            or bt[-3][0] != "P07-B23" or bt[-3][10] != "COMPLETED" \\\n            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-028/029":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B23+B24 COMPLETED + B25 "\n                 "opening state")',
                "r3s bt pin")
    src = _sub1(src,
                '    if len(pt) - 1 != 110 \\\n            or sum(1 for x in pt[1:] if x and x[0] == "P07-B22-R6") != 0 \\\n            or not pt[-1] or len(pt) < 4 or pt[-1][0] != "P07-B24" \\\n            or pt[-1][6] != "COMPLETED" or pt[-1][13] == "" \\\n            or pt[-2][6] != "COMPLETED" or pt[-2][13] == "" \\\n            or pt[-3][6] != "COMPLETED" or pt[-3][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B22 COMPLETED + B23 "\n                 "+B24 COMPLETED state")',
                '    if len(pt) - 1 != 111 \\\n            or sum(1 for x in pt[1:] if x and x[0] == "P07-B22-R6") != 0 \\\n            or not pt[-1] or len(pt) < 5 or pt[-1][0] != "P07-B25" \\\n            or pt[-1][6] != "IN_PROGRESS" or pt[-1][13] != "" \\\n            or pt[-2][0] != "P07-B24" or pt[-2][6] != "COMPLETED" \\\n            or pt[-2][13] == "" \\\n            or pt[-3][6] != "COMPLETED" or pt[-3][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B23+B24 COMPLETED + "\n                 "B25 opening state")',
                "r3s pt pin")
    # the PASS message literals
    src = _sub1(src,
                '          f"the R3R/R3P/R3O carriers re-pinned by R3V (0039 v5 / 0038 v6 "\n          f"/ 0036 v7 — the B24 delivery cascade; "\n          f"every VERIFY FAIL assertion + PASS literal audited); the self "\n          f"row ART-P07-0040 (v4, reg==disk, the R3V re-pin); registry "\n          f"{FINAL_ROWS} rows tail \\"ART-P07-0043\\"; 036 v{SNAP_VER_NEW} "\n          f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer "\n          f"{DIRRECT_R3V_SESSION} == the session_history tail ({SH_ROWS_FINAL} "',
                '          f"the R3R/R3P/R3O carriers re-pinned by R3W (0039 v6 / 0038 v7 "\n          f"/ 0036 v8 — the R3W closure+B25-opening cascade; "\n          f"every VERIFY FAIL assertion + PASS literal audited); the self "\n          f"row ART-P07-0040 (v5, reg==disk, the R3W re-pin); registry "\n          f"{FINAL_ROWS} rows tail \\"ART-P07-0044\\"; 036 v{SNAP_VER_NEW} "\n          f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer "\n          f"{DIRRECT_R3W_SESSION} == the session_history tail ({SH_ROWS_FINAL} "',
                "r3s msg carriers phrase")
    src = _sub1(src,
                '          f"rows); FP re-pinned v30 (R06 78 — the 25 B24 rows); MT "\n          f"MOD-006 rec 37; R3N and earlier carriers byte-untouched (R3M "\n          f"re-pinned v5, disclosed); the depth-switch semantics unchanged "',
                '          f"rows); FP at v30 (R06 78 — the 25 B24 rows, zero-touch in "\n          f"R3W); MT MOD-006 rec 37; R3N and earlier carriers "\n          f"byte-untouched (R3M frozen v5, audited zero-touch, disclosed); "\n          f"the depth-switch semantics unchanged "',
                "r3s msg fp phrase")
    # the new R3W constants block (appended after the R3V-era block; nothing removed)
    src = _sub1(src,
                "D37_V4_SUFFIX = '；v4（P07-B24/S-20261201-031 B24 交付）：新增 TestPotVarString（键拼接分化含 wantPanic 断言）+TestHomogeneousReaders 表驱动扩至 30 例（B24 24 同构成员）'\n",
                "D37_V4_SUFFIX = '；v4（P07-B24/S-20261201-031 B24 交付）：新增 TestPotVarString（键拼接分化含 wantPanic 断言）+TestHomogeneousReaders 表驱动扩至 30 例（B24 24 同构成员）'\n\n"
                '# ---- R3W (the B24 re-review closure + the B25 opening) constants, added by the R3W round ----\n'
                'DIRRECT_R3W_SESSION = "S-20261201-032"\n'
                'R3W_VAL002_FOLLOW = \'；executed_at 跟随 v88 快照（P07-B24 复审通过收口+B25 开批）\'\n'
                f'SNAP88_DESC = {SNAP88_DESC!r}\n'
                f'R3W_CK_NEXT_PLAN = {R3W_CK_NEXT_PLAN!r}\n'
                f'R3S_V5_SUFFIX = {R3S_V5_SUFFIX!r}\n'
                f'R3R_V6_SUFFIX = {R3R_V6_SUFFIX!r}\n'
                f'R3P_V7_SUFFIX = {R3P_V7_SUFFIX!r}\n'
                f'R3O_V8_SUFFIX = {R3O_V8_SUFFIX!r}\n'
                'MF_R3W_PREFIX = " P07-B24 R3W B24 re-review PASS closure + B25 opening (S-20261201-032"\n',
                "r3s constants")
    return src


def build_r3r_v6(src):
    """R3R registrar (ART-P07-0039) v5 -> v6: the live shallow-verify pins move
    to the S-032 terminal state (the ck P07-B25 move with the completed pin
    kept, the BT/PT B25-opening shapes, the rp/ro peer-row pins). Every
    VERIFY FAIL assertion and PASS-message literal audited. All R3R-era
    constants KEPT (r3s's verify greps this source for R3S_CK_NEXT_PLAN)."""
    src = _sub1(src, '\nSNAP_VER_PREV = "86"\n', '\nSNAP_VER_PREV = "87"\n',
                "r3r snap prev def")
    src = _sub1(src, '\nSNAP_VER_NEW = "87"\n', '\nSNAP_VER_NEW = "88"\n',
                "r3r snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3939      # 3938 + 1 (the R3V self row; the B24 delivery rows re-pinned in place)",
                "\nFINAL_ROWS = 3940      # 3939 + 1 (the R3W self row; the opening/carrier rows re-pinned in place)",
                "r3r final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 112    # 111 + this round's session row",
                "\nSH_ROWS_FINAL = 113    # 112 + this round's session row",
                "r3r sh rows def")
    # run_verify pins
    src = _sub1(src,
                '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0043":',
                '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0044":',
                "r3r ar tail")
    src = _sub1(src,
                '        sys.exit(f"VERIFY FAIL: registry not at the R3V terminal state (the R3V re-pin target) "',
                '        sys.exit(f"VERIFY FAIL: registry not at the R3W terminal state (the R3W re-pin target) "',
                "r3r ar tail msg")
    src = _sub1(src,
                '    if self_row is None or self_row[10] != "5" or self_row[12] != DIRRECT_R3V_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3R_V5_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v5 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                '    if self_row is None or self_row[10] != "6" or self_row[12] != DIRRECT_R3W_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3R_V6_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v6 {DIRRECT_R3W_SESSION} "\n                 "reg==disk state (the R3W re-pin)")',
                "r3r self pin")
    src = _sub1(src,
                '    if rp is None or rp[10] != "6" or rp[12] != DIRRECT_R3V_SESSION \\\n            or rp[6] != R3P_SCRIPT \\\n            or not rp[13].endswith(R3P_V6_SUFFIX) \\\n            or rp[9] != hashlib.sha256(rp_blob).hexdigest() \\\n            or rp[8] != str(len(rp_blob)):\n        sys.exit(f"VERIFY FAIL: {R3P_SELF_ART} not at the v6 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                '    if rp is None or rp[10] != "7" or rp[12] != DIRRECT_R3W_SESSION \\\n            or rp[6] != R3P_SCRIPT \\\n            or not rp[13].endswith(R3P_V7_SUFFIX) \\\n            or rp[9] != hashlib.sha256(rp_blob).hexdigest() \\\n            or rp[8] != str(len(rp_blob)):\n        sys.exit(f"VERIFY FAIL: {R3P_SELF_ART} not at the v7 {DIRRECT_R3W_SESSION} "\n                 "reg==disk state (the R3W re-pin)")',
                "r3r rp pin")
    src = _sub1(src,
                '    if ro is None or ro[10] != "7" or ro[12] != DIRRECT_R3V_SESSION \\\n            or ro[6] != R3O_SCRIPT \\\n            or not ro[13].endswith(R3O_V7_SUFFIX) \\\n            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \\\n            or ro[8] != str(len(ro_blob)):\n        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v7 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                '    if ro is None or ro[10] != "8" or ro[12] != DIRRECT_R3W_SESSION \\\n            or ro[6] != R3O_SCRIPT \\\n            or not ro[13].endswith(R3O_V8_SUFFIX) \\\n            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \\\n            or ro[8] != str(len(ro_blob)):\n        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v8 {DIRRECT_R3W_SESSION} "\n                 "reg==disk state (the R3W re-pin)")',
                "r3r ro pin")
    src = _sub1(src,
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP87_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP88_DESC:',
                "r3r 036 desc pin")
    src = _sub1(src,
                '    if ck.get("last_session_id") != DIRRECT_R3V_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3V_SESSION:',
                '    if ck.get("last_session_id") != DIRRECT_R3W_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3W_SESSION:',
                "r3r ck ptr pin")
    src = _sub1(src,
                '    if ck.get("next_session_plan") != R3V_CK_NEXT_PLAN:',
                '    if ck.get("next_session_plan") != R3W_CK_NEXT_PLAN:',
                "r3r ck plan pin")
    src = _sub1(src,
                '    if ck.get("last_completed_task_id") != "P07-B24":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id did not flip "\n                 "to P07-B24")',
                '    if ck.get("last_completed_task_id") != "P07-B24":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id must stay "\n                 "P07-B24 (the R3W closure round)")',
                "r3r ck completed pin")
    src = _sub1(src,
                '            or MF_R3V_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3V paragraph drifted")',
                '            or MF_R3W_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3W paragraph drifted")',
                "r3r mf pin")
    src = _sub1(src,
                '            or not _v2[0][15].endswith(R3V_VAL002_FOLLOW) \\\n            or R3S_VAL002_FOLLOW not in _v2[0][15]:\n        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v84 follow state")',
                '            or not _v2[0][15].endswith(R3W_VAL002_FOLLOW) \\\n            or R3V_VAL002_FOLLOW not in _v2[0][15]:\n        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v88 follow state")',
                "r3r vr pin")
    src = _sub1(src,
                '    if len(bt) - 1 != 24 or not bt or len(bt) < 4 or not bt[-1] \\\n            or bt[-1][0] != "P07-B24" or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-031" \\\n            or bt[-2][0] != "P07-B23" or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-028/029" \\\n            or bt[-3][0] != BATCH or bt[-3][10] != "COMPLETED" \\\n            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-022/023":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B22+B23+B24 COMPLETED state")',
                '    if len(bt) - 1 != 25 or not bt or len(bt) < 5 or not bt[-1] \\\n            or bt[-1][0] != "P07-B25" or bt[-1][10] != "IN_PROGRESS" \\\n            or bt[-1][9] != "" or bt[-1][11] != "S-20261201-032" \\\n            or bt[-2][0] != "P07-B24" or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-031" \\\n            or bt[-3][0] != "P07-B23" or bt[-3][10] != "COMPLETED" \\\n            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-028/029":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B23+B24 COMPLETED + B25 "\n                 "opening state")',
                "r3r bt pin")
    src = _sub1(src,
                '    if len(pt) - 1 != 110 \\\n            or not pt[-1] or len(pt) < 4 or pt[-1][0] != "P07-B24" \\\n            or pt[-1][6] != "COMPLETED" or pt[-1][13] == "" \\\n            or pt[-2][6] != "COMPLETED" or pt[-2][13] == "" \\\n            or pt[-3][6] != "COMPLETED" or pt[-3][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B22+B23+B24 COMPLETED state")',
                '    if len(pt) - 1 != 111 \\\n            or not pt[-1] or len(pt) < 5 or pt[-1][0] != "P07-B25" \\\n            or pt[-1][6] != "IN_PROGRESS" or pt[-1][13] != "" \\\n            or pt[-2][0] != "P07-B24" or pt[-2][6] != "COMPLETED" \\\n            or pt[-2][13] == "" \\\n            or pt[-3][6] != "COMPLETED" or pt[-3][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B23+B24 COMPLETED + "\n                 "B25 opening state")',
                "r3r pt pin")
    src = _sub1(src,
                '    if n06 != FP_R06_NEW:\n        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != {FP_R06_NEW} (the B23 delivery)")',
                '    if n06 != FP_R06_NEW:\n        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != {FP_R06_NEW} (the B24 delivery)")',
                "r3r fp count msg")
    # the PASS message literals
    src = _sub1(src,
                '          f"recomputed; 0036 v7 / 0038 v6 reg==disk (the R3V B24 delivery re-pin "\n          f"disclosed); the self row ART-P07-0039 (v5, reg==disk, the R3V re-pin); registry "\n          f"{FINAL_ROWS} rows tail \\"ART-P07-0043\\"; 036 v{SNAP_VER_NEW} ({FINAL_ROWS} "',
                '          f"recomputed; 0036 v8 / 0038 v7 reg==disk (the R3W closure+B25-opening "\n          f"cascade re-pin); the self row ART-P07-0039 (v6, reg==disk, the R3W re-pin); registry "\n          f"{FINAL_ROWS} rows tail \\"ART-P07-0044\\"; 036 v{SNAP_VER_NEW} ({FINAL_ROWS} "',
                "r3r msg rows tail")
    src = _sub1(src,
                '          f"rows PASS 0 drift); checkpoint pointer {DIRRECT_R3V_SESSION} == the "\n          f"session_history tail ({SH_ROWS_FINAL} rows) with "\n          f"last_completed_task_id=P07-B24 (the R3V delivery flip); the B22 re-review PASSED "\n          f"(2026-12-03); FP at v{FP_VER_STAY} (R06 {FP_R06_NEW}, the 25 B24 rows); "\n          f"R3N and earlier carriers byte-untouched (R3M re-pinned v5 in the R3V delivery, disclosed); "',
                '          f"rows PASS 0 drift); checkpoint pointer {DIRRECT_R3W_SESSION} == the "\n          f"session_history tail ({SH_ROWS_FINAL} rows) with "\n          f"last_completed_task_id=P07-B24 (kept by the R3W closure round, B25 "\n          f"opened); the B22 re-review PASSED "\n          f"(2026-12-03); FP at v{FP_VER_STAY} (R06 {FP_R06_NEW}, the 25 B24 rows); "\n          f"R3N and earlier carriers byte-untouched (R3M frozen v5, audited "\n          f"zero-touch in the R3W round, disclosed); "',
                "r3r msg ck phrase")
    # the new R3W constants block (appended after the R3V-era block; nothing removed)
    src = _sub1(src,
                "D37_V4_SUFFIX = '；v4（P07-B24/S-20261201-031 B24 交付）：新增 TestPotVarString（键拼接分化含 wantPanic 断言）+TestHomogeneousReaders 表驱动扩至 30 例（B24 24 同构成员）'\n",
                "D37_V4_SUFFIX = '；v4（P07-B24/S-20261201-031 B24 交付）：新增 TestPotVarString（键拼接分化含 wantPanic 断言）+TestHomogeneousReaders 表驱动扩至 30 例（B24 24 同构成员）'\n\n"
                '# ---- R3W (the B24 re-review closure + the B25 opening) constants, added by the R3W round ----\n'
                'DIRRECT_R3W_SESSION = "S-20261201-032"\n'
                'R3W_VAL002_FOLLOW = \'；executed_at 跟随 v88 快照（P07-B24 复审通过收口+B25 开批）\'\n'
                f'SNAP88_DESC = {SNAP88_DESC!r}\n'
                f'R3W_CK_NEXT_PLAN = {R3W_CK_NEXT_PLAN!r}\n'
                f'R3R_V6_SUFFIX = {R3R_V6_SUFFIX!r}\n'
                f'R3P_V7_SUFFIX = {R3P_V7_SUFFIX!r}\n'
                f'R3O_V8_SUFFIX = {R3O_V8_SUFFIX!r}\n'
                'MF_R3W_PREFIX = " P07-B24 R3W B24 re-review PASS closure + B25 opening (S-20261201-032"\n',
                "r3r constants")
    return src


def build_r3p_v7(src):
    """R3P registrar (ART-P07-0038) v6 -> v7: the live shallow-verify pins move
    to the S-032 terminal state (the ck P07-B25 move with the completed pin
    kept, the BT/PT B25-opening shapes, the ro peer-row pin). Every VERIFY
    FAIL assertion and PASS-message literal audited (incl. the stale R3S-era
    mf/ro messages). All R3P-era constants KEPT; the load_mappings 37 pins
    stay (MOD-006.json zero-touch this round)."""
    src = _sub1(src, '\nSNAP_VER_NEW = "87"\n', '\nSNAP_VER_NEW = "88"\n',
                "r3p snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3939      # 3938 + 1 (the R3V self row; the B24 delivery rows re-pinned in place)",
                "\nFINAL_ROWS = 3940      # 3939 + 1 (the R3W self row; the opening/carrier rows re-pinned in place)",
                "r3p final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 112    # 111 + this round's session row",
                "\nSH_ROWS_FINAL = 113    # 112 + this round's session row",
                "r3p sh rows def")
    # run_verify pins
    src = _sub1(src,
                '            or ar[-1][0] != "ART-P07-0043":\n        sys.exit(f"VERIFY FAIL: registry not at the R3V terminal state (the R3V re-pin target) "',
                '            or ar[-1][0] != "ART-P07-0044":\n        sys.exit(f"VERIFY FAIL: registry not at the R3W terminal state (the R3W re-pin target) "',
                "r3p ar tail")
    src = _sub1(src,
                'if self_row is None or self_row[10] != "6" or self_row[12] != DIRRECT_R3V_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3P_V6_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v6 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                'if self_row is None or self_row[10] != "7" or self_row[12] != DIRRECT_R3W_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3P_V7_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v7 {DIRRECT_R3W_SESSION} "\n                 "reg==disk state (the R3W re-pin)")',
                "r3p self pin")
    src = _sub1(src,
                'if ro is None or ro[10] != "7" or ro[12] != DIRRECT_R3V_SESSION \\\n            or ro[6] != R3O_SCRIPT \\\n            or not ro[13].endswith(R3O_V7_SUFFIX) \\\n            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \\\n            or ro[8] != str(len(ro_blob)):\n        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v7 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3S re-pin)")',
                'if ro is None or ro[10] != "8" or ro[12] != DIRRECT_R3W_SESSION \\\n            or ro[6] != R3O_SCRIPT \\\n            or not ro[13].endswith(R3O_V8_SUFFIX) \\\n            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \\\n            or ro[8] != str(len(ro_blob)):\n        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v8 {DIRRECT_R3W_SESSION} "\n                 "reg==disk state (the R3W re-pin)")',
                "r3p ro pin")
    src = _sub1(src,
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP87_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP88_DESC:',
                "r3p 036 desc pin")
    src = _sub1(src,
                'if ck.get("last_session_id") != DIRRECT_R3V_SESSION or not sh or not sh[-1]',
                'if ck.get("last_session_id") != DIRRECT_R3W_SESSION or not sh or not sh[-1]',
                "r3p ck ptr pin")
    src = _sub1(src,
                'or sh[-1][0] != DIRRECT_R3V_SESSION:',
                'or sh[-1][0] != DIRRECT_R3W_SESSION:',
                "r3p sh tail pin")
    src = _sub1(src,
                'if ck.get("next_session_plan") != R3V_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3W_CK_NEXT_PLAN:',
                "r3p ck plan pin")
    src = _sub1(src,
                'if ck.get("last_completed_task_id") != "P07-B24":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id did not flip "\n                 "to P07-B24")',
                'if ck.get("last_completed_task_id") != "P07-B24":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id must stay "\n                 "P07-B24 (the R3W closure round)")',
                "r3p ck completed pin")
    src = _sub1(src,
                '            or MF_R3V_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3S paragraph drifted")',
                '            or MF_R3W_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3W paragraph drifted")',
                "r3p mf pin")
    src = _sub1(src,
                'not _v2[0][15].endswith(R3V_VAL002_FOLLOW)',
                'not _v2[0][15].endswith(R3W_VAL002_FOLLOW)',
                "r3p vr endswith pin")
    src = _sub1(src,
                'or R3S_VAL002_FOLLOW not in _v2[0][15]:\n        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v84 follow state")',
                'or R3V_VAL002_FOLLOW not in _v2[0][15]:\n        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v88 follow state")',
                "r3p vr contains pin")
    src = _sub1(src,
                '    if len(bt) - 1 != 24 or not bt or len(bt) < 4 or not bt[-1] \\\n            or bt[-1][0] != "P07-B24" or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-031" \\\n            or bt[-2][0] != "P07-B23" or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-028/029" \\\n            or bt[-3][0] != BATCH or bt[-3][10] != "COMPLETED" \\\n            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-022/023":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B22 COMPLETED + B23 opening state")',
                '    if len(bt) - 1 != 25 or not bt or len(bt) < 5 or not bt[-1] \\\n            or bt[-1][0] != "P07-B25" or bt[-1][10] != "IN_PROGRESS" \\\n            or bt[-1][9] != "" or bt[-1][11] != "S-20261201-032" \\\n            or bt[-2][0] != "P07-B24" or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-031" \\\n            or bt[-3][0] != "P07-B23" or bt[-3][10] != "COMPLETED" \\\n            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-028/029":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B23+B24 COMPLETED + B25 "\n                 "opening state")',
                "r3p bt pin")
    src = _sub1(src,
                '    if len(pt) - 1 != 110 \\\n            or not pt[-1] or len(pt) < 4 or pt[-1][0] != "P07-B24" \\\n            or pt[-1][6] != "COMPLETED" or pt[-1][13] == "" \\\n            or pt[-2][6] != "COMPLETED" or pt[-2][13] == "" \\\n            or pt[-3][6] != "COMPLETED" or pt[-3][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B22 COMPLETED + B23 opening state")',
                '    if len(pt) - 1 != 111 \\\n            or not pt[-1] or len(pt) < 5 or pt[-1][0] != "P07-B25" \\\n            or pt[-1][6] != "IN_PROGRESS" or pt[-1][13] != "" \\\n            or pt[-2][0] != "P07-B24" or pt[-2][6] != "COMPLETED" \\\n            or pt[-2][13] == "" \\\n            or pt[-3][6] != "COMPLETED" or pt[-3][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B23+B24 COMPLETED + "\n                 "B25 opening state")',
                "r3p pt pin")
    # the PASS message literals
    src = _sub1(src,
                'f"0031/0033 at v4 + 0036 v7/0038 v6 (the R3V re-pin) reg==disk; the self row ART-P07-0038 (v6, "',
                'f"0031/0033 at v4 + 0036 v8/0038 v7 (the R3W re-pin) reg==disk; the self row ART-P07-0038 (v7, "',
                "r3p msg self phrase")
    src = _sub1(src,
                'f"reg==disk); registry {FINAL_ROWS} rows tail \\"ART-P07-0043\\"; 036 "',
                'f"reg==disk); registry {FINAL_ROWS} rows tail \\"ART-P07-0044\\"; 036 "',
                "r3p msg rows tail")
    src = _sub1(src,
                'f"pointer {DIRRECT_R3V_SESSION} == the session_history tail ({SH_ROWS_FINAL} "',
                'f"pointer {DIRRECT_R3W_SESSION} == the session_history tail ({SH_ROWS_FINAL} "',
                "r3p msg ck phrase")
    src = _sub1(src,
                'f"rows) with last_completed_task_id=P07-B24 (the R3V delivery flip); the B22 re-review PASSED "',
                'f"rows) with last_completed_task_id=P07-B24 (kept, the R3W closure "\n          f"round, B25 opened); the B22 re-review PASSED "',
                "r3p msg completed phrase")
    src = _sub1(src,
                'f"(R3M re-pinned v5 in the R3V B24 delivery, disclosed); log.go/MOD-008.json zero-touch; the depth-switch "',
                'f"(R3M frozen v5, audited zero-touch in the R3W round, disclosed); "\n          f"log.go/MOD-008.json zero-touch; the depth-switch "',
                "r3p msg untouched")
    # the new R3W constants block (appended after the R3V-era block; nothing removed)
    src = _sub1(src,
                "D37_V4_SUFFIX = '；v4（P07-B24/S-20261201-031 B24 交付）：新增 TestPotVarString（键拼接分化含 wantPanic 断言）+TestHomogeneousReaders 表驱动扩至 30 例（B24 24 同构成员）'\n",
                "D37_V4_SUFFIX = '；v4（P07-B24/S-20261201-031 B24 交付）：新增 TestPotVarString（键拼接分化含 wantPanic 断言）+TestHomogeneousReaders 表驱动扩至 30 例（B24 24 同构成员）'\n\n"
                '# ---- R3W (the B24 re-review closure + the B25 opening) constants, added by the R3W round ----\n'
                'DIRRECT_R3W_SESSION = "S-20261201-032"\n'
                'R3W_VAL002_FOLLOW = \'；executed_at 跟随 v88 快照（P07-B24 复审通过收口+B25 开批）\'\n'
                f'SNAP88_DESC = {SNAP88_DESC!r}\n'
                f'R3W_CK_NEXT_PLAN = {R3W_CK_NEXT_PLAN!r}\n'
                'MF_R3W_PREFIX = " P07-B24 R3W B24 re-review PASS closure + B25 opening (S-20261201-032"\n'
                f'R3P_V7_SUFFIX = {R3P_V7_SUFFIX!r}\n'
                f'R3O_V8_SUFFIX = {R3O_V8_SUFFIX!r}\n',
                "r3p constants")
    return src


def build_r3o_v8(src):
    """R3O registrar (ART-P07-0036) v7 -> v8: the live shallow-verify pins move
    to the S-032 terminal state (the ck P07-B25 move with the completed pin
    kept, the BT/PT B25-opening shapes). Every VERIFY FAIL assertion and
    PASS-message literal audited (incl. the stale R3S-era mf message). All
    R3O-era constants KEPT; the load_mappings 37 pins stay; the R3N frozen
    row pin and the FROZEN-face R3N-marker greps stay."""
    src = _sub1(src, '\nSNAP_VER_NEW = "87"\n', '\nSNAP_VER_NEW = "88"\n',
                "r3o snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3939      # 3938 + 1 (the R3V self row; the B24 delivery rows re-pinned in place)",
                "\nFINAL_ROWS = 3940      # 3939 + 1 (the R3W self row; the opening/carrier rows re-pinned in place)",
                "r3o final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 112    # 111 + this round's session row",
                "\nSH_ROWS_FINAL = 113    # 112 + this round's session row",
                "r3o sh rows def")
    # run_verify pins
    src = _sub1(src,
                '            or ar[-1][0] != "ART-P07-0043":\n        sys.exit(f"VERIFY FAIL: registry not at the R3V terminal state "',
                '            or ar[-1][0] != "ART-P07-0044":\n        sys.exit(f"VERIFY FAIL: registry not at the R3W terminal state "',
                "r3o ar tail")
    src = _sub1(src,
                'if self_row is None or self_row[10] != "7" or self_row[12] != DIRRECT_R3V_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3O_V7_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v7 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                'if self_row is None or self_row[10] != "8" or self_row[12] != DIRRECT_R3W_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3O_V8_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v8 {DIRRECT_R3W_SESSION} "\n                 "reg==disk state (the R3W re-pin)")',
                "r3o self pin")
    src = _sub1(src,
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP87_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP88_DESC:',
                "r3o 036 desc pin")
    src = _sub1(src,
                'if ck.get("last_session_id") != DIRRECT_R3V_SESSION or not sh or not sh[-1]',
                'if ck.get("last_session_id") != DIRRECT_R3W_SESSION or not sh or not sh[-1]',
                "r3o ck ptr pin")
    src = _sub1(src,
                'or sh[-1][0] != DIRRECT_R3V_SESSION:',
                'or sh[-1][0] != DIRRECT_R3W_SESSION:',
                "r3o sh tail pin")
    src = _sub1(src,
                'if ck.get("next_session_plan") != R3V_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3W_CK_NEXT_PLAN:',
                "r3o ck plan pin")
    src = _sub1(src,
                'if ck.get("last_completed_task_id") != "P07-B24":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id did not flip "\n                 "to P07-B24")',
                'if ck.get("last_completed_task_id") != "P07-B24":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id must stay "\n                 "P07-B24 (the R3W closure round)")',
                "r3o ck completed pin")
    src = _sub1(src,
                '            or MF_R3V_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3S paragraph drifted")',
                '            or MF_R3W_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3W paragraph drifted")',
                "r3o mf pin")
    src = _sub1(src,
                'not _v2[0][15].endswith(R3V_VAL002_FOLLOW)',
                'not _v2[0][15].endswith(R3W_VAL002_FOLLOW)',
                "r3o vr endswith pin")
    src = _sub1(src,
                'or R3S_VAL002_FOLLOW not in _v2[0][15]:\n        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v84 follow state")',
                'or R3V_VAL002_FOLLOW not in _v2[0][15]:\n        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v88 follow state")',
                "r3o vr contains pin")
    src = _sub1(src,
                '    if len(bt) - 1 != 24 or not bt or len(bt) < 4 or not bt[-1] \\\n            or bt[-1][0] != "P07-B24" or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-031" \\\n            or bt[-2][0] != "P07-B23" or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-028/029" \\\n            or bt[-3][0] != BATCH or bt[-3][10] != "COMPLETED" \\\n            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-022/023":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B22 COMPLETED + B23 opening state")',
                '    if len(bt) - 1 != 25 or not bt or len(bt) < 5 or not bt[-1] \\\n            or bt[-1][0] != "P07-B25" or bt[-1][10] != "IN_PROGRESS" \\\n            or bt[-1][9] != "" or bt[-1][11] != "S-20261201-032" \\\n            or bt[-2][0] != "P07-B24" or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-031" \\\n            or bt[-3][0] != "P07-B23" or bt[-3][10] != "COMPLETED" \\\n            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-028/029":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B23+B24 COMPLETED + B25 "\n                 "opening state")',
                "r3o bt pin")
    src = _sub1(src,
                '    if len(pt) - 1 != 110 \\\n            or not pt[-1] or len(pt) < 4 or pt[-1][0] != "P07-B24" \\\n            or pt[-1][6] != "COMPLETED" or pt[-1][13] == "" \\\n            or pt[-2][6] != "COMPLETED" or pt[-2][13] == "" \\\n            or pt[-3][6] != "COMPLETED" or pt[-3][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B22 COMPLETED + B23 opening state")',
                '    if len(pt) - 1 != 111 \\\n            or not pt[-1] or len(pt) < 5 or pt[-1][0] != "P07-B25" \\\n            or pt[-1][6] != "IN_PROGRESS" or pt[-1][13] != "" \\\n            or pt[-2][0] != "P07-B24" or pt[-2][6] != "COMPLETED" \\\n            or pt[-2][13] == "" \\\n            or pt[-3][6] != "COMPLETED" or pt[-3][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B23+B24 COMPLETED + "\n                 "B25 opening state")',
                "r3o pt pin")
    # the PASS message literals
    src = _sub1(src,
                'checkpoint pointer {DIRRECT_R3V_SESSION} == "',
                'checkpoint pointer {DIRRECT_R3W_SESSION} == "',
                "r3o msg ck phrase")
    src = _sub1(src,
                'f"last_completed_task_id=P07-B24 (the R3V delivery flip); B22+B23+B24 COMPLETED rows; "',
                'f"last_completed_task_id=P07-B24 kept (the R3W closure round); B23+B24 "\n          f"COMPLETED + B25 opening rows; "',
                "r3o msg completed phrase")
    src = _sub1(src,
                '          f"appended, reg==disk); the self row ART-P07-0036 (v7, reg==disk, the R3V re-pin); "',
                '          f"appended, reg==disk); the self row ART-P07-0036 (v8, reg==disk, the R3W re-pin); "',
                "r3o msg self phrase")
    src = _sub1(src,
                '          f"registry {FINAL_ROWS} rows tail \\"ART-P07-0043\\"; 036 v{SNAP_VER_NEW} "',
                '          f"registry {FINAL_ROWS} rows tail \\"ART-P07-0044\\"; 036 v{SNAP_VER_NEW} "',
                "r3o msg rows tail")
    # the new R3W constants block (appended after the R3V-era block; nothing removed)
    src = _sub1(src,
                "R3O_V7_SUFFIX = '；v7（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'\n",
                "R3O_V7_SUFFIX = '；v7（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'\n\n"
                '# ---- R3W (the B24 re-review closure + the B25 opening) constants, added by the R3W round ----\n'
                'DIRRECT_R3W_SESSION = "S-20261201-032"\n'
                'R3W_VAL002_FOLLOW = \'；executed_at 跟随 v88 快照（P07-B24 复审通过收口+B25 开批）\'\n'
                f'SNAP88_DESC = {SNAP88_DESC!r}\n'
                f'R3W_CK_NEXT_PLAN = {R3W_CK_NEXT_PLAN!r}\n'
                'MF_R3W_PREFIX = " P07-B24 R3W B24 re-review PASS closure + B25 opening (S-20261201-032"\n'
                f'R3O_V8_SUFFIX = {R3O_V8_SUFFIX!r}\n',
                "r3o constants")
    return src


BUILDERS = (
    (R3V_SCRIPT, build_r3v_v2, R3V_SELF_ART),
    (R3U_SCRIPT, build_r3u_v3, R3U_SELF_ART),
    (R3T_SCRIPT, build_r3t_v4, R3T_SELF_ART),
    (R3S_SCRIPT, build_r3s_v5, R3S_SELF_ART),
    (R3R_SCRIPT, build_r3r_v6, R3R_SELF_ART),
    (R3P_SCRIPT, build_r3p_v7, R3P_SELF_ART),
    (R3O_SCRIPT, build_r3o_v8, R3O_SELF_ART),
)

# the spent-needle markers the production precheck refuses on
CARRIER_SPENT_MARKERS = {
    R3V_SCRIPT: ("DIRRECT_R3W_SESSION",),
    R3U_SCRIPT: ("DIRRECT_R3W_SESSION",),
    R3T_SCRIPT: ("DIRRECT_R3W_SESSION",),
    R3S_SCRIPT: ("DIRRECT_R3W_SESSION",),
    R3R_SCRIPT: ("DIRRECT_R3W_SESSION",),
    R3P_SCRIPT: ("DIRRECT_R3W_SESSION",),
    R3O_SCRIPT: ("DIRRECT_R3W_SESSION",),
}

# (aid, path, pre-round desc suffix or None, want_pre_v) — the pre-round
# carrier rows; the re-pin bumps each to want_pre_v+1 at S-032
CARRIERS = (
    (R3V_SELF_ART, R3V_SCRIPT, None, "4"),
    (R3U_SELF_ART, R3U_SCRIPT, R3U_V2_SUFFIX, "5"),
    (R3T_SELF_ART, R3T_SCRIPT, R3T_V3_SUFFIX, "6"),
    (R3S_SELF_ART, R3S_SCRIPT, R3S_V4_SUFFIX, "7"),
    (R3R_SELF_ART, R3R_SCRIPT, R3R_V5_SUFFIX, "8"),
    (R3P_SELF_ART, R3P_SCRIPT, R3P_V6_SUFFIX, "9"),
    (R3O_SELF_ART, R3O_SCRIPT, R3O_V7_SUFFIX, "10"),
)
# deliverable/test rows re-pinned by earlier rounds — zero-touch here
STABLE_ROWS = (
    ("ART-P07-0030", LOG_GO, "1"),
    ("ART-P07-0031", INTID_GO, "5"),
    ("ART-P07-0032", MOD008_JSON, "1"),
    ("ART-P07-0033", MOD006_JSON, "5"),
    ("ART-P07-0037", INTID_TEST_GO, "5"),
)
# UNTOUCHED NOTE: ART-P07-0034 (R3M) is BACK in this set this round — audited
# zero-touch (its self-test live pins track only MOD-006.json, unchanged
# here; its frozen-stale verify pins stay per the freeze decree)
UNTOUCHED_IDS = ("ART-P07-0017", "ART-P07-0018", "ART-P07-0019", "ART-P07-0020",
                 "ART-P07-0021", "ART-P07-0022", "ART-P07-0023", "ART-P07-0024",
                 "ART-P07-0025", "ART-P07-0026", "ART-P07-0027", "ART-P07-0028",
                 "ART-P07-0029", "ART-P07-0034", "ART-P07-0035")
FROZEN = (("ART-P07-0014", B21_SCRIPT),
          ("ART-P07-0015", "automation/scripts/p07_b21_r1_register.py"),
          ("ART-P07-0016", "automation/scripts/p07_b21_r2_register.py"))

SELF_TEST_SWEEP = (DIRRECT_SCRIPT, R3_SCRIPT, R4_SCRIPT, R1REG_SCRIPT,
                   R2REG_SCRIPT, R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT,
                   R3H_SCRIPT, R3I_SCRIPT, R3J_SCRIPT, R3K_SCRIPT, R3L_SCRIPT,
                   R3M_SCRIPT, R3N_SCRIPT, R3O_SCRIPT, R3P_SCRIPT, R3R_SCRIPT,
                   R3S_SCRIPT, R3T_SCRIPT, R3U_SCRIPT, R3V_SCRIPT)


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
    if CK_R3W_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R3W paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R3W_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R3W paragraph already present")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and R3W_VAL002_FOLLOW in _v2m[0][15]:
        hits.append(f"validation_results: {VAL002} v88 marker already present")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _r036_0 = byid.get(SNAP_ROW)
    if _r036_0 is not None and _r036_0[10] == SNAP_VER_NEW:
        hits.append(f"artifact_registry: {SNAP_ROW} already at v{SNAP_VER_NEW}")
    if any(r and r[10] == "2" and r[6] == R3V_SCRIPT for r in ar0[1:]):
        hits.append("artifact_registry: ART-P07-0043 already at v2 (the re-pin spent)")
    _bt0g = read_csv(f"{ROOT}/{BT}")
    assert_cols(_bt0g, 16, "batch_tasks(guard)")
    if any(r and r[0] == NEW_BATCH for r in _bt0g[1:]):
        hits.append(f"batch_tasks: {NEW_BATCH} row already present")
    _pt0g = read_csv(f"{ROOT}/{PT}")
    assert_cols(_pt0g, 15, "project_tasks(guard)")
    if any(r and r[0] == NEW_BATCH for r in _pt0g[1:]):
        hits.append(f"project_tasks: {NEW_BATCH} row already present")
    for path, markers in CARRIER_SPENT_MARKERS.items():
        src = open(f"{ROOT}/{path}", encoding="utf-8").read()
        if any(m in src for m in markers):
            hits.append(f"{path}: already carries an R3W marker (target spent)")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions (the post-R3V state) ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != BATCH \
            or _ck0.get("current_module_id") != "MOD-006" \
            or _ck0.get("last_completed_task_id") != BATCH \
            or _ck0.get("last_checkpoint_time") != R3V_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R3V state")
    if _ck0.get("last_session_id") != \
            (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R3W "
                 f"base (checkpoint {_ck0.get('last_session_id')!r} vs tail "
                 f"{(_sh0[-1][0] if _sh0 and _sh0[-1] else None)!r})")
    if _ck0.get("next_session_plan") != "B24 同族放量批交付完成（P07-B24，S-20261201-031）：string 描述符族 36=11+25 全量收尾（24×48 指令同构+PotVarString 60 指令键拼接分化 runtime.concatstring2），intid 37/88 三方如实调和（mapping summary implemented=37==module_tasks rec 37==源码函数数 37）；独立对抗 review PASS 零 P1（25/25 坐标与冻结 DB 相符/DWARF 源位 25/25/族完整性 36=11+25/PotVarString 拼接序 ABI 实证）。下一步：待外审复审 B24；复审通过前不推进 B25（沿 B22/B23 约束先例）；后续批次规划（intid 剩余 51 机械推导=function_master 88−已实现 37：int 族 41+bool 族 8+float64 1+time.Time 1，按函数名后缀机械分族，int/int64 细分以 DWARF 签名恢复为准，按 §8 模板成熟度自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）":
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if CK_R3V_PREFIX not in _ck0.get("notes", "") \
            or CK_R3U_PREFIX not in _ck0.get("notes", "") \
            or CK_R3T_PREFIX not in _ck0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: checkpoint R3V/R3U/R3T history paragraphs missing")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if MF_R3V_PREFIX not in _mf0.get("notes", "") \
            or MF_R3U_PREFIX not in _mf0.get("notes", "") \
            or MF_R3T_PREFIX not in _mf0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: manifest R3V/R3U/R3T paragraphs missing")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail="
                 f"{(ar0[-1][0] if ar0 and ar0[-1] else None)!r}; expected "
                 f"{REG_ROWS_PRE} / {REG_TAIL_PREV})")
    _clash = sorted(set(ART_IDS) & set(byid))
    if _clash:
        sys.exit(f"PRECONDITION REFUSAL: ART-P07 id clash: {_clash}")
    # the seven carrier rows at their pre-R3W versions, reg==disk, session S-031
    for aid, path, want_sfx, want_v in CARRIERS:
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[12] != R3V_SESSION \
                or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk pre-R3W state")
        if want_sfx is not None and not (r[13] or "").endswith(want_sfx):
            sys.exit(f"PRECONDITION REFUSAL: {aid} desc lacks the R3V-era "
                     "suffix tail")
    # the B24 deliverable FILES stay on disk (zero-touch, assert-only)
    itext = open(f"{ROOT}/{INTID_GO}", encoding="utf-8").read()
    if len(re.findall(r"^func [A-Z]", itext, re.M)) != 37 \
            or len(re.findall(r"^func ", itext, re.M)) != 37:
        sys.exit("PRECONDITION REFUSAL: intid.go does not carry exactly 37 "
                 "function declarations")
    ttext = open(f"{ROOT}/{INTID_TEST_GO}", encoding="utf-8").read()
    if re.search(r", ok := \w+\.\(", itext):
        sys.exit("PRECONDITION REFUSAL: intid.go carries an unevidenced "
                 "comma-ok type assertion")
    if "func TestPotVarString(" not in ttext:
        sys.exit("PRECONDITION REFUSAL: intid_test.go missing TestPotVarString")
    # the deliverable rows at their R3V versions (zero-touch this round),
    # reg==disk
    for aid, rel, want_v in STABLE_ROWS:
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    # the untouched carriers (the R3N/R3M-era rows): versions/hashes stay
    for aid in UNTOUCHED_IDS:
        r = byid.get(aid)
        if r is None:
            sys.exit(f"PRECONDITION REFUSAL: untouched carrier {aid} missing")
        r_pre = {x[0]: x for x in ar0[1:]}.get(aid)
        if r[10] != r_pre[10] or r[9] != r_pre[9] or r[8] != r_pre[8] \
                or r[13] != r_pre[13]:
            sys.exit(f"PRECONDITION REFUSAL: untouched carrier {aid} row drifted")
    # the FP row stays at v30 (FP zero-touch), reg==disk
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
    # 036 v87 + snapshot file
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != SNAP_VER_PREV \
            or not (_r036[13] or "").startswith("VAL-P06-002 验证记录（v87：") \
            or _r036[8] != str(os.path.getsize(f"{ROOT}/{SNAP}")) \
            or _r036[9] != sha256(f"{ROOT}/{SNAP}"):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v{SNAP_VER_PREV} pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE \
            or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] \
            or _r036[11] != R3V_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != R3V_ANCHOR \
            or not _v2m[0][15].endswith(R3V_VAL002_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the R3V tail state")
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
    _bt0 = _bt0g
    if len(_bt0) - 1 != BT_ROWS_PRE or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != BATCH or _bt0[-1][10] != "COMPLETED" \
            or _bt0[-1][9] != "1" or _bt0[-1][11] != R3V_SESSION:
        sys.exit("PRECONDITION REFUSAL: batch_tasks not at the B24 closure state")
    if not _bt0[-1][15].endswith("⑥R07 编译验证属 P09（go.sum 留 P09 生成）"):
        sys.exit("PRECONDITION REFUSAL: batch_tasks B24 row lacks the expected "
                 "note tail")
    _pt0 = _pt0g
    if len(_pt0) - 1 != PT_ROWS_PRE \
            or not _pt0[-1] or _pt0[-1][0] != BATCH \
            or _pt0[-1][6] != "COMPLETED" or _pt0[-1][13] != R3V_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: project_tasks not at the B24 closure state")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != R3V_SESSION:
        sys.exit(f"PRECONDITION REFUSAL: session_history rows/tail drifted "
                 f"({len(_sh0) - 1}, tail "
                 f"{(_sh0[-1][0] if _sh0 and _sh0[-1] else None)!r})")
    _fp0 = read_csv(f"{ROOT}/{FP}")
    assert_cols(_fp0, 15, "function_progress(pre)")
    if sum(1 for x in _fp0[1:] if x[2] == "R06_IMPLEMENTED") != FP_R06_STAY:
        sys.exit("PRECONDITION REFUSAL: function_progress R06 count drifted")
    _fpd = {x[0]: x for x in _fp0[1:]}
    for fid in B25_FIDS:
        r = _fpd.get(fid)
        if r is None or r[1] != "F06_SEMANTIC_ANALYZED" \
                or r[2] != "R01_SOURCE_IDENTIFIED":
            sys.exit(f"PRECONDITION REFUSAL: function_progress {fid} not at "
                     "the F06/R01 pre-state")
    _mt0 = read_csv(f"{ROOT}/{MT}")
    assert_cols(_mt0, 14, "module_tasks(pre)")
    _mtd = {x[0]: x for x in _mt0[1:]}
    for mid, nrec in (("MOD-006", MT_M6_STAY), ("MOD-008", "5")):
        x = _mtd.get(mid)
        if x is None or x[6] != nrec or x[9] != "IN_PROGRESS":
            sys.exit(f"PRECONDITION REFUSAL: module_tasks {mid} not at the "
                     f"rec={nrec}/IN_PROGRESS post-R3V state")
    if "例外三 bool 缺省 true" not in _mtd["MOD-006"][13]:
        sys.exit("PRECONDITION REFUSAL: the module_tasks MOD-006 exception "
                 "note (例外三 bool 缺省 true) must stay untouched")
    m6 = json.load(open(f"{ROOT}/{MOD006_JSON}", encoding="utf-8"))
    if m6.get("summary") != {"total": 88, "implemented": 37, "placeholder": 0}:
        sys.exit("PRECONDITION REFUSAL: MOD-006 summary drifted")
    m6_fids = {m.get("function_id") for m in m6.get("mappings", [])}
    if len(m6_fids) != 37 or (set(B25_FIDS) & m6_fids):
        sys.exit("PRECONDITION REFUSAL: MOD-006 mappings drifted (expected "
                 "37, no B25 member yet)")
    # the bare validator: FULL PASS expected (0 drift — the post-R3V state
    # has no out-of-band deliverable edits this round)
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"PRECONDITION REFUSAL: pre-R3W bare validator rc="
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
    scan_new_record_texts(CK_R3W_NOTE.replace("{T}", T),
                          MF_R3W_NOTE.replace("{T}", T),
                          SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
                          SH_ROW_NOTES.replace("{T}", T),
                          SH_ROW_FIDS, SH_ROW_ARTS,
                          R3W_VAL002_FOLLOW, SNAP88_DESC,
                          R3W_CK_NEXT_PLAN, SELF_DESC,
                          R3V_V2_SUFFIX, R3U_V3_SUFFIX, R3T_V4_SUFFIX,
                          R3S_V5_SUFFIX, R3R_V6_SUFFIX, R3P_V7_SUFFIX,
                          R3O_V8_SUFFIX, B25_BT_NOTE, B25_INPUT_ARTIFACTS,
                          B25_OUTPUT_ARTIFACTS, B25_ACCEPTANCE,
                          B25_COMPLEXITY, B25_FUNCTION_IDS)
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
              R3O_SCRIPT, R3P_SCRIPT, R3R_SCRIPT, R3S_SCRIPT, R3T_SCRIPT,
              R3U_SCRIPT, R3V_SCRIPT,
              B21_SCRIPT,
              "automation/scripts/p07_b21_r1_register.py",
              "automation/scripts/p07_b21_r2_register.py",
              "AGENTS.md",
              IT, EVREG, INTID_GO, INTID_TEST_GO, MOD006_JSON] \
        + list(B21_DELIVERABLES) + list(B22_DELIVERABLES)
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in _plane])
    try:
        # ---- Phase 2a: the seven live-carrier byte upgrades ----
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

        # ---- Phase 2c: registry (seven carrier bumps + the self row) + snapshot ----
        new_ar = [row[:] for row in ar0]
        for aid, path, _sfx, want_v in CARRIERS:
            blob_new = built[path]
            new_ar = bump_in_place_row(new_ar, aid, path, T, blob_new,
                                       self_suffix_for(aid), want_v,
                                       tag="R3W-carrier")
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
        r[13] = SNAP88_DESC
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
        for aid, rel in (("ART-P07-0030", LOG_GO),
                         ("ART-P07-0031", INTID_GO),
                         ("ART-P07-0032", MOD008_JSON),
                         ("ART-P07-0033", MOD006_JSON),
                         ("ART-P07-0037", INTID_TEST_GO)):
            if _b[aid][9] != sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: {aid} pin does not match the on-disk bytes")
        if _b["ART-P07-0030"][10] != "1" or _b["ART-P07-0032"][10] != "1":
            sys.exit("FATAL: the zero-touch deliverable rows moved (0030/0032)")
        if _b[FP_ROW_ART][10] != FP_VER_STAY:
            sys.exit(f"FATAL: the FP row moved (FP zero-touch violated)")

        # zero-touch integrity (FP/MT/IT/EVREG, the frozen bytes, the B24
        # sources, the R3N/R3M carrier sources, AGENTS.md, the B21 deliverables)
        _zt_files = [f"{ROOT}/{x}" for x in
                     (IT, EVREG, FP, MT, LOG_GO, INTID_GO, INTID_TEST_GO,
                      MOD008_JSON, MOD006_JSON, B21_SCRIPT,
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
        # 验证链死规则 v2 + 深度开关（AGENTS §12.1）：shallow（默认）包络门禁
        # 不向下 spawn 前驱 --verify；full 才递归复跑（2 元组 R3V+R3U）。
        # --self-test 门禁保留全量 22 载体（不受深度开关控制）。
        if not VERIFY_SHALLOW:
            for path, marker in ((R3V_SCRIPT, "R3W VERIFY PASS"),
                                 (R3U_SCRIPT, "R3U VERIFY PASS")):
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
    print(f"OK P07-B24 R3W re-review PASS closure + B25 opening written with "
          f"anchor {T}")
    print(f"  the review PASS (zero new P1 + the 3 reservations) landed on the "
          f"four status surfaces; the B25 opening bundled (BT 25 rows + PT 111 "
          f"rows, the 9 int-assertion functions, the checkpoint batch pointer "
          f"moved to P07-B25, last_completed_task_id kept P07-B24); the seven "
          f"live carrier sources re-pinned (0043 v2 / 0042 v3 / 0041 v4 / "
          f"0040 v5 / 0039 v6 / 0038 v7 / 0036 v8 — 0034 audited zero-touch "
          f"at v5; every VERIFY FAIL assertion + PASS literal audited); the "
          f"self row ART-P07-0044 (registry {FINAL_ROWS} rows tail {SELF_ART}, "
          f"v1, reg==disk); 036 snapshot v{SNAP_VER_NEW} ({FINAL_ROWS} rows "
          f"PASS 0 drift, gate-validated); VAL-P06-002 follows v{SNAP_VER_NEW}; "
          f"checkpoint last_session_id={SESSION} (== the session_history tail), "
          f"current_batch_id=P07-B25, last_completed_task_id=P07-B24 (kept); "
          f"FP at v30 (R06 78, zero-touch); MT MOD-006 rec 37 (zero-touch); "
          f"R3N and earlier carriers byte-untouched; the depth-switch semantics "
          f"unchanged per AGENTS sec.12.1 (shallow: this gate spawns nothing "
          f"below; full: the R3V+R3U 2-tuple; full below the repaired boundary "
          f"still descends into the frozen-stale R3N chain — disclosed, NOT a "
          f"full-chain PASS); gofmt -l zero output; the tests are NOT claimed "
          f"to have run (compile R07/P09, go build BLOCKED — go.sum + DEP-082); "
          f"final gates INSIDE the envelope: "
          f"{'the bare validator only (shallow)' if VERIFY_SHALLOW else 'the R3V+R3U 2-tuple --verify (full)'}"
          f" + twenty-two --self-test PASS + the bare validator 0 drift")


def self_suffix_for(aid):
    """The R3Z suffix for each bumped carrier row."""
    return {R3V_SELF_ART: R3V_V5_SUFFIX,
            R3U_SELF_ART: R3U_V6_SUFFIX,
            R3T_SELF_ART: R3T_V7_SUFFIX,
            R3S_SELF_ART: R3S_V8_SUFFIX,
            R3R_SELF_ART: R3R_V9_SUFFIX,
            R3P_SELF_ART: R3P_V10_SUFFIX,
            R3O_SELF_ART: R3O_V11_SUFFIX}[aid]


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
    if self_row is None or self_row[10] != "4" or self_row[12] != DIRRECT_R3Z_SESSION \
            or self_row[6] != SCRIPT_REL \
            or not self_row[13].endswith(R3W_V4_SUFFIX) \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v4 {DIRRECT_R3Z_SESSION} "
                 "reg==disk state (the R3Z re-pin)")
    # the six re-pinned live-carrier rows at their R3W versions, reg==disk;
    # CARRIERS 的 sfx 列是轮前时代尾（前置检查语义），verify 用 self_suffix_for
    # 的轮后尾（self-test 与生产门禁同源，防双表漂移——R3P 教训）
    for aid, path, _pre_sfx, want_pre_v in CARRIERS:
        want_v = str(int(want_pre_v) + 1)  # the bump's post version
        sfx = self_suffix_for(aid)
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
    # the re-pinned sources carry the R3Z constants
    for path in (R3V_SCRIPT, R3U_SCRIPT, R3T_SCRIPT, R3S_SCRIPT, R3R_SCRIPT,
                 R3P_SCRIPT, R3O_SCRIPT):
        if "DIRRECT_R3Z_SESSION" not in open(f"{ROOT}/{path}",
                                             encoding="utf-8").read():
            sys.exit(f"VERIFY FAIL: {path} does not carry the R3Z constants")
    # the frozen r3n keeps its self-consistent 3/3 FATAL message
    if open(f"{ROOT}/{R3N_SCRIPT}", encoding="utf-8").read().count(
            "implemented=3/placeholder=0") != 1:
        sys.exit("VERIFY FAIL: the frozen r3n 3/3 FATAL message moved "
                 "(frozen face violated)")
    # the deliverable rows at their R3V versions, reg==disk (zero-touch)
    for aid, rel, want_v in STABLE_ROWS:
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk state")
    # the delivered plane (46 functions, the B25 delivery)
    itext = open(f"{ROOT}/{INTID_GO}", encoding="utf-8").read()
    if len(re.findall(r"^func [A-Z]", itext, re.M)) != 46:
        sys.exit(f"VERIFY FAIL: intid.go function count drifted from 46")
    if re.search(r", ok := \w+\.\(", itext):
        sys.exit("VERIFY FAIL: intid.go carries an unevidenced comma-ok type "
                 "assertion")
    ttext = open(f"{ROOT}/{INTID_TEST_GO}", encoding="utf-8").read()
    if "func TestPotVarString(" not in ttext:
        sys.exit("VERIFY FAIL: intid_test.go lost TestPotVarString")
    if "func TestHttpCodeInt(" not in ttext:
        sys.exit("VERIFY FAIL: intid_test.go lost TestHttpCodeInt (the B25 divergence test)")
    if "runtime.Error" not in ttext or "interface conversion" not in ttext:
        sys.exit("VERIFY FAIL: intid_test.go lost the wantPanic hardening")
    # the untouched carriers: their registry rows stay at the R3N/R3M-era state
    for aid in UNTOUCHED_IDS:
        r = byid.get(aid)
        if r is None:
            sys.exit(f"VERIFY FAIL: untouched carrier {aid} missing")
        b = open(f"{ROOT}/{r[6]}", "rb").read()
        if r[9] != hashlib.sha256(b).hexdigest() or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: untouched carrier {aid} drifted (reg!=disk)")
    # log.go zero-touch pins (0031/0032/0033/0037 covered by STABLE_ROWS)
    # the FROZEN face still byte-pinned
    for aid, path in FROZEN:
        b = open(f"{ROOT}/{path}", "rb").read()
        r = byid.get(aid)
        if r is None or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: frozen {aid} drifted (reg!=disk)")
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
    if ck.get("current_batch_id") != NEW_BATCH \
            or ck.get("current_module_id") != "MOD-006":
        sys.exit("VERIFY FAIL: checkpoint batch/module pointers did not move "
                 "to P07-B25/MOD-006")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    if CK_R3Z_PREFIX not in ck.get("notes", "") \
            or CK_R3Y_PREFIX not in ck.get("notes", "") \
            or CK_R3X_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    s32 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s32) != 1 or s32[0][4] != TASK \
            or s32[0][3] != "P07" or s32[0][1] != "2026-12-03" \
            or s32[0][8] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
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
    s31 = [x for x in sh[1:] if x and x[0] == R3V_SESSION]
    if len(s31) != 1 or s31[0][4] != "P07-B24":
        sys.exit(f"VERIFY FAIL: the {R3V_SESSION} session row missing/drifted")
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
            or bt[-2][9] != "1" or bt[-2][11] != R3V_SESSION \
            or bt[-3][0] != "P07-B23" or bt[-3][10] != "COMPLETED" \
            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-028/029":
        sys.exit("VERIFY FAIL: batch_tasks not at the B23+B24+B25 COMPLETED state")
    pt = read_csv(f"{ROOT}/{PT}")
    assert_cols(pt, 15, "project_tasks(verify)")
    if len(pt) - 1 != 111 \
            or not pt[-1] or len(pt) < 5 or pt[-1][0] != "P07-B25" \
            or pt[-1][6] != "COMPLETED" or pt[-1][13] != R3X_ANCHOR \
            or pt[-2][0] != "P07-B24" or pt[-2][6] != "COMPLETED" \
            or pt[-2][13] != R3V_ANCHOR \
            or pt[-3][6] != "COMPLETED" or pt[-3][13] == "":
        sys.exit("VERIFY FAIL: project_tasks not at the B23+B24+B25 COMPLETED state")
    fp = read_csv(f"{ROOT}/{FP}")
    assert_cols(fp, 15, "function_progress(verify)")
    n06 = sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED")
    if n06 != FP_R06_STAY:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != {FP_R06_STAY} "
                 "(the B25 delivery)")
    _fd = {x[0]: x for x in fp[1:]}
    for fid in B25_FIDS:
        r = _fd.get(fid)
        if r is None or r[1] != "F06_SEMANTIC_ANALYZED" \
                or r[2] != "R06_IMPLEMENTED" \
                or r[10] != DIRRECT_R3X_SESSION \
                or "ART-P07-0031;ART-P07-0033" not in (r[13] or ""):
            sys.exit(f"VERIFY FAIL: the {fid} FP row not at the R06 delivered "
                     "state (the B25 delivery)")
    _d20 = _fd.get("FUNC-0xd17720")
    if _d20 is None or "P07-B22-R4" not in _d20[14] \
            or _d20[2] != "R06_IMPLEMENTED":
        sys.exit("VERIFY FAIL: the d17720 FP row erratum/state drifted")
    fp_row = byid.get(FP_ROW_ART)
    if fp_row is None or fp_row[10] != FP_VER_STAY \
            or fp_row[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or fp_row[9] != sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v{FP_VER_STAY} "
                 "reg==disk pin of function_progress.csv (the B25 delivery)")
    mt = read_csv(f"{ROOT}/{MT}")
    assert_cols(mt, 14, "module_tasks(verify)")
    _mtd = {x[0]: x for x in mt[1:]}
    if _mtd.get("MOD-006", [""] * 14)[6] != MT_M6_STAY \
            or _mtd.get("MOD-008", [""] * 14)[6] != "5":
        sys.exit("VERIFY FAIL: module_tasks MOD-006/008 recon counts drifted")
    if "例外三 bool 缺省 true" not in _mtd["MOD-006"][13]:
        sys.exit("VERIFY FAIL: the module_tasks MOD-006 exception note moved "
                 "(the correct 例外三 bool 缺省 true statement must stay)")
    # 验证链死规则 v2 + 深度开关（AGENTS §12.1）：shallow（默认）不向下 spawn，
    # 终态由上方 reg==disk SHA256 断言链钉住；full 才复跑前驱列表（R3V+R3U）。
    # full 继续下探仍触及冻结陈旧的 R3N 链（既定披露）。
    if not VERIFY_SHALLOW:
        for path, marker in ((R3V_SCRIPT, "R3W VERIFY PASS"),
                             (R3U_SCRIPT, "R3U VERIFY PASS")):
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
    print(f"R3W VERIFY PASS: the B24 re-review PASSED, the B25 batch "
          f"delivered by R3X, and the B25 external-review rework delivered "
          f"by R3Y (the 3 report analysis.md v2: the pseudocode c.Get/"
          f"ContextIsNil gate order re-sequenced to the asm control flow + "
          f"the erratum bullets; the metadata.json files.analysis.md "
          f"follow-pins v2; the review exemplar FUNC-0xd1a520 measured "
          f"correct — the exemplar itself was wrong, recorded as-is; "
          f"intid.go 46 functions zero-touch, R06 87 kept); the nine live "
          f"carriers re-pinned (0045 v2 / 0044 v3 / 0043 v4 / 0042 v5 / "
          f"0041 v6 / 0040 v7 / 0039 v8 / 0038 v9 / 0036 v10 — the R3Y "
          f"cascade; 0034 audited zero-touch at v6; every VERIFY FAIL "
          f"assertion + PASS literal audited); the self row ART-P07-0044 "
          f"(v4, the R3Z re-pin, reg==disk); registry {FINAL_ROWS} rows tail "
          f"\"ART-P07-0047\"; 036 v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 "
          f"drift); checkpoint pointer {DIRRECT_R3Z_SESSION} == the "
          f"session_history tail ({SH_ROWS_FINAL} rows); FP at "
          f"v{FP_VER_STAY} (R06 {FP_R06_STAY}, zero-touch in the R3Y "
          f"rework); MT MOD-006 rec {MT_M6_STAY}; R3N and earlier carriers "
          f"byte-untouched (0034 frozen v6 per the audit); the depth-switch "
          f"semantics unchanged (shallow: this verify spawns nothing below; "
          f"full: the R3V+R3U 2-tuple; full below the repaired boundary "
          f"still descends into the frozen-stale R3N chain — disclosed, "
          f"NOT a full-chain PASS); gofmt -l zero output; the tests NOT "
          f"claimed to have run (compile R07/P09, go build BLOCKED — "
          f"go.sum + DEP-082, recorded not claimed); bare validator 0 drift "
          f"against {ROOT}")


def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R3W records; every
    run leaves all files byte-unchanged."""
    def _snapshot():
        files = [REG, SNAP, VR, SH, CK, MF, BT, PT, FP, MT,
                 INTID_TEST_GO, INTID_GO, MOD006_JSON] + \
            [R3_SCRIPT, R4_SCRIPT, DIRRECT_SCRIPT, R1REG_SCRIPT, R2REG_SCRIPT,
             R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT, R3H_SCRIPT, R3I_SCRIPT,
             R3J_SCRIPT, R3K_SCRIPT, R3L_SCRIPT, B21_SCRIPT, R3M_SCRIPT,
             R3N_SCRIPT, R3O_SCRIPT, R3P_SCRIPT, R3R_SCRIPT, R3S_SCRIPT,
             R3T_SCRIPT, R3U_SCRIPT, R3V_SCRIPT] + \
            B21_DELIVERABLES + DELIVERABLES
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
    # (b) a pre-present R3W checkpoint paragraph
    ck = json.load(open(f"{ROOT}/{CK}"))
    ck["notes"] += CK_R3W_NOTE.replace("{T}", T)
    open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
        json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-b FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{CK}", pre[CK])
    _check(pre, "b")
    # (c) a pre-present R3W manifest paragraph
    mf = json.load(open(f"{ROOT}/{MF}"))
    mf["notes"] += MF_R3W_NOTE.replace("{T}", T)
    open(f"{ROOT}/{MF}", "w", encoding="utf-8").write(
        json.dumps(mf, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-c FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{MF}", pre[MF])
    _check(pre, "c")
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R3W "
          "checkpoint paragraph / pre-present R3W manifest paragraph -> "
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
    # the BT/PT/SH/VR byte round-trip guards (they are rewritten by rows_to_bytes)
    for p in (BT, PT, SH, VR):
        b = open(f"{ROOT}/{p}", "rb").read()
        rows = read_csv(f"{ROOT}/{p}")
        assert p06_txn.rows_to_bytes(rows) == b, \
            f"SELF-TEST FAIL: {p} does not byte-round-trip"
    # builders on synthetic rows
    _t = "2026-12-01T00:00:00Z"
    _vr = [["h"] * 16, [VAL002] + ["x"] * 13 +
           [R3V_ANCHOR, "tail" + R3V_VAL002_FOLLOW]]
    _vr2 = build_vr(_vr, _t)
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(R3W_VAL002_FOLLOW)
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: duplicate VR marker accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _sh2 = build_sh([["h"] * 14,
                     [R3V_SESSION] + ["y"] * 13], _t)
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
    _ck = {"notes": "前文" + CK_R3V_PREFIX, "last_session_id": R3V_SESSION,
           "last_completed_task_id": BATCH, "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": BATCH,
           "current_module_id": "MOD-006",
           "last_checkpoint_time": R3V_ANCHOR,
           "next_session_plan": "R3V plan"}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), _t, "R3V plan")
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["last_completed_task_id"] == BATCH  # the closure round KEEPS it
    assert _ck2["current_batch_id"] == NEW_BATCH    # the opening MOVE
    assert _ck2["current_module_id"] == "MOD-006"
    assert _ck2["next_session_plan"] == R3W_CK_NEXT_PLAN
    assert _ck2["notes"].startswith("前文") and CK_R3W_PREFIX in _ck2["notes"] \
        and CK_R3V_PREFIX in _ck2["notes"]
    _bad = json.loads(json.dumps(_ck))
    _bad["last_completed_task_id"] = "P07-B23"
    try:
        build_ck(_bad, _t, "R3V plan")
        sys.exit("SELF-TEST FAIL: the drifted completed ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e) \
                and "PRECONDITION REFUSAL" not in str(e):
            raise
    _bad2 = json.loads(json.dumps(_ck))
    _bad2["current_batch_id"] = NEW_BATCH
    try:
        build_ck(_bad2, _t, "R3V plan")
        sys.exit("SELF-TEST FAIL: the drifted current-batch ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e) \
                and "PRECONDITION REFUSAL" not in str(e):
            raise
    # the mf builder
    _mf = {"status": MF_STATUS_OK, "notes": "lead text" + MF_R3V_PREFIX,
           "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), _t)
    assert _mf2["status"] == MF_STATUS_OK and _mf2["binary_id"] == BINARY_ID
    assert _mf2["notes"].endswith(MF_R3W_NOTE.replace("{T}", _t))
    try:
        build_mf(_mf2, _t)
        sys.exit("SELF-TEST FAIL: duplicate R3W paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the BT/PT add-builders on synthetic tails (the opening-row shapes)
    _btt = [["h"] * 16,
            [BATCH, "MOD-006", "n", "s", "f", "9", "c", "d",
             "1", "1", "COMPLETED", R3V_SESSION, "i", "o",
             "a", "n"]]
    _bt2 = build_bt(_btt, _t)
    assert len(_bt2) == 3 and len(_bt2[2]) == 16 \
        and _bt2[2][0] == NEW_BATCH and _bt2[2][10] == "IN_PROGRESS" \
        and _bt2[2][9] == "" and _bt2[2][11] == SESSION \
        and _bt2[2][15] == B25_BT_NOTE
    try:
        build_bt(_bt2, _t)
        sys.exit("SELF-TEST FAIL: duplicate BT batch row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _btt_bad = [["h"] * 16,
                [BATCH, "MOD-006", "n", "s", "f", "9", "c", "d",
                 "1", "", "IN_PROGRESS", "S-X", "i", "o", "a", "n"]]
    try:
        build_bt(_btt_bad, _t)
        sys.exit("SELF-TEST FAIL: the IN_PROGRESS BT tail accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _ptt = [["h"] * 15,
            [BATCH, "P07", "n", "d", "P07-B23", "", "COMPLETED", "AI",
             BATCH, "i", "o", "a", "x", R3V_ANCHOR, "n"]]
    _pt2 = build_pt(_ptt, _t)
    assert len(_pt2) == 3 and len(_pt2[2]) == 15 \
        and _pt2[2][0] == NEW_BATCH and _pt2[2][6] == "IN_PROGRESS" \
        and _pt2[2][13] == "" and _pt2[2][8] == NEW_BATCH
    try:
        build_pt(_pt2, _t)
        sys.exit("SELF-TEST FAIL: duplicate PT batch row accepted")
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
    print("SELF-TEST PASS: assert_cols negative+positive; the seven carrier "
          "patchers are deterministic transforms refusing their spent "
          "outputs with PATCHER REFUSAL and passing the AST undefined-name "
          "check; the AST name checker itself flags an undefined name and "
          "passes a sound snippet; CK/MF/BT/PT/SH/VR byte-round-trip; "
          "the VR/SH/CK/MF/BT/PT builders apply the markers/rows and refuse "
          "duplicates/spent/wrong-state inputs (incl. the closure-round ck "
          "shape: last_completed kept, current_batch moved); the in-place "
          "bump version/path guards; §12 boundary positives/negatives")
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
