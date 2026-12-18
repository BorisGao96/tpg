#!/usr/bin/env python3
"""P09-B61 第八轮（竞争嫌疑族独立验证轮；import p07_register_common；直系前继=p09_b7/B60，前前继=p09_b6/B59，2 跳口径）。

五个竞争嫌疑 issue 按 B57 已确立的探针方法论逐族独立取证定真伪（测试面时序缝移除/整形取证；
双源独立捕获；真翻转对证；捕获不到的预测对如实披露 zero-hit）。零生产面：reconstruction/ 生产代码、
go.mod/go.sum 零触碰（探针件=临时测试文件，取证后删除+盘面 sha 对账）；六个 issue 状态一律不动（保持
OPEN 带风险状态，结论留给业主）。
  A. 五族结论（探针日志 p09b8_*，/home/bas/tpg-harness，双源=探针批 + 主会话独立复跑批）：
     1. ISSUE-P06-052 竞争实证——func1(0xe1cf60) labelType/sendGroup/err 盒写（0xe1d034/0xe1d062/
        0xe1d3f5 区）vs 主干分支读（0xe1cbca/0xe1cd59）+二次 Marshal err 盒写（0xe1cda0）；源级对
        :413/:414/:430 vs :438/:443/:446 与 asm 坐标全对齐；s1 9/10+s2 10/10 红轮；缝在场绿 3/3；
        r5 绿轮=录参桩互斥串行化 HB（桩侧偶发序，非生产面同步）；err 盒对 r8 捕获。
     2. ISSUE-P07-009 竞争实证——func1(0xdf6140) 回填写 :192/:193/:195 vs 主测轮询读；双源 20/20
        红轮每轮 3 报告；RiskType 切片三字（:194）同族面 TSan 栈去重未单列；缝=ART-P07-0166 !race
        构建门；sync-face（同场景仅 atomic 观测）绿 3/3。
     3. ISSUE-P06-050 空路径竞争排除+命中路同族实证——空路径（chRetrieve→<-chSearch）10/10 绿（信
        道 HB）；原文「retrieval 空路径不等待」与 P3-3 勘误后 asm 事实相反，不等待的是命中路（scase1）；
        命中路缝移除（摘 datasets 桩 waitKeys/gate）s1 7/10+s2 7/10 红轮：:132/:133 读 vs func1 :100
        写（+0x304/+0x356 孪生槽=B57 同槽）双序均捕获；裸跑 2/2 处理器时刻 process_web_search_cost
        缺位；func1 :98 Marshal 读 vs 主程 :147/:149 合并写预测对未捕获（zero-hit 如实披露，B57 同口
        径）；seam 在场绿 3/3。050 竞争面=命中路=ISSUE-P07-010 A 族（B57 双源+本轮独立双源）。
     4. ISSUE-P06-059 竞争实证（原程序形态语义复现）——测试面复刻 FUNC-0xd1c0c0 原形态（锁外
        runtime.mapaccess2_faststr vs 持锁 runtime.mapassign_faststr）双源 20/20 红轮，runtime 函数
        与 issue 钉扎坐标（@0xd1c16f/@0xd1c329）同源；生产 New（B22 用户裁决同步语义）同形压力 3/3
        绿=重建面排除（行为偏差在案）。
     5. ISSUE-P07-006 锁复制风险排除（vet 告警定性成立）——go vet copylocks log.go:193:40 三跑字节
        同；按值拷贝=二进制实证镜像（96B 按值传参 @0xd1c28f；go-lego 签名 logger.go:86 按值收参+体内
        `l := cfg` 逐调用二次堆拷贝→Option 闭包持独立副本；lumberjack.Logger mu sync.Mutex 直证）；
        -race 16 goroutine 全链压力（同模块去重+独立模块面）3/3 零告警——复制体零共享，锁复制无并发
        风险；处置 A/B 选项留业主不动。
  B. ISSUE-P06-062 报告面随轮修正（注释级勘误，R4C/R4E 先例形态）：FUNC-0xdf17c0 analysis.md:19 注释
     行+evidence.json claim 两址互换纠正（nm symtab 独立复核：0x1b007b0=go:itab.context.backgroundCtx,
     context.Context / 0x2298dc0=runtime.zerobase 8B；asm LEA RAX←0x1b007b0（itab 槽 @0xdf187c）/
     LEA RBX←0x2298dc0（数据槽 @0xdf1883）同向）+metadata.json files.analysis.md 钉扎随动；
     ART-P06-3041/3042/3043 v1→v2；issue 状态保持 OPEN（外审复核后闭）。
  C. 摘录件 validation/run_logs/p09_b61_excerpts.md（ART-P09-0031 EVIDENCE）由本脚本在登记事务内从
     16 个 p09b8_* 源日志确定性生成（逐文件 sha256+字节长前置钉扎；整文件逐字节原文引用、无增删改写；
     字节同一对双名披露；fence 安全守卫）；EV-P09-004 入 evidence_registry.csv（791→792）。
  D. ART-P09-0031（EVIDENCE）+ART-P09-0030（本脚本 REGISTRATION_SCRIPT）入 artifact_registry.csv
     （4257→4259）。
  E. VR +VAL-P09-0028（五族探针取证面）+VAL-P09-0029（本轮信封内终门）；VAL-P06-002 executed_at 跟随
     v180 快照。
  F. BT/PT +P09-B61（开批收口同轮）；SH +S-20261218-004（functions_completed=0）；CK/MF 指针到 P09-B61；
     快照 ART-P06-036 v179→v180（4259 行，bump-before-snapshot）。

事务=一次性守卫+严格前置状态断言（含源日志 sha 前置对账+报告面 v1 reg==disk 前置对账）+BaseException
字节回滚（含摘录件清除+报告面三文件回滚）+零触碰断言。
终门（事务内顺序）：common --self-test→本脚本 --self-test→--verify→裸验证器→双树 gofmt→middleware
整包 -race -count=1 十轮 0 race 0 FAIL→裸跑→app 全模块 sweep 无 skip（恰 35 ok 0 FAIL）。
dep 平面零改动，无 p03 实跑（B57/B60 零 bump 轮同口径）。严禁与 verify/self-test 并发。

Usage: p09_b8_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify
"""
import hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common
from p06_txn import snapshot_gate

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])

BATCH = "P09-B61"
TASK = "P09-B61"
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

SCRIPT_REL = "automation/scripts/p09_b8_register.py"
SELF_ART = "ART-P09-0030"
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
EXCERPT_DIR = "validation/run_logs"
EXCERPT = ("p09_b61_excerpts.md", "ART-P09-0031", "EV-P09-004")
SESSION = "S-20261218-004"
ANCHOR = "2026-12-18T12:00:00Z"
PREV_SESSION = "S-20261218-003"      # p09_b7 / P09-B60
PREV_ANCHOR = "2026-12-18T08:00:00Z"
CK_B59_PREFIX = " P09-B59（S-20261218-002）："
MF_B59_PREFIX = " P09 round 6 (S-20261218-002, batch P09-B59):"
CK_B60_PREFIX = " P09-B60（S-20261218-003）："
MF_B60_PREFIX = " P09 round 7 (S-20261218-003, batch P09-B60):"
CK_B61_PREFIX = " P09-B61（S-20261218-004）："
MF_B61_PREFIX = " P09 round 8 (S-20261218-004, batch P09-B61):"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS = "P09_IN_PROGRESS"

GOLEGO = "reconstruction/go-lego"
APP = "reconstruction/app"

REG_ROWS_PRE = 4257
REG_TAIL_PREV = "ART-P09-0029"
FINAL_ROWS = 4259
SH_ROWS_PRE = 221
SH_ROWS_FINAL = 222
VR_ROWS_PRE = 284
VR_ROWS_FINAL = 286
BT_ROWS_PRE = 60
PT_ROWS_PRE = 133
IT_ROWS = 116
EVREG_ROWS_PRE = 791
EVREG_ROWS_FINAL = 792
FP_R06 = 975
FM_BUSINESS_TOTAL = 700
MM_ROWS = 40
MT_ROWS = 40
SNAP_ROWS_PRE = 4257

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

# ISSUE-P07-010/062 行在册 pin（B57/B61 轮前终态；010 本轮零触碰）
IT_010_UPDATED = "2026-12-17T20:00:00Z"
IT_062_UPDATED_PRE = "2026-12-07T00:00:00Z"

HARNESS_DIR = "/home/bas/tpg-harness"

# --------------------- 探针源日志身份锚（sha256 + 字节长） ----------------------

SRC = {
    "p09b8_052_s1_r1.log": ("b7f53e8880e1dc3b10315a4f216a73dd2b72ed64cd6dd24a2b71c980c8710c10", 6129),
    "p09b8_052_s1_r5.log": ("f50e60668b1d509d6d5841475ac78d55b99764dcf34114b5aedbcb6fe5749412", 50),
    "p09b8_052_s1_r8.log": ("672ae9a11333914b1c9f5cd3559e2fac5fe18196be50fefc8895aaaa70ed6aee", 9098),
    "p09b8_052_s2_r1.log": ("9e46f09119a7f76d9aed1f14ef2736ac6f1486fc1cb2f655e5861078839c61b5", 6129),
    "p09b8_052_seam_green_r1.log": ("00c7460e70168ddad2f7a37446c292fc06869247201d21134ffcc9531f7e68dc", 50),
    "p09b8_009_s1_r1.log": ("f3aadd6a50cef34ad92221661b0882c58baec29f40cd6d11f72ace273765fdf2", 7950),
    "p09b8_009_s2_r1.log": ("f85c9a9ffde9452f5dccd4afa576da5d3ed5cc625b814021c20ed748c62abd9b", 7950),
    "p09b8_009_seam_green_r1.log": ("574dab81dca7b429ee1af741d951a8a289e9565cb870bbb37d9e97a2f708100a", 50),
    "p09b8_050_s1_r4.log": ("7b04bc68f633d635577c78ab027d77c861859e107821dda2821cccd4be306003", 15941),
    "p09b8_050_s2_r1.log": ("13a05154fb1bacb29b9512a9acf388de774c8e8545b6f87f2707c01e5b1e0cef", 16099),
    "p09b8_050_bare_v_r1.log": ("c809e4ade5ed535772ffb2a733ebf219945a8c8120ea6f8ab45a314c33ab7a76", 311),
    "p09b8_050_empty_green_r1.log": ("38977bcdb0cb0bfe0c0ed761d4f5a3ac5ee01e1e0a546b756b3e5186ac78b6cf", 43),
    "p09b8_050_seam_green_r1.log": ("2c2333494e46cfb93762e5654ed24f83516b19a6efbdbff9e1db4972baf9b6b7", 43),
    "p09b8_059_s1_r1.log": ("ee4c71ef408149f4591587060a00e6d0069660e393e065988d5bf4c54ffdf3b1", 4628),
    "p09b8_059_s2_r1.log": ("c2041838b36194581d3ff6d1a5153697b72737ae5d5b06afaa49cd71b6fe8f5d", 4628),
    "p09b8_059_sync_green_r1.log": ("dd3fb9971cdecc0dfb4da97bc045dfbfee277dab680eaaf50edf83f64314102c", 33),
    "p09b8_006_vet_copylocks.log": ("04cbb37df57aa3cc43b7a40a62522a6061ee54713f801b26c58055ae8283cc83", 173),
    "p09b8_006_vet_copylocks_r2.log": ("04cbb37df57aa3cc43b7a40a62522a6061ee54713f801b26c58055ae8283cc83", 173),
    "p09b8_006_rot_green_r1.log": ("8d64c5d03717cc7c785aafefabcc1c0d3eac60ee28217ae77648784857482f53", 33),
}

