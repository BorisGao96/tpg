#!/usr/bin/env python3
"""P10-B2 阶段 3 首批（动态验证与登记轮；import p07_register_common + 直系前继
p09_b12_register（B65）在册常量；前继=B65，前前继=B64，2 跳口径）。

阶段开关：current_phase/status P09_IN_PROGRESS→P10_IN_PROGRESS（B54 P07→P09 先例同形；
P09 外审收尾 pending 注记保留于 next_session_plan）。业主 D1-D6 裁决（2026-12-20）按
推荐组合批准（桩替身=满足 056 行前置/接受覆盖折扣/不做真连/配置化不实施）。
  A. C 类三处原程序必败断言面经 harness 桩/缝驱动逐处复现并登记：search_result GetResult
     出口①10121+出口②10122（servingRT 进程内直答驱动 Unmarshal 出口，生产链原样）、
     llm_model GetResult 空 URL 必败 10144（双令牌分支）、push_to_pingce 恒 nil-0 四出口
     全驱动（errno==42 透传含）。
  B. D 类入站路由键两分支端到端：四枚遗留键命中→Check 内部流程（uni 桩互斥递增+key-val
     53B 逐请求钉扎）、非遗留键→getApiResult SO 流程 action=1、54B 变体落 len 门——双桩
     计数互斥证明（P10-B1 自检形态正式化为 8 个具名测试）。
  C. ISSUE-P06-057 三档注入收口：OpenaiResource 配置驱动 len==0（16 调用全 panic，[0]/[1]
     两形态齐备）/len==1（64 调用两态齐备，消息恒 [1] with length 1）/len==2（32 调用零
     panic，两键观测齐备）——asm 0xd37525 CMP/JNC panicIndex 语义复现；IT 057 行落
     「P10 验证完成」注记（仅 col12 resolution+col15 updated_at 耦合变更；状态 OPEN 维持、
     修复方向与处置留业主，同五竞争族惯例不擅自 CLOSED）。
  D. 摘录件 validation/run_logs/p10_b2_excerpts.md（ART-P10-0002 EVIDENCE）+EV-P10-001
     入册（795→796）：轮前独立验证批 p10b2_selfcheck.log（unshare 隔离 17/17 PASS 双轮，
     含 B2 新增 8 测试，护栏出网计数恒 0）+p10b2_cargo_*（双树 gofmt+13 仓库层包 -race+
     middleware 整包 -race 十轮+裸跑+sweep 35 ok）+p10b2_presnap 63 文件零漂移对账；逐文件
     sha256+字节长前置钉扎；信封内终门为 capture_output rc 断言（成功即丢弃，b62..b65 同
     口径）。
  E. ART-P10-0002（EVIDENCE）+ART-P10-0001（本脚本 REGISTRATION_SCRIPT）入
     artifact_registry.csv（4266→4268）。
  F. VR +VAL-P10-0001（本轮信封内终门，含 P10 harness 自检 17/17）+VAL-P10-0002
     （C/D/057 覆盖面，BEHAVIOR_TEST）+VAL-P06-002 executed_at 跟随 v185。
  G. BT/PT +P10-B2（开批收口同轮）；SH +S-20261219-005（functions_completed=0）；CK/MF
     指针到 P10-B2 且状态字段/current_phase 置 P10_IN_PROGRESS；快照 ART-P06-036 v184→v185
     （4268 行，bump-before-snapshot）。
  零生产面：reconstruction/、go.mod/go.sum 零触碰；IT 仅 057 行两列耦合变更（其余 115 行
  字节同一）；FP/MM/FM/dep 平面零触碰；MT 零触碰；EVREG 仅 +EV-P10-001 单行追加。
  harness 面改动披露（仓外）：p10b2_test.go 新增（8 测试，sha256 见 EV 注记）+README 扩展；
  生产副本钉扎（copy_manifest 272 文件）零改动——p10harness 包不在 copy-pinning 契约内。

事务=一次性守卫+严格前置状态断言（含 zero-touch 面 reg==disk 全量前置对账+IT 057 行
前置钉扎+presnap 逐文件对账）+BaseException 字节回滚+零触碰断言。终门（事务内顺序）：
common --self-test→本脚本 --self-test→--verify→裸验证器→双树 gofmt→13 仓库层包 -race
全覆盖→middleware 整包 -race -count=1 十轮 0 race 0 FAIL→裸跑→app 全模块 sweep 无 skip
恰 35 ok 0 FAIL→P10 harness 自检（unshare，SELF-CHECK PASS）。dep 平面零改动，无 p03 实跑。
严禁与 verify/self-test 并发。

Usage: p10_b1_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify
"""
import hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common
from p06_txn import snapshot_gate
import p09_b9_register as b9
import p09_b10_register as b10
import p09_b11_register as b11
import p09_b12_register as b12

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])

BATCH = "P10-B2"
TASK = "P10-B2"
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
MM = "tracking/csv/module_master.csv"
FM = "tracking/csv/function_master.csv"
DEPCSV = "tracking/csv/dependency_master.csv"
P03REP = "analysis/dependencies/p03_validation_report.json"
P03VAL = "automation/validators/p03_validate_classification.py"
GO_MOD = "reconstruction/app/go.mod"
GO_SUM = "reconstruction/app/go.sum"

SCRIPT_REL = "automation/scripts/p10_b1_register.py"
SELF_ART = "ART-P10-0001"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
EXCERPT_DIR = "validation/run_logs"
EXCERPT = ("p10_b2_excerpts.md", "ART-P10-0002", "EV-P10-001")
EXCERPT_ART = EXCERPT[1]
EV_ID = EXCERPT[2]
SESSION = "S-20261219-005"
ANCHOR = "2026-12-19T16:00:00Z"
PREV_SESSION = b12.SESSION          # p09_b12 / P09-B65
PREV_ANCHOR = b12.ANCHOR            # 2026-12-19T12:00:00Z
MF_STATUS_PRE = b12.MF_STATUS       # P09_IN_PROGRESS
MF_STATUS = "P10_IN_PROGRESS"
BINARY_ID = b12.BINARY_ID
CK_B2_PREFIX = " P10-B2（S-20261219-005）："
MF_B2_PREFIX = " P10 phase opening round (S-20261219-005, batch P10-B2):"
CK_B65_PREFIX = b12.CK_B65_PREFIX
CK_B64_PREFIX = b12.CK_B64_PREFIX
MF_B65_PREFIX = b12.MF_B65_PREFIX
MF_B64_PREFIX = b12.MF_B64_PREFIX

GOLEGO = b12.GOLEGO
APP = b12.APP
HARNESS_DIR = b12.HARNESS_DIR
P10H = f"{HARNESS_DIR}/p10_harness"
PRESNAP = f"{HARNESS_DIR}/p10b2_presnap/target_files.sha"

REG_ROWS_PRE = 4266
REG_TAIL_PREV = "ART-P09-0037"
FINAL_ROWS = 4268
SH_ROWS_PRE = 226
SH_ROWS_FINAL = 227
VR_ROWS_PRE = 293
VR_ROWS_FINAL = 295
BT_ROWS_PRE = 65
PT_ROWS_PRE = 138
IT_ROWS = 116
EVREG_ROWS_PRE = 795
EVREG_ROWS_FINAL = 796
FP_R06 = 975
FM_BUSINESS_TOTAL = 700
MM_ROWS = 40
MT_ROWS = 40
SNAP_ROWS_PRE = 4266
GO_SUM_LINES = 487
DEP_DIST = b9.DEP_DIST
DEP047_ID = "DEP-047"
EXPECTED_OPEN = b12.EXPECTED_OPEN   # 8 ids, unchanged this round (057 stays OPEN)

P09_SHAPE_ALLOWLIST = b12.P09_SHAPE_ALLOWLIST

B65_ZT_FACES = (
    ("ART-P09-0037", "automation/scripts/p09_b12_register.py", "1"),
    ("ART-P09-0038", "validation/run_logs/p09_b65_excerpts.md", "1"),
)

# --------------------- 摘录源日志身份锚（sha256 + 字节长，前置钉扎） ------------

SRC = {
    "p10b2_selfcheck.log": ("8982576f3fe1608ebfa378bb52e59ab5bea1d88ea406292e3d65620daa54d072", 24901),
    "p10b2_cargo_gofmt.log": ("b93e66a443517e3fa5ebef89e8ec067b5640abf28f5c2d959f115c16ffa9184d", 128),
    "p10b2_cargo_repo13.log": ("3074403cdfcedcf968352123dcaf5d73cec3182c790d0f3ea8ba250f674c4738", 2593),
    "p10b2_cargo_race.log": ("5198331bc200330ed564a8c35814e7fda8c2f4c4a67911569baf2aff8b5c4b91", 791),
    "p10b2_cargo_bare.log": ("e55142f678c2bbc2be99b6498b0d5ed7aa571d527a453d66dfeb6ba3746869d6", 82),
    "p10b2_cargo_sweep.log": ("daabe06c4fe87cf6f61536cd67f1db0b894364a06ea58b7798116b9a41af848b", 3750),
    "p10b2_presnap/target_files.sha": ("068b060b30e162c3f6bbc7e0be64cd545ec5788afc0b11557db7fbc4e0165777", 6975),
}

B2_TEST_SHA = "c686c305bc410c8c0c8ffd93fac95902b3fdc8aff57293d50948c80143f11816"

# ----------------------------- 本轮文本 ----------------------------------------

SNAP185_FOLLOW = "；executed_at 跟随 v185 快照（P10-B2 阶段 3 首批动态验证登记轮）"
SNAP185_DESC = ("VAL-P06-002 验证记录（v185：P10-B2（S-20261219-005）=ART-P10-0001..0002 新行"
                "（本脚本自注册+p10_b2_excerpts.md 摘录件 EVIDENCE）+EV-P10-001 入 evidence_registry"
                "（795→796）+IT 057 行「P10 验证完成」注记（col12+col15 耦合，OPEN 维持）+BT/PT "
                "+P10-B2+SH S-20261219-005+CK/MF 指针与阶段字段 P09→P10+VR 新增 VAL-P10-0001..0002；"
                "零生产面、其余 issue 行/FP/MM/FM/MT 零触碰）后最终文件集重生成，行数=4268=提交树"
                "登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 "
                "035 v3 描述与 ISSUE-P06-014")

SELF_DESC = ("P10-B2 阶段 3 首批登记脚本（S-20261219-005）：动态验证与登记轮（C 类三处必败面 harness "
    "复现+D 类路由键两分支互斥+ISSUE-P06-057 三档注入收口注记[OPEN 维持留业主]；阶段开关 P09→P10；"
    "p10_b2_excerpts.md+EV-P10-001）；import p07_register_common；ONE-SHOT 守卫+self-test+fresh-copy "
    "复演先行+生产落盘+bump-before-snapshot+--verify+裸验证器+信封内终门（含 P10 harness 自检）")

VR_VAL_0001 = dict(
    vid="VAL-P10-0001", vtype="UNIT_TEST", scope_type="ARTIFACT", scope_id="ART-P10-0001",
    tname="本轮信封内终门（run_production 实跑）",
    tenv="linux/python3 -I / go1.21.5；真仓直跑实测（事务内终门顺序跑）",
    expect="common/本脚本 self-test rc=0+--verify PASS+裸验证器 PASS+双树 gofmt 净+13 仓库层包 -race "
           "全覆盖 0 FAIL+middleware 整包 -race 十轮 0 race+裸跑+app 全模块 sweep 无 skip 恰 35 ok "
           "0 FAIL+P10 harness 自检 SELF-CHECK PASS（unshare 隔离，全包 17/17 含 B2 新增 8 测试）",
    actual="零生产面动态验证登记轮：C/D/057 三面 harness 复现（E1 摘录）+IT 057 行注记+摘录件 "
           "ART-P10-0002+EV-P10-001+快照 v185+阶段开关 P09→P10；终门顺序全绿（QIHOO_IDC=prod 进程级，"
           "GOTOOLCHAIN=go1.21.5 注入）；轮前独立验证批 p10b2_selfcheck.log+p10b2_cargo_* 逐轮落盘"
           "（E1..E7）",
    ev="EV-P10-001", art="ART-P10-0001",
    notes="实测结果；真仓直跑",
)
VR_VAL_0002 = dict(
    vid="VAL-P10-0002", vtype="BEHAVIOR_TEST", scope_type="ARTIFACT", scope_id="ART-P10-0001",
    tname="C/D/057 动态验证覆盖面：原程序必败语义 asm 逐项复现",
    tenv="linux/go1.21.5；P10 harness（仓外）unshare 网络命名空间+出网护栏+桩替身+servingRT 进程内直答",
    expect="search_result GetResult 双出口（10121+10122，包装文案/非 nil 空切片/请求残形逐字节）+"
           "llm_model GetResult 10144（双令牌分支+空 URL 残形）+push_to_pingce 恒 nil-0 四出口"
           "（errno 42 透传含）+sensitive_word GetResult 路由两分支互斥（四键命中+非遗留键 SO+"
           "54B 变体 len 门，key-val 53B 逐请求）+getFreeEndpoint 三档（len==0 全 panic 且 [0]/[1] "
           "齐备、len==1 两态齐备且消息恒 [1] with length 1、len==2 零 panic 且两键观测齐备）全部 "
           "PASS；出网计数恒 0",
    actual="8 个 P10-B2 测试全 PASS（全包 17/17 双轮）；错误码/包装文案/请求残形/互斥计数/panic "
           "消息逐项与 asm 坐标一致；全程零真实外呼零真实凭据",
    ev="EV-P10-001", art="ART-P10-0001",
    notes="实测结果；harness 仓外面（p10b2_test.go sha256 钉扎于 EV 注记）",
)

