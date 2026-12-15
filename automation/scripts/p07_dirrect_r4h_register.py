#!/usr/bin/env python3
"""P07-B50 MOD-040 波6 复审整改2登记轮（R4H，import p07_register_common）。

外审复审 HOLD 三项闭合（S-20261215-011，对 8106332 判定）：
  1. Mux.Group 声明返回型恢复 RouterGroup（签名串 0xf0ab21 精确一致；
     R4G 的受控偏差 RouterGroupExt 返回型经复审裁决撤销）；
  2. router 结构恢复 ELF desc 0xfc19a0 单字段 8B face（routes 承载字段
     删除）；注册期记录移包级辅助存储 routeRecords（sync.Map 键=
     *gin.RouterGroup 与 router 1:1——直接以 *router 为键会钉死对象恰成
     外审警告的泄漏形态，故键取其独占 gin group；SetFinalizer 随 *router
     不可达删除条目；内层 routerRoutes.mu 并发锁）；
  3. 嵌套 Group 扩展能力传递不改原始签名：新增 AsExt 适配器
     （RouterGroup→RouterGroupExt，d46765d 先例增补面，二进制无此函数）；
     冻结测试消费点 gin_core.AsExt 显式断言（middleware_handlers_test.go
     :122-139、middleware_w12_test.go:51-61 消费点适配，0226 v7/0237 v5）。

四新增测试组：TestRouterStructLayoutFace（unsafe.Sizeof==8/Offsetof==0
布局守卫）/TestMuxGroupReturnSignatureFace（编译期返回型钉）/
TestNestedGroupExtAdapterFace（嵌套适配面）/TestRouteTableRecordIsolation
（记录隔离面）。

门禁终字节复跑全绿（gofmt/build/plain 0.010s/race 1.052s/vet/四新组 -v/
harness m040w5 stub 同形镜像 middleware vet rc=0+plain ok 5.587s）；六翻转
最终字节全抓红 + sha256 逐字节还原（router.go 还原 38945d6d；stub AsExt
翻转还原 edf6d70b——真件两组+冻结面多组双抓红）。

登记（事务，import p07_register_common）：
  - ART-P07-0312 v2→v3（router.go）/0313 v2→v3（router_test.go）/
    0226 v6→v7（冻结测试消费点 AsExt 适配）/0237 v4→v5（w12 消费点适配）/
    0294 v8→v9（MOD-040.json：5 条携带被更正声明的 W6 注记 R4H 形状同型
    修正+summary 整改2段——补丁在本事务内落盘，7 条纯 asm 坐标短注不动）；
  - FP 31 行整改2 mark + ART-P02-002 v86→v87；BT P07-B50 整改2注记；
  - SH +S-20261215-011（functions=0，整改轮批保持）；CK notes/plan
    （current_batch_id/last_completed_task_id 保持 P07-B50）；MF 尾注
    （status 不动）；VR +VAL-P07-170..183（十四行实录）；
  - ART-P07-0317 本脚本自注册；快照 036 v166→v167（4208 行）。

零触碰：0307-0311/0314/0315/0316 面、IT/EVREG/PT/MT、FP 其余行、
AGENTS.md、original/、历史脚本、冻结面其余字节。ISSUE-P07-010 保持 OPEN。

轮前裸验证器 drift=恰 {0312,0313,0226,0237}（盘面先行四面；0294 的
MOD-040 补丁在本事务内落盘，轮前不漂——与 R4G 的盘面先行模式不同，
如实披露）。

--test-refusal 严禁与 verify/self-test 并发。rc 直判不走管道。

Usage: p07_dirrect_r4h_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-refusal
"""
import hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common
from p06_txn import snapshot_gate

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
VERIFY_SHALLOW = os.environ.get("TPG_VERIFY_DEPTH", "shallow") != "full"
VERIFY_PREDECESSORS = ()

BATCH = "P07-B50"
TASK = "P07-B50"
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

SCRIPT_REL = "automation/scripts/p07_dirrect_r4h_register.py"
SELF_ART = "ART-P07-0317"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
SESSION = "S-20261215-011"
ANCHOR = "2026-12-15T16:00:00Z"
PREV_SESSION = "S-20261215-010"
PREV_ANCHOR = "2026-12-15T12:00:00Z"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

ROUTER_GO = "reconstruction/go-lego/gin-core/router.go"
ROUTER_TEST = "reconstruction/go-lego/gin-core/router_test.go"
ASM_SAMPLE = "analysis/disassembly/samples/w6_router_asm.jsonl"
MOD040 = "analysis/reconstruction/source_mapping/MOD-040.json"
FROZEN_TEST = "reconstruction/app/internal/router/middleware/middleware_handlers_test.go"
W12_TEST = "reconstruction/app/internal/router/middleware/middleware_w12_test.go"

# 主会话独立复跑后的终字节前置断言（实施交付面+主会话头注证据引用坐标校正）
SHA_ROUTER_GO = "38945d6d3ceeb9c8fb3c247ad72f909d0316b8db50f8d63254737cf9983f79e1"
SHA_ROUTER_TEST = "ffdd6b72db4277e38b54f75152b1369b3d6aef2d12231df4cce90e3d9195dbe8"
SHA_FROZEN_TEST = "7aaa1ae539632b43c02ac7440723e1956091937f7f1a7bcedb2798aa2163fc0b"
SHA_W12_TEST = "5cf824b1d1363c6ed74a14456ee16eede538aef7fe0df57a2027a79aed4aa084"

# 冻结测试面整脸扫描的既有良性命中（w12 既有测试/辅助函数名形状串，非本轮
# 新文本；按 frozen-face 整脸扫描披露先例走 extra_exclude 白名单）
W12_SHAPE_ALLOWLIST = (
    "TestW12WhitelistForEvaluate",
    "TestW12ModelRedirectForEvaluate",
    "TestW12SlidingWindowLimiter",
    "checkApikeyLimitForImagesV2",
    "TestW12CheckApikeyLimitForImagesV2",
)

REG_ROWS_PRE = 4207
REG_TAIL_PREV = "ART-P07-0316"
FINAL_ROWS = 4208          # +0317 self
SH_ROWS_PRE = 208
SH_ROWS_FINAL = 209
VR_ROWS_PRE = 184
VR_TAIL_PREV = "VAL-P07-169"
BT_ROWS_PRE = 50
IT_ROWS = 114
PT_ROWS = 126
EVREG_ROWS = 788
FP_R06 = 883

CK_R4G_PREFIX = "MOD-040 wave6 remediation (S-20261215-010):"
CK_R4F_PREFIX = "MOD-040 wave6 delivery (S-20261215-009):"
CK_R4E_PREFIX = "MOD-040 wave5 remediation-2 (S-20261215-008):"
MF_R4G_PREFIX = "MOD-040 wave6 remediation (S-20261215-010, batch P07-B50):"
MF_R4F_PREFIX = "MOD-040 wave6 delivery (S-20261215-009, batch P07-B50):"

R4G_CK_NEXT_PLAN = ("P07-B50 波6 外审整改完成（S-20261215-010）：外审 FAIL 六项闭合"
                    "（per-handler wrap 语义/接口拆分 RouterGroupExt/RouteTable 注册期 record/"
                    "真实生命周期计数测试/恒真守卫删除/门禁终字节复跑）。下一轮候选：①W7 gin-core "
                    "New 构造器族（0xd0fa60+闭包/tracerProvider/StdContext 前段）开批；②整改外审"
                    "复审回传；③ISSUE-P07-010 处置跟进；④OPEN issues 维持")

R4H_CK_NEXT_PLAN = ("①W6 整改2（S-20261215-011）外审复审回传——复审范围=受影响接口"
                    "（Mux/RouterGroup/RouterGroupExt/AsExt）、router 结构布局、路由注册相关函数"
                    "（外审明示不重审全部 31 函数）；②W7 gin-core New 构造器族（0xd0fa60+闭包/"
                    "tracerProvider/StdContext 前段）开批；③ISSUE-P07-010 处置跟进；④OPEN issues 维持")

CK_R4H_PREFIX = "MOD-040 wave6 复审整改2（S-20261215-011）："
CK_R4H_NOTE = (" MOD-040 wave6 复审整改2（S-20261215-011）：外审复审对 8106332 判 HOLD 三项闭合——"
 "(1) Mux.Group 声明返回型恢复 RouterGroup（0xf0ab21 精确一致，R4G 受控偏差撤销）；(2) router 结构"
 "恢复 ELF desc 0xfc19a0 单字段 8B face，路由记录移辅助存储 routeRecords（sync.Map 键=*gin.RouterGroup"
 " 与 router 1:1——键不持 router 故 SetFinalizer 可达、记录不泄漏；内层 mu 并发锁）；(3) 嵌套 Group 扩展"
 "能力传递不改原始签名——AsExt 适配器（d46765d 先例增补面）+冻结测试消费点 gin_core.AsExt 显式断言"
 "（middleware_handlers_test.go:122-139/middleware_w12_test.go:51-61，0226 v7/0237 v5）。新增四测试组"
 "（StructLayout/ReturnSignature/NestedGroupExtAdapter/RecordIsolation）；六翻转终字节全抓红"
 "（drop releaseContext/收敛单闭包/方法串 gin 面/record 丢组链/回填 routes 字段 size=16/AsExt 恒不承让"
 "——末项真件两组+冻结面多组双抓红）+ sha256 逐字节还原；门禁终字节复跑全绿（gofmt/build/plain "
 "0.010s/race 1.052s/vet/harness middleware 5.587s）；登记（R4H 脚本 ART-P07-0317）：0312/0313 v2→v3"
 "+0226 v6→v7+0237 v4→v5+0294 v8→v9（W6 notes 同型修正+summary 段）+FP 31 行 mark（P02-002 v87）+BT"
 "+SH+CK+MF+VR VAL-P07-170..183+快照 036 v167（bump-before-snapshot）；零-touch 面逐项核清；"
 "ISSUE-P07-010 OPEN 未动")

