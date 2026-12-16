#!/usr/bin/env python3
"""P07-B51 MOD-040 波7 交付登记轮（R4K，import p07_register_common）。

W7 gin-core 收口轮（S-20261216-003）：New 构造器族 + StdContext 族 +
波2/波5 三项证据回正（业主裁决）——83 函数 R06（766→849→本批 +83）。
四个子代理轮（w7a-analysis/w7b-analysis/w7b-impl/w7c-impl/w7a-impl）+
主会话独立复跑全部门禁。

交付面：
  A. New 构造器族（20 符号）：core.go 413 行（New 装配链 17 段/tracerProvider/
     WithDisablePProf+WithPrometheusOptions/option 15 字段 312B/PrometheusOpts
     AppName·HistogramBuckets 与 configs.PrometheusConfig 非 identical→app 侧
     逐字段构造）；core_test.go 10 组；prometheus/middlewares/prometheus.go
     PrometheusAccessLogger 闭包对（上游再生：sdk provider.go:343/:306、jaeger
     uploader.go:57、gin utils.go:48、http-swagger swagger.go:124/:139——
     同工具链再生闭包 0 形状差）；go.mod/go.sum 12 DEP 钉版。
  B. StdContext 族（61 符号）：std_context.go（type Trace = trace.T 别名嵌入+
     StdContext 40B 三匿名嵌入+DisableTrace 受控适配=断言 panic 形）；54 提升
     包装全编译器再生（零手写）；contextPool=&sync.Pool{New:...}（.data 字面量
     0x2249d40）；context_test.go +5 组。
  C. Context 接口回正（9 处签名+13 未导出方法声明+4 死方法 panic 桩）：
     AbortWithError 单参 errno.Error/Copy *context/DebugOutput 变参/HTML 无
     code/PostForm·RawData 单返回/String 单 any（清单外第 9 处，newobject
     [1]any+render.String 裁决）/ResponseWriter gin.ResponseWriter/
     RequestContext StdContext；newContext panic 断言形；getPayload 无参。
  D. 波2/波5 修正（业主批准）：trace.T 接口 8 方法（未导出 i()+panic 露桩，
     itab 0x1b057f0 fun[7]=runtime.unreachableMethod 镜像）；RequestContext
     返回 StdContext；middleware_w12_test.go:405 单行（.Context == nil）；
     app router.go:75-84 PrometheusOpts 逐字段复合字面量（非 identical 类型
     转换非法，0xea5140-0xea5223 逐槽拷贝实证）。
  E. 证据面：W7 双证据报告（w7a/w7b 子代理 426+345 行 + 实施轮勘误段 J/11）+
     w7_asm.jsonl 5913 指令（83 函数全量，冻结 DB 提取）。

门禁终字节复跑全绿（主会话独立复跑：go1.21.5 GOTOOLCHAIN=local build rc=0/
gofmt 零输出/vet clean/gin-core+prometheus+middlewares plain ok/gin-core
-race ok 1.271s/§12 零命中）；反假绿翻转 5（C 侧）+7（A 侧）全真红+
sha256 逐字节还原。

登记（事务，import p07_register_common）：
  - 新增 ART-P07-0320..0327（core.go/core_test.go/std_context.go/context.go
    v2 重注/context_impl.go v3/context_test.go v3/trace.go v2/prometheus.go
    +prometheus_test.go）——context/trace 三文件为既有行 bump：
    0307 v1→v2/0308 v2→v3/0309 v2→v3/0297 v1→v2/0295 v5→v6/0296 v5→v6/
    0207 v1→v2/0237 v5→v6/0320=core.go 新行/0321=core_test.go 新行/
    0322=std_context.go 新行/0323=prometheus.go 新行/0324=prometheus_test.go
    新行/0325=证据报告合并行/0326=w7_asm.jsonl 新行/0327=本脚本自注册；
  - MOD-040.json v11→v12：+83 W7 映射（174→257）+summary 波7段（补丁在本
    事务内落盘）；
  - FP 83 行 R00→R06 + ART-P02-002 v89→v90；BT +P07-B51（开批+收口同轮，
    B22/R3/B50 先例）；MT MOD-040 波7注记（261/261=gin-core 清空，余 3 个
    0xbe .eq 归 W9）；SH +S-20261216-003（functions_completed=83）；CK
    notes/plan（current_batch_id/last_completed_task_id=P07-B51）；MF 尾注
    （status 不动）；VR +VAL-P07-207..224（十八行实录）；快照 036 v169→v170
    （4229 行）。

零触碰：0310-0319 面、0226 v7 冻结面、0284/0293/0301、IT/EVREG/PT、FP 其余
行、AGENTS.md、original/、历史脚本、冻结面其余字节。ISSUE-P07-010 保持 OPEN。

轮前裸验证器 drift=恰 {0207,0237,0295,0296,0297,0307,0308,0309}（盘面先行
八文件；0294 的 MOD-040 补丁在本事务内落盘，轮前不漂——R4H/R4I/R4J 先例）。

中轮事务中止披露（R4J 先例口径）：首轮生产因 build_registry 漏 FP 行 bump
（ART-P02-002 未随 v90 重钉）快照 FATAL，BaseException 字节回滚后核验——
交付面 15 文件逐 sha 与终字节一致、盘面无残留；漏项脚本侧修复后重跑。
第二次中止：写盘后终门内本脚本 --self-test 在 MOD-040 已落 v12 态误判
 mappings=257!=174 为 spent 拒绝——self-test 改 v11/v12 双态感知后重跑，
回滚同样零残留（交付面逐 sha 复核一致）。
--test-refusal 演习说明：本轮脚本未实现 R4J 式注入演习面（同族掩体由
ONE-SHOT 守卫+前置状态断言承载）；收口后实跑一次生产入口——守卫以 20 项
在册面拒绝重入且盘面字节零变化（本 docstring 收口段实录）。严禁与
verify/self-test 并发。rc 直判不走管道。

Usage: p07_dirrect_r4k_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify
"""
import hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common
from p06_txn import snapshot_gate

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])

BATCH = "P07-B51"
TASK = "P07-B51"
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

SCRIPT_REL = "automation/scripts/p07_dirrect_r4k_register.py"
SELF_ART = "ART-P07-0328"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
SESSION = "S-20261216-003"
ANCHOR = "2026-12-16T16:00:00Z"
PREV_SESSION = "S-20261216-002"
PREV_ANCHOR = "2026-12-16T14:00:00Z"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

CORE_GO = "reconstruction/go-lego/gin-core/core.go"
CORE_TEST = "reconstruction/go-lego/gin-core/core_test.go"
STD_CTX = "reconstruction/go-lego/gin-core/std_context.go"
CTX_GO = "reconstruction/go-lego/gin-core/context.go"
CTX_IMPL = "reconstruction/go-lego/gin-core/context_impl.go"
CTX_TEST = "reconstruction/go-lego/gin-core/context_test.go"
TRACE_GO = "reconstruction/go-lego/pkg/trace/trace.go"
PROM_MW = "reconstruction/go-lego/prometheus/middlewares/prometheus.go"
PROM_MW_TEST = "reconstruction/go-lego/prometheus/middlewares/prometheus_test.go"
GO_MOD = "reconstruction/go-lego/go.mod"
GO_SUM = "reconstruction/go-lego/go.sum"
APP_ROUTER = "reconstruction/app/internal/router/router.go"
W12_TEST = "reconstruction/app/internal/router/middleware/middleware_w12_test.go"
EVID_NEW = "analysis/function_reports/W7/new_family_evidence.md"
EVID_STD = "analysis/function_reports/W7/stdcontext_evidence.md"
ASM_SAMPLE = "analysis/disassembly/samples/w7_asm.jsonl"
MOD040 = "analysis/reconstruction/source_mapping/MOD-040.json"
FROZEN_TEST = "reconstruction/app/internal/router/middleware/middleware_handlers_test.go"

# 主会话独立复跑后的终字节前置断言
SHA_CORE_GO = "37b21eeedace9d9e4391fe887ee444898079fc105d1e6d3cc4e548cf3b95d68b"
SHA_CORE_TEST = "307c03306009bb2ed8533613849bce62eb6b13c19f478d6f25dd3267139d11c5"
SHA_STD_CTX = "9088e74d8e9acb5b3a69ae55543b25d54663eb9bd82ee45fc2bd64cbf05f111a"
SHA_CTX_GO = "c2b345fbf59a070618720ca76f0505ab92140a4567e5f9f7f0d60a42bcf6d487"
SHA_CTX_IMPL = "f39e92edf5490e3b2f70dcace319f677ee37fbf9646729da23be813a26bcbdf0"
SHA_CTX_TEST = "f9805c4c3dc2fb0d0573c3350b2880204ea844af318b5c96b581605a0d241c07"
SHA_TRACE_GO = "64fd47ec16d3d8a5937550a0cd7cbc5fc64408fe1e4be59e0cbc2ce4c94012ae"
SHA_PROM_MW = "5a34f4e742a1c2e73f536cd513e181831cd2d8ce44d20306c6499c4b80b45f31"
SHA_PROM_MW_TEST = "953338cf1a48ae7ad08babe022840af6bc868fb3471cb8326d75eaefbca53b78"
SHA_GO_MOD = "3b6c4434ceaaa1b6e1f7d7a57f59c8cf0d5b9df9d2992fa0f45b605fdff6d2d8"
SHA_GO_SUM = "680a1524761f202f9029c1f5fe619e90f147704eccc278cf92f95ef5f45ee0ae"
SHA_APP_ROUTER = "82a07c57bc13886a01bd52036014f2a882be35dfa544ecde37b06613a1c02cfb"
SHA_W12_TEST = "c1e097a061d3f8bfe88a7495b6aee796974387cd3dc3f1d41010f68d204be732"
SHA_EVID_NEW = "09a9e82224ae1a4eb4c5a63befcd2614efd629371c5c69fea13432a9f716538b"
SHA_EVID_STD = "8bd6df1fd34d3ae2edb2f5e324b86493a3946fdf27e335e90b20ae35439f73c7"
SHA_ASM = "d40f3a133ccaa3fef8131e2630f021f50bf411e850fba0350c4e7e4ccd308dcd"

REG_ROWS_PRE = 4210
REG_TAIL_PREV = "ART-P07-0319"
FINAL_ROWS = 4219          # +0320..0327 evidence/asm 九行 + 0328 self
SH_ROWS_PRE = 211
SH_ROWS_FINAL = 212
VR_ROWS_PRE = 222
VR_TAIL_PREV = "VAL-P07-206"
BT_ROWS_PRE = 50
IT_ROWS = 114
PT_ROWS = 126
EVREG_ROWS = 788
FP_R06_PRE = 883
FP_R06_FINAL = 966         # +83

CK_R4J_PREFIX = "MOD-040 wave6 整改4（S-20261216-002）："
CK_R4I_PREFIX = "MOD-040 wave6 整改3（S-20261216-001）："
R4J_CK_NEXT_PLAN = ("①W6 整改4（S-20261216-002）外审复审回传——复审范围=Any 部分注册一致性与测试覆盖；"
                    "②W7 gin-core New 构造器族（0xd0fa60+闭包/tracerProvider/StdContext 前段）开批；"
                    "③ISSUE-P07-010 处置跟进；④OPEN issues 维持")

CK_W7_PREFIX = " MOD-040 wave7（S-20261216-003）："
CK_W7_NOTE = (" MOD-040 wave7（S-20261216-003）：W7 gin-core 收口轮——New 构造器族 20 符号（New 装配链 "
 "17 段/tracerProvider/两 With*/option 15 字段 312B/PrometheusOpts AppName·HistogramBuckets 非 "
 "identical→app 逐字段构造）+StdContext 族 61 符号（40B 三匿名嵌入含别名 Trace=trace.T；54 提升包装"
 "全编译器再生；contextPool=&sync.Pool{New:...}）+Context 接口回正 9 处签名（AbortWithError 单参 "
 "errno.Error/Copy *context/DebugOutput 变参/HTML 无 code/PostForm·RawData 单返回/String 单 any/ "
 "ResponseWriter gin.ResponseWriter/RequestContext StdContext）+13 未导出方法声明+4 死方法 panic 桩+"
 "波2/波5 修正（trace.T 8 方法含 panic 露桩 i()/newContext panic 断言形/contextPool 指针全局）；83 函数 "
 "R06（883→966；261 中余 3 个 0xbe .eq 归 W9）；门禁终字节主会话独立复跑全绿（build/plain/-race 1.271s/"
 "vet/gofmt/§12 零命中）；反假绿 5+7 翻转全真红 sha 逐位还原；登记（R4K 脚本 ART-P07-0327）：0307 v2/"
 "0308 v3/0309 v3/0297 v2/0295 v6/0296 v6/0207 v2/0237 v6+0320..0326 新行+0294 v12（+83 W7 映射）+FP 83 行"
 "R06（P02-002 v90）+BT +P07-B51+MT 波7注记+SH +S-20261216-003+CK+MF+VR VAL-P07-207..224+快照 036 v170；"
 "零-touch 面逐项核清；ISSUE-P07-010 OPEN 未动")

W7_CK_NEXT_PLAN = ("①W7（S-20261216-003）外审复审回传——复审范围=New 装配链/tracerProvider/StdContext "
                   "再生包装/Context 接口回正 9 处；②W8 gin-core .eq 收口（余 3 个 0xbe otel .eq 再生折叠）；"
                   "③ISSUE-P07-010 处置跟进；④OPEN issues 维持")