# ------------------------- ISSUE-P06-062 报告面 v1 前置钉扎 --------------------

FIX_MD = "analysis/function_reports/FUNC-0xdf17c0/analysis.md"
FIX_EV = "analysis/function_reports/FUNC-0xdf17c0/evidence.json"
FIX_META = "analysis/function_reports/FUNC-0xdf17c0/metadata.json"
FIX_MD_SHA_V1 = "dbdfdc3080a4bd8ed5f9a44c9f92704c0c20d821d312eca3049cc7fc9a25371a"
FIX_EV_SHA_V1 = "dc760c10094ff1569be57c08be8b37ccd64bbcf7785e7f2471a80204e9e7103e"
FIX_META_SHA_V1 = "b3e5624bbb65c85382730252318c7b9f2570b66d42526b0831d3b13a30802c3f"

FIX_MD_AID = "ART-P06-3041"
FIX_META_AID = "ART-P06-3042"
FIX_EV_AID = "ART-P06-3043"

# 勘误注入 needles/v（v1 盘面字节直取；唯一匹配由 apply_patches 守卫）
FIX_MD_NEEDLE = ("        // parent = {itab 0x2298dc0(backgroundCtx), data 0x1b007b0(zerobase)}"
                 " @0xdf187c/0xdf1883；5e9 ns @0xdf188a；CALL @0xdf1894")
FIX_MD_NEW = ("        // parent = {itab 0x1b007b0(go:itab.context.backgroundCtx,context.Context),"
              " data 0x2298dc0(zerobase)} @0xdf187c/0xdf1883；5e9 ns @0xdf188a；CALL @0xdf1894"
              "（S-20261218-004/P09-B61 勘误：v1 两址互换标注（误书 itab 0x2298dc0/zerobase"
              " 0x1b007b0）；nm symtab 独立复核 0x1b007b0=go:itab.context.backgroundCtx,context.Context、"
              "0x2298dc0=runtime.zerobase 8B，asm LEA RAX←0x1b007b0（itab 槽 @0xdf187c）/"
              "LEA RBX←0x2298dc0（数据槽 @0xdf1883）同向；ISSUE-P06-062）")
FIX_EV_NEEDLE = "（backgroundCtx itab 0x2298dc0/zerobase 0x1b007b0）"
FIX_EV_NEW = ("（backgroundCtx itab 0x1b007b0/zerobase 0x2298dc0；S-20261218-004/P09-B61 勘误："
              "v1 两址互换标注，nm symtab 独立复核后纠正；ISSUE-P06-062）")
IT_062_RESOLUTION = ("【S-20261218-004/P09-B61 随轮修正】报告面两址互换已随本批修正：FUNC-0xdf17c0 "
                     "analysis.md 注释行+evidence.json claim 勘误纠正+metadata.json files 钉扎随动+"
                     "ART-P06-3041/3042/3043 v1→v2+快照 v180 随动；nm symtab 独立复核 0x1b007b0=itab/"
                     "0x2298dc0=zerobase；状态保持 OPEN 待外审复核（处置口径不动）。")

# --------------------------- §12 披露面常量（沿用 78+3 项） -----------------------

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

SNAP179_FOLLOW = "；executed_at 跟随 v179 快照（P09-B60 证据摘录登记轮）"
SNAP179_DESC = ("VAL-P06-002 验证记录（v179：P09-B60（S-20261218-003）=3 新增 EVIDENCE 件（ART-P09-0026..0028 "
    "validation/run_logs 三份摘录件）+ART-P09-0029 自注册+EV-P09-001..003 入 evidence_registry（788→791）+"
    "BT +P09-B60+PT +P09-B60+SH S-20261218-003+CK notes/plan+MF 尾注+VR 新增 VAL-P09-0027；零文件 bump、零生产面）"
    "后最终文件集重生成，行数=4257=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；"
    "语义沿革见 035 v3 描述与 ISSUE-P06-014）")
SNAP172_FOLLOW = "；executed_at 跟随 v172 快照（P07-B53 收官轮）"
SNAP173_FOLLOW = "；executed_at 跟随 v173 快照（P09-B54 首轮）"
SNAP174_FOLLOW = "；executed_at 跟随 v174 快照（P09-B55 收口轮）"
SNAP175_FOLLOW = "；executed_at 跟随 v175 快照（P09-B56 收口轮）"
SNAP176_FOLLOW = "；executed_at 跟随 v176 快照（P09-B57 勘误重开轮）"
SNAP177_FOLLOW = "；executed_at 跟随 v177 快照（P09-B58 版本特征确认轮）"
SNAP178_FOLLOW = "；executed_at 跟随 v178 快照（P09-B59 DEP-047 勘误回撤轮）"
SNAP180_FOLLOW = "；executed_at 跟随 v180 快照（P09-B61 竞争嫌疑族独立验证轮）"
SNAP180_DESC = ("VAL-P06-002 验证记录（v180：P09-B61（S-20261218-004）=ART-P09-0030..0031 新行"
                "（本脚本自注册+p09_b61_excerpts.md 摘录件 EVIDENCE）+EV-P09-004 入 evidence_registry"
                "（791→792）+报告面勘误 3 行 bump（ART-P06-3041/3042/3043 v1→v2 FUNC-0xdf17c0 两址互换"
                "注释级纠正）+IT ISSUE-P06-062 随轮修正注记（状态保持 OPEN）+BT/PT +P09-B61+SH "
                "S-20261218-004+CK/MF 指针+VR 新增 VAL-P09-0028..0029；零生产面、六 issue 状态不动）"
                "后最终文件集重生成，行数=4259=提交树登记行数，与 036 登记严格同步；生成经 "
                "p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014")

GEN_NOTE = ("由 P09-B61 登记轮 p09_b8_register.py（S-20261218-004）在登记事务内确定性生成；"
            "源日志仍在仓库外，sha256 为其身份锚；预演副本与真仓生产对本件的渲染字节一致")

B61_INTRO = (
    "- 背景：P09-B61 竞争嫌疑族独立验证轮——五个竞争嫌疑 issue 按 B57 已确立的探针方法论（测试面"
    "时序缝移除/整形取证→真实竞争复现→双源独立捕获（探针批+主会话独立复跑批）→缝在场绿/缝移除红"
    "翻转对证→zero-hit 如实披露）逐族独立取证定真伪；六 issue 状态一律不动（保持 OPEN 带风险状态，"
    "结论留业主）；零生产面（探针件=临时测试文件，取证后删除+盘面 sha 对账）。",
    "- 摘录规则：每族取能独立证明关键断言的探针轮日志；整文件逐字节原文引用、无增删改写；每段给出"
    "源路径+sha256+字节数对账锚；字节同一对（vet 双跑）双名披露。",
    "- 轮次：P09-B61（S-20261218-004；登记脚本 p09_b8_register.py ART-P09-0030；报告面勘误 bump 3 行"
    "ART-P06-3041/3042/3043 v1→v2）。",
    "- " + GEN_NOTE,
)

B61_ENTRIES = (
    ("E1", "052 源1 主捕获（:413/:414 写 vs :443/:438 读）",
     "func1 labelType/sendGroup 写 vs 主干 PushToPingCe/SendMessage 读完整双栈（goroutine 42=func1 "
     "经 func2 trampoline、goroutine 40=主测 goroutine 经 getCompletionTraceLogData）",
     (("p09b8_052_s1_r1.log", "p09b8_052_s1_r1.log"),), ""),
    ("E2", "052 err 盒对 + 绿轮机制披露",
     "s1_r8=err 盒写对（func1 :430 SendMessage 赋值 vs 主干 :446 二次 Marshal 赋值）第三报告；"
     "s1_r5=同面绿轮（桩互斥串行化使主干尾段访问 HB func1 写——桩侧偶发序，非生产面同步）",
     (("p09b8_052_s1_r8.log", "p09b8_052_s1_r8.log"), ("p09b8_052_s1_r5.log", "p09b8_052_s1_r5.log"),),
     "s1 批 9/10 红（r5 唯一绿轮）"),
    ("E3", "052 源2 独立复跑 + 缝在场绿",
     "s2_r1=主会话独立复跑批捕获（同对）；seam_green=TestSafeReviewDispatchGate 等在场 -race 绿态"
     "（主干分支不触发——缝本体）",
     (("p09b8_052_s2_r1.log", "p09b8_052_s2_r1.log"),
      ("p09b8_052_seam_green_r1.log", "p09b8_052_seam_green_r1.log"),),
     "s2 批 10/10 红"),
    ("E4", "009 源1 捕获（回填三字段对）",
     "func1 :192/:193/:195 回填写 vs 主测轮询读三报告（ART-P07-0166 !race 门摘除形态）",
     (("p09b8_009_s1_r1.log", "p09b8_009_s1_r1.log"),), ""),
    ("E5", "009 源2 独立复跑 + sync-face 绿",
     "s2_r1=独立复跑同捕获；seam_green=同场景仅 atomic 观测（不读 pt 字段）-race 绿态",
     (("p09b8_009_s2_r1.log", "p09b8_009_s2_r1.log"),
      ("p09b8_009_seam_green_r1.log", "p09b8_009_seam_green_r1.log"),),
     "双源 20/20 红轮；RiskType 切片三字（:194）同族面 TSan 栈去重未单列"),
    ("E6", "050 空路径绿 + 命中路缝在场绿",
     "空路径既有用例（无缝形态，chSearch 信道 HB 承载 func1 全部写侧 happens-before）10 轮取首轮；"
     "命中路既有用例（datasets 桩 waitKeys/gate 缝在场，g2 等 g1/func3/func4 全写侧）3 轮取首轮"
     "——同一 select 两路的缝绿对证面（用例名见摘录引文与 §12 白名单）",
     (("p09b8_050_empty_green_r1.log", "p09b8_050_empty_green_r1.log"),
      ("p09b8_050_seam_green_r1.log", "p09b8_050_seam_green_r1.log"),),
     ""),
    ("E7", "050 命中路缝移除源1（孪生槽捕获）",
     "主程 :132/:133 读 vs func1 :100 写完整双栈，偏移 +0x304/+0x356 与 B57 A 族披露同槽；"
     "本轮含 read-first 序（previous write 在后）与 write-first 序双形态",
     (("p09b8_050_s1_r4.log", "p09b8_050_s1_r4.log"),),
     "s1 批 7/10 红（3 绿轮=func1 先行完成被桩链 HB 掩蔽面）"),
    ("E8", "050 缝移除源2 独立复跑 + 裸跑缺位观测",
     "s2_r1=独立复跑捕获；bare_v=非 -race 裸跑 2/2 处理器时刻 process_web_search_cost 缺位"
     "（主程不等 g1 直接返回的可见面，B57 裸跑口径同）",
     (("p09b8_050_s2_r1.log", "p09b8_050_s2_r1.log"),
      ("p09b8_050_bare_v_r1.log", "p09b8_050_bare_v_r1.log"),),
     "s2 批 7/10 红；func1 :98 Marshal 读 vs 主程 :147/:149 合并写预测对双源 20 轮未捕获（zero-hit "
     "如实披露，B57 同口径）"),
    ("E9", "059 原形态源1（mapaccess2/mapassign 捕获）",
     "测试面复刻 FUNC-0xd1c0c0 原程序形态（锁外首查+持锁二查+持锁写）并发压力：runtime."
     "mapaccess2_faststr（探针件 :25 锁外读）vs runtime.mapassign_faststr（:34 持锁写）完整双栈"
     "——与 issue 钉扎 @0xd1c16f/@0xd1c329 的 runtime 函数同源",
     (("p09b8_059_s1_r1.log", "p09b8_059_s1_r1.log"),), ""),
    ("E10", "059 源2 独立复跑 + 生产同步语义绿",
     "s2_r1=独立复跑同捕获；sync_green=生产 New（B22 用户裁决同步语义：首查入锁）同形压力 -race 绿态"
     "——重建面排除（行为偏差在案）",
     (("p09b8_059_s2_r1.log", "p09b8_059_s2_r1.log"),
      ("p09b8_059_sync_green_r1.log", "p09b8_059_sync_green_r1.log"),),
     "双源 20/20 红轮"),
    ("E11", "07-006 vet copylocks 确定性面（双跑字节同）",
     "go vet ./internal/pkg/log/ 三跑字节同：log.go:193:40 call of logger.WithFileRotationPConfig "
     "copies lock value（lumberjack.Logger contains sync.Mutex）——告警面确定性在案",
     (("p09b8_006_vet_copylocks.log", "p09b8_006_vet_copylocks.log"),
      ("p09b8_006_vet_copylocks_r2.log", "p09b8_006_vet_copylocks_r2.log"),),
     "字节同一对（sha 04cbb37d…）双名披露"),
    ("E12", "07-006 全链并发压力绿",
     "生产 New 全链（WithFileRotationPConfig 96B 按值拷贝→go-lego `l := cfg` 二次堆拷贝→"
     "NewJSONLogger 旋转核）16 goroutine×20 轮×同模块去重+独立模块面 -race 零告警"
     "——复制体零共享，锁复制无并发风险",
     (("p09b8_006_rot_green_r1.log", "p09b8_006_rot_green_r1.log"),),
     ""),
)

