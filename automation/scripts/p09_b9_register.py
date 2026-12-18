#!/usr/bin/env python3
"""P09-B62 第九轮（ISSUE-P07-010 业主裁决结案登记轮；import p07_register_common；直系前继=p09_b8/B61，前前继=p09_b7/B60，2 跳口径）。

按业主已裁决口径（AIS-dev item 42，业主 2026-12-19 裁决：维持 asm 保真原行为、不加生产同步，
以风险披露口径结案）把 ISSUE-P07-010 正式结案登记。零生产面：reconstruction/、go.mod/go.sum
零触碰；其余五个竞争族 issue（ISSUE-P06-050/052/059、ISSUE-P07-006/009）状态一律不动。
  A. IT ISSUE-P07-010：OPEN→CLOSED，决议追加结案段——业主裁决出处（AIS-dev item 42）+证据链在册
     引用（B57 双源探针实证 A 族=ART-P09-0026/EV-P09-001；B60 摘录入库=EV-P09-001..003/
     ART-P09-0026..0028；B61 命中路同族独立复现 14/20 红轮=EV-P09-004/ART-P09-0031）+park 泄漏
     retain-or-hand-over 义务按 B56 验收记录处置=retain（w44d GSCWRM 测试面 func1 永久 park
     goroutine 泄漏保留为常设披露，不移交；ISSUE-P09-001 ④同族披露口径）+生命周期族 B56 整改
     维持有效（VAL-P09-0016..0019）；updated_at/closed_at 锚定本轮锚点。
  B. CK open_issue_ids 14→13（移除 ISSUE-P07-010；以 issue_tracker 行状态为准）。
  C. ART-P09-0032（本脚本 REGISTRATION_SCRIPT）入 artifact_registry.csv（4259→4260）。
  D. VR +VAL-P09-0030（本轮信封内终门）；VAL-P06-002 executed_at 跟随 v181 快照。
  E. BT/PT +P09-B62（开批收口同轮）；SH +S-20261219-001（functions_completed=0）；CK/MF 指针到
     P09-B62；快照 ART-P06-036 v180→v181（4260 行，bump-before-snapshot）。

事务=一次性守卫+严格前置状态断言（含 zero-touch 面 reg==disk 全量前置对账+IT 010 B57 勘误态
前置钉扎）+BaseException 字节回滚+零触碰断言（EVREG/FP/MT/MM/FM/生产面全量字节同一）。
终门（事务内顺序）：common --self-test→本脚本 --self-test→--verify→裸验证器→双树 gofmt→
middleware 整包 -race -count=1 十轮 0 race 0 FAIL→裸跑→app 全模块 sweep 无 skip（恰 35 ok
0 FAIL）。dep 平面零改动，无 p03 实跑（B57/B60/B61 零 bump 轮同口径）。严禁与 verify/self-test
并发。

Usage: p09_b9_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify
"""
import hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common
from p06_txn import snapshot_gate

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])

BATCH = "P09-B62"
TASK = "P09-B62"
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
MATRIX_SCRIPT = "automation/scripts/p09_b58_dep_matrix.py"
MATRIX_JSON = "analysis/dependencies/dep_feature_matrix.json"
MATRIX_MD = "analysis/dependencies/dep_feature_matrix.md"
GO_MOD = "reconstruction/app/go.mod"
GO_SUM = "reconstruction/app/go.sum"
W46_TEST_REL = "reconstruction/app/internal/router/middleware/middle_freq_limit_w46_test.go"
MOD040 = "analysis/reconstruction/source_mapping/MOD-040.json"

SCRIPT_REL = "automation/scripts/p09_b9_register.py"
SELF_ART = "ART-P09-0032"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
ART_DEPCSV = "ART-P03-002"
ART_REP = "ART-P03-008"
ART_VAL = "ART-P03-007"
ART_GO_MOD = "ART-P07-0001"
ART_GO_SUM = "ART-P07-0066"
ART_W46_TEST = "ART-P07-0257"
ART_MX_SCRIPT = "ART-P09-0021"
ART_MX_JSON = "ART-P09-0022"
ART_MX_MD = "ART-P09-0023"
ART_B5 = "ART-P09-0024"
ART_B6 = "ART-P09-0025"
ART_B7 = "ART-P09-0029"
SESSION = "S-20261219-001"
ANCHOR = "2026-12-19T00:00:00Z"
PREV_SESSION = "S-20261218-004"      # p09_b8 / P09-B61
PREV_ANCHOR = "2026-12-18T12:00:00Z"
CK_B59_PREFIX = " P09-B59（S-20261218-002）："
MF_B59_PREFIX = " P09 round 6 (S-20261218-002, batch P09-B59):"
CK_B60_PREFIX = " P09-B60（S-20261218-003）："
MF_B60_PREFIX = " P09 round 7 (S-20261218-003, batch P09-B60):"
CK_B61_PREFIX = " P09-B61（S-20261218-004）："
MF_B61_PREFIX = " P09 round 8 (S-20261218-004, batch P09-B61):"
CK_B62_PREFIX = " P09-B62（S-20261219-001）："
MF_B62_PREFIX = " P09 round 9 (S-20261219-001, batch P09-B62):"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS = "P09_IN_PROGRESS"

GOLEGO = "reconstruction/go-lego"
APP = "reconstruction/app"

REG_ROWS_PRE = 4259
REG_TAIL_PREV = "ART-P09-0030"
FINAL_ROWS = 4260
SH_ROWS_PRE = 222
SH_ROWS_FINAL = 223
VR_ROWS_PRE = 286
VR_ROWS_FINAL = 287
BT_ROWS_PRE = 61
PT_ROWS_PRE = 134
IT_ROWS = 116
EVREG_ROWS_PRE = 792
FP_R06 = 975
FM_BUSINESS_TOTAL = 700
MM_ROWS = 40
MT_ROWS = 40
SNAP_ROWS_PRE = 4259

GO_MOD_PINS = (
    "\tgithub.com/prometheus/common v0.46.0 // indirect",
    "\tgithub.com/shiena/ansicolor v0.0.0-20230509054315-a9deabde6e02 // indirect",
    "\tgo.uber.org/atomic v1.11.0 // indirect",
    "\tgo.uber.org/multierr v1.11.0 // indirect",
    "\tgoogle.golang.org/protobuf v1.34.2 // indirect",
)
GO_SUM_LINES = 487
DEP_DIST = {"VERSION_FEATURE_CONFIRMED": 60, "PACKAGE_PREFIX_PRESENT": 12,
            "PACKAGE_ABSENT_IN_BINARY": 10}
DEP047_ID = "DEP-047"

# ISSUE-P07-010 行在册 pin（B57 勘误重开态=本轮前终态）
IT_010_UPDATED_PRE = "2026-12-17T20:00:00Z"
IT_010_RES_HEAD = "【S-20261217-004 勘误重开】B56 外审不通过（P1 逆向风险判定错误）"
IT_010_RES_TAIL = "最终收口时须保留该处置或显式移交。"
IT_062_UPDATED_PRE = PREV_ANCHOR
IT_062_RES_HEAD = "【S-20261218-004/P09-B61 随轮修正】"

HARNESS_DIR = "/home/bas/tpg-harness"

# --------------------------- §12 披露面常量（沿用 81 项） -----------------------

