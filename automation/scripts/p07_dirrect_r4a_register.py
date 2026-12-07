#!/usr/bin/env python3
"""P07-B26 opening + ISSUE-P07-001 solution-(b) registration (ART-P07-0049,
S-20261207-036). The R4A round.

B25 passed the external review's FINAL pass at HEAD 482b5e5 (the R3Z rework
fully accepted); B26 unlocked. This round is an OPENING round: the delivery
pointer last_completed_task_id STAYS P07-B25 and current_batch_id flips to
P07-B26; function/batch delivery states ZERO-TOUCH (FP/MT/MOD-006/intid
planes untouched; the 28 B26 candidates stay R01_SOURCE_IDENTIFIED):

  1. ISSUE-P07-001 solution (b) LANDED: automation/scripts/
     p07_register_common.py (ART-P07-0048, SHARED_TXN_MODULE per the
     ART-P06-046 precedent) — the CSV in-place row bump, the generic
     deterministic needle patcher (the r3z table-driven semantics), the
     unified state-plane updaters (BT/PT note append in+endswith, row-field
     updates, row appends, checkpoint writes with open_issue_ids add/remove,
     manifest notes append, SH/VR row appends), the zero-touch byte assertion
     and the sec.12 credential-scan tooling, with a synthetic --self-test.
     THIS script imports it (no copied helpers). ISSUE-P07-001 OPEN ->
     RESOLVED (closed_at=updated_at=the anchor); ck open_issue_ids loses it.
  2. B26 OPENED (IN_PROGRESS, BT 25 -> 26 rows / PT 111 -> 112): the int64
     assertion family, 28 functions (descriptor 0xf3a700, assert then
     same-width int; 23 Cost + 5 MMApi), sourced from the frozen P06-B15
     reports (no new analysis). The int-assertion template was validated by
     B25's first-example batch, so per AGENTS sec.8 the batch scales with NO
     fixed numeric width. Delivery belongs to the NEXT round; the B25 BT/PT
     rows gain the appended final-review/unlock note (the in+endswith design).
  3. THE ZERO-TOUCH HEADLINE (the external review's demand, the round's
     biggest difference from every prior round): all TEN historical carrier
     sources 0036..0047 are byte-untouched and their registry rows are NOT
     bumped — the per-round full re-pin maintenance mode TERMINATES per the
     ISSUE-P07-001 resolution. The historical carriers' --verify states stay
     pinned at their own registration terminals (stale BY DESIGN from R4A
     onward; the r4a full-depth predecessor spawn list is EMPTY per AGENTS
     sec.12.1 "the predecessor scope is script-maintained"); registry
     integrity is carried by the bare validator's reg==disk full-table pin.
     0034 (R3M, frozen v6) re-audited zero-touch.

Depth-switch semantics per AGENTS sec.12.1: TPG_VERIFY_DEPTH=shallow (the
default) keeps --verify / the gate from spawning predecessor verifies; =full
spawns VERIFY_PREDECESSORS — empty from R4A (see above, disclosed). The bare
validator runs in every depth. --test-refusal rewrites REG/CK/MF temporarily
and MUST NOT run concurrently with --verify / --self-test (strictly
sequential). The --verify rc is judged directly, never through a pipe.

Usage: p07_dirrect_r4a_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-refusal
"""
import ast as _ast
import builtins as _builtins
import csv, hashlib, json, os, re, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
# 验证链深度开关（AGENTS §12.1）：shallow（默认）时 --verify 只跑自身断言+裸验证
# 器；=full 时 spawn 下述显式配置的前驱列表——自 R4A 起恒为空（ISSUE-P07-001 决
# 议：历史载体不再重钉，其 --verify 定格于各自登记终态，spawn 必 FAIL 属设计使
# 然，如实披露）；登记完整性由裸验证器 reg==disk 全表承担。
VERIFY_SHALLOW = os.environ.get("TPG_VERIFY_DEPTH", "shallow") != "full"
VERIFY_PREDECESSORS = ()

BATCH = "P07-B26"              # the batch OPENED this round (stays current)
TASK = "P07-B26"
BATCH_PREV = "P07-B25"         # the delivered batch (the delivery pointer)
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

COMMON_REL = "automation/scripts/p07_register_common.py"
SCRIPT_REL = "automation/scripts/p07_dirrect_r4a_register.py"
COMMON_ART = "ART-P07-0048"
SELF_ART = "ART-P07-0049"
SNAP_ROW = "ART-P06-036"
VAL002 = "VAL-P06-002"
ISSUE_ID = "ISSUE-P07-001"

SESSION = "S-20261207-036"
ANCHOR = "2026-12-07T00:00:00Z"
PREV_SESSION = "S-20261204-035"        # the pre-round ck pointer (the r3z tail)
PREV_ANCHOR = "2026-12-04T00:00:00Z"   # the pre-round ck time
R3Y_SESSION = "S-20261204-034"         # the r3y-round rework-row session
R3X_SESSION = "S-20261201-033"         # the 0034/0031/0033/0037/FP pin session

BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

SNAP_VER_PREV = "91"
SNAP_VER_NEW = "92"
FINAL_ROWS = 3945      # 3943 + the 0048 + 0049 self rows (NO in-place bumps this round)
REG_ROWS_PRE = 3943
REG_TAIL_PREV = "ART-P07-0047"
SH_ROWS_PRE = 116
SH_ROWS_FINAL = 117
IT_ROWS = 104          # unchanged count (the ISSUE-P07-001 row updates IN PLACE)
BT_ROWS_PRE = 25
BT_ROWS_FINAL = 26
PT_ROWS_PRE = 111
PT_ROWS_FINAL = 112
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
FP_R06_STAY = 87       # FP zero-touch this round
FP_ROW_ART = "ART-P02-002"
FP_VER_STAY = "31"
MT_M6_STAY = "46"
LOG_GO = "reconstruction/app/internal/pkg/log/log.go"
INTID_GO = "reconstruction/app/internal/pkg/intid/intid.go"
INTID_TEST_GO = "reconstruction/app/internal/pkg/intid/intid_test.go"
MOD006_JSON = "analysis/reconstruction/source_mapping/MOD-006.json"
MOD008_JSON = "analysis/reconstruction/source_mapping/MOD-008.json"

B26_FIDS = (
    "FUNC-0xd18ae0", "FUNC-0xd18ba0", "FUNC-0xd18c60", "FUNC-0xd18d20",
    "FUNC-0xd18de0", "FUNC-0xd18ea0", "FUNC-0xd18f60", "FUNC-0xd19020",
    "FUNC-0xd190e0", "FUNC-0xd191a0", "FUNC-0xd19260", "FUNC-0xd19320",
    "FUNC-0xd193e0", "FUNC-0xd194a0", "FUNC-0xd19560", "FUNC-0xd19620",
    "FUNC-0xd196e0", "FUNC-0xd197a0", "FUNC-0xd19860", "FUNC-0xd19920",
    "FUNC-0xd199e0", "FUNC-0xd19aa0", "FUNC-0xd19b60", "FUNC-0xd1b5a0",
    "FUNC-0xd1b660", "FUNC-0xd1b720", "FUNC-0xd1b7e0", "FUNC-0xd1b8a0",
)

# ---- the zero-touch carrier pins (the pre-round = the post-round state) ----
R3Y_SCRIPT = "automation/scripts/p07_dirrect_r3y_register.py"
R3X_SCRIPT = "automation/scripts/p07_dirrect_r3x_register.py"
R3W_SCRIPT = "automation/scripts/p07_dirrect_r3w_register.py"
R3V_SCRIPT = "automation/scripts/p07_dirrect_r3v_register.py"
R3U_SCRIPT = "automation/scripts/p07_dirrect_r3u_register.py"
R3T_SCRIPT = "automation/scripts/p07_dirrect_r3t_register.py"
R3S_SCRIPT = "automation/scripts/p07_dirrect_r3s_register.py"
R3R_SCRIPT = "automation/scripts/p07_dirrect_r3r_register.py"
R3P_SCRIPT = "automation/scripts/p07_dirrect_r3p_register.py"
R3O_SCRIPT = "automation/scripts/p07_dirrect_r3o_register.py"
R3Z_SCRIPT = "automation/scripts/p07_dirrect_r3z_register.py"
R3M_SCRIPT = "automation/scripts/p07_dirrect_r3m_register.py"
R3N_SCRIPT = "automation/scripts/p07_dirrect_r3n_register.py"

_R3Z_TAIL = "终态钉扎维护至 R3Z 终态；sha/size 随写入重算"
CARRIER_ZT = (
    ("ART-P07-0046", R3Y_SCRIPT, "2",
     "；v2（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：run_self_test 补真实负向用例+report_findings 抽纯函数+" + _R3Z_TAIL),
    ("ART-P07-0045", R3X_SCRIPT, "3", "；v3（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：" + _R3Z_TAIL),
    ("ART-P07-0044", R3W_SCRIPT, "4", "；v4（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：" + _R3Z_TAIL),
    ("ART-P07-0043", R3V_SCRIPT, "5", "；v5（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：" + _R3Z_TAIL),
    ("ART-P07-0042", R3U_SCRIPT, "6", "；v6（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：" + _R3Z_TAIL),
    ("ART-P07-0041", R3T_SCRIPT, "7", "；v7（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：" + _R3Z_TAIL),
    ("ART-P07-0040", R3S_SCRIPT, "8", "；v8（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：" + _R3Z_TAIL),
    ("ART-P07-0039", R3R_SCRIPT, "9", "；v9（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：" + _R3Z_TAIL),
    ("ART-P07-0038", R3P_SCRIPT, "10", "；v10（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：" + _R3Z_TAIL),
    ("ART-P07-0036", R3O_SCRIPT, "11", "；v11（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：" + _R3Z_TAIL),
)
R3M_ART = "ART-P07-0034"
R3M_PRE_TAIL = ("；v6（P07-B25/S-20261201-033 B25 交付轮）：跨载体 self-test 状态耦合随动——"
                "load_mappings 接受 46 映射/summary 46+seen 集 51（历史 verify 引脚不触碰）；"
                "sha/size 随写入重算")
REWORK_ROWS = (  # the r3y-round report face: v2, zero-touch this round
    ("ART-P06-2330", "analysis/function_reports/FUNC-0xd1a8e0/analysis.md"),
    ("ART-P06-2331", "analysis/function_reports/FUNC-0xd1a8e0/metadata.json"),
    ("ART-P06-2340", "analysis/function_reports/FUNC-0xd1aa60/analysis.md"),
    ("ART-P06-2341", "analysis/function_reports/FUNC-0xd1aa60/metadata.json"),
    ("ART-P06-2370", "analysis/function_reports/FUNC-0xd1aee0/analysis.md"),
    ("ART-P06-2371", "analysis/function_reports/FUNC-0xd1aee0/metadata.json"),
)
DELIVERABLE_ROWS = (  # the delivered intid plane: version + reg==disk zero-touch
    ("ART-P07-0030", LOG_GO, "1"),
    ("ART-P07-0031", INTID_GO, "5"),
    ("ART-P07-0032", MOD008_JSON, "1"),
    ("ART-P07-0033", MOD006_JSON, "5"),
    ("ART-P07-0037", INTID_TEST_GO, "5"),
)

# ---- the pre-round exact strings (a drift is a refusal) ----
CK_R3Z_PREFIX = " P07-B25 B25 外审二轮整改自测补强轮（S-20261204-035"
MF_R3Z_PREFIX = (" P07-B25 B25 external-review round-2 rework: the r3y v2 "
                 "self-test negatives + the table-driven ten-carrier re-pin "
                 "(S-20261204-035")
