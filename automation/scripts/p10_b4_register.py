#!/usr/bin/env python3
"""P10-B4 阶段 3 第三批（A 类 moonshot 公网活凭据五方法出站请求行为动态验证与登记轮；
import p07_register_common + 直系前继 p10_b3_register（B3）在册常量；前继=B3，
前前继=B2，2 跳口径）。

业主 D1-D6 裁决（2026-12-20，读法一）延续；D2 轮换未完成前严禁真连 api.moonshot.cn
（护栏出网计数恒 0 断言全程+unshare 网络命名空间 OS 级兜底）；零生产面、IT 全表零触碰
（八 OPEN issue 状态不动）。
  A. A 类五方法出站请求行为经 P10 harness 缝② DefaultTransport 换入+Guard 重映射
     api.moonshot.cn 桩侧捕获逐处对断言（p10b4_test.go 5 测试，全包 28/28 PASS 双轮
     确定性；凭据头=§12 等长占位镜像 58B 字节级只验形态不验值；形态不符=0 零重建
     缺陷零整改）：
     ①UploadFile multipart 往返逐字节（purpose 恒 file-extract 死参 0xd3ca19/Base
     文件名剥离 0xd3ca2d/CopyBuffer 内容逐字节/boundary 60 位 hex randomBoundary）+
     Authorization 58B 镜像字节级（Add 0xd3cf29）+Content-Type=FormDataContentType
     （Set 0xd3d044）+响应 json.RawMessage 透传+非 200 10805 fundamental 52B 尾空格+
     Do err 10804 53B wrap+ReadAll err 10805 55B wrap；②ListFiles GET /v1/files
     （Query/Body 双空=URL 字面量直入 0xd3da8c+purpose 形参死值判 13f）+无 Content-Type
     头+镜像字节级+list JSON 整体透传+非 200 10808 fundamental 46B+Do err 10807 49B
     wrap+ReadAll err 10808 41B wrap；③RetrieveFile GET /v1/files/{fileId} 路径派生
     逐字节（concatstring2 0xd3e598）+fileId 含 ? 变体捕获 Path/RawQuery 分裂=原始
     拼接无 url.PathEscape（源注 P10 候选面关闭）+对象 JSON 透传+非 200 10811
     fundamental 54B+Do err 10809 57B wrap（NewRequest/Do 同码 0x2a39）+ReadAll err
     10811 49B wrap；④DeleteFile DELETE /v1/files/{fileId}（"DELETE" 6B 0x10f24e8）+
     Body/Content-Type 双空（nil body）+镜像字节级+删除确认 JSON 透传+非 200 10814
     fundamental 50B+Do err 10813 53B wrap（delete 族正确面 0x112c2ce；Do 错误日志
     label retrieve 族 copy-paste 0x112e8d1=日志副作用不在断言面）+ReadAll err 10814
     45B wrap；⑤RetrieveFileContent GET /v1/files/{fileId}/content（concatstring3
     0xd3fda5+"/content" 8B 尾段）+镜像字节级+非 JSON 文件流逐字节透传（RawMessage
     容器语义无 JSON 校验）+非 200 10817 fundamental 62B+Do err 10816 65B wrap+
     ReadAll err 双分支分驱（200→57B content 族 wrap/非 200→49B retrieve 族 wrap
     判 13e copy-paste 遗留如实复现）。
     五方法 Do 错误出口均一次直败（deadRT 计数=1）——裸 net/http new(http.Client) 零
     Transport 无 beego Retries(1) 重试语义，与 B2/B3 beego 双尝试形态对照披露。
  B. 摘录件 validation/run_logs/p10_b4_excerpts.md（ART-P10-0005 EVIDENCE）+EV-P10-003
     入册（797→798）：轮前独立验证批 p10b4_selfcheck.log（unshare 隔离 28/28 PASS
     双轮确定性，含 B4 新增 5 测试，护栏出网计数恒 0）+p10b4_cargo_*（双树 gofmt+
     13 仓库层包 -race+middleware 整包 -race 十轮+裸跑+sweep 35 ok）+p10b4_presnap
     67 文件零漂移对账；逐文件 sha256+字节长前置钉扎；信封内终门为 capture_output
     rc 断言（成功即丢弃，b62..b65/b2/b3 同口径）。
  C. ART-P10-0005（EVIDENCE）+ART-P10-0006（本脚本 REGISTRATION_SCRIPT）入
     artifact_registry.csv（4270→4272）。
  D. VR +VAL-P10-0005（本轮信封内终门，含 P10 harness 自检 28/28）+VAL-P10-0006
     （A 类覆盖面，BEHAVIOR_TEST）+VAL-P06-002 executed_at 跟随 v187。
  E. BT/PT +P10-B4（开批收口同轮；module=MOD-022）；SH +S-20261219-007
     （functions_completed=0）；CK/MF 指针到 P10-B4（status/current_phase 维持
     P10_IN_PROGRESS 无阶段开关）；快照 ART-P06-036 v186→v187（4272 行，
     bump-before-snapshot）。
  零生产面：reconstruction/、go.mod/go.sum 零触碰；IT 全表零触碰（116 行字节同一，
  八 OPEN issue 维持）；FP/MM/FM/MT/dep 平面零触碰；EVREG 仅 +EV-P10-003 单行追加。
  harness 面改动披露（仓外）：p10b4_test.go 新增（5 测试，sha256 见 EV 注记）+
  gen_keys.sh 扩面再生（13 占位镜像逐常量核长：B3 十二枚+openai moonshot
  Authorization 58B@:1120）+stubs.go 基座增补 RespBody 捕获（recWriter 旁路记录桩
  实际写出的响应体=五方法 RawMessage 整体透传断言面；日志追加密在 handler 返回后
  统一入列，请求侧字段语义不变）+README B4 批披露；生产副本钉扎（copy_manifest
  272 文件）零改动——p10harness 包不在 copy-pinning 契约内。

事务=一次性守卫+严格前置状态断言（含 zero-touch 面 reg==disk 全量前置对账+presnap
逐文件对账+IT 前置 OPEN 集钉扎）+BaseException 字节回滚+零触碰断言。终门（事务内
顺序）：common --self-test→本脚本 --self-test→--verify→裸验证器→双树 gofmt→13 仓库
层包 -race 全覆盖→middleware 整包 -race -count=1 十轮 0 race 0 FAIL→裸跑→app 全模块
sweep 无 skip 恰 35 ok 0 FAIL→P10 harness 自检（unshare，SELF-CHECK PASS）。dep 平面
零改动，无 p03 实跑。严禁与 verify/self-test 并发。

Usage: p10_b4_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify
"""
import hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common
from p06_txn import snapshot_gate
import p09_b9_register as b9
import p09_b10_register as b10
import p09_b11_register as b11
import p09_b12_register as b12
import p10_b1_register as b2reg
import p10_b3_register as b3reg

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])

BATCH = "P10-B4"
TASK = "P10-B4"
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
GO_MOD = "reconstruction/app/go.mod"
GO_SUM = "reconstruction/app/go.sum"

SCRIPT_REL = "automation/scripts/p10_b4_register.py"
SELF_ART = "ART-P10-0006"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
EXCERPT_DIR = "validation/run_logs"
EXCERPT = ("p10_b4_excerpts.md", "ART-P10-0005", "EV-P10-003")
EXCERPT_ART = EXCERPT[1]
EV_ID = EXCERPT[2]
SESSION = "S-20261219-007"
ANCHOR = "2026-12-20T00:00:00Z"
PREV_SESSION = b3reg.SESSION          # p10_b3_register / P10-B3
PREV_ANCHOR = b3reg.ANCHOR            # 2026-12-19T20:00:00Z
MF_STATUS = "P10_IN_PROGRESS"         # 无阶段开关：status 前后同态
BINARY_ID = b2reg.BINARY_ID
CK_B4_PREFIX = " P10-B4（S-20261219-007）："
MF_B4_PREFIX = " P10 stage-3 third batch (S-20261219-007, batch P10-B4):"
CK_B3_PREFIX = b3reg.CK_B3_PREFIX
CK_B2_PREFIX = b2reg.CK_B2_PREFIX
MF_B3_PREFIX = b3reg.MF_B3_PREFIX
MF_B2_PREFIX = b2reg.MF_B2_PREFIX

GOLEGO = b3reg.GOLEGO
APP = b3reg.APP
HARNESS_DIR = b3reg.HARNESS_DIR
P10H = f"{HARNESS_DIR}/p10_harness"
PRESNAP = f"{HARNESS_DIR}/p10b4_presnap/target_files.sha"

REG_ROWS_PRE = 4270
REG_TAIL_PREV = "ART-P10-0004"
FINAL_ROWS = 4272
SH_ROWS_PRE = 228
SH_ROWS_FINAL = 229
VR_ROWS_PRE = 297
VR_ROWS_FINAL = 299
BT_ROWS_PRE = 67
PT_ROWS_PRE = 140
IT_ROWS = 116
EVREG_ROWS_PRE = 797
EVREG_ROWS_FINAL = 798
FP_R06 = 975
FM_BUSINESS_TOTAL = 700
MM_ROWS = 40
MT_ROWS = 40
SNAP_ROWS_PRE = 4270
GO_SUM_LINES = 487
DEP_DIST = b9.DEP_DIST
DEP047_ID = "DEP-047"
EXPECTED_OPEN = b12.EXPECTED_OPEN   # 8 ids, unchanged this round (IT zero-touch)

P09_SHAPE_ALLOWLIST = b12.P09_SHAPE_ALLOWLIST

B3_ZT_FACES = (
    ("ART-P10-0003", "validation/run_logs/p10_b3_excerpts.md", "1"),
    ("ART-P10-0004", "automation/scripts/p10_b3_register.py", "1"),
)
ZT_CHAIN = b3reg.ZT_CHAIN + B3_ZT_FACES

# --------------------- 摘录源日志身份锚（sha256 + 字节长，前置钉扎） ------------

SRC = {
    "p10b4_selfcheck.log": ("fe29dcb04c846c3115f0235b8ec6c182e3885fe87ad52e03b350525a2d29391b", 27793),
    "p10b4_cargo_gofmt.log": ("b93e66a443517e3fa5ebef89e8ec067b5640abf28f5c2d959f115c16ffa9184d", 128),
    "p10b4_cargo_repo13.log": ("0249b34d976427502082c2cf0f2fced675476f457e91d726052339b6e9499e34", 2593),
    "p10b4_cargo_race.log": ("10928872be7665516117960cc8a6009f96f3e2a24cebd3baa3b8827e87edfe86", 791),
    "p10b4_cargo_bare.log": ("fab0fd157f2ef0ac6ccd3f65be300b8ac66e0ea51176941ca8865886a3f35094", 82),
    "p10b4_cargo_sweep.log": ("81634403477d04e49a72be6780fd198abcadc5f6080f98a2fe7d1af2bf4ca1c6", 3750),
    "p10b4_presnap/target_files.sha": ("0ebc0fb8a9da5505134160aa85a329de3ba956df37ceb69cc5e9d57a6389ecf9", 7393),
}

