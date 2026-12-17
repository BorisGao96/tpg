#!/usr/bin/env python3
"""P09-B57 第四轮（import p07_register_common；直系前继=p09_b3/B56，前前继=p09_b2/B55，2 跳口径）。

ISSUE-P07-010 勘误重开轮（S-20261217-004）：B56 外审不通过（P1 竞争对象混淆）——
B56 关闭依据混淆两族：本 issue 原始面=WSR 组合链命中路共享数据竞争（主程 select
scase1 不等 webSearch goroutine 直读 *errWebSearch/*errCodeWebSearch 与 func1 写侧
无同步边；func1 Marshal 读 *reply 与主程合并写同族），而 B56 实测修复的是 cc.ctx vs
releaseContext 生命周期竞争，用测试信道缝消除生命周期竞争不能证明共享数据竞争已验证；
asm 行为保真证明也不能证明两族同一。本轮 CLOSED→OPEN 双族区分落档+共享数据族独立探针
活体证据+维持 OPEN 保留风险状态。functions_completed=0（FP 零行改动，R06 分母 975
不动，P02-002 恒 v92）。

零文件 bump：探针整形已字节还原，盘面 bump 面与 B56 终态逐字节一致；轮前裸验证器
drift=恰空集（多一个少一个均 FATAL——与 p09_b3 的 2 面差异）。脚本只动登记/状态面。

交付面：
  A. ISSUE-P07-010 CLOSED→OPEN（行 pin=当前 CLOSED 态字面量）：status→OPEN；
     closed_at→空；updated_at→本轮锚点；resolution=双族区分勘误文本（完整语义面）；
     description 追加处置注记（B53 先例格式）。open_issue_ids 14→15。
  B. B56 外审不通过判定随轮折叠（2026-12-17 报告）：P1=ISSUE-P07-010 关闭依据不足
     （竞争对象混淆）；结论=测试面整改方向基本成立、未发现本轮新增生产代码逆向错误、
     不应依当前证据直接关闭、建议区分生命周期族（已处理）与共享数据族（独立验证+保留
     风险状态）。文本入 SH 行与 MF 段落。
  C. 共享数据族（A 族）独立探针活体证据（日志 /home/bas/tpg-harness/，脚本只引用不
     重跑）：摘除命中路探针测试桩侧时序缝（waitKeys/gate/cfgSignal）后 -race 双源
     捕获主程 middle_process_web_search_and_retrieval.go:132/:133 读 vs func1 :100
     写（+0x304/+0x356 孪生槽）完整双栈（探针 18 轮 9 轮 DATA RACE 共 15 份报告含
     A 族完整双栈 2 份；主会话独立重放 10 轮 6 触发共 17 份、func1 :100 写侧行全命中）；
     裸跑 10/10 稳定 FAIL process_web_search_cost missing（主程不等 g1 即返回的直接
     可见证据）；还原后 sha256 对账==4b0f026 字节逐字一致+复绿 3/3；func1 :98 Marshal
     读 *reply vs 主程 :147/:149 合并写对按 asm 语义存在（无 HB）但本场景不可达——
     如实披露未捕获。生产语义裁定维持：竞争=原图行为 asm 保真（波2b 头注直证），不添加
     同步机制立场不变；测试缝整形=压住 A 族检测面手段（缝在即绿/摘缝即复现=缝承载时序
     的翻转证明）。B56 resolution 内 park 泄漏显式接受记录维持效力为在册披露（B55
     外审义务），最终收口时须保留该处置或显式移交。

Phase/batch：CK/MF status+current_phase 恒 P09_IN_PROGRESS（无阶段切换，MF 走
common.manifest_update 尾注路径）；CK current_batch_id/last_completed_task_id→
P09-B57、notes/plan 改写；BT +P09-B57（56→57，开批收口同轮先例链）；PT +P09-B57
（129→130）；SH +S-20261217-004（217→218，functions_completed=0）。

verify 链 2 跳口径：CK/MF notes 前继段落（P09-B56/round 3）必须仍在+前前继段落
（P09 round 2=B55）必须仍在+本轮段落必须缺席；VAL-P06-002 follow 链
v174→v175→v176 前缀包含+尾端钉扎；036 描述沿革同口径。

§12 披露：P09_SHAPE_ALLOWLIST=78 形状串白名单（全部沿用 p09_b3，零新增）；本轮新增
记录文本全量零命中纪律（披露语零嵌测试名等形状字面量——B56 先例：完整测试函数名含
数字+大小写混合属触发形，只走 scan_new_files 白名单面，不入记录文本）。

工具链：本脚本为全部 go 子进程注入 GOTOOLCHAIN=go1.21.5；前置 go version 必报
go1.21.5。环境纪律：QIHOO_IDC 进程级注入（pkg/env init.0 快照，t.Setenv 无效）；
app 面（build/整包 -race/裸跑/sweep）用 prod；go-lego build 用 dev（R4K 先例）。

终门（事务内顺序执行，任一失败全量回滚）：common --self-test→本脚本 --self-test→
--verify→裸验证器→gofmt -l 双树→go-lego build（QIHOO_IDC=dev）→app build（prod）→
QIHOO_IDC=prod middleware 整包 go test -race -count=1 十轮全 ok 0 DATA RACE 0 FAIL
（缝在态门，VR VAL-P09-0021）→middleware 裸跑 -count=1 一轮 ok→QIHOO_IDC=prod app
全模块 go test -count=1 -p 1 ./... 不带任何 -run skip（恰 35 ok 0 FAIL 期望，任何
FAIL=FATAL 回滚，VR VAL-P09-0022）。严禁与 verify/self-test 并发。

事务=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言。

零触碰：FP 全行（P02-002 恒 v92）、EVREG（788）、MT/MM（40 全 COMPLETED）、FM
（700 业务全 R06）、AGENTS.md、original/、历史脚本（r4e..r4m+p09_b1/b2/b3+common+
p06_txn+裸验证器）、冻结面 0310-0319/0322-0334/0336/0337、0294、router/router_test
v5、0207/0284/0293/0301、B55/B56 测试面（0226/0237/0240/0242/0244 v6/0251 v2/
0252/0253/0257/0270/0274 终钉）、02** 其余在册面——本轮零文件 bump，全部交付面
reg==disk 逐字节钉扎。

Usage: p09_b4_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify
"""
import hashlib, json, os, re, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common
from p06_txn import snapshot_gate

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])

BATCH = "P09-B57"
TASK = "P09-B57"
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

SCRIPT_REL = "automation/scripts/p09_b4_register.py"
SELF_ART = "ART-P09-0020"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
SESSION = "S-20261217-004"
ANCHOR = "2026-12-17T20:00:00Z"
PREV_SESSION = "S-20261217-003"      # p09_b3 / P09-B56
PREV_ANCHOR = "2026-12-17T18:00:00Z"
PREV2_CK_PREFIX = " P09-B55（S-20261217-002）："   # p09_b2/B55 段落锚（前前继 2 跳）
PREV2_MF_PREFIX = " P09 round 2 (S-20261217-002, batch P09-B55):"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS = "P09_IN_PROGRESS"        # 本轮恒定，无阶段切换

GOLEGO = "reconstruction/go-lego"
APP = "reconstruction/app"
MOD040 = "analysis/reconstruction/source_mapping/MOD-040.json"

REG_ROWS_PRE = 4247
REG_TAIL_PREV = "ART-P09-0019"
FINAL_ROWS = 4248           # 仅 +self（零文件 bump）
SH_ROWS_PRE = 217
SH_ROWS_FINAL = 218
VR_TAIL_PREV = "VAL-P09-0019"
BT_ROWS_PRE = 56
PT_ROWS_PRE = 129
IT_ROWS_PRE = 116
IT_ROWS_FINAL = 116
EVREG_ROWS = 788
FP_R06 = 975                # 本轮零改动
FM_BUSINESS_TOTAL = 700
MM_ROWS = 40
MT_ROWS = 40
SNAP_ROWS_PRE = 4247

# ISSUE-P07-010 行在册 pin（B56 CLOSED 态；2026-12-17T18:00:00Z=B56 收口轮时间戳）
IT_010_SESSION_PRE = "S-20261214-001"
IT_010_CREATED_PRE = "2026-12-14T00:00:00Z"
IT_010_UPDATED_PRE = "2026-12-17T18:00:00Z"
IT_010_CLOSED_PRE = "2026-12-17T18:00:00Z"
# IT 尾行 ISSUE-P09-001 的关闭时间戳=B55 锚（B56 未触碰该行，不随 PREV_ANCHOR 漂移）
IT_P09_001_CLOSED = "2026-12-17T16:00:00Z"

# --------------------------- §12 披露面常量 ------------------------------------

# 78 项全部沿用 p09_b3（76 沿用 p09_b2+B55 实测 18+B56 实测新增 2 w44c 测试名）；本轮
# 零文件 bump 无新扫描面，零新增；新增记录文本走零嵌形状字面量纪律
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

