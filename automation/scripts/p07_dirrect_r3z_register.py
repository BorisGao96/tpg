#!/usr/bin/env python3
"""P07-B25 external-review round-2 rework registration (ART-P07-0047, S-20261204-035).

The R3Y rework round (HEAD 746d12e) came back from the external review's
second pass as CONDITIONALLY PASSED with THREE findings, all addressed this
round (R3Z). Function/batch states ZERO-TOUCH (the 9 rows stay R06; FP/MT/
MOD-006/intid planes untouched; B26 stays locked pending the R3Z re-review):

  1. THE r3y SELF-TEST NEGATIVE GAP (finding 1): r3y's run_self_test comment
     claimed a synthetic wrong-order negative case that the code never ran.
     The r3y source is edited OUT-OF-BAND to v2 on disk BEFORE this script's
     production (the R3Y-round's report-face precedent): report_findings'
     per-file go-block checks extracted into the pure _go_block_findings
     (disk behavior unchanged) + REAL synthetic negatives (wrong order + the
     old comment-form gate / gateless block / correct block / missing
     erratum bullet / lost coordinate) + the comment fixed to match the code
     + the SELF-TEST PASS line now describes the negative coverage. This
     script bumps the 0046 row v1 -> v2 pinning the PATCHED r3y bytes (the
     drift set of the pre-round bare validator is exactly {ART-P07-0046}).
  2. THE REGISTRATION-SCRIPT BLOAT (finding 2) -> ISSUE-P07-001 (OPEN,
     AUDIT_FINDING): IT gains the row (103 -> 104). Proposed solution (a) is
     PRACTICED HERE: this script carries ONE explicit table
     [(carrier_path, [(old_needle, new_literal), ...]), ...] — every needle
     listed per carrier (228 needles across the ten live carriers) — and ONE
     generic deterministic patcher (each needle must occur exactly once;
     spent/missing -> PATCHER REFUSAL; the refusal semantics identical to
     the historical _sub1). Solution (b) — a shared p07_register_common.py —
     is deferred to the B26 opening round per the issue record.
  3. THE MISSING EXECUTION RECORDS (finding 3): VR gains VAL-P07-001..008
     recording the REAL measured results of this round's script-level
     validations (r3y v2 self-test/refusal/verify + r3z self-test/production/
     verify + the bare validator at 3943 rows 0 drift + gofmt -l zero
     output). r3z adds a POST-WRITE TERMINAL GATE: after the envelope writes,
     it sequentially re-runs r3y v2 self-test -> r3y v2 refusal -> r3y v2
     verify -> r3z verify -> the bare validator -> gofmt (STRICTLY
     sequential; --test-refusal never concurrent with verify/self-test);
     any rc != 0 or a missing VR-recorded output marker -> FATAL + full
     rollback. VAL-P06-002 gains the R3Z follow tail (v91).

  4. THE TEN-CARRIER RE-PIN (the R3Z cascade): 0046 v2 (r3y, the +1 carrier
     joined the live set) / 0045 v3 / 0044 v4 / 0043 v5 / 0042 v6 / 0041 v7 /
     0040 v8 / 0039 v9 / 0038 v10 / 0036 v11, all migrated to the S-035
     terminal state. Per-carrier live-zone audit: every VERIFY FAIL assertion
     and every PASS-message literal re-pointed; FINAL_ROWS 3942 -> 3943; the
     tail ART-P07-0046 -> 0047; SH 115 -> 116; 036 v90 -> v91 (SNAP90_DESC ->
     SNAP91_DESC, written by r3z); the ck pointer S-034 -> S-035; the ck/
     manifest history windows advance one round; the VR follow tail -> R3Z;
     the IT pins move to the 104-row/ISSUE-P07-001 state; the r3x BT/PT
     endswith pins accept the appended R3Z note. 0034 (R3M, FROZEN) audited
     ZERO-TOUCH again and disclosed; the R3N and earlier frozen chains
     untouched. DISCLOSED DEVIATION from the round brief: the brief's
     "FINAL_ROWS 3942 -> 3944" does not match the measured arithmetic — the
     registry holds 3942 rows, r3z appends exactly ONE row (the 0047 self
     row; the 0046 bump is in place) -> FINAL_ROWS = 3943 everywhere. Also
     disclosed: validation_results.csv has NO artifact-registry row (the
     brief's "VR sha follow bump if any" branch is empty), and r3z's post-
     write gate runs the brief's six steps plus r3z's own --self-test as
     step 0 (a strengthening; VAL-P07-004's actual_result is captured from
     the runbook --self-test executions).

Depth-switch semantics unchanged per AGENTS sec.12.1: TPG_VERIFY_DEPTH=
shallow (default) keeps --verify / the production gate from spawning
predecessor verifies; =full spawns the 2-tuple (R3X, R3W) — the dead-rule
successor pair. --test-refusal rewrites REG/CK temporarily and MUST NOT run
concurrently with --verify / --self-test. The --verify rc is judged
directly, never through a pipe.

Usage: p07_dirrect_r3z_register.py <ANCHOR_ISO8601Z> [--root DIR]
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
# reg==disk SHA256 断言链钉住）；=full 时按 spawn 列表递归复跑（2 元组：R3X+R3W），
# 子进程继承该变量。
VERIFY_SHALLOW = os.environ.get("TPG_VERIFY_DEPTH", "shallow") != "full"
BATCH = "P07-B25"          # the reworked batch (stays current; no B26 opening)
TASK = "P07-B25"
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
R3W_SCRIPT = "automation/scripts/p07_dirrect_r3w_register.py"
R3X_SCRIPT = "automation/scripts/p07_dirrect_r3x_register.py"
R3Y_SCRIPT = "automation/scripts/p07_dirrect_r3y_register.py"
R3M_ART = "ART-P07-0034"
R3O_SELF_ART = "ART-P07-0036"
R3P_SELF_ART = "ART-P07-0038"
R3R_SELF_ART = "ART-P07-0039"
R3S_SELF_ART = "ART-P07-0040"
R3T_SELF_ART = "ART-P07-0041"
R3U_SELF_ART = "ART-P07-0042"
R3V_SELF_ART = "ART-P07-0043"
R3W_SELF_ART = "ART-P07-0044"
R3X_SELF_ART = "ART-P07-0045"
R3Y_SELF_ART = "ART-P07-0046"
SELF_ART = "ART-P07-0047"
SCRIPT_REL = "automation/scripts/p07_dirrect_r3z_register.py"

SESSION = "S-20261204-035"          # this R3Z round's session row id (the tail)
R3Z_ANCHOR = "2026-12-04T00:00:00Z"      # pre-committed (== the R3Y anchor value)
R3Y_ANCHOR = "2026-12-04T00:00:00Z"      # the R3Y production anchor (the pre-round ck time)
DIRRECT_R3Y_SESSION = "S-20261204-034"   # the pre-round ck pointer
DIRRECT_R3X_SESSION = "S-20261201-033"
R3W_SESSION = "S-20261201-032"
R3V_SESSION = "S-20261201-031"
R3T_SESSION = "S-20261201-029"
SNAP_ROW = "ART-P06-036"
VAL002 = "VAL-P06-002"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

SNAP_VER_PREV = "90"
SNAP_VER_NEW = "91"
FINAL_ROWS = 3943      # 3942 + 1 (this script's self row; the 0046 v2 row and the carrier rows re-pinned in place)
SH_ROWS_FINAL = 116    # 115 + this round's session row
REG_ROWS_PRE = 3942
REG_TAIL_PREV = R3Y_SELF_ART
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
SH_ROWS_PRE = 115
IT_ROWS_PRE = 103
IT_ROWS_FINAL = 104
BT_ROWS = 25
PT_ROWS = 111
FP_R06_STAY = 87       # FP zero-touch this round
FP_ROW_ART = "ART-P02-002"
FP_VER_STAY = "31"     # FP zero-touch this round
MT_M6_STAY = "46"      # MT zero-touch this round
LOG_GO = "reconstruction/app/internal/pkg/log/log.go"
INTID_GO = "reconstruction/app/internal/pkg/intid/intid.go"
INTID_TEST_GO = "reconstruction/app/internal/pkg/intid/intid_test.go"
MOD008_JSON = "analysis/reconstruction/source_mapping/MOD-008.json"
MOD006_JSON = "analysis/reconstruction/source_mapping/MOD-006.json"
DELIVERABLES = [LOG_GO, INTID_GO, MOD008_JSON, MOD006_JSON, INTID_TEST_GO]
B21_DELIVERABLES = None  # bound from the B21 module at runtime (13 files)
ART_IDS = [SELF_ART]

B25_FIDS = ("FUNC-0xd18660", "FUNC-0xd187e0", "FUNC-0xd1a520",
            "FUNC-0xd1a5e0", "FUNC-0xd1a760", "FUNC-0xd1a820",
            "FUNC-0xd1a8e0", "FUNC-0xd1aa60", "FUNC-0xd1aee0")

# ---- this round's record texts ----
R3Z_VAL002_FOLLOW = '；executed_at 跟随 v91 快照（P07-B25 外审二轮整改自测补强登记）'
R3Y_VAL002_FOLLOW = '；executed_at 跟随 v90 快照（P07-B25 外审复审整改登记）'
R3X_VAL002_FOLLOW = '；executed_at 跟随 v89 快照（P07-B25 交付登记）'
SNAP91_DESC = 'VAL-P06-002 验证记录（v91：P07-B25 外审二轮整改自测补强登记（r3y 0046 v1→v2 run_self_test 补合成负向用例（错误顺序/正确块/缺勘误 bullet/丢坐标）+report_findings 抽纯函数 _go_block_findings+IT 新增 ISSUE-P07-001（登记脚本膨胀表驱动收敛，OPEN）+VR 新增 VAL-P07-001..008 执行实测记录+BT/PT B25 行整改随注+十活载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）+0047 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
SNAP90_DESC = 'VAL-P06-002 验证记录（v90：P07-B25 外审复审整改登记（3 份函数报告 analysis.md v1→v2 伪源码顺序重排+勘误 bullet+metadata.json files.analysis.md 钉扎随动 3 行 v1→v2+BT/PT B25 行复审整改注记+九活载体重钉（0045 v2/0044 v3/0043 v4/0042 v5/0041 v6/0040 v7/0039 v8/0038 v9/0036 v10，0034 冻结零触碰审计）+0046 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3Z_CK_NEXT_PLAN = ('R3Z 外审二轮整改登记轮完成（P07-B25，S-20261204-035）：外审二轮有条件通过 '
                    '@HEAD 746d12e 三项发现全落地。①r3y 0046 v1→v2 自测负向补强：report_findings '
                    '每文件 go 块检查抽纯函数 _go_block_findings（盘面行为不变），run_self_test '
                    '补真实负向用例 4 条（合成错误顺序块（Get 前置+旧注释形闸行）断言 findings '
                    '非空且含顺序违规、合成正确块断言空、缺勘误 bullet、丢坐标）——修复 v1 '
                    '自测注释声称负向而代码仅正对照的缺陷（外审二轮发现①）。②登记脚本膨胀 '
                    'ISSUE-P07-001 登记（OPEN，AUDIT_FINDING）：R3Z 已践行 (a) 表驱动重钉+共享 '
                    'helper（单表+通用确定性 patcher，needle 唯一/spent-missing 即 FATAL）；'
                    '(b) B26 开批轮引入 automation/scripts/p07_register_common.py 公共模块'
                    '（登记行 bump/needle 审计/状态面更新统一入口），历史冻结载体源码不再改写。'
                    '③VR 执行实测记录 VAL-P07-001..008：r3y v2 self-test/refusal/verify+r3z '
                    'self-test/生产/verify+裸验证器（3943 行 PASS 0 drift）+gofmt 零输出，'
                    'r3z 写盘后顺序终门逐项复核 rc 与关键输出片段（预演副本逐字节实测，'
                    '真仓收口复跑比对确认）。下一步：待外审复审 R3Z（复审通过前不推进 B26——'
                    '沿 B22/B23/B24/B25 约束先例）；通过后开 B26：int64 断言族 28 函数'
                    '（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备='
                    'intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+'
                    'int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，'
                    '批宽不写死数值），且 B26 开批轮须践行 ISSUE-P07-001 公共模块收敛；R07 '
                    '编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护'
                    '（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）')
R3Y_CK_NEXT_PLAN = ('R3Y 外审复审整改轮完成（P07-B25，S-20261204-034）：B25 外审有条件通过（GitHub 静态复审 '
                    '@HEAD 2c771b4），主体一致项全部核实（9 函数 R06、mapping/进度 46/88、HttpCodeInt 双路 '
                    '200 分化、real_org 键名、B26 未提前开批）；唯一整改项已落地=3 份函数报告（FUNC-0xd1a8e0/'
                    '0xd1aa60/0xd1aee0）analysis.md v1→v2（手写伪源码块 c.Get 置于 ContextIsNil 闸之前与本报告'
                    '汇编坐标矛盾，已按汇编控制流重排为前置 if 块+勘误 bullet；metadata.json files.analysis.md '
                    '钉扎随动 v1→v2），其余 6 份逐份实测正确零触碰；外审举例 FUNC-0xd1a520 经逐份实测顺序正确'
                    '（L16 ContextIsNil < L19 Get），外审举例有误已如实注明。下一步：待外审复审 R3Y 整改轮'
                    '（复审通过前不推进 B26——沿 B22/B23/B24 约束先例）；复审通过后开 B26：int64 断言族 28 函数'
                    '（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42='
                    'int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复'
                    '无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 '
                    'P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，'
                    '凭据轮换待用户操作）')

CK_R3Z_NOTE = (' P07-B25 B25 外审二轮整改自测补强轮（S-20261204-035，锚点 {T}）：外审二轮（GitHub 静态审核）对 R3Y 整改轮（HEAD 746d12e）有条件通过，3 项发现本轮全落地（勘误轮形状，R3U/R3Y 先例；函数状态零触碰，FP/MT/MOD-006/intid 面零触碰，B26 仍锁）。①r3y 0046 v1→v2 自测负向补强（外审二轮发现①）：r3y 源码盘面先行改写为 v2——report_findings 每文件 go 块检查抽纯函数 _go_block_findings（盘面行为不变）+run_self_test 补真实负向用例 4 条（合成错误顺序块（Get 前置+旧注释形闸行）断言 findings 非空且含顺序违规、合成正确块断言空、缺勘误 bullet、丢坐标）+修正 ~2953 行注释使其与代码一致+PASS 消息补负向覆盖描述；本轮 bump 0046 行 v1→v2 钉 v2 盘面字节（轮前裸验证器 drift 集=恰 {ART-P07-0046}，已断言）。②ISSUE-P07-001 登记（外审二轮发现②：登记脚本膨胀与每轮全量重钉维护模式，OPEN，AUDIT_FINDING 沿用既有词汇，IT 103→104 行，discovered_session=S-20261204-035，created=updated=锚点，resolution/closed_at 空）：proposed_solution (a) 自 R3Z 起新轮脚本表驱动重钉+共享 helper——本轮已践行：单表 [(carrier_path, [(old_needle, new_literal), ...]), ...]（228 needle，每载体每 needle 逐一列明）+一个通用确定性 patcher（needle 唯一、spent/missing 即 FATAL、REFUSAL 语义与历史 _sub1 一致），不复制 r3y 逐载体 patcher；(b) B26 开批轮引入 automation/scripts/p07_register_common.py 公共模块（登记行 bump/needle 审计/状态面更新统一入口），历史冻结载体源码不再改写。③VR 执行实测记录（外审二轮发现③）：VAL-P07-001..008 八行=r3y v2 self-test/refusal/verify+r3z self-test/生产/verify+裸验证器（3943 行 PASS 0 drift）+gofmt 零输出，全部预演真实执行值，notes 注明真仓收口复跑比对确认；VAL-P06-002 跟随 v91；r3z 写盘后顺序终门（严禁并发）：r3z self-test→r3y v2 self-test→r3y v2 refusal→r3y v2 verify→r3z verify→裸验证器→gofmt，任一 rc 非 0 或输出与 VR 记录不符→FATAL 非零退出整体回滚。④表驱动十活载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11）全迁 S-035 终态；逐载体验证区 grep 审计：每 VERIFY FAIL 断言+每 PASS 消息字面量重定向——FINAL_ROWS 3942→3943、tail 0046→0047、SH 115→116、036 v90→v91（SNAP90_DESC→SNAP91_DESC）、ck 指针 S-034→S-035、ck/manifest 历史窗口前移一轮、VAL 尾换 R3Z、IT 104 行 tail ISSUE-P07-001、r3x BT/PT endswith 引脚接受追加 R3Z 注、r3y 自身 verify 全套引脚（含 s35 会话行新增+s34 保持）随动；0034（R3M 冻结 v6）再审计零触碰 hold；R3N 及更早冻结链零触碰。披露（如实）：简报 FINAL_ROWS 3942→3944 与实测 3943 差一（0046 v2 原地 bump 不增行，仅 0047 自注册 +1）；VR 无登记行故无 sha 随动 bump（简报「若有登记行」分支=无）；终门含 r3z 自身 --self-test 为第 0 步（较简报 6 步加 1，强化项）；不新开载体外 issue（ISSUE-P07-001 即本轮 issue）。零触碰：6 份正确报告+3 份整改报告与 metadata+9 份 pseudocode+asm/evidence/log.go/MOD-008.json/intid.go/intid_test.go/MOD-006.json/FP/MT/EVREG/十三份 B21 交付物/冻结面 0014-0016/0034 载体源码/R3N 及更早载体源码/UNTOUCHED 行（0017..0029+0035）/44 份 R3R 期报告行/go.mod/AGENTS.md/p03+p05 验证器/session_history 已提交行/census/FUNC-0xd1a760 JZ 勘误（继续延后）。深度开关语义不变（AGENTS §12.1：shallow 默认不向下 spawn；full 递归 (R3X,R3W) 2 元组；full 下探仍触及冻结陈旧 R3N 链——既定披露非全链 PASS）。核验面：gofmt -l 零输出+裸验证器全表 0 drift+§12 扫描本轮新改面（10 载体补丁后文本+本脚本）零命中；go build BLOCK（go.sum 未生成+DEP-082 内网模块，R07 属 P09 既有事项，如实记录不虚报，测试未实际运行）。本 checkpoint last_session_id=S-20261204-035（恒等会话尾行）+current_batch_id=P07-B25（保持）+current_module_id=MOD-006（保持）+last_completed_task_id=P07-B25（保持——整改轮不翻交付指针）+next_session_plan 重写+notes 追加本段（历史段落零改写）+open_issue_ids 增列 ISSUE-P07-001；manifest status 不动，notes 追加英文段；S-20261204-035 会话行。')

MF_R3Z_NOTE = (" P07-B25 B25 external-review round-2 rework: the r3y v2 self-test negatives + the table-driven ten-carrier re-pin (S-20261204-035, anchor {T}): the R3Y rework (HEAD 746d12e) came back from the external review's second pass CONDITIONALLY PASSED with THREE findings, all landed this round (the erratum shape per R3U/R3Y; the function states ZERO-TOUCH — FP/MT/MOD-006/intid planes untouched, B26 stays locked). (1) The r3y 0046 row v1 -> v2 (finding 1): the r3y source was edited out-of-band to v2 on disk — report_findings' per-file go-block checks extracted into the pure _go_block_findings (disk behavior unchanged) + REAL synthetic negatives in run_self_test (the wrong-order block with the old comment-form gate line, the gateless block, the correct block, the missing erratum bullet, the lost coordinate) + the stale comment fixed + the SELF-TEST PASS line describing the negative coverage; the pre-round bare-validator drift set is exactly {ART-P07-0046}, asserted. (2) ISSUE-P07-001 registered (finding 2: the registration-script bloat and the per-round full re-pin maintenance mode; OPEN, AUDIT_FINDING per the IT vocabulary; IT 103 -> 104 rows; discovered_session S-20261204-035; created=updated=the anchor): solution (a) — table-driven re-pins with a shared helper — PRACTICED this round: ONE explicit table (228 needles, every needle listed per carrier) + ONE generic deterministic patcher (each needle must occur exactly once; spent/missing -> PATCHER REFUSAL, semantics identical to the historical _sub1); solution (b) — the p07_register_common.py shared module — at the B26 opening round. (3) VR VAL-P07-001..008 appended (finding 3: the measured execution records for r3y v2 self-test/refusal/verify, r3z self-test/production/verify, the bare validator at 3943 rows 0 drift, and gofmt -l zero output; all values from the byte-identical rehearsal copy, confirmed by the real-repo closure re-run) + VAL-P06-002 follows v91; r3z adds a POST-WRITE TERMINAL GATE run strictly sequentially inside the envelope (r3z self-test -> r3y v2 self-test -> r3y v2 refusal -> r3y v2 verify -> r3z verify -> the bare validator -> gofmt; any rc != 0 or a missing VR-recorded marker -> FATAL + full rollback). (4) The TEN-carrier re-pin via the table (0046 v2 / 0045 v3 / 0044 v4 / 0043 v5 / 0042 v6 / 0041 v7 / 0040 v8 / 0039 v9 / 0038 v10 / 0036 v11 — the R3Z cascade, all migrated to the S-035 terminal state; every VERIFY FAIL assertion and PASS-message literal audited per carrier: FINAL_ROWS 3943, the tail 0047, SH 116, 036 v91, the ck pointer S-035, the history windows advanced one round, the VR follow tail R3Z, the IT pins at the 104-row ISSUE-P07-001 state, the r3x BT/PT endswith pins accepting the appended R3Z note, the r3y self verify pins re-pointed incl. the new s35 session-row check); 0034 (R3M, frozen v6) re-audited ZERO-TOUCH, all holds; the R3N and earlier frozen chains untouched. DISCLOSED: the brief's FINAL_ROWS 3942 -> 3944 does not match the measured arithmetic (the 0046 bump is in place; only the 0047 self row is appended -> 3943 everywhere); VR carries no artifact-registry row (the brief's 'bump if any' branch is empty); the terminal gate adds r3z's own --self-test as step 0 (a strengthening over the brief's six steps). Zero-touch: the 6 correct reports + the 3 reworked reports and their metadata + the 9 pseudocode exports + asm/evidence / log.go / MOD-008.json / intid.go / intid_test.go / MOD-006.json / FP / MT / EVREG / the 13 B21 deliverables / the FROZEN face 0014-0016 / the 0034 carrier source / the R3N and earlier carrier sources / the UNTOUCHED rows (0017..0029+0035) / the 44 R3R-era report rows / go.mod / AGENTS.md / the p03+p05 validators / the committed session_history rows / the census / the FUNC-0xd1a760 JZ erratum (deferred again). Depth-switch semantics unchanged (shallow: no predecessor verify spawn; full: the (R3X,R3W) 2-tuple; full below still descends into the frozen-stale R3N chain — disclosed, NOT a full-chain PASS). Verification: gofmt -l zero output + the bare validator full-table 0 drift + the sec.12 scan zero hits over this round's changed face (the 10 patched carrier texts + this script); go build BLOCKED (go.sum not yet generated + the DEP-082 internal module — R07 belongs to P09, recorded as-is; the tests are NOT claimed to have run). This checkpoint's last_session_id = S-20261204-035 (== the session_history tail), current_batch_id = P07-B25 (kept), current_module_id = MOD-006 (kept), last_completed_task_id = P07-B25 (kept — a rework round does not flip the delivery pointer), next_session_plan rewritten, notes gained this appended paragraph (history zero-rewritten), open_issue_ids gained ISSUE-P07-001; the manifest status field NOT touched; the S-20261204-035 session row appended.")
CK_R3Z_PREFIX = " P07-B25 B25 外审二轮整改自测补强轮（S-20261204-035"
CK_R3Y_PREFIX = " P07-B25 B25 外审复审整改轮（S-20261204-034"
CK_R3X_PREFIX = " P07-B25 B25 交付轮（S-20261201-033"
CK_R3W_PREFIX = " P07-B24 R3W B24 复审通过收口+B25 开批轮（S-20261201-032"
MF_R3Z_PREFIX = (" P07-B25 B25 external-review round-2 rework: the r3y v2 "
                 "self-test negatives + the table-driven ten-carrier re-pin "
                 "(S-20261204-035")
MF_R3Y_PREFIX = " P07-B25 B25 external-review rework (S-20261204-034"
MF_R3X_PREFIX = " P07-B25 B25 delivery (S-20261201-033"
MF_R3W_PREFIX = " P07-B24 R3W B24 re-review PASS closure + B25 opening (S-20261201-032"
R3Z_B25_NOTE = ('；⑩外审二轮整改（S-20261204-035 R3Z 轮）：外审二轮有条件通过 @HEAD 746d12e，'
                '3 项发现全落地=r3y 0046 v2 自测负向补强（report_findings 抽纯函数 '
                '_go_block_findings+run_self_test 合成错误顺序/正确/缺 bullet/丢坐标 4 负向'
                '+正确正对照）+登记脚本膨胀 ISSUE-P07-001 登记（OPEN：(a) R3Z 表驱动重钉'
                '已践行 (b) B26 引入 p07_register_common.py 公共模块）+VR VAL-P07-001..008 '
                '执行实测记录（r3z 写盘后顺序终门逐一复核）；R3Z 表驱动十载体重钉（0046 v2/'
                '0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/'
                '0036 v11，0034 冻结零触碰再审计）；B26 仍锁（待 R3Z 复审通过）')
R3Y_B25_NOTE = ('；⑨外审复审整改（S-20261204-034 R3Y 轮）：B25 外审有条件通过（GitHub 静态复审 @HEAD 2c771b4），'
                '主体一致项全部核实（9 函数 R06、mapping/进度 46/88、HttpCodeInt 双路 200 分化、real_org 键名、'
                'B26 未提前开批）；1 项伪源码顺序整改落地=FUNC-0xd1a8e0/0xd1aa60/0xd1aee0 三份 analysis.md '
                'v1→v2（c.Get 置于 ContextIsNil 闸之前与汇编顺序矛盾，已按汇编控制流重排为前置 if 块+勘误 bullet；'
                'metadata.json files.analysis.md 钉扎随动 v1→v2）；其余 6 份逐份实测正确零触碰；外审举例 '
                'FUNC-0xd1a520 实测顺序正确（L16 ContextIsNil < L19 Get），外审举例有误如实注明；保留事项沿用：'
                'go build 受 go.sum/DEP-082 阻塞 R07 属 P09、R3M/R3N 冻结链未解不宣称 full 全链、GitHub 静态审核'
                '未本地执行验证器')
B25_CLOSE_NOTE = ('；⑧B25 收口（S-20261201-033 R3X 交付轮）：9 函数 R01→R06_IMPLEMENTED（intid.go 46 函数=B22 3+'
                  'B23 9+B24 25+B25 9），46/88 三方如实调和（mapping summary implemented=46==module_tasks rec 46=='
                  '源码函数数 46）；独立对抗 review PASS 零 P1/P2（键常量 9/9 ELF dd 直读三方一致、asm 全量直读 '
                  '≥6 坐标/函数、HttpCodeInt 双 200 分化保真、real_org 键名独立取证）；审查 NOTE 随附（如实）：'
                  'P06-B15 冻结面 FUNC-0xd1a760 analysis.md 第二条 JZ 误标 @0xd1a7a7（asm 实测 @0xd1a7ac，语义'
                  '零影响），属冻结面 erratum 范畴待后续轮，不混入本批')

# the R3Y-era carrier desc tails (the pre-round state this round pins against)
R3X_PRE_TAIL = '；v2（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3W_PRE_TAIL = '；v3（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3V_PRE_TAIL = '；v4（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3U_PRE_TAIL = '；v5（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3T_PRE_TAIL = '；v6（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3S_PRE_TAIL = '；v7（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3R_PRE_TAIL = '；v8（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3P_PRE_TAIL = '；v9（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3O_PRE_TAIL = '；v10（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3M_PRE_TAIL = '；v6（P07-B25/S-20261201-033 B25 交付轮）：跨载体 self-test 状态耦合随动——load_mappings 接受 46 映射/summary 46+seen 集 51（历史 verify 引脚不触碰）；sha/size 随写入重算'
# this round's carrier desc tails (the R3Z-era writes)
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
# the r3y-round report-row suffixes (those rows stay v2, zero-touch this round)
D33x_V2_SUFFIX = ('；v2（P07-B25/S-20261204-034 复审整改）：伪源码块 c.Get/ContextIsNil 闸顺序按汇编控制流'
                  '重排（前置 if 块）+勘误 bullet；sha/size 随写入重算')
D33m_V2_SUFFIX = ('；v2（P07-B25/S-20261204-034 复审整改随动重钉）：files.analysis.md 钉扎随伪源码顺序勘误'
                  '盘面重算')

# the r3y-round checkpoint plan (the exact pre-round plan; a drift is a refusal)
# (R3Y_CK_NEXT_PLAN above)

# ---- session_history row texts ----
SH_ROW_GOAL = ("R3Z 外审二轮整改登记轮（P07-B25）：外审二轮 3 项发现全落地=r3y 0046 v2 自测负向补强+"
               "ISSUE-P07-001 登记（脚本膨胀表驱动收敛）+VR VAL-P07-001..008 执行实测记录+表驱动十载体"
               "重钉+036 v91")
SH_ROW_FIDS = ("零函数状态触碰（r3y 源码自测补强+登记面维护；R06 87 不变；FP/MT/MOD-006/intid 面"
               "零触碰）")
SH_ROW_WORK = ("p07_dirrect_r3z_register.py 生产（ART-P07-0047 自注册，快照 v91@3943 行 0 drift，锚点 {T}）；"
               "①r3y 0046 v1→v2（外审二轮发现①：report_findings 抽纯函数 _go_block_findings+run_self_test "
               "合成负向 4 用例+正确正对照——修复 v1 注释声称负向而代码仅正对照缺陷）；②ISSUE-P07-001 登记"
               "（外审二轮发现②：登记脚本膨胀与每轮全量重钉维护模式，OPEN，AUDIT_FINDING；(a) R3Z 表驱动重钉+"
               "共享 helper 已践行 (b) B26 引入 p07_register_common.py 公共模块）；③VR VAL-P07-001..008 执行"
               "实测（外审二轮发现③：r3y v2 self-test/refusal/verify+r3z self-test/生产/verify+裸验证器 3943 "
               "行 0 drift+gofmt 零输出；r3z 写盘后顺序终门逐项复核 rc+关键输出片段）；④表驱动十载体重钉"
               "（单表+通用确定性 patcher，needle 唯一/spent-missing 即 FATAL/REFUSAL 语义与历史一致）："
               "0046 v2+0045 v3+0044 v4+0043 v5+0042 v6+0041 v7+0040 v8+0039 v9+0038 v10+0036 v11 全迁 S-035 "
               "终态（每载体每 needle 逐一列明，逐载体验证区 grep 审计：FINAL_ROWS 3943+tail 0047+SH 116+"
               "036 v91+ck 指针 S-035+历史窗口前移+VAL 尾换 R3Z+IT 104 行 tail ISSUE-P07-001+r3x BT/PT "
               "endswith 随动）；0034 冻结 v6 零触碰再审计 hold；不新开载体外 issue；§12 扫描零命中；gofmt -l "
               "零输出；go build BLOCK（go.sum 未生成+DEP-082 内网模块，R07 属 P09——如实记录不虚报，测试未"
               "实际运行）")
SH_ROW_ARTS = ("ART-P07-0047（本脚本 REGISTRATION_SCRIPT）；ART-P07-0046 v2（r3y 自测补强）；"
               "ART-P07-0045 v3/ART-P07-0044 v4/ART-P07-0043 v5/ART-P07-0042 v6/ART-P07-0041 v7/"
               "ART-P07-0040 v8/ART-P07-0039 v9/ART-P07-0038 v10/ART-P07-0036 v11（九活载体重钉）；"
               "ART-P06-036 v91（快照重生成）；issue_tracker ISSUE-P07-001 新行；batch_tasks/project_tasks "
               "P07-B25 整改随注行；validation_results VAL-P07-001..008 八行")
SH_ROW_PLAN = ("待外审复审 R3Z（复审通过前不推进 B26——沿 B22/B23/B24/B25 约束先例）；通过后开 B26：int64 "
               "断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备="
               "intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 "
               "报告已恢复无需新分析，按 §8 模板成熟度自适应放量，批宽不写死数值），且 B26 开批轮须践行 "
               "ISSUE-P07-001 公共模块收敛（p07_register_common.py）；R07 编译验证属 P09（go.sum 留 P09 "
               "生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换"
               "待用户操作）")
SH_ROW_NOTES = ("外审二轮整改轮（函数状态零触碰）：表驱动 patcher 首轮践行（ISSUE-P07-001 (a)）；简报 "
                "FINAL_ROWS 3942→3944 与实测 3943 差一如实披露（0046 v2 原地 bump 不增行，仅 0047 自注册 "
                "+1）；VR 无登记行故无需 sha 随动 bump（简报「若有登记行」分支=无）；r3z 终门含 r3z 自身 "
                "--self-test 为第 0 步（较简报 6 步加 1，强化项如实披露）；锚点 {T}；36/036 v91")

SELF_DESC = ("P07-B25 B25 外审二轮整改自测补强登记脚本（函数状态零触碰，表驱动首轮践行）：①r3y 0046 v1→v2 "
             "登记（盘面 v2 已先行改写：report_findings 抽纯函数 _go_block_findings+run_self_test 合成负向 "
             "4 用例——错误顺序块（Get 前置+旧注释形闸行）断言 findings 非空且含顺序违规+正确块断言空+缺勘误 "
             "bullet+丢坐标——修复 v1 自测注释声称负向而代码仅正对照缺陷，外审二轮发现①）；②ISSUE-P07-001 "
             "登记（外审二轮发现②：登记脚本膨胀与每轮全量重钉维护模式，OPEN，AUDIT_FINDING，IT 103→104 行；"
             "(a) 自 R3Z 起新轮脚本表驱动重钉+共享 helper——本轮已践行：单表 [(carrier_path, [(old_needle, "
             "new_literal), ...]), ...]+通用确定性 patcher（needle 唯一/spent-missing 即 FATAL/REFUSAL 语义"
             "与历史一致），每载体每 needle 逐一列明；(b) B26 开批轮引入 p07_register_common.py 公共模块）"
             "③VR VAL-P07-001..008 执行实测记录（外审二轮发现③）+VAL-P06-002 跟随 v91+写盘后顺序终门"
             "（r3z self-test→r3y v2 self-test→r3y v2 refusal→r3y v2 verify→r3z verify→裸验证器→gofmt，"
             "严禁并发，rc 或输出与 VR 不符即 FATAL 回滚）；④表驱动十载体重钉：0046 v2+0045 v3+0044 v4+"
             "0043 v5+0042 v6+0041 v7+0040 v8+0039 v9+0038 v10+0036 v11 全迁 S-035 终态——FINAL_ROWS 3943/tail "
             "0047/SH 116/036 v91/ck 指针 S-035/历史窗口前移/VAL 尾换 R3Z/IT 104 行+r3x BT-PT endswith 随动"
             "+0034 冻结零触碰再审计；深度开关语义不变（AGENTS §12.1：shallow 默认不向下 spawn，full 递归 "
             "(R3X,R3W)，full 下探仍触及冻结陈旧 R3N 链——既定披露非全链 PASS）；⑤核验面：gofmt -l 零输出+"
             "裸验证器全表 0 drift+§12 扫描本轮新改面零命中；go build BLOCK（go.sum 未生成+DEP-082 内网模块，"
             "R07 编译验证属 P09——既有事项，不虚报编译过，测试未实际运行）。零触碰：6 份正确报告+3 份整改报告"
             "与 metadata+9 份 pseudocode+asm/evidence/log.go/MOD-008.json/intid.go/intid_test.go/MOD-006.json/"
             "FP/MT/EVREG/十三份 B21 交付物/冻结面 0014-0016/0034 载体源码/R3N 及更早载体源码/UNTOUCHED 行"
             "（0017..0029+0035）/44 份 R3R 期报告行/go.mod/AGENTS.md/p03+p05 验证器/session_history 已提交行/"
             "census；事务载体=一次性守卫（registry 行存在性判据）+严格前置状态断言+BaseException 字节回滚+"
             "零触碰断言；自带 --self-test/--verify/--test-refusal；简报 FINAL_ROWS 3942→3944 与实测 3943 "
             "差一如实披露（0046 v2 原地 bump 不增行）；VR 无登记行（简报「若有登记行」分支=无）；终门第 0 步 "
             "含 r3z 自身 --self-test（较简报 6 步加 1，强化项）")

# ---- the ISSUE-P07-001 row (17 cols) ----
IT_NEW_ROW = [
    "ISSUE-P07-001",
    "AUDIT_FINDING",
    "登记脚本膨胀与每轮全量重钉维护模式（外审二轮发现②）",
    ("外审二轮（对象 746d12e/R3Y，S-20261204-034 产物）有条件通过三项发现之二：登记脚本逐轮整段复制扩展"
     "（r3y 约 3000 行，9 载体逐一手写 patcher 与 r3x 大量重复），每轮全量级联重钉的维护成本随轮数线性增长、"
     "needle 误碰风险累积。R3Z 轮（S-20261204-035）已践行 proposed_solution (a)；(b) 留待 B26 开批轮。"
     "issue_type 沿用 IT 既有词汇 AUDIT_FINDING（外审发现类，22 例先例）"),
    "",  # related_function_ids
    "MOD-006",
    "P2_MEDIUM",
    "LOW",
    "OPEN",
    "S-20261204-035",
    "",  # blocker
    ("(a) 自 R3Z 起新轮登记脚本改用表驱动重钉+共享 helper：单表 [(carrier_path, [(old_needle, new_literal),"
     " ...]), ...]+一个通用确定性 patcher（needle 唯一、spent/missing 即 FATAL、REFUSAL 语义与历史一致），"
     "停止整段复制历史 patcher（R3Z 已践行）；(b) B26 开批轮引入公共模块 automation/scripts/"
     "p07_register_common.py（登记行 bump/needle 审计/状态面更新统一入口），历史冻结载体源码不再改写，"
     "新轮只增量引用"),
    "",  # resolution
    "ART-P07-0047",
    "",  # created_at (bound at write time)
    "",  # updated_at (bound at write time)
    "",  # closed_at
]

# ---- the VR rows this round appends (16-col shapes; ids VAL-P07-001..008) ----
VR_ENV = ("linux/python3 -I；预演副本逐字节实测+真仓收口复跑比对确认"
          )
VR_ROWS_SPEC = (
    ("VAL-P07-001", "r3y v2 --self-test（自测负向补强后）",
     "rc=0；输出含 SELF-TEST PASS 且含合成负向用例覆盖描述",
     "rc=0；SELF-TEST PASS 行含 _go_block_findings synthetic negative blocks "
     "(wrong order + old comment-form gate / correct / missing erratum bullet / lost coordinate)",
     "SELF-TEST PASS"),
    ("VAL-P07-002", "r3y v2 --test-refusal",
     "rc=0；注入预登记 self row/预置 CK 段/预置 MF 段均 ONE-SHOT GUARD 拒绝且盘面零字节",
     "rc=0；REFUSAL-TEST PASS；三注入全拒、盘面零字节",
     "REFUSAL-TEST PASS"),
    ("VAL-P07-003", "r3y v2 --verify（TPG_VERIFY_DEPTH=shallow）",
     "rc=0；R3Y VERIFY PASS（终态钉扎至 R3Z）",
     "rc=0；R3Y VERIFY PASS 行在输出中",
     "R3Y VERIFY PASS"),
    ("VAL-P07-004", "r3z --self-test（表驱动自检）",
     "rc=0；SELF-TEST PASS（含表驱动 patcher once+spent-refusal+AST 检查）",
     "rc=0；SELF-TEST PASS 行在输出中",
     "SELF-TEST PASS"),
    ("VAL-P07-005", "r3z 生产（含包络门禁+写盘后顺序终门）",
     "rc=0；OK P07-B25 round-2 rework written",
     "rc=0；OK P07-B25 round-2 rework written 行在输出中",
     "OK P07-B25 round-2 rework written"),
    ("VAL-P07-006", "r3z --verify（TPG_VERIFY_DEPTH=shallow）",
     "rc=0；R3Z VERIFY PASS",
     "rc=0；R3Z VERIFY PASS 行在输出中",
     "R3Z VERIFY PASS"),
    ("VAL-P07-007", "裸验证器 p06_validate_registry.py",
     "rc=0；PASS 3943 rows 0 drift",
     "rc=0；快照 3943 行 PASS 0 drift",
     ""),
    ("VAL-P07-008", "gofmt -l reconstruction/app",
     "rc=0；空输出",
     "rc=0；空输出",
     ""),
)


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


def scan_new_files(tag, extra_files=()):
    """AGENTS sec.12 guard over this round's changed face + this script."""
    files = [os.path.abspath(__file__)] + [f"{ROOT}/{x}" for x in extra_files]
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


