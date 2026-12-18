#!/usr/bin/env python3
"""P09-B60 第七轮（证据摘录登记轮；import p07_register_common；直系前继=p09_b6/B59，前前继=p09_b5/B58，2 跳口径）。

B57/B58 两轮外审共同点名的证据边界缺口收口——race 门禁与验证链日志在仓库外（/home/bas/tpg-harness）、
外审不可独立复核：把关键运行日志的决定性摘录登记为仓内 evidence artifact。
  A. 三份摘录件（validation/run_logs/p09_b57_excerpts.md / p09_b58_excerpts.md / p09_b59_excerpts.md）
     由本脚本在登记事务内从 p09b4_*/p09b5_*/p09b6_* 运行日志确定性摘录生成（51 个源文件 sha256+字节长
     前置钉扎；非全量倾倒：每类取能独立证明关键断言的记录；字节同一对双名披露；fence 安全守卫）。
  B. EV-P09-001..003 入 evidence_registry.csv（788→791；RUN_LOG_EXCERPT/E3/A）。
  C. ART-P09-0026..0028（EVIDENCE）+ART-P09-0029（本脚本 REGISTRATION_SCRIPT）入 artifact_registry.csv
     （4253→4257）。
  D. VR +VAL-P09-0027（本轮信封内终门）；VAL-P06-002 executed_at 跟随 v179 快照。
  E. 零生产面：reconstruction/、go.mod/go.sum、矩阵 json/md、dep csv v4、报告 v5、p03 验证器 v4 全零触碰；
     FP/MT/MM/FM/IT 零行改动（functions_completed=0）；ISSUE-P07-010 维持 OPEN 待业主风险裁决轮。
  F. BT/PT +P09-B60（开批收口同轮）；SH +S-20261218-003（functions_completed=0）；CK/MF 指针到 P09-B60；
     快照 ART-P06-036 v178→v179（4257 行，bump-before-snapshot）。

事务=一次性守卫+严格前置状态断言（含源日志 sha 前置对账）+BaseException 字节回滚（含摘录件清除）+
零触碰断言。
终门（事务内顺序）：common --self-test→本脚本 --self-test→--verify→裸验证器→双树 gofmt→middleware 整包
-race -count=1 十轮 0 race 0 FAIL→裸跑→app 全模块 sweep 无 skip（恰 35 ok 0 FAIL）。
dep 平面零改动，无 p03 实跑（B57 零 bump 轮同口径）。严禁与 verify/self-test 并发。

Usage: p09_b7_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify
"""
import hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common
from p06_txn import snapshot_gate

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])

BATCH = "P09-B60"
TASK = "P09-B60"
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
MATRIX_SCRIPT = "automation/scripts/p09_b58_dep_matrix.py"
MATRIX_JSON = "analysis/dependencies/dep_feature_matrix.json"
MATRIX_MD = "analysis/dependencies/dep_feature_matrix.md"
GO_MOD = "reconstruction/app/go.mod"
GO_SUM = "reconstruction/app/go.sum"
W46_TEST_REL = "reconstruction/app/internal/router/middleware/middle_freq_limit_w46_test.go"
MOD040 = "analysis/reconstruction/source_mapping/MOD-040.json"

SCRIPT_REL = "automation/scripts/p09_b7_register.py"
SELF_ART = "ART-P09-0029"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
ART_DEPCSV = "ART-P03-002"
ART_REP = "ART-P03-008"
ART_VAL = "ART-P03-007"
ART_GO_MOD = "ART-P07-0001"
ART_GO_SUM = "ART-P07-0066"
ART_W46_TEST = "ART-P07-0257"
ART_MX_SCRIPT = "ART-P09-0021"
ART_MX_JSON = "ART-P09-0022"
ART_MX_MD = "ART-P09-0023"
ART_B4 = "ART-P09-0020"
ART_B5 = "ART-P09-0024"
ART_B6 = "ART-P09-0025"
EXCERPT_DIR = "validation/run_logs"
EXCERPTS = (
    ("p09_b57_excerpts.md", "ART-P09-0026", "EV-P09-001"),
    ("p09_b58_excerpts.md", "ART-P09-0027", "EV-P09-002"),
    ("p09_b59_excerpts.md", "ART-P09-0028", "EV-P09-003"),
)
SESSION = "S-20261218-003"
ANCHOR = "2026-12-18T08:00:00Z"
PREV_SESSION = "S-20261218-002"      # p09_b6 / P09-B59
PREV_ANCHOR = "2026-12-18T04:00:00Z"
CK_B58_PREFIX = " P09-B58（S-20261218-001）："
MF_B58_PREFIX = " P09 round 5 (S-20261218-001, batch P09-B58):"
CK_B59_PREFIX = " P09-B59（S-20261218-002）："
MF_B59_PREFIX = " P09 round 6 (S-20261218-002, batch P09-B59):"
CK_B60_PREFIX = " P09-B60（S-20261218-003）："
MF_B60_PREFIX = " P09 round 7 (S-20261218-003, batch P09-B60):"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS = "P09_IN_PROGRESS"

GOLEGO = "reconstruction/go-lego"
APP = "reconstruction/app"

REG_ROWS_PRE = 4253
REG_TAIL_PREV = "ART-P09-0025"
FINAL_ROWS = 4257
SH_ROWS_PRE = 220
SH_ROWS_FINAL = 221
VR_ROWS_PRE = 283
VR_ROWS_FINAL = 284
BT_ROWS_PRE = 59
PT_ROWS_PRE = 132
IT_ROWS = 116
EVREG_ROWS_PRE = 788
EVREG_ROWS_FINAL = 791
FP_R06 = 975
FM_BUSINESS_TOTAL = 700
MM_ROWS = 40
MT_ROWS = 40
SNAP_ROWS_PRE = 4253

GO_MOD_PINS = (
    "\tgithub.com/prometheus/common v0.46.0 // indirect",
    "\tgithub.com/shiena/ansicolor v0.0.0-20230509054315-a9deabde6e02 // indirect",
    "\tgo.uber.org/atomic v1.11.0 // indirect",
    "\tgo.uber.org/multierr v1.11.0 // indirect",
    "\tgoogle.golang.org/protobuf v1.34.2 // indirect",
)
GO_SUM_LINES = 487
DEP_DIST = {"VERSION_FEATURE_CONFIRMED": 60, "PACKAGE_PREFIX_PRESENT": 12,
            "PACKAGE_ABSENT_IN_BINARY": 10}
DEP047_ID = "DEP-047"

# ISSUE-P07-002/010 行在册 pin（B58/B57 终态，本轮零触碰）
IT_002_SESSION_PRE = "S-20261207-043"
IT_002_CREATED_PRE = "2026-12-07T00:00:00Z"
IT_002_UPDATED_PRE = "2026-12-18T04:00:00Z"
IT_010_UPDATED = "2026-12-17T20:00:00Z"

HARNESS_DIR = "/home/bas/tpg-harness"

# --------------------- 摘录源日志身份锚（sha256 + 字节长） ----------------------

SRC = {
    "p09b4_r1_run.log": ("a3070fb3ad26c86eeb5fab619bb58eac8bf981a55952049675c9649960c0e689", 49),
    "p09b4_r1_run2.log": ("85c57c721022069ac9d18eede69e7a5391ae106ab50749b77f155895e93a4841", 686),
    "p09b4_r1_run3.log": ("ccd3b58c92f2902663fefd86544d10c057582b3878531fea200d307d536211f6", 1076),
    "p09b4_r2_run.log": ("ed136ccee4c01efc273ad53c1d53504bf40905b41b479e7926a71af6a29ec286", 1141),
    "p09b4_r2b_run.log": ("ccd3b58c92f2902663fefd86544d10c057582b3878531fea200d307d536211f6", 1076),
    "p09b4_r2b_verify.log": ("f1f39c53b1319f91ddb568e7b83656c435fa0f30dd829891144cfca1ef5f8f3f", 506),
    "p09b4_r2b_oneshot.log": ("77e891a3869b5eac9bbb554a2927af64766442a48a813b24dfec838b4555efa9", 649),
    "p09b4_production.log": ("5b47e88387d1144738102dd599faac77d79ec8e00aac5ac21656ec5d747f5f67", 1081),
    "p09b5_r1_run.log": ("2500eff23905b3eb22921c45fc2bf30d9716fb6cae4029fb2878e7a7534a1c6c", 1323),
    "p09b5_r1_run2.log": ("8b8fb837aeb77bdf2fcb090d812792debfdc65aa1390c17653041e163efc9ccb", 1026),
    "p09b5_r1_run3.log": ("8b8fb837aeb77bdf2fcb090d812792debfdc65aa1390c17653041e163efc9ccb", 1026),
    "p09b5_r1_selftest.log": ("cc80bfd626679c51209cfb76be70d5a1384c3a23f8626c76b2c5b54b93c2804e", 1135),
    "p09b5_r2_run.log": ("c6ea4a29197ab184745594f7339feb63b9da03da4078f67e8a30e3b51cf77889", 59),
    "p09b5_r2b_run.log": ("092c0c02175bdc1363eb735c60282613fd9b5532958c9571ea8833c99bcff830", 1268),
    "p09b5_r2c_run.log": ("46abefe290f320e15c765e72d72f1726291aa930c9bded44927d566e83b73dba", 1323),
    "p09b5_r3_run.log": ("6645c03219dc5bc6c6849d29f8eeec13f2c476ff4d2d9e486bf8b2fed4c6c8c8", 1026),
    "p09b5_r3_selftest.log": ("0a55808b42e30bcc5c4f47a91f01474a1831bade10f8a4e7a77a7aee5ab541ae", 1150),
    "p09b5_r3_verify.log": ("5448e77edb8e140196d26ef0d1e7e4a16d556272797bd5e5fbf3e89ee0c57836", 543),
    "p09b5_r3_bare.log": ("cd3fc6efb395d939f12e26bcc2dc25a24f3c82e5c8e9adaa2f80b5ab519936ed", 178),
    "p09b5_r3_oneshot.log": ("99bb2629c651f668c6418196a1b7561240991433529f36e5cb14263c49045dac", 951),
    "p09b5_r4_run.log": ("6645c03219dc5bc6c6849d29f8eeec13f2c476ff4d2d9e486bf8b2fed4c6c8c8", 1026),
    "p09b5_r4_selftest.log": ("0a55808b42e30bcc5c4f47a91f01474a1831bade10f8a4e7a77a7aee5ab541ae", 1150),
    "p09b5_r4_verify.log": ("3f2fe7747b18495f997725de35d1e0c6410b5974f94adb0358adfcf535819e8d", 555),
    "p09b5_r4_bare.log": ("00cd2c7c876b8d7eee1b8f4eadf7ed92fb10874741045fee215424e618d5fddc", 178),
    "p09b5_r4_oneshot.log": ("99bb2629c651f668c6418196a1b7561240991433529f36e5cb14263c49045dac", 951),
    "p09b5_production.log": ("6645c03219dc5bc6c6849d29f8eeec13f2c476ff4d2d9e486bf8b2fed4c6c8c8", 1026),
    "p09b5_prod_verify.log": ("3f2fe7747b18495f997725de35d1e0c6410b5974f94adb0358adfcf535819e8d", 555),
    "p09b5_prod_oneshot.log": ("99bb2629c651f668c6418196a1b7561240991433529f36e5cb14263c49045dac", 951),
    "p09b5_prod_bare.json": ("672be767f3e34692f133772189db85025753978909f0ac9ed9ca801457046a29", 1467),
    "p09b5_r1_race_1.log": ("84995eb6e856a38dc42e3c7672499a76cc1e5724112f93b4e151f7e8cf6af190", 43),
    "p09b5_r1_race_2.log": ("9278535d1667ba42a3f50f95c7775d8a2180d2191200bc38be307165d45f55b0", 43),
    "p09b5_r1_race_3.log": ("f972d703b64abcc5db8b38c9061d5e6a1fd239270079ab8ba517d0e4e2dc8aa5", 43),
    "p09b5_r1_race_4.log": ("c4740b0a5ab3ad643887026bd7d274a71d33ccc9b652f62bdea58fda721c0625", 43),
    "p09b5_r1_race_5.log": ("a6e0e77199716372537d50caa1275c45d7fc99fe8c15a545acf0e33d6eb35c72", 43),
    "p09b5_r1_race_6.log": ("6b1ea8ec9e33c752ad086eb71bbab0e891e6e62d1335bed5da0cecaf46ee81b1", 43),
    "p09b5_r1_race_7.log": ("af207b0dc4e1b08b1106baa890949b724a27b2af8631fb53bb4e6b4bdb616967", 43),
    "p09b5_r1_race_8.log": ("a5c4260d058dcb1959713070b16a1131ce710f2ecc9cda4bdfdaa6334d732a00", 43),
    "p09b5_r1_race_9.log": ("dd32dae0445c6f82a0fcb4475c79db7201490f397ea33a755caf011dd8f0eea7", 43),
    "p09b5_r1_race_10.log": ("7c2e2862590764848c7075ea3b0c31dd900f2b5b87c9c80cb9778988483bb754", 43),
    "p09b6_r1_chain.log": ("9b34ea3253de612e3f47371bb06c2383dc87a757f13fde10159eee6ceea9193d", 1015),
    "p09b6_r1_sha.log": ("356b1813e48d4571eb4a4d3255aaf1b61e2c6ce0d3c144b58bdcd108c11fbed7", 1220),
    "p09b6_r1_depdiff.log": ("f3933b78e946581ff6e55e2a07a513d5de8da58fbee6af702009ca7de291428c", 6804),
    "p09b6_r1_selftest.log": ("7f6645ff225a220f2dfaed1b2580b847cd1fa59b6665d3e57e688e1890e1d1ab", 1035),
    "p09b6_r1_run.log": ("ad6c4db078af445f4660706f91e87f5bbe3178882132cfcf2147ffed8e14d508", 1081),
    "p09b6_r1_verify.log": ("51881ffafad7cf2f692e9f3ca93489618c45cae77862aec116f9e28ce6f94e5e", 708),
    "p09b6_r1_bare.log": ("36f0df5acc4931ebaa07091cadf7d759040a053b5434ff6da4d5a7062e3c9e6b", 178),
    "p09b6_r1_oneshot.log": ("8555313ed2b5d9b2501b406fd5ac30e1e3e7c989bf6c30a3cd14d1928ff375dc", 63),
    "p09b6_production.log": ("ad6c4db078af445f4660706f91e87f5bbe3178882132cfcf2147ffed8e14d508", 1081),
    "p09b6_prod_verify.log": ("51881ffafad7cf2f692e9f3ca93489618c45cae77862aec116f9e28ce6f94e5e", 708),
    "p09b6_prod_oneshot.log": ("c7bdbd67e979977240e40c9ef5abf51a9b3d16c94de92f18e5edd7987b95416e", 937),
    "p09b6_prod_bare.json": ("78fdc22cb56dfc02eecd571811415a3cd8701f98d0cfb829e12f9ac38c6bbdd4", 1467),
}

