#!/usr/bin/env python3
"""P07-B53 MOD-039 收官批（R4M，import p07_register_common；直系前继=R4L）。

P07 重建收官轮（S-20261216-005）：main.main 族 6 业务函数 R01→R06（业务分母
700/700 收官）+logger 构造器复原随波 bump+MM 30 模块状态校正+整合债开行。

交付面：
  A. FP main.main 族 6 业务行 R01→R06：FUNC-0xea9700（main.main 17 步装配链）/
     0xeaa280（main.main.func1：ListenAndServe goroutine，ErrServerClosed 静默、
     其余 err Fatal）/0xeaa0a0（func2：10s Shutdown）/0xea9da0（func3：Db 双槽
     dbw→dbr 关闭序，db.Repo 断言）/0xea9c20（func4：Cache）/0xeaa440（func9：
     Sync）。符号名按 function_master 盘面权威名归位（FM：0xea9c20=func4、
     0xea9da0=func3、0xeaa0a0=func2、0xeaa280=func1）。前置断言逐列钉死盘面
     R01 面（c13 五 P06 锚/c14 P06-B14 注记全文）。业务分母机械断言：
     function_master PROJECT_BUSINESS 恰 700，轮前非 R06 恰=main 族 6、轮后清零
     （FM code_category 列，无 module 列故以全表业务类承载 30 模块分母）。
  B. FP 4 THIRD_PARTY 行照录注记（状态不动 R00，非分母）：
     0xeaa560=main.main.WithField.func5/0xeaa500=WithTimeLayout.func6/
     0xeaa5e0=WithInfoLevel.func7/0xeaa4a0=WithSentry.func8——内联展开链名直证
     原始 logger 构造器内联进 main.main，语义经 0305 v2 构造器复原交付。
  C. 两 out-of-band 随波 bump（行留旧版 pin、盘面字节=主会话终态，轮前裸验证器
     drift 恰={0305,0309}，同 R4L 0309 模式）：
     - ART-P07-0305 v1→v2：logger.go +WithField/WithTimeLayout 两构造器（盘面
       sha=35edef61… 主会话终字节）；
     - ART-P07-0309 v4→v5：context_test.go B52 外审 LOW 整形——尾部冗余
       releaseContext(cc2) 删除（盘面 sha=59a499bc… 主会话终字节）。
  D. MM 30 模块 READY→COMPLETED 校正（除 MOD-039/040 外全部 READY 行；
     P05-012 v6→v7 事务内 bump，B44 状态校正先例；module_tasks 盘面已全 40
     COMPLETED，本对齐 MM）+MT MOD-039 收官注记（status 已 COMPLETED 不动）。
  E. IT 两笔（本轮入触碰面）：新开 ISSUE-P07-011（stub→real 整合债两项：
     middleware 测试消费 gin_core.SetObserver 桩独有符号 build FAIL +
     TestSetWebRouterStartupIntegration 撞真 core.go:176 PrometheusOpts.AppName
     校验——均 P09 收口；related_function_ids 留空：派发单所列 FUNC-0xeaa9700
     不在盘面，可空列从实不留伪锚）+ISSUE-P07-010 处置注记（desc 尾注追加，
     status 保持 OPEN、resolution 留空、updated_at 随轮）。checkpoint
     open_issue_ids 与 IT OPEN 集合盘面精确同步（15==15 实证），新 OPEN 行随轮
     入册。
  F. 新产物 4 行+自注册：ART-P07-0333（app main.go）/0334（db.go 纯类型包）/
     0335（app main_test.go）/0336（reports/p07_module_overview.md）——四文件
     主会话终字节 sha 钉死，脚本前置断言盘面一致；0337=本脚本。
  G. B52 外审 PASS 判定折叠（review-pass-folds-into-next-round 先例），两项 LOW
     随波落档（cc2 整形=0309 v5；w9_probe 29 脚本 env 参数化=VR 239 实录）。

app 侧门禁说明：main 包 build/vet/plain 10.10s/-race 11.21s+5 翻转全抓红在
harness b53main 合成模块树（app 真包+replace 真实 go-lego）由主会话实录，记 VR
VAL-P07-232..236；终门不含 app——app 全模块构建属 P09 go.sum 阻塞面，合成树
非本脚本事务可复跑面，如实披露。

§12 披露：main_test.go 含 5 个 Go 测试函数名形状串（Test+大小写+数字≥24 字符形），
走 scan_new_files extra_exclude 白名单（R4H W12_SHAPE_ALLOWLIST 冻结面先例）；
新记录文本零命中，白名单常量在本脚本内披露。

登记（事务，import p07_register_common，锚点=ANCHOR 常量）：FP 6+4 行注记随轮
（P02-002 v91→v92 事务内重钉）+BT +P07-B53（开批收口同轮，B22/R3/B50/B51/B52
先例）+SH +S-20261216-005（functions_completed=6）+CK notes/plan
（current_batch_id/last_completed=P07-B53；open_issue_ids+ISSUE-P07-011）+
MF 尾注+VR +VAL-P07-232..240+快照 036 v171→v172（4228 行，bump 前置于快照）。

零触碰：FP 其余行、MT 仅 MOD-039 行、MM 仅 30 READY 行（status+notes 两列）、
IT 仅 010 注记列+新行、EVREG（788）、PT（126）、FM、AGENTS.md、original/、历史
脚本（r4e..r4l）、冻结面 0226 v7、0310-0319、0284/0293/0301、0294 v13（MOD-040
映射本轮零触碰）、router v5、reconstruction 其余生产代码（logger.go 与
context_test.go 为 out-of-band 已在终态，本脚本只重钉登记行不改字节）。

严禁与 verify/self-test 并发（--test-refusal 临时改写 REG/CK 同理）。rc 直判
不走管道。事务=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言。

Usage: p07_dirrect_r4m_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify
"""
import hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common
from p06_txn import snapshot_gate

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])

BATCH = "P07-B53"
TASK = "P07-B53"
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

SCRIPT_REL = "automation/scripts/p07_dirrect_r4m_register.py"
SELF_ART = "ART-P07-0337"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
MM_ROW_ART = "ART-P05-012"
SESSION = "S-20261216-005"
ANCHOR = "2026-12-16T19:00:00Z"
PREV_SESSION = "S-20261216-004"
PREV_ANCHOR = "2026-12-16T17:00:00Z"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

MAIN_GO = "reconstruction/app/main.go"
DB_GO = "reconstruction/app/internal/pkg/db/db.go"
MAIN_TEST_GO = "reconstruction/app/main_test.go"
OVERVIEW_MD = "reports/p07_module_overview.md"
LOGGER_GO = "reconstruction/go-lego/pkg/logger/logger.go"
CTX_TEST = "reconstruction/go-lego/gin-core/context_test.go"
FROZEN_TEST = "reconstruction/app/internal/router/middleware/middleware_handlers_test.go"
MOD040 = "analysis/reconstruction/source_mapping/MOD-040.json"

# 主会话实测的交付面/out-of-band 终字节 sha（脚本前置断言盘面一致）
SHA_LOGGER_GO = "35edef61239b2d43bba4c60b15b42c33b58a043a1d160658135e05404089ab1d"
SHA_CTX_TEST = "59a499bcfb33f0010870573498b35d9e4340b1ab6b257221f179acee9219da89"
SHA_MAIN_GO = "995c0a06d5bf1faec1053634b742ce4171815154c15fa9d6a7fefa5bb5b4684f"
SHA_DB_GO = "c3894c7e9da3c111f3ef6dcdeca1456e28f7ded51c04ca13390a0c3427448494"
SHA_MAIN_TEST_GO = "53200351d9bc5f2e76505e39b50f3e948109c12f3e386aaaae813ba7c10ad42c"
SHA_OVERVIEW = "e576084c5be2b1f050fe538aeeff53b17c28e3d83ad1e04e0960a9b0e987f277"

REG_ROWS_PRE = 4223
REG_TAIL_PREV = "ART-P07-0332"
FINAL_ROWS = 4228          # +0333..0336 + 0337 self
SH_ROWS_PRE = 213
SH_ROWS_FINAL = 214
VR_ROWS_PRE = 246
VR_TAIL_PREV = "VAL-P07-231"
BT_ROWS_PRE = 52
IT_ROWS_PRE = 114          # 盘面实核（派发单 115 有误，从盘面）
IT_ROWS_FINAL = 115
EVREG_ROWS = 788
PT_ROWS = 126
FP_R06_PRE = 969
FP_R06_FINAL = 975         # +6
FM_BUSINESS_TOTAL = 700
MM_ROWS = 40
MT_ROWS = 40
MM_READY_PRE = 30

# main.main 族 6 业务行（地址序；符号名按 FM 盘面权威名，见 FP_NOTES_B53）
BIZ_ADDR = ("FUNC-0xea9700", "FUNC-0xea9c20", "FUNC-0xea9da0", "FUNC-0xeaa0a0",
            "FUNC-0xeaa280", "FUNC-0xeaa440")
BIZ_SET = frozenset(BIZ_ADDR)
TP_FIDS = ("FUNC-0xeaa560", "FUNC-0xeaa500", "FUNC-0xeaa5e0", "FUNC-0xeaa4a0")
TP_SET = frozenset(TP_FIDS)

FP_C13_PRE = {
    "FUNC-0xea9700": "ART-P06-1965;ART-P06-1966;ART-P06-1967;ART-P06-1968;ART-P06-1969",
    "FUNC-0xea9c20": "ART-P06-1970;ART-P06-1971;ART-P06-1972;ART-P06-1973;ART-P06-1974",
    "FUNC-0xea9da0": "ART-P06-1975;ART-P06-1976;ART-P06-1977;ART-P06-1978;ART-P06-1979",
    "FUNC-0xeaa0a0": "ART-P06-1980;ART-P06-1981;ART-P06-1982;ART-P06-1983;ART-P06-1984",
    "FUNC-0xeaa280": "ART-P06-1985;ART-P06-1986;ART-P06-1987;ART-P06-1988;ART-P06-1989",
    "FUNC-0xeaa440": "ART-P06-1990;ART-P06-1991;ART-P06-1992;ART-P06-1993;ART-P06-1994",
}
FP_C13_ADD = {fid: "；ART-P07-0333;ART-P07-0335" for fid in BIZ_ADDR}
FP_C13_ADD["FUNC-0xea9da0"] = "；ART-P07-0333;ART-P07-0334;ART-P07-0335"
FP_C14_PRE = ("P06-B14：main 十函数 F06（main.main 启动链+func1 ListenAndServe+func2 HTTP 优雅关闭"
 "+func3/func4 空转（Server Db/Cache 恒 nil）如实落档+func9 Sync+4 个 sync/atomic.Pointer"
 "[net/http.response] stdlib 泛型实例 ISSUE-P06-054）；R02+ 留 P07")
TP_C13_PRE = "ART-P02-001;ART-P02-002;ART-P02-003;ART-P02-004"
TP_C13_ADD = "；ART-P07-0333;ART-P07-0305"

FP_NOTES_B53 = {
    "FUNC-0xea9700": ("；【S-20261216-005 波B53】main.main 17 步装配链 R06（configs.Init→domain fmt→cnf duffcopy→"
        "NewJSONLogger 四构造器→defer func9→router.NewHTTPServer→:8001→go func1→hook.Close func2/3/4）；"
        "harness b53main 门禁绿+5 翻转全抓红 sha 逐位还原；锚 ART-P07-0333/0335"),
    "FUNC-0xeaa280": ("；【S-20261216-005 波B53】main.main.func1 R06：ListenAndServe goroutine，ErrServerClosed 静默、"
        "其余 err Fatal 收尾；harness b53main 门禁绿+5 翻转全抓红 sha 逐位还原；锚 ART-P07-0333/0335"),
    "FUNC-0xeaa0a0": ("；【S-20261216-005 波B53】main.main.func2 R06：10s 超时 Shutdown 优雅关闭（err Error/成功 Info）；"
        "harness b53main 门禁绿+5 翻转全抓红 sha 逐位还原；锚 ART-P07-0333/0335"),
    "FUNC-0xea9da0": ("；【S-20261216-005 波B53】main.main.func3 R06：Db 双槽 dbw→dbr 关闭序（db.Repo 类型断言 nil 守卫，"
        "ART-P07-0334 纯类型包）；harness b53main 门禁绿+5 翻转全抓红 sha 逐位还原；锚 ART-P07-0333/0335"),
    "FUNC-0xea9c20": ("；【S-20261216-005 波B53】main.main.func4 R06：Cache 关闭（nil 守卫）；harness b53main 门禁绿"
        "+5 翻转全抓红 sha 逐位还原；锚 ART-P07-0333/0335"),
    "FUNC-0xeaa440": ("；【S-20261216-005 波B53】main.main.func9 R06：logger.Sync defer 收尾；harness b53main 门禁绿"
        "+5 翻转全抓红 sha 逐位还原；锚 ART-P07-0333/0335"),
}

