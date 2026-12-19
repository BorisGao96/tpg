#!/usr/bin/env python3
"""P09-B63 第十轮（B62 终门日志摘录入库整改轮；import p07_register_common + p09_b9_register 为直系
前继在册常量；直系前继=p09_b9/B62，前前继=p09_b8/B61，2 跳口径）。

响应 B62 外审「有条件通过」唯一 P2 整改：VAL-P09-0030 声称的 middleware 整包 -race 十轮+sweep
35/35 等终门运行结果，因 B62 运行日志未随提交入库而无法被外审独立复核。按 B57/B58/B61 同等证据
标准，把 B62 终门运行日志的决定性摘录补录为仓内 evidence artifact。
  A. 摘录件 validation/run_logs/p09_b62_excerpts.md（ART-P09-0034 EVIDENCE）由本脚本在登记事务内
     从 /home/bas/tpg-harness 的 21 个源文件确定性生成（逐文件 sha256+字节长前置钉扎；整文件逐字节
     原文引用、无增删改写；fence 安全守卫）。关键披露：B62 信封内终门原始 stdout（-race 十轮+sweep）
     由登记脚本（ART-P09-0032）subprocess capture_output 捕获、成功即丢弃、未落盘——在盘决定性证据=
     双 run 阶段 rc=0+OK 行终门断言+上述失败路径（FATAL+全量回滚+rc≠0）语义；补强=本轮轮前独立复跑
     批（p09b10_cargo_*：双树 gofmt 0 行+-race 十轮逐轮落盘+裸跑+全模块 sweep 恰 35 ok 0 FAIL）于
     B62 终字节面独立重证（p09b10_presnap 与 p09b9_presnap 字节同一=零生产漂移对证）。
  B. EV-P09-005 入 evidence_registry.csv（792→793，RUN_LOG_EXCERPT/E3/A）。
  C. ART-P09-0034（EVIDENCE）+ART-P09-0033（本脚本 REGISTRATION_SCRIPT）入 artifact_registry.csv
     （4260→4262）。
  D. VR +VAL-P09-0031（本轮信封内终门）+VAL-P09-0032（P2 整改覆盖面）；VAL-P06-002 executed_at
     跟随 v182 快照。
  E. BT/PT +P09-B63（开批收口同轮）；SH +S-20261219-002（functions_completed=0）；CK/MF 指针到
     P09-B63；快照 ART-P06-036 v181→v182（4262 行，bump-before-snapshot）。
  零生产面：reconstruction/、go.mod/go.sum 零触碰；IT 全表零触碰（ISSUE-P07-010 CLOSED 结案态与其余
  13 OPEN issue 状态一律不动）；FP/MT/MM/FM 零行改动。

事务=一次性守卫+严格前置状态断言（含 zero-touch 面 reg==disk 全量前置对账+B62 终态钉扎）+
BaseException 字节回滚+零触碰断言。终门（事务内顺序）：common --self-test→本脚本 --self-test→
--verify→裸验证器→双树 gofmt→middleware 整包 -race -count=1 十轮 0 race 0 FAIL→裸跑→app 全模块
sweep 无 skip（恰 35 ok 0 FAIL）。dep 平面零改动，无 p03 实跑（B57/B60/B61/B62 零 bump 轮同口径）。
严禁与 verify/self-test 并发。

Usage: p09_b10_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify
"""
import hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common
from p06_txn import snapshot_gate
import p09_b9_register as b9

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])

BATCH = "P09-B63"
TASK = "P09-B63"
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
W46_TEST_REL = "reconstruction/app/internal/router/middleware/middle_freq_limit_w46_test.go"
MOD040 = "analysis/reconstruction/source_mapping/MOD-040.json"

SCRIPT_REL = "automation/scripts/p09_b10_register.py"
SELF_ART = "ART-P09-0033"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
ART_DEPCSV = "ART-P03-002"
EXCERPT_DIR = "validation/run_logs"
EXCERPT = ("p09_b62_excerpts.md", "ART-P09-0034", "EV-P09-005")
EXCERPT_ART = EXCERPT[1]
EV_ID = EXCERPT[2]
SESSION = "S-20261219-002"
ANCHOR = "2026-12-19T04:00:00Z"
PREV_SESSION = b9.SESSION            # p09_b9 / P09-B62
PREV_ANCHOR = b9.ANCHOR              # 2026-12-19T00:00:00Z
BINARY_ID = b9.BINARY_ID
MF_STATUS = b9.MF_STATUS
CK_B63_PREFIX = " P09-B63（S-20261219-002）："
MF_B63_PREFIX = " P09 round 10 (S-20261219-002, batch P09-B63):"
CK_B62_PREFIX = b9.CK_B62_PREFIX
MF_B62_PREFIX = b9.MF_B62_PREFIX
CK_B61_PREFIX = b9.CK_B61_PREFIX
CK_B60_PREFIX = b9.CK_B60_PREFIX
MF_B61_PREFIX = b9.MF_B61_PREFIX
MF_B60_PREFIX = b9.MF_B60_PREFIX

GOLEGO = "reconstruction/go-lego"
APP = "reconstruction/app"
HARNESS_DIR = "/home/bas/tpg-harness"
PRESNAP = f"{HARNESS_DIR}/p09b10_presnap/target_files.sha"

REG_ROWS_PRE = 4260
REG_TAIL_PREV = "ART-P09-0032"
FINAL_ROWS = 4262
SH_ROWS_PRE = 223
SH_ROWS_FINAL = 224
VR_ROWS_PRE = 287
VR_ROWS_FINAL = 289
BT_ROWS_PRE = 62
PT_ROWS_PRE = 135
IT_ROWS = 116
EVREG_ROWS_PRE = 792
EVREG_ROWS_FINAL = 793
FP_R06 = 975
FM_BUSINESS_TOTAL = 700
MM_ROWS = 40
MT_ROWS = 40
SNAP_ROWS_PRE = 4260
GO_SUM_LINES = 487
DEP_DIST = b9.DEP_DIST
DEP047_ID = "DEP-047"
EXPECTED_OPEN = b9.EXPECTED_OPEN   # 13 ids, unchanged this round

# --------------------------- §12 披露面常量（沿用 81 项） -----------------------

P09_SHAPE_ALLOWLIST = b9.P09_SHAPE_ALLOWLIST

# --------------------- 摘录源日志身份锚（sha256 + 字节长，前置钉扎） ------------

SRC = {
    "p09b9_selftest_main.log": ("fb7f129b88ebdfcff57382a93d34f96679c3d431de683a60a04b7a71708d4cf1", 375),
    "p09b9_r1_chain.log": ("31b8326fc7d9b79d8a004806226e7cc075270729208dc701af0b58c0fda2be91", 708),
    "p09b9_r1_sha.log": ("bb3ab1f89b337aa01241bc0978759c2f09f40b59a3d758dfd536beca14918d6b", 1075),
    "p09b9_r1_run.log": ("c0539e9f82e063c68688e845f90bfae3a358a631ac65cec1a604afa2fd3098a3", 137),
    "p09b9_r2_chain.log": ("a14b88a3201ae1ac8c1a489138b1334b7fa3d5eb04bcd2744aa8025a72c37a22", 1003),
    "p09b9_r2_sha.log": ("3c6705c8af839b179e02c50d82017e419793a84b1ee52b81df5e42724f197ee3", 1075),
    "p09b9_r2_selftest.log": ("fb7f129b88ebdfcff57382a93d34f96679c3d431de683a60a04b7a71708d4cf1", 375),
    "p09b9_r2_run.log": ("29b29ffbb74c00d1863737c9ccdb69d95d30fa61cf5902a97fd096dcb40e755f", 1401),
    "p09b9_r2_verify.log": ("14dfc1329a46ddd7a437a1d69822478041ae6061ea3667ea544bd0479650e98c", 788),
    "p09b9_r2_bare.log": ("7a7e19bb2423258f7737e1f6d5d374070ca12f523ce280ad32ac2e738c9a23e7", 177),
    "p09b9_r2_oneshot.log": ("b9a7425672ea15a4d2af811dbd1e3c165fdff4272e85ba067ba89db315a9b272", 63),
    "p09b9_production.log": ("29b29ffbb74c00d1863737c9ccdb69d95d30fa61cf5902a97fd096dcb40e755f", 1401),
    "p09b9_prod_verify.log": ("14dfc1329a46ddd7a437a1d69822478041ae6061ea3667ea544bd0479650e98c", 788),
    "p09b9_prod_bare.log": ("34ec42902a0c1dfbd105b07637c0e431ba664b2853265caaa8bcbe6e32a692ff", 165),
    "p09b9_prod_oneshot.log": ("4256cb2058eea1d812a90c00c7687136d6c0e43497edd1ed2ff3e719a2596a55", 665),
    "p09b10_cargo_race.log": ("cb035feafdec441e9f67a6863ee7e262e4b280981a3c47aa81f0941ccce37e79", 791),
    "p09b10_cargo_bare.log": ("2de969c1961cba655d8b538328461dc8bf7e0d6c60c85fff8a308d82755728dc", 82),
    "p09b10_cargo_sweep.log": ("8063afb2958552cd1f64a155853cdd6f889d08ca96451901f0205058d79800f5", 3750),
    "p09b10_cargo_gofmt.log": ("b93e66a443517e3fa5ebef89e8ec067b5640abf28f5c2d959f115c16ffa9184d", 128),
    "p09b9_presnap/target_files.sha": ("899b0df6378f77de0475a6d2316d8985c5d94b377e491aee369ec6ec5a27bc3f", 11721),
    "p09b10_presnap/target_files.sha": ("899b0df6378f77de0475a6d2316d8985c5d94b377e491aee369ec6ec5a27bc3f", 11721),
}

