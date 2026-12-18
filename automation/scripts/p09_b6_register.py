#!/usr/bin/env python3
"""P09-B59 第六轮（勘误轮；import p07_register_common；直系前继=p09_b5/B58，前前继=p09_b4/B57，2 跳口径）。

DEP-047 升级回撤（B58 外审不通过 P1 整改）：
  A. 外审 P1 事实：DEP-047（github.com/shiena/ansicolor）B58 升级 VERSION_FEATURE_CONFIRMED/A 超出证据——
     链接特征证据仅 goresym 1/pclntab 1（G2 导出交集 1、G3 字符串指纹 1，均未达 ≥3 阈值），矩阵自身
     recommendation=KEEP PACKAGE_PREFIX_PRESENT/B（发现时点字节如实），事后看矩阵保守建议是对的；B58 升级
     套用的 beego 同款口径前提=特征面充分，本行不成立。
  B. 整改=dependency_master.csv（ART-P03-002 v3->v4）：DEP-047 行 status 回撤 PACKAGE_PREFIX_PRESENT、
     version_confidence 回撤 B、notes 勘误披露改写；其余 81 行逐字节不动（042/067/075 链接符号 42/10/2002
     证据充分维持升级；065 维持 ABSENT）；分布 61/11/10->60/12/10；function_count 列零改动。
  C. 零生产面：本轮不碰 reconstruction/ 任何文件；go.mod/go.sum 图钉零触碰（047 的 2023 pin 对齐方向外审
     认可维持不动）；矩阵 json/md 发现时点字节零触碰；p03 验证器 v4 零触碰。
  D. IT ISSUE-P07-002 决议追加勘误段（状态保持 CLOSED 不重开）：升级统计修正 61->60；收口原面锚=DEP-046
     （kafka-go 导出交集 82 命中实锚）不受影响；ISSUE-P07-010 维持 OPEN；open_issue_ids 14 恒。
  E. p03 验证器（v4 零触碰）self-test+实跑 11/11 PASS：报告 analysis/dependencies/p03_validation_report.json
     （ART-P03-008 v4->v5，V6 分布 12/10/60）随写重钉 + VAL-P03-002 复跑行随写 validation_results。
  F. VR +VAL-P09-0026（勘误实证：047 证据计数引证+回撤对账+其余三漂移行维持复确认）。
  G. B58 外审不通过判定随轮折叠入 SH 行 + MF 尾注段 + CK notes（2026-12-18 报告 P1=047 升级超证据；三漂移行
     维持与 ISSUE-P07-002 收口判定外审认可）。
  H. BT/PT +P09-B59（开批收口同轮）；SH +S-20261218-002（functions_completed=0）；CK/MF 指针到 P09-B59；
     快照 ART-P06-036 v177->v178（4253 行，bump-before-snapshot）。

事务=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言（矩阵 json/md/go.mod/go.sum/reconstruction
全零触碰）。
终门（事务内顺序）：p03 self-test+实跑 11/11 PASS→common --self-test→本脚本 --self-test→--verify→裸验证器→
双树 gofmt→middleware 整包 -race -count=1 十轮 0 race 0 FAIL→裸跑→app 全模块 sweep 无 skip（恰 35 ok 0 FAIL）。
严禁与 verify/self-test 并发。

Usage: p09_b6_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify
"""
import hashlib, json, os, re, subprocess, sys
from collections import Counter
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common
from p06_txn import snapshot_gate

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])

BATCH = "P09-B59"
TASK = "P09-B59"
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
P03VAL = "automation/validators/p03_validate_classification.py"
P03REP = "analysis/dependencies/p03_validation_report.json"
MATRIX_SCRIPT = "automation/scripts/p09_b58_dep_matrix.py"
MATRIX_JSON = "analysis/dependencies/dep_feature_matrix.json"
MATRIX_MD = "analysis/dependencies/dep_feature_matrix.md"
GO_MOD = "reconstruction/app/go.mod"
GO_SUM = "reconstruction/app/go.sum"
W46_TEST_REL = "reconstruction/app/internal/router/middleware/middle_freq_limit_w46_test.go"
MOD040 = "analysis/reconstruction/source_mapping/MOD-040.json"

SCRIPT_REL = "automation/scripts/p09_b6_register.py"
SELF_ART = "ART-P09-0025"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
ART_DEPCSV = "ART-P03-002"
ART_VAL = "ART-P03-007"
ART_REP = "ART-P03-008"
ART_GO_MOD = "ART-P07-0001"
ART_GO_SUM = "ART-P07-0066"
ART_W46_TEST = "ART-P07-0257"
ART_MX_SCRIPT = "ART-P09-0021"
ART_MX_JSON = "ART-P09-0022"
ART_MX_MD = "ART-P09-0023"
SESSION = "S-20261218-002"
ANCHOR = "2026-12-18T04:00:00Z"
PREV_SESSION = "S-20261218-001"      # p09_b5 / P09-B58
PREV_ANCHOR = "2026-12-18T00:00:00Z"
CK_B57_PREFIX = " P09-B57（S-20261217-004）："
MF_B57_PREFIX = " P09 round 4 (S-20261217-004, batch P09-B57):"
CK_B58_PREFIX = " P09-B58（S-20261218-001）："
MF_B58_PREFIX = " P09 round 5 (S-20261218-001, batch P09-B58):"
CK_B59_PREFIX = " P09-B59（S-20261218-002）："
MF_B59_PREFIX = " P09 round 6 (S-20261218-002, batch P09-B59):"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS = "P09_IN_PROGRESS"

GOLEGO = "reconstruction/go-lego"
APP = "reconstruction/app"

REG_ROWS_PRE = 4252
REG_TAIL_PREV = "ART-P09-0024"
FINAL_ROWS = 4253
SH_ROWS_PRE = 219
SH_ROWS_FINAL = 220
VR_ROWS_PRE = 281
VR_ROWS_FINAL = 283
BT_ROWS_PRE = 58
PT_ROWS_PRE = 131
IT_ROWS_PRE = 116
IT_ROWS_FINAL = 116
EVREG_ROWS = 788
FP_R06 = 975
FM_BUSINESS_TOTAL = 700
MM_ROWS = 40
MT_ROWS = 40
SNAP_ROWS_PRE = 4252

# ISSUE-P07-002 行在册 pin（当前 CLOSED@B58 态；2026-12-07 创建）
IT_002_SESSION_PRE = "S-20261207-043"
IT_002_CREATED_PRE = "2026-12-07T00:00:00Z"
IT_002_UPDATED_PRE = "2026-12-18T00:00:00Z"
IT_002_CLOSED_PRE = "2026-12-18T00:00:00Z"
IT_010_UPDATED = "2026-12-17T20:00:00Z"

GO_MOD_PINS = (
    "\tgithub.com/prometheus/common v0.46.0 // indirect",
    "\tgithub.com/shiena/ansicolor v0.0.0-20230509054315-a9deabde6e02 // indirect",
    "\tgo.uber.org/atomic v1.11.0 // indirect",
    "\tgo.uber.org/multierr v1.11.0 // indirect",
    "\tgoogle.golang.org/protobuf v1.34.2 // indirect",
)
GO_MOD_OLD_PINS = (
    "\tgithub.com/prometheus/common v0.45.0 // indirect",
    "\tgithub.com/shiena/ansicolor v0.0.0-20200904210342-c7312218db18 // indirect",
    "\tgo.uber.org/atomic v1.9.0 // indirect",
    "\tgo.uber.org/multierr v1.9.0 // indirect",
    "\tgoogle.golang.org/protobuf v1.34.1 // indirect",
)

DEP047_MODULE = "github.com/shiena/ansicolor"
DEP047_PIN = "v0.0.0-20230509054315-a9deabde6e02"
DEP047_ID = "DEP-047"
DEP047_SPENT_MARK = "P09-B59 勘误回撤"
DEP047_NOTE_B58 = ("P09-B58 图钉对齐+版本特征确认（S-20261218-001）：G1 漂移消解——"
    "reconstruction/app/go.mod require 钉版 v0.0.0-20200904210342-c7312218db18→"
    "v0.0.0-20230509054315-a9deabde6e02 上调至 buildinfo/CSV 声明值（成因=B54 go.sum 全量生成时 MVS 只见重建图边，"
    "原图抬高版本的外来间接边缺位；5 行同因）；对齐后 G1 三方一致（buildinfo==登记==重建图 pin "
    "v0.0.0-20230509054315-a9deabde6e02；go.sum MATCH）；特征面不足（G2 导出交集 1、G3 字符串命中 1，"
    "未达 ≥3 阈值）；邻版对审双向零反例（声明版独有∩二进制=0、邻版独有∩二进制缺席=0）；NONE_POSSIBLE"
    "（邻版函数名级不可分辨：补丁级/形貌无差如实披露，依赖 buildinfo 逐次构建记录+零反例闭环）——beego 同款口径"
    "（buildinfo 逐次构建记录+零反例闭环+补丁级不可分辨如实披露）；binary_match_status 升 "
    "VERSION_FEATURE_CONFIRMED、version_confidence=A；零硬反例。")
DEP047_NOTE_B59 = ("P09-B59 勘误回撤（S-20261218-002）：B58 外审 P1 指认本行升级依据不足——链接特征证据仅 "
    "goresym 1/pclntab 1（G2 导出交集 1、G3 字符串指纹 1，均未达 ≥3 阈值），矩阵 recommendation 本为 "
    "KEEP PACKAGE_PREFIX_PRESENT/B（发现时点字节如实），事后看矩阵保守建议是对的；B58 升级套用的 beego 同款口径"
    "超出本行证据（该口径前提=特征面充分，本行不成立）→ 回撤维持态：binary_match_status=PACKAGE_PREFIX_PRESENT、"
    "version_confidence=B。G1 图钉对齐维持不动（外审认可对齐方向，本轮零触碰 go.mod/go.sum）：buildinfo==登记=="
    "重建图 pin v0.0.0-20230509054315-a9deabde6e02；邻版对审双向零反例维持（声明版独有∩二进制=0、邻版独有∩"
    "二进制缺席=0，补丁级不可分辨）；NONE_POSSIBLE。其余三漂移行 042/067/075 链接符号 42/10/2002 证据充分维持升级"
    "不变；DEP-065 维持 ABSENT；ISSUE-P07-002 收口结论不受影响（原面锚=DEP-046 kafka-go 导出交集 82 命中实锚）。"
    "零硬反例。")
DEP_DIST_PRE = {"VERSION_FEATURE_CONFIRMED": 61, "PACKAGE_PREFIX_PRESENT": 11,
                "PACKAGE_ABSENT_IN_BINARY": 10}
DEP_DIST_POST = {"VERSION_FEATURE_CONFIRMED": 60, "PACKAGE_PREFIX_PRESENT": 12,
                 "PACKAGE_ABSENT_IN_BINARY": 10}
DRIFT_KEEP = {"DEP-042": ("github.com/prometheus/common", "v0.46.0"),
              "DEP-067": ("go.uber.org/multierr", "v1.11.0"),
              "DEP-075": ("google.golang.org/protobuf", "v1.34.2")}