B4_TEST_SHA = "a4ed9926f1f499d902af1db232be06e98f75d55fd68daa05bb976e2780353226"

# ----------------------------- 本轮文本 ----------------------------------------

SNAP187_FOLLOW = "；executed_at 跟随 v187 快照（P10-B4 阶段 3 第三批 A 类动态验证登记轮）"
SNAP187_DESC = ("VAL-P06-002 验证记录（v187：P10-B4（S-20261219-007）=ART-P10-0005..0006 新行"
                "（p10_b4_excerpts.md 摘录件 EVIDENCE+本脚本自注册）+EV-P10-003 入 evidence_registry"
                "（797→798）+BT/PT +P10-B4+SH S-20261219-007+CK/MF 指针 P10-B3→P10-B4（status 维持 "
                "P10_IN_PROGRESS）+VR 新增 VAL-P10-0005..0006；零生产面、IT 全表零触碰、其余 issue 行/"
                "FP/MM/FM/MT 零触碰）后最终文件集重生成，行数=4272=提交树登记行数，与 036 登记严格"
                "同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014")

SELF_DESC = ("P10-B4 阶段 3 第三批登记脚本（S-20261219-007）：A 类 moonshot 公网活凭据五方法出站请求"
    "行为动态验证与登记轮（UploadFile/ListFiles/RetrieveFile/DeleteFile/RetrieveFileContent 逐处桩侧"
    "捕获对断言，凭据头=§12 等长占位镜像 58B 只验形态；D2 轮换未完成前严禁真连 api.moonshot.cn；"
    "IT 全表零触碰八 OPEN 维持；p10_b4_excerpts.md+EV-P10-003）；import p07_register_common；"
    "ONE-SHOT 守卫+self-test+fresh-copy 复演先行+生产落盘+bump-before-snapshot+--verify+裸验证器+"
    "信封内终门（含 P10 harness 自检 28/28）")

VR_VAL_0005 = dict(
    vid="VAL-P10-0005", vtype="UNIT_TEST", scope_type="ARTIFACT", scope_id="ART-P10-0006",
    tname="本轮信封内终门（run_production 实跑）",
    tenv="linux/python3 -I / go1.21.5；真仓直跑实测（事务内终门顺序跑）",
    expect="common/本脚本 self-test rc=0+--verify PASS+裸验证器 PASS+双树 gofmt 净+13 仓库层包 -race "
           "全覆盖 0 FAIL+middleware 整包 -race 十轮 0 race+裸跑+app 全模块 sweep 无 skip 恰 35 ok "
           "0 FAIL+P10 harness 自检 SELF-CHECK PASS（unshare 隔离，全包 28/28 含 B4 新增 5 测试）",
    actual="零生产面动态验证登记轮：A 类五方法请求构造面 harness 复现（E1 摘录）+IT 全表零触碰+摘录件 "
           "ART-P10-0005+EV-P10-003+快照 v187+指针 P10-B3→P10-B4；终门顺序全绿（QIHOO_IDC=prod 进程级，"
           "GOTOOLCHAIN=go1.21.5 注入）；轮前独立验证批 p10b4_selfcheck.log+p10b4_cargo_* 逐轮落盘"
           "（E1..E7）",
    ev="EV-P10-003", art="ART-P10-0006",
    notes="实测结果；真仓直跑",
)
VR_VAL_0006 = dict(
    vid="VAL-P10-0006", vtype="BEHAVIOR_TEST", scope_type="ARTIFACT", scope_id="ART-P10-0006",
    tname="A 类五方法请求构造覆盖面：出站形态桩侧捕获与 asm 语义逐项对断言",
    tenv="linux/go1.21.5；P10 harness（仓外）unshare 网络命名空间+出网护栏+桩替身+deadRT/errBodyRT "
         "进程内直败/直答传输",
    expect="UploadFile（multipart 往返逐字节+purpose 死参+Base 文件名+boundary 60 位 hex+Authorization "
           "58B 镜像字节级+RawMessage 透传+10805 fundamental 52B/10804 Do wrap/10805 ReadAll wrap）+"
           "ListFiles（GET /v1/files 双空+purpose 死值+无 Content-Type+镜像字节级+整体透传+10808 "
           "fundamental 46B/10807 Do wrap/10808 ReadAll wrap）+RetrieveFile（GET /v1/files/{fileId} "
           "路径派生+? 变体无 PathEscape 证明+镜像字节级+对象透传+10811 fundamental 54B/10809 Do wrap/"
           "10811 ReadAll wrap）+DeleteFile（DELETE+双空+镜像字节级+删除确认透传+10814 fundamental 50B/"
           "10813 Do wrap/10814 ReadAll wrap）+RetrieveFileContent（/content 尾段路径+镜像字节级+非 JSON "
           "文件流逐字节透传+10817 fundamental 62B/10816 Do wrap/ReadAll 双分支 57B content 族与 49B "
           "retrieve 族 wrap 判 13e）全部 PASS；五方法 Do 出口一次直败（裸客户端无重试）；出网计数恒 0",
    actual="5 个 P10-B4 测试全 PASS（全包 28/28 双轮确定性）；方法/路径派生/头集合/值形态/multipart 与"
           "空体形态/错误码与文案逐项与 asm 坐标一致；凭据头均为 §12 等长占位镜像（只验形态不验值）；"
           "全程零真实外呼零真实凭据（D2 轮换未完成前严禁真连 api.moonshot.cn 维持）",
    ev="EV-P10-003", art="ART-P10-0006",
    notes="实测结果；harness 仓外面（p10b4_test.go sha256 钉扎于 EV 注记）",
)

CK_B4_NOTE = (" P10-B4（S-20261219-007）：P10 阶段 3 第三批 A 类 moonshot 公网活凭据五方法出站请求行为"
    "动态验证与登记轮（方案 §4 顺序收尾；业主 D1-D6 裁决延续，D2 轮换未完成前严禁真连 api.moonshot.cn，"
    "护栏出网计数恒 0 断言全程；IT 全表零触碰，八 OPEN issue 状态不动）。①五方法出站请求经 P10 harness"
    "（仓外，生产副本 e60e3d4 钉扎）缝② DefaultTransport 换入+Guard 重映射 api.moonshot.cn 桩侧捕获逐处"
    "对断言（p10b4_test.go 5 测试，全包 28/28 PASS 双轮确定性；凭据头=§12 等长占位镜像 58B 字节级只验形态"
    "不验值）：UploadFile multipart 往返逐字节（purpose 恒 file-extract 死参 0xd3ca19/Base 文件名剥离 "
    "0xd3ca2d/CopyBuffer 内容逐字节/boundary 60 位 hex randomBoundary）+Authorization 58B 镜像字节级"
    "（Add 0xd3cf29）+Content-Type=FormDataContentType（Set 0xd3d044）+响应 RawMessage 透传+非 200 10805 "
    "fundamental 52B 尾空格+Do err 10804 53B wrap+ReadAll err 10805 55B wrap；ListFiles GET /v1/files"
    "（Query/Body 双空=URL 字面量直入 0xd3da8c+purpose 形参死值判 13f）+无 Content-Type 头+镜像字节级+"
    "list JSON 整体透传+非 200 10808 fundamental 46B+Do err 10807 49B wrap+ReadAll err 10808 41B wrap；"
    "RetrieveFile GET /v1/files/{fileId} 路径派生逐字节（concatstring2 0xd3e598）+fileId 含 ? 变体捕获 "
    "Path/RawQuery 分裂=原始拼接无 url.PathEscape（源注 P10 候选面关闭）+对象 JSON 透传+非 200 10811 "
    "fundamental 54B+Do err 10809 57B wrap（NewRequest/Do 同码 0x2a39）+ReadAll err 10811 49B wrap；"
    "DeleteFile DELETE /v1/files/{fileId}（\"DELETE\" 6B 0x10f24e8）+Body/Content-Type 双空（nil body）+"
    "镜像字节级+删除确认 JSON 透传+非 200 10814 fundamental 50B+Do err 10813 53B wrap（delete 族正确面 "
    "0x112c2ce；Do 错误日志 label retrieve 族 copy-paste 0x112e8d1=日志副作用不在断言面）+ReadAll err "
    "10814 45B wrap；RetrieveFileContent GET /v1/files/{fileId}/content（concatstring3 0xd3fda5+"
    "\"/content\" 8B 尾段）+镜像字节级+非 JSON 文件流逐字节透传（RawMessage 容器语义无 JSON 校验）+非 200 "
    "10817 fundamental 62B+Do err 10816 65B wrap+ReadAll err 双分支分驱（200→57B content 族 wrap/非 200→"
    "49B retrieve 族 wrap 判 13e copy-paste 遗留如实复现）。②五方法 Do 错误出口均一次直败（deadRT 计数"
    "=1）——裸 net/http new(http.Client) 零 Transport 无 beego Retries(1) 重试语义，与 B2/B3 beego 双尝试"
    "形态对照披露。③形态不符=0（无重建缺陷，零整改）。④证据：validation/run_logs/p10_b4_excerpts.md"
    "（ART-P10-0005，EV-P10-003）=p10b4_selfcheck.log（unshare 隔离 28/28 PASS 双轮确定性，护栏出网计数"
    "恒 0）+p10b4_cargo_*（双树 gofmt 0 行+13 仓库层包 -race 全覆盖+middleware 整包 -race 十轮 10 ok 0 "
    "race+裸跑 1 ok+app 全模块 sweep 无 skip 恰 35 ok 0 FAIL）+p10b4_presnap 67 文件零漂移对账（B3 轮 "
    "65 文件清单全数续用+B3 脚本+B3 摘录件两枚新冻结面）。⑤P10 阶段 2 harness（仓外）B4 扩展披露："
    "p10b4_test.go 新增（5 测试，sha256 " + B4_TEST_SHA[:16] + "…，EV 注记全钉）+gen_keys.sh 扩面再生"
    "（13 占位镜像逐常量核长：B3 十二枚+openai moonshot Authorization 58B@:1120）+stubs.go 基座增补 "
    "RespBody 捕获（recWriter 旁路记录桩实际写出的响应体=五方法 RawMessage 整体透传断言面；日志追加密在 "
    "handler 返回后统一入列，请求侧字段语义不变）+README B4 批披露；生产副本钉扎（copy_manifest 272 文件）"
    "零改动——p10harness 包不在 copy-pinning 契约内。⑥零生产面：reconstruction/、go.mod/go.sum 零触碰；"
    "IT 全表零触碰（八 OPEN 维持：051/055/056/057/058/060/061/062）；FP/MM/FM/dep 平面零触碰"
    "（functions_completed=0；dep 平面零改动无 p03 实跑）。⑦REG 4270→4272（+ART-P10-0006 自注册+"
    "ART-P10-0005 摘录件）；EVREG 797→798（+EV-P10-003）；VR +VAL-P10-0005（本轮信封内终门含 P10 harness "
    "自检）+VAL-P10-0006（A 类覆盖面 BEHAVIOR_TEST）+VAL-P06-002 v187 跟随；快照 036 v186→v187（4272 行 "
    "PASS 0 drift，bump-before-snapshot）；BT/PT +P10-B4；SH S-20261219-007；CK/MF 指针 P10-B3→P10-B4"
    "（status/current_phase 维持 P10_IN_PROGRESS 无阶段开关）")

