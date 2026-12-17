#!/usr/bin/env python3
"""P09-B55 第二轮（import p07_register_common；直系前继=p09_b1/B54，前前继=r4m/B53，2 跳口径）。

ISSUE-P09-001 三族收口轮（S-20261217-002）：8 份 middleware 测试文件三族根因修正
（零生产改动）+终门 skip 正则退役（51/51 全绿整包 0 跳名）+B54 外审（有条件通过）
判定折叠。functions_completed=0（FP 零行改动，R06 分母 975 不动，P02-002 恒 v92）。

交付面（全部 out-of-band：主会话/实施子代理终字节，脚本只重钉登记行不改字节）：
  A. 10 行 bump（version+sha256+description 追加轮次披露，路径列与哈希同源单变量）：
     ART-P07-0226 v8→v9（middleware_handlers_test 冻结链形族重锚+chatChainGate）、
     0237 v7→v8（middleware_w12_test，w12HoldGate 载体+w12ChainHold 变体）、
     0240 v2→v3（middle_process_browser_test，runBrowserChainHold）、
     0242 v2→v3（middle_process_prompt_test，newPromptCtx gate+w12ChainHold）、
     0244 v4→v5（middle_process_retrieval_w44b_test，两命中路 w12ChainHold）、
     0252 v1→v2（middle_process_web_search_w44d_test，GSCWRM rag 命中路 func1
     永久 park 停驻——rehearsal 间歇红根因修复，见 D）、
     0253 v1→v2（middle_process_web_search_w45_test，w45LlmStub park 字段载体）、
     0257 v3→v4（middle_freq_limit_w46_test，bind 逐端点 required body）、
     0270 v1→v2（middle_param_validate_w49_test，w48RunHold+bind body）、
     0274 v1→v2（middle_param_validate_w50_test，w48RunHold+bind body 定形）。
     简报原钉 8 行；rehearsal 实测轮前裸验证器 drift=10 面（w44d/w45 park 缝修复
     2 面 out-of-band 于简报之后落盘），业主裁决 A：随轮折叠入 bump 集（登记随
     文件同步硬纪律；drift=触碰面全等不容常驻 drift）。
  B. ISSUE-P09-001 OPEN→CLOSED：resolution=三类根因修正分类（①后置读族 hold-open
     四变体单点收敛②冻结链形族业主裁决重锚 8 元组不锚死 VA③bind 校验族新分类逐端
     点 required body）+在册外诊断披露四项+skip 正则退役声明；open_issue_ids 16→15。
  C. B54 外审判定折叠（有条件通过，2026-12-17）：零新增生产语义缺陷；重要项=本
     issue（本轮收口）；一般项 WithDisablePrometheus=已披露+业主裁决受控偏差非逆
     向错误。文本入 MF 段落与 SH 行。

  D. rehearsal 揭示的第四面（业主裁决 A 随轮折叠）：w44d GSCWRM rag 命中路 func1
     不等待即跨测试存活，t.Cleanup 放行后 releaseContext 把 cc_hit 放回包级
     contextPool，下一测试 newContext 复用同一 cc 且内层 gin.Context 已换新请求
     ——存活 func1 在 ContextIsNil(c_hit) 读到非 nil 后对已被复用的 cc 执行
     c.Set("web_search_auto_intent_category",...) 污染下一测试 ctx（间歇红：裸跑
     约 2/14；-race 下 4/6 DATA RACE，race 报告实证 releaseContext 写 vs
     GetSkillCategoryResult 读）。修=测试面 2 文件（w45LlmStub 增 park chan 字段，
     GetResult 记录实参后 park 非空即永久阻塞；TestW44dGSCWRMRagHit 传 park——
     func1 永久停驻于 LLM 调用内，恢复 w44d 头注既有的「永久 gate 停驻 func1」
     设计（B54 真实现迁移时丢失）；goroutine 泄漏=ISSUE-P07-010 同族披露口径；
     零生产改动）。翻转：摘 park 后裸跑 8/8 间歇未再现（假绿），-race 4/6 DATA
     RACE 捕获——翻转以 -race 判据成立，字节还原 sha 对账复绿。修复后主会话实测
     22 轮整包 0 FAIL。

Phase/batch：CK/MF status+current_phase 恒 P09_IN_PROGRESS（无阶段切换，MF 走
common.manifest_update 尾注路径）；CK current_batch_id/last_completed_task_id→
P09-B55、notes/plan 改写；BT +P09-B55（54→55，开批收口同轮先例链）；PT +P09-B55
（127→128）；SH +S-20261217-002（215→216，functions_completed=0）。

verify 链 2 跳口径：CK/MF notes 前继段落（P09-B54/round 1）必须仍在+前前继段落
（P07 收官批/Wave53=r4m）必须仍在+本轮段落必须缺席；VAL-P06-002 follow 链
v172→v173→v174 前缀包含+尾端钉扎；036 描述沿革同口径。

§12 披露：P09_SHAPE_ALLOWLIST=59 形状串白名单（58 项沿用 p09_b1+本轮实测新增 1
个 w50 新测试名——测试函数名/测试常量形状串，非凭据；常量本身即披露载体）；全部
新记录文本走零命中纪律（披露语零嵌字面量）；ISSUE-P09-001 描述内 B54 skip 正则
全文=存档字节不在本轮扫描触碰面（resolution 单独走零命中）。

工具链：本脚本为全部 go 子进程注入 GOTOOLCHAIN=go1.21.5；前置 go version 必报
go1.21.5。环境纪律：QIHOO_IDC 进程级注入（pkg/env init.0 快照，t.Setenv 无效）；
app sweep/整包用 prod。

终门（事务内顺序执行，任一失败全量回滚）：common --self-test→本脚本 --self-test→
--verify→裸验证器→gofmt -l 双树→go-lego build→app build→QIHOO_IDC=prod
middleware 整包 go test -count=1 ok→QIHOO_IDC=prod app 全模块 go test -count=1
-p 1 ./... 不带任何 -run skip（恰 35 ok 0 FAIL 期望——本轮收口声明「skip 名单
清空后的完整测试通过」，任何 FAIL=FATAL 回滚）。严禁与 verify/self-test 并发。
事务=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言。

零触碰：FP 全行（P02-002 恒 v92）、EVREG（788）、MT/MM（40 全 COMPLETED）、FM
（700 业务全 R06）、AGENTS.md、original/、历史脚本（r4e..r4m+p09_b1+common+
p06_txn+裸验证器）、冻结面 0310-0319/0322-0334/0336/0337、0294、router/router_test
v5、0207/0284/0293/0301、B54 新文件面（0001..0016，drift 集外随快照全表面在证）、
02** 其余在册面。

Usage: p09_b2_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify
"""
import hashlib, json, os, re, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common
from p06_txn import snapshot_gate

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])

BATCH = "P09-B55"
TASK = "P09-B55"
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

SCRIPT_REL = "automation/scripts/p09_b2_register.py"
SELF_ART = "ART-P09-0018"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
SESSION = "S-20261217-002"
ANCHOR = "2026-12-17T16:00:00Z"
PREV_SESSION = "S-20261217-001"      # p09_b1 / P09-B54
PREV_ANCHOR = "2026-12-17T12:00:00Z"
PREV2_CK_PREFIX = " P07 收官批（S-20261216-005）："   # r4m 段落锚（前前继 2 跳）
PREV2_MF_PREFIX = " Wave53 closing (S-20261216-005, R4M, batch P07-B53):"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS = "P09_IN_PROGRESS"        # 本轮恒定，无阶段切换

MW = "reconstruction/app/internal/router/middleware/"
GOLEGO = "reconstruction/go-lego"
APP = "reconstruction/app"
MOD040 = "analysis/reconstruction/source_mapping/MOD-040.json"

REG_ROWS_PRE = 4245
REG_TAIL_PREV = "ART-P09-0017"
FINAL_ROWS = 4246           # 仅 +self
SH_ROWS_PRE = 215
SH_ROWS_FINAL = 216
VR_ROWS_PRE = 265
VR_TAIL_PREV = "VAL-P09-010"
BT_ROWS_PRE = 54
PT_ROWS_PRE = 127
IT_ROWS_PRE = 116
IT_ROWS_FINAL = 116
EVREG_ROWS = 788
FP_R06 = 975                # 本轮零改动
FM_BUSINESS_TOTAL = 700
MM_ROWS = 40
MT_ROWS = 40
SNAP_ROWS_PRE = 4245

# --------------------------- §12 披露面常量 ------------------------------------