_FP_GEN_TMPL = ("；【S-20261216-005 波B53 照录】内联展开链名 {chain} 直证原始 logger 构造器 {ctor} 内联进 main.main"
 "（优化器内联后无独立符号），闭包本体=选项装配闭包；语义经 0305 v2 构造器复原交付（ART-P07-0333 main.go 调用面）；"
 "THIRD_PARTY 非分母，R00 照录")
FP_NOTES_B53_GEN = {
    "FUNC-0xeaa560": _FP_GEN_TMPL.format(chain="main.main.WithField.func5", ctor="WithField"),
    "FUNC-0xeaa500": _FP_GEN_TMPL.format(chain="main.main.WithTimeLayout.func6", ctor="WithTimeLayout"),
    "FUNC-0xeaa5e0": _FP_GEN_TMPL.format(chain="main.main.WithInfoLevel.func7", ctor="WithInfoLevel"),
    "FUNC-0xeaa4a0": _FP_GEN_TMPL.format(chain="main.main.WithSentry.func8", ctor="WithSentry"),
}

CK_W9_PREFIX = " MOD-040 wave9（S-20261216-004）："
W9_CK_NEXT_PLAN = ("①B52（S-20261216-004）外审复审回传——复审范围=W9 三 .eq 再生折叠+midParse 追补+MT/MM 收口；"
                   "②MOD-040 收口后 P07 模块总览核对；③ISSUE-P07-010 处置跟进；④OPEN issues 维持")
MF_W9_PREFIX = " Wave9 closing (S-20261216-004, R4L, batch P07-B52):"
SNAP171_FOLLOW = "；executed_at 跟随 v171 快照（P07-B52 波9收口轮）"
SNAP171_DESC = ("VAL-P06-002 验证记录（v171：P07-B52 MOD-040 W9 收口（S-20261216-004）="
  "ART-P07-0329..0331 新行（w9_eq_evidence.md/instruction_comparison.md/w9_eq_orig_disasm.jsonl）"
  "+ART-P07-0294 v13（+3 W9 .eq+1 midParse 追补，257→261）+FP 3 行 R06 ART-P02-002 v91+ART-P05-012 v6"
  "（MM MOD-040 COMPLETED）+ART-P07-0309 v4（context_test.go 抖动整改 bump）+BT +P07-B52+MT status→COMPLETED"
  "（波7注记补录）+SH S-20261216-004+CK notes/plan+MF 尾注+VR 新增 VAL-P07-225..231+ART-P07-0332 r4l 自注册）"
  "后最终文件集重生成，行数=4223=提交树登记行数，"
  "与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")

CK_W53_PREFIX = " P07 收官批（S-20261216-005）："
CK_W53_NOTE = (" P07 收官批（S-20261216-005）：main.main 族 6 函数 R01→R06（业务 700/700 收官）——main.go 17 步装配链"
 "+func1 ErrServerClosed 静默+Fatal/func2 10s Shutdown/func3 Db 双槽 dbw→dbr/func4 Cache/func9 Sync；db.Repo 纯类型包"
 "随轮交付（ART-P07-0334）；logger WithField/WithTimeLayout 构造器复原（0305 v2，pclntab 内联链名直证，捕获亲读）；"
 "THIRD_PARTY func5..8 四行 R00 照录注记（非分母）；B52 外审 PASS 折叠+两项 LOW 随波落档（cc2 双 release 整形 0309 v5"
 "+w9_probe 29 脚本 env 参数化）；MM 30 模块 READY→COMPLETED 校正（脚本断言 PROJECT_BUSINESS 700 仅 main 6 非 R06 且"
 "本轮清零；B44 先例）+MT MOD-039 收官注记；IT 两笔：+ISSUE-P07-011（整合债：middleware SetObserver build FAIL+"
 "TestSetWebRouterStartupIntegration panic，挂 P09）+ISSUE-P07-010 处置注记（保持 OPEN）；登记（R4M 脚本 "
 "ART-P07-0337）：0333..0336 新行+0305 v2+0309 v5+P05-012 v7+P02-002 v92+BT +P07-B53+SH 本行+CK+MF+VR "
 "VAL-P07-232..240+快照 036 v172（§12 零命中——main_test.go 五个测试函数名形状串走 extra_exclude 白名单，R4H W12 "
 "冻结面先例）；轮前裸验证器 drift={0305,0309}（两 out-of-band 面）；app 侧门禁在 harness b53main 合成树实录"
 "（go.sum P09 阻塞不在终门）")

W53_CK_NEXT_PLAN = ("①B53（S-20261216-005）外审复审回传——复审范围=main.main 族落码+logger 构造器复原+两项 LOW 落档+"
 "ISSUE-P07-011 开行；②P07 阶段收口评估（业务 700/700+MOD-040 261/261 全收官，待业主宣告）；③ISSUE-P07-010/011 "
 "等 OPEN 项挂 P09 跟进；④OPEN issues 维持")

MF_W53_PREFIX = " Wave53 closing (S-20261216-005, R4M, batch P07-B53):"
MF_W53_NOTE = (" Wave53 closing (S-20261216-005, R4M, batch P07-B53): the main.main family closes the business "
 "denominator at 700/700 - 6 functions R06 (main.go 17-step assembly chain + func1 ListenAndServe goroutine with "
 "the ErrServerClosed silence and Fatal tail / func2 10s Shutdown / func3 Db dual-slot dbw->dbr close order via "
 "the db.Repo type-only package ART-P07-0334 / func4 Cache close / func9 logger.Sync defer); logger WithField/"
 "WithTimeLayout constructors restored per the inline-chain evidence (0305 v2, pclntab inline-expansion chain "
 "names main.main.WithField.func5/6 direct-proving the source-level constructors, captured reads); THIRD_PARTY "
 "func5..8 recorded verbatim at R00 (non-denominator); the B52 external-review PASS verdict folded with the two "
 "LOW items landed in-wave (cc2 double-release shaping 0309 v5 + w9_probe 29 scripts env-parameterized); MM 30 "
 "modules READY->COMPLETED correction (the script asserts PROJECT_BUSINESS 700 had exactly the 6 main functions "
 "non-R06 pre-round and zero post-round, B44 precedent) + MT MOD-039 closing note; ISSUE-P07-011 opened (two "
 "stub->real integration debts: middleware SetObserver build FAIL + TestSetWebRouterStartupIntegration hitting "
 "the real core.go:176 PrometheusOpts.AppName validation, P09 follow-up) + ISSUE-P07-010 disposition note (stays "
 "OPEN); app-side gates recorded in the harness b53main composite tree (go.sum P09 blocker, out of the terminal "
 "gate); VR VAL-P07-232..240; snapshot 036 v172; batch P07-B53 opened-and-closed same round.")

MT_PRE_TAIL = "待外部复审事项随 P06 阶段跟进"
MT_W53_NOTE = ("；【S-20261216-005 P07-B53】P07 重建收官：main.main 族 6 函数 R06（业务 700/700；main.go 17 步装配链"
 "+func1..4/9；harness b53main 门禁绿+5 翻转全抓红；db.Repo 纯类型包随轮交付）")

MM_NOTE_B53 = ("；【S-20261216-005 P07-B53】业务分母全交付（700/700），模块重建收官（B44 状态校正先例对齐 module_tasks）")

IT_NOTE_010 = ("；【S-20261216-005 处置注记】保持 OPEN 挂 P09 真框架集成验证（proposed_solution 既定：补测试同步原语由外审"
 "定夺；生产路由未接线，-race 面构建标志隔离在案）")
ISSUE_011_TITLE = "stub→real 替换面整合债两项（B53 harness 发现）"
ISSUE_011_DESC = ("①middleware middle_process_retrieval_w44b_test.go 消费 gin_core.SetObserver（B44 harness_bridge.go "
 "桩独有符号，真核心无——build FAIL）②TestSetWebRouterStartupIntegration panic「Prometheus Opts.AppName Can't Be "
 "Empty」（真 core.go:176 校验，测试 gin_core.New 未传 Prometheus 选项；桩时代无校验曾绿——B51 PrometheusOpts 面引入）")
ISSUE_011_SOLUTION = "P09 替换真模块时收口：SetObserver 消费改真核心观测面或测试隔离面；集成测试补 PrometheusOpts"


def issue_011_row(T):
    return ["ISSUE-P07-011", "INTEGRATION_DEBT", ISSUE_011_TITLE, ISSUE_011_DESC,
            "", "MOD-010", "LOW", "MEDIUM", "OPEN", SESSION, "false",
            ISSUE_011_SOLUTION, "", "", T, T, ""]


BT_NAME = "MOD-039 P07 收官：main.main 族 6 函数 R06（业务 700/700）"
BT_STRATEGY = ("main.main 17 步装配链+closure 族落码（R01→R06）；logger WithField/WithTimeLayout 构造器复原随波"
 "（0305 v2）；THIRD_PARTY func5..8 照录注记；MM 30 模块 COMPLETED 校正+IT 整合债开行；占位纪律=零占位")
BT_INPUTS = ("tracking/csv/function_progress.csv(ART-P02-002);analysis/function_reports/FUNC-0xea9700(ART-P06-1965);"
             "reconstruction/go-lego/pkg/logger/logger.go(ART-P07-0305)")
BT_OUTPUTS = ("reconstruction/app/main.go(ART-P07-0333);reconstruction/app/internal/pkg/db/db.go(ART-P07-0334);"
 "reconstruction/app/main_test.go(ART-P07-0335);reports/p07_module_overview.md(ART-P07-0336);"
 "tracking/csv/function_progress.csv(6 行 R06+4 行照录);tracking/csv/module_tasks.csv(MOD-039 收官注记);"
 "tracking/csv/module_master.csv(30 行 COMPLETED 校正);tracking/csv/issue_tracker.csv(ISSUE-P07-011+010 注记)")
BT_CRITERIA = ("业务分母机械断言（PROJECT_BUSINESS 700 轮前非 R06 恰 6→轮后 0）；harness b53main build+plain+-race+vet 绿；"
 "5 翻转全抓红 sha 逐位还原；§12 零命中（测试函数名白名单披露）；本批 --verify PASS")
BT_W53_NOTE = ("；P07-B53 收官批（S-20261216-005，R4M）：main.main 族 6 函数 R01→R06（开批+收口同轮，B22/R3/B50/B51/B52 "
 "先例）——main.go 17 步装配链+func1 ErrServerClosed 静默+Fatal/func2 10s Shutdown/func3 Db 双槽 dbw→dbr/func4 Cache/"
 "func9 Sync；db.Repo 纯类型包随轮交付（ART-P07-0334）；logger WithField/WithTimeLayout 构造器复原（0305 v2，内联链名"
 "直证）；THIRD_PARTY func5..8 四行 R00 照录注记（非分母）；B52 外审 PASS 折叠+两项 LOW 随波落档（cc2 整形 0309 v5+"
 "w9_probe env 参数化）；MM 30 模块 READY→COMPLETED 校正（业务 700/700）+MT MOD-039 收官注记；IT +ISSUE-P07-011"
 "（整合债两项）+ISSUE-P07-010 处置注记；门禁：harness b53main build/plain 10.10s/-race 11.21s/vet+5 翻转全抓红+"
 "§12 零命中（测试函数名白名单披露）；本批 --verify PASS")