CK_B4_NEXT_PLAN = ("①P10-B4（S-20261219-007）外审复审回传——复审范围=阶段 3 第三批 A 类 moonshot 五方法"
    "出站请求动态验证与登记（五测试桩侧捕获对断言+ART-P10-0005/0006+EV-P10-003+快照 v187）；②P10-B3"
    "（S-20261219-006）/P10-B2（S-20261219-005）外审复审回传仍待；③P09-B65/B64/B63/B62/B61 外审复审"
    "回传仍待（P09 收尾 pending 维持）；④OPEN issues（8：051/055/056/057/058/060/061/062）维持；⑤P10 "
    "阶段 3 后续批次：051/058 归属批次编排（凭据类 A/B/C/D 四类 §4 顺序已收尾）")

MF_B4_NOTE = (" P10 stage-3 third batch (S-20261219-007, batch P10-B4): the A-class moonshot "
    "live-credential five methods' outbound request behavior is dynamically verified and registered, "
    "no phase flip (status stays P10_IN_PROGRESS). (1) Five named tests drive each method through the "
    "P10 harness default-transport seam with the api.moonshot.cn remap (no live connection before the "
    "owner-side rotation, D2) and assert the stub-captured outbound requests item by item against the "
    "asm semantics (the credential header is the equal-length 58B redacted placeholder mirror - shape "
    "only, never values): UploadFile with the multipart round trip verified byte-exactly (the dead "
    "purpose parameter, the Base-stripped filename, the CopyBuffer file bytes, the 60-hex-digit "
    "boundary), the Add-form 58B mirror, the Set-form multipart content type, the raw response "
    "passthrough and the error exits (10805 fundamental with the trailing space, the 10804 Do wrap, "
    "the 10805 ReadAll wrap); ListFiles GET /v1/files with empty query and body (literal URL, dead "
    "purpose parameter), no content-type header, the same mirror, the whole-body passthrough and its "
    "error exits (10808/10807/10808); RetrieveFile GET /v1/files/{fileId} path derivation byte-exact "
    "plus a question-mark-bearing fileId variant proving raw concatenation without url.PathEscape "
    "(closing the source-noted P10 candidate), the object passthrough and its error exits "
    "(10811/10809 shared NewRequest-Do code/10811); DeleteFile DELETE with empty body and no "
    "content-type, the mirror, the deletion-confirmation passthrough and its error exits (10814/"
    "10813 delete-family wrap, the retrieve-family log label copy-paste disclosed as a log-side "
    "effect outside the assertion face/10814); RetrieveFileContent GET /v1/files/{fileId}/content "
    "with the non-JSON file stream passed through byte-exactly (json.RawMessage container semantics, "
    "no JSON validation) and its error exits (10817/10816/10817 with both ReadAll branches driven "
    "separately - the 57B content-family wrap on 200 and the 49B retrieve-family wrap on non-200, "
    "the copy-paste legacy faithfully reproduced). (2) All five Do-error exits fail on the first "
    "attempt (deadRT count=1) - the bare net/http client with a zero-value Transport has no "
    "Retries(1) semantics, disclosed against the beego double-attempt shape of B2/B3. (3) Zero shape "
    "mismatches: no reconstruction defects, zero remediation. (4) Harness-side B4 extension disclosed: "
    "p10b4_test.go added (5 tests; sha pinned in the EV notes), gen_keys.sh extended and regenerated "
    "(13 mirrors, the moonshot 58B one added), the stub base gained RespBody capture (a recording "
    "writer noting what the stub actually wrote - the passthrough assertion face; request-side "
    "fields unchanged), README updated; the production copy pin (copy_manifest 272 files) unchanged. "
    "(5) Evidence: validation/run_logs/p10_b4_excerpts.md (ART-P10-0005, EV-P10-003) = the 28/28-PASS "
    "self-check log (unshare isolation, deterministic across two runs, egress counter 0) + the cargo "
    "rerun batch + the 67-file presnap zero-drift list. (6) Zero production face (reconstruction/ and "
    "go.mod/go.sum untouched); the issue_tracker table is zero-touch this round (the 8 OPEN issues "
    "stay); FP/MM/FM/MT/dependency plane untouched. (7) REG 4270->4272 (+ART-P10-0006 self "
    "+ART-P10-0005 excerpt); EVREG 797->798 (+EV-P10-003); VR +VAL-P10-0005/0006 + VAL-P06-002 v187 "
    "follow; snapshot 036 v186->v187 (4272 rows PASS 0 drift, bump-before-snapshot); BT/PT +P10-B4; "
    "SH S-20261219-007; CK/MF pointers P10-B3->P10-B4 with the status kept at P10_IN_PROGRESS (no "
    "phase flip).")

SH_ROW_GOAL = "P10-B4 阶段 3 第三批动态验证与登记轮（A 类 moonshot 五方法桩面；MOD-022）"
SH_ROW_WORK = ("p10_b4_register.py 生产（ART-P10-0006 自注册，ART-P10-0005 摘录件+EV-P10-003 入册，"
    "快照 v187@4272 行 0 drift，锚点 {T}，零生产面：reconstruction/、go.mod/go.sum 零触碰，IT 全表"
    "零触碰）；A 类五方法出站请求动态验证（5 测试全 PASS 桩侧捕获逐项对断言，全程禁真连）+指针 "
    "P10-B3→P10-B4（status 维持 P10_IN_PROGRESS）；终门在信封内顺序跑全绿（含 P10 harness 自检 28/28）")
SH_ROW_ARTS = ("ART-P10-0006（本脚本 REGISTRATION_SCRIPT）；ART-P10-0005（摘录件 EVIDENCE）；"
    "EV-P10-003（evidence_registry）")
SH_ROW_NOTES = ("业主 D1-D6 裁决延续；五方法出站形态逐项与 asm 坐标一致、形态不符=0（零重建缺陷零整改）；"
    "凭据头=§12 等长占位镜像只验形态不验值；D2 轮换未完成前严禁真连 api.moonshot.cn、出网计数恒 0；"
    "harness 仓外扩展披露（p10b4_test.go 5 测试+gen_keys 扩面+stubs RespBody 捕获）；IT 全表零触碰"
    "八 OPEN 维持；指针平移无阶段开关")
BT_NAME = ("P10 第三批（阶段 3 第三批动态验证轮）：A 类 moonshot 五方法出站请求行为逐项对断言")
BT_STRATEGY = ("动态验证登记轮：harness 缝② DefaultTransport 换入+Guard 重映射 api.moonshot.cn 驱动五方法"
    "出站（multipart 往返逐字节/GET DELETE 形态/路径派生/? 变体无 PathEscape 证明/空体形态/错误码与文案"
    "全出口），桩侧捕获与 asm 语义逐项对断言；凭据头=§12 等长占位镜像 58B 只验形态；D2 轮换未完成前严禁"
    "真连；IT 全表零触碰；零生产面；指针平移无阶段开关")
BT_INPUTS = ("业主 D1-D6 裁决（2026-12-20）；reports/p10_credentials_disposal_plan.md §1 A 类清单；"
    "P10 阶段 2 harness（p10_harness，e60e3d4 钉扎副本）；openai_model_repo/repo_result.go 头注 asm "
    "坐标；p10b4_selfcheck.log+p10b4_cargo_*+p10b4_presnap")
BT_OUTPUTS = ("validation/run_logs/p10_b4_excerpts.md(ART-P10-0005);EV-P10-003;ART-P10-0006;"
    "快照 036 v187(4272 行);VR VAL-P10-0005/0006;BT/PT/SH/CK/MF 同步（IT 零触碰）")
BT_CRITERIA = ("5 个 P10-B4 测试全 PASS（28/28 双轮确定性）且方法/路径/头集合/值形态逐项与 asm 坐标一致；"
    "出网计数恒 0（零真连）；IT 116 行字节同一（八 OPEN 维持）；REG 4270→4272；EVREG 797→798；快照 v187 "
    "4272 行 PASS 0 drift；终门（含 P10 harness 自检）信封内全绿；收口后 --verify+裸验证器+ONE-SHOT 拒绝")
BT_NOTE = ("；P10-B4 阶段 3 第三批（S-20261219-007）：开批+收口同轮；module=MOD-022（openai_model_repo）；"
    "凭据类 §4 顺序（C→D→B→A）随本批收尾；快照 036 v186→v187")
PT_B4_DESC = ("①A 类五方法出站请求行为动态验证：UploadFile（multipart 往返逐字节+purpose 死参+Base 文件名"
    "+boundary 形态+镜像字节级+透传+三错误出口）+ListFiles（GET 双空+purpose 死值+无 Content-Type+镜像+"
    "整体透传+三错误出口）+RetrieveFile（路径派生+? 变体无 PathEscape+镜像+对象透传+三错误出口）+"
    "DeleteFile（DELETE 双空+镜像+删除确认透传+三错误出口）+RetrieveFileContent（/content 尾段+镜像+非 "
    "JSON 流透传+Do 出口+ReadAll 双分支 wrap 判 13e）。②登记：摘录件+EV-P10-003+REG/快照/BT/PT/SH/CK/MF "
    "同步（IT 全表零触碰）。③零生产面；终门信封内顺序跑（含 P10 harness 自检 28/28）")
PT_B4_CRITERIA = ("5 测试全 PASS 且断言逐项与 asm 坐标一致；出网计数恒 0；IT 全表零触碰；REG 4272 行；"
    "快照 v187 4272 行 PASS 0 drift；终门全绿（含 P10 harness 自检 SELF-CHECK PASS）")
