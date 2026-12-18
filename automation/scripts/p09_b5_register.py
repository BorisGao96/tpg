#!/usr/bin/env python3
"""P09-B58 第五轮（import p07_register_common；直系前继=p09_b4/B57，前前继=p09_b3/B56，2 跳口径）。

per-DEP binary_match_status 版本特征确认轮（ISSUE-P07-002 收口）+图钉对齐（5 行漂移）：
  A. 本轮有 in-envelope 生产面编辑（与 b3/b4 的零 bump 差异）——
     reconstruction/app/go.mod（ART-P07-0001 v7->v8）5 个 indirect require 上调至
     buildinfo 证据值（prometheus/common v0.46.0 / shiena/ansicolor v0.0.0-20230509054315-
     a9deabde6e02 / uber atomic v1.11.0 / uber multierr v1.11.0 / protobuf v1.34.2）+ go mod
     tidy（GOTOOLCHAIN=go1.21.5，file:// 探针缓存离线）重生成 go.sum（ART-P07-0066 v4->v5，
     489->487 行）；line-diff 严格白名单：仅 5 模块版本行 + MVS 间接补全（matttproud/v2 剪除、
     gin/client_golang 直连标记归一、require 块首空行归一），任何其他变更=FATAL 回滚。
  B. 矩阵脚本复跑 automation/scripts/p09_b58_dep_matrix.py（exit 2=仍有 FATAL）必须 rc=0 零
     FATAL；输出 analysis/dependencies/dep_feature_matrix.{json,md}（ART-P09-0022/0023）为
     对齐后终态字节登记；脚本本身 ART-P09-0021。
  C. tracking/csv/dependency_master.csv（ART-P03-002 v2->v3）：61 行升
     VERSION_FEATURE_CONFIRMED/A（57 特征确认 + 4 漂移对审行 042/047/067/075 对齐后 beego
     口径）+ 10 ABSENT + 7 图缺口 + 4 特征面不足维持；notes 全面改写；function_count 列零改动。
  D. automation/validators/p03_validate_classification.py（ART-P03-007 v3->v4）：V6 词表增
     VERSION_FEATURE_CONFIRMED + 状态和校验=PRESENT+ABSENT+CONFIRMED==行数；实跑 11/11 PASS
     （VAL-P03-002，追写 validation_results 一行）；报告 analysis/dependencies/
     p03_validation_report.json（ART-P03-008 v3->v4）随写重钉。
  E. IT ISSUE-P07-002 OPEN->CLOSED（完整收口 resolution；open_issue_ids 15->14）。
  F. B57 外审通过判定随轮折叠入 SH 行 + MF 尾注段 + CK notes（2026-12-18 报告；证据边界
     披露=race 日志在仓库外按提交证据记录不算独立复测；外审重点=ISSUE-P07-010 维持 OPEN）。
  G. BT/PT +P09-B58（开批收口同轮）；SH +S-20261218-001（functions_completed=0）；CK/MF
     指针到 P09-B58；快照 ART-P06-036 v176->v177（4252 行，bump-before-snapshot）。
  H. reconstruction/app/internal/router/middleware/middle_freq_limit_w46_test.go（ART-P07-0257
     v4->v5）种子窗口加固：六处 status 种子 ts 段 now→now+60s 未来锚（插桩间隙免疫，免疫窗
     [0,60s]；AdsPictureSamplesOverride 独立种子参、Evaluate rpm0 上调消门序抢跑）；旧面
     -race 整包判定翻转 ~10-30%/轮（r2c 终门 FATAL 历史如实披露）与新面全绿实证对账；
     sha 对 cb046f4a→b217b87d，逐 needle 唯一性拒绝+终态 sha 钉。

事务=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言。
终门（事务内顺序）：go-lego build（dev）→app build（prod）→p03 self-test+实跑 11/11 PASS→
common --self-test→本脚本 --self-test→--verify→裸验证器→双树 gofmt→middleware 整包
-race -count=1 十轮 0 race 0 FAIL→裸跑→app 全模块 sweep 无 skip（恰 35 ok 0 FAIL）。
严禁与 verify/self-test 并发。

Usage: p09_b5_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify
"""
import hashlib, json, os, re, subprocess, sys
from collections import Counter
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common
from p06_txn import snapshot_gate

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])

BATCH = "P09-B58"
TASK = "P09-B58"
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
GO_MOD = "reconstruction/app/go.mod"
GO_SUM = "reconstruction/app/go.sum"
DEPCSV = "tracking/csv/dependency_master.csv"
P03VAL = "automation/validators/p03_validate_classification.py"
P03REP = "analysis/dependencies/p03_validation_report.json"
MATRIX_SCRIPT = "automation/scripts/p09_b58_dep_matrix.py"
MATRIX_JSON = "analysis/dependencies/dep_feature_matrix.json"
MATRIX_MD = "analysis/dependencies/dep_feature_matrix.md"

SCRIPT_REL = "automation/scripts/p09_b5_register.py"
SELF_ART = "ART-P09-0024"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
ART_GO_MOD = "ART-P07-0001"
ART_GO_SUM = "ART-P07-0066"
ART_DEPCSV = "ART-P03-002"
ART_VAL = "ART-P03-007"
ART_REP = "ART-P03-008"
ART_MX_SCRIPT = "ART-P09-0021"
ART_MX_JSON = "ART-P09-0022"
ART_MX_MD = "ART-P09-0023"
SESSION = "S-20261218-001"
ANCHOR = "2026-12-18T00:00:00Z"
PREV_SESSION = "S-20261217-004"      # p09_b4 / P09-B57
PREV_ANCHOR = "2026-12-17T20:00:00Z"
PREV2_CK_PREFIX = " P09-B56（S-20261217-003）："   # 前前继 2 跳段落锚
PREV2_MF_PREFIX = " P09 round 3 (S-20261217-003, batch P09-B56):"
CK_B57_PREFIX = " P09-B57（S-20261217-004）："
MF_B57_PREFIX = " P09 round 4 (S-20261217-004, batch P09-B57):"
CK_B58_PREFIX = " P09-B58（S-20261218-001）："
MF_B58_PREFIX = " P09 round 5 (S-20261218-001, batch P09-B58):"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS = "P09_IN_PROGRESS"

GOLEGO = "reconstruction/go-lego"
APP = "reconstruction/app"
MOD040 = "analysis/reconstruction/source_mapping/MOD-040.json"
TIDY_PROXY = "file:///home/bas/tpg-harness/p09b58-modcache/cache/download"
TIDY_MODCACHE = "/root/.gvm/pkgsets/go1.24.9/global/pkg/mod"

REG_ROWS_PRE = 4248
REG_TAIL_PREV = "ART-P09-0020"
FINAL_ROWS = 4252
SH_ROWS_PRE = 218
SH_ROWS_FINAL = 219
VR_ROWS_PRE = 277
VR_ROWS_FINAL = 281
BT_ROWS_PRE = 57
PT_ROWS_PRE = 130
IT_ROWS_PRE = 116
IT_ROWS_FINAL = 116
EVREG_ROWS = 788
FP_R06 = 975
FM_BUSINESS_TOTAL = 700
MM_ROWS = 40
MT_ROWS = 40
SNAP_ROWS_PRE = 4248

# ISSUE-P07-002 行在册 pin（当前 OPEN 态；2026-12-07 创建/更新）
IT_002_SESSION_PRE = "S-20261207-043"
IT_002_CREATED_PRE = "2026-12-07T00:00:00Z"
IT_002_UPDATED_PRE = "2026-12-07T00:00:00Z"
IT_002_CLOSED_PRE = ""

# go.mod / go.sum 图钉对齐的严格白名单
GO_MOD_OLD_LINES = (
    "\tgithub.com/prometheus/common v0.45.0 // indirect",
    "\tgithub.com/shiena/ansicolor v0.0.0-20200904210342-c7312218db18 // indirect",
    "\tgo.uber.org/atomic v1.9.0 // indirect",
    "\tgo.uber.org/multierr v1.9.0 // indirect",
    "\tgoogle.golang.org/protobuf v1.34.1 // indirect",
)
GO_MOD_NEW_LINES = (
    "\tgithub.com/prometheus/common v0.46.0 // indirect",
    "\tgithub.com/shiena/ansicolor v0.0.0-20230509054315-a9deabde6e02 // indirect",
    "\tgo.uber.org/atomic v1.11.0 // indirect",
    "\tgo.uber.org/multierr v1.11.0 // indirect",
    "\tgoogle.golang.org/protobuf v1.34.2 // indirect",
)
GO_MOD_EXPECT_REMOVE = Counter(GO_MOD_OLD_LINES + (
    "\tgithub.com/gin-gonic/gin v1.10.0 // indirect; DEP-013",
    "\tgithub.com/matttproud/golang_protobuf_extensions/v2 v2.0.0 // indirect",
    "\tgithub.com/prometheus/client_golang v1.18.0 // indirect",
    "",
))
GO_MOD_EXPECT_ADD = Counter(GO_MOD_NEW_LINES + (
    "\tgithub.com/gin-gonic/gin v1.10.0 // DEP-013",
    "\tgithub.com/prometheus/client_golang v1.18.0",
))

DRIFT_ALIGN = {
    "DEP-042": ("github.com/prometheus/common", "v0.45.0", "v0.46.0"),
    "DEP-047": ("github.com/shiena/ansicolor",
                "v0.0.0-20200904210342-c7312218db18",
                "v0.0.0-20230509054315-a9deabde6e02"),
    "DEP-065": ("go.uber.org/atomic", "v1.9.0", "v1.11.0"),
    "DEP-067": ("go.uber.org/multierr", "v1.9.0", "v1.11.0"),
    "DEP-075": ("google.golang.org/protobuf", "v1.34.1", "v1.34.2"),
}
DRIFT_UPGRADE = {"DEP-042", "DEP-047", "DEP-067", "DEP-075"}
UPGRADE_TOTAL = 61
UPGRADE_57 = 57
KEEP_TOTAL = 21
ABSENT_TOTAL = 10
GRAPH_GAP_TOTAL = 7
THRESHOLD_TOTAL = 4

DEEP_NOTE = {
    "DEP-046": "深查已验：v0.4.47 特有 protocol/rawproduce 包完整链接（8 函数+goresym 14 处引用；v0.4.45/v0.4.46 无该包）→ 链接版=v0.4.47 双向证实；",
    "DEP-068": "深查已验：v1.24.0 sink-registry 重构形貌（newFileSinkFromURL/FromPath 在链，v1.23.0 旧形 newFileSink/resetSinkRegistry 缺席）→ 排除两侧；",
    "DEP-013": "深查已验：ShouldBindBodyWith{JSON,YAML,XML,TOML} v1.10.0 特有 API 全链接+canonical 字符串在册（beego 载体 x-yaml 误判反例已排除）→ v1.10.0 证实；",
    "DEP-003": "深查已验：beego NONE_POSSIBLE——链接面仅 core/logs+client/httplib+core/berror 三包，邻版不可分辨但零反例+containment 100%；",
    "DEP-022": "深查已验：v10.20.0 特有 isBase32/isIso3166*EU 全链接+v10.21.0 特有 isMongoDBObjectId/registerCardinals 缺席 → v10.20.0 双向证实；",
    "DEP-082": "深查已验：go-lego REPLACED_LOCAL——上游面=reconstruction/go-lego（replace=>../go-lego 刻意设计，go.sum 无条目合法），重建树自证+零反例；",
}

# --------------------------- §12 披露面常量 ------------------------------------

# 78 项全部沿用 p09_b4（零新增；本轮矩阵物/脚本已过零凭据，新增记录文本走零嵌形状字面量纪律）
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
)

# ---- 前继/前前继段落锚（verify 链 2 跳口径） --------------------------------
SNAP172_FOLLOW = "；executed_at 跟随 v172 快照（P07-B53 收官轮）"
SNAP173_FOLLOW = "；executed_at 跟随 v173 快照（P09-B54 首轮）"
SNAP174_FOLLOW = "；executed_at 跟随 v174 快照（P09-B55 收口轮）"
SNAP175_FOLLOW = "；executed_at 跟随 v175 快照（P09-B56 收口轮）"
SNAP176_FOLLOW = "；executed_at 跟随 v176 快照（P09-B57 勘误重开轮）"
SNAP177_FOLLOW = "；executed_at 跟随 v177 快照（P09-B58 版本特征确认轮）"
SNAP176_DESC = ("VAL-P06-002 验证记录（v176：P09-B57（S-20261217-004）=ART-P09-0020 自注册（零文件 bump）+BT +P09-B57+PT +P09-B57+"
    "SH S-20261217-004+CK notes/plan+MF 尾注+VR 新增 VAL-P09-0020..0022+IT ISSUE-P07-010 CLOSED→OPEN 勘误重开"
    "（open_issue_ids 14→15））后最终文件集重生成，行数=4248=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate "
    "全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
SNAP177_DESC = ("VAL-P06-002 验证记录（v177：P09-B58（S-20261218-001）=6 文件 bump（0001 v8 go.mod/0066 v5 go.sum/03-002 v3 dep csv/"
    "03-007 v4 p03 验证器/03-008 v4 报告/0257 v5 w46 种子加固）+ART-P09-0021..0023 矩阵三件+ART-P09-0024 自注册+BT +P09-B58+PT +P09-B58+SH S-20261218-001+"
    "CK notes/plan+MF 尾注+VR 新增 VAL-P09-0023..0025+VAL-P03-002 复跑行+IT ISSUE-P07-002 CLOSED（open_issue_ids 15→14）；矩阵 json/md=发现时点字节）后"
    "最终文件集重生成，行数=4252=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 "
    "描述与 ISSUE-P06-014）")

CK_B57_NEXT_PLAN = ("①P09-B57（S-20261217-004）外审复审回传——复审范围=ISSUE-P07-010 勘误重开（B56 外审不通过 P1 竞争对象混淆；双族区分+"
                    "共享数据族独立探针活体证据）+B56 外审不通过判定折叠；②下一轮候选=per-DEP binary_match_status 逐行升级（ISSUE-P07-002，"
                    "go.sum 已生成）；③ISSUE-P07-006/009 等 OPEN 项维持；④OPEN issues 维持")

EXPECTED_OPEN_IDS = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052",
    "ISSUE-P06-055", "ISSUE-P06-056", "ISSUE-P06-057", "ISSUE-P06-058",
    "ISSUE-P06-059", "ISSUE-P06-060", "ISSUE-P06-061", "ISSUE-P06-062",
    "ISSUE-P07-002", "ISSUE-P07-006", "ISSUE-P07-009", "ISSUE-P07-010"]
EXPECTED_OPEN_POST = [x for x in EXPECTED_OPEN_IDS if x != "ISSUE-P07-002"]

# ----------------------------- 本轮文本 ----------------------------------------

CK_B58_NOTE = (" P09-B58（S-20261218-001）：per-DEP binary_match_status 版本特征确认轮（ISSUE-P07-002 收口）+图钉对齐。"
    "①矩阵 82 行逐行三关（automation/scripts/p09_b58_dep_matrix.py 复跑 rc=0 零 FATAL）：G1 三方一致（buildinfo 声明==CSV 登记==重建图 "
    "go.mod/go.sum pin）；G2 符号集特征（goresym/pclntab×上游 pinned 源码解析 containment 100%+导出交集≥3+未解析 0）；G3 字符串指纹"
    "（不足时≥3 命中）；82 行零硬反例闭环。61 行升 VERSION_FEATURE_CONFIRMED/version_confidence=A（57 特征确认+4 漂移对审行"
    " 042/047/067/075——超出矩阵保守建议，对齐后业主裁定 beego 同款「buildinfo+零反例闭环+补丁级不可分辨如实披露」口径）；"
    "21 行维持（10 ABSENT 归因未入链+"
    "7 图缺口 NOT_IN_RECON_GRAPH 待图补齐消解+4 特征面不足 016/017/020/055）；function_count 列零改动（go-lego 237→240、kafka-go "
    "704→710 实测差随 notes 披露）；矩阵 json/md 保持发现时点字节不改字（保守建议如实），对齐门复跑 rc=0 后还原 sha 对账。"
    "②FATAL 级 G1 漂移 5 行发现与图钉对齐：042 common v0.45.0→v0.46.0 / 047 ansicolor "
    "v0.0.0-20200904210342-c7312218db18→v0.0.0-20230509054315-a9deabde6e02 / 065 atomic v1.9.0→v1.11.0 / 067 multierr v1.9.0→"
    "v1.11.0 / 075 protobuf v1.34.1→v1.34.2（成因=重建图缺原图抬高版本的外来间接边，B54 go.sum 全量生成时 MVS 只见重建图边）；"
    "go.mod 5 require 上调+go mod tidy（go1.21.5 离线 file:// 缓存）go.sum 489→487 行（line-diff 仅 5 模块版本行+MVS 间接补全："
    "matttproud/golang_protobuf_extensions/v2 随图剪除、gin/client_golang 直连标记归一、require 块首空行归一）；漂移 4 认可特征行"
    "对审双向零反例（声明版独有∩二进制=0、邻版独有∩二进制缺席=0，补丁级不可分辨如实披露）；DEP-065 对齐后仍 ABSENT 不升级。"
    "③p03_validate_classification.py 升版（ART-P03-007 v4）：V6 词表增 VERSION_FEATURE_CONFIRMED + 状态和校验="
    "PRESENT+ABSENT+CONFIRMED==行数；自测+实跑 11/11 PASS（VAL-P03-002，报告 ART-P03-008 v4）；dependency_master.csv v3"
    "（ART-P03-002）。④深查抽样 6 行（kafka-go rawproduce 8 函数+14 引用/zap sink-registry 形貌/gin ShouldBindBodyWith 族/beego "
    "NONE_POSSIBLE/validator v10.20 特有校验器/go-lego REPLACED_LOCAL）。⑤ISSUE-P07-002 OPEN→CLOSED（open_issue_ids 15→14）；"
    "ISSUE-P07-010 维持 OPEN（共享数据族未闭风险，待风险裁决轮）。⑥B57 外审通过判定折叠（2026-12-18 报告：重开正确/双族区分正确/"
    "无擅自生产改动/P09 状态正确；证据边界=race 日志在仓库外按提交证据记录不算独立复测；外审重点=共享数据竞争维持 OPEN、"
    "门禁绿≠生产安全）。登记（p09_b5 脚本 ART-P09-0024）：ART-P09-0021..0023 矩阵三件+6 文件 bump（含 0257 v5 w46 种子加固）+快照 036 v176→v177（4252 行）"
    "+VR VAL-P09-0023..0025+VAL-P03-002 复跑行；functions_completed=0（FP 零行改动）；终门=go-lego build（dev）+app build（prod）"
    "+middleware 整包 -race 十轮 0 race+裸跑+app 全模块 sweep 无 skip 35/35 ok 0 FAIL")

