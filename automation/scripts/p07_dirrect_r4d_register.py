#!/usr/bin/env python3
"""P07-B27 R4D closure-batch delivery round (ART-P07-0052, S-20261207-039).

The B26 external-review FAIL was ARBITRATED IN OUR FAVOR (the R4C three-layer
evidence table was accepted by the re-review: the finding was an evidence-
surface misread, not a source defect; the zero-source-change stance stands).
That arbitration unlocks B27, and THIS round delivers it: the LAST 14 intid
functions (MOD-006 intid package 88/88 COMPLETE — all six assertion-descriptor
families closed, zero placeholders):

  bool 8  @0xf3a500: IsRetrievalEmptyBool / IsSafetyModelPromptOversizedBool /
          IsOpenLocationSuffixBool / IsPrivateBool / IsThirdRiskBool /
          IsContentFilterBool / IsStreamBool / IsSafeBool — per-report
          divergence甄别: IsRetrievalEmptyBool / IsPrivateBool /
          IsContentFilterBool default TRUE on BOTH zero paths (MOV EAX,0x1 —
          retrieval-empty/private/filtered semantics default true), the other
          5 default false (XOR EAX,EAX); the third_risk key has NO is_ prefix
          (ELF-read, kept as-is).
  float64 1 @0xf3a600: ModelUsageFloat — DWARF returns float64, the assertion
          returns the value as-is (MOVSD XMM0,[RBX]); zero paths return 0.0.
  time.Time 1 @0x10c7ca0: InitTime — the STRUCT descriptor (24B wall/ext/loc),
          DWARF returns time.Time; the family-unique divergence: ALL THREE
          failure paths fall back to time.Now() (CALL 0x4d8300 twice), not a
          zero value; the 24B value is returned via RAX/RBX/RCX.
  int 4   @0xf3a640 (the int-assertion remainder): CompletionsParamNInt /
          CompletionsDefaultMaxTokens / PromptPrefixTokensInt /
          AdmPreReportUsePidInt.

Per-report discrimination (NOT one template): every function took (a) its
assertion descriptor from the report's own coordinate lines; (b) its return
form from the DWARF prototype (~r0 type); (c) its zero-path return values;
(d) its key@coordinate forensics. The FUNC-0xd1a9a0 report STILL carries the
known pseudocode-block-order evidence-surface defect (the Get line written
before the gate comment) — implemented PER COORDINATES (gate first; the asm
line order 15<23 was mechanically re-verified per function); the report is
NOT touched this round (out of scope), disclosed in the record.

The delivered face (out-of-band, asserted + registered by THIS script):
  1. intid.go 74 -> 88 functions (a NEW "time" import; the header flipped to
     88/88 全量交付; the 14 members appended in address order with per-function
     coordinate headers).
  2. intid_test.go: intCases += 4 (12), the boolCases 8-row table WITH the
     default-divergence column, the ModelUsageFloat block (float64 literal),
     the InitTime block (a time.Time value + time.Now() freshness asserts).
  3. MOD-006.json IN-transaction: 74 -> 88 mappings, summary implemented=88/88,
     the partial-delivery note gains the COMPLETION statement.

Registration: FP 14 rows R01 -> R06 (R06 115 -> 129, artifact_ids gain
ART-P07-0031+ART-P07-0033; ART-P02-002 v32 -> v33); 0031/0033/0037 v6 -> v7;
MT MOD-006 rec 74 -> 88 AND status -> COMPLETED (the table's own vocabulary;
88/88 with zero placeholders meets the row's acceptance criteria; the R07
compile caveat recorded as-is); BT/PT gain the NEW P07-B27 row opened and
closed IN THE SAME TRANSACTION (actual=1, the B22/R3 same-round precedent)
and the B26 rows gain the arbitration-passed unlock note; the ck delivery
pointer FLIPS (last_completed_task_id P07-B26 -> P07-B27, current_batch_id
P07-B26 -> P07-B27), last_session=S-20261207-039, the plan rewritten; the
manifest gains the English paragraph (status untouched); the SH row appended
(functions_completed=14); the snapshot regenerates at v95 (3947+1=3948 rows:
3947 + the ART-P07-0052 self row importing p07_register_common); the VR gains
VAL-P07-034..041.

ZERO-TOUCH: the historical carrier sources 0036..0051 byte-untouched with
their registry rows NOT bumped; MOD-008.json; EVREG; IT (104 rows); AGENTS.md;
the frozen 0014-0016 face; the 6 B25 rework rows (v2); the 10 B26 MMApi rework
rows (v2, S-20261207-038); the 9 B25 Ghidra pseudocode files; the 14 target
dirs' disassembly.asm/pseudocode_ghidra.c/evidence.json (v1); original/app;
the FUNC-0xd1a9a0 report itself (out of scope, disclosed).

Depth-switch semantics per AGENTS sec.12.1: TPG_VERIFY_DEPTH=shallow (the
default) spawns no predecessors; =full spawns VERIFY_PREDECESSORS — empty
since R4A. --test-refusal rewrites REG/CK/MF temporarily and MUST NOT run
concurrently with --verify / --self-test. The --verify rc is judged directly,
never through a pipe.

Usage: p07_dirrect_r4d_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-refusal
"""
import hashlib, json, os, re, struct, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
VERIFY_SHALLOW = os.environ.get("TPG_VERIFY_DEPTH", "shallow") != "full"
VERIFY_PREDECESSORS = ()  # empty since R4A (the ISSUE-P07-001 resolution)

BATCH = "P07-B27"
TASK = "P07-B27"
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

SCRIPT_REL = "automation/scripts/p07_dirrect_r4d_register.py"
SELF_ART = "ART-P07-0052"          # the next free id after the 0051 tail
SNAP_ROW = "ART-P06-036"
VAL002 = "VAL-P06-002"
FP_ROW_ART = "ART-P02-002"
R3M_ART = "ART-P07-0034"

SESSION = "S-20261207-039"
ANCHOR = "2026-12-07T00:00:00Z"
PREV_SESSION = "S-20261207-038"        # the R4C round
PREV_ANCHOR = "2026-12-07T00:00:00Z"   # == the R4C anchor
R3Z_SESSION = "S-20261204-035"         # the carrier terminal session
R3X_SESSION = "S-20261201-033"         # the 0034/0031/0033/0037 pin session
R3Y_SESSION = "S-20261204-034"         # the B25 rework-row session
R4C_SESSION = "S-20261207-038"         # the B26 MMApi rework-row session
BATCH_B26 = "P07-B26"

BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

SNAP_VER_PREV = "94"
SNAP_VER_NEW = "95"
FINAL_ROWS = 3948      # 3947 + the 0052 self row
REG_ROWS_PRE = 3947
REG_TAIL_PREV = "ART-P07-0051"
SH_ROWS_PRE = 119
SH_ROWS_FINAL = 120
VR_ROWS_PRE = 48
VR_TAIL_PREV = "VAL-P07-033"
IT_ROWS = 104          # zero-touch count this round
BT_ROWS_PRE = 26       # +1 new B27 row -> 27
BT_ROWS_FINAL = 27
PT_ROWS_PRE = 112      # +1 new B27 row -> 113
PT_ROWS_FINAL = 113
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
FP_R06_PRE = 115
FP_R06_NEW = 129       # 115 + the 14 B27 rows
FP_VER_PREV = "32"
FP_VER_NEW = "33"
MT_M6_PRE = "74"
MT_M6_NEW = "88"
INTID_GO = "reconstruction/app/internal/pkg/intid/intid.go"
INTID_TEST_GO = "reconstruction/app/internal/pkg/intid/intid_test.go"
MOD006_JSON = "analysis/reconstruction/source_mapping/MOD-006.json"
MOD008_JSON = "analysis/reconstruction/source_mapping/MOD-008.json"
LOG_GO = "reconstruction/app/internal/pkg/log/log.go"
ELF_REL = "original/app"

# ---- the 14 B27 members (fid, name, fam, key, key_va, klen, klen_hex, gate,
# get, lea, desc, dwarf_line, ie, callers, bool_default_or_None). All
# coordinates report/ELF/asm-measured; the gate CALL targets 0xd174c0 =
# util.ContextIsNil; the Get CALL RDX sits at gate+0x23 in every member. ----
MEMBERS = (
    ("FUNC-0xd18720", "ModelUsageFloat", "float64", "model_usage",
     0x10f92c2, 11, "0xb", "0x00d18740", "0x00d18763", "0x00d1876e",
     "0xf3a600", 285, 2, 2, None),
    ("FUNC-0xd188a0", "CompletionsParamNInt", "int", "completions_param_n",
     0x1101f28, 19, "0x13", "0x00d188c0", "0x00d188e3", "0x00d188ee",
     "0xf3a640", 311, 1, 1, None),
    ("FUNC-0xd18960", "CompletionsDefaultMaxTokens", "int", "default_max_tokens",
     0x1100a47, 18, "0x12", "0x00d18980", "0x00d189a3", "0x00d189ae",
     "0xf3a640", 324, 1, 1, None),
    ("FUNC-0xd18a20", "InitTime", "time.Time", "init_time",
     0x10f69aa, 9, "0x9", "0x00d18a40", "0x00d18a63", "0x00d18a6e",
     "0x10c7ca0", 337, 8, 3, None),
    ("FUNC-0xd19e60", "IsRetrievalEmptyBool", "bool", "is_retrieval_empty",
     0x1100a8f, 18, "0x12", "0x00d19e80", "0x00d19ea3", "0x00d19eae",
     "0xf3a500", 738, 2, 2, True),
    ("FUNC-0xd19f20", "IsSafetyModelPromptOversizedBool", "bool",
     "is_safety_model_prompt_oversized",
     0x1114005, 32, "0x20", "0x00d19f40", "0x00d19f63", "0x00d19f6e",
     "0xf3a500", 751, 1, 1, False),
    ("FUNC-0xd19fe0", "IsOpenLocationSuffixBool", "bool", "is_open_location_suffix",
     0x1107345, 23, "0x17", "0x00d1a000", "0x00d1a023", "0x00d1a02e",
     "0xf3a500", 764, 2, 2, False),
    ("FUNC-0xd1a0a0", "IsPrivateBool", "bool", "is_private",
     0x10f7cf0, 10, "0xa", "0x00d1a0c0", "0x00d1a0e3", "0x00d1a0ee",
     "0xf3a500", 777, 17, 9, True),
    ("FUNC-0xd1a160", "IsThirdRiskBool", "bool", "third_risk",
     0x10f8218, 10, "0xa", "0x00d1a180", "0x00d1a1a3",
     "0x00d1a1ae", "0xf3a500", 790, 1, 1, False),
    ("FUNC-0xd1a2e0", "IsContentFilterBool", "bool", "is_content_filter",
     0x10ffbd7, 17, "0x11", "0x00d1a300", "0x00d1a323", "0x00d1a32e",
     "0xf3a500", 816, 2, 2, True),
    ("FUNC-0xd1a3a0", "IsStreamBool", "bool", "is_stream",
     0x10f6fda, 9, "0x9", "0x00d1a3c0", "0x00d1a3e3", "0x00d1a3ee",
     "0xf3a500", 829, 1, 1, False),
    ("FUNC-0xd1a460", "IsSafeBool", "bool", "is_safe",
     0x10f4238, 7, "0x7", "0x00d1a480", "0x00d1a4a3", "0x00d1a4ae",
     "0xf3a500", 855, 1, 1, False),
    ("FUNC-0xd1a6a0", "PromptPrefixTokensInt", "int", "prompt_prefix_tokens",
     0x1103570, 20, "0x14", "0x00d1a6c0", "0x00d1a6e3", "0x00d1a6ee",
     "0xf3a640", 933, 2, 2, None),
    ("FUNC-0xd1a9a0", "AdmPreReportUsePidInt", "int", "adm_pre_report_use_pid",
     0x1105cac, 22, "0x16", "0x00d1a9c0", "0x00d1a9e3", "0x00d1a9ee",
     "0xf3a640", 985, 1, 1, None),
)
FIDS = tuple(m[0] for m in MEMBERS)
BOOL_MEMBERS = tuple(m for m in MEMBERS if m[2] == "bool")
INT_MEMBERS = tuple(m for m in MEMBERS if m[2] == "int")
FLOAT_MEMBERS = tuple(m for m in MEMBERS if m[2] == "float64")
TIME_MEMBERS = tuple(m for m in MEMBERS if m[2] == "time.Time")

# the 14 target dirs' static faces (zero-touch, v1 reg==disk @S-20261130-004):
# (rel, artifact_id) resolved from function_progress artifact_ids (5 per fid:
# asm/pseudo/analysis/metadata/evidence; the analysis/metadata rows are v1 or
# v2 per historical remediation and are asserted separately).
TARGET_STATIC = {
    "FUNC-0xd18720": ("ART-P06-2103", "ART-P06-2104", "ART-P06-2107"),
    "FUNC-0xd188a0": ("ART-P06-2113", "ART-P06-2114", "ART-P06-2117"),
    "FUNC-0xd18960": ("ART-P06-2118", "ART-P06-2119", "ART-P06-2122"),
    "FUNC-0xd18a20": ("ART-P06-2123", "ART-P06-2124", "ART-P06-2127"),
    "FUNC-0xd19e60": ("ART-P06-2258", "ART-P06-2259", "ART-P06-2262"),
    "FUNC-0xd19f20": ("ART-P06-2263", "ART-P06-2264", "ART-P06-2267"),
    "FUNC-0xd19fe0": ("ART-P06-2268", "ART-P06-2269", "ART-P06-2272"),
    "FUNC-0xd1a0a0": ("ART-P06-2273", "ART-P06-2274", "ART-P06-2277"),
    "FUNC-0xd1a160": ("ART-P06-2278", "ART-P06-2279", "ART-P06-2282"),
    "FUNC-0xd1a2e0": ("ART-P06-2288", "ART-P06-2289", "ART-P06-2292"),
    "FUNC-0xd1a3a0": ("ART-P06-2293", "ART-P06-2294", "ART-P06-2297"),
    "FUNC-0xd1a460": ("ART-P06-2298", "ART-P06-2299", "ART-P06-2302"),
    "FUNC-0xd1a6a0": ("ART-P06-2313", "ART-P06-2314", "ART-P06-2317"),
    "FUNC-0xd1a9a0": ("ART-P06-2333", "ART-P06-2334", "ART-P06-2337"),
}
TARGET_ANALYSIS = {
    "FUNC-0xd18720": ("ART-P06-2105", "ART-P06-2106"),
    "FUNC-0xd188a0": ("ART-P06-2115", "ART-P06-2116"),
    "FUNC-0xd18960": ("ART-P06-2120", "ART-P06-2121"),
    "FUNC-0xd18a20": ("ART-P06-2125", "ART-P06-2126"),
    "FUNC-0xd19e60": ("ART-P06-2260", "ART-P06-2261"),
    "FUNC-0xd19f20": ("ART-P06-2265", "ART-P06-2266"),
    "FUNC-0xd19fe0": ("ART-P06-2270", "ART-P06-2271"),
    "FUNC-0xd1a0a0": ("ART-P06-2275", "ART-P06-2276"),
    "FUNC-0xd1a160": ("ART-P06-2280", "ART-P06-2281"),
    "FUNC-0xd1a2e0": ("ART-P06-2290", "ART-P06-2291"),
    "FUNC-0xd1a3a0": ("ART-P06-2295", "ART-P06-2296"),
    "FUNC-0xd1a460": ("ART-P06-2300", "ART-P06-2301"),
    "FUNC-0xd1a6a0": ("ART-P06-2315", "ART-P06-2316"),
    "FUNC-0xd1a9a0": ("ART-P06-2335", "ART-P06-2336"),
}