PT_B4_NOTE = ("；P10-B4 阶段 3 第三批（S-20261219-007）：开批收口同轮；形态不符=0 零整改；IT 全表"
    "零触碰八 OPEN 维持；D2 真连通道不启用（业主可选分支独立豁免登记）")

EV_CLAIM = ("P10-B4（S-20261219-007）轮前独立验证批落盘（阶段 3 第三批终门决定性证据）——P10 harness "
    "端到端自检（unshare 网络命名空间 OS 级无网+出网护栏计数恒 0+拷贝钉扎 manifest 272 文件对账+"
    "§12 预扫 0 命中）全包 28/28 PASS 双轮确定性（含 B4 新增 5 测试：UploadFile multipart 往返逐字节+"
    "purpose 死参+Base 文件名/ListFiles GET 双空+purpose 死值/RetrieveFile 路径派生+? 变体无 PathEscape/"
    "DeleteFile DELETE 双空/RetrieveFileContent 非 JSON 流透传+ReadAll 双分支 wrap；五方法 58B 镜像字节级"
    "+错误码文案全出口+Do 出口一次直败）；复跑批 p10b4_cargo_*（双树 gofmt 0 行+13 仓库层包 -race 全覆盖 "
    "13/13 rc=0+middleware 整包 -race 十轮 10 ok 0 race+裸跑 1 ok+app 全模块 sweep 无 skip 恰 35 ok 0 "
    "FAIL）于本轮预字节面逐轮落盘；p10b4_presnap 67 文件零漂移对账清单；信封内终门另以 rc=0+OK 断言顺序"
    "复跑")
EV_LOC = ("p10b4_selfcheck.log;p10b4_cargo_gofmt.log;p10b4_cargo_repo13.log;p10b4_cargo_race.log;"
    "p10b4_cargo_bare.log;p10b4_cargo_sweep.log;p10b4_presnap/target_files.sha")
EV_NOTES = ("源日志在仓库外 /home/bas/tpg-harness；摘录件逐段带 source+sha256+字节对账锚；摘录件由 "
    "p10_b4_register.py 事务内确定性生成（源 sha256 前置钉扎），预演与生产渲染字节一致；信封内终门"
    "（含 P10 harness 自检）为 capture_output 捕获 rc 断言、成功即丢弃（b62..b65/b2/b3 同口径），在盘"
    "决定性证据=本复跑批逐轮落盘；harness 面改动披露：p10b4_test.go 新增（5 测试，sha256 " + B4_TEST_SHA +
    "），gen_keys.sh 扩面再生（13 占位镜像逐常量核长：B3 十二枚+openai moonshot Authorization 58B@:1120）"
    "+stubs.go 基座增补 RespBody 捕获（recWriter 旁路记录桩实际写出的响应体；请求侧字段语义不变）+README "
    "同步扩展，生产副本钉扎 manifest 272 文件零改动")
EXCERPT_DESC = ("P10-B4 轮前独立验证批摘录（EV-P10-003）：P10 harness 自检 28/28 PASS（含 B4 新增 5 "
    "测试）+双树 gofmt 0 行+13 仓库层包 -race 全覆盖+middleware 整包 -race 十轮+裸跑+app 全模块 sweep "
    "恰 35 ok 0 FAIL+presnap 67 文件零漂移清单（7 段 7 文件，sha256 逐文件钉扎）；由 p10_b4_register.py "
    "事务内确定性生成")
GEN_NOTE = ("由 P10-B4 登记轮 p10_b4_register.py（S-20261219-007）在登记事务内确定性生成；"
    "源日志仍在仓库外，sha256 为其身份锚；预演副本与真仓生产对本件的渲染字节一致")

B4_INTRO = (
    "- 背景：P10-B4=P10 阶段 3 第三批动态验证轮（业主 D1-D6 裁决 2026-12-20 延续；无阶段开关）："
    "A 类 moonshot 公网活凭据五方法的「出站请求行为」经 P10 harness（仓外，生产副本 e60e3d4 钉扎）"
    "缝② DefaultTransport 换入+Guard 重映射 api.moonshot.cn 桩侧捕获逐处对断言并登记；D2 轮换未完成前"
    "严禁真连（护栏出网计数恒 0 断言全程+unshare 网络命名空间 OS 级兜底）；零生产面、IT 全表零触碰"
    "（八 OPEN issue 状态不动）。",
    "- 本件=本轮轮前独立验证批（p10b4_selfcheck.log+p10b4_cargo_*）+presnap 的决定性摘录：终门全部"
    "声称（P10 harness 自检+双树 gofmt+13 仓库层包 -race 全覆盖+middleware 整包 -race 十轮+裸跑+全"
    "模块 sweep）于本轮预字节面逐轮落盘；信封内终门为 capture_output rc 断言（成功即丢弃，b62..b65/b2/"
    "b3 同口径），在盘决定性证据=本批逐轮原始输出。",
    "- 摘录规则：整文件逐字节原文引用、无增删改写；每段给出源路径+sha256+字节数对账锚。",
    "- 轮次：P10-B4（S-20261219-007；登记脚本 p10_b4_register.py ART-P10-0006）。",
    "- " + GEN_NOTE,
)

B4_ENTRIES = (
    ("E1", "P10 harness 自检（unshare 隔离，含 B4 新增 5 测试）",
     "全包 28/28 PASS+§12 预扫 0 命中+manifest 272 文件对账 OK+出网护栏计数恒 0（guards 聚合）——"
     "A 类五方法出站请求面动态验证的决定性证据（各测试逐项断言见 --- PASS 行与 t.Logf 观测行）",
     (("p10b4_selfcheck.log", "p10b4_selfcheck.log"),),
     "unshare 网络命名空间 OS 级无网；GOTOOLCHAIN=go1.21.5+QIHOO_IDC=prod 脚本注入"),
    ("E2", "双树 gofmt（cargo）",
     "go-lego/app 双树 gofmt -l 输出 0 行+双 rc=0——终门 gofmt 声称的在盘证据",
     (("p10b4_cargo_gofmt.log", "p10b4_cargo_gofmt.log"),), ""),
    ("E3", "13 仓库层包 -race 全覆盖（cargo）",
     "13 包逐包 -race -count=1：13/13 rc=0、0 FAIL、0 DATA RACE",
     (("p10b4_cargo_repo13.log", "p10b4_cargo_repo13.log"),),
     "GOTOOLCHAIN=go1.21.5 注入+QIHOO_IDC=prod 进程级"),
    ("E4", "middleware 整包 -race 十轮（cargo）",
     "10 轮逐轮落盘 10 ok 0 race 0 FAIL",
     (("p10b4_cargo_race.log", "p10b4_cargo_race.log"),), ""),
    ("E5", "middleware 裸跑（cargo）",
     "裸跑 1 ok rc=0",
     (("p10b4_cargo_bare.log", "p10b4_cargo_bare.log"),), ""),
    ("E6", "app 全模块 sweep（cargo）",
     "无 skip 恰 35 ok 0 FAIL——全模块 sweep 终门声称的独立重证",
     (("p10b4_cargo_sweep.log", "p10b4_cargo_sweep.log"),), ""),
    ("E7", "零生产漂移对证（presnap）",
     "本轮 zero-touch 面（生产树+登记非变更面+既有脚本/摘录件）67 文件逐文件 sha256 清单——复跑批与"
     "本轮终字节面的零生产漂移对证锚（run_production 前置逐文件对账；本轮变更面=REG/EVREG/VR/SNAP/"
     "SH/CK/MF/BT/PT+新摘录件+本脚本，均不入清单；B3 轮 65 文件清单全数续用+B3 脚本+B3 摘录件两枚新"
     "冻结面）",
     (("p10b4_presnap/target_files.sha", "p10b4_presnap/target_files.sha"),), ""),
)

# --------------------------- excerpt rendering ---------------------------------

def _face_ok(r, rel, want_v, bb):
    return (r is not None and r[6] == rel and r[10] == want_v
            and r[9] == hashlib.sha256(bb).hexdigest()
            and r[8] == str(len(bb)))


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


def selfcheck_gate_checks():
    """The harness self-check log must demonstrably carry the claims before it
    is excerpted: prescan clean / manifest OK / unshare (not degraded) /
    28 PASS 0 FAIL with the 8 B2 + 6 B3 + 5 B4 tests present / egress aggregate 0 /
    SELF-CHECK: PASS — checked, not asserted blind."""
    raw = open(f"{HARNESS_DIR}/p10b4_selfcheck.log", encoding="utf-8").read()
    lines = raw.splitlines()
    for m in ("prescan: 0 hits", "manifest: 272 files OK"):
        if m not in lines:
            sys.exit(f"PRECONDITION REFUSAL: selfcheck log lacks {m!r}")
    if not any("SELF-CHECK: PASS" in l for l in lines):
        sys.exit("PRECONDITION REFUSAL: selfcheck log lacks SELF-CHECK: PASS")
    if any("WARN: unshare" in l for l in lines):
        sys.exit("PRECONDITION REFUSAL: selfcheck log shows the unshare degraded mode")
    if not any(l.startswith("[3/4]") and "unshare" in l for l in lines):
        sys.exit("PRECONDITION REFUSAL: selfcheck log lacks the unshare stage marker")
    p = [l for l in lines if l.startswith("--- PASS: ")]
    f = [l for l in lines if l.startswith("--- FAIL: ")]
    b2 = [l for l in p if l.startswith("--- PASS: TestP10B2")]
    b3 = [l for l in p if l.startswith("--- PASS: TestP10B3")]
    b4 = [l for l in p if l.startswith("--- PASS: TestP10B4")]
    if (len(p), len(f), len(b2), len(b3), len(b4)) != (28, 0, 8, 6, 5):
        sys.exit(f"PRECONDITION REFUSAL: selfcheck log shape wrong "
                 f"(PASS={len(p)} FAIL={len(f)} B2={len(b2)} B3={len(b3)} B4={len(b4)}, "
                 f"want 28/0/8/6/5)")
    agg = [l for l in lines if "egress_attempts=0" in l]
    if not agg:
        sys.exit("PRECONDITION REFUSAL: selfcheck log lacks the egress aggregate line")


