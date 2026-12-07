#!/usr/bin/env python3
"""P07-B26 R4B delivery round registration (ART-P07-0050, S-20261207-037).

R4A (S-20261207-036) opened B26 and landed the shared module; the external
review PASSED the opening at HEAD d128d3a. THIS round DELIVERS: the 28 int64
assertion family functions (descriptor 0xf3a700, DWARF return type int,
assert-then-same-width int conversion — the intid.go source form
int(initTime.(int64))) go R01 -> R06, and the batch closes in place:

  1. DELIVERY (out-of-band writes, asserted here): intid.go 46 -> 74 functions
     (23 Cost-family + 5 MMApi-family members; per-report key forensics — the
     key names come from the reports' key@coordinate lines, NOT from the
     function names; mm_api_do_prcess_cost keeps the ORIGINAL source typo,
     ELF-read self-evidence, the real_org lesson applied); the zero-value
     divergence sweep came back CLEAN: all 28 members return 0 on all three
     missing paths (no HttpCodeInt-style default) — reported as the
     zero-divergence verification. intid_test.go gains the int64Cases 28-row
     table inside TestHomogeneousReaders (per member: int64(42) normal /
     key-missing / nil / ContextIsNil -> 0 / string wrong-type panic — the
     positive value MUST be int64: storing int would panic the int64
     assertion).
  2. REGISTRATION (in-transaction): MOD-006.json 46 -> 74 mappings + summary
     implemented=74/88 + the partial-delivery note continuation (0033 v5->v6);
     FP 28 rows R01 -> R06 (R06 87 -> 115; artifact_ids gain
     ART-P07-0031+ART-P07-0033; ART-P02-002 v31->v32); MT MOD-006 rec 46->74;
     three-way reconciliation implemented==rec==source-function-count==74;
     intid.go 0031 v6 / intid_test.go 0037 v6 (size/sha from the new bytes);
     BT/PT P07-B26 rows closed IN PLACE (COMPLETED, actual_effort_hours=1,
     session S-20261207-036/037, closure note appended); the ck delivery
     pointer last_completed_task_id FLIPS to P07-B26, current_batch_id KEEPS
     P07-B26, last_session_id=S-20261207-037, the plan rewritten (await the
     B26 external review; B27 = the remaining 14); manifest notes gain the
     English paragraph (status untouched); the SH row appended; the snapshot
     regenerates at v93; the VR gains VAL-P07-017..024; the self row
     ART-P07-0050 (this script, importing p07_register_common — the module's
     first from-scratch consumer).
  3. ZERO-TOUCH (the new normal, ISSUE-P07-001 resolved): the historical
     carrier sources 0036..0049 are byte-untouched with their registry rows
     NOT bumped; the 3 B25 rework reports + metadata; the 9 B25 Ghidra
     pseudocode files; the frozen 0014-0016 face; the 0034/R3N chain;
     AGENTS.md; EVREG; IT (104 rows).

The PRE-round bare-validator drift set must be EXACTLY the out-of-band
delivery face {ART-P07-0031, ART-P07-0037} (intid.go/intid_test.go were
written before this script runs; MOD-006.json is written IN-transaction).

Depth-switch semantics per AGENTS sec.12.1: TPG_VERIFY_DEPTH=shallow (the
default) spawns no predecessors; =full spawns VERIFY_PREDECESSORS — empty
since R4A (the ISSUE-P07-001 resolution). --test-refusal rewrites REG/CK/MF
temporarily and MUST NOT run concurrently with --verify / --self-test. The
--verify rc is judged directly, never through a pipe.

Usage: p07_dirrect_r4b_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-refusal
"""
import hashlib, json, os, re, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
VERIFY_SHALLOW = os.environ.get("TPG_VERIFY_DEPTH", "shallow") != "full"
VERIFY_PREDECESSORS = ()  # empty since R4A (the ISSUE-P07-001 resolution)

BATCH = "P07-B26"
TASK = "P07-B26"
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

SCRIPT_REL = "automation/scripts/p07_dirrect_r4b_register.py"
SELF_ART = "ART-P07-0050"          # the next free id after the 0049 tail
SNAP_ROW = "ART-P06-036"
VAL002 = "VAL-P06-002"
FP_ROW_ART = "ART-P02-002"
R3M_ART = "ART-P07-0034"

SESSION = "S-20261207-037"
ANCHOR = "2026-12-07T00:00:00Z"
PREV_SESSION = "S-20261207-036"        # the R4A round
PREV_ANCHOR = "2026-12-07T00:00:00Z"   # == the R4A anchor
R3Z_SESSION = "S-20261204-035"         # the carrier terminal session
R3X_SESSION = "S-20261201-033"         # the 0034/0031/0033/0037 pin session
R3Y_SESSION = "S-20261204-034"         # the rework-row session

BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

SNAP_VER_PREV = "92"
SNAP_VER_NEW = "93"
FINAL_ROWS = 3946      # 3945 + the 0050 self row
REG_ROWS_PRE = 3945
REG_TAIL_PREV = "ART-P07-0049"
SH_ROWS_PRE = 117
SH_ROWS_FINAL = 118
VR_ROWS_PRE = 31
IT_ROWS = 104          # zero-touch count this round
BT_ROWS_PRE = 26       # the B26 row closes IN PLACE (no new row)
PT_ROWS_PRE = 112
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
FP_R06_PRE = 87
FP_R06_NEW = 115       # 87 + the 28 B26 rows
FP_VER_PREV = "31"
FP_VER_NEW = "32"
MT_M6_PRE = "46"
MT_M6_NEW = "74"
INTID_GO = "reconstruction/app/internal/pkg/intid/intid.go"
INTID_TEST_GO = "reconstruction/app/internal/pkg/intid/intid_test.go"
MOD006_JSON = "analysis/reconstruction/source_mapping/MOD-006.json"
MOD008_JSON = "analysis/reconstruction/source_mapping/MOD-008.json"
LOG_GO = "reconstruction/app/internal/pkg/log/log.go"

B26_FIDS = (
    "FUNC-0xd18ae0", "FUNC-0xd18ba0", "FUNC-0xd18c60", "FUNC-0xd18d20",
    "FUNC-0xd18de0", "FUNC-0xd18ea0", "FUNC-0xd18f60", "FUNC-0xd19020",
    "FUNC-0xd190e0", "FUNC-0xd191a0", "FUNC-0xd19260", "FUNC-0xd19320",
    "FUNC-0xd193e0", "FUNC-0xd194a0", "FUNC-0xd19560", "FUNC-0xd19620",
    "FUNC-0xd196e0", "FUNC-0xd197a0", "FUNC-0xd19860", "FUNC-0xd19920",
    "FUNC-0xd199e0", "FUNC-0xd19aa0", "FUNC-0xd19b60", "FUNC-0xd1b5a0",
    "FUNC-0xd1b660", "FUNC-0xd1b720", "FUNC-0xd1b7e0", "FUNC-0xd1b8a0",
)

# The report-extracted facts: (fid, name, key, key_va, key_len, dwarf_line,
# in_edges, callers). Keys come from the reports' key@coordinate lines (three
# report generations); mm_api_do_prcess_cost is the ORIGINAL source typo.
B26_MEMBERS = (
    ("FUNC-0xd18ae0", "InterfaceFirstWordCostInt", "interface_first_word_cost", "0x110a3b4", 25, 349, 6, 2),
    ("FUNC-0xd18ba0", "InterfaceCostInt", "interface_cost", "0x10fc23f", 14, 362, 4, 2),
    ("FUNC-0xd18c60", "GetModelParamCostInt", "get_model_param_cost", "0x1103c8c", 20, 375, 2, 2),
    ("FUNC-0xd18d20", "OutputDelayCostInt", "output_delay_cost", "0x10ffbc6", 17, 388, 2, 2),
    ("FUNC-0xd18de0", "WhitelistCostInt", "whitelist_cost", "0x10fbdfb", 14, 401, 2, 2),
    ("FUNC-0xd18ea0", "ProcessPromptCostInt", "process_prompt_cost", "0x1101f61", 19, 414, 2, 2),
    ("FUNC-0xd18f60", "ProcessWebSearchCostInt", "process_web_search_cost", "0x1107317", 23, 427, 2, 2),
    ("FUNC-0xd19020", "ProcessWebSearchIntentCostInt", "process_web_search_intent_cost", "0x111148d", 30, 440, 2, 2),
    ("FUNC-0xd190e0", "ProcessWebSearchSplitWordCostInt", "process_web_search_split_word_cost", "0x1116cb2", 34, 453, 2, 2),
    ("FUNC-0xd191a0", "ProcessWebSearchSearchCostInt", "process_web_search_search_cost", "0x1110e75", 30, 466, 2, 2),
    ("FUNC-0xd19260", "ProcessRetrievalCostInt", "process_retrieval_cost", "0x1105d5c", 22, 479, 2, 2),
    ("FUNC-0xd19320", "ProcessWebSearchAndRetrievalCostInt", "process_web_search_and_retrieval_cost", "0x111b2cf", 37, 491, 2, 2),
    ("FUNC-0xd193e0", "FreqLimitCostInt", "freq_limit_cost", "0x10fcdd4", 15, 504, 2, 2),
    ("FUNC-0xd194a0", "ModelRedirectCostInt", "model_redirect_cost", "0x1101f02", 19, 517, 2, 2),
    ("FUNC-0xd19560", "ParamValidateCostInt", "param_validate_cost", "0x1101f15", 19, 530, 2, 2),
    ("FUNC-0xd19620", "ModelDispatchCostInt", "model_dispatch_cost", "0x1101eef", 19, 543, 2, 2),
    ("FUNC-0xd196e0", "PreReportCostInt", "pre_report_cost", "0x10fd2fc", 15, 556, 2, 2),
    ("FUNC-0xd197a0", "ReportCostInt", "report_cost", "0x10f92cd", 11, 569, 1, 1),
    ("FUNC-0xd19860", "VectorCostInt", "vector_cost", "0x10f92d8", 11, 582, 2, 2),
    ("FUNC-0xd19920", "SensitiveInputCostInt", "sensitive_input_cost", "0x1103ca0", 20, 595, 2, 2),
    ("FUNC-0xd199e0", "ModelFirstWordCostInt", "model_first_word_cost", "0x1105014", 21, 608, 6, 2),
    ("FUNC-0xd19aa0", "ModelCostInt", "model_cost", "0x10f820e", 10, 621, 5, 2),
    ("FUNC-0xd19b60", "ModelIntervalCostInt", "model_interval_cost", "0x1102765", 19, 634, 2, 2),
    ("FUNC-0xd1b5a0", "MMApiTextSensiCostInt", "mm_api_text_sensi_cost", "0x1106494", 22, 1223, 1, 1),
    ("FUNC-0xd1b660", "MMApiImgSensiCostInt", "mm_api_img_sensi_cost", "0x1105029", 21, 1249, 1, 1),
    ("FUNC-0xd1b720", "MMApiModelCostInt", "mm_api_model_cost", "0x10ffbf9", 17, 1262, 2, 1),
    ("FUNC-0xd1b7e0", "MMApiDoProcessCostInt", "mm_api_do_prcess_cost", "0x110503e", 21, 1275, 1, 1),
    ("FUNC-0xd1b8a0", "MMApiTotalCostInt", "mm_api_total_cost", "0x10ffc0a", 17, 1301, 1, 1),
)

# ---- the zero-touch carrier pins (pre-round == post-round state; from r4a) ----
R3Y_SCRIPT = "automation/scripts/p07_dirrect_r3y_register.py"
R3X_SCRIPT = "automation/scripts/p07_dirrect_r3x_register.py"
R3W_SCRIPT = "automation/scripts/p07_dirrect_r3w_register.py"
R3V_SCRIPT = "automation/scripts/p07_dirrect_r3v_register.py"
R3U_SCRIPT = "automation/scripts/p07_dirrect_r3u_register.py"
R3T_SCRIPT = "automation/scripts/p07_dirrect_r3t_register.py"
R3S_SCRIPT = "automation/scripts/p07_dirrect_r3s_register.py"
R3R_SCRIPT = "automation/scripts/p07_dirrect_r3r_register.py"
R3P_SCRIPT = "automation/scripts/p07_dirrect_r3p_register.py"
R3O_SCRIPT = "automation/scripts/p07_dirrect_r3o_register.py"
R3Z_SCRIPT = "automation/scripts/p07_dirrect_r3z_register.py"
R3M_SCRIPT = "automation/scripts/p07_dirrect_r3m_register.py"
R3N_SCRIPT = "automation/scripts/p07_dirrect_r3n_register.py"
R4A_SCRIPT = "automation/scripts/p07_dirrect_r4a_register.py"
COMMON_REL = "automation/scripts/p07_register_common.py"

_R3Z_TAIL = "终态钉扎维护至 R3Z 终态；sha/size 随写入重算"
CARRIER_ZT = (
    ("ART-P07-0046", R3Y_SCRIPT, "2",
     "；v2（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：run_self_test 补真实负向用例+report_findings 抽纯函数+" + _R3Z_TAIL),
    ("ART-P07-0045", R3X_SCRIPT, "3", "；v3（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：" + _R3Z_TAIL),
    ("ART-P07-0044", R3W_SCRIPT, "4", "；v4（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：" + _R3Z_TAIL),
    ("ART-P07-0043", R3V_SCRIPT, "5", "；v5（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：" + _R3Z_TAIL),
    ("ART-P07-0042", R3U_SCRIPT, "6", "；v6（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：" + _R3Z_TAIL),
    ("ART-P07-0041", R3T_SCRIPT, "7", "；v7（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：" + _R3Z_TAIL),
    ("ART-P07-0040", R3S_SCRIPT, "8", "；v8（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：" + _R3Z_TAIL),
    ("ART-P07-0039", R3R_SCRIPT, "9", "；v9（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：" + _R3Z_TAIL),
    ("ART-P07-0038", R3P_SCRIPT, "10", "；v10（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：" + _R3Z_TAIL),
    ("ART-P07-0036", R3O_SCRIPT, "11", "；v11（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：" + _R3Z_TAIL),
)
R3M_PRE_TAIL = ("；v6（P07-B25/S-20261201-033 B25 交付轮）：跨载体 self-test 状态耦合随动——"
                "load_mappings 接受 46 映射/summary 46+seen 集 51（历史 verify 引脚不触碰）；"
                "sha/size 随写入重算")