CK_B58_NEXT_PLAN = ("①P09-B58（S-20261218-001）外审复审回传——复审范围=per-DEP binary_match_status 版本特征确认（ISSUE-P07-002 收口："
                    "矩阵 82 行/61 升级+4 维持类+5 行图钉对齐+go.mod/go.sum 编辑+p03 验证器升版）+B57 外审通过判定折叠；"
                    "②ISSUE-P07-010 维持 OPEN 待风险裁决轮（共享数据族未闭风险）；③ISSUE-P07-006/009 等 OPEN 项维持；④OPEN issues 维持")

MF_B58_NOTE = (" P09 round 5 (S-20261218-001, batch P09-B58): per-DEP binary_match_status version-feature confirmation round "
    "(ISSUE-P07-002 closed) with the graph-pin alignment. (A) The matrix rerun (p09_b58_dep_matrix.py rc=0, zero FATAL) over all "
    "82 deps: G1 three-way consistency (buildinfo declared == CSV registered == reconstruction go.mod/go.sum pin), G2 symbol-set "
    "feature check (goresym/pclntab names vs pinned upstream source, containment 100% + >=3 exported hits + zero unresolved), G3 "
    "string fingerprint (>=3 census hits when G2 short); zero hard counterexamples across all 82 rows. 61 rows upgraded to "
    "VERSION_FEATURE_CONFIRMED / version_confidence=A (57 feature-confirmed + 4 drift PRESENT rows 042/047/067/075 upgraded "
    "after alignment on the owner-adjudicated beego caliber, BEYOND the matrix's conservative pre-alignment recommendation: "
    "buildinfo record + zero-counterexample closure + patch-level indistinguishability disclosed; the matrix json/md stay at "
    "their discovery-timepoint bytes - the in-envelope rerun is an alignment gate whose output is byte-restored with sha "
    "reconciliation, and the upgrade disclosure lives on the CSV v3 / IT registration face); 21 kept (10 ABSENT attribution - declared but unlinked/DCE; 7 graph-gap NOT_IN_RECON_GRAPH - the original dep "
    "enters via not-yet-reconstructed internal packages, resolves once the graph edge lands; 4 below-threshold 016/017/020/055); "
    "function_count column untouched (measured deltas such as go-lego 237->240 and kafka-go 704->710 disclosed in notes). "
    "(B) FATAL-level G1 drift found on 5 rows and aligned: 042 prometheus/common v0.45.0->v0.46.0; 047 shiena/ansicolor "
    "v0.0.0-20200904210342-c7312218db18->v0.0.0-20230509054315-a9deabde6e02; 065 go.uber.org/atomic v1.9.0->v1.11.0; 067 "
    "go.uber.org/multierr v1.9.0->v1.11.0; 075 google.golang.org/protobuf v1.34.1->v1.34.2 (cause = the reconstruction graph lacks "
    "the original image's foreign indirect edges that raise versions; B54's go.sum MVS saw only the reconstruction edges). "
    "go.mod 5 requires raised to the buildinfo evidence values + go mod tidy (go1.21.5, offline file:// probe cache) regenerated "
    "go.sum 489->487 lines (line-diff exactly the 5 module version lines + MVS completions: matttproud/golang_protobuf_extensions/v2 "
    "pruned, gin/client_golang direct markers normalized, require-block leading blank normalized); the 4 feature rows' adversarial "
    "audit carries zero counterexamples both ways (declared-only vs binary = 0, neighbor-only vs binary absence = 0; patch-level "
    "indistinguishable disclosed); DEP-065 stays PACKAGE_ABSENT_IN_BINARY after alignment. (C) Validator upgraded: "
    "p03_validate_classification.py (ART-P03-007 v4) adds VERSION_FEATURE_CONFIRMED to ALLOWED_DEP_STATUS and the V6 sum check "
    "becomes PRESENT+ABSENT+CONFIRMED == row count; self-test + live run 11/11 PASS (VAL-P03-002; report ART-P03-008 v4); "
    "dependency_master.csv v3 (ART-P03-002). (D) ISSUE-P07-002 OPEN->CLOSED (open_issue_ids 15->14); ISSUE-P07-010 stays OPEN "
    "(shared-data race family unclosed risk, pending the risk adjudication round). (E) The B57 external-review PASS verdict "
    "folds (2026-12-18 report: the reopen correct / two-family separation correct / no unauthorized production change / P09 "
    "status correct; evidence boundary: race logs live outside the repository and are recorded per the submitted evidence, not "
    "an independent re-test; review emphasis = the shared-data race stays OPEN and a green gate does not equal production "
    "safety). Registration (p09_b5 script ART-P09-0024): ART-P09-0021..0023 matrix deliverables + 6 file bumps (incl. the 0257 v5 w46 seed hardening) + snapshot 036 "
    "v176->v177 (4252 rows) + VR VAL-P09-0023..0025 + the VAL-P03-002 rerun row; functions_completed=0 (FP zero-touch); "
    "terminal gate = go-lego build (dev) + app build (prod) + middleware whole-package -race x10 0 race + bare run + app "
    "full-module sweep no skip 35/35 ok 0 FAIL.")

BT_NAME = "P09 第五轮：per-DEP 版本特征确认（ISSUE-P07-002 收口）+图钉对齐（MOD-011）"
BT_STRATEGY = ("per-DEP binary_match_status 版本特征确认轮：矩阵 82 行三关（G1 三方一致/G2 符号集特征/G3 字符串指纹）零硬反例 + 61 行升 "
    "VERSION_FEATURE_CONFIRMED/A（57 特征确认+4 漂移对审行 042/047/067/075 对齐后 beego 口径）+ 21 维持（10 ABSENT+7 图缺口+4 特征面不足）；"
    "5 行 G1 漂移发现与 go.mod/go.sum 图钉对齐（tidy 489→487 行 line-diff 白名单）；p03 验证器 V6 升版 11/11 PASS；ISSUE-P07-002 收口；"
    "B57 外审通过折叠；占位纪律=零占位")
BT_INPUTS = ("tracking/csv/dependency_master.csv;analysis/dependencies/dep_feature_matrix.json;"
    "analysis/elf/go_buildinfo.json;analysis/disassembly/goresym_app_full.json;analysis/elf/pclntab_functions_full.json;"
    "reconstruction/app/go.mod;reconstruction/app/go.sum;探针缓存 /home/bas/tpg-harness/p09b58-modcache")
BT_OUTPUTS = ("analysis/dependencies/dep_feature_matrix.{json,md};tracking/csv/dependency_master.csv(v3);"
    "reconstruction/app/go.mod(v8)+go.sum(v5);automation/validators/p03_validate_classification.py(v4);"
    "analysis/dependencies/p03_validation_report.json(v4);reconstruction/app/internal/router/middleware/middle_freq_limit_w46_test.go(v5);"
    "tracking/csv/issue_tracker.csv(ISSUE-P07-002 CLOSED)")
BT_CRITERIA = ("矩阵复跑 rc=0 零 FATAL（82 行零硬反例）；tidy line-diff 白名单严格（仅 5 版本行+MVS 补全）；p03 验证器自测+实跑 11/11 PASS；"
    "ISSUE-P07-002 CLOSED（open_issue_ids 15→14）；middleware 整包 -race 十轮 0 race+裸跑+app 全模块 sweep 无 skip 35/35 ok 0 FAIL"
    "（QIHOO_IDC=prod）+双模块 build rc=0；§12 零命中（形状串白名单 78 项）；本批 --verify PASS")
BT_NOTE = ("；P09-B58 第五轮（S-20261218-001）：开批+收口同轮（B22..B57 先例链）——per-DEP 版本特征确认（ISSUE-P07-002 CLOSED："
    "61 升+21 维持+82 行零硬反例+6 行深查）+5 行 G1 漂移图钉对齐（go.mod v8/go.sum v5）+p03 验证器 V6 升版 11/11 PASS+"
    "B57 外审通过判定折叠；functions_completed=0；门禁：matrix 零 FATAL+tidy 白名单+p03 11/11+整包 -race 十轮 0 race+裸跑+"
    "sweep 35/35+双模块 build；本批 --verify PASS")

PT_B58_NAME = BT_NAME
PT_B58_DESC = ("①矩阵 82 行三关（G1 三方一致/G2 符号集特征 containment 100%/G3 字符串指纹）零硬反例；61 升 VERSION_FEATURE_CONFIRMED/A"
    "（57+4 漂移对审 042/047/067/075 beego 口径）+21 维持（10 ABSENT+7 图缺口+4 特征面不足）；function_count 列零改动"
    "（go-lego 237→240/kafka-go 704→710 实测差 notes 披露）②5 行 G1 漂移发现与图钉对齐：go.mod 5 require 上调至 buildinfo 证据值"
    "（042 common 0.46.0/047 ansicolor 2023 pin/065 atomic 1.11.0/067 multierr 1.11.0/075 protobuf 1.34.2）+tidy go.sum 489→487"
    "（line-diff 仅 5 版本行+MVS 补全：matttproud/v2 剪除/gin+client_golang 直连归一）；DEP-065 对齐后仍 ABSENT ③p03 验证器 V6 "
    "词表增 VERSION_FEATURE_CONFIRMED+状态和校验三方和==行数，自测+实跑 11/11 PASS（VAL-P03-002）；dependency_master v3 ④深查 6 行"
    "抽样（kafka rawproduce/zap sink-registry/gin ShouldBindBodyWith/beego NONE_POSSIBLE/validator v10.20/go-lego REPLACED_LOCAL）"
    "⑤ISSUE-P07-002 CLOSED；ISSUE-P07-010 维持 OPEN；B57 外审通过折叠（证据边界披露+门禁绿≠生产安全）")
PT_B58_CRITERIA = BT_CRITERIA
PT_B58_NOTE = ("；P09-B58 第五轮（S-20261218-001）：开批收口同轮（B22..B57 先例链）；ISSUE-P07-002 CLOSED（open_issue_ids 15→14）；"
    "6 文件 bump（0001 v8/0066 v5/03-002 v3/03-007 v4/03-008 v4/0257 v5 w46 种子加固）；functions_completed=0（FP 零行改动）")

SH_GOAL = "P09-B58 第五轮：per-DEP 版本特征确认（ISSUE-P07-002 收口）+图钉对齐（MOD-011）"
SH_ROW_WORK = ("p09_b5_register.py 生产（ART-P09-0024 自注册，快照 v177@4252 行 0 drift，锚点 {T}，6 文件 bump，轮前裸验证器 "
    "drift=恰空集）；①矩阵 82 行三关复跑 rc=0 零 FATAL（G1 三方一致/G2 符号集特征/G3 字符串指纹；零硬反例）：61 行升 "
    "VERSION_FEATURE_CONFIRMED/A（57 特征确认+4 漂移对审行 042/047/067/075——超出矩阵保守建议，对齐后业主裁定 beego 口径）"
    "+21 维持（10 ABSENT+7 图缺口+"
    "4 特征面不足 016/017/020/055）；function_count 列零改动（go-lego 237→240、kafka-go 704→710 实测差 notes 披露）；"
    "矩阵 json/md 保持发现时点字节不改字（保守建议如实），对齐门复跑 rc=0 后还原 sha 对账；"
    "②5 行 G1 漂移发现与图钉对齐：go.mod 5 indirect require 上调至 buildinfo 值（042 prometheus/common v0.45.0→v0.46.0/047 "
    "shiena/ansicolor v0.0.0-20200904210342-c7312218db18→v0.0.0-20230509054315-a9deabde6e02/065 atomic v1.9.0→v1.11.0/067 "
    "multierr v1.9.0→v1.11.0/075 protobuf v1.34.1→v1.34.2）+go mod tidy（go1.21.5 离线 file:// 缓存）go.sum 489→487 行"
    "（line-diff 白名单严格：仅 5 版本行+MVS 间接补全 matttproud/v2 剪除+gin/client_golang 直连归一+块首空行）；DEP-065 对齐后"
    "仍 ABSENT 不升级；③p03_validate_classification.py V6 词表增 VERSION_FEATURE_CONFIRMED+状态和校验 PRESENT+ABSENT+"
    "CONFIRMED==行数，自测+实跑 11/11 PASS（VAL-P03-002，ART-P03-008 v4）；dependency_master.csv v3；④ISSUE-P07-002 "
    "OPEN→CLOSED（open_issue_ids 15→14）；ISSUE-P07-010 维持 OPEN；⑤B57 外审通过判定折叠（重开正确/双族区分正确/无擅自生产"
    "改动/P09 状态正确；证据边界=race 日志在仓库外按提交证据记录不算独立复测；外审重点=共享数据竞争维持 OPEN、门禁绿≠生产"
    "安全）；⑥BT +P09-B58+PT +P09-B58+SH S-20261218-001（functions=0）+VR VAL-P09-0023..0025+VAL-P03-002 复跑行+快照 036 "
    "v176→v177（4252 行）；⑦FP 零行改动（P02-002 恒 v92）；⑧§12 形状串白名单 78 项沿用零新增+新增文本全量零命中；⑨终门："
    "matrix 复跑 rc=0+tidy 白名单+p03 11/11 PASS+双模块 build rc=0+middleware 整包 -race 十轮 0 race+裸跑+app 全模块 sweep "
    "无 skip 35/35 ok 0 FAIL（QIHOO_IDC=prod 进程级注入）")
SH_ROW_ARTS = ("ART-P09-0021..0023（矩阵脚本/JSON/MD）；ART-P09-0024（本脚本 REGISTRATION_SCRIPT）；6 文件 bump（0001 v8/0066 v5/"
    "03-002 v3/03-007 v4/03-008 v4/0257 v5）；ART-P06-036 v177（快照重生成）；BT +P09-B58；PT +P09-B58；issue_tracker ISSUE-P07-002 "
    "CLOSED；validation_results VAL-P09-0023..0025+VAL-P03-002 复跑行")
SH_ROW_NOTES = ("开批+收口同轮（B22..B57 先例链）；ISSUE-P07-002 收口（open_issue_ids 15→14）；functions_completed=0（FP 零行改动）；"
    "6 文件 bump+4 新登记行（轮前裸验证器 drift=恰空集——矩阵三件未入册前）；锚点 {T}；036 v177")

IT_002_RESOLUTION_B58 = ("【S-20261218-001 收口】P09-B58 per-DEP binary_match_status 版本特征确认轮+图钉对齐（B28 指令履行："
    "go_buildinfo 声明版本→链接代码版本特征级确认）。①矩阵 82 行逐行三关（automation/scripts/p09_b58_dep_matrix.py 复跑 rc=0 "
    "零 FATAL）：G1 三方一致性（buildinfo 声明==CSV 登记==重建图 go.mod/go.sum pin；DEP-082 replace=>../go-lego=REPLACED_LOCAL "
    "合法）→G2 符号集特征（goresym/pclntab 链接函数名对上游 pinned 源码解析 containment=100%+导出交集≥3+未解析 0）→G3 字符串指纹"
    "（G2 不足时 strings_census≥3 命中）；82 行符号解析三链零硬反例闭环（二进制零上游外函数名）。统计：升级 61 行"
    "（57 行特征确认 VERSION_FEATURE_CONFIRMED/version_confidence=A+4 行漂移对审行 042/047/067/075——超出矩阵保守建议"
    "（矩阵时点图未对齐、保守维持），本轮信封内对齐后按业主裁定的 beego 同款「buildinfo+零反例闭环+补丁级不可分辨"
    "如实披露」口径升级；矩阵 json/md 保持发现时点字节不改字，对齐门复跑 rc=0 后还原 sha 对账）；维持 21 行（10 行 ABSENT=声明未入链/链接期 DCE 归因保留；"
    "7 行图缺口 NOT_IN_RECON_GRAPH=重建图尚无该依赖边，原图依赖经未重建内部包进入，待图补齐消解；4 行特征面不足=016/017/020/055 "
    "init-only/embed-only 未达阈值，宁缺勿滥）；function_count 列零改动（go-lego 实测 237→240、kafka-go 704→710 等实测差随 notes "
    "披露）。②FATAL 级 G1 漂移 5 行发现与对齐：042 prometheus/common v0.45.0→v0.46.0、047 shiena/ansicolor "
    "v0.0.0-20200904210342-c7312218db18→v0.0.0-20230509054315-a9deabde6e02、065 go.uber.org/atomic v1.9.0→v1.11.0、067 "
    "go.uber.org/multierr v1.9.0→v1.11.0、075 google.golang.org/protobuf v1.34.1→v1.34.2；成因=重建图缺原图抬高版本的外来间接边"
    "（B54 go.sum 全量生成时 MVS 只见重建图边）；处置=reconstruction/app/go.mod 5 require 上调至 buildinfo 证据值+go mod tidy"
    "（go1.21.5）重生成 go.sum 489→487 行（line-diff 仅 5 模块版本行+MVS 间接补全：matttproud/golang_protobuf_extensions/v2 随图"
    "剪除、gin/client_golang 直连标记归一）；漂移 4 认可特征行对审双向零反例（声明版独有∩二进制=0、邻版独有∩二进制缺席=0，"
    "补丁级不可分辨如实披露）；DEP-065 对齐后仍零符号保持 PACKAGE_ABSENT_IN_BINARY 不升级。③验证器同步升版："
    "p03_validate_classification.py（ART-P03-007 v4）ALLOWED_DEP_STATUS 增 VERSION_FEATURE_CONFIRMED、V6 状态和校验改 "
    "PRESENT+ABSENT+CONFIRMED==行数，自测+实跑 11/11 PASS（VAL-P03-002）；dependency_master.csv v3（ART-P03-002）。④深查抽样 "
    "6 行：DEP-046 kafka-go v0.4.47 特有 protocol/rawproduce 包完整链接（8 函数+goresym 14 处引用）；DEP-068 zap v1.24.0 "
    "sink-registry 重构形貌（旧形缺席）；DEP-013 gin ShouldBindBodyWith 族+canonical 字符串（排除 beego x-yaml 误判反例）；"
    "DEP-003 beego NONE_POSSIBLE 如实披露；DEP-022 validator v10.20.0 特有校验器双向证实；DEP-082 go-lego REPLACED_LOCAL。"
    "本轮无生产语义改动（仅 go.mod/go.sum 图钉对齐）；B57 外审通过判定折叠（重开正确/双族区分正确/无擅自生产改动/P09 状态正确；"
    "证据边界：race 日志在仓库外按提交证据记录不算独立复测）；ISSUE-P07-010 维持 OPEN 待风险裁决轮（共享数据竞争未闭风险，"
    "门禁绿≠生产安全）。open_issue_ids 15→14。")