def cargo_gate_checks():
    """Same shape gates as b12/b2/b3, on the p10b4 log set."""
    def _lines(name):
        return open(f"{HARNESS_DIR}/{name}", encoding="utf-8").read().splitlines()
    gfmt = _lines("p10b4_cargo_gofmt.log")
    g_rc = [l for l in gfmt if l == "rc=0"]
    g_go = [l for l in gfmt if l.endswith(".go")]
    if (len(g_rc), len(g_go)) != (2, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo gofmt log shape wrong "
                 f"(rc0={len(g_rc)} go-lines={len(g_go)}, want 2/0)")
    r13 = _lines("p10b4_cargo_repo13.log")
    m13 = [l for l in r13 if l.startswith("=== cargo repo13")]
    o13 = [l for l in r13 if l.startswith("ok ")]
    rc13 = [l for l in r13 if l == "rc=0"]
    bad13 = [l for l in r13 if "FAIL" in l or "DATA RACE" in l]
    if (len(m13), len(o13), len(rc13), len(bad13)) != (13, 13, 13, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo repo13 log shape wrong "
                 f"(pkgs={len(m13)} ok={len(o13)} rc0={len(rc13)} bad={len(bad13)}, "
                 f"want 13/13/13/0)")
    race = _lines("p10b4_cargo_race.log")
    oks = [l for l in race if l.startswith("ok ")]
    rcs = [l for l in race if l == "rc=0"]
    marks = [l for l in race if l.startswith("=== cargo -race round")]
    bad = [l for l in race if "FAIL" in l or "DATA RACE" in l]
    if (len(oks), len(rcs), len(marks), len(bad)) != (10, 10, 10, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo race log shape wrong "
                 f"(ok={len(oks)} rc0={len(rcs)} rounds={len(marks)} bad={len(bad)}, "
                 f"want 10/10/10/0)")
    bare = _lines("p10b4_cargo_bare.log")
    b_ok = [l for l in bare if l.startswith("ok ")]
    b_rc = [l for l in bare if l == "rc=0"]
    b_bad = [l for l in bare if "FAIL" in l]
    if (len(b_ok), len(b_rc), len(b_bad)) != (1, 1, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo bare log shape wrong "
                 f"(ok={len(b_ok)} rc0={len(b_rc)} bad={len(b_bad)}, want 1/1/0)")
    sweep = _lines("p10b4_cargo_sweep.log")
    s_ok = [l for l in sweep if l.startswith("ok ")]
    s_rc = [l for l in sweep if l == "rc=0"]
    s_bad = [l for l in sweep if "FAIL" in l]
    if (len(s_ok), len(s_rc), len(s_bad)) != (35, 1, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo sweep log shape wrong "
                 f"(ok={len(s_ok)} rc0={len(s_rc)} bad={len(s_bad)}, want 35/1/0)")


def presnap_reconcile():
    """Every presnap-listed file exists and still carries its pre-round sha."""
    f = []
    if not os.path.exists(PRESNAP):
        f.append(f"missing presnap sha list: {PRESNAP}")
        return f
    for line in open(PRESNAP, encoding="utf-8"):
        sha, path = line.split(maxsplit=1)
        path = path.strip()
        if not os.path.exists(f"{ROOT}/{path}"):
            f.append(f"zero-touch target missing: {path}")
            continue
        got = hashlib.sha256(open(f"{ROOT}/{path}", "rb").read()).hexdigest()
        if got != sha:
            f.append(f"zero-touch target drifted: {path} ({got[:12]} != {sha[:12]})")
    return f


# --------------------------- IT zero-touch face ---------------------------------

def it_face_check(it_rows, fail):
    """IT is zero-touch this round: pin the B3 terminal state (116 rows, tail
    ISSUE-P09-001 CLOSED, the unchanged 8-id OPEN set)."""
    if len(it_rows) - 1 != IT_ROWS:
        fail.append(f"issue_tracker rows {len(it_rows) - 1} != {IT_ROWS}")
        return
    if not it_rows or it_rows[-1][0] != "ISSUE-P09-001" or it_rows[-1][8] != "CLOSED":
        fail.append("issue_tracker tail not at the ISSUE-P09-001 CLOSED state")
    opens = sorted(r[0] for r in it_rows[1:] if r[8] == "OPEN")
    if opens != sorted(EXPECTED_OPEN):
        fail.append(f"issue_tracker OPEN set {len(opens)} ids != the 8-id list")


# --------------------------- builders -----------------------------------------

def build_registry(ar0, T, blob_base=None):
    """Appends the excerpt row (ART-P10-0005) then the self-row (ART-P10-0006)."""
    rows = ar0
    base = blob_base or ROOT
    ex_rel = f"{EXCERPT_DIR}/{EXCERPT[0]}"
    ex_blob_path = os.path.join(base, ex_rel)
    if blob_base is None and not os.path.exists(ex_blob_path):
        sys.exit(f"FATAL: excerpt blob missing at registry build time: {ex_rel}")
    rows = common.append_registry_row(rows, common.build_registry_row(
        EXCERPT_ART, TASK, BATCH, "EVIDENCE", ex_rel, ex_blob_path, EXCERPT_DESC,
        T, SESSION, related=EV_ID), "append-excerpt")
    rows[len(rows) - 1][7] = "MARKDOWN"
    rows = common.append_registry_row(rows, common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P10-0004"), "append-self")
    return rows


def build_evreg(ev_rows, T):
    row = [EV_ID, "", "", "RUN_LOG_EXCERPT", "E3", HARNESS_DIR, EV_LOC,
           EXCERPT[1], EV_CLAIM, "A", "VERIFIED", T, EV_NOTES]
    return common.append_row(ev_rows, row, "EV-P10-002", "append-ev")


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i = common.find_row(out, 0, "VAL-P06-002", "vr-follow")
    if out[i][14] != T:
        if out[i][14] != PREV_ANCHOR:
            sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 executed_at drifted")
        out[i][14] = T
    if SNAP187_FOLLOW in (out[i][15] or ""):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v187 marker already present")
    if not (out[i][15] or "").endswith(b3reg.SNAP186_FOLLOW):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 note tail drifted (want v186 follow)")
    out[i][15] = out[i][15] + SNAP187_FOLLOW
    for d in (VR_VAL_0005, VR_VAL_0006):
        row = [d["vid"], d["vtype"], d["scope_type"], d["scope_id"], d["tname"],
               d["tenv"], BINARY_ID, "-", d["expect"], d["actual"], "PASS", "-",
               d["ev"], d["art"], T, d["notes"]]
        out = common.append_row(out, row, None, f"append-{d['vid']}")
    return out


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-19", SH_ROW_GOAL, "P10", BATCH, "-", SH_ROW_WORK.replace("{T}", T),
           SH_ROW_ARTS, "0", "0", "0", "tracking/session/session_checkpoint.json",
           CK_B4_NEXT_PLAN, SH_ROW_NOTES]
    return common.append_row(sh_rows, row, PREV_SESSION, "append-sh")


def build_pt(pt_rows, T):
    row = [BATCH, "P10", BT_NAME, PT_B4_DESC, "P10-B3", "P1_HIGH", "COMPLETED",
           "AI", BATCH, BT_INPUTS, BT_OUTPUTS, PT_B4_CRITERIA, T, T, PT_B4_NOTE]
    return common.append_row(pt_rows, row, "P10-B3", "append-pt")


def build_bt(bt_rows):
    row = [BATCH, "MOD-022", BT_NAME, BT_STRATEGY, "", "0", "P1_HIGH", "P10-B3",
           "2", "2", "COMPLETED", SESSION, BT_INPUTS, BT_OUTPUTS, BT_CRITERIA,
           BT_NOTE]
    return common.append_row(bt_rows, row, "P10-B3", "append-bt")


def build_ck(c, T):
    new_c = common.checkpoint_update(
        c,
        {"status": MF_STATUS, "current_phase": MF_STATUS, "current_batch_id": BATCH,
         "last_session_id": SESSION, "last_completed_task_id": BATCH,
         "last_checkpoint_time": T, "next_session_plan": CK_B4_NEXT_PLAN},
        want={"status": MF_STATUS, "current_phase": MF_STATUS,
              "current_batch_id": "P10-B3", "current_module_id": "MOD-011",
              "last_completed_task_id": "P10-B3",
              "last_checkpoint_time": PREV_ANCHOR, "last_session_id": PREV_SESSION},
        notes_append=CK_B4_NOTE, notes_spent_marker=CK_B4_PREFIX,
        notes_guard_prefix=CK_B3_PREFIX, tag="ck-b4")
    if new_c["open_issue_ids"] != EXPECTED_OPEN:
        sys.exit("FATAL: checkpoint open_issue_ids post-state drifted (want the unchanged 8-id list)")
    if CK_B3_PREFIX not in new_c["notes"] or CK_B2_PREFIX not in new_c["notes"]:
        sys.exit("FATAL: checkpoint 2-hop history broken in the built notes")
    return new_c


def build_mf(m, T):
    """No phase flip: the status field is unchanged this round; the notes gain
    exactly one appended paragraph with the usual spent/history guards."""
    if m.get("status") != MF_STATUS:
        sys.exit(f"PRE-WRITE REFUSAL: mf-b4: manifest status {m.get('status')!r} "
                 f"!= {MF_STATUS!r}")
    if m.get("binary_id") != BINARY_ID:
        sys.exit("PRE-WRITE REFUSAL: mf-b4: manifest binary_id drifted")
    notes = m.get("notes", "")
    if MF_B4_PREFIX in notes:
        sys.exit("PRE-WRITE REFUSAL: mf-b4: manifest paragraph already present")
    if MF_B3_PREFIX not in notes or MF_B2_PREFIX not in notes:
        sys.exit("PRE-WRITE REFUSAL: mf-b4: manifest history paragraph missing")
    new_m = dict(m)
    new_m["notes"] = notes + MF_B4_NOTE
    return new_m


def bump_snap_row(r36, snap_path, T):
    if r36[10] != "186" or (r36[13] or "").endswith(SNAP187_DESC) \
            or r36[11] != PREV_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: {SNAP_ROW} not at the v186 pre-state")
    r = r36[:]
    r[8] = str(os.path.getsize(snap_path))
    r[9] = hashlib.sha256(open(snap_path, "rb").read()).hexdigest()
    r[10] = "187"
    r[11] = T
    r[12] = SESSION
    r[13] = r[13] + SNAP187_DESC
    return r


def _go_env(idc=None):
    env = dict(os.environ, GOTOOLCHAIN="go1.21.5")
    if idc:
        env["QIHOO_IDC"] = idc
    return env


# ----------------------------- production -------------------------------------

