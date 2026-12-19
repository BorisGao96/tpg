#!/usr/bin/env python3
"""P09-B64 第十一轮（17 行计数列登记更正轮；import p07_register_common + p09_b10_register/p09_b9_register
为直系前继在册常量；直系前继=p09_b10/B63，前前继=p09_b9/B62，2 跳口径）。

业主改向裁决（2026-12-19）：任务初版「13 个仓库层模块落码」经盘面实查不成立——13 模块
（MOD-016/017/018/019/020/021/023/024/025/026/027/030/031）已于 P07-B41（57f76fe，S-20261211-002/003）
全量落码交付（49 业务函数 R06+3 GENERATED 照录，stub 统一时摘除 panic 体）并通过外审（3ae839d PASS），
B54 再把其测试面统一到真实核心；缺陷仅在 module_tasks.csv 的 reconstructed_function_count 列仍为 0
（B41/B42/B53 交付轮只更新状态列与注记、漏更计数列的系统性登记漂移；同型行含 MOD-010/013/035/039 四个
非仓库层模块）。裁决=B64 改向登记更正轮，17 行一并更正一轮清掉漂移；原「W3 重建误派」作废。
  A. MT 17 行 reconstructed_function_count 逐行 0→实数（13 仓库层 49 函数+非仓库层 18 函数）；目标值=
     本脚本在事务内按 function_progress 本包 PROJECT_BUSINESS R06 实数现算对账（不用任何估计值）；逐行
     注记披露漂移根因与本轮范围；状态列/integrated 列/其余 23 行零触碰。
  B. 磁盘实现面核验：13 仓库层包生产 .go 文件零 panic+4 非仓库层包在位（deliverable findings）。
  C. 摘录件 validation/run_logs/p09_b64_excerpts.md（ART-P09-0036 EVIDENCE）+EV-P09-006 入册
     （793→794）：轮前独立复跑批 p09b12_cargo_*（13 仓库层包 -race 全覆盖+middleware 整包 -race 十轮+
     裸跑+sweep 35 ok+双树 gofmt）于本轮预字节面逐轮落盘；presnap 前置对账零生产漂移。信封内终门为
     capture_output rc 断言（成功即丢弃，b62/b63 同口径），在盘决定性证据=本复跑批。
  D. ART-P09-0036（EVIDENCE）+ART-P09-0035（本脚本 REGISTRATION_SCRIPT）入 artifact_registry.csv
     （4262→4264）。
  E. VR +VAL-P09-0033（本轮信封内终门）+VAL-P09-0034（17 行更正覆盖面）；VAL-P06-002 executed_at
     跟随 v183 快照。
  F. BT/PT +P09-B64（开批收口同轮）；SH +S-20261219-003（functions_completed=0）；CK/MF 指针到
     P09-B64；快照 ART-P06-036 v182→v183（4264 行，bump-before-snapshot）。
  零生产面：reconstruction/、go.mod/go.sum 零触碰；IT 全表零触碰（13 OPEN issue 状态一律不动）；
  FP/MM/FM 零触碰；EVREG 仅 +EV-P09-006 单行追加（前 793 行零触碰）。

事务=一次性守卫+严格前置状态断言（含 zero-touch 面 reg==disk 全量前置对账+MT 17 行前置钉扎+目标值
FP 现算对账）+BaseException 字节回滚+零触碰断言。终门（事务内顺序）：common --self-test→本脚本
--self-test→--verify→裸验证器→双树 gofmt→13 仓库层包 -race 全覆盖→middleware 整包 -race -count=1
十轮 0 race 0 FAIL→裸跑→app 全模块 sweep 无 skip（恰 35 ok 0 FAIL）。dep 平面零改动，无 p03 实跑。
严禁与 verify/self-test 并发。

Usage: p09_b11_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify
"""
import hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common
from p06_txn import snapshot_gate
import p09_b9_register as b9
import p09_b10_register as b10

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])

BATCH = "P09-B64"
TASK = "P09-B64"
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
W46_TEST_REL = b10.W46_TEST_REL
MOD040 = b10.MOD040

SCRIPT_REL = "automation/scripts/p09_b11_register.py"
SELF_ART = "ART-P09-0035"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
EXCERPT_DIR = "validation/run_logs"
EXCERPT = ("p09_b64_excerpts.md", "ART-P09-0036", "EV-P09-006")
EXCERPT_ART = EXCERPT[1]
EV_ID = EXCERPT[2]
SESSION = "S-20261219-003"
ANCHOR = "2026-12-19T08:00:00Z"
PREV_SESSION = b10.SESSION          # p09_b10 / P09-B63
PREV_ANCHOR = b10.ANCHOR            # 2026-12-19T04:00:00Z
BINARY_ID = b10.BINARY_ID
MF_STATUS = b10.MF_STATUS
CK_B64_PREFIX = " P09-B64（S-20261219-003）："
MF_B64_PREFIX = " P09 round 11 (S-20261219-003, batch P09-B64):"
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
PRESNAP = f"{HARNESS_DIR}/p09b12_presnap/target_files.sha"

REG_ROWS_PRE = 4262
REG_TAIL_PREV = "ART-P09-0033"
FINAL_ROWS = 4264
SH_ROWS_PRE = 224
SH_ROWS_FINAL = 225
VR_ROWS_PRE = 289
VR_ROWS_FINAL = 291
BT_ROWS_PRE = 63
PT_ROWS_PRE = 136
IT_ROWS = 116
EVREG_ROWS_PRE = 793
EVREG_ROWS_FINAL = 794
FP_R06 = 975
FM_BUSINESS_TOTAL = 700
MM_ROWS = 40
MT_ROWS = 40
SNAP_ROWS_PRE = 4262
GO_SUM_LINES = 487
DEP_DIST = b9.DEP_DIST
DEP047_ID = "DEP-047"
EXPECTED_OPEN = b9.EXPECTED_OPEN   # 13 ids, unchanged this round

# 本轮 17 行：module_id -> (匹配口径, 包匹配串, 目标值=本包 PROJECT_BUSINESS R06 实数)
MT_WORK = (
    ("MOD-010", "eq", "app/internal/router", 4),
    ("MOD-013", "eq", "app/internal/web/controller/chat_handler", 6),
    ("MOD-016", "contains", "api_repo/browser_result_repo", 6),
    ("MOD-017", "contains", "api_repo/datasets_repo", 5),
    ("MOD-018", "contains", "api_repo/freq_limit_info_repo", 4),
    ("MOD-019", "contains", "api_repo/gpu_usage_api_repo", 6),
    ("MOD-020", "contains", "api_repo/llm_model_repo", 2),
    ("MOD-021", "contains", "api_repo/location_info_repo", 3),
    ("MOD-023", "contains", "api_repo/openai_tokenize_repo", 3),
    ("MOD-024", "contains", "api_repo/pot_api_repo", 3),
    ("MOD-025", "contains", "api_repo/push_to_pingce_repo", 3),
    ("MOD-026", "contains", "api_repo/robot_repo", 2),
    ("MOD-027", "contains", "api_repo/search_result_repo", 5),
    ("MOD-030", "contains", "api_repo/so_model_tokenize_repo", 4),
    ("MOD-031", "contains", "api_repo/vector_model_repo", 3),
    ("MOD-035", "eq", "app/internal/web/service/crontab_service", 2),
    ("MOD-039", "eq", "main", 6),
)
REPO13_DIRS = ("browser_result_repo", "datasets_repo", "freq_limit_info_repo",
               "gpu_usage_api_repo", "llm_model_repo", "location_info_repo",
               "openai_tokenize_repo", "pot_api_repo", "push_to_pingce_repo",
               "robot_repo", "search_result_repo", "so_model_tokenize_repo",
               "vector_model_repo")
NONREPO4_FACES = ("reconstruction/app/internal/router",
                  "reconstruction/app/internal/web/controller/chat_handler",
                  "reconstruction/app/internal/web/service/crontab_service",
                  "reconstruction/app/main.go")

# --------------------------- §12 披露面常量（沿用 81 项） -----------------------

P09_SHAPE_ALLOWLIST = b10.P09_SHAPE_ALLOWLIST

# --------------------- 摘录源日志身份锚（sha256 + 字节长，前置钉扎） ------------

