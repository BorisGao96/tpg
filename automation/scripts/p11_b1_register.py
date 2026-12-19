#!/usr/bin/env python3
"""P11-B1 交付收尾登记轮（交付完整性门禁电池摘录件+交付结论文档+阶段开关
P10→P11；零生产面；import p07_register_common + 直系前继 p10_b6_register（B6）
在册常量；前继=B6，前前继=B5，2 跳口径；业主六条指令 2026-12-19）。

P11-B1 主体（业主指令②③④⑤⑥）：
  A. 交付完整性门禁电池 pre-round 十项实跑（p11b1_cargo.sh+p11b1_presnap，
     pre-round 字节面 8d451a8 零脏项）：双树 gofmt 0 行+双树 build rc=0
     （go-lego QIHOO_IDC=dev R4K 先例/app QIHOO_IDC=prod）+全树 vet 首跑恰
     2 处 copylocks（lumberjack.Logger 96B 含 sync.Mutex 按值传递——asm 对账
     0xd1c254 duffcopy 模板+0xd1c28f 按值传参+0xd1c298 CALL 0xade500
     （WithFileRotationPConfig 入口），原程序行为保真非重建缺陷，业主指令⑥
     不整改如实披露；两包外其余全树零输出）+13 仓库层包 -race 13/13+middleware
     整包 -race 十轮 0 race+裸跑 1 ok+internal 全树 52 包 0 FAIL（32 ok+20
     no-test）+app 全模块 sweep 35 ok 0 FAIL+P10 harness 自检 SELF-CHECK PASS
     （unshare OS 级无网，32 PASS/0 FAIL/出网护栏恒 0）。
  B. 摘录件 validation/run_logs/p11_b1_excerpts.md（ART-P11-0001 EVIDENCE，
     EV-P11-001，10 段 E1..E10）由登记脚本事务内从 10 个 p11b1_* 源文件确定性
     生成（逐文件 sha256+字节长前置钉扎；整文件逐字节原文引用；fence 守卫）。
  C. 交付结论文档 reports/p11_delivery_closure.md（不入 REG/EVREG，规划轮文档
     同口径）：交付物全景+8 OPEN issues 逐条+未验证面+风险接受+外审台账+
     最终交付条件判断=达到。
  D. 阶段开关：CK/MF status/current_phase P10_IN_PROGRESS→P11_IN_PROGRESS
     （B54 P07→P09、B2 P09→P10 先例同形）。
  E. 登记：REG 4279→4281（ART-P11-0001 摘录件+ART-P11-0002 自注册）；EVREG
     800→801（EV-P11-001）；VR +VAL-P11-0001（信封内终门）+VAL-P11-0002
     （交付完整性门禁电池 BEHAVIOR_TEST）+VAL-P06-002 executed_at 跟随 v190；
     快照 ART-P06-036 v189→v190（bump-before-snapshot）；BT/PT +P11-B1；SH
     +S-20261219-010；CK/MF 指针 P10-B6→P11-B1。
  零生产面：reconstruction/、go.mod/go.sum、IT/FP/MM/FM/MT/dep 平面零触碰；
  八 OPEN issue 状态不动；harness 仓外面零改动（门禁电池只读生产树）。

事务=一次性守卫+严格前置状态断言（含 zero-touch 面 reg==disk 全量前置对账+
presnap 74 文件逐文件对账+IT 全文件 sha 钉扎）+BaseException 字节回滚+零触碰
断言。终门（事务内顺序，登记平面从简门=B6 零生产面先例）：common --self-test→
本脚本 --self-test→--verify→裸验证器→双树 gofmt。go 测试电池未在信封内重跑
（零生产字节漂移由 presnap 74 文件逐文件对账+快照 4281 行 reg==disk 全表钉扎
承载；门禁电池 pre-round 实跑结果在册 VAL-P11-0002/EV-P11-001）。dep 平面零
改动，无 p03 实跑。严禁与 verify/self-test 并发。

Usage: p11_b1_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify
"""
import hashlib, json, os, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common
from p06_txn import snapshot_gate
import p09_b9_register as b9
import p09_b10_register as b10
import p09_b11_register as b11
import p09_b12_register as b12
import p10_b1_register as b2reg
import p10_b3_register as b3reg
import p10_b4_register as b4reg
import p10_b5_register as b5
import p10_b6_register as b6

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])

BATCH = "P11-B1"
TASK = "P11-B1"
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

SCRIPT_REL = "automation/scripts/p11_b1_register.py"
SELF_ART = "ART-P11-0002"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
EXCERPT_DIR = "validation/run_logs"
EXCERPT = ("p11_b1_excerpts.md", "ART-P11-0001", "EV-P11-001")
EXCERPT_ART = EXCERPT[1]
EV_ID = EXCERPT[2]
SESSION = "S-20261219-010"
ANCHOR = "2026-12-20T12:00:00Z"
PREV_SESSION = b6.SESSION            # p10_b6_register / P10-B6
PREV_ANCHOR = b6.ANCHOR              # 2026-12-20T08:00:00Z
MF_STATUS_PRE = b6.MF_STATUS         # P10_IN_PROGRESS
MF_STATUS = "P11_IN_PROGRESS"        # 阶段开关（B2 先例同形）
BINARY_ID = b2reg.BINARY_ID
EV_RELATED = EXCERPT_ART
CK_B1_PREFIX = " P11-B1（S-20261219-010）："
MF_B1_PREFIX = " P11 delivery closure batch (S-20261219-010, batch P11-B1):"
CK_B6_PREFIX = b6.CK_B6_PREFIX
CK_B5_PREFIX = b5.CK_B5_PREFIX
CK_B4_PREFIX = b4reg.CK_B4_PREFIX
MF_B6_PREFIX = b6.MF_B6_PREFIX
MF_B5_PREFIX = b5.MF_B5_PREFIX
MF_B4_PREFIX = b4reg.MF_B4_PREFIX

GOLEGO = b3reg.GOLEGO
APP = b3reg.APP
HARNESS_DIR = b3reg.HARNESS_DIR
PRESNAP = f"{HARNESS_DIR}/p11b1_presnap/target_files.sha"

REG_ROWS_PRE = 4279
REG_TAIL_PREV = "ART-P10-0013"
FINAL_ROWS = 4281
SH_ROWS_PRE = 231
SH_ROWS_FINAL = 232
VR_ROWS_PRE = 302
VR_ROWS_FINAL = 304
BT_ROWS_PRE = 70
PT_ROWS_PRE = 143
IT_ROWS = 116
IT_SHA = b6.IT_SHA
EVREG_ROWS_PRE = 800
EVREG_ROWS_FINAL = 801
FP_R06 = b5.FP_R06
FM_BUSINESS_TOTAL = b5.FM_BUSINESS_TOTAL
MM_ROWS = 40
MT_ROWS = 40
SNAP_ROWS_PRE = 4279
GO_SUM_LINES = 487
DEP_DIST = b9.DEP_DIST
DEP047_ID = "DEP-047"
EXPECTED_OPEN = b12.EXPECTED_OPEN   # 8 ids, unchanged this round (IT zero-touch)
P09_SHAPE_ALLOWLIST = b12.P09_SHAPE_ALLOWLIST

B6_ZT_FACES = (
    ("ART-P10-0009", "validation/run_logs/p10_b5_test_sources/p10harness/p10b5_test.go", "1"),
    ("ART-P10-0010", "validation/run_logs/p10_b5_test_sources/chat_service/p10b5_test.go", "1"),
    ("ART-P10-0011", "validation/run_logs/p10_b5_test_sources/p10harness/stubs.go", "1"),
    ("ART-P10-0012", "validation/run_logs/p10_b5_test_sources/run_selfcheck.sh", "1"),
    ("ART-P10-0013", "automation/scripts/p10_b6_register.py", "1"),
)
ZT_CHAIN = b6.ZT_CHAIN + B6_ZT_FACES

# --------------------- 摘录源日志身份锚（sha256 + 字节长，前置钉扎） ------------

SRC = {
    "p11b1_selfcheck.log": ("f560c67e6096e3da3b49bbf4ac330c42c9d19043169ae23f899a595c9366aef3", 29945),
    "p11b1_cargo_gofmt.log": ("b93e66a443517e3fa5ebef89e8ec067b5640abf28f5c2d959f115c16ffa9184d", 128),
    "p11b1_cargo_build.log": ("2343227c2c8ee550f826b3bbad3fb7407bb55ac44fc4e4f25cfd701a11be535d", 127),
    "p11b1_cargo_vet.log": ("7957eb70ed05707fa75e5fb2ad73c376bf655838e5dbb38067a35d5318a21437", 596),
    "p11b1_cargo_repo13.log": ("3b7c55452ba05a8f8b98b510e1ea3d428cf40870eb44955a6f1edabe20107b60", 2593),
    "p11b1_cargo_race.log": ("5c99cc023a9743f340457de3e6d9fa860a69f93c685d97997aaa2d0def8b04be", 791),
    "p11b1_cargo_bare.log": ("6a2b16255565d77f18b31eb013dfaa55b0afc176fe370611623c15deb5830bf9", 82),
    "p11b1_cargo_internal.log": ("998e40d2d3a1cb18f8c5fd709de26e9b6dbc1770e98d01aa9cb4d2077efdc6a1", 3653),
    "p11b1_cargo_sweep.log": ("93eb55c3a8d1a45e305fed6da59855368f4f35bfc39912a17bda36f5b56d607b", 3750),
    "p11b1_presnap/target_files.sha": ("e511893008132025e2adae39d66fa9f30d4d840aaedeb79f4eb5153de52c5438", 8107),
}