IT_057_RES = ("【S-20261219-005 P10 验证完成注记】P10-B2 阶段 3 首批（锚点 2026-12-19T16:00:00Z）："
    "本 issue 的 P10 合成配置三档注入已在隔离 harness 完成动态验证——len(ApiKey)==0：16 调用全 panic"
    "（runtime index out of range，[0]/[1] 两形态齐备）；len==1：64 调用 panic/成功两态齐备（50% 边界，"
    "asm 判 6⑤），panic 消息恒「[1] with length 1」；len==2 正常态：32 调用零 panic，rand.Intn(2) "
    "二选一经生产路由链逐请求观测两键齐备——asm 0xd37525 CMP/JNC panicIndex 边界语义复现。注入经 "
    "config.GetCnf().OpenaiResource 配置驱动（生产读取链逐调用真跑），全程桩替身隔离零真实外呼"
    "（unshare 网络命名空间+出网护栏计数恒 0）。证据：validation/run_logs/p10_b2_excerpts.md"
    "（ART-P10-0002，EV-P10-001）。P10 验证项就此收口；缺陷本体（原程序条件性崩溃行为）为 asm 保真"
    "事实，修复方向（按长度取模或判空回退默认）与状态处置（OPEN 维持或 CLOSED）留业主裁决，本轮"
    "不代裁（同五竞争族惯例）。")

CK_B2_NOTE = (" P10-B2（S-20261219-005）：P10 阶段 3 首批动态验证与登记轮（阶段开关 P09→P10；业主 "
    "D1-D6 裁决 2026-12-20 按推荐组合批准=桩替身满足 056 行前置/接受覆盖折扣/不做真连/配置化不实施）。"
    "①C 类三处原程序必败断言面经 harness 桩/缝驱动逐处复现：search_result GetResult 出口①码 10121"
    "（相对路径残形逐字节钉扎+Retries(1) 双尝试）+出口②码 10122（servingRT 进程内直答驱动 Unmarshal "
    "出口，生产链原样）；llm_model GetResult 空 URL 必败码 10144（双令牌分支同落）；push_to_pingce "
    "PushToPingCe 恒 nil-0 四出口全驱动（errno==42 透传含）。②D 类入站路由键两分支端到端：四枚遗留键"
    "逐一命中→Check 内部流程（uni 桩计数互斥递增+key-val 53B 逐请求钉扎）、非遗留键→getApiResult SO "
    "流程 action=1、54B 变体落 len 门——双桩计数互斥证明（P10-B1 自检形态正式化为 8 个具名测试）。"
    "③ISSUE-P06-057 三档注入收口：OpenaiResource 配置驱动 len==0（16 调用全 panic，[0]/[1] 两形态"
    "齐备）/len==1（64 调用 panic/成功两态齐备，消息恒 [1] with length 1）/len==2（32 调用零 panic，"
    "rand.Intn(2) 两键观测齐备）——asm 0xd37525 CMP/JNC panicIndex 语义复现；IT 057 行落「P10 验证"
    "完成」注记（仅 col12 resolution+col15 updated_at 耦合变更；状态 OPEN 维持、修复方向与处置留业主，"
    "同五竞争族惯例不擅自 CLOSED；其余 115 行字节同一）。④P10 阶段 2 harness（仓外）B2 扩展披露：新增 "
    "p10b2_test.go（8 测试，sha256 " + B2_TEST_SHA[:16] + "…，EV 注记全钉）+README；生产副本钉扎"
    "（copy_manifest 272 文件）零改动——p10harness 包不在 copy-pinning 契约内。⑤证据：validation/"
    "run_logs/p10_b2_excerpts.md（ART-P10-0002，EV-P10-001）=p10b2_selfcheck.log（unshare 隔离 17/17 "
    "PASS 双轮，护栏出网计数恒 0）+p10b2_cargo_*（双树 gofmt 0 行+13 仓库层包 -race 全覆盖+middleware "
    "整包 -race 十轮 10 ok 0 race+裸跑 1 ok+app 全模块 sweep 无 skip 恰 35 ok 0 FAIL）+p10b2_presnap "
    "63 文件零漂移对账。⑥零生产面：reconstruction/、go.mod/go.sum 零触碰；其余 7 个 OPEN issue 与 "
    "057 非目标列零触碰；FP/MM/FM/dep 平面零触碰（functions_completed=0；dep 平面零改动无 p03 实跑）。"
    "⑦REG 4266→4268（+ART-P10-0001 自注册+ART-P10-0002 摘录件）；EVREG 795→796（+EV-P10-001）；VR "
    "+VAL-P10-0001（本轮信封内终门含 P10 harness 自检）+VAL-P10-0002（C/D/057 覆盖面 BEHAVIOR_TEST）"
    "+VAL-P06-002 v185 跟随；快照 036 v184→v185（4268 行 PASS 0 drift，bump-before-snapshot）；BT/PT "
    "+P10-B2；SH S-20261219-005；CK/MF 状态字段与 current_phase P09_IN_PROGRESS→P10_IN_PROGRESS"
    "（B54 P07→P09 先例同形）")

CK_B2_NEXT_PLAN = ("①P10-B2（S-20261219-005）外审复审回传——复审范围=阶段 3 首批动态验证与登记"
    "（C/D/057 三面+阶段开关 P09→P10+ART-P10-0001/0002+EV-P10-001+IT 057 注记）；②P09-B65/B64/B63/"
    "B62/B61 外审复审回传仍待（P09 收尾 pending 维持）；③OPEN issues（8：051/055/056/057/058/060/"
    "061/062）维持（057 已带「P10 验证完成」注记，状态处置留业主）；④P10 阶段 3 后续批次：B 类桩面"
    "→A 类桩面（方案 §4 顺序）+051/058 归属批次")

MF_B2_NOTE = (" P10 phase opening round (S-20261219-005, batch P10-B2): the stage-3 first batch of "
    "dynamic verification and its registration land, and the phase switches P09->P10 (the status "
    "field is written here deliberately, B54 P07->P09 precedent). Owner adjudication D1-D6 "
    "(2026-12-20) approved the default route: stub doubles satisfy the ISSUE-P06-056 precondition, "
    "the coverage discount is accepted, no real-connection, no config migration. (1) C-class three "
    "must-fail faces driven through the harness seams: search_result GetResult exit-1 code 10121 "
    "(relative-path residual shape pinned byte-for-byte at the guard, Retries(1) double attempt) "
    "and exit-2 code 10122 (driven by an in-process serving transport over the untouched "
    "production chain), llm_model GetResult empty-URL must-fail code 10144 (both token branches), "
    "push_to_pingce PushToPingCe constant nil/0 across all four exits (errno==42 passthrough "
    "included). (2) D-class inbound routing keys both branches end to end: the four legacy keys "
    "hit the Check internal flow (uni stub count increments exclusively, key-val 53B pinned per "
    "request), a non-legacy key takes the getApiResult SO flow action=1, a 54-byte variant falls "
    "to the length gate - the dual-stub mutual-exclusion proof, formalized from the B1 self-check "
    "into 8 named tests. (3) ISSUE-P06-057 closed-out at its P10 verification item: config-driven "
    "three-tier injection - len 0: 16 calls all panic with both [0]/[1] index-out-of-range forms; "
    "len 1: 64 calls present both panic and success states, every panic message [1] with length 1; "
    "len 2: 32 calls zero panic with both keys observed through the production route chain - the "
    "asm CMP/JNC panicIndex semantics reproduced. The IT 057 row gains the P10-verification-"
    "complete note (resolution+updated_at coupled columns only; status stays OPEN, the fix "
    "direction and disposition remain owner decisions, five-family convention). (4) Harness-side "
    "B2 extension disclosed: p10b2_test.go added (8 tests; sha pinned in the EV notes), README "
    "updated; the production copy pin (copy_manifest 272 files) unchanged - the p10harness package "
    "is outside the copy-pinning contract. (5) Evidence: validation/run_logs/p10_b2_excerpts.md "
    "(ART-P10-0002, EV-P10-001) = the 17/17-PASS self-check log (unshare isolation, egress counter "
    "0) + the cargo rerun batch + the 63-file presnap zero-drift list. (6) Zero production face "
    "(reconstruction/ and go.mod/go.sum untouched); the other 7 OPEN issues and the non-target IT "
    "rows byte-identical; FP/MM/FM/MT/dependency plane untouched. (7) REG 4266->4268 (+ART-P10-"
    "0001 self +ART-P10-0002 excerpt); EVREG 795->796 (+EV-P10-001); VR +VAL-P10-0001/0002 + "
    "VAL-P06-002 v185 follow; snapshot 036 v184->v185 (4268 rows PASS 0 drift, bump-before-"
    "snapshot); BT/PT +P10-B2; SH S-20261219-005.")

SH_ROW_GOAL = "P10-B2 阶段 3 首批动态验证与登记轮（MOD-022；阶段开关 P09→P10）"
SH_ROW_WORK = ("p10_b1_register.py 生产（ART-P10-0001 自注册，ART-P10-0002 摘录件+EV-P10-001 入册，"
    "快照 v185@4268 行 0 drift，锚点 {T}，零生产面：reconstruction/、go.mod/go.sum 零触碰）；"
    "C/D/057 三面 harness 动态验证（8 测试全 PASS）+IT 057 行「P10 验证完成」注记（OPEN 维持留业主）"
    "+阶段开关 P09→P10；终门在信封内顺序跑全绿（含 P10 harness 自检）")
SH_ROW_ARTS = ("ART-P10-0001（本脚本 REGISTRATION_SCRIPT）；ART-P10-0002（摘录件 EVIDENCE）；"
    "EV-P10-001（evidence_registry）")
SH_ROW_NOTES = ("业主 D1-D6 裁决（2026-12-20）推荐组合下执行；C 类三处必败面+D 类路由互斥+057 三档"
    "panicIndex 边界全部按 asm 语义复现；057 状态 OPEN 维持、处置留业主；harness 仓外扩展披露"
    "（p10b2_test.go 8 测试）；阶段开关 P09→P10（B54 先例同形）")
BT_NAME = ("P10 第一批（阶段 3 首批动态验证轮）：C 类三处必败面+D 类路由键互斥+ISSUE-P06-057 三档"
    "注入收口注记")
BT_STRATEGY = ("动态验证登记轮：harness 桩/缝驱动 C 类错误路径（10121/10122/10144/恒 nil-0 四出口）"
    "+D 类入站路由键两分支双桩互斥+057 OpenaiResource 三档注入 panicIndex 边界复现；IT 057 行注记"
    "（OPEN 维持留业主）；零生产面；阶段开关 P09→P10")
BT_INPUTS = ("业主 D1-D6 裁决（2026-12-20）；reports/p10_credentials_disposal_plan.md；P10 阶段 2 "
    "harness（p10_harness，e60e3d4 钉扎副本）；各 repo_result.go 头注 asm 坐标；p10b2_selfcheck.log"
    "+p10b2_cargo_*+p10b2_presnap")
BT_OUTPUTS = ("validation/run_logs/p10_b2_excerpts.md(ART-P10-0002);EV-P10-001;ART-P10-0001;"
    "IT 057 行注记;快照 036 v185(4268 行);VR VAL-P10-0001/0002;BT/PT/SH/CK/MF 同步+阶段开关 P10")
BT_CRITERIA = ("8 个 P10-B2 测试全 PASS（17/17 双轮）且错误码/包装文案/残形/互斥计数/panic 消息逐项"
    "与 asm 坐标一致；出网计数恒 0；IT 116 行仅 057 行两列耦合变更；REG 4266→4268；EVREG 795→796；"
    "快照 v185 4268 行 PASS 0 drift；终门（含 P10 harness 自检）信封内全绿；收口后 --verify+裸验证器"
    "+ONE-SHOT 拒绝")
BT_NOTE = ("；P10-B2 阶段 3 首批（S-20261219-005）：开批+收口同轮；P10 首个登记 envelope；阶段开关 "
    "P09→P10；快照 036 v184→v185")
PT_B2_DESC = ("①C 类动态验证：search_result GetResult 双出口（10121 自然必败+10122 servingRT 驱动）"
    "+llm_model 10144+push 恒 nil-0 四出口。②D 类：sensitive_word GetResult 四枚遗留键命中/非遗留键/"
    "54B 变体三向+双桩计数互斥+key-val 53B 逐请求钉扎。③057：OpenaiResource 三档注入（len==0 全 "
    "panic/len==1 两态/len==2 零 panic 两键观测）。④登记：摘录件+EV-P10-001+REG/快照/BT/PT/SH/CK/MF"
    " 同步+IT 057 注记+阶段开关 P09→P10。⑤零生产面；终门信封内顺序跑（含 P10 harness 自检）")