MF_R4H_PREFIX = "Wave6 re-review remediation-2 (S-20261215-011, R4H)"
MF_R4H_NOTE = (" Wave6 re-review remediation-2 (S-20261215-011, R4H) closed the three HOLD items: "
 "Mux.Group declared return type restored to RouterGroup (0xf0ab21 exact, controlled deviation "
 "withdrawn); router struct restored to the single-field 8B ELF face (0xfc19a0) with route records "
 "moved to package-level auxiliary storage routeRecords (sync.Map keyed by the router's own "
 "*gin.RouterGroup 1:1, SetFinalizer lifecycle, inner mutex); nested Group extension capability "
 "transferred via the AsExt adapter with frozen-test consumption points asserting explicitly "
 "(0226 v7 / 0237 v5); four new test groups (layout/return-signature/nested-adapter/"
 "record-isolation); six anti-false-green flips all caught on final bytes with sha-verified "
 "restores; all gates green on final bytes; batch HOLDS.")

BUMP_SUFFIX_0312 = ("；v3（S-20261215-011 波6整改2）：Mux.Group 返回型恢复 RouterGroup（0xf0ab21 精确，"
                 "受控偏差撤销）；router 单字段恢复（ELF desc 0xfc19a0 face）；routes 记录移辅助存储 "
                 "routeRecords（SetFinalizer 生命周期）；新增 AsExt 适配器；头注证据引用坐标精确化"
                 "（消费点 122-139/51-61）")
BUMP_SUFFIX_0313 = ("；v3（S-20261215-011 波6整改2）：AsExt 消费面改造（Nesting/Augmented）+四新增测试组"
                 "（布局/返回签名/嵌套适配/记录隔离）；*router 具体断言撤除（外审第 3 项）")
BUMP_SUFFIX_0226 = ("；v7（S-20261215-011 外审指令消费点适配）：newTestChain 内 g 后插 gin_core.AsExt 三行"
                 "守卫，RouteTable/Handlers/返回值改 ext.*（diff +8/-4 行逐行列证；其余冻结字节零改动；"
                 "复审第 3 项明示『在测试消费点显式进行类型断言或使用独立适配器』）")
BUMP_SUFFIX_0237 = ("；v5（S-20261215-011 外审指令消费点适配）：首链 g 后插 gin_core.AsExt 三行守卫+"
                 "RouteTable 改 ext.*（diff +5/-1 行；147/169/385 仅 GET/POST 消费不动）")
BUMP_SUFFIX_0294 = ("；v9（S-20261215-011 波6整改2）：W6 notes 携带被更正声明条目同型修正（Mux.Group 返回型"
                 "恢复/router 单字段/routeRecords 辅助存储/AsExt 适配）+summary 整改段；纯 asm 坐标短注不动")

FP_NOTE_R4G = ("；【S-20261215-010 波6整改】per-handler wrap 语义更正+RouterGroupExt 接口拆分+"
               "RouteTable 注册期 record（映射面同轮更正；ART-P07-0312/0313 v2）")
FP_NOTE_R4H = ("；【S-20261215-011 波6整改2】Mux.Group 返回型恢复 RouterGroup（0xf0ab21 精确）；"
               "router 单字段恢复、routes 移辅助存储 routeRecords（SetFinalizer 生命周期）；扩展槽经 "
               "AsExt 适配+冻结测试消费点断言（0226 v7/0237 v5；ART-P07-0312/0313 v3）")

BT_R4G_NOTE = ("；波6 外审整改收口（S-20261215-010）：外审 FAIL 六项闭合——per-handler wrap 语义"
              "（cap=len 0xd0e6f8/0xd0e6fb 亲读）+RouterGroup 九方法/RouterGroupExt 增补槽拆分+"
              "RouteTable 注册期 record（gin RouteInfo 实含 HandlerFunc 字段 gin.go:65-70 亲读："
              "外审前提不成立如实披露，Routes() 枚举面与 itab 返回型不符仍废弃）+真实生命周期计数"
              "测试组（恒真守卫删除）+冻结测试面单行业主裁决（558a88a 先例）+harness 镜像 stub 同形"
              "验证（middleware vet rc=0+plain ok 5.611s）+五翻转最终字节全抓红 sha 逐位还原+门禁"
              "（build/plain/race/vet/gofmt/§12）终字节复跑全绿；ISSUE-P07-010 保持 OPEN")
BT_R4H_NOTE = ("；P07-B50 复审整改2（S-20261215-011，R4H）：复审 HOLD 三项闭合——Mux.Group 返回型恢复 "
              "RouterGroup（0xf0ab21 精确，受控偏差撤销）；router 单字段恢复、routes 移辅助存储 "
              "routeRecords（SetFinalizer 生命周期+并发锁）；嵌套扩展经 AsExt 适配、冻结测试消费点断言"
              "（0226 v7/0237 v5）；四新增测试组+六翻转终字节全抓红；批 HOLDS（整改轮不开新批，B49 先例）")

VR_ENV = "linux/python3 -I / go1.21.5；真仓直跑实测"
VR_ROWS_SPEC = (
    ("VAL-P07-170", "STATIC_CONSISTENCY", SELF_ART,
     "gofmt -l reconstruction/go-lego/gin-core（终字节）",
     "rc=0；空输出", "rc=0；空输出（主会话独立复跑实录）", ""),
    ("VAL-P07-171", "STATIC_CONSISTENCY", SELF_ART,
     "go build ./...（go-lego 模块 go1.21.5，终字节）",
     "rc=0", "rc=0；go-lego build 实录", ""),
    ("VAL-P07-172", "UNIT_TEST", SELF_ART,
     "gin-core 包 plain 真实测试（终字节）",
     "rc=0；ok", "rc=0；plain ok 0.010s 实录", "ok"),
    ("VAL-P07-173", "UNIT_TEST", SELF_ART,
     "gin-core 包 -race -count=1 真实测试（终字节）",
     "rc=0；ok", "rc=0；-race -count=1 ok 1.052s 实录", "ok"),
    ("VAL-P07-174", "STATIC_CONSISTENCY", SELF_ART,
     "scoped go vet ./gin-core（终字节）",
     "rc=0；无发现", "rc=0；vet rc=0 实录", ""),
    ("VAL-P07-175", "UNIT_TEST", SELF_ART,
     "四新增测试组 -v 真跑（R4H 整改终字节）",
     "rc=0；四组全 PASS", "rc=0；TestRouterStructLayoutFace/TestMuxGroupReturnSignatureFace/"
     "TestNestedGroupExtAdapterFace/TestRouteTableRecordIsolation -v 全 PASS 实录", "PASS"),
    ("VAL-P07-176", "UNIT_TEST", SELF_ART,
     "harness（m040w5）stub 同形镜像冻结测试面（middleware vet 编译+plain 真跑）",
     "vet rc=0 + plain ok", "vet rc=0 + middleware plain ok 5.587s 实录；冻结 RouteTable 链 6/"
     "Handlers 5 断言在 AsExt 消费点真实执行", "ok"),
    ("VAL-P07-177", "UNIT_TEST", SELF_ART,
     "翻转① drop releaseContext（终字节）",
     "相关组 FAIL + sha 逐字节还原", "TestWrapHandlersPerElementLifecycleCounts/"
     "TestVerbRegistrationPerElementWrapCounts/TestWrapHandlersContextLifecycle 三组 FAIL 实录；"
     "router.go 还原 38945d6d 一致", "caught"),
    ("VAL-P07-178", "UNIT_TEST", SELF_ART,
     "翻转② 整链收敛单闭包 wrapped[:1]（终字节）",
     "计数组 FAIL + sha 还原", "两组 FAIL 实录（returned 1 closures）+router.go 还原 38945d6d 一致",
     "caught"),
    ("VAL-P07-179", "UNIT_TEST", SELF_ART,
     "翻转③ 方法串 gin 注册面 GET→POST（record 面不动）",
     "分发组 FAIL + sha 还原", "TestRouterVerbRegistrationAndDispatch FAIL 实录（gin 重路由 panic）"
     "+router.go 还原 38945d6d 一致", "caught"),
    ("VAL-P07-180", "UNIT_TEST", SELF_ART,
     "翻转④ record 丢组链（终字节）",
     "record 面 FAIL + sha 还原", "TestAugmentedSlotsRouteTableHandlers/"
     "TestNestedGroupExtAdapterFace 两组 FAIL 实录（chain = 1, want 3）+router.go 还原 38945d6d 一致",
     "caught"),
    ("VAL-P07-181", "UNIT_TEST", SELF_ART,
     "翻转⑤ 回填 routes 结构字段（终字节）",
     "布局组 FAIL + sha 还原", "TestRouterStructLayoutFace FAIL 实录（router size = 16, want 8）"
     "+router.go 还原 38945d6d 一致", "caught"),
    ("VAL-P07-182", "UNIT_TEST", SELF_ART,
     "翻转⑥ AsExt 恒不承让——真件（终字节）",
     "适配组 FAIL + sha 还原", "TestAugmentedSlotsRouteTableHandlers/"
     "TestNestedGroupExtAdapterFace FAIL 实录+router.go 还原 38945d6d 一致", "caught"),
    ("VAL-P07-183", "UNIT_TEST", SELF_ART,
     "翻转⑥ stub 面 AsExt 同翻转（harness m040w5 stub）",
     "冻结面多组 FAIL + stub sha 还原", "W46 冻结面测试组多组 FAIL 实录（ImagesPairs/AdsPicture/"
     "Generations/AudioSpeech 族断言）+stub 还原 edf6d70b 一致", "caught"),
)

