#!/usr/bin/env python3
"""P10-B5 阶段 4 收口批（051/058 归属验证+确认、P10 全阶段收口登记轮；
import p07_register_common + 直系前继 p10_b4_register（B4）在册常量；前继=B4，
前前继=B3，2 跳口径）。

业主 D1-D6 裁决（2026-12-20，读法一）延续；零生产面。本批=方案 §4/§7 阶段 4（收口）：
  A. ISSUE-P06-058 归属确认（P09/P10 配置映射确认项）：getDomain scene 形参编译期
     死值/GetModelRoute 键空间经 P10 harness 缝① 配置注入确认（p10b5_test.go 3 测试，
     p10harness 全包 31/31 PASS 双轮确定性）：
     ①scene 静态串零消费实证——路由表恰好注入 openai_model/so_model 两调用点意图键
     （值=活环回桩），四调用点以 ∉ 键空间的 modelType 调用全部落缺失/必败面
     （GetResult/GetResultNotStream 10132、GetEmbeddingResult 10208、
     GetImagesGenerationsResult 10702）；responsibility 分支 prefix 选中 so_model
     本身是表内键仍 miss——分叉定性=成立；
     ②实际键=modelType 形参（GetResult/GetResultNotStream=调用方入参、
     GetEmbeddingResult=模型名、GetImagesGenerationsResult=modelType），键=modelType
     时四调用点命中（embeddings env 兜底/api-key 首选/双缺 miss 内层三面+images
     modelTransport 透传面+GetResult SSE 全链命中面：message 事件回灌+[DONE] once
     信号+终态 end 无条件+dst_url=路由产物+生产四头装配）；
     ③键空间=上游响应 Data 顶层键（配置驱动开放集，运行时数据面无编译期闭集）；
     ④内层键双面=val[api-key] 命中优先、否则 val[env.Active()]（prod）兜底。
     IT 058 行落注记（col12+col15 耦合，OPEN 维持，处置留业主）。
  B. ISSUE-P06-051 归属验证（P10 可选项：注入多分片敏感消息对照脱敏输出）：经
     harness 全链（真 sensitive_word_repo UniSensitive→uni 桩根路由 DATAMASK 合成
     响应回显 content→聚合掩写映射→逐键 messagesDataMask，隔离合成数据零真实外呼）
     注入合成多分片敏感消息对照脱敏输出（chat_service/p10b5_test.go 1 测试，范围化
     -run 驱动）：多分片消息（混排 text+image_url 与纯 text 两态）全部 text 分片的
     Replace 脱敏结果装箱即弃零写回（asm 0 mapassign 直证与动态实证互证）——脱敏词
     残留于返回 param.Messages 并原样下行（getModelParam 将 params.Messages Marshal
     进模型请求体）；string 分支脱敏写回正常（对照面）；image_url 分片与检测侧不受
     影响（四分片全部检出、聚合映射正确）。影响面=「[]any 多分片消息的 text 分片
     脱敏失效」。IT 051 行落注记（col12+col15 耦合，OPEN 维持，处置留业主）。
  C. P10 全阶段收口：SH/CK/BT/PT 全量同步（P10 批次链 B1 harness 搭建（仓外自检，
     无登记轮）..B2 C+D/057..B3 B 类七处..B4 A 类五方法..B5 本批）；差异披露汇总与
     P11 交付面表述落档 reports/p10_stage_closure.md；凭据面处置终态注记（三结案=
     056/060/061 桩面动态验证完成+两排除=051/058 无凭据牵连归属收口+moonshot 轮换
     业主义务 D2 未完成前禁真连维持）。
  D. 摘录件 validation/run_logs/p10_b5_excerpts.md（ART-P10-0007 EVIDENCE）+
     EV-P10-004 入册（798→799）：轮前独立验证批 p10b5_selfcheck.log（unshare 隔离
     p10harness 31/31+chat_service 范围化 1/1 PASS 双轮确定性）+p10b5_cargo_*
     （双树 gofmt+13 仓库层包 -race+middleware 整包 -race 十轮+裸跑+sweep 35 ok）+
     p10b5_presnap 69 文件零漂移对账（B4 轮 67 文件清单全数续用+B4 脚本+B4 摘录件
     两枚新冻结面）；逐文件 sha256+字节长前置钉扎；信封内终门为 capture_output rc
     断言（成功即丢弃，b62..b65/b2/b3/b4 同口径）。
  E. ART-P10-0007（EVIDENCE）+ART-P10-0008（本脚本 REGISTRATION_SCRIPT）入
     artifact_registry.csv（4272→4274）。
  F. VR +VAL-P10-0007（本轮信封内终门，含 P10 harness 自检）+VAL-P10-0008（051/058
     覆盖面，BEHAVIOR_TEST）+VAL-P06-002 executed_at 跟随 v188。
  G. BT/PT +P10-B5（开批收口同轮）；SH +S-20261219-008（functions_completed=0）；
     CK/MF 指针到 P10-B5（status/current_phase 维持 P10_IN_PROGRESS 无阶段开关）；
     快照 ART-P06-036 v187→v188（4274 行，bump-before-snapshot）。
  零生产面：reconstruction/、go.mod/go.sum 零触碰；IT 仅 051/058 两行两列耦合变更
  （其余 114 行+header 字节同一，8 OPEN 维持）；FP/MM/FM/MT/dep 平面零触碰；EVREG
  仅 +EV-P10-004 单行追加。
  harness 面改动披露（仓外）：p10b5_test.go 新增（3 测试，sha256 见 EV 注记）+
  chat_service/p10b5_test.go 新增（1 测试，chat_service 包内测试文件，不入
  copy_manifest 钉扎契约）+SensitiveUniStub 根路由扩面（content 回显 input+
  input_datamask 可注入+SetInputDatamask；既有路由语义不变）+Stub.serve 日志读取
  耗尽后复位 r.Body（根路由 ParseForm 需要；既有 handler 零影响）+run_selfcheck.sh
  第二段 chat_service 范围化驱动（-run "^TestP10B5"，无 -race：051 全链含 func1
  多协程无同步写披露面（ISSUE-P06-052 同族），生产面 !race 文件隔离同口径）+
  README B5 批披露；生产副本钉扎（copy_manifest 272 文件）零改动。

事务=一次性守卫+严格前置状态断言（含 zero-touch 面 reg==disk 全量前置对账+presnap
逐文件对账+IT 两目标行前置 OPEN/空 resolution 钉扎+其余 114 行 digest 钉扎）+
BaseException 字节回滚+零触碰断言。终门（事务内顺序）：common --self-test→本脚本
--self-test→--verify→裸验证器→双树 gofmt→13 仓库层包 -race 全覆盖→middleware
整包 -race -count=1 十轮 0 race 0 FAIL→裸跑→app 全模块 sweep 无 skip 恰 35 ok
0 FAIL→P10 harness 自检（unshare，SELF-CHECK PASS）。dep 平面零改动，无 p03 实跑。
严禁与 verify/self-test 并发。

Usage: p10_b5_register.py <ANCHOR_ISO8601Z> [--root DIR]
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
import p10_b4_register as b4reg

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])

BATCH = "P10-B5"
TASK = "P10-B5"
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

SCRIPT_REL = "automation/scripts/p10_b5_register.py"
SELF_ART = "ART-P10-0008"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
EXCERPT_DIR = "validation/run_logs"
EXCERPT = ("p10_b5_excerpts.md", "ART-P10-0007", "EV-P10-004")
EXCERPT_ART = EXCERPT[1]
EV_ID = EXCERPT[2]
SESSION = "S-20261219-008"
ANCHOR = "2026-12-20T04:00:00Z"
PREV_SESSION = b4reg.SESSION          # p10_b4_register / P10-B4
PREV_ANCHOR = b4reg.ANCHOR            # 2026-12-20T00:00:00Z
MF_STATUS = "P10_IN_PROGRESS"         # 无阶段开关：status 前后同态
BINARY_ID = b2reg.BINARY_ID
CK_B5_PREFIX = " P10-B5（S-20261219-008）："
MF_B5_PREFIX = " P10 stage-4 closure batch (S-20261219-008, batch P10-B5):"
CK_B4_PREFIX = b4reg.CK_B4_PREFIX
CK_B3_PREFIX = b3reg.CK_B3_PREFIX
CK_B2_PREFIX = b2reg.CK_B2_PREFIX
MF_B4_PREFIX = b4reg.MF_B4_PREFIX
MF_B3_PREFIX = b3reg.MF_B3_PREFIX
MF_B2_PREFIX = b2reg.MF_B2_PREFIX

GOLEGO = b3reg.GOLEGO
APP = b3reg.APP
HARNESS_DIR = b3reg.HARNESS_DIR
P10H = f"{HARNESS_DIR}/p10_harness"
PRESNAP = f"{HARNESS_DIR}/p10b5_presnap/target_files.sha"

REG_ROWS_PRE = 4272
REG_TAIL_PREV = "ART-P10-0006"
FINAL_ROWS = 4274
SH_ROWS_PRE = 229
SH_ROWS_FINAL = 230
VR_ROWS_PRE = 299
VR_ROWS_FINAL = 301
BT_ROWS_PRE = 68
PT_ROWS_PRE = 141
IT_ROWS = 116
EVREG_ROWS_PRE = 798
EVREG_ROWS_FINAL = 799
FP_R06 = 975
FM_BUSINESS_TOTAL = 700
MM_ROWS = 40
MT_ROWS = 40
SNAP_ROWS_PRE = 4272
GO_SUM_LINES = 487
DEP_DIST = b9.DEP_DIST
DEP047_ID = "DEP-047"
EXPECTED_OPEN = b12.EXPECTED_OPEN   # 8 ids, unchanged this round (051/058 annotated, stay OPEN)

P09_SHAPE_ALLOWLIST = b12.P09_SHAPE_ALLOWLIST

B4_ZT_FACES = (
    ("ART-P10-0005", "validation/run_logs/p10_b4_excerpts.md", "1"),
    ("ART-P10-0006", "automation/scripts/p10_b4_register.py", "1"),
)
ZT_CHAIN = b3reg.ZT_CHAIN + B4_ZT_FACES

# --------------------- 摘录源日志身份锚（sha256 + 字节长，前置钉扎） ------------

SRC = {
    "p10b5_selfcheck.log": ("a2828b1d564e3561405fdbcc7ef4630a14cd4986fcf756c83bd0cd5d906aad26", 29945),
    "p10b5_cargo_gofmt.log": ("b93e66a443517e3fa5ebef89e8ec067b5640abf28f5c2d959f115c16ffa9184d", 128),
    "p10b5_cargo_repo13.log": ("232666c206d70e9d0896895f61eb6733e8a54d3facd24cda9bc32db246656f78", 2593),
    "p10b5_cargo_race.log": ("6079ad6ad0a9e61e437884bc78c073de162e01cd13cf5d2eac4c34c533087fda", 791),
    "p10b5_cargo_bare.log": ("e492762fbfecce816cb521dd7f24013541c7fcdf974c22475c9b8831adcd8882", 82),
    "p10b5_cargo_sweep.log": ("f4c837b06bd56dbd4123965076945cd4816eb80988c116c8328f2c3f8618e004", 3750),
    "p10b5_presnap/target_files.sha": ("ae506d5907ec493ca98b6447262b26a3940cf04e88f27f44e23e626adab6f2ab", 7602),
}

B5_TEST_SHA = "d4fe79b3e7d5c581bb0402cbc1bf55c9512400abc4dbb490dd41baa61eb4d563"
B5_CHAT_TEST_SHA = "a020a0966e65b97de4f6f4e10d95a52c9b36eefd3ec15958311479cc36c5df69"

# ----------------------------- 本轮文本 ----------------------------------------

SNAP188_FOLLOW = "；executed_at 跟随 v188 快照（P10-B5 阶段 4 收口 051/058 归属验证登记轮）"
SNAP188_DESC = ("VAL-P06-002 验证记录（v188：P10-B5（S-20261219-008）=ART-P10-0007..0008 新行"
                "（p10_b5_excerpts.md 摘录件 EVIDENCE+本脚本自注册）+EV-P10-004 入 evidence_registry"
                "（798→799）+BT/PT +P10-B5+SH S-20261219-008+CK/MF 指针 P10-B4→P10-B5（status 维持 "
                "P10_IN_PROGRESS）+VR 新增 VAL-P10-0007..0008+IT 051/058 两行注记（col12/col15 耦合，"
                "OPEN 维持）；零生产面、其余 issue 行/FP/MM/FM/MT 零触碰）后最终文件集重生成，行数="
                "4274=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；"
                "语义沿革见 035 v3 描述与 ISSUE-P06-014")

SELF_DESC = ("P10-B5 阶段 4 收口批登记脚本（S-20261219-008）：051/058 归属验证+确认（058 getDomain "
    "scene 死值/键空间经缝① 配置注入双向实证：意图键在场仍 miss+modelType 键命中+内层 api-key/env "
    "双面；051 messagesDataMask 多分片死存储影响面全链注入对照：string 写回对照面+[]any text 分片"
    "死存储残留+检测侧不受影响）+P10 全阶段收口登记（B1..B5 链+差异披露汇总+P11 表述+凭据面终态注记"
    "落档）；IT 仅 051/058 两行注记（OPEN 维持留业主）；p10_b5_excerpts.md+EV-P10-004；import "
    "p07_register_common；ONE-SHOT 守卫+self-test+fresh-copy 复演先行+生产落盘+bump-before-snapshot+"
    "--verify+裸验证器+信封内终门（含 P10 harness 自检）")

VR_VAL_0007 = dict(
    vid="VAL-P10-0007", vtype="UNIT_TEST", scope_type="ARTIFACT", scope_id="ART-P10-0008",
    tname="本轮信封内终门（run_production 实跑）",
    tenv="linux/python3 -I / go1.21.5；真仓直跑实测（事务内终门顺序跑）",
    expect="common/本脚本 self-test rc=0+--verify PASS+裸验证器 PASS+双树 gofmt 净+13 仓库层包 -race "
           "全覆盖 0 FAIL+middleware 整包 -race 十轮 0 race+裸跑+app 全模块 sweep 无 skip 恰 35 ok "
           "0 FAIL+P10 harness 自检 SELF-CHECK PASS（unshare 隔离，p10harness 全包 31/31 含 B5 新增 "
           "3 测试+chat_service 范围化 1/1）",
    actual="零生产面动态验证登记轮：058/051 归属验证 harness 复现（E1 摘录）+IT 051/058 两行注记+"
           "摘录件 ART-P10-0007+EV-P10-004+快照 v188+指针 P10-B4→P10-B5；终门顺序全绿（QIHOO_IDC=prod "
           "进程级，GOTOOLCHAIN=go1.21.5 注入）；轮前独立验证批 p10b5_selfcheck.log+p10b5_cargo_* 逐轮"
           "落盘（E1..E7）",
    ev="EV-P10-004", art="ART-P10-0008",
    notes="实测结果；真仓直跑",
)
VR_VAL_0008 = dict(
    vid="VAL-P10-0008", vtype="BEHAVIOR_TEST", scope_type="ARTIFACT", scope_id="ART-P10-0008",
    tname="051/058 归属验证覆盖面：路由键空间双向实证+多分片死存储全链注入对照",
    tenv="linux/go1.21.5；P10 harness（仓外）unshare 网络命名空间+缝① 配置注入（admin_api/dependency_adr_idc "
         "生产读取链真跑）+环回桩替身；chat_service 范围化驱动（无 -race，052 同族披露面）",
    expect="I058_SceneKeysInertMiss（路由表注入两调用点意图键 openai_model/so_model 值=活桩而四调用点 "
           "∉ 键空间 modelType 全落 10132/10132/10208/10702+responsibility 分支 so_model 表内键仍 miss+"
           "adm 逐调用真跑 5 次+桩零命中）+I058_ModelTypeKeyHit（embeddings env 兜底命中/api-key 首选命中/"
           "内层双缺 miss 10208 三面+images modelTransport 透传）+I058_StreamHit（GetResult SSE 全链："
           "message 回灌+[DONE] once+终态 end+dst_url+四头装配）+I051_DataMaskDeadStoreFlow（string 分支"
           "整段写回对照面+[]any text 分片死存储残留 p10-frag-one/p10-frag-two+image_url 原样+分派互斥"
           "仅 3-3+四分片全检出）全部 PASS",
    actual="3 个 p10harness B5 测试+1 个 chat_service B5 测试全 PASS（p10harness 31/31 双轮确定性+chat "
           "范围化 1/1）；058 分叉定性=成立（scene 静态串零消费，实际键=modelType，键空间=配置驱动开放集）；"
           "051 影响面=「[]any 多分片消息 text 分片脱敏失效」（脱敏词残留原样下行）；全程零真实外呼零真实"
           "凭据（合成数据）",
    ev="EV-P10-004", art="ART-P10-0008",
    notes="实测结果；harness 仓外面（p10b5_test.go 与 chat_service/p10b5_test.go sha256 钉扎于 EV 注记）",
)

CK_B5_NOTE = (" P10-B5（S-20261219-008）：P10 阶段 4 收口批——051/058 归属验证+确认与 P10 全阶段收口"
    "登记轮（业主 D1-D6 裁决延续；零生产面；IT 仅 051/058 两行两列耦合注记，OPEN 维持处置留业主）。"
    "①ISSUE-P06-058 归属确认（P09/P10 配置映射确认项）：getDomain scene 形参编译期死值/GetModelRoute "
    "键空间经 P10 harness 缝① 配置注入确认（p10b5_test.go 3 测试，p10harness 全包 31/31 PASS 双轮确定性；"
    "GetModelRoute 生产链真跑，路由表数据=键空间可注入自由面）：路由表恰好注入 openai_model/so_model 两"
    "调用点意图键（值=活环回桩）而四调用点以 ∉ 键空间的 modelType 调用全部落缺失/必败面（GetResult/"
    "GetResultNotStream 10132+GetEmbeddingResult 10208+GetImagesGenerationsResult 10702），responsibility "
    "分支 prefix 选中 so_model 本身是表内键仍 miss——分叉定性=成立（scene 静态串零消费）；实际键=modelType "
    "形参（GetResult/GetResultNotStream=调用方入参/GetEmbeddingResult=模型名/GetImagesGenerationsResult="
    "modelType），键=modelType 时命中面双向实证（embeddings env 兜底 val[prod]+api-key 首选 val[api-key]"
    "+内层双缺 miss 三面+images modelTransport 透传+GetResult SSE 全链 message 回灌+[DONE] once+终态 end+"
    "dst_url=路由产物+生产四头装配）；键空间=上游响应 Data 顶层键（配置驱动开放集，运行时数据面无编译期"
    "闭集）；重建面按编译行为落码维持不动（头注判 5 在案）。②ISSUE-P06-051 归属验证（P10 可选项）："
    "messagesDataMask 多分片消息 text 分支死存储影响面经 harness 全链注入对照（chat_service/p10b5_test.go "
    "1 测试范围化驱动，真 sensitive repo→uni 桩根路由 DATAMASK 合成响应回显 content→聚合掩写映射→逐键 "
    "messagesDataMask，隔离合成数据零真实外呼）：多分片消息（混排 text+image_url 与纯 text 两态）全部 "
    "text 分片 Replace 脱敏结果装箱即弃零写回（asm 0 mapassign 直证与动态实证互证）——脱敏词残留于返回 "
    "param.Messages 并原样下行（getModelParam 将 params.Messages Marshal 进模型请求体）；string 分支脱敏"
    "写回正常（对照面）；image_url 分片与检测侧不受影响（四分片全部检出、聚合映射正确）。影响面=「[]any "
    "多分片消息的 text 分片脱敏失效」。③P10 全阶段收口：批次链=B1 harness 搭建（阶段 2 仓外自检 9/9，"
    "无登记轮）→B2 C 类三处必败面+D 类路由互斥+057 三档注入→B3 B 类七处桩面→B4 A 类 moonshot 五方法→"
    "B5 本批（051/058）；凭据面处置终态=三结案（ISSUE-P06-056/060/061 桩面动态验证完成：行为包络占位"
    "形态全保留+桩侧捕获对断言+零形态不符）+两排除（051/058 无凭据牵连，归属验证随本批收口）+moonshot "
    "轮换业主义务维持（D2 未完成前严禁真连 api.moonshot.cn）；差异披露汇总与 P11 交付面表述（占位常量"
    "形态/桩替身覆盖折扣 D3/未验证面如实披露）落档 reports/p10_stage_closure.md。④证据：validation/"
    "run_logs/p10_b5_excerpts.md（ART-P10-0007，EV-P10-004）=p10b5_selfcheck.log（unshare 隔离 "
    "p10harness 31/31+chat_service 范围化 1/1 PASS 双轮确定性，护栏出网计数恒 0）+p10b5_cargo_*（双树 "
    "gofmt 0 行+13 仓库层包 -race 全覆盖+middleware 整包 -race 十轮 10 ok 0 race+裸跑 1 ok+app 全模块 "
    "sweep 无 skip 恰 35 ok 0 FAIL）+p10b5_presnap 69 文件零漂移对账（B4 轮 67 文件清单全数续用+B4 脚本+"
    "B4 摘录件两枚新冻结面）。⑤P10 阶段 2/3 harness（仓外）B5 扩展披露：p10b5_test.go 新增（3 测试，"
    "sha256 " + B5_TEST_SHA[:16] + "…）+chat_service/p10b5_test.go 新增（1 测试，sha256 " +
    B5_CHAT_TEST_SHA[:16] + "…，chat_service 包内测试文件，不入 copy_manifest 钉扎契约）+SensitiveUniStub "
    "根路由扩面（content 回显 input+input_datamask 可注入；既有路由语义不变）+Stub.serve 日志读取耗尽后"
    "复位 r.Body（根路由 ParseForm 需要；既有 handler 零影响）+run_selfcheck.sh 第二段 chat_service 范围化"
    "驱动（-run \"^TestP10B5\"，无 -race：051 全链含 func1 多协程无同步写披露面（ISSUE-P06-052 同族），"
    "生产面 !race 文件隔离同口径）+README B5 批披露；生产副本钉扎（copy_manifest 272 文件）零改动。"
    "⑥零生产面：reconstruction/、go.mod/go.sum 零触碰；IT 仅 051/058 两行两列耦合注记（其余 114 行+"
    "header 字节同一；八 OPEN 维持：051/055/056/057/058/060/061/062）；FP/MM/FM/dep 平面零触碰"
    "（functions_completed=0；dep 平面零改动无 p03 实跑）。⑦REG 4272→4274（+ART-P10-0008 自注册+"
    "ART-P10-0007 摘录件）；EVREG 798→799（+EV-P10-004）；VR +VAL-P10-0007（本轮信封内终门含 P10 harness "
    "自检）+VAL-P10-0008（051/058 覆盖面 BEHAVIOR_TEST）+VAL-P06-002 v188 跟随；快照 036 v187→v188"
    "（4274 行 PASS 0 drift，bump-before-snapshot）；BT/PT +P10-B5；SH S-20261219-008；CK/MF 指针 P10-B4"
    "→P10-B5（status/current_phase 维持 P10_IN_PROGRESS 无阶段开关）")

CK_B5_NEXT_PLAN = ("①P10-B5（S-20261219-008）外审复审回传——复审范围=阶段 4 收口批（051/058 归属验证+"
    "确认+全阶段收口登记+ART-P10-0007/0008+EV-P10-004+快照 v188+IT 两行注记）；②P10-B4（S-20261219-007）/"
    "B3（S-20261219-006）/B2（S-20261219-005）外审复审回传仍待；③P09-B65/B64/B63/B62/B61 外审复审回传仍待"
    "（P09 收尾 pending 维持）；④OPEN issues（8：051/055/056/057/058/060/061/062）维持（051/058 已带"
    "「P10 验证完成」注记，状态处置留业主）；⑤P10 阶段 4 收口完成——P11 交付面按 reports/p10_stage_closure.md "
    "披露口径（占位常量形态/桩替身覆盖折扣/未验证面如实披露）推进收尾")

MF_B5_NOTE = (" P10 stage-4 closure batch (S-20261219-008, batch P10-B5): the ownership verification of "
    "ISSUE-P06-051 and the ownership confirmation of ISSUE-P06-058 are done and the whole P10 stage is "
    "closed out, no phase flip (status stays P10_IN_PROGRESS). (1) ISSUE-P06-058: the compile-time dead "
    "scene parameter of getDomain and the GetModelRoute key space were confirmed through the P10 harness "
    "config-injection seam (3 tests; the production GetModelRoute chain runs for real with the route "
    "table as the injectable key-space free face): with exactly the two call-site intent keys "
    "(openai_model/so_model) injected as live loopback targets, all four call sites miss with modelType "
    "values outside the key space (10132/10132/10208/10702), and the responsibility branch still misses "
    "even though its selected prefix so_model IS a table key - the divergence verdict holds (scene "
    "strings are never consumed); the actual key is the modelType argument (caller input / model name / "
    "modelType), the key space is the top-level keys of the upstream response Data (a config-driven open "
    "set), and the inner selection is val[api-key] first, val[env.Active()] (prod) fallback - all "
    "demonstrated bidirectionally, including the GetResult SSE full-chain hit face. (2) ISSUE-P06-051: "
    "the multi-fragment dead-store impact was verified by an end-to-end harness injection (real "
    "sensitive repo -> uni stub root route echoing content -> aggregated mask map -> per-entry "
    "messagesDataMask, synthetic data only): every text fragment of multi-fragment messages has its "
    "Replace result discarded (dead store) - the unmasked words stay in the returned messages and flow "
    "downstream into the model request body; string contents mask correctly (the control face); "
    "image_url fragments and the detection side are unaffected. (3) P10 stage closure: the batch chain "
    "B1 (harness build) .. B2 (C/D/057) .. B3 (B-class seven) .. B4 (A-class moonshot five) .. B5 (this "
    "batch); the credential-plane disposal terminal state = three closed (056/060/061 stub-side dynamic "
    "verification complete) + two excluded (051/058 have no credential involvement) + the moonshot "
    "rotation stays an owner-side obligation (no live connection before D2 completes); the disclosure "
    "summary and the P11 delivery-face wording are filed in reports/p10_stage_closure.md. (4) Evidence: "
    "validation/run_logs/p10_b5_excerpts.md (ART-P10-0007, EV-P10-004); the harness-side B5 extension "
    "is disclosed in the checkpoint note (two new test files, the uni stub root route, the body reset "
    "in serve, the scoped chat_service run without -race per the ISSUE-P06-052 disclosure family); the "
    "production copy pin (copy_manifest 272 files) is unchanged. (5) Zero production face (reconstruction/ "
    "and go.mod/go.sum untouched); the issue_tracker table gains exactly the two annotation rows (051/058, "
    "resolution+updated_at coupled, OPEN kept, the other 114 rows and the header byte-identical); "
    "FP/MM/FM/MT/dependency plane untouched. (6) REG 4272->4274 (+ART-P10-0008 self +ART-P10-0007 "
    "excerpt); EVREG 798->799 (+EV-P10-004); VR +VAL-P10-0007/0008 + VAL-P06-002 v188 follow; snapshot "
    "036 v187->v188 (4274 rows PASS 0 drift, bump-before-snapshot); BT/PT +P10-B5; SH S-20261219-008; "
    "CK/MF pointers P10-B4->P10-B5 with the status kept at P10_IN_PROGRESS (no phase flip).")

SH_ROW_GOAL = "P10-B5 阶段 4 收口批（051/058 归属验证+确认+全阶段收口登记；MOD-022+MOD-033）"
SH_ROW_WORK = ("p10_b5_register.py 生产（ART-P10-0008 自注册，ART-P10-0007 摘录件+EV-P10-004 入册，"
    "快照 v188@4274 行 0 drift，锚点 {T}，零生产面：reconstruction/、go.mod/go.sum 零触碰，IT 仅 051/058 "
    "两行注记）；058 归属确认（scene 死值/键空间双向实证）+051 归属验证（多分片死存储全链注入对照）+"
    "P10 全阶段收口（B1..B5 链+凭据面终态+P11 表述落档 reports/p10_stage_closure.md）+指针 P10-B4→P10-B5"
    "（status 维持 P10_IN_PROGRESS）；终门在信封内顺序跑全绿（含 P10 harness 自检）")
SH_ROW_ARTS = ("ART-P10-0008（本脚本 REGISTRATION_SCRIPT）；ART-P10-0007（摘录件 EVIDENCE）；"
    "EV-P10-004（evidence_registry）；reports/p10_stage_closure.md（收口披露，未入 REG）")
SH_ROW_NOTES = ("业主 D1-D6 裁决延续；058 分叉定性=成立（scene 零消费/键=modelType/键空间=配置驱动"
    "开放集/内层 api-key→env 兜底）；051 影响面=「[]any 多分片 text 分片脱敏失效」（残留原样下行）；"
    "两行注记 OPEN 维持处置留业主；凭据面终态=三结案+两排除+moonshot 轮换业主义务；harness 仓外扩展"
    "披露（两测试文件+uni 根路由+serve body 复位+chat 范围化无 -race）；指针平移无阶段开关")
BT_NAME = ("P10 阶段 4 收口批：051 归属验证+058 归属确认+P10 全阶段收口登记")
BT_STRATEGY = ("收口登记轮：058 经缝① 配置注入双向实证（意图键在场仍 miss+modelType 键命中+内层 "
    "api-key/env 双面+GetResult SSE 命中面）；051 经全链注入对照（string 写回对照面+[]any text 分片"
    "死存储残留+检测侧不受影响）；P10 批次链 B1..B5 汇总+差异披露汇总+P11 表述+凭据面终态落档；IT 仅 "
    "051/058 两行注记 OPEN 维持；零生产面；指针平移无阶段开关")
BT_INPUTS = ("业主 D1-D6 裁决（2026-12-20）；reports/p10_credentials_disposal_plan.md §7（051/058 行与"
    "阶段 4 定义）；ISSUE-P06-051/058 登记原文；P10 阶段 2/3 harness（p10_harness，e60e3d4 钉扎副本）；"
    "openai_model_repo/repo_result.go getDomain 头注判 5+chat_service service_sensitive.go 死存储注记；"
    "p10b5_selfcheck.log+p10b5_cargo_*+p10b5_presnap")
BT_OUTPUTS = ("validation/run_logs/p10_b5_excerpts.md(ART-P10-0007);EV-P10-004;ART-P10-0008;"
    "reports/p10_stage_closure.md;快照 036 v188(4274 行);VR VAL-P10-0007/0008;IT 051/058 注记;"
    "BT/PT/SH/CK/MF 同步")
BT_CRITERIA = ("058 四调用点 miss/命中双向实证+051 死存储影响面复现（测试全 PASS）；051/058 结论证据"
    "充分（不足处标 unknown——键空间生产值域=运行时数据面如实标注）；IT 116 行仅两行两列耦合；REG 4272→"
    "4274；EVREG 798→799；快照 v188 4274 行 PASS 0 drift；终门（含 P10 harness 自检）信封内全绿；收口后 "
    "--verify+裸验证器+ONE-SHOT 拒绝")
BT_NOTE = ("；P10-B5 阶段 4 收口批（S-20261219-008）：开批+收口同轮；module=MOD-022+MOD-033（openai 路由面+"
    "chat_service 脱敏链）；P10 批次链 B1..B5 随本批收口；快照 036 v187→v188")
PT_B5_DESC = ("①058 归属确认：scene 死值/键空间经缝① 双向实证（意图键在场仍 miss+modelType 命中+内层"
    "api-key/env 双面+responsibility 分支+GetResult SSE 命中面）。②051 归属验证：多分片死存储影响面全链"
    "注入对照（string 对照面+[]any 残留+image_url 原样+检测侧不受影响）。③P10 全阶段收口：B1..B5 链汇总+"
    "差异披露汇总+P11 表述+凭据面终态（三结案+两排除+moonshot 业主义务）落档。④登记：摘录件+EV-P10-004+"
    "REG/快照/BT/PT/SH/CK/MF 同步（IT 两行注记）。⑤零生产面；终门信封内顺序跑（含 P10 harness 自检）")
PT_B5_CRITERIA = ("058/051 测试全 PASS 且结论证据充分（不足处标 unknown）；IT 仅两行两列耦合；REG 4274 行；"
    "快照 v188 4274 行 PASS 0 drift；终门全绿（含 P10 harness 自检 SELF-CHECK PASS）")
PT_B5_NOTE = ("；P10-B5 阶段 4 收口批（S-20261219-008）：开批收口同轮；051/058 状态 OPEN 维持处置留业主；"
    "P11 交付面披露口径=reports/p10_stage_closure.md")

EV_CLAIM = ("P10-B5（S-20261219-008）轮前独立验证批落盘（阶段 4 收口批终门决定性证据）——P10 harness "
    "端到端自检（unshare 网络命名空间 OS 级无网+出网护栏计数恒 0+拷贝钉扎 manifest 272 文件对账+§12 预扫 "
    "0 命中）p10harness 全包 31/31 PASS 双轮确定性（含 B5 新增 3 测试：058 意图键在场仍 miss 四面+"
    "responsibility 分支/modelType 键命中三面/GetResult SSE 全链命中）+chat_service 范围化 1/1（051 全链"
    "注入对照：string 写回+[]any 死存储残留+检测侧不受影响）；复跑批 p10b5_cargo_*（双树 gofmt 0 行+13 "
    "仓库层包 -race 全覆盖 13/13 rc=0+middleware 整包 -race 十轮 10 ok 0 race+裸跑 1 ok+app 全模块 sweep "
    "无 skip 恰 35 ok 0 FAIL）于本轮预字节面逐轮落盘；p10b5_presnap 69 文件零漂移对账清单；信封内终门另以 "
    "rc=0+OK 断言顺序复跑")
EV_LOC = ("p10b5_selfcheck.log;p10b5_cargo_gofmt.log;p10b5_cargo_repo13.log;p10b5_cargo_race.log;"
    "p10b5_cargo_bare.log;p10b5_cargo_sweep.log;p10b5_presnap/target_files.sha")
EV_NOTES = ("源日志在仓库外 /home/bas/tpg-harness；摘录件逐段带 source+sha256+字节对账锚；摘录件由 "
    "p10_b5_register.py 事务内确定性生成（源 sha256 前置钉扎），预演与生产渲染字节一致；信封内终门"
    "（含 P10 harness 自检）为 capture_output 捕获 rc 断言、成功即丢弃（b62..b65/b2/b3/b4 同口径），在盘"
    "决定性证据=本复跑批逐轮落盘；harness 面改动披露：p10b5_test.go 新增（3 测试，sha256 " + B5_TEST_SHA +
    "），chat_service/p10b5_test.go 新增（1 测试，sha256 " + B5_CHAT_TEST_SHA + "，chat_service 包内测试"
    "文件，不入 copy_manifest 钉扎契约），SensitiveUniStub 根路由扩面（content 回显 input+input_datamask "
    "可注入+SetInputDatamask）+Stub.serve 日志读取耗尽后复位 r.Body（根路由 ParseForm 需要；既有 handler "
    "零影响）+run_selfcheck.sh 第二段 chat_service 范围化驱动（-run \"^TestP10B5\"，无 -race：051 全链含 "
    "func1 多协程无同步写披露面（ISSUE-P06-052 同族），生产面 !race 文件隔离同口径）+README 同步扩展，"
    "生产副本钉扎 manifest 272 文件零改动")
EXCERPT_DESC = ("P10-B5 轮前独立验证批摘录（EV-P10-004）：P10 harness 自检 p10harness 31/31+chat_service "
    "范围化 1/1 PASS（含 B5 新增 4 测试）+双树 gofmt 0 行+13 仓库层包 -race 全覆盖+middleware 整包 -race "
    "十轮+裸跑+app 全模块 sweep 恰 35 ok 0 FAIL+presnap 69 文件零漂移清单（7 段 7 文件，sha256 逐文件"
    "钉扎）；由 p10_b5_register.py 事务内确定性生成")
GEN_NOTE = ("由 P10-B5 登记轮 p10_b5_register.py（S-20261219-008）在登记事务内确定性生成；"
    "源日志仍在仓库外，sha256 为其身份锚；预演副本与真仓生产对本件的渲染字节一致")

B5_INTRO = (
    "- 背景：P10-B5=P10 阶段 4 收口批（业主 D1-D6 裁决 2026-12-20 延续；无阶段开关）：ISSUE-P06-058 "
    "归属确认（getDomain scene 死值/GetModelRoute 键空间经缝① 配置注入双向实证）+ISSUE-P06-051 归属验证"
    "（messagesDataMask 多分片死存储影响面全链注入对照）+P10 全阶段收口登记（批次链 B1..B5+差异披露汇总+"
    "凭据面终态）；零生产面、IT 仅 051/058 两行两列耦合注记（OPEN 维持处置留业主）。",
    "- 本件=本轮轮前独立验证批（p10b5_selfcheck.log+p10b5_cargo_*）+presnap 的决定性摘录：终门全部"
    "声称（P10 harness 自检+双树 gofmt+13 仓库层包 -race 全覆盖+middleware 整包 -race 十轮+裸跑+全"
    "模块 sweep）于本轮预字节面逐轮落盘；信封内终门为 capture_output rc 断言（成功即丢弃，b62..b65/b2/"
    "b3/b4 同口径），在盘决定性证据=本批逐轮原始输出。",
    "- 摘录规则：整文件逐字节原文引用、无增删改写；每段给出源路径+sha256+字节数对账锚。",
    "- 轮次：P10-B5（S-20261219-008；登记脚本 p10_b5_register.py ART-P10-0008）。",
    "- " + GEN_NOTE,
)

B5_ENTRIES = (
    ("E1", "P10 harness 自检（unshare 隔离，含 B5 新增 4 测试）",
     "p10harness 全包 31/31 PASS+chat_service 范围化 1/1 PASS+§12 预扫 0 命中+manifest 272 文件对账 OK+"
     "出网护栏计数恒 0（guards 聚合）——058/051 归属验证动态面的决定性证据（各测试逐项断言见 --- PASS "
     "行与断言面）",
     (("p10b5_selfcheck.log", "p10b5_selfcheck.log"),),
     "unshare 网络命名空间 OS 级无网；GOTOOLCHAIN=go1.21.5+QIHOO_IDC=prod 脚本注入；chat_service 段无 "
     "-race（052 同族披露面，生产面 !race 口径同）"),
    ("E2", "双树 gofmt（cargo）",
     "go-lego/app 双树 gofmt -l 输出 0 行+双 rc=0——终门 gofmt 声称的在盘证据",
     (("p10b5_cargo_gofmt.log", "p10b5_cargo_gofmt.log"),), ""),
    ("E3", "13 仓库层包 -race 全覆盖（cargo）",
     "13 包逐包 -race -count=1：13/13 rc=0、0 FAIL、0 DATA RACE",
     (("p10b5_cargo_repo13.log", "p10b5_cargo_repo13.log"),),
     "GOTOOLCHAIN=go1.21.5 注入+QIHOO_IDC=prod 进程级"),
    ("E4", "middleware 整包 -race 十轮（cargo）",
     "10 轮逐轮落盘 10 ok 0 race 0 FAIL",
     (("p10b5_cargo_race.log", "p10b5_cargo_race.log"),), ""),
    ("E5", "middleware 裸跑（cargo）",
     "裸跑 1 ok rc=0",
     (("p10b5_cargo_bare.log", "p10b5_cargo_bare.log"),), ""),
    ("E6", "app 全模块 sweep（cargo）",
     "无 skip 恰 35 ok 0 FAIL——全模块 sweep 终门声称的独立重证",
     (("p10b5_cargo_sweep.log", "p10b5_cargo_sweep.log"),), ""),
    ("E7", "零生产漂移对证（presnap）",
     "本轮 zero-touch 面（生产树+登记非变更面+既有脚本/摘录件）69 文件逐文件 sha256 清单——复跑批与"
     "本轮终字节面的零生产漂移对证锚（run_production 前置逐文件对账；本轮变更面=REG/EVREG/VR/SNAP/"
     "SH/CK/MF/BT/PT+IT 051/058 两行+新摘录件+本脚本+reports/p10_stage_closure.md，均不入清单；B4 轮 "
     "67 文件清单全数续用+B4 脚本+B4 摘录件两枚新冻结面）",
     (("p10b5_presnap/target_files.sha", "p10b5_presnap/target_files.sha"),), ""),
)

# --------------------------- IT 051/058 注记面 ---------------------------------

IT_TARGETS = ("ISSUE-P06-051", "ISSUE-P06-058")
IT_PRE_UPDATED = {
    "ISSUE-P06-051": "2026-11-28T14:17:32Z",
    "ISSUE-P06-058": "2026-11-30T08:17:08Z",
}
IT_PRE_DIGESTS = {
    "header": "4e83c11a0f97a11aafc36bb7d65a5b3c4b56fe15c6c5836efebd76f8452e08fa",
    "other114": "7fe884a24fe2eac0e7ef52dc0da915b9006cea06aa8adf00165be122e0cc8339",
    "keep:ISSUE-P06-051": "ef6c24b632f9d3f9554ad42119f114931cff037dddbac575a2f8ca66b5a7fdbb",
    "keep:ISSUE-P06-058": "cd1f6fb3941024ad7f929711516053598734027fe4d2928b09050076f2281c35",
}

IT_051_RES = ("【S-20261219-008 P10 验证完成注记】P10-B5 阶段 4 收口批（锚点 2026-12-20T04:00:00Z）：本 "
    "issue 的 P10 可选验证项（注入多分片敏感消息对照脱敏输出）已按方案 §7 经 P10 harness 全链完成（隔离"
    "合成数据零真实外呼；chat_service processSensitiveInput data_mask 全链：真 sensitive_word_repo "
    "UniSensitive→uni 桩根路由 DATAMASK 合成响应回显 content→聚合掩写映射→逐键 messagesDataMask）。影响面"
    "实证：①多分片消息（混排 text+image_url 与纯 text 两态）全部 text 分片的 Replace 脱敏结果装箱即弃零"
    "写回（asm 0xe1f6f7 convTstring 后 0 mapassign 直证与动态实证互证）——脱敏词残留于返回 param.Messages "
    "并原样下行（getModelParam 将 params.Messages Marshal 进模型请求体）；②string 分支脱敏写回正常"
    "（对照面）；③image_url 分片与检测侧不受影响（四分片全部检出、聚合掩写映射正确）。复现面=p10harness "
    "chat_service 注入测试 I051_DataMaskDeadStoreFlow。状态维持 OPEN，处置（修正死存储或登记接受残留行为）"
    "留业主")

IT_058_RES = ("【S-20261219-008 P10 验证完成注记】P10-B5 阶段 4 收口批（锚点 2026-12-20T04:00:00Z）：本 "
    "issue 的 P09/P10 配置映射确认项已按方案 §7 经 P10 harness 缝① 配置注入完成（GetModelRoute 生产链真跑，"
    "adm 桩路由表数据=键空间可注入自由面）。①scene 静态串零消费实证：路由表恰好注入 openai_model/so_model "
    "两调用点意图键（值=活环回桩），四调用点以 ∉ 键空间的 modelType 调用全部落缺失/必败面（GetResult/"
    "GetResultNotStream 10132/GetEmbeddingResult 10208/GetImagesGenerationsResult 10702）；responsibility "
    "分支 prefix 选中 so_model 本身是表内键仍 miss——分叉定性=成立（意图=按 scene 分组路由，实际=按 "
    "modelType 键路由）。②实际键=modelType 形参（GetResult/GetResultNotStream=调用方入参/GetEmbeddingResult="
    "模型名/GetImagesGenerationsResult=modelType），键=modelType 时命中面双向实证（embeddings env 兜底 "
    "val[prod]+api-key 首选 val[api-key]+内层双缺 miss 三面+GetResult SSE 全链）。③键空间=上游响应 Data "
    "顶层键（配置驱动开放集，运行时数据面无编译期闭集——生产配置值域未穷举，unknown 如实标注）。④内层键"
    "双面=val[api-key] 命中优先、否则 val[env.Active()]（prod）兜底、双缺路由缺失。⑤重建面按编译行为落码"
    "维持不动（scene 形参按 DWARF 原型保留、路由按 modelType；repo_result.go 头注判 5 在案）。状态维持 "
    "OPEN，处置（路由语义裁定/上游配置对齐）留业主")


def _jdig(obj):
    return hashlib.sha256(json.dumps(obj, ensure_ascii=False,
                                     separators=(",", ":")).encode()).hexdigest()


def _it_pre_digests(it_rows):
    hdr, body = it_rows[0], it_rows[1:]
    other = [r for r in body if r[0] not in IT_TARGETS]
    tgts = {r[0]: r for r in body if r[0] in IT_TARGETS}
    keeps = {t: (_jdig([r[i] for i in list(range(0, 8)) + [9, 10, 11, 13, 14]])
                 if (r := tgts.get(t)) else None) for t in IT_TARGETS}
    return _jdig(hdr), _jdig(other), keeps, tgts, other


def _it_face(it_rows, fail, post=False):
    """IT pins. Pre: both target rows OPEN with empty resolution/closed_at at the
    pinned updated_at values; the other 114 rows + header digest-pinned; the OPEN
    set is the unchanged 8-id list. Post: both targets still OPEN with their
    annotations in the resolution column and updated_at at the anchor; the
    keep-digests and the other rows unchanged."""
    if len(it_rows) - 1 != IT_ROWS or not it_rows:
        fail.append(f"issue_tracker rows {len(it_rows) - 1} != {IT_ROWS}")
        return
    hdr, oth, keeps, tgts, other = _it_pre_digests(it_rows)
    if hdr != IT_PRE_DIGESTS["header"]:
        fail.append("issue_tracker header drifted")
    if oth != IT_PRE_DIGESTS["other114"]:
        fail.append("issue_tracker other 114 rows drifted")
    if len(other) != IT_ROWS - len(IT_TARGETS):
        fail.append(f"issue_tracker non-target rows {len(other)} != {IT_ROWS - len(IT_TARGETS)}")
    for tgt in IT_TARGETS:
        r = tgts.get(tgt)
        if r is None:
            fail.append(f"{tgt} missing")
            continue
        if keeps[tgt] != IT_PRE_DIGESTS[f"keep:{tgt}"]:
            fail.append(f"{tgt} non-changing columns drifted")
        res = r[12] or ""
        if post:
            want = IT_051_RES if tgt == "ISSUE-P06-051" else IT_058_RES
            if r[8] != "OPEN":
                fail.append(f"{tgt} not OPEN (annotation must not close)")
            if res != want:
                fail.append(f"{tgt} resolution drifted from the annotation text")
            if "【S-20261219-008 P10 验证完成注记】" not in res:
                fail.append(f"{tgt} annotation marker missing")
            if r[15] != ANCHOR:
                fail.append(f"{tgt} updated_at not at anchor")
            if r[16] != "":
                fail.append(f"{tgt} closed_at not empty (must stay OPEN)")
        else:
            if r[8] != "OPEN":
                fail.append(f"{tgt} not at the OPEN pre-state")
            if res != "" or r[16] != "":
                fail.append(f"{tgt} resolution/closed_at not empty pre-state")
            if r[15] != IT_PRE_UPDATED[tgt]:
                fail.append(f"{tgt} updated_at drifted off the pre-state")
    opens = sorted(r[0] for r in it_rows[1:] if r[8] == "OPEN")
    if opens != sorted(EXPECTED_OPEN):
        fail.append(f"issue_tracker OPEN set {len(opens)} ids != the 8-id list")


def build_it(it_rows, T):
    out = [r[:] for r in it_rows]
    for tgt, res in ((IT_TARGETS[0], IT_051_RES), (IT_TARGETS[1], IT_058_RES)):
        i = common.find_row(out, 0, tgt, f"it-{tgt}")
        r = out[i]
        if r[8] != "OPEN" or (r[12] or "") != "" or r[16] != "":
            sys.exit(f"PRE-WRITE REFUSAL: it-{tgt}: not at the OPEN/empty-resolution pre-state")
        if r[15] != IT_PRE_UPDATED[tgt]:
            sys.exit(f"PRE-WRITE REFUSAL: it-{tgt}: updated_at drifted off the pre-state")
        r[12] = res
        r[15] = T
    fail = []
    _it_face(out, fail, post=True)
    if fail:
        sys.exit("PRE-WRITE REFUSAL: issue_tracker build check: " + "; ".join(fail))
    return out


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
    32 PASS 0 FAIL with the 8 B2 + 6 B3 + 5 B4 + 3 B5-harness + 1 B5-chat tests
    present / egress aggregate 0 / two ok lines / SELF-CHECK: PASS — checked,
    not asserted blind."""
    raw = open(f"{HARNESS_DIR}/p10b5_selfcheck.log", encoding="utf-8").read()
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
    b5s = [l for l in p if l.startswith("--- PASS: TestP10B5_I058")]
    b5c = [l for l in p if l.startswith("--- PASS: TestP10B5_I051")]
    if (len(p), len(f), len(b2), len(b3), len(b4), len(b5s), len(b5c)) != \
            (32, 0, 8, 6, 5, 3, 1):
        sys.exit(f"PRECONDITION REFUSAL: selfcheck log shape wrong "
                 f"(PASS={len(p)} FAIL={len(f)} B2={len(b2)} B3={len(b3)} B4={len(b4)} "
                 f"B5h={len(b5s)} B5c={len(b5c)}, want 32/0/8/6/5/3/1)")
    oks = [l for l in lines if l.startswith("ok  \t")]
    if len(oks) != 2:
        sys.exit(f"PRECONDITION REFUSAL: selfcheck log ok-line count {len(oks)} != 2 "
                 "(p10harness + chat_service)")
    agg = [l for l in lines if "egress_attempts=0" in l]
    if not agg:
        sys.exit("PRECONDITION REFUSAL: selfcheck log lacks the egress aggregate line")