R3Z_VAL002_FOLLOW = "；executed_at 跟随 v91 快照（P07-B25 外审二轮整改自测补强登记）"
R3Z_B25_NOTE = ("；⑩外审二轮整改（S-20261204-035 R3Z 轮）：外审二轮有条件通过 @HEAD 746d12e，"
                "3 项发现全落地=r3y 0046 v2 自测负向补强（report_findings 抽纯函数 "
                "_go_block_findings+run_self_test 合成错误顺序/正确/缺 bullet/丢坐标 4 负向"
                "+正确正对照）+登记脚本膨胀 ISSUE-P07-001 登记（OPEN：(a) R3Z 表驱动重钉"
                "已践行 (b) B26 引入 p07_register_common.py 公共模块）+VR VAL-P07-001..008 "
                "执行实测记录（r3z 写盘后顺序终门逐一复核）；R3Z 表驱动十载体重钉（0046 v2/"
                "0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/"
                "0036 v11，0034 冻结零触碰再审计）；B26 仍锁（待 R3Z 复审通过）")
PREV_CK_NEXT_PLAN = ('R3Z 外审二轮整改登记轮完成（P07-B25，S-20261204-035）：外审二轮有条件通过 '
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

# ---- this round's record texts ----
CK_R4A_PREFIX = " P07-B26 B26 开批轮+ISSUE-P07-001 公共模块落地轮（S-20261207-036"
CK_R4A_NOTE = (' P07-B26 B26 开批轮+ISSUE-P07-001 公共模块落地轮（S-20261207-036，锚点 {T}）：'
 'B25 外审终审通过（GitHub 静态审核对象 HEAD 482b5e5，R3Z 二轮整改全落地），B26 解锁开批；'
 '本轮=R4A 登记轮（开批轮语义：last_completed_task_id 留 P07-B25 交付，current_batch_id 翻 '
 'P07-B26；FP/MT/MOD-006/intid 面零触碰，函数状态零触碰）。①ISSUE-P07-001 (b) 落地：'
 'automation/scripts/p07_register_common.py 公共模块（ART-P07-0048，类型 SHARED_TXN_MODULE '
 '沿 ART-P06-046 先例）从 r3z 真实复用逻辑抽离（非复制壳子）：CSV 行级 bump（原地升版+size/'
 'sha 实算+in-place 行守卫）、通用确定性 needle patcher（唯一匹配，spent/missing/ambiguous '
 '即 PATCHER REFUSAL，语义与 r3z 表驱动一致）、状态面统一更新入口（BT/PT note 追加 in+'
 'endswith 双守卫、通用行字段更新、通用行追加（重复 id/tail 漂移即拒）、checkpoint 字段写入'
 '（want 前置/spent 守卫+open_issue_ids 增删）、manifest notes 追加、session_history/VR 行'
 '追加）、零触碰断言工具（给定文件清单断言字节未变）、§12 凭据扫描工具；自带 --self-test '
 '合成正负对照 PASS；本轮 r4a 脚本（ART-P07-0049）已实际 import 之；ISSUE-P07-001 '
 'OPEN→RESOLVED（resolution 写明 (a) R3Z 已践行+(b) 本轮落地、本轮 r4a 已 import、自 R4B '
 '起新登记脚本一律 import；closed_at=updated_at=锚点；artifact_ids 增列 ART-P07-0048），'
 'checkpoint open_issue_ids 移除该项（10 项 P06 既有 open 保持）。②B26 开批（IN_PROGRESS，'
 'BT 25→26 行/PT 111→112 行）：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int；'
 'Cost 族 23+MMApi 族 5，全 intid.go 成本键取值函数），来源=P06-B15 冻结报告（DWARF 细分'
 '已备，无需新分析）；int 断言模板已经 B25 首例批验证（8 同构+HttpCodeInt 分化），按 §8 '
 '放量口径（87630ce）组批，批宽不写死数值，按族剩余量与登记/复审轮固定成本摊销自适应；'
 'B26 行 notes 注明公共模块已落地 R4B 起 import；FP/MT 函数状态零触碰（28 函数保持 '
 'R01_SOURCE_IDENTIFIED/F06）；B25 行追加终审通过+开批尾注（in+endswith 设计接受追加）。'
 '③零触碰面（本轮与以往轮最大区别，外审要求）：10 个历史载体源码（0036..0047 全部）本轮'
 '源码字节零改动、登记行零 bump（reg==disk 钉扎由裸验证器全表承担）——ISSUE-P07-001 决议'
 '落地：每轮全量级联重钉维护模式自本轮终止，历史载体 --verify 相应定格于各自登记终态'
 '（陈旧为设计使然，如实披露；深度开关 full 的前驱 spawn 列表自本轮起为空——AGENTS §12.1 '
 '前驱范围由脚本维护）；0034 冻结 v6 零触碰再审计；3 份整改报告与 metadata、intid.go/'
 'intid_test.go、FP/MT/MOD-006/MOD-008、EVREG、AGENTS.md、冻结面 0014-0016、0034/R3N 冻结链、'
 'UNTOUCHED 行（0017..0029+0035）零触碰。④核验面：公共模块 --self-test+r4a --self-test '
 '合成正负对照全 PASS+r4a 写盘后顺序终门（公共模块 self-test→r4a self-test→r4a verify→'
 '裸验证器 3945 行 PASS 0 drift→gofmt 零输出，严禁并发，rc 与 VR 记录不符即 FATAL 回滚）+'
 '§12 扫描全部新文本（公共模块+本脚本+全部新记录文本）零命中；gofmt -l 零输出（公共模块/'
 '本脚本为 Python 不适用 gofmt，Go 面零触碰故 gofmt 保持零输出）；go build BLOCK（go.sum '
 '未生成+DEP-082 内网模块，R07 属 P09 既有事项——如实记录不虚报，测试未实际运行）。本 '
 'checkpoint last_session_id=S-20261207-036（恒等会话尾行）+current_batch_id=P07-B26（开批'
 '翻批）+current_module_id=MOD-006（保持）+last_completed_task_id=P07-B25（开批轮语义：交付'
 '指针留上批）+last_checkpoint_time=锚点+next_session_plan 重写（R4B 交付轮）+notes 追加本段'
 '（历史段落零改写）+open_issue_ids 移除 ISSUE-P07-001；manifest status 不动，notes 追加'
 '英文段；S-20261207-036 会话行。')

R4A_CK_NEXT_PLAN = ('R4A 登记轮完成（B26 开批+公共模块落地，S-20261207-036）：ISSUE-P07-001 (b) '
 '落地——automation/scripts/p07_register_common.py 公共模块（ART-P07-0048，SHARED_TXN_MODULE '
 '沿 ART-P06-046 先例）：CSV 行级 bump/通用确定性 needle patcher/状态面统一更新入口（BT/PT '
 'note 追加 in+endswith、FP/MT 行更新、checkpoint 字段写入、manifest notes 追加、'
 'session_history/VR 行追加）/零触碰断言/§12 凭据扫描，自带 --self-test 合成正负对照 PASS；'
 '本轮 r4a 脚本（ART-P07-0049）已实际 import 公共模块，自 R4B 起新登记脚本一律 import 而非'
 '复制；ISSUE-P07-001 RESOLVED（closed_at=锚点），历史载体 0036..0047 源码字节零改动成为'
 '常例（每轮全量重钉维护终止；历史载体 --verify 定格于各自登记终态，登记完整性由裸验证器 '
 'reg==disk 全表承担——既定披露）。B26 已开批（IN_PROGRESS）：int64 断言族 28 函数（描述符 '
 '0xf3a700，断言后同宽转 int；Cost 族 23+MMApi 族 5），来源=P06-B15 冻结报告（DWARF 细分'
 '已备：intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4），'
 '交付属 R4B 交付轮：28 函数 R01→R06 源码实现+intid.go 续建+MOD-006 mapping 46→74 三方'
 '调和+intid_test.go 增测+FP/MT 落表；R4B 登记脚本 import p07_register_common；策略按 §8 '
 '放量（模板经 B25 验证，批宽不写死数值）；R07 编译验证属 P09（go.sum 既有阻塞如实保留）；'
 'P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户'
 '操作）')

MF_R4A_PREFIX = (" P07-B26 B26 opening + ISSUE-P07-001 solution-(b) landed "
                 "(S-20261207-036")
MF_R4A_NOTE = (" P07-B26 B26 opening + ISSUE-P07-001 solution-(b) landed "
 "(S-20261207-036, anchor {T}): B25 passed the external review's FINAL pass at "
 "HEAD 482b5e5 (the R3Z rework fully accepted) and B26 unlocked. (1) The shared "
 "module automation/scripts/p07_register_common.py (ART-P07-0048, "
 "SHARED_TXN_MODULE per the ART-P06-046 precedent) extracted from the r3z "
 "re-use surface (not a copy shell): the CSV in-place row bump (version +1, "
 "size/sha256 recomputed from the new bytes, in-place guards), the generic "
 "deterministic needle patcher (unique-match; spent/missing/ambiguous -> "
 "PATCHER REFUSAL, the r3z table-driven semantics), the unified state-plane "
 "updaters (BT/PT note append with the in+endswith guards, generic row-field "
 "updates, generic row appends with duplicate/tail guards, checkpoint field "
 "writes with want/spent guards and open_issue_ids add/remove, manifest notes "
 "append, session_history/VR row appends), the zero-touch byte assertion tool, "
 "and the sec.12 credential-scan tooling; a synthetic --self-test "
 "(positive+negative) PASSES. The r4a script (ART-P07-0049) imports it THIS "
 "round; from R4B every new registration script imports the module instead of "
 "copying. ISSUE-P07-001 OPEN -> RESOLVED (closed_at=updated_at=the anchor; "
 "the IT artifact_ids gains ART-P07-0048). (2) B26 opened (IN_PROGRESS, BT "
 "25 -> 26 rows / PT 111 -> 112): the int64 assertion family, 28 functions "
 "(descriptor 0xf3a700, assert then same-width int; 23 Cost + 5 MMApi, all "
 "intid.go cost-key getters), sourced from the frozen P06-B15 reports (no new "
 "analysis); the int-assertion template was validated by B25's first-example "
 "batch, so per AGENTS sec.8 the batch scales with NO fixed numeric width; "
 "delivery belongs to the NEXT (R4B) round — FP/MT zero-touch this round, the "
 "28 candidates stay R01_SOURCE_IDENTIFIED; the B25 BT/PT rows gain the "
 "appended final-review/unlock note (the in+endswith design accepts appends). "
 "(3) THE ZERO-TOUCH HEADLINE (the external review's demand): all TEN "
 "historical carrier sources (0036..0047) byte-untouched and their registry "
 "rows NOT bumped this round — the per-round full re-pin maintenance mode "
 "TERMINATES per the ISSUE-P07-001 resolution; the historical carriers' "
 "--verify states stay pinned at their own registration terminals (stale BY "
 "DESIGN from R4A onward, disclosed; the r4a full-depth predecessor spawn "
 "list is EMPTY per AGENTS sec.12.1 script-maintained scope); registry "
 "integrity is carried by the bare validator's reg==disk full-table pin "
 "(3945 rows, 0 drift). 0034 (R3M, frozen v6) re-audited zero-touch. (4) "
 "Verification: the common module --self-test + the r4a --self-test synthetic "
 "positive/negative ALL PASS + the r4a post-write sequential terminal gate "
 "(common self-test -> r4a self-test -> r4a verify -> the bare validator at "
 "3945 rows PASS 0 drift -> gofmt; STRICTLY sequential, never concurrent with "
 "--test-refusal; any rc/marker mismatch -> FATAL + full rollback) + the "
 "sec.12 scan over ALL new texts zero hits; gofmt -l zero output (the two new "
 "files are Python — gofmt does not apply; the Go face is zero-touch so gofmt "
 "stays clean); go build BLOCKED (go.sum not yet generated + the DEP-082 "
 "internal module — R07 belongs to P09, recorded as-is; the tests are NOT "
 "claimed to have run). This checkpoint's last_session_id = S-20261207-036 "
 "(== the session_history tail), current_batch_id = P07-B26 (the opening "
 "flip), current_module_id = MOD-006 (kept), last_completed_task_id = P07-B25 "
 "(the opening-round semantics: the delivery pointer stays with the delivered "
 "batch), last_checkpoint_time = the anchor, next_session_plan rewritten (the "
 "R4B delivery round), notes gained this appended paragraph (history "
 "zero-rewritten), open_issue_ids lost ISSUE-P07-001; the manifest status "
 "field NOT touched; the S-20261207-036 session row appended.")

# ---- session_history row texts ----
SH_ROW_GOAL = ("R4A 登记轮（B26 开批+公共模块落地）：ISSUE-P07-001 (b) 落地=p07_register_common.py "
              "公共模块（ART-P07-0048 自测 PASS）+B26 开批（int64 断言族 28 函数 IN_PROGRESS）+"
              "ISSUE-P07-001 OPEN→RESOLVED+快照 036 v92@3945 行")
SH_ROW_FIDS = ("零函数状态触碰（B26 开批登记+公共模块落地；28 候选函数保持 R01_SOURCE_IDENTIFIED；"
              "FP/MT/MOD-006/intid 面零触碰）")
SH_ROW_WORK = ("p07_dirrect_r4a_register.py 生产（ART-P07-0049 自注册，import p07_register_common，"
              "快照 v92@3945 行 0 drift，锚点 {T}）；①ISSUE-P07-001 (b) 落地：公共模块 ART-P07-0048 "
              "（CSV 行级 bump/通用确定性 needle patcher（唯一匹配 spent/missing/ambiguous 即 "
              "REFUSAL）/状态面统一更新入口（BT/PT note 追加 in+endswith、行字段更新、行追加、"
              "checkpoint 字段写入+open_issue_ids 增删、manifest notes 追加、SH/VR 行追加）/零触碰"
              "断言/§12 凭据扫描，自带 --self-test 合成正负对照 PASS）；②ISSUE-P07-001 OPEN→RESOLVED"
              "（closed_at=updated_at=锚点，open_issue_ids 移除）；③B26 开批（IN_PROGRESS，BT 25→26/"
              "PT 111→112）：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int，Cost 23+MMApi 5），"
              "来源=P06-B15 冻结报告，int 断言模板经 B25 验证按 §8 放量批宽不写死数值，FP/MT 零触碰；"
              "④B25 行追加终审通过（HEAD 482b5e5）+B26 解锁尾注（in+endswith）；⑤零触碰：10 历史载体"
              "（0036..0047）源码字节零改动+登记行零 bump（每轮全量重钉终止，历史载体 --verify 定格"
              "陈旧为设计使然如实披露，full 前驱列表为空，登记完整性由裸验证器 reg==disk 全表承担）+"
              "0034 冻结 v6 再审计；⑥§12 扫描零命中；gofmt -l 零输出；go build BLOCK（go.sum 未生成+"
              "DEP-082 内网模块，R07 属 P09——如实记录不虚报，测试未实际运行）")
SH_ROW_ARTS = ("ART-P07-0048（p07_register_common.py 共享模块 SHARED_TXN_MODULE）；"
              "ART-P07-0049（本脚本 REGISTRATION_SCRIPT）；ART-P06-036 v92（快照重生成）；"
              "issue_tracker ISSUE-P07-001 OPEN→RESOLVED；batch_tasks/project_tasks P07-B26 开批行"
              "新增+P07-B25 行终审通过随注；validation_results VAL-P07-009..016 八行")
SH_ROW_PLAN = ("R4B 交付轮：B26 28 函数 R01→R06 源码实现（int64 断言族，描述符 0xf3a700，断言后"
              "同宽转 int）+intid.go 续建+MOD-006 mapping 46→74 三方调和+intid_test.go 增测+FP/MT "
              "落表；登记脚本 import p07_register_common（公共模块已落地 ART-P07-0048）；策略按 §8 "
              "放量（模板经 B25 验证，批宽不写死数值）；R07 编译验证属 P09（go.sum 既有阻塞如实保留）；"
              "P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换"
              "待用户操作）")
SH_ROW_NOTES = ("开批登记轮（函数状态零触碰；与以往轮最大差异=历史载体 0036..0047 源码零改动+登记行"
               "零 bump，每轮全量重钉维护模式经 ISSUE-P07-001 决议终止，历史载体 --verify 定格陈旧为"
               "设计使然如实披露，full 深度前驱 spawn 列表自本轮起为空——AGENTS §12.1 前驱范围由脚本"
               "维护）；VR 较简报 7 项多 1 条 refusal drill 行（VAL-P07-016，强化项如实披露）；IT "
               "row col13 artifact_ids 随 resolution 增列 ART-P07-0048；锚点 {T}；36/036 v92")

B25_R4A_NOTE = ("；⑪外审终审通过+B26 开批（S-20261207-036 R4A 轮）：外审终审通过（GitHub 静态审核"
               "对象 HEAD 482b5e5，R3Z 二轮整改全落地），B26 解锁开批=int64 断言族 28 函数（描述符 "
               "0xf3a700，断言后同宽转 int；首例批+放量候选按 §8 自适应，批宽不写死数值，交付属后续"
               "收口轮）；公共模块 p07_register_common.py 落地（ART-P07-0048），本轮 r4a（"
               "ART-P07-0049）已实际 import，R4B 起新登记脚本一律 import；ISSUE-P07-001 RESOLVED"
               "（历史载体 0036..0047 源码字节零改动成为常例，每轮全量重钉终止——既定披露）")

B26_BT_ROW = [
    "P07-B26", "MOD-006",
    "B26 放量批：intid int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）",
    "adaptive_homogeneous_family_scale_up",
    ";".join(B26_FIDS), "28",
    ("MIXED(28 业务 R01_SOURCE_IDENTIFIED 起批；int 断言模板经 B25 首例批验证（8 同构+"
     "HttpCodeInt 分化），28 函数同族同构（断言 0xf3a700+断言后同宽转 int，amd64 int64==int "
     "同宽零指令）；深度=R02..R06 每函数源码实现；占位纪律=证据驱动受控占位；编译 R07 留 P09)"),
    "P06-B15;P07-B21;P07-B22;P07-B23;P07-B24;P07-B25",
    "1", "",
    "IN_PROGRESS", "S-20261207-036",
    ("analysis/function_reports/FUNC-0xd18ae0..FUNC-0xd1b8a0(P06-B15 五件套交付件);"
     "ghidra_proj/tpg_app.gpr;analysis/disassembly/db(ART-P04-009);"
     "tracking/csv/function_master.csv(ART-P02-001);tracking/csv/dependency_master.csv;"
     "reconstruction/go.mod;reconstruction/app/internal/pkg/intid/intid.go(B25 后 46 函数)"),
    ("reconstruction/app/internal/pkg/intid/intid.go(续建，计划路径，待 B26 收口登记);"
     "analysis/reconstruction/source_mapping/MOD-006.json(续建，计划);"
     "reconstruction/app/internal/pkg/intid/intid_test.go(续建，计划);"
     "tracking/csv/function_progress.csv(28 行 R06，实施收口轮落表)"),
    ("三方一致 28/28（mapping.file 存在+symbol 按形态解析+映射 r_state==function_progress 列，"
     "R06 短形归一）；函数头四要素 28/28；int64 断言族同构成员坐标逐一相符（断言 0xf3a700+"
     "断言后同宽转 int）；intid 剩余 42→14 如实调和（mapping summary==module_tasks rec=="
     "源码函数数）；gofmt -l 零输出；go.mod↔dependency_master 无新增依赖；§12 扫描新交付面"
     "零命中；本批 --verify PASS"),
    ("①开批行先行：本行为开批态行（status=IN_PROGRESS，actual_effort_hours 留空待收口回填）；"
     "②解锁链：B25 外审终审通过（GitHub 静态审核 @HEAD 482b5e5，R3Z 整改全落地）B26 解锁"
     "（S-20261207-036 R4A 轮开批）；③int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int，"
     "amd64 同宽零指令）：Cost 族 23（InterfaceFirstWordCostInt..ModelIntervalCostInt）+MMApi 族 5"
     "（MMApiTextSensiCostInt..MMApiTotalCostInt），全部 intid.go 成本键取值函数；④int 断言模板"
     "已经 B25 首例批验证（8 同构+HttpCodeInt 分化），int64 族同为断言+同宽转 int 模板，按 AGENTS "
     "§8 放量口径（87630ce）组批放量，批宽不写死数值，按族剩余量与登记/复审轮固定成本摊销自适应；"
     "⑤公共模块已落地（ART-P07-0048），R4B 起新登记脚本 import p07_register_common"
     "（ISSUE-P07-001 RESOLVED）；⑥DWARF 细分事实已由 P06-B15 报告恢复（intid 剩余 42=int64 断言 "
     "28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4），无需新分析；⑦R07 编译验证属 P09"
     "（go.sum 留 P09 生成）；⑧交付属后续收口轮，本行仅开批登记（FP/MT 函数状态零触碰，28 函数"
     "保持 R01_SOURCE_IDENTIFIED）"),
]
B26_PT_ROW = [
    "P07-B26", "P07",
    "P07-B26 放量批：intid int64 断言族 28 函数（MOD-006）源码重建",
    ("B26 开批（S-20261207-036 外审终审通过解锁）：intid int64 断言族 28 函数（描述符 0xf3a700，"
     "断言后同宽转 int）：Cost 族 23（InterfaceFirstWordCostInt..ModelIntervalCostInt）+MMApi 族 5"
     "（MMApiTextSensiCostInt..MMApiTotalCostInt），全部 intid.go 成本键取值函数；深度 R02..R06；"
     "编译 R07 留 P09；交付属后续收口轮（本行开批登记）"),
    "P07-B25", "", "IN_PROGRESS", "AI", "P07-B26",
    B26_BT_ROW[12], B26_BT_ROW[13], B26_BT_ROW[14],
    ANCHOR, "",
    ("①开批行先行：本行为开批态行（status=IN_PROGRESS，completed_at 留空待收口回填）；"
     "②解锁链：B25 外审终审通过（HEAD 482b5e5）B26 解锁（S-20261207-036 R4A 轮）；③int64 断言族 "
     "28 函数（0xf3a700，同宽转 int）：Cost 23+MMApi 5；④int 断言模板经 B25 验证，按 §8 放量"
     "（批宽不写死数值）；⑤公共模块已落地（ART-P07-0048），R4B 起新登记脚本 import "
     "p07_register_common；⑥交付属后续收口轮，FP/MT 函数状态零触碰（28 函数保持 "
     "R01_SOURCE_IDENTIFIED）；⑦R07 编译验证属 P09（go.sum 留 P09 生成）"),
]

IT_RESOLUTION = ("(a) R3Z 轮（S-20261204-035）已践行表驱动重钉+共享 helper；(b) 公共模块 "
    "automation/scripts/p07_register_common.py 本轮（R4A/S-20261207-036）落地并自测通过"
    "（ART-P07-0048 v1），本轮 r4a 脚本（ART-P07-0049）已实际 import 之；自 R4B 起新登记脚本"
    "一律 import 公共模块而非复制历史载体源码，历史冻结载体（0036..0047）源码字节零改动成为"
    "常例（每轮全量重钉维护模式终止；历史载体 --verify 相应定格于各自登记终态，登记完整性由"
    "裸验证器 reg==disk 全表承担——既定披露）")

SNAP92_DESC = ("VAL-P06-002 验证记录（v92：P07-B26 开批+公共模块落地登记（ISSUE-P07-001 (b) 落地="
    "p07_register_common.py 公共模块 ART-P07-0048 自测 PASS+ART-P07-0049 r4a 自注册（import 公共"
    "模块，历史载体 0036..0047 源码零改动、登记行零 bump——每轮全量重钉终止）+B26 开批行 BT/PT "
    "新增（int64 断言族 28 函数 0xf3a700，IN_PROGRESS）+B25 行终审通过随注+ISSUE-P07-001 "
    "OPEN→RESOLVED+VR 新增 VAL-P07-009..016 执行实测记录）后最终文件集重生成，行数=提交树登记"
    "行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述"
    "与 ISSUE-P06-014）")

COMMON_DESC = ("P07 登记公共模块（ISSUE-P07-001 (b) 落地，R4A/S-20261207-036）：从 r3z 真实复用逻辑"
    "抽离（非复制壳子）：CSV 行级 bump（原地升版+size/sha 实算+in-place 行守卫）、通用确定性 "
    "needle patcher（唯一匹配，spent/missing/ambiguous 即 PATCHER REFUSAL，语义与 r3z 表驱动"
    "一致）、状态面统一更新入口（BT/PT note 追加 in+endswith 双守卫、通用行字段更新、通用行追加"
    "（重复 id/tail 漂移即拒）、checkpoint 字段写入（want/spent 守卫+open_issue_ids 增删）、"
    "manifest notes 追加、session_history/VR 行追加）、零触碰断言工具、§12 凭据扫描工具；自带 "
    "--self-test 合成正负对照 PASS；类型 SHARED_TXN_MODULE 沿 ART-P06-046（p06_txn.py）先例；"
    "本轮 r4a 脚本（ART-P07-0049）已实际 import，自 R4B 起新登记脚本一律 import 而非复制历史"
    "载体源码")

SELF_DESC = ("P07-B26 B26 开批+ISSUE-P07-001 公共模块落地登记脚本（R4A，函数状态零触碰，开批轮"
    "语义：current_batch_id 翻 P07-B26、last_completed_task_id 留 P07-B25）：①公共模块 "
    "ART-P07-0048 登记（ISSUE-P07-001 (b) 落地，本脚本实际 import 之——登记行 bump/needle "
    "patcher/状态面更新/零触碰断言/§12 扫描全部经公共模块）；②ISSUE-P07-001 OPEN→RESOLVED"
    "（closed_at=updated_at=锚点，checkpoint open_issue_ids 移除）；③B26 开批（BT/PT 新增 "
    "IN_PROGRESS 行：int64 断言族 28 函数，描述符 0xf3a700，断言后同宽转 int，Cost 23+MMApi 5，"
    "来源=P06-B15 冻结报告；int 断言模板经 B25 验证按 §8 放量，批宽不写死数值；FP/MT 零触碰）+"
    "B25 行追加终审通过（HEAD 482b5e5）+解锁尾注（in+endswith）；④零触碰（外审要求，与以往轮"
    "最大区别）：10 历史载体源码（0036..0047）字节零改动+登记行零 bump——每轮全量重钉维护终止"
    "（历史载体 --verify 定格陈旧为设计使然如实披露，full 深度前驱列表为空——AGENTS §12.1 由"
    "脚本维护，登记完整性由裸验证器 reg==disk 全表承担）；0034 冻结 v6 再审计；⑤核验面：公共"
    "模块 --self-test+本脚本 --self-test 合成正负对照+写盘后顺序终门（公共模块 self-test→r4a "
    "self-test→r4a verify→裸验证器 3945 行 0 drift→gofmt，严禁并发，rc/输出与 VR 不符即 FATAL "
    "回滚）+§12 扫描零命中；深度开关语义见 AGENTS §12.1 与模块头注（shallow 默认不向下 spawn；"
    "full 前驱列表恒空）；go build BLOCK（go.sum 未生成+DEP-082 内网模块，R07 属 P09——如实"
    "记录不虚报，测试未实际运行）；事务=一次性守卫（registry 行存在性判据）+严格前置状态断言+"
    "BaseException 字节回滚+零触碰断言；自带 --self-test/--verify/--test-refusal；VR 较简报 7 项"
    "多 1 条 refusal drill 行（VAL-P07-016，强化项如实披露）")

VR_ENV = "linux/python3 -I；预演副本逐字节实测+真仓收口复跑比对确认"
VR_ROWS_SPEC = (
    ("VAL-P07-009", "p07_register_common --self-test（公共模块合成自测）",
     "rc=0；SELF-TEST PASS（全部工具合成正负对照）",
     "rc=0；SELF-TEST PASS 行在输出中", "SELF-TEST PASS"),
    ("VAL-P07-010", "r4a --self-test（本轮脚本合成+盘面守卫自测）",
     "rc=0；SELF-TEST PASS", "rc=0；SELF-TEST PASS 行在输出中", "SELF-TEST PASS"),
    ("VAL-P07-011", "r4a 生产（含包络门禁+写盘后顺序终门）",
     "rc=0；OK P07-B26 opening + common module written",
     "rc=0；OK P07-B26 opening + common module written 行在输出中",
     "OK P07-B26 opening + common module written"),
    ("VAL-P07-012", "r4a --verify（TPG_VERIFY_DEPTH=shallow）",
     "rc=0；R4A VERIFY PASS", "rc=0；R4A VERIFY PASS 行在输出中", "R4A VERIFY PASS"),
    ("VAL-P07-013", "裸验证器 p06_validate_registry.py",
     "rc=0；PASS 3945 rows 0 drift", "rc=0；快照 3945 行 PASS 0 drift", ""),
    ("VAL-P07-014", "gofmt -l reconstruction/app", "rc=0；空输出", "rc=0；空输出", ""),
    ("VAL-P07-015", "§12 凭据扫描（公共模块+r4a+全部新记录文本）",
     "rc=0；零命中", "rc=0；零命中（scan_new_files/scan_new_record_texts 未 FATAL）", ""),
    ("VAL-P07-016", "r4a --test-refusal（顺序执行，严禁与 verify/self-test 并发）",
     "rc=0；REFUSAL-TEST PASS 三注入全拒盘面零字节",
     "rc=0；REFUSAL-TEST PASS 行在输出中", "REFUSAL-TEST PASS"),
)
R4A_VAL002_FOLLOW = "；executed_at 跟随 v92 快照（P07-B26 开批+公共模块落地登记）"


# ------------------------------- builders ------------------------------------

def build_registry(ar0, T):
    out = common.append_registry_row(ar0, common.build_registry_row(
        COMMON_ART, TASK, BATCH, "SHARED_TXN_MODULE", COMMON_REL,
        f"{ROOT}/{COMMON_REL}", COMMON_DESC, T, SESSION,
        related="ART-P06-046;ART-P07-0047"), tag="reg-0048")
    out = common.append_registry_row(out, common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P06-035"), tag="reg-0049")
    return out


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i = common.find_row(out, 0, VAL002, "VAL-P06-002")
    r = out[i]
    if R4A_VAL002_FOLLOW in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v92 marker already present (target spent)")
    if not r[15].endswith(R3Z_VAL002_FOLLOW):
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} not at the R3Z tail (drifted)")
    if r[14] != PREV_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} executed_at {r[14]!r} drifted")
    r[14] = T
    r[15] = r[15] + R4A_VAL002_FOLLOW
    prev = "VAL-P07-008"  # the pre-round VR tail (precondition-pinned)
    for vid, name, exp, act, _marker in VR_ROWS_SPEC:
        scope = COMMON_ART if vid == "VAL-P07-009" else SELF_ART
        arts = {"VAL-P07-009": COMMON_ART,
                "VAL-P07-010": SELF_ART, "VAL-P07-011": SELF_ART,
                "VAL-P07-012": SELF_ART, "VAL-P07-016": SELF_ART}.get(vid, "")
        out = common.append_row(out, [vid, "STATIC_CONSISTENCY", "ARTIFACT",
                                      scope, name, VR_ENV, BINARY_ID, "-", exp,
                                      act, "PASS", "-", "", arts, T,
                                      "实测结果；预演副本逐字节实测，真仓收口复跑比对确认"],
                                want_tail_id=prev, tag=f"vr-{vid}")
        prev = vid
    return out


