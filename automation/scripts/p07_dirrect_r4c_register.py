#!/usr/bin/env python3
"""P07-B26 R4C external-review FAIL re-review remediation round (ART-P07-0051,
S-20261207-038).

The R4B delivery (object bd11d49) came back from the external review FAILED
with the claim that the 5 MMApi functions (FUNC-0xd1b5a0/0xd1b660/0xd1b720/
0xd1b7e0/0xd1b8a0) have the original assembly calling Get BEFORE
ContextIsNil, requiring a source change. The three-layer independent evidence
re-review REFUTES the finding — the misread root cause is the review reading
the 5 frozen reports' pseudocode-block VISUAL order (the c.Get line written
above the gate comment line) as if it were the source order — the same
evidence-surface defect class as the 3 B25-era reports fixed in R3Y
(pseudocode block order != coordinates):

  1. Ghidra listings (5 disassembly.asm, line order == address order): 5/5
     functions place the ContextIsNil CALL line BEFORE the Get CALL line, all
     the same shape gate@...c0 / Get@...e3 (address delta +0x23):
     0xd1b5c0->0xd1b5e3, 0xd1b680->0xd1b6a3, 0xd1b740->0xd1b763,
     0xd1b800->0xd1b823, 0xd1b8c0->0xd1b8e3.
  2. The reports' own coordinate lines (the out-edge table / the pseudocode
     gate comment / the key-evidence coordinate table) agree with the asm.
  3. The ELF raw bytes read directly (.text file offset = vaddr - 0x400000,
     readelf -S measured .text 0x401000@0x1000): 5/5 gate = e8 rel32 ->
     0xd174c0 (util.ContextIsNil) + 84c0 TEST AL,AL + 7542 JNZ -> the XOR
     EAX,EAX zero block; Get@...e3 = ffd2 CALL RDX.

The R4B reconstructed source (gate first) matches the original assembly and
the tests' nil->0 expectation matches the real behavior (the gate fires
before Get). THIS round remediates the evidence surface with ZERO source
changes:

  1. THE REWORK REGISTRATION (ONE-SHOT uses REGISTRY ROW existence): the 5
     analysis.md were edited out-of-band (the go block re-sequenced: the
     front `if util.ContextIsNil(c)` block first, the coordinate comments
     preserved verbatim, the comment-form gate line removed; an erratum
     bullet appended); the 5 metadata.json re-pin their embedded
     files.analysis.md hash IN-transaction (the R3Y precedent: the metadata
     row follows the analysis row). Rows bumped IN PLACE v1 -> v2:
     ART-P06-2415/2420/2425/2430/2435 (analysis.md, the erratum suffix) +
     ART-P06-2416/2421/2426/2431/2436 (metadata.json, the follow-pin
     suffix). The pre-round bare-validator drift set must be EXACTLY the 5
     analysis.md rows (the out-of-band face; the metadata join lands
     in-transaction so it carries no pre-round drift). The 5 target dirs'
     disassembly.asm/pseudocode_ghidra.c/evidence.json are asserted reg==disk
     untouched (the asm exports were always in the right order).
  2. SOURCE AND TESTS ZERO-TOUCH (the explicit prohibition): intid.go /
     intid_test.go / MOD-006.json / FP / MT byte-untouched — applying the
     review's "Get first" would CREATE a real-behavior divergence (the gate
     fires before Get in the binary). The source-order consistency (gate
     before Get inside each of the 5 intid.go members) is re-asserted.
  3. THE B26 RE-REVIEW RECORD: BT/PT P07-B26 rows gain the appended
     remediation note (the full three-layer evidence table; the zero-source-
     change rationale; the re-review arbitration request). The rows stay
     COMPLETED; the ck delivery pointer does NOT flip (a remediation round).
  4. STATUS PLAN: the ck pointer S-20261207-038, completed/batch kept
     P07-B26, the plan rewritten (await the arbitration; B27 opens only
     after the arbitration passes); the manifest gains the English paragraph
     (status untouched); the SH row appended; the snapshot regenerates at
     v94 (3947 rows: 3946 + the ART-P07-0051 self row importing
     p07_register_common); the VR gains VAL-P07-025..033 incl. the dedicated
     coordinate-evidence row (the per-function three-layer table, enforced
     mechanically by coordinate_evidence_findings at every run).

ZERO-TOUCH (beyond item 2): the historical carrier sources 0036..0050 +
the common module byte-untouched with their registry rows NOT bumped; the 3
B25 rework reports + metadata (already v2); the 9 B25 Ghidra pseudocode
files; the frozen 0014-0016 face; the 0034/R3N chain; AGENTS.md; EVREG; IT
(104 rows).

Depth-switch semantics per AGENTS sec.12.1: TPG_VERIFY_DEPTH=shallow (the
default) spawns no predecessors; =full spawns VERIFY_PREDECESSORS — empty
since R4A. --test-refusal rewrites REG/CK/MF temporarily and MUST NOT run
concurrently with --verify / --self-test. The --verify rc is judged directly,
never through a pipe.

Usage: p07_dirrect_r4c_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-refusal
"""
import hashlib, json, os, re, struct, subprocess, sys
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

SCRIPT_REL = "automation/scripts/p07_dirrect_r4c_register.py"
SELF_ART = "ART-P07-0051"          # the next free id after the 0050 tail
SNAP_ROW = "ART-P06-036"
VAL002 = "VAL-P06-002"
FP_ROW_ART = "ART-P02-002"
R3M_ART = "ART-P07-0034"

SESSION = "S-20261207-038"
ANCHOR = "2026-12-07T00:00:00Z"
PREV_SESSION = "S-20261207-037"        # the R4B round
PREV_ANCHOR = "2026-12-07T00:00:00Z"   # == the R4B anchor
R3Z_SESSION = "S-20261204-035"         # the carrier terminal session
R3X_SESSION = "S-20261201-033"         # the 0034/0031/0033/0037 pin session
R3Y_SESSION = "S-20261204-034"         # the rework-row session

BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

SNAP_VER_PREV = "93"
SNAP_VER_NEW = "94"
FINAL_ROWS = 3947      # 3946 + the 0051 self row
REG_ROWS_PRE = 3946
REG_TAIL_PREV = "ART-P07-0050"
SH_ROWS_PRE = 118
SH_ROWS_FINAL = 119
VR_ROWS_PRE = 39
VR_TAIL_PREV = "VAL-P07-024"
IT_ROWS = 104          # zero-touch count this round
BT_ROWS_PRE = 26       # the B26 row keeps COMPLETED; only the note grows
PT_ROWS_PRE = 112
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
FP_R06_STAY = 115      # FP zero-touch this round
FP_VER_STAY = "32"
MT_M6_STAY = "74"
INTID_GO = "reconstruction/app/internal/pkg/intid/intid.go"
INTID_TEST_GO = "reconstruction/app/internal/pkg/intid/intid_test.go"
MOD006_JSON = "analysis/reconstruction/source_mapping/MOD-006.json"
MOD008_JSON = "analysis/reconstruction/source_mapping/MOD-008.json"
LOG_GO = "reconstruction/app/internal/pkg/log/log.go"
ELF_REL = "original/app"

# The 5 MMApi members under remediation: (fid, aid=analysis.md row,
# maid=metadata.json row, key, gate, test, jnz, xor, get). All coordinates
# ELF/asm-measured (the three-layer table); the gate CALL targets
# 0xd174c0 = util.ContextIsNil; the Get CALL RDX sits at gate+0x23; the gate
# zero-return XOR site sits at get+0x28.
REPORTS = (
    ("FUNC-0xd1b5a0", "ART-P06-2415", "ART-P06-2416", "mm_api_text_sensi_cost",
     "0x00d1b5c0", "0x00d1b5c5", "0x00d1b5c7", "0x00d1b60b", "0x00d1b5e3"),
    ("FUNC-0xd1b660", "ART-P06-2420", "ART-P06-2421", "mm_api_img_sensi_cost",
     "0x00d1b680", "0x00d1b685", "0x00d1b687", "0x00d1b6cb", "0x00d1b6a3"),
    ("FUNC-0xd1b720", "ART-P06-2425", "ART-P06-2426", "mm_api_model_cost",
     "0x00d1b740", "0x00d1b745", "0x00d1b747", "0x00d1b78b", "0x00d1b763"),
    ("FUNC-0xd1b7e0", "ART-P06-2430", "ART-P06-2431", "mm_api_do_prcess_cost",
     "0x00d1b800", "0x00d1b805", "0x00d1b807", "0x00d1b84b", "0x00d1b823"),
    ("FUNC-0xd1b8a0", "ART-P06-2435", "ART-P06-2436", "mm_api_total_cost",
     "0x00d1b8c0", "0x00d1b8c5", "0x00d1b8c7", "0x00d1b90b", "0x00d1b8e3"),
)
REPORT_AIDS = tuple(r[1] for r in REPORTS)
REPORT_MAIDS = tuple(r[2] for r in REPORTS)

# ---- the zero-touch carrier pins (pre-round == post-round state; from r4b) ----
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
R4B_SCRIPT = "automation/scripts/p07_dirrect_r4b_register.py"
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
# this round's report dirs: the asm/pseudocode/evidence faces stay v1 reg==disk
TARGET_STATIC = tuple(
    (f"analysis/function_reports/{fid}/{fn}", )
    for fid, _a, _m, _k, _g, _t, _j, _x, _gt in REPORTS
    for fn in ("disassembly.asm", "pseudocode_ghidra.c", "evidence.json"))
TARGET_STATIC_IDS = {
    "FUNC-0xd1b5a0": ("ART-P06-2413", "ART-P06-2414", "ART-P06-2417"),
    "FUNC-0xd1b660": ("ART-P06-2418", "ART-P06-2419", "ART-P06-2422"),
    "FUNC-0xd1b720": ("ART-P06-2423", "ART-P06-2424", "ART-P06-2427"),
    "FUNC-0xd1b7e0": ("ART-P06-2428", "ART-P06-2429", "ART-P06-2432"),
    "FUNC-0xd1b8a0": ("ART-P06-2433", "ART-P06-2434", "ART-P06-2437"),
}

# ---- the pre-round exact strings (a drift is a refusal) ----
CK_R4B_PREFIX = " P07-B26 B26 交付轮（S-20261207-037"
MF_R4B_PREFIX = " P07-B26 B26 delivery round (S-20261207-037"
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
R4B_BT_CLOSE_TAIL = ("；⑨B26 交付收口（S-20261207-037 R4B 轮）：28 函数 R01→R06_IMPLEMENTED 落位（int64 断言族 "
               "0xf3a700 全量收尾，DWARF 返回 int、断言后同宽转 int；键常量 28/28 逐函数以报告 key@坐标行为准"
               "独立取证，mm_api_do_prcess_cost 原拼写错误如实保留；零分化核验=28 成员缺键/nil 与 ContextIsNil "
               "路均返 0 无缺省例外）；intid.go 46→74 函数+intid_test.go int64Cases 28 项（ART-P07-0031/0037 "
               "v5→v6）+MOD-006.json 46→74 映射 summary implemented=74/88（ART-P07-0033 v6）；三方调和 "
               "implemented==rec==源码函数数==74；intid 剩余 42→14 如实调和（bool 8+float64 1+time.Time 1+"
               "int 断言余 4）；actual_effort_hours=1 回填；验收 criteria 达成：三方一致 28/28+函数头四要素 28/28+"
               "同构成员坐标逐一相符+gofmt 零输出+§12 扫描零命中+本批 --verify PASS；R07 编译验证留 P09"
               "（go.sum 未生成+DEP-082 内网模块既有 BLOCK，测试未实际运行如实记录）")