SELF_DESC = ("P07-B50 MOD-040 波6 复审整改2登记脚本（R4H，import p07_register_common）："
    "①复审 HOLD 三项闭合登记：router.go/router_test.go v2→v3（Mux.Group 返回型恢复 RouterGroup "
    "0xf0ab21 精确+router 单字段恢复 ELF desc 0xfc19a0 face+routes 移辅助存储 routeRecords"
    "（sync.Map 键=*gin.RouterGroup 1:1+SetFinalizer 生命周期+内层 mu）+AsExt 适配器+四新增测试组）"
    "+冻结测试 0226 v6→v7/0237 v4→v5（外审指令消费点 gin_core.AsExt 显式断言适配）+MOD-040.json "
    "v8→v9（5 条携带被更正声明的 W6 注记 R4H 形状同型修正+summary 整改2段，补丁在本事务内落盘）；"
    "②登记：FP 31 行整改2 mark+P02-002 v86→v87+BT P07-B50 整改2注记+SH +S-20261215-011（functions=0，"
    "批保持）+CK notes/plan（batch/completed 保持 P07-B50）+MF 尾注+VR +VAL-P07-170..183+"
    "ART-P07-0317 自注册+快照 036 v166→v167（4208 行，snapshot_gate 全字段校验，bump 前置于快照）；"
    "③零触碰：0307-0311/0314/0315/0316/IT/EVREG/PT/MT/FP 其余行/AGENTS.md/original/历史脚本/"
    "冻结面其余字节；④核验面：轮前裸验证器 drift 集=恰 {0312,0313,0226,0237}（盘面先行四面；0294 "
    "补丁在事务内故轮前不漂）+公共模块 --self-test+本脚本 --self-test 合成正负对照+写盘后顺序终门"
    "（公共 self-test→r4h self-test→r4h verify→裸验证器 4208 行→gofmt→go build→go test plain+race"
    "→scoped vet，严禁并发，rc/输出不符即 FATAL 回滚）+§12 扫描零命中；⑤六翻转+stub AsExt 翻转"
    "终字节实录在案（VR 177..183 行）；harness（m040w5）stub 同形镜像验证实录（VR 176 行）；"
    "深度开关语义见 AGENTS §12.1；事务=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言；"
    "自带 --self-test/--verify/--test-refusal")

SNAP166_DESC = ("VAL-P06-002 验证记录（v166：P07-B50 MOD-040 波6 外审整改（S-20261215-010）="
  "ART-P07-0312/0313 v2+ART-P07-0226 v6（业主裁决单行）+ART-P07-0294 v8（31 条 W6 注记更正+"
  "summary 整改段）+FP 31 行整改注记 ART-P02-002 v86+BT P07-B50 整改注记+SH S-20261215-010+"
  "CK notes/plan+VR 新增 VAL-P07-159..169+ART-P07-0316 r4g 自注册+反假绿五翻转最终字节全抓红）"
  "后最终文件集重生成，行数=4207=提交树登记行数，与 036 登记严格同步；生成经 "
  "p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")

SNAP167_DESC = ("VAL-P06-002 验证记录（v167：P07-B50 MOD-040 波6 复审整改2（S-20261215-011）="
  "ART-P07-0312/0313 v3+ART-P07-0226 v7（消费点 AsExt 适配）+ART-P07-0237 v5（消费点 AsExt 适配）+"
  "ART-P07-0294 v9（5 条 W6 注记 R4H 形状同型修正+summary 整改2段）+FP 31 行整改2 mark "
  "ART-P02-002 v87+BT P07-B50 整改2注记+SH S-20261215-011+CK notes/plan+VR 新增 VAL-P07-170..183+"
  "ART-P07-0317 r4h 自注册+反假绿六翻转+stub AsExt 翻转终字节全抓红）后最终文件集重生成，"
  "行数=4208=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；"
  "语义沿革见 035 v3 描述与 ISSUE-P06-014）")

SNAP167_FOLLOW = "；executed_at 跟随 v167 快照（P07-B50 波6整改2轮）"
SNAP166_FOLLOW = "；executed_at 跟随 v166 快照（P07-B50 波6整改轮）"

# ---- the 31 W6 members (fid, name) ----
MEMBERS = []
_m = json.load(open(f"{ROOT}/{MOD040}", encoding="utf-8"))
for x in sorted([y for y in _m["mappings"] if y.get("source_position") == "W6"],
                key=lambda z: int(z["function_id"].split("-")[1], 16)):
    sym = x["symbol"].split("gin-core.")[1]
    MEMBERS.append((x["function_id"], sym))
FIDS = tuple(m[0] for m in MEMBERS)

# --------------------------- MOD-040.json v9 builder --------------------------

# 携带被本轮更正声明的 5 条 W6 注记（GET/POST/Any/Group/mux.Group 锚——
# 增补槽披露段逐字节同型；其余 19 条 r4g 更正注记与 7 条纯 asm 短注不动）
SEG_FIDS = ("FUNC-0xd0e6c0", "FUNC-0xd0e920", "FUNC-0xd0e480",
            "FUNC-0xd0e200", "FUNC-0xd0f7c0")
OLD_SEG = ("【增补槽披露（d46765d 先例：冻结测试面契约、二进制无独立函数、itab 0x1b05ff8 "
 "方法集仍为九槽）——S-20261215-010 整改后形状】RouterGroup 保持严格九方法不变；独立扩展接口 "
 "RouterGroupExt（内嵌九方法 RouterGroup）承载 Handlers()/RouteTable() 两增补槽"
 "（middleware_handlers_test.go:127-133 消费：Handlers 断言组级中间件数、RouteTable "
 "键=method+joinPaths 绝对路径取全链）；Mux.Group 声明返回型取 RouterGroupExt（受控偏差："
 "二进制方法型串 0xf0ab21 为 core.RouterGroup）；router 结构 = ELF 直读单字段 group + 增补承载"
 "字段 routes（RouteTable=注册期 record：键=method+joinPaths 绝对路径、值=组链+terminal 全链"
 "——无 engine 字段；v1 的「接口增两槽 + engine 承载字段」设计经外审 S-20261215-010 裁决废弃）。")
NEW_SEG = ("【增补槽披露（d46765d 先例：冻结测试面契约、二进制无独立函数、itab 0x1b05ff8 "
 "方法集仍为九槽）——S-20261215-011 整改2后形状】Mux.Group 声明返回型恢复 RouterGroup"
 "（签名串 0xf0ab21 精确一致，S-20261215-010 受控偏差撤销）；RouterGroupExt 独立扩展接口不变"
 "（内嵌九方法 RouterGroup）承载 Handlers()/RouteTable() 两增补槽；router 结构恢复 ELF desc "
 "0xfc19a0 单字段 8B face、routes 承载移辅助存储 routeRecords（sync.Map 键=*gin.RouterGroup "
 "1:1+SetFinalizer 生命周期+内层 mu）；扩展能力传递经 AsExt 适配器（RouterGroup→RouterGroupExt，"
 "不改原始签名）；冻结测试消费点 middleware_handlers_test.go:122-139/middleware_w12_test.go"
 ":51-61 经 gin_core.AsExt 显式断言（0226 v7/0237 v5）。")
# 被更正声明的字面形态（轮前应恰 5 处=5 目标注记各 1；轮后应 0 处）
OFFEND_MARKS = ("Mux.Group 声明返回型取 RouterGroupExt",
                "受控偏差：二进制方法型串",
                "增补承载字段 routes")
R4G_MARK = "S-20261215-010"
R4H_MARK = "S-20261215-011"
SUMMARY_R4G_TAIL = "sha256 逐字节还原。"
SUMMARY_R4H = ("波6 复审整改2（S-20261215-011，复审 HOLD 三项闭合）：Mux.Group 声明返回型恢复 "
 "RouterGroup（签名串 0xf0ab21 精确一致，S-20261215-010 受控偏差撤销）；router 结构恢复 ELF "
 "desc 0xfc19a0 单字段 8B face（routes 承载字段删除，记录移包级辅助存储 routeRecords——"
 "sync.Map 键=*gin.RouterGroup 与 router 1:1（键不持 router，SetFinalizer 可达、记录不泄漏）、"
 "内层 mu 并发锁）；嵌套 Group 扩展能力传递不改原始签名（AsExt 适配器；冻结测试消费点 "
 "gin_core.AsExt 显式断言——middleware_handlers_test.go:122-139/middleware_w12_test.go:51-61，"
 "0226 v7/0237 v5）；新增四测试组（TestRouterStructLayoutFace/TestMuxGroupReturnSignatureFace/"
 "TestNestedGroupExtAdapterFace/TestRouteTableRecordIsolation）；六翻转终字节全抓红+sha256 "
 "逐字节还原；门禁终字节复跑全绿。")


def build_mod040_v9(src):
    """MOD-040.json v9 builder: the five segment-carrying W6 notes are amended
    in place (OLD_SEG -> NEW_SEG); the summary gains the R4H paragraph; 174
    mappings unchanged. In-transaction patch (unlike R4G's out-of-band face);
    every pre/post state is asserted before returning the blob."""
    j = json.loads(src)
    if j.get("module_id") != "MOD-040":
        sys.exit(f"PATCHER REFUSAL: mod040 module_id {j.get('module_id')!r} drifted")
    ms = j.get("mappings")
    if not isinstance(ms, list) or len(ms) != 174:
        sys.exit(f"PATCHER REFUSAL: mod040 mappings {len(ms) if isinstance(ms, list) else '?'} != 174")
    byfid = {m.get("function_id"): m for m in ms}
    n_r4g = 0
    for fid in FIDS:
        m = byfid.get(fid)
        if m is None:
            sys.exit(f"PATCHER REFUSAL: {fid} W6 mapping missing")
        if m.get("source_position") != "W6" or m.get("r_state") not in ("R06", "R06_IMPLEMENTED"):
            sys.exit(f"PATCHER REFUSAL: {fid} not at the W6/R06 state")
        if R4G_MARK in (m.get("notes") or ""):
            n_r4g += 1
    if n_r4g != 24:
        sys.exit(f"PATCHER REFUSAL: {n_r4g} W6 notes carry the R4G mark, expect exactly 24")
    summ = j.get("summary") or ""
    if SUMMARY_R4H in summ:
        sys.exit("PATCHER REFUSAL: the summary already carries the R4H paragraph")
    if not summ.endswith(SUMMARY_R4G_TAIL):
        sys.exit("PATCHER REFUSAL: the summary tail is not at the R4G state")
    all_notes = "".join((m.get("notes") or "") for m in ms)
    n_seg = all_notes.count(OLD_SEG)
    if n_seg != 5:
        sys.exit(f"PATCHER REFUSAL: the R4G augmentation segment occurs {n_seg} times, expect 5")
    for mark in OFFEND_MARKS:
        n = all_notes.count(mark)
        if n != 5:
            sys.exit(f"PATCHER REFUSAL: offending claim {mark[:24]!r} occurs {n} times, expect 5")
    for fid in SEG_FIDS:
        note = byfid[fid].get("notes") or ""
        if note.count(OLD_SEG) != 1:
            sys.exit(f"PATCHER REFUSAL: {fid} segment occurrence != 1")
    for m in ms:
        if m.get("function_id") in SEG_FIDS:
            continue
        note = m.get("notes") or ""
        if any(mark in note for mark in OFFEND_MARKS) or OLD_SEG in note:
            sys.exit(f"PATCHER REFUSAL: {m.get('function_id')} carries an offending claim "
                     "outside the segment set")
    patched = 0
    for fid in SEG_FIDS:
        m = byfid[fid]
        m["notes"] = m["notes"].replace(OLD_SEG, NEW_SEG, 1)
        patched += 1
    if patched != 5:
        sys.exit(f"PATCHER REFUSAL: patched {patched} != 5 notes")
    j["summary"] = summ + SUMMARY_R4H
    all_notes2 = "".join((m.get("notes") or "") for m in ms)
    for mark in OFFEND_MARKS:
        if mark in all_notes2:
            sys.exit(f"PATCHER REFUSAL: offending claim {mark[:24]!r} survives the patch")
    if OLD_SEG in all_notes2 or "middleware_handlers_test.go:127-133" in all_notes2:
        sys.exit("PATCHER REFUSAL: the R4G segment shape survives the patch")
    n_r4h = sum(1 for m in ms if R4H_MARK in (m.get("notes") or ""))
    if n_r4h != 5:
        sys.exit(f"PATCHER REFUSAL: {n_r4h} notes carry the R4H mark, expect exactly 5")
    if not (j.get("summary") or "").endswith(SUMMARY_R4H):
        sys.exit("PATCHER REFUSAL: the summary lacks the appended R4H paragraph")
    return json.dumps(j, ensure_ascii=False, indent=2)