EV_ID = "EV-P09-004"
EV_LOC = ("p09b8_052_s1_r1.log;p09b8_052_s1_r5.log;p09b8_052_s1_r8.log;p09b8_052_s2_r1.log;"
          "p09b8_052_seam_green_r1.log;p09b8_009_s1_r1.log;p09b8_009_s2_r1.log;"
          "p09b8_009_seam_green_r1.log;p09b8_050_s1_r4.log;p09b8_050_s2_r1.log;"
          "p09b8_050_bare_v_r1.log;p09b8_050_empty_green_r1.log;p09b8_050_seam_green_r1.log;"
          "p09b8_059_s1_r1.log;p09b8_059_s2_r1.log;p09b8_059_sync_green_r1.log;"
          "p09b8_006_vet_copylocks.log==p09b8_006_vet_copylocks_r2.log;p09b8_006_rot_green_r1.log")
EV_CLAIM = ("P09-B61（S-20261218-004）五族竞争嫌疑探针取证决定性摘录入册——052 竞争实证（func1 "
    ":413/:414/:430 写 vs 主干 :438/:443/:446 读/写，双源 19/20 红轮，asm 坐标全对齐；绿轮=桩互斥"
    "串行化 HB 机制披露）；07-009 竞争实证（回填 :192/:193/:195 vs 轮询读，双源 20/20 红轮；!race "
    "门=缝本体，sync-face 绿对证）；06-050 空路径排除（chSearch HB 10/10 绿）+命中路同族实证（:132/:133 "
    "vs :100 孪生槽双源 14/20 红轮+裸跑缺位观测；:98/:147 预测对 zero-hit 如实披露）；06-059 竞争实证"
    "（原形态语义复现 mapaccess2/mapassign 双源 20/20 红轮；生产同步语义 3/3 绿=重建面排除）；07-006 "
    "锁复制风险排除（vet copylocks 确定性面+全链并发压力 3/3 绿+按值拷贝二进制镜像引用链）；六 issue "
    "状态不动，结论留业主")
EV_NOTES = ("源日志在仓库外 /home/bas/tpg-harness；摘录件逐段带 source+sha256+字节对账锚；字节同一对"
    "（vet 双跑 sha 04cbb37d）双名披露；摘录件由 p09_b8_register.py 事务内确定性生成（源 sha256 前置"
    "钉扎），预演与生产渲染字节一致；探针件（临时测试文件）取证后删除，零生产面")
EXCERPT_DESC = ("P09-B61 五族竞争嫌疑探针取证决定性摘录（EV-P09-004）：052/07-009/06-050/06-059 竞争"
    "实证+07-006 锁复制风险排除的探针轮日志（双源红轮捕获+缝在场绿态+裸跑观测+vet 确定性面）12 段"
    "19 文件（sha256 逐文件钉扎，vet 双跑字节同一双名披露）；由 p09_b8_register.py 事务内确定性生成")
SELF_DESC = ("P09-B61 第八轮登记脚本（S-20261218-004）：五族竞争嫌疑探针取证+06-062 报告面勘误 bump 3 行"
    "+p09_b61_excerpts.md 摘录件+EV-P09-004；import p07_register_common；ONE-SHOT 守卫+self-test+"
    "fresh-copy 复演先行+生产落盘+bump-before-snapshot+--verify+裸验证器+信封内终门（-race 十轮+sweep）")

VR_VAL_0028 = dict(
    vid="VAL-P09-0028", vtype="UNIT_TEST", scope_type="ARTIFACT", scope_id="ART-P09-0031",
    tname="五族竞争嫌疑探针双源取证面（B57 方法论：缝移除/整形+双源独立捕获+翻转对证）",
    tenv="linux/go test -race（GOTOOLCHAIN=go1.21.5，QIHOO_IDC=prod 进程级）；探针件临时文件取证后删除"
         "（盘面 sha 对账）",
    expect=("五族逐族结论：实证族（052/07-009/06-059 原形态）双源红轮+源级坐标与 asm 对齐；排除族"
            "（050 空路径=chSearch HB、07-006 锁复制=复制体零共享）绿态+确定性面"),
    actual=("052：s1 9/10+s2 10/10 红（:413/:414/:430 写 vs :438/:443/:446 读/写，asm 0xe1d034/0xe1d062/"
            "0xe1d3f5 区 vs 0xe1cbca/0xe1cd59/0xe1cda0 对齐；r5 绿轮=桩互斥 HB 机制）；07-009：双源 "
            "20/20 红（:192/:193/:195 回填 vs 轮询读）；06-050：空路径 10/10 绿+命中路缝移除 s1 7/10+"
            "s2 7/10 红（:132/:133 vs :100 孪生槽 +0x304/+0x356）+裸跑 2/2 cost 缺位+:98/:147 预测对 "
            "zero-hit 披露；06-059：原形态复刻双源 20/20 红（mapaccess2_faststr vs mapassign_faststr）"
            "+生产 New 同步语义 3/3 绿；07-006：vet copylocks log.go:193:40 三跑字节同+16 goroutine "
            "全链压力 3/3 绿；缝在场绿态全对（052 3/3、009 sync-face 3/3、050 empty/seam 10/10+3/3、"
            "059 sync 3/3、006 rot 3/3）"),
    ev="EV-P09-004", art="ART-P09-0031",
    notes="实测结果；探针件删除后双源日志与摘录件为证据载体；六 issue 状态不动（OPEN 带风险状态）",
)
VR_VAL_0029 = dict(
    vid="VAL-P09-0029", vtype="UNIT_TEST", scope_type="ARTIFACT", scope_id="ART-P09-0030",
    tname="本轮信封内终门（run_production 实跑）",
    tenv="linux/python3 -I / go1.21.5；真仓直跑实测（事务内终门顺序跑）",
    expect="common/本脚本 self-test rc=0+--verify PASS+裸验证器 PASS+双树 gofmt 净+sweep 35/35 ok "
           "0 FAIL+整包 -race 十轮 0 race",
    actual="零生产面纯登记轮：报告面勘误 3 行 bump+摘录件生成+EV/ART 登记+快照 v180；终门顺序全绿"
           "（QIHOO_IDC=prod 进程级，GOTOOLCHAIN=go1.21.5 注入）；dep 平面零改动无 p03 实跑（B57/B60 "
           "零 bump 轮同口径）",
    ev="", art="ART-P09-0030",
    notes="实测结果；真仓直跑",
)

CK_B61_NOTE = (" P09-B61（S-20261218-004）：竞争嫌疑族独立验证轮——五 issue 按 B57 探针方法论逐族独立"
    "取证定真伪，处置口径一律不动（保持 OPEN 带风险状态，结论留业主）。①五族结论：052 竞争实证"
    "（func1 :413/:414/:430 写 vs 主干 :438/:443/:446 读/写，双源 19/20 红轮，asm 坐标全对齐）；"
    "07-009 竞争实证（回填 :192/:193/:195 vs 轮询读，双源 20/20 红轮，!race 门=缝本体）；06-050 空"
    "路径竞争排除（chSearch HB 10/10 绿；原文「空路径不等待」与 P3-3 勘误后 asm 相反，不等待的是命中"
    "路）+命中路同族实证（:132/:133 vs :100 孪生槽双源 14/20 红轮=ISSUE-P07-010 A 族 B57 外独立复现）；"
    "06-059 竞争实证（原形态语义复现 mapaccess2/mapassign 双源 20/20 红轮；生产 New 同步语义 3/3 绿="
    "重建面排除）；07-006 锁复制风险排除（vet copylocks 确定性面+16 goroutine 全链压力 3/3 绿+按值"
    "拷贝二进制镜像引用链）。②06-062 报告面随轮修正：两址互换勘误（nm symtab 独立复核）+"
    "ART-P06-3041/3042/3043 v1→v2+IT 随轮注记（状态保持 OPEN）。③零生产面：reconstruction/ 生产代码、"
    "go.mod/go.sum 零触碰（探针件=临时测试文件取证后删除+盘面 sha 对账）；FP/MT/MM/FM 零行改动"
    "（functions_completed=0）；五 issue 状态零触碰。④摘录件 p09_b61_excerpts.md（16 源日志 sha 前置"
    "钉扎）+EV-P09-004 入册（791→792）；ART-P09-0030/0031 入 REG（4257→4259）。⑤VR +VAL-P09-0028"
    "（探针取证面）+VAL-P09-0029（信封内终门）。⑥BT/PT +P09-B61（开批收口同轮）；SH S-20261218-004；"
    "CK/MF 指针到 P09-B61；快照 036 v179→v180（4259 行，bump-before-snapshot）。⑦终门=common/本脚本 "
    "self-test+--verify+裸验证器+双树 gofmt+middleware 整包 -race 十轮 0 race+裸跑+app 全模块 sweep "
    "无 skip 35/35 ok 0 FAIL（dep 平面零改动，无 p03 实跑，B57/B60 零 bump 轮同口径）")