R4B_PT_CLOSE_TAIL = ("；⑧B26 交付收口（S-20261207-037 R4B 轮）：28 函数 R01→R06_IMPLEMENTED（int64 断言族 0xf3a700 "
               "全量收尾，断言后同宽转 int；键名 28/28 报告独立取证含 mm_api_do_prcess_cost 原拼写错误保留；"
               "零分化核验=三路零值均返 0）；intid.go 74 函数+MOD-006.json 74 映射（implemented=74/88）+"
               "intid_test.go int64Cases 28 项三方调和==74；FP R06 87→115+ART-P02-002 v32；R07 编译验证留 P09"
               "（go.sum 既有阻塞如实保留，测试未实际运行）")

# ---- this round's record texts ----
CK_R4C_PREFIX = " P07-B26 B26 外审复核整改轮（S-20261207-038"
CK_R4C_NOTE = (' P07-B26 B26 外审复核整改轮（S-20261207-038，锚点 {T}）：R4B 交付后外审 FAIL（对象 bd11d49），'
 'FAIL 意见=5 个 MMApi 函数（FUNC-0xd1b5a0/0xd1b660/0xd1b720/0xd1b7e0/0xd1b8a0）原始汇编 Get 先于 '
 'ContextIsNil 须改源码——经三层独立证据复核判定不成立（误读根因=外审按 5 份冻结报告伪源码块视觉顺序判定'
 '源码顺序，与 B25 轮已修 3 份报告同型证据面缺陷：伪源码块顺序≠坐标）。三层证据：①Ghidra listing（5 份 '
 'disassembly.asm 行号序=地址序）5/5 ContextIsNil CALL 行先于 Get CALL 行，同构 gate@…c0/Get@…e3（地址差 '
 '+0x23）：0xd1b5c0→0xd1b5e3、0xd1b680→0xd1b6a3、0xd1b740→0xd1b763、0xd1b800→0xd1b823、0xd1b8c0→'
 '0xd1b8e3；②报告坐标行（出边表/伪源码注释/关键证据坐标）与 asm 一致；③ELF 原始字节直读（.text 文件偏移='
 'vaddr−0x400000，readelf -S 实测 .text 0x401000@0x1000）：5/5 gate=e8 rel32→0xd174c0（util.ContextIsNil）'
 '+84c0 TEST AL,AL+7542 JNZ→XOR EAX,EAX 零值块，Get@…e3=ffd2 CALL RDX。R4B 重建源码（gate first）与原始'
 '汇编一致，测试 nil→0 预期与真实行为一致（gate 拦在 Get 之前）。本轮整改（源码零改动）：①5 份 analysis.md '
 '伪源码块重排 gate-first（if util.ContextIsNil(c) 前置块置首+坐标注释逐字保留+删除注释形闸行）+勘误 '
 'bullet，ART-P06-2415/2420/2425/2430/2435 v1→v2；②5 份 metadata.json files.analysis.md 钉扎随动重算'
 '（R3Y 先例），ART-P06-2416/2421/2426/2431/2436 v1→v2；③intid.go/intid_test.go/MOD-006/FP/MT 字节零触碰'
 '（改 Get first 会制造真实行为分歧，明确禁令）；④BT/PT P07-B26 行追加整改记事（完整证据表+源码零改动理由+'
 '请复审仲裁）；⑤checkpoint last_session=S-20261207-038、completed/batch 保持 P07-B26、plan 重写（待复审'
 '仲裁；B27 待仲裁通过后开批）；manifest notes 英文段追加（status 不动）；SH 追加行；快照 036 v94（3947 行'
 '实测 PASS 0 drift，登记脚本 ART-P07-0051 自注册）；VR 追加 VAL-P07-025..033（含专门的坐标证据复核行='
 '5 函数三层证据表逐项机械校验）；⑥核验面：轮前裸验证器 drift 集=恰 5 份 analysis.md（盘面先行改动面如实'
 '断言）；公共模块 --self-test+r4c --self-test+写盘后顺序终门（公共模块 self-test→r4c self-test→r4c '
 'verify→裸验证器 3947 行 PASS 0 drift→gofmt 零输出，严禁并发，rc 与 VR 记录不符即 FATAL 回滚）+§12 扫描'
 '全部新改文本零命中；go build BLOCK（go.sum 未生成+DEP-082 内网模块，R07 属 P09 既有事项——如实记录不虚报，'
 '测试未实际运行）。本 checkpoint last_session_id=S-20261207-038（恒等会话尾行）+current_batch_id=P07-B26'
 '（保持）+current_module_id=MOD-006（保持）+last_completed_task_id=P07-B26（保持——整改轮非交付轮不翻指针）'
 '+last_checkpoint_time=锚点+next_session_plan 重写+notes 追加本段（历史段落零改写）；manifest status 不动；'
 'S-20261207-038 会话行。')

R4C_CK_NEXT_PLAN = ('R4C 外审复核整改轮完成（P07-B26，S-20261207-038）：B26 外审 FAIL（对象 bd11d49，意见=5 个 '
 'MMApi 函数 Get 先于 ContextIsNil 须改源码）经三层独立证据复核判定不成立=外审误读证据面（按冻结报告伪源码'
 '块视觉顺序判定源码顺序），非源码缺陷。三层证据表：①Ghidra listing 5/5 函数 ContextIsNil CALL 行先于 Get '
 'CALL 行（asm 行 15<23，gate@…c0/Get@…e3 地址差 +0x23：0xd1b5c0→0xd1b5e3、0xd1b680→0xd1b6a3、'
 '0xd1b740→0xd1b763、0xd1b800→0xd1b823、0xd1b8c0→0xd1b8e3）；②报告坐标行（出边表/伪源码注释/关键证据坐标）'
 '与 asm 一致；③ELF 原始字节直读（.text=vaddr−0x400000，readelf -S 实测 0x401000@0x1000）5/5 gate=e8 '
 'rel32→0xd174c0（ContextIsNil）+84c0 TEST AL,AL+7542 JNZ→XOR 零值块、Get=ffd2 CALL RDX。整改落地'
 '（源码零改动）：5 份 analysis.md 伪源码块重排 gate-first+勘误 bullet（ART-P06-2415/2420/2425/2430/2435 '
 'v1→v2）+5 份 metadata.json files.analysis.md 钉扎随动（2416/2421/2426/2431/2436 v1→v2）；intid.go/'
 'intid_test.go 字节零改动（按外审意见改 Get first 会制造真实行为分歧——gate 拦在 Get 之前，测试 nil→0 预期'
 '与真实行为一致）；BT/PT P07-B26 行追加整改记事+请复审仲裁。下一步：待复审仲裁 B26 外审 FAIL（仲裁通过前'
 '不推进 B27——沿 B22..B26 约束先例）；B27 规划=intid 剩余 14（bool 8（0xf3a500）+float64 1+time.Time 1+'
 'int 断言余 4，P06-B15 报告已备无需新分析，新模板族首例批+放量候选按 §8 自适应批宽不写死数值）；R07 编译'
 '验证属 P09（go.sum 既有阻塞如实保留）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 '
 '处置门禁，凭据轮换待用户操作）')

MF_R4C_PREFIX = " P07-B26 B26 external-review FAIL re-review remediation (S-20261207-038"
MF_R4C_NOTE = (" P07-B26 B26 external-review FAIL re-review remediation (S-20261207-038, anchor {T}): the "
 "R4B delivery (object bd11d49) came back from the external review FAILED with the claim that the 5 MMApi "
 "functions (FUNC-0xd1b5a0/0xd1b660/0xd1b720/0xd1b7e0/0xd1b8a0) have the original assembly calling Get "
 "BEFORE ContextIsNil, requiring a source change. The three-layer independent evidence re-review REFUTES "
 "the finding — the misread root cause is the review reading the 5 frozen reports' pseudocode-block VISUAL "
 "order (the c.Get line written above the gate comment line) as if it were the source order — the same "
 "evidence-surface defect class as the 3 B25-era reports already fixed in R3Y (pseudocode block order != "
 "coordinates). The three layers: (1) the Ghidra listings (5 disassembly.asm, line order == address "
 "order) — 5/5 functions place the ContextIsNil CALL line BEFORE the Get CALL line, all the same shape "
 "gate@...c0 / Get@...e3 (address delta +0x23): 0xd1b5c0->0xd1b5e3, 0xd1b680->0xd1b6a3, 0xd1b740->"
 "0xd1b763, 0xd1b800->0xd1b823, 0xd1b8c0->0xd1b8e3; (2) the reports' own coordinate lines (the out-edge "
 "table / the pseudocode gate comment / the key-evidence coordinate table) agree with the asm; (3) the "
 "ELF raw bytes read directly (.text file offset = vaddr - 0x400000, readelf -S measured .text "
 "0x401000@0x1000) — 5/5 gate = e8 rel32 -> 0xd174c0 (util.ContextIsNil) + 84c0 TEST AL,AL + 7542 JNZ -> "
 "the XOR EAX,EAX zero block; Get@...e3 = ffd2 CALL RDX. The R4B reconstructed source (gate first) "
 "matches the original assembly, and the tests' nil->0 expectation matches the real behavior (the gate "
 "fires before Get). THIS round remediates the evidence surface with ZERO source changes: (1) the 5 "
 "analysis.md pseudocode blocks re-sequenced gate-first (the front `if util.ContextIsNil(c)` block "
 "first, the coordinate comments preserved verbatim, the comment-form gate line removed) + erratum "
 "bullets — ART-P06-2415/2420/2425/2430/2435 v1 -> v2; (2) the 5 metadata.json files.analysis.md pins "
 "recomputed IN-transaction (the R3Y precedent pairs the analysis row with its metadata row) — "
 "ART-P06-2416/2421/2426/2431/2436 v1 -> v2; (3) intid.go/intid_test.go/MOD-006/FP/MT byte-zero-touch "
 "(applying the review's Get-first would CREATE a real-behavior divergence — an explicit prohibition); "
 "(4) the BT/PT P07-B26 rows gain the remediation record (the full evidence table + the zero-source-"
 "change rationale + the re-review arbitration request); (5) the ck pointer S-20261207-038, completed/"
 "batch kept P07-B26 (a remediation round does not flip the delivery pointer), the plan rewritten (await "
 "the arbitration; B27 opens only after the arbitration passes); the manifest gains this English "
 "paragraph (status untouched); the SH row appended; the snapshot regenerates at v94 (3947 rows PASS 0 "
 "drift measured; the self row ART-P07-0051 importing p07_register_common); the VR gains "
 "VAL-P07-025..033 incl. the dedicated coordinate-evidence row (the per-function three-layer table, "
 "enforced mechanically at every run). (6) Verification: the pre-round bare-validator drift set was "
 "EXACTLY the 5 analysis.md rows (the out-of-band face; the metadata join lands in-transaction so it "
 "carries no pre-round drift); the common module --self-test + the r4c --self-test + the post-write "
 "sequential terminal gate (common self-test -> r4c self-test -> r4c verify -> the bare validator at "
 "3947 rows PASS 0 drift -> gofmt; STRICTLY sequential, never concurrent with --test-refusal; any rc/"
 "marker mismatch -> FATAL + full rollback) + the sec.12 scan over ALL new texts zero hits; go build "
 "BLOCKED (go.sum not yet generated + the DEP-082 internal module — R07 belongs to P09, recorded as-is; "
 "the tests are NOT claimed to have run). This checkpoint's last_session_id = S-20261207-038 (== the "
 "session_history tail), current_batch_id = P07-B26 (kept), last_completed_task_id = P07-B26 (kept), "
 "last_checkpoint_time = the anchor, next_session_plan rewritten, notes gained this appended paragraph "
 "(history zero-rewritten); the manifest status NOT touched; the S-20261207-038 session row appended.")