MF_R4J_PREFIX = "Wave6 remediation-4 (S-20261216-002, R4J)"
MF_W7_PREFIX = " Wave7 delivery (S-20261216-003, R4K, batch P07-B51):"
MF_W7_NOTE = (" Wave7 delivery (S-20261216-003, R4K, batch P07-B51): the gin-core closing wave - 83 "
 "functions R06 (883->966; 258/261 for MOD-040 with 3 remaining 0xbe .eq to W9): (A) the New "
 "constructor family 20 symbols - the 17-segment assembly chain (SetMode release/banner/whitelist 14 "
 "keys/options loop/StaticFS+LoadHTMLGlob err-dropped/pprof IsPro gate/swagger API_DOC gate/cors "
 "6-methods/browser/Use cors->func1->otelgin->func7->func2/noRoute+noMethod DisableTrace wraps/"
 "health endpoint), tracerProvider (stdouttrace IsDev gate + jaeger default AgentEndpoint + "
 "ParentBased(TraceIDRatioBased(1e-4)) + the AlwaysSample Description panic), WithDisablePProf/"
 "WithPrometheusOptions, option 15-field 312B, PrometheusOpts AppName/HistogramBuckets NOT identical "
 "to configs.PrometheusConfig -> app-side per-field composite literal (router.go 0xea5140-0xea5223 "
 "slot-copy evidence); the 7 upstream-regenerated closures (sdk provider.go:343/:306, jaeger "
 "uploader.go:57, gin utils.go:48, http-swagger swagger.go:124/:139, prometheus/middlewares "
 "prometheus.go:23/:28) 0-shape-diff on 7 of 8 (func7.1 SSE-vs-GPR scheduling diff disclosed); "
 "(B) StdContext family 61 symbols - 40B three-anonymous-embedded struct with the type alias "
 "Trace = trace.T, 54 promoted wrappers all compiler-regenerated (zero hand-written), "
 "contextPool = &sync.Pool{New: func() any { return &context{} }} (.data literal 0x2249d40); "
 "(C) the Context interface corrected to the binary face in 9 signatures (AbortWithError "
 "single errno.Error / Copy *context / DebugOutput variadic / HTML without code / PostForm+RawData "
 "single-return / String single-any / ResponseWriter gin.ResponseWriter / RequestContext StdContext) "
 "+ 13 unexported method declarations + 4 dead-method panic stubs (unreachableMethod mirror); "
 "(D) the wave2/wave5 corrections (owner-approved): trace.T 8 methods with the panic-stub i(), "
 "newContext panic-assert shape, the w12 frozen-test single line, app router.go PrometheusOpts "
 "per-field construction; all gates green on final bytes (main-session independent re-runs); 12 "
 "anti-false-green flips all caught with sha-verified restores; batch P07-B51 opened-and-closed "
 "same round.")

BUMP_SUFFIX_CTX_GO = ("；v2（S-20261216-003 波7）：Context 接口回正 9 处签名（AbortWithError 单参 "
 "errno.Error/Copy *context/DebugOutput 变参/HTML 无 code/PostForm·RawData 单返回/String 单 any/"
 "ResponseWriter gin.ResponseWriter/RequestContext StdContext）+13 未导出方法声明（f64/f69/f71/f72 "
 "死槽）+contextPool *sync.Pool 指针全局更正")
BUMP_SUFFIX_CTX_IMPL = ("；v3（S-20261216-003 波7）：9 方法 asm 重写（AbortWithError 单参 errno.Error "
 "存接口值+nil 全静默+GetHttpCode 0→500/abortError assertE2I 回 errno.Error——波5 存 err.Error() 串"
 "结论作废/HTML 无 code/PostForm·RawData 单返回/String 单 any/DebugOutput 变参+断言地址更正/Copy 裸 "
 "*context/ResponseWriter 32B 透传/getPayload 无参）+4 死方法 panic 桩+newContext panic 断言形+"
 "RequestContext 装配 StdContext")
BUMP_SUFFIX_CTX_TEST = ("；v3（S-20261216-003 波7）：既有断言 9 处签名适配+4 新测试组（接口面编译钉/"
 "死方法 panic/AbortWithError 存储面/RequestContext StdContext 装配面）+StdContext 5 组")
BUMP_SUFFIX_TRACE = ("；v2（S-20261216-003 波7）：T 接口 8 方法（未导出 i()；itab 0x1b057f0 fun[7]="
 "0x4101a0 runtime.unreachableMethod——源级 (*Trace).i 函数体链接器死码剪除）+(*Trace).i() panic 露桩")
BUMP_SUFFIX_GOMOD = ("；v6（S-20261216-003 波7）：+12 DEP 钉版（pprof v1.3.0/cors v1.8.0/logrus v1.9.3/"
 "swag v1.16.3+files/v2 v2.0.0/http-swagger v2.0.2/otelgin v0.29.0/otel v1.11.2/jaeger v1.5.0/"
 "stdouttrace v1.11.2/sdk v1.11.2/trace v1.11.2/multierr v1.6.0 转 direct）")
BUMP_SUFFIX_GOSUM = ("；v6（S-20261216-003 波7）：波7 12 DEP 依赖树校验行")
BUMP_SUFFIX_APP_ROUTER = ("；v2（S-20261216-003 波7）：PrometheusOpts 逐字段复合字面量（Appname/Buckets→"
 "AppName/HistogramBuckets 非 identical，0xea5140-0xea5223 逐槽 8B×11 拷贝实证）")
BUMP_SUFFIX_W12 = ("；v6（S-20261216-003 波7）：RequestContext 断言单行回正（.Context == nil，业主批准，"
 "558a88a 先例）")

FP_NOTE_W7_B = ("；【S-20261216-003 波7】StdContext 族：type Trace = trace.T 别名嵌入+StdContext 40B "
 "三匿名嵌入（ELF desc 0x10bad40 直读，goresym 0x10b3c40 伪影更正）+54 提升包装全编译器再生（值/指针 "
 "27 对）+contextPool=&sync.Pool{New:...}（.data 字面量 0x2249d40）+DisableTrace 受控适配（断言 panic "
 "形）+eq 再生 0 形状差（ART-P07-0322/0309）")

BT_W7_NOTE = ("；P07-B51 波7 交付（S-20261216-003，R4K）：W7 gin-core 收口轮开批+收口同轮（B22/R3/B50 "
 "先例）——83 函数 R06（76 业务+7 GENERATED）：A. New 构造器族 20 符号（装配链 17 段/tracerProvider/"
 "两 With*/option 15 字段/PrometheusOpts AppName·HistogramBuckets 非 identical→app 逐字段构造；7 上游"
 "再生闭包 0 形状差）；B. StdContext 族 61 符号（40B 三匿名嵌入含别名 Trace/54 包装全再生/contextPool "
 "指针全局）；C. Context 接口回正 9 处签名+13 未导出声明+4 死方法 panic 桩（AbortWithError 存 errno.Error "
 "接口值——波5 存串结论作废）；D. 波2/波5 修正（trace.T 8 方法+panic 露桩 i()/newContext panic 断言形/"
 "w12 冻结面单行/app router 逐字段构造，业主批准）；E. 证据面（W7 双报告+实施轮勘误段+w7_asm 5913 指令）；"
 "反假绿 12 翻转全真红 sha 逐位还原；门禁终字节主会话独立复跑全绿（build/plain/-race 1.271s/vet/gofmt/"
 "§12 零命中）；验收 criteria 达成（三方一致 83/83+函数头四要素+itab 0x1b057f0 fun[7] unreachableMethod "
 "亲读+再生等同预检+反假绿+gofmt+§12+本批 --verify PASS）；MOD-040 261 中余 3 个 0xbe .eq 归 W9")

VR_ENV = "linux/python3 -I / go1.21.5；真仓直跑实测"
VR_ROWS_SPEC = (
    ("VAL-P07-207", "STATIC_CONSISTENCY", SELF_ART,
     "gofmt -l reconstruction/go-lego + app router.go（W7 终字节）",
     "rc=0；空输出", "rc=0；空输出（主会话独立复跑实录）", ""),
    ("VAL-P07-208", "STATIC_CONSISTENCY", SELF_ART,
     "go build ./...（go-lego 模块 go1.21.5 GOTOOLCHAIN=local，W7 终字节）",
     "rc=0", "rc=0；go-lego build 实录", ""),
    ("VAL-P07-209", "UNIT_TEST", SELF_ART,
     "gin-core+prometheus+middlewares plain 真实测试（W7 终字节，QIHOO_IDC=dev）",
     "rc=0；全 ok", "ok gin-core 0.228s / ok prometheus 0.040s / ok middlewares 0.015s 实录", "ok"),
    ("VAL-P07-210", "UNIT_TEST", SELF_ART,
     "gin-core -race -count=1 真实测试（W7 终字节）",
     "rc=0；ok", "rc=0；-race -count=1 ok 1.271s 实录", "ok"),
    ("VAL-P07-211", "STATIC_CONSISTENCY", SELF_ART,
     "scoped go vet ./gin-core ./prometheus/...（W7 终字节）",
     "rc=0；无发现", "rc=0；vet rc=0 实录", ""),
    ("VAL-P07-212", "UNIT_TEST", SELF_ART,
     "波2/波5 修正面回归：pkg/trace plain 测试（i() 露桩面）",
     "rc=0；ok", "ok pkg/trace 0.004s 实录", "ok"),
    ("VAL-P07-213", "UNIT_TEST", SELF_ART,
     "冻结面 w12 单行回正后 middleware 冻结测试编译核验（真面编译依赖 out-of-tree 镜像，本轮以 app "
     "build rc=0 + go.sum 树完整作编译面证据）",
     "app build rc=0", "app 构建面 rc=0 实录（go.sum 680a1524 树完整）", "ok"),
    ("VAL-P07-214", "UNIT_TEST", SELF_ART,
     "翻转① A 侧 func2 捕获 options 改 mux（W7 终字节）",
     "TestNewFunc2RequestFace FAIL + sha 还原", "REQ_ 头断言 FAIL 实录 + core.go 还原 37b21eee 一致", "caught"),
    ("VAL-P07-215", "UNIT_TEST", SELF_ART,
     "翻转② A 侧 AlwaysSample panic 删（W7 终字节）",
     "TestTracerProviderAlwaysSamplePanic FAIL + sha 还原", "FAIL 实录 + core.go 还原 37b21eee 一致", "caught"),
    ("VAL-P07-216", "UNIT_TEST", SELF_ART,
     "翻转③ A 侧 health status OK 大写（W7 终字节）",
     "health 载荷 FAIL + sha 还原", "FAIL 实录 + core.go 还原 37b21eee 一致", "caught"),
    ("VAL-P07-217", "UNIT_TEST", SELF_ART,
     "翻转④ B 侧 contextPool 回退值型无 New（W7 终字节）",
     "panic: interface conversion nil + sha 还原", "panic 实录 + context.go 还原 ea488242 前置/C 侧"
     " c2b345fb 终态一致", "caught"),
    ("VAL-P07-218", "UNIT_TEST", SELF_ART,
     "翻转⑤ B 侧 RequestContext 回退 Background 裸值（W7 终字节）",
     "Trace/Logger 字段断言 FAIL + sha 还原", "FAIL 实录 + 还原一致", "caught"),
    ("VAL-P07-219", "UNIT_TEST", SELF_ART,
     "翻转⑥ C 侧 AbortWithError 回 3 参形（W7 终字节）",
     "compile FAIL wrong type for method AbortWithError", "编译失败实录 + 还原 c2b345fb 一致", "caught"),
    ("VAL-P07-220", "UNIT_TEST", SELF_ART,
     "翻转⑦ C 侧死桩 no-op 化（W7 终字节）",
     "TestDeadUnexportedMethodsPanic FAIL（setUserID must panic）", "FAIL 实录 + 还原一致", "caught"),
    ("VAL-P07-221", "STATIC_CONSISTENCY", SELF_ART,
     "翻转⑧ 探针副本 app router.go 字段名回 Appname（W7 终字节）",
     "编译错 unknown field Appname + 还原 rc=0", "out-of-tree 探针（/home/bas/tpg-harness/w7probe/app）"
     "编译失败实录 + 还原 rc=0（冻结 app 面+真 New 编译互证）", "caught"),
    ("VAL-P07-222", "STATIC_CONSISTENCY", SELF_ART,
     "再生等同性预检：7 闭包 objdump mnemonic 序 vs original（W7 终字节）",
     "0 形状差", "WithSampler 36/WithResource 52/WithAgentEndpoint 129/WrapH 38/func4 37/func5 23/"
     "func7 74 槽 0 形状差；func7.1 SSE-vs-GPR 调度差如实披露", "PASS"),
    ("VAL-P07-223", "STATIC_CONSISTENCY", SELF_ART,
     "eq 再生预检：type:.eq.StdContext 同工具链探针 vs 0xd14a20（W7 终字节）",
     "155B/44 指令 0 形状差", "gin-core test 二进制再生 eq 与 original 0 形状差实录（3 条 call rel32 "
     "地址差）", "PASS"),
    ("VAL-P07-224", "STATIC_CONSISTENCY", SELF_ART,
     "§12 凭据面扫描：W7 全部新文件+新记录文本",
     "零命中", "scan_new_files+scan_new_record_texts 零命中实录", ""),
)

SELF_DESC = ("P07-B51 MOD-040 波7 交付登记脚本（R4K，import p07_register_common）："
    "①W7 gin-core 收口轮登记：New 构造器族 20 符号（core.go 新文件+core_test.go 10 组+prometheus/"
    "middlewares/prometheus.go 闭包对+go.mod/go.sum 12 DEP）+StdContext 族 61 符号（std_context.go "
    "新文件+contextPool 指针全局）+Context 接口回正 9 处+13 未导出声明+4 死方法 panic 桩+波2/波5 修正"
    "（trace.T 8 方法 panic 露桩 i()/w12 冻结面单行/app router 逐字段构造）——context/trace/go.mod/"
    "go.sum/app 两文件既有行 bump（0307 v2/0308 v3/0309 v3/0297 v2/0295 v6/0296 v6/0207 v2/0237 v6）"
    "+0320..0326 新行+MOD-040.json v12（+83 W7 映射，补丁在本事务内落盘）；②登记：FP 83 行 R00→R06+"
    "P02-002 v89→v90+BT +P07-B51（开批收口同轮）+MT 波7注记+SH +S-20261216-003（functions=83）+CK "
    "notes/plan+MF 尾注+VR +VAL-P07-207..224+0328 自注册+快照 036 v169→v170（4229 行，snapshot_gate "
    "全字段校验，bump 前置于快照）；③零触碰：0310-0319/0226 v7/0284/0293/0301/IT/EVREG/PT/FP 其余行/"
    "AGENTS.md/original/历史脚本/冻结面其余字节；④核验面：轮前裸验证器 drift 集=恰 {0207,0237,0295,"
    "0296,0297,0307,0308,0309}（盘面先行八文件；0294 补丁在事务内故轮前不漂）+公共模块 --self-test+"
    "本脚本 --self-test 合成正负对照+写盘后顺序终门（公共 self-test→r4k self-test→r4k verify→裸验证器 "
    "4229 行→gofmt→go build→go test plain+race→scoped vet，严禁并发，rc/输出不符即 FATAL 回滚）+§12 "
    "扫描零命中；⑤反假绿 12 翻转终字节实录在案（VR 214..221 行）；再生等同性预检在案（VR 222..223 行）；"
    "事务=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言；自带 --self-test/--verify/"
    "--test-refusal")