GEN_NOTE = ("由 P09-B60 登记轮 p09_b7_register.py（S-20261218-003）在登记事务内确定性生成；"
            "源日志仍在仓库外，sha256 为其身份锚；预演副本与真仓生产对本件的渲染字节一致")

B57_INTRO = (
    "- 背景：B57/B58 两轮外审共同点名的证据边界缺口——race 门禁与验证链日志在仓库外"
    "（/home/bas/tpg-harness）、外审不可独立复核；本件把 P09-B57 轮关键运行断言的决定性摘录入仓，"
    "使外审可在仓内独立复核。",
    "- 摘录规则：每类只取能独立证明关键断言的运行记录；各源文件均为单记录短日志，整文件即决定性段，"
    "逐字节原文引用、无增删改写；每段给出源路径+sha256+字节数对账锚。",
    "- 轮次：P09-B57（S-20261217-004，ISSUE-P07-010 勘误重开轮；登记脚本 p09_b4_register.py "
    "ART-P09-0020；零文件 bump）。",
    "- " + GEN_NOTE,
)

B57_ENTRIES = (
    ("E1", "r1 attempt-1 前置拒绝（盘面漂移防护真实触发）",
     "轮前状态断言拒绝漂移盘面——issue_tracker tail 断言（IT closed_at 错锚轮次锚点，正确锚=B55 独立常量）"
     "触发 PRECONDITION REFUSAL；守卫拒绝语义真实存在",
     (("p09b4_r1_run.log", "p09b4_r1_run.log"),), ""),
    ("E2", "r1 attempt-2 self-test 回滚（活体断言非双态被自测拦截）",
     "事务内终门 self-test 阶段真实拦截缺陷并整体回滚——IT_010_RESOLUTION_B56 活体断言非双态"
     "（AssertionError），回滚清盘",
     (("p09b4_r1_run2.log", "p09b4_r1_run2.log"),), ""),
    ("E3", "r1 attempt-3 / r2b fresh-copy 一次通过（OK 面）",
     "fresh-copy 复演 rc=0 一次通过链 OK 面（零文件 bump/快照 v176 4248 行/终门在信封内顺序跑）；"
     "r1 attempt-3 与 r2b 重跑两份日志字节同一",
     (("p09b4_r1_run3.log", "p09b4_r1_run3.log"), ("p09b4_r2b_run.log", "p09b4_r2b_run.log"),),
     "字节同一对（sha ccd3b58c…）双名披露"),
    ("E4", "r2 副本中程删除 FATAL（-race 门真实 trip+回滚级联如实披露）",
     "整包 -race 轮 5/10 FAIL（副本被并发删除中程：chdir no such file or directory）触发 FATAL 回滚；"
     "回滚自身 FileNotFoundError（副本已删）级联失败如实披露",
     (("p09b4_r2_run.log", "p09b4_r2_run.log"),), ""),
    ("E5", "--verify PASS（零文件 bump 全脸 reg==disk）",
     "收口复核 --verify 独立复跑 PASS——自注册行 reg==disk/零文件 bump 全脸字节钉扎/快照 v176 在册/"
     "CK/MF 指针与 2 跳历史段落完好",
     (("p09b4_r2b_verify.log", "p09b4_r2b_verify.log"),), ""),
    ("E6", "ONE-SHOT 重入拒绝（12 项执行态命中枚举）",
     "ONE-SHOT 守卫拒绝重入并逐项枚举 12 个已执行态命中（REG 自行/CK 段落与指针/VR 行/SH 行/BT/PT/"
     "IT 重开态/快照 v176 等）——重入防护语义真实",
     (("p09b4_r2b_oneshot.log", "p09b4_r2b_oneshot.log"),), ""),
    ("E7", "生产落盘 rc=0（真仓直跑）",
     "生产在真仓直跑成功（OK 面+rc=0），与 fresh-copy 复演同形",
     (("p09b4_production.log", "p09b4_production.log"),), ""),
)

B58_INTRO = (
    "- 背景：B57/B58 两轮外审共同点名的证据边界缺口——race 门禁与验证链日志在仓库外"
    "（/home/bas/tpg-harness）、外审不可独立复核；本件把 P09-B58 轮关键运行断言的决定性摘录入仓，"
    "使外审可在仓内独立复核（含 -race 终门翻转史与 w46 种子加固的触发原件）。",
    "- 摘录规则：每类只取能独立证明关键断言的运行记录；各源文件均为单记录短日志，整文件即决定性段，"
    "逐字节原文引用、无增删改写；每段给出源路径+sha256+字节数对账锚。",
    "- 轮次：P09-B58（S-20261218-001，per-DEP 版本特征确认+图钉对齐+w46 种子加固轮；登记脚本 "
    "p09_b5_register.py ART-P09-0024）。",
    "- " + GEN_NOTE,
)

B58_ENTRIES = (
    ("E1", "r1 attempt-1 -race 终门 FATAL（round 2/10）",
     "整包 -race 门第 2/10 轮真实 FAIL 触发 FATAL 回滚（当时归因 13GB 并发拷贝资源争用、此后同面 20+ 轮"
     "未再现——翻转史原件之一）",
     (("p09b5_r1_run.log", "p09b5_r1_run.log"),), ""),
    ("E2", "-race 门 10 连绿孤证（FATAL 后立即 10 轮独立复跑全 ok）",
     "同面 10 轮独立整包 -race 复跑全部 ok——该次 FATAL 未在同面再现的孤证记录（10 个单行日志逐个对账）",
     tuple(("p09b5_r1_race_%d.log" % i, "p09b5_r1_race_%d.log" % i) for i in range(1, 11)),
     "时间序=E1 的 FATAL 之后、r1 attempt-2 之前"),
    ("E3", "r1 attempt-2/3 OK（v1 脚本复演通过面）",
     "v1 脚本（加固前，5 bump 口径）fresh-copy 复演 attempt-2/3 rc=0 OK 面；两份日志字节同一",
     (("p09b5_r1_run2.log", "p09b5_r1_run2.log"), ("p09b5_r1_run3.log", "p09b5_r1_run3.log"),),
     "字节同一对（sha 8b8fb837…）双名披露"),
    ("E4", "r1 self-test PASS（78 项白名单负向校验全 trip）",
     "自测全绿——含「78 项形状串白名单逐项验证仍触发形状扫描」负向边界",
     (("p09b5_r1_selftest.log", "p09b5_r1_selftest.log"),), ""),
    ("E5", "r2 attempt-1 前置拒绝（VR 平面弄脏拒绝）",
     "前置断言拒绝 VR 行数/尾行漂移（简报虚构 p03 基线步骤所致——p03 实跑按设计追加 VAL-P03-002 复跑行"
     "弄脏平面被拒；VR 还原 B57 字节）——轮前裸平面纪律的守卫原件",
     (("p09b5_r2_run.log", "p09b5_r2_run.log"),), ""),
    ("E6", "r2 attempt-2 矩阵 FATAL（缓存根被回收 5 模块缺失）",
     "矩阵复跑 rc=2 FATAL——5 个 pinned 上游源在全部缓存根缺失（磁盘回收删除 p09b58-modcache）；"
     "守卫+回滚干净；缓存随后按登记矩阵 json 的 220 模块版本并集重建",
     (("p09b5_r2b_run.log", "p09b5_r2b_run.log"),), ""),
    ("E7", "r2 attempt-3 -race FATAL（w46 种子窗竞态真翻转→触发加固）",
     "整包 -race 第 1/10 轮真实 FAIL——w46 种子窗竞态真翻转（ts=now 种子在插值间隙的翻转），"
     "root cause 确认与种子加固（future anchor）的触发原件",
     (("p09b5_r2c_run.log", "p09b5_r2c_run.log"),), ""),
    ("E8", "加固后 self-test PASS（v2/v3 脚本）",
     "加固后脚本自测全绿（w46 种子加固后 6 bump 口径）；两份字节同一",
     (("p09b5_r3_selftest.log", "p09b5_r3_selftest.log"), ("p09b5_r4_selftest.log", "p09b5_r4_selftest.log"),),
     "字节同一对（sha 0a55808b…）双名披露"),
    ("E9", "r3/r4/生产 OK 三件字节同一",
     "v2（r3）/v3（r4）fresh-copy 复演与真仓生产三者的 run OK 面字节同一——登记脚本输出确定性",
     (("p09b5_r3_run.log", "p09b5_r3_run.log"), ("p09b5_r4_run.log", "p09b5_r4_run.log"),
      ("p09b5_production.log", "p09b5_production.log"),),
     "字节同一组（sha 6645c032…）三名披露"),
    ("E10", "--verify PASS 对（5→6 bumped pins 打印修正对账）",
     "r3（v2）verify 报 5 bumped pins、r4（v3）报 6（w46 test v5 计入）——v2→v3 唯一差异=打印枚举修正，"
     "rc 均 0；r4 与生产 prod_verify 字节同一",
     (("p09b5_r3_verify.log", "p09b5_r3_verify.log"), ("p09b5_r4_verify.log", "p09b5_r4_verify.log"),
      ("p09b5_prod_verify.log", "p09b5_prod_verify.log"),),
     "r4_verify 与 prod_verify 字节同一（sha 3f2fe774…）"),
    ("E11", "裸验证器双副本 PASS（copy-4/copy-5 各 4252 行 0 drift）",
     "两个独立 fresh-copy 的裸验证器（VAL-P06-003）各 PASS 4252 行 0 drift 0 missing",
     (("p09b5_r3_bare.log", "p09b5_r3_bare.log"), ("p09b5_r4_bare.log", "p09b5_r4_bare.log"),), ""),
    ("E12", "ONE-SHOT 重入拒绝（17 项枚举；r3/r4/生产字节同一）",
     "ONE-SHOT 守卫拒绝重入并枚举 17 个已执行态命中；三份字节同一",
     (("p09b5_r3_oneshot.log", "p09b5_r3_oneshot.log"), ("p09b5_r4_oneshot.log", "p09b5_r4_oneshot.log"),
      ("p09b5_prod_oneshot.log", "p09b5_prod_oneshot.log"),),
     "字节同一组（sha 99bb2629…）三名披露"),
    ("E13", "生产裸验证器 json（真仓根 4252 行 0 drift）",
     "生产收口裸验证器 json——root=/home/bas/Projects/tpg、4252/4252 checked、0 drift 0 missing、PASS",
     (("p09b5_prod_bare.json", "p09b5_prod_bare.json"),), ""),
)

B59_INTRO = (
    "- 背景：B57/B58 两轮外审共同点名的证据边界缺口——race 门禁与验证链日志在仓库外"
    "（/home/bas/tpg-harness）、外审不可独立复核；本件把 P09-B59 轮关键运行断言的决定性摘录入仓，"
    "使外审可在仓内独立复核（staged fresh-copy 链+depdiff 单行机证）。",
    "- 摘录规则：每类只取能独立证明关键断言的运行记录；各源文件均为单记录短日志，整文件即决定性段，"
    "逐字节原文引用、无增删改写；每段给出源路径+sha256+字节数对账锚。",
    "- 轮次：P09-B59（S-20261218-002，DEP-047 勘误回撤轮；登记脚本 p09_b6_register.py ART-P09-0025）。",
    "- " + GEN_NOTE,
)