REWORK_ROWS = (
    ("ART-P06-2330", "analysis/function_reports/FUNC-0xd1a8e0/analysis.md"),
    ("ART-P06-2331", "analysis/function_reports/FUNC-0xd1a8e0/metadata.json"),
    ("ART-P06-2340", "analysis/function_reports/FUNC-0xd1aa60/analysis.md"),
    ("ART-P06-2341", "analysis/function_reports/FUNC-0xd1aa60/metadata.json"),
    ("ART-P06-2370", "analysis/function_reports/FUNC-0xd1aee0/analysis.md"),
    ("ART-P06-2371", "analysis/function_reports/FUNC-0xd1aee0/metadata.json"),
)
B25_PSEUDO = tuple(  # the 9 B25 Ghidra pseudocode files (zero-touch)
    f"analysis/function_reports/FUNC-{f}/pseudocode_ghidra.c"
    for f in ("0xd18660", "0xd187e0", "0xd1a520", "0xd1a5e0", "0xd1a760",
              "0xd1a820", "0xd1a8e0", "0xd1aa60", "0xd1aee0"))

# ---- the pre-round exact strings (a drift is a refusal) ----
CK_R4A_PREFIX = " P07-B26 B26 开批轮+ISSUE-P07-001 公共模块落地轮（S-20261207-036"
MF_R4A_PREFIX = (" P07-B26 B26 opening + ISSUE-P07-001 solution-(b) landed "
                 "(S-20261207-036")
PREV_CK_NEXT_PLAN = ('R4A 登记轮完成（B26 开批+公共模块落地，S-20261207-036）：ISSUE-P07-001 (b) '
                    '落地——automation/scripts/p07_register_common.py 公共模块（ART-P07-0048，SHARED_TXN_MODULE '
                    '沿 ART-P06-046 先例）：CSV 行级 bump/通用确定性 needle patcher/状态面统一更新入口（BT/PT '
                    'note 追加 in+endswith、FP/MT 行更新、checkpoint 字段写入、manifest notes 追加、'
                    'session_history/VR 行追加）/零触碰断言/§12 凭据扫描，自带 --self-test 合成正负对照 PASS；'
                    '本轮 r4a 脚本（ART-P07-0049）已实际 import 公共模块，自 R4B 起新登记脚本一律 import 而非'
                    '复制；ISSUE-P07-001 RESOLVED（closed_at=锚点），历史载体 0036..0047 源码字节零改动成为'
                    '常例（每轮全量重钉维护终止；历史载体 --verify 定格于各自登记终态，登记完整性由裸验证器 '
                    'reg==disk 全表承担——既定披露）。B26 已开批（IN_PROGRESS）：int64 断言族 28 函数（描述符 '
                    '0xf3a700，断言后同宽转 int；Cost 族 23+MMApi 族 5），来源=P06-B15 冻结报告（DWARF 细分'
                    '已备：intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4），'
                    '交付属 R4B 交付轮：28 函数 R01→R06 源码实现+intid.go 续建+MOD-006 mapping 46→74 三方'
                    '调和+intid_test.go 增测+FP/MT 落表；R4B 登记脚本 import p07_register_common；策略按 §8 '
                    '放量（模板经 B25 验证，批宽不写死数值）；R07 编译验证属 P09（go.sum 既有阻塞如实保留）；'
                    'P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户'
                    '操作）')
B26_BT_OPEN_TAIL = ("无需新分析；⑦R07 编译验证属 P09（go.sum 留 P09 生成）；⑧交付属后续收口轮，本行仅开批登记"
                    "（FP/MT 函数状态零触碰，28 函数保持 R01_SOURCE_IDENTIFIED）")
B26_PT_OPEN_TAIL = "⑤公共模块已落地（ART-P07-0048），R4B 起新登记脚本 import p07_register_common；⑥交付属后续收口轮，FP/MT 函数状态零触碰（28 函数保持 R01_SOURCE_IDENTIFIED）；⑦R07 编译验证属 P09（go.sum 留 P09 生成）"
FP_PRE_TAIL = "→morestack；end 口径勘误=TSV 列值+1）；R02+ 留 P07"
MT_PRE_TAIL = "剩余 42 沿类型分族续建（int64 断言 28（0xf3a700，断言后同宽转 int）+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，DWARF 细分已由 P06-B15 报告恢复）"
V92_FOLLOW = "；executed_at 跟随 v92 快照（P07-B26 开批+公共模块落地登记）"
VR_TAIL_PREV = "VAL-P07-016"

# ---- this round's record texts ----
CK_R4B_PREFIX = " P07-B26 B26 交付轮（S-20261207-037"
CK_R4B_NOTE = (' P07-B26 B26 交付轮（S-20261207-037，锚点 {T}）：R4A 外审放行（GitHub 静态审核对象 HEAD '
 'd128d3a），本轮=R4B 交付轮：B26 int64 断言族 28 函数 R01→R06 全量交付+就地收口。①交付面：intid.go '
 '46→74 函数（int64 断言族 28：Cost 族 23（InterfaceFirstWordCostInt..ModelIntervalCostInt）+MMApi 族 5'
 '（MMApiTextSensiCostInt..MMApiTotalCostInt）；描述符 0xf3a700 size=8/kind=6 ELF 直读，DWARF 返回 int、'
 '断言后同宽转 int，源码形态 int(initTime.(int64))——报告双形态逐函数核对：22 份 initTime.(int64) 形+'
 '6 份 int(v.(int64)) 形，编译语义同一）；键名独立取证 28/28（逐函数以报告 key@坐标行为准、不从函数名猜：'
 'mm_api_do_prcess_cost 为原源码拼写错误 prcess 非 process，ELF 直读自证如实保留——real_org 教训沿袭）；'
 '零分化核验完成：28 成员缺键/nil 与 ContextIsNil 路均返 0，无 HttpCodeInt 型缺省例外（逐报告核对）；'
 'intid_test.go TestHomogeneousReaders 增 int64Cases 28 项表（每成员 5 用例：正常取值存 int64(42)——'
 'int 与 int64 为不同运行时类型存 int 会失配 panic/键缺/nil/ContextIsNil→0/string wrong-type panic）。'
 '②登记面：MOD-006.json 事务内更新 46→74 映射+summary implemented=74/88+partial-delivery note 续写'
 '（ART-P07-0033 v6）；FP 28 行 R01→R06（R06 87→115，artifact_ids 增 ART-P07-0031+ART-P07-0033，'
 'ART-P02-002 v31→v32）；MT MOD-006 rec 46→74（三方调和 implemented=74==rec 74==源码函数数 74，'
 'intid 剩余 42→14 如实调和）；intid.go ART-P07-0031 v6/intid_test.go ART-P07-0037 v6（sha/size 随写入'
 '重算）；BT/PT P07-B26 行就地 IN_PROGRESS→COMPLETED（actual_effort_hours=1 回填，session '
 'S-20261207-036/037，closure note 追加）；checkpoint last_completed_task_id 翻 P07-B26（交付轮翻转）、'
 'current_batch_id 保持 P07-B26、last_session_id=S-20261207-037、plan 重写（待外审复审 B26 交付；B27 '
 '规划=剩余 14）；manifest notes 追加英文段（status 不动）；SH 追加行（functions_completed=28）；'
 '快照 036 v93（3946 行实测 PASS 0 drift，登记脚本 ART-P07-0050 自注册，import p07_register_common '
 '实战检验）；VR 追加 VAL-P07-017..024 执行实测记录。③零触碰（新常态）：历史载体源码 0036..0049 字节'
 '不动+登记行零 bump；3 份 B25 整改报告与 metadata、9 份 B25 Ghidra 伪码、冻结面 0014-0016、0034/R3N 链、'
 'AGENTS.md、EVREG、IT（104 行）零触碰。④核验面：轮前裸验证器 drift 集=恰本轮盘面先行改动面 '
 '（ART-P07-0031 intid.go+ART-P07-0037 intid_test.go 两行——MOD-006.json 属事务内更新故轮前零 drift）；'
 '公共模块 --self-test+r4b --self-test 合成正负对照全 PASS+写盘后顺序终门（公共模块 self-test→r4b '
 'self-test→r4b verify→裸验证器 3946 行 PASS 0 drift→gofmt 零输出，严禁并发，rc 与 VR 记录不符即 FATAL '
 '回滚）+§12 扫描全部新文本零命中；gofmt -l 零输出；go build BLOCK（go.sum 未生成+DEP-082 内网模块，'
 'R07 属 P09 既有事项——如实记录不虚报，测试未实际运行）。本 checkpoint last_session_id=S-20261207-037'
 '（恒等会话尾行）+current_batch_id=P07-B26（保持）+current_module_id=MOD-006（保持）+'
 'last_completed_task_id=P07-B26（交付轮翻转）+last_checkpoint_time=锚点+next_session_plan 重写+notes '
 '追加本段（历史段落零改写）；manifest status 不动；S-20261207-037 会话行。')

R4B_CK_NEXT_PLAN = ('R4B 交付轮完成（B26 int64 断言族 28 函数全量收口，S-20261207-037）：28 函数 R01→R06_'
 'IMPLEMENTED（Cost 族 23+MMApi 族 5，描述符 0xf3a700 size=8/kind=6 ELF 直读，DWARF 返回 int、断言后'
 '同宽转 int=源码形态 int(initTime.(int64))；键名 28/28 报告 ELF 直读独立取证，含 mm_api_do_prcess_cost '
 '原源码拼写错误如实保留；零分化核验=缺键/nil/ContextIsNil 三路均返 0 无缺省例外）；intid.go 74 函数+'
 'MOD-006.json 74 映射（summary implemented=74/88）+intid_test.go int64Cases 28 项三方调和'
 '（implemented==rec==源码函数数==74，intid 剩余 42→14）；FP R06 87→115+ART-P02-002 v32；BT/PT P07-B26 '
 '就地 COMPLETED（actual_effort_hours=1，session S-20261207-036/037）；intid.go/intid_test.go 0031/0037 '
 'v6+MOD-006 0033 v6（sha/size 随写入重算）；快照 036 v93@3946 行（r4b ART-P07-0050 自注册，import '
 'p07_register_common 实战检验）；零触碰新常态（历史载体 0036..0049 源码零改动登记零 bump）。下一步：'
 '待外审复审 B26 交付（复审通过前不推进 B27——沿 B22..B26 约束先例）；B27 规划=intid 剩余 14'
 '（bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已备无需新分析，新模板族首例批+'
 '放量候选按 §8 自适应批宽不写死数值）；R07 编译验证属 P09（go.sum 既有阻塞如实保留）；P10 候选清单随 '
 'notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）')

MF_R4B_PREFIX = " P07-B26 B26 delivery round (S-20261207-037"
MF_R4B_NOTE = (" P07-B26 B26 delivery round (S-20261207-037, anchor {T}): the R4A opening passed the "
 "external review at HEAD d128d3a and this round DELIVERS the B26 int64 assertion family — 28 functions "
 "R01 -> R06_IMPLEMENTED and the batch closes in place. (1) Delivery: intid.go 46 -> 74 functions (23 "
 "Cost-family + 5 MMApi-family members; descriptor 0xf3a700 size=8/kind=6 ELF-read, DWARF return type "
 "int, assert-then-same-width int conversion — the source form int(initTime.(int64)); the reports carry "
 "two textual forms, 22 as initTime.(int64) and 6 as int(v.(int64)), the same compiled semantics); "
 "key-name forensics per function from the reports' key@coordinate lines (NOT guessed from names): "
 "mm_api_do_prcess_cost keeps the ORIGINAL source typo (prcess, not process), ELF-read self-evidence — "
 "the real_org lesson applied; the zero-divergence sweep came back CLEAN — all 28 members return 0 on "
 "the missing-key/nil and ContextIsNil paths (no HttpCodeInt-style default), verified report-by-report; "
 "intid_test.go gains the int64Cases 28-row table in TestHomogeneousReaders (per member: int64(42) "
 "normal value — storing int would panic the int64 assertion since int and int64 are distinct runtime "
 "types — key-missing / nil / ContextIsNil -> 0 / string wrong-type panic). (2) Registration: "
 "MOD-006.json updated IN-transaction (46 -> 74 mappings, summary implemented=74/88, the "
 "partial-delivery note continued; 0033 v5->v6); FP 28 rows R01 -> R06 (R06 87 -> 115, artifact_ids "
 "gain ART-P07-0031+ART-P07-0033, ART-P02-002 v31->v32); MT MOD-006 rec 46 -> 74 (three-way "
 "reconciliation implemented==rec==source-function-count==74, the intid remainder 42 -> 14 recorded "
 "as-is); intid.go 0031 v6 / intid_test.go 0037 v6 (size/sha256 from the new bytes); BT/PT P07-B26 "
 "rows closed IN PLACE (IN_PROGRESS -> COMPLETED, actual_effort_hours=1, session "
 "S-20261207-036/037, the closure note appended); the ck delivery pointer last_completed_task_id "
 "FLIPS to P07-B26, current_batch_id KEEPS P07-B26, last_session_id=S-20261207-037, the plan "
 "rewritten (await the B26 external review; B27 = the remaining 14); the manifest gains this English "
 "paragraph (status untouched); the SH row appended (functions_completed=28); the snapshot regenerates "
 "at v93 (3946 rows PASS 0 drift measured); the self row ART-P07-0050 (this script importing "
 "p07_register_common — the module's first from-scratch consumer); the VR gains VAL-P07-017..024. "
 "(3) ZERO-TOUCH (the new normal): the historical carrier sources 0036..0049 byte-untouched, registry "
 "rows NOT bumped; the 3 B25 rework reports + metadata, the 9 B25 Ghidra pseudocode files, the frozen "
 "0014-0016 face, the 0034/R3N chain, AGENTS.md, EVREG, IT (104 rows). (4) Verification: the "
 "pre-round bare-validator drift set was EXACTLY the out-of-band face {ART-P07-0031 intid.go, "
 "ART-P07-0037 intid_test.go} (MOD-006.json is in-transaction, so zero pre-round drift on it); the "
 "common module --self-test + the r4b --self-test synthetic positive/negative ALL PASS + the post-write "
 "sequential terminal gate (common self-test -> r4b self-test -> r4b verify -> the bare validator at "
 "3946 rows PASS 0 drift -> gofmt; STRICTLY sequential, never concurrent with --test-refusal; any "
 "rc/marker mismatch -> FATAL + full rollback) + the sec.12 scan over ALL new texts zero hits; gofmt -l "
 "zero output; go build BLOCKED (go.sum not yet generated + the DEP-082 internal module — R07 belongs "
 "to P09, recorded as-is; the tests are NOT claimed to have run). This checkpoint's last_session_id = "
 "S-20261207-037 (== the session_history tail), current_batch_id = P07-B26 (kept), "
 "last_completed_task_id = P07-B26 (the delivery-round flip), last_checkpoint_time = the anchor, "
 "next_session_plan rewritten, notes gained this appended paragraph (history zero-rewritten); the "
 "manifest status NOT touched; the S-20261207-037 session row appended.")