DRIFT_ABSENT = ("DEP-065", "go.uber.org/atomic", "v1.11.0")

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

IT_002_ERRATUM = ("【S-20261218-002 勘误】B58 外审 P1 整改：DEP-047（github.com/shiena/ansicolor）回撤至维持态 "
    "PACKAGE_PREFIX_PRESENT/B——链接特征证据仅 goresym 1/pclntab 1（G2 导出交集 1、G3 字符串指纹 1，均未达 ≥3 阈值），"
    "升级依据不足；矩阵 recommendation=KEEP 事后看是对的；go.mod 图钉对齐维持不动（外审认可对齐方向）。"
    "升级统计修正 61→60：VERSION_FEATURE_CONFIRMED 60、PACKAGE_PREFIX_PRESENT 12、PACKAGE_ABSENT_IN_BINARY 10"
    "（dependency_master v4；p03 验证器实跑 11/11 PASS、报告 ART-P03-008 v5）。其余三漂移行 042/067/075 维持升级；"
    "DEP-065 维持 ABSENT。本收口原面锚=DEP-046（kafka-go v0.4.47 protocol/rawproduce 完整链接、导出交集 82 命中实锚）"
    "不受本勘误影响，状态保持 CLOSED；ISSUE-P07-010 维持 OPEN 待风险裁决轮（共享数据族未闭风险）。")

# --------------------------- §12 披露面常量 ------------------------------------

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
SNAP178_FOLLOW = "；executed_at 跟随 v178 快照（P09-B59 DEP-047 勘误回撤轮）"
SNAP177_DESC = ("VAL-P06-002 验证记录（v177：P09-B58（S-20261218-001）=6 文件 bump（0001 v8 go.mod/0066 v5 go.sum/03-002 v3 dep csv/"
    "03-007 v4 p03 验证器/03-008 v4 报告/0257 v5 w46 种子加固）+ART-P09-0021..0023 矩阵三件+ART-P09-0024 自注册+BT +P09-B58+PT +P09-B58+SH S-20261218-001+"
    "CK notes/plan+MF 尾注+VR 新增 VAL-P09-0023..0025+VAL-P03-002 复跑行+IT ISSUE-P07-002 CLOSED（open_issue_ids 15→14）；矩阵 json/md=发现时点字节）后"
    "最终文件集重生成，行数=4252=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 "
    "描述与 ISSUE-P06-014）")
SNAP178_DESC = ("VAL-P06-002 验证记录（v178：P09-B59（S-20261218-002）=2 文件 bump（03-002 v4 dep csv DEP-047 勘误回撤/"
    "03-008 v5 报告重生成分布 12/10/60）+ART-P09-0025 自注册+BT +P09-B59+PT +P09-B59+SH S-20261218-002+"
    "CK notes/plan+MF 尾注+VR 新增 VAL-P09-0026+VAL-P03-002 复跑行+IT ISSUE-P07-002 决议追加勘误段（状态保持 CLOSED，"
    "open_issue_ids 14 恒））后最终文件集重生成，行数=4253=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate "
    "全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")

CK_B58_NEXT_PLAN = ("①P09-B58（S-20261218-001）外审复审回传——复审范围=per-DEP binary_match_status 版本特征确认（ISSUE-P07-002 收口："
                    "矩阵 82 行/61 升级+4 维持类+5 行图钉对齐+go.mod/go.sum 编辑+p03 验证器升版）+B57 外审通过判定折叠；"
                    "②ISSUE-P07-010 维持 OPEN 待风险裁决轮（共享数据族未闭风险）；③ISSUE-P07-006/009 等 OPEN 项维持；④OPEN issues 维持")

EXPECTED_OPEN_PRE = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052",
    "ISSUE-P06-055", "ISSUE-P06-056", "ISSUE-P06-057", "ISSUE-P06-058",
    "ISSUE-P06-059", "ISSUE-P06-060", "ISSUE-P06-061", "ISSUE-P06-062",
    "ISSUE-P07-002", "ISSUE-P07-006", "ISSUE-P07-009", "ISSUE-P07-010"]
EXPECTED_OPEN = [x for x in EXPECTED_OPEN_PRE if x != "ISSUE-P07-002"]

# ----------------------------- 本轮文本 ----------------------------------------

CK_B59_NOTE = (" P09-B59（S-20261218-002）：勘误轮——DEP-047 升级回撤（B58 外审不通过 P1 整改）。"
    "①外审 P1 事实：DEP-047（github.com/shiena/ansicolor）链接特征证据仅 goresym 1/pclntab 1（G2 导出交集 1、"
    "G3 字符串指纹 1，均未达 ≥3 阈值），矩阵自身 recommendation=KEEP PACKAGE_PREFIX_PRESENT/B；B58 按 beego 口径升级 "
    "VERSION_FEATURE_CONFIRMED/A 超出证据。②整改=dependency_master.csv v4（ART-P03-002）：DEP-047 回撤至 "
    "PACKAGE_PREFIX_PRESENT/version_confidence=B、notes 勘误披露改写；其余 81 行逐字节不动（042/067/075 链接符号 "
    "42/10/2002 证据充分维持升级；065 维持 ABSENT）；go.mod/go.sum 图钉零触碰（047 对齐方向外审认可维持不动）；"
    "矩阵 json/md 发现时点字节零触碰（保守建议如实）；分布 61/11/10→60/12/10。③IT ISSUE-P07-002 决议追加勘误段"
    "（状态保持 CLOSED 不重开）：收口原面锚=DEP-046 导出交集 82 命中实锚不受影响；ISSUE-P07-010 维持 OPEN；"
    "open_issue_ids 14 恒。④p03 验证器（v4 零触碰）实跑 11/11 PASS（VAL-P03-002 复跑行；报告 ART-P03-008 v4→v5 "
    "分布 12/10/60）；VR +VAL-P09-0026（勘误实证）。⑤B58 外审不通过判定随轮折叠（2026-12-18 报告 P1=047 升级"
    "超证据；三漂移行维持与 ISSUE-P07-002 收口判定外审认可）。⑥BT/PT +P09-B59（开批收口同轮）；SH S-20261218-002"
    "（functions_completed=0）；CK/MF 指针到 P09-B59；快照 036 v177→v178（4253 行，bump-before-snapshot）。"
    "登记（p09_b6 脚本 ART-P09-0025）：2 文件 bump+快照 v178+VR VAL-P09-0026；FP/EVREG/MT/MM/FM 零行改动；"
    "终门=p03 self-test+实跑+common/本脚本 self-test+--verify+裸验证器+双树 gofmt+middleware 整包 -race 十轮 "
    "0 race+裸跑+app 全模块 sweep 无 skip 35/35 ok 0 FAIL")

CK_B59_NEXT_PLAN = ("①P09-B59（S-20261218-002）外审复审回传——复审范围=DEP-047 勘误回撤（B58 外审不通过 P1 整改："
                    "维持态回撤+勘误披露+其余三漂移行维持复确认）+B58 外审不通过判定折叠；"
                    "②ISSUE-P07-010 维持 OPEN 待风险裁决轮（共享数据族未闭风险）；③ISSUE-P07-006/009 等 OPEN 项维持；"
                    "④OPEN issues 维持")

MF_B59_NOTE = (" P09 round 6 (S-20261218-002, batch P09-B59): DEP-047 erratum-revert round - the B58 external review "
    "(NOT PASS, P1) adjudicated the DEP-047 (github.com/shiena/ansicolor) upgrade as beyond evidence: the link-feature "
    "evidence is only goresym 1 / pclntab 1 (G2 exported overlap 1, G3 string fingerprint 1, both below the >=3 "
    "threshold) while the matrix itself recommended KEEP PACKAGE_PREFIX_PRESENT/B. Remediation: dependency_master.csv "
    "v4 (ART-P03-002) reverts the row to PACKAGE_PREFIX_PRESENT / version_confidence=B with the erratum disclosure "
    "rewritten in notes; the other 81 rows byte-untouched (042/067/075 stay upgraded on owned-symbol evidence "
    "42/10/2002; 065 stays ABSENT); go.mod/go.sum graph pins zero-touch (the 047 alignment direction is endorsed by "
    "the review); the matrix json/md stay at their discovery-timepoint bytes; the distribution moves 61/11/10 -> "
    "60/12/10. IT ISSUE-P07-002 gains an erratum paragraph in the resolution (stays CLOSED, no reopen): the closure's "
    "original anchor DEP-046 (exported overlap 82 real hits) is unaffected; ISSUE-P07-010 stays OPEN. The p03 "
    "validator (v4 zero-touch) re-run 11/11 PASS (the VAL-P03-002 rerun row; report ART-P03-008 v4->v5, distribution "
    "12/10/60); VR +VAL-P09-0026 (the erratum evidence). The B58 external-review rejection verdict folds (P1 = the "
    "DEP-047 upgrade beyond evidence; the three-drift-row upgrades and the ISSUE-P07-002 closure are endorsed). "
    "Registration (p09_b6 script ART-P09-0025): 2 file bumps + snapshot 036 v177->v178 (4253 rows, "
    "bump-before-snapshot) + VR VAL-P09-0026; FP/EVREG/MT/MM/FM zero-touch; terminal gate = p03 self-test + live run "
    "+ common/script self-test + --verify + bare validator + dual-tree gofmt + middleware whole-package -race x10 "
    "0 race + bare run + app full-module sweep no skip 35/35 ok 0 FAIL.")

BT_NAME = "P09 第六轮（勘误）：DEP-047 升级回撤（B58 外审 P1 整改）（MOD-011）"
BT_STRATEGY = ("勘误回撤轮：DEP-047（github.com/shiena/ansicolor）按 B58 外审 P1 回撤至 PACKAGE_PREFIX_PRESENT/B"
    "（链接特征证据仅 goresym 1/pclntab 1 未达 ≥3 阈值；矩阵 KEEP 事后看是对的）+其余 81 行逐字节零触碰"
    "（042/067/075 维持升级、065 维持 ABSENT）+IT ISSUE-P07-002 决议勘误段（保持 CLOSED）+p03 实跑 11/11（报告 v5）"
    "+B58 外审不通过折叠；占位纪律=零占位")
BT_INPUTS = ("tracking/csv/dependency_master.csv;analysis/dependencies/dep_feature_matrix.json;"
    "automation/validators/p03_validate_classification.py")
BT_OUTPUTS = ("tracking/csv/dependency_master.csv(v4);analysis/dependencies/p03_validation_report.json(v5);"
    "tracking/csv/issue_tracker.csv(ISSUE-P07-002 决议勘误段);tracking/csv/validation_results.csv(VAL-P09-0026)")
BT_CRITERIA = ("DEP-047 行 PACKAGE_PREFIX_PRESENT/B+勘误 notes；其余 81 行逐字节不动；p03 self-test+实跑 11/11 PASS "
    "分布 12/10/60；matrix json/md/go.mod/go.sum 零触碰 sha 对账；middleware 整包 -race 十轮 0 race+裸跑+app 全模块 "
    "sweep 无 skip 35/35 ok 0 FAIL（QIHOO_IDC=prod）+双树 gofmt；§12 零命中（形状串白名单 78 项）；本批 --verify PASS")