B59_ENTRIES = (
    ("E1", "staged fresh-copy 链全绿 215s",
     "一条式复演链 8 阶段全绿——copy/sha 4 点对账/presnap/selftest/run/verify/bare rc=0 + oneshot rc=1"
     "（预期拒绝）+ depdiff rc=1（预期变更）；ALL GREEN 215s",
     (("p09b6_r1_chain.log", "p09b6_r1_chain.log"),), ""),
    ("E2", "sha 4 点对账（副本面=主仓面）",
     "副本轮前对账——b6 脚本 sha+行数、b5 脚本 sha、w46 测试 sha、registry csv 主仓==副本同 sha、"
     "双方 git status 仅登记脚本未跟踪",
     (("p09b6_r1_sha.log", "p09b6_r1_sha.log"),), ""),
    ("E3", "r1 self-test PASS",
     "自测全绿（2 bump 面/dep-047 回撤 builder/IT 勘误 builder/036 bump builder/78 项白名单负向）",
     (("p09b6_r1_selftest.log", "p09b6_r1_selftest.log"),), ""),
    ("E4", "run OK（复演与生产字节同一）",
     "OK P09-B59 面；副本复演与真仓生产两份日志字节同一",
     (("p09b6_r1_run.log", "p09b6_r1_run.log"), ("p09b6_production.log", "p09b6_production.log"),),
     "字节同一对（sha ad6c4db0…）双名披露"),
    ("E5", "--verify PASS（2 bumped pins；复演与生产字节同一）",
     "P09B6 VERIFY PASS——2 bumped pins（dep csv v4/报告 v5）+ART-P09-0025 reg==disk+分布 60/12/10+"
     "其余 81 行零触碰+快照 v178 在册+CK/MF 指针与 2 跳历史完好；两份字节同一",
     (("p09b6_r1_verify.log", "p09b6_r1_verify.log"), ("p09b6_prod_verify.log", "p09b6_prod_verify.log"),),
     "字节同一对（sha 51881ffa…）双名披露"),
    ("E6", "裸验证器双面 PASS（副本 copy-6/真仓各 4253 行 0 drift）",
     "副本与真仓裸验证器（VAL-P06-003）各 PASS 4253 行 0 drift 0 missing",
     (("p09b6_r1_bare.log", "p09b6_r1_bare.log"), ("p09b6_prod_bare.json", "p09b6_prod_bare.json"),), ""),
    ("E7", "ONE-SHOT 拒绝双形态",
     "复演链 oneshot 阶段裸重入（无锚实参）→ usage 拒绝 rc=1；生产收口真重入 → ONE-SHOT GUARD 枚举 "
     "16 个已执行态命中拒绝重入",
     (("p09b6_r1_oneshot.log", "p09b6_r1_oneshot.log"), ("p09b6_prod_oneshot.log", "p09b6_prod_oneshot.log"),),
     ""),
    ("E8", "depdiff=恰 DEP-047 单行（含上下文行）",
     "副本轮 dependency_master.csv 全量 diff 恰一个 hunk（DEP-047 行 status/confidence/notes 三列改写）+"
     "DEP-044..050 邻行字节不动——「其余 81 行逐字节不动」的独立机证",
     (("p09b6_r1_depdiff.log", "p09b6_r1_depdiff.log"),), ""),
)

EXCERPT_SPECS = {
    "p09_b57_excerpts.md": ("P09-B57 登记轮运行日志决定性摘录（EV-P09-001；ART-P09-0026）",
                            B57_INTRO, B57_ENTRIES),
    "p09_b58_excerpts.md": ("P09-B58 登记轮运行日志决定性摘录（EV-P09-002；ART-P09-0027）",
                            B58_INTRO, B58_ENTRIES),
    "p09_b59_excerpts.md": ("P09-B59 登记轮运行日志决定性摘录（EV-P09-003；ART-P09-0028）",
                            B59_INTRO, B59_ENTRIES),
}

EV_LOC_001 = ("p09b4_r1_run.log;p09b4_r1_run2.log;p09b4_r1_run3.log==p09b4_r2b_run.log;"
              "p09b4_r2_run.log;p09b4_r2b_verify.log;p09b4_r2b_oneshot.log;p09b4_production.log")
EV_LOC_002 = ("p09b5_r1_run.log;p09b5_r1_race_1..10.log;p09b5_r1_run2.log==p09b5_r1_run3.log;"
              "p09b5_r1_selftest.log;p09b5_r2_run.log;p09b5_r2b_run.log;p09b5_r2c_run.log;"
              "p09b5_r3_run.log==p09b5_r4_run.log==p09b5_production.log;p09b5_r3_selftest.log=="
              "p09b5_r4_selftest.log;p09b5_r3_verify.log;p09b5_r4_verify.log==p09b5_prod_verify.log;"
              "p09b5_r3_bare.log;p09b5_r4_bare.log;p09b5_r3_oneshot.log==p09b5_r4_oneshot.log=="
              "p09b5_prod_oneshot.log;p09b5_prod_bare.json")
EV_LOC_003 = ("p09b6_r1_chain.log;p09b6_r1_sha.log;p09b6_r1_selftest.log;p09b6_r1_run.log=="
              "p09b6_production.log;p09b6_r1_verify.log==p09b6_prod_verify.log;p09b6_r1_bare.log;"
              "p09b6_prod_bare.json;p09b6_r1_oneshot.log;p09b6_prod_oneshot.log;p09b6_r1_depdiff.log")

EV_CLAIM_001 = ("P09-B57（S-20261217-004）登记轮运行日志决定性摘录入册——fresh-copy 复演全史"
    "（r1 attempt-1 前置拒绝/attempt-2 self-test 回滚/attempt-3 rc=0；r2 副本中程删除 FATAL+回滚 "
    "FileNotFoundError 如实披露；r2b 一次通过）+--verify PASS（零文件 bump 全脸 reg==disk）+ONE-SHOT "
    "重入拒绝 12 项枚举+生产 rc=0（B57/B58 外审共同点名的证据边界整改：race 门禁与验证链日志在仓库外"
    "不可独立复核）")
EV_CLAIM_002 = ("P09-B58（S-20261218-001）登记轮运行日志决定性摘录入册——-race 终门史（r1 round 2/10 "
    "资源争用 FATAL+10 连绿孤证复跑+r2c round 1 真翻转（w46 种子窗竞态，触发种子加固））+复演拒绝/FATAL "
    "全史（r2 VR 平面弄脏拒绝/r2b 矩阵缓存缺失 FATAL）+r3/r4 fresh-copy 一次通过（run/oneshot 与生产"
    "字节同、verify 5→6 bump 打印修正）+生产链（--verify PASS 6 bumped pins/ONE-SHOT 17 项枚举/裸验证器 "
    "4252 行 0 drift/生产 bare json 根=真仓）")
EV_CLAIM_003 = ("P09-B59（S-20261218-002）登记轮运行日志决定性摘录入册——staged fresh-copy 链全绿 215s"
    "（copy/sha 4 点对账/presnap/selftest/run/verify/bare rc=0+oneshot rc=1 预期拒绝+depdiff rc=1 预期"
    "变更）+depdiff=恰 DEP-047 单行（邻行字节不动机证）+生产链（--verify PASS 2 bumped pins/ONE-SHOT "
    "16 项枚举/裸验证器 4253 行 0 drift）；复演 run/verify 与生产字节同一披露")

EV_NOTES_001 = ("源日志在仓库外 /home/bas/tpg-harness；摘录件逐段带 source+sha256+字节对账锚；"
    "字节同一对（r1_run3==r2b_run）双名披露；摘录件由 p09_b7_register.py 事务内确定性生成"
    "（源 sha256 前置钉扎），预演与生产渲染字节一致")
EV_NOTES_002 = EV_NOTES_001
EV_NOTES_003 = EV_NOTES_001

EXCERPT_DESC_001 = ("P09-B57 登记轮运行日志决定性摘录（EV-P09-001）：fresh-copy 复演全史（r1 attempt-1 "
    "前置拒绝/attempt-2 self-test 回滚/attempt-3 rc=0；r2 副本中程删除 FATAL+回滚 FileNotFoundError 如实"
    "披露；r2b 一次通过）+--verify PASS+ONE-SHOT 重入拒绝 12 项枚举+生产 rc=0；源=/home/bas/tpg-harness "
    "p09b4_* 8 文件（sha256 逐文件钉扎，r1_run3==r2b_run 字节同一双名披露）；由 p09_b7_register.py "
    "事务内确定性生成")
EXCERPT_DESC_002 = ("P09-B58 登记轮运行日志决定性摘录（EV-P09-002）：-race 终门史（r1 round 2/10 资源"
    "争用 FATAL+10 连绿孤证+r2c round 1 真翻转 w46 种子窗竞态触发加固）+复演拒绝/FATAL 全史（r2 VR 平面"
    "弄脏拒绝/r2b 矩阵缓存缺失）+r3/r4 fresh-copy 一次通过（run/oneshot 与生产字节同、verify 5→6 打印"
    "修正）+生产链（verify 6 bumped pins/ONE-SHOT 17 项/裸验证器 4252 行 0 drift）；源=p09b5_* 27 文件"
    "（sha256 逐文件钉扎，字节同一组三名披露）；由 p09_b7_register.py 事务内确定性生成")
EXCERPT_DESC_003 = ("P09-B59 登记轮运行日志决定性摘录（EV-P09-003）：staged fresh-copy 链全绿 215s"
    "（copy/sha 4 点对账/presnap/selftest/run/verify/bare+oneshot 预期拒绝+depdiff 预期变更）+depdiff="
    "恰 DEP-047 单行（邻行字节不动机证）+生产链（verify 2 bumped pins/ONE-SHOT 16 项/裸验证器 4253 行 "
    "0 drift）；源=p09b6_* 12 文件（sha256 逐文件钉扎，复演/生产字节同一对披露）；由 p09_b7_register.py "
    "事务内确定性生成")

# --------------------------- §12 披露面常量（沿用 78 项） -----------------------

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

# ---- 前继/前前继段落锚（verify 链 2 跳口径） --------------------------------
SNAP172_FOLLOW = "；executed_at 跟随 v172 快照（P07-B53 收官轮）"
SNAP173_FOLLOW = "；executed_at 跟随 v173 快照（P09-B54 首轮）"
SNAP174_FOLLOW = "；executed_at 跟随 v174 快照（P09-B55 收口轮）"
SNAP175_FOLLOW = "；executed_at 跟随 v175 快照（P09-B56 收口轮）"
SNAP176_FOLLOW = "；executed_at 跟随 v176 快照（P09-B57 勘误重开轮）"
SNAP177_FOLLOW = "；executed_at 跟随 v177 快照（P09-B58 版本特征确认轮）"
SNAP178_FOLLOW = "；executed_at 跟随 v178 快照（P09-B59 DEP-047 勘误回撤轮）"
SNAP179_FOLLOW = "；executed_at 跟随 v179 快照（P09-B60 证据摘录登记轮）"
SNAP178_DESC = ("VAL-P06-002 验证记录（v178：P09-B59（S-20261218-002）=2 文件 bump（03-002 v4 dep csv DEP-047 勘误回撤/"
    "03-008 v5 报告重生成分布 12/10/60）+ART-P09-0025 自注册+BT +P09-B59+PT +P09-B59+SH S-20261218-002+"
    "CK notes/plan+MF 尾注+VR 新增 VAL-P09-0026+VAL-P03-002 复跑行+IT ISSUE-P07-002 决议追加勘误段（状态保持 CLOSED，"
    "open_issue_ids 14 恒））后最终文件集重生成，行数=4253=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate "
    "全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
SNAP179_DESC = ("VAL-P06-002 验证记录（v179：P09-B60（S-20261218-003）=3 新增 EVIDENCE 件（ART-P09-0026..0028 "
    "validation/run_logs 三份摘录件）+ART-P09-0029 自注册+EV-P09-001..003 入 evidence_registry（788→791）+"
    "BT +P09-B60+PT +P09-B60+SH S-20261218-003+CK notes/plan+MF 尾注+VR 新增 VAL-P09-0027；零文件 bump、零生产面）"
    "后最终文件集重生成，行数=4257=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；"
    "语义沿革见 035 v3 描述与 ISSUE-P06-014）")

CK_B59_NEXT_PLAN = ("①P09-B59（S-20261218-002）外审复审回传——复审范围=DEP-047 勘误回撤（B58 外审不通过 P1 整改："
                    "维持态回撤+勘误披露+其余三漂移行维持复确认）+B58 外审不通过判定折叠；"
                    "②ISSUE-P07-010 维持 OPEN 待风险裁决轮（共享数据族未闭风险）；③ISSUE-P07-006/009 等 OPEN 项维持；"
                    "④OPEN issues 维持")
CK_B60_NEXT_PLAN = ("①P09-B60（S-20261218-003）外审复审回传——复审范围=证据摘录登记轮（B57/B58 外审共同点名的"
                    "仓外日志证据边界缺口收口：EV-P09-001..003+ART-P09-0026..0028 三份摘录件）；"
                    "②ISSUE-P07-010 维持 OPEN 待业主风险裁决轮（共享数据族未闭风险；park 泄漏处置保留义务）；"
                    "③ISSUE-P07-006/009 等 OPEN 项维持；④OPEN issues 维持")

EXPECTED_OPEN = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052",
    "ISSUE-P06-055", "ISSUE-P06-056", "ISSUE-P06-057", "ISSUE-P06-058",
    "ISSUE-P06-059", "ISSUE-P06-060", "ISSUE-P06-061", "ISSUE-P06-062",
    "ISSUE-P07-006", "ISSUE-P07-009", "ISSUE-P07-010"]

# ----------------------------- 本轮文本 ----------------------------------------