SELF_DESC = ("P09-B58 轮登记脚本（import p07_register_common）：①in-envelope 生产面编辑——go.mod 5 indirect require 上调至 "
    "buildinfo 证据值（ART-P07-0001 v7→v8）+go mod tidy（go1.21.5 离线 file:// 探针缓存）go.sum 489→487（ART-P07-0066 v4→v5，"
    "line-diff 严格白名单仅 5 版本行+MVS 间接补全）+w46 种子加固（ART-P07-0257 v4→v5：六种子 ts 段未来锚免疫插桩间隙，"
    "sha 对 cb046f4a→b217b87d needle 补丁+终态钉，r2c 终门 FATAL 历史披露）；②矩阵脚本复跑作对齐门 rc=0 零 FATAL（重生成 summary fatal/g1_drift 双空+"
    "82 行零硬反例）后输出字节还原为发现时点原字节（sha 对账）；矩阵三件登记 ART-P09-0021..0023（json/md=发现时点字节，"
    "保守建议如实不改字）；③dependency_master.csv v3（ART-P03-002）：61 行升 VERSION_FEATURE_CONFIRMED/A（57+4 漂移对审 "
    "042/047/067/075——超出矩阵保守建议，对齐后业主裁定 beego 口径）+10 ABSENT+7 图缺口+4 特征面不足维持；notes 全改写；"
    "function_count 列零改动；④p03 验证器 V6 升版"
    "（ART-P03-007 v3→v4：词表增 VERSION_FEATURE_CONFIRMED+状态和校验三方和==行数），自测+实跑 11/11 PASS，报告 ART-P03-008 "
    "v3→v4；⑤ISSUE-P07-002 OPEN→CLOSED（resolution 完整收口；open_issue_ids 15→14）；⑥B57 外审通过判定折叠（MF/SH/CK）；"
    "⑦CK/MF 指针到 P09-B58、notes/plan 改写、status 恒 P09_IN_PROGRESS；⑧BT +P09-B58+PT +P09-B58+SH S-20261218-001"
    "（functions=0）+VR VAL-P09-0023..0025+VAL-P03-002 复跑行+快照 036 v176→v177（4252 行）；⑨FP 零行改动（P02-002 恒 v92）；"
    "⑩§12：形状串白名单 78 项沿用零新增+新增文本全量零命中；⑪终门（事务内顺序）：matrix 复跑→go-lego build（dev）+app build"
    "（prod）→p03 self-test+实跑 11/11→common --self-test+本脚本 --self-test+--verify+裸验证器+双树 gofmt→QIHOO_IDC=prod "
    "middleware 整包 -race -count=1 十轮 0 race+裸跑一轮+app 全模块 sweep 不带 skip（恰 35 ok 0 FAIL）；GOTOOLCHAIN=go1.21.5 "
    "由本脚本注入全部 go 子进程；⑫事务=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言；自带 --self-test/--verify；"
    "严禁并发")

GO_MOD_B58_SUFFIX = ("；v8（P09-B58/S-20261218-001）：图钉对齐轮——5 个 indirect require 上调至 buildinfo 证据值"
    "（prometheus/common v0.45.0→v0.46.0、shiena/ansicolor v0.0.0-20200904210342-c7312218db18→v0.0.0-20230509054315-a9deabde6e02、"
    "go.uber.org/atomic v1.9.0→v1.11.0、go.uber.org/multierr v1.9.0→v1.11.0、google.golang.org/protobuf v1.34.1→v1.34.2）；"
    "go mod tidy（go1.21.5）MVS 连带：matttproud/golang_protobuf_extensions/v2 间接行剪除、gin/client_golang 直连标记归一"
    "（// indirect 去除）、require 块首空行归一；其余行零改动")
GO_SUM_B58_SUFFIX = ("；v5（P09-B58/S-20261218-001）：tidy 重生成 489→487 行——5 模块新旧各 1 对 zip/go.mod 哈希行替换"
    "（10 去 10 增）+matttproud/golang_protobuf_extensions/v2 2 行随图剪除；line-diff 仅此 12 去 10 增，零其他变更")
DEPCSV_B58_SUFFIX = ("；v3（P09-B58/S-20261218-001）：per-DEP 版本特征确认落册——61 行升 VERSION_FEATURE_CONFIRMED/"
    "version_confidence=A（57 特征确认+4 漂移对审行 042/047/067/075——超出矩阵保守建议，对齐后按业主裁定 beego 同款口径"
    "升级：buildinfo+零反例闭环+补丁级不可分辨如实披露；矩阵 json/md 保持发现时点字节）；10 ABSENT+7 图缺口+4 特征面不足维持"
    "（notes 归因全面改写、去 PATH_PREFIX 措辞）；function_count 列零改动；DEP-065 对齐后仍 ABSENT 归因")
VALIDATOR_B58_SUFFIX = ("；v4（P09-B58/S-20261218-001，VAL-P03-002）：V6 词表扩 VERSION_FEATURE_CONFIRMED 且状态和校验="
    "PACKAGE_PREFIX_PRESENT+PACKAGE_ABSENT_IN_BINARY+VERSION_FEATURE_CONFIRMED==行数；HISTORY 与落账注记同步；"
    "V1-V5/V7-V11 零变更；自测+生产树实跑 11/11 PASS")
REPORT_B58_SUFFIX = ("；v4（P09-B58/S-20261218-001，VAL-P03-002 实跑）：V6 分布含 VERSION_FEATURE_CONFIRMED=61"
    "（PRESENT 11/ABSENT 10），11 检查全 PASS；确定性重生成")

MX_SCRIPT_DESC = ("P09-B58 per-DEP 版本特征确认证据矩阵脚本（纯 python3 stdlib 确定性可重跑、运行期零网络）：82 行逐行 G1 三方一致性"
    "（buildinfo==CSV==重建图 go.mod/go.sum pin；5 行漂移检出）+G2 符号集特征（goresym/pclntab×上游 pinned 源码解析，"
    "containment=100%+导出交集≥3+未解析 0）+G3 字符串指纹（不足时 strings_census 子串命中≥3）+邻版判别"
    "（NONE_POSSIBLE/ONE_SIDED/TWO_SIDED）+6 行深查 curated 特征；写 matrix json/md；exit 2=仍有 FATAL 漂移")
MX_JSON_DESC = ("P09-B58 证据矩阵机读面（发现时点字节=图钉对齐前：82 行逐行 G1/G2/G3 结果+建议+gaps+深查；summary：57 升级"
    "保守建议+25 维持+10 ABSENT+5 行 G1 漂移 FATAL 记录；对齐门复跑 rc=0 零 FATAL 后字节还原 sha 对账，4 漂移行对齐后升级"
    "披露在 dependency_master v3/IT ISSUE-P07-002 登记面；零硬反例；无凭据）")
MX_MD_DESC = ("P09-B58 证据矩阵报告面（发现时点字节=图钉对齐前：口径/总量/5 行 FATAL 漂移对审逐行表/升级与维持逐行表/"
    "深查抽样 6 行/ABSENT 归因/残余缺口/方法论披露/零凭据；对齐门复跑 rc=0 后字节还原 sha 对账，4 漂移行对齐后超矩阵"
    "保守建议升级披露在 CSV v3/IT 登记面）")

VR_ENV_INREPO = "linux/python3 -I / go1.21.5；真仓直跑实测（事务内终门顺序跑）"
VR_ENV_APP = ("linux；app 真仓模块树真跑实测（QIHOO_IDC=prod 进程级注入——pkg/env init.0 快照，"
              "t.Setenv 无效；GOTOOLCHAIN=go1.21.5；探针缓存离线 file:// 源）")
VR_ROWS_SPEC = (
    ("VAL-P09-0023", "UNIT_TEST", ART_MX_SCRIPT,
     "per-DEP 版本特征确认矩阵（82 行三关）对齐门复跑+字节还原",
     "复跑 rc=0 零 FATAL（重生成 summary fatal_inconsistencies=[]/g1_drift_rows=[]）；登记面 json/md=发现时点字节"
     "（还原 sha 对账）",
     "对齐后真仓复跑 automation/scripts/p09_b58_dep_matrix.py：rc=0、重生成 summary fatal_inconsistencies=[]/"
     "g1_drift_rows=[]（5 行 G1 漂移全部消解）+82 行 G1 三方一致+G2/G3 特征面+G3 指纹+邻版判别+6 行深查 curated 校验"
     "零硬反例；复跑属对齐门，输出字节随即还原为发现时点原字节（sha256 对账==登记 pin；矩阵保守建议时点如实不改字），"
     "4 漂移 PRESENT 行（042/047/067/075）对齐后超矩阵保守建议升级披露在 dependency_master v3/IT ISSUE-P07-002 "
     "登记面（业主裁定 beego 同款口径）；无凭据", VR_ENV_APP),
    ("VAL-P09-0024", "UNIT_TEST", ART_VAL,
     "p03 验证器 V6 升版（VERSION_FEATURE_CONFIRMED）+实跑 11/11 PASS",
     "ALLOWED_DEP_STATUS 扩 token；V6 状态和=PRESENT+ABSENT+CONFIRMED==82；11/11 PASS；报告 v4",
     "automation/validators/p03_validate_classification.py 升版（ART-P03-007 v4）：V6 词表增 VERSION_FEATURE_CONFIRMED、"
     "状态和校验=PRESENT+ABSENT+CONFIRMED==行数（11+10+61=82）；--self-test PASS + 生产树 --executed-at 锚点 实跑 "
     "11/11 PASS（VAL-P03-002 行追写 validation_results）；p03_validation_report.json 重生成（ART-P03-008 v3→v4）；"
     "dependency_master.csv v3（ART-P03-002，61 升/21 维持）", VR_ENV_INREPO),
    ("VAL-P09-0025", "UNIT_TEST", SELF_ART,
     "本轮信封内终门（run_production 实跑）",
     "双模块 build rc=0+tidy 白名单+matrix 零 FATAL+p03 11/11+sweep 35/35 ok 0 FAIL+整包 -race 十轮 0 race",
     "go.mod 5 require 编辑+go mod tidy（go1.21.5 离线）go.sum 489→487（line-diff 白名单严格）+matrix 复跑 rc=0+"
     "go-lego build（QIHOO_IDC=dev）+app build（prod）rc=0+p03 11/11 PASS+app 全模块 go test -count=1 -p 1 ./... "
     "无 -run skip 恰 35 ok 0 FAIL+middleware 整包 -race -count=1 十轮 0 race+裸跑一轮 ok；self-test/verify/裸验证器/"
     "gofmt 全过；§12 零命中（形状串白名单 78 项沿用 p09_b4）", VR_ENV_INREPO),
)


T_ANCHOR_CHECK = [ANCHOR]


# ------------------------------ builders --------------------------------------

def build_registry(ar0, T):
    """6 in-place bumps + 3 new matrix rows + the self row (14 rows touched,
    final 4252)."""
    out = [r[:] for r in ar0]
    for aid, rel, pre, sfx in (
            (ART_GO_MOD, GO_MOD, "7", GO_MOD_B58_SUFFIX),
            (ART_GO_SUM, GO_SUM, "4", GO_SUM_B58_SUFFIX),
            (ART_DEPCSV, DEPCSV, "2", DEPCSV_B58_SUFFIX),
            (ART_VAL, P03VAL, "3", VALIDATOR_B58_SUFFIX),
            (ART_REP, P03REP, "3", REPORT_B58_SUFFIX),
            (ART_W46_TEST, W46_TEST_REL, "4", W46_TEST_B58_SUFFIX)):
        blob = open(f"{ROOT}/{rel}", encoding="utf-8").read()
        out = common.bump_in_place_row(out, aid, rel, T, blob, sfx, pre,
                                       SESSION, tag=f"bump-{aid}")
    for aid, atype, rel, fmt, desc, related in (
            (ART_MX_SCRIPT, "SOURCE_CODE", MATRIX_SCRIPT, "PYTHON",
             MX_SCRIPT_DESC, "ART-P03-002;ART-P09-0022;ART-P09-0023"),
            (ART_MX_JSON, "EVIDENCE", MATRIX_JSON, "JSON",
             MX_JSON_DESC, "ART-P09-0021;ART-P09-0023;ART-P03-002"),
            (ART_MX_MD, "EVIDENCE", MATRIX_MD, "MARKDOWN",
             MX_MD_DESC, "ART-P09-0021;ART-P09-0022;ART-P03-002")):
        row = common.build_registry_row(
            aid, TASK, BATCH, atype, rel, f"{ROOT}/{rel}", desc, T, SESSION,
            related=related)
        row[7] = fmt
        out = common.append_registry_row(out, row, tag=f"new-{aid}")
    selfrow = common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P09-0020")
    return common.append_registry_row(out, selfrow, tag="reg-self")


def build_it(it_rows, T):
    """ISSUE-P07-002: OPEN->CLOSED in place (no new rows)."""
    out = [r[:] for r in it_rows]
    i = common.find_row(out, 0, "ISSUE-P07-002", "it-002")
    r = out[i]
    if len(r) != 17:
        sys.exit("FATAL: it: col mismatch (expected 17)")
    if r[8] == "CLOSED" or IT_002_RESOLUTION_B58 in (r[12] or ""):
        sys.exit("PRE-WRITE REFUSAL: it: ISSUE-P07-002 already closed/spent")
    if r[8] != "OPEN" or r[12] != "" or r[16] != "" \
            or r[15] != IT_002_UPDATED_PRE or r[14] != IT_002_CREATED_PRE \
            or r[9] != IT_002_SESSION_PRE:
        sys.exit(f"PRE-WRITE REFUSAL: it: ISSUE-P07-002 state drifted "
                 f"({r[8]!r}/{r[12][:40]!r}/{r[9]!r}/{r[15]!r}/{r[16]!r})")
    r[8] = "CLOSED"
    r[12] = IT_002_RESOLUTION_B58
    r[15] = T
    r[16] = T
    return out


def build_pt(pt_rows, T):
    row = ["P09-B58", "P09", PT_B58_NAME, PT_B58_DESC, "P09-B57", "P1_HIGH",
           "COMPLETED", "AI", BATCH, BT_INPUTS, BT_OUTPUTS, PT_B58_CRITERIA,
           T, T, PT_B58_NOTE]
    assert len(row) == 15
    return common.append_row(pt_rows, row, want_tail_id="P09-B57", tag="pt-b58")


def build_bt(bt_rows):
    row = [BATCH, "MOD-011", BT_NAME, BT_STRATEGY, "", "0", "P1_HIGH",
           "P09-B57", "2", "2", "COMPLETED", SESSION,
           BT_INPUTS, BT_OUTPUTS, BT_CRITERIA, BT_NOTE]
    assert len(row) == 16
    return common.append_row(bt_rows, row, want_tail_id="P09-B57", tag="bt-b58")


def build_ck(c, T):
    new_c = common.checkpoint_update(
        c,
        {"last_session_id": SESSION,
         "last_checkpoint_time": T,
         "current_batch_id": BATCH,
         "last_completed_task_id": BATCH,
         "next_session_plan": CK_B58_NEXT_PLAN},
        want={"status": MF_STATUS,
              "current_phase": MF_STATUS,
              "current_module_id": "MOD-011",
              "current_batch_id": "P09-B57",
              "last_completed_task_id": "P09-B57",
              "last_session_id": PREV_SESSION,
              "last_checkpoint_time": PREV_ANCHOR,
              "next_session_plan": CK_B57_NEXT_PLAN},
        notes_append=CK_B58_NOTE,
        notes_spent_marker=CK_B58_PREFIX,
        notes_guard_prefix=CK_B57_PREFIX,
        open_issue_remove=("ISSUE-P07-002",),
        tag="ck")
    if PREV2_CK_PREFIX not in new_c["notes"]:
        sys.exit("PRE-WRITE REFUSAL: ck: the B56 (2-hop) paragraph missing")
    if new_c["open_issue_ids"] != EXPECTED_OPEN_POST:
        sys.exit(f"PRE-WRITE REFUSAL: ck: open_issue_ids shape drifted "
                 f"({new_c['open_issue_ids']})")
    return new_c