BT_NOTE = ("；P09-B59 第六轮（S-20261218-002）：开批+收口同轮（B22..B58 先例链）——勘误回撤（B58 外审 P1：DEP-047 "
    "升级超证据→PACKAGE_PREFIX_PRESENT/B）+IT 决议勘误段+报告 v5（分布 12/10/60）；functions_completed=0；门禁："
    "81 行零触碰+p03 11/11+整包 -race 十轮 0 race+裸跑+sweep 35/35+双树 gofmt；本批 --verify PASS")

PT_B59_NAME = BT_NAME
PT_B59_DESC = ("①勘误回撤：DEP-047（github.com/shiena/ansicolor）按 B58 外审 P1 回撤至 PACKAGE_PREFIX_PRESENT/B"
    "（链接特征证据仅 goresym 1/pclntab 1：G2 导出交集 1、G3 字符串指纹 1 未达 ≥3 阈值；矩阵 recommendation=KEEP "
    "事后看是对的；beego 口径前提=特征面充分本行不成立）；notes 勘误披露改写；其余 81 行逐字节不动"
    "（042/067/075 链接符号 42/10/2002 维持升级、065 维持 ABSENT）；分布 61/11/10→60/12/10；go.mod/go.sum/"
    "矩阵 json/md 发现时点字节零触碰 ②IT ISSUE-P07-002 决议追加勘误段（状态保持 CLOSED 不重开；原面锚 DEP-046 "
    "导出交集 82 命中实锚不受影响；ISSUE-P07-010 维持 OPEN）③p03 验证器 v4 零触碰 self-test+实跑 11/11 PASS"
    "（报告 ART-P03-008 v4→v5；VAL-P03-002 复跑行）；VR +VAL-P09-0026 ④B58 外审不通过判定折叠（P1=047 升级"
    "超证据；三漂移行维持与 002 收口判定外审认可）")
PT_B59_CRITERIA = BT_CRITERIA
PT_B59_NOTE = ("；P09-B59 第六轮（S-20261218-002）：开批收口同轮（B22..B58 先例链）；ISSUE-P07-002 保持 CLOSED"
    "（open_issue_ids 14 恒）；2 文件 bump（03-002 v4/03-008 v5）；functions_completed=0（FP 零行改动）")

SH_GOAL = "P09-B59 勘误轮：DEP-047 升级回撤（B58 外审 P1 整改）（MOD-011）"
SH_ROW_WORK = ("p09_b6_register.py 生产（ART-P09-0025 自注册，快照 v178@4253 行 0 drift，锚点 {T}，2 文件 bump，"
    "轮前裸验证器 drift=恰空集）；①勘误回撤：dependency_master.csv v4（ART-P03-002 v3→v4）——DEP-047"
    "（github.com/shiena/ansicolor）B58 升级回撤至 PACKAGE_PREFIX_PRESENT/version_confidence=B（外审 P1：链接特征"
    "证据仅 goresym 1/pclntab 1，G2 导出交集 1、G3 字符串指纹 1，均未达 ≥3 阈值；矩阵 recommendation=KEEP 事后看"
    "是对的；beego 口径前提=特征面充分本行不成立）；notes 勘误披露改写；其余 81 行逐字节不动（042/067/075 链接符号 "
    "42/10/2002 维持升级复确认、065 维持 ABSENT）；分布 61/11/10→60/12/10；go.mod/go.sum/矩阵 json/md 发现时点字节"
    "零触碰（047 图钉 2023 pin 对齐方向外审认可维持不动）；②IT ISSUE-P07-002 决议追加勘误段（状态保持 CLOSED 不重开；"
    "原面锚 DEP-046 导出交集 82 命中实锚不受影响；ISSUE-P07-010 维持 OPEN）；③p03 验证器 v4 零触碰 self-test+实跑 "
    "11/11 PASS（VAL-P03-002 复跑行；ART-P03-008 v4→v5 分布 12/10/60）；VR +VAL-P09-0026（勘误实证：047 证据计数"
    "引证+回撤对账+三漂移行维持复确认）；④B58 外审不通过判定折叠（P1=047 升级超证据；三漂移行维持与 002 收口判定"
    "外审认可）；⑤BT +P09-B59+PT +P09-B59+SH S-20261218-002（functions=0）+CK/MF 指针到 P09-B59+快照 036 v177→v178"
    "（4253 行）；⑥FP 零行改动（P02-002 恒 v92）；⑦§12 形状串白名单 78 项沿用零新增+新增文本全量零命中；⑧终门："
    "p03 self-test+实跑+common/本脚本 self-test+--verify+裸验证器+双树 gofmt+middleware 整包 -race 十轮 0 race+"
    "裸跑+app 全模块 sweep 无 skip 35/35 ok 0 FAIL（QIHOO_IDC=prod 进程级注入）")
SH_ROW_ARTS = ("ART-P09-0025（本脚本 REGISTRATION_SCRIPT）；2 文件 bump（03-002 v4/03-008 v5）；ART-P06-036 v178"
    "（快照重生成）；BT +P09-B59；PT +P09-B59；issue_tracker ISSUE-P07-002 决议勘误段；validation_results "
    "VAL-P09-0026+VAL-P03-002 复跑行")
SH_ROW_NOTES = ("开批+收口同轮（B22..B58 先例链）；勘误轮零生产改动（reconstruction/ 零触碰）；ISSUE-P07-002 保持 "
    "CLOSED（open_issue_ids 14 恒）；functions_completed=0（FP 零行改动）；2 文件 bump+1 自注册行（轮前裸验证器 "
    "drift=恰空集）；锚点 {T}；036 v178")

SELF_DESC = ("P09-B59 勘误轮登记脚本（import p07_register_common）：①dependency_master.csv v3→v4（ART-P03-002）——"
    "DEP-047（github.com/shiena/ansicolor）按 B58 外审 P1 回撤至 PACKAGE_PREFIX_PRESENT/version_confidence=B"
    "（链接特征证据仅 goresym 1/pclntab 1：G2 导出交集 1、G3 字符串指纹 1 均未达 ≥3 阈值；矩阵 recommendation=KEEP "
    "事后看是对的；beego 口径前提不成立）、notes 勘误披露改写，其余 81 行逐字节零触碰（042/067/075 链接符号 "
    "42/10/2002 维持升级、065 维持 ABSENT），分布 61/11/10→60/12/10；go.mod/go.sum/矩阵 json/md 发现时点字节零触碰"
    "（本轮不碰 reconstruction/ 任何文件）；②IT ISSUE-P07-002 resolution 追加勘误段（状态保持 CLOSED 不重开；"
    "原面锚=DEP-046 82 命中实锚不受影响；open_issue_ids 14 恒）；③p03 验证器（v4 零触碰）self-test+实跑 11/11 PASS："
    "报告 ART-P03-008 v4→v5（分布 12/10/60）+VAL-P03-002 复跑行随写；④VR +VAL-P09-0026（勘误实证）；⑤B58 外审"
    "不通过判定折叠（MF/SH/CK）；⑥CK/MF 指针到 P09-B59、status 恒 P09_IN_PROGRESS；⑦BT +P09-B59+PT +P09-B59+SH "
    "S-20261218-002（functions=0）+快照 036 v177→v178（4253 行，bump-before-snapshot）；⑧FP/EVREG/MT/MM/FM 零行"
    "改动（P02-002 恒 v92）；⑨§12：形状串白名单 78 项沿用零新增+新增文本全量零命中；⑩终门（事务内顺序）：p03 "
    "self-test+实跑→common --self-test→本脚本 --self-test→--verify→裸验证器→双树 gofmt→QIHOO_IDC=prod middleware "
    "整包 -race -count=1 十轮 0 race+裸跑一轮+app 全模块 sweep 不带 skip（恰 35 ok 0 FAIL）；GOTOOLCHAIN=go1.21.5 "
    "由本脚本注入全部 go 子进程；⑪事务=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言；自带 "
    "--self-test/--verify；严禁并发")

DEPCSV_B59_SUFFIX = ("；v4（P09-B59/S-20261218-002）：勘误回撤轮——DEP-047（shiena/ansicolor）按 B58 外审 P1 回撤至 "
    "PACKAGE_PREFIX_PRESENT/version_confidence=B（链接特征证据仅 goresym 1/pclntab 1：G2 导出交集 1、G3 字符串"
    "指纹 1 未达 ≥3 阈值；矩阵 recommendation=KEEP 事后看是对的；beego 口径前提=特征面充分本行不成立）；其余 81 行"
    "逐字节不动（042/067/075 链接符号 42/10/2002 维持升级、065 维持 ABSENT）；分布 61/11/10→60/12/10；go.mod 图钉 "
    "2023 pin 对齐维持不动（外审认可）")
REPORT_B59_SUFFIX = ("；v5（P09-B59/S-20261218-002，VAL-P03-002 实跑）：V6 分布随 DEP-047 勘误回撤更新为 "
    "VERSION_FEATURE_CONFIRMED=60（PRESENT 12/ABSENT 10），11 检查全 PASS；确定性重生成；验证器 v4 零触碰")

VR_ENV_INREPO = "linux/python3 -I / go1.21.5；真仓直跑实测（事务内终门顺序跑）"
VR_ROWS_SPEC = (
    ("VAL-P09-0026", "UNIT_TEST", ART_DEPCSV,
     "DEP-047 勘误回撤实证（B58 外审 P1 整改）",
     "047 证据计数引证（goresym 1/pclntab 1、G2 交集 1、G3 命中 1，均<3）+回撤对账+其余三漂移行维持复确认",
     "矩阵发现时点字节 DEP-047 行引证：owned_symbols goresym=1/pclntab=1、G2 导出交集 1、G3 字符串命中 1"
     "（均未达 ≥3 阈值）、recommendation=KEEP PACKAGE_PREFIX_PRESENT/B；回撤后 dependency_master v4 该行 "
     "PACKAGE_PREFIX_PRESENT/version_confidence=B+勘误 notes，82 行分布 CONFIRMED 60/PRESENT 12/ABSENT 10；"
     "其余三漂移行 042/067/075 owned 符号 42/10/2002 维持升级复确认+DEP-065 维持 ABSENT；矩阵 json/md/go.mod/"
     "go.sum 零触碰 sha 对账；p03 验证器（v4 零触碰）实跑 11/11 PASS 报告 v5", VR_ENV_INREPO),
)

BUMP_FACES = (
    (ART_DEPCSV, DEPCSV, "4", DEPCSV_B59_SUFFIX),
    (ART_REP, P03REP, "5", REPORT_B59_SUFFIX),
)
B59_ZT_FACES = (
    (ART_GO_MOD, GO_MOD, "8"),
    (ART_GO_SUM, GO_SUM, "5"),
    (ART_W46_TEST, W46_TEST_REL, "5"),
    (ART_VAL, P03VAL, "4"),
    (ART_MX_SCRIPT, MATRIX_SCRIPT, "1"),
    (ART_MX_JSON, MATRIX_JSON, "1"),
    (ART_MX_MD, MATRIX_MD, "1"),
)

T_ANCHOR_CHECK = [ANCHOR]


# ------------------------------ builders --------------------------------------