VR_ENV_INREPO = "linux/python3 -I / go1.21.5；真仓直跑实测"
VR_ENV_HARNESS = "linux；harness b53main 合成模块树（app 真包+replace go-lego 真模块）真跑实测"
VR_ROWS_SPEC = (
    ("VAL-P07-232", "STATIC_CONSISTENCY", "ART-P07-0333",
     "harness b53main app 构建门禁（main 包真编译）",
     "rc=0", "go build rc=0 实录（main 包真编译）", "", VR_ENV_HARNESS),
    ("VAL-P07-233", "UNIT_TEST", "ART-P07-0335",
     "main 包 plain 测试（10 测试组）",
     "10/10 测试组 ok", "ok main 10.10s 实录（plain 全绿）", "ok", VR_ENV_HARNESS),
    ("VAL-P07-234", "UNIT_TEST", "ART-P07-0335",
     "main 包 -race 测试",
     "ok", "ok main 11.21s 实录（-race）", "ok", VR_ENV_HARNESS),
    ("VAL-P07-235", "STATIC_CONSISTENCY", "ART-P07-0333",
     "main 包 go vet",
     "rc=0", "go vet rc=0 实录", "", VR_ENV_HARNESS),
    ("VAL-P07-236", "UNIT_TEST", "ART-P07-0335",
     "反假绿 5 翻转（终字节：ErrServerClosed 静默摘除/func3 nil 守卫/dbw→dbr 序/func4 nil 守卫/func2 分支）",
     "5/5 抓红+sha256 逐位还原", "5/5 全抓红实录+sha256 逐位还原对账（flips log b53-flips.log）", "caught",
     VR_ENV_HARNESS),
    ("VAL-P07-237", "UNIT_TEST", "ART-P07-0305",
     "go-lego pkg/logger plain（0305 v2 面）+gin-core -race（0309 v5 面）",
     "plain ok+-race ok", "pkg/logger plain ok 实录+gin-core -race -count=1 ok 实录（QIHOO_IDC=dev）", "ok",
     VR_ENV_INREPO),
    ("VAL-P07-238", "STATIC_CONSISTENCY", SELF_ART,
     "§12 凭据面扫描（本轮全部新文本+新文件）",
     "零命中", "scan_new_files+scan_new_record_texts 零命中实录（main_test.go 五个 Go 测试函数名形状串走 "
     "extra_exclude 白名单——R4H W12_SHAPE_ALLOWLIST 冻结面先例，白名单常量在本脚本披露）", "", VR_ENV_INREPO),
    ("VAL-P07-239", "STATIC_CONSISTENCY", "ART-P07-0309",
     "B52 外审两项 LOW 落档实证",
     "cc2 整形后 -race 绿；w9_probe 29 脚本语法全过",
     "gin-core -race ok 实录（cc2 双 release 整形后）+validation/w9_probe 29 脚本 py 语法检查全过实录", "",
     VR_ENV_INREPO),
    ("VAL-P07-240", "UNIT_TEST", "ART-P07-0333",
     "整合债复现实录（ISSUE-P07-011 两项）",
     "两项均复现", "middleware middle_process_retrieval_w44b_test.go 消费 SetObserver build FAIL 实录+"
     "TestSetWebRouterStartupIntegration panic「Prometheus Opts.AppName Can't Be Empty」caught 实录（marker=caught）",
     "caught", VR_ENV_HARNESS),
)

SELF_DESC = ("P07-B53 收官批登记脚本（R4M，import p07_register_common）：①FP main.main 族 6 业务行 R01→R06（业务分母 "
 "700/700 收官：PROJECT_BUSINESS 断言轮前非 R06 恰 main 族 6→轮后 0）+THIRD_PARTY func5..8 四行 R00 照录注记"
 "（非分母）；②out-of-band 双面随波 bump：0305 v2（logger WithField/WithTimeLayout 构造器复原，pclntab 内联链名直证）"
 "+0309 v5（B52 外审 LOW cc2 双 release 整形）——行留旧版 pin、盘面=主会话终字节，轮前裸验证器 drift 恰={0305,0309}；"
 "③MM 30 模块 READY→COMPLETED 校正（P05-012 v6→v7 事务内 bump，B44 先例；module_tasks 盘面已全 40 COMPLETED）+MT "
 "MOD-039 收官注记；④IT 两笔：+ISSUE-P07-011（stub→real 整合债两项挂 P09）+ISSUE-P07-010 处置注记（保持 OPEN；"
 "checkpoint open_issue_ids 随轮同步）；⑤新产物 0333..0336（app main.go/db.go/main_test.go+reports/"
 "p07_module_overview.md，主会话终字节 sha 钉死）+0337 自注册；FP 6+4 行注记随轮（P02-002 v91→v92）；BT +P07-B53"
 "（开批收口同轮）+SH S-20261216-005（functions=6）+CK notes/plan+MF 尾注+VR VAL-P07-232..240+快照 036 v171→v172"
 "（4228 行，bump 前置于快照）；⑥零触碰：FP 其余行/MT 仅 MOD-039 行/MM 仅 30 READY 行/IT 仅 010 注记+新行/EVREG/PT/"
 "FM/AGENTS.md/original/历史脚本/冻结面 0226 v7/0310-0319/0284/0293/0301/0294 v13/router v5/reconstruction 其余"
 "生产代码；⑦app 侧门禁在主会话 VR 实录（harness b53main 合成树：build/vet/plain 10.10s/-race 11.21s+5 翻转全抓红），"
 "终门不含 app（go.sum P09 阻塞，合成树非事务可复跑面，如实披露）；⑧核验面：公共 --self-test+本脚本 --self-test+"
 "--verify+裸验证器 4228 行+gofmt+go build+go test plain+-race+vet 顺序终门（严禁并发，rc 直判不走管道；"
    "vet ./pkg/logger 面按恰 2 条已知 lock-copy 基线警告接受——B48 披露基线，多一条少一条即 FATAL）；"
 "事务=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言；自带 --self-test/--verify")

SNAP172_FOLLOW = "；executed_at 跟随 v172 快照（P07-B53 收官轮）"
SNAP172_DESC = ("VAL-P06-002 验证记录（v172：P07-B53 收官（S-20261216-005）=ART-P07-0333..0336 新行（app main.go/"
 "db.go/main_test.go+reports/p07_module_overview.md）+ART-P07-0337 r4m 自注册+ART-P07-0305 v2（logger 两构造器 "
 "bump）+ART-P07-0309 v5（context_test cc2 整形 bump）+ART-P05-012 v7（MM 30 模块 COMPLETED 校正）+FP 6 行 R06+4 行"
 "照录 ART-P02-002 v92+BT +P07-B53+MT MOD-039 收官注记+SH S-20261216-005+CK notes/plan+MF 尾注+VR 新增 "
 "VAL-P07-232..240+IT +ISSUE-P07-011+010 处置注记）后最终文件集重生成，行数=4228=提交树登记行数，"
 "与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")

DESC_0333 = ("app main 入口重建（main.main 17 步装配链：configs.Init→domain→NewJSONLogger 四构造器→defer func9→"
 "router.NewHTTPServer→:8001→go func1→hook.Close func2/3/4；func1..4/9 closure 族落码）")
DESC_0334 = "db.Repo 纯类型包（Db 双槽关闭接口 DbrClose/DbwClose；main.main func3 断言面；二进制零函数载体）"
DESC_0335 = "main.main 族行为面测试（真 listener/subprocess 钉扎+closure 语义断言；反假绿 5 翻转对账面）"
DESC_0336 = ("P07 模块总览报告（40 模块交付面+业务分母 700/700+MOD-040 261/261 收官汇总；P09 移交清单+外审折叠）")

# §12 白名单：main_test.go 的 5 个 Go 测试函数名形状串（R4H W12_SHAPE_ALLOWLIST 冻结面先例；
# 新记录文本零命中，披露语不嵌字面量——本常量即披露载体）
W53_SHAPE_ALLOWLIST = (
    "TestFunc1ErrServerClosedSilence",
    "TestFunc1StartupErrFatal",
    "TestFunc2ShutdownDeadline",
    "TestFunc3DbCloseOrderAndMessages",
    "TestFunc4CacheCloseMessages",
)


# ------------------------------ FP builder ------------------------------------

def build_fp(fp_rows, T):
    """function_progress 6 business rows R01->R06 + 4 THIRD_PARTY rows recorded
    verbatim (R00 held, notes-column compound append only)."""
    out = [r[:] for r in fp_rows]
    idx = {r[0]: i for i, r in enumerate(out)}
    for fid in BIZ_ADDR:
        i = idx.get(fid)
        if i is None:
            sys.exit(f"FATAL: function_progress: {fid} row missing")
        r = out[i]
        if r[2] != "R01_SOURCE_IDENTIFIED":
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} not at R01 ({r[2]!r})")
        if r[10] != "S-20261130-002":
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} last_session "
                     f"{r[10]!r} != S-20261130-002 (target spent)")
        if r[7] != "" or r[9] != "ANALYSIS_VERIFIED" or r[12] != "":
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} test/validation/"
                     f"blocker face drifted ({r[7]!r}/{r[9]!r}/{r[12]!r})")
        if r[11] != "2026-11-30T02:55:49Z":
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} last_updated drifted")
        if r[13] != FP_C13_PRE[fid]:
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} artifact_ids "
                     f"face drifted ({r[13][:40]!r}...)")
        if r[14] != FP_C14_PRE:
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} notes drifted "
                     "off the P06-B14 face")
        r[2] = "R06_IMPLEMENTED"
        r[7] = "UNIT_TEST_PASS"
        r[9] = "R06_VERIFIED"
        r[10] = SESSION
        r[11] = T
        r[13] = r[13] + FP_C13_ADD[fid] + FP_NOTES_B53[fid]
    for fid in TP_FIDS:
        i = idx.get(fid)
        if i is None:
            sys.exit(f"FATAL: function_progress: {fid} row missing")
        r = out[i]
        if r[2] != "R00_NOT_STARTED":
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} not at R00 ({r[2]!r})")
        if r[10] != "S-20261125-003":
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} last_session "
                     f"{r[10]!r} != S-20261125-003 (target spent)")
        if r[7] != "" or r[9] != "" or r[12] != "":
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} test/validation/"
                     f"blocker face drifted ({r[7]!r}/{r[9]!r}/{r[12]!r})")
        if r[13] != TP_C13_PRE:
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} artifact_ids face drifted")
        if r[14].strip():
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} notes not empty")
        r[13] = r[13] + TP_C13_ADD + FP_NOTES_B53_GEN[fid]
    return out

# ------------------------------ MT/MM/IT builders -----------------------------

def build_mt(mt_rows):
    """module_tasks MOD-039: note append only (status already COMPLETED)."""
    out = [r[:] for r in mt_rows]
    i = common.find_row(out, 0, "MOD-039", "mt-m39")
    r = out[i]
    if len(r) != 14:
        sys.exit(f"FATAL: mt: col mismatch (expected 14, got {len(r)})")
    if r[9] != "COMPLETED":
        sys.exit(f"PRE-WRITE REFUSAL: mt: MOD-039 status {r[9]!r} != 'COMPLETED' (drifted)")
    if MT_W53_NOTE in (r[13] or ""):
        sys.exit("PRE-WRITE REFUSAL: mt: MOD-039 already carries the B53 note")
    if not (r[13] or "").endswith(MT_PRE_TAIL):
        sys.exit(f"PRE-WRITE REFUSAL: mt: MOD-039 note tail drifted "
                 f"(want endswith {MT_PRE_TAIL[-40:]!r})")
    r[13] = r[13] + MT_W53_NOTE
    return out


def build_mm_all(mm_rows):
    """module_master: exactly the 30 READY rows flip to COMPLETED with the
    closing note; MOD-039 must already be COMPLETED."""
    out = [r[:] for r in mm_rows]
    i39 = common.find_row(out, 0, "MOD-039", "mm-m39")
    if out[i39][11] != "COMPLETED":
        sys.exit(f"PRE-WRITE REFUSAL: mm: MOD-039 status {out[i39][11]!r} != 'COMPLETED'")
    ready = [i for i, r in enumerate(out[1:], 1) if r and r[11] == "READY"]
    if len(ready) != MM_READY_PRE:
        sys.exit(f"PRE-WRITE REFUSAL: mm_all: {len(ready)} READY rows != {MM_READY_PRE} "
                 "(target spent or drifted)")
    for i in ready:
        r = out[i]
        if MM_NOTE_B53 in (r[15] or ""):
            sys.exit(f"PRE-WRITE REFUSAL: mm_all: {r[0]} already carries the B53 note")
        r[11] = "COMPLETED"
        r[15] = (r[15] or "") + MM_NOTE_B53
    return out


def build_it(it_rows, T):
    """issue_tracker: ISSUE-P07-010 disposition note (desc tail append, status
    OPEN held, resolution empty held, updated_at bumped) + the new
    ISSUE-P07-011 row."""
    out = [r[:] for r in it_rows]
    i = common.find_row(out, 0, "ISSUE-P07-010", "it-010")
    r = out[i]
    if len(r) != 17:
        sys.exit(f"FATAL: it: col mismatch (expected 17, got {len(r)})")
    if r[8] != "OPEN":
        sys.exit(f"PRE-WRITE REFUSAL: it: ISSUE-P07-010 status {r[8]!r} != 'OPEN'")
    if r[12] != "":
        sys.exit(f"PRE-WRITE REFUSAL: it: ISSUE-P07-010 resolution {r[12]!r} != ''")
    if IT_NOTE_010 in (r[3] or ""):
        sys.exit("PRE-WRITE REFUSAL: it: ISSUE-P07-010 already carries the B53 note")
    r[3] = (r[3] or "") + IT_NOTE_010
    r[15] = T
    return common.append_row(out, issue_011_row(T), want_tail_id="ISSUE-P07-010",
                             tag="it-011")

# ------------------------------ BT/CK/MF/SH -----------------------------------

def build_bt(bt_rows):
    row = [BATCH, "MOD-039", BT_NAME, BT_STRATEGY,
           ";".join(BIZ_ADDR), "6", "P2_MED", "P07-B52", "2", "2", "COMPLETED", SESSION,
           BT_INPUTS, BT_OUTPUTS, BT_CRITERIA, BT_W53_NOTE]
    assert len(row) == 16
    return common.append_row(bt_rows, row, want_tail_id="P07-B52", tag="bt-b53")