def build_it(it_rows, T):
    return common.update_fields(it_rows, 0, ISSUE_ID,
                                {8: "RESOLVED", 12: IT_RESOLUTION,
                                 13: "ART-P07-0047;ART-P07-0048",
                                 15: T, 16: T},
                                want_cols={8: "OPEN", 16: ""}, tag="it")


def build_ck(c, T):
    return common.checkpoint_update(
        c,
        {"last_session_id": SESSION,
         "last_checkpoint_time": T,
         "next_session_plan": R4A_CK_NEXT_PLAN,
         "current_batch_id": BATCH,
         # the opening-round semantics: last_completed_task_id STAYS P07-B25
        },
        want={"status": "P07_IN_PROGRESS",
              "current_phase": "P07_IN_PROGRESS",
              "current_module_id": "MOD-006",
              "current_batch_id": BATCH_PREV,
              "last_completed_task_id": BATCH_PREV,
              "last_session_id": PREV_SESSION,
              "last_checkpoint_time": PREV_ANCHOR,
              "next_session_plan": PREV_CK_NEXT_PLAN},
        notes_append=CK_R4A_NOTE.replace("{T}", T),
        notes_spent_marker=CK_R4A_PREFIX,
        notes_guard_prefix=CK_R3Z_PREFIX,
        open_issue_remove=(ISSUE_ID,),
        tag="ck")