# ----------------------------- 本轮文本 ----------------------------------------

SNAP190_FOLLOW = "；executed_at 跟随 v190 快照（P11-B1 交付收尾登记轮）"
SNAP190_DESC = ("VAL-P06-002 验证记录（v190：P11-B1（S-20261219-010）=ART-P11-0001..0002 "
                "新行（p11_b1_excerpts.md 摘录件 EVIDENCE+本脚本自注册）+EV-P11-001 入 "
                "evidence_registry（800→801）+BT/PT +P11-B1+SH S-20261219-010+CK/MF 指针 "
                "P10-B6→P11-B1（阶段开关 status/current_phase P10_IN_PROGRESS→"
                "P11_IN_PROGRESS，B2 先例同形）+VR 新增 VAL-P11-0001..0002；零生产面、"
                "IT/FP/MM/FM/MT/dep 零触碰）后最终文件集重生成，行数=4281=提交树登记行数，"
                "与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 "
                "035 v3 描述与 ISSUE-P06-014")

SELF_DESC = ("P11-B1 交付收尾登记脚本（S-20261219-010）：交付完整性门禁电池 pre-round 十项"
    "实跑摘录件（ART-P11-0001+EV-P11-001，10 段 E1..E10 逐文件 sha256+字节长钉扎整文件引用）+"
    "交付结论文档 reports/p11_delivery_closure.md（不入 REG）+阶段开关 P10_IN_PROGRESS→"
    "P11_IN_PROGRESS（B2 先例同形）；import p07_register_common+import p10_b6_register 直系"
    "前继在册常量；ONE-SHOT 守卫+self-test+fresh-copy 复演先行+生产落盘+bump-before-snapshot+"
    "--verify+裸验证器+信封内终门（登记平面从简门=B6 零生产面先例）")

VR_VAL_0001 = dict(
    vid="VAL-P11-0001", vtype="UNIT_TEST", scope_type="ARTIFACT", scope_id="ART-P11-0002",
    tname="本轮信封内终门（run_production 实跑，登记平面从简门=B6 零生产面先例）",
    tenv="linux/python3 -I；真仓直跑实测（事务内终门顺序跑）",
    expect="common/本脚本 self-test rc=0+--verify PASS+裸验证器 PASS（4281 行 0 drift 0 "
           "missing 0 dup）+双树 gofmt -l 净",
    actual="P11 交付收尾登记轮（零生产面）：交付完整性门禁电池 pre-round 十项实测（E1..E10 "
           "摘录 ART-P11-0001，实跑结果在册 VAL-P11-0002）+摘录件+EV-P11-001+快照 v190+指针 "
           "P10-B6→P11-B1（阶段开关 P10_IN_PROGRESS→P11_IN_PROGRESS）+交付结论文档 "
           "reports/p11_delivery_closure.md 落档；登记平面终门全绿；go 测试电池未在信封内"
           "重跑（零生产字节漂移由 presnap 74 文件逐文件对账+快照 4281 行 reg==disk 全表钉扎"
           "承载）",
    ev="EV-P11-001", art="ART-P11-0002",
    notes="实测结果；真仓直跑；零生产面从简门（B6 先例）",
)

VR_VAL_0002 = dict(
    vid="VAL-P11-0002", vtype="BEHAVIOR_TEST", scope_type="ARTIFACT", scope_id="ART-P11-0001",
    tname="交付完整性门禁电池（P11-B1 轮前独立验证批，pre-round 字节面实跑）",
    tenv="linux/go1.21.5；真仓直跑实测（GOTOOLCHAIN=go1.21.5 注入全部 go 子进程；app 树 "
         "QIHOO_IDC=prod/go-lego 树 QIHOO_IDC=dev，VAL-P09-002 R4K 先例）",
    expect="双树 gofmt 0 行+go-lego build（dev）rc=0+app build（prod）rc=0+repo13 -race "
           "13/13 0 FAIL 0 DATA RACE+middleware 整包 -race 十轮 0 race+裸跑 1 ok+internal "
           "全树 0 FAIL+app 全模块 sweep 无 skip 恰 35 ok 0 FAIL+P10 harness 自检 "
           "SELF-CHECK PASS（unshare，32 PASS/0 FAIL/出网护栏恒 0）+全树 vet 如实记录",
    actual="十项全绿（vet 除外如实披露）：gofmt 0 行；build 2/2 rc=0；全树 vet 首跑恰 2 处 "
           "copylocks（go-lego pkg/logger/logger.go:86:34/87:7+app internal/pkg/log/log.go:"
           "193:40，同一形态=lumberjack.Logger 96B 含 sync.Mutex 按值传递）——asm 对账 "
           "0xd1c254 duffcopy 模板+0xd1c28f 按值传参+0xd1c298 CALL 0xade500（"
           "WithFileRotationPConfig 入口），原程序行为保真非重建缺陷，业主指令⑥不整改如实"
           "披露，两包外其余全树包零输出；repo13 13/13；-race 十轮 0 race；裸跑 1 ok；"
           "internal 52 包 0 FAIL（32 ok+20 no-test）；sweep 35 ok 0 FAIL；harness 自检 "
           "PASS（p10harness 31/31+chat_service 范围化 1/1，guards=28 egress_attempts=0）",
    ev="EV-P11-001", art="ART-P11-0001",
    notes="实测结果；真仓直跑；vet 命中为原程序行为保真披露（非门禁失败）",
)

CK_B1_NOTE = (" P11-B1（S-20261219-010）：P11 交付收尾轮（零生产面，业主六条指令 2026-12-19）。"
    "①交付完整性门禁电池 pre-round 十项实跑（双树 gofmt 0 行+build rc=0×2+全树 vet 恰 2 处 "
    "copylocks=asm 保真形态披露不整改（0xd1c28f→CALL 0xade500）+repo13 13/13+-race 十轮 0 "
    "race+internal 0 FAIL+sweep 35 ok 0 FAIL+harness 自检 PASS+§12 零命中）摘录 ART-P11-0001"
    "（10 段 E1..E10）+EV-P11-001。②交付结论文档 reports/p11_delivery_closure.md 落档（交付物"
    "全景+8 OPEN 逐条+未验证面+风险接受+外审台账+最终交付条件判断=达到；不入 REG）。③阶段开关 "
    "P10_IN_PROGRESS→P11_IN_PROGRESS（B2 P09→P10 先例同形）。④零生产面：reconstruction/、"
    "go.mod/go.sum、IT/FP/MM/FM/MT/dep 零触碰；八 OPEN 维持。⑤REG 4279→4281；EVREG 800→801；"
    "VR +VAL-P11-0001..0002+VAL-P06-002 v190 跟随；快照 036 v189→v190（4281 行 PASS 0 drift）；"
    "BT/PT +P11-B1；SH S-20261219-010；CK/MF 指针 P10-B6→P11-B1")

CK_B1_NEXT_PLAN = ("①外审复审回传台账跟踪（P09-B61 流程中/B65 待回传、P10-B2/B3/B4/B6 待回传；"
    "B62 有条件通过整改完、B63/B64 通过已折叠登记）；②OPEN issues（8：051/055/056/057/058/060/"
    "061/062）处置留业主（051/057/058 已带「P10 验证完成」注记）；③交付态维持：reports/"
    "p11_delivery_closure.md 为交付结论面（交付条件判断=达到），后续轮次仅响应外审整改或业主指令，"
    "不为等待外审重复执行已完成工作")

MF_B1_NOTE = (" P11 delivery closure batch (S-20261219-010, batch P11-B1): the final "
    "delivery-completeness gate battery ran on the pre-round byte plane (dual-tree gofmt "
    "clean + both builds rc=0 + the first full-tree vet pass with exactly 2 copylocks "
    "findings adjudicated as asm-faithful reproductions of the original program - the "
    "96B lumberjack.Logger lock-copy shape pinned at 0xd1c28f calling 0xade500 - "
    "disclosed, not remediated, per the owner's remediation directive + repo13 -race "
    "13/13 + middleware -race x10 clean + internal tree 0 FAIL + full sweep 35 ok 0 FAIL "
    "+ P10 harness self-check PASS under unshare OS-level no-net); reports/"
    "p11_delivery_closure.md lands the delivery inventory, the 8 OPEN issues, the "
    "unverified faces, the risk acceptances, the external-review ledger, and the final "
    "delivery-condition judgment = DELIVERY READY. Phase switch P10_IN_PROGRESS -> "
    "P11_IN_PROGRESS (B2 precedent). Zero production face; REG 4279->4281; EVREG "
    "800->801; VR +VAL-P11-0001..0002 + VAL-P06-002 v190 follow; snapshot 036 v189->v190 "
    "(4281 rows PASS 0 drift); BT/PT +P11-B1; SH S-20261219-010; CK/MF pointers "
    "P10-B6->P11-B1.")