def apply_patches(src, patches, tag):
    """THE generic deterministic patcher (finding 2, solution (a)): each
    needle must occur EXACTLY ONCE in the current text; spent (0) or
    ambiguous (>=2) -> PATCHER REFUSAL — the refusal semantics identical to
    the historical _sub1. Sequential application; the caller dry-runs each
    table twice (once -> changed, twice -> REFUSAL)."""
    out = src
    for i, (old, new) in enumerate(patches):
        n = out.count(old)
        if n != 1:
            sys.exit(f"PATCHER REFUSAL: {tag}[{i}]: needle occurs {n} times "
                     f"(expected exactly 1): {old[:90]!r}")
        out = out.replace(old, new, 1)
    return out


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


# --------------------------- the carrier re-pin table -------------------------

# AUTO-GENERATED by /tmp/r3z_audit/gen_table.py — reviewed diffs in /tmp/r3z_audit/diff_*.txt
PATCH_TABLE = [
    ('automation/scripts/p07_dirrect_r3y_register.py', [
        ('\nSNAP_VER_NEW = "90"\n',
         '\nSNAP_VER_NEW = "91"\n'),
        ("\nFINAL_ROWS = 3942      # 3941 + 1 (this script's self row; the rework/carrier rows re-pinned in place)\n",
         '\nFINAL_ROWS = 3943      # 3942 + 1 (the R3Z self row; the r3y-v2/0046 row and carrier rows re-pinned in place)\n'),
        ("\nSH_ROWS_FINAL = 115    # 114 + this round's session row\n",
         "\nSH_ROWS_FINAL = 116    # 115 + this round's session row\n"),
        ('\nIT_ROWS = 103\n',
         '\nIT_ROWS = 104\n'),
        ('CK_R3Y_PREFIX = " P07-B25 B25 外审复审整改轮（S-20261204-034"\n',
         'CK_R3Y_PREFIX = " P07-B25 B25 外审复审整改轮（S-20261204-034"\n\n# ---- R3Z (the P07-B25 round-2 rework: self-test negatives + the\n# table-driven re-pin) constants, added by the R3Z round ----\nDIRRECT_R3Z_SESSION = "S-20261204-035"\nR3Z_ANCHOR = "2026-12-04T00:00:00Z"  # the R3Z production anchor (pre-committed; == the R3Y anchor value)\nR3Z_VAL002_FOLLOW = \'；executed_at 跟随 v91 快照（P07-B25 外审二轮整改自测补强登记）\'\nSNAP91_DESC = \'VAL-P06-002 验证记录（v91：P07-B25 外审二轮整改自测补强登记（r3y 0046 v1→v2 run_self_test 补合成负向用例（错误顺序/正确块/缺勘误 bullet/丢坐标）+report_findings 抽纯函数 _go_block_findings+IT 新增 ISSUE-P07-001（登记脚本膨胀表驱动收敛，OPEN）+VR 新增 VAL-P07-001..008 执行实测记录+BT/PT B25 行整改随注+十活载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）+0047 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）\'\nR3Z_CK_NEXT_PLAN = \'R3Z 外审二轮整改登记轮完成（P07-B25，S-20261204-035）：外审二轮有条件通过 @HEAD 746d12e 三项发现全落地。①r3y 0046 v1→v2 自测负向补强：report_findings 每文件 go 块检查抽纯函数 _go_block_findings（盘面行为不变），run_self_test 补真实负向用例 4 条（合成错误顺序块（Get 前置+旧注释形闸行）断言 findings 非空且含顺序违规、合成正确块断言空、缺勘误 bullet、丢坐标）——修复 v1 自测注释声称负向而代码仅正对照的缺陷（外审二轮发现①）。②登记脚本膨胀 ISSUE-P07-001 登记（OPEN，AUDIT_FINDING）：R3Z 已践行 (a) 表驱动重钉+共享 helper（单表+通用确定性 patcher，needle 唯一/spent-missing 即 FATAL）；(b) B26 开批轮引入 automation/scripts/p07_register_common.py 公共模块（登记行 bump/needle 审计/状态面更新统一入口），历史冻结载体源码不再改写。③VR 执行实测记录 VAL-P07-001..008：r3y v2 self-test/refusal/verify+r3z self-test/生产/verify+裸验证器（3943 行 PASS 0 drift）+gofmt 零输出，r3z 写盘后顺序终门逐项复核 rc 与关键输出片段（预演副本逐字节实测，真仓收口复跑比对确认）。下一步：待外审复审 R3Z（复审通过前不推进 B26——沿 B22/B23/B24/B25 约束先例）；通过后开 B26：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值），且 B26 开批轮须践行 ISSUE-P07-001 公共模块收敛；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）\'\nMF_R3Z_PREFIX = \' P07-B25 B25 external-review round-2 rework: the r3y v2 self-test negatives + the table-driven ten-carrier re-pin (S-20261204-035\'\nCK_R3Z_PREFIX = \' P07-B25 B25 外审二轮整改自测补强轮（S-20261204-035\'\nR3Z_B25_NOTE = \'；⑩外审二轮整改（S-20261204-035 R3Z 轮）：外审二轮有条件通过 @HEAD 746d12e，3 项发现全落地=r3y 0046 v2 自测负向补强（report_findings 抽纯函数 _go_block_findings+run_self_test 合成错误顺序/正确/缺 bullet/丢坐标 4 负向+正确正对照）+登记脚本膨胀 ISSUE-P07-001 登记（OPEN：(a) R3Z 表驱动重钉已践行 (b) B26 引入 p07_register_common.py 公共模块）+VR VAL-P07-001..008 执行实测记录（r3z 写盘后顺序终门逐一复核）；R3Z 表驱动十载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）；B26 仍锁（待 R3Z 复审通过）\'\nR3Y_V2_SUFFIX = \'；v2（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：run_self_test 补真实负向用例+report_findings 抽纯函数+终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3X_V3_SUFFIX = \'；v3（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3W_V4_SUFFIX = \'；v4（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3V_V5_SUFFIX = \'；v5（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3U_V6_SUFFIX = \'；v6（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3T_V7_SUFFIX = \'；v7（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3S_V8_SUFFIX = \'；v8（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3R_V9_SUFFIX = \'；v9（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3P_V10_SUFFIX = \'；v10（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3O_V11_SUFFIX = \'；v11（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\n'),
        ('    if self_row is None or self_row[10] != "1" or self_row[12] != SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} "\n                 "reg==disk state")\n',
         '    if self_row is None or self_row[10] != "2" or self_row[12] != DIRRECT_R3Z_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3Y_V2_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3Z_SESSION} "\n                 "reg==disk state")\n'),
        ('        if r is None or r[10] != want_v or r[12] != SESSION \\\n',
         '        if r is None or r[10] != want_v or r[12] != DIRRECT_R3Z_SESSION \\\n'),
        ('            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {SESSION} "\n                     "reg==disk state (the R3Y re-pin)")\n',
         '            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3Z_SESSION} "\n                     "reg==disk state (the R3Z re-pin)")\n'),
        ('    # the re-pinned sources carry the R3Y constants\n    for path in (R3X_SCRIPT, R3W_SCRIPT, R3V_SCRIPT, R3U_SCRIPT, R3T_SCRIPT,\n                 R3S_SCRIPT, R3R_SCRIPT, R3P_SCRIPT, R3O_SCRIPT):\n        if "DIRRECT_R3Y_SESSION" not in open(f"{ROOT}/{path}",\n                                             encoding="utf-8").read():\n            sys.exit(f"VERIFY FAIL: {path} does not carry the R3Y constants")\n',
         '    # the re-pinned sources carry the R3Z constants\n    for path in (R3X_SCRIPT, R3W_SCRIPT, R3V_SCRIPT, R3U_SCRIPT, R3T_SCRIPT,\n                 R3S_SCRIPT, R3R_SCRIPT, R3P_SCRIPT, R3O_SCRIPT):\n        if "DIRRECT_R3Z_SESSION" not in open(f"{ROOT}/{path}",\n                                             encoding="utf-8").read():\n            sys.exit(f"VERIFY FAIL: {path} does not carry the R3Z constants")\n'),
        ('    if CK_R3Y_PREFIX not in ck.get("notes", "") \\\n            or CK_R3X_PREFIX not in ck.get("notes", "") \\\n            or CK_R3W_PREFIX not in ck.get("notes", ""):\n',
         '    if CK_R3Z_PREFIX not in ck.get("notes", "") \\\n            or CK_R3Y_PREFIX not in ck.get("notes", "") \\\n            or CK_R3X_PREFIX not in ck.get("notes", ""):\n'),
        ('            or MF_R3Y_PREFIX not in mf.get("notes", "") \\\n',
         '            or MF_R3Z_PREFIX not in mf.get("notes", "") \\\n'),
        ('            or not _v2[0][15].endswith(R3Y_VAL002_FOLLOW) \\\n            or R3X_VAL002_FOLLOW not in _v2[0][15]:\n',
         '            or not _v2[0][15].endswith(R3Z_VAL002_FOLLOW) \\\n            or R3Y_VAL002_FOLLOW not in _v2[0][15]:\n'),
        ('        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v90 follow state")\n',
         '        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v91 follow state")\n'),
        ('    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP90_DESC:\n',
         '    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP91_DESC:\n'),
        ('    if ck.get("last_session_id") != SESSION or not sh or not sh[-1] \\\n',
         '    if ck.get("last_session_id") != DIRRECT_R3Z_SESSION or not sh or not sh[-1] \\\n'),
        ('            or sh[-1][0] != SESSION:\n',
         '            or sh[-1][0] != DIRRECT_R3Z_SESSION:\n'),
        ('    if ck.get("next_session_plan") != R3Y_CK_NEXT_PLAN:\n',
         '    if ck.get("next_session_plan") != R3Z_CK_NEXT_PLAN:\n'),
        ('                 "P07-B25 (the R3X delivery flip, kept by the R3Y rework)")\n',
         '                 "P07-B25 (the R3X delivery flip, kept by the R3Y/R3Z reworks)")\n'),
        ('            or it[-1][0] != "ISSUE-P06-061" \\\n',
         '            or it[-1][0] != "ISSUE-P07-001" \\\n'),
        ('        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")\n',
         '        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")\n    s35 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3Z_SESSION]\n    if len(s35) != 1 or s35[0][4] != TASK \\\n            or s35[0][3] != "P07" or s35[0][1] != "2026-12-04" \\\n            or s35[0][8] != "0":\n        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Z_SESSION} session row missing/drifted")\n'),
        ('            or B25_CLOSE_NOTE not in bt[-1][15] \\\n',
         '            or R3Y_B25_NOTE not in bt[-1][15] \\\n'),
        ('            or not bt[-1][15].endswith(R3Y_B25_NOTE) \\\n',
         '            or not bt[-1][15].endswith(R3Z_B25_NOTE) \\\n'),
        ('            or B25_CLOSE_NOTE not in pt[-1][14] \\\n',
         '            or R3Y_B25_NOTE not in pt[-1][14] \\\n'),
        ('            or not pt[-1][14].endswith(R3Y_B25_NOTE) \\\n',
         '            or not pt[-1][14].endswith(R3Z_B25_NOTE) \\\n'),
        ('    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != SELF_ART:\n        sys.exit(f"VERIFY FAIL: registry not at the R3Y terminal state "\n                 f"(rows={len(ar) - 1}, tail="\n                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / {SELF_ART})")\n',
         '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0047":\n        sys.exit(f"VERIFY FAIL: registry not at the R3Z terminal state "\n                 f"(rows={len(ar) - 1}, tail="\n                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / \\"ART-P07-0047\\")")\n'),
        ('def self_suffix_for(aid):\n    """The R3Y suffix for each bumped carrier row."""\n    return {R3X_SELF_ART: R3X_V2_SUFFIX,\n            R3W_SELF_ART: R3W_V3_SUFFIX,\n            R3V_SELF_ART: R3V_V4_SUFFIX,\n            R3U_SELF_ART: R3U_V5_SUFFIX,\n            R3T_SELF_ART: R3T_V6_SUFFIX,\n            R3S_SELF_ART: R3S_V7_SUFFIX,\n            R3R_SELF_ART: R3R_V8_SUFFIX,\n            R3P_SELF_ART: R3P_V9_SUFFIX,\n            R3O_SELF_ART: R3O_V10_SUFFIX}[aid]',
         'def self_suffix_for(aid):\n    """The R3Z suffix for each bumped carrier row."""\n    return {R3X_SELF_ART: R3X_V3_SUFFIX,\n            R3W_SELF_ART: R3W_V4_SUFFIX,\n            R3V_SELF_ART: R3V_V5_SUFFIX,\n            R3U_SELF_ART: R3U_V6_SUFFIX,\n            R3T_SELF_ART: R3T_V7_SUFFIX,\n            R3S_SELF_ART: R3S_V8_SUFFIX,\n            R3R_SELF_ART: R3R_V9_SUFFIX,\n            R3P_SELF_ART: R3P_V10_SUFFIX,\n            R3O_SELF_ART: R3O_V11_SUFFIX}[aid]'),
        ('\nCARRIERS = (\n    (R3X_SELF_ART, R3X_SCRIPT, None, "1"),\n    (R3W_SELF_ART, R3W_SCRIPT, R3W_PRE_TAIL, "2"),\n    (R3V_SELF_ART, R3V_SCRIPT, R3V_PRE_TAIL, "3"),\n    (R3U_SELF_ART, R3U_SCRIPT, R3U_PRE_TAIL, "4"),\n    (R3T_SELF_ART, R3T_SCRIPT, R3T_PRE_TAIL, "5"),\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_PRE_TAIL, "6"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_PRE_TAIL, "7"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_PRE_TAIL, "8"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_PRE_TAIL, "9"),\n)\n',
         '\nCARRIERS = (\n    (R3X_SELF_ART, R3X_SCRIPT, None, "2"),\n    (R3W_SELF_ART, R3W_SCRIPT, R3W_PRE_TAIL, "3"),\n    (R3V_SELF_ART, R3V_SCRIPT, R3V_PRE_TAIL, "4"),\n    (R3U_SELF_ART, R3U_SCRIPT, R3U_PRE_TAIL, "5"),\n    (R3T_SELF_ART, R3T_SCRIPT, R3T_PRE_TAIL, "6"),\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_PRE_TAIL, "7"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_PRE_TAIL, "8"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_PRE_TAIL, "9"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_PRE_TAIL, "10"),\n)\n'),
        ('    print(f"R3Y VERIFY PASS: the B25 external-review rework registered — the "\n          f"3 report analysis.md re-sequenced to the asm control flow "\n          f"(FUNC-0xd1a8e0/0xd1aa60/0xd1aee0: the front ContextIsNil if-gate "\n          f"first, the coordinate comments preserved verbatim, the erratum "\n          f"bullets appended; ART-P06-2330/2340/2370 v1 -> v2) + the 3 "\n          f"metadata.json files.analysis.md follow-pins (ART-P06-2331/2341/"\n          f"2371 v1 -> v2, the R3R pairing precedent; the brief\'s grep missed "\n          f"the metadata-embedded hash faces — disclosed); the review "\n          f"exemplar FUNC-0xd1a520 measured correct (L16 ContextIsNil < L19 "\n          f"Get — the exemplar itself was wrong, recorded as-is); the 6 "\n          f"correct reports + 9 pseudocode + asm/evidence reg==disk "\n          f"zero-touch; the BT/PT B25 rows carry the appended rework note "\n          f"(status/actual/completed_at untouched); the 9 functions stay R06 "\n          f"(FP ART-P02-002 v31 zero-touch; MT MOD-006 rec 46); the nine "\n          f"carriers re-pinned (0045 v2 / 0044 v3 / 0043 v4 / 0042 v5 / "\n          f"0041 v6 / 0040 v7 / 0039 v8 / 0038 v9 / 0036 v10 — the R3Y "\n          f"cascade; 0034 frozen zero-touch audited, all holds; every VERIFY "\n          f"FAIL assertion + PASS literal audited); the self row "\n          f"ART-P07-0046 (v1, reg==disk); registry {FINAL_ROWS} rows tail "\n          f"\\"{SELF_ART}\\"; 036 v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 "\n          f"drift); checkpoint pointer {SESSION} == the session_history tail "\n          f"({SH_ROWS_FINAL} rows, last_completed_task_id kept P07-B25); "\n          f"R3N and earlier carriers byte-untouched; the depth-switch "\n          f"semantics unchanged (shallow: this verify spawns nothing below; "\n          f"full: the R3X+R3W 2-tuple; full below still descends into the "\n          f"frozen-stale R3N chain — disclosed, NOT a full-chain PASS); "\n          f"gofmt -l zero output; the tests NOT claimed to have run (compile "\n          f"R07/P09, go build BLOCKED — go.sum + DEP-082, recorded not "\n          f"claimed); bare validator 0 drift against {ROOT}")',
         '    print(f"R3Y VERIFY PASS: the B25 external-review rework registered — the "\n          f"3 report analysis.md re-sequenced to the asm control flow "\n          f"(FUNC-0xd1a8e0/0xd1aa60/0xd1aee0: the front ContextIsNil if-gate "\n          f"first, the coordinate comments preserved verbatim, the erratum "\n          f"bullets appended; ART-P06-2330/2340/2370 v1 -> v2) + the 3 "\n          f"metadata.json files.analysis.md follow-pins (ART-P06-2331/2341/"\n          f"2371 v1 -> v2, the R3R pairing precedent; the brief\'s grep missed "\n          f"the metadata-embedded hash faces — disclosed); the review "\n          f"exemplar FUNC-0xd1a520 measured correct (L16 ContextIsNil < L19 "\n          f"Get — the exemplar itself was wrong, recorded as-is); the 6 "\n          f"correct reports + 9 pseudocode + asm/evidence reg==disk "\n          f"zero-touch; the BT/PT B25 rows carry the appended rework note "\n          f"(status/actual/completed_at untouched); the 9 functions stay R06 "\n          f"(FP ART-P02-002 v31 zero-touch; MT MOD-006 rec 46); the ten "\n          f"carriers re-pinned by R3Z\'s shared table-driven patcher "\n          f"(0046 v2 / 0045 v3 / 0044 v4 / 0043 v5 / "\n          f"0042 v6 / 0041 v7 / 0040 v8 / 0039 v9 / 0038 v10 / "\n          f"0036 v11 — the R3Z cascade; 0034 frozen zero-touch audited, "\n          f"all holds; every VERIFY "\n          f"FAIL assertion + PASS literal audited); the self row "\n          f"ART-P07-0047 (v1, reg==disk); registry {FINAL_ROWS} rows tail "\n          f"\\"ART-P07-0047\\"; 036 v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 "\n          f"drift); checkpoint pointer {DIRRECT_R3Z_SESSION} == the session_history tail "\n          f"({SH_ROWS_FINAL} rows, last_completed_task_id kept P07-B25); "\n          f"R3N and earlier carriers byte-untouched; the depth-switch "\n          f"semantics unchanged (shallow: this verify spawns nothing below; "\n          f"full: the R3X+R3W 2-tuple; full below still descends into the "\n          f"frozen-stale R3N chain — disclosed, NOT a full-chain PASS); "\n          f"gofmt -l zero output; the tests NOT claimed to have run (compile "\n          f"R07/P09, go build BLOCKED — go.sum + DEP-082, recorded not "\n          f"claimed); bare validator 0 drift against {ROOT}")'),
    ]),
    ('automation/scripts/p07_dirrect_r3x_register.py', [
        ('\nSNAP_VER_NEW = "90"\n',
         '\nSNAP_VER_NEW = "91"\n'),
        ('\nFINAL_ROWS = 3942      # 3941 + 1 (the R3Y self row; the rework/carrier rows re-pinned in place)\n',
         '\nFINAL_ROWS = 3943      # 3942 + 1 (the R3Z self row; the r3y-v2/0046 row and carrier rows re-pinned in place)\n'),
        ("\nSH_ROWS_FINAL = 115    # 114 + this round's session row\n",
         "\nSH_ROWS_FINAL = 116    # 115 + this round's session row\n"),
        ('\nIT_ROWS = 103\n',
         '\nIT_ROWS = 104\n'),
        ('CK_R3Y_PREFIX = " P07-B25 B25 外审复审整改轮（S-20261204-034"\n',
         'CK_R3Y_PREFIX = " P07-B25 B25 外审复审整改轮（S-20261204-034"\n\n# ---- R3Z (the P07-B25 round-2 rework: self-test negatives + the\n# table-driven re-pin) constants, added by the R3Z round ----\nDIRRECT_R3Z_SESSION = "S-20261204-035"\nR3Z_ANCHOR = "2026-12-04T00:00:00Z"  # the R3Z production anchor (pre-committed; == the R3Y anchor value)\nR3Z_VAL002_FOLLOW = \'；executed_at 跟随 v91 快照（P07-B25 外审二轮整改自测补强登记）\'\nSNAP91_DESC = \'VAL-P06-002 验证记录（v91：P07-B25 外审二轮整改自测补强登记（r3y 0046 v1→v2 run_self_test 补合成负向用例（错误顺序/正确块/缺勘误 bullet/丢坐标）+report_findings 抽纯函数 _go_block_findings+IT 新增 ISSUE-P07-001（登记脚本膨胀表驱动收敛，OPEN）+VR 新增 VAL-P07-001..008 执行实测记录+BT/PT B25 行整改随注+十活载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）+0047 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）\'\nR3Z_CK_NEXT_PLAN = \'R3Z 外审二轮整改登记轮完成（P07-B25，S-20261204-035）：外审二轮有条件通过 @HEAD 746d12e 三项发现全落地。①r3y 0046 v1→v2 自测负向补强：report_findings 每文件 go 块检查抽纯函数 _go_block_findings（盘面行为不变），run_self_test 补真实负向用例 4 条（合成错误顺序块（Get 前置+旧注释形闸行）断言 findings 非空且含顺序违规、合成正确块断言空、缺勘误 bullet、丢坐标）——修复 v1 自测注释声称负向而代码仅正对照的缺陷（外审二轮发现①）。②登记脚本膨胀 ISSUE-P07-001 登记（OPEN，AUDIT_FINDING）：R3Z 已践行 (a) 表驱动重钉+共享 helper（单表+通用确定性 patcher，needle 唯一/spent-missing 即 FATAL）；(b) B26 开批轮引入 automation/scripts/p07_register_common.py 公共模块（登记行 bump/needle 审计/状态面更新统一入口），历史冻结载体源码不再改写。③VR 执行实测记录 VAL-P07-001..008：r3y v2 self-test/refusal/verify+r3z self-test/生产/verify+裸验证器（3943 行 PASS 0 drift）+gofmt 零输出，r3z 写盘后顺序终门逐项复核 rc 与关键输出片段（预演副本逐字节实测，真仓收口复跑比对确认）。下一步：待外审复审 R3Z（复审通过前不推进 B26——沿 B22/B23/B24/B25 约束先例）；通过后开 B26：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值），且 B26 开批轮须践行 ISSUE-P07-001 公共模块收敛；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）\'\nMF_R3Z_PREFIX = \' P07-B25 B25 external-review round-2 rework: the r3y v2 self-test negatives + the table-driven ten-carrier re-pin (S-20261204-035\'\nCK_R3Z_PREFIX = \' P07-B25 B25 外审二轮整改自测补强轮（S-20261204-035\'\nR3Z_B25_NOTE = \'；⑩外审二轮整改（S-20261204-035 R3Z 轮）：外审二轮有条件通过 @HEAD 746d12e，3 项发现全落地=r3y 0046 v2 自测负向补强（report_findings 抽纯函数 _go_block_findings+run_self_test 合成错误顺序/正确/缺 bullet/丢坐标 4 负向+正确正对照）+登记脚本膨胀 ISSUE-P07-001 登记（OPEN：(a) R3Z 表驱动重钉已践行 (b) B26 引入 p07_register_common.py 公共模块）+VR VAL-P07-001..008 执行实测记录（r3z 写盘后顺序终门逐一复核）；R3Z 表驱动十载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）；B26 仍锁（待 R3Z 复审通过）\'\nR3Y_V2_SUFFIX = \'；v2（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：run_self_test 补真实负向用例+report_findings 抽纯函数+终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3X_V3_SUFFIX = \'；v3（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3W_V4_SUFFIX = \'；v4（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3V_V5_SUFFIX = \'；v5（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3U_V6_SUFFIX = \'；v6（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3T_V7_SUFFIX = \'；v7（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3S_V8_SUFFIX = \'；v8（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3R_V9_SUFFIX = \'；v9（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3P_V10_SUFFIX = \'；v10（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3O_V11_SUFFIX = \'；v11（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\n'),
        ('    if self_row is None or self_row[10] != "2" or self_row[12] != DIRRECT_R3Y_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3X_V2_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3Y_SESSION} "\n                 "reg==disk state (the R3Y re-pin)")\n',
         '    if self_row is None or self_row[10] != "3" or self_row[12] != DIRRECT_R3Z_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3X_V3_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R3Z_SESSION} "\n                 "reg==disk state (the R3Z re-pin)")\n'),
        ('        if r is None or r[10] != want_v or r[12] != DIRRECT_R3Y_SESSION \\\n',
         '        if r is None or r[10] != want_v or r[12] != DIRRECT_R3Z_SESSION \\\n'),
        ('            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3Y_SESSION} "\n                     "reg==disk state (the R3Y re-pin)")\n',
         '            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3Z_SESSION} "\n                     "reg==disk state (the R3Z re-pin)")\n'),
        ('    # the re-pinned sources carry the R3Y constants\n    for path in (R3W_SCRIPT, R3V_SCRIPT, R3U_SCRIPT, R3T_SCRIPT, R3S_SCRIPT,\n                 R3R_SCRIPT, R3P_SCRIPT, R3O_SCRIPT):\n        if "DIRRECT_R3Y_SESSION" not in open(f"{ROOT}/{path}",\n                                             encoding="utf-8").read():\n            sys.exit(f"VERIFY FAIL: {path} does not carry the R3Y constants")\n',
         '    # the re-pinned sources carry the R3Z constants\n    for path in (R3W_SCRIPT, R3V_SCRIPT, R3U_SCRIPT, R3T_SCRIPT, R3S_SCRIPT,\n                 R3R_SCRIPT, R3P_SCRIPT, R3O_SCRIPT):\n        if "DIRRECT_R3Z_SESSION" not in open(f"{ROOT}/{path}",\n                                             encoding="utf-8").read():\n            sys.exit(f"VERIFY FAIL: {path} does not carry the R3Z constants")\n'),
        ('    if CK_R3Y_PREFIX not in ck.get("notes", "") \\\n            or CK_R3X_PREFIX not in ck.get("notes", "") \\\n            or CK_R3W_PREFIX not in ck.get("notes", ""):\n',
         '    if CK_R3Z_PREFIX not in ck.get("notes", "") \\\n            or CK_R3Y_PREFIX not in ck.get("notes", "") \\\n            or CK_R3X_PREFIX not in ck.get("notes", ""):\n'),
        ('            or MF_R3Y_PREFIX not in mf.get("notes", "") \\\n',
         '            or MF_R3Z_PREFIX not in mf.get("notes", "") \\\n'),
        ('            or not _v2[0][15].endswith(R3Y_VAL002_FOLLOW) \\\n            or R3X_VAL002_FOLLOW not in _v2[0][15]:\n',
         '            or not _v2[0][15].endswith(R3Z_VAL002_FOLLOW) \\\n            or R3Y_VAL002_FOLLOW not in _v2[0][15]:\n'),
        ('        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v90 follow state")\n',
         '        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v91 follow state")\n'),
        ('    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP90_DESC:\n',
         '    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP91_DESC:\n'),
        ('    if ck.get("last_session_id") != DIRRECT_R3Y_SESSION or not sh or not sh[-1] \\\n',
         '    if ck.get("last_session_id") != DIRRECT_R3Z_SESSION or not sh or not sh[-1] \\\n'),
        ('            or sh[-1][0] != DIRRECT_R3Y_SESSION:\n',
         '            or sh[-1][0] != DIRRECT_R3Z_SESSION:\n'),
        ('    if ck.get("next_session_plan") != R3Y_CK_NEXT_PLAN:\n',
         '    if ck.get("next_session_plan") != R3Z_CK_NEXT_PLAN:\n'),
        ('                 "P07-B25 (the R3X delivery flip, kept by the R3Y rework)")\n',
         '                 "P07-B25 (the R3X delivery flip, kept by the R3Y/R3Z reworks)")\n'),
        ('            or it[-1][0] != "ISSUE-P06-061" \\\n',
         '            or it[-1][0] != "ISSUE-P07-001" \\\n'),
        ('        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")\n',
         '        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")\n    s35 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3Z_SESSION]\n    if len(s35) != 1 or s35[0][4] != "P07-B25" \\\n            or s35[0][3] != "P07" or s35[0][1] != "2026-12-04" \\\n            or s35[0][8] != "0":\n        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Z_SESSION} session row missing/drifted")\n'),
        ('            or B25_CLOSE_NOTE not in bt[-1][15] \\\n',
         '            or R3Y_B25_NOTE not in bt[-1][15] \\\n'),
        ('            or not bt[-1][15].endswith(R3Y_B25_NOTE) \\\n',
         '            or not bt[-1][15].endswith(R3Z_B25_NOTE) \\\n'),
        ('            or B25_CLOSE_NOTE not in pt[-1][14] \\\n',
         '            or R3Y_B25_NOTE not in pt[-1][14] \\\n'),
        ('            or not pt[-1][14].endswith(R3Y_B25_NOTE) \\\n',
         '            or not pt[-1][14].endswith(R3Z_B25_NOTE) \\\n'),
        ('    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0046":\n        sys.exit(f"VERIFY FAIL: registry not at the R3Y terminal state (the R3Y re-pin target) "\n                 f"(rows={len(ar) - 1}, tail="\n                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / \\"ART-P07-0046\\")")\n',
         '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0047":\n        sys.exit(f"VERIFY FAIL: registry not at the R3Z terminal state (the R3Z re-pin target) "\n                 f"(rows={len(ar) - 1}, tail="\n                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / \\"ART-P07-0047\\")")\n'),
        ('def self_suffix_for(aid):\n    """The R3Y suffix for each bumped carrier row."""\n    return {R3W_SELF_ART: R3W_V3_SUFFIX,\n            R3V_SELF_ART: R3V_V4_SUFFIX,\n            R3U_SELF_ART: R3U_V5_SUFFIX,\n            R3T_SELF_ART: R3T_V6_SUFFIX,\n            R3S_SELF_ART: R3S_V7_SUFFIX,\n            R3R_SELF_ART: R3R_V8_SUFFIX,\n            R3P_SELF_ART: R3P_V9_SUFFIX,\n            R3O_SELF_ART: R3O_V10_SUFFIX}[aid]',
         'def self_suffix_for(aid):\n    """The R3Z suffix for each bumped carrier row."""\n    return {R3W_SELF_ART: R3W_V4_SUFFIX,\n            R3V_SELF_ART: R3V_V5_SUFFIX,\n            R3U_SELF_ART: R3U_V6_SUFFIX,\n            R3T_SELF_ART: R3T_V7_SUFFIX,\n            R3S_SELF_ART: R3S_V8_SUFFIX,\n            R3R_SELF_ART: R3R_V9_SUFFIX,\n            R3P_SELF_ART: R3P_V10_SUFFIX,\n            R3O_SELF_ART: R3O_V11_SUFFIX}[aid]'),
        ('\nCARRIERS = (\n    (R3W_SELF_ART, R3W_SCRIPT, None, "2"),\n    (R3V_SELF_ART, R3V_SCRIPT, R3V_PRE_TAIL, "3"),\n    (R3U_SELF_ART, R3U_SCRIPT, R3U_PRE_TAIL, "4"),\n    (R3T_SELF_ART, R3T_SCRIPT, R3T_PRE_TAIL, "5"),\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_PRE_TAIL, "6"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_PRE_TAIL, "7"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_PRE_TAIL, "8"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_PRE_TAIL, "9"),\n)\n',
         '\nCARRIERS = (\n    (R3W_SELF_ART, R3W_SCRIPT, None, "3"),\n    (R3V_SELF_ART, R3V_SCRIPT, R3V_PRE_TAIL, "4"),\n    (R3U_SELF_ART, R3U_SCRIPT, R3U_PRE_TAIL, "5"),\n    (R3T_SELF_ART, R3T_SCRIPT, R3T_PRE_TAIL, "6"),\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_PRE_TAIL, "7"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_PRE_TAIL, "8"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_PRE_TAIL, "9"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_PRE_TAIL, "10"),\n)\n'),
        ('    print(f"R3X VERIFY PASS: the B25 batch delivered by R3X and the "\n          f"B25 external-review rework delivered by R3Y (3 report "\n          f"analysis.md v2: the pseudocode c.Get/ContextIsNil gate order "\n          f"re-sequenced to the asm control flow + the erratum bullets; the "\n          f"metadata.json follow-pins v2; the review exemplar FUNC-0xd1a520 "\n          f"measured correct — the exemplar itself was wrong, recorded "\n          f"as-is) — the 9 functions "\n          f"R01 -> R06_IMPLEMENTED (intid.go 46 functions = B22 3 + B23 9 + "\n          f"B24 25 + B25 9; the int-assertion template\'s first batch: 8 "\n          f"homogeneous + HttpCodeInt the 45i divergence with both zero-value "\n          f"paths returning 200 via MOV EAX,0xc8 @0xd1a7c3/@0xd1a7ce; "\n          f"RealOrgIdInt reads real_org (0x10f5b2f,8B), not real_org_id; "\n          f"46/88 reconciled three-way: the MOD-006 mapping summary "\n          f"implemented=46 == module_tasks rec 46 == the source function "\n          f"count 46); the review NOTE recorded (the P06-B15 frozen-face "\n          f"FUNC-0xd1a760 second-JZ @0xd1a7a7 vs the asm @0xd1a7ac, zero "\n          f"semantic impact — a frozen-face erratum for a later round, NOT "\n          f"folded into this batch); MOD-006.json in-transaction 37 -> 46 "\n          f"mappings (0033 v5); intid_test.go 9 tests incl. TestHttpCodeInt "\n          f"+ the 38-entry table + the intCases 8 members (0037 v5); the FP "\n          f"9 rows (R06 87, ART-P02-002 v31); the B25 batch closed in place "\n          f"(BT/PT COMPLETED, actual=1, the BT session S-20261201-032/033, "\n          f"the ck last_completed_task_id flipped to P07-B25 and the batch "\n          f"pointer kept P07-B25 — the B26 int64-assertion plan in "\n          f"next_session_plan); the nine carriers re-pinned by R3Y "\n          f"(0045 v2 / 0044 v3 / 0043 v4 / 0042 v5 / 0041 v6 / 0040 v7 / "\n          f"0039 v8 / 0038 v9 / 0036 v10 — the R3Y cascade; 0034 audited "\n          f"zero-touch at v6; every VERIFY FAIL assertion + PASS literal "\n          f"audited, incl. the r3x BT/PT endswith pins accepting the "\n          f"appended rework note); the self row ART-P07-0046 (v1, "\n          f"reg==disk); registry {FINAL_ROWS} "\n          f"rows tail \\"ART-P07-0046\\"; 036 v{SNAP_VER_NEW} ({FINAL_ROWS} rows "\n          f"PASS 0 drift); checkpoint pointer {DIRRECT_R3Y_SESSION} == the session_history "\n          f"tail ({SH_ROWS_FINAL} rows); R3N and earlier carriers "\n          f"byte-untouched (0034 updated per the disclosed coupling); the "\n          f"depth-switch semantics unchanged (shallow: this verify spawns "\n          f"nothing below; full: the R3W+R3V 2-tuple; full below the repaired "\n          f"boundary still descends into the frozen-stale R3N chain — "\n          f"disclosed, NOT a full-chain PASS); gofmt -l zero output; the "\n          f"tests NOT claimed to have run (compile R07/P09, go build BLOCKED "\n          f"— go.sum + DEP-082, recorded not claimed); bare validator 0 drift "\n          f"against {ROOT}")',
         '    print(f"R3X VERIFY PASS: the B25 batch delivered by R3X and the "\n          f"B25 external-review rework delivered by R3Y (3 report "\n          f"analysis.md v2: the pseudocode c.Get/ContextIsNil gate order "\n          f"re-sequenced to the asm control flow + the erratum bullets; the "\n          f"metadata.json follow-pins v2; the review exemplar FUNC-0xd1a520 "\n          f"measured correct — the exemplar itself was wrong, recorded "\n          f"as-is) — the 9 functions "\n          f"R01 -> R06_IMPLEMENTED (intid.go 46 functions = B22 3 + B23 9 + "\n          f"B24 25 + B25 9; the int-assertion template\'s first batch: 8 "\n          f"homogeneous + HttpCodeInt the 45i divergence with both zero-value "\n          f"paths returning 200 via MOV EAX,0xc8 @0xd1a7c3/@0xd1a7ce; "\n          f"RealOrgIdInt reads real_org (0x10f5b2f,8B), not real_org_id; "\n          f"46/88 reconciled three-way: the MOD-006 mapping summary "\n          f"implemented=46 == module_tasks rec 46 == the source function "\n          f"count 46); the review NOTE recorded (the P06-B15 frozen-face "\n          f"FUNC-0xd1a760 second-JZ @0xd1a7a7 vs the asm @0xd1a7ac, zero "\n          f"semantic impact — a frozen-face erratum for a later round, NOT "\n          f"folded into this batch); MOD-006.json in-transaction 37 -> 46 "\n          f"mappings (0033 v5); intid_test.go 9 tests incl. TestHttpCodeInt "\n          f"+ the 38-entry table + the intCases 8 members (0037 v5); the FP "\n          f"9 rows (R06 87, ART-P02-002 v31); the B25 batch closed in place "\n          f"(BT/PT COMPLETED, actual=1, the BT session S-20261201-032/033, "\n          f"the ck last_completed_task_id flipped to P07-B25 and the batch "\n          f"pointer kept P07-B25 — the B26 int64-assertion plan in "\n          f"next_session_plan); the nine carriers re-pinned by R3Y "\n          f"(0046 v2 / 0045 v3 / 0044 v4 / 0043 v5 / 0042 v6 / 0041 v7 / "\n          f"0040 v8 / 0039 v9 / 0038 v10 / 0036 v11 — the R3Z cascade; "\n          f"0034 audited "\n          f"zero-touch at v6; every VERIFY FAIL assertion + PASS literal "\n          f"audited, incl. the r3y v2 self-test synthetic negative cases "\n          f"and the IT ISSUE-P07-001 row); the self row ART-P07-0047 "\n          f"(v1, "\n          f"reg==disk); registry {FINAL_ROWS} "\n          f"rows tail \\"ART-P07-0047\\"; 036 v{SNAP_VER_NEW} ({FINAL_ROWS} rows "\n          f"PASS 0 drift); checkpoint pointer {DIRRECT_R3Z_SESSION} == the session_history "\n          f"tail ({SH_ROWS_FINAL} rows); R3N and earlier carriers "\n          f"byte-untouched (0034 updated per the disclosed coupling); the "\n          f"depth-switch semantics unchanged (shallow: this verify spawns "\n          f"nothing below; full: the R3W+R3V 2-tuple; full below the repaired "\n          f"boundary still descends into the frozen-stale R3N chain — "\n          f"disclosed, NOT a full-chain PASS); gofmt -l zero output; the "\n          f"tests NOT claimed to have run (compile R07/P09, go build BLOCKED "\n          f"— go.sum + DEP-082, recorded not claimed); bare validator 0 drift "\n          f"against {ROOT}")'),
    ]),
    ('automation/scripts/p07_dirrect_r3w_register.py', [
        ('\nSNAP_VER_NEW = "90"\n',
         '\nSNAP_VER_NEW = "91"\n'),
        ('\nFINAL_ROWS = 3942      # 3941 + 1 (the R3Y self row; the rework/carrier rows re-pinned in place)\n',
         '\nFINAL_ROWS = 3943      # 3942 + 1 (the R3Z self row; the r3y-v2/0046 row and carrier rows re-pinned in place)\n'),
        ("\nSH_ROWS_FINAL = 115    # 114 + this round's session row\n",
         "\nSH_ROWS_FINAL = 116    # 115 + this round's session row\n"),
        ('\nIT_ROWS = 103\n',
         '\nIT_ROWS = 104\n'),
        ('CK_R3Y_PREFIX = " P07-B25 B25 外审复审整改轮（S-20261204-034"\n',
         'CK_R3Y_PREFIX = " P07-B25 B25 外审复审整改轮（S-20261204-034"\n\n# ---- R3Z (the P07-B25 round-2 rework: self-test negatives + the\n# table-driven re-pin) constants, added by the R3Z round ----\nDIRRECT_R3Z_SESSION = "S-20261204-035"\nR3Z_ANCHOR = "2026-12-04T00:00:00Z"  # the R3Z production anchor (pre-committed; == the R3Y anchor value)\nR3Z_VAL002_FOLLOW = \'；executed_at 跟随 v91 快照（P07-B25 外审二轮整改自测补强登记）\'\nSNAP91_DESC = \'VAL-P06-002 验证记录（v91：P07-B25 外审二轮整改自测补强登记（r3y 0046 v1→v2 run_self_test 补合成负向用例（错误顺序/正确块/缺勘误 bullet/丢坐标）+report_findings 抽纯函数 _go_block_findings+IT 新增 ISSUE-P07-001（登记脚本膨胀表驱动收敛，OPEN）+VR 新增 VAL-P07-001..008 执行实测记录+BT/PT B25 行整改随注+十活载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）+0047 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）\'\nR3Z_CK_NEXT_PLAN = \'R3Z 外审二轮整改登记轮完成（P07-B25，S-20261204-035）：外审二轮有条件通过 @HEAD 746d12e 三项发现全落地。①r3y 0046 v1→v2 自测负向补强：report_findings 每文件 go 块检查抽纯函数 _go_block_findings（盘面行为不变），run_self_test 补真实负向用例 4 条（合成错误顺序块（Get 前置+旧注释形闸行）断言 findings 非空且含顺序违规、合成正确块断言空、缺勘误 bullet、丢坐标）——修复 v1 自测注释声称负向而代码仅正对照的缺陷（外审二轮发现①）。②登记脚本膨胀 ISSUE-P07-001 登记（OPEN，AUDIT_FINDING）：R3Z 已践行 (a) 表驱动重钉+共享 helper（单表+通用确定性 patcher，needle 唯一/spent-missing 即 FATAL）；(b) B26 开批轮引入 automation/scripts/p07_register_common.py 公共模块（登记行 bump/needle 审计/状态面更新统一入口），历史冻结载体源码不再改写。③VR 执行实测记录 VAL-P07-001..008：r3y v2 self-test/refusal/verify+r3z self-test/生产/verify+裸验证器（3943 行 PASS 0 drift）+gofmt 零输出，r3z 写盘后顺序终门逐项复核 rc 与关键输出片段（预演副本逐字节实测，真仓收口复跑比对确认）。下一步：待外审复审 R3Z（复审通过前不推进 B26——沿 B22/B23/B24/B25 约束先例）；通过后开 B26：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值），且 B26 开批轮须践行 ISSUE-P07-001 公共模块收敛；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）\'\nMF_R3Z_PREFIX = \' P07-B25 B25 external-review round-2 rework: the r3y v2 self-test negatives + the table-driven ten-carrier re-pin (S-20261204-035\'\nCK_R3Z_PREFIX = \' P07-B25 B25 外审二轮整改自测补强轮（S-20261204-035\'\nR3Z_B25_NOTE = \'；⑩外审二轮整改（S-20261204-035 R3Z 轮）：外审二轮有条件通过 @HEAD 746d12e，3 项发现全落地=r3y 0046 v2 自测负向补强（report_findings 抽纯函数 _go_block_findings+run_self_test 合成错误顺序/正确/缺 bullet/丢坐标 4 负向+正确正对照）+登记脚本膨胀 ISSUE-P07-001 登记（OPEN：(a) R3Z 表驱动重钉已践行 (b) B26 引入 p07_register_common.py 公共模块）+VR VAL-P07-001..008 执行实测记录（r3z 写盘后顺序终门逐一复核）；R3Z 表驱动十载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）；B26 仍锁（待 R3Z 复审通过）\'\nR3Y_V2_SUFFIX = \'；v2（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：run_self_test 补真实负向用例+report_findings 抽纯函数+终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3X_V3_SUFFIX = \'；v3（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3W_V4_SUFFIX = \'；v4（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3V_V5_SUFFIX = \'；v5（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3U_V6_SUFFIX = \'；v6（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3T_V7_SUFFIX = \'；v7（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3S_V8_SUFFIX = \'；v8（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3R_V9_SUFFIX = \'；v9（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3P_V10_SUFFIX = \'；v10（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3O_V11_SUFFIX = \'；v11（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\n'),
        ('    if self_row is None or self_row[10] != "3" or self_row[12] != DIRRECT_R3Y_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3W_V3_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R3Y_SESSION} "\n                 "reg==disk state (the R3Y re-pin)")\n',
         '    if self_row is None or self_row[10] != "4" or self_row[12] != DIRRECT_R3Z_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3W_V4_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v4 {DIRRECT_R3Z_SESSION} "\n                 "reg==disk state (the R3Z re-pin)")\n'),
        ('        if r is None or r[10] != want_v or r[12] != DIRRECT_R3Y_SESSION \\\n',
         '        if r is None or r[10] != want_v or r[12] != DIRRECT_R3Z_SESSION \\\n'),
        ('            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3Y_SESSION} "\n                     "reg==disk state (the R3Y re-pin)")\n',
         '            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3Z_SESSION} "\n                     "reg==disk state (the R3Z re-pin)")\n'),
        ('    # the re-pinned sources carry the R3Y constants\n    for path in (R3V_SCRIPT, R3U_SCRIPT, R3T_SCRIPT, R3S_SCRIPT, R3R_SCRIPT,\n                 R3P_SCRIPT, R3O_SCRIPT):\n        if "DIRRECT_R3Y_SESSION" not in open(f"{ROOT}/{path}",\n                                             encoding="utf-8").read():\n            sys.exit(f"VERIFY FAIL: {path} does not carry the R3Y constants")\n',
         '    # the re-pinned sources carry the R3Z constants\n    for path in (R3V_SCRIPT, R3U_SCRIPT, R3T_SCRIPT, R3S_SCRIPT, R3R_SCRIPT,\n                 R3P_SCRIPT, R3O_SCRIPT):\n        if "DIRRECT_R3Z_SESSION" not in open(f"{ROOT}/{path}",\n                                             encoding="utf-8").read():\n            sys.exit(f"VERIFY FAIL: {path} does not carry the R3Z constants")\n'),
        ('    if CK_R3Y_PREFIX not in ck.get("notes", "") \\\n            or CK_R3X_PREFIX not in ck.get("notes", "") \\\n            or CK_R3W_PREFIX not in ck.get("notes", ""):\n',
         '    if CK_R3Z_PREFIX not in ck.get("notes", "") \\\n            or CK_R3Y_PREFIX not in ck.get("notes", "") \\\n            or CK_R3X_PREFIX not in ck.get("notes", ""):\n'),
        ('            or MF_R3Y_PREFIX not in mf.get("notes", "") \\\n',
         '            or MF_R3Z_PREFIX not in mf.get("notes", "") \\\n'),
        ('            or not _v2[0][15].endswith(R3Y_VAL002_FOLLOW) \\\n            or R3X_VAL002_FOLLOW not in _v2[0][15]:\n',
         '            or not _v2[0][15].endswith(R3Z_VAL002_FOLLOW) \\\n            or R3Y_VAL002_FOLLOW not in _v2[0][15]:\n'),
        ('        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v90 follow state")\n',
         '        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v91 follow state")\n'),
        ('    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP90_DESC:\n',
         '    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP91_DESC:\n'),
        ('    if ck.get("last_session_id") != DIRRECT_R3Y_SESSION or not sh or not sh[-1] \\\n',
         '    if ck.get("last_session_id") != DIRRECT_R3Z_SESSION or not sh or not sh[-1] \\\n'),
        ('            or sh[-1][0] != DIRRECT_R3Y_SESSION:\n',
         '            or sh[-1][0] != DIRRECT_R3Z_SESSION:\n'),
        ('    if ck.get("next_session_plan") != R3Y_CK_NEXT_PLAN:\n',
         '    if ck.get("next_session_plan") != R3Z_CK_NEXT_PLAN:\n'),
        ('                 "P07-B25 (the R3X delivery flip, kept by the R3Y rework)")\n',
         '                 "P07-B25 (the R3X delivery flip, kept by the R3Y/R3Z reworks)")\n'),
        ('            or it[-1][0] != "ISSUE-P06-061" \\\n',
         '            or it[-1][0] != "ISSUE-P07-001" \\\n'),
        ('        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")\n',
         '        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")\n    s35 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3Z_SESSION]\n    if len(s35) != 1 or s35[0][4] != "P07-B25" \\\n            or s35[0][3] != "P07" or s35[0][1] != "2026-12-04" \\\n            or s35[0][8] != "0":\n        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Z_SESSION} session row missing/drifted")\n'),
        ('    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0046":\n        sys.exit(f"VERIFY FAIL: registry not at the R3Y terminal state (the R3Y re-pin target) "\n                 f"(rows={len(ar) - 1}, tail="\n                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / \\"ART-P07-0046\\")")\n',
         '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0047":\n        sys.exit(f"VERIFY FAIL: registry not at the R3Z terminal state (the R3Z re-pin target) "\n                 f"(rows={len(ar) - 1}, tail="\n                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / \\"ART-P07-0047\\")")\n'),
        ('def self_suffix_for(aid):\n    """The R3Y suffix for each bumped carrier row."""\n    return {R3V_SELF_ART: R3V_V4_SUFFIX,\n            R3U_SELF_ART: R3U_V5_SUFFIX,\n            R3T_SELF_ART: R3T_V6_SUFFIX,\n            R3S_SELF_ART: R3S_V7_SUFFIX,\n            R3R_SELF_ART: R3R_V8_SUFFIX,\n            R3P_SELF_ART: R3P_V9_SUFFIX,\n            R3O_SELF_ART: R3O_V10_SUFFIX}[aid]',
         'def self_suffix_for(aid):\n    """The R3Z suffix for each bumped carrier row."""\n    return {R3V_SELF_ART: R3V_V5_SUFFIX,\n            R3U_SELF_ART: R3U_V6_SUFFIX,\n            R3T_SELF_ART: R3T_V7_SUFFIX,\n            R3S_SELF_ART: R3S_V8_SUFFIX,\n            R3R_SELF_ART: R3R_V9_SUFFIX,\n            R3P_SELF_ART: R3P_V10_SUFFIX,\n            R3O_SELF_ART: R3O_V11_SUFFIX}[aid]'),
        ('\nCARRIERS = (\n    (R3V_SELF_ART, R3V_SCRIPT, None, "3"),\n    (R3U_SELF_ART, R3U_SCRIPT, R3U_V2_SUFFIX, "4"),\n    (R3T_SELF_ART, R3T_SCRIPT, R3T_V3_SUFFIX, "5"),\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_V4_SUFFIX, "6"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_V5_SUFFIX, "7"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_V6_SUFFIX, "8"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_V7_SUFFIX, "9"),\n)\n',
         '\nCARRIERS = (\n    (R3V_SELF_ART, R3V_SCRIPT, None, "4"),\n    (R3U_SELF_ART, R3U_SCRIPT, R3U_V2_SUFFIX, "5"),\n    (R3T_SELF_ART, R3T_SCRIPT, R3T_V3_SUFFIX, "6"),\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_V4_SUFFIX, "7"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_V5_SUFFIX, "8"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_V6_SUFFIX, "9"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_V7_SUFFIX, "10"),\n)\n'),
        ('    print(f"R3W VERIFY PASS: the B24 re-review PASSED, the B25 batch "\n          f"delivered by R3X, and the B25 external-review rework delivered "\n          f"by R3Y (the 3 report analysis.md v2: the pseudocode c.Get/"\n          f"ContextIsNil gate order re-sequenced to the asm control flow + "\n          f"the erratum bullets; the metadata.json files.analysis.md "\n          f"follow-pins v2; the review exemplar FUNC-0xd1a520 measured "\n          f"correct — the exemplar itself was wrong, recorded as-is; "\n          f"intid.go 46 functions zero-touch, R06 87 kept); the nine live "\n          f"carriers re-pinned (0045 v2 / 0044 v3 / 0043 v4 / 0042 v5 / "\n          f"0041 v6 / 0040 v7 / 0039 v8 / 0038 v9 / 0036 v10 — the R3Y "\n          f"cascade; 0034 audited zero-touch at v6; every VERIFY FAIL "\n          f"assertion + PASS literal audited); the self row ART-P07-0044 "\n          f"(v3, the R3Y re-pin, reg==disk); registry {FINAL_ROWS} rows tail "\n          f"\\"ART-P07-0046\\"; 036 v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 "\n          f"drift); checkpoint pointer {DIRRECT_R3Y_SESSION} == the "\n          f"session_history tail ({SH_ROWS_FINAL} rows); FP at "\n          f"v{FP_VER_STAY} (R06 {FP_R06_STAY}, zero-touch in the R3Y "\n          f"rework); MT MOD-006 rec {MT_M6_STAY}; R3N and earlier carriers "\n          f"byte-untouched (0034 frozen v6 per the audit); the depth-switch "\n          f"semantics unchanged (shallow: this verify spawns nothing below; "\n          f"full: the R3V+R3U 2-tuple; full below the repaired boundary "\n          f"still descends into the frozen-stale R3N chain — disclosed, "\n          f"NOT a full-chain PASS); gofmt -l zero output; the tests NOT "\n          f"claimed to have run (compile R07/P09, go build BLOCKED — "\n          f"go.sum + DEP-082, recorded not claimed); bare validator 0 drift "\n          f"against {ROOT}")',
         '    print(f"R3W VERIFY PASS: the B24 re-review PASSED, the B25 batch "\n          f"delivered by R3X, and the B25 external-review rework delivered "\n          f"by R3Y (the 3 report analysis.md v2: the pseudocode c.Get/"\n          f"ContextIsNil gate order re-sequenced to the asm control flow + "\n          f"the erratum bullets; the metadata.json files.analysis.md "\n          f"follow-pins v2; the review exemplar FUNC-0xd1a520 measured "\n          f"correct — the exemplar itself was wrong, recorded as-is; "\n          f"intid.go 46 functions zero-touch, R06 87 kept); the nine live "\n          f"carriers re-pinned (0045 v2 / 0044 v3 / 0043 v4 / 0042 v5 / "\n          f"0041 v6 / 0040 v7 / 0039 v8 / 0038 v9 / 0036 v10 — the R3Y "\n          f"cascade; 0034 audited zero-touch at v6; every VERIFY FAIL "\n          f"assertion + PASS literal audited); the self row ART-P07-0044 "\n          f"(v4, the R3Z re-pin, reg==disk); registry {FINAL_ROWS} rows tail "\n          f"\\"ART-P07-0047\\"; 036 v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 "\n          f"drift); checkpoint pointer {DIRRECT_R3Z_SESSION} == the "\n          f"session_history tail ({SH_ROWS_FINAL} rows); FP at "\n          f"v{FP_VER_STAY} (R06 {FP_R06_STAY}, zero-touch in the R3Y "\n          f"rework); MT MOD-006 rec {MT_M6_STAY}; R3N and earlier carriers "\n          f"byte-untouched (0034 frozen v6 per the audit); the depth-switch "\n          f"semantics unchanged (shallow: this verify spawns nothing below; "\n          f"full: the R3V+R3U 2-tuple; full below the repaired boundary "\n          f"still descends into the frozen-stale R3N chain — disclosed, "\n          f"NOT a full-chain PASS); gofmt -l zero output; the tests NOT "\n          f"claimed to have run (compile R07/P09, go build BLOCKED — "\n          f"go.sum + DEP-082, recorded not claimed); bare validator 0 drift "\n          f"against {ROOT}")'),
    ]),
    ('automation/scripts/p07_dirrect_r3v_register.py', [
        ('\nSNAP_VER_NEW = "90"\n',
         '\nSNAP_VER_NEW = "91"\n'),
        ('\nFINAL_ROWS = 3942      # 3941 + 1 (the R3Y self row; the rework/carrier rows re-pinned in place)\n',
         '\nFINAL_ROWS = 3943      # 3942 + 1 (the R3Z self row; the r3y-v2/0046 row and carrier rows re-pinned in place)\n'),
        ("\nSH_ROWS_FINAL = 115    # 114 + this round's session row\n",
         "\nSH_ROWS_FINAL = 116    # 115 + this round's session row\n"),
        ('\nIT_ROWS = 103\n',
         '\nIT_ROWS = 104\n'),
        ('CK_R3Y_PREFIX = " P07-B25 B25 外审复审整改轮（S-20261204-034"\n',
         'CK_R3Y_PREFIX = " P07-B25 B25 外审复审整改轮（S-20261204-034"\n\n# ---- R3Z (the P07-B25 round-2 rework: self-test negatives + the\n# table-driven re-pin) constants, added by the R3Z round ----\nDIRRECT_R3Z_SESSION = "S-20261204-035"\nR3Z_ANCHOR = "2026-12-04T00:00:00Z"  # the R3Z production anchor (pre-committed; == the R3Y anchor value)\nR3Z_VAL002_FOLLOW = \'；executed_at 跟随 v91 快照（P07-B25 外审二轮整改自测补强登记）\'\nSNAP91_DESC = \'VAL-P06-002 验证记录（v91：P07-B25 外审二轮整改自测补强登记（r3y 0046 v1→v2 run_self_test 补合成负向用例（错误顺序/正确块/缺勘误 bullet/丢坐标）+report_findings 抽纯函数 _go_block_findings+IT 新增 ISSUE-P07-001（登记脚本膨胀表驱动收敛，OPEN）+VR 新增 VAL-P07-001..008 执行实测记录+BT/PT B25 行整改随注+十活载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）+0047 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）\'\nR3Z_CK_NEXT_PLAN = \'R3Z 外审二轮整改登记轮完成（P07-B25，S-20261204-035）：外审二轮有条件通过 @HEAD 746d12e 三项发现全落地。①r3y 0046 v1→v2 自测负向补强：report_findings 每文件 go 块检查抽纯函数 _go_block_findings（盘面行为不变），run_self_test 补真实负向用例 4 条（合成错误顺序块（Get 前置+旧注释形闸行）断言 findings 非空且含顺序违规、合成正确块断言空、缺勘误 bullet、丢坐标）——修复 v1 自测注释声称负向而代码仅正对照的缺陷（外审二轮发现①）。②登记脚本膨胀 ISSUE-P07-001 登记（OPEN，AUDIT_FINDING）：R3Z 已践行 (a) 表驱动重钉+共享 helper（单表+通用确定性 patcher，needle 唯一/spent-missing 即 FATAL）；(b) B26 开批轮引入 automation/scripts/p07_register_common.py 公共模块（登记行 bump/needle 审计/状态面更新统一入口），历史冻结载体源码不再改写。③VR 执行实测记录 VAL-P07-001..008：r3y v2 self-test/refusal/verify+r3z self-test/生产/verify+裸验证器（3943 行 PASS 0 drift）+gofmt 零输出，r3z 写盘后顺序终门逐项复核 rc 与关键输出片段（预演副本逐字节实测，真仓收口复跑比对确认）。下一步：待外审复审 R3Z（复审通过前不推进 B26——沿 B22/B23/B24/B25 约束先例）；通过后开 B26：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值），且 B26 开批轮须践行 ISSUE-P07-001 公共模块收敛；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）\'\nMF_R3Z_PREFIX = \' P07-B25 B25 external-review round-2 rework: the r3y v2 self-test negatives + the table-driven ten-carrier re-pin (S-20261204-035\'\nCK_R3Z_PREFIX = \' P07-B25 B25 外审二轮整改自测补强轮（S-20261204-035\'\nR3Z_B25_NOTE = \'；⑩外审二轮整改（S-20261204-035 R3Z 轮）：外审二轮有条件通过 @HEAD 746d12e，3 项发现全落地=r3y 0046 v2 自测负向补强（report_findings 抽纯函数 _go_block_findings+run_self_test 合成错误顺序/正确/缺 bullet/丢坐标 4 负向+正确正对照）+登记脚本膨胀 ISSUE-P07-001 登记（OPEN：(a) R3Z 表驱动重钉已践行 (b) B26 引入 p07_register_common.py 公共模块）+VR VAL-P07-001..008 执行实测记录（r3z 写盘后顺序终门逐一复核）；R3Z 表驱动十载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）；B26 仍锁（待 R3Z 复审通过）\'\nR3Y_V2_SUFFIX = \'；v2（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：run_self_test 补真实负向用例+report_findings 抽纯函数+终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3X_V3_SUFFIX = \'；v3（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3W_V4_SUFFIX = \'；v4（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3V_V5_SUFFIX = \'；v5（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3U_V6_SUFFIX = \'；v6（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3T_V7_SUFFIX = \'；v7（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3S_V8_SUFFIX = \'；v8（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3R_V9_SUFFIX = \'；v9（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3P_V10_SUFFIX = \'；v10（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3O_V11_SUFFIX = \'；v11（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\n'),
        ('    if self_row is None or self_row[10] != "4" or self_row[12] != DIRRECT_R3Y_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3V_V4_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v4 {DIRRECT_R3Y_SESSION} "\n                 "reg==disk state (the R3Y re-pin)")\n',
         '    if self_row is None or self_row[10] != "5" or self_row[12] != DIRRECT_R3Z_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3V_V5_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v5 {DIRRECT_R3Z_SESSION} "\n                 "reg==disk state (the R3Z re-pin)")\n'),
        ('        if r is None or r[10] != want_v or r[12] != DIRRECT_R3Y_SESSION \\\n',
         '        if r is None or r[10] != want_v or r[12] != DIRRECT_R3Z_SESSION \\\n'),
        ('            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3Y_SESSION} "\n                     "reg==disk state (the R3Y re-pin)")\n',
         '            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3Z_SESSION} "\n                     "reg==disk state (the R3Z re-pin)")\n'),
        ('    # the re-pinned sources carry the R3Y constants\n    for path in (R3U_SCRIPT, R3T_SCRIPT, R3S_SCRIPT, R3R_SCRIPT, R3P_SCRIPT,\n                 R3O_SCRIPT):\n        if "DIRRECT_R3Y_SESSION" not in open(f"{ROOT}/{path}",\n                                             encoding="utf-8").read():\n            sys.exit(f"VERIFY FAIL: {path} does not carry the R3Y constants")\n',
         '    # the re-pinned sources carry the R3Z constants\n    for path in (R3U_SCRIPT, R3T_SCRIPT, R3S_SCRIPT, R3R_SCRIPT, R3P_SCRIPT,\n                 R3O_SCRIPT):\n        if "DIRRECT_R3Z_SESSION" not in open(f"{ROOT}/{path}",\n                                             encoding="utf-8").read():\n            sys.exit(f"VERIFY FAIL: {path} does not carry the R3Z constants")\n'),
        ('    if CK_R3Y_PREFIX not in ck.get("notes", "") \\\n            or CK_R3X_PREFIX not in ck.get("notes", "") \\\n            or CK_R3W_PREFIX not in ck.get("notes", ""):\n',
         '    if CK_R3Z_PREFIX not in ck.get("notes", "") \\\n            or CK_R3Y_PREFIX not in ck.get("notes", "") \\\n            or CK_R3X_PREFIX not in ck.get("notes", ""):\n'),
        ('            or MF_R3Y_PREFIX not in mf.get("notes", "") \\\n',
         '            or MF_R3Z_PREFIX not in mf.get("notes", "") \\\n'),
        ('            or not _v2[0][15].endswith(R3Y_VAL002_FOLLOW) \\\n            or R3X_VAL002_FOLLOW not in _v2[0][15]:\n',
         '            or not _v2[0][15].endswith(R3Z_VAL002_FOLLOW) \\\n            or R3Y_VAL002_FOLLOW not in _v2[0][15]:\n'),
        ('        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v90 follow state")\n',
         '        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v91 follow state")\n'),
        ('    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP90_DESC:\n',
         '    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP91_DESC:\n'),
        ('    if ck.get("last_session_id") != DIRRECT_R3Y_SESSION or not sh or not sh[-1] \\\n',
         '    if ck.get("last_session_id") != DIRRECT_R3Z_SESSION or not sh or not sh[-1] \\\n'),
        ('            or sh[-1][0] != DIRRECT_R3Y_SESSION:\n',
         '            or sh[-1][0] != DIRRECT_R3Z_SESSION:\n'),
        ('    if ck.get("next_session_plan") != R3Y_CK_NEXT_PLAN:\n',
         '    if ck.get("next_session_plan") != R3Z_CK_NEXT_PLAN:\n'),
        ('                 "P07-B25 (the R3X delivery flip, kept by the R3Y rework)")\n',
         '                 "P07-B25 (the R3X delivery flip, kept by the R3Y/R3Z reworks)")\n'),
        ('            or it[-1][0] != "ISSUE-P06-061" \\\n',
         '            or it[-1][0] != "ISSUE-P07-001" \\\n'),
        ('        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")\n',
         '        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")\n    s35 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3Z_SESSION]\n    if len(s35) != 1 or s35[0][4] != "P07-B25" \\\n            or s35[0][3] != "P07" or s35[0][1] != "2026-12-04" \\\n            or s35[0][8] != "0":\n        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Z_SESSION} session row missing/drifted")\n'),
        ('    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0046":\n        sys.exit(f"VERIFY FAIL: registry not at the R3Y terminal state (the R3Y re-pin target) "\n                 f"(rows={len(ar) - 1}, tail="\n                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / \\"ART-P07-0046\\")")\n',
         '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0047":\n        sys.exit(f"VERIFY FAIL: registry not at the R3Z terminal state (the R3Z re-pin target) "\n                 f"(rows={len(ar) - 1}, tail="\n                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / \\"ART-P07-0047\\")")\n'),
        ('\nCARRIERS = (\n    (R3U_SELF_ART, R3U_SCRIPT, R3U_V5_SUFFIX, "4"),\n    (R3T_SELF_ART, R3T_SCRIPT, R3T_V6_SUFFIX, "5"),\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_V7_SUFFIX, "6"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_V8_SUFFIX, "7"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_V9_SUFFIX, "8"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_V10_SUFFIX, "9"),\n)\n',
         '\nCARRIERS = (\n    (R3U_SELF_ART, R3U_SCRIPT, R3U_V6_SUFFIX, "5"),\n    (R3T_SELF_ART, R3T_SCRIPT, R3T_V7_SUFFIX, "6"),\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_V8_SUFFIX, "7"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_V9_SUFFIX, "8"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_V10_SUFFIX, "9"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_V11_SUFFIX, "10"),\n)\n'),
        ('    print(f"R3W VERIFY PASS: the B24 re-review PASSED, the B25 batch "\n          f"delivered by R3X, and the B25 external-review rework delivered "\n          f"by R3Y (3 report analysis.md v2 + the metadata follow-pins; the "\n          f"review exemplar FUNC-0xd1a520 measured correct — the exemplar "\n          f"itself was wrong, recorded as-is) — intid.go 46 functions (B22 3 + B23 9 + B24 25 "\n          f"+ B25 9, 46/88 reconciled three-way: the MOD-006 mapping "\n          f"summary implemented=46 == module_tasks rec 46 == the source "\n          f"function count 46); MOD-006.json updated by R3T (3 -> 12) "\n          f"then by R3V (12 -> 37) then by R3X (37 -> 46 mappings, 0033 v5); "\n          f"intid_test.go 9 tests (0037 v5); the FP 9 B25 rows folded in "\n          f"(R06 87 total, ART-P02-002 v31); the B23+B24+B25 batches closed "\n          f"(BT/PT COMPLETED actual=1, the ck flipped to P07-B23 by R3T then "\n          f"to P07-B24 by R3V, kept by R3W and flipped to P07-B25 by R3X); "\n          f"the nine live rows re-pinned by R3Y (0045 v2 / 0044 v3 / "\n          f"0043 v4 / 0042 v5 / 0041 v6 / 0040 v7 / 0039 v8 / 0038 v9 / "\n          f"0036 v10 — the R3Y cascade; 0034 audited zero-touch at v6; "\n          f"every VERIFY FAIL assertion + PASS literal audited); the self "\n          f"row ART-P07-0043 (v4, the R3Y re-pin, reg==disk); registry "\n          f"{FINAL_ROWS} rows tail \\"ART-P07-0046\\"; 036 "\n          f"v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift); checkpoint "\n          f"pointer {DIRRECT_R3Y_SESSION} == the session_history tail "\n          f"({SH_ROWS_FINAL} rows); R3N and earlier carriers byte-untouched "\n          f"(0034 at v6 per the disclosed coupling); the depth-switch "\n          f"semantics unchanged (shallow: this verify spawns nothing below; "\n          f"full: the R3U+R3T 2-tuple; full below the repaired boundary "\n          f"still descends into the frozen-stale R3N chain — disclosed, NOT "\n          f"a full-chain PASS); gofmt -l zero output; the tests NOT claimed "\n          f"to have run (compile R07/P09, go build BLOCKED — go.sum + "\n          f"DEP-082, recorded not claimed); bare validator 0 drift against "\n          f"{ROOT}")',
         '    print(f"R3W VERIFY PASS: the B24 re-review PASSED, the B25 batch "\n          f"delivered by R3X, and the B25 external-review rework delivered "\n          f"by R3Y (3 report analysis.md v2 + the metadata follow-pins; the "\n          f"review exemplar FUNC-0xd1a520 measured correct — the exemplar "\n          f"itself was wrong, recorded as-is) — intid.go 46 functions (B22 3 + B23 9 + B24 25 "\n          f"+ B25 9, 46/88 reconciled three-way: the MOD-006 mapping "\n          f"summary implemented=46 == module_tasks rec 46 == the source "\n          f"function count 46); MOD-006.json updated by R3T (3 -> 12) "\n          f"then by R3V (12 -> 37) then by R3X (37 -> 46 mappings, 0033 v5); "\n          f"intid_test.go 9 tests (0037 v5); the FP 9 B25 rows folded in "\n          f"(R06 87 total, ART-P02-002 v31); the B23+B24+B25 batches closed "\n          f"(BT/PT COMPLETED actual=1, the ck flipped to P07-B23 by R3T then "\n          f"to P07-B24 by R3V, kept by R3W and flipped to P07-B25 by R3X); "\n          f"the nine live rows re-pinned by R3Y (0045 v2 / 0044 v3 / "\n          f"0043 v4 / 0042 v5 / 0041 v6 / 0040 v7 / 0039 v8 / 0038 v9 / "\n          f"0036 v11 — the R3Z cascade; 0034 audited zero-touch at v6; "\n          f"every VERIFY FAIL assertion + PASS literal audited); the self "\n          f"row ART-P07-0043 (v5, the R3Z re-pin, reg==disk); registry "\n          f"{FINAL_ROWS} rows tail \\"ART-P07-0047\\"; 036 "\n          f"v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift); checkpoint "\n          f"pointer {DIRRECT_R3Z_SESSION} == the session_history tail "\n          f"({SH_ROWS_FINAL} rows); R3N and earlier carriers byte-untouched "\n          f"(0034 at v6 per the disclosed coupling); the depth-switch "\n          f"semantics unchanged (shallow: this verify spawns nothing below; "\n          f"full: the R3U+R3T 2-tuple; full below the repaired boundary "\n          f"still descends into the frozen-stale R3N chain — disclosed, NOT "\n          f"a full-chain PASS); gofmt -l zero output; the tests NOT claimed "\n          f"to have run (compile R07/P09, go build BLOCKED — go.sum + "\n          f"DEP-082, recorded not claimed); bare validator 0 drift against "\n          f"{ROOT}")'),
    ]),
    ('automation/scripts/p07_dirrect_r3u_register.py', [
        ('\nSNAP_VER_NEW = "90"\n',
         '\nSNAP_VER_NEW = "91"\n'),
        ('\nFINAL_ROWS = 3942      # 3941 + 1 (the R3Y self row; the rework/carrier rows re-pinned in place)\n',
         '\nFINAL_ROWS = 3943      # 3942 + 1 (the R3Z self row; the r3y-v2/0046 row and carrier rows re-pinned in place)\n'),
        ("\nSH_ROWS_FINAL = 115    # 114 + this round's session row\n",
         "\nSH_ROWS_FINAL = 116    # 115 + this round's session row\n"),
        ('\nIT_ROWS = 103\n',
         '\nIT_ROWS = 104\n'),
        ('MF_R3Y_PREFIX = " P07-B25 B25 external-review rework (S-20261204-034"\n',
         'MF_R3Y_PREFIX = " P07-B25 B25 external-review rework (S-20261204-034"\n\n# ---- R3Z (the P07-B25 round-2 rework: self-test negatives + the\n# table-driven re-pin) constants, added by the R3Z round ----\nDIRRECT_R3Z_SESSION = "S-20261204-035"\nR3Z_ANCHOR = "2026-12-04T00:00:00Z"  # the R3Z production anchor (pre-committed; == the R3Y anchor value)\nR3Z_VAL002_FOLLOW = \'；executed_at 跟随 v91 快照（P07-B25 外审二轮整改自测补强登记）\'\nSNAP91_DESC = \'VAL-P06-002 验证记录（v91：P07-B25 外审二轮整改自测补强登记（r3y 0046 v1→v2 run_self_test 补合成负向用例（错误顺序/正确块/缺勘误 bullet/丢坐标）+report_findings 抽纯函数 _go_block_findings+IT 新增 ISSUE-P07-001（登记脚本膨胀表驱动收敛，OPEN）+VR 新增 VAL-P07-001..008 执行实测记录+BT/PT B25 行整改随注+十活载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）+0047 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）\'\nR3Z_CK_NEXT_PLAN = \'R3Z 外审二轮整改登记轮完成（P07-B25，S-20261204-035）：外审二轮有条件通过 @HEAD 746d12e 三项发现全落地。①r3y 0046 v1→v2 自测负向补强：report_findings 每文件 go 块检查抽纯函数 _go_block_findings（盘面行为不变），run_self_test 补真实负向用例 4 条（合成错误顺序块（Get 前置+旧注释形闸行）断言 findings 非空且含顺序违规、合成正确块断言空、缺勘误 bullet、丢坐标）——修复 v1 自测注释声称负向而代码仅正对照的缺陷（外审二轮发现①）。②登记脚本膨胀 ISSUE-P07-001 登记（OPEN，AUDIT_FINDING）：R3Z 已践行 (a) 表驱动重钉+共享 helper（单表+通用确定性 patcher，needle 唯一/spent-missing 即 FATAL）；(b) B26 开批轮引入 automation/scripts/p07_register_common.py 公共模块（登记行 bump/needle 审计/状态面更新统一入口），历史冻结载体源码不再改写。③VR 执行实测记录 VAL-P07-001..008：r3y v2 self-test/refusal/verify+r3z self-test/生产/verify+裸验证器（3943 行 PASS 0 drift）+gofmt 零输出，r3z 写盘后顺序终门逐项复核 rc 与关键输出片段（预演副本逐字节实测，真仓收口复跑比对确认）。下一步：待外审复审 R3Z（复审通过前不推进 B26——沿 B22/B23/B24/B25 约束先例）；通过后开 B26：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值），且 B26 开批轮须践行 ISSUE-P07-001 公共模块收敛；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）\'\nMF_R3Z_PREFIX = \' P07-B25 B25 external-review round-2 rework: the r3y v2 self-test negatives + the table-driven ten-carrier re-pin (S-20261204-035\'\nCK_R3Z_PREFIX = \' P07-B25 B25 外审二轮整改自测补强轮（S-20261204-035\'\nR3Z_B25_NOTE = \'；⑩外审二轮整改（S-20261204-035 R3Z 轮）：外审二轮有条件通过 @HEAD 746d12e，3 项发现全落地=r3y 0046 v2 自测负向补强（report_findings 抽纯函数 _go_block_findings+run_self_test 合成错误顺序/正确/缺 bullet/丢坐标 4 负向+正确正对照）+登记脚本膨胀 ISSUE-P07-001 登记（OPEN：(a) R3Z 表驱动重钉已践行 (b) B26 引入 p07_register_common.py 公共模块）+VR VAL-P07-001..008 执行实测记录（r3z 写盘后顺序终门逐一复核）；R3Z 表驱动十载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）；B26 仍锁（待 R3Z 复审通过）\'\nR3Y_V2_SUFFIX = \'；v2（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：run_self_test 补真实负向用例+report_findings 抽纯函数+终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3X_V3_SUFFIX = \'；v3（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3W_V4_SUFFIX = \'；v4（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3V_V5_SUFFIX = \'；v5（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3U_V6_SUFFIX = \'；v6（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3T_V7_SUFFIX = \'；v7（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3S_V8_SUFFIX = \'；v8（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3R_V9_SUFFIX = \'；v9（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3P_V10_SUFFIX = \'；v10（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3O_V11_SUFFIX = \'；v11（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\n'),
        ('    if self_row is None or self_row[10] != "5" or self_row[12] != DIRRECT_R3Y_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3U_V5_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v5 {DIRRECT_R3Y_SESSION} "\n                 "reg==disk state (the R3Y re-pin)")\n',
         '    if self_row is None or self_row[10] != "6" or self_row[12] != DIRRECT_R3Z_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3U_V6_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v6 {DIRRECT_R3Z_SESSION} "\n                 "reg==disk state (the R3Z re-pin)")\n'),
        ('        if r is None or r[10] != want_v or r[12] != DIRRECT_R3Y_SESSION \\\n',
         '        if r is None or r[10] != want_v or r[12] != DIRRECT_R3Z_SESSION \\\n'),
        ('            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3Y_SESSION} "\n                     "reg==disk state (the R3Y re-pin)")\n',
         '            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3Z_SESSION} "\n                     "reg==disk state (the R3Z re-pin)")\n'),
        ('            or MF_R3Y_PREFIX not in mf.get("notes", "") \\\n',
         '            or MF_R3Z_PREFIX not in mf.get("notes", "") \\\n'),
        ('            or not _v2[0][15].endswith(R3Y_VAL002_FOLLOW) \\\n            or R3X_VAL002_FOLLOW not in _v2[0][15]:\n',
         '            or not _v2[0][15].endswith(R3Z_VAL002_FOLLOW) \\\n            or R3Y_VAL002_FOLLOW not in _v2[0][15]:\n'),
        ('        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v90 follow state")\n',
         '        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v91 follow state")\n'),
        ('    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP90_DESC:\n',
         '    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP91_DESC:\n'),
        ('    if ck.get("last_session_id") != DIRRECT_R3Y_SESSION or not sh or not sh[-1] \\\n',
         '    if ck.get("last_session_id") != DIRRECT_R3Z_SESSION or not sh or not sh[-1] \\\n'),
        ('            or sh[-1][0] != DIRRECT_R3Y_SESSION:\n',
         '            or sh[-1][0] != DIRRECT_R3Z_SESSION:\n'),
        ('    if ck.get("next_session_plan") != R3Y_CK_NEXT_PLAN:\n',
         '    if ck.get("next_session_plan") != R3Z_CK_NEXT_PLAN:\n'),
        ('                 "P07-B25 (the R3X delivery flip, kept by the R3Y rework)")\n',
         '                 "P07-B25 (the R3X delivery flip, kept by the R3Y/R3Z reworks)")\n'),
        ('            or it[-1][0] != "ISSUE-P06-061" \\\n',
         '            or it[-1][0] != "ISSUE-P07-001" \\\n'),
        ('        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")\n',
         '        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")\n    s35 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3Z_SESSION]\n    if len(s35) != 1 or s35[0][4] != "P07-B25" \\\n            or s35[0][3] != "P07" or s35[0][1] != "2026-12-04" \\\n            or s35[0][8] != "0":\n        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Z_SESSION} session row missing/drifted")\n'),
        ('    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0046":\n        sys.exit(f"VERIFY FAIL: registry not at the R3Y terminal state (the R3Y re-pin target) "\n                 f"(rows={len(ar) - 1}, tail="\n                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / \\"ART-P07-0046\\")")\n',
         '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0047":\n        sys.exit(f"VERIFY FAIL: registry not at the R3Z terminal state (the R3Z re-pin target) "\n                 f"(rows={len(ar) - 1}, tail="\n                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / \\"ART-P07-0047\\")")\n'),
        ('\nCARRIERS = (\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_R3Y_SUFFIX, "9"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_R3Y_SUFFIX, "8"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_R3Y_SUFFIX, "7"),\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_R3Y_SUFFIX, "6"),\n    (R3T_SELF_ART, R3T_SCRIPT, R3T_R3Y_SUFFIX, "5"),\n)\n',
         '\nCARRIERS = (\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_V11_SUFFIX, "10"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_V10_SUFFIX, "9"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_V9_SUFFIX, "8"),\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_V8_SUFFIX, "7"),\n    (R3T_SELF_ART, R3T_SCRIPT, R3T_V7_SUFFIX, "6"),\n)\n'),
        ('    print(f"R3U VERIFY PASS: the P07-B23 erratum round closed — the two "\n          f"external-review corrections landed: (1) the BT/PT P07-B23 "\n          f"acceptance wording rewritten in place (IsFlagInnerBool defaults "\n          f"FALSE — XOR EAX,EAX @0xd1a283/@0xd1a28b, frozen DB bytes 31c0) "\n          f"plus the erratum note; the semantic surfaces (the source, "\n          f"MOD-006.json, the P06-B15 reports) zero-touch and correct; the "\n          f"correct 例外三-bool 缺省 true statements preserved in "\n          f"module_tasks and the checkpoint history; (2) the FATAL message "\n          f"literals at r3m:555/r3o:541/r3p:487 aligned by R3U with the "\n          f"then-actual expectation 12 — superseded by the R3V 37-alignment, "\n          f"unchanged by R3W, superseded again by the R3X 46-alignment "\n          f"(the expectation logic untouched; the frozen r3n "\n          f"3/3 message untouched); the cascade re-pin (empirically "\n          f"bounded); the R3Y rework round re-pinned the live cascade "\n          f"(0045 v2 / 0044 v3 + 0043 v4 / 0042 v5 / 0041 v6 + 0040 v7 + "\n          f"0039 v8 + 0038 v9 + 0036 v10) with 0034 audited zero-touch at "\n          f"v6 + the self row ART-P07-0046 (registry {FINAL_ROWS} rows tail "\n          f"\\"ART-P07-0046\\", v1, reg==disk); 036 v{SNAP_VER_NEW} "\n          f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer "\n          f"{DIRRECT_R3Y_SESSION} == the session_history tail "\n          f"({SH_ROWS_FINAL} rows), "\n          f"last_completed_task_id=P07-B25 (the R3X delivery flip kept "\n          f"by the R3Y rework, current_batch_id kept P07-B25, the B26 plan "\n          f"held for the R3Y re-review); r3m\'s "\n          f"own frozen-stale --verify FAIL is the R3T-disclosed pre-existing "\n          f"state (expects the R3M-era terminal 3931/0034), NOT introduced "\n          f"by this round; the depth-switch semantics unchanged (shallow: "\n          f"this verify spawns nothing below; full: the R3T+R3S 2-tuple; "\n          f"full below the repaired boundary still descends into the "\n          f"frozen-stale R3N chain — disclosed, NOT a full-chain PASS); "\n          f"gofmt N/A (no Go changes); the tests NOT claimed to have run "\n          f"(compile R07/P09, go build BLOCKED — go.sum + DEP-082, recorded "\n          f"not claimed); bare validator 0 drift against {ROOT}")',
         '    print(f"R3U VERIFY PASS: the P07-B23 erratum round closed — the two "\n          f"external-review corrections landed: (1) the BT/PT P07-B23 "\n          f"acceptance wording rewritten in place (IsFlagInnerBool defaults "\n          f"FALSE — XOR EAX,EAX @0xd1a283/@0xd1a28b, frozen DB bytes 31c0) "\n          f"plus the erratum note; the semantic surfaces (the source, "\n          f"MOD-006.json, the P06-B15 reports) zero-touch and correct; the "\n          f"correct 例外三-bool 缺省 true statements preserved in "\n          f"module_tasks and the checkpoint history; (2) the FATAL message "\n          f"literals at r3m:555/r3o:541/r3p:487 aligned by R3U with the "\n          f"then-actual expectation 12 — superseded by the R3V 37-alignment, "\n          f"unchanged by R3W, superseded again by the R3X 46-alignment "\n          f"(the expectation logic untouched; the frozen r3n "\n          f"3/3 message untouched); the cascade re-pin (empirically "\n          f"bounded); the R3Y rework round re-pinned the live cascade "\n          f"(0046 v2 / 0045 v3 + 0044 v4 / 0043 v5 / 0042 v6 + 0041 v7 + "\n          f"0040 v8 + 0039 v9 + 0038 v10 + 0036 v11) with 0034 audited zero-touch at "\n          f"v6 + the self row ART-P07-0047 (registry {FINAL_ROWS} rows tail "\n          f"\\"ART-P07-0047\\", v1, reg==disk); 036 v{SNAP_VER_NEW} "\n          f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer "\n          f"{DIRRECT_R3Z_SESSION} == the session_history tail "\n          f"({SH_ROWS_FINAL} rows), "\n          f"last_completed_task_id=P07-B25 (the R3X delivery flip kept "\n          f"by the R3Y/R3Z reworks, current_batch_id kept P07-B25, the B26 plan "\n          f"held for the R3Z re-review); r3m\'s "\n          f"own frozen-stale --verify FAIL is the R3T-disclosed pre-existing "\n          f"state (expects the R3M-era terminal 3931/0034), NOT introduced "\n          f"by this round; the depth-switch semantics unchanged (shallow: "\n          f"this verify spawns nothing below; full: the R3T+R3S 2-tuple; "\n          f"full below the repaired boundary still descends into the "\n          f"frozen-stale R3N chain — disclosed, NOT a full-chain PASS); "\n          f"gofmt N/A (no Go changes); the tests NOT claimed to have run "\n          f"(compile R07/P09, go build BLOCKED — go.sum + DEP-082, recorded "\n          f"not claimed); bare validator 0 drift against {ROOT}")'),
    ]),
    ('automation/scripts/p07_dirrect_r3t_register.py', [
        ('\nSNAP_VER_NEW = "90"\n',
         '\nSNAP_VER_NEW = "91"\n'),
        ('\nFINAL_ROWS = 3942      # 3941 + 1 (the R3Y self row; the rework/carrier rows re-pinned in place)\n',
         '\nFINAL_ROWS = 3943      # 3942 + 1 (the R3Z self row; the r3y-v2/0046 row and carrier rows re-pinned in place)\n'),
        ("\nSH_ROWS_FINAL = 115    # 114 + this round's session row\n",
         "\nSH_ROWS_FINAL = 116    # 115 + this round's session row\n"),
        ('\nIT_ROWS = 103\n',
         '\nIT_ROWS = 104\n'),
        ('MF_R3Y_PREFIX = " P07-B25 B25 external-review rework (S-20261204-034"\n',
         'MF_R3Y_PREFIX = " P07-B25 B25 external-review rework (S-20261204-034"\n\n# ---- R3Z (the P07-B25 round-2 rework: self-test negatives + the\n# table-driven re-pin) constants, added by the R3Z round ----\nDIRRECT_R3Z_SESSION = "S-20261204-035"\nR3Z_ANCHOR = "2026-12-04T00:00:00Z"  # the R3Z production anchor (pre-committed; == the R3Y anchor value)\nR3Z_VAL002_FOLLOW = \'；executed_at 跟随 v91 快照（P07-B25 外审二轮整改自测补强登记）\'\nSNAP91_DESC = \'VAL-P06-002 验证记录（v91：P07-B25 外审二轮整改自测补强登记（r3y 0046 v1→v2 run_self_test 补合成负向用例（错误顺序/正确块/缺勘误 bullet/丢坐标）+report_findings 抽纯函数 _go_block_findings+IT 新增 ISSUE-P07-001（登记脚本膨胀表驱动收敛，OPEN）+VR 新增 VAL-P07-001..008 执行实测记录+BT/PT B25 行整改随注+十活载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）+0047 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）\'\nR3Z_CK_NEXT_PLAN = \'R3Z 外审二轮整改登记轮完成（P07-B25，S-20261204-035）：外审二轮有条件通过 @HEAD 746d12e 三项发现全落地。①r3y 0046 v1→v2 自测负向补强：report_findings 每文件 go 块检查抽纯函数 _go_block_findings（盘面行为不变），run_self_test 补真实负向用例 4 条（合成错误顺序块（Get 前置+旧注释形闸行）断言 findings 非空且含顺序违规、合成正确块断言空、缺勘误 bullet、丢坐标）——修复 v1 自测注释声称负向而代码仅正对照的缺陷（外审二轮发现①）。②登记脚本膨胀 ISSUE-P07-001 登记（OPEN，AUDIT_FINDING）：R3Z 已践行 (a) 表驱动重钉+共享 helper（单表+通用确定性 patcher，needle 唯一/spent-missing 即 FATAL）；(b) B26 开批轮引入 automation/scripts/p07_register_common.py 公共模块（登记行 bump/needle 审计/状态面更新统一入口），历史冻结载体源码不再改写。③VR 执行实测记录 VAL-P07-001..008：r3y v2 self-test/refusal/verify+r3z self-test/生产/verify+裸验证器（3943 行 PASS 0 drift）+gofmt 零输出，r3z 写盘后顺序终门逐项复核 rc 与关键输出片段（预演副本逐字节实测，真仓收口复跑比对确认）。下一步：待外审复审 R3Z（复审通过前不推进 B26——沿 B22/B23/B24/B25 约束先例）；通过后开 B26：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值），且 B26 开批轮须践行 ISSUE-P07-001 公共模块收敛；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）\'\nMF_R3Z_PREFIX = \' P07-B25 B25 external-review round-2 rework: the r3y v2 self-test negatives + the table-driven ten-carrier re-pin (S-20261204-035\'\nCK_R3Z_PREFIX = \' P07-B25 B25 外审二轮整改自测补强轮（S-20261204-035\'\nR3Z_B25_NOTE = \'；⑩外审二轮整改（S-20261204-035 R3Z 轮）：外审二轮有条件通过 @HEAD 746d12e，3 项发现全落地=r3y 0046 v2 自测负向补强（report_findings 抽纯函数 _go_block_findings+run_self_test 合成错误顺序/正确/缺 bullet/丢坐标 4 负向+正确正对照）+登记脚本膨胀 ISSUE-P07-001 登记（OPEN：(a) R3Z 表驱动重钉已践行 (b) B26 引入 p07_register_common.py 公共模块）+VR VAL-P07-001..008 执行实测记录（r3z 写盘后顺序终门逐一复核）；R3Z 表驱动十载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）；B26 仍锁（待 R3Z 复审通过）\'\nR3Y_V2_SUFFIX = \'；v2（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：run_self_test 补真实负向用例+report_findings 抽纯函数+终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3X_V3_SUFFIX = \'；v3（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3W_V4_SUFFIX = \'；v4（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3V_V5_SUFFIX = \'；v5（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3U_V6_SUFFIX = \'；v6（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3T_V7_SUFFIX = \'；v7（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3S_V8_SUFFIX = \'；v8（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3R_V9_SUFFIX = \'；v9（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3P_V10_SUFFIX = \'；v10（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3O_V11_SUFFIX = \'；v11（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\n'),
        ('    if self_row is None or self_row[10] != "6" or self_row[12] != DIRRECT_R3Y_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3T_V6_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v6 {DIRRECT_R3Y_SESSION} "\n                 "reg==disk state (the R3Y re-pin)")\n',
         '    if self_row is None or self_row[10] != "7" or self_row[12] != DIRRECT_R3Z_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3T_V7_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v7 {DIRRECT_R3Z_SESSION} "\n                 "reg==disk state (the R3Z re-pin)")\n'),
        ('    if rs is None or rs[10] != "7" or rs[12] != DIRRECT_R3Y_SESSION \\\n            or rs[6] != R3S_SCRIPT \\\n            or not rs[13].endswith(R3S_V7_SUFFIX) \\\n            or rs[9] != hashlib.sha256(rs_blob).hexdigest() \\\n            or rs[8] != str(len(rs_blob)):\n        sys.exit(f"VERIFY FAIL: {R3S_SELF_ART} not at the v7 {DIRRECT_R3Y_SESSION} "\n                 "reg==disk state (the R3Y re-pin)")\n',
         '    if rs is None or rs[10] != "8" or rs[12] != DIRRECT_R3Z_SESSION \\\n            or rs[6] != R3S_SCRIPT \\\n            or not rs[13].endswith(R3S_V8_SUFFIX) \\\n            or rs[9] != hashlib.sha256(rs_blob).hexdigest() \\\n            or rs[8] != str(len(rs_blob)):\n        sys.exit(f"VERIFY FAIL: {R3S_SELF_ART} not at the v8 {DIRRECT_R3Z_SESSION} "\n                 "reg==disk state (the R3Z re-pin)")\n'),
        ('        if r is None or r[10] != want_v or r[12] != DIRRECT_R3Y_SESSION \\\n',
         '        if r is None or r[10] != want_v or r[12] != DIRRECT_R3Z_SESSION \\\n'),
        ('            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3Y_SESSION} "\n                     "reg==disk state (the R3Y re-pin)")\n',
         '            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3Z_SESSION} "\n                     "reg==disk state (the R3Z re-pin)")\n'),
        ('            or MF_R3Y_PREFIX not in mf.get("notes", ""):\n',
         '            or MF_R3Z_PREFIX not in mf.get("notes", ""):\n'),
        ('            or not _v2[0][15].endswith(R3Y_VAL002_FOLLOW) \\\n            or R3X_VAL002_FOLLOW not in _v2[0][15]:\n',
         '            or not _v2[0][15].endswith(R3Z_VAL002_FOLLOW) \\\n            or R3Y_VAL002_FOLLOW not in _v2[0][15]:\n'),
        ('        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v90 follow state")\n',
         '        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v91 follow state")\n'),
        ('    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP90_DESC:\n',
         '    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP91_DESC:\n'),
        ('    if ck.get("last_session_id") != DIRRECT_R3Y_SESSION or not sh or not sh[-1] \\\n',
         '    if ck.get("last_session_id") != DIRRECT_R3Z_SESSION or not sh or not sh[-1] \\\n'),
        ('            or sh[-1][0] != DIRRECT_R3Y_SESSION:\n',
         '            or sh[-1][0] != DIRRECT_R3Z_SESSION:\n'),
        ('    if ck.get("next_session_plan") != R3Y_CK_NEXT_PLAN:\n',
         '    if ck.get("next_session_plan") != R3Z_CK_NEXT_PLAN:\n'),
        ('                 "P07-B25 (the R3X delivery flip, kept by the R3Y rework)")\n',
         '                 "P07-B25 (the R3X delivery flip, kept by the R3Y/R3Z reworks)")\n'),
        ('            or it[-1][0] != "ISSUE-P06-061" \\\n',
         '            or it[-1][0] != "ISSUE-P07-001" \\\n'),
        ('        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")\n',
         '        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")\n    s35 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3Z_SESSION]\n    if len(s35) != 1 or s35[0][4] != "P07-B25" \\\n            or s35[0][3] != "P07" or s35[0][1] != "2026-12-04" \\\n            or s35[0][8] != "0":\n        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Z_SESSION} session row missing/drifted")\n'),
        ('    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0046":\n        sys.exit(f"VERIFY FAIL: registry not at the R3Y terminal state (the R3Y re-pin target) "\n                 f"(rows={len(ar) - 1}, tail="\n                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / \\"ART-P07-0046\\")")\n',
         '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0047":\n        sys.exit(f"VERIFY FAIL: registry not at the R3Z terminal state (the R3Z re-pin target) "\n                 f"(rows={len(ar) - 1}, tail="\n                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / \\"ART-P07-0047\\")")\n'),
        ('\nCARRIERS = (\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_V7_SUFFIX, "6"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_V8_SUFFIX, "7"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_V9_SUFFIX, "8"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_V10_SUFFIX, "9"),\n)\n',
         '\nCARRIERS = (\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_V8_SUFFIX, "7"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_V9_SUFFIX, "8"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_V10_SUFFIX, "9"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_V11_SUFFIX, "10"),\n)\n'),
        ('    print(f"R3T VERIFY PASS: the B23 batch-1 delivery closed, the B24 "\n          f"delivery re-pinned by R3V, the B25 batch delivered by R3X, and "\n          f"the B25 external-review rework delivered by R3Y (3 report "\n          f"analysis.md v2 + the metadata follow-pins; the review exemplar "\n          f"FUNC-0xd1a520 measured correct — the exemplar itself was wrong, "\n          f"recorded as-is) "\n          f"— intid.go 46 functions = B22 3 + B23 9 + B24 25 + "\n          f"B25 9; 46/88 reconciled three-way: the MOD-006 "\n          f"mapping summary implemented=46 == module_tasks rec 46 == the "\n          f"source function count 46); MOD-006.json updated by R3T (3 -> 12) "\n          f"then by R3V (12 -> 37) then by R3X (37 -> 46 mappings, 0033 v5); "\n          f"intid_test.go 9 tests (0037 v5); the FP 9 B25 rows folded in "\n          f"(R06 87 total, ART-P02-002 v31); the B23+B24+B25 "\n          f"batches closed (BT/PT "\n          f"COMPLETED actual=1, the ck flipped to P07-B23 by R3T then to "\n          f"P07-B24 by R3V, kept by R3W and flipped to P07-B25 by R3X); the "\n          f"nine live rows "\n          f"re-pinned by R3Y "\n          f"(0045 v2 / 0044 v3 / 0043 v4 / 0042 v5 / 0041 v6 / 0040 v7 / "\n          f"0039 v8 / 0038 v9 / 0036 v10 — the R3Y cascade; 0034 audited "\n          f"zero-touch at v6; every "\n          f"VERIFY FAIL assertion + PASS literal audited); the self row "\n          f"ART-P07-0041 (v6, the R3Y re-pin, "\n          f"reg==disk); registry {FINAL_ROWS} rows tail \\"ART-P07-0046\\"; 036 "\n          f"v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift); checkpoint "\n          f"pointer {DIRRECT_R3Y_SESSION} == the session_history tail ({SH_ROWS_FINAL} "\n          f"rows); R3N and earlier carriers byte-untouched (R3M at v6, "\n          f"the R3X disclosed coupling); the "\n          f"depth-switch semantics unchanged (shallow: this verify spawns "\n          f"nothing below; full: the R3S+R3R 2-tuple; full below the repaired "\n          f"boundary still descends into the frozen-stale R3N chain — "\n          f"disclosed, NOT a full-chain PASS); gofmt -l zero output; the "\n          f"tests NOT claimed to have run (compile R07/P09, go build BLOCKED "\n          f"— go.sum + DEP-082, recorded not claimed); bare validator 0 drift "\n          f"against {ROOT}")',
         '    print(f"R3T VERIFY PASS: the B23 batch-1 delivery closed, the B24 "\n          f"delivery re-pinned by R3V, the B25 batch delivered by R3X, and "\n          f"the B25 external-review rework delivered by R3Y (3 report "\n          f"analysis.md v2 + the metadata follow-pins; the review exemplar "\n          f"FUNC-0xd1a520 measured correct — the exemplar itself was wrong, "\n          f"recorded as-is) "\n          f"— intid.go 46 functions = B22 3 + B23 9 + B24 25 + "\n          f"B25 9; 46/88 reconciled three-way: the MOD-006 "\n          f"mapping summary implemented=46 == module_tasks rec 46 == the "\n          f"source function count 46); MOD-006.json updated by R3T (3 -> 12) "\n          f"then by R3V (12 -> 37) then by R3X (37 -> 46 mappings, 0033 v5); "\n          f"intid_test.go 9 tests (0037 v5); the FP 9 B25 rows folded in "\n          f"(R06 87 total, ART-P02-002 v31); the B23+B24+B25 "\n          f"batches closed (BT/PT "\n          f"COMPLETED actual=1, the ck flipped to P07-B23 by R3T then to "\n          f"P07-B24 by R3V, kept by R3W and flipped to P07-B25 by R3X); the "\n          f"ten live rows "\n          f"re-pinned by R3Z (the shared table-driven patcher) "\n          f"(0046 v2 / 0045 v3 / 0044 v4 / 0043 v5 / 0042 v6 / 0041 v7 / "\n          f"0040 v8 / 0039 v9 / 0038 v10 / 0036 v11 — the R3Z cascade; "\n          f"0034 audited "\n          f"zero-touch at v6; every "\n          f"VERIFY FAIL assertion + PASS literal audited); the self row "\n          f"ART-P07-0041 (v7, the R3Z re-pin, "\n          f"reg==disk); registry {FINAL_ROWS} rows tail \\"ART-P07-0047\\"; 036 "\n          f"v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift); checkpoint "\n          f"pointer {DIRRECT_R3Z_SESSION} == the session_history tail ({SH_ROWS_FINAL} "\n          f"rows); R3N and earlier carriers byte-untouched (R3M at v6, "\n          f"the R3X disclosed coupling); the "\n          f"depth-switch semantics unchanged (shallow: this verify spawns "\n          f"nothing below; full: the R3S+R3R 2-tuple; full below the repaired "\n          f"boundary still descends into the frozen-stale R3N chain — "\n          f"disclosed, NOT a full-chain PASS); gofmt -l zero output; the "\n          f"tests NOT claimed to have run (compile R07/P09, go build BLOCKED "\n          f"— go.sum + DEP-082, recorded not claimed); bare validator 0 drift "\n          f"against {ROOT}")'),
    ]),
    ('automation/scripts/p07_dirrect_r3s_register.py', [
        ('\nSNAP_VER_NEW = "90"\n',
         '\nSNAP_VER_NEW = "91"\n'),
        ('\nFINAL_ROWS = 3942      # 3941 + 1 (the R3Y self row; the rework/carrier rows re-pinned in place)\n',
         '\nFINAL_ROWS = 3943      # 3942 + 1 (the R3Z self row; the r3y-v2/0046 row and carrier rows re-pinned in place)\n'),
        ("\nSH_ROWS_FINAL = 115    # 114 + this round's session row\n",
         "\nSH_ROWS_FINAL = 116    # 115 + this round's session row\n"),
        ('\nIT_ROWS = 103\n',
         '\nIT_ROWS = 104\n'),
        ('MF_R3Y_PREFIX = " P07-B25 B25 external-review rework (S-20261204-034"\n',
         'MF_R3Y_PREFIX = " P07-B25 B25 external-review rework (S-20261204-034"\n\n# ---- R3Z (the P07-B25 round-2 rework: self-test negatives + the\n# table-driven re-pin) constants, added by the R3Z round ----\nDIRRECT_R3Z_SESSION = "S-20261204-035"\nR3Z_ANCHOR = "2026-12-04T00:00:00Z"  # the R3Z production anchor (pre-committed; == the R3Y anchor value)\nR3Z_VAL002_FOLLOW = \'；executed_at 跟随 v91 快照（P07-B25 外审二轮整改自测补强登记）\'\nSNAP91_DESC = \'VAL-P06-002 验证记录（v91：P07-B25 外审二轮整改自测补强登记（r3y 0046 v1→v2 run_self_test 补合成负向用例（错误顺序/正确块/缺勘误 bullet/丢坐标）+report_findings 抽纯函数 _go_block_findings+IT 新增 ISSUE-P07-001（登记脚本膨胀表驱动收敛，OPEN）+VR 新增 VAL-P07-001..008 执行实测记录+BT/PT B25 行整改随注+十活载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）+0047 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）\'\nR3Z_CK_NEXT_PLAN = \'R3Z 外审二轮整改登记轮完成（P07-B25，S-20261204-035）：外审二轮有条件通过 @HEAD 746d12e 三项发现全落地。①r3y 0046 v1→v2 自测负向补强：report_findings 每文件 go 块检查抽纯函数 _go_block_findings（盘面行为不变），run_self_test 补真实负向用例 4 条（合成错误顺序块（Get 前置+旧注释形闸行）断言 findings 非空且含顺序违规、合成正确块断言空、缺勘误 bullet、丢坐标）——修复 v1 自测注释声称负向而代码仅正对照的缺陷（外审二轮发现①）。②登记脚本膨胀 ISSUE-P07-001 登记（OPEN，AUDIT_FINDING）：R3Z 已践行 (a) 表驱动重钉+共享 helper（单表+通用确定性 patcher，needle 唯一/spent-missing 即 FATAL）；(b) B26 开批轮引入 automation/scripts/p07_register_common.py 公共模块（登记行 bump/needle 审计/状态面更新统一入口），历史冻结载体源码不再改写。③VR 执行实测记录 VAL-P07-001..008：r3y v2 self-test/refusal/verify+r3z self-test/生产/verify+裸验证器（3943 行 PASS 0 drift）+gofmt 零输出，r3z 写盘后顺序终门逐项复核 rc 与关键输出片段（预演副本逐字节实测，真仓收口复跑比对确认）。下一步：待外审复审 R3Z（复审通过前不推进 B26——沿 B22/B23/B24/B25 约束先例）；通过后开 B26：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值），且 B26 开批轮须践行 ISSUE-P07-001 公共模块收敛；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）\'\nMF_R3Z_PREFIX = \' P07-B25 B25 external-review round-2 rework: the r3y v2 self-test negatives + the table-driven ten-carrier re-pin (S-20261204-035\'\nCK_R3Z_PREFIX = \' P07-B25 B25 外审二轮整改自测补强轮（S-20261204-035\'\nR3Z_B25_NOTE = \'；⑩外审二轮整改（S-20261204-035 R3Z 轮）：外审二轮有条件通过 @HEAD 746d12e，3 项发现全落地=r3y 0046 v2 自测负向补强（report_findings 抽纯函数 _go_block_findings+run_self_test 合成错误顺序/正确/缺 bullet/丢坐标 4 负向+正确正对照）+登记脚本膨胀 ISSUE-P07-001 登记（OPEN：(a) R3Z 表驱动重钉已践行 (b) B26 引入 p07_register_common.py 公共模块）+VR VAL-P07-001..008 执行实测记录（r3z 写盘后顺序终门逐一复核）；R3Z 表驱动十载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）；B26 仍锁（待 R3Z 复审通过）\'\nR3Y_V2_SUFFIX = \'；v2（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：run_self_test 补真实负向用例+report_findings 抽纯函数+终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3X_V3_SUFFIX = \'；v3（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3W_V4_SUFFIX = \'；v4（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3V_V5_SUFFIX = \'；v5（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3U_V6_SUFFIX = \'；v6（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3T_V7_SUFFIX = \'；v7（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3S_V8_SUFFIX = \'；v8（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3R_V9_SUFFIX = \'；v9（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3P_V10_SUFFIX = \'；v10（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3O_V11_SUFFIX = \'；v11（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\n'),
        ('    if self_row is None or self_row[10] != "7" or self_row[12] != DIRRECT_R3Y_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3S_V7_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v7 {DIRRECT_R3Y_SESSION} "\n                 "reg==disk state (the R3Y re-pin)")\n',
         '    if self_row is None or self_row[10] != "8" or self_row[12] != DIRRECT_R3Z_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3S_V8_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v8 {DIRRECT_R3Z_SESSION} "\n                 "reg==disk state (the R3Z re-pin)")\n'),
        ('    if rr is None or rr[10] != "8" or rr[12] != DIRRECT_R3Y_SESSION \\\n            or rr[6] != R3R_SCRIPT \\\n            or not rr[13].endswith(R3R_V8_SUFFIX) \\\n            or rr[9] != hashlib.sha256(rr_blob).hexdigest() \\\n            or rr[8] != str(len(rr_blob)):\n        sys.exit(f"VERIFY FAIL: {R3R_SELF_ART} not at the v8 {DIRRECT_R3Y_SESSION} "\n                 "reg==disk state (the R3Y re-pin)")\n',
         '    if rr is None or rr[10] != "9" or rr[12] != DIRRECT_R3Z_SESSION \\\n            or rr[6] != R3R_SCRIPT \\\n            or not rr[13].endswith(R3R_V9_SUFFIX) \\\n            or rr[9] != hashlib.sha256(rr_blob).hexdigest() \\\n            or rr[8] != str(len(rr_blob)):\n        sys.exit(f"VERIFY FAIL: {R3R_SELF_ART} not at the v9 {DIRRECT_R3Z_SESSION} "\n                 "reg==disk state (the R3Z re-pin)")\n'),
        ('    if rp is None or rp[10] != "9" or rp[12] != DIRRECT_R3Y_SESSION \\\n            or rp[6] != R3P_SCRIPT \\\n            or not rp[13].endswith(R3P_V9_SUFFIX) \\\n            or rp[9] != hashlib.sha256(rp_blob).hexdigest() \\\n            or rp[8] != str(len(rp_blob)):\n        sys.exit(f"VERIFY FAIL: {R3P_SELF_ART} not at the v9 {DIRRECT_R3Y_SESSION} "\n                 "reg==disk state (the R3Y re-pin)")\n',
         '    if rp is None or rp[10] != "10" or rp[12] != DIRRECT_R3Z_SESSION \\\n            or rp[6] != R3P_SCRIPT \\\n            or not rp[13].endswith(R3P_V10_SUFFIX) \\\n            or rp[9] != hashlib.sha256(rp_blob).hexdigest() \\\n            or rp[8] != str(len(rp_blob)):\n        sys.exit(f"VERIFY FAIL: {R3P_SELF_ART} not at the v10 {DIRRECT_R3Z_SESSION} "\n                 "reg==disk state (the R3Z re-pin)")\n'),
        ('    if ro is None or ro[10] != "10" or ro[12] != DIRRECT_R3Y_SESSION \\\n            or ro[6] != R3O_SCRIPT \\\n            or not ro[13].endswith(R3O_V10_SUFFIX) \\\n            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \\\n            or ro[8] != str(len(ro_blob)):\n        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v10 {DIRRECT_R3Y_SESSION} "\n                 "reg==disk state (the R3Y re-pin)")\n',
         '    if ro is None or ro[10] != "11" or ro[12] != DIRRECT_R3Z_SESSION \\\n            or ro[6] != R3O_SCRIPT \\\n            or not ro[13].endswith(R3O_V11_SUFFIX) \\\n            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \\\n            or ro[8] != str(len(ro_blob)):\n        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v11 {DIRRECT_R3Z_SESSION} "\n                 "reg==disk state (the R3Z re-pin)")\n'),
        ('            or MF_R3Y_PREFIX not in mf.get("notes", ""):\n',
         '            or MF_R3Z_PREFIX not in mf.get("notes", ""):\n'),
        ('            or not _v2[0][15].endswith(R3Y_VAL002_FOLLOW) \\\n            or R3X_VAL002_FOLLOW not in _v2[0][15]:\n',
         '            or not _v2[0][15].endswith(R3Z_VAL002_FOLLOW) \\\n            or R3Y_VAL002_FOLLOW not in _v2[0][15]:\n'),
        ('        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v90 follow state")\n',
         '        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v91 follow state")\n'),
        ('    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP90_DESC:\n',
         '    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP91_DESC:\n'),
        ('    if ck.get("last_session_id") != DIRRECT_R3Y_SESSION or not sh or not sh[-1] \\\n',
         '    if ck.get("last_session_id") != DIRRECT_R3Z_SESSION or not sh or not sh[-1] \\\n'),
        ('            or sh[-1][0] != DIRRECT_R3Y_SESSION:\n',
         '            or sh[-1][0] != DIRRECT_R3Z_SESSION:\n'),
        ('    if ck.get("next_session_plan") != R3Y_CK_NEXT_PLAN:\n',
         '    if ck.get("next_session_plan") != R3Z_CK_NEXT_PLAN:\n'),
        ('                 "P07-B25 (the R3X delivery flip, kept by the R3Y rework)")\n',
         '                 "P07-B25 (the R3X delivery flip, kept by the R3Y/R3Z reworks)")\n'),
        ('            or it[-1][0] != "ISSUE-P06-061" \\\n',
         '            or it[-1][0] != "ISSUE-P07-001" \\\n'),
        ('        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")\n',
         '        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")\n    s35 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3Z_SESSION]\n    if len(s35) != 1 or s35[0][4] != "P07-B25" \\\n            or s35[0][3] != "P07" or s35[0][1] != "2026-12-04" \\\n            or s35[0][8] != "0":\n        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Z_SESSION} session row missing/drifted")\n'),
        ('    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0046":\n        sys.exit(f"VERIFY FAIL: registry not at the R3Y terminal state (the R3Y re-pin target) "\n                 f"(rows={len(ar) - 1}, tail="\n                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / {SELF_ART})")\n',
         '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0047":\n        sys.exit(f"VERIFY FAIL: registry not at the R3Z terminal state (the R3Z re-pin target) "\n                 f"(rows={len(ar) - 1}, tail="\n                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / \\"ART-P07-0047\\")")\n'),
        ('\nCARRIERS = (\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_V2_REPIN_SUFFIX, "1"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_V3_SUFFIX, "2"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_V4_SUFFIX, "3"),\n)\n',
         '\nCARRIERS = (\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_V2_REPIN_SUFFIX, "2"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_V3_SUFFIX, "3"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_V4_SUFFIX, "4"),\n)\n'),
        ('    print(f"R3S VERIFY PASS: the B22 re-review PASS closed on the four status "\n          f"surfaces — the review (HEAD 5e9c23d) confirmed the sec.12.1 "\n          f"TPG_VERIFY_DEPTH docs, the d17720 erratum, the 22-report sweep, "\n          f"the wantPanic assertions, the R3P/R3O repair and the registry "\n          f"plane, with the 3 reservations recorded (shallow default; full "\n          f"mode still descends into the frozen-stale R3N chain and is NOT a "\n          f"full-chain PASS; go build BLOCKED — go.sum + DEP-082, R07/P09); "\n          f"the B23 opening bundled: BT 23 rows (P07-B23 IN_PROGRESS, actual "\n          f"hours empty) + PT 109 rows + the checkpoint batch/module pointers "\n          f"flipped (P07-B23 / MOD-006, last_completed_task_id kept "\n          f"P07-B22); the 9-function batch: ApiKeyString/RequestModelString/"\n          f"AisgApiKeyString/ApiKeyShortString/ResponseDatasetsInfoString/"\n          f"ParamMessageOuterString/IsFlagInnerBool/AppString/LocationString; "\n          f"the R3R/R3P/R3O carriers re-pinned by R3Y (0039 v8 / 0038 v9 "\n          f"/ 0036 v10 — the R3Y cascade; "\n          f"every VERIFY FAIL assertion + PASS literal audited); the self "\n          f"row ART-P07-0040 (v7, reg==disk, the R3Y re-pin); registry "\n          f"{FINAL_ROWS} rows tail \\"ART-P07-0046\\"; 036 v{SNAP_VER_NEW} "\n          f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer "\n          f"{DIRRECT_R3Y_SESSION} == the session_history tail ({SH_ROWS_FINAL} "\n          f"rows); FP at v31 (R06 87, zero-touch in the R3Y rework); "\n          f"MT MOD-006 rec 46; R3N and earlier carriers "\n          f"byte-untouched (R3M at v6, frozen, audited zero-touch); "\n          f"the depth-switch semantics unchanged "\n          f"(shallow: this verify spawns nothing below; full: the R3R+R3P "\n          f"2-tuple); gofmt -l zero output; go build BLOCKED (go.sum + "\n          f"DEP-082 — R07/P09, recorded not claimed); bare validator 0 drift "\n          f"against {ROOT}")',
         '    print(f"R3S VERIFY PASS: the B22 re-review PASS closed on the four status "\n          f"surfaces — the review (HEAD 5e9c23d) confirmed the sec.12.1 "\n          f"TPG_VERIFY_DEPTH docs, the d17720 erratum, the 22-report sweep, "\n          f"the wantPanic assertions, the R3P/R3O repair and the registry "\n          f"plane, with the 3 reservations recorded (shallow default; full "\n          f"mode still descends into the frozen-stale R3N chain and is NOT a "\n          f"full-chain PASS; go build BLOCKED — go.sum + DEP-082, R07/P09); "\n          f"the B23 opening bundled: BT 23 rows (P07-B23 IN_PROGRESS, actual "\n          f"hours empty) + PT 109 rows + the checkpoint batch/module pointers "\n          f"flipped (P07-B23 / MOD-006, last_completed_task_id kept "\n          f"P07-B22); the 9-function batch: ApiKeyString/RequestModelString/"\n          f"AisgApiKeyString/ApiKeyShortString/ResponseDatasetsInfoString/"\n          f"ParamMessageOuterString/IsFlagInnerBool/AppString/LocationString; "\n          f"the R3R/R3P/R3O carriers re-pinned by R3Y (0039 v8 / 0038 v9 "\n          f"/ 0036 v11 — the R3Z cascade; "\n          f"every VERIFY FAIL assertion + PASS literal audited); the self "\n          f"row ART-P07-0040 (v8, reg==disk, the R3Z re-pin); registry "\n          f"{FINAL_ROWS} rows tail \\"ART-P07-0047\\"; 036 v{SNAP_VER_NEW} "\n          f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer "\n          f"{DIRRECT_R3Z_SESSION} == the session_history tail ({SH_ROWS_FINAL} "\n          f"rows); FP at v31 (R06 87, zero-touch in the R3Y/R3Z reworks); "\n          f"MT MOD-006 rec 46; R3N and earlier carriers "\n          f"byte-untouched (R3M at v6, frozen, audited zero-touch); "\n          f"the depth-switch semantics unchanged "\n          f"(shallow: this verify spawns nothing below; full: the R3R+R3P "\n          f"2-tuple); gofmt -l zero output; go build BLOCKED (go.sum + "\n          f"DEP-082 — R07/P09, recorded not claimed); bare validator 0 drift "\n          f"against {ROOT}")'),
    ]),
    ('automation/scripts/p07_dirrect_r3r_register.py', [
        ('\nSNAP_VER_NEW = "90"\n',
         '\nSNAP_VER_NEW = "91"\n'),
        ('\nFINAL_ROWS = 3942      # 3941 + 1 (the R3Y self row; the rework/carrier rows re-pinned in place)\n',
         '\nFINAL_ROWS = 3943      # 3942 + 1 (the R3Z self row; the r3y-v2/0046 row and carrier rows re-pinned in place)\n'),
        ("\nSH_ROWS_FINAL = 115    # 114 + this round's session row\n",
         "\nSH_ROWS_FINAL = 116    # 115 + this round's session row\n"),
        ('\nIT_ROWS = 103\n',
         '\nIT_ROWS = 104\n'),
        ('MF_R3Y_PREFIX = " P07-B25 B25 external-review rework (S-20261204-034"\n',
         'MF_R3Y_PREFIX = " P07-B25 B25 external-review rework (S-20261204-034"\n\n# ---- R3Z (the P07-B25 round-2 rework: self-test negatives + the\n# table-driven re-pin) constants, added by the R3Z round ----\nDIRRECT_R3Z_SESSION = "S-20261204-035"\nR3Z_ANCHOR = "2026-12-04T00:00:00Z"  # the R3Z production anchor (pre-committed; == the R3Y anchor value)\nR3Z_VAL002_FOLLOW = \'；executed_at 跟随 v91 快照（P07-B25 外审二轮整改自测补强登记）\'\nSNAP91_DESC = \'VAL-P06-002 验证记录（v91：P07-B25 外审二轮整改自测补强登记（r3y 0046 v1→v2 run_self_test 补合成负向用例（错误顺序/正确块/缺勘误 bullet/丢坐标）+report_findings 抽纯函数 _go_block_findings+IT 新增 ISSUE-P07-001（登记脚本膨胀表驱动收敛，OPEN）+VR 新增 VAL-P07-001..008 执行实测记录+BT/PT B25 行整改随注+十活载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）+0047 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）\'\nR3Z_CK_NEXT_PLAN = \'R3Z 外审二轮整改登记轮完成（P07-B25，S-20261204-035）：外审二轮有条件通过 @HEAD 746d12e 三项发现全落地。①r3y 0046 v1→v2 自测负向补强：report_findings 每文件 go 块检查抽纯函数 _go_block_findings（盘面行为不变），run_self_test 补真实负向用例 4 条（合成错误顺序块（Get 前置+旧注释形闸行）断言 findings 非空且含顺序违规、合成正确块断言空、缺勘误 bullet、丢坐标）——修复 v1 自测注释声称负向而代码仅正对照的缺陷（外审二轮发现①）。②登记脚本膨胀 ISSUE-P07-001 登记（OPEN，AUDIT_FINDING）：R3Z 已践行 (a) 表驱动重钉+共享 helper（单表+通用确定性 patcher，needle 唯一/spent-missing 即 FATAL）；(b) B26 开批轮引入 automation/scripts/p07_register_common.py 公共模块（登记行 bump/needle 审计/状态面更新统一入口），历史冻结载体源码不再改写。③VR 执行实测记录 VAL-P07-001..008：r3y v2 self-test/refusal/verify+r3z self-test/生产/verify+裸验证器（3943 行 PASS 0 drift）+gofmt 零输出，r3z 写盘后顺序终门逐项复核 rc 与关键输出片段（预演副本逐字节实测，真仓收口复跑比对确认）。下一步：待外审复审 R3Z（复审通过前不推进 B26——沿 B22/B23/B24/B25 约束先例）；通过后开 B26：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值），且 B26 开批轮须践行 ISSUE-P07-001 公共模块收敛；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）\'\nMF_R3Z_PREFIX = \' P07-B25 B25 external-review round-2 rework: the r3y v2 self-test negatives + the table-driven ten-carrier re-pin (S-20261204-035\'\nCK_R3Z_PREFIX = \' P07-B25 B25 外审二轮整改自测补强轮（S-20261204-035\'\nR3Z_B25_NOTE = \'；⑩外审二轮整改（S-20261204-035 R3Z 轮）：外审二轮有条件通过 @HEAD 746d12e，3 项发现全落地=r3y 0046 v2 自测负向补强（report_findings 抽纯函数 _go_block_findings+run_self_test 合成错误顺序/正确/缺 bullet/丢坐标 4 负向+正确正对照）+登记脚本膨胀 ISSUE-P07-001 登记（OPEN：(a) R3Z 表驱动重钉已践行 (b) B26 引入 p07_register_common.py 公共模块）+VR VAL-P07-001..008 执行实测记录（r3z 写盘后顺序终门逐一复核）；R3Z 表驱动十载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）；B26 仍锁（待 R3Z 复审通过）\'\nR3Y_V2_SUFFIX = \'；v2（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：run_self_test 补真实负向用例+report_findings 抽纯函数+终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3X_V3_SUFFIX = \'；v3（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3W_V4_SUFFIX = \'；v4（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3V_V5_SUFFIX = \'；v5（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3U_V6_SUFFIX = \'；v6（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3T_V7_SUFFIX = \'；v7（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3S_V8_SUFFIX = \'；v8（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3R_V9_SUFFIX = \'；v9（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3P_V10_SUFFIX = \'；v10（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3O_V11_SUFFIX = \'；v11（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\n'),
        ('    if self_row is None or self_row[10] != "8" or self_row[12] != DIRRECT_R3Y_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3R_V8_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v8 {DIRRECT_R3Y_SESSION} "\n                 "reg==disk state (the R3Y re-pin)")\n',
         '    if self_row is None or self_row[10] != "9" or self_row[12] != DIRRECT_R3Z_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3R_V9_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v9 {DIRRECT_R3Z_SESSION} "\n                 "reg==disk state (the R3Z re-pin)")\n'),
        ('    if rp is None or rp[10] != "9" or rp[12] != DIRRECT_R3Y_SESSION \\\n            or rp[6] != R3P_SCRIPT \\\n            or not rp[13].endswith(R3P_V9_SUFFIX) \\\n            or rp[9] != hashlib.sha256(rp_blob).hexdigest() \\\n            or rp[8] != str(len(rp_blob)):\n        sys.exit(f"VERIFY FAIL: {R3P_SELF_ART} not at the v9 {DIRRECT_R3Y_SESSION} "\n                 "reg==disk state (the R3Y re-pin)")\n',
         '    if rp is None or rp[10] != "10" or rp[12] != DIRRECT_R3Z_SESSION \\\n            or rp[6] != R3P_SCRIPT \\\n            or not rp[13].endswith(R3P_V10_SUFFIX) \\\n            or rp[9] != hashlib.sha256(rp_blob).hexdigest() \\\n            or rp[8] != str(len(rp_blob)):\n        sys.exit(f"VERIFY FAIL: {R3P_SELF_ART} not at the v10 {DIRRECT_R3Z_SESSION} "\n                 "reg==disk state (the R3Z re-pin)")\n'),
        ('    if ro is None or ro[10] != "10" or ro[12] != DIRRECT_R3Y_SESSION \\\n            or ro[6] != R3O_SCRIPT \\\n            or not ro[13].endswith(R3O_V10_SUFFIX) \\\n            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \\\n            or ro[8] != str(len(ro_blob)):\n        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v10 {DIRRECT_R3Y_SESSION} "\n                 "reg==disk state (the R3Y re-pin)")\n',
         '    if ro is None or ro[10] != "11" or ro[12] != DIRRECT_R3Z_SESSION \\\n            or ro[6] != R3O_SCRIPT \\\n            or not ro[13].endswith(R3O_V11_SUFFIX) \\\n            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \\\n            or ro[8] != str(len(ro_blob)):\n        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v11 {DIRRECT_R3Z_SESSION} "\n                 "reg==disk state (the R3Z re-pin)")\n'),
        ('            or MF_R3Y_PREFIX not in mf.get("notes", ""):\n',
         '            or MF_R3Z_PREFIX not in mf.get("notes", ""):\n'),
        ('            or not _v2[0][15].endswith(R3Y_VAL002_FOLLOW) \\\n            or R3X_VAL002_FOLLOW not in _v2[0][15]:\n',
         '            or not _v2[0][15].endswith(R3Z_VAL002_FOLLOW) \\\n            or R3Y_VAL002_FOLLOW not in _v2[0][15]:\n'),
        ('        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v90 follow state")\n',
         '        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v91 follow state")\n'),
        ('    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP90_DESC:\n',
         '    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP91_DESC:\n'),
        ('    if ck.get("last_session_id") != DIRRECT_R3Y_SESSION or not sh or not sh[-1] \\\n',
         '    if ck.get("last_session_id") != DIRRECT_R3Z_SESSION or not sh or not sh[-1] \\\n'),
        ('            or sh[-1][0] != DIRRECT_R3Y_SESSION:\n',
         '            or sh[-1][0] != DIRRECT_R3Z_SESSION:\n'),
        ('    if ck.get("next_session_plan") != R3Y_CK_NEXT_PLAN:\n',
         '    if ck.get("next_session_plan") != R3Z_CK_NEXT_PLAN:\n'),
        ('                 "P07-B25 (the R3X delivery flip, kept by the R3Y rework)")\n',
         '                 "P07-B25 (the R3X delivery flip, kept by the R3Y/R3Z reworks)")\n'),
        ('            or it[-1][0] != "ISSUE-P06-061" \\\n',
         '            or it[-1][0] != "ISSUE-P07-001" \\\n'),
        ('        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")\n',
         '        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")\n    s35 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3Z_SESSION]\n    if len(s35) != 1 or s35[0][4] != "P07-B25" \\\n            or s35[0][3] != "P07" or s35[0][1] != "2026-12-04" \\\n            or s35[0][8] != "0":\n        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Z_SESSION} session row missing/drifted")\n'),
        ('    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0046":\n        sys.exit(f"VERIFY FAIL: registry not at the R3Y terminal state (the R3Y re-pin target) "\n                 f"(rows={len(ar) - 1}, tail="\n                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / {SELF_ART})")\n',
         '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0047":\n        sys.exit(f"VERIFY FAIL: registry not at the R3Z terminal state (the R3Z re-pin target) "\n                 f"(rows={len(ar) - 1}, tail="\n                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / \\"ART-P07-0047\\")")\n'),
        ('\nCARRIERS = (\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_V2_SUFFIX, "1"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_V3_SUFFIX, "2"),\n)\n',
         '\nCARRIERS = (\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_V2_SUFFIX, "2"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_V3_SUFFIX, "3"),\n)\n'),
        ('    print(f"R3R VERIFY PASS: the B22 batch-1 re-review remediation closed — "\n          f"the 22 analysis.md renderings corrected (the comma-ok shape -> the "\n          f"single-value form, ONLY d17720 gains the appended erratum section, "\n          f"the review item 1); the wantPanic runtime.Error + "\n          f"interface-conversion assertions (the review item 2, ART-P07-0037 "\n          f"v2); the 44 report rows v2 reg==disk; the 22 metadata pins "\n          f"recomputed; 0036 v10 / 0038 v9 reg==disk (the R3Y "\n          f"cascade re-pin); the self row ART-P07-0039 (v8, reg==disk, the R3Y re-pin); registry "\n          f"{FINAL_ROWS} rows tail \\"ART-P07-0046\\"; 036 v{SNAP_VER_NEW} ({FINAL_ROWS} "\n          f"rows PASS 0 drift); checkpoint pointer {DIRRECT_R3Y_SESSION} == the "\n          f"session_history tail ({SH_ROWS_FINAL} rows) with "\n          f"last_completed_task_id=P07-B25 (the R3X delivery "\n          f"flip, kept by the R3Y rework); the B22 re-review PASSED "\n          f"(2026-12-03); FP at v{FP_VER_STAY} (R06 {FP_R06_NEW}, the 9 B25 rows); "\n          f"R3N and earlier carriers byte-untouched (R3M at v6, the "\n          f"R3X disclosed coupling); "\n          f"the depth-switch semantics unchanged (shallow: this verify spawns nothing below; "\n          f"full: the 2-tuple R3P+R3O); gofmt -l zero output; go build BLOCKED "\n          f"(go.sum + DEP-082 — R07/P09, recorded not claimed); bare validator "\n          f"0 drift against {ROOT}")',
         '    print(f"R3R VERIFY PASS: the B22 batch-1 re-review remediation closed — "\n          f"the 22 analysis.md renderings corrected (the comma-ok shape -> the "\n          f"single-value form, ONLY d17720 gains the appended erratum section, "\n          f"the review item 1); the wantPanic runtime.Error + "\n          f"interface-conversion assertions (the review item 2, ART-P07-0037 "\n          f"v2); the 44 report rows v2 reg==disk; the 22 metadata pins "\n          f"recomputed; 0036 v11 / 0038 v10 reg==disk (the R3Z "\n          f"cascade re-pin); the self row ART-P07-0039 (v9, reg==disk, the R3Z re-pin); registry "\n          f"{FINAL_ROWS} rows tail \\"ART-P07-0047\\"; 036 v{SNAP_VER_NEW} ({FINAL_ROWS} "\n          f"rows PASS 0 drift); checkpoint pointer {DIRRECT_R3Z_SESSION} == the "\n          f"session_history tail ({SH_ROWS_FINAL} rows) with "\n          f"last_completed_task_id=P07-B25 (the R3X delivery "\n          f"flip, kept by the R3Y/R3Z reworks); the B22 re-review PASSED "\n          f"(2026-12-03); FP at v{FP_VER_STAY} (R06 {FP_R06_NEW}, the 9 B25 rows); "\n          f"R3N and earlier carriers byte-untouched (R3M at v6, the "\n          f"R3X disclosed coupling); "\n          f"the depth-switch semantics unchanged (shallow: this verify spawns nothing below; "\n          f"full: the 2-tuple R3P+R3O); gofmt -l zero output; go build BLOCKED "\n          f"(go.sum + DEP-082 — R07/P09, recorded not claimed); bare validator "\n          f"0 drift against {ROOT}")'),
    ]),
    ('automation/scripts/p07_dirrect_r3p_register.py', [
        ('\nSNAP_VER_NEW = "90"\n',
         '\nSNAP_VER_NEW = "91"\n'),
        ('\nFINAL_ROWS = 3942      # 3941 + 1 (the R3Y self row; the rework/carrier rows re-pinned in place)\n',
         '\nFINAL_ROWS = 3943      # 3942 + 1 (the R3Z self row; the r3y-v2/0046 row and carrier rows re-pinned in place)\n'),
        ("\nSH_ROWS_FINAL = 115    # 114 + this round's session row\n",
         "\nSH_ROWS_FINAL = 116    # 115 + this round's session row\n"),
        ('\nIT_ROWS = 103\n',
         '\nIT_ROWS = 104\n'),
        ('MF_R3Y_PREFIX = " P07-B25 B25 external-review rework (S-20261204-034"\n',
         'MF_R3Y_PREFIX = " P07-B25 B25 external-review rework (S-20261204-034"\n\n# ---- R3Z (the P07-B25 round-2 rework: self-test negatives + the\n# table-driven re-pin) constants, added by the R3Z round ----\nDIRRECT_R3Z_SESSION = "S-20261204-035"\nR3Z_ANCHOR = "2026-12-04T00:00:00Z"  # the R3Z production anchor (pre-committed; == the R3Y anchor value)\nR3Z_VAL002_FOLLOW = \'；executed_at 跟随 v91 快照（P07-B25 外审二轮整改自测补强登记）\'\nSNAP91_DESC = \'VAL-P06-002 验证记录（v91：P07-B25 外审二轮整改自测补强登记（r3y 0046 v1→v2 run_self_test 补合成负向用例（错误顺序/正确块/缺勘误 bullet/丢坐标）+report_findings 抽纯函数 _go_block_findings+IT 新增 ISSUE-P07-001（登记脚本膨胀表驱动收敛，OPEN）+VR 新增 VAL-P07-001..008 执行实测记录+BT/PT B25 行整改随注+十活载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）+0047 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）\'\nR3Z_CK_NEXT_PLAN = \'R3Z 外审二轮整改登记轮完成（P07-B25，S-20261204-035）：外审二轮有条件通过 @HEAD 746d12e 三项发现全落地。①r3y 0046 v1→v2 自测负向补强：report_findings 每文件 go 块检查抽纯函数 _go_block_findings（盘面行为不变），run_self_test 补真实负向用例 4 条（合成错误顺序块（Get 前置+旧注释形闸行）断言 findings 非空且含顺序违规、合成正确块断言空、缺勘误 bullet、丢坐标）——修复 v1 自测注释声称负向而代码仅正对照的缺陷（外审二轮发现①）。②登记脚本膨胀 ISSUE-P07-001 登记（OPEN，AUDIT_FINDING）：R3Z 已践行 (a) 表驱动重钉+共享 helper（单表+通用确定性 patcher，needle 唯一/spent-missing 即 FATAL）；(b) B26 开批轮引入 automation/scripts/p07_register_common.py 公共模块（登记行 bump/needle 审计/状态面更新统一入口），历史冻结载体源码不再改写。③VR 执行实测记录 VAL-P07-001..008：r3y v2 self-test/refusal/verify+r3z self-test/生产/verify+裸验证器（3943 行 PASS 0 drift）+gofmt 零输出，r3z 写盘后顺序终门逐项复核 rc 与关键输出片段（预演副本逐字节实测，真仓收口复跑比对确认）。下一步：待外审复审 R3Z（复审通过前不推进 B26——沿 B22/B23/B24/B25 约束先例）；通过后开 B26：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值），且 B26 开批轮须践行 ISSUE-P07-001 公共模块收敛；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）\'\nMF_R3Z_PREFIX = \' P07-B25 B25 external-review round-2 rework: the r3y v2 self-test negatives + the table-driven ten-carrier re-pin (S-20261204-035\'\nCK_R3Z_PREFIX = \' P07-B25 B25 外审二轮整改自测补强轮（S-20261204-035\'\nR3Z_B25_NOTE = \'；⑩外审二轮整改（S-20261204-035 R3Z 轮）：外审二轮有条件通过 @HEAD 746d12e，3 项发现全落地=r3y 0046 v2 自测负向补强（report_findings 抽纯函数 _go_block_findings+run_self_test 合成错误顺序/正确/缺 bullet/丢坐标 4 负向+正确正对照）+登记脚本膨胀 ISSUE-P07-001 登记（OPEN：(a) R3Z 表驱动重钉已践行 (b) B26 引入 p07_register_common.py 公共模块）+VR VAL-P07-001..008 执行实测记录（r3z 写盘后顺序终门逐一复核）；R3Z 表驱动十载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）；B26 仍锁（待 R3Z 复审通过）\'\nR3Y_V2_SUFFIX = \'；v2（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：run_self_test 补真实负向用例+report_findings 抽纯函数+终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3X_V3_SUFFIX = \'；v3（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3W_V4_SUFFIX = \'；v4（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3V_V5_SUFFIX = \'；v5（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3U_V6_SUFFIX = \'；v6（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3T_V7_SUFFIX = \'；v7（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3S_V8_SUFFIX = \'；v8（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3R_V9_SUFFIX = \'；v9（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3P_V10_SUFFIX = \'；v10（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3O_V11_SUFFIX = \'；v11（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\n'),
        ('    if self_row is None or self_row[10] != "9" or self_row[12] != DIRRECT_R3Y_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3P_V9_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v9 {DIRRECT_R3Y_SESSION} "\n                 "reg==disk state (the R3Y re-pin)")\n',
         '    if self_row is None or self_row[10] != "10" or self_row[12] != DIRRECT_R3Z_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3P_V10_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v10 {DIRRECT_R3Z_SESSION} "\n                 "reg==disk state (the R3Z re-pin)")\n'),
        ('    if ro is None or ro[10] != "10" or ro[12] != DIRRECT_R3Y_SESSION \\\n            or ro[6] != R3O_SCRIPT \\\n            or not ro[13].endswith(R3O_V10_SUFFIX) \\\n            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \\\n            or ro[8] != str(len(ro_blob)):\n        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v10 {DIRRECT_R3Y_SESSION} "\n                 "reg==disk state (the R3Y re-pin)")\n',
         '    if ro is None or ro[10] != "11" or ro[12] != DIRRECT_R3Z_SESSION \\\n            or ro[6] != R3O_SCRIPT \\\n            or not ro[13].endswith(R3O_V11_SUFFIX) \\\n            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \\\n            or ro[8] != str(len(ro_blob)):\n        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v11 {DIRRECT_R3Z_SESSION} "\n                 "reg==disk state (the R3Z re-pin)")\n'),
        ('            or MF_R3Y_PREFIX not in mf.get("notes", ""):\n',
         '            or MF_R3Z_PREFIX not in mf.get("notes", ""):\n'),
        ('            or not _v2[0][15].endswith(R3Y_VAL002_FOLLOW) \\\n            or R3X_VAL002_FOLLOW not in _v2[0][15]:\n',
         '            or not _v2[0][15].endswith(R3Z_VAL002_FOLLOW) \\\n            or R3Y_VAL002_FOLLOW not in _v2[0][15]:\n'),
        ('        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v90 follow state")\n',
         '        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v91 follow state")\n'),
        ('    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP90_DESC:\n',
         '    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP91_DESC:\n'),
        ('    if ck.get("last_session_id") != DIRRECT_R3Y_SESSION or not sh or not sh[-1] \\\n',
         '    if ck.get("last_session_id") != DIRRECT_R3Z_SESSION or not sh or not sh[-1] \\\n'),
        ('            or sh[-1][0] != DIRRECT_R3Y_SESSION:\n',
         '            or sh[-1][0] != DIRRECT_R3Z_SESSION:\n'),
        ('    if ck.get("next_session_plan") != R3Y_CK_NEXT_PLAN:\n',
         '    if ck.get("next_session_plan") != R3Z_CK_NEXT_PLAN:\n'),
        ('                 "P07-B25 (the R3X delivery flip, kept by the R3Y rework)")\n',
         '                 "P07-B25 (the R3X delivery flip, kept by the R3Y/R3Z reworks)")\n'),
        ('            or it[-1][0] != "ISSUE-P06-061" \\\n',
         '            or it[-1][0] != "ISSUE-P07-001" \\\n'),
        ('        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")\n',
         '        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")\n    s35 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3Z_SESSION]\n    if len(s35) != 1 or s35[0][4] != "P07-B25" \\\n            or s35[0][3] != "P07" or s35[0][1] != "2026-12-04" \\\n            or s35[0][8] != "0":\n        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Z_SESSION} session row missing/drifted")\n'),
        ('    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0046":\n        sys.exit(f"VERIFY FAIL: registry not at the R3Y terminal state (the R3Y re-pin target) "\n                 f"(rows={len(ar) - 1}, tail="\n                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / {SELF_ART})")\n',
         '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0047":\n        sys.exit(f"VERIFY FAIL: registry not at the R3Z terminal state (the R3Z re-pin target) "\n                 f"(rows={len(ar) - 1}, tail="\n                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / \\"ART-P07-0047\\")")\n'),
        ('\nCARRIERS = (\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_V2_SUFFIX, "1"),\n)\n',
         '\nCARRIERS = (\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_V2_SUFFIX, "2"),\n)\n'),
        ('    print(f"R3P VERIFY PASS: the B22 batch-1 external-review remediation "\n          f"closed — the intid.go RequestIdString comma-ok block -> the "\n          f"single-value form (the asm @0xd17778 evidence chain, the review "\n          f"item 1); the NEW behavior test {INTID_TEST_GO} (ART-P07-0037, the "\n          f"review item 3); MOD-006.json + FP notes errata (the review item 4); "\n          f"the same-class screening recorded (the review item 2, no deviation); "\n          f"0031/0033 at v5 + 0036 v10/0038 v9 (the R3Y re-pin) reg==disk; the self row ART-P07-0038 (v9, "\n          f"reg==disk); registry {FINAL_ROWS} rows tail \\"ART-P07-0046\\"; 036 "\n          f"v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift); checkpoint "\n          f"pointer {DIRRECT_R3Y_SESSION} == the session_history tail ({SH_ROWS_FINAL} "\n          f"rows) with last_completed_task_id=P07-B25 (the R3X delivery "\n          f"flip, kept by the R3Y rework); the B22 re-review PASSED "\n          f"(B23 delivered by R3T); R3N and earlier carriers byte-untouched "\n          f"(R3M at v6, frozen, audited zero-touch in the R3Y rework); "\n          f"log.go/MOD-008.json zero-touch; the depth-switch "\n          f"semantics unchanged (shallow: this verify spawns nothing below; "\n          f"full: the 2-tuple R3O+R3N); gofmt -l zero output; go build BLOCKED "\n          f"(go.sum + DEP-082 — R07/P09, recorded not claimed); bare validator "\n          f"0 drift against {ROOT}")',
         '    print(f"R3P VERIFY PASS: the B22 batch-1 external-review remediation "\n          f"closed — the intid.go RequestIdString comma-ok block -> the "\n          f"single-value form (the asm @0xd17778 evidence chain, the review "\n          f"item 1); the NEW behavior test {INTID_TEST_GO} (ART-P07-0037, the "\n          f"review item 3); MOD-006.json + FP notes errata (the review item 4); "\n          f"the same-class screening recorded (the review item 2, no deviation); "\n          f"0031/0033 at v5 + 0036 v11/0038 v10 (the R3Z re-pin) reg==disk; the self row ART-P07-0038 (v10, "\n          f"reg==disk); registry {FINAL_ROWS} rows tail \\"ART-P07-0047\\"; 036 "\n          f"v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift); checkpoint "\n          f"pointer {DIRRECT_R3Z_SESSION} == the session_history tail ({SH_ROWS_FINAL} "\n          f"rows) with last_completed_task_id=P07-B25 (the R3X delivery "\n          f"flip, kept by the R3Y/R3Z reworks); the B22 re-review PASSED "\n          f"(B23 delivered by R3T); R3N and earlier carriers byte-untouched "\n          f"(R3M at v6, frozen, audited zero-touch in the R3Y/R3Z reworks); "\n          f"log.go/MOD-008.json zero-touch; the depth-switch "\n          f"semantics unchanged (shallow: this verify spawns nothing below; "\n          f"full: the 2-tuple R3O+R3N); gofmt -l zero output; go build BLOCKED "\n          f"(go.sum + DEP-082 — R07/P09, recorded not claimed); bare validator "\n          f"0 drift against {ROOT}")'),
    ]),
    ('automation/scripts/p07_dirrect_r3o_register.py', [
        ('\nSNAP_VER_NEW = "90"\n',
         '\nSNAP_VER_NEW = "91"\n'),
        ('\nFINAL_ROWS = 3942      # 3941 + 1 (the R3Y self row; the rework/carrier rows re-pinned in place)\n',
         '\nFINAL_ROWS = 3943      # 3942 + 1 (the R3Z self row; the r3y-v2/0046 row and carrier rows re-pinned in place)\n'),
        ("\nSH_ROWS_FINAL = 115    # 114 + this round's session row\n",
         "\nSH_ROWS_FINAL = 116    # 115 + this round's session row\n"),
        ('\nIT_ROWS = 103\n',
         '\nIT_ROWS = 104\n'),
        ('MF_R3Y_PREFIX = " P07-B25 B25 external-review rework (S-20261204-034"\n',
         'MF_R3Y_PREFIX = " P07-B25 B25 external-review rework (S-20261204-034"\n\n# ---- R3Z (the P07-B25 round-2 rework: self-test negatives + the\n# table-driven re-pin) constants, added by the R3Z round ----\nDIRRECT_R3Z_SESSION = "S-20261204-035"\nR3Z_ANCHOR = "2026-12-04T00:00:00Z"  # the R3Z production anchor (pre-committed; == the R3Y anchor value)\nR3Z_VAL002_FOLLOW = \'；executed_at 跟随 v91 快照（P07-B25 外审二轮整改自测补强登记）\'\nSNAP91_DESC = \'VAL-P06-002 验证记录（v91：P07-B25 外审二轮整改自测补强登记（r3y 0046 v1→v2 run_self_test 补合成负向用例（错误顺序/正确块/缺勘误 bullet/丢坐标）+report_findings 抽纯函数 _go_block_findings+IT 新增 ISSUE-P07-001（登记脚本膨胀表驱动收敛，OPEN）+VR 新增 VAL-P07-001..008 执行实测记录+BT/PT B25 行整改随注+十活载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）+0047 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）\'\nR3Z_CK_NEXT_PLAN = \'R3Z 外审二轮整改登记轮完成（P07-B25，S-20261204-035）：外审二轮有条件通过 @HEAD 746d12e 三项发现全落地。①r3y 0046 v1→v2 自测负向补强：report_findings 每文件 go 块检查抽纯函数 _go_block_findings（盘面行为不变），run_self_test 补真实负向用例 4 条（合成错误顺序块（Get 前置+旧注释形闸行）断言 findings 非空且含顺序违规、合成正确块断言空、缺勘误 bullet、丢坐标）——修复 v1 自测注释声称负向而代码仅正对照的缺陷（外审二轮发现①）。②登记脚本膨胀 ISSUE-P07-001 登记（OPEN，AUDIT_FINDING）：R3Z 已践行 (a) 表驱动重钉+共享 helper（单表+通用确定性 patcher，needle 唯一/spent-missing 即 FATAL）；(b) B26 开批轮引入 automation/scripts/p07_register_common.py 公共模块（登记行 bump/needle 审计/状态面更新统一入口），历史冻结载体源码不再改写。③VR 执行实测记录 VAL-P07-001..008：r3y v2 self-test/refusal/verify+r3z self-test/生产/verify+裸验证器（3943 行 PASS 0 drift）+gofmt 零输出，r3z 写盘后顺序终门逐项复核 rc 与关键输出片段（预演副本逐字节实测，真仓收口复跑比对确认）。下一步：待外审复审 R3Z（复审通过前不推进 B26——沿 B22/B23/B24/B25 约束先例）；通过后开 B26：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值），且 B26 开批轮须践行 ISSUE-P07-001 公共模块收敛；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）\'\nMF_R3Z_PREFIX = \' P07-B25 B25 external-review round-2 rework: the r3y v2 self-test negatives + the table-driven ten-carrier re-pin (S-20261204-035\'\nCK_R3Z_PREFIX = \' P07-B25 B25 外审二轮整改自测补强轮（S-20261204-035\'\nR3Z_B25_NOTE = \'；⑩外审二轮整改（S-20261204-035 R3Z 轮）：外审二轮有条件通过 @HEAD 746d12e，3 项发现全落地=r3y 0046 v2 自测负向补强（report_findings 抽纯函数 _go_block_findings+run_self_test 合成错误顺序/正确/缺 bullet/丢坐标 4 负向+正确正对照）+登记脚本膨胀 ISSUE-P07-001 登记（OPEN：(a) R3Z 表驱动重钉已践行 (b) B26 引入 p07_register_common.py 公共模块）+VR VAL-P07-001..008 执行实测记录（r3z 写盘后顺序终门逐一复核）；R3Z 表驱动十载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）；B26 仍锁（待 R3Z 复审通过）\'\nR3Y_V2_SUFFIX = \'；v2（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：run_self_test 补真实负向用例+report_findings 抽纯函数+终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3X_V3_SUFFIX = \'；v3（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3W_V4_SUFFIX = \'；v4（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3V_V5_SUFFIX = \'；v5（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3U_V6_SUFFIX = \'；v6（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3T_V7_SUFFIX = \'；v7（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3S_V8_SUFFIX = \'；v8（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3R_V9_SUFFIX = \'；v9（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3P_V10_SUFFIX = \'；v10（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\nR3O_V11_SUFFIX = \'；v11（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算\'\n'),
        ('    if self_row is None or self_row[10] != "10" or self_row[12] != DIRRECT_R3Y_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3O_V10_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v10 {DIRRECT_R3Y_SESSION} "\n                 "reg==disk state (the R3Y re-pin)")\n',
         '    if self_row is None or self_row[10] != "11" or self_row[12] != DIRRECT_R3Z_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3O_V11_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v11 {DIRRECT_R3Z_SESSION} "\n                 "reg==disk state (the R3Z re-pin)")\n'),
        ('            or MF_R3Y_PREFIX not in mf.get("notes", ""):\n',
         '            or MF_R3Z_PREFIX not in mf.get("notes", ""):\n'),
        ('            or not _v2[0][15].endswith(R3Y_VAL002_FOLLOW) \\\n            or R3X_VAL002_FOLLOW not in _v2[0][15]:\n',
         '            or not _v2[0][15].endswith(R3Z_VAL002_FOLLOW) \\\n            or R3Y_VAL002_FOLLOW not in _v2[0][15]:\n'),
        ('        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v90 follow state")\n',
         '        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v91 follow state")\n'),
        ('    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP90_DESC:\n',
         '    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP91_DESC:\n'),
        ('    if ck.get("last_session_id") != DIRRECT_R3Y_SESSION or not sh or not sh[-1] \\\n',
         '    if ck.get("last_session_id") != DIRRECT_R3Z_SESSION or not sh or not sh[-1] \\\n'),
        ('            or sh[-1][0] != DIRRECT_R3Y_SESSION:\n',
         '            or sh[-1][0] != DIRRECT_R3Z_SESSION:\n'),
        ('    if ck.get("next_session_plan") != R3Y_CK_NEXT_PLAN:\n',
         '    if ck.get("next_session_plan") != R3Z_CK_NEXT_PLAN:\n'),
        ('                 "P07-B25 (the R3X delivery flip, kept by the R3Y rework)")\n',
         '                 "P07-B25 (the R3X delivery flip, kept by the R3Y/R3Z reworks)")\n'),
        ('            or it[-1][0] != "ISSUE-P06-061" \\\n',
         '            or it[-1][0] != "ISSUE-P07-001" \\\n'),
        ('        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")\n',
         '        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")\n    s35 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3Z_SESSION]\n    if len(s35) != 1 or s35[0][4] != "P07-B25" \\\n            or s35[0][3] != "P07" or s35[0][1] != "2026-12-04" \\\n            or s35[0][8] != "0":\n        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Z_SESSION} session row missing/drifted")\n'),
        ('    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0046":\n        sys.exit(f"VERIFY FAIL: registry not at the R3Y terminal state "\n                 f"(rows={len(ar) - 1}, tail="\n                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / {SELF_ART})")\n',
         '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0047":\n        sys.exit(f"VERIFY FAIL: registry not at the R3Z terminal state "\n                 f"(rows={len(ar) - 1}, tail="\n                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / \\"ART-P07-0047\\")")\n'),
        ('\nCARRIERS = (\n    (R3N_SELF_ART, R3N_SCRIPT, R3N_V2_SUFFIX, "1"),\n)\n',
         '\nCARRIERS = (\n    (R3N_SELF_ART, R3N_SCRIPT, R3N_V2_SUFFIX, "2"),\n)\n'),
        ('    print(f"R3O VERIFY PASS: the R3N s24 col4 erratum closed — zero "\n          f"deliverables, zero function touch; the R3N row ART-P07-0035 v2 "\n          f"(the s24 col4 expectation TASK -> BATCH; the R3N_V2_SUFFIX "\n          f"appended, reg==disk); the self row ART-P07-0036 (v10, reg==disk, the R3Y re-pin); "\n          f"the untouched carriers 0017..0029+0035 byte-pinned (0034 follows its re-pinned row, "\n          f"R3N-era rows; the FROZEN face 0014/0015/0016 byte-pinned; the "\n          f"R3N source carries \'s24[0][4] != BATCH\'; §12 scan zero hits; "\n          f"registry {FINAL_ROWS} rows tail \\"ART-P07-0046\\"; 036 v{SNAP_VER_NEW} "\n          f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer {DIRRECT_R3Y_SESSION} == "\n          f"the session_history tail ({SH_ROWS_FINAL} rows) with "\n          f"last_completed_task_id=P07-B25 (the R3X delivery flip, kept by "\n          f"the R3Y rework); B23+B24+B25 COMPLETED rows; "\n          f"FP R06 {FP_R06_NEW} (the B25 delivery); VAL-P06-002 following "\n          f"v{SNAP_VER_NEW}; issue_tracker {IT_ROWS} rows untouched (061 "\n          f"OPEN); go build BLOCKED (go.sum + DEP-082 — R07/P09, recorded not "\n          f"claimed); the depth-switch semantics unchanged (shallow: this "\n          f"verify spawns nothing below; full: the 2-tuple R3N+R3M); bare "\n          f"validator 0 drift against {ROOT}")',
         '    print(f"R3O VERIFY PASS: the R3N s24 col4 erratum closed — zero "\n          f"deliverables, zero function touch; the R3N row ART-P07-0035 v2 "\n          f"(the s24 col4 expectation TASK -> BATCH; the R3N_V2_SUFFIX "\n          f"appended, reg==disk); the self row ART-P07-0036 (v11, reg==disk, the R3Z re-pin); "\n          f"the untouched carriers 0017..0029+0035 byte-pinned (0034 follows its re-pinned row, "\n          f"R3N-era rows; the FROZEN face 0014/0015/0016 byte-pinned; the "\n          f"R3N source carries \'s24[0][4] != BATCH\'; §12 scan zero hits; "\n          f"registry {FINAL_ROWS} rows tail \\"ART-P07-0047\\"; 036 v{SNAP_VER_NEW} "\n          f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer {DIRRECT_R3Z_SESSION} == "\n          f"the session_history tail ({SH_ROWS_FINAL} rows) with "\n          f"last_completed_task_id=P07-B25 (the R3X delivery flip, kept by "\n          f"the R3Y/R3Z reworks); B23+B24+B25 COMPLETED rows; "\n          f"FP R06 {FP_R06_NEW} (the B25 delivery); VAL-P06-002 following "\n          f"v{SNAP_VER_NEW}; issue_tracker {IT_ROWS} rows (061 OPEN + ISSUE-P07-001 "\n          f"OPEN); go build BLOCKED (go.sum + DEP-082 — R07/P09, recorded not "\n          f"claimed); the depth-switch semantics unchanged (shallow: this "\n          f"verify spawns nothing below; full: the 2-tuple R3N+R3M); bare "\n          f"validator 0 drift against {ROOT}")'),
    ]),
]