SRC = {
    "p09b12_cargo_gofmt.log": ("b93e66a443517e3fa5ebef89e8ec067b5640abf28f5c2d959f115c16ffa9184d", 128),
    "p09b12_cargo_repo13.log": ("f3c02a0df195f9f006244dbe7814d4df5e6361d2c7e6ec7645f8d39cbbc1ffb3", 2593),
    "p09b12_cargo_race.log": ("7c50e64ddd3a186851acd161a887c42633935810feb51725108a9a2c781b4dd8", 791),
    "p09b12_cargo_bare.log": ("7cd13bd42eebb2395490adf9825f85bdf29824d678cd149de7aa4790491cd081", 82),
    "p09b12_cargo_sweep.log": ("697ea2c002831b29fab79a0b17bbabac68fecb0df4c2af90c29abd527d0c870e", 3750),
    "p09b12_presnap/target_files.sha": ("ddcd66179b6d34f6012a9cf1e2ea5db37cee7fe97869e97697124e50203cde47", 6650),
}

# ----------------------------- 本轮文本 ----------------------------------------

SNAP183_FOLLOW = "；executed_at 跟随 v183 快照（P09-B64 计数列登记更正轮）"
SNAP183_DESC = ("VAL-P06-002 验证记录（v183：P09-B64（S-20261219-003）=ART-P09-0035..0036 新行"
                "（本脚本自注册+p09_b64_excerpts.md 摘录件 EVIDENCE）+EV-P09-006 入 evidence_registry"
                "（793→794）+MT 17 行 reconstructed_function_count 勘误（13 仓库层+4 非仓库层同型行）"
                "+BT/PT +P09-B64+SH S-20261219-003+CK/MF 指针+VR 新增 VAL-P09-0033..0034；零生产面、"
                "IT 全表零触碰、13 OPEN issue 不动、FP/MM/FM 零触碰）后最终文件集重生成，行数=4264=提交"
                "树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 "
                "035 v3 描述与 ISSUE-P06-014")

SELF_DESC = ("P09-B64 第十一轮登记脚本（S-20261219-003）：17 行计数列登记更正轮（业主改向裁决：初版落码"
    "任务前提经盘面实查不成立——13 仓库层模块已于 P07-B41 全量交付并通过外审，缺陷仅在 module_tasks.csv "
    "计数列 0=系统性登记漂移；MT 17 行 reconstructed_function_count 逐行勘误+目标值 FP R06 现算对账+"
    "p09_b64_excerpts.md+EV-P09-006）；import p07_register_common；ONE-SHOT 守卫+self-test+fresh-copy "
    "复演先行+生产落盘+bump-before-snapshot+--verify+裸验证器+信封内终门（含 13 仓库层包 -race 全覆盖）")

VR_VAL_0033 = dict(
    vid="VAL-P09-0033", vtype="UNIT_TEST", scope_type="ARTIFACT", scope_id="ART-P09-0035",
    tname="本轮信封内终门（run_production 实跑）",
    tenv="linux/python3 -I / go1.21.5；真仓直跑实测（事务内终门顺序跑）",
    expect="common/本脚本 self-test rc=0+--verify PASS+裸验证器 PASS+双树 gofmt 净+13 仓库层包 -race "
           "全覆盖 0 FAIL+middleware 整包 -race 十轮 0 race+裸跑+app 全模块 sweep 无 skip 恰 35 ok "
           "0 FAIL",
    actual="零生产面登记更正轮：MT 17 行计数列勘误+摘录件 ART-P09-0036+EV-P09-006+快照 v183；终门顺序"
           "全绿（QIHOO_IDC=prod 进程级，GOTOOLCHAIN=go1.21.5 注入）；轮前独立复跑批 p09b12_cargo_* "
           "逐轮落盘（E1..E6）；dep 平面零改动无 p03 实跑",
    ev="EV-P09-006", art="ART-P09-0035",
    notes="实测结果；真仓直跑",
)
VR_VAL_0034 = dict(
    vid="VAL-P09-0034", vtype="STATIC_CONSISTENCY", scope_type="ARTIFACT", scope_id="ART-P09-0035",
    tname="17 行计数列更正覆盖面：逐行目标值现算对账+耦合变更面",
    tenv="linux/python3 -I；事务内 FM PROJECT_BUSINESS+FP R06 现算对账+逐行 want 前置钉扎+行级耦合断言",
    expect="17 行逐行 related/analyzed==目标值、reconstructed/integrated 前置=0、状态=COMPLETED 前置"
           "钉扎；目标值==脚本按 FM/FP 现算的本包 PROJECT_BUSINESS R06 实数；仅计数列与注记两处耦合变更"
           "；13 仓库层包生产文件零 panic+4 非仓库层包在位",
    actual="17 行全更正（13 仓库层 49 函数+4 非仓库层 18 函数）；非 17 行字节零触碰；FP/MM/FM/IT/"
           "EVREG-前 793 行零触碰；漂移根因（B41/B42/B53 交付轮漏更计数列）逐行注记披露",
    ev="", art="ART-P09-0035",
    notes="实测结果；MT 为本轮变更面",
)

CK_B64_NOTE = (" P09-B64（S-20261219-003）：17 行计数列登记更正轮——任务初版「13 个仓库层模块落码」经盘面"
    "实查不成立：13 模块（MOD-016..031 系列）已于 P07-B41（57f76fe，S-20261211-002/003）全量落码交付"
    "（49 业务函数 R06+3 GENERATED 照录，stub 统一时摘除 panic 体）并通过外审（3ae839d PASS），B54 又把"
    "其测试面统一到真实核心；缺陷仅在 module_tasks.csv 的 reconstructed_function_count 列仍为 0——"
    "B41/B42/B53 交付轮只更新了状态列与注记、漏更计数列（系统性登记漂移；同型行还有 MOD-010/013/035/039 "
    "四个非仓库层模块）。业主裁决（2026-12-19）：B64 改向登记更正轮，17 行一并更正一轮清掉漂移；原「W3 "
    "重建误派」作废与 B64 无关联。①MT 17 行 reconstructed_function_count 逐行 0→实数（13 仓库层 49 "
    "函数+非仓库层 18 函数；目标值=脚本事务内按 function_progress 本包 PROJECT_BUSINESS R06 实数现算"
    "对账+磁盘实现面核验[13 仓库层包生产文件零 panic]），逐行注记披露漂移根因；状态列/integrated 列/"
    "其余 23 行零触碰；integrated 列口径各模块历史不一致（多数已交付模块为 0）非本轮漂移类、不动。"
    "②摘录件 p09_b64_excerpts.md（ART-P09-0036，EV-P09-006）=轮前独立复跑批 p09b12_cargo_*（13 仓库层"
    "包 -race 全覆盖 0 FAIL+middleware 整包 -race 十轮 0 race+裸跑+app 全模块 sweep 恰 35 ok 0 FAIL+"
    "双树 gofmt 0 行）于本轮预字节面逐轮落盘；presnap（p09b12_presnap）前置对账零生产漂移。③零生产面："
    "reconstruction/、go.mod/go.sum 零触碰；IT 全表零触碰（13 OPEN issue 不动）；FP/MM/FM 零触碰"
    "（functions_completed=0）。④REG 4262→4264（+ART-P09-0035 自注册+ART-P09-0036 摘录件）；EVREG "
    "793→794（+EV-P09-006）；VR +VAL-P09-0033（本轮信封内终门）+VAL-P09-0034（17 行更正覆盖面）+"
    "VAL-P06-002 v183 跟随；BT/PT +P09-B64；SH S-20261219-003；快照 036 v182→v183（4264 行，"
    "bump-before-snapshot）。⑤终门=common/本脚本 self-test+--verify+裸验证器+双树 gofmt+13 仓库层包 "
    "-race+middleware 整包 -race 十轮+裸跑+app 全模块 sweep 无 skip 恰 35 ok 0 FAIL（dep 平面零改动，"
    "无 p03 实跑）")

CK_B64_NEXT_PLAN = ("①P09-B64（S-20261219-003）外审复审回传——复审范围=17 行计数列登记更正轮"
    "（ART-P09-0036/EV-P09-006+覆盖面 VAL-P09-0034）；②P09-B63（S-20261219-002）外审复审回传仍待"
    "（B62/B61 亦仍待）；③其余五竞争族 issue（050/052/059/07-006/07-009）OPEN 维持（结论留业主后续"
    "处置）；④OPEN issues（13）维持")