SH_ROW_GOAL = ("R4C 外审复核整改轮（P07-B26）：B26 外审 FAIL 三层复核不成立（证据面缺陷）+5 份报告伪源码块 "
              "gate-first 重排 v2+源码零改动+快照 036 v94")
SH_ROW_FIDS = ";".join(r[0] for r in REPORTS)
SH_ROW_WORK = ("p07_dirrect_r4c_register.py 生产（ART-P07-0051 自注册，import p07_register_common，"
              "快照 v94@3947 行 0 drift，锚点 {T}）；外审 FAIL（对象 bd11d49）意见=5 个 MMApi 函数原始汇编 "
              "Get 先于 ContextIsNil 须改源码——三层独立证据复核不成立：①Ghidra listing 5/5 ContextIsNil "
              "CALL 行先于 Get CALL 行（asm 行 15<23，gate@…c0/Get@…e3 差 +0x23：0xd1b5c0→0xd1b5e3、"
              "0xd1b680→0xd1b6a3、0xd1b740→0xd1b763、0xd1b800→0xd1b823、0xd1b8c0→0xd1b8e3）；②报告坐标行与 "
              "asm 一致；③ELF 直读（.text=vaddr−0x400000，readelf -S 实测 0x401000@0x1000）5/5 gate=e8 "
              "rel32→0xd174c0+84c0 TEST AL,AL+7542 JNZ→XOR 零值块、Get=ffd2 CALL RDX；误读根因=外审按伪源码块"
              "视觉顺序判定源码顺序（与 B25 已修 3 份同型证据面缺陷：伪源码块顺序≠坐标）。整改：①5 份 "
              "analysis.md 伪源码块 gate-first 重排（前置 if 块+坐标注释逐字保留+删注释形闸行）+勘误 bullet"
              "（ART-P06-2415/2420/2425/2430/2435 v1→v2，out-of-band 先写脚本断言盘面）；②5 份 metadata.json "
              "files.analysis.md 钉扎事务内随动（ART-P06-2416/2421/2426/2431/2436 v1→v2，R3Y 成对先例）；"
              "③源码与测试零触碰（intid.go/intid_test.go/MOD-006/FP/MT 字节不动——改 Get first 会制造真实行为"
              "分歧，明确禁令）；④BT/PT P07-B26 行整改记事追加（完整证据表+请复审仲裁）；⑤零触碰：历史载体 "
              "0036..0050 源码+common 登记零 bump、3 份 B25 整改报告与 metadata（已 v2）、9 份 B25 Ghidra 伪码、"
              "冻结面 0014-0016、0034/R3N 链、AGENTS.md、EVREG、IT（104 行）、5 目标目录 asm/伪码/evidence "
              "reg==disk v1；⑥轮前裸验证器 drift 集=恰 5 份 analysis.md（先行改动面如实断言）；⑦§12 扫描零命中；"
              "gofmt -l 零输出；go build BLOCK（go.sum 未生成+DEP-082 内网模块，R07 属 P09——如实记录不虚报，"
              "测试未实际运行）")
SH_ROW_ARTS = ("ART-P07-0051（本脚本 REGISTRATION_SCRIPT）；ART-P06-2415/2420/2425/2430/2435 v2（5 份 "
              "analysis.md gate-first 重排+勘误 bullet）；ART-P06-2416/2421/2426/2431/2436 v2（metadata "
              "钉扎随动）；ART-P06-036 v94（快照重生成）；batch_tasks/project_tasks P07-B26 行整改记事追加；"
              "validation_results VAL-P07-025..033 九行")
SH_ROW_NOTES = ("B26 外审 FAIL 复核=三层证据不成立（asm 行序/报告坐标/ELF 字节 5/5 gate first）；误读根因="
               "伪源码块视觉顺序≠坐标（B25 R3Y 同型缺陷）；源码零改动=改 Get first 会制造真实行为分歧；"
               "锚点 {T}；36/036 v94；请复审仲裁")

BT_R4C_NOTE = ("；⑩B26 外审复核整改（S-20261207-038 R4C 轮，源码零改动+证据面勘误）：外审 FAIL（对象 bd11d49）"
             "意见=5 个 MMApi 函数（FUNC-0xd1b5a0/0xd1b660/0xd1b720/0xd1b7e0/0xd1b8a0）原始汇编 Get 先于 "
             "ContextIsNil 须改源码——经三层独立证据复核判定不成立，完整证据表：①Ghidra listing（5 份 "
             "disassembly.asm 行号序=地址序）5/5 函数 ContextIsNil CALL 行先于 Get CALL 行，全部同构 "
             "gate@…c0/Get@…e3（地址差 +0x23）：0xd1b5c0→0xd1b5e3、0xd1b680→0xd1b6a3、0xd1b740→0xd1b763、"
             "0xd1b800→0xd1b823、0xd1b8c0→0xd1b8e3；②报告自身坐标行（出边表/伪源码注释/关键证据坐标）与 asm "
             "一致；③ELF 原始字节直读（.text 文件偏移=vaddr−0x400000，readelf -S 实测 .text 0x401000@0x1000）："
             "5/5 gate=e8 rel32→0xd174c0（util.ContextIsNil）+84c0 TEST AL,AL+7542 JNZ→XOR EAX,EAX 零值块，"
             "Get@…e3=ffd2 CALL RDX。误读根因=外审按 5 份冻结报告伪源码块视觉顺序（Get 行写在闸注释行之前）判定"
             "源码顺序——与 B25 轮已修 3 份报告同型证据面缺陷（伪源码块顺序≠坐标）；R4B 重建源码（gate first）与"
             "原始汇编一致，测试 nil→0 预期与真实行为一致（gate 拦在 Get 之前）。整改=5 份 analysis.md 伪源码块"
             "重排 gate-first+勘误 bullet（ART-P06-2415/2420/2425/2430/2435 v2）+5 份 metadata.json 钉扎随动"
             "（ART-P06-2416/2421/2426/2431/2436 v2）；intid.go/intid_test.go 字节零改动（按外审意见改 Get "
             "first 会制造真实行为分歧）；请复审仲裁")
PT_R4C_NOTE = ("；⑨B26 外审复核整改（S-20261207-038 R4C 轮）：外审 FAIL（对象 bd11d49）意见=5 个 MMApi 函数 "
             "Get 先于 ContextIsNil 须改源码——三层独立证据复核不成立（asm 行序 5/5 gate CALL 先于 Get CALL、"
             "报告坐标行一致、ELF 直读 gate=e8 rel32→0xd174c0+84c0+7542、Get=ffd2，gate@…c0/Get@…e3 差 +0x23）；"
             "误读根因=外审按伪源码块视觉顺序判定源码顺序（伪源码块顺序≠坐标，B25 R3Y 同型证据面缺陷）；整改="
             "5 份 analysis.md gate-first 重排+勘误 bullet（2415/2420/2425/2430/2435 v2）+5 份 metadata.json "
             "钉扎随动（2416/2421/2426/2431/2436 v2）；源码与测试零改动（改 Get first 会制造真实行为分歧）；"
             "请复审仲裁；R07 编译验证留 P09（go.sum 既有阻塞如实保留，测试未实际运行）")

SELF_DESC = ("P07-B26 B26 外审复核整改轮登记脚本（R4C，import p07_register_common）：①外审 FAIL（对象 bd11d49）"
    "三层复核=不成立（asm 行序/报告坐标/ELF 字节 5/5 gate first，gate@…c0/Get@…e3 差 +0x23），整改=5 份 "
    "analysis.md 伪源码块 gate-first 重排+勘误 bullet（out-of-band 先写，脚本断言盘面：前置 if 块+坐标注释"
    "保留+注释形闸行删除+bullet 在文）+5 份 metadata.json files.analysis.md 钉扎事务内随动重算，10 行 registry "
    "v1→v2（2415/2420/2425/2430/2435+2416/2421/2426/2431/2436）；②源码与测试零触碰（intid.go/intid_test.go/"
    "MOD-006/FP/MT/EVREG/IT 字节不动——按外审意见改 Get first 会制造真实行为分歧，明确禁令；intid.go 5 成员"
    "源码序 gate<Get 逐块断言）；③BT/PT P07-B26 行整改记事追加（完整证据表+源码零改动理由+请复审仲裁）；"
    "④checkpoint completed/batch 保持 P07-B26（整改轮不翻交付指针）、last_session=S-20261207-038、plan 重写"
    "（待复审仲裁；B27 待仲裁通过后开批）；manifest notes 英文段（status 不动）；SH 追加行；快照 036 "
    "v94@3947 行；VR 追加 VAL-P07-025..033（含坐标证据复核行=三层证据表逐项）；⑤坐标证据复核=脚本内置三层"
    "机械校验（asm 行序 CALL 0x00d174c0< CALL RDX+ELF .text 纯 Python 段表解析 e8 rel32→0xd174c0/84c0/7542"
    "→XOR 块/ffd2+报告 go 块坐标断言，production 前置+verify 复跑）；⑥核验面：轮前裸验证器 drift 集=恰 5 份 "
    "analysis.md（盘面先行改动面）+公共模块 --self-test+本脚本 --self-test 合成正负对照+写盘后顺序终门"
    "（公共模块 self-test→r4c self-test→r4c verify→裸验证器 3947 行 0 drift→gofmt，严禁并发，rc/输出与 VR "
    "不符即 FATAL 回滚）+§12 扫描零命中；深度开关语义见 AGENTS §12.1（shallow 默认不向下 spawn；full 前驱列表"
    "恒空）；go build BLOCK（go.sum 未生成+DEP-082 内网模块，R07 属 P09——如实记录不虚报，测试未实际运行）；"
    "事务=一次性守卫（registry 行存在性判据）+严格前置状态断言+BaseException 字节回滚+零触碰断言；自带 "
    "--self-test/--verify/--test-refusal")

SNAP94_DESC = ("VAL-P06-002 验证记录（v94：P07-B26 B26 外审复核整改登记（5 份 MMApi 报告 analysis.md v1→v2 "
  "伪源码块 gate-first 重排+勘误 bullet（ART-P06-2415/2420/2425/2430/2435）+metadata.json files.analysis.md "
  "钉扎随动 5 行 v1→v2（ART-P06-2416/2421/2426/2431/2436）+BT/PT B26 行整改记事+源码零触碰（intid.go/"
  "intid_test.go ART-P07-0031/0037 v6 保持）+ART-P07-0051 r4c 自注册（import p07_register_common）+VR 新增 "
  "VAL-P07-025..033 执行实测记录）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 "
  "p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")

V94_FOLLOW = "；executed_at 跟随 v94 快照（P07-B26 外审复核整改登记）"
V93_FOLLOW = "；executed_at 跟随 v93 快照（P07-B26 B26 交付轮登记）"