# (aid, path, want_pre_v, pre_round_desc_tail) — the pre-round carrier rows;
# 0046 (r3y) is handled separately: v1 with the EXPECTED bare-validator drift
# (its disk bytes are the out-of-band v2 edit).
CARRIERS = (
    (R3X_SELF_ART, R3X_SCRIPT, "2", R3X_PRE_TAIL),
    (R3W_SELF_ART, R3W_SCRIPT, "3", R3W_PRE_TAIL),
    (R3V_SELF_ART, R3V_SCRIPT, "4", R3V_PRE_TAIL),
    (R3U_SELF_ART, R3U_SCRIPT, "5", R3U_PRE_TAIL),
    (R3T_SELF_ART, R3T_SCRIPT, "6", R3T_PRE_TAIL),
    (R3S_SELF_ART, R3S_SCRIPT, "7", R3S_PRE_TAIL),
    (R3R_SELF_ART, R3R_SCRIPT, "8", R3R_PRE_TAIL),
    (R3P_SELF_ART, R3P_SCRIPT, "9", R3P_PRE_TAIL),
    (R3O_SELF_ART, R3O_SCRIPT, "10", R3O_PRE_TAIL),
)
POST_SUFFIX = {R3Y_SELF_ART: R3Y_V2_SUFFIX,
               R3X_SELF_ART: R3X_V3_SUFFIX,
               R3W_SELF_ART: R3W_V4_SUFFIX,
               R3V_SELF_ART: R3V_V5_SUFFIX,
               R3U_SELF_ART: R3U_V6_SUFFIX,
               R3T_SELF_ART: R3T_V7_SUFFIX,
               R3S_SELF_ART: R3S_V8_SUFFIX,
               R3R_SELF_ART: R3R_V9_SUFFIX,
               R3P_SELF_ART: R3P_V10_SUFFIX,
               R3O_SELF_ART: R3O_V11_SUFFIX}