# 实测形状串白名单（非凭据：Go 测试函数名/测试常量；常量本身即披露载体）
# 58 项沿用 p09_b1 + 本轮实测新增 18 项（w50 新测试名 1+w44d/w45 park 缝 2 文件
# 扫描面展开暴露的测试名 17——w44d/w45 文件在 B54 未入扫描面，本轮 bump 后首次
# 入扫描）= 76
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

# --------------------------- bump 后缀（零形状串） -----------------------------

SFX_ROUND = "；P09-B55（S-20261217-002）随波："
SFX_0226 = (SFX_ROUND + "冻结链形族业主裁决重锚（2026-12-17，558a88a 先例）——RouteTable 链 8 元组="
    "适配码指针×7（引擎级 func1 recover core.go:165+func2 core.go:198+5 getter，"
    "Handlers() 增补适配闭包同码指针）+1 终端异码元素，Handlers()=7；形状断言指针"
    "比对不锚死 VA（闭包 VA 逐构建漂移属构造性差异）；chatChainGate hold-open 变体并入")
SFX_0237 = (SFX_ROUND + "后置读族 hold-open 改造——w12HoldGate 载体+w12ChainHold 变体单点收敛"
    "（命中路 handler 内快照挂起 t.Cleanup 放行；evaluate 族错误路断言仅读 recorder 留同步路）；"
    "裸 New 站点补 WithDisablePrometheus")
SFX_0240 = (SFX_ROUND + "后置读族 hold-open 改造——runBrowserChainHold 经 w12ChainHold 变体"
    "（命中路 handler 内快照）")
SFX_0242 = (SFX_ROUND + "后置读族 hold-open 改造——newPromptCtx gate 挂起+w12ChainHold 变体"
    "（命中路 handler 内快照）")
SFX_0244 = (SFX_ROUND + "后置读族 hold-open 改造——ProcessRetrieval/ProcessWebSearchAndRetrieval "
    "两命中路经 w12ChainHold 变体（命中路 handler 内快照）")
SFX_0257 = (SFX_ROUND + "bind 校验族——逐端点最小 required body（20 端点型逐一核对 images_entity "
    "param.go binding tag；真 core ShouldBindJSON 执行 validator tag，桩时代纯解码直通）")
SFX_0270 = (SFX_ROUND + "后置读族+bind 校验族——w48RunHold 变体（命中路 handler 内快照）"
    "+逐端点最小 required body 定形")
SFX_0274 = (SFX_ROUND + "后置读族+bind 校验族——w48RunHold 变体+逐端点最小 required body 定形"
    "（kitchen-sink 弃用）")
SFX_0252 = (SFX_ROUND + "w44d GSCWRM rag 命中路 func1 永久 park 停驻 LLM 调用内——恢复 w44d 头注"
    "既有「永久 gate 停驻 func1」设计（B54 真实现迁移时丢失，跨测试存活 func1 经 contextPool "
    "复用 ABA 污染后续测试 ctx；-race DATA RACE 实证，翻转抓红字节还原；goroutine 泄漏="
    "ISSUE-P07-010 同族披露口径）")
SFX_0253 = (SFX_ROUND + "w45LlmStub 增 park chan 字段（GetResult 记录实参后 park 非空即永久阻塞）——"
    "0252 park 缝修复的替身载体，零生产改动")

SFX_BY_ID = {
    "ART-P07-0226": SFX_0226, "ART-P07-0237": SFX_0237, "ART-P07-0240": SFX_0240,
    "ART-P07-0242": SFX_0242, "ART-P07-0244": SFX_0244, "ART-P07-0257": SFX_0257,
    "ART-P07-0270": SFX_0270, "ART-P07-0274": SFX_0274,
    "ART-P07-0252": SFX_0252, "ART-P07-0253": SFX_0253,
}

BUMP_SPECS = (
    ("ART-P07-0226", MW + "middleware_handlers_test.go", "8"),
    ("ART-P07-0237", MW + "middleware_w12_test.go", "7"),
    ("ART-P07-0240", MW + "middle_process_browser_test.go", "2"),
    ("ART-P07-0242", MW + "middle_process_prompt_test.go", "2"),
    ("ART-P07-0244", MW + "middle_process_retrieval_w44b_test.go", "4"),
    ("ART-P07-0257", MW + "middle_freq_limit_w46_test.go", "3"),
    ("ART-P07-0270", MW + "middle_param_validate_w49_test.go", "1"),
    ("ART-P07-0274", MW + "middle_param_validate_w50_test.go", "1"),
    ("ART-P07-0252", MW + "middle_process_web_search_w44d_test.go", "1"),
    ("ART-P07-0253", MW + "middle_process_web_search_w45_test.go", "1"),
)
BUMP_IDS = frozenset(x[0] for x in BUMP_SPECS)

# 主会话终字节 sha（前置断言盘面一致；bump 面 out-of-band，行 pin 留旧版）
TERMINAL = {
    "reconstruction/app/internal/router/middleware/middleware_handlers_test.go":
        "1cc7ed654817bcd2a46f2b3e1f895d2f6179f9460fbac02bf7c3004f408ed4e6",
    "reconstruction/app/internal/router/middleware/middleware_w12_test.go":
        "0f8674eaff47ad3dc16ef9a282b1ea6b139e0b2cd0310b093b52cb64b9c47364",
    "reconstruction/app/internal/router/middleware/middle_process_browser_test.go":
        "35c1b26e73729537c2eb684e2088eaea0f9d54ac7c6420b20a57ca73d4484c00",
    "reconstruction/app/internal/router/middleware/middle_process_prompt_test.go":
        "b89421211f32df2f266314c06310f7d01b383aff413652440493e225c736616f",
    "reconstruction/app/internal/router/middleware/middle_process_retrieval_w44b_test.go":
        "39564f0e19d78998449200a598dacaffcd589b1e5b9960a559309c8fa12eb038",
    "reconstruction/app/internal/router/middleware/middle_freq_limit_w46_test.go":
        "cb046f4a7d81007c871ddd6261f655b830fef214a5d05da3e7bc3c2dd4ebbee9",
    "reconstruction/app/internal/router/middleware/middle_param_validate_w49_test.go":
        "16b3f90d08c7a041df017b5df7e72b7c4e0cf374bcd55dd2822c8a6f0ba50102",
    "reconstruction/app/internal/router/middleware/middle_param_validate_w50_test.go":
        "7630ef4e99966fbcfbea5ca17b7b14d4b67ddf27189530c0382e181c484a675d",
    "reconstruction/app/internal/router/middleware/middle_process_web_search_w44d_test.go":
        "e021e451e9ef71d5e1f9e941f2489401e6f022d8adaef11e21abd97f9a04a99e",
    "reconstruction/app/internal/router/middleware/middle_process_web_search_w45_test.go":
        "9201f041de19ca8fc6d29cf011b77544ab295d4688f19e27eafbe1561e62380e",
}


# ---- 前继/前前继段落锚（verify 链 2 跳口径，全部照录前继源面字面量） --------
CK_B54_PREFIX = " P09 首轮（S-20261217-001）："
MF_B54_PREFIX = " P09 round 1 (S-20261217-001, batch P09-B54):"
CK_B54_NEXT_PLAN = ("①P09-B54（S-20261217-001）外审复审回传——复审范围=依赖解锁+21 包测试面真核心统一+冻结面受控增补+"
                    "ISSUE 两笔；②ISSUE-P09-001 逐族收口（后置读残余 hold-open 模板逐测改造+W46 参数面 500 族逐测诊断+"
                    "冻结链族 RouteTable 断言重锚待业主裁决 558a88a 先例）；③ISSUE-P07-010 等 OPEN 项维持（P09 真框架集成"
                    "验证跟进）；④OPEN issues 维持")
SNAP172_FOLLOW = "；executed_at 跟随 v172 快照（P07-B53 收官轮）"
SNAP173_FOLLOW = "；executed_at 跟随 v173 快照（P09-B54 首轮）"
SNAP173_DESC_PRE = ("VAL-P06-002 验证记录（v173：P09-B54 首轮（S-20261217-001）=41 行 bump（0001 v7/0066 v4/0335 v2/0320 v2/"
    "0321 v2/0244 v4/0209 v3/0229 v2/0089 v2/0072 v3+31 测试面行）+ART-P09-0001..0016 新行（15 prom_init_test.go+"
    "chat_service realctx_test.go）+ART-P09-0017 自注册+BT +P09-B54+PT +P09-B54+SH S-20261217-001+CK notes/plan"
    "（P07→P09 阶段切换）+MF status→P09_IN_PROGRESS+尾注+VR 新增 VAL-P09-001..010+IT ISSUE-P07-011 CLOSED+"
    "ISSUE-P09-001 开行）后最终文件集重生成，行数=4245=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate "
    "全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")

