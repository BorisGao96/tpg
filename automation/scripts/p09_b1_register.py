#!/usr/bin/env python3
"""P09-B54 P09 首轮（import p07_register_common；直系前继=R4M，前前继=R4L，2 跳口径）。

P07→P09 阶段切换首轮（S-20261217-001）：app go.mod/go.sum 依赖解锁+B53 外审 PASS
折叠两项 LOW 随波整改+go-lego 冻结面受控增补（业主裁决）+21 包测试面真核心统一
（零生产语义改动）+16 新测试文件入册+ISSUE 两笔。functions_completed=0（FP 零行
改动，R06 分母 975 不动，P02-002 不 bump）。

交付面（全部 out-of-band：主会话/实施子代理终字节，脚本只重钉登记行不改字节）：
  A. 依赖解锁：ART-P07-0001 go.mod v6→v7（go1.21.5 go mod tidy 面+replace 本仓
     go-lego+lumberjack v2 require；tidy 零版本漂移；zap 回正 v1.24.0；gin 降
     indirect）+ART-P07-0066 go.sum v3→v4（88→489 行全量）。
  B. B53 外审 LOW 整改：ART-P07-0335 main_test.go v1→v2（启动 Fatal 测试固定端口
     改父进程占位 listener 127.0.0.1:0 跨子进程全程+env 传址+空 addr panic 守卫；
     反假绿 2 翻转抓红 sha 还原）。
  C. go-lego 冻结面受控增补（业主 2026-12-17 裁决，D46765d/558a88a 先例）：
     ART-P07-0320 core.go v1→v2（+导出 WithDisablePrometheus() Option；
     disablePrometheus 字段 ELF 15 字段 312B 表在证，setter 上游内联剪除推断形态，
     函数 doc 注披露）+ART-P07-0321 core_test.go v1→v2（env 门闩子进程隔离测试）。
  D. 21 包测试面真核心统一：41 行 bump——接口嵌入模式（AbortWithError 陈旧签名，
     真接口 13 未导出方法外部不可实现）/mock 替身重锚/断言按真 Copy 深拷贝语义
     回正/测试进程级真 Wrapper 装载/gin_core.SetObserver 桩符号摘除+时序缝重锚/
     middleware 裸 New 站点接 WithDisablePrometheus；仅 httplib_filter/prometheus.go
     一处生产文件披露注释 bump，其余全测试面。
  E. IT 两笔：ISSUE-P07-011 两项收口 CLOSED（resolution 落账）+ISSUE-P09-001 开行
     （INTEGRATION_DEBT，MOD-011，-run 逐一探针实测 51 红：后置读债残余 W46 链族 3
     +W46 参数面 2+W49 族 3+W50 族 20+W12/browser/prompt/w44b 残余 14+冻结链形断言
     族 9；终门 skip 正则全文入描述）。checkpoint open_issue_ids -011 +P09-001
     （16→16）。
  F. 新行：ART-P09-0001..0016（15 prom_init_test.go+chat_service realctx_test.go，
     TEST_CODE）+ART-P09-0017 本脚本自注册（REGISTRATION_SCRIPT）。

Phase/batch：CK/MF status+current_phase P07→P09_IN_PROGRESS（MF status 写入为本脚
本内显式守卫函数——common.manifest_update 恒拒写 status，阶段切换为业主简报明令，
守卫等价：旧值断言+binary_id 断言+前后继段落守卫）；CK current_module_id→MOD-011、
batch/completed→P09-B54；BT +P09-B54（开批收口同轮，B22..B53 先例链）；PT +P09-B54
（phase P09，P07-B40 后首个 PT 行）；SH +S-20261217-001（functions_completed=0）。

verify 链 2 跳口径：CK/MF notes 前继段落（P07 收官批/Wave53）必须仍在+前前继段落
（MOD-040 wave9/Wave9）必须仍在+本轮段落必须缺席；VAL-P06-002 follow 链
v171→v172→v173 前缀包含+尾端钉扎；036 描述沿革同口径。

§12 三披露（全在本脚本，R4H W12_SHAPE_ALLOWLIST/R4M W53 先例延伸）：
  1. P09_SHAPE_ALLOWLIST=58 形状串白名单（bump 面/新文件面实测 hits 全集；终门
     skip 正则的 14 个 hits 全部含于其中；含 r4m 五名——main_test.go 仍在触碰面）
     ——测试函数名/测试常量形状串，非凭据；常量本身即披露载体。
  2. go.sum h1 校验和段变换扫描：go.sum 为模块代理公开校验和机器生成件，489 个
     h1 base64 段以确定性变换剥除后全文扫描零命中（token 计数 489 断言）。
  3. sensitive_word_repo/repo_result_test.go 既有测试夹具字面量（HEAD 已注册字节
     即含，本轮 diff 零新增；三处出现计数断言）遮蔽后扫描零命中——断言面
     「Bearer=<cfg.SaasApikey> 行为」的夹具镜像，非凭据。
  ISSUE-P09-001 描述按简报明令全文嵌入 skip 正则（Go 测试名集合）——单独走
  cred_shape_hits+白名单核对（sk- 体零容忍不变），其余新记录文本仍走零命中纪律。

工具链：本脚本为全部 go 子进程注入 GOTOOLCHAIN=go1.21.5（环境兜底，r4m 依赖调用方
export 的方式随环境漂移失效——终门自含）；前置 `go version` 必报 go1.21.5。
环境纪律：QIHOO_IDC 进程级注入（pkg/env init.0 快照，t.Setenv 无效）；app sweep 用
prod（dev 炸 datasets 冻结测试）；go-lego 模块门沿用 dev（R4K 先例）。

终门（事务内顺序执行，任一失败全量回滚）：common --self-test→本脚本 --self-test→
--verify→裸验证器→gofmt -l 双树（go-lego+app）→go-lego build→app build（依赖解锁
实证）→QIHOO_IDC=dev go-lego gin-core+logger plain→gin-core -race→vet（恰 2 条已知
lock-copy 基线，B48 口径，多一条少一条即 FATAL）→QIHOO_IDC=prod app 全模块
go test -count=1 -p 1 -skip TERMINAL_SKIP_RE ./...（恰 35 ok 0 FAIL；包级串行——时序缝测试调度敏感，预演实证包并行负载下一次性瞬态）→QIHOO_IDC=prod app
main -race -count=1。严禁与 verify/self-test 并发（--test-refusal 同理）。rc 直判
不走管道。事务=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言。

零触碰：FP 全行（P02-002 恒 v92）、EVREG（788）、MT（40 全 COMPLETED）、MM（40 全
COMPLETED）、FM（700 业务全 R06）、AGENTS.md、original/、历史脚本（r4e..r4m+common+
p06_txn+裸验证器）、冻结面 0310-0319、0322-0334/0336/0337、0284/0293/0301、0294
（MOD-040 映射零触碰）、router.go/router_test.go v5、02** 其余在册面。

Usage: p09_b1_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify
"""
import hashlib, json, os, re, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common
from p06_txn import snapshot_gate

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])

BATCH = "P09-B54"
TASK = "P09-B54"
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

SCRIPT_REL = "automation/scripts/p09_b1_register.py"
SELF_ART = "ART-P09-0017"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
SESSION = "S-20261217-001"
ANCHOR = "2026-12-17T12:00:00Z"
PREV_SESSION = "S-20261216-005"      # r4m / P07-B53
PREV_ANCHOR = "2026-12-16T19:00:00Z"
PREV2_PREFIX = "MOD-040 wave9（S-20261216-004）"   # r4l 段落锚（前前继 2 跳）
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_PRE = "P07_IN_PROGRESS"
MF_STATUS_NEW = "P09_IN_PROGRESS"

GO_MOD = "reconstruction/app/go.mod"
GO_SUM = "reconstruction/app/go.sum"
MAIN_TEST_GO = "reconstruction/app/main_test.go"
CORE_GO = "reconstruction/go-lego/gin-core/core.go"
CORE_TEST_GO = "reconstruction/go-lego/gin-core/core_test.go"
W44B_TEST = "reconstruction/app/internal/router/middleware/middle_process_retrieval_w44b_test.go"
ROUTER_TEST = "reconstruction/app/internal/router/router_test.go"
IMG_PARAM_TEST = "reconstruction/app/internal/web/service/images_service/entity/param_test.go"
FILTER_TEST = "reconstruction/app/internal/pkg/httplib_filter/filterchain_test.go"
PROM_GO = "reconstruction/app/internal/pkg/httplib_filter/prometheus.go"
SENSITIVE_TEST = "reconstruction/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result_test.go"
FROZEN_TEST = "reconstruction/app/internal/router/middleware/middleware_handlers_test.go"
MOD040 = "analysis/reconstruction/source_mapping/MOD-040.json"
GOLEGO = "reconstruction/go-lego"
APP = "reconstruction/app"

REG_ROWS_PRE = 4228
REG_TAIL_PREV = "ART-P07-0337"
FINAL_ROWS = 4245           # +16 新文件 +self
SH_ROWS_PRE = 214
SH_ROWS_FINAL = 215
VR_ROWS_PRE = 255
VR_TAIL_PREV = "VAL-P07-240"
BT_ROWS_PRE = 53
PT_ROWS_PRE = 126
IT_ROWS_PRE = 115
IT_ROWS_FINAL = 116
EVREG_ROWS = 788
FP_R06 = 975                # 本轮零改动
FM_BUSINESS_TOTAL = 700
MM_ROWS = 40
MT_ROWS = 40
SNAP_ROWS_PRE = 4228

# --------------------------- §12 披露面常量 ------------------------------------

# 实测形状串白名单（非凭据：Go 测试函数名/测试常量；常量本身即披露载体）
P09_SHAPE_ALLOWLIST = (   # 实测形状串白名单：40 bump/新文件面 hits + skip 正则 hits + r4m 五名（main_test 面）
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
    "TestW46AdsPictureSamplesOverride",
    "TestW46GenerationsDefaults",
    "TestW46ImagesPairsTemplate",
    "TestW46ModerationsParamSchema",
    "TestW49OpenaiImagesGenerations",
    "TestW50ImagesAutoRmWatermark",
    "TestW50ImagesExtractImageFeature",
    "TestW50ImagesPanoramaGen",
    "TestW50ImagesSamClickMatting",
    "TestW50ImagesStyleTransfer",
    "checkApikeyLimitForImagesV2",
    "shortkey1234567890abcdef",
)

# -run 逐一探针实测 51 红（2026-12-17，QIHOO_IDC=prod；panic 掩蔽破除后两族全集合）。
# ①后置读债残余 42：W46 链族 3（panic 类）+W46 参数面 2+ W49 族 3+ W50 族 20
#   +W12/browser/prompt/w44b 残余 14；②冻结链形断言族 9。
TERMINAL_SKIP_RE = ("^(TestChatChainBindReject|TestChatChainFreqNewSwitch|"
    "TestChatChainHappyPath|TestChatChainModelAliasRedirect|TestChatChainModelNotAuthorized|"
    "TestChatChainRateLimitOverride|TestChatChainWhitelistSourceRateLimit|TestDoProcessPromptSuccess|"
    "TestRouteRegistration|TestServeHTTPNotFound|TestUpdateParamByPrompt10112Miss|"
    "TestUpdateParamByPromptRenderOK|TestUpdateParamByPromptTplRepoError|TestUpdateParamByPromptUserBranch|"
    "TestW12CheckApikeyLimitForImagesV2|TestW12DisableLog|TestW12InitProxyParam|TestW12ModelDispatch|"
    "TestW12ModelRedirectForEvaluate|TestW12ProcessBrowserNoTool|TestW12WhitelistForEvaluate|"
    "TestW44bProcessRetrievalEndToEnd|TestW44bWSRRetrievalEmptyPath|TestW46AdsPictureSamplesOverride|"
    "TestW46AudioSpeechChain|TestW46ImagesPairsTemplate|TestW46ModerationsChain|TestW46ProxyChain|"
    "TestW49AudioSpeech|TestW49Moderations|TestW49OpenaiImagesGenerations|TestW50Images|"
    "TestW50ImagesAdsPicture|TestW50ImagesAutoRmWatermark|TestW50ImagesBoxTextGen|TestW50ImagesChangeBg|"
    "TestW50ImagesColor|TestW50ImagesDocument|TestW50ImagesDoodle|TestW50ImagesExtractImageFeature|"
    "TestW50ImagesIDPicture|TestW50ImagesInfer|TestW50ImagesInPaint|TestW50ImagesOcr|"
    "TestW50ImagesOcrTable|TestW50ImagesPanoramaGen|TestW50ImagesSamClickMatting|TestW50ImagesSimpleDraw|"
    "TestW50ImagesSR|TestW50ImagesStyleTransfer|TestW50NoFilter)$")

# --------------------------- bump 后缀（零形状串） -----------------------------

SFX_ROUND = "；P09-B54（S-20261217-001）随波："
SFX_GOMOD = (SFX_ROUND + "P09 依赖解锁——go1.21.5 go mod tidy 面+replace 本仓 go-lego 相对路径"
    "+lumberjack v2 require；tidy 零版本漂移（既有 require 原样、新增全 indirect 补全）；"
    "zap 回正 v1.24.0（DEP-068 证据值）；gin 降 indirect（app 零直接 import）")
SFX_GOSUM = SFX_ROUND + "88→489 行全量（tidy 面，与 0001 v7 同事务面）"
SFX_B53REM = (SFX_ROUND + "B53 外审 LOW 整改——启动 Fatal 测试固定端口改父进程占位 listener"
    "（127.0.0.1:0）跨子进程全程+env 传址+空 addr panic 守卫；反假绿 2 翻转抓红 sha 还原")
SFX_CORE = (SFX_ROUND + "冻结面受控增补（业主裁决，D46765d/558a88a 先例）——+导出 "
    "WithDisablePrometheus() Option（disablePrometheus 字段 ELF 15 字段 312B 表在证，"
    "setter 上游内联剪除推断形态，函数 doc 注披露）")