# the spent-needle markers the production precheck refuses on
CARRIER_SPENT_MARKERS = {
    path: ("DIRRECT_R3Z_SESSION",)
    for path, _patches in PATCH_TABLE
}

# the r3y-round rework rows (stay v2, zero-touch this round)
REWORK_ROWS = (
    ("ART-P06-2330", "analysis/function_reports/FUNC-0xd1a8e0/analysis.md", D33x_V2_SUFFIX),
    ("ART-P06-2340", "analysis/function_reports/FUNC-0xd1aa60/analysis.md", D33x_V2_SUFFIX),
    ("ART-P06-2370", "analysis/function_reports/FUNC-0xd1aee0/analysis.md", D33x_V2_SUFFIX),
    ("ART-P06-2331", "analysis/function_reports/FUNC-0xd1a8e0/metadata.json", D33m_V2_SUFFIX),
    ("ART-P06-2341", "analysis/function_reports/FUNC-0xd1aa60/metadata.json", D33m_V2_SUFFIX),
    ("ART-P06-2371", "analysis/function_reports/FUNC-0xd1aee0/metadata.json", D33m_V2_SUFFIX),
)
# the untouched report faces: (aid, rel, want_v) — reg==disk zero-touch pins
REPORT_STABLE_ROWS = (
    ("ART-P06-2100", "analysis/function_reports/FUNC-0xd18660/analysis.md", "2"),
    ("ART-P06-2110", "analysis/function_reports/FUNC-0xd187e0/analysis.md", "1"),
    ("ART-P06-2305", "analysis/function_reports/FUNC-0xd1a520/analysis.md", "1"),
    ("ART-P06-2310", "analysis/function_reports/FUNC-0xd1a5e0/analysis.md", "1"),
    ("ART-P06-2320", "analysis/function_reports/FUNC-0xd1a760/analysis.md", "1"),
    ("ART-P06-2325", "analysis/function_reports/FUNC-0xd1a820/analysis.md", "1"),
    ("ART-P06-2099", "analysis/function_reports/FUNC-0xd18660/pseudocode_ghidra.c", "1"),
    ("ART-P06-2109", "analysis/function_reports/FUNC-0xd187e0/pseudocode_ghidra.c", "1"),
    ("ART-P06-2304", "analysis/function_reports/FUNC-0xd1a520/pseudocode_ghidra.c", "1"),
    ("ART-P06-2309", "analysis/function_reports/FUNC-0xd1a5e0/pseudocode_ghidra.c", "1"),
    ("ART-P06-2319", "analysis/function_reports/FUNC-0xd1a760/pseudocode_ghidra.c", "1"),
    ("ART-P06-2324", "analysis/function_reports/FUNC-0xd1a820/pseudocode_ghidra.c", "1"),
    ("ART-P06-2329", "analysis/function_reports/FUNC-0xd1a8e0/pseudocode_ghidra.c", "1"),
    ("ART-P06-2339", "analysis/function_reports/FUNC-0xd1aa60/pseudocode_ghidra.c", "1"),
    ("ART-P06-2369", "analysis/function_reports/FUNC-0xd1aee0/pseudocode_ghidra.c", "1"),
    ("ART-P06-2328", "analysis/function_reports/FUNC-0xd1a8e0/disassembly.asm", "1"),
    ("ART-P06-2332", "analysis/function_reports/FUNC-0xd1a8e0/evidence.json", "1"),
    ("ART-P06-2338", "analysis/function_reports/FUNC-0xd1aa60/disassembly.asm", "1"),
    ("ART-P06-2342", "analysis/function_reports/FUNC-0xd1aa60/evidence.json", "1"),
    ("ART-P06-2368", "analysis/function_reports/FUNC-0xd1aee0/disassembly.asm", "1"),
    ("ART-P06-2372", "analysis/function_reports/FUNC-0xd1aee0/evidence.json", "1"),
)
UNTOUCHED_IDS = ("ART-P07-0017", "ART-P07-0018", "ART-P07-0019", "ART-P07-0020",
                 "ART-P07-0021", "ART-P07-0022", "ART-P07-0023", "ART-P07-0024",
                 "ART-P07-0025", "ART-P07-0026", "ART-P07-0027", "ART-P07-0028",
                 "ART-P07-0029", "ART-P07-0035")