PT_B2_CRITERIA = ("8 测试全 PASS 且断言逐项与 asm 坐标一致；出网计数恒 0；IT 仅 057 行两列耦合；"
    "REG 4268 行；快照 v185 4268 行 PASS 0 drift；终门全绿（含 P10 harness 自检 SELF-CHECK PASS）")
PT_B2_NOTE = ("；P10-B2 阶段 3 首批（S-20261219-005）：开批收口同轮；P10 首个登记 envelope；057 "
    "P10 验证项收口（OPEN 维持留业主）")

EV_CLAIM = ("P10-B2（S-20261219-005）轮前独立验证批落盘（阶段 3 首批终门决定性证据）——P10 harness "
    "端到端自检（unshare 网络命名空间 OS 级无网+出网护栏计数恒 0+拷贝钉扎 manifest 272 文件对账+"
    "§12 预扫 0 命中）全包 17/17 PASS 双轮（含 B2 新增 8 测试：C 类 search_result 10121/10122 双"
    "出口+llm_model 10144+push 恒 nil-0 四出口+D 类路由键两分支互斥+057 三档 panicIndex 边界）；"
    "复跑批 p10b2_cargo_*（双树 gofmt 0 行+13 仓库层包 -race 全覆盖 13/13 rc=0+middleware 整包 -race "
    "十轮 10 ok 0 race+裸跑 1 ok+app 全模块 sweep 无 skip 恰 35 ok 0 FAIL）于本轮预字节面逐轮落盘；"
    "p10b2_presnap 63 文件零漂移对账清单；信封内终门另以 rc=0+OK 断言顺序复跑")
EV_LOC = ("p10b2_selfcheck.log;p10b2_cargo_gofmt.log;p10b2_cargo_repo13.log;p10b2_cargo_race.log;"
    "p10b2_cargo_bare.log;p10b2_cargo_sweep.log;p10b2_presnap/target_files.sha")
EV_NOTES = ("源日志在仓库外 /home/bas/tpg-harness；摘录件逐段带 source+sha256+字节对账锚；摘录件由 "
    "p10_b1_register.py 事务内确定性生成（源 sha256 前置钉扎），预演与生产渲染字节一致；信封内终门"
    "（含 P10 harness 自检）为 capture_output 捕获 rc 断言、成功即丢弃（b62..b65 同口径），在盘决定性"
    "证据=本复跑批逐轮落盘；harness 面改动披露：p10b2_test.go 新增（8 测试，sha256 " + B2_TEST_SHA +
    "），README 同步扩展，生产副本钉扎 manifest 272 文件零改动")
EXCERPT_DESC = ("P10-B2 轮前独立验证批摘录（EV-P10-001）：P10 harness 自检 17/17 PASS（含 B2 新增 8 "
    "测试）+双树 gofmt 0 行+13 仓库层包 -race 全覆盖+middleware 整包 -race 十轮+裸跑+app 全模块 sweep "
    "恰 35 ok 0 FAIL+presnap 63 文件零漂移清单（7 段 7 文件，sha256 逐文件钉扎）；由 p10_b1_register.py "
    "事务内确定性生成")
GEN_NOTE = ("由 P10-B2 登记轮 p10_b1_register.py（S-20261219-005）在登记事务内确定性生成；"
    "源日志仍在仓库外，sha256 为其身份锚；预演副本与真仓生产对本件的渲染字节一致")

B2_INTRO = (
    "- 背景：P10-B2=P10 阶段 3 首批动态验证轮（业主 D1-D6 裁决 2026-12-20 按推荐组合批准；阶段开关 "
    "P09→P10 同轮落档）：C 类三处原程序必败断言面（search_result 10121/10122、llm_model 10144、"
    "push 恒 nil-0 四出口）+D 类入站路由键两分支互斥+ISSUE-P06-057 三档注入 panicIndex 边界，全部经 "
    "P10 harness（仓外，生产副本 e60e3d4 钉扎）复现并登记；零生产面。",
    "- 本件=本轮轮前独立验证批（p10b2_selfcheck.log+p10b2_cargo_*）+presnap 的决定性摘录：终门全部"
    "声称（P10 harness 自检+双树 gofmt+13 仓库层包 -race 全覆盖+middleware 整包 -race 十轮+裸跑+全"
    "模块 sweep）于本轮预字节面逐轮落盘；信封内终门为 capture_output rc 断言（成功即丢弃，b62..b65 "
    "同口径），在盘决定性证据=本批逐轮原始输出。",
    "- 摘录规则：整文件逐字节原文引用、无增删改写；每段给出源路径+sha256+字节数对账锚。",
    "- 轮次：P10-B2（S-20261219-005；登记脚本 p10_b1_register.py ART-P10-0001）。",
    "- " + GEN_NOTE,
)

B2_ENTRIES = (
    ("E1", "P10 harness 自检（unshare 隔离，含 B2 新增 8 测试）",
     "全包 17/17 PASS+§12 预扫 0 命中+manifest 272 文件对账 OK+出网护栏计数恒 0（guards 聚合）——"
     "C/D/057 三面动态验证的决定性证据（各测试逐项断言见 --- PASS 行与 t.Logf 观测行）",
     (("p10b2_selfcheck.log", "p10b2_selfcheck.log"),),
     "unshare 网络命名空间 OS 级无网；GOTOOLCHAIN=go1.21.5+QIHOO_IDC=prod 脚本注入"),
    ("E2", "双树 gofmt（cargo）",
     "go-lego/app 双树 gofmt -l 输出 0 行+双 rc=0——终门 gofmt 声称的在盘证据",
     (("p10b2_cargo_gofmt.log", "p10b2_cargo_gofmt.log"),), ""),
    ("E3", "13 仓库层包 -race 全覆盖（cargo）",
     "13 包逐包 -race -count=1：13/13 rc=0、0 FAIL、0 DATA RACE",
     (("p10b2_cargo_repo13.log", "p10b2_cargo_repo13.log"),),
     "GOTOOLCHAIN=go1.21.5 注入+QIHOO_IDC=prod 进程级"),
    ("E4", "middleware 整包 -race 十轮（cargo）",
     "10 轮逐轮落盘 10 ok 0 race 0 FAIL",
     (("p10b2_cargo_race.log", "p10b2_cargo_race.log"),), ""),
    ("E5", "middleware 裸跑（cargo）",
     "裸跑 1 ok rc=0",
     (("p10b2_cargo_bare.log", "p10b2_cargo_bare.log"),), ""),
    ("E6", "app 全模块 sweep（cargo）",
     "无 skip 恰 35 ok 0 FAIL——全模块 sweep 终门声称的独立重证",
     (("p10b2_cargo_sweep.log", "p10b2_cargo_sweep.log"),), ""),
    ("E7", "零生产漂移对证（presnap）",
     "本轮 zero-touch 面（生产树+登记非变更面+既有脚本/摘录件）63 文件逐文件 sha256 清单——复跑批与"
     "本轮终字节面的零生产漂移对证锚（run_production 前置逐文件对账；IT 为变更面不入清单）",
     (("p10b2_presnap/target_files.sha", "p10b2_presnap/target_files.sha"),), ""),
)

# --------------------------- excerpt rendering ---------------------------------

def _face_ok(r, rel, want_v, bb):
    return (r is not None and r[6] == rel and r[10] == want_v
            and r[9] == hashlib.sha256(bb).hexdigest()
            and r[8] == str(len(bb)))


def render_excerpts(srcbase, title, meta_lines, entries):
    """Deterministic excerpt markdown from sha-pinned source logs (whole files)."""
    out = [f"# {title}", ""]
    out += list(meta_lines)
    out.append("")
    for sid, etitle, proves, sources, note in entries:
        out.append(f"### {sid} | {etitle}")
        out.append(f"proves: {proves}")
        if note:
            out.append(f"note: {note}")
        for rel, key in sources:
            sha, size = SRC[key]
            path = f"{srcbase}/{rel}"
            raw = open(path, "rb").read()
            if hashlib.sha256(raw).hexdigest() != sha or len(raw) != size:
                sys.exit(f"PRECONDITION REFUSAL: source log drifted: {path} "
                         f"(want sha {sha[:16]}…/{size}B)")
            text = raw.decode("utf-8")
            if "```" in text:
                sys.exit(f"FATAL: fence-unsafe source log: {path}")
            out.append(f"source: {path}")
            out.append(f"sha256: {sha} ({size} bytes)")
            out.append("```text")
            out.append(text.rstrip("\n"))
            out.append("```")
            out.append("")
    return "\n".join(out) + "\n"


def assert_source_pins(srcbase):
    for name, (sha, size) in SRC.items():
        path = f"{srcbase}/{name}"
        try:
            raw = open(path, "rb").read()
        except OSError as e:
            sys.exit(f"PRECONDITION REFUSAL: source log missing: {path} ({e})")
        if hashlib.sha256(raw).hexdigest() != sha or len(raw) != size:
            sys.exit(f"PRECONDITION REFUSAL: source log drifted: {path} "
                     f"(want sha {sha[:16]}…/{size}B)")


def selfcheck_gate_checks():
    """The harness self-check log must demonstrably carry the claims before it
    is excerpted: prescan clean / manifest OK / unshare (not degraded) /
    17 PASS 0 FAIL with the 8 B2 tests present / egress aggregate 0 /
    SELF-CHECK: PASS — checked, not asserted blind."""
    raw = open(f"{HARNESS_DIR}/p10b2_selfcheck.log", encoding="utf-8").read()
    lines = raw.splitlines()
    for m in ("prescan: 0 hits", "manifest: 272 files OK"):
        if m not in lines:
            sys.exit(f"PRECONDITION REFUSAL: selfcheck log lacks {m!r}")
    if not any("SELF-CHECK: PASS" in l for l in lines):
        sys.exit("PRECONDITION REFUSAL: selfcheck log lacks SELF-CHECK: PASS")
    if any("WARN: unshare" in l for l in lines):
        sys.exit("PRECONDITION REFUSAL: selfcheck log shows the unshare degraded mode")
    if not any(l.startswith("[3/4]") and "unshare" in l for l in lines):
        sys.exit("PRECONDITION REFUSAL: selfcheck log lacks the unshare stage marker")
    p = [l for l in lines if l.startswith("--- PASS: ")]
    f = [l for l in lines if l.startswith("--- FAIL: ")]
    b2 = [l for l in p if l.startswith("--- PASS: TestP10B2")]
    if (len(p), len(f), len(b2)) != (17, 0, 8):
        sys.exit(f"PRECONDITION REFUSAL: selfcheck log shape wrong "
                 f"(PASS={len(p)} FAIL={len(f)} B2={len(b2)}, want 17/0/8)")
    agg = [l for l in lines if "egress_attempts=0" in l]
    if not agg:
        sys.exit("PRECONDITION REFUSAL: selfcheck log lacks the egress aggregate line")


def cargo_gate_checks():
    """Same shape gates as b12, on the p10b2 log set."""
    def _lines(name):
        return open(f"{HARNESS_DIR}/{name}", encoding="utf-8").read().splitlines()
    gfmt = _lines("p10b2_cargo_gofmt.log")
    g_rc = [l for l in gfmt if l == "rc=0"]
    g_go = [l for l in gfmt if l.endswith(".go")]
    if (len(g_rc), len(g_go)) != (2, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo gofmt log shape wrong "
                 f"(rc0={len(g_rc)} go-lines={len(g_go)}, want 2/0)")
    r13 = _lines("p10b2_cargo_repo13.log")
    m13 = [l for l in r13 if l.startswith("=== cargo repo13")]
    o13 = [l for l in r13 if l.startswith("ok ")]
    rc13 = [l for l in r13 if l == "rc=0"]
    bad13 = [l for l in r13 if "FAIL" in l or "DATA RACE" in l]
    if (len(m13), len(o13), len(rc13), len(bad13)) != (13, 13, 13, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo repo13 log shape wrong "
                 f"(pkgs={len(m13)} ok={len(o13)} rc0={len(rc13)} bad={len(bad13)}, "
                 f"want 13/13/13/0)")
    race = _lines("p10b2_cargo_race.log")
    oks = [l for l in race if l.startswith("ok ")]
    rcs = [l for l in race if l == "rc=0"]
    marks = [l for l in race if l.startswith("=== cargo -race round")]
    bad = [l for l in race if "FAIL" in l or "DATA RACE" in l]
    if (len(oks), len(rcs), len(marks), len(bad)) != (10, 10, 10, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo race log shape wrong "
                 f"(ok={len(oks)} rc0={len(rcs)} rounds={len(marks)} bad={len(bad)}, "
                 f"want 10/10/10/0)")
    bare = _lines("p10b2_cargo_bare.log")
    b_ok = [l for l in bare if l.startswith("ok ")]
    b_rc = [l for l in bare if l == "rc=0"]
    b_bad = [l for l in bare if "FAIL" in l]
    if (len(b_ok), len(b_rc), len(b_bad)) != (1, 1, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo bare log shape wrong "
                 f"(ok={len(b_ok)} rc0={len(b_rc)} bad={len(b_bad)}, want 1/1/0)")
    sweep = _lines("p10b2_cargo_sweep.log")
    s_ok = [l for l in sweep if l.startswith("ok ")]
    s_rc = [l for l in sweep if l == "rc=0"]
    s_bad = [l for l in sweep if "FAIL" in l]
    if (len(s_ok), len(s_rc), len(s_bad)) != (35, 1, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo sweep log shape wrong "
                 f"(ok={len(s_ok)} rc0={len(s_rc)} bad={len(s_bad)}, want 35/1/0)")