def build_mf(m, T):
    return common.manifest_update(m, MF_R4A_NOTE.replace("{T}", T),
                                  MF_R4A_PREFIX, MF_R3Z_PREFIX,
                                  status_expect=MF_STATUS_OK,
                                  binary_id_expect=BINARY_ID, tag="mf")


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-07", SH_ROW_GOAL, "P07", TASK,
           SH_ROW_FIDS, SH_ROW_WORK.replace("{T}", T), SH_ROW_ARTS,
           "0", "0", "0", "tracking/session/session_checkpoint.json",
           SH_ROW_PLAN, SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return common.append_row(sh_rows, row, want_tail_id=PREV_SESSION, tag="sh")


def build_bt(bt_rows):
    out = common.append_note(bt_rows, 0, 15, BATCH_PREV, B25_R4A_NOTE,
                             want_pre_tail=R3Z_B25_NOTE, tag="bt-b25")
    return common.append_row(out, B26_BT_ROW, want_tail_id=BATCH_PREV,
                             tag="bt-b26")


def build_pt(pt_rows):
    out = common.append_note(pt_rows, 0, 14, BATCH_PREV, B25_R4A_NOTE,
                             want_pre_tail=R3Z_B25_NOTE, tag="pt-b25")
    return common.append_row(out, B26_PT_ROW, want_tail_id=BATCH_PREV,
                             tag="pt-b26")


# --------------------------- delivered-plane checks ---------------------------

def deliverable_findings():
    """The delivered plane is ZERO-TOUCH this round; the checks re-run so a
    regression cannot slip past (the r3z equivalents, via the live files)."""
    out = []
    itext = open(f"{ROOT}/{INTID_GO}", encoding="utf-8").read()
    if "s, _ := v.(string)" in itext:
        out.append("intid.go: the comma-ok form survives (the R3P erratum unapplied)")
    if "return v.(string)" not in itext or "return v.(bool)" not in itext \
            or "return v.(int)" not in itext:
        out.append("intid.go: the single-value assertion forms missing")
    nfunc = len(re.findall(r"^func [A-Z]", itext, re.M))
    if nfunc != 46:
        out.append(f"intid.go: {nfunc} exported function declarations != 46")
    m6 = json.load(open(f"{ROOT}/{MOD006_JSON}", encoding="utf-8"))
    if m6.get("summary") != {"total": 88, "implemented": 46, "placeholder": 0}:
        out.append(f"MOD-006 summary drift {m6.get('summary')!r}")
    if len({m.get("function_id") for m in m6.get("mappings", [])}) != 46:
        out.append("MOD-006 mappings drifted (expected 46)")
    ttext = open(f"{ROOT}/{INTID_TEST_GO}", encoding="utf-8").read()
    if "func TestHttpCodeInt(" not in ttext:
        out.append(f"{INTID_TEST_GO}: the B25 divergence test TestHttpCodeInt missing")
    return out


# ------------------------------- production -----------------------------------