def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"P10-B4 anchor {ANCHOR}")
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
    if EXCERPT_ART in byid:
        hits.append(f"artifact_registry: {EXCERPT_ART} already present")
    if byid.get(SNAP_ROW) is not None and byid[SNAP_ROW][10] == "187":
        hits.append("artifact_registry: ART-P06-036 already at v187")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_B4_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: the P10-B4 paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_B4_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: the P10-B4 paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-20:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    if any(r and r[0] in ("VAL-P10-0005", "VAL-P10-0006") for r in _vr0[1:]):
        hits.append("validation_results: VAL-P10-0005/0006 row already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP187_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v187 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0 = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0, 16, "batch_tasks(guard)")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        hits.append("batch_tasks: P10-B4 row already present")
    _pt0 = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0, 15, "project_tasks(guard)")
    if any(r and r[0] == BATCH for r in _pt0[1:]):
        hits.append("project_tasks: P10-B4 row already present")
    if os.path.exists(f"{ROOT}/{EXCERPT_DIR}/{EXCERPT[0]}"):
        hits.append(f"excerpt file already present: {EXCERPT_DIR}/{EXCERPT[0]}")
    _ev0 = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(_ev0, 13, "evidence_registry(guard)")
    if any(r and r[0] == EV_ID for r in _ev0[1:]):
        hits.append("evidence_registry: EV-P10-003 row already present")
    _it0 = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(_it0, 17, "issue_tracker(guard)")
    _itfail0 = []
    it_face_check(_it0, _itfail0)
    if _itfail0:
        sys.exit("PRECONDITION REFUSAL: issue_tracker drifted: " + "; ".join(_itfail0))
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != MF_STATUS \
            or _ck0.get("current_phase") != MF_STATUS \
            or _ck0.get("current_batch_id") != "P10-B3" \
            or _ck0.get("current_module_id") != "MOD-011" \
            or _ck0.get("last_completed_task_id") != "P10-B3" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-B3 state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the B3 base")
    if _ck0.get("next_session_plan") != b3reg.CK_B3_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    _ckn = _ck0.get("notes", "")
    if CK_B4_PREFIX in _ckn or CK_B3_PREFIX not in _ckn \
            or CK_B2_PREFIX not in _ckn:
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted (2-hop chain)")
    if _ck0.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit("PRECONDITION REFUSAL: checkpoint open_issue_ids drifted "
                 "(want the unchanged 8-id list)")
    if _mf0.get("status") != MF_STATUS or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    _mfn = _mf0.get("notes", "")
    if MF_B4_PREFIX in _mfn or MF_B3_PREFIX not in _mfn \
            or MF_B2_PREFIX not in _mfn:
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted (2-hop chain)")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={(ar0[-1][0] if ar0 and ar0[-1] else None)!r})")
    for aid, rel, want_v in ZT_CHAIN:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    if len(_vr0) - 1 != VR_ROWS_PRE or not _vr0 or not _vr0[-1] \
            or _vr0[-1][0] != "VAL-P10-0004":
        sys.exit("PRECONDITION REFUSAL: validation_results rows/tail drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(b3reg.SNAP186_FOLLOW) \
            or b2reg.SNAP185_FOLLOW not in _v2m[0][15]:
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v186 tail state")
    r036 = byid.get(SNAP_ROW)
    if r036 is None or r036[10] != "186" \
            or not (r036[13] or "").endswith(b3reg.SNAP186_DESC):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v186 pin")
    snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if snap0.get("rows_total") != SNAP_ROWS_PRE or snap0.get("result") != "PASS" \
            or snap0.get("executed_at") != r036[11] or r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_ev0) - 1 != EVREG_ROWS_PRE or not _ev0 or not _ev0[-1] \
            or _ev0[-1][0] != "EV-P10-002":
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: session_history rows/tail drifted")
    if len(_bt0) - 1 != BT_ROWS_PRE or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != "P10-B3" or _bt0[-1][10] != "COMPLETED":
        sys.exit("PRECONDITION REFUSAL: batch_tasks tail drifted")
    _pt_rows = len(_pt0) - 1
    if _pt_rows != PT_ROWS_PRE or not _pt0 or not _pt0[-1] \
            or _pt0[-1][0] != "P10-B3":
        sys.exit("PRECONDITION REFUSAL: project_tasks drifted")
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
    common.assert_cols(_mt0, 14, "module_tasks(pre)")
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
    if any(ln not in _gm0_txt for ln in b9.GO_MOD_PINS):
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
    selfcheck_gate_checks()
    cargo_gate_checks()
    f = presnap_reconcile()
    if f:
        sys.exit("PRECONDITION REFUSAL: zero-touch presnap findings:\n"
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
                 "— the disk plane must equal the B3 terminal byte-for-byte")
    for tree in (GOLEGO, APP):
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/{tree}"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean on {tree}: "
                     f"{r.stdout.strip()[:200]}")

    # ---- dry-run builders on the pre-state ----
    new_ev_dry = build_evreg(_ev0, T)
    if len(new_ev_dry) - 1 != EVREG_ROWS_FINAL:
        sys.exit(f"DRY-RUN FAIL: final EVREG rows {len(new_ev_dry) - 1} != {EVREG_ROWS_FINAL}")
    new_pt = build_pt(_pt0, T)
    new_bt = build_bt(_bt0)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr_dry = build_vr(_vr0, T)
    if len(new_vr_dry) - 1 != VR_ROWS_FINAL:
        sys.exit(f"DRY-RUN FAIL: final VR rows {len(new_vr_dry) - 1} != {VR_ROWS_FINAL}")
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
        CK_B4_NOTE, MF_B4_NOTE, SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES, SH_ROW_ARTS, CK_B4_NEXT_PLAN, SNAP187_FOLLOW, SNAP187_DESC,
        SELF_DESC, BT_NAME, BT_STRATEGY, BT_INPUTS, BT_OUTPUTS, BT_CRITERIA,
        BT_NOTE, PT_B4_DESC, PT_B4_CRITERIA, PT_B4_NOTE, EV_CLAIM, EV_LOC,
        EXCERPT_DESC, GEN_NOTE, EV_NOTES,
        VR_VAL_0005["tname"], VR_VAL_0005["tenv"], VR_VAL_0005["expect"],
        VR_VAL_0005["actual"], VR_VAL_0005["notes"],
        VR_VAL_0006["tname"], VR_VAL_0006["tenv"], VR_VAL_0006["expect"],
        VR_VAL_0006["actual"], VR_VAL_0006["notes"],
        *(B4_INTRO),
        *(x[1] + x[2] + x[4] for x in B4_ENTRIES))

    # ============ Transaction ============
    plane = [REG, SNAP, VR, SH, CK, MF, BT, PT, EVREG, IT, FP, MT, MM, FM,
             DEPCSV, P03REP, P03VAL,
             GO_MOD, GO_SUM,
             "automation/scripts/p09_b58_dep_matrix.py",
             "analysis/dependencies/dep_feature_matrix.json",
             "analysis/dependencies/dep_feature_matrix.md",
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
             "automation/scripts/p09_b8_register.py",
             "automation/scripts/p09_b9_register.py",
             "automation/scripts/p09_b10_register.py",
             "automation/scripts/p09_b11_register.py",
             "automation/scripts/p09_b12_register.py",
             "automation/scripts/p10_b1_register.py",
             "automation/scripts/p10_b3_register.py",
             SCRIPT_REL]
    plane += [rel for _, rel, _ in ZT_CHAIN]
    plane = sorted(set(f"{ROOT}/{x}" for x in plane))
    states = common.save_states(plane)
    try:
        # ---- (a) the excerpt file ----
        os.makedirs(f"{ROOT}/{EXCERPT_DIR}", exist_ok=True)
        ex_p = f"{ROOT}/{EXCERPT_DIR}/{EXCERPT[0]}"
        ex_text = render_excerpts(HARNESS_DIR,
                                  "P10-B4 轮前独立验证批摘录（EV-P10-003；ART-P10-0005）",
                                  B4_INTRO, B4_ENTRIES)
        common.atomic_write(ex_p, ex_text.encode("utf-8"))
        if os.path.getsize(ex_p) == 0:
            sys.exit(f"FATAL: excerpt file empty: {EXCERPT[0]}")
        common.scan_new_files("excerpt-file", [ex_p],
                              extra_exclude=tuple(P09_SHAPE_ALLOWLIST)
                              + (BINARY_ID.split(":", 1)[1],))
        # ---- (b) EVREG ----
        _ev1 = common.read_csv(f"{ROOT}/{EVREG}")
        if common.rows_to_bytes(_ev1) != common.rows_to_bytes(_ev0):
            sys.exit("FATAL: ZERO-TOUCH violated: evidence_registry moved before step (b)")
        new_ev = build_evreg(_ev1, T)
        if len(new_ev) - 1 != EVREG_ROWS_FINAL:
            sys.exit(f"FATAL: evidence_registry rows {len(new_ev) - 1} != {EVREG_ROWS_FINAL}")
        common.atomic_write(f"{ROOT}/{EVREG}", common.rows_to_bytes(new_ev))
        common.assert_cols(common.read_csv(f"{ROOT}/{EVREG}"), 13, "evidence_registry(final)")
        # ---- (c) tracking planes (IT zero-touch: read but never written) ----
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
        if _b[SELF_ART][9] != hashlib.sha256(open(os.path.abspath(__file__), "rb").read()).hexdigest() \
                or _b[SELF_ART][8] != str(os.path.getsize(os.path.abspath(__file__))):
            sys.exit("FATAL: the self row does not match the on-disk bytes")
        if _b[EXCERPT_ART][9] != common.sha256(ex_p) \
                or _b[EXCERPT_ART][8] != str(os.path.getsize(ex_p)):
            sys.exit("FATAL: the excerpt row does not match the on-disk bytes")
        if _b[SNAP_ROW][9] != common.sha256(f"{ROOT}/{SNAP}") \
                or _b[SNAP_ROW][8] != str(os.path.getsize(f"{ROOT}/{SNAP}")):
            sys.exit("FATAL: 036 does not pin the on-disk snapshot")
        for aid, rel, _ in ZT_CHAIN:
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}"):
                sys.exit(f"FATAL: the zero-touch face {aid} drifted")
        # ---- zero-touch integrity ----
        common.assert_zero_touch(states, [f"{ROOT}/{x}" for x in
            ("AGENTS.md", IT, FP, MT, MM, FM, DEPCSV, P03REP, P03VAL,
             GO_MOD, GO_SUM, "automation/scripts/p09_b58_dep_matrix.py",
             "analysis/dependencies/dep_feature_matrix.json",
             "analysis/dependencies/dep_feature_matrix.md",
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
             "automation/scripts/p09_b8_register.py",
             "automation/scripts/p09_b9_register.py",
             "automation/scripts/p09_b10_register.py",
             "automation/scripts/p09_b11_register.py",
             "automation/scripts/p09_b12_register.py",
             "automation/scripts/p10_b1_register.py",
             "automation/scripts/p10_b3_register.py")]
            + [f"{ROOT}/{rel}" for _, rel, _ in ZT_CHAIN])
        for rel in (VR, SH, CK, MF, BT, PT, REG, SNAP, EVREG):
            if open(f"{ROOT}/{rel}", "rb").read() == states[f"{ROOT}/{rel}"]:
                sys.exit(f"FATAL: expected-change face byte-identical: {rel}")
        if open(f"{ROOT}/{IT}", "rb").read() != states[f"{ROOT}/{IT}"]:
            sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker must be byte-identical "
                     "(IT zero-touch round)")
        _it_now = common.read_csv(f"{ROOT}/{IT}")
        _itf = []
        it_face_check(_it_now, _itf)
        if _itf:
            sys.exit("FATAL: issue_tracker post-write check: " + "; ".join(_itf))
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
        if len(_vr_now) != len(_vr0) + 2:
            sys.exit("FATAL: validation_results row count drifted")
        _i_v2e = common.find_row(_vr0, 0, "VAL-P06-002", "zt-vr")
        for _j, (_a, _b2) in enumerate(zip(_vr0, _vr_now)):
            if _j == _i_v2e:
                if _b2[:14] != _a[:14] or _b2[14] != T \
                        or _b2[15] != _a[15] + SNAP187_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v187 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        if _vr_now[-2][0] != "VAL-P10-0005" or _vr_now[-2][10] != "PASS" \
                or _vr_now[-2][14] != T \
                or _vr_now[-1][0] != "VAL-P10-0006" or _vr_now[-1][10] != "PASS" \
                or _vr_now[-1][14] != T:
            sys.exit("FATAL: ZERO-TOUCH violated: the VAL-P10-0005/0006 append rows moved")
        if open(f"{ROOT}/{CK}", "rb").read() != common.dump_json_nl(new_ck):
            sys.exit("FATAL: ZERO-TOUCH violated: checkpoint moved beyond the built state")
        if open(f"{ROOT}/{MF}", "rb").read() != common.dump_json_nl(new_mf):
            sys.exit("FATAL: ZERO-TOUCH violated: manifest moved beyond the built state")
        _ck_f = json.load(open(f"{ROOT}/{CK}", encoding="utf-8"))
        _it_open_now = [x[0] for x in _it_now[1:] if x[8] == "OPEN"]
        if sorted(_ck_f["open_issue_ids"]) != sorted(_it_open_now) \
                or len(_it_open_now) != 8:
            sys.exit("FATAL: checkpoint open_issue_ids != the issue_tracker OPEN set")
        f = presnap_reconcile()
        if f:
            sys.exit("FATAL: zero-touch presnap findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))

        # ---- POST-WRITE TERMINAL GATE: strictly sequential ----
        for path, args, marker in (
                (f"{ROOT}/automation/scripts/p07_register_common.py",
                 ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--verify",), "P10B4 VERIFY PASS")):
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
        for _m in b12.REPO13_DIRS:
            t = subprocess.run(["go", "test", "-race", "-count=1",
                                f"./internal/web/repository/api_repo/{_m}/..."],
                               capture_output=True, text=True,
                               cwd=f"{ROOT}/{APP}", timeout=3600,
                               env=_go_env("prod"))
            _tout = t.stdout + t.stderr
            if t.returncode != 0 or "FAIL" in _tout or "DATA RACE" in _tout \
                    or "ok  " not in t.stdout:
                sys.exit(f"FATAL: terminal gate failed (repo13 -race {_m} "
                         f"rc={t.returncode}, VR row VAL-P10-0005); rolling back "
                         f"all files\n{_tout[-1200:]}")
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
                         f"VAL-P10-0005); rolling back all files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1",
                            "./internal/router/middleware/"],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        if t.returncode != 0 or "FAIL" in _tout or "ok  " not in t.stdout:
            sys.exit(f"FATAL: terminal gate failed (middleware bare run "
                     f"rc={t.returncode}, VR row VAL-P10-0005); rolling back all "
                     f"files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1", "-p", "1", "./..."],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        _ok_n = len([ln for ln in _tout.splitlines() if ln.startswith("ok ")])
        if t.returncode != 0 or "FAIL" in _tout or _ok_n != 35:
            sys.exit(f"FATAL: terminal gate failed (app sweep rc={t.returncode}, "
                     f"ok={_ok_n} want 35, VR row VAL-P10-0005); rolling back all "
                     f"files\n{_tout[-1200:]}")
        sc = subprocess.run(["sh", "run_selfcheck.sh"], capture_output=True,
                            text=True, cwd=P10H, timeout=3600)
        _scout = sc.stdout + sc.stderr
        if sc.returncode != 0 or "SELF-CHECK: PASS" not in _scout \
                or "WARN: unshare" in _scout:
            sys.exit(f"FATAL: terminal gate failed (P10 harness self-check rc="
                     f"{sc.returncode}, VR row VAL-P10-0005); rolling back all "
                     f"files\n{_scout[-1200:]}")
    except BaseException:
        common.rollback(states)
        raise
    finally:
        os.chdir(os.path.abspath(os.path.dirname(__file__)))

    print("OK P10-B4 written with anchor " + T)
    print("  the P10 stage-3 third batch (A-class moonshot five methods, "
          "outbound request behavior, no phase flip): five named tests drive "
          "each method through the default-transport seam with the "
          "api.moonshot.cn remap (no live connection before the owner-side "
          "rotation, D2) and assert the stub-captured outbound requests item "
          "by item against the asm semantics (the 58B placeholder mirror "
          "byte-exact on every request, the UploadFile multipart round trip "
          "with the dead purpose parameter and Base-stripped filename, the "
          "GET/DELETE shapes with empty bodies, the path derivation incl. the "
          "no-PathEscape question-mark variant, the raw passthrough bodies, "
          "the full error-exit families 10804..10817 with the copy-paste wrap "
          "quirks reproduced); zero shape mismatches, zero remediation; the "
          "excerpt validation/run_logs/p10_b4_excerpts.md (ART-P10-0005, "
          "EV-P10-003) generated in-transaction from the 7 sha-pinned "
          "pre-round verification-batch sources; zero production face; IT "
          "fully zero-touch (the 8 OPEN issues stay); ART-P10-0006 (this "
          "script) + ART-P10-0005 registered (REG 4270->4272); VR +VAL-"
          "P10-0005/0006 + VAL-P06-002 v187 follow; BT/PT +P10-B4, SH S-"
          "20261219-007, snapshot 036 v187 (4272 rows PASS 0 drift); the "
          "terminal gate ran common/script self-test + --verify + bare "
          "validator + dual-tree gofmt + 13 repository packages -race + "
          "middleware whole-package -race x10 + bare run + full-module sweep + "
          "the P10 harness self-check, sequentially INSIDE the envelope (no "
          "p03 re-run: the dependency plane is untouched)")


# ------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the P10-B4 terminal state "
                 f"(rows={len(ar) - 1}, tail={(ar[-1][0] if ar and ar[-1] else None)!r})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    if self_row is None or self_row[12] != SESSION or self_row[6] != SCRIPT_REL \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)) or self_row[10] != "1":
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} reg==disk state")
    ex_p = f"{ROOT}/{EXCERPT_DIR}/{EXCERPT[0]}"
    ex_row = byid.get(EXCERPT_ART)
    if ex_row is None or ex_row[6] != f"{EXCERPT_DIR}/{EXCERPT[0]}" \
            or ex_row[9] != common.sha256(ex_p) or ex_row[8] != str(os.path.getsize(ex_p)) \
            or ex_row[10] != "1" or ex_row[12] != SESSION \
            or (ex_row[15] or "") != EV_ID:
        sys.exit(f"VERIFY FAIL: {EXCERPT_ART} not at the v1 {SESSION} reg==disk state")
    assert_source_pins(HARNESS_DIR)
    ex_raw = open(ex_p, "rb").read().decode("utf-8")
    if ex_raw != render_excerpts(HARNESS_DIR,
                                 "P10-B4 轮前独立验证批摘录（EV-P10-003；ART-P10-0005）",
                                 B4_INTRO, B4_ENTRIES):
        sys.exit("VERIFY FAIL: the excerpt file does not equal its deterministic "
                 "render from the pinned sources")
    for aid, rel, want_v in ZT_CHAIN:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk state "
                     "(zero-touch)")
    rfp = byid.get(FP_ROW_ART)
    if rfp is None or rfp[10] != "92" or rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v92 pin")
    f = presnap_reconcile()
    if f:
        sys.exit("VERIFY FAIL: zero-touch presnap findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != "187" or not (r36[13] or "").endswith(SNAP187_DESC) \
            or r36[11] != ANCHOR:
        sys.exit("VERIFY FAIL: 036 not at v187")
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
            or ck.get("next_session_plan") != CK_B4_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint phase/batch/module pointers drifted")
    if ck.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit(f"VERIFY FAIL: open_issue_ids not at the unchanged 8-id state "
                 f"({ck.get('open_issue_ids')})")
    if CK_B4_PREFIX not in ck.get("notes", "") \
            or CK_B3_PREFIX not in ck.get("notes", "") \
            or CK_B2_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    s_row = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s_row) != 1 or s_row[0][4] != BATCH or s_row[0][3] != "P10" \
            or s_row[0][8] != "0" or s_row[0][10] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS or mf.get("binary_id") != BINARY_ID \
            or MF_B4_PREFIX not in mf.get("notes", "") \
            or MF_B3_PREFIX not in mf.get("notes", "") \
            or MF_B2_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/P10-B4 paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    if len(vr) - 1 != VR_ROWS_FINAL or not vr or not vr[-1] \
            or vr[-1][0] != "VAL-P10-0006":
        sys.exit("VERIFY FAIL: validation_results rows/tail drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP187_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v187 follow state")
    for m in (b9.SNAP172_FOLLOW, b9.SNAP173_FOLLOW, b9.SNAP174_FOLLOW,
              b9.SNAP175_FOLLOW, b9.SNAP176_FOLLOW, b9.SNAP177_FOLLOW,
              b9.SNAP178_FOLLOW, b9.SNAP179_FOLLOW, b9.SNAP180_FOLLOW,
              b9.SNAP181_FOLLOW, b10.SNAP182_FOLLOW, b11.SNAP183_FOLLOW,
              b12.SNAP184_FOLLOW, b2reg.SNAP185_FOLLOW, b3reg.SNAP186_FOLLOW):
        if m not in _v2[0][15]:
            sys.exit("VERIFY FAIL: VAL-P06-002 snapshot-follow chain broken")
    r1 = [x for x in vr[1:] if x and x[0] == "VAL-P10-0005"]
    r2 = [x for x in vr[1:] if x and x[0] == "VAL-P10-0006"]
    if len(r1) != 1 or r1[0][10] != "PASS" or r1[0][14] != ANCHOR \
            or r1[0][3] != SELF_ART or r1[0][12] != EV_ID:
        sys.exit("VERIFY FAIL: the VAL-P10-0005 row missing/not-PASS/drifted")
    if len(r2) != 1 or r2[0][10] != "PASS" or r2[0][14] != ANCHOR \
            or r2[0][3] != SELF_ART:
        sys.exit("VERIFY FAIL: the VAL-P10-0006 row missing/not-PASS/drifted")
    ev = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_FINAL or not ev or not ev[-1] \
            or ev[-1][0] != EV_ID or ev[-1][3] != "RUN_LOG_EXCERPT" \
            or ev[-1][7] != EXCERPT_ART or ev[-1][11] != ANCHOR \
            or ev[-1][9] != "A" or ev[-1][10] != "VERIFIED":
        sys.exit("VERIFY FAIL: evidence_registry not at the 798-row EV-P10-003 state")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    _itfail = []
    it_face_check(it, _itfail)
    if _itfail:
        sys.exit("VERIFY FAIL: issue_tracker drifted: " + "; ".join(_itfail))
    bt = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(bt, 16, "batch_tasks(verify)")
    if len(bt) - 1 != BT_ROWS_PRE + 1 or not bt or not bt[-1] \
            or bt[-1][0] != BATCH or bt[-1][10] != "COMPLETED":
        sys.exit("VERIFY FAIL: batch_tasks tail drifted")
    pt = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(pt, 15, "project_tasks(verify)")
    if len(pt) - 1 != PT_ROWS_PRE + 1 or not pt or not pt[-1] \
            or pt[-1][0] != BATCH or pt[-1][1] != "P10":
        sys.exit("VERIFY FAIL: project_tasks tail drifted")
    fp = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(fp, 15, "function_progress(verify)")
    if sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED") != FP_R06:
        sys.exit("VERIFY FAIL: R06 denominator drifted")
    mt = common.read_csv(f"{ROOT}/{MT}")
    common.assert_cols(mt, 14, "module_tasks(verify)")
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
    if any(ln not in gm for ln in b9.GO_MOD_PINS):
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
    print("P10B4 VERIFY PASS: registry 4272 rows at the P10-B4 terminal state; "
          "ART-P10-0006 (this script) + ART-P10-0005 (the pre-round "
          "verification-batch excerpts) reg==disk and the excerpt equals its "
          "deterministic render from the 7 pinned sources; EV-P10-003 at the "
          "798-row registry state; IT fully zero-touch at the B3 terminal "
          "bytes (116 rows, the 8-id OPEN set); VR VAL-P10-0005/0006 PASS + "
          "VAL-P06-002 v187 follow with the full v172..v187 chain; CK/MF "
          "pointers at P10-B4 with the status kept at P10_IN_PROGRESS and "
          "2-hop history intact; open_issue_ids 8 == the IT OPEN set; snapshot "
          "036 v187 pins the on-disk PASS record (4272 rows 0 drift); BT/PT "
          "+P10-B4, SH S-20261219-007; FP/MT/MM/FM/go.mod/go.sum/dep planes "
          "zero-touch")