# ---- 本轮文本 ----------------------------------------------------------------

CK_B55_PREFIX = " P09-B55（S-20261217-002）："
MF_B55_PREFIX = " P09 round 2 (S-20261217-002, batch P09-B55):"
CK_B55_NOTE = (" P09-B55（S-20261217-002）：ISSUE-P09-001 三族收口 CLOSED——①后置读族 hold-open 模板改造（w12HoldGate "
    "载体+四变体单点收敛：w12ChainHold/w48RunHold/newPromptCtx/chatChainGate；命中路 handler 内快照挂起放行；"
    "w12Chain/w48Run/newPromptCtx 同步原路径字节不动绿测零回归；evaluate 族错误路断言仅读 recorder 留同步路）；"
    "②冻结链形族业主裁决重锚（2026-12-17，558a88a 先例）——RouteTable 链 8 元组=适配码指针×7（引擎级 func1 recover "
    "core.go:165+func2 core.go:198+5 getter）+1 终端异码元素，Handlers()=7，形状断言指针比对不锚死 VA（闭包 VA 逐构建"
    "漂移属构造性差异）；③bind 校验族新分类（修正 B54「500 族待诊断」预判）——真 core ShouldBindJSON 执行 validator "
    "binding tag 桩时代纯解码直通，修=逐端点最小 required body（20 端点型逐一核对 images_entity param.go binding tag）；"
    "在册外诊断披露四项（裸 New AppName panic 漏网点 3 处=B54 十处接线遗漏首段掩蔽/evaluate 族错误路真核心写完 200 信封"
    "后中止链=桩时代透传假象/BoxTextGen 空 slice 过 required 仅查非 nil 保 panicIndex 面/并发编辑窗整包 FAIL 稳定字节"
    "复跑裁定无残缺）；终门 skip 正则退役——51/51 全绿整包 0 跳名；B54 外审（有条件通过）判定折叠：零新增生产语义缺陷，"
    "WithDisablePrometheus=已披露+业主裁决受控偏差非逆向错误；10 行 bump（简报 8 面+rehearsal 揭示的 w44d/w45 "
    "park 缝修复 2 面，业主裁决 A 随轮折叠——w44d GSCWRM rag 命中路 func1 跨测试存活经 contextPool 复用 ABA 污染"
    "后续测试 ctx（-race DATA RACE 实证 releaseContext 写 vs GetSkillCategoryResult 读），修=w45LlmStub park "
    "字段+TestW44dGSCWRMRagHit 传 park，func1 永久停驻 LLM 调用内=w44d 头注既有设计恢复（B54 真实现迁移时丢失）；"
    "goroutine 泄漏=ISSUE-P07-010 同族披露口径；摘 park 翻转 -race 4/6 DATA RACE 抓红字节还原；修复后 22 轮整包 "
    "0 FAIL）；登记（p09_b2 "
    "脚本 ART-P09-0018）：VR VAL-P09-0011..0015+快照 036 v174（4246 行）；open_issue_ids 16→15；FP 零行改动（R06 分母 "
    "975 不动）；轮前裸验证器 drift=10 out-of-band 面；终门=middleware 整包 ok+app 全模块 sweep 不带 skip 35/35 ok 0 FAIL"
    "（QIHOO_IDC=prod 进程级注入）+双模块 build rc=0")

CK_B55_NEXT_PLAN = ("①P09-B55（S-20261217-002）外审复审回传——复审范围=ISSUE-P09-001 三族收口+终门 skip 正则退役+"
                    "10 测试面 bump（含 w44d/w45 park 缝 2 面）+B54 外审折叠；②ISSUE-P07-010 等 OPEN 项维持（P09 真框架集成"
                    "验证跟进）；③OPEN issues 维持")

MF_B55_NOTE = (" P09 round 2 (S-20261217-002, batch P09-B55): ISSUE-P09-001 closes with the three-family root-cause "
    "classification - (1) the post-release-read family (releaseContext nils the inner ctx after ServeHTTP returns; the "
    "stub-era post-chain reads all broke on the real core) resolved by the hold-open template rework with the w12HoldGate "
    "carrier and the four variants (w12ChainHold/w48RunHold/newPromptCtx/chatChainGate) converged at a single point - the "
    "hit-path handler snapshots the context and parks until t.Cleanup releases, while the sync paths (w12Chain/w48Run/"
    "newPromptCtx) keep their original bytes with zero green-test regression and the evaluate-family error-path assertions "
    "read only the recorder; (2) the frozen chain-shape family re-anchored per the owner adjudication (2026-12-17, the "
    "558a88a precedent) onto the measured true shape - the RouteTable chain 8-tuple = adapter code pointer x7 (engine-level "
    "func1 recover core.go:165 + func2 core.go:198 + 5 getters; Handlers() gains the adapter closure with the same code "
    "pointer) + 1 terminal different-code element, Handlers()=7; shape assertions compare pointers and pin no VAs (closure "
    "VAs drift per build - the B54 production tuple 0xe65260 vs the test self-registered closure 0xe66d60 is a construction "
    "difference); (3) the bind-validation family (a new classification, correcting the B54 500-family diagnosis): the real "
    "core ShouldBindJSON executes the validator binding tags the stub era decoded straight through - fixed by per-endpoint "
    "minimal required bodies (20 endpoint types checked one-by-one against the images_entity param.go binding tags; the "
    "idPicture size=[2]int vs changeBg size=*int same-name conflict ruled out the kitchen-sink body); out-of-registry "
    "diagnostics disclosed: 3 bare gin_core.New AppName panic leak points (a B54 ten-site wiring omission behind "
    "first-segment panic masking), the evaluate-family error path writes the full 200 envelope before aborting the chain "
    "(the stub-era passthrough illusion), the BoxTextGen [] empty slice passes the v10 required check (non-nil only) "
    "keeping the Boxes[0] panicIndex face, and one concurrent-editing-window whole-package FAIL adjudicated clean (stable "
    "bytes re-run ok by the main session); the terminal-gate skip regex retires - 51/51 green, whole package zero skip "
    "names; the B54 external-review verdict (conditional pass, 2026-12-17) folds: zero new production-semantic defects, "
    "the important item IS this issue (closed this round), WithDisablePrometheus adjudicated as disclosed + owner-"
    "controlled deviation, not a reverse-engineering error; a fourth face surfaced by the rehearsal and folded in per the "
    "owner adjudication (A): the w44d GSCWRM rag hit-path func1 survives across tests (it never waits) and after the "
    "t.Cleanup release releaseContext returns cc_hit to the package contextPool - the next test's newContext reuses the "
    "same cc with a fresh inner gin.Context, and the surviving func1, seeing ContextIsNil false, Sets "
    "web_search_auto_intent_category onto the reused cc, polluting the next test's ctx (intermittent red: bare ~2/14, "
    "-race 4/6 DATA RACE with the report proving releaseContext write vs GetSkillCategoryResult read); fixed test-face "
    "only in 2 files - w45LlmStub gains a park chan field (GetResult records its args then blocks forever when park is "
    "set) and TestW44dGSCWRMRagHit passes park, so func1 parks permanently inside the LLM call - restoring the w44d "
    "header's original permanent-gate design lost in the B54 real-implementation migration; the goroutine leak carries "
    "the ISSUE-P07-010 same-family disclosure; the flip (park removed) reproduces 4/6 DATA RACE under -race while bare "
    "runs stayed green 8/8, bytes restored sha-verified; 22 whole-package runs 0 FAIL on the fixed bytes; 10 test-face "
    "row bumps (the brief's 8 + the w44d/w45 park-seam 2), zero production changes; gates: the "
    "middleware whole-package ok + the app full-module sweep with NO skip 35/35 ok 0 FAIL under QIHOO_IDC=prod "
    "process-level injection + both module builds rc=0; VR VAL-P09-0011..0015; snapshot 036 v174 (4246 rows); batch "
    "P09-B55 opened-and-closed same round.")

BT_NAME = "P09 第二轮：ISSUE-P09-001 三族收口+终门 skip 正则退役（MOD-011）"
BT_STRATEGY = ("ISSUE-P09-001 三类根因收口：后置读族 hold-open 模板改造（w12HoldGate 载体+四变体单点收敛）+冻结链形族"
    "业主裁决重锚（RouteTable 8 元组真形，形状断言不锚死 VA）+bind 校验族新分类逐端点最小 required body；终门 skip 正则"
    "退役（51/51 全绿整包 0 跳名）；零生产改动；占位纪律=零占位")