# ---- 前继/前前继段落锚（verify 链 2 跳口径，全部照录前继源面字面量） --------
CK_B56_PREFIX = " P09-B56（S-20261217-003）："   # 直系前继段落锚（p09_b3 源面字面量）
MF_B56_PREFIX = " P09 round 3 (S-20261217-003, batch P09-B56):"
CK_B56_NEXT_PLAN = ("①P09-B56（S-20261217-003）外审复审回传——复审范围=ISSUE-P07-010 真框架复核收口+2 测试面 bump（w44b "
                    "hdrSignal 信道 HB 缝+EmptyBranch 轮序整形+轮2 独立捕获 ctx；w44c 三迭代挂缝）+B55 外审折叠；②下一轮候选="
                    "per-DEP binary_match_status 逐行升级（ISSUE-P07-002，go.sum 已生成）；③ISSUE-P07-006/009 等 OPEN 项维持；"
                    "④OPEN issues 维持")
SNAP172_FOLLOW = "；executed_at 跟随 v172 快照（P07-B53 收官轮）"
SNAP173_FOLLOW = "；executed_at 跟随 v173 快照（P09-B54 首轮）"
SNAP174_FOLLOW = "；executed_at 跟随 v174 快照（P09-B55 收口轮）"
SNAP175_FOLLOW = "；executed_at 跟随 v175 快照（P09-B56 收口轮）"
SNAP175_DESC_PRE = ("VAL-P06-002 验证记录（v175：P09-B56（S-20261217-003）=2 行 bump（0244 v6/0251 v2）+ART-P09-0019 自注册+"
    "BT +P09-B56+PT +P09-B56+SH S-20261217-003+CK notes/plan+MF 尾注+VR 新增 VAL-P09-0016..0019+IT ISSUE-P07-010 CLOSED"
    "（open_issue_ids 15→14））后最终文件集重生成，行数=4247=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate "
    "全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")

# B56 收口 resolution（在册 CLOSED 态字面量；机械提取自 issue_tracker.csv 现行 col12，
# 防转录漂移——本行占位符由生成工序替换为精确 repr）
IT_010_RESOLUTION_B56 = '真框架复核收口（S-20261217-003 P09-B56；实测基线=aac8d27 字节）：①实测——middleware 整包 -race 10/10 DATA RACE，竞争族=本 issue 同族（跨程 goroutine 对 cc.ctx 的访问 vs wrapHandlers releaseContext 置 nil 写，context_impl.go:62）：ErrorBranches func4→getModelRedirect→c.Header() 读（middleware_handlers.go:575→context_impl.go:269）孤立 14/15 必现；EmptyBranch func3 ContextIsNil 读（web_search.go:188）间歇约 15-25%，实证根因=复用同 ctx 跨轮 await 键空间歧义（race spawn 行全指轮2 调用点）；第三消费点 QuerySplitModes 整包基线 10/10 race。裸跑整包 8/8+3/3 全绿=假绿面，判据恒 -race（B55 翻转判据先例）。②生产语义裁定——竞争=原图行为 asm 保真（波2b 头注直证：select scase1 命中路不等 webSearch，asm 原样）；本轮零生产字节改动，维持 proposed_solution「不添加同步机制」立场；测试面同步原语=信道 HB 缝：hdrSignal chan+sync.Once 挂 GetKeyInfo 入口 close=func4 首 ctx 读完成锚点（三测试面 4 站点）+EmptyBranch 轮序整形（轮1 先行 awaitKey）+轮2 独立捕获 ctx；翻转实证：基线字节 ErrorBranches 4/4 DATA RACE、EmptyBranch 38 轮 2 次、QuerySplitModes 整包基线 10/10 race；字节还原 sha256 对账一致后复绿。终门：整包 -race 10/10 ok 0 race 0 FAIL+裸跑 3/3+孤立 15/15×2（实施子代理+主会话独立复跑双源在案）。③park 泄漏显式处置（B55 外审一般项义务「不能视为已解决」）：w44d GSCWRM rag 命中路永久 park goroutine 不退出=有意保留的测试进程内泄漏，随本 issue 收口显式记录接受——never-closed chan 是免 ABA 竞速 releaseContext 的唯一安全停驻形态（close-after-release 仍留 contextPool 复用竞窗），泄漏有界于测试进程寿命，w44d 头注+本 resolution 双载体披露，非静默了结。④理论暴露披露（未加固，零命中）：deepseek 段 GSKR Request 读后 panic 路无观测点，孤立 100+ 轮与整包 10+10 轮零命中（op2 段高频同址访问刷掉 4 槽 shadow）。'

# ---- 本轮文本 ----------------------------------------------------------------

CK_B57_PREFIX = " P09-B57（S-20261217-004）："
MF_B57_PREFIX = " P09 round 4 (S-20261217-004, batch P09-B57):"
CK_B57_NOTE = (" P09-B57（S-20261217-004）：ISSUE-P07-010 勘误重开 CLOSED→OPEN（B56 外审不通过，P1=竞争对象混淆）——B56 关闭依据"
    "混淆两族：本 issue 原始面=WSR 组合链命中路共享数据竞争（主程 select scase1 不等 webSearch goroutine 直读 *errWebSearch/"
    "*errCodeWebSearch 与 func1 写侧无同步边；func1 Marshal 读 *reply 与主程合并写同族），B56 实测修复的是 cc.ctx vs releaseContext "
    "生命周期竞争，用测试信道缝消除生命周期竞争不能证明共享数据竞争已验证，asm 行为保真证明也不能证明两族同一。双族区分落档：①生命周期族"
    "（cc.ctx vs releaseContext，B/C 族）B56 测试面整改维持有效（hdrSignal HB 缝 4 站点+EmptyBranch 跨轮键空间歧义修复+c2 独立 ctx；"
    "整包 -race 10/10 ok 0 race；翻转与 sha 对账在案 VAL-P09-0016..0019）；②共享数据族（A 族）独立探针实证活体存在：摘除命中路探针测试"
    "桩侧时序缝（waitKeys/gate/cfgSignal）后 -race 双源捕获主程 middle_process_web_search_and_retrieval.go:132/:133 读 vs func1 "
    ":100 写（+0x304/+0x356 孪生槽）完整双栈（探针 18 轮 9 轮 DATA RACE 共 15 份报告含 A 族完整双栈 2 份；主会话独立重放 10 轮 6 触发"
    "共 17 份、func1 :100 写侧行全命中），裸跑 10/10 稳定 FAIL process_web_search_cost missing（主程不等 g1 即返回的直接可见证据）；"
    "func1 :98 Marshal 读 *reply vs 主程 :147/:149 合并写对按 asm 语义存在（无 HB）但本场景不可达（g1 Marshal 微秒级完成先于主程过 "
    "select）——如实披露未捕获；还原后 sha256 对账==4b0f026 字节逐字一致+复绿 3/3。生产语义裁定维持：竞争=原图行为 asm 保真（波2b 头注"
    "直证），不添加同步机制立场不变；测试缝整形=压住 A 族检测面手段（缝在即绿/摘缝即复现=缝承载时序的翻转证明）；issue 维持 OPEN 保留风险"
    "状态（外审核裁决）。B56 resolution 内 park 泄漏显式接受记录维持效力为在册披露（B55 外审义务），最终收口时须保留该处置或显式移交。"
    "B56 外审不通过判定折叠（2026-12-17 报告：审核范围=两测试文件+web_search/handlers 生产文件+IT 关闭依据+登记脚本变更；P1=ISSUE-P07-010 "
    "关闭依据不足竞争对象混淆——生命周期竞争≠WSR 共享数据竞争、asm 行为证明≠两族同一；结论=测试面整改方向基本成立、未发现本轮新增生产代码"
    "逆向错误、ISSUE-P07-010 不应依当前证据直接关闭、建议区分生命周期族（已处理）与共享数据族（独立验证+保留风险状态）；P09 仍 IN_PROGRESS）；"
    "登记（p09_b4 脚本 ART-P09-0020）：VR VAL-P09-0020..0022+快照 036 v176（4248 行）；open_issue_ids 14→15；FP 零行改动；零文件 bump"
    "（探针整形已字节还原，盘面与 B56 终态逐字节一致，轮前裸验证器 drift=恰空集）；终门=go-lego build（QIHOO_IDC=dev）+app build（prod）+"
    "middleware 整包 -race 十轮 0 race+裸跑+app 全模块 sweep 不带 skip 35/35 ok 0 FAIL")

CK_B57_NEXT_PLAN = ("①P09-B57（S-20261217-004）外审复审回传——复审范围=ISSUE-P07-010 勘误重开（B56 外审不通过 P1 竞争对象混淆；双族区分+"
                    "共享数据族独立探针活体证据）+B56 外审不通过判定折叠；②下一轮候选=per-DEP binary_match_status 逐行升级（ISSUE-P07-002，"
                    "go.sum 已生成）；③ISSUE-P07-006/009 等 OPEN 项维持；④OPEN issues 维持")