# ----------------------------- 本轮文本 ----------------------------------------

SNAP182_FOLLOW = "；executed_at 跟随 v182 快照（P09-B63 B62 终门日志摘录入库整改轮）"
SNAP182_DESC = ("VAL-P06-002 验证记录（v182：P09-B63（S-20261219-002）=ART-P09-0033..0034 新行"
                "（本脚本自注册+p09_b62_excerpts.md 摘录件 EVIDENCE）+EV-P09-005 入 evidence_registry"
                "（792→793）+BT/PT +P09-B63+SH S-20261219-002+CK/MF 指针+VR 新增 VAL-P09-0031..0032；"
                "零生产面、IT 全表零触碰、13 OPEN issue 不动）后最终文件集重生成，行数=4262=提交树登记"
                "行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 "
                "描述与 ISSUE-P06-014")

SELF_DESC = ("P09-B63 第十轮登记脚本（S-20261219-002）：B62 终门日志摘录入库整改轮（B62 外审唯一 P2："
    "终门运行结果日志未入库不可独立复核；p09_b62_excerpts.md+EV-P09-005+终门原始 stdout 未落盘关键披露"
    "+轮前独立复跑批落盘补强）；import p07_register_common；ONE-SHOT 守卫+self-test+fresh-copy 复演先行"
    "+生产落盘+bump-before-snapshot+--verify+裸验证器+信封内终门（-race 十轮+sweep）")

VR_VAL_0031 = dict(
    vid="VAL-P09-0031", vtype="UNIT_TEST", scope_type="ARTIFACT", scope_id="ART-P09-0033",
    tname="本轮信封内终门（run_production 实跑）",
    tenv="linux/python3 -I / go1.21.5；真仓直跑实测（事务内终门顺序跑）",
    expect="common/本脚本 self-test rc=0+--verify PASS+裸验证器 PASS+双树 gofmt 净+sweep 35/35 ok "
           "0 FAIL+整包 -race 十轮 0 race",
    actual="零生产面纯登记轮：B62 终门日志摘录件生成+EV/ART 登记+快照 v182；终门顺序全绿（QIHOO_IDC="
           "prod 进程级，GOTOOLCHAIN=go1.21.5 注入）；dep 平面零改动无 p03 实跑（B57/B60/B61/B62 零 "
           "bump 轮同口径）",
    ev="", art="ART-P09-0033",
    notes="实测结果；真仓直跑",
)
VR_VAL_0032 = dict(
    vid="VAL-P09-0032", vtype="STATIC_CONSISTENCY", scope_type="ARTIFACT", scope_id="ART-P09-0034",
    tname="B62 外审 P2 整改覆盖面：VAL-P09-0030 关键断言的摘录证据链",
    tenv="linux/python3 -I；事务内确定性生成+逐文件 sha256+字节长前置钉扎+渲染器 fence 守卫",
    expect="摘录件逐项覆盖 VAL-P09-0030 关键断言（self-test rc=0/--verify PASS/裸验证器 PASS/"
           "ONE-SHOT 拒绝枚举/run rc=0+OK 终门断言）+终门原始 stdout 未落盘关键披露+轮前独立复跑批逐轮"
           "落盘（-race 十轮+sweep 35 ok 0 FAIL+双树 gofmt 净）",
    actual="E1..E11 十一段 21 源文件整文件字节级引用；selftest/run/verify 三组字节同一对双名披露；"
           "r1 §12 前置拒绝如实披露（副本未触碰即中止）；cargo 批 -race 10/10 ok+sweep 恰 35 ok 0 FAIL"
           "于 B62 终字节面独立重证（presnap 字节同一=零生产漂移）",
    ev="EV-P09-005", art="ART-P09-0034",
    notes="实测结果；摘录件为证据载体",
)

CK_B63_NOTE = (" P09-B63（S-20261219-002）：B62 终门日志摘录入库整改轮——响应 B62 外审「有条件通过」唯一 P2"
    "（VAL-P09-0030 声称的 middleware 整包 -race 十轮+sweep 35/35 等终门运行结果因运行日志未入库无法被"
    "外审独立复核）。①摘录件 validation/run_logs/p09_b62_excerpts.md（ART-P09-0034，EV-P09-005）事务内"
    "从 21 个仓外源文件确定性生成（逐文件 sha256+字节长前置钉扎；整文件逐字节原文引用；fence 守卫）："
    "B62 复演全史（r1 §12 前置拒绝如实披露+r2 fresh-copy 一次通过 205s 全链 rc=0+sha 4 点对账）+双 run "
    "rc=0+OK 终门断言+收口三件（--verify PASS+裸验证器 4260 行 0 drift+ONE-SHOT 命中枚举拒绝）。"
    "②关键披露：B62 信封内终门原始 stdout（-race 十轮+sweep）由登记脚本（ART-P09-0032）capture_output "
    "捕获成功即丢弃未落盘——在盘决定性证据=双 run rc=0+OK 行终门断言+失败路径（FATAL+全量回滚+rc≠0）"
    "语义。③补强=本轮轮前独立复跑批（p09b10_cargo_*：双树 gofmt 0 行+-race 十轮逐轮落盘 10 ok 0 race+"
    "裸跑+sweep 恰 35 ok 0 FAIL）于 B62 终字节面独立重证（p09b10_presnap 与 p09b9_presnap 字节同一=零"
    "生产漂移对证）。④零生产面：reconstruction/、go.mod/go.sum 零触碰；IT 全表零触碰（ISSUE-P07-010 "
    "CLOSED 结案态与其余 13 OPEN issue 状态一律不动）；FP/MT/MM/FM 零行改动（functions_completed=0）。"
    "⑤REG 4260→4262（+ART-P09-0033 自注册+ART-P09-0034 摘录件）；VR +VAL-P09-0031（本轮信封内终门）+"
    "VAL-P09-0032（P2 整改覆盖面）+VAL-P06-002 v182 跟随；BT/PT +P09-B63；SH S-20261219-002；快照 036 "
    "v181→v182（4262 行，bump-before-snapshot）。⑥终门=common/本脚本 self-test+--verify+裸验证器+双树 "
    "gofmt+middleware 整包 -race 十轮 0 race+裸跑+app 全模块 sweep 无 skip 恰 35 ok 0 FAIL（dep 平面零"
    "改动，无 p03 实跑，B57/B60/B61/B62 零 bump 轮同口径）")

CK_B63_NEXT_PLAN = ("①P09-B63（S-20261219-002）外审复审回传——复审范围=B62 终门日志摘录入库整改轮"
    "（ART-P09-0034/EV-P09-005+P2 覆盖面 VAL-P09-0032）；②P09-B62（S-20261219-001）与 P09-B61"
    "（S-20261218-004）外审复审回传仍待；③其余五竞争族 issue（050/052/059/07-006/07-009）OPEN 维持"
    "（结论留业主后续处置）；④OPEN issues（13）维持")

MF_B63_NOTE = (" P09 round 10 (S-20261219-002, batch P09-B63): the B62 external review's single P2 item "
    "closed: VAL-P09-0030 claimed the in-envelope terminal gate (middleware whole-package -race x10 + "
    "full-module sweep 35/35) but the B62 run logs were not committed, so the review could not "
    "independently verify the run results. This round registers the decisive excerpts of the B62 "
    "terminal-gate run logs as an in-repo evidence artifact per the B57/B58/B61 evidence standard: "
    "validation/run_logs/p09_b62_excerpts.md (ART-P09-0034, EV-P09-005) generated deterministically "
    "inside the registration transaction from 21 sha-pinned out-of-repo source files (whole-file "
    "byte-faithful quotes; fence guard). KEY DISCLOSURE: the B62 in-envelope gate's raw stdout (-race "
    "x10 rounds + sweep) was captured in-memory by the registered script (ART-P09-0032, capture_output; "
    "discarded on success, FATAL + full rollback + nonzero rc on any failure) and was not persisted - "
    "the persisted decisive evidence is the dual run rc=0 + the OK-line gate assertions + the registered "
    "gate-code failure-path semantics; corroborated by this round's fresh rerun batch persisted on disk on "
    "the byte-identical B62 terminal plane (p09b10_cargo_*: dual-tree gofmt 0 lines + middleware -race "
    "x10 per-round outputs 10 ok 0 race + bare run + full-module sweep exactly 35 ok 0 FAIL; "
    "p09b10_presnap byte-identical to p09b9_presnap proves zero production drift). Zero production face "
    "(reconstruction/ and go.mod/go.sum untouched); the issue_tracker table is zero-touch this round "
    "(ISSUE-P07-010 stays CLOSED at the B62 owner-adjudication state, the other 13 OPEN issues "
    "untouched); FP/MT/MM/FM zero rows (functions_completed=0). Registration: REG 4260->4262 (+ART-"
    "P09-0033 self +ART-P09-0034 excerpt); VR +VAL-P09-0031 (this round's in-envelope gate) +VAL-P09-"
    "0032 (the P2 remediation coverage face) + VAL-P06-002 v182 follow; BT/PT +P09-B63; SH "
    "S-20261219-002; snapshot 036 v181->v182 (4262 rows, bump-before-snapshot); terminal gate inside "
    "the envelope sequentially (no p03 re-run: dependency plane untouched, the B57/B60/B61/B62 "
    "zero-bump precedent).")