def cargo_gate_checks():
    """Same shape gates as b12/b2/b3/b4, on the p10b5 log set."""
    def _lines(name):
        return open(f"{HARNESS_DIR}/{name}", encoding="utf-8").read().splitlines()
    gfmt = _lines("p10b5_cargo_gofmt.log")
    g_rc = [l for l in gfmt if l == "rc=0"]
    g_go = [l for l in gfmt if l.endswith(".go")]
    if (len(g_rc), len(g_go)) != (2, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo gofmt log shape wrong "
                 f"(rc0={len(g_rc)} go-lines={len(g_go)}, want 2/0)")
    r13 = _lines("p10b5_cargo_repo13.log")
    m13 = [l for l in r13 if l.startswith("=== cargo repo13")]
    o13 = [l for l in r13 if l.startswith("ok ")]
    rc13 = [l for l in r13 if l == "rc=0"]
    bad13 = [l for l in r13 if "FAIL" in l or "DATA RACE" in l]
    if (len(m13), len(o13), len(rc13), len(bad13)) != (13, 13, 13, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo repo13 log shape wrong "
                 f"(pkgs={len(m13)} ok={len(o13)} rc0={len(rc13)} bad={len(bad13)}, "
                 f"want 13/13/13/0)")
    race = _lines("p10b5_cargo_race.log")
    oks = [l for l in race if l.startswith("ok ")]
    rcs = [l for l in race if l == "rc=0"]
    marks = [l for l in race if l.startswith("=== cargo -race round")]
    bad = [l for l in race if "FAIL" in l or "DATA RACE" in l]
    if (len(oks), len(rcs), len(marks), len(bad)) != (10, 10, 10, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo race log shape wrong "
                 f"(ok={len(oks)} rc0={len(rcs)} rounds={len(marks)} bad={len(bad)}, "
                 f"want 10/10/10/0)")
    bare = _lines("p10b5_cargo_bare.log")
    b_ok = [l for l in bare if l.startswith("ok ")]
    b_rc = [l for l in bare if l == "rc=0"]
    b_bad = [l for l in bare if "FAIL" in l]
    if (len(b_ok), len(b_rc), len(b_bad)) != (1, 1, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo bare log shape wrong "
                 f"(ok={len(b_ok)} rc0={len(b_rc)} bad={len(b_bad)}, want 1/1/0)")
    sweep = _lines("p10b5_cargo_sweep.log")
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