P09_SHAPE_ALLOWLIST = (
    "TestCompletionsErrorDefault500",
    "TestCompletionsEvalErrorWrapped200",
    "TestCompletionsEvaluateErrorWrapped200",
    "TestFunc1ErrServerClosedSilence",
    "TestFunc1StartupErrFatal",
    "TestFunc2ShutdownDeadline",
    "TestFunc3DbCloseOrderAndMessages",
    "TestFunc4CacheCloseMessages",
    "TestGetModelParamB10SpecialModel",
    "TestGetModelParamPerfSwitchAnd2K",
    "TestGetModerationResultError10162",
    "TestGetResultAPIErr10151",
    "TestGetResultAPIErr10187",
    "TestGetResultEmptyURLFails10144",
    "TestGetResultFallbackAPIErr10205",
    "TestGetResultFunc1Cleaning",
    "TestGetResultFunc1EmptyChoicesOnce",
    "TestGetResultNotStreamFunc1ReadAllErr",
    "TestGetTimeoutDefault500s",
    "TestProcessPromptTemplateParamError10128",
    "TestTokenize360OrgTokens",
    "TestTokenize360PrivateRuneCount",
    "TestUpdateParamByPrompt10112Miss",
    "TestW12CheckApikeyLimitForImagesV2",
    "TestW12ModelRedirectForEvaluate",
    "TestW12ProcessBrowserDirectCore",
    "TestW12ProcessBrowserDuplicateTools",
    "TestW12ProcessBrowserFanoutWait",
    "TestW12ProcessBrowserNoTool",
    "TestW12ProcessBrowserSingleBrowserOffline",
    "TestW12ProcessBrowserSystemArrayMerge",
    "TestW12ProcessBrowserSystemStringMerge",
    "TestW12SlidingWindowLimiter",
    "TestW12WhitelistForEvaluate",
    "TestW44bBudgetFromConfig",
    "TestW44bDoProcessRetrievalToolsInjection",
    "TestW44bGetRetrievalResultFormat",
    "TestW44bGetWebSearchResultFormat",
    "TestW44bProcessRetrievalEndToEnd",
    "TestW44bProcessWebSearchAndRetrievalHitPath",
    "TestW44bUpdateParamByRetrievalBranches",
    "TestW44bUpdateParamByWebSearchEmptyBranch",
    "TestW44bUpdateParamByWebSearchErrorBranches",
    "TestW44bUpdateParamByWebSearchHitBranch",
    "TestW44bWSRRetrievalEmptyPath",
    "TestW44bWhiteAnswerShortCircuit",
    "TestW44cGSKRErrorBranches",
    "TestW44cUpdateParamByWebSearchQuerySplitModes",
    "TestW44dDoProcessWebSearchBindFail",
    "TestW44dDoProcessWebSearchPassthrough",
    "TestW44dDoProcessWebSearchRewriteE2E",
    "TestW44dIntentRagThresholds",
    "TestW44dProcessWebSearchHandler",
    "TestW44dSkillCategoryRagDirect",
    "TestW44dSkillCategoryRagEmptyAndErr",
    "TestW45GSCWRMRealLlmPath",
    "TestW45IntentBuildHistory",
    "TestW45IntentResultErrorFamily",
    "TestW45IntentResultLlmMiss",
    "TestW45IntentResultNewErrorFamily",
    "TestW45IntentResultNewMultiTurnDataset",
    "TestW45IntentResultNewSearch",
    "TestW45IntentResultNewThresholds",
    "TestW45IntentResultSearchHit",
    "TestW45SkillCategoryResult",
    "TestW46AdsPictureSamplesOverride",
    "TestW46GenerationsDefaults",
    "TestW46ImagesPairsTemplate",
    "TestW46ModerationsParamSchema",
    "TestW49OpenaiImagesGenerations",
    "TestW50ImagesAutoRmWatermark",
    "TestW50ImagesExtractImageFeature",
    "TestW50ImagesPanoramaGen",
    "TestW50ImagesSamClickMatting",
    "TestW50ImagesSamAutoMask",
    "TestW50ImagesStyleTransfer",
    "checkApikeyLimitForImagesV2",
    "shortkey1234567890abcdef",
    "TestP8Probe050HitPathSeamRemoved",
    "TestP8Probe059OriginalFormRace",
    "TestP8Probe006RotationCopyStress",
)

# ----------------------------- 本轮文本 ----------------------------------------

SNAP180_FOLLOW = "；executed_at 跟随 v180 快照（P09-B61 竞争嫌疑族独立验证轮）"
SNAP180_DESC = ("VAL-P06-002 验证记录（v180：P09-B61（S-20261218-004）=ART-P09-0030..0031 新行"
                "（本脚本自注册+p09_b61_excerpts.md 摘录件 EVIDENCE）+EV-P09-004 入 evidence_registry"
                "（791→792）+报告面勘误 3 行 bump（ART-P06-3041/3042/3043 v1→v2 FUNC-0xdf17c0 两址互换"
                "注释级纠正）+IT ISSUE-P06-062 随轮修正注记（状态保持 OPEN）+BT/PT +P09-B61+SH "
                "S-20261218-004+CK/MF 指针+VR 新增 VAL-P09-0028..0029；零生产面、六 issue 状态不动）"
                "后最终文件集重生成，行数=4259=提交树登记行数，与 036 登记严格同步；生成经 "
                "p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014")
SNAP172_FOLLOW = "；executed_at 跟随 v172 快照（P07-B53 收官轮）"
SNAP173_FOLLOW = "；executed_at 跟随 v173 快照（P09-B54 首轮）"
SNAP174_FOLLOW = "；executed_at 跟随 v174 快照（P09-B55 收口轮）"
SNAP175_FOLLOW = "；executed_at 跟随 v175 快照（P09-B56 收口轮）"
SNAP176_FOLLOW = "；executed_at 跟随 v176 快照（P09-B57 勘误重开轮）"
SNAP177_FOLLOW = "；executed_at 跟随 v177 快照（P09-B58 版本特征确认轮）"
SNAP178_FOLLOW = "；executed_at 跟随 v178 快照（P09-B59 DEP-047 勘误回撤轮）"
SNAP179_FOLLOW = "；executed_at 跟随 v179 快照（P09-B60 证据摘录登记轮）"
SNAP181_FOLLOW = "；executed_at 跟随 v181 快照（P09-B62 ISSUE-P07-010 结案登记轮）"
SNAP181_DESC = ("VAL-P06-002 验证记录（v181：P09-B62（S-20261219-001）=ART-P09-0032 新行（本脚本自注册）"
                "+IT ISSUE-P07-010 OPEN→CLOSED（业主裁决 AIS-dev item 42（2026-12-19）：维持 asm 保真"
                "原行为不加生产同步，以风险披露口径结案；决议追加结案段引证据链 B57 双源探针 ART-P09-0026/"
                "EV-P09-001+B60 在库摘录 EV-P09-001..003+B61 命中路同族独立复现 14/20 EV-P09-004/"
                "ART-P09-0031；park 泄漏按 B56 验收记录 retain 为常设披露不移交）+CK open_issue_ids "
                "14→13+BT/PT +P09-B62+SH S-20261219-001+CK/MF 指针+VR 新增 VAL-P09-0030；零生产面、"
                "其余五竞争族 issue 状态不动）后最终文件集重生成，行数=4260=提交树登记行数，与 036 登记"
                "严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014")

SELF_DESC = ("P09-B62 第九轮登记脚本（S-20261219-001）：ISSUE-P07-010 业主裁决结案登记轮（AIS-dev "
    "item 42：维持 asm 保真原行为不加生产同步，以风险披露口径结案；决议追加结案段引 B57/B60/B61 证据链"
    "+park 泄漏 retain 常设披露+CK open_issue_ids 14→13）；import p07_register_common；ONE-SHOT 守卫+"
    "self-test+fresh-copy 复演先行+生产落盘+bump-before-snapshot+--verify+裸验证器+信封内终门（-race "
    "十轮+sweep）")

VR_VAL_0030 = dict(
    vid="VAL-P09-0030", vtype="UNIT_TEST", scope_type="ARTIFACT", scope_id="ART-P09-0032",
    tname="本轮信封内终门（run_production 实跑）",
    tenv="linux/python3 -I / go1.21.5；真仓直跑实测（事务内终门顺序跑）",
    expect="common/本脚本 self-test rc=0+--verify PASS+裸验证器 PASS+双树 gofmt 净+sweep 35/35 ok "
           "0 FAIL+整包 -race 十轮 0 race",
    actual="零生产面纯登记轮：IT ISSUE-P07-010 结案（决议追加结案段+CLOSED+closed_at 锚定）+CK "
           "open_issue_ids 14→13+REG +ART-P09-0032 自注册+快照 v181；终门顺序全绿（QIHOO_IDC=prod "
           "进程级，GOTOOLCHAIN=go1.21.5 注入）；dep 平面零改动无 p03 实跑（B57/B60/B61 零 bump 轮"
           "同口径）",
    ev="", art="ART-P09-0032",
    notes="实测结果；真仓直跑",
)

