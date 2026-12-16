#!/usr/bin/env python3
"""P07-B50 MOD-040 波6 整改4登记轮（R4J，import p07_register_common）。

外审 Any 部分注册一致性问题闭合（S-20261216-002，对 f09e1e4 判定）：
  gin.Any 0xba1020 调用展开为 anyMethods 同序逐方法 Handle 0xba0840 +
  逐方法 record——gin v1.10.0 routergroup.go Any 即该循环（行为等价：
  panic 点、gin 树状态、分发全同）。POST 冲突导致 Any 部分注册时
  RouteTable 精确反映 gin 已注册前缀（GET 在案、冲突及后续不在案）；
  首方法冲突零注册。新增 TestAnyPartialRegistrationConsistency
  （两形态，记录身份探针+真分发）。R4I 的「Any 半注册态不可观测」口径
  经本轮解决（5 条增补槽段注记 R4J 形状替换，零残留）。

门禁终字节复跑全绿（go1.21.5 gofmt/build/plain 0.020s/race 1.060s/vet/
五组 -v/harness m040w5 stub 零改动 middleware vet rc=0+plain ok 5.602s）；
三翻转最终字节全抓红 + sha256 逐字节还原（router.go 还原 aa0f6af6）。

登记（事务，import p07_register_common）：
  - ART-P07-0312 v4→v5（router.go）/0313 v4→v5（router_test.go）/
    0294 v10→v11（MOD-040.json：5 条增补槽段注记 R4J 形状+summary 整改4段
    ——补丁在本事务内落盘）；
  - FP 31 行整改4 mark + ART-P02-002 v88→v89；BT P07-B50 整改4注记；
  - SH +S-20261216-002（functions=0，整改轮批保持）；CK notes/plan
    （current_batch_id/last_completed_task_id 保持 P07-B50）；MF 尾注
    （status 不动）；VR +VAL-P07-197..206（十行实录）；
  - ART-P07-0319 本脚本自注册；快照 036 v168→v169（4210 行）。

零触碰：0307-0311/0314-0318 面、0226 v7/0237 v5 冻结面、IT/EVREG/PT/MT、
FP 其余行、AGENTS.md、original/、历史脚本、冻结面其余字节。
ISSUE-P07-010 保持 OPEN。

轮前裸验证器 drift=恰 {0312,0313}（盘面先行两文件；0294 的 MOD-040 补丁
在本事务内落盘，轮前不漂——R4H/R4I 先例）。

--test-refusal 严禁与 verify/self-test 并发。rc 直判不走管道。

Usage: p07_dirrect_r4j_register.py <ANCHOR_ISO8601Z> [--root DIR]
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

SCRIPT_REL = "automation/scripts/p07_dirrect_r4j_register.py"
SELF_ART = "ART-P07-0319"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
SESSION = "S-20261216-002"
ANCHOR = "2026-12-16T14:00:00Z"
PREV_SESSION = "S-20261216-001"
PREV_ANCHOR = "2026-12-16T10:00:00Z"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

ROUTER_GO = "reconstruction/go-lego/gin-core/router.go"
ROUTER_TEST = "reconstruction/go-lego/gin-core/router_test.go"
MOD040 = "analysis/reconstruction/source_mapping/MOD-040.json"
FROZEN_TEST = "reconstruction/app/internal/router/middleware/middleware_handlers_test.go"
W12_TEST = "reconstruction/app/internal/router/middleware/middleware_w12_test.go"
ASM_SAMPLE = "analysis/disassembly/samples/w6_router_asm.jsonl"

# 主会话独立复跑后的终字节前置断言（实施交付面+主会话补强后终字节）
SHA_ROUTER_GO = "aa0f6af614c56bbf0ba198b2df84189a905234eed4ca842dc017f3054aa3c5f4"
SHA_ROUTER_TEST = "6c287e7fd1cfbac5a18537e57165f2fc8d01faf966a07b763006ab6cf08f0e03"
SHA_FROZEN_TEST = "7aaa1ae539632b43c02ac7440723e1956091937f7f1a7bcedb2798aa2163fc0b"
SHA_W12_TEST = "5cf824b1d1363c6ed74a14456ee16eede538aef7fe0df57a2027a79aed4aa084"

REG_ROWS_PRE = 4209
REG_TAIL_PREV = "ART-P07-0318"
FINAL_ROWS = 4210          # +0319 self
SH_ROWS_PRE = 210
SH_ROWS_FINAL = 211
VR_ROWS_PRE = 211
VR_TAIL_PREV = "VAL-P07-196"
BT_ROWS_PRE = 50
IT_ROWS = 114
PT_ROWS = 126
EVREG_ROWS = 788
FP_R06 = 883

CK_R4H_PREFIX = "MOD-040 wave6 复审整改2（S-20261215-011）："
CK_R4G_PREFIX = "MOD-040 wave6 remediation (S-20261215-010):"
CK_R4F_PREFIX = "MOD-040 wave6 delivery (S-20261215-009):"
CK_R4E_PREFIX = "MOD-040 wave5 remediation-2 (S-20261215-008):"
MF_R4H_PREFIX = "Wave6 re-review remediation-2 (S-20261215-011, R4H)"
MF_R4G_PREFIX = "MOD-040 wave6 remediation (S-20261215-010, batch P07-B50):"
MF_R4F_PREFIX = "MOD-040 wave6 delivery (S-20261215-009, batch P07-B50):"

R4H_CK_NEXT_PLAN = ("①W6 整改2（S-20261215-011）外审复审回传——复审范围=受影响接口"
                    "（Mux/RouterGroup/RouterGroupExt/AsExt）、router 结构布局、路由注册相关函数"
                    "（外审明示不重审全部 31 函数）；②W7 gin-core New 构造器族（0xd0fa60+闭包/"
                    "tracerProvider/StdContext 前段）开批；③ISSUE-P07-010 处置跟进；④OPEN issues 维持")

R4I_CK_NEXT_PLAN = ("①W6 整改3（S-20261216-001）外审复审回传——复审范围=外审定点三项"
                    "（签名测试/record 时序/生命周期验证）；②W7 gin-core New 构造器族（0xd0fa60+闭包/"
                    "tracerProvider/StdContext 前段）开批；③ISSUE-P07-010 处置跟进；④OPEN issues 维持")

CK_R4I_PREFIX = "MOD-040 wave6 整改3（S-20261216-001）："
CK_R4I_NOTE = (" MOD-040 wave6 整改3（S-20261216-001）：外审定点三项闭合——(1) TestMuxGroupReturnSignatureFace"
 " 增精确签名双向编译钉（(*mux)(nil) 与 Mux((*mux)(nil)) 两个匿名接口钉；接口声明或实现返回型漂移"
 " RouterGroupExt 即编译失败）；(2) record 时序更正：七动词+Any 改为 gin 注册成功返回后写入（重复注册"
 " panic 恢复后 RouteTable 保持首次成功注册原状——记录身份行为探针钉扎；Any 部分失败形态 gin 半注册态"
 " 按「仅成功完成的注册调用」口径披露）；(3) 三新增测试组（失败注册不污染/生命周期 finalizer 回收+误删"
 "+释放/并发 sync.Map+mu）；六翻转终字节全抓红+sha256 逐字节还原；门禁终字节复跑全绿（gofmt/build/"
 "plain 0.013s/race 1.047s/vet/四组 -v/harness 5.569s）；登记（R4I 脚本 ART-P07-0318）：0312/0313 v4"
 "+0294 v10（5 条增补槽段注记 R4I 增补+summary 整改3段）+FP 31 行 mark（P02-002 v88）+BT+SH+CK+MF"
 "+VR VAL-P07-184..196+快照 036 v168（bump-before-snapshot）；零-touch 面逐项核清（0226 v7/0237 v5 "
 "冻结面 reg==disk 不动）；ISSUE-P07-010 OPEN 未动")

CK_R4J_PREFIX = "MOD-040 wave6 整改4（S-20261216-002）："
CK_R4J_NOTE = (" MOD-040 wave6 整改4（S-20261216-002）：外审 Any 部分注册一致性问题闭合——gin.Any "
 "0xba1020 调用展开为 anyMethods 同序逐方法 Handle+record（受控偏差，gin v1.10.0 Any 即该循环，"
 "行为等价：panic 点/gin 树状态/分发全同）；POST 冲突导致 Any 部分注册时 RouteTable 精确记录已注册"
 "前缀（GET 在案、冲突及后续不在案），首方法冲突零注册；TestAnyPartialRegistrationConsistency 两形态"
 "（身份探针+真分发）；三翻转终字节全抓红+sha256 逐字节还原；门禁终字节复跑全绿（gofmt/build/plain "
 "0.020s/race 1.060s/vet/五组 -v/harness 5.602s）；登记（R4J 脚本 ART-P07-0319）：0312/0313 v5"
 "+0294 v11（5 条增补槽段注记 R4J 形状+summary 整改4段）+FP 31 行 mark（P02-002 v89）+BT+SH+CK+MF"
 "+VR VAL-P07-197..206+快照 036 v169（bump-before-snapshot）；零-touch 面逐项核清；ISSUE-P07-010 OPEN 未动")

R4J_CK_NEXT_PLAN = ("①W6 整改4（S-20261216-002）外审复审回传——复审范围=Any 部分注册一致性与测试覆盖；"
                    "②W7 gin-core New 构造器族（0xd0fa60+闭包/tracerProvider/StdContext 前段）开批；"
                    "③ISSUE-P07-010 处置跟进；④OPEN issues 维持")

MF_R4I_PREFIX = "Wave6 remediation-3 (S-20261216-001, R4I)"
MF_R4I_NOTE = (" Wave6 remediation-3 (S-20261216-001, R4I) closed the three review items: exact-signature "
 "compile pins both ways on Mux.Group (interface declaration and (*mux) implementation; any drift to "
 "RouterGroupExt fails compilation); record timing corrected to write only after the gin registration "
 "returns (seven verbs + Any - a failed duplicate registration leaves RouteTable untouched, pinned by a "
 "recorded-handler identity probe; the partial-Any gin half-registration state is disclosed as the "
 "completed-call caliber); three new test groups (failed-registration isolation / finalizer lifecycle "
 "reclaim-no-misdelete-release / concurrent sync.Map+mu consistency); six anti-false-green flips all "
 "caught on the final bytes with sha-verified restores; all gates green on final bytes; batch HOLDS.")

MF_R4J_PREFIX = "Wave6 remediation-4 (S-20261216-002, R4J)"
MF_R4J_NOTE = (" Wave6 remediation-4 (S-20261216-002, R4J) closed the Any partial-registration "
 "inconsistency: the gin.Any 0xba1020 call is expanded to the anyMethods-order per-method Handle+record "
 "loop (controlled deviation - gin v1.10.0 Any is exactly that loop, so behavior is identical: same "
 "panic point, same tree state, same dispatch; the R4I half-registration disclosure caliber is "
 "resolved); after a POST-conflict partial failure RouteTable now reflects exactly the gin-registered "
 "prefix (the registered GET is recorded, the conflicting and later methods are not); new "
 "TestAnyPartialRegistrationConsistency covers the partial case and the first-method-conflict "
 "zero-registration case with recorded-handler identity probes and real dispatch; three "
 "anti-false-green flips all caught on the final bytes with sha-verified restores; all gates green on "
 "final bytes; batch HOLDS.")

BUMP_SUFFIX_0312 = ("；v5（S-20261216-002 波6整改4）：Any 部分注册一致性——gin.Any "
                 "0xba1020 调用展开为 anyMethods 同序逐方法 Handle+record（行为等价；部分失败时 "
                 "RouteTable 与 gin 树逐方法一致）")

BUMP_SUFFIX_0313 = ("；v5（S-20261216-002 波6整改4）：TestAnyPartialRegistrationConsistency"
                 "（POST 冲突部分注册+首方法冲突零注册，身份探针+真分发）")

BUMP_SUFFIX_0294 = ("；v11（S-20261216-002 波6整改4）：5 条增补槽段注记 R4J 形状（Any 部分失败"
                 "逐方法一致；R4I 半注册披露撤销）+summary 整改4段")

FP_NOTE_R4H = ("；【S-20261215-011 波6整改2】Mux.Group 返回型恢复 RouterGroup（0xf0ab21 精确）；"
               "router 单字段恢复、routes 移辅助存储 routeRecords（SetFinalizer 生命周期）；扩展槽经 "
               "AsExt 适配+冻结测试消费点断言（0226 v7/0237 v5；ART-P07-0312/0313 v3）")
FP_NOTE_R4I = ("；【S-20261216-001 波6整改3】record 时序更正（gin 注册成功后写入——失败注册不污染 "
               "RouteTable）+Mux.Group 返回型精确签名双向编译钉+辅助记录生命周期/误删/并发直接测试"
               "（ART-P07-0312/0313 v4）")
FP_NOTE_R4J = ("；【S-20261216-002 波6整改4】Any 部分注册一致性：gin.Any 调用展开为逐方法 "
               "Handle+record（行为等价）——冲突部分失败时 RouteTable 与 gin 树逐方法一致+部分注册"
               "测试组（ART-P07-0312/0313 v5）")

BT_R4H_NOTE = ("；P07-B50 复审整改2（S-20261215-011，R4H）：复审 HOLD 三项闭合——Mux.Group 返回型恢复 "
              "RouterGroup（0xf0ab21 精确，受控偏差撤销）；router 单字段恢复、routes 移辅助存储 "
              "routeRecords（SetFinalizer 生命周期+并发锁）；嵌套扩展经 AsExt 适配、冻结测试消费点断言"
              "（0226 v7/0237 v5）；四新增测试组+六翻转终字节全抓红；批 HOLDS（整改轮不开新批，B49 先例）")
BT_R4I_NOTE = ("；P07-B50 整改3（S-20261216-001，R4I）：外审定点三项闭合——record 时序更正为 gin 注册"
              "成功返回后写入（失败注册不触记录，RouteTable 保持原状；Any 部分失败形态口径如实披露）；"
              "Mux.Group 精确签名双向编译钉（接口/实现两向，返回 RouterGroupExt 即编译失败）；辅助记录"
              "生命周期/误删/并发直接测试组；六翻转终字节全抓红（含记录身份探针与 -race 面）；门禁终字节"
              "复跑全绿；批 HOLDS")
BT_R4J_NOTE = ("；P07-B50 整改4（S-20261216-002，R4J）：外审 Any 部分注册一致性问题闭合——gin.Any "
              "0xba1020 调用展开为 anyMethods 同序逐方法 Handle+record（gin v1.10.0 Any 即该循环，"
              "行为等价）；POST 冲突部分失败时 RouteTable 与 gin 树逐方法一致；部分注册测试组"
              "（两形态+身份探针+真分发）；三翻转终字节全抓红（record 前移/单次 gin.Any 回退/方法序"
              "交换）；门禁终字节复跑全绿；批 HOLDS")

VR_ENV = "linux/python3 -I / go1.21.5；真仓直跑实测"
VR_ROWS_SPEC = (
    ("VAL-P07-197", "STATIC_CONSISTENCY", SELF_ART,
     "gofmt -l reconstruction/go-lego/gin-core（R4J 终字节）",
     "rc=0；空输出", "rc=0；空输出（主会话独立复跑实录）", ""),
    ("VAL-P07-198", "STATIC_CONSISTENCY", SELF_ART,
     "go build ./...（go-lego 模块 go1.21.5，R4J 终字节）",
     "rc=0", "rc=0；go1.21.5 go-lego build 实录", ""),
    ("VAL-P07-199", "UNIT_TEST", SELF_ART,
     "gin-core 包 plain 真实测试（R4J 终字节）",
     "rc=0；ok", "rc=0；plain ok 0.020s 实录", "ok"),
    ("VAL-P07-200", "UNIT_TEST", SELF_ART,
     "gin-core 包 -race -count=1 真实测试（R4J 终字节）",
     "rc=0；ok", "rc=0；-race -count=1 ok 1.060s 实录", "ok"),
    ("VAL-P07-201", "STATIC_CONSISTENCY", SELF_ART,
     "scoped go vet ./gin-core（R4J 终字节）",
     "rc=0；无发现", "rc=0；vet rc=0 实录", ""),
    ("VAL-P07-202", "UNIT_TEST", SELF_ART,
     "五受影响测试组 -v 真跑（R4J 终字节）",
     "rc=0；五组全 PASS", "TestMuxGroupReturnSignatureFace/TestRouteTableSurvivesFailedRegistration/"
     "TestAnyPartialRegistrationConsistency/TestRouteRecordsFinalizerLifecycle/"
     "TestRouteRecordsConcurrentConsistency -v 全 PASS 实录", "PASS"),
    ("VAL-P07-203", "UNIT_TEST", SELF_ART,
     "harness（m040w5）stub 零改动冻结测试面（middleware vet 编译+plain 真跑）",
     "vet rc=0 + plain ok", "vet rc=0 + middleware plain ok 5.602s 实录；冻结 RouteTable 链 6/"
     "Handlers 5 断言照常执行", "ok"),
    ("VAL-P07-204", "UNIT_TEST", SELF_ART,
     "翻转① Any record 前移循环内（R4J 终字节）",
     "身份探针 FAIL + sha 还原", "TestAnyPartialRegistrationConsistency FAIL 实录（recorded "
     "POST /part/x handler ran as \"any\", want first）+router.go 还原 aa0f6af6 一致", "caught"),
    ("VAL-P07-205", "UNIT_TEST", SELF_ART,
     "翻转② Any 回退单次 gin.Any+循环后记录（外审缺陷形态，R4J 终字节）",
     "部分注册组 FAIL + sha 还原", "TestAnyPartialRegistrationConsistency FAIL 实录"
     "（RouteTable keys = 1, want 2）+router.go 还原 aa0f6af6 一致", "caught"),
    ("VAL-P07-206", "UNIT_TEST", SELF_ART,
     "翻转③ anyMethods 顺序交换 GET↔POST（R4J 终字节）",
     "部分注册组 FAIL + sha 还原", "TestAnyPartialRegistrationConsistency FAIL 实录"
     "（RouteTable keys = 1, want 2）+router.go 还原 aa0f6af6 一致", "caught"),
)


SELF_DESC = ("P07-B50 MOD-040 波6 整改4登记脚本（R4J，import p07_register_common）："
    "①外审 Any 部分注册一致性问题闭合登记：router.go/router_test.go v4→v5（gin.Any 调用展开为 "
    "anyMethods 同序逐方法 Handle+record，行为等价；部分注册测试组）+MOD-040.json v10→v11（5 条"
    "增补槽段注记 R4J 形状+summary 整改4段，补丁在本事务内落盘）；②登记：FP 31 行整改4 mark+"
    "P02-002 v88→v89+BT P07-B50 整改4注记+SH +S-20261216-002（functions=0，批保持）+CK notes/plan"
    "（batch/completed 保持 P07-B50）+MF 尾注+VR +VAL-P07-197..206+ART-P07-0319 自注册+快照 036 "
    "v168→v169（4210 行，snapshot_gate 全字段校验，bump 前置于快照）；③零触碰：0307-0311/0314-0318/"
    "0226 v7/0237 v5/IT/EVREG/PT/MT/FP 其余行/AGENTS.md/original/历史脚本/冻结面其余字节；④核验面："
    "轮前裸验证器 drift 集=恰 {0312,0313}（盘面先行两文件；0294 补丁在事务内故轮前不漂）+公共模块 "
    "--self-test+本脚本 --self-test 合成正负对照+写盘后顺序终门（公共 self-test→r4j self-test→"
    "r4j verify→裸验证器 4210 行→gofmt→go build→go test plain+race→scoped vet，严禁并发，rc/输出"
    "不符即 FATAL 回滚）+§12 扫描零命中；⑤三翻转终字节实录在案（VR 204..206 行）；harness（m040w5）"
    "stub 零改动验证实录（VR 203 行）；深度开关语义见 AGENTS §12.1；事务=一次性守卫+严格前置状态断言"
    "+BaseException 字节回滚+零触碰断言；自带 --self-test/--verify/--test-refusal")

SNAP167_DESC = ("VAL-P06-002 验证记录（v167：P07-B50 MOD-040 波6 复审整改2（S-20261215-011）="
  "ART-P07-0312/0313 v3+ART-P07-0226 v7（消费点 AsExt 适配）+ART-P07-0237 v5（消费点 AsExt 适配）+"
  "ART-P07-0294 v9（5 条 W6 注记 R4H 形状同型修正+summary 整改2段）+FP 31 行整改2 mark "
  "ART-P02-002 v87+BT P07-B50 整改2注记+SH S-20261215-011+CK notes/plan+VR 新增 VAL-P07-170..183+"
  "ART-P07-0317 r4h 自注册+反假绿六翻转+stub AsExt 翻转终字节全抓红）后最终文件集重生成，"
  "行数=4208=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；"
  "语义沿革见 035 v3 描述与 ISSUE-P06-014）")

SNAP168_DESC = ("VAL-P06-002 验证记录（v168：P07-B50 MOD-040 波6 整改3（S-20261216-001）="
  "ART-P07-0312/0313 v4+ART-P07-0294 v10（5 条增补槽段注记 R4I 增补+summary 整改3段）+"
  "FP 31 行整改3 mark ART-P02-002 v88+BT P07-B50 整改3注记+SH S-20261216-001+CK notes/plan+"
  "VR 新增 VAL-P07-184..196+ART-P07-0318 r4i 自注册+反假绿六翻转终字节全抓红）后最终文件集"
  "重生成，行数=4209=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；"
  "语义沿革见 035 v3 描述与 ISSUE-P06-014）")

SNAP168_FOLLOW = "；executed_at 跟随 v168 快照（P07-B50 波6整改3轮）"
SNAP169_FOLLOW = "；executed_at 跟随 v169 快照（P07-B50 波6整改4轮）"
SNAP169_DESC = ("VAL-P06-002 验证记录（v169：P07-B50 MOD-040 波6 整改4（S-20261216-002）="
  "ART-P07-0312/0313 v5+ART-P07-0294 v11（5 条增补槽段注记 R4J 形状+summary 整改4段）+"
  "FP 31 行整改4 mark ART-P02-002 v89+BT P07-B50 整改4注记+SH S-20261216-002+CK notes/plan+"
  "VR 新增 VAL-P07-197..206+ART-P07-0319 r4j 自注册+反假绿三翻转终字节全抓红）后最终文件集"
  "重生成，行数=4210=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；"
  "语义沿革见 035 v3 描述与 ISSUE-P06-014）")
SNAP167_FOLLOW = "；executed_at 跟随 v167 快照（P07-B50 波6整改2轮）"

# ---- the 31 W6 members (fid, name) ----
MEMBERS = []
_m = json.load(open(f"{ROOT}/{MOD040}", encoding="utf-8"))
for x in sorted([y for y in _m["mappings"] if y.get("source_position") == "W6"],
                key=lambda z: int(z["function_id"].split("-")[1], 16)):
    sym = x["symbol"].split("gin-core.")[1]
    MEMBERS.append((x["function_id"], sym))
FIDS = tuple(m[0] for m in MEMBERS)

# --------------------------- MOD-040.json v10 builder -------------------------

SEG_FIDS = ("FUNC-0xd0e6c0", "FUNC-0xd0e920", "FUNC-0xd0e480",
            "FUNC-0xd0e200", "FUNC-0xd0f7c0")
R4H_SEG = ("【增补槽披露（d46765d 先例：冻结测试面契约、二进制无独立函数、itab 0x1b05ff8 "
 "方法集仍为九槽）——S-20261215-011 整改2后形状】Mux.Group 声明返回型恢复 RouterGroup"
 "（签名串 0xf0ab21 精确一致，S-20261215-010 受控偏差撤销）；RouterGroupExt 独立扩展接口不变"
 "（内嵌九方法 RouterGroup）承载 Handlers()/RouteTable() 两增补槽；router 结构恢复 ELF desc "
 "0xfc19a0 单字段 8B face、routes 承载移辅助存储 routeRecords（sync.Map 键=*gin.RouterGroup "
 "1:1+SetFinalizer 生命周期+内层 mu）；扩展能力传递经 AsExt 适配器（RouterGroup→RouterGroupExt，"
 "不改原始签名）；冻结测试消费点 middleware_handlers_test.go:122-139/middleware_w12_test.go"
 ":51-61 经 gin_core.AsExt 显式断言（0226 v7/0237 v5）。")
R4I_TAIL = ("R4I 增补：record 时序=gin 注册成功返回后写入（重复注册等失败路径不触记录，"
 "RouteTable 保持原状；Any 部分失败形态 gin 半注册态按「仅成功完成的注册调用」口径披露）；"
 "Mux.Group/实现返回型经精确签名双向编译钉锁定；辅助记录生命周期/误删/并发经直接测试组钉扎。")
R4I_SEG = R4H_SEG.replace("——S-20261215-011 整改2后形状】",
                          "——S-20261216-001 整改3后形状】") + R4I_TAIL
SUPERSEDED = "Any 部分失败形态 gin 半注册态按「仅成功完成的注册调用」口径披露"
R4J_FIX = ("Any 部分失败经逐方法 record 与 gin 树逐方法一致（gin.Any 0xba1020 展开为 "
 "anyMethods 同序逐方法 Handle+record——gin v1.10.0 Any 即该循环，行为等价；S-20261216-002）")
R4J_SEG = R4I_SEG.replace("——S-20261216-001 整改3后形状】",
                          "——S-20261216-002 整改4后形状】").replace(SUPERSEDED, R4J_FIX)
R4I_MARK = "S-20261216-001"
R4J_MARK = "S-20261216-002"
R4H_MARK = "S-20261215-011"
SUMMARY_R4I = ("波6 整改3（S-20261216-001，外审定点三项闭合）：record 时序更正为 gin 注册成功返回后"
 "写入（七动词+Any；重复注册等失败路径不触记录，RouteTable 保持原状；Any 部分失败形态 gin 半注册态"
 "不可观测——记录面口径=仅成功完成的注册调用，如实披露）；TestMuxGroupReturnSignatureFace 增精确签名"
 "双向编译钉（接口声明/实现两向，返回 RouterGroupExt 即编译失败）；三新增测试组"
 "（TestRouteTableSurvivesFailedRegistration 记录身份行为探针/TestRouteRecordsFinalizerLifecycle "
 "回收+误删+释放/TestRouteRecordsConcurrentConsistency sync.Map+条目 mu 并发面）；六翻转终字节全抓红"
 "+sha256 逐字节还原；门禁终字节复跑全绿。")
SUMMARY_R4J = ("波6 整改4（S-20261216-002，外审 Any 部分注册一致性问题闭合）：gin.Any 0xba1020 "
 "调用展开为 anyMethods 同序逐方法 Handle+record（受控偏差：gin v1.10.0 routergroup.go Any 即该循环"
 "——行为等价，panic 点与 gin 树状态逐方法一致；R4I 的「Any 半注册态不可观测」口径经本轮解决）；"
 "POST 冲突导致 Any 部分注册时 RouteTable 精确反映 gin 已注册方法前缀（冲突方法及后续不记录）；"
 "TestAnyPartialRegistrationConsistency 覆盖 POST 冲突部分注册与首方法冲突零注册两形态（记录身份"
 "探针+真分发）；三翻转终字节全抓红+sha256 逐字节还原；门禁终字节复跑全绿。")


def build_mod040_v11(src):
    """MOD-040.json v11 builder: the five segment-carrying W6 notes are amended
    in place (R4I_SEG -> R4J_SEG, the superseded half-registration caliber
    replaced with the per-method-consistency statement); the summary gains the
    R4J paragraph; 174 mappings unchanged. In-transaction patch; every pre/post
    state asserted."""
    j = json.loads(src)
    if j.get("module_id") != "MOD-040":
        sys.exit(f"PATCHER REFUSAL: mod040 module_id {j.get('module_id')!r} drifted")
    ms = j.get("mappings")
    if not isinstance(ms, list) or len(ms) != 174:
        sys.exit(f"PATCHER REFUSAL: mod040 mappings {len(ms) if isinstance(ms, list) else '?'} != 174")
    byfid = {m.get("function_id"): m for m in ms}
    for fid in FIDS:
        m = byfid.get(fid)
        if m is None:
            sys.exit(f"PATCHER REFUSAL: {fid} W6 mapping missing")
        if m.get("source_position") != "W6" or m.get("r_state") not in ("R06", "R06_IMPLEMENTED"):
            sys.exit(f"PATCHER REFUSAL: {fid} not at the W6/R06 state")
    summ = j.get("summary") or ""
    if SUMMARY_R4J in summ:
        sys.exit("PATCHER REFUSAL: the summary already carries the R4J paragraph")
    if not summ.endswith(SUMMARY_R4I):
        sys.exit("PATCHER REFUSAL: the summary tail is not at the R4I state")
    all_notes = "".join((m.get("notes") or "") for m in ms)
    n_seg = all_notes.count(R4I_SEG)
    if n_seg != 5:
        sys.exit(f"PATCHER REFUSAL: the R4I augmentation segment occurs {n_seg} times, expect 5")
    n_sup = all_notes.count(SUPERSEDED)
    if n_sup != 5:
        sys.exit(f"PATCHER REFUSAL: the superseded caliber occurs {n_sup} times, expect 5")
    for fid in SEG_FIDS:
        note = byfid[fid].get("notes") or ""
        if note.count(R4I_SEG) != 1:
            sys.exit(f"PATCHER REFUSAL: {fid} segment occurrence != 1")
    for m in ms:
        if m.get("function_id") in SEG_FIDS:
            continue
        note = m.get("notes") or ""
        if R4I_SEG in note or SUPERSEDED in note:
            sys.exit(f"PATCHER REFUSAL: {m.get('function_id')} carries the segment "
                     "outside the segment set")
    patched = 0
    for fid in SEG_FIDS:
        m = byfid[fid]
        m["notes"] = m["notes"].replace(R4I_SEG, R4J_SEG, 1)
        patched += 1
    if patched != 5:
        sys.exit(f"PATCHER REFUSAL: patched {patched} != 5 notes")
    j["summary"] = summ + SUMMARY_R4J
    all_notes2 = "".join((m.get("notes") or "") for m in ms)
    if R4I_SEG in all_notes2:
        sys.exit("PATCHER REFUSAL: the R4I segment shape survives the patch")
    if SUPERSEDED in all_notes2:
        sys.exit("PATCHER REFUSAL: the superseded caliber survives the patch")
    if all_notes2.count(R4J_SEG) != 5:
        sys.exit("PATCHER REFUSAL: the R4J segment occurrence != 5")
    n_r4j = sum(1 for m in ms if R4J_MARK in (m.get("notes") or ""))
    if n_r4j != 5:
        sys.exit(f"PATCHER REFUSAL: {n_r4j} notes carry the R4J mark, expect exactly 5")
    if not (j.get("summary") or "").endswith(SUMMARY_R4J):
        sys.exit("PATCHER REFUSAL: the summary lacks the appended R4J paragraph")
    return json.dumps(j, ensure_ascii=False, indent=2)

# ------------------------------ FP builder ------------------------------------

def build_fp(fp_rows, T):
    """function_progress 31-row remediation-3 note (pure function): R06 state
    unchanged; last_session/last_updated set; the R4I note appended after the
    R4H note."""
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
        if not (r[13] or "").endswith(FP_NOTE_R4I):
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} lacks the R4H note tail")
        if FP_NOTE_R4J in r[13]:
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} already carries "
                     "the remediation-3 note")
        r[10] = SESSION
        r[11] = T
        r[13] = r[13] + FP_NOTE_R4J
    return out


def build_bt(bt_rows):
    return common.append_note(bt_rows, 0, 15, "P07-B50", BT_R4J_NOTE,
                              want_pre_tail=BT_R4I_NOTE, tag="bt-b50-r4j")


def build_ck(c, T):
    return common.checkpoint_update(
        c,
        {"last_session_id": SESSION,
         "last_checkpoint_time": T,
         "next_session_plan": R4J_CK_NEXT_PLAN,
        },
        want={"status": "P07_IN_PROGRESS",
              "current_phase": "P07_IN_PROGRESS",
              "current_module_id": "MOD-040",
              "current_batch_id": "P07-B50",
              "last_completed_task_id": "P07-B50",
              "last_session_id": PREV_SESSION,
              "last_checkpoint_time": PREV_ANCHOR,
              "next_session_plan": R4I_CK_NEXT_PLAN},
        notes_append=CK_R4J_NOTE,
        notes_spent_marker=CK_R4J_PREFIX,
        notes_guard_prefix=CK_R4I_PREFIX,
        tag="ck")


def build_mf(m, T):
    return common.manifest_update(m, MF_R4J_NOTE, MF_R4J_PREFIX, MF_R4I_PREFIX,
                                  status_expect=MF_STATUS_OK,
                                  binary_id_expect=BINARY_ID, tag="mf")


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-16", "P07-B50 MOD-040 波6 整改4轮：外审 Any 部分注册一致性问题闭合"
           "（f09e1e4 判定；批保持 P07-B50）", "P07", BATCH, ";".join(FIDS),
           SH_ROW_WORK.replace("{T}", T), SH_ROW_ARTS, "0", "0", "0",
           "tracking/session/session_checkpoint.json", R4J_CK_NEXT_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return common.append_row(sh_rows, row, want_tail_id=PREV_SESSION, tag="sh")


SH_ROW_WORK = ("p07_dirrect_r4j_register.py 生产（ART-P07-0319 自注册，快照 v169@4210 行 0 drift，"
              "锚点 {T}，bump 前置于快照）；①外审 Any 部分注册一致性问题闭合：gin.Any 0xba1020 "
              "调用展开为 anyMethods 同序逐方法 Handle+record（gin v1.10.0 Any 即该循环，行为等价："
              "panic 点/gin 树状态/分发全同）；POST 冲突导致 Any 部分注册时 RouteTable 精确记录已注册"
              "前缀（GET 在案、冲突及后续不在案），首方法冲突零注册；TestAnyPartialRegistrationConsistency "
              "两形态（身份探针+真分发）；②三翻转终字节全抓红（Any record 前移→身份探针红；回退单次 "
              "gin.Any+循环后记录→部分注册组红 keys=1 want 2；anyMethods 顺序交换→同一红）sha 逐位还原"
              "（router.go aa0f6af6/router_test.go 6c287e7f）；③门禁终字节复跑：go1.21.5 go-lego build "
              "rc=0+gin-core plain ok 0.020s+-race ok 1.060s+gofmt 零输出+scoped vet clean+五组 -v 全 "
              "PASS+harness（m040w5）stub 零改动 middleware vet rc=0+plain ok 5.602s（冻结断言照常执行）"
              "+§12 零命中；④登记：0312/0313 v5+0294 v11（5 条增补槽段注记 R4J 形状+summary 整改4段，"
              "纯 asm 短注与 R4G 更正注不动）+FP 31 行 mark+P02-002 v89+BT P07-B50 整改4注记+SH 本行"
              "+CK notes/plan+MF 尾注+VR +VAL-P07-197..206+0319 自注册+快照 036 v169；⑤零触碰："
              "0307-0311/0314-0318/0226 v7/0237 v5/IT/EVREG/PT/MT/FP 其余行/AGENTS.md/original/历史脚本/"
              "冻结面其余字节；⑥--test-refusal 顺序执行严禁并发")
SH_ROW_ARTS = ("ART-P07-0319（本脚本 REGISTRATION_SCRIPT）；ART-P07-0312 v5（router.go Any 部分注册"
              "一致性 R4J）；ART-P07-0313 v5（router_test.go TestAnyPartialRegistrationConsistency）；"
              "ART-P07-0294 v11（MOD-040.json 增补槽段注记 R4J 形状+summary 整改4段）；ART-P02-002 v89"
              "（FP 字节重钉）；ART-P06-036 v169（快照重生成）；BT P07-B50 整改4注记；validation_results "
              "VAL-P07-197..206 十行")
SH_ROW_NOTES = ("整改轮不开新批（current_batch_id 保持 P07-B50，B49/R4G/R4H/R4I 整改先例）；冻结面 "
               "0226 v7/0237 v5 零触碰（本轮无冻结面改动）；锚点 {T}；36/036 v169")


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i2 = common.find_row(out, 0, "VAL-P06-002", "VAL-P06-002")
    r2 = out[i2]
    if SNAP169_FOLLOW in r2[15]:
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v169 marker already present")
    if not r2[15].endswith(SNAP168_FOLLOW):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 not at the v168 tail")
    r2[14] = T
    r2[15] = r2[15] + SNAP169_FOLLOW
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
    """Three in-place bumps (0312/0313/0294) + the FP re-pin + the self row.
    Bump order: deliverables BEFORE the snapshot regeneration. FP bytes are
    read from disk (already written inside the transaction)."""
    out = [r[:] for r in ar0]
    out = common.bump_in_place_row(out, "ART-P07-0312", ROUTER_GO, T,
                                   blobs[ROUTER_GO], BUMP_SUFFIX_0312, "4",
                                   SESSION, tag="bump-0312")
    out = common.bump_in_place_row(out, "ART-P07-0313", ROUTER_TEST, T,
                                   blobs[ROUTER_TEST], BUMP_SUFFIX_0313, "4",
                                   SESSION, tag="bump-0313")
    out = common.bump_in_place_row(out, "ART-P07-0294", MOD040, T, blobs[MOD040],
                                   BUMP_SUFFIX_0294, "10", SESSION, tag="bump-0294")
    idx = [i for i, rr in enumerate(out[1:], 1) if rr and rr[0] == FP_ROW_ART]
    if len(idx) != 1:
        sys.exit(f"FATAL: {FP_ROW_ART} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[10] != "88":
        sys.exit(f"PRE-WRITE REFUSAL: {FP_ROW_ART} version {r[10]!r} != 88")
    r[8] = str(os.path.getsize(f"{ROOT}/{FP}"))
    r[9] = common.sha256(f"{ROOT}/{FP}")
    r[10] = "89"
    r[11] = T
    r[12] = SESSION
    out = common.append_registry_row(out, common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P07-0318"), tag="reg-0319")
    return out


# ------------------------- delivered-plane checks ------------------------------

def deliverable_findings(post=False):
    """The remediation-3 mechanical sweep: the exact-signature pins, the
    record-after-registration ordering in all seven verbs + Any, the three new
    test groups, plus the retained R4G/R4H faces."""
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
    # R4I-2: record only after the gin registration returns (seven verbs + Any)
    for verb in ("GET", "POST", "DELETE", "PATCH", "PUT", "OPTIONS", "HEAD"):
        hdr = f"func (r *router) {verb}(relativePath string, handlers ...HandlerFunc) {{"
        if hdr not in s:
            out.append(f"impl: {verb} registration face missing")
            continue
        blk2 = s.split(hdr)[1].split("\n}")[0]
        h = blk2.find(f'.Handle("{verb}"')
        rec = blk2.find(f'.record("{verb}"')
        if h < 0 or rec < 0 or not (h < rec):
            out.append(f"impl: {verb} must record only after the gin registration returns")
    if "func (r *router) Any(relativePath string, handlers ...HandlerFunc) {" not in s:
        out.append("impl: Any registration face missing")
    else:
        abl = s.split("func (r *router) Any(relativePath string, handlers ...HandlerFunc) {")[1].split("\n}")[0]
        if "r.group.Any(" in abl:
            out.append("impl: the single gin.Any call regression survived")
        amh = abl.find("r.group.Handle(m, relativePath, wrapped...)")
        amr = abl.find("r.record(m, relativePath, handlers)")
        if amh < 0 or amr < 0 or not (amh < amr):
            out.append("impl: Any must Handle-then-record per method")
    # R4I-1: exact-signature compile pins in the test face
    if "} = (*mux)(nil)" not in t or "} = Mux((*mux)(nil))" not in t:
        out.append("test: the exact-signature compile pins are missing")
    # R4I-2/3: identity probe + lifecycle/concurrency test faces
    if "want first (failed duplicate must not overwrite)" not in t:
        out.append("test: the recorded-handler identity probe is missing")
    if "waitForRecordRemoval" not in t or "runtime.KeepAlive(rb)" not in t:
        out.append("test: the lifecycle test face is missing")
    if "TestRouteRecordsConcurrentConsistency" not in t:
        out.append("test: the concurrency test face is missing")
    # retained R4G/R4H test groups
    for g in ("TestRouterStructLayoutFace", "TestMuxGroupReturnSignatureFace",
              "TestNestedGroupExtAdapterFace", "TestRouteTableRecordIsolation",
              "TestRouteTableSurvivesFailedRegistration",
              "TestAnyPartialRegistrationConsistency",
              "TestRouteRecordsFinalizerLifecycle",
              "TestWrapHandlersPerElementLifecycleCounts",
              "TestVerbRegistrationPerElementWrapCounts"):
        if g not in t:
            out.append(f"test: test group {g} missing")
    if "TestAntiFalseGreenFlipRecords" in t or "w6FlipRecordsExist" in t:
        out.append("test: the vacuous constant guard survived")
    if t.count("func Test") < 18:
        out.append("test: fewer than 17 test groups")
    # frozen test consumption points (0226 v7 / 0237 v5, zero-touch this round)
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
                 f"R4J anchor {ANCHOR}")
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
    if CK_R4J_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R4I paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R4J_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R4I paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-15:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    _spec_ids = {x[0] for x in VR_ROWS_SPEC}
    if any(r and r[0] in _spec_ids for r in _vr0[1:]):
        hits.append("validation_results: VAL-P07-197..206 rows already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP169_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v169 marker already present")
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
    if BT_R4J_NOTE in "".join(r[15] for r in _bt0g[1:] if r and r[0] == BATCH):
        hits.append("batch_tasks: P07-B50 already carries the remediation-4 note")
    for aid, want_v in (("ART-P07-0312", "5"), ("ART-P07-0313", "5"),
                        ("ART-P07-0294", "11"), (FP_ROW_ART, "89"),
                        (SNAP_ROW, "169")):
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
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R4H state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R4I base")
    if _ck0.get("next_session_plan") != R4I_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if CK_R4J_PREFIX in _ck0.get("notes", "") \
            or CK_R4I_PREFIX not in _ck0.get("notes", "") \
            or CK_R4H_PREFIX not in _ck0.get("notes", "") \
            or CK_R4G_PREFIX not in _ck0.get("notes", "") \
            or CK_R4F_PREFIX not in _ck0.get("notes", "") \
            or CK_R4E_PREFIX not in _ck0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if MF_R4J_PREFIX in _mf0.get("notes", "") \
            or MF_R4I_PREFIX not in _mf0.get("notes", "") \
            or MF_R4H_PREFIX not in _mf0.get("notes", "") \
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
            ("ART-P07-0316", "automation/scripts/p07_dirrect_r4g_register.py", "1"),
            ("ART-P07-0317", "automation/scripts/p07_dirrect_r4h_register.py", "1"),
            ("ART-P07-0318", "automation/scripts/p07_dirrect_r4i_register.py", "1"),
            ("ART-P07-0226", FROZEN_TEST, "7"),
            ("ART-P07-0237", W12_TEST, "5")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    # the two out-of-band faces: rows at pre-round versions, DISK bytes are the
    # main-session-verified terminal bytes -> drift
    for aid, rel, want_v, want_sha in (
            ("ART-P07-0312", ROUTER_GO, "4", SHA_ROUTER_GO),
            ("ART-P07-0313", ROUTER_TEST, "4", SHA_ROUTER_TEST)):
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
    # MOD-040: the v10 patch lands INSIDE this transaction -> the row pins the
    # current disk bytes (no pre-round drift)
    r = byid.get("ART-P07-0294")
    b = open(f"{ROOT}/{MOD040}", "rb").read()
    if r is None or r[10] != "10" or r[6] != MOD040 \
            or r[9] != hashlib.sha256(b).hexdigest() \
            or r[8] != str(len(b)):
        sys.exit("PRECONDITION REFUSAL: ART-P07-0294 not at the v10 reg==disk state")
    _rfp = byid.get(FP_ROW_ART)
    if _rfp is None or _rfp[10] != "88" \
            or _rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or _rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"PRECONDITION REFUSAL: {FP_ROW_ART} not at the v88 pin")
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != "168" \
            or not (_r036[13] or "").endswith(SNAP168_DESC):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v168 pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] or _r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(SNAP168_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v168 tail state")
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
    # the pre-round bare validator: drift = exactly the two out-of-band faces
    # (0294 excluded: the MOD-040 v10 patch lands inside this transaction)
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
    want_drift = {"ART-P07-0312", "ART-P07-0313"}
    got_drift = {d.get("artifact_id") for d in (_vres.get("drift") or [])}
    if got_drift != want_drift or _vres.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: pre-R4I bare validator drift "
                 f"{sorted(got_drift)!r} != the out-of-band faces "
                 f"{sorted(want_drift)!r} / missing {_vres.get('missing')!r}")
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/go-lego/gin-core"],
                       capture_output=True, text=True)
    if r.returncode != 0 or r.stdout.strip():
        sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean: {r.stdout.strip()[:200]}")

    # ---- dry-run ----
    m40_new = build_mod040_v11(open(f"{ROOT}/{MOD040}", encoding="utf-8").read())
    new_fp = build_fp(_fp0, T)
    new_bt = build_bt(_bt0g)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)
    blobs = {MOD040: m40_new,
             ROUTER_GO: open(f"{ROOT}/{ROUTER_GO}", encoding="utf-8").read(),
             ROUTER_TEST: open(f"{ROOT}/{ROUTER_TEST}", encoding="utf-8").read()}
    new_ar = build_registry(ar0, T, blobs)
    final_rows = len(new_ar) - 1
    if final_rows != FINAL_ROWS:
        sys.exit(f"DRY-RUN FAIL: final rows {final_rows} != {FINAL_ROWS}")
    common.scan_new_files("production", [os.path.abspath(__file__),
                                         f"{ROOT}/{ROUTER_GO}",
                                         f"{ROOT}/{ROUTER_TEST}",
                                         f"{ROOT}/{MOD040}"],
                          extra_exclude=(BINARY_ID.split(":")[1],))
    common.scan_new_record_texts(
        CK_R4J_NOTE, MF_R4J_NOTE, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES.replace("{T}", T), SH_ROW_ARTS, R4J_CK_NEXT_PLAN,
        SNAP169_FOLLOW, SNAP169_DESC, SELF_DESC, BT_R4J_NOTE,
        BUMP_SUFFIX_0312, BUMP_SUFFIX_0313, BUMP_SUFFIX_0294, FP_NOTE_R4J,
        BT_R4H_NOTE, R4J_SEG, SUMMARY_R4J,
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
             "automation/scripts/p07_dirrect_r4h_register.py",
             "automation/scripts/p07_dirrect_r4i_register.py",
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
        assert r36[10] == "168", r36[10]
        r36[8] = str(os.path.getsize(f"{ROOT}/{SNAP}"))
        r36[9] = common.sha256(f"{ROOT}/{SNAP}")
        r36[10] = "169"
        r36[11] = T
        r36[12] = SESSION
        r36[13] = r36[13] + SNAP169_DESC
        r36[14] = "VERIFIED"
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")

        # ---- 盘面重算 ----
        _arf = common.read_csv(f"{ROOT}/{REG}")
        _b = {x[0]: x for x in _arf[1:]}
        for aid, rel in ((SELF_ART, SCRIPT_REL), ("ART-P07-0312", ROUTER_GO),
                         ("ART-P07-0313", ROUTER_TEST),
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
                         ("ART-P07-0316", "automation/scripts/p07_dirrect_r4g_register.py"),
                         ("ART-P07-0317", "automation/scripts/p07_dirrect_r4h_register.py"),
                         ("ART-P07-0318", "automation/scripts/p07_dirrect_r4i_register.py"),
                         ("ART-P07-0226", FROZEN_TEST),
                         ("ART-P07-0237", W12_TEST)):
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
             FROZEN_TEST, W12_TEST,
             "automation/scripts/p07_dirrect_r4e_register.py",
             "automation/scripts/p07_dirrect_r4f_register.py",
             "automation/scripts/p07_dirrect_r4g_register.py",
             "automation/scripts/p07_dirrect_r4h_register.py",
             "automation/scripts/p07_dirrect_r4i_register.py",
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
                or b50_now[15] != b50_pre[15] + BT_R4J_NOTE:
            sys.exit("FATAL: ZERO-TOUCH violated: batch_tasks P07-B50 moved "
                     "beyond the remediation-3 note")
        if not common.snapshot_prefix(states, f"{ROOT}/{SH}"):
            sys.exit("FATAL: ZERO-TOUCH violated: session_history pre-round rows modified")
        _vr_now = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr_now) != len(_vr0) + len(VR_ROWS_SPEC):
            sys.exit("FATAL: validation_results row count drifted")
        _i_v2e = common.find_row(_vr0, 0, "VAL-P06-002", "zt-vr")
        for _j, (_a, _b2) in enumerate(zip(_vr0, _vr_now)):
            if _j == _i_v2e:
                if _b2[:14] != _a[:14] or _b2[14] != T \
                        or _b2[15] != _a[15] + SNAP169_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v168 follow coupling")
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
                        or b2[13] != a[13] + FP_NOTE_R4J:
                    sys.exit("FATAL: ZERO-TOUCH violated: function_progress W6 "
                             f"row {a[0]} moved beyond the remediation-3 note")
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
                (os.path.abspath(__file__), ("--verify",), "R4J VERIFY PASS")):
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
                     f"VAL-P07-197); rolling back all files\n{r.stdout.strip()[:200]}")
        b = subprocess.run(["go", "build", "./..."], capture_output=True, text=True,
                           cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600)
        if b.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (go build rc={b.returncode}, "
                     f"VR row VAL-P07-198); rolling back all files\n"
                     f"{(b.stdout + b.stderr)[-800:]}")
        for extra in ([], ["-race", "-count=1"]):
            t = subprocess.run(["go", "test"] + extra + ["./gin-core/"],
                               capture_output=True, text=True,
                               cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600)
            if t.returncode != 0 or "ok  " not in t.stdout:
                sys.exit(f"FATAL: terminal gate failed (go test {' '.join(extra)} "
                         f"rc={t.returncode}, VR row VAL-P07-199/200); rolling "
                         f"back all files\n{(t.stdout + t.stderr)[-800:]}")
        v = subprocess.run(["go", "vet", "./gin-core"], capture_output=True, text=True,
                           cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600)
        if v.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (go vet rc={v.returncode}, "
                     f"VR row VAL-P07-201); rolling back all files\n"
                     f"{(v.stdout + v.stderr)[-800:]}")
    except BaseException:
        common.rollback(states)
        raise

    print("OK P07-B50 wave6 remediation-4 written with anchor " + T)
    print("  the Any partial-registration inconsistency closed: gin.Any expanded "
          "to the anyMethods-order per-method Handle+record loop (behaviorally "
          "identical per gin v1.10.0), RouteTable tracks exactly the "
          "gin-registered prefix on partial failure, the new two-case test "
          "group pins it; three flips caught on the final bytes; REG "
          "4209->4210, 0312/0313 v5, 0294 v11, FP 31 rows + ART-P02-002 v89, "
          "BT note, SH S-20261216-002, CK/MF synced, VR VAL-P07-197..206, "
          "snapshot 036 v169 (4210 rows PASS 0 drift, bump-before-snapshot); "
          "zero-touch holds; terminal gate ran sequentially INSIDE the envelope")

# --------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the R4I terminal state "
                 f"(rows={len(ar) - 1}, tail={(ar[-1][0] if ar and ar[-1] else None)!r})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    if self_row is None or self_row[10] != "1" or self_row[12] != SESSION \
            or self_row[6] != SCRIPT_REL \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} reg==disk state")
    for aid, rel, want_v, suffix in (
            ("ART-P07-0312", ROUTER_GO, "5", BUMP_SUFFIX_0312),
            ("ART-P07-0313", ROUTER_TEST, "5", BUMP_SUFFIX_0313),
            ("ART-P07-0294", MOD040, "11", BUMP_SUFFIX_0294)):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[12] != SESSION or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {SESSION} "
                     "reg==disk state")
        if not (r[13] or "").endswith(suffix):
            sys.exit(f"VERIFY FAIL: {aid} lacks the remediation-3 suffix")
    for aid, rel, want_v in (("ART-P07-0307", "reconstruction/go-lego/gin-core/context.go", "1"),
                             ("ART-P07-0308", "reconstruction/go-lego/gin-core/context_impl.go", "2"),
                             ("ART-P07-0309", "reconstruction/go-lego/gin-core/context_test.go", "2"),
                             ("ART-P07-0310", "reconstruction/go-lego/pkg/logger/logger_test.go", "1"),
                             ("ART-P07-0311", "automation/scripts/p07_dirrect_r4e_register.py", "1"),
                             ("ART-P07-0314", ASM_SAMPLE, "1"),
                             ("ART-P07-0315", "automation/scripts/p07_dirrect_r4f_register.py", "1"),
                             ("ART-P07-0316", "automation/scripts/p07_dirrect_r4g_register.py", "1"),
                             ("ART-P07-0317", "automation/scripts/p07_dirrect_r4h_register.py", "1"),
                             ("ART-P07-0318", "automation/scripts/p07_dirrect_r4i_register.py", "1"),
                             ("ART-P07-0226", FROZEN_TEST, "7"),
                             ("ART-P07-0237", W12_TEST, "5")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk state (zero-touch)")
    rfp = byid.get(FP_ROW_ART)
    if rfp is None or rfp[10] != "89" or rfp[12] != SESSION \
            or rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v89 pin")
    f = deliverable_findings()
    if f:
        sys.exit("VERIFY FAIL: deliverable findings:\n" + "\n".join(f"  {x}" for x in f[:20]))
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != "169" or not r36[13].endswith(SNAP169_DESC):
        sys.exit("VERIFY FAIL: 036 not at v169")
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
    if ck.get("next_session_plan") != R4J_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("current_batch_id") != BATCH \
            or ck.get("last_completed_task_id") != BATCH \
            or ck.get("current_module_id") != "MOD-040":
        sys.exit("VERIFY FAIL: checkpoint batch/completed/module pointers must "
                 f"HOLD at {BATCH}/MOD-040 (the remediation-round hold)")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    if CK_R4J_PREFIX not in ck.get("notes", "") \
            or CK_R4I_PREFIX not in ck.get("notes", "") \
            or CK_R4H_PREFIX not in ck.get("notes", "") \
            or CK_R4G_PREFIX not in ck.get("notes", "") \
            or CK_R4F_PREFIX not in ck.get("notes", "") \
            or CK_R4E_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    s12 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s12) != 1 or s12[0][4] != BATCH or s12[0][3] != "P07" \
            or s12[0][8] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_OK or MF_R4J_PREFIX not in mf.get("notes", "") \
            or MF_R4I_PREFIX not in mf.get("notes", "") \
            or MF_R4H_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/R4I paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP169_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v168 follow state")
    _spec = [x[0] for x in VR_ROWS_SPEC]
    _v7 = [x for x in vr[1:] if x and x[0] in set(_spec)]
    if [x[0] for x in _v7] != _spec \
            or any(x[10] != "PASS" or x[14] != r36[11] for x in _v7):
        sys.exit("VERIFY FAIL: the VAL-P07-197..206 rows missing/not-PASS/drifted")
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
    if not bt[-1][15].endswith(BT_R4J_NOTE):
        sys.exit("VERIFY FAIL: batch_tasks B50 row lacks the remediation-3 note")
    fp = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(fp, 15, "function_progress(verify)")
    n06 = sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED")
    if n06 != FP_R06:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != {FP_R06}")
    _fidx = {x[0]: x for x in fp[1:]}
    for m in MEMBERS:
        r = _fidx.get(m[0])
        if r is None or r[2] != "R06_IMPLEMENTED" or r[10] != SESSION \
                or not r[13].endswith(FP_NOTE_R4J):
            sys.exit(f"VERIFY FAIL: function_progress {m[0]} not at the "
                     "remediation-3 W6 state")
    mt = common.read_csv(f"{ROOT}/{MT}")
    common.assert_cols(mt, 14, "module_tasks(verify)")
    _mtd = {x[0]: x for x in mt[1:]}
    if _mtd.get("MOD-040", [""] * 14)[9] != "IN_PROGRESS":
        sys.exit("VERIFY FAIL: module_tasks MOD-040 status drifted")
    m40 = json.load(open(f"{ROOT}/{MOD040}", encoding="utf-8"))
    _all_notes = "".join((m.get("notes") or "") for m in m40.get("mappings", []))
    if len(m40.get("mappings", [])) != 174 \
            or R4I_SEG in _all_notes \
            or SUPERSEDED in _all_notes \
            or _all_notes.count(R4J_SEG) != 5 \
            or sum(1 for m in m40["mappings"] if R4J_MARK in (m.get("notes") or "")) != 5 \
            or not (m40.get("summary") or "").endswith(SUMMARY_R4J):
        sys.exit("VERIFY FAIL: MOD-040.json not at the v11 amended state")
    scan_files = [os.path.abspath(__file__), f"{ROOT}/{ROUTER_GO}",
                  f"{ROOT}/{ROUTER_TEST}", f"{ROOT}/{MOD040}"]
    common.scan_new_files("VERIFY", scan_files,
                          extra_exclude=(BINARY_ID.split(":")[1],))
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
    print("R4J VERIFY PASS: the Any partial-registration inconsistency closed "
          "— gin.Any expanded to the anyMethods-order per-method Handle+record "
          "loop (behaviorally identical per gin v1.10.0), RouteTable tracks "
          "exactly the gin-registered prefix on partial failure, the two-case "
          "test group pins it; three flips caught on the final bytes; REG 4210 "
          "rows tail ART-P07-0319, 0312/0313 v5, 0294 v11, FP 31 rows + "
          "ART-P02-002 v89, BT/SH/CK/MF synced, VR VAL-P07-197..206, snapshot "
          "036 v169 (4210 rows PASS 0 drift); zero-touch holds; "
          "bump-before-snapshot")

# ------------------------------ test-refusal ---------------------------------

def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R4I records; every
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
        ck["notes"] += CK_R4J_NOTE
        open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
            json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    _drill("b", _seed_ck, ("ONE-SHOT GUARD",))

    def _seed_mf():
        mf = json.load(open(f"{ROOT}/{MF}"))
        mf["notes"] += MF_R4J_NOTE
        open(f"{ROOT}/{MF}", "w", encoding="utf-8").write(
            json.dumps(mf, ensure_ascii=False, indent=2) + "\n")
    _drill("c", _seed_mf, ("ONE-SHOT GUARD",))
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R4J "
          "checkpoint paragraph / pre-present R4J manifest paragraph -> "
          "ONE-SHOT GUARD refusals; every drill left the plane byte-unchanged")


# -------------------------------- self-test ----------------------------------

def run_self_test():
    T = ANCHOR
    assert len(FIDS) == 31 and len(set(FIDS)) == 31
    assert FIDS == tuple(sorted(FIDS, key=lambda x: int(x.split("-")[1], 16))), \
        "the members must be in address order"
    assert set(SEG_FIDS) <= set(FIDS) and len(SEG_FIDS) == 5
    assert {x[0] for x in VR_ROWS_SPEC} == {f"VAL-P07-{n}" for n in range(197, 207)}
    # MOD-040 v10 builder on synthetic rows (positive + negatives)
    _syn = {"module_id": "MOD-040",
            "mappings": [{"function_id": f"X{i}", "source_position": "W1",
                          "r_state": "R06", "evidence": ["e"], "notes": "n"}
                         for i in range(174)],
            "summary": "MOD-040 波1-5。前段。" + SUMMARY_R4I}
    _fidx = {fid: i for i, fid in enumerate(FIDS)}
    for fid in FIDS:
        if fid in SEG_FIDS:
            _note = "锚注记（" + R4H_MARK + " 更正面）。" + R4I_SEG
        else:
            _note = "短注记：asm 坐标面未变"
        _syn["mappings"][_fidx[fid]] = {"function_id": fid, "source_position": "W6",
                                        "r_state": "R06", "evidence": ["e"], "notes": _note}
    _out = json.loads(build_mod040_v11(json.dumps(_syn, ensure_ascii=False)))
    assert len(_out["mappings"]) == 174
    assert _out["summary"].endswith(SUMMARY_R4J)
    _n12 = sum(1 for m in _out["mappings"] if R4J_MARK in m["notes"])
    assert _n12 == 5, _n12
    _alln = "".join(m["notes"] for m in _out["mappings"])
    assert R4I_SEG not in _alln and SUPERSEDED not in _alln and _alln.count(R4J_SEG) == 5
    _bad = json.loads(json.dumps(_syn))
    _j_nt = next(i for i, m in enumerate(_bad["mappings"]) if m["function_id"] not in SEG_FIDS)
    _bad["mappings"][_j_nt]["notes"] = ("锚注记。" + R4I_SEG)
    try:
        build_mod040_v11(json.dumps(_bad, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the over-marked (6-segment) set accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_syn))
    _j_t = next(i for i, m in enumerate(_bad["mappings"]) if m["function_id"] == SEG_FIDS[0])
    _bad["mappings"][_j_t]["notes"] = "锚注记。段缺失"
    try:
        build_mod040_v11(json.dumps(_bad, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the under-marked (4-segment) set accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_syn))
    _j_nt = next(i for i, m in enumerate(_bad["mappings"]) if m["function_id"] not in SEG_FIDS)
    _bad["mappings"][_j_nt]["notes"] = "更正：" + R4I_SEG
    try:
        build_mod040_v11(json.dumps(_bad, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the stray R4I tail accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_syn))
    _bad["summary"] = "无整改段，不以 R4I 尾收束"
    try:
        build_mod040_v11(json.dumps(_bad, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the unmarked summary accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_syn))
    _bad["summary"] += SUMMARY_R4J
    try:
        build_mod040_v11(json.dumps(_bad, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the spent summary accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_syn))
    _bad["mappings"] = _bad["mappings"][:173]
    try:
        build_mod040_v11(json.dumps(_bad, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the short mapping list accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    # FP builder on synthetic rows (positive + spent + drifted negatives)
    _fp = [["h"] * 15]
    for fid in FIDS:
        _fp.append([fid, "F01_DISCOVERED", "R06_IMPLEMENTED", "", "", "", "", "",
                    "", "", PREV_SESSION, "2026-12-15T16:00:00Z", "",
                    "ART-X" + FP_NOTE_R4I, ""])
    _fp2 = build_fp(_fp, T)
    assert sum(1 for x in _fp2[1:] if x[10] == SESSION) == 31
    assert all(x[13].endswith(FP_NOTE_R4J) for x in _fp2[1:])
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
                        "notes" + BT_R4I_NOTE]]
    _bt2 = build_bt(_bt)
    assert _bt2[1][15].endswith(BT_R4J_NOTE)
    try:
        build_bt(_bt2)
        sys.exit("SELF-TEST FAIL: the spent BT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ck builder on synthetic rows (positive + drifted/flipped negatives)
    _ck = {"notes": "前文" + CK_R4I_PREFIX,
           "last_session_id": PREV_SESSION, "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": "P07-B50",
           "current_module_id": "MOD-040", "last_completed_task_id": "P07-B50",
           "last_checkpoint_time": PREV_ANCHOR,
           "next_session_plan": R4I_CK_NEXT_PLAN, "open_issue_ids": ["ISSUE-P06-050"]}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), T)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["current_batch_id"] == "P07-B50"   # the remediation HOLD
    assert _ck2["last_completed_task_id"] == "P07-B50"
    assert _ck2["next_session_plan"] == R4J_CK_NEXT_PLAN
    assert CK_R4I_PREFIX in _ck2["notes"] and _ck2["notes"].startswith("前文")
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
    _mf = {"status": MF_STATUS_OK, "notes": "lead" + MF_R4I_PREFIX,
           "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), T)
    assert _mf2["status"] == MF_STATUS_OK
    assert _mf2["notes"].endswith(MF_R4J_NOTE)
    try:
        build_mf(_mf2, T)
        sys.exit("SELF-TEST FAIL: the duplicate R4J paragraph accepted")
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
           + [PREV_ANCHOR, "tail" + SNAP168_FOLLOW],
           [VR_TAIL_PREV] + ["x"] * 15]
    _vr2 = build_vr(_vr, T)
    assert _vr2[1][14] == T and _vr2[1][15].endswith(SNAP169_FOLLOW)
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
    print("SELF-TEST PASS: the R4J face — the MOD-040 v11 builder pins the five "
          "segment-carrying W6 notes (R4I segment once each, the superseded "
          "half-registration caliber zero-residual) and re-shapes them to R4J "
          "(per-method Any consistency) appending the summary paragraph, "
          "refusing over/under-marked, stray-segment, spent-summary, "
          "short-list states; the FP/BT/ck/mf/sh/vr builders pass the "
          "synthetic positives and refuse spent/drifted states (the ck builder "
          "HOLDS batch/completed at P07-B50); the deliverable sweep passes on "
          "the live bytes (exact-signature pins, per-method Any expansion "
          "Handle-then-record, no single gin.Any call, the four new test "
          "groups incl. the partial-registration consistency group, the "
          "retained R4G/R4H faces, the frozen consumption points); CK/MF/BT/"
          "PT/VR/IT/SH/FP/MT/REG live byte-round-trips; the MOD-040.json "
          "serialization caliber pinned; sec.12 boundary positives/negatives")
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