MF_B57_NOTE = (" P09 round 4 (S-20261217-004, batch P09-B57): the B56 external review REJECTED the ISSUE-P07-010 closure "
    "(P1 = wrong race-object conflation) and this errata round reopens the issue CLOSED->OPEN with the two-family "
    "separation landed. The B56 closure conflated: (a) the issue's original face is the WSR combined-chain hit-path "
    "SHARED-DATA race (the main goroutine's select scase1 path does not wait for the webSearch goroutine and reads "
    "*errWebSearch/*errCodeWebSearch with no synchronization edge against the func1 writer; the func1 Marshal read of "
    "*reply vs the main-goroutine merged write is the same family), while (b) what B56 actually measured and fixed is "
    "the LIFECYCLE race cc.ctx vs releaseContext - removing the lifecycle race with a test-channel seam does not prove "
    "the shared-data race verified, and the asm behavioral-fidelity proof does not prove the two families identical. "
    "Two-family adjudication: (1) the lifecycle family (cc.ctx vs releaseContext, the B/C families) - the B56 test-face "
    "remediation stays valid (the hdrSignal HB seam at 4 sites + the EmptyBranch cross-round key-space ambiguity fix + "
    "the round-2 independent captured ctx; whole-package -race 10/10 ok 0 race; flips and sha reconciliation on file "
    "VAL-P09-0016..0019); (2) the shared-data family (the A family) - an independent probe proves it ALIVE: with the "
    "hit-path probe test's stub-side timing seam removed (waitKeys/gate/cfgSignal), -race dual-source captures the "
    "main-goroutine reads at middle_process_web_search_and_retrieval.go:132/:133 vs the func1 :100 write (the "
    "+0x304/+0x356 twin slots) as complete dual stacks (probe agent 9/18 rounds DATA RACE, 15 reports total, 2 complete "
    "A-family stacks; the main-session independent replay 6/10 rounds, 17 reports, the func1 :100 write-side line hit "
    "in all six); bare runs 10/10 stably FAIL on process_web_search_cost missing (the directly visible evidence that "
    "the main goroutine returns without waiting g1); the func1 :98 Marshal read of *reply vs the main-goroutine "
    ":147/:149 merged write pair exists per asm semantics (no HB) but is unreachable in this scenario (g1's Marshal "
    "finishes in microseconds before the main goroutine passes the select) - disclosed as not captured; after the "
    "restore the sha256 reconciliation equals the 4b0f026 bytes and 3/3 re-green. Production semantics adjudication "
    "stands: the race IS the original image behavior preserved asm-faithful (the wave-2b header note), the "
    "no-synchronization stance unchanged; the test-seam shaping is a means of suppressing the A-family detection "
    "surface (seam present = green, seam removed = reproduction - the flip proof that the seam carries the timing); "
    "the issue stays OPEN keeping the risk state (the external-review adjudication). The park-leak explicit acceptance "
    "inside the B56 resolution keeps its force as an on-record disclosure (the B55 obligation), and the final closure "
    "must keep that disposition or hand it over explicitly. The B56 external-review rejection verdict folds (2026-12-17 "
    "report; scope = the two test files + the web_search/handlers production files + the IT closure basis + the "
    "registration script changes; P1 = the ISSUE-P07-010 closure lacks evidence - the lifecycle race != the WSR "
    "shared-data race and the asm behavior proof != family identity; conclusion = the test-face remediation direction "
    "is basically sound, no new production-code reverse-engineering errors found this round, but ISSUE-P07-010 must not "
    "be closed on the current evidence - separate the lifecycle family (handled) from the shared-data family "
    "(independent verification + keep the risk state)); P09 stays IN_PROGRESS; VR VAL-P09-0020..0022; snapshot 036 v176 "
    "(4248 rows); batch P09-B57 opened-and-closed same round.")

BT_NAME = "P09 第四轮：ISSUE-P07-010 勘误重开——B56 外审不通过双族区分落档（MOD-011）"
BT_STRATEGY = ("B56 外审不通过（P1 竞争对象混淆）勘误重开 ISSUE-P07-010：双族区分落档（生命周期族 B56 整改维持有效/共享数据族独立探针"
    "活体证据）+生产语义裁定维持竞争=原图行为 asm 保真不添加同步机制立场+测试缝整形定性=压住 A 族检测面手段+issue 维持 OPEN 保留风险状态；"
    "零生产改动零文件 bump；占位纪律=零占位")
BT_INPUTS = ("tracking/csv/issue_tracker.csv(ISSUE-P07-010);探针证据日志 /home/bas/tpg-harness/p0710_probe_*+p0710_verify_probe_*")
BT_OUTPUTS = ("tracking/csv/issue_tracker.csv(ISSUE-P07-010 CLOSED→OPEN 勘误重开);"
              "middleware 整包 -race 10/10 ok 0 DATA RACE 0 FAIL")
BT_CRITERIA = ("共享数据族独立探针双源证据在案+裸跑 10/10 FAIL cost missing+还原 sha 对账==4b0f026+复绿 3/3+middleware 整包 -race 十轮 "
    "0 race+裸跑 ok+app 全模块 sweep 无 skip 35/35 ok 0 FAIL（QIHOO_IDC=prod）+双模块 build rc=0；§12 零命中（形状串白名单 78 项）；"
    "本批 --verify PASS")
BT_NOTE = ("；P09-B57 第四轮（S-20261217-004）：开批+收口同轮（B22..B56 先例链）——ISSUE-P07-010 勘误重开 CLOSED→OPEN（B56 外审不通过 "
    "P1 竞争对象混淆；双族区分落档：生命周期族 B56 整改维持有效，共享数据族独立探针活体证据双源在案；生产语义裁定维持原图行为 asm 保真不添加"
    "同步机制立场）；零文件 bump（盘面与 B56 终态逐字节一致）；functions_completed=0；门禁：探针双源+还原 sha 对账+middleware 整包 -race "
    "十轮 0 race+裸跑+app 全模块 sweep 无 skip 35/35+双模块 build；本批 --verify PASS")

PT_B57_NAME = BT_NAME
PT_B57_DESC = ("①B56 外审不通过判定折叠（P1=ISSUE-P07-010 关闭依据不足竞争对象混淆：生命周期竞争≠WSR 共享数据竞争、asm 行为保真证明≠两族"
    "同一；结论=测试面整改方向基本成立、未发现新增生产代码逆向错误、不应依当前证据直接关闭）②双族区分落档：生命周期族（cc.ctx vs releaseContext）"
    "B56 整改维持有效（hdrSignal HB 缝 4 站点+EmptyBranch 轮序整形+轮2 独立捕获 ctx；整包 -race 10/10 ok 0 race）；共享数据族（A 族）独立探针"
    "活体证据（摘缝整形 -race 双源触发主程 :132/:133 读 vs func1 :100 写完整双栈+裸跑 10/10 FAIL cost missing+还原 sha 对账复绿 3/3）"
    "③生产语义裁定维持竞争=原图行为 asm 保真不添加同步机制立场；测试缝整形=压住 A 族检测面手段（缝在即绿/摘缝即复现翻转证明）④issue 维持 OPEN "
    "保留风险状态；park 泄漏在册披露维持效力，最终收口时须保留或显式移交")
PT_B57_CRITERIA = BT_CRITERIA
PT_B57_NOTE = ("；P09-B57 第四轮（S-20261217-004）：开批收口同轮（B22..B56 先例链）；ISSUE-P07-010 勘误重开 CLOSED→OPEN"
    "（open_issue_ids 14→15）；零文件 bump（盘面与 B56 终态逐字节一致）；functions_completed=0（FP 零行改动）")