# ---- the zero-touch carrier pins (pre-round == post-round state) ----
R4C_SCRIPT = "automation/scripts/p07_dirrect_r4c_register.py"
R4B_SCRIPT = "automation/scripts/p07_dirrect_r4b_register.py"
R4A_SCRIPT = "automation/scripts/p07_dirrect_r4a_register.py"
R3Z_SCRIPT = "automation/scripts/p07_dirrect_r3z_register.py"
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
R3M_SCRIPT = "automation/scripts/p07_dirrect_r3m_register.py"
R3N_SCRIPT = "automation/scripts/p07_dirrect_r3n_register.py"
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
REWORK_ROWS = (  # the 6 B25 rework rows (v2 @R3Y)
    ("ART-P06-2330", "analysis/function_reports/FUNC-0xd1a8e0/analysis.md"),
    ("ART-P06-2331", "analysis/function_reports/FUNC-0xd1a8e0/metadata.json"),
    ("ART-P06-2340", "analysis/function_reports/FUNC-0xd1aa60/analysis.md"),
    ("ART-P06-2341", "analysis/function_reports/FUNC-0xd1aa60/metadata.json"),
    ("ART-P06-2370", "analysis/function_reports/FUNC-0xd1aee0/analysis.md"),
    ("ART-P06-2371", "analysis/function_reports/FUNC-0xd1aee0/metadata.json"),
)
R4C_SFX_ANA = ("；v2（P07-B26/S-20261207-038 外审复核整改）：伪源码块 c.Get/ContextIsNil 闸顺序按汇编控制流"
               "重排（前置 if 块）+勘误 bullet；sha/size 随写入重算")
R4C_SFX_MET = ("；v2（P07-B26/S-20261207-038 外审复核整改随动重钉）：files.analysis.md 钉扎随伪源码顺序勘误"
               "盘面重算")
B26_REWORK_ROWS = (  # the 10 B26 MMApi rework rows (v2 @R4C) — zero-touch this round
    ("ART-P06-2415", "analysis/function_reports/FUNC-0xd1b5a0/analysis.md", R4C_SFX_ANA),
    ("ART-P06-2416", "analysis/function_reports/FUNC-0xd1b5a0/metadata.json", R4C_SFX_MET),
    ("ART-P06-2420", "analysis/function_reports/FUNC-0xd1b660/analysis.md", R4C_SFX_ANA),
    ("ART-P06-2421", "analysis/function_reports/FUNC-0xd1b660/metadata.json", R4C_SFX_MET),
    ("ART-P06-2425", "analysis/function_reports/FUNC-0xd1b720/analysis.md", R4C_SFX_ANA),
    ("ART-P06-2426", "analysis/function_reports/FUNC-0xd1b720/metadata.json", R4C_SFX_MET),
    ("ART-P06-2430", "analysis/function_reports/FUNC-0xd1b7e0/analysis.md", R4C_SFX_ANA),
    ("ART-P06-2431", "analysis/function_reports/FUNC-0xd1b7e0/metadata.json", R4C_SFX_MET),
    ("ART-P06-2435", "analysis/function_reports/FUNC-0xd1b8a0/analysis.md", R4C_SFX_ANA),
    ("ART-P06-2436", "analysis/function_reports/FUNC-0xd1b8a0/metadata.json", R4C_SFX_MET),
)
B25_PSEUDO = tuple(  # the 9 B25 Ghidra pseudocode files (zero-touch)
    f"analysis/function_reports/FUNC-{f}/pseudocode_ghidra.c"
    for f in ("0xd18660", "0xd187e0", "0xd1a520", "0xd1a5e0", "0xd1a760",
              "0xd1a820", "0xd1a8e0", "0xd1aa60", "0xd1aee0"))

# ---- the pre-round exact strings (a drift is a refusal; verbatim from r4c) ----
CK_R4C_PREFIX = " P07-B26 B26 外审复核整改轮（S-20261207-038"
MF_R4C_PREFIX = " P07-B26 B26 external-review FAIL re-review remediation (S-20261207-038"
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
FP_PRE_TAIL = "→morestack；end 口径勘误=TSV 列值+1）；R02+ 留 P07"
MT_PRE_TAIL = "剩余 14 沿类型分族续建（bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已备）"
V94_FOLLOW = "；executed_at 跟随 v94 快照（P07-B26 外审复核整改登记）"

# ---- this round's record texts ----
CK_R4D_PREFIX = " P07-B27 B27 收尾批交付轮（S-20261207-039"
CK_R4D_NOTE = (' P07-B27 B27 收尾批交付轮（S-20261207-039，锚点 {T}）：B26 外审仲裁通过（R4C 三层独立证据复核'
 '获外审复审采纳=证据面误读非源码缺陷，源码零改动维持；B26 行⑪/⑩尾注记裁），本轮=R4D 交付轮：intid 剩余 '
 '14 函数全量交付+MOD-006 包 88/88 收口+BT/PT P07-B27 行开批+就地 COMPLETED 同轮（B22/R3 先例）。①交付面：'
 'intid.go 74→88 函数（新增 time 导入；收尾批 14 地址序追加）：bool 断言族 8（描述符 0xf3a500 size=1/kind=1 '
 'ELF 直读；缺省分化逐报告甄别=IsRetrievalEmptyBool/IsPrivateBool/IsContentFilterBool 双路缺省 true'
 '（MOV EAX,0x1，检索为空/私有/已过滤语义缺省为真），IsSafetyModelPromptOversizedBool/IsOpenLocationSuffixBool/'
 'IsThirdRiskBool/IsStreamBool/IsSafeBool 缺省 false（XOR EAX,EAX）；键名 third_risk 无 is_ 前缀如实保留）+'
 'float64 断言族 1（ModelUsageFloat 描述符 0xf3a600，DWARF 返回 float64 原类型返回 MOVSD XMM0,[RBX]，零值路'
 'XORPS XMM0,XMM0 返 0.0）+time.Time 断言族 1（InitTime 结构描述符 0x10c7ca0 24B wall/ext/loc，DWARF 返回 '
 'time.Time；家族唯一分化=缺键/nil/ContextIsNil 三路回退 time.Now()（CALL 0x4d8300 ×2），24B 值 RAX/RBX/RCX '
 '三寄存器返回）+int 断言族余量 4（0xf3a640：CompletionsParamNInt/CompletionsDefaultMaxTokens/'
 'PromptPrefixTokensInt/AdmPreReportUsePidInt）；键名独立取证 14/14（逐函数报告 key@坐标行+ELF .rodata 直读'
 '双证）；FUNC-0xd1a9a0 报告伪源码块顺序仍为已知证据面缺陷形态（Get 行置前）——按坐标+asm 实现 gate first'
 '（asm 行序 gate CALL @行15 < Get CALL RDX @行23 逐函数机械复核），报告不在本轮范围未改动如实披露；'
 'intid_test.go：intCases 增 4 项（共 12）+boolCases 8 项表（def 缺省分化列；每成员正常 true/false 取值+'
 '键缺/nil/ContextIsNil→def+wrong-type 存 int 触发失配）+float64 专项 ModelUsageFloat（存 float64 字面量）+'
 'InitTime 专项（存 time.Time 值；三路失败以回退前时间戳断言 time.Now() 新鲜度；存指针会失配）。②登记面：'
 'MOD-006.json 事务内更新 74→88 映射+summary implemented=88/88+partial-delivery note 完成表述'
 '（ART-P07-0033 v7）；FP 14 行 R01→R06（R06 115→129，artifact_ids 增 ART-P07-0031+ART-P07-0033，'
 'ART-P02-002 v32→v33）；MT MOD-006 rec 74→88+status COMPLETED（表内既有词汇：88/88 零占位满足该行验收'
 'criteria「P07 可重建或受控占位」触发完成态；R07 编译验证属 P09 既有阻塞如实保留不虚报；三方调和 '
 'implemented=88==rec 88==源码函数数 88，六族断言描述符全量收口 0xf3a4c0×36/0xf3a640×13/0xf3a700×28/'
 '0xf3a500×9/0xf3a600×1/0x10c7ca0×1 零占位）；intid.go ART-P07-0031 v7/intid_test.go ART-P07-0037 v7'
 '（sha/size 随写入重算）；BT/PT 新增 P07-B27 行开批+就地 COMPLETED 同轮（actual_effort_hours=1，session '
 'S-20261207-039）；checkpoint last_completed_task_id 翻 P07-B27（交付轮翻转）+current_batch_id P07-B26→'
 'P07-B27+last_session_id=S-20261207-039+plan 重写（待外审复审 B27；MOD-006 包完成）；manifest notes 追加'
 '英文段（status 不动）；SH 追加行（functions_completed=14）；快照 036 v95（3948 行实测 PASS 0 drift，登记'
 '脚本 ART-P07-0052 自注册，import p07_register_common）；VR 追加 VAL-P07-034..041 执行实测记录。③零触碰'
 '（新常态）：历史载体源码 0036..0051 字节不动+登记行零 bump；6 份 B25 整改行（v2）+10 份 B26 MMApi 整改行'
 '（v2 @R4C）+9 份 B25 Ghidra 伪码+14 目标目录 asm/伪码/evidence（v1）+冻结面 0014-0016+0034/R3N 链+'
 'AGENTS.md、EVREG、IT（104 行）、MOD-008 零触碰。④核验面：轮前裸验证器 drift 集=恰本轮盘面先行改动面'
 '（ART-P07-0031 intid.go+ART-P07-0037 intid_test.go 两行——MOD-006.json 属事务内更新故轮前零 drift）；'
 '公共模块 --self-test+r4d --self-test 合成正负对照全 PASS+写盘后顺序终门（公共模块 self-test→r4d self-test→'
 'r4d verify→裸验证器 3948 行 PASS 0 drift→gofmt 零输出，严禁并发，rc 与 VR 记录不符即 FATAL 回滚）+§12 '
 '扫描全部新文本零命中+逐成员坐标机械复核（ELF gate=e8→0xd174c0/Get=ffd2/LEA→描述符/键串直读 14/14+asm '
 '行序 gate<Get 14/14+源码块 gate<Get 14/14）；gofmt -l 零输出；go build BLOCK（go.sum 未生成+DEP-082 内网'
 '模块，R07 属 P09 既有事项——如实记录不虚报，测试未实际运行）。本 checkpoint last_session_id='
 'S-20261207-039（恒等会话尾行）+current_module_id=MOD-006（保持）+last_completed_task_id=P07-B27'
 '（交付轮翻转）+last_checkpoint_time=锚点+next_session_plan 重写+notes 追加本段（历史段落零改写）；'
 'manifest status 不动；S-20261207-039 会话行。')

R4D_CK_NEXT_PLAN = ('R4D 收尾批交付轮完成（P07-B27，S-20261207-039）：B26 外审仲裁通过（R4C 三层证据复核获采纳，'
 '源码零改动维持），B27 解锁。intid 剩余 14 函数全量交付：bool 8（0xf3a500：IsRetrievalEmptyBool/'
 'IsPrivateBool/IsContentFilterBool 双路缺省 true（MOV EAX,0x1）+其余 5 成员缺省 false（XOR EAX,EAX）；键名 '
 'third_risk 无 is_ 前缀如实保留）+float64 1（ModelUsageFloat 0xf3a600 返 float64 原类型）+time.Time 1'
 '（InitTime 0x10c7ca0 24B 结构描述符，缺键/nil/ContextIsNil 三路回退 time.Now() 组内唯一分化）+int 断言余 4'
 '（0xf3a640：CompletionsParamNInt/CompletionsDefaultMaxTokens/PromptPrefixTokensInt/AdmPreReportUsePidInt）；'
 'FUNC-0xd1a9a0 报告伪源码块顺序仍为已知证据面缺陷形态（Get 行置前），按坐标+asm 实现 gate first（asm 行 '
 '15<23 逐函数机械复核），报告不在本轮范围未改动；intid.go 74→88（新增 time 导入）+intid_test.go（intCases '
 '+4=12 项+boolCases 8 项含 def 缺省分化列+float64 专项+InitTime 专项 time.Now 新鲜度断言）+MOD-006.json '
 '74→88 映射 summary implemented=88/88；三方调和 implemented==MT rec==源码函数数==88；MT MOD-006 rec 88+'
 'status COMPLETED（表内既有词汇；R07 编译验证属 P09 既有阻塞如实保留）；FP R06 115→129+ART-P02-002 v33；'
 'BT/PT P07-B27 新行开批+就地 COMPLETED 同轮（actual=1，S-20261207-039）；B26 行追加外审仲裁通过尾注；'
 '0031/0033/0037 v6→v7；ART-P07-0052 自注册；快照 036 v95@3948 行。MOD-006 intid 包 88/88 全量交付完成'
 '（六族断言描述符全量收口：0xf3a4c0×36/0xf3a640×13/0xf3a700×28/0xf3a500×9/0xf3a600×1/0x10c7ca0×1，零占位）。'
 '下一步：待外审复审 B27 交付；MOD-006 包级后续候选=包级集成审查属 P09（go.sum 既有阻塞如实保留）或按 repo '
 '现状推进 P07 收尾；R07 编译验证属 P09（go.sum 既有阻塞如实保留）；P10 候选清单随 notes 维护'
 '（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）')

MF_R4D_PREFIX = " P07-B27 B27 closure-batch delivery round (S-20261207-039"
MF_R4D_NOTE = (" P07-B27 B27 closure-batch delivery round (S-20261207-039, anchor {T}): the B26 "
 "external-review FAIL was ARBITRATED IN OUR FAVOR (the R4C three-layer evidence table accepted — an "
 "evidence-surface misread, not a source defect; the zero-source-change stance stands; the B26 rows "
 "carry the arbitration note), which unlocked B27, and THIS round delivers it — the LAST 14 intid "
 "functions and the MOD-006 package 88/88 COMPLETION, the BT/PT P07-B27 rows opened and closed in the "
 "SAME transaction (the B22/R3 same-round precedent). (1) Delivery: intid.go 74 -> 88 functions (a NEW "
 "time import; the 14 members appended in address order): the bool assertion family 8 (descriptor "
 "0xf3a500 size=1/kind=1 ELF-read; the per-report default divergence = IsRetrievalEmptyBool/"
 "IsPrivateBool/IsContentFilterBool return TRUE on both zero paths (MOV EAX,0x1 — retrieval-empty/"
 "private/filtered semantics default true) while the other 5 default false (XOR EAX,EAX); the "
 "third_risk key has NO is_ prefix, kept as-is) + the float64 assertion 1 (ModelUsageFloat, descriptor "
 "0xf3a600, the DWARF prototype returns float64 and the assertion returns the value as-is via MOVSD "
 "XMM0,[RBX]; zero paths return 0.0 via XORPS XMM0,XMM0) + the time.Time assertion 1 (InitTime, the "
 "STRUCT descriptor 0x10c7ca0 24B wall/ext/loc, the DWARF prototype returns time.Time; the family-"
 "unique divergence = ALL THREE failure paths fall back to time.Now() (CALL 0x4d8300 twice), the 24B "
 "value returned via RAX/RBX/RCX) + the int assertion remainder 4 (0xf3a640: CompletionsParamNInt/"
 "CompletionsDefaultMaxTokens/PromptPrefixTokensInt/AdmPreReportUsePidInt); key forensics 14/14 (the "
 "reports' key@coordinate lines + ELF .rodata reads, two independent sources); the FUNC-0xd1a9a0 "
 "report STILL carries the known pseudocode-block-order evidence-surface defect (the Get line before "
 "the gate comment) — implemented PER COORDINATES (gate first; the asm line order gate CALL @line15 < "
 "Get CALL RDX @line23 mechanically re-verified per function), the report NOT touched this round "
 "(out of scope), disclosed as-is; intid_test.go: intCases += 4 (12), the boolCases 8-row table WITH "
 "the default-divergence column (normal true/false values + key-missing/nil/ContextIsNil -> def + "
 "wrong-type int panics), the ModelUsageFloat block (a float64 literal), the InitTime block (a "
 "time.Time VALUE — storing a pointer would panic — and time.Now() freshness asserts against a "
 "pre-fallback timestamp). (2) Registration: MOD-006.json IN-transaction (74 -> 88 mappings, summary "
 "implemented=88/88, the partial-delivery note gains the COMPLETION statement; 0033 v6->v7); FP 14 "
 "rows R01 -> R06 (R06 115 -> 129, artifact_ids gain ART-P07-0031+ART-P07-0033, ART-P02-002 v32->v33); "
 "MT MOD-006 rec 74 -> 88 AND status -> COMPLETED (the table's own vocabulary: 88/88 with zero "
 "placeholders meets the row's acceptance criteria 'P07 可重建或受控占位'; the R07 compile belongs to "
 "P09 with the existing BLOCK recorded as-is, not claimed away; the three-way reconciliation "
 "implemented==rec==source-function-count==88; all six assertion-descriptor families closed — "
 "0xf3a4c0 x36 / 0xf3a640 x13 / 0xf3a700 x28 / 0xf3a500 x9 / 0xf3a600 x1 / 0x10c7ca0 x1, zero "
 "placeholders); intid.go 0031 v7 / intid_test.go 0037 v7 (size/sha256 from the new bytes); BT/PT "
 "gain the NEW P07-B27 rows opened and closed in the same transaction (actual_effort_hours=1, session "
 "S-20261207-039) and the B26 rows gain the arbitration-passed unlock note; the ck delivery pointer "
 "last_completed_task_id FLIPS to P07-B27, current_batch_id P07-B26 -> P07-B27, last_session_id="
 "S-20261207-039, the plan rewritten (await the B27 external review; the MOD-006 package is complete); "
 "the manifest gains this English paragraph (status untouched); the SH row appended "
 "(functions_completed=14); the snapshot regenerates at v95 (3948 rows PASS 0 drift measured); the "
 "self row ART-P07-0052 (this script importing p07_register_common); the VR gains VAL-P07-034..041. "
 "(3) ZERO-TOUCH (the new normal): the historical carrier sources 0036..0051 byte-untouched, registry "
 "rows NOT bumped; the 6 B25 rework rows (v2) + the 10 B26 MMApi rework rows (v2 @R4C) + the 9 B25 "
 "Ghidra pseudocode files + the 14 target dirs' asm/pseudocode/evidence faces (v1) + the frozen "
 "0014-0016 face + the 0034/R3N chain + AGENTS.md + EVREG + IT (104 rows) + MOD-008.json. (4) "
 "Verification: the pre-round bare-validator drift set was EXACTLY the out-of-band face {ART-P07-0031 "
 "intid.go, ART-P07-0037 intid_test.go} (MOD-006.json is in-transaction, so zero pre-round drift on "
 "it); the common module --self-test + the r4d --self-test synthetic positive/negative ALL PASS + the "
 "post-write sequential terminal gate (common self-test -> r4d self-test -> r4d verify -> the bare "
 "validator at 3948 rows PASS 0 drift -> gofmt; STRICTLY sequential, never concurrent with "
 "--test-refusal; any rc/marker mismatch -> FATAL + full rollback) + the sec.12 scan over ALL new "
 "texts zero hits + the per-member coordinate sweep (ELF gate=e8 rel32->0xd174c0 / Get=ffd2 / LEA->"
 "descriptor / key-string reads 14/14 + the asm line order gate<Get 14/14 + the source block order "
 "gate<Get 14/14); gofmt -l zero output; go build BLOCKED (go.sum not yet generated + the DEP-082 "
 "internal module — R07 belongs to P09, recorded as-is; the tests are NOT claimed to have run). This "
 "checkpoint's last_session_id = S-20261207-039 (== the session_history tail), "
 "last_completed_task_id = P07-B27 (the delivery-round flip), current_batch_id = P07-B27, "
 "last_checkpoint_time = the anchor, next_session_plan rewritten, notes gained this appended paragraph "
 "(history zero-rewritten); the manifest status NOT touched; the S-20261207-039 session row appended.")