def build_registry(ar0, T):
    """2 in-place bumps + the self row (3 rows touched, final 4253)."""
    out = [r[:] for r in ar0]
    for aid, rel, pre, sfx in (
            (ART_DEPCSV, DEPCSV, "3", DEPCSV_B59_SUFFIX),
            (ART_REP, P03REP, "4", REPORT_B59_SUFFIX)):
        blob = open(f"{ROOT}/{rel}", encoding="utf-8").read()
        out = common.bump_in_place_row(out, aid, rel, T, blob, sfx, pre,
                                       SESSION, tag=f"bump-{aid}")
    selfrow = common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P09-0024")
    return common.append_registry_row(out, selfrow, tag="reg-self")


def dep_col(dep_rows, name):
    i = dep_rows[0].index(name)
    return i


def dep_status_counter(dep_rows):
    c = dep_col(dep_rows, "binary_match_status")
    return Counter(r[c] for r in dep_rows[1:])


def build_dep047(dep_rows):
    """DEP-047 single-row revert: cols 5/6/14 only, the other 81 rows untouched."""
    out = [r[:] for r in dep_rows]
    if len(out) < 2 or len(out[0]) != 15:
        sys.exit("FATAL: dependency_master shape drifted")
    i = common.find_row(out, 0, DEP047_ID, "dep-047")
    r = out[i]
    if r[1] != DEP047_MODULE or r[2] != DEP047_PIN or r[9] != "1" \
            or r[12] != "PATH_PREFIX_MATCH_ONLY":
        sys.exit(f"PRE-WRITE REFUSAL: dep-047 identity cols drifted "
                 f"({r[1]!r}/{r[2]!r}/{r[9]!r}/{r[12]!r})")
    if DEP047_SPENT_MARK in (r[14] or ""):
        sys.exit("PRE-WRITE REFUSAL: dep-047 already carries the erratum note (spent)")
    if r[5] != "A" or r[6] != "VERSION_FEATURE_CONFIRMED" \
            or r[14] != DEP047_NOTE_B58:
        sys.exit(f"PRE-WRITE REFUSAL: dep-047 not at the B58 upgraded state "
                 f"({r[5]!r}/{r[6]!r}/notes-len-{len(r[14] or '')})")
    r[5] = "B"
    r[6] = "PACKAGE_PREFIX_PRESENT"
    r[14] = DEP047_NOTE_B59
    for j, (a, b) in enumerate(zip(dep_rows[1:], out[1:]), 1):
        if j == i:
            if a[:5] != b[:5] or a[7:14] != b[7:14]:
                sys.exit("FATAL: dep-047 moved beyond the 5/6/14 col shape")
            continue
        if a != b:
            sys.exit(f"FATAL: dep row {a[0]} modified outside the revert scope")
    return out, i


def build_it(it_rows, T):
    """ISSUE-P07-002: append the erratum paragraph to the resolution in place
    (stays CLOSED, no new rows)."""
    out = [r[:] for r in it_rows]
    i = common.find_row(out, 0, "ISSUE-P07-002", "it-002")
    r = out[i]
    if len(r) != 17:
        sys.exit("FATAL: it: col mismatch (expected 17)")
    if IT_002_ERRATUM in (r[12] or ""):
        sys.exit("PRE-WRITE REFUSAL: it: ISSUE-P07-002 already carries the erratum (spent)")
    if r[8] != "CLOSED" or r[12] != IT_002_RESOLUTION_B58 \
            or r[15] != IT_002_UPDATED_PRE or r[16] != IT_002_CLOSED_PRE \
            or r[9] != IT_002_SESSION_PRE or r[14] != IT_002_CREATED_PRE:
        sys.exit(f"PRE-WRITE REFUSAL: it: ISSUE-P07-002 state drifted "
                 f"({r[8]!r}/{r[12][:40]!r}/{r[9]!r}/{r[15]!r}/{r[16]!r})")
    r[12] = r[12] + IT_002_ERRATUM
    r[15] = T
    r[16] = T
    return out


def build_pt(pt_rows, T):
    row = ["P09-B59", "P09", PT_B59_NAME, PT_B59_DESC, "P09-B58", "P1_HIGH",
           "COMPLETED", "AI", BATCH, BT_INPUTS, BT_OUTPUTS, PT_B59_CRITERIA,
           T, T, PT_B59_NOTE]
    assert len(row) == 15
    return common.append_row(pt_rows, row, want_tail_id="P09-B58", tag="pt-b59")


def build_bt(bt_rows):
    row = [BATCH, "MOD-011", BT_NAME, BT_STRATEGY, "", "0", "P1_HIGH",
           "P09-B58", "2", "2", "COMPLETED", SESSION,
           BT_INPUTS, BT_OUTPUTS, BT_CRITERIA, BT_NOTE]
    assert len(row) == 16
    return common.append_row(bt_rows, row, want_tail_id="P09-B58", tag="bt-b59")


def build_ck(c, T):
    new_c = common.checkpoint_update(
        c,
        {"last_session_id": SESSION,
         "last_checkpoint_time": T,
         "current_batch_id": BATCH,
         "last_completed_task_id": BATCH,
         "next_session_plan": CK_B59_NEXT_PLAN},
        want={"status": MF_STATUS,
              "current_phase": MF_STATUS,
              "current_module_id": "MOD-011",
              "current_batch_id": "P09-B58",
              "last_completed_task_id": "P09-B58",
              "last_session_id": PREV_SESSION,
              "last_checkpoint_time": PREV_ANCHOR,
              "next_session_plan": CK_B58_NEXT_PLAN},
        notes_append=CK_B59_NOTE,
        notes_spent_marker=CK_B59_PREFIX,
        notes_guard_prefix=CK_B58_PREFIX,
        tag="ck")
    if CK_B57_PREFIX not in new_c["notes"]:
        sys.exit("PRE-WRITE REFUSAL: ck: the B57 (2-hop) paragraph missing")
    if new_c["open_issue_ids"] != EXPECTED_OPEN:
        sys.exit(f"PRE-WRITE REFUSAL: ck: open_issue_ids shape drifted "
                 f"({new_c['open_issue_ids']})")
    return new_c


def build_mf(m, T):
    if MF_B57_PREFIX not in m.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: mf: the B57 (2-hop) paragraph missing")
    return common.manifest_update(
        m, MF_B59_NOTE, MF_B59_PREFIX, MF_B58_PREFIX,
        status_expect=MF_STATUS, binary_id_expect=BINARY_ID, tag="mf")


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-18", SH_GOAL, "P09", BATCH, "",
           SH_ROW_WORK.replace("{T}", T), SH_ROW_ARTS, "0", "0", "0",
           "tracking/session/session_checkpoint.json", CK_B59_NEXT_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return common.append_row(sh_rows, row, want_tail_id=PREV_SESSION, tag="sh")


def build_vr(vr_rows, T):
    """vr_rows is the post-p03-run live table: the pre-round rows + exactly
    the VAL-P03-002 rerun row appended by the validator (tail)."""
    out = [r[:] for r in vr_rows]
    i2 = common.find_row(out, 0, "VAL-P06-002", "VAL-P06-002")
    r2 = out[i2]
    if SNAP178_FOLLOW in r2[15]:
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v178 marker already present")
    if not r2[15].endswith(SNAP177_FOLLOW) or SNAP176_FOLLOW not in r2[15] \
            or SNAP175_FOLLOW not in r2[15] or SNAP174_FOLLOW not in r2[15] \
            or SNAP173_FOLLOW not in r2[15] or SNAP172_FOLLOW not in r2[15]:
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 not at the v177 tail "
                 "(2-hop chain broken)")
    r2[14] = T
    r2[15] = r2[15] + SNAP178_FOLLOW
    prev = "VAL-P03-002"
    for vid, vtype, art, name, exp, act, env in VR_ROWS_SPEC:
        out = common.append_row(out, [vid, vtype, "ARTIFACT", art, name, env,
                                      BINARY_ID, "-", exp, act, "PASS", "-", "",
                                      art, T, "实测结果；真仓直跑"],
                                want_tail_id=prev, tag=f"vr-{vid}")
        prev = vid
    return out


def bump_snap_row(r36, snap_path, T):
    """036 in-place v+1 re-pin onto the regenerated snapshot bytes."""
    if r36[10] != "177" or (r36[13] or "").endswith(SNAP178_DESC) \
            or "（v178：P09-B59（S-20261218-002）" in (r36[13] or ""):
        sys.exit("PRE-WRITE REFUSAL: snap: 036 not at the v177 pre-state (target spent)")
    r = r36[:]
    r[8] = str(os.path.getsize(snap_path))
    r[9] = common.sha256(snap_path)
    r[10] = "178"
    r[11] = T
    r[12] = SESSION
    r[13] = r[13] + SNAP178_DESC
    r[14] = "VERIFIED"
    return r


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


def _face_ok(r, rel, want_v, bb):
    return (r is not None and r[10] == want_v and r[6] == rel
            and r[9] == hashlib.sha256(bb).hexdigest()
            and r[8] == str(len(bb)))