MF_B64_NOTE = (" P09 round 11 (S-20261219-003, batch P09-B64): the owner-adjudicated direction change "
    "executed. The task premise (reconstruct the 13 repository-layer modules) was void on disk "
    "inspection: all 13 were already fully delivered as real code in P07-B41 (57f76fe, externally "
    "reviewed PASS 3ae839d) and their test faces were unified onto the real core in B54; the only "
    "defect was the stale reconstructed_function_count column (0) in module_tasks.csv - the "
    "B41/B42/B53 delivery rounds updated the status column and notes but never the count column "
    "(systematic registration drift; the same-shaped rows include the four non-repository modules "
    "MOD-010/013/035/039). Adjudication: B64 becomes a registration-correction round fixing all 17 "
    "rows in one transaction (13 repository-layer + 4 non-repository same-class rows); the rescinded "
    "W3 mis-dispatch is annulled and unrelated to B64. (1) MT: 17 rows reconstructed_function_count "
    "0->real count (49 repository-layer + 18 non-repository functions), the target value cross-"
    "checked at run time against the live function_progress PROJECT_BUSINESS R06 per-package counts "
    "plus a disk implementation audit (zero panic in the 13 repository packages' production files); "
    "per-row notes disclose the drift root cause; status/integrated columns and the other 23 rows "
    "zero-touch. (2) Evidence: the pre-round independent rerun batch p09b12_cargo_* (13 repository "
    "packages -race full coverage 0 FAIL + middleware whole-package -race x10 0 race + bare run + "
    "app full-module sweep exactly 35 ok 0 FAIL + dual-tree gofmt clean) persisted per-step on the "
    "pre-round byte plane and registered as validation/run_logs/p09_b64_excerpts.md (ART-P09-0036, "
    "EV-P09-006) with the presnap zero-production-drift reconciliation. (3) Zero production face "
    "(reconstruction/ and go.mod/go.sum untouched); the issue_tracker table zero-touch (13 OPEN ids)"
    "; FP/MM/FM zero rows (functions_completed=0). (4) REG 4262->4264 (+ART-P09-0035 self +ART-"
    "P09-0036 excerpt); EVREG 793->794 (+EV-P09-006); VR +VAL-P09-0033/0034 + VAL-P06-002 v183 "
    "follow; BT/PT +P09-B64; SH S-20261219-003; snapshot 036 v182->v183 (4264 rows, bump-before-"
    "snapshot). (5) Terminal gate inside the envelope sequentially: common/script self-test -> "
    "--verify -> bare validator -> dual-tree gofmt -> 13 repository packages -race -> middleware "
    "whole-package -race x10 -> bare run -> full-module sweep no skip exactly 35 ok 0 FAIL (no p03 "
    "re-run: dependency plane untouched).")

SH_ROW_GOAL = "P09-B64 17 行计数列登记更正轮（MOD-011）"
SH_ROW_WORK = ("p09_b11_register.py 生产（ART-P09-0035 自注册，ART-P09-0036 摘录件+EV-P09-006 入册，"
    "快照 v183@4264 行 0 drift，锚点 {T}，零生产面：reconstruction/、go.mod/go.sum 零触碰）；MT 17 行 "
    "reconstructed_function_count 勘误（B41/B42/B53 系统性登记漂移更正，目标值=FP R06 现算对账）；"
    "终门在信封内顺序跑全绿")
SH_ROW_ARTS = ("ART-P09-0035（本脚本 REGISTRATION_SCRIPT）；ART-P09-0036（摘录件 EVIDENCE）；"
    "EV-P09-006（evidence_registry）")
SH_ROW_NOTES = ("业主改向裁决：落码前提经盘面实查不成立（B41 已交付外审 PASS），改向登记更正轮 17 行一并"
    "更正；原 W3 误派作废；13 仓库层包 -race 全覆盖入终门；IT 全表零触碰")
BT_NAME = ("P09 第十一轮（17 行计数列登记更正轮）：module_tasks reconstructed_function_count 勘误"
    "（MOD-010/013/016/017/018/019/020/021/023/024/025/026/027/030/031/035/039）")
BT_STRATEGY = ("登记更正轮：MT 17 行计数列逐行 0→FP R06 实数（13 仓库层+4 非仓库层同型行，一轮清掉系统性"
    "漂移）；目标值=脚本事务内现算对账+磁盘实现面核验；轮前独立复跑批 p09b12_cargo_* 落盘入摘录件；"
    "零生产面+IT 全表零触碰")
BT_INPUTS = ("业主改向裁决（2026-12-19）；module_tasks.csv 现行 17 行；function_progress/function_master "
    "实查；p09b12_cargo_* 复跑批+p09b12_presnap")
BT_OUTPUTS = ("validation/run_logs/p09_b64_excerpts.md(ART-P09-0036);EV-P09-006;ART-P09-0035;"
    "MT 17 行勘误;快照 036 v183(4264 行);VR VAL-P09-0033/0034;BT/PT/SH/CK/MF 同步")
BT_CRITERIA = ("17 行逐行 related/analyzed 前置钉扎+目标值现算对账+仅计数列与注记两处耦合变更；"
    "REG 4262→4264；EVREG 793→794；快照 v183 4264 行 PASS 0 drift；终门 13 仓库层包 -race+middleware "
    "十轮+sweep 35/35 信封内全绿；收口后 --verify+裸验证器+ONE-SHOT 拒绝")
BT_NOTE = ("；P09-B64 第十一轮（S-20261219-003）：开批+收口同轮（B22..B63 先例链）——业主改向裁决落档："
    "初版落码前提经盘面实查不成立（B41 已全量交付外审 PASS），改向 17 行计数列登记更正；原「W3 重建误派」"
    "作废、与 B64 无关联；快照 036 v182→v183")
PT_B64_DESC = ("①MT 17 行 reconstructed_function_count 逐行勘误（目标值=FP 本包 PROJECT_BUSINESS R06 "
    "实数现算对账；逐行注记披露漂移根因；状态列/integrated 列零触碰）。②摘录件 p09_b64_excerpts.md "
    "事务内确定性生成（cargo 复跑批逐文件 sha256+字节长前置钉扎；整文件字节引用；fence 守卫）。"
    "③EV-P09-006 入册（793→794）+REG +ART-P09-0035/0036+快照 v183。④VR +VAL-P09-0033/0034+"
    "VAL-P06-002 v183 跟随。⑤零生产面+IT 全表零触碰；终门信封内顺序跑（含 13 仓库层包 -race 全覆盖）")
PT_B64_CRITERIA = ("17 行逐行更正+目标值现算对账通过；EVREG 793→794；REG 4262→4264；快照 v183 4264 行 "
    "PASS 0 drift；终门 13 仓库层包 -race 0 FAIL+middleware -race 十轮+sweep 35/35 ok 信封内全绿")
PT_B64_NOTE = ("；P09-B64 第十一轮（S-20261219-003）：开批收口同轮；业主改向裁决（落码前提不成立→登记"
    "更正轮）；IT 全表零触碰")

EV_CLAIM = ("P09-B64（S-20261219-003）轮前独立复跑批落盘（零生产面登记更正轮的终门决定性证据）——13 仓库"
    "层包 -race 全覆盖（13/13 rc=0 0 FAIL 0 DATA RACE）+middleware 整包 -race -count=1 十轮（10 ok "
    "0 race 0 FAIL）+middleware 裸跑 1 ok+app 全模块 sweep 无 skip 恰 35 ok 0 FAIL+双树 gofmt 0 行；"
    "全部于本轮预字节面独立重证（p09b12_presnap 前置对账=零生产漂移），信封内终门另以 rc=0+OK 断言顺序"
    "复跑")
EV_LOC = ("p09b12_cargo_gofmt.log;p09b12_cargo_repo13.log;p09b12_cargo_race.log;p09b12_cargo_bare.log;"
    "p09b12_cargo_sweep.log;p09b12_presnap/target_files.sha")
EV_NOTES = ("源日志在仓库外 /home/bas/tpg-harness；摘录件逐段带 source+sha256+字节对账锚；摘录件由 "
    "p09_b11_register.py 事务内确定性生成（源 sha256 前置钉扎），预演与生产渲染字节一致；信封内终门"
    "（含 13 仓库层包 -race）为 capture_output 捕获 rc 断言、成功即丢弃（b62/b63 同口径），在盘决定性"
    "证据=本复跑批逐轮落盘")