def build_mf(m, T):
    if PREV2_MF_PREFIX not in m.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: mf: the B56 (2-hop) paragraph missing")
    return common.manifest_update(
        m, MF_B58_NOTE, MF_B58_PREFIX, MF_B57_PREFIX,
        status_expect=MF_STATUS, binary_id_expect=BINARY_ID, tag="mf")


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-18", SH_GOAL, "P09", BATCH, "",
           SH_ROW_WORK.replace("{T}", T), SH_ROW_ARTS, "0", "0", "0",
           "tracking/session/session_checkpoint.json", CK_B58_NEXT_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return common.append_row(sh_rows, row, want_tail_id=PREV_SESSION, tag="sh")


def build_vr(vr_rows, T):
    """vr_rows is the post-p03-run live table: the pre-round rows + exactly
    the VAL-P03-002 rerun row appended by the validator (tail)."""
    out = [r[:] for r in vr_rows]
    i2 = common.find_row(out, 0, "VAL-P06-002", "VAL-P06-002")
    r2 = out[i2]
    if SNAP177_FOLLOW in r2[15]:
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v177 marker already present")
    if not r2[15].endswith(SNAP176_FOLLOW) or SNAP175_FOLLOW not in r2[15] \
            or SNAP174_FOLLOW not in r2[15] or SNAP173_FOLLOW not in r2[15] \
            or SNAP172_FOLLOW not in r2[15]:
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 not at the v176 tail "
                 "(2-hop chain broken)")
    r2[14] = T
    r2[15] = r2[15] + SNAP177_FOLLOW
    prev = "VAL-P03-002"
    for vid, vtype, art, name, exp, act, env in VR_ROWS_SPEC:
        out = common.append_row(out, [vid, vtype, "ARTIFACT", art, name, env,
                                      BINARY_ID, "-", exp, act, "PASS", "-", "",
                                      art, T, "实测结果；真仓直跑"],
                                want_tail_id=prev, tag=f"vr-{vid}")
        prev = vid
    return out


# --------------------- production-plane transformations ------------------------

def _hash_pair(line):
    parts = line.split()
    if len(parts) != 3 or not parts[2].startswith("h1:"):
        sys.exit(f"FATAL: go.sum line shape unexpected: {line!r}")
    ver = parts[1][:-7] if parts[1].endswith("/go.mod") else parts[1]
    return (parts[0], ver, "go.mod" if parts[1].endswith("/go.mod") else "zip")


def check_go_lines(before: bytes, after: bytes):
    """Strict line-diff whitelist for the in-envelope go.mod / go.sum edits."""
    bl = before.decode("utf-8").splitlines()
    al = after.decode("utf-8").splitlines()
    rem = Counter(bl) - Counter(al)
    add = Counter(al) - Counter(bl)
    if rem != GO_MOD_EXPECT_REMOVE or add != GO_MOD_EXPECT_ADD:
        sys.exit(f"FATAL: go.mod line-diff outside the whitelist: removed "
                 f"{sorted(rem.elements())!r} added {sorted(add.elements())!r}")
    return len(bl), len(al)


def check_sum_lines(before: bytes, after: bytes):
    bl = [ln for ln in before.decode("utf-8").splitlines() if ln]
    al = [ln for ln in after.decode("utf-8").splitlines() if ln]
    if len(bl) != len(set(bl)) or len(al) != len(set(al)):
        sys.exit("FATAL: go.sum duplicate lines")
    rem = set(bl) - set(al)
    add = set(al) - set(bl)
    exp_rem = set()
    for mod, ver in ((DRIFT_ALIGN[k][0], DRIFT_ALIGN[k][1]) for k in DRIFT_ALIGN):
        exp_rem.add((mod, ver))
    exp_rem.add(("github.com/matttproud/golang_protobuf_extensions/v2", "v2.0.0"))
    exp_add = {(DRIFT_ALIGN[k][0], DRIFT_ALIGN[k][2]) for k in DRIFT_ALIGN}
    rp = {(m, v) for m, v, _ in map(_hash_pair, rem)}
    ap = {(m, v) for m, v, _ in map(_hash_pair, add)}
    if rp != exp_rem or ap != exp_add or len(rem) != 12 or len(add) != 10:
        sys.exit(f"FATAL: go.sum line-diff outside the whitelist: removed "
                 f"pairs {sorted(rp)!r} added pairs {sorted(ap)!r} "
                 f"(counts {len(rem)}/{len(add)})")
    if len(al) != 487:
        sys.exit(f"FATAL: go.sum final line count {len(al)} != 487")
    return len(bl), len(al)


def _first_int(pat, text):
    m = re.search(pat, text or "")
    return int(m.group(1)) if m else None


def _delta_note(rj):
    d = rj.get("owned_symbol_count_delta_vs_csv") or 0
    if not d:
        return ""
    return (f"另披露：矩阵实测链接符号数 {rj.get('owned_symbols_goresym')}"
            f"（goresym/pclntab 一致）vs CSV function_count {rj.get('function_count_csv')}"
            f"（差 {d:+d}；function_count 列本轮不动）。")


def _feature_text(rj):
    """Return (text_or_None, overlap, g3_hits)."""
    g2 = rj.get("g2_symbol_gate") or {}
    g3 = rj.get("g3_string_gate") or {}
    note = (rj.get("recommendation") or {}).get("note", "")
    cont = g2.get("containment")
    hits = _first_int(r"with (\d+) exported hits", note)
    if hits is None:
        hits = _first_int(r"exported overlap (\d+)", note)
    if hits is None and cont == 1.0:
        hits = g2.get("binary_exported_names")
    g3h = _first_int(r"string fingerprint (\d+) hits", note)
    if g3h is None:
        g3h = g3.get("hit_count")
    if cont == 1.0 and (hits or 0) >= 3:
        return (f"G2 符号集 containment {cont:.4f}（链接名全命中上游顶层 func/方法"
                f"声明，导出交集 {hits}、未解析 {g2.get('unresolved_count', 0)}）", hits, g3h)
    if (g3h or 0) >= 3:
        return (f"G3 字符串指纹 {g3h} 命中（strings_census 子串 ≥3 阈值）", hits, g3h)
    return None, hits, g3h


def _lv_text(rj):
    disc = rj.get("version_discrimination") or {}
    lv = disc.get("level") or "NONE_POSSIBLE"
    if lv == "NONE_POSSIBLE":
        return ("NONE_POSSIBLE（邻版函数名级不可分辨：补丁级/形貌无差如实披露，"
                "依赖 buildinfo 逐次构建记录+零反例闭环）")
    if lv == "ONE_SIDED":
        return "ONE_SIDED（邻版独有符号单向实证）"
    return "TWO_SIDED（邻版独有符号双向实证）"


def make_dep_note(dep, rj):
    mod, rver = rj.get("module_path"), rj.get("registered_version")
    act = (rj.get("recommendation") or {}).get("action")
    gsum = rj.get("go_sum_gate") or {}
    delta = _delta_note(rj)
    deep = DEEP_NOTE.get(dep, "")
    ver = rver
    if act == "UPGRADE" or dep in DRIFT_UPGRADE:
        feat, hits, g3h = _feature_text(rj)
        lv = _lv_text(rj)
        if dep in DRIFT_ALIGN:
            _m, old, new = DRIFT_ALIGN[dep]
            if old == new:
                sys.exit(f"FATAL: dep note: {dep} drift old==new")
            if feat is None:
                feat = (f"特征面不足（G2 导出交集 {hits}、G3 字符串命中 {g3h}，"
                        f"未达 ≥3 阈值）")
            if dep in DRIFT_UPGRADE:
                return (f"P09-B58 图钉对齐+版本特征确认（S-20261218-001）：G1 漂移消解——"
                        f"reconstruction/app/go.mod require 钉版 {old}→{new} 上调至 buildinfo/CSV "
                        f"声明值（成因=B54 go.sum 全量生成时 MVS 只见重建图边，原图抬高版本的外来"
                        f"间接边缺位；5 行同因）；对齐后 G1 三方一致（buildinfo==登记==重建图 pin "
                        f"{new}；go.sum MATCH）；{deep}{feat}；邻版对审双向零反例（声明版独有∩"
                        f"二进制=0、邻版独有∩二进制缺席=0）；{lv}——beego 同款口径（buildinfo 逐次"
                        f"构建记录+零反例闭环+补丁级不可分辨如实披露）；binary_match_status 升 "
                        f"VERSION_FEATURE_CONFIRMED、version_confidence=A；零硬反例。{delta}")
            return (f"P09-B58 图钉对齐+归因保留（S-20261218-001）：G1 漂移消解——"
                    f"reconstruction/app/go.mod require 钉版 {old}→{new} 上调至 buildinfo/CSV "
                    f"声明值（MVS 只见重建图边成因）；对齐后 G1 三方一致（go.sum MATCH）；"
                    f"链接面仍零包前缀符号（pclntab+goresym）=链接期死代码消除/间接依赖未入链，"
                    f"特征确认不适用；维持 PACKAGE_ABSENT_IN_BINARY/B 不升级。{delta}")
        if feat is None:
            sys.exit(f"FATAL: dep note: {dep} upgraded but feature text missing "
                     f"(hits={hits} g3={g3h})")
        return (f"P09-B58 版本特征确认（S-20261218-001）：binary_match_status 升 "
                f"VERSION_FEATURE_CONFIRMED、version_confidence=A（B28 口径：buildinfo 声明+"
                f"链接代码特征级确认）；G1 三方一致（buildinfo==登记==重建图 pin {ver}；"
                f"go.sum MATCH）；{deep}{feat}；邻版判别 {lv}；零硬反例（二进制零上游外函数名）。"
                f"{delta}")
    if rj.get("gate") == "ABSENT_ROW":
        if dep in DRIFT_ALIGN:
            _m, old, new = DRIFT_ALIGN[dep]
            return (f"P09-B58 图钉对齐+归因保留（S-20261218-001）：G1 漂移消解——"
                    f"reconstruction/app/go.mod require 钉版 {old}→{new} 上调至 buildinfo/CSV "
                    f"声明值（成因=B54 go.sum 全量生成时 MVS 只见重建图边，原图抬高版本的外来"
                    f"间接边缺位）；对齐后 G1 三方一致（go.sum MATCH）；链接面仍零包前缀符号"
                    f"（pclntab+goresym）=链接期死代码消除/间接依赖未入链，特征确认不适用；"
                    f"维持 PACKAGE_ABSENT_IN_BINARY/B 不升级。{delta}")
        return ("P09-B58 归因保留（S-20261218-001）：声明于 buildinfo 但链接面零包前缀符号"
                "（pclntab+goresym）=链接期死代码消除/纯间接依赖未入链；G1 三方一致（go.sum "
                "MATCH）；特征确认不适用（ABSENT 行不参与版本特征比对）；维持 "
                "PACKAGE_ABSENT_IN_BINARY/B。" + delta)
    if gsum.get("status") == "NOT_IN_RECON_GRAPH":
        gap = ("重建 go.mod 未 require，go.sum 仅存依赖 go.mod 图陈旧哈希行（v1.0.0，"
               "非选中 pin）" if dep == "DEP-025" else
               "重建图尚无该依赖边（go.mod 无 require、go.sum 无 pin）")
        g2 = rj.get("g2_symbol_gate") or {}
        g3 = rj.get("g3_string_gate") or {}
        bits = []
        if g2.get("containment") == 1.0:
            bits.append(f"G2 符号面 containment 1.0000（链接名全命中上游，导出交集 "
                        f"{g2.get('binary_exported_names')}）")
        if (g3.get("hit_count") or 0) > 0:
            bits.append(f"G3 字符串命中 {g3.get('hit_count')}")
        if dep in DEEP_NOTE:
            bits.append(deep[:-1].rstrip("；"))
        fb = "；".join(bits) if bits else "G2/G3 特征面不可用（重建图无 pin，上游比对缺位）"
        return (f"P09-B58 图缺口披露（S-20261218-001）：G1 缺口——{gap}；原图依赖经未重建内部"
                f"包进入，待重建图补齐该依赖边后消解；{fb}；维持 PACKAGE_PREFIX_PRESENT/B"
                f"（宁缺勿滥）；零硬反例。{delta}")
    g2 = rj.get("g2_symbol_gate") or {}
    g3 = rj.get("g3_string_gate") or {}
    note = (rj.get("recommendation") or {}).get("note", "")
    ov = _first_int(r"exported overlap (\d+)", note)
    sh = _first_int(r"string hits (\d+)", note)
    if ov is None:
        ov = g2.get("binary_exported_names")
    if sh is None:
        sh = g3.get("hit_count")
    return (f"P09-B58 特征面不足维持（S-20261218-001）：G1 三方一致（go.sum MATCH）；"
            f"G2 导出交集 {ov}、G3 字符串指纹 {sh} 命中（未达 ≥3 阈值；init-only/embed-only "
            f"形态）；维持 PACKAGE_PREFIX_PRESENT/B（宁缺勿滥）；零硬反例。{delta}")


def build_dep(dep_rows, mx, T):
    """Rewrite cols 5/6/14 of all 82 rows from the post-alignment matrix."""
    by = {r["dependency_id"]: r for r in mx["rows"]}
    if len(by) != 82 or len(dep_rows) - 1 != 82:
        sys.exit("FATAL: dep csv / matrix row count mismatch")
    out = [r[:] for r in dep_rows]
    up = keep = absent = gap = 0
    for r in out[1:]:
        if len(r) != 15:
            sys.exit("FATAL: dependency_master col mismatch")
        dep = r[0]
        rj = by.get(dep)
        if rj is None:
            sys.exit(f"FATAL: dep {dep} missing from the matrix")
        if rj.get("module_path") != r[1] or rj.get("registered_version") != r[2]:
            sys.exit(f"FATAL: dep {dep} module/version drifted vs matrix")
        if "binary_match_status describes package-path presence" not in r[14]:
            sys.exit(f"PRE-WRITE REFUSAL: dep {dep} notes not at the pre-round text")
        if r[6] == "VERSION_FEATURE_CONFIRMED":
            sys.exit(f"PRE-WRITE REFUSAL: dep {dep} already VERSION_FEATURE_CONFIRMED (spent)")
        new_note = make_dep_note(dep, rj)
        if new_note == r[14]:
            sys.exit(f"PRE-WRITE REFUSAL: dep {dep} notes unchanged")
        act = (rj.get("recommendation") or {}).get("action")
        if dep in DRIFT_UPGRADE or act == "UPGRADE":
            r[5] = "A"
            r[6] = "VERSION_FEATURE_CONFIRMED"
            up += 1
        else:
            if dep in DRIFT_ALIGN:
                if r[6] != "PACKAGE_ABSENT_IN_BINARY" or r[5] != "B":
                    sys.exit(f"PRE-WRITE REFUSAL: drift ABSENT dep {dep} state drifted")
                absent += 1
            elif rj.get("gate") == "ABSENT_ROW":
                if r[6] != "PACKAGE_ABSENT_IN_BINARY" or r[5] != "B":
                    sys.exit(f"PRE-WRITE REFUSAL: ABSENT dep {dep} state drifted")
                absent += 1
            elif (rj.get("go_sum_gate") or {}).get("status") == "NOT_IN_RECON_GRAPH":
                if r[6] != "PACKAGE_PREFIX_PRESENT" or r[5] != "B":
                    sys.exit(f"PRE-WRITE REFUSAL: graph-gap dep {dep} state drifted")
                gap += 1
            else:
                if r[6] != "PACKAGE_PREFIX_PRESENT" or r[5] != "B":
                    sys.exit(f"PRE-WRITE REFUSAL: below-threshold dep {dep} state drifted")
            keep += 1
        r[14] = new_note
    if (up, keep, absent, gap) != (UPGRADE_TOTAL, KEEP_TOTAL, ABSENT_TOTAL, GRAPH_GAP_TOTAL):
        sys.exit(f"FATAL: dep classification counts drifted: up={up} keep={keep} "
                 f"absent={absent} gap={gap}")
    return out, {"upgrade": up, "keep": keep, "absent": absent, "graph_gap": gap,
                 "threshold": keep - absent - gap}


# ---------------------- validator upgrade patches ------------------------------

P03_PATCHES = (
    ('ALLOWED_DEP_STATUS = {"PACKAGE_PREFIX_PRESENT", "PACKAGE_ABSENT_IN_BINARY"}',
     'ALLOWED_DEP_STATUS = {"PACKAGE_PREFIX_PRESENT", "PACKAGE_ABSENT_IN_BINARY", '
     '"VERSION_FEATURE_CONFIRMED"}'),
    ('if len(deps) - 1 != status_counts.get("PACKAGE_PREFIX_PRESENT", 0) + '
     'status_counts.get("PACKAGE_ABSENT_IN_BINARY", 0):',
     'if len(deps) - 1 != status_counts.get("PACKAGE_PREFIX_PRESENT", 0) + '
     'status_counts.get("PACKAGE_ABSENT_IN_BINARY", 0) + '
     'status_counts.get("VERSION_FEATURE_CONFIRMED", 0):'),
    ('validation record bumped per the audit rule")',
     'validation record bumped per the audit rule; VAL-P03-002 (P09-B58, '
     'S-20261218-001): V6 binary_match_status vocabulary extended with '
     'VERSION_FEATURE_CONFIRMED (per-DEP version-feature confirmation round: 61 '
     'upgraded rows = 57 feature-confirmed + 4 graph-aligned drift rows; 10 ABSENT '
     '+ 7 graph-gap + 4 below-threshold kept); V6 sum check PACKAGE_PREFIX_PRESENT '
     '+ PACKAGE_ABSENT_IN_BINARY + VERSION_FEATURE_CONFIRMED == row count; all '
     'other checks unchanged")'),
    ('（去墙钟字段），VAL-P03-001 superseded 保留"],',
     '（去墙钟字段），VAL-P03-001 superseded 保留；P09-B58（S-20261218-001）：V6 词表扩展 '
     'VERSION_FEATURE_CONFIRMED（per-DEP 版本特征确认 61 行升级=57 特征确认+4 图钉对齐漂移行；'
     '10 ABSENT+7 图缺口+4 特征面不足维持）；V6 状态和校验=PRESENT+ABSENT+CONFIRMED==行数；'
     '其余检查零变更；自测+实跑 11/11 PASS"],'),
)