SH_ROW_GOAL = ("R4D 交付轮（P07-B27）：intid 收尾批 14 函数 R01→R06+MOD-006 包 88/88 全量完成（MT COMPLETED）+"
              "BT/PT 开批收口同轮+快照 036 v95")
SH_ROW_FIDS = ";".join(FIDS)
SH_ROW_WORK = ("p07_dirrect_r4d_register.py 生产（ART-P07-0052 自注册，import p07_register_common，"
              "快照 v95@3948 行 0 drift，锚点 {T}）；①B26 外审仲裁通过（R4C 三层证据复核获采纳，源码零改动"
              "维持，B26 行仲裁尾注）B27 解锁；②intid 收尾批 14 函数 R01→R06_IMPLEMENTED 落位 intid.go"
              "（74→88 函数，新增 time 导入；bool 8：IsRetrievalEmptyBool/IsPrivateBool/IsContentFilterBool "
              "双路缺省 true（MOV EAX,0x1）+其余 5 成员缺省 false，键名 third_risk 无 is_ 前缀如实保留；"
              "float64 1：ModelUsageFloat 0xf3a600 原类型返回 MOVSD XMM0；time.Time 1：InitTime 0x10c7ca0 "
              "24B 结构描述符，三路失败回退 time.Now() 组内唯一；int 4：0xf3a640 余量全量收尾；键名 14/14 "
              "报告 key@坐标行+ELF .rodata 双证）；③FUNC-0xd1a9a0 报告伪源码块顺序仍为已知证据面缺陷形态"
              "（Get 行置前）——按坐标+asm 实现 gate first（asm 行 15<23 逐函数机械复核），报告不在本轮范围"
              "未改动如实披露；④intid_test.go：intCases +4（12）+boolCases 8 项（def 缺省分化列）+float64 "
              "专项+InitTime 专项 time.Now 新鲜度断言；⑤MOD-006.json 事务内更新（74→88 映射+summary "
              "implemented=88/88+note 完成表述，ART-P07-0033 v7）；⑥FP 14 行 R01→R06（R06 115→129，"
              "ART-P02-002 v32→v33）；⑦MT MOD-006 rec 74→88+status COMPLETED（表内既有词汇，88/88 零占位"
              "触发完成态；R07 属 P09 既有阻塞如实保留；三方调和==88）；⑧BT/PT P07-B27 新行开批+就地 "
              "COMPLETED 同轮（actual=1，S-20261207-039）+B26 行仲裁尾注；⑨零触碰：历史载体 0036..0051 源码"
              "字节零改动+登记行零 bump+6 份 B25 整改行（v2）+10 份 B26 MMApi 整改行（v2 @R4C）+9 份 B25 "
              "Ghidra 伪码+14 目标目录 asm/伪码/evidence（v1）+冻结面 0014-0016+0034/R3N 链+AGENTS.md+EVREG+"
              "IT（104 行）+MOD-008；⑩轮前裸验证器 drift 集=恰 intid.go/intid_test.go 两行（盘面先行改动面"
              "如实断言）；⑪逐成员坐标机械复核=ELF gate/Get/LEA/键串 14/14+asm 行序 gate<Get 14/14+源码块 "
              "gate<Get 14/14；⑫§12 扫描零命中；gofmt -l 零输出；go build BLOCK（go.sum 未生成+DEP-082 内网"
              "模块，R07 属 P09——如实记录不虚报，测试未实际运行）")
SH_ROW_ARTS = ("ART-P07-0052（本脚本 REGISTRATION_SCRIPT）；ART-P07-0031 v7（intid.go 88 函数）；"
              "ART-P07-0033 v7（MOD-006.json 88 映射 summary implemented=88/88）；ART-P07-0037 v7"
              "（intid_test.go intCases 12+boolCases 8+float64/time 专项）；ART-P02-002 v33（FP 字节重钉）；"
              "ART-P06-036 v95（快照重生成）；batch_tasks/project_tasks P07-B27 新行开批+收口同轮+B26 行"
              "仲裁尾注；module_tasks MOD-006 rec 88/status COMPLETED；validation_results VAL-P07-034..041 "
              "八行")
SH_ROW_NOTES = ("B27 收尾批交付（14 函数 R06，MOD-006 包 88/88 全量完成三方调和）；四族逐报告甄别（bool 缺省 "
               "3 真 5 假/float64 原类型返回/time.Time 三路回退 time.Now/int 零值 0）；B26 外审仲裁通过解锁；"
               "FUNC-0xd1a9a0 报告块顺序缺陷如实披露按坐标实现（gate first，asm 15<23 机械复核）；锚点 {T}；"
               "36/036 v95")

BT_B26_R4D_NOTE = ("；⑪B26 外审仲裁通过（S-20261207-039 R4D 轮）：R4C 提交三层独立证据复核（asm 行序/报告坐标/"
                "ELF 字节 5/5 gate first）获外审复审采纳，B26 外审 FAIL（对象 bd11d49）仲裁通过=证据面误读"
                "非源码缺陷，源码零改动维持；B27 解锁开批（intid 收尾批 14 函数，开批+收口同轮见 P07-B27 行）")
PT_B26_R4D_NOTE = ("；⑩B26 外审仲裁通过（S-20261207-039 R4D 轮）：三层证据复核获外审采纳（证据面误读非源码"
                "缺陷，源码零改动维持），B27 解锁开批+收口同轮（见 P07-B27 行）")

FP_B27_NOTE_BY_FAM = {
    "bool": ("bool 断言族 0xf3a500，缺省回退 {def}（{key} 键名报告 key@坐标行+ELF .rodata 双证）"),
    "float64": ("float64 断言族 0xf3a600，DWARF 返回 float64 原类型返回（MOVSD XMM0），缺省回退 0.0"),
    "time.Time": ("time.Time 断言族 0x10c7ca0 24B 结构描述符，缺键/nil/ContextIsNil 三路回退 time.Now()"
                  "（家族唯一非零值回退）"),
    "int": ("int 断言族余量收尾 0xf3a640，缺省回退 0"),
}


def fp_b27_note(member):
    fid, name, fam, key = member[0], member[1], member[2], member[3]
    detail = FP_B27_NOTE_BY_FAM[fam]
    if fam == "bool":
        detail = detail.replace("{def}", "true" if member[14] else "false").replace("{key}", key)
    return ("；P07-B27/S-20261207-039：R06_IMPLEMENTED 落位 reconstruction/app/internal/pkg/intid/"
            f"intid.go（B27 收尾批 14/88 全量完成；{name}：{detail}；映射 ART-P07-0031+ART-P07-0033；"
            "编译 R07 留 P09）")


MT_M6_NOTE_APPEND = ("；B27 收尾批续建（P07-B27/S-20261207-039）：+14 函数（bool 断言族 8（0xf3a500，缺省分化="
                  "IsRetrievalEmptyBool/IsPrivateBool/IsContentFilterBool 双路缺省 true 其余 5 成员 false；"
                  "键名 third_risk 无 is_ 前缀如实保留）+float64 断言 1（ModelUsageFloat 0xf3a600，DWARF 返回 "
                  "float64 原类型返回）+time.Time 断言 1（InitTime 0x10c7ca0 24B 结构描述符，三路失败回退 "
                  "time.Now() 组内唯一）+int 断言余 4（CompletionsParamNInt/CompletionsDefaultMaxTokens/"
                  "PromptPrefixTokensInt/AdmPreReportUsePidInt）），MOD-006 intid 包 88/88 全量交付完成；"
                  "summary 如实调和：implemented=88==rec 88==源码函数数 88；六族断言描述符全量收口"
                  "（0xf3a4c0×36/0xf3a640×13/0xf3a700×28/0xf3a500×9/0xf3a600×1/0x10c7ca0×1）零占位；"
                  "reconstructed_function_count 74→88；88/88 触发模块完成态——status 按表内既有词汇翻 "
                  "COMPLETED（R07 编译验证属 P09 既有阻塞如实保留，不因完成态虚报；待 B27 外审复审）")

MOD006_NOTE_APPEND = ("；B27 收尾批续建（P07-B27/S-20261207-039）：+14 函数（bool 断言族 8（0xf3a500："
                   "IsRetrievalEmptyBool/IsPrivateBool/IsContentFilterBool 双路缺省 true——检索为空/私有/"
                   "已过滤语义缺省为真，其余 5 成员缺省 false；键名 third_risk 无 is_ 前缀如实保留）+float64 "
                   "断言 1（ModelUsageFloat，描述符 0xf3a600，DWARF 返回 float64 原类型返回）+time.Time 断言 1"
                   "（InitTime，结构描述符 0x10c7ca0 24B wall/ext/loc，缺键/nil/ContextIsNil 三路回退 time.Now()"
                   " 组内唯一分化）+int 断言余 4（CompletionsParamNInt/CompletionsDefaultMaxTokens/"
                   "PromptPrefixTokensInt/AdmPreReportUsePidInt）），MOD-006 intid 包 88/88 全量交付完成"
                   "（本 note 由部分交付转完成记录，历史续写段落零改写）；summary 如实调和：implemented=88=="
                   "module_tasks rec 88==源码函数数 88；六族断言描述符全量收口（0xf3a4c0×36/0xf3a640×13/"
                   "0xf3a700×28/0xf3a500×9/0xf3a600×1/0x10c7ca0×1），零占位；R07 编译验证属 P09 既有阻塞如实保留")

BUMP_SUFFIX_0031 = ("；v7（P07-B27/S-20261207-039 收尾批）：bool 8+float64 1+time.Time 1+int 余量 4 共 14 函数"
                 "续建（74→88 全量完成，MOD-006 包收口；新增 time 导入；bool 缺省分化 3 真 5 假/time.Time 缺省"
                 "回退 time.Now/float64 描述符 0xf3a600/time.Time 结构描述符 0x10c7ca0），sha/size 随写入重算")
BUMP_SUFFIX_0033 = ("；v7（P07-B27/S-20261207-039 收尾批）：mappings 74→88 条+summary implemented=88/88+"
                 "partial-delivery note 完成表述（MOD-006 包 88/88 全量完成，六族断言描述符全量收口零占位，"
                 "三方调和==rec==源码函数数 88），sha/size 随写入重算")
BUMP_SUFFIX_0037 = ("；v7（P07-B27/S-20261207-039 收尾批）：intCases 增 4 项（共 12）+boolCases 8 项表"
                 "（def 缺省分化列，3 真 5 假）+float64 专项 ModelUsageFloat+InitTime 专项（time.Now 回退"
                 "新鲜度断言），sha/size 随写入重算")

SELF_DESC = ("P07-B27 B27 收尾批交付轮登记脚本（R4D，import p07_register_common）：①交付断言+登记：intid.go "
    "74→88 函数（bool 断言族 8（0xf3a500，缺省分化逐报告甄别=IsRetrievalEmptyBool/IsPrivateBool/"
    "IsContentFilterBool 双路缺省 true 其余 5 成员 false；键名 third_risk 无 is_ 前缀如实保留）+float64 断言族 1"
    "（ModelUsageFloat 0xf3a600，DWARF 返回 float64 原类型返回）+time.Time 断言族 1（InitTime 0x10c7ca0 24B "
    "结构描述符，三路失败回退 time.Now() 组内唯一分化）+int 断言族余量 4（0xf3a640）四族逐报告甄别（返回形态/"
    "零值路径/分化点/键名各按报告 DWARF 原型+坐标行，禁套单一模板）；FUNC-0xd1a9a0 报告伪源码块顺序仍为已知"
    "证据面缺陷形态（Get 行置前）——按坐标+asm 实现 gate first（asm 行序 gate<Get 逐函数机械复核），报告不在"
    "本轮范围未改动如实披露）+intid_test.go（intCases +4+boolCases 8 项含 def 缺省分化列+float64 专项+InitTime "
    "专项 time.Now 新鲜度断言）+MOD-006.json 事务内更新（74→88 映射+summary implemented=88/88+note 完成表述）"
    "三方调和==88；②FP 14 行 R01→R06（R06 115→129，ART-P02-002 v32→v33）+MT MOD-006 rec 74→88+status "
    "COMPLETED（表内既有词汇，88/88 零占位触发完成态，R07 属 P09 既有阻塞如实保留）；③intid.go ART-P07-0031 "
    "v7/intid_test.go ART-P07-0037 v7（sha/size 随写入重算）；④BT/PT 新增 P07-B27 行开批+就地 COMPLETED 同轮"
    "（actual=1，S-20261207-039，B22/R3 先例）+B26 行外审仲裁通过尾注；⑤checkpoint last_completed_task_id 翻 "
    "P07-B27（交付轮翻转）+current_batch_id P07-B26→P07-B27+last_session=S-20261207-039+plan 重写；manifest "
    "notes 英文段追加（status 不动）；SH 追加行（functions_completed=14）；快照 036 v95@3948 行；VR 追加 "
    "VAL-P07-034..041；⑥零触碰（新常态）：历史载体源码 0036..0051 字节不动+登记行零 bump，6 份 B25 整改行"
    "（v2）+10 份 B26 MMApi 整改行（v2 @R4C）+9 份 B25 Ghidra 伪码+14 目标目录 asm/伪码/evidence（v1）+冻结面 "
    "0014-0016+0034/R3N 链+AGENTS.md、EVREG、IT（104 行）、MOD-008 零触碰；⑦逐成员坐标机械复核：ELF gate=e8 "
    "rel32→0xd174c0/Get=ffd2/LEA→描述符/键串 .rodata 直读 14/14+asm 行序 gate<Get 14/14+源码块 gate<Get "
    "14/14（production 前置+verify 复跑）；⑧核验面：轮前裸验证器 drift 集=恰 ART-P07-0031+ART-P07-0037"
    "（盘面先行改动面）+公共模块 --self-test+本脚本 --self-test 合成正负对照+写盘后顺序终门（公共模块 "
    "self-test→r4d self-test→r4d verify→裸验证器 3948 行 0 drift→gofmt，严禁并发，rc/输出与 VR 不符即 FATAL "
    "回滚）+§12 扫描零命中；深度开关语义见 AGENTS §12.1（shallow 默认不向下 spawn；full 前驱列表恒空）；go "
    "build BLOCK（go.sum 未生成+DEP-082 内网模块，R07 属 P09——如实记录不虚报，测试未实际运行）；事务=一次性"
    "守卫（registry 行存在性判据）+严格前置状态断言+BaseException 字节回滚+零触碰断言；自带 "
    "--self-test/--verify/--test-refusal")