def build_ck(c, T):
    return common.checkpoint_update(
        c,
        {"last_session_id": SESSION,
         "last_checkpoint_time": T,
         "current_batch_id": BATCH,
         "last_completed_task_id": BATCH,
         "next_session_plan": W53_CK_NEXT_PLAN,
        },
        want={"status": "P07_IN_PROGRESS",
              "current_phase": "P07_IN_PROGRESS",
              "current_module_id": "MOD-040",
              "current_batch_id": "P07-B52",
              "last_completed_task_id": "P07-B52",
              "last_session_id": PREV_SESSION,
              "last_checkpoint_time": PREV_ANCHOR,
              "next_session_plan": W9_CK_NEXT_PLAN},
        notes_append=CK_W53_NOTE,
        notes_spent_marker=CK_W53_PREFIX,
        notes_guard_prefix=CK_W9_PREFIX,
        open_issue_add=("ISSUE-P07-011",),
        tag="ck")


def build_mf(m, T):
    return common.manifest_update(m, MF_W53_NOTE, MF_W53_PREFIX, MF_W9_PREFIX,
                                  status_expect=MF_STATUS_OK,
                                  binary_id_expect=BINARY_ID, tag="mf")


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-16",
           "P07-B53 收官批：main.main 族 6 函数 R06（业务 700/700 收官，P07 重建收官）",
           "P07", BATCH, ";".join(BIZ_ADDR),
           SH_ROW_WORK.replace("{T}", T), SH_ROW_ARTS, "6", "0", "1",
           "tracking/session/session_checkpoint.json", W53_CK_NEXT_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return common.append_row(sh_rows, row, want_tail_id=PREV_SESSION, tag="sh")

SH_ROW_WORK = ("p07_dirrect_r4m_register.py 生产（ART-P07-0337 自注册，快照 v172@4228 行 0 drift，锚点 {T}，"
 "bump 前置于快照）；①B53 交付：main.main 族 6 函数 R01→R06（main.go 17 步装配链+func1 ErrServerClosed 静默+Fatal/"
 "func2 10s Shutdown/func3 Db 双槽 dbw→dbr/func4 Cache/func9 Sync；db.Repo 纯类型包 ART-P07-0334 随轮交付）+logger "
 "WithField/WithTimeLayout 构造器复原（0305 v2，内联链名直证）+THIRD_PARTY func5..8 四行 R00 照录注记；②B52 两项 LOW "
 "随波落档（cc2 双 release 整形 0309 v5+w9_probe 29 脚本 env 参数化）；③MM 30 模块 READY→COMPLETED 校正（脚本断言 "
 "PROJECT_BUSINESS 700 轮前非 R06 恰 main 族 6 且本轮清零；B44 先例）+MT MOD-039 收官注记；④IT 两笔：+ISSUE-P07-011"
 "（整合债两项挂 P09）+ISSUE-P07-010 处置注记（保持 OPEN）；⑤门禁实录：harness b53main build/vet+plain 10.10s+-race "
 "11.21s+5 翻转全抓红 sha 逐位还原（flips log）；go-lego logger plain+gin-core -race 绿+§12 零命中（main_test.go 五个"
 "测试函数名形状串走 extra_exclude 白名单，R4H W12 先例）；⑥登记：0333..0336 新行+0337 自注册+0305 v2+0309 v5+P05-012 "
 "v7+P02-002 v92+BT +P07-B53+SH 本行+CK notes/plan+MF 尾注+VR VAL-P07-232..240+IT 两笔+快照 036 v172（4228 行）；"
 "⑦B52 外审 PASS 判定折叠在案；⑧严禁与 verify/self-test 并发")
SH_ROW_ARTS = ("ART-P07-0337（本脚本 REGISTRATION_SCRIPT）；ART-P07-0333（app main.go）；ART-P07-0334（db.go 纯类型包）；"
 "ART-P07-0335（app main_test.go）；ART-P07-0336（p07_module_overview.md）；ART-P07-0305 v2（logger 两构造器 bump）；"
 "ART-P07-0309 v5（context_test cc2 整形 bump）；ART-P05-012 v7（MM 30 校正）；ART-P02-002 v92（FP 字节重钉）；"
 "ART-P06-036 v172（快照重生成）；BT +P07-B53；issue_tracker +ISSUE-P07-011+010 处置注记；validation_results "
 "VAL-P07-232..240 九行")
SH_ROW_NOTES = ("开批+收口同轮（B22/R3/B50/B51/B52 先例）；app 侧门禁在 harness b53main 合成树实录（go.sum P09 阻塞，"
 "app 不入终门）；锚点 {T}；轮前裸验证器 drift={0305,0309}（两 out-of-band 面）；36/036 v172")


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i2 = common.find_row(out, 0, "VAL-P06-002", "VAL-P06-002")
    r2 = out[i2]
    if SNAP172_FOLLOW in r2[15]:
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v172 marker already present")
    if not r2[15].endswith(SNAP171_FOLLOW):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 not at the v171 tail")
    r2[14] = T
    r2[15] = r2[15] + SNAP172_FOLLOW
    prev = VR_TAIL_PREV
    for vid, vtype, art, name, exp, act, marker, env in VR_ROWS_SPEC:
        out = common.append_row(out, [vid, vtype, "ARTIFACT", art, name, env,
                                      BINARY_ID, "-", exp, act, "PASS", "-", "", art,
                                      T, "实测结果；真仓直跑"],
                                want_tail_id=prev, tag=f"vr-{vid}")
        prev = vid
    return out


# ------------------------------ registry --------------------------------------

def build_registry(ar0, T, blobs):
    """Two out-of-band bumps (0305 v1->v2, 0309 v4->v5) + the MM bump (v6->v7)
    + the FP bytes re-pin (v91->v92, FP already written inside the transaction)
    + four new deliverable rows + the self row."""
    out = [r[:] for r in ar0]
    out = common.bump_in_place_row(out, "ART-P07-0305", LOGGER_GO, T, blobs[LOGGER_GO],
                                   BUMP_SUFFIX_0305, "1", SESSION, tag="bump-0305")
    out = common.bump_in_place_row(out, "ART-P07-0309", CTX_TEST, T, blobs[CTX_TEST],
                                   BUMP_SUFFIX_0309, "4", SESSION, tag="bump-0309")
    out = common.bump_in_place_row(out, MM_ROW_ART, MM, T, blobs[MM],
                                   BUMP_SUFFIX_MMV7, "6", SESSION, tag="bump-mm")
    _fpidx = [i for i, rr in enumerate(out[1:], 1) if rr and rr[0] == FP_ROW_ART]
    if len(_fpidx) != 1:
        sys.exit(f"FATAL: {FP_ROW_ART} rows {len(_fpidx)} != 1")
    _r = out[_fpidx[0]]
    if _r[10] != "91":
        sys.exit(f"PRE-WRITE REFUSAL: {FP_ROW_ART} version {_r[10]!r} != 91")
    _r[8] = str(os.path.getsize(f"{ROOT}/{FP}"))
    _r[9] = common.sha256(f"{ROOT}/{FP}")
    _r[10] = "92"
    _r[11] = T
    _r[12] = SESSION

    def add(aid, rel, desc, fmt, atype, related):
        blob = open(f"{ROOT}/{rel}", "rb").read()
        out.append([aid, TASK, BATCH, "", "", atype, rel, fmt,
                    str(len(blob)), hashlib.sha256(blob).hexdigest(), "1", T,
                    SESSION, desc, "VERIFIED", related])
    add("ART-P07-0333", MAIN_GO, DESC_0333, "Go", "SOURCE_CODE",
        "ART-P07-0334;ART-P06-1965")
    add("ART-P07-0334", DB_GO, DESC_0334, "Go", "SOURCE_CODE", "ART-P07-0333")
    add("ART-P07-0335", MAIN_TEST_GO, DESC_0335, "Go", "TEST_CODE",
        "ART-P07-0334;ART-P06-1965")
    add("ART-P07-0336", OVERVIEW_MD, DESC_0336, "MARKDOWN", "EVIDENCE",
        "ART-P07-0294;ART-P07-0337")
    out = common.append_registry_row(out, common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P07-0332"), tag="reg-0337")
    return out


BUMP_SUFFIX_0305 = ("；v2（S-20261216-005 波B53 随波）：+WithField/WithTimeLayout 两构造器——pclntab 内联展开链名 "
 "main.main.WithField.func5/6 直证原始源级构造器（优化器内联后无独立符号），捕获亲读（0xeaa560 key domain "
 "0x10eff62/6+值双字；0xeaa500 0x1101b39/19）；main.go 调用面闭合")
BUMP_SUFFIX_0309 = ("；v5（S-20261216-005 波B53 随波）：B52 外审 LOW 整形——TestNewContextPanicAssertShape 尾部冗余 "
 "releaseContext(cc2) 删除（sawLive 循环前已 release，双 Put 语义修复；封闭池 drain 设计下零跨测试影响，纯测试卫生）")
BUMP_SUFFIX_MMV7 = ("；v7（P07-B53/S-20261216-005）：30 模块 status READY→COMPLETED（module_tasks 全 40 COMPLETED 对齐；"
 "30 模块业务分母逐一核验全 R06——脚本断言 PROJECT_BUSINESS 700 轮前非 R06 恰 main 族 6 且本轮清零；B44 状态校正先例）"
 "+notes 随动")

# ------------------------- delivered-plane checks ------------------------------

def business_non_r06(fp_byid):
    """PROJECT_BUSINESS rows off R06 (the mechanical 30-module denominator
    face; FM carries no module column, the full business class carries it)."""
    fm = common.read_csv(f"{ROOT}/{FM}")
    common.assert_cols(fm, 24, "function_master(findings)")
    biz = [r[0] for r in fm[1:] if r and r[9] == "PROJECT_BUSINESS"]
    if len(biz) != FM_BUSINESS_TOTAL:
        sys.exit(f"FATAL: business denominator {len(biz)} != {FM_BUSINESS_TOTAL}")
    return {f for f in biz if fp_byid.get(f, ["", "", ""])[2] != "R06_IMPLEMENTED"}


def deliverable_findings():
    """Dual-state mechanical sweep. Pre-state (MM READY=30): the 6 business FP
    rows at the R01 face, the 4 THIRD_PARTY rows at the R00 face, IT at 114
    rows, the two out-of-band faces at v1/v4 pins over terminal disk bytes.
    Post-state (MM READY=0): the delivered shapes everywhere."""
    out = []
    _fp = {r[0]: r for r in common.read_csv(f"{ROOT}/{FP}")[1:] if r}
    _mm = common.read_csv(f"{ROOT}/{MM}")
    common.assert_cols(_mm, 16, "mm(findings)")
    ready_n = sum(1 for r in _mm[1:] if r and r[11] == "READY")
    non06 = business_non_r06(_fp)
    _reg = {r[0]: r for r in common.read_csv(f"{ROOT}/{REG}")[1:] if r}
    _r305 = _reg.get("ART-P07-0305")
    _r309 = _reg.get("ART-P07-0309")
    _b305 = open(f"{ROOT}/{LOGGER_GO}", "rb").read()
    _b309 = open(f"{ROOT}/{CTX_TEST}", "rb").read()
    _sha305 = hashlib.sha256(_b305).hexdigest()
    _sha309 = hashlib.sha256(_b309).hexdigest()
    _mt = {r[0]: r for r in common.read_csv(f"{ROOT}/{MT}")[1:] if r}
    _it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(_it, 17, "it(findings)")
    if ready_n == MM_READY_PRE:
        if non06 != BIZ_SET:
            out.append("pre: business non-R06 set drifted off the main family")
        for fid in BIZ_ADDR:
            r = _fp.get(fid)
            if r is None or r[2] != "R01_SOURCE_IDENTIFIED" or r[10] != "S-20261130-002" \
                    or r[7] != "" or r[9] != "ANALYSIS_VERIFIED" or r[12] != "" \
                    or r[13] != FP_C13_PRE[fid] or r[14] != FP_C14_PRE:
                out.append(f"pre: FP {fid} not at the R01 pre-state")
        for fid in TP_FIDS:
            r = _fp.get(fid)
            if r is None or r[2] != "R00_NOT_STARTED" or r[10] != "S-20261125-003" \
                    or r[7] != "" or r[9] != "" or r[12] != "" \
                    or r[13] != TP_C13_PRE or r[14].strip():
                out.append(f"pre: FP {fid} not at the R00 THIRD_PARTY pre-state")
        m39 = _mt.get("MOD-039")
        if m39 is None or m39[9] != "COMPLETED" \
                or not (m39[13] or "").endswith(MT_PRE_TAIL) \
                or MT_W53_NOTE in (m39[13] or ""):
            out.append("pre: MT MOD-039 not at the COMPLETED/pre-note state")
        if len(_it) - 1 != IT_ROWS_PRE or not _it or not _it[-1] \
                or _it[-1][0] != "ISSUE-P07-010" or _it[-1][8] != "OPEN" \
                or _it[-1][12] != "" or IT_NOTE_010 in (_it[-1][3] or "") \
                or any(r and r[0] == "ISSUE-P07-011" for r in _it[1:]):
            out.append("pre: issue_tracker not at the 114-row pre-state")
        if _r305 is None or _r305[10] != "1" or _r305[9] == _sha305 \
                or _sha305 != SHA_LOGGER_GO:
            out.append("pre: ART-P07-0305 not at the out-of-band v1-pin/terminal-bytes state")
        if _r309 is None or _r309[10] != "4" or _r309[9] == _sha309 \
                or _sha309 != SHA_CTX_TEST:
            out.append("pre: ART-P07-0309 not at the out-of-band v4-pin/terminal-bytes state")
        return out
    if ready_n != 0:
        out.append(f"MM READY count {ready_n} not at either plane state")
        return out
    # ---- post-state ----
    if non06 != set():
        out.append(f"post: business non-R06 residue {sorted(non06)[:6]}")
    for fid in BIZ_ADDR:
        r = _fp.get(fid)
        if r is None or r[2] != "R06_IMPLEMENTED" or r[7] != "UNIT_TEST_PASS" \
                or r[9] != "R06_VERIFIED" or r[10] != SESSION \
                or r[14] != FP_C14_PRE \
                or r[13] != FP_C13_PRE[fid] + FP_C13_ADD[fid] + FP_NOTES_B53[fid]:
            out.append(f"post: FP {fid} not at the B53 R06 state")
    for fid in TP_FIDS:
        r = _fp.get(fid)
        if r is None or r[2] != "R00_NOT_STARTED" or r[10] != "S-20261125-003" \
                or r[14] != "" \
                or r[13] != TP_C13_PRE + TP_C13_ADD + FP_NOTES_B53_GEN[fid]:
            out.append(f"post: FP {fid} not at the THIRD_PARTY recorded state")
    if sum(1 for r in _fp.values() if r[2] == "R06_IMPLEMENTED") != FP_R06_FINAL:
        out.append("post: FP R06 count drifted")
    m39 = _mt.get("MOD-039")
    if m39 is None or m39[9] != "COMPLETED" or MT_W53_NOTE not in (m39[13] or ""):
        out.append("post: MT MOD-039 not at the closing-note state")
    if sum(1 for r in _mt.values() if r[9] == "COMPLETED") != MT_ROWS:
        out.append("post: MT not all-COMPLETED")
    if sum(1 for r in _mm[1:] if r and r[11] == "COMPLETED") != MM_ROWS:
        out.append("post: MM not all-COMPLETED")
    if len(_it) - 1 != IT_ROWS_FINAL or not _it or not _it[-1] \
            or _it[-1][0] != "ISSUE-P07-011" or _it[-1][8] != "OPEN" \
            or _it[-1][9] != SESSION:
        out.append("post: issue_tracker tail not at the ISSUE-P07-011 OPEN state")
    _i010 = [r for r in _it[1:] if r and r[0] == "ISSUE-P07-010"]
    if len(_i010) != 1 or _i010[0][8] != "OPEN" or _i010[0][12] != "" \
            or IT_NOTE_010 not in (_i010[0][3] or ""):
        out.append("post: ISSUE-P07-010 not at the disposition-note state")
    if _r305 is None or _r305[10] != "2" or _r305[9] != _sha305:
        out.append("post: ART-P07-0305 not at the v2 reg==disk state")
    if _r309 is None or _r309[10] != "5" or _r309[9] != _sha309:
        out.append("post: ART-P07-0309 not at the v5 reg==disk state")
    _mmb = _reg.get(MM_ROW_ART)
    if _mmb is None or _mmb[10] != "7":
        out.append("post: ART-P05-012 not at the v7 state")
    _bt = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt, 16, "bt(findings)")
    if len(_bt) - 1 != BT_ROWS_PRE + 1 or not _bt or not _bt[-1] \
            or _bt[-1][0] != BATCH or _bt[-1][10] != "COMPLETED":
        out.append("post: batch_tasks tail not at the P07-B53 state")
    if len(common.read_csv(f"{ROOT}/{MT}")) - 1 != MT_ROWS \
            or len(_mm) - 1 != MM_ROWS:
        out.append("post: MT/MM row count drifted (structural zero-touch broken)")
    return out