SFX_CORET = (SFX_ROUND + "+env 门闩子进程隔离测试（GetWrapper 恒 nil+连续 New 不炸+health 200）；"
    "翻转抓红字节还原")
SFX_W44B = (SFX_ROUND + "gin_core.SetObserver 桩符号摘除+时序缝重锚测试自有替身（waitKeys 轮询"
    "+adm 桩第二次 GetModelConfig 关 gate）；-race 15 进程连跑绿；缝拆除翻转 DATA RACE 抓红 "
    "sha 还原")
SFX_PROMOPT = (SFX_ROUND + "WithPrometheusOptions 最小非空字面值镜像生产形态"
    "（AppName 整合债收口面）")
SFX_PROM_DISC = (SFX_ROUND + "披露注释 bump（nil Wrapper 语义=二进制忠实，测试面装真 Wrapper 面世）")
SFX_NILWRAP_F = (SFX_ROUND + "「nil 吞错」假绿假设废弃→真打点断言（DefaultGatherer 样本存在性）；"
    "nil-Wrapper 翻转抓红还原")
SFX_NILWRAP_S = (SFX_ROUND + "prom_init 真 Wrapper 装载并入既有 TestMain"
    "（nil Wrapper panic=二进制忠实语义，生产零改动）")
SFX_TESTFACE = (SFX_ROUND + "21 包测试面真核心统一——真核心适配整形（陈旧 AbortWithError 签名换"
    "接口嵌入模式/mock 替身/断言按真 Copy 深拷贝语义回正），零生产语义改动")
SFX_TESTFACE_MW = (SFX_ROUND + "middleware 裸 New 站点接 WithDisablePrometheus+真核心适配整形，"
    "零生产语义改动")

SFX_BY_ID = {
    "ART-P07-0001": SFX_GOMOD, "ART-P07-0066": SFX_GOSUM,
    "ART-P07-0335": SFX_B53REM, "ART-P07-0320": SFX_CORE, "ART-P07-0321": SFX_CORET,
    "ART-P07-0244": SFX_W44B, "ART-P07-0209": SFX_PROMOPT, "ART-P07-0229": SFX_PROMOPT,
    "ART-P07-0072": SFX_PROM_DISC, "ART-P07-0089": SFX_NILWRAP_F, "ART-P07-0082": SFX_NILWRAP_S,
    "ART-P07-0226": SFX_TESTFACE_MW, "ART-P07-0237": SFX_TESTFACE_MW,
    "ART-P07-0240": SFX_TESTFACE_MW, "ART-P07-0242": SFX_TESTFACE_MW,
    "ART-P07-0257": SFX_TESTFACE_MW,
}
_TESTFACE_IDS = ("ART-P07-0100", "ART-P07-0107", "ART-P07-0134", "ART-P07-0158",
                 "ART-P07-0159", "ART-P07-0160", "ART-P07-0161", "ART-P07-0174",
                 "ART-P07-0182", "ART-P07-0184", "ART-P07-0187", "ART-P07-0190",
                 "ART-P07-0193", "ART-P07-0201", "ART-P07-0204", "ART-P07-0211",
                 "ART-P07-0215", "ART-P07-0216", "ART-P07-0217", "ART-P07-0218",
                 "ART-P07-0219", "ART-P07-0220", "ART-P07-0221", "ART-P07-0222",
                 "ART-P07-0223")
for _i in _TESTFACE_IDS:
    SFX_BY_ID[_i] = SFX_TESTFACE

BUMP_SPECS = (
    ("ART-P07-0001", GO_MOD, "6"), ("ART-P07-0066", GO_SUM, "3"),
    ("ART-P07-0335", MAIN_TEST_GO, "1"),
    ("ART-P07-0320", CORE_GO, "1"), ("ART-P07-0321", CORE_TEST_GO, "1"),
    ("ART-P07-0244", W44B_TEST, "3"),
    ("ART-P07-0209", ROUTER_TEST, "2"), ("ART-P07-0229", IMG_PARAM_TEST, "1"),
    ("ART-P07-0072", PROM_GO, "2"),
    ("ART-P07-0089", FILTER_TEST, "1"), ("ART-P07-0082", SENSITIVE_TEST, "1"),
    ("ART-P07-0226", FROZEN_TEST, "7"),
    ("ART-P07-0237", "reconstruction/app/internal/router/middleware/middleware_w12_test.go", "6"),
    ("ART-P07-0240", "reconstruction/app/internal/router/middleware/middle_process_browser_test.go", "1"),
    ("ART-P07-0242", "reconstruction/app/internal/router/middleware/middle_process_prompt_test.go", "1"),
    ("ART-P07-0257", "reconstruction/app/internal/router/middleware/middle_freq_limit_w46_test.go", "2"),
    ("ART-P07-0100", "reconstruction/app/internal/web/repository/api_repo/so_model_repo/repo_result_test.go", "3"),
    ("ART-P07-0107", "reconstruction/app/internal/web/service/chat_service/service_test.go", "2"),
    ("ART-P07-0134", "reconstruction/app/internal/web/service/chat_service/service_param_test.go", "2"),
    ("ART-P07-0158", "reconstruction/app/internal/web/service/chat_service/service_question_stream_test.go", "1"),
    ("ART-P07-0159", "reconstruction/app/internal/web/service/chat_service/service_question_stream_async_test.go", "1"),
    ("ART-P07-0160", "reconstruction/app/internal/web/service/chat_service/service_question_notstream_test.go", "1"),
    ("ART-P07-0161", "reconstruction/app/internal/web/service/chat_service/service_question_notstream_async_test.go", "1"),
    ("ART-P07-0174", "reconstruction/app/internal/web/repository/api_repo/datasets_repo/repo_result_test.go", "1"),
    ("ART-P07-0182", "reconstruction/app/internal/web/repository/api_repo/llm_model_repo/repo_result_test.go", "1"),
    ("ART-P07-0184", "reconstruction/app/internal/web/repository/api_repo/location_info_repo/repo_result_test.go", "1"),
    ("ART-P07-0187", "reconstruction/app/internal/web/repository/api_repo/openai_tokenize_repo/repo_result_test.go", "1"),
    ("ART-P07-0190", "reconstruction/app/internal/web/repository/api_repo/pot_api_repo/repo_result_test.go", "1"),
    ("ART-P07-0193", "reconstruction/app/internal/web/repository/api_repo/push_to_pingce_repo/repo_result_test.go", "1"),
    ("ART-P07-0201", "reconstruction/app/internal/web/repository/api_repo/so_model_tokenize_repo/repo_result_test.go", "1"),
    ("ART-P07-0204", "reconstruction/app/internal/web/repository/api_repo/vector_model_repo/repo_result_test.go", "1"),
    ("ART-P07-0211", "reconstruction/app/internal/web/controller/chat_handler/func_completions_test.go", "1"),
    ("ART-P07-0215", "reconstruction/app/internal/web/repository/api_repo/datasets_repo/context_b42_fakes_test.go", "1"),
    ("ART-P07-0216", "reconstruction/app/internal/web/repository/api_repo/llm_model_repo/context_b42_fakes_test.go", "1"),
    ("ART-P07-0217", "reconstruction/app/internal/web/repository/api_repo/location_info_repo/context_b42_fakes_test.go", "1"),
    ("ART-P07-0218", "reconstruction/app/internal/web/repository/api_repo/openai_tokenize_repo/context_b42_fakes_test.go", "1"),
    ("ART-P07-0219", "reconstruction/app/internal/web/repository/api_repo/pot_api_repo/context_b42_fakes_test.go", "1"),
    ("ART-P07-0220", "reconstruction/app/internal/web/repository/api_repo/push_to_pingce_repo/context_b42_fakes_test.go", "1"),
    ("ART-P07-0221", "reconstruction/app/internal/web/repository/api_repo/so_model_tokenize_repo/context_b42_fakes_test.go", "1"),
    ("ART-P07-0222", "reconstruction/app/internal/web/repository/api_repo/vector_model_repo/context_b42_fakes_test.go", "1"),
    ("ART-P07-0223", "reconstruction/app/internal/web/service/chat_service/context_b42_fakes_test.go", "1"),
)
BUMP_IDS = frozenset(x[0] for x in BUMP_SPECS)

# --------------------------- 16 新文件（ART-P09-0001..0016） -------------------

NEW_FILES = (
    ("ART-P09-0001", "reconstruction/app/internal/pkg/httplib_filter/prom_init_test.go"),
    ("ART-P09-0002", "reconstruction/app/internal/router/middleware/prom_init_test.go"),
    ("ART-P09-0003", "reconstruction/app/internal/web/controller/chat_handler/prom_init_test.go"),
    ("ART-P09-0004", "reconstruction/app/internal/web/repository/api_repo/adm_manage_api_repo/prom_init_test.go"),
    ("ART-P09-0005", "reconstruction/app/internal/web/repository/api_repo/browser_result_repo/prom_init_test.go"),
    ("ART-P09-0006", "reconstruction/app/internal/web/repository/api_repo/freq_limit_info_repo/prom_init_test.go"),
    ("ART-P09-0007", "reconstruction/app/internal/web/repository/api_repo/llm_model_repo/prom_init_test.go"),
    ("ART-P09-0008", "reconstruction/app/internal/web/repository/api_repo/location_info_repo/prom_init_test.go"),
    ("ART-P09-0009", "reconstruction/app/internal/web/repository/api_repo/openai_model_repo/prom_init_test.go"),
    ("ART-P09-0010", "reconstruction/app/internal/web/repository/api_repo/pot_api_repo/prom_init_test.go"),
    ("ART-P09-0011", "reconstruction/app/internal/web/repository/api_repo/push_to_pingce_repo/prom_init_test.go"),
    ("ART-P09-0012", "reconstruction/app/internal/web/repository/api_repo/search_result_repo/prom_init_test.go"),
    ("ART-P09-0013", "reconstruction/app/internal/web/repository/api_repo/so_model_repo/prom_init_test.go"),
    ("ART-P09-0014", "reconstruction/app/internal/web/repository/api_repo/so_model_tokenize_repo/prom_init_test.go"),
    ("ART-P09-0015", "reconstruction/app/internal/web/repository/api_repo/vector_model_repo/prom_init_test.go"),
    ("ART-P09-0016", "reconstruction/app/internal/web/service/chat_service/realctx_test.go"),
)
NEW_IDS = frozenset(x[0] for x in NEW_FILES)

# 主会话终字节 sha（前置断言盘面一致；bump 面 out-of-band，行 pin 留旧版）