SH_ROW_GOAL = "P11-B1 交付收尾轮（交付完整性门禁电池+交付结论文档+阶段开关 P10→P11）"
SH_ROW_WORK = ("p11_b1_register.py 生产（ART-P11-0002 自注册，摘录件 ART-P11-0001+EV-P11-001 "
    "入册，快照 v190@4281 行 0 drift，锚点 {T}，零生产面）；十项门禁电池 pre-round 实跑落盘 "
    "p11b1_*（gofmt/build×2/vet 2 处 copylocks 保真披露/repo13/-race×10/internal/sweep/"
    "harness 自检）；reports/p11_delivery_closure.md 交付结论面（全景+8 OPEN+未验证面+外审台账+"
    "交付条件判断=达到）；指针 P10-B6→P11-B1（阶段开关 P10_IN_PROGRESS→P11_IN_PROGRESS）；终门"
    "在信封内顺序跑（登记平面从简门=B6 先例）")
SH_ROW_ARTS = ("ART-P11-0002（本脚本 REGISTRATION_SCRIPT）；ART-P11-0001（p11_b1_excerpts.md "
    "EVIDENCE）；EV-P11-001（evidence_registry）；reports/p11_delivery_closure.md（不入 REG）")
SH_ROW_NOTES = ("零生产面（reconstruction/、go.mod/go.sum、IT/FP/MM/FM/MT/dep 零触碰，八 OPEN "
    "维持）；vet 2 处 copylocks=原程序行为保真（0xd1c254 duffcopy+0xd1c28f 传参+0xd1c298 CALL "
    "0xade500）非重建缺陷不整改如实披露；外审台账只汇总不重复执行；交付条件判断=达到（据 §5 三"
    "条件核对）")
BT_NAME = "P11 交付收尾批：交付完整性门禁电池+交付结论文档+阶段开关"
BT_STRATEGY = ("交付收尾登记轮：十项门禁电池 pre-round 实跑落摘录件（ART-P11-0001+EV-P11-001）+"
    "reports/p11_delivery_closure.md 交付结论面+阶段开关（CK/MF status/current_phase "
    "P10_IN_PROGRESS→P11_IN_PROGRESS，B2 先例同形）；零生产面；登记面 bump-before-snapshot")
BT_INPUTS = ("业主六条指令（2026-12-19）；reports/p10_stage_closure.md（P10 结论依据）；checkpoint"
    "/tracking 总账（REG 4279/EVREG 800/VR 302）；p11b1_* 门禁电池源日志（sha256 前置钉扎）；"
    "AGENTS.md §12 凭据纪律")
BT_OUTPUTS = ("validation/run_logs/p11_b1_excerpts.md(ART-P11-0001);EV-P11-001;ART-P11-0002;"
    "reports/p11_delivery_closure.md(不入 REG);快照 036 v190(4281 行);VR VAL-P11-0001..0002;"
    "BT/PT/SH/CK/MF 同步+阶段开关 P11_IN_PROGRESS")
BT_CRITERIA = ("十项门禁电池全绿（vet 2 处 copylocks 保真披露除外如实）；REG 4279→4281；EVREG "
    "800→801；快照 v190 4281 行 PASS 0 drift；阶段开关落 CK/MF；终门信封内全绿（从简门）；收口后 "
    "--verify+裸验证器+ONE-SHOT 双形态拒绝")
BT_NOTE = ("；P11 交付收尾批（S-20261219-010）：模块面无生产触碰，module=MOD-022 承前（B6 同"
    "口径注记）；交付条件判断=达到（reports/p11_delivery_closure.md §5）")
PT_B1_DESC = ("①交付完整性门禁电池十项实跑（pre-round 字节面，结果落摘录件）。②reports/"
    "p11_delivery_closure.md（全景+如实清单+外审台账+交付条件判断）。③阶段开关 P10→P11。④登记："
    "EV-P11-001+REG/快照/BT/PT/SH/CK/MF 同步。⑤零生产面；终门信封内从简门")
PT_B1_CRITERIA = ("十项门禁实测在册（VAL-P11-0002）；REG 4281 行；快照 v190 4281 行 PASS 0 "
    "drift；阶段开关落 CK/MF；终门全绿（从简门）")
PT_B1_NOTE = ("；P11 交付收尾批（S-20261219-010）：业主六条指令逐条落实（⑥ vet 命中定性保真"
    "不整改）；八 OPEN issue 状态不动处置留业主")

EV_CLAIM = ("P11-B1（S-20261219-010）交付完整性门禁电池——最终交付条件证据批（pre-round 字节面 "
    "8d451a8 零脏项实跑）：双树 gofmt 0 行+go-lego build（QIHOO_IDC=dev）rc=0+app build（"
    "QIHOO_IDC=prod）rc=0+全树 vet 首跑恰 2 处 copylocks（asm 保真形态披露：0xd1c254 duffcopy "
    "模板+0xd1c28f 按值传参+0xd1c298 CALL 0xade500=WithFileRotationPConfig 入口；业主指令⑥不"
    "整改；两包外全树零输出）+13 仓库层包 -race 13/13 0 DATA RACE+middleware 整包 -race 十轮 "
    "0 race+裸跑 1 ok+internal 全树 52 包 0 FAIL+app 全模块 sweep 无 skip 35 ok 0 FAIL+P10 "
    "harness 自检 SELF-CHECK PASS（unshare OS 级无网，32 PASS/0 FAIL，guards=28 "
    "egress_attempts=0）+presnap 74 文件零漂移对账清单；逐文件 sha256+字节长前置钉扎整文件摘录")
EV_LOC = ("/home/bas/tpg-harness/p11b1_selfcheck.log;/home/bas/tpg-harness/p11b1_cargo_gofmt.log;"
    "/home/bas/tpg-harness/p11b1_cargo_build.log;/home/bas/tpg-harness/p11b1_cargo_vet.log;"
    "/home/bas/tpg-harness/p11b1_cargo_repo13.log;/home/bas/tpg-harness/p11b1_cargo_race.log;"
    "/home/bas/tpg-harness/p11b1_cargo_bare.log;/home/bas/tpg-harness/p11b1_cargo_internal.log;"
    "/home/bas/tpg-harness/p11b1_cargo_sweep.log;/home/bas/tpg-harness/p11b1_presnap/target_files.sha")
EV_NOTES = ("源文件在仓库外 /home/bas/tpg-harness（p11b1_cargo.sh 门禁电池驱动+presnap 清单；"
    "电池只读生产树零改动，harness 仓外面零改动）；vet 检出为原程序行为保真（披露面非缺陷面）；"
    "摘录件=整文件逐字节原文引用（非摘抄）")

EXCERPT_DESC = ("P11-B1 轮前独立验证批摘录（EV-P11-001）：交付完整性门禁电池十项实测——P10 "
    "harness 自检（unshare 隔离 p10harness 31/31+chat_service 范围化 1/1+出网护栏恒 0）+双树 "
    "gofmt 0 行+双树 build rc=0（go-lego dev/app prod）+全树 vet（恰 2 处 copylocks=asm 保真"
    "形态披露，两包外零输出）+13 仓库层包 -race 13/13+middleware 整包 -race 十轮 0 race+裸跑 "
    "1 ok+internal 全树 0 FAIL+app 全模块 sweep 35 ok 0 FAIL+presnap 74 文件零漂移对账清单")

EXCERPT_INTRO = (
    "环境：GOTOOLCHAIN=go1.21.5 注入全部 go 子进程；app 树 QIHOO_IDC=prod、go-lego 树 "
    "QIHOO_IDC=dev（VAL-P09-002 R4K 先例）；pre-round 字节面 git head 8d451a8、工作区零脏项。",
    "门禁裁决：全树 go vet 首跑恰 2 处 copylocks（lumberjack.Logger 96B 含 sync.Mutex 按值"
    "传递）——asm 对账 0xd1c254 duffcopy 模板+0xd1c28f 按值传参+0xd1c298 CALL 0xade500"
    "（WithFileRotationPConfig 入口），原程序行为保真非重建缺陷；业主指令⑥（真实逆向错误才"
    "整改）不整改，如实披露；两包外其余全树包零输出。",
    "摘录形态：整文件逐字节原文引用；逐文件 sha256+字节长前置钉扎（SRC 表）；fence 守卫。",
)