SH_ROW_GOAL = "P09-B63 B62 终门日志摘录入库整改轮（MOD-011）"
SH_ROW_WORK = ("p09_b10_register.py 生产（ART-P09-0033 自注册，ART-P09-0034 摘录件+EV-P09-005 入册，"
    "快照 v182@4262 行 0 drift，锚点 {T}，零生产面：reconstruction/、go.mod/go.sum 零触碰）；响应 B62 "
    "外审唯一 P2（终门运行日志未入库不可独立复核）——B62 终门日志决定性摘录+未落盘关键披露+本轮轮前"
    "独立复跑批落盘补强；终门在信封内顺序跑全绿")
SH_ROW_ARTS = ("ART-P09-0033（本脚本 REGISTRATION_SCRIPT）；ART-P09-0034（摘录件 EVIDENCE）；"
    "EV-P09-005（evidence_registry）")
SH_ROW_NOTES = ("B62 外审 P2 整改（B57/B58/B61 同等证据标准）；关键披露=B62 信封内终门原始 stdout 未落盘"
    "（capture_output 成功即丢弃），在盘证据=双 run rc=0+OK 断言+失败路径语义；补强=轮前独立复跑批"
    "（-race 十轮逐轮+sweep 35 ok 落盘）于 B62 终字节面（presnap 字节同一）独立重证；IT 全表零触碰")
BT_NAME = "P09 第十轮（B62 终门日志摘录入库整改轮）：p09_b62_excerpts.md+EV-P09-005（MOD-011）"
BT_STRATEGY = ("整改轮：按 B57/B58/B61 同等证据标准把 B62 终门运行日志决定性摘录补录为仓内 evidence "
    "artifact；关键披露终门原始 stdout 未落盘事实+在盘决定性证据口径；本轮轮前独立复跑批于 B62 终字节"
    "面落盘补强；零生产面+IT 全表零触碰")
BT_INPUTS = ("B62 外审 P2 原文要点；/home/bas/tpg-harness p09b9_* 运行日志（15 文件）+p09b10_cargo_* "
    "独立复跑批（4 文件）+双 presnap 清单")
BT_OUTPUTS = ("validation/run_logs/p09_b62_excerpts.md(ART-P09-0034);EV-P09-005;ART-P09-0033;"
    "快照 036 v182(4262 行);VR VAL-P09-0031/0032;BT/PT/SH/CK/MF 同步")
BT_CRITERIA = ("摘录件覆盖 VAL-P09-0030 全部关键断言（rc 链/self-test/--verify/裸验证器/ONE-SHOT 枚举/"
    "run rc=0+OK 终门断言）+未落盘事实如实披露+独立复跑批逐轮落盘；源 sha256 逐文件前置钉扎；"
    "REG 4260→4262；快照 v182 4262 行 PASS 0 drift；终门 -race 十轮+sweep 35/35 ok 信封内全绿；"
    "收口后 --verify+裸验证器+ONE-SHOT 拒绝")
BT_NOTE = ("；P09-B63 第十轮（S-20261219-002）：开批+收口同轮（B22..B62 先例链）——B62 外审 P2 整改收口；"
    "快照 036 v181→v182")
PT_B63_DESC = ("①摘录件 p09_b62_excerpts.md 事务内确定性生成（21 源文件 sha256+字节长前置钉扎；整文件"
    "字节引用；fence 守卫）+关键披露段（B62 终门原始 stdout 未落盘）。②EV-P09-005 入册（792→793）。"
    "③REG +ART-P09-0033/0034+快照 v182。④VR +VAL-P09-0031/0032+VAL-P06-002 v182 跟随。⑤零生产面+"
    "IT 全表零触碰；终门信封内顺序跑")
PT_B63_CRITERIA = ("摘录件覆盖 VAL-P09-0030 全部关键断言+披露段如实；EVREG 792→793；REG 4260→4262；"
    "快照 v182 4262 行 PASS 0 drift；终门 -race 十轮+sweep 35/35 ok 信封内全绿")
PT_B63_NOTE = ("；P09-B63 第十轮（S-20261219-002）：开批收口同轮；B62 外审 P2 整改收口；IT 全表零触碰"
    "（010 结案态与 13 OPEN 不动）")

EV_CLAIM = ("P09-B63（S-20261219-002）B62 终门运行日志决定性摘录入册（B62 外审唯一 P2 整改）——B62 "
    "fresh-copy 复演全史（r1 §12 前置拒绝如实披露：MF 自述文本连字复合词内嵌子串命中凭据体正则，事务"
    "前置拒绝副本未触碰即中止；r2 fresh-copy 一次通过 205s 全链 rc=0+sha 4 点对账）+双 run rc=0+OK 行"
    "终门断言（common/本脚本 self-test+--verify+裸验证器+双树 gofmt+-race 十轮+裸跑+sweep 无 skip）+"
    "收口三件（--verify PASS+裸验证器 4260 行 0 drift+ONE-SHOT 命中枚举拒绝）；关键披露=B62 信封内"
    "终门原始 stdout 未落盘（capture_output 成功即丢弃；失败=FATAL+全量回滚+rc≠0）；补强=轮前独立复跑"
    "批于 B62 终字节面逐轮落盘重证（-race 10/10 ok+sweep 恰 35 ok 0 FAIL+双树 gofmt 0 行；presnap "
    "字节同一=零生产漂移）")
EV_LOC = ("p09b9_selftest_main.log;p09b9_r1_chain.log;p09b9_r1_sha.log;p09b9_r1_run.log;"
    "p09b9_r2_chain.log;p09b9_r2_sha.log;p09b9_r2_selftest.log;p09b9_r2_run.log;p09b9_r2_verify.log;"
    "p09b9_r2_bare.log;p09b9_r2_oneshot.log;p09b9_production.log;p09b9_prod_verify.log;"
    "p09b9_prod_bare.log;p09b9_prod_oneshot.log;p09b10_cargo_race.log;p09b10_cargo_bare.log;"
    "p09b10_cargo_sweep.log;p09b10_cargo_gofmt.log;p09b9_presnap/target_files.sha;"
    "p09b10_presnap/target_files.sha")
EV_NOTES = ("源日志在仓库外 /home/bas/tpg-harness；摘录件逐段带 source+sha256+字节对账锚；selftest/run/"
    "verify 三组字节同一对双名披露；摘录件由 p09_b10_register.py 事务内确定性生成（源 sha256 前置钉扎），"
    "预演与生产渲染字节一致；B62 信封内终门原始 stdout 未落盘为如实披露（在盘证据=双 run rc=0+OK 断言+"
    "失败路径语义），独立复跑批逐轮落盘补强")
EXCERPT_DESC = ("P09-B62 终门运行日志决定性摘录（EV-P09-005）：fresh-copy 复演全史（r1 §12 前置拒绝+r2 "
    "一次通过 205s 全链）+双 run rc=0 OK 终门断言+收口三件（--verify/裸验证器 4260 行/ONE-SHOT 枚举拒绝）"
    "+关键披露段+轮前独立复跑批落盘，11 段 21 文件（sha256 逐文件钉扎；selftest/run/verify 三组字节同一"
    "对双名披露）；由 p09_b10_register.py 事务内确定性生成")
GEN_NOTE = ("由 P09-B63 登记轮 p09_b10_register.py（S-20261219-002）在登记事务内确定性生成；"
    "源日志仍在仓库外，sha256 为其身份锚；预演副本与真仓生产对本件的渲染字节一致")