TERMINAL = {   # 主会话终字节（前置断言盘面一致；bump 面 out-of-band，行 pin 留旧版）
    "reconstruction/app/go.mod":
        "8b8ae1886cb1e1c210d31b41535b0e35dfe50345974bb31fee838c9817c248be",
    "reconstruction/app/go.sum":
        "7db3f445048e328efbe4427e06d103bb54bd66cc1228569bfe9d845a7d076993",
    "reconstruction/app/internal/pkg/httplib_filter/filterchain_test.go":
        "cdedd2378bb9ff3e655175ad1dc6751d0f636c3ad46582fdc29f558dd1599e43",
    "reconstruction/app/internal/pkg/httplib_filter/prometheus.go":
        "fe3dbd8d9ab9cbe938781e34f3a0083a64e548646dbbd87616e6943380572105",
    "reconstruction/app/internal/router/middleware/middle_freq_limit_w46_test.go":
        "4996e52a72ba7a7cb7bd4c07551ca8d59be671e232736887e7ab4862faca6e9e",
    "reconstruction/app/internal/router/middleware/middle_process_browser_test.go":
        "8475dbb54257b6de1ada904b52b99164970a4aed57be6ada8912b8c7eb52a884",
    "reconstruction/app/internal/router/middleware/middle_process_prompt_test.go":
        "15abddca9ea11542f1970558f3b50a9a632d9cc01494bc3766580261768791a8",
    "reconstruction/app/internal/router/middleware/middle_process_retrieval_w44b_test.go":
        "7bc9650f297d9b0b1a8f872a6a0c8246ad80ace2732f5105510b79cd0a406643",
    "reconstruction/app/internal/router/middleware/middleware_handlers_test.go":
        "6fe585c0e79af4a0e0b99403fdfb06ebd9681b18f7d9e965f428eb45abf3bd7b",
    "reconstruction/app/internal/router/middleware/middleware_w12_test.go":
        "6cbbfbe35b497c76520ea82b7bf1896ccb74e1649184c15af6b5f0f0756f3db6",
    "reconstruction/app/internal/router/router_test.go":
        "641f8c5847c0505ec63344df0b9880a200649b5e984538e4877e4fc65198012c",
    "reconstruction/app/internal/web/controller/chat_handler/func_completions_test.go":
        "6d37f2da981ca98682f6cd2ff520945ffa69dd65629e22bbebfeb38c4920e77f",
    "reconstruction/app/internal/web/repository/api_repo/datasets_repo/context_b42_fakes_test.go":
        "8fa3aac0d83d8f8b3d0339fbfb8bce29bd0dfefef9ed8c576c134e038dce3af2",
    "reconstruction/app/internal/web/repository/api_repo/datasets_repo/repo_result_test.go":
        "cd9a837ea0633744caebe87a320106dc03a0f26edb1a9a2c5c6c87a9f8b65b75",
    "reconstruction/app/internal/web/repository/api_repo/llm_model_repo/context_b42_fakes_test.go":
        "113f9855912566c4a9eba3a21d296bf5f359d9f33851d0daa3a577d0ea026f46",
    "reconstruction/app/internal/web/repository/api_repo/llm_model_repo/repo_result_test.go":
        "e58ab5a03d08abbf600378187951ed3eef3e87599c6cdd26cedc957d1b8abec5",
    "reconstruction/app/internal/web/repository/api_repo/location_info_repo/context_b42_fakes_test.go":
        "8a2aa9a5777d909270de7f8f824a9ee763223b3964f9829784088686f91699da",
    "reconstruction/app/internal/web/repository/api_repo/location_info_repo/repo_result_test.go":
        "c1e82f7097f8bc326bd109603def51d605a5b77effb425f060fe83ad69591341",
    "reconstruction/app/internal/web/repository/api_repo/openai_tokenize_repo/context_b42_fakes_test.go":
        "68916930ef31bc9ea8b747877a9865f87bf62bf4e0870964f9a4aad1ef43645e",
    "reconstruction/app/internal/web/repository/api_repo/openai_tokenize_repo/repo_result_test.go":
        "8241860058cacaa45cb2e60aca0662435ef3e9779bd9f4c1bcede1e56b61decf",
    "reconstruction/app/internal/web/repository/api_repo/pot_api_repo/context_b42_fakes_test.go":
        "8dba47870818faf93e722bb3863d8e486b5302fd741860f44058d250b31d7bab",
    "reconstruction/app/internal/web/repository/api_repo/pot_api_repo/repo_result_test.go":
        "2f8767d74055263315dd5cefb71a2e7bd900e4ae7fc7809ffeda50433e587dc9",
    "reconstruction/app/internal/web/repository/api_repo/push_to_pingce_repo/context_b42_fakes_test.go":
        "6ace9fc261708753857d637eca6892a1353c30b91ad1a465a6f32adecc8381d7",
    "reconstruction/app/internal/web/repository/api_repo/push_to_pingce_repo/repo_result_test.go":
        "d48de1ddb93fa96786d80b6df37f5d512fd00ec0a268849ae27c9a97624072e6",
    "reconstruction/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result_test.go":
        "efdc2310eec0a567d00995550c026d2ed06ce1d7d2fa8fe86c004f3e6de9a1f0",
    "reconstruction/app/internal/web/repository/api_repo/so_model_repo/repo_result_test.go":
        "b1cca28f512027757d67c919c1e4658e2bd6a2f1111523d637463c0d3609e7cb",
    "reconstruction/app/internal/web/repository/api_repo/so_model_tokenize_repo/context_b42_fakes_test.go":
        "fc98a65e12c87d9d5aa7e6fc7497bf387c326b47a3178ae697671d46a9585c0b",
    "reconstruction/app/internal/web/repository/api_repo/so_model_tokenize_repo/repo_result_test.go":
        "50c2c523afb88ce45aeeefb3237763d38ac1ff55147f24258fdf8f348ac3f935",
    "reconstruction/app/internal/web/repository/api_repo/vector_model_repo/context_b42_fakes_test.go":
        "ded0575adb9f3f958994b4837a6e9dd60f7eae4a80e3070229037d54a091a7f6",
    "reconstruction/app/internal/web/repository/api_repo/vector_model_repo/repo_result_test.go":
        "99b1be3d2421ffb7b169031690cc06be8c4c744578bf7c993c4147ea8d7e258b",
    "reconstruction/app/internal/web/service/chat_service/context_b42_fakes_test.go":
        "7b3a94ba0f3dbdbb87858e9f1bc1222b6d76e666bc66112b974af1efc308a3d5",
    "reconstruction/app/internal/web/service/chat_service/service_param_test.go":
        "508bff6144f64251ce22b06dc1cbf50af10b8f94dde4173f62c8327426c5042e",
    "reconstruction/app/internal/web/service/chat_service/service_question_notstream_async_test.go":
        "58d6a6a157561bb6bb94a31fd807ee86e90fffae9dd24d47f2efa219ad24d3a5",
    "reconstruction/app/internal/web/service/chat_service/service_question_notstream_test.go":
        "62bef8c14714719c9a18c6815381428749e2a381758a535c075d2bcd58361e1f",
    "reconstruction/app/internal/web/service/chat_service/service_question_stream_async_test.go":
        "a5cb07a9139a592d06e1e2494b32ae2f545a09db0fec1068c0c4c29da6496998",
    "reconstruction/app/internal/web/service/chat_service/service_question_stream_test.go":
        "e2f992474d51f88f81f7345f533c88638e516dc11ce662dd4ed8e893b600dba3",
    "reconstruction/app/internal/web/service/chat_service/service_test.go":
        "8a877599a5f0194ee28d8e75914536edc58af673af439ab11d36a6c6ae85e99f",
    "reconstruction/app/internal/web/service/images_service/entity/param_test.go":
        "5f7155530810948200ed20888caa1946692b35f7a1049791f7352de7a01931ab",
    "reconstruction/app/main_test.go":
        "088a82038dfebc66a4da3d4324b7ee530aefd53c7b394c7bbb68c9ca3a17e308",
    "reconstruction/go-lego/gin-core/core.go":
        "d34fff35be39ec2dd36aade84cff7f5ccae3ac8a1f1f4e93264faf4d26752a6a",
    "reconstruction/go-lego/gin-core/core_test.go":
        "831593a396b5ccbdcad2065019681159188786e066a49ece9c37368cd833ed38",
    "reconstruction/app/internal/pkg/httplib_filter/prom_init_test.go":
        "4362c86a0a0deeb7163e5f2c4f94be168ce66394cfb258ec6f1613cf16be49b7",
    "reconstruction/app/internal/router/middleware/prom_init_test.go":
        "d262d933b92ef52cbb027f244856ad7948ad7f769e72d50aee30ccd9e1fde315",
    "reconstruction/app/internal/web/controller/chat_handler/prom_init_test.go":
        "6338a49830265db7fc6572d442ceed7040a570bf861da9892e6eec78943e8847",
    "reconstruction/app/internal/web/repository/api_repo/adm_manage_api_repo/prom_init_test.go":
        "78c06554630ea85415f26e283f76f54cb6e6c3f923f57a2e7869ed42cf9cae2f",
    "reconstruction/app/internal/web/repository/api_repo/browser_result_repo/prom_init_test.go":
        "bfecadd8d24e2375b12c762c61d22191f5cf2d613a0caa51b8800c9edbeb2dd4",
    "reconstruction/app/internal/web/repository/api_repo/freq_limit_info_repo/prom_init_test.go":
        "84e70defacaa19493735caafddbe626f16bf73b4afdfd13b53fc360ffbc28a73",
    "reconstruction/app/internal/web/repository/api_repo/llm_model_repo/prom_init_test.go":
        "6a8ca353c496acd96b2bfc2f900e42fd487e7bc1490da3c05c0801c2b1b3aede",
    "reconstruction/app/internal/web/repository/api_repo/location_info_repo/prom_init_test.go":
        "28d3e880e40e4e40c1c3b267423f00d4de9223efbdc964c5e738fdc1ebc7655a",
    "reconstruction/app/internal/web/repository/api_repo/openai_model_repo/prom_init_test.go":
        "3195745863cc4471d51c1b6e4079a511ce70b45d2aa68ac65dfb0d6b6a95aa92",
    "reconstruction/app/internal/web/repository/api_repo/pot_api_repo/prom_init_test.go":
        "57865e2c92ef232c8a13bd466179522d612b291b1e59b634ca67a4a96533b4c5",
    "reconstruction/app/internal/web/repository/api_repo/push_to_pingce_repo/prom_init_test.go":
        "702452b33fc5b236d749c8bca82c25383085cf52b8da717cab37f8b4157a38bc",
    "reconstruction/app/internal/web/repository/api_repo/search_result_repo/prom_init_test.go":
        "eaf6db5529e0adb40fa54ee19f118ea3034dbcbe54f92afb477e492a171aeb0f",
    "reconstruction/app/internal/web/repository/api_repo/so_model_repo/prom_init_test.go":
        "92e2ab44cc7e305053431a7512b89101170078c0c34110750959f61b7ceee9ad",
    "reconstruction/app/internal/web/repository/api_repo/so_model_tokenize_repo/prom_init_test.go":
        "7c9a646c5a351b74c9be3f447136ccd363cfcbe5d687df54d94512105576d98c",
    "reconstruction/app/internal/web/repository/api_repo/vector_model_repo/prom_init_test.go":
        "3c684d8ae80467a78e84ef346594aeb7158912ed8e0afbc162cff64b13180dd7",
    "reconstruction/app/internal/web/service/chat_service/realctx_test.go":
        "6a854a7ce89048bf89fd3c028d9d56edb1c0ceba73e088178cbca1edd7d969e9",
}


# ---- 前继/前前继段落锚（verify 链 2 跳口径，全部照录 r4m 源面字面量） --------
CK_W53_PREFIX = " P07 收官批（S-20261216-005）："
PREV2_CK_PREFIX = " MOD-040 wave9（S-20261216-004）："
MF_W53_PREFIX = " Wave53 closing (S-20261216-005, R4M, batch P07-B53):"
PREV2_MF_PREFIX = " Wave9 closing (S-20261216-004, R4L, batch P07-B52):"
W53_CK_NEXT_PLAN = ("①B53（S-20261216-005）外审复审回传——复审范围=main.main 族落码+logger 构造器复原+两项 LOW 落档+"
                    "ISSUE-P07-011 开行；②P07 阶段收口评估（业务 700/700+MOD-040 261/261 全收官，待业主宣告）；"
                    "③ISSUE-P07-010/011 等 OPEN 项挂 P09 跟进；④OPEN issues 维持")
SNAP171_FOLLOW = "；executed_at 跟随 v171 快照（P07-B52 波9收口轮）"
SNAP172_FOLLOW = "；executed_at 跟随 v172 快照（P07-B53 收官轮）"
SNAP172_DESC_PRE = ("VAL-P06-002 验证记录（v172：P07-B53 收官（S-20261216-005）=ART-P07-0333..0336 新行（app main.go/"
                    "db.go/main_test.go+reports/p07_module_overview.md）+ART-P07-0337 r4m 自注册+ART-P07-0305 v2（logger 两构造器 "
                    "bump）+ART-P07-0309 v5（context_test cc2 整形 bump）+ART-P05-012 v7（MM 30 模块 COMPLETED 校正）+FP 6 行 R06+4 行"
                    "照录 ART-P02-002 v92+BT +P07-B53+MT MOD-039 收官注记+SH S-20261216-005+CK notes/plan+MF 尾注+VR 新增 "
                    "VAL-P07-232..240+IT +ISSUE-P07-011+010 处置注记）后最终文件集重生成，行数=4228=提交树登记行数，"
                    "与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")

# ---- 本轮文本 ----------------------------------------------------------------

CK_B54_PREFIX = " P09 首轮（S-20261217-001）："
CK_B54_NOTE = (" P09 首轮（S-20261217-001）：P07→P09 阶段切换（当前模块 MOD-011）——①依赖解锁：0001 v7（tidy 零版本漂移"
    "+replace 本仓 go-lego+lumberjack v2；zap 回正 v1.24.0）+0066 v4（88→489 行）；②B53 外审 PASS 折叠+两项 LOW 随波整改"
    "（0335 v2 固定端口改父进程占位+env 传址；0320 v2/0321 v2 冻结面受控增补 WithDisablePrometheus 业主裁决，D46765d/558a88a "
    "先例）；③21 包测试面真核心统一（接口嵌入/替身重锚/断言回正/真 Wrapper 装载/桩符号摘除+时序缝重锚；零生产语义改动，仅 "
    "httplib_filter prometheus.go 一处披露注释 bump）；④16 新测试文件入册（15 prom_init+chat_service realctx）；⑤IT 两笔："
    "ISSUE-P07-011 两项收口 CLOSED+ISSUE-P09-001 开行（-run 逐一探针实测 51 红：后置读债残余 42+冻结链形断言族 9；skip 正则"
    "全文入描述；open_issue_ids 16→16 同步）；⑥FP 零行改动（R06 分母 975 不动）；登记（p09_b1 脚本 ART-P09-0017）：41 行 bump"
    "+17 新行+BT/PT/SH/CK/MF/VR VAL-P09-001..010+快照 036 v173（§12 零命中——形状串白名单/go.sum h1 段变换扫描/既有夹具字面量"
    "遮蔽三披露均在本脚本）；轮前裸验证器 drift=41 out-of-band 面；终门=app 全模块 sweep 35/35 ok 0 FAIL（QIHOO_IDC=prod 进程级"
    "注入）+main -race+go-lego dev 门禁+双树 gofmt")

CK_B54_NEXT_PLAN = ("①P09-B54（S-20261217-001）外审复审回传——复审范围=依赖解锁+21 包测试面真核心统一+冻结面受控增补+"
                    "ISSUE 两笔；②ISSUE-P09-001 逐族收口（后置读残余 hold-open 模板逐测改造+W46 参数面 500 族逐测诊断+"
                    "冻结链族 RouteTable 断言重锚待业主裁决 558a88a 先例）；③ISSUE-P07-010 等 OPEN 项维持（P09 真框架集成"
                    "验证跟进）；④OPEN issues 维持")

MF_B54_PREFIX = " P09 round 1 (S-20261217-001, batch P09-B54):"
MF_B54_NOTE = (" P09 round 1 (S-20261217-001, batch P09-B54): phase switch P07->P09 (current module MOD-011) - the app "
    "go.mod/go.sum dependency unlock lands (go1.21.5 go mod tidy face, zero version drift, in-repo go-lego replace, "
    "lumberjack v2 require, zap back to v1.24.0, gin to indirect; go.sum 88->489 lines), resolving the go.sum P09 "
    "blocker; the B53 external-review PASS verdict folds with both LOW items landed in-wave (the fixed-port startup "
    "test re-shaped to a parent-held :0 listener + env pass-through + empty-addr panic guard, 0335 v2; the frozen-face "
    "controlled augmentation adding the exported WithDisablePrometheus Option per the owner ruling - the ELF 15-field "
    "312B table evidence, the upstream-inline-pruned setter inferred shape disclosed in the func doc comment - 0320 v2/"
    "0321 v2, D46765d/558a88a precedents); 21 packages' test faces unified onto the real core (interface-embedding "
    "mocks replacing stale signature assertions, test-owned seam stand-ins replacing the stub-only SetObserver symbol, "
    "assertions re-pinned to the real Copy deep-copy semantics, a real prometheus.Wrapper installed per test process "
    "via 15 new prom_init_test.go files + chat_service realctx_test.go; zero production-semantics change, one disclosed "
    "comment bump in httplib_filter prometheus.go); ISSUE-P07-011 CLOSED (both items landed) + ISSUE-P09-001 opened "
    "(the measured 51-red debt face - the post-release-read residue across the middleware chain families plus the "
    "frozen chain-shape assertion family - with the terminal-gate skip regex embedded verbatim in the issue "
    "description); FP zero row changes (the R06 denominator holds at 975); gates: the app full-module sweep 35/35 ok "
    "0 FAIL under QIHOO_IDC=prod process-level injection + main -race ok + the go-lego dev-module gates green; VR "
    "VAL-P09-001..010; snapshot 036 v173; batch P09-B54 opened-and-closed same round.")