EXCERPT_DESC = ("P09-B64 轮前独立复跑批摘录（EV-P09-006）：13 仓库层包 -race 全覆盖+middleware 整包 "
    "-race 十轮+裸跑+app 全模块 sweep 恰 35 ok 0 FAIL+双树 gofmt 0 行（6 段 6 文件，sha256 逐文件钉扎"
    "；presnap 零生产漂移对证段）；由 p09_b11_register.py 事务内确定性生成")
GEN_NOTE = ("由 P09-B64 登记轮 p09_b11_register.py（S-20261219-003）在登记事务内确定性生成；"
    "源日志仍在仓库外，sha256 为其身份锚；预演副本与真仓生产对本件的渲染字节一致")

B64_INTRO = (
    "- 背景：P09-B64=业主改向裁决的 17 行计数列登记更正轮（初版落码任务前提经盘面实查不成立：13 仓库层"
    "模块已于 P07-B41 全量交付并通过外审；缺陷仅在 module_tasks.csv 计数列 0=系统性登记漂移）。",
    "- 本件=本轮轮前独立复跑批（p09b12_cargo_*）的决定性摘录：终门全部声称（13 仓库层包 -race 全覆盖+"
    "middleware 整包 -race 十轮+裸跑+全模块 sweep+双树 gofmt）于本轮预字节面逐轮落盘；信封内终门为 "
    "capture_output rc 断言（成功即丢弃，b62/b63 同口径），在盘决定性证据=本批逐轮原始输出。",
    "- 摘录规则：整文件逐字节原文引用、无增删改写；每段给出源路径+sha256+字节数对账锚。",
    "- 轮次：P09-B64（S-20261219-003；登记脚本 p09_b11_register.py ART-P09-0035）。",
    "- " + GEN_NOTE,
)

B64_ENTRIES = (
    ("E1", "双树 gofmt（cargo）",
     "go-lego/app 双树 gofmt -l 输出 0 行+双 rc=0——终门 gofmt 声称的在盘证据",
     (("p09b12_cargo_gofmt.log", "p09b12_cargo_gofmt.log"),), ""),
    ("E2", "13 仓库层包 -race 全覆盖（cargo）",
     "13 包逐包 -race -count=1：13/13 rc=0、0 FAIL、0 DATA RACE——本轮新增终门段（13 仓库层包全覆盖）"
     "的在盘证据",
     (("p09b12_cargo_repo13.log", "p09b12_cargo_repo13.log"),),
     "GOTOOLCHAIN=go1.21.5 注入+QIHOO_IDC=prod 进程级"),
    ("E3", "middleware 整包 -race 十轮（cargo）",
     "10 轮逐轮落盘 10 ok 0 race 0 FAIL——middleware 终门声称的独立重证",
     (("p09b12_cargo_race.log", "p09b12_cargo_race.log"),), ""),
    ("E4", "middleware 裸跑（cargo）",
     "裸跑 1 ok rc=0",
     (("p09b12_cargo_bare.log", "p09b12_cargo_bare.log"),), ""),
    ("E5", "app 全模块 sweep（cargo）",
     "无 skip 恰 35 ok 0 FAIL——全模块 sweep 终门声称的独立重证",
     (("p09b12_cargo_sweep.log", "p09b12_cargo_sweep.log"),), ""),
    ("E6", "零生产漂移对证（presnap）",
     "本轮 zero-touch 面（生产树+登记面+IT/EVREG/FP/MM/FM/dep 平面+历史脚本+既有摘录件）逐文件 sha256 "
     "清单——cargo 复跑批与本轮终字节面的零生产漂移对证锚（run_production 前置逐文件对账）",
     (("p09b12_presnap/target_files.sha", "p09b12_presnap/target_files.sha"),),
     "GOTOOLCHAIN=go1.21.5 注入+QIHOO_IDC=prod 进程级"),
)


def _face_ok(r, rel, want_v, bb):
    return (r is not None and r[6] == rel and r[10] == want_v
            and r[9] == hashlib.sha256(bb).hexdigest()
            and r[8] == str(len(bb)))


B62_ZT_FACES = b10.B62_ZT_FACES
B63_ZT_FACES = (
    ("ART-P09-0033", "automation/scripts/p09_b10_register.py", "1"),
    ("ART-P09-0034", "validation/run_logs/p09_b62_excerpts.md", "1"),
)

ZERO_TOUCH_FACES = b10.ZERO_TOUCH_FACES
B60_ZT_FACES = b10.B60_ZT_FACES
B61_ZT_FACES = b10.B61_ZT_FACES


def _repo13_pkg_rel(m):
    return f"reconstruction/app/internal/web/repository/api_repo/{m}"


def deliverable_findings():
    """Round-specific deliverable invariants over the CURRENT disk bytes."""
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
    for m in REPO13_DIRS:
        d = f"{ROOT}/{_repo13_pkg_rel(m)}"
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


# --------------------------- excerpt rendering ---------------------------------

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
    gfmt = _lines("p09b12_cargo_gofmt.log")
    g_rc = [l for l in gfmt if l == "rc=0"]
    g_go = [l for l in gfmt if l.endswith(".go")]
    if (len(g_rc), len(g_go)) != (2, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo gofmt log shape wrong "
                 f"(rc0={len(g_rc)} go-lines={len(g_go)}, want 2/0)")
    r13 = _lines("p09b12_cargo_repo13.log")
    m13 = [l for l in r13 if l.startswith("=== cargo repo13")]
    o13 = [l for l in r13 if l.startswith("ok ")]
    rc13 = [l for l in r13 if l == "rc=0"]
    bad13 = [l for l in r13 if "FAIL" in l or "DATA RACE" in l]
    if (len(m13), len(o13), len(rc13), len(bad13)) != (13, 13, 13, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo repo13 log shape wrong "
                 f"(pkgs={len(m13)} ok={len(o13)} rc0={len(rc13)} bad={len(bad13)}, "
                 f"want 13/13/13/0)")
    race = _lines("p09b12_cargo_race.log")
    oks = [l for l in race if l.startswith("ok ")]
    rcs = [l for l in race if l == "rc=0"]
    marks = [l for l in race if l.startswith("=== cargo -race round")]
    bad = [l for l in race if "FAIL" in l or "DATA RACE" in l]
    if (len(oks), len(rcs), len(marks), len(bad)) != (10, 10, 10, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo race log shape wrong "
                 f"(ok={len(oks)} rc0={len(rcs)} rounds={len(marks)} bad={len(bad)}, "
                 f"want 10/10/10/0)")
    bare = _lines("p09b12_cargo_bare.log")
    b_ok = [l for l in bare if l.startswith("ok ")]
    b_rc = [l for l in bare if l == "rc=0"]
    b_bad = [l for l in bare if "FAIL" in l]
    if (len(b_ok), len(b_rc), len(b_bad)) != (1, 1, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo bare log shape wrong "
                 f"(ok={len(b_ok)} rc0={len(b_rc)} bad={len(b_bad)}, want 1/1/0)")
    sweep = _lines("p09b12_cargo_sweep.log")
    s_ok = [l for l in sweep if l.startswith("ok ")]
    s_rc = [l for l in sweep if l == "rc=0"]
    s_bad = [l for l in sweep if "FAIL" in l]
    if (len(s_ok), len(s_rc), len(s_bad)) != (35, 1, 0):
        sys.exit(f"PRECONDITION REFUSAL: cargo sweep log shape wrong "
                 f"(ok={len(s_ok)} rc0={len(s_rc)} bad={len(s_bad)}, want 35/1/0)")


# --------------------------- MT builders ---------------------------------------

def mt_note(want):
    return ("；【S-20261219-003 计数列勘误】reconstructed_function_count 0→" + str(want) +
            "——P07-B41/B42/B53 交付轮只更新了状态列与注记、漏更计数列（系统性登记漂移），本轮按 "
            "function_progress 本包 PROJECT_BUSINESS R06 实数与磁盘实现对账逐行更正（P09-B64 登记"
            "更正轮；状态列与 integrated 列零触碰）")