CK_B62_NOTE = (" P09-B62（S-20261219-001）：ISSUE-P07-010 业主裁决结案登记轮——业主裁决（AIS-dev item 42，"
    "2026-12-19）=维持 asm 保真原行为（不加生产同步），以风险披露口径结案。①IT 010 OPEN→CLOSED：决议追加"
    "结案段——证据链在册引用（B57 双源探针实证 A 族=ART-P09-0026/EV-P09-001；B60 摘录入库 EV-P09-001..003"
    "=ART-P09-0026..0028；B61 命中路同族独立复现双源 14/20 红轮+裸跑 2/2 cost 缺位=EV-P09-004/"
    "ART-P09-0031）；竞争定性=原图行为（asm 保真）非重建引入，生产语义立场不变（不添加同步机制）；决议即"
    "常设风险披露面。②park 泄漏 retain-or-hand-over 义务按 B56 验收记录处置=retain：w44d GSCWRM 测试面 "
    "func1 永久 park（LLM 桩停驻）goroutine 泄漏保留为常设披露（ISSUE-P09-001 ④同族披露口径），不移交。"
    "③生命周期族（cc.ctx vs releaseContext，B/C 族）B56 整改维持有效（hdrSignal HB 缝 4 站点+EmptyBranch "
    "跨轮键空间歧义修复+c2 独立 ctx；VAL-P09-0016..0019）。④CK open_issue_ids 14→13（移除 ISSUE-P07-010，"
    "以 issue_tracker 行状态为准）。⑤零生产面：reconstruction/、go.mod/go.sum 零触碰；FP/MT/MM/FM 零行"
    "改动（functions_completed=0）；其余五竞争族 issue（050/052/059/07-006/07-009）保持 OPEN 带风险状态"
    "一律不动（结论留业主后续）。⑥REG 4259→4260（+ART-P09-0032 自注册）；VR +VAL-P09-0030（信封内终门）+"
    "VAL-P06-002 v181 跟随；BT/PT +P09-B62；SH S-20261219-001；CK/MF 指针到 P09-B62；快照 036 v180→v181"
    "（4260 行，bump-before-snapshot）。⑦终门=common/本脚本 self-test+--verify+裸验证器+双树 gofmt+"
    "middleware 整包 -race 十轮 0 race+裸跑+app 全模块 sweep 无 skip 35/35 ok 0 FAIL（dep 平面零改动，"
    "无 p03 实跑，B57/B60/B61 零 bump 轮同口径）")

CK_B62_NEXT_PLAN = ("①P09-B62（S-20261219-001）外审复审回传——复审范围=ISSUE-P07-010 结案登记轮（IT 决议"
                    "结案段+REG ART-P09-0032+快照 v181）；②P09-B61（S-20261218-004）外审复审回传（五族"
                    "探针取证轮）仍待回传；③其余五竞争族 issue（050/052/059/07-006/07-009）OPEN 维持"
                    "（结论留业主后续处置）；④OPEN issues（13）维持")

CK_B61_NEXT_PLAN = ("①P09-B61（S-20261218-004）外审复审回传——复审范围=五族探针取证轮（EV-P09-004+"
                    "ART-P09-0030/0031+报告面 bump 3 行）；②ISSUE-P07-010 维持 OPEN 待业主风险裁决轮"
                    "（共享数据族未闭风险；park 泄漏处置保留义务；本轮命中路 A 族获得 B57 外独立双源"
                    "复现补强）；③ISSUE-P07-006/009/052/050/059 等 OPEN 项维持（结论留业主定向）；"
                    "④OPEN issues 维持")

MF_B62_NOTE = (" P09 round 9 (S-20261219-001, batch P09-B62): ISSUE-P07-010 closure registration round "
    "per the owner adjudication (AIS-dev item 42, 2026-12-19): keep the asm-faithful original behavior "
    "(no production synchronization added) and close the issue as a standing risk disclosure. The "
    "closure resolution cites the in-repo evidence chain: the B57 dual-source probe capture of the "
    "shared-data family (main :132/:133 reads vs func1 :100 writes at the +0x304/+0x356 twin slots, "
    "probe batch 9/18 + independent 6/10 rounds, excerpt ART-P09-0026/EV-P09-001), the B60 in-repo "
    "excerpt registration (EV-P09-001..003 = ART-P09-0026..0028) that made the out-of-repo race-gate "
    "logs independently reviewable, and the B61 hit-path same-family independent re-capture (dual-source "
    "14/20 red rounds + bare 2/2 process_web_search_cost missing; the :98/:147 predicted pair disclosed "
    "zero-hit; EV-P09-004/ART-P09-0031). The race is the original binary's behavior (asm-faithful, not "
    "reconstruction-introduced); the production stance stays no-synchronization; the resolution is the "
    "standing risk disclosure face. The park-leak retain-or-hand-over obligation resolves as RETAIN per "
    "the B56 acceptance record (the w44d GSCWRM test-face permanent-park goroutine leak stays a standing "
    "disclosure per the ISSUE-P09-001 same-family note, not handed over). The lifecycle-family "
    "remediation stays valid (hdrSignal HB seams x4 + EmptyBranch cross-round await-key fix + c2 "
    "independent ctx, VAL-P09-0016..0019). IT ISSUE-P07-010 OPEN->CLOSED (closure paragraph appended to "
    "the B57 errata resolution; updated_at/closed_at anchored); checkpoint open_issue_ids 14->13; zero "
    "production face (reconstruction/ and go.mod/go.sum untouched, functions_completed=0); the other "
    "five race-family issues stay OPEN with risk states. Registration: p09_b9_register.py ART-P09-0032 "
    "self-row; REG 4259->4260; VR +VAL-P09-0030 (in-envelope terminal gate) + VAL-P06-002 v181 follow; "
    "snapshot 036 v180->v181 (4260 rows, bump-before-snapshot); BT/PT +P09-B62; SH S-20261219-001; "
    "terminal gate inside the envelope sequentially: common/script self-test + --verify + bare validator "
    "+ dual-tree gofmt + middleware whole-package -race x10 0 race + bare run + app full-module sweep no "
    "skip exactly 35 ok 0 FAIL (no p03 re-run: dependency plane untouched, the B57/B60/B61 zero-bump "
    "precedent).")

SH_ROW_GOAL = "P09-B62 ISSUE-P07-010 业主裁决结案登记轮（MOD-011）"
SH_ROW_WORK = ("p09_b9_register.py 生产（ART-P09-0032 自注册，IT ISSUE-P07-010 OPEN→CLOSED 决议追加结案段，"
    "快照 v181@4260 行 0 drift，锚点 {T}，零生产面：reconstruction/、go.mod/go.sum 零触碰）；业主裁决="
    "AIS-dev item 42（2026-12-19）维持 asm 保真原行为不加生产同步以风险披露口径结案；park 泄漏 retain "
    "常设披露不移交；终门在信封内顺序跑全绿")
SH_ROW_ARTS = "ART-P09-0032（本脚本 REGISTRATION_SCRIPT）"
SH_ROW_NOTES = ("开批+收口同轮（B22..B61 先例链）；证据链=B57 双源探针（ART-P09-0026/EV-P09-001）+B60 在库"
    "摘录（EV-P09-001..003=ART-P09-0026..0028）+B61 命中路同族独立复现 14/20（EV-P09-004/ART-P09-0031）；"
    "其余五竞争族 issue OPEN 不动（结论留业主后续处置）；生命周期族 B56 整改维持有效（VAL-P09-0016..0019）")
BT_NAME = "P09 第九轮（ISSUE-P07-010 业主裁决结案登记轮）：决议追加结案段+open_issue_ids 14→13（MOD-011）"
BT_STRATEGY = ("登记轮：业主裁决（AIS-dev item 42，2026-12-19）口径落档=维持 asm 保真原行为不加生产同步，"
    "以风险披露口径结案；决议引在册证据链（B57 双源探针+B60 在库摘录+B61 命中路同族独立复现）；park 泄漏 "
    "retain；零生产面+其余五竞争族 issue 状态不动")
BT_INPUTS = ("业主裁决记录（AIS-dev item 42，2026-12-19）；IT ISSUE-P07-010 行（B57 勘误重开态）；B57 探针"
    "摘录件 ART-P09-0026/EV-P09-001；B60 摘录件 EV-P09-001..003（ART-P09-0026..0028）；B61 摘录件 "
    "EV-P09-004/ART-P09-0031")
BT_OUTPUTS = ("IT ISSUE-P07-010 CLOSED;ART-P09-0032;快照 036 v181(4260 行);VR VAL-P09-0030;"
    "BT/PT/SH/CK/MF 同步;CK open_issue_ids 14→13")
BT_CRITERIA = ("决议结案段含业主裁决出处+证据链引用+park retain+生命周期族整改维持；IT 行 010 CLOSED+"
    "closed_at 锚定；REG 4259→4260；快照 v181 4260 行 PASS 0 drift；终门 -race 十轮+sweep 35/35 ok "
    "信封内全绿；收口后 --verify+裸验证器+ONE-SHOT 拒绝")
BT_NOTE = ("；P09-B62 第九轮（S-20261219-001）：开批+收口同轮（B22..B61 先例链）——ISSUE-P07-010 按业主"
    "裁决（AIS-dev item 42）结案（维持 asm 保真+风险披露口径），park 泄漏 retain 常设披露，其余五竞争族 "
    "OPEN 不动；快照 036 v180→v181")
PT_B62_DESC = ("①IT ISSUE-P07-010 决议追加结案段（业主裁决出处 AIS-dev item 42+证据链 B57/B60/B61 引用+"
    "park 泄漏 retain+生命周期族整改维持）+状态 OPEN→CLOSED+closed_at 锚定。②CK open_issue_ids 14→13。"
    "③REG +ART-P09-0032 自注册+快照 v181。④零生产面+其余五竞争族 issue 状态不动；终门信封内顺序跑")