SH_GOAL = "P09-B57 第四轮：ISSUE-P07-010 勘误重开——B56 外审不通过（P1 竞争对象混淆）双族区分落档（MOD-011）"
SH_ROW_WORK = ("p09_b4_register.py 生产（ART-P09-0020 自注册，快照 v176@4248 行 0 drift，锚点 {T}，零文件 bump，轮前裸验证器 drift="
    "恰空集）；①ISSUE-P07-010 勘误重开 CLOSED→OPEN（B56 外审不通过 P1 竞争对象混淆：B56 关闭依据混淆两族——issue 原始面=WSR 组合链命中路"
    "共享数据竞争（主程 select scase1 不等 webSearch goroutine 直读 *errWebSearch/*errCodeWebSearch 与 func1 写侧无同步边；func1 Marshal "
    "读 *reply 与主程合并写同族），B56 实测修复的是 cc.ctx vs releaseContext 生命周期竞争，测试信道缝消除生命周期竞争不能证明共享数据竞争已"
    "验证，asm 行为保真证明也不能证明两族同一）；②双族区分落档：生命周期族 B56 测试面整改维持有效（hdrSignal HB 缝 4 站点+EmptyBranch 跨轮"
    "键空间歧义修复+c2 独立 ctx；整包 -race 10/10 ok 0 race；翻转与 sha 对账在案 VAL-P09-0016..0019）；共享数据族（A 族）独立探针实证活体"
    "存在：摘除命中路探针测试桩侧时序缝（waitKeys/gate/cfgSignal）后 -race 双源捕获主程 middle_process_web_search_and_retrieval.go:132/"
    ":133 读 vs func1 :100 写（+0x304/+0x356 孪生槽）完整双栈（探针 18 轮 9 轮 DATA RACE 共 15 份报告含 A 族完整双栈 2 份；主会话独立重放 "
    "10 轮 6 触发共 17 份、func1 :100 写侧行全命中），裸跑 10/10 稳定 FAIL process_web_search_cost missing（主程不等 g1 即返回的直接可见"
    "证据）；func1 :98 Marshal 读 *reply vs 主程 :147/:149 合并写对按 asm 语义存在（无 HB）但本场景不可达——如实披露未捕获；还原后 sha256 "
    "对账==4b0f026 字节逐字一致+复绿 3/3；③生产语义裁定维持：竞争=原图行为 asm 保真（波2b 头注直证），不添加同步机制立场不变；测试缝整形="
    "压住 A 族检测面手段（缝在即绿/摘缝即复现=缝承载时序的翻转证明）；issue 维持 OPEN 保留风险状态（外审核裁决）；B56 resolution 内 park 泄漏"
    "显式接受记录维持效力为在册披露（B55 外审义务），最终收口时须保留该处置或显式移交；④B56 外审不通过判定折叠（2026-12-17 报告：审核范围="
    "两测试文件+web_search/handlers 生产文件+IT 关闭依据+登记脚本变更；P1=ISSUE-P07-010 关闭依据不足竞争对象混淆；结论=测试面整改方向基本"
    "成立、未发现本轮新增生产代码逆向错误、ISSUE-P07-010 不应依当前证据直接关闭、建议区分生命周期族（已处理）与共享数据族（独立验证+保留风险"
    "状态）；P09 仍 IN_PROGRESS）；⑤零文件 bump（探针整形已字节还原，盘面与 B56 终态逐字节一致）+§12 零命中（形状串白名单 78 项沿用 p09_b3）；"
    "⑥门禁：go-lego build（QIHOO_IDC=dev）+app build（prod）+middleware 整包 -race 十轮 0 race+裸跑+app 全模块 sweep 无 skip 35/35 ok "
    "0 FAIL（QIHOO_IDC=prod 进程级注入）；⑦严禁与 verify/self-test 并发")
SH_ROW_ARTS = ("ART-P09-0020（本脚本 REGISTRATION_SCRIPT）；ART-P06-036 v176（快照重生成）；BT +P09-B57；PT +P09-B57；"
    "issue_tracker ISSUE-P07-010 OPEN（勘误重开）；validation_results VAL-P09-0020..0022 三行")
SH_ROW_NOTES = ("开批+收口同轮（B22..B56 先例链）；ISSUE-P07-010 勘误重开（open_issue_ids 14→15）；functions_completed=0"
    "（FP 零行改动）；零文件 bump（盘面与 B56 终态逐字节一致，轮前裸验证器 drift=恰空集）；锚点 {T}；036 v176")

IT_010_RESOLUTION_B57 = ("【S-20261217-004 勘误重开】B56 外审不通过（P1 逆向风险判定错误）：B56 关闭依据混淆两族——本 issue 原始面=WSR "
    "组合链命中路共享数据竞争（主程 select scase1 不等 webSearch goroutine 直读 *errWebSearch/*errCodeWebSearch 与 func1 写侧无同步边；"
    "func1 Marshal 读 *reply 与主程合并写同族），而 B56 实测修复的是 cc.ctx vs releaseContext 生命周期竞争，用测试信道缝消除生命周期竞争"
    "不能证明共享数据竞争已验证；asm 行为保真证明也不能证明两族同一。双族区分落档：①生命周期族（cc.ctx vs releaseContext，B/C 族）——B56 "
    "测试面整改维持有效（hdrSignal HB 缝 4 站点+EmptyBranch 跨轮键空间歧义修复+c2 独立 ctx；整包 -race 10/10 ok 0 race；翻转与 sha 对账"
    "在案 VAL-P09-0016..0019）；②共享数据族（A 族）——独立探针实证活体存在：摘除命中路探针测试桩侧时序缝（waitKeys/gate/cfgSignal）后 "
    "-race 双源捕获主程 middle_process_web_search_and_retrieval.go:132/:133 读 vs func1 :100 写（+0x304/+0x356 孪生槽）完整双栈"
    "（探针 18 轮 9 轮 DATA RACE 共 15 份报告含 A 族完整双栈 2 份；主会话独立重放 10 轮 6 触发共 17 份、func1 :100 写侧行全命中），裸跑 "
    "10/10 稳定 FAIL process_web_search_cost missing（主程不等 g1 即返回的直接可见证据）；func1 :98 Marshal 读 *reply vs 主程 :147/:149 "
    "合并写对按 asm 语义存在（无 HB）但本场景不可达（g1 Marshal 微秒级完成先于主程过 select）——如实披露未捕获；还原后 sha256 对账==4b0f026 "
    "字节逐字一致+复绿 3/3。生产语义裁定维持：竞争=原图行为 asm 保真（波2b 头注直证），不添加同步机制立场不变；测试缝整形=压住 A 族检测面手段"
    "（缝在即绿/摘缝即复现=缝承载时序的翻转证明）；issue 维持 OPEN 保留风险状态（外审核裁决）。B56 resolution 内 park 泄漏显式接受记录维持"
    "效力为在册披露（B55 外审义务），最终收口时须保留该处置或显式移交。")

IT_010_DESC_NOTE = ("【S-20261217-004 勘误重开】B56 关闭撤销（外审 P1 竞争对象混淆）；双族区分+共享数据族独立探针实证活体"
    "（探针 9/18 轮与主会话独立 6/10 轮双源），维持 OPEN 保留风险状态；生命周期族 B56 整改维持有效。")