SNAP95_DESC = ("VAL-P06-002 验证记录（v95：P07-B27 B27 收尾批交付登记（intid 14 函数 R01→R06_IMPLEMENTED"
  "（bool 8 缺省分化 3 真 5 假+float64 1+time.Time 1 回退 time.Now+int 余量 4）=intid.go ART-P07-0031 v7 88 "
  "函数（新增 time 导入）+MOD-006.json ART-P07-0033 v7 88 映射 summary implemented=88/88（包全量完成）+"
  "intid_test.go ART-P07-0037 v7（intCases 12+boolCases 8+float64/time 专项）+FP 14 行 R06 115→129 "
  "ART-P02-002 v33+MT MOD-006 rec 88/status COMPLETED+BT/PT P07-B27 行开批+就地 COMPLETED+B26 行仲裁通过"
  "尾注+ART-P07-0052 r4d 自注册（import p07_register_common）+VR 新增 VAL-P07-034..041 执行实测记录）后最终"
  "文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革"
  "见 035 v3 描述与 ISSUE-P06-014）")

V95_FOLLOW = "；executed_at 跟随 v95 快照（P07-B27 收尾批交付登记）"

VR_ENV = "linux/python3 -I；预演副本逐字节实测+真仓收口复跑比对确认"
VR_ROWS_SPEC = (
    ("VAL-P07-034", "p07_register_common --self-test（公共模块合成自测）",
     "rc=0；SELF-TEST PASS（全部工具合成正负对照）",
     "rc=0；SELF-TEST PASS 行在输出中", "SELF-TEST PASS"),
    ("VAL-P07-035", "r4d --self-test（本轮脚本合成+盘面守卫自测）",
     "rc=0；SELF-TEST PASS", "rc=0；SELF-TEST PASS 行在输出中", "SELF-TEST PASS"),
    ("VAL-P07-036", "r4d 生产（含包络门禁+写盘后顺序终门）",
     "rc=0；OK P07-B27 B27 closure batch written",
     "rc=0；OK P07-B27 B27 closure batch written 行在输出中",
     "OK P07-B27 B27 closure batch written"),
    ("VAL-P07-037", "r4d --verify（TPG_VERIFY_DEPTH=shallow）",
     "rc=0；R4D VERIFY PASS", "rc=0；R4D VERIFY PASS 行在输出中", "R4D VERIFY PASS"),
    ("VAL-P07-038", "裸验证器 p06_validate_registry.py",
     "rc=0；PASS 3948 rows 0 drift", "rc=0；快照 3948 行 PASS 0 drift", ""),
    ("VAL-P07-039", "gofmt -l reconstruction/app", "rc=0；空输出", "rc=0；空输出", ""),
    ("VAL-P07-040", "§12 凭据扫描（r4d+intid.go+intid_test.go+全部新记录文本）",
     "rc=0；零命中", "rc=0；零命中（scan_new_files/scan_new_record_texts 未 FATAL）", ""),
    ("VAL-P07-041", "r4d --test-refusal（顺序执行，严禁与 verify/self-test 并发）",
     "rc=0；REFUSAL-TEST PASS 三注入全拒盘面零字节",
     "rc=0；REFUSAL-TEST PASS 行在输出中", "REFUSAL-TEST PASS"),
)

BT_B27_ROW = [
    BATCH, "MOD-006",
    "B27 收尾批：intid bool 8+float64 1+time.Time 1+int 断言余 4 共 14 函数（MOD-006 包 88/88 全量收口）",
    "adaptive_homogeneous_family_closure",
    ";".join(FIDS), "14",
    "MIXED(14 业务 R01_SOURCE_IDENTIFIED 起批；四族模板均已经首例批验证（bool IsFlagInnerBool B23/int B25/"
    "int64 B26/string B24），按 §8 自适应批宽组批收尾；分化成员逐报告甄别（bool 缺省 3 真 5 假/time.Time "
    "三路回退 time.Now/float64 原类型返回/int 零值 0），禁套单一模板；深度=R02..R06 每函数源码实现；占位纪律="
    "证据驱动受控占位（本批零占位）；编译 R07 留 P09)",
    "P06-B15;P07-B21;P07-B22;P07-B23;P07-B24;P07-B25;P07-B26",
    "1", "1", "COMPLETED", "S-20261207-039",
    "analysis/function_reports/FUNC-0xd18720..FUNC-0xd1a9a0(P06-B15 五件套交付件);ghidra_proj/tpg_app.gpr;"
    "analysis/disassembly/db(ART-P04-009);tracking/csv/function_master.csv(ART-P02-001);"
    "tracking/csv/dependency_master.csv;reconstruction/go.mod;"
    "reconstruction/app/internal/pkg/intid/intid.go(B26 后 74 函数)",
    "reconstruction/app/internal/pkg/intid/intid.go(续建 88 函数，收口登记);"
    "analysis/reconstruction/source_mapping/MOD-006.json(88 映射 summary implemented=88/88);"
    "reconstruction/app/internal/pkg/intid/intid_test.go(intCases 12+boolCases 8+float64/time 专项);"
    "tracking/csv/function_progress.csv(14 行 R06);tracking/csv/module_tasks.csv(MOD-006 rec 88/status "
    "COMPLETED)",
    "三方一致 14/14（mapping.file 存在+symbol 按形态解析+映射 r_state==function_progress 列，R06 短形归一）；"
    "函数头四要素 14/14；四族分化逐报告甄别落地（bool 缺省 3 真 5 假/time.Time 三路回退 time.Now/float64 原类型"
    "返回/int 零值 0）；逐成员坐标机械复核（ELF gate/Get/LEA/键串+asm 行序+源码块序 14/14）；intid 88/88 全量"
    "完成如实调和（mapping summary==module_tasks rec==源码函数数）；gofmt -l 零输出；go.mod↔dependency_master "
    "无新增依赖；§12 扫描新交付面零命中；本批 --verify PASS",
    "①开批+收口同轮：本行开批态与交付收口同轮落位（S-20261207-039 R4D 单轮，沿 B22/R3 先例；status 直接 "
    "COMPLETED，actual_effort_hours=1）；②解锁链：B26 外审仲裁通过（R4C 三层证据复核获外审采纳，源码零改动"
    "维持，B26 行⑪尾注）B27 解锁；③收尾批 14 函数四族：bool 断言族 8（描述符 0xf3a500 size=1/kind=1 ELF 直读；"
    "缺省分化=IsRetrievalEmptyBool/IsPrivateBool/IsContentFilterBool 双路缺省 true（MOV EAX,0x1），其余 5 成员"
    "缺省 false；键名 third_risk 无 is_ 前缀如实保留）+float64 断言族 1（ModelUsageFloat 描述符 0xf3a600，"
    "DWARF 返回 float64 原类型返回 MOVSD XMM0，零值路 XORPS XMM0,XMM0）+time.Time 断言族 1（InitTime 结构"
    "描述符 0x10c7ca0 24B wall/ext/loc，缺键/nil/ContextIsNil 三路回退 time.Now() 组内唯一非零值回退）+int "
    "断言族余量 4（0xf3a640：CompletionsParamNInt/CompletionsDefaultMaxTokens/PromptPrefixTokensInt/"
    "AdmPreReportUsePidInt）；④逐报告甄别完成：返回形态/零值路径/分化点/键名逐函数以报告 DWARF 原型+坐标行为准；"
    "FUNC-0xd1a9a0 报告伪源码块顺序仍为已知证据面缺陷形态（Get 行置前），按坐标+asm 实现 gate first（asm 行 "
    "15<23 逐函数机械复核），报告不在本轮范围未改动；⑤公共模块 p07_register_common 复用（R4D 脚本 import）；"
    "⑥R07 编译验证属 P09（go.sum 留 P09 生成）；⑦B27 交付收口（同轮）：14 函数 R01→R06_IMPLEMENTED 落位；"
    "intid.go 74→88 函数（新增 time 导入）+intid_test.go（intCases +4=12 项+boolCases 8 项含 def 缺省分化列+"
    "float64 专项+InitTime 专项 time.Now 新鲜度断言）+MOD-006.json 74→88 映射 summary implemented=88/88；"
    "三方调和 implemented==rec==源码函数数==88（MOD-006 包全量完成，六族断言描述符全量收口 0xf3a4c0×36/"
    "0xf3a640×13/0xf3a700×28/0xf3a500×9/0xf3a600×1/0x10c7ca0×1 零占位）；MT MOD-006 rec 74→88+status "
    "COMPLETED（表内既有词汇；R07 属 P09 既有阻塞如实保留）；FP R06 115→129+ART-P02-002 v33；"
    "0031/0033/0037 v6→v7；验收 criteria 达成：三方一致 14/14+函数头四要素 14/14+四族分化逐报告甄别落地+"
    "逐成员坐标机械复核相符+缺省分化逐成员断言+gofmt 零输出+§12 扫描零命中+本批 --verify PASS",
]
assert len(BT_B27_ROW) == 16

PT_B27_ROW = [
    BATCH, "P07",
    "P07-B27 收尾批：intid bool 8+float64 1+time.Time 1+int 断言余 4 共 14 函数（MOD-006）源码重建",
    "B27 开批+收口同轮（S-20261207-039 R4D 轮，B26 外审仲裁通过解锁）：intid 收尾批 14 函数四族逐报告甄别"
    "（bool 8 缺省分化 3 真 5 假/float64 1 原类型返回/time.Time 1 三路回退 time.Now/int 余量 4）；深度 "
    "R02..R06；编译 R07 留 P09；交付与开批同轮落位（B22/R3 先例）",
    "P07-B26", "", "COMPLETED", "AI", BATCH,
    "analysis/function_reports/FUNC-0xd18720..FUNC-0xd1a9a0(P06-B15 五件套交付件);ghidra_proj/tpg_app.gpr;"
    "analysis/disassembly/db(ART-P04-009);tracking/csv/function_master.csv(ART-P02-001);"
    "tracking/csv/dependency_master.csv;reconstruction/go.mod;"
    "reconstruction/app/internal/pkg/intid/intid.go(B26 后 74 函数)",
    "reconstruction/app/internal/pkg/intid/intid.go(续建 88 函数，收口登记);"
    "analysis/reconstruction/source_mapping/MOD-006.json(88 映射 summary implemented=88/88);"
    "reconstruction/app/internal/pkg/intid/intid_test.go(intCases 12+boolCases 8+float64/time 专项);"
    "tracking/csv/function_progress.csv(14 行 R06);tracking/csv/module_tasks.csv(MOD-006 rec 88/status "
    "COMPLETED)",
    "三方一致 14/14（mapping.file 存在+symbol 按形态解析+映射 r_state==function_progress 列，R06 短形归一）；"
    "函数头四要素 14/14；四族分化逐报告甄别落地（bool 缺省 3 真 5 假/time.Time 三路回退 time.Now/float64 原类型"
    "返回/int 零值 0）；intid 88/88 全量完成如实调和（mapping summary==module_tasks rec==源码函数数）；gofmt -l "
    "零输出；go.mod↔dependency_master 无新增依赖；§12 扫描新交付面零命中；本批 --verify PASS",
    ANCHOR, ANCHOR,
    "①开批+收口同轮（S-20261207-039 R4D 单轮，沿 B22/R3 先例；status 直接 COMPLETED）；②解锁链：B26 外审仲裁"
    "通过（三层证据复核获采纳，源码零改动维持，B26 行⑩尾注）B27 解锁；③14 函数四族逐报告甄别交付（bool 缺省 "
    "3 真 5 假/time.Time 三路回退 time.Now/float64 原类型返回/int 零值 0；键名 third_risk 无 is_ 前缀如实保留）；"
    "④FUNC-0xd1a9a0 报告伪源码块顺序仍为已知证据面缺陷形态，按坐标+asm 实现 gate first（asm 15<23 机械复核），"
    "报告不在本轮范围未改动；⑤intid.go 74→88（新增 time 导入）+intid_test.go（intCases 12+boolCases 8 含 def 列+"
    "float64/time 专项）+MOD-006.json 74→88 映射 implemented=88/88 三方调和==88；⑥MT MOD-006 rec 88+status "
    "COMPLETED（表内既有词汇；R07 属 P09 既有阻塞如实保留）；⑦FP R06 115→129+ART-P02-002 v33；0031/0033/0037 "
    "v6→v7；验收 criteria 达成；R07 编译验证留 P09（go.sum 既有阻塞如实保留，测试未实际运行）",
]
assert len(PT_B27_ROW) == 15


# --------------------------- the MOD-006.json builder -------------------------

def _b27_mapping(member):
    fid, name, fam, key, key_va, klen, klen_hex, _g, _gt, _l, desc, line, \
        ie, callers, bdef = member
    ev = [
        f"analysis/function_reports/{fid}/analysis.md (E1/E2/E3/E5)",
        f"键常量 {key}（0x{key_va:x},{klen}B）ELF .rodata 直读（报告 key@坐标行双证）",
        f"{ie} 入边/{callers} 调用方（call_graph_determined v1.2 DETERMINED）",
    ]
    if fam == "bool":
        notes = ("bool 断言族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（bool 描述符 0xf3a500 "
                 f"单值断言）→缺省回退 {'true' if bdef else 'false'}（{('MOV EAX,0x1' if bdef else 'XOR EAX,EAX')}）")
        if key == "third_risk":
            notes += "；键名 third_risk 无 is_ 前缀（与函数名命名不完全对称，ELF 直读为准）"
    elif fam == "float64":
        notes = ("float64 断言族唯一成员：描述符 0xf3a600 ELF 直读，DWARF 返回 float64——断言后原类型返回"
                 "（MOVSD XMM0,[RBX]）→缺省回退 0.0（XORPS XMM0,XMM0）")
    elif fam == "time.Time":
        notes = ("time.Time 断言族唯一成员：结构描述符 0x10c7ca0（24B wall/ext/loc）ELF 直读，DWARF 返回 "
                 "time.Time；家族唯一分化=缺键/nil/ContextIsNil 三路失败均回退 time.Now()（0x4d8300）而非零值；"
                 "24B 值 RAX/RBX/RCX 三寄存器返回")
    else:
        notes = ("int 断言族收尾成员：描述符 0xf3a640（size=8/kind=2 ELF 直读）单值断言→缺省回退 0")
    if fid == "FUNC-0xd1a9a0":
        notes += ("；本函数 P06-B15 报告伪源码块仍为已知顺序缺陷形态（Get 行置前），实现以坐标为准 gate first"
                  "（asm 行序机械复核），报告不在 B27 范围未改动")
    return {"function_id": fid, "file": "app/internal/pkg/intid/intid.go",
            "symbol": f"app/internal/pkg/intid.{name}",
            "source_position": f"intid.go:{line} (DWARF)", "r_state": "R06",
            "evidence": ev, "placeholder": None, "notes": notes}