def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"R4A anchor {ANCHOR}")
    ar0 = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard (BEFORE all preconditions; keys on RECORD existence) ----
    hits = []
    if any(a in byid for a in (COMMON_ART, SELF_ART)):
        hits.append("artifact_registry: " + "/".join(a for a in (COMMON_ART, SELF_ART)
                                                     if a in byid))
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_R4A_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R4A paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R4A_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R4A paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    common.assert_cols(_vr0, 16, "validation_results(pre)")
    _spec_ids = {vid for vid, _n, _e, _a, _m in VR_ROWS_SPEC}
    if any(r and r[0] in _spec_ids for r in _vr0[1:]):
        hits.append("validation_results: VAL-P07-009..016 rows already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and R4A_VAL002_FOLLOW in _v2m[0][15]:
        hits.append(f"validation_results: {VAL002} v92 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    common.assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _r036_0 = byid.get(SNAP_ROW)
    if _r036_0 is not None and _r036_0[10] == SNAP_VER_NEW:
        hits.append(f"artifact_registry: {SNAP_ROW} already at v{SNAP_VER_NEW}")
    _it0g = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(_it0g, 17, "issue_tracker(guard)")
    _i1 = [r for r in _it0g[1:] if r and r[0] == ISSUE_ID]
    if _i1 and _i1[0][8] == "RESOLVED":
        hits.append(f"issue_tracker: {ISSUE_ID} already RESOLVED")
    _bt0g = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0g, 16, "batch_tasks(guard)")
    if any(r and r[0] == BATCH for r in _bt0g[1:]):
        hits.append(f"batch_tasks: {BATCH} row already present")
    _pt0g = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0g, 15, "project_tasks(guard)")
    if any(r and r[0] == BATCH for r in _pt0g[1:]):
        hits.append(f"project_tasks: {BATCH} row already present")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions (the post-R3Z state) ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != BATCH_PREV \
            or _ck0.get("current_module_id") != "MOD-006" \
            or _ck0.get("last_completed_task_id") != BATCH_PREV \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R3Z state")
    if _ck0.get("last_session_id") != \
            (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R4A base")
    if _ck0.get("next_session_plan") != PREV_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if CK_R3Z_PREFIX not in _ck0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: checkpoint R3Z history paragraph missing")
    ids0 = list(_ck0.get("open_issue_ids") or [])
    if ISSUE_ID not in ids0 or len(ids0) != 11:
        sys.exit(f"PRECONDITION REFUSAL: ck open_issue_ids drifted ({len(ids0)} ids)")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if MF_R3Z_PREFIX not in _mf0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: manifest R3Z paragraph missing")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail="
                 f"{(ar0[-1][0] if ar0 and ar0[-1] else None)!r}; expected "
                 f"{REG_ROWS_PRE} / {REG_TAIL_PREV})")
    # the TEN historical carriers + r3z: rows PINNED at their R3Z terminal
    # states, reg==disk — the round's headline zero-touch assertion
    for aid, path, want_v, want_sfx in CARRIER_ZT:
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[12] != PREV_SESSION \
                or not (r[13] or "").endswith(want_sfx) \
                or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk R3Z-terminal state (the zero-touch base)")
    r47 = byid.get(REG_TAIL_PREV)
    b47 = open(f"{ROOT}/{R3Z_SCRIPT}", "rb").read()
    if r47 is None or r47[10] != "1" or r47[6] != R3Z_SCRIPT \
            or r47[12] != PREV_SESSION \
            or r47[9] != hashlib.sha256(b47).hexdigest() \
            or r47[8] != str(len(b47)):
        sys.exit(f"PRECONDITION REFUSAL: {REG_TAIL_PREV} not at the v1 "
                 "reg==disk R3Z state")
    r34 = byid.get(R3M_ART)
    b34 = open(f"{ROOT}/{R3M_SCRIPT}", "rb").read()
    if r34 is None or r34[10] != "6" or r34[6] != R3M_SCRIPT \
            or r34[12] != R3X_SESSION \
            or not (r34[13] or "").endswith(R3M_PRE_TAIL) \
            or r34[9] != hashlib.sha256(b34).hexdigest() \
            or r34[8] != str(len(b34)):
        sys.exit(f"PRECONDITION REFUSAL: {R3M_ART} not at the frozen v6 "
                 "reg==disk state")
    if open(f"{ROOT}/{R3N_SCRIPT}", encoding="utf-8").read().count(
            "implemented=3/placeholder=0") != 1:
        sys.exit("PRECONDITION REFUSAL: the frozen r3n 3/3 FATAL message moved")
    for aid, rel in REWORK_ROWS:
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != "2" or r[6] != rel or r[12] != R3Y_SESSION \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v2 reg==disk "
                     "rework state")
    for aid, rel, want_v in DELIVERABLE_ROWS:
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk delivered state")
    _rfp = byid.get(FP_ROW_ART)
    if _rfp is None or _rfp[10] != FP_VER_STAY \
            or _rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or _rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"PRECONDITION REFUSAL: {FP_ROW_ART} not at the v{FP_VER_STAY} pin")
    # 036 v91 + the snapshot file
    _r036 = _r036_0
    if _r036 is None or _r036[10] != SNAP_VER_PREV \
            or not (_r036[13] or "").startswith("VAL-P06-002 验证记录（v91：") \
            or _r036[8] != str(os.path.getsize(f"{ROOT}/{SNAP}")) \
            or _r036[9] != common.sha256(f"{ROOT}/{SNAP}"):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v{SNAP_VER_PREV} pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE \
            or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] \
            or _r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(R3Z_VAL002_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the R3Z tail state")
    if len(_it0g) - 1 != IT_ROWS or not _it0g or not _it0g[-1] \
            or _it0g[-1][0] != ISSUE_ID or _it0g[-1][8] != "OPEN" \
            or _it0g[-1][14] != _it0g[-1][15] or _it0g[-1][16] != "" \
            or _it0g[-2][0] != "ISSUE-P06-061":
        sys.exit("PRECONDITION REFUSAL: issue_tracker drifted")
    if not _vr0 or not _vr0[-1] or _vr0[-1][0] != "VAL-P07-008":
        sys.exit("PRECONDITION REFUSAL: validation_results tail drifted")
    ev = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(ev, 13, "evidence_registry(pre)")
    if len(ev) - 1 != EVREG_ROWS_PRE or not ev or not ev[-1] \
            or ev[-1][0] != EV_TAIL_PREV:
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    if len(_bt0g) - 1 != BT_ROWS_PRE or not _bt0g or not _bt0g[-1] \
            or _bt0g[-1][0] != BATCH_PREV or _bt0g[-1][10] != "COMPLETED" \
            or _bt0g[-1][9] != "1" or _bt0g[-1][11] != "S-20261201-032/033" \
            or not _bt0g[-1][15].endswith(R3Z_B25_NOTE):
        sys.exit("PRECONDITION REFUSAL: batch_tasks not at the R3Z note state")
    if len(_pt0g) - 1 != PT_ROWS_PRE or not _pt0g or not _pt0g[-1] \
            or _pt0g[-1][0] != BATCH_PREV or _pt0g[-1][6] != "COMPLETED" \
            or _pt0g[-1][13] != PREV_ANCHOR \
            or not _pt0g[-1][14].endswith(R3Z_B25_NOTE):
        sys.exit("PRECONDITION REFUSAL: project_tasks not at the R3Z note state")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != PREV_SESSION:
        sys.exit(f"PRECONDITION REFUSAL: session_history rows/tail drifted "
                 f"({len(_sh0) - 1}, tail "
                 f"{(_sh0[-1][0] if _sh0 and _sh0[-1] else None)!r})")
    _fp0 = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(_fp0, 15, "function_progress(pre)")
    if sum(1 for x in _fp0[1:] if x[2] == "R06_IMPLEMENTED") != FP_R06_STAY:
        sys.exit("PRECONDITION REFUSAL: function_progress R06 count drifted")
    _mt0 = common.read_csv(f"{ROOT}/{MT}")
    common.assert_cols(_mt0, 14, "module_tasks(pre)")
    _mtd = {x[0]: x for x in _mt0[1:]}
    for mid, nrec in (("MOD-006", MT_M6_STAY), ("MOD-008", "5")):
        x = _mtd.get(mid)
        if x is None or x[6] != nrec or x[9] != "IN_PROGRESS":
            sys.exit(f"PRECONDITION REFUSAL: module_tasks {mid} not at the "
                     f"rec={nrec}/IN_PROGRESS state")
    f = deliverable_findings()
    if f:
        sys.exit("PRECONDITION REFUSAL: deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    # the pre-round bare validator: NOTHING is pre-edited this round, so the
    # drift set must be EMPTY (the r3z-era {0046} pre-drift has no successor)
    import tempfile as _tf
    with _tf.NamedTemporaryFile(suffix=".json", delete=False) as _vh:
        _vjson = _vh.name
    try:
        g = subprocess.run([sys.executable, "-I",
                            f"{ROOT}/automation/validators/p06_validate_registry.py",
                            "--json-out", _vjson, "--executed-at", T],
                           capture_output=True, text=True)
        if g.returncode != 0:
            sys.exit(f"PRECONDITION REFUSAL: pre-R4A bare validator rc="
                     f"{g.returncode}: {g.stdout[-400:]}")
        _vres = json.load(open(_vjson, encoding="utf-8"))
    finally:
        os.unlink(_vjson)
    if _vres.get("drift") != [] or _vres.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: pre-R4A bare validator drift "
                 f"{_vres.get('drift')!r} / missing {_vres.get('missing')!r} "
                 "not empty (an out-of-band edit exists)")
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/app"],
                       capture_output=True, text=True)
    if r.returncode != 0 or r.stdout.strip():
        sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean: {r.stdout.strip()[:200]}")

    # ---- dry-run: build everything read-only, refuse before any write ----
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)
    new_it = build_it(_it0g, T)
    new_bt = build_bt(_bt0g)
    new_pt = build_pt(_pt0g)
    new_ar = build_registry(ar0, T)
    final_rows = len(new_ar) - 1
    if final_rows != FINAL_ROWS:
        sys.exit(f"DRY-RUN FAIL: final rows {final_rows} != {FINAL_ROWS}")
    # §12 scan over this round's changed face + all new record texts
    common.scan_new_files("production", [os.path.abspath(__file__),
                                         f"{ROOT}/{COMMON_REL}"],
                          extra_exclude=(BINARY_ID.split(":")[1],))
    common.scan_new_record_texts(
        CK_R4A_NOTE.replace("{T}", T), MF_R4A_NOTE.replace("{T}", T),
        SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T), SH_ROW_NOTES.replace("{T}", T),
        SH_ROW_FIDS, SH_ROW_ARTS, SH_ROW_PLAN, R4A_VAL002_FOLLOW, SNAP92_DESC,
        SELF_DESC, COMMON_DESC, IT_RESOLUTION, B25_R4A_NOTE,
        B26_BT_ROW[2], B26_BT_ROW[6], B26_BT_ROW[12], B26_BT_ROW[13],
        B26_BT_ROW[14], B26_BT_ROW[15],
        B26_PT_ROW[3], B26_PT_ROW[14],
        PREV_CK_NEXT_PLAN, R4A_CK_NEXT_PLAN,
        *(x[1] + x[2] + x[3] for x in VR_ROWS_SPEC))

    # ============ Transaction: everything inside one envelope ============
    plane = [REG, SNAP, VR, IT, SH, CK, MF, BT, PT, FP, MT,
             "AGENTS.md", EVREG,
             R3Y_SCRIPT, R3X_SCRIPT, R3W_SCRIPT, R3V_SCRIPT, R3U_SCRIPT,
             R3T_SCRIPT, R3S_SCRIPT, R3R_SCRIPT, R3P_SCRIPT, R3O_SCRIPT,
             R3Z_SCRIPT, R3M_SCRIPT, R3N_SCRIPT,
             INTID_GO, INTID_TEST_GO, MOD006_JSON, LOG_GO, MOD008_JSON] \
        + [rel for _aid, rel in REWORK_ROWS] \
        + [f"analysis/function_reports/{fid}/{fn}"
           for fid in ("FUNC-0xd1a520", "FUNC-0xd1a5e0", "FUNC-0xd1a8e0",
                       "FUNC-0xd1aa60", "FUNC-0xd1a760", "FUNC-0xd1a820",
                       "FUNC-0xd1a8e0", "FUNC-0xd1aa60", "FUNC-0xd1aee0")
           for fn in ("analysis.md", "metadata.json", "pseudocode_ghidra.c",
                      "disassembly.asm", "evidence.json")]
    plane = sorted(set(f"{ROOT}/{x}" for x in plane))
    states = common.save_states(plane)
    try:
        common.atomic_write(f"{ROOT}/{VR}", common.rows_to_bytes(new_vr))
        common.assert_cols(common.read_csv(f"{ROOT}/{VR}"), 16,
                           "validation_results(final)")
        common.atomic_write(f"{ROOT}/{IT}", common.rows_to_bytes(new_it))
        common.assert_cols(common.read_csv(f"{ROOT}/{IT}"), 17,
                           "issue_tracker(final)")
        common.atomic_write(f"{ROOT}/{CK}", common.dump_json_nl(new_ck))
        common.atomic_write(f"{ROOT}/{MF}", common.dump_json_nl(new_mf))
        common.atomic_write(f"{ROOT}/{SH}", common.rows_to_bytes(new_sh))
        common.assert_cols(common.read_csv(f"{ROOT}/{SH}"), 14,
                           "session_history(final)")
        common.atomic_write(f"{ROOT}/{BT}", common.rows_to_bytes(new_bt))
        common.assert_cols(common.read_csv(f"{ROOT}/{BT}"), 16,
                           "batch_tasks(final)")
        common.atomic_write(f"{ROOT}/{PT}", common.rows_to_bytes(new_pt))
        common.assert_cols(common.read_csv(f"{ROOT}/{PT}"), 15,
                           "project_tasks(final)")
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")

        # ---- snapshot regeneration + the 036 bump ----
        proc = subprocess.run([sys.executable, "-I",
                               f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", f"{ROOT}/{SNAP}", "--executed-at", T],
                              check=False, capture_output=True, text=True)
        common.snapshot_gate(proc.returncode, f"{ROOT}/{SNAP}", final_rows, T)
        _b = {x[0]: x for x in new_ar[1:]}
        r36 = _b[SNAP_ROW]
        assert r36[10] == SNAP_VER_PREV, r36[10]
        r36[8] = str(os.path.getsize(f"{ROOT}/{SNAP}"))
        r36[9] = common.sha256(f"{ROOT}/{SNAP}")
        r36[10] = SNAP_VER_NEW
        r36[11] = T
        r36[12] = SESSION
        r36[13] = SNAP92_DESC
        r36[14] = "VERIFIED"
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")

        # ---- 盘面重算: every pin must match the on-disk bytes ----
        _arf = common.read_csv(f"{ROOT}/{REG}")
        _b = {x[0]: x for x in _arf[1:]}
        for aid, rel in ((COMMON_ART, COMMON_REL), (SELF_ART, SCRIPT_REL)):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: the new {aid} pin does not match the "
                         "on-disk bytes (盘面重算 mismatch)")
        if _b[SNAP_ROW][9] != common.sha256(f"{ROOT}/{SNAP}") \
                or _b[SNAP_ROW][8] != str(os.path.getsize(f"{ROOT}/{SNAP}")):
            sys.exit(f"FATAL: the bumped {SNAP_ROW} pin does not match the "
                     "on-disk snapshot (盘面重算 mismatch)")
        for aid, path, _v, _s in CARRIER_ZT:
            if _b[aid][9] != common.sha256(f"{ROOT}/{path}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{path}")):
                sys.exit(f"FATAL: the zero-touch carrier {aid} drifted "
                         "(盘面重算 mismatch)")
        if _b[R3M_ART][9] != common.sha256(f"{ROOT}/{R3M_SCRIPT}") \
                or _b[FP_ROW_ART][10] != FP_VER_STAY:
            sys.exit("FATAL: the frozen/FP pins moved (zero-touch violated)")
        for aid, rel, _v in DELIVERABLE_ROWS:
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: the deliverable {aid} pin drifted (盘面重算)")

        # ---- zero-touch integrity over the whole plane ----
        common.assert_zero_touch(
            states, [f"{ROOT}/{x}" for x in
                     ("AGENTS.md", EVREG, FP, MT,
                      R3Y_SCRIPT, R3X_SCRIPT, R3W_SCRIPT, R3V_SCRIPT,
                      R3U_SCRIPT, R3T_SCRIPT, R3S_SCRIPT, R3R_SCRIPT,
                      R3P_SCRIPT, R3O_SCRIPT, R3Z_SCRIPT, R3M_SCRIPT,
                      R3N_SCRIPT, INTID_GO, INTID_TEST_GO, MOD006_JSON,
                      LOG_GO, MOD008_JSON)
                     + tuple(rel for _a, rel in REWORK_ROWS)])
        # the IT file: pre-round rows byte-preserved EXCEPT the ISSUE-P07-001
        # row (updated in place — the update_fields semantics)
        _it_now = common.read_csv(f"{ROOT}/{IT}")
        if _it_now[:IT_ROWS] != [r[:] for r in _it0g[:IT_ROWS]]:
            sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker pre-round "
                     "rows modified")
        if _it_now[IT_ROWS][0] != ISSUE_ID:
            sys.exit("FATAL: issue_tracker tail drifted")
        # the BT/PT files: only the B25 note row + the appended B26 row move
        if common.read_csv(f"{ROOT}/{BT}")[:BT_ROWS_PRE] != [r[:] for r in _bt0g[:BT_ROWS_PRE]]:
            sys.exit("FATAL: ZERO-TOUCH violated: batch_tasks pre-round rows modified")
        if common.read_csv(f"{ROOT}/{PT}")[:PT_ROWS_PRE] != [r[:] for r in _pt0g[:PT_ROWS_PRE]]:
            sys.exit("FATAL: ZERO-TOUCH violated: project_tasks pre-round rows modified")
        # SH stays append-only (a byte prefix); VR's pre-round rows are
        # byte-preserved EXCEPT the VAL-P06-002 row (the v92 follow update)
        if not common.snapshot_prefix(states, f"{ROOT}/{SH}"):
            sys.exit("FATAL: ZERO-TOUCH violated: session_history pre-round "
                     "rows modified")
        _vr_now = common.read_csv(f"{ROOT}/{VR}")
        _i_v2 = common.find_row(_vr0, 0, VAL002, "zt-vr")
        if len(_vr_now) != len(_vr0) + len(VR_ROWS_SPEC):
            sys.exit("FATAL: validation_results row count drifted")
        for _j, (_a, _b2) in enumerate(zip(_vr0, _vr_now)):
            if _j != _i_v2 and _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results "
                         "pre-round rows modified")

        # ---- POST-WRITE TERMINAL GATE: strictly sequential ----
        # common self-test -> r4a self-test -> r4a verify -> bare -> gofmt.
        # --test-refusal NEVER concurrent (it runs post-closure, alone).
        for path, args, marker, vid in (
                (f"{ROOT}/{COMMON_REL}", ("--self-test",), "SELF-TEST PASS",
                 "VAL-P07-009"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS",
                 "VAL-P07-010"),
                (os.path.abspath(__file__), ("--verify",), "R4A VERIFY PASS",
                 "VAL-P07-012")):
            v = subprocess.run([sys.executable, "-I", path] + list(args),
                               capture_output=True, text=True, timeout=3600)
            _vout = v.stdout + v.stderr
            if v.returncode != 0 or marker not in _vout:
                sys.exit(f"FATAL: terminal gate failed at {os.path.basename(path)} "
                         f"{' '.join(args)} (rc={v.returncode}, VR row {vid}); "
                         f"rolling back all files\n{_vout[-1200:]}")
        g = subprocess.run([sys.executable, "-I",
                            f"{ROOT}/automation/validators/p06_validate_registry.py"],
                           capture_output=True, text=True, timeout=3600)
        if g.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (bare validator rc="
                     f"{g.returncode}, VR row VAL-P07-013); rolling back all "
                     f"files\ngave: {g.stdout[-400:]}")
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/app"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"FATAL: terminal gate failed (gofmt -l not clean, VR row "
                     f"VAL-P07-014); rolling back all files\n"
                     f"{r.stdout.strip()[:200]}")
    except BaseException:
        common.rollback(states)
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY
    print("OK P07-B26 opening + common module written with anchor " + T)
    print(f"  the shared module {COMMON_ART} registered "
          f"(p07_register_common.py: the in-place row bump / the generic "
          f"deterministic needle patcher / the unified state-plane updaters / "
          f"the zero-touch assertion / the sec.12 scan, synthetic --self-test "
          f"PASS) and IMPORTED by this script; ISSUE-P07-001 OPEN -> RESOLVED "
          f"(closed_at=updated_at=the anchor; ck open_issue_ids lost it); B26 "
          f"OPENED (BT 25 -> 26 / PT 111 -> 112, IN_PROGRESS): the int64 "
          f"assertion family, {len(B26_FIDS)} functions (descriptor 0xf3a700, "
          f"assert then same-width int; 23 Cost + 5 MMApi), sourced from the "
          f"frozen P06-B15 reports, per AGENTS sec.8 with NO fixed numeric "
          f"batch width; the B25 rows carry the appended final-review/unlock "
          f"note; the TEN historical carriers 0036..0047 byte-untouched and "
          f"NOT bumped (the per-round full re-pin TERMINATED per the ISSUE "
          f"resolution; their verifies stay pinned at their own terminals — "
          f"stale BY DESIGN, disclosed; the full-depth predecessor list is "
          f"EMPTY per AGENTS sec.12.1); 0034 frozen zero-touch re-audited; "
          f"the self row {SELF_ART} (registry {FINAL_ROWS} rows tail "
          f"{SELF_ART}, v1, reg==disk); 036 v{SNAP_VER_NEW} ({FINAL_ROWS} "
          f"rows PASS 0 drift, gate-validated); checkpoint last_session_id="
          f"{SESSION} (== the session_history tail {SH_ROWS_FINAL} rows), "
          f"current_batch_id={BATCH}, last_completed_task_id={BATCH_PREV} "
          f"(the opening-round semantics); gofmt -l zero output; the tests "
          f"NOT claimed to have run (compile R07/P09, go build BLOCKED — "
          f"go.sum + DEP-082); the terminal gate ran sequentially INSIDE the "
          f"envelope: common --self-test -> r4a --self-test -> r4a --verify "
          f"-> the bare validator -> gofmt, every rc and VR marker checked")