def build_mt(mt_rows):
    out = [r[:] for r in mt_rows]
    for mid, _kind, _pat, want in MT_WORK:
        i = common.find_row(out, 0, mid, f"mt-{mid}")
        r = out[i]
        if r[4] != str(want) or r[5] != str(want):
            sys.exit(f"PRE-WRITE REFUSAL: mt-{mid}: related/analyzed "
                     f"{r[4]!r}/{r[5]!r} != {want!r} (pre-state drifted)")
        if r[6] != "0" or r[7] != "0":
            sys.exit(f"PRE-WRITE REFUSAL: mt-{mid}: recon/integrated "
                     f"{r[6]!r}/{r[7]!r} not at the 0 pre-state")
        if r[9] != "COMPLETED":
            sys.exit(f"PRE-WRITE REFUSAL: mt-{mid}: status drifted")
        note = mt_note(want)
        if note in (r[13] or ""):
            sys.exit(f"PRE-WRITE REFUSAL: mt-{mid}: correction note already present")
        r[6] = str(want)
        r[13] = (r[13] or "") + note
    return out


def _mt_changed_ok(pre_rows, post_rows, fail):
    """Row-level coupling assert: non-target rows byte-identical; target rows
    change exactly col6 (to the target) and col13 (append the note)."""
    if len(post_rows) != len(pre_rows) or len(post_rows) - 1 != MT_ROWS \
            or post_rows[0] != pre_rows[0]:
        fail.append("module_tasks: header/row-count drifted")
        return
    tgt = {mid for mid, _k, _p, _w in MT_WORK}
    want_by_id = {mid: w for mid, _k, _p, w in MT_WORK}
    for j in range(1, len(post_rows)):
        a, b = pre_rows[j], post_rows[j]
        mid = a[0]
        if mid not in tgt:
            if a != b:
                fail.append(f"module_tasks: non-target row modified: {mid}")
            continue
        note = mt_note(want_by_id[mid])
        if a[:6] != b[:6] or b[6] != str(want_by_id[mid]) \
                or a[7:13] != b[7:13] or not (b[13] or "").endswith(note):
            fail.append(f"module_tasks: target row moved beyond the coupling: {mid}")


# --------------------------- builders -----------------------------------------