# --------------------------- builders -----------------------------------------

def build_registry(ar0, T, blob_base=None):
    """Appends the excerpt row (ART-P10-0007) then the self-row (ART-P10-0008)."""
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
        related="ART-P07-0048;ART-P10-0006"), "append-self")
    return rows


def build_evreg(ev_rows, T):
    row = [EV_ID, "", "", "RUN_LOG_EXCERPT", "E3", HARNESS_DIR, EV_LOC,
           EXCERPT[1], EV_CLAIM, "A", "VERIFIED", T, EV_NOTES]
    return common.append_row(ev_rows, row, "EV-P10-003", "append-ev")


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i = common.find_row(out, 0, "VAL-P06-002", "vr-follow")
    if out[i][14] != T:
        if out[i][14] != PREV_ANCHOR:
            sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 executed_at drifted")
        out[i][14] = T
    if SNAP188_FOLLOW in (out[i][15] or ""):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v188 marker already present")
    if not (out[i][15] or "").endswith(b4reg.SNAP187_FOLLOW):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 note tail drifted (want v187 follow)")
    out[i][15] = out[i][15] + SNAP188_FOLLOW
    for d in (VR_VAL_0007, VR_VAL_0008):
        row = [d["vid"], d["vtype"], d["scope_type"], d["scope_id"], d["tname"],
               d["tenv"], BINARY_ID, "-", d["expect"], d["actual"], "PASS", "-",
               d["ev"], d["art"], T, d["notes"]]
        out = common.append_row(out, row, None, f"append-{d['vid']}")
    return out


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-19", SH_ROW_GOAL, "P10", BATCH, "-", SH_ROW_WORK.replace("{T}", T),
           SH_ROW_ARTS, "0", "0", "0", "tracking/session/session_checkpoint.json",
           CK_B5_NEXT_PLAN, SH_ROW_NOTES]
    return common.append_row(sh_rows, row, PREV_SESSION, "append-sh")