BT_INPUTS = ("reconstruction/app/internal/router/middleware/ 10 测试文件(ART-P07-0226;ART-P07-0237;ART-P07-0240;"
             "ART-P07-0242;ART-P07-0244;ART-P07-0252;ART-P07-0253;ART-P07-0257;ART-P07-0270;ART-P07-0274);"
             "tracking/csv/issue_tracker.csv(ISSUE-P09-001)")
BT_OUTPUTS = ("tracking/csv/issue_tracker.csv(ISSUE-P09-001 CLOSED);终门 skip 名单清空"
              "（app 全模块 sweep 无 skip 35/35 ok 0 FAIL）")
BT_CRITERIA = ("middleware 整包 -count=1 ok+app 全模块 sweep 无 skip 35/35 ok 0 FAIL（QIHOO_IDC=prod）+双模块 build "
    "rc=0；§12 零命中（形状串白名单 76 项）；本批 --verify PASS")
BT_NOTE = ("；P09-B55 第二轮（S-20261217-002）：开批+收口同轮（B22..B54 先例链）——ISSUE-P09-001 三族收口 CLOSED"
    "（后置读族 hold-open 四变体收敛/冻结链形族业主裁决重锚 8 元组不锚死 VA/bind 校验族新分类逐端点 required body）"
    "+在册外诊断披露四项+终门 skip 正则退役（51/51 全绿 0 跳名）+B54 外审（有条件通过）判定折叠+rehearsal 揭示的 "
    "w44d/w45 park 缝 2 面随轮折叠（业主裁决 A：func1 跨测试存活 contextPool ABA 污染，-race DATA RACE 实证，"
    "永久 park 恢复 w44d 头注既有设计，goroutine 泄漏=ISSUE-P07-010 同族）；functions_completed=0"
    "（FP 零行改动）；门禁：middleware 整包 ok+app 全模块 sweep 无 skip 35/35+双模块 build；本批 --verify PASS")

PT_B55_NAME = "P09 第二轮：ISSUE-P09-001 三族收口+终门 skip 正则退役（MOD-011）"
PT_B55_DESC = ("①后置读族 hold-open 模板改造（w12HoldGate 载体+四变体单点收敛：w12ChainHold/w48RunHold/newPromptCtx/"
    "chatChainGate；同步原路径字节不动绿测零回归）②冻结链形族业主裁决重锚（RouteTable 8 元组真形，形状断言指针比对"
    "不锚死 VA）③bind 校验族新分类逐端点最小 required body（20 端点型核对 images_entity param.go binding tag）"
    "④终门 skip 正则退役（51/51 全绿 0 跳名）⑤B54 外审（有条件通过）判定折叠+在册外诊断披露四项⑥rehearsal 揭示的 "
    "w44d/w45 park 缝修复 2 面随轮折叠（业主裁决 A；func1 跨测试存活经 contextPool 复用 ABA 污染后续测试 ctx，"
    "-race DATA RACE 实证；w45LlmStub park 字段+永久停驻=w44d 头注既有设计恢复；goroutine 泄漏=ISSUE-P07-010 同族披露）")
PT_B55_CRITERIA = ("middleware 整包 ok+app 全模块 sweep 无 skip 35/35 ok 0 FAIL（QIHOO_IDC=prod）；双模块 build rc=0；"
    "§12 零命中；本批 --verify PASS")
PT_B55_NOTE = ("；P09-B55 第二轮（S-20261217-002）：开批收口同轮（B22..B54 先例链）；ISSUE-P09-001 CLOSED"
    "（open_issue_ids 16→15）；functions_completed=0（FP 零行改动）")

SH_GOAL = "P09-B55 第二轮：ISSUE-P09-001 三族收口+终门 skip 正则退役（MOD-011）"
SH_ROW_WORK = ("p09_b2_register.py 生产（ART-P09-0018 自注册，快照 v174@4246 行 0 drift，锚点 {T}，bump 前置于快照）；"
    "①ISSUE-P09-001 三族收口 CLOSED：后置读族 hold-open 模板改造（w12HoldGate 载体+四变体单点收敛，命中路 handler 内"
    "快照挂起放行；同步原路径字节不动绿测零回归）+冻结链形族业主裁决重锚（RouteTable 8 元组真形，形状断言指针比对不锚死 "
    "VA）+bind 校验族新分类逐端点最小 required body（20 端点型核对 binding tag）；在册外诊断披露四项（裸 New AppName "
    "panic 漏网 3 处/evaluate 错误路 200 信封中止链/BoxTextGen 空 slice 过 required/并发编辑窗整包 FAIL 复跑裁定）；"
    "②终门 skip 正则退役：51/51 全绿整包 0 跳名；③B54 外审（有条件通过）判定折叠：零新增生产语义缺陷，"
    "WithDisablePrometheus=已披露+业主裁决受控偏差非逆向错误；④10 行 bump（简报 8 面+w44d/w45 park 缝 2 面，"
    "业主裁决 A 随轮折叠，零生产改动）；⑤门禁："
    "middleware 整包 ok+app 全模块 sweep 无 skip 35/35 ok 0 FAIL（QIHOO_IDC=prod 进程级注入）+双模块 build rc=0+"
    "§12 零命中；⑥严禁与 verify/self-test 并发")
SH_ROW_ARTS = ("ART-P09-0018（本脚本 REGISTRATION_SCRIPT）；ART-P07-0226 v9/0237 v8/0240 v3/0242 v3/0244 v5/0252 v2/"
    "0253 v2/0257 v4/0270 v2/0274 v2（10 行 bump）；ART-P06-036 v174（快照重生成）；BT +P09-B55；PT +P09-B55；issue_tracker "
    "ISSUE-P09-001 CLOSED；validation_results VAL-P09-0011..0015 五行")
SH_ROW_NOTES = ("开批+收口同轮（B22..B54 先例链）；ISSUE-P09-001 三族收口（open_issue_ids 16→15）；functions_completed=0"
    "（FP 零行改动，P02-002 恒 v92）；锚点 {T}；轮前裸验证器 drift=10 面（全 out-of-band bump 面）；36/036 v174")

IT_091_RESOLUTION = ("三类根因修正收口（S-20261217-002 P09-B55）：①后置读族（releaseContext 于 ServeHTTP 返回置 nil 内层 "
    "ctx，桩时代后置读取在真核心全族暴露）——hold-open 模板改造：w12HoldGate 载体+四变体单点收敛（w12ChainHold/"
    "w48RunHold/newPromptCtx/chatChainGate），命中路 handler 内快照挂起 t.Cleanup 放行；w12Chain/w48Run/newPromptCtx "
    "同步原路径字节不动，绿测零回归；evaluate 族错误路断言仅读 recorder 留同步路。②冻结链形族——业主裁决（2026-12-17，"
    "558a88a 先例）重锚至实测真形：RouteTable 链 8 元组=适配码指针×7（引擎级 func1 recover core.go:165+func2 core.go:198"
    "+5 getter，Handlers() 增补适配闭包同码指针）+1 终端异码元素，Handlers()=7；形状断言指针比对不锚死 VA（闭包 VA 逐构建"
    "漂移：B54 生产元组 0xe65260 vs 测试自注册闭包 0xe66d60 属构造性差异）。③bind 校验族（新分类，修正 B54「500 族待诊断」"
    "预判）——真 core ShouldBindJSON 执行 validator binding tag，桩时代纯解码直通；修=逐端点最小 required body（20 端点型"
    "逐一核对 images_entity param.go binding tag；idPicture size=[2]int 与 changeBg size=*int 同名冲突弃 kitchen-sink）。"
    "在册外诊断披露：裸 gin_core.New AppName panic 漏网点 3 处（B54 十处接线遗漏，首段 panic 掩蔽）；evaluate 族错误路真"
    "核心写完 200 信封后中止链（桩时代透传假象）；BoxTextGen 空 slice 过 v10 required（仅查非 nil）保 Boxes[0] panicIndex "
    "面；一轮并发编辑窗整包 FAIL（稳定字节主会话复跑整包 ok 裁定无残缺）。④rehearsal 揭示的 w44d/w45 park 缝随轮折叠"
    "（业主裁决 A）：w44d GSCWRM rag 命中路 func1 跨测试存活（不等待即返回），t.Cleanup 放行后 releaseContext 把 cc_hit "
    "放回包级 contextPool，下一测试 newContext 复用同一 cc 且内层 gin.Context 已换新请求——存活 func1 在 ContextIsNil 读到"
    "非 nil 后对被复用 cc 执行 c.Set 污染下一测试 ctx（间歇红：裸跑约 2/14；-race 4/6 DATA RACE，race 报告实证 "
    "releaseContext 写 vs GetSkillCategoryResult 读）；修=测试面 2 文件：w45LlmStub 增 park chan 字段（GetResult 记录实参后 "
    "park 非空即永久阻塞）+TestW44dGSCWRMRagHit 传 park——func1 永久停驻于 LLM 调用内，恢复 w44d 头注既有「永久 gate 停驻 "
    "func1」设计（B54 真实现迁移时丢失）；goroutine 泄漏=ISSUE-P07-010 同族披露口径，零生产改动；摘 park 翻转：裸跑 8/8 "
    "间歇未再现（假绿），-race 4/6 DATA RACE 捕获，字节还原 sha 对账复绿；修复后 22 轮整包 0 FAIL。终门 skip 正则退役：51/51 全绿，整包 0 跳名"
    "（描述内正则全文存档）。")

