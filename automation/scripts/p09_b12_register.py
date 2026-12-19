#!/usr/bin/env python3
"""P09-B65 第十二轮（五竞争族结案登记轮；import p07_register_common + 直系前继
p09_b11_register/p09_b10_register/p09_b9_register 在册常量；前继=B64，前前继=B63，2 跳口径）。

业主裁决（2026-12-20，A 口径同 ISSUE-P07-010 先例）：
  A. IT 五竞争族结案（5 行 OPEN→CLOSED；仅 status/resolution/updated_at/closed_at 四列耦合变更，
     其余 111 行字节同一）：052/07-009/059 三族实证竞争按 A 口径（asm 保真、不加生产同步）风险
     披露结案并回填 GitHub 披露 issue #1/#2/#3；050 验证排除+原文勘误+生命周期噪声分开关注记；
     07-006 锁复制风险排除；CK open_issue_ids 13→8。
  B. MT MOD-040 reconstructed_function_count 0→261 同型漂移更正（FM go-lego 261 行×FP 全 R06
     现算对账+磁盘实现面核验；仅 col6+col13 耦合变更；analyzed 列保持 0 披露）。
  C. 摘录件 validation/run_logs/p09_b65_excerpts.md（ART-P09-0038 EVIDENCE）+EV-P09-007 入册
     （794→795）：轮前独立复跑批 p09b13_cargo_*+p09b13_presnap+GitHub 列表逐文件 sha256+字节长
     前置钉扎；信封内终门为 capture_output rc 断言（成功即丢弃，b62/b63 同口径）。
  D. ART-P09-0038+ART-P09-0037（本脚本）入 artifact_registry.csv（4264→4266）。
  E. VR +VAL-P09-0035（本轮信封内终门）+VAL-P09-0036（结案+更正覆盖面）+VAL-P06-002 v184 跟随。
  F. BT/PT +P09-B65；SH +S-20261219-004（functions_completed=0）；CK/MF 指针到 P09-B65；快照
     ART-P06-036 v183→v184（4266 行，bump-before-snapshot）。
  零生产面：reconstruction/、go.mod/go.sum 零触碰；FP/MM/FM/dep 平面零触碰；IT 仅 5 行四列变更；
  MT 仅 MOD-040 行 col6+col13 变更。

事务=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言。终门（事务内顺序）：
common --self-test→本脚本 --self-test→--verify→裸验证器→双树 gofmt→13 仓库层包 -race 全覆盖→
middleware 整包 -race -count=1 十轮 0 race 0 FAIL→裸跑→app 全模块 sweep 无 skip 恰 35 ok 0 FAIL。
dep 平面零改动，无 p03 实跑。严禁与 verify/self-test 并发。

Usage: p09_b12_register.py <ANCHOR_ISO8601Z> [--root DIR]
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

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])

BATCH = "P09-B65"
TASK = "P09-B65"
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
W46_TEST_REL = b11.W46_TEST_REL
MOD040 = b11.MOD040

SCRIPT_REL = "automation/scripts/p09_b12_register.py"
SELF_ART = "ART-P09-0037"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
EXCERPT_DIR = "validation/run_logs"
EXCERPT = ("p09_b65_excerpts.md", "ART-P09-0038", "EV-P09-007")
EXCERPT_ART = EXCERPT[1]
EV_ID = EXCERPT[2]
SESSION = "S-20261219-004"
ANCHOR = "2026-12-19T12:00:00Z"
PREV_SESSION = b11.SESSION          # p09_b11 / P09-B64
PREV_ANCHOR = b11.ANCHOR            # 2026-12-19T08:00:00Z
BINARY_ID = b10.BINARY_ID
MF_STATUS = b10.MF_STATUS
CK_B65_PREFIX = " P09-B65（S-20261219-004）："
MF_B65_PREFIX = " P09 round 12 (S-20261219-004, batch P09-B65):"
CK_B64_PREFIX = b11.CK_B64_PREFIX
MF_B64_PREFIX = b11.MF_B64_PREFIX
CK_B63_PREFIX = b10.CK_B63_PREFIX
MF_B63_PREFIX = b10.MF_B63_PREFIX
CK_B62_PREFIX = b9.CK_B62_PREFIX
CK_B61_PREFIX = b9.CK_B61_PREFIX
MF_B62_PREFIX = b9.MF_B62_PREFIX
MF_B61_PREFIX = b9.MF_B61_PREFIX
MF_B60_PREFIX = b9.MF_B60_PREFIX

GOLEGO = b10.GOLEGO
APP = b10.APP
HARNESS_DIR = b10.HARNESS_DIR
PRESNAP = f"{HARNESS_DIR}/p09b13_presnap/target_files.sha"
GH_LOG = f"{HARNESS_DIR}/p09b13_gh_issues.log"

REG_ROWS_PRE = 4264
REG_TAIL_PREV = "ART-P09-0035"
FINAL_ROWS = 4266
SH_ROWS_PRE = 225
SH_ROWS_FINAL = 226
VR_ROWS_PRE = 291
VR_ROWS_FINAL = 293
BT_ROWS_PRE = 64
PT_ROWS_PRE = 137
IT_ROWS = 116
EVREG_ROWS_PRE = 794
EVREG_ROWS_FINAL = 795
FP_R06 = 975
FM_BUSINESS_TOTAL = 700
MM_ROWS = 40
MT_ROWS = 40
SNAP_ROWS_PRE = 4264
GO_SUM_LINES = 487
DEP_DIST = b9.DEP_DIST
DEP047_ID = "DEP-047"
EXPECTED_OPEN_PRE = b9.EXPECTED_OPEN   # 13 ids, pre-round
EXPECTED_OPEN = ["ISSUE-P06-051", "ISSUE-P06-055", "ISSUE-P06-056",
                 "ISSUE-P06-057", "ISSUE-P06-058", "ISSUE-P06-060",
                 "ISSUE-P06-061", "ISSUE-P06-062"]   # 8 ids, post-round

P09_SHAPE_ALLOWLIST = b11.P09_SHAPE_ALLOWLIST

SRC = {
    "p09b13_cargo_gofmt.log": ("b93e66a443517e3fa5ebef89e8ec067b5640abf28f5c2d959f115c16ffa9184d", 128),
    "p09b13_cargo_repo13.log": ("0a63e2c6b9e8c7f789e354691a6f7941e2120333fc978b79505fd7903829a580", 2593),
    "p09b13_cargo_race.log": ("146912226ccf90fe6a717e8556c5198eb1ac1a2c205a3acf5d9874176963148a", 791),
    "p09b13_cargo_bare.log": ("5eccda96eda5f44e0d23eb969e86254f11ed85f9d0d86b934c5de77958f1f64c", 82),
    "p09b13_cargo_sweep.log": ("4c312a9220f15f2bcc8d30c2e1b8867c0803f69667396a1750f646f66c775043", 3750),
    "p09b13_presnap/target_files.sha": ("96f314b34c76a52b1faf4087d20a19ee7e47e0783cbb8eb7fbc9b6ecf9425de0", 6764),
    "p09b13_gh_issues.log": ("a3d4e8bbcdea6424a1aaee8721cfdee45755219bfceecff48b954a0d777ef201", 435),
}

IT_PRE_DIGESTS = {
    "header": "4e83c11a0f97a11aafc36bb7d65a5b3c4b56fe15c6c5836efebd76f8452e08fa",
    "other111": "196aa7a0b4c4c5b653b9bb103fcea69046e5c98c3c69fda7708f9f0621d5c3ed",
}
IT_TARGET_KEEP = {
    "ISSUE-P06-050": "f4d422eeffb544bdfaa962a8d9647095aef475236a0c88655ec35371c9d67872",
    "ISSUE-P06-052": "ca74a981a68b55d4f71f01435137f1908b611603df8de8b4aefe4afddc770999",
    "ISSUE-P06-059": "0a4b5ca6951c03ce8861eaeaee439699956e61fe2ad605f97aedbf5d556f90a9",
    "ISSUE-P07-006": "46ac36087dd527e0d3a9388f64d64f9c5525a6c7fe4a508900792fb72ff97d83",
    "ISSUE-P07-009": "4e39044ffc49e4d250c7376e2336fa5701577ae520a13106882c218b228e5e9b",
}
IT_TARGET_UPDATED_PRE = {
    "ISSUE-P06-050": "2026-11-28T11:59:34Z",
    "ISSUE-P06-052": "2026-11-28T14:17:32Z",
    "ISSUE-P06-059": "2026-11-30T10:43:37Z",
    "ISSUE-P07-006": "2026-12-10T00:00:00Z",
    "ISSUE-P07-009": "2026-12-10T00:00:00Z",
}
MT_PRE_DIGESTS = {
    "header": "1445e96a2505de30855e44e581277ef8e5cb8e911d70f53e1f54472e4e0d5eb5",
    "other39": "5eac86b3083206168560c184224b5ee2875d26430e94dfb19bd7ec5c0e4b14c3",
    "mod040keep": "ae0eef9a11ed04d48aba1193b1b433f86d025e0a5a8d38abf36b1b6949bca7c7",
}
MOD040_TARGET = 261
MOD040_PKGS = ("v.src.corp.qihoo.net/soweb/go-lego",)
MOD040_DISK_FACES = ("reconstruction/go-lego/prometheus/prometheus.go",
                     "reconstruction/go-lego/gin-core/router.go",
                     "reconstruction/go-lego/pkg/logger/logger.go",
                     "reconstruction/go-lego/prometheus/middlewares/middlewares.go")

REPO13_DIRS = b11.REPO13_DIRS
NONREPO4_FACES = b11.NONREPO4_FACES
ZERO_TOUCH_FACES = b11.ZERO_TOUCH_FACES
B60_ZT_FACES = b11.B60_ZT_FACES
B61_ZT_FACES = b11.B61_ZT_FACES
B62_ZT_FACES = b11.B62_ZT_FACES
B63_ZT_FACES = b11.B63_ZT_FACES
B64_ZT_FACES = (
    ("ART-P09-0035", "automation/scripts/p09_b11_register.py", "1"),
    ("ART-P09-0036", "validation/run_logs/p09_b64_excerpts.md", "1"),
)

# ----------------------------- 本轮文本 ----------------------------------------

SNAP184_FOLLOW = "；executed_at 跟随 v184 快照（P09-B65 五竞争族结案登记轮）"
SNAP184_DESC = ("VAL-P06-002 验证记录（v184：P09-B65（S-20261219-004）=ART-P09-0037..0038 新行"
    "（本脚本自注册+p09_b65_excerpts.md 摘录件 EVIDENCE）+EV-P09-007 入 evidence_registry"
    "（794→795）+IT 五竞争族结案（ISSUE-P06-050/052/059、ISSUE-P07-006/009 OPEN→CLOSED，"
    "三条 GitHub 风险披露 issue #1/#2/#3 号回填决议）+MT MOD-040 计数列勘误（0→261）+BT/PT "
    "+P09-B65+SH S-20261219-004+CK/MF 指针+VR 新增 VAL-P09-0035..0036；零生产面、FP/MM/FM "
    "零触碰）后最终文件集重生成，行数=4266=提交树登记行数，与 036 登记严格同步；生成经 "
    "p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014")

SELF_DESC = ("P09-B65 第十二轮登记脚本（S-20261219-004）：五竞争族结案登记轮（ISSUE-P06-050/052/"
    "059、ISSUE-P07-006/009 OPEN→CLOSED；三族实证竞争 A 口径风险披露结案并建 GitHub 披露 issue "
    "#1/#2/#3 回填决议；050 验证排除+原文勘误+探针生命周期噪声分开关注记；07-006 锁复制风险排除；"
    "MOD-040 计数列 0→261 同型漂移更正；p09_b65_excerpts.md+EV-P09-007）；import "
    "p07_register_common；ONE-SHOT 守卫+self-test+fresh-copy 复演先行+生产落盘+bump-before-"
    "snapshot+--verify+裸验证器+信封内终门")

VR_VAL_0035 = dict(
    vid="VAL-P09-0035", vtype="UNIT_TEST", scope_type="ARTIFACT", scope_id="ART-P09-0037",
    tname="本轮信封内终门（run_production 实跑）",
    tenv="linux/python3 -I / go1.21.5；真仓直跑实测（事务内终门顺序跑）",
    expect="common/本脚本 self-test rc=0+--verify PASS+裸验证器 PASS+双树 gofmt 净+13 仓库层包 "
           "-race 全覆盖 0 FAIL+middleware 整包 -race 十轮 0 race+裸跑+app 全模块 sweep 无 skip "
           "恰 35 ok 0 FAIL",
    actual="零生产面登记轮：IT 五族结案（含 GitHub #1/#2/#3 回填）+MOD-040 计数列 0→261+摘录件 "
           "ART-P09-0038+EV-P09-007+快照 v184；终门顺序全绿（QIHOO_IDC=prod 进程级，"
           "GOTOOLCHAIN=go1.21.5 注入）；轮前独立复跑批 p09b13_cargo_* 逐轮落盘（E1..E7）",
    ev="EV-P09-007", art="ART-P09-0037",
    notes="实测结果；真仓直跑",
)
VR_VAL_0036 = dict(
    vid="VAL-P09-0036", vtype="STATIC_CONSISTENCY", scope_type="ARTIFACT", scope_id="ART-P09-0037",
    tname="五竞争族结案+MOD-040 更正覆盖面：逐行耦合变更+GitHub 号回填+MT 现算对账",
    tenv="linux/python3 -I；事务内 IT/MT pre 摘要钉扎+5 行四列耦合断言+MT MOD-040 现算对账+行级耦合断言",
    expect="IT 116 行仅 5 行 status/resolution/updated_at/closed_at 四列变更（其余 111 行字节同一）；"
           "OPEN 集 13→8；三条实证竞争族决议含 GitHub #1/#2/#3 链接；050 决议含验证排除+原文勘误+"
           "生命周期噪声分开关注记；07-006 含锁复制风险排除；MT MOD-040 计数列 0→261=FM go-lego "
           "261 行×FP 全 R06 现算对账+磁盘实现面核验；仅 1 行 col6+col13 耦合变更，其余 39 行字节"
           "同一；CK open_issue_ids 13→8==IT OPEN 集",
    actual="IT 5 行结案（050/052/059/07-006/07-009）+GitHub #1/#2/#3 回填；MOD-040 261/261 更正；"
           "FP/MM/FM/IT 非目标行/MT 非目标行零触碰；reconstruction/、go.mod/go.sum 零触碰",
    ev="", art="ART-P09-0037",
    notes="实测结果；IT/MT 为本轮变更面",
)

IT_050_RES = ("【S-20261219-004 结案】验证排除轮（P09-B65，锚点 2026-12-19T12:00:00Z）：按 B61 独立取证"
    "复核结论（业主 2026-12-20 带回认可）本 issue 以「验证排除+原文勘误」结案。①验证排除：空路径"
    "（case chRetrieve→<-chSearch 等待）既有无缝用例 -race 10/10 绿——chSearch 信道 send/recv 构成 "
    "func1 全部写侧的 happens-before（探针取证 E6；摘录件 validation/run_logs/p09_b61_excerpts.md="
    "ART-P09-0031，EV-P09-004），原文「retrieval 空路径不等待 chSearch」不成立。②原文勘误（B61 复核"
    "asm 事实）：JNZ 跳过 chanrecv(chSearch) 的是命中路（case chRetrieveHit），空路径本就等待；命中"
    "路共享数据竞争已由 ISSUE-P07-010 按业主裁决 A 口径（维持 asm 保真、不加生产同步、风险披露）"
    "结案（P09-B62，7778b9f），命中路同族面引用 E7/E8（主程 middle_process_web_search_and_retrieval"
    ".go:132/:133 读 vs func1 :100 写，双源捕获；详见 ISSUE-P07-010 结案段与其 GitHub 披露面）。"
    "③探针噪声单独注记（分开关，不做新修复）：E7/E8 命中路摘缝探针日志另含 releaseContext vs "
    "ContextIsNil 生命周期竞争报告（写=gin-core.releaseContext context_impl.go:62 ctx.ctx=nil；读="
    "util.ContextIsNil common.go:35 反射读 ctx 字段，经 async func1 middle_process_web_search_and_"
    "retrieval.go:101 调用）——归属已知生命周期族（B56/B57 生命周期族 cc.ctx vs releaseContext / "
    "contextPool release 面；B56 测试面整改与 B57 双族区分口径维持），非新对；系摘缝探针测试面噪声，"
    "与 A 族共享数据捕获分开关记录，不改变 A 族捕获成立性，不新增修复。④处置：无新增修复面，状态 "
    "OPEN→CLOSED。")

IT_052_RES = ("【S-20261219-004 结案】业主裁决轮（P09-B65，锚点 2026-12-19T12:00:00Z）：业主裁决"
    "（2026-12-20，A 口径同 ISSUE-P07-010 先例）=维持 asm 保真原行为、不加生产同步；本族竞争经 B61 "
    "双源独立取证实证成立，以风险披露口径结案。证据链（在册可复核）：①B61 独立验证轮（6e2c6fc，"
    "S-20261218-004）：测试面探针双侧同活场景双源捕获 func1（0xe1cf60）对 labelType/sendGroup 写"
    "（service_trace_log.go:413/:414，asm 0xe1d034/0xe1d062）与 err 盒写（:430，asm 0xe1d3f5）vs 主干 "
    "SendMessage/PushToPingCe 读（:438/:443，asm 0xe1cbca/0xe1cd59）及二次 Marshal err 盒写（:446，"
    "asm 0xe1cda0），双源 s1 9/10+s2 10/10=19/20 红轮（r5 绿轮=桩互斥串行化偶发序，非生产同步），"
    "缝在场绿 3/3、摘缝即复现翻转对证，err 盒对 r8 捕获；摘录件 validation/run_logs/"
    "p09_b61_excerpts.md（ART-P09-0031，E1–E3），证据登记 EV-P09-004（RUN_LOG_EXCERPT/E3/A）。"
    "②GitHub 风险披露 issue：https://github.com/BorisGao96/tpg/issues/1 （标题含组件与竞争性质；"
    "正文含位置/机理/证据/风险/处置声明）。③处置声明：Owner adjudicated 2026-12-20: asm-faithful "
    "original behavior preserved, no production synchronization; risk accepted and disclosed per "
    "project goal of behavior-faithful reconstruction. 本 issue 状态 OPEN→CLOSED。")

IT_059_RES = ("【S-20261219-004 结案】业主裁决轮（P09-B65，锚点 2026-12-19T12:00:00Z）：业主裁决"
    "（2026-12-20，A 口径同 ISSUE-P07-010 先例）=以风险披露口径结案、不新增生产同步改动。证据链"
    "（在册可复核）：①B61 独立验证轮（6e2c6fc，S-20261218-004）：测试面复刻 FUNC-0xd1c0c0 原程序"
    "双检锁形态（锁外 runtime.mapaccess2_faststr 读 vs 持锁 runtime.mapassign_faststr 写，与 asm "
    "钉扎 @0xd1c16f/@0xd1c329 同源；mlog @0x2262390/mmux @0x2299110），8 goroutine×60 轮并发压力 "
    "-race 双源 s1 10/10+s2 10/10=20/20 红轮；重建面生产 New 按 B22 业主裁决同步语义（首查入锁，"
    "行为偏差在案登记于 log.go 头注）同形压力 3/3 绿=重建面排除（偏差面）。摘录件 validation/"
    "run_logs/p09_b61_excerpts.md（ART-P09-0031，E9–E10），证据登记 EV-P09-004（RUN_LOG_EXCERPT/E3/A）。"
    "②GitHub 风险披露 issue：https://github.com/BorisGao96/tpg/issues/3 （标题含组件与竞争性质；"
    "正文含位置/机理/证据/风险/处置声明+B22 备注）。③处置声明：Owner adjudicated 2026-12-20: "
    "asm-faithful original behavior preserved, no production synchronization; risk accepted and "
    "disclosed per project goal of behavior-faithful reconstruction.（本族重建面同步语义为 B22 既有"
    "裁决；本轮零生产面，不新增同步改动。）本 issue 状态 OPEN→CLOSED。")

IT_006_RES = ("【S-20261219-004 结案】验证排除轮（P09-B65，锚点 2026-12-19T12:00:00Z）：按 B61 独立取证"
    "复核结论（业主 2026-12-20 带回认可）本 issue 以「锁复制风险排除」结案。①告警存在性保留注记："
    "scoped vet copylocks 告警确定性成立（app/internal/pkg/log/log.go:193:40 call of logger."
    "WithFileRotationPConfig copies lock value；lumberjack.Logger 含 sync.Mutex；三跑字节同一，摘录 "
    "E11）。②风险排除证据：按值传参=二进制实证行为（96B 按值传参 @0xd1c28f→go-lego 签名按值收参→"
    "函数内 l := cfg 每调用二次堆拷贝）；调用点 cfg=新鲜字面量互斥锁零值未锁，-race 16 goroutine×"
    "20 轮全链压力（同模块并发去重+独立模块面）3/3 绿零告警——复制体零共享，锁复制无并发读写风险"
    "（摘录 E12）。③处置：不改镜像形态（B49 处置 A 延续），告警存在性维持常设披露注记；无新增修复面，"
    "状态 OPEN→CLOSED。证据：validation/run_logs/p09_b61_excerpts.md（ART-P09-0031，E11–E12，"
    "EV-P09-004=RUN_LOG_EXCERPT/E3/A）。")

IT_009_RES = ("【S-20261219-004 结案】业主裁决轮（P09-B65，锚点 2026-12-19T12:00:00Z）：业主裁决"
    "（2026-12-20，A 口径同 ISSUE-P07-010 先例）=维持 asm 保真原行为、不加生产同步；本族竞争经 B61 "
    "双源独立取证实证成立，以风险披露口径结案。证据链（在册可复核）：①B61 独立验证轮（6e2c6fc，"
    "S-20261218-004）：摘除 ART-P07-0166 测试面 !race 构建门后，func1（0xdf6140）异步回填 postTool "
    "四字段（service_completions_entry.go:192-195，asm 0xdf61dd-0xdf6220；Action/HitInfo/RiskType/"
    "RiskLevel）vs 请求侧轮询读，双源 s1 10/10+s2 10/10=20/20 红轮、每轮 3 份报告完整双栈（:192/:193/"
    ":195 三字段对，RiskType 切片三字 :194 同族面被 TSan 栈去重未单列），sync-face（仅 atomic 观测）"
    "绿 3/3 对证；摘录件 validation/run_logs/p09_b61_excerpts.md（ART-P09-0031，E4–E5），证据登记 "
    "EV-P09-004（RUN_LOG_EXCERPT/E3/A）。②GitHub 风险披露 issue：https://github.com/BorisGao96/tpg/"
    "issues/2 （标题含组件与竞争性质；正文含位置/机理/证据/风险/处置声明）。③处置声明：Owner "
    "adjudicated 2026-12-20: asm-faithful original behavior preserved, no production synchronization; "
    "risk accepted and disclosed per project goal of behavior-faithful reconstruction. 本 issue 状态 "
    "OPEN→CLOSED。")

IT_CLOSURES = {
    "ISSUE-P06-050": IT_050_RES,
    "ISSUE-P06-052": IT_052_RES,
    "ISSUE-P06-059": IT_059_RES,
    "ISSUE-P07-006": IT_006_RES,
    "ISSUE-P07-009": IT_009_RES,
}
IT_GH_REFS = {
    "ISSUE-P06-052": ("https://github.com/BorisGao96/tpg/issues/1", "getCompletionTraceLogData"),
    "ISSUE-P07-009": ("https://github.com/BorisGao96/tpg/issues/2", "reportToolCallMessages"),
    "ISSUE-P06-059": ("https://github.com/BorisGao96/tpg/issues/3", "log.New"),
}

MT_040_NOTE = ("；【S-20261219-004 计数列勘误】reconstructed_function_count 0→261——B52 收口"
    "（S-20261216-004）完成 261/261 全 R06 并置 COMPLETED，但计数列按当时「分母口径惯例（MOD-013 "
    "先例）」保持 0；该惯例已随 P09-B64（S-20261219-003，bf61b03）对 17 行系统性漂移的更正而废止，"
    "MOD-040 同型残留于本轮补齐：目标值=FM 本模块 261 行（package_path 含 v.src.corp.qihoo.net/soweb/"
    "go-lego）×FP 全 R06_IMPLEMENTED 现算对账+磁盘实现面核验（go-lego 重建模块在盘）；仅 col6 计数列"
    "与本注记耦合变更（analyzed 列保持 0=P06 仅版本/匹配级识别口径，不动；integrated 列历史口径不一致"
    "不动）")

CK_B65_NOTE = (" P09-B65（S-20261219-004）：五竞争族结案登记轮——业主裁决（2026-12-20，A 口径同 "
    "ISSUE-P07-010 先例）落档：①三族实证竞争（ISSUE-P06-052/ISSUE-P07-009/ISSUE-P06-059）以风险"
    "披露口径结案（维持 asm 保真原行为、不加生产同步；059 重建面生产 New 同步语义为 B22 既有业主"
    "裁决、偏差在案，原程序形态竞争 20/20 红轮、重建面同形压力 3/3 绿排除），并在 GitHub "
    "BorisGao96/tpg 创建对应风险披露 issue #1/#2/#3（标题含组件与竞争性质，正文含位置/机理/证据/"
    "风险/处置声明；号已回填决议文本双向引用）。②排除族结案：ISSUE-P06-050 验证排除（空路径 chSearch "
    "信道 HB 10/10 绿）+原文勘误（真正不等待 chSearch 的是命中路，已随 ISSUE-P07-010 风险披露结案）"
    "+命中路探针 E7/E8 混入的 releaseContext vs ContextIsNil 生命周期竞争噪声单独注记分开关（归属"
    "已知生命周期族 B56/B57 口径，非新对，不做新修复）；ISSUE-P07-006 锁复制风险排除（vet 告警存在性"
    "保留注记，96B 按值拷贝=二进制实证、复制体零共享，16 goroutine 压力 3/3 绿）。③IT 5 行 "
    "OPEN→CLOSED（仅 status/resolution/updated_at/closed_at 四列耦合变更，其余 111 行字节同一；"
    "OPEN 集 13→8）；CK open_issue_ids 同步 13→8。④MOD-040 行 reconstructed_function_count 0→261 "
    "同型漂移更正（B52 收口 261/261 全 R06 并置 COMPLETED，但计数列沿用已被 B64 废止的「分母口径"
    "惯例」保持 0；目标值=FM go-lego 包 261 行×FP 全 R06 现算对账+磁盘实现面核验；仅 col6+col13 "
    "耦合变更，analyzed 列保持 0 披露）。⑤零生产面：reconstruction/、go.mod/go.sum 零触碰；"
    "FP/MM/FM/dep 平面零触碰（functions_completed=0；dep 平面零改动无 p03 实跑）。⑥摘录件 "
    "validation/run_logs/p09_b65_excerpts.md（ART-P09-0038，EV-P09-007）事务内确定性生成=轮前"
    "独立复跑批 p09b13_cargo_*（双树 gofmt 0 行+13 仓库层包 -race 全覆盖+middleware 整包 -race "
    "十轮 10 ok 0 race+裸跑 1 ok+app 全模块 sweep 无 skip 恰 35 ok 0 FAIL）+p09b13_presnap 61 文件"
    "零漂移对账+GitHub issues 列表；REG 4264→4266（+ART-P09-0037 自注册+ART-P09-0038 摘录件）；"
    "VR +VAL-P09-0035（本轮信封内终门）+VAL-P09-0036（结案+更正覆盖面）+VAL-P06-002 v184 跟随；"
    "快照 036 v183→v184（4266 行 PASS 0 drift，bump-before-snapshot）；BT/PT +P09-B65；SH "
    "S-20261219-004")

CK_B65_NEXT_PLAN = ("①P09-B65（S-20261219-004）外审复审回传——复审范围=五竞争族结案登记轮（IT 5 行 "
    "CLOSED+GitHub #1/#2/#3+MOD-040 计数列更正+ART-P09-0037/0038+EV-P09-007）；②P09-B64/B63/B62/B61 "
    "外审复审仍待；③OPEN issues（8：051/055/056/057/058/060/061/062）维持；④零生产面维持")

MF_B65_NOTE = (" P09 round 12 (S-20261219-004, batch P09-B65): the five-family closure registration "
    "round. Owner adjudication (2026-12-20, same A-form as ISSUE-P07-010): the three empirically "
    "confined competing families (ISSUE-P06-052 / ISSUE-P07-009 / ISSUE-P06-059) close under the "
    "risk disclosure form (asm-faithful original behavior preserved, no production synchronization; "
    "for 059 the reconstructed production New keeps the B22 owner-adjudicated synchronized semantics "
    "with the behavior deviation on record - original-form race 20/20 red, reconstruction-face stress "
    "3/3 green) and three matching GitHub risk disclosure issues were filed on BorisGao96/tpg "
    "(#1/#2/#3, titles carrying component and race nature, bodies carrying location/mechanism/"
    "evidence/risk/disposition; numbers backfilled into the resolutions as bidirectional "
    "references). Exclusion families: ISSUE-P06-050 by verification exclusion (empty path channel HB "
    "10/10 green) plus the errata (the truly non-waiting branch is the hit path, already closed "
    "under ISSUE-P07-010 risk disclosure) plus a separate annotation of the lifecycle noise mixed "
    "into the hit-path probes E7/E8 (releaseContext vs ContextIsNil, attributed to the known "
    "B56/B57 lifecycle family, not a new pair, no new fix); ISSUE-P07-006 by lock-copy risk "
    "exclusion (vet warning existence retained as a note; 96B by-value copy is binary-faithful, "
    "the copy shares nothing, 16-goroutine stress 3/3 green). (1) IT: 5 rows OPEN->CLOSED (status/"
    "resolution/updated_at/closed_at coupled change only, the other 111 rows byte-identical; OPEN "
    "set 13->8); CK open_issue_ids follows 13->8. (2) MT MOD-040 reconstructed_function_count "
    "0->261 (same-class systematic drift: B52 closed 261/261 all R06 and set COMPLETED but left "
    "the count column at 0 under the denominator convention later annulled by B64; target = live "
    "FM go-lego 261 rows x FP all-R06 cross-check plus disk implementation audit; col6 and note "
    "only, the analyzed column stays 0 and is disclosed). (3) Zero production face (reconstruction/ "
    "and go.mod/go.sum untouched); FP/MM/FM/dependency plane zero-touch (functions_completed=0; no "
    "p03 re-run); the excerpt validation/run_logs/p09_b65_excerpts.md (ART-P09-0038, EV-P09-007) "
    "is generated in-transaction from the sha-pinned pre-round rerun batch p09b13_cargo_* (dual-"
    "tree gofmt 0 lines + 13 repository packages -race + middleware whole-package -race x10 10 ok "
    "0 race + bare 1 ok + full-module sweep exactly 35 ok 0 FAIL), the 61-file presnap zero-drift "
    "list and the GitHub issue listing. (4) REG 4264->4266 (+ART-P09-0037 self + ART-P09-0038 "
    "excerpt); EVREG 794->795 (+EV-P09-007); VR +VAL-P09-0035/0036 + VAL-P06-002 v184 follow; "
    "BT/PT +P09-B65; SH S-20261219-004; snapshot 036 v183->v184 (4266 rows PASS 0 drift, bump-"
    "before-snapshot). (5) Terminal gate inside the envelope sequentially: common/script self-test "
    "-> --verify -> bare validator -> dual-tree gofmt -> 13 repository packages -race -> "
    "middleware whole-package -race x10 -> bare run -> full-module sweep no skip exactly 35 ok "
    "0 FAIL (no p03 re-run: dependency plane untouched).")

SH_ROW_GOAL = "P09-B65 五竞争族结案登记轮（MOD-011）"
SH_ROW_WORK = ("p09_b12_register.py 生产（ART-P09-0037 自注册，ART-P09-0038 摘录件+EV-P09-007 入册，"
    "快照 v184@4266 行 0 drift，锚点 {T}，零生产面：reconstruction/、go.mod/go.sum 零触碰）；"
    "IT 五竞争族 5 行 OPEN→CLOSED（三条 GitHub 风险披露 issue #1/#2/#3 回填）+MOD-040 计数列 0→261；"
    "终门在信封内顺序跑全绿")
SH_ROW_ARTS = ("ART-P09-0037（本脚本 REGISTRATION_SCRIPT）；ART-P09-0038（摘录件 EVIDENCE）；"
    "EV-P09-007（evidence_registry）")
SH_ROW_NOTES = ("业主裁决 2026-12-20 A 口径同 ISSUE-P07-010：三族实证竞争风险披露结案+GitHub "
    "#1/#2/#3；排除族 050/07-006 结案；生命周期噪声分开关注记；MOD-040 同型计数列漂移更正；"
    "IT 全表仅 5 行耦合变更")
BT_NAME = ("P09 第十二轮（五竞争族结案登记轮）：IT 五族 OPEN→CLOSED+GitHub 风险披露 issue #1/#2/#3"
    "+MOD-040 计数列更正")
BT_STRATEGY = ("登记轮：三族实证竞争按 A 口径（asm 保真+风险披露）结案并建 GitHub 披露 issue 回填"
    "决议；050 验证排除+原文勘误+探针生命周期噪声注记；07-006 锁复制风险排除；MOD-040 计数列 "
    "0→261 现算对账；零生产面")
BT_INPUTS = ("业主裁决（2026-12-20）；B61 独立验证轮（6e2c6fc，EV-P09-004/ART-P09-0031/"
    "p09_b61_excerpts.md）；IT 五族各自现行行；FM/FP MOD-040 对账；p09b13_cargo_* 复跑批+"
    "p09b13_presnap+GitHub issue 列表 p09b13_gh_issues.log")
BT_OUTPUTS = ("IT 5 行 CLOSED;GitHub issues #1/#2/#3;MOD-040 行更正;validation/run_logs/"
    "p09_b65_excerpts.md(ART-P09-0038);EV-P09-007;ART-P09-0037;快照 036 v184(4266 行);"
    "VR VAL-P09-0035/0036;BT/PT/SH/CK/MF 同步")
BT_CRITERIA = ("IT 116 行仅 5 行四列耦合变更+OPEN 集 13→8==CK；三族决议含 GitHub #1/#2/#3 链接与"
    "证据引用；MOD-040 目标值 FM 261 行×FP 全 R06 现算对账=261 且仅 col6/col13 变更；REG "
    "4264→4266；EVREG 794→795；快照 v184 4266 行 PASS 0 drift；终门 13 仓库层包 -race+middleware "
    "十轮+sweep 35/35 信封内全绿；收口后 --verify+裸验证器+ONE-SHOT 拒绝")
BT_NOTE = ("；P09-B65 第十二轮（S-20261219-004）：开批+收口同轮（B22..B64 先例链）——五竞争族结案"
    "+GitHub 风险披露 issue 回填+MOD-040 同型计数列漂移更正；快照 036 v183→v184")
PT_B65_DESC = ("①IT 五族结案：ISSUE-P06-052/059、ISSUE-P07-009 三族实证竞争 A 口径（asm 保真+"
    "风险披露）结案并回填 GitHub #1/#2/#3；ISSUE-P06-050 验证排除+原文勘误+生命周期噪声分开关"
    "注记；ISSUE-P07-006 锁复制风险排除；仅 status/resolution/updated_at/closed_at 四列变更，"
    "其余 111 行字节同一；CK open_issue_ids 13→8。②MT MOD-040 reconstructed_function_count "
    "0→261 同型漂移更正（FM go-lego 261 行×FP R06 现算对账+磁盘实现面核验）。③摘录件 "
    "p09_b65_excerpts.md+EV-P09-007（轮前复跑批+presnap+GitHub 列表）。④REG 4264→4266+快照 v184。"
    "⑤零生产面+终门信封内顺序跑")
PT_B65_CRITERIA = ("IT 5 行 CLOSED 四列耦合+111 行零触碰+OPEN 8==CK；GitHub #1/#2/#3 链接与标题"
    "在册；MOD-040 更正+39 行零触碰；REG 4266 行；快照 v184 4266 行 PASS 0 drift；终门 13 仓库层包 "
    "-race 0 FAIL+middleware -race 十轮+sweep 35 ok 信封内全绿")
PT_B65_NOTE = ("；P09-B65 第十二轮（S-20261219-004）：开批收口同轮；五竞争族结案令（业主 "
    "2026-12-20）+GitHub 风险披露 issue #1/#2/#3；MOD-040 同型计数列漂移更正")

EV_CLAIM = ("P09-B65（S-20261219-004）轮前独立复跑批+presnap+GitHub 列表落盘（零生产面登记轮终门"
    "决定性证据）——双树 gofmt 0 行+13 仓库层包 -race 全覆盖（13/13 rc=0 0 FAIL 0 DATA RACE）+"
    "middleware 整包 -race -count=1 十轮（10 ok 0 race 0 FAIL）+middleware 裸跑 1 ok+app 全模块 "
    "sweep 无 skip 恰 35 ok 0 FAIL；presnap 61 文件（生产/登记非变更面）零漂移清单；GitHub 风险"
    "披露 issue #1/#2/#3 OPEN 列表（标题/URL）；全部于本轮预字节面独立重证（p09b13_presnap 前置"
    "对账=零生产漂移），信封内终门另以 rc=0+OK 断言顺序复跑")
EV_LOC = ("p09b13_cargo_gofmt.log;p09b13_cargo_repo13.log;p09b13_cargo_race.log;p09b13_cargo_bare.log;"
    "p09b13_cargo_sweep.log;p09b13_presnap/target_files.sha;p09b13_gh_issues.log")
EV_NOTES = ("源日志在仓库外 /home/bas/tpg-harness；摘录件逐段带 source+sha256+字节对账锚；摘录件由 "
    "p09_b12_register.py 事务内确定性生成（源 sha256 前置钉扎），预演与生产渲染字节一致；信封内"
    "终门（含 13 仓库层包 -race）为 capture_output 捕获 rc 断言、成功即丢弃（b62/b63 同口径），"
    "在盘决定性证据=本复跑批逐轮落盘；GitHub issue 为仓外公开对象，#1/#2/#3 与决议文本双向引用")
EXCERPT_DESC = ("P09-B65 轮前独立复跑批摘录（EV-P09-007）：双树 gofmt 0 行+13 仓库层包 -race 全覆盖"
    "+middleware 整包 -race 十轮+裸跑+app 全模块 sweep 恰 35 ok 0 FAIL+presnap 61 文件零漂移清单+"
    "GitHub 风险披露 issue #1/#2/#3 列表（7 段 7 文件，sha256 逐文件钉扎；presnap 零生产漂移对证"
    "段）；由 p09_b12_register.py 事务内确定性生成")
GEN_NOTE = ("由 P09-B65 登记轮 p09_b12_register.py（S-20261219-004）在登记事务内确定性生成；源日志"
    "仍在仓库外，sha256 为其身份锚；预演副本与真仓生产对本件的渲染字节一致")

B65_INTRO = (
    "- 背景：P09-B65=五竞争族结案登记轮（业主裁决 2026-12-20，A 口径同 ISSUE-P07-010 先例）：三族"
    "实证竞争（ISSUE-P06-052/059、ISSUE-P07-009）风险披露结案并在 GitHub 创建对应披露 issue "
    "#1/#2/#3；ISSUE-P06-050 验证排除+原文勘误+探针生命周期噪声分开关注记；ISSUE-P07-006 锁复制"
    "风险排除；MOD-040 计数列 0→261 同型漂移更正；零生产面。",
    "- 本件=本轮轮前独立复跑批（p09b13_cargo_*）+presnap+GitHub 列表的决定性摘录：终门全部声称"
    "（双树 gofmt+13 仓库层包 -race 全覆盖+middleware 整包 -race 十轮+裸跑+全模块 sweep）于本轮"
    "预字节面逐轮落盘；信封内终门为 capture_output rc 断言（成功即丢弃，b62/b63 同口径），在盘"
    "决定性证据=本批逐轮原始输出。",
    "- 摘录规则：整文件逐字节原文引用、无增删改写；每段给出源路径+sha256+字节数对账锚。",
    "- 轮次：P09-B65（S-20261219-004；登记脚本 p09_b12_register.py ART-P09-0037）。",
    "- " + GEN_NOTE,
)

B65_ENTRIES = (
    ("E1", "双树 gofmt（cargo）",
     "go-lego/app 双树 gofmt -l 输出 0 行+双 rc=0——终门 gofmt 声称的在盘证据",
     (("p09b13_cargo_gofmt.log", "p09b13_cargo_gofmt.log"),), ""),
    ("E2", "13 仓库层包 -race 全覆盖（cargo）",
     "13 包逐包 -race -count=1：13/13 rc=0、0 FAIL、0 DATA RACE——全模块仓库层面终门覆盖",
     (("p09b13_cargo_repo13.log", "p09b13_cargo_repo13.log"),),
     "GOTOOLCHAIN=go1.21.5 注入+QIHOO_IDC=prod 进程级"),
    ("E3", "middleware 整包 -race 十轮（cargo）",
     "10 轮逐轮落盘 10 ok 0 race 0 FAIL——middleware 终门声称的独立重证",
     (("p09b13_cargo_race.log", "p09b13_cargo_race.log"),), ""),
    ("E4", "middleware 裸跑（cargo）",
     "裸跑 1 ok rc=0",
     (("p09b13_cargo_bare.log", "p09b13_cargo_bare.log"),), ""),
    ("E5", "app 全模块 sweep（cargo）",
     "无 skip 恰 35 ok 0 FAIL——全模块 sweep 终门声称的独立重证",
     (("p09b13_cargo_sweep.log", "p09b13_cargo_sweep.log"),), ""),
    ("E6", "零生产漂移对证（presnap）",
     "本轮 zero-touch 面（生产树+登记非变更面+既有脚本/摘录件）61 文件逐文件 sha256 清单——cargo "
     "复跑批与本轮终字节面的零生产漂移对证锚（run_production 前置逐文件对账；IT/MT 为变更面不入"
     "清单）",
     (("p09b13_presnap/target_files.sha", "p09b13_presnap/target_files.sha"),),
     "GOTOOLCHAIN=go1.21.5 注入+QIHOO_IDC=prod 进程级"),
    ("E7", "GitHub 风险披露 issue #1/#2/#3 创建列表（gh issue list）",
     "#1/#2/#3 OPEN、标题含 [Disclosed race] 与组件/竞争性质、URL 与决议回填一致——仓外披露面的"
     "在盘快照",
     (("p09b13_gh_issues.log", "p09b13_gh_issues.log"),), ""),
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


def cargo_gate_checks():
    """The rerun-batch logs must demonstrably carry the gate claims before they
    are excerpted: gofmt empty / repo13 13-13-0 / race 10-10-10-0 / bare 1-1-0
    / sweep exactly 35-1-0 — checked, not asserted blind."""
    def _lines(name):
        return open(f"{HARNESS_DIR}/{name}", encoding="utf-8").read().splitlines()
    gfmt = _lines("p09b13_cargo_gofmt.log")
    g_rc = [l for l in gfmt if l == "rc=0"]
    g_go = [l for l in gfmt if l.endswith(".go")]
    if (len(g_rc), len(g_go)) != (2, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo gofmt log shape wrong "
                 f"(rc0={len(g_rc)} go-lines={len(g_go)}, want 2/0)")
    r13 = _lines("p09b13_cargo_repo13.log")
    m13 = [l for l in r13 if l.startswith("=== cargo repo13")]
    o13 = [l for l in r13 if l.startswith("ok ")]
    rc13 = [l for l in r13 if l == "rc=0"]
    bad13 = [l for l in r13 if "FAIL" in l or "DATA RACE" in l]
    if (len(m13), len(o13), len(rc13), len(bad13)) != (13, 13, 13, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo repo13 log shape wrong "
                 f"(pkgs={len(m13)} ok={len(o13)} rc0={len(rc13)} bad={len(bad13)}, "
                 f"want 13/13/13/0)")
    race = _lines("p09b13_cargo_race.log")
    oks = [l for l in race if l.startswith("ok ")]
    rcs = [l for l in race if l == "rc=0"]
    marks = [l for l in race if l.startswith("=== cargo -race round")]
    bad = [l for l in race if "FAIL" in l or "DATA RACE" in l]
    if (len(oks), len(rcs), len(marks), len(bad)) != (10, 10, 10, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo race log shape wrong "
                 f"(ok={len(oks)} rc0={len(rcs)} rounds={len(marks)} bad={len(bad)}, "
                 f"want 10/10/10/0)")
    bare = _lines("p09b13_cargo_bare.log")
    b_ok = [l for l in bare if l.startswith("ok ")]
    b_rc = [l for l in bare if l == "rc=0"]
    b_bad = [l for l in bare if "FAIL" in l]
    if (len(b_ok), len(b_rc), len(b_bad)) != (1, 1, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo bare log shape wrong "
                 f"(ok={len(b_ok)} rc0={len(b_rc)} bad={len(b_bad)}, want 1/1/0)")
    sweep = _lines("p09b13_cargo_sweep.log")
    s_ok = [l for l in sweep if l.startswith("ok ")]
    s_rc = [l for l in sweep if l == "rc=0"]
    s_bad = [l for l in sweep if "FAIL" in l]
    if (len(s_ok), len(s_rc), len(s_bad)) != (35, 1, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo sweep log shape wrong "
                 f"(ok={len(s_ok)} rc0={len(s_rc)} bad={len(s_bad)}, want 35/1/0)")


def gh_issue_checks():
    """The GitHub issue listing log must show exactly the three filed
    disclosure issues (numbers #1/#2/#3, OPEN, [Disclosed race] title carrying
    the component, URL matching the backfilled reference)."""
    lines = open(GH_LOG, encoding="utf-8").read().splitlines()
    if len(lines) != 3:
        sys.exit(f"PRECONDITION REFUSAL: GitHub issue listing shape wrong "
                 f"(lines={len(lines)}, want 3)")
    for iid, (url, comp) in IT_GH_REFS.items():
        n = url.rsplit("/", 1)[-1]
        hits = [l for l in lines if l.startswith(f"#{n} OPEN ")
                and "[Disclosed race]" in l and comp in l and url in l]
        if len(hits) != 1:
            sys.exit(f"PRECONDITION REFUSAL: GitHub issue listing lacks the "
                     f"#{n} disclosure entry ({comp})")


def deliverable_findings():
    """Round-specific invariants over the CURRENT disk bytes."""
    f = []
    if not os.path.exists(PRESNAP):
        f.append(f"missing presnap sha list: {PRESNAP}")
    else:
        for line in open(PRESNAP, encoding="utf-8"):
            sha, path = line.split(maxsplit=1)
            path = path.strip()
            if not os.path.exists(f"{ROOT}/{path}"):
                f.append(f"zero-touch target missing: {path}")
                continue
            got = hashlib.sha256(open(f"{ROOT}/{path}", "rb").read()).hexdigest()
            if got != sha:
                f.append(f"zero-touch target drifted: {path} ({got[:12]} != {sha[:12]})")
    for rel in MOD040_DISK_FACES:
        if not os.path.isfile(f"{ROOT}/{rel}"):
            f.append(f"MOD-040 disk implementation face missing: {rel}")
    for m in REPO13_DIRS:
        d = f"{ROOT}/reconstruction/app/internal/web/repository/api_repo/{m}"
        go = [x for x in os.listdir(d) if x.endswith(".go") and not x.endswith("_test.go")] \
            if os.path.isdir(d) else []
        if not go:
            f.append(f"repo13 package has no production .go file: {m}")
            continue
        for x in go:
            if "panic(" in open(os.path.join(d, x), encoding="utf-8").read():
                f.append(f"panic stub present in {m}/{x}")
    for rel in NONREPO4_FACES:
        p = f"{ROOT}/{rel}"
        if os.path.isfile(p):
            continue
        if os.path.isdir(p):
            if not [x for x in os.listdir(p) if x.endswith(".go") and not x.endswith("_test.go")]:
                f.append(f"non-repo face has no production .go file: {rel}")
        else:
            f.append(f"non-repo face missing: {rel}")
    return f


def fp_business_r06(kind, pat):
    """Live cross-check: (business total, R06 count) for one MT module package."""
    fm = common.read_csv(f"{ROOT}/{FM}")
    common.assert_cols(fm, 24, "function_master(fp-check)")
    fpst = {x[0]: x[2] for x in common.read_csv(f"{ROOT}/{FP}")[1:] if x}
    tot = r06 = 0
    for r in fm[1:]:
        if not r or r[9] != "PROJECT_BUSINESS":
            continue
        pkg = r[3]
        if (kind == "eq" and pkg == pat) or (kind == "contains" and pat in pkg):
            tot += 1
            if fpst.get(r[0]) == "R06_IMPLEMENTED":
                r06 += 1
    return tot, r06


def mod040_count():
    """Live cross-check for MOD-040: FM rows whose package_path carries the
    go-lego module prefix, and how many of them are FP R06_IMPLEMENTED."""
    fm = common.read_csv(f"{ROOT}/{FM}")
    common.assert_cols(fm, 24, "function_master(mod040-check)")
    fpst = {x[0]: x[2] for x in common.read_csv(f"{ROOT}/{FP}")[1:] if x}
    tot = r06 = 0
    for r in fm[1:]:
        if not r:
            continue
        pkg = r[3] or ""
        if any(p in pkg for p in MOD040_PKGS):
            tot += 1
            if fpst.get(r[0]) == "R06_IMPLEMENTED":
                r06 += 1
    return tot, r06


def _jdig(obj):
    return hashlib.sha256(json.dumps(obj, ensure_ascii=False,
                                     separators=(",", ":")).encode()).hexdigest()


def _it_pre_digests(it_rows):
    hdr, body = it_rows[0], it_rows[1:]
    other = [r for r in body if r[0] not in IT_CLOSURES]
    tgt = {r[0]: r for r in body if r[0] in IT_CLOSURES}
    keep = {}
    for iid, r in tgt.items():
        keep[iid] = _jdig([r[i] for i in list(range(0, 8)) + list(range(9, 12)) + [13, 14]])
    return _jdig(hdr), _jdig(other), keep, tgt, other


def _it_face_b65(it_rows, fail, post=False):
    """IT pins. Pre: the 5 target rows still OPEN with the pinned keep-digest
    (name/description/artifact_ids/created_at etc.), updated_at pinned, closed
    empty, resolution empty; other 111 rows + header digest pinned; OPEN set
    is the 13-id list. Post: target rows CLOSED with the closure resolution
    and the anchor double-stamp, keep-digest unchanged, other 111 rows equal
    to their pinned digest, OPEN set is the 8-id list."""
    if len(it_rows) - 1 != IT_ROWS or not it_rows:
        fail.append(f"issue_tracker rows {len(it_rows) - 1} != {IT_ROWS}")
        return
    hdr, oth, keep, tgt, other = _it_pre_digests(it_rows)
    if hdr != IT_PRE_DIGESTS["header"]:
        fail.append("issue_tracker header drifted")
    if oth != IT_PRE_DIGESTS["other111"]:
        fail.append("issue_tracker other 111 rows drifted")
    if len(other) != IT_ROWS - 5:
        fail.append(f"issue_tracker non-target rows {len(other)} != 111")
    for iid, want_keep in IT_TARGET_KEEP.items():
        r = tgt.get(iid)
        if r is None:
            fail.append(f"{iid} missing")
            continue
        if keep[iid] != want_keep:
            fail.append(f"{iid} non-changing columns drifted")
        res = r[12] or ""
        if post:
            if r[8] != "CLOSED":
                fail.append(f"{iid} not CLOSED")
            if r[15] != ANCHOR or r[16] != ANCHOR:
                fail.append(f"{iid} updated/closed timestamp not at anchor")
            if res != IT_CLOSURES[iid]:
                fail.append(f"{iid} resolution drifted from the closure text")
            if "【S-20261219-004 结案】" not in res:
                fail.append(f"{iid} closure marker missing")
        else:
            if r[8] != "OPEN":
                fail.append(f"{iid} not at the OPEN pre-state")
            if res != "" or r[16] != "":
                fail.append(f"{iid} resolution/closed_at not empty pre-state")
            if r[15] != IT_TARGET_UPDATED_PRE[iid]:
                fail.append(f"{iid} updated_at drifted off the pre-state")
    if post:
        for iid, (url, comp) in IT_GH_REFS.items():
            res = (tgt.get(iid) or ["", "", "", "", "", "", "", "", "", "", "", "", ""])[12]
            if url not in res:
                fail.append(f"{iid} resolution lacks the GitHub backfill {url}")
    opens = sorted(r[0] for r in it_rows[1:] if r[8] == "OPEN")
    want = sorted(EXPECTED_OPEN if post else EXPECTED_OPEN_PRE)
    if opens != want:
        fail.append(f"issue_tracker OPEN set {len(opens)} ids != {len(want)} expected")


def build_it(it_rows, T):
    out = [r[:] for r in it_rows]
    for iid, res in IT_CLOSURES.items():
        i = common.find_row(out, 0, iid, f"it-{iid}")
        r = out[i]
        if r[8] != "OPEN" or (r[12] or "") != "" or r[16] != "":
            sys.exit(f"PRE-WRITE REFUSAL: it-{iid}: not at the OPEN/empty-resolution pre-state")
        if r[15] != IT_TARGET_UPDATED_PRE[iid]:
            sys.exit(f"PRE-WRITE REFUSAL: it-{iid}: updated_at drifted off the pre-state")
        r[8] = "CLOSED"
        r[12] = res
        r[15] = T
        r[16] = T
    fail = []
    _it_face_b65(out, fail, post=True)
    if fail:
        sys.exit("PRE-WRITE REFUSAL: issue_tracker build check: " + "; ".join(fail))
    return out


def mt_note(want):
    return ("；【S-20261219-004 计数列勘误】reconstructed_function_count 0→" + str(want) +
            "——B52 收口（S-20261216-004）完成 261/261 全 R06 并置 COMPLETED，但计数列按当时"
            "「分母口径惯例（MOD-013 先例）」保持 0；该惯例已随 P09-B64（S-20261219-003，"
            "bf61b03）对 17 行系统性漂移的更正而废止，MOD-040 同型残留于本轮补齐：目标值=FM "
            "本模块 261 行（package_path 含 v.src.corp.qihoo.net/soweb/go-lego）×FP 全 "
            "R06_IMPLEMENTED 现算对账+磁盘实现面核验（go-lego 重建模块在盘）；仅 col6 计数列"
            "与本注记耦合变更（analyzed 列保持 0=P06 仅版本/匹配级识别口径，不动；integrated "
            "列历史口径不一致不动）")


def _mt_digests(mt_rows):
    hdr, body = mt_rows[0], mt_rows[1:]
    other = [r for r in body if r[0] != "MOD-040"]
    r40 = [r for r in body if r[0] == "MOD-040"][0]
    keep = [r40[i] for i in range(14) if i not in (6, 13)]
    return _jdig(hdr), _jdig(other), _jdig(keep), r40, other


def build_mt(mt_rows):
    out = [r[:] for r in mt_rows]
    i = common.find_row(out, 0, "MOD-040", "mt-MOD-040")
    r = out[i]
    if r[6] != "0" or ("计数列勘误】" in (r[13] or "")) or r[9] != "COMPLETED":
        sys.exit(f"PRE-WRITE REFUSAL: mt-MOD-040 pre-state drifted (col6={r[6]!r})")
    tot, r06 = mod040_count()
    if (tot, r06) != (MOD040_TARGET, MOD040_TARGET):
        sys.exit(f"PRE-WRITE REFUSAL: MOD-040 live FM/FP cross-check failed "
                 f"(go-lego rows={tot} r06={r06}, want {MOD040_TARGET})")
    note = mt_note(MOD040_TARGET)
    r[6] = str(MOD040_TARGET)
    r[13] = (r[13] or "") + note
    return out


def _mt_changed_ok(pre_rows, post_rows, fail):
    """Row-level coupling assert: non-target rows byte-identical; MOD-040 row
    changes exactly col6 (to the live cross-checked target) and col13 (the
    appended note)."""
    if len(post_rows) != len(pre_rows) or len(post_rows) - 1 != MT_ROWS \
            or post_rows[0] != pre_rows[0]:
        fail.append("module_tasks: header/row-count drifted")
        return
    for j in range(1, len(post_rows)):
        a, b = pre_rows[j], post_rows[j]
        if a[0] != "MOD-040":
            if a != b:
                fail.append(f"module_tasks: non-target row modified: {a[0]}")
            continue
        note = mt_note(MOD040_TARGET)
        if a[:6] != b[:6] or b[6] != str(MOD040_TARGET) \
                or a[7:13] != b[7:13] or not (b[13] or "").endswith(note):
            fail.append("module_tasks: MOD-040 row moved beyond the coupling")

# --------------------------- builders -----------------------------------------

def build_registry(ar0, T, blob_base=None):
    """Appends the excerpt row (ART-P09-0038) then the self-row (ART-P09-0037).
    blob_base defaults to ROOT; dry-run/self-test callers pass a directory
    holding placeholder excerpt bytes (row-count only)."""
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
        related="ART-P07-0048;ART-P09-0035"), "append-self")
    return rows


def build_evreg(ev_rows, T):
    row = [EV_ID, "", "", "RUN_LOG_EXCERPT", "E3", HARNESS_DIR, EV_LOC,
           EXCERPT[1], EV_CLAIM, "A", "VERIFIED", T, EV_NOTES]
    return common.append_row(ev_rows, row, "EV-P09-006", "append-ev")


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i = common.find_row(out, 0, "VAL-P06-002", "vr-follow")
    if out[i][14] != T:
        if out[i][14] != PREV_ANCHOR:
            sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 executed_at drifted")
        out[i][14] = T
    if SNAP184_FOLLOW in (out[i][15] or ""):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v184 marker already present")
    if not (out[i][15] or "").endswith(b11.SNAP183_FOLLOW):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 note tail drifted (want v183 follow)")
    out[i][15] = out[i][15] + SNAP184_FOLLOW
    for d in (VR_VAL_0035, VR_VAL_0036):
        row = [d["vid"], d["vtype"], d["scope_type"], d["scope_id"], d["tname"],
               d["tenv"], BINARY_ID, "-", d["expect"], d["actual"], "PASS", "-",
               d["ev"], d["art"], T, d["notes"]]
        out = common.append_row(out, row, None, f"append-{d['vid']}")
    return out


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-19", SH_ROW_GOAL, "P09", BATCH, "-", SH_ROW_WORK.replace("{T}", T),
           SH_ROW_ARTS, "0", "0", "0", "tracking/session/session_checkpoint.json",
           CK_B65_NEXT_PLAN, SH_ROW_NOTES]
    return common.append_row(sh_rows, row, PREV_SESSION, "append-sh")


def build_pt(pt_rows, T):
    row = [BATCH, "P09", BT_NAME, PT_B65_DESC, "P09-B64", "P1_HIGH", "COMPLETED",
           "AI", BATCH, BT_INPUTS, BT_OUTPUTS, PT_B65_CRITERIA, T, T, PT_B65_NOTE]
    return common.append_row(pt_rows, row, "P09-B64", "append-pt")


def build_bt(bt_rows):
    row = [BATCH, "MOD-011", BT_NAME, BT_STRATEGY, "", "0", "P1_HIGH", "P09-B64",
           "2", "2", "COMPLETED", SESSION, BT_INPUTS, BT_OUTPUTS, BT_CRITERIA,
           BT_NOTE]
    return common.append_row(bt_rows, row, "P09-B64", "append-bt")


def build_ck(c, T):
    new_c = common.checkpoint_update(
        c,
        {"current_phase": MF_STATUS, "current_batch_id": BATCH,
         "last_session_id": SESSION, "last_completed_task_id": BATCH,
         "last_checkpoint_time": T, "next_session_plan": CK_B65_NEXT_PLAN},
        want={"current_phase": MF_STATUS, "current_batch_id": "P09-B64",
              "current_module_id": "MOD-011", "last_completed_task_id": "P09-B64",
              "last_checkpoint_time": PREV_ANCHOR, "last_session_id": PREV_SESSION},
        notes_append=CK_B65_NOTE, notes_spent_marker=CK_B65_PREFIX,
        notes_guard_prefix=CK_B64_PREFIX, tag="ck-b65",
        open_issue_remove=("ISSUE-P06-050", "ISSUE-P06-052", "ISSUE-P06-059",
                           "ISSUE-P07-006", "ISSUE-P07-009"))
    if new_c["open_issue_ids"] != EXPECTED_OPEN:
        sys.exit("FATAL: checkpoint open_issue_ids post-state drifted (want the 8-id list)")
    if CK_B64_PREFIX not in new_c["notes"] or CK_B63_PREFIX not in new_c["notes"] \
            or CK_B62_PREFIX not in new_c["notes"]:
        sys.exit("FATAL: checkpoint 2-hop history broken in the built notes")
    return new_c


def build_mf(m, T):
    return common.manifest_update(
        m, MF_B65_NOTE, MF_B65_PREFIX, MF_B64_PREFIX,
        status_expect=MF_STATUS, binary_id_expect=BINARY_ID, tag="mf-b65")


def bump_snap_row(r36, snap_path, T):
    if r36[10] != "183" or (r36[13] or "").endswith(SNAP184_DESC) \
            or r36[11] != PREV_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: {SNAP_ROW} not at the v183 pre-state")
    r = r36[:]
    r[8] = str(os.path.getsize(snap_path))
    r[9] = hashlib.sha256(open(snap_path, "rb").read()).hexdigest()
    r[10] = "184"
    r[11] = T
    r[12] = SESSION
    r[13] = r[13] + SNAP184_DESC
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
                 f"P09-B65 anchor {ANCHOR}")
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
    if byid.get(SNAP_ROW) is not None and byid[SNAP_ROW][10] == "184":
        hits.append("artifact_registry: ART-P06-036 already at v184")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_B65_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: the P09-B65 paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_B65_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: the P09-B65 paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-20:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    if any(r and r[0] in ("VAL-P09-0035", "VAL-P09-0036") for r in _vr0[1:]):
        hits.append("validation_results: VAL-P09-0035/0036 row already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP184_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v184 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0 = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0, 16, "batch_tasks(guard)")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        hits.append("batch_tasks: P09-B65 row already present")
    _pt0 = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0, 15, "project_tasks(guard)")
    if any(r and r[0] == BATCH for r in _pt0[1:]):
        hits.append("project_tasks: P09-B65 row already present")
    if os.path.exists(f"{ROOT}/{EXCERPT_DIR}/{EXCERPT[0]}"):
        hits.append(f"excerpt file already present: {EXCERPT_DIR}/{EXCERPT[0]}")
    _ev0 = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(_ev0, 13, "evidence_registry(guard)")
    if any(r and r[0] == EV_ID for r in _ev0[1:]):
        hits.append("evidence_registry: EV-P09-007 row already present")
    _it0 = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(_it0, 17, "issue_tracker(guard)")
    _iby = {r[0]: r for r in _it0[1:]}
    for iid in IT_CLOSURES:
        r = _iby.get(iid)
        if r is not None and (r[8] != "OPEN" or "【S-20261219-004 结案】" in (r[12] or "")):
            hits.append(f"issue_tracker: {iid} already closed/annotated")
    if _iby.get("ISSUE-P07-010") is None or _iby["ISSUE-P07-010"][8] != "CLOSED":
        hits.append("issue_tracker: ISSUE-P07-010 not at the B62 CLOSED state")
    _mtg = common.read_csv(f"{ROOT}/{MT}")
    for r in _mtg[1:]:
        if r and r[0] == "MOD-040" and (r[6] != "0" or "计数列勘误】" in (r[13] or "")):
            hits.append("module_tasks: MOD-040 already corrected")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != MF_STATUS \
            or _ck0.get("current_phase") != MF_STATUS \
            or _ck0.get("current_batch_id") != "P09-B64" \
            or _ck0.get("current_module_id") != "MOD-011" \
            or _ck0.get("last_completed_task_id") != "P09-B64" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-B64 state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the B64 base")
    if _ck0.get("next_session_plan") != b11.CK_B64_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    _ckn = _ck0.get("notes", "")
    if CK_B65_PREFIX in _ckn or CK_B64_PREFIX not in _ckn \
            or CK_B63_PREFIX not in _ckn or CK_B62_PREFIX not in _ckn:
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted (2-hop chain)")
    if _ck0.get("open_issue_ids") != EXPECTED_OPEN_PRE:
        sys.exit("PRECONDITION REFUSAL: checkpoint open_issue_ids drifted "
                 "(want the 13-id pre list)")
    if _mf0.get("status") != MF_STATUS or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    _mfn = _mf0.get("notes", "")
    if MF_B65_PREFIX in _mfn or MF_B64_PREFIX not in _mfn \
            or MF_B63_PREFIX not in _mfn or MF_B62_PREFIX not in _mfn \
            or MF_B61_PREFIX not in _mfn or MF_B60_PREFIX not in _mfn:
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted (2-hop chain)")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={(ar0[-1][0] if ar0 and ar0[-1] else None)!r})")
    for aid, rel, want_v in (ZERO_TOUCH_FACES + B60_ZT_FACES + B61_ZT_FACES
                             + B62_ZT_FACES + B63_ZT_FACES + B64_ZT_FACES):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    if len(_vr0) - 1 != VR_ROWS_PRE or not _vr0 or not _vr0[-1] \
            or _vr0[-1][0] != "VAL-P09-0034":
        sys.exit("PRECONDITION REFUSAL: validation_results rows/tail drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(b11.SNAP183_FOLLOW) \
            or b10.SNAP182_FOLLOW not in _v2m[0][15]:
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v183 tail state")
    r036 = byid.get(SNAP_ROW)
    if r036 is None or r036[10] != "183" \
            or not (r036[13] or "").endswith(b11.SNAP183_DESC):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v183 pin")
    snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if snap0.get("rows_total") != SNAP_ROWS_PRE or snap0.get("result") != "PASS" \
            or snap0.get("executed_at") != r036[11] or r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_ev0) - 1 != EVREG_ROWS_PRE or not _ev0 or not _ev0[-1] \
            or _ev0[-1][0] != "EV-P09-006":
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: session_history rows/tail drifted")
    if len(_bt0) - 1 != BT_ROWS_PRE or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != "P09-B64" or _bt0[-1][10] != "COMPLETED":
        sys.exit("PRECONDITION REFUSAL: batch_tasks tail drifted")
    if len(_pt0) - 1 != PT_ROWS_PRE or not _pt0 or not _pt0[-1] \
            or _pt0[-1][0] != "P09-B64":
        sys.exit("PRECONDITION REFUSAL: project_tasks drifted")
    if len(_it0) - 1 != IT_ROWS or not _it0 or not _it0[-1] \
            or _it0[-1][0] != "ISSUE-P09-001" or _it0[-1][8] != "CLOSED":
        sys.exit("PRECONDITION REFUSAL: issue_tracker tail drifted")
    _ib_fail = []
    _it_face_b65(_it0, _ib_fail, post=False)
    if _ib_fail:
        sys.exit("PRECONDITION REFUSAL: issue_tracker drifted: " + "; ".join(_ib_fail))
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
    _mth, _mto, _mtk, _r40, _ = _mt_digests(_mt0)
    if _mth != MT_PRE_DIGESTS["header"] or _mto != MT_PRE_DIGESTS["other39"] \
            or _mtk != MT_PRE_DIGESTS["mod040keep"]:
        sys.exit("PRECONDITION REFUSAL: MT pre-state digest drifted (header/other39/MOD-040 static)")
    if _r40[6] != "0" or "计数列勘误】" in (_r40[13] or "") or _r40[9] != "COMPLETED":
        sys.exit("PRECONDITION REFUSAL: MT MOD-040 not at the 0-count pre-state")
    _m040 = mod040_count()
    if _m040 != (MOD040_TARGET, MOD040_TARGET):
        sys.exit(f"PRECONDITION REFUSAL: MOD-040 live FM/FP cross-check failed {_m040}")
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
    cargo_gate_checks()
    gh_issue_checks()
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
                 "— the disk plane must equal the B64 terminal byte-for-byte")
    for tree in (GOLEGO, APP):
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/{tree}"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean on {tree}: "
                     f"{r.stdout.strip()[:200]}")

    # ---- dry-run builders on the pre-state ----
    new_it_dry = build_it(_it0, T)
    if len(new_it_dry) - 1 != IT_ROWS:
        sys.exit(f"DRY-RUN FAIL: final IT rows {len(new_it_dry) - 1} != {IT_ROWS}")
    new_mt_dry = build_mt(_mt0)
    if len(new_mt_dry) - 1 != MT_ROWS:
        sys.exit(f"DRY-RUN FAIL: final MT rows {len(new_mt_dry) - 1} != {MT_ROWS}")
    _f = []
    _mt_changed_ok(_mt0, new_mt_dry, _f)
    if _f:
        sys.exit("DRY-RUN FAIL: MT coupling check:\n" + "\n".join(_f))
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
        CK_B65_NOTE, MF_B65_NOTE, SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES, SH_ROW_ARTS, CK_B65_NEXT_PLAN, SNAP184_FOLLOW, SNAP184_DESC,
        SELF_DESC, BT_NAME, BT_STRATEGY, BT_INPUTS, BT_OUTPUTS, BT_CRITERIA,
        BT_NOTE, PT_B65_DESC, PT_B65_CRITERIA, PT_B65_NOTE, EV_CLAIM, EV_LOC,
        EXCERPT_DESC, GEN_NOTE, EV_NOTES,
        IT_050_RES, IT_052_RES, IT_059_RES, IT_006_RES, IT_009_RES,
        mt_note(MOD040_TARGET), MT_040_NOTE,
        VR_VAL_0035["tname"], VR_VAL_0035["tenv"], VR_VAL_0035["expect"],
        VR_VAL_0035["actual"], VR_VAL_0035["notes"],
        VR_VAL_0036["tname"], VR_VAL_0036["tenv"], VR_VAL_0036["expect"],
        VR_VAL_0036["actual"], VR_VAL_0036["notes"],
        *(B65_INTRO),
        *(x[1] + x[2] + x[4] for x in B65_ENTRIES))

    # ============ Transaction ============
    plane = [REG, SNAP, VR, SH, CK, MF, BT, PT, EVREG, IT, FP, MT, MM, FM,
             DEPCSV, P03REP, P03VAL,
             GO_MOD, GO_SUM,
             "automation/scripts/p09_b58_dep_matrix.py",
             "analysis/dependencies/dep_feature_matrix.json",
             "analysis/dependencies/dep_feature_matrix.md", W46_TEST_REL,
             MOD040,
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
             SCRIPT_REL]
    plane += [rel for _, rel, _ in ZERO_TOUCH_FACES + B60_ZT_FACES + B61_ZT_FACES
              + B62_ZT_FACES + B63_ZT_FACES + B64_ZT_FACES]
    plane = sorted(set(f"{ROOT}/{x}" for x in plane))
    states = common.save_states(plane)
    created = []
    try:
        # ---- (a) the excerpt file ----
        os.makedirs(f"{ROOT}/{EXCERPT_DIR}", exist_ok=True)
        ex_p = f"{ROOT}/{EXCERPT_DIR}/{EXCERPT[0]}"
        ex_text = render_excerpts(HARNESS_DIR,
                                  "P09-B65 轮前独立复跑批摘录（EV-P09-007；ART-P09-0038）",
                                  B65_INTRO, B65_ENTRIES)
        common.atomic_write(ex_p, ex_text.encode("utf-8"))
        created.append(ex_p)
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
        # ---- (c) IT ----
        _it1 = common.read_csv(f"{ROOT}/{IT}")
        if common.rows_to_bytes(_it1) != common.rows_to_bytes(_it0):
            sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker moved before step (c)")
        new_it = build_it(_it1, T)
        common.atomic_write(f"{ROOT}/{IT}", common.rows_to_bytes(new_it))
        common.assert_cols(common.read_csv(f"{ROOT}/{IT}"), 17, "issue_tracker(final)")
        # ---- (d) MT ----
        _mt1 = common.read_csv(f"{ROOT}/{MT}")
        if common.rows_to_bytes(_mt1) != common.rows_to_bytes(_mt0):
            sys.exit("FATAL: ZERO-TOUCH violated: module_tasks moved before step (d)")
        new_mt = build_mt(_mt1)
        common.atomic_write(f"{ROOT}/{MT}", common.rows_to_bytes(new_mt))
        common.assert_cols(common.read_csv(f"{ROOT}/{MT}"), 14, "module_tasks(final)")
        # ---- (e) tracking planes ----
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
        # ---- (f) registry ----
        new_ar = build_registry(ar0, T)
        if len(new_ar) - 1 != FINAL_ROWS:
            sys.exit(f"FATAL: final registry rows {len(new_ar) - 1} != {FINAL_ROWS}")
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")
        # ---- (g) snapshot regeneration + the 036 bump (bump BEFORE snapshot) ----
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
        # ---- disk recompute ----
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
        for aid, rel, _ in ZERO_TOUCH_FACES + B60_ZT_FACES + B61_ZT_FACES \
                + B62_ZT_FACES + B63_ZT_FACES + B64_ZT_FACES:
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}"):
                sys.exit(f"FATAL: the zero-touch face {aid} drifted")
        # ---- zero-touch integrity ----
        common.assert_zero_touch(states, [f"{ROOT}/{x}" for x in
            ("AGENTS.md", FP, MM, FM, DEPCSV, P03REP, P03VAL,
             GO_MOD, GO_SUM, "automation/scripts/p09_b58_dep_matrix.py",
             "analysis/dependencies/dep_feature_matrix.json",
             "analysis/dependencies/dep_feature_matrix.md", W46_TEST_REL,
             MOD040,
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
             "automation/scripts/p09_b11_register.py")]
            + [f"{ROOT}/{rel}" for _, rel, _ in ZERO_TOUCH_FACES + B60_ZT_FACES
               + B61_ZT_FACES + B62_ZT_FACES + B63_ZT_FACES + B64_ZT_FACES])
        for rel in (VR, SH, CK, MF, BT, PT, REG, SNAP, IT, MT):
            if open(f"{ROOT}/{rel}", "rb").read() == states[f"{ROOT}/{rel}"]:
                sys.exit(f"FATAL: expected-change face byte-identical: {rel}")
        _ev_now = common.read_csv(f"{ROOT}/{EVREG}")
        if len(_ev_now) - 1 != EVREG_ROWS_FINAL \
                or not common.snapshot_prefix(states, f"{ROOT}/{EVREG}") \
                or _ev_now[-1][0] != EV_ID or _ev_now[-1][11] != T:
            sys.exit("FATAL: ZERO-TOUCH violated: evidence_registry moved beyond "
                     "the single EV append")
        if [r[:] for r in _ev_now[:EVREG_ROWS_PRE + 1]] != [r[:] for r in _ev0]:
            sys.exit("FATAL: ZERO-TOUCH violated: evidence_registry pre-round rows modified")
        _it_now = common.read_csv(f"{ROOT}/{IT}")
        _itf = []
        _it_face_b65(_it_now, _itf, post=True)
        if _itf:
            sys.exit("FATAL: item_tracker post-write check: " + "; ".join(_itf))
        # the only changed IT cells are the 4 coupled columns of the 5 target rows
        for _a, _b2 in zip(_it0, _it_now):
            if _a[0] in IT_CLOSURES:
                if _b2[:8] != _a[:8] or _b2[9:12] != _a[9:12] \
                        or _b2[13:15] != _a[13:15] \
                        or _b2[8] != "CLOSED" or _b2[15] != T or _b2[16] != T \
                        or _b2[12] != IT_CLOSURES[_a[0]]:
                    sys.exit(f"FATAL: ZERO-TOUCH violated: IT {_a[0]} moved beyond the 4-column coupling")
            elif _a != _b2:
                sys.exit(f"FATAL: ZERO-TOUCH violated: IT non-target row modified: {_a[0]}")
        if common.read_csv(f"{ROOT}/{FP}") != [r[:] for r in _fp0]:
            sys.exit("FATAL: ZERO-TOUCH violated: function_progress rows modified")
        _mt_now = common.read_csv(f"{ROOT}/{MT}")
        _f = []
        _mt_changed_ok(_mt0, _mt_now, _f)
        if _f:
            sys.exit("FATAL: ZERO-TOUCH violated: module_tasks coupling:\n"
                     + "\n".join(_f))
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
                        or _b2[15] != _a[15] + SNAP184_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v184 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        if _vr_now[-2][0] != "VAL-P09-0035" or _vr_now[-2][10] != "PASS" \
                or _vr_now[-2][14] != T \
                or _vr_now[-1][0] != "VAL-P09-0036" or _vr_now[-1][10] != "PASS" \
                or _vr_now[-1][14] != T:
            sys.exit("FATAL: ZERO-TOUCH violated: the VAL-P09-0035/0036 append rows moved")
        if open(f"{ROOT}/{CK}", "rb").read() != common.dump_json_nl(new_ck):
            sys.exit("FATAL: ZERO-TOUCH violated: checkpoint moved beyond the built state")
        if open(f"{ROOT}/{MF}", "rb").read() != common.dump_json_nl(new_mf):
            sys.exit("FATAL: ZERO-TOUCH violated: manifest moved beyond the built state")
        _ck_f = json.load(open(f"{ROOT}/{CK}", encoding="utf-8"))
        _it_open_now = [x[0] for x in _it_now[1:] if x[8] == "OPEN"]
        if sorted(_ck_f["open_issue_ids"]) != sorted(_it_open_now) \
                or len(_it_open_now) != 8:
            sys.exit("FATAL: checkpoint open_issue_ids != the issue_tracker OPEN set")
        f = deliverable_findings()
        if f:
            sys.exit("FATAL: deliverable findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))

        # ---- POST-WRITE TERMINAL GATE: strictly sequential ----
        for path, args, marker in (
                (f"{ROOT}/automation/scripts/p07_register_common.py",
                 ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--verify",), "P09B12 VERIFY PASS")):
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
        for _m in REPO13_DIRS:
            t = subprocess.run(["go", "test", "-race", "-count=1",
                                f"./internal/web/repository/api_repo/{_m}/..."],
                               capture_output=True, text=True,
                               cwd=f"{ROOT}/{APP}", timeout=3600,
                               env=_go_env("prod"))
            _tout = t.stdout + t.stderr
            if t.returncode != 0 or "FAIL" in _tout or "DATA RACE" in _tout \
                    or "ok  " not in t.stdout:
                sys.exit(f"FATAL: terminal gate failed (repo13 -race {_m} "
                         f"rc={t.returncode}, VR row VAL-P09-0035); rolling back "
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
                         f"VAL-P09-0035); rolling back all files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1",
                            "./internal/router/middleware/"],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        if t.returncode != 0 or "FAIL" in _tout or "ok  " not in t.stdout:
            sys.exit(f"FATAL: terminal gate failed (middleware bare run "
                     f"rc={t.returncode}, VR row VAL-P09-0035); rolling back all "
                     f"files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1", "-p", "1", "./..."],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        _ok_n = len([ln for ln in _tout.splitlines() if ln.startswith("ok ")])
        if t.returncode != 0 or "FAIL" in _tout or _ok_n != 35:
            sys.exit(f"FATAL: terminal gate failed (app sweep rc={t.returncode}, "
                     f"ok={_ok_n} want 35, VR row VAL-P09-0035); rolling back all "
                     f"files\n{_tout[-1200:]}")
    except BaseException:
        common.rollback(states)
        raise
    finally:
        os.chdir(os.path.abspath(os.path.dirname(__file__)))

    print("OK P09-B65 written with anchor " + T)
    print("  the P09 twelfth round (five-family closure registration, the owner "
          "adjudication of 2026-12-20, same A-form as ISSUE-P07-010): issue_tracker "
          "5 rows OPEN->CLOSED (ISSUE-P06-052/059 + ISSUE-P07-009 empirically "
          "confirmed competing families closed under risk disclosure with the "
          "matching GitHub disclosure issues #1/#2/#3 backfilled; ISSUE-P06-050 "
          "verification exclusion + errata + separate lifecycle-noise annotation; "
          "ISSUE-P07-006 lock-copy risk exclusion; the other 111 rows byte-"
          "identical; OPEN set 13->8); MT MOD-040 reconstructed_function_count "
          "0->261 same-class drift fixed against live FM/FP counts; the excerpt "
          "validation/run_logs/p09_b65_excerpts.md (ART-P09-0038, EV-P09-007) "
          "generated in-transaction from the 7 sha-pinned pre-round sources; zero "
          "production face; ART-P09-0037 (this script) + ART-P09-0038 registered "
          "(REG 4264->4266); VR +VAL-P09-0035/0036 + VAL-P06-002 v184 follow; "
          "BT/PT +P09-B65, SH S-20261219-004, snapshot 036 v184 (4266 rows PASS 0 "
          "drift); the terminal gate ran common/script self-test + --verify + "
          "bare validator + dual-tree gofmt + 13 repository packages -race + "
          "middleware whole-package -race x10 + bare run + full-module sweep "
          "with NO skip, sequentially INSIDE the envelope (no p03 re-run: the "
          "dependency plane is untouched)")


# ------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the P09-B65 terminal state "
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
    cargo_gate_checks()
    gh_issue_checks()
    ex_raw = open(ex_p, "rb").read().decode("utf-8")
    if ex_raw != render_excerpts(HARNESS_DIR,
                                 "P09-B65 轮前独立复跑批摘录（EV-P09-007；ART-P09-0038）",
                                 B65_INTRO, B65_ENTRIES):
        sys.exit("VERIFY FAIL: the excerpt file does not equal its deterministic "
                 "render from the pinned sources")
    for aid, rel, want_v in (ZERO_TOUCH_FACES + B60_ZT_FACES + B61_ZT_FACES
                             + B62_ZT_FACES + B63_ZT_FACES + B64_ZT_FACES):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk state "
                     "(zero-touch)")
    rfp = byid.get(FP_ROW_ART)
    if rfp is None or rfp[10] != "92" or rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v92 pin")
    f = deliverable_findings()
    if f:
        sys.exit("VERIFY FAIL: deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != "184" or not (r36[13] or "").endswith(SNAP184_DESC) \
            or r36[11] != ANCHOR:
        sys.exit("VERIFY FAIL: 036 not at v184")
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
            or ck.get("next_session_plan") != CK_B65_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint phase/batch/module pointers drifted")
    if ck.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit(f"VERIFY FAIL: open_issue_ids not at the 8-id post state "
                 f"({ck.get('open_issue_ids')})")
    if CK_B65_PREFIX not in ck.get("notes", "") \
            or CK_B64_PREFIX not in ck.get("notes", "") \
            or CK_B63_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    s65 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s65) != 1 or s65[0][4] != BATCH or s65[0][3] != "P09" \
            or s65[0][8] != "0" or s65[0][10] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS or mf.get("binary_id") != BINARY_ID \
            or MF_B65_PREFIX not in mf.get("notes", "") \
            or MF_B64_PREFIX not in mf.get("notes", "") \
            or MF_B63_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/P09-B65 paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    if len(vr) - 1 != VR_ROWS_FINAL or not vr or not vr[-1] \
            or vr[-1][0] != "VAL-P09-0036":
        sys.exit("VERIFY FAIL: validation_results rows/tail drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP184_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v184 follow state")
    for m in (b9.SNAP172_FOLLOW, b9.SNAP173_FOLLOW, b9.SNAP174_FOLLOW,
              b9.SNAP175_FOLLOW, b9.SNAP176_FOLLOW, b9.SNAP177_FOLLOW,
              b9.SNAP178_FOLLOW, b9.SNAP179_FOLLOW, b9.SNAP180_FOLLOW,
              b9.SNAP181_FOLLOW, b10.SNAP182_FOLLOW, b11.SNAP183_FOLLOW):
        if m not in _v2[0][15]:
            sys.exit("VERIFY FAIL: VAL-P06-002 snapshot-follow chain broken")
    r35 = [x for x in vr[1:] if x and x[0] == "VAL-P09-0035"]
    r36v = [x for x in vr[1:] if x and x[0] == "VAL-P09-0036"]
    if len(r35) != 1 or r35[0][10] != "PASS" or r35[0][14] != ANCHOR \
            or r35[0][3] != SELF_ART or r35[0][12] != EV_ID:
        sys.exit("VERIFY FAIL: the VAL-P09-0035 row missing/not-PASS/drifted")
    if len(r36v) != 1 or r36v[0][10] != "PASS" or r36v[0][14] != ANCHOR \
            or r36v[0][3] != SELF_ART:
        sys.exit("VERIFY FAIL: the VAL-P09-0036 row missing/not-PASS/drifted")
    ev = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_FINAL or not ev or not ev[-1] \
            or ev[-1][0] != EV_ID or ev[-1][3] != "RUN_LOG_EXCERPT" \
            or ev[-1][7] != EXCERPT_ART or ev[-1][11] != ANCHOR \
            or ev[-1][9] != "A" or ev[-1][10] != "VERIFIED":
        sys.exit("VERIFY FAIL: evidence_registry not at the 795-row EV-P09-007 state")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P09-001" or it[-1][8] != "CLOSED":
        sys.exit("VERIFY FAIL: issue_tracker tail not at the ISSUE-P09-001 CLOSED state")
    _ifail = []
    _it_face_b65(it, _ifail, post=True)
    if _ifail:
        sys.exit("VERIFY FAIL: issue_tracker drifted: " + "; ".join(_ifail))
    _it_open_now = [x[0] for x in it[1:] if x[8] == "OPEN"]
    if sorted(_it_open_now) != sorted(EXPECTED_OPEN) or len(_it_open_now) != 8:
        sys.exit(f"VERIFY FAIL: the IT OPEN set != the 8-id checkpoint list "
                 f"({len(_it_open_now)} open rows)")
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
    common.assert_cols(mt, 14, "module_tasks(verify)")
    mm = common.read_csv(f"{ROOT}/{MM}")
    if len(mt) - 1 != MT_ROWS or any(x[9] != "COMPLETED" for x in mt[1:]) \
            or len(mm) - 1 != MM_ROWS or any(x[11] != "COMPLETED" for x in mm[1:]):
        sys.exit("VERIFY FAIL: MT/MM not all-COMPLETED")
    _mth, _mto, _mtk, _r40, _ = _mt_digests(mt)
    if _mth != MT_PRE_DIGESTS["header"] or _mto != MT_PRE_DIGESTS["other39"] \
            or _mtk != MT_PRE_DIGESTS["mod040keep"]:
        sys.exit("VERIFY FAIL: MT header/other39/MOD-040 static drifted")
    if _r40[6] != str(MOD040_TARGET) or not (_r40[13] or "").endswith(mt_note(MOD040_TARGET)):
        sys.exit("VERIFY FAIL: MT MOD-040 not at the corrected 261 state")
    if mod040_count() != (MOD040_TARGET, MOD040_TARGET):
        sys.exit("VERIFY FAIL: MOD-040 live FM/FP cross-check drifted")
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
    print("P09B12 VERIFY PASS: registry 4266 rows at the P09-B65 terminal state; "
          "ART-P09-0037 (this script) + ART-P09-0038 (the pre-round rerun-batch "
          "excerpts) reg==disk and the excerpt equals its deterministic render "
          "from the 7 pinned sources; EV-P09-007 at the 795-row registry state; "
          "the issue_tracker 5 closure rows at the 4-column coupled CLOSED state "
          "(GitHub #1/#2/#3 backfilled in the 3 empirical resolutions) with the "
          "other 111 rows byte-identical and the OPEN set 8 == CK open_issue_ids; "
          "MT MOD-040 corrected 0->261 against the live FM/FP counts with the "
          "other 39 rows byte-identical; VR VAL-P09-0035/0036 PASS + VAL-P06-002 "
          "v184 follow with the full v172..v184 chain; CK/MF pointers at P09-B65 "
          "with 2-hop history intact; snapshot 036 v184 pins the on-disk PASS "
          "record (4266 rows 0 drift); BT/PT +P09-B65, SH S-20261219-004; FP/MM/"
          "FM/go.mod/go.sum/matrix json+md/dep csv v4/report v5/p03 validator "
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
    # cargo_gate_checks + gh_issue_checks over the real pinned logs
    cargo_gate_checks()
    gh_issue_checks()
    # build_it: guard refusals (synthetic)
    _h17 = ["h"] * 17
    # build_it guard refusals on synthetic rows (the digests are pinned to the
    # real file; the full IT face is exercised on the live state in verify)
    _mkrow = lambda iid, st, res, upd, closed: [iid, "t", "ti", "d", "rf", "rm",
        "p", "s", st, "ds", "b", "ps", res, "a", "c", upd, closed]
    _one = [_h17, _mkrow(sorted(IT_CLOSURES)[0], "OPEN", "", "2026-11-01T00:00:00Z", "")]
    try:
        build_it(_one, _t)
        sys.exit("SELF-TEST FAIL: build_it accepted a wrong updated_at pre-state")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _one2 = [_h17, _mkrow(sorted(IT_CLOSURES)[0], "CLOSED", "x", "2026-11-01T00:00:00Z", "2026-11-01T00:00:00Z")]
    try:
        build_it(_one2, _t)
        sys.exit("SELF-TEST FAIL: build_it accepted a spent row")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # build_mt: happy + coupling + spent/drift refusals (synthetic via monkey data)
    _mt = [[_id] + ["x"] * 13 for _id in
           [f"MOD-{k:03d}" for k in range(MT_ROWS - 1)] + ["MOD-040"]]
    _mt.insert(0, ["h"] * 14)
    _i40 = common.find_row(_mt, 0, "MOD-040", "st40")
    _mt[_i40][4] = "261"; _mt[_i40][6] = "0"; _mt[_i40][9] = "COMPLETED"
    assert mt_note(MOD040_TARGET) == MT_040_NOTE, "mt_note != MT_040_NOTE"
    _saved_mc = mod040_count
    globals()["mod040_count"] = lambda: (261, 261)
    try:
        _mt2 = build_mt(_mt)
        assert _mt2[_i40][6] == "261" and _mt2[_i40][13].endswith(mt_note(261))
        _f = []
        _mt_changed_ok(_mt, _mt2, _f)
        assert _f == [], _f
        try:
            build_mt(_mt2)
            sys.exit("SELF-TEST FAIL: the spent MT row accepted")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
        _bad = [r[:] for r in _mt]
        _bad[_i40][13] = "z"
        _f = []
        _mt_changed_ok(_mt, _bad, _f)
        assert _f, "the uncoupled MT edit accepted"
    finally:
        globals()["mod040_count"] = _saved_mc
    # build_vr: follow + two appends + spent refusal (synthetic)
    _vr = [["h"] * 16] + [["VAL-P06-002"] + ["x"] * 15]
    _vr[1][14] = PREV_ANCHOR
    _vr[1][15] = "chain" + b11.SNAP183_FOLLOW
    _vr2 = build_vr(_vr, _t)
    assert len(_vr2) - 1 == 3
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(SNAP184_FOLLOW)
    assert _vr2[2][0] == "VAL-P09-0035" and _vr2[2][10] == "PASS"
    assert _vr2[3][0] == "VAL-P09-0036" and _vr2[3][10] == "PASS"
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: the spent VAL-P06-002 follow accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # build_sh/bt/pt row-count arithmetic (synthetic)
    _sh = [["h"] * 14] + [[PREV_SESSION] + ["x"] * 13]
    assert len(build_sh(_sh, _t)) - 1 == 2
    _bt = [["h"] * 16] + [["P09-B64"] + ["x"] * 15]
    assert len(build_bt(_bt)) - 1 == 2
    _pt = [["h"] * 15] + [["P09-B64"] + ["x"] * 14]
    assert len(build_pt(_pt, _t)) - 1 == 2
    # build_evreg arithmetic (synthetic)
    _ev = [["h"] * 13] + [["EV-P09-006"] + ["x"] * 12]
    assert len(build_evreg(_ev, _t)) - 1 == 2
    # build_ck: open_issue_ids 13->8 + guards (synthetic checkpoint)
    _ck = {"last_session_id": PREV_SESSION, "current_batch_id": "P09-B64",
           "current_phase": MF_STATUS, "current_module_id": "MOD-011",
           "last_completed_task_id": "P09-B64", "last_checkpoint_time": PREV_ANCHOR,
           "notes": "lead" + CK_B62_PREFIX + "mid" + CK_B63_PREFIX + "mid2" + CK_B64_PREFIX,
           "open_issue_ids": EXPECTED_OPEN_PRE,
           "next_session_plan": b11.CK_B64_NEXT_PLAN}
    _ck2 = build_ck(_ck, _t)
    assert _ck2["open_issue_ids"] == EXPECTED_OPEN \
        and _ck2["last_session_id"] == SESSION \
        and _ck2["notes"].endswith(CK_B65_NOTE) \
        and _ck2["next_session_plan"] == CK_B65_NEXT_PLAN
    # build_mf: status pin + guards (synthetic manifest)
    _mf = {"status": MF_STATUS, "binary_id": BINARY_ID,
           "notes": "lead" + MF_B60_PREFIX + "m1" + MF_B61_PREFIX + "m2"
                    + MF_B62_PREFIX + "m3" + MF_B63_PREFIX + "m4" + MF_B64_PREFIX}
    _mf2 = build_mf(_mf, _t)
    assert _mf2["status"] == MF_STATUS and _mf2["notes"].endswith(MF_B65_NOTE)
    # bump_snap_row: happy + spent guards (synthetic row)
    import tempfile
    with tempfile.TemporaryDirectory() as td:
        _snap = os.path.join(td, "snap.json")
        open(_snap, "wb").write(b'{"rows_total": 4266, "result": "PASS"}')
        _r36 = ["ART-P06-036", "T", "B", "", "", "REG", SNAP, "JSON",
                "1650", "0" * 64, "183", PREV_ANCHOR, PREV_SESSION,
                "desc" + b11.SNAP183_DESC, "VERIFIED", ""]
        _r = bump_snap_row(_r36[:], _snap, _t)
        assert _r[10] == "184" and _r[11] == _t and _r[12] == SESSION \
            and _r[13].endswith(SNAP184_DESC)
        _r36_bad = _r36[:]; _r36_bad[10] = "184"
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
          "fence-unsafe refusals; cargo_gate_checks + gh_issue_checks over the "
          "real pinned logs; build_mt MOD-040 happy+coupling and spent refusal; "
          "build_vr follow+two appends and spent refusal; build_sh/bt/pt/evreg "
          "arithmetic; build_ck 13->8 open_issue_ids + guards; build_mf guards; "
          "bump_snap_row v183->v184 happy+spent; build_registry excerpt+self two "
          "appends")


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