def mod006_pre_fid_set():
    """The 74 pre-round mapping fids — state-independent: the B27 fids are
    filtered out, so this yields the same 74-set pre-round (88 present) and
    post-round (74 present)."""
    j = json.load(open(f"{ROOT}/{MOD006_JSON}", encoding="utf-8"))
    b27 = set(FIDS)
    return {m["function_id"] for m in j["mappings"]
            if m.get("function_id") not in b27}


def build_mod006_v7(src):
    """MOD-006.json (ART-P07-0033) v6 -> v7: 74 -> 88 mappings (the 14 B27
    entries appended in address order), summary implemented 74 -> 88, the
    partial-delivery note COMPLETION statement. Refuses on any drift."""
    j = json.loads(src)
    if j.get("module_id") != "MOD-006":
        sys.exit(f"PATCHER REFUSAL: mod006 module_id {j.get('module_id')!r} drifted")
    ms = j.get("mappings")
    if not isinstance(ms, list) or len(ms) != 74:
        sys.exit(f"PATCHER REFUSAL: mod006 mappings "
                 f"{len(ms) if isinstance(ms, list) else '?'} != 74 (target spent)")
    have = [m.get("function_id") for m in ms]
    if len(set(have)) != 74:
        sys.exit("PATCHER REFUSAL: mod006 duplicate function_ids")
    if any(m.get("function_id") in set(have) for m in map(_b27_mapping, MEMBERS)):
        sys.exit("PATCHER REFUSAL: a B27 mapping already present (target spent)")
    if MT_PRE_TAIL not in (j.get("partial_delivery_note") or ""):
        sys.exit("PATCHER REFUSAL: mod006 partial-delivery note drifted (no B26 tail)")
    if "B27 收尾批续建" in (j.get("partial_delivery_note") or ""):
        sys.exit("PATCHER REFUSAL: mod006 partial-delivery note already carries the B27 completion")
    want_sum = {"total": 88, "implemented": 74, "placeholder": 0}
    if j.get("summary") != want_sum:
        sys.exit(f"PATCHER REFUSAL: mod006 summary drift {j.get('summary')!r} (expected the 74/88 state)")
    ms.extend(_b27_mapping(m) for m in MEMBERS)
    j["summary"]["implemented"] = 88
    j["partial_delivery_note"] = (j.get("partial_delivery_note") or "") + MOD006_NOTE_APPEND
    return json.dumps(j, ensure_ascii=False, indent=2) + "\n"


# ---------------------- the tracking-file builders ----------------------------

def build_fp(fp_rows, T):
    """function_progress 14-row advance (pure function): R01 -> R06_IMPLEMENTED;
    analysis_status untouched (the sec.7 dual-track rule); last_session/
    last_updated set; the source+mapping ART ids appended to artifact_ids; the
    per-family B27 note APPENDED."""
    out = [r[:] for r in fp_rows]
    idx = {r[0]: i for i, r in enumerate(out)}
    for m in MEMBERS:
        fid = m[0]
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
        r[14] = r[14] + fp_b27_note(m)
    return out


def build_mt(mt_rows):
    """module_tasks MOD-006 row update (pure function): reconstructed 74 -> 88
    AND status IN_PROGRESS -> COMPLETED (the table's own vocabulary; 88/88
    zero-placeholder meets the row's acceptance criteria) + the B27 note
    appended; MOD-008 asserted untouched (5, IN_PROGRESS)."""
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
    if "B27 收尾批续建" in r[13]:
        sys.exit("PRE-WRITE REFUSAL: module_tasks MOD-006 already carries the B27 note")
    r[6] = MT_M6_NEW
    r[9] = "COMPLETED"
    r[13] = r[13] + MT_M6_NOTE_APPEND
    i8 = idx.get("MOD-008")
    if i8 is None or out[i8][6] != "5" or out[i8][9] != "IN_PROGRESS":
        sys.exit("FATAL: module_tasks MOD-008 drifted (expected rec=5/IN_PROGRESS)")
    return out


def build_bt(bt_rows):
    """batch_tasks: the NEW P07-B27 row appended OPENED-AND-CLOSED (COMPLETED,
    actual=1, same-round) + the B26 row gains the arbitration-passed note."""
    out = common.append_row(bt_rows, BT_B27_ROW, want_tail_id=BATCH_B26, tag="bt-b27")
    out = common.append_note(out, 0, 15, BATCH_B26, BT_B26_R4D_NOTE,
                             want_pre_tail=BT_R4C_NOTE, tag="bt-b26-r4d")
    return out


def build_pt(pt_rows, T):
    """project_tasks: the NEW P07-B27 row appended OPENED-AND-CLOSED + the B26
    row gains the arbitration-passed note."""
    out = common.append_row(pt_rows, PT_B27_ROW, want_tail_id=BATCH_B26, tag="pt-b27")
    out = common.append_note(out, 0, 14, BATCH_B26, PT_B26_R4D_NOTE,
                             want_pre_tail=PT_R4C_NOTE, tag="pt-b26-r4d")
    return out


def build_ck(c, T):
    return common.checkpoint_update(
        c,
        {"last_session_id": SESSION,
         "last_checkpoint_time": T,
         "next_session_plan": R4D_CK_NEXT_PLAN,
         "last_completed_task_id": BATCH,   # the DELIVERY-round flip
         "current_batch_id": BATCH,          # P07-B26 -> P07-B27
        },
        want={"status": "P07_IN_PROGRESS",
              "current_phase": "P07_IN_PROGRESS",
              "current_module_id": "MOD-006",
              "current_batch_id": BATCH_B26,
              "last_completed_task_id": BATCH_B26,
              "last_session_id": PREV_SESSION,
              "last_checkpoint_time": PREV_ANCHOR,
              "next_session_plan": R4C_CK_NEXT_PLAN},
        notes_append=CK_R4D_NOTE.replace("{T}", T),
        notes_spent_marker=CK_R4D_PREFIX,
        notes_guard_prefix=CK_R4C_PREFIX,
        tag="ck")


def build_mf(m, T):
    return common.manifest_update(m, MF_R4D_NOTE.replace("{T}", T),
                                  MF_R4D_PREFIX, MF_R4C_PREFIX,
                                  status_expect=MF_STATUS_OK,
                                  binary_id_expect=BINARY_ID, tag="mf")


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-07", SH_ROW_GOAL, "P07", TASK,
           SH_ROW_FIDS, SH_ROW_WORK.replace("{T}", T), SH_ROW_ARTS, "14", "0",
           "0", "tracking/session/session_checkpoint.json",
           R4D_CK_NEXT_PLAN, SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return common.append_row(sh_rows, row, want_tail_id=PREV_SESSION, tag="sh")


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i = common.find_row(out, 0, VAL002, "VAL-P06-002")
    r = out[i]
    if V95_FOLLOW in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v95 marker already present (target spent)")
    if not r[15].endswith(V94_FOLLOW):
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} not at the v94 tail (drifted)")
    if r[14] != PREV_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} executed_at {r[14]!r} drifted")
    r[14] = T
    r[15] = r[15] + V95_FOLLOW
    prev = VR_TAIL_PREV  # the pre-round VR tail (precondition-pinned)
    for vid, name, exp, act, _marker in VR_ROWS_SPEC:
        arts = "ART-P07-0048" if vid == "VAL-P07-034" else SELF_ART
        out = common.append_row(out, [vid, "STATIC_CONSISTENCY", "ARTIFACT",
                                      arts, name, VR_ENV, BINARY_ID, "-", exp,
                                      act, "PASS", "-", "", arts, T,
                                      "实测结果；预演副本逐字节实测，真仓收口复跑比对确认"],
                                want_tail_id=prev, tag=f"vr-{vid}")
        prev = vid
    return out