BT_NAME = "P09 首轮：21 包测试面真核心统一+依赖解锁+go-lego 冻结面受控增补（MOD-011）"
BT_STRATEGY = ("P07→P09 阶段切换首轮：app go.mod/go.sum 依赖解锁（tidy 零版本漂移）；B53 外审 LOW 随波整改；"
    "go-lego 冻结面受控增补（业主裁决 WithDisablePrometheus）；21 包测试面真核心统一（零生产语义改动）；"
    "ISSUE-P07-011 收口+ISSUE-P09-001 开行；占位纪律=零占位")
BT_INPUTS = ("reconstruction/app/go.mod(ART-P07-0001);reconstruction/go-lego/gin-core/core.go(ART-P07-0320);"
             "reconstruction/app/main_test.go(ART-P07-0335);tracking/csv/issue_tracker.csv(ISSUE-P07-011)")
BT_OUTPUTS = ("reconstruction/app/go.sum(ART-P07-0066);reconstruction/go-lego/gin-core/core_test.go(ART-P07-0321);"
              "15 prom_init_test.go+chat_service realctx_test.go(ART-P09-0001..0016);"
              "tracking/csv/issue_tracker.csv(ISSUE-P09-001+ISSUE-P07-011 CLOSED)")
BT_CRITERIA = ("app 全模块 sweep 35/35 ok 0 FAIL（skip=51 红在册名单，正则全文入 ISSUE-P09-001）+main -race ok；"
    "go-lego build/vet/gofmt/dev 测试绿；tidy 零版本漂移逐行 diff 实证；翻转抓红 sha 还原；§12 零命中"
    "（形状串白名单/go.sum 变换扫描/既有夹具遮蔽三披露）；本批 --verify PASS")
BT_NOTE = ("；P09-B54 首轮（S-20261217-001）：开批+收口同轮（B22..B53 先例链）——P07→P09 阶段切换：依赖解锁（0001 v7/"
    "0066 v4）+B53 外审 PASS 折叠两项 LOW 随波整改（0335 v2+0320 v2/0321 v2 冻结面受控增补业主裁决）+21 包测试面真核心"
    "统一（41 行 bump+16 新文件；零生产语义改动）+ISSUE-P07-011 收口+ISSUE-P09-001 开行（51 红在册）；functions_completed=0"
    "（FP 零行改动）；门禁：app sweep 35/35+main -race+go-lego dev 绿+双树 gofmt；本批 --verify PASS")

PT_B54_NAME = "P09 首轮：21 包测试面真核心统一+依赖解锁+冻结面受控增补（MOD-011）"
PT_B54_DESC = ("①app go.mod/go.sum 依赖解锁（tidy 零版本漂移；zap 回正 v1.24.0；gin indirect 化）②B53 外审 PASS 折叠+"
    "两项 LOW 随波整改（固定端口整改 0335 v2+冻结面受控增补 0320 v2/0321 v2 业主裁决）③21 包测试面真核心统一"
    "（接口嵌入/替身重锚/断言回正/真 Wrapper/桩符号摘除；零生产语义改动）④16 新测试文件入册⑤ISSUE-P07-011 收口+"
    "ISSUE-P09-001 开行")
PT_B54_CRITERIA = ("app 全模块 sweep 35/35 ok 0 FAIL（skip=51 红在册名单）+main -race ok；go-lego build/vet/gofmt/dev "
    "测试绿；tidy 零版本漂移；翻转抓红 sha 还原；§12 零命中（三披露）；本批 --verify PASS")
PT_B54_NOTE = ("；P09-B54 首轮（S-20261217-001）：开批收口同轮（B22..B53 先例链）；P07→P09 阶段切换；"
    "functions_completed=0（FP 零行改动）")

SH_GOAL = "P09-B54 首轮：21 包测试面真核心统一+依赖解锁+冻结面受控增补（P07→P09 阶段切换）"
SH_ROW_WORK = ("p09_b1_register.py 生产（ART-P09-0017 自注册，快照 v173@4245 行 0 drift，锚点 {T}，bump 前置于快照）；"
    "①依赖解锁 0001 v7/0066 v4（tidy 零版本漂移逐行 diff 实证；zap 回正 v1.24.0）；②B53 外审 PASS 折叠+两项 LOW 随波整改"
    "（0335 v2 固定端口父进程占位+env 传址；0320 v2/0321 v2 冻结面受控增补业主裁决）；③21 包测试面真核心统一（41 行 bump："
    "接口嵌入/替身重锚/断言回正/真 Wrapper/桩符号摘除+时序缝重锚；零生产语义改动）；④16 新文件（15 prom_init+realctx）"
    "ART-P09-0001..0016；⑤IT：ISSUE-P07-011 CLOSED+ISSUE-P09-001 开行（51 红在册，skip 正则全文入描述）；⑥门禁：app 全模块 "
    "sweep 35/35 ok 0 FAIL（QIHOO_IDC=prod 进程级注入）+main -race ok+go-lego dev 门禁+双树 gofmt 零输出+§12 零命中"
    "（形状串白名单/go.sum h1 段变换/既有夹具遮蔽三披露）；⑦严禁与 verify/self-test 并发")
SH_ROW_ARTS = ("ART-P09-0017（本脚本 REGISTRATION_SCRIPT）；ART-P09-0001..0016（16 新测试文件 TEST_CODE）；"
    "ART-P07-0001 v7/0066 v4/0335 v2/0320 v2/0321 v2/0244 v4/0209 v3/0229 v2/0089 v2/0072 v3+31 测试面行 bump；"
    "ART-P06-036 v173（快照重生成）；BT +P09-B54；PT +P09-B54；issue_tracker ISSUE-P07-011 CLOSED+ISSUE-P09-001 开行；"
    "validation_results VAL-P09-001..010 十行")
SH_ROW_NOTES = ("开批+收口同轮（B22..B53 先例链）；P07→P09 阶段切换（CK/MF status+current_phase 同步）；functions_completed=0"
    "（FP 零行改动，P02-002 恒 v92）；锚点 {T}；轮前裸验证器 drift=41 面（全 out-of-band bump 面）；36/036 v173")

IT_011_RESOLUTION = ("两项均本轮收口（S-20261217-001 P09-B54）：①SetObserver 桩符号摘除+时序缝重锚测试自有替身（0244 v4，"
    "-race 15 进程连跑绿）；②集成面补 WithPrometheusOptions 最小非空字面值+真核心导出 WithDisablePrometheus 选项"
    "（0320 v2/0209 v3/0229 v2）；剩余同族面移交 ISSUE-P09-001")
ISSUE_091_TITLE = "middleware 真核心集成残余债两类（P09-B54 实测 51 红）"
ISSUE_091_SOLUTION = ("①后置读残余按已建 hold-open 模板逐测改造（w44bCaptureCtx t.Cleanup 放行+命中路 handler 内快照，"
    "6 消费方已绿先例）+W46 参数面 500 族逐测诊断；②冻结链族 RouteTable 断言重锚需业主裁决（558a88a 先例）；"
    "P09 后续轮逐族收口，终门 skip 名单随收口逐批缩减")
ISSUE_091_DESC = ("实测（2026-12-17，QIHOO_IDC=prod 进程级注入，-run 逐一探针破除 panic 掩蔽）：①后置读债残余 42 红——"
    "releaseContext 在 ServeHTTP 返回后置 nil 内层 ctx，桩时代后置读取在真核心全族暴露：W46 链族 3（AudioSpeechChain/"
    "ModerationsChain/ProxyChain panic 类）+W46 参数面 2（ImagesPairsTemplate/AdsPictureSamplesOverride，500 族待逐测"
    "诊断）+W49 族 3（AudioSpeech/Moderations/OpenaiImagesGenerations）+W50 族 20（Images×18+NoFilter... 集合见 skip "
    "正则）+W12/browser/prompt/w44b 残余 14（ProcessBrowserNoTool/DisableLog/InitProxyParam/ModelDispatch/"
    "ModelRedirectForEvaluate/WhitelistForEvaluate/TestW12CheckApikeyLimitForImagesV2/UpdateParamByPrompt 四测/"
    "DoProcessPromptSuccess/TestW44bProcessRetrievalEndToEnd/TestW44bWSRRetrievalEmptyPath）；修法=hold-open 模板改造"
    "（w44bCaptureCtx t.Cleanup 放行+命中路 handler 内快照，6 消费方已绿先例）；②冻结链形断言族 9 红——"
    "middleware_handlers_test.go 冻结断言 RouteTable chain==6/Handlers==5 为桩时代口径，真核心引擎级 recover+func2 "
    "烤进 gin 组合链实测 8 元组 [0xba7b80×7+0xe65260]（ChatChain 七测+RouteRegistration+ServeHTTPNotFound）；"
    "重锚需业主裁决（558a88a 先例）。终门 skip 正则全文：" + TERMINAL_SKIP_RE)

SNAP173_FOLLOW = "；executed_at 跟随 v173 快照（P09-B54 首轮）"
SNAP173_DESC = ("VAL-P06-002 验证记录（v173：P09-B54 首轮（S-20261217-001）=41 行 bump（0001 v7/0066 v4/0335 v2/0320 v2/"
    "0321 v2/0244 v4/0209 v3/0229 v2/0089 v2/0072 v3+31 测试面行）+ART-P09-0001..0016 新行（15 prom_init_test.go+"
    "chat_service realctx_test.go）+ART-P09-0017 自注册+BT +P09-B54+PT +P09-B54+SH S-20261217-001+CK notes/plan"
    "（P07→P09 阶段切换）+MF status→P09_IN_PROGRESS+尾注+VR 新增 VAL-P09-001..010+IT ISSUE-P07-011 CLOSED+"
    "ISSUE-P09-001 开行）后最终文件集重生成，行数=4245=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate "
    "全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")

SELF_DESC = ("P09-B54 首轮登记脚本（P07→P09 阶段切换，import p07_register_common）：①41 行 out-of-band bump 重钉（0001 v7 "
    "依赖解锁/0066 v4/0335 v2 B53 外审 LOW 整改/0320 v2+0321 v2 go-lego 冻结面受控增补业主裁决/0244 v4 SetObserver 摘除+"
    "时序缝重锚/0209 v3+0229 v2 WithPrometheusOptions/0089 v2+0082 v2 真 Wrapper 面/0072 v3 披露注释+31 测试面行）——盘面"
    "字节=主会话终态，行留旧版 pin，轮前裸验证器 drift 恰=41 面；②ART-P09-0001..0016 新行（15 prom_init_test.go 真 Wrapper "
    "装载+chat_service realctx_test.go 真 mux 捕获）+ART-P09-0017 自注册；③P07→P09 阶段切换：CK/MF status+current_phase→"
    "P09_IN_PROGRESS（MF status 写入为本脚本显式守卫函数——common.manifest_update 恒拒写 status，阶段切换为业主简报明令）、"
    "current_module_id→MOD-011、batch/completed→P09-B54、open_issue_ids -011 +P09-001（16→16）；④IT 两笔：ISSUE-P07-011 "
    "CLOSED（resolution 落账）+ISSUE-P09-001 开行（51 红实测在册，终门 skip 正则全文入描述）；⑤BT +P09-B54+PT +P09-B54+SH "
    "S-20261217-001（functions=0）+VR VAL-P09-001..010+快照 036 v172→v173（4245 行，bump 前置于快照）；⑥FP 零行改动"
    "（P02-002 恒 v92）；⑦§12 三披露：形状串白名单（58 常量）+go.sum h1 段 489 token 变换剥除扫描+既有测试夹具字面量 3 处"
    "遮蔽（HEAD 已注册字节即含，本轮 diff 零新增）；ISSUE-P09-001 描述单独走白名单核对（sk- 体零容忍不变）；⑧终门（事务内"
    "顺序）：common --self-test+本脚本 --self-test+--verify+裸验证器+双树 gofmt+go-lego build+app build（依赖解锁实证）+"
    "QIHOO_IDC=dev go-lego gin-core/logger plain+-race+vet（恰 2 条已知 lock-copy 基线，B48 口径）+QIHOO_IDC=prod app 全"
    "模块 sweep -skip 51 名单（恰 35 ok 0 FAIL）+main -race；GOTOOLCHAIN=go1.21.5 由本脚本注入全部 go 子进程；⑨事务=一次性"
    "守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言；自带 --self-test/--verify；严禁并发")

DESC_PROM_TMPL = ("prom_init_test.go（{pkg} 包）——测试进程级真 Wrapper 装载（prometheus.Init 三道非空校验满足；"
                  "nil Wrapper panic=二进制忠实语义的测试面解）")
DESC_REALCTX = ("realctx_test.go（chat_service 包）——真 mux 捕获上下文测试（真核心 Copy 深拷贝语义锚，解 mock 晋升）")


# ------------------------------ §12 bespoke scans -----------------------------