def presnap_reconcile():
    """Every presnap-listed file exists and still carries its pre-round sha."""
    f = []
    if not os.path.exists(PRESNAP):
        f.append(f"missing presnap sha list: {PRESNAP}")
        return f
    for line in open(PRESNAP, encoding="utf-8"):
        sha, path = line.split(maxsplit=1)
        path = path.strip()
        if not os.path.exists(f"{ROOT}/{path}"):
            f.append(f"zero-touch target missing: {path}")
            continue
        got = hashlib.sha256(open(f"{ROOT}/{path}", "rb").read()).hexdigest()
        if got != sha:
            f.append(f"zero-touch target drifted: {path} ({got[:12]} != {sha[:12]})")
    return f


# --------------------------- IT 057 face ---------------------------------------

IT_TARGET = "ISSUE-P06-057"
IT_TARGET_UPDATED_PRE = "2026-11-30T08:17:08Z"
IT_PRE_DIGESTS = {
    "header": "4e83c11a0f97a11aafc36bb7d65a5b3c4b56fe15c6c5836efebd76f8452e08fa",
    "other115": "33f41bddd1e92fef2ef516a0a516dd4e8408cbd38c2d9b64ebf96e4db7e5f168",
    "keep": "247f295298ec10f8538ca2e3d0a3cf8fe8d4e8ac9b2c088c9e9f22928b03b762",
}


def _jdig(obj):
    return hashlib.sha256(json.dumps(obj, ensure_ascii=False,
                                     separators=(",", ":")).encode()).hexdigest()


def _it_pre_digests(it_rows):
    hdr, body = it_rows[0], it_rows[1:]
    other = [r for r in body if r[0] != IT_TARGET]
    tgt = [r for r in body if r[0] == IT_TARGET]
    keep = None
    if tgt:
        r = tgt[0]
        keep = _jdig([r[i] for i in list(range(0, 8)) + [9, 10, 11, 13, 14]])
    return _jdig(hdr), _jdig(other), keep, (tgt[0] if tgt else None), other


def _it_face_b2(it_rows, fail, post=False):
    """IT pins. Pre: the 057 row OPEN with empty resolution/closed_at, pinned
    keep-digest and updated_at; the other 115 rows + header digest pinned; the
    OPEN set is the unchanged 8-id list. Post: 057 still OPEN with the
    annotation in the resolution column and updated_at at the anchor; the
    keep-digest and the other rows unchanged."""
    if len(it_rows) - 1 != IT_ROWS or not it_rows:
        fail.append(f"issue_tracker rows {len(it_rows) - 1} != {IT_ROWS}")
        return
    hdr, oth, keep, tgt, other = _it_pre_digests(it_rows)
    if hdr != IT_PRE_DIGESTS["header"]:
        fail.append("issue_tracker header drifted")
    if oth != IT_PRE_DIGESTS["other115"]:
        fail.append("issue_tracker other 115 rows drifted")
    if len(other) != IT_ROWS - 1:
        fail.append(f"issue_tracker non-target rows {len(other)} != {IT_ROWS - 1}")
    if tgt is None:
        fail.append(f"{IT_TARGET} missing")
        return
    if keep != IT_PRE_DIGESTS["keep"]:
        fail.append(f"{IT_TARGET} non-changing columns drifted")
    res = tgt[12] or ""
    if post:
        if tgt[8] != "OPEN":
            fail.append(f"{IT_TARGET} not OPEN (annotation must not close)")
        if res != IT_057_RES:
            fail.append(f"{IT_TARGET} resolution drifted from the annotation text")
        if "【S-20261219-005 P10 验证完成注记】" not in res:
            fail.append(f"{IT_TARGET} annotation marker missing")
        if tgt[15] != ANCHOR:
            fail.append(f"{IT_TARGET} updated_at not at anchor")
        if tgt[16] != "":
            fail.append(f"{IT_TARGET} closed_at not empty (must stay OPEN)")
    else:
        if tgt[8] != "OPEN":
            fail.append(f"{IT_TARGET} not at the OPEN pre-state")
        if res != "" or tgt[16] != "":
            fail.append(f"{IT_TARGET} resolution/closed_at not empty pre-state")
        if tgt[15] != IT_TARGET_UPDATED_PRE:
            fail.append(f"{IT_TARGET} updated_at drifted off the pre-state")
    opens = sorted(r[0] for r in it_rows[1:] if r[8] == "OPEN")
    if opens != sorted(EXPECTED_OPEN):
        fail.append(f"issue_tracker OPEN set {len(opens)} ids != the 8-id list")


def build_it(it_rows, T):
    out = [r[:] for r in it_rows]
    i = common.find_row(out, 0, IT_TARGET, f"it-{IT_TARGET}")
    r = out[i]
    if r[8] != "OPEN" or (r[12] or "") != "" or r[16] != "":
        sys.exit(f"PRE-WRITE REFUSAL: it-{IT_TARGET}: not at the OPEN/empty-resolution pre-state")
    if r[15] != IT_TARGET_UPDATED_PRE:
        sys.exit(f"PRE-WRITE REFUSAL: it-{IT_TARGET}: updated_at drifted off the pre-state")
    r[12] = IT_057_RES
    r[15] = T
    fail = []
    _it_face_b2(out, fail, post=True)
    if fail:
        sys.exit("PRE-WRITE REFUSAL: issue_tracker build check: " + "; ".join(fail))
    return out


# --------------------------- builders -----------------------------------------

def build_registry(ar0, T, blob_base=None):
    """Appends the excerpt row (ART-P10-0002) then the self-row (ART-P10-0001)."""
    rows = ar0
    base = blob_base or ROOT
    ex_rel = f"{EXCERPT_DIR}/{EXCERPT[0]}"
    ex_blob_path = os.path.join(base, ex_rel)
    if blob_base is None and not os.path.exists(ex_blob_path):
        sys.exit(f"FATAL: excerpt blob missing at registry build time: {ex_rel}")
    rows = common.append_registry_row(rows, common.build_registry_row(
        EXCERPT_ART, TASK, BATCH, "EVIDENCE", ex_rel, ex_blob_path, EXCERPT_DESC,
        T, SESSION, related=EV_ID), "append-excerpt")
    rows[len(rows) - 1][7] = "MARKDOWN"
    rows = common.append_registry_row(rows, common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P09-0037"), "append-self")
    return rows


def build_evreg(ev_rows, T):
    row = [EV_ID, "", "", "RUN_LOG_EXCERPT", "E3", HARNESS_DIR, EV_LOC,
           EXCERPT[1], EV_CLAIM, "A", "VERIFIED", T, EV_NOTES]
    return common.append_row(ev_rows, row, "EV-P09-007", "append-ev")


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i = common.find_row(out, 0, "VAL-P06-002", "vr-follow")
    if out[i][14] != T:
        if out[i][14] != PREV_ANCHOR:
            sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 executed_at drifted")
        out[i][14] = T
    if SNAP185_FOLLOW in (out[i][15] or ""):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v185 marker already present")
    if not (out[i][15] or "").endswith(b12.SNAP184_FOLLOW):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 note tail drifted (want v184 follow)")
    out[i][15] = out[i][15] + SNAP185_FOLLOW
    for d in (VR_VAL_0001, VR_VAL_0002):
        row = [d["vid"], d["vtype"], d["scope_type"], d["scope_id"], d["tname"],
               d["tenv"], BINARY_ID, "-", d["expect"], d["actual"], "PASS", "-",
               d["ev"], d["art"], T, d["notes"]]
        out = common.append_row(out, row, None, f"append-{d['vid']}")
    return out


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-19", SH_ROW_GOAL, "P10", BATCH, "-", SH_ROW_WORK.replace("{T}", T),
           SH_ROW_ARTS, "0", "0", "0", "tracking/session/session_checkpoint.json",
           CK_B2_NEXT_PLAN, SH_ROW_NOTES]
    return common.append_row(sh_rows, row, PREV_SESSION, "append-sh")


def build_pt(pt_rows, T):
    row = [BATCH, "P10", BT_NAME, PT_B2_DESC, "P09-B65", "P1_HIGH", "COMPLETED",
           "AI", BATCH, BT_INPUTS, BT_OUTPUTS, PT_B2_CRITERIA, T, T, PT_B2_NOTE]
    return common.append_row(pt_rows, row, "P09-B65", "append-pt")


def build_bt(bt_rows):
    row = [BATCH, "MOD-022", BT_NAME, BT_STRATEGY, "", "0", "P1_HIGH", "P09-B65",
           "2", "2", "COMPLETED", SESSION, BT_INPUTS, BT_OUTPUTS, BT_CRITERIA,
           BT_NOTE]
    return common.append_row(bt_rows, row, "P09-B65", "append-bt")


def build_ck(c, T):
    new_c = common.checkpoint_update(
        c,
        {"status": MF_STATUS, "current_phase": MF_STATUS, "current_batch_id": BATCH,
         "last_session_id": SESSION, "last_completed_task_id": BATCH,
         "last_checkpoint_time": T, "next_session_plan": CK_B2_NEXT_PLAN},
        want={"status": MF_STATUS_PRE, "current_phase": MF_STATUS_PRE,
              "current_batch_id": "P09-B65", "current_module_id": "MOD-011",
              "last_completed_task_id": "P09-B65",
              "last_checkpoint_time": PREV_ANCHOR, "last_session_id": PREV_SESSION},
        notes_append=CK_B2_NOTE, notes_spent_marker=CK_B2_PREFIX,
        notes_guard_prefix=CK_B65_PREFIX, tag="ck-b2")
    if new_c["open_issue_ids"] != EXPECTED_OPEN:
        sys.exit("FATAL: checkpoint open_issue_ids post-state drifted (want the unchanged 8-id list)")
    if CK_B65_PREFIX not in new_c["notes"] or CK_B64_PREFIX not in new_c["notes"]:
        sys.exit("FATAL: checkpoint 2-hop history broken in the built notes")
    return new_c


def build_mf(m, T):
    """The phase flip writes the status field deliberately (B54 P07->P09
    precedent); the notes gain exactly one appended paragraph with the usual
    spent/history guards."""
    if m.get("status") != MF_STATUS_PRE:
        sys.exit(f"PRE-WRITE REFUSAL: mf-b2: manifest status {m.get('status')!r} "
                 f"!= {MF_STATUS_PRE!r}")
    if m.get("binary_id") != BINARY_ID:
        sys.exit("PRE-WRITE REFUSAL: mf-b2: manifest binary_id drifted")
    notes = m.get("notes", "")
    if MF_B2_PREFIX in notes:
        sys.exit("PRE-WRITE REFUSAL: mf-b2: manifest paragraph already present")
    if MF_B65_PREFIX not in notes or MF_B64_PREFIX not in notes:
        sys.exit("PRE-WRITE REFUSAL: mf-b2: manifest history paragraph missing")
    new_m = dict(m)
    new_m["status"] = MF_STATUS
    new_m["notes"] = notes + MF_B2_NOTE
    return new_m


def bump_snap_row(r36, snap_path, T):
    if r36[10] != "184" or (r36[13] or "").endswith(SNAP185_DESC) \
            or r36[11] != PREV_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: {SNAP_ROW} not at the v184 pre-state")
    r = r36[:]
    r[8] = str(os.path.getsize(snap_path))
    r[9] = hashlib.sha256(open(snap_path, "rb").read()).hexdigest()
    r[10] = "185"
    r[11] = T
    r[12] = SESSION
    r[13] = r[13] + SNAP185_DESC
    return r


def _go_env(idc=None):
    env = dict(os.environ, GOTOOLCHAIN="go1.21.5")
    if idc:
        env["QIHOO_IDC"] = idc
    return env


# ----------------------------- production -------------------------------------