FROZEN = (("ART-P07-0014", B21_SCRIPT),
          ("ART-P07-0015", "automation/scripts/p07_b21_r1_register.py"),
          ("ART-P07-0016", "automation/scripts/p07_b21_r2_register.py"))
STABLE_ROWS = (
    ("ART-P07-0030", LOG_GO, "1"),
    ("ART-P07-0031", INTID_GO, "5"),
    ("ART-P07-0032", MOD008_JSON, "1"),
    ("ART-P07-0033", MOD006_JSON, "5"),
    ("ART-P07-0037", INTID_TEST_GO, "5"),
)
# the ten patched carriers whose --self-test joins the post-write gate sweep
GATE_SELF_TEST_SWEEP = (SCRIPT_REL, R3Y_SCRIPT, R3X_SCRIPT, R3W_SCRIPT,
                        R3V_SCRIPT, R3U_SCRIPT, R3T_SCRIPT, R3S_SCRIPT,
                        R3R_SCRIPT, R3P_SCRIPT, R3O_SCRIPT)


# ---------------------- the reworked report face ------------------------------

def _go_block_findings(fid, block_text, full_text, gate_coord, get_coord,
                       want_bullet):
    """Pure per-file go-block checker (kept byte-identical to the r3y v2
    extraction; r3z only re-asserts it)."""
    out = []
    b = block_text
    ci = b.find("util.ContextIsNil(c)")
    ge = b.find(".Get(")
    if ci == -1 or ge == -1 or ci > ge:
        out.append(f"{fid}: the go block still puts Get before the "
                   "ContextIsNil gate (or a member is missing)")
    if "if util.ContextIsNil(c) {" not in b:
        out.append(f"{fid}: the front if-gate block missing")
    if "// ContextIsNil(c) 前置闸：" in b:
        out.append(f"{fid}: the old comment-form gate line survives")
    if gate_coord not in b or get_coord not in b:
        out.append(f"{fid}: a pinned coordinate lost ({gate_coord}/{get_coord})")
    if want_bullet not in full_text:
        out.append(f"{fid}: the erratum bullet missing")
    return out