def build_pt(pt_rows, T):
    row = [BATCH, "P10", BT_NAME, PT_B5_DESC, "P10-B4", "P1_HIGH", "COMPLETED",
           "AI", BATCH, BT_INPUTS, BT_OUTPUTS, PT_B5_CRITERIA, T, T, PT_B5_NOTE]
    return common.append_row(pt_rows, row, "P10-B4", "append-pt")


def build_bt(bt_rows):
    row = [BATCH, "MOD-022", BT_NAME, BT_STRATEGY, "", "0", "P1_HIGH", "P10-B4",
           "2", "2", "COMPLETED", SESSION, BT_INPUTS, BT_OUTPUTS, BT_CRITERIA,
           BT_NOTE]
    return common.append_row(bt_rows, row, "P10-B4", "append-bt")


def build_ck(c, T):
    new_c = common.checkpoint_update(
        c,
        {"status": MF_STATUS, "current_phase": MF_STATUS, "current_batch_id": BATCH,
         "last_session_id": SESSION, "last_completed_task_id": BATCH,
         "last_checkpoint_time": T, "next_session_plan": CK_B5_NEXT_PLAN},
        want={"status": MF_STATUS, "current_phase": MF_STATUS,
              "current_batch_id": "P10-B4", "current_module_id": "MOD-011",
              "last_completed_task_id": "P10-B4",
              "last_checkpoint_time": PREV_ANCHOR, "last_session_id": PREV_SESSION},
        notes_append=CK_B5_NOTE, notes_spent_marker=CK_B5_PREFIX,
        notes_guard_prefix=CK_B4_PREFIX, tag="ck-b5")
    if new_c["open_issue_ids"] != EXPECTED_OPEN:
        sys.exit("FATAL: checkpoint open_issue_ids post-state drifted (want the unchanged 8-id list)")
    if CK_B4_PREFIX not in new_c["notes"] or CK_B3_PREFIX not in new_c["notes"]:
        sys.exit("FATAL: checkpoint 2-hop history broken in the built notes")
    return new_c