def deliverable_findings():
    """Dual-state mechanical sweep: pre = post-B58 terminal (p09_b5 self row
    tail, v177 snapshot, DEP-047 upgraded); post = this round's terminal."""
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
                    or r[6] != rel \
                    or (r[13] or "").endswith(sfx) \
                    or r[9] != hashlib.sha256(bb).hexdigest() \
                    or r[8] != str(len(bb)):
                out.append(f"pre: {aid} not at the v{int(want_v) - 1} reg==disk state")
    for aid, rel, want_v in B59_ZT_FACES + ZERO_TOUCH_FACES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            out.append(f"zero-touch face drifted: {aid}")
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
            if r2[8] != "CLOSED" or r2[12] != IT_002_RESOLUTION_B58 + IT_002_ERRATUM \
                    or r2[15] != T_ANCHOR_CHECK[0] or r2[16] != T_ANCHOR_CHECK[0] \
                    or r2[9] != IT_002_SESSION_PRE or r2[14] != IT_002_CREATED_PRE:
                out.append("post: ISSUE-P07-002 not at the CLOSED+erratum state")
        else:
            if r2[8] != "CLOSED" or r2[12] != IT_002_RESOLUTION_B58 \
                    or r2[15] != IT_002_UPDATED_PRE or r2[16] != IT_002_CLOSED_PRE \
                    or r2[9] != IT_002_SESSION_PRE or r2[14] != IT_002_CREATED_PRE:
                out.append("pre: ISSUE-P07-002 not at the B58 CLOSED state")
        if r10[8] != "OPEN" or r10[16] != "" \
                or r10[15] != IT_010_UPDATED \
                or not (r10[12] or "").startswith("【S-20261217-004 勘误重开】"):
            out.append("ISSUE-P07-010 moved off the B57 OPEN errata state")
    bt = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(bt, 16, "batch_tasks(findings)")
    if len(bt) - 1 != (BT_ROWS_PRE + 1 if post else BT_ROWS_PRE) \
            or not bt or not bt[-1] \
            or bt[-1][0] != (BATCH if post else "P09-B58") \
            or bt[-1][10] != "COMPLETED":
        out.append("batch_tasks tail drifted")
    pt = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(pt, 15, "project_tasks(findings)")
    if len(pt) - 1 != (PT_ROWS_PRE + 1 if post else PT_ROWS_PRE) \
            or not pt or not pt[-1] \
            or pt[-1][0] != (BATCH if post else "P09-B58"):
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
        want_last = "VAL-P09-0026" if post else "VAL-P09-0025"
        if len(vr) - 1 != (VR_ROWS_FINAL if post else VR_ROWS_PRE) \
                or not vr or not vr[-1] or vr[-1][0] != want_last:
            out.append(f"validation_results tail/size not at {want_last}")
        _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
        if len(_v2) == 1:
            want_follow = SNAP178_FOLLOW if post else SNAP177_FOLLOW
            if not _v2[0][15].endswith(want_follow) \
                    or _v2[0][14] != (T_ANCHOR_CHECK[0] if post else PREV_ANCHOR):
                out.append(f"VAL-P06-002 not at the {want_follow[:14]} tail")
            if SNAP177_FOLLOW not in _v2[0][15] \
                    or SNAP176_FOLLOW not in _v2[0][15] \
                    or SNAP175_FOLLOW not in _v2[0][15] \
                    or SNAP174_FOLLOW not in _v2[0][15] \
                    or SNAP173_FOLLOW not in _v2[0][15] \
                    or SNAP172_FOLLOW not in _v2[0][15]:
                out.append("VAL-P06-002 2-hop chain broken (v172..v177 marker lost)")
        _b58 = [x for x in vr[1:] if x and x[0] in ("VAL-P09-0023", "VAL-P09-0024", "VAL-P09-0025")]
        if [x[0] for x in _b58] != ["VAL-P09-0023", "VAL-P09-0024", "VAL-P09-0025"] \
                or any(x[10] != "PASS" or x[14] != PREV_ANCHOR for x in _b58):
            out.append("the B58 VAL-P09-0023..0025 rows missing/not-PASS/drifted")
        if post:
            _v26 = [x for x in vr[1:] if x and x[0] == "VAL-P09-0026"]
            if len(_v26) != 1 or _v26[0][10] != "PASS" \
                    or _v26[0][14] != T_ANCHOR_CHECK[0]:
                out.append("post: the VAL-P09-0026 row missing/not-PASS")
            _p3 = [x for x in vr[1:] if x and x[0] == "VAL-P03-002"
                   and x[14] == T_ANCHOR_CHECK[0]]
            if len(_p3) != 1 or _p3[0][10] != "PASS":
                out.append("post: the VAL-P03-002 rerun row missing/drifted")
        else:
            if any(x and x[0] == "VAL-P09-0026" for x in vr[1:]):
                out.append("pre: the VAL-P09-0026 row already present")
            if any(x and x[0] == "VAL-P03-002" and x[14] == T_ANCHOR_CHECK[0]
                   for x in vr[1:]):
                out.append("pre: the VAL-P03-002 rerun row at the round anchor "
                           "already present")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None:
        out.append("the snapshot row missing")
    else:
        want_v = "178" if post else "177"
        want_desc = SNAP178_DESC if post else SNAP177_DESC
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
    dcr = common.read_csv(f"{ROOT}/{DEPCSV}")
    common.assert_cols(dcr, 15, "dependency_master(findings)")
    dst = dict(dep_status_counter(dcr))
    if dst != (DEP_DIST_POST if post else DEP_DIST_PRE):
        out.append(f"dependency_master status distribution drifted: {dst}")
    i47 = [x for x in dcr[1:] if x and x[0] == DEP047_ID]
    if len(i47) != 1:
        out.append("DEP-047 row missing/duplicated")
    else:
        r47 = i47[0]
        if r47[1] != DEP047_MODULE or r47[2] != DEP047_PIN \
                or r47[9] != "1" or r47[12] != "PATH_PREFIX_MATCH_ONLY":
            out.append("DEP-047 identity cols drifted")
        elif post:
            if r47[5] != "B" or r47[6] != "PACKAGE_PREFIX_PRESENT" \
                    or r47[14] != DEP047_NOTE_B59:
                out.append("post: DEP-047 not at the reverted state")
        else:
            if r47[5] != "A" or r47[6] != "VERSION_FEATURE_CONFIRMED" \
                    or r47[14] != DEP047_NOTE_B58:
                out.append("pre: DEP-047 not at the B58 upgraded state")
    return out


# ------------------------------- production -----------------------------------

def _go_env(idc=None):
    env = dict(os.environ, GOTOOLCHAIN="go1.21.5")
    if idc:
        env["QIHOO_IDC"] = idc
    return env


def _read_text(rel):
    return open(f"{ROOT}/{rel}", encoding="utf-8").read()