VR_ENV = "linux/python3 -I；预演副本逐字节实测+真仓收口复跑比对确认"
VR_ROWS_SPEC = (
    ("VAL-P07-025", "坐标证据复核（5 函数三层证据表：asm 行序/报告坐标/ELF 字节）",
     "5/5 函数 gate@…c0（CALL 0x00d174c0=util.ContextIsNil）先于 Get@…e3（CALL RDX），asm 行 15<23，"
     "差 +0x23：0xd1b5c0→0xd1b5e3、0xd1b680→0xd1b6a3、0xd1b740→0xd1b763、0xd1b800→0xd1b823、0xd1b8c0→"
     "0xd1b8e3；ELF 直读 gate=e8 rel32→0xd174c0+84c0 TEST AL,AL+7542 JNZ→XOR EAX,EAX 零值块、Get=ffd2；"
     "报告坐标行（出边表/伪源码注释/关键证据坐标）一致",
     "rc=0；coordinate_evidence_findings 零 findings（三层逐项机械一致）", ""),
    ("VAL-P07-026", "p07_register_common --self-test（公共模块合成自测）",
     "rc=0；SELF-TEST PASS（全部工具合成正负对照）",
     "rc=0；SELF-TEST PASS 行在输出中", "SELF-TEST PASS"),
    ("VAL-P07-027", "r4c --self-test（本轮脚本合成+盘面守卫自测）",
     "rc=0；SELF-TEST PASS", "rc=0；SELF-TEST PASS 行在输出中", "SELF-TEST PASS"),
    ("VAL-P07-028", "r4c 生产（含包络门禁+写盘后顺序终门）",
     "rc=0；OK P07-B26 B26 re-review remediation written",
     "rc=0；OK P07-B26 B26 re-review remediation written 行在输出中",
     "OK P07-B26 B26 re-review remediation written"),
    ("VAL-P07-029", "r4c --verify（TPG_VERIFY_DEPTH=shallow）",
     "rc=0；R4C VERIFY PASS", "rc=0；R4C VERIFY PASS 行在输出中", "R4C VERIFY PASS"),
    ("VAL-P07-030", "裸验证器 p06_validate_registry.py",
     "rc=0；PASS 3947 rows 0 drift", "rc=0；快照 3947 行 PASS 0 drift", ""),
    ("VAL-P07-031", "gofmt -l reconstruction/app", "rc=0；空输出", "rc=0；空输出", ""),
    ("VAL-P07-032", "§12 凭据扫描（r4c+5 份 analysis.md+5 份 metadata.json+全部新记录文本）",
     "rc=0；零命中", "rc=0；零命中（scan_new_files/scan_new_record_texts 未 FATAL）", ""),
    ("VAL-P07-033", "r4c --test-refusal（顺序执行，严禁与 verify/self-test 并发）",
     "rc=0；REFUSAL-TEST PASS 三注入全拒盘面零字节",
     "rc=0；REFUSAL-TEST PASS 行在输出中", "REFUSAL-TEST PASS"),
)

SFX_ANA = ("；v2（P07-B26/S-20261207-038 外审复核整改）：伪源码块 c.Get/ContextIsNil 闸顺序按汇编控制流"
           "重排（前置 if 块）+勘误 bullet；sha/size 随写入重算")
SFX_MET = ("；v2（P07-B26/S-20261207-038 外审复核整改随动重钉）：files.analysis.md 钉扎随伪源码顺序勘误"
           "盘面重算")


def erratum_bullet(aid, gate, get):
    return (f"- 勘误（{SESSION}，B26 外审复核整改，{aid} v2）：v1 伪源码块把 c.Get 置于 "
            f"ContextIsNil 闸注释之前，与本报告汇编坐标（CALL ContextIsNil @{gate} → CALL RDX "
            f"Get @{get}）及 ELF 原始字节直读不一致；已按汇编控制流重排为前置 if 块。本缺陷即 B26 "
            f"外审 FAIL（对象 bd11d49）误读根因——外审按伪源码块视觉顺序判定源码顺序错误，三层证据"
            f"（asm 行序/报告坐标/ELF 字节）均证 gate first，重建源码无需改动。")


# --------------------------- the rework-face checks ---------------------------

def _go_block_findings(fid, block_text, full_text, gate_coord, get_coord,
                       want_bullet):
    """Pure per-file go-block checker (the R3Y shape, behavior identical): the
    ContextIsNil gate must precede the Get call, the front if-gate block must
    exist, the old comment-form gate line must not survive, the pinned
    coordinates must be present, and the erratum bullet must sit in the full
    text. No I/O — run_self_test's synthetic negative cases feed it
    manufactured blocks directly."""
    out = []
    b = block_text
    ci = b.find("util.ContextIsNil(c)")
    ge = b.find(".Get(")
    if ci == -1 or ge == -1 or ci > ge:
        out.append(f"{fid}: the go block still puts Get before the "
                   "ContextIsNil gate (or a member is missing)")
    if "if util.ContextIsNil(c) {" not in b:
        out.append(f"{fid}: the front if-gate block missing")
    if "// ContextIsNil(c) 前置闸：" in b:
        out.append(f"{fid}: the old comment-form gate line survives")
    if gate_coord not in b or get_coord not in b:
        out.append(f"{fid}: a pinned coordinate lost ({gate_coord}/{get_coord})")
    if want_bullet not in full_text:
        out.append(f"{fid}: the erratum bullet missing")
    return out


def report_findings(post):
    """The live rework-face checks: each of the 5 analysis.md carries exactly
    one go block with the ContextIsNil gate BEFORE the Get call + the erratum
    bullet. `post=False` (pre-round) additionally requires the metadata.json
    NOT yet re-pinned (the in-transaction join has not landed);
    `post=True` (verify) requires the live-bytes pin."""
    out = []
    for fid, aid, _maid, _key, gate, _test, _jnz, _xor, get in REPORTS:
        base = f"{ROOT}/analysis/function_reports/{fid}"
        t = open(f"{base}/analysis.md", encoding="utf-8").read()
        blocks = re.findall(r"```go\n(.*?)```", t, re.S)
        if len(blocks) != 1:
            out.append(f"{fid}: {len(blocks)} go blocks != 1")
            continue
        out.extend(_go_block_findings(fid, blocks[0], t, gate, get,
                                      erratum_bullet(aid, gate, get)))
        m = json.load(open(f"{base}/metadata.json", encoding="utf-8"))
        d = open(f"{base}/analysis.md", "rb").read()
        pin = m.get("files", {}).get("analysis.md") or {}
        want = {"size": len(d), "sha256": hashlib.sha256(d).hexdigest()}
        if post and pin != want:
            out.append(f"{fid}: metadata.json files.analysis.md not at the "
                       "live-bytes pin")
        if not post and pin == want:
            out.append(f"{fid}: metadata.json already re-pinned pre-round "
                       "(target spent)")
    return out


def _elf_text_mapping(path):
    """Pure-python ELF64 section-header walk: return (.text sh_addr,
    sh_offset). Refuses anything but an ELF64 LE image."""
    b = open(path, "rb").read()
    if b[:5] != b"\x7fELF\x02" or b[6] != 1:
        sys.exit(f"FATAL: {path} not an ELF64 LE image")
    shoff = struct.unpack_from("<Q", b, 0x28)[0]
    shentsize, shnum, shstrndx = struct.unpack_from("<HHH", b, 0x3A)
    def _sec(i):
        o = shoff + i * shentsize
        return struct.unpack_from("<IIQQQQ", b, o)  # name, type, flags, addr, offset, size
    stroff = _sec(shstrndx)[4]
    for i in range(shnum):
        name, _t, _f, addr, offset, _s = _sec(i)
        end = b.index(b"\x00", stroff + name)
        if b[stroff + name:end] == b".text":
            return addr, offset
    sys.exit(f"FATAL: {path}: the .text section header not found")


def coordinate_evidence_findings():
    """The three-layer evidence table, mechanically re-checked at every run:
    (layer 3) the ELF raw bytes at the pinned gate/Get addresses; (layer 1)
    the asm listing line order; (layer 2) is carried by _go_block_findings
    (the report coordinate lines vs the go block). Any finding is a refusal —
    the VAL-P07-025 record stays true at production AND at verify time."""
    out = []
    addr, offset = _elf_text_mapping(f"{ROOT}/{ELF_REL}")
    if (addr, offset) != (0x401000, 0x1000):
        out.append(f"ELF: .text mapping {addr:#x}@{offset:#x} != the pinned "
                   "0x401000@0x1000 caliber")
    binb = open(f"{ROOT}/{ELF_REL}", "rb").read()
    for fid, _aid, _maid, _key, gate, test, jnz, xor, get in REPORTS:
        g = int(gate, 16)
        x = int(xor, 16)
        t = int(get, 16)
        fo = lambda a: a - 0x400000
        gb = binb[fo(g):fo(g) + 5]
        if gb[0] != 0xE8 or (g + 5 + struct.unpack_from("<i", gb, 1)[0]) != 0xd174c0:
            out.append(f"{fid}: the ELF gate bytes at {gate} are not "
                       f"CALL 0xd174c0 ({gb.hex()})")
        if binb[fo(g) + 5:fo(g) + 7] != b"\x84\xc0":
            out.append(f"{fid}: the ELF TEST AL,AL bytes missing at {test}")
        jb = binb[fo(g) + 7:fo(g) + 9]
        if jb[0] != 0x75 or (g + 9 + struct.unpack_from("<b", jb, 1)[0]) != x:
            out.append(f"{fid}: the ELF JNZ at {jnz} does not target the "
                       f"zero block {xor}")
        if binb[fo(t):fo(t) + 2] != b"\xff\xd2":
            out.append(f"{fid}: the ELF Get bytes at {get} are not CALL RDX")
        alines = open(f"{ROOT}/analysis/function_reports/{fid}/disassembly.asm",
                      encoding="utf-8").read().splitlines()
        gi = [i for i, ln in enumerate(alines) if ln.startswith(gate[2:])]
        ti = [i for i, ln in enumerate(alines) if ln.startswith(get[2:])]
        ji = [i for i, ln in enumerate(alines) if ln.startswith(jnz[2:])]
        xi = [i for i, ln in enumerate(alines) if ln.startswith(xor[2:])]
        if len(gi) != 1 or len(ti) != 1 or len(ji) != 1 or len(xi) != 1:
            out.append(f"{fid}: the asm listing address lookup drifted "
                       f"({len(gi)}/{len(ti)}/{len(ji)}/{len(xi)})")
            continue
        if gi[0] >= ti[0]:
            out.append(f"{fid}: the asm listing still lists the Get line "
                       "at/above the gate line")
        if "CALL 0x00d174c0" not in alines[gi[0]]:
            out.append(f"{fid}: the asm gate line is not CALL 0x00d174c0")
        if "CALL RDX" not in alines[ti[0]]:
            out.append(f"{fid}: the asm Get line is not CALL RDX")
        if f"JNZ {xor}" not in alines[ji[0]]:
            out.append(f"{fid}: the asm JNZ line does not target {xor}")
        if "XOR EAX,EAX" not in alines[xi[0]]:
            out.append(f"{fid}: the asm zero-block XOR line drifted")
    return out


def intid_source_findings():
    """The source-order consistency face: inside each of the 5 intid.go
    member blocks the ContextIsNil gate must precede the Get call (the R4B
    delivery stays consistent with the assembly; this round does NOT touch
    the bytes)."""
    out = []
    t = open(f"{ROOT}/{INTID_GO}", encoding="utf-8").read()
    blocks = re.split(r"(?m)^func ", t)
    for fid, _aid, _maid, key, _g, _t, _j, _x, _gt in REPORTS:
        blk = [b for b in blocks if f'c.Get("{key}")' in b]
        if len(blk) != 1:
            out.append(f"intid.go: the {key} function block not found "
                       f"({len(blk)})")
            continue
        b = blk[0]
        ci = b.find("util.ContextIsNil(c)")
        ge = b.find(f'c.Get("{key}")')
        if ci == -1 or ci > ge:
            out.append(f"intid.go: {key} — the source Get precedes the "
                       "ContextIsNil gate")
    return out