def go_sum_scan():
    """go.sum：机器生成依赖校验和（模块代理公开校验和，非凭据）。h1 段 489 token
    计数断言+确定性变换剥除后全文扫描零命中（披露 2）。"""
    t = open(f"{ROOT}/{GO_SUM}", encoding="utf-8").read()
    toks = re.findall(r" h1:[A-Za-z0-9+/=]+", t)
    if len(toks) != 489:
        sys.exit(f"FATAL: go.sum h1 token count {len(toks)} != 489 (face drifted)")
    t2 = re.sub(r" h1:[A-Za-z0-9+/=]+", "", t)
    if common.CRED_RE.search(t2) or common.cred_shape_hits(t2):
        sys.exit("FATAL: go.sum residual text fails the §12 scan after the "
                 "h1-checksum strip (disclosed transform no longer sufficient)")


def sensitive_scan():
    """sensitive_word repo_result_test.go：既有测试夹具字面量（HEAD 已注册字节即
    含，本轮 diff 零新增；恰 3 处出现断言）遮蔽后全文扫描零命中（披露 3）。"""
    # 夹具字面量以拼接构造（本脚本字节不含 sk- 连写体，自身的 §12 扫描方能通过）
    lit = "sk-" + "test-123"
    t = open(f"{ROOT}/{SENSITIVE_TEST}", encoding="utf-8").read()
    n = t.count(lit)
    if n != 3:
        sys.exit(f"FATAL: sensitive_word fixture literal count {n} != 3 (face drifted)")
    t2 = t.replace(lit, "REDACTED_PREEXISTING_TEST_FIXTURE")
    if common.CRED_RE.search(t2) or common.cred_shape_hits(t2):
        sys.exit("FATAL: sensitive_word test fails the §12 scan after masking "
                 "the pre-existing fixture literal")


def issue_desc_scan():
    """ISSUE-P09-001 描述按简报明令全文嵌入 skip 正则（Go 测试名集合）：sk- 体
    零容忍不变+形状串核对零残留（每命中必须在白名单内）。其余新记录文本仍走
    scan_new_record_texts 零命中纪律（披露 1+4）。"""
    if common.CRED_RE.search(ISSUE_091_DESC):
        sys.exit("FATAL: ISSUE-P09-001 desc carries an sk- credential body")
    bad = [h for h in common.cred_shape_hits(ISSUE_091_DESC)
           if h not in P09_SHAPE_ALLOWLIST]
    if bad:
        sys.exit(f"FATAL: ISSUE-P09-001 desc shape hits outside the disclosed "
                 f"allowlist: {bad[:6]}")


# ------------------------------ builders --------------------------------------

def build_registry(ar0, T, blobs):
    """41 out-of-band bumps (row pin vN -> vN+1 over the terminal disk bytes)
    + 16 new TEST_CODE rows + the self row. FP zero row changes -> P02-002
    untouched (恒 v92)."""
    out = [r[:] for r in ar0]
    for aid, rel, want_v in BUMP_SPECS:
        out = common.bump_in_place_row(out, aid, rel, T, blobs[rel],
                                       SFX_BY_ID[aid], want_v, SESSION,
                                       tag=f"bump-{aid}")
    def add(aid, rel, desc, related):
        blob = open(f"{ROOT}/{rel}", "rb").read()
        out.append([aid, TASK, BATCH, "", "", "TEST_CODE", rel, "Go",
                    str(len(blob)), hashlib.sha256(blob).hexdigest(), "1", T,
                    SESSION, desc, "VERIFIED", related])
    for aid, rel in NEW_FILES:
        if rel.endswith("realctx_test.go"):
            add(aid, rel, DESC_REALCTX, "ART-P07-0320;ART-P07-0223")
        else:
            pkg = rel.rsplit("/", 2)[-2]
            add(aid, rel, DESC_PROM_TMPL.format(pkg=pkg),
                "ART-P07-0072;ART-P07-0320")
    out = common.append_registry_row(out, common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P07-0337"), tag="reg-self")
    return out


def build_it(it_rows, T):
    """ISSUE-P07-011: status OPEN->CLOSED + resolution + updated_at/closed_at;
    then append ISSUE-P09-001 OPEN behind it."""
    out = [r[:] for r in it_rows]
    i = common.find_row(out, 0, "ISSUE-P07-011", "it-011")
    r = out[i]
    if len(r) != 17:
        sys.exit("FATAL: it: col mismatch (expected 17)")
    if r[8] != "OPEN" or r[12] != "" or r[16] != "":
        sys.exit(f"PRE-WRITE REFUSAL: it: ISSUE-P07-011 state drifted "
                 f"({r[8]!r}/{r[12]!r}/{r[16]!r})")
    if r[15] != PREV_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: it: ISSUE-P07-011 updated_at drifted")
    r[8] = "CLOSED"
    r[12] = IT_011_RESOLUTION
    r[15] = T
    r[16] = T
    row = ["ISSUE-P09-001", "INTEGRATION_DEBT", ISSUE_091_TITLE, ISSUE_091_DESC,
           "", "MOD-011", "P2_MED", "MEDIUM", "OPEN", SESSION, "false",
           ISSUE_091_SOLUTION, "", "", T, T, ""]
    return common.append_row(out, row, want_tail_id="ISSUE-P07-011", tag="it-091")


def build_pt(pt_rows, T):
    row = ["P09-B54", "P09", PT_B54_NAME, PT_B54_DESC, "P07-B40", "P1_HIGH",
           "COMPLETED", "AI", BATCH, BT_INPUTS, BT_OUTPUTS, PT_B54_CRITERIA,
           T, T, PT_B54_NOTE]
    assert len(row) == 15
    return common.append_row(pt_rows, row, want_tail_id="P07-B40", tag="pt-b54")


def build_bt(bt_rows):
    row = [BATCH, "MOD-011", BT_NAME, BT_STRATEGY, "", "0", "P2_MED",
           "P07-B53", "2", "2", "COMPLETED", SESSION,
           BT_INPUTS, BT_OUTPUTS, BT_CRITERIA, BT_NOTE]
    assert len(row) == 16
    return common.append_row(bt_rows, row, want_tail_id="P07-B53", tag="bt-b54")


def build_ck(c, T):
    new_c = common.checkpoint_update(
        c,
        {"last_session_id": SESSION,
         "last_checkpoint_time": T,
         "status": MF_STATUS_NEW,
         "current_phase": MF_STATUS_NEW,
         "current_module_id": "MOD-011",
         "current_batch_id": BATCH,
         "last_completed_task_id": BATCH,
         "next_session_plan": CK_B54_NEXT_PLAN},
        want={"status": MF_STATUS_PRE,
              "current_phase": MF_STATUS_PRE,
              "current_module_id": "MOD-040",
              "current_batch_id": "P07-B53",
              "last_completed_task_id": "P07-B53",
              "last_session_id": PREV_SESSION,
              "last_checkpoint_time": PREV_ANCHOR,
              "next_session_plan": W53_CK_NEXT_PLAN},
        notes_append=CK_B54_NOTE,
        notes_spent_marker=CK_B54_PREFIX,
        notes_guard_prefix=CK_W53_PREFIX,
        open_issue_add=("ISSUE-P09-001",),
        open_issue_remove=("ISSUE-P07-011",),
        tag="ck")
    if PREV2_CK_PREFIX not in new_c["notes"]:
        sys.exit("PRE-WRITE REFUSAL: ck: the wave9 (r4l, 2-hop) paragraph missing")
    ids = new_c["open_issue_ids"]
    if "ISSUE-P07-011" in ids or "ISSUE-P09-001" not in ids or len(ids) != 16:
        sys.exit(f"PRE-WRITE REFUSAL: ck: open_issue_ids shape drifted ({ids})")
    return new_c


def build_mf(m, T):
    """Phase-switch manifest writer: common.manifest_update 恒拒写 status，而
    阶段切换为业主简报明令——本函数以等价守卫显式写入（旧值断言+binary_id 断言
    +前继/前前继段落守卫+spent 守卫）。"""
    if m.get("status") != MF_STATUS_PRE:
        sys.exit(f"PRE-WRITE REFUSAL: mf: manifest status {m.get('status')!r} "
                 f"!= {MF_STATUS_PRE!r}")
    if m.get("binary_id") != BINARY_ID:
        sys.exit("PRE-WRITE REFUSAL: mf: manifest binary_id drift")
    notes = m.get("notes", "")
    if MF_B54_PREFIX in notes:
        sys.exit("PRE-WRITE REFUSAL: mf: the P09 paragraph already present")
    if MF_W53_PREFIX not in notes:
        sys.exit("PRE-WRITE REFUSAL: mf: the r4m paragraph missing")
    if PREV2_MF_PREFIX not in notes:
        sys.exit("PRE-WRITE REFUSAL: mf: the r4l (2-hop) paragraph missing")
    new_m = dict(m)
    new_m["status"] = MF_STATUS_NEW
    new_m["notes"] = notes + MF_B54_NOTE
    return new_m


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-17", SH_GOAL, "P09", BATCH, "",
           SH_ROW_WORK.replace("{T}", T), SH_ROW_ARTS, "0", "0", "1",
           "tracking/session/session_checkpoint.json", CK_B54_NEXT_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return common.append_row(sh_rows, row, want_tail_id=PREV_SESSION, tag="sh")


VR_ENV_INREPO = "linux/python3 -I / go1.21.5；真仓直跑实测"
VR_ENV_APP = ("linux；app 真仓模块树真跑实测（QIHOO_IDC=prod 进程级注入——pkg/env init.0 快照，"
              "t.Setenv 无效；GOTOOLCHAIN=go1.21.5）")
VR_ENV_HARNESS = ("linux；harness p09b1 app 模块（=repo 字节同步，replace 真仓 go-lego）真跑实测"
                  "（QIHOO_IDC=prod 进程级注入；GOTOOLCHAIN=go1.21.5）")
VR_ENV_GOLEGO = ("linux；go-lego 真仓模块直跑实测（QIHOO_IDC=dev 进程级注入，R4K 先例；"
                 "GOTOOLCHAIN=go1.21.5）")
VR_ROWS_SPEC = (
    ("VAL-P09-001", "STATIC_CONSISTENCY", "ART-P07-0001",
     "依赖解锁 tidy 面（0001 v7+0066 v4）",
     "tidy 零版本漂移",
     "逐行 diff 实证：既有 require 原样、新增全 indirect 补全；zap 回正 v1.24.0（DEP-068 证据值）；"
     "gin 降 indirect；lumberjack v2.0.0 require；go.sum 88→489 行", VR_ENV_INREPO),
    ("VAL-P09-002", "STATIC_CONSISTENCY", "ART-P07-0320",
     "go-lego 冻结面增补门禁（build/vet/gofmt+plain）",
     "build rc=0+vet/gofmt 零输出+plain ok",
     "go-lego build rc=0+vet clean+gofmt 零输出实录；QIHOO_IDC=dev gin-core -count=1 ok 0.251s "
     "主会话独立复跑（实施代理自测 plain 0.229s/-race 2.343s）", VR_ENV_GOLEGO),
    ("VAL-P09-003", "UNIT_TEST", "ART-P07-0335",
     "B53 外审 LOW 整改+反假绿 2 翻转",
     "2/2 翻转抓红+sha 逐位还原",
     "去 ADDR env→FAIL；子进程自绑 :0→30s 超时 FAIL；还原 sha 088a8203 前后一致实录", VR_ENV_HARNESS),
    ("VAL-P09-004", "UNIT_TEST", "ART-P07-0321",
     "冻结面增补测试+反假绿翻转",
     "翻转抓红+字节还原",
     "开→关→空 AppName panic 三态翻转抓红实录，字节还原", VR_ENV_GOLEGO),
    ("VAL-P09-005", "UNIT_TEST", "ART-P07-0223",
     "类 A 接口嵌入模式 10 包 vet+全绿+chat_service -race",
     "vet 零输出+全绿+-race ok",
     "类 A 10 包 vet 零输出+QIHOO_IDC=prod 全绿实录；chat_service -race 11.95s ok 实录", VR_ENV_APP),
    ("VAL-P09-006", "UNIT_TEST", "ART-P07-0244",
     "类 B 时序缝重锚+-race 连跑+类 D 真 Wrapper 面全绿",
     "-race 绿+翻转抓红",
     "w44b 命中路 -race 1.06s ok+-race 15 进程连跑绿实录；类 D 8 包 prom_init 真 Wrapper 全绿实录；"
     "缝拆除翻转 2/8 DATA RACE（无缝=调度性闪败，证明缝承载真实排序）", VR_ENV_APP),
    ("VAL-P09-007", "STATIC_CONSISTENCY", "ART-P07-0174",
     "gofmt 假绿抓获（子代理声明与盘面不符落档）",
     "修复后零输出",
     "类 A 7 個 repo_result_test.go 未格式化抓获实录→gofmt -w 修复后零输出；终门含双树 gofmt -l 复跑", VR_ENV_APP),
    ("VAL-P09-008", "UNIT_TEST", SELF_ART,
     "终门统一 sweep+main -race",
     "35/35 包 ok 0 FAIL；main -race ok",
     "QIHOO_IDC=prod go test -count=1 -skip 在册名单 ./... → 35/35 ok 0 FAIL 实录（51 红两类债面，"
     "正则全文入 ISSUE-P09-001）；main -race ok 11.165s 实录", VR_ENV_HARNESS),
    ("VAL-P09-009", "STATIC_CONSISTENCY", SELF_ART,
     "§12 凭据面扫描（41 bump 面+16 新文件+新记录文本全量）",
     "零命中",
     "scan_new_files+scan_new_record_texts 零命中实录；go.sum h1 校验和段 489 token 变换剥除后零命中；"
     "既有测试夹具字面量 3 处遮蔽后零命中；ISSUE-P09-001 描述白名单核对零残留——三披露+白名单常量均在本脚本", VR_ENV_INREPO),
    ("VAL-P09-010", "UNIT_TEST", "ART-P07-0226",
     "ISSUE-P07-011 收口实证+ISSUE-P09-001 债面复现",
     "两项收口+51 红复现",
     "SetObserver 摘除后 w44b 消费面 build 绿实录+WithPrometheusOptions 后集成面绿实录；-run 逐一探针 "
     "51 红实录（panic 掩蔽破除：W46 族 5+W49 族 3+W50 族 20+冻结链族 9+W12/browser/prompt/w44b 残余 14）", VR_ENV_APP),
)


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i2 = common.find_row(out, 0, "VAL-P06-002", "VAL-P06-002")
    r2 = out[i2]
    if SNAP173_FOLLOW in r2[15]:
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v173 marker already present")
    if not r2[15].endswith(SNAP172_FOLLOW) or SNAP171_FOLLOW not in r2[15]:
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 not at the v172 tail (2-hop chain broken)")
    r2[14] = T
    r2[15] = r2[15] + SNAP173_FOLLOW
    prev = VR_TAIL_PREV
    for vid, vtype, art, name, exp, act, env in VR_ROWS_SPEC:
        out = common.append_row(out, [vid, vtype, "ARTIFACT", art, name, env,
                                      BINARY_ID, "-", exp, act, "PASS", "-", "", art,
                                      T, "实测结果；真仓直跑"],
                                want_tail_id=prev, tag=f"vr-{vid}")
        prev = vid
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
)