def bump_fp_row(rows, T):
    """Re-pin the FP row (ART-P02-002) in place: the FP file bytes change this
    round (the 14-row R06 flip). No desc suffix (the ART-P02-002 desc history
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
    """The registry face: the three deliverable bumps (0031/0033/0037 v6->v7,
    size/sha from the NEW bytes), the FP re-pin (v32->v33), and the self row
    (0052, v1, pinning this script's CURRENT bytes)."""
    out = [r[:] for r in ar0]
    # (row id, path, bump suffix) — all three rows bump v6 -> v7
    bump_rows = (
        ("ART-P07-0031", INTID_GO, BUMP_SUFFIX_0031),
        ("ART-P07-0033", MOD006_JSON, BUMP_SUFFIX_0033),
        ("ART-P07-0037", INTID_TEST_GO, BUMP_SUFFIX_0037),
    )
    for aid, rel, suffix in bump_rows:
        out = common.bump_in_place_row(out, aid, rel, T, blobs[rel], suffix,
                                       "6", SESSION, tag=f"bump-{aid}")
    out = bump_fp_row(out, T)
    out = common.append_registry_row(out, common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P07-0051"), tag="reg-0052")
    return out


# --------------------------- delivered-plane checks ---------------------------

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


def member_evidence_findings():
    """The per-member three-face sweep, mechanically re-checked at every run:
    (1) the ELF raw bytes — the gate CALL rel32 targets 0xd174c0
    (util.ContextIsNil), the Get site is CALL RDX (ffd2), the LEA at the
    pinned coordinate is LEA RDX,[desc] (48 8d 15 + rel32), and the .rodata
    string at key_va reads back EXACTLY the key; (2) the asm listing line
    order — the gate line precedes the Get line, the gate line is CALL
    0x00d174c0, the Get line is CALL RDX, the LEA line carries the descriptor;
    (3) the intid.go source block order — the ContextIsNil gate precedes the
    Get call. Any finding is a refusal — the record stays true at production
    AND at verify time."""
    out = []
    addr, offset = _elf_text_mapping(f"{ROOT}/{ELF_REL}")
    if (addr, offset) != (0x401000, 0x1000):
        out.append(f"ELF: .text mapping {addr:#x}@{offset:#x} != the pinned "
                   "0x401000@0x1000 caliber")
    binb = open(f"{ROOT}/{ELF_REL}", "rb").read()
    itext = open(f"{ROOT}/{INTID_GO}", encoding="utf-8").read()
    blocks = re.split(r"(?m)^func ", itext)
    fo = lambda a: a - 0x400000
    for fid, name, fam, key, key_va, klen, klen_hex, gate, get, lea, desc, \
            _line, _ie, _callers, _bdef in MEMBERS:
        g, t, l, d = int(gate, 16), int(get, 16), int(lea, 16), int(desc, 16)
        gb = binb[fo(g):fo(g) + 5]
        if gb[0] != 0xE8 or (g + 5 + struct.unpack_from("<i", gb, 1)[0]) != 0xd174c0:
            out.append(f"{fid}: the ELF gate bytes at {gate} are not "
                       f"CALL 0xd174c0 ({gb.hex()})")
        if binb[fo(t):fo(t) + 2] != b"\xff\xd2":
            out.append(f"{fid}: the ELF Get bytes at {get} are not CALL RDX")
        lb = binb[fo(l):fo(l) + 7]
        if lb[:3] != b"\x48\x8d\x15" \
                or (l + 7 + struct.unpack_from("<i", lb, 3)[0]) != d:
            out.append(f"{fid}: the ELF LEA at {lea} does not target the "
                       f"descriptor {desc} ({lb.hex()})")
        kb = binb[fo(key_va):fo(key_va) + klen]
        if kb.decode("utf-8", "replace") != key:
            out.append(f"{fid}: the ELF .rodata string at 0x{key_va:x} is not "
                       f"{key!r} ({kb!r})")
        alines = open(f"{ROOT}/analysis/function_reports/{fid}/disassembly.asm",
                      encoding="utf-8").read().splitlines()
        gi = [i for i, ln in enumerate(alines) if ln.startswith(gate[2:])]
        ti = [i for i, ln in enumerate(alines) if ln.startswith(get[2:])]
        li = [i for i, ln in enumerate(alines) if ln.startswith(lea[2:])]
        if len(gi) != 1 or len(ti) != 1 or len(li) != 1:
            out.append(f"{fid}: the asm listing address lookup drifted "
                       f"({len(gi)}/{len(ti)}/{len(li)})")
            continue
        if gi[0] >= ti[0]:
            out.append(f"{fid}: the asm listing still lists the Get line "
                       "at/above the gate line")
        if "CALL 0x00d174c0" not in alines[gi[0]]:
            out.append(f"{fid}: the asm gate line is not CALL 0x00d174c0")
        if "CALL RDX" not in alines[ti[0]]:
            out.append(f"{fid}: the asm Get line is not CALL RDX")
        if f"LEA RDX,[{desc}]" not in alines[li[0]]:
            out.append(f"{fid}: the asm LEA line does not carry {desc}")
        blk = [b for b in blocks
               if b.startswith(f"{name}(c gin_core.Context)")
               and f'c.Get("{key}")' in b]
        if len(blk) != 1:
            out.append(f"intid.go: the {key} function block not found "
                       f"({len(blk)})")
            continue
        b = blk[0]
        ci = b.find("util.ContextIsNil(c)")
        ge = b.find(f'c.Get("{key}")')
        if ci == -1 or ci > ge:
            out.append(f"intid.go: {name} — the source Get precedes the "
                       "ContextIsNil gate")
    return out


def deliverable_findings(post):
    """The delivered Go/test/mapping face. `post=False` runs the PRE-round
    checks (MOD-006.json still at the 74-mapping state and MT rec 74 — both
    land in-transaction; the Go files already carry the delivery bytes);
    `post=True` re-runs everything including the in-transaction MOD-006/MT
    state (used by --verify so a regression cannot slip past)."""
    out = []
    itext = open(f"{ROOT}/{INTID_GO}", encoding="utf-8").read()
    nfunc = len(re.findall(r"^func [A-Z]", itext, re.M))
    if nfunc != 88:
        out.append(f"intid.go: {nfunc} exported function declarations != 88")
    if itext.count('c.Get("') != 88:
        out.append(f"intid.go: c.Get(<literal>) count {itext.count('c.Get(\"')} != 88")
    if itext.count("return v.(bool)") != 9:      # IsFlagInnerBool + the 8 new
        out.append("intid.go: return v.(bool) count != 9")
    if itext.count("return v.(int)") != 13:      # 9 B25 + HttpCodeInt + 4 new
        out.append("intid.go: return v.(int) count != 13")
    if itext.count("return int(v.(int64))") != 28:
        out.append("intid.go: int(v.(int64)) occurrences != 28")
    if itext.count("return v.(float64)") != 1:
        out.append("intid.go: the float64 assertion form missing")
    if itext.count("return initTime.(time.Time)") != 1:
        out.append("intid.go: the time.Time assertion form missing")
    if 'return time.Now()' not in itext:
        out.append("intid.go: the time.Now() fallback missing")
    if '"time"' not in itext:
        out.append("intid.go: the time import missing")
    for fid, name, fam, key, _va, _kl, _kh, _g, _gt, _l, desc, _ln, _ie, _c, \
            bdef in MEMBERS:
        sig = {"float64": "float64", "time.Time": "time.Time",
               "bool": "bool", "int": "int"}[fam]
        if f"func {name}(c gin_core.Context) {sig} {{\n" not in itext:
            out.append(f"intid.go: {name} declaration missing")
        if f"Reconstruction of {fid} (P06-B15)" not in itext:
            out.append(f"intid.go: the {fid} header comment missing")
        if itext.count(f'c.Get("{key}")') != 1:
            out.append(f"intid.go: key {key!r} Get-site count != 1")
        if fam == "bool":
            blk = [b for b in re.split(r"(?m)^func ", itext)
                   if f'c.Get("{key}")' in b]
            if len(blk) == 1:
                want = "return true" if bdef else "return false"
                if blk[0].count(want) != 2 or blk[0].count(
                        "return true" if not bdef else "return false") != 0:
                    out.append(f"intid.go: {name} zero-path defaults drifted "
                               f"(want {want} x2 only)")
    if "累计 88/88 全量交付" not in itext or "0xf3a500" not in itext \
            or "0xf3a600" not in itext or "0x10c7ca0" not in itext:
        out.append("intid.go: the file-header B27 markers missing")
    if "88 函数零占位" not in itext:
        out.append("intid.go: the header zero-placeholder marker missing")
    # the established faces stay intact (the earlier families untouched)
    if "return v.(string)" not in itext:
        out.append("intid.go: the string single-value assertion forms missing")
    if itext.count('c.Get("mm_api_do_prcess_cost")') != 1 \
            or "原源码拼写错误" not in itext:
        out.append("intid.go: the original-typo key form drifted")
    ttext = open(f"{ROOT}/{INTID_TEST_GO}", encoding="utf-8").read()
    m64 = re.search(r"\tint64Cases := \[\]struct \{.*?\n\t\}\n", ttext, re.S)
    if m64 is None or len(re.findall(r"^\t\t\{", m64.group(0), re.M)) != 28:
        out.append("int64Cases: the 28-row B26 table drifted")
    mi = re.search(r"\tintCases := \[\]struct \{.*?\n\t\}\n", ttext, re.S)
    if mi is None:
        out.append("intCases: the table missing")
    else:
        rows = re.findall(r'^\t\t\{"([A-Za-z]+)", "([^"]+)", ([A-Za-z]+)\},$',
                          mi.group(0), re.M)
        if len(rows) != 12:
            out.append(f"intCases: {len(rows)} rows != 12")
        want_int = [("DemoteLevelInt", "demote_level", "DemoteLevelInt"),
                    ("CreatedInt", "created", "CreatedInt"),
                    ("PromptTokensInt", "prompt_tokens", "PromptTokensInt"),
                    ("PromptCacheHitTokensInt", "prompt_cache_hit_tokens",
                     "PromptCacheHitTokensInt"),
                    ("PromptOrgTokensInt", "prompt_org_tokens", "PromptOrgTokensInt"),
                    ("CompletionTokensInt", "completion_tokens", "CompletionTokensInt"),
                    ("AdmQidInt", "qid", "AdmQidInt"),
                    ("RealOrgIdInt", "real_org", "RealOrgIdInt")]
        want_int += [(m[1], m[3], m[1]) for m in INT_MEMBERS]
        if rows != want_int:
            out.append("intCases: the (name,key,fn) rows drifted from the report facts")
    mb = re.search(r"\tboolCases := \[\]struct \{.*?\n\t\}\n", ttext, re.S)
    if mb is None:
        out.append("boolCases: the table missing")
    else:
        rows = re.findall(
            r'^\t\t\{"([A-Za-z]+)", "([^"]+)", (true|false), ([A-Za-z]+)\},$',
            mb.group(0), re.M)
        want_b = [(m[1], m[3], "true" if m[14] else "false", m[1])
                  for m in BOOL_MEMBERS]
        if rows != want_b:
            out.append("boolCases: the (name,key,def,fn) rows drifted from the "
                       "report facts")
    if "tc.def" not in ttext:
        out.append("boolCases: the def-divergence loop form missing")
    if "ModelUsageFloat(mockContext{store: map[string]any{\"model_usage\": 3.25}" not in ttext:
        out.append("the ModelUsageFloat float64-literal case missing")
    if "InitTime(mockContext{store: map[string]any{\"init_time\": stamp}" not in ttext \
            or "got.Before(before)" not in ttext:
        out.append("the InitTime freshness-assert cases missing")
    if "cumulative 88/88" not in ttext:
        out.append(f"{INTID_TEST_GO}: the header cumulative marker missing")
    if "func TestHttpCodeInt(" not in ttext:
        out.append(f"{INTID_TEST_GO}: the B25 divergence test TestHttpCodeInt missing")
    m6 = json.load(open(f"{ROOT}/{MOD006_JSON}", encoding="utf-8"))
    if not post:
        # PRE-round: MOD-006.json still at the 74-mapping state, MT rec 74 —
        # the B27 mappings/rec/status land inside the transaction
        if m6.get("summary") != {"total": 88, "implemented": 74, "placeholder": 0}:
            out.append(f"MOD-006 summary drift {m6.get('summary')!r} (pre-round 74/88)")
        ms = m6.get("mappings", [])
        if len(ms) != 74:
            out.append(f"MOD-006 mappings drifted (pre-round expected 74, got {len(ms)})")
        if any(m.get("function_id") in set(FIDS) for m in ms):
            out.append("MOD-006: a B27 mapping already present pre-round (target spent)")
        if "B27 收尾批续建" in (m6.get("partial_delivery_note") or ""):
            out.append("MOD-006: the note already carries the B27 completion")
        want_rec = MT_M6_PRE
        want_status = "IN_PROGRESS"
    else:
        if m6.get("summary") != {"total": 88, "implemented": 88, "placeholder": 0}:
            out.append(f"MOD-006 summary drift {m6.get('summary')!r}")
        ms = m6.get("mappings", [])
        if len(ms) != 88:
            out.append(f"MOD-006 mappings drifted (expected 88, got {len(ms)})")
        byfid = {m.get("function_id"): m for m in ms}
        for m in MEMBERS:
            mm = byfid.get(m[0])
            if mm is None:
                out.append(f"MOD-006: the {m[0]} mapping missing")
                continue
            if mm.get("symbol") != f"app/internal/pkg/intid.{m[1]}" \
                    or mm.get("r_state") != "R06" \
                    or mm.get("source_position") != f"intid.go:{m[11]} (DWARF)" \
                    or mm.get("placeholder") is not None:
                out.append(f"MOD-006: the {m[0]} mapping fields drifted")
            if not any(m[3] in e for e in mm.get("evidence", [])):
                out.append(f"MOD-006: the {m[0]} mapping evidence lacks the key")
        if "B27 收尾批续建" not in (m6.get("partial_delivery_note") or ""):
            out.append("MOD-006: the note lacks the B27 completion statement")
        want_rec = MT_M6_NEW
        want_status = "COMPLETED"
    # three-way reconciliation: mapping summary == MT rec == source count
    mt = common.read_csv(f"{ROOT}/{MT}")
    _mtd = {x[0]: x for x in mt[1:]}
    if _mtd.get("MOD-006", [""] * 14)[6] != want_rec:
        out.append(f"three-way: module_tasks MOD-006 rec != {want_rec}")
    if _mtd.get("MOD-006", [""] * 14)[9] != want_status:
        out.append(f"module_tasks MOD-006 status != {want_status}")
    if int(_mtd["MOD-006"][6]) != m6["summary"]["implemented"] != nfunc:
        out.append("three-way: implemented/rec/source-count mismatch")
    return out


# ------------------------------- production -----------------------------------

def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"R4D anchor {ANCHOR}")
    ar0 = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard (BEFORE all preconditions; keys on RECORD existence) ----
    hits = []
    if SELF_ART in byid:
        hits.append(f"artifact_registry: {SELF_ART} already present")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_R4D_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R4D paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R4D_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R4D paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    common.assert_cols(_vr0, 16, "validation_results(pre)")
    _spec_ids = {vid for vid, _n, _e, _a, _m in VR_ROWS_SPEC}
    if any(r and r[0] in _spec_ids for r in _vr0[1:]):
        hits.append("validation_results: VAL-P07-034..041 rows already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and V95_FOLLOW in _v2m[0][15]:
        hits.append(f"validation_results: {VAL002} v95 marker already present")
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
    if any(r and r[0] == BATCH for r in _bt0g[1:]):
        hits.append(f"batch_tasks: {BATCH} row already present")
    if BT_B26_R4D_NOTE in "".join(
            r[15] for r in _bt0g[1:] if r and r[0] == BATCH_B26):
        hits.append(f"batch_tasks: {BATCH_B26} already carries the arbitration note")
    _pt0g = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0g, 15, "project_tasks(guard)")
    if any(r and r[0] == BATCH for r in _pt0g[1:]):
        hits.append(f"project_tasks: {BATCH} row already present")
    if PT_B26_R4D_NOTE in "".join(
            r[14] for r in _pt0g[1:] if r and r[0] == BATCH_B26):
        hits.append(f"project_tasks: {BATCH_B26} already carries the arbitration note")
    for aid in ("ART-P07-0031", "ART-P07-0033", "ART-P07-0037"):
        _r = byid.get(aid)
        if _r is not None and _r[10] == "7":
            hits.append(f"artifact_registry: {aid} already at v7")
    if FP_ROW_ART in byid and byid[FP_ROW_ART][10] == FP_VER_NEW:
        hits.append(f"artifact_registry: {FP_ROW_ART} already at v{FP_VER_NEW}")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions (the post-R4C state with the out-of-band delivery face) ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != BATCH_B26 \
            or _ck0.get("current_module_id") != "MOD-006" \
            or _ck0.get("last_completed_task_id") != BATCH_B26 \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R4C state")
    if _ck0.get("last_session_id") != \
            (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R4D base")
    if _ck0.get("next_session_plan") != R4C_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if CK_R4D_PREFIX in _ck0.get("notes", "") \
            or CK_R4C_PREFIX not in _ck0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted")
    ids0 = list(_ck0.get("open_issue_ids") or [])
    if len(ids0) != 10 or any(i.startswith("ISSUE-P07-") for i in ids0):
        sys.exit(f"PRECONDITION REFUSAL: ck open_issue_ids drifted ({len(ids0)} ids)")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if MF_R4D_PREFIX in _mf0.get("notes", "") \
            or MF_R4C_PREFIX not in _mf0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail="
                 f"{(ar0[-1][0] if ar0 and ar0[-1] else None)!r}; expected "
                 f"{REG_ROWS_PRE} / {REG_TAIL_PREV})")
    # the TEN historical carriers + r4a/common/r4b/r4c: rows PINNED at their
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
    for aid, path, want_session in ((REG_TAIL_PREV, R4C_SCRIPT, R4C_SESSION),
                                    ("ART-P07-0050", R4B_SCRIPT, "S-20261207-037"),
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
    for aid, rel, sfx in B26_REWORK_ROWS:
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != "2" or r[6] != rel or r[12] != R4C_SESSION \
                or not (r[13] or "").endswith(sfx) \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v2 reg==disk "
                     "R4C rework state (zero-touch base)")
    for rel in B25_PSEUDO:
        if not os.path.exists(f"{ROOT}/{rel}"):
            sys.exit(f"PRECONDITION REFUSAL: the B25 pseudocode {rel} missing")
    # the deliverable rows: 0033 (MOD-006.json, NOT yet written) reg==disk at
    # v6; 0031/0037 rows still at v6 (the OUT-OF-BAND face — their disks drift
    # BY DESIGN until this transaction bumps them)
    r33 = byid.get("ART-P07-0033")
    b33 = open(f"{ROOT}/{MOD006_JSON}", "rb").read()
    if r33 is None or r33[10] != "6" or r33[6] != MOD006_JSON \
            or r33[9] != hashlib.sha256(b33).hexdigest() \
            or r33[8] != str(len(b33)):
        sys.exit("PRECONDITION REFUSAL: ART-P07-0033 not at the v6 reg==disk state")
    for aid, rel in (("ART-P07-0031", INTID_GO), ("ART-P07-0037", INTID_TEST_GO)):
        r = byid.get(aid)
        if r is None or r[10] != "6" or r[6] != rel:
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v6 row state")
    _rfp = byid.get(FP_ROW_ART)
    if _rfp is None or _rfp[10] != FP_VER_PREV \
            or _rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or _rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"PRECONDITION REFUSAL: {FP_ROW_ART} not at the v{FP_VER_PREV} pin")
    # 036 v94 + the snapshot file
    _r036 = _r036_0
    if _r036 is None or _r036[10] != SNAP_VER_PREV \
            or not (_r036[13] or "").startswith("VAL-P06-002 验证记录（v94：") \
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
            or not _v2m[0][15].endswith(V94_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v94 tail state")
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
            or _bt0g[-1][0] != BATCH_B26 or _bt0g[-1][10] != "COMPLETED" \
            or _bt0g[-1][9] != "1" or _bt0g[-1][11] != "S-20261207-036/037" \
            or not _bt0g[-1][15].endswith(BT_R4C_NOTE):
        sys.exit("PRECONDITION REFUSAL: batch_tasks not at the post-R4C state")
    if len(_pt0g) - 1 != PT_ROWS_PRE or not _pt0g or not _pt0g[-1] \
            or _pt0g[-1][0] != BATCH_B26 or _pt0g[-1][6] != "COMPLETED" \
            or _pt0g[-1][13] != ANCHOR \
            or not _pt0g[-1][14].endswith(PT_R4C_NOTE):
        sys.exit("PRECONDITION REFUSAL: project_tasks not at the post-R4C state")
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
    # the 14 target dirs: 42 STATIC faces (asm/pseudo/evidence) at v1
    # reg==disk @S-20261130-004; the analysis/metadata rows at their
    # historical versions (0xd18720's at v2 @the R3X-era remediation, the
    # rest at v1) — all reg==disk
    for fid, aids in TARGET_STATIC.items():
        for aid, fn in zip(aids, ("disassembly.asm", "pseudocode_ghidra.c",
                                  "evidence.json")):
            rel = f"analysis/function_reports/{fid}/{fn}"
            r = byid.get(aid)
            b = open(f"{ROOT}/{rel}", "rb").read()
            if r is None or r[10] != "1" or r[6] != rel \
                    or r[12] != "S-20261130-004" \
                    or r[9] != hashlib.sha256(b).hexdigest() \
                    or r[8] != str(len(b)):
                sys.exit(f"PRECONDITION REFUSAL: {aid} ({rel}) not at the v1 "
                         "reg==disk static face")
    for fid, aids in TARGET_ANALYSIS.items():
        for aid, fn in zip(aids, ("analysis.md", "metadata.json")):
            rel = f"analysis/function_reports/{fid}/{fn}"
            r = byid.get(aid)
            b = open(f"{ROOT}/{rel}", "rb").read()
            if r is None or r[6] != rel \
                    or r[9] != hashlib.sha256(b).hexdigest() \
                    or r[8] != str(len(b)):
                sys.exit(f"PRECONDITION REFUSAL: {aid} ({rel}) not at the "
                         "reg==disk state")
    f = deliverable_findings(post=False)
    if f:
        sys.exit("PRECONDITION REFUSAL: deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    f = member_evidence_findings()
    if f:
        sys.exit("PRECONDITION REFUSAL: member evidence findings:\n"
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
        sys.exit(f"PRECONDITION REFUSAL: pre-R4D bare validator drift "
                 f"{sorted(got_drift)!r} != the out-of-band face "
                 f"{sorted(want_drift)!r} / missing {_vres.get('missing')!r}")
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/app"],
                       capture_output=True, text=True)
    if r.returncode != 0 or r.stdout.strip():
        sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean: {r.stdout.strip()[:200]}")

    # ---- dry-run: build everything read-only, refuse before any write ----
    m6_new = build_mod006_v7(open(f"{ROOT}/{MOD006_JSON}", encoding="utf-8").read())
    new_fp = build_fp(_fp0, T)
    new_mt = build_mt(_mt0)
    new_bt = build_bt(_bt0g)
    new_pt = build_pt(_pt0g, T)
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
        CK_R4D_NOTE.replace("{T}", T), MF_R4D_NOTE.replace("{T}", T),
        SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T), SH_ROW_NOTES.replace("{T}", T),
        SH_ROW_ARTS, R4D_CK_NEXT_PLAN, V95_FOLLOW, SNAP95_DESC, SELF_DESC,
        BT_B26_R4D_NOTE, PT_B26_R4D_NOTE, MT_M6_NOTE_APPEND, MOD006_NOTE_APPEND,
        BT_B27_ROW[15], PT_B27_ROW[14], BT_B27_ROW[6], PT_B27_ROW[3],
        BUMP_SUFFIX_0031, BUMP_SUFFIX_0033, BUMP_SUFFIX_0037,
        *(fp_b27_note(m) for m in MEMBERS),
        *(x[1] + x[2] + x[3] for x in VR_ROWS_SPEC))

    # ============ Transaction: everything inside one envelope ============
    plane = [REG, SNAP, VR, IT, SH, CK, MF, BT, PT, FP, MT,
             "AGENTS.md", EVREG, INTID_GO, INTID_TEST_GO, MOD006_JSON,
             LOG_GO, MOD008_JSON, "reconstruction/go.mod", ELF_REL,
             R4C_SCRIPT, R4B_SCRIPT, R4A_SCRIPT, COMMON_REL,
             R3Y_SCRIPT, R3X_SCRIPT, R3W_SCRIPT, R3V_SCRIPT, R3U_SCRIPT,
             R3T_SCRIPT, R3S_SCRIPT, R3R_SCRIPT, R3P_SCRIPT, R3O_SCRIPT,
             R3Z_SCRIPT, R3M_SCRIPT, R3N_SCRIPT] \
        + [rel for _aid, rel in REWORK_ROWS] \
        + [rel for _aid, rel, _sfx in B26_REWORK_ROWS] \
        + list(B25_PSEUDO) \
        + [f"analysis/function_reports/{fid}/{fn}"
           for fid, aids in TARGET_STATIC.items()
           for fn in ("disassembly.asm", "pseudocode_ghidra.c", "evidence.json")] \
        + [f"analysis/function_reports/{fid}/{fn}"
           for fid, aids in TARGET_ANALYSIS.items()
           for fn in ("analysis.md", "metadata.json")]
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
        r36[13] = SNAP95_DESC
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
        # (MOD-006.json is written in-transaction; the Go files stay at their
        # out-of-band bytes THROUGH the transaction, so they are zero-touch
        # assertable here.)
        common.assert_zero_touch(
            states, [f"{ROOT}/{x}" for x in
                     ("AGENTS.md", EVREG, IT, MOD008_JSON, LOG_GO,
                      "reconstruction/go.mod", ELF_REL,
                      R4C_SCRIPT, R4B_SCRIPT, R4A_SCRIPT, COMMON_REL,
                      R3Y_SCRIPT, R3X_SCRIPT, R3W_SCRIPT, R3V_SCRIPT,
                      R3U_SCRIPT, R3T_SCRIPT, R3S_SCRIPT, R3R_SCRIPT,
                      R3P_SCRIPT, R3O_SCRIPT, R3Z_SCRIPT, R3M_SCRIPT,
                      R3N_SCRIPT)
                     + tuple(rel for _a, rel in REWORK_ROWS)
                     + tuple(rel for _a, rel, _s in B26_REWORK_ROWS)
                     + B25_PSEUDO]
                     + [f"{ROOT}/analysis/function_reports/{fid}/{fn}"
                        for fid, _aids in TARGET_STATIC.items()
                        for fn in ("disassembly.asm", "pseudocode_ghidra.c",
                                   "evidence.json")]
                     + [f"{ROOT}/analysis/function_reports/{fid}/{fn}"
                        for fid, _aids in TARGET_ANALYSIS.items()
                        for fn in ("analysis.md", "metadata.json")])
        # the IT file: byte-identical (zero-touch)
        if common.read_csv(f"{ROOT}/{IT}") != [r[:] for r in _it0g]:
            sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker rows modified")
        # the EVREG file: byte-identical (zero-touch)
        if common.read_csv(f"{ROOT}/{EVREG}") != [r[:] for r in ev]:
            sys.exit("FATAL: ZERO-TOUCH violated: evidence_registry rows modified")
        # the BT/PT files: rows BEFORE the B26 row byte-preserved; the B26 row
        # moves IN PLACE (only its notes field grows, by the arbitration
        # note); the new B27 row is appended last
        _bt_now = common.read_csv(f"{ROOT}/{BT}")
        if _bt_now[:BT_ROWS_PRE] != [r[:] for r in _bt0g[:BT_ROWS_PRE]] \
                or len(_bt_now) != len(_bt0g) + 1 \
                or _bt_now[BT_ROWS_PRE][:15] != _bt0g[BT_ROWS_PRE][:15] \
                or _bt_now[BT_ROWS_PRE][15] != _bt0g[BT_ROWS_PRE][15] \
                + BT_B26_R4D_NOTE:
            sys.exit("FATAL: ZERO-TOUCH violated: batch_tasks pre-B27 rows modified")
        _pt_now = common.read_csv(f"{ROOT}/{PT}")
        if _pt_now[:PT_ROWS_PRE] != [r[:] for r in _pt0g[:PT_ROWS_PRE]] \
                or len(_pt_now) != len(_pt0g) + 1 \
                or _pt_now[PT_ROWS_PRE][:14] != _pt0g[PT_ROWS_PRE][:14] \
                or _pt_now[PT_ROWS_PRE][14] != _pt0g[PT_ROWS_PRE][14] \
                + PT_B26_R4D_NOTE:
            sys.exit("FATAL: ZERO-TOUCH violated: project_tasks pre-B27 rows modified")
        # SH stays append-only (a byte prefix); VR's pre-round rows are
        # byte-preserved EXCEPT the VAL-P06-002 row (the v95 follow update)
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
        f = deliverable_findings(post=True)
        if f:
            sys.exit("FATAL: deliverable findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))
        f = member_evidence_findings()
        if f:
            sys.exit("FATAL: member evidence findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))

        # ---- POST-WRITE TERMINAL GATE: strictly sequential ----
        # common self-test -> r4d self-test -> r4d verify -> bare -> gofmt.
        # --test-refusal NEVER concurrent (it runs post-closure, alone).
        for path, args, marker, vid in (
                (f"{ROOT}/{COMMON_REL}", ("--self-test",), "SELF-TEST PASS",
                 "VAL-P07-034"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS",
                 "VAL-P07-035"),
                (os.path.abspath(__file__), ("--verify",), "R4D VERIFY PASS",
                 "VAL-P07-037")):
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
                     f"{g.returncode}, VR row VAL-P07-038); rolling back all "
                     f"files\ngave: {g.stdout[-400:]}")
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/app"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"FATAL: terminal gate failed (gofmt -l not clean, VR row "
                     f"VAL-P07-039); rolling back all files\n"
                     f"{r.stdout.strip()[:200]}")
    except BaseException:
        common.rollback(states)
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY
    print("OK P07-B27 B27 closure batch written with anchor " + T)
    print(f"  the B26 arbitration PASSED (the R4C evidence table accepted); "
          f"B27 delivered: the LAST 14 intid functions R01->R06 (bool 8 with "
          f"the 3-true/5-false default divergence + float64 1 + time.Time 1 "
          f"with the time.Now() fallback + int 4); intid.go 74->88 functions "
          f"(a new time import); intid_test.go intCases 12 + boolCases 8 "
          f"(the def-divergence column) + the float64/time specials; "
          f"MOD-006.json 74->88 mappings, summary implemented=88/88 — the "
          f"MOD-006 intid package COMPLETE (six descriptor families closed, "
          f"zero placeholders; three-way implemented==rec==source-count==88); "
          f"MT MOD-006 rec 88 + status COMPLETED (the table's own vocabulary; "
          f"R07/P09 caveat recorded as-is); FP R06 115->129 + ART-P02-002 "
          f"v33; 0031/0033/0037 v6->v7; BT/PT P07-B27 opened and closed in "
          f"the same transaction (actual=1) + the B26 arbitration notes; the "
          f"ck delivery pointer flipped to P07-B27 (last_session "
          f"{SESSION} == the session_history tail {SH_ROWS_FINAL} rows); the "
          f"self row {SELF_ART} (registry {FINAL_ROWS} rows tail {SELF_ART}, "
          f"v1, reg==disk); 036 v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 "
          f"drift, gate-validated); the historical carriers 0036..0051 "
          f"byte-untouched and NOT bumped; gofmt -l zero output; the tests "
          f"NOT claimed to have run (compile R07/P09, go build BLOCKED — "
          f"go.sum + DEP-082); the terminal gate ran sequentially INSIDE the "
          f"envelope: common --self-test -> r4d --self-test -> r4d --verify "
          f"-> the bare validator -> gofmt, every rc and VR marker checked")


# --------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the R4D terminal state "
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
        if r is None or r[10] != "7" or r[12] != SESSION or r[6] != rel \
                or not (r[13] or "").endswith(want_sfx) \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v7 {SESSION} "
                     "reg==disk state")
    # the TEN historical carriers + r4a/common/r4b/r4c: rows STILL at their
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
    for aid, path, want_session in ((REG_TAIL_PREV, R4C_SCRIPT, R4C_SESSION),
                                    ("ART-P07-0050", R4B_SCRIPT, "S-20261207-037"),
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
    for aid, rel, sfx in B26_REWORK_ROWS:
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != "2" or r[6] != rel or r[12] != R4C_SESSION \
                or not (r[13] or "").endswith(sfx) \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the frozen v2 R4C rework "
                     "state (zero-touch violated)")
    for fid, aids in TARGET_STATIC.items():
        for aid, fn in zip(aids, ("disassembly.asm", "pseudocode_ghidra.c",
                                  "evidence.json")):
            rel = f"analysis/function_reports/{fid}/{fn}"
            r = byid.get(aid)
            b = open(f"{ROOT}/{rel}", "rb").read()
            if r is None or r[10] != "1" or r[6] != rel \
                    or r[12] != "S-20261130-004" \
                    or r[9] != hashlib.sha256(b).hexdigest() \
                    or r[8] != str(len(b)):
                sys.exit(f"VERIFY FAIL: {aid} ({rel}) not at the frozen v1 "
                         "reg==disk static face (zero-touch violated)")
    for fid, aids in TARGET_ANALYSIS.items():
        for aid, fn in zip(aids, ("analysis.md", "metadata.json")):
            rel = f"analysis/function_reports/{fid}/{fn}"
            r = byid.get(aid)
            b = open(f"{ROOT}/{rel}", "rb").read()
            if r is None or r[6] != rel \
                    or r[9] != hashlib.sha256(b).hexdigest() \
                    or r[8] != str(len(b)):
                sys.exit(f"VERIFY FAIL: {aid} ({rel}) not at the reg==disk "
                         "state (zero-touch violated)")
    rfp = byid.get(FP_ROW_ART)
    if rfp is None or rfp[10] != FP_VER_NEW or rfp[12] != SESSION \
            or rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v{FP_VER_NEW} "
                 "pin of function_progress.csv")
    f = deliverable_findings(post=True)
    if f:
        sys.exit("VERIFY FAIL: deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    f = member_evidence_findings()
    if f:
        sys.exit("VERIFY FAIL: member evidence findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP95_DESC:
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
    if ck.get("next_session_plan") != R4D_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("last_completed_task_id") != BATCH \
            or ck.get("current_batch_id") != BATCH \
            or ck.get("current_module_id") != "MOD-006":
        sys.exit("VERIFY FAIL: checkpoint completed/batch/module pointers "
                 f"must be {BATCH}/MOD-006 (the delivery-round flip)")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    ids = list(ck.get("open_issue_ids") or [])
    if len(ids) != 10 or any(i.startswith("ISSUE-P07-") for i in ids):
        sys.exit(f"VERIFY FAIL: ck open_issue_ids drifted ({len(ids)} ids)")
    if CK_R4D_PREFIX not in ck.get("notes", "") \
            or CK_R4C_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    s39 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s39) != 1 or s39[0][4] != TASK \
            or s39[0][3] != "P07" or s39[0][1] != "2026-12-07" \
            or s39[0][8] != "14":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    s38 = [x for x in sh[1:] if x and x[0] == PREV_SESSION]
    if len(s38) != 1 or s38[0][4] != "P07-B26" \
            or s38[0][8] != "0":
        sys.exit(f"VERIFY FAIL: the {PREV_SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != "
                 f"{SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_OK \
            or MF_R4D_PREFIX not in mf.get("notes", "") \
            or MF_R4C_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/R4D paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    _v2 = [x for x in vr[1:] if x and x[0] == VAL002]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(V95_FOLLOW) \
            or V94_FOLLOW not in _v2[0][15]:
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v95 follow state")
    _v7 = [x for x in vr[1:] if x and x[0].startswith("VAL-P07-")]
    _spec = [vid for vid, _n, _e, _a, _m in VR_ROWS_SPEC]
    _n = len(_spec)
    if ([x[0] for x in _v7[-_n:]] != _spec
            or any(x[10] != "PASS" or x[14] != r36[11] for x in _v7[-_n:])):
        sys.exit("VERIFY FAIL: the VAL-P07-034..041 rows missing/not-PASS/"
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
    if len(bt) - 1 != BT_ROWS_FINAL or not bt or not bt[-1] \
            or bt[-1][0] != BATCH or bt[-1][10] != "COMPLETED" \
            or bt[-1][9] != "1" or bt[-1][11] != SESSION \
            or not bt[-1][15].endswith(BT_B27_ROW[15]):
        sys.exit("VERIFY FAIL: batch_tasks B27 row not at the same-round "
                 "closure state")
    b26 = [x for x in bt[1:] if x and x[0] == BATCH_B26]
    if len(b26) != 1 or b26[0][10] != "COMPLETED" \
            or not b26[0][15].endswith(BT_B26_R4D_NOTE):
        sys.exit("VERIFY FAIL: batch_tasks B26 row missing the arbitration note")
    pt = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(pt, 15, "project_tasks(verify)")
    if len(pt) - 1 != PT_ROWS_FINAL or not pt or not pt[-1] \
            or pt[-1][0] != BATCH or pt[-1][6] != "COMPLETED" \
            or pt[-1][13] != ANCHOR \
            or not pt[-1][14].endswith(PT_B27_ROW[14]):
        sys.exit("VERIFY FAIL: project_tasks B27 row not at the same-round "
                 "closure state")
    p26 = [x for x in pt[1:] if x and x[0] == BATCH_B26]
    if len(p26) != 1 or p26[0][6] != "COMPLETED" \
            or not p26[0][14].endswith(PT_B26_R4D_NOTE):
        sys.exit("VERIFY FAIL: project_tasks B26 row missing the arbitration note")
    fp = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(fp, 15, "function_progress(verify)")
    n06 = sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED")
    if n06 != FP_R06_NEW:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != {FP_R06_NEW}")
    _fidx = {x[0]: x for x in fp[1:]}
    for m in MEMBERS:
        r = _fidx.get(m[0])
        if r is None or r[2] != "R06_IMPLEMENTED" or r[10] != SESSION \
                or "ART-P07-0031;ART-P07-0033" not in r[13] \
                or not r[14].endswith(fp_b27_note(m)):
            sys.exit(f"VERIFY FAIL: function_progress {m[0]} not at the R06 "
                     "B27 state")
    mt = common.read_csv(f"{ROOT}/{MT}")
    common.assert_cols(mt, 14, "module_tasks(verify)")
    _mtd = {x[0]: x for x in mt[1:]}
    if _mtd.get("MOD-006", [""] * 14)[6] != MT_M6_NEW \
            or _mtd.get("MOD-006", [""] * 14)[9] != "COMPLETED" \
            or not _mtd["MOD-006"][13].endswith(MT_M6_NOTE_APPEND) \
            or _mtd.get("MOD-008", [""] * 14)[6] != "5" \
            or _mtd.get("MOD-008", [""] * 14)[9] != "IN_PROGRESS":
        sys.exit("VERIFY FAIL: module_tasks MOD-006/008 states drifted")
    scan_files = [os.path.abspath(__file__),
                  f"{ROOT}/{INTID_GO}", f"{ROOT}/{INTID_TEST_GO}"]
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
    print(f"R4D VERIFY PASS: the B26 arbitration PASSED and B27 delivered — "
          f"the LAST 14 intid functions R01->R06 (bool 8 with the 3-true/"
          f"5-false default divergence; float64 1 as-is MOVSD; time.Time 1 "
          f"with the time.Now() three-path fallback; int 4 closing the "
          f"0xf3a640 remainder); intid.go 74->88 functions (a new time "
          f"import); intid_test.go intCases 12 + boolCases 8 (the def column) "
          f"+ the float64/time specials; MOD-006.json 74->88 mappings, "
          f"summary implemented=88/88 — the MOD-006 intid package COMPLETE "
          f"(six descriptor families closed, zero placeholders; "
          f"implemented==rec==source-count==88); MT MOD-006 rec 88 + status "
          f"COMPLETED (R07/P09 recorded as-is); FP R06 115->129 + "
          f"ART-P02-002 v33; 0031/0033/0037 v7 reg==disk; BT/PT P07-B27 "
          f"opened and closed same-round (actual=1) + the B26 arbitration "
          f"notes; the ck pointer flipped to P07-B27 ({SESSION} == the "
          f"session_history tail, {SH_ROWS_FINAL} rows); the self row "
          f"{SELF_ART} v1 reg==disk (registry {FINAL_ROWS} rows); 036 "
          f"v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift); the historical "
          f"carriers 0036..0051 byte-untouched and NOT bumped (0034 frozen "
          f"v6 re-audited; the full-depth predecessor list is EMPTY per "
          f"AGENTS sec.12.1); the per-member evidence sweep 14/14 (ELF "
          f"gate/Get/LEA/key + asm order + source order); gofmt -l zero "
          f"output; the tests NOT claimed to have run (compile R07/P09, go "
          f"build BLOCKED — go.sum + DEP-082, recorded not claimed); bare "
          f"validator 0 drift against {ROOT}")


# ------------------------------ refusal drill --------------------------------

def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R4D records; every
    run leaves all files byte-unchanged. NEVER concurrent with verify/
    self-test (strictly sequential)."""
    def _snapshot():
        files = [REG, SNAP, VR, IT, SH, CK, MF, BT, PT, FP, MT, EVREG,
                 INTID_GO, INTID_TEST_GO, MOD006_JSON, COMMON_REL, R4C_SCRIPT,
                 "analysis/function_reports/FUNC-0xd1a9a0/analysis.md"]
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
    # (b) a pre-present R4D checkpoint paragraph
    ck = json.load(open(f"{ROOT}/{CK}"))
    ck["notes"] += CK_R4D_NOTE.replace("{T}", T)
    open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
        json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-b FAIL: {r.stderr[-300:]}"
    common.atomic_write(f"{ROOT}/{CK}", pre[f"{ROOT}/{CK}"])
    _check(pre, "b")
    # (c) a pre-present R4D manifest paragraph
    mf = json.load(open(f"{ROOT}/{MF}"))
    mf["notes"] += MF_R4D_NOTE.replace("{T}", T)
    open(f"{ROOT}/{MF}", "w", encoding="utf-8").write(
        json.dumps(mf, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-c FAIL: {r.stderr[-300:]}"
    common.atomic_write(f"{ROOT}/{MF}", pre[f"{ROOT}/{MF}"])
    _check(pre, "c")
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R4D "
          "checkpoint paragraph / pre-present R4D manifest paragraph -> "
          "ONE-SHOT GUARD refusals; every drill left the plane "
          "byte-unchanged")


# -------------------------------- self-test ----------------------------------

def run_self_test():
    _t = ANCHOR
    # the member table structural invariants: 14 unique rows, the family
    # shape, the bool defaults, the coordinate deltas
    assert len(MEMBERS) == 14
    assert len(set(m[0] for m in MEMBERS)) == 14
    assert len(set(m[1] for m in MEMBERS)) == 14
    assert len(set(m[3] for m in MEMBERS)) == 14
    assert sum(1 for m in MEMBERS if m[2] == "bool") == 8
    assert sum(1 for m in MEMBERS if m[2] == "float64") == 1
    assert sum(1 for m in MEMBERS if m[2] == "time.Time") == 1
    assert sum(1 for m in MEMBERS if m[2] == "int") == 4
    assert sorted(m[14] for m in BOOL_MEMBERS) == [False] * 5 + [True] * 3
    for m in MEMBERS:
        assert int(m[8], 16) - int(m[7], 16) == 0x23, m[0]   # get - gate
        assert 0xeab000 <= m[4] < 0x2200000, m[0]            # .rodata sanity
    assert FIDS == tuple(sorted(FIDS, key=lambda x: int(x.split("-")[1], 16))), \
        "the members must be in address order"
    # the B27 rows carry the same-round closure and the family facts
    assert BT_B27_ROW[10] == "COMPLETED" and BT_B27_ROW[9] == "1" \
        and BT_B27_ROW[11] == SESSION
    assert PT_B27_ROW[6] == "COMPLETED" and PT_B27_ROW[13] == ANCHOR
    assert len(BT_B27_ROW) == 16 and len(PT_B27_ROW) == 15
    assert BT_B27_ROW[5] == "14" and len(BT_B27_ROW[4].split(";")) == 14
    assert "开批+收口同轮" in BT_B27_ROW[15] and "88/88" in BT_B27_ROW[15]
    assert "time.Now()" in BT_B27_ROW[15] and "third_risk" in BT_B27_ROW[15]
    # the fp note builder carries the per-family default divergence
    _n_true = fp_b27_note(BOOL_MEMBERS[0])
    _n_false = fp_b27_note(BOOL_MEMBERS[1])
    assert "缺省回退 true" in _n_true and "缺省回退 false" in _n_false
    assert fp_b27_note(MEMBERS[3]).count("time.Now()") == 1
    # the MOD-006 mapping builder: per-family notes + the 0xd1a9a0 disclosure
    _map = _b27_mapping(MEMBERS[13])
    assert _map["function_id"] == "FUNC-0xd1a9a0" \
        and _map["symbol"] == "app/internal/pkg/intid.AdmPreReportUsePidInt" \
        and _map["r_state"] == "R06" \
        and _map["source_position"] == "intid.go:985 (DWARF)" \
        and _map["placeholder"] is None \
        and "gate first" in _map["notes"] and "报告不在 B27 范围未改动" in _map["notes"]
    _mapb = _b27_mapping(BOOL_MEMBERS[0])
    assert "缺省回退 true" in _mapb["notes"] and "MOV EAX,0x1" in _mapb["notes"]
    _mapf = _b27_mapping(FLOAT_MEMBERS[0])
    assert "0xf3a600" in _mapf["notes"] and "MOVSD XMM0" in _mapf["notes"]
    _mapt = _b27_mapping(TIME_MEMBERS[0])
    assert "0x10c7ca0" in _mapt["notes"] and "time.Now()" in _mapt["notes"]
    # build_mod006_v7 on synthetic rows (positive + spent + drift negatives)
    _syn = {"module_id": "MOD-006",
            "mappings": [{"function_id": f"X{i}", "placeholder": None}
                         for i in range(74)],
            "summary": {"total": 88, "implemented": 74, "placeholder": 0},
            "partial_delivery_note": "前文" + MT_PRE_TAIL}
    _out = json.loads(build_mod006_v7(json.dumps(_syn, ensure_ascii=False)))
    assert len(_out["mappings"]) == 88
    assert _out["summary"] == {"total": 88, "implemented": 88, "placeholder": 0}
    assert _out["partial_delivery_note"].endswith(MOD006_NOTE_APPEND)
    assert "B27 收尾批续建" in _out["partial_delivery_note"]
    _syn["summary"]["implemented"] = 75
    try:
        build_mod006_v7(json.dumps(_syn, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the drifted mod006 summary accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    _syn["summary"]["implemented"] = 74
    _syn["mappings"] = _syn["mappings"][:73]
    try:
        build_mod006_v7(json.dumps(_syn, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the spent mod006 mapping count accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    # the tracking builders on synthetic rows (positive + spent negatives)
    _bt = [["h"] * 16, [BATCH_B26, "MOD-006", "n", "s", "f", "28", "c", "d",
                        "1", "1", "COMPLETED", "S-20261207-036/037", "i", "o",
                        "a", "notes" + BT_R4C_NOTE]]
    _bt2 = build_bt(_bt)
    assert len(_bt2) == 3 and _bt2[2][0] == BATCH \
        and _bt2[2][10] == "COMPLETED" and _bt2[2][9] == "1" \
        and _bt2[1][15].endswith(BT_B26_R4D_NOTE) \
        and BT_R4C_NOTE in _bt2[1][15]
    try:
        build_bt(_bt2)
        sys.exit("SELF-TEST FAIL: the spent BT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _pt = [["h"] * 15, [BATCH_B26, "P07", "n", "d", "P07-B25", "", "COMPLETED",
                        "AI", BATCH_B26, "i", "o", "a", _t, _t,
                        "notes" + PT_R4C_NOTE]]
    _pt2 = build_pt(_pt, _t)
    assert len(_pt2) == 3 and _pt2[2][0] == BATCH \
        and _pt2[2][6] == "COMPLETED" and _pt2[2][13] == _t \
        and _pt2[1][14].endswith(PT_B26_R4D_NOTE)
    try:
        build_pt(_pt2, _t)
        sys.exit("SELF-TEST FAIL: the spent PT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _ck = {"notes": "前文" + CK_R4C_PREFIX,
           "last_session_id": PREV_SESSION,
           "last_completed_task_id": BATCH_B26, "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": BATCH_B26,
           "current_module_id": "MOD-006",
           "last_checkpoint_time": PREV_ANCHOR,
           "next_session_plan": R4C_CK_NEXT_PLAN,
           "open_issue_ids": ["ISSUE-P06-050", "ISSUE-P06-051"]}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), _t)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["last_completed_task_id"] == BATCH  # the delivery flip
    assert _ck2["current_batch_id"] == BATCH        # P07-B26 -> P07-B27
    assert _ck2["next_session_plan"] == R4D_CK_NEXT_PLAN
    assert _ck2["open_issue_ids"] == ["ISSUE-P06-050", "ISSUE-P06-051"]
    assert _ck2["notes"].startswith("前文") and CK_R4D_PREFIX in _ck2["notes"] \
        and CK_R4C_PREFIX in _ck2["notes"]
    _bad = json.loads(json.dumps(_ck))
    _bad["next_session_plan"] = "drifted"
    try:
        build_ck(_bad, _t)
        sys.exit("SELF-TEST FAIL: the drifted ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_ck))
    _bad["current_batch_id"] = "P07-B27"
    try:
        build_ck(_bad, _t)
        sys.exit("SELF-TEST FAIL: the flipped ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _mf = {"status": MF_STATUS_OK, "notes": "lead" + MF_R4C_PREFIX,
           "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), _t)
    assert _mf2["status"] == MF_STATUS_OK and _mf2["binary_id"] == BINARY_ID
    assert _mf2["notes"].endswith(MF_R4D_NOTE.replace("{T}", _t))
    try:
        build_mf(_mf2, _t)
        sys.exit("SELF-TEST FAIL: the duplicate R4D paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _sh2 = build_sh([["h"] * 14, [PREV_SESSION] + ["y"] * 13], _t)
    assert len(_sh2) == 3 and _sh2[2][0] == SESSION and _sh2[2][4] == TASK \
        and _sh2[2][8] == "14" and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, _t)
        sys.exit("SELF-TEST FAIL: the duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _vr = [["h"] * 16,
           [VAL002] + ["x"] * 13 + [PREV_ANCHOR, "tail" + V94_FOLLOW],
           [VR_TAIL_PREV] + ["x"] * 15]
    _vr2 = build_vr(_vr, _t)
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(V95_FOLLOW)
    assert [x[0] for x in _vr2[3:]] == [vid for vid, _n, _e, _a, _m in VR_ROWS_SPEC]
    assert _vr2[3][3] == "ART-P07-0048" and _vr2[4][3] == SELF_ART \
        and _vr2[3][13] == "ART-P07-0048"
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: the duplicate VR markers accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the FP builder on synthetic rows (positive + spent negative)
    _fp = [["h"] * 15]
    for m in MEMBERS:
        _fp.append([m[0], "F06_SEMANTIC_ANALYZED", "R01_SOURCE_IDENTIFIED",
                    "", "", "", "", "", "", "", "S-OLD",
                    "2026-11-30T00:00:00Z", "", "ART-X",
                    "notes" + FP_PRE_TAIL])
    _fp2 = build_fp(_fp, _t)
    assert sum(1 for x in _fp2[1:] if x[2] == "R06_IMPLEMENTED") == 14
    assert all(x[10] == SESSION and x[13].endswith("ART-X;ART-P07-0031;"
                                                   "ART-P07-0033")
               for x in _fp2[1:])
    assert _fp2[1][14].endswith(fp_b27_note(MEMBERS[0]))
    try:
        build_fp(_fp2, _t)
        sys.exit("SELF-TEST FAIL: the spent FP build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the MT builder on synthetic rows (positive + spent negative)
    _mt = [["h"] * 14,
           ["MOD-006", "n", "d", "e", "88", "88", MT_M6_PRE, "0", "P1",
            "IN_PROGRESS", "", "", "", "notes" + MT_PRE_TAIL],
           ["MOD-008", "n", "d", "e", "5", "5", "5", "0", "P1",
            "IN_PROGRESS", "", "", "", "notes"]]
    _mt2 = build_mt(_mt)
    assert _mt2[1][6] == MT_M6_NEW and _mt2[1][9] == "COMPLETED" \
        and _mt2[1][13].endswith(MT_M6_NOTE_APPEND) \
        and _mt2[2][6] == "5" and _mt2[2][9] == "IN_PROGRESS"
    try:
        build_mt(_mt2)
        sys.exit("SELF-TEST FAIL: the spent MT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the registry builders on synthetic rows (bumps + FP re-pin + self row)
    _blob = "# synthetic bytes\n"
    _ar = [["h"] * 16, [REG_TAIL_PREV] + ["x"] * 15]
    for aid, rel in (("ART-P07-0031", INTID_GO), ("ART-P07-0033", MOD006_JSON),
                     ("ART-P07-0037", INTID_TEST_GO)):
        _ar.append([aid, "T", "B", "", "", "SOURCE_CODE", rel, "TXT",
                    "1", "0" * 64, "6", "2026-12-07T00:00:00Z", "S-20261207-037",
                    "old desc", "VERIFIED", ""])
    _ar.append([FP_ROW_ART, "T", "B", "", "", "CSV", FP, "CSV",
                "1", "0" * 64, FP_VER_PREV, "2026-12-07T00:00:00Z",
                "S-20261207-037", "old desc", "VERIFIED", ""])
    # NOTE: the synthetic registry build exercises the row mechanics only —
    # bump_fp_row re-pins the REAL FP file's size/sha (read-only), which is
    # state-independent for this builder test.
    _ar2 = build_registry(_ar, _t,
                          {INTID_GO: _blob, MOD006_JSON: _blob,
                           INTID_TEST_GO: _blob})
    assert [x[0] for x in _ar2[1:]] == [REG_TAIL_PREV,
                                        "ART-P07-0031", "ART-P07-0033",
                                        "ART-P07-0037", FP_ROW_ART,
                                        SELF_ART]
    _r31 = [x for x in _ar2[1:] if x[0] == "ART-P07-0031"][0]
    assert _r31[10] == "7" and _r31[12] == SESSION \
        and _r31[13].endswith(BUMP_SUFFIX_0031) \
        and _r31[9] == hashlib.sha256(_blob.encode("utf-8")).hexdigest()
    _rfp = [x for x in _ar2[1:] if x[0] == FP_ROW_ART][0]
    assert _rfp[10] == FP_VER_NEW and _rfp[12] == SESSION \
        and _rfp[13] == "old desc"  # no desc suffix on ART-P02-002
    _r52 = [x for x in _ar2[1:] if x[0] == SELF_ART][0]
    assert _r52[10] == "1" and _r52[12] == SESSION
    try:
        build_registry(_ar2, _t,
                       {INTID_GO: _blob, MOD006_JSON: _blob,
                        INTID_TEST_GO: _blob})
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
    # the live per-member evidence sweep (read-only; pre/post both valid)
    assert member_evidence_findings() == []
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
    print("SELF-TEST PASS: the member table 14-unique in address order with "
          "the family shape (bool 8/float64 1/time.Time 1/int 4; get-gate "
          "+0x23; the 3-true/5-false bool defaults); the B27 rows carry the "
          "same-round closure + the family facts; the fp note builder carries "
          "the per-family defaults; the MOD-006 mapping builder emits the "
          "per-family notes + the 0xd1a9a0 coordinate-order disclosure; "
          "build_mod006_v7 passes the synthetic 74->88 build and refuses "
          "drifted/spent states; the BT/PT builders append the same-round "
          "closed B27 rows + the B26 arbitration notes and refuse spent; the "
          "ck builder FLIPS completed/batch to P07-B27 and refuses "
          "drifted/flipped states; the mf builder refuses the spent "
          "paragraph; the SH builder appends functions_completed=14; the VR "
          "builder couples VAL-P06-002 to v95 and appends VAL-P07-034..041; "
          "the FP builder advances 14 rows with the per-family notes and "
          "refuses spent; the MT builder flips rec/status and refuses spent; "
          "the registry builders bump 0031/0033/0037 v6->v7, re-pin the FP "
          "row (no desc suffix) and append the self row, refusing spent "
          "states; CK/MF/BT/PT/VR/IT/SH/FP/MT live byte-round-trips; the "
          "live per-member evidence sweep returns zero findings; sec.12 "
          "boundary positives/negatives")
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