SNAP174_FOLLOW = "；executed_at 跟随 v174 快照（P09-B55 收口轮）"
SNAP174_DESC = ("VAL-P06-002 验证记录（v174：P09-B55（S-20261217-002）=10 行 bump（0226 v9/0237 v8/0240 v3/0242 v3/"
    "0244 v5/0252 v2/0253 v2/0257 v4/0270 v2/0274 v2）+ART-P09-0018 自注册+BT +P09-B55+PT +P09-B55+SH S-20261217-002+CK notes/plan"
    "+MF 尾注+VR 新增 VAL-P09-0011..0015+IT ISSUE-P09-001 CLOSED（open_issue_ids 16→15））后最终文件集重生成，"
    "行数=4246=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述"
    "与 ISSUE-P06-014）")

SELF_DESC = ("P09-B55 轮登记脚本（import p07_register_common）：①10 行 out-of-band bump 重钉（0226 v9 冻结链形族业主裁决"
    "重锚/0237 v8+0240 v3+0242 v3+0244 v5 后置读族 hold-open 改造/0257 v4+0270 v2+0274 v2 bind 校验族逐端点 required "
    "body/0252 v2+0253 v2 w44d GSCWRM rag func1 永久 park 缝修复——简报 8 面+rehearsal 揭示 2 面，业主裁决 A 随轮折叠，"
    "零生产改动）——盘面字节=主会话终态，行留旧版 pin，轮前裸验证器 drift 恰=10 面；"
    "②ISSUE-P09-001 OPEN→CLOSED（resolution=三类根因修正分类+在册外诊断披露四项+park 缝根因披露+终门 skip 正则退役 51/51 全绿 0 跳名；"
    "open_issue_ids 16→15）；③B54 外审（有条件通过）判定折叠入 MF/SH；④CK/MF current_batch_id/last_completed_task_id→"
    "P09-B55、notes/plan 改写、status 恒 P09_IN_PROGRESS（MF 走 common.manifest_update 尾注路径）；⑤BT +P09-B55+"
    "PT +P09-B55+SH S-20261217-002（functions=0）+VR VAL-P09-0011..0015+快照 036 v173→v174（4246 行，bump 前置于快照）；"
    "⑥FP 零行改动（P02-002 恒 v92）；⑦§12：形状串白名单（76 项=58 沿用 p09_b1+本轮实测新增 18——w50 新测试名 1+w44d/w45 文件 B54 未入扫描面本轮 bump 后首扫暴露 17）+10 文件新字节+脚本自身"
    "扫描，披露语零嵌字面量；⑧终门（事务内顺序）：common --self-test+本脚本 --self-test+--verify+裸验证器+双树 gofmt+"
    "go-lego build+app build+QIHOO_IDC=prod middleware 整包 -count=1 ok+app 全模块 sweep 不带任何 -run skip（恰 35 ok "
    "0 FAIL 期望，任何 FAIL=FATAL 回滚——skip 名单清空后的完整测试通过）；GOTOOLCHAIN=go1.21.5 由本脚本注入全部 go "
    "子进程；⑨事务=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言；自带 --self-test/--verify；严禁并发")


# ------------------------------ builders --------------------------------------

def build_registry(ar0, T, blobs):
    """10 out-of-band bumps (row pin vN -> vN+1 over the terminal disk bytes)
    + the self row. FP zero row changes -> P02-002 untouched (恒 v92)."""
    out = [r[:] for r in ar0]
    for aid, rel, want_v in BUMP_SPECS:
        out = common.bump_in_place_row(out, aid, rel, T, blobs[rel],
                                       SFX_BY_ID[aid], want_v, SESSION,
                                       tag=f"bump-{aid}")
    out = common.append_registry_row(out, common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P09-0017"), tag="reg-self")
    return out


def build_it(it_rows, T):
    """ISSUE-P09-001: status OPEN->CLOSED + resolution + updated_at/closed_at.
    No new rows this round."""
    out = [r[:] for r in it_rows]
    i = common.find_row(out, 0, "ISSUE-P09-001", "it-091")
    r = out[i]
    if len(r) != 17:
        sys.exit("FATAL: it: col mismatch (expected 17)")
    if r[8] != "OPEN" or r[12] != "" or r[16] != "":
        sys.exit(f"PRE-WRITE REFUSAL: it: ISSUE-P09-001 state drifted "
                 f"({r[8]!r}/{r[12]!r}/{r[16]!r})")
    if r[9] != PREV_SESSION or r[15] != PREV_ANCHOR or r[14] != PREV_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: it: ISSUE-P09-001 session/date drifted")
    r[8] = "CLOSED"
    r[12] = IT_091_RESOLUTION
    r[15] = T
    r[16] = T
    return out


def build_pt(pt_rows, T):
    row = ["P09-B55", "P09", PT_B55_NAME, PT_B55_DESC, "P09-B54", "P1_HIGH",
           "COMPLETED", "AI", BATCH, BT_INPUTS, BT_OUTPUTS, PT_B55_CRITERIA,
           T, T, PT_B55_NOTE]
    assert len(row) == 15
    return common.append_row(pt_rows, row, want_tail_id="P09-B54", tag="pt-b55")


def build_bt(bt_rows):
    row = [BATCH, "MOD-011", BT_NAME, BT_STRATEGY, "", "0", "P2_MED",
           "P09-B54", "2", "2", "COMPLETED", SESSION,
           BT_INPUTS, BT_OUTPUTS, BT_CRITERIA, BT_NOTE]
    assert len(row) == 16
    return common.append_row(bt_rows, row, want_tail_id="P09-B54", tag="bt-b55")


def build_ck(c, T):
    new_c = common.checkpoint_update(
        c,
        {"last_session_id": SESSION,
         "last_checkpoint_time": T,
         "current_batch_id": BATCH,
         "last_completed_task_id": BATCH,
         "next_session_plan": CK_B55_NEXT_PLAN},
        want={"status": MF_STATUS,
              "current_phase": MF_STATUS,
              "current_module_id": "MOD-011",
              "current_batch_id": "P09-B54",
              "last_completed_task_id": "P09-B54",
              "last_session_id": PREV_SESSION,
              "last_checkpoint_time": PREV_ANCHOR,
              "next_session_plan": CK_B54_NEXT_PLAN},
        notes_append=CK_B55_NOTE,
        notes_spent_marker=CK_B55_PREFIX,
        notes_guard_prefix=CK_B54_PREFIX,
        open_issue_remove=("ISSUE-P09-001",),
        tag="ck")
    if PREV2_CK_PREFIX not in new_c["notes"]:
        sys.exit("PRE-WRITE REFUSAL: ck: the r4m (2-hop) paragraph missing")
    ids = new_c["open_issue_ids"]
    if "ISSUE-P09-001" in ids or len(ids) != 15:
        sys.exit(f"PRE-WRITE REFUSAL: ck: open_issue_ids shape drifted ({ids})")
    return new_c


def build_mf(m, T):
    """Status stays P09_IN_PROGRESS -> the common manifest_update path with
    the prev + prev2 paragraph guards."""
    if PREV2_MF_PREFIX not in m.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: mf: the r4m (2-hop) paragraph missing")
    return common.manifest_update(
        m, MF_B55_NOTE, MF_B55_PREFIX, MF_B54_PREFIX,
        status_expect=MF_STATUS, binary_id_expect=BINARY_ID, tag="mf")


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-17", SH_GOAL, "P09", BATCH, "",
           SH_ROW_WORK.replace("{T}", T), SH_ROW_ARTS, "0", "0", "0",
           "tracking/session/session_checkpoint.json", CK_B55_NEXT_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return common.append_row(sh_rows, row, want_tail_id=PREV_SESSION, tag="sh")


VR_ENV_INREPO = "linux/python3 -I / go1.21.5；真仓直跑实测（事务内终门顺序跑）"
VR_ENV_APP = ("linux；app 真仓模块树真跑实测（QIHOO_IDC=prod 进程级注入——pkg/env init.0 快照，"
              "t.Setenv 无效；GOTOOLCHAIN=go1.21.5；事务内终门顺序跑）")
VR_ROWS_SPEC = (
    ("VAL-P09-0011", "UNIT_TEST", "ART-P07-0226",
     "middleware 整包三族收口门禁（冻结链形重锚+hold-open+bind body）",
     "middleware 整包 -count=1 ok",
     "QIHOO_IDC=prod go test -count=1 ./internal/router/middleware/ 事务内终门 ok 实录——8 文件三族面："
     "链形 8 元组指针比对不锚死 VA+hold-open 四变体收敛+逐端点 required body", VR_ENV_APP),
    ("VAL-P09-0012", "UNIT_TEST", SELF_ART,
     "终门 skip 名单退役后的全模块 sweep",
     "35/35 包 ok 0 FAIL 0 跳名",
     "QIHOO_IDC=prod go test -count=1 -p 1 ./... 不带 -run skip 事务内终门实录——ISSUE-P09-001 51 红全绿，"
     "skip 正则退役（正则全文随 issue 描述存档）", VR_ENV_APP),
    ("VAL-P09-0013", "STATIC_CONSISTENCY", SELF_ART,
     "双模块 build 门禁",
     "go-lego build rc=0+app build rc=0",
     "GOTOOLCHAIN=go1.21.5 go build ./... 双模块事务内终门 rc=0 实录", VR_ENV_INREPO),
    ("VAL-P09-0014", "STATIC_CONSISTENCY", SELF_ART,
     "verify 2 跳链+裸验证器+self-test",
     "--verify PASS+裸验证器 4246 行 0 drift 0 missing",
     "P09B2 VERIFY PASS+裸验证器 PASS（快照 036 v174@4246 行）+common/本脚本 self-test PASS 实录；"
     "轮前裸验证器 drift=恰 10 out-of-band bump 面（8 简报面+w44d/w45 park 缝 2 面，业主裁决 A 随轮折叠）", VR_ENV_INREPO),
    ("VAL-P09-0015", "STATIC_CONSISTENCY", SELF_ART,
     "§12 凭据面扫描（10 bump 面+新记录文本+脚本自身全量）",
     "零命中",
     "scan_new_files（10 文件新字节+脚本自身，形状串白名单 76 项=58 沿用+实测新增 18（w50 新测试名 1+w44d/w45 首扫暴露 17），"
     "白名单即披露载体）+scan_new_record_texts 零命中实录；披露语零嵌字面量", VR_ENV_INREPO),
)


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i2 = common.find_row(out, 0, "VAL-P06-002", "VAL-P06-002")
    r2 = out[i2]
    if SNAP174_FOLLOW in r2[15]:
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v174 marker already present")
    if not r2[15].endswith(SNAP173_FOLLOW) or SNAP172_FOLLOW not in r2[15]:
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 not at the v173 tail (2-hop chain broken)")
    r2[14] = T
    r2[15] = r2[15] + SNAP174_FOLLOW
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
    "ISSUE-P07-002", "ISSUE-P07-006", "ISSUE-P07-009", "ISSUE-P07-010"]