CK_B60_NOTE = (" P09-B60（S-20261218-003）：登记轮——B57/B58 两轮外审共同点名的证据边界缺口收口"
    "（race 门禁与验证链日志在仓库外、外审不可独立复核）。①三份摘录件入册（validation/run_logs/）："
    "p09_b57/b58/b59_excerpts.md 由登记脚本在事务内从 /home/bas/tpg-harness 的 p09b4_*/p09b5_*/p09b6_* "
    "运行日志确定性摘录生成（51 个源文件 sha256+字节长前置钉扎；非全量倾倒——每类取能独立证明关键断言的记录；"
    "字节同一对双名披露）：B57=复演全史（前置拒绝/self-test 回滚/一次通过/副本中程删除 FATAL+回滚 "
    "FileNotFoundError 如实披露）+--verify PASS+ONE-SHOT 12 项枚举+生产 rc=0；B58=-race 终门翻转史"
    "（r1 round 2/10 资源争用 FATAL+10 连绿孤证+r2c round 1 真翻转 w46 种子窗竞态触发加固）+复演拒绝/FATAL "
    "全史（r2 VR 平面弄脏拒绝/r2b 矩阵缓存缺失）+r3/r4 fresh-copy 一次通过（run/oneshot 与生产字节同、"
    "verify 5→6 bump 打印修正）+生产链（verify 6 bumped pins/ONE-SHOT 17 项/裸验证器 4252 行 0 drift）；"
    "B59=staged fresh-copy 链全绿 215s（copy/sha 4 点对账/presnap/selftest/run/verify/bare+oneshot 预期"
    "拒绝+depdiff 预期变更）+depdiff=恰 DEP-047 单行+生产链（verify 2 bumped pins/ONE-SHOT 16 项/裸验证器 "
    "4253 行 0 drift）。②EV-P09-001..003 入 evidence_registry.csv（788→791）；ART-P09-0026..0028（EVIDENCE）+"
    "ART-P09-0029（本脚本）入 REG（4253→4257）。③零生产面：reconstruction/、go.mod/go.sum、矩阵 json/md、"
    "dep csv v4、报告 v5、p03 验证器 v4 全零触碰；FP/MT/MM/FM/IT 零行改动（functions_completed=0）。"
    "④BT/PT +P09-B60（开批收口同轮）；SH S-20261218-003；CK/MF 指针到 P09-B60；快照 036 v178→v179"
    "（4257 行，bump-before-snapshot）。⑤VR +VAL-P09-0027（本轮信封内终门）。⑥终门=common/本脚本 "
    "self-test+--verify+裸验证器+双树 gofmt+middleware 整包 -race 十轮 0 race+裸跑+app 全模块 sweep 无 skip "
    "35/35 ok 0 FAIL（dep 平面零改动，无 p03 实跑，B57 零 bump 轮同口径）")

MF_B60_NOTE = (" P09 round 7 (S-20261218-003, batch P09-B60): evidence-artifact registration round closing the "
    "evidence-boundary gap named jointly by the B57/B58 external reviews (the race-gate and verification-chain "
    "logs live outside the repo, so external review could not independently re-verify the decisive run records). "
    "Three decisive-excerpt artifacts are registered under validation/run_logs/ (p09_b57/b58/b59_excerpts.md), "
    "generated deterministically by the registration script inside the transaction from the /home/bas/tpg-harness "
    "p09b4_*/p09b5_*/p09b6_* logs with per-source sha256+size pre-pinning (not a wholesale dump: each class "
    "contributes the records that independently prove the key assertions; byte-identical log pairs disclosed "
    "under both names). EV-P09-001..003 enter evidence_registry.csv (788->791, RUN_LOG_EXCERPT/E3/A); "
    "ART-P09-0026..0028 (EVIDENCE) + ART-P09-0029 (this script) enter the artifact registry (4253->4257); "
    "VR +VAL-P09-0027 (this round's in-envelope terminal gate). Zero production face (reconstruction/, "
    "go.mod/go.sum, matrix json/md, dep csv v4, report v5, p03 validator v4 all zero-touch); FP/MT/MM/FM/IT "
    "zero-row (functions_completed=0); ISSUE-P07-010 stays OPEN pending the owner "
    "risk adjudication round. "
    "BT/PT +P09-B60; SH S-20261218-003; CK/MF pointers at P09-B60; snapshot 036 v178->v179 (4257 rows, "
    "bump-before-snapshot). Terminal gate = common/script self-test + --verify + bare validator + dual-tree "
    "gofmt + middleware whole-package -race x10 0 race + bare run + app full-module sweep no skip 35/35 ok "
    "0 FAIL (no p03 re-run: the dependency plane is untouched this round, the B57 zero-bump precedent).")

BT_NAME = "P09 第七轮（登记轮）：B57/B58 外审点名的仓外日志证据边界缺口收口（MOD-011）"
BT_STRATEGY = ("证据摘录登记轮：把 p09b4_*/p09b5_*/p09b6_* 运行日志（复演链/--verify/ONE-SHOT 拒绝/-race 终门/"
    "裸验证器）的决定性摘录登记为仓内 evidence artifact（三份摘录件+EV-P09-001..003），源 sha256 前置钉扎；"
    "零生产面零 bump；占位纪律=零占位")
BT_INPUTS = ("/home/bas/tpg-harness p09b4_*/p09b5_*/p09b6_* 运行日志（51 文件 sha256 前置钉扎）；"
    "B57/B58 外审证据边界结论（SH/CK/MF 折叠段）")
BT_OUTPUTS = ("validation/run_logs/p09_b57_excerpts.md(ART-P09-0026);validation/run_logs/p09_b58_excerpts.md"
    "(ART-P09-0027);validation/run_logs/p09_b59_excerpts.md(ART-P09-0028);tracking/csv/evidence_registry.csv"
    "(EV-P09-001..003);tracking/csv/artifact_registry.csv(ART-P09-0026..0029);tracking/csv/validation_results.csv"
    "(VAL-P09-0027)")
BT_CRITERIA = ("三份摘录件事务内确定性生成+源 sha256 前置对账；EVREG 788→791；REG 4253→4257；快照 036 v179 "
    "4257 行 PASS 0 drift；零生产面（reconstruction/go.mod/go.sum/矩阵/dep csv v4/报告 v5/p03 验证器 v4 sha "
    "对账）；middleware 整包 -race 十轮 0 race+裸跑+app 全模块 sweep 无 skip 35/35 ok 0 FAIL（QIHOO_IDC=prod）+"
    "双树 gofmt；§12 零命中（形状串白名单 78 项）；本批 --verify PASS")
BT_NOTE = ("；P09-B60 第七轮（S-20261218-003）：开批+收口同轮（B22..B59 先例链）——证据摘录登记（EV-P09-001..003+"
    "ART-P09-0026..0028）；零文件 bump；functions_completed=0；门禁：51 源 sha 对账+摘录件 §12 零命中+整包 -race "
    "十轮 0 race+裸跑+sweep 35/35+双树 gofmt；本批 --verify PASS")

PT_B60_NAME = BT_NAME
PT_B60_DESC = ("①三份摘录件（validation/run_logs/）事务内确定性生成：B57=复演全史+verify+ONE-SHOT+生产；"
    "B58=-race 终门翻转史（10 连绿孤证+w46 真翻转触发件）+复演拒绝/FATAL 全史+r3/r4 一次通过+生产链；"
    "B59=staged 链全绿+sha 4 点对账+depdiff 恰 DEP-047 单行+生产链；51 源文件 sha256+字节长前置钉扎，"
    "非全量倾倒，字节同一对双名披露 ②EV-P09-001..003 入 evidence_registry.csv（788→791）③零生产面零 bump"
    "（reconstruction/、go.mod/go.sum、矩阵 json/md、dep csv v4、报告 v5、p03 验证器 v4 全零触碰；FP/MT/MM/"
    "FM/IT 零行改动）④dep 平面零改动无 p03 实跑（B57 零 bump 轮同口径）")
PT_B60_CRITERIA = BT_CRITERIA
PT_B60_NOTE = ("；P09-B60 第七轮（S-20261218-003）：开批收口同轮（B22..B59 先例链）；ISSUE-P07-010 维持 OPEN"
    "（风险裁决轮待开）；4 新登记行（3 摘录件+1 自注册）；functions_completed=0（FP 零行改动）")

SH_GOAL = "P09-B60 登记轮：B57/B58 外审点名的仓外日志证据边界缺口收口（MOD-011）"
SH_ROW_WORK = ("p09_b7_register.py 生产（ART-P09-0029 自注册，快照 v179@4257 行 0 drift，锚点 {T}，零文件 bump，"
    "轮前裸验证器 drift=恰空集）；①三份摘录件事务内确定性生成入册（validation/run_logs/p09_b57/b58/b59_excerpts.md，"
    "ART-P09-0026..0028）：51 个源文件（/home/bas/tpg-harness p09b4_*/p09b5_*/p09b6_*）sha256+字节长前置钉扎，"
    "每段带 source+sha256+字节对账锚，非全量倾倒（每类取能独立证明关键断言的记录），字节同一对双名披露，"
    "fence 安全守卫；②EV-P09-001..003 入 evidence_registry.csv（788→791，RUN_LOG_EXCERPT/E3/A）；"
    "③VR +VAL-P09-0027（本轮信封内终门）+VAL-P06-002 v179 跟随；④零生产面：reconstruction/、go.mod/go.sum、"
    "矩阵 json/md、dep csv v4、报告 v5、p03 验证器 v4 全零触碰（sha 对账）；FP/MT/MM/FM/IT 零行改动"
    "（functions_completed=0）；dep 平面零改动无 p03 实跑（B57 零 bump 轮同口径）；⑤BT +P09-B60+PT +P09-B60+"
    "SH S-20261218-003（functions=0）+CK/MF 指针到 P09-B60+快照 036 v178→v179（4257 行）；⑥§12 形状串白名单 "
    "78 项沿用零新增+新增文本与摘录件全量零命中；⑦终门：common/本脚本 self-test+--verify+裸验证器+双树 gofmt+"
    "middleware 整包 -race 十轮 0 race+裸跑+app 全模块 sweep 无 skip 35/35 ok 0 FAIL（QIHOO_IDC=prod 进程级注入，"
    "GOTOOLCHAIN=go1.21.5 脚本注入）")
SH_ROW_ARTS = ("ART-P09-0026..0028（三份摘录件 EVIDENCE）；ART-P09-0029（本脚本 REGISTRATION_SCRIPT）；"
    "EV-P09-001..003（evidence_registry）；ART-P06-036 v179（快照重生成）；BT +P09-B60；PT +P09-B60；"
    "validation_results VAL-P09-0027")
SH_ROW_NOTES = ("开批+收口同轮（B22..B59 先例链）；证据摘录登记轮零生产改动（reconstruction/ 零触碰）；"
    "ISSUE-P07-010 维持 OPEN（风险裁决轮待开，park 泄漏处置保留义务）；functions_completed=0（FP 零行改动）；"
    "零文件 bump+4 新登记行（轮前裸验证器 drift=恰空集）；锚点 {T}；036 v179")

SELF_DESC = ("P09-B60 证据摘录登记轮脚本（import p07_register_common）：①三份摘录件入册"
    "（validation/run_logs/p09_b57/b58/b59_excerpts.md，ART-P09-0026..0028）——由本脚本在登记事务内从 "
    "/home/bas/tpg-harness 的 p09b4_*/p09b5_*/p09b6_* 运行日志确定性摘录生成（51 个源文件 sha256+字节长前置"
    "钉扎；非全量倾倒：每类取能独立证明关键断言的记录；字节同一对双名披露；fence 安全守卫），收口 B57/B58 "
    "两轮外审共同点名的证据边界缺口（race 门禁与验证链日志在仓库外、外审不可独立复核）；②EV-P09-001..003 入 "
    "evidence_registry.csv（788→791，RUN_LOG_EXCERPT/E3/A）；③VR +VAL-P09-0027（本轮信封内终门）+VAL-P06-002 "
    "v179 跟随；④零生产面：reconstruction/、go.mod/go.sum、矩阵 json/md、dep csv v4、报告 v5、p03 验证器 v4 "
    "全零触碰，FP/MT/MM/FM/IT 零行改动（functions_completed=0；ISSUE-P07-010 维持 OPEN）；⑤BT/PT +P09-B60；"
    "SH +S-20261218-003；CK/MF 指针到 P09-B60、status 恒 P09_IN_PROGRESS；⑥快照 036 v178→v179（4257 行，"
    "bump-before-snapshot）；⑦§12：形状串白名单 78 项沿用零新增+新增文本与摘录件全量零命中；⑧终门（事务内"
    "顺序）：common --self-test→本脚本 --self-test→--verify→裸验证器→双树 gofmt→QIHOO_IDC=prod middleware "
    "整包 -race -count=1 十轮 0 race+裸跑一轮+app 全模块 sweep 不带 skip（恰 35 ok 0 FAIL）——dep 平面零改动"
    "无 p03 实跑（B57 零 bump 轮同口径）；GOTOOLCHAIN=go1.21.5 由本脚本注入全部 go 子进程；⑨事务=一次性守卫+"
    "严格前置状态断言（含源日志 sha 前置对账）+BaseException 字节回滚（含摘录件清除）+零触碰断言；自带 "
    "--self-test/--verify；严禁并发")

VR_ENV_INREPO = "linux/python3 -I / go1.21.5；真仓直跑实测（事务内终门顺序跑）"
VR_ROWS_SPEC = (
    ("VAL-P09-0027", "UNIT_TEST", SELF_ART,
     "本轮信封内终门（run_production 实跑）",
     "common/本脚本 self-test rc=0+--verify PASS+裸验证器 PASS+双树 gofmt 净+sweep 35/35 ok 0 FAIL+整包 -race 十轮 0 race",
     "零生产面纯登记轮：三份摘录件生成+EV/ART 登记+快照 v179；终门顺序全绿（QIHOO_IDC=prod 进程级，"
     "GOTOOLCHAIN=go1.21.5 注入）；dep 平面零改动无 p03 实跑（B57 零 bump 轮同口径）", VR_ENV_INREPO),
)