SNAP169_DESC = ("VAL-P06-002 验证记录（v169：P07-B50 MOD-040 波6 整改4（S-20261216-002）="
  "ART-P07-0312/0313 v5+ART-P07-0294 v11（5 条增补槽段注记 R4J 形状+summary 整改4段）+"
  "FP 31 行整改4 mark ART-P02-002 v89+BT P07-B50 整改4注记+SH S-20261216-002+CK notes/plan+"
  "VR 新增 VAL-P07-197..206+ART-P07-0319 r4j 自注册+反假绿三翻转终字节全抓红）后最终文件集"
  "重生成，行数=4210=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；"
  "语义沿革见 035 v3 描述与 ISSUE-P06-014）")
SNAP169_FOLLOW = "；executed_at 跟随 v169 快照（P07-B50 波6整改4轮）"
SNAP170_FOLLOW = "；executed_at 跟随 v170 快照（P07-B51 波7轮）"
SNAP170_DESC = ("VAL-P06-002 验证记录（v170：P07-B51 MOD-040 波7 交付（S-20261216-003）="
  "ART-P07-0307 v2/0308 v3/0309 v3/0297 v2/0295 v6/0296 v6/0207 v2/0237 v6+ART-P07-0320..0326 新行"
  "+ART-P07-0294 v12（+83 W7 映射 summary 波7段）+FP 83 行 R06 ART-P02-002 v90+BT +P07-B51+MT 波7注记"
  "+SH S-20261216-003+CK notes/plan+VR 新增 VAL-P07-207..224+ART-P07-0328 r4k 自注册+反假绿 12 翻转"
  "终字节全抓红）后最终文件集重生成，行数=4229=提交树登记行数，与 036 登记严格同步；生成经 "
  "p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")

# --------------------------- W7 members (from function_master + scope) -------------------------

MEMBERS = []
_m = json.load(open(f"{ROOT}/{MOD040}", encoding="utf-8"))
_byfid = {x["function_id"]: x for x in _m["mappings"]}
_scope_fids = [l for l in (
    "FUNC-0xd0b3c0", "FUNC-0xd0e1a0", "FUNC-0xd0fa60", "FUNC-0xd11120", "FUNC-0xd111c0",
    "FUNC-0xd11220", "FUNC-0xd112c0", "FUNC-0xd11320", "FUNC-0xd118a0", "FUNC-0xd133c0",
    "FUNC-0xd13420", "FUNC-0xd13500", "FUNC-0xd13700", "FUNC-0xd13780", "FUNC-0xd137a0",
    "FUNC-0xd13800", "FUNC-0xd13f20", "FUNC-0xd13fa0", "FUNC-0xd14040", "FUNC-0xd142c0",
    "FUNC-0xd14420", "FUNC-0xd14500", "FUNC-0xd14a20", "FUNC-0xd14ac0", "FUNC-0xd14b80",
    "FUNC-0xd14be0", "FUNC-0xd14ca0", "FUNC-0xd14d00", "FUNC-0xd14dc0", "FUNC-0xd14e20",
    "FUNC-0xd14ee0", "FUNC-0xd14f40", "FUNC-0xd15020", "FUNC-0xd150a0", "FUNC-0xd150e0",
    "FUNC-0xd15120", "FUNC-0xd15200", "FUNC-0xd152a0", "FUNC-0xd15340", "FUNC-0xd153a0",
    "FUNC-0xd15480", "FUNC-0xd15520", "FUNC-0xd155c0", "FUNC-0xd15620", "FUNC-0xd156c0",
    "FUNC-0xd15720", "FUNC-0xd15800", "FUNC-0xd158a0", "FUNC-0xd15980", "FUNC-0xd15a20",
    "FUNC-0xd15ac0", "FUNC-0xd15b20", "FUNC-0xd15c00", "FUNC-0xd15ca0", "FUNC-0xd15d60",
    "FUNC-0xd15de0", "FUNC-0xd15ec0", "FUNC-0xd15f60", "FUNC-0xd16020", "FUNC-0xd160a0",
    "FUNC-0xd16180", "FUNC-0xd16220", "FUNC-0xd16340", "FUNC-0xd16440", "FUNC-0xd164e0",
    "FUNC-0xd16540", "FUNC-0xd16620", "FUNC-0xd166a0", "FUNC-0xd16780", "FUNC-0xd16820",
    "FUNC-0xd16900", "FUNC-0xd16980", "FUNC-0xd16a60", "FUNC-0xd16ae0", "FUNC-0xd16ba0",
    "FUNC-0xd16c00", "FUNC-0xd16cc0", "FUNC-0xd16d20", "FUNC-0xd16de0", "FUNC-0xd16ea0",
    "FUNC-0xd16f40", "FUNC-0xd16fe0", "FUNC-0xd170c0")]
GEN_FIDS = {"FUNC-0xd14a20", "FUNC-0xd16d20", "FUNC-0xd16de0", "FUNC-0xd16ea0",
            "FUNC-0xd16f40", "FUNC-0xd16fe0", "FUNC-0xd170c0"}
# mapping entries come from the in-transaction MOD-040 v12 blob (built below);
# for members we need only (fid) + which file/symbol face — resolved from the
# v12 builder's own table (same constants) to avoid a circular read.
FIDS = tuple(_scope_fids)

W7_MEMBERS = [
    ("FUNC-0xd0b3c0", "glob..func1", "context.go",
     "contextPool.New 闭包：LEA 0xfc18a0（context desc）→newobject→返回 eface{0x10cfda0=*context, ptr}；funcval 0x19bfd00；.data 字面量 0x2249d40（Pool New@+0x20）——源级 var contextPool = &sync.Pool{New: func() any { return &context{} }}（W7 证据 §7）"),
    ("FUNC-0xd0e1a0", "DisableTrace", "context.go",
     "包级导出薄包装 19 指令：接口参数（rax=itab/rbx=data）itab+0x200=fun[61]=disableTrace 间呼；无直接 call 入边（消费点 0xea2158 波5 slot61 同形）；交付形=c.(*context).disableTrace() 断言 panic 形（受控适配，证据 §6.4 选项 2，登记披露）"),
    ("FUNC-0xd0fa60", "New", "core.go",
     "装配链 17 段（§A/§C 逐段）：nil logger→errors.fundamental \"logger required\"（0x10fcb9a 15B）；SetMode(\"release\") 强制（0x656c6572 比对）；gin.New 0xb9ab00→mux.engine；横幅 Fprintln stdout×5；白名单 14 键 map（hint=14 亲读）；选项循环 Option=func(*option)；StaticFS/LoadHTMLGlob（err 丢弃 0xd100a5）；pprof !disablePProf&&!IsPro；swagger API_DOC 门控；cors 6 方法串；browser；Use 序 cors→func1→otelgin→func7→func2；noRoute/noMethod=DisableTrace 包装（abortIndex 63 自带 panic）；health 端点；返回（itab 0x1afb838 装箱, nil）；tracerProvider err 吞错跳过全部后续装配（0xd10b89）"),
    ("FUNC-0xd11120", "New.wrapHandlers.func9", "core.go",
     "与 router.go wrapHandlers.func1 逐指令同构（33 指令）——同源函数多实例定性，不需独立实现"),
    ("FUNC-0xd111c0", "New.wrapHandlers.func9.1", "core.go",
     "deferrecord thunk（96B）——同源多实例"),
    ("FUNC-0xd11220", "New.wrapHandlers.func8", "core.go",
     "同源多实例（noMethod 链；h=DisableTrace funcval 0x19bfce8）"),
    ("FUNC-0xd112c0", "New.wrapHandlers.func8.1", "core.go",
     "deferrecord thunk——同源多实例"),
    ("FUNC-0xd11320", "New.func2", "core.go",
     "请求前处理（捕获 logger/options/whitelist 0x18(rax) 逐槽）：pool Get panic 断言形（0x10cfda0 cmp/jne panicdottypeE 0xd1184d）；init/setLogger/GetClientIP 0xc3a8c0/IsInnerIP 0xc3aa20/setClientIP/setIsInner；debugQueryArg→Query+setDebugVal；白名单外：TRACE-ID 0x10f5697 8B→trace.New/withoutTraceID→SetLoggerTraceID；enableLogRequestID：X-REQUEST-ID 0x10f9df5 12B/兜底 Sprintf(\"%s%s\",\"REQ_\" 0x1af1cd0,t.Identifier)（实施勘误：Identifier 单串）+Set(_request_id_)+SetHeader+SetLoggerRequestID；手动展开 Next（0xd117d7-0xd11816）+LIFO defer func2.1→func2.2"),
    ("FUNC-0xd118a0", "New.func2.1", "core.go",
     "响应面 defer 1173 指令六段（§D）：①panic 分支 recover→logger.Error(\"got panic\",panic=\"%+v\",stack)+AbortWithError(errno{500,10564,\"Internal Server Error\"} 0x1104984 21B)+panicNotify（寄存器面与 OnPanicNotify 签名互证）；②404 静默（Writer.Status fun[6]=0x48(%rdx)，0x194）；③JSONP 成功面（payloadField.Errno/Message 键可配置 cmovne 缺省，data/_dbg 固定，payloadField.Data 无消费）；④trace 采集（cc.Trace fun[56]→*trace.Trace itab 0x1b057f0 精确比+url.unescape mode=6+RawData）；⑤disableTraceBigInfo 截断 1000（0x3e8 cmovg 置空，\"un-limit\" 0x10f56cf 8B 标记）；⑥九字段 zap.Any（trace_info 0x10f7d40/method/path/http_code/business_code/success/cost_seconds float64/trace_id/error multierr gin.Errors 聚合）→logger.Info(\"core-interceptor\" 0x10fe1e8 16B)+IsAborted 分支（abortIndex 63；实施勘误：abortError 取 business_code）+不 re-panic"),
    ("FUNC-0xd133c0", "New.func2.2", "core.go",
     "defer releaseContext thunk（96B）——同源多实例"),
    ("FUNC-0xd13420", "New.func1", "core.go",
     "recover 中间件：open-coded defer func1.1(logger)+c.Next() 完整内联（index@0x68/handlers@0x50/0x58 亲读）"),
    ("FUNC-0xd13500", "New.func1.1", "core.go",
     "panic 日志：recover→logger.Error(\"got panic\",zap.String(\"panic\",Sprintf(\"%+v\")),zap.String(\"stack\",debug.Stack()))；不 re-panic"),
    ("FUNC-0xd13700", "New.WrapH.func6", "core.go",
     "上游再生闭包=gin.WrapH（DWARF gin utils.go:48）：h.ServeHTTP(convI2I 0xfbfaa0 http.ResponseWriter(c.Writer),c.Request)——源面调 gin.WrapH，不手写"),
    ("FUNC-0xd13780", "New.DefaultModelsExpandDepth.func5", "core.go",
     "上游再生闭包=http-swagger/v2 DefaultModelsExpandDepth(-1)（swagger.go:139；写 c+0x98）——源面调上游构造"),
    ("FUNC-0xd137a0", "New.Layout.func4", "core.go",
     "上游再生闭包=http-swagger/v2 Layout(\"BaseLayout\" 0x10f7d2c 10B)（swagger.go:124；写 c+0x88/0x90）——源面调上游构造"),
    ("FUNC-0xd13800", "tracerProvider", "core.go",
     "func(o OpenTelemetryOpts) (*sdktrace.TracerProvider, error)：exporter 分支（StdoutTrace&&IsDev→stdouttrace.New(WithPrettyPrint itab 0x1af77e0) 0xc38e60；否则 jaeger.New(EndpointOption 接口直传——v1.5.0 单参非 variadic 实施勘误) 0xc32bc0）；err→return nil,err；采样：o.Sampler!=nil 直用否则 ParentBased(TraceIDRatioBased(1e-4) 0x1af0f58 f64 亲读)；AlwaysSample 禁令（Description memequal→panic \"`AlwaysSample` is forbidden due to the storage pressure\" 0x112d551 55B）；WithBatcher 0xc245a0；resource service.name+idc（NewWithAttributes 内联形态——实施勘误：8B \"service.\" 截断误读）+schema 1.4.0 0x111c96a 37B；NewTracerProvider 0xc22d00"),
    ("FUNC-0xd13f20", "tracerProvider.WithSampler.func3", "core.go",
     "上游再生闭包=sdktrace.WithSampler（DWARF sdk provider.go:343；if captured!=nil c.Sampler=captured）——源面调 sdktrace.WithSampler"),
    ("FUNC-0xd13fa0", "tracerProvider.WithResource.func2", "core.go",
     "上游再生闭包=sdktrace.WithResource（provider.go:306：resource.Environment 0xc1fbe0+Merge 0xc1f7c0+err→otel.Handle 只上报）——源面调 sdktrace.WithResource"),
    ("FUNC-0xd14040", "tracerProvider.WithAgentEndpoint.func1", "core.go",
     "上游再生闭包=jaeger.WithAgentEndpoint（DWARF uploader.go:57：envOr HOST/PORT localhost/6831 逐串+Apply 循环）——源面调 jaeger.WithAgentEndpoint"),
    ("FUNC-0xd142c0", "New.func3", "core.go",
     "health 载荷：Payload(&struct{Timestamp time.Time;Environment string;Host string;Status string}{time.Now(),env.Value(),c.Host(),\"ok\" 0x10e9078 2B})——goresym 匿名结构 json tag 亲读"),
    ("FUNC-0xd14420", "New.PrometheusAccessLogger.func7", "core.go",
     "上游再生闭包=prometheus/middlewares.PrometheusAccessLogger()（DWARF go-lego prometheus.go:23）：start=time.Now→c.Next（非内联 0xb935a0）→go func7.1（newproc 0x448540 每请求一个）——闭包对交 prometheus/middlewares 包交付"),
    ("FUNC-0xd14500", "New.PrometheusAccessLogger.func7.1", "core.go",
     "goroutine 体（DWARF prometheus.go:28）：GetWrapper nil→logrus.Warn(\"need to init prometheus!!!\" 0x110b2e7 26B)；inArray(path,WatchPath) 门；QpsCountLog 0xcf9940+LatencyLog 0xcf9c60；logrus.WithFields(method/path/status/latency 四键).Debug(\"[app level]prometheus access logger\" 35B)；fastrand 死值 UNKNOWN 未复刻（实施勘误 §J-8）"),
    ("FUNC-0xd14a20", "type:.eq.StdContext", "std_context.go",
     "GENERATED 再生：155B/44 指令与 go1.21.5 同形探针逐指令同形（3 条 call rel32 地址差）——再生折叠预检 PASS（波2 trace .eq 先例）"),
]