# --------------------------------- self-test ----------------------------------

def run_self_test():
    _t = ANCHOR
    # render_excerpts: deterministic + drift refusal + fence refusal
    with tempfile_dir() as td:
        _sd = os.path.join(td, "src")
        os.makedirs(_sd)
        _k = sorted(SRC)[0]
        open(os.path.join(_sd, _k), "wb").write(b"probe log bytes\n")
        _ent = [("E1", "t", "p", ((_k, _k),), "")]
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
            open(os.path.join(_sd, _k), "wb").write(b"fence ```tick``` bytes\n")
            SRC[_k] = (hashlib.sha256(b"fence ```tick``` bytes\n").hexdigest(), 23)
            try:
                render_excerpts(_sd, "T", ["m"], _ent)
                sys.exit("SELF-TEST FAIL: the fence-unsafe source accepted")
            except SystemExit as e:
                if "fence-unsafe" not in str(e):
                    raise
        finally:
            SRC.clear()
            SRC.update(_saved)
    # cargo/selfcheck gate checks over the real pinned logs
    cargo_gate_checks()
    selfcheck_gate_checks()
    # IT zero-touch face over the real in-repo table
    it = common.read_csv(f"{ROOT}/{IT}")
    _fail = []
    it_face_check(it, _fail)
    if _fail:
        sys.exit("SELF-TEST FAIL: the real issue_tracker face failed: " + "; ".join(_fail))
    # build_vr: follow + two appends + spent refusal (synthetic)
    _vr = [["h"] * 16] + [["VAL-P06-002"] + ["x"] * 15]
    _vr[1][14] = PREV_ANCHOR
    _vr[1][15] = "chain" + b3reg.SNAP186_FOLLOW
    _vr2 = build_vr(_vr, _t)
    assert len(_vr2) - 1 == 3
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(SNAP187_FOLLOW)
    assert _vr2[2][0] == "VAL-P10-0005" and _vr2[2][10] == "PASS"
    assert _vr2[3][0] == "VAL-P10-0006" and _vr2[3][10] == "PASS"
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: the spent VAL-P06-002 follow accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # build_sh/bt/pt row-count arithmetic (synthetic)
    _sh = [["h"] * 14] + [[PREV_SESSION] + ["x"] * 13]
    assert len(build_sh(_sh, _t)) - 1 == 2
    _bt = [["h"] * 16] + [["P10-B3"] + ["x"] * 15]
    assert len(build_bt(_bt)) - 1 == 2
    _pt = [["h"] * 15] + [["P10-B3"] + ["x"] * 14]
    assert len(build_pt(_pt, _t)) - 1 == 2
    # build_evreg arithmetic (synthetic)
    _ev = [["h"] * 13] + [["EV-P10-002"] + ["x"] * 12]
    assert len(build_evreg(_ev, _t)) - 1 == 2
    # build_ck: unchanged 8-id set + guards + pointer move, status kept (synthetic)
    _ck = {"status": MF_STATUS, "last_session_id": PREV_SESSION,
           "current_batch_id": "P10-B3", "current_phase": MF_STATUS,
           "current_module_id": "MOD-011",
           "last_completed_task_id": "P10-B3", "last_checkpoint_time": PREV_ANCHOR,
           "notes": "lead" + CK_B2_PREFIX + "mid" + CK_B3_PREFIX,
           "open_issue_ids": EXPECTED_OPEN,
           "next_session_plan": b3reg.CK_B3_NEXT_PLAN}
    _ck2 = build_ck(_ck, _t)
    assert _ck2["open_issue_ids"] == EXPECTED_OPEN \
        and _ck2["last_session_id"] == SESSION \
        and _ck2["status"] == MF_STATUS and _ck2["current_phase"] == MF_STATUS \
        and _ck2["notes"].endswith(CK_B4_NOTE) \
        and _ck2["next_session_plan"] == CK_B4_NEXT_PLAN
    # build_mf: status kept + notes append + guards (synthetic manifest)
    _mf = {"status": MF_STATUS, "binary_id": BINARY_ID,
           "notes": "lead" + MF_B2_PREFIX + "m1" + MF_B3_PREFIX}
    _mf2 = build_mf(_mf, _t)
    assert _mf2["status"] == MF_STATUS and _mf2["notes"].endswith(MF_B4_NOTE)
    _mf_spent = {"status": MF_STATUS, "binary_id": BINARY_ID,
                 "notes": "lead" + MF_B2_PREFIX + "m1" + MF_B3_PREFIX + MF_B4_NOTE}
    try:
        build_mf(_mf_spent, _t)
        sys.exit("SELF-TEST FAIL: the spent mf paragraph accepted")
    except SystemExit as e:
        if "already present" not in str(e):
            raise
    _mfbad = {"status": "DRIFTED", "binary_id": BINARY_ID,
              "notes": "lead" + MF_B2_PREFIX + "m1" + MF_B3_PREFIX}
    try:
        build_mf(_mfbad, _t)
        sys.exit("SELF-TEST FAIL: the drifted mf status accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # bump_snap_row: happy + spent guards (synthetic row)
    import tempfile
    with tempfile.TemporaryDirectory() as td:
        _snap = os.path.join(td, "snap.json")
        open(_snap, "wb").write(b'{"rows_total": 4272, "result": "PASS"}')
        _r36 = ["ART-P06-036", "T", "B", "", "", "REG", SNAP, "JSON",
                "1650", "0" * 64, "186", PREV_ANCHOR, PREV_SESSION,
                "desc" + b3reg.SNAP186_DESC, "VERIFIED", ""]
        _r = bump_snap_row(_r36[:], _snap, _t)
        assert _r[10] == "187" and _r[11] == _t and _r[12] == SESSION \
            and _r[13].endswith(SNAP187_DESC)
        _r36_bad = _r36[:]; _r36_bad[10] = "187"
        try:
            bump_snap_row(_r36_bad, _snap, _t)
            sys.exit("SELF-TEST FAIL: the spent snap bump accepted")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
    # build_registry: two appends on a synthetic registry (placeholder blob)
    with tempfile.TemporaryDirectory() as td3:
        _exd = os.path.join(td3, EXCERPT_DIR)
        os.makedirs(_exd)
        open(os.path.join(_exd, EXCERPT[0]), "wb").write(b"dr\n")
        _ar = [["h"] * 16, [SNAP_ROW] + ["x"] * 15, [REG_TAIL_PREV] + ["x"] * 15]
        _ar2 = build_registry(_ar, _t, blob_base=td3)
        assert len(_ar2) - 1 == 4 and _ar2[-1][0] == SELF_ART \
            and _ar2[-2][0] == EXCERPT_ART and _ar2[-2][10] == "1" \
            and _ar2[-2][7] == "MARKDOWN" and _ar2[-2][15] == EV_ID \
            and _ar2[-1][10] == "1" and _ar2[-1][6] == SCRIPT_REL
    print("SELF-TEST PASS: excerpt renderer deterministic + drifted-source and "
          "fence-unsafe refusals; cargo/selfcheck gate checks over the real "
          "pinned logs; the IT zero-touch face over the real in-repo table; "
          "build_vr follow+two appends and spent refusal; build_sh/bt/pt/evreg "
          "arithmetic; build_ck pointer-move guards with the status kept; "
          "build_mf status-kept notes append + spent/drifted refusals; "
          "bump_snap_row v186->v187 happy+spent; build_registry excerpt+self "
          "two appends")
    return


def tempfile_dir():
    import tempfile
    return tempfile.TemporaryDirectory()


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