EXCERPT_ENTRIES = (
    ("E1", "P10 harness 自检（unshare OS 级无网）",
     "SELF-CHECK PASS；p10harness 31/31+chat_service 范围化 1/1（32 PASS/0 FAIL）；prescan "
     "0 hits；拷贝钉扎 272 files OK；出网护栏 guards=28 egress_attempts=0",
     (("p11b1_selfcheck.log", "p11b1_selfcheck.log"),),
     "交付门第 9 项；run_selfcheck.sh 驱动（B5 形态第二段 chat_service -run ^TestP10B5 无 -race）"),
    ("E2", "双树 gofmt -l", "0 行 rc=0×2",
     (("p11b1_cargo_gofmt.log", "p11b1_cargo_gofmt.log"),),
     "交付门第 1 项"),
    ("E3", "最终构建 go build ./...", "go-lego（dev）rc=0+app（prod）rc=0",
     (("p11b1_cargo_build.log", "p11b1_cargo_build.log"),),
     "交付门第 2 项"),
    ("E4", "全树 go vet ./...（交付完整性首跑）", "恰 2 处 copylocks（asm 保真披露）；两包外零输出",
     (("p11b1_cargo_vet.log", "p11b1_cargo_vet.log"),),
     "交付门第 3 项；检出定性见摘录头注与 EV 注记，不整改"),
    ("E5", "13 仓库层包 -race 全覆盖", "13/13 rc=0，0 FAIL 0 DATA RACE",
     (("p11b1_cargo_repo13.log", "p11b1_cargo_repo13.log"),),
     "交付门第 4 项"),
    ("E6", "middleware 整包 -race 十轮", "10 ok 0 race 0 FAIL",
     (("p11b1_cargo_race.log", "p11b1_cargo_race.log"),),
     "交付门第 5 项"),
    ("E7", "middleware 裸跑", "1 ok",
     (("p11b1_cargo_bare.log", "p11b1_cargo_bare.log"),),
     "交付门第 6 项"),
    ("E8", "internal 全树 go test -p 1", "52 包 0 FAIL（32 ok+20 no-test）",
     (("p11b1_cargo_internal.log", "p11b1_cargo_internal.log"),),
     "交付门第 7 项"),
    ("E9", "app 全模块 sweep（无 skip）", "恰 35 ok 0 FAIL",
     (("p11b1_cargo_sweep.log", "p11b1_cargo_sweep.log"),),
     "交付门第 8 项"),
    ("E10", "presnap 74 文件零漂移对账清单", "pre-round 字节面钉扎（B6 轮 73 文件+p10_b6_register.py）",
     (("p11b1_presnap/target_files.sha", "p11b1_presnap/target_files.sha"),),
     "零生产字节漂移对账基准；登记脚本 presnap_reconcile 逐文件复算"),
)


# --------------------------- presnap / excerpt rendering -----------------------

def assert_source_pins(srcbase=None):
    base = srcbase or HARNESS_DIR
    for name, (sha, size) in SRC.items():
        path = f"{base}/{name}"
        try:
            raw = open(path, "rb").read()
        except OSError as e:
            sys.exit(f"PRECONDITION REFUSAL: source log missing: {path} ({e})")
        if hashlib.sha256(raw).hexdigest() != sha or len(raw) != size:
            sys.exit(f"PRECONDITION REFUSAL: source log drifted: {path} "
                     f"(want sha {sha[:16]}…/{size}B)")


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


# --------------------- 轮前独立验证批日志形态门（checked, not blind） ----------

def selfcheck_gate_checks():
    """The harness self-check log must demonstrably carry the claims before it
    is excerpted: prescan clean / manifest OK / unshare (not degraded) /
    32 PASS 0 FAIL with the 8 B2 + 6 B3 + 5 B4 + 3 B5-harness + 1 B5-chat tests
    present / egress aggregate 0 / two ok lines / SELF-CHECK: PASS."""
    raw = open(f"{HARNESS_DIR}/p11b1_selfcheck.log", encoding="utf-8").read()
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
    b3 = [l for l in p if l.startswith("--- PASS: TestP10B3")]
    b4 = [l for l in p if l.startswith("--- PASS: TestP10B4")]
    b5s = [l for l in p if l.startswith("--- PASS: TestP10B5_I058")]
    b5c = [l for l in p if l.startswith("--- PASS: TestP10B5_I051")]
    if (len(p), len(f), len(b2), len(b3), len(b4), len(b5s), len(b5c)) != \
            (32, 0, 8, 6, 5, 3, 1):
        sys.exit(f"PRECONDITION REFUSAL: selfcheck log shape wrong "
                 f"(PASS={len(p)} FAIL={len(f)} B2={len(b2)} B3={len(b3)} B4={len(b4)} "
                 f"B5h={len(b5s)} B5c={len(b5c)}, want 32/0/8/6/5/3/1)")
    oks = [l for l in lines if l.startswith("ok  \t")]
    if len(oks) != 2:
        sys.exit(f"PRECONDITION REFUSAL: selfcheck log ok-line count {len(oks)} != 2 "
                 "(p10harness + chat_service)")
    agg = [l for l in lines if "egress_attempts=0" in l]
    if not agg:
        sys.exit("PRECONDITION REFUSAL: selfcheck log lacks the egress aggregate line")


def cargo_gate_checks():
    """Shape gates over the p11b1 log set: gofmt/build/repo13/race/bare all
    green; vet carries EXACTLY the 2 disclosed copylocks findings (the log is
    the disclosure face — a different shape is a REFUSAL); internal 0 FAIL;
    sweep 35/0."""
    def _lines(name):
        return open(f"{HARNESS_DIR}/{name}", encoding="utf-8").read().splitlines()
    gfmt = _lines("p11b1_cargo_gofmt.log")
    g_rc = [l for l in gfmt if l == "rc=0"]
    g_go = [l for l in gfmt if l.endswith(".go")]
    if (len(g_rc), len(g_go)) != (2, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo gofmt log shape wrong "
                 f"(rc0={len(g_rc)} go-lines={len(g_go)}, want 2/0)")
    bld = _lines("p11b1_cargo_build.log")
    b_rc = [l for l in bld if l == "rc=0"]
    b_hd = [l for l in bld if l.startswith("=== cargo")]
    b_bad = [l for l in bld if "error" in l.lower() and not l.startswith("===")]
    if (len(b_rc), len(b_hd), len(b_bad)) != (2, 2, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo build log shape wrong "
                 f"(rc0={len(b_rc)} headers={len(b_hd)} bad={len(b_bad)}, want 2/2/0)")
    vet = _lines("p11b1_cargo_vet.log")
    v_rc1 = [l for l in vet if l == "rc=1"]
    v_rc0 = [l for l in vet if l == "rc=0"]
    v_find = [l for l in vet if "contains sync.Mutex" in l]
    v_hd = [l for l in vet if l.startswith("=== cargo")]
    if (len(v_rc1), len(v_rc0), len(v_find), len(v_hd)) != (2, 0, 3, 2):
        sys.exit(f"PRECONDITION REFUSAL: cargo vet log shape wrong "
                 f"(rc1={len(v_rc1)} rc0={len(v_rc0)} findings={len(v_find)} "
                 f"headers={len(v_hd)}, want 2/0/3/2)")
    for coord in ("pkg/logger/logger.go:86:34", "pkg/logger/logger.go:87:7",
                  "internal/pkg/log/log.go:193:40"):
        if not any(coord in l for l in v_find):
            sys.exit(f"PRECONDITION REFUSAL: vet disclosure missing {coord}")
    r13 = _lines("p11b1_cargo_repo13.log")
    m13 = [l for l in r13 if l.startswith("=== cargo repo13")]
    o13 = [l for l in r13 if l.startswith("ok ")]
    rc13 = [l for l in r13 if l == "rc=0"]
    bad13 = [l for l in r13 if "FAIL" in l or "DATA RACE" in l]
    if (len(m13), len(o13), len(rc13), len(bad13)) != (13, 13, 13, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo repo13 log shape wrong "
                 f"(pkgs={len(m13)} ok={len(o13)} rc0={len(rc13)} bad={len(bad13)}, "
                 f"want 13/13/13/0)")
    race = _lines("p11b1_cargo_race.log")
    oks = [l for l in race if l.startswith("ok ")]
    rcs = [l for l in race if l == "rc=0"]
    marks = [l for l in race if l.startswith("=== cargo -race round")]
    bad = [l for l in race if "FAIL" in l or "DATA RACE" in l]
    if (len(oks), len(rcs), len(marks), len(bad)) != (10, 10, 10, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo race log shape wrong "
                 f"(ok={len(oks)} rc0={len(rcs)} rounds={len(marks)} bad={len(bad)}, "
                 f"want 10/10/10/0)")
    bare = _lines("p11b1_cargo_bare.log")
    b_ok = [l for l in bare if l.startswith("ok ")]
    b2_rc = [l for l in bare if l == "rc=0"]
    b_bad = [l for l in bare if "FAIL" in l]
    if (len(b_ok), len(b2_rc), len(b_bad)) != (1, 1, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo bare log shape wrong "
                 f"(ok={len(b_ok)} rc0={len(b2_rc)} bad={len(b_bad)}, want 1/1/0)")
    internal = _lines("p11b1_cargo_internal.log")
    i_ok = [l for l in internal if l.startswith("ok ")]
    i_nt = [l for l in internal if "[no test files]" in l]
    i_rc = [l for l in internal if l == "rc=0"]
    i_bad = [l for l in internal if "FAIL" in l]
    if (len(i_ok), len(i_nt), len(i_rc), len(i_bad)) != (32, 20, 1, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo internal log shape wrong "
                 f"(ok={len(i_ok)} no-test={len(i_nt)} rc0={len(i_rc)} bad={len(i_bad)}, "
                 f"want 32/20/1/0)")
    sweep = _lines("p11b1_cargo_sweep.log")
    s_ok = [l for l in sweep if l.startswith("ok ")]
    s_rc = [l for l in sweep if l == "rc=0"]
    s_bad = [l for l in sweep if "FAIL" in l]
    if (len(s_ok), len(s_rc), len(s_bad)) != (35, 1, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo sweep log shape wrong "
                 f"(ok={len(s_ok)} rc0={len(s_rc)} bad={len(s_bad)}, want 35/1/0)")