def report_findings():
    """The live rework-face checks (the 6 rows stay at their r3y v2 state)."""
    out = []
    for fid, aid in (("FUNC-0xd1a8e0", "ART-P06-2330"),
                     ("FUNC-0xd1aa60", "ART-P06-2340"),
                     ("FUNC-0xd1aee0", "ART-P06-2370")):
        base = f"{ROOT}/analysis/function_reports/{fid}"
        t = open(f"{base}/analysis.md", encoding="utf-8").read()
        blocks = re.findall(r"```go\n(.*?)```", t, re.S)
        if len(blocks) != 1:
            out.append(f"{fid}: {len(blocks)} go blocks != 1")
            continue
        want_bullet = f"- 勘误（S-20261204-034，B25 外审复审整改，{aid} v2）："
        out.extend(_go_block_findings(fid, blocks[0], t,
                                      {"FUNC-0xd1a8e0": "0x00d1a900",
                                       "FUNC-0xd1aa60": "0x00d1aa80",
                                       "FUNC-0xd1aee0": "0x00d1af00"}[fid],
                                      {"FUNC-0xd1a8e0": "0x00d1a923",
                                       "FUNC-0xd1aa60": "0x00d1aaa3",
                                       "FUNC-0xd1aee0": "0x00d1af23"}[fid],
                                      want_bullet))
        m = json.load(open(f"{base}/metadata.json", encoding="utf-8"))
        d = open(f"{base}/analysis.md", "rb").read()
        if m.get("files", {}).get("analysis.md") != \
                {"size": len(d), "sha256": hashlib.sha256(d).hexdigest()}:
            out.append(f"{fid}: metadata.json files.analysis.md not at the "
                       "live-bytes pin")
    return out