def build_mf(m, T):
    """No phase flip: the status field is unchanged this round; the notes gain
    exactly one appended paragraph with the usual spent/history guards."""
    if m.get("status") != MF_STATUS:
        sys.exit(f"PRE-WRITE REFUSAL: mf-b5: manifest status {m.get('status')!r} "
                 f"!= {MF_STATUS!r}")
    if m.get("binary_id") != BINARY_ID:
        sys.exit("PRE-WRITE REFUSAL: mf-b5: manifest binary_id drifted")
    notes = m.get("notes", "")
    if MF_B5_PREFIX in notes:
        sys.exit("PRE-WRITE REFUSAL: mf-b5: manifest paragraph already present")
    if MF_B4_PREFIX not in notes or MF_B3_PREFIX not in notes:
        sys.exit("PRE-WRITE REFUSAL: mf-b5: manifest history paragraph missing")
    new_m = dict(m)
    new_m["notes"] = notes + MF_B5_NOTE
    return new_m


def bump_snap_row(r36, snap_path, T):
    if r36[10] != "187" or (r36[13] or "").endswith(SNAP188_DESC) \
            or r36[11] != PREV_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: {SNAP_ROW} not at the v187 pre-state")
    r = r36[:]
    r[8] = str(os.path.getsize(snap_path))
    r[9] = hashlib.sha256(open(snap_path, "rb").read()).hexdigest()
    r[10] = "188"
    r[11] = T
    r[12] = SESSION
    r[13] = r[13] + SNAP188_DESC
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
                 f"P10-B5 anchor {ANCHOR}")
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
    if byid.get(SNAP_ROW) is not None and byid[SNAP_ROW][10] == "188":
        hits.append("artifact_registry: ART-P06-036 already at v188")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_B5_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: the P10-B5 paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_B5_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: the P10-B5 paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-20:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    if any(r and r[0] in ("VAL-P10-0007", "VAL-P10-0008") for r in _vr0[1:]):
        hits.append("validation_results: VAL-P10-0007/0008 row already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP188_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v188 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0 = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0, 16, "batch_tasks(guard)")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        hits.append("batch_tasks: P10-B5 row already present")
    _pt0 = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0, 15, "project_tasks(guard)")
    if any(r and r[0] == BATCH for r in _pt0[1:]):
        hits.append("project_tasks: P10-B5 row already present")
    if os.path.exists(f"{ROOT}/{EXCERPT_DIR}/{EXCERPT[0]}"):
        hits.append(f"excerpt file already present: {EXCERPT_DIR}/{EXCERPT[0]}")
    _ev0 = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(_ev0, 13, "evidence_registry(guard)")
    if any(r and r[0] == EV_ID for r in _ev0[1:]):
        hits.append("evidence_registry: EV-P10-004 row already present")
    _it0 = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(_it0, 17, "issue_tracker(guard)")
    _itfail0 = []
    _it_face(_it0, _itfail0)
    if _itfail0:
        sys.exit("PRECONDITION REFUSAL: issue_tracker drifted: " + "; ".join(_itfail0))
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != MF_STATUS \
            or _ck0.get("current_phase") != MF_STATUS \
            or _ck0.get("current_batch_id") != "P10-B4" \
            or _ck0.get("current_module_id") != "MOD-011" \
            or _ck0.get("last_completed_task_id") != "P10-B4" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-B4 state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the B4 base")
    if _ck0.get("next_session_plan") != b4reg.CK_B4_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    _ckn = _ck0.get("notes", "")
    if CK_B5_PREFIX in _ckn or CK_B4_PREFIX not in _ckn \
            or CK_B3_PREFIX not in _ckn:
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted (2-hop chain)")
    if _ck0.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit("PRECONDITION REFUSAL: checkpoint open_issue_ids drifted "
                 "(want the unchanged 8-id list)")
    if _mf0.get("status") != MF_STATUS or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    _mfn = _mf0.get("notes", "")
    if MF_B5_PREFIX in _mfn or MF_B4_PREFIX not in _mfn \
            or MF_B3_PREFIX not in _mfn:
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
            or _vr0[-1][0] != "VAL-P10-0006":
        sys.exit("PRECONDITION REFUSAL: validation_results rows/tail drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(b4reg.SNAP187_FOLLOW) \
            or b3reg.SNAP186_FOLLOW not in _v2m[0][15]:
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v187 tail state")
    r036 = byid.get(SNAP_ROW)
    if r036 is None or r036[10] != "187" \
            or not (r036[13] or "").endswith(b4reg.SNAP187_DESC):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v187 pin")
    snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if snap0.get("rows_total") != SNAP_ROWS_PRE or snap0.get("result") != "PASS" \
            or snap0.get("executed_at") != r036[11] or r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_ev0) - 1 != EVREG_ROWS_PRE or not _ev0 or not _ev0[-1] \
            or _ev0[-1][0] != "EV-P10-003":
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: session_history rows/tail drifted")
    if len(_bt0) - 1 != BT_ROWS_PRE or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != "P10-B4" or _bt0[-1][10] != "COMPLETED":
        sys.exit("PRECONDITION REFUSAL: batch_tasks tail drifted")
    _pt_rows = len(_pt0) - 1
    if _pt_rows != PT_ROWS_PRE or not _pt0 or not _pt0[-1] \
            or _pt0[-1][0] != "P10-B4":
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
                 "— the disk plane must equal the B4 terminal byte-for-byte")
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
    new_it = build_it(_it0, T)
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
        CK_B5_NOTE, MF_B5_NOTE, SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES, SH_ROW_ARTS, CK_B5_NEXT_PLAN, SNAP188_FOLLOW, SNAP188_DESC,
        SELF_DESC, BT_NAME, BT_STRATEGY, BT_INPUTS, BT_OUTPUTS, BT_CRITERIA,
        BT_NOTE, PT_B5_DESC, PT_B5_CRITERIA, PT_B5_NOTE, EV_CLAIM, EV_LOC,
        EXCERPT_DESC, GEN_NOTE, EV_NOTES, IT_051_RES, IT_058_RES,
        VR_VAL_0007["tname"], VR_VAL_0007["tenv"], VR_VAL_0007["expect"],
        VR_VAL_0007["actual"], VR_VAL_0007["notes"],
        VR_VAL_0008["tname"], VR_VAL_0008["tenv"], VR_VAL_0008["expect"],
        VR_VAL_0008["actual"], VR_VAL_0008["notes"],
        *(B5_INTRO),
        *(x[1] + x[2] + x[4] for x in B5_ENTRIES))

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
             "automation/scripts/p10_b4_register.py",
             SCRIPT_REL]
    plane += [rel for _, rel, _ in ZT_CHAIN]
    plane = sorted(set(f"{ROOT}/{x}" for x in plane))
    states = common.save_states(plane)
    try:
        # ---- (a) the excerpt file ----
        os.makedirs(f"{ROOT}/{EXCERPT_DIR}", exist_ok=True)
        ex_p = f"{ROOT}/{EXCERPT_DIR}/{EXCERPT[0]}"
        ex_text = render_excerpts(HARNESS_DIR,
                                  "P10-B5 轮前独立验证批摘录（EV-P10-004；ART-P10-0007）",
                                  B5_INTRO, B5_ENTRIES)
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
        # ---- (c) tracking planes (IT: exactly the two target rows change) ----
        new_vr = build_vr(_vr0, T)
        if len(new_vr) - 1 != VR_ROWS_FINAL:
            sys.exit(f"FATAL: validation_results rows {len(new_vr) - 1} != {VR_ROWS_FINAL}")
        common.atomic_write(f"{ROOT}/{VR}", common.rows_to_bytes(new_vr))
        _vr_f = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr_f[0]) != 16 or len(_vr_f) - 1 != VR_ROWS_FINAL:
            sys.exit("FATAL: validation_results(final): header/size drifted")
        common.atomic_write(f"{ROOT}/{IT}", common.rows_to_bytes(new_it))
        _it_f = common.read_csv(f"{ROOT}/{IT}")
        if len(_it_f[0]) != 17 or len(_it_f) - 1 != IT_ROWS:
            sys.exit("FATAL: issue_tracker(final): header/size drifted")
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
            ("AGENTS.md", FP, MT, MM, FM, DEPCSV, P03REP, P03VAL,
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
             "automation/scripts/p10_b3_register.py",
             "automation/scripts/p10_b4_register.py")]
            + [f"{ROOT}/{rel}" for _, rel, _ in ZT_CHAIN])
        for rel in (VR, SH, CK, MF, BT, PT, REG, SNAP, EVREG, IT):
            if open(f"{ROOT}/{rel}", "rb").read() == states[f"{ROOT}/{rel}"]:
                sys.exit(f"FATAL: expected-change face byte-identical: {rel}")
        _it_now = common.read_csv(f"{ROOT}/{IT}")
        _itf = []
        _it_face(_it_now, _itf, post=True)
        if _itf:
            sys.exit("FATAL: issue_tracker post-write check: " + "; ".join(_itf))
        _it_before = {r[0]: r for r in _it0[1:]}
        _changed = 0
        for r in _it_now[1:]:
            if r != _it_before.get(r[0]):
                _changed += 1
                if r[0] not in IT_TARGETS:
                    sys.exit(f"FATAL: ZERO-TOUCH violated: issue_tracker non-target row "
                             f"{r[0]} modified")
        if _changed != 2:
            sys.exit(f"FATAL: issue_tracker changed rows {_changed} != 2")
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
                        or _b2[15] != _a[15] + SNAP188_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v188 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        if _vr_now[-2][0] != "VAL-P10-0007" or _vr_now[-2][10] != "PASS" \
                or _vr_now[-2][14] != T \
                or _vr_now[-1][0] != "VAL-P10-0008" or _vr_now[-1][10] != "PASS" \
                or _vr_now[-1][14] != T:
            sys.exit("FATAL: ZERO-TOUCH violated: the VAL-P10-0007/0008 append rows moved")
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
                (os.path.abspath(__file__), ("--verify",), "P10B5 VERIFY PASS")):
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
                         f"rc={t.returncode}, VR row VAL-P10-0007); rolling back "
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
                         f"VAL-P10-0007); rolling back all files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1",
                            "./internal/router/middleware/"],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        if t.returncode != 0 or "FAIL" in _tout or "ok  " not in t.stdout:
            sys.exit(f"FATAL: terminal gate failed (middleware bare run "
                     f"rc={t.returncode}, VR row VAL-P10-0007); rolling back all "
                     f"files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1", "-p", "1", "./..."],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        _ok_n = len([ln for ln in _tout.splitlines() if ln.startswith("ok ")])
        if t.returncode != 0 or "FAIL" in _tout or _ok_n != 35:
            sys.exit(f"FATAL: terminal gate failed (app sweep rc={t.returncode}, "
                     f"ok={_ok_n} want 35, VR row VAL-P10-0007); rolling back all "
                     f"files\n{_tout[-1200:]}")
        sc = subprocess.run(["sh", "run_selfcheck.sh"], capture_output=True,
                            text=True, cwd=P10H, timeout=3600)
        _scout = sc.stdout + sc.stderr
        if sc.returncode != 0 or "SELF-CHECK: PASS" not in _scout \
                or "WARN: unshare" in _scout:
            sys.exit(f"FATAL: terminal gate failed (P10 harness self-check rc="
                     f"{sc.returncode}, VR row VAL-P10-0007); rolling back all "
                     f"files\n{_scout[-1200:]}")
    except BaseException:
        common.rollback(states)
        raise
    finally:
        os.chdir(os.path.abspath(os.path.dirname(__file__)))

    print("OK P10-B5 written with anchor " + T)
    print("  the P10 stage-4 closure batch (051 ownership verification + 058 "
          "ownership confirmation + whole-stage closure, no phase flip): 058 "
          "confirmed via the config-injection seam (the two call-site intent keys "
          "injected as live targets still miss with out-of-space modelType values "
          "on all four call sites, the actual key is modelType, the key space is "
          "the config-driven open top-level key set, inner selection is api-key "
          "first with the env fallback, all bidirectionally including the GetResult "
          "SSE full-chain hit face); 051 verified by the end-to-end injection "
          "(every text fragment of multi-fragment messages has its mask result "
          "discarded - the unmasked words stay in the returned messages and flow "
          "into the model request body; string contents mask correctly; image "
          "fragments and the detection side unaffected); the P10 batch chain "
          "B1..B5 closed with the disclosure summary and P11 wording filed in "
          "reports/p10_stage_closure.md and the credential-plane terminal state "
          "noted (three closed, two excluded, moonshot rotation stays an "
          "owner-side obligation); the excerpt validation/run_logs/p10_b5_excerpts.md "
          "(ART-P10-0007, EV-P10-004) generated in-transaction from the 7 sha-pinned "
          "pre-round verification-batch sources; zero production face; the "
          "issue_tracker gains exactly the two annotation rows (051/058 stay OPEN, "
          "owner decides); ART-P10-0008 (this script) + ART-P10-0007 registered "
          "(REG 4272->4274); VR +VAL-P10-0007/0008 + VAL-P06-002 v188 follow; "
          "BT/PT +P10-B5, SH S-20261219-008, snapshot 036 v188 (4274 rows PASS "
          "0 drift); the terminal gate ran common/script self-test + --verify + "
          "bare validator + dual-tree gofmt + 13 repository packages -race + "
          "middleware whole-package -race x10 + bare run + full-module sweep + "
          "the P10 harness self-check, sequentially INSIDE the envelope (no p03 "
          "re-run: the dependency plane is untouched)")