# --------------------------- builders -----------------------------------------

def _face_ok(r, rel, want_v, bb):
    return (r is not None and r[6] == rel and r[10] == want_v
            and r[9] == hashlib.sha256(bb).hexdigest()
            and r[8] == str(len(bb)))


def build_registry(ar0, T, blob_base=None):
    """Appends the excerpt row (ART-P11-0001) then the self-row (ART-P11-0002)."""
    rows = ar0
    base = blob_base or ROOT
    ex_rel = f"{EXCERPT_DIR}/{EXCERPT[0]}"
    ex_blob = os.path.join(base, ex_rel)
    if blob_base is None and not os.path.exists(ex_blob):
        sys.exit(f"FATAL: excerpt blob missing at registry build time: {ex_rel}")
    rows = common.append_registry_row(rows, common.build_registry_row(
        EXCERPT_ART, TASK, BATCH, "EVIDENCE", ex_rel, ex_blob,
        EXCERPT_DESC, T, SESSION, related=EV_ID), "append-excerpt")
    rows[len(rows) - 1][7] = "MD"
    rows = common.append_registry_row(rows, common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P10-0013"), "append-self")
    return rows


def build_evreg(ev_rows, T):
    row = [EV_ID, "", "", "BEHAVIOR_TEST", "E3", HARNESS_DIR, EV_LOC,
           EV_RELATED, EV_CLAIM, "A", "VERIFIED", T, EV_NOTES]
    return common.append_row(ev_rows, row, "EV-P10-005", "append-ev")


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i = common.find_row(out, 0, "VAL-P06-002", "vr-follow")
    if out[i][14] != T:
        if out[i][14] != PREV_ANCHOR:
            sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 executed_at drifted")
        out[i][14] = T
    if SNAP190_FOLLOW in (out[i][15] or ""):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v190 marker already present")
    if not (out[i][15] or "").endswith(b6.SNAP189_FOLLOW):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 note tail drifted (want v189 follow)")
    out[i][15] = out[i][15] + SNAP190_FOLLOW
    for d, prev_vid in ((VR_VAL_0001, "VAL-P10-0009"), (VR_VAL_0002, "VAL-P11-0001")):
        row = [d["vid"], d["vtype"], d["scope_type"], d["scope_id"], d["tname"],
               d["tenv"], BINARY_ID, "-", d["expect"], d["actual"], "PASS", "-",
               d["ev"], d["art"], T, d["notes"]]
        out = common.append_row(out, row, prev_vid, f"append-{d['vid']}")
    return out


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-19", SH_ROW_GOAL, "P11", BATCH, "-",
           SH_ROW_WORK.replace("{T}", T), SH_ROW_ARTS, "0", "0", "0",
           "tracking/session/session_checkpoint.json", CK_B1_NEXT_PLAN,
           SH_ROW_NOTES]
    return common.append_row(sh_rows, row, PREV_SESSION, "append-sh")


def build_pt(pt_rows, T):
    row = [BATCH, "P11", BT_NAME, PT_B1_DESC, "P10-B6", "P1_HIGH", "COMPLETED",
           "AI", BATCH, BT_INPUTS, BT_OUTPUTS, PT_B1_CRITERIA, T, T, PT_B1_NOTE]
    return common.append_row(pt_rows, row, "P10-B6", "append-pt")


def build_bt(bt_rows):
    row = [BATCH, "MOD-022", BT_NAME, BT_STRATEGY, "", "0", "P1_HIGH", "P10-B6",
           "1", "1", "COMPLETED", SESSION, BT_INPUTS, BT_OUTPUTS, BT_CRITERIA,
           BT_NOTE]
    return common.append_row(bt_rows, row, "P10-B6", "append-bt")


def build_ck(c, T):
    new_c = common.checkpoint_update(
        c,
        {"status": MF_STATUS, "current_phase": MF_STATUS, "current_batch_id": BATCH,
         "last_session_id": SESSION, "last_completed_task_id": BATCH,
         "last_checkpoint_time": T, "next_session_plan": CK_B1_NEXT_PLAN},
        want={"status": MF_STATUS_PRE, "current_phase": MF_STATUS_PRE,
              "current_batch_id": "P10-B6", "current_module_id": "MOD-011",
              "last_completed_task_id": "P10-B6",
              "last_checkpoint_time": PREV_ANCHOR, "last_session_id": PREV_SESSION},
        notes_append=CK_B1_NOTE, notes_spent_marker=CK_B1_PREFIX,
        notes_guard_prefix=CK_B6_PREFIX, tag="ck-b1")
    if new_c["open_issue_ids"] != EXPECTED_OPEN:
        sys.exit("FATAL: checkpoint open_issue_ids post-state drifted (want the unchanged 8-id list)")
    if CK_B6_PREFIX not in new_c["notes"] or b5.CK_B5_PREFIX not in new_c["notes"]:
        sys.exit("FATAL: checkpoint 2-hop history broken in the built notes")
    return new_c


def build_mf(m, T):
    """The phase flip writes the status field deliberately (B54 P07->P09 and
    B2 P09->P10 precedent); the notes gain exactly one appended paragraph."""
    if m.get("status") != MF_STATUS_PRE:
        sys.exit(f"PRE-WRITE REFUSAL: mf-b1: manifest status {m.get('status')!r} "
                 f"!= {MF_STATUS_PRE!r}")
    if m.get("binary_id") != BINARY_ID:
        sys.exit("PRE-WRITE REFUSAL: mf-b1: manifest binary_id drifted")
    notes = m.get("notes", "")
    if MF_B1_PREFIX in notes:
        sys.exit("PRE-WRITE REFUSAL: mf-b1: manifest paragraph already present")
    if MF_B6_PREFIX not in notes or MF_B5_PREFIX not in notes \
            or MF_B4_PREFIX not in notes:
        sys.exit("PRE-WRITE REFUSAL: mf-b1: manifest history paragraph missing")
    new_m = dict(m)
    new_m["status"] = MF_STATUS
    new_m["notes"] = notes + MF_B1_NOTE
    return new_m


def bump_snap_row(r36, snap_path, T):
    if r36[10] != "189" or (r36[13] or "").endswith(SNAP190_DESC) \
            or r36[11] != PREV_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: {SNAP_ROW} not at the v189 pre-state")
    r = r36[:]
    r[8] = str(os.path.getsize(snap_path))
    r[9] = hashlib.sha256(open(snap_path, "rb").read()).hexdigest()
    r[10] = "190"
    r[11] = T
    r[12] = SESSION
    r[13] = r[13] + SNAP190_DESC
    return r


# ----------------------------- production -------------------------------------