CK_B61_NEXT_PLAN = ("①P09-B61（S-20261218-004）外审复审回传——复审范围=五族探针取证轮（EV-P09-004+"
                    "ART-P09-0030/0031+报告面 bump 3 行）；②ISSUE-P07-010 维持 OPEN 待业主风险裁决轮"
                    "（共享数据族未闭风险；park 泄漏处置保留义务；本轮命中路 A 族获得 B57 外独立双源"
                    "复现补强）；③ISSUE-P07-006/009/052/050/059 等 OPEN 项维持（结论留业主定向）；"
                    "④OPEN issues 维持")

MF_B61_NOTE = (" P09 round 8 (S-20261218-004, batch P09-B61): independent verification round for the "
    "five race-suspect issues per the B57 probe methodology (test-face seam removal/shaping, dual-source "
    "capture = probe batch + main-session independent rerun batch, seam-present-green/seam-removed-red "
    "flip proof, zero-hit disclosures). Verdicts: ISSUE-P06-052 race CONFIRMED (func1 :413/:414/:430 "
    "writes vs main :438/:443/:446 reads/writes, asm 0xe1d034/0xe1d062/0xe1d3f5-area vs 0xe1cbca/"
    "0xe1cd59/0xe1cda0 aligned, dual-source 19/20 red rounds; the r5 green round = stub-mutex "
    "serialization HB, a stub-side incidental order, not a production sync); ISSUE-P07-009 race "
    "CONFIRMED (writeback :192/:193/:195 vs poll reads, dual-source 20/20; the ART-P07-0166 !race "
    "build gate IS the seam); ISSUE-P06-050 empty-path race EXCLUDED (chSearch channel HB 10/10 green; "
    "the issue's pre-P3-3 wording inverted the path - the no-wait path is the HIT path) + hit-path "
    "same-family CONFIRMED (:132/:133 reads vs func1 :100 writes, twin slots +0x304/+0x356 = the "
    "ISSUE-P07-010 A-family independently re-captured dual-source 14/20; the func1 :98 Marshal read vs "
    "main :147/:149 merge-write predicted pair NOT captured, zero-hit disclosed); ISSUE-P06-059 race "
    "CONFIRMED on the original-form semantics (test-face replica of the unlocked mapaccess2_faststr vs "
    "locked mapassign_faststr, dual-source 20/20; the production New synchronized form green 3/3 = the "
    "B22 user-adjudicated deviation face); ISSUE-P07-006 lock-copy risk EXCLUDED (vet copylocks "
    "log.go:193:40 deterministic x3 byte-identical + 16-goroutine full-chain -race stress 3/3 green + "
    "the by-value-pass binary mirror citation chain 96B @0xd1c28f -> go-lego logger.go:86 by-value "
    "signature -> per-call `l := cfg` heap copy). Zero production face: probe files were temporary test "
    "files deleted after capture with disk-sha reconciliation. ISSUE-P06-062 report-face erratum landed "
    "in-round (analysis.md:19 + evidence.json claim two-address swap corrected via independent nm symtab "
    "verification; ART-P06-3041/3042/3043 v1->v2; issue stays OPEN pending review). EV-P09-004 + "
    "validation/run_logs/p09_b61_excerpts.md (ART-P09-0031, 16 sha-pinned probe logs, 12 entries) + "
    "ART-P09-0030 (this script) registered; REG 4257->4259; VR +VAL-P09-0028/0029; snapshot 036 v179->"
    "v180 (4259 rows, bump-before-snapshot). Terminal gate inside the envelope sequentially: common/"
    "script self-test + --verify + bare validator + dual-tree gofmt + middleware whole-package -race x10 "
    "0 race + bare run + app full-module sweep no skip exactly 35 ok 0 FAIL (no p03 re-run: the "
    "dependency plane is untouched, the B57/B60 zero-bump precedent). All six issues stay OPEN with "
    "risk states; verdicts left to the owner.")

SH_ROW_GOAL = ("P09-B61 竞争嫌疑族独立验证轮：五 issue 探针取证定真伪+06-062 报告面勘误（MOD-011/MOD-033/MOD-008/MOD-007）")
SH_ROW_WORK = ("p09_b8_register.py 生产（ART-P09-0030 自注册，报告面勘误 ART-P06-3041/3042/3043 v1→v2，"
    "摘录件 ART-P09-0031@validation/run_logs/p09_b61_excerpts.md（16 源日志 sha 前置钉扎），EV-P09-004，"
    "快照 v180@4259 行 0 drift，锚点 {T}，零生产面：探针件取证后删除+盘面 sha 对账，六 issue 状态不动）；"
    "五族结论=052/07-009/06-059 竞争实证+06-050 空路径排除&命中路同族实证（P07-010 A 族 B57 外独立双源"
    "复现）+07-006 锁复制风险排除；终门在信封内顺序跑全绿")
SH_ROW_ARTS = ("ART-P09-0030（本脚本 REGISTRATION_SCRIPT）；ART-P09-0031（摘录件 EVIDENCE）；"
    "EV-P09-004（evidence_registry）；ART-P06-3041/3042/3043 v2（报告面勘误 bump）")
SH_ROW_NOTES = ("开批+收口同轮（B22..B60 先例链）；五 issue 处置口径一律不动（OPEN 带风险状态，结论留"
    "业主）；ISSUE-P07-010 维持 OPEN（本轮命中路 A 族获 B57 外独立双源复现补强；风险裁决轮待开，park "
    "泄漏处置保留义务）；zero-hit 披露=052 绿轮桩序机制+050 :98/:147 预测对未捕获+009 :194 面栈去重"
    "未单列")
BT_NAME = "P09 第八轮（竞争嫌疑族独立验证轮）：五 issue 探针取证定真伪+06-062 报告面勘误（MOD-011/MOD-033/MOD-008/MOD-007）"
BT_STRATEGY = ("探针取证轮：测试面时序缝移除/整形取证+双源独立捕获（探针批+主会话独立复跑批）+缝在场绿/"
    "缝移除红翻转对证+zero-hit 如实披露；探针件=临时测试文件取证后删除+盘面 sha 对账；摘录件事务内确定性"
    "生成+源 sha256 前置对账；零生产面+六 issue 状态不动")
BT_INPUTS = ("/home/bas/tpg-harness p09b8_* 探针运行日志（19 文件 sha256 前置钉扎）；B57 探针方法论先例"
    "（b604ed3）；五 issue 登记原文；FUNC-0xdf17c0 报告面 v1（三件 sha256 前置钉扎）")
BT_OUTPUTS = ("validation/run_logs/p09_b61_excerpts.md(ART-P09-0031);EV-P09-004;ART-P09-0030;"
    "ART-P06-3041/3042/3043 v2;快照 036 v180(4259 行);VR VAL-P09-0028/0029;BT/PT/SH/CK/MF 同步")
BT_CRITERIA = ("五族逐族结论+证据（实证/排除/zero-hit 披露）；摘录件事务内确定性生成+源 sha256 前置对账；"
    "报告面勘误 nm symtab 独立复核在案；EVREG 791→792；REG 4257→4259；快照 v180 4259 行 PASS 0 drift；"
    "终门 -race 十轮+sweep 35/35 ok 信封内全绿；收口后 --verify+裸验证器+ONE-SHOT 拒绝")
BT_NOTE = ("；P09-B61 第八轮（S-20261218-004）：开批+收口同轮（B22..B60 先例链）——五族探针取证"
    "（052/07-009/06-059 竞争实证；06-050 空路径排除+命中路同族实证=P07-010 A 族 B57 外独立复现；"
    "07-006 锁复制风险排除）+06-062 报告面勘误 bump 3 行+摘录件 EV-P09-004/ART-P09-0031+ART-P09-0030 "
    "自注册；六 issue 状态不动，结论留业主；快照 036 v179→v180")
PT_B61_DESC = ("①五族探针取证（缝移除/整形+双源捕获+翻转对证+zero-hit 披露）：052 func1 出参竞争"
    "（:413/:414/:430 vs :438/:443/:446，asm 对齐）；07-009 postTool 回填竞争（:192/:193/:195 vs 轮询"
    "读）；06-050 空路径排除（chSearch HB）+命中路缝移除捕获（:132/:133 vs :100 孪生槽）；06-059 原形态"
    "语义复现（mapaccess2 vs mapassign）；07-006 vet 确定性面+全链并发压力+拷贝语义引用链。②06-062 "
    "报告面随轮修正（两址互换勘误+bump 3 行+IT 注记，状态保持 OPEN）。③摘录件+EV/ART 登记+快照 v180。"
    "④零生产面+六 issue 状态不动；终门信封内顺序跑")
PT_B61_CRITERIA = ("五族逐族结论+证据（实证/排除/zero-hit 披露）；摘录件事务内确定性生成+源 sha256 前置"
    "对账；报告面勘误 nm symtab 独立复核在案；EVREG 791→792；REG 4257→4259；快照 v180 4259 行 PASS "
    "0 drift；终门 -race 十轮+sweep 35/35 ok 信封内全绿")
PT_B61_NOTE = ("；P09-B61 第八轮（S-20261218-004）：开批收口同轮（B22..B60 先例链）；五 issue 处置口径"
    "一律不动（OPEN 带风险状态，结论留业主）；ISSUE-P07-010 维持 OPEN（命中路 A 族本轮获 B57 外独立双源"
    "复现补强；park 泄漏处置保留义务）")

CK_B60_NEXT_PLAN = ("①P09-B60（S-20261218-003）外审复审回传——复审范围=证据摘录登记轮（B57/B58 外审共同点名的"
                    "仓外日志证据边界缺口收口：EV-P09-001..003+ART-P09-0026..0028 三份摘录件）；"
                    "②ISSUE-P07-010 维持 OPEN 待业主风险裁决轮（共享数据族未闭风险；park 泄漏处置保留义务）；"
                    "③ISSUE-P07-006/009 等 OPEN 项维持；④OPEN issues 维持")

EXPECTED_OPEN = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052",
    "ISSUE-P06-055", "ISSUE-P06-056", "ISSUE-P06-057", "ISSUE-P06-058",
    "ISSUE-P06-059", "ISSUE-P06-060", "ISSUE-P06-061", "ISSUE-P06-062",
    "ISSUE-P07-006", "ISSUE-P07-009", "ISSUE-P07-010"]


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


def deliverable_findings():
    """Round-specific deliverable invariants over the CURRENT disk bytes."""
    f = []
    # 探针件零残留（B61 探针面清理后盘面对账）
    for rel in ("reconstruction/app/internal/web/service/chat_service/p9b8_052_probe_test.go",
                "reconstruction/app/internal/web/service/chat_service/p9b8_009_probe_test.go",
                "reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go",
                "reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go"):
        if os.path.exists(f"{ROOT}/{rel}"):
            f.append(f"probe file still present: {rel}")
    # 零生产面：本轮目标面 sha 对账（轮前快照锚）
    presnap = f"{HARNESS_DIR}/p09b8_presnap/target_files.sha"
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