def _face_ok(r, rel, want_v, bb):
    return (r is not None and r[10] == want_v and r[6] == rel
            and r[9] == hashlib.sha256(bb).hexdigest()
            and r[8] == str(len(bb)))


def deliverable_findings():
    """Dual-state mechanical sweep. Pre (registry tail = p09_b1 self row): the 8
    bump faces at their old pins over the terminal disk bytes, the tracking
    plane at the post-B54 state. Post (registry tail = self row): the delivered
    shapes everywhere."""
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
    blob = open(os.path.abspath(__file__), "rb").read()
    _r = byid.get(SELF_ART)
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
    i091 = [x for x in it[1:] if x and x[0] == "ISSUE-P09-001"]
    if len(it) - 1 != IT_ROWS_FINAL or not i091:
        out.append("issue_tracker row count/091 face drifted")
    elif post:
        if i091[0][8] != "CLOSED" or i091[0][12] != IT_091_RESOLUTION \
                or i091[0][16] != T_ANCHOR_CHECK[0]:
            out.append("post: ISSUE-P09-001 not at the CLOSED state")
    else:
        if i091[0][8] != "OPEN" or i091[0][12] != "" or i091[0][16] != "" \
                or i091[0][9] != PREV_SESSION or i091[0][15] != PREV_ANCHOR:
            out.append("pre: ISSUE-P09-001 not at the OPEN pre-state")
    bt = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(bt, 16, "batch_tasks(findings)")
    if len(bt) - 1 != (BT_ROWS_PRE + 1 if post else BT_ROWS_PRE) \
            or not bt or not bt[-1] \
            or bt[-1][0] != (BATCH if post else "P09-B54") \
            or bt[-1][10] != "COMPLETED":
        out.append("batch_tasks tail drifted")
    pt = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(pt, 15, "project_tasks(findings)")
    if len(pt) - 1 != (PT_ROWS_PRE + 1 if post else PT_ROWS_PRE) \
            or not pt or not pt[-1] \
            or pt[-1][0] != (BATCH if post else "P09-B54"):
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
        want_last = "VAL-P09-0015" if post else VR_TAIL_PREV
        if not vr or not vr[-1] or vr[-1][0] != want_last:
            out.append(f"validation_results tail not at {want_last}")
        if post:
            _spec = [x[0] for x in VR_ROWS_SPEC]
            _v = [x for x in vr[1:] if x and x[0] in set(_spec)]
            if [x[0] for x in _v] != _spec or any(x[10] != "PASS" for x in _v):
                out.append("post: the VAL-P09 rows missing/not-PASS")
        _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
        if len(_v2) == 1:
            want_follow = SNAP174_FOLLOW if post else SNAP173_FOLLOW
            if not _v2[0][15].endswith(want_follow):
                out.append(f"VAL-P06-002 not at the {want_follow[:12]} tail")
            if SNAP172_FOLLOW not in _v2[0][15]:
                out.append("VAL-P06-002 2-hop chain broken (v172 marker lost)")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None:
        out.append("the snapshot row missing")
    else:
        want_v = "174" if post else "173"
        want_desc = SNAP174_DESC if post else SNAP173_DESC_PRE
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
                 f"P09-B55 anchor {ANCHOR}")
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
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_B55_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: the P09-B55 paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_B55_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: the P09-B55 paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-20:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    _spec_ids = {x[0] for x in VR_ROWS_SPEC}
    if any(r and r[0] in _spec_ids for r in _vr0[1:]):
        hits.append("validation_results: VAL-P09-0011..0015 rows already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP174_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v174 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0 = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0, 16, "batch_tasks(guard)")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        hits.append("batch_tasks: P09-B55 row already present")
    _pt0 = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0, 15, "project_tasks(guard)")
    if any(r and r[0] == BATCH for r in _pt0[1:]):
        hits.append("project_tasks: P09-B55 row already present")
    _it0 = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(_it0, 17, "issue_tracker(guard)")
    if any(r and r[0] == "ISSUE-P09-001" and (r[8] != "OPEN" or IT_091_RESOLUTION in (r[12] or ""))
           for r in _it0[1:]):
        hits.append("issue_tracker: ISSUE-P09-001 already closed")
    for aid, want_v in ((x[0], str(int(x[2]) + 1)) for x in BUMP_SPECS):
        r = byid.get(aid)
        if r is not None and r[10] == want_v:
            hits.append(f"artifact_registry: {aid} already at v{want_v}")
    r36g = byid.get(SNAP_ROW)
    if r36g is not None and r36g[10] == "174":
        hits.append("artifact_registry: ART-P06-036 already at v174")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != MF_STATUS \
            or _ck0.get("current_phase") != MF_STATUS \
            or _ck0.get("current_batch_id") != "P09-B54" \
            or _ck0.get("current_module_id") != "MOD-011" \
            or _ck0.get("last_completed_task_id") != "P09-B54" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-B54 state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the B54 base")
    if _ck0.get("next_session_plan") != CK_B54_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    _ckn = _ck0.get("notes", "")
    if CK_B55_PREFIX in _ckn or CK_B54_PREFIX not in _ckn \
            or PREV2_CK_PREFIX not in _ckn:
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted (2-hop chain)")
    if _ck0.get("open_issue_ids") != EXPECTED_OPEN_IDS + ["ISSUE-P09-001"]:
        sys.exit("PRECONDITION REFUSAL: checkpoint open_issue_ids drifted")
    if _mf0.get("status") != MF_STATUS or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    _mfn = _mf0.get("notes", "")
    if MF_B55_PREFIX in _mfn or MF_B54_PREFIX not in _mfn \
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
    # zero-touch faces: reg==disk (earlier faces untouched this round)
    for aid, rel, want_v in ZERO_TOUCH_FACES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    r036 = byid.get(SNAP_ROW)
    if r036 is None or r036[10] != "173" \
            or not (r036[13] or "").endswith(SNAP173_DESC_PRE):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v173 pin")
    snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if snap0.get("rows_total") != SNAP_ROWS_PRE or snap0.get("result") != "PASS" \
            or snap0.get("executed_at") != r036[11] or r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(SNAP173_FOLLOW) \
            or SNAP172_FOLLOW not in _v2m[0][15]:
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v173 tail state")
    if len(_it0) - 1 != IT_ROWS_PRE or not _it0 or not _it0[-1] \
            or _it0[-1][0] != "ISSUE-P09-001" or _it0[-1][8] != "OPEN" \
            or _it0[-1][12] != "" or _it0[-1][16] != "":
        sys.exit("PRECONDITION REFUSAL: issue_tracker drifted")
    _i091 = [r for r in _it0[1:] if r and r[0] == "ISSUE-P09-001"]
    if len(_i091) != 1 or _i091[0][9] != PREV_SESSION or _i091[0][15] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: ISSUE-P09-001 row drifted")
    _ev0 = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(_ev0, 13, "evidence_registry(pre)")
    if len(_ev0) - 1 != EVREG_ROWS or not _ev0 or not _ev0[-1] \
            or _ev0[-1][0] != "EV-P06-752":
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    if len(_pt0) - 1 != PT_ROWS_PRE or not _pt0 or not _pt0[-1] \
            or _pt0[-1][0] != "P09-B54":
        sys.exit("PRECONDITION REFUSAL: project_tasks drifted")
    if len(_bt0) - 1 != BT_ROWS_PRE or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != "P09-B54" or _bt0[-1][10] != "COMPLETED":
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
    # the pre-round bare validator: drift = exactly the 10 out-of-band bump faces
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
                 f"{len(_got_drift)} ids != the 10 out-of-band bump faces "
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
        + [f"{ROOT}/{rel}" for _, rel, _ in BUMP_SPECS]
    common.scan_new_files("production", _scan_face,
                          extra_exclude=tuple(P09_SHAPE_ALLOWLIST)
                          + (BINARY_ID.split(":", 1)[1],))
    common.scan_new_record_texts(
        CK_B55_NOTE, MF_B55_NOTE, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES.replace("{T}", T), SH_ROW_ARTS, CK_B55_NEXT_PLAN,
        SNAP174_FOLLOW, SNAP174_DESC, SELF_DESC, BT_NAME, BT_STRATEGY,
        BT_INPUTS, BT_OUTPUTS, BT_CRITERIA, BT_NOTE, PT_B55_NAME, PT_B55_DESC,
        PT_B55_CRITERIA, PT_B55_NOTE, IT_091_RESOLUTION, *SFX_BY_ID.values(),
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
             "automation/scripts/p07_dirrect_r4m_register.py",
             "automation/scripts/p09_b1_register.py"]
    plane += [rel for _, rel, _ in BUMP_SPECS] \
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
        assert r36[10] == "173", r36[10]
        r36[8] = str(os.path.getsize(f"{ROOT}/{SNAP}"))
        r36[9] = common.sha256(f"{ROOT}/{SNAP}")
        r36[10] = "174"
        r36[11] = T
        r36[12] = SESSION
        r36[13] = r36[13] + SNAP174_DESC
        r36[14] = "VERIFIED"
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")

        # ---- 盘面重算 ----
        _arf = common.read_csv(f"{ROOT}/{REG}")
        _b = {x[0]: x for x in _arf[1:]}
        for aid, rel in ([(x[0], x[1]) for x in BUMP_SPECS]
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
             "automation/scripts/p07_dirrect_r4m_register.py",
             "automation/scripts/p09_b1_register.py")]
            + [f"{ROOT}/{rel}" for _, rel, _ in BUMP_SPECS]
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
                        or _b2[15] != _a[15] + SNAP174_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v173 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        _it_now = common.read_csv(f"{ROOT}/{IT}")
        if len(_it_now) != len(_it0):
            sys.exit("FATAL: issue_tracker row count drifted (no new rows this round)")
        _i_091 = common.find_row(_it0, 0, "ISSUE-P09-001", "zt-it")
        for _j, (_a, _b2) in enumerate(zip(_it0, _it_now)):
            if _j == _i_091:
                if _b2[:8] != _a[:8] or _b2[8] != "CLOSED" \
                        or _b2[9:12] != _a[9:12] \
                        or _b2[12] != IT_091_RESOLUTION \
                        or _b2[13:15] != _a[13:15] \
                        or _b2[15] != T or _b2[16] != T:
                    sys.exit("FATAL: ZERO-TOUCH violated: ISSUE-P09-001 moved "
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
                (os.path.abspath(__file__), ("--verify",), "P09B2 VERIFY PASS")):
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
            sys.exit(f"FATAL: terminal gate failed (app build rc={b3.returncode}"
                     "); rolling back all files\n"
                     f"{(b3.stdout + b3.stderr)[-800:]}")
        t = subprocess.run(["go", "test", "-count=1",
                            "./internal/router/middleware/"],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        if t.returncode != 0 or "FAIL" in _tout or "ok  " not in t.stdout:
            sys.exit(f"FATAL: terminal gate failed (middleware whole-package "
                     f"rc={t.returncode}, VR row VAL-P09-0011); rolling back all "
                     f"files\n{_tout[-1200:]}")
        # -p 1：包级串行（B54 先例）；本轮不带任何 -run skip——skip 名单清空后的
        # 完整测试通过即本轮收口声明，任何 FAIL=FATAL 回滚
        t = subprocess.run(["go", "test", "-count=1", "-p", "1", "./..."],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        _ok_n = len([ln for ln in _tout.splitlines() if ln.startswith("ok ")])
        if t.returncode != 0 or "FAIL" in _tout or _ok_n != 35:
            sys.exit(f"FATAL: terminal gate failed (app sweep rc={t.returncode}, "
                     f"ok={_ok_n} want 35, VR row VAL-P09-0012); rolling back all "
                     f"files\n{_tout[-1200:]}")
    except BaseException:
        common.rollback(states)
        raise

    print("OK P09-B55 written with anchor " + T)
    print("  the P09 second round: ISSUE-P09-001 closed with the three-family "
          "root-cause classification (hold-open template rework with the four "
          "variants converged / the frozen chain-shape re-anchor onto the "
          "measured 8-tuple with no VA pinning / the bind-validation family "
          "with per-endpoint minimal required bodies) plus the out-of-registry "
          "diagnostics; the terminal-gate skip regex retired - 51/51 green, "
          "zero skip names; the B54 external-review verdict folded; 8 "
          "out-of-band test-face bumps re-pinned (zero production changes); "
          f"REG {REG_ROWS_PRE}->{FINAL_ROWS}; BT/PT +P09-B55, SH {SESSION}, "
          "VR VAL-P09-0011..0015, snapshot 036 v174 (4246 rows PASS 0 drift, "
          "bump-before-snapshot); zero-touch holds (FP/EVREG/MT/MM/FM and all "
          "32 delivered faces byte-untouched); the terminal gate ran the "
          "full-module sweep with NO skip, sequentially INSIDE the envelope")


# ------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the P09-B55 terminal state "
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
            sys.exit(f"VERIFY FAIL: {aid} lacks the P09-B55 suffix")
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
    if r36 is None or r36[10] != "174" or not r36[13].endswith(SNAP174_DESC) \
            or r36[11] != T_ANCHOR_CHECK[0]:
        sys.exit("VERIFY FAIL: 036 not at v174")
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
            or ck.get("next_session_plan") != CK_B55_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint phase/batch/module pointers drifted")
    if ck.get("open_issue_ids") != EXPECTED_OPEN_IDS:
        sys.exit("VERIFY FAIL: open_issue_ids not at the -P09-001 state (15)")
    if CK_B55_PREFIX not in ck.get("notes", "") \
            or CK_B54_PREFIX not in ck.get("notes", "") \
            or PREV2_CK_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    s55 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s55) != 1 or s55[0][4] != BATCH or s55[0][3] != "P09" \
            or s55[0][8] != "0" or s55[0][10] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS or mf.get("binary_id") != BINARY_ID \
            or MF_B55_PREFIX not in mf.get("notes", "") \
            or MF_B54_PREFIX not in mf.get("notes", "") \
            or PREV2_MF_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/P09-B55 paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP174_FOLLOW) \
            or SNAP173_FOLLOW not in _v2[0][15] \
            or SNAP172_FOLLOW not in _v2[0][15]:
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v174 follow state")
    _spec = [x[0] for x in VR_ROWS_SPEC]
    _v9 = [x for x in vr[1:] if x and x[0] in set(_spec)]
    if [x[0] for x in _v9] != _spec \
            or any(x[10] != "PASS" or x[14] != r36[11] for x in _v9):
        sys.exit("VERIFY FAIL: the VAL-P09 rows missing/not-PASS/drifted")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS_FINAL or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P09-001" or it[-1][8] != "CLOSED":
        sys.exit("VERIFY FAIL: issue_tracker tail not at the ISSUE-P09-001 CLOSED state")
    _i091v = [x for x in it[1:] if x and x[0] == "ISSUE-P09-001"]
    if len(_i091v) != 1 or _i091v[0][12] != IT_091_RESOLUTION \
            or _i091v[0][16] != T_ANCHOR_CHECK[0]:
        sys.exit("VERIFY FAIL: ISSUE-P09-001 not at the CLOSED state")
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
    print("P09B2 VERIFY PASS: registry 4246 rows at the P09-B55 terminal state; "
          "10 out-of-band bumps reg==disk at v+1 with the round suffixes; the "
          "self row reg==disk; ISSUE-P09-001 CLOSED with the three-family "
          "resolution (open_issue_ids 16->15); CK/MF pointers at P09-B55 with "
          "the 2-hop history paragraphs (B54/r4m) intact; BT/PT +P09-B55, "
          f"SH {SESSION} (functions=0), VR VAL-P09-0011..0015, snapshot 036 "
          "v174 pins the on-disk PASS record; FP/EVREG/MT/MM/FM zero-touch; "
          "deliverable sweep clean")