SH_ROW_GOAL = ("R4B 交付轮（P07-B26）：int64 断言族 28 函数 R01→R06+B26 就地收口（BT/PT COMPLETED actual=1）+"
              "三方调和 74/88+快照 036 v93")
SH_ROW_FIDS = ";".join(B26_FIDS)
SH_ROW_WORK = ("p07_dirrect_r4b_register.py 生产（ART-P07-0050 自注册，import p07_register_common 实战检验，"
              "快照 v93@3946 行 0 drift，锚点 {T}）；①B26 int64 断言族 28 函数 R01→R06_IMPLEMENTED 落位 "
              "intid.go（46→74 函数；Cost 23+MMApi 5；描述符 0xf3a700 size=8/kind=6 ELF 直读，DWARF 返回 int、"
              "断言后同宽转 int=源码形态 int(initTime.(int64))；键名 28/28 逐函数以报告 key@坐标行为准独立取证："
              "mm_api_do_prcess_cost 原源码拼写错误 prcess 非 process ELF 直读自证如实保留——real_org 教训沿袭；"
              "零分化核验完成：28 成员缺键/nil 与 ContextIsNil 路均返 0，无 HttpCodeInt 型缺省例外——逐报告核对）；"
              "②intid_test.go TestHomogeneousReaders 增 int64Cases 28 项表（ART-P07-0037 v6；每成员 5 用例："
              "正常取值存 int64(42)/键缺/nil/ContextIsNil→0/string wrong-type panic）；③MOD-006.json 事务内更新"
              "（46→74 映射+summary implemented=74/88+note 续写，ART-P07-0033 v6）；④FP 28 行 R01→R06"
              "（R06 87→115，artifact_ids 增 ART-P07-0031+ART-P07-0033，ART-P02-002 v31→v32）；⑤MT MOD-006 "
              "rec 46→74（三方调和 implemented==rec==源码函数数==74，intid 剩余 42→14 如实调和）；⑥B26 就地收口："
              "BT/PT P07-B26 IN_PROGRESS→COMPLETED（actual_effort_hours=1，session S-20261207-036/037，"
              "closure note 追加）；⑦零触碰：历史载体 0036..0049 源码字节零改动+登记行零 bump（新常态）+3 份 B25 "
              "整改报告与 metadata+9 份 B25 Ghidra 伪码+冻结面 0014-0016+0034/R3N 链+AGENTS.md+EVREG+IT（104 行）；"
              "⑧轮前裸验证器 drift 集=恰 intid.go/intid_test.go 两行（盘面先行改动面如实断言）；⑨§12 扫描零命中；"
              "gofmt -l 零输出；go build BLOCK（go.sum 未生成+DEP-082 内网模块，R07 属 P09——如实记录不虚报，"
              "测试未实际运行）")
SH_ROW_ARTS = ("ART-P07-0050（本脚本 REGISTRATION_SCRIPT）；ART-P07-0031 v6（intid.go 74 函数）；"
              "ART-P07-0033 v6（MOD-006.json 74 映射）；ART-P07-0037 v6（intid_test.go int64Cases 28 项）；"
              "ART-P02-002 v32（FP 字节重钉）；ART-P06-036 v93（快照重生成）；batch_tasks/project_tasks "
              "P07-B26 行就地收口+closure note 追加；validation_results VAL-P07-017..024 八行")
SH_ROW_NOTES = ("B26 交付（28 函数 R06，74/88 三方调和）；B26 就地收口（BT/PT COMPLETED，session 区间 "
               "S-036/037）；报告双形态核对=22 份 initTime.(int64) 形+6 份 int(v.(int64)) 形（编译语义同一："
               "DWARF 返回 int、断言 int64 后同宽转换）；键名独立取证沿 real_org 教训（mm_api_do_prcess_cost "
               "拼写错误如实保留）；轮前裸验证器 drift 集=恰 intid.go/intid_test.go 两行（先行改动面如实断言）；"
               "锚点 {T}；36/036 v93")

BT_CLOSE_NOTE = ("；⑨B26 交付收口（S-20261207-037 R4B 轮）：28 函数 R01→R06_IMPLEMENTED 落位（int64 断言族 "
               "0xf3a700 全量收尾，DWARF 返回 int、断言后同宽转 int；键常量 28/28 逐函数以报告 key@坐标行为准"
               "独立取证，mm_api_do_prcess_cost 原拼写错误如实保留；零分化核验=28 成员缺键/nil 与 ContextIsNil "
               "路均返 0 无缺省例外）；intid.go 46→74 函数+intid_test.go int64Cases 28 项（ART-P07-0031/0037 "
               "v5→v6）+MOD-006.json 46→74 映射 summary implemented=74/88（ART-P07-0033 v6）；三方调和 "
               "implemented==rec==源码函数数==74；intid 剩余 42→14 如实调和（bool 8+float64 1+time.Time 1+"
               "int 断言余 4）；actual_effort_hours=1 回填；验收 criteria 达成：三方一致 28/28+函数头四要素 28/28+"
               "同构成员坐标逐一相符+gofmt 零输出+§12 扫描零命中+本批 --verify PASS；R07 编译验证留 P09"
               "（go.sum 未生成+DEP-082 内网模块既有 BLOCK，测试未实际运行如实记录）")
PT_CLOSE_NOTE = ("；⑧B26 交付收口（S-20261207-037 R4B 轮）：28 函数 R01→R06_IMPLEMENTED（int64 断言族 0xf3a700 "
               "全量收尾，断言后同宽转 int；键名 28/28 报告独立取证含 mm_api_do_prcess_cost 原拼写错误保留；"
               "零分化核验=三路零值均返 0）；intid.go 74 函数+MOD-006.json 74 映射（implemented=74/88）+"
               "intid_test.go int64Cases 28 项三方调和==74；FP R06 87→115+ART-P02-002 v32；R07 编译验证留 P09"
               "（go.sum 既有阻塞如实保留，测试未实际运行）")

FP_B26_NOTE = ("；P07-B26/S-20261207-037：R06_IMPLEMENTED 落位 reconstruction/app/internal/pkg/intid/intid.go"
              "（B26 放量批 28/88；int64 断言族 0xf3a700 断言后同宽转 int，28 成员零分化——缺键/nil 与 "
              "ContextIsNil 路均返 0；映射 ART-P07-0031+ART-P07-0033；编译 R07 留 P09）")

MOD006_NOTE_APPEND = ("；B26 放量批续建（P07-B26/S-20261207-037）：+28 函数（int64 断言族全量收尾：Cost 族 23+"
                  "MMApi 族 5，描述符 0xf3a700 size=8/kind=6 ELF 直读，DWARF 返回 int、断言后同宽转 int；28 成员"
                  "零分化——缺键/nil 与 ContextIsNil 路均返 0；mm_api_do_prcess_cost 原源码拼写错误键名如实保留"
                  "——real_org 教训沿袭），int64 断言族 28/28 完成；累计 74/88；summary 如实调和："
                  "implemented=74==module_tasks rec 74==源码函数数 74；剩余 14 沿类型分族续建（bool 8（0xf3a500）"
                  "+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已备）")

SELF_DESC = ("P07-B26 B26 交付轮登记脚本（R4B，import p07_register_common——公共模块首个从零实战消费方）："
    "①交付断言+登记：intid.go 46→74 函数（int64 断言族 28：Cost 23+MMApi 5，描述符 0xf3a700，DWARF 返回 int、"
    "断言后同宽转 int=int(initTime.(int64))；键名 28/28 报告 key@坐标行独立取证，mm_api_do_prcess_cost 原拼写"
    "错误如实保留；零分化核验=28 成员三路零值均返 0）+intid_test.go int64Cases 28 项表+MOD-006.json 事务内更新"
    "（46→74 映射+summary implemented=74/88+note 续写）三方调和==74；②FP 28 行 R01→R06（R06 87→115，"
    "ART-P02-002 v31→v32）+MT MOD-006 rec 46→74；③intid.go ART-P07-0031 v6/intid_test.go ART-P07-0037 v6"
    "（sha/size 随写入重算）；④BT/PT P07-B26 就地 COMPLETED（actual_effort_hours=1，session "
    "S-20261207-036/037，closure note 追加）；⑤checkpoint last_completed_task_id 翻 P07-B26（交付轮翻转）、"
    "batch 保持、last_session=S-20261207-037、plan 重写；manifest notes 英文段追加（status 不动）；SH 追加行；"
    "快照 036 v93@3946 行；VR 追加 VAL-P07-017..024；⑥零触碰（新常态）：历史载体源码 0036..0049 字节不动+登记行"
    "零 bump，3 份 B25 整改报告与 metadata、9 份 B25 Ghidra 伪码、冻结面 0014-0016、0034/R3N 链、AGENTS.md、"
    "EVREG、IT（104 行）零触碰；⑦轮前裸验证器 drift 集=恰 ART-P07-0031+ART-P07-0037（盘面先行改动面）；⑧核验面："
    "公共模块 --self-test+本脚本 --self-test 合成正负对照+写盘后顺序终门（公共模块 self-test→r4b self-test→r4b "
    "verify→裸验证器 3946 行 0 drift→gofmt，严禁并发，rc/输出与 VR 不符即 FATAL 回滚）+§12 扫描零命中；深度开关"
    "语义见 AGENTS §12.1（shallow 默认不向下 spawn；full 前驱列表恒空）；go build BLOCK（go.sum 未生成+DEP-082 "
    "内网模块，R07 属 P09——如实记录不虚报，测试未实际运行）；事务=一次性守卫（registry 行存在性判据）+严格前置"
    "状态断言+BaseException 字节回滚+零触碰断言；自带 --self-test/--verify/--test-refusal")

SNAP93_DESC = ("VAL-P06-002 验证记录（v93：P07-B26 B26 交付轮登记（int64 断言族 28 函数 R01→R06=intid.go "
  "ART-P07-0031 v6 74 函数+MOD-006.json ART-P07-0033 v6 74 映射 summary implemented=74/88+intid_test.go "
  "ART-P07-0037 v6 int64Cases 28 项+FP 28 行 R06 87→115 ART-P02-002 v32+MT MOD-006 rec 74+BT/PT P07-B26 "
  "就地 COMPLETED+ART-P07-0050 r4b 自注册（import p07_register_common 实战检验）+VR 新增 VAL-P07-017..024 "
  "执行实测记录）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate "
  "全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")

BUMP_SUFFIX_0031 = ("；v6（P07-B26/S-20261207-037 B26 交付轮）：int64 断言族 28 函数续建（46→74，描述符 0xf3a700 "
                  "断言后同宽转 int；mm_api_do_prcess_cost 原拼写错误键名如实保留），sha/size 随写入重算")
BUMP_SUFFIX_0033 = ("；v6（P07-B26/S-20261207-037 B26 交付轮）：mappings 46→74 条+summary implemented=74/88+"
                  "partial-delivery note B26 续写（int64 断言族全量收尾，三方调和==rec==源码函数数 74），"
                  "sha/size 随写入重算")
BUMP_SUFFIX_0037 = ("；v6（P07-B26/S-20261207-037 B26 交付轮）：TestHomogeneousReaders 增 int64Cases 28 项表"
                  "（int64(42) 正常取值/键缺/nil/ContextIsNil→0/string wrong-type panic），sha/size 随写入重算")