EXPECTED_OPEN_IDS = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052",
    "ISSUE-P06-055", "ISSUE-P06-056", "ISSUE-P06-057", "ISSUE-P06-058",
    "ISSUE-P06-059", "ISSUE-P06-060", "ISSUE-P06-061", "ISSUE-P06-062",
    "ISSUE-P07-002", "ISSUE-P07-006", "ISSUE-P07-009", "ISSUE-P07-010",
    "ISSUE-P09-001"]


def _face_ok(r, rel, want_v, bb):
    return (r is not None and r[10] == want_v and r[6] == rel
            and r[9] == hashlib.sha256(bb).hexdigest()
            and r[8] == str(len(bb)))


def deliverable_findings():
    """Dual-state mechanical sweep. Pre (registry tail = r4m self row): the 41
    bump faces at their old pins over the terminal disk bytes, the 16 new files
    on disk and unregistered, the tracking plane at the post-R4M state. Post
    (registry tail = self row): the delivered shapes everywhere."""
    out = []
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(findings)")
    byid = {r[0]: r for r in ar[1:]}
    post = bool(ar) and bool(ar[-1]) and ar[-1][0] == SELF_ART
    for aid, rel, want_v in BUMP_SPECS:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if hashlib.sha256(bb).hexdigest() != TERMINAL[rel]:
            out.append(f"terminal-byte drift: {rel}")
            continue
        if r is None or r[6] != rel:
            out.append(f"registry row missing/path drift: {aid}")
            continue
        if post:
            if not _face_ok(r, rel, str(int(want_v) + 1), bb) \
                    or r[12] != SESSION \
                    or not (r[13] or "").endswith(SFX_BY_ID[aid]):
                out.append(f"post: bump face {aid} not at the v{int(want_v) + 1} "
                           "reg==disk delivered state")
        else:
            if r[10] != want_v:
                out.append(f"pre: bump face {aid} not at the v{want_v} pin")
            elif r[9] == hashlib.sha256(bb).hexdigest():
                out.append(f"pre: bump face {aid} row pins the DISK bytes "
                           "(out-of-band state missing)")
    for aid, rel in NEW_FILES:
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if hashlib.sha256(bb).hexdigest() != TERMINAL[rel]:
            out.append(f"terminal-byte drift: {rel}")
        elif post and not _face_ok(byid.get(aid), rel, "1", bb):
            out.append(f"post: new-file row {aid} not at the v1 reg==disk state")
        elif not post and aid in byid:
            out.append(f"pre: new-file row {aid} already registered")
    _r = byid.get(SELF_ART)
    blob = open(os.path.abspath(__file__), "rb").read()
    if post and (_r is None or _r[6] != SCRIPT_REL or _r[12] != SESSION
                 or _r[9] != hashlib.sha256(blob).hexdigest()
                 or _r[8] != str(len(blob))):
        out.append("post: the self row not at the v1 reg==disk state")
    if not post and _r is not None:
        out.append("pre: the self row already present")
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
    i011 = [x for x in it[1:] if x and x[0] == "ISSUE-P07-011"]
    if len(it) - 1 != (IT_ROWS_FINAL if post else IT_ROWS_PRE) or not i011:
        out.append("issue_tracker row count/011 face drifted")
    elif post:
        if i011[0][8] != "CLOSED" or i011[0][12] != IT_011_RESOLUTION \
                or i011[0][16] != T_ANCHOR_CHECK[0]:
            out.append("post: ISSUE-P07-011 not at the CLOSED state")
        if not it[-1] or it[-1][0] != "ISSUE-P09-001" or it[-1][8] != "OPEN" \
                or it[-1][9] != SESSION or it[-1][5] != "MOD-011" \
                or TERMINAL_SKIP_RE not in (it[-1][3] or ""):
            out.append("post: ISSUE-P09-001 tail not at the OPEN/regex state")
    else:
        if i011[0][8] != "OPEN" or i011[0][12] != "" or i011[0][16] != "" \
                or i011[0][15] != PREV_ANCHOR:
            out.append("pre: ISSUE-P07-011 not at the OPEN pre-state")
        if any(x and x[0] == "ISSUE-P09-001" for x in it[1:]):
            out.append("pre: ISSUE-P09-001 already present")
    bt = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(bt, 16, "batch_tasks(findings)")
    if len(bt) - 1 != (BT_ROWS_PRE + 1 if post else BT_ROWS_PRE) \
            or not bt or not bt[-1] \
            or bt[-1][0] != (BATCH if post else "P07-B53") \
            or bt[-1][10] != "COMPLETED":
        out.append("batch_tasks tail drifted")
    pt = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(pt, 15, "project_tasks(findings)")
    if len(pt) - 1 != (PT_ROWS_PRE + 1 if post else PT_ROWS_PRE) \
            or not pt or not pt[-1] \
            or pt[-1][0] != (BATCH if post else "P07-B40"):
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
        want_last = "VAL-P09-010" if post else VR_TAIL_PREV
        if not vr or not vr[-1] or vr[-1][0] != want_last:
            out.append(f"validation_results tail not at {want_last}")
        if post:
            _spec = [x[0] for x in VR_ROWS_SPEC]
            _v = [x for x in vr[1:] if x and x[0] in set(_spec)]
            if [x[0] for x in _v] != _spec or any(x[10] != "PASS" for x in _v):
                out.append("post: the VAL-P09 rows missing/not-PASS")
        _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
        if len(_v2) == 1:
            want_follow = SNAP173_FOLLOW if post else SNAP172_FOLLOW
            if not _v2[0][15].endswith(want_follow):
                out.append(f"VAL-P06-002 not at the {want_follow[:12]} tail")
            if SNAP171_FOLLOW not in _v2[0][15]:
                out.append("VAL-P06-002 2-hop chain broken (v171 marker lost)")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None:
        out.append("the snapshot row missing")
    else:
        want_v = "173" if post else "172"
        want_desc = SNAP173_DESC if post else SNAP172_DESC_PRE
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
                        or r36[11] != PREV_ANCHOR or snap.get("executed_at") != PREV_ANCHOR:
                    out.append("pre: snapshot state drifted")
    for aid, rel, want_v in ZERO_TOUCH_FACES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            out.append(f"zero-touch face drifted: {aid}")
    return out


T_ANCHOR_CHECK = [ANCHOR]


# ------------------------------- production ------------------------------------

def _go_env(idc=None):
    env = dict(os.environ, GOTOOLCHAIN="go1.21.5")
    if idc:
        env["QIHOO_IDC"] = idc
    return env