# --------------------------- registry row bumps -------------------------------

def bump_in_place_row(rows, aid, rel, T, blob_new, suffix, want_pre_v,
                      tag="R3Z"):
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


# ---------------------- the tracking-file builders ----------------------------

def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    v2i = [i for i, r in enumerate(out[1:], 1) if r and r[0] == VAL002]
    if len(v2i) != 1:
        sys.exit(f"FATAL: {VAL002} rows {len(v2i)} != 1")
    r = out[v2i[0]]
    if R3Z_VAL002_FOLLOW in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v91 marker already present (target spent)")
    if not r[15].endswith(R3Y_VAL002_FOLLOW):
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} not at the R3Y tail (drifted)")
    r[14] = T
    r[15] = r[15] + R3Z_VAL002_FOLLOW
    have = {x[0] for x in out[1:] if x}
    for vid, _name, _exp, _act, _marker in VR_ROWS_SPEC:
        if vid in have:
            sys.exit(f"PRE-WRITE REFUSAL: {vid} already present")
    for vid, name, exp, act, _marker in VR_ROWS_SPEC:
        out.append([vid, "STATIC_CONSISTENCY", "ARTIFACT", SELF_ART, name,
                    VR_ENV, BINARY_ID, "-", exp, act, "PASS", "-", "",
                    f"{R3Y_SELF_ART};{SELF_ART}", T,
                    "实测结果；预演副本逐字节实测，真仓收口复跑比对确认"])
    return out


def build_it(it_rows, T, want_rows=IT_ROWS_PRE):
    out = [r[:] for r in it_rows]
    if len(out) - 1 != want_rows:
        sys.exit(f"PRE-WRITE REFUSAL: issue_tracker rows {len(out) - 1} != "
                 f"{IT_ROWS_PRE}")
    if any(r and r[0] == "ISSUE-P07-001" for r in out[1:]):
        sys.exit("PRE-WRITE REFUSAL: ISSUE-P07-001 already present")
    tail = out[-1]
    if not tail or tail[0] != "ISSUE-P06-061" or tail[8] != "OPEN" \
            or tail[14] != tail[15]:
        sys.exit("PRE-WRITE REFUSAL: issue_tracker tail drifted")
    row = IT_NEW_ROW[:]
    row[14] = T
    row[15] = T
    out.append(row)
    return out


def build_ck(c, T):
    if c.get("last_session_id") != DIRRECT_R3Y_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_session_id "
                 f"{c.get('last_session_id')!r} != {DIRRECT_R3Y_SESSION!r} (target spent)")
    if c.get("last_completed_task_id") != BATCH \
            or c.get("status") != "P07_IN_PROGRESS" \
            or c.get("current_phase") != "P07_IN_PROGRESS" \
            or c.get("current_batch_id") != BATCH \
            or c.get("current_module_id") != "MOD-006":
        sys.exit("PRECONDITION REFUSAL: checkpoint untouched keys drifted")
    if c.get("last_checkpoint_time") != R3Y_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_checkpoint_time "
                 f"{c.get('last_checkpoint_time')!r} != {R3Y_ANCHOR!r}")
    if CK_R3Z_PREFIX in c.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: checkpoint R3Z paragraph already present")
    if c.get("next_session_plan") != R3Y_CK_NEXT_PLAN:
        sys.exit("PRE-WRITE REFUSAL: checkpoint next_session_plan drifted")
    new_c = dict(c)
    # the erratum keeps: last_completed_task_id STAYS P07-B25 and the batch
    # pointer STAYS P07-B25 (no B26 opening before the re-review passes)
    new_c["last_session_id"] = SESSION
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = R3Z_CK_NEXT_PLAN
    ids = list(c.get("open_issue_ids") or [])
    if "ISSUE-P07-001" in ids:
        sys.exit("PRE-WRITE REFUSAL: ck open_issue_ids already lists ISSUE-P07-001")
    ids.append("ISSUE-P07-001")
    new_c["open_issue_ids"] = ids
    new_c["notes"] = new_c.get("notes", "") + CK_R3Z_NOTE.replace("{T}", T)
    return new_c


def build_mf(m, T):
    if m.get("status") != MF_STATUS_OK:
        sys.exit(f"PRE-WRITE REFUSAL: manifest status {m.get('status')!r} != "
                 f"{MF_STATUS_OK!r} (must stay)")
    if MF_R3Z_PREFIX in m.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: manifest R3Z paragraph already present")
    if m.get("binary_id") != BINARY_ID:
        sys.exit("PRE-WRITE REFUSAL: manifest binary_id drift")
    new_m = dict(m)
    new_m["notes"] = new_m.get("notes", "") + MF_R3Z_NOTE.replace("{T}", T)
    return new_m


def build_sh(sh_rows, T):
    if any(r and r[0] == SESSION for r in sh_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: session_history {SESSION} row already "
                 "present (target spent)")
    if not sh_rows or not sh_rows[-1] or sh_rows[-1][0] != DIRRECT_R3Y_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{(sh_rows[-1][0] if sh_rows and sh_rows[-1] else None)!r} "
                 f"!= {DIRRECT_R3Y_SESSION!r}")
    row = [SESSION, "2026-12-04", SH_ROW_GOAL, "P07", TASK,
           SH_ROW_FIDS,
           SH_ROW_WORK.replace("{T}", T),
           SH_ROW_ARTS,
           "0", "0", "0", "tracking/session/session_checkpoint.json",
           SH_ROW_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return sh_rows + [row]


def build_bt_note(bt_rows):
    """The P07-B25 row stays COMPLETED; only the note gains the appended
    round-2 rework record."""
    out = [r[:] for r in bt_rows]
    idx = [i for i, r in enumerate(out[1:], 1) if r and r[0] == BATCH]
    if len(idx) != 1:
        sys.exit(f"FATAL: batch_tasks {BATCH} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[10] != "COMPLETED" or r[9] != "1" or r[11] != "S-20261201-032/033":
        sys.exit(f"PRE-WRITE REFUSAL: batch_tasks {BATCH} not at the R3X "
                 f"closure state ({r[10]!r}/{r[9]!r}/{r[11]!r} - target spent)")
    if R3Z_B25_NOTE in (r[15] or ""):
        sys.exit("PRE-WRITE REFUSAL: batch_tasks B25 R3Z note already present")
    if not (r[15] or "").endswith(R3Y_B25_NOTE):
        sys.exit("PRE-WRITE REFUSAL: batch_tasks B25 note tail drifted")
    r[15] = r[15] + R3Z_B25_NOTE
    return out


def build_pt_note(pt_rows):
    out = [r[:] for r in pt_rows]
    idx = [i for i, r in enumerate(out[1:], 1) if r and r[0] == BATCH]
    if len(idx) != 1:
        sys.exit(f"FATAL: project_tasks {BATCH} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[6] != "COMPLETED" or r[13] != R3Y_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: project_tasks {BATCH} not at the R3Y "
                 f"note state ({r[6]!r}/{r[13]!r} - target spent)")
    if R3Z_B25_NOTE in (r[14] or ""):
        sys.exit("PRE-WRITE REFUSAL: project_tasks B25 R3Z note already present")
    if not (r[14] or "").endswith(R3Y_B25_NOTE):
        sys.exit("PRE-WRITE REFUSAL: project_tasks B25 note tail drifted")
    r[14] = r[14] + R3Z_B25_NOTE
    return out


# ---------------------- the delivered-plane checks ----------------------------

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
    s6 = out["MOD-006"].get("summary")
    if s6 != {"total": 88, "implemented": 46, "placeholder": 0}:
        sys.exit(f"FATAL: MOD-006 summary drift {s6!r} (expected total=88/implemented=46/placeholder=0)")
    s8 = out["MOD-008"].get("summary")
    if s8 != {"total": 5, "implemented": 5, "placeholder": 0}:
        sys.exit(f"FATAL: MOD-008 summary drift {s8!r}")
    return out


def deliverable_findings(reg_byid=None):
    """The delivered plane is ZERO-TOUCH this round; the checks re-run so a
    regression cannot slip past."""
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
    if ", ok := " in itext and re.search(r", ok := \w+\.\(", itext):
        out.append("intid.go: an unevidenced comma-ok type assertion survives")
    if "return v.(string)" not in itext or "return v.(bool)" not in itext \
            or "return v.(int)" not in itext:
        out.append("intid.go: the single-value assertion forms missing")
    nfunc = len(re.findall(r"^func [A-Z]", itext, re.M))
    if nfunc != 46:
        out.append(f"intid.go: {nfunc} exported function declarations != 46")
    mods = load_mappings()
    log_text = open(f"{ROOT}/{LOG_GO}", encoding="utf-8").read()
    m8 = mods["MOD-008"]
    m8_notes = " ".join(str(x.get("notes", "")) for x in m8["mappings"]) \
        + " " + json.dumps(m8.get("deviations_from_task_brief", []), ensure_ascii=False)
    if not (("ISSUE-P06-059" in log_text) and ("ISSUE-P06-059" in m8_notes)):
        out.append("ISSUE-P06-059 reference missing in the source comment or the MOD-008 mapping notes")
    for grel, text in ((INTID_GO, itext),
                       (LOG_GO, log_text)):
        for line in text.splitlines():
            if "Reconstruction of FUNC-" in line:
                if not ("(P06-B" in line and "evidence:" in line and "R-state:" in line):
                    out.append(f"{grel}: incomplete Reconstruction header: {line.strip()[:90]}")
    ttext = open(f"{ROOT}/{INTID_TEST_GO}", encoding="utf-8").read()
    if "func TestHttpCodeInt(" not in ttext:
        out.append(f"{INTID_TEST_GO}: the B25 divergence test TestHttpCodeInt missing")
    if "runtime.Error" not in ttext or "interface conversion" not in ttext:
        out.append(f"{INTID_TEST_GO}: the wantPanic runtime.Error/interface-conversion "
                   "assertions missing (the R3R review item 2)")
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


# ------------------------------- production ----------------------------------

def run_production(T):
    global B21, B21_DELIVERABLES
    B21 = _load_carrier(f"{ROOT}/{B21_SCRIPT}")
    B21_DELIVERABLES = B21.DELIVERABLES
    ar0 = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard (BEFORE all preconditions) ----
    # NOTE: the r3y v2 source is pre-written on disk out-of-band — the guard
    # keys on REGISTRY ROW existence (the R3P-era lesson), never file state.
    hits = []
    if any(a in byid for a in ART_IDS):
        hits.append("artifact_registry: " + "/".join(a for a in ART_IDS if a in byid))
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_R3Z_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R3Z paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R3Z_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R3Z paragraph already present")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and R3Z_VAL002_FOLLOW in _v2m[0][15]:
        hits.append(f"validation_results: {VAL002} v91 marker already present")
    if any(r and r[0].startswith("VAL-P07-") for r in _vr0[1:]):
        hits.append("validation_results: VAL-P07 rows already present")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _r036_0 = byid.get(SNAP_ROW)
    if _r036_0 is not None and _r036_0[10] == SNAP_VER_NEW:
        hits.append(f"artifact_registry: {SNAP_ROW} already at v{SNAP_VER_NEW}")
    _it0g = read_csv(f"{ROOT}/{IT}")
    assert_cols(_it0g, 17, "issue_tracker(guard)")
    if any(r and r[0] == "ISSUE-P07-001" for r in _it0g[1:]):
        hits.append("issue_tracker: ISSUE-P07-001 already present")
    _bt0g = read_csv(f"{ROOT}/{BT}")
    assert_cols(_bt0g, 16, "batch_tasks(guard)")
    _b25g = [r for r in _bt0g[1:] if r and r[0] == BATCH]
    if _b25g and R3Z_B25_NOTE in (_b25g[0][15] or ""):
        hits.append(f"batch_tasks: {BATCH} already carries the R3Z note")
    _pt0g = read_csv(f"{ROOT}/{PT}")
    assert_cols(_pt0g, 15, "project_tasks(guard)")
    _p25g = [r for r in _pt0g[1:] if r and r[0] == BATCH]
    if _p25g and R3Z_B25_NOTE in (_p25g[0][14] or ""):
        hits.append(f"project_tasks: {BATCH} already carries the R3Z note")
    for path, markers in CARRIER_SPENT_MARKERS.items():
        src = open(f"{ROOT}/{path}", encoding="utf-8").read()
        if any(m in src for m in markers):
            hits.append(f"{path}: already carries an R3Z marker (target spent)")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions (the post-R3Y state) ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != BATCH \
            or _ck0.get("current_module_id") != "MOD-006" \
            or _ck0.get("last_completed_task_id") != BATCH \
            or _ck0.get("last_checkpoint_time") != R3Y_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R3Y state")
    if _ck0.get("last_session_id") != \
            (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R3Z "
                 f"base (checkpoint {_ck0.get('last_session_id')!r} vs tail "
                 f"{(_sh0[-1][0] if _sh0 and _sh0[-1] else None)!r})")
    if _ck0.get("next_session_plan") != R3Y_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if CK_R3Y_PREFIX not in _ck0.get("notes", "") \
            or CK_R3X_PREFIX not in _ck0.get("notes", "") \
            or CK_R3W_PREFIX not in _ck0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: checkpoint R3Y/R3X/R3W history paragraphs missing")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if MF_R3Y_PREFIX not in _mf0.get("notes", "") \
            or MF_R3X_PREFIX not in _mf0.get("notes", "") \
            or MF_R3W_PREFIX not in _mf0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: manifest R3Y/R3X/R3W paragraphs missing")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail="
                 f"{(ar0[-1][0] if ar0 and ar0[-1] else None)!r}; expected "
                 f"{REG_ROWS_PRE} / {REG_TAIL_PREV})")
    _clash = sorted(set(ART_IDS) & set(byid))
    if _clash:
        sys.exit(f"PRECONDITION REFUSAL: ART-P07 id clash: {_clash}")
    # the nine carrier rows at their pre-R3Z versions, reg==disk, session S-034
    for aid, path, want_v, want_sfx in CARRIERS:
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[12] != DIRRECT_R3Y_SESSION \
                or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk pre-R3Z state")
        if not (r[13] or "").endswith(want_sfx):
            sys.exit(f"PRECONDITION REFUSAL: {aid} desc lacks the R3Y-era "
                     "suffix tail")
    # the 0046 row at v1 WITHOUT the reg==disk check — its disk bytes are the
    # out-of-band v2 edit; the drift is asserted below via the bare validator
    r46 = byid.get(R3Y_SELF_ART)
    if r46 is None or r46[10] != "1" or r46[6] != R3Y_SCRIPT \
            or r46[12] != DIRRECT_R3Y_SESSION \
            or (r46[13] or "").endswith(R3Y_V2_SUFFIX):
        sys.exit(f"PRECONDITION REFUSAL: {R3Y_SELF_ART} not at the v1 "
                 "pre-R3Z row state")
    # the R3M row at its frozen v6 state (zero-touch this round)
    r34 = byid.get(R3M_ART)
    b34 = open(f"{ROOT}/{R3M_SCRIPT}", "rb").read()
    if r34 is None or r34[10] != "6" or r34[6] != R3M_SCRIPT \
            or r34[12] != DIRRECT_R3X_SESSION \
            or not (r34[13] or "").endswith(R3M_PRE_TAIL) \
            or r34[9] != hashlib.sha256(b34).hexdigest() \
            or r34[8] != str(len(b34)):
        sys.exit(f"PRECONDITION REFUSAL: {R3M_ART} not at the v6 reg==disk "
                 "frozen pre-R3Z state")
    # the r3y-round rework face stays at its v2 state (zero-touch this round)
    findings = report_findings()
    if findings:
        sys.exit("PRECONDITION REFUSAL: rework report findings:\n"
                 + "\n".join(f"  {x}" for x in findings[:20]))
    for aid, rel, sfx in REWORK_ROWS:
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != "2" or r[6] != rel \
                or not (r[13] or "").endswith(sfx) \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v2 reg==disk "
                     "rework state")
    for aid, rel, want_v in REPORT_STABLE_ROWS:
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk untouched state")
    for aid in UNTOUCHED_IDS:
        r = byid.get(aid)
        if r is None:
            sys.exit(f"PRECONDITION REFUSAL: untouched carrier {aid} missing")
        r_pre = {x[0]: x for x in ar0[1:]}.get(aid)
        if r[10] != r_pre[10] or r[9] != r_pre[9] or r[8] != r_pre[8] \
                or r[13] != r_pre[13]:
            sys.exit(f"PRECONDITION REFUSAL: untouched carrier {aid} row drifted")
    _rfp = byid.get(FP_ROW_ART)
    if _rfp is None or _rfp[10] != FP_VER_STAY \
            or _rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or _rfp[9] != sha256(f"{ROOT}/{FP}"):
        sys.exit(f"PRECONDITION REFUSAL: {FP_ROW_ART} not at the v{FP_VER_STAY} pin")
    for aid, path in FROZEN:
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: frozen {aid} does not pin the "
                     f"on-disk carrier (reg==disk): {path}")
    # 036 v90 + snapshot file
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != SNAP_VER_PREV \
            or not (_r036[13] or "").startswith("VAL-P06-002 验证记录（v90：") \
            or _r036[8] != str(os.path.getsize(f"{ROOT}/{SNAP}")) \
            or _r036[9] != sha256(f"{ROOT}/{SNAP}"):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v{SNAP_VER_PREV} pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE \
            or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] \
            or _r036[11] != R3Y_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != R3Y_ANCHOR \
            or not _v2m[0][15].endswith(R3Y_VAL002_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the R3Y tail state")
    if len(_it0g) - 1 != IT_ROWS_PRE or not _it0g or not _it0g[-1] \
            or _it0g[-1][0] != "ISSUE-P06-061" \
            or _it0g[-1][8] != "OPEN" or _it0g[-1][14] != _it0g[-1][15]:
        sys.exit("PRECONDITION REFUSAL: issue_tracker drifted")
    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(pre)")
    if len(ev) - 1 != EVREG_ROWS_PRE or not ev or not ev[-1] \
            or ev[-1][0] != EV_TAIL_PREV:
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    _bt0 = _bt0g
    if len(_bt0) - 1 != BT_ROWS or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != BATCH or _bt0[-1][10] != "COMPLETED" \
            or _bt0[-1][9] != "1" or _bt0[-1][11] != "S-20261201-032/033":
        sys.exit("PRECONDITION REFUSAL: batch_tasks not at the R3X closure state")
    if not _bt0[-1][15].endswith(R3Y_B25_NOTE):
        sys.exit("PRECONDITION REFUSAL: batch_tasks B25 row lacks the R3Y "
                 "note tail")
    _pt0 = _pt0g
    if len(_pt0) - 1 != PT_ROWS \
            or not _pt0[-1] or _pt0[-1][0] != BATCH \
            or _pt0[-1][6] != "COMPLETED" or _pt0[-1][13] != R3Y_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: project_tasks not at the R3Y note state")
    if not _pt0[-1][14].endswith(R3Y_B25_NOTE):
        sys.exit("PRECONDITION REFUSAL: project_tasks B25 row lacks the R3Y "
                 "note tail")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != DIRRECT_R3Y_SESSION:
        sys.exit(f"PRECONDITION REFUSAL: session_history rows/tail drifted "
                 f"({len(_sh0) - 1}, tail "
                 f"{(_sh0[-1][0] if _sh0 and _sh0[-1] else None)!r})")
    _fp0 = read_csv(f"{ROOT}/{FP}")
    assert_cols(_fp0, 15, "function_progress(pre)")
    if sum(1 for x in _fp0[1:] if x[2] == "R06_IMPLEMENTED") != FP_R06_STAY:
        sys.exit("PRECONDITION REFUSAL: function_progress R06 count drifted")
    _mt0 = read_csv(f"{ROOT}/{MT}")
    assert_cols(_mt0, 14, "module_tasks(pre)")
    _mtd = {x[0]: x for x in _mt0[1:]}
    for mid, nrec in (("MOD-006", MT_M6_STAY), ("MOD-008", "5")):
        x = _mtd.get(mid)
        if x is None or x[6] != nrec or x[9] != "IN_PROGRESS":
            sys.exit(f"PRECONDITION REFUSAL: module_tasks {mid} not at the "
                     f"rec={nrec}/IN_PROGRESS post-R3X state")
    if "例外三 bool 缺省 true" not in _mtd["MOD-006"][13]:
        sys.exit("PRECONDITION REFUSAL: the module_tasks MOD-006 exception "
                 "note (例外三 bool 缺省 true) must stay untouched")
    m6 = json.load(open(f"{ROOT}/{MOD006_JSON}", encoding="utf-8"))
    if m6.get("summary") != {"total": 88, "implemented": 46, "placeholder": 0}:
        sys.exit("PRECONDITION REFUSAL: MOD-006 summary drifted")
    if len({m.get("function_id") for m in m6.get("mappings", [])}) != 46:
        sys.exit("PRECONDITION REFUSAL: MOD-006 mappings drifted (expected 46)")
    itext = open(f"{ROOT}/{INTID_GO}", encoding="utf-8").read()
    if len(re.findall(r"^func [A-Z]", itext, re.M)) != 46:
        sys.exit("PRECONDITION REFUSAL: intid.go does not carry exactly 46 "
                 "function declarations")
    ttext = open(f"{ROOT}/{INTID_TEST_GO}", encoding="utf-8").read()
    if "func TestHttpCodeInt(" not in ttext:
        sys.exit("PRECONDITION REFUSAL: intid_test.go missing TestHttpCodeInt")
    # the bare validator: the pre-R3Z state carries EXACTLY ONE expected
    # drift row — ART-P07-0046 (the r3y source edited out-of-band to v2;
    # this round's whole job is the re-pin). Everything else must be clean.
    import tempfile as _tf
    with _tf.NamedTemporaryFile(suffix=".json", delete=False) as _vh:
        _vjson = _vh.name
    try:
        g = subprocess.run([sys.executable, "-I",
                            f"{ROOT}/automation/validators/p06_validate_registry.py",
                            "--json-out", _vjson, "--executed-at", T],
                           capture_output=True, text=True)
        # rc==1 is EXPECTED here: the 0046 row drifts pre-re-pin. Any other
        # rc is a refusal.
        if g.returncode not in (0, 1):
            sys.exit(f"PRECONDITION REFUSAL: pre-R3Z bare validator rc="
                     f"{g.returncode}: {g.stdout[-400:]}")
        _vres = json.load(open(_vjson, encoding="utf-8"))
    finally:
        os.unlink(_vjson)
    _want_drift = [R3Y_SELF_ART]
    _drift_ids = sorted(d["artifact_id"] for d in _vres.get("drift", []))
    if _drift_ids != _want_drift or _vres.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: pre-R3Z bare validator drift set "
                 f"{_drift_ids!r} != the expected set {_want_drift!r} "
                 f"(missing {_vres.get('missing')!r})")
    for d in _vres["drift"]:
        _want_reg = byid.get(d["artifact_id"])
        if _want_reg is None \
                or d["registered"]["sha256"] != _want_reg[9]:
            sys.exit(f"PRECONDITION REFUSAL: {d['artifact_id']} drift registered "
                     f"sha is not the live registry v1 pin")
    # dry-run the table-driven patchers (strict round: apply once, assert
    # self-refusal, AST-check the result)
    built = {}
    for path, patches in PATCH_TABLE:
        src = open(f"{ROOT}/{path}", encoding="utf-8").read()
        once = apply_patches(src, patches, path)
        assert once != src, f"DRY-RUN FAIL: {path} patch was a no-op"
        try:
            apply_patches(once, patches, path)
            sys.exit(f"DRY-RUN FAIL: {path} patch accepted its own output "
                     "(spent-needle check)")
        except SystemExit as e:
            if "PATCHER REFUSAL" not in str(e):
                raise
        ast_undefined_names(once, path)
        built[path] = once
    # dry-run the tracking builders
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)
    new_it = build_it(_it0g, T)
    new_bt = build_bt_note(_bt0)
    new_pt = build_pt_note(_pt0)
    # the MOD-006 byte round-trip guard (untouched, but the writer must be exact)
    m6b = open(f"{ROOT}/{MOD006_JSON}", "rb").read()
    m6rt = json.dumps(json.loads(m6b.decode("utf-8")),
                      ensure_ascii=False, indent=2).encode() + b"\n"
    assert m6rt == m6b, "DRY-RUN FAIL: MOD-006.json does not byte-round-trip"
    # gofmt: the whole tree must stay clean (no .go writes this round)
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/app"],
                       capture_output=True, text=True)
    if r.returncode != 0 or r.stdout.strip():
        sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean: {r.stdout.strip()[:200]}")
    # §12 scan over this script + all built carrier texts + new record texts
    scan_new_files("production")
    for _p, _patches in PATCH_TABLE:
        _txt = built[_p]
        if CRED_RE.search(_txt):
            sys.exit(f"FATAL: production: sk- credential body in built {_p} (AGENTS §12)")
        _tb = cred_shape_hits(_txt, extra_exclude=(BINARY_ID.split(":")[1],))
        if _tb:
            sys.exit(f"FATAL: production: credential-shaped body in built {_p} (AGENTS §12)")
    scan_new_record_texts(CK_R3Z_NOTE.replace("{T}", T),
                          MF_R3Z_NOTE.replace("{T}", T),
                          SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
                          SH_ROW_NOTES.replace("{T}", T),
                          SH_ROW_FIDS, SH_ROW_ARTS,
                          R3Z_VAL002_FOLLOW, SNAP91_DESC,
                          R3Z_CK_NEXT_PLAN, SELF_DESC,
                          R3Z_B25_NOTE,
                          R3Y_V2_SUFFIX, R3X_V3_SUFFIX, R3W_V4_SUFFIX,
                          R3V_V5_SUFFIX, R3U_V6_SUFFIX, R3T_V7_SUFFIX,
                          R3S_V8_SUFFIX, R3R_V9_SUFFIX, R3P_V10_SUFFIX,
                          R3O_V11_SUFFIX,
                          IT_NEW_ROW[2], IT_NEW_ROW[3], IT_NEW_ROW[11])

    # ================= Phase 1: read-only build =================
    final_rows = len(ar0) - 1 + 1
    assert final_rows == FINAL_ROWS, final_rows

    # ============ Transaction: everything inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    _plane = [REG, SNAP, VR, SH, CK, MF, BT, PT, FP, MT,
              R3_SCRIPT, R4_SCRIPT, DIRRECT_SCRIPT, R1REG_SCRIPT, R2REG_SCRIPT,
              R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT, R3H_SCRIPT, R3I_SCRIPT,
              R3J_SCRIPT, R3K_SCRIPT, R3L_SCRIPT, R3M_SCRIPT, R3N_SCRIPT,
              R3O_SCRIPT, R3P_SCRIPT, R3R_SCRIPT, R3S_SCRIPT, R3T_SCRIPT,
              R3U_SCRIPT, R3V_SCRIPT, R3W_SCRIPT, R3X_SCRIPT, R3Y_SCRIPT,
              B21_SCRIPT,
              "automation/scripts/p07_b21_r1_register.py",
              "automation/scripts/p07_b21_r2_register.py",
              "AGENTS.md",
              IT, EVREG, INTID_GO, INTID_TEST_GO, MOD006_JSON,
              LOG_GO, MOD008_JSON] \
        + list(B21_DELIVERABLES) \
        + [f"analysis/function_reports/{fid}/{fn}"
           for fid in B25_FIDS
           for fn in ("analysis.md", "metadata.json", "pseudocode_ghidra.c",
                      "disassembly.asm", "evidence.json")]
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in _plane])
    try:
        # ---- Phase 2a: the carrier byte upgrades (the table-driven patch) ----
        for path, _patches in PATCH_TABLE:
            p06_txn.atomic_write(f"{ROOT}/{path}", built[path].encode("utf-8"))

        # ---- Phase 2b: tracking files ----
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{IT}", p06_txn.rows_to_bytes(new_it))
        assert_cols(read_csv(f"{ROOT}/{IT}"), 17, "issue_tracker(final)")
        p06_txn.atomic_write(f"{ROOT}/{CK}", dump_json_nl(new_ck))
        p06_txn.atomic_write(f"{ROOT}/{MF}", dump_json_nl(new_mf))
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/{BT}", p06_txn.rows_to_bytes(new_bt))
        assert_cols(read_csv(f"{ROOT}/{BT}"), 16, "batch_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{PT}", p06_txn.rows_to_bytes(new_pt))
        assert_cols(read_csv(f"{ROOT}/{PT}"), 15, "project_tasks(final)")

        # ---- Phase 2c: registry (0046 v2 + carrier bumps + self row) + snapshot ----
        new_ar = [row[:] for row in ar0]
        new_ar = bump_in_place_row(new_ar, R3Y_SELF_ART, R3Y_SCRIPT, T,
                                   built[R3Y_SCRIPT], R3Y_V2_SUFFIX, "1",
                                   tag="R3Z-r3y")
        for aid, path, want_v, _pre_sfx in CARRIERS:
            blob_new = built[path]
            new_ar = bump_in_place_row(new_ar, aid, path, T, blob_new,
                                       POST_SUFFIX[aid], want_v,
                                       tag="R3Z-carrier")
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
        r[13] = SNAP91_DESC
        r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")
        # 盘面重算断言
        _arf = read_csv(reg_path)
        _b = {x[0]: x for x in _arf[1:]}
        for aid, path, _want_v, _sfx in CARRIERS:
            if _b[aid][9] != sha256(f"{ROOT}/{path}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{path}")):
                sys.exit(f"FATAL: the bumped {aid} pin does not match the "
                         "on-disk carrier bytes (盘面重算 mismatch)")
        if _b[R3M_ART][9] != sha256(f"{ROOT}/{R3M_SCRIPT}") \
                or _b[R3M_ART][8] != str(os.path.getsize(f"{ROOT}/{R3M_SCRIPT}")):
            sys.exit(f"FATAL: the frozen {R3M_ART} pin does not match the "
                     "on-disk carrier bytes (盘面重算 mismatch)")
        if _b[R3Y_SELF_ART][9] != sha256(f"{ROOT}/{R3Y_SCRIPT}") \
                or _b[R3Y_SELF_ART][8] != str(os.path.getsize(f"{ROOT}/{R3Y_SCRIPT}")):
            sys.exit(f"FATAL: the bumped {R3Y_SELF_ART} pin does not match the "
                     "on-disk r3y v2 bytes (盘面重算 mismatch)")
        for aid, rel in (("ART-P07-0030", LOG_GO),
                         ("ART-P07-0031", INTID_GO),
                         ("ART-P07-0032", MOD008_JSON),
                         ("ART-P07-0033", MOD006_JSON),
                         ("ART-P07-0037", INTID_TEST_GO)):
            if _b[aid][9] != sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: {aid} pin does not match the on-disk bytes")
        for aid, rel, sfx in REWORK_ROWS:
            if _b[aid][9] != sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: the rework row {aid} pin drifted (盘面重算 mismatch)")
        if _b[FP_ROW_ART][10] != FP_VER_STAY:
            sys.exit(f"FATAL: the FP row moved from v{FP_VER_STAY} (zero-touch)")
        if _b["ART-P07-0030"][10] != "1" or _b["ART-P07-0032"][10] != "1":
            sys.exit("FATAL: the zero-touch deliverable rows moved (0030/0032)")

        # zero-touch integrity (IT pre-round rows were APPENDED to; EVREG and
        # the delivered intid plane, FP/MT files, AGENTS.md, the frozen
        # carrier sources, the B21 deliverables, the report faces)
        _zt_files = [f"{ROOT}/{x}" for x in
                     (EVREG, LOG_GO, MOD008_JSON, INTID_GO, INTID_TEST_GO,
                      MOD006_JSON, FP, MT,
                      B21_SCRIPT,
                      "automation/scripts/p07_b21_r1_register.py",
                      "automation/scripts/p07_b21_r2_register.py",
                      R3M_SCRIPT, R3N_SCRIPT, "AGENTS.md")
                     + tuple(B21_DELIVERABLES)]
        for x in _zt_files:
            if x in states and open(x, "rb").read() != states[x]:
                sys.exit(f"FATAL: ZERO-TOUCH file modified: {x}")
        # the IT file: the pre-round rows must be byte-preserved as a prefix
        _it_now = open(f"{ROOT}/{IT}", "rb").read()
        if not _it_now.startswith(states[f"{ROOT}/{IT}"].rstrip(b"\n") + b"\n"):
            sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker pre-round rows modified")
        # the UNTOUCHED carrier sources stay pinned by their registry rows
        _ar_by = {x[0]: x for x in _arf[1:]}
        for aid in UNTOUCHED_IDS:
            rel = _ar_by[aid][6]
            if _ar_by[aid][9] != sha256(f"{ROOT}/{rel}") \
                    or _ar_by[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: untouched carrier {aid} drifted (reg!=disk)")
        # the report faces stay byte-identical
        for fid in B25_FIDS:
            for fn in ("analysis.md", "metadata.json", "pseudocode_ghidra.c",
                       "disassembly.asm", "evidence.json"):
                x = f"{ROOT}/analysis/function_reports/{fid}/{fn}"
                if x in states and open(x, "rb").read() != states[x]:
                    sys.exit(f"FATAL: ZERO-TOUCH report file modified: {x}")

        # ---- POST-WRITE TERMINAL GATE (finding 3): strictly sequential ----
        # r3z self-test -> r3y v2 self-test -> r3y v2 refusal -> r3y v2 verify
        # -> r3z verify -> bare validator -> gofmt. Any rc != 0 or a missing
        # VR-recorded marker -> FATAL + full rollback.
        gate_steps = [
            (SCRIPT_REL, ("--self-test",), "SELF-TEST PASS", "VAL-P07-004"),
            (R3Y_SCRIPT, ("--self-test",), "SELF-TEST PASS", "VAL-P07-001"),
            (R3Y_SCRIPT, ("--test-refusal", T), "REFUSAL-TEST PASS", "VAL-P07-002"),
            (R3Y_SCRIPT, ("--verify",), "R3Y VERIFY PASS", "VAL-P07-003"),
            (os.path.abspath(__file__), ("--verify",), "R3Z VERIFY PASS", "VAL-P07-006"),
        ]
        _marker_by_row = {vid: marker for _p, _a, marker, vid in gate_steps}
        _marker_by_row["VAL-P07-005"] = "OK P07-B25 round-2 rework written"
        _marker_by_row["VAL-P07-007"] = ""
        _marker_by_row["VAL-P07-008"] = ""
        # sweep the patched carriers' self-tests first (read-only)
        for path in GATE_SELF_TEST_SWEEP:
            v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                                "--self-test"], capture_output=True, text=True,
                               timeout=1800)
            if v.returncode != 0:
                sys.exit(f"FATAL: terminal gate failed at {path} --self-test "
                         f"(rc={v.returncode}); rolling back all files\n"
                         f"{(v.stdout + v.stderr)[-1200:]}")
        for path, args, marker, vid in gate_steps:
            _exe = path if os.path.isabs(path) else f"{ROOT}/{path}"
            v = subprocess.run([sys.executable, "-I", _exe] + list(args),
                               capture_output=True, text=True, timeout=10800)
            _vout = v.stdout + v.stderr
            if v.returncode != 0 or marker not in _vout:
                sys.exit(f"FATAL: terminal gate failed at {path} {' '.join(args)} "
                         f"(rc={v.returncode}, VR row {vid}); rolling back all "
                         f"files\n{_vout[-1200:]}")
        g = subprocess.run([sys.executable, "-I",
                            f"{ROOT}/automation/validators/p06_validate_registry.py"],
                           capture_output=True, text=True, timeout=3600)
        if g.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (bare validator rc="
                     f"{g.returncode}, VR row VAL-P07-007); rolling back all "
                     f"files\ngave: {g.stdout[-400:]}")
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/app"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"FATAL: terminal gate failed (gofmt -l not clean, VR row "
                     f"VAL-P07-008); rolling back all files\n"
                     f"{r.stdout.strip()[:200]}")
    except BaseException:
        p06_txn.rollback(states)
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY
    print("OK P07-B25 round-2 rework written with anchor " + T)
    print(f"  the r3y 0046 row v1 -> v2 (the out-of-band v2 self-test "
          f"negatives: the pure _go_block_findings extraction + the "
          f"synthetic wrong-order/gateless/correct/missing-bullet/lost-"
          f"coordinate cases; external-review finding 1); ISSUE-P07-001 "
          f"registered (the registration-script bloat + the per-round full "
          f"re-pin maintenance mode; solution (a) the table-driven re-pin "
          f"PRACTICED here, (b) the p07_register_common.py shared module at "
          f"the B26 opening; finding 2); VR VAL-P07-001..008 appended (the "
          f"measured execution records; finding 3) + VAL-P06-002 follows "
          f"v91; the TEN carriers re-pinned via ONE explicit table "
          f"({sum(len(p) for _p, p in PATCH_TABLE)} needles) + ONE generic "
          f"deterministic patcher: 0046 v2 / 0045 v3 / 0044 v4 / 0043 v5 / "
          f"0042 v6 / 0041 v7 / 0040 v8 / 0039 v9 / 0038 v10 / 0036 v11 — "
          f"the R3Z cascade; the self row ART-P07-0047 (registry "
          f"{FINAL_ROWS} rows tail {SELF_ART}, v1, reg==disk); 036 snapshot "
          f"v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift, gate-validated); "
          f"checkpoint last_session_id={SESSION} (== the session_history "
          f"tail), current_batch_id=P07-B25 (kept), last_completed_task_id="
          f"P07-B25 (kept); 0034 frozen zero-touch re-audited, all holds; "
          f"R3N and earlier carriers byte-untouched; the depth-switch "
          f"semantics unchanged per AGENTS sec.12.1 (shallow: this gate "
          f"spawns nothing below; full: the R3X+R3W 2-tuple; full below "
          f"still descends into the frozen-stale R3N chain — disclosed, NOT "
          f"a full-chain PASS); gofmt -l zero output; the tests are NOT "
          f"claimed to have run (compile R07/P09, go build BLOCKED — go.sum "
          f"+ DEP-082); the terminal gate ran sequentially INSIDE the "
          f"envelope: the patched-carrier --self-test sweep + r3y v2 "
          f"self-test/refusal/verify + r3z verify + the bare validator + "
          f"gofmt, every rc and VR marker checked")