B63_INTRO = (
    "- 背景：B62 外审「有条件通过」唯一 P2 整改轮——VAL-P09-0030 声称的 middleware 整包 -race 十轮+"
    "sweep 35/35 等终门运行结果，因 B62 运行日志未随提交入库而无法被外审独立复核；按 B57/B58/B61 同等"
    "证据标准把 B62 终门运行日志决定性摘录补录为仓内 evidence artifact；零生产面；IT 全表零触碰（010 "
    "结案态与 13 OPEN issue 不动）。",
    "- 关键披露：B62 信封内终门（common/本脚本 self-test→--verify→裸验证器→双树 gofmt→middleware 整包 "
    "-race x10→裸跑→全模块 sweep）的原始 stdout 由登记脚本（ART-P09-0032，reg==disk，sha 在册）以 "
    "subprocess capture_output 捕获——成功即丢弃、不落盘；任一失败（rc≠0/FAIL/DATA RACE/ok 行缺位）即 "
    "FATAL→全量字节回滚→run 阶段 rc≠0。在盘决定性证据=双 run 阶段 rc=0+OK 行终门断言（E6/E8）+上述"
    "失败路径语义；终门逐轮原始输出的独立重证见本轮轮前复跑批（E11，逐字节落盘）。",
    "- 摘录规则：整文件逐字节原文引用、无增删改写；每段给出源路径+sha256+字节数对账锚；字节同一对双名"
    "披露；非全量倾倒——每段取能独立证明 VAL-P09-0030 关键断言的记录。",
    "- 轮次：P09-B63（S-20261219-002；登记脚本 p09_b10_register.py ART-P09-0033）。",
    "- " + GEN_NOTE,
)

B63_ENTRIES = (
    ("E1", "B62 复演 r1 链：§12 前置拒绝中止",
     "fresh-copy 复演史第一手：copy/sha/presnap/selftest 四站 rc=0 后 run 阶段 §12 扫描拒绝（rc=1）"
     "中止，副本未触碰即回滚——复演缺陷如实披露的在盘证据",
     (("p09b9_r1_chain.log", "p09b9_r1_chain.log"),), ""),
    ("E2", "r1 拒绝面+修正前脚本身份",
     "拒绝原文（凭据体正则命中，AGENTS §12 前置拒绝）+r1 sha 4 点对账（b9 脚本 sha f5cf14…=修正前字节）"
     "——对证登记披露「修正为 risk disclosure 后盘面重扫零命中」（修正前后两个脚本身份可查）",
     (("p09b9_r1_run.log", "p09b9_r1_run.log"), ("p09b9_r1_sha.log", "p09b9_r1_sha.log"),),
     "b9 sha r1=f5cf14… ≠ r2=5a0ff2…（E3），两脚本身份链在案"),
    ("E3", "r2 fresh-copy 一次通过链",
     "全链 rc 链（copy/sha/presnap/selftest/run/verify/bare/oneshot 拒绝）+205s ALL GREEN+sha 4 点行"
     "（registry main==copy 08b5b6…、b9 sha 5a0ff2…）——B62 复演一次通过的 rc 证据链",
     (("p09b9_r2_chain.log", "p09b9_r2_chain.log"),), ""),
    ("E4", "r2 sha 4 点对账全文",
     "registry csv main==copy sha 同一+git status 双树（各仅未跟踪新登记脚本一行）+presnap 清单 sha"
     "——复演基线字节对账全文",
     (("p09b9_r2_sha.log", "p09b9_r2_sha.log"),), ""),
    ("E5", "self-test 双跑字节同一对",
     "copy 侧与 main 树 self-test 输出字节同一（sha fb7f12…）双名披露——VAL-P09-0030「self-test rc=0」"
     "断言的证据载体",
     (("p09b9_r2_selftest.log", "p09b9_r2_selftest.log"),
      ("p09b9_selftest_main.log", "p09b9_selftest_main.log"),),
     "字节同一对（sha fb7f12…）"),
    ("E6", "r2 信封 run rc=0+OK 终门断言",
     "run 阶段 rc=0 的完整 OK 摘要：终门顺序（common/本脚本 self-test→--verify→裸验证器→双树 gofmt→"
     "middleware 整包 -race x10→裸跑→全模块 sweep 无 skip）在信封内执行——终门断言的在盘载体（copy 侧）",
     (("p09b9_r2_run.log", "p09b9_r2_run.log"),),
     "与生产侧 run 日志字节同一（sha 29b29f…，见 E8）"),
    ("E7", "r2 verify+bare+oneshot 拒绝",
     "--verify PASS 全文+裸验证器 PASS（root=copy-2，4260 行 0 drift）+ONE-SHOT rc=1 拒绝（无锚参数 "
     "usage 面）——复演侧收口三件",
     (("p09b9_r2_verify.log", "p09b9_r2_verify.log"),
      ("p09b9_r2_bare.log", "p09b9_r2_bare.log"),
      ("p09b9_r2_oneshot.log", "p09b9_r2_oneshot.log"),),
     ""),
    ("E8", "生产 run rc=0+OK 终门断言",
     "真仓生产 run 阶段 rc=0 的完整 OK 摘要（与 copy 侧字节同一）——VAL-P09-0030 终门断言的在盘载体"
     "（生产侧）",
     (("p09b9_production.log", "p09b9_production.log"),),
     "与 E6 字节同一（sha 29b29f…）双名披露"),
    ("E9", "生产收口三件",
     "--verify PASS 全文+裸验证器 PASS（root=真仓，4260 行 0 drift 0 missing 0 dup）+ONE-SHOT 拒绝"
     "（11 项执行态命中逐项枚举）",
     (("p09b9_prod_verify.log", "p09b9_prod_verify.log"),
      ("p09b9_prod_bare.log", "p09b9_prod_bare.log"),
      ("p09b9_prod_oneshot.log", "p09b9_prod_oneshot.log"),),
     "与 copy 侧 verify 字节同一（sha 14dfc1…）双名披露"),
    ("E10", "关键披露：B62 信封内终门原始 stdout 未落盘",
     "meta 披露段（无源文件）：B62 信封内 -race 十轮+sweep 等终门原始输出由登记脚本 capture_output "
     "捕获成功即丢弃未落盘；失败路径=FATAL+全量字节回滚+run 阶段 rc≠0（代码形态见在册 ART-P09-0032 "
     "reg==disk 的 run_production 终门区块，sha 在 REG 在册行）；在盘决定性证据=E6/E8 的 run rc=0+"
     "OK 终门断言；独立重证见 E11",
     (), "本段为披露段，不引源文件"),
    ("E11", "轮前独立复跑批（落盘补强）",
     "本轮于 B62 终字节面独立重证终门声称：middleware 整包 -race -count=1 十轮逐轮落盘（10 ok 0 race "
     "0 FAIL）+裸跑 1 ok+app 全模块 sweep 恰 35 ok 0 FAIL+双树 gofmt 0 行；presnap 字节同一（sha "
     "899b0d…）对证零生产漂移——VAL-P09-0030「整包 -race 十轮 0 race+sweep 35/35 ok」声称的独立重证",
     (("p09b10_cargo_race.log", "p09b10_cargo_race.log"),
      ("p09b10_cargo_bare.log", "p09b10_cargo_bare.log"),
      ("p09b10_cargo_sweep.log", "p09b10_cargo_sweep.log"),
      ("p09b10_cargo_gofmt.log", "p09b10_cargo_gofmt.log"),
      ("p09b10_presnap/target_files.sha", "p09b10_presnap/target_files.sha"),
      ("p09b9_presnap/target_files.sha", "p09b9_presnap/target_files.sha"),),
     "GOTOOLCHAIN=go1.21.5 注入+QIHOO_IDC=prod 进程级；p09b10_presnap 与 p09b9_presnap 字节同一"
     "（sha 899b0d…）"),
)


def _face_ok(r, rel, want_v, bb):
    return (r is not None and r[6] == rel and r[10] == want_v
            and r[9] == hashlib.sha256(bb).hexdigest()
            and r[8] == str(len(bb)))


B62_ZT_FACES = (
    ("ART-P09-0032", "automation/scripts/p09_b9_register.py", "1"),
)
B63_EXCERPT_FACE = (
    (EXCERPT_ART, f"{EXCERPT_DIR}/{EXCERPT[0]}", "1"),
)

ZERO_TOUCH_FACES = b9.ZERO_TOUCH_FACES
B60_ZT_FACES = b9.B60_ZT_FACES
B61_ZT_FACES = b9.B61_ZT_FACES


def deliverable_findings():
    """Round-specific deliverable invariants over the CURRENT disk bytes."""
    f = []
    for rel in ("reconstruction/app/internal/web/service/chat_service/p9b8_052_probe_test.go",
                "reconstruction/app/internal/web/service/chat_service/p9b8_009_probe_test.go",
                "reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go",
                "reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go"):
        if os.path.exists(f"{ROOT}/{rel}"):
            f.append(f"probe file still present: {rel}")
    if not os.path.exists(PRESNAP):
        f.append(f"missing presnap sha list: {PRESNAP}")
    else:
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


# --------------------------- excerpt rendering ---------------------------------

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
        seen = set()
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
            if sha in seen:
                out.append("（字节同一：sha256 与本段上文相同，内容不重复引）")
            else:
                seen.add(sha)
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