# ------------------------------- production ------------------------------------

def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"R4M anchor {ANCHOR}")
    gv = subprocess.run(["go", "version"], capture_output=True, text=True)
    if "go1.21.5" not in (gv.stdout + gv.stderr):
        sys.exit(f"PRECONDITION REFUSAL: the go toolchain is not go1.21.5: "
                 f"{(gv.stdout + gv.stderr).strip()!r}")
    ar0 = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard ----
    hits = []
    if SELF_ART in byid:
        hits.append(f"artifact_registry: {SELF_ART} already present")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_W53_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: the B53 paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_W53_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: the B53 paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-20:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    _spec_ids = {x[0] for x in VR_ROWS_SPEC}
    if any(r and r[0] in _spec_ids for r in _vr0[1:]):
        hits.append("validation_results: VAL-P07-232..240 rows already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP172_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v172 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0g = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0g, 16, "batch_tasks(guard)")
    if any(r and r[0] == BATCH for r in _bt0g[1:]):
        hits.append("batch_tasks: P07-B53 row already present")
    _it0 = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(_it0, 17, "issue_tracker(guard)")
    if any(r and r[0] == "ISSUE-P07-011" for r in _it0[1:]):
        hits.append("issue_tracker: ISSUE-P07-011 already present")
    if any(r and r[0] == "ISSUE-P07-010" and IT_NOTE_010 in (r[3] or "")
           for r in _it0[1:]):
        hits.append("issue_tracker: ISSUE-P07-010 already carries the B53 note")
    _fp0 = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(_fp0, 15, "function_progress(guard)")
    if any(r and r[0] in BIZ_SET and r[2] == "R06_IMPLEMENTED" for r in _fp0[1:]):
        hits.append("function_progress: the main family already at R06")
    _mt0g = common.read_csv(f"{ROOT}/{MT}")
    common.assert_cols(_mt0g, 14, "module_tasks(guard)")
    _m39g = [r for r in _mt0g[1:] if r and r[0] == "MOD-039"]
    if len(_m39g) == 1 and MT_W53_NOTE in (_m39g[0][13] or ""):
        hits.append("module_tasks: MOD-039 already carries the B53 note")
    _mm0g = common.read_csv(f"{ROOT}/{MM}")
    common.assert_cols(_mm0g, 16, "module_master(guard)")
    if any(r and MM_NOTE_B53 in (r[15] or "") for r in _mm0g[1:]):
        hits.append("module_master: the B53 closing note already present")
    for aid, want_v in ((FP_ROW_ART, "92"), (MM_ROW_ART, "7"),
                        ("ART-P07-0305", "2"), ("ART-P07-0309", "5"),
                        (SNAP_ROW, "172")):
        r = byid.get(aid)
        if r is not None and r[10] == want_v:
            hits.append(f"artifact_registry: {aid} already at v{want_v}")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != "P07-B52" \
            or _ck0.get("current_module_id") != "MOD-040" \
            or _ck0.get("last_completed_task_id") != "P07-B52" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R4L state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R4L base")
    if _ck0.get("next_session_plan") != W9_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if CK_W53_PREFIX in _ck0.get("notes", "") \
            or CK_W9_PREFIX not in _ck0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if MF_W53_PREFIX in _mf0.get("notes", "") \
            or MF_W9_PREFIX not in _mf0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={(ar0[-1][0] if ar0 and ar0[-1] else None)!r})")
    # zero-touch faces: reg==disk (earlier faces untouched this round)
    for aid, rel, want_v in (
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
            ("ART-P07-0284", "reconstruction/go-lego/prometheus/middlewares/middlewares.go", "1"),
            ("ART-P07-0293", "reconstruction/go-lego/prometheus/middlewares/middlewares_test.go", "1"),
            ("ART-P07-0301", "reconstruction/go-lego/prometheus/prometheus.go", "1"),
            ("ART-P07-0226", FROZEN_TEST, "7"),
            ("ART-P07-0294", MOD040, "13"),
            ("ART-P07-0329", "analysis/function_reports/W9/w9_eq_evidence.md", "1"),
            ("ART-P07-0330", "validation/w9_probe/instruction_comparison.md", "1"),
            ("ART-P07-0331", "analysis/disassembly/samples/w9_eq_orig_disasm.jsonl", "1")):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(bb).hexdigest() \
                or r[8] != str(len(bb)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    # in-transaction bump targets at their pre-round reg==disk pins
    for aid, rel, want_v in ((FP_ROW_ART, FP, "91"), (MM_ROW_ART, MM, "6")):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(bb).hexdigest() \
                or r[8] != str(len(bb)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk pre-round pin")
    # the out-of-band faces: rows still at the old pins over the main-session
    # terminal bytes (pin != disk -> the pre-round bare-validator drift)
    _r305 = byid.get("ART-P07-0305")
    _b305 = open(f"{ROOT}/{LOGGER_GO}", "rb").read()
    if _r305 is None or _r305[10] != "1" or _r305[6] != LOGGER_GO:
        sys.exit("PRECONDITION REFUSAL: ART-P07-0305 not at the pre-round v1 row state")
    if hashlib.sha256(_b305).hexdigest() == _r305[9]:
        sys.exit("PRECONDITION REFUSAL: ART-P07-0305 row pins the DISK bytes — "
                 "the out-of-band state is missing")
    if hashlib.sha256(_b305).hexdigest() != SHA_LOGGER_GO:
        sys.exit("PRECONDITION REFUSAL: logger.go disk bytes are not the "
                 "main-session terminal bytes")
    _t305 = _b305.decode("utf-8", "replace")
    if "WithField" not in _t305 or "WithTimeLayout" not in _t305:
        sys.exit("PRECONDITION REFUSAL: logger.go lacks the restored "
                 "WithField/WithTimeLayout constructor faces")
    _r309 = byid.get("ART-P07-0309")
    _b309 = open(f"{ROOT}/{CTX_TEST}", "rb").read()
    if _r309 is None or _r309[10] != "4" or _r309[6] != CTX_TEST:
        sys.exit("PRECONDITION REFUSAL: ART-P07-0309 not at the pre-round v4 row state")
    if hashlib.sha256(_b309).hexdigest() == _r309[9]:
        sys.exit("PRECONDITION REFUSAL: ART-P07-0309 row pins the DISK bytes — "
                 "the out-of-band state is missing")
    if hashlib.sha256(_b309).hexdigest() != SHA_CTX_TEST:
        sys.exit("PRECONDITION REFUSAL: context_test.go disk bytes are not the "
                 "main-session terminal bytes")
    _t309 = _b309.decode("utf-8", "replace")
    if "sawPanic" not in _t309 or "sawLive" not in _t309 or "sync.Pool" not in _t309:
        sys.exit("PRECONDITION REFUSAL: context_test.go lacks the remediated "
                 "hermetic-pool/panic-retry faces")
    # new deliverable faces: the main-session-verified terminal bytes
    for rel, want_sha in ((MAIN_GO, SHA_MAIN_GO), (DB_GO, SHA_DB_GO),
                          (MAIN_TEST_GO, SHA_MAIN_TEST_GO), (OVERVIEW_MD, SHA_OVERVIEW)):
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if hashlib.sha256(bb).hexdigest() != want_sha:
            sys.exit(f"PRECONDITION REFUSAL: {rel} disk bytes are not the "
                     "main-session-verified terminal bytes")
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != "171" \
            or not (_r036[13] or "").endswith(SNAP171_DESC):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v171 pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] or _r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(SNAP171_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v171 tail state")
    if len(_it0) - 1 != IT_ROWS_PRE or not _it0 or not _it0[-1] \
            or _it0[-1][0] != "ISSUE-P07-010" or _it0[-1][8] != "OPEN" \
            or _it0[-1][12] != "":
        sys.exit("PRECONDITION REFUSAL: issue_tracker drifted")
    _ev0 = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(_ev0, 13, "evidence_registry(pre)")
    if len(_ev0) - 1 != EVREG_ROWS or not _ev0 or not _ev0[-1] \
            or _ev0[-1][0] != "EV-P06-752":
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    _pt0 = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0, 15, "project_tasks(pre)")
    if len(_pt0) - 1 != PT_ROWS or not _pt0 or not _pt0[-1] \
            or _pt0[-1][0] != "P07-B40":
        sys.exit("PRECONDITION REFUSAL: project_tasks drifted")
    if len(_bt0g) - 1 != BT_ROWS_PRE or not _bt0g or not _bt0g[-1] \
            or _bt0g[-1][0] != "P07-B52" or _bt0g[-1][10] != "COMPLETED":
        sys.exit("PRECONDITION REFUSAL: batch_tasks tail drifted")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: session_history rows/tail drifted")
    if sum(1 for x in _fp0[1:] if x[2] == "R06_IMPLEMENTED") != FP_R06_PRE:
        sys.exit("PRECONDITION REFUSAL: function_progress R06 count drifted")
    _fm0 = common.read_csv(f"{ROOT}/{FM}")
    common.assert_cols(_fm0, 24, "function_master(pre)")
    _biz = [r[0] for r in _fm0[1:] if r and r[9] == "PROJECT_BUSINESS"]
    _fpst = {r[0]: r[2] for r in _fp0[1:] if r}
    if len(_biz) != FM_BUSINESS_TOTAL \
            or {f for f in _biz if _fpst.get(f) != "R06_IMPLEMENTED"} != BIZ_SET:
        sys.exit("PRECONDITION REFUSAL: the business denominator is not at the "
                 "pre-round face (700 rows, exactly the main family off R06)")
    _mm0 = _mm0g
    if len(_mm0) - 1 != MM_ROWS \
            or sum(1 for r in _mm0[1:] if r and r[11] == "READY") != MM_READY_PRE:
        sys.exit("PRECONDITION REFUSAL: module_master not at the 30-READY state")
    _m390 = [r for r in _mm0[1:] if r and r[0] == "MOD-039"]
    if len(_m390) != 1 or _m390[0][11] != "COMPLETED":
        sys.exit("PRECONDITION REFUSAL: MM MOD-039 not at the COMPLETED state")
    _m39t = [r for r in _mt0g[1:] if r and r[0] == "MOD-039"]
    if len(_m39t) != 1 or _m39t[0][9] != "COMPLETED" \
            or not (_m39t[0][13] or "").endswith(MT_PRE_TAIL) \
            or MT_W53_NOTE in (_m39t[0][13] or ""):
        sys.exit("PRECONDITION REFUSAL: MT MOD-039 not at the pre-note state")
    f = deliverable_findings()
    if f:
        sys.exit("PRECONDITION REFUSAL: deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    # the pre-round bare validator: drift = exactly {0305, 0309} (out-of-band)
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
    _want_drift = {"ART-P07-0305", "ART-P07-0309"}
    _got_drift = {d.get("artifact_id") for d in (_vres.get("drift") or [])}
    if _got_drift != _want_drift or _vres.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: pre-R4M bare validator drift "
                 f"{sorted(_got_drift)!r} != the out-of-band faces "
                 f"{sorted(_want_drift)!r} / missing {_vres.get('missing')!r}")
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/go-lego"],
                       capture_output=True, text=True)
    if r.returncode != 0 or r.stdout.strip():
        sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean: {r.stdout.strip()[:200]}")

    # ---- dry-run ----
    new_fp = build_fp(_fp0, T)
    new_mt = build_mt(_mt0g)
    new_mm = build_mm_all(_mm0)
    new_it = build_it(_it0, T)
    new_bt = build_bt(_bt0g)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)
    blobs = {LOGGER_GO: open(f"{ROOT}/{LOGGER_GO}", encoding="utf-8").read(),
             CTX_TEST: open(f"{ROOT}/{CTX_TEST}", encoding="utf-8").read(),
             MM: common.rows_to_bytes(new_mm).decode("utf-8")}
    new_ar = build_registry(ar0, T, blobs)
    final_rows = len(new_ar) - 1
    if final_rows != FINAL_ROWS:
        sys.exit(f"DRY-RUN FAIL: final rows {final_rows} != {FINAL_ROWS}")
    common.scan_new_files("production", [os.path.abspath(__file__),
                                         f"{ROOT}/{MAIN_GO}", f"{ROOT}/{DB_GO}",
                                         f"{ROOT}/{MAIN_TEST_GO}",
                                         f"{ROOT}/{OVERVIEW_MD}",
                                         f"{ROOT}/{LOGGER_GO}", f"{ROOT}/{CTX_TEST}"],
                          extra_exclude=tuple(W53_SHAPE_ALLOWLIST)
                          + (BINARY_ID.split(":", 1)[1],))
    common.scan_new_record_texts(
        CK_W53_NOTE, MF_W53_NOTE, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES.replace("{T}", T), SH_ROW_ARTS, W53_CK_NEXT_PLAN,
        SNAP172_FOLLOW, SNAP172_DESC, SELF_DESC, BT_NAME, BT_STRATEGY,
        BT_INPUTS, BT_OUTPUTS, BT_CRITERIA, BT_W53_NOTE, MT_W53_NOTE,
        MM_NOTE_B53, IT_NOTE_010, ISSUE_011_TITLE, ISSUE_011_DESC,
        ISSUE_011_SOLUTION, BUMP_SUFFIX_0305, BUMP_SUFFIX_0309,
        BUMP_SUFFIX_MMV7,
        *FP_NOTES_B53.values(), *FP_NOTES_B53_GEN.values(),
        *(x[3] + x[4] + x[5] + x[6] for x in VR_ROWS_SPEC),
        *(d for d in (DESC_0333, DESC_0334, DESC_0335, DESC_0336)))

    # ============ Transaction ============
    plane = [REG, SNAP, VR, IT, SH, CK, MF, BT, PT, FP, MT, MM, FM,
             "AGENTS.md", EVREG, LOGGER_GO, CTX_TEST,
             MAIN_GO, DB_GO, MAIN_TEST_GO, OVERVIEW_MD, FROZEN_TEST, MOD040,
             "reconstruction/go-lego/gin-core/router.go",
             "reconstruction/go-lego/gin-core/router_test.go",
             "reconstruction/go-lego/pkg/logger/logger_test.go",
             "reconstruction/go-lego/prometheus/middlewares/middlewares.go",
             "reconstruction/go-lego/prometheus/middlewares/middlewares_test.go",
             "reconstruction/go-lego/prometheus/prometheus.go",
             "automation/scripts/p07_dirrect_r4e_register.py",
             "automation/scripts/p07_dirrect_r4f_register.py",
             "automation/scripts/p07_dirrect_r4g_register.py",
             "automation/scripts/p07_dirrect_r4h_register.py",
             "automation/scripts/p07_dirrect_r4i_register.py",
             "automation/scripts/p07_dirrect_r4j_register.py",
             "automation/scripts/p07_dirrect_r4k_register.py",
             "automation/scripts/p07_dirrect_r4l_register.py",
             "automation/scripts/p07_register_common.py"]
    plane = sorted(set(f"{ROOT}/{x}" for x in plane))
    states = common.save_states(plane)
    try:
        common.atomic_write(f"{ROOT}/{VR}", common.rows_to_bytes(new_vr))
        _vr_final = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr_final[0]) != 16:
            sys.exit("FATAL: validation_results(final): header drifted")
        common.atomic_write(f"{ROOT}/{CK}", common.dump_json_nl(new_ck))
        common.atomic_write(f"{ROOT}/{MF}", common.dump_json_nl(new_mf))
        common.atomic_write(f"{ROOT}/{SH}", common.rows_to_bytes(new_sh))
        _sh_final = common.read_csv(f"{ROOT}/{SH}")
        if len(_sh_final[0]) != 14:
            sys.exit("FATAL: session_history(final): header drifted")
        common.atomic_write(f"{ROOT}/{BT}", common.rows_to_bytes(new_bt))
        common.assert_cols(common.read_csv(f"{ROOT}/{BT}"), 16, "batch_tasks(final)")
        common.atomic_write(f"{ROOT}/{FP}", common.rows_to_bytes(new_fp))
        common.assert_cols(common.read_csv(f"{ROOT}/{FP}"), 15,
                           "function_progress(final)")
        common.atomic_write(f"{ROOT}/{MT}", common.rows_to_bytes(new_mt))
        common.assert_cols(common.read_csv(f"{ROOT}/{MT}"), 14, "module_tasks(final)")
        common.atomic_write(f"{ROOT}/{MM}", blobs[MM].encode("utf-8"))
        common.assert_cols(common.read_csv(f"{ROOT}/{MM}"), 16, "module_master(final)")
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
        snapshot_gate(proc.returncode, f"{ROOT}/{SNAP}", final_rows, T)
        _b = {x[0]: x for x in new_ar[1:]}
        r36 = _b[SNAP_ROW]
        assert r36[10] == "171", r36[10]
        r36[8] = str(os.path.getsize(f"{ROOT}/{SNAP}"))
        r36[9] = common.sha256(f"{ROOT}/{SNAP}")
        r36[10] = "172"
        r36[11] = T
        r36[12] = SESSION
        r36[13] = r36[13] + SNAP172_DESC
        r36[14] = "VERIFIED"
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")

        # ---- 盘面重算 ----
        _arf = common.read_csv(f"{ROOT}/{REG}")
        _b = {x[0]: x for x in _arf[1:]}
        for aid, rel in ((SELF_ART, SCRIPT_REL), ("ART-P07-0305", LOGGER_GO),
                         ("ART-P07-0309", CTX_TEST), (MM_ROW_ART, MM),
                         (FP_ROW_ART, FP), (SNAP_ROW, SNAP),
                         ("ART-P07-0333", MAIN_GO), ("ART-P07-0334", DB_GO),
                         ("ART-P07-0335", MAIN_TEST_GO),
                         ("ART-P07-0336", OVERVIEW_MD)):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: the bumped {aid} pin does not match the "
                         "on-disk bytes (盘面重算 mismatch)")
        for aid, rel in (("ART-P07-0310", "reconstruction/go-lego/pkg/logger/logger_test.go"),
                         ("ART-P07-0311", "automation/scripts/p07_dirrect_r4e_register.py"),
                         ("ART-P07-0312", "reconstruction/go-lego/gin-core/router.go"),
                         ("ART-P07-0313", "reconstruction/go-lego/gin-core/router_test.go"),
                         ("ART-P07-0314", "analysis/disassembly/samples/w6_router_asm.jsonl"),
                         ("ART-P07-0315", "automation/scripts/p07_dirrect_r4f_register.py"),
                         ("ART-P07-0316", "automation/scripts/p07_dirrect_r4g_register.py"),
                         ("ART-P07-0317", "automation/scripts/p07_dirrect_r4h_register.py"),
                         ("ART-P07-0318", "automation/scripts/p07_dirrect_r4i_register.py"),
                         ("ART-P07-0319", "automation/scripts/p07_dirrect_r4j_register.py"),
                         ("ART-P07-0284", "reconstruction/go-lego/prometheus/middlewares/middlewares.go"),
                         ("ART-P07-0293", "reconstruction/go-lego/prometheus/middlewares/middlewares_test.go"),
                         ("ART-P07-0301", "reconstruction/go-lego/prometheus/prometheus.go"),
                         ("ART-P07-0226", FROZEN_TEST),
                         ("ART-P07-0294", MOD040)):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}"):
                sys.exit(f"FATAL: the zero-touch face {aid} drifted")

        # ---- zero-touch integrity ----
        common.assert_zero_touch(states, [
            f"{ROOT}/{x}" for x in
            ("AGENTS.md", EVREG, PT, FM,
             FROZEN_TEST, MOD040,
             LOGGER_GO, CTX_TEST,
             MAIN_GO, DB_GO, MAIN_TEST_GO, OVERVIEW_MD,
             "reconstruction/go-lego/gin-core/router.go",
             "reconstruction/go-lego/gin-core/router_test.go",
             "reconstruction/go-lego/pkg/logger/logger_test.go",
             "reconstruction/go-lego/prometheus/middlewares/middlewares.go",
             "reconstruction/go-lego/prometheus/middlewares/middlewares_test.go",
             "reconstruction/go-lego/prometheus/prometheus.go",
             "automation/scripts/p07_dirrect_r4e_register.py",
             "automation/scripts/p07_dirrect_r4f_register.py",
             "automation/scripts/p07_dirrect_r4g_register.py",
             "automation/scripts/p07_dirrect_r4h_register.py",
             "automation/scripts/p07_dirrect_r4i_register.py",
             "automation/scripts/p07_dirrect_r4j_register.py",
             "automation/scripts/p07_dirrect_r4k_register.py",
             "automation/scripts/p07_dirrect_r4l_register.py",
             "automation/scripts/p07_register_common.py")])
        if common.read_csv(f"{ROOT}/{EVREG}") != [r[:] for r in _ev0]:
            sys.exit("FATAL: ZERO-TOUCH violated: evidence_registry rows modified")
        if common.read_csv(f"{ROOT}/{PT}") != [r[:] for r in _pt0]:
            sys.exit("FATAL: ZERO-TOUCH violated: project_tasks rows modified")
        if common.read_csv(f"{ROOT}/{BT}")[:BT_ROWS_PRE + 1] != [r[:] for r in _bt0g]:
            sys.exit("FATAL: ZERO-TOMUCH violated: batch_tasks pre-round rows modified")
        if not common.snapshot_prefix(states, f"{ROOT}/{SH}"):
            sys.exit("FATAL: ZERO-TOUCH violated: session_history pre-round rows modified")
        _vr_now = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr_now) != len(_vr0) + len(VR_ROWS_SPEC):
            sys.exit("FATAL: validation_results row count drifted")
        _i_v2e = common.find_row(_vr0, 0, "VAL-P06-002", "zt-vr")
        for _j, (_a, _b2) in enumerate(zip(_vr0, _vr_now)):
            if _j == _i_v2e:
                if _b2[:14] != _a[:14] or _b2[14] != T \
                        or _b2[15] != _a[15] + SNAP172_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v171 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        # FP: only the 10 round rows move, in the exact delivery shape
        _fp_now = common.read_csv(f"{ROOT}/{FP}")
        if len(_fp_now) != len(_fp0):
            sys.exit("FATAL: function_progress row count drifted")
        for i, (a, b2) in enumerate(zip(_fp0, _fp_now)):
            if i == 0:
                continue
            if a[0] in BIZ_SET:
                if b2[:2] != a[:2] or b2[2] != "R06_IMPLEMENTED" \
                        or b2[3:7] != a[3:7] or b2[7] != "UNIT_TEST_PASS" \
                        or b2[8] != a[8] or b2[9] != "R06_VERIFIED" \
                        or b2[10] != SESSION or b2[11] != T or b2[12] != a[12] \
                        or b2[14] != a[14] \
                        or b2[13] != a[13] + FP_C13_ADD[a[0]] + FP_NOTES_B53[a[0]]:
                    sys.exit("FATAL: ZERO-TOUCH violated: function_progress business "
                             f"row {a[0]} moved beyond the delivery shape")
                continue
            if a[0] in TP_SET:
                if b2[:13] != a[:13] or b2[14] != a[14] \
                        or b2[13] != a[13] + TP_C13_ADD + FP_NOTES_B53_GEN[a[0]]:
                    sys.exit("FATAL: ZERO-TOUCH violated: function_progress "
                             f"THIRD_PARTY row {a[0]} moved beyond the record shape")
                continue
            if a != b2:
                sys.exit("FATAL: ZERO-TOUCH violated: function_progress "
                         f"non-round row {a[0]} modified")
        # MT: only the MOD-039 notes column moves
        _mt_now = common.read_csv(f"{ROOT}/{MT}")
        if len(_mt_now) != len(_mt0g):
            sys.exit("FATAL: module_tasks row count drifted")
        _i_m39 = common.find_row(_mt0g, 0, "MOD-039", "zt-mt")
        for _j, (_a, _b2) in enumerate(zip(_mt0g, _mt_now)):
            if _j == _i_m39:
                if _b2[:13] != _a[:13] or _b2[13] != _a[13] + MT_W53_NOTE:
                    sys.exit("FATAL: ZERO-TOUCH violated: MT MOD-039 moved beyond "
                             "the note-append shape")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: module_tasks pre-round "
                         f"row {_a[0]} modified")
        # MM: only the 30 READY rows move (status+notes columns)
        _mm_now = common.read_csv(f"{ROOT}/{MM}")
        if len(_mm_now) != len(_mm0):
            sys.exit("FATAL: module_master row count drifted")
        _moved = 0
        for _j, (_a, _b2) in enumerate(zip(_mm0, _mm_now)):
            if _j == 0:
                continue
            if _a[11] == "READY":
                if _b2[:11] != _a[:11] or _b2[11] != "COMPLETED" \
                        or _b2[12:15] != _a[12:15] \
                        or _b2[15] != (_a[15] or "") + MM_NOTE_B53:
                    sys.exit("FATAL: ZERO-TOUCH violated: MM row "
                             f"{_a[0]} moved beyond the correction shape")
                _moved += 1
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: module_master pre-round "
                         f"row {_a[0]} modified")
        if _moved != MM_READY_PRE:
            sys.exit(f"FATAL: ZERO-TOUCH violated: MM moved rows {_moved} "
                     f"!= {MM_READY_PRE}")
        # IT: only the 010 note columns + the appended 011 row
        _it_now = common.read_csv(f"{ROOT}/{IT}")
        if len(_it_now) != len(_it0) + 1:
            sys.exit("FATAL: issue_tracker row count drifted")
        _i_010 = common.find_row(_it0, 0, "ISSUE-P07-010", "zt-it")
        for _j, (_a, _b2) in enumerate(zip(_it0, _it_now)):
            if _j == _i_010:
                if _b2[:3] != _a[:3] or _b2[3] != _a[3] + IT_NOTE_010 \
                        or _b2[4:15] != _a[4:15] or _b2[15] != T \
                        or _b2[16] != _a[16]:
                    sys.exit("FATAL: ZERO-TOUCH violated: ISSUE-P07-010 moved beyond "
                             "the disposition-note shape")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker pre-round "
                         f"row {_a[0]} modified")
        _n11 = _it_now[-1]
        if _n11[0] != "ISSUE-P07-011" or len(_n11) != 17 or _n11[8] != "OPEN" \
                or _n11[9] != SESSION or _n11[12] != "" or _n11[16] != "":
            sys.exit("FATAL: ZERO-TOUCH violated: the ISSUE-P07-011 row drifted")
        f = deliverable_findings()
        if f:
            sys.exit("FATAL: deliverable findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))

        # ---- POST-WRITE TERMINAL GATE: strictly sequential ----
        for path, args, marker in (
                (f"{ROOT}/automation/scripts/p07_register_common.py",
                 ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--verify",), "R4M VERIFY PASS")):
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
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/go-lego"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"FATAL: terminal gate failed (gofmt -l not clean, VR row "
                     f"VAL-P07-237 lineage); rolling back all files\n{r.stdout.strip()[:200]}")
        b2 = subprocess.run(["go", "build", "./..."], capture_output=True, text=True,
                            cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600)
        if b2.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (go build rc={b2.returncode}); "
                     f"rolling back all files\n{(b2.stdout + b2.stderr)[-800:]}")
        _env = dict(os.environ, QIHOO_IDC="dev")
        t = subprocess.run(["go", "test", "./gin-core/", "./pkg/logger/"],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600,
                           env=_env)
        if t.returncode != 0 or "ok  " not in t.stdout:
            sys.exit(f"FATAL: terminal gate failed (go test plain rc={t.returncode}, "
                     f"VR row VAL-P07-237); rolling back all files\n"
                     f"{(t.stdout + t.stderr)[-800:]}")
        t = subprocess.run(["go", "test", "-race", "-count=1", "./gin-core/"],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600,
                           env=_env)
        if t.returncode != 0 or "ok  " not in t.stdout:
            sys.exit(f"FATAL: terminal gate failed (go test -race rc={t.returncode}, "
                     f"VR row VAL-P07-237); rolling back all files\n"
                     f"{(t.stdout + t.stderr)[-800:]}")
        v = subprocess.run(["go", "vet", "./gin-core", "./pkg/logger"],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600)
        if v.returncode != 0:
            _known = [
                "pkg/logger/logger.go:86:34: WithFileRotationPConfig passes lock by value: gopkg.in/natefinch/lumberjack.v2.Logger contains sync.Mutex",
                "pkg/logger/logger.go:87:7: assignment copies lock value to l: gopkg.in/natefinch/lumberjack.v2.Logger contains sync.Mutex",
            ]
            _got = [ln for ln in (v.stdout + v.stderr).splitlines() if ln.startswith("#") is False and ln.strip()]
            _extra = [ln for ln in _got if ln not in _known]
            if _extra:
                sys.exit(f"FATAL: terminal gate failed (go vet unexpected findings); "
                         f"rolling back all files\n{_extra[:10]}")
            if len(_got) != len(_known):
                sys.exit(f"FATAL: terminal gate failed (go vet known-baseline set "
                         f"drifted: got {len(_got)} want {len(_known)}); "
                         f"rolling back all files\n{_got[:10]}")
    except BaseException:
        common.rollback(states)
        raise

    print("OK P07-B53 written with anchor " + T)
    print("  the closing round: main.main family 6 functions R06 (business "
          "700/700; PROJECT_BUSINESS non-R06 exactly 6 -> 0); logger "
          "constructors restored (0305 v2, out-of-band); cc2 shaping (0309 v5, "
          "out-of-band); MM 30 modules COMPLETED (P05-012 v7); MT MOD-039 "
          "closing note; IT +ISSUE-P07-011 + 010 disposition note; REG "
          "4223->4228, 0333..0336 new rows, 0337 self, P02-002 v92; BT "
          "+P07-B53, SH S-20261216-005, CK/MF synced, VR VAL-P07-232..240, "
          "snapshot 036 v172 (4228 rows PASS 0 drift, bump-before-snapshot); "
          "zero-touch holds; terminal gate ran sequentially INSIDE the envelope")

# ------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the R4M terminal state "
                 f"(rows={len(ar) - 1}, tail={(ar[-1][0] if ar and ar[-1] else None)!r})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    _sv_ok = (self_row is not None and self_row[12] == SESSION
              and self_row[6] == SCRIPT_REL
              and self_row[9] == hashlib.sha256(blob).hexdigest()
              and self_row[8] == str(len(blob))
              and self_row[10].isdigit())
    if not _sv_ok:
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} reg==disk state")
    for aid, rel, want_v, suffix in (
            ("ART-P07-0305", LOGGER_GO, "2", BUMP_SUFFIX_0305),
            ("ART-P07-0309", CTX_TEST, "5", BUMP_SUFFIX_0309),
            ("ART-P05-012", MM, "7", BUMP_SUFFIX_MMV7)):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[12] != SESSION or r[6] != rel \
                or r[9] != hashlib.sha256(bb).hexdigest() \
                or r[8] != str(len(bb)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {SESSION} "
                     "reg==disk state")
        if not (r[13] or "").endswith(suffix):
            sys.exit(f"VERIFY FAIL: {aid} lacks the B53 suffix")
    for aid, rel, want_v in (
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
            ("ART-P07-0226", FROZEN_TEST, "7"),
            ("ART-P07-0294", MOD040, "13")):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(bb).hexdigest() \
                or r[8] != str(len(bb)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk state (zero-touch)")
    for aid, rel in (("ART-P07-0333", MAIN_GO), ("ART-P07-0334", DB_GO),
                     ("ART-P07-0335", MAIN_TEST_GO), ("ART-P07-0336", OVERVIEW_MD)):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != "1" or r[12] != SESSION or r[6] != rel \
                or r[9] != hashlib.sha256(bb).hexdigest() \
                or r[8] != str(len(bb)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v1 {SESSION} reg==disk state")
    rfp = byid.get(FP_ROW_ART)
    if rfp is None or rfp[10] != "92" or rfp[12] != SESSION \
            or rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v92 pin")
    f = deliverable_findings()
    if f:
        sys.exit("VERIFY FAIL: deliverable findings:\n" + "\n".join(f"  {x}" for x in f[:20]))
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != "172" or not r36[13].endswith(SNAP172_DESC):
        sys.exit("VERIFY FAIL: 036 not at v172")
    if r36[8] != str(os.path.getsize(snap_path)) \
            or r36[9] != common.sha256(snap_path):
        sys.exit("VERIFY FAIL: 036 does not pin the on-disk snapshot")
    snap = json.load(open(snap_path, encoding="utf-8"))
    if snap.get("rows_total") != FINAL_ROWS or snap.get("result") != "PASS" \
            or snap.get("drift") != [] or snap.get("missing") != []:
        sys.exit("VERIFY FAIL: snapshot state drifted")
    ck = json.load(open(f"{ROOT}/{CK}"))
    sh = common.read_csv(f"{ROOT}/{SH}")
    if len(sh[0]) != 14:
        sys.exit("VERIFY FAIL: session_history header drifted")
    if ck.get("last_session_id") != SESSION or not sh or not sh[-1] \
            or sh[-1][0] != SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != W53_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("current_batch_id") != BATCH \
            or ck.get("last_completed_task_id") != BATCH \
            or ck.get("current_module_id") != "MOD-040":
        sys.exit("VERIFY FAIL: checkpoint batch/completed/module pointers drifted")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    if "ISSUE-P07-011" not in (ck.get("open_issue_ids") or []):
        sys.exit("VERIFY FAIL: ISSUE-P07-011 missing from open_issue_ids")
    if CK_W53_PREFIX not in ck.get("notes", "") \
            or CK_W9_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    s53 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s53) != 1 or s53[0][4] != BATCH or s53[0][3] != "P07" \
            or s53[0][8] != "6" or s53[0][10] != "1":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_OK or MF_W53_PREFIX not in mf.get("notes", "") \
            or MF_W9_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/B53 paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP172_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v172 follow state")
    _spec = [x[0] for x in VR_ROWS_SPEC]
    _v9 = [x for x in vr[1:] if x and x[0] in set(_spec)]
    if [x[0] for x in _v9] != _spec \
            or any(x[10] != "PASS" or x[14] != r36[11] for x in _v9):
        sys.exit("VERIFY FAIL: the VAL-P07-232..240 rows missing/not-PASS/drifted")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS_FINAL or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P07-011" or it[-1][8] != "OPEN" \
            or it[-1][9] != SESSION:
        sys.exit("VERIFY FAIL: issue_tracker tail not at the ISSUE-P07-011 OPEN state")
    _i010v = [x for x in it[1:] if x and x[0] == "ISSUE-P07-010"]
    if len(_i010v) != 1 or _i010v[0][8] != "OPEN" or _i010v[0][12] != "" \
            or IT_NOTE_010 not in (_i010v[0][3] or ""):
        sys.exit("VERIFY FAIL: ISSUE-P07-010 not at the disposition-note state")
    bt = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(bt, 16, "batch_tasks(verify)")
    if len(bt) - 1 != BT_ROWS_PRE + 1 or not bt or not bt[-1] \
            or bt[-1][0] != BATCH or bt[-1][10] != "COMPLETED":
        sys.exit("VERIFY FAIL: batch_tasks tail drifted")
    fp = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(fp, 15, "function_progress(verify)")
    n06 = sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED")
    if n06 != FP_R06_FINAL:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != {FP_R06_FINAL}")
    _fidx = {x[0]: x for x in fp[1:]}
    for m in BIZ_ADDR:
        r = _fidx.get(m)
        if r is None or r[2] != "R06_IMPLEMENTED" or r[10] != SESSION:
            sys.exit(f"VERIFY FAIL: function_progress {m} not at the B53 state")
    mt = common.read_csv(f"{ROOT}/{MT}")
    common.assert_cols(mt, 14, "module_tasks(verify)")
    if len(mt) - 1 != MT_ROWS:
        sys.exit("VERIFY FAIL: module_tasks row count drifted")
    if any(x[9] != "COMPLETED" for x in mt[1:]):
        sys.exit("VERIFY FAIL: MT not all-COMPLETED")
    _mt = {x[0]: x for x in mt[1:]}
    if MT_W53_NOTE not in _mt["MOD-039"][13]:
        sys.exit("VERIFY FAIL: MT MOD-039 lacks the closing note")
    mm = common.read_csv(f"{ROOT}/{MM}")
    common.assert_cols(mm, 16, "module_master(verify)")
    if len(mm) - 1 != MM_ROWS:
        sys.exit("VERIFY FAIL: module_master row count drifted")
    if any(x[11] != "COMPLETED" for x in mm[1:]):
        sys.exit("VERIFY FAIL: MM not all-COMPLETED")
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
    print("R4M VERIFY PASS: registry 4228 rows at the B53 terminal state; "
          "2 out-of-band bumps (0305 v2 / 0309 v5) + MM bump (P05-012 v7) + "
          "4 new rows + the self row reg==disk; FP 6 business rows at R06 "
          "(969->975; PROJECT_BUSINESS 700 all R06) + 4 THIRD_PARTY rows "
          "recorded; MT/MM all-COMPLETED with the MOD-039 closing note; "
          "IT +ISSUE-P07-011 OPEN + 010 disposition note; snapshot 036 v172 "
          "pins the on-disk PASS record; CK/BT/SH/MF/VR/IT all at the R4M "
          "state; zero-touch faces intact; deliverable sweep clean")


# --------------------------------- self-test ----------------------------------

def run_self_test():
    T = ANCHOR
    # FP builder on synthetic rows (positive + spent + drifted negatives)
    _fp = [["h"] * 15]
    for fid in BIZ_ADDR:
        _fp.append([fid, "F06_SEMANTIC_ANALYZED", "R01_SOURCE_IDENTIFIED", "", "", "", "",
                    "", "", "ANALYSIS_VERIFIED", "S-20261130-002",
                    "2026-11-30T02:55:49Z", "", FP_C13_PRE[fid], FP_C14_PRE])
    for fid in TP_FIDS:
        _fp.append([fid, "F01_DISCOVERED", "R00_NOT_STARTED", "", "", "", "", "", "", "",
                    "S-20261125-003", "2026-11-25T09:27:22Z", "", TP_C13_PRE, ""])
    _fp2 = build_fp(_fp, T)
    _b = {r[0]: r for r in _fp2[1:]}
    for fid in BIZ_ADDR:
        assert _b[fid][2] == "R06_IMPLEMENTED" and _b[fid][7] == "UNIT_TEST_PASS" \
            and _b[fid][9] == "R06_VERIFIED" and _b[fid][10] == SESSION \
            and _b[fid][11] == T and _b[fid][14] == FP_C14_PRE \
            and _b[fid][13] == FP_C13_PRE[fid] + FP_C13_ADD[fid] + FP_NOTES_B53[fid]
    for fid in TP_FIDS:
        assert _b[fid][2] == "R00_NOT_STARTED" and _b[fid][10] == "S-20261125-003" \
            and _b[fid][13] == TP_C13_PRE + TP_C13_ADD + FP_NOTES_B53_GEN[fid]
    try:
        build_fp(_fp2, T)
        sys.exit("SELF-TEST FAIL: the spent FP build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = [r[:] for r in _fp]
    _bad[1][2] = "R06_IMPLEMENTED"
    try:
        build_fp(_bad, T)
        sys.exit("SELF-TEST FAIL: the drifted FP build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # MT builder on synthetic rows (positive + spent + drifted-tail negatives)
    _mt = [["h"] * 14, ["MOD-OTHER"] + ["x"] * 13,
           ["MOD-039"] + ["y"] * 8 + ["COMPLETED"] + ["z"] * 3
           + ["base" + MT_PRE_TAIL]]
    _mt2 = build_mt(_mt)
    assert _mt2[2][9] == "COMPLETED" and _mt2[2][13].endswith(MT_W53_NOTE)
    try:
        build_mt(_mt2)
        sys.exit("SELF-TEST FAIL: the spent MT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = [r[:] for r in _mt]
    _bad[2][13] = "drifted tail"
    try:
        build_mt(_bad)
        sys.exit("SELF-TEST FAIL: the drifted-tail MT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # MM builder on synthetic rows (positive + spent + drifted negatives)
    _mm = [["h"] * 16, ["MOD-039"] + ["c"] * 10 + ["COMPLETED"] + ["z"] * 3 + ["m39"]]
    for k in range(MM_READY_PRE):
        _mm.append([f"MOD-R{k:02d}"] + ["r"] * 10 + ["READY"] + ["z"] * 3 + [""])
    _mm.append(["MOD-X"] + ["x"] * 10 + ["COMPLETED"] + ["z"] * 3 + ["done"])
    _mm2 = build_mm_all(_mm)
    assert sum(1 for r in _mm2[1:] if r[11] == "COMPLETED") == len(_mm) - 1
    assert all(r[15].endswith(MM_NOTE_B53) for r in _mm2[2:2 + MM_READY_PRE])
    try:
        build_mm_all(_mm2)
        sys.exit("SELF-TEST FAIL: the spent MM build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = [r[:] for r in _mm]
    _bad.pop(2)
    try:
        build_mm_all(_bad)
        sys.exit("SELF-TEST FAIL: the drifted (29-READY) MM build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # IT builder on synthetic rows (positive + spent + status/resolution guards)
    _it = [["h"] * 17,
           ["ISSUE-P07-010", "SUSPECTED_DEFECT/CONCURRENCY", "t",
            "base desc", "f", "MOD-011", "P2", "MEDIUM", "OPEN", "S-A",
            "false", "ps", "", "a", "2026-12-14T00:00:00Z",
            "2026-12-14T00:00:00Z", ""]]
    _it2 = build_it(_it, T)
    assert _it2[1][3].endswith(IT_NOTE_010) and _it2[1][8] == "OPEN" \
        and _it2[1][12] == "" and _it2[1][15] == T
    assert len(_it2) == 3 and _it2[2][0] == "ISSUE-P07-011" \
        and _it2[2][8] == "OPEN" and _it2[2][9] == SESSION \
        and _it2[2][12] == "" and _it2[2][16] == "" and len(_it2[2]) == 17
    try:
        build_it(_it2, T)
        sys.exit("SELF-TEST FAIL: the spent IT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = [r[:] for r in _it]
    _bad[1][8] = "RESOLVED"
    try:
        build_it(_bad, T)
        sys.exit("SELF-TEST FAIL: the resolved-status IT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # BT builder on synthetic rows (positive + duplicate negative)
    _bt = [["h"] * 16, ["P07-B52", "MOD-040", "n", "s", "f", "3", "c", "d",
                        "2", "2", "COMPLETED", PREV_SESSION, "i", "o", "a", "notes"]]
    _bt2 = build_bt(_bt)
    assert _bt2[2][0] == BATCH and _bt2[2][1] == "MOD-039" \
        and _bt2[2][4] == ";".join(BIZ_ADDR)
    try:
        build_bt(_bt2)
        sys.exit("SELF-TEST FAIL: the duplicate BT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ck builder on synthetic rows (positive + drifted/moved-batch negatives)
    _ck = {"notes": "前文" + CK_W9_PREFIX,
           "last_session_id": PREV_SESSION, "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": "P07-B52",
           "current_module_id": "MOD-040", "last_completed_task_id": "P07-B52",
           "last_checkpoint_time": PREV_ANCHOR,
           "next_session_plan": W9_CK_NEXT_PLAN,
           "open_issue_ids": ["ISSUE-P07-010"]}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), T)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["current_batch_id"] == BATCH
    assert _ck2["last_completed_task_id"] == BATCH
    assert _ck2["next_session_plan"] == W53_CK_NEXT_PLAN
    assert "ISSUE-P07-011" in _ck2["open_issue_ids"] \
        and "ISSUE-P07-010" in _ck2["open_issue_ids"]
    assert CK_W9_PREFIX in _ck2["notes"] and _ck2["notes"].startswith("前文")
    _bad = json.loads(json.dumps(_ck))
    _bad["next_session_plan"] = "drifted"
    try:
        build_ck(_bad, T)
        sys.exit("SELF-TEST FAIL: the drifted ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_ck))
    _bad["current_batch_id"] = "P07-B99"
    try:
        build_ck(_bad, T)
        sys.exit("SELF-TEST FAIL: the moved-batch ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # mf builder on synthetic rows (positive + spent negative)
    _mf = {"status": MF_STATUS_OK, "notes": "lead" + MF_W9_PREFIX,
           "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), T)
    assert _mf2["status"] == MF_STATUS_OK
    assert _mf2["notes"].endswith(MF_W53_NOTE)
    try:
        build_mf(_mf2, T)
        sys.exit("SELF-TEST FAIL: the duplicate B53 paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # sh builder on synthetic rows
    _sh2 = build_sh([["h"] * 14, [PREV_SESSION] + ["y"] * 13], T)
    assert len(_sh2) == 3 and _sh2[2][0] == SESSION and _sh2[2][4] == BATCH \
        and _sh2[2][8] == "6" and _sh2[2][10] == "1" \
        and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, T)
        sys.exit("SELF-TEST FAIL: the duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # vr builder on synthetic rows
    _vr = [["h"] * 16,
           ["VAL-P06-002"] + ["x"] * 13
           + [PREV_ANCHOR, "tail" + SNAP171_FOLLOW],
           [VR_TAIL_PREV] + ["x"] * 15]
    _vr2 = build_vr(_vr, T)
    assert _vr2[1][14] == T and _vr2[1][15].endswith(SNAP172_FOLLOW)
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
    _allow_ok = all(common.cred_shape_hits(n) == [n] for n in W53_SHAPE_ALLOWLIST)
    assert _allow_ok, "SELF-TEST FAIL: the allowlist names no longer trip the shape scan"
    try:
        common.scan_new_record_texts("note with " + _synth_cred)
        sys.exit("SELF-TEST FAIL: the scan accepted a credential")
    except SystemExit as e:
        if "credential scan" not in str(e):
            raise
    scan_clean = ["clean text", CK_W53_NOTE, MM_NOTE_B53, MT_W53_NOTE]
    for s in scan_clean:
        assert not common.CRED_RE.search(s) and not common.cred_shape_hits(s), \
            "SELF-TEST FAIL: a record text trips the §12 scan"
    print("SELF-TEST PASS: the R4M face — the FP builder flips exactly the 6 "
          "business rows to the R06 shape (c13 anchors+note compound append, "
          "c14 P06-B14 face untouched) and records the 4 THIRD_PARTY rows at "
          "R00, refusing spent/drifted states; the MT/MM/IT/BT/ck/mf/sh/vr "
          "builders pass the synthetic positives and refuse spent/drifted/"
          "duplicate states (MM flips exactly 30 READY rows; IT appends the "
          "011 row behind the 010 disposition note; ck flips batch/completed "
          "to P07-B53 and adds ISSUE-P07-011 to the open-issue sync); the "
          "deliverable sweep passes on the live bytes at either plane state; "
          "CK/MF/BT/PT/VR/IT/SH/FP/MT/MM/REG live byte-round-trips; the "
          "MOD-040.json serialization caliber pinned; sec.12 boundary "
          "positives/negatives with the W53_SHAPE_ALLOWLIST names verified "
          "to trip the shape scan (the allowlist face stays load-bearing)")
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