def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"P11-B1 anchor {ANCHOR}")
    ar0 = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard ----
    hits = []
    if SELF_ART in byid:
        hits.append(f"artifact_registry: {SELF_ART} already present")
    if EXCERPT_ART in byid:
        hits.append(f"artifact_registry: {EXCERPT_ART} already present")
    if os.path.exists(f"{ROOT}/{EXCERPT_DIR}/{EXCERPT[0]}"):
        hits.append(f"excerpt file already present: {EXCERPT_DIR}/{EXCERPT[0]}")
    if byid.get(SNAP_ROW) is not None and byid[SNAP_ROW][10] == "190":
        hits.append("artifact_registry: ART-P06-036 already at v190")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_B1_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: the P11-B1 paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_B1_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: the P11-B1 paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-20:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    if any(r and r[0] == "VAL-P11-0001" for r in _vr0[1:]):
        hits.append("validation_results: VAL-P11-0001 row already present")
    if any(r and r[0] == "VAL-P11-0002" for r in _vr0[1:]):
        hits.append("validation_results: VAL-P11-0002 row already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP190_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v190 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0 = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0, 16, "batch_tasks(guard)")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        hits.append("batch_tasks: P11-B1 row already present")
    _pt0 = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0, 15, "project_tasks(guard)")
    if any(r and r[0] == BATCH for r in _pt0[1:]):
        hits.append("project_tasks: P11-B1 row already present")
    _ev0 = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(_ev0, 13, "evidence_registry(guard)")
    if any(r and r[0] == EV_ID for r in _ev0[1:]):
        hits.append("evidence_registry: EV-P11-001 row already present")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != MF_STATUS_PRE \
            or _ck0.get("current_phase") != MF_STATUS_PRE \
            or _ck0.get("current_batch_id") != "P10-B6" \
            or _ck0.get("current_module_id") != "MOD-011" \
            or _ck0.get("last_completed_task_id") != "P10-B6" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-B6 state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the B6 base")
    if _ck0.get("next_session_plan") != b6.CK_B6_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    _ckn = _ck0.get("notes", "")
    if CK_B1_PREFIX in _ckn or CK_B6_PREFIX not in _ckn \
            or b5.CK_B5_PREFIX not in _ckn:
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted (2-hop chain)")
    if _ck0.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit("PRECONDITION REFUSAL: checkpoint open_issue_ids drifted "
                 "(want the unchanged 8-id list)")
    if _mf0.get("status") != MF_STATUS_PRE or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    _mfn = _mf0.get("notes", "")
    if MF_B1_PREFIX in _mfn or MF_B6_PREFIX not in _mfn \
            or MF_B5_PREFIX not in _mfn:
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted (2-hop chain)")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={(ar0[-1][0] if ar0 and ar0[-1] else None)!r})")
    for aid, rel, want_v in ZT_CHAIN:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    if len(_vr0) - 1 != VR_ROWS_PRE or not _vr0 or not _vr0[-1] \
            or _vr0[-1][0] != "VAL-P10-0009":
        sys.exit("PRECONDITION REFUSAL: validation_results rows/tail drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(b6.SNAP189_FOLLOW) \
            or b5.SNAP188_FOLLOW not in _v2m[0][15]:
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v189 tail state")
    r036 = byid.get(SNAP_ROW)
    if r036 is None or r036[10] != "189" \
            or not (r036[13] or "").endswith(b6.SNAP189_DESC):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v189 pin")
    snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if snap0.get("rows_total") != SNAP_ROWS_PRE or snap0.get("result") != "PASS" \
            or snap0.get("executed_at") != r036[11] or r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_ev0) - 1 != EVREG_ROWS_PRE or not _ev0 or not _ev0[-1] \
            or _ev0[-1][0] != "EV-P10-005":
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: session_history rows/tail drifted")
    if len(_bt0) - 1 != BT_ROWS_PRE or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != "P10-B6" or _bt0[-1][10] != "COMPLETED":
        sys.exit("PRECONDITION REFUSAL: batch_tasks tail drifted")
    _pt_rows = len(_pt0) - 1
    if _pt_rows != PT_ROWS_PRE or not _pt0 or not _pt0[-1] \
            or _pt0[-1][0] != "P10-B6":
        sys.exit("PRECONDITION REFUSAL: project_tasks drifted")
    _it_sha = hashlib.sha256(open(f"{ROOT}/{IT}", "rb").read()).hexdigest()
    if _it_sha != IT_SHA:
        sys.exit(f"PRECONDITION REFUSAL: issue_tracker drifted "
                 f"({_it_sha[:12]} != {IT_SHA[:12]})")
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
    assert_source_pins()
    f = presnap_reconcile()
    if f:
        sys.exit("PRECONDITION REFUSAL: zero-touch presnap findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    selfcheck_gate_checks()
    cargo_gate_checks()
    with tempfile.NamedTemporaryFile(suffix=".json", delete=False) as _vh:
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
                 "— the disk plane must equal the B6 terminal byte-for-byte")
    for tree in (GOLEGO, APP):
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/{tree}"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean on {tree}: "
                     f"{r.stdout.strip()[:200]}")

    # ---- dry-run builders on the pre-state ----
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
    with tempfile.TemporaryDirectory() as _tdry:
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
        CK_B1_NOTE, MF_B1_NOTE, SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES, SH_ROW_ARTS, CK_B1_NEXT_PLAN, SNAP190_FOLLOW, SNAP190_DESC,
        SELF_DESC, BT_NAME, BT_STRATEGY, BT_INPUTS, BT_OUTPUTS, BT_CRITERIA,
        BT_NOTE, PT_B1_DESC, PT_B1_CRITERIA, PT_B1_NOTE, EV_CLAIM, EV_LOC,
        EV_NOTES, EXCERPT_DESC,
        VR_VAL_0001["tname"], VR_VAL_0001["tenv"], VR_VAL_0001["expect"],
        VR_VAL_0001["actual"], VR_VAL_0001["notes"],
        VR_VAL_0002["tname"], VR_VAL_0002["tenv"], VR_VAL_0002["expect"],
        VR_VAL_0002["actual"], VR_VAL_0002["notes"],
        *(x for x in EXCERPT_INTRO),
        *(x[1] + x[2] + x[4] for x in EXCERPT_ENTRIES))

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
             "automation/scripts/p10_b1_register.py",
             "automation/scripts/p10_b3_register.py",
             "automation/scripts/p10_b4_register.py",
             "automation/scripts/p10_b5_register.py",
             "automation/scripts/p10_b6_register.py",
             SCRIPT_REL]
    plane += [rel for _, rel, _ in ZT_CHAIN]
    plane = sorted(set(f"{ROOT}/{x}" for x in plane))
    states = common.save_states(plane)
    try:
        # ---- (a) the excerpt file ----
        os.makedirs(f"{ROOT}/{EXCERPT_DIR}", exist_ok=True)
        ex_p = f"{ROOT}/{EXCERPT_DIR}/{EXCERPT[0]}"
        ex_text = render_excerpts(HARNESS_DIR,
                                  "P11-B1 轮前独立验证批摘录（EV-P11-001；ART-P11-0001）",
                                  EXCERPT_INTRO, EXCERPT_ENTRIES)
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
        # ---- (c) tracking planes ----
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
        # ---- (d) registry ----
        new_ar = build_registry(ar0, T)
        if len(new_ar) - 1 != FINAL_ROWS:
            sys.exit(f"FATAL: final registry rows {len(new_ar) - 1} != {FINAL_ROWS}")
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")
        # ---- (e) snapshot regeneration + the 036 bump (bump BEFORE snapshot) ----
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
        ex_dst = f"{ROOT}/{EXCERPT_DIR}/{EXCERPT[0]}"
        if _b[EXCERPT_ART][9] != common.sha256(ex_dst) \
                or _b[EXCERPT_ART][8] != str(os.path.getsize(ex_dst)) \
                or _b[EXCERPT_ART][6] != f"{EXCERPT_DIR}/{EXCERPT[0]}":
            sys.exit("FATAL: the excerpt row does not match the on-disk bytes")
        if _b[SNAP_ROW][9] != common.sha256(f"{ROOT}/{SNAP}") \
                or _b[SNAP_ROW][8] != str(os.path.getsize(f"{ROOT}/{SNAP}")):
            sys.exit("FATAL: 036 does not pin the on-disk snapshot")
        for aid, rel, _ in ZT_CHAIN:
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}"):
                sys.exit(f"FATAL: the zero-touch face {aid} drifted")
        # ---- zero-touch integrity ----
        common.assert_zero_touch(states, [f"{ROOT}/{x}" for x in
            ("AGENTS.md", IT, FP, MT, MM, FM, DEPCSV, P03REP, P03VAL,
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
             "automation/scripts/p09_b12_register.py",
             "automation/scripts/p10_b1_register.py",
             "automation/scripts/p10_b3_register.py",
             "automation/scripts/p10_b4_register.py",
             "automation/scripts/p10_b5_register.py",
             "automation/scripts/p10_b6_register.py")]
            + [f"{ROOT}/{rel}" for _, rel, _ in ZT_CHAIN])
        for rel in (VR, SH, CK, MF, BT, PT, REG, SNAP, EVREG):
            if open(f"{ROOT}/{rel}", "rb").read() == states[f"{ROOT}/{rel}"]:
                sys.exit(f"FATAL: expected-change face byte-identical: {rel}")
        if open(f"{ROOT}/{IT}", "rb").read() != states[f"{ROOT}/{IT}"]:
            sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker modified")
        _vr_now = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr_now) != len(_vr0) + 2:
            sys.exit("FATAL: validation_results row count drifted")
        _i_v2e = common.find_row(_vr0, 0, "VAL-P06-002", "zt-vr")
        for _j, (_a, _b2) in enumerate(zip(_vr0, _vr_now)):
            if _j == _i_v2e:
                if _b2[:14] != _a[:14] or _b2[14] != T \
                        or _b2[15] != _a[15] + SNAP190_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v190 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        if _vr_now[-2][0] != "VAL-P11-0001" or _vr_now[-2][10] != "PASS" \
                or _vr_now[-2][14] != T:
            sys.exit("FATAL: ZERO-TOUCH violated: the VAL-P11-0001 append row moved")
        if _vr_now[-1][0] != "VAL-P11-0002" or _vr_now[-1][10] != "PASS" \
                or _vr_now[-1][14] != T:
            sys.exit("FATAL: ZERO-TOUCH violated: the VAL-P11-0002 append row moved")
        if open(f"{ROOT}/{CK}", "rb").read() != common.dump_json_nl(new_ck):
            sys.exit("FATAL: ZERO-TOUCH violated: checkpoint moved beyond the built state")
        if open(f"{ROOT}/{MF}", "rb").read() != common.dump_json_nl(new_mf):
            sys.exit("FATAL: ZERO-TOUCH violated: manifest moved beyond the built state")
        if common.read_csv(f"{ROOT}/{BT}")[:BT_ROWS_PRE + 1] != [r[:] for r in _bt0]:
            sys.exit("FATAL: ZERO-TOUCH violated: batch_tasks pre-round rows modified")
        if common.read_csv(f"{ROOT}/{PT}")[:PT_ROWS_PRE + 1] != [r[:] for r in _pt0]:
            sys.exit("FATAL: ZERO-TOUCH violated: project_tasks pre-round rows modified")
        if not common.snapshot_prefix(states, f"{ROOT}/{SH}"):
            sys.exit("FATAL: ZERO-TOUCH violated: session_history pre-round rows modified")
        f = presnap_reconcile()
        if f:
            sys.exit("FATAL: zero-touch presnap findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))

        # ---- POST-WRITE TERMINAL GATE: strictly sequential (登记平面从简门) ----
        for path, args, marker in (
                (f"{ROOT}/automation/scripts/p07_register_common.py",
                 ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--verify",), "P11B1 VERIFY PASS")):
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
    except BaseException:
        common.rollback(states)
        raise
    finally:
        os.chdir(os.path.abspath(os.path.dirname(__file__)))

    print("OK P11-B1 written with anchor " + T)
    print("  the P11 delivery closure round (zero production face): the "
          "delivery-completeness gate battery ran on the pre-round byte plane "
          "(dual-tree gofmt clean + both builds rc=0 + first full-tree vet pass "
          "with exactly 2 copylocks findings adjudicated as asm-faithful "
          "reproductions of the original program, disclosed not remediated + "
          "repo13 -race 13/13 + middleware -race x10 clean + internal tree 0 FAIL "
          "+ full sweep 35 ok 0 FAIL + P10 harness self-check PASS under unshare); "
          "reports/p11_delivery_closure.md lands the delivery inventory, the 8 "
          "OPEN issues, the unverified faces, the risk acceptances, the "
          "external-review ledger, and the delivery-condition judgment = READY; "
          "REG 4279->4281; EVREG 800->801; VR +VAL-P11-0001..0002 + VAL-P06-002 "
          "v190 follow; snapshot 036 v190 (4281 rows PASS 0 drift); BT/PT "
          "+P11-B1, SH S-20261219-010, CK/MF pointers P10-B6->P11-B1 with the "
          "phase switch P10_IN_PROGRESS->P11_IN_PROGRESS (B2 precedent); the "
          "terminal gate ran the common and script self-tests + --verify + the "
          "bare validator + dual-tree gofmt, sequentially INSIDE the envelope "
          "(the go test battery is not re-run: zero production byte drift is "
          "carried by the 74-file presnap reconciliation and the full-table "
          "snapshot pin)")


# ------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the P11-B1 terminal state "
                 f"(rows={len(ar) - 1}, tail={(ar[-1][0] if ar and ar[-1] else None)!r})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    if self_row is None or self_row[12] != SESSION or self_row[6] != SCRIPT_REL \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)) or self_row[10] != "1":
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} reg==disk state")
    ex_rel = f"{EXCERPT_DIR}/{EXCERPT[0]}"
    ex_row = byid.get(EXCERPT_ART)
    if ex_row is None or ex_row[6] != ex_rel \
            or ex_row[9] != common.sha256(f"{ROOT}/{ex_rel}") \
            or ex_row[8] != str(os.path.getsize(f"{ROOT}/{ex_rel}")) \
            or ex_row[10] != "1" or ex_row[12] != SESSION \
            or (ex_row[15] or "") != EV_ID:
        sys.exit(f"VERIFY FAIL: {EXCERPT_ART} not at the v1 {SESSION} reg==disk state")
    for aid, rel, want_v in ZT_CHAIN:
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
    if hashlib.sha256(open(f"{ROOT}/{IT}", "rb").read()).hexdigest() != IT_SHA:
        sys.exit("VERIFY FAIL: issue_tracker not at the zero-touch byte state")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != "190" or not (r36[13] or "").endswith(SNAP190_DESC) \
            or r36[11] != ANCHOR:
        sys.exit("VERIFY FAIL: 036 not at v190")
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
            or ck.get("next_session_plan") != CK_B1_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint phase/batch/module pointers drifted")
    if ck.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit(f"VERIFY FAIL: open_issue_ids not at the unchanged 8-id state "
                 f"({ck.get('open_issue_ids')})")
    if CK_B1_PREFIX not in ck.get("notes", "") \
            or CK_B6_PREFIX not in ck.get("notes", "") \
            or b5.CK_B5_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    s_row = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s_row) != 1 or s_row[0][4] != BATCH or s_row[0][3] != "P11" \
            or s_row[0][8] != "0" or s_row[0][10] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS or mf.get("binary_id") != BINARY_ID \
            or MF_B1_PREFIX not in mf.get("notes", "") \
            or MF_B6_PREFIX not in mf.get("notes", "") \
            or MF_B5_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/P11-B1 paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    if len(vr) - 1 != VR_ROWS_FINAL or not vr or not vr[-1] \
            or vr[-1][0] != "VAL-P11-0002":
        sys.exit("VERIFY FAIL: validation_results rows/tail drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP190_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v190 follow state")
    for m in (b9.SNAP172_FOLLOW, b9.SNAP173_FOLLOW, b9.SNAP174_FOLLOW,
              b9.SNAP175_FOLLOW, b9.SNAP176_FOLLOW, b9.SNAP177_FOLLOW,
              b9.SNAP178_FOLLOW, b9.SNAP179_FOLLOW, b9.SNAP180_FOLLOW,
              b9.SNAP181_FOLLOW, b10.SNAP182_FOLLOW, b11.SNAP183_FOLLOW,
              b12.SNAP184_FOLLOW, b2reg.SNAP185_FOLLOW, b3reg.SNAP186_FOLLOW,
              b4reg.SNAP187_FOLLOW, b5.SNAP188_FOLLOW, b6.SNAP189_FOLLOW):
        if m not in _v2[0][15]:
            sys.exit("VERIFY FAIL: VAL-P06-002 snapshot-follow chain broken")
    r1 = [x for x in vr[1:] if x and x[0] == "VAL-P11-0001"]
    r2 = [x for x in vr[1:] if x and x[0] == "VAL-P11-0002"]
    if len(r1) != 1 or r1[0][10] != "PASS" or r1[0][14] != ANCHOR \
            or r1[0][3] != SELF_ART or r1[0][12] != EV_ID:
        sys.exit("VERIFY FAIL: the VAL-P11-0001 row missing/not-PASS/drifted")
    if len(r2) != 1 or r2[0][10] != "PASS" or r2[0][14] != ANCHOR \
            or r2[0][3] != EXCERPT_ART or r2[0][12] != EV_ID \
            or r2[0][1] != "BEHAVIOR_TEST":
        sys.exit("VERIFY FAIL: the VAL-P11-0002 row missing/not-PASS/drifted")
    ev = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_FINAL or not ev or not ev[-1] \
            or ev[-1][0] != EV_ID or ev[-1][3] != "BEHAVIOR_TEST" \
            or ev[-1][7] != EV_RELATED or ev[-1][11] != ANCHOR \
            or ev[-1][9] != "A" or ev[-1][10] != "VERIFIED":
        sys.exit("VERIFY FAIL: evidence_registry not at the 801-row EV-P11-001 state")
    bt = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(bt, 16, "batch_tasks(verify)")
    if len(bt) - 1 != BT_ROWS_PRE + 1 or not bt or not bt[-1] \
            or bt[-1][0] != BATCH or bt[-1][10] != "COMPLETED":
        sys.exit("VERIFY FAIL: batch_tasks tail drifted")
    pt = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(pt, 15, "project_tasks(verify)")
    if len(pt) - 1 != PT_ROWS_PRE + 1 or not pt or not pt[-1] \
            or pt[-1][0] != BATCH or pt[-1][1] != "P11":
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
    print("P11B1 VERIFY PASS: registry 4281 rows at the P11-B1 terminal state; "
          "ART-P11-0002 (this script) + ART-P11-0001 (the delivery-gate battery "
          "excerpt) reg==disk; EV-P11-001 at the 801-row registry state; IT at "
          "the zero-touch byte state; VR VAL-P11-0001/0002 PASS + VAL-P06-002 "
          "v190 follow with the full v172..v190 chain; CK/MF pointers at P11-B1 "
          "with the phase switched to P11_IN_PROGRESS and 2-hop history intact; "
          "open_issue_ids 8 == the unchanged set; snapshot 036 v190 pins the "
          "on-disk PASS record (4281 rows 0 drift); BT/PT +P11-B1, SH "
          "S-20261219-010; FP/MT/MM/FM/go.mod/go.sum/dep planes zero-touch")


# --------------------------------- self-test ----------------------------------

def run_self_test():
    _t = ANCHOR
    # render_excerpts: deterministic + drift refusal (patched SRC/HARNESS_DIR)
    with tempfile.TemporaryDirectory() as td:
        _src = os.path.join(td, "logs")
        os.makedirs(_src)
        _k = sorted(SRC)[0]
        _pp = os.path.join(_src, _k)
        open(_pp, "wb").write(b"probe log bytes\n")
        _saved = dict(SRC)
        SRC.clear()
        SRC[_k] = (hashlib.sha256(b"probe log bytes\n").hexdigest(), 16)
        try:
            _e1 = render_excerpts(_src, "t", ["m"], [("E1", "ti", "pr",
                                                     ((_k, _k),), "n")])
            _e2 = render_excerpts(_src, "t", ["m"], [("E1", "ti", "pr",
                                                     ((_k, _k),), "n")])
            if _e1 != _e2 or "probe log bytes" not in _e1:
                sys.exit("SELF-TEST FAIL: excerpt renderer not deterministic")
            open(_pp, "wb").write(b"drifted bytes\n")
            try:
                render_excerpts(_src, "t", ["m"], [("E1", "ti", "pr",
                                                   ((_k, _k),), "n")])
                sys.exit("SELF-TEST FAIL: the drifted source accepted")
            except SystemExit as e:
                if "PRECONDITION REFUSAL" not in str(e):
                    raise
            open(_pp, "wb").write(b"has ``` fence\n")
            SRC[_k] = (hashlib.sha256(b"has ``` fence\n").hexdigest(), 14)
            try:
                render_excerpts(_src, "t", ["m"], [("E1", "ti", "pr",
                                                   ((_k, _k),), "n")])
                sys.exit("SELF-TEST FAIL: the fence-unsafe source accepted")
            except SystemExit as e:
                if "fence-unsafe" not in str(e):
                    raise
        finally:
            SRC.clear()
            SRC.update(_saved)
    # build_registry: excerpt+self two appends on a synthetic registry
    with tempfile.TemporaryDirectory() as td:
        _ed = os.path.join(td, EXCERPT_DIR)
        os.makedirs(_ed)
        open(os.path.join(_ed, EXCERPT[0]), "wb").write(b"dr\n")
        _ar = [["h"] * 16, [SNAP_ROW] + ["x"] * 15, [REG_TAIL_PREV] + ["x"] * 15]
        _ar2 = build_registry(_ar, _t, blob_base=td)
        assert len(_ar2) - 1 == 4 and _ar2[-1][0] == SELF_ART \
            and _ar2[-2][0] == EXCERPT_ART and _ar2[-2][10] == "1" \
            and _ar2[-2][7] == "MD" and _ar2[-2][15] == EV_ID \
            and _ar2[-1][6] == SCRIPT_REL
    # build_evreg arithmetic (synthetic)
    _ev = [["h"] * 13] + [["EV-P10-005"] + ["x"] * 12]
    _ev2 = build_evreg(_ev, _t)
    assert len(_ev2) - 1 == 2 and _ev2[-1][0] == EV_ID \
        and _ev2[-1][3] == "BEHAVIOR_TEST" and _ev2[-1][7] == EV_RELATED \
        and _ev2[-1][11] == _t and _ev2[-1][9] == "A" and _ev2[-1][10] == "VERIFIED"
    # build_vr: follow + two appends + spent refusal (synthetic)
    _vr = [["h"] * 16] + [["VAL-P06-002"] + ["x"] * 15]
    _vr[1][14] = PREV_ANCHOR
    _vr[1][15] = "chain" + b6.SNAP189_FOLLOW
    _vr.append(["VAL-P10-0009"] + ["x"] * 15)
    _vr2 = build_vr(_vr, _t)
    assert len(_vr2) - 1 == 4
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(SNAP190_FOLLOW)
    assert _vr2[3][0] == "VAL-P11-0001" and _vr2[3][10] == "PASS"
    assert _vr2[4][0] == "VAL-P11-0002" and _vr2[4][10] == "PASS"
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: the spent VAL-P06-002 follow accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # build_sh/bt/pt row-count arithmetic (synthetic)
    _sh = [["h"] * 14] + [[PREV_SESSION] + ["x"] * 13]
    assert len(build_sh(_sh, _t)) - 1 == 2
    _bt = [["h"] * 16] + [["P10-B6"] + ["x"] * 15]
    assert len(build_bt(_bt)) - 1 == 2
    _pt = [["h"] * 15] + [["P10-B6"] + ["x"] * 14]
    assert len(build_pt(_pt, _t)) - 1 == 2
    # build_ck: phase flip + unchanged 8-id set + guards (synthetic)
    _ck = {"status": MF_STATUS_PRE, "last_session_id": PREV_SESSION,
           "current_batch_id": "P10-B6", "current_phase": MF_STATUS_PRE,
           "current_module_id": "MOD-011",
           "last_completed_task_id": "P10-B6", "last_checkpoint_time": PREV_ANCHOR,
           "notes": "lead" + b5.CK_B5_PREFIX + "mid" + b4reg.CK_B4_PREFIX
                    + "m2" + CK_B6_PREFIX,
           "open_issue_ids": EXPECTED_OPEN,
           "next_session_plan": b6.CK_B6_NEXT_PLAN}
    _ck2 = build_ck(_ck, _t)
    assert _ck2["open_issue_ids"] == EXPECTED_OPEN \
        and _ck2["last_session_id"] == SESSION \
        and _ck2["status"] == MF_STATUS and _ck2["current_phase"] == MF_STATUS \
        and _ck2["notes"].endswith(CK_B1_NOTE) \
        and _ck2["next_session_plan"] == CK_B1_NEXT_PLAN
    # build_mf: pre-status pin + phase flip + guards (synthetic manifest)
    _mf = {"status": MF_STATUS_PRE, "binary_id": BINARY_ID,
           "notes": "lead" + MF_B4_PREFIX + "m1" + MF_B5_PREFIX + "m3" + MF_B6_PREFIX}
    _mf2 = build_mf(_mf, _t)
    assert _mf2["status"] == MF_STATUS and _mf2["notes"].endswith(MF_B1_NOTE)
    _mf_spent = {"status": MF_STATUS_PRE, "binary_id": BINARY_ID,
                 "notes": "lead" + MF_B4_PREFIX + "m1" + MF_B5_PREFIX
                          + "m3" + MF_B6_PREFIX + MF_B1_NOTE}
    try:
        build_mf(_mf_spent, _t)
        sys.exit("SELF-TEST FAIL: the spent mf paragraph accepted")
    except SystemExit as e:
        if "already present" not in str(e):
            raise
    _mfbad = {"status": "DRIFTED", "binary_id": BINARY_ID,
              "notes": "lead" + MF_B4_PREFIX + "m1" + MF_B5_PREFIX + "m3" + MF_B6_PREFIX}
    try:
        build_mf(_mfbad, _t)
        sys.exit("SELF-TEST FAIL: the drifted mf status accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # bump_snap_row: happy + spent guards (synthetic row)
    with tempfile.TemporaryDirectory() as td:
        _snap = os.path.join(td, "snap.json")
        open(_snap, "wb").write(b'{"rows_total": 4281, "result": "PASS"}')
        _r36 = ["ART-P06-036", "T", "B", "", "", "REG", SNAP, "JSON",
                "1650", "0" * 64, "189", PREV_ANCHOR, PREV_SESSION,
                "desc" + b6.SNAP189_DESC, "VERIFIED", ""]
        _r = bump_snap_row(_r36[:], _snap, _t)
        assert _r[10] == "190" and _r[11] == _t and _r[12] == SESSION \
            and _r[13].endswith(SNAP190_DESC)
        _r36_bad = _r36[:]; _r36_bad[10] = "190"
        try:
            bump_snap_row(_r36_bad, _snap, _t)
            sys.exit("SELF-TEST FAIL: the spent snap bump accepted")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
    print("SELF-TEST PASS: excerpt renderer deterministic + drifted-source and "
          "fence-unsafe refusals; build_registry excerpt+self two appends with "
          "format pins; build_evreg row shape; build_vr follow+two appends and "
          "spent refusal; build_sh/bt/pt arithmetic; build_ck phase-flip "
          "pointer-move guards with the unchanged 8-id set; build_mf pre-status "
          "pin + deliberate phase flip + spent/drifted refusals; bump_snap_row "
          "v189->v190 happy+spent")
    return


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