def build_registry(ar0, T, blob_base=None):
    """Bumps for the 06-062 report-face trio + appends for 0030/0031.
    blob_base defaults to ROOT; dry-run/self-test callers pass a directory
    holding placeholder excerpt bytes (row-count only; the report-face trio
    always reads from ROOT — in production the faces are already patched by
    the time the registry is built, in dry-run the blob columns are
    row-count-only)."""
    rows = ar0
    base = blob_base or ROOT
    md_b = open(f"{ROOT}/{FIX_MD}", "rb").read()
    meta_b = open(f"{ROOT}/{FIX_META}", "rb").read()
    ev_b = open(f"{ROOT}/{FIX_EV}", "rb").read()
    ex_rel = f"{EXCERPT_DIR}/{EXCERPT[0]}"
    rows = common.bump_in_place_row(
        rows, FIX_MD_AID, FIX_MD, T, md_b.decode("utf-8"),
        "；S-20261218-004/P09-B61 勘误 bump（FUNC-0xdf17c0 WithTimeout 注释行两址互换纠正，"
        "nm symtab 独立复核 0x1b007b0=itab/0x2298dc0=zerobase，ISSUE-P06-062）",
        "1", SESSION, "bump-md")
    rows = common.bump_in_place_row(
        rows, FIX_META_AID, FIX_META, T, meta_b.decode("utf-8"),
        "；S-20261218-004/P09-B61 钉扎随动 bump（files.analysis.md size/sha256 随勘误重算）",
        "1", SESSION, "bump-meta")
    rows = common.bump_in_place_row(
        rows, FIX_EV_AID, FIX_EV, T, ev_b.decode("utf-8"),
        "；S-20261218-004/P09-B61 勘误 bump（entry2 claim 两址互换纠正+勘误注记）",
        "1", SESSION, "bump-ev")
    ex_blob_path = os.path.join(base, ex_rel)
    if blob_base is None and not os.path.exists(ex_blob_path):
        sys.exit(f"FATAL: excerpt blob missing at registry build time: {ex_rel}")
    rows = common.append_registry_row(rows, common.build_registry_row(
        EXCERPT[1], TASK, BATCH, "EVIDENCE", ex_rel, ex_blob_path, EXCERPT_DESC,
        T, SESSION, related=EV_ID), "append-excerpt")
    rows[len(rows) - 1][7] = "MARKDOWN"
    rows = common.append_registry_row(rows, common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P09-0029"), "append-self")
    return rows


def build_evreg(ev_rows, T):
    row = [EV_ID, "", "", "RUN_LOG_EXCERPT", "E3", HARNESS_DIR, EV_LOC,
           EXCERPT[1], EV_CLAIM, "A", "VERIFIED", T, EV_NOTES]
    return common.append_row(ev_rows, row, "EV-P09-003", "append-ev")


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i = common.find_row(out, 0, "VAL-P06-002", "vr-follow")
    if out[i][14] != T:
        if out[i][14] != PREV_ANCHOR:
            sys.exit(f"PRE-WRITE REFUSAL: VAL-P06-002 executed_at drifted")
        out[i][14] = T
    if SNAP180_FOLLOW in (out[i][15] or ""):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v180 marker already present")
    if not (out[i][15] or "").endswith(SNAP179_FOLLOW):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 note tail drifted (want v179 follow)")
    out[i][15] = out[i][15] + SNAP180_FOLLOW
    for d in (VR_VAL_0028, VR_VAL_0029):
        row = [d["vid"], d["vtype"], d["scope_type"], d["scope_id"], d["tname"],
               d["tenv"], BINARY_ID, "-", d["expect"], d["actual"], "PASS", "-",
               d["ev"], d["art"], T, d["notes"]]
        out = common.append_row(out, row, None, f"append-{d['vid']}")
    return out


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-18", SH_ROW_GOAL, "P09", BATCH, "-", SH_ROW_WORK.replace("{T}", T),
           SH_ROW_ARTS, "0", "0", "0", "tracking/session/session_checkpoint.json",
           CK_B61_NEXT_PLAN, SH_ROW_NOTES]
    return common.append_row(sh_rows, row, PREV_SESSION, "append-sh")


def build_pt(pt_rows, T):
    row = [BATCH, "P09", BT_NAME, PT_B61_DESC, "P09-B60", "P1_HIGH", "COMPLETED",
           "AI", BATCH, BT_INPUTS, BT_OUTPUTS, PT_B61_CRITERIA, T, T, PT_B61_NOTE]
    return common.append_row(pt_rows, row, "P09-B60", "append-pt")


def build_bt(bt_rows):
    row = [BATCH, "MOD-011", BT_NAME, BT_STRATEGY, "", "0", "P1_HIGH", "P09-B60",
           "2", "2", "COMPLETED", SESSION, BT_INPUTS, BT_OUTPUTS, BT_CRITERIA,
           BT_NOTE]
    return common.append_row(bt_rows, row, "P09-B60", "append-bt")


def build_ck(c, T):
    new_c = common.checkpoint_update(
        c,
        {"current_phase": MF_STATUS, "current_batch_id": BATCH,
         "last_session_id": SESSION, "last_completed_task_id": BATCH,
         "last_checkpoint_time": T, "next_session_plan": CK_B61_NEXT_PLAN},
        want={"current_phase": MF_STATUS, "current_batch_id": "P09-B60",
              "current_module_id": "MOD-011", "last_completed_task_id": "P09-B60",
              "last_checkpoint_time": PREV_ANCHOR, "last_session_id": PREV_SESSION},
        notes_append=CK_B61_NOTE, notes_spent_marker=CK_B61_PREFIX,
        notes_guard_prefix=CK_B60_PREFIX, tag="ck-b61")
    if new_c["open_issue_ids"] != EXPECTED_OPEN:
        sys.exit("FATAL: checkpoint open_issue_ids moved (want the unchanged 14-id list)")
    return new_c


def build_mf(m, T):
    return common.manifest_update(
        m, MF_B61_NOTE, MF_B61_PREFIX, MF_B60_PREFIX,
        status_expect=MF_STATUS, binary_id_expect=BINARY_ID, tag="mf-b61")


def bump_snap_row(r36, snap_path, T):
    if r36[10] != "179" or (r36[13] or "").endswith(SNAP180_DESC) \
            or r36[11] != PREV_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: {SNAP_ROW} not at the v179 pre-state")
    r = r36[:]
    r[8] = str(os.path.getsize(snap_path))
    r[9] = hashlib.sha256(open(snap_path, "rb").read()).hexdigest()
    r[10] = "180"
    r[11] = T
    r[12] = SESSION
    r[13] = r[13] + SNAP180_DESC
    return r


def build_it_062(it_rows, T):
    return common.update_fields(
        it_rows, 0, "ISSUE-P06-062",
        {12: IT_062_RESOLUTION, 15: T},
        {12: "", 15: IT_062_UPDATED_PRE, 8: "OPEN", 16: ""},
        "it-062")


def build_fixed_faces():
    """The 06-062 report-face erratum: three file patches (md -> ev -> meta)."""
    md = open(f"{ROOT}/{FIX_MD}", encoding="utf-8").read()
    md_new = common.apply_patches(md, [(FIX_MD_NEEDLE, FIX_MD_NEW)], "fix-md")
    ev = open(f"{ROOT}/{FIX_EV}", encoding="utf-8").read()
    ev_new = common.apply_patches(ev, [(FIX_EV_NEEDLE, FIX_EV_NEW)], "fix-ev")
    meta = open(f"{ROOT}/{FIX_META}", encoding="utf-8").read()
    meta_needle = ('    "analysis.md": {\n      "size": 5215,\n      "sha256": "'
                   + FIX_MD_SHA_V1 + '"\n    }')
    meta_new = common.apply_patches(meta, [(
        meta_needle,
        '    "analysis.md": {\n      "size": %d,\n      "sha256": "%s"\n    }'
        % (len(md_new.encode("utf-8")), hashlib.sha256(md_new.encode("utf-8")).hexdigest()),
    )], "fix-meta")
    return md_new, ev_new, meta_new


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


def write_excerpts(srcbase, created):
    os.makedirs(f"{ROOT}/{EXCERPT_DIR}", exist_ok=True)
    title = "P09-B61 五族竞争嫌疑探针取证决定性摘录（EV-P09-004；ART-P09-0031）"
    p = f"{ROOT}/{EXCERPT_DIR}/{EXCERPT[0]}"
    text = render_excerpts(srcbase, title, B61_INTRO, B61_ENTRIES)
    common.atomic_write(p, text.encode("utf-8"))
    created.append(p)
    common.scan_new_files("excerpt-file", [p],
                          extra_exclude=tuple(P09_SHAPE_ALLOWLIST)
                          + (BINARY_ID.split(":", 1)[1],))
    return p


def _go_env(idc=None):
    env = dict(os.environ, GOTOOLCHAIN="go1.21.5")
    if idc:
        env["QIHOO_IDC"] = idc
    return env


# ----------------------------- production -------------------------------------