# ------------------------------ FP builder ------------------------------------

def build_fp(fp_rows, T):
    """function_progress 31-row remediation-2 note (pure function): R06 state
    unchanged; last_session/last_updated set; the R4H note appended after the
    R4G note."""
    out = [r[:] for r in fp_rows]
    idx = {r[0]: i for i, r in enumerate(out)}
    for m in MEMBERS:
        fid = m[0]
        i = idx.get(fid)
        if i is None:
            sys.exit(f"FATAL: function_progress: {fid} row missing")
        r = out[i]
        if r[2] != "R06_IMPLEMENTED":
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} not at R06 ({r[2]!r})")
        if r[10] != PREV_SESSION:
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} last_session "
                     f"{r[10]!r} != {PREV_SESSION!r} (target spent)")
        if not (r[13] or "").endswith(FP_NOTE_R4G):
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} lacks the R4G note tail")
        if FP_NOTE_R4H in r[13]:
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} already carries "
                     "the remediation-2 note")
        r[10] = SESSION
        r[11] = T
        r[13] = r[13] + FP_NOTE_R4H
    return out


def build_bt(bt_rows):
    return common.append_note(bt_rows, 0, 15, "P07-B50", BT_R4H_NOTE,
                             want_pre_tail=BT_R4G_NOTE, tag="bt-b50-r4h")


def build_ck(c, T):
    return common.checkpoint_update(
        c,
        {"last_session_id": SESSION,
         "last_checkpoint_time": T,
         "next_session_plan": R4H_CK_NEXT_PLAN,
        },
        want={"status": "P07_IN_PROGRESS",
              "current_phase": "P07_IN_PROGRESS",
              "current_module_id": "MOD-040",
              "current_batch_id": "P07-B50",
              "last_completed_task_id": "P07-B50",
              "last_session_id": PREV_SESSION,
              "last_checkpoint_time": PREV_ANCHOR,
              "next_session_plan": R4G_CK_NEXT_PLAN},
        notes_append=CK_R4H_NOTE,
        notes_spent_marker=CK_R4H_PREFIX,
        notes_guard_prefix=CK_R4G_PREFIX,
        tag="ck")


def build_mf(m, T):
    return common.manifest_update(m, MF_R4H_NOTE, MF_R4H_PREFIX, MF_R4G_PREFIX,
                                  status_expect=MF_STATUS_OK,
                                  binary_id_expect=BINARY_ID, tag="mf")


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-15", "P07-B50 MOD-040 波6 复审整改2轮：外审复审 HOLD 三项闭合"
           "（8106332 判定；批保持 P07-B50）", "P07", BATCH, ";".join(FIDS),
           SH_ROW_WORK.replace("{T}", T), SH_ROW_ARTS, "0", "0", "0",
           "tracking/session/session_checkpoint.json", R4H_CK_NEXT_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return common.append_row(sh_rows, row, want_tail_id=PREV_SESSION, tag="sh")


SH_ROW_WORK = ("p07_dirrect_r4h_register.py 生产（ART-P07-0317 自注册，快照 v167@4208 行 0 drift，"
              "锚点 {T}，bump 前置于快照）；①复审 HOLD 三项闭合：Mux.Group 返回型恢复 RouterGroup"
              "（签名串 0xf0ab21 精确一致，R4G 受控偏差撤销）+router 结构恢复 ELF desc 0xfc19a0 单字段"
              " 8B face（routes 承载字段删除，记录移包级辅助存储 routeRecords——sync.Map 键=*gin."
              "RouterGroup 与 router 1:1（键不持 router，SetFinalizer 可达、记录不泄漏）、内层 mu 并发锁）"
              "+嵌套 Group 扩展能力传递不改原始签名（AsExt 适配器 RouterGroup→RouterGroupExt；冻结测试"
              "消费点 gin_core.AsExt 显式断言 middleware_handlers_test.go:122-139/"
              "middleware_w12_test.go:51-61，0226 v7/0237 v5）；②四新增测试组（"
              "TestRouterStructLayoutFace unsafe.Sizeof==8/Offsetof==0 布局守卫/"
              "TestMuxGroupReturnSignatureFace 编译期返回型钉/TestNestedGroupExtAdapterFace 嵌套适配面/"
              "TestRouteTableRecordIsolation 记录隔离面）；③六翻转终字节全抓红（drop releaseContext→"
              "三组红/整链收敛单闭包 wrapped[:1]→两组红/方法串 gin 注册面 GET→POST→分发红/record 丢组链→"
              "链长红/回填 routes 字段→size=16 红/AsExt 恒不承让→真件两组红+stub 同翻转冻结面多组红）"
              "sha 逐位还原（router.go 38945d6d/stub edf6d70b）；④门禁终字节复跑：go-lego build rc=0+"
              "gin-core plain ok 0.010s+-race ok 1.052s+gofmt 零输出+scoped vet clean+四新组 -v 全 PASS+"
              "harness（m040w5）stub 同形镜像 middleware vet rc=0+plain ok 5.587s（冻结 RouteTable 6/"
              "Handlers 5 在 AsExt 消费点真实执行）+§12 零命中；⑤登记：0312/0313 v3+0226 v7+0237 v5+"
              "0294 v9（5 条携带被更正声明的 W6 注记 R4H 形状同型修正+summary 整改2段，纯 asm 短注不动）+"
              "FP 31 行 mark+P02-002 v87+BT P07-B50 整改2注记+SH 本行+CK notes/plan+MF 尾注+VR +"
              "VAL-P07-170..183+0317 自注册+快照 036 v167；⑥零触碰：0307-0311/0314/0315/0316/IT/EVREG/"
              "PT/MT/FP 其余行/AGENTS.md/original/历史脚本/冻结面其余字节；⑦--test-refusal 顺序执行"
              "严禁并发")
SH_ROW_ARTS = ("ART-P07-0317（本脚本 REGISTRATION_SCRIPT）；ART-P07-0312 v3（router.go R4H 三项整改）；"
              "ART-P07-0313 v3（router_test.go 四新增测试组）；ART-P07-0226 v7（冻结测试消费点 AsExt "
              "适配）；ART-P07-0237 v5（w12 测试消费点 AsExt 适配）；ART-P07-0294 v9（MOD-040.json W6 "
              "注记 R4H 同型修正+summary 整改2段）；ART-P02-002 v87（FP 字节重钉）；ART-P06-036 v167"
              "（快照重生成）；BT P07-B50 整改2注记；validation_results VAL-P07-170..183 十四行")