PT_B62_CRITERIA = ("决议结案段含业主裁决出处+证据链引用+park retain+生命周期族整改维持；IT 行 010 CLOSED+"
    "closed_at 锚定；REG 4259→4260；快照 v181 4260 行 PASS 0 drift；终门 -race 十轮+sweep 35/35 ok "
    "信封内全绿")
PT_B62_NOTE = ("；P09-B62 第九轮（S-20261219-001）：开批收口同轮（B22..B61 先例链）；业主裁决口径结案；"
    "park 泄漏 retain 常设披露；其余五竞争族 OPEN 不动（结论留业主后续处置）")

IT_010_CLOSURE = ("【S-20261219-001 结案】业主风险裁决轮（P09-B62，锚点 2026-12-19T00:00:00Z）：业主裁决"
    "（AIS-dev item 42，2026-12-19）=维持 asm 保真原行为（不加生产同步），以风险披露口径结案。证据链在册"
    "可复核：①B57 勘误重开轮（b604ed3）双源独立探针实证共享数据族活体——主程 middle_process_web_search_"
    "and_retrieval.go:132/:133 读 vs func1（0xe9e3a0）:100 写（+0x304/+0x356 孪生槽），探针批 9/18 轮+"
    "主会话独立重放 6/10 轮完整双栈，缝在场绿/摘缝即复现翻转对证（摘录件 validation/run_logs/"
    "p09_b57_excerpts.md=ART-P09-0026，EV-P09-001）；②B60 证据摘录登记轮（b23ad12）将仓外 race 门禁与"
    "验证链日志决定性摘录入库（EV-P09-001..003=ART-P09-0026..0028），外审可独立复核；③B61 竞争嫌疑族"
    "独立验证轮（6e2c6fc）命中路同族独立复现（ISSUE-P06-050 命中路=A 族同槽：主程 :132/:133 读 vs "
    "func1 :100 写，双源 s1 7/10+s2 7/10=14/20 红轮+裸跑 2/2 处理器时刻 process_web_search_cost 缺位；"
    "func1 :98 Marshal 读 vs 主程 :147/:149 合并写预测对双源 20 轮未捕获，zero-hit 如实披露；EV-P09-004"
    "=ART-P09-0031）。竞争定性=原图行为（波2b 头注 asm 保真直证），非重建引入；生产语义立场不变（不添加"
    "同步机制，proposed_solution 既定）；本决议即常设风险披露面：该 WSR 组合链命中路共享数据竞争族（含 "
    "func1 Marshal 读 vs 主程合并写同族面）作为已知原图行为风险在案保留。park 泄漏 retain-or-hand-over "
    "义务按 B56 验收记录处置=retain：w44d GSCWRM 测试面 func1 永久 park（LLM 桩停驻）goroutine 泄漏显式"
    "接受记录保留为常设披露（ISSUE-P09-001 ④同族披露口径），不移交。生命周期族（cc.ctx vs "
    "releaseContext，B/C 族）B56 整改维持有效（hdrSignal HB 缝 4 站点+EmptyBranch 跨轮键空间歧义修复+"
    "c2 独立 ctx；VAL-P09-0016..0019）。结案范围仅本 issue：ISSUE-P06-050/052/059、ISSUE-P07-006/009 "
    "其余五竞争族保持 OPEN 带风险状态，处置留业主后续。")

EXPECTED_OPEN_PRE = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052",
    "ISSUE-P06-055", "ISSUE-P06-056", "ISSUE-P06-057", "ISSUE-P06-058",
    "ISSUE-P06-059", "ISSUE-P06-060", "ISSUE-P06-061", "ISSUE-P06-062",
    "ISSUE-P07-006", "ISSUE-P07-009", "ISSUE-P07-010"]
EXPECTED_OPEN = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052",
    "ISSUE-P06-055", "ISSUE-P06-056", "ISSUE-P06-057", "ISSUE-P06-058",
    "ISSUE-P06-059", "ISSUE-P06-060", "ISSUE-P06-061", "ISSUE-P06-062",
    "ISSUE-P07-006", "ISSUE-P07-009"]


def _face_ok(r, rel, want_v, bb):
    return (r is not None and r[6] == rel and r[10] == want_v
            and r[9] == hashlib.sha256(bb).hexdigest()
            and r[8] == str(len(bb)))


# ------------------------- delivered-plane checks -----------------------------

ZERO_TOUCH_FACES = (
    ("ART-P07-0310", "reconstruction/go-lego/pkg/logger/logger_test.go", "1"),
    ("ART-P07-0311", "automation/scripts/p07_dirrect_r4e_register.py", "1"),
    ("ART-P07-0312", "reconstruction/go-lego/gin-core/router.go", "5"),
    ("ART-P07-0313", "reconstruction/go-lego/gin-core/router_test.go", "5"),
    ("ART-P07-0314", "analysis/disassembly/samples/w6_router_asm.jsonl", "1"),
    ("ART-P07-0315", "automation/scripts/p07_dirrect_r4f_register.py", "1"),
    ("ART-P07-0316", "automation/scripts/p07_dirrect_r4g_register.py", "1"),
    ("ART-P07-0317", "automation/scripts/p07_dirrect_r4h_register.py", "1"),
    ("ART-P07-0318", "automation/scripts/p07_dirrect_r4i_register.py", "1"),
    ("ART-P07-0319", "automation/scripts/p07_dirrect_r4j_register.py", "1"),
    ("ART-P07-0328", "automation/scripts/p07_dirrect_r4k_register.py", "5"),
    ("ART-P07-0332", "automation/scripts/p07_dirrect_r4l_register.py", "1"),
    ("ART-P07-0337", "automation/scripts/p07_dirrect_r4m_register.py", "1"),
    ("ART-P07-0284", "reconstruction/go-lego/prometheus/middlewares/middlewares.go", "1"),
    ("ART-P07-0293", "reconstruction/go-lego/prometheus/middlewares/middlewares_test.go", "1"),
    ("ART-P07-0301", "reconstruction/go-lego/prometheus/prometheus.go", "1"),
    ("ART-P07-0207", "reconstruction/app/internal/router/router.go", "2"),
    ("ART-P07-0294", MOD040, "13"),
    ("ART-P07-0322", "reconstruction/go-lego/gin-core/std_context.go", "1"),
    ("ART-P07-0323", "reconstruction/go-lego/prometheus/middlewares/prometheus.go", "1"),
    ("ART-P07-0324", "reconstruction/go-lego/prometheus/middlewares/prometheus_test.go", "1"),
    ("ART-P07-0325", "analysis/function_reports/W7/new_family_evidence.md", "1"),
    ("ART-P07-0326", "analysis/function_reports/W7/stdcontext_evidence.md", "1"),
    ("ART-P07-0327", "analysis/disassembly/samples/w7_asm.jsonl", "1"),
    ("ART-P07-0329", "analysis/function_reports/W9/w9_eq_evidence.md", "1"),
    ("ART-P07-0330", "validation/w9_probe/instruction_comparison.md", "1"),
    ("ART-P07-0331", "analysis/disassembly/samples/w9_eq_orig_disasm.jsonl", "1"),
    ("ART-P07-0333", "reconstruction/app/main.go", "1"),
    ("ART-P07-0334", "reconstruction/app/internal/pkg/db/db.go", "1"),
    ("ART-P07-0336", "reports/p07_module_overview.md", "1"),
    ("ART-P07-0244", "reconstruction/app/internal/router/middleware/middle_process_retrieval_w44b_test.go", "6"),
    ("ART-P07-0251", "reconstruction/app/internal/router/middleware/middle_process_web_search_w44c_test.go", "2"),
)

B60_ZT_FACES = (
    (ART_GO_MOD, GO_MOD, "8"),
    (ART_GO_SUM, GO_SUM, "5"),
    (ART_W46_TEST, W46_TEST_REL, "5"),
    (ART_VAL, P03VAL, "4"),
    (ART_MX_SCRIPT, MATRIX_SCRIPT, "1"),
    (ART_MX_JSON, MATRIX_JSON, "1"),
    (ART_MX_MD, MATRIX_MD, "1"),
    (ART_DEPCSV, DEPCSV, "4"),
    (ART_REP, P03REP, "5"),
    (ART_B5, "automation/scripts/p09_b5_register.py", "1"),
    (ART_B6, "automation/scripts/p09_b6_register.py", "1"),
    (ART_B7, "automation/scripts/p09_b7_register.py", "1"),
)

B61_ZT_FACES = (
    ("ART-P09-0030", "automation/scripts/p09_b8_register.py", "1"),
    ("ART-P09-0031", "validation/run_logs/p09_b61_excerpts.md", "1"),
)