# --------------------------------- self-test ----------------------------------

def run_self_test():
    T = ANCHOR
    # registry builder on synthetic rows (positive + spent negative)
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
    assert len(_ar2) - 1 == len(BUMP_SPECS) + 1
    assert _ar2[-1][0] == SELF_ART and _ar2[-1][5] == "REGISTRATION_SCRIPT"
    try:
        build_registry(_ar2, T, _blobs)
        sys.exit("SELF-TEST FAIL: the spent registry build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # IT builder (positive + spent + closed-status + wrong-session negatives)
    _it = [["h"] * 17,
           ["ISSUE-P09-001", "INTEGRATION_DEBT", "t", "d", "", "MOD-011", "P2_MED",
            "MEDIUM", "OPEN", PREV_SESSION, "false", "ps", "", "",
            PREV_ANCHOR, PREV_ANCHOR, ""]]
    _it2 = build_it(_it, T)
    assert _it2[1][8] == "CLOSED" and _it2[1][12] == IT_091_RESOLUTION \
        and _it2[1][15] == T and _it2[1][16] == T and len(_it2) == 2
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
    _bad = [r[:] for r in _it]
    _bad[1][9] = "S-WRONG"
    try:
        build_it(_bad, T)
        sys.exit("SELF-TEST FAIL: the wrong-session IT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # PT/BT builders (positive + duplicate negatives)
    _pt2 = build_pt([["h"] * 15, ["P09-B54"] + ["y"] * 14], T)
    assert _pt2[2][0] == BATCH and _pt2[2][1] == "P09" \
        and _pt2[2][6] == "COMPLETED" and _pt2[2][12] == T
    try:
        build_pt(_pt2, T)
        sys.exit("SELF-TEST FAIL: the duplicate PT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bt2 = build_bt([["h"] * 16, ["P09-B54", "MOD-011"] + ["y"] * 14])
    assert _bt2[2][0] == BATCH and _bt2[2][1] == "MOD-011" \
        and _bt2[2][10] == "COMPLETED"
    try:
        build_bt(_bt2)
        sys.exit("SELF-TEST FAIL: the duplicate BT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ck builder (positive + drifted/moved-batch/missing-predecessor negatives)
    _ck = {"notes": "前文" + PREV2_CK_PREFIX + "中段" + CK_B54_PREFIX,
           "last_session_id": PREV_SESSION, "status": MF_STATUS,
           "current_phase": MF_STATUS, "current_batch_id": "P09-B54",
           "current_module_id": "MOD-011", "last_completed_task_id": "P09-B54",
           "last_checkpoint_time": PREV_ANCHOR,
           "next_session_plan": CK_B54_NEXT_PLAN,
           "open_issue_ids": EXPECTED_OPEN_IDS + ["ISSUE-P09-001"]}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), T)
    assert _ck2["last_session_id"] == SESSION \
        and _ck2["current_batch_id"] == BATCH \
        and _ck2["last_completed_task_id"] == BATCH \
        and _ck2["status"] == MF_STATUS \
        and _ck2["next_session_plan"] == CK_B55_NEXT_PLAN \
        and _ck2["open_issue_ids"] == EXPECTED_OPEN_IDS \
        and CK_B55_PREFIX in _ck2["notes"] and PREV2_CK_PREFIX in _ck2["notes"]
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
    # mf writer (positive + spent + wrong-status + missing-predecessor negatives)
    _mf = {"status": MF_STATUS, "binary_id": BINARY_ID,
           "notes": "lead" + PREV2_MF_PREFIX + "mid" + MF_B54_PREFIX}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), T)
    assert _mf2["status"] == MF_STATUS and _mf2["binary_id"] == BINARY_ID \
        and _mf2["notes"].endswith(MF_B55_NOTE)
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
        and _sh2[2][4] == BATCH and _sh2[2][8] == "0" and _sh2[2][10] == "0" \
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
           + [PREV_ANCHOR, "tail" + SNAP172_FOLLOW + SNAP173_FOLLOW],
           [VR_TAIL_PREV] + ["x"] * 15]
    _vr2 = build_vr(_vr, T)
    assert _vr2[1][14] == T and _vr2[1][15].endswith(SNAP174_FOLLOW)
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
    assert len(set(P09_SHAPE_ALLOWLIST)) == len(P09_SHAPE_ALLOWLIST) == 76, \
        "SELF-TEST FAIL: duplicate allowlist entries or the 59-entry face drifted"
    try:
        common.scan_new_record_texts("note with " + _synth_cred)
        sys.exit("SELF-TEST FAIL: the scan accepted a credential")
    except SystemExit as e:
        if "credential scan" not in str(e):
            raise
    scan_clean = ["clean text", CK_B55_NOTE, MF_B55_NOTE, BT_NOTE, PT_B55_NOTE]
    for s in scan_clean:
        assert not common.CRED_RE.search(s) and not common.cred_shape_hits(s), \
            "SELF-TEST FAIL: a record text trips the §12 scan"
    print("SELF-TEST PASS: the P09-B55 face — the registry builder bumps "
          "exactly the 10 out-of-band rows to v+1 over the synthetic pins "
          "(round suffix, session, size recompute) and appends the self row, "
          "refusing the spent state; the IT/PT/BT/ck/mf/sh/vr builders pass "
          "the synthetic positives and refuse spent/drifted/duplicate states "
          "(IT closes ISSUE-P09-001 in place with no new rows; ck/mf hold the "
          "P09_IN_PROGRESS status with the 2-hop paragraph guards and the "
          "16->15 open-issue sync); the deliverable sweep passes on the live "
          "bytes at either plane state; CK/MF/BT/PT/VR/IT/SH/FP/MT/MM/REG "
          "live byte-round-trips; the MOD-040.json serialization caliber "
          "pinned; sec.12 boundary positives/negatives with all 76 allowlist "
          "entries verified to trip the shape scan (the allowlist face stays "
          "load-bearing); the new record texts run clean")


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