SNAP176_DESC = ("VAL-P06-002 验证记录（v176：P09-B57（S-20261217-004）=ART-P09-0020 自注册（零文件 bump）+BT +P09-B57+PT +P09-B57+"
    "SH S-20261217-004+CK notes/plan+MF 尾注+VR 新增 VAL-P09-0020..0022+IT ISSUE-P07-010 CLOSED→OPEN 勘误重开"
    "（open_issue_ids 14→15））后最终文件集重生成，行数=4248=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate "
    "全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
SNAP176_FOLLOW = "；executed_at 跟随 v176 快照（P09-B57 勘误重开轮）"

SELF_DESC = ("P09-B57 轮登记脚本（import p07_register_common）：①零文件 bump——探针整形已字节还原，盘面与 B56 终态逐字节一致，轮前裸验证器 "
    "drift=恰空集（多一个少一个均 FATAL，与 p09_b3 的 2 面差异）；②ISSUE-P07-010 CLOSED→OPEN 勘误重开（resolution=双族区分完整语义面："
    "生命周期族 B56 整改维持有效/共享数据族独立探针活体证据双源在案+还原 sha 对账复绿；description 追加处置注记；closed_at 清空 updated_at="
    "本轮锚点；open_issue_ids 14→15）；③B56 外审不通过判定折叠入 MF/SH（P1 竞争对象混淆；测试面整改方向基本成立/零新增生产逆向错误/不应依"
    "当前证据直接关闭）；④CK/MF current_batch_id/last_completed_task_id→P09-B57、notes/plan 改写、status 恒 P09_IN_PROGRESS（MF 走 "
    "common.manifest_update 尾注路径）；⑤BT +P09-B57+PT +P09-B57+SH S-20261217-004（functions=0）+VR VAL-P09-0020..0022+快照 036 "
    "v175→v176（4248 行，零文件 bump 仅自注册行）；⑥FP 零行改动（P02-002 恒 v92）；⑦§12：形状串白名单 78 项沿用 p09_b3 零新增+本轮新增"
    "记录文本全量零命中纪律（披露语零嵌测试名等形状字面量）；⑧终门（事务内顺序）：common --self-test+本脚本 --self-test+--verify+裸验证器+"
    "双树 gofmt+go-lego build（QIHOO_IDC=dev）+app build（prod）+QIHOO_IDC=prod middleware 整包 -race -count=1 十轮 0 race 0 FAIL+"
    "裸跑一轮+app 全模块 sweep 不带任何 -run skip（恰 35 ok 0 FAIL 期望，任何 FAIL=FATAL 回滚）；GOTOOLCHAIN=go1.21.5 由本脚本注入全部 "
    "go 子进程；⑨事务=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言；自带 --self-test/--verify；严禁并发")


# ------------------------------ builders --------------------------------------

def build_registry(ar0, T):
    """Zero file bumps this round: append the self row only."""
    return common.append_registry_row([r[:] for r in ar0], common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P09-0019"), tag="reg-self")


def build_it(it_rows, T):
    """ISSUE-P07-010: CLOSED->OPEN errata reopen (in place, no new rows):
    status OPEN + closed_at cleared + updated_at=T + the errata resolution +
    the description disposition note (B53 precedent)."""
    out = [r[:] for r in it_rows]
    i = common.find_row(out, 0, "ISSUE-P07-010", "it-010")
    r = out[i]
    if len(r) != 17:
        sys.exit("FATAL: it: col mismatch (expected 17)")
    if r[8] != "CLOSED" or r[12] != IT_010_RESOLUTION_B56 \
            or r[16] != IT_010_CLOSED_PRE:
        sys.exit(f"PRE-WRITE REFUSAL: it: ISSUE-P07-010 state drifted "
                 f"({r[8]!r}/{r[12][:40]!r}/{r[16]!r})")
    if IT_010_RESOLUTION_B57 in (r[12] or "") \
            or IT_010_DESC_NOTE in (r[3] or ""):
        sys.exit("PRE-WRITE REFUSAL: it: the errata texts already present (spent)")
    if r[9] != IT_010_SESSION_PRE or r[15] != IT_010_UPDATED_PRE \
            or r[14] != IT_010_CREATED_PRE:
        sys.exit("PRE-WRITE REFUSAL: it: ISSUE-P07-010 session/date drifted")
    r[8] = "OPEN"
    r[12] = IT_010_RESOLUTION_B57
    r[15] = T
    r[16] = ""
    r[3] = r[3] + IT_010_DESC_NOTE
    return out


def build_pt(pt_rows, T):
    row = ["P09-B57", "P09", PT_B57_NAME, PT_B57_DESC, "P09-B56", "P1_HIGH",
           "COMPLETED", "AI", BATCH, BT_INPUTS, BT_OUTPUTS, PT_B57_CRITERIA,
           T, T, PT_B57_NOTE]
    assert len(row) == 15
    return common.append_row(pt_rows, row, want_tail_id="P09-B56", tag="pt-b57")


def build_bt(bt_rows):
    row = [BATCH, "MOD-011", BT_NAME, BT_STRATEGY, "", "0", "P1_HIGH",
           "P09-B56", "2", "2", "COMPLETED", SESSION,
           BT_INPUTS, BT_OUTPUTS, BT_CRITERIA, BT_NOTE]
    assert len(row) == 16
    return common.append_row(bt_rows, row, want_tail_id="P09-B56", tag="bt-b57")


def build_ck(c, T):
    new_c = common.checkpoint_update(
        c,
        {"last_session_id": SESSION,
         "last_checkpoint_time": T,
         "current_batch_id": BATCH,
         "last_completed_task_id": BATCH,
         "next_session_plan": CK_B57_NEXT_PLAN},
        want={"status": MF_STATUS,
              "current_phase": MF_STATUS,
              "current_module_id": "MOD-011",
              "current_batch_id": "P09-B56",
              "last_completed_task_id": "P09-B56",
              "last_session_id": PREV_SESSION,
              "last_checkpoint_time": PREV_ANCHOR,
              "next_session_plan": CK_B56_NEXT_PLAN},
        notes_append=CK_B57_NOTE,
        notes_spent_marker=CK_B57_PREFIX,
        notes_guard_prefix=CK_B56_PREFIX,
        open_issue_add=("ISSUE-P07-010",),
        tag="ck")
    if PREV2_CK_PREFIX not in new_c["notes"]:
        sys.exit("PRE-WRITE REFUSAL: ck: the B55 (2-hop) paragraph missing")
    ids = new_c["open_issue_ids"]
    if "ISSUE-P07-010" not in ids or len(ids) != 15:
        sys.exit(f"PRE-WRITE REFUSAL: ck: open_issue_ids shape drifted ({ids})")
    return new_c


def build_mf(m, T):
    """Status stays P09_IN_PROGRESS -> the common manifest_update path with
    the prev + prev2 paragraph guards."""
    if PREV2_MF_PREFIX not in m.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: mf: the B55 (2-hop) paragraph missing")
    return common.manifest_update(
        m, MF_B57_NOTE, MF_B57_PREFIX, MF_B56_PREFIX,
        status_expect=MF_STATUS, binary_id_expect=BINARY_ID, tag="mf")


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-17", SH_GOAL, "P09", BATCH, "",
           SH_ROW_WORK.replace("{T}", T), SH_ROW_ARTS, "0", "0", "0",
           "tracking/session/session_checkpoint.json", CK_B57_NEXT_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return common.append_row(sh_rows, row, want_tail_id=PREV_SESSION, tag="sh")


VR_ENV_INREPO = "linux/python3 -I / go1.21.5；真仓直跑实测（事务内终门顺序跑）"
VR_ENV_APP = ("linux；app 真仓模块树真跑实测（QIHOO_IDC=prod 进程级注入——pkg/env init.0 快照，"
              "t.Setenv 无效；GOTOOLCHAIN=go1.21.5；探针代理与主会话独立重跑在案）")
VR_ROWS_SPEC = (
    ("VAL-P09-0020", "UNIT_TEST", "ISSUE-P07-010",
     "共享数据族（A 族）独立探针活体证据（勘误重开依据）",
     "摘缝 -race 双源触发+裸跑 10/10 FAIL cost missing+还原 sha 对账+复绿 3/3",
     "摘除命中路探针测试桩侧时序缝（waitKeys/gate/cfgSignal）整形后：探针 18 轮 9 轮 DATA RACE 共 15 份报告"
     "（A 族完整双栈 2 份=func1 :100 写 vs 主程 :132/:133 读，+0x304/+0x356 孪生槽）+主会话独立重放 10 轮 6 触发共 "
     "17 份（func1 :100 写侧行全命中）；裸跑 10/10 稳定 FAIL process_web_search_cost missing（主程不等 g1 即返回直接"
     "可见证据）；还原后 sha256 da72ad2f1e4748fd1964494e220cae0393ba06b03a9e6b5aef4ce31aadf825e5==4b0f026 字节逐字"
     "一致+复绿 3/3；日志 /home/bas/tpg-harness/p0710_probe_race_1..18.log+p0710_verify_probe_1..10.log+"
     "p0710_probe_bare_1..10.log+p0710_probe_restore_1..3.log（脚本只引用不重跑）；func1 :98 Marshal 读 vs 主程 "
     ":147/:149 合并写对按 asm 语义存在（无 HB）但本场景不可达——如实披露未捕获", VR_ENV_APP),
    ("VAL-P09-0021", "UNIT_TEST", SELF_ART,
     "缝在态门（盘面 B56 终态字节）",
     "middleware 整包 -race 10/10 ok 0 DATA RACE 0 FAIL",
     "QIHOO_IDC=prod go test -race -count=1 ./internal/router/middleware/ 十轮实录——盘面=缝在态（B56 终态字节）："
     "B56 已证 gate2c_pkg_race.log（10 ok）+主会话 p0710_verify_race_1..10.log（10 ok）双源在案；本轮信封内 -race "
     "十轮 0 race 复跑", VR_ENV_APP),
    ("VAL-P09-0022", "UNIT_TEST", SELF_ART,
     "本轮信封内终门（run_production 实跑）",
     "双模块 build rc=0+sweep 35/35 ok 0 FAIL+整包 -race 十轮 0 race",
     "go-lego build（QIHOO_IDC=dev）+app build（prod）rc=0；app 全模块 go test -count=1 -p 1 ./... 无 -run skip "
     "恰 35 ok 0 FAIL；middleware 整包 -race -count=1 十轮 0 race（缝在态门）+裸跑一轮 ok；self-test/verify/裸验证器/"
     "gofmt 全过；§12 零命中（形状串白名单 78 项沿用 p09_b3）", VR_ENV_INREPO),
)


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i2 = common.find_row(out, 0, "VAL-P06-002", "VAL-P06-002")
    r2 = out[i2]
    if SNAP176_FOLLOW in r2[15]:
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v176 marker already present")
    if not r2[15].endswith(SNAP175_FOLLOW) or SNAP174_FOLLOW not in r2[15] \
            or SNAP173_FOLLOW not in r2[15] or SNAP172_FOLLOW not in r2[15]:
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 not at the v175 tail (2-hop chain broken)")
    r2[14] = T
    r2[15] = r2[15] + SNAP176_FOLLOW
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
    # B56 out-of-band bump faces, now permanently pinned reg==disk (zero file
    # bumps this round: the probe shaping was byte-restored to the B56 terminal)
    ("ART-P07-0244", "reconstruction/app/internal/router/middleware/middle_process_retrieval_w44b_test.go", "6"),
    ("ART-P07-0251", "reconstruction/app/internal/router/middleware/middle_process_web_search_w44c_test.go", "2"),
)

EXPECTED_OPEN_IDS = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052",
    "ISSUE-P06-055", "ISSUE-P06-056", "ISSUE-P06-057", "ISSUE-P06-058",
    "ISSUE-P06-059", "ISSUE-P06-060", "ISSUE-P06-061", "ISSUE-P06-062",
    "ISSUE-P07-002", "ISSUE-P07-006", "ISSUE-P07-009"]