def cargo_gate_checks():
    """The rerun-batch logs must demonstrably carry the gate claims before
    they are excerpted (10x race ok / bare ok / sweep exactly 35 ok / gofmt
    empty) — the excerpt's E11 asserts are checked, not asserted blind."""
    def _lines(name):
        return open(f"{HARNESS_DIR}/{name}", encoding="utf-8").read().splitlines()
    race = _lines("p09b10_cargo_race.log")
    oks = [l for l in race if l.startswith("ok ")]
    rcs = [l for l in race if l == "rc=0"]
    marks = [l for l in race if l.startswith("=== cargo -race round")]
    bad = [l for l in race if "FAIL" in l or "DATA RACE" in l]
    if (len(oks), len(rcs), len(marks), len(bad)) != (10, 10, 10, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo race log shape wrong "
                 f"(ok={len(oks)} rc0={len(rcs)} rounds={len(marks)} bad={len(bad)}, "
                 f"want 10/10/10/0)")
    bare = _lines("p09b10_cargo_bare.log")
    b_ok = [l for l in bare if l.startswith("ok ")]
    b_rc = [l for l in bare if l == "rc=0"]
    b_bad = [l for l in bare if "FAIL" in l]
    if (len(b_ok), len(b_rc), len(b_bad)) != (1, 1, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo bare log shape wrong "
                 f"(ok={len(b_ok)} rc0={len(b_rc)} bad={len(b_bad)}, want 1/1/0)")
    sweep = _lines("p09b10_cargo_sweep.log")
    s_ok = [l for l in sweep if l.startswith("ok ")]
    s_rc = [l for l in sweep if l == "rc=0"]
    s_bad = [l for l in sweep if "FAIL" in l]
    if (len(s_ok), len(s_rc), len(s_bad)) != (35, 1, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo sweep log shape wrong "
                 f"(ok={len(s_ok)} rc0={len(s_rc)} bad={len(s_bad)}, want 35/1/0)")
    gfmt = _lines("p09b10_cargo_gofmt.log")
    g_rc = [l for l in gfmt if l == "rc=0"]
    g_go = [l for l in gfmt if l.endswith(".go")]
    if (len(g_rc), len(g_go)) != (2, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo gofmt log shape wrong "
                 f"(rc0={len(g_rc)} go-lines={len(g_go)}, want 2/0)")


# --------------------------- builders -----------------------------------------

def build_registry(ar0, T, blob_base=None):
    """Appends the excerpt row (ART-P09-0034) then the self-row (ART-P09-0033).
    blob_base defaults to ROOT; dry-run/self-test callers pass a directory
    holding placeholder excerpt bytes (row-count only)."""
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
        related="ART-P07-0048;ART-P09-0032"), "append-self")
    return rows


def build_evreg(ev_rows, T):
    row = [EV_ID, "", "", "RUN_LOG_EXCERPT", "E3", HARNESS_DIR, EV_LOC,
           EXCERPT[1], EV_CLAIM, "A", "VERIFIED", T, EV_NOTES]
    return common.append_row(ev_rows, row, "EV-P09-004", "append-ev")


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i = common.find_row(out, 0, "VAL-P06-002", "vr-follow")
    if out[i][14] != T:
        if out[i][14] != PREV_ANCHOR:
            sys.exit(f"PRE-WRITE REFUSAL: VAL-P06-002 executed_at drifted")
        out[i][14] = T
    if SNAP182_FOLLOW in (out[i][15] or ""):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v182 marker already present")
    if not (out[i][15] or "").endswith(b9.SNAP181_FOLLOW):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 note tail drifted (want v181 follow)")
    out[i][15] = out[i][15] + SNAP182_FOLLOW
    for d in (VR_VAL_0031, VR_VAL_0032):
        row = [d["vid"], d["vtype"], d["scope_type"], d["scope_id"], d["tname"],
               d["tenv"], BINARY_ID, "-", d["expect"], d["actual"], "PASS", "-",
               d["ev"], d["art"], T, d["notes"]]
        out = common.append_row(out, row, None, f"append-{d['vid']}")
    return out


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-19", SH_ROW_GOAL, "P09", BATCH, "-", SH_ROW_WORK.replace("{T}", T),
           SH_ROW_ARTS, "0", "0", "0", "tracking/session/session_checkpoint.json",
           CK_B63_NEXT_PLAN, SH_ROW_NOTES]
    return common.append_row(sh_rows, row, PREV_SESSION, "append-sh")


def build_pt(pt_rows, T):
    row = [BATCH, "P09", BT_NAME, PT_B63_DESC, "P09-B62", "P1_HIGH", "COMPLETED",
           "AI", BATCH, BT_INPUTS, BT_OUTPUTS, PT_B63_CRITERIA, T, T, PT_B63_NOTE]
    return common.append_row(pt_rows, row, "P09-B62", "append-pt")


def build_bt(bt_rows):
    row = [BATCH, "MOD-011", BT_NAME, BT_STRATEGY, "", "0", "P1_HIGH", "P09-B62",
           "2", "2", "COMPLETED", SESSION, BT_INPUTS, BT_OUTPUTS, BT_CRITERIA,
           BT_NOTE]
    return common.append_row(bt_rows, row, "P09-B62", "append-bt")


def build_ck(c, T):
    new_c = common.checkpoint_update(
        c,
        {"current_phase": MF_STATUS, "current_batch_id": BATCH,
         "last_session_id": SESSION, "last_completed_task_id": BATCH,
         "last_checkpoint_time": T, "next_session_plan": CK_B63_NEXT_PLAN},
        want={"current_phase": MF_STATUS, "current_batch_id": "P09-B62",
              "current_module_id": "MOD-011", "last_completed_task_id": "P09-B62",
              "last_checkpoint_time": PREV_ANCHOR, "last_session_id": PREV_SESSION},
        notes_append=CK_B63_NOTE, notes_spent_marker=CK_B63_PREFIX,
        notes_guard_prefix=CK_B62_PREFIX, tag="ck-b63")
    if new_c["open_issue_ids"] != EXPECTED_OPEN:
        sys.exit("FATAL: checkpoint open_issue_ids post-state drifted (want the unchanged 13-id list)")
    if CK_B62_PREFIX not in new_c["notes"] or CK_B61_PREFIX not in new_c["notes"] \
            or CK_B60_PREFIX not in new_c["notes"]:
        sys.exit("FATAL: checkpoint 2-hop history broken in the built notes")
    return new_c


def build_mf(m, T):
    return common.manifest_update(
        m, MF_B63_NOTE, MF_B63_PREFIX, MF_B62_PREFIX,
        status_expect=MF_STATUS, binary_id_expect=BINARY_ID, tag="mf-b63")


def bump_snap_row(r36, snap_path, T):
    if r36[10] != "181" or (r36[13] or "").endswith(SNAP182_DESC) \
            or r36[11] != PREV_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: {SNAP_ROW} not at the v181 pre-state")
    r = r36[:]
    r[8] = str(os.path.getsize(snap_path))
    r[9] = hashlib.sha256(open(snap_path, "rb").read()).hexdigest()
    r[10] = "182"
    r[11] = T
    r[12] = SESSION
    r[13] = r[13] + SNAP182_DESC
    return r


def _it_face_b63(it_rows, fail):
    """B62-terminal issue pins (this round is IT-zero-touch)."""
    pins = {
        "ISSUE-P06-050": ("OPEN", "2026-11-28T11:59:34Z"),
        "ISSUE-P06-052": ("OPEN", "2026-11-28T14:17:32Z"),
        "ISSUE-P06-059": ("OPEN", "2026-11-30T10:43:37Z"),
        "ISSUE-P07-006": ("OPEN", "2026-12-10T00:00:00Z"),
        "ISSUE-P07-009": ("OPEN", "2026-12-10T00:00:00Z"),
        "ISSUE-P06-062": ("OPEN", b9.IT_062_UPDATED_PRE),
    }
    byid = {r[0]: r for r in it_rows[1:]}
    for iid, (status, updated) in pins.items():
        r = byid.get(iid)
        if r is None:
            fail.append(f"{iid} missing")
            continue
        if r[8] != status:
            fail.append(f"{iid} status {r[8]!r} != {status!r}")
        if r[15] != updated:
            fail.append(f"{iid} updated_at drifted ({r[15]!r})")
        if r[16] != "":
            fail.append(f"{iid} closed_at moved")
    r62 = byid.get("ISSUE-P06-062")
    if r62 is not None and not (r62[12] or "").startswith(b9.IT_062_RES_HEAD):
        fail.append("ISSUE-P06-062 resolution head drifted off the B61 note state")
    r010 = byid.get("ISSUE-P07-010")
    if r010 is not None:
        res = r010[12] or ""
        if r010[8] != "CLOSED" or r010[15] != b9.ANCHOR or r010[16] != b9.ANCHOR:
            fail.append("ISSUE-P07-010 not at the B62 CLOSED anchored state")
        if not res.startswith(b9.IT_010_RES_HEAD) or not res.endswith(b9.IT_010_CLOSURE) \
                or res.count("【S-20261219-001 结案】") != 1:
            fail.append("ISSUE-P07-010 resolution drifted off the B62 closure state")


def _go_env(idc=None):
    env = dict(os.environ, GOTOOLCHAIN="go1.21.5")
    if idc:
        env["QIHOO_IDC"] = idc
    return env