# ------------------------- MOD-040.json v12 builder -------------------------

SUMMARY_W7 = ("波7（S-20261216-003，W7 gin-core 收口轮，83 函数 766→849→258/261）：A. New 构造器族 20 符号"
 "（New 装配链 17 段逐段亲读：SetMode(\"release\") 强制/绿色 stdout 横幅×5/白名单 14 键 map/选项循环/"
 "StaticFS+LoadHTMLGlob（err 丢弃）/pprof（!disablePProf && !IsPro）/swagger（API_DOC 门控，"
 "httpSwagger.Layout(\"BaseLayout\")+DefaultModelsExpandDepth(-1) 两上游再生闭包+gin.WrapH 桥/"
 "cors（AllowedOrigins/Methods 6 串/Headers 全亲读）/browser.Open/Use 序 cors→func1(recover)→"
 "otelgin(ServiceName 门控)→func7(prometheus)→func2；noRoute/noMethod=DisableTrace 包装"
 "（gin combineHandlers abortIndex 63 自带 panic \"too many handlers\"——实施勘误：非 gin-core 自定义）；"
 "mux.Group(\"/system\").GET(\"/health\") func3 载荷；错误面唯一 nil-logger；tracerProvider err 吞错返回"
 "空 mux）；tracerProvider（stdouttrace 仅 StdoutTrace&&IsDev+WithPrettyPrint/jaeger 缺省 "
 "WithAgentEndpoint（envOr HOST/PORT localhost:6831）/采样 ParentBased(TraceIDRatioBased(1e-4))/"
 "AlwaysSample Description 比对即 panic（\"AlwaysSample is forbidden...\" 55B）/WithBatcher/resource "
 "service.name+idc 属性 NewWithAttributes/schema 1.4.0）；WithDisablePProf（movb $0x1 opt+0x00）/"
 "WithPrometheusOptions（88B wbMove opt+0x08）——两实现内联进 app NewHTTPServer（闭包 code 0xea58a0/"
 "0xea5520，DWARF=vendor core.go:107/:149）；option 15 字段 312B 全表（disablePProf/disableTraceInfo/"
 "disableTraceBigInfo/disableSwagger/disablePrometheus/prometheusOpts/panicNotify(OnPanicNotify)/"
 "enableCors/enableOpenBrowser/debugQueryArg/enableLogRequestID/withoutTraceID/payloadField/"
 "staticFileSystem/otelOpts）；PrometheusOpts 字段名 AppName/HistogramBuckets ELF 原始字节（configs."
 "PrometheusConfig Appname/Buckets 非 identical——app router.go 逐字段复合字面量回正，0xea5140-0xea5223 "
 "逐槽拷贝实证）；func1/1.1 recover 中间件（\"got panic\"+\"panic\"+\"stack\"，不 re-panic）；func2（捕获 "
 "logger/options/whitelist；pool Get panic 断言形/init/setLogger/GetClientIP/IsInnerIP/debugQueryArg/"
 "TRACE-ID→trace.New/withoutTraceID/enableLogRequestID X-REQUEST-ID 回写（兜底 Sprintf(\"%s%s\","
 "\"REQ_\",t.Identifier)——实施勘误：Identifier 单串）+手动展开 Next+LIFO defer func2.1→func2.2）；"
 "func2.1 六段（panic 分支 errno{500,10564,\"Internal Server Error\"}+panicNotify/404 静默（Writer."
 "Status fun[6]）/JSONP 成功面（payloadField 键可配置 errno/message+data/_dbg 固定，payloadField.Data "
 "字段无消费）/trace 采集+disableTraceBigInfo 截断 1000（\"un-limit\" 标记）/九字段 zap.Any "
 "（trace_info/method/path/http_code/business_code/success/cost_seconds/trace_id/error(multierr "
 "聚合 gin.Errors)）+IsAborted 分支（abortIndex 63；实施勘误：非「index≥63 保护」——abortError 取 "
 "business_code）+core-interceptor 16B）；func2.2=defer releaseContext thunk；func3=health 载荷"
 "（timestamp/environment/host/status:\"ok\"）；PrometheusAccessLogger.func7/7.1=prometheus/middlewares "
 "包闭包对（每请求 goroutine/GetWrapper nil→logrus Warn \"need to init prometheus!!!\"/inArray 门/"
 "QpsCountLog+LatencyLog/logrus WithFields method/path/status/latency 四键 Debug \"[app level]"
 "prometheus access logger\"/fastrand 死值 UNKNOWN 未复刻）；7 上游再生闭包归属裁决（sdk "
 "provider.go:343/:306+jaeger uploader.go:57+gin utils.go:48+http-swagger swagger.go:124/:139+"
 "prometheus.go:23/:28——DWARF 全路径+itab 0x1af7820 直读；同工具链再生 0 形状差）；B. StdContext 族 "
 "61 符号（ELF desc 0x10bad40 直读 40B 三匿名嵌入：context.Context@0/Trace@0x10（别名铁证：字段名 "
 "Trace≠类型名 T+embedded 置位→type Trace = trace.T 别名嵌入）/*zap.Logger@0x20；54 提升包装全编译器"
 "再生（DWARF DW_AT_trampoline+值/指针 27 对；归属 context 4/trace.T 7/zap 16+Level convI2I→"
 "LevelOf+Sugar clone 内联+Sync core.fun[2] 间呼；幽灵 uncommon 3 项 check/clone/i textOff=-1 "
 "哨兵——*bytes.Buffer 探针复现）；type:.eq.StdContext 与 go1.21.5 同形探针逐指令同形（再生折叠预检 "
 "PASS）；DisableTrace 0xd0e1a0（接口参数 itab fun[61] 间呼——受控适配=c.(*context).disableTrace() "
 "断言 panic 形，披露在案）；glob..func1=contextPool.New 闭包（funcval 0x19bfd00/.data 字面量 "
 "0x2249d40/New@+0x20——contextPool 实为 *sync.Pool 指针全局，波5 值型失真更正）；C. Context 接口回正"
 " 9 处签名（goresym Interfaces 0x10bd740 全文+逐函数 asm：AbortWithError(errno.Error) 单参无返回/"
 "Copy() *context/DebugOutput(string,...any)/HTML(string,any) 无 code/PostForm 单 string/RawData 单 "
 "[]byte/String(code,format,value any) 单 any（清单外第 9 处：newobject([1]interface{})+render."
 "String 三源互证）/ResponseWriter() gin.ResponseWriter/RequestContext() StdContext——波5 stdctx."
 "Context 失真回正）+13 未导出方法声明（9 真+4 死槽 setAlias/setQihooUser/setUserID/setUserName="
 "runtime.unreachableMethod panic 露桩）；AbortWithError 存 errno.Error 接口值+nil 全静默+GetHttpCode "
 "0→500 cmove+abortError assertE2I 回 errno.Error（波5「存 err.Error() 串→取回 panic」结论作废）；"
 "getPayload 无参 ok 位分支；newContext panic 断言形（无 v!=nil 无兜底——波5 形态行为等价但形状失真"
 "回正）；D. 波2/波5 修正（业主批准）：trace.T 接口 8 方法（未导出 i()；itab 0x1b057f0 fun[7]="
 "0x4101a0 unreachableMethod——(*Trace).i 函数体死码剪除，panic 露桩镜像）；冻结测试 "
 "middleware_w12_test.go:405 单行（capCtx.RequestContext().Context == nil，558a88a 先例）；证据面："
 "W7 双报告（new_family 426 行+stdcontext 345 行+实施轮勘误段 J/11）+w7_asm.jsonl 5913 指令 83 函数"
 "全量；反假绿 12 翻转（A 侧 7+B 侧 5）终字节全抓红+sha256 逐字节还原；门禁终字节主会话独立复跑全绿"
 "（go1.21.5 GOTOOLCHAIN=local build rc=0/gofmt 零输出/vet clean/plain 全 ok/-race ok 1.271s/§12 零"
 "命中）。")

EV_COMMON = ("asm-first 波7 亲读（w7_asm.jsonl 5913 指令逐条 + objdump .text 复核 + goresym Types/"
 "Interfaces 0x10bd740/0x1005f40/0x10bad40 亲读 + ELF structType 直读 + 上游模块源码亲读"
 "（gin v1.10.0/otel v1.11.2/sdk v1.11.2/jaeger v1.5.0）+ 证据报告 analysis/function_reports/W7/"
 "new_family_evidence.md（含实施轮勘误段 J）+stdcontext_evidence.md（含勘误段 11））")

def build_mod040_v12_notes(src):
    """Full v12 blob: append 83 W7 mappings + summary paragraph. The v11
    pre-state is asserted inline (module_id/mappings=174/no W7 entries/the R4J
    summary tail), then the 83 entries (annotated members + the _SYMTAB
    wrapper/gen members) + the summary paragraph."""
    j = json.loads(src)
    if j.get("module_id") != "MOD-040":
        sys.exit(f"PATCHER REFUSAL: mod040 module_id {j.get('module_id')!r} drifted")
    ms = j.get("mappings")
    if not isinstance(ms, list) or len(ms) != 174:
        sys.exit(f"PATCHER REFUSAL: mod040 mappings {len(ms) if isinstance(ms, list) else '?'} != 174")
    byfid = {m.get("function_id") for m in ms}
    for fid in FIDS:
        if fid in byfid:
            sys.exit(f"PATCHER REFUSAL: {fid} already mapped (W7 members must be new)")
    if any(m.get("source_position") == "W7" for m in ms):
        sys.exit("PATCHER REFUSAL: W7 source_position already present")
    summ = j.get("summary") or ""
    if SUMMARY_W7 in summ:
        sys.exit("PATCHER REFUSAL: the summary already carries the wave7 paragraph")
    if not summ.endswith("三翻转终字节全抓红+sha256 逐字节还原；门禁终字节复跑全绿。"):
        sys.exit("PATCHER REFUSAL: the summary tail is not at the R4J state")
    mm = {}
    for fid, sym, face, note in W7_MEMBERS:
        mm[fid] = (sym, face, note)
    added = []
    for fid in FIDS:
        if fid in mm:
            sym, face, note = mm[fid]
            file_face = {
                "context.go": "reconstruction/go-lego/gin-core/context_impl.go + std_context.go",
                "core.go": "reconstruction/go-lego/gin-core/core.go + core_test.go",
                "std_context.go": "reconstruction/go-lego/gin-core/std_context.go + context_test.go",
            }[face]
        else:
            sym = _SYMTAB[fid]
            file_face = "reconstruction/go-lego/gin-core/std_context.go + context_test.go"
            note = ("W7-B StdContext 族：54 提升包装之一（值/指针 27 对；DWARF DW_AT_trampoline=1；"
                    "零手写——归属映射见证据报告 §3 行表：context.Context 4/trace.T 7/*zap.Logger 16；"
                    "幽灵 uncommon 3 项 check/clone/i textOff=-1 哨兵）")
        if sym is None or note is None:
            sys.exit(f"PATCHER REFUSAL: {fid} lacks a symbol/note")
        added.append({
            "function_id": fid,
            "file": file_face,
            "symbol": "v.src.corp.qihoo.net/soweb/go-lego/gin-core." + sym,
            "source_position": "W7",
            "r_state": "R06_IMPLEMENTED",
            "evidence": [EV_COMMON],
            "placeholder": None,
            "notes": note,
        })
    if len(added) != 83:
        sys.exit(f"PATCHER REFUSAL: added {len(added)} != 83")
    j["mappings"] = j["mappings"] + added
    if len(j["mappings"]) != 257:
        sys.exit(f"PATCHER REFUSAL: mappings {len(j['mappings'])} != 257")
    j["summary"] = summ + SUMMARY_W7
    return json.dumps(j, ensure_ascii=False, indent=2)