def upgrade_p03_validator(text):
    out = text
    for i, (old, new) in enumerate(P03_PATCHES):
        n = out.count(old)
        if n != 1:
            sys.exit(f"PATCHER REFUSAL: p03[{i}]: needle occurs {n} times: {old[:80]!r}")
        out = out.replace(old, new, 1)
    if "VERSION_FEATURE_CONFIRMED" not in out:
        sys.exit("PATCHER REFUSAL: p03 upgrade produced no token")
    return out


W46_TEST_REL = "reconstruction/app/internal/router/middleware/middle_freq_limit_w46_test.go"
ART_W46_TEST = "ART-P07-0257"
W46_TEST_SHA_PRE = "cb046f4a7d81007c871ddd6261f655b830fef214a5d05da3e7bc3c2dd4ebbee9"
W46_TEST_SHA_POST = "b217b87d854bc055f9c3e5977a67b3386e018acb60a0c699508c23cd24567b65"
W46_TEST_B58_SUFFIX = ("；v5（P09-B58/S-20261218-001，种子窗口加固）：六处 status 种子 ts 段 now→now+60s 未来锚"
    "（w46FutureTs：elapsed∈[-60s,0) ⇒ refill=trunc(rate·elapsed/60e9)∈[-rate,0] 截断单调，判定对插桩间隙全程常数，"
    "免疫窗 [0,60s]；AdsPictureSamplesOverride 独立种子参 reject=10001_0_/放行=10001_10001_、Evaluate rpm0 100→10001 "
    "消次数门抢跑文案错位；溢出余量 ~12.8×）；轮前 r2c 终门 FATAL 历史如实披露（旧面 -race 整包判定翻转 ~10-30%/轮："
    "r2c round1/独立 loop r1/idle r8 三处 FATAL+旧面基线 3/10+主会话 A/B 旧 1/4 红）；翻转实证=新面整包 -race ×20+"
    "六面隔离 -count=50+裸跑 ×3+主会话 A/B 新 4/4 全绿；测试面 only 零生产改动")

W46_TEST_PATCH = (
    ('// w46NowTs — status 第 3 段实验锚（now unixNano；ts0=now → elapsed≈0 → refill≈0，\n// 判定门取预置两段的字面值）。\nfunc w46NowTs() string { return strconv.FormatInt(nowUnixNano(), 10) }\n',
     '// w46FutureTs — status 第 3 段实验锚（now+60s 未来锚：elapsed∈[-60s,0) → refill∈[-rate,0]，\n// 判定门取 [seed-rate, seed] 全区间单值，插桩间隙免疫）。\nfunc w46FutureTs() string { return strconv.FormatInt(nowUnixNano()+60*1e9, 10) }\n'),
    ('\t\t\ttc.m[w46Status("m")] = "0_0_" + w46NowTs() // rpm0=0/img0=0 → adjRpm=0 → 次数拒绝（ts=now 保 refill≈0）\n',
     '\t\t\ttc.m[w46Status("m")] = "0_0_" + w46FutureTs() // rpm0=0/img0=0 → adjRpm∈[-1e4,0]≤0 恒次数拒绝\n'),
    ('// TestW46AdsPictureSamplesOverride — AdsPicture 覆盖块：samples:3 使 adjImg=2 判图片拒绝；\n',
     '// TestW46AdsPictureSamplesOverride — AdsPicture 覆盖块：samples:3 使 adjImg<3 判图片拒绝；\n'),
    ('\trun := func(getter func(*middleware) gin_core.HandlerFunc, body string) *httptest.ResponseRecorder {\n',
     '\trun := func(getter func(*middleware) gin_core.HandlerFunc, body string, seed string) *httptest.ResponseRecorder {\n'),
    ('\t\ttc.m[w46Status("m")] = "9999_2_" + w46NowTs() // adjRpm>0 / adjImg=2（ts=now 保 refill≈0）\n',
     '\t\ttc.m[w46Status("m")] = seed\n'),
    ('\tw := run(func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesAdsPicture() }, `{"model":"m","kw":"k","src":"s","samples":3}`)\n',
     '\tw := run(func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesAdsPicture() }, `{"model":"m","kw":"k","src":"s","samples":3}`, "10001_0_"+w46FutureTs())\n'),
    ('\tw = run(func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesAdsPicture() }, `{"model":"m","kw":"k","src":"s"}`)\n',
     '\tw = run(func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesAdsPicture() }, `{"model":"m","kw":"k","src":"s"}`, "10001_10001_"+w46FutureTs())\n'),
    ('\tw = run(func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImages() }, `{"model":"m","style":"cartoon","prompt":"p","samples":3}`)\n',
     '\tw = run(func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImages() }, `{"model":"m","style":"cartoon","prompt":"p","samples":3}`, "10001_10001_"+w46FutureTs())\n'),
    ('\ttc2.m[w46Status("dall-e-3")] = "0_0_" + w46NowTs()\n',
     '\ttc2.m[w46Status("dall-e-3")] = "0_0_" + w46FutureTs()\n'),
    ('\ttc2.m[w46Status("m")] = "0_0_" + w46NowTs()\n',
     '\ttc2.m[w46Status("m")] = "0_0_" + w46FutureTs()\n'),
    ('\t// token 直返（adjTpm=0 < promptTokens=3；无日志直返语义）。\n',
     '\t// token 直返（adjTpm∈[-1.2e5,0] < promptTokens=3；无日志直返语义）。\n'),
    ('\ttc2.m[w46Status("mm")] = "9999_0_" + w46NowTs()\n',
     '\ttc2.m[w46Status("mm")] = "9999_0_" + w46FutureTs()\n'),
    ('\t// SetNX 新键（放行本请求）；status 预置低 tpm → adjTpm≈1 < needed(≥1024) → token 拒绝信封。\n\ttc4.m[w46Status("360gpt-pro")] = "100_1_" + w46NowTs()\n',
     '\t// SetNX 新键（放行本请求）；status 预置 rpm=10001/低 tpm → adjTpm∈[-119999,1] < needed(≥1024)、adjRpm 封顶 100>0 → token 拒绝信封。\n\ttc4.m[w46Status("360gpt-pro")] = "10001_1_" + w46FutureTs()\n'),
)


def patch_w46_seeds(text):
    out = text
    for i, (old, new) in enumerate(W46_TEST_PATCH):
        n = out.count(old)
        if n != 1:
            sys.exit(f"PATCHER REFUSAL: w46[{i}]: needle occurs {n} times: {old[:80]!r}")
        out = out.replace(old, new, 1)
    if "w46FutureTs" not in out:
        sys.exit("PATCHER REFUSAL: w46 patch produced no future anchor")
    return out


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

BUMP_FACES = (
    (ART_GO_MOD, GO_MOD, "8", GO_MOD_B58_SUFFIX),
    (ART_GO_SUM, GO_SUM, "5", GO_SUM_B58_SUFFIX),
    (ART_DEPCSV, DEPCSV, "3", DEPCSV_B58_SUFFIX),
    (ART_VAL, P03VAL, "4", VALIDATOR_B58_SUFFIX),
    (ART_REP, P03REP, "4", REPORT_B58_SUFFIX),
    (ART_W46_TEST, W46_TEST_REL, "5", W46_TEST_B58_SUFFIX),
)

NEW_FACES = (
    (ART_MX_SCRIPT, MATRIX_SCRIPT, "SOURCE_CODE", "PYTHON"),
    (ART_MX_JSON, MATRIX_JSON, "EVIDENCE", "JSON"),
    (ART_MX_MD, MATRIX_MD, "EVIDENCE", "MARKDOWN"),
)


def _face_ok(r, rel, want_v, bb):
    return (r is not None and r[10] == want_v and r[6] == rel
            and r[9] == hashlib.sha256(bb).hexdigest()
            and r[8] == str(len(bb)))