SH_ROW_NOTES = ("整改轮不开新批（current_batch_id 保持 P07-B50，B49/R4G 整改先例）；MOD-040 注记修正面="
               "5 条携带被更正声明条目（7 条纯 asm 坐标短注不动，R4G 先例）；锚点 {T}；36/036 v167")


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i2 = common.find_row(out, 0, "VAL-P06-002", "VAL-P06-002")
    r2 = out[i2]
    if SNAP167_FOLLOW in r2[15]:
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v167 marker already present")
    if not r2[15].endswith(SNAP166_FOLLOW):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 not at the v166 tail")
    r2[14] = T
    r2[15] = r2[15] + SNAP167_FOLLOW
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
    """Five in-place bumps (0312/0313/0226/0237/0294) + the FP re-pin + the
    self row. Bump order: deliverables BEFORE the snapshot regeneration. FP
    bytes are read from disk (already written inside the transaction)."""
    out = [r[:] for r in ar0]
    out = common.bump_in_place_row(out, "ART-P07-0312", ROUTER_GO, T,
                                   blobs[ROUTER_GO], BUMP_SUFFIX_0312, "2",
                                   SESSION, tag="bump-0312")
    out = common.bump_in_place_row(out, "ART-P07-0313", ROUTER_TEST, T,
                                   blobs[ROUTER_TEST], BUMP_SUFFIX_0313, "2",
                                   SESSION, tag="bump-0313")
    out = common.bump_in_place_row(out, "ART-P07-0226", FROZEN_TEST, T,
                                   blobs[FROZEN_TEST], BUMP_SUFFIX_0226, "6",
                                   SESSION, tag="bump-0226")
    out = common.bump_in_place_row(out, "ART-P07-0237", W12_TEST, T,
                                   blobs[W12_TEST], BUMP_SUFFIX_0237, "4",
                                   SESSION, tag="bump-0237")
    out = common.bump_in_place_row(out, "ART-P07-0294", MOD040, T, blobs[MOD040],
                                   BUMP_SUFFIX_0294, "8", SESSION, tag="bump-0294")
    idx = [i for i, rr in enumerate(out[1:], 1) if rr and rr[0] == FP_ROW_ART]
    if len(idx) != 1:
        sys.exit(f"FATAL: {FP_ROW_ART} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[10] != "86":
        sys.exit(f"PRE-WRITE REFUSAL: {FP_ROW_ART} version {r[10]!r} != 86")
    r[8] = str(os.path.getsize(f"{ROOT}/{FP}"))
    r[9] = common.sha256(f"{ROOT}/{FP}")
    r[10] = "87"
    r[11] = T
    r[12] = SESSION
    out = common.append_registry_row(out, common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P07-0316"), tag="reg-0317")
    return out


# ------------------------- delivered-plane checks ------------------------------

def deliverable_findings(post=False):
    """The remediation-2 mechanical sweep: the restored RouterGroup return
    type, the single-field router with auxiliary record storage, the AsExt
    adapter, the four new test groups and the frozen-test consumption-point
    adaptation."""
    out = []
    s = open(f"{ROOT}/{ROUTER_GO}", encoding="utf-8").read()
    t = open(f"{ROOT}/{ROUTER_TEST}", encoding="utf-8").read()
    f = open(f"{ROOT}/{FROZEN_TEST}", encoding="utf-8").read()
    w = open(f"{ROOT}/{W12_TEST}", encoding="utf-8").read()
    # per-element wrap semantics retained from R4G
    if "wrapped := make([]gin.HandlerFunc, len(handlers))" not in s:
        out.append("impl: wrapHandlers is not the cap=len per-element assembly")
    if "cc := newContext(gc)" not in s or "defer releaseContext(cc)" not in s \
            or "h(cc)" not in s:
        out.append("impl: the func1 lifecycle face (newContext/defer release/h(cc)) drifted")
    if "toGinHandler" in s or "toGinHandler" in t:
        out.append("impl: the removed v1 glue layer toGinHandler survived")
    if "ginHandle" in s:
        out.append("impl: the removed v1 ginHandle layer survived")
    # R4H-1: Mux.Group declared return type = RouterGroup (0xf0ab21 exact)
    mblk = s.split("type Mux interface {")[1].split("}")[0]
    if "Group(relativePath string, handlers ...HandlerFunc) RouterGroup" not in mblk:
        out.append("impl: Mux.Group declared return type is not RouterGroup")
    if "RouterGroupExt" in mblk:
        out.append("impl: the withdrawn controlled deviation survives on Mux")
    # strict 9-method RouterGroup + the RouterGroupExt split (unchanged faces)
    blk = s.split("type RouterGroup interface {")[1].split("}")[0]
    for v in ("Any", "DELETE", "GET", "Group", "HEAD", "OPTIONS", "PATCH", "POST", "PUT"):
        if f"\t{v}(" not in blk:
            out.append(f"impl: RouterGroup interface lacks {v}")
    if "Handlers()" in blk or "RouteTable()" in blk:
        out.append("impl: RouterGroup must not carry the augmentation slots")
    if "type RouterGroupExt interface {" not in s \
            or "Handlers() []HandlerFunc" not in s.split("type RouterGroupExt interface {")[1].split("}")[0] \
            or "RouteTable() map[string][]HandlerFunc" not in s.split("type RouterGroupExt interface {")[1].split("}")[0]:
        out.append("impl: RouterGroupExt split face missing")
    if "func AsExt(g RouterGroup) (RouterGroupExt, bool)" not in s:
        out.append("impl: the AsExt adapter face missing")
    # R4H-2: single-field router + auxiliary record storage, no carrier field
    rblk = s.split("type router struct {")[1].split("}")[0]
    if "group *gin.RouterGroup" not in rblk:
        out.append("impl: the router struct single group field drifted")
    if "routes" in rblk:
        out.append("impl: the routes carrier field survived on router")
    if "var routeRecords sync.Map" not in s \
            or "runtime.SetFinalizer(r," not in s \
            or "routeRecords.LoadOrStore(" not in s:
        out.append("impl: the routeRecords auxiliary storage face drifted")
    rrblk = s.split("type routerRoutes struct {")[1].split("}")[0]
    if "sync.Mutex" not in rrblk or "routes map[string][]HandlerFunc" not in rrblk:
        out.append("impl: the inner routerRoutes mu/routes face drifted")
    if "func (r *router) record(" not in s:
        out.append("impl: the registration-time record face missing")
    if "func (m *mux) Group(relativePath string, handlers ...HandlerFunc) RouterGroup {" not in s \
            or "func (r *router) Group(relativePath string, handlers ...HandlerFunc) RouterGroup {" not in s:
        out.append("impl: the Group function return-type face drifted")
    if "增补槽（d46765d 先例" not in s:
        out.append("impl: the augmentation disclosure missing")
    # tests: four new groups + the R4G counting groups retained
    for g in ("TestRouterStructLayoutFace", "TestMuxGroupReturnSignatureFace",
              "TestNestedGroupExtAdapterFace", "TestRouteTableRecordIsolation",
              "TestWrapHandlersPerElementLifecycleCounts",
              "TestVerbRegistrationPerElementWrapCounts"):
        if g not in t:
            out.append(f"test: test group {g} missing")
    if "TestAntiFalseGreenFlipRecords" in t or "w6FlipRecordsExist" in t:
        out.append("test: the vacuous constant guard survived")
    if t.count("func Test") < 14:
        out.append("test: fewer than 14 test groups")
    # frozen test consumption points (0226 v7 / 0237 v5)
    if "func newTestChain(t *testing.T) (gin_core.Mux, gin_core.RouterGroupExt, *testCache)" not in f:
        out.append("frozen: the newTestChain RouterGroupExt face missing")
    if "gin_core.AsExt(g)" not in f \
            or "must carry the RouterGroupExt augmentation via gin_core.AsExt" not in f:
        out.append("frozen: the AsExt consumption guard missing (0226)")
    if "ext.RouteTable()" not in f or "ext.Handlers()" not in f:
        out.append("frozen: the augmentation consumption drifted")
    if "*gin_core.RouterGroup" in f:
        out.append("frozen: the *gin_core.RouterGroup pointer form survived (0226)")
    if "gin_core.AsExt(g)" not in w \
            or "w12 chain group must carry the RouterGroupExt augmentation via gin_core.AsExt" not in w:
        out.append("w12: the AsExt consumption guard missing (0237)")
    if "ext.RouteTable()" not in w:
        out.append("w12: the RouteTable consumption drifted")
    if "*gin_core.RouterGroup" in w:
        out.append("w12: the *gin_core.RouterGroup pointer form survived (0237)")
    return out


# ------------------------------- production ------------------------------------

def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"R4H anchor {ANCHOR}")
    ar0 = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard ----
    hits = []
    if SELF_ART in byid:
        hits.append(f"artifact_registry: {SELF_ART} already present")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_R4H_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R4H paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R4H_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R4H paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-16:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    _spec_ids = {x[0] for x in VR_ROWS_SPEC}
    if any(r and r[0] in _spec_ids for r in _vr0[1:]):
        hits.append("validation_results: VAL-P07-170..183 rows already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP167_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v167 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    for r in _sh0[1:][-10:]:
        if len(r) != 14:
            sys.exit(f"FATAL: session_history(pre): tail row {r[0]} col mismatch")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0g = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0g, 16, "batch_tasks(guard)")
    if BT_R4H_NOTE in "".join(r[15] for r in _bt0g[1:] if r and r[0] == BATCH):
        hits.append("batch_tasks: P07-B50 already carries the remediation-2 note")
    for aid, want_v in (("ART-P07-0312", "3"), ("ART-P07-0313", "3"),
                        ("ART-P07-0226", "7"), ("ART-P07-0237", "5"),
                        ("ART-P07-0294", "9"), (FP_ROW_ART, "87"),
                        (SNAP_ROW, "167")):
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
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R4G state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R4H base")
    if _ck0.get("next_session_plan") != R4G_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if CK_R4H_PREFIX in _ck0.get("notes", "") \
            or CK_R4G_PREFIX not in _ck0.get("notes", "") \
            or CK_R4F_PREFIX not in _ck0.get("notes", "") \
            or CK_R4E_PREFIX not in _ck0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if MF_R4H_PREFIX in _mf0.get("notes", "") \
            or MF_R4G_PREFIX not in _mf0.get("notes", "") \
            or MF_R4F_PREFIX not in _mf0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={(ar0[-1][0] if ar0 and ar0[-1] else None)!r})")
    # zero-touch faces: reg==disk
    for aid, rel, want_v in (
            ("ART-P07-0307", "reconstruction/go-lego/gin-core/context.go", "1"),
            ("ART-P07-0308", "reconstruction/go-lego/gin-core/context_impl.go", "2"),
            ("ART-P07-0309", "reconstruction/go-lego/gin-core/context_test.go", "2"),
            ("ART-P07-0310", "reconstruction/go-lego/pkg/logger/logger_test.go", "1"),
            ("ART-P07-0295", "reconstruction/go-lego/go.mod", "5"),
            ("ART-P07-0296", "reconstruction/go-lego/go.sum", "5"),
            ("ART-P07-0306", "reconstruction/go-lego/pkg/logger/logger_test.go", "2"),
            ("ART-P07-0311", "automation/scripts/p07_dirrect_r4e_register.py", "1"),
            ("ART-P07-0314", ASM_SAMPLE, "1"),
            ("ART-P07-0315", "automation/scripts/p07_dirrect_r4f_register.py", "1"),
            ("ART-P07-0316", "automation/scripts/p07_dirrect_r4g_register.py", "1")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    # the four out-of-band faces: rows at pre-round versions, DISK bytes are
    # the remediated terminal bytes (main-session-verified sha) -> drift
    for aid, rel, want_v, want_sha in (
            ("ART-P07-0312", ROUTER_GO, "2", SHA_ROUTER_GO),
            ("ART-P07-0313", ROUTER_TEST, "2", SHA_ROUTER_TEST),
            ("ART-P07-0226", FROZEN_TEST, "6", SHA_FROZEN_TEST),
            ("ART-P07-0237", W12_TEST, "4", SHA_W12_TEST)):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel:
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the pre-round row state")
        if hashlib.sha256(b).hexdigest() != want_sha:
            sys.exit(f"PRECONDITION REFUSAL: {aid} disk bytes are not the "
                     "main-session-verified terminal bytes")
        if r[9] == hashlib.sha256(b).hexdigest():
            sys.exit(f"PRECONDITION REFUSAL: {aid} row pins the DISK bytes — "
                     "the out-of-band remediation state is missing")
    # MOD-040: the v9 patch lands INSIDE this transaction -> the row pins the
    # current disk bytes (no pre-round drift) — disclosed deviation from R4G
    r = byid.get("ART-P07-0294")
    b = open(f"{ROOT}/{MOD040}", "rb").read()
    if r is None or r[10] != "8" or r[6] != MOD040 \
            or r[9] != hashlib.sha256(b).hexdigest() \
            or r[8] != str(len(b)):
        sys.exit("PRECONDITION REFUSAL: ART-P07-0294 not at the v8 reg==disk state")
    _rfp = byid.get(FP_ROW_ART)
    if _rfp is None or _rfp[10] != "86" \
            or _rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or _rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"PRECONDITION REFUSAL: {FP_ROW_ART} not at the v86 pin")
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != "166" \
            or not (_r036[13] or "").endswith(SNAP166_DESC):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v166 pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] or _r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(SNAP166_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v166 tail state")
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
    if sum(1 for x in _fp0[1:] if x[2] == "R06_IMPLEMENTED") != FP_R06:
        sys.exit("PRECONDITION REFUSAL: function_progress R06 count drifted")
    f = deliverable_findings()
    if f:
        sys.exit("PRECONDITION REFUSAL: deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    # the pre-round bare validator: drift = exactly the four out-of-band faces
    # (0294 excluded: the MOD-040 v9 patch lands inside this transaction)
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
    want_drift = {"ART-P07-0312", "ART-P07-0313", "ART-P07-0226", "ART-P07-0237"}
    got_drift = {d.get("artifact_id") for d in (_vres.get("drift") or [])}
    if got_drift != want_drift or _vres.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: pre-R4H bare validator drift "
                 f"{sorted(got_drift)!r} != the out-of-band faces "
                 f"{sorted(want_drift)!r} / missing {_vres.get('missing')!r}")
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/go-lego/gin-core"],
                       capture_output=True, text=True)
    if r.returncode != 0 or r.stdout.strip():
        sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean: {r.stdout.strip()[:200]}")

    # ---- dry-run ----
    m40_new = build_mod040_v9(open(f"{ROOT}/{MOD040}", encoding="utf-8").read())
    new_fp = build_fp(_fp0, T)
    new_bt = build_bt(_bt0g)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)
    blobs = {MOD040: m40_new,
             ROUTER_GO: open(f"{ROOT}/{ROUTER_GO}", encoding="utf-8").read(),
             ROUTER_TEST: open(f"{ROOT}/{ROUTER_TEST}", encoding="utf-8").read(),
             FROZEN_TEST: open(f"{ROOT}/{FROZEN_TEST}", encoding="utf-8").read(),
             W12_TEST: open(f"{ROOT}/{W12_TEST}", encoding="utf-8").read()}
    new_ar = build_registry(ar0, T, blobs)
    final_rows = len(new_ar) - 1
    if final_rows != FINAL_ROWS:
        sys.exit(f"DRY-RUN FAIL: final rows {final_rows} != {FINAL_ROWS}")
    common.scan_new_files("production", [os.path.abspath(__file__),
                                         f"{ROOT}/{ROUTER_GO}",
                                         f"{ROOT}/{ROUTER_TEST}",
                                         f"{ROOT}/{FROZEN_TEST}",
                                         f"{ROOT}/{W12_TEST}",
                                         f"{ROOT}/{MOD040}"],
                          extra_exclude=(BINARY_ID.split(":")[1],)
                          + W12_SHAPE_ALLOWLIST)
    common.scan_new_record_texts(
        CK_R4H_NOTE, MF_R4H_NOTE, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES.replace("{T}", T), SH_ROW_ARTS, R4H_CK_NEXT_PLAN,
        SNAP167_FOLLOW, SNAP167_DESC, SELF_DESC, BT_R4H_NOTE,
        BUMP_SUFFIX_0312, BUMP_SUFFIX_0313, BUMP_SUFFIX_0226,
        BUMP_SUFFIX_0237, BUMP_SUFFIX_0294, FP_NOTE_R4H, BT_R4G_NOTE,
        NEW_SEG, SUMMARY_R4H,
        *(x[4] + x[5] + x[6] for x in VR_ROWS_SPEC))

    # ============ Transaction ============
    plane = [REG, SNAP, VR, IT, SH, CK, MF, BT, PT, FP, MT,
             "AGENTS.md", EVREG, MOD040, ROUTER_GO, ROUTER_TEST, FROZEN_TEST,
             W12_TEST,
             "reconstruction/go-lego/gin-core/context.go",
             "reconstruction/go-lego/gin-core/context_impl.go",
             "reconstruction/go-lego/gin-core/context_test.go",
             "reconstruction/go-lego/pkg/logger/logger_test.go",
             "reconstruction/go-lego/go.mod", "reconstruction/go-lego/go.sum",
             "automation/scripts/p07_dirrect_r4e_register.py",
             "automation/scripts/p07_dirrect_r4f_register.py",
             "automation/scripts/p07_dirrect_r4g_register.py",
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
        assert r36[10] == "166", r36[10]
        r36[8] = str(os.path.getsize(f"{ROOT}/{SNAP}"))
        r36[9] = common.sha256(f"{ROOT}/{SNAP}")
        r36[10] = "167"
        r36[11] = T
        r36[12] = SESSION
        r36[13] = r36[13] + SNAP167_DESC
        r36[14] = "VERIFIED"
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")

        # ---- 盘面重算 ----
        _arf = common.read_csv(f"{ROOT}/{REG}")
        _b = {x[0]: x for x in _arf[1:]}
        for aid, rel in ((SELF_ART, SCRIPT_REL), ("ART-P07-0312", ROUTER_GO),
                         ("ART-P07-0313", ROUTER_TEST),
                         ("ART-P07-0226", FROZEN_TEST),
                         ("ART-P07-0237", W12_TEST),
                         ("ART-P07-0294", MOD040),
                         (FP_ROW_ART, FP), (SNAP_ROW, SNAP)):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: the bumped {aid} pin does not match the "
                         "on-disk bytes (盘面重算 mismatch)")
        for aid, rel in (("ART-P07-0307", "reconstruction/go-lego/gin-core/context.go"),
                         ("ART-P07-0308", "reconstruction/go-lego/gin-core/context_impl.go"),
                         ("ART-P07-0309", "reconstruction/go-lego/gin-core/context_test.go"),
                         ("ART-P07-0310", "reconstruction/go-lego/pkg/logger/logger_test.go"),
                         ("ART-P07-0311", "automation/scripts/p07_dirrect_r4e_register.py"),
                         ("ART-P07-0314", ASM_SAMPLE),
                         ("ART-P07-0315", "automation/scripts/p07_dirrect_r4f_register.py"),
                         ("ART-P07-0316", "automation/scripts/p07_dirrect_r4g_register.py")):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}"):
                sys.exit(f"FATAL: the zero-touch face {aid} drifted")

        # ---- zero-touch integrity ----
        common.assert_zero_touch(states, [
            f"{ROOT}/{x}" for x in
            ("AGENTS.md", EVREG, IT, PT, MT,
             "reconstruction/go-lego/gin-core/context.go",
             "reconstruction/go-lego/gin-core/context_impl.go",
             "reconstruction/go-lego/gin-core/context_test.go",
             "reconstruction/go-lego/pkg/logger/logger_test.go",
             "reconstruction/go-lego/go.mod", "reconstruction/go-lego/go.sum",
             "automation/scripts/p07_dirrect_r4e_register.py",
             "automation/scripts/p07_dirrect_r4f_register.py",
             "automation/scripts/p07_dirrect_r4g_register.py",
             "automation/scripts/p07_register_common.py")])
        if common.read_csv(f"{ROOT}/{IT}") != [r[:] for r in _it0]:
            sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker rows modified")
        if common.read_csv(f"{ROOT}/{EVREG}") != [r[:] for r in _ev0]:
            sys.exit("FATAL: ZERO-TOUCH violated: evidence_registry rows modified")
        if common.read_csv(f"{ROOT}/{PT}") != [r[:] for r in _pt0]:
            sys.exit("FATAL: ZERO-TOUCH violated: project_tasks rows modified")
        b50_now = [x for x in common.read_csv(f"{ROOT}/{BT}")[1:] if x and x[0] == BATCH][0]
        b50_pre = [x for x in _bt0g[1:] if x and x[0] == BATCH][0]
        if b50_now[:15] != b50_pre[:15] \
                or b50_now[15] != b50_pre[15] + BT_R4H_NOTE:
            sys.exit("FATAL: ZERO-TOUCH violated: batch_tasks P07-B50 moved "
                     "beyond the remediation-2 note")
        if not common.snapshot_prefix(states, f"{ROOT}/{SH}"):
            sys.exit("FATAL: ZERO-TOUCH violated: session_history pre-round rows modified")
        _vr_now = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr_now) != len(_vr0) + len(VR_ROWS_SPEC):
            sys.exit("FATAL: validation_results row count drifted")
        _i_v2e = common.find_row(_vr0, 0, "VAL-P06-002", "zt-vr")
        for _j, (_a, _b2) in enumerate(zip(_vr0, _vr_now)):
            if _j == _i_v2e:
                if _b2[:14] != _a[:14] or _b2[14] != T \
                        or _b2[15] != _a[15] + SNAP167_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v167 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        _fp_now = common.read_csv(f"{ROOT}/{FP}")
        if len(_fp_now) != len(_fp0):
            sys.exit("FATAL: function_progress row count drifted")
        _fp_w6 = set(FIDS)
        for i, (a, b2) in enumerate(zip(_fp0, _fp_now)):
            if i == 0:
                continue
            if a[0] in _fp_w6:
                if b2[:10] != a[:10] or b2[10] != SESSION or b2[11] != T \
                        or b2[13] != a[13] + FP_NOTE_R4H:
                    sys.exit("FATAL: ZERO-TOUCH violated: function_progress W6 "
                             f"row {a[0]} moved beyond the remediation-2 note")
                continue
            if a != b2:
                sys.exit("FATAL: ZERO-TOUCH violated: function_progress "
                         f"non-W6 row {a[0]} modified")
        f = deliverable_findings()
        if f:
            sys.exit("FATAL: deliverable findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))

        # ---- POST-WRITE TERMINAL GATE: strictly sequential ----
        for path, args, marker in (
                (f"{ROOT}/automation/scripts/p07_register_common.py",
                 ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--verify",), "R4H VERIFY PASS")):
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
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/go-lego/gin-core"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"FATAL: terminal gate failed (gofmt -l not clean, VR row "
                     f"VAL-P07-170); rolling back all files\n{r.stdout.strip()[:200]}")
        b = subprocess.run(["go", "build", "./..."], capture_output=True, text=True,
                           cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600)
        if b.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (go build rc={b.returncode}, "
                     f"VR row VAL-P07-171); rolling back all files\n"
                     f"{(b.stdout + b.stderr)[-800:]}")
        for extra in ([], ["-race", "-count=1"]):
            t = subprocess.run(["go", "test"] + extra + ["./gin-core/"],
                               capture_output=True, text=True,
                               cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600)
            if t.returncode != 0 or "ok  " not in t.stdout:
                sys.exit(f"FATAL: terminal gate failed (go test {' '.join(extra)} "
                         f"rc={t.returncode}, VR row VAL-P07-172/173); rolling "
                         f"back all files\n{(t.stdout + t.stderr)[-800:]}")
        v = subprocess.run(["go", "vet", "./gin-core"], capture_output=True, text=True,
                           cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600)
        if v.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (go vet rc={v.returncode}, "
                     f"VR row VAL-P07-174); rolling back all files\n"
                     f"{(v.stdout + v.stderr)[-800:]}")
    except BaseException:
        common.rollback(states)
        raise

    print("OK P07-B50 wave6 re-review remediation-2 written with anchor " + T)
    print("  the three re-review HOLD items closed: Mux.Group return type "
          "restored to RouterGroup (0xf0ab21 exact), the single-field router "
          "with routeRecords auxiliary storage, the AsExt adapter with "
          "frozen-test consumption-point asserts; four new test groups; six "
          "flips + the stub AsExt flip caught on the final bytes; REG "
          "4207->4208, 0312/0313 v3, 0226 v7, 0237 v5, 0294 v9, FP 31 rows + "
          "ART-P02-002 v87, BT note, SH S-20261215-011, CK/MF synced, VR "
          "VAL-P07-170..183, snapshot 036 v167 (4208 rows PASS 0 drift, "
          "bump-before-snapshot); zero-touch holds; terminal gate ran "
          "sequentially INSIDE the envelope")


# --------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the R4H terminal state "
                 f"(rows={len(ar) - 1}, tail={(ar[-1][0] if ar and ar[-1] else None)!r})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    if self_row is None or self_row[10] != "1" or self_row[12] != SESSION \
            or self_row[6] != SCRIPT_REL \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} reg==disk state")
    for aid, rel, want_v, suffix in (
            ("ART-P07-0312", ROUTER_GO, "3", BUMP_SUFFIX_0312),
            ("ART-P07-0313", ROUTER_TEST, "3", BUMP_SUFFIX_0313),
            ("ART-P07-0226", FROZEN_TEST, "7", BUMP_SUFFIX_0226),
            ("ART-P07-0237", W12_TEST, "5", BUMP_SUFFIX_0237),
            ("ART-P07-0294", MOD040, "9", BUMP_SUFFIX_0294)):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[12] != SESSION or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {SESSION} "
                     "reg==disk state")
        if not (r[13] or "").endswith(suffix):
            sys.exit(f"VERIFY FAIL: {aid} lacks the remediation-2 suffix")
    for aid, rel, want_v in (("ART-P07-0307", "reconstruction/go-lego/gin-core/context.go", "1"),
                             ("ART-P07-0308", "reconstruction/go-lego/gin-core/context_impl.go", "2"),
                             ("ART-P07-0309", "reconstruction/go-lego/gin-core/context_test.go", "2"),
                             ("ART-P07-0310", "reconstruction/go-lego/pkg/logger/logger_test.go", "1"),
                             ("ART-P07-0311", "automation/scripts/p07_dirrect_r4e_register.py", "1"),
                             ("ART-P07-0314", ASM_SAMPLE, "1"),
                             ("ART-P07-0315", "automation/scripts/p07_dirrect_r4f_register.py", "1"),
                             ("ART-P07-0316", "automation/scripts/p07_dirrect_r4g_register.py", "1")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk state (zero-touch)")
    rfp = byid.get(FP_ROW_ART)
    if rfp is None or rfp[10] != "87" or rfp[12] != SESSION \
            or rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v87 pin")
    f = deliverable_findings()
    if f:
        sys.exit("VERIFY FAIL: deliverable findings:\n" + "\n".join(f"  {x}" for x in f[:20]))
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != "167" or not r36[13].endswith(SNAP167_DESC):
        sys.exit("VERIFY FAIL: 036 not at v167")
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
    if ck.get("next_session_plan") != R4H_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("current_batch_id") != BATCH \
            or ck.get("last_completed_task_id") != BATCH \
            or ck.get("current_module_id") != "MOD-040":
        sys.exit("VERIFY FAIL: checkpoint batch/completed/module pointers must "
                 f"HOLD at {BATCH}/MOD-040 (the remediation-round hold)")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    if CK_R4H_PREFIX not in ck.get("notes", "") \
            or CK_R4G_PREFIX not in ck.get("notes", "") \
            or CK_R4F_PREFIX not in ck.get("notes", "") \
            or CK_R4E_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    s11 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s11) != 1 or s11[0][4] != BATCH or s11[0][3] != "P07" \
            or s11[0][8] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_OK or MF_R4H_PREFIX not in mf.get("notes", "") \
            or MF_R4G_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/R4H paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP167_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v167 follow state")
    _spec = [x[0] for x in VR_ROWS_SPEC]
    _v7 = [x for x in vr[1:] if x and x[0] in set(_spec)]
    if [x[0] for x in _v7] != _spec \
            or any(x[10] != "PASS" or x[14] != r36[11] for x in _v7):
        sys.exit("VERIFY FAIL: the VAL-P07-170..183 rows missing/not-PASS/drifted")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P07-010" or it[-1][8] != "OPEN":
        sys.exit("VERIFY FAIL: issue_tracker drifted (zero-touch)")
    bt = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(bt, 16, "batch_tasks(verify)")
    if len(bt) - 1 != BT_ROWS_PRE or not bt or not bt[-1] \
            or bt[-1][0] != BATCH or bt[-1][10] != "COMPLETED":
        sys.exit("VERIFY FAIL: batch_tasks tail drifted")
    if not bt[-1][15].endswith(BT_R4H_NOTE):
        sys.exit("VERIFY FAIL: batch_tasks B50 row lacks the remediation-2 note")
    fp = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(fp, 15, "function_progress(verify)")
    n06 = sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED")
    if n06 != FP_R06:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != {FP_R06}")
    _fidx = {x[0]: x for x in fp[1:]}
    for m in MEMBERS:
        r = _fidx.get(m[0])
        if r is None or r[2] != "R06_IMPLEMENTED" or r[10] != SESSION \
                or not r[13].endswith(FP_NOTE_R4H):
            sys.exit(f"VERIFY FAIL: function_progress {m[0]} not at the "
                     "remediation-2 W6 state")
    mt = common.read_csv(f"{ROOT}/{MT}")
    common.assert_cols(mt, 14, "module_tasks(verify)")
    _mtd = {x[0]: x for x in mt[1:]}
    if _mtd.get("MOD-040", [""] * 14)[9] != "IN_PROGRESS":
        sys.exit("VERIFY FAIL: module_tasks MOD-040 status drifted")
    m40 = json.load(open(f"{ROOT}/{MOD040}", encoding="utf-8"))
    _all_notes = "".join((m.get("notes") or "") for m in m40.get("mappings", []))
    if len(m40.get("mappings", [])) != 174 \
            or any(mark in _all_notes for mark in OFFEND_MARKS) \
            or sum(1 for m in m40["mappings"] if R4H_MARK in (m.get("notes") or "")) != 5 \
            or not (m40.get("summary") or "").endswith(SUMMARY_R4H):
        sys.exit("VERIFY FAIL: MOD-040.json not at the v9 amended state")
    scan_files = [os.path.abspath(__file__), f"{ROOT}/{ROUTER_GO}",
                  f"{ROOT}/{ROUTER_TEST}", f"{ROOT}/{FROZEN_TEST}",
                  f"{ROOT}/{W12_TEST}", f"{ROOT}/{MOD040}"]
    common.scan_new_files("VERIFY", scan_files,
                          extra_exclude=(BINARY_ID.split(":")[1],)
                          + W12_SHAPE_ALLOWLIST)
    if not VERIFY_SHALLOW:
        for path, marker in VERIFY_PREDECESSORS:
            v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}", "--verify"],
                               capture_output=True, text=True)
            if v.returncode != 0 or marker not in (v.stdout + v.stderr):
                sys.exit(f"VERIFY FAIL: {path} --verify rc={v.returncode}")
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: bare validator rc={g.returncode}: {g.stdout[-300:]}")
    print("R4H VERIFY PASS: the three re-review HOLD items closed — Mux.Group "
          "return type restored to RouterGroup (0xf0ab21 exact), the "
          "single-field router with routeRecords auxiliary storage "
          "(SetFinalizer lifecycle + inner mu), the AsExt adapter with the "
          "frozen-test consumption-point asserts; four new test groups; six "
          "flips + the stub AsExt flip caught on the final bytes; REG 4208 "
          "rows tail ART-P07-0317, 0312/0313 v3, 0226 v7, 0237 v5, 0294 v9, "
          "FP 31 rows + ART-P02-002 v87, BT/SH/CK/MF synced, VR "
          "VAL-P07-170..183, snapshot 036 v167 (4208 rows PASS 0 drift); "
          "zero-touch holds; bump-before-snapshot")