# --------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the R3Z terminal state "
                 f"(rows={len(ar) - 1}, tail="
                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "
                 f"{FINAL_ROWS} / {SELF_ART})")
    self_row = byid.get(SELF_ART)
    blob = open(os.path.abspath(__file__), "rb").read()
    if self_row is None or self_row[10] != "1" or self_row[12] != SESSION \
            or self_row[6] != SCRIPT_REL \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} "
                 "reg==disk state")
    # the ten re-pinned carrier rows at their R3Z versions, reg==disk
    r46 = byid.get(R3Y_SELF_ART)
    b46 = open(f"{ROOT}/{R3Y_SCRIPT}", "rb").read()
    if r46 is None or r46[10] != "2" or r46[12] != SESSION \
            or r46[6] != R3Y_SCRIPT \
            or not r46[13].endswith(R3Y_V2_SUFFIX) \
            or r46[9] != hashlib.sha256(b46).hexdigest() \
            or r46[8] != str(len(b46)):
        sys.exit(f"VERIFY FAIL: {R3Y_SELF_ART} not at the v2 {SESSION} "
                 "reg==disk state (the R3Z re-pin)")
    for aid, path, want_pre_v, _pre_sfx in CARRIERS:
        want_v = str(int(want_pre_v) + 1)  # the bump's post version
        sfx = POST_SUFFIX[aid]
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[12] != SESSION \
                or r[6] != path \
                or not r[13].endswith(sfx) \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {SESSION} "
                     "reg==disk state (the R3Z re-pin)")
    # the R3M row stays frozen at v6 (audited zero-touch this round)
    r34 = byid.get(R3M_ART)
    b34 = open(f"{ROOT}/{R3M_SCRIPT}", "rb").read()
    if r34 is None or r34[10] != "6" or r34[12] != DIRRECT_R3X_SESSION \
            or r34[6] != R3M_SCRIPT \
            or not r34[13].endswith(R3M_PRE_TAIL) \
            or r34[9] != hashlib.sha256(b34).hexdigest() \
            or r34[8] != str(len(b34)):
        sys.exit(f"VERIFY FAIL: {R3M_ART} not at the frozen v6 "
                 f"{DIRRECT_R3X_SESSION} reg==disk state (the R3M zero-touch pin)")
    # the re-pinned sources carry the R3Z constants
    for path, _patches in PATCH_TABLE:
        if "DIRRECT_R3Z_SESSION" not in open(f"{ROOT}/{path}",
                                             encoding="utf-8").read():
            sys.exit(f"VERIFY FAIL: {path} does not carry the R3Z constants")
    # the frozen r3n keeps its self-consistent 3/3 FATAL message
    if open(f"{ROOT}/{R3N_SCRIPT}", encoding="utf-8").read().count(
            "implemented=3/placeholder=0") != 1:
        sys.exit("VERIFY FAIL: the frozen r3n 3/3 FATAL message moved "
                 "(frozen face violated)")
    # the r3y-round rework rows stay at v2, reg==disk
    for aid, rel, sfx in REWORK_ROWS:
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != "2" or r[6] != rel \
                or not r[13].endswith(sfx) \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v2 reg==disk rework state")
    # the untouched report faces stay reg==disk at their pre-round versions
    for aid, rel, want_v in REPORT_STABLE_ROWS:
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "untouched state")
    # the rework face content (gate order + erratum bullets + metadata pins)
    findings = report_findings()
    if findings:
        sys.exit("VERIFY FAIL: rework report findings:\n"
                 + "\n".join(f"  {x}" for x in findings[:20]))
    # the delivered plane (zero-touch this round)
    findings = deliverable_findings(reg_byid=byid)
    if findings:
        sys.exit("VERIFY FAIL: deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in findings[:20]))
    # the untouched carriers: their registry rows stay at the R3N-era state
    for aid in UNTOUCHED_IDS:
        r = byid.get(aid)
        if r is None:
            sys.exit(f"VERIFY FAIL: untouched carrier {aid} missing")
        b = open(f"{ROOT}/{r[6]}", "rb").read()
        if r[9] != hashlib.sha256(b).hexdigest() or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: untouched carrier {aid} drifted (reg!=disk)")
    # log.go / MOD-008.json / 0030..0037 zero-touch pins
    for aid, rel, want_v in STABLE_ROWS:
        r = byid.get(aid)
        if r is None or r[6] != rel:
            sys.exit(f"VERIFY FAIL: {aid} row missing or path drifted")
        if r[10] != want_v or r[8] != str(os.path.getsize(f"{ROOT}/{rel}")) \
                or r[9] != sha256(f"{ROOT}/{rel}"):
            sys.exit(f"VERIFY FAIL: {aid} moved (zero-touch violated)")
    # the FROZEN face still byte-pinned
    for aid, path in FROZEN:
        b = open(f"{ROOT}/{path}", "rb").read()
        r = byid.get(aid)
        if r is None or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: frozen {aid} drifted (reg!=disk)")
    # the 44 R3R-era report rows at v2, reg==disk (zero-touch)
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
    if ck.get("last_session_id") != SESSION or not sh or not sh[-1] \
            or sh[-1][0] != SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3Z_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("last_completed_task_id") != BATCH:
        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id must stay "
                 "P07-B25 (the R3X delivery flip, kept by the R3Y/R3Z reworks)")
    if ck.get("current_batch_id") != BATCH \
            or ck.get("current_module_id") != "MOD-006":
        sys.exit("VERIFY FAIL: checkpoint batch/module pointers must stay "
                 "P07-B25/MOD-006 (the R3Z rework keeps both)")
    ids = list(ck.get("open_issue_ids") or [])
    if "ISSUE-P07-001" not in ids:
        sys.exit("VERIFY FAIL: ck open_issue_ids lacks ISSUE-P07-001")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    if CK_R3Z_PREFIX not in ck.get("notes", "") \
            or CK_R3Y_PREFIX not in ck.get("notes", "") \
            or CK_R3X_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    s35 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s35) != 1 or s35[0][4] != TASK \
            or s35[0][3] != "P07" or s35[0][1] != "2026-12-04" \
            or s35[0][8] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    s34 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3Y_SESSION]
    if len(s34) != 1 or s34[0][4] != TASK \
            or s34[0][3] != "P07" or s34[0][1] != "2026-12-04" \
            or s34[0][8] != "0":
        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")
    s33 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3X_SESSION]
    if len(s33) != 1 or s33[0][4] != "P07-B25" \
            or s33[0][8] != "9":
        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3X_SESSION} session row missing/drifted")
    s32 = [x for x in sh[1:] if x and x[0] == R3W_SESSION]
    if len(s32) != 1 or s32[0][4] != "P07-B24" \
            or s32[0][8] != "0":
        sys.exit(f"VERIFY FAIL: the {R3W_SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_OK \
            or MF_R3Z_PREFIX not in mf.get("notes", "") \
            or MF_R3Y_PREFIX not in mf.get("notes", "") \
            or MF_R3X_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/R3Z paragraph drifted")
    vr = read_csv(f"{ROOT}/{VR}")
    _v2 = [x for x in vr[1:] if x and x[0] == VAL002]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(R3Z_VAL002_FOLLOW) \
            or R3Y_VAL002_FOLLOW not in _v2[0][15]:
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v91 follow state")
    _v7 = [x for x in vr[1:] if x and x and x[0].startswith("VAL-P07-")]
    _want7 = [vid for vid, _n, _e, _a, _m in VR_ROWS_SPEC]
    if [x[0] for x in _v7] != _want7 \
            or any(x[10] != "PASS" or x[14] != r36[11] for x in _v7):
        sys.exit("VERIFY FAIL: the VAL-P07 rows missing/not-PASS/executed_at drifted")
    it = read_csv(f"{ROOT}/{IT}")
    assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS_FINAL or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P07-001" \
            or it[-1][8] != "OPEN" or it[-1][14] != it[-1][15] \
            or it[-2][0] != "ISSUE-P06-061":
        sys.exit("VERIFY FAIL: issue_tracker drifted")
    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_PRE or not ev or not ev[-1] \
            or ev[-1][0] != EV_TAIL_PREV:
        sys.exit("VERIFY FAIL: evidence_registry drifted")
    bt = read_csv(f"{ROOT}/{BT}")
    assert_cols(bt, 16, "batch_tasks(verify)")
    if len(bt) - 1 != BT_ROWS or not bt or len(bt) < 5 or not bt[-1] \
            or bt[-1][0] != BATCH or bt[-1][10] != "COMPLETED" \
            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-032/033" \
            or R3Y_B25_NOTE not in bt[-1][15] \
            or not bt[-1][15].endswith(R3Z_B25_NOTE) \
            or bt[-2][0] != "P07-B24" or bt[-2][10] != "COMPLETED" \
            or bt[-2][9] != "1" or bt[-2][11] != R3V_SESSION \
            or bt[-3][0] != "P07-B23" or bt[-3][10] != "COMPLETED" \
            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-028/029":
        sys.exit("VERIFY FAIL: batch_tasks not at the B23+B24+B25 COMPLETED "
                 "+ R3Z note state")
    pt = read_csv(f"{ROOT}/{PT}")
    assert_cols(pt, 15, "project_tasks(verify)")
    if len(pt) - 1 != PT_ROWS \
            or not pt[-1] or len(pt) < 5 or pt[-1][0] != BATCH \
            or pt[-1][6] != "COMPLETED" or pt[-1][13] != R3Y_ANCHOR \
            or R3Y_B25_NOTE not in pt[-1][14] \
            or not pt[-1][14].endswith(R3Z_B25_NOTE) \
            or pt[-2][0] != "P07-B24" or pt[-2][6] != "COMPLETED" \
            or pt[-2][13] != "2026-12-03T14:53:45Z" \
            or pt[-3][6] != "COMPLETED" or pt[-3][13] == "":
        sys.exit("VERIFY FAIL: project_tasks not at the B23+B24+B25 COMPLETED "
                 "+ R3Z note state")
    fp = read_csv(f"{ROOT}/{FP}")
    assert_cols(fp, 15, "function_progress(verify)")
    n06 = sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED")
    if n06 != FP_R06_STAY:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != {FP_R06_STAY} "
                 "(FP zero-touch)")
    _fd = {x[0]: x for x in fp[1:]}
    for fid in B25_FIDS:
        r = _fd.get(fid)
        if r is None or r[1] != "F06_SEMANTIC_ANALYZED" \
                or r[2] != "R06_IMPLEMENTED" \
                or r[10] != DIRRECT_R3X_SESSION \
                or "ART-P07-0031;ART-P07-0033" not in (r[13] or ""):
            sys.exit(f"VERIFY FAIL: the {fid} FP row moved (zero-touch in "
                     "the R3Z rework)")
    fp_row = byid.get(FP_ROW_ART)
    if fp_row is None or fp_row[10] != FP_VER_STAY \
            or fp_row[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or fp_row[9] != sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v{FP_VER_STAY} "
                 "reg==disk pin of function_progress.csv (FP zero-touch)")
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
    # 终态由上方 reg==disk SHA256 断言链钉住；full 才复跑前驱列表（R3X+R3W，
    # 死规则=前驱+前前驱）。full 继续下探仍触及冻结陈旧的 R3N 链（既定披露）。
    if not VERIFY_SHALLOW:
        for path, marker in ((R3X_SCRIPT, "R3X VERIFY PASS"),
                             (R3W_SCRIPT, "R3W VERIFY PASS")):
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
    print(f"R3Z VERIFY PASS: the B25 round-2 external-review rework registered "
          f"— the r3y 0046 row v1 -> v2 (the out-of-band v2 self-test "
          f"negatives: the pure _go_block_findings extraction + the synthetic "
          f"wrong-order/gateless/correct/missing-bullet/lost-coordinate "
          f"cases — finding 1); ISSUE-P07-001 registered (OPEN, "
          f"AUDIT_FINDING: the registration-script bloat + the per-round "
          f"full re-pin maintenance mode; (a) the table-driven re-pin "
          f"PRACTICED here, (b) the p07_register_common.py shared module at "
          f"the B26 opening — finding 2; IT {IT_ROWS_FINAL} rows); VR "
          f"VAL-P07-001..008 appended (the measured execution records — "
          f"finding 3) + VAL-P06-002 follows v{SNAP_VER_NEW}; the ten "
          f"carriers re-pinned via ONE explicit table + ONE generic "
          f"deterministic patcher (0046 v2 / 0045 v3 / 0044 v4 / 0043 v5 / "
          f"0042 v6 / 0041 v7 / 0040 v8 / 0039 v9 / 0038 v10 / 0036 v11 — "
          f"the R3Z cascade; 0034 frozen zero-touch re-audited, all holds; "
          f"every VERIFY FAIL assertion + PASS literal audited); the self "
          f"row ART-P07-0047 (v1, reg==disk); registry {FINAL_ROWS} rows "
          f"tail \"{SELF_ART}\"; 036 v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS "
          f"0 drift); checkpoint pointer {SESSION} == the session_history "
          f"tail ({SH_ROWS_FINAL} rows, last_completed_task_id kept "
          f"P07-B25, open_issue_ids gained ISSUE-P07-001); R3N and earlier "
          f"carriers byte-untouched; the depth-switch semantics unchanged "
          f"(shallow: this verify spawns nothing below; full: the R3X+R3W "
          f"2-tuple; full below still descends into the frozen-stale R3N "
          f"chain — disclosed, NOT a full-chain PASS); gofmt -l zero output; "
          f"the tests NOT claimed to have run (compile R07/P09, go build "
          f"BLOCKED — go.sum + DEP-082, recorded not claimed); bare "
          f"validator 0 drift against {ROOT}")


# ------------------------------ refusal drill --------------------------------

def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R3Z records; every
    run leaves all files byte-unchanged."""
    def _snapshot():
        files = [REG, SNAP, VR, IT, SH, CK, MF, BT, PT, FP, MT,
                 INTID_TEST_GO, INTID_GO, MOD006_JSON] + \
            [R3_SCRIPT, R4_SCRIPT, DIRRECT_SCRIPT, R1REG_SCRIPT, R2REG_SCRIPT,
             R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT, R3H_SCRIPT, R3I_SCRIPT,
             R3J_SCRIPT, R3K_SCRIPT, R3L_SCRIPT, B21_SCRIPT, R3M_SCRIPT,
             R3N_SCRIPT, R3O_SCRIPT, R3P_SCRIPT, R3R_SCRIPT, R3S_SCRIPT,
             R3T_SCRIPT, R3U_SCRIPT, R3V_SCRIPT, R3W_SCRIPT, R3X_SCRIPT,
             R3Y_SCRIPT] + \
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
    # (b) a pre-present R3Z checkpoint paragraph
    ck = json.load(open(f"{ROOT}/{CK}"))
    ck["notes"] += CK_R3Z_NOTE.replace("{T}", T)
    open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
        json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-b FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{CK}", pre[CK])
    _check(pre, "b")
    # (c) a pre-present R3Z manifest paragraph
    mf = json.load(open(f"{ROOT}/{MF}"))
    mf["notes"] += MF_R3Z_NOTE.replace("{T}", T)
    open(f"{ROOT}/{MF}", "w", encoding="utf-8").write(
        json.dumps(mf, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-c FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{MF}", pre[MF])
    _check(pre, "c")
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R3Z "
          "checkpoint paragraph / pre-present R3Z manifest paragraph -> "
          "ONE-SHOT GUARD refusals; every drill left the plane "
          "byte-unchanged")


# -------------------------------- self-test ----------------------------------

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
    # THE TABLE-DRIVEN PATCHERS (finding 2, solution (a)): pre-production
    # each applies once and refuses its own output; post-production each
    # refuses the spent live text with PATCHER REFUSAL
    for rel, patches in PATCH_TABLE:
        live = open(f"{ROOT}/{rel}", encoding="utf-8").read()
        try:
            once = apply_patches(live, patches, rel)
        except SystemExit as e:
            if "PATCHER REFUSAL" not in str(e):
                raise
            continue
        assert once != live, f"SELF-TEST FAIL: {rel} patch was a no-op"
        try:
            apply_patches(once, patches, rel)
            sys.exit(f"SELF-TEST FAIL: {rel} patch accepted its own output")
        except SystemExit as e:
            if "PATCHER REFUSAL" not in str(e):
                raise
        ast_undefined_names(once, f"self-test:{rel}")
    # the generic patcher's unit behavior on a synthetic text
    _syn = "alpha\nNEEDLE_X\nbeta\nNEEDLE_X_DONE\ngamma\n"
    _out = apply_patches(_syn, [("NEEDLE_X\n", "NEEDLE_Y\n")], "selftest-syn")
    assert _out == "alpha\nNEEDLE_Y\nbeta\nNEEDLE_X_DONE\ngamma\n"
    try:
        apply_patches(_out, [("NEEDLE_X\n", "NEEDLE_Y\n")], "selftest-syn-spent")
        sys.exit("SELF-TEST FAIL: the spent needle accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    try:
        apply_patches(_syn, [("NEEDLE_MISSING\n", "x\n")], "selftest-syn-missing")
        sys.exit("SELF-TEST FAIL: the missing needle accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    _amb = "NEEDLE_X\nNEEDLE_X\n"
    try:
        apply_patches(_amb, [("NEEDLE_X\n", "y\n")], "selftest-syn-ambiguous")
        sys.exit("SELF-TEST FAIL: the ambiguous needle accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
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
    # the MOD-006 round-trip guard
    m6b = open(f"{ROOT}/{MOD006_JSON}", "rb").read()
    m6rt = json.dumps(json.loads(m6b.decode("utf-8")),
                      ensure_ascii=False, indent=2).encode() + b"\n"
    assert m6rt == m6b, "SELF-TEST FAIL: MOD-006.json does not byte-round-trip"
    # the VR builder on synthetic rows
    _t = "2026-12-04T00:00:00Z"
    _vr = [["h"] * 16, [VAL002] + ["x"] * 13 +
           [R3Y_ANCHOR, "tail" + R3Y_VAL002_FOLLOW]]
    _vr2 = build_vr(_vr, _t)
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(R3Z_VAL002_FOLLOW)
    assert [x[0] for x in _vr2[2:]] == [vid for vid, _n, _e, _a, _m in VR_ROWS_SPEC]
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: duplicate VR marker accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the IT builder on synthetic rows
    _it = [["h"] * 17,
           ["ISSUE-P06-061", "SECURITY_CREDENTIAL_EMBEDDED/STATIC_CREDENTIAL_SITES",
            "t", "d", "f", "m", "P1_HIGH", "MEDIUM", "OPEN", "S-20261201-002",
            "", "ps", "", "a", _t, _t, ""]]
    _it2 = build_it(_it, _t, want_rows=1)
    assert len(_it2) == 3 and _it2[2][0] == "ISSUE-P07-001" \
        and _it2[2][8] == "OPEN" and _it2[2][14] == _t == _it2[2][15] \
        and _it2[2][16] == ""
    try:
        build_it(_it2, _t)
        sys.exit("SELF-TEST FAIL: the duplicate IT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the SH builder on synthetic rows
    _sh2 = build_sh([["h"] * 14,
                     [DIRRECT_R3Y_SESSION] + ["y"] * 13], _t)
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
    # the ck builder (erratum keeps the pointers; open_issue_ids gains 07-001)
    _ck = {"notes": "前文" + CK_R3Y_PREFIX, "last_session_id": DIRRECT_R3Y_SESSION,
           "last_completed_task_id": BATCH, "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": BATCH,
           "current_module_id": "MOD-006",
           "last_checkpoint_time": R3Y_ANCHOR,
           "next_session_plan": R3Y_CK_NEXT_PLAN,
           "open_issue_ids": ["ISSUE-P06-061"]}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), _t)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["last_completed_task_id"] == BATCH  # the erratum KEEPS
    assert _ck2["current_batch_id"] == BATCH  # the erratum KEEPS
    assert _ck2["current_module_id"] == "MOD-006"
    assert _ck2["next_session_plan"] == R3Z_CK_NEXT_PLAN
    assert _ck2["open_issue_ids"] == ["ISSUE-P06-061", "ISSUE-P07-001"]
    assert _ck2["notes"].startswith("前文") and CK_R3Z_PREFIX in _ck2["notes"] \
        and CK_R3Y_PREFIX in _ck2["notes"]
    _bad = json.loads(json.dumps(_ck))
    _bad["last_completed_task_id"] = "P07-B24"
    try:
        build_ck(_bad, _t)
        sys.exit("SELF-TEST FAIL: the drifted completed ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e) \
                and "PRECONDITION REFUSAL" not in str(e):
            raise
    # the mf builder
    _mf = {"status": MF_STATUS_OK, "notes": "lead text" + MF_R3Y_PREFIX,
           "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), _t)
    assert _mf2["status"] == MF_STATUS_OK and _mf2["binary_id"] == BINARY_ID
    assert _mf2["notes"].endswith(MF_R3Z_NOTE.replace("{T}", _t))
    try:
        build_mf(_mf2, _t)
        sys.exit("SELF-TEST FAIL: duplicate R3Z paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the BT/PT note builders on synthetic rows (the in-place note shapes)
    _btt = [["h"] * 16,
            [BATCH, "MOD-006", "n", "s", "f", "9", "c", "d",
             "1", "1", "COMPLETED", "S-20261201-032/033", "i", "o",
             "a", "n" + R3Y_B25_NOTE]]
    _bt2 = build_bt_note(_btt)
    assert _bt2[1][0] == BATCH and _bt2[1][9] == "1" \
        and _bt2[1][10] == "COMPLETED" \
        and _bt2[1][11] == "S-20261201-032/033" \
        and _bt2[1][15].endswith(R3Z_B25_NOTE) \
        and R3Y_B25_NOTE in _bt2[1][15]
    try:
        build_bt_note(_bt2)
        sys.exit("SELF-TEST FAIL: the noted BT accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _ptt = [["h"] * 15,
            [BATCH, "P07", "n", "d", "P07-B24", "", "COMPLETED", "AI",
             BATCH, "i", "o", "a", R3Y_ANCHOR, R3Y_ANCHOR,
             "n" + R3Y_B25_NOTE]]
    _pt2 = build_pt_note(_ptt)
    assert _pt2[1][6] == "COMPLETED" and _pt2[1][13] == R3Y_ANCHOR \
        and _pt2[1][14].endswith(R3Z_B25_NOTE)
    try:
        build_pt_note(_pt2)
        sys.exit("SELF-TEST FAIL: the noted PT accepted")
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
    # the report-face checker on the live reworked files (positive) + the
    # pure checker negatives (mirror of the r3y v2 cases)
    assert report_findings() == [], \
        "SELF-TEST FAIL: the live rework face drifted"
    _fid, _aid = "FUNC-0xsynth", "ART-P06-0000"
    _gate, _get = "0x00feed001", "0x00feed002"
    _bullet = f"- 勘误（S-20261204-034，B25 外审复审整改，{_aid} v2）："
    _good = ("if util.ContextIsNil(c) {\n"
             "    return nil, errNilContext  // " + _gate + "\n"
             "}\n"
             "body, err := c.Get(url)  // " + _get + "\n")
    _bad_order = ("body, err := c.Get(url)  // " + _get + "\n"
                  "// ContextIsNil(c) 前置闸：" + _gate + "\n"
                  "if util.ContextIsNil(c) {\n"
                  "    return nil, errNilContext\n}\n")
    _no_gate = "body, err := c.Get(url)  // " + _get + "\n"
    _f = _go_block_findings(_fid, _good, "lead " + _bullet + " tail",
                            _gate, _get, _bullet)
    assert _f == [], f"SELF-TEST FAIL: the synthetic correct block flagged: {_f}"
    _f = _go_block_findings(_fid, _bad_order, _bullet, _gate, _get, _bullet)
    assert any("Get before the ContextIsNil gate" in x for x in _f) \
        and any("the old comment-form gate line survives" in x for x in _f), \
        f"SELF-TEST FAIL: the wrong-order block under-flagged: {_f}"
    _f = _go_block_findings(_fid, _no_gate, _bullet, _gate, _get, _bullet)
    assert any("the front if-gate block missing" in x for x in _f), \
        f"SELF-TEST FAIL: the gateless block under-flagged: {_f}"
    _f = _go_block_findings(_fid, _good, "no bullet here", _gate, _get, _bullet)
    assert any("the erratum bullet missing" in x for x in _f), \
        f"SELF-TEST FAIL: the missing-bullet case under-flagged: {_f}"
    _f = _go_block_findings(_fid, _good, _bullet, "0x00lost", _get, _bullet)
    assert any("a pinned coordinate lost" in x for x in _f), \
        f"SELF-TEST FAIL: the lost-coordinate case under-flagged: {_f}"
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert CRED_RE.search("Bearer " + _synth_cred)
    assert cred_shape_hits("digest " + "a1" * 32) == []
    assert cred_shape_hits("lowercaseconcatenatedruntimeidentifier") == []
    print("SELF-TEST PASS: assert_cols negative+positive; the table-driven "
          "patchers apply once, refuse their spent outputs and every "
          "missing/ambiguous needle with PATCHER REFUSAL (the generic "
          "patcher unit-tested on synthetic texts: spent/missing/ambiguous) "
          "and pass the AST undefined-name check; the AST name checker "
          "itself flags an undefined name and passes a sound snippet; "
          "CK/MF/BT/PT/MOD-006 byte-round-trip; the VR/IT/SH/CK/MF/BT-PT "
          "note builders apply the markers/rows and refuse "
          "duplicates/spent/wrong-state inputs (incl. the erratum "
          "keep-both-pointers ck shape and the ck open_issue_ids append); "
          "the in-place bump version/path guards; the live rework face "
          "passes report_findings and the pure _go_block_findings checker "
          "is negative-tested on synthetic blocks (wrong order + the old "
          "comment-form gate / gateless / correct / missing erratum bullet / "
          "lost coordinate); §12 boundary positives/negatives")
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
    if T != R3Z_ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"R3Z_ANCHOR {R3Z_ANCHOR} (the ten carrier pins embed it)")
    run_production(T)


if __name__ == "__main__":
    main()