def deliverable_findings():
    """Round-specific deliverable invariants over the CURRENT disk bytes."""
    f = []
    # 探针件零残留（B61 探针面清理后盘面对账，B62 沿用同不变量）
    for rel in ("reconstruction/app/internal/web/service/chat_service/p9b8_052_probe_test.go",
                "reconstruction/app/internal/web/service/chat_service/p9b8_009_probe_test.go",
                "reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go",
                "reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go"):
        if os.path.exists(f"{ROOT}/{rel}"):
            f.append(f"probe file still present: {rel}")
    # 零生产面：本轮目标面 sha 对账（轮前快照锚）
    presnap = f"{HARNESS_DIR}/p09b9_presnap/target_files.sha"
    if not os.path.exists(presnap):
        f.append(f"missing presnap sha list: {presnap}")
    else:
        for line in open(presnap, encoding="utf-8"):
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

def build_registry(ar0, T):
    """Appends only the self-row (ART-P09-0032)."""
    return common.append_registry_row(ar0, common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P09-0030"), "append-self")


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i = common.find_row(out, 0, "VAL-P06-002", "vr-follow")
    if out[i][14] != T:
        if out[i][14] != PREV_ANCHOR:
            sys.exit(f"PRE-WRITE REFUSAL: VAL-P06-002 executed_at drifted")
        out[i][14] = T
    if SNAP181_FOLLOW in (out[i][15] or ""):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v181 marker already present")
    if not (out[i][15] or "").endswith(SNAP180_FOLLOW):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 note tail drifted (want v180 follow)")
    out[i][15] = out[i][15] + SNAP181_FOLLOW
    d = VR_VAL_0030
    row = [d["vid"], d["vtype"], d["scope_type"], d["scope_id"], d["tname"],
           d["tenv"], BINARY_ID, "-", d["expect"], d["actual"], "PASS", "-",
           d["ev"], d["art"], T, d["notes"]]
    out = common.append_row(out, row, None, f"append-{d['vid']}")
    return out


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-19", SH_ROW_GOAL, "P09", BATCH, "-", SH_ROW_WORK.replace("{T}", T),
           SH_ROW_ARTS, "0", "0", "0", "tracking/session/session_checkpoint.json",
           CK_B62_NEXT_PLAN, SH_ROW_NOTES]
    return common.append_row(sh_rows, row, PREV_SESSION, "append-sh")


def build_pt(pt_rows, T):
    row = [BATCH, "P09", BT_NAME, PT_B62_DESC, "P09-B61", "P1_HIGH", "COMPLETED",
           "AI", BATCH, BT_INPUTS, BT_OUTPUTS, PT_B62_CRITERIA, T, T, PT_B62_NOTE]
    return common.append_row(pt_rows, row, "P09-B61", "append-pt")


def build_bt(bt_rows):
    row = [BATCH, "MOD-011", BT_NAME, BT_STRATEGY, "", "0", "P1_HIGH", "P09-B61",
           "2", "2", "COMPLETED", SESSION, BT_INPUTS, BT_OUTPUTS, BT_CRITERIA,
           BT_NOTE]
    return common.append_row(bt_rows, row, "P09-B61", "append-bt")


def build_ck(c, T):
    new_c = common.checkpoint_update(
        c,
        {"current_phase": MF_STATUS, "current_batch_id": BATCH,
         "last_session_id": SESSION, "last_completed_task_id": BATCH,
         "last_checkpoint_time": T, "next_session_plan": CK_B62_NEXT_PLAN},
        want={"current_phase": MF_STATUS, "current_batch_id": "P09-B61",
              "current_module_id": "MOD-011", "last_completed_task_id": "P09-B61",
              "last_checkpoint_time": PREV_ANCHOR, "last_session_id": PREV_SESSION},
        notes_append=CK_B62_NOTE, notes_spent_marker=CK_B62_PREFIX,
        notes_guard_prefix=CK_B61_PREFIX, tag="ck-b62",
        open_issue_remove=("ISSUE-P07-010",))
    if new_c["open_issue_ids"] != EXPECTED_OPEN:
        sys.exit("FATAL: checkpoint open_issue_ids post-state drifted (want the 13-id list)")
    if CK_B60_PREFIX not in new_c["notes"] or CK_B59_PREFIX not in new_c["notes"]:
        sys.exit("FATAL: checkpoint 2-hop history broken in the built notes")
    return new_c


def build_mf(m, T):
    return common.manifest_update(
        m, MF_B62_NOTE, MF_B62_PREFIX, MF_B61_PREFIX,
        status_expect=MF_STATUS, binary_id_expect=BINARY_ID, tag="mf-b62")


def bump_snap_row(r36, snap_path, T):
    if r36[10] != "180" or (r36[13] or "").endswith(SNAP181_DESC) \
            or r36[11] != PREV_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: {SNAP_ROW} not at the v180 pre-state")
    r = r36[:]
    r[8] = str(os.path.getsize(snap_path))
    r[9] = hashlib.sha256(open(snap_path, "rb").read()).hexdigest()
    r[10] = "181"
    r[11] = T
    r[12] = SESSION
    r[13] = r[13] + SNAP181_DESC
    return r


def build_it_010(it_rows, T):
    """THE B62 round face: ISSUE-P07-010 OPEN->CLOSED with the closure
    paragraph appended to the B57 errata resolution. Guards pin the exact
    B57 pre-state (status/updated_at/closed_at/resolution head+tail)."""
    out = [r[:] for r in it_rows]
    i = common.find_row(out, 0, "ISSUE-P07-010", "it-010")
    r = out[i]
    if r[8] != "OPEN" or r[16] != "" or r[15] != IT_010_UPDATED_PRE:
        sys.exit(f"PRE-WRITE REFUSAL: it-010 pre-state drifted "
                 f"(status={r[8]!r} updated={r[15]!r} closed={r[16]!r})")
    res = r[12] or ""
    if not res.startswith(IT_010_RES_HEAD) or not res.endswith(IT_010_RES_TAIL):
        sys.exit("PRE-WRITE REFUSAL: it-010 resolution drifted off the B57 errata state")
    r[8] = "CLOSED"
    r[12] = res + IT_010_CLOSURE
    r[15] = T
    r[16] = T
    return out


def _go_env(idc=None):
    env = dict(os.environ, GOTOOLCHAIN="go1.21.5")
    if idc:
        env["QIHOO_IDC"] = idc
    return env


# ----------------------------- production -------------------------------------