# ------------------------------ test-refusal ---------------------------------

def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R4H records; every
    run leaves all files byte-unchanged (unconditional finally-restore)."""
    def _snapshot():
        files = [REG, SNAP, VR, SH, CK, MF, BT, FP, MOD040,
                 ROUTER_GO, ROUTER_TEST, FROZEN_TEST, W12_TEST]
        return {f"{ROOT}/{x}": open(f"{ROOT}/{x}", "rb").read() for x in files}

    def _check(pre, label):
        for x, b in pre.items():
            assert open(x, "rb").read() == b, \
                f"REFUSAL DRILL FAIL: {label} modified {x}"

    pre = _snapshot()

    def _drill(label, mutate, want_markers):
        mutate()
        try:
            r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                               capture_output=True, text=True)
            ok = r.returncode != 0 and all(m in r.stderr for m in want_markers)
            assert ok, f"REFUSAL-{label} FAIL: {r.stderr[-300:]}"
        finally:
            for x, b in pre.items():
                common.atomic_write(x, b)
        _check(pre, label)

    def _seed_row():
        rows = common.read_csv(f"{ROOT}/{REG}")
        blob = open(os.path.abspath(__file__), "rb").read()
        rows.append([SELF_ART, TASK, BATCH, "", "", "REGISTRATION_SCRIPT",
                     SCRIPT_REL, "PYTHON", str(len(blob)),
                     hashlib.sha256(blob).hexdigest(), "1", T, SESSION,
                     "seed", "VERIFIED", ""])
        common.write_csv(f"{ROOT}/{REG}", rows)
    _drill("a", _seed_row, ("ONE-SHOT GUARD", SELF_ART))

    def _seed_ck():
        ck = json.load(open(f"{ROOT}/{CK}"))
        ck["notes"] += CK_R4H_NOTE
        open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
            json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    _drill("b", _seed_ck, ("ONE-SHOT GUARD",))

    def _seed_mf():
        mf = json.load(open(f"{ROOT}/{MF}"))
        mf["notes"] += MF_R4H_NOTE
        open(f"{ROOT}/{MF}", "w", encoding="utf-8").write(
            json.dumps(mf, ensure_ascii=False, indent=2) + "\n")
    _drill("c", _seed_mf, ("ONE-SHOT GUARD",))
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R4H "
          "checkpoint paragraph / pre-present R4H manifest paragraph -> "
          "ONE-SHOT GUARD refusals; every drill left the plane byte-unchanged")


# -------------------------------- self-test ----------------------------------

def run_self_test():
    T = ANCHOR
    assert len(FIDS) == 31 and len(set(FIDS)) == 31
    assert FIDS == tuple(sorted(FIDS, key=lambda x: int(x.split("-")[1], 16))), \
        "the members must be in address order"
    assert set(SEG_FIDS) <= set(FIDS) and len(SEG_FIDS) == 5
    assert {x[0] for x in VR_ROWS_SPEC} == {f"VAL-P07-{n}" for n in range(170, 184)}
    # MOD-040 v9 builder on synthetic rows (positive + negatives)
    _syn = {"module_id": "MOD-040",
            "mappings": [{"function_id": f"X{i}", "source_position": "W1",
                          "r_state": "R06", "evidence": ["e"], "notes": "n"}
                         for i in range(174)],
            "summary": "MOD-040 波1-5。" + "前段。" + SUMMARY_R4G_TAIL}
    _plain_r4g_left = 19  # +5 segment notes = the 24 R4G-marked W6 notes
    _fidx = {fid: i for i, fid in enumerate(FIDS)}
    for fid in FIDS:
        if fid in SEG_FIDS:
            _note = "锚注记（" + R4G_MARK + " 更正面）。" + OLD_SEG
        elif _plain_r4g_left > 0:
            _note = "更正（" + R4G_MARK + "）：声明面已按二进制修正"
            _plain_r4g_left -= 1
        else:
            _note = "短注记：asm 坐标面未变"
        _syn["mappings"][_fidx[fid]] = {"function_id": fid, "source_position": "W6",
                                        "r_state": "R06", "evidence": ["e"], "notes": _note}
    _out = json.loads(build_mod040_v9(json.dumps(_syn, ensure_ascii=False)))
    assert len(_out["mappings"]) == 174
    assert _out["summary"].endswith(SUMMARY_R4H)
    _n11 = sum(1 for m in _out["mappings"] if R4H_MARK in m["notes"])
    assert _n11 == 5, _n11
    assert not any(mark in "".join(m["notes"] for m in _out["mappings"])
                   for mark in OFFEND_MARKS)
    _bad = json.loads(json.dumps(_syn))
    _j_nt = next(i for i, m in enumerate(_bad["mappings"]) if m["function_id"] not in SEG_FIDS)
    _bad["mappings"][_j_nt]["notes"] = ("锚注记。" + OLD_SEG)
    try:
        build_mod040_v9(json.dumps(_bad, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the over-marked (6-segment) set accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_syn))
    _j_t = next(i for i, m in enumerate(_bad["mappings"]) if m["function_id"] == SEG_FIDS[0])
    _bad["mappings"][_j_t]["notes"] = "锚注记。段缺失"
    try:
        build_mod040_v9(json.dumps(_bad, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the under-marked (4-segment) set accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_syn))
    _j_nt = next(i for i, m in enumerate(_bad["mappings"]) if m["function_id"] not in SEG_FIDS)
    _bad["mappings"][_j_nt]["notes"] = "更正：" + OFFEND_MARKS[0]
    try:
        build_mod040_v9(json.dumps(_bad, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the stray offending claim accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_syn))
    _bad["summary"] = "无整改段，不以 R4G 尾收束"
    try:
        build_mod040_v9(json.dumps(_bad, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the unmarked summary accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_syn))
    _bad["summary"] += SUMMARY_R4H
    try:
        build_mod040_v9(json.dumps(_bad, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the spent summary accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_syn))
    _bad["mappings"] = _bad["mappings"][:173]
    try:
        build_mod040_v9(json.dumps(_bad, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the short mapping list accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    # FP builder on synthetic rows (positive + spent + drifted negatives)
    _fp = [["h"] * 15]
    for fid in FIDS:
        _fp.append([fid, "F01_DISCOVERED", "R06_IMPLEMENTED", "", "", "", "", "",
                    "", "", PREV_SESSION, "2026-12-15T12:00:00Z", "",
                    "ART-X" + FP_NOTE_R4G, ""])
    _fp2 = build_fp(_fp, T)
    assert sum(1 for x in _fp2[1:] if x[10] == SESSION) == 31
    assert all(x[13].endswith(FP_NOTE_R4H) for x in _fp2[1:])
    try:
        build_fp(_fp2, T)
        sys.exit("SELF-TEST FAIL: the spent FP build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _fp_bad = [r[:] for r in _fp]
    _fp_bad[1][10] = "S-OLD"
    try:
        build_fp(_fp_bad, T)
        sys.exit("SELF-TEST FAIL: the drifted FP session accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # BT builder on synthetic rows (positive + spent negative)
    _bt = [["h"] * 16, [BATCH, "MOD-040", "n", "s", "f", "31", "c", "d",
                        "8", "8", "COMPLETED", PREV_SESSION, "i", "o", "a",
                        "notes" + BT_R4G_NOTE]]
    _bt2 = build_bt(_bt)
    assert _bt2[1][15].endswith(BT_R4H_NOTE)
    try:
        build_bt(_bt2)
        sys.exit("SELF-TEST FAIL: the spent BT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ck builder on synthetic rows (positive + drifted/flipped negatives)
    _ck = {"notes": "前文" + CK_R4G_PREFIX,
           "last_session_id": PREV_SESSION, "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": "P07-B50",
           "current_module_id": "MOD-040", "last_completed_task_id": "P07-B50",
           "last_checkpoint_time": PREV_ANCHOR,
           "next_session_plan": R4G_CK_NEXT_PLAN, "open_issue_ids": ["ISSUE-P06-050"]}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), T)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["current_batch_id"] == "P07-B50"   # the remediation HOLD
    assert _ck2["last_completed_task_id"] == "P07-B50"
    assert _ck2["next_session_plan"] == R4H_CK_NEXT_PLAN
    assert CK_R4H_PREFIX in _ck2["notes"] and _ck2["notes"].startswith("前文")
    _bad = json.loads(json.dumps(_ck))
    _bad["next_session_plan"] = "drifted"
    try:
        build_ck(_bad, T)
        sys.exit("SELF-TEST FAIL: the drifted ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_ck))
    _bad["current_batch_id"] = "P07-B51"
    try:
        build_ck(_bad, T)
        sys.exit("SELF-TEST FAIL: the moved-batch ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # mf builder on synthetic rows (positive + spent negative)
    _mf = {"status": MF_STATUS_OK, "notes": "lead" + MF_R4G_PREFIX,
           "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), T)
    assert _mf2["status"] == MF_STATUS_OK
    assert _mf2["notes"].endswith(MF_R4H_NOTE)
    try:
        build_mf(_mf2, T)
        sys.exit("SELF-TEST FAIL: the duplicate R4H paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # sh builder on synthetic rows
    _sh2 = build_sh([["h"] * 14, [PREV_SESSION] + ["y"] * 13], T)
    assert len(_sh2) == 3 and _sh2[2][0] == SESSION and _sh2[2][4] == BATCH \
        and _sh2[2][8] == "0" and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, T)
        sys.exit("SELF-TEST FAIL: the duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # vr builder on synthetic rows
    _vr = [["h"] * 16,
           ["VAL-P06-002"] + ["x"] * 13
           + [PREV_ANCHOR, "tail" + SNAP166_FOLLOW],
           [VR_TAIL_PREV] + ["x"] * 15]
    _vr2 = build_vr(_vr, T)
    assert _vr2[1][14] == T and _vr2[1][15].endswith(SNAP167_FOLLOW)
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
    print("SELF-TEST PASS: the R4H face — the MOD-040 v9 builder pins the five "
          "segment-carrying W6 notes (old segment once each, offending claims "
          "only there), amends them to the R4H shape and appends the summary "
          "paragraph, refusing over/under-marked, stray-claim, spent-summary, "
          "short-list states; the FP/BT/ck/mf/sh/vr builders pass the synthetic "
          "positives and refuse spent/drifted states (the ck builder HOLDS "
          "batch/completed at P07-B50); the deliverable sweep passes on the "
          "live bytes (RouterGroup return type restored, single-field router + "
          "routeRecords + AsExt, the four new test groups, the frozen-test "
          "consumption-point asserts); CK/MF/BT/PT/VR/IT/SH/FP/MT/REG live "
          "byte-round-trips; the MOD-040.json serialization caliber pinned; "
          "sec.12 boundary positives/negatives")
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
    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    run_production(T)


if __name__ == "__main__":
    main()