def _it_face(it_rows, fail):
    """Round-open issue pins (B60 terminal state)."""
    pins = {
        "ISSUE-P06-050": ("OPEN", "2026-11-28T11:59:34Z"),
        "ISSUE-P06-052": ("OPEN", "2026-11-28T14:17:32Z"),
        "ISSUE-P06-059": ("OPEN", "2026-11-30T10:43:37Z"),
        "ISSUE-P06-062": ("OPEN", IT_062_UPDATED_PRE),
        "ISSUE-P07-006": ("OPEN", "2026-12-10T00:00:00Z"),
        "ISSUE-P07-009": ("OPEN", "2026-12-10T00:00:00Z"),
        "ISSUE-P07-010": ("OPEN", IT_010_UPDATED),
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
    if r62 is not None and (r62[12] or "") != "":
        fail.append("ISSUE-P06-062 resolution already carries a note (target spent)")
    r010 = byid.get("ISSUE-P07-010")
    if r010 is not None and not (r010[12] or "").startswith("【S-20261217-004 勘误重开】"):
        fail.append("ISSUE-P07-010 resolution head drifted off the B57 errata state")


def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"P09-B61 anchor {ANCHOR}")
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
    for aid in (SELF_ART, EXCERPT[1]):
        if aid in byid:
            hits.append(f"artifact_registry: {aid} already present")
    if byid.get(SNAP_ROW) is not None and byid[SNAP_ROW][10] == "180":
        hits.append("artifact_registry: ART-P06-036 already at v180")
    for aid in (FIX_MD_AID, FIX_META_AID, FIX_EV_AID):
        if byid.get(aid) is not None and byid[aid][10] != "1":
            hits.append(f"artifact_registry: {aid} already bumped off v1")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_B61_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: the P09-B61 paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_B61_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: the P09-B61 paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-20:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    if any(r and r[0] == "VAL-P09-0028" for r in _vr0[1:]):
        hits.append("validation_results: VAL-P09-0028 row already present")
    if any(r and r[0] == "VAL-P09-0029" for r in _vr0[1:]):
        hits.append("validation_results: VAL-P09-0029 row already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP180_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v180 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0 = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0, 16, "batch_tasks(guard)")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        hits.append("batch_tasks: P09-B61 row already present")
    _pt0 = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0, 15, "project_tasks(guard)")
    if any(r and r[0] == BATCH for r in _pt0[1:]):
        hits.append("project_tasks: P09-B61 row already present")
    _ev0 = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(_ev0, 13, "evidence_registry(guard)")
    if any(r and r[0] == EV_ID for r in _ev0[1:]):
        hits.append("evidence_registry: EV-P09-004 row already present")
    if os.path.exists(f"{ROOT}/{EXCERPT_DIR}/{EXCERPT[0]}"):
        hits.append(f"excerpt file already present: {EXCERPT_DIR}/{EXCERPT[0]}")
    _it0 = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(_it0, 17, "issue_tracker(guard)")
    _r62g = [r for r in _it0[1:] if r and r[0] == "ISSUE-P06-062"]
    if _r62g and (_r62g[0][12] or ""):
        hits.append("issue_tracker: ISSUE-P06-062 resolution note already present")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != MF_STATUS \
            or _ck0.get("current_phase") != MF_STATUS \
            or _ck0.get("current_batch_id") != "P09-B60" \
            or _ck0.get("current_module_id") != "MOD-011" \
            or _ck0.get("last_completed_task_id") != "P09-B60" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-B60 state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the B60 base")
    if _ck0.get("next_session_plan") != CK_B60_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    _ckn = _ck0.get("notes", "")
    if CK_B61_PREFIX in _ckn or CK_B60_PREFIX not in _ckn \
            or CK_B59_PREFIX not in _ckn:
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted (2-hop chain)")
    if _ck0.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit("PRECONDITION REFUSAL: checkpoint open_issue_ids drifted "
                 "(want the unchanged 14-id list)")
    if _mf0.get("status") != MF_STATUS or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    _mfn = _mf0.get("notes", "")
    if MF_B61_PREFIX in _mfn or MF_B60_PREFIX not in _mfn \
            or MF_B59_PREFIX not in _mfn:
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted (2-hop chain)")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={(ar0[-1][0] if ar0 and ar0[-1] else None)!r})")
    for aid, rel, want_v in ZERO_TOUCH_FACES + B60_ZT_FACES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    # 06-062 报告面三件 v1 reg==disk 前置对账
    for aid, rel, want_sha in ((FIX_MD_AID, FIX_MD, FIX_MD_SHA_V1),
                               (FIX_EV_AID, FIX_EV, FIX_EV_SHA_V1)):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[6] != rel or r[10] != "1" \
                or r[9] != want_sha or r[9] != hashlib.sha256(bb).hexdigest():
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v1 reg==disk state")
    _meta_row = byid.get(FIX_META_AID)
    _meta_bb = open(f"{ROOT}/{FIX_META}", "rb").read()
    if _meta_row is None or _meta_row[10] != "1" \
            or _meta_row[9] != hashlib.sha256(_meta_bb).hexdigest():
        sys.exit(f"PRECONDITION REFUSAL: {FIX_META_AID} not at the v1 reg==disk state")
    if len(_vr0) - 1 != VR_ROWS_PRE or not _vr0 or not _vr0[-1] \
            or _vr0[-1][0] != "VAL-P09-0027":
        sys.exit("PRECONDITION REFUSAL: validation_results rows/tail drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(SNAP179_FOLLOW) \
            or SNAP178_FOLLOW not in _v2m[0][15]:
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v179 tail state")
    r036 = byid.get(SNAP_ROW)
    if r036 is None or r036[10] != "179" \
            or not (r036[13] or "").endswith(SNAP179_DESC):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v179 pin")
    snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if snap0.get("rows_total") != SNAP_ROWS_PRE or snap0.get("result") != "PASS" \
            or snap0.get("executed_at") != r036[11] or r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_ev0) - 1 != EVREG_ROWS_PRE or not _ev0 or not _ev0[-1] \
            or _ev0[-1][0] != "EV-P09-003":
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: session_history rows/tail drifted")
    if len(_bt0) - 1 != BT_ROWS_PRE or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != "P09-B60" or _bt0[-1][10] != "COMPLETED":
        sys.exit("PRECONDITION REFUSAL: batch_tasks tail drifted")
    _pt_rows = len(_pt0) - 1
    if _pt_rows != PT_ROWS_PRE or not _pt0 or not _pt0[-1] \
            or _pt0[-1][0] != "P09-B60":
        sys.exit("PRECONDITION REFUSAL: project_tasks drifted")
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
    assert_source_pins(HARNESS_DIR)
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
                 "— the disk plane must equal the B60 terminal byte-for-byte")
    for tree in (GOLEGO, APP):
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/{tree}"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean on {tree}: "
                     f"{r.stdout.strip()[:200]}")

    # ---- dry-run builders on the pre-state ----
    _md_dry, _ev_dry, _meta_dry = build_fixed_faces()
    common.scan_new_record_texts(FIX_MD_NEW, FIX_EV_NEW, IT_062_RESOLUTION)
    new_ev = build_evreg(_ev0, T)
    if len(new_ev) - 1 != EVREG_ROWS_FINAL:
        sys.exit(f"DRY-RUN FAIL: final EVREG rows {len(new_ev) - 1} != {EVREG_ROWS_FINAL}")
    new_pt = build_pt(_pt0, T)
    new_bt = build_bt(_bt0)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr_dry = build_vr(_vr0, T)
    if len(new_vr_dry) - 1 != VR_ROWS_FINAL:
        sys.exit(f"DRY-RUN FAIL: final VR rows {len(new_vr_dry) - 1} != {VR_ROWS_FINAL}")
    new_it_dry = build_it_062(_it0, T)
    if len(new_it_dry) - 1 != IT_ROWS:
        sys.exit(f"DRY-RUN FAIL: final IT rows {len(new_it_dry) - 1} != {IT_ROWS}")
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
        CK_B61_NOTE, MF_B61_NOTE, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES, SH_ROW_ARTS, CK_B61_NEXT_PLAN, CK_B60_NEXT_PLAN,
        SNAP180_FOLLOW, SNAP180_DESC, SELF_DESC, BT_NAME, BT_STRATEGY,
        BT_INPUTS, BT_OUTPUTS, BT_CRITERIA, BT_NOTE, PT_B61_DESC,
        PT_B61_CRITERIA, PT_B61_NOTE, EV_CLAIM, EV_LOC, EXCERPT_DESC, GEN_NOTE,
        IT_062_RESOLUTION, *(B61_INTRO),
        *(x[1] + x[2] + x[4] for x in B61_ENTRIES),
        *(x[1] + x[2] + x[4] for x in B61_ENTRIES))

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
             FIX_MD, FIX_EV, FIX_META,
             SCRIPT_REL]
    plane += [rel for _, rel, _ in ZERO_TOUCH_FACES + B60_ZT_FACES]
    plane = sorted(set(f"{ROOT}/{x}" for x in plane))
    states = common.save_states(plane)
    created = []
    try:
        # ---- (a) the excerpt file ----
        write_excerpts(HARNESS_DIR, created)
        if os.path.getsize(f"{ROOT}/{EXCERPT_DIR}/{EXCERPT[0]}") == 0:
            sys.exit(f"FATAL: excerpt file empty: {EXCERPT[0]}")
        # ---- (b) the 06-062 report-face erratum ----
        _md_new, _ev_new, _meta_new = build_fixed_faces()
        common.atomic_write(f"{ROOT}/{FIX_MD}", _md_new.encode("utf-8"))
        common.atomic_write(f"{ROOT}/{FIX_EV}", _ev_new.encode("utf-8"))
        common.atomic_write(f"{ROOT}/{FIX_META}", _meta_new.encode("utf-8"))
        for rel, new_txt, pre_sha in ((FIX_MD, _md_new, FIX_MD_SHA_V1),
                                      (FIX_EV, _ev_new, FIX_EV_SHA_V1)):
            if hashlib.sha256(open(f"{ROOT}/{rel}", "rb").read()).hexdigest() \
                    == pre_sha:
                sys.exit(f"FATAL: report-face patch did not change bytes: {rel}")
        _meta_row_v1 = byid.get(FIX_META_AID)
        if _meta_row_v1 is not None \
                and hashlib.sha256(open(f"{ROOT}/{FIX_META}", "rb").read()).hexdigest() \
                == _meta_row_v1[9]:
            sys.exit("FATAL: metadata patch did not change bytes")
        # ---- (c) IT 062 note ----
        new_it = build_it_062(_it0, T)
        common.atomic_write(f"{ROOT}/{IT}", common.rows_to_bytes(new_it))
        common.assert_cols(common.read_csv(f"{ROOT}/{IT}"), 17, "issue_tracker(final)")
        # ---- (d) EVREG ----
        _ev1 = common.read_csv(f"{ROOT}/{EVREG}")
        if common.rows_to_bytes(_ev1) != common.rows_to_bytes(_ev0):
            sys.exit("FATAL: ZERO-TOUCH violated: evidence_registry moved before step (d)")
        new_ev = build_evreg(_ev1, T)
        if len(new_ev) - 1 != EVREG_ROWS_FINAL:
            sys.exit(f"FATAL: evidence_registry rows {len(new_ev) - 1} != {EVREG_ROWS_FINAL}")
        common.atomic_write(f"{ROOT}/{EVREG}", common.rows_to_bytes(new_ev))
        common.assert_cols(common.read_csv(f"{ROOT}/{EVREG}"), 13, "evidence_registry(final)")
        # ---- (e) tracking planes ----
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
        # ---- (f) registry ----
        new_ar = build_registry(ar0, T)
        if len(new_ar) - 1 != FINAL_ROWS:
            sys.exit(f"FATAL: final registry rows {len(new_ar) - 1} != {FINAL_ROWS}")
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")
        # ---- (g) snapshot regeneration + the 036 bump (bump BEFORE snapshot) ----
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
        _ex_rel = f"{EXCERPT_DIR}/{EXCERPT[0]}"
        if _b[EXCERPT[1]][9] != common.sha256(f"{ROOT}/{_ex_rel}") \
                or _b[EXCERPT[1]][8] != str(os.path.getsize(f"{ROOT}/{_ex_rel}")):
            sys.exit("FATAL: the pinned excerpt artifact does not match the "
                     "on-disk bytes (盘面重算 mismatch)")
        if _b[SELF_ART][9] != hashlib.sha256(open(os.path.abspath(__file__), "rb").read()).hexdigest() \
                or _b[SELF_ART][8] != str(os.path.getsize(os.path.abspath(__file__))):
            sys.exit("FATAL: the self row does not match the on-disk bytes")
        if _b[SNAP_ROW][9] != common.sha256(f"{ROOT}/{SNAP}") \
                or _b[SNAP_ROW][8] != str(os.path.getsize(f"{ROOT}/{SNAP}")):
            sys.exit("FATAL: 036 does not pin the on-disk snapshot")
        for aid, rel in ((FIX_MD_AID, FIX_MD), (FIX_META_AID, FIX_META),
                         (FIX_EV_AID, FIX_EV)):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}"):
                sys.exit(f"FATAL: the fixed report face {aid} drifted")
        for aid, rel, _ in ZERO_TOUCH_FACES + B60_ZT_FACES:
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}"):
                sys.exit(f"FATAL: the zero-touch face {aid} drifted")
        # ---- zero-touch integrity ----
        common.assert_zero_touch(states, [f"{ROOT}/{x}" for x in
            ("AGENTS.md", FP, MT, MM, FM, DEPCSV, P03REP, P03VAL,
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
             "automation/scripts/p09_b7_register.py")]
            + [f"{ROOT}/{rel}" for _, rel, _ in ZERO_TOUCH_FACES + B60_ZT_FACES])
        for rel in (EVREG, VR, SH, CK, MF, BT, PT, REG, SNAP, IT, FIX_MD, FIX_EV,
                    FIX_META):
            if open(f"{ROOT}/{rel}", "rb").read() == states[f"{ROOT}/{rel}"]:
                sys.exit(f"FATAL: expected-change face byte-identical: {rel}")
        if common.read_csv(f"{ROOT}/{EVREG}")[:len(_ev0)] != [r[:] for r in _ev0]:
            sys.exit("FATAL: ZERO-TOUCH violated: evidence_registry pre-round rows modified")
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
        if common.read_csv(f"{ROOT}/{IT}")[:len(_it0)] != [r[:] for r in _it0]:
            # 062 行已有意变更：逐行核对其余行未动
            _it_now = common.read_csv(f"{ROOT}/{IT}")
            _i062 = common.find_row(_it0, 0, "ISSUE-P06-062", "zt-it")
            if len(_it_now) != len(_it0):
                sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker row count changed")
            for _j, (_a, _b2) in enumerate(zip(_it0, _it_now)):
                if _j == _i062:
                    if _b2[:8] != _a[:8] or _b2[9:12] != _a[9:12] \
                            or _b2[13:15] != _a[13:15] or _b2[16] != _a[16]:
                        sys.exit("FATAL: ZERO-TOUCH violated: ISSUE-P06-062 moved "
                                 "beyond the resolution/updated_at coupling")
                    continue
                if _a != _b2:
                    sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker pre-round "
                             "rows modified")
        if not common.snapshot_prefix(states, f"{ROOT}/{SH}"):
            sys.exit("FATAL: ZERO-TOUCH violated: session_history pre-round rows modified")
        _vr_now = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr_now) != len(_vr0) + 2:
            sys.exit("FATAL: validation_results row count drifted")
        _i_v2e = common.find_row(_vr0, 0, "VAL-P06-002", "zt-vr")
        for _j, (_a, _b2) in enumerate(zip(_vr0, _vr_now)):
            if _j == _i_v2e:
                if _b2[:14] != _a[:14] or _b2[14] != T \
                        or _b2[15] != _a[15] + SNAP180_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v180 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        if _vr_now[-1][0] != "VAL-P09-0029" or _vr_now[-1][10] != "PASS" \
                or _vr_now[-1][14] != T:
            sys.exit("FATAL: ZERO-TOUCH violated: the VAL-P09-0029 append row moved")
        if _vr_now[-2][0] != "VAL-P09-0028" or _vr_now[-2][10] != "PASS" \
                or _vr_now[-2][14] != T:
            sys.exit("FATAL: ZERO-TOUCH violated: the VAL-P09-0028 append row moved")
        f = deliverable_findings()
        if f:
            sys.exit("FATAL: deliverable findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))

        # ---- POST-WRITE TERMINAL GATE: strictly sequential ----
        for path, args, marker in (
                (f"{ROOT}/automation/scripts/p07_register_common.py",
                 ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--verify",), "P09B8 VERIFY PASS")):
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
                         f"VAL-P09-0029); rolling back all files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1",
                            "./internal/router/middleware/"],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        if t.returncode != 0 or "FAIL" in _tout or "ok  " not in t.stdout:
            sys.exit(f"FATAL: terminal gate failed (middleware bare run "
                     f"rc={t.returncode}, VR row VAL-P09-0029); rolling back all "
                     f"files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1", "-p", "1", "./..."],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        _ok_n = len([ln for ln in _tout.splitlines() if ln.startswith("ok ")])
        if t.returncode != 0 or "FAIL" in _tout or _ok_n != 35:
            sys.exit(f"FATAL: terminal gate failed (app sweep rc={t.returncode}, "
                     f"ok={_ok_n} want 35, VR row VAL-P09-0029); rolling back all "
                     f"files\n{_tout[-1200:]}")
    except BaseException:
        common.rollback(states)
        for p in created:
            try:
                os.unlink(p)
            except OSError:
                pass
        raise
    finally:
        os.chdir(os.path.abspath(os.path.dirname(__file__)))

    print("OK P09-B61 written with anchor " + T)
    print("  the P09 eighth round (race-suspect family verification): five "
          "issues probed per the B57 methodology with dual-source capture and "
          "flip proof - 052/07-009/06-059 race CONFIRMED (asm-aligned source "
          "pairs, 19/20 + 20/20 + 20/20 red rounds), 06-050 empty-path EXCLUDED "
          "(chSearch HB) with the hit-path family independently re-captured "
          "(twin slots +0x304/+0x356 = the P07-010 A-family) and the :98/:147 "
          "predicted pair disclosed zero-hit, 07-006 lock-copy risk EXCLUDED "
          "(vet copylocks deterministic x3 + 16-goroutine stress 3/3 green); "
          "zero production face (probe files deleted with disk-sha "
          "reconciliation); ISSUE-P06-062 report-face erratum landed in-round "
          "(analysis.md + evidence.json + metadata pins, ART-P06-3041/3042/"
          "3043 v1->v2, issue stays OPEN); excerpt artifact ART-P09-0031 + "
          "EV-P09-004 (791->792) + this script ART-P09-0030 registered "
          "(REG 4257->4259); VR +VAL-P09-0028/0029; all six issues stay OPEN "
          "with risk states, verdicts left to the owner; BT/PT +P09-B61, SH "
          "S-20261218-004, snapshot 036 v180 (4259 rows PASS 0 drift); the "
          "terminal gate ran common/script self-test + --verify + bare "
          "validator + dual-tree gofmt + middleware whole-package -race x10 + "
          "bare run + full-module sweep with NO skip, sequentially INSIDE the "
          "envelope (no p03 re-run: the dependency plane is untouched, the "
          "B57/B60 zero-bump precedent)")


# ------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the P09-B61 terminal state "
                 f"(rows={len(ar) - 1}, tail={(ar[-1][0] if ar and ar[-1] else None)!r})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    if self_row is None or self_row[12] != SESSION or self_row[6] != SCRIPT_REL \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)) or self_row[10] != "1":
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} reg==disk state")
    ex_rel = f"{EXCERPT_DIR}/{EXCERPT[0]}"
    r = byid.get(EXCERPT[1])
    bb = open(f"{ROOT}/{ex_rel}", "rb").read()
    if r is None or r[6] != ex_rel or r[5] != "EVIDENCE" or r[7] != "MARKDOWN" \
            or r[15] != EV_ID or r[12] != SESSION or r[11] != ANCHOR \
            or r[9] != hashlib.sha256(bb).hexdigest() \
            or r[8] != str(len(bb)) or r[10] != "1":
        sys.exit(f"VERIFY FAIL: {EXCERPT[1]} not at the v1 reg==disk state")
    for aid, rel, want_v in ZERO_TOUCH_FACES + B60_ZT_FACES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk state "
                     "(zero-touch)")
    for aid, rel in ((FIX_MD_AID, FIX_MD), (FIX_META_AID, FIX_META),
                     (FIX_EV_AID, FIX_EV)):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[6] != rel or r[10] != "2" or r[12] != SESSION \
                or r[11] != ANCHOR \
                or r[9] != hashlib.sha256(bb).hexdigest() \
                or r[8] != str(len(bb)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v2 {SESSION} reg==disk state")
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
    if r36 is None or r36[10] != "180" or not (r36[13] or "").endswith(SNAP180_DESC) \
            or r36[11] != ANCHOR:
        sys.exit("VERIFY FAIL: 036 not at v180")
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
            or ck.get("next_session_plan") != CK_B61_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint phase/batch/module pointers drifted")
    if ck.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit(f"VERIFY FAIL: open_issue_ids not at the unchanged 14 state "
                 f"({ck.get('open_issue_ids')})")
    if CK_B61_PREFIX not in ck.get("notes", "") \
            or CK_B60_PREFIX not in ck.get("notes", "") \
            or CK_B59_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    s61 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s61) != 1 or s61[0][4] != BATCH or s61[0][3] != "P09" \
            or s61[0][8] != "0" or s61[0][10] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS or mf.get("binary_id") != BINARY_ID \
            or MF_B61_PREFIX not in mf.get("notes", "") \
            or MF_B60_PREFIX not in mf.get("notes", "") \
            or MF_B59_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/P09-B61 paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    if len(vr) - 1 != VR_ROWS_FINAL or not vr or not vr[-1] \
            or vr[-1][0] != "VAL-P09-0029":
        sys.exit("VERIFY FAIL: validation_results rows/tail drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP180_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v180 follow state")
    for m in (SNAP172_FOLLOW, SNAP173_FOLLOW, SNAP174_FOLLOW, SNAP175_FOLLOW,
              SNAP176_FOLLOW, SNAP177_FOLLOW, SNAP178_FOLLOW, SNAP179_FOLLOW):
        if m not in _v2[0][15]:
            sys.exit("VERIFY FAIL: VAL-P06-002 snapshot-follow chain broken")
    for vid, art in (("VAL-P09-0028", "ART-P09-0031"), ("VAL-P09-0029", "ART-P09-0030")):
        row = [x for x in vr[1:] if x and x[0] == vid]
        if len(row) != 1 or row[0][10] != "PASS" or row[0][14] != ANCHOR \
                or row[0][3] != art:
            sys.exit(f"VERIFY FAIL: the {vid} row missing/not-PASS/drifted")
    ev = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_FINAL or not ev or not ev[-1] \
            or ev[-1][0] != EV_ID:
        sys.exit("VERIFY FAIL: evidence_registry rows/tail drifted")
    row = [x for x in ev[1:] if x and x[0] == EV_ID]
    if len(row) != 1 or row[0][7] != EXCERPT[1] or row[0][5] != HARNESS_DIR \
            or row[0][6] != EV_LOC or row[0][8] != EV_CLAIM \
            or row[0][3] != "RUN_LOG_EXCERPT" or row[0][4] != "E3" \
            or row[0][9] != "A" or row[0][10] != "VERIFIED" \
            or row[0][11] != ANCHOR:
        sys.exit(f"VERIFY FAIL: the {EV_ID} row drifted")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P09-001" or it[-1][8] != "CLOSED":
        sys.exit("VERIFY FAIL: issue_tracker tail not at the ISSUE-P09-001 CLOSED state")
    _r62v = [x for x in it[1:] if x and x[0] == "ISSUE-P06-062"]
    if len(_r62v) != 1 or _r62v[0][8] != "OPEN" or _r62v[0][16] != "" \
            or _r62v[0][15] != ANCHOR \
            or not (_r62v[0][12] or "").startswith("【S-20261218-004/P09-B61 随轮修正】"):
        sys.exit("VERIFY FAIL: ISSUE-P06-062 not at the B61 note/OPEN state")
    for iid, updated in (("ISSUE-P06-052", "2026-11-28T14:17:32Z"),
                         ("ISSUE-P06-059", "2026-11-30T10:43:37Z"),
                         ("ISSUE-P06-050", "2026-11-28T11:59:34Z"),
                         ("ISSUE-P07-006", "2026-12-10T00:00:00Z"),
                         ("ISSUE-P07-009", "2026-12-10T00:00:00Z")):
        r5 = [x for x in it[1:] if x and x[0] == iid]
        if len(r5) != 1 or r5[0][8] != "OPEN" or r5[0][16] != "" \
                or r5[0][15] != updated:
            sys.exit(f"VERIFY FAIL: {iid} moved off its pre-round OPEN state")
    _i010v = [x for x in it[1:] if x and x[0] == "ISSUE-P07-010"]
    if len(_i010v) != 1 or _i010v[0][8] != "OPEN" or _i010v[0][16] != "" \
            or _i010v[0][15] != IT_010_UPDATED \
            or not (_i010v[0][12] or "").startswith("【S-20261217-004 勘误重开】"):
        sys.exit("VERIFY FAIL: ISSUE-P07-010 moved off the B57 OPEN errata state")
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
    print("P09B8 VERIFY PASS: registry 4259 rows at the P09-B61 terminal state; "
          "the excerpt artifact (ART-P09-0031, validation/run_logs/"
          "p09_b61_excerpts.md) reg==disk + ART-P09-0030 reg==disk; the "
          "06-062 report-face trio (ART-P06-3041/3042/3043) at v2 reg==disk; "
          "EV-P09-004 in evidence_registry (792 rows); VR VAL-P09-0028/0029 + "
          "VAL-P06-002 v180 follow; CK/MF pointers at P09-B61 with 2-hop "
          "history intact; BT/PT +P09-B61, SH S-20261218-004, snapshot 036 "
          "v180 pins the on-disk PASS record (4259 rows 0 drift); the five "
          "probed issues + ISSUE-P07-010 kept at their pre-round OPEN states "
          "(zero movement); FP/MT/MM/FM/go.mod/go.sum/matrix json+md/dep csv "
          "v4/report v5/p03 validator zero-touch")