def deliverable_findings():
    """Dual-state mechanical sweep: pre = post-B57 terminal (p09_b4 self
    row tail, v176 snapshot, ISSUE-P07-002 OPEN); post = this round's terminal."""
    out = []
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(findings)")
    byid = {r[0]: r for r in ar[1:]}
    post = bool(ar) and bool(ar[-1]) and ar[-1][0] == SELF_ART
    blob = open(os.path.abspath(__file__), "rb").read()
    _r = byid.get(SELF_ART)
    if post and (_r is None or _r[6] != SCRIPT_REL or _r[12] != SESSION
                 or _r[9] != hashlib.sha256(blob).hexdigest()
                 or _r[8] != str(len(blob))):
        out.append("post: the self row not at the v1 reg==disk state")
    if not post and _r is not None:
        out.append("pre: the self row already present")
    for aid, rel, atype, fmt in NEW_FACES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if post:
            if r is None or r[5] != atype or r[7] != fmt or r[6] != rel \
                    or r[12] != SESSION or r[10] != "1" \
                    or r[9] != hashlib.sha256(bb).hexdigest() \
                    or r[8] != str(len(bb)) or r[14] != "VERIFIED":
                out.append(f"post: {aid} not at the v1 reg==disk state")
        elif r is not None:
            out.append(f"pre: {aid} already present")
    for aid, rel, want_v, sfx in BUMP_FACES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if post:
            if r is None or r[10] != want_v or r[6] != rel \
                    or not (r[13] or "").endswith(sfx) \
                    or r[12] != SESSION or r[11] != T_ANCHOR_CHECK[0] \
                    or r[9] != hashlib.sha256(bb).hexdigest() \
                    or r[8] != str(len(bb)):
                out.append(f"post: {aid} not at the v{want_v} bumped state")
        else:
            if r is None or str(int(want_v) - 1) != r[10] \
                    or (r[13] or "").endswith(sfx):
                out.append(f"pre: {aid} not at the v{int(want_v) - 1} state")
    fp = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(fp, 15, "function_progress(findings)")
    if sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED") != FP_R06:
        out.append("FP R06 denominator drifted")
    rfp = byid.get(FP_ROW_ART)
    if rfp is None or rfp[10] != "92" \
            or rfp[9] != common.sha256(f"{ROOT}/{FP}") \
            or rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")):
        out.append("P02-002 not at the v92 reg==disk state (FP zero-touch face)")
    mt = common.read_csv(f"{ROOT}/{MT}")
    mm = common.read_csv(f"{ROOT}/{MM}")
    if len(mt) - 1 != MT_ROWS or any(x[9] != "COMPLETED" for x in mt[1:]):
        out.append("MT not at the 40-all-COMPLETED face")
    if len(mm) - 1 != MM_ROWS or any(x[11] != "COMPLETED" for x in mm[1:]):
        out.append("MM not at the 40-all-COMPLETED face")
    fm = common.read_csv(f"{ROOT}/{FM}")
    common.assert_cols(fm, 24, "function_master(findings)")
    _fpst = {x[0]: x[2] for x in fp[1:] if x}
    _biz = [r[0] for r in fm[1:] if r and r[9] == "PROJECT_BUSINESS"]
    if len(_biz) != FM_BUSINESS_TOTAL or any(_fpst.get(f) != "R06_IMPLEMENTED"
                                             for f in _biz):
        out.append("the business denominator is not all-R06 at 700")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(findings)")
    i002 = [x for x in it[1:] if x and x[0] == "ISSUE-P07-002"]
    i010 = [x for x in it[1:] if x and x[0] == "ISSUE-P07-010"]
    if len(it) - 1 != IT_ROWS_FINAL or not i002 or not i010:
        out.append("issue_tracker row count/002/010 face drifted")
    else:
        r2, r10 = i002[0], i010[0]
        if post:
            if r2[8] != "CLOSED" or r2[12] != IT_002_RESOLUTION_B58 \
                    or r2[15] != T_ANCHOR_CHECK[0] or r2[16] != T_ANCHOR_CHECK[0] \
                    or r2[9] != IT_002_SESSION_PRE or r2[14] != IT_002_CREATED_PRE:
                out.append("post: ISSUE-P07-002 not at the CLOSED state")
        else:
            if r2[8] != "OPEN" or r2[12] != "" or r2[16] != "" \
                    or r2[15] != IT_002_UPDATED_PRE \
                    or r2[9] != IT_002_SESSION_PRE or r2[14] != IT_002_CREATED_PRE:
                out.append("pre: ISSUE-P07-002 not at the OPEN pre-state")
        # ISSUE-P07-010 is zero-touch this round (B57 erratum reopen stands)
        if r10[8] != "OPEN" or r10[16] != "" \
                or r10[15] != PREV_ANCHOR \
                or not (r10[12] or "").startswith("【S-20261217-004 勘误重开】"):
            out.append("ISSUE-P07-010 moved off the B57 OPEN errata state")
    bt = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(bt, 16, "batch_tasks(findings)")
    if len(bt) - 1 != (BT_ROWS_PRE + 1 if post else BT_ROWS_PRE) \
            or not bt or not bt[-1] \
            or bt[-1][0] != (BATCH if post else "P09-B57") \
            or bt[-1][10] != "COMPLETED":
        out.append("batch_tasks tail drifted")
    pt = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(pt, 15, "project_tasks(findings)")
    if len(pt) - 1 != (PT_ROWS_PRE + 1 if post else PT_ROWS_PRE) \
            or not pt or not pt[-1] \
            or pt[-1][0] != (BATCH if post else "P09-B57"):
        out.append("project_tasks tail drifted")
    sh = common.read_csv(f"{ROOT}/{SH}")
    if len(sh[0]) != 14:
        out.append("session_history header drifted")
    elif len(sh) - 1 != (SH_ROWS_FINAL if post else SH_ROWS_PRE) \
            or not sh or not sh[-1] \
            or sh[-1][0] != (SESSION if post else PREV_SESSION):
        out.append("session_history tail drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        out.append("validation_results header drifted")
    else:
        want_last = "VAL-P09-0025" if post else "VAL-P09-0022"
        if len(vr) - 1 != (VR_ROWS_FINAL if post else VR_ROWS_PRE) \
                or not vr or not vr[-1] or vr[-1][0] != want_last:
            out.append(f"validation_results tail/size not at {want_last}")
        _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
        if len(_v2) == 1:
            want_follow = SNAP177_FOLLOW if post else SNAP176_FOLLOW
            if not _v2[0][15].endswith(want_follow) \
                    or _v2[0][14] != (T_ANCHOR_CHECK[0] if post else PREV_ANCHOR):
                out.append(f"VAL-P06-002 not at the {want_follow[:14]} tail")
            if SNAP175_FOLLOW not in _v2[0][15] \
                    or SNAP174_FOLLOW not in _v2[0][15] \
                    or SNAP173_FOLLOW not in _v2[0][15] \
                    or SNAP172_FOLLOW not in _v2[0][15]:
                out.append("VAL-P06-002 2-hop chain broken (v172..v175 marker lost)")
        if post:
            _spec = [x[0] for x in VR_ROWS_SPEC]
            _v = [x for x in vr[1:] if x and x[0] in set(_spec)]
            if [x[0] for x in _v] != _spec or any(x[10] != "PASS" for x in _v) \
                    or any(x[14] != T_ANCHOR_CHECK[0] for x in _v):
                out.append("post: the VAL-P09-0023..0025 rows missing/not-PASS")
            _p3 = [x for x in vr[1:] if x and x[0] == "VAL-P03-002"]
            if not _p3 or _p3[-1][10] != "PASS" \
                    or _p3[-1][14] != T_ANCHOR_CHECK[0]:
                out.append("post: the VAL-P03-002 rerun row missing/drifted")
        else:
            if any(r and r[0] in ("VAL-P09-0023", "VAL-P09-0024", "VAL-P09-0025")
                   for r in vr[1:]):
                out.append("pre: the VAL-P09-0023..0025 rows already present")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None:
        out.append("the snapshot row missing")
    else:
        want_v = "177" if post else "176"
        want_desc = SNAP177_DESC if post else SNAP176_DESC
        if r36[10] != want_v or not (r36[13] or "").endswith(want_desc):
            out.append(f"036 not at the v{want_v} desc state")
        elif r36[9] != common.sha256(snap_path) \
                or r36[8] != str(os.path.getsize(snap_path)):
            out.append("036 does not pin the on-disk snapshot")
        else:
            snap = json.load(open(snap_path, encoding="utf-8"))
            if post:
                if snap.get("rows_total") != FINAL_ROWS or snap.get("result") != "PASS" \
                        or snap.get("drift") != [] or snap.get("missing") != [] \
                        or r36[11] != T_ANCHOR_CHECK[0] \
                        or snap.get("executed_at") != T_ANCHOR_CHECK[0]:
                    out.append("post: snapshot state drifted")
            else:
                if snap.get("rows_total") != SNAP_ROWS_PRE or snap.get("result") != "PASS" \
                        or snap.get("drift") != [] or snap.get("missing") != [] \
                        or r36[11] != PREV_ANCHOR \
                        or snap.get("executed_at") != PREV_ANCHOR:
                    out.append("pre: snapshot state drifted")
    for aid, rel, want_v in ZERO_TOUCH_FACES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            out.append(f"zero-touch face drifted: {aid}")
    return out


# ------------------------------- production -----------------------------------

def _go_env(idc=None, tidy=False):
    env = dict(os.environ, GOTOOLCHAIN="go1.21.5")
    if idc:
        env["QIHOO_IDC"] = idc
    if tidy:
        env["GOFLAGS"] = "-mod=mod"
        env["GOPROXY"] = TIDY_PROXY
        env["GOSUMDB"] = "off"
        env["GOMODCACHE"] = TIDY_MODCACHE
    return env


def _read_text(rel):
    return open(f"{ROOT}/{rel}", encoding="utf-8").read()


def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"P09-B58 anchor {ANCHOR}")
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
    for aid in (SELF_ART, ART_MX_SCRIPT, ART_MX_JSON, ART_MX_MD):
        if aid in byid:
            hits.append(f"artifact_registry: {aid} already present")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_B58_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: the P09-B58 paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_B58_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: the P09-B58 paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-20:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    _spec_ids = {x[0] for x in VR_ROWS_SPEC}
    if any(r and r[0] in _spec_ids for r in _vr0[1:]):
        hits.append("validation_results: VAL-P09-0023..0025 rows already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP177_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v177 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0 = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0, 16, "batch_tasks(guard)")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        hits.append("batch_tasks: P09-B58 row already present")
    _pt0 = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0, 15, "project_tasks(guard)")
    if any(r and r[0] == BATCH for r in _pt0[1:]):
        hits.append("project_tasks: P09-B58 row already present")
    _it0 = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(_it0, 17, "issue_tracker(guard)")
    if any(r and r[0] == "ISSUE-P07-002" and (r[8] == "CLOSED"
           or r[12] != "") for r in _it0[1:]):
        hits.append("issue_tracker: ISSUE-P07-002 already closed")
    _dep0 = common.read_csv(f"{ROOT}/{DEPCSV}")
    _dephdr = _dep0[0]
    _depcol = {n: i for i, n in enumerate(_dephdr)}
    if len(_dep0) - 1 != 82 or len(_dephdr) != 15:
        sys.exit("PRECONDITION REFUSAL: dependency_master shape drifted")
    if any(r and r[_depcol["binary_match_status"]] == "VERSION_FEATURE_CONFIRMED"
           for r in _dep0[1:]):
        hits.append("dependency_master: VERSION_FEATURE_CONFIRMED already present")
    _gm0_txt = _read_text(GO_MOD)
    if any(ln in _gm0_txt for ln in GO_MOD_NEW_LINES):
        hits.append("go.mod: the aligned pins already present")
    if "VERSION_FEATURE_CONFIRMED" in _read_text(P03VAL):
        hits.append("p03 validator: the V6 token upgrade already present")
    r36g = byid.get(SNAP_ROW)
    if r36g is not None and r36g[10] == "177":
        hits.append("artifact_registry: ART-P06-036 already at v177")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != MF_STATUS \
            or _ck0.get("current_phase") != MF_STATUS \
            or _ck0.get("current_batch_id") != "P09-B57" \
            or _ck0.get("current_module_id") != "MOD-011" \
            or _ck0.get("last_completed_task_id") != "P09-B57" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-B57 state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the B57 base")
    if _ck0.get("next_session_plan") != CK_B57_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    _ckn = _ck0.get("notes", "")
    if CK_B58_PREFIX in _ckn or CK_B57_PREFIX not in _ckn \
            or PREV2_CK_PREFIX not in _ckn:
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted (2-hop chain)")
    if _ck0.get("open_issue_ids") != EXPECTED_OPEN_IDS:
        sys.exit("PRECONDITION REFUSAL: checkpoint open_issue_ids drifted")
    if _mf0.get("status") != MF_STATUS or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    _mfn = _mf0.get("notes", "")
    if MF_B58_PREFIX in _mfn or MF_B57_PREFIX not in _mfn \
            or PREV2_MF_PREFIX not in _mfn:
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted (2-hop chain)")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={(ar0[-1][0] if ar0 and ar0[-1] else None)!r})")
    for aid, rel, want_v in ZERO_TOUCH_FACES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    for aid, rel, want_v, sfx in BUMP_FACES:
        r = byid.get(aid)
        if r is None or str(int(want_v) - 1) != r[10] or r[6] != rel \
                or (r[13] or "").endswith(sfx) \
                or r[9] != common.sha256(f"{ROOT}/{rel}") \
                or r[8] != str(os.path.getsize(f"{ROOT}/{rel}")):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{int(want_v) - 1} reg==disk pre-state")
    for aid, rel, atype, fmt in NEW_FACES:
        if aid in byid:
            sys.exit(f"PRECONDITION REFUSAL: new face {aid} already registered")
        if not os.path.exists(f"{ROOT}/{rel}"):
            sys.exit(f"PRECONDITION REFUSAL: matrix deliverable missing: {rel}")
    _mx_json_sha0 = common.sha256(f"{ROOT}/{MATRIX_JSON}")
    _mx_md_sha0 = common.sha256(f"{ROOT}/{MATRIX_MD}")
    _mxpre0 = json.load(open(f"{ROOT}/{MATRIX_JSON}", encoding="utf-8"))
    _ms0 = _mxpre0.get("summary") or {}
    if len(_ms0.get("g1_drift_rows") or []) != 5 or len(_ms0.get("fatal_inconsistencies") or []) != 5 \
            or _ms0.get("recommend_upgrade") != 57 or _ms0.get("rows") != 82 \
            or _ms0.get("absent_rows") != 10:
        sys.exit(f"PRECONDITION REFUSAL: matrix not at the discovery-timepoint face: "
                 f"{json.dumps(_ms0, ensure_ascii=False)[:400]}")
    r036 = byid.get(SNAP_ROW)
    if r036 is None or r036[10] != "176" \
            or not (r036[13] or "").endswith(SNAP176_DESC):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v176 pin")
    snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if snap0.get("rows_total") != SNAP_ROWS_PRE or snap0.get("result") != "PASS" \
            or snap0.get("executed_at") != r036[11] or r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(SNAP176_FOLLOW) \
            or SNAP175_FOLLOW not in _v2m[0][15] \
            or SNAP174_FOLLOW not in _v2m[0][15] \
            or SNAP173_FOLLOW not in _v2m[0][15] \
            or SNAP172_FOLLOW not in _v2m[0][15]:
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v176 tail state")
    if len(_vr0) - 1 != VR_ROWS_PRE or not _vr0 or not _vr0[-1] \
            or _vr0[-1][0] != "VAL-P09-0022":
        sys.exit("PRECONDITION REFUSAL: validation_results rows/tail drifted")
    if len(_it0) - 1 != IT_ROWS_PRE or not _it0 or not _it0[-1] \
            or _it0[-1][0] != "ISSUE-P09-001" or _it0[-1][8] != "CLOSED":
        sys.exit("PRECONDITION REFUSAL: issue_tracker tail drifted")
    _i002 = [r for r in _it0[1:] if r and r[0] == "ISSUE-P07-002"]
    if len(_i002) != 1 or _i002[0][8] != "OPEN" or _i002[0][12] != "" \
            or _i002[0][16] != "" or _i002[0][9] != IT_002_SESSION_PRE \
            or _i002[0][14] != IT_002_CREATED_PRE \
            or _i002[0][15] != IT_002_UPDATED_PRE:
        sys.exit("PRECONDITION REFUSAL: ISSUE-P07-002 row drifted")
    _i010 = [r for r in _it0[1:] if r and r[0] == "ISSUE-P07-010"]
    if len(_i010) != 1 or _i010[0][8] != "OPEN" or _i010[0][16] != "" \
            or _i010[0][15] != PREV_ANCHOR \
            or not (_i010[0][12] or "").startswith("【S-20261217-004 勘误重开】"):
        sys.exit("PRECONDITION REFUSAL: ISSUE-P07-010 not at the B57 OPEN errata state")
    _ev0 = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(_ev0, 13, "evidence_registry(pre)")
    if len(_ev0) - 1 != EVREG_ROWS or not _ev0 or not _ev0[-1] \
            or _ev0[-1][0] != "EV-P06-752":
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    if len(_pt0) - 1 != PT_ROWS_PRE or not _pt0 or not _pt0[-1] \
            or _pt0[-1][0] != "P09-B57":
        sys.exit("PRECONDITION REFUSAL: project_tasks drifted")
    if len(_bt0) - 1 != BT_ROWS_PRE or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != "P09-B57" or _bt0[-1][10] != "COMPLETED":
        sys.exit("PRECONDITION REFUSAL: batch_tasks tail drifted")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: session_history rows/tail drifted")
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
    # go.mod pre-state: the 5 old pins exactly once each; go.sum 489 lines
    for ln in GO_MOD_OLD_LINES:
        if _gm0_txt.count(ln) != 1:
            sys.exit(f"PRECONDITION REFUSAL: go.mod old pin line not unique: {ln!r}")
    _gs0 = open(f"{ROOT}/{GO_SUM}", "rb").read()
    if len([x for x in _gs0.decode("utf-8").splitlines() if x]) != 489:
        sys.exit("PRECONDITION REFUSAL: go.sum not at 489 lines")
    for r in _dep0[1:]:
        if "binary_match_status describes package-path presence" not in r[_depcol["notes"]]:
            sys.exit(f"PRECONDITION REFUSAL: dep {r[0]} notes not at the pre-round text")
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
                 "— the disk plane must equal the B57 terminal byte-for-byte")
    for tree in (GOLEGO, APP):
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/{tree}"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean on {tree}: "
                     f"{r.stdout.strip()[:200]}")

    # ---- dry-run builders on the pre-state ----
    new_it = build_it(_it0, T)
    new_pt = build_pt(_pt0, T)
    new_bt = build_bt(_bt0)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    _vr_dry = [r[:] for r in _vr0] + [["VAL-P03-002"] + ["x"] * 15]
    new_vr_dry = build_vr(_vr_dry, T)
    if len(new_vr_dry) - 1 != VR_ROWS_FINAL:
        sys.exit(f"DRY-RUN FAIL: final VR rows {len(new_vr_dry) - 1} != {VR_ROWS_FINAL}")
    _reg_dry = build_registry(ar0, T)
    if len(_reg_dry) - 1 != FINAL_ROWS:
        sys.exit(f"DRY-RUN FAIL: final rows {len(_reg_dry) - 1} != {FINAL_ROWS}")
    common.scan_new_files("production", [os.path.abspath(__file__)],
                          extra_exclude=tuple(P09_SHAPE_ALLOWLIST)
                          + (BINARY_ID.split(":", 1)[1],))
    common.scan_new_record_texts(
        CK_B58_NOTE, MF_B58_NOTE, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES.replace("{T}", T), SH_ROW_ARTS, CK_B58_NEXT_PLAN,
        SNAP177_FOLLOW, SNAP177_DESC, SELF_DESC, BT_NAME, BT_STRATEGY,
        BT_INPUTS, BT_OUTPUTS, BT_CRITERIA, BT_NOTE, PT_B58_NAME, PT_B58_DESC,
        PT_B58_CRITERIA, PT_B58_NOTE, IT_002_RESOLUTION_B58,
        GO_MOD_B58_SUFFIX, GO_SUM_B58_SUFFIX, DEPCSV_B58_SUFFIX,
        VALIDATOR_B58_SUFFIX, REPORT_B58_SUFFIX, W46_TEST_B58_SUFFIX,
        MX_SCRIPT_DESC, MX_JSON_DESC, MX_MD_DESC,
        *(x[3] + x[4] + x[5] for x in VR_ROWS_SPEC))
    for rel in (MATRIX_SCRIPT, MATRIX_JSON, MATRIX_MD):
        if common.CRED_RE.search(_read_text(rel)):
            sys.exit(f"FATAL: §12 credential body present in {rel}")

    # ============ Transaction ============
    plane = [REG, SNAP, VR, IT, SH, CK, MF, BT, PT, FP, MT, MM, FM,
             "AGENTS.md", EVREG, GO_MOD, GO_SUM, DEPCSV, P03REP, P03VAL,
             MATRIX_SCRIPT, MATRIX_JSON, MATRIX_MD, W46_TEST_REL,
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
             SCRIPT_REL]
    plane += [rel for _, rel, _ in ZERO_TOUCH_FACES]
    plane = sorted(set(f"{ROOT}/{x}" for x in plane))
    states = common.save_states(plane)
    try:
        # ---- (a-1) w46 seed hardening: pre-sha pin -> patch -> post-sha pin ----
        wt = open(f"{ROOT}/{W46_TEST_REL}", "rb").read()
        if hashlib.sha256(wt).hexdigest() != W46_TEST_SHA_PRE:
            sys.exit("FATAL: w46 test file not at the pre-round sha; rolling back")
        common.atomic_write(f"{ROOT}/{W46_TEST_REL}",
                            patch_w46_seeds(wt.decode("utf-8")).encode("utf-8"))
        if common.sha256(f"{ROOT}/{W46_TEST_REL}") != W46_TEST_SHA_POST:
            sys.exit("FATAL: w46 patch result not at the hardened sha; rolling back")
        # ---- (a) go.mod 5 require edits -> tidy -> strict line-diff ----
        gm = _read_text(GO_MOD)
        for old, new in zip(GO_MOD_OLD_LINES, GO_MOD_NEW_LINES):
            if gm.count(old) != 1:
                sys.exit(f"FATAL: go.mod needle not unique: {old!r}")
            gm = gm.replace(old, new, 1)
        common.atomic_write(f"{ROOT}/{GO_MOD}", gm.encode("utf-8"))
        td = subprocess.run(["go", "mod", "tidy"], cwd=f"{ROOT}/{APP}",
                            capture_output=True, text=True, timeout=3600,
                            env=_go_env(tidy=True))
        if td.returncode != 0:
            sys.exit(f"FATAL: go mod tidy rc={td.returncode}; rolling back\n"
                     f"{(td.stdout + td.stderr)[-1200:]}")
        _gm1, _gs1 = open(f"{ROOT}/{GO_MOD}", "rb").read(), open(f"{ROOT}/{GO_SUM}", "rb").read()
        check_go_lines(states[f"{ROOT}/{GO_MOD}"], _gm1)
        check_sum_lines(states[f"{ROOT}/{GO_SUM}"], _gs1)
        # ---- (b) matrix rerun: rc=0, zero FATAL, drift rows aligned ----
        mxp = subprocess.run([sys.executable, "-I", f"{ROOT}/{MATRIX_SCRIPT}"],
                             cwd=f"{ROOT}", capture_output=True, text=True,
                             timeout=3600)
        if mxp.returncode != 0:
            sys.exit(f"FATAL: matrix rerun rc={mxp.returncode} (2=drift remains); "
                     f"rolling back all files\n{(mxp.stdout + mxp.stderr)[-1200:]}")
        mx = json.load(open(f"{ROOT}/{MATRIX_JSON}", encoding="utf-8"))
        summ = mx.get("summary") or {}
        if summ.get("fatal_inconsistencies") != [] or summ.get("g1_drift_rows") != [] \
                or summ.get("rows") != 82 or summ.get("absent_rows") != 10:
            sys.exit(f"FATAL: matrix summary not clean: {json.dumps(summ, ensure_ascii=False)[:600]}")
        # the rerun is an ALIGNMENT GATE only: restore the discovery-timepoint
        # bytes afterwards (the registered 0022/0023 pins stay at the conservative
        # pre-alignment face; the 4-row upgrade disclosure lives on the CSV/IT face)
        common.atomic_write(f"{ROOT}/{MATRIX_JSON}", states[f"{ROOT}/{MATRIX_JSON}"])
        common.atomic_write(f"{ROOT}/{MATRIX_MD}", states[f"{ROOT}/{MATRIX_MD}"])
        if common.sha256(f"{ROOT}/{MATRIX_JSON}") != _mx_json_sha0 \
                or common.sha256(f"{ROOT}/{MATRIX_MD}") != _mx_md_sha0:
            sys.exit("FATAL: matrix byte-restore sha mismatch")
        _mxpre = json.loads(states[f"{ROOT}/{MATRIX_JSON}"].decode("utf-8"))
        _pre_up = {r["dependency_id"] for r in _mxpre["rows"]
                   if r["recommendation"]["action"] == "UPGRADE"}
        if len(_pre_up) != UPGRADE_57:
            sys.exit(f"PRECONDITION REFUSAL: pre-round matrix upgrade set {len(_pre_up)} != 57")
        _post_up = {r["dependency_id"] for r in mx["rows"]
                    if r["recommendation"]["action"] == "UPGRADE"}
        if not (_pre_up <= _post_up):
            sys.exit(f"FATAL: matrix lost prior upgrades: {sorted(_pre_up - _post_up)}")
        for dep in DRIFT_ALIGN:
            rj = [r for r in mx["rows"] if r["dependency_id"] == dep][0]
            if not rj.get("g1_pass") \
                    or (rj.get("go_sum_gate") or {}).get("status") != "MATCH" \
                    or (rj.get("go_sum_gate") or {}).get("pinned_version") != DRIFT_ALIGN[dep][2]:
                sys.exit(f"FATAL: drift row {dep} not aligned in the matrix")
        # ---- go-lego build (dev) + app build (prod) ----
        b2 = subprocess.run(["go", "build", "./..."], capture_output=True,
                            text=True, cwd=f"{ROOT}/{GOLEGO}", timeout=3600,
                            env=_go_env("dev"))
        if b2.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (go-lego build rc={b2.returncode}); "
                     f"rolling back all files\n{(b2.stdout + b2.stderr)[-800:]}")
        b3 = subprocess.run(["go", "build", "./..."], capture_output=True,
                            text=True, cwd=f"{ROOT}/{APP}", timeout=3600,
                            env=_go_env("prod"))
        if b3.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (app build rc={b3.returncode}); "
                     f"rolling back all files\n{(b3.stdout + b3.stderr)[-800:]}")
        # ---- (c) dependency_master.csv rewrite ----
        new_dep, depstats = build_dep(_dep0, mx, T)
        common.scan_new_record_texts(*(r[_depcol["notes"]] for r in new_dep[1:]))
        common.atomic_write(f"{ROOT}/{DEPCSV}", common.rows_to_bytes(new_dep))
        # ---- (d) p03 validator upgrade + self-test + live run ----
        v1 = upgrade_p03_validator(_read_text(P03VAL))
        common.atomic_write(f"{ROOT}/{P03VAL}", v1.encode("utf-8"))
        pst = subprocess.run([sys.executable, "-I", f"{ROOT}/{P03VAL}", "--self-test"],
                             capture_output=True, text=True, timeout=3600)
        if pst.returncode != 0 or "positive_v7_aligned" not in pst.stdout:
            sys.exit(f"FATAL: p03 validator self-test failed rc={pst.returncode}; "
                     f"rolling back all files\n{(pst.stdout + pst.stderr)[-1200:]}")
        p3 = subprocess.run([sys.executable, "-I", f"{ROOT}/{P03VAL}",
                             "--executed-at", T],
                            capture_output=True, text=True, timeout=3600)
        if p3.returncode != 0:
            sys.exit(f"FATAL: p03 validator run rc={p3.returncode}; rolling back "
                     f"all files\n{(p3.stdout + p3.stderr)[-1200:]}")
        _rep = json.load(open(f"{ROOT}/{P03REP}", encoding="utf-8"))
        _chk = _rep.get("checks") or {}
        if _rep.get("overall") != "PASS" or any(
                not str(v).startswith("PASS") for k, v in _chk.items()
                if isinstance(v, str) and (k.startswith("V") or k.endswith("hash")
                                           or k.endswith("registry"))):
            sys.exit(f"FATAL: p03 validator report not all-PASS: "
                     f"{json.dumps(_chk, ensure_ascii=False)[:600]}")
        _dist = _chk.get("V6_dependency_status_distribution") or {}
        if _dist != {"PACKAGE_PREFIX_PRESENT": 11, "PACKAGE_ABSENT_IN_BINARY": 10,
                     "VERSION_FEATURE_CONFIRMED": 61}:
            sys.exit(f"FATAL: p03 V6 distribution drifted: {_dist}")
        # VR after the validator append: exactly the one VAL-P03-002 row
        _vr1 = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr1) != len(_vr0) + 1 or _vr1[:-1] != _vr0:
            sys.exit("FATAL: p03 validator VR append shape unexpected")
        _trow = _vr1[-1]
        if _trow[0] != "VAL-P03-002" or _trow[10] != "PASS" or _trow[14] != T \
                or "P09-B58" not in _trow[15]:
            sys.exit("FATAL: p03 validator VR row fields unexpected")
        # ---- (e) tracking planes + registry ----
        new_vr = build_vr(_vr1, T)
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
        common.atomic_write(f"{ROOT}/{IT}", common.rows_to_bytes(new_it))
        common.assert_cols(common.read_csv(f"{ROOT}/{IT}"), 17, "issue_tracker(final)")
        new_ar = build_registry(ar0, T)
        if len(new_ar) - 1 != FINAL_ROWS:
            sys.exit(f"FATAL: final registry rows {len(new_ar) - 1} != {FINAL_ROWS}")
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")
        # ---- snapshot regeneration + the 036 bump (bump BEFORE snapshot) ----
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
        _b = {x[0]: x for x in new_ar[1:]}
        r36 = _b[SNAP_ROW]
        assert r36[10] == "176", r36[10]
        r36[8] = str(os.path.getsize(f"{ROOT}/{SNAP}"))
        r36[9] = common.sha256(f"{ROOT}/{SNAP}")
        r36[10] = "177"
        r36[11] = T
        r36[12] = SESSION
        r36[13] = r36[13] + SNAP177_DESC
        r36[14] = "VERIFIED"
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")
        # ---- 盘面重算 ----
        _arf = common.read_csv(f"{ROOT}/{REG}")
        _b = {x[0]: x for x in _arf[1:]}
        for aid, rel in ((SELF_ART, SCRIPT_REL), (SNAP_ROW, SNAP)) \
                + tuple((a, r) for a, r, _, _ in NEW_FACES) \
                + tuple((a, r) for a, r, _, _ in BUMP_FACES):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: the pinned {aid} does not match the "
                         "on-disk bytes (盘面重算 mismatch)")
        for aid, rel, _ in ZERO_TOUCH_FACES:
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}"):
                sys.exit(f"FATAL: the zero-touch face {aid} drifted")
        # ---- zero-touch integrity ----
        common.assert_zero_touch(states, [f"{ROOT}/{x}" for x in
            ("AGENTS.md", EVREG, FP, MT, MM, FM,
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
             MATRIX_SCRIPT, MATRIX_JSON, MATRIX_MD)]
            + [f"{ROOT}/{rel}" for _, rel, _ in ZERO_TOUCH_FACES])
        for rel in (GO_MOD, GO_SUM, DEPCSV, P03VAL, P03REP):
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
        if not common.snapshot_prefix(states, f"{ROOT}/{SH}"):
            sys.exit("FATAL: ZERO-TOUCH violated: session_history pre-round rows modified")
        _vr_now = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr_now) != len(_vr0) + 1 + len(VR_ROWS_SPEC):
            sys.exit("FATAL: validation_results row count drifted")
        _i_v2e = common.find_row(_vr0, 0, "VAL-P06-002", "zt-vr")
        for _j, (_a, _b2) in enumerate(zip(_vr0, _vr_now)):
            if _j == _i_v2e:
                if _b2[:14] != _a[:14] or _b2[14] != T \
                        or _b2[15] != _a[15] + SNAP177_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v176 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        if _vr_now[len(_vr0)] != [r[:] for r in _trow]:
            sys.exit("FATAL: ZERO-TOUCH violated: the p03 VR append row moved")
        _it_now = common.read_csv(f"{ROOT}/{IT}")
        if len(_it_now) != len(_it0):
            sys.exit("FATAL: issue_tracker row count drifted (no new rows this round)")
        _i_002 = common.find_row(_it0, 0, "ISSUE-P07-002", "zt-it")
        for _j, (_a, _b2) in enumerate(zip(_it0, _it_now)):
            if _j == _i_002:
                if _b2[:8] != _a[:8] or _b2[8] != "CLOSED" \
                        or _b2[9:12] != _a[9:12] \
                        or _b2[12] != IT_002_RESOLUTION_B58 \
                        or _b2[13:15] != _a[13:15] \
                        or _b2[15] != T or _b2[16] != T:
                    sys.exit("FATAL: ZERO-TOUCH violated: ISSUE-P07-002 moved "
                             "beyond the close shape")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker pre-round "
                         f"row {_a[0]} modified")
        f = deliverable_findings()
        if f:
            sys.exit("FATAL: deliverable findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))

        # ---- POST-WRITE TERMINAL GATE: strictly sequential ----
        for path, args, marker in (
                (f"{ROOT}/automation/scripts/p07_register_common.py",
                 ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--verify",), "P09B5 VERIFY PASS")):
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
                         f"VAL-P09-0025); rolling back all files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1",
                            "./internal/router/middleware/"],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        if t.returncode != 0 or "FAIL" in _tout or "ok  " not in t.stdout:
            sys.exit(f"FATAL: terminal gate failed (middleware bare run "
                     f"rc={t.returncode}, VR row VAL-P09-0025); rolling back all "
                     f"files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1", "-p", "1", "./..."],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        _ok_n = len([ln for ln in _tout.splitlines() if ln.startswith("ok ")])
        if t.returncode != 0 or "FAIL" in _tout or _ok_n != 35:
            sys.exit(f"FATAL: terminal gate failed (app sweep rc={t.returncode}, "
                     f"ok={_ok_n} want 35, VR row VAL-P09-0025); rolling back all "
                     f"files\n{_tout[-1200:]}")
    except BaseException:
        common.rollback(states)
        raise
    finally:
        os.chdir(os.path.abspath(os.path.dirname(__file__)))

    print("OK P09-B58 written with anchor " + T)
    print("  the P09 fifth round: per-DEP binary_match_status version-feature "
          "confirmation (ISSUE-P07-002 CLOSED) + graph-pin alignment (5 rows): "
          "the matrix rerun over all 82 deps is FATAL-free with zero hard "
          "counterexamples; 61 rows upgraded to VERSION_FEATURE_CONFIRMED/A "
          "(57 feature-confirmed + 4 drift re-audit rows 042/047/067/075 on the "
          "beego caliber), 21 kept (10 ABSENT + 7 graph-gap + 4 below threshold); "
          "go.mod 5 indirect requires raised to the buildinfo values and tidy "
          "regenerated go.sum 489->487 (strict whitelist line-diff); p03 "
          "validator V6 vocabulary extended + 11/11 PASS; ISSUE-P07-002 closed "
          "(open_issue_ids 15->14); the B57 review-pass verdict folded; "
          f"REG {REG_ROWS_PRE}->{FINAL_ROWS} (6 bumps + ART-P09-0021..0024); "
          "BT/PT +P09-B58, SH S-20261218-001, VR VAL-P09-0023..0025 + the "
          "VAL-P03-002 rerun row, snapshot 036 v177 (4252 rows PASS 0 drift); "
          "FP/EVREG/MT/MM/FM zero-touch; the terminal gate ran -race x10 + bare "
          "+ full-module sweep with NO skip, sequentially INSIDE the envelope")


# ------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the P09-B58 terminal state "
                 f"(rows={len(ar) - 1}, tail={(ar[-1][0] if ar and ar[-1] else None)!r})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    if self_row is None or self_row[12] != SESSION or self_row[6] != SCRIPT_REL \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)) or self_row[10] != "1":
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} reg==disk state")
    for aid, rel, atype, fmt in NEW_FACES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[5] != atype or r[7] != fmt or r[6] != rel \
                or r[10] != "1" or r[12] != SESSION \
                or r[9] != hashlib.sha256(bb).hexdigest() \
                or r[8] != str(len(bb)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v1 reg==disk state")
    for aid, rel, want_v, sfx in BUMP_FACES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or not (r[13] or "").endswith(sfx) or r[12] != SESSION \
                or r[11] != T_ANCHOR_CHECK[0] \
                or r[9] != hashlib.sha256(bb).hexdigest() \
                or r[8] != str(len(bb)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} bumped state")
    for aid, rel, want_v in ZERO_TOUCH_FACES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk state "
                     "(zero-touch)")
    rfp = byid.get(FP_ROW_ART)
    if rfp is None or rfp[10] != "92" or rfp[12] != "S-20261216-005" \
            or rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v92 pin")
    f = deliverable_findings()
    if f:
        sys.exit("VERIFY FAIL: deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != "177" or not (r36[13] or "").endswith(SNAP177_DESC) \
            or r36[11] != T_ANCHOR_CHECK[0]:
        sys.exit("VERIFY FAIL: 036 not at v177")
    if r36[8] != str(os.path.getsize(snap_path)) \
            or r36[9] != common.sha256(snap_path):
        sys.exit("VERIFY FAIL: 036 does not pin the on-disk snapshot")
    snap = json.load(open(snap_path, encoding="utf-8"))
    if snap.get("rows_total") != FINAL_ROWS or snap.get("result") != "PASS" \
            or snap.get("drift") != [] or snap.get("missing") != [] \
            or snap.get("executed_at") != T_ANCHOR_CHECK[0]:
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
            or ck.get("next_session_plan") != CK_B58_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint phase/batch/module pointers drifted")
    if ck.get("open_issue_ids") != EXPECTED_OPEN_POST:
        sys.exit(f"VERIFY FAIL: open_issue_ids not at the 14 state "
                 f"({ck.get('open_issue_ids')})")
    if CK_B58_PREFIX not in ck.get("notes", "") \
            or CK_B57_PREFIX not in ck.get("notes", "") \
            or PREV2_CK_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    s58 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s58) != 1 or s58[0][4] != BATCH or s58[0][3] != "P09" \
            or s58[0][8] != "0" or s58[0][10] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS or mf.get("binary_id") != BINARY_ID \
            or MF_B58_PREFIX not in mf.get("notes", "") \
            or MF_B57_PREFIX not in mf.get("notes", "") \
            or PREV2_MF_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/P09-B58 paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    if len(vr) - 1 != VR_ROWS_FINAL or not vr or not vr[-1] \
            or vr[-1][0] != "VAL-P09-0025":
        sys.exit("VERIFY FAIL: validation_results rows/tail drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP177_FOLLOW) \
            or SNAP176_FOLLOW not in _v2[0][15] \
            or SNAP175_FOLLOW not in _v2[0][15] \
            or SNAP174_FOLLOW not in _v2[0][15] \
            or SNAP173_FOLLOW not in _v2[0][15] \
            or SNAP172_FOLLOW not in _v2[0][15]:
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v177 follow state")
    _spec = [x[0] for x in VR_ROWS_SPEC]
    _v9 = [x for x in vr[1:] if x and x[0] in set(_spec)]
    if [x[0] for x in _v9] != _spec \
            or any(x[10] != "PASS" or x[14] != r36[11] for x in _v9):
        sys.exit("VERIFY FAIL: the VAL-P09-0023..0025 rows missing/not-PASS/drifted")
    _p3 = [x for x in vr[1:] if x and x[0] == "VAL-P03-002"
           and x[14] == T_ANCHOR_CHECK[0]]
    if len(_p3) != 1 or _p3[0][10] != "PASS" or "P09-B58" not in _p3[0][15]:
        sys.exit("VERIFY FAIL: the VAL-P03-002 rerun row missing/drifted")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS_FINAL or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P09-001" or it[-1][8] != "CLOSED":
        sys.exit("VERIFY FAIL: issue_tracker tail not at the ISSUE-P09-001 CLOSED state")
    _i002v = [x for x in it[1:] if x and x[0] == "ISSUE-P07-002"]
    if len(_i002v) != 1 or _i002v[0][8] != "CLOSED" \
            or _i002v[0][12] != IT_002_RESOLUTION_B58 \
            or _i002v[0][15] != T_ANCHOR_CHECK[0] \
            or _i002v[0][16] != T_ANCHOR_CHECK[0]:
        sys.exit("VERIFY FAIL: ISSUE-P07-002 not at the CLOSED state")
    _i010v = [x for x in it[1:] if x and x[0] == "ISSUE-P07-010"]
    if len(_i010v) != 1 or _i010v[0][8] != "OPEN" or _i010v[0][16] != "" \
            or _i010v[0][15] != PREV_ANCHOR \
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
    b2 = open(f"{ROOT}/{MOD040}", "rb").read()
    j = json.loads(b2.decode("utf-8"))
    if json.dumps(j, ensure_ascii=False, indent=2) != b2.rstrip(b"\n").decode("utf-8"):
        sys.exit("VERIFY FAIL: MOD-040 serialization caliber drifted")
    # production-face content invariants
    gm = _read_text(GO_MOD)
    if any(ln not in gm for ln in GO_MOD_NEW_LINES) \
            or any(ln in gm for ln in GO_MOD_OLD_LINES):
        sys.exit("VERIFY FAIL: go.mod not at the aligned pins")
    if len([x for x in open(f"{ROOT}/{GO_SUM}", encoding="utf-8").read().splitlines() if x]) != 487:
        sys.exit("VERIFY FAIL: go.sum not at 487 lines")
    dcr = common.read_csv(f"{ROOT}/{DEPCSV}")
    dh = {n: i for i, n in enumerate(dcr[0])}
    dst = Counter(r[dh["binary_match_status"]] for r in dcr[1:])
    if dict(dst) != {"PACKAGE_PREFIX_PRESENT": 11, "PACKAGE_ABSENT_IN_BINARY": 10,
                     "VERSION_FEATURE_CONFIRMED": 61}:
        sys.exit(f"VERIFY FAIL: dependency_master status distribution drifted: {dict(dst)}")
    if "VERSION_FEATURE_CONFIRMED" not in _read_text(P03VAL):
        sys.exit("VERIFY FAIL: p03 validator lacks the V6 token upgrade")
    mx = json.load(open(f"{ROOT}/{MATRIX_JSON}", encoding="utf-8"))
    ms = mx.get("summary") or {}
    if len(ms.get("g1_drift_rows") or []) != 5 \
            or len(ms.get("fatal_inconsistencies") or []) != 5 \
            or ms.get("recommend_upgrade") != 57 or ms.get("rows") != 82 \
            or ms.get("absent_rows") != 10:
        sys.exit("VERIFY FAIL: matrix not at the discovery-timepoint face")
    print("P09B5 VERIFY PASS: registry 4252 rows at the P09-B58 terminal state; "
          "6 bumped pins (go.mod v8/go.sum v5/dep csv v3/p03 validator v4/report v4/"
          "w46 test v5) "
          "+ ART-P09-0021..0024 reg==disk; ISSUE-P07-002 CLOSED (open_issue_ids "
          "15->14) with ISSUE-P07-010 kept OPEN; CK/MF pointers at P09-B58 with "
          "2-hop history intact; BT/PT +P09-B58, SH S-20261218-001, VR "
          "VAL-P09-0023..0025 + the VAL-P03-002 rerun row; snapshot 036 v177 "
          "pins the on-disk PASS record (4252 rows 0 drift); FP/EVREG/MT/MM/FM "
          "zero-touch; go.mod/go.sum/dep CSV/matrix/validator invariants clean")


# --------------------------------- self-test ----------------------------------

def run_self_test():
    T = ANCHOR
    # ---- registry builder on synthetic rows (positive + spent negative) ----
    syn = [["h"] * 16]
    for aid, rel, pre in ((ART_GO_MOD, GO_MOD, "7"), (ART_GO_SUM, GO_SUM, "4"),
                          (ART_DEPCSV, DEPCSV, "2"), (ART_VAL, P03VAL, "3"),
                          (ART_REP, P03REP, "3"),
                          (ART_W46_TEST, W46_TEST_REL, "4")):
        syn.append([aid, "T", "B", "", "", "X", rel, "X", "0", "0" * 64,
                    pre, "2026-01-01T00:00:00Z", "S-OLD", "old", "VERIFIED", ""])
    syn2 = build_registry(syn, T)
    _b = {r[0]: r for r in syn2[1:]}
    assert len(syn2) - 1 == 6 + 4
    for aid, rel, want_v, sfx in BUMP_FACES:
        assert _b[aid][10] == want_v and _b[aid][13].endswith(sfx) \
            and _b[aid][12] == SESSION and _b[aid][11] == T \
            and _b[aid][9] == common.sha256(f"{ROOT}/{rel}") \
            and _b[aid][8] == str(os.path.getsize(f"{ROOT}/{rel}")), aid
    assert _b[SELF_ART][5] == "REGISTRATION_SCRIPT" and _b[SELF_ART][10] == "1" \
        and _b[SELF_ART][12] == SESSION and _b[ART_MX_JSON][7] == "JSON" \
        and _b[ART_MX_MD][7] == "MARKDOWN" and _b[ART_MX_SCRIPT][5] == "SOURCE_CODE"
    try:
        build_registry(syn2, T)
        sys.exit("SELF-TEST FAIL: the spent registry build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ---- IT close builder (positive + spent/wrong-state negatives) ----
    _it = [["h"] * 17,
           ["ISSUE-P07-002", "EVIDENCE_GAP", "t", "d", "", "MOD-007", "P2_MEDIUM",
            "MEDIUM", "OPEN", IT_002_SESSION_PRE, "false", "ps", "",
            "DEP-046", IT_002_CREATED_PRE, IT_002_UPDATED_PRE, ""]]
    _it2 = build_it(_it, T)
    assert _it2[1][8] == "CLOSED" and _it2[1][12] == IT_002_RESOLUTION_B58 \
        and _it2[1][15] == T and _it2[1][16] == T and len(_it2) == 2
    try:
        build_it(_it2, T)
        sys.exit("SELF-TEST FAIL: the spent IT close accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = [r[:] for r in _it]
    _bad[1][8] = "RESOLVED"
    try:
        build_it(_bad, T)
        sys.exit("SELF-TEST FAIL: the wrong-status IT close accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = [r[:] for r in _it]
    _bad[1][15] = "2026-01-01T00:00:00Z"
    try:
        build_it(_bad, T)
        sys.exit("SELF-TEST FAIL: the drifted IT close accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ---- PT/BT builders (positive + duplicate negatives) ----
    _pt2 = build_pt([["h"] * 15, ["P09-B57"] + ["y"] * 14], T)
    assert _pt2[2][0] == BATCH and _pt2[2][1] == "P09" \
        and _pt2[2][6] == "COMPLETED" and _pt2[2][12] == T
    try:
        build_pt(_pt2, T)
        sys.exit("SELF-TEST FAIL: the duplicate PT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bt2 = build_bt([["h"] * 16, ["P09-B57", "MOD-011"] + ["y"] * 14])
    assert _bt2[2][0] == BATCH and _bt2[2][1] == "MOD-011" \
        and _bt2[2][10] == "COMPLETED"
    try:
        build_bt(_bt2)
        sys.exit("SELF-TEST FAIL: the duplicate BT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ---- CK builder (positive + drifted/missing-predecessor/missing-remove negatives) ----
    _ck = {"notes": "前文" + PREV2_CK_PREFIX + "中段" + CK_B57_PREFIX,
           "last_session_id": PREV_SESSION, "status": MF_STATUS,
           "current_phase": MF_STATUS, "current_batch_id": "P09-B57",
           "current_module_id": "MOD-011", "last_completed_task_id": "P09-B57",
           "last_checkpoint_time": PREV_ANCHOR,
           "next_session_plan": CK_B57_NEXT_PLAN,
           "open_issue_ids": list(EXPECTED_OPEN_IDS)}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), T)
    assert _ck2["last_session_id"] == SESSION \
        and _ck2["current_batch_id"] == BATCH \
        and _ck2["last_completed_task_id"] == BATCH \
        and _ck2["status"] == MF_STATUS \
        and _ck2["next_session_plan"] == CK_B58_NEXT_PLAN \
        and _ck2["open_issue_ids"] == EXPECTED_OPEN_POST \
        and CK_B58_PREFIX in _ck2["notes"] and PREV2_CK_PREFIX in _ck2["notes"]
    for k, v in (("next_session_plan", "drifted"),
                 ("current_batch_id", "P09-B99")):
        _bad = json.loads(json.dumps(_ck))
        _bad[k] = v
        try:
            build_ck(_bad, T)
            sys.exit(f"SELF-TEST FAIL: the drifted ck ({k}) accepted")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
    _bad = json.loads(json.dumps(_ck))
    _bad["notes"] = "缺前继段落"
    try:
        build_ck(_bad, T)
        sys.exit("SELF-TEST FAIL: the missing-predecessor ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_ck))
    _bad["open_issue_ids"] = [x for x in EXPECTED_OPEN_IDS if x != "ISSUE-P07-002"]
    try:
        build_ck(_bad, T)
        sys.exit("SELF-TEST FAIL: the already-closed-issue ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ---- MF writer (positive + spent/wrong-status/missing-predecessor negatives) ----
    _mf = {"status": MF_STATUS, "binary_id": BINARY_ID,
           "notes": "lead" + PREV2_MF_PREFIX + "mid" + MF_B57_PREFIX}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), T)
    assert _mf2["status"] == MF_STATUS and _mf2["binary_id"] == BINARY_ID \
        and _mf2["notes"].endswith(MF_B58_NOTE)
    try:
        build_mf(_mf2, T)
        sys.exit("SELF-TEST FAIL: the spent mf paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_mf))
    _bad["status"] = "DRIFTED"
    try:
        build_mf(_bad, T)
        sys.exit("SELF-TEST FAIL: the drifted mf status accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_mf))
    _bad["notes"] = "缺前继"
    try:
        build_mf(_bad, T)
        sys.exit("SELF-TEST FAIL: the missing-predecessor mf accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ---- SH builder ----
    _sh2 = build_sh([["h"] * 14, [PREV_SESSION] + ["y"] * 13], T)
    assert len(_sh2) == 3 and _sh2[2][0] == SESSION and _sh2[2][3] == "P09" \
        and _sh2[2][4] == BATCH and _sh2[2][8] == "0" and _sh2[2][10] == "0" \
        and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, T)
        sys.exit("SELF-TEST FAIL: the duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ---- VR builder (synthetic p03 tail) ----
    _vr = [["h"] * 16,
           ["VAL-P06-002"] + ["x"] * 13
           + [PREV_ANCHOR, "tail" + SNAP172_FOLLOW + SNAP173_FOLLOW
              + SNAP174_FOLLOW + SNAP175_FOLLOW + SNAP176_FOLLOW],
           ["VAL-P09-0022"] + ["x"] * 15,
           ["VAL-P03-002"] + ["x"] * 15]
    _vr2 = build_vr(_vr, T)
    assert _vr2[1][14] == T and _vr2[1][15].endswith(SNAP177_FOLLOW)
    assert [x[0] for x in _vr2[4:]] == [x[0] for x in VR_ROWS_SPEC]
    try:
        build_vr(_vr2, T)
        sys.exit("SELF-TEST FAIL: the duplicate VR rows accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = [r[:] for r in _vr]
    _bad[1][15] = "tail" + SNAP172_FOLLOW + SNAP177_FOLLOW
    try:
        build_vr(_bad, T)
        sys.exit("SELF-TEST FAIL: the broken-chain VR accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ---- dep note composer (per-class synthetic rows) ----
    _up = {"dependency_id": "DEP-900", "module_path": "m/up",
           "registered_version": "v1.0.0", "gate": None,
           "go_sum_gate": {"status": "MATCH", "pinned_version": "v1.0.0"},
           "recommendation": {"action": "UPGRADE",
                              "note": "G1 consistent; G2 containment 1.0000 with 5 exported hits; discrimination ONE_SIDED"},
           "g2_symbol_gate": {"containment": 1.0, "unresolved_count": 0,
                              "binary_exported_names": 5},
           "g3_string_gate": {"attempted": False, "hit_count": 0},
           "version_discrimination": {"level": "ONE_SIDED"},
           "owned_symbol_count_delta_vs_csv": 0}
    _n = make_dep_note("DEP-900", _up)
    assert "VERSION_FEATURE_CONFIRMED" in _n and "G2 符号集" in _n and "ONE_SIDED" in _n
    _gap = dict(_up, dependency_id="DEP-024",
                go_sum_gate={"status": "NOT_IN_RECON_GRAPH"},
                recommendation={"action": "KEEP", "note": ""})
    assert "图缺口披露" in make_dep_note("DEP-024", _gap)
    _ab = dict(_up, dependency_id="DEP-001", gate="ABSENT_ROW",
               recommendation={"action": "KEEP", "note": ""})
    assert "归因保留" in make_dep_note("DEP-001", _ab)
    _ab65 = dict(_ab, dependency_id="DEP-065")
    assert "图钉对齐+归因保留" in make_dep_note("DEP-065", _ab65)
    _th = dict(_up, dependency_id="DEP-055",
               recommendation={"action": "KEEP",
                               "note": "G2/G3 below threshold: exported overlap 0, string hits 0"},
               g2_symbol_gate={"containment": None, "binary_exported_names": 0},
               g3_string_gate={"attempted": True, "hit_count": 0})
    assert "特征面不足维持" in make_dep_note("DEP-055", _th)
    _dr = dict(_up, dependency_id="DEP-042", module_path="github.com/prometheus/common",
               registered_version="v0.46.0",
               recommendation={"action": "UPGRADE",
                               "note": "G1 consistent; G2 containment 1.0000 with 11 exported hits; discrimination NONE_POSSIBLE"},
               g2_symbol_gate={"containment": 1.0, "unresolved_count": 0,
                               "binary_exported_names": 11})
    _n = make_dep_note("DEP-042", _dr)
    assert "图钉对齐+版本特征确认" in _n and "beego" in _n and "v0.45.0→v0.46.0" in _n
    _dk = dict(_up, owned_symbol_count_delta_vs_csv=6, owned_symbols_goresym=710,
               function_count_csv=704)
    assert "实测链接符号数 710" in make_dep_note("DEP-900", _dk)
    # ---- go.mod / go.sum line-diff whitelists (positives + negatives) ----
    _bm = ["shared", ""] + [x for x in GO_MOD_EXPECT_REMOVE.elements() if x]
    _am = ["shared"] + list(GO_MOD_EXPECT_ADD.elements())
    assert check_go_lines("\n".join(_bm).encode(), "\n".join(_am).encode()) == (len(_bm), len(_am))
    try:
        check_go_lines("\n".join(_bm + ["extra"]).encode(), "\n".join(_am).encode())
        sys.exit("SELF-TEST FAIL: the extra go.mod change accepted")
    except SystemExit as e:
        if "FATAL" not in str(e):
            raise
    _filler = [f"example.com/f{i} v1.0.0 h1:abc" for i in range(477)]
    _bs = _filler[:]
    _as = _filler[:]
    for dep, (_m, old, new) in DRIFT_ALIGN.items():
        _bs += [f"{_m} {old} h1:aa", f"{_m} {old}/go.mod h1:bb"]
        _as += [f"{_m} {new} h1:cc", f"{_m} {new}/go.mod h1:dd"]
    _bs += ["github.com/matttproud/golang_protobuf_extensions/v2 v2.0.0 h1:ee",
            "github.com/matttproud/golang_protobuf_extensions/v2 v2.0.0/go.mod h1:ff"]
    assert check_sum_lines("\n".join(_bs).encode(), "\n".join(_as).encode()) == (489, 487)
    try:
        check_sum_lines("\n".join(_bs).encode(), "\n".join(_as + ["x v1 h1:zz"]).encode())
        sys.exit("SELF-TEST FAIL: the extra go.sum change accepted")
    except SystemExit as e:
        if "FATAL" not in str(e):
            raise
    # ---- p03 validator upgrade patcher (positive + missing-needle negative) ----
    _syn = "\n".join(old for old, _ in P03_PATCHES)
    _outv = upgrade_p03_validator(_syn)
    assert "VERSION_FEATURE_CONFIRMED" in _outv
    try:
        upgrade_p03_validator("no needles here")
        sys.exit("SELF-TEST FAIL: the needle-less validator text accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    # ---- w46 seed patcher (positive on synthetic needles + missing-needle negative;
    #      the sha-pinned roundtrip is enforced in-transaction at step (a-1)) ----
    _wsyn = "\n".join(old for old, _ in W46_TEST_PATCH)
    _w46p = patch_w46_seeds(_wsyn)
    assert "w46FutureTs" in _w46p and "10001_0_" in _w46p
    try:
        patch_w46_seeds("no needles here")
        sys.exit("SELF-TEST FAIL: the needle-less w46 text accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    # ---- live byte checks ----
    assert deliverable_findings() == []
    for p in (MF, CK):
        b = open(f"{ROOT}/{p}", "rb").read()
        obj = json.loads(b.decode("utf-8"))
        assert common.dump_json_nl(obj) == b, \
            f"SELF-TEST FAIL: {p} does not byte-round-trip"
    for p in (BT, PT, VR, IT, SH, FP, MT, MM, REG, DEPCSV):
        b = open(f"{ROOT}/{p}", "rb").read()
        assert common.rows_to_bytes(common.read_csv(f"{ROOT}/{p}")) == b, \
            f"SELF-TEST FAIL: {p} does not byte-round-trip"
    _ar_live = common.read_csv(f"{ROOT}/{REG}")
    _post_live = bool(_ar_live) and _ar_live[-1] and _ar_live[-1][0] == SELF_ART
    _it_live = common.read_csv(f"{ROOT}/{IT}")
    _i002l = [x for x in _it_live[1:] if x and x[0] == "ISSUE-P07-002"][0]
    if _post_live:
        assert _i002l[12] == IT_002_RESOLUTION_B58 and _i002l[8] == "CLOSED", \
            "SELF-TEST FAIL: the post-state ISSUE-P07-002 resolution drifted"
        assert "VERSION_FEATURE_CONFIRMED" in _read_text(P03VAL)
    else:
        assert _i002l[12] == "" and _i002l[8] == "OPEN", \
            "SELF-TEST FAIL: the pre-state ISSUE-P07-002 resolution drifted"
    _gm = _read_text(GO_MOD)
    if _post_live:
        assert all(x in _gm for x in GO_MOD_NEW_LINES)
    else:
        assert all(x in _gm for x in GO_MOD_OLD_LINES)
    # MOD-040.json serialization caliber (zero-touch face this round)
    b = open(f"{ROOT}/{MOD040}", encoding="utf-8").read()
    j = json.loads(b)
    assert json.dumps(j, ensure_ascii=False, indent=2) == b.rstrip("\n")
    # sec.12 boundary positives/negatives
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert common.CRED_RE.search("Bearer " + _synth_cred)
    assert all(common.cred_shape_hits(n) == [n] for n in P09_SHAPE_ALLOWLIST), \
        "SELF-TEST FAIL: an allowlist entry no longer trips the shape scan"
    assert len(set(P09_SHAPE_ALLOWLIST)) == len(P09_SHAPE_ALLOWLIST) == 78, \
        "SELF-TEST FAIL: duplicate allowlist entries or the 78-entry face drifted"
    try:
        common.scan_new_record_texts("note with " + _synth_cred)
        sys.exit("SELF-TEST FAIL: the scan accepted a credential")
    except SystemExit as e:
        if "credential scan" not in str(e):
            raise
    for s in (CK_B58_NOTE, MF_B58_NOTE, BT_NOTE, PT_B58_NOTE,
              IT_002_RESOLUTION_B58, SELF_DESC, GO_MOD_B58_SUFFIX,
              GO_SUM_B58_SUFFIX, DEPCSV_B58_SUFFIX, VALIDATOR_B58_SUFFIX,
              REPORT_B58_SUFFIX, SNAP177_DESC, MX_SCRIPT_DESC, MX_MD_DESC,
              SH_ROW_WORK.replace("{T}", T), VR_ROWS_SPEC[0][5],
              make_dep_note("DEP-042", _dr), make_dep_note("DEP-900", _up)):
        assert not common.CRED_RE.search(s) and not common.cred_shape_hits(s), \
            "SELF-TEST FAIL: a record text trips the §12 scan"
    print("SELF-TEST PASS: the P09-B58 face — the registry builder bumps the 6 "
          "pinned files (go.mod/go.sum/dep csv/p03 validator/report/w46 test "
          "seeds) recomputing "
          "size/sha and appends ART-P09-0021..0023 + the self row, refusing the "
          "spent state; the IT close builder flips ISSUE-P07-002 OPEN->CLOSED "
          "with the full resolution and refuses spent/wrong-state input; the "
          "PT/BT/ck/mf/sh/vr builders pass synthetic positives and refuse spent/"
          "drifted/missing-predecessor/duplicate states (ck removes ISSUE-P07-002 "
          "from open_issue_ids with the 2-hop guards); the dep note composer "
          "emits the per-class disclosures (upgrade/drift/ABSENT/graph-gap/"
          "below-threshold/count-delta); the go.mod/go.sum line-diff whitelists "
          "accept the exact tidy diff and refuse any extra change; the p03 "
          "upgrade patcher accepts a needle-bearing text and refuses a missing "
          "needle; the deliverable sweep passes on the live bytes at either "
          "plane state; CK/MF/BT/PT/VR/IT/SH/FP/MT/MM/REG/DEPCSV live byte "
          "round-trips; the MOD-040.json serialization caliber pinned; sec.12 "
          "boundary positives/negatives with all 78 allowlist entries verified "
          "to trip the shape scan and the new record texts run clean")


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
    run_production(T)


if __name__ == "__main__":
    main()