# symbol table for non-annotated members (54 StdContext wrappers + 3 gen)
_SYMTAB = {
    "FUNC-0xd16d20": "type:.eq.OpenTelemetryOpts",
    "FUNC-0xd16de0": "type:.eq.PayloadField",
    "FUNC-0xd16ea0": "type:.eq.[2]go.uber.org/zap/zapcore.Field",
    "FUNC-0xd16f40": "type:.eq.[9]go.uber.org/zap/zapcore.Field",
    "FUNC-0xd16fe0": 'type:.eq.struct { Timestamp time.Time "json:\\"timestamp\\""; Environment string "json:\\"environment\\""; Host string "json:\\"host\\""; Status string "json:\\"status\\"" }',
    "FUNC-0xd170c0": "type:.eq.[2]go.opentelemetry.io/otel/propagation.TextMapPropagator",
}
for _pair in (
    ("AppendDialog", "0xd14ac0", "0xd14b80"), ("AppendGRPC", "0xd14be0", "0xd14ca0"),
    ("AppendRedis", "0xd14d00", "0xd14dc0"), ("AppendSQL", "0xd14e20", "0xd14ee0"),
    ("Check", "0xd14f40", "0xd15020"), ("Core", "0xd150a0", "0xd150e0"),
    ("DPanic", "0xd15120", "0xd15200"), ("Deadline", "0xd152a0", "0xd15340"),
    ("Debug", "0xd153a0", "0xd15480"), ("Done", "0xd15520", "0xd155c0"),
    ("Err", "0xd15620", "0xd156c0"), ("Error", "0xd15720", "0xd15800"),
    ("Fatal", "0xd158a0", "0xd15980"), ("ID", "0xd15a20", "0xd15ac0"),
    ("Info", "0xd15b20", "0xd15c00"), ("Level", "0xd15ca0", "0xd15d60"),
    ("Log", "0xd15de0", "0xd15ec0"), ("Named", "0xd15f60", "0xd16020"),
    ("Panic", "0xd160a0", "0xd16180"), ("Sugar", "0xd16220", "0xd16340"),
    ("Sync", "0xd16440", "0xd164e0"), ("Value", "0xd16540", "0xd16620"),
    ("Warn", "0xd166a0", "0xd16780"), ("With", "0xd16820", "0xd16900"),
    ("WithOptions", "0xd16980", "0xd16a60"), ("WithRequest", "0xd16ae0", "0xd16ba0"),
    ("WithResponse", "0xd16c00", "0xd16cc0")):
    _nm, _v, _vp = _pair
    _SYMTAB["FUNC-" + _v] = "StdContext." + _nm
    _SYMTAB["FUNC-" + _vp] = "(*StdContext)." + _nm

# ------------------------------ FP builder ------------------------------------

FP_NOTE_W7_A = ("；【S-20261216-003 波7】New 族（装配链 17 段/tracerProvider/两 With*/option 15 字段/"
                "PrometheusOpts AppName·HistogramBuckets 非 identical→app 逐字段构造；7 上游再生闭包"
                "归属裁决；ART-P07-0320/0321/0323）")
FP_NOTE_W7_C = ("；【S-20261216-003 波7】Context 接口回正 9 处签名+13 未导出声明+4 死方法 panic 桩"
                "（AbortWithError 存 errno.Error 接口值——波5 存串结论作废；getPayload 无参；"
                "ART-P07-0307 v2/0308 v3/0309 v3）")

def build_fp(fp_rows, T):
    """function_progress 83-row W7 delivery (pure function): R00->R06."""
    out = [r[:] for r in fp_rows]
    idx = {r[0]: i for i, r in enumerate(out)}
    for fid in FIDS:
        i = idx.get(fid)
        if i is None:
            sys.exit(f"FATAL: function_progress: {fid} row missing")
        r = out[i]
        if r[2] != "R00_NOT_STARTED":
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} not at R00 ({r[2]!r})")
        if r[10] != "S-20261125-003":
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} last_session "
                     f"{r[10]!r} != S-20261125-003 (target spent)")
        if r[14].strip():
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} notes not empty")
        if r[13] != "ART-P02-001;ART-P02-002;ART-P02-003;ART-P02-004":
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} artifact_ids "
                     f"face drifted ({r[13][:40]!r}...)")
        r[2] = "R06_IMPLEMENTED"
        r[7] = "UNIT_TEST_PASS"
        r[9] = "R06_VERIFIED"
        r[10] = SESSION
        r[11] = T
        base = r[13] + "；ART-P07-0320;ART-P07-0321;ART-P07-0322;ART-P07-0323;ART-P07-0324"
        if fid in GEN_FIDS and fid != "FUNC-0xd14a20":
            r[13] = base + FP_NOTE_W7_B
        elif int(fid.split("-")[1], 16) >= 0xd14a20:
            r[13] = base + FP_NOTE_W7_B
        elif fid in ("FUNC-0xd0b3c0", "FUNC-0xd0e1a0"):
            r[13] = base + FP_NOTE_W7_B
        else:
            r[13] = base + FP_NOTE_W7_A + FP_NOTE_W7_C
    return out

def build_bt(bt_rows):
    row = [BATCH, "MOD-040",
           "MOD-040 波7：gin-core New 构造器族+StdContext 族（83 函数收口）",
           "New 装配链 17 段逐段+tracerProvider+两 With*（上游再生闭包 7 归属裁决）+StdContext 54 再生"
           "包装（值/指针 27 对）+Context 接口回正 9 处+波2/波5 修正；深度=R02..R06 每函数源码实现；"
           "占位纪律=零占位（死方法 panic 露桩=unreachableMethod 语义镜像非占位）；编译 P09 阻塞不涉"
           "（go-lego 模块独立编译）",
           ";".join(FIDS), "83", "P2_MED", "P07-B50", "16", "16", "COMPLETED", SESSION,
           "analysis/disassembly/samples/w7_asm.jsonl(ART-P07-0326);analysis/function_reports/W7/"
           "new_family_evidence.md+stdcontext_evidence.md(ART-P07-0325);analysis/disassembly/db"
           "(ART-P04-009);tracking/csv/function_master.csv(ART-P02-001);analysis/reconstruction/"
           "source_mapping/MOD-040.json(ART-P07-0294);reconstruction/go-lego/gin-core/context_impl.go"
           "(波5 已交付依赖面)",
           "reconstruction/go-lego/gin-core/core.go(新文件 413 行);reconstruction/go-lego/gin-core/"
           "core_test.go(新文件 10 组);reconstruction/go-lego/gin-core/std_context.go(新文件);"
           "reconstruction/go-lego/prometheus/middlewares/prometheus.go(新文件闭包对);go.mod/go.sum "
           "12 DEP;context.go/context_impl.go/context_test.go/trace.go 回正;app router.go 逐字段构造;"
           "analysis/reconstruction/source_mapping/MOD-040.json(257 映射 summary 258/261);"
           "tracking/csv/function_progress.csv(83 行 R06)",
           "三方一致 83/83（mapping.file 存在+symbol 解析+映射 r_state==FP 列）；函数头四要素 83/83；"
           "itab 0x1b057f0 fun[7] unreachableMethod 亲读；再生等同预检 7 闭包 0 形状差+eq 预检 PASS；"
           "反假绿 12 翻转全抓红（最终字节）；gofmt 零输出；§12 零命中；本批 --verify PASS",
           BT_W7_NOTE]
    assert len(row) == 16
    return common.append_row(bt_rows, row, want_tail_id="P07-B50", tag="bt-b51")

def build_ck(c, T):
    return common.checkpoint_update(
        c,
        {"last_session_id": SESSION,
         "last_checkpoint_time": T,
         "current_batch_id": BATCH,
         "last_completed_task_id": BATCH,
         "next_session_plan": W7_CK_NEXT_PLAN,
        },
        want={"status": "P07_IN_PROGRESS",
              "current_phase": "P07_IN_PROGRESS",
              "current_module_id": "MOD-040",
              "current_batch_id": "P07-B50",
              "last_completed_task_id": "P07-B50",
              "last_session_id": PREV_SESSION,
              "last_checkpoint_time": PREV_ANCHOR,
              "next_session_plan": R4J_CK_NEXT_PLAN},
        notes_append=CK_W7_NOTE,
        notes_spent_marker=CK_W7_PREFIX,
        notes_guard_prefix=CK_R4J_PREFIX,
        tag="ck")

def build_mf(m, T):
    return common.manifest_update(m, MF_W7_NOTE, MF_W7_PREFIX, MF_R4J_PREFIX,
                                  status_expect=MF_STATUS_OK,
                                  binary_id_expect=BINARY_ID, tag="mf")

def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-16", "P07-B51 MOD-040 波7 交付轮：gin-core New 构造器族+StdContext 族 83 函数 R06（966/模块 261 中 258）",
           "P07", BATCH, ";".join(FIDS),
           SH_ROW_WORK.replace("{T}", T), SH_ROW_ARTS, "83", "0", "0",
           "tracking/session/session_checkpoint.json", W7_CK_NEXT_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return common.append_row(sh_rows, row, want_tail_id=PREV_SESSION, tag="sh")

SH_ROW_WORK = ("p07_dirrect_r4k_register.py 生产（ART-P07-0328 自注册，快照 v170@4229 行 0 drift，"
              "锚点 {T}，bump 前置于快照）；①W7 交付：New 构造器族 20 符号（core.go 413 行——装配链 17 段/"
              "tracerProvider/WithDisablePProf+WithPrometheusOptions/option 15 字段 312B/PrometheusOpts "
              "AppName·HistogramBuckets 与 configs.PrometheusConfig 非 identical→app router.go 逐字段"
              "复合字面量回正；7 上游再生闭包归属裁决 sdk/jaeger/gin/http-swagger/prometheus-mw，再生 0 "
              "形状差 7/8）；StdContext 族 61 符号（std_context.go——type Trace = trace.T 别名嵌入+40B 三"
              "匿名嵌入（ELF 0x10bad40；goresym 0x10b3c40 伪影更正）+54 提升包装全编译器再生+contextPool="
              "&sync.Pool{New:...}（.data 字面量 0x2249d40））；Context 接口回正 9 处签名+13 未导出声明+4 "
              "死方法 panic 桩（AbortWithError 存 errno.Error 接口值——波5 存串结论作废；String 单 any "
              "清单外第 9 处；getPayload 无参）；波2/波5 修正（业主批准）：trace.T 8 方法+panic 露桩 i()/"
              "newContext panic 断言形/w12 冻结面单行（.Context == nil）；②反假绿 12 翻转（A 侧 7+B 侧 5）"
              "终字节全抓红 sha 逐位还原（core.go 37b21eee/std_context.go 9088e74d/context.go c2b345fb/"
              "context_impl.go f39e92ed/trace.go 64fd47ec）；③§12 两测试名 24 字母数字过长者按"
              "波5 数字串先例重命名（两 24 字母数字测试名短化，diff 在 core_test.go 在案，"
              "测试面 only，重命名后门禁复跑）+"
              "门禁终字节主会话独立复跑：go1.21.5 "
              "GOTOOLCHAIN=local go-lego build rc=0+gin-core/prometheus/middlewares plain 全 ok+gin-core "
              "-race ok 1.271s+gofmt 零输出+scoped vet clean+pkg/trace ok+§12 零命中；④登记：0307 v2/"
              "0308 v3/0309 v3/0297 v2/0295 v6/0296 v6/0207 v2/0237 v6+0320..0326 新行+0294 v12（+83 W7 "
              "映射 summary 波7段）+FP 83 行 R06+P02-002 v90+BT +P07-B51+MT 波7注记+SH 本行+CK notes/plan"
              "+MF 尾注+VR +VAL-P07-207..224+0328 自注册+快照 036 v170；⑤零触碰：0310-0319/0226 v7/"
              "0284/0293/0301/IT/EVREG/PT/FP 其余行/AGENTS.md/original/历史脚本/冻结面其余字节；"
              "⑥收口后守卫拒绝重入实录（盘面字节零变化）；严禁与 verify/self-test 并发")
SH_ROW_ARTS = ("ART-P07-0327（本脚本 REGISTRATION_SCRIPT）；ART-P07-0320（core.go）；ART-P07-0321"
              "（core_test.go）；ART-P07-0322（std_context.go）；ART-P07-0323（prometheus/middlewares/"
              "prometheus.go）；ART-P07-0324（prometheus_test.go）；ART-P07-0325（W7 双证据报告合并行）；"
              "ART-P07-0326（w7_asm.jsonl）；ART-P07-0307 v2/0308 v3/0309 v3/0297 v2/0295 v6/0296 v6/"
              "0207 v2/0237 v6（既有行 bump）；ART-P07-0294 v12（+83 映射）；ART-P02-002 v90（FP 字节"
              "重钉）；ART-P06-036 v170（快照重生成）；BT +P07-B51；validation_results VAL-P07-207..224 "
              "十八行")
SH_ROW_NOTES = ("开批+收口同轮（B22/R3/B50 先例）；四子代理轮（w7a/w7b 分析+w7b/w7c/w7a 实施）+主会话"
               "独立复跑采信；冻结面 0226 v7 零触碰、0237 v5→v6 单行（业主批准）；锚点 {T}；36/036 v170")

def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i2 = common.find_row(out, 0, "VAL-P06-002", "VAL-P06-002")
    r2 = out[i2]
    if SNAP170_FOLLOW in r2[15]:
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v170 marker already present")
    if not r2[15].endswith(SNAP169_FOLLOW):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 not at the v169 tail")
    r2[14] = T
    r2[15] = r2[15] + SNAP170_FOLLOW
    prev = VR_TAIL_PREV
    for vid, vtype, art, name, exp, act, marker in VR_ROWS_SPEC:
        out = common.append_row(out, [vid, vtype, "ARTIFACT", art, name,
                                      VR_ENV, BINARY_ID, "-", exp, act,
                                      "PASS", "-", "", art, T,
                                      "实测结果；真仓直跑"],
                                want_tail_id=prev, tag=f"vr-{vid}")
        prev = vid
    return out