# ------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the P10-B5 terminal state "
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
                                 "P10-B5 轮前独立验证批摘录（EV-P10-004；ART-P10-0007）",
                                 B5_INTRO, B5_ENTRIES):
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
    if r36 is None or r36[10] != "188" or not (r36[13] or "").endswith(SNAP188_DESC) \
            or r36[11] != ANCHOR:
        sys.exit("VERIFY FAIL: 036 not at v188")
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
            or ck.get("next_session_plan") != CK_B5_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint phase/batch/module pointers drifted")
    if ck.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit(f"VERIFY FAIL: open_issue_ids not at the unchanged 8-id state "
                 f"({ck.get('open_issue_ids')})")
    if CK_B5_PREFIX not in ck.get("notes", "") \
            or CK_B4_PREFIX not in ck.get("notes", "") \
            or CK_B3_PREFIX not in ck.get("notes", ""):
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
            or MF_B5_PREFIX not in mf.get("notes", "") \
            or MF_B4_PREFIX not in mf.get("notes", "") \
            or MF_B3_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/P10-B5 paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    if len(vr) - 1 != VR_ROWS_FINAL or not vr or not vr[-1] \
            or vr[-1][0] != "VAL-P10-0008":
        sys.exit("VERIFY FAIL: validation_results rows/tail drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP188_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v188 follow state")
    for m in (b9.SNAP172_FOLLOW, b9.SNAP173_FOLLOW, b9.SNAP174_FOLLOW,
              b9.SNAP175_FOLLOW, b9.SNAP176_FOLLOW, b9.SNAP177_FOLLOW,
              b9.SNAP178_FOLLOW, b9.SNAP179_FOLLOW, b9.SNAP180_FOLLOW,
              b9.SNAP181_FOLLOW, b10.SNAP182_FOLLOW, b11.SNAP183_FOLLOW,
              b12.SNAP184_FOLLOW, b2reg.SNAP185_FOLLOW, b3reg.SNAP186_FOLLOW,
              b4reg.SNAP187_FOLLOW):
        if m not in _v2[0][15]:
            sys.exit("VERIFY FAIL: VAL-P06-002 snapshot-follow chain broken")
    r1 = [x for x in vr[1:] if x and x[0] == "VAL-P10-0007"]
    r2 = [x for x in vr[1:] if x and x[0] == "VAL-P10-0008"]
    if len(r1) != 1 or r1[0][10] != "PASS" or r1[0][14] != ANCHOR \
            or r1[0][3] != SELF_ART or r1[0][12] != EV_ID:
        sys.exit("VERIFY FAIL: the VAL-P10-0007 row missing/not-PASS/drifted")
    if len(r2) != 1 or r2[0][10] != "PASS" or r2[0][14] != ANCHOR \
            or r2[0][3] != SELF_ART:
        sys.exit("VERIFY FAIL: the VAL-P10-0008 row missing/not-PASS/drifted")
    ev = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_FINAL or not ev or not ev[-1] \
            or ev[-1][0] != EV_ID or ev[-1][3] != "RUN_LOG_EXCERPT" \
            or ev[-1][7] != EXCERPT_ART or ev[-1][11] != ANCHOR \
            or ev[-1][9] != "A" or ev[-1][10] != "VERIFIED":
        sys.exit("VERIFY FAIL: evidence_registry not at the 799-row EV-P10-004 state")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    _itfail = []
    _it_face(it, _itfail, post=True)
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
    print("P10B5 VERIFY PASS: registry 4274 rows at the P10-B5 terminal state; "
          "ART-P10-0008 (this script) + ART-P10-0007 (the pre-round "
          "verification-batch excerpts) reg==disk and the excerpt equals its "
          "deterministic render from the 7 pinned sources; EV-P10-004 at the "
          "799-row registry state; IT at the two-annotation terminal state (051/058 "
          "resolution+updated_at coupled, OPEN kept, the other 114 rows and header "
          "byte-identical, the 8-id OPEN set); VR VAL-P10-0007/0008 PASS + "
          "VAL-P06-002 v188 follow with the full v172..v188 chain; CK/MF "
          "pointers at P10-B5 with the status kept at P10_IN_PROGRESS and "
          "2-hop history intact; open_issue_ids 8 == the IT OPEN set; snapshot "
          "036 v188 pins the on-disk PASS record (4274 rows 0 drift); BT/PT "
          "+P10-B5, SH S-20261219-008; FP/MT/MM/FM/go.mod/go.sum/dep planes "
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
    # IT two-target face + build_it over a SYNTHETIC table with temporarily
    # adjusted pins (the real table is face-checked in run_production preconds
    # pre-state and in run_verify post-state; the terminal gate re-runs this
    # self-test AFTER the transaction, so the real-table pre-face would
    # legitimately fail there — b2 same shape).
    _it = [["h"] * 17]
    _r51 = ["ISSUE-P06-051"] + ["x"] * 7 + ["OPEN"] + ["x"] * 3 + [""] \
        + ["x", "", "2026-11-28T14:17:32Z", ""]
    _r51[15] = "2026-11-28T14:17:32Z"
    _r58 = ["ISSUE-P06-058"] + ["x"] * 7 + ["OPEN"] + ["x"] * 3 + [""] \
        + ["x", "", "2026-11-30T08:17:08Z", ""]
    _r58[15] = "2026-11-30T08:17:08Z"
    _it.append(_r51)
    _it.append(_r58)
    for k in range(IT_ROWS - 2):
        _it.append([f"ISSUE-FILL{k:02d}", "OPEN"] + ["x"] * 15)
    _saved_digests = dict(IT_PRE_DIGESTS)
    _saved_open = list(EXPECTED_OPEN)
    EXPECTED_OPEN[:] = list(IT_TARGETS)
    _hd, _od, _kp, _tg, _ot = _it_pre_digests(_it)
    IT_PRE_DIGESTS["header"] = _hd
    IT_PRE_DIGESTS["other114"] = _od
    IT_PRE_DIGESTS["keep:ISSUE-P06-051"] = _kp["ISSUE-P06-051"]
    IT_PRE_DIGESTS["keep:ISSUE-P06-058"] = _kp["ISSUE-P06-058"]
    try:
        _fail = []
        _it_face(_it, _fail, post=False)
        assert _fail == [], _fail
        _it2 = build_it(_it, _t)
        _fail = []
        _it_face(_it2, _fail, post=True)
        assert _fail == [], _fail
        assert _it2[1][8] == "OPEN" and _it2[1][12] == IT_051_RES \
            and _it2[1][15] == _t and _it2[1][16] == ""
        assert _it2[2][8] == "OPEN" and _it2[2][12] == IT_058_RES \
            and _it2[2][15] == _t and _it2[2][16] == ""
        try:
            build_it(_it2, _t)
            sys.exit("SELF-TEST FAIL: the spent IT rows accepted")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
        _bad = [r[:] for r in _it]
        _bad[1][8] = "CLOSED"
        try:
            build_it(_bad, _t)
            sys.exit("SELF-TEST FAIL: the CLOSED pre-state accepted")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
        _bad = [r[:] for r in _it]
        _bad[1][4] = "drifted-func-id"
        try:
            build_it(_bad, _t)
            sys.exit("SELF-TEST FAIL: the drifted keep-digest accepted")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
        _bad = [r[:] for r in _it]
        _bad[2][15] = "drifted-ts"
        try:
            build_it(_bad, _t)
            sys.exit("SELF-TEST FAIL: the drifted 058 updated_at accepted")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
    finally:
        IT_PRE_DIGESTS.clear()
        IT_PRE_DIGESTS.update(_saved_digests)
        EXPECTED_OPEN[:] = _saved_open
    # build_vr: follow + two appends + spent refusal (synthetic)
    _vr = [["h"] * 16] + [["VAL-P06-002"] + ["x"] * 15]
    _vr[1][14] = PREV_ANCHOR
    _vr[1][15] = "chain" + b4reg.SNAP187_FOLLOW
    _vr2 = build_vr(_vr, _t)
    assert len(_vr2) - 1 == 3
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(SNAP188_FOLLOW)
    assert _vr2[2][0] == "VAL-P10-0007" and _vr2[2][10] == "PASS"
    assert _vr2[3][0] == "VAL-P10-0008" and _vr2[3][10] == "PASS"
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: the spent VAL-P06-002 follow accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # build_sh/bt/pt row-count arithmetic (synthetic)
    _sh = [["h"] * 14] + [[PREV_SESSION] + ["x"] * 13]
    assert len(build_sh(_sh, _t)) - 1 == 2
    _bt = [["h"] * 16] + [["P10-B4"] + ["x"] * 15]
    assert len(build_bt(_bt)) - 1 == 2
    _pt = [["h"] * 15] + [["P10-B4"] + ["x"] * 14]
    assert len(build_pt(_pt, _t)) - 1 == 2
    # build_evreg arithmetic (synthetic)
    _ev = [["h"] * 13] + [["EV-P10-003"] + ["x"] * 12]
    assert len(build_evreg(_ev, _t)) - 1 == 2
    # build_ck: unchanged 8-id set + guards + pointer move, status kept (synthetic)
    _ck = {"status": MF_STATUS, "last_session_id": PREV_SESSION,
           "current_batch_id": "P10-B4", "current_phase": MF_STATUS,
           "current_module_id": "MOD-011",
           "last_completed_task_id": "P10-B4", "last_checkpoint_time": PREV_ANCHOR,
           "notes": "lead" + CK_B3_PREFIX + "mid" + CK_B4_PREFIX,
           "open_issue_ids": EXPECTED_OPEN,
           "next_session_plan": b4reg.CK_B4_NEXT_PLAN}
    _ck2 = build_ck(_ck, _t)
    assert _ck2["open_issue_ids"] == EXPECTED_OPEN \
        and _ck2["last_session_id"] == SESSION \
        and _ck2["status"] == MF_STATUS and _ck2["current_phase"] == MF_STATUS \
        and _ck2["notes"].endswith(CK_B5_NOTE) \
        and _ck2["next_session_plan"] == CK_B5_NEXT_PLAN
    # build_mf: status kept + notes append + guards (synthetic manifest)
    _mf = {"status": MF_STATUS, "binary_id": BINARY_ID,
           "notes": "lead" + MF_B3_PREFIX + "m1" + MF_B4_PREFIX}
    _mf2 = build_mf(_mf, _t)
    assert _mf2["status"] == MF_STATUS and _mf2["notes"].endswith(MF_B5_NOTE)
    _mf_spent = {"status": MF_STATUS, "binary_id": BINARY_ID,
                 "notes": "lead" + MF_B3_PREFIX + "m1" + MF_B4_PREFIX + MF_B5_NOTE}
    try:
        build_mf(_mf_spent, _t)
        sys.exit("SELF-TEST FAIL: the spent mf paragraph accepted")
    except SystemExit as e:
        if "already present" not in str(e):
            raise
    _mfbad = {"status": "DRIFTED", "binary_id": BINARY_ID,
              "notes": "lead" + MF_B3_PREFIX + "m1" + MF_B4_PREFIX}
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
        open(_snap, "wb").write(b'{"rows_total": 4274, "result": "PASS"}')
        _r36 = ["ART-P06-036", "T", "B", "", "", "REG", SNAP, "JSON",
                "1650", "0" * 64, "187", PREV_ANCHOR, PREV_SESSION,
                "desc" + b4reg.SNAP187_DESC, "VERIFIED", ""]
        _r = bump_snap_row(_r36[:], _snap, _t)
        assert _r[10] == "188" and _r[11] == _t and _r[12] == SESSION \
            and _r[13].endswith(SNAP188_DESC)
        _r36_bad = _r36[:]; _r36_bad[10] = "188"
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
          "pinned logs; the IT two-target face + build_it over a synthetic table "
          "with temporarily adjusted pins (pre/post/spent/CLOSED/keep-drift/"
          "updated_at-drift refusals); "
          "build_vr follow+two "
          "appends and spent refusal; build_sh/bt/pt/evreg arithmetic; build_ck "
          "pointer-move guards with the status kept; build_mf status-kept notes "
          "append + spent/drifted refusals; bump_snap_row v187->v188 happy+spent; "
          "build_registry excerpt+self two appends")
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