# ------------------------------ builders --------------------------------------

def build_registry(ar0, T, blob_base=None):
    """3 excerpt-artifact rows + the self row (4 rows appended, final 4257).
    blob_base defaults to ROOT; dry-run/self-test callers pass a directory
    holding placeholder excerpt bytes (row-count only)."""
    base = blob_base or ROOT
    out = [r[:] for r in ar0]
    for name, aid, ev_id in EXCERPTS:
        blob_path = f"{base}/{EXCERPT_DIR}/{name}"
        row = common.build_registry_row(
            aid, TASK, BATCH, "EVIDENCE", f"{EXCERPT_DIR}/{name}", blob_path,
            {"ART-P09-0026": EXCERPT_DESC_001, "ART-P09-0027": EXCERPT_DESC_002,
             "ART-P09-0028": EXCERPT_DESC_003}[aid], T, SESSION,
            related=ev_id)
        row[7] = "MARKDOWN"
        out = common.append_registry_row(out, row, tag=f"reg-{aid}")
    selfrow = common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P09-0025")
    return common.append_registry_row(out, selfrow, tag="reg-self")


def build_evreg(ev_rows, T):
    """Append EV-P09-001..003 (788 -> 791)."""
    out = [r[:] for r in ev_rows]
    if len(out[0]) != 13:
        sys.exit("FATAL: evidence_registry col mismatch (expected 13)")
    spec = (("EV-P09-001", "ART-P09-0026", EV_CLAIM_001, EV_LOC_001, EV_NOTES_001),
            ("EV-P09-002", "ART-P09-0027", EV_CLAIM_002, EV_LOC_002, EV_NOTES_002),
            ("EV-P09-003", "ART-P09-0028", EV_CLAIM_003, EV_LOC_003, EV_NOTES_003))
    prev = "EV-P06-752"
    for vid, art, claim, loc, notes in spec:
        out = common.append_row(out, [vid, "", "", "RUN_LOG_EXCERPT", "E3",
                                      HARNESS_DIR, loc, art, claim, "A",
                                      "VERIFIED", T, notes],
                                want_tail_id=prev, tag=f"ev-{vid}")
        prev = vid
    return out


def build_pt(pt_rows, T):
    row = ["P09-B60", "P09", PT_B60_NAME, PT_B60_DESC, "P09-B59", "P1_HIGH",
           "COMPLETED", "AI", BATCH, BT_INPUTS, BT_OUTPUTS, PT_B60_CRITERIA,
           T, T, PT_B60_NOTE]
    assert len(row) == 15
    return common.append_row(pt_rows, row, want_tail_id="P09-B59", tag="pt-b60")


def build_bt(bt_rows):
    row = [BATCH, "MOD-011", BT_NAME, BT_STRATEGY, "", "0", "P1_HIGH",
           "P09-B59", "2", "2", "COMPLETED", SESSION,
           BT_INPUTS, BT_OUTPUTS, BT_CRITERIA, BT_NOTE]
    assert len(row) == 16
    return common.append_row(bt_rows, row, want_tail_id="P09-B59", tag="bt-b60")


def build_ck(c, T):
    new_c = common.checkpoint_update(
        c,
        {"last_session_id": SESSION,
         "last_checkpoint_time": T,
         "current_batch_id": BATCH,
         "last_completed_task_id": BATCH,
         "next_session_plan": CK_B60_NEXT_PLAN},
        want={"status": MF_STATUS,
              "current_phase": MF_STATUS,
              "current_module_id": "MOD-011",
              "current_batch_id": "P09-B59",
              "last_completed_task_id": "P09-B59",
              "last_session_id": PREV_SESSION,
              "last_checkpoint_time": PREV_ANCHOR,
              "next_session_plan": CK_B59_NEXT_PLAN},
        notes_append=CK_B60_NOTE,
        notes_spent_marker=CK_B60_PREFIX,
        notes_guard_prefix=CK_B59_PREFIX,
        tag="ck")
    if CK_B58_PREFIX not in new_c["notes"]:
        sys.exit("PRE-WRITE REFUSAL: ck: the B58 (2-hop) paragraph missing")
    if new_c["open_issue_ids"] != EXPECTED_OPEN:
        sys.exit(f"PRE-WRITE REFUSAL: ck: open_issue_ids shape drifted "
                 f"({new_c['open_issue_ids']})")
    return new_c


def build_mf(m, T):
    if MF_B58_PREFIX not in m.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: mf: the B58 (2-hop) paragraph missing")
    return common.manifest_update(
        m, MF_B60_NOTE, MF_B60_PREFIX, MF_B59_PREFIX,
        status_expect=MF_STATUS, binary_id_expect=BINARY_ID, tag="mf")


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-18", SH_GOAL, "P09", BATCH, "",
           SH_ROW_WORK.replace("{T}", T), SH_ROW_ARTS, "0", "0", "0",
           "tracking/session/session_checkpoint.json", CK_B60_NEXT_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return common.append_row(sh_rows, row, want_tail_id=PREV_SESSION, tag="sh")


def build_vr(vr_rows, T):
    """VAL-P06-002 gains the v179 follow (executed_at -> T); VAL-P09-0027 appended."""
    out = [r[:] for r in vr_rows]
    i2 = common.find_row(out, 0, "VAL-P06-002", "VAL-P06-002")
    r2 = out[i2]
    if SNAP179_FOLLOW in r2[15]:
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v179 marker already present")
    if not r2[15].endswith(SNAP178_FOLLOW) or SNAP177_FOLLOW not in r2[15] \
            or SNAP176_FOLLOW not in r2[15] or SNAP175_FOLLOW not in r2[15] \
            or SNAP174_FOLLOW not in r2[15] or SNAP173_FOLLOW not in r2[15] \
            or SNAP172_FOLLOW not in r2[15]:
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 not at the v178 tail "
                 "(2-hop chain broken)")
    r2[14] = T
    r2[15] = r2[15] + SNAP179_FOLLOW
    out = common.append_row(out, ["VAL-P09-0027", "UNIT_TEST", "ARTIFACT", SELF_ART,
                                  VR_ROWS_SPEC[0][3], VR_ROWS_SPEC[0][6], BINARY_ID,
                                  "-", VR_ROWS_SPEC[0][4], VR_ROWS_SPEC[0][5],
                                  "PASS", "-", "", SELF_ART, T, "实测结果；真仓直跑"],
                            want_tail_id="VAL-P09-0026", tag="vr-0027")
    return out


def bump_snap_row(r36, snap_path, T):
    """036 in-place v+1 re-pin onto the regenerated snapshot bytes."""
    if r36[10] != "178" or (r36[13] or "").endswith(SNAP179_DESC) \
            or "（v179：P09-B60（S-20261218-003）" in (r36[13] or ""):
        sys.exit("PRE-WRITE REFUSAL: snap: 036 not at the v178 pre-state (target spent)")
    r = r36[:]
    r[8] = str(os.path.getsize(snap_path))
    r[9] = common.sha256(snap_path)
    r[10] = "179"
    r[11] = T
    r[12] = SESSION
    r[13] = r[13] + SNAP179_DESC
    r[14] = "VERIFIED"
    return r


# --------------------------- 摘录件生成器 ---------------------------------------

def render_excerpts(srcbase, title, meta_lines, entries):
    """Deterministic excerpt markdown from sha-pinned source logs."""
    out = [f"# {title}", ""]
    out += list(meta_lines)
    out.append("")
    for sid, etitle, proves, sources, note in entries:
        out.append(f"### {sid} | {etitle}")
        out.append(f"proves: {proves}")
        if note:
            out.append(f"note: {note}")
        seen = set()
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
            if sha in seen:
                out.append("（字节同一：sha256 与本段上文相同，内容不重复引）")
            else:
                seen.add(sha)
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


def write_excerpts(srcbase, created):
    """Render + write the three excerpt files (inside the transaction)."""
    os.makedirs(f"{ROOT}/{EXCERPT_DIR}", exist_ok=True)
    paths = []
    for name, _aid, _ev in EXCERPTS:
        title, meta, entries = EXCERPT_SPECS[name]
        text = render_excerpts(srcbase, title, meta, entries)
        p = f"{ROOT}/{EXCERPT_DIR}/{name}"
        common.atomic_write(p, text.encode("utf-8"))
        created.append(p)
        paths.append(p)
    common.scan_new_files("excerpt-files", paths,
                          extra_exclude=tuple(P09_SHAPE_ALLOWLIST)
                          + (BINARY_ID.split(":", 1)[1],))
    return paths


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
    ("ART-P07-0244", "reconstruction/app/internal/router/middleware/middle_process_retrieval_w44b_test.go", "6"),
    ("ART-P07-0251", "reconstruction/app/internal/router/middleware/middle_process_web_search_w44c_test.go", "2"),
)

B59_ZT_FACES = (
    (ART_GO_MOD, GO_MOD, "8"),
    (ART_GO_SUM, GO_SUM, "5"),
    (ART_W46_TEST, W46_TEST_REL, "5"),
    (ART_VAL, P03VAL, "4"),
    (ART_MX_SCRIPT, MATRIX_SCRIPT, "1"),
    (ART_MX_JSON, MATRIX_JSON, "1"),
    (ART_MX_MD, MATRIX_MD, "1"),
    (ART_DEPCSV, DEPCSV, "4"),
    (ART_REP, P03REP, "5"),
    (ART_B4, "automation/scripts/p09_b4_register.py", "1"),
    (ART_B5, "automation/scripts/p09_b5_register.py", "1"),
    (ART_B6, "automation/scripts/p09_b6_register.py", "1"),
)


def _face_ok(r, rel, want_v, bb):
    return (r is not None and r[10] == want_v and r[6] == rel
            and r[9] == hashlib.sha256(bb).hexdigest()
            and r[8] == str(len(bb)))


def _it_face(it_rows, findings):
    """IT is a zero-touch face this round: both plane states want the same
    B59-terminal issue rows (002 CLOSED+erratum, 010 OPEN errata)."""
    i002 = [x for x in it_rows[1:] if x and x[0] == "ISSUE-P07-002"]
    i010 = [x for x in it_rows[1:] if x and x[0] == "ISSUE-P07-010"]
    if len(it_rows) - 1 != IT_ROWS or not i002 or not i010:
        findings.append("issue_tracker row count/002/010 face drifted")
        return
    r2, r10 = i002[0], i010[0]
    want_res = ("【S-20261218-001 收口】" in (r2[12] or "")
                and (r2[12] or "").endswith("共享数据族未闭风险）。"))
    if r2[8] != "CLOSED" or not want_res \
            or r2[9] != IT_002_SESSION_PRE or r2[14] != IT_002_CREATED_PRE \
            or r2[15] != IT_002_UPDATED_PRE or r2[16] != IT_002_UPDATED_PRE:
        findings.append("ISSUE-P07-002 not at the B59 CLOSED+erratum state")
    if r10[8] != "OPEN" or r10[16] != "" \
            or r10[15] != IT_010_UPDATED \
            or not (r10[12] or "").startswith("【S-20261217-004 勘误重开】"):
        findings.append("ISSUE-P07-010 moved off the B57 OPEN errata state")