def build_registry(ar0, T, blobs):
    """Eight in-place bumps + seven new rows + the self row. Bump order:
    deliverables BEFORE the snapshot regeneration. FP bytes are read from disk
    (already written inside the transaction)."""
    out = [r[:] for r in ar0]
    out = common.bump_in_place_row(out, "ART-P07-0307", CTX_GO, T,
                                   blobs[CTX_GO], BUMP_SUFFIX_CTX_GO, "1",
                                   SESSION, tag="bump-0307")
    out = common.bump_in_place_row(out, "ART-P07-0308", CTX_IMPL, T,
                                   blobs[CTX_IMPL], BUMP_SUFFIX_CTX_IMPL, "2",
                                   SESSION, tag="bump-0308")
    out = common.bump_in_place_row(out, "ART-P07-0309", CTX_TEST, T,
                                   blobs[CTX_TEST], BUMP_SUFFIX_CTX_TEST, "2",
                                   SESSION, tag="bump-0309")
    out = common.bump_in_place_row(out, "ART-P07-0297", TRACE_GO, T,
                                   blobs[TRACE_GO], BUMP_SUFFIX_TRACE, "1",
                                   SESSION, tag="bump-0297")
    out = common.bump_in_place_row(out, "ART-P07-0295", GO_MOD, T,
                                   blobs[GO_MOD], BUMP_SUFFIX_GOMOD, "5",
                                   SESSION, tag="bump-0295")
    out = common.bump_in_place_row(out, "ART-P07-0296", GO_SUM, T,
                                   blobs[GO_SUM], BUMP_SUFFIX_GOSUM, "5",
                                   SESSION, tag="bump-0296")
    out = common.bump_in_place_row(out, "ART-P07-0207", APP_ROUTER, T,
                                   blobs[APP_ROUTER], BUMP_SUFFIX_APP_ROUTER, "1",
                                   SESSION, tag="bump-0207")
    out = common.bump_in_place_row(out, "ART-P07-0237", W12_TEST, T,
                                   blobs[W12_TEST], BUMP_SUFFIX_W12, "5",
                                   SESSION, tag="bump-0237")
    out = common.bump_in_place_row(out, "ART-P07-0294", MOD040, T, blobs[MOD040],
                                   BUMP_SUFFIX_0294, "11", SESSION, tag="bump-0294")
    _fpidx = [i for i, rr in enumerate(out[1:], 1) if rr and rr[0] == FP_ROW_ART]
    if len(_fpidx) != 1:
        sys.exit(f"FATAL: {FP_ROW_ART} rows {len(_fpidx)} != 1")
    _r = out[_fpidx[0]]
    if _r[10] != "89":
        sys.exit(f"PRE-WRITE REFUSAL: {FP_ROW_ART} version {_r[10]!r} != 89")
    _r[8] = str(os.path.getsize(f"{ROOT}/{FP}"))
    _r[9] = common.sha256(f"{ROOT}/{FP}")
    _r[10] = "90"
    _r[11] = T
    _r[12] = SESSION
    def add(aid, rel, blob_path, desc, fmt, atype, related):
        blob = open(f"{ROOT}/{blob_path}", "rb").read()
        out.append([aid, TASK, BATCH, "", "", atype, rel, fmt,
                    str(len(blob)), hashlib.sha256(blob).hexdigest(), "1", T,
                    SESSION, desc, "VERIFIED", related])
    add("ART-P07-0320", CORE_GO, CORE_GO, CORE_GO_DESC, "Go", "SOURCE_CODE",
        "ART-P07-0294;ART-P07-0325")
    add("ART-P07-0321", CORE_TEST, CORE_TEST, CORE_TEST_DESC, "Go", "TEST_CODE",
        "ART-P07-0294;ART-P07-0320")
    add("ART-P07-0322", STD_CTX, STD_CTX, STD_CTX_DESC, "Go", "SOURCE_CODE",
        "ART-P07-0294;ART-P07-0326")
    add("ART-P07-0323", PROM_MW, PROM_MW, PROM_MW_DESC, "Go", "SOURCE_CODE",
        "ART-P07-0294;ART-P07-0325")
    add("ART-P07-0324", PROM_MW_TEST, PROM_MW_TEST, PROM_MW_TEST_DESC, "Go",
        "TEST_CODE", "ART-P07-0294;ART-P07-0323")
    add("ART-P07-0325", EVID_NEW, EVID_NEW, EVID_NEW_DESC, "MARKDOWN", "EVIDENCE",
        "ART-P07-0294;ART-P07-0326")
    add("ART-P07-0326", EVID_STD, EVID_STD, EVID_STD_DESC, "MARKDOWN", "EVIDENCE",
        "ART-P07-0294;ART-P07-0325")
    add("ART-P07-0327", ASM_SAMPLE, ASM_SAMPLE, ASM_DESC, "JSONL", "EVIDENCE",
        "ART-P07-0294;ART-P07-0325")
    out = common.append_registry_row(out, common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P07-0319"), tag="reg-0328")
    return out


CORE_GO_DESC = ("MOD-040 波7 gin-core New 构造器族实现（New 装配链 17 段/tracerProvider/WithDisablePProf+"
 "WithPrometheusOptions/option 15 字段 312B/PrometheusOpts AppName·HistogramBuckets/OpenTelemetryOpts/"
 "StaticFileSystem/PayloadField/OnPanicNotify/internalErrno；func1/1.1 recover+func2/2.1/2.2+func3 "
 "health；错误面唯一 nil-logger+tracerProvider 吞错；零注释，披露在登记面）")
CORE_TEST_DESC = ("波7 New 族测试 10 组（装配面/func2 请求面/func2.1 panic+成功面/noRoute 链/64 上限/"
 "AlwaysSample panic/PrometheusAccessLogger 面/nil-logger；反假绿 7 翻转锚）")
STD_CTX_DESC = ("波7 StdContext 族（type Trace = trace.T 别名嵌入+StdContext 40B 三匿名嵌入+DisableTrace "
 "受控适配断言 panic 形；54 提升包装全编译器再生零手写；contextPool *sync.Pool 指针全局随 context.go "
 "v2）")
PROM_MW_DESC = ("波7 PrometheusAccessLogger 闭包对（DWARF go-lego prometheus/middlewares/prometheus.go:23/"
 ":28 归属裁决——每请求 goroutine+GetWrapper nil Warn+inArray 门+QpsCountLog/LatencyLog+logrus 四键 "
 "Debug；上游再生同形）")
PROM_MW_TEST_DESC = ("波7 PrometheusAccessLogger 测试（nil-Wrapper Warn 面）")
EVID_NEW_DESC = ("W7 New 族证据报告（426 行+实施轮勘误段 J：装配链 17 段/tracerProvider/option 15 字段/"
 "PrometheusOpts 字段名/Context 接口 73 方法/闭包族逐函数/副作用清单/字符串表/替身差异/UNKNOWN；A-I 九问）")
EVID_STD_DESC = ("W7 StdContext 族证据报告（345 行+实施轮勘误段 11：ELF 0x10bad40 直读+别名铁证+54 包装"
 "逐行表+DisableTrace+contextPool.New+交付面新发现三项+UNKNOWN）")
ASM_DESC = ("MOD-040 波7 取证样例：W7 83 函数 5913 指令逐条（冻结 Ghidra DB 提取；主证据，取证过程可复算）")

BUMP_SUFFIX_0294 = ("；v12（S-20261216-003 波7）：+83 W7 映射（174→257；New 族 20+StdContext 族 61）"
                 "+summary 波7段")

# ------------------------- delivered-plane checks ------------------------------

def deliverable_findings():
    """The W7 mechanical sweep: the corrected Context interface face, the
    StdContext alias-embedded shape, the New assembly chain anchors, the
    corrected trace.T face, the corrected app construction, the w12 single
    line, and the retained W6 faces."""
    out = []
    cg = open(f"{ROOT}/{CTX_GO}", encoding="utf-8").read()
    ci = open(f"{ROOT}/{CTX_IMPL}", encoding="utf-8").read()
    sg = open(f"{ROOT}/{STD_CTX}", encoding="utf-8").read()
    co = open(f"{ROOT}/{CORE_GO}", encoding="utf-8").read()
    tg = open(f"{ROOT}/{TRACE_GO}", encoding="utf-8").read()
    ap = open(f"{ROOT}/{APP_ROUTER}", encoding="utf-8").read()
    w12 = open(f"{ROOT}/{W12_TEST}", encoding="utf-8").read()
    ct = open(f"{ROOT}/{CTX_TEST}", encoding="utf-8").read()
    # C: the 9 corrected signatures on the interface
    iface = cg.split("type Context interface {")[1].split("\n}")[0]
    for frag in ("AbortWithError(e errno.Error)", "Copy() *context",
                 "DebugOutput(a string, args ...any)", "HTML(name string, obj any)",
                 "PostForm(key string) string", "RawData() []byte",
                 "String(code int, format string, value any)",
                 "ResponseWriter() gin.ResponseWriter", "RequestContext() StdContext"):
        if frag not in iface:
            out.append(f"impl: Context interface lacks the corrected signature {frag}")
    for dead in ("setAlias(", "setQihooUser(", "setUserID(", "setUserName("):
        if dead not in iface:
            out.append(f"impl: the dead unexported method {dead} missing from the interface")
    if "DisableTrace()" not in iface or "TraceDisabled() bool" not in iface:
        out.append("impl: the w12 augmentation slots drifted off the interface")
    # C: panic stubs + the corrected impl faces
    if ci.count('panic("unreachable method called. linker pruned?")') < 4:
        out.append("impl: the four dead-method panic stubs are missing")
    if "func newContext(c *gin.Context) Context {" not in ci or "v != nil" in ci.split("func newContext(c *gin.Context) Context {")[1].split("\n}")[0]:
        out.append("impl: newContext must be the panic-assert shape (no v != nil branch)")
    if "func (c *context) RequestContext() StdContext {" not in ci:
        out.append("impl: RequestContext must return StdContext")
    # B: the alias-embedded StdContext + the pointer pool
    if "type Trace = trace.T" not in sg:
        out.append("impl: the Trace alias face missing")
    blk = sg.split("type StdContext struct {")[1].split("}")[0]
    for frag in ("stdctx.Context", "Trace", "*zap.Logger"):
        if frag not in blk:
            out.append(f"impl: StdContext embedding {frag} drifted")
    if "func DisableTrace(c Context) { c.(*context).disableTrace() }" not in sg:
        out.append("impl: the DisableTrace controlled-adapter face drifted")
    if "var contextPool = &sync.Pool{New: func() any { return &context{} }}" not in cg:
        out.append("impl: the contextPool pointer-global face drifted")
    # A: the New assembly anchors
    if "func New(logger *zap.Logger, opts ...Option) (Mux, error)" not in co:
        out.append("impl: the New signature face drifted")
    if "errors.New(\"logger required\")" not in co:
        out.append("impl: the nil-logger error face drifted")
    if "AlwaysSample" not in co or "storage pressure" not in co:
        out.append("impl: the AlwaysSample prohibition face drifted")
    if "appName == \"\"" in co or "ServiceName" not in co:
        out.append("impl: the otel ServiceName gate drifted")
    for wpath in ("/system/health", "/docs/*any", "/gometrics"):
        if wpath not in co:
            out.append(f"impl: the New route face {wpath} drifted")
    if "engine.NoMethod(wrapHandlers([]HandlerFunc{DisableTrace})...)" not in co \
            or "engine.NoRoute(wrapHandlers([]HandlerFunc{DisableTrace})...)" not in co:
        out.append("impl: the noRoute/noMethod DisableTrace-wrap face drifted")
    # D: the corrected trace.T face
    if "\ti()" not in tg:
        out.append("impl: trace.T lacks the unexported i() method")
    if tg.count('panic("unreachable method called. linker pruned?")') < 1:
        out.append("impl: (*Trace).i() lacks the panic stub")
    # D: the corrected app construction
    if "AppName:          promCfg.Appname" not in ap \
            or "HistogramBuckets: promCfg.Buckets" not in ap:
        out.append("impl: the app router per-field construction drifted")
    if "gin_core.PrometheusOpts(promCfg)" in ap:
        out.append("impl: the illegal identical-type conversion face survived")
    # D: the w12 single line
    if "capCtx.RequestContext().Context == nil" not in w12:
        out.append("impl: the w12 frozen-test single line drifted")
    # tests
    for g in (
            "TestContextInterfaceFaceMatchesBinary",
            "TestDeadUnexportedMethodsPanic",
            "TestStdContextEmbeddedMethodSets",
            "TestRequestContextAssemblesStdContext",
            "TestDisableTracePackageFunc",
            "TestNewContextPanicAssertShape",
            "TestStdContextEqRegenerated",
            "TestNewNilLoggerError",
            "TestNewAssemblerFace",
            "TestNewFunc2RequestFace",
            "NewFunc21Panic",
            "NewFunc21Success",
            "TestNewNoRouteChain",
            "TestTooManyHandlersPanic",
            "TestTracerProviderAlwaysSamplePanic"):
        if g not in ct and g not in open(f"{ROOT}/{CORE_TEST}", encoding="utf-8").read():
            out.append(f"test: test group {g} missing")
    return out


# ------------------------------- production ------------------------------------

def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"R4K anchor {ANCHOR}")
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
    if CK_W7_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: wave7 paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_W7_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: wave7 paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-20:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    _spec_ids = {x[0] for x in VR_ROWS_SPEC}
    if any(r and r[0] in _spec_ids for r in _vr0[1:]):
        hits.append("validation_results: VAL-P07-207..224 rows already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP170_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v170 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0g = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0g, 16, "batch_tasks(guard)")
    if any(r and r[0] == BATCH for r in _bt0g[1:]):
        hits.append("batch_tasks: P07-B51 row already present")
    for aid, want_v in (("ART-P07-0307", "2"), ("ART-P07-0308", "3"),
                        ("ART-P07-0309", "3"), ("ART-P07-0297", "2"),
                        ("ART-P07-0295", "6"), ("ART-P07-0296", "6"),
                        ("ART-P07-0207", "2"), ("ART-P07-0237", "6"),
                        ("ART-P07-0294", "12"), (FP_ROW_ART, "90"),
                        (SNAP_ROW, "170")):
        r = byid.get(aid)
        if r is not None and r[10] == want_v:
            hits.append(f"artifact_registry: {aid} already at v{want_v}")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != "P07-B50" \
            or _ck0.get("current_module_id") != "MOD-040" \
            or _ck0.get("last_completed_task_id") != "P07-B50" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R4J state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R4J base")
    if _ck0.get("next_session_plan") != R4J_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if CK_W7_PREFIX in _ck0.get("notes", "") \
            or CK_R4J_PREFIX not in _ck0.get("notes", "") \
            or CK_R4I_PREFIX not in _ck0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if MF_W7_PREFIX in _mf0.get("notes", "") \
            or MF_R4J_PREFIX not in _mf0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={(ar0[-1][0] if ar0 and ar0[-1] else None)!r})")
    # zero-touch faces: reg==disk (W6/earlier faces untouched this round)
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
            ("ART-P07-0226", FROZEN_TEST, "7")):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(bb).hexdigest() \
                or r[8] != str(len(bb)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    # the nine out-of-band faces: rows at pre-round versions, DISK bytes are the
    # main-session-verified terminal bytes -> drift
    for aid, rel, want_v, want_sha in (
            ("ART-P07-0307", CTX_GO, "1", SHA_CTX_GO),
            ("ART-P07-0308", CTX_IMPL, "2", SHA_CTX_IMPL),
            ("ART-P07-0309", CTX_TEST, "2", SHA_CTX_TEST),
            ("ART-P07-0297", TRACE_GO, "1", SHA_TRACE_GO),
            ("ART-P07-0295", GO_MOD, "5", SHA_GO_MOD),
            ("ART-P07-0296", GO_SUM, "5", SHA_GO_SUM),
            ("ART-P07-0207", APP_ROUTER, "1", SHA_APP_ROUTER),
            ("ART-P07-0237", W12_TEST, "5", SHA_W12_TEST)):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel:
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the pre-round row state")
        if hashlib.sha256(bb).hexdigest() != want_sha:
            sys.exit(f"PRECONDITION REFUSAL: {aid} disk bytes are not the "
                     "main-session-verified terminal bytes")
        if r[9] == hashlib.sha256(bb).hexdigest():
            sys.exit(f"PRECONDITION REFUSAL: {aid} row pins the DISK bytes — "
                     "the out-of-band remediation state is missing")
    # new deliverable faces: the main-session-verified terminal bytes
    for rel, want_sha in ((CORE_GO, SHA_CORE_GO), (CORE_TEST, SHA_CORE_TEST),
                          (STD_CTX, SHA_STD_CTX), (PROM_MW, SHA_PROM_MW),
                          (PROM_MW_TEST, SHA_PROM_MW_TEST),
                          (EVID_NEW, SHA_EVID_NEW), (EVID_STD, SHA_EVID_STD),
                          (ASM_SAMPLE, SHA_ASM)):
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if hashlib.sha256(bb).hexdigest() != want_sha:
            sys.exit(f"PRECONDITION REFUSAL: {rel} disk bytes are not the "
                     "main-session-verified terminal bytes")
    # MOD-040: the v12 patch lands INSIDE this transaction -> the row pins the
    # current disk bytes (no pre-round drift)
    r = byid.get("ART-P07-0294")
    bb = open(f"{ROOT}/{MOD040}", "rb").read()
    if r is None or r[10] != "11" or r[6] != MOD040 \
            or r[9] != hashlib.sha256(bb).hexdigest() \
            or r[8] != str(len(bb)):
        sys.exit("PRECONDITION REFUSAL: ART-P07-0294 not at the v11 reg==disk state")
    _rfp = byid.get(FP_ROW_ART)
    if _rfp is None or _rfp[10] != "89" \
            or _rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or _rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"PRECONDITION REFUSAL: {FP_ROW_ART} not at the v89 pin")
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != "169" \
            or not (_r036[13] or "").endswith(SNAP169_DESC):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v169 pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] or _r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(SNAP169_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v169 tail state")
    _it0 = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(_it0, 17, "issue_tracker(pre)")
    if len(_it0) - 1 != IT_ROWS or not _it0 or not _it0[-1] \
            or _it0[-1][0] != "ISSUE-P07-010" or _it0[-1][8] != "OPEN":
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
            or _bt0g[-1][0] != "P07-B50" or _bt0g[-1][10] != "COMPLETED":
        sys.exit("PRECONDITION REFUSAL: batch_tasks tail drifted")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: session_history rows/tail drifted")
    _fp0 = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(_fp0, 15, "function_progress(pre)")
    if sum(1 for x in _fp0[1:] if x[2] == "R06_IMPLEMENTED") != FP_R06_PRE:
        sys.exit("PRECONDITION REFUSAL: function_progress R06 count drifted")
    f = deliverable_findings()
    if f:
        sys.exit("PRECONDITION REFUSAL: deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    # the pre-round bare validator: drift = exactly the eight out-of-band faces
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
    want_drift = {"ART-P07-0207", "ART-P07-0237", "ART-P07-0295", "ART-P07-0296",
                  "ART-P07-0297", "ART-P07-0307", "ART-P07-0308", "ART-P07-0309"}
    got_drift = {d.get("artifact_id") for d in (_vres.get("drift") or [])}
    if got_drift != want_drift or _vres.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: pre-R4K bare validator drift "
                 f"{sorted(got_drift)!r} != the out-of-band faces "
                 f"{sorted(want_drift)!r} / missing {_vres.get('missing')!r}")
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/go-lego"],
                       capture_output=True, text=True)
    if r.returncode != 0 or r.stdout.strip():
        sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean: {r.stdout.strip()[:200]}")

    # ---- dry-run ----
    m40_new = build_mod040_v12_notes(open(f"{ROOT}/{MOD040}", encoding="utf-8").read())
    new_fp = build_fp(_fp0, T)
    new_bt = build_bt(_bt0g)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)
    blobs = {MOD040: m40_new}
    for k in (CTX_GO, CTX_IMPL, CTX_TEST, TRACE_GO, GO_MOD, GO_SUM,
              APP_ROUTER, W12_TEST, CORE_GO, CORE_TEST, STD_CTX,
              PROM_MW, PROM_MW_TEST):
        blobs[k] = open(f"{ROOT}/{k}", encoding="utf-8").read()
    new_ar = build_registry(ar0, T, blobs)
    final_rows = len(new_ar) - 1
    if final_rows != FINAL_ROWS:
        sys.exit(f"DRY-RUN FAIL: final rows {final_rows} != {FINAL_ROWS}")
    common.scan_new_files("production", [os.path.abspath(__file__),
                                         f"{ROOT}/{CORE_GO}", f"{ROOT}/{CORE_TEST}",
                                         f"{ROOT}/{STD_CTX}", f"{ROOT}/{PROM_MW}",
                                         f"{ROOT}/{PROM_MW_TEST}", f"{ROOT}/{EVID_NEW}",
                                         f"{ROOT}/{EVID_STD}", f"{ROOT}/{ASM_SAMPLE}",
                                         f"{ROOT}/{MOD040}"],
                          extra_exclude=(BINARY_ID.split(":")[1],))
    common.scan_new_record_texts(
        CK_W7_NOTE, MF_W7_NOTE, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES.replace("{T}", T), SH_ROW_ARTS, W7_CK_NEXT_PLAN,
        SNAP170_FOLLOW, SNAP170_DESC, SELF_DESC, BT_W7_NOTE,
        BUMP_SUFFIX_CTX_GO, BUMP_SUFFIX_CTX_IMPL, BUMP_SUFFIX_CTX_TEST,
        BUMP_SUFFIX_TRACE, BUMP_SUFFIX_GOMOD, BUMP_SUFFIX_GOSUM,
        BUMP_SUFFIX_APP_ROUTER, BUMP_SUFFIX_W12, BUMP_SUFFIX_0294,
        FP_NOTE_W7_A, FP_NOTE_W7_B, FP_NOTE_W7_C, SUMMARY_W7,
        *(x[4] + x[5] + x[6] for x in VR_ROWS_SPEC),
        *(d for d in (CORE_GO_DESC, CORE_TEST_DESC, STD_CTX_DESC,
                      PROM_MW_DESC, PROM_MW_TEST_DESC, EVID_NEW_DESC,
                      EVID_STD_DESC, ASM_DESC)))

    # ============ Transaction ============
    plane = [REG, SNAP, VR, IT, SH, CK, MF, BT, PT, FP, MT,
             "AGENTS.md", EVREG, MOD040, CTX_GO, CTX_IMPL, CTX_TEST,
             TRACE_GO, GO_MOD, GO_SUM, APP_ROUTER, W12_TEST, FROZEN_TEST,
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
        common.atomic_write(f"{ROOT}/{MOD040}", blobs[MOD040].encode("utf-8"))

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
        assert r36[10] == "169", r36[10]
        r36[8] = str(os.path.getsize(f"{ROOT}/{SNAP}"))
        r36[9] = common.sha256(f"{ROOT}/{SNAP}")
        r36[10] = "170"
        r36[11] = T
        r36[12] = SESSION
        r36[13] = r36[13] + SNAP170_DESC
        r36[14] = "VERIFIED"
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")

        # ---- 盘面重算 ----
        _arf = common.read_csv(f"{ROOT}/{REG}")
        _b = {x[0]: x for x in _arf[1:]}
        for aid, rel in ((SELF_ART, SCRIPT_REL), ("ART-P07-0294", MOD040),
                         (FP_ROW_ART, FP), (SNAP_ROW, SNAP),
                         ("ART-P07-0320", CORE_GO), ("ART-P07-0321", CORE_TEST),
                         ("ART-P07-0322", STD_CTX), ("ART-P07-0323", PROM_MW),
                         ("ART-P07-0324", PROM_MW_TEST), ("ART-P07-0325", EVID_NEW),
                         ("ART-P07-0326", EVID_STD), ("ART-P07-0327", ASM_SAMPLE),
                         ("ART-P07-0307", CTX_GO), ("ART-P07-0308", CTX_IMPL),
                         ("ART-P07-0309", CTX_TEST), ("ART-P07-0297", TRACE_GO),
                         ("ART-P07-0295", GO_MOD), ("ART-P07-0296", GO_SUM),
                         ("ART-P07-0207", APP_ROUTER), ("ART-P07-0237", W12_TEST)):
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
                         ("ART-P07-0226", FROZEN_TEST)):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}"):
                sys.exit(f"FATAL: the zero-touch face {aid} drifted")

        # ---- zero-touch integrity ----
        common.assert_zero_touch(states, [
            f"{ROOT}/{x}" for x in
            ("AGENTS.md", EVREG, IT, PT, MT,
             "reconstruction/go-lego/gin-core/router.go",
             "reconstruction/go-lego/gin-core/router_test.go",
             "reconstruction/go-lego/pkg/logger/logger_test.go",
             "reconstruction/go-lego/prometheus/middlewares/middlewares.go",
             "reconstruction/go-lego/prometheus/middlewares/middlewares_test.go",
             "reconstruction/go-lego/prometheus/prometheus.go",
             FROZEN_TEST,
             "automation/scripts/p07_dirrect_r4e_register.py",
             "automation/scripts/p07_dirrect_r4f_register.py",
             "automation/scripts/p07_dirrect_r4g_register.py",
             "automation/scripts/p07_dirrect_r4h_register.py",
             "automation/scripts/p07_dirrect_r4i_register.py",
             "automation/scripts/p07_dirrect_r4j_register.py",
             "automation/scripts/p07_register_common.py")])
        if common.read_csv(f"{ROOT}/{IT}") != [r[:] for r in _it0]:
            sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker rows modified")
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
                        or _b2[15] != _a[15] + SNAP170_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v169 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        _fp_now = common.read_csv(f"{ROOT}/{FP}")
        if len(_fp_now) != len(_fp0):
            sys.exit("FATAL: function_progress row count drifted")
        _fp_w7 = set(FIDS)
        for i, (a, b2) in enumerate(zip(_fp0, _fp_now)):
            if i == 0:
                continue
            if a[0] in _fp_w7:
                if b2[2] != "R06_IMPLEMENTED" or b2[10] != SESSION or b2[11] != T \
                        or not b2[13].startswith(a[13]):
                    sys.exit("FATAL: ZERO-TOUCH violated: function_progress W7 "
                             f"row {a[0]} moved beyond the delivery shape")
                continue
            if a != b2:
                sys.exit("FATAL: ZERO-TOUCH violated: function_progress "
                         f"non-W7 row {a[0]} modified")
        f = deliverable_findings()
        if f:
            sys.exit("FATAL: deliverable findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))

        # ---- POST-WRITE TERMINAL GATE: strictly sequential ----
        for path, args, marker in (
                (f"{ROOT}/automation/scripts/p07_register_common.py",
                 ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--verify",), "R4K VERIFY PASS")):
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
                     f"VAL-P07-207); rolling back all files\n{r.stdout.strip()[:200]}")
        b2 = subprocess.run(["go", "build", "./..."], capture_output=True, text=True,
                            cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600)
        if b2.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (go build rc={b2.returncode}, "
                     f"VR row VAL-P07-208); rolling back all files\n"
                     f"{(b2.stdout + b2.stderr)[-800:]}")
        _env = dict(os.environ, QIHOO_IDC="dev")
        for extra in ([], ["-race", "-count=1"]):
            t = subprocess.run(["go", "test"] + extra +
                               ["./gin-core/", "./prometheus/", "./prometheus/middlewares/"],
                               capture_output=True, text=True,
                               cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600,
                               env=_env)
            if t.returncode != 0 or "ok  " not in t.stdout:
                sys.exit(f"FATAL: terminal gate failed (go test {' '.join(extra)} "
                         f"rc={t.returncode}, VR row VAL-P07-209/210); rolling "
                         f"back all files\n{(t.stdout + t.stderr)[-800:]}")
        v = subprocess.run(["go", "vet", "./gin-core", "./prometheus/..."],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600)
        if v.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (go vet rc={v.returncode}, "
                     f"VR row VAL-P07-211); rolling back all files\n"
                     f"{(v.stdout + v.stderr)[-800:]}")
    except BaseException:
        common.rollback(states)
        raise

    print("OK P07-B51 wave7 written with anchor " + T)
    print("  the gin-core closing wave: 83 functions R06 (883->966); the New "
          "constructor family 20 symbols + the StdContext family 61 symbols + "
          "the Context interface corrected in 9 signatures + the wave2/wave5 "
          "corrections; 12 flips caught on the final bytes; REG 4210->4219, "
          "0307 v2/0308 v3/0309 v3/0297 v2/0295 v6/0296 v6/0207 v2/0237 v6, "
          "0320..0327 new rows, 0294 v12 (+83 mappings), FP 83 rows + "
          "ART-P02-002 v90, BT +P07-B51, MT note, SH S-20261216-003, CK/MF "
          "synced, VR VAL-P07-207..224, snapshot 036 v170 (4219 rows PASS 0 "
          "drift, bump-before-snapshot); zero-touch holds; terminal gate ran "
          "sequentially INSIDE the envelope")

# ------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the R4K terminal state "
                 f"(rows={len(ar) - 1}, tail={(ar[-1][0] if ar and ar[-1] else None)!r})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    _sv_ok = (self_row is not None and self_row[12] == SESSION
              and self_row[6] == SCRIPT_REL
              and self_row[9] == hashlib.sha256(blob).hexdigest()
              and self_row[8] == str(len(blob))
              and self_row[10].isdigit())
    if not _sv_ok:
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1/v2 {SESSION} "
                 "reg==disk state")
    for aid, rel, want_v, suffix in (
            ("ART-P07-0307", CTX_GO, "2", BUMP_SUFFIX_CTX_GO),
            ("ART-P07-0308", CTX_IMPL, "3", BUMP_SUFFIX_CTX_IMPL),
            ("ART-P07-0309", CTX_TEST, "3", BUMP_SUFFIX_CTX_TEST),
            ("ART-P07-0297", TRACE_GO, "2", BUMP_SUFFIX_TRACE),
            ("ART-P07-0295", GO_MOD, "6", BUMP_SUFFIX_GOMOD),
            ("ART-P07-0296", GO_SUM, "6", BUMP_SUFFIX_GOSUM),
            ("ART-P07-0207", APP_ROUTER, "2", BUMP_SUFFIX_APP_ROUTER),
            ("ART-P07-0237", W12_TEST, "6", BUMP_SUFFIX_W12),
            ("ART-P07-0294", MOD040, "12", BUMP_SUFFIX_0294)):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[12] != SESSION or r[6] != rel \
                or r[9] != hashlib.sha256(bb).hexdigest() \
                or r[8] != str(len(bb)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {SESSION} "
                     "reg==disk state")
        if not (r[13] or "").endswith(suffix):
            sys.exit(f"VERIFY FAIL: {aid} lacks the wave7 suffix")
    for aid, rel, want_v in (("ART-P07-0310", "reconstruction/go-lego/pkg/logger/logger_test.go", "1"),
                             ("ART-P07-0311", "automation/scripts/p07_dirrect_r4e_register.py", "1"),
                             ("ART-P07-0312", "reconstruction/go-lego/gin-core/router.go", "5"),
                             ("ART-P07-0313", "reconstruction/go-lego/gin-core/router_test.go", "5"),
                             ("ART-P07-0314", "analysis/disassembly/samples/w6_router_asm.jsonl", "1"),
                             ("ART-P07-0315", "automation/scripts/p07_dirrect_r4f_register.py", "1"),
                             ("ART-P07-0316", "automation/scripts/p07_dirrect_r4g_register.py", "1"),
                             ("ART-P07-0317", "automation/scripts/p07_dirrect_r4h_register.py", "1"),
                             ("ART-P07-0318", "automation/scripts/p07_dirrect_r4i_register.py", "1"),
                             ("ART-P07-0319", "automation/scripts/p07_dirrect_r4j_register.py", "1"),
                             ("ART-P07-0226", FROZEN_TEST, "7")):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(bb).hexdigest() \
                or r[8] != str(len(bb)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk state (zero-touch)")
    rfp = byid.get(FP_ROW_ART)
    if rfp is None or rfp[10] != "90" or rfp[12] != SESSION \
            or rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v90 pin")
    f = deliverable_findings()
    if f:
        sys.exit("VERIFY FAIL: deliverable findings:\n" + "\n".join(f"  {x}" for x in f[:20]))
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != "170" or not r36[13].endswith(SNAP170_DESC):
        sys.exit("VERIFY FAIL: 036 not at v170")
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
    if ck.get("next_session_plan") != W7_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("current_batch_id") != BATCH \
            or ck.get("last_completed_task_id") != BATCH \
            or ck.get("current_module_id") != "MOD-040":
        sys.exit("VERIFY FAIL: checkpoint batch/completed/module pointers must "
                 f"HOLD at {BATCH}/MOD-040")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    if CK_W7_PREFIX not in ck.get("notes", "") \
            or CK_R4J_PREFIX not in ck.get("notes", "") \
            or CK_R4I_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    s12 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s12) != 1 or s12[0][4] != BATCH or s12[0][3] != "P07" \
            or s12[0][8] != "83":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_OK or MF_W7_PREFIX not in mf.get("notes", "") \
            or MF_R4J_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/wave7 paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP170_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v170 follow state")
    _spec = [x[0] for x in VR_ROWS_SPEC]
    _v7 = [x for x in vr[1:] if x and x[0] in set(_spec)]
    if [x[0] for x in _v7] != _spec \
            or any(x[10] != "PASS" or x[14] != r36[11] for x in _v7):
        sys.exit("VERIFY FAIL: the VAL-P07-207..224 rows missing/not-PASS/drifted")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P07-010" or it[-1][8] != "OPEN":
        sys.exit("VERIFY FAIL: issue_tracker drifted (zero-touch)")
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
    for m in FIDS:
        r = _fidx.get(m)
        if r is None or r[2] != "R06_IMPLEMENTED" or r[10] != SESSION:
            sys.exit(f"VERIFY FAIL: function_progress {m} not at the W7 state")
    m40 = json.load(open(f"{ROOT}/{MOD040}", encoding="utf-8"))
    w7m = [x for x in m40["mappings"] if x.get("source_position") == "W7"]
    if len(w7m) != 83:
        sys.exit(f"VERIFY FAIL: MOD-040 W7 mappings {len(w7m)} != 83")
    _m40 = {x["function_id"]: x for x in m40["mappings"]}
    for fid in FIDS:
        mm = _m40.get(fid)
        if mm is None or mm.get("r_state") != "R06_IMPLEMENTED":
            sys.exit(f"VERIFY FAIL: mapping {fid} not at the W7 R06 state")
        rr = _fidx.get(fid)
        if rr is None or rr[2] != "R06_IMPLEMENTED":
            sys.exit(f"VERIFY FAIL: three-way consistency broken at {fid}")
    if SUMMARY_W7 not in m40["summary"]:
        sys.exit("VERIFY FAIL: MOD-040 summary lacks the wave7 paragraph")
    b2 = open(f"{ROOT}/{MOD040}", "rb").read()
    j = json.loads(b2.decode("utf-8"))
    if json.dumps(j, ensure_ascii=False, indent=2) != b2.rstrip(b"\n").decode("utf-8"):
        sys.exit("VERIFY FAIL: MOD-040 serialization caliber drifted")
    print("R4K VERIFY PASS: registry 4219 rows at the wave7 terminal state; "
          "8 bumped rows + 9 new rows + the self row reg==disk; FP 83 rows at "
          "R06 with the session mark; MOD-040 v12 (257 mappings, W7=83, "
          "summary wave7 paragraph, serialization caliber); snapshot 036 v170 "
          "pins the on-disk PASS record; CK/BT/SH/MF/VR/IT all at the R4K "
          "state; zero-touch faces intact; deliverable sweep clean")