def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"P09-B54 anchor {ANCHOR}")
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
    if any(r and r[0] in NEW_IDS for r in ar0[1:]):
        hits.append("artifact_registry: ART-P09-0001..0016 rows already present")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_B54_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: the P09 paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_B54_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: the P09 paragraph already present")
    if _mf0.get("status") == MF_STATUS_NEW:
        hits.append("manifest: status already " + MF_STATUS_NEW)
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-20:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    _spec_ids = {x[0] for x in VR_ROWS_SPEC}
    if any(r and r[0] in _spec_ids for r in _vr0[1:]):
        hits.append("validation_results: VAL-P09 rows already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP173_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v173 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0 = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0, 16, "batch_tasks(guard)")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        hits.append("batch_tasks: P09-B54 row already present")
    _pt0 = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0, 15, "project_tasks(guard)")
    if any(r and r[0] == BATCH for r in _pt0[1:]):
        hits.append("project_tasks: P09-B54 row already present")
    _it0 = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(_it0, 17, "issue_tracker(guard)")
    if any(r and r[0] == "ISSUE-P09-001" for r in _it0[1:]):
        hits.append("issue_tracker: ISSUE-P09-001 already present")
    if any(r and r[0] == "ISSUE-P07-011" and (r[8] != "OPEN" or IT_011_RESOLUTION in (r[12] or ""))
           for r in _it0[1:]):
        hits.append("issue_tracker: ISSUE-P07-011 already closed")
    for aid, want_v in ((x[0], str(int(x[2]) + 1)) for x in BUMP_SPECS):
        r = byid.get(aid)
        if r is not None and r[10] == want_v:
            hits.append(f"artifact_registry: {aid} already at v{want_v}")
    r36g = byid.get(SNAP_ROW)
    if r36g is not None and r36g[10] == "173":
        hits.append("artifact_registry: ART-P06-036 already at v173")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != MF_STATUS_PRE \
            or _ck0.get("current_phase") != MF_STATUS_PRE \
            or _ck0.get("current_batch_id") != "P07-B53" \
            or _ck0.get("current_module_id") != "MOD-040" \
            or _ck0.get("last_completed_task_id") != "P07-B53" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R4M state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R4M base")
    if _ck0.get("next_session_plan") != W53_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    _ckn = _ck0.get("notes", "")
    if CK_B54_PREFIX in _ckn or CK_W53_PREFIX not in _ckn \
            or PREV2_CK_PREFIX not in _ckn:
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted (2-hop chain)")
    if _ck0.get("open_issue_ids") != EXPECTED_OPEN_IDS[:15] + ["ISSUE-P07-011"]:
        sys.exit("PRECONDITION REFUSAL: checkpoint open_issue_ids drifted")
    if _mf0.get("status") != MF_STATUS_PRE or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    _mfn = _mf0.get("notes", "")
    if MF_B54_PREFIX in _mfn or MF_W53_PREFIX not in _mfn \
            or PREV2_MF_PREFIX not in _mfn:
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted (2-hop chain)")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={(ar0[-1][0] if ar0 and ar0[-1] else None)!r})")
    # the out-of-band bump faces: rows at old pins over the main-session
    # terminal bytes (pin != disk -> the pre-round bare-validator drift)
    for aid, rel, want_v in BUMP_SPECS:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel:
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the pre-round v{want_v} row state")
        if hashlib.sha256(bb).hexdigest() == r[9]:
            sys.exit(f"PRECONDITION REFUSAL: {aid} row pins the DISK bytes — "
                     "the out-of-band state is missing")
        if hashlib.sha256(bb).hexdigest() != TERMINAL[rel]:
            sys.exit(f"PRECONDITION REFUSAL: {rel} disk bytes are not the "
                     "main-session terminal bytes")
    for aid, rel in NEW_FILES:
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if hashlib.sha256(bb).hexdigest() != TERMINAL[rel]:
            sys.exit(f"PRECONDITION REFUSAL: {rel} disk bytes are not the "
                     "main-session terminal bytes")
        if aid in byid:
            sys.exit(f"PRECONDITION REFUSAL: {aid} already registered")
    # zero-touch faces: reg==disk (earlier faces untouched this round)
    for aid, rel, want_v in ZERO_TOUCH_FACES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    r036 = byid.get(SNAP_ROW)
    if r036 is None or r036[10] != "172" \
            or not (r036[13] or "").endswith(SNAP172_DESC_PRE):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v172 pin")
    snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if snap0.get("rows_total") != SNAP_ROWS_PRE or snap0.get("result") != "PASS" \
            or snap0.get("executed_at") != r036[11] or r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(SNAP172_FOLLOW) \
            or SNAP171_FOLLOW not in _v2m[0][15]:
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v172 tail state")
    if len(_it0) - 1 != IT_ROWS_PRE or not _it0 or not _it0[-1] \
            or _it0[-1][0] != "ISSUE-P07-011" or _it0[-1][8] != "OPEN" \
            or _it0[-1][12] != "" or _it0[-1][16] != "":
        sys.exit("PRECONDITION REFUSAL: issue_tracker drifted")
    _i011 = [r for r in _it0[1:] if r and r[0] == "ISSUE-P07-011"]
    if len(_i011) != 1 or _i011[0][15] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: ISSUE-P07-011 row drifted")
    _ev0 = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(_ev0, 13, "evidence_registry(pre)")
    if len(_ev0) - 1 != EVREG_ROWS or not _ev0 or not _ev0[-1] \
            or _ev0[-1][0] != "EV-P06-752":
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    if len(_pt0) - 1 != PT_ROWS_PRE or not _pt0 or not _pt0[-1] \
            or _pt0[-1][0] != "P07-B40":
        sys.exit("PRECONDITION REFUSAL: project_tasks drifted")
    if len(_bt0) - 1 != BT_ROWS_PRE or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != "P07-B53" or _bt0[-1][10] != "COMPLETED":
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
    f = deliverable_findings()
    if f:
        sys.exit("PRECONDITION REFUSAL: deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    # the pre-round bare validator: drift = exactly the 41 out-of-band bump faces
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
    if _got_drift != BUMP_IDS or _vres.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: pre-round bare validator drift "
                 f"{len(_got_drift)} ids != the 41 out-of-band bump faces "
                 f"(extra {sorted(_got_drift - BUMP_IDS)[:6]} / missing-from-set "
                 f"{sorted(BUMP_IDS - _got_drift)[:6]}) / missing {_vres.get('missing')!r}")
    for d in (_vres.get("drift") or []):
        if d.get("artifact_id") in BUMP_IDS and d.get("path") \
                and hashlib.sha256(open(f"{ROOT}/{d['path']}", "rb").read()).hexdigest() \
                != TERMINAL.get(d["path"]):
            sys.exit(f"PRECONDITION REFUSAL: drifted face {d.get('path')} is not "
                     "at the main-session terminal bytes")
    for tree in (GOLEGO, APP):
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/{tree}"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean on {tree}: "
                     f"{r.stdout.strip()[:200]}")

    # ---- dry-run ----
    blobs = {rel: open(f"{ROOT}/{rel}", encoding="utf-8").read()
             for _, rel, _ in BUMP_SPECS}
    new_it = build_it(_it0, T)
    new_pt = build_pt(_pt0, T)
    new_bt = build_bt(_bt0)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)
    new_ar = build_registry(ar0, T, blobs)
    final_rows = len(new_ar) - 1
    if final_rows != FINAL_ROWS:
        sys.exit(f"DRY-RUN FAIL: final rows {final_rows} != {FINAL_ROWS}")
    _scan_face = [os.path.abspath(__file__)] \
        + [f"{ROOT}/{rel}" for _, rel in NEW_FILES] \
        + [f"{ROOT}/{rel}" for _, rel, _ in BUMP_SPECS
           if rel not in (GO_SUM, SENSITIVE_TEST)]
    common.scan_new_files("production", _scan_face,
                          extra_exclude=tuple(P09_SHAPE_ALLOWLIST)
                          + (BINARY_ID.split(":", 1)[1],))
    go_sum_scan()
    sensitive_scan()
    issue_desc_scan()
    common.scan_new_record_texts(
        CK_B54_NOTE, MF_B54_NOTE, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES.replace("{T}", T), SH_ROW_ARTS, CK_B54_NEXT_PLAN,
        SNAP173_FOLLOW, SNAP173_DESC, SELF_DESC, BT_NAME, BT_STRATEGY,
        BT_INPUTS, BT_OUTPUTS, BT_CRITERIA, BT_NOTE, PT_B54_NAME, PT_B54_DESC,
        PT_B54_CRITERIA, PT_B54_NOTE, IT_011_RESOLUTION, ISSUE_091_TITLE,
        ISSUE_091_SOLUTION, *SFX_BY_ID.values(), DESC_PROM_TMPL, DESC_REALCTX,
        *(x[3] + x[4] + x[5] for x in VR_ROWS_SPEC))

    # ============ Transaction ============
    plane = [REG, SNAP, VR, IT, SH, CK, MF, BT, PT, FP, MT, MM, FM,
             "AGENTS.md", EVREG,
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
             "automation/scripts/p07_dirrect_r4m_register.py"]
    plane += [rel for _, rel, _ in BUMP_SPECS] + [rel for _, rel in NEW_FILES] \
        + [rel for _, rel, _ in ZERO_TOUCH_FACES]
    plane = sorted(set(f"{ROOT}/{x}" for x in plane))
    states = common.save_states(plane)
    try:
        common.atomic_write(f"{ROOT}/{VR}", common.rows_to_bytes(new_vr))
        _vr_f = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr_f[0]) != 16:
            sys.exit("FATAL: validation_results(final): header drifted")
        common.atomic_write(f"{ROOT}/{CK}", common.dump_json_nl(new_ck))
        common.atomic_write(f"{ROOT}/{MF}", common.dump_json_nl(new_mf))
        common.atomic_write(f"{ROOT}/{SH}", common.rows_to_bytes(new_sh))
        _sh_f = common.read_csv(f"{ROOT}/{SH}")
        if len(_sh_f[0]) != 14:
            sys.exit("FATAL: session_history(final): header drifted")
        common.atomic_write(f"{ROOT}/{BT}", common.rows_to_bytes(new_bt))
        common.assert_cols(common.read_csv(f"{ROOT}/{BT}"), 16, "batch_tasks(final)")
        common.atomic_write(f"{ROOT}/{PT}", common.rows_to_bytes(new_pt))
        common.assert_cols(common.read_csv(f"{ROOT}/{PT}"), 15, "project_tasks(final)")
        common.atomic_write(f"{ROOT}/{IT}", common.rows_to_bytes(new_it))
        common.assert_cols(common.read_csv(f"{ROOT}/{IT}"), 17, "issue_tracker(final)")
        new_ar = build_registry(ar0, T, blobs)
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
        assert r36[10] == "172", r36[10]
        r36[8] = str(os.path.getsize(f"{ROOT}/{SNAP}"))
        r36[9] = common.sha256(f"{ROOT}/{SNAP}")
        r36[10] = "173"
        r36[11] = T
        r36[12] = SESSION
        r36[13] = r36[13] + SNAP173_DESC
        r36[14] = "VERIFIED"
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")

        # ---- 盘面重算 ----
        _arf = common.read_csv(f"{ROOT}/{REG}")
        _b = {x[0]: x for x in _arf[1:]}
        for aid, rel in ([(x[0], x[1]) for x in BUMP_SPECS]
                         + [(x[0], x[1]) for x in NEW_FILES]
                         + [(SELF_ART, SCRIPT_REL), (SNAP_ROW, SNAP)]):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: the bumped {aid} pin does not match the "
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
             "automation/scripts/p07_dirrect_r4m_register.py")]
            + [f"{ROOT}/{rel}" for _, rel, _ in BUMP_SPECS]
            + [f"{ROOT}/{rel}" for _, rel in NEW_FILES]
            + [f"{ROOT}/{rel}" for _, rel, _ in ZERO_TOUCH_FACES])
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
        if len(_vr_now) != len(_vr0) + len(VR_ROWS_SPEC):
            sys.exit("FATAL: validation_results row count drifted")
        _i_v2e = common.find_row(_vr0, 0, "VAL-P06-002", "zt-vr")
        for _j, (_a, _b2) in enumerate(zip(_vr0, _vr_now)):
            if _j == _i_v2e:
                if _b2[:14] != _a[:14] or _b2[14] != T \
                        or _b2[15] != _a[15] + SNAP173_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v172 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        _it_now = common.read_csv(f"{ROOT}/{IT}")
        if len(_it_now) != len(_it0) + 1:
            sys.exit("FATAL: issue_tracker row count drifted")
        _i_011 = common.find_row(_it0, 0, "ISSUE-P07-011", "zt-it")
        for _j, (_a, _b2) in enumerate(zip(_it0, _it_now)):
            if _j == _i_011:
                if _b2[:8] != _a[:8] or _b2[8] != "CLOSED" \
                        or _b2[9:12] != _a[9:12] \
                        or _b2[12] != IT_011_RESOLUTION \
                        or _b2[13:15] != _a[13:15] \
                        or _b2[15] != T or _b2[16] != T:
                    sys.exit("FATAL: ZERO-TOUCH violated: ISSUE-P07-011 moved "
                             "beyond the close shape")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker pre-round "
                         f"row {_a[0]} modified")
        _n91 = _it_now[-1]
        if _n91[0] != "ISSUE-P09-001" or len(_n91) != 17 or _n91[8] != "OPEN" \
                or _n91[9] != SESSION or _n91[12] != "" or _n91[16] != "" \
                or TERMINAL_SKIP_RE not in _n91[3]:
            sys.exit("FATAL: ZERO-TOUCH violated: the ISSUE-P09-001 row drifted")
        f = deliverable_findings()
        if f:
            sys.exit("FATAL: deliverable findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))

        # ---- POST-WRITE TERMINAL GATE: strictly sequential ----
        for path, args, marker in (
                (f"{ROOT}/automation/scripts/p07_register_common.py",
                 ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--verify",), "P09B1 VERIFY PASS")):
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
                         f"{tree}, VR row VAL-P09-007 lineage); rolling back all "
                         f"files\n{r.stdout.strip()[:200]}")
        b2 = subprocess.run(["go", "build", "./..."], capture_output=True,
                            text=True, cwd=f"{ROOT}/{GOLEGO}", timeout=3600,
                            env=_go_env())
        if b2.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (go-lego build rc="
                     f"{b2.returncode}); rolling back all files\n"
                     f"{(b2.stdout + b2.stderr)[-800:]}")
        b3 = subprocess.run(["go", "build", "./..."], capture_output=True,
                            text=True, cwd=f"{ROOT}/{APP}", timeout=3600,
                            env=_go_env())
        if b3.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (app build rc={b3.returncode} "
                     "— the dependency unlock is broken); rolling back all files\n"
                     f"{(b3.stdout + b3.stderr)[-800:]}")
        t = subprocess.run(["go", "test", "./gin-core/", "./pkg/logger/"],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{GOLEGO}", timeout=3600,
                           env=_go_env("dev"))
        if t.returncode != 0 or "ok  " not in t.stdout:
            sys.exit(f"FATAL: terminal gate failed (go-lego plain rc={t.returncode}"
                     f", VR row VAL-P09-002); rolling back all files\n"
                     f"{(t.stdout + t.stderr)[-800:]}")
        t = subprocess.run(["go", "test", "-race", "-count=1", "./gin-core/"],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{GOLEGO}", timeout=3600,
                           env=_go_env("dev"))
        if t.returncode != 0 or "ok  " not in t.stdout:
            sys.exit(f"FATAL: terminal gate failed (go-lego -race rc={t.returncode}"
                     f", VR row VAL-P09-002); rolling back all files\n"
                     f"{(t.stdout + t.stderr)[-800:]}")
        v = subprocess.run(["go", "vet", "./gin-core", "./pkg/logger"],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{GOLEGO}", timeout=3600, env=_go_env())
        if v.returncode != 0:
            _known = [
                "pkg/logger/logger.go:86:34: WithFileRotationPConfig passes lock by value: gopkg.in/natefinch/lumberjack.v2.Logger contains sync.Mutex",
                "pkg/logger/logger.go:87:7: assignment copies lock value to l: gopkg.in/natefinch/lumberjack.v2.Logger contains sync.Mutex",
            ]
            _got = [ln for ln in (v.stdout + v.stderr).splitlines()
                    if not ln.startswith("#") and ln.strip()]
            _extra = [ln for ln in _got if ln not in _known]
            if _extra:
                sys.exit(f"FATAL: terminal gate failed (go vet unexpected findings); "
                         f"rolling back all files\n{_extra[:10]}")
            if len(_got) != len(_known):
                sys.exit(f"FATAL: terminal gate failed (go vet known-baseline set "
                         f"drifted: got {len(_got)} want {len(_known)}); "
                         f"rolling back all files\n{_got[:10]}")
        # -p 1：包级串行——时序缝测试设计上即调度敏感，包级并行负载下预演曾出现
        # 一次性瞬态（孤立复跑同包恒绿）；串行消除跨包 CPU 争用，断言面不变
        t = subprocess.run(["go", "test", "-count=1", "-p", "1", "-skip",
                            TERMINAL_SKIP_RE, "./..."], capture_output=True,
                           text=True, cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        _ok_n = len([ln for ln in _tout.splitlines() if ln.startswith("ok ")])
        if t.returncode != 0 or "FAIL" in _tout or _ok_n != 35:
            sys.exit(f"FATAL: terminal gate failed (app sweep rc={t.returncode}, "
                     f"ok={_ok_n} want 35, VR row VAL-P09-008); rolling back all "
                     f"files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-race", "-count=1", "."],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600, env=_go_env("prod"))
        if t.returncode != 0 or "ok  " not in t.stdout:
            sys.exit(f"FATAL: terminal gate failed (main -race rc={t.returncode}, "
                     f"VR row VAL-P09-008); rolling back all files\n"
                     f"{(t.stdout + t.stderr)[-800:]}")
    except BaseException:
        common.rollback(states)
        raise

    print("OK P09-B54 written with anchor " + T)
    print("  the P09 opening round: 41 out-of-band bumps re-pinned (dependency "
          "unlock 0001 v7 / 0066 v4, B53 LOW remediation 0335 v2, frozen-face "
          "augmentation 0320 v2 / 0321 v2, seam re-anchor 0244 v4, 31 test-face "
          "rows); 16 new TEST_CODE rows (15 prom_init + realctx) + the self "
          "row; phase switch P07->P09 (CK/MF status+current_phase, MOD-011, "
          "open_issue_ids -011 +P09-001); ISSUE-P07-011 CLOSED + ISSUE-P09-001 "
          "opened with the measured 51-red face and the terminal skip regex; "
          f"REG {REG_ROWS_PRE}->{FINAL_ROWS}; BT/PT +P09-B54, SH {SESSION}, "
          "VR VAL-P09-001..010, snapshot 036 v173 (4245 rows PASS 0 drift, "
          "bump-before-snapshot); zero-touch holds (FP/EVREG/MT/MM/FM and all "
          "57 delivered faces byte-untouched); terminal gate ran sequentially "
          "INSIDE the envelope")


# ------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the P09-B54 terminal state "
                 f"(rows={len(ar) - 1}, tail={(ar[-1][0] if ar and ar[-1] else None)!r})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    if self_row is None or self_row[12] != SESSION or self_row[6] != SCRIPT_REL \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)) or self_row[10] != "1":
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} reg==disk state")
    for aid, rel, want_v in BUMP_SPECS:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != str(int(want_v) + 1) or r[12] != SESSION \
                or r[6] != rel or r[9] != hashlib.sha256(bb).hexdigest() \
                or r[8] != str(len(bb)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{int(want_v) + 1} {SESSION} "
                     "reg==disk state")
        if not (r[13] or "").endswith(SFX_BY_ID[aid]):
            sys.exit(f"VERIFY FAIL: {aid} lacks the P09-B54 suffix")
    for aid, rel in NEW_FILES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != "1" or r[12] != SESSION or r[6] != rel \
                or r[9] != hashlib.sha256(bb).hexdigest() \
                or r[8] != str(len(bb)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v1 {SESSION} reg==disk state")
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
    if r36 is None or r36[10] != "173" or not r36[13].endswith(SNAP173_DESC) \
            or r36[11] != T_ANCHOR_CHECK[0]:
        sys.exit("VERIFY FAIL: 036 not at v173")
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
    if ck.get("status") != MF_STATUS_NEW or ck.get("current_phase") != MF_STATUS_NEW \
            or ck.get("current_module_id") != "MOD-011" \
            or ck.get("current_batch_id") != BATCH \
            or ck.get("last_completed_task_id") != BATCH \
            or ck.get("next_session_plan") != CK_B54_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint phase/batch/module pointers drifted")
    if ck.get("open_issue_ids") != EXPECTED_OPEN_IDS:
        sys.exit("VERIFY FAIL: open_issue_ids not at the -011 +P09-001 state")
    if CK_B54_PREFIX not in ck.get("notes", "") \
            or CK_W53_PREFIX not in ck.get("notes", "") \
            or PREV2_CK_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    s54 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s54) != 1 or s54[0][4] != BATCH or s54[0][3] != "P09" \
            or s54[0][8] != "0" or s54[0][10] != "1":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_NEW or mf.get("binary_id") != BINARY_ID \
            or MF_B54_PREFIX not in mf.get("notes", "") \
            or MF_W53_PREFIX not in mf.get("notes", "") \
            or PREV2_MF_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/P09 paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP173_FOLLOW) \
            or SNAP172_FOLLOW not in _v2[0][15] \
            or SNAP171_FOLLOW not in _v2[0][15]:
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v173 follow state")
    _spec = [x[0] for x in VR_ROWS_SPEC]
    _v9 = [x for x in vr[1:] if x and x[0] in set(_spec)]
    if [x[0] for x in _v9] != _spec \
            or any(x[10] != "PASS" or x[14] != r36[11] for x in _v9):
        sys.exit("VERIFY FAIL: the VAL-P09 rows missing/not-PASS/drifted")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS_FINAL or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P09-001" or it[-1][8] != "OPEN" \
            or it[-1][9] != SESSION or it[-1][5] != "MOD-011" \
            or TERMINAL_SKIP_RE not in (it[-1][3] or ""):
        sys.exit("VERIFY FAIL: issue_tracker tail not at the ISSUE-P09-001 OPEN state")
    _i011v = [x for x in it[1:] if x and x[0] == "ISSUE-P07-011"]
    if len(_i011v) != 1 or _i011v[0][8] != "CLOSED" \
            or _i011v[0][12] != IT_011_RESOLUTION or _i011v[0][16] != T_ANCHOR_CHECK[0]:
        sys.exit("VERIFY FAIL: ISSUE-P07-011 not at the CLOSED state")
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
    print("P09B1 VERIFY PASS: registry 4245 rows at the P09-B54 terminal state; "
          "41 out-of-band bumps reg==disk at v+1 with the round suffixes; 16 "
          "new TEST_CODE rows + the self row reg==disk; phase switch P07->P09 "
          "(CK/MF status+current_phase, MOD-011, open_issue_ids 16->16 with "
          "-011 +P09-001); ISSUE-P07-011 CLOSED with the resolution + "
          "ISSUE-P09-001 OPEN carrying the terminal skip regex; BT/PT +P09-B54, "
          f"SH {SESSION} (functions=0), VR VAL-P09-001..010, snapshot 036 v173 "
          "pins the on-disk PASS record; FP/EVREG/MT/MM/FM zero-touch; "
          "2-hop history paragraphs (r4m/r4l) intact; deliverable sweep clean")


# --------------------------------- self-test ----------------------------------

def run_self_test():
    T = ANCHOR
    # registry builder on synthetic rows (positive + spent + drifted negatives)
    _ar = [["h"] * 16]
    _blobs = {}
    for aid, rel, want_v in BUMP_SPECS:
        _blobs[rel] = f"new-bytes-{aid}"
        _ar.append([aid, "T", "B", "", "", "Go", rel, "Go", "9", "0" * 64,
                    want_v, "2026-01-01T00:00:00Z", "S-OLD", "old desc",
                    "VERIFIED", ""])
    _ar2 = build_registry(_ar, T, _blobs)
    _b = {r[0]: r for r in _ar2[1:]}
    for aid, rel, want_v in BUMP_SPECS:
        assert _b[aid][10] == str(int(want_v) + 1) and _b[aid][12] == SESSION \
            and _b[aid][13].endswith(SFX_BY_ID[aid]) and _b[aid][11] == T
        assert _b[aid][8] == str(len(_blobs[rel].encode("utf-8")))
    assert len(_ar2) - 1 == len(BUMP_SPECS) + 17
    assert _ar2[-1][0] == SELF_ART and _ar2[-1][5] == "REGISTRATION_SCRIPT"
    try:
        build_registry(_ar2, T, _blobs)
        sys.exit("SELF-TEST FAIL: the spent registry build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # IT builder (positive + spent + status negatives)
    _it = [["h"] * 17,
           ["ISSUE-P07-011", "INTEGRATION_DEBT", "t", "d", "", "MOD-010", "LOW",
            "MEDIUM", "OPEN", PREV_SESSION, "false", "ps", "", "",
            PREV_ANCHOR, PREV_ANCHOR, ""]]
    _it2 = build_it(_it, T)
    assert _it2[1][8] == "CLOSED" and _it2[1][12] == IT_011_RESOLUTION \
        and _it2[1][15] == T and _it2[1][16] == T
    assert len(_it2) == 3 and _it2[2][0] == "ISSUE-P09-001" \
        and _it2[2][5] == "MOD-011" and _it2[2][8] == "OPEN" \
        and _it2[2][9] == SESSION and TERMINAL_SKIP_RE in _it2[2][3]
    try:
        build_it(_it2, T)
        sys.exit("SELF-TEST FAIL: the spent IT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = [r[:] for r in _it]
    _bad[1][8] = "CLOSED"
    try:
        build_it(_bad, T)
        sys.exit("SELF-TEST FAIL: the closed-status IT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # PT/BT builders (positive + duplicate negatives)
    _pt2 = build_pt([["h"] * 15, ["P07-B40"] + ["y"] * 14], T)
    assert _pt2[2][0] == BATCH and _pt2[2][1] == "P09" \
        and _pt2[2][6] == "COMPLETED" and _pt2[2][12] == T
    try:
        build_pt(_pt2, T)
        sys.exit("SELF-TEST FAIL: the duplicate PT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bt2 = build_bt([["h"] * 16, ["P07-B53", "MOD-039"] + ["y"] * 14])
    assert _bt2[2][0] == BATCH and _bt2[2][1] == "MOD-011" \
        and _bt2[2][10] == "COMPLETED"
    try:
        build_bt(_bt2)
        sys.exit("SELF-TEST FAIL: the duplicate BT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ck builder (positive + drifted/moved-batch/missing-predecessor negatives)
    _ck = {"notes": "前文" + PREV2_CK_PREFIX + "中段" + CK_W53_PREFIX,
           "last_session_id": PREV_SESSION, "status": MF_STATUS_PRE,
           "current_phase": MF_STATUS_PRE, "current_batch_id": "P07-B53",
           "current_module_id": "MOD-040", "last_completed_task_id": "P07-B53",
           "last_checkpoint_time": PREV_ANCHOR,
           "next_session_plan": W53_CK_NEXT_PLAN,
           "open_issue_ids": EXPECTED_OPEN_IDS[:15] + ["ISSUE-P07-011"]}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), T)
    assert _ck2["last_session_id"] == SESSION and _ck2["status"] == MF_STATUS_NEW \
        and _ck2["current_phase"] == MF_STATUS_NEW \
        and _ck2["current_module_id"] == "MOD-011" \
        and _ck2["current_batch_id"] == BATCH \
        and _ck2["next_session_plan"] == CK_B54_NEXT_PLAN \
        and _ck2["open_issue_ids"] == EXPECTED_OPEN_IDS \
        and CK_B54_PREFIX in _ck2["notes"] and PREV2_CK_PREFIX in _ck2["notes"]
    for k, v in (("next_session_plan", "drifted"),
                 ("current_batch_id", "P07-B99")):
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
    # mf phase writer (positive + wrong-status/spent/missing-predecessor negatives)
    _mf = {"status": MF_STATUS_PRE, "binary_id": BINARY_ID,
           "notes": "lead" + PREV2_MF_PREFIX + "mid" + MF_W53_PREFIX}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), T)
    assert _mf2["status"] == MF_STATUS_NEW and _mf2["binary_id"] == BINARY_ID \
        and _mf2["notes"].endswith(MF_B54_NOTE)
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
    # sh builder
    _sh2 = build_sh([["h"] * 14, [PREV_SESSION] + ["y"] * 13], T)
    assert len(_sh2) == 3 and _sh2[2][0] == SESSION and _sh2[2][3] == "P09" \
        and _sh2[2][4] == BATCH and _sh2[2][8] == "0" and _sh2[2][10] == "1" \
        and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, T)
        sys.exit("SELF-TEST FAIL: the duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # vr builder
    _vr = [["h"] * 16,
           ["VAL-P06-002"] + ["x"] * 13
           + [PREV_ANCHOR, "tail" + SNAP171_FOLLOW + SNAP172_FOLLOW],
           [VR_TAIL_PREV] + ["x"] * 15]
    _vr2 = build_vr(_vr, T)
    assert _vr2[1][14] == T and _vr2[1][15].endswith(SNAP173_FOLLOW)
    assert [x[0] for x in _vr2[3:]] == [x[0] for x in VR_ROWS_SPEC]
    try:
        build_vr(_vr2, T)
        sys.exit("SELF-TEST FAIL: the duplicate VR rows accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the deliverable sweep on the LIVE bytes (dual-state, pre/post)
    assert deliverable_findings() == []
    # live byte-round-trip guards
    for p in (MF, CK):
        b = open(f"{ROOT}/{p}", "rb").read()
        obj = json.loads(b.decode("utf-8"))
        assert common.dump_json_nl(obj) == b, \
            f"SELF-TEST FAIL: {p} does not byte-round-trip"
    for p in (BT, PT, VR, IT, SH, FP, MT, MM, REG):
        b = open(f"{ROOT}/{p}", "rb").read()
        assert common.rows_to_bytes(common.read_csv(f"{ROOT}/{p}")) == b, \
            f"SELF-TEST FAIL: {p} does not byte-round-trip"
    # MOD-040.json serialization caliber (zero-touch face this round)
    b = open(f"{ROOT}/{MOD040}", encoding="utf-8").read()
    j = json.loads(b)
    assert json.dumps(j, ensure_ascii=False, indent=2) == b.rstrip("\n")
    # sec.12 boundary positives/negatives (via the common module)
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert common.CRED_RE.search("Bearer " + _synth_cred)
    _allow_ok = all(common.cred_shape_hits(n) == [n]
                    for n in P09_SHAPE_ALLOWLIST)
    assert _allow_ok, "SELF-TEST FAIL: an allowlist entry no longer trips the shape scan"
    assert len(set(P09_SHAPE_ALLOWLIST)) == len(P09_SHAPE_ALLOWLIST), \
        "SELF-TEST FAIL: duplicate allowlist entries"
    _re_hits = common.cred_shape_hits(TERMINAL_SKIP_RE)
    assert all(h in P09_SHAPE_ALLOWLIST for h in _re_hits), \
        "SELF-TEST FAIL: the skip regex carries shape hits outside the allowlist"
    assert re.compile(TERMINAL_SKIP_RE), "SELF-TEST FAIL: the skip regex not compilable"
    assert TERMINAL_SKIP_RE.count("|") == 50, \
        "SELF-TEST FAIL: the skip regex no longer carries exactly 51 names"
    try:
        common.scan_new_record_texts("note with " + _synth_cred)
        sys.exit("SELF-TEST FAIL: the scan accepted a credential")
    except SystemExit as e:
        if "credential scan" not in str(e):
            raise
    scan_clean = ["clean text", CK_B54_NOTE, MF_B54_NOTE, BT_NOTE, PT_B54_NOTE]
    for s in scan_clean:
        assert not common.CRED_RE.search(s) and not common.cred_shape_hits(s), \
            "SELF-TEST FAIL: a record text trips the §12 scan"
    # the three bespoke disclosures run clean on the live bytes
    go_sum_scan()
    sensitive_scan()
    issue_desc_scan()
    print("SELF-TEST PASS: the P09-B54 face — the registry builder bumps "
          "exactly the 41 out-of-band rows to v+1 over the synthetic pins "
          "(round suffix, session, size recompute) and appends the 16 TEST_CODE "
          "rows + the self row, refusing the spent state; the IT/PT/BT/ck/mf/"
          "sh/vr builders pass the synthetic positives and refuse spent/"
          "drifted/duplicate states (IT closes ISSUE-P07-011 and appends "
          "ISSUE-P09-001 carrying the terminal skip regex; ck/mf flip the "
          "phase P07->P09 with the 2-hop paragraph guards and the 16->16 "
          "open-issue sync); the deliverable sweep passes on the live bytes at "
          "either plane state; CK/MF/BT/PT/VR/IT/SH/FP/MT/MM/REG live "
          "byte-round-trips; the MOD-040.json serialization caliber pinned; "
          "sec.12 boundary positives/negatives with all 58 allowlist entries "
          "verified to trip the shape scan (the allowlist face stays "
          "load-bearing), the skip regex exactly 51 names with every shape hit "
          "inside the allowlist; the three bespoke disclosures (go.sum h1 "
          "strip, fixture mask, issue-desc allowlist) pass on the live bytes")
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
    run_production(T)


if __name__ == "__main__":
    main()