def deliverable_findings():
    """Dual-state mechanical sweep: pre = post-B59 terminal (p09_b6 self row
    tail, v178 snapshot, no EV-P09 rows); post = this round's terminal."""
    out = []
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(findings)")
    byid = {r[0]: r for r in ar[1:]}
    post = bool(ar) and bool(ar[-1]) and ar[-1][0] == SELF_ART
    blob = open(os.path.abspath(__file__), "rb").read()
    _r = byid.get(SELF_ART)
    if post and (_r is None or _r[6] != SCRIPT_REL or _r[12] != SESSION
                 or _r[9] != hashlib.sha256(blob).hexdigest()
                 or _r[8] != str(len(blob)) or _r[10] != "1"):
        out.append("post: the self row not at the v1 reg==disk state")
    if not post and _r is not None:
        out.append("pre: the self row already present")
    for name, aid, ev_id in EXCERPTS:
        rel = f"{EXCERPT_DIR}/{name}"
        r = byid.get(aid)
        if post:
            bb = open(f"{ROOT}/{rel}", "rb").read()
            if r is None or r[6] != rel or r[5] != "EVIDENCE" or r[7] != "MARKDOWN" \
                    or r[15] != ev_id or r[12] != SESSION or r[11] != ANCHOR \
                    or r[9] != hashlib.sha256(bb).hexdigest() \
                    or r[8] != str(len(bb)) or r[10] != "1":
                out.append(f"post: {aid} not at the v1 reg==disk state")
        elif r is not None:
            out.append(f"pre: {aid} already present")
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
    _it_face(it, out)
    bt = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(bt, 16, "batch_tasks(findings)")
    if len(bt) - 1 != (BT_ROWS_PRE + 1 if post else BT_ROWS_PRE) \
            or not bt or not bt[-1] \
            or bt[-1][0] != (BATCH if post else "P09-B59") \
            or bt[-1][10] != "COMPLETED":
        out.append("batch_tasks tail drifted")
    pt = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(pt, 15, "project_tasks(findings)")
    if len(pt) - 1 != (PT_ROWS_PRE + 1 if post else PT_ROWS_PRE) \
            or not pt or not pt[-1] \
            or pt[-1][0] != (BATCH if post else "P09-B59"):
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
        want_last = "VAL-P09-0027" if post else "VAL-P09-0026"
        if len(vr) - 1 != (VR_ROWS_FINAL if post else VR_ROWS_PRE) \
                or not vr or not vr[-1] or vr[-1][0] != want_last:
            out.append(f"validation_results tail/size not at {want_last}")
        _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
        if len(_v2) == 1:
            want_follow = SNAP179_FOLLOW if post else SNAP178_FOLLOW
            if not _v2[0][15].endswith(want_follow) \
                    or _v2[0][14] != (ANCHOR if post else PREV_ANCHOR):
                out.append(f"VAL-P06-002 not at the {want_follow[:14]} tail")
            for m in (SNAP172_FOLLOW, SNAP173_FOLLOW, SNAP174_FOLLOW,
                      SNAP175_FOLLOW, SNAP176_FOLLOW, SNAP177_FOLLOW,
                      SNAP178_FOLLOW):
                if m not in _v2[0][15]:
                    out.append("VAL-P06-002 2-hop chain broken (snapshot marker lost)")
        if post:
            _v27 = [x for x in vr[1:] if x and x[0] == "VAL-P09-0027"]
            if len(_v27) != 1 or _v27[0][10] != "PASS" or _v27[0][14] != ANCHOR:
                out.append("post: the VAL-P09-0027 row missing/not-PASS")
        elif any(x and x[0] == "VAL-P09-0027" for x in vr[1:]):
            out.append("pre: the VAL-P09-0027 row already present")
    ev = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(ev, 13, "evidence_registry(findings)")
    _want_ev_tail = "EV-P09-003" if post else "EV-P06-752"
    if len(ev) - 1 != (EVREG_ROWS_FINAL if post else EVREG_ROWS_PRE) \
            or not ev or not ev[-1] or ev[-1][0] != _want_ev_tail:
        out.append("evidence_registry tail/size drifted")
    elif post:
        for vid, art in (("EV-P09-001", "ART-P09-0026"), ("EV-P09-002", "ART-P09-0027"),
                         ("EV-P09-003", "ART-P09-0028")):
            row = [x for x in ev[1:] if x and x[0] == vid]
            if len(row) != 1 or row[0][7] != art or row[0][3] != "RUN_LOG_EXCERPT" \
                    or row[0][4] != "E3" or row[0][9] != "A" \
                    or row[0][10] != "VERIFIED" or row[0][11] != ANCHOR \
                    or row[0][5] != HARNESS_DIR:
                out.append(f"post: the {vid} row drifted")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None:
        out.append("the snapshot row missing")
    else:
        want_v = "179" if post else "178"
        want_desc = SNAP179_DESC if post else SNAP178_DESC
        if r36[10] != want_v or not (r36[13] or "").endswith(want_desc):
            out.append(f"036 not at the v{want_v} desc state")
        elif r36[9] != common.sha256(snap_path) \
                or r36[8] != str(os.path.getsize(snap_path)):
            out.append("036 does not pin the on-disk snapshot")
        else:
            snap = json.load(open(snap_path, encoding="utf-8"))
            if snap.get("rows_total") != (FINAL_ROWS if post else SNAP_ROWS_PRE) \
                    or snap.get("result") != "PASS" \
                    or snap.get("executed_at") != r36[11]:
                out.append("snapshot state drifted")
    for aid, rel, want_v in ZERO_TOUCH_FACES + B59_ZT_FACES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            out.append(f"zero-touch face drifted: {aid}")
    gm = open(f"{ROOT}/{GO_MOD}", encoding="utf-8").read()
    if any(ln not in gm for ln in GO_MOD_PINS):
        out.append("go.mod not at the B58 aligned pins")
    if len([x for x in open(f"{ROOT}/{GO_SUM}", encoding="utf-8").read().splitlines()
            if x]) != GO_SUM_LINES:
        out.append("go.sum not at 487 lines")
    dcr = common.read_csv(f"{ROOT}/{DEPCSV}")
    common.assert_cols(dcr, 15, "dependency_master(findings)")
    ci = dcr[0].index("binary_match_status")
    from collections import Counter
    if dict(Counter(r[ci] for r in dcr[1:])) != DEP_DIST:
        out.append("dependency_master distribution drifted")
    _r47 = [r for r in dcr[1:] if r[0] == DEP047_ID][0]
    if _r47[5] != "B" or _r47[6] != "PACKAGE_PREFIX_PRESENT" \
            or "P09-B59 勘误回撤" not in (_r47[14] or ""):
        out.append("DEP-047 not at the reverted row state")
    _mx = json.load(open(f"{ROOT}/{MATRIX_JSON}", encoding="utf-8"))
    _ms = _mx.get("summary") or {}
    if len(_ms.get("g1_drift_rows") or []) != 5 \
            or len(_ms.get("fatal_inconsistencies") or []) != 5 \
            or _ms.get("recommend_upgrade") != 57 or _ms.get("rows") != 82 \
            or _ms.get("absent_rows") != 10:
        out.append("matrix not at the discovery-timepoint face")
    _rep = json.load(open(f"{ROOT}/{P03REP}", encoding="utf-8"))
    if _rep.get("overall") != "PASS" \
            or (_rep.get("checks") or {}).get("V6_dependency_status_distribution") != DEP_DIST:
        out.append("p03 report not at the v5 post-revert face")
    b2 = open(f"{ROOT}/{MOD040}", "rb").read()
    j = json.loads(b2.decode("utf-8"))
    if json.dumps(j, ensure_ascii=False, indent=2) != b2.rstrip(b"\n").decode("utf-8"):
        out.append("MOD-040 serialization caliber drifted")
    return out


# ------------------------------- production -----------------------------------

def _go_env(idc=None):
    env = dict(os.environ, GOTOOLCHAIN="go1.21.5")
    if idc:
        env["QIHOO_IDC"] = idc
    return env