def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"P10-B2 anchor {ANCHOR}")
    gv = subprocess.run(["go", "version"], capture_output=True, text=True,
                        env=_go_env())
    if "go1.21.5" not in (gv.stdout + gv.stderr):
        sys.exit(f"PRECONDITION REFUSAL: the go toolchain (GOTOOLCHAIN=go1.21.5) "
                 f"is not go1.21.5: {(gv.stdout + gv.stderr).strip()!r}")
    ar0 = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard ----
    hits = []
    if SELF_ART in byid:
        hits.append(f"artifact_registry: {SELF_ART} already present")
    if EXCERPT_ART in byid:
        hits.append(f"artifact_registry: {EXCERPT_ART} already present")
    if byid.get(SNAP_ROW) is not None and byid[SNAP_ROW][10] == "185":
        hits.append("artifact_registry: ART-P06-036 already at v185")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_B2_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: the P10-B2 paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_B2_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: the P10-B2 paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-20:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    if any(r and r[0] in ("VAL-P10-0001", "VAL-P10-0002") for r in _vr0[1:]):
        hits.append("validation_results: VAL-P10-0001/0002 row already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP185_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v185 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0 = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0, 16, "batch_tasks(guard)")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        hits.append("batch_tasks: P10-B2 row already present")
    _pt0 = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0, 15, "project_tasks(guard)")
    if any(r and r[0] == BATCH for r in _pt0[1:]):
        hits.append("project_tasks: P10-B2 row already present")
    if os.path.exists(f"{ROOT}/{EXCERPT_DIR}/{EXCERPT[0]}"):
        hits.append(f"excerpt file already present: {EXCERPT_DIR}/{EXCERPT[0]}")
    _ev0 = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(_ev0, 13, "evidence_registry(guard)")
    if any(r and r[0] == EV_ID for r in _ev0[1:]):
        hits.append("evidence_registry: EV-P10-001 row already present")
    _it0 = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(_it0, 17, "issue_tracker(guard)")
    _iby = {r[0]: r for r in _it0[1:]}
    _r57 = _iby.get(IT_TARGET)
    if _r57 is not None and ("【S-20261219-005" in (_r57[12] or "")
                             or _r57[15] == ANCHOR):
        hits.append(f"issue_tracker: {IT_TARGET} already annotated")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != MF_STATUS_PRE \
            or _ck0.get("current_phase") != MF_STATUS_PRE \
            or _ck0.get("current_batch_id") != "P09-B65" \
            or _ck0.get("current_module_id") != "MOD-011" \
            or _ck0.get("last_completed_task_id") != "P09-B65" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-B65 state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the B65 base")
    if _ck0.get("next_session_plan") != b12.CK_B65_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    _ckn = _ck0.get("notes", "")
    if CK_B2_PREFIX in _ckn or CK_B65_PREFIX not in _ckn \
            or CK_B64_PREFIX not in _ckn:
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted (2-hop chain)")
    if _ck0.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit("PRECONDITION REFUSAL: checkpoint open_issue_ids drifted "
                 "(want the unchanged 8-id list)")
    if _mf0.get("status") != MF_STATUS_PRE or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    _mfn = _mf0.get("notes", "")
    if MF_B2_PREFIX in _mfn or MF_B65_PREFIX not in _mfn \
            or MF_B64_PREFIX not in _mfn:
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted (2-hop chain)")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={(ar0[-1][0] if ar0 and ar0[-1] else None)!r})")
    for aid, rel, want_v in (b12.ZERO_TOUCH_FACES + b12.B60_ZT_FACES
                             + b12.B61_ZT_FACES + b12.B62_ZT_FACES
                             + b12.B63_ZT_FACES + b12.B64_ZT_FACES
                             + B65_ZT_FACES):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    if len(_vr0) - 1 != VR_ROWS_PRE or not _vr0 or not _vr0[-1] \
            or _vr0[-1][0] != "VAL-P09-0036":
        sys.exit("PRECONDITION REFUSAL: validation_results rows/tail drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(b12.SNAP184_FOLLOW) \
            or b11.SNAP183_FOLLOW not in _v2m[0][15]:
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v184 tail state")
    r036 = byid.get(SNAP_ROW)
    if r036 is None or r036[10] != "184" \
            or not (r036[13] or "").endswith(b12.SNAP184_DESC):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v184 pin")
    snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if snap0.get("rows_total") != SNAP_ROWS_PRE or snap0.get("result") != "PASS" \
            or snap0.get("executed_at") != r036[11] or r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_ev0) - 1 != EVREG_ROWS_PRE or not _ev0 or not _ev0[-1] \
            or _ev0[-1][0] != "EV-P09-007":
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: session_history rows/tail drifted")
    if len(_bt0) - 1 != BT_ROWS_PRE or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != "P09-B65" or _bt0[-1][10] != "COMPLETED":
        sys.exit("PRECONDITION REFUSAL: batch_tasks tail drifted")
    _pt_rows = len(_pt0) - 1
    if _pt_rows != PT_ROWS_PRE or not _pt0 or not _pt0[-1] \
            or _pt0[-1][0] != "P09-B65":
        sys.exit("PRECONDITION REFUSAL: project_tasks drifted")
    if len(_it0) - 1 != IT_ROWS or not _it0 or not _it0[-1] \
            or _it0[-1][0] != "ISSUE-P09-001" or _it0[-1][8] != "CLOSED":
        sys.exit("PRECONDITION REFUSAL: issue_tracker tail drifted")
    _ifail = []
    _it_face_b2(_it0, _ifail, post=False)
    if _ifail:
        sys.exit("PRECONDITION REFUSAL: issue_tracker drifted: " + "; ".join(_ifail))
    _fp0 = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(_fp0, 15, "function_progress(pre)")
    if sum(1 for x in _fp0[1:] if x[2] == "R06_IMPLEMENTED") != FP_R06:
        sys.exit("PRECONDITION REFUSAL: function_progress R06 count drifted")
    rfp0 = byid.get(FP_ROW_ART)
    if rfp0 is None or rfp0[10] != "92" \
            or rfp0[9] != common.sha256(f"{ROOT}/{FP}") \
            or rfp0[8] != str(os.path.getsize(f"{ROOT}/{FP}")):
        sys.exit("PRECONDITION REFUSAL: P02-002 not at the v92 reg==disk pin")
    _mt0 = common.read_csv(f"{ROOT}/{MT}")
    common.assert_cols(_mt0, 14, "module_tasks(pre)")
    _mm0 = common.read_csv(f"{ROOT}/{MM}")
    if len(_mt0) - 1 != MT_ROWS or any(x[9] != "COMPLETED" for x in _mt0[1:]) \
            or len(_mm0) - 1 != MM_ROWS or any(x[11] != "COMPLETED" for x in _mm0[1:]):
        sys.exit("PRECONDITION REFUSAL: MT/MM not at the all-COMPLETED state")
    _fm0 = common.read_csv(f"{ROOT}/{FM}")
    common.assert_cols(_fm0, 24, "function_master(pre)")
    _fpst = {x[0]: x[2] for x in _fp0[1:] if x}
    _biz = [r[0] for r in _fm0[1:] if r and r[9] == "PROJECT_BUSINESS"]
    if len(_biz) != FM_BUSINESS_TOTAL \
            or any(_fpst.get(f) != "R06_IMPLEMENTED" for f in _biz):
        sys.exit("PRECONDITION REFUSAL: the business denominator is not all-R06 at 700")
    _gm0_txt = open(f"{ROOT}/{GO_MOD}", encoding="utf-8").read()
    if any(ln not in _gm0_txt for ln in b9.GO_MOD_PINS):
        sys.exit("PRECONDITION REFUSAL: go.mod not at the B58 aligned pins")
    if len([x for x in open(f"{ROOT}/{GO_SUM}", encoding="utf-8").read().splitlines()
            if x]) != GO_SUM_LINES:
        sys.exit("PRECONDITION REFUSAL: go.sum not at 487 lines")
    _dep0 = common.read_csv(f"{ROOT}/{DEPCSV}")
    common.assert_cols(_dep0, 15, "dependency_master(pre)")
    from collections import Counter
    _ci = _dep0[0].index("binary_match_status")
    if dict(Counter(r[_ci] for r in _dep0[1:])) != DEP_DIST:
        sys.exit("PRECONDITION REFUSAL: dependency_master distribution drifted")
    _r47 = [r for r in _dep0[1:] if r[0] == DEP047_ID][0]
    if _r47[5] != "B" or _r47[6] != "PACKAGE_PREFIX_PRESENT" \
            or "P09-B59 勘误回撤" not in (_r47[14] or ""):
        sys.exit("PRECONDITION REFUSAL: DEP-047 not at the reverted row state")
    assert_source_pins(HARNESS_DIR)
    selfcheck_gate_checks()
    cargo_gate_checks()
    f = presnap_reconcile()
    if f:
        sys.exit("PRECONDITION REFUSAL: zero-touch presnap findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    import tempfile as _tf
    with _tf.NamedTemporaryFile(suffix=".json", delete=False) as _vh:
        _vjson = _vh.name
    try:
        g = subprocess.run([sys.executable, "-I",
                            f"{ROOT}/automation/validators/p06_validate_registry.py",
                            "--json-out", _vjson, "--executed-at", T],
                           capture_output=True, text=True)
        _vres = json.load(open(_vjson, encoding="utf-8"))
    finally:
        os.unlink(_vjson)
    _got_drift = {d.get("artifact_id") for d in (_vres.get("drift") or [])}
    if _got_drift != set() or _vres.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: pre-round bare validator drift is not "
                 f"the empty set (got {len(_got_drift)} drift ids "
                 f"{sorted(_got_drift)[:6]} / missing {_vres.get('missing')!r}) "
                 "— the disk plane must equal the B65 terminal byte-for-byte")
    for tree in (GOLEGO, APP):
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/{tree}"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean on {tree}: "
                     f"{r.stdout.strip()[:200]}")

    # ---- dry-run builders on the pre-state ----
    new_it_dry = build_it(_it0, T)
    if len(new_it_dry) - 1 != IT_ROWS:
        sys.exit(f"DRY-RUN FAIL: final IT rows {len(new_it_dry) - 1} != {IT_ROWS}")
    new_ev_dry = build_evreg(_ev0, T)
    if len(new_ev_dry) - 1 != EVREG_ROWS_FINAL:
        sys.exit(f"DRY-RUN FAIL: final EVREG rows {len(new_ev_dry) - 1} != {EVREG_ROWS_FINAL}")
    new_pt = build_pt(_pt0, T)
    new_bt = build_bt(_bt0)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr_dry = build_vr(_vr0, T)
    if len(new_vr_dry) - 1 != VR_ROWS_FINAL:
        sys.exit(f"DRY-RUN FAIL: final VR rows {len(new_vr_dry) - 1} != {VR_ROWS_FINAL}")
    import tempfile as _tf2
    with _tf2.TemporaryDirectory() as _tdry:
        _exd = os.path.join(_tdry, EXCERPT_DIR)
        os.makedirs(_exd)
        open(os.path.join(_exd, EXCERPT[0]), "wb").write(b"dr\n")
        _reg_dry = build_registry(ar0, T, blob_base=_tdry)
        if len(_reg_dry) - 1 != FINAL_ROWS:
            sys.exit(f"DRY-RUN FAIL: final rows {len(_reg_dry) - 1} != {FINAL_ROWS}")
    common.scan_new_files("production", [os.path.abspath(__file__)],
                          extra_exclude=tuple(P09_SHAPE_ALLOWLIST)
                          + (BINARY_ID.split(":", 1)[1],))
    common.scan_new_record_texts(
        CK_B2_NOTE, MF_B2_NOTE, SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES, SH_ROW_ARTS, CK_B2_NEXT_PLAN, SNAP185_FOLLOW, SNAP185_DESC,
        SELF_DESC, BT_NAME, BT_STRATEGY, BT_INPUTS, BT_OUTPUTS, BT_CRITERIA,
        BT_NOTE, PT_B2_DESC, PT_B2_CRITERIA, PT_B2_NOTE, EV_CLAIM, EV_LOC,
        EXCERPT_DESC, GEN_NOTE, EV_NOTES, IT_057_RES,
        VR_VAL_0001["tname"], VR_VAL_0001["tenv"], VR_VAL_0001["expect"],
        VR_VAL_0001["actual"], VR_VAL_0001["notes"],
        VR_VAL_0002["tname"], VR_VAL_0002["tenv"], VR_VAL_0002["expect"],
        VR_VAL_0002["actual"], VR_VAL_0002["notes"],
        *(B2_INTRO),
        *(x[1] + x[2] + x[4] for x in B2_ENTRIES))

    # ============ Transaction ============
    plane = [REG, SNAP, VR, SH, CK, MF, BT, PT, EVREG, IT, FP, MT, MM, FM,
             DEPCSV, P03REP, P03VAL,
             GO_MOD, GO_SUM,
             "automation/scripts/p09_b58_dep_matrix.py",
             "analysis/dependencies/dep_feature_matrix.json",
             "analysis/dependencies/dep_feature_matrix.md",
             "AGENTS.md",
             "automation/scripts/p07_register_common.py",
             "automation/scripts/p06_txn.py",
             "automation/validators/p06_validate_registry.py",
             "automation/scripts/p07_dirrect_r4e_register.py",
             "automation/scripts/p07_dirrect_r4f_register.py",
             "automation/scripts/p07_dirrect_r4g_register.py",
             "automation/scripts/p07_dirrect_r4h_register.py",
             "automation/scripts/p07_dirrect_r4i_register.py",
             "automation/scripts/p07_dirrect_r4j_register.py",
             "automation/scripts/p07_dirrect_r4k_register.py",
             "automation/scripts/p07_dirrect_r4l_register.py",
             "automation/scripts/p07_dirrect_r4m_register.py",
             "automation/scripts/p09_b1_register.py",
             "automation/scripts/p09_b2_register.py",
             "automation/scripts/p09_b3_register.py",
             "automation/scripts/p09_b4_register.py",
             "automation/scripts/p09_b5_register.py",
             "automation/scripts/p09_b6_register.py",
             "automation/scripts/p09_b7_register.py",
             "automation/scripts/p09_b8_register.py",
             "automation/scripts/p09_b9_register.py",
             "automation/scripts/p09_b10_register.py",
             "automation/scripts/p09_b11_register.py",
             "automation/scripts/p09_b12_register.py",
             SCRIPT_REL]
    plane += [rel for _, rel, _ in b12.ZERO_TOUCH_FACES + b12.B60_ZT_FACES
              + b12.B61_ZT_FACES + b12.B62_ZT_FACES + b12.B63_ZT_FACES
              + b12.B64_ZT_FACES + B65_ZT_FACES]
    plane = sorted(set(f"{ROOT}/{x}" for x in plane))
    states = common.save_states(plane)
    try:
        # ---- (a) the excerpt file ----
        os.makedirs(f"{ROOT}/{EXCERPT_DIR}", exist_ok=True)
        ex_p = f"{ROOT}/{EXCERPT_DIR}/{EXCERPT[0]}"
        ex_text = render_excerpts(HARNESS_DIR,
                                  "P10-B2 轮前独立验证批摘录（EV-P10-001；ART-P10-0002）",
                                  B2_INTRO, B2_ENTRIES)
        common.atomic_write(ex_p, ex_text.encode("utf-8"))
        if os.path.getsize(ex_p) == 0:
            sys.exit(f"FATAL: excerpt file empty: {EXCERPT[0]}")
        common.scan_new_files("excerpt-file", [ex_p],
                              extra_exclude=tuple(P09_SHAPE_ALLOWLIST)
                              + (BINARY_ID.split(":", 1)[1],))
        # ---- (b) EVREG ----
        _ev1 = common.read_csv(f"{ROOT}/{EVREG}")
        if common.rows_to_bytes(_ev1) != common.rows_to_bytes(_ev0):
            sys.exit("FATAL: ZERO-TOUCH violated: evidence_registry moved before step (b)")
        new_ev = build_evreg(_ev1, T)
        if len(new_ev) - 1 != EVREG_ROWS_FINAL:
            sys.exit(f"FATAL: evidence_registry rows {len(new_ev) - 1} != {EVREG_ROWS_FINAL}")
        common.atomic_write(f"{ROOT}/{EVREG}", common.rows_to_bytes(new_ev))
        common.assert_cols(common.read_csv(f"{ROOT}/{EVREG}"), 13, "evidence_registry(final)")
        # ---- (c) IT (the only data-plane row edit this round) ----
        _it1 = common.read_csv(f"{ROOT}/{IT}")
        if common.rows_to_bytes(_it1) != common.rows_to_bytes(_it0):
            sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker moved before step (c)")
        new_it = build_it(_it1, T)
        common.atomic_write(f"{ROOT}/{IT}", common.rows_to_bytes(new_it))
        common.assert_cols(common.read_csv(f"{ROOT}/{IT}"), 17, "issue_tracker(final)")
        # ---- (d) tracking planes ----
        new_vr = build_vr(_vr0, T)
        if len(new_vr) - 1 != VR_ROWS_FINAL:
            sys.exit(f"FATAL: validation_results rows {len(new_vr) - 1} != {VR_ROWS_FINAL}")
        common.atomic_write(f"{ROOT}/{VR}", common.rows_to_bytes(new_vr))
        _vr_f = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr_f[0]) != 16 or len(_vr_f) - 1 != VR_ROWS_FINAL:
            sys.exit("FATAL: validation_results(final): header/size drifted")
        common.atomic_write(f"{ROOT}/{CK}", common.dump_json_nl(new_ck))
        common.atomic_write(f"{ROOT}/{MF}", common.dump_json_nl(new_mf))
        common.atomic_write(f"{ROOT}/{SH}", common.rows_to_bytes(new_sh))
        _sh_f = common.read_csv(f"{ROOT}/{SH}")
        if len(_sh_f[0]) != 14 or len(_sh_f) - 1 != SH_ROWS_FINAL:
            sys.exit("FATAL: session_history(final): header/size drifted")
        common.atomic_write(f"{ROOT}/{BT}", common.rows_to_bytes(new_bt))
        common.assert_cols(common.read_csv(f"{ROOT}/{BT}"), 16, "batch_tasks(final)")
        common.atomic_write(f"{ROOT}/{PT}", common.rows_to_bytes(new_pt))
        common.assert_cols(common.read_csv(f"{ROOT}/{PT}"), 15, "project_tasks(final)")
        # ---- (e) registry ----
        new_ar = build_registry(ar0, T)
        if len(new_ar) - 1 != FINAL_ROWS:
            sys.exit(f"FATAL: final registry rows {len(new_ar) - 1} != {FINAL_ROWS}")
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")
        # ---- (f) snapshot regeneration + the 036 bump (bump BEFORE snapshot) ----
        proc = subprocess.run([sys.executable, "-I",
                               f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", f"{ROOT}/{SNAP}", "--executed-at", T],
                              check=False, capture_output=True, text=True)
        if proc.returncode != 0:
            try:
                _dbg = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
                _dbg_dump = json.dumps(_dbg.get("drift"), ensure_ascii=False)[:500]
            except Exception as _e:
                _dbg_dump = f"(snapshot unreadable: {_e})"
            sys.exit(f"FATAL: snapshot validator rc={proc.returncode}; "
                     f"drift={_dbg_dump}; stderr tail: {proc.stderr[-300:]}")
        snapshot_gate(proc.returncode, f"{ROOT}/{SNAP}", FINAL_ROWS, T)
        _idx36 = common.find_row(new_ar, 0, SNAP_ROW, "snap-036")
        new_ar[_idx36] = bump_snap_row(new_ar[_idx36], f"{ROOT}/{SNAP}", T)
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")
        # ---- 盘面重算 ----
        _arf = common.read_csv(f"{ROOT}/{REG}")
        _b = {x[0]: x for x in _arf[1:]}
        if _b[SELF_ART][9] != hashlib.sha256(open(os.path.abspath(__file__), "rb").read()).hexdigest() \
                or _b[SELF_ART][8] != str(os.path.getsize(os.path.abspath(__file__))):
            sys.exit("FATAL: the self row does not match the on-disk bytes")
        if _b[EXCERPT_ART][9] != common.sha256(ex_p) \
                or _b[EXCERPT_ART][8] != str(os.path.getsize(ex_p)):
            sys.exit("FATAL: the excerpt row does not match the on-disk bytes")
        if _b[SNAP_ROW][9] != common.sha256(f"{ROOT}/{SNAP}") \
                or _b[SNAP_ROW][8] != str(os.path.getsize(f"{ROOT}/{SNAP}")):
            sys.exit("FATAL: 036 does not pin the on-disk snapshot")
        for aid, rel, _ in (b12.ZERO_TOUCH_FACES + b12.B60_ZT_FACES + b12.B61_ZT_FACES
                            + b12.B62_ZT_FACES + b12.B63_ZT_FACES + b12.B64_ZT_FACES
                            + B65_ZT_FACES):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}"):
                sys.exit(f"FATAL: the zero-touch face {aid} drifted")
        # ---- zero-touch integrity ----
        common.assert_zero_touch(states, [f"{ROOT}/{x}" for x in
            ("AGENTS.md", FP, MT, MM, FM, DEPCSV, P03REP, P03VAL,
             GO_MOD, GO_SUM, "automation/scripts/p09_b58_dep_matrix.py",
             "analysis/dependencies/dep_feature_matrix.json",
             "analysis/dependencies/dep_feature_matrix.md",
             "automation/scripts/p07_register_common.py",
             "automation/scripts/p06_txn.py",
             "automation/validators/p06_validate_registry.py",
             "automation/scripts/p07_dirrect_r4e_register.py",
             "automation/scripts/p07_dirrect_r4f_register.py",
             "automation/scripts/p07_dirrect_r4g_register.py",
             "automation/scripts/p07_dirrect_r4h_register.py",
             "automation/scripts/p07_dirrect_r4i_register.py",
             "automation/scripts/p07_dirrect_r4j_register.py",
             "automation/scripts/p07_dirrect_r4k_register.py",
             "automation/scripts/p07_dirrect_r4l_register.py",
             "automation/scripts/p07_dirrect_r4m_register.py",
             "automation/scripts/p09_b1_register.py",
             "automation/scripts/p09_b2_register.py",
             "automation/scripts/p09_b3_register.py",
             "automation/scripts/p09_b4_register.py",
             "automation/scripts/p09_b5_register.py",
             "automation/scripts/p09_b6_register.py",
             "automation/scripts/p09_b7_register.py",
             "automation/scripts/p09_b8_register.py",
             "automation/scripts/p09_b9_register.py",
             "automation/scripts/p09_b10_register.py",
             "automation/scripts/p09_b11_register.py",
             "automation/scripts/p09_b12_register.py")]
            + [f"{ROOT}/{rel}" for _, rel, _ in b12.ZERO_TOUCH_FACES + b12.B60_ZT_FACES
               + b12.B61_ZT_FACES + b12.B62_ZT_FACES + b12.B63_ZT_FACES
               + b12.B64_ZT_FACES + B65_ZT_FACES])
        for rel in (VR, SH, CK, MF, BT, PT, REG, SNAP, IT, EVREG):
            if open(f"{ROOT}/{rel}", "rb").read() == states[f"{ROOT}/{rel}"]:
                sys.exit(f"FATAL: expected-change face byte-identical: {rel}")
        _it_now = common.read_csv(f"{ROOT}/{IT}")
        _itf = []
        _it_face_b2(_it_now, _itf, post=True)
        if _itf:
            sys.exit("FATAL: issue_tracker post-write check: " + "; ".join(_itf))
        for _a, _b2 in zip(_it0, _it_now):
            if _a[0] == IT_TARGET:
                if _b2[:8] != _a[:8] or _b2[9:12] != _a[9:12] \
                        or _b2[13:15] != _a[13:15] \
                        or _b2[8] != "OPEN" or _b2[12] != IT_057_RES \
                        or _b2[15] != T or _b2[16] != "":
                    sys.exit(f"FATAL: ZERO-TOUCH violated: IT {IT_TARGET} moved beyond "
                             "the 2-column coupling")
            elif _a != _b2:
                sys.exit(f"FATAL: ZERO-TOUCH violated: IT non-target row modified: {_a[0]}")
        if common.read_csv(f"{ROOT}/{FP}") != [r[:] for r in _fp0]:
            sys.exit("FATAL: ZERO-TOUCH violated: function_progress rows modified")
        if common.read_csv(f"{ROOT}/{MT}") != [r[:] for r in _mt0]:
            sys.exit("FATAL: ZERO-TOUCH violated: module_tasks rows modified")
        if common.read_csv(f"{ROOT}/{MM}") != [r[:] for r in _mm0]:
            sys.exit("FATAL: ZERO-TOUCH violated: module_master rows modified")
        if common.read_csv(f"{ROOT}/{BT}")[:BT_ROWS_PRE + 1] != [r[:] for r in _bt0]:
            sys.exit("FATAL: ZERO-TOUCH violated: batch_tasks pre-round rows modified")
        if common.read_csv(f"{ROOT}/{PT}")[:PT_ROWS_PRE + 1] != [r[:] for r in _pt0]:
            sys.exit("FATAL: ZERO-TOUCH violated: project_tasks pre-round rows modified")
        if not common.snapshot_prefix(states, f"{ROOT}/{SH}"):
            sys.exit("FATAL: ZERO-TOUCH violated: session_history pre-round rows modified")
        _vr_now = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr_now) != len(_vr0) + 2:
            sys.exit("FATAL: validation_results row count drifted")
        _i_v2e = common.find_row(_vr0, 0, "VAL-P06-002", "zt-vr")
        for _j, (_a, _b2) in enumerate(zip(_vr0, _vr_now)):
            if _j == _i_v2e:
                if _b2[:14] != _a[:14] or _b2[14] != T \
                        or _b2[15] != _a[15] + SNAP185_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v185 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        if _vr_now[-2][0] != "VAL-P10-0001" or _vr_now[-2][10] != "PASS" \
                or _vr_now[-2][14] != T \
                or _vr_now[-1][0] != "VAL-P10-0002" or _vr_now[-1][10] != "PASS" \
                or _vr_now[-1][14] != T:
            sys.exit("FATAL: ZERO-TOUCH violated: the VAL-P10-0001/0002 append rows moved")
        if open(f"{ROOT}/{CK}", "rb").read() != common.dump_json_nl(new_ck):
            sys.exit("FATAL: ZERO-TOUCH violated: checkpoint moved beyond the built state")
        if open(f"{ROOT}/{MF}", "rb").read() != common.dump_json_nl(new_mf):
            sys.exit("FATAL: ZERO-TOUCH violated: manifest moved beyond the built state")
        _ck_f = json.load(open(f"{ROOT}/{CK}", encoding="utf-8"))
        _it_open_now = [x[0] for x in _it_now[1:] if x[8] == "OPEN"]
        if sorted(_ck_f["open_issue_ids"]) != sorted(_it_open_now) \
                or len(_it_open_now) != 8:
            sys.exit("FATAL: checkpoint open_issue_ids != the issue_tracker OPEN set")
        f = presnap_reconcile()
        if f:
            sys.exit("FATAL: zero-touch presnap findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))

        # ---- POST-WRITE TERMINAL GATE: strictly sequential ----
        for path, args, marker in (
                (f"{ROOT}/automation/scripts/p07_register_common.py",
                 ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--verify",), "P10B1 VERIFY PASS")):
            v = subprocess.run([sys.executable, "-I", path] + list(args),
                               capture_output=True, text=True, timeout=3600)
            _vout = v.stdout + v.stderr
            if v.returncode != 0 or marker not in _vout:
                sys.exit(f"FATAL: terminal gate failed at {os.path.basename(path)} "
                         f"{' '.join(args)} (rc={v.returncode}); "
                         f"rolling back all files\n{_vout[-1200:]}")
        g = subprocess.run([sys.executable, "-I",
                            f"{ROOT}/automation/validators/p06_validate_registry.py"],
                           capture_output=True, text=True, timeout=3600)
        if g.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (bare validator rc="
                     f"{g.returncode}); rolling back all files\n"
                     f"gave: {g.stdout[-400:]}")
        for tree in (GOLEGO, APP):
            r = subprocess.run(["gofmt", "-l", f"{ROOT}/{tree}"],
                               capture_output=True, text=True)
            if r.returncode != 0 or r.stdout.strip():
                sys.exit(f"FATAL: terminal gate failed (gofmt -l not clean on "
                         f"{tree}); rolling back all files\n{r.stdout.strip()[:200]}")
        for _m in b12.REPO13_DIRS:
            t = subprocess.run(["go", "test", "-race", "-count=1",
                                f"./internal/web/repository/api_repo/{_m}/..."],
                               capture_output=True, text=True,
                               cwd=f"{ROOT}/{APP}", timeout=3600,
                               env=_go_env("prod"))
            _tout = t.stdout + t.stderr
            if t.returncode != 0 or "FAIL" in _tout or "DATA RACE" in _tout \
                    or "ok  " not in t.stdout:
                sys.exit(f"FATAL: terminal gate failed (repo13 -race {_m} "
                         f"rc={t.returncode}, VR row VAL-P10-0001); rolling back "
                         f"all files\n{_tout[-1200:]}")
        for _rn in range(1, 11):
            t = subprocess.run(["go", "test", "-race", "-count=1",
                                "./internal/router/middleware/"],
                               capture_output=True, text=True,
                               cwd=f"{ROOT}/{APP}", timeout=3600,
                               env=_go_env("prod"))
            _tout = t.stdout + t.stderr
            if t.returncode != 0 or "FAIL" in _tout or "DATA RACE" in _tout \
                    or "ok  " not in t.stdout:
                sys.exit(f"FATAL: terminal gate failed (middleware whole-package "
                         f"-race round {_rn}/10 rc={t.returncode}, VR row "
                         f"VAL-P10-0001); rolling back all files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1",
                            "./internal/router/middleware/"],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        if t.returncode != 0 or "FAIL" in _tout or "ok  " not in t.stdout:
            sys.exit(f"FATAL: terminal gate failed (middleware bare run "
                     f"rc={t.returncode}, VR row VAL-P10-0001); rolling back all "
                     f"files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1", "-p", "1", "./..."],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        _ok_n = len([ln for ln in _tout.splitlines() if ln.startswith("ok ")])
        if t.returncode != 0 or "FAIL" in _tout or _ok_n != 35:
            sys.exit(f"FATAL: terminal gate failed (app sweep rc={t.returncode}, "
                     f"ok={_ok_n} want 35, VR row VAL-P10-0001); rolling back all "
                     f"files\n{_tout[-1200:]}")
        sc = subprocess.run(["sh", "run_selfcheck.sh"], capture_output=True,
                            text=True, cwd=P10H, timeout=3600)
        _scout = sc.stdout + sc.stderr
        if sc.returncode != 0 or "SELF-CHECK: PASS" not in _scout \
                or "WARN: unshare" in _scout:
            sys.exit(f"FATAL: terminal gate failed (P10 harness self-check rc="
                     f"{sc.returncode}, VR row VAL-P10-0001); rolling back all "
                     f"files\n{_scout[-1200:]}")
    except BaseException:
        common.rollback(states)
        raise
    finally:
        os.chdir(os.path.abspath(os.path.dirname(__file__)))

    print("OK P10-B2 written with anchor " + T)
    print("  the P10 stage-3 first batch (dynamic verification + registration, "
          "phase switch P09->P10): the three C-class must-fail faces driven "
          "through the harness seams (search_result 10121/10122 both exits, "
          "llm_model 10144 both token branches, push constant nil/0 all four "
          "exits), the D-class routing both-branch mutual-exclusion proof (4 "
          "legacy keys + non-legacy + wrong-length probe, key-val 53B per "
          "request), and ISSUE-P06-057 closed-out at its P10 verification item "
          "(three-tier config injection; status stays OPEN, disposition left to "
          "the owner); the excerpt validation/run_logs/p10_b2_excerpts.md "
          "(ART-P10-0002, EV-P10-001) generated in-transaction from the 7 "
          "sha-pinned pre-round verification-batch sources; zero production "
          "face; IT only the 057 row's two coupled columns; ART-P10-0001 (this "
          "script) + ART-P10-0002 registered (REG 4266->4268); VR +VAL-P10-"
          "0001/0002 + VAL-P06-002 v185 follow; BT/PT +P10-B2, SH S-20261219-"
          "005, snapshot 036 v185 (4268 rows PASS 0 drift); the terminal gate "
          "ran common/script self-test + --verify + bare validator + dual-tree "
          "gofmt + 13 repository packages -race + middleware whole-package "
          "-race x10 + bare run + full-module sweep + the P10 harness self-"
          "check, sequentially INSIDE the envelope (no p03 re-run: the "
          "dependency plane is untouched)")


# ------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the P10-B2 terminal state "
                 f"(rows={len(ar) - 1}, tail={(ar[-1][0] if ar and ar[-1] else None)!r})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    if self_row is None or self_row[12] != SESSION or self_row[6] != SCRIPT_REL \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)) or self_row[10] != "1":
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} reg==disk state")
    ex_p = f"{ROOT}/{EXCERPT_DIR}/{EXCERPT[0]}"
    ex_row = byid.get(EXCERPT_ART)
    if ex_row is None or ex_row[6] != f"{EXCERPT_DIR}/{EXCERPT[0]}" \
            or ex_row[9] != common.sha256(ex_p) or ex_row[8] != str(os.path.getsize(ex_p)) \
            or ex_row[10] != "1" or ex_row[12] != SESSION \
            or (ex_row[15] or "") != EV_ID:
        sys.exit(f"VERIFY FAIL: {EXCERPT_ART} not at the v1 {SESSION} reg==disk state")
    assert_source_pins(HARNESS_DIR)
    ex_raw = open(ex_p, "rb").read().decode("utf-8")
    if ex_raw != render_excerpts(HARNESS_DIR,
                                 "P10-B2 轮前独立验证批摘录（EV-P10-001；ART-P10-0002）",
                                 B2_INTRO, B2_ENTRIES):
        sys.exit("VERIFY FAIL: the excerpt file does not equal its deterministic "
                 "render from the pinned sources")
    for aid, rel, want_v in (b12.ZERO_TOUCH_FACES + b12.B60_ZT_FACES
                             + b12.B61_ZT_FACES + b12.B62_ZT_FACES
                             + b12.B63_ZT_FACES + b12.B64_ZT_FACES + B65_ZT_FACES):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk state "
                     "(zero-touch)")
    rfp = byid.get(FP_ROW_ART)
    if rfp is None or rfp[10] != "92" or rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v92 pin")
    f = presnap_reconcile()
    if f:
        sys.exit("VERIFY FAIL: zero-touch presnap findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != "185" or not (r36[13] or "").endswith(SNAP185_DESC) \
            or r36[11] != ANCHOR:
        sys.exit("VERIFY FAIL: 036 not at v185")
    if r36[8] != str(os.path.getsize(snap_path)) \
            or r36[9] != common.sha256(snap_path):
        sys.exit("VERIFY FAIL: 036 does not pin the on-disk snapshot")
    snap = json.load(open(snap_path, encoding="utf-8"))
    if snap.get("rows_total") != FINAL_ROWS or snap.get("result") != "PASS" \
            or snap.get("drift") != [] or snap.get("missing") != [] \
            or snap.get("executed_at") != ANCHOR:
        sys.exit("VERIFY FAIL: snapshot state drifted")
    ck = json.load(open(f"{ROOT}/{CK}"))
    sh = common.read_csv(f"{ROOT}/{SH}")
    if len(sh[0]) != 14:
        sys.exit("VERIFY FAIL: session_history header drifted")
    if ck.get("last_session_id") != SESSION or not sh or not sh[-1] \
            or sh[-1][0] != SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("status") != MF_STATUS or ck.get("current_phase") != MF_STATUS \
            or ck.get("current_module_id") != "MOD-011" \
            or ck.get("current_batch_id") != BATCH \
            or ck.get("last_completed_task_id") != BATCH \
            or ck.get("next_session_plan") != CK_B2_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint phase/batch/module pointers drifted")
    if ck.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit(f"VERIFY FAIL: open_issue_ids not at the unchanged 8-id state "
                 f"({ck.get('open_issue_ids')})")
    if CK_B2_PREFIX not in ck.get("notes", "") \
            or CK_B65_PREFIX not in ck.get("notes", "") \
            or CK_B64_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    s_row = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s_row) != 1 or s_row[0][4] != BATCH or s_row[0][3] != "P10" \
            or s_row[0][8] != "0" or s_row[0][10] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS or mf.get("binary_id") != BINARY_ID \
            or MF_B2_PREFIX not in mf.get("notes", "") \
            or MF_B65_PREFIX not in mf.get("notes", "") \
            or MF_B64_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/P10-B2 paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    if len(vr) - 1 != VR_ROWS_FINAL or not vr or not vr[-1] \
            or vr[-1][0] != "VAL-P10-0002":
        sys.exit("VERIFY FAIL: validation_results rows/tail drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP185_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v185 follow state")
    for m in (b9.SNAP172_FOLLOW, b9.SNAP173_FOLLOW, b9.SNAP174_FOLLOW,
              b9.SNAP175_FOLLOW, b9.SNAP176_FOLLOW, b9.SNAP177_FOLLOW,
              b9.SNAP178_FOLLOW, b9.SNAP179_FOLLOW, b9.SNAP180_FOLLOW,
              b9.SNAP181_FOLLOW, b10.SNAP182_FOLLOW, b11.SNAP183_FOLLOW,
              b12.SNAP184_FOLLOW):
        if m not in _v2[0][15]:
            sys.exit("VERIFY FAIL: VAL-P06-002 snapshot-follow chain broken")
    r1 = [x for x in vr[1:] if x and x[0] == "VAL-P10-0001"]
    r2 = [x for x in vr[1:] if x and x[0] == "VAL-P10-0002"]
    if len(r1) != 1 or r1[0][10] != "PASS" or r1[0][14] != ANCHOR \
            or r1[0][3] != SELF_ART or r1[0][12] != EV_ID:
        sys.exit("VERIFY FAIL: the VAL-P10-0001 row missing/not-PASS/drifted")
    if len(r2) != 1 or r2[0][10] != "PASS" or r2[0][14] != ANCHOR \
            or r2[0][3] != SELF_ART:
        sys.exit("VERIFY FAIL: the VAL-P10-0002 row missing/not-PASS/drifted")
    ev = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_FINAL or not ev or not ev[-1] \
            or ev[-1][0] != EV_ID or ev[-1][3] != "RUN_LOG_EXCERPT" \
            or ev[-1][7] != EXCERPT_ART or ev[-1][11] != ANCHOR \
            or ev[-1][9] != "A" or ev[-1][10] != "VERIFIED":
        sys.exit("VERIFY FAIL: evidence_registry not at the 796-row EV-P10-001 state")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P09-001" or it[-1][8] != "CLOSED":
        sys.exit("VERIFY FAIL: issue_tracker tail not at the ISSUE-P09-001 CLOSED state")
    _ifail = []
    _it_face_b2(it, _ifail, post=True)
    if _ifail:
        sys.exit("VERIFY FAIL: issue_tracker drifted: " + "; ".join(_ifail))
    _it_open_now = [x[0] for x in it[1:] if x[8] == "OPEN"]
    if sorted(_it_open_now) != sorted(EXPECTED_OPEN):
        sys.exit(f"VERIFY FAIL: the IT OPEN set != the 8-id checkpoint list "
                 f"({len(_it_open_now)} open rows)")
    bt = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(bt, 16, "batch_tasks(verify)")
    if len(bt) - 1 != BT_ROWS_PRE + 1 or not bt or not bt[-1] \
            or bt[-1][0] != BATCH or bt[-1][10] != "COMPLETED":
        sys.exit("VERIFY FAIL: batch_tasks tail drifted")
    pt = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(pt, 15, "project_tasks(verify)")
    if len(pt) - 1 != PT_ROWS_PRE + 1 or not pt or not pt[-1] \
            or pt[-1][0] != BATCH or pt[-1][1] != "P10":
        sys.exit("VERIFY FAIL: project_tasks tail drifted")
    fp = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(fp, 15, "function_progress(verify)")
    if sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED") != FP_R06:
        sys.exit("VERIFY FAIL: R06 denominator drifted")
    mt = common.read_csv(f"{ROOT}/{MT}")
    common.assert_cols(mt, 14, "module_tasks(verify)")
    mm = common.read_csv(f"{ROOT}/{MM}")
    if len(mt) - 1 != MT_ROWS or any(x[9] != "COMPLETED" for x in mt[1:]) \
            or len(mm) - 1 != MM_ROWS or any(x[11] != "COMPLETED" for x in mm[1:]):
        sys.exit("VERIFY FAIL: MT/MM not all-COMPLETED")
    fm = common.read_csv(f"{ROOT}/{FM}")
    common.assert_cols(fm, 24, "function_master(verify)")
    _fpst = {x[0]: x[2] for x in fp[1:] if x}
    _biz = [r[0] for r in fm[1:] if r and r[9] == "PROJECT_BUSINESS"]
    if len(_biz) != FM_BUSINESS_TOTAL \
            or any(_fpst.get(f) != "R06_IMPLEMENTED" for f in _biz):
        sys.exit("VERIFY FAIL: the business denominator is not all-R06 at 700")
    gm = open(f"{ROOT}/{GO_MOD}", encoding="utf-8").read()
    if any(ln not in gm for ln in b9.GO_MOD_PINS):
        sys.exit("VERIFY FAIL: go.mod not at the B58 aligned pins")
    if len([x for x in open(f"{ROOT}/{GO_SUM}", encoding="utf-8").read().splitlines()
            if x]) != GO_SUM_LINES:
        sys.exit("VERIFY FAIL: go.sum not at 487 lines")
    dcr = common.read_csv(f"{ROOT}/{DEPCSV}")
    common.assert_cols(dcr, 15, "dependency_master(verify)")
    ci = dcr[0].index("binary_match_status")
    from collections import Counter
    dst = dict(Counter(r[ci] for r in dcr[1:]))
    if dst != DEP_DIST:
        sys.exit(f"VERIFY FAIL: dependency_master status distribution drifted: {dst}")
    _r47v = [r for r in dcr[1:] if r[0] == DEP047_ID][0]
    if _r47v[5] != "B" or _r47v[6] != "PACKAGE_PREFIX_PRESENT" \
            or "P09-B59 勘误回撤" not in (_r47v[14] or ""):
        sys.exit("VERIFY FAIL: DEP-047 not at the reverted row state")
    print("P10B1 VERIFY PASS: registry 4268 rows at the P10-B2 terminal state; "
          "ART-P10-0001 (this script) + ART-P10-0002 (the pre-round "
          "verification-batch excerpts) reg==disk and the excerpt equals its "
          "deterministic render from the 7 pinned sources; EV-P10-001 at the "
          "796-row registry state; IT only the 057 row carries the "
          "P10-verification-complete annotation (OPEN kept, 2-column coupling); "
          "VR VAL-P10-0001/0002 PASS + VAL-P06-002 v185 follow with the full "
          "v172..v185 chain; CK/MF pointers at P10-B2 with the phase/status at "
          "P10_IN_PROGRESS and 2-hop history intact; open_issue_ids 8 == the IT "
          "OPEN set; snapshot 036 v185 pins the on-disk PASS record (4268 rows "
          "0 drift); BT/PT +P10-B2, SH S-20261219-005; FP/MT/MM/FM/go.mod/"
          "go.sum/dep planes zero-touch")


# --------------------------------- self-test ----------------------------------

def run_self_test():
    _t = ANCHOR
    # render_excerpts: deterministic + drift refusal + fence refusal
    with tempfile_dir() as td:
        _sd = os.path.join(td, "src")
        os.makedirs(_sd)
        _k = sorted(SRC)[0]
        open(os.path.join(_sd, _k), "wb").write(b"probe log bytes\n")
        _ent = [("E1", "t", "p", ((_k, _k),), "")]
        _saved = dict(SRC)
        SRC.clear()
        SRC[_k] = (hashlib.sha256(b"probe log bytes\n").hexdigest(), 16)
        try:
            _r1 = render_excerpts(_sd, "T", ["m"], _ent)
            _r2 = render_excerpts(_sd, "T", ["m"], _ent)
            if _r1 != _r2:
                sys.exit("SELF-TEST FAIL: excerpt renderer not deterministic")
            open(os.path.join(_sd, _k), "wb").write(b"drifted bytes\n")
            try:
                render_excerpts(_sd, "T", ["m"], _ent)
                sys.exit("SELF-TEST FAIL: the drifted source accepted")
            except SystemExit as e:
                if "PRECONDITION REFUSAL" not in str(e):
                    raise
            open(os.path.join(_sd, _k), "wb").write(b"fence ```tick``` bytes\n")
            SRC[_k] = (hashlib.sha256(b"fence ```tick``` bytes\n").hexdigest(), 23)
            try:
                render_excerpts(_sd, "T", ["m"], _ent)
                sys.exit("SELF-TEST FAIL: the fence-unsafe source accepted")
            except SystemExit as e:
                if "fence-unsafe" not in str(e):
                    raise
        finally:
            SRC.clear()
            SRC.update(_saved)
    # cargo/selfcheck gate checks over the real pinned logs
    cargo_gate_checks()
    selfcheck_gate_checks()
    # IT 057 face: happy + post-face + spent refusals (synthetic)
    _h17 = ["h"] * 17
    _it = [_h17]
    _r57 = [IT_TARGET, "t", "ti", "d", "f", "m", "p", "s", "OPEN", "S-X",
            "", "ps", "", "a", "2026-11-30T08:17:08Z", IT_TARGET_UPDATED_PRE, ""]
    _it.append(_r57)
    for k in range(IT_ROWS - 1):
        _it.append([f"ISSUE-FILL{k:02d}", "OPEN"] + ["x"] * 15)
    _saved_digests = dict(IT_PRE_DIGESTS)
    _saved_open = list(EXPECTED_OPEN)
    EXPECTED_OPEN[:] = [IT_TARGET]   # synthetic OPEN set = the one target row
    _hd, _od, _kp, _tg, _ot = _it_pre_digests(_it)
    IT_PRE_DIGESTS["header"] = _hd
    IT_PRE_DIGESTS["other115"] = _od
    IT_PRE_DIGESTS["keep"] = _kp
    try:
        _fail = []
        _it_face_b2(_it, _fail, post=False)
        assert _fail == [], _fail
        _it2 = build_it(_it, _t)
        _fail = []
        _it_face_b2(_it2, _fail, post=True)
        assert _fail == [], _fail
        assert _it2[1][8] == "OPEN" and _it2[1][12] == IT_057_RES \
            and _it2[1][15] == _t and _it2[1][16] == ""
        try:
            build_it(_it2, _t)
            sys.exit("SELF-TEST FAIL: the spent IT row accepted")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
        _bad = [r[:] for r in _it]
        _bad[1][8] = "CLOSED"
        try:
            build_it(_bad, _t)
            sys.exit("SELF-TEST FAIL: the CLOSED pre-state accepted")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
        _bad = [r[:] for r in _it]
        _bad[1][4] = "drifted-func-id"
        try:
            build_it(_bad, _t)
            sys.exit("SELF-TEST FAIL: the drifted keep-digest accepted")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
    finally:
        IT_PRE_DIGESTS.clear()
        IT_PRE_DIGESTS.update(_saved_digests)
        EXPECTED_OPEN[:] = _saved_open
    # build_vr: follow + two appends + spent refusal (synthetic)
    _vr = [["h"] * 16] + [["VAL-P06-002"] + ["x"] * 15]
    _vr[1][14] = PREV_ANCHOR
    _vr[1][15] = "chain" + b12.SNAP184_FOLLOW
    _vr2 = build_vr(_vr, _t)
    assert len(_vr2) - 1 == 3
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(SNAP185_FOLLOW)
    assert _vr2[2][0] == "VAL-P10-0001" and _vr2[2][10] == "PASS"
    assert _vr2[3][0] == "VAL-P10-0002" and _vr2[3][10] == "PASS"
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: the spent VAL-P06-002 follow accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # build_sh/bt/pt row-count arithmetic (synthetic)
    _sh = [["h"] * 14] + [[PREV_SESSION] + ["x"] * 13]
    assert len(build_sh(_sh, _t)) - 1 == 2
    _bt = [["h"] * 16] + [["P09-B65"] + ["x"] * 15]
    assert len(build_bt(_bt)) - 1 == 2
    _pt = [["h"] * 15] + [["P09-B65"] + ["x"] * 14]
    assert len(build_pt(_pt, _t)) - 1 == 2
    # build_evreg arithmetic (synthetic)
    _ev = [["h"] * 13] + [["EV-P09-007"] + ["x"] * 12]
    assert len(build_evreg(_ev, _t)) - 1 == 2
    # build_ck: unchanged 8-id set + guards + phase flip (synthetic checkpoint)
    _ck = {"status": MF_STATUS_PRE, "last_session_id": PREV_SESSION,
           "current_batch_id": "P09-B65", "current_phase": MF_STATUS_PRE,
           "current_module_id": "MOD-011",
           "last_completed_task_id": "P09-B65", "last_checkpoint_time": PREV_ANCHOR,
           "notes": "lead" + CK_B64_PREFIX + "mid" + CK_B65_PREFIX,
           "open_issue_ids": EXPECTED_OPEN,
           "next_session_plan": b12.CK_B65_NEXT_PLAN}
    _ck2 = build_ck(_ck, _t)
    assert _ck2["open_issue_ids"] == EXPECTED_OPEN \
        and _ck2["last_session_id"] == SESSION \
        and _ck2["status"] == MF_STATUS and _ck2["current_phase"] == MF_STATUS \
        and _ck2["notes"].endswith(CK_B2_NOTE) \
        and _ck2["next_session_plan"] == CK_B2_NEXT_PLAN
    # build_mf: pre-status pin + phase flip + guards (synthetic manifest)
    _mf = {"status": MF_STATUS_PRE, "binary_id": BINARY_ID,
           "notes": "lead" + MF_B64_PREFIX + "m1" + MF_B65_PREFIX}
    _mf2 = build_mf(_mf, _t)
    assert _mf2["status"] == MF_STATUS and _mf2["notes"].endswith(MF_B2_NOTE)
    _mf_spent = {"status": MF_STATUS_PRE, "binary_id": BINARY_ID,
                 "notes": "lead" + MF_B64_PREFIX + "m1" + MF_B65_PREFIX + MF_B2_NOTE}
    try:
        build_mf(_mf_spent, _t)
        sys.exit("SELF-TEST FAIL: the spent mf paragraph accepted")
    except SystemExit as e:
        if "already present" not in str(e):
            raise
    _mfbad = {"status": "DRIFTED", "binary_id": BINARY_ID,
              "notes": "lead" + MF_B64_PREFIX + "m1" + MF_B65_PREFIX}
    try:
        build_mf(_mfbad, _t)
        sys.exit("SELF-TEST FAIL: the drifted mf status accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # bump_snap_row: happy + spent guards (synthetic row)
    import tempfile
    with tempfile.TemporaryDirectory() as td:
        _snap = os.path.join(td, "snap.json")
        open(_snap, "wb").write(b'{"rows_total": 4268, "result": "PASS"}')
        _r36 = ["ART-P06-036", "T", "B", "", "", "REG", SNAP, "JSON",
                "1650", "0" * 64, "184", PREV_ANCHOR, PREV_SESSION,
                "desc" + b12.SNAP184_DESC, "VERIFIED", ""]
        _r = bump_snap_row(_r36[:], _snap, _t)
        assert _r[10] == "185" and _r[11] == _t and _r[12] == SESSION \
            and _r[13].endswith(SNAP185_DESC)
        _r36_bad = _r36[:]; _r36_bad[10] = "185"
        try:
            bump_snap_row(_r36_bad, _snap, _t)
            sys.exit("SELF-TEST FAIL: the spent snap bump accepted")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
    # build_registry: two appends on a synthetic registry (placeholder blob)
    with tempfile.TemporaryDirectory() as td3:
        _exd = os.path.join(td3, EXCERPT_DIR)
        os.makedirs(_exd)
        open(os.path.join(_exd, EXCERPT[0]), "wb").write(b"dr\n")
        _ar = [["h"] * 16, [SNAP_ROW] + ["x"] * 15, [REG_TAIL_PREV] + ["x"] * 15]
        _ar2 = build_registry(_ar, _t, blob_base=td3)
        assert len(_ar2) - 1 == 4 and _ar2[-1][0] == SELF_ART \
            and _ar2[-2][0] == EXCERPT_ART and _ar2[-2][10] == "1" \
            and _ar2[-2][7] == "MARKDOWN" and _ar2[-2][15] == EV_ID \
            and _ar2[-1][10] == "1" and _ar2[-1][6] == SCRIPT_REL
    print("SELF-TEST PASS: excerpt renderer deterministic + drifted-source and "
          "fence-unsafe refusals; cargo/selfcheck gate checks over the real "
          "pinned logs; the IT 057 face happy+post and spent/CLOSED/drifted "
          "refusals (OPEN preserved post-round); build_vr follow+two appends "
          "and spent refusal; build_sh/bt/pt/evreg arithmetic; build_ck "
          "phase-flip guards; build_mf pre-status pin + deliberate phase flip + "
          "spent/drifted refusals; bump_snap_row v184->v185 happy+spent; "
          "build_registry excerpt+self two appends")
    return


def tempfile_dir():
    import tempfile
    return tempfile.TemporaryDirectory()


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
    run_production(T)


if __name__ == "__main__":
    main()