def _face_ok(r, rel, want_v, bb):
    return (r is not None and r[10] == want_v and r[6] == rel
            and r[9] == hashlib.sha256(bb).hexdigest()
            and r[8] == str(len(bb)))


def deliverable_findings():
    """Dual-state mechanical sweep. Pre (registry tail = p09_b3 self row): the
    tracking plane at the post-B56 state, every delivered face reg==disk.
    Post (registry tail = self row): the delivered shapes everywhere."""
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
    i010 = [x for x in it[1:] if x and x[0] == "ISSUE-P07-010"]
    if len(it) - 1 != IT_ROWS_FINAL or not i010:
        out.append("issue_tracker row count/010 face drifted")
    elif post:
        if i010[0][8] != "OPEN" or i010[0][12] != IT_010_RESOLUTION_B57 \
                or i010[0][16] != "" or i010[0][15] != T_ANCHOR_CHECK[0] \
                or IT_010_DESC_NOTE not in (i010[0][3] or ""):
            out.append("post: ISSUE-P07-010 not at the OPEN errata state")
    else:
        if i010[0][8] != "CLOSED" or i010[0][12] != IT_010_RESOLUTION_B56 \
                or i010[0][16] != IT_010_CLOSED_PRE \
                or i010[0][15] != IT_010_UPDATED_PRE \
                or i010[0][9] != IT_010_SESSION_PRE \
                or i010[0][14] != IT_010_CREATED_PRE:
            out.append("pre: ISSUE-P07-010 not at the CLOSED pre-state")
    bt = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(bt, 16, "batch_tasks(findings)")
    if len(bt) - 1 != (BT_ROWS_PRE + 1 if post else BT_ROWS_PRE) \
            or not bt or not bt[-1] \
            or bt[-1][0] != (BATCH if post else "P09-B56") \
            or bt[-1][10] != "COMPLETED":
        out.append("batch_tasks tail drifted")
    pt = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(pt, 15, "project_tasks(findings)")
    if len(pt) - 1 != (PT_ROWS_PRE + 1 if post else PT_ROWS_PRE) \
            or not pt or not pt[-1] \
            or pt[-1][0] != (BATCH if post else "P09-B56"):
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
        want_last = "VAL-P09-0022" if post else VR_TAIL_PREV
        if not vr or not vr[-1] or vr[-1][0] != want_last:
            out.append(f"validation_results tail not at {want_last}")
        if post:
            _spec = [x[0] for x in VR_ROWS_SPEC]
            _v = [x for x in vr[1:] if x and x[0] in set(_spec)]
            if [x[0] for x in _v] != _spec or any(x[10] != "PASS" for x in _v):
                out.append("post: the VAL-P09 rows missing/not-PASS")
        _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
        if len(_v2) == 1:
            want_follow = SNAP176_FOLLOW if post else SNAP175_FOLLOW
            if not _v2[0][15].endswith(want_follow):
                out.append(f"VAL-P06-002 not at the {want_follow[:12]} tail")
            if SNAP174_FOLLOW not in _v2[0][15] \
                    or SNAP173_FOLLOW not in _v2[0][15] \
                    or SNAP172_FOLLOW not in _v2[0][15]:
                out.append("VAL-P06-002 2-hop chain broken (v172/v173/v174 marker lost)")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None:
        out.append("the snapshot row missing")
    else:
        want_v = "176" if post else "175"
        want_desc = SNAP176_DESC if post else SNAP175_DESC_PRE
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
                 f"P09-B57 anchor {ANCHOR}")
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
    if CK_B57_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: the P09-B57 paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_B57_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: the P09-B57 paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-20:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    _spec_ids = {x[0] for x in VR_ROWS_SPEC}
    if any(r and r[0] in _spec_ids for r in _vr0[1:]):
        hits.append("validation_results: VAL-P09-0020..0022 rows already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP176_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v176 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0 = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0, 16, "batch_tasks(guard)")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        hits.append("batch_tasks: P09-B57 row already present")
    _pt0 = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0, 15, "project_tasks(guard)")
    if any(r and r[0] == BATCH for r in _pt0[1:]):
        hits.append("project_tasks: P09-B57 row already present")
    _it0 = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(_it0, 17, "issue_tracker(guard)")
    if any(r and r[0] == "ISSUE-P07-010" and (r[8] != "CLOSED"
           or IT_010_RESOLUTION_B57 in (r[12] or "")) for r in _it0[1:]):
        hits.append("issue_tracker: ISSUE-P07-010 already reopened")
    r36g = byid.get(SNAP_ROW)
    if r36g is not None and r36g[10] == "176":
        hits.append("artifact_registry: ART-P06-036 already at v176")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != MF_STATUS \
            or _ck0.get("current_phase") != MF_STATUS \
            or _ck0.get("current_batch_id") != "P09-B56" \
            or _ck0.get("current_module_id") != "MOD-011" \
            or _ck0.get("last_completed_task_id") != "P09-B56" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-B56 state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the B56 base")
    if _ck0.get("next_session_plan") != CK_B56_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    _ckn = _ck0.get("notes", "")
    if CK_B57_PREFIX in _ckn or CK_B56_PREFIX not in _ckn \
            or PREV2_CK_PREFIX not in _ckn:
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted (2-hop chain)")
    if _ck0.get("open_issue_ids") != EXPECTED_OPEN_IDS:
        sys.exit("PRECONDITION REFUSAL: checkpoint open_issue_ids drifted")
    if _mf0.get("status") != MF_STATUS or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    _mfn = _mf0.get("notes", "")
    if MF_B57_PREFIX in _mfn or MF_B56_PREFIX not in _mfn \
            or PREV2_MF_PREFIX not in _mfn:
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted (2-hop chain)")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={(ar0[-1][0] if ar0 and ar0[-1] else None)!r})")
    # zero-touch faces: reg==disk everywhere this round (zero file bumps)
    for aid, rel, want_v in ZERO_TOUCH_FACES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    r036 = byid.get(SNAP_ROW)
    if r036 is None or r036[10] != "175" \
            or not (r036[13] or "").endswith(SNAP175_DESC_PRE):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v175 pin")
    snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if snap0.get("rows_total") != SNAP_ROWS_PRE or snap0.get("result") != "PASS" \
            or snap0.get("executed_at") != r036[11] or r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(SNAP175_FOLLOW) \
            or SNAP174_FOLLOW not in _v2m[0][15] \
            or SNAP173_FOLLOW not in _v2m[0][15] \
            or SNAP172_FOLLOW not in _v2m[0][15]:
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v175 tail state")
    if len(_it0) - 1 != IT_ROWS_PRE or not _it0 or not _it0[-1] \
            or _it0[-1][0] != "ISSUE-P09-001" or _it0[-1][8] != "CLOSED" \
            or _it0[-1][16] != IT_P09_001_CLOSED:
        sys.exit("PRECONDITION REFUSAL: issue_tracker tail drifted")
    _i010 = [r for r in _it0[1:] if r and r[0] == "ISSUE-P07-010"]
    if len(_i010) != 1 or _i010[0][8] != "CLOSED" \
            or _i010[0][12] != IT_010_RESOLUTION_B56 \
            or _i010[0][16] != IT_010_CLOSED_PRE \
            or _i010[0][15] != IT_010_UPDATED_PRE \
            or _i010[0][9] != IT_010_SESSION_PRE \
            or _i010[0][14] != IT_010_CREATED_PRE:
        sys.exit("PRECONDITION REFUSAL: ISSUE-P07-010 row drifted")
    _ev0 = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(_ev0, 13, "evidence_registry(pre)")
    if len(_ev0) - 1 != EVREG_ROWS or not _ev0 or not _ev0[-1] \
            or _ev0[-1][0] != "EV-P06-752":
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    if len(_pt0) - 1 != PT_ROWS_PRE or not _pt0 or not _pt0[-1] \
            or _pt0[-1][0] != "P09-B56":
        sys.exit("PRECONDITION REFUSAL: project_tasks drifted")
    if len(_bt0) - 1 != BT_ROWS_PRE or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != "P09-B56" or _bt0[-1][10] != "COMPLETED":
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
    # the pre-round bare validator: drift = EXACTLY the empty set (the key
    # difference from p09_b3: the probe shaping was byte-restored, the disk
    # plane equals the B56 terminal byte-for-byte)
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
                 "— the disk plane must equal the B56 terminal byte-for-byte")
    for tree in (GOLEGO, APP):
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/{tree}"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean on {tree}: "
                     f"{r.stdout.strip()[:200]}")

    # ---- dry-run ----
    new_it = build_it(_it0, T)
    new_pt = build_pt(_pt0, T)
    new_bt = build_bt(_bt0)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)
    new_ar = build_registry(ar0, T)
    final_rows = len(new_ar) - 1
    if final_rows != FINAL_ROWS:
        sys.exit(f"DRY-RUN FAIL: final rows {final_rows} != {FINAL_ROWS}")
    common.scan_new_files("production", [os.path.abspath(__file__)],
                          extra_exclude=tuple(P09_SHAPE_ALLOWLIST)
                          + (BINARY_ID.split(":", 1)[1],))
    common.scan_new_record_texts(
        CK_B57_NOTE, MF_B57_NOTE, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES.replace("{T}", T), SH_ROW_ARTS, CK_B57_NEXT_PLAN,
        SNAP176_FOLLOW, SNAP176_DESC, SELF_DESC, BT_NAME, BT_STRATEGY,
        BT_INPUTS, BT_OUTPUTS, BT_CRITERIA, BT_NOTE, PT_B57_NAME, PT_B57_DESC,
        PT_B57_CRITERIA, PT_B57_NOTE, IT_010_RESOLUTION_B57, IT_010_DESC_NOTE,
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
             "automation/scripts/p09_b1_register.py",
             "automation/scripts/p09_b2_register.py",
             "automation/scripts/p09_b3_register.py"]
    plane += [rel for _, rel, _ in ZERO_TOUCH_FACES]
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
        assert r36[10] == "175", r36[10]
        r36[8] = str(os.path.getsize(f"{ROOT}/{SNAP}"))
        r36[9] = common.sha256(f"{ROOT}/{SNAP}")
        r36[10] = "176"
        r36[11] = T
        r36[12] = SESSION
        r36[13] = r36[13] + SNAP176_DESC
        r36[14] = "VERIFIED"
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")

        # ---- 盘面重算 ----
        _arf = common.read_csv(f"{ROOT}/{REG}")
        _b = {x[0]: x for x in _arf[1:]}
        for aid, rel in ((SELF_ART, SCRIPT_REL), (SNAP_ROW, SNAP)):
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
             "automation/scripts/p09_b3_register.py")]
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
                        or _b2[15] != _a[15] + SNAP176_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v175 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        _it_now = common.read_csv(f"{ROOT}/{IT}")
        if len(_it_now) != len(_it0):
            sys.exit("FATAL: issue_tracker row count drifted (no new rows this round)")
        _i_010 = common.find_row(_it0, 0, "ISSUE-P07-010", "zt-it")
        for _j, (_a, _b2) in enumerate(zip(_it0, _it_now)):
            if _j == _i_010:
                if _b2[:3] != _a[:3] or _b2[3] != _a[3] + IT_010_DESC_NOTE \
                        or _b2[4:8] != _a[4:8] or _b2[8] != "OPEN" \
                        or _b2[9:12] != _a[9:12] \
                        or _b2[12] != IT_010_RESOLUTION_B57 \
                        or _b2[13:15] != _a[13:15] \
                        or _b2[15] != T or _b2[16] != "":
                    sys.exit("FATAL: ZERO-TOUCH violated: ISSUE-P07-010 moved "
                             "beyond the reopen shape")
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
                (os.path.abspath(__file__), ("--verify",), "P09B4 VERIFY PASS")):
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
                            env=_go_env("dev"))
        if b2.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (go-lego build rc="
                     f"{b2.returncode}); rolling back all files\n"
                     f"{(b2.stdout + b2.stderr)[-800:]}")
        b3 = subprocess.run(["go", "build", "./..."], capture_output=True,
                            text=True, cwd=f"{ROOT}/{APP}", timeout=3600,
                            env=_go_env("prod"))
        if b3.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (app build rc={b3.returncode}"
                     "); rolling back all files\n"
                     f"{(b3.stdout + b3.stderr)[-800:]}")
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
                         f"VAL-P09-0021); rolling back all files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1",
                            "./internal/router/middleware/"],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        if t.returncode != 0 or "FAIL" in _tout or "ok  " not in t.stdout:
            sys.exit(f"FATAL: terminal gate failed (middleware bare run "
                     f"rc={t.returncode}, VR row VAL-P09-0022); rolling back all "
                     f"files\n{_tout[-1200:]}")
        # -p 1：包级串行（B54 先例）；本轮不带任何 -run skip——任何 FAIL=FATAL 回滚
        t = subprocess.run(["go", "test", "-count=1", "-p", "1", "./..."],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        _ok_n = len([ln for ln in _tout.splitlines() if ln.startswith("ok ")])
        if t.returncode != 0 or "FAIL" in _tout or _ok_n != 35:
            sys.exit(f"FATAL: terminal gate failed (app sweep rc={t.returncode}, "
                     f"ok={_ok_n} want 35, VR row VAL-P09-0022); rolling back all "
                     f"files\n{_tout[-1200:]}")
    except BaseException:
        common.rollback(states)
        raise
    finally:
        os.chdir(os.path.abspath(os.path.dirname(__file__)))

    print("OK P09-B57 written with anchor " + T)
    print("  the P09 fourth round: ISSUE-P07-010 reopened CLOSED->OPEN per the "
          "B56 external-review rejection (P1 wrong race-object conflation) with "
          "the two-family separation landed: the lifecycle family remediation "
          "stays valid; the shared-data family proven ALIVE by the independent "
          "probe (seam-removed -race dual-source full dual stacks + bare 10/10 "
          "FAIL cost missing + sha-reconciled restore 3/3 re-green); the "
          "production semantics adjudication stands (asm-faithful original "
          "behavior, no-synchronization stance); the issue stays OPEN keeping "
          "the risk state; the B56 rejection verdict folded; zero file bumps "
          "(disk == the B56 terminal byte-for-byte, pre-round bare-validator "
          "drift = exactly the empty set); "
          f"REG {REG_ROWS_PRE}->{FINAL_ROWS}; BT/PT +P09-B57, SH {SESSION}, "
          "VR VAL-P09-0020..0022, snapshot 036 v176 (4248 rows PASS 0 drift, "
          "bump-before-snapshot); zero-touch holds (FP/EVREG/MT/MM/FM and all "
          "delivered faces byte-untouched); the terminal gate ran the -race "
          "x10 + bare + full-module sweep with NO skip, sequentially INSIDE "
          "the envelope")


# ------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the P09-B57 terminal state "
                 f"(rows={len(ar) - 1}, tail={(ar[-1][0] if ar and ar[-1] else None)!r})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    if self_row is None or self_row[12] != SESSION or self_row[6] != SCRIPT_REL \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)) or self_row[10] != "1":
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} reg==disk state")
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
    if r36 is None or r36[10] != "176" or not r36[13].endswith(SNAP176_DESC) \
            or r36[11] != T_ANCHOR_CHECK[0]:
        sys.exit("VERIFY FAIL: 036 not at v176")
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
            or ck.get("next_session_plan") != CK_B57_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint phase/batch/module pointers drifted")
    if ck.get("open_issue_ids") != EXPECTED_OPEN_IDS + ["ISSUE-P07-010"]:
        sys.exit("VERIFY FAIL: open_issue_ids not at the +P07-010 state (15)")
    if CK_B57_PREFIX not in ck.get("notes", "") \
            or CK_B56_PREFIX not in ck.get("notes", "") \
            or PREV2_CK_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    s57 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s57) != 1 or s57[0][4] != BATCH or s57[0][3] != "P09" \
            or s57[0][8] != "0" or s57[0][10] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS or mf.get("binary_id") != BINARY_ID \
            or MF_B57_PREFIX not in mf.get("notes", "") \
            or MF_B56_PREFIX not in mf.get("notes", "") \
            or PREV2_MF_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/P09-B57 paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP176_FOLLOW) \
            or SNAP175_FOLLOW not in _v2[0][15] \
            or SNAP174_FOLLOW not in _v2[0][15] \
            or SNAP173_FOLLOW not in _v2[0][15] \
            or SNAP172_FOLLOW not in _v2[0][15]:
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v176 follow state")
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
    _i010v = [x for x in it[1:] if x and x[0] == "ISSUE-P07-010"]
    if len(_i010v) != 1 or _i010v[0][8] != "OPEN" \
            or _i010v[0][12] != IT_010_RESOLUTION_B57 \
            or _i010v[0][16] != "" \
            or IT_010_DESC_NOTE not in (_i010v[0][3] or ""):
        sys.exit("VERIFY FAIL: ISSUE-P07-010 not at the OPEN errata state")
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
    print("P09B4 VERIFY PASS: registry 4248 rows at the P09-B57 terminal state; "
          "the self row reg==disk (zero file bumps, every delivered face "
          "reg==disk byte-pinned); ISSUE-P07-010 reopened CLOSED->OPEN with the "
          "errata two-family resolution (open_issue_ids 14->15); CK/MF pointers "
          "at P09-B57 with the 2-hop history paragraphs (B56/B55) intact; "
          "BT/PT +P09-B57, "
          f"SH {SESSION} (functions=0), VR VAL-P09-0020..0022, snapshot 036 "
          "v176 pins the on-disk PASS record; FP/EVREG/MT/MM/FM zero-touch; "
          "deliverable sweep clean")