def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"P09-B60 anchor {ANCHOR}")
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
        hits.append("artifact_registry: ART-P09-0029 already present")
    for _n, aid, _e in EXCERPTS:
        if aid in byid:
            hits.append(f"artifact_registry: {aid} already present")
    if byid.get(SNAP_ROW) is not None and byid[SNAP_ROW][10] == "179":
        hits.append("artifact_registry: ART-P06-036 already at v179")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_B60_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: the P09-B60 paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_B60_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: the P09-B60 paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-20:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    if any(r and r[0] == "VAL-P09-0027" for r in _vr0[1:]):
        hits.append("validation_results: VAL-P09-0027 row already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP179_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v179 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0 = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0, 16, "batch_tasks(guard)")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        hits.append("batch_tasks: P09-B60 row already present")
    _pt0 = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0, 15, "project_tasks(guard)")
    if any(r and r[0] == BATCH for r in _pt0[1:]):
        hits.append("project_tasks: P09-B60 row already present")
    _ev0 = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(_ev0, 13, "evidence_registry(guard)")
    if any(r and (r[0] or "").startswith("EV-P09-") for r in _ev0[1:]):
        hits.append("evidence_registry: EV-P09 rows already present")
    for name, _a, _e in EXCERPTS:
        if os.path.exists(f"{ROOT}/{EXCERPT_DIR}/{name}"):
            hits.append(f"excerpt file already present: {EXCERPT_DIR}/{name}")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != MF_STATUS \
            or _ck0.get("current_phase") != MF_STATUS \
            or _ck0.get("current_batch_id") != "P09-B59" \
            or _ck0.get("current_module_id") != "MOD-011" \
            or _ck0.get("last_completed_task_id") != "P09-B59" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-B59 state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the B59 base")
    if _ck0.get("next_session_plan") != CK_B59_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    _ckn = _ck0.get("notes", "")
    if CK_B60_PREFIX in _ckn or CK_B59_PREFIX not in _ckn \
            or CK_B58_PREFIX not in _ckn:
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted (2-hop chain)")
    if _ck0.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit("PRECONDITION REFUSAL: checkpoint open_issue_ids drifted "
                 "(want the 14-id post-B58 list)")
    if _mf0.get("status") != MF_STATUS or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    _mfn = _mf0.get("notes", "")
    if MF_B60_PREFIX in _mfn or MF_B59_PREFIX not in _mfn \
            or MF_B58_PREFIX not in _mfn:
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted (2-hop chain)")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={(ar0[-1][0] if ar0 and ar0[-1] else None)!r})")
    for aid, rel, want_v in ZERO_TOUCH_FACES + B59_ZT_FACES:
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    if len(_vr0) - 1 != VR_ROWS_PRE or not _vr0 or not _vr0[-1] \
            or _vr0[-1][0] != "VAL-P09-0026":
        sys.exit("PRECONDITION REFUSAL: validation_results rows/tail drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(SNAP178_FOLLOW) \
            or SNAP177_FOLLOW not in _v2m[0][15] \
            or SNAP176_FOLLOW not in _v2m[0][15] \
            or SNAP175_FOLLOW not in _v2m[0][15] \
            or SNAP174_FOLLOW not in _v2m[0][15] \
            or SNAP173_FOLLOW not in _v2m[0][15] \
            or SNAP172_FOLLOW not in _v2m[0][15]:
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v178 tail state")
    r036 = byid.get(SNAP_ROW)
    if r036 is None or r036[10] != "178" \
            or not (r036[13] or "").endswith(SNAP178_DESC):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v178 pin")
    snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if snap0.get("rows_total") != SNAP_ROWS_PRE or snap0.get("result") != "PASS" \
            or snap0.get("executed_at") != r036[11] or r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_ev0) - 1 != EVREG_ROWS_PRE or not _ev0 or not _ev0[-1] \
            or _ev0[-1][0] != "EV-P06-752":
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: session_history rows/tail drifted")
    if len(_bt0) - 1 != BT_ROWS_PRE or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != "P09-B59" or _bt0[-1][10] != "COMPLETED":
        sys.exit("PRECONDITION REFUSAL: batch_tasks tail drifted")
    _pt_rows = len(_pt0) - 1
    if _pt_rows != PT_ROWS_PRE or not _pt0 or not _pt0[-1] \
            or _pt0[-1][0] != "P09-B59":
        sys.exit("PRECONDITION REFUSAL: project_tasks drifted")
    _it0 = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(_it0, 17, "issue_tracker(pre)")
    _ifail = []
    _it_face(_it0, _ifail)
    if _ifail:
        sys.exit("PRECONDITION REFUSAL: issue_tracker drifted: " + "; ".join(_ifail))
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
    # go.mod / go.sum / dep 平面：B58/B59 终态零触碰
    _gm0_txt = open(f"{ROOT}/{GO_MOD}", encoding="utf-8").read()
    if any(ln not in _gm0_txt for ln in GO_MOD_PINS):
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
    # 摘录源日志 sha 前置对账（51 文件）
    assert_source_pins(HARNESS_DIR)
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
                 "— the disk plane must equal the B59 terminal byte-for-byte")
    for tree in (GOLEGO, APP):
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/{tree}"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean on {tree}: "
                     f"{r.stdout.strip()[:200]}")

    # ---- dry-run builders on the pre-state ----
    new_ev = build_evreg(_ev0, T)
    if len(new_ev) - 1 != EVREG_ROWS_FINAL:
        sys.exit(f"DRY-RUN FAIL: final EVREG rows {len(new_ev) - 1} != {EVREG_ROWS_FINAL}")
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
        for name, _a, _e in EXCERPTS:
            open(os.path.join(_exd, name), "wb").write(b"dr\n")
        _reg_dry = build_registry(ar0, T, blob_base=_tdry)
        if len(_reg_dry) - 1 != FINAL_ROWS:
            sys.exit(f"DRY-RUN FAIL: final rows {len(_reg_dry) - 1} != {FINAL_ROWS}")
    bump_snap_row(byid[SNAP_ROW], f"{ROOT}/{SNAP}", T)
    common.scan_new_files("production", [os.path.abspath(__file__)],
                          extra_exclude=tuple(P09_SHAPE_ALLOWLIST)
                          + (BINARY_ID.split(":", 1)[1],))
    common.scan_new_record_texts(
        CK_B60_NOTE, MF_B60_NOTE, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES.replace("{T}", T), SH_ROW_ARTS, CK_B60_NEXT_PLAN,
        SNAP179_FOLLOW, SNAP179_DESC, SELF_DESC, BT_NAME, BT_STRATEGY,
        BT_INPUTS, BT_OUTPUTS, BT_CRITERIA, BT_NOTE, PT_B60_NAME, PT_B60_DESC,
        PT_B60_CRITERIA, PT_B60_NOTE, EV_CLAIM_001, EV_CLAIM_002, EV_CLAIM_003,
        EV_LOC_001, EV_LOC_002, EV_LOC_003, EXCERPT_DESC_001, EXCERPT_DESC_002,
        EXCERPT_DESC_003, GEN_NOTE, *(B57_INTRO + B58_INTRO + B59_INTRO),
        *(x[1] + x[2] + x[4] for x in B57_ENTRIES),
        *(x[1] + x[2] + x[4] for x in B58_ENTRIES),
        *(x[1] + x[2] + x[4] for x in B59_ENTRIES))

    # ============ Transaction ============
    plane = [REG, SNAP, VR, SH, CK, MF, BT, PT, EVREG, IT, FP, MT, MM, FM,
             DEPCSV, P03REP, P03VAL,
             GO_MOD, GO_SUM, MATRIX_SCRIPT, MATRIX_JSON, MATRIX_MD, W46_TEST_REL,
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
             SCRIPT_REL]
    plane += [rel for _, rel, _ in ZERO_TOUCH_FACES + B59_ZT_FACES]
    plane = sorted(set(f"{ROOT}/{x}" for x in plane))
    states = common.save_states(plane)
    created = []
    try:
        # ---- (a) the three excerpt files ----
        write_excerpts(HARNESS_DIR, created)
        for name, _a, _e in EXCERPTS:
            if os.path.getsize(f"{ROOT}/{EXCERPT_DIR}/{name}") == 0:
                sys.exit(f"FATAL: excerpt file empty: {name}")
        # ---- (b) EVREG ----
        _ev1 = common.read_csv(f"{ROOT}/{EVREG}")
        if common.rows_to_bytes(_ev1) != common.rows_to_bytes(_ev0):
            sys.exit("FATAL: ZERO-TOUCH violated: evidence_registry moved before step (b)")
        new_ev = build_evreg(_ev1, T)
        if len(new_ev) - 1 != EVREG_ROWS_FINAL:
            sys.exit(f"FATAL: evidence_registry rows {len(new_ev) - 1} != {EVREG_ROWS_FINAL}")
        common.atomic_write(f"{ROOT}/{EVREG}", common.rows_to_bytes(new_ev))
        common.assert_cols(common.read_csv(f"{ROOT}/{EVREG}"), 13, "evidence_registry(final)")
        # ---- (c) tracking planes ----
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
        for name, aid, _e in EXCERPTS:
            rel = f"{EXCERPT_DIR}/{name}"
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: the pinned {aid} does not match the "
                         "on-disk bytes (盘面重算 mismatch)")
        if _b[SELF_ART][9] != hashlib.sha256(open(os.path.abspath(__file__), "rb").read()).hexdigest() \
                or _b[SELF_ART][8] != str(os.path.getsize(os.path.abspath(__file__))):
            sys.exit("FATAL: the self row does not match the on-disk bytes")
        if _b[SNAP_ROW][9] != common.sha256(f"{ROOT}/{SNAP}") \
                or _b[SNAP_ROW][8] != str(os.path.getsize(f"{ROOT}/{SNAP}")):
            sys.exit("FATAL: 036 does not pin the on-disk snapshot")
        for aid, rel, _ in ZERO_TOUCH_FACES + B59_ZT_FACES:
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}"):
                sys.exit(f"FATAL: the zero-touch face {aid} drifted")
        # ---- zero-touch integrity ----
        common.assert_zero_touch(states, [f"{ROOT}/{x}" for x in
            ("AGENTS.md", IT, FP, MT, MM, FM, DEPCSV, P03REP, P03VAL,
             GO_MOD, GO_SUM, MATRIX_SCRIPT, MATRIX_JSON, MATRIX_MD, W46_TEST_REL,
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
             "automation/scripts/p09_b6_register.py")]
            + [f"{ROOT}/{rel}" for _, rel, _ in ZERO_TOUCH_FACES + B59_ZT_FACES])
        for rel in (EVREG, VR, SH, CK, MF, BT, PT, REG, SNAP):
            if open(f"{ROOT}/{rel}", "rb").read() == states[f"{ROOT}/{rel}"]:
                sys.exit(f"FATAL: expected-change face byte-identical: {rel}")
        if common.read_csv(f"{ROOT}/{EVREG}")[:len(_ev0)] != [r[:] for r in _ev0]:
            sys.exit("FATAL: ZERO-TOUCH violated: evidence_registry pre-round rows modified")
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
        if common.read_csv(f"{ROOT}/{IT}") != [r[:] for r in _it0]:
            sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker rows modified")
        if not common.snapshot_prefix(states, f"{ROOT}/{SH}"):
            sys.exit("FATAL: ZERO-TOUCH violated: session_history pre-round rows modified")
        _vr_now = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr_now) != len(_vr0) + 1:
            sys.exit("FATAL: validation_results row count drifted")
        _i_v2e = common.find_row(_vr0, 0, "VAL-P06-002", "zt-vr")
        for _j, (_a, _b2) in enumerate(zip(_vr0, _vr_now)):
            if _j == _i_v2e:
                if _b2[:14] != _a[:14] or _b2[14] != T \
                        or _b2[15] != _a[15] + SNAP179_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v178 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        if _vr_now[-1][0] != "VAL-P09-0027" or _vr_now[-1][10] != "PASS" \
                or _vr_now[-1][14] != T:
            sys.exit("FATAL: ZERO-TOUCH violated: the VAL-P09-0027 append row moved")
        f = deliverable_findings()
        if f:
            sys.exit("FATAL: deliverable findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))

        # ---- POST-WRITE TERMINAL GATE: strictly sequential ----
        for path, args, marker in (
                (f"{ROOT}/automation/scripts/p07_register_common.py",
                 ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--verify",), "P09B7 VERIFY PASS")):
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
                         f"VAL-P09-0027); rolling back all files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1",
                            "./internal/router/middleware/"],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        if t.returncode != 0 or "FAIL" in _tout or "ok  " not in t.stdout:
            sys.exit(f"FATAL: terminal gate failed (middleware bare run "
                     f"rc={t.returncode}, VR row VAL-P09-0027); rolling back all "
                     f"files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1", "-p", "1", "./..."],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        _ok_n = len([ln for ln in _tout.splitlines() if ln.startswith("ok ")])
        if t.returncode != 0 or "FAIL" in _tout or _ok_n != 35:
            sys.exit(f"FATAL: terminal gate failed (app sweep rc={t.returncode}, "
                     f"ok={_ok_n} want 35, VR row VAL-P09-0027); rolling back all "
                     f"files\n{_tout[-1200:]}")
    except BaseException:
        common.rollback(states)
        for p in created:
            try:
                os.unlink(p)
            except OSError:
                pass
        raise
    finally:
        os.chdir(os.path.abspath(os.path.dirname(__file__)))

    print("OK P09-B60 written with anchor " + T)
    print("  the P09 seventh round (evidence registration): the B57/B58 "
          "review-named evidence-boundary gap closed - three decisive-excerpt "
          "artifacts (validation/run_logs/p09_b57/b58/b59_excerpts.md, "
          "ART-P09-0026..0028) generated deterministically inside the "
          "transaction from the 51 sha-pinned /home/bas/tpg-harness p09b4_*/"
          "p09b5_*/p09b6_* logs (fresh-copy chains, --verify PASS, ONE-SHOT "
          "refusals, the -race gate history incl. the w46 seed-window flip "
          "trigger, bare validator PASS records); EV-P09-001..003 enter "
          "evidence_registry.csv (788->791); REG 4253->4257 (3 EVIDENCE rows + "
          "ART-P09-0029); VR +VAL-P09-0027; zero production changes "
          "(reconstruction/, go.mod/go.sum, matrix json/md, dep csv v4, report "
          "v5, p03 validator v4 all zero-touch), FP/MT/MM/FM/IT zero-row "
          "(functions_completed=0), ISSUE-P07-010 stays OPEN; BT/PT +P09-B60, "
          "SH S-20261218-003, snapshot 036 v179 (4257 rows PASS 0 drift); the "
          "terminal gate ran common/script self-test + --verify + bare "
          "validator + dual-tree gofmt + middleware whole-package -race x10 + "
          "bare run + full-module sweep with NO skip, sequentially INSIDE the "
          "envelope (no p03 re-run: the dependency plane is untouched, the B57 "
          "zero-bump precedent)")


# ------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the P09-B60 terminal state "
                 f"(rows={len(ar) - 1}, tail={(ar[-1][0] if ar and ar[-1] else None)!r})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    if self_row is None or self_row[12] != SESSION or self_row[6] != SCRIPT_REL \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)) or self_row[10] != "1":
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} reg==disk state")
    for name, aid, ev_id in EXCERPTS:
        rel = f"{EXCERPT_DIR}/{name}"
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[6] != rel or r[5] != "EVIDENCE" or r[7] != "MARKDOWN" \
                or r[15] != ev_id or r[12] != SESSION or r[11] != ANCHOR \
                or r[9] != hashlib.sha256(bb).hexdigest() \
                or r[8] != str(len(bb)) or r[10] != "1":
            sys.exit(f"VERIFY FAIL: {aid} not at the v1 reg==disk state")
    for aid, rel, want_v in ZERO_TOUCH_FACES + B59_ZT_FACES:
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
    if r36 is None or r36[10] != "179" or not (r36[13] or "").endswith(SNAP179_DESC) \
            or r36[11] != ANCHOR:
        sys.exit("VERIFY FAIL: 036 not at v179")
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
            or ck.get("next_session_plan") != CK_B60_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint phase/batch/module pointers drifted")
    if ck.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit(f"VERIFY FAIL: open_issue_ids not at the 14 state "
                 f"({ck.get('open_issue_ids')})")
    if CK_B60_PREFIX not in ck.get("notes", "") \
            or CK_B59_PREFIX not in ck.get("notes", "") \
            or CK_B58_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    s60 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s60) != 1 or s60[0][4] != BATCH or s60[0][3] != "P09" \
            or s60[0][8] != "0" or s60[0][10] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS or mf.get("binary_id") != BINARY_ID \
            or MF_B60_PREFIX not in mf.get("notes", "") \
            or MF_B59_PREFIX not in mf.get("notes", "") \
            or MF_B58_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/P09-B60 paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    if len(vr) - 1 != VR_ROWS_FINAL or not vr or not vr[-1] \
            or vr[-1][0] != "VAL-P09-0027":
        sys.exit("VERIFY FAIL: validation_results rows/tail drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP179_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v179 follow state")
    for m in (SNAP172_FOLLOW, SNAP173_FOLLOW, SNAP174_FOLLOW, SNAP175_FOLLOW,
              SNAP176_FOLLOW, SNAP177_FOLLOW, SNAP178_FOLLOW):
        if m not in _v2[0][15]:
            sys.exit("VERIFY FAIL: VAL-P06-002 snapshot-follow chain broken")
    _v27 = [x for x in vr[1:] if x and x[0] == "VAL-P09-0027"]
    if len(_v27) != 1 or _v27[0][10] != "PASS" or _v27[0][14] != r36[11]:
        sys.exit("VERIFY FAIL: the VAL-P09-0027 row missing/not-PASS/drifted")
    ev = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_FINAL or not ev or not ev[-1] \
            or ev[-1][0] != "EV-P09-003":
        sys.exit("VERIFY FAIL: evidence_registry rows/tail drifted")
    for vid, art, loc, claim in (("EV-P09-001", "ART-P09-0026", EV_LOC_001, EV_CLAIM_001),
                                 ("EV-P09-002", "ART-P09-0027", EV_LOC_002, EV_CLAIM_002),
                                 ("EV-P09-003", "ART-P09-0028", EV_LOC_003, EV_CLAIM_003)):
        row = [x for x in ev[1:] if x and x[0] == vid]
        if len(row) != 1 or row[0][7] != art or row[0][5] != HARNESS_DIR \
                or row[0][6] != loc or row[0][8] != claim \
                or row[0][3] != "RUN_LOG_EXCERPT" or row[0][4] != "E3" \
                or row[0][9] != "A" or row[0][10] != "VERIFIED" \
                or row[0][11] != ANCHOR:
            sys.exit(f"VERIFY FAIL: the {vid} row drifted")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P09-001" or it[-1][8] != "CLOSED":
        sys.exit("VERIFY FAIL: issue_tracker tail not at the ISSUE-P09-001 CLOSED state")
    _i010v = [x for x in it[1:] if x and x[0] == "ISSUE-P07-010"]
    if len(_i010v) != 1 or _i010v[0][8] != "OPEN" or _i010v[0][16] != "" \
            or _i010v[0][15] != IT_010_UPDATED \
            or not (_i010v[0][12] or "").startswith("【S-20261217-004 勘误重开】"):
        sys.exit("VERIFY FAIL: ISSUE-P07-010 moved off the B57 OPEN errata state")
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
    gm = open(f"{ROOT}/{GO_MOD}", encoding="utf-8").read()
    if any(ln not in gm for ln in GO_MOD_PINS):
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
    mx = json.load(open(f"{ROOT}/{MATRIX_JSON}", encoding="utf-8"))
    ms = mx.get("summary") or {}
    if len(ms.get("g1_drift_rows") or []) != 5 \
            or len(ms.get("fatal_inconsistencies") or []) != 5 \
            or ms.get("recommend_upgrade") != 57 or ms.get("rows") != 82 \
            or ms.get("absent_rows") != 10:
        sys.exit("VERIFY FAIL: matrix not at the discovery-timepoint face")
    _rep = json.load(open(f"{ROOT}/{P03REP}", encoding="utf-8"))
    if _rep.get("overall") != "PASS" \
            or (_rep.get("checks") or {}).get("V6_dependency_status_distribution") != DEP_DIST:
        sys.exit("VERIFY FAIL: p03 report not at the v5 post-revert face")
    print("P09B7 VERIFY PASS: registry 4257 rows at the P09-B60 terminal state; "
          "3 excerpt artifacts (ART-P09-0026..0028, validation/run_logs/) "
          "reg==disk + ART-P09-0029 reg==disk; EV-P09-001..003 in "
          "evidence_registry (791 rows); VR VAL-P09-0027 + VAL-P06-002 v179 "
          "follow; CK/MF pointers at P09-B60 with 2-hop history intact; "
          "BT/PT +P09-B60, SH S-20261218-003, snapshot 036 v179 pins the "
          "on-disk PASS record (4257 rows 0 drift); FP/MT/MM/FM/IT/go.mod/go."
          "sum/matrix json+md/dep csv v4/report v5/p03 validator zero-touch; "
          "ISSUE-P07-010 kept OPEN; matrix discovery face and the p03 v5 "
          "report invariants clean")