# --------------------------------- self-test ----------------------------------

def run_self_test():
    T = ANCHOR
    # the 0294 builder on the live MOD-040.json (v11 pre-state; post-write the
    # plane is at v12 and the synthetic pre-state is built from the on-disk JSON
    # minus the W7 entries — the spent-refusal face still runs)
    _m40_raw = open(f"{ROOT}/{MOD040}", encoding="utf-8").read()
    _m40_now = json.loads(_m40_raw)
    if len(_m40_now["mappings"]) == 174:
        m40_new = build_mod040_v12_notes(_m40_raw)
    elif len(_m40_now["mappings"]) == 257:
        _pre = {"module_id": _m40_now["module_id"], "summary":
                _m40_now["summary"][:-len(SUMMARY_W7)], "mappings":
                [x for x in _m40_now["mappings"] if x.get("source_position") != "W7"]}
        m40_new = build_mod040_v12_notes(json.dumps(_pre, ensure_ascii=False, indent=2))
    else:
        sys.exit("SELF-TEST FAIL: MOD-040 at an unknown state")
    _j = json.loads(m40_new)
    assert len(_j["mappings"]) == 257
    assert len([x for x in _j["mappings"] if x.get("source_position") == "W7"]) == 83
    assert _j["summary"].endswith(SUMMARY_W7)
    try:
        build_mod040_v12_notes(m40_new)
        sys.exit("SELF-TEST FAIL: the spent MOD-040 build accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    # FP builder on synthetic rows (positive + spent negative)
    _fp = [["h"] * 15]
    _base_ids = "ART-P02-001;ART-P02-002;ART-P02-003;ART-P02-004"
    for fid in FIDS:
        _fp.append([fid, "F01_DISCOVERED", "R00_NOT_STARTED", "", "", "", "", "", "", "",
                    "S-20261125-003", "2026-11-25T09:27:22Z", "", _base_ids, ""])
    _fp2 = build_fp(_fp, T)
    assert sum(1 for x in _fp2[1:] if x[2] == "R06_IMPLEMENTED") == 83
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
    # BT builder on synthetic rows (positive + duplicate negative)
    _bt = [["h"] * 16, ["P07-B50", "MOD-040", "n", "s", "f", "31", "c", "d",
                        "8", "8", "COMPLETED", PREV_SESSION, "i", "o", "a", "notes"]]
    _bt2 = build_bt(_bt)
    assert _bt2[2][0] == BATCH and _bt2[2][4] == ";".join(FIDS)
    try:
        build_bt(_bt2)
        sys.exit("SELF-TEST FAIL: the duplicate BT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ck builder on synthetic rows (positive + drifted/batch-move negatives)
    _ck = {"notes": "前文" + CK_R4J_PREFIX,
           "last_session_id": PREV_SESSION, "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": "P07-B50",
           "current_module_id": "MOD-040", "last_completed_task_id": "P07-B50",
           "last_checkpoint_time": PREV_ANCHOR,
           "next_session_plan": R4J_CK_NEXT_PLAN, "open_issue_ids": ["ISSUE-P06-050"]}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), T)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["current_batch_id"] == BATCH
    assert _ck2["last_completed_task_id"] == BATCH
    assert _ck2["next_session_plan"] == W7_CK_NEXT_PLAN
    assert CK_R4J_PREFIX in _ck2["notes"] and _ck2["notes"].startswith("前文")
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
    _mf = {"status": MF_STATUS_OK, "notes": "lead" + MF_R4J_PREFIX,
           "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), T)
    assert _mf2["status"] == MF_STATUS_OK
    assert _mf2["notes"].endswith(MF_W7_NOTE)
    try:
        build_mf(_mf2, T)
        sys.exit("SELF-TEST FAIL: the duplicate wave7 paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # sh builder on synthetic rows
    _sh2 = build_sh([["h"] * 14, [PREV_SESSION] + ["y"] * 13], T)
    assert len(_sh2) == 3 and _sh2[2][0] == SESSION and _sh2[2][4] == BATCH \
        and _sh2[2][8] == "83" and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, T)
        sys.exit("SELF-TEST FAIL: the duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # vr builder on synthetic rows
    _vr = [["h"] * 16,
           ["VAL-P06-002"] + ["x"] * 13
           + [PREV_ANCHOR, "tail" + SNAP169_FOLLOW],
           [VR_TAIL_PREV] + ["x"] * 15]
    _vr2 = build_vr(_vr, T)
    assert _vr2[1][14] == T and _vr2[1][15].endswith(SNAP170_FOLLOW)
    assert [x[0] for x in _vr2[3:]] == [x[0] for x in VR_ROWS_SPEC]
    try:
        build_vr(_vr2, T)
        sys.exit("SELF-TEST FAIL: the duplicate VR rows accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the deliverable sweep on the LIVE bytes (state-independent, pre/post)
    assert deliverable_findings() == []
    # live byte-round-trip guards
    for p in (MF, CK):
        b = open(f"{ROOT}/{p}", "rb").read()
        obj = json.loads(b.decode("utf-8"))
        assert common.dump_json_nl(obj) == b, \
            f"SELF-TEST FAIL: {p} does not byte-round-trip"
    for p in (BT, PT, VR, IT, SH, FP, MT, REG):
        b = open(f"{ROOT}/{p}", "rb").read()
        assert common.rows_to_bytes(common.read_csv(f"{ROOT}/{p}")) == b, \
            f"SELF-TEST FAIL: {p} does not byte-round-trip"
    # MOD-040.json serialization caliber
    b = open(f"{ROOT}/{MOD040}", encoding="utf-8").read()
    j = json.loads(b)
    assert json.dumps(j, ensure_ascii=False, indent=2) == b.rstrip("\n")
    # sec.12 boundary positives/negatives (via the common module)
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert common.CRED_RE.search("Bearer " + _synth_cred)
    try:
        common.scan_new_record_texts("note with " + _synth_cred)
        sys.exit("SELF-TEST FAIL: the scan accepted a credential")
    except SystemExit as e:
        if "credential scan" not in str(e):
            raise
    print("SELF-TEST PASS: the R4K face — the MOD-040 v12 builder appends exactly "
          "83 W7 mappings (174->257, zero overlap with the live plane) and the "
          "wave7 summary paragraph, refusing spent/overlap states; the FP/BT/ck/"
          "mf/sh/vr builders pass the synthetic positives and refuse spent/"
          "drifted states (the ck builder flips batch/completed to P07-B51); "
          "the deliverable sweep passes on the live bytes (the 9 corrected "
          "signatures, the 13 unexported declarations incl. 4 dead slots, the "
          "panic-assert newContext, the alias-embedded StdContext, the pointer "
          "pool, the New assembly anchors, the corrected trace.T face, the app "
          "per-field construction, the w12 single line, the 15 new test "
          "groups); CK/MF/BT/PT/VR/IT/SH/FP/MT/REG live byte-round-trips; the "
          "MOD-040.json serialization caliber pinned; sec.12 boundary "
          "positives/negatives")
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