# --------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the R4A terminal state "
                 f"(rows={len(ar) - 1}, tail="
                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "
                 f"{FINAL_ROWS} / {SELF_ART})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    if self_row is None or self_row[10] != "1" or self_row[12] != SESSION \
            or self_row[6] != SCRIPT_REL \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} "
                 "reg==disk state")
    r48 = byid.get(COMMON_ART)
    b48 = open(f"{ROOT}/{COMMON_REL}", "rb").read()
    if r48 is None or r48[10] != "1" or r48[12] != SESSION \
            or r48[6] != COMMON_REL or r48[5] != "SHARED_TXN_MODULE" \
            or r48[9] != hashlib.sha256(b48).hexdigest() \
            or r48[8] != str(len(b48)):
        sys.exit(f"VERIFY FAIL: {COMMON_ART} not at the v1 {SESSION} "
                 "reg==disk state")
    # the TEN historical carriers + r3z: rows STILL at their R3Z terminal
    # states, reg==disk — zero-touch holds AFTER the round too
    for aid, path, want_v, want_sfx in CARRIER_ZT:
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[12] != PREV_SESSION \
                or r[6] != path \
                or not r[13].endswith(want_sfx) \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the frozen v{want_v} "
                     f"{PREV_SESSION} reg==disk state (zero-touch violated)")
    r47 = byid.get(REG_TAIL_PREV)
    b47 = open(f"{ROOT}/{R3Z_SCRIPT}", "rb").read()
    if r47 is None or r47[10] != "1" or r47[12] != PREV_SESSION \
            or r47[6] != R3Z_SCRIPT \
            or r47[9] != hashlib.sha256(b47).hexdigest() \
            or r47[8] != str(len(b47)):
        sys.exit(f"VERIFY FAIL: {REG_TAIL_PREV} not at the frozen v1 state "
                 "(zero-touch violated)")
    r34 = byid.get(R3M_ART)
    b34 = open(f"{ROOT}/{R3M_SCRIPT}", "rb").read()
    if r34 is None or r34[10] != "6" or r34[12] != R3X_SESSION \
            or r34[6] != R3M_SCRIPT \
            or not r34[13].endswith(R3M_PRE_TAIL) \
            or r34[9] != hashlib.sha256(b34).hexdigest() \
            or r34[8] != str(len(b34)):
        sys.exit(f"VERIFY FAIL: {R3M_ART} not at the frozen v6 state")
    if open(f"{ROOT}/{R3N_SCRIPT}", encoding="utf-8").read().count(
            "implemented=3/placeholder=0") != 1:
        sys.exit("VERIFY FAIL: the frozen r3n 3/3 FATAL message moved")
    for aid, rel in REWORK_ROWS:
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != "2" or r[6] != rel or r[12] != R3Y_SESSION \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the frozen v2 rework state")
    for aid, rel, want_v in DELIVERABLE_ROWS:
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} moved (zero-touch violated)")
    f = deliverable_findings()
    if f:
        sys.exit("VERIFY FAIL: deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP92_DESC:
        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")
    if r36[8] != str(os.path.getsize(snap_path)) \
            or r36[9] != common.sha256(snap_path):
        sys.exit("VERIFY FAIL: 036 does not pin the on-disk snapshot")
    snap = json.load(open(snap_path, encoding="utf-8"))
    if snap.get("rows_total") != FINAL_ROWS or snap.get("result") != "PASS" \
            or snap.get("drift") != [] or snap.get("missing") != []:
        sys.exit("VERIFY FAIL: snapshot state drifted")
    ck = json.load(open(f"{ROOT}/{CK}"))
    sh = common.read_csv(f"{ROOT}/{SH}")
    if ck.get("last_session_id") != SESSION or not sh or not sh[-1] \
            or sh[-1][0] != SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R4A_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("last_completed_task_id") != BATCH_PREV:
        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id must stay "
                 f"{BATCH_PREV} (the opening-round semantics)")
    if ck.get("current_batch_id") != BATCH \
            or ck.get("current_module_id") != "MOD-006":
        sys.exit("VERIFY FAIL: checkpoint batch/module pointers must stay "
                 f"{BATCH}/MOD-006 (the R4A opening flip)")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    ids = list(ck.get("open_issue_ids") or [])
    if ISSUE_ID in ids or len(ids) != 10:
        sys.exit(f"VERIFY FAIL: ck open_issue_ids drifted ({len(ids)} ids, "
                 f"{ISSUE_ID} must be gone)")
    if CK_R4A_PREFIX not in ck.get("notes", "") \
            or CK_R3Z_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    s36 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s36) != 1 or s36[0][4] != TASK \
            or s36[0][3] != "P07" or s36[0][1] != "2026-12-07" \
            or s36[0][8] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    s35 = [x for x in sh[1:] if x and x[0] == PREV_SESSION]
    if len(s35) != 1 or s35[0][4] != "P07-B25" \
            or s35[0][3] != "P07" or s35[0][1] != "2026-12-04" \
            or s35[0][8] != "0":
        sys.exit(f"VERIFY FAIL: the {PREV_SESSION} session row missing/drifted")
    s33 = [x for x in sh[1:] if x and x[0] == R3X_SESSION]
    if len(s33) != 1 or s33[0][4] != "P07-B25" or s33[0][8] != "9":
        sys.exit(f"VERIFY FAIL: the {R3X_SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != "
                 f"{SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_OK \
            or MF_R4A_PREFIX not in mf.get("notes", "") \
            or MF_R3Z_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/R4A paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    _v2 = [x for x in vr[1:] if x and x[0] == VAL002]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(R4A_VAL002_FOLLOW) \
            or R3Z_VAL002_FOLLOW not in _v2[0][15]:
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v92 follow state")
    _v7 = [x for x in vr[1:] if x and x[0].startswith("VAL-P07-")]
    _spec = [vid for vid, _n, _e, _a, _m in VR_ROWS_SPEC]
    _n = len(_spec)
    if ([x[0] for x in _v7[-_n:]] != _spec
            or any(x[10] != "PASS" or x[14] != r36[11] for x in _v7[-_n:])):
        sys.exit("VERIFY FAIL: the VAL-P07-009..016 rows missing/not-PASS/"
                 "executed_at drifted")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS or not it or not it[-1] \
            or it[-1][0] != ISSUE_ID or it[-1][8] != "RESOLVED" \
            or it[-1][15] != it[-1][16] or it[-1][16] != r36[11] \
            or not it[-1][12].startswith("(a) R3Z 轮") \
            or it[-1][13] != "ART-P07-0047;ART-P07-0048" \
            or it[-2][0] != "ISSUE-P06-061":
        sys.exit("VERIFY FAIL: issue_tracker not at the RESOLVED state")
    ev = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_PRE or not ev or not ev[-1] \
            or ev[-1][0] != EV_TAIL_PREV:
        sys.exit("VERIFY FAIL: evidence_registry drifted")
    bt = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(bt, 16, "batch_tasks(verify)")
    if len(bt) - 1 != BT_ROWS_FINAL or not bt or not bt[-1] \
            or bt[-1][0] != BATCH or bt[-1][10] != "IN_PROGRESS" \
            or bt[-1][11] != SESSION or bt[-1][5] != str(len(B26_FIDS)) \
            or bt[-1][9] != "" \
            or bt[-2][0] != BATCH_PREV or bt[-2][10] != "COMPLETED" \
            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-032/033" \
            or R3Z_B25_NOTE not in bt[-2][15] \
            or not bt[-2][15].endswith(B25_R4A_NOTE):
        sys.exit("VERIFY FAIL: batch_tasks not at the B26 IN_PROGRESS + B25 "
                 "note-append state")
    _btfids = bt[-1][4].split(";")
    if _btfids != list(B26_FIDS):
        sys.exit("VERIFY FAIL: the B26 function_ids drifted")
    pt = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(pt, 15, "project_tasks(verify)")
    if len(pt) - 1 != PT_ROWS_FINAL or not pt or not pt[-1] \
            or pt[-1][0] != BATCH or pt[-1][6] != "IN_PROGRESS" \
            or pt[-1][13] != "" or pt[-1][12] != ANCHOR \
            or pt[-2][0] != BATCH_PREV or pt[-2][6] != "COMPLETED" \
            or pt[-2][13] != PREV_ANCHOR \
            or R3Z_B25_NOTE not in pt[-2][14] \
            or not pt[-2][14].endswith(B25_R4A_NOTE):
        sys.exit("VERIFY FAIL: project_tasks not at the B26 IN_PROGRESS + B25 "
                 "note-append state")
    fp = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(fp, 15, "function_progress(verify)")
    n06 = sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED")
    if n06 != FP_R06_STAY:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != {FP_R06_STAY} "
                 "(FP zero-touch)")
    _fd = {x[0]: x for x in fp[1:]}
    for fid in B26_FIDS:
        r = _fd.get(fid)
        if r is None or r[1] != "F06_SEMANTIC_ANALYZED" \
                or r[2] != "R01_SOURCE_IDENTIFIED":
            sys.exit(f"VERIFY FAIL: the {fid} FP row moved (zero-touch: the "
                     "B26 candidates stay R01)")
    fp_row = byid.get(FP_ROW_ART)
    if fp_row is None or fp_row[10] != FP_VER_STAY \
            or fp_row[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or fp_row[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v{FP_VER_STAY} "
                 "reg==disk pin of function_progress.csv (FP zero-touch)")
    mt = common.read_csv(f"{ROOT}/{MT}")
    common.assert_cols(mt, 14, "module_tasks(verify)")
    _mtd = {x[0]: x for x in mt[1:]}
    if _mtd.get("MOD-006", [""] * 14)[6] != MT_M6_STAY \
            or _mtd.get("MOD-006", [""] * 14)[9] != "IN_PROGRESS" \
            or _mtd.get("MOD-008", [""] * 14)[6] != "5":
        sys.exit("VERIFY FAIL: module_tasks MOD-006/008 recon counts drifted")
    common.scan_new_files("VERIFY", [os.path.abspath(__file__),
                                     f"{ROOT}/{COMMON_REL}"],
                          extra_exclude=(BINARY_ID.split(":")[1],))
    # 验证链深度开关（AGENTS §12.1）：shallow（默认）不向下 spawn，终态由上方
    # reg==disk SHA256 断言链+裸验证器全表钉扎；full 的前驱列表自 R4A 起恒空
    # （ISSUE-P07-001 决议：历史载体不重钉，其 verify 定格陈旧——既定披露）。
    if not VERIFY_SHALLOW:
        for path, marker in VERIFY_PREDECESSORS:
            v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                                "--verify"], capture_output=True, text=True)
            if v.returncode != 0 or marker not in (v.stdout + v.stderr):
                sys.exit(f"VERIFY FAIL: {path} --verify rc={v.returncode}")
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: bare validator rc={g.returncode}: {g.stdout[-300:]}")
    print(f"R4A VERIFY PASS: the B26 opening + the ISSUE-P07-001 solution-(b) "
          f"shared module registered — {COMMON_ART} (p07_register_common.py, "
          f"SHARED_TXN_MODULE per the ART-P06-046 precedent: the in-place row "
          f"bump / the generic deterministic needle patcher / the unified "
          f"state-plane updaters / the zero-touch assertion / the sec.12 "
          f"scan, synthetic --self-test PASS) IMPORTED by {SELF_ART} (this "
          f"script, v1, reg==disk); ISSUE-P07-001 OPEN -> RESOLVED "
          f"(closed_at=updated_at=the anchor, the IT artifact_ids gains "
          f"{COMMON_ART}; ck open_issue_ids lost it, 10 P06 opens kept); B26 "
          f"OPENED (BT {BT_ROWS_FINAL} rows / PT {PT_ROWS_FINAL} rows, "
          f"IN_PROGRESS): the int64 assertion family, {len(B26_FIDS)} "
          f"functions (descriptor 0xf3a700, assert then same-width int; 23 "
          f"Cost + 5 MMApi), sourced from the frozen P06-B15 reports, per "
          f"AGENTS sec.8 with NO fixed numeric batch width; the B25 BT/PT "
          f"rows carry the appended final-review/unlock note (the in+"
          f"endswith design); FP zero-touch ({FP_R06_STAY} R06, "
          f"{FP_ROW_ART} v{FP_VER_STAY}; the 28 candidates stay R01); MT "
          f"MOD-006 rec {MT_M6_STAY}; the TEN historical carriers 0036..0047 "
          f"byte-untouched and NOT bumped (the per-round full re-pin "
          f"TERMINATED per the ISSUE resolution; their verifies stay pinned "
          f"at their own terminals — stale BY DESIGN, disclosed; the "
          f"full-depth predecessor list is EMPTY per AGENTS sec.12.1); 0034 "
          f"frozen v6 zero-touch re-audited; registry {FINAL_ROWS} rows tail "
          f"\"{SELF_ART}\"; 036 v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 "
          f"drift); checkpoint pointer {SESSION} == the session_history tail "
          f"({SH_ROWS_FINAL} rows, current_batch_id={BATCH}, "
          f"last_completed_task_id={BATCH_PREV}); R3N and earlier carriers "
          f"byte-untouched; gofmt -l zero output; the tests NOT claimed to "
          f"have run (compile R07/P09, go build BLOCKED — go.sum + DEP-082, "
          f"recorded not claimed); bare validator 0 drift against {ROOT}")