# --------------------------------- self-test ----------------------------------

def run_self_test():
    _t = ANCHOR
    # apply_patches sequencing on the report-face needles (synthetic clones)
    _md_synth = "lead\n" + FIX_MD_NEEDLE.replace("@0xdf187c", "@SYN") + "\ntail\n"
    _n_synth = FIX_MD_NEEDLE.replace("@0xdf187c", "@SYN")
    _v_synth = FIX_MD_NEW.replace("@0xdf187c/0xdf1883", "@SYN/SYN2")
    _out = common.apply_patches(_md_synth, [(_n_synth, _v_synth)], "st-md")
    assert "S-20261218-004/P09-B61 勘误" in _out and _n_synth not in _out
    try:
        common.apply_patches(_out, [(_n_synth, _v_synth)], "st-md-spent")
        sys.exit("SELF-TEST FAIL: the spent report-face needle accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    # the REAL needles/texts must be uniquely present in a state-consistent way
    # (dual-state: the in-envelope self-test runs AFTER the report-face patch,
    # so v1 needles exist only pre-transaction; the erratum texts exist only
    # post-patch — both states must pass)
    md = open(f"{ROOT}/{FIX_MD}", encoding="utf-8").read()
    if FIX_MD_NEEDLE in md:
        if md.count(FIX_MD_NEEDLE) != 1:
            sys.exit("SELF-TEST FAIL: the real analysis.md needle is not unique/present "
                     f"(count={md.count(FIX_MD_NEEDLE)})")
        _pre_state = True
    elif "S-20261218-004/P09-B61 勘误：v1 两址互换标注" in md:
        if md.count("S-20261218-004/P09-B61 勘误") != 1:
            sys.exit("SELF-TEST FAIL: the erratum note is not unique in analysis.md")
        _pre_state = False
    else:
        sys.exit("SELF-TEST FAIL: analysis.md is in an unknown state (neither v1 "
                 "needle nor erratum note present)")
    ev = open(f"{ROOT}/{FIX_EV}", encoding="utf-8").read()
    if _pre_state:
        if ev.count(FIX_EV_NEEDLE) != 1:
            sys.exit("SELF-TEST FAIL: the real evidence.json needle is not unique/present")
    elif ev.count("S-20261218-004/P09-B61 勘误") != 1:
        sys.exit("SELF-TEST FAIL: the erratum note is not unique in evidence.json")
    meta = open(f"{ROOT}/{FIX_META}", encoding="utf-8").read()
    _meta_needle = ('    "analysis.md": {\n      "size": 5215,\n      "sha256": "'
                    + FIX_MD_SHA_V1 + '"\n    }')
    if _pre_state:
        if meta.count(_meta_needle) != 1:
            sys.exit("SELF-TEST FAIL: the real metadata needle is not unique/present")
    # metadata patch output must stay valid JSON with the new analysis.md pin;
    # in the post-patch state the on-disk metadata must pin the on-disk md
    if _pre_state:
        _md_new = common.apply_patches(md, [(FIX_MD_NEEDLE, FIX_MD_NEW)], "st-md-real")
        _meta_new = common.apply_patches(meta, [(
            _meta_needle,
            '    "analysis.md": {\n      "size": %d,\n      "sha256": "%s"\n    }'
            % (len(_md_new.encode("utf-8")), hashlib.sha256(_md_new.encode("utf-8")).hexdigest()),
        )], "st-meta-real")
    else:
        _md_new = md
        _meta_new = meta
    _j = json.loads(_meta_new)
    if _j["files"]["analysis.md"]["sha256"] \
            != hashlib.sha256(_md_new.encode("utf-8")).hexdigest() \
            or _j["files"]["analysis.md"]["size"] != len(_md_new.encode("utf-8")):
        sys.exit("SELF-TEST FAIL: the patched metadata does not pin the new analysis.md")
    # build_fixed_faces determinism (pure read-only; pre-state mode only —
    # post-patch the needles are spent and build_fixed_faces refuses by design)
    if _pre_state:
        a1, b1, c1 = build_fixed_faces()
        a2, b2, c2 = build_fixed_faces()
        if (a1, b1, c1) != (a2, b2, c2):
            sys.exit("SELF-TEST FAIL: build_fixed_faces not deterministic")
    # bump_snap_row: happy + spent guards (synthetic row)
    import tempfile
    with tempfile.TemporaryDirectory() as td:
        _snap = os.path.join(td, "snap.json")
        open(_snap, "wb").write(b'{"rows_total": 4259, "result": "PASS"}')
        _r36 = ["ART-P06-036", "T", "B", "", "", "REG", SNAP, "JSON",
                "1650", "0" * 64, "179", PREV_ANCHOR, PREV_SESSION,
                "desc" + SNAP179_DESC, "VERIFIED", ""]
        _r = bump_snap_row(_r36[:], _snap, _t)
        assert _r[10] == "180" and _r[11] == _t and _r[12] == SESSION \
            and _r[13].endswith(SNAP180_DESC)
        _r36_bad = _r36[:]; _r36_bad[10] = "180"
        try:
            bump_snap_row(_r36_bad, _snap, _t)
            sys.exit("SELF-TEST FAIL: the spent snap bump accepted")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
    # build_it_062: happy + no-op refusal (synthetic rows)
    _h17 = [["h"] * 17]
    _r62 = ["ISSUE-P06-062", "EVIDENCE_CITATION_ERROR", "t", "d", "f", "M", "P3",
            "LOW", "OPEN", "S-A", "false", "ps", "", "ART", "2026-12-07T00:00:00Z",
            IT_062_UPDATED_PRE, ""]
    _it2 = build_it_062(_h17 + [_r62], _t)
    assert _it2[1][12] == IT_062_RESOLUTION and _it2[1][15] == _t
    try:
        build_it_062(_h17 + [_it2[1][:]], _t)
        sys.exit("SELF-TEST FAIL: the spent IT 062 update accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # build_evreg/vr/sh/bt/pt row-count arithmetic (synthetic)
    _ev = [["h"] * 13] + [["EV-P09-003"] + ["x"] * 12]
    assert len(build_evreg(_ev, _t)) - 1 == 2
    _vr = [["h"] * 16] + [["VAL-P06-002"] + ["x"] * 15]
    _vr[1][14] = PREV_ANCHOR
    _vr[1][15] = "chain" + SNAP179_FOLLOW
    assert len(build_vr(_vr, _t)) - 1 == 3
    _vr_spent = [r[:] for r in build_vr(_vr, _t)]
    try:
        build_vr(_vr_spent, _t)
        sys.exit("SELF-TEST FAIL: the spent VAL-P06-002 follow accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _sh = [["h"] * 14] + [[PREV_SESSION] + ["x"] * 13]
    assert len(build_sh(_sh, _t)) - 1 == 2
    _bt = [["h"] * 16] + [["P09-B60"] + ["x"] * 15]
    assert len(build_bt(_bt)) - 1 == 2
    _pt = [["h"] * 15] + [["P09-B60"] + ["x"] * 14]
    assert len(build_pt(_pt, _t)) - 1 == 2
    # registry builder arithmetic on synthetic faces (temp blobs for the trio)
    with tempfile.TemporaryDirectory() as td:
        _rdir = os.path.join(td, "analysis/function_reports/FUNC-0xdf17c0")
        _rd = os.path.join(td, EXCERPT_DIR)
        os.makedirs(_rdir)
        os.makedirs(_rd)
        open(os.path.join(_rdir, "analysis.md"), "wb").write(b"md-blob\n")
        open(os.path.join(_rdir, "metadata.json"), "wb").write(b"meta-blob\n")
        open(os.path.join(_rdir, "evidence.json"), "wb").write(b"ev-blob\n")
        open(os.path.join(_rd, EXCERPT[0]), "wb").write(b"ex-blob\n")
        # synthetic registry with the trio at v1
        _row3 = lambda aid, rel: [aid, "T", "B", "", "", "X", rel, "MD",
                                  "10", "0" * 64, "1", "2026-11-30T10:43:37Z",
                                  "S-OLD", "desc", "VERIFIED", ""]
        _ar = [["h"] * 16,
               _row3(FIX_MD_AID, FIX_MD), _row3(FIX_META_AID, FIX_META),
               _row3(FIX_EV_AID, FIX_EV),
               [SNAP_ROW] + ["x"] * 15]
        _ar2 = build_registry(_ar, _t, blob_base=td)
        assert len(_ar2) - 1 == 6
        _m = {r[0]: r for r in _ar2[1:]}
        assert _m[EXCERPT[1]][0] == EXCERPT[1] and _m[SELF_ART][0] == SELF_ART
        assert _m[FIX_MD_AID][10] == "2" and _m[FIX_META_AID][10] == "2" \
            and _m[FIX_EV_AID][10] == "2"
    # excerpt renderer: deterministic + drift-refusing
    with tempfile.TemporaryDirectory() as td:
        _sd = os.path.join(td, "src")
        os.makedirs(_sd)
        _k = sorted(SRC)[0]
        open(os.path.join(_sd, _k), "wb").write(b"probe log bytes\n")
        _ent = [("E1", "t", "p", (( _k, _k),), "")]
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
        finally:
            SRC.clear()
            SRC.update(_saved)
    print("SELF-TEST PASS: report-face patch needles unique on the live pre-state "
          "faces and spent-needle REFUSAL; metadata patch stays valid JSON and "
          "re-pins the new analysis.md size/sha; build_fixed_faces deterministic; "
          "bump_snap_row happy+spent; build_it_062 happy+no-op refusal; "
          "build_evreg/vr/sh/bt/pt arithmetic; build_registry trio bumps + 2 "
          "appends on synthetic faces; excerpt renderer deterministic with "
          "drift-refusal; common self-test rerun")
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
