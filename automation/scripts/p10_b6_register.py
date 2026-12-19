#!/usr/bin/env python3
"""P10-B6 外审 P2/P3 最小整改登记轮（051/058 harness 测试源码入库+锚点惯例一行注记；
零生产面；import p07_register_common + 直系前继 p10_b5_register（B5）在册常量；
前继=B5，前前继=B4，2 跳口径；业主最小化执行指令 2026-12-19）。

B5 外审结论（有条件通过，业主带回）：P2×2=①051/058 动态验证的 4 个仓外 harness 测试
源码未随仓提交（仅 sha256+运行摘录），外审无法直接复现测试断言；②VAL-P10-0008 声称
覆盖 051/058 但测试源码不在仓，证据可追溯性不足。P3×1=登记锚点早于提交时间（属批次
锚点序列惯例，需在登记中明示）。本批最小整改：
  A. 4 个 harness 测试源码以完整可审查副本入库 validation/run_logs/p10_b5_test_sources/
     （p10harness/p10b5_test.go=058 三测试 + chat_service/p10b5_test.go=051 一测试 +
     p10harness/stubs.go[桩面，B5 增量=SensitiveUniStub 根路由扩面+serve 复位] +
     run_selfcheck.sh[驱动面，B5 增量=chat_service 范围化驱动段]；逐文件 sha256+字节长
     前置钉扎；副本=登记脚本事务内从 harness 现场逐字节复制生成；源钉扎+reg==disk+
     verify 逐字节对账三证与 harness 运行时字节面一致；ART-P10-0009..0012 EVIDENCE+
     EV-P10-005 入册）。
  B. 锚点惯例一行注记（P3 回应）：登记锚点=登记事务逻辑时钟，自 B57 起逐登记会话固定
     +4h 前瞻锚定，与 git 提交墙上时间解耦——落 CK/MF/SH/EV 注记（一处措辞，不展开）。
  C. 登记：REG 4274→4279（4 EVIDENCE+ART-P10-0013 自注册）；EVREG 799→800；VR
     +VAL-P10-0009（本轮信封内从简终门）+VAL-P06-002 executed_at 跟随 v189；快照
     ART-P06-036 v188→v189（bump-before-snapshot）；BT/PT +P10-B6；SH
     +S-20261219-009；CK/MF 指针 P10-B5→P10-B6（status 维持 P10_IN_PROGRESS 无阶段
     开关）。
  零生产面：reconstruction/、go.mod/go.sum、IT/FP/MM/FM/MT/dep 平面零触碰；八 OPEN
  issue 状态不动；harness 仓外面零改动（两测试文件 sha256 与 B5 EV-P10-004 钉扎值相同）。

事务=一次性守卫+严格前置状态断言（含 zero-touch 面 reg==disk 全量前置对账+presnap 73
文件逐文件对账+IT 全文件 sha 钉扎）+BaseException 字节回滚+零触碰断言。终门（事务内
顺序，登记平面从简门=业主指令）：common --self-test→本脚本 --self-test→--verify→
裸验证器→双树 gofmt。go 测试电池未重跑（零生产字节漂移由 presnap 对账+快照全表钉扎
承载；B5 同生产字节面结果在册 EV-P10-004/VAL-P10-0007）。dep 平面零改动，无 p03 实跑。
严禁与 verify/self-test 并发。

Usage: p10_b6_register.py <ANCHOR_ISO8601Z> [--root DIR]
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

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])

BATCH = "P10-B6"
TASK = "P10-B6"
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

SCRIPT_REL = "automation/scripts/p10_b6_register.py"
SELF_ART = "ART-P10-0013"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
SRC_DIR = "validation/run_logs/p10_b5_test_sources"
SESSION = "S-20261219-009"
ANCHOR = "2026-12-20T08:00:00Z"
PREV_SESSION = b5.SESSION            # p10_b5_register / P10-B5
PREV_ANCHOR = b5.ANCHOR              # 2026-12-20T04:00:00Z
MF_STATUS = "P10_IN_PROGRESS"        # 无阶段开关：status 前后同态
BINARY_ID = b2reg.BINARY_ID
EV_ID = "EV-P10-005"
EV_RELATED = "ART-P10-0009;ART-P10-0010;ART-P10-0011;ART-P10-0012"
CK_B6_PREFIX = " P10-B6（S-20261219-009）："
MF_B6_PREFIX = " P10-B6 review-remediation batch (S-20261219-009, batch P10-B6):"
CK_B5_PREFIX = b5.CK_B5_PREFIX
CK_B4_PREFIX = b4reg.CK_B4_PREFIX
CK_B3_PREFIX = b3reg.CK_B3_PREFIX
MF_B5_PREFIX = b5.MF_B5_PREFIX
MF_B4_PREFIX = b4reg.MF_B4_PREFIX
MF_B3_PREFIX = b3reg.MF_B3_PREFIX

GOLEGO = b3reg.GOLEGO
APP = b3reg.APP
HARNESS_DIR = b3reg.HARNESS_DIR
P10H = b5.P10H
PRESNAP = f"{HARNESS_DIR}/p10b6_presnap/target_files.sha"

REG_ROWS_PRE = 4274
REG_TAIL_PREV = "ART-P10-0008"
FINAL_ROWS = 4279
SH_ROWS_PRE = 230
SH_ROWS_FINAL = 231
VR_ROWS_PRE = 301
VR_ROWS_FINAL = 302
BT_ROWS_PRE = 69
PT_ROWS_PRE = 142
IT_ROWS = 116
IT_SHA = "3c78b69a0e8ecc8092c4812e7b105945bb6f57c0bc4a3035d311869582c80c7b"
EVREG_ROWS_PRE = 799
EVREG_ROWS_FINAL = 800
FP_R06 = b5.FP_R06
FM_BUSINESS_TOTAL = b5.FM_BUSINESS_TOTAL
MM_ROWS = 40
MT_ROWS = 40
SNAP_ROWS_PRE = 4274
GO_SUM_LINES = 487
DEP_DIST = b9.DEP_DIST
DEP047_ID = "DEP-047"
EXPECTED_OPEN = b12.EXPECTED_OPEN   # 8 ids, unchanged this round (IT zero-touch)
P09_SHAPE_ALLOWLIST = b12.P09_SHAPE_ALLOWLIST

B5_ZT_FACES = (
    ("ART-P10-0007", "validation/run_logs/p10_b5_excerpts.md", "1"),
    ("ART-P10-0008", "automation/scripts/p10_b5_register.py", "1"),
)
ZT_CHAIN = b5.ZT_CHAIN + B5_ZT_FACES

# --------- 4 个 harness 测试源码身份锚（sha256+字节长+格式+ART id，前置钉扎） --------

SRC = {
    "p10harness/p10b5_test.go": (
        "d4fe79b3e7d5c581bb0402cbc1bf55c9512400abc4dbb490dd41baa61eb4d563", 14731,
        "GO", "ART-P10-0009"),
    "chat_service/p10b5_test.go": (
        "a020a0966e65b97de4f6f4e10d95a52c9b36eefd3ec15958311479cc36c5df69", 8216,
        "GO", "ART-P10-0010"),
    "p10harness/stubs.go": (
        "7ceff64cab28eaf1173b894f493a0ad0a5d0c201cd29ee25ece58ff090044d20", 13570,
        "GO", "ART-P10-0011"),
    "run_selfcheck.sh": (
        "464b47b0c76c19840b7af5e24a1f9752f96d7e7e948ef0a6107ac41fd2f97007", 2852,
        "TEXT", "ART-P10-0012"),
}


def harness_path(rel):
    if rel == "run_selfcheck.sh":
        return f"{P10H}/run_selfcheck.sh"
    if rel.startswith("chat_service/"):
        return f"{P10H}/app/internal/web/service/{rel}"
    return f"{P10H}/app/internal/web/repository/api_repo/{rel}"


ART_DESC = {
    "ART-P10-0009": ("P10-B5 058 归属验证 p10harness 测试源码完整副本（3 测试："
        "I058_SceneKeysInertMiss/I058_ModelTypeKeyHit/I058_StreamHit；sha256 与 B5 "
        "EV-P10-004 注记钉扎值相同；B6 整改入库，与 harness 运行时字节面逐字节同一）"),
    "ART-P10-0010": ("P10-B5 051 归属验证 chat_service 测试源码完整副本（1 测试 "
        "I051_DataMaskDeadStoreFlow：string 写回对照面+[]any text 分片死存储残留+"
        "image_url 原样+检测侧不受影响；sha256 与 B5 EV-P10-004 注记钉扎值相同；B6 整改"
        "入库，与 harness 运行时字节面逐字节同一）"),
    "ART-P10-0011": ("P10-B5 harness 桩面源码完整副本（stubs.go：B5 增量=SensitiveUniStub "
        "根路由扩面+Stub.serve 日志读取耗尽后复位 r.Body；含 B2..B4 累积桩面；与 harness "
        "运行时字节面逐字节同一）"),
    "ART-P10-0012": ("P10-B5 harness 自检驱动源码完整副本（run_selfcheck.sh：B5 增量="
        "第二段 chat_service 范围化驱动 -run ^TestP10B5 无 -race[052 同族披露面]；与 "
        "harness 运行时字节面逐字节同一）"),
}

# ----------------------------- 本轮文本 ----------------------------------------

P3_LINE_CN = ("锚点惯例一行注记（P3 回应）：登记锚点=登记事务逻辑时钟，自 B57"
    "（S-20261218-001，2026-12-18T00:00:00Z）起逐登记会话固定 +4h 前瞻锚定（至 P10-B5 共 "
    "12 会话恒 +4h，本批=2026-12-20T08:00:00Z），与 git 提交墙上时间解耦——B5 锚点 "
    "2026-12-20T04:00:00Z 早于其提交时间即此惯例直接结果，非数据错误")

P3_LINE_EN = ("the anchor convention (P3 response), stated once: registration anchors "
    "are the registration transaction's logical clock, fixed +4h forward per registration "
    "session since B57 (S-20261218-001, 2026-12-18T00:00:00Z, twelve sessions through "
    "P10-B5, this batch = 2026-12-20T08:00:00Z), decoupled from git commit wall-clock "
    "time - the B5 anchor (2026-12-20T04:00:00Z) predating its commit time is the "
    "convention's direct result, not a data error")

SNAP189_FOLLOW = "；executed_at 跟随 v189 快照（P10-B6 外审 P2/P3 最小整改登记轮）"
SNAP189_DESC = ("VAL-P06-002 验证记录（v189：P10-B6（S-20261219-009）=ART-P10-0009..0013 "
                "新行（4 个 051/058 harness 测试源码副本 EVIDENCE+本脚本自注册）+EV-P10-005 "
                "入 evidence_registry（799→800）+BT/PT +P10-B6+SH S-20261219-009+CK/MF 指针 "
                "P10-B5→P10-B6（status 维持 P10_IN_PROGRESS）+VR 新增 VAL-P10-0009；零生产"
                "面、IT/FP/MM/FM/MT/dep 零触碰）后最终文件集重生成，行数=4279=提交树登记行数，"
                "与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 "
                "v3 描述与 ISSUE-P06-014")

SELF_DESC = ("P10-B6 外审 P2/P3 最小整改登记脚本（S-20261219-009）：4 个 051/058 harness "
    "测试源码副本入库（ART-P10-0009..0012+EV-P10-005，逐文件 sha256+字节长钉扎，与 harness "
    "运行面字节同一）+锚点惯例一行注记（P3）；import p07_register_common+import "
    "p10_b5_register 直系前继在册常量；ONE-SHOT 守卫+self-test+fresh-copy 复演先行+生产落盘+"
    "bump-before-snapshot+--verify+裸验证器+信封内终门（登记平面从简门，业主指令）")

VR_VAL_0009 = dict(
    vid="VAL-P10-0009", vtype="UNIT_TEST", scope_type="ARTIFACT", scope_id="ART-P10-0013",
    tname="本轮信封内终门（run_production 实跑，登记平面从简门）",
    tenv="linux/python3 -I；真仓直跑实测（事务内终门顺序跑）",
    expect="common/本脚本 self-test rc=0+本脚本 self-test rc=0+--verify PASS+裸验证器 PASS"
           "（4279 行 0 drift 0 missing 0 dup）+双树 gofmt -l 净",
    actual="P2/P3 最小整改登记轮（零生产面）：4 个 harness 测试源码副本入库+EV-P10-005+快照 "
           "v189+指针 P10-B5→P10-B6；登记平面终门全绿；go 测试电池未重跑（业主从简指令；零"
           "生产字节漂移由 presnap 73 文件逐文件对账+快照 4279 行 reg==disk 全表钉扎承载，B5 "
           "同生产字节面 -race 电池/sweep/harness 自检结果在册 EV-P10-004/VAL-P10-0007）",
    ev="EV-P10-005", art="ART-P10-0013",
    notes="实测结果；真仓直跑；最小整改轮从简门（业主指令 2026-12-19）",
)

CK_B6_NOTE = (" P10-B6（S-20261219-009）：B5 外审 P2/P3 最小整改轮（零生产面，业主最小化执行"
    "指令）。①P2 整改：051/058 动态验证的 4 个仓外 harness 测试源码以完整可审查副本入库 "
    "validation/run_logs/p10_b5_test_sources/（p10harness/p10b5_test.go=058 三测试+"
    "chat_service/p10b5_test.go=051 一测试+p10harness/stubs.go+run_selfcheck.sh；逐文件 "
    "sha256+字节长前置钉扎 ART-P10-0009..0012+EV-P10-005，副本=登记脚本事务内从 harness 现场"
    "逐字节复制，源钉扎+reg==disk+verify 逐字节对账三证与 harness 运行时字节面一致，外审可据"
    "仓内副本直接核实测试断言；两测试文件 sha256 与 B5 EV-P10-004 钉扎值相同=harness 面零"
    "漂移）。②" + P3_LINE_CN + "。③零生产面：reconstruction/、go.mod/go.sum、IT/FP/MM/FM/"
    "MT/dep 零触碰；八 OPEN 维持。④REG 4274→4279；EVREG 799→800；VR +VAL-P10-0009（信封内"
    "从简终门）+VAL-P06-002 v189 跟随；快照 036 v188→v189（4279 行 PASS 0 drift）；BT/PT "
    "+P10-B6；SH S-20261219-009；CK/MF 指针 P10-B5→P10-B6（status/current_phase 维持 "
    "P10_IN_PROGRESS 无阶段开关）")

CK_B6_NEXT_PLAN = ("①P10-B6（S-20261219-009）外审复审回传待；②P10-B5（S-20261219-008）/B4"
    "（S-20261219-007）/B3（S-20261219-006）/B2（S-20261219-005）外审复审回传仍待；③P09-B65"
    "/B64/B63/B62/B61 外审复审回传仍待（P09 收尾 pending 维持）；④OPEN issues（8：051/055/"
    "056/057/058/060/061/062）维持（051/058 已带「P10 验证完成」注记，状态处置留业主）；⑤P11 "
    "交付面按 reports/p10_stage_closure.md 披露口径（占位常量形态/桩替身覆盖折扣/未验证面如实"
    "披露）推进收尾")

MF_B6_NOTE = (" P10-B6 review-remediation batch (S-20261219-009, batch P10-B6): the four "
    "out-of-repo P10 harness test sources carrying the 051/058 verification assertions are "
    "filed in-repo as complete reviewable copies under validation/run_logs/p10_b5_test_sources/ "
    "(per-file sha256+size pinned as ART-P10-0009..0012 with EV-P10-005; the copies are "
    "byte-for-byte duplicates taken in-transaction from the harness runtime face, provable "
    "three ways - the source pins, reg==disk, and the byte-level verify reconciliation - so "
    "external review can verify the test assertions from the in-repo copies directly; the two "
    "test files' sha256 match the B5 EV-P10-004 pinned values = the harness face has zero "
    "drift). " + P3_LINE_EN + ". Zero production face (reconstruction/, go.mod/go.sum, "
    "IT/FP/MM/FM/MT/dep untouched; the 8 OPEN issues stay); REG 4274->4279; EVREG 799->800; "
    "VR +VAL-P10-0009 + VAL-P06-002 v189 follow; snapshot 036 v188->v189 (4279 rows PASS "
    "0 drift); BT/PT +P10-B6; SH S-20261219-009; CK/MF pointers P10-B5->P10-B6 with the "
    "status kept at P10_IN_PROGRESS (no phase flip).")

SH_ROW_GOAL = "P10-B6 外审 P2/P3 最小整改轮（051/058 harness 测试源码入库+锚点惯例一行注记）"
SH_ROW_WORK = ("p10_b6_register.py 生产（ART-P10-0013 自注册，4 副本 ART-P10-0009..0012+"
    "EV-P10-005 入册，快照 v189@4279 行 0 drift，锚点 {T}，零生产面）；B5 外审 P2（测试源码"
    "可审查副本+SHA256 入库）+P3（锚点惯例一行注记）整改落档；指针 P10-B5→P10-B6（status 维持 "
    "P10_IN_PROGRESS）；终门在信封内顺序跑（登记平面从简门，业主指令）")
SH_ROW_ARTS = ("ART-P10-0013（本脚本 REGISTRATION_SCRIPT）；ART-P10-0009..0012（测试源码副本 "
    "EVIDENCE）；EV-P10-005（evidence_registry）")
SH_ROW_NOTES = ("B5 外审有条件通过的 P2×2+P3×1 最小整改；4 副本与 harness 运行面字节同一"
    "（源钉扎+reg==disk+verify 对账三证）；" + P3_LINE_CN + "；零生产面（reconstruction/、"
    "go.mod/go.sum、IT/FP/MM/FM/MT/dep 零触碰，八 OPEN 维持）")
BT_NAME = "P10 B5 外审整改批：051/058 harness 测试源码入库+锚点惯例注记"
BT_STRATEGY = ("整改登记轮：4 个仓外 harness 测试源码完整副本入库（逐文件 sha256+字节长钉扎+"
    "reg==disk，与 harness 运行面字节同一）+锚点惯例一行注记；零生产面；指针平移无阶段开关")
BT_INPUTS = ("B5 外审结论（P2×2+P3×1，业主带回 2026-12-19）；p10_harness 运行面四文件（sha256 "
    "前置钉扎）；AGENTS.md §12 凭据纪律；业主最小化执行指令（2026-12-19）")
BT_OUTPUTS = ("validation/run_logs/p10_b5_test_sources/（4 副本）;EV-P10-005;ART-P10-0009.."
    "0013;快照 036 v189(4279 行);VR VAL-P10-0009;BT/PT/SH/CK/MF 同步")
BT_CRITERIA = ("4 副本与 harness 运行面字节同一（源钉扎+reg==disk+verify 对账三证）；REG 4274→"
    "4279；EVREG 799→800；快照 v189 4279 行 PASS 0 drift；终门信封内全绿（从简门）；收口后 "
    "--verify+裸验证器+ONE-SHOT 双形态拒绝")
BT_NOTE = ("；P10-B6 外审整改批（S-20261219-009）：B5 批次的外审整改随本批落档；module=MOD-022"
    "（051/058 归属面承前）；锚点惯例注记落 CK/MF/SH/EV 注记")
PT_B6_DESC = ("①4 个 harness 测试源码副本入库（2 测试文件+stubs.go+run_selfcheck.sh；源钉扎+"
    "reg==disk+verify 对账三证）。②锚点惯例一行注记（P3）。③登记：EV-P10-005+REG/快照/BT/PT/"
    "SH/CK/MF 同步。④零生产面；终门信封内从简门")
PT_B6_CRITERIA = ("4 副本与 harness 运行面字节同一（三证）；REG 4279 行；快照 v189 4279 行 "
    "PASS 0 drift；终门全绿（从简门）")
PT_B6_NOTE = ("；P10-B6 外审整改批（S-20261219-009）：P2×2+P3×1 最小整改（业主指令：从简）；"
    "八 OPEN issue 状态不动")

EV_CLAIM = ("P10-B6（S-20261219-009）B5 外审 P2 整改交付——051/058 动态验证的 4 个仓外 harness "
    "测试源码以完整可审查副本入库 validation/run_logs/p10_b5_test_sources/（p10harness/"
    "p10b5_test.go[058 三测试]+chat_service/p10b5_test.go[051 一测试]+p10harness/stubs.go+"
    "run_selfcheck.sh；逐文件 sha256+字节长前置钉扎，副本由登记脚本事务内从 harness 现场逐字节"
    "复制生成，写入前后双验+REG reg==disk 钉扎=与 harness 运行时字节面一致性 hash 双证），外审"
    "可据仓内副本直接核实测试断言（VAL-P10-0008 覆盖声称的证据可追溯性补全）")
EV_LOC = ("p10_harness/app/internal/web/repository/api_repo/p10harness/p10b5_test.go;"
    "p10_harness/app/internal/web/service/chat_service/p10b5_test.go;"
    "p10_harness/app/internal/web/repository/api_repo/p10harness/stubs.go;"
    "p10_harness/run_selfcheck.sh")
EV_NOTES = ("源文件在仓库外 /home/bas/tpg-harness/p10_harness（4 文件=B5 harness 披露面：2 测试"
    "文件承载 051/058 断言+stubs.go[SensitiveUniStub 根路由扩面+serve 复位]+run_selfcheck.sh"
    "[chat_service 范围化驱动段]；stubs/run_selfcheck 含 B2..B5 累积面，B5 增量=B5 披露项；两"
    "测试文件 sha256 与 B5 EV-P10-004 注记钉扎值逐一相同=harness 面零漂移）；副本为逐字节复制"
    "（非摘录），源文件零改动；" + P3_LINE_CN)


# --------------------------- source pin / copy rendering -----------------------

def assert_source_pins():
    for rel, (sha, size, _fmt, _aid) in SRC.items():
        path = harness_path(rel)
        try:
            raw = open(path, "rb").read()
        except OSError as e:
            sys.exit(f"PRECONDITION REFUSAL: harness source missing: {rel} ({e})")
        if hashlib.sha256(raw).hexdigest() != sha or len(raw) != size:
            sys.exit(f"PRECONDITION REFUSAL: harness source drifted: {rel} "
                     f"(want sha {sha[:16]}…/{size}B)")


def render_copies():
    """Byte-copy each pinned harness source, verifying sha256+size (hash 双证前置半)."""
    out = {}
    for rel, (sha, size, _fmt, _aid) in SRC.items():
        path = harness_path(rel)
        try:
            raw = open(path, "rb").read()
        except OSError as e:
            sys.exit(f"PRECONDITION REFUSAL: harness source missing: {rel} ({e})")
        if hashlib.sha256(raw).hexdigest() != sha or len(raw) != size:
            sys.exit(f"PRECONDITION REFUSAL: harness source drifted: {rel} "
                     f"(want sha {sha[:16]}…/{size}B)")
        out[rel] = raw
    return out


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


# --------------------------- builders -----------------------------------------

def _face_ok(r, rel, want_v, bb):
    return (r is not None and r[6] == rel and r[10] == want_v
            and r[9] == hashlib.sha256(bb).hexdigest()
            and r[8] == str(len(bb)))


def build_registry(ar0, T, blob_base=None):
    """Appends the four copy rows (ART-P10-0009..0012) then the self-row
    (ART-P10-0013)."""
    rows = ar0
    base = blob_base or ROOT
    for rel, (_sha, _size, fmt, aid) in SRC.items():
        rel_path = f"{SRC_DIR}/{rel}"
        blob_path = os.path.join(base, rel_path)
        if blob_base is None and not os.path.exists(blob_path):
            sys.exit(f"FATAL: source copy missing at registry build time: {rel_path}")
        rows = common.append_registry_row(rows, common.build_registry_row(
            aid, TASK, BATCH, "EVIDENCE", rel_path, blob_path,
            ART_DESC[aid], T, SESSION, related=EV_ID), f"append-{aid}")
        rows[len(rows) - 1][7] = fmt
    rows = common.append_registry_row(rows, common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P10-0008"), "append-self")
    return rows


def build_evreg(ev_rows, T):
    row = [EV_ID, "", "", "REVIEW_REMEDIATION", "E3", HARNESS_DIR, EV_LOC,
           EV_RELATED, EV_CLAIM, "A", "VERIFIED", T, EV_NOTES]
    return common.append_row(ev_rows, row, "EV-P10-004", "append-ev")


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i = common.find_row(out, 0, "VAL-P06-002", "vr-follow")
    if out[i][14] != T:
        if out[i][14] != PREV_ANCHOR:
            sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 executed_at drifted")
        out[i][14] = T
    if SNAP189_FOLLOW in (out[i][15] or ""):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v189 marker already present")
    if not (out[i][15] or "").endswith(b5.SNAP188_FOLLOW):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 note tail drifted (want v188 follow)")
    out[i][15] = out[i][15] + SNAP189_FOLLOW
    d = VR_VAL_0009
    row = [d["vid"], d["vtype"], d["scope_type"], d["scope_id"], d["tname"],
           d["tenv"], BINARY_ID, "-", d["expect"], d["actual"], "PASS", "-",
           d["ev"], d["art"], T, d["notes"]]
    out = common.append_row(out, row, None, f"append-{d['vid']}")
    return out


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-19", SH_ROW_GOAL, "P10", BATCH, "-",
           SH_ROW_WORK.replace("{T}", T), SH_ROW_ARTS, "0", "0", "0",
           "tracking/session/session_checkpoint.json", CK_B6_NEXT_PLAN,
           SH_ROW_NOTES]
    return common.append_row(sh_rows, row, PREV_SESSION, "append-sh")


def build_pt(pt_rows, T):
    row = [BATCH, "P10", BT_NAME, PT_B6_DESC, "P10-B5", "P1_HIGH", "COMPLETED",
           "AI", BATCH, BT_INPUTS, BT_OUTPUTS, PT_B6_CRITERIA, T, T, PT_B6_NOTE]
    return common.append_row(pt_rows, row, "P10-B5", "append-pt")


def build_bt(bt_rows):
    row = [BATCH, "MOD-022", BT_NAME, BT_STRATEGY, "", "0", "P1_HIGH", "P10-B5",
           "1", "1", "COMPLETED", SESSION, BT_INPUTS, BT_OUTPUTS, BT_CRITERIA,
           BT_NOTE]
    return common.append_row(bt_rows, row, "P10-B5", "append-bt")


def build_ck(c, T):
    new_c = common.checkpoint_update(
        c,
        {"status": MF_STATUS, "current_phase": MF_STATUS, "current_batch_id": BATCH,
         "last_session_id": SESSION, "last_completed_task_id": BATCH,
         "last_checkpoint_time": T, "next_session_plan": CK_B6_NEXT_PLAN},
        want={"status": MF_STATUS, "current_phase": MF_STATUS,
              "current_batch_id": "P10-B5", "current_module_id": "MOD-011",
              "last_completed_task_id": "P10-B5",
              "last_checkpoint_time": PREV_ANCHOR, "last_session_id": PREV_SESSION},
        notes_append=CK_B6_NOTE, notes_spent_marker=CK_B6_PREFIX,
        notes_guard_prefix=CK_B5_PREFIX, tag="ck-b6")
    if new_c["open_issue_ids"] != EXPECTED_OPEN:
        sys.exit("FATAL: checkpoint open_issue_ids post-state drifted (want the unchanged 8-id list)")
    if b5.CK_B5_PREFIX not in new_c["notes"] or CK_B4_PREFIX not in new_c["notes"]:
        sys.exit("FATAL: checkpoint 2-hop history broken in the built notes")
    return new_c


def build_mf(m, T):
    """No phase flip: the status field is unchanged this round; the notes gain
    exactly one appended paragraph with the usual spent/history guards."""
    if m.get("status") != MF_STATUS:
        sys.exit(f"PRE-WRITE REFUSAL: mf-b6: manifest status {m.get('status')!r} "
                 f"!= {MF_STATUS!r}")
    if m.get("binary_id") != BINARY_ID:
        sys.exit("PRE-WRITE REFUSAL: mf-b6: manifest binary_id drifted")
    notes = m.get("notes", "")
    if MF_B6_PREFIX in notes:
        sys.exit("PRE-WRITE REFUSAL: mf-b6: manifest paragraph already present")
    if MF_B5_PREFIX not in notes or MF_B4_PREFIX not in notes:
        sys.exit("PRE-WRITE REFUSAL: mf-b6: manifest history paragraph missing")
    new_m = dict(m)
    new_m["notes"] = notes + MF_B6_NOTE
    return new_m


def bump_snap_row(r36, snap_path, T):
    if r36[10] != "188" or (r36[13] or "").endswith(SNAP189_DESC) \
            or r36[11] != PREV_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: {SNAP_ROW} not at the v188 pre-state")
    r = r36[:]
    r[8] = str(os.path.getsize(snap_path))
    r[9] = hashlib.sha256(open(snap_path, "rb").read()).hexdigest()
    r[10] = "189"
    r[11] = T
    r[12] = SESSION
    r[13] = r[13] + SNAP189_DESC
    return r


# ----------------------------- production -------------------------------------

def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"P10-B6 anchor {ANCHOR}")
    ar0 = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard ----
    hits = []
    if SELF_ART in byid:
        hits.append(f"artifact_registry: {SELF_ART} already present")
    for rel, (_sha, _size, _fmt, aid) in SRC.items():
        if aid in byid:
            hits.append(f"artifact_registry: {aid} already present")
        if os.path.exists(f"{ROOT}/{SRC_DIR}/{rel}"):
            hits.append(f"source copy already present: {SRC_DIR}/{rel}")
    if byid.get(SNAP_ROW) is not None and byid[SNAP_ROW][10] == "189":
        hits.append("artifact_registry: ART-P06-036 already at v189")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_B6_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: the P10-B6 paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_B6_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: the P10-B6 paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-20:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    if any(r and r[0] == "VAL-P10-0009" for r in _vr0[1:]):
        hits.append("validation_results: VAL-P10-0009 row already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP189_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v189 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0 = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0, 16, "batch_tasks(guard)")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        hits.append("batch_tasks: P10-B6 row already present")
    _pt0 = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0, 15, "project_tasks(guard)")
    if any(r and r[0] == BATCH for r in _pt0[1:]):
        hits.append("project_tasks: P10-B6 row already present")
    _ev0 = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(_ev0, 13, "evidence_registry(guard)")
    if any(r and r[0] == EV_ID for r in _ev0[1:]):
        hits.append("evidence_registry: EV-P10-005 row already present")
    if os.path.exists(f"{ROOT}/{SRC_DIR}"):
        hits.append(f"source copy dir already present: {SRC_DIR}")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != MF_STATUS \
            or _ck0.get("current_phase") != MF_STATUS \
            or _ck0.get("current_batch_id") != "P10-B5" \
            or _ck0.get("current_module_id") != "MOD-011" \
            or _ck0.get("last_completed_task_id") != "P10-B5" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-B5 state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the B5 base")
    if _ck0.get("next_session_plan") != b5.CK_B5_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    _ckn = _ck0.get("notes", "")
    if CK_B6_PREFIX in _ckn or b5.CK_B5_PREFIX not in _ckn \
            or CK_B4_PREFIX not in _ckn:
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted (2-hop chain)")
    if _ck0.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit("PRECONDITION REFUSAL: checkpoint open_issue_ids drifted "
                 "(want the unchanged 8-id list)")
    if _mf0.get("status") != MF_STATUS or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    _mfn = _mf0.get("notes", "")
    if MF_B6_PREFIX in _mfn or b5.MF_B5_PREFIX not in _mfn \
            or MF_B4_PREFIX not in _mfn:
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
            or _vr0[-1][0] != "VAL-P10-0008":
        sys.exit("PRECONDITION REFUSAL: validation_results rows/tail drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(b5.SNAP188_FOLLOW) \
            or b4reg.SNAP187_FOLLOW not in _v2m[0][15]:
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v188 tail state")
    r036 = byid.get(SNAP_ROW)
    if r036 is None or r036[10] != "188" \
            or not (r036[13] or "").endswith(b5.SNAP188_DESC):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v188 pin")
    snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if snap0.get("rows_total") != SNAP_ROWS_PRE or snap0.get("result") != "PASS" \
            or snap0.get("executed_at") != r036[11] or r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_ev0) - 1 != EVREG_ROWS_PRE or not _ev0 or not _ev0[-1] \
            or _ev0[-1][0] != "EV-P10-004":
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: session_history rows/tail drifted")
    if len(_bt0) - 1 != BT_ROWS_PRE or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != "P10-B5" or _bt0[-1][10] != "COMPLETED":
        sys.exit("PRECONDITION REFUSAL: batch_tasks tail drifted")
    _pt_rows = len(_pt0) - 1
    if _pt_rows != PT_ROWS_PRE or not _pt0 or not _pt0[-1] \
            or _pt0[-1][0] != "P10-B5":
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
                 "— the disk plane must equal the B5 terminal byte-for-byte")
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
        _sd = os.path.join(_tdry, SRC_DIR)
        for rel in SRC:
            os.makedirs(os.path.join(_sd, os.path.dirname(rel)), exist_ok=True)
            open(os.path.join(_sd, rel), "wb").write(b"dr\n")
        _reg_dry = build_registry(ar0, T, blob_base=_tdry)
        if len(_reg_dry) - 1 != FINAL_ROWS:
            sys.exit(f"DRY-RUN FAIL: final rows {len(_reg_dry) - 1} != {FINAL_ROWS}")
    common.scan_new_files("production", [os.path.abspath(__file__)],
                          extra_exclude=tuple(P09_SHAPE_ALLOWLIST)
                          + (BINARY_ID.split(":", 1)[1],))
    common.scan_new_record_texts(
        CK_B6_NOTE, MF_B6_NOTE, SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES, SH_ROW_ARTS, CK_B6_NEXT_PLAN, SNAP189_FOLLOW, SNAP189_DESC,
        SELF_DESC, BT_NAME, BT_STRATEGY, BT_INPUTS, BT_OUTPUTS, BT_CRITERIA,
        BT_NOTE, PT_B6_DESC, PT_B6_CRITERIA, PT_B6_NOTE, EV_CLAIM, EV_LOC,
        EV_NOTES, P3_LINE_CN, P3_LINE_EN,
        VR_VAL_0009["tname"], VR_VAL_0009["tenv"], VR_VAL_0009["expect"],
        VR_VAL_0009["actual"], VR_VAL_0009["notes"],
        *(ART_DESC[aid] for rel, (_s, _z, _f, aid) in SRC.items()))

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
             SCRIPT_REL]
    plane += [rel for _, rel, _ in ZT_CHAIN]
    plane = sorted(set(f"{ROOT}/{x}" for x in plane))
    states = common.save_states(plane)
    try:
        # ---- (a) the four source copies ----
        copies = render_copies()
        copy_paths = []
        for rel, raw in copies.items():
            dst = f"{ROOT}/{SRC_DIR}/{rel}"
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            common.atomic_write(dst, raw)
            if hashlib.sha256(open(dst, "rb").read()).hexdigest() != SRC[rel][0]:
                sys.exit(f"FATAL: written copy does not match its pin: {rel}")
            copy_paths.append(dst)
        common.scan_new_files("test-source-copies", copy_paths,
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
        for rel, (_sha, _size, _fmt, aid) in SRC.items():
            dst = f"{ROOT}/{SRC_DIR}/{rel}"
            if _b[aid][9] != common.sha256(dst) or _b[aid][8] != str(os.path.getsize(dst)) \
                    or _b[aid][6] != f"{SRC_DIR}/{rel}":
                sys.exit(f"FATAL: the copy row {aid} does not match the on-disk bytes")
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
             "automation/scripts/p10_b5_register.py")]
            + [f"{ROOT}/{rel}" for _, rel, _ in ZT_CHAIN])
        for rel in (VR, SH, CK, MF, BT, PT, REG, SNAP, EVREG):
            if open(f"{ROOT}/{rel}", "rb").read() == states[f"{ROOT}/{rel}"]:
                sys.exit(f"FATAL: expected-change face byte-identical: {rel}")
        if open(f"{ROOT}/{IT}", "rb").read() != states[f"{ROOT}/{IT}"]:
            sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker modified")
        _vr_now = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr_now) != len(_vr0) + 1:
            sys.exit("FATAL: validation_results row count drifted")
        _i_v2e = common.find_row(_vr0, 0, "VAL-P06-002", "zt-vr")
        for _j, (_a, _b2) in enumerate(zip(_vr0, _vr_now)):
            if _j == _i_v2e:
                if _b2[:14] != _a[:14] or _b2[14] != T \
                        or _b2[15] != _a[15] + SNAP189_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v189 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        if _vr_now[-1][0] != "VAL-P10-0009" or _vr_now[-1][10] != "PASS" \
                or _vr_now[-1][14] != T:
            sys.exit("FATAL: ZERO-TOUCH violated: the VAL-P10-0009 append row moved")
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
                (os.path.abspath(__file__), ("--verify",), "P10B6 VERIFY PASS")):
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

    print("OK P10-B6 written with anchor " + T)
    print("  the B5 review P2/P3 minimal remediation round (zero production face): "
          "the four out-of-repo P10 harness test sources carrying the 051/058 "
          "assertions are filed as complete reviewable copies under "
          "validation/run_logs/p10_b5_test_sources/ (per-file sha256+size pinned "
          "as ART-P10-0009..0012 with EV-P10-005; byte-for-byte duplicates of the "
          "harness runtime face, three-way proof = source pins + reg==disk + the "
          "verify byte reconciliation); the anchor convention is stated once "
          "(P3): registration anchors are the transaction's logical clock, +4h "
          "forward per session since B57, decoupled from git commit wall-clock "
          "time; REG 4274->4279; EVREG 799->800; VR +VAL-P10-0009 + VAL-P06-002 "
          "v189 follow; snapshot 036 v189 (4279 rows PASS 0 drift); BT/PT +P10-B6, "
          "SH S-20261219-009, CK/MF pointers P10-B5->P10-B6 (status kept at "
          "P10_IN_PROGRESS, no phase flip); the terminal gate ran the common and "
          "script self-tests + --verify + the bare validator + dual-tree gofmt, "
          "sequentially INSIDE the envelope (the go test battery is not re-run: "
          "zero production byte drift is carried by the 73-file presnap "
          "reconciliation and the full-table snapshot pin, owner directive)")


# ------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the P10-B6 terminal state "
                 f"(rows={len(ar) - 1}, tail={(ar[-1][0] if ar and ar[-1] else None)!r})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    if self_row is None or self_row[12] != SESSION or self_row[6] != SCRIPT_REL \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)) or self_row[10] != "1":
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} reg==disk state")
    copies = render_copies()
    for rel, raw in copies.items():
        _sha, _size, _fmt, aid = SRC[rel]
        dst = f"{ROOT}/{SRC_DIR}/{rel}"
        row = byid.get(aid)
        if row is None or row[6] != f"{SRC_DIR}/{rel}" \
                or row[9] != common.sha256(dst) or row[8] != str(os.path.getsize(dst)) \
                or row[10] != "1" or row[12] != SESSION or (row[15] or "") != EV_ID:
            sys.exit(f"VERIFY FAIL: {aid} not at the v1 {SESSION} reg==disk state")
        if open(dst, "rb").read() != raw:
            sys.exit(f"VERIFY FAIL: the in-repo copy {rel} is not byte-identical "
                     "to the harness runtime face")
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
    if r36 is None or r36[10] != "189" or not (r36[13] or "").endswith(SNAP189_DESC) \
            or r36[11] != ANCHOR:
        sys.exit("VERIFY FAIL: 036 not at v189")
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
            or ck.get("next_session_plan") != CK_B6_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint phase/batch/module pointers drifted")
    if ck.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit(f"VERIFY FAIL: open_issue_ids not at the unchanged 8-id state "
                 f"({ck.get('open_issue_ids')})")
    if CK_B6_PREFIX not in ck.get("notes", "") \
            or b5.CK_B5_PREFIX not in ck.get("notes", "") \
            or CK_B4_PREFIX not in ck.get("notes", ""):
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
            or MF_B6_PREFIX not in mf.get("notes", "") \
            or b5.MF_B5_PREFIX not in mf.get("notes", "") \
            or MF_B4_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/P10-B6 paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    if len(vr) - 1 != VR_ROWS_FINAL or not vr or not vr[-1] \
            or vr[-1][0] != "VAL-P10-0009":
        sys.exit("VERIFY FAIL: validation_results rows/tail drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP189_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v189 follow state")
    for m in (b9.SNAP172_FOLLOW, b9.SNAP173_FOLLOW, b9.SNAP174_FOLLOW,
              b9.SNAP175_FOLLOW, b9.SNAP176_FOLLOW, b9.SNAP177_FOLLOW,
              b9.SNAP178_FOLLOW, b9.SNAP179_FOLLOW, b9.SNAP180_FOLLOW,
              b9.SNAP181_FOLLOW, b10.SNAP182_FOLLOW, b11.SNAP183_FOLLOW,
              b12.SNAP184_FOLLOW, b2reg.SNAP185_FOLLOW, b3reg.SNAP186_FOLLOW,
              b4reg.SNAP187_FOLLOW, b5.SNAP188_FOLLOW):
        if m not in _v2[0][15]:
            sys.exit("VERIFY FAIL: VAL-P06-002 snapshot-follow chain broken")
    r9 = [x for x in vr[1:] if x and x[0] == "VAL-P10-0009"]
    if len(r9) != 1 or r9[0][10] != "PASS" or r9[0][14] != ANCHOR \
            or r9[0][3] != SELF_ART or r9[0][12] != EV_ID:
        sys.exit("VERIFY FAIL: the VAL-P10-0009 row missing/not-PASS/drifted")
    ev = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_FINAL or not ev or not ev[-1] \
            or ev[-1][0] != EV_ID or ev[-1][3] != "REVIEW_REMEDIATION" \
            or ev[-1][7] != EV_RELATED or ev[-1][11] != ANCHOR \
            or ev[-1][9] != "A" or ev[-1][10] != "VERIFIED":
        sys.exit("VERIFY FAIL: evidence_registry not at the 800-row EV-P10-005 state")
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
    print("P10B6 VERIFY PASS: registry 4279 rows at the P10-B6 terminal state; "
          "ART-P10-0013 (this script) + ART-P10-0009..0012 (the four 051/058 "
          "harness test-source copies) reg==disk and every copy is byte-identical "
          "to the harness runtime face (hash double-proof); EV-P10-005 at the "
          "800-row registry state; IT at the zero-touch byte state; VR "
          "VAL-P10-0009 PASS + VAL-P06-002 v189 follow with the full v172..v189 "
          "chain; CK/MF pointers at P10-B6 with the status kept at "
          "P10_IN_PROGRESS and 2-hop history intact; open_issue_ids 8 == the "
          "unchanged set; snapshot 036 v189 pins the on-disk PASS record (4279 "
          "rows 0 drift); BT/PT +P10-B6, SH S-20261219-009; FP/MT/MM/FM/go.mod/"
          "go.sum/dep planes zero-touch")


# --------------------------------- self-test ----------------------------------

def run_self_test():
    _t = ANCHOR
    # render_copies: deterministic + drift refusal + missing refusal (patched SRC/P10H)
    with tempfile.TemporaryDirectory() as td:
        _saved_h = P10H
        _src = os.path.join(td, "harness")
        _k = sorted(SRC)[0]
        _pdir = os.path.dirname(harness_path(_k).replace(_saved_h, _src))
        os.makedirs(_pdir)
        _pp = os.path.join(_pdir, os.path.basename(harness_path(_k)))
        open(_pp, "wb").write(b"probe source bytes\n")
        _saved = dict(SRC)
        SRC.clear()
        SRC[_k] = (hashlib.sha256(b"probe source bytes\n").hexdigest(), 19,
                   "GO", "ART-P10-0009")
        globals()["P10H"] = _src
        try:
            _c1 = render_copies()
            _c2 = render_copies()
            if _c1 != _c2 or _c1[_k] != b"probe source bytes\n":
                sys.exit("SELF-TEST FAIL: copy renderer not deterministic")
            open(_pp, "wb").write(b"drifted bytes\n")
            try:
                render_copies()
                sys.exit("SELF-TEST FAIL: the drifted source accepted")
            except SystemExit as e:
                if "PRECONDITION REFUSAL" not in str(e):
                    raise
            os.unlink(_pp)
            try:
                render_copies()
                sys.exit("SELF-TEST FAIL: the missing source accepted")
            except SystemExit as e:
                if "PRECONDITION REFUSAL" not in str(e):
                    raise
        finally:
            SRC.clear()
            SRC.update(_saved)
            globals()["P10H"] = _saved_h
    # build_registry: five appends on a synthetic registry (placeholder blobs)
    with tempfile.TemporaryDirectory() as td:
        _bd = os.path.join(td, SRC_DIR)
        for rel in SRC:
            os.makedirs(os.path.join(_bd, os.path.dirname(rel)), exist_ok=True)
            open(os.path.join(_bd, rel), "wb").write(b"dr\n")
        _ar = [["h"] * 16, [SNAP_ROW] + ["x"] * 15, [REG_TAIL_PREV] + ["x"] * 15]
        _ar2 = build_registry(_ar, _t, blob_base=td)
        assert len(_ar2) - 1 == 7 and _ar2[-1][0] == SELF_ART \
            and [r[0] for r in _ar2[-5:-1]] == [SRC[k][3] for k in SRC] \
            and all(r[10] == "1" for r in _ar2[-5:]) \
            and all(r[15] == EV_ID for r in _ar2[-5:-1]) \
            and _ar2[-2][7] == "TEXT" and _ar2[-4][7] == "GO" \
            and _ar2[-1][6] == SCRIPT_REL
    # build_evreg arithmetic (synthetic)
    _ev = [["h"] * 13] + [["EV-P10-004"] + ["x"] * 12]
    _ev2 = build_evreg(_ev, _t)
    assert len(_ev2) - 1 == 2 and _ev2[-1][0] == EV_ID \
        and _ev2[-1][3] == "REVIEW_REMEDIATION" and _ev2[-1][7] == EV_RELATED \
        and _ev2[-1][11] == _t and _ev2[-1][9] == "A" and _ev2[-1][10] == "VERIFIED"
    # build_vr: follow + one append + spent refusal (synthetic)
    _vr = [["h"] * 16] + [["VAL-P06-002"] + ["x"] * 15]
    _vr[1][14] = PREV_ANCHOR
    _vr[1][15] = "chain" + b5.SNAP188_FOLLOW
    _vr2 = build_vr(_vr, _t)
    assert len(_vr2) - 1 == 2
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(SNAP189_FOLLOW)
    assert _vr2[2][0] == "VAL-P10-0009" and _vr2[2][10] == "PASS"
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: the spent VAL-P06-002 follow accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # build_sh/bt/pt row-count arithmetic (synthetic)
    _sh = [["h"] * 14] + [[PREV_SESSION] + ["x"] * 13]
    assert len(build_sh(_sh, _t)) - 1 == 2
    _bt = [["h"] * 16] + [["P10-B5"] + ["x"] * 15]
    assert len(build_bt(_bt)) - 1 == 2
    _pt = [["h"] * 15] + [["P10-B5"] + ["x"] * 14]
    assert len(build_pt(_pt, _t)) - 1 == 2
    # build_ck: unchanged 8-id set + guards + pointer move, status kept (synthetic)
    _ck = {"status": MF_STATUS, "last_session_id": PREV_SESSION,
           "current_batch_id": "P10-B5", "current_phase": MF_STATUS,
           "current_module_id": "MOD-011",
           "last_completed_task_id": "P10-B5", "last_checkpoint_time": PREV_ANCHOR,
           "notes": "lead" + CK_B3_PREFIX + "mid" + CK_B4_PREFIX + "m2" + CK_B5_PREFIX,
           "open_issue_ids": EXPECTED_OPEN,
           "next_session_plan": b5.CK_B5_NEXT_PLAN}
    _ck2 = build_ck(_ck, _t)
    assert _ck2["open_issue_ids"] == EXPECTED_OPEN \
        and _ck2["last_session_id"] == SESSION \
        and _ck2["status"] == MF_STATUS and _ck2["current_phase"] == MF_STATUS \
        and _ck2["notes"].endswith(CK_B6_NOTE) \
        and _ck2["next_session_plan"] == CK_B6_NEXT_PLAN
    # build_mf: status kept + notes append + guards (synthetic manifest)
    _mf = {"status": MF_STATUS, "binary_id": BINARY_ID,
           "notes": "lead" + MF_B3_PREFIX + "m1" + MF_B4_PREFIX + "m3" + MF_B5_PREFIX}
    _mf2 = build_mf(_mf, _t)
    assert _mf2["status"] == MF_STATUS and _mf2["notes"].endswith(MF_B6_NOTE)
    _mf_spent = {"status": MF_STATUS, "binary_id": BINARY_ID,
                 "notes": "lead" + MF_B3_PREFIX + "m1" + MF_B4_PREFIX
                          + "m3" + MF_B5_PREFIX + MF_B6_NOTE}
    try:
        build_mf(_mf_spent, _t)
        sys.exit("SELF-TEST FAIL: the spent mf paragraph accepted")
    except SystemExit as e:
        if "already present" not in str(e):
            raise
    _mfbad = {"status": "DRIFTED", "binary_id": BINARY_ID,
              "notes": "lead" + MF_B3_PREFIX + "m1" + MF_B4_PREFIX + "m3" + MF_B5_PREFIX}
    try:
        build_mf(_mfbad, _t)
        sys.exit("SELF-TEST FAIL: the drifted mf status accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # bump_snap_row: happy + spent guards (synthetic row)
    with tempfile.TemporaryDirectory() as td:
        _snap = os.path.join(td, "snap.json")
        open(_snap, "wb").write(b'{"rows_total": 4279, "result": "PASS"}')
        _r36 = ["ART-P06-036", "T", "B", "", "", "REG", SNAP, "JSON",
                "1650", "0" * 64, "188", PREV_ANCHOR, PREV_SESSION,
                "desc" + b5.SNAP188_DESC, "VERIFIED", ""]
        _r = bump_snap_row(_r36[:], _snap, _t)
        assert _r[10] == "189" and _r[11] == _t and _r[12] == SESSION \
            and _r[13].endswith(SNAP189_DESC)
        _r36_bad = _r36[:]; _r36_bad[10] = "189"
        try:
            bump_snap_row(_r36_bad, _snap, _t)
            sys.exit("SELF-TEST FAIL: the spent snap bump accepted")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
    print("SELF-TEST PASS: copy renderer deterministic + drifted-source and "
          "missing-source refusals; build_registry four copies+self five appends "
          "with per-row format pins; build_evreg row shape; build_vr follow+append "
          "and spent refusal; build_sh/bt/pt arithmetic; build_ck pointer-move "
          "guards with the status kept; build_mf status-kept notes append + "
          "spent/drifted refusals; bump_snap_row v188->v189 happy+spent")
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