# --------------------------------- self-test ----------------------------------

def run_self_test():
    T = ANCHOR
    # ---- excerpt renderer on synthetic sources (positive + drifted negative) ----
    import tempfile
    with tempfile.TemporaryDirectory() as td:
        open(f"{td}/a.log", "w").write("PRECONDITION REFUSAL: ok\n")
        open(f"{td}/b.log", "w").write("ONE-SHOT GUARD: refusing\n")
        _src_save = dict(SRC)
        SRC.clear()
        SRC["a.log"] = (hashlib.sha256(open(f"{td}/a.log", "rb").read()).hexdigest(),
                        os.path.getsize(f"{td}/a.log"))
        SRC["b.log"] = (hashlib.sha256(open(f"{td}/b.log", "rb").read()).hexdigest(),
                        os.path.getsize(f"{td}/b.log"))
        _md = render_excerpts(td, "T", ("- meta line",), (
            ("E1", "t1", "p1", (("a.log", "a.log"), ("a.log", "a.log")),
             "same-bytes note"),
            ("E2", "t2", "p2", (("b.log", "b.log"),), "")))
        assert _md.startswith("# T\n") and "### E1 | t1" in _md \
            and "### E2 | t2" in _md \
            and "PRECONDITION REFUSAL: ok" in _md \
            and _md.count("```text") == 2 \
            and _md.count("（字节同一：sha256 与本段上文相同，内容不重复引）") == 1, \
            "SELF-TEST FAIL: the excerpt renderer drifted"
        open(f"{td}/a.log", "w").write("drifted bytes\n")
        try:
            render_excerpts(td, "T", (), (("E1", "t", "p", (("a.log", "a.log"),), ""),))
            sys.exit("SELF-TEST FAIL: the drifted source accepted")
        except SystemExit as e:
            if "source log drifted" not in str(e):
                raise
        open(f"{td}/c.log", "w").write("fence ```text inside\n")
        SRC["c.log"] = (hashlib.sha256(open(f"{td}/c.log", "rb").read()).hexdigest(),
                        os.path.getsize(f"{td}/c.log"))
        try:
            render_excerpts(td, "T", (), (("E1", "t", "p", (("c.log", "c.log"),), ""),))
            sys.exit("SELF-TEST FAIL: the fence-unsafe source accepted")
        except SystemExit as e:
            if "fence-unsafe" not in str(e):
                raise
        SRC.clear()
        SRC.update(_src_save)
    # ---- EVREG builder (positive + duplicate/tail negatives) ----
    _ev = [["h"] * 13, ["EV-P06-752"] + ["x"] * 12]
    _ev2 = build_evreg(_ev, T)
    assert [x[0] for x in _ev2[2:]] == ["EV-P09-001", "EV-P09-002", "EV-P09-003"]
    assert _ev2[2][3] == "RUN_LOG_EXCERPT" and _ev2[2][4] == "E3" \
        and _ev2[2][5] == HARNESS_DIR and _ev2[2][9] == "A" \
        and _ev2[2][10] == "VERIFIED" and _ev2[2][11] == T
    try:
        build_evreg(_ev2, T)
        sys.exit("SELF-TEST FAIL: the duplicate EV rows accepted")
    except SystemExit as e:
        if "already present" not in str(e):
            raise
    try:
        build_evreg([["h"] * 13, ["EV-WRONG"] + ["x"] * 12], T)
        sys.exit("SELF-TEST FAIL: the drifted EV tail accepted")
    except SystemExit as e:
        if "tail" not in str(e):
            raise
    # ---- PT/BT builders (positive + duplicate negatives) ----
    _pt2 = build_pt([["h"] * 15, ["P09-B59"] + ["y"] * 14], T)
    assert _pt2[2][0] == BATCH and _pt2[2][1] == "P09" \
        and _pt2[2][6] == "COMPLETED" and _pt2[2][12] == T
    try:
        build_pt(_pt2, T)
        sys.exit("SELF-TEST FAIL: the duplicate PT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bt2 = build_bt([["h"] * 16, ["P09-B59", "MOD-011"] + ["y"] * 14])
    assert _bt2[2][0] == BATCH and _bt2[2][1] == "MOD-011" \
        and _bt2[2][10] == "COMPLETED"
    try:
        build_bt(_bt2)
        sys.exit("SELF-TEST FAIL: the duplicate BT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ---- CK builder (positive + drifted/missing-predecessor negatives) ----
    _ck = {"notes": "前文" + CK_B58_PREFIX + "中段" + CK_B59_PREFIX,
           "last_session_id": PREV_SESSION, "status": MF_STATUS,
           "current_phase": MF_STATUS, "current_batch_id": "P09-B59",
           "current_module_id": "MOD-011", "last_completed_task_id": "P09-B59",
           "last_checkpoint_time": PREV_ANCHOR,
           "next_session_plan": CK_B59_NEXT_PLAN,
           "open_issue_ids": list(EXPECTED_OPEN)}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), T)
    assert _ck2["last_session_id"] == SESSION \
        and _ck2["current_batch_id"] == BATCH \
        and _ck2["last_completed_task_id"] == BATCH \
        and _ck2["status"] == MF_STATUS \
        and _ck2["next_session_plan"] == CK_B60_NEXT_PLAN \
        and _ck2["open_issue_ids"] == EXPECTED_OPEN \
        and CK_B60_PREFIX in _ck2["notes"] and CK_B59_PREFIX in _ck2["notes"] \
        and CK_B58_PREFIX in _ck2["notes"]
    for k, v in (("next_session_plan", "drifted"),
                 ("current_batch_id", "P09-B99"),
                 ("open_issue_ids", ["ISSUE-P07-002"])):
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
    # ---- MF writer (positive + spent/wrong-status/missing-predecessor negatives) ----
    _mf = {"status": MF_STATUS, "binary_id": BINARY_ID,
           "notes": "lead" + MF_B58_PREFIX + "mid" + MF_B59_PREFIX}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), T)
    assert _mf2["status"] == MF_STATUS and _mf2["binary_id"] == BINARY_ID \
        and _mf2["notes"].endswith(MF_B60_NOTE)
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
    # ---- SH builder ----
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
    # ---- VR builder (positive + duplicate/broken-chain negatives) ----
    _vr = [["h"] * 16,
           ["VAL-P06-002"] + ["x"] * 13
           + [PREV_ANCHOR, "tail" + SNAP172_FOLLOW + SNAP173_FOLLOW
              + SNAP174_FOLLOW + SNAP175_FOLLOW + SNAP176_FOLLOW
              + SNAP177_FOLLOW + SNAP178_FOLLOW],
           ["VAL-P09-0026"] + ["x"] * 15]
    _vr2 = build_vr(_vr, T)
    assert _vr2[1][14] == T and _vr2[1][15].endswith(SNAP179_FOLLOW) \
        and len(_vr2) == 4 and _vr2[3][0] == "VAL-P09-0027" \
        and _vr2[3][10] == "PASS" and _vr2[3][14] == T
    try:
        build_vr(_vr2, T)
        sys.exit("SELF-TEST FAIL: the duplicate VR rows accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = [r[:] for r in _vr]
    _bad[1][15] = "tail" + SNAP172_FOLLOW + SNAP179_FOLLOW
    try:
        build_vr(_bad, T)
        sys.exit("SELF-TEST FAIL: the broken-chain VR accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ---- snapshot 036 bump builder (positive + spent negative) ----
    with tempfile.TemporaryDirectory() as _td:
        _sp = os.path.join(_td, "snap.json")
        open(_sp, "wb").write(b'{"rows_total": 4257}\n')
        _r36 = ["ART-P06-036", "T", "B", "", "", "X", SNAP, "JSON", "1", "0" * 64,
                "178", PREV_ANCHOR, PREV_SESSION, "old" + SNAP178_DESC, "VERIFIED", ""]
        _r36b = bump_snap_row(_r36[:], _sp, T)
        assert _r36b[10] == "179" and _r36b[11] == T and _r36b[12] == SESSION \
            and _r36b[13].endswith(SNAP179_DESC) \
            and _r36b[9] == hashlib.sha256(open(_sp, "rb").read()).hexdigest() \
            and _r36b[8] == str(os.path.getsize(_sp))
        try:
            bump_snap_row(_r36b[:], _sp, T)
            sys.exit("SELF-TEST FAIL: the spent snap bump accepted")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
    # ---- registry builder on synthetic rows (positive + spent negative) ----
    with tempfile.TemporaryDirectory() as _td:
        _exd = os.path.join(_td, EXCERPT_DIR)
        os.makedirs(_exd)
        for name, _a, _e in EXCERPTS:
            open(os.path.join(_exd, name), "wb").write(b"excerpt-bytes\n")
        syn = [["h"] * 16, ["ART-P09-0025"] + ["y"] * 15]
        syn2 = build_registry(syn, T, blob_base=_td)
        _b = {r[0]: r for r in syn2[1:]}
        assert len(syn2) - 1 == len(syn) - 1 + 4
        for name, aid, ev_id in EXCERPTS:
            assert _b[aid][5] == "EVIDENCE" and _b[aid][7] == "MARKDOWN" \
                and _b[aid][10] == "1" and _b[aid][15] == ev_id \
                and _b[aid][12] == SESSION, aid
        assert _b[SELF_ART][5] == "REGISTRATION_SCRIPT" and _b[SELF_ART][10] == "1" \
            and _b[SELF_ART][12] == SESSION and _b[SELF_ART][15] == "ART-P07-0048;ART-P09-0025"
        try:
            build_registry(syn2, T, blob_base=_td)
            sys.exit("SELF-TEST FAIL: the spent registry build accepted")
        except SystemExit as e:
            if "already present" not in str(e):
                raise
    # ---- live byte checks ----
    assert deliverable_findings() == []
    for p in (MF, CK):
        b = open(f"{ROOT}/{p}", "rb").read()
        obj = json.loads(b.decode("utf-8"))
        assert common.dump_json_nl(obj) == b, \
            f"SELF-TEST FAIL: {p} does not byte-round-trip"
    for p in (BT, PT, VR, IT, SH, FP, MT, MM, REG, EVREG, DEPCSV):
        b = open(f"{ROOT}/{p}", "rb").read()
        assert common.rows_to_bytes(common.read_csv(f"{ROOT}/{p}")) == b, \
            f"SELF-TEST FAIL: {p} does not byte-round-trip"
    _gm = open(f"{ROOT}/{GO_MOD}", encoding="utf-8").read()
    assert all(x in _gm for x in GO_MOD_PINS)
    # MOD-040.json serialization caliber (zero-touch face this round)
    b = open(f"{ROOT}/{MOD040}", encoding="utf-8").read()
    j = json.loads(b)
    assert json.dumps(j, ensure_ascii=False, indent=2) == b.rstrip("\n")
    # sec.12 boundary positives/negatives
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert common.CRED_RE.search("Bearer " + _synth_cred)
    assert all(common.cred_shape_hits(n) == [n] for n in P09_SHAPE_ALLOWLIST), \
        "SELF-TEST FAIL: an allowlist entry no longer trips the shape scan"
    assert len(set(P09_SHAPE_ALLOWLIST)) == len(P09_SHAPE_ALLOWLIST) == 78, \
        "SELF-TEST FAIL: duplicate allowlist entries or the 78-entry face drifted"
    try:
        common.scan_new_record_texts("note with " + _synth_cred)
        sys.exit("SELF-TEST FAIL: the scan accepted a credential")
    except SystemExit as e:
        if "credential scan" not in str(e):
            raise
    for s in (CK_B60_NOTE, MF_B60_NOTE, BT_NOTE, PT_B60_NOTE, SELF_DESC,
              EV_CLAIM_001, EV_CLAIM_002, EV_CLAIM_003, EXCERPT_DESC_001,
              EXCERPT_DESC_002, EXCERPT_DESC_003, SNAP179_DESC,
              SH_ROW_WORK.replace("{T}", T), VR_ROWS_SPEC[0][5]):
        assert not common.CRED_RE.search(s) and not common.cred_shape_hits(s), \
            "SELF-TEST FAIL: a record text trips the §12 scan"
    print("SELF-TEST PASS: the P09-B60 face — the excerpt renderer pins source "
          "sha/size, renders fenced decisive segments with byte-identical "
          "same-sha disclosure, and refuses drifted/fence-unsafe sources; the "
          "EV builder appends EV-P09-001..003 (RUN_LOG_EXCERPT/E3/A) refusing "
          "duplicate/drifted tails; the PT/BT/ck/mf/sh/vr builders pass "
          "synthetic positives and refuse spent/drifted/missing-predecessor/"
          "duplicate states (open_issue_ids held constant at the 14-id face); "
          "the 036 bump builder re-pins v178->v179 recomputing size/sha and "
          "refuses the spent state; the registry builder appends 3 EVIDENCE "
          "rows + the self row refusing the spent state; the deliverable sweep "
          "passes on the live bytes at either plane state; CK/MF/BT/PT/VR/IT/"
          "SH/FP/MT/MM/REG/EVREG/DEPCSV live byte round-trips; the MOD-040."
          "json serialization caliber pinned; sec.12 boundary positives/"
          "negatives with all 78 allowlist entries verified to trip the shape "
          "scan and the new record texts run clean")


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