# ----------------------------- production -------------------------------------

def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"P09-B63 anchor {ANCHOR}")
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
    if byid.get(SNAP_ROW) is not None and byid[SNAP_ROW][10] == "182":
        hits.append("artifact_registry: ART-P06-036 already at v182")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_B63_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: the P09-B63 paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_B63_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: the P09-B63 paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-20:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    if any(r and r[0] in ("VAL-P09-0031", "VAL-P09-0032") for r in _vr0[1:]):
        hits.append("validation_results: VAL-P09-0031/0032 row already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP182_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v182 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0 = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0, 16, "batch_tasks(guard)")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        hits.append("batch_tasks: P09-B63 row already present")
    _pt0 = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0, 15, "project_tasks(guard)")
    if any(r and r[0] == BATCH for r in _pt0[1:]):
        hits.append("project_tasks: P09-B63 row already present")
    if os.path.exists(f"{ROOT}/{EXCERPT_DIR}/{EXCERPT[0]}"):
        hits.append(f"excerpt file already present: {EXCERPT_DIR}/{EXCERPT[0]}")
    _ev0 = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(_ev0, 13, "evidence_registry(guard)")
    if any(r and r[0] == EV_ID for r in _ev0[1:]):
        hits.append("evidence_registry: EV-P09-005 row already present")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != MF_STATUS \
            or _ck0.get("current_phase") != MF_STATUS \
            or _ck0.get("current_batch_id") != "P09-B62" \
            or _ck0.get("current_module_id") != "MOD-011" \
            or _ck0.get("last_completed_task_id") != "P09-B62" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-B62 state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the B62 base")
    if _ck0.get("next_session_plan") != b9.CK_B62_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    _ckn = _ck0.get("notes", "")
    if CK_B63_PREFIX in _ckn or CK_B62_PREFIX not in _ckn \
            or CK_B61_PREFIX not in _ckn or CK_B60_PREFIX not in _ckn:
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted (2-hop chain)")
    if _ck0.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit("PRECONDITION REFUSAL: checkpoint open_issue_ids drifted "
                 "(want the unchanged 13-id list)")
    if _mf0.get("status") != MF_STATUS or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    _mfn = _mf0.get("notes", "")
    if MF_B63_PREFIX in _mfn or MF_B62_PREFIX not in _mfn \
            or MF_B61_PREFIX not in _mfn or MF_B60_PREFIX not in _mfn:
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted (2-hop chain)")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={(ar0[-1][0] if ar0 and ar0[-1] else None)!r})")
    for aid, rel, want_v in ZERO_TOUCH_FACES + B60_ZT_FACES + B61_ZT_FACES + B62_ZT_FACES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    if len(_vr0) - 1 != VR_ROWS_PRE or not _vr0 or not _vr0[-1] \
            or _vr0[-1][0] != "VAL-P09-0030":
        sys.exit("PRECONDITION REFUSAL: validation_results rows/tail drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(b9.SNAP181_FOLLOW) \
            or b9.SNAP180_FOLLOW not in _v2m[0][15]:
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v181 tail state")
    r036 = byid.get(SNAP_ROW)
    if r036 is None or r036[10] != "181" \
            or not (r036[13] or "").endswith(b9.SNAP181_DESC):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v181 pin")
    snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if snap0.get("rows_total") != SNAP_ROWS_PRE or snap0.get("result") != "PASS" \
            or snap0.get("executed_at") != r036[11] or r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_ev0) - 1 != EVREG_ROWS_PRE or not _ev0 or not _ev0[-1] \
            or _ev0[-1][0] != "EV-P09-004":
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: session_history rows/tail drifted")
    if len(_bt0) - 1 != BT_ROWS_PRE or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != "P09-B62" or _bt0[-1][10] != "COMPLETED":
        sys.exit("PRECONDITION REFUSAL: batch_tasks tail drifted")
    _pt_rows = len(_pt0) - 1
    if _pt_rows != PT_ROWS_PRE or not _pt0 or not _pt0[-1] \
            or _pt0[-1][0] != "P09-B62":
        sys.exit("PRECONDITION REFUSAL: project_tasks drifted")
    _it0 = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(_it0, 17, "issue_tracker(pre)")
    if len(_it0) - 1 != IT_ROWS or not _it0 or not _it0[-1] \
            or _it0[-1][0] != "ISSUE-P09-001" or _it0[-1][8] != "CLOSED":
        sys.exit("PRECONDITION REFUSAL: issue_tracker tail drifted")
    _ifail = []
    _it_face_b63(_it0, _ifail)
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
    cargo_gate_checks()
    f = deliverable_findings()
    if f:
        sys.exit("PRECONDITION REFUSAL: deliverable findings:\n"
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
                 "— the disk plane must equal the B62 terminal byte-for-byte")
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
        CK_B63_NOTE, MF_B63_NOTE, SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES, SH_ROW_ARTS, CK_B63_NEXT_PLAN, SNAP182_FOLLOW, SNAP182_DESC,
        SELF_DESC, BT_NAME, BT_STRATEGY, BT_INPUTS, BT_OUTPUTS, BT_CRITERIA,
        BT_NOTE, PT_B63_DESC, PT_B63_CRITERIA, PT_B63_NOTE, EV_CLAIM, EV_LOC,
        EXCERPT_DESC, GEN_NOTE, EV_NOTES,
        VR_VAL_0031["tname"], VR_VAL_0031["tenv"], VR_VAL_0031["expect"],
        VR_VAL_0031["actual"], VR_VAL_0031["notes"],
        VR_VAL_0032["tname"], VR_VAL_0032["tenv"], VR_VAL_0032["expect"],
        VR_VAL_0032["actual"], VR_VAL_0032["notes"],
        *(B63_INTRO),
        *(x[1] + x[2] + x[4] for x in B63_ENTRIES))

    # ============ Transaction ============
    plane = [REG, SNAP, VR, SH, CK, MF, BT, PT, EVREG, IT, FP, MT, MM, FM,
             DEPCSV, P03REP, P03VAL,
             GO_MOD, GO_SUM,
             "automation/scripts/p09_b58_dep_matrix.py",
             "analysis/dependencies/dep_feature_matrix.json",
             "analysis/dependencies/dep_feature_matrix.md", W46_TEST_REL,
             MOD040,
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
             SCRIPT_REL]
    plane += [rel for _, rel, _ in ZERO_TOUCH_FACES + B60_ZT_FACES + B61_ZT_FACES
              + B62_ZT_FACES]
    plane = sorted(set(f"{ROOT}/{x}" for x in plane))
    states = common.save_states(plane)
    created = []
    try:
        # ---- (a) the excerpt file ----
        os.makedirs(f"{ROOT}/{EXCERPT_DIR}", exist_ok=True)
        ex_p = f"{ROOT}/{EXCERPT_DIR}/{EXCERPT[0]}"
        ex_text = render_excerpts(HARNESS_DIR,
                                  "P09-B62 终门运行日志决定性摘录（EV-P09-005；ART-P09-0034）",
                                  B63_INTRO, B63_ENTRIES)
        common.atomic_write(ex_p, ex_text.encode("utf-8"))
        created.append(ex_p)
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
        if _b[EXCERPT_ART][9] != common.sha256(ex_p) \
                or _b[EXCERPT_ART][8] != str(os.path.getsize(ex_p)):
            sys.exit("FATAL: the excerpt row does not match the on-disk bytes")
        if _b[SNAP_ROW][9] != common.sha256(f"{ROOT}/{SNAP}") \
                or _b[SNAP_ROW][8] != str(os.path.getsize(f"{ROOT}/{SNAP}")):
            sys.exit("FATAL: 036 does not pin the on-disk snapshot")
        for aid, rel, _ in ZERO_TOUCH_FACES + B60_ZT_FACES + B61_ZT_FACES + B62_ZT_FACES:
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}"):
                sys.exit(f"FATAL: the zero-touch face {aid} drifted")
        # ---- zero-touch integrity ----
        common.assert_zero_touch(states, [f"{ROOT}/{x}" for x in
            ("AGENTS.md", IT, FP, MT, MM, FM, DEPCSV, P03REP, P03VAL,
             GO_MOD, GO_SUM, "automation/scripts/p09_b58_dep_matrix.py",
             "analysis/dependencies/dep_feature_matrix.json",
             "analysis/dependencies/dep_feature_matrix.md", W46_TEST_REL,
             MOD040,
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
             "automation/scripts/p09_b9_register.py")]
            + [f"{ROOT}/{rel}" for _, rel, _ in ZERO_TOUCH_FACES + B60_ZT_FACES
               + B61_ZT_FACES + B62_ZT_FACES])
        for rel in (VR, SH, CK, MF, BT, PT, REG, SNAP):
            if open(f"{ROOT}/{rel}", "rb").read() == states[f"{ROOT}/{rel}"]:
                sys.exit(f"FATAL: expected-change face byte-identical: {rel}")
        _ev_now = common.read_csv(f"{ROOT}/{EVREG}")
        if len(_ev_now) - 1 != EVREG_ROWS_FINAL \
                or not common.snapshot_prefix(states, f"{ROOT}/{EVREG}") \
                or _ev_now[-1][0] != EV_ID or _ev_now[-1][11] != T:
            sys.exit("FATAL: ZERO-TOUCH violated: evidence_registry moved beyond "
                     "the single EV append")
        if [r[:] for r in _ev_now[:EVREG_ROWS_PRE + 1]] != [r[:] for r in _ev0]:
            sys.exit("FATAL: ZERO-TOUCH violated: evidence_registry pre-round rows modified")
        if open(f"{ROOT}/{IT}", "rb").read() != states[f"{ROOT}/{IT}"]:
            sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker modified "
                     "(this round is IT-zero-touch)")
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
                        or _b2[15] != _a[15] + SNAP182_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v182 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        if _vr_now[-2][0] != "VAL-P09-0031" or _vr_now[-2][10] != "PASS" \
                or _vr_now[-2][14] != T \
                or _vr_now[-1][0] != "VAL-P09-0032" or _vr_now[-1][10] != "PASS" \
                or _vr_now[-1][14] != T:
            sys.exit("FATAL: ZERO-TOUCH violated: the VAL-P09-0031/0032 append rows moved")
        if open(f"{ROOT}/{CK}", "rb").read() != common.dump_json_nl(new_ck):
            sys.exit("FATAL: ZERO-TOUCH violated: checkpoint moved beyond the built state")
        if open(f"{ROOT}/{MF}", "rb").read() != common.dump_json_nl(new_mf):
            sys.exit("FATAL: ZERO-TOUCH violated: manifest moved beyond the built state")
        _ck_f = json.load(open(f"{ROOT}/{CK}", encoding="utf-8"))
        _it_now = common.read_csv(f"{ROOT}/{IT}")
        _it_open_now = [x[0] for x in _it_now[1:] if x[8] == "OPEN"]
        if sorted(_ck_f["open_issue_ids"]) != sorted(_it_open_now) \
                or len(_it_open_now) != 13:
            sys.exit("FATAL: checkpoint open_issue_ids != the issue_tracker OPEN set")
        f = deliverable_findings()
        if f:
            sys.exit("FATAL: deliverable findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))

        # ---- POST-WRITE TERMINAL GATE: strictly sequential ----
        for path, args, marker in (
                (f"{ROOT}/automation/scripts/p07_register_common.py",
                 ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--verify",), "P09B10 VERIFY PASS")):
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
                         f"VAL-P09-0031); rolling back all files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1",
                            "./internal/router/middleware/"],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        if t.returncode != 0 or "FAIL" in _tout or "ok  " not in t.stdout:
            sys.exit(f"FATAL: terminal gate failed (middleware bare run "
                     f"rc={t.returncode}, VR row VAL-P09-0031); rolling back all "
                     f"files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1", "-p", "1", "./..."],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        _ok_n = len([ln for ln in _tout.splitlines() if ln.startswith("ok ")])
        if t.returncode != 0 or "FAIL" in _tout or _ok_n != 35:
            sys.exit(f"FATAL: terminal gate failed (app sweep rc={t.returncode}, "
                     f"ok={_ok_n} want 35, VR row VAL-P09-0031); rolling back all "
                     f"files\n{_tout[-1200:]}")
    except BaseException:
        common.rollback(states)
        raise
    finally:
        os.chdir(os.path.abspath(os.path.dirname(__file__)))

    print("OK P09-B63 written with anchor " + T)
    print("  the P09 tenth round (B62 terminal-gate log excerpt registration, "
          "the B62 external review's single P2 item): the excerpt "
          "validation/run_logs/p09_b62_excerpts.md (ART-P09-0034, EV-P09-005) "
          "generated in-transaction from 21 sha-pinned source files - the B62 "
          "rehearsal history (r1 sec.12 pre-check refusal + r2 fresh-copy "
          "one-pass 205s chain) + dual run rc=0 OK gate assertions + closure "
          "trio (--verify PASS / bare validator 4260 rows / ONE-SHOT 11-hit "
          "refusal enumeration); KEY DISCLOSURE: the B62 in-envelope gate's raw "
          "stdout (-race x10 + sweep) was captured in-memory (capture_output) "
          "and not persisted - the persisted decisive evidence is the dual run "
          "rc=0 + OK-line gate assertions + the registered gate-code failure "
          "path; corroborated by this round's fresh rerun batch persisted on disk "
          "(p09b10_cargo_*: gofmt 0 lines + -race x10 per-round outputs 10 ok "
          "0 race + bare + sweep exactly 35 ok 0 FAIL) on the byte-identical "
          "B62 terminal plane (presnap byte-identical to p09b9_presnap); zero "
          "production face; the issue_tracker table zero-touch (010 stays "
          "CLOSED, 13 OPEN ids untouched); ART-P09-0033 (this script) + "
          "ART-P09-0034 registered (REG 4260->4262); VR +VAL-P09-0031/0032 + "
          "VAL-P06-002 v182 follow; BT/PT +P09-B63, SH S-20261219-002, "
          "snapshot 036 v182 (4262 rows PASS 0 drift); the terminal gate ran "
          "common/script self-test + --verify + bare validator + dual-tree "
          "gofmt + middleware whole-package -race x10 + bare run + full-module "
          "sweep with NO skip, sequentially INSIDE the envelope (no p03 "
          "re-run: the dependency plane is untouched, the B57/B60/B61/B62 "
          "zero-bump precedent)")


# ------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the P09-B63 terminal state "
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
                                 "P09-B62 终门运行日志决定性摘录（EV-P09-005；ART-P09-0034）",
                                 B63_INTRO, B63_ENTRIES):
        sys.exit("VERIFY FAIL: the excerpt file does not equal its deterministic "
                 "render from the pinned sources")
    for aid, rel, want_v in ZERO_TOUCH_FACES + B60_ZT_FACES + B61_ZT_FACES + B62_ZT_FACES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk state "
                     "(zero-touch)")
    rfp = byid.get(FP_ROW_ART)
    if rfp is None or rfp[10] != "92" or rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v92 pin")
    f = deliverable_findings()
    if f:
        sys.exit("VERIFY FAIL: deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != "182" or not (r36[13] or "").endswith(SNAP182_DESC) \
            or r36[11] != ANCHOR:
        sys.exit("VERIFY FAIL: 036 not at v182")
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
            or ck.get("next_session_plan") != CK_B63_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint phase/batch/module pointers drifted")
    if ck.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit(f"VERIFY FAIL: open_issue_ids not at the unchanged 13-id state "
                 f"({ck.get('open_issue_ids')})")
    if CK_B63_PREFIX not in ck.get("notes", "") \
            or CK_B62_PREFIX not in ck.get("notes", "") \
            or CK_B61_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    s63 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s63) != 1 or s63[0][4] != BATCH or s63[0][3] != "P09" \
            or s63[0][8] != "0" or s63[0][10] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS or mf.get("binary_id") != BINARY_ID \
            or MF_B63_PREFIX not in mf.get("notes", "") \
            or MF_B62_PREFIX not in mf.get("notes", "") \
            or MF_B61_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/P09-B63 paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    if len(vr) - 1 != VR_ROWS_FINAL or not vr or not vr[-1] \
            or vr[-1][0] != "VAL-P09-0032":
        sys.exit("VERIFY FAIL: validation_results rows/tail drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP182_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v182 follow state")
    for m in (b9.SNAP172_FOLLOW, b9.SNAP173_FOLLOW, b9.SNAP174_FOLLOW,
              b9.SNAP175_FOLLOW, b9.SNAP176_FOLLOW, b9.SNAP177_FOLLOW,
              b9.SNAP178_FOLLOW, b9.SNAP179_FOLLOW, b9.SNAP180_FOLLOW,
              b9.SNAP181_FOLLOW):
        if m not in _v2[0][15]:
            sys.exit("VERIFY FAIL: VAL-P06-002 snapshot-follow chain broken")
    r31 = [x for x in vr[1:] if x and x[0] == "VAL-P09-0031"]
    r32 = [x for x in vr[1:] if x and x[0] == "VAL-P09-0032"]
    if len(r31) != 1 or r31[0][10] != "PASS" or r31[0][14] != ANCHOR \
            or r31[0][3] != SELF_ART:
        sys.exit("VERIFY FAIL: the VAL-P09-0031 row missing/not-PASS/drifted")
    if len(r32) != 1 or r32[0][10] != "PASS" or r32[0][14] != ANCHOR \
            or r32[0][3] != EXCERPT_ART or r32[0][12] != EV_ID:
        sys.exit("VERIFY FAIL: the VAL-P09-0032 row missing/not-PASS/drifted")
    ev = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_FINAL or not ev or not ev[-1] \
            or ev[-1][0] != EV_ID or ev[-1][3] != "RUN_LOG_EXCERPT" \
            or ev[-1][7] != EXCERPT_ART or ev[-1][11] != ANCHOR \
            or ev[-1][9] != "A" or ev[-1][10] != "VERIFIED":
        sys.exit("VERIFY FAIL: evidence_registry not at the 793-row EV-P09-005 state")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P09-001" or it[-1][8] != "CLOSED":
        sys.exit("VERIFY FAIL: issue_tracker tail not at the ISSUE-P09-001 CLOSED state")
    _ifail = []
    _it_face_b63(it, _ifail)
    if _ifail:
        sys.exit("VERIFY FAIL: issue_tracker drifted: " + "; ".join(_ifail))
    _it_open_now = [x[0] for x in it[1:] if x[8] == "OPEN"]
    if sorted(_it_open_now) != sorted(EXPECTED_OPEN):
        sys.exit(f"VERIFY FAIL: the IT OPEN set != the 13-id checkpoint list "
                 f"({len(_it_open_now)} open rows)")
    bt = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(bt, 16, "batch_tasks(verify)")
    if len(bt) - 1 != BT_ROWS_PRE + 1 or not bt or not bt[-1] \
            or bt[-1][0] != BATCH or bt[-1][10] != "COMPLETED":
        sys.exit("VERIFY FAIL: batch_tasks tail drifted")
    pt = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(pt, 15, "project_tasks(verify)")
    if len(pt) - 1 != PT_ROWS_PRE + 1 or not pt or not pt[-1] \
            or pt[-1][0] != BATCH or pt[-1][1] != "P09":
        sys.exit("VERIFY FAIL: project_tasks tail drifted")
    fp = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(fp, 15, "function_progress(verify)")
    if sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED") != FP_R06:
        sys.exit("VERIFY FAIL: R06 denominator drifted")
    mt = common.read_csv(f"{ROOT}/{MT}")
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
    print("P09B10 VERIFY PASS: registry 4262 rows at the P09-B63 terminal state; "
          "ART-P09-0033 (this script) + ART-P09-0034 (the B62 terminal-gate log "
          "excerpts) reg==disk and the excerpt equals its deterministic render "
          "from the 21 pinned sources; EV-P09-005 at the 793-row registry state; "
          "VR VAL-P09-0031/0032 PASS + VAL-P06-002 v182 follow with the full "
          "v172..v182 chain; CK/MF pointers at P09-B63 with 2-hop history "
          "intact; open_issue_ids 13 == the IT OPEN set; the issue_tracker "
          "table byte-identical to the B62 terminal state (010 CLOSED at the "
          "owner-adjudication closure state); snapshot 036 v182 pins the "
          "on-disk PASS record (4262 rows 0 drift); BT/PT +P09-B63, SH "
          "S-20261219-002; FP/MT/MM/FM/go.mod/go.sum/matrix json+md/dep csv "
          "v4/report v5/p03 validator zero-touch")