VR_ENV = "linux/python3 -I；预演副本逐字节实测+真仓收口复跑比对确认"
VR_ROWS_SPEC = (
    ("VAL-P07-017", "p07_register_common --self-test（公共模块合成自测）",
     "rc=0；SELF-TEST PASS（全部工具合成正负对照）",
     "rc=0；SELF-TEST PASS 行在输出中", "SELF-TEST PASS"),
    ("VAL-P07-018", "r4b --self-test（本轮脚本合成+盘面守卫自测）",
     "rc=0；SELF-TEST PASS", "rc=0；SELF-TEST PASS 行在输出中", "SELF-TEST PASS"),
    ("VAL-P07-019", "r4b 生产（含包络门禁+写盘后顺序终门）",
     "rc=0；OK P07-B26 B26 delivery written",
     "rc=0；OK P07-B26 B26 delivery written 行在输出中",
     "OK P07-B26 B26 delivery written"),
    ("VAL-P07-020", "r4b --verify（TPG_VERIFY_DEPTH=shallow）",
     "rc=0；R4B VERIFY PASS", "rc=0；R4B VERIFY PASS 行在输出中", "R4B VERIFY PASS"),
    ("VAL-P07-021", "裸验证器 p06_validate_registry.py",
     "rc=0；PASS 3946 rows 0 drift", "rc=0；快照 3946 行 PASS 0 drift", ""),
    ("VAL-P07-022", "gofmt -l reconstruction/app", "rc=0；空输出", "rc=0；空输出", ""),
    ("VAL-P07-023", "§12 凭据扫描（r4b+全部新记录文本）",
     "rc=0；零命中", "rc=0；零命中（scan_new_files/scan_new_record_texts 未 FATAL）", ""),
    ("VAL-P07-024", "r4b --test-refusal（顺序执行，严禁与 verify/self-test 并发）",
     "rc=0；REFUSAL-TEST PASS 三注入全拒盘面零字节",
     "rc=0；REFUSAL-TEST PASS 行在输出中", "REFUSAL-TEST PASS"),
)
V93_FOLLOW = "；executed_at 跟随 v93 快照（P07-B26 B26 交付轮登记）"


# --------------------------- the MOD-006.json builder -------------------------

def _b26_mapping(member):
    fid, name, key, va, klen, line, ie, callers = member
    ev = [
        f"analysis/function_reports/{fid}/analysis.md (E1/E2/E3/E5)",
        f"键常量 {key}（{va},{klen}B）ELF 直读"
        + ("（键名与函数名拼写不一致：mm_api_do_prcess_cost 为原源码拼写错误，独立取证）"
           if key == "mm_api_do_prcess_cost" else ""),
        f"{ie} 入边/{callers} 调用方（call_graph_determined v1.2 DETERMINED）",
    ]
    notes = ("int64 断言族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（int64 描述符 0xf3a700 单值断言，"
             "DWARF 返回 int，断言后同宽转 int）→缺键/nil/失配均返 0")
    if key == "mm_api_do_prcess_cost":
        notes += "；键名 mm_api_do_prcess_cost 为原源码拼写错误（prcess 非 process），键常量 ELF 直读为独立证据"
    if name == "MMApiModelCostInt":
        notes += "；组内 MM API 族唯一双调用点（UpdateLog.func1 两处）"
    return {"function_id": fid, "file": "app/internal/pkg/intid/intid.go",
            "symbol": f"app/internal/pkg/intid.{name}",
            "source_position": f"intid.go:{line} (DWARF)", "r_state": "R06",
            "evidence": ev, "placeholder": None, "notes": notes}


def mod006_pre_fid_set():
    """The 46 pre-round mapping fids — state-independent: the B26 fids are
    filtered out, so this yields the same 46-set pre-round (74 present) and
    post-round (46 present)."""
    j = json.load(open(f"{ROOT}/{MOD006_JSON}", encoding="utf-8"))
    b26 = set(B26_FIDS)
    return {m["function_id"] for m in j["mappings"]
            if m.get("function_id") not in b26}


def build_mod006_v6(src):
    """MOD-006.json (ART-P07-0033) v5 -> v6: 46 -> 74 mappings (the 28 B26
    entries appended in address order), summary implemented 46 -> 74, the
    partial-delivery note continuation. Refuses on any drift."""
    j = json.loads(src)
    if j.get("module_id") != "MOD-006":
        sys.exit(f"PATCHER REFUSAL: mod006 module_id {j.get('module_id')!r} drifted")
    ms = j.get("mappings")
    if not isinstance(ms, list) or len(ms) != 46:
        sys.exit(f"PATCHER REFUSAL: mod006 mappings "
                 f"{len(ms) if isinstance(ms, list) else '?'} != 46 (target spent)")
    have = [m.get("function_id") for m in ms]
    if len(set(have)) != 46:
        sys.exit("PATCHER REFUSAL: mod006 duplicate function_ids")
    if any(m.get("function_id") in set(have) for m in map(_b26_mapping, B26_MEMBERS)):
        sys.exit("PATCHER REFUSAL: a B26 mapping already present (target spent)")
    want_tail = "剩余 42 沿类型分族续建"
    if want_tail not in (j.get("partial_delivery_note") or ""):
        sys.exit(f"PATCHER REFUSAL: mod006 partial-delivery note drifted (no B25 tail)")
    if "B26 放量批续建" in (j.get("partial_delivery_note") or ""):
        sys.exit("PATCHER REFUSAL: mod006 partial-delivery note already carries the B26 continuation")
    want_sum = {"total": 88, "implemented": 46, "placeholder": 0}
    if j.get("summary") != want_sum:
        sys.exit(f"PATCHER REFUSAL: mod006 summary drift {j.get('summary')!r} (expected the 46/88 state)")
    ms.extend(_b26_mapping(m) for m in B26_MEMBERS)
    j["summary"]["implemented"] = 74
    j["partial_delivery_note"] = (j.get("partial_delivery_note") or "") + MOD006_NOTE_APPEND
    return json.dumps(j, ensure_ascii=False, indent=2) + "\n"


# ---------------------- the tracking-file builders ----------------------------

def build_fp(fp_rows, T):
    """function_progress 28-row advance (pure function): R01 -> R06_IMPLEMENTED;
    analysis_status untouched (the sec.7 dual-track rule); last_session/
    last_updated set; the source+mapping ART ids appended to artifact_ids; the
    B26 note APPENDED."""
    out = [r[:] for r in fp_rows]
    idx = {r[0]: i for i, r in enumerate(out)}
    for fid in B26_FIDS:
        i = idx.get(fid)
        if i is None:
            sys.exit(f"FATAL: function_progress: {fid} row missing")
        r = out[i]
        if r[1] != "F06_SEMANTIC_ANALYZED" or r[2] != "R01_SOURCE_IDENTIFIED":
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} not at the "
                     f"F06/R01 pre-state ({r[1]!r}/{r[2]!r} - target spent)")
        if not (r[14] or "").endswith(FP_PRE_TAIL):
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} note tail drifted")
        if "ART-P07-0033" in r[13]:
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} artifact_ids "
                     "already carry the delivery refs (target spent)")
        r[2] = "R06_IMPLEMENTED"
        r[10] = SESSION
        r[11] = T
        r[13] = r[13] + ";ART-P07-0031;ART-P07-0033"
        r[14] = r[14] + FP_B26_NOTE
    return out


def build_mt(mt_rows):
    """module_tasks MOD-006 row update (pure function): reconstructed 46 -> 74
    + the B26 note appended; MOD-008 asserted untouched (5)."""
    out = [r[:] for r in mt_rows]
    idx = {r[0]: i for i, r in enumerate(out)}
    i = idx.get("MOD-006")
    if i is None:
        sys.exit("FATAL: module_tasks: MOD-006 row missing")
    r = out[i]
    if r[6] != MT_M6_PRE:
        sys.exit(f"PRE-WRITE REFUSAL: module_tasks MOD-006 reconstructed count "
                 f"{r[6]!r} != {MT_M6_PRE!r} (target spent)")
    if r[9] != "IN_PROGRESS":
        sys.exit(f"PRE-WRITE REFUSAL: module_tasks MOD-006 status {r[9]!r} != IN_PROGRESS")
    if not (r[13] or "").endswith(MT_PRE_TAIL):
        sys.exit("PRE-WRITE REFUSAL: module_tasks MOD-006 note tail drifted")
    if "B26 放量批续建" in r[13]:
        sys.exit("PRE-WRITE REFUSAL: module_tasks MOD-006 already carries the B26 note")
    r[6] = MT_M6_NEW
    r[13] = r[13] + MOD006_NOTE_APPEND
    i8 = idx.get("MOD-008")
    if i8 is None or out[i8][6] != "5":
        sys.exit("FATAL: module_tasks MOD-008 reconstructed count drifted (expected 5)")
    return out


def build_bt_close(bt_rows):
    """batch_tasks P07-B26 in-place closure: IN_PROGRESS -> COMPLETED,
    actual_effort_hours 1, session S-20261207-036/037, the closure note
    appended (in+endswith guards)."""
    return common.update_fields(
        common.append_note(bt_rows, 0, 15, BATCH, BT_CLOSE_NOTE,
                           want_pre_tail=B26_BT_OPEN_TAIL, tag="bt-b26-close"),
        0, BATCH,
        {9: "1", 10: "COMPLETED", 11: "S-20261207-036/037"},
        want_cols={9: "", 10: "IN_PROGRESS", 11: PREV_SESSION}, tag="bt-b26-close")


def build_pt_close(pt_rows, T):
    """project_tasks P07-B26 in-place closure: COMPLETED, completed_at=T, the
    closure note appended (in+endswith guards)."""
    return common.update_fields(
        common.append_note(pt_rows, 0, 14, BATCH, PT_CLOSE_NOTE,
                           want_pre_tail=B26_PT_OPEN_TAIL, tag="pt-b26-close"),
        0, BATCH, {6: "COMPLETED", 13: T},
        want_cols={6: "IN_PROGRESS", 13: ""}, tag="pt-b26-close")


def build_ck(c, T):
    return common.checkpoint_update(
        c,
        {"last_session_id": SESSION,
         "last_checkpoint_time": T,
         "next_session_plan": R4B_CK_NEXT_PLAN,
         "last_completed_task_id": BATCH,   # the DELIVERY-round flip
         # current_batch_id KEEPS P07-B26 (not updated)
        },
        want={"status": "P07_IN_PROGRESS",
              "current_phase": "P07_IN_PROGRESS",
              "current_module_id": "MOD-006",
              "current_batch_id": BATCH,
              "last_completed_task_id": "P07-B25",
              "last_session_id": PREV_SESSION,
              "last_checkpoint_time": PREV_ANCHOR,
              "next_session_plan": PREV_CK_NEXT_PLAN},
        notes_append=CK_R4B_NOTE.replace("{T}", T),
        notes_spent_marker=CK_R4B_PREFIX,
        notes_guard_prefix=CK_R4A_PREFIX,
        tag="ck")


def build_mf(m, T):
    return common.manifest_update(m, MF_R4B_NOTE.replace("{T}", T),
                                  MF_R4B_PREFIX, MF_R4A_PREFIX,
                                  status_expect=MF_STATUS_OK,
                                  binary_id_expect=BINARY_ID, tag="mf")


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-07", SH_ROW_GOAL, "P07", TASK,
           SH_ROW_FIDS, SH_ROW_WORK.replace("{T}", T), SH_ROW_ARTS,
           "28", "0", "0", "tracking/session/session_checkpoint.json",
           R4B_CK_NEXT_PLAN, SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return common.append_row(sh_rows, row, want_tail_id=PREV_SESSION, tag="sh")


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i = common.find_row(out, 0, VAL002, "VAL-P06-002")
    r = out[i]
    if V93_FOLLOW in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v93 marker already present (target spent)")
    if not r[15].endswith(V92_FOLLOW):
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} not at the v92 tail (drifted)")
    if r[14] != PREV_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} executed_at {r[14]!r} drifted")
    r[14] = T
    r[15] = r[15] + V93_FOLLOW
    prev = VR_TAIL_PREV  # the pre-round VR tail (precondition-pinned)
    for vid, name, exp, act, _marker in VR_ROWS_SPEC:
        arts = "ART-P07-0048" if vid == "VAL-P07-017" else SELF_ART
        out = common.append_row(out, [vid, "STATIC_CONSISTENCY", "ARTIFACT",
                                      arts, name, VR_ENV, BINARY_ID, "-", exp,
                                      act, "PASS", "-", "", arts, T,
                                      "实测结果；预演副本逐字节实测，真仓收口复跑比对确认"],
                                want_tail_id=prev, tag=f"vr-{vid}")
        prev = vid
    return out