def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"P09-B59 anchor {ANCHOR}")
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
        hits.append("artifact_registry: ART-P09-0025 already present")
    for aid, want_v, label in ((ART_DEPCSV, "4", "ART-P03-002 already at v4"),
                               (ART_REP, "5", "ART-P03-008 already at v5"),
                               (SNAP_ROW, "178", "ART-P06-036 already at v178")):
        r = byid.get(aid)
        if r is not None and r[10] == want_v:
            hits.append(f"artifact_registry: {label}")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_B59_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: the P09-B59 paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_B59_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: the P09-B59 paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-20:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    if any(r and r[0] == "VAL-P09-0026" for r in _vr0[1:]):
        hits.append("validation_results: VAL-P09-0026 row already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP178_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v178 marker already present")
    if any(r and r[0] == "VAL-P03-002" and r[14] == T for r in _vr0[1:]):
        hits.append("validation_results: the VAL-P03-002 rerun row at the round "
                    "anchor already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0 = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0, 16, "batch_tasks(guard)")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        hits.append("batch_tasks: P09-B59 row already present")
    _pt0 = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0, 15, "project_tasks(guard)")
    if any(r and r[0] == BATCH for r in _pt0[1:]):
        hits.append("project_tasks: P09-B59 row already present")
    _it0 = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(_it0, 17, "issue_tracker(guard)")
    if any(r and r[0] == "ISSUE-P07-002" and IT_002_ERRATUM in (r[12] or "")
           for r in _it0[1:]):
        hits.append("issue_tracker: ISSUE-P07-002 already carries the erratum")
    _dep0 = common.read_csv(f"{ROOT}/{DEPCSV}")
    common.assert_cols(_dep0, 15, "dependency_master(guard)")
    if any(r and len(r) == 15 and DEP047_SPENT_MARK in (r[14] or "")
           for r in _dep0[1:]):
        hits.append("dependency_master: the DEP-047 erratum note already present")
    r36g = byid.get(SNAP_ROW)
    if r36g is not None and r36g[10] == "178":
        hits.append("artifact_registry: ART-P06-036 already at v178")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != MF_STATUS \
            or _ck0.get("current_phase") != MF_STATUS \
            or _ck0.get("current_batch_id") != "P09-B58" \
            or _ck0.get("current_module_id") != "MOD-011" \
            or _ck0.get("last_completed_task_id") != "P09-B58" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-B58 state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the B58 base")
    if _ck0.get("next_session_plan") != CK_B58_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    _ckn = _ck0.get("notes", "")
    if CK_B59_PREFIX in _ckn or CK_B58_PREFIX not in _ckn \
            or CK_B57_PREFIX not in _ckn:
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted (2-hop chain)")
    if _ck0.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit("PRECONDITION REFUSAL: checkpoint open_issue_ids drifted "
                 "(want the 14-id post-B58 list)")
    if _mf0.get("status") != MF_STATUS or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    _mfn = _mf0.get("notes", "")
    if MF_B59_PREFIX in _mfn or MF_B58_PREFIX not in _mfn \
            or MF_B57_PREFIX not in _mfn:
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted (2-hop chain)")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={(ar0[-1][0] if ar0 and ar0[-1] else None)!r})")
    for aid, rel, want_v in ZERO_TOUCH_FACES + B59_ZT_FACES:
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
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{int(want_v) - 1} "
                     "reg==disk pre-state")
    _mxpre = json.load(open(f"{ROOT}/{MATRIX_JSON}", encoding="utf-8"))
    _ms0 = _mxpre.get("summary") or {}
    if len(_ms0.get("g1_drift_rows") or []) != 5 or len(_ms0.get("fatal_inconsistencies") or []) != 5 \
            or _ms0.get("recommend_upgrade") != 57 or _ms0.get("rows") != 82 \
            or _ms0.get("absent_rows") != 10:
        sys.exit(f"PRECONDITION REFUSAL: matrix not at the discovery-timepoint face: "
                 f"{json.dumps(_ms0, ensure_ascii=False)[:400]}")
    _mx47 = [r for r in _mxpre["rows"] if r["dependency_id"] == DEP047_ID]
    if len(_mx47) != 1:
        sys.exit("PRECONDITION REFUSAL: DEP-047 missing from the matrix")
    _m47 = _mx47[0]
    if _m47.get("owned_symbols_goresym") != 1 or _m47.get("owned_symbols_pclntab") != 1 \
            or (_m47.get("g2_symbol_gate") or {}).get("binary_exported_names") != 1 \
            or (_m47.get("g3_string_gate") or {}).get("hit_count") != 1 \
            or (_m47.get("recommendation") or {}).get("action") != "KEEP" \
            or (_m47.get("recommendation") or {}).get("binary_match_status") != "PACKAGE_PREFIX_PRESENT" \
            or (_m47.get("recommendation") or {}).get("version_confidence") != "B" \
            or "G2/G3 below threshold: exported overlap 1, string hits 1" \
            not in ((_m47.get("recommendation") or {}).get("note") or ""):
        sys.exit("PRECONDITION REFUSAL: the matrix DEP-047 row is not the "
                 "1/1-below-threshold KEEP face the erratum cites")
    r036 = byid.get(SNAP_ROW)
    if r036 is None or r036[10] != "177" \
            or not (r036[13] or "").endswith(SNAP177_DESC):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v177 pin")
    snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if snap0.get("rows_total") != SNAP_ROWS_PRE or snap0.get("result") != "PASS" \
            or snap0.get("executed_at") != r036[11] or r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(SNAP177_FOLLOW) \
            or SNAP176_FOLLOW not in _v2m[0][15] \
            or SNAP175_FOLLOW not in _v2m[0][15] \
            or SNAP174_FOLLOW not in _v2m[0][15] \
            or SNAP173_FOLLOW not in _v2m[0][15] \
            or SNAP172_FOLLOW not in _v2m[0][15]:
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v177 tail state")
    if len(_vr0) - 1 != VR_ROWS_PRE or not _vr0 or not _vr0[-1] \
            or _vr0[-1][0] != "VAL-P09-0025":
        sys.exit("PRECONDITION REFUSAL: validation_results rows/tail drifted")
    _b58vr = [x for x in _vr0[1:] if x[0] in ("VAL-P09-0023", "VAL-P09-0024", "VAL-P09-0025")]
    if [x[0] for x in _b58vr] != ["VAL-P09-0023", "VAL-P09-0024", "VAL-P09-0025"] \
            or any(x[10] != "PASS" or x[14] != PREV_ANCHOR for x in _b58vr):
        sys.exit("PRECONDITION REFUSAL: the B58 VAL-P09-0023..0025 rows drifted")
    if len(_it0) - 1 != IT_ROWS_PRE or not _it0 or not _it0[-1] \
            or _it0[-1][0] != "ISSUE-P09-001" or _it0[-1][8] != "CLOSED":
        sys.exit("PRECONDITION REFUSAL: issue_tracker tail drifted")
    _i002 = [r for r in _it0[1:] if r and r[0] == "ISSUE-P07-002"]
    if len(_i002) != 1 or _i002[0][8] != "CLOSED" \
            or _i002[0][12] != IT_002_RESOLUTION_B58 \
            or _i002[0][9] != IT_002_SESSION_PRE \
            or _i002[0][14] != IT_002_CREATED_PRE \
            or _i002[0][15] != IT_002_UPDATED_PRE \
            or _i002[0][16] != IT_002_CLOSED_PRE:
        sys.exit("PRECONDITION REFUSAL: ISSUE-P07-002 not at the B58 CLOSED state")
    _i010 = [r for r in _it0[1:] if r and r[0] == "ISSUE-P07-010"]
    if len(_i010) != 1 or _i010[0][8] != "OPEN" or _i010[0][16] != "" \
            or _i010[0][15] != IT_010_UPDATED \
            or not (_i010[0][12] or "").startswith("【S-20261217-004 勘误重开】"):
        sys.exit("PRECONDITION REFUSAL: ISSUE-P07-010 not at the B57 OPEN errata state")
    _ev0 = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(_ev0, 13, "evidence_registry(pre)")
    if len(_ev0) - 1 != EVREG_ROWS or not _ev0 or not _ev0[-1] \
            or _ev0[-1][0] != "EV-P06-752":
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    if len(_pt0) - 1 != PT_ROWS_PRE or not _pt0 or not _pt0[-1] \
            or _pt0[-1][0] != "P09-B58":
        sys.exit("PRECONDITION REFUSAL: project_tasks drifted")
    if len(_bt0) - 1 != BT_ROWS_PRE or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != "P09-B58" or _bt0[-1][10] != "COMPLETED":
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
    # go.mod / go.sum: the B58 aligned pins hold, zero-touch this round
    _gm0_txt = _read_text(GO_MOD)
    if any(ln not in _gm0_txt for ln in GO_MOD_PINS) \
            or any(ln in _gm0_txt for ln in GO_MOD_OLD_PINS):
        sys.exit("PRECONDITION REFUSAL: go.mod not at the B58 aligned pins")
    if len([x for x in open(f"{ROOT}/{GO_SUM}", encoding="utf-8").read().splitlines() if x]) != 487:
        sys.exit("PRECONDITION REFUSAL: go.sum not at 487 lines")
    # dependency_master pre-state: B58 face + the drift-row spot checks
    if len(_dep0) - 1 != 82:
        sys.exit(f"PRECONDITION REFUSAL: dependency_master row count drifted: "
                 f"{len(_dep0) - 1}")
    if dict(dep_status_counter(_dep0)) != DEP_DIST_PRE:
        sys.exit(f"PRECONDITION REFUSAL: dependency_master distribution drifted: "
                 f"{dict(dep_status_counter(_dep0))}")
    for r in _dep0[1:]:
        if not (r[14] or "").startswith("P09-B58 ") \
                or "（S-20261218-001）" not in r[14]:
            sys.exit(f"PRECONDITION REFUSAL: dep {r[0]} notes not at the B58 face")
    _r47 = [r for r in _dep0[1:] if r[0] == DEP047_ID][0]
    if _r47[5] != "A" or _r47[6] != "VERSION_FEATURE_CONFIRMED" \
            or _r47[14] != DEP047_NOTE_B58:
        sys.exit("PRECONDITION REFUSAL: DEP-047 not at the B58 upgraded state")
    for dep, (mod, ver) in DRIFT_KEEP.items():
        rr = [r for r in _dep0[1:] if r[0] == dep][0]
        if rr[1] != mod or rr[2] != ver or rr[5] != "A" \
                or rr[6] != "VERSION_FEATURE_CONFIRMED":
            sys.exit(f"PRECONDITION REFUSAL: drift-keep row {dep} not at the "
                     "B58 upgraded state")
    _r65 = [r for r in _dep0[1:] if r[0] == DRIFT_ABSENT[0]][0]
    if _r65[1] != DRIFT_ABSENT[1] or _r65[2] != DRIFT_ABSENT[2] \
            or _r65[5] != "B" or _r65[6] != "PACKAGE_ABSENT_IN_BINARY":
        sys.exit("PRECONDITION REFUSAL: DEP-065 not at the B58 ABSENT state")
    _r46 = [r for r in _dep0[1:] if r[0] == "DEP-046"][0]
    if _r46[5] != "A" or _r46[6] != "VERSION_FEATURE_CONFIRMED" \
            or "导出交集 82" not in _r46[14]:
        sys.exit("PRECONDITION REFUSAL: DEP-046 not at the 82-hit anchor state")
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
                 "— the disk plane must equal the B58 terminal byte-for-byte")
    for tree in (GOLEGO, APP):
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/{tree}"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean on {tree}: "
                     f"{r.stdout.strip()[:200]}")

    # ---- dry-run builders on the pre-state ----
    new_it = build_it(_it0, T)
    new_dep, _i047 = build_dep047(_dep0)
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
    bump_snap_row(byid[SNAP_ROW], f"{ROOT}/{SNAP}", T)
    common.scan_new_files("production", [os.path.abspath(__file__)],
                          extra_exclude=tuple(P09_SHAPE_ALLOWLIST)
                          + (BINARY_ID.split(":", 1)[1],))
    common.scan_new_record_texts(
        CK_B59_NOTE, MF_B59_NOTE, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES.replace("{T}", T), SH_ROW_ARTS, CK_B59_NEXT_PLAN,
        SNAP178_FOLLOW, SNAP178_DESC, SELF_DESC, BT_NAME, BT_STRATEGY,
        BT_INPUTS, BT_OUTPUTS, BT_CRITERIA, BT_NOTE, PT_B59_NAME, PT_B59_DESC,
        PT_B59_CRITERIA, PT_B59_NOTE, IT_002_ERRATUM, DEP047_NOTE_B59,
        DEP047_NOTE_B58, DEPCSV_B59_SUFFIX, REPORT_B59_SUFFIX,
        *(x[3] + x[4] + x[5] for x in VR_ROWS_SPEC))
    for rel in (MATRIX_SCRIPT, MATRIX_JSON, MATRIX_MD):
        if common.CRED_RE.search(_read_text(rel)):
            sys.exit(f"FATAL: §12 credential body present in {rel}")

    # ============ Transaction ============
    plane = [REG, SNAP, VR, IT, SH, CK, MF, BT, PT, FP, MT, MM, FM,
             "AGENTS.md", EVREG, DEPCSV, P03REP, P03VAL,
             GO_MOD, GO_SUM, MATRIX_SCRIPT, MATRIX_JSON, MATRIX_MD, W46_TEST_REL,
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
             SCRIPT_REL]
    plane += [rel for _, rel, _ in ZERO_TOUCH_FACES + B59_ZT_FACES]
    plane = sorted(set(f"{ROOT}/{x}" for x in plane))
    states = common.save_states(plane)
    try:
        # ---- (a) DEP-047 revert ----
        common.atomic_write(f"{ROOT}/{DEPCSV}", common.rows_to_bytes(new_dep))
        _dep1 = common.read_csv(f"{ROOT}/{DEPCSV}")
        common.assert_cols(_dep1, 15, "dependency_master(final)")
        if dict(dep_status_counter(_dep1)) != DEP_DIST_POST:
            sys.exit(f"FATAL: dependency_master post-revert distribution drifted: "
                     f"{dict(dep_status_counter(_dep1))}")
        # ---- (b) p03 validator self-test + live run (report v5 + VR rerun row) ----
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
        if _dist != DEP_DIST_POST:
            sys.exit(f"FATAL: p03 V6 distribution drifted: {_dist}")
        _vr1 = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr1) != len(_vr0) + 1 or _vr1[:-1] != _vr0:
            sys.exit("FATAL: p03 validator VR append shape unexpected")
        _trow = _vr1[-1]
        if _trow[0] != "VAL-P03-002" or _trow[10] != "PASS" or _trow[14] != T \
                or "P09-B58" not in _trow[15] \
                or not _trow[15].endswith("11/11 PASS"):
            sys.exit("FATAL: p03 validator VR row fields unexpected")
        # ---- (c) tracking planes ----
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
        for aid, rel in ((SELF_ART, SCRIPT_REL), (SNAP_ROW, SNAP)) \
                + tuple((a, r) for a, r, _, _ in BUMP_FACES):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: the pinned {aid} does not match the "
                         "on-disk bytes (盘面重算 mismatch)")
        for aid, rel, _ in ZERO_TOUCH_FACES + B59_ZT_FACES:
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}"):
                sys.exit(f"FATAL: the zero-touch face {aid} drifted")
        # ---- zero-touch integrity ----
        common.assert_zero_touch(states, [f"{ROOT}/{x}" for x in
            ("AGENTS.md", EVREG, FP, MT, MM, FM, P03VAL,
             GO_MOD, GO_SUM, MATRIX_SCRIPT, MATRIX_JSON, MATRIX_MD, W46_TEST_REL,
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
             "automation/scripts/p09_b5_register.py")]
            + [f"{ROOT}/{rel}" for _, rel, _ in ZERO_TOUCH_FACES + B59_ZT_FACES])
        for rel in (DEPCSV, P03REP, VR, IT, SH, CK, MF, BT, PT, REG, SNAP):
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
                        or _b2[15] != _a[15] + SNAP178_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v177 follow coupling")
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
                        or _b2[12] != _a[12] + IT_002_ERRATUM \
                        or _b2[13:15] != _a[13:15] \
                        or _b2[15] != T or _b2[16] != T:
                    sys.exit("FATAL: ZERO-TOUCH violated: ISSUE-P07-002 moved "
                             "beyond the erratum-append shape")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker pre-round "
                         f"row {_a[0]} modified")
        _dep_now = common.read_csv(f"{ROOT}/{DEPCSV}")
        if len(_dep_now) != len(_dep0):
            sys.exit("FATAL: dependency_master row count drifted")
        for _j, (_a, _b2) in enumerate(zip(_dep0, _dep_now)):
            if _j == 0:
                if _a != _b2:
                    sys.exit("FATAL: ZERO-TOUCH violated: dep header modified")
                continue
            if _j == _i047:
                if _b2[5] != "B" or _b2[6] != "PACKAGE_PREFIX_PRESENT" \
                        or _b2[14] != DEP047_NOTE_B59 \
                        or _b2[:5] != _a[:5] or _b2[7:14] != _a[7:14]:
                    sys.exit("FATAL: ZERO-TOUCH violated: DEP-047 moved beyond "
                             "the revert shape")
                continue
            if _a != _b2:
                sys.exit(f"FATAL: ZERO-TOUCH violated: dependency_master row "
                         f"{_a[0]} modified")
        f = deliverable_findings()
        if f:
            sys.exit("FATAL: deliverable findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))

        # ---- POST-WRITE TERMINAL GATE: strictly sequential ----
        for path, args, marker in (
                (f"{ROOT}/automation/scripts/p07_register_common.py",
                 ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--verify",), "P09B6 VERIFY PASS")):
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
                         f"VAL-P09-0026); rolling back all files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1",
                            "./internal/router/middleware/"],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        if t.returncode != 0 or "FAIL" in _tout or "ok  " not in t.stdout:
            sys.exit(f"FATAL: terminal gate failed (middleware bare run "
                     f"rc={t.returncode}, VR row VAL-P09-0026); rolling back all "
                     f"files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1", "-p", "1", "./..."],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        _ok_n = len([ln for ln in _tout.splitlines() if ln.startswith("ok ")])
        if t.returncode != 0 or "FAIL" in _tout or _ok_n != 35:
            sys.exit(f"FATAL: terminal gate failed (app sweep rc={t.returncode}, "
                     f"ok={_ok_n} want 35, VR row VAL-P09-0026); rolling back all "
                     f"files\n{_tout[-1200:]}")
    except BaseException:
        common.rollback(states)
        raise
    finally:
        os.chdir(os.path.abspath(os.path.dirname(__file__)))

    print("OK P09-B59 written with anchor " + T)
    print("  the P09 sixth round (erratum): DEP-047 reverted to "
          "PACKAGE_PREFIX_PRESENT/B per the B58 external-review P1 (link-feature "
          "evidence only goresym 1/pclntab 1: G2 exported overlap 1, G3 string "
          "fingerprint 1, both below the >=3 threshold; the matrix KEEP "
          "recommendation was right), the other 81 rows byte-untouched "
          "(042/067/075 stay upgraded on owned-symbol evidence 42/10/2002, 065 "
          "stays ABSENT), distribution 61/11/10 -> 60/12/10; zero production "
          "changes (reconstruction/, go.mod/go.sum, the matrix json/md all "
          "zero-touch); ISSUE-P07-002 resolution gained the erratum paragraph "
          "staying CLOSED (open_issue_ids 14 constant); the p03 validator "
          "(v4 zero-touch) re-ran 11/11 PASS (report v5, the VAL-P03-002 rerun "
          "row); VR +VAL-P09-0026; the B58 review-rejection verdict folded; "
          f"REG {REG_ROWS_PRE}->{FINAL_ROWS} (2 bumps + ART-P09-0025); "
          "BT/PT +P09-B59, SH S-20261218-002, snapshot 036 v178 (4253 rows PASS "
          "0 drift); FP/EVREG/MT/MM/FM zero-touch; the terminal gate ran -race "
          "x10 + bare + full-module sweep with NO skip, sequentially INSIDE the "
          "envelope")


# ------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the P09-B59 terminal state "
                 f"(rows={len(ar) - 1}, tail={(ar[-1][0] if ar and ar[-1] else None)!r})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    if self_row is None or self_row[12] != SESSION or self_row[6] != SCRIPT_REL \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)) or self_row[10] != "1":
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} reg==disk state")
    for aid, rel, want_v, sfx in BUMP_FACES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or not (r[13] or "").endswith(sfx) or r[12] != SESSION \
                or r[11] != T_ANCHOR_CHECK[0] \
                or r[9] != hashlib.sha256(bb).hexdigest() \
                or r[8] != str(len(bb)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} bumped state")
    for aid, rel, want_v in ZERO_TOUCH_FACES + B59_ZT_FACES:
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
    if r36 is None or r36[10] != "178" or not (r36[13] or "").endswith(SNAP178_DESC) \
            or r36[11] != T_ANCHOR_CHECK[0]:
        sys.exit("VERIFY FAIL: 036 not at v178")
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
            or ck.get("next_session_plan") != CK_B59_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint phase/batch/module pointers drifted")
    if ck.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit(f"VERIFY FAIL: open_issue_ids not at the 14 state "
                 f"({ck.get('open_issue_ids')})")
    if CK_B59_PREFIX not in ck.get("notes", "") \
            or CK_B58_PREFIX not in ck.get("notes", "") \
            or CK_B57_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    s59 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s59) != 1 or s59[0][4] != BATCH or s59[0][3] != "P09" \
            or s59[0][8] != "0" or s59[0][10] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS or mf.get("binary_id") != BINARY_ID \
            or MF_B59_PREFIX not in mf.get("notes", "") \
            or MF_B58_PREFIX not in mf.get("notes", "") \
            or MF_B57_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/P09-B59 paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    if len(vr) - 1 != VR_ROWS_FINAL or not vr or not vr[-1] \
            or vr[-1][0] != "VAL-P09-0026":
        sys.exit("VERIFY FAIL: validation_results rows/tail drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP178_FOLLOW) \
            or SNAP177_FOLLOW not in _v2[0][15] \
            or SNAP176_FOLLOW not in _v2[0][15] \
            or SNAP175_FOLLOW not in _v2[0][15] \
            or SNAP174_FOLLOW not in _v2[0][15] \
            or SNAP173_FOLLOW not in _v2[0][15] \
            or SNAP172_FOLLOW not in _v2[0][15]:
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v178 follow state")
    _v26 = [x for x in vr[1:] if x and x[0] == "VAL-P09-0026"]
    if len(_v26) != 1 or _v26[0][10] != "PASS" or _v26[0][14] != r36[11]:
        sys.exit("VERIFY FAIL: the VAL-P09-0026 row missing/not-PASS/drifted")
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
            or _i002v[0][12] != IT_002_RESOLUTION_B58 + IT_002_ERRATUM \
            or _i002v[0][15] != T_ANCHOR_CHECK[0] \
            or _i002v[0][16] != T_ANCHOR_CHECK[0]:
        sys.exit("VERIFY FAIL: ISSUE-P07-002 not at the CLOSED+erratum state")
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
    b2 = open(f"{ROOT}/{MOD040}", "rb").read()
    j = json.loads(b2.decode("utf-8"))
    if json.dumps(j, ensure_ascii=False, indent=2) != b2.rstrip(b"\n").decode("utf-8"):
        sys.exit("VERIFY FAIL: MOD-040 serialization caliber drifted")
    # production-face content invariants (zero-touch this round)
    gm = _read_text(GO_MOD)
    if any(ln not in gm for ln in GO_MOD_PINS) \
            or any(ln in gm for ln in GO_MOD_OLD_PINS):
        sys.exit("VERIFY FAIL: go.mod not at the B58 aligned pins")
    if len([x for x in open(f"{ROOT}/{GO_SUM}", encoding="utf-8").read().splitlines() if x]) != 487:
        sys.exit("VERIFY FAIL: go.sum not at 487 lines")
    dcr = common.read_csv(f"{ROOT}/{DEPCSV}")
    dst = dict(dep_status_counter(dcr))
    if dst != DEP_DIST_POST:
        sys.exit(f"VERIFY FAIL: dependency_master status distribution drifted: {dst}")
    _r47v = [r for r in dcr[1:] if r[0] == DEP047_ID][0]
    if _r47v[1] != DEP047_MODULE or _r47v[2] != DEP047_PIN or _r47v[5] != "B" \
            or _r47v[6] != "PACKAGE_PREFIX_PRESENT" or _r47v[9] != "1" \
            or _r47v[12] != "PATH_PREFIX_MATCH_ONLY" \
            or _r47v[14] != DEP047_NOTE_B59:
        sys.exit("VERIFY FAIL: DEP-047 not at the reverted row state")
    mx = json.load(open(f"{ROOT}/{MATRIX_JSON}", encoding="utf-8"))
    ms = mx.get("summary") or {}
    if len(ms.get("g1_drift_rows") or []) != 5 \
            or len(ms.get("fatal_inconsistencies") or []) != 5 \
            or ms.get("recommend_upgrade") != 57 or ms.get("rows") != 82 \
            or ms.get("absent_rows") != 10:
        sys.exit("VERIFY FAIL: matrix not at the discovery-timepoint face")
    _rep = json.load(open(f"{ROOT}/{P03REP}", encoding="utf-8"))
    if _rep.get("overall") != "PASS" \
            or (_rep.get("checks") or {}).get("V6_dependency_status_distribution") != DEP_DIST_POST:
        sys.exit("VERIFY FAIL: p03 report not at the v5 post-revert face")
    print("P09B6 VERIFY PASS: registry 4253 rows at the P09-B59 terminal state; "
          "2 bumped pins (dep csv v4/report v5) + ART-P09-0025 reg==disk; "
          "DEP-047 reverted to PACKAGE_PREFIX_PRESENT/B with the erratum note "
          "(distribution 60/12/10, the other 81 rows byte-untouched); "
          "ISSUE-P07-002 CLOSED with the erratum paragraph appended (open_issue_ids "
          "14 constant) and ISSUE-P07-010 kept OPEN; CK/MF pointers at P09-B59 with "
          "2-hop history intact; BT/PT +P09-B59, SH S-20261218-002, VR "
          "VAL-P09-0026 + the VAL-P03-002 rerun row; snapshot 036 v178 pins the "
          "on-disk PASS record (4253 rows 0 drift); FP/EVREG/MT/MM/FM/go.mod/go."
          "sum/matrix json+md/p03 validator zero-touch; matrix discovery face "
          "and the p03 v5 report invariants clean")


# --------------------------------- self-test ----------------------------------

def run_self_test():
    T = ANCHOR
    # ---- registry builder on synthetic rows (positive + spent negative) ----
    syn = [["h"] * 16]
    for aid, rel, pre in ((ART_DEPCSV, DEPCSV, "3"), (ART_REP, P03REP, "4")):
        syn.append([aid, "T", "B", "", "", "X", rel, "X", "0", "0" * 64,
                    pre, "2026-01-01T00:00:00Z", "S-OLD", "old", "VERIFIED", ""])
    syn2 = build_registry(syn, T)
    _b = {r[0]: r for r in syn2[1:]}
    assert len(syn2) - 1 == 2 + 1
    for aid, rel, want_v, sfx in BUMP_FACES:
        assert _b[aid][10] == want_v and _b[aid][13].endswith(sfx) \
            and _b[aid][12] == SESSION and _b[aid][11] == T \
            and _b[aid][9] == common.sha256(f"{ROOT}/{rel}") \
            and _b[aid][8] == str(os.path.getsize(f"{ROOT}/{rel}")), aid
    assert _b[SELF_ART][5] == "REGISTRATION_SCRIPT" and _b[SELF_ART][10] == "1" \
        and _b[SELF_ART][12] == SESSION and _b[SELF_ART][15] == "ART-P07-0048;ART-P09-0024"
    try:
        build_registry(syn2, T)
        sys.exit("SELF-TEST FAIL: the spent registry build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ---- dep-047 revert builder (positive + spent/drifted negatives) ----
    _dr = ["DEP-047", DEP047_MODULE, DEP047_PIN, "go1.21.5", "go_buildinfo",
           "A", "VERSION_FEATURE_CONFIRMED", "UNKNOWN", "UNKNOWN", "1", "0",
           "0", "PATH_PREFIX_MATCH_ONLY", "EV-P03-001;EV-P03-004", DEP047_NOTE_B58]
    _oth = ["DEP-999", "m/o", "v1.0.0", "", "", "B", "PACKAGE_PREFIX_PRESENT",
            "UNKNOWN", "UNKNOWN", "3", "3", "0", "PATH_PREFIX_MATCH_ONLY",
            "EV-X", "P09-B58 归因保留（S-20261218-001）：x"]
    _d2, _di = build_dep047([["h"] * 15, _oth, _dr])
    assert _d2[2][5] == "B" and _d2[2][6] == "PACKAGE_PREFIX_PRESENT" \
        and _d2[2][14] == DEP047_NOTE_B59 and _d2[1] == _oth and _di == 2
    assert _d2[2][9] == "1" and _d2[2][12] == "PATH_PREFIX_MATCH_ONLY" \
        and _d2[2][2] == DEP047_PIN
    try:
        build_dep047([["h"] * 15, _oth, _d2[2][:]])
        sys.exit("SELF-TEST FAIL: the spent dep-047 revert accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = _dr[:]
    _bad[6] = "PACKAGE_PREFIX_PRESENT"
    try:
        build_dep047([["h"] * 15, _oth, _bad])
        sys.exit("SELF-TEST FAIL: the wrong-status dep-047 revert accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = _dr[:]
    _bad[1] = "github.com/other"
    try:
        build_dep047([["h"] * 15, _oth, _bad])
        sys.exit("SELF-TEST FAIL: the drifted-identity dep-047 revert accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = _dr[:]
    _bad[14] = DEP047_NOTE_B58 + "x"
    try:
        build_dep047([["h"] * 15, _oth, _bad])
        sys.exit("SELF-TEST FAIL: the drifted-note dep-047 revert accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ---- IT erratum builder (positive + spent/wrong-state negatives) ----
    _it = [["h"] * 17,
           ["ISSUE-P07-002", "EVIDENCE_GAP", "t", "d", "", "MOD-007", "P2_MEDIUM",
            "MEDIUM", "CLOSED", IT_002_SESSION_PRE, "false", "ps",
            IT_002_RESOLUTION_B58, "DEP-046", IT_002_CREATED_PRE,
            IT_002_UPDATED_PRE, IT_002_CLOSED_PRE]]
    _it2 = build_it(_it, T)
    assert _it2[1][8] == "CLOSED" \
        and _it2[1][12] == IT_002_RESOLUTION_B58 + IT_002_ERRATUM \
        and _it2[1][15] == T and _it2[1][16] == T and len(_it2) == 2
    try:
        build_it(_it2, T)
        sys.exit("SELF-TEST FAIL: the spent IT erratum accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = [r[:] for r in _it]
    _bad[1][12] = IT_002_RESOLUTION_B58[:-1]
    try:
        build_it(_bad, T)
        sys.exit("SELF-TEST FAIL: the drifted-resolution IT erratum accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = [r[:] for r in _it]
    _bad[1][15] = "2026-01-01T00:00:00Z"
    try:
        build_it(_bad, T)
        sys.exit("SELF-TEST FAIL: the drifted-updated IT erratum accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ---- PT/BT builders (positive + duplicate negatives) ----
    _pt2 = build_pt([["h"] * 15, ["P09-B58"] + ["y"] * 14], T)
    assert _pt2[2][0] == BATCH and _pt2[2][1] == "P09" \
        and _pt2[2][6] == "COMPLETED" and _pt2[2][12] == T
    try:
        build_pt(_pt2, T)
        sys.exit("SELF-TEST FAIL: the duplicate PT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bt2 = build_bt([["h"] * 16, ["P09-B58", "MOD-011"] + ["y"] * 14])
    assert _bt2[2][0] == BATCH and _bt2[2][1] == "MOD-011" \
        and _bt2[2][10] == "COMPLETED"
    try:
        build_bt(_bt2)
        sys.exit("SELF-TEST FAIL: the duplicate BT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ---- CK builder (positive + drifted/missing-predecessor negatives) ----
    _ck = {"notes": "前文" + CK_B57_PREFIX + "中段" + CK_B58_PREFIX,
           "last_session_id": PREV_SESSION, "status": MF_STATUS,
           "current_phase": MF_STATUS, "current_batch_id": "P09-B58",
           "current_module_id": "MOD-011", "last_completed_task_id": "P09-B58",
           "last_checkpoint_time": PREV_ANCHOR,
           "next_session_plan": CK_B58_NEXT_PLAN,
           "open_issue_ids": list(EXPECTED_OPEN)}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), T)
    assert _ck2["last_session_id"] == SESSION \
        and _ck2["current_batch_id"] == BATCH \
        and _ck2["last_completed_task_id"] == BATCH \
        and _ck2["status"] == MF_STATUS \
        and _ck2["next_session_plan"] == CK_B59_NEXT_PLAN \
        and _ck2["open_issue_ids"] == EXPECTED_OPEN \
        and CK_B59_PREFIX in _ck2["notes"] and CK_B58_PREFIX in _ck2["notes"] \
        and CK_B57_PREFIX in _ck2["notes"]
    for k, v in (("next_session_plan", "drifted"),
                 ("current_batch_id", "P09-B99"),
                 ("open_issue_ids", ["ISSUE-P07-002"])):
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
    # ---- MF writer (positive + spent/wrong-status/missing-predecessor negatives) ----
    _mf = {"status": MF_STATUS, "binary_id": BINARY_ID,
           "notes": "lead" + MF_B57_PREFIX + "mid" + MF_B58_PREFIX}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), T)
    assert _mf2["status"] == MF_STATUS and _mf2["binary_id"] == BINARY_ID \
        and _mf2["notes"].endswith(MF_B59_NOTE)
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
              + SNAP174_FOLLOW + SNAP175_FOLLOW + SNAP176_FOLLOW
              + SNAP177_FOLLOW],
           ["VAL-P09-0025"] + ["x"] * 15,
           ["VAL-P03-002"] + ["x"] * 15]
    _vr2 = build_vr(_vr, T)
    assert _vr2[1][14] == T and _vr2[1][15].endswith(SNAP178_FOLLOW)
    assert [x[0] for x in _vr2[4:]] == [x[0] for x in VR_ROWS_SPEC]
    try:
        build_vr(_vr2, T)
        sys.exit("SELF-TEST FAIL: the duplicate VR rows accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = [r[:] for r in _vr]
    _bad[1][15] = "tail" + SNAP172_FOLLOW + SNAP178_FOLLOW
    try:
        build_vr(_bad, T)
        sys.exit("SELF-TEST FAIL: the broken-chain VR accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ---- snapshot 036 bump builder (positive + spent negative) ----
    import tempfile
    with tempfile.TemporaryDirectory() as _td:
        _sp = os.path.join(_td, "snap.json")
        open(_sp, "wb").write(b'{"rows_total": 4253}\n')
        _r36 = ["ART-P06-036", "T", "B", "", "", "X", SNAP, "JSON", "1", "0" * 64,
                "177", PREV_ANCHOR, PREV_SESSION, "old" + SNAP177_DESC, "VERIFIED", ""]
        _r36b = bump_snap_row(_r36[:], _sp, T)
        assert _r36b[10] == "178" and _r36b[11] == T and _r36b[12] == SESSION \
            and _r36b[13].endswith(SNAP178_DESC) \
            and _r36b[9] == hashlib.sha256(open(_sp, "rb").read()).hexdigest() \
            and _r36b[8] == str(os.path.getsize(_sp))
        try:
            bump_snap_row(_r36b[:], _sp, T)
            sys.exit("SELF-TEST FAIL: the spent snap bump accepted")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
    # ---- dep status counter ----
    _dc = dep_status_counter([["binary_match_status"] + ["h"] * 2,
                              ["VERSION_FEATURE_CONFIRMED", "x", "y"],
                              ["PACKAGE_PREFIX_PRESENT", "x", "y"],
                              ["PACKAGE_PREFIX_PRESENT", "x", "y"]])
    assert dict(_dc) == {"VERSION_FEATURE_CONFIRMED": 1, "PACKAGE_PREFIX_PRESENT": 2}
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
    _dep_live = common.read_csv(f"{ROOT}/{DEPCSV}")
    _r47l = [x for x in _dep_live[1:] if x and x[0] == DEP047_ID][0]
    if _post_live:
        assert _i002l[12] == IT_002_RESOLUTION_B58 + IT_002_ERRATUM \
            and _i002l[8] == "CLOSED", \
            "SELF-TEST FAIL: the post-state ISSUE-P07-002 resolution drifted"
        assert _r47l[6] == "PACKAGE_PREFIX_PRESENT" and _r47l[5] == "B" \
            and _r47l[14] == DEP047_NOTE_B59, \
            "SELF-TEST FAIL: the post-state DEP-047 row drifted"
    else:
        assert _i002l[12] == IT_002_RESOLUTION_B58 and _i002l[8] == "CLOSED", \
            "SELF-TEST FAIL: the pre-state ISSUE-P07-002 resolution drifted"
        assert _r47l[6] == "VERSION_FEATURE_CONFIRMED" and _r47l[5] == "A" \
            and _r47l[14] == DEP047_NOTE_B58, \
            "SELF-TEST FAIL: the pre-state DEP-047 row drifted"
    _gm = _read_text(GO_MOD)
    assert all(x in _gm for x in GO_MOD_PINS) \
        and not any(x in _gm for x in GO_MOD_OLD_PINS)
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
    for s in (CK_B59_NOTE, MF_B59_NOTE, BT_NOTE, PT_B59_NOTE, IT_002_ERRATUM,
              DEP047_NOTE_B59, DEP047_NOTE_B58, SELF_DESC, DEPCSV_B59_SUFFIX,
              REPORT_B59_SUFFIX, SNAP178_DESC, SH_ROW_WORK.replace("{T}", T),
              VR_ROWS_SPEC[0][5]):
        assert not common.CRED_RE.search(s) and not common.cred_shape_hits(s), \
            "SELF-TEST FAIL: a record text trips the §12 scan"
    print("SELF-TEST PASS: the P09-B59 face — the registry builder bumps the 2 "
          "pinned files (dep csv/report) recomputing size/sha and appends the "
          "self row, refusing the spent state; the dep-047 revert builder flips "
          "only cols 5/6/14 on the B58-upgraded row and refuses spent/wrong-"
          "status/drifted-identity/drifted-note input; the IT erratum builder "
          "appends to the B58 resolution keeping CLOSED and refuses spent/"
          "drifted input; the PT/BT/ck/mf/sh/vr builders pass synthetic "
          "positives and refuse spent/drifted/missing-predecessor/duplicate "
          "states (open_issue_ids held constant at the 14-id face); the 036 "
          "bump builder re-pins v177->v178 recomputing size/sha and refuses the "
          "spent state; the dep status counter reads the distribution; the "
          "deliverable sweep passes on the live bytes at either plane state; "
          "CK/MF/BT/PT/VR/IT/SH/FP/MT/MM/REG/DEPCSV live byte round-trips; the "
          "MOD-040.json serialization caliber pinned; sec.12 boundary "
          "positives/negatives with all 78 allowlist entries verified to trip "
          "the shape scan and the new record texts run clean")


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