# --------------------------------- self-test ----------------------------------

def run_self_test():
    _t = ANCHOR
    # render_excerpts: deterministic + drift refusal + fence refusal + meta-only entry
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
            if "（字节同一" not in render_excerpts(_sd, "T", ["m"],
                    [("E1", "t", "p", ((_k, _k), (_k, _k)), "")]):
                sys.exit("SELF-TEST FAIL: the byte-identical dedup note missing")
            _meta = render_excerpts(_sd, "T", ["m"],
                                    [("E9", "披露段", "p", (), "本段为披露段，不引源文件")])
            if "### E9 | 披露段" not in _meta or "```text" in _meta:
                sys.exit("SELF-TEST FAIL: the meta-only entry rendering drifted")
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
    # cargo_gate_checks over the real pinned rerun-batch logs
    cargo_gate_checks()
    # build_vr: follow + two appends + spent refusal (synthetic)
    _vr = [["h"] * 16] + [["VAL-P06-002"] + ["x"] * 15]
    _vr[1][14] = PREV_ANCHOR
    _vr[1][15] = "chain" + b9.SNAP181_FOLLOW
    _vr2 = build_vr(_vr, _t)
    assert len(_vr2) - 1 == 3
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(SNAP182_FOLLOW)
    assert _vr2[2][0] == "VAL-P09-0031" and _vr2[2][10] == "PASS"
    assert _vr2[3][0] == "VAL-P09-0032" and _vr2[3][10] == "PASS"
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: the spent VAL-P06-002 follow accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # build_sh/bt/pt row-count arithmetic (synthetic)
    _sh = [["h"] * 14] + [[PREV_SESSION] + ["x"] * 13]
    assert len(build_sh(_sh, _t)) - 1 == 2
    _bt = [["h"] * 16] + [["P09-B62"] + ["x"] * 15]
    assert len(build_bt(_bt)) - 1 == 2
    _pt = [["h"] * 15] + [["P09-B62"] + ["x"] * 14]
    assert len(build_pt(_pt, _t)) - 1 == 2
    # build_evreg arithmetic (synthetic)
    _ev = [["h"] * 13] + [["EV-P09-004"] + ["x"] * 12]
    assert len(build_evreg(_ev, _t)) - 1 == 2
    # build_ck: unchanged 13-id set + guards (synthetic checkpoint)
    _ck = {"last_session_id": PREV_SESSION, "current_batch_id": "P09-B62",
           "current_phase": MF_STATUS, "current_module_id": "MOD-011",
           "last_completed_task_id": "P09-B62", "last_checkpoint_time": PREV_ANCHOR,
           "notes": "lead" + CK_B60_PREFIX + "mid" + CK_B61_PREFIX + "mid2" + CK_B62_PREFIX,
           "open_issue_ids": EXPECTED_OPEN,
           "next_session_plan": b9.CK_B62_NEXT_PLAN}
    _ck2 = build_ck(_ck, _t)
    assert _ck2["open_issue_ids"] == EXPECTED_OPEN \
        and _ck2["last_session_id"] == SESSION \
        and _ck2["notes"].endswith(CK_B63_NOTE) \
        and _ck2["next_session_plan"] == CK_B63_NEXT_PLAN
    # bump_snap_row: happy + spent guards (synthetic row)
    import tempfile
    with tempfile.TemporaryDirectory() as td:
        _snap = os.path.join(td, "snap.json")
        open(_snap, "wb").write(b'{"rows_total": 4262, "result": "PASS"}')
        _r36 = ["ART-P06-036", "T", "B", "", "", "REG", SNAP, "JSON",
                "1650", "0" * 64, "181", PREV_ANCHOR, PREV_SESSION,
                "desc" + b9.SNAP181_DESC, "VERIFIED", ""]
        _r = bump_snap_row(_r36[:], _snap, _t)
        assert _r[10] == "182" and _r[11] == _t and _r[12] == SESSION \
            and _r[13].endswith(SNAP182_DESC)
        _r36_bad = _r36[:]; _r36_bad[10] = "182"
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
    # _it_face_b63: B62-terminal synthetic row set passes; drift refuses
    _h17 = [["h"] * 17]
    _pin = lambda iid, ua: [iid, "T", "t", "d", "f", "M", "P2", "HIGH", "OPEN",
                            "S-A", "false", "ps", "body", "ART",
                            "2026-01-01T00:00:00Z", ua, ""]
    _pins = [_pin("ISSUE-P06-050", "2026-11-28T11:59:34Z"),
             _pin("ISSUE-P06-052", "2026-11-28T14:17:32Z"),
             _pin("ISSUE-P06-059", "2026-11-30T10:43:37Z"),
             _pin("ISSUE-P07-006", "2026-12-10T00:00:00Z"),
             _pin("ISSUE-P07-009", "2026-12-10T00:00:00Z"),
             _pin("ISSUE-P06-062", b9.IT_062_UPDATED_PRE)]
    _pins[5][12] = b9.IT_062_RES_HEAD + "body"
    _mk = lambda: ["ISSUE-P07-010", "SUSPECTED_DEFECT/CONCURRENCY", "t", "d", "f", "M",
                   "P2", "HIGH", "CLOSED", "S-A", "false", "ps",
                   b9.IT_010_RES_HEAD + "…中…" + b9.IT_010_CLOSURE, "ART",
                   "2026-12-14T00:00:00Z", b9.ANCHOR, b9.ANCHOR]
    _rows = _h17 + _pins + [_mk()]
    _fl = []
    _it_face_b63(_rows, _fl)
    assert _fl == [], _fl
    _bad = _mk(); _bad[8] = "OPEN"
    _fl = []
    _it_face_b63(_h17 + _pins + [_bad], _fl)
    assert _fl, "the drifted IT 010 state accepted"
    print("SELF-TEST PASS: excerpt renderer deterministic + byte-identical dedup "
          "note + meta-only entry + drifted-source and fence-unsafe refusals; "
          "cargo_gate_checks over the real pinned rerun-batch logs; "
          "build_vr follow+two appends and spent refusal; build_sh/bt/pt/evreg "
          "arithmetic; build_ck 13-id unchanged + guard chain; bump_snap_row "
          "v181->v182 happy+spent; build_registry excerpt+self two appends; "
          "_it_face_b63 happy + OPEN-drift refusal on the B62-terminal state")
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