def build_registry(ar0, T, blob_base=None):
    """Appends the excerpt row (ART-P09-0036) then the self-row (ART-P09-0035).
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
        related="ART-P07-0048;ART-P09-0033"), "append-self")
    return rows


def build_evreg(ev_rows, T):
    row = [EV_ID, "", "", "RUN_LOG_EXCERPT", "E3", HARNESS_DIR, EV_LOC,
           EXCERPT[1], EV_CLAIM, "A", "VERIFIED", T, EV_NOTES]
    return common.append_row(ev_rows, row, "EV-P09-005", "append-ev")


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i = common.find_row(out, 0, "VAL-P06-002", "vr-follow")
    if out[i][14] != T:
        if out[i][14] != PREV_ANCHOR:
            sys.exit(f"PRE-WRITE REFUSAL: VAL-P06-002 executed_at drifted")
        out[i][14] = T
    if SNAP183_FOLLOW in (out[i][15] or ""):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v183 marker already present")
    if not (out[i][15] or "").endswith(b10.SNAP182_FOLLOW):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 note tail drifted (want v182 follow)")
    out[i][15] = out[i][15] + SNAP183_FOLLOW
    for d in (VR_VAL_0033, VR_VAL_0034):
        row = [d["vid"], d["vtype"], d["scope_type"], d["scope_id"], d["tname"],
               d["tenv"], BINARY_ID, "-", d["expect"], d["actual"], "PASS", "-",
               d["ev"], d["art"], T, d["notes"]]
        out = common.append_row(out, row, None, f"append-{d['vid']}")
    return out


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-19", SH_ROW_GOAL, "P09", BATCH, "-", SH_ROW_WORK.replace("{T}", T),
           SH_ROW_ARTS, "0", "0", "0", "tracking/session/session_checkpoint.json",
           CK_B64_NEXT_PLAN, SH_ROW_NOTES]
    return common.append_row(sh_rows, row, PREV_SESSION, "append-sh")


def build_pt(pt_rows, T):
    row = [BATCH, "P09", BT_NAME, PT_B64_DESC, "P09-B63", "P1_HIGH", "COMPLETED",
           "AI", BATCH, BT_INPUTS, BT_OUTPUTS, PT_B64_CRITERIA, T, T, PT_B64_NOTE]
    return common.append_row(pt_rows, row, "P09-B63", "append-pt")


def build_bt(bt_rows):
    row = [BATCH, "MOD-011", BT_NAME, BT_STRATEGY, "", "0", "P1_HIGH", "P09-B63",
           "2", "2", "COMPLETED", SESSION, BT_INPUTS, BT_OUTPUTS, BT_CRITERIA,
           BT_NOTE]
    return common.append_row(bt_rows, row, "P09-B63", "append-bt")


def build_ck(c, T):
    new_c = common.checkpoint_update(
        c,
        {"current_phase": MF_STATUS, "current_batch_id": BATCH,
         "last_session_id": SESSION, "last_completed_task_id": BATCH,
         "last_checkpoint_time": T, "next_session_plan": CK_B64_NEXT_PLAN},
        want={"current_phase": MF_STATUS, "current_batch_id": "P09-B63",
              "current_module_id": "MOD-011", "last_completed_task_id": "P09-B63",
              "last_checkpoint_time": PREV_ANCHOR, "last_session_id": PREV_SESSION},
        notes_append=CK_B64_NOTE, notes_spent_marker=CK_B64_PREFIX,
        notes_guard_prefix=CK_B63_PREFIX, tag="ck-b64")
    if new_c["open_issue_ids"] != EXPECTED_OPEN:
        sys.exit("FATAL: checkpoint open_issue_ids post-state drifted (want the unchanged 13-id list)")
    if CK_B63_PREFIX not in new_c["notes"] or CK_B62_PREFIX not in new_c["notes"] \
            or CK_B61_PREFIX not in new_c["notes"]:
        sys.exit("FATAL: checkpoint 2-hop history broken in the built notes")
    return new_c


def build_mf(m, T):
    return common.manifest_update(
        m, MF_B64_NOTE, MF_B64_PREFIX, MF_B63_PREFIX,
        status_expect=MF_STATUS, binary_id_expect=BINARY_ID, tag="mf-b64")


def bump_snap_row(r36, snap_path, T):
    if r36[10] != "182" or (r36[13] or "").endswith(SNAP183_DESC) \
            or r36[11] != PREV_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: {SNAP_ROW} not at the v182 pre-state")
    r = r36[:]
    r[8] = str(os.path.getsize(snap_path))
    r[9] = hashlib.sha256(open(snap_path, "rb").read()).hexdigest()
    r[10] = "183"
    r[11] = T
    r[12] = SESSION
    r[13] = r[13] + SNAP183_DESC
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
                 f"P09-B64 anchor {ANCHOR}")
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
    if byid.get(SNAP_ROW) is not None and byid[SNAP_ROW][10] == "183":
        hits.append("artifact_registry: ART-P06-036 already at v183")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_B64_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: the P09-B64 paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_B64_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: the P09-B64 paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-20:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    if any(r and r[0] in ("VAL-P09-0033", "VAL-P09-0034") for r in _vr0[1:]):
        hits.append("validation_results: VAL-P09-0033/0034 row already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP183_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v183 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0 = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0, 16, "batch_tasks(guard)")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        hits.append("batch_tasks: P09-B64 row already present")
    _pt0 = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0, 15, "project_tasks(guard)")
    if any(r and r[0] == BATCH for r in _pt0[1:]):
        hits.append("project_tasks: P09-B64 row already present")
    if os.path.exists(f"{ROOT}/{EXCERPT_DIR}/{EXCERPT[0]}"):
        hits.append(f"excerpt file already present: {EXCERPT_DIR}/{EXCERPT[0]}")
    _ev0 = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(_ev0, 13, "evidence_registry(guard)")
    if any(r and r[0] == EV_ID for r in _ev0[1:]):
        hits.append("evidence_registry: EV-P09-006 row already present")
    _mtg = common.read_csv(f"{ROOT}/{MT}")
    for r in _mtg[1:]:
        if r and r[0] in {m for m, _k, _p, _w in MT_WORK} \
                and (r[6] != "0" or ("计数列勘误】" in (r[13] or ""))):
            hits.append(f"module_tasks: {r[0]} already corrected")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != MF_STATUS \
            or _ck0.get("current_phase") != MF_STATUS \
            or _ck0.get("current_batch_id") != "P09-B63" \
            or _ck0.get("current_module_id") != "MOD-011" \
            or _ck0.get("last_completed_task_id") != "P09-B63" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-B63 state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the B63 base")
    if _ck0.get("next_session_plan") != b10.CK_B63_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    _ckn = _ck0.get("notes", "")
    if CK_B64_PREFIX in _ckn or CK_B63_PREFIX not in _ckn \
            or CK_B62_PREFIX not in _ckn or CK_B61_PREFIX not in _ckn:
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted (2-hop chain)")
    if _ck0.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit("PRECONDITION REFUSAL: checkpoint open_issue_ids drifted "
                 "(want the unchanged 13-id list)")
    if _mf0.get("status") != MF_STATUS or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    _mfn = _mf0.get("notes", "")
    if MF_B64_PREFIX in _mfn or MF_B63_PREFIX not in _mfn \
            or MF_B62_PREFIX not in _mfn or MF_B61_PREFIX not in _mfn \
            or MF_B60_PREFIX not in _mfn:
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted (2-hop chain)")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={(ar0[-1][0] if ar0 and ar0[-1] else None)!r})")
    for aid, rel, want_v in (ZERO_TOUCH_FACES + B60_ZT_FACES + B61_ZT_FACES
                             + B62_ZT_FACES + B63_ZT_FACES):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if not _face_ok(r, rel, want_v, bb):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    if len(_vr0) - 1 != VR_ROWS_PRE or not _vr0 or not _vr0[-1] \
            or _vr0[-1][0] != "VAL-P09-0032":
        sys.exit("PRECONDITION REFUSAL: validation_results rows/tail drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(b10.SNAP182_FOLLOW) \
            or b9.SNAP181_FOLLOW not in _v2m[0][15]:
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v182 tail state")
    r036 = byid.get(SNAP_ROW)
    if r036 is None or r036[10] != "182" \
            or not (r036[13] or "").endswith(b10.SNAP182_DESC):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v182 pin")
    snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if snap0.get("rows_total") != SNAP_ROWS_PRE or snap0.get("result") != "PASS" \
            or snap0.get("executed_at") != r036[11] or r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_ev0) - 1 != EVREG_ROWS_PRE or not _ev0 or not _ev0[-1] \
            or _ev0[-1][0] != "EV-P09-005":
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: session_history rows/tail drifted")
    if len(_bt0) - 1 != BT_ROWS_PRE or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != "P09-B63" or _bt0[-1][10] != "COMPLETED":
        sys.exit("PRECONDITION REFUSAL: batch_tasks tail drifted")
    _pt_rows = len(_pt0) - 1
    if _pt_rows != PT_ROWS_PRE or not _pt0 or not _pt0[-1] \
            or _pt0[-1][0] != "P09-B63":
        sys.exit("PRECONDITION REFUSAL: project_tasks drifted")
    _it0 = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(_it0, 17, "issue_tracker(pre)")
    if len(_it0) - 1 != IT_ROWS or not _it0 or not _it0[-1] \
            or _it0[-1][0] != "ISSUE-P09-001" or _it0[-1][8] != "CLOSED":
        sys.exit("PRECONDITION REFUSAL: issue_tracker tail drifted")
    _ifail = []
    b10._it_face_b63(_it0, _ifail)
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
    common.assert_cols(_mt0, 14, "module_tasks(pre)")
    _mm0 = common.read_csv(f"{ROOT}/{MM}")
    if len(_mt0) - 1 != MT_ROWS or any(x[9] != "COMPLETED" for x in _mt0[1:]) \
            or len(_mm0) - 1 != MM_ROWS or any(x[11] != "COMPLETED" for x in _mm0[1:]):
        sys.exit("PRECONDITION REFUSAL: MT/MM not at the all-COMPLETED state")
    _mtfail = []
    _want_by_id = {mid: w for mid, _k, _p, w in MT_WORK}
    for r in _mt0[1:]:
        mid = r[0]
        if mid in _want_by_id:
            w = _want_by_id[mid]
            if r[4] != str(w) or r[5] != str(w) or r[6] != "0" or r[7] != "0" \
                    or r[9] != "COMPLETED" or "计数列勘误】" in (r[13] or ""):
                _mtfail.append(mid)
    if _mtfail:
        sys.exit("PRECONDITION REFUSAL: module_tasks 17-row pre-state drifted: "
                 + ",".join(_mtfail))
    _fm0 = common.read_csv(f"{ROOT}/{FM}")
    common.assert_cols(_fm0, 24, "function_master(pre)")
    _fpst = {x[0]: x[2] for x in _fp0[1:] if x}
    _biz = [r[0] for r in _fm0[1:] if r and r[9] == "PROJECT_BUSINESS"]
    if len(_biz) != FM_BUSINESS_TOTAL \
            or any(_fpst.get(f) != "R06_IMPLEMENTED" for f in _biz):
        sys.exit("PRECONDITION REFUSAL: the business denominator is not all-R06 at 700")
    for mid, kind, pat, want in MT_WORK:
        tot, r06 = fp_business_r06(kind, pat)
        if tot != want or r06 != want:
            sys.exit(f"PRECONDITION REFUSAL: {mid} target cross-check failed "
                     f"(live FM/FP business={tot} r06={r06}, want {want})")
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
                 "— the disk plane must equal the B63 terminal byte-for-byte")
    for tree in (GOLEGO, APP):
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/{tree}"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean on {tree}: "
                     f"{r.stdout.strip()[:200]}")

    # ---- dry-run builders on the pre-state ----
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
        CK_B64_NOTE, MF_B64_NOTE, SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES, SH_ROW_ARTS, CK_B64_NEXT_PLAN, SNAP183_FOLLOW, SNAP183_DESC,
        SELF_DESC, BT_NAME, BT_STRATEGY, BT_INPUTS, BT_OUTPUTS, BT_CRITERIA,
        BT_NOTE, PT_B64_DESC, PT_B64_CRITERIA, PT_B64_NOTE, EV_CLAIM, EV_LOC,
        EXCERPT_DESC, GEN_NOTE, EV_NOTES,
        VR_VAL_0033["tname"], VR_VAL_0033["tenv"], VR_VAL_0033["expect"],
        VR_VAL_0033["actual"], VR_VAL_0033["notes"],
        VR_VAL_0034["tname"], VR_VAL_0034["tenv"], VR_VAL_0034["expect"],
        VR_VAL_0034["actual"], VR_VAL_0034["notes"],
        mt_note(49),
        *(B64_INTRO),
        *(x[1] + x[2] + x[4] for x in B64_ENTRIES))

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
             SCRIPT_REL]
    plane += [rel for _, rel, _ in ZERO_TOUCH_FACES + B60_ZT_FACES + B61_ZT_FACES
              + B62_ZT_FACES + B63_ZT_FACES]
    plane = sorted(set(f"{ROOT}/{x}" for x in plane))
    states = common.save_states(plane)
    created = []
    try:
        # ---- (a) the excerpt file ----
        os.makedirs(f"{ROOT}/{EXCERPT_DIR}", exist_ok=True)
        ex_p = f"{ROOT}/{EXCERPT_DIR}/{EXCERPT[0]}"
        ex_text = render_excerpts(HARNESS_DIR,
                                  "P09-B64 轮前独立复跑批摘录（EV-P09-006；ART-P09-0036）",
                                  B64_INTRO, B64_ENTRIES)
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
        # ---- (c) MT ----
        new_mt = build_mt(_mt0)
        common.atomic_write(f"{ROOT}/{MT}", common.rows_to_bytes(new_mt))
        common.assert_cols(common.read_csv(f"{ROOT}/{MT}"), 14, "module_tasks(final)")
        # ---- (d) tracking planes ----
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
        # ---- (e) registry ----
        new_ar = build_registry(ar0, T)
        if len(new_ar) - 1 != FINAL_ROWS:
            sys.exit(f"FATAL: final registry rows {len(new_ar) - 1} != {FINAL_ROWS}")
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")
        # ---- (f) snapshot regeneration + the 036 bump (bump BEFORE snapshot) ----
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
        for aid, rel, _ in ZERO_TOUCH_FACES + B60_ZT_FACES + B61_ZT_FACES \
                + B62_ZT_FACES + B63_ZT_FACES:
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}"):
                sys.exit(f"FATAL: the zero-touch face {aid} drifted")
        # ---- zero-touch integrity ----
        common.assert_zero_touch(states, [f"{ROOT}/{x}" for x in
            ("AGENTS.md", IT, FP, MM, FM, DEPCSV, P03REP, P03VAL,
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
             "automation/scripts/p09_b10_register.py")]
            + [f"{ROOT}/{rel}" for _, rel, _ in ZERO_TOUCH_FACES + B60_ZT_FACES
               + B61_ZT_FACES + B62_ZT_FACES + B63_ZT_FACES])
        for rel in (VR, SH, CK, MF, BT, PT, REG, SNAP, MT):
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
        if open(f"{ROOT}/{IT}", "rb").read() != states[f"{ROOT}/{IT}"]:
            sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker modified "
                     "(this round is IT-zero-touch)")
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
                        or _b2[15] != _a[15] + SNAP183_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v183 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        if _vr_now[-2][0] != "VAL-P09-0033" or _vr_now[-2][10] != "PASS" \
                or _vr_now[-2][14] != T \
                or _vr_now[-1][0] != "VAL-P09-0034" or _vr_now[-1][10] != "PASS" \
                or _vr_now[-1][14] != T:
            sys.exit("FATAL: ZERO-TOUCH violated: the VAL-P09-0033/0034 append rows moved")
        if open(f"{ROOT}/{CK}", "rb").read() != common.dump_json_nl(new_ck):
            sys.exit("FATAL: ZERO-TOUCH violated: checkpoint moved beyond the built state")
        if open(f"{ROOT}/{MF}", "rb").read() != common.dump_json_nl(new_mf):
            sys.exit("FATAL: ZERO-TOUCH violated: manifest moved beyond the built state")
        _ck_f = json.load(open(f"{ROOT}/{CK}", encoding="utf-8"))
        _it_now = common.read_csv(f"{ROOT}/{IT}")
        _it_open_now = [x[0] for x in _it_now[1:] if x[8] == "OPEN"]
        if sorted(_ck_f["open_issue_ids"]) != sorted(_it_open_now) \
                or len(_it_open_now) != 13:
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
                (os.path.abspath(__file__), ("--verify",), "P09B11 VERIFY PASS")):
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
                         f"rc={t.returncode}, VR row VAL-P09-0033); rolling back "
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
                         f"VAL-P09-0033); rolling back all files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1",
                            "./internal/router/middleware/"],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        if t.returncode != 0 or "FAIL" in _tout or "ok  " not in t.stdout:
            sys.exit(f"FATAL: terminal gate failed (middleware bare run "
                     f"rc={t.returncode}, VR row VAL-P09-0033); rolling back all "
                     f"files\n{_tout[-1200:]}")
        t = subprocess.run(["go", "test", "-count=1", "-p", "1", "./..."],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/{APP}", timeout=3600,
                           env=_go_env("prod"))
        _tout = t.stdout + t.stderr
        _ok_n = len([ln for ln in _tout.splitlines() if ln.startswith("ok ")])
        if t.returncode != 0 or "FAIL" in _tout or _ok_n != 35:
            sys.exit(f"FATAL: terminal gate failed (app sweep rc={t.returncode}, "
                     f"ok={_ok_n} want 35, VR row VAL-P09-0033); rolling back all "
                     f"files\n{_tout[-1200:]}")
    except BaseException:
        common.rollback(states)
        raise
    finally:
        os.chdir(os.path.abspath(os.path.dirname(__file__)))

    print("OK P09-B64 written with anchor " + T)
    print("  the P09 eleventh round (17-row count-column registration "
          "correction, the owner-adjudicated direction change): MT 17 rows "
          "reconstructed_function_count 0->real count (13 repository-layer + "
          "4 non-repository same-class rows; targets cross-checked at run time "
          "against live FM/FP PROJECT_BUSINESS R06 counts + the disk "
          "implementation audit); the excerpt validation/run_logs/p09_b64_"
          "excerpts.md (ART-P09-0036, EV-P09-006) generated in-transaction from "
          "the 6 sha-pinned pre-round rerun-batch sources (13 repo packages "
          "-race full coverage + middleware -race x10 + bare + sweep 35 ok + "
          "dual-tree gofmt + the presnap zero-drift reconciliation); zero "
          "production face; the issue_tracker table zero-touch (13 OPEN ids); "
          "ART-P09-0035 (this script) + ART-P09-0036 registered (REG "
          "4262->4264); VR +VAL-P09-0033/0034 + VAL-P06-002 v183 follow; BT/PT "
          "+P09-B64, SH S-20261219-003, snapshot 036 v183 (4264 rows PASS 0 "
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
        sys.exit(f"VERIFY FAIL: registry not at the P09-B64 terminal state "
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
                                 "P09-B64 轮前独立复跑批摘录（EV-P09-006；ART-P09-0036）",
                                 B64_INTRO, B64_ENTRIES):
        sys.exit("VERIFY FAIL: the excerpt file does not equal its deterministic "
                 "render from the pinned sources")
    for aid, rel, want_v in (ZERO_TOUCH_FACES + B60_ZT_FACES + B61_ZT_FACES
                             + B62_ZT_FACES + B63_ZT_FACES):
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
    if r36 is None or r36[10] != "183" or not (r36[13] or "").endswith(SNAP183_DESC) \
            or r36[11] != ANCHOR:
        sys.exit("VERIFY FAIL: 036 not at v183")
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
            or ck.get("next_session_plan") != CK_B64_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint phase/batch/module pointers drifted")
    if ck.get("open_issue_ids") != EXPECTED_OPEN:
        sys.exit(f"VERIFY FAIL: open_issue_ids not at the unchanged 13-id state "
                 f"({ck.get('open_issue_ids')})")
    if CK_B64_PREFIX not in ck.get("notes", "") \
            or CK_B63_PREFIX not in ck.get("notes", "") \
            or CK_B62_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    s64 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s64) != 1 or s64[0][4] != BATCH or s64[0][3] != "P09" \
            or s64[0][8] != "0" or s64[0][10] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS or mf.get("binary_id") != BINARY_ID \
            or MF_B64_PREFIX not in mf.get("notes", "") \
            or MF_B63_PREFIX not in mf.get("notes", "") \
            or MF_B62_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/P09-B64 paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    if len(vr) - 1 != VR_ROWS_FINAL or not vr or not vr[-1] \
            or vr[-1][0] != "VAL-P09-0034":
        sys.exit("VERIFY FAIL: validation_results rows/tail drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP183_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v183 follow state")
    for m in (b9.SNAP172_FOLLOW, b9.SNAP173_FOLLOW, b9.SNAP174_FOLLOW,
              b9.SNAP175_FOLLOW, b9.SNAP176_FOLLOW, b9.SNAP177_FOLLOW,
              b9.SNAP178_FOLLOW, b9.SNAP179_FOLLOW, b9.SNAP180_FOLLOW,
              b9.SNAP181_FOLLOW, b10.SNAP182_FOLLOW):
        if m not in _v2[0][15]:
            sys.exit("VERIFY FAIL: VAL-P06-002 snapshot-follow chain broken")
    r33 = [x for x in vr[1:] if x and x[0] == "VAL-P09-0033"]
    r34 = [x for x in vr[1:] if x and x[0] == "VAL-P09-0034"]
    if len(r33) != 1 or r33[0][10] != "PASS" or r33[0][14] != ANCHOR \
            or r33[0][3] != SELF_ART or r33[0][12] != EV_ID:
        sys.exit("VERIFY FAIL: the VAL-P09-0033 row missing/not-PASS/drifted")
    if len(r34) != 1 or r34[0][10] != "PASS" or r34[0][14] != ANCHOR \
            or r34[0][3] != SELF_ART:
        sys.exit("VERIFY FAIL: the VAL-P09-0034 row missing/not-PASS/drifted")
    ev = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_FINAL or not ev or not ev[-1] \
            or ev[-1][0] != EV_ID or ev[-1][3] != "RUN_LOG_EXCERPT" \
            or ev[-1][7] != EXCERPT_ART or ev[-1][11] != ANCHOR \
            or ev[-1][9] != "A" or ev[-1][10] != "VERIFIED":
        sys.exit("VERIFY FAIL: evidence_registry not at the 794-row EV-P09-006 state")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P09-001" or it[-1][8] != "CLOSED":
        sys.exit("VERIFY FAIL: issue_tracker tail not at the ISSUE-P09-001 CLOSED state")
    _ifail = []
    b10._it_face_b63(it, _ifail)
    if _ifail:
        sys.exit("VERIFY FAIL: issue_tracker drifted: " + "; ".join(_ifail))
    _it_open_now = [x[0] for x in it[1:] if x[8] == "OPEN"]
    if sorted(_it_open_now) != sorted(EXPECTED_OPEN):
        sys.exit(f"VERIFY FAIL: the IT OPEN set != the 13-id checkpoint list "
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
    _want_by_id = {mid: w for mid, _k, _p, w in MT_WORK}
    _pkg_by_id = {mid: (k, p) for mid, k, p, _w in MT_WORK}
    _bad = []
    for r in mt[1:]:
        mid = r[0]
        if mid in _want_by_id:
            w = _want_by_id[mid]
            note = mt_note(w)
            if r[6] != str(w) or not (r[13] or "").endswith(note) \
                    or r[9] != "COMPLETED":
                _bad.append(mid)
            tot, r06 = fp_business_r06(*_pkg_by_id[mid])
            if tot != w or r06 != w:
                _bad.append(mid + ":live-fp")
    if _bad:
        sys.exit("VERIFY FAIL: the 17-row corrected state drifted: " + ",".join(_bad))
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
    print("P09B11 VERIFY PASS: registry 4264 rows at the P09-B64 terminal state; "
          "ART-P09-0035 (this script) + ART-P09-0036 (the pre-round rerun-batch "
          "excerpts) reg==disk and the excerpt equals its deterministic render "
          "from the 6 pinned sources; EV-P09-006 at the 794-row registry state; "
          "MT 17 rows corrected to the live FM/FP cross-checked counts with the "
          "per-row drift-root-cause notes; VR VAL-P09-0033/0034 PASS + "
          "VAL-P06-002 v183 follow with the full v172..v183 chain; CK/MF "
          "pointers at P09-B64 with 2-hop history intact; open_issue_ids 13 == "
          "the IT OPEN set; the issue_tracker table byte-identical to the B63 "
          "terminal state; snapshot 036 v183 pins the on-disk PASS record "
          "(4264 rows 0 drift); BT/PT +P09-B64, SH S-20261219-003; "
          "FP/MM/FM/go.mod/go.sum/matrix json+md/dep csv v4/report v5/p03 "
          "validator zero-touch")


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
    # cargo_gate_checks over the real pinned rerun-batch logs
    cargo_gate_checks()
    # build_mt: happy + coupling + spent + drift refusals (synthetic)
    _h14 = ["h"] * 14
    _mt = [_h14]
    _want_by_id = {mid: w for mid, _k, _p, w in MT_WORK}
    _mkrow = lambda mid, w: [mid, "n", "d", "", str(w), str(w), "0", "0",
                             "P1_HIGH", "COMPLETED", "", "ap", "ac", "notes"]
    for mid in _want_by_id:
        _mt.append(_mkrow(mid, _want_by_id[mid]))
    for k in range(MT_ROWS - len(_want_by_id)):
        _mt.append([f"MOD-FILL{k:02d}"] + ["x"] * 13)
    _mt2 = build_mt(_mt)
    _f = []
    _mt_changed_ok(_mt, _mt2, _f)
    assert _f == [], _f
    assert _mt2[1][6] == str(list(_want_by_id.values())[0])
    try:
        _bad = [r[:] for r in _mt]
        _bad[1][6] = "9"
        build_mt(_bad)
        sys.exit("SELF-TEST FAIL: the spent MT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    try:
        _bad = [r[:] for r in _mt]
        _bad[1][4] = "99"
        build_mt(_bad)
        sys.exit("SELF-TEST FAIL: the drifted MT related accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = [r[:] for r in _mt2]
    _bad[1][7] = "5"
    _f = []
    _mt_changed_ok(_mt, _bad, _f)
    assert _f, "the uncoupled MT edit accepted"
    # build_vr: follow + two appends + spent refusal (synthetic)
    _vr = [["h"] * 16] + [["VAL-P06-002"] + ["x"] * 15]
    _vr[1][14] = PREV_ANCHOR
    _vr[1][15] = "chain" + b10.SNAP182_FOLLOW
    _vr2 = build_vr(_vr, _t)
    assert len(_vr2) - 1 == 3
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(SNAP183_FOLLOW)
    assert _vr2[2][0] == "VAL-P09-0033" and _vr2[2][10] == "PASS"
    assert _vr2[3][0] == "VAL-P09-0034" and _vr2[3][10] == "PASS"
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: the spent VAL-P06-002 follow accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # build_sh/bt/pt row-count arithmetic (synthetic)
    _sh = [["h"] * 14] + [[PREV_SESSION] + ["x"] * 13]
    assert len(build_sh(_sh, _t)) - 1 == 2
    _bt = [["h"] * 16] + [["P09-B63"] + ["x"] * 15]
    assert len(build_bt(_bt)) - 1 == 2
    _pt = [["h"] * 15] + [["P09-B63"] + ["x"] * 14]
    assert len(build_pt(_pt, _t)) - 1 == 2
    # build_evreg arithmetic (synthetic)
    _ev = [["h"] * 13] + [["EV-P09-005"] + ["x"] * 12]
    assert len(build_evreg(_ev, _t)) - 1 == 2
    # build_ck: unchanged 13-id set + guards (synthetic checkpoint)
    _ck = {"last_session_id": PREV_SESSION, "current_batch_id": "P09-B63",
           "current_phase": MF_STATUS, "current_module_id": "MOD-011",
           "last_completed_task_id": "P09-B63", "last_checkpoint_time": PREV_ANCHOR,
           "notes": "lead" + CK_B61_PREFIX + "mid" + CK_B62_PREFIX + "mid2" + CK_B63_PREFIX,
           "open_issue_ids": EXPECTED_OPEN,
           "next_session_plan": b10.CK_B63_NEXT_PLAN}
    _ck2 = build_ck(_ck, _t)
    assert _ck2["open_issue_ids"] == EXPECTED_OPEN \
        and _ck2["last_session_id"] == SESSION \
        and _ck2["notes"].endswith(CK_B64_NOTE) \
        and _ck2["next_session_plan"] == CK_B64_NEXT_PLAN
    # build_mf: status pin + guards (synthetic manifest)
    _mf = {"status": MF_STATUS, "binary_id": BINARY_ID,
           "notes": "lead" + MF_B60_PREFIX + "m1" + MF_B61_PREFIX + "m2"
                    + MF_B62_PREFIX + "m3" + MF_B63_PREFIX}
    _mf2 = build_mf(_mf, _t)
    assert _mf2["status"] == MF_STATUS and _mf2["notes"].endswith(MF_B64_NOTE)
    # bump_snap_row: happy + spent guards (synthetic row)
    import tempfile
    with tempfile.TemporaryDirectory() as td:
        _snap = os.path.join(td, "snap.json")
        open(_snap, "wb").write(b'{"rows_total": 4264, "result": "PASS"}')
        _r36 = ["ART-P06-036", "T", "B", "", "", "REG", SNAP, "JSON",
                "1650", "0" * 64, "182", PREV_ANCHOR, PREV_SESSION,
                "desc" + b10.SNAP182_DESC, "VERIFIED", ""]
        _r = bump_snap_row(_r36[:], _snap, _t)
        assert _r[10] == "183" and _r[11] == _t and _r[12] == SESSION \
            and _r[13].endswith(SNAP183_DESC)
        _r36_bad = _r36[:]; _r36_bad[10] = "183"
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
          "fence-unsafe refusals; cargo_gate_checks over the real pinned "
          "rerun-batch logs; build_mt happy+coupling and spent/drift refusals; "
          "build_vr follow+two appends and spent refusal; build_sh/bt/pt/evreg "
          "arithmetic; build_ck/build_mf guards; bump_snap_row v182->v183 "
          "happy+spent; build_registry excerpt+self two appends")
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