def bump_fp_row(rows, T):
    """Re-pin the FP row (ART-P02-002) in place: the FP file bytes change this
    round (the 28-row R06 flip). No desc suffix (the ART-P02-002 desc history
    stops at v27 per the r3x-era precedent; only size/sha/version/session move)."""
    out = [r[:] for r in rows]
    idx = [i for i, rr in enumerate(out[1:], 1) if rr and rr[0] == FP_ROW_ART]
    if len(idx) != 1:
        sys.exit(f"FATAL: {FP_ROW_ART} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[10] != FP_VER_PREV:
        sys.exit(f"PRE-WRITE REFUSAL: {FP_ROW_ART} version {r[10]!r} != {FP_VER_PREV!r}")
    r[8] = str(os.path.getsize(f"{ROOT}/{FP}"))
    r[9] = common.sha256(f"{ROOT}/{FP}")
    r[10] = FP_VER_NEW
    r[11] = T
    r[12] = SESSION
    return out


def build_registry(ar0, T, blobs):
    """The registry face: the three deliverable bumps (0031/0033/0037 v5->v6,
    size/sha from the NEW bytes), the FP re-pin (v31->v32), and the self row
    (0050, v1, pinning this script's CURRENT bytes)."""
    out = [r[:] for r in ar0]
    # (row id, path, bump suffix) — all three rows bump v5 -> v6
    bump_rows = (
        ("ART-P07-0031", INTID_GO, BUMP_SUFFIX_0031),
        ("ART-P07-0033", MOD006_JSON, BUMP_SUFFIX_0033),
        ("ART-P07-0037", INTID_TEST_GO, BUMP_SUFFIX_0037),
    )
    for aid, rel, suffix in bump_rows:
        out = common.bump_in_place_row(out, aid, rel, T, blobs[rel], suffix,
                                       "5", SESSION, tag=f"bump-{aid}")
    out = bump_fp_row(out, T)
    out = common.append_registry_row(out, common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P07-0049"), tag="reg-0050")
    return out


# --------------------------- delivered-plane checks ---------------------------

def deliverable_findings(post):
    """The delivered Go/mapping face. `post=False` runs the PRE-round checks
    (MOD-006.json still at the 46-mapping state — the B26 mappings land
    in-transaction; the Go files already carry the delivery bytes);
    `post=True` re-runs everything including the in-transaction MOD-006/MT
    state (used by --verify so a regression cannot slip past)."""
    out = []
    itext = open(f"{ROOT}/{INTID_GO}", encoding="utf-8").read()
    nfunc = len(re.findall(r"^func [A-Z]", itext, re.M))
    if nfunc != 74:
        out.append(f"intid.go: {nfunc} exported function declarations != 74")
    if itext.count("return int(v.(int64))") != 28:
        out.append("intid.go: int(v.(int64)) occurrences != 28")
    if "return v.(int64)" in itext:
        out.append("intid.go: a bare return v.(int64) survived (must be int(...))")
    if itext.count('c.Get("') != 74:
        out.append(f"intid.go: c.Get(<literal>) count {itext.count('c.Get(\"')} != 74")
    if itext.count('c.Get("mm_api_do_prcess_cost")') != 1 \
            or "原源码拼写错误" not in itext:
        out.append("intid.go: the original-typo key mm_api_do_prcess_cost "
                   "code/header form drifted")
    for fid, name, key, _va, _klen, _line, _ie, _callers in B26_MEMBERS:
        if f"func {name}(c gin_core.Context) int {{\n" not in itext:
            out.append(f"intid.go: {name} declaration missing")
        if f'Reconstruction of {fid} (P06-B15)' not in itext:
            out.append(f"intid.go: the {fid} header comment missing")
        if itext.count(f'c.Get("{key}")') != 1:
            out.append(f"intid.go: key {key!r} Get-site count != 1")
    if "累计 74/88" not in itext or "0xf3a700 B26 批 28 例" not in itext:
        out.append("intid.go: the file-header B26 markers missing")
    # the B25 face intact
    if "s, _ := v.(string)" in itext:
        out.append("intid.go: the comma-ok form survives (the R3P erratum unapplied)")
    if "return v.(string)" not in itext or "return v.(bool)" not in itext \
            or "return v.(int)" not in itext:
        out.append("intid.go: the B25 single-value assertion forms missing")
    m6 = json.load(open(f"{ROOT}/{MOD006_JSON}", encoding="utf-8"))
    ttext = open(f"{ROOT}/{INTID_TEST_GO}", encoding="utf-8").read()
    if not post:
        # PRE-round: MOD-006.json still at the 46-mapping state, MT rec 46 —
        # the B26 mappings/rec land inside the transaction
        if m6.get("summary") != {"total": 88, "implemented": 46, "placeholder": 0}:
            out.append(f"MOD-006 summary drift {m6.get('summary')!r} (pre-round 46/88)")
        ms = m6.get("mappings", [])
        if len(ms) != 46:
            out.append(f"MOD-006 mappings drifted (pre-round expected 46, got {len(ms)})")
        if any(m.get("function_id") in set(B26_FIDS) for m in ms):
            out.append("MOD-006: a B26 mapping already present pre-round (target spent)")
        if "B26 放量批续建" in (m6.get("partial_delivery_note") or ""):
            out.append("MOD-006: the partial-delivery note already carries the B26 continuation")
    else:
        if m6.get("summary") != {"total": 88, "implemented": 74, "placeholder": 0}:
            out.append(f"MOD-006 summary drift {m6.get('summary')!r}")
        ms = m6.get("mappings", [])
        if len(ms) != 74:
            out.append(f"MOD-006 mappings drifted (expected 74, got {len(ms)})")
        byfid = {m.get("function_id"): m for m in ms}
        for fid, name, key, va, klen, line, _ie, _callers in B26_MEMBERS:
            m = byfid.get(fid)
            if m is None:
                out.append(f"MOD-006: the {fid} mapping missing")
                continue
            if m.get("symbol") != f"app/internal/pkg/intid.{name}" \
                    or m.get("r_state") != "R06" \
                    or m.get("source_position") != f"intid.go:{line} (DWARF)" \
                    or m.get("placeholder") is not None:
                out.append(f"MOD-006: the {fid} mapping fields drifted")
            if not any(key in e for e in m.get("evidence", [])):
                out.append(f"MOD-006: the {fid} mapping evidence lacks the key")
        if "B26 放量批续建" not in (m6.get("partial_delivery_note") or ""):
            out.append("MOD-006: the partial-delivery note lacks the B26 continuation")
    if "func TestHttpCodeInt(" not in ttext:
        out.append(f"{INTID_TEST_GO}: the B25 divergence test TestHttpCodeInt missing")
    m64 = re.search(r"\tint64Cases := \[\]struct \{.*?\n\t\}\n", ttext, re.S)
    if m64 is None:
        out.append(f"{INTID_TEST_GO}: the int64Cases table missing")
    else:
        rows = re.findall(r'^\t\t\{"([A-Za-z]+)", "([^"]+)", ([A-Za-z]+)\},$', m64.group(0), re.M)
        if len(rows) != 28:
            out.append(f"int64Cases: {len(rows)} rows != 28")
        want = [(name, key, name) for _f, name, key, _va, _k, _l, _i, _c in B26_MEMBERS]
        if rows != want:
            out.append("int64Cases: the (name,key,fn) rows drifted from the report facts")
    if "int64(42)" not in ttext:
        out.append("int64Cases: the int64(42) positive-value form missing")
    if "cumulative 74/88" not in ttext:
        out.append(f"{INTID_TEST_GO}: the header cumulative marker missing")
    # three-way reconciliation: mapping summary == MT rec == source count
    mt = common.read_csv(f"{ROOT}/{MT}")
    _mtd = {x[0]: x for x in mt[1:]}
    want_rec = "74" if post else MT_M6_PRE
    if _mtd.get("MOD-006", [""] * 14)[6] != want_rec:
        out.append(f"three-way: module_tasks MOD-006 rec != {want_rec}")
    if int(_mtd["MOD-006"][6]) != m6["summary"]["implemented"] != nfunc:
        out.append("three-way: implemented/rec/source-count mismatch")
    return out


# ------------------------------- production -----------------------------------

def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"R4B anchor {ANCHOR}")
    ar0 = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard (BEFORE all preconditions; keys on RECORD existence) ----
    hits = []
    if SELF_ART in byid:
        hits.append(f"artifact_registry: {SELF_ART} already present")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_R4B_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R4B paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R4B_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R4B paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    common.assert_cols(_vr0, 16, "validation_results(pre)")
    _spec_ids = {vid for vid, _n, _e, _a, _m in VR_ROWS_SPEC}
    if any(r and r[0] in _spec_ids for r in _vr0[1:]):
        hits.append("validation_results: VAL-P07-017..024 rows already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and V93_FOLLOW in _v2m[0][15]:
        hits.append(f"validation_results: {VAL002} v93 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    common.assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _r036_0 = byid.get(SNAP_ROW)
    if _r036_0 is not None and _r036_0[10] == SNAP_VER_NEW:
        hits.append(f"artifact_registry: {SNAP_ROW} already at v{SNAP_VER_NEW}")
    _it0g = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(_it0g, 17, "issue_tracker(guard)")
    _bt0g = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0g, 16, "batch_tasks(guard)")
    _b26b = [r for r in _bt0g[1:] if r and r[0] == BATCH]
    if _b26b and _b26b[0][10] == "COMPLETED":
        hits.append(f"batch_tasks: {BATCH} already COMPLETED")
    _pt0g = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0g, 15, "project_tasks(guard)")
    _b26p = [r for r in _pt0g[1:] if r and r[0] == BATCH]
    if _b26p and _b26p[0][6] == "COMPLETED":
        hits.append(f"project_tasks: {BATCH} already COMPLETED")
    for aid in ("ART-P07-0031", "ART-P07-0033", "ART-P07-0037"):
        _r = byid.get(aid)
        if _r is not None and _r[10] == "6":
            hits.append(f"artifact_registry: {aid} already at v6")
    if FP_ROW_ART in byid and byid[FP_ROW_ART][10] == FP_VER_NEW:
        hits.append(f"artifact_registry: {FP_ROW_ART} already at v{FP_VER_NEW}")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions (the post-R4A state with the out-of-band delivery face) ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != BATCH \
            or _ck0.get("current_module_id") != "MOD-006" \
            or _ck0.get("last_completed_task_id") != "P07-B25" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R4A state")
    if _ck0.get("last_session_id") != \
            (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R4B base")
    if _ck0.get("next_session_plan") != PREV_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if CK_R4B_PREFIX in _ck0.get("notes", "") \
            or CK_R4A_PREFIX not in _ck0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted")
    ids0 = list(_ck0.get("open_issue_ids") or [])
    if len(ids0) != 10 or any(i.startswith("ISSUE-P07-") for i in ids0):
        sys.exit(f"PRECONDITION REFUSAL: ck open_issue_ids drifted ({len(ids0)} ids)")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if MF_R4B_PREFIX in _mf0.get("notes", "") \
            or MF_R4A_PREFIX not in _mf0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail="
                 f"{(ar0[-1][0] if ar0 and ar0[-1] else None)!r}; expected "
                 f"{REG_ROWS_PRE} / {REG_TAIL_PREV})")
    # the TEN historical carriers + r4a/common/r3z: rows PINNED at their
    # terminals, reg==disk — the zero-touch assertion
    for aid, path, want_v, want_sfx in CARRIER_ZT:
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[12] != R3Z_SESSION \
                or not (r[13] or "").endswith(want_sfx) \
                or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk R3Z-terminal state (the zero-touch base)")
    for aid, path, want_session in ((REG_TAIL_PREV, R4A_SCRIPT, PREV_SESSION),
                                    ("ART-P07-0048", COMMON_REL, PREV_SESSION)):
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != "1" or r[6] != path or r[12] != want_session \
                or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v1 "
                     f"{want_session} reg==disk state")
    r34 = byid.get(R3M_ART)
    b34 = open(f"{ROOT}/{R3M_SCRIPT}", "rb").read()
    if r34 is None or r34[10] != "6" or r34[6] != R3M_SCRIPT \
            or r34[12] != R3X_SESSION \
            or not (r34[13] or "").endswith(R3M_PRE_TAIL) \
            or r34[9] != hashlib.sha256(b34).hexdigest() \
            or r34[8] != str(len(b34)):
        sys.exit(f"PRECONDITION REFUSAL: {R3M_ART} not at the frozen v6 "
                 "reg==disk state")
    if open(f"{ROOT}/{R3N_SCRIPT}", encoding="utf-8").read().count(
            "implemented=3/placeholder=0") != 1:
        sys.exit("PRECONDITION REFUSAL: the frozen r3n 3/3 FATAL message moved")
    for aid, rel in REWORK_ROWS:
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != "2" or r[6] != rel or r[12] != R3Y_SESSION \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v2 reg==disk "
                     "rework state")
    for rel in B25_PSEUDO:
        if not os.path.exists(f"{ROOT}/{rel}"):
            sys.exit(f"PRECONDITION REFUSAL: the B25 pseudocode {rel} missing")
    # the deliverable rows: 0033 (MOD-006.json, NOT yet written) reg==disk at
    # v5; 0031/0037 rows still at v5 (the OUT-OF-BAND face — their disks drift
    # BY DESIGN until this transaction bumps them)
    r33 = byid.get("ART-P07-0033")
    b33 = open(f"{ROOT}/{MOD006_JSON}", "rb").read()
    if r33 is None or r33[10] != "5" or r33[6] != MOD006_JSON \
            or r33[9] != hashlib.sha256(b33).hexdigest() \
            or r33[8] != str(len(b33)):
        sys.exit("PRECONDITION REFUSAL: ART-P07-0033 not at the v5 reg==disk state")
    for aid, rel in (("ART-P07-0031", INTID_GO), ("ART-P07-0037", INTID_TEST_GO)):
        r = byid.get(aid)
        if r is None or r[10] != "5" or r[6] != rel:
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v5 row state")
    _rfp = byid.get(FP_ROW_ART)
    if _rfp is None or _rfp[10] != FP_VER_PREV \
            or _rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or _rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"PRECONDITION REFUSAL: {FP_ROW_ART} not at the v{FP_VER_PREV} pin")
    # 036 v92 + the snapshot file
    _r036 = _r036_0
    if _r036 is None or _r036[10] != SNAP_VER_PREV \
            or not (_r036[13] or "").startswith("VAL-P06-002 验证记录（v92：") \
            or _r036[8] != str(os.path.getsize(f"{ROOT}/{SNAP}")) \
            or _r036[9] != common.sha256(f"{ROOT}/{SNAP}"):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v{SNAP_VER_PREV} pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE \
            or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] \
            or _r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(V92_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v92 tail state")
    if len(_it0g) - 1 != IT_ROWS or not _it0g or not _it0g[-1] \
            or _it0g[-1][0] != "ISSUE-P07-001" \
            or _it0g[-1][8] != "RESOLVED":
        sys.exit("PRECONDITION REFUSAL: issue_tracker drifted")
    if len(_vr0) - 1 != VR_ROWS_PRE or not _vr0 or not _vr0[-1] \
            or _vr0[-1][0] != VR_TAIL_PREV:
        sys.exit("PRECONDITION REFUSAL: validation_results tail drifted")
    ev = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(ev, 13, "evidence_registry(pre)")
    if len(ev) - 1 != EVREG_ROWS_PRE or not ev or not ev[-1] \
            or ev[-1][0] != EV_TAIL_PREV:
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    if len(_bt0g) - 1 != BT_ROWS_PRE or not _bt0g or not _bt0g[-1] \
            or _bt0g[-1][0] != BATCH or _bt0g[-1][10] != "IN_PROGRESS" \
            or _bt0g[-1][9] != "" or _bt0g[-1][11] != PREV_SESSION \
            or not _bt0g[-1][15].endswith(B26_BT_OPEN_TAIL):
        sys.exit("PRECONDITION REFUSAL: batch_tasks not at the B26 opening state")
    if len(_pt0g) - 1 != PT_ROWS_PRE or not _pt0g or not _pt0g[-1] \
            or _pt0g[-1][0] != BATCH or _pt0g[-1][6] != "IN_PROGRESS" \
            or _pt0g[-1][13] != "" or _pt0g[-1][12] != ANCHOR \
            or not _pt0g[-1][14].endswith(B26_PT_OPEN_TAIL):
        sys.exit("PRECONDITION REFUSAL: project_tasks not at the B26 opening state")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != PREV_SESSION:
        sys.exit(f"PRECONDITION REFUSAL: session_history rows/tail drifted")
    _fp0 = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(_fp0, 15, "function_progress(pre)")
    if sum(1 for x in _fp0[1:] if x[2] == "R06_IMPLEMENTED") != FP_R06_PRE:
        sys.exit("PRECONDITION REFUSAL: function_progress R06 count drifted")
    _mt0 = common.read_csv(f"{ROOT}/{MT}")
    common.assert_cols(_mt0, 14, "module_tasks(pre)")
    _mtd = {x[0]: x for x in _mt0[1:]}
    for mid, nrec in (("MOD-006", MT_M6_PRE), ("MOD-008", "5")):
        x = _mtd.get(mid)
        if x is None or x[6] != nrec or x[9] != "IN_PROGRESS":
            sys.exit(f"PRECONDITION REFUSAL: module_tasks {mid} not at the "
                     f"rec={nrec}/IN_PROGRESS state")
    f = deliverable_findings(post=False)
    if f:
        sys.exit("PRECONDITION REFUSAL: deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    # the pre-round bare validator: the drift set must be EXACTLY the
    # out-of-band delivery face (intid.go/intid_test.go were written ahead;
    # MOD-006.json is in-transaction so it carries no drift)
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
    want_drift = {"ART-P07-0031", "ART-P07-0037"}
    got_drift = {d.get("artifact_id") for d in (_vres.get("drift") or [])}
    if got_drift != want_drift or len(_vres.get("drift") or []) != 2 \
            or _vres.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: pre-R4B bare validator drift "
                 f"{sorted(got_drift)!r} != the out-of-band face "
                 f"{sorted(want_drift)!r} / missing {_vres.get('missing')!r}")
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/app"],
                       capture_output=True, text=True)
    if r.returncode != 0 or r.stdout.strip():
        sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean: {r.stdout.strip()[:200]}")

    # ---- dry-run: build everything read-only, refuse before any write ----
    m6_new = build_mod006_v6(open(f"{ROOT}/{MOD006_JSON}", encoding="utf-8").read())
    new_fp = build_fp(_fp0, T)
    new_mt = build_mt(_mt0)
    new_bt = build_bt_close(_bt0g)
    new_pt = build_pt_close(_pt0g, T)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)
    blobs = {INTID_GO: open(f"{ROOT}/{INTID_GO}", encoding="utf-8").read(),
             MOD006_JSON: m6_new,
             INTID_TEST_GO: open(f"{ROOT}/{INTID_TEST_GO}", encoding="utf-8").read()}
    new_ar = build_registry(ar0, T, blobs)
    final_rows = len(new_ar) - 1
    if final_rows != FINAL_ROWS:
        sys.exit(f"DRY-RUN FAIL: final rows {final_rows} != {FINAL_ROWS}")
    # §12 scan over this round's changed face + all new record texts
    common.scan_new_files("production", [os.path.abspath(__file__),
                                         f"{ROOT}/{INTID_GO}",
                                         f"{ROOT}/{INTID_TEST_GO}"],
                          extra_exclude=(BINARY_ID.split(":")[1],))
    common.scan_new_record_texts(
        CK_R4B_NOTE.replace("{T}", T), MF_R4B_NOTE.replace("{T}", T),
        SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T), SH_ROW_NOTES.replace("{T}", T),
        SH_ROW_ARTS, R4B_CK_NEXT_PLAN, V93_FOLLOW, SNAP93_DESC, SELF_DESC,
        BT_CLOSE_NOTE, PT_CLOSE_NOTE, FP_B26_NOTE, MOD006_NOTE_APPEND,
        BUMP_SUFFIX_0031, BUMP_SUFFIX_0033, BUMP_SUFFIX_0037,
        *(x[1] + x[2] + x[3] for x in VR_ROWS_SPEC))

    # ============ Transaction: everything inside one envelope ============
    plane = [REG, SNAP, VR, IT, SH, CK, MF, BT, PT, FP, MT,
             "AGENTS.md", EVREG, INTID_GO, INTID_TEST_GO, MOD006_JSON,
             LOG_GO, MOD008_JSON, "reconstruction/go.mod",
             R4A_SCRIPT, COMMON_REL,
             R3Y_SCRIPT, R3X_SCRIPT, R3W_SCRIPT, R3V_SCRIPT, R3U_SCRIPT,
             R3T_SCRIPT, R3S_SCRIPT, R3R_SCRIPT, R3P_SCRIPT, R3O_SCRIPT,
             R3Z_SCRIPT, R3M_SCRIPT, R3N_SCRIPT] \
        + [rel for _aid, rel in REWORK_ROWS] \
        + list(B25_PSEUDO)
    plane = sorted(set(f"{ROOT}/{x}" for x in plane))
    states = common.save_states(plane)
    try:
        common.atomic_write(f"{ROOT}/{VR}", common.rows_to_bytes(new_vr))
        common.assert_cols(common.read_csv(f"{ROOT}/{VR}"), 16,
                           "validation_results(final)")
        common.atomic_write(f"{ROOT}/{CK}", common.dump_json_nl(new_ck))
        common.atomic_write(f"{ROOT}/{MF}", common.dump_json_nl(new_mf))
        common.atomic_write(f"{ROOT}/{SH}", common.rows_to_bytes(new_sh))
        common.assert_cols(common.read_csv(f"{ROOT}/{SH}"), 14,
                           "session_history(final)")
        common.atomic_write(f"{ROOT}/{BT}", common.rows_to_bytes(new_bt))
        common.assert_cols(common.read_csv(f"{ROOT}/{BT}"), 16,
                           "batch_tasks(final)")
        common.atomic_write(f"{ROOT}/{PT}", common.rows_to_bytes(new_pt))
        common.assert_cols(common.read_csv(f"{ROOT}/{PT}"), 15,
                           "project_tasks(final)")
        common.atomic_write(f"{ROOT}/{FP}", common.rows_to_bytes(new_fp))
        common.assert_cols(common.read_csv(f"{ROOT}/{FP}"), 15,
                           "function_progress(final)")
        common.atomic_write(f"{ROOT}/{MT}", common.rows_to_bytes(new_mt))
        common.assert_cols(common.read_csv(f"{ROOT}/{MT}"), 14,
                           "module_tasks(final)")
        common.atomic_write(f"{ROOT}/{MOD006_JSON}",
                            blobs[MOD006_JSON].encode("utf-8"))

        # ---- the registry: deliverable bumps + FP re-pin + the self row ----
        # REBUILT here (not reusing the dry-run object): bump_fp_row pins the
        # FP size/sha FROM DISK, which only holds the new bytes after the
        # atomic_write above.
        new_ar = build_registry(ar0, T, blobs)
        if len(new_ar) - 1 != FINAL_ROWS:
            sys.exit(f"FATAL: final registry rows {len(new_ar) - 1} != {FINAL_ROWS}")
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")

        # ---- snapshot regeneration + the 036 bump ----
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
        common.snapshot_gate(proc.returncode, f"{ROOT}/{SNAP}", final_rows, T)
        _b = {x[0]: x for x in new_ar[1:]}
        r36 = _b[SNAP_ROW]
        assert r36[10] == SNAP_VER_PREV, r36[10]
        r36[8] = str(os.path.getsize(f"{ROOT}/{SNAP}"))
        r36[9] = common.sha256(f"{ROOT}/{SNAP}")
        r36[10] = SNAP_VER_NEW
        r36[11] = T
        r36[12] = SESSION
        r36[13] = SNAP93_DESC
        r36[14] = "VERIFIED"
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")

        # ---- 盘面重算: every pin must match the on-disk bytes ----
        _arf = common.read_csv(f"{ROOT}/{REG}")
        _b = {x[0]: x for x in _arf[1:]}
        for aid, rel in ((SELF_ART, SCRIPT_REL), ("ART-P07-0031", INTID_GO),
                         ("ART-P07-0033", MOD006_JSON),
                         ("ART-P07-0037", INTID_TEST_GO)):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: the bumped {aid} pin does not match the "
                         "on-disk bytes (盘面重算 mismatch)")
        if _b[FP_ROW_ART][9] != common.sha256(f"{ROOT}/{FP}") \
                or _b[FP_ROW_ART][8] != str(os.path.getsize(f"{ROOT}/{FP}")):
            sys.exit(f"FATAL: the bumped {FP_ROW_ART} pin does not match the "
                     "on-disk FP bytes (盘面重算 mismatch)")
        if _b[SNAP_ROW][9] != common.sha256(f"{ROOT}/{SNAP}") \
                or _b[SNAP_ROW][8] != str(os.path.getsize(f"{ROOT}/{SNAP}")):
            sys.exit(f"FATAL: the bumped {SNAP_ROW} pin does not match the "
                     "on-disk snapshot (盘面重算 mismatch)")
        for aid, path, _v, _s in CARRIER_ZT:
            if _b[aid][9] != common.sha256(f"{ROOT}/{path}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{path}")):
                sys.exit(f"FATAL: the zero-touch carrier {aid} drifted "
                         "(盘面重算 mismatch)")
        if _b[R3M_ART][9] != common.sha256(f"{ROOT}/{R3M_SCRIPT}"):
            sys.exit("FATAL: the frozen 0034 pin moved (zero-touch violated)")

        # ---- zero-touch integrity over the whole plane ----
        common.assert_zero_touch(
            states, [f"{ROOT}/{x}" for x in
                     ("AGENTS.md", EVREG, IT, LOG_GO, MOD008_JSON,
                      "reconstruction/go.mod",
                      R4A_SCRIPT, COMMON_REL,
                      R3Y_SCRIPT, R3X_SCRIPT, R3W_SCRIPT, R3V_SCRIPT,
                      R3U_SCRIPT, R3T_SCRIPT, R3S_SCRIPT, R3R_SCRIPT,
                      R3P_SCRIPT, R3O_SCRIPT, R3Z_SCRIPT, R3M_SCRIPT,
                      R3N_SCRIPT)
                     + tuple(rel for _a, rel in REWORK_ROWS)
                     + B25_PSEUDO])
        # the FP file: pre-round rows byte-preserved EXCEPT the 28 B26 rows
        # (the build_fp semantics) — assert via row identity
        _fp_now = common.read_csv(f"{ROOT}/{FP}")
        if len(_fp_now) != len(_fp0):
            sys.exit("FATAL: function_progress row count drifted")
        for a, b in zip(_fp0, _fp_now):
            if a[0] in set(B26_FIDS):
                continue
            if a != b:
                sys.exit(f"FATAL: ZERO-TOUCH violated: function_progress "
                         f"non-B26 row {a[0]} modified")
        # the IT file: byte-identical (zero-touch)
        if common.read_csv(f"{ROOT}/{IT}") != [r[:] for r in _it0g]:
            sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker rows modified")
        # the BT/PT files: only the B26 rows move (in place)
        if common.read_csv(f"{ROOT}/{BT}")[:BT_ROWS_PRE - 1] != \
                [r[:] for r in _bt0g[:BT_ROWS_PRE - 1]]:
            sys.exit("FATAL: ZERO-TOUCH violated: batch_tasks pre-B26 rows modified")
        if common.read_csv(f"{ROOT}/{PT}")[:PT_ROWS_PRE - 1] != \
                [r[:] for r in _pt0g[:PT_ROWS_PRE - 1]]:
            sys.exit("FATAL: ZERO-TOUCH violated: project_tasks pre-B26 rows modified")
        # SH stays append-only (a byte prefix); VR's pre-round rows are
        # byte-preserved EXCEPT the VAL-P06-002 row (the v93 follow update)
        if not common.snapshot_prefix(states, f"{ROOT}/{SH}"):
            sys.exit("FATAL: ZERO-TOUCH violated: session_history pre-round "
                     "rows modified")
        _vr_now = common.read_csv(f"{ROOT}/{VR}")
        _i_v2 = common.find_row(_vr0, 0, VAL002, "zt-vr")
        if len(_vr_now) != len(_vr0) + len(VR_ROWS_SPEC):
            sys.exit("FATAL: validation_results row count drifted")
        for _j, (_a, _b2) in enumerate(zip(_vr0, _vr_now)):
            if _j != _i_v2 and _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results "
                         "pre-round rows modified")

        # ---- POST-WRITE TERMINAL GATE: strictly sequential ----
        # common self-test -> r4b self-test -> r4b verify -> bare -> gofmt.
        # --test-refusal NEVER concurrent (it runs post-closure, alone).
        for path, args, marker, vid in (
                (f"{ROOT}/{COMMON_REL}", ("--self-test",), "SELF-TEST PASS",
                 "VAL-P07-017"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS",
                 "VAL-P07-018"),
                (os.path.abspath(__file__), ("--verify",), "R4B VERIFY PASS",
                 "VAL-P07-020")):
            v = subprocess.run([sys.executable, "-I", path] + list(args),
                               capture_output=True, text=True, timeout=3600)
            _vout = v.stdout + v.stderr
            if v.returncode != 0 or marker not in _vout:
                sys.exit(f"FATAL: terminal gate failed at {os.path.basename(path)} "
                         f"{' '.join(args)} (rc={v.returncode}, VR row {vid}); "
                         f"rolling back all files\n{_vout[-1200:]}")
        g = subprocess.run([sys.executable, "-I",
                            f"{ROOT}/automation/validators/p06_validate_registry.py"],
                           capture_output=True, text=True, timeout=3600)
        if g.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (bare validator rc="
                     f"{g.returncode}, VR row VAL-P07-021); rolling back all "
                     f"files\ngave: {g.stdout[-400:]}")
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/app"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"FATAL: terminal gate failed (gofmt -l not clean, VR row "
                     f"VAL-P07-022); rolling back all files\n"
                     f"{r.stdout.strip()[:200]}")
    except BaseException:
        common.rollback(states)
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY
    print("OK P07-B26 B26 delivery written with anchor " + T)
    print(f"  the 28 int64 assertion family members delivered R01 -> R06 "
          f"(23 Cost + 5 MMApi; descriptor 0xf3a700, DWARF int, assert-then-"
          f"same-width int; keys 28/28 from the reports' key@coordinate lines "
          f"with the mm_api_do_prcess_cost original typo preserved; the "
          f"zero-divergence sweep CLEAN: all 28 return 0 on all three missing "
          f"paths); intid.go 74 functions (0031 v6), intid_test.go int64Cases "
          f"28 rows (0037 v6); MOD-006.json 74 mappings in-transaction, "
          f"summary implemented=74/88 (0033 v6); FP R06 87 -> 115 "
          f"({FP_ROW_ART} v32); MT MOD-006 rec 74 (three-way "
          f"implemented==rec==source-count==74); BT/PT P07-B26 closed IN "
          f"PLACE (COMPLETED, actual=1, S-20261207-036/037); the ck delivery "
          f"pointer flipped to P07-B26, the batch pointer kept, "
          f"last_session_id={SESSION} (== the session_history tail "
          f"{SH_ROWS_FINAL} rows); the self row {SELF_ART} (registry "
          f"{FINAL_ROWS} rows tail {SELF_ART}, v1, reg==disk, importing "
          f"p07_register_common); 036 v{SNAP_VER_NEW} ({FINAL_ROWS} rows "
          f"PASS 0 drift, gate-validated); the historical carriers 0036..0049 "
          f"byte-untouched and NOT bumped; gofmt -l zero output; the tests "
          f"NOT claimed to have run (compile R07/P09, go build BLOCKED — "
          f"go.sum + DEP-082); the terminal gate ran sequentially INSIDE the "
          f"envelope: common --self-test -> r4b --self-test -> r4b --verify "
          f"-> the bare validator -> gofmt, every rc and VR marker checked")