def _it_face(it_rows, fail):
    """Round-open issue pins (B61 terminal state)."""
    pins = {
        "ISSUE-P06-050": ("OPEN", "2026-11-28T11:59:34Z"),
        "ISSUE-P06-052": ("OPEN", "2026-11-28T14:17:32Z"),
        "ISSUE-P06-059": ("OPEN", "2026-11-30T10:43:37Z"),
        "ISSUE-P07-006": ("OPEN", "2026-12-10T00:00:00Z"),
        "ISSUE-P07-009": ("OPEN", "2026-12-10T00:00:00Z"),
        "ISSUE-P06-062": ("OPEN", IT_062_UPDATED_PRE),
        "ISSUE-P07-010": ("OPEN", IT_010_UPDATED_PRE),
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
    if r62 is not None and not (r62[12] or "").startswith(IT_062_RES_HEAD):
        fail.append("ISSUE-P06-062 resolution head drifted off the B61 note state")
    r010 = byid.get("ISSUE-P07-010")
    if r010 is not None:
        res = r010[12] or ""
        if not res.startswith(IT_010_RES_HEAD) or not res.endswith(IT_010_RES_TAIL):
            fail.append("ISSUE-P07-010 resolution drifted off the B57 errata state")
        if "【S-20261219-001 结案】" in res:
            fail.append("ISSUE-P07-010 closure paragraph already present (target spent)")


def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"P09-B62 anchor {ANCHOR}")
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
    if byid.get(SNAP_ROW) is not None and byid[SNAP_ROW][10] == "181":
        hits.append("artifact_registry: ART-P06-036 already at v181")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_B62_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: the P09-B62 paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_B62_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: the P09-B62 paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-20:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    if any(r and r[0] == "VAL-P09-0030" for r in _vr0[1:]):
        hits.append("validation_results: VAL-P09-0030 row already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP181_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v181 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0 = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0, 16, "batch_tasks(guard)")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        hits.append("batch_tasks: P09-B62 row already present")
    _pt0 = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0, 15, "project_tasks(guard)")
    if any(r and r[0] == BATCH for r in _pt0[1:]):
        hits.append("project_tasks: P09-B62 row already present")
    _it0 = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(_it0, 17, "issue_tracker(guard)")
    _r010g = [r for r in _it0[1:] if r and r[0] == "ISSUE-P07-010"]
    if _r010g and (_r010g[0][8] == "CLOSED"
                   or "【S-20261219-001 结案】" in (_r010g[0][12] or "")):
        hits.append("issue_tracker: ISSUE-P07-010 already closed/carries the closure note")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != MF_STATUS \
            or _ck0.get("current_phase") != MF_STATUS \
            or _ck0.get("current_batch_id") != "P09-B61" \
            or _ck0.get("current_module_id") != "MOD-011" \
            or _ck0.get("last_completed_task_id") != "P09-B61" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-B61 state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the B61 base")
    if _ck0.get("next_session_plan") != CK_B61_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    _ckn = _ck0.get("notes", "")
    if CK_B62_PREFIX in _ckn or CK_B61_PREFIX not in _ckn \
            or CK_B60_PREFIX not in _ckn or CK_B59_PREFIX not in _ckn:
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted (2-hop chain)")
    if _ck0.get("open_issue_ids") != EXPECTED_OPEN_PRE:
        sys.exit("PRECONDITION REFUSAL: checkpoint open_issue_ids drifted "
                 "(want the unchanged 14-id list)")
    if _mf0.get("status") != MF_STATUS or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    _mfn = _mf0.get("notes", "")
    if MF_B62_PREFIX in _mfn or MF_B61_PREFIX not in _mfn \
            or MF_B60_PREFIX not in _mfn or MF_B59_PREFIX not in _mfn:
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted (2-hop chain)")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={(ar0[-1][0] if ar0 and ar0[-1] else None)!r})")
    for aid, rel, want_v in ZERO_TOUCH_FACES + B60_ZT_FACES + B61_ZT_FACES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    if len(_vr0) - 1 != VR_ROWS_PRE or not _vr0 or not _vr0[-1] \
            or _vr0[-1][0] != "VAL-P09-0029":
        sys.exit("PRECONDITION REFUSAL: validation_results rows/tail drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(SNAP180_FOLLOW) \
            or SNAP179_FOLLOW not in _v2m[0][15]:
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v180 tail state")
    r036 = byid.get(SNAP_ROW)
    if r036 is None or r036[10] != "180" \
            or not (r036[13] or "").endswith(SNAP180_DESC):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v180 pin")
    snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if snap0.get("rows_total") != SNAP_ROWS_PRE or snap0.get("result") != "PASS" \
            or snap0.get("executed_at") != r036[11] or r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    _ev0 = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(_ev0, 13, "evidence_registry(pre)")
    if len(_ev0) - 1 != EVREG_ROWS_PRE or not _ev0 or not _ev0[-1] \
            or _ev0[-1][0] != "EV-P09-004":
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: session_history rows/tail drifted")
    if len(_bt0) - 1 != BT_ROWS_PRE or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != "P09-B61" or _bt0[-1][10] != "COMPLETED":
        sys.exit("PRECONDITION REFUSAL: batch_tasks tail drifted")
    _pt_rows = len(_pt0) - 1
    if _pt_rows != PT_ROWS_PRE or not _pt0 or not _pt0[-1] \
            or _pt0[-1][0] != "P09-B61":
        sys.exit("PRECONDITION REFUSAL: project_tasks drifted")
    if len(_it0) - 1 != IT_ROWS or not _it0 or not _it0[-1] \
            or _it0[-1][0] != "ISSUE-P09-001" or _it0[-1][8] != "CLOSED":
        sys.exit("PRECONDITION REFUSAL: issue_tracker tail drifted")
    _ifail = []
    _it_face(_it0, _ifail)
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
    if any(ln not in _gm0_txt for ln in GO_MOD_PINS):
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
                 "— the disk plane must equal the B61 terminal byte-for-byte")
    for tree in (GOLEGO, APP):
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/{tree}"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean on {tree}: "
                     f"{r.stdout.strip()[:200]}")

    # ---- dry-run builders on the pre-state ----
    new_pt = build_pt(_pt0, T)
    new_bt = build_bt(_bt0)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr_dry = build_vr(_vr0, T)
    if len(new_vr_dry) - 1 != VR_ROWS_FINAL:
        sys.exit(f"DRY-RUN FAIL: final VR rows {len(new_vr_dry) - 1} != {VR_ROWS_FINAL}")
    new_it_dry = build_it_010(_it0, T)
    if len(new_it_dry) - 1 != IT_ROWS:
        sys.exit(f"DRY-RUN FAIL: final IT rows {len(new_it_dry) - 1} != {IT_ROWS}")
    _i010d = common.find_row(new_it_dry, 0, "ISSUE-P07-010", "dry-it")
    if new_it_dry[_i010d][8] != "CLOSED" or new_it_dry[_i010d][16] != T:
        sys.exit("DRY-RUN FAIL: the IT 010 closure state wrong")
    _reg_dry = build_registry(ar0, T)
    if len(_reg_dry) - 1 != FINAL_ROWS:
        sys.exit(f"DRY-RUN FAIL: final rows {len(_reg_dry) - 1} != {FINAL_ROWS}")
    common.scan_new_files("production", [os.path.abspath(__file__)],
                          extra_exclude=tuple(P09_SHAPE_ALLOWLIST)
                          + (BINARY_ID.split(":", 1)[1],))
    common.scan_new_record_texts(
        CK_B62_NOTE, MF_B62_NOTE, SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES, SH_ROW_ARTS, CK_B62_NEXT_PLAN, CK_B61_NEXT_PLAN,
        SNAP181_FOLLOW, SNAP181_DESC, SELF_DESC, BT_NAME, BT_STRATEGY,
        BT_INPUTS, BT_OUTPUTS, BT_CRITERIA, BT_NOTE, PT_B62_DESC,
        PT_B62_CRITERIA, PT_B62_NOTE, IT_010_CLOSURE,
        VR_VAL_0030["tname"], VR_VAL_0030["tenv"], VR_VAL_0030["expect"],
        VR_VAL_0030["actual"], VR_VAL_0030["notes"])

    # ============ Transaction ============
    plane = [REG, SNAP, VR, SH, CK, MF, BT, PT, EVREG, IT, FP, MT, MM, FM,
             DEPCSV, P03REP, P03VAL,
             GO_MOD, GO_SUM, MATRIX_SCRIPT, MATRIX_JSON, MATRIX_MD, W46_TEST_REL,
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
             SCRIPT_REL]
    plane += [rel for _, rel, _ in ZERO_TOUCH_FACES + B60_ZT_FACES + B61_ZT_FACES]
    plane = sorted(set(f"{ROOT}/{x}" for x in plane))
    states = common.save_states(plane)
    try:
        # ---- (a) the IT closure ----
        new_it = build_it_010(_it0, T)
        common.atomic_write(f"{ROOT}/{IT}", common.rows_to_bytes(new_it))
        common.assert_cols(common.read_csv(f"{ROOT}/{IT}"), 17, "issue_tracker(final)")
        # ---- (b) tracking planes ----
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
        # ---- (c) registry ----
        new_ar = build_registry(ar0, T)
        if len(new_ar) - 1 != FINAL_ROWS:
            sys.exit(f"FATAL: final registry rows {len(new_ar) - 1} != {FINAL_ROWS}")
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")
        # ---- (d) snapshot regeneration + the 036 bump (bump BEFORE snapshot) ----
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
        if _b[SNAP_ROW][9] != common.sha256(f"{ROOT}/{SNAP}") \
                or _b[SNAP_ROW][8] != str(os.path.getsize(f"{ROOT}/{SNAP}")):
            sys.exit("FATAL: 036 does not pin the on-disk snapshot")
        for aid, rel, _ in ZERO_TOUCH_FACES + B60_ZT_FACES + B61_ZT_FACES:
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}"):
                sys.exit(f"FATAL: the zero-touch face {aid} drifted")
        # ---- zero-touch integrity ----
        common.assert_zero_touch(states, [f"{ROOT}/{x}" for x in
            ("AGENTS.md", EVREG, FP, MT, MM, FM, DEPCSV, P03REP, P03VAL,
             GO_MOD, GO_SUM, MATRIX_SCRIPT, MATRIX_JSON, MATRIX_MD, W46_TEST_REL,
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
             "automation/scripts/p09_b8_register.py")]
            + [f"{ROOT}/{rel}" for _, rel, _ in ZERO_TOUCH_FACES + B60_ZT_FACES + B61_ZT_FACES])
        for rel in (VR, SH, CK, MF, BT, PT, REG, SNAP, IT):
            if open(f"{ROOT}/{rel}", "rb").read() == states[f"{ROOT}/{rel}"]:
                sys.exit(f"FATAL: expected-change face byte-identical: {rel}")
        if common.read_csv(f"{ROOT}/{EVREG}") != [r[:] for r in _ev0]:
            sys.exit("FATAL: ZERO-TOUCH violated: evidence_registry rows modified")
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
        _it_now = common.read_csv(f"{ROOT}/{IT}")
        if len(_it_now) != len(_it0):
            sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker row count changed")
        _i010 = common.find_row(_it0, 0, "ISSUE-P07-010", "zt-it")
        for _j, (_a, _b2) in enumerate(zip(_it0, _it_now)):
            if _j == _i010:
                if _b2[:8] != _a[:8] or _b2[9:12] != _a[9:12] \
                        or _b2[13:15] != _a[13:15]:
                    sys.exit("FATAL: ZERO-TOUCH violated: ISSUE-P07-010 moved "
                             "beyond the status/resolution/updated_at/closed_at coupling")
                if _b2[8] != "CLOSED" or _b2[16] != T \
                        or _b2[12] != _a[12] + IT_010_CLOSURE:
                    sys.exit("FATAL: ZERO-TOUCH violated: the IT 010 closure coupling wrong")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker pre-round "
                         "rows modified")
        if not common.snapshot_prefix(states, f"{ROOT}/{SH}"):
            sys.exit("FATAL: ZERO-TOUCH violated: session_history pre-round rows modified")
        _vr_now = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr_now) != len(_vr0) + 1:
            sys.exit("FATAL: validation_results row count drifted")
        _i_v2e = common.find_row(_vr0, 0, "VAL-P06-002", "zt-vr")
        for _j, (_a, _b2) in enumerate(zip(_vr0, _vr_now)):
            if _j == _i_v2e:
                if _b2[:14] != _a[:14] or _b2[14] != T \
                        or _b2[15] != _a[15] + SNAP181_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v181 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        if _vr_now[-1][0] != "VAL-P09-0030" or _vr_now[-1][10] != "PASS" \
                or _vr_now[-1][14] != T:
            sys.exit("FATAL: ZERO-TOUCH violated: the VAL-P09-0030 append row moved")
        if open(f"{ROOT}/{CK}", "rb").read() != common.dump_json_nl(new_ck):
            sys.exit("FATAL: ZERO-TOUCH violated: checkpoint moved beyond the built state")
        if open(f"{ROOT}/{MF}", "rb").read() != common.dump_json_nl(new_mf):
            sys.exit("FATAL: ZERO-TOUCH violated: manifest moved beyond the built state")
        _ck_f = json.load(open(f"{ROOT}/{CK}", encoding="utf-8"))
        _it_open_now = [x[0] for x in _it_now[1:] if x[8] == "OPEN"]
        if sorted(_ck_f["open_issue_ids"]) != sorted(_it_open_now) \
                or "ISSUE-P07-010" in _ck_f["open_issue_ids"]:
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
                (os.path.abspath(__file__), ("--verify",), "P09B9 VERIFY PASS")):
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
                         f"VAL-P09-0030); rolling back all files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1",
                            "./internal/router/middleware/"],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        if t.returncode != 0 or "FAIL" in _tout or "ok  " not in t.stdout:
            sys.exit(f"FATAL: terminal gate failed (middleware bare run "
                     f"rc={t.returncode}, VR row VAL-P09-0030); rolling back all "
                     f"files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1", "-p", "1", "./..."],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        _ok_n = len([ln for ln in _tout.splitlines() if ln.startswith("ok ")])
        if t.returncode != 0 or "FAIL" in _tout or _ok_n != 35:
            sys.exit(f"FATAL: terminal gate failed (app sweep rc={t.returncode}, "
                     f"ok={_ok_n} want 35, VR row VAL-P09-0030); rolling back all "
                     f"files\n{_tout[-1200:]}")
    except BaseException:
        common.rollback(states)
        raise
    finally:
        os.chdir(os.path.abspath(os.path.dirname(__file__)))

    print("OK P09-B62 written with anchor " + T)
    print("  the P09 ninth round (ISSUE-P07-010 owner-adjudication closure "
          "registration): IT OPEN->CLOSED with the closure paragraph appended to "
          "the B57 errata resolution per AIS-dev item 42 (2026-12-19) - keep the "
          "asm-faithful original behavior, no production synchronization, close "
          "as a standing risk disclosure; the resolution cites the in-repo "
          "evidence chain (B57 dual-source probe ART-P09-0026/EV-P09-001, B60 "
          "in-repo excerpts EV-P09-001..003, B61 hit-path same-family "
          "independent re-capture 14/20 EV-P09-004/ART-P09-0031); the park-leak "
          "retain-or-hand-over obligation resolves as RETAIN per the B56 "
          "acceptance record; the lifecycle-family remediation stays valid "
          "(VAL-P09-0016..0019); checkpoint open_issue_ids 14->13 (= the "
          "issue_tracker OPEN set); zero production face (reconstruction/ and "
          "go.mod/go.sum untouched); the other five race-family issues stay OPEN "
          "with risk states; ART-P09-0032 (this script) registered "
          "(REG 4259->4260); VR +VAL-P09-0030 + VAL-P06-002 v181 follow; BT/PT "
          "+P09-B62, SH S-20261219-001, snapshot 036 v181 (4260 rows PASS 0 "
          "drift); the terminal gate ran common/script self-test + --verify + "
          "bare validator + dual-tree gofmt + middleware whole-package -race x10 "
          "+ bare run + full-module sweep with NO skip, sequentially INSIDE the "
          "envelope (no p03 re-run: the dependency plane is untouched, the "
          "B57/B60/B61 zero-bump precedent)")