# ------------------------------ refusal drill --------------------------------

def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R4A records; every
    run leaves all files byte-unchanged. NEVER concurrent with verify/
    self-test (strictly sequential)."""
    def _snapshot():
        files = [REG, SNAP, VR, IT, SH, CK, MF, BT, PT, FP, MT, EVREG,
                 INTID_GO, INTID_TEST_GO, MOD006_JSON, LOG_GO, MOD008_JSON,
                 COMMON_REL, R3Z_SCRIPT, R3M_SCRIPT, R3N_SCRIPT]
        return {f"{ROOT}/{x}": open(f"{ROOT}/{x}", "rb").read() for x in files}

    def _check(pre, label):
        for x, b in pre.items():
            assert open(x, "rb").read() == b, \
                f"REFUSAL DRILL FAIL: {label} modified {x}"

    pre = _snapshot()
    # (a) a pre-registered self row
    rows = common.read_csv(f"{ROOT}/{REG}")
    blob = open(os.path.abspath(__file__), "rb").read()
    rows.append([SELF_ART, TASK, BATCH, "", "", "REGISTRATION_SCRIPT",
                 SCRIPT_REL, "PYTHON", str(len(blob)),
                 hashlib.sha256(blob).hexdigest(), "1", T, SESSION,
                 "seed", "VERIFIED", ""])
    common.write_csv(f"{ROOT}/{REG}", rows)
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr \
        and SELF_ART in r.stderr, f"REFUSAL-a FAIL: {r.stderr[-300:]}"
    common.atomic_write(f"{ROOT}/{REG}", pre[f"{ROOT}/{REG}"])
    _check(pre, "a")
    # (b) a pre-present R4A checkpoint paragraph
    ck = json.load(open(f"{ROOT}/{CK}"))
    ck["notes"] += CK_R4A_NOTE.replace("{T}", T)
    open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
        json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-b FAIL: {r.stderr[-300:]}"
    common.atomic_write(f"{ROOT}/{CK}", pre[f"{ROOT}/{CK}"])
    _check(pre, "b")
    # (c) a pre-present R4A manifest paragraph
    mf = json.load(open(f"{ROOT}/{MF}"))
    mf["notes"] += MF_R4A_NOTE.replace("{T}", T)
    open(f"{ROOT}/{MF}", "w", encoding="utf-8").write(
        json.dumps(mf, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-c FAIL: {r.stderr[-300:]}"
    common.atomic_write(f"{ROOT}/{MF}", pre[f"{ROOT}/{MF}"])
    _check(pre, "c")
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R4A "
          "checkpoint paragraph / pre-present R4A manifest paragraph -> "
          "ONE-SHOT GUARD refusals; every drill left the plane "
          "byte-unchanged")


# -------------------------------- self-test ----------------------------------

def run_self_test():
    _t = ANCHOR
    # builders on synthetic rows (positive + spent/duplicate negatives)
    _bt = [["h"] * 16,
           [BATCH_PREV, "MOD-006", "n", "s", "f", "9", "c", "d", "1", "1",
            "COMPLETED", "S-20261201-032/033", "i", "o", "a",
            "n" + R3Z_B25_NOTE]]
    _bt2 = build_bt(_bt)
    assert _bt2[1][15].endswith(B25_R4A_NOTE) \
        and R3Z_B25_NOTE in _bt2[1][15] and _bt2[1][10] == "COMPLETED"
    assert _bt2[2][0] == BATCH and _bt2[2][10] == "IN_PROGRESS" \
        and _bt2[2][5] == str(len(B26_FIDS)) and _bt2[2][9] == "" \
        and _bt2[2][4] == ";".join(B26_FIDS)
    try:
        build_bt(_bt2)
        sys.exit("SELF-TEST FAIL: the spent BT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _pt = [["h"] * 15,
           [BATCH_PREV, "P07", "n", "d", BATCH_PREV, "", "COMPLETED", "AI",
            BATCH_PREV, "i", "o", "a", PREV_ANCHOR, PREV_ANCHOR,
            "n" + R3Z_B25_NOTE]]
    _pt2 = build_pt(_pt)
    assert _pt2[1][14].endswith(B25_R4A_NOTE) and _pt2[1][6] == "COMPLETED"
    assert _pt2[2][0] == BATCH and _pt2[2][6] == "IN_PROGRESS" \
        and _pt2[2][13] == "" and _pt2[2][12] == ANCHOR
    try:
        build_pt(_pt2)
        sys.exit("SELF-TEST FAIL: the spent PT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _it = [["h"] * 17,
           [ISSUE_ID, "AUDIT_FINDING", "t", "d", "", "MOD-006", "P2", "LOW",
            "OPEN", PREV_SESSION, "", "ps", "", "ART-P07-0047",
            PREV_ANCHOR, PREV_ANCHOR, ""]]
    _it2 = build_it(_it, _t)
    assert _it2[1][8] == "RESOLVED" and _it2[1][16] == _t == _it2[1][15] \
        and _it2[1][13] == "ART-P07-0047;ART-P07-0048"
    try:
        build_it(_it2, _t)
        sys.exit("SELF-TEST FAIL: the spent IT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _sh2 = build_sh([["h"] * 14, [PREV_SESSION] + ["y"] * 13], _t)
    assert len(_sh2) == 3 and _sh2[2][0] == SESSION and _sh2[2][4] == TASK \
        and _sh2[2][8] == "0" and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, _t)
        sys.exit("SELF-TEST FAIL: the duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _vr = [["h"] * 16,
           [VAL002] + ["x"] * 13 + [PREV_ANCHOR, "tail" + R3Z_VAL002_FOLLOW],
           ["VAL-P07-008"] + ["x"] * 15]
    _vr2 = build_vr(_vr, _t)
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(R4A_VAL002_FOLLOW)
    assert [x[0] for x in _vr2[3:]] == [vid for vid, _n, _e, _a, _m in VR_ROWS_SPEC]
    assert _vr2[3][3] == COMMON_ART and _vr2[3][13] == COMMON_ART \
        and _vr2[5][0] == "VAL-P07-011"
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: the duplicate VR markers accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _ck = {"notes": "前文" + CK_R3Z_PREFIX,
           "last_session_id": PREV_SESSION,
           "last_completed_task_id": BATCH_PREV, "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": BATCH_PREV,
           "current_module_id": "MOD-006",
           "last_checkpoint_time": PREV_ANCHOR,
           "next_session_plan": PREV_CK_NEXT_PLAN,
           "open_issue_ids": ["ISSUE-P06-050", ISSUE_ID]}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), _t)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["last_completed_task_id"] == BATCH_PREV  # the opening KEEPS
    assert _ck2["current_batch_id"] == BATCH              # the opening FLIPS
    assert _ck2["next_session_plan"] == R4A_CK_NEXT_PLAN
    assert ISSUE_ID not in _ck2["open_issue_ids"] \
        and "ISSUE-P06-050" in _ck2["open_issue_ids"]
    assert _ck2["notes"].startswith("前文") and CK_R4A_PREFIX in _ck2["notes"] \
        and CK_R3Z_PREFIX in _ck2["notes"]
    _bad = json.loads(json.dumps(_ck))
    _bad["current_batch_id"] = "P07-B24"
    try:
        build_ck(_bad, _t)
        sys.exit("SELF-TEST FAIL: the drifted ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _mf = {"status": MF_STATUS_OK, "notes": "lead" + MF_R3Z_PREFIX,
           "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), _t)
    assert _mf2["status"] == MF_STATUS_OK and _mf2["binary_id"] == BINARY_ID
    assert _mf2["notes"].endswith(MF_R4A_NOTE.replace("{T}", _t))
    try:
        build_mf(_mf2, _t)
        sys.exit("SELF-TEST FAIL: the duplicate R4A paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # registry builders pin REAL bytes (this script + the common module)
    _ar = [["h"] * 16, [REG_TAIL_PREV] + ["x"] * 15]
    _ar2 = build_registry(_ar, _t)
    assert [x[0] for x in _ar2[1:]] == [REG_TAIL_PREV, COMMON_ART, SELF_ART]
    assert _ar2[2][5] == "SHARED_TXN_MODULE" and _ar2[3][5] == "REGISTRATION_SCRIPT"
    assert _ar2[3][9] == hashlib.sha256(
        open(os.path.abspath(__file__), "rb").read()).hexdigest()
    try:
        build_registry(_ar2, _t)
        sys.exit("SELF-TEST FAIL: the duplicate registry rows accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # live byte-round-trip guards (state-independent, pre/post both valid)
    for p in (MF, CK):
        b = open(f"{ROOT}/{p}", "rb").read()
        obj = json.loads(b.decode("utf-8"))
        assert common.dump_json_nl(obj) == b, \
            f"SELF-TEST FAIL: {p} does not byte-round-trip"
    for p in (BT, PT, VR, IT, SH):
        b = open(f"{ROOT}/{p}", "rb").read()
        assert common.rows_to_bytes(common.read_csv(f"{ROOT}/{p}")) == b, \
            f"SELF-TEST FAIL: {p} does not byte-round-trip"
    # live tolerant checks: builders accept the spent state with a REFUSAL
    # (pre-round) or apply cleanly (post-round) — either is a pass here
    for _label, _build, _live in (
            ("bt", build_bt, common.read_csv(f"{ROOT}/{BT}")),
            ("pt", build_pt, common.read_csv(f"{ROOT}/{PT}")),
            ("it", lambda rows: build_it(rows, _t),
             common.read_csv(f"{ROOT}/{IT}")),
            ("vr", lambda rows: build_vr(rows, _t),
             common.read_csv(f"{ROOT}/{VR}"))):
        try:
            _out = _build([r[:] for r in _live])
            assert len(_out) >= len(_live), f"selftest-live-{_label}"
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e) \
                    and "already carries the note" not in str(e):
                raise
    # sec.12 boundary positives/negatives (via the common module)
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert common.CRED_RE.search("Bearer " + _synth_cred)
    assert common.cred_shape_hits("digest " + "a1" * 32) == []
    try:
        common.scan_new_record_texts("note with " + _synth_cred)
        sys.exit("SELF-TEST FAIL: the scan accepted a credential")
    except SystemExit as e:
        if "credential scan" not in str(e):
            raise
    print("SELF-TEST PASS: the common-module surface delegated (its own "
          "--self-test covers the primitives); the BT/PT note-append + B26 "
          "row builders apply and refuse spent/duplicate states; the IT "
          "RESOLVED update applies and refuses spent; the SH/VR builders "
          "append (VAL-P07-009 scope/artifact = the common module) and "
          "refuse duplicates; the ck builder keeps the delivery pointer, "
          "flips the batch pointer, rewrites the plan, appends the paragraph "
          "and drops ISSUE-P07-001 from open_issue_ids (want-guard negative); "
          "the mf builder pins the status and refuses the spent paragraph; "
          "the registry builders pin the REAL script bytes and refuse "
          "duplicates; CK/MF/BT/PT/VR/IT/SH live byte-round-trips; the live "
          "builder re-runs accept either the clean apply or the spent "
          "REFUSAL; sec.12 boundary positives/negatives")
    return


# ----------------------------------- main ------------------------------------

def main():
    global ROOT
    args = sys.argv[1:]
    if "--self-test" in args:
        run_self_test()
        return
    if "--root" in args:
        ROOT = args[args.index("--root") + 1]
        args = [a for a in args if a != "--root"]
    ar0 = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar0, 16, "artifact_registry(pre)")
    if "--verify" in args:
        run_verify()
        return
    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit(f"usage: {SCRIPT_REL} <ANCHOR_ISO8601Z>")
    T = positional[0]
    if not common.iso_ok(T):
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} is not ISO8601Z")
    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    run_production(T)


if __name__ == "__main__":
    main()