# --------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the R4B terminal state "
                 f"(rows={len(ar) - 1}, tail="
                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "
                 f"{FINAL_ROWS} / {SELF_ART})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    if self_row is None or self_row[10] != "1" or self_row[12] != SESSION \
            or self_row[6] != SCRIPT_REL \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} "
                 "reg==disk state")
    for aid, rel, want_sfx in (("ART-P07-0031", INTID_GO, BUMP_SUFFIX_0031),
                               ("ART-P07-0033", MOD006_JSON, BUMP_SUFFIX_0033),
                               ("ART-P07-0037", INTID_TEST_GO, BUMP_SUFFIX_0037)):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != "6" or r[12] != SESSION or r[6] != rel \
                or not (r[13] or "").endswith(want_sfx) \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v6 {SESSION} reg==disk state")
    rfp = byid.get(FP_ROW_ART)
    if rfp is None or rfp[10] != FP_VER_NEW or rfp[12] != SESSION \
            or rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v{FP_VER_NEW} "
                 "reg==disk pin of function_progress.csv")
    # the TEN historical carriers + r4a/common/r3z: rows STILL at their
    # terminal states, reg==disk — zero-touch holds AFTER the round too
    for aid, path, want_v, want_sfx in CARRIER_ZT:
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[12] != R3Z_SESSION \
                or r[6] != path \
                or not r[13].endswith(want_sfx) \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the frozen v{want_v} "
                     f"{R3Z_SESSION} reg==disk state (zero-touch violated)")
    for aid, path, want_session in ((REG_TAIL_PREV, R4A_SCRIPT, PREV_SESSION),
                                    ("ART-P07-0048", COMMON_REL, PREV_SESSION)):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != "1" or r[12] != want_session or r[6] != path \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the frozen v1 state "
                     "(zero-touch violated)")
    r34 = byid.get(R3M_ART)
    b34 = open(f"{ROOT}/{R3M_SCRIPT}", "rb").read()
    if r34 is None or r34[10] != "6" or r34[12] != R3X_SESSION \
            or r34[6] != R3M_SCRIPT \
            or not r34[13].endswith(R3M_PRE_TAIL) \
            or r34[9] != hashlib.sha256(b34).hexdigest() \
            or r34[8] != str(len(b34)):
        sys.exit(f"VERIFY FAIL: {R3M_ART} not at the frozen v6 state")
    if open(f"{ROOT}/{R3N_SCRIPT}", encoding="utf-8").read().count(
            "implemented=3/placeholder=0") != 1:
        sys.exit("VERIFY FAIL: the frozen r3n 3/3 FATAL message moved")
    for aid, rel in REWORK_ROWS:
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != "2" or r[6] != rel or r[12] != R3Y_SESSION \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the frozen v2 rework state")
    f = deliverable_findings(post=True)
    if f:
        sys.exit("VERIFY FAIL: deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP93_DESC:
        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")
    if r36[8] != str(os.path.getsize(snap_path)) \
            or r36[9] != common.sha256(snap_path):
        sys.exit("VERIFY FAIL: 036 does not pin the on-disk snapshot")
    snap = json.load(open(snap_path, encoding="utf-8"))
    if snap.get("rows_total") != FINAL_ROWS or snap.get("result") != "PASS" \
            or snap.get("drift") != [] or snap.get("missing") != []:
        sys.exit("VERIFY FAIL: snapshot state drifted")
    ck = json.load(open(f"{ROOT}/{CK}"))
    sh = common.read_csv(f"{ROOT}/{SH}")
    if ck.get("last_session_id") != SESSION or not sh or not sh[-1] \
            or sh[-1][0] != SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R4B_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("last_completed_task_id") != BATCH:
        sys.exit(f"VERIFY FAIL: checkpoint last_completed_task_id must be "
                 f"{BATCH} (the delivery-round flip)")
    if ck.get("current_batch_id") != BATCH \
            or ck.get("current_module_id") != "MOD-006":
        sys.exit("VERIFY FAIL: checkpoint batch/module pointers must stay "
                 f"{BATCH}/MOD-006")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    ids = list(ck.get("open_issue_ids") or [])
    if len(ids) != 10 or any(i.startswith("ISSUE-P07-") for i in ids):
        sys.exit(f"VERIFY FAIL: ck open_issue_ids drifted ({len(ids)} ids)")
    if CK_R4B_PREFIX not in ck.get("notes", "") \
            or CK_R4A_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    s37 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s37) != 1 or s37[0][4] != TASK \
            or s37[0][3] != "P07" or s37[0][1] != "2026-12-07" \
            or s37[0][8] != "28":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    s36 = [x for x in sh[1:] if x and x[0] == PREV_SESSION]
    if len(s36) != 1 or s36[0][4] != TASK \
            or s36[0][8] != "0":
        sys.exit(f"VERIFY FAIL: the {PREV_SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != "
                 f"{SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_OK \
            or MF_R4B_PREFIX not in mf.get("notes", "") \
            or MF_R4A_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/R4B paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    _v2 = [x for x in vr[1:] if x and x[0] == VAL002]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(V93_FOLLOW) \
            or V92_FOLLOW not in _v2[0][15]:
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v93 follow state")
    _v7 = [x for x in vr[1:] if x and x[0].startswith("VAL-P07-")]
    _spec = [vid for vid, _n, _e, _a, _m in VR_ROWS_SPEC]
    _n = len(_spec)
    if ([x[0] for x in _v7[-_n:]] != _spec
            or any(x[10] != "PASS" or x[14] != r36[11] for x in _v7[-_n:])):
        sys.exit("VERIFY FAIL: the VAL-P07-017..024 rows missing/not-PASS/"
                 "executed_at drifted")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P07-001" or it[-1][8] != "RESOLVED":
        sys.exit("VERIFY FAIL: issue_tracker drifted (zero-touch)")
    ev = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_PRE or not ev or not ev[-1] \
            or ev[-1][0] != EV_TAIL_PREV:
        sys.exit("VERIFY FAIL: evidence_registry drifted")
    bt = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(bt, 16, "batch_tasks(verify)")
    if len(bt) - 1 != BT_ROWS_PRE or not bt or not bt[-1] \
            or bt[-1][0] != BATCH or bt[-1][10] != "COMPLETED" \
            or bt[-1][9] != "1" or bt[-1][11] != "S-20261207-036/037" \
            or not bt[-1][15].endswith(BT_CLOSE_NOTE):
        sys.exit("VERIFY FAIL: batch_tasks not at the B26 COMPLETED closure state")
    pt = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(pt, 15, "project_tasks(verify)")
    if len(pt) - 1 != PT_ROWS_PRE or not pt or not pt[-1] \
            or pt[-1][0] != BATCH or pt[-1][6] != "COMPLETED" \
            or pt[-1][13] != ANCHOR \
            or not pt[-1][14].endswith(PT_CLOSE_NOTE):
        sys.exit("VERIFY FAIL: project_tasks not at the B26 COMPLETED closure state")
    fp = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(fp, 15, "function_progress(verify)")
    n06 = sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED")
    if n06 != FP_R06_NEW:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != {FP_R06_NEW}")
    _fd = {x[0]: x for x in fp[1:]}
    for fid in B26_FIDS:
        r = _fd.get(fid)
        if r is None or r[1] != "F06_SEMANTIC_ANALYZED" \
                or r[2] != "R06_IMPLEMENTED" or r[10] != SESSION \
                or r[11] != ANCHOR \
                or not r[13].endswith(";ART-P07-0031;ART-P07-0033") \
                or not r[14].endswith(FP_B26_NOTE):
            sys.exit(f"VERIFY FAIL: the {fid} FP row not at the R06 delivery state")
    mt = common.read_csv(f"{ROOT}/{MT}")
    common.assert_cols(mt, 14, "module_tasks(verify)")
    _mtd = {x[0]: x for x in mt[1:]}
    if _mtd.get("MOD-006", [""] * 14)[6] != MT_M6_NEW \
            or _mtd.get("MOD-006", [""] * 14)[9] != "IN_PROGRESS" \
            or not _mtd["MOD-006"][13].endswith(MOD006_NOTE_APPEND) \
            or _mtd.get("MOD-008", [""] * 14)[6] != "5":
        sys.exit("VERIFY FAIL: module_tasks MOD-006/008 recon counts drifted")
    common.scan_new_files("VERIFY", [os.path.abspath(__file__),
                                     f"{ROOT}/{INTID_GO}",
                                     f"{ROOT}/{INTID_TEST_GO}"],
                          extra_exclude=(BINARY_ID.split(":")[1],))
    # 验证链深度开关（AGENTS §12.1）：shallow（默认）不向下 spawn，终态由上方
    # reg==disk SHA256 断言链+裸验证器全表钉扎；full 的前驱列表自 R4A 起恒空。
    if not VERIFY_SHALLOW:
        for path, marker in VERIFY_PREDECESSORS:
            v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                                "--verify"], capture_output=True, text=True)
            if v.returncode != 0 or marker not in (v.stdout + v.stderr):
                sys.exit(f"VERIFY FAIL: {path} --verify rc={v.returncode}")
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: bare validator rc={g.returncode}: {g.stdout[-300:]}")
    print(f"R4B VERIFY PASS: the B26 int64 assertion family delivered — 28 "
          f"functions R01 -> R06 (23 Cost + 5 MMApi; descriptor 0xf3a700, "
          f"DWARF int, assert-then-same-width int; keys 28/28 report-forensic "
          f"with mm_api_do_prcess_cost preserved; zero-divergence sweep "
          f"CLEAN); intid.go 74 functions ({SELF_ART} self row v1 reg==disk, "
          f"0031 v6; three-way implemented==rec==source-count==74); MOD-006 "
          f"74 mappings (0033 v6); FP R06 {FP_R06_NEW} ({FP_ROW_ART} "
          f"v{FP_VER_NEW}); intid_test.go int64Cases 28 rows (0037 v6); "
          f"BT/PT P07-B26 COMPLETED actual=1; the ck delivery pointer "
          f"P07-B26, batch kept, pointer {SESSION} == the session_history "
          f"tail ({SH_ROWS_FINAL} rows); 036 v{SNAP_VER_NEW} ({FINAL_ROWS} "
          f"rows PASS 0 drift); the historical carriers 0036..0049 "
          f"byte-untouched and NOT bumped (0034 frozen v6 re-audited; the "
          f"full-depth predecessor list is EMPTY per AGENTS sec.12.1); "
          f"gofmt -l zero output; the tests NOT claimed to have run (compile "
          f"R07/P09, go build BLOCKED — go.sum + DEP-082, recorded not "
          f"claimed); bare validator 0 drift against {ROOT}")