# ------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the P09-B62 terminal state "
                 f"(rows={len(ar) - 1}, tail={(ar[-1][0] if ar and ar[-1] else None)!r})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    if self_row is None or self_row[12] != SESSION or self_row[6] != SCRIPT_REL \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)) or self_row[10] != "1":
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} reg==disk state")
    for aid, rel, want_v in ZERO_TOUCH_FACES + B60_ZT_FACES + B61_ZT_FACES:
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
    if r36 is None or r36[10] != "181" or not (r36[13] or "").endswith(SNAP181_DESC) \
            or r36[11] != ANCHOR:
        sys.exit("VERIFY FAIL: 036 not at v181")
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
            or ck.get("next_session_plan") != CK_B62_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint phase/batch/module pointers drifted")
    if ck.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit(f"VERIFY FAIL: open_issue_ids not at the closed 13-id state "
                 f"({ck.get('open_issue_ids')})")
    if CK_B62_PREFIX not in ck.get("notes", "") \
            or CK_B61_PREFIX not in ck.get("notes", "") \
            or CK_B60_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    s62 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s62) != 1 or s62[0][4] != BATCH or s62[0][3] != "P09" \
            or s62[0][8] != "0" or s62[0][10] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS or mf.get("binary_id") != BINARY_ID \
            or MF_B62_PREFIX not in mf.get("notes", "") \
            or MF_B61_PREFIX not in mf.get("notes", "") \
            or MF_B60_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/P09-B62 paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    if len(vr) - 1 != VR_ROWS_FINAL or not vr or not vr[-1] \
            or vr[-1][0] != "VAL-P09-0030":
        sys.exit("VERIFY FAIL: validation_results rows/tail drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP181_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v181 follow state")
    for m in (SNAP172_FOLLOW, SNAP173_FOLLOW, SNAP174_FOLLOW, SNAP175_FOLLOW,
              SNAP176_FOLLOW, SNAP177_FOLLOW, SNAP178_FOLLOW, SNAP179_FOLLOW,
              SNAP180_FOLLOW):
        if m not in _v2[0][15]:
            sys.exit("VERIFY FAIL: VAL-P06-002 snapshot-follow chain broken")
    row = [x for x in vr[1:] if x and x[0] == "VAL-P09-0030"]
    if len(row) != 1 or row[0][10] != "PASS" or row[0][14] != ANCHOR \
            or row[0][3] != "ART-P09-0032":
        sys.exit("VERIFY FAIL: the VAL-P09-0030 row missing/not-PASS/drifted")
    ev = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_PRE or not ev or not ev[-1] \
            or ev[-1][0] != "EV-P09-004":
        sys.exit("VERIFY FAIL: evidence_registry moved off the 792-row zero-touch state")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P09-001" or it[-1][8] != "CLOSED":
        sys.exit("VERIFY FAIL: issue_tracker tail not at the ISSUE-P09-001 CLOSED state")
    _i010v = [x for x in it[1:] if x and x[0] == "ISSUE-P07-010"]
    if len(_i010v) != 1:
        sys.exit("VERIFY FAIL: ISSUE-P07-010 rows != 1")
    r10 = _i010v[0]
    if r10[8] != "CLOSED" or r10[15] != ANCHOR or r10[16] != ANCHOR \
            or not (r10[12] or "").startswith(IT_010_RES_HEAD) \
            or not (r10[12] or "").endswith(IT_010_CLOSURE) \
            or (r10[12] or "").count("【S-20261219-001 结案】") != 1:
        sys.exit("VERIFY FAIL: ISSUE-P07-010 not at the B62 CLOSED closure state")
    _r62v = [x for x in it[1:] if x and x[0] == "ISSUE-P06-062"]
    if len(_r62v) != 1 or _r62v[0][8] != "OPEN" or _r62v[0][16] != "" \
            or _r62v[0][15] != PREV_ANCHOR \
            or not (_r62v[0][12] or "").startswith(IT_062_RES_HEAD):
        sys.exit("VERIFY FAIL: ISSUE-P06-062 moved off the B61 note/OPEN state")
    for iid, updated in (("ISSUE-P06-052", "2026-11-28T14:17:32Z"),
                         ("ISSUE-P06-059", "2026-11-30T10:43:37Z"),
                         ("ISSUE-P06-050", "2026-11-28T11:59:34Z"),
                         ("ISSUE-P07-006", "2026-12-10T00:00:00Z"),
                         ("ISSUE-P07-009", "2026-12-10T00:00:00Z")):
        r5 = [x for x in it[1:] if x and x[0] == iid]
        if len(r5) != 1 or r5[0][8] != "OPEN" or r5[0][16] != "" \
                or r5[0][15] != updated:
            sys.exit(f"VERIFY FAIL: {iid} moved off its pre-round OPEN state")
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
    if any(ln not in gm for ln in GO_MOD_PINS):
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
    print("P09B9 VERIFY PASS: registry 4260 rows at the P09-B62 terminal state; "
          "ART-P09-0032 (this script) reg==disk; ISSUE-P07-010 CLOSED at the "
          "owner-adjudication closure state (AIS-dev item 42: asm-faithful keep, "
          "no production sync, standing risk disclosure; resolution = B57 errata "
          "+ one closure paragraph, updated_at/closed_at anchored); checkpoint "
          "open_issue_ids 13 == the IT OPEN set; VR VAL-P09-0030 + VAL-P06-002 "
          "v181 follow; CK/MF pointers at P09-B62 with 2-hop history intact; "
          "BT/PT +P09-B62, SH S-20261219-001, snapshot 036 v181 pins the on-disk "
          "PASS record (4260 rows 0 drift); the five probed race-family issues + "
          "ISSUE-P06-062 kept at their pre-round states (zero movement); "
          "EVREG 792 zero-touch; FP/MT/MM/FM/go.mod/go.sum/matrix json+md/dep "
          "csv v4/report v5/p03 validator zero-touch")