# --------------------------------- self-test ----------------------------------

def run_self_test():
    T = ANCHOR
    # registry builder on synthetic rows (positive + spent negative): the self
    # row only (zero file bumps)
    _ar = [["h"] * 16,
           ["ART-P07-0244", "T", "B", "", "", "Go", "rel/a_test.go", "Go", "9",
            "0" * 64, "6", "2026-01-01T00:00:00Z", "S-OLD", "old desc",
            "VERIFIED", ""],
           ["ART-P07-0251", "T", "B", "", "", "Go", "rel/b_test.go", "Go", "9",
            "0" * 64, "2", "2026-01-01T00:00:00Z", "S-OLD", "old desc",
            "VERIFIED", ""]]
    _ar2 = build_registry(_ar, T)
    _b = {r[0]: r for r in _ar2[1:]}
    assert len(_ar2) - 1 == 3
    assert _ar2[-1][0] == SELF_ART and _ar2[-1][5] == "REGISTRATION_SCRIPT" \
        and _ar2[-1][10] == "1" and _ar2[-1][12] == SESSION
    assert _b["ART-P07-0244"][10] == "6" and _b["ART-P07-0251"][10] == "2", \
        "SELF-TEST FAIL: the zero-bump face violated"
    try:
        build_registry(_ar2, T)
        sys.exit("SELF-TEST FAIL: the spent registry build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # IT reopen builder (positive + spent + wrong-status + wrong-resolution
    # + note-spent negatives)
    _it = [["h"] * 17,
           ["ISSUE-P07-010", "SUSPECTED_DEFECT/CONCURRENCY", "t",
            "d" + "TAIL0", "", "MOD-011", "P2_HIGH", "MEDIUM", "CLOSED",
            IT_010_SESSION_PRE, "false", "ps", IT_010_RESOLUTION_B56, "",
            IT_010_CREATED_PRE, IT_010_UPDATED_PRE, IT_010_CLOSED_PRE]]
    _it2 = build_it(_it, T)
    assert _it2[1][8] == "OPEN" and _it2[1][12] == IT_010_RESOLUTION_B57 \
        and _it2[1][15] == T and _it2[1][16] == "" \
        and _it2[1][3].endswith(IT_010_DESC_NOTE) and len(_it2) == 2
    try:
        build_it(_it2, T)
        sys.exit("SELF-TEST FAIL: the spent IT reopen accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = [r[:] for r in _it]
    _bad[1][8] = "RESOLVED"
    try:
        build_it(_bad, T)
        sys.exit("SELF-TEST FAIL: the wrong-status IT reopen accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = [r[:] for r in _it]
    _bad[1][12] = "drifted-resolution"
    try:
        build_it(_bad, T)
        sys.exit("SELF-TEST FAIL: the wrong-resolution IT reopen accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = [r[:] for r in _it]
    _bad[1][3] = _bad[1][3] + IT_010_DESC_NOTE
    try:
        build_it(_bad, T)
        sys.exit("SELF-TEST FAIL: the note-spent IT reopen accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # PT/BT builders (positive + duplicate negatives)
    _pt2 = build_pt([["h"] * 15, ["P09-B56"] + ["y"] * 14], T)
    assert _pt2[2][0] == BATCH and _pt2[2][1] == "P09" \
        and _pt2[2][6] == "COMPLETED" and _pt2[2][12] == T
    try:
        build_pt(_pt2, T)
        sys.exit("SELF-TEST FAIL: the duplicate PT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bt2 = build_bt([["h"] * 16, ["P09-B56", "MOD-011"] + ["y"] * 14])
    assert _bt2[2][0] == BATCH and _bt2[2][1] == "MOD-011" \
        and _bt2[2][10] == "COMPLETED"
    try:
        build_bt(_bt2)
        sys.exit("SELF-TEST FAIL: the duplicate BT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ck builder (positive + drifted/moved-batch/missing-predecessor negatives)
    _ck = {"notes": "前文" + PREV2_CK_PREFIX + "中段" + CK_B56_PREFIX,
           "last_session_id": PREV_SESSION, "status": MF_STATUS,
           "current_phase": MF_STATUS, "current_batch_id": "P09-B56",
           "current_module_id": "MOD-011", "last_completed_task_id": "P09-B56",
           "last_checkpoint_time": PREV_ANCHOR,
           "next_session_plan": CK_B56_NEXT_PLAN,
           "open_issue_ids": list(EXPECTED_OPEN_IDS)}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), T)
    assert _ck2["last_session_id"] == SESSION \
        and _ck2["current_batch_id"] == BATCH \
        and _ck2["last_completed_task_id"] == BATCH \
        and _ck2["status"] == MF_STATUS \
        and _ck2["next_session_plan"] == CK_B57_NEXT_PLAN \
        and _ck2["open_issue_ids"] == EXPECTED_OPEN_IDS + ["ISSUE-P07-010"] \
        and CK_B57_PREFIX in _ck2["notes"] and PREV2_CK_PREFIX in _ck2["notes"]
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
    _bad["open_issue_ids"] = EXPECTED_OPEN_IDS + ["ISSUE-P07-010"]
    try:
        build_ck(_bad, T)
        sys.exit("SELF-TEST FAIL: the already-open-issue ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # mf writer (positive + spent + wrong-status + missing-predecessor negatives)
    _mf = {"status": MF_STATUS, "binary_id": BINARY_ID,
           "notes": "lead" + PREV2_MF_PREFIX + "mid" + MF_B56_PREFIX}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), T)
    assert _mf2["status"] == MF_STATUS and _mf2["binary_id"] == BINARY_ID \
        and _mf2["notes"].endswith(MF_B57_NOTE)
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
           + [PREV_ANCHOR, "tail" + SNAP172_FOLLOW + SNAP173_FOLLOW
              + SNAP174_FOLLOW + SNAP175_FOLLOW],
           [VR_TAIL_PREV] + ["x"] * 15]
    _vr2 = build_vr(_vr, T)
    assert _vr2[1][14] == T and _vr2[1][15].endswith(SNAP176_FOLLOW)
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
    # the IT resolution pre-pin must equal the live CSV bytes (the mechanical
    # extraction contract) — dual-state: post-transaction the row carries the
    # errata resolution instead
    _it_live = common.read_csv(f"{ROOT}/{IT}")
    _i010l = [x for x in _it_live[1:] if x and x[0] == "ISSUE-P07-010"][0]
    _ar_live = common.read_csv(f"{ROOT}/{REG}")
    _post_live = bool(_ar_live) and _ar_live[-1] and _ar_live[-1][0] == SELF_ART
    if _post_live:
        assert _i010l[12] == IT_010_RESOLUTION_B57, \
            "SELF-TEST FAIL: the post-state ISSUE-P07-010 resolution drifted"
    else:
        assert _i010l[12] == IT_010_RESOLUTION_B56, \
            "SELF-TEST FAIL: IT_010_RESOLUTION_B56 != the live ISSUE-P07-010 resolution"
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
    assert len(set(P09_SHAPE_ALLOWLIST)) == len(P09_SHAPE_ALLOWLIST) == 78, \
        "SELF-TEST FAIL: duplicate allowlist entries or the 78-entry face drifted"
    try:
        common.scan_new_record_texts("note with " + _synth_cred)
        sys.exit("SELF-TEST FAIL: the scan accepted a credential")
    except SystemExit as e:
        if "credential scan" not in str(e):
            raise
    scan_clean = ["clean text", CK_B57_NOTE, MF_B57_NOTE, BT_NOTE, PT_B57_NOTE,
                  IT_010_RESOLUTION_B57, IT_010_DESC_NOTE, SELF_DESC,
                  SH_ROW_WORK.replace("{T}", T), VR_ROWS_SPEC[0][5]]
    for s in scan_clean:
        assert not common.CRED_RE.search(s) and not common.cred_shape_hits(s), \
            "SELF-TEST FAIL: a record text trips the §12 scan"
    print("SELF-TEST PASS: the P09-B57 face — the registry builder appends only "
          "the self row (zero file bumps; the 0244/0251 pins untouched) "
          "refusing the spent state; the IT reopen builder flips ISSUE-P07-010 "
          "CLOSED->OPEN in place (errata resolution + description note + "
          "closed_at cleared) refusing spent/wrong-status/wrong-resolution/"
          "note-spent states; the PT/BT/ck/mf/sh/vr builders pass the "
          "synthetic positives and refuse spent/drifted/duplicate states "
          "(ck re-adds ISSUE-P07-010 to open_issue_ids with the 2-hop "
          "paragraph guards and the 14->15 sync); the deliverable sweep passes "
          "on the live bytes at either plane state; the B56 resolution "
          "pre-pin equals the live CSV bytes; CK/MF/BT/PT/VR/IT/SH/FP/MT/MM/"
          "REG live byte-round-trips; the MOD-040.json serialization caliber "
          "pinned; sec.12 boundary positives/negatives with all 78 allowlist "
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