# ---------------------- the metadata.json patcher -----------------------------

def metadata_patch_pair(pin, live_size, live_sha):
    """Pure needle builder: the old/new analysis.md pin blocks of a
    metadata.json. Refuses the spent state (pin == live) and any pin shape
    drift."""
    if pin.get("sha256") == live_sha and pin.get("size") == live_size:
        sys.exit("PATCHER REFUSAL: metadata.json already re-pinned (target spent)")
    if set(pin) != {"size", "sha256"} or not isinstance(pin.get("size"), int) \
            or not re.fullmatch(r"[0-9a-f]{64}", pin.get("sha256") or ""):
        sys.exit(f"PATCHER REFUSAL: metadata.json pin shape drifted: {pin!r}")
    old = ('"analysis.md": {\n'
           f'      "size": {pin["size"]},\n'
           f'      "sha256": "{pin["sha256"]}"\n'
           '    }')
    new = ('"analysis.md": {\n'
           f'      "size": {live_size},\n'
           f'      "sha256": "{live_sha}"\n'
           '    }')
    return old, new


def build_metadata_v2(fid):
    """The metadata.json in-transaction join: files.analysis.md re-pinned to
    the live analysis.md bytes (the R3Y precedent). Refuses on drift/spent."""
    base = f"{ROOT}/analysis/function_reports/{fid}"
    src = open(f"{base}/metadata.json", encoding="utf-8").read()
    met = json.loads(src)
    files = met.get("files")
    if not isinstance(files, dict) or set(files) != {
            "disassembly.asm", "pseudocode_ghidra.c", "analysis.md"}:
        sys.exit(f"PATCHER REFUSAL: {fid} metadata.json files set drifted")
    live = open(f"{base}/analysis.md", "rb").read()
    old, new = metadata_patch_pair(files.get("analysis.md"), len(live),
                                   hashlib.sha256(live).hexdigest())
    out = common.apply_patches(src, [(old, new)], f"metadata-{fid}")
    json.loads(out)  # still valid JSON
    return out


# --------------------------- the tracking builders ----------------------------

def build_bt_note(bt_rows):
    return common.append_note(bt_rows, 0, 15, BATCH, BT_R4C_NOTE,
                              want_pre_tail=R4B_BT_CLOSE_TAIL, tag="bt-r4c")


def build_pt_note(pt_rows):
    return common.append_note(pt_rows, 0, 14, BATCH, PT_R4C_NOTE,
                              want_pre_tail=R4B_PT_CLOSE_TAIL, tag="pt-r4c")


def build_ck(c, T):
    return common.checkpoint_update(
        c,
        {"last_session_id": SESSION,
         "last_checkpoint_time": T,
         "next_session_plan": R4C_CK_NEXT_PLAN,
         # last_completed_task_id KEEPS P07-B26 (a remediation round: no flip)
        },
        want={"status": "P07_IN_PROGRESS",
              "current_phase": "P07_IN_PROGRESS",
              "current_module_id": "MOD-006",
              "current_batch_id": BATCH,
              "last_completed_task_id": BATCH,
              "last_session_id": PREV_SESSION,
              "last_checkpoint_time": PREV_ANCHOR,
              "next_session_plan": R4B_CK_NEXT_PLAN},
        notes_append=CK_R4C_NOTE.replace("{T}", T),
        notes_spent_marker=CK_R4C_PREFIX,
        notes_guard_prefix=CK_R4B_PREFIX,
        tag="ck")


def build_mf(m, T):
    return common.manifest_update(m, MF_R4C_NOTE.replace("{T}", T),
                                  MF_R4C_PREFIX, MF_R4B_PREFIX,
                                  status_expect=MF_STATUS_OK,
                                  binary_id_expect=BINARY_ID, tag="mf")


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-07", SH_ROW_GOAL, "P07", TASK,
           SH_ROW_FIDS, SH_ROW_WORK.replace("{T}", T), SH_ROW_ARTS,
           "0", "0", "0", "tracking/session/session_checkpoint.json",
           R4C_CK_NEXT_PLAN, SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return common.append_row(sh_rows, row, want_tail_id=PREV_SESSION, tag="sh")


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i = common.find_row(out, 0, VAL002, "VAL-P06-002")
    r = out[i]
    if V94_FOLLOW in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v94 marker already present (target spent)")
    if not r[15].endswith(V93_FOLLOW):
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} not at the v93 tail (drifted)")
    if r[14] != PREV_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} executed_at {r[14]!r} drifted")
    r[14] = T
    r[15] = r[15] + V94_FOLLOW
    prev = VR_TAIL_PREV  # the pre-round VR tail (precondition-pinned)
    for vid, name, exp, act, _marker in VR_ROWS_SPEC:
        arts = "ART-P07-0048" if vid == "VAL-P07-026" else SELF_ART
        out = common.append_row(out, [vid, "STATIC_CONSISTENCY", "ARTIFACT",
                                      arts, name, VR_ENV, BINARY_ID, "-", exp,
                                      act, "PASS", "-", "", arts, T,
                                      "实测结果；预演副本逐字节实测，真仓收口复跑比对确认"],
                                want_tail_id=prev, tag=f"vr-{vid}")
        prev = vid
    return out