# --------------------------------- self-test ----------------------------------

def run_self_test():
    _t = ANCHOR
    # build_it_010: happy + spent + drift refusals (synthetic rows)
    _h17 = [["h"] * 17]
    _r010 = ["ISSUE-P07-010", "SUSPECTED_DEFECT/CONCURRENCY", "t", "d", "f", "M",
             "P2", "HIGH", "OPEN", "S-A", "false", "ps",
             IT_010_RES_HEAD + "……中间段落……" + IT_010_RES_TAIL, "ART",
             "2026-12-14T00:00:00Z", IT_010_UPDATED_PRE, ""]
    _it2 = build_it_010(_h17 + [_r010], _t)
    assert _it2[1][8] == "CLOSED" and _it2[1][15] == _t and _it2[1][16] == _t
    assert _it2[1][12].startswith(IT_010_RES_HEAD) \
        and _it2[1][12].endswith(IT_010_CLOSURE) \
        and _it2[1][12].count("【S-20261219-001 结案】") == 1
    try:
        build_it_010(_h17 + [_it2[1][:]], _t)
        sys.exit("SELF-TEST FAIL: the spent IT 010 closure accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = _r010[:]
    _bad[12] = "drifted resolution body"
    try:
        build_it_010(_h17 + [_bad], _t)
        sys.exit("SELF-TEST FAIL: the drifted IT 010 resolution accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the REAL face must be in a state-consistent way (dual-state: the
    # in-envelope self-test runs AFTER the IT closure write, so the closure
    # paragraph exists only post-transaction; the B57 errata state exists
    # only pre-transaction — both states must pass)
    it = common.read_csv(f"{ROOT}/{IT}")
    r10 = [x for x in it[1:] if x and x[0] == "ISSUE-P07-010"]
    if len(r10) != 1:
        sys.exit("SELF-TEST FAIL: ISSUE-P07-010 rows != 1")
    res = r10[0][12] or ""
    if "【S-20261219-001 结案】" in res:
        if res.count("【S-20261219-001 结案】") != 1:
            sys.exit("SELF-TEST FAIL: the closure paragraph is not unique in the resolution")
        if r10[0][8] != "CLOSED" or not r10[0][16]:
            sys.exit("SELF-TEST FAIL: the closure paragraph present but status/closed_at not CLOSED")
    else:
        if not res.startswith(IT_010_RES_HEAD) or not res.endswith(IT_010_RES_TAIL):
            sys.exit("SELF-TEST FAIL: the resolution is in an unknown state (neither "
                     "the B57 errata state nor the closure state)")
        if r10[0][8] != "OPEN" or r10[0][16] != "":
            sys.exit("SELF-TEST FAIL: the B57 state present but status/closed_at moved")
    # bump_snap_row: happy + spent guards (synthetic row)
    import tempfile
    with tempfile.TemporaryDirectory() as td:
        _snap = os.path.join(td, "snap.json")
        open(_snap, "wb").write(b'{"rows_total": 4260, "result": "PASS"}')
        _r36 = ["ART-P06-036", "T", "B", "", "", "REG", SNAP, "JSON",
                "1650", "0" * 64, "180", PREV_ANCHOR, PREV_SESSION,
                "desc" + SNAP180_DESC, "VERIFIED", ""]
        _r = bump_snap_row(_r36[:], _snap, _t)
        assert _r[10] == "181" and _r[11] == _t and _r[12] == SESSION \
            and _r[13].endswith(SNAP181_DESC)
        _r36_bad = _r36[:]; _r36_bad[10] = "181"
        try:
            bump_snap_row(_r36_bad, _snap, _t)
            sys.exit("SELF-TEST FAIL: the spent snap bump accepted")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
    # build_vr: happy + spent refusal (synthetic)
    _vr = [["h"] * 16] + [["VAL-P06-002"] + ["x"] * 15]
    _vr[1][14] = PREV_ANCHOR
    _vr[1][15] = "chain" + SNAP180_FOLLOW
    _vr2 = build_vr(_vr, _t)
    assert len(_vr2) - 1 == 2
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(SNAP181_FOLLOW)
    assert _vr2[2][0] == "VAL-P09-0030" and _vr2[2][10] == "PASS"
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: the spent VAL-P06-002 follow accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # build_sh/bt/pt row-count arithmetic (synthetic)
    _sh = [["h"] * 14] + [[PREV_SESSION] + ["x"] * 13]
    assert len(build_sh(_sh, _t)) - 1 == 2
    _bt = [["h"] * 16] + [["P09-B61"] + ["x"] * 15]
    assert len(build_bt(_bt)) - 1 == 2
    _pt = [["h"] * 15] + [["P09-B61"] + ["x"] * 14]
    assert len(build_pt(_pt, _t)) - 1 == 2
    # build_ck: open_issue_remove + guards (synthetic checkpoint)
    _ck = {"last_session_id": PREV_SESSION, "current_batch_id": "P09-B61",
           "current_phase": MF_STATUS, "current_module_id": "MOD-011",
           "last_completed_task_id": "P09-B61", "last_checkpoint_time": PREV_ANCHOR,
           "notes": "lead" + CK_B59_PREFIX + "mid" + CK_B60_PREFIX + "mid2" + CK_B61_PREFIX,
           "open_issue_ids": EXPECTED_OPEN_PRE,
           "next_session_plan": CK_B61_NEXT_PLAN}
    _ck2 = build_ck(_ck, _t)
    assert _ck2["open_issue_ids"] == EXPECTED_OPEN \
        and _ck2["last_session_id"] == SESSION \
        and _ck2["notes"].endswith(CK_B62_NOTE) \
        and _ck2["next_session_plan"] == CK_B62_NEXT_PLAN
    # build_registry: one append on a synthetic registry
    _ar = [["h"] * 16, [SNAP_ROW] + ["x"] * 15, [REG_TAIL_PREV] + ["x"] * 15]
    _ar2 = build_registry(_ar, _t)
    assert len(_ar2) - 1 == 3 and _ar2[-1][0] == SELF_ART \
        and _ar2[-1][10] == "1" and _ar2[-1][6] == SCRIPT_REL
    print("SELF-TEST PASS: build_it_010 happy+spent+drift refusals with the "
          "closure coupling asserted; the REAL ISSUE-P07-010 face dual-state "
          "checked (B57 errata pre-state / closure post-state); bump_snap_row "
          "v180->v181 happy+spent; build_vr follow+append arithmetic and spent "
          "refusal; build_sh/bt/pt arithmetic; build_ck 13-id removal + guard "
          "chain; build_registry one self-row append")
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