# ------------------------------ refusal drill --------------------------------

def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R4B records; every
    run leaves all files byte-unchanged. NEVER concurrent with verify/
    self-test (strictly sequential)."""
    def _snapshot():
        files = [REG, SNAP, VR, IT, SH, CK, MF, BT, PT, FP, MT, EVREG,
                 INTID_GO, INTID_TEST_GO, MOD006_JSON, LOG_GO, MOD008_JSON,
                 COMMON_REL, R4A_SCRIPT, R3Z_SCRIPT, R3M_SCRIPT, R3N_SCRIPT]
        return {f"{ROOT}/{x}": open(f"{ROOT}/{x}", "rb").read() for x in files}

    def _check(pre, label):
        for x, b in pre.items():
            assert open(x, "rb").read() == b, \
                f"REFUSAL DRILL FAIL: {label} modified {x}"

    pre = _snapshot()
    # (a) a pre-registered self row
    rows = common.read_csv(f"{ROOT}/{REG}")
    blob = open(os.path.abspath(__file__), "rb").read()
    rows.append([SELF_ART, TASK, BATCH, "", "", "REGISTRATION_SCRIPT",
                 SCRIPT_REL, "PYTHON", str(len(blob)),
                 hashlib.sha256(blob).hexdigest(), "1", T, SESSION,
                 "seed", "VERIFIED", ""])
    common.write_csv(f"{ROOT}/{REG}", rows)
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr \
        and SELF_ART in r.stderr, f"REFUSAL-a FAIL: {r.stderr[-300:]}"
    common.atomic_write(f"{ROOT}/{REG}", pre[f"{ROOT}/{REG}"])
    _check(pre, "a")
    # (b) a pre-present R4B checkpoint paragraph
    ck = json.load(open(f"{ROOT}/{CK}"))
    ck["notes"] += CK_R4B_NOTE.replace("{T}", T)
    open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
        json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-b FAIL: {r.stderr[-300:]}"
    common.atomic_write(f"{ROOT}/{CK}", pre[f"{ROOT}/{CK}"])
    _check(pre, "b")
    # (c) a pre-present R4B manifest paragraph
    mf = json.load(open(f"{ROOT}/{MF}"))
    mf["notes"] += MF_R4B_NOTE.replace("{T}", T)
    open(f"{ROOT}/{MF}", "w", encoding="utf-8").write(
        json.dumps(mf, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-c FAIL: {r.stderr[-300:]}"
    common.atomic_write(f"{ROOT}/{MF}", pre[f"{ROOT}/{MF}"])
    _check(pre, "c")
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R4B "
          "checkpoint paragraph / pre-present R4B manifest paragraph -> "
          "ONE-SHOT GUARD refusals; every drill left the plane "
          "byte-unchanged")


# -------------------------------- self-test ----------------------------------

def run_self_test():
    _t = ANCHOR
    # builders on synthetic rows (positive + spent/duplicate negatives)
    _fp = [["h"] * 15]
    for fid in B26_FIDS:
        _fp.append([fid, "F06_SEMANTIC_ANALYZED", "R01_SOURCE_IDENTIFIED",
                    "", "", "", "", "", "", "ANALYSIS_VERIFIED",
                    "S-20261130-004", "2026-11-30T04:35:34Z", "",
                    f"ART-P06-2128;ART-P06-2129;ART-P06-2130;ART-P06-2131;ART-P06-2132",
                    "P06-B15 tail" + FP_PRE_TAIL])
    _fp2 = build_fp(_fp, _t)
    assert _fp2[1][2] == "R06_IMPLEMENTED" and _fp2[1][10] == SESSION \
        and _fp2[1][11] == _t \
        and _fp2[1][13].endswith(";ART-P07-0031;ART-P07-0033") \
        and _fp2[1][14].endswith(FP_B26_NOTE) \
        and _fp2[1][1] == "F06_SEMANTIC_ANALYZED"
    assert sum(1 for r in _fp2[1:] if r[2] == "R06_IMPLEMENTED") == 28
    try:
        build_fp(_fp2, _t)
        sys.exit("SELF-TEST FAIL: the spent FP build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = [r[:] for r in _fp]
    _bad[1][2] = "R06_IMPLEMENTED"
    try:
        build_fp(_bad, _t)
        sys.exit("SELF-TEST FAIL: the drifted FP row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _mt = [["h"] * 14,
           ["MOD-006", "n", "d", "e", "88", "88", MT_M6_PRE, "0", "P1",
            "IN_PROGRESS", "", "", "acc", "notes tail" + MT_PRE_TAIL],
           ["MOD-008", "n", "d", "e", "5", "5", "5", "0", "P1",
            "IN_PROGRESS", "", "", "acc", "n"]]
    _mt2 = build_mt(_mt)
    assert _mt2[1][6] == MT_M6_NEW and _mt2[1][13].endswith(MOD006_NOTE_APPEND)
    try:
        build_mt(_mt2)
        sys.exit("SELF-TEST FAIL: the spent MT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bt = [["h"] * 16,
           [BATCH, "MOD-006", "n", "s", "f", "28", "c", "d", "1", "",
            "IN_PROGRESS", PREV_SESSION, "i", "o", "a",
            "notes" + B26_BT_OPEN_TAIL]]
    _bt2 = build_bt_close(_bt)
    assert _bt2[1][10] == "COMPLETED" and _bt2[1][9] == "1" \
        and _bt2[1][11] == "S-20261207-036/037" \
        and _bt2[1][15].endswith(BT_CLOSE_NOTE) \
        and B26_BT_OPEN_TAIL in _bt2[1][15]
    try:
        build_bt_close(_bt2)
        sys.exit("SELF-TEST FAIL: the spent BT closure accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _pt = [["h"] * 15,
           [BATCH, "P07", "n", "d", "P07-B25", "", "IN_PROGRESS", "AI",
            BATCH, "i", "o", "a", _t, "",
            "notes" + B26_PT_OPEN_TAIL]]
    _pt2 = build_pt_close(_pt, _t)
    assert _pt2[1][6] == "COMPLETED" and _pt2[1][13] == _t \
        and _pt2[1][14].endswith(PT_CLOSE_NOTE)
    try:
        build_pt_close(_pt2, _t)
        sys.exit("SELF-TEST FAIL: the spent PT closure accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _ck = {"notes": "前文" + CK_R4A_PREFIX,
           "last_session_id": PREV_SESSION,
           "last_completed_task_id": "P07-B25", "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": BATCH,
           "current_module_id": "MOD-006",
           "last_checkpoint_time": PREV_ANCHOR,
           "next_session_plan": PREV_CK_NEXT_PLAN,
           "open_issue_ids": ["ISSUE-P06-050", "ISSUE-P06-051"]}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), _t)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["last_completed_task_id"] == BATCH  # the delivery FLIPS
    assert _ck2["current_batch_id"] == BATCH         # the batch KEEPS
    assert _ck2["next_session_plan"] == R4B_CK_NEXT_PLAN
    assert _ck2["open_issue_ids"] == ["ISSUE-P06-050", "ISSUE-P06-051"]
    assert _ck2["notes"].startswith("前文") and CK_R4B_PREFIX in _ck2["notes"] \
        and CK_R4A_PREFIX in _ck2["notes"]
    _bad = json.loads(json.dumps(_ck))
    _bad["last_completed_task_id"] = BATCH
    try:
        build_ck(_bad, _t)
        sys.exit("SELF-TEST FAIL: the spent ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _mf = {"status": MF_STATUS_OK, "notes": "lead" + MF_R4A_PREFIX,
           "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), _t)
    assert _mf2["status"] == MF_STATUS_OK and _mf2["binary_id"] == BINARY_ID
    assert _mf2["notes"].endswith(MF_R4B_NOTE.replace("{T}", _t))
    try:
        build_mf(_mf2, _t)
        sys.exit("SELF-TEST FAIL: the duplicate R4B paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _sh2 = build_sh([["h"] * 14, [PREV_SESSION] + ["y"] * 13], _t)
    assert len(_sh2) == 3 and _sh2[2][0] == SESSION and _sh2[2][4] == TASK \
        and _sh2[2][8] == "28" and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, _t)
        sys.exit("SELF-TEST FAIL: the duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _vr = [["h"] * 16,
           [VAL002] + ["x"] * 13 + [PREV_ANCHOR, "tail" + V92_FOLLOW],
           [VR_TAIL_PREV] + ["x"] * 15]
    _vr2 = build_vr(_vr, _t)
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(V93_FOLLOW)
    assert [x[0] for x in _vr2[3:]] == [vid for vid, _n, _e, _a, _m in VR_ROWS_SPEC]
    assert _vr2[3][3] == "ART-P07-0048" and _vr2[3][13] == "ART-P07-0048" \
        and _vr2[4][3] == SELF_ART
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: the duplicate VR markers accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the MOD-006 builder on a synthetic 46-mapping document
    pre_fids = mod006_pre_fid_set()
    assert len(pre_fids) == 46
    _syn = {"module_id": "MOD-006", "summary": {"total": 88, "implemented": 46,
                                                "placeholder": 0},
            "partial_delivery_note": "前文" + MT_PRE_TAIL,
            "mappings": [{"function_id": f, "x": 1} for f in sorted(pre_fids)]}
    _syn_txt = json.dumps(_syn, ensure_ascii=False, indent=2) + "\n"
    _m62 = json.loads(build_mod006_v6(_syn_txt))
    assert len(_m62["mappings"]) == 74
    assert _m62["summary"] == {"total": 88, "implemented": 74, "placeholder": 0}
    assert _m62["partial_delivery_note"].endswith(MOD006_NOTE_APPEND)
    _got = {m["function_id"] for m in _m62["mappings"][46:]}
    assert _got == set(B26_FIDS)
    try:
        build_mod006_v6(build_mod006_v6(_syn_txt))
        sys.exit("SELF-TEST FAIL: the spent MOD-006 build accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    _syn_bad = json.loads(_syn_txt)
    _syn_bad["summary"]["implemented"] = 47
    try:
        build_mod006_v6(json.dumps(_syn_bad, ensure_ascii=False, indent=2) + "\n")
        sys.exit("SELF-TEST FAIL: the drifted MOD-006 summary accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    # the B26 member table internal consistency: 28 rows, unique fids/keys,
    # the DWARF lines strictly increasing within each report generation
    assert len(B26_MEMBERS) == 28
    _names = [m[1] for m in B26_MEMBERS]
    assert len(set(m[0] for m in B26_MEMBERS)) == 28
    assert len(set(_names)) == 28
    assert len(set(m[2] for m in B26_MEMBERS)) == 28
    assert all(m[2] == "mm_api_do_prcess_cost" or "prcess" not in m[2]
               for m in B26_MEMBERS)
    assert B26_FIDS == tuple(m[0] for m in B26_MEMBERS)
    # registry builders pin REAL bytes (this script) and refuse duplicates
    _blob_go = "# synthetic intid bytes\n"
    _ar = [["h"] * 16, [REG_TAIL_PREV] + ["x"] * 15]
    for _aid, _rel in (("ART-P07-0031", INTID_GO),
                       ("ART-P07-0033", MOD006_JSON),
                       ("ART-P07-0037", INTID_TEST_GO)):
        _ar.append([_aid, "T", "B", "", "", "SOURCE_CODE", _rel, "TXT",
                    "1", "0" * 64, "5", "2026-12-01T00:00:00Z", "S-OLD",
                    "old desc", "VERIFIED", ""])
    _ar.append([FP_ROW_ART, "T", "B", "", "", "FUNCTION_PROGRESS", FP, "CSV",
                "1", "0" * 64, FP_VER_PREV, "2026-12-01T00:00:00Z", "S-OLD",
                "old desc", "VERIFIED", ""])
    _ar2 = build_registry(_ar, _t, {INTID_GO: _blob_go, MOD006_JSON: _blob_go,
                                    INTID_TEST_GO: _blob_go})
    assert [x[0] for x in _ar2[1:]] == [REG_TAIL_PREV, "ART-P07-0031",
                                        "ART-P07-0033", "ART-P07-0037",
                                        FP_ROW_ART, SELF_ART]
    _r31 = [x for x in _ar2[1:] if x[0] == "ART-P07-0031"][0]
    assert _r31[10] == "6" and _r31[13].endswith(BUMP_SUFFIX_0031) \
        and _r31[9] == hashlib.sha256(_blob_go.encode("utf-8")).hexdigest()
    try:
        build_registry(_ar2, _t, {INTID_GO: _blob_go, MOD006_JSON: _blob_go,
                                  INTID_TEST_GO: _blob_go})
        sys.exit("SELF-TEST FAIL: the spent registry build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # live byte-round-trip guards (state-independent, pre/post both valid)
    for p in (MF, CK):
        b = open(f"{ROOT}/{p}", "rb").read()
        obj = json.loads(b.decode("utf-8"))
        assert common.dump_json_nl(obj) == b, \
            f"SELF-TEST FAIL: {p} does not byte-round-trip"
    for p in (BT, PT, VR, IT, SH, FP, MT):
        b = open(f"{ROOT}/{p}", "rb").read()
        assert common.rows_to_bytes(common.read_csv(f"{ROOT}/{p}")) == b, \
            f"SELF-TEST FAIL: {p} does not byte-round-trip"
    # sec.12 boundary positives/negatives (via the common module)
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert common.CRED_RE.search("Bearer " + _synth_cred)
    assert common.cred_shape_hits("digest " + "a1" * 32) == []
    try:
        common.scan_new_record_texts("note with " + _synth_cred)
        sys.exit("SELF-TEST FAIL: the scan accepted a credential")
    except SystemExit as e:
        if "credential scan" not in str(e):
            raise
    print("SELF-TEST PASS: the FP 28-row builder applies at F06/R01 and "
          "refuses spent/drifted rows (analysis_status untouched, the note "
          "append-only); the MT rec builder 46 -> 74 with MOD-008 pinned; "
          "the BT/PT in-place closure builders apply and refuse spent; the "
          "ck builder FLIPS the delivery pointer, KEEPS the batch pointer, "
          "rewrites the plan and appends the paragraph (want-guard "
          "negative); the mf builder pins the status and refuses the spent "
          "paragraph; the SH builder appends functions_completed=28; the VR "
          "builder couples VAL-P06-002 to v93 and appends VAL-P07-017..024; "
          "the MOD-006 builder extends 46 -> 74 on a synthetic document and "
          "refuses spent/drifted summaries; the member table is 28-unique "
          "with B26_FIDS alignment; the registry builders bump the three "
          "deliverable rows from the NEW bytes, re-pin the FP row and append "
          "the self row, refusing spent states; CK/MF/BT/PT/VR/IT/SH/FP/MT "
          "live byte-round-trips; sec.12 boundary positives/negatives")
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