def build_registry(ar0, T, meta_blobs):
    """The registry face: the 10 rework bumps (5 analysis.md from the live
    new bytes + 5 metadata.json from the patched blobs) + the self row
    (0051, v1, pinning this script's CURRENT bytes)."""
    out = [r[:] for r in ar0]
    for fid, aid, maid, _key, _g, _t, _j, _x, _gt in REPORTS:
        ana_rel = f"analysis/function_reports/{fid}/analysis.md"
        met_rel = f"analysis/function_reports/{fid}/metadata.json"
        ana_blob = open(f"{ROOT}/{ana_rel}", encoding="utf-8").read()
        out = common.bump_in_place_row(out, aid, ana_rel, T, ana_blob, SFX_ANA,
                                       "1", SESSION, tag=f"bump-{aid}")
        out = common.bump_in_place_row(out, maid, met_rel, T, meta_blobs[fid],
                                       SFX_MET, "1", SESSION, tag=f"bump-{maid}")
    out = common.append_registry_row(out, common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P07-0050"), tag="reg-0051")
    return out


# ------------------------------- production -----------------------------------

def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"R4C anchor {ANCHOR}")
    ar0 = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard (BEFORE all preconditions; keys on RECORD existence) ----
    hits = []
    if SELF_ART in byid:
        hits.append(f"artifact_registry: {SELF_ART} already present")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_R4C_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R4C paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R4C_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R4C paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    common.assert_cols(_vr0, 16, "validation_results(pre)")
    _spec_ids = {vid for vid, _n, _e, _a, _m in VR_ROWS_SPEC}
    if any(r and r[0] in _spec_ids for r in _vr0[1:]):
        hits.append("validation_results: VAL-P07-025..033 rows already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and V94_FOLLOW in _v2m[0][15]:
        hits.append(f"validation_results: {VAL002} v94 marker already present")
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
    if _b26b and BT_R4C_NOTE in _b26b[0][15]:
        hits.append(f"batch_tasks: {BATCH} already carries the R4C note")
    _pt0g = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0g, 15, "project_tasks(guard)")
    _b26p = [r for r in _pt0g[1:] if r and r[0] == BATCH]
    if _b26p and PT_R4C_NOTE in _b26p[0][14]:
        hits.append(f"project_tasks: {BATCH} already carries the R4C note")
    for aid in REPORT_AIDS + REPORT_MAIDS:
        _r = byid.get(aid)
        if _r is not None and _r[10] == "2":
            hits.append(f"artifact_registry: {aid} already at v2")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions (the post-R4B state with the out-of-band report face) ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != BATCH \
            or _ck0.get("current_module_id") != "MOD-006" \
            or _ck0.get("last_completed_task_id") != BATCH \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R4B state")
    if _ck0.get("last_session_id") != \
            (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R4C base")
    if _ck0.get("next_session_plan") != R4B_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if CK_R4C_PREFIX in _ck0.get("notes", "") \
            or CK_R4B_PREFIX not in _ck0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted")
    ids0 = list(_ck0.get("open_issue_ids") or [])
    if len(ids0) != 10 or any(i.startswith("ISSUE-P07-") for i in ids0):
        sys.exit(f"PRECONDITION REFUSAL: ck open_issue_ids drifted ({len(ids0)} ids)")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if MF_R4C_PREFIX in _mf0.get("notes", "") \
            or MF_R4B_PREFIX not in _mf0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail="
                 f"{(ar0[-1][0] if ar0 and ar0[-1] else None)!r}; expected "
                 f"{REG_ROWS_PRE} / {REG_TAIL_PREV})")
    # the TEN historical carriers + r4a/common/r4b: rows PINNED at their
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
    for aid, path, want_session in ((REG_TAIL_PREV, R4B_SCRIPT, PREV_SESSION),
                                    ("ART-P07-0049", R4A_SCRIPT, "S-20261207-036"),
                                    ("ART-P07-0048", COMMON_REL, "S-20261207-036")):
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
    # the R4B deliverable rows: 0031/0033/0037 at v6, reg==disk (stable now)
    for aid, rel in (("ART-P07-0031", INTID_GO),
                     ("ART-P07-0033", MOD006_JSON),
                     ("ART-P07-0037", INTID_TEST_GO)):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != "6" or r[6] != rel or r[12] != PREV_SESSION \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v6 "
                     f"{PREV_SESSION} reg==disk state")
    _rfp = byid.get(FP_ROW_ART)
    if _rfp is None or _rfp[10] != FP_VER_STAY or _rfp[12] != PREV_SESSION \
            or _rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or _rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"PRECONDITION REFUSAL: {FP_ROW_ART} not at the v{FP_VER_STAY} pin")
    # 036 v93 + the snapshot file
    _r036 = _r036_0
    if _r036 is None or _r036[10] != SNAP_VER_PREV \
            or not (_r036[13] or "").startswith("VAL-P06-002 验证记录（v93：") \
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
            or not _v2m[0][15].endswith(V93_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v93 tail state")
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
            or _bt0g[-1][0] != BATCH or _bt0g[-1][10] != "COMPLETED" \
            or _bt0g[-1][9] != "1" or _bt0g[-1][11] != "S-20261207-036/037" \
            or not _bt0g[-1][15].endswith(R4B_BT_CLOSE_TAIL):
        sys.exit("PRECONDITION REFUSAL: batch_tasks not at the R4B closure state")
    if len(_pt0g) - 1 != PT_ROWS_PRE or not _pt0g or not _pt0g[-1] \
            or _pt0g[-1][0] != BATCH or _pt0g[-1][6] != "COMPLETED" \
            or _pt0g[-1][13] != ANCHOR \
            or not _pt0g[-1][14].endswith(R4B_PT_CLOSE_TAIL):
        sys.exit("PRECONDITION REFUSAL: project_tasks not at the R4B closure state")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != PREV_SESSION:
        sys.exit(f"PRECONDITION REFUSAL: session_history rows/tail drifted")
    _fp0 = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(_fp0, 15, "function_progress(pre)")
    if sum(1 for x in _fp0[1:] if x[2] == "R06_IMPLEMENTED") != FP_R06_STAY:
        sys.exit("PRECONDITION REFUSAL: function_progress R06 count drifted")
    _mt0 = common.read_csv(f"{ROOT}/{MT}")
    common.assert_cols(_mt0, 14, "module_tasks(pre)")
    _mtd = {x[0]: x for x in _mt0[1:]}
    for mid, nrec in (("MOD-006", MT_M6_STAY), ("MOD-008", "5")):
        x = _mtd.get(mid)
        if x is None or x[6] != nrec or x[9] != "IN_PROGRESS":
            sys.exit(f"PRECONDITION REFUSAL: module_tasks {mid} not at the "
                     f"rec={nrec}/IN_PROGRESS state")
    # the 10 rework rows at v1 reg==disk for the 10 STATIC faces (asm/pseudo/
    # evidence v1; the analysis.md/metadata rows drift BY DESIGN until the bump)
    for fid, aid, maid, _k, _g, _t, _j, _x, _gt in REPORTS:
        for sid, fn in zip(TARGET_STATIC_IDS[fid],
                           ("disassembly.asm", "pseudocode_ghidra.c",
                            "evidence.json")):
            rel = f"analysis/function_reports/{fid}/{fn}"
            r = byid.get(sid)
            b = open(f"{ROOT}/{rel}", "rb").read()
            if r is None or r[10] != "1" or r[6] != rel \
                    or r[12] != "S-20261130-004" \
                    or r[9] != hashlib.sha256(b).hexdigest() \
                    or r[8] != str(len(b)):
                sys.exit(f"PRECONDITION REFUSAL: {sid} ({rel}) not at the v1 "
                         "reg==disk static face")
        ra = byid.get(aid)
        rm = byid.get(maid)
        if ra is None or ra[10] != "1" or ra[6] != f"analysis/function_reports/{fid}/analysis.md":
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v1 row state")
        if rm is None or rm[10] != "1" or rm[6] != f"analysis/function_reports/{fid}/metadata.json":
            sys.exit(f"PRECONDITION REFUSAL: {maid} not at the v1 row state")
    # the rework face itself: the analysis.md post-state (out-of-band) +
    # the metadata NOT yet re-pinned
    f = report_findings(post=False)
    if f:
        sys.exit("PRECONDITION REFUSAL: rework findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    f = coordinate_evidence_findings()
    if f:
        sys.exit("PRECONDITION REFUSAL: coordinate evidence findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    f = intid_source_findings()
    if f:
        sys.exit("PRECONDITION REFUSAL: intid source findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    # the pre-round bare validator: the drift set must be EXACTLY the
    # out-of-band report face (the 5 analysis.md were written ahead; the
    # metadata joins land in-transaction so they carry no drift)
    import tempfile as _tf
    with _tf.NamedTemporaryFile(suffix=".json", delete=False) as _vh:
        _vjson = _vh.name
    try:
        g = subprocess.run([sys.executable, "-I",
                            f"{ROOT}/automation/validators/p06_validate_registry.py",
                            "--json-out", _vjson, "--executed-at", T],
                           capture_output=True, text=True)
        if g.returncode not in (0, 1):
            sys.exit(f"PRECONDITION REFUSAL: pre-R4C bare validator rc="
                     f"{g.returncode}: {g.stdout[-400:]}")
        _vres = json.load(open(_vjson, encoding="utf-8"))
    finally:
        os.unlink(_vjson)
    want_drift = set(REPORT_AIDS)
    got_drift = {d.get("artifact_id") for d in (_vres.get("drift") or [])}
    if got_drift != want_drift or len(_vres.get("drift") or []) != 5 \
            or _vres.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: pre-R4C bare validator drift "
                 f"{sorted(got_drift)!r} != the out-of-band face "
                 f"{sorted(want_drift)!r} / missing {_vres.get('missing')!r}")
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/app"],
                       capture_output=True, text=True)
    if r.returncode != 0 or r.stdout.strip():
        sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean: {r.stdout.strip()[:200]}")

    # ---- dry-run: build everything read-only, refuse before any write ----
    meta_blobs = {fid: build_metadata_v2(fid) for fid, _a, _m, _k, _g, _t,
                  _j, _x, _gt in REPORTS}
    new_bt = build_bt_note(_bt0g)
    new_pt = build_pt_note(_pt0g)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)
    new_ar = build_registry(ar0, T, meta_blobs)
    final_rows = len(new_ar) - 1
    if final_rows != FINAL_ROWS:
        sys.exit(f"DRY-RUN FAIL: final rows {final_rows} != {FINAL_ROWS}")
    # §12 scan over this round's changed face + all new record texts
    scan_files = [os.path.abspath(__file__)] + [
        f"{ROOT}/analysis/function_reports/{fid}/{fn}"
        for fid, _a, _m, _k, _g, _t, _j, _x, _gt in REPORTS
        for fn in ("analysis.md", "metadata.json")]
    common.scan_new_files("production", scan_files,
                          extra_exclude=(BINARY_ID.split(":")[1],))
    common.scan_new_record_texts(
        CK_R4C_NOTE.replace("{T}", T), MF_R4C_NOTE.replace("{T}", T),
        SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T), SH_ROW_NOTES.replace("{T}", T),
        SH_ROW_ARTS, R4C_CK_NEXT_PLAN, V94_FOLLOW, SNAP94_DESC, SELF_DESC,
        BT_R4C_NOTE, PT_R4C_NOTE, SFX_ANA, SFX_MET,
        *(x[1] + x[2] + x[3] for x in VR_ROWS_SPEC),
        *(erratum_bullet(r[1], r[4], r[8]) for r in REPORTS))

    # ============ Transaction: everything inside one envelope ============
    plane = [REG, SNAP, VR, IT, SH, CK, MF, BT, PT, FP, MT,
             "AGENTS.md", EVREG, INTID_GO, INTID_TEST_GO, MOD006_JSON,
             MOD008_JSON, LOG_GO, "reconstruction/go.mod", ELF_REL,
             R4B_SCRIPT, R4A_SCRIPT, COMMON_REL,
             R3Y_SCRIPT, R3X_SCRIPT, R3W_SCRIPT, R3V_SCRIPT, R3U_SCRIPT,
             R3T_SCRIPT, R3S_SCRIPT, R3R_SCRIPT, R3P_SCRIPT, R3O_SCRIPT,
             R3Z_SCRIPT, R3M_SCRIPT, R3N_SCRIPT] \
        + [rel for _aid, rel in REWORK_ROWS] \
        + list(B25_PSEUDO) \
        + [rel for (rel,) in TARGET_STATIC]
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
        for fid, _a, _m, _k, _g, _t, _j, _x, _gt in REPORTS:
            common.atomic_write(
                f"{ROOT}/analysis/function_reports/{fid}/metadata.json",
                meta_blobs[fid].encode("utf-8"))

        # ---- the registry: the 10 rework bumps + the self row ----
        new_ar = build_registry(ar0, T, meta_blobs)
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
        r36[13] = SNAP94_DESC
        r36[14] = "VERIFIED"
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")

        # ---- 盘面重算: every pin must match the on-disk bytes ----
        _arf = common.read_csv(f"{ROOT}/{REG}")
        _b = {x[0]: x for x in _arf[1:]}
        for fid, aid, maid, _k, _g, _t, _j, _x, _gt in REPORTS:
            for aid2, rel in ((aid, f"analysis/function_reports/{fid}/analysis.md"),
                              (maid, f"analysis/function_reports/{fid}/metadata.json")):
                if _b[aid2][9] != common.sha256(f"{ROOT}/{rel}") \
                        or _b[aid2][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                    sys.exit(f"FATAL: the bumped {aid2} pin does not match the "
                             "on-disk bytes (盘面重算 mismatch)")
        if _b[SELF_ART][9] != common.sha256(os.path.abspath(__file__)) \
                or _b[SELF_ART][8] != str(os.path.getsize(os.path.abspath(__file__))):
            sys.exit("FATAL: the self-row pin does not match the on-disk "
                     "script bytes (盘面重算 mismatch)")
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
                     ("AGENTS.md", EVREG, IT, FP, MT, INTID_GO, INTID_TEST_GO,
                      MOD006_JSON, MOD008_JSON, LOG_GO, "reconstruction/go.mod",
                      ELF_REL,
                      R4B_SCRIPT, R4A_SCRIPT, COMMON_REL,
                      R3Y_SCRIPT, R3X_SCRIPT, R3W_SCRIPT, R3V_SCRIPT,
                      R3U_SCRIPT, R3T_SCRIPT, R3S_SCRIPT, R3R_SCRIPT,
                      R3P_SCRIPT, R3O_SCRIPT, R3Z_SCRIPT, R3M_SCRIPT,
                      R3N_SCRIPT)
                     + tuple(rel for _a, rel in REWORK_ROWS)
                     + B25_PSEUDO
                     + tuple(rel for (rel,) in TARGET_STATIC)])
        # the IT file: byte-identical (zero-touch)
        if common.read_csv(f"{ROOT}/{IT}") != [r[:] for r in _it0g]:
            sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker rows modified")
        # the FP/MT files: byte-identical (zero-touch)
        if common.read_csv(f"{ROOT}/{FP}") != [r[:] for r in _fp0] \
                or common.read_csv(f"{ROOT}/{MT}") != [r[:] for r in _mt0]:
            sys.exit("FATAL: ZERO-TOUCH violated: function_progress/"
                     "module_tasks rows modified")
        # the BT/PT files: only the B26 rows move (in place)
        if common.read_csv(f"{ROOT}/{BT}")[:BT_ROWS_PRE - 1] != \
                [r[:] for r in _bt0g[:BT_ROWS_PRE - 1]]:
            sys.exit("FATAL: ZERO-TOUCH violated: batch_tasks pre-B26 rows modified")
        if common.read_csv(f"{ROOT}/{PT}")[:PT_ROWS_PRE - 1] != \
                [r[:] for r in _pt0g[:PT_ROWS_PRE - 1]]:
            sys.exit("FATAL: ZERO-TOUCH violated: project_tasks pre-B26 rows modified")
        # SH stays append-only (a byte prefix); VR's pre-round rows are
        # byte-preserved EXCEPT the VAL-P06-002 row (the v94 follow update)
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
        # the report fix stayed surgical: each analysis.md gained ONLY the
        # gate block, lost ONLY the comment line, gained ONLY the bullet —
        # asserted by report_findings(post=True) below pre-gate? (verify
        # re-runs it; here the metadata pin is the written state)
        f = report_findings(post=True)
        if f:
            sys.exit("FATAL: rework findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))
        f = coordinate_evidence_findings()
        if f:
            sys.exit("FATAL: coordinate evidence findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))
        f = intid_source_findings()
        if f:
            sys.exit("FATAL: intid source findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))

        # ---- POST-WRITE TERMINAL GATE: strictly sequential ----
        # common self-test -> r4c self-test -> r4c verify -> bare -> gofmt.
        # --test-refusal NEVER concurrent (it runs post-closure, alone).
        for path, args, marker, vid in (
                (f"{ROOT}/{COMMON_REL}", ("--self-test",), "SELF-TEST PASS",
                 "VAL-P07-026"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS",
                 "VAL-P07-027"),
                (os.path.abspath(__file__), ("--verify",), "R4C VERIFY PASS",
                 "VAL-P07-029")):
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
                     f"{g.returncode}, VR row VAL-P07-030); rolling back all "
                     f"files\ngave: {g.stdout[-400:]}")
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/app"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"FATAL: terminal gate failed (gofmt -l not clean, VR row "
                     f"VAL-P07-031); rolling back all files\n"
                     f"{r.stdout.strip()[:200]}")
    except BaseException:
        common.rollback(states)
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY
    print("OK P07-B26 B26 re-review remediation written with anchor " + T)
    print(f"  the external-review FAIL (object bd11d49) REFUTED by the "
          f"three-layer evidence table (5/5 functions gate-first: asm line "
          f"order, report coordinate lines, ELF raw bytes); the 5 analysis.md "
          f"re-sequenced gate-first + erratum bullets ({', '.join(REPORT_AIDS)} "
          f"v2), the 5 metadata.json pins re-pinned in-transaction "
          f"({', '.join(REPORT_MAIDS)} v2); intid.go/intid_test.go/MOD-006/FP/"
          f"MT byte-zero-touch (the review's Get-first would CREATE a real "
          f"divergence); BT/PT P07-B26 remediation records appended with the "
          f"arbitration request; the ck pointer {SESSION} (== the "
          f"session_history tail {SH_ROWS_FINAL} rows), completed/batch KEPT "
          f"P07-B26 (no delivery-pointer flip); the self row {SELF_ART} "
          f"(registry {FINAL_ROWS} rows tail {SELF_ART}, v1, reg==disk, "
          f"importing p07_register_common); 036 v{SNAP_VER_NEW} ({FINAL_ROWS} "
          f"rows PASS 0 drift, gate-validated); the historical carriers "
          f"0036..0050 byte-untouched and NOT bumped; gofmt -l zero output; "
          f"the tests NOT claimed to have run (compile R07/P09, go build "
          f"BLOCKED — go.sum + DEP-082); the terminal gate ran sequentially "
          f"INSIDE the envelope: common --self-test -> r4c --self-test -> "
          f"r4c --verify -> the bare validator -> gofmt, every rc and VR "
          f"marker checked")


# --------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the R4C terminal state "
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
    for fid, aid, maid, _k, _g, _t, _j, _x, _gt in REPORTS:
        for aid2, rel, sfx in ((aid, f"analysis/function_reports/{fid}/analysis.md", SFX_ANA),
                               (maid, f"analysis/function_reports/{fid}/metadata.json", SFX_MET)):
            r = byid.get(aid2)
            b = open(f"{ROOT}/{rel}", "rb").read()
            if r is None or r[10] != "2" or r[12] != SESSION or r[6] != rel \
                    or not (r[13] or "").endswith(sfx) \
                    or r[9] != hashlib.sha256(b).hexdigest() \
                    or r[8] != str(len(b)):
                sys.exit(f"VERIFY FAIL: {aid2} not at the v2 {SESSION} "
                         "reg==disk state")
        for sid, fn in zip(TARGET_STATIC_IDS[fid],
                           ("disassembly.asm", "pseudocode_ghidra.c",
                            "evidence.json")):
            rel = f"analysis/function_reports/{fid}/{fn}"
            r = byid.get(sid)
            b = open(f"{ROOT}/{rel}", "rb").read()
            if r is None or r[10] != "1" or r[6] != rel \
                    or r[12] != "S-20261130-004" \
                    or r[9] != hashlib.sha256(b).hexdigest() \
                    or r[8] != str(len(b)):
                sys.exit(f"VERIFY FAIL: {sid} ({rel}) not at the frozen v1 "
                         "reg==disk static face (zero-touch violated)")
    # the TEN historical carriers + r4a/common/r4b: rows STILL at their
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
    for aid, path, want_session in ((REG_TAIL_PREV, R4B_SCRIPT, PREV_SESSION),
                                    ("ART-P07-0049", R4A_SCRIPT, "S-20261207-036"),
                                    ("ART-P07-0048", COMMON_REL, "S-20261207-036")):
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
    # the R4B deliverable face stays byte-stable (zero-touch this round)
    for aid, rel in (("ART-P07-0031", INTID_GO),
                     ("ART-P07-0033", MOD006_JSON),
                     ("ART-P07-0037", INTID_TEST_GO)):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != "6" or r[6] != rel or r[12] != PREV_SESSION \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the stable v6 "
                     f"{PREV_SESSION} reg==disk state (zero-touch violated)")
    rfp = byid.get(FP_ROW_ART)
    if rfp is None or rfp[10] != FP_VER_STAY or rfp[12] != PREV_SESSION \
            or rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the stable v{FP_VER_STAY} "
                 "pin of function_progress.csv")
    f = report_findings(post=True)
    if f:
        sys.exit("VERIFY FAIL: rework findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    f = coordinate_evidence_findings()
    if f:
        sys.exit("VERIFY FAIL: coordinate evidence findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    f = intid_source_findings()
    if f:
        sys.exit("VERIFY FAIL: intid source findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP94_DESC:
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
    if ck.get("next_session_plan") != R4C_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("last_completed_task_id") != BATCH \
            or ck.get("current_batch_id") != BATCH \
            or ck.get("current_module_id") != "MOD-006":
        sys.exit("VERIFY FAIL: checkpoint completed/batch/module pointers "
                 f"must stay {BATCH}/MOD-006 (a remediation round: no flip)")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    ids = list(ck.get("open_issue_ids") or [])
    if len(ids) != 10 or any(i.startswith("ISSUE-P07-") for i in ids):
        sys.exit(f"VERIFY FAIL: ck open_issue_ids drifted ({len(ids)} ids)")
    if CK_R4C_PREFIX not in ck.get("notes", "") \
            or CK_R4B_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    s38 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s38) != 1 or s38[0][4] != TASK \
            or s38[0][3] != "P07" or s38[0][1] != "2026-12-07" \
            or s38[0][8] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    s37 = [x for x in sh[1:] if x and x[0] == PREV_SESSION]
    if len(s37) != 1 or s37[0][4] != TASK \
            or s37[0][8] != "28":
        sys.exit(f"VERIFY FAIL: the {PREV_SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != "
                 f"{SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_OK \
            or MF_R4C_PREFIX not in mf.get("notes", "") \
            or MF_R4B_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/R4C paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    _v2 = [x for x in vr[1:] if x and x[0] == VAL002]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(V94_FOLLOW) \
            or V93_FOLLOW not in _v2[0][15]:
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v94 follow state")
    _v7 = [x for x in vr[1:] if x and x[0].startswith("VAL-P07-")]
    _spec = [vid for vid, _n, _e, _a, _m in VR_ROWS_SPEC]
    _n = len(_spec)
    if ([x[0] for x in _v7[-_n:]] != _spec
            or any(x[10] != "PASS" or x[14] != r36[11] for x in _v7[-_n:])):
        sys.exit("VERIFY FAIL: the VAL-P07-025..033 rows missing/not-PASS/"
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
            or not bt[-1][15].endswith(BT_R4C_NOTE):
        sys.exit("VERIFY FAIL: batch_tasks not at the R4C remediation-note state")
    pt = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(pt, 15, "project_tasks(verify)")
    if len(pt) - 1 != PT_ROWS_PRE or not pt or not pt[-1] \
            or pt[-1][0] != BATCH or pt[-1][6] != "COMPLETED" \
            or pt[-1][13] != ANCHOR \
            or not pt[-1][14].endswith(PT_R4C_NOTE):
        sys.exit("VERIFY FAIL: project_tasks not at the R4C remediation-note state")
    fp = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(fp, 15, "function_progress(verify)")
    n06 = sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED")
    if n06 != FP_R06_STAY:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != {FP_R06_STAY}")
    mt = common.read_csv(f"{ROOT}/{MT}")
    common.assert_cols(mt, 14, "module_tasks(verify)")
    _mtd = {x[0]: x for x in mt[1:]}
    if _mtd.get("MOD-006", [""] * 14)[6] != MT_M6_STAY \
            or _mtd.get("MOD-006", [""] * 14)[9] != "IN_PROGRESS" \
            or _mtd.get("MOD-008", [""] * 14)[6] != "5":
        sys.exit("VERIFY FAIL: module_tasks MOD-006/008 recon counts drifted")
    scan_files = [os.path.abspath(__file__)] + [
        f"{ROOT}/analysis/function_reports/{fid}/{fn}"
        for fid, _a, _m, _k, _g, _t, _j, _x, _gt in REPORTS
        for fn in ("analysis.md", "metadata.json")]
    common.scan_new_files("VERIFY", scan_files,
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
    print(f"R4C VERIFY PASS: the B26 external-review FAIL (object bd11d49) "
          f"refuted by the three-layer evidence table (5/5 functions "
          f"gate-first: asm line order 15<23, report coordinate lines, ELF "
          f"raw bytes gate=e8 rel32->0xd174c0 + 84c0 + 7542 -> XOR, "
          f"Get=ffd2); the 5 analysis.md re-sequenced gate-first + erratum "
          f"bullets ({', '.join(REPORT_AIDS)} v2); the 5 metadata.json pins "
          f"re-pinned ({', '.join(REPORT_MAIDS)} v2); intid.go/intid_test.go/"
          f"MOD-006/FP/MT byte-zero-touch with the source gate-first order "
          f"re-asserted; BT/PT P07-B26 remediation records + the arbitration "
          f"request; the ck pointer {SESSION} == the session_history tail "
          f"({SH_ROWS_FINAL} rows), completed/batch KEPT P07-B26; the self "
          f"row {SELF_ART} v1 reg==disk (registry {FINAL_ROWS} rows); 036 "
          f"v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift); the historical "
          f"carriers 0036..0050 byte-untouched and NOT bumped (0034 frozen "
          f"v6 re-audited; the full-depth predecessor list is EMPTY per "
          f"AGENTS sec.12.1); gofmt -l zero output; the tests NOT claimed to "
          f"have run (compile R07/P09, go build BLOCKED — go.sum + DEP-082, "
          f"recorded not claimed); bare validator 0 drift against {ROOT}")


# ------------------------------ refusal drill --------------------------------

def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R4C records; every
    run leaves all files byte-unchanged. NEVER concurrent with verify/
    self-test (strictly sequential)."""
    def _snapshot():
        files = [REG, SNAP, VR, IT, SH, CK, MF, BT, PT, FP, MT, EVREG,
                 INTID_GO, MOD006_JSON, COMMON_REL, R4B_SCRIPT,
                 "analysis/function_reports/FUNC-0xd1b5a0/analysis.md",
                 "analysis/function_reports/FUNC-0xd1b5a0/metadata.json"]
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
    # (b) a pre-present R4C checkpoint paragraph
    ck = json.load(open(f"{ROOT}/{CK}"))
    ck["notes"] += CK_R4C_NOTE.replace("{T}", T)
    open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
        json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-b FAIL: {r.stderr[-300:]}"
    common.atomic_write(f"{ROOT}/{CK}", pre[f"{ROOT}/{CK}"])
    _check(pre, "b")
    # (c) a pre-present R4C manifest paragraph
    mf = json.load(open(f"{ROOT}/{MF}"))
    mf["notes"] += MF_R4C_NOTE.replace("{T}", T)
    open(f"{ROOT}/{MF}", "w", encoding="utf-8").write(
        json.dumps(mf, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-c FAIL: {r.stderr[-300:]}"
    common.atomic_write(f"{ROOT}/{MF}", pre[f"{ROOT}/{MF}"])
    _check(pre, "c")
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R4C "
          "checkpoint paragraph / pre-present R4C manifest paragraph -> "
          "ONE-SHOT GUARD refusals; every drill left the plane "
          "byte-unchanged")


# -------------------------------- self-test ----------------------------------

def run_self_test():
    _t = ANCHOR
    # the report table structural invariants: 5 unique rows, the family shape
    assert len(REPORTS) == 5
    assert len(set(r[0] for r in REPORTS)) == 5
    assert len(set(r[1] for r in REPORTS)) == 5
    assert len(set(r[2] for r in REPORTS)) == 5
    assert len(set(r[3] for r in REPORTS)) == 5
    for fid, _a, _m, key, gate, test, jnz, xor, get in REPORTS:
        assert int(get, 16) - int(gate, 16) == 0x23, fid
        assert int(xor, 16) - int(get, 16) == 0x28, fid
        assert int(jnz, 16) - int(gate, 16) == 7, fid
        assert int(test, 16) - int(gate, 16) == 5, fid
        assert "prcess" not in key or key == "mm_api_do_prcess_cost"
    # the erratum bullet carries the session + the per-function coordinates
    _bullet = erratum_bullet("ART-P06-2415", "0x00d1b5c0", "0x00d1b5e3")
    assert "S-20261207-038" in _bullet and "ART-P06-2415 v2" in _bullet \
        and "bd11d49" in _bullet and "0x00d1b5c0" in _bullet \
        and "0x00d1b5e3" in _bullet and "无需改动" in _bullet
    # _go_block_findings: the good block passes; the R3Y negative battery
    _good = ('    if util.ContextIsNil(c) {        // CALL util.ContextIsNil '
             '@0x00d1b5c0；TEST AL,AL 0x00d1b5c5；JNZ 0x00d1b5c7 → 独立零值块\n'
             '        return 0                  // XOR EAX,EAX @0x00d1b60b\n'
             '    }\n'
             '    initTime, exist := c.Get("mm_api_text_sensi_cost")   // CALL '
             'RDX 0x00d1b5e3\n'
             '    if !exist || initTime == nil {     // TEST\n'
             '        return 0\n'
             '    }\n')
    assert _go_block_findings("F", _good, "lead " + _bullet + " tail",
                              "0x00d1b5c0", "0x00d1b5e3", _bullet) == []
    _bad_order = _good.replace(
        '    if util.ContextIsNil(c) {', 'XXX', 1).replace(
        'XXX        // CALL', '    initTime := 0  // CALL', 1)
    _bad_order = ('    initTime, exist := c.Get("mm_api_text_sensi_cost")\n'
                  '    // ContextIsNil(c) 前置闸：CALL util.ContextIsNil '
                  '@0x00d1b5c0\n'
                  '    if !exist { return 0 }\n')
    _f = _go_block_findings("F", _bad_order, _bullet, "0x00d1b5c0",
                            "0x00d1b5e3", _bullet)
    assert _f and any("Get before" in x for x in _f), _f
    _f = _go_block_findings("F", _good, "no bullet here", "0x00d1b5c0",
                            "0x00d1b5e3", _bullet)
    assert any("erratum bullet missing" in x for x in _f)
    _f = _go_block_findings("F", _good, _bullet, "0x00lost",
                            "0x00d1b5e3", _bullet)
    assert any("coordinate lost" in x for x in _f)
    _old_comment = ('    // ContextIsNil(c) 前置闸：CALL util.ContextIsNil '
                    '@0x00d1b5c0\n' + _good)
    _f = _go_block_findings("F", _old_comment, _bullet, "0x00d1b5c0",
                            "0x00d1b5e3", _bullet)
    assert any("comment-form gate line survives" in x for x in _f)
    _f = _go_block_findings("F", _good.replace(
        'if util.ContextIsNil(c) {', 'if util.ContextIsNil(c) x {', 1),
        _bullet, "0x00d1b5c0", "0x00d1b5e3", _bullet)
    assert any("front if-gate block missing" in x for x in _f)
    # the metadata patch pair: pos + spent + shape negatives
    _pin = {"size": 6008, "sha256": "a" * 64}
    _old, _new = metadata_patch_pair(_pin, 6500, "b" * 64)
    assert '"size": 6008' in _old and '"size": 6500' in _new \
        and '"sha256": "' + "a" * 64 in _old and '"sha256": "' + "b" * 64 in _new
    try:
        metadata_patch_pair({"size": 6500, "sha256": "b" * 64}, 6500, "b" * 64)
        sys.exit("SELF-TEST FAIL: the spent metadata pin accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    try:
        metadata_patch_pair({"size": "x"}, 6500, "b" * 64)
        sys.exit("SELF-TEST FAIL: the drifted metadata pin accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    # the builders on synthetic rows (positive + spent negatives)
    _bt = [["h"] * 16,
           [BATCH, "MOD-006", "n", "s", "f", "28", "c", "d", "1", "1",
            "COMPLETED", "S-20261207-036/037", "i", "o", "a",
            "notes" + R4B_BT_CLOSE_TAIL]]
    _bt2 = build_bt_note(_bt)
    assert _bt2[1][15].endswith(BT_R4C_NOTE) and R4B_BT_CLOSE_TAIL in _bt2[1][15]
    try:
        build_bt_note(_bt2)
        sys.exit("SELF-TEST FAIL: the spent BT note accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _pt = [["h"] * 15,
           [BATCH, "P07", "n", "d", "P07-B25", "", "COMPLETED", "AI",
            BATCH, "i", "o", "a", _t, _t,
            "notes" + R4B_PT_CLOSE_TAIL]]
    _pt2 = build_pt_note(_pt)
    assert _pt2[1][14].endswith(PT_R4C_NOTE)
    try:
        build_pt_note(_pt2)
        sys.exit("SELF-TEST FAIL: the spent PT note accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _ck = {"notes": "前文" + CK_R4B_PREFIX,
           "last_session_id": PREV_SESSION,
           "last_completed_task_id": BATCH, "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": BATCH,
           "current_module_id": "MOD-006",
           "last_checkpoint_time": PREV_ANCHOR,
           "next_session_plan": R4B_CK_NEXT_PLAN,
           "open_issue_ids": ["ISSUE-P06-050", "ISSUE-P06-051"]}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), _t)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["last_completed_task_id"] == BATCH  # KEPT (no flip)
    assert _ck2["current_batch_id"] == BATCH         # KEPT
    assert _ck2["next_session_plan"] == R4C_CK_NEXT_PLAN
    assert _ck2["open_issue_ids"] == ["ISSUE-P06-050", "ISSUE-P06-051"]
    assert _ck2["notes"].startswith("前文") and CK_R4C_PREFIX in _ck2["notes"] \
        and CK_R4B_PREFIX in _ck2["notes"]
    _bad = json.loads(json.dumps(_ck))
    _bad["next_session_plan"] = "drifted"
    try:
        build_ck(_bad, _t)
        sys.exit("SELF-TEST FAIL: the drifted ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_ck))
    _bad["last_completed_task_id"] = "P07-B25"
    try:
        build_ck(_bad, _t)
        sys.exit("SELF-TEST FAIL: the flipped ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _mf = {"status": MF_STATUS_OK, "notes": "lead" + MF_R4B_PREFIX,
           "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), _t)
    assert _mf2["status"] == MF_STATUS_OK and _mf2["binary_id"] == BINARY_ID
    assert _mf2["notes"].endswith(MF_R4C_NOTE.replace("{T}", _t))
    try:
        build_mf(_mf2, _t)
        sys.exit("SELF-TEST FAIL: the duplicate R4C paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _sh2 = build_sh([["h"] * 14, [PREV_SESSION] + ["y"] * 13], _t)
    assert len(_sh2) == 3 and _sh2[2][0] == SESSION and _sh2[2][4] == TASK \
        and _sh2[2][8] == "0" and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, _t)
        sys.exit("SELF-TEST FAIL: the duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _vr = [["h"] * 16,
           [VAL002] + ["x"] * 13 + [PREV_ANCHOR, "tail" + V93_FOLLOW],
           [VR_TAIL_PREV] + ["x"] * 15]
    _vr2 = build_vr(_vr, _t)
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(V94_FOLLOW)
    assert [x[0] for x in _vr2[3:]] == [vid for vid, _n, _e, _a, _m in VR_ROWS_SPEC]
    assert _vr2[3][3] == SELF_ART and _vr2[4][3] == "ART-P07-0048" \
        and _vr2[4][13] == "ART-P07-0048"
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: the duplicate VR markers accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the registry builders on synthetic rows (bumps + self row, spent refusal)
    _blob_met = '# synthetic metadata bytes\n'
    _ar = [["h"] * 16, [REG_TAIL_PREV] + ["x"] * 15]
    for fid, aid, maid, _k, _g, _t2, _j, _x, _gt in REPORTS:
        _ar.append([aid, "T", "B", "", "", "FUNCTION_ANALYSIS",
                    f"analysis/function_reports/{fid}/analysis.md", "MD",
                    "1", "0" * 64, "1", "2026-11-30T04:35:34Z", "S-20261130-004",
                    "old desc", "VERIFIED", ""])
        _ar.append([maid, "T", "B", "", "", "FUNCTION_REPORT_METADATA",
                    f"analysis/function_reports/{fid}/metadata.json", "JSON",
                    "1", "0" * 64, "1", "2026-11-30T04:35:34Z", "S-20261130-004",
                    "old desc", "VERIFIED", ""])
    _ar2 = build_registry(_ar, _t, {fid: _blob_met for fid, _a, _m, _k, _g,
                                    _t2, _j, _x, _gt in REPORTS})
    assert [x[0] for x in _ar2[1:]] == ([REG_TAIL_PREV]
        + [x for fid, a, m, _k, _g, _t2, _j, _x, _gt in REPORTS for x in (a, m)]
        + [SELF_ART])
    _r15 = [x for x in _ar2[1:] if x[0] == "ART-P06-2415"][0]
    assert _r15[10] == "2" and _r15[12] == SESSION \
        and _r15[13].endswith(SFX_ANA) \
        and _r15[9] == common.sha256(
            f"{ROOT}/analysis/function_reports/FUNC-0xd1b5a0/analysis.md")
    # NOTE: the synthetic registry build exercises the row mechanics only —
    # the analysis.md blobs come from the live disk by design (the dry-run
    # preconditions pin their state; the metadata blobs take the synthetic
    # path here).
    try:
        build_registry(_ar2, _t, {fid: _blob_met for fid, _a, _m, _k, _g,
                                  _t2, _j, _x, _gt in REPORTS})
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
    # the live three-layer evidence table (read-only; pre/post both valid)
    assert coordinate_evidence_findings() == []
    assert intid_source_findings() == []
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
    print("SELF-TEST PASS: the report table 5-unique with the family shape "
          "(gate+0x23=get, get+0x28=xor); the erratum bullet carries the "
          "session/aid/coordinates/refusal-rationale; _go_block_findings "
          "passes the good block and flags the R3Y negative battery (Get "
          "before gate / missing bullet / lost coordinate / surviving "
          "comment-form gate line / missing if-gate block); the metadata "
          "patch pair refuses spent/drifted pins; the BT/PT note builders "
          "append after the R4B closure tails and refuse spent; the ck "
          "builder KEEPS completed/batch and refuses drifted/flipped states; "
          "the mf builder refuses the spent paragraph; the SH builder "
          "appends functions_completed=0; the VR builder couples VAL-P06-002 "
          "to v94 and appends VAL-P07-025..033; the registry builders bump "
          "the 10 rework rows from the new bytes and append the self row, "
          "refusing spent states; CK/MF/BT/PT/VR/IT/SH/FP/MT live "
          "byte-round-trips; the live three-layer evidence table returns "
          "zero findings; sec.12 boundary positives/negatives")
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
