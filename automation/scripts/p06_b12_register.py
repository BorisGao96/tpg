#!/usr/bin/env python3
"""P06-B12 registration: MOD-011 closing batch — 78 functions in four parallel
groups: A 15 route core + Whitelist/Proxy param family (export_p06_b12_a.log),
B 11 ModelRedirect/Dispatch (b.log), C 21 Browser/Prompt/Retrieval (c.log),
D 31 WebSearch/intent classification (d.log).

Batch scope (AGENTS §8): the MOD-011 remainder after B11 — the module's
business denominator (269) reaches full F06 coverage with this batch. 78/78
decompiled OK (E5 for 75 functions; 3 compiler-mechanical trampoline/defer
functions — e890e0/e892c0/ea1620 — verified at E2 only, recorded as such).
All 1895 direct rel32 calls are verified two-layer (B10-R1 caliber): L1 — every
E8 target recomputes byte-exactly from the raw bytes and equals the displayed
target; L2 — per-callsite bidirectional exact-set equality against the frozen
DB CALL_DIRECT/DIRECT rows (call_edges ART-P04-009, sha-pinned before any
read), with the reviewer group totals A282/B207/C665/D741 asserted (resident
verification, --verify re-runnable). Numeric corrections vs the working-task
figures, both component-verified from asm L1 and frozen DB L2 before use: the
authoritative CALL total is 282+207+665+741 = 1895 (the circulated "=1965" was
an arithmetic slip over its own correct components), and the instruction range
is 2-3213 (min = the 2-instruction DisableLog getter e44300).

External review PASS-WITH-NOTES, all items dispositioned here: 1xP2 — errno
0x27a9/0x27aa mislabeled 10121/10122, actually 10153/10154 (3 lines,
remediated + spot-checked, incl. cross-directory matrix sweep clearing e876e0);
4xP3 — (1) C-group 774 census typo closed (665); (2) New itab slot-annotation
batch distortion remediated + spot-checked; (3) chansend1 address label
0x40a4e0 corrected (both call sites are sends, C-group evidence overturned the
earlier makechan assumption); (4) e97cc0 coordinate density low — note-level,
recorded in task rows, files untouched. New ISSUE-P06-050 (OPEN,
BEHAVIORAL_DEFECT/DATA_RACE, does NOT block this registration — original-
program behavior discovery, not an analysis defect): WSR combination route —
on the retrieval-empty path the main flow reads the webSearch goroutine slots
without waiting chSearch (0xe9dc05 TEST RAX,RAX / 0xe9dc08 JNZ 0xe9dc16
skipping 0xe9dc11 CALL chanrecv / func1 sends at 0xe9e716 chansend1 0x40a4e0);
if func1 has not completed, the zero values are read and the webSearch result
is silently lost (confidence A structure / B frequency); P10 isolation plan:
dual-goroutine timing matrix. Remaining P10 candidates are carried in the
checkpoint/manifest notes (getUrlContent/getRetrievalResult network surface —
SSRF/prompt-injection, no real outbound in P10; io.ReadAll err discard e92e00;
10113 production site missing e89980; B11 carry-overs Proxy empty passthrough
and StyleTransfer GetKeyInfo-err; the limit negative-overflow candidate was
withdrawn after the B11 remediation; e97cc0 density note).

DELTA vs the B11 template (discipline otherwise unchanged): the 390 report
files were delivered by the analysis sessions (analysis.md/disassembly.asm/
pseudocode_ghidra.c are read-only inputs here — never rewritten). The script
mechanically BACKFILLS metadata.json/evidence.json only (session_id,
artifact_ids, registered_evidence_ids, created_at=anchor). EV rows are
extracted mechanically: the first E5 entry in document order (corroboration
claims "跨批互证/P05 互证/与 B2..." refused as the selected claim); all entries
must be confidence A with VERIFIED-prefixed status (qualified suffixes such as
VERIFIED（竞争安全性留 P10） are preserved and disclosed); EV level = the
function's top level (75 E5 / 3 E2 asserted); the 42 functions (D 31 + B 11) whose E5 claim is a family-level shared
statement additionally get the delivered metadata.role prepended (mechanical join, disclosed in those rows' notes).
Pre-write refusal guards the backfill targets: any metadata.json/evidence.json
already carrying session_id -> refuse; any of the 390 expected files missing
-> refuse.

Resident verification (re-runnable via --verify): for all 78 functions,
metadata entry/end/body/ninstr re-derived from the asm (last-instruction
exclusive end), slot caliber re-derived from function_master (entry+slot ==
next entry, adjacency convention), caliber declaration present in
size_caliber_note, asm/pseudocode/analysis pins == disk, artifact_ids ->
registry path check, and the two-layer 1895-call verification above with group
totals.

Discipline (P06-B2-R1/R2/R3 + B3..B11 lineage, unchanged): ONE-SHOT guard over
six record classes (now including issue_tracker) + preconditions (checkpoint
at the P06-B11 state, open/pending empty, 036 v40, 002 v15); one transactional
envelope (final gate INSIDE the envelope; BaseException rollback restores
pre-run bytes of every touched file); --test-refusal (two scenarios);
--test-rollback (isolated tree = git archive f76709b + version-pinned overlay
035/046/THIS script + the 78 pristine report dirs + injected run -> byte-level
rollback -> clean retry -> changeset equality vs the production tree -> one-
shot rerun refusal); --self-test (production assert_cols negative+positive;
DB cross-check four negatives + positive control); --test-no-post-envelope-
exit; all record timestamps == the pinned commit anchor (argv[1]).

Usage: p06_b12_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-no-post-envelope-exit |
            --test-refusal | --test-rollback | --inject-final-gate (test-only)
"""
import csv, gzip, hashlib, json, os, re, shutil, subprocess, sys, tempfile
from collections import Counter
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261127-007"
BATCH = "P06-B12"
TASK = "P06-B12"
MODULE = "MOD-011"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
# (fid, short name, entry, end exclusive, ninstr, dwarf_source, group A/B/C/D)
FUNCS = [
    ("FUNC-0xe44300", "DisableLogGetter", "0xe44300", "0xe44308", 2, "middle_disablelog.go:5", "A"),
    ("FUNC-0xe59280", "InitParamGetter", "0xe59280", "0xe59288", 2, "middle_init_param.go:25", "A"),
    ("FUNC-0xe5b6a0", "getTraceFieldData", "0xe5b6a0", "0xe5b72d", 41, "middle_init_param.go:265", "A"),
    ("FUNC-0xe5b740", "getTraceFieldDataInt", "0xe5b740", "0xe5b7c5", 39, "middle_init_param.go:277", "A"),
    ("FUNC-0xe5b7e0", "InitProxyParamGetter", "0xe5b7e0", "0xe5b885", 38, "middle_init_param.go:289", "A"),
    ("FUNC-0xe5b8a0", "InitProxyParamFunc1", "0xe5b8a0", "0xe5bf85", 346, "middle_init_param.go:297", "A"),
    ("FUNC-0xe5bfa0", "ModelDispatchGetter", "0xe5bfa0", "0xe5c002", 26, "middle_model_dispatch.go:21", "B"),
    ("FUNC-0xe5c020", "ModelDispatchHandler", "0xe5c020", "0xe5c3bf", 166, "middle_model_dispatch.go:22", "B"),
    ("FUNC-0xe5c3c0", "doModelDispatch", "0xe5c3c0", "0xe5cb90", 355, "middle_model_dispatch.go:40", "B"),
    ("FUNC-0xe5cba0", "updateParamByModelDispatch", "0xe5cba0", "0xe5d246", 318, "middle_model_dispatch.go:62", "B"),
    ("FUNC-0xe5d260", "ModelRedirectGetter", "0xe5d260", "0xe5d2c2", 26, "middle_model_redirect.go:20", "B"),
    ("FUNC-0xe5d2e0", "ModelRedirectHandler", "0xe5d2e0", "0xe5d67f", 166, "middle_model_redirect.go:21", "B"),
    ("FUNC-0xe5d680", "doModelRedirect", "0xe5d680", "0xe5df59", 426, "middle_model_redirect.go:39", "B"),
    ("FUNC-0xe5df60", "ModelRedirectForEvaluateGetter", "0xe5df60", "0xe5dfc2", 26, "middle_model_redirect.go:93", "B"),
    ("FUNC-0xe5dfe0", "ModelRedirectForEvaluateHandler", "0xe5dfe0", "0xe5e2a5", 135, "middle_model_redirect.go:94", "B"),
    ("FUNC-0xe5e2c0", "doModelRedirectForEvaluate", "0xe5e2c0", "0xe5e945", 313, "middle_model_redirect.go:109", "B"),
    ("FUNC-0xe5e960", "getModelRedirect", "0xe5e960", "0xe5ec65", 153, "middle_model_redirect.go:138", "B"),
    ("FUNC-0xe87300", "ProcessBrowserGetter", "0xe87300", "0xe87362", 26, "middle_process_browser.go:27", "C"),
    ("FUNC-0xe87380", "ProcessBrowserHandler", "0xe87380", "0xe876d4", 153, "middle_process_browser.go:28", "C"),
    ("FUNC-0xe876e0", "doProcessBrowser", "0xe876e0", "0xe87ef9", 372, "middle_process_browser.go:46", "C"),
    ("FUNC-0xe87f00", "updateParamByBrowser", "0xe87f00", "0xe890d8", 859, "middle_process_browser.go:71", "C"),
    ("FUNC-0xe890e0", "browserGoTrampoline", "0xe890e0", "0xe8912d", 25, "middle_process_browser.go:117", "C"),
    ("FUNC-0xe89140", "browserGoroutineBody", "0xe89140", "0xe892a6", 84, "middle_process_browser.go:117", "C"),
    ("FUNC-0xe892c0", "browserOpenCodedDefer", "0xe892c0", "0xe89303", 21, "middle_process_browser.go:123", "C"),
    ("FUNC-0xe89320", "getUrlContent", "0xe89320", "0xe89548", 123, "middle_process_browser.go:159", "C"),
    ("FUNC-0xe89560", "ProcessPromptGetter", "0xe89560", "0xe895c2", 26, "middle_process_prompt.go:27", "C"),
    ("FUNC-0xe895e0", "ProcessPromptHandler", "0xe895e0", "0xe8997f", 166, "middle_process_prompt.go:28", "C"),
    ("FUNC-0xe89980", "doProcessPrompt", "0xe89980", "0xe8a2b3", 429, "middle_process_prompt.go:46", "C"),
    ("FUNC-0xe8a2c0", "updateParamByPrompt", "0xe8a2c0", "0xe8e1cf", 3213, "middle_process_prompt.go:78", "C"),
    ("FUNC-0xe8e1e0", "replaceToolsQueryValue", "0xe8e1e0", "0xe8e6af", 234, "middle_process_prompt.go:317", "C"),
    ("FUNC-0xe8e6c0", "mapToolsQueryValue", "0xe8e6c0", "0xe8eb85", 245, "middle_process_prompt.go:342", "C"),
    ("FUNC-0xe8eba0", "ProcessRetrievalGetter", "0xe8eba0", "0xe8ec02", 26, "middle_process_retrieval.go:30", "C"),
    ("FUNC-0xe8ec20", "ProcessRetrievalHandler", "0xe8ec20", "0xe8ee97", 122, "middle_process_retrieval.go:31", "C"),
    ("FUNC-0xe8eea0", "doProcessRetrieval", "0xe8eea0", "0xe8f753", 406, "middle_process_retrieval.go:48", "C"),
    ("FUNC-0xe8f760", "updateParamByRetrieval", "0xe8f760", "0xe91fa6", 1962, "middle_process_retrieval.go:93", "C"),
    ("FUNC-0xe91fc0", "retrievalOpenCodedDefer", "0xe91fc0", "0xe921f0", 121, "middle_process_retrieval.go:94", "C"),
    ("FUNC-0xe92200", "getRetrievalResult", "0xe92200", "0xe92ae5", 403, "middle_process_retrieval.go:223", "C"),
    ("FUNC-0xe92b00", "ProcessWebSearchGetter", "0xe92b00", "0xe92b62", 26, "middle_process_web_search.go:53", "D"),
    ("FUNC-0xe92b80", "ProcessWebSearchHandler", "0xe92b80", "0xe92df7", 122, "middle_process_web_search.go:54", "D"),
    ("FUNC-0xe92e00", "doProcessWebSearch", "0xe92e00", "0xe934f9", 324, "middle_process_web_search.go:71", "D"),
    ("FUNC-0xe93500", "updateParamByWebSearch", "0xe93500", "0xe95aae", 1899, "middle_process_web_search.go:99", "D"),
    ("FUNC-0xe95ac0", "goroutineRstLen", "0xe95ac0", "0xe95e58", 169, "middle_process_web_search.go:191", "D"),
    ("FUNC-0xe95e60", "goroutineQuerySplit", "0xe95e60", "0xe960ab", 105, "middle_process_web_search.go:176", "D"),
    ("FUNC-0xe960c0", "goroutineAction", "0xe960c0", "0xe961e5", 69, "middle_process_web_search.go:158", "D"),
    ("FUNC-0xe96200", "webSearchOpenCodedDefer", "0xe96200", "0xe96430", 121, "middle_process_web_search.go:100", "D"),
    ("FUNC-0xe96440", "getWebSearchResult", "0xe96440", "0xe968ca", 236, "middle_process_web_search.go:275", "D"),
    ("FUNC-0xe968e0", "intentClassifyV1", "0xe968e0", "0xe97ca5", 1009, "middle_process_web_search.go:302", "D"),
    ("FUNC-0xe97cc0", "skillClassifyLLM", "0xe97cc0", "0xe98f65", 955, "middle_process_web_search.go:407", "D"),
    ("FUNC-0xe98f80", "skillClassifyRace", "0xe98f80", "0xe992ee", 158, "middle_process_web_search.go:498", "D"),
    ("FUNC-0xe99300", "skillRaceGoroutine", "0xe99300", "0xe9944a", 59, "middle_process_web_search.go:502", "D"),
    ("FUNC-0xe99460", "skillRaceWgDoneDefer", "0xe99460", "0xe994a3", 21, "middle_process_web_search.go:508", "D"),
    ("FUNC-0xe994c0", "intentRagModeration", "0xe994c0", "0xe99c92", 370, "middle_process_web_search.go:530", "D"),
    ("FUNC-0xe99ca0", "skillRagSearch", "0xe99ca0", "0xe9a2a5", 305, "middle_process_web_search.go:585", "D"),
    ("FUNC-0xe9a2c0", "intentClassifyV2", "0xe9a2c0", "0xe9b826", 1060, "middle_process_web_search.go:624", "D"),
    ("FUNC-0xe9b840", "sampleCollectGoroutine", "0xe9b840", "0xe9ba4b", 94, "middle_process_web_search.go:717", "D"),
    ("FUNC-0xe9ba60", "queryRewriteCore", "0xe9ba60", "0xe9d0a5", 1092, "middle_process_web_search.go:756", "D"),
    ("FUNC-0xe9d0c0", "WSRGetter", "0xe9d0c0", "0xe9d122", 26, "middle_process_web_search_and_retrieval.go:21", "D"),
    ("FUNC-0xe9d140", "WSRHandler", "0xe9d140", "0xe9d494", 153, "middle_process_web_search_and_retrieval.go:22", "D"),
    ("FUNC-0xe9d4a0", "doProcessWSR", "0xe9d4a0", "0xe9df85", 533, "middle_process_web_search_and_retrieval.go:40", "D"),
    ("FUNC-0xe9dfa0", "wsrRetrievalGoroutine", "0xe9dfa0", "0xe9e398", 169, "middle_process_web_search_and_retrieval.go:73", "D"),
    ("FUNC-0xe9e3a0", "wsrWebSearchGoroutine", "0xe9e3a0", "0xe9e74a", 158, "middle_process_web_search_and_retrieval.go:58", "D"),
    ("FUNC-0xe9e760", "UpdateLogGetter", "0xe9e760", "0xe9e768", 2, "middle_update_log.go:32", "A"),
    ("FUNC-0xe9e780", "WhitelistGetter", "0xe9e780", "0xe9e7e2", 26, "middle_whitelist.go:17", "A"),
    ("FUNC-0xe9e800", "WhitelistFunc1", "0xe9e800", "0xe9f795", 669, "middle_whitelist.go:18", "A"),
    ("FUNC-0xe9f7a0", "WhitelistForEvaluateGetter", "0xe9f7a0", "0xe9f802", 26, "middle_whitelist.go:91", "A"),
    ("FUNC-0xe9f820", "WhitelistForEvaluateFunc1", "0xe9f820", "0xea02d4", 492, "middle_whitelist.go:92", "A"),
    ("FUNC-0xea02e0", "middlewareNew", "0xea02e0", "0xea0919", 336, "middleware.go:124", "A"),
    ("FUNC-0xea0920", "UpdateLogFunc1", "0xea0920", "0xea0e25", 222, "middle_update_log.go:33", "A"),
    ("FUNC-0xea0e40", "wsrDefer1", "0xea0e40", "0xea0f45", 53, "middle_process_web_search_and_retrieval.go:59", "D"),
    ("FUNC-0xea0f60", "wsrDefer2", "0xea0f60", "0xea1065", 53, "middle_process_web_search_and_retrieval.go:74", "D"),
    ("FUNC-0xea1080", "wsrDefer3", "0xea1080", "0xea1185", 53, "middle_process_web_search.go:718", "D"),
    ("FUNC-0xea11a0", "wsrDefer4", "0xea11a0", "0xea12a5", 53, "middle_process_web_search.go:503", "D"),
    ("FUNC-0xea12c0", "wsrDefer5", "0xea12c0", "0xea13c5", 53, "middle_process_web_search.go:159", "D"),
    ("FUNC-0xea13e0", "wsrDefer6", "0xea13e0", "0xea14e5", 53, "middle_process_web_search.go:177", "D"),
    ("FUNC-0xea1500", "wsrDefer7", "0xea1500", "0xea1605", 53, "middle_process_web_search.go:192", "D"),
    ("FUNC-0xea1620", "browserGoroutineRecoverDefer", "0xea1620", "0xea1725", 53, "middle_process_browser.go:118", "C"),
    ("FUNC-0xea1740", "InitParamFunc1", "0xea1740", "0xea213c", 450, "middle_init_param.go:26", "A"),
    ("FUNC-0xea2140", "DisableLogFunc1", "0xea2140", "0xea2186", 20, "middle_disablelog.go:6", "A"),
]
assert len(FUNCS) == 78
_entries = [int(f[2], 16) for f in FUNCS]
assert _entries == sorted(_entries) and len(set(_entries)) == 78, "FUNCS must be entry-VA ascending"
_grp = {}
for f in FUNCS:
    _grp.setdefault(f[6], []).append(f)
assert {k: len(v) for k, v in sorted(_grp.items())} == {"A": 15, "B": 11, "C": 21, "D": 31}
SHORT = {f[0]: f[1] for f in FUNCS}
WSR_TRIO = ("FUNC-0xe9d4a0", "FUNC-0xe9e3a0", "FUNC-0xe9dfa0")
assert set(WSR_TRIO) <= {f[0] for f in FUNCS}
# compiler-mechanical functions verified at E2 only (no E5 entry delivered)
E2_ONLY = ("FUNC-0xe890e0", "FUNC-0xe892c0", "FUNC-0xea1620")
assert set(E2_ONLY) <= {f[0] for f in FUNCS}
# functions whose secondary E2 entry carries a qualified VERIFIED suffix
# (mechanically re-asserted against the delivered evidence.json at runtime)
QUALIFIERS = {
    "FUNC-0xe87f00": "竞争安全性留 P10",
    "FUNC-0xe89320": "建议性结论",
    "FUNC-0xe89980": "负向事实",
    "FUNC-0xe8a2c0": "行为意图留 P10",
    "FUNC-0xe8e6c0": "建议性结论",
    "FUNC-0xe8f760": "负向事实",
    "FUNC-0xe92200": "建议性结论",
}
CORROBORATION_PREFIXES = ("跨批互证", "P05 互证", "与 B2")
ART_BASE = 1032  # 390 report rows -> ART-P06-1032..1421; script row -> ART-P06-1422
EV_BASE = 200    # 78 functions -> EV-P06-200..277
SCRIPT_REL = "automation/scripts/p06_b12_register.py"
REPORT_FILES = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
                for n in ("analysis.md", "disassembly.asm", "pseudocode_ghidra.c",
                          "metadata.json", "evidence.json")]
assert len(REPORT_FILES) == 390
BACKFILLED = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
              for n in ("metadata.json", "evidence.json")]
assert len(BACKFILLED) == 156
IT = "tracking/csv/issue_tracker.csv"
TOUCHED = [REG, SNAP,
           "tracking/csv/evidence_registry.csv",
           "tracking/csv/function_progress.csv",
           "tracking/csv/module_tasks.csv",
           "tracking/csv/batch_tasks.csv",
           "tracking/csv/project_tasks.csv",
           "tracking/csv/session_history.csv",
           "tracking/csv/validation_results.csv",
           IT,
           "tracking/session/session_checkpoint.json",
           "config/project_manifest.json"] + BACKFILLED
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "f76709be22b1fdb3d9b40b172f3cf45d267ca423"  # pre-B12 tree (post P06-B11)
LOGS = {g: f"ghidra_proj/export_p06_b12_{g.lower()}.log" for g in "ABCD"}
REL32_TOTAL = 1895
GROUP_TOTALS = {"A": 282, "B": 207, "C": 665, "D": 741}  # reviewer census, L1+L2 confirmed

DB_EDGES = "analysis/disassembly/db/call_edges.jsonl.gz"
DB_EDGES_ART = "ART-P04-009"  # frozen DB v1.2 call_edges registry row
EVREG = "tracking/csv/evidence_registry.csv"
FP = "tracking/csv/function_progress.csv"
MT = "tracking/csv/module_tasks.csv"
BT = "tracking/csv/batch_tasks.csv"
PT = "tracking/csv/project_tasks.csv"
SH = "tracking/csv/session_history.csv"
VR = "tracking/csv/validation_results.csv"
CK = "tracking/session/session_checkpoint.json"
MF = "config/project_manifest.json"

ART_TYPES = [("disassembly.asm", "DISASSEMBLY", "ASM", "Ghidra 12.2 listing 导出（E2）"),
             ("pseudocode_ghidra.c", "PSEUDOCODE", "C", "Ghidra 12.2 反编译输出（E2，非源码真相）"),
             ("analysis.md", "FUNCTION_ANALYSIS", "MD", "P06-B12 语义分析报告"),
             ("metadata.json", "FUNCTION_REPORT_METADATA", "JSON", "函数报告元数据（边界/来源/输入钉扎/文件哈希）"),
             ("evidence.json", "FUNCTION_EVIDENCE", "JSON", "函数级证据登记")]


def art_id(fi, i):
    return f"ART-P06-{ART_BASE + fi * 5 + i}"


def ev_id(fi):
    return f"EV-P06-{EV_BASE + fi:03d}"


def sha256(path):
    return hashlib.sha256(open(path, "rb").read()).hexdigest()


def read_csv(p):
    return list(csv.reader(open(p, newline="", encoding="utf-8")))


def assert_cols(rows, n, name):
    bad = [i for i, r in enumerate(rows) if len(r) != n]
    if bad:
        sys.exit(f"FATAL: {name} col mismatch: {bad[:5]}")


def iso_ok(t):
    return t.endswith("Z") and len(t) == 20


# ---------------- resident verification (re-runnable via --verify) ----------

ASM_RE = re.compile(r"^([0-9a-f]{8})  ([0-9a-f]+)  (.+)$")
CALL_RE = re.compile(r"^([0-9a-f]{8})  e8([0-9a-f]{8})\s+call 0x([0-9a-f]+)$")


def _norm(s):
    return int(s, 16)  # accepts 00e5b6f0 / 0xe5b6f0 alike (B12 vs DB formats)


def load_db_direct(reg_byid):
    """L2 input: frozen-DB CALL_DIRECT/DIRECT edges for the batch functions,
    keyed by from-VA. The input file is pinned to its registry row
    (ART-P04-009, DB v1.2) before any read, so the cross-check is reproducible
    against exactly the registered frozen artifact."""
    row = reg_byid.get(DB_EDGES_ART)
    if row is None or row[6] != DB_EDGES:
        sys.exit(f"FATAL: DB pin row {DB_EDGES_ART} missing or path mismatch")
    raw = open(f"{ROOT}/{DB_EDGES}", "rb").read()
    if hashlib.sha256(raw).hexdigest() != row[9]:
        sys.exit(f"FATAL: {DB_EDGES} does not match registered row {DB_EDGES_ART} "
                 "(sha256) — refusing to cross-check against unpinned input")
    want = {f[2] for f in FUNCS}
    db = {}
    n = 0
    for l in gzip.decompress(raw).decode("utf-8").splitlines():
        r = json.loads(l)
        if r["from"] in want and r["kind"] == "CALL_DIRECT" \
                and r["target_resolution"] == "DIRECT":
            n += 1
            db.setdefault(r["from"], []).append((r["at"], r["to"]))
    return db, n


def check_db_callsites(fid, asm_cs, db_rows):
    """L2 (P06-B10-R1 caliber): bidirectional exact-set equality between the
    asm E8 rel32 callsites (callsite -> target) and the frozen DB
    CALL_DIRECT/DIRECT rows of this function. Addresses normalized via int(x,16)
    (asm 8-digit zero-padded vs DB 0x forms). Independent failures: DB
    duplicate rows, asm callsites missing from the DB, DB callsites absent from
    the asm, and per-callsite target mismatch. Candidate (CALL_COMPUTED) and
    unresolved (CALL_INDIRECT) edges are outside L2 by the frozen P05
    three-tier caliber. asm_cs: {cs_int: tgt_int}; db_rows: list of (at, to)."""
    dbcs = {}
    for at, to in db_rows:
        k = _norm(at)
        if k in dbcs:
            sys.exit(f"DB-XCHECK FAIL: {fid}: duplicate DB CALL_DIRECT rows at {at}")
        dbcs[k] = _norm(to)
    miss = sorted(set(asm_cs) - set(dbcs))
    extra = sorted(set(dbcs) - set(asm_cs))
    tmis = sorted(c for c in set(asm_cs) & set(dbcs) if asm_cs[c] != dbcs[c])
    if miss:
        sys.exit(f"DB-XCHECK FAIL: {fid}: {len(miss)} asm E8 callsite(s) missing from "
                 f"DB CALL_DIRECT: {[hex(c) for c in miss[:4]]}")
    if extra:
        sys.exit(f"DB-XCHECK FAIL: {fid}: {len(extra)} DB CALL_DIRECT callsite(s) not "
                 f"in asm E8: {[(hex(c), hex(dbcs[c])) for c in extra[:4]]}")
    if tmis:
        sys.exit(f"DB-XCHECK FAIL: {fid}: {len(tmis)} callsite(s) with asm-vs-DB target "
                 f"mismatch: {[(hex(c), hex(asm_cs[c]), hex(dbcs[c])) for c in tmis[:4]]}")


def load_master_slots():
    """function_master slot sizes (pclntab: entry..next entry incl. padding),
    plus the sorted entry list for the adjacency re-derivation."""
    rows = read_csv(f"{ROOT}/tracking/csv/function_master.csv")
    ei = rows[0].index("entry_address")
    si = rows[0].index("function_size")
    slots = {}
    entries = []
    for r in rows[1:]:
        e = int(r[ei], 16)
        slots[r[0]] = int(r[si])
        entries.append((e, r[0]))
    entries.sort()
    return slots, entries


def verify_func(fid, entry, end, ninstr, src, grp, slot, adjacency_ok, reg_byid):
    d = f"analysis/function_reports/{fid}"
    md = json.load(open(f"{ROOT}/{d}/metadata.json", encoding="utf-8"))
    if md["entry_va"] != entry or md["end_va_exclusive"] != end \
            or md["instruction_count"] != ninstr or md["dwarf_source"] != src:
        sys.exit(f"FATAL: {d}/metadata.json boundary/source precondition failed")
    if md["batch_id"] != BATCH or md["module_id"] != MODULE:
        sys.exit(f"FATAL: {d}/metadata.json batch/module mismatch")
    if md["body_size_bytes"] != int(end, 16) - int(entry, 16):
        sys.exit(f"FATAL: {d}: body != end-entry")
    if adjacency_ok is not None and slot != adjacency_ok:
        sys.exit(f"FATAL: {d}: slot {slot} != entry..next-entry {adjacency_ok} "
                 "(pclntab adjacency re-derivation)")
    if "function_master.function_size" not in md.get("size_caliber_note", ""):
        sys.exit(f"FATAL: {d}/metadata.json size_caliber_note missing slot caliber declaration")
    if md["inputs"]["export_log"] != LOGS[grp]:
        sys.exit(f"FATAL: {d}/metadata.json export_log != group {grp} log")
    ms = []
    for l in open(f"{ROOT}/{d}/disassembly.asm", encoding="utf-8"):
        m = ASM_RE.match(l.rstrip("\n"))
        if m:
            ms.append(m)
    if len(ms) != ninstr:
        sys.exit(f"FATAL: {d}/disassembly.asm instruction count {len(ms)} != {ninstr}")
    last = ms[-1]
    if int(last.group(1), 16) + len(last.group(2)) // 2 != int(end, 16):
        sys.exit(f"FATAL: {d}: asm last-instruction end != metadata end")
    nrel = 0
    asm_cs = {}
    for m in ms:
        c = CALL_RE.match((m.group(1) + "  " + m.group(2) + "  " + m.group(3)).lower())
        if not c:
            continue
        nrel += 1
        rel = int.from_bytes(bytes.fromhex(c.group(2)), "little", signed=True)
        if int(c.group(1), 16) + 5 + rel != int(c.group(3), 16):
            sys.exit(f"FATAL: {d}: rel32 target recompute mismatch @ {c.group(1)}")
        asm_cs[int(c.group(1), 16)] = int(c.group(3), 16)
    for n in ("disassembly.asm", "pseudocode_ghidra.c", "analysis.md"):
        fp_ = f"{ROOT}/{d}/{n}"
        if md["files"][n] != {"size": os.path.getsize(fp_), "sha256": sha256(fp_)}:
            sys.exit(f"FATAL: {d}/metadata.json files[{n}] pin does not match disk")
    if md["artifact_ids"]:
        for n, aid in md["artifact_ids"].items():
            r = reg_byid.get(aid)
            if r is None or r[6] != f"{d}/{n}":
                sys.exit(f"FATAL: {d}: artifact_ids[{n}]={aid} registry path mismatch")
    return nrel, asm_cs


def verify_all(reg_byid):
    """Two verification layers (P06-B10-R1 caliber): L1 = ASM self-consistency
    (byte recompute == displayed target, per function); L2 = per-callsite
    cross-check against the frozen DB CALL_DIRECT/DIRECT rows (ART-P04-009,
    sha-pinned), bidirectional exact-set equality per function, with the
    total == 1895 and the reviewer group totals A282/B207/C665/D741 asserted."""
    slots, entries = load_master_slots()
    nxt = {entries[i][1]: entries[i + 1][0] - entries[i][0]
           for i in range(len(entries) - 1)}
    db, n_db = load_db_direct(reg_byid)
    total = 0
    gtot = {"A": 0, "B": 0, "C": 0, "D": 0}
    for fid, _name, entry, end, ninstr, src, grp in FUNCS:
        nrel, asm_cs = verify_func(fid, entry, end, ninstr, src, grp, slots[fid],
                                   nxt.get(fid), reg_byid)
        total += nrel
        gtot[grp] += nrel
        check_db_callsites(fid, asm_cs, db.get(entry, []))
    if total != REL32_TOTAL:
        sys.exit(f"FATAL: asm direct rel32 CALL total {total} != {REL32_TOTAL}")
    for g, n in GROUP_TOTALS.items():
        if gtot[g] != n:
            sys.exit(f"FATAL: group {g} rel32 total {gtot[g]} != {n}")
    if n_db != REL32_TOTAL:
        sys.exit(f"FATAL: DB CALL_DIRECT/DIRECT rows for the batch {n_db} != "
                 f"{REL32_TOTAL}")
    return slots


# ------------------------------ mechanical extraction -----------------------

def load_e5_claim(fid):
    """Mechanical extraction from the delivered evidence.json (no re-analysis):
    the first E5 entry in document order (corroboration claims — claims
    starting with a CORROBORATION_PREFIXES entry — refused as the selected
    claim); every entry must be confidence A with a VERIFIED-prefixed status;
    returns (claim, top_level, status)."""
    ev = json.load(open(f"{ROOT}/analysis/function_reports/{fid}/evidence.json",
                        encoding="utf-8"))
    for e in ev["entries"]:
        if e["confidence"] != "A" or not e["verification_status"].startswith("VERIFIED"):
            sys.exit(f"FATAL: {fid}: entry {e['level']} confidence/status drifted: "
                     f"{e['confidence']}/{e['verification_status']}")
    e5 = [e for e in ev["entries"] if e["level"] == "E5"]
    if not e5:
        e5 = None
    else:
        sel = e5[0]
        if sel["claim"].startswith(CORROBORATION_PREFIXES):
            sys.exit(f"FATAL: {fid}: first E5 entry is a corroboration claim — "
                     "selection rule violated")
    if e5 is None:
        e5s = [e for e in ev["entries"] if e["level"] in ("E3", "E2", "E1")]
        if not e5s:
            sys.exit(f"FATAL: {fid}: no verifiable evidence entry")
        sel = e5s[0]
    rank = {"E1": 1, "E2": 2, "E3": 3, "E5": 5}
    top = max((rank[e["level"]] for e in ev["entries"]), default=0)
    return sel["claim"], ("E5" if top == 5 else {3: "E3", 2: "E2", 1: "E1"}[top]), \
        sel["verification_status"]


def cited_evs(fid, known):
    t = open(f"{ROOT}/analysis/function_reports/{fid}/analysis.md",
             encoding="utf-8").read()
    out = sorted(set(re.findall(r"EV-P06-\d+", t)))
    bad = [e for e in out if e not in known]
    if bad:
        sys.exit(f"FATAL: {fid}/analysis.md cites unknown evidence ids: {bad}")
    return out


# ------------------------------ record builders -----------------------------

EV_NOTE = {
    "A": ("B12 路由核心+白名单/代理参数族（DisableLog/InitParam/InitProxyParam/Whitelist 双形态/"
          "UpdateLog/middleware.New——New itab 78 槽全解码 slot77=sentinel，P05 链位互证；"
          "InitParam 10 键 Set 矩阵；EV 编号沿用零填充惯例）"),
    "B": ("B12 ModelRedirect/Dispatch 链（getter 闭包工厂+请求闭包同构对照+do 编排核心+"
          "updateParamByModelDispatch/getModelRedirect 重定向解析——B11 checker 契约互证；"
          "EV 编号沿用零填充惯例）"),
    "C": ("B12 Browser/Prompt/Retrieval 三链（wrapper/handler/do/核心四层，wrapper 26 指令同构仅 "
          "func1 地址异；getUrlContent/getRetrievalResult 外部数据面=SSRF/提示注入 P10 候选、"
          "P10 禁真实外呼；EV 编号沿用零填充惯例）"),
    "D": ("B12 WebSearch/意图分类族（updateParamByWebSearch 9 段改写核心+意图新旧版+技能 RAG 竞速+"
          "query 改写+WSR 双 goroutine 组合——WSR 数据竞争 ISSUE-P06-050；EV 编号沿用零填充惯例）"),
}
SHARED_EV_NOTE = ("claim=metadata.role 逐函数语义锚点+族级 E5 口径原文（本批 D 组 31 函数+B 组 11 函数 E5 条目"
                  "族内同文，两段机械拼接）")

FP_HEAD = ("P06-B12：asm+伪代码（78/78 反编译成功；e890e0/e892c0/ea1620 编译器机械函数 E2 口径）"
           "+ELF 解码一致；")

FP_NOTE = {
    "A": FP_HEAD + "路由核心+白名单/代理参数族（New itab 78 槽全解码；InitParam 10 键 Set 矩阵；"
                   "Whitelist GetKeyInfo 双形态）；R02+ 留 P07",
    "B": FP_HEAD + "ModelRedirect/Dispatch 链（getter/闭包/do/updateParam 四层；getModelRedirect "
                   "与 B11 checker 契约互证）；R02+ 留 P07",
    "C": FP_HEAD + "Browser/Prompt/Retrieval 三链（wrapper/handler/do/核心四层同构；外部数据面="
                   "P10 候选）；R02+ 留 P07",
    "D": FP_HEAD + "WebSearch/意图分类（9 段改写核心+意图新旧版+RAG 竞速+WSR 双 goroutine——"
                   "WSR 竞争 ISSUE-P06-050）；R02+ 留 P07",
}


def build_metadata(fid, T, art_ids):
    """Backfill the delivered metadata.json: session/artifact ids, anchor time;
    re-verify the embedded file hashes."""
    p = f"{ROOT}/analysis/function_reports/{fid}/metadata.json"
    md = json.load(open(p, encoding="utf-8"))
    md["session_id"] = SESSION
    md["artifact_ids"] = art_ids
    md["created_at"] = T
    for n in ("disassembly.asm", "pseudocode_ghidra.c", "analysis.md"):
        fp_ = f"{ROOT}/analysis/function_reports/{fid}/{n}"
        md["files"][n] = {"size": os.path.getsize(fp_), "sha256": sha256(fp_)}
    return (json.dumps(md, ensure_ascii=False, indent=2) + "\n").encode("utf-8")


def build_evidence(fid, T, art_ids, refs):
    p = f"{ROOT}/analysis/function_reports/{fid}/evidence.json"
    ev = json.load(open(p, encoding="utf-8"))
    ev["session_id"] = SESSION
    ev["registered_evidence_ids"] = refs
    ev["artifact_ids"] = art_ids
    ev["created_at"] = T
    return (json.dumps(ev, ensure_ascii=False, indent=2) + "\n").encode("utf-8")


def build_art_rows(T):
    rows = []
    for fi, (fid, _n, _e, _d, ninstr, _s, _g) in enumerate(FUNCS):
        d = f"analysis/function_reports/{fid}"
        descs = {t[0]: t[3] for t in ART_TYPES}
        for i, (n, typ, fmt, _d) in enumerate(ART_TYPES):
            rows.append((art_id(fi, i), fid, d + "/" + n, typ, fmt, descs[n]))
    rows.append((art_id(len(FUNCS), 0), "", SCRIPT_REL, "REGISTRATION_SCRIPT", "PYTHON",
                 "P06-B12 登记脚本（MOD-011 收尾批 78 函数四组并行：A 路由核心+Whitelist/Proxy 参数族 15+"
                 "B ModelRedirect/Dispatch 11+C Browser/Prompt/Retrieval 21+D WebSearch/意图分类 31——"
                 "指令 2-3213/body 8-16143B，78/78 反编译成功（75 E5+3 编译器机械 E2），业务分母 269 全覆盖；"
                 "1895 条直呼 rel32 由本脚本常驻验证段两层自证：L1 逐条字节重算==显示目标+L2 与冻结 DB "
                 "CALL_DIRECT/DIRECT 逐调用点双向集合相等==1895、组界 A282/B207/C665/D741 断言（--verify "
                 "可复跑）；外部复审 PASS-WITH-NOTES 全项处置：P2 errno 10153/10154 勘误闭环+P3 四项"
                 "（774→665/New 槽位标注/chansend1 0x40a4e0/e97cc0 密度注记）；ISSUE-P06-050 新建 OPEN"
                 "（WSR 数据竞争 0xe9dc05/0xe9dc08/0xe9dc11/0xe9e716+webSearch 结果静默丢失，不阻塞登记）；"
                 "390 产物 ART-P06-1032..1421+本行 1422（reg==disk 断言）；EV-P06-200..277 首条 E5 机械提取"
                 "（D 31+B 11 族级同文追加 metadata.role 锚点；3 行 E2 口径；7 行次要条目 VERIFIED 限定后缀披露）；"
                 "报告文件由分析会话交付、本脚本仅机械回填 session_id/artifact_ids/registered_evidence_ids/"
                 "created_at（写入前拒绝已回填目标）；登记纪律=六类预检+回滚验证+拒绝负测；生产事务载体："
                 "最终门禁在包络内+包络外零验证器；自带双形状自测/结构自检）"))
    return rows


def append_art_rows(new_ar, T):
    for aid, fid, path, typ, fmt, desc in build_art_rows(T):
        p = f"{ROOT}/{path}"
        new_ar.append([aid, TASK, BATCH, fid, MODULE, typ, path, fmt,
                       str(os.path.getsize(p)), sha256(p),
                       "1", T, SESSION, desc, "VERIFIED",
                       "ART-P06-035;ART-P06-046" if fid == "" else ""])


# ------------------------------ script identity ----------------------------

def _assert_script_matches_registry(reg):
    aid = art_id(len(FUNCS), 0)
    live = {r[0]: r for r in reg[1:]}.get(aid)
    if live is None:
        return  # production pre-run / drill base: not yet registered
    blob = open(os.path.abspath(__file__), "rb").read()
    if live[9] != hashlib.sha256(blob).hexdigest() or live[8] != str(len(blob)):
        sys.exit(f"FATAL: executed script bytes differ from registered row {aid} "
                 "(reg==disk assertion)")


# ------------------------------ overlay + drills ---------------------------

def _pristine_report(rel, blob):
    """Drill input reconstruction: pre-production the delivered bytes are already
    pristine (session_id null) — pass through; post-production reverse the
    mechanical backfill in place (keys keep their original positions), then
    round-trip verified: re-applying the backfill at the live values must
    reproduce the live bytes exactly, else hard-fail. The pristine copy keeps
    the live created_at (per-file delivered timestamps are not recoverable
    post-run; no verification depends on created_at — the backfill overwrites
    it with the anchor anyway)."""
    d = json.loads(blob.decode("utf-8"))
    if d.get("session_id") is None:
        return blob
    rev = json.loads(json.dumps(d))
    rev["session_id"] = None
    rev["artifact_ids"] = {}
    if rel.endswith("evidence.json"):
        rev["registered_evidence_ids"] = []
    fwd = json.loads(json.dumps(rev))
    fwd["session_id"] = d["session_id"]
    fwd["artifact_ids"] = d["artifact_ids"]
    if rel.endswith("evidence.json"):
        fwd["registered_evidence_ids"] = d["registered_evidence_ids"]
    fwd["created_at"] = d["created_at"]
    if (json.dumps(fwd, ensure_ascii=False, indent=2) + "\n").encode("utf-8") != blob:
        sys.exit(f"DRILL FAIL: pristine reconstruction round-trip mismatch: {rel}")
    return (json.dumps(rev, ensure_ascii=False, indent=2) + "\n").encode("utf-8")


def _overlay_test_tree(td):
    """Drill tree = git archive BASE_COMMIT + version-pinned shared scripts +
    THIS script + the 78 pristine report dirs."""
    subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                   stdout=open(os.path.join(td, "base.tar"), "wb"))
    subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
    live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
    for rel, aid in OVERLAY_PINNED:
        row = live[aid]
        blob = open(os.path.join(ROOT, rel), "rb").read()
        if hashlib.sha256(blob).hexdigest() != row[9] or str(len(blob)) != row[8]:
            sys.exit(f"ROLLBACK-TEST FAIL: version pinning: {rel} does not match "
                     f"registry row {aid} (sha256/size)")
        dst = os.path.join(td, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        open(dst, "wb").write(blob)
    blob = open(os.path.abspath(__file__), "rb").read()
    row = live.get(art_id(len(FUNCS), 0))
    if row is not None and (hashlib.sha256(blob).hexdigest() != row[9]
                            or str(len(blob)) != row[8]):
        sys.exit(f"ROLLBACK-TEST FAIL: script overlay does not match its registry row "
                 f"{art_id(len(FUNCS), 0)} (sha256/size) — the executed bytes and the "
                 f"registered bytes must be identical (R16)")
    dst = os.path.join(td, SCRIPT_REL)
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    open(dst, "wb").write(blob)
    for fid, *_rest in FUNCS:
        for n in ("analysis.md", "disassembly.asm", "pseudocode_ghidra.c",
                  "metadata.json", "evidence.json"):
            rel = f"analysis/function_reports/{fid}/{n}"
            dst = os.path.join(td, rel)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            b = open(os.path.join(ROOT, rel), "rb").read()
            if n in ("metadata.json", "evidence.json"):
                b = _pristine_report(rel, b)
            open(dst, "wb").write(b)


def _write_csv(path, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)


def _assert_untouched(td, pre):
    for x in TOUCHED:
        now = open(os.path.join(td, x), "rb").read()
        assert now == pre[x], f"TOUCHED file modified: {x}"


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p06b12refusal-")
    try:
        # scenario a: pre-existing P06-B12 batch_tasks row
        _overlay_test_tree(td)
        btp = os.path.join(td, "tracking/csv/batch_tasks.csv")
        rows = read_csv(btp)
        rows.append([BATCH] + ["seed"] * 15)
        _write_csv(btp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-a FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr, \
            f"REFUSAL-a FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario b: one backfill target already registered (session_id non-null)
        _overlay_test_tree(td)
        sentinel = os.path.join(td, "analysis/function_reports/FUNC-0xe44300/metadata.json")
        md = json.load(open(sentinel, encoding="utf-8"))
        md["session_id"] = SESSION  # simulate a completed backfill
        open(sentinel, "w", encoding="utf-8").write(
            json.dumps(md, ensure_ascii=False, indent=2) + "\n")
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-b FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRE-WRITE REFUSAL" in r.stderr, \
            f"REFUSAL-b FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        print("REFUSAL-TEST PASS: pre-seeded P06-B12 batch row -> ONE-SHOT GUARD refusal; "
              "pre-backfilled metadata target -> PRE-WRITE REFUSAL; both runs left every "
              "TOUCHED file byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p06b12rollback-")
    try:
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        base_counts = {x: len(base[x].splitlines()) for x in
                       (REG, EVREG, FP, MT, BT, PT, SH, VR, IT)}
        # round 1: injected final-gate failure -> byte-level rollback
        r1 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td, "--inject-final-gate"],
                            capture_output=True, text=True, cwd=td)
        assert r1.returncode != 0, "ROLLBACK-TEST FAIL: injected run exited 0"
        _assert_untouched(td, base)
        for x, n in base_counts.items():
            assert len(open(os.path.join(td, x), "rb").read().splitlines()) == n, \
                f"ROLLBACK-TEST FAIL: row count changed: {x}"
        # round 2: clean retry -> success; changeset equality vs production tree
        r2 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td], capture_output=True, text=True, cwd=td)
        assert r2.returncode == 0, f"ROLLBACK-TEST FAIL: retry failed: {r2.stderr[-600:]}"
        for rel in REPORT_FILES + TOUCHED:
            prod = open(os.path.join(ROOT, rel), "rb").read()
            test = open(os.path.join(td, rel), "rb").read()
            if rel == SNAP:
                pj = json.loads(prod)
                tj = json.loads(test)
                pj.pop("root_used", None)
                tj.pop("root_used", None)
                assert pj == tj, f"ROLLBACK-TEST FAIL: snapshot diff: {rel}"
                continue
            if rel == REG:
                ra = list(csv.reader(test.replace(td.encode(), ROOT.encode()).decode().splitlines()))
                rb = list(csv.reader(prod.decode().splitlines()))
                assert len(ra) == len(rb), f"ROLLBACK-TEST FAIL: registry row count: {rel}"
                for i, (xa, xb) in enumerate(zip(ra, rb)):
                    if xa == xb:
                        continue
                    assert xa[0] == "ART-P06-036" and xb[0] == "ART-P06-036", \
                        f"ROLLBACK-TEST FAIL: registry row {i} differs (id={xa[0]})"
                    assert len(xa) == len(xb) == 16
                    for j in range(16):
                        if j in (8, 9):
                            continue
                        assert xa[j] == xb[j], \
                            f"ROLLBACK-TEST FAIL: registry 036 row col{j}: {xa[j]!r} vs {xb[j]!r}"
                continue
            if test != prod:
                test2 = test.replace(td.encode(), ROOT.encode())
                assert test2 == prod, \
                    f"ROLLBACK-TEST FAIL: changeset differs from production: {rel}"
        # round 3: one-shot guard rerun refusal
        r3 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td], capture_output=True, text=True, cwd=td)
        assert r3.returncode != 0, "RERUN-TEST FAIL: rerun exited 0"
        assert "ONE-SHOT GUARD" in r3.stderr, \
            f"RERUN-TEST FAIL: guard message missing ({r3.stderr[-400:]})"
        print("ROLLBACK-TEST PASS: injected final-gate failure rolled back every TOUCHED "
              "file byte-identically and preserved row counts; clean retry succeeded; "
              "changeset byte-equal to the production tree "
              "(root_used/path normalization only); third run refused by the one-shot guard")
    finally:
        shutil.rmtree(td, ignore_errors=True)


# ---------------------------------- main ------------------------------------

def main():
    global ROOT
    args = sys.argv[1:]
    if "--self-test" in args:
        _bad9 = ["ISSUE-X", "T", "t", "d", "P1", "LOW", "s", "r", "a"]
        try:
            assert_cols([["h"] * 17, _bad9], 17, "selftest-negative-9col-issue")
            sys.exit("SELF-TEST FAIL: 9-column issue row accepted")
        except SystemExit as e:
            if "col mismatch" not in str(e):
                raise
        _bad13 = ["S-X", "2026-01-01", "g", "P06", "b", "f", "w", "a", "0", "0", "i", "c", "n"]
        try:
            assert_cols([["h"] * 14, _bad13], 14, "selftest-negative-13col-session")
            sys.exit("SELF-TEST FAIL: 13-column session row accepted")
        except SystemExit as e:
            if "col mismatch" not in str(e):
                raise
        try:
            assert_cols([["h"] * 17, ["ok"] * 17], 17, "selftest-positive-17col")
            assert_cols([["h"] * 14, ["ok"] * 14], 14, "selftest-positive-14col")
            assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-positive-16col")
            assert_cols([["h"] * 15, ["ok"] * 15], 15, "selftest-positive-15col")
            assert_cols([["h"] * 13, ["ok"] * 13], 13, "selftest-positive-13col")
        except SystemExit as e:
            sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
        # DB cross-check layer (P06-B10-R1 caliber): positive control + four negatives
        _ga = {int("e9dc11", 16): int("40b200", 16), int("e9dc16", 16): int("471de0", 16)}
        _gd = [("0xe9dc11", "0x40b200"), ("0xe9dc16", "0x471de0")]
        check_db_callsites("SELFTEST-positive", dict(_ga), list(_gd))
        _neg = [
            ("missing-edge", _gd[:1]),                                    # one DB edge deleted
            ("phantom-edge", _gd + [("0xe9dc77", "0xdead000")]),          # extra DB edge
            ("duplicate-edge", _gd + [("0xe9dc11", "0x40b200")]),         # duplicate row
            ("target-tamper", [("0xe9dc11", "0x40b201"), ("0xe9dc16", "0x471de0")]),
        ]
        for _tag, _db in _neg:
            try:
                check_db_callsites("SELFTEST-" + _tag, dict(_ga), list(_db))
                sys.exit(f"SELF-TEST FAIL: DB-xcheck negative '{_tag}' was accepted")
            except SystemExit as e:
                if "DB-XCHECK FAIL" not in str(e):
                    raise
        print("SELF-TEST PASS: production assert_cols rejects 9-col issue and 13-col "
              "session rows and accepts well-formed rows; DB cross-check layer: positive "
              "control accepted and four negatives (missing-edge / phantom-edge / "
              "duplicate-edge / target-tamper) all refused with DB-XCHECK FAIL")
        return
    if "--test-no-post-envelope-exit" in args:
        src = open(os.path.abspath(__file__), encoding="utf-8").read()
        tail = src.rsplit("# POST-ENVELOPE", 1)[1]
        if "subprocess.run" in tail:
            sys.exit("NO-POST-ENVELOPE-EXIT FAIL: a validator invocation exists after the transaction envelope")
        print("NO-POST-ENVELOPE-EXIT PASS: no validator invocation exists after the transaction envelope")
        return

    if "--root" in args:
        ROOT = args[args.index("--root") + 1]
        args = [a for i, a in enumerate(args)
                if a != "--root" and (i == 0 or args[i - 1] != "--root")]
    ar0 = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar0, 16, "artifact_registry(pre)")
    reg_byid = {r[0]: r for r in ar0[1:]}

    if "--verify" in args:
        verify_all(reg_byid)
        print(f"VERIFY PASS: 78/78 functions two-layer verified (L1 ASM self-consistency: "
              f"last-instruction exclusive end == metadata end; body == end-entry; slot "
              f"caliber re-derived (entry+slot==next-entry) and declared; pins consistent; "
              f"1895/1895 rel32 targets recompute from raw bytes; L2 DB cross-check: "
              f"1895/1895 callsite/target pairs bidirectionally equal to the frozen DB "
              f"CALL_DIRECT/DIRECT rows of {DB_EDGES_ART}; group totals "
              f"A={GROUP_TOTALS['A']}/B={GROUP_TOTALS['B']}/C={GROUP_TOTALS['C']}/"
              f"D={GROUP_TOTALS['D']}) against {ROOT}")
        return

    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit("usage: p06_b12_register.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert iso_ok(T), T

    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    if "--test-rollback" in args:
        run_test_rollback(T)
        return
    inject_gate = "--inject-final-gate" in args

    # ---- ONE-SHOT pre-flight: SIX record classes + markers, BEFORE any write ----
    _hits = []
    _bt0 = read_csv(f"{ROOT}/{BT}")
    assert_cols(_bt0, 16, "batch_tasks(pre)")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        _hits.append(f"batch_tasks: {BATCH}")
    if any(r and r[0] == art_id(len(FUNCS), 0) for r in ar0[1:]):
        _hits.append(f"artifact_registry: {art_id(len(FUNCS), 0)}")
    _pt0 = read_csv(f"{ROOT}/{PT}")
    assert_cols(_pt0, 15, "project_tasks(pre)")
    if any(r and r[0] == TASK for r in _pt0[1:]):
        _hits.append(f"project_tasks: {TASK}")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        _hits.append(f"session_history: {SESSION}")
    _it0 = read_csv(f"{ROOT}/{IT}")
    assert_cols(_it0, 17, "issue_tracker(pre)")
    if any(r and r[0] == "ISSUE-P06-050" for r in _it0[1:]):
        _hits.append("issue_tracker: ISSUE-P06-050")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if _ck0.get("last_completed_task_id") == TASK:
        _hits.append("checkpoint: last_completed_task_id already P06-B12")
    if f"（{SESSION}" in _ck0.get("notes", "") or f"({SESSION}" in _mf0.get("notes", ""):
        _hits.append("checkpoint/manifest: P06-B12 paragraph already present")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: this run continues exactly from the P06-B11 state ----
    if _ck0.get("last_completed_task_id") != "P06-B11" \
            or _ck0.get("current_batch_id") != "P06-B11":
        sys.exit(f"PRECONDITION REFUSAL: checkpoint not at the P06-B11 state "
                 f"(last_completed_task_id={_ck0.get('last_completed_task_id')}, "
                 f"current_batch_id={_ck0.get('current_batch_id')})")
    if _ck0.get("pending_task_ids") != [] or _ck0.get("open_issue_ids") != []:
        sys.exit(f"PRECONDITION REFUSAL: pending/open not empty "
                 f"(pending={_ck0.get('pending_task_ids')}, open={_ck0.get('open_issue_ids')})")
    _r036 = reg_byid.get("ART-P06-036")
    _r002 = reg_byid.get("ART-P02-002")
    if _r036 is None or _r036[10] != "40" or _r002 is None or _r002[10] != "15":
        sys.exit(f"PRECONDITION REFUSAL: registry base versions drifted "
                 f"(036={_r036 and _r036[10]}, 002={_r002 and _r002[10]})")
    _assert_script_matches_registry(ar0)

    # ---- pre-write refusal (B9/B10/B11 shape: backfill targets must be pristine) ----
    _backfilled = [p for p in BACKFILLED
                   if json.load(open(f"{ROOT}/{p}", encoding="utf-8")).get("session_id") is not None]
    if _backfilled:
        sys.exit("PRE-WRITE REFUSAL: backfill target(s) already registered (session_id "
                 "non-null — fully or partially executed run): " + "; ".join(_backfilled))
    _missing = [p for p in REPORT_FILES if not os.path.exists(f"{ROOT}/{p}")]
    if _missing:
        sys.exit("PRE-WRITE REFUSAL: expected delivered report file(s) missing: "
                 + "; ".join(_missing))

    # ================= Phase 1: read-only build =================
    verify_all(reg_byid)

    ar_ids = set(reg_byid)
    _want = {art_id(fi, i) for fi in range(len(FUNCS) + 1) for i in range(5)
             if not (fi == len(FUNCS) and i > 0)}
    _clash = sorted(_want & ar_ids)
    assert not _clash, f"ART id clash: {_clash[:5]}"
    final_rows = len(ar0) - 1 + 391  # 390 report artifacts + script row
    assert final_rows == 1500, final_rows

    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(pre)")
    ev_ids = {r[0] for r in ev[1:]}
    _ev_clash = sorted({ev_id(i) for i in range(len(FUNCS))} & ev_ids)
    assert not _ev_clash, f"EV id clash: {_ev_clash}"
    new_ev = [row[:] for row in ev]

    fp = read_csv(f"{ROOT}/{FP}")
    assert_cols(fp, 15, "function_progress(pre)")
    new_fp = [row[:] for row in fp]

    mt = read_csv(f"{ROOT}/{MT}")
    assert_cols(mt, 14, "module_tasks(pre)")
    new_mt = [row[:] for row in mt]

    new_bt = [row[:] for row in _bt0]
    new_pt = [row[:] for row in _pt0]
    new_sh = [row[:] for row in _sh0]
    new_it = [row[:] for row in _it0]

    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results(pre)")
    new_vr = [row[:] for row in vr]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == "VAL-P06-002"]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024）

    new_c = json.loads(json.dumps(_ck0))
    new_m = json.loads(json.dumps(_mf0))

    # ---- mechanical extraction over the batch (stratification guard) ----
    RAW = {}
    LVL = {}
    ST = {}
    for f in FUNCS:
        c, lv, st = load_e5_claim(f[0])
        RAW[f[0]] = c
        LVL[f[0]] = lv
        ST[f[0]] = st
    _lvl_cnt = Counter(LVL.values())
    assert _lvl_cnt == Counter({"E5": 75, "E2": 3}), _lvl_cnt
    assert {f[0] for f in FUNCS if LVL[f[0]] == "E2"} == set(E2_ONLY)
    for fid, q in QUALIFIERS.items():
        evj = json.load(open(f"{ROOT}/analysis/function_reports/{fid}/evidence.json",
                             encoding="utf-8"))
        assert any(e["verification_status"] == f"VERIFIED（{q}）" for e in evj["entries"]), \
            f"{fid}: qualifier disclosure drifted"
    _cnt = Counter(RAW.values())
    _shared = {c for c, n in _cnt.items() if n > 1}
    # exactly two family-level shared statements: the 31-function D-group claim
    # and the 11-function B-group claim
    _by_grp = {}
    for c in _shared:
        _fs = [f for f in FUNCS if RAW[f[0]] == c]
        _by_grp[c] = (next(iter({f[6] for f in _fs})), len(_fs))
    assert len(_shared) == 2 and sorted((g, n) for g, n in _by_grp.values()) \
        == [("B", 11), ("D", 31)], \
        f"expected exactly the D-group 31 and B-group 11 family-level E5 statements, got {_by_grp}"
    _shared_grp = {f[6] for f in FUNCS if RAW[f[0]] in _shared}
    assert _shared_grp == {"B", "D"}, _shared_grp
    ROLES = {}
    for f in FUNCS:
        ROLES[f[0]] = json.load(open(
            f"{ROOT}/analysis/function_reports/{f[0]}/metadata.json",
            encoding="utf-8"))["role"]
    EX = {fid: (ROLES[fid] + "；" + RAW[fid] if RAW[fid] in _shared else RAW[fid])
          for fid in RAW}
    _cited = {f[0]: cited_evs(f[0], ev_ids) for f in FUNCS}

    # ---- report backfill blobs (built read-only; writes in Phase 2) ----
    blobs = {}
    for fi, (fid, *_rest) in enumerate(FUNCS):
        d = f"analysis/function_reports/{fid}"
        art_ids = {n: art_id(fi, i) for i, n in
                   enumerate(("disassembly.asm", "pseudocode_ghidra.c",
                              "analysis.md", "metadata.json", "evidence.json"))}
        refs = sorted(set([ev_id(fi)] + _cited[fid]))
        blobs[f"{d}/metadata.json"] = build_metadata(fid, T, art_ids)
        blobs[f"{d}/evidence.json"] = build_evidence(fid, T, art_ids, refs)

    # ---- evidence registry rows (this batch; zero-padded) ----
    for fi, (fid, _name, _entry, _end, _ninstr, _src, grp) in enumerate(FUNCS):
        note = EV_NOTE[grp]
        if fid in E2_ONLY:
            note = ("E2 口径（编译器机械 go trampoline/open-coded defer，语义以 asm 钉扎为准，"
                    "E5 未主张）；EV 编号沿用零填充惯例")
        if fid in QUALIFIERS:
            note += f"；次要 E2 条目 VERIFIED（{QUALIFIERS[fid]}）"
        if RAW[fid] in _shared:
            note += "；" + SHARED_EV_NOTE
        new_ev.append([ev_id(fi), fid, MODULE,
                       "DATA_FLOW",
                       LVL[fid], "original/app",
                       f"analysis/function_reports/{fid}/ (asm 逐坐标+analysis.md)",
                       ";".join(art_id(fi, i) for i in range(5)),
                       EX[fid], "A", ST[fid], T, note])
    assert_cols(new_ev, 13, "evidence_registry(new)")

    # ---- function_progress rows ----
    fpid = {r[0]: i for i, r in enumerate(new_fp)}
    for fi, (fid, *_rest, grp) in enumerate(FUNCS):
        i = fpid[fid]
        r = new_fp[i]
        assert r[1] == "F01_DISCOVERED" and r[2] == "R00_NOT_STARTED", (fid, r[1], r[2])
        r[1] = "F06_SEMANTIC_ANALYZED"
        r[2] = "R01_SOURCE_IDENTIFIED"
        r[9] = "ANALYSIS_VERIFIED"
        r[10] = SESSION
        r[11] = T
        r[13] = ";".join(art_id(fi, k) for k in range(5))
        r[14] = FP_NOTE[grp]
    assert_cols(new_fp, 15, "function_progress(new)")

    # ---- module_tasks MOD-011 ----
    mti = [i for i, r in enumerate(new_mt) if r and r[0] == MODULE]
    assert len(mti) == 1
    i = mti[0]
    assert new_mt[i][5] == "191", new_mt[i][5]
    new_mt[i][5] = "269"
    new_mt[i][13] = ("P06-B12/S-20261127-007：269/269 函数 F06_SEMANTIC_ANALYZED（B12 收尾批 78 函数"
                     "完成：A 路由核心+Whitelist/Proxy 参数族 15+B ModelRedirect/Dispatch 11+C "
                     "Browser/Prompt/Retrieval 21+D WebSearch/意图分类 31 四组并行；既往=B2 前缀族 8+"
                     "五复杂核心 5+已识别依赖 5+依赖闭合与限流核心 5+图片闭包族 10+7+18+18+B10 "
                     "ParamValidate 前缀族 71+B11 checker 核心层 44，其中 B2 已分析 4 函数计入既往）；"
                     "11 个 GENERATED type:.eq 等式包装函数为 P03 分类范围外、不入业务分母如实记录；"
                     "业务分母 269 全覆盖；P07 重建未开始故 IN_PROGRESS，待外部复审通过后由用户宣告"
                     "模块完成")
    assert_cols(new_mt, 14, "module_tasks(new)")

    # ---- batch_tasks P06-B12 ----
    new_bt.append([BATCH, MODULE,
                   "MOD-011 收尾批（A 路由核心+Whitelist/Proxy 参数族+B ModelRedirect/Dispatch+"
                   "C Browser/Prompt/Retrieval+D WebSearch/意图分类）",
                   "adaptive_closing_batch_four_groups",
                   ";".join(f[0] for f in FUNCS), 78,
                   "SMALL-LARGE(指令 2-3213；78/78 反编译成功)",
                   "P06-B11", "1", "1", "COMPLETED", SESSION,
                   "ghidra_proj/export_p06_b12_a.log;ghidra_proj/export_p06_b12_b.log;ghidra_proj/export_p06_b12_c.log;ghidra_proj/export_p06_b12_d.log;analysis/disassembly/db v1.2(ART-P04-009 call_edges 钉扎);analysis/metadata/gin_core_interface_methods.json(ART-P06-094);tracking/csv/function_master.csv(ART-P02-001);B2..B11 批次报告;ghidra_proj/tpg_app.gpr",
                   f"analysis/function_reports/FUNC-0xe44300..FUNC-0xea2140(ART-P06-{ART_BASE}..ART-P06-{ART_BASE + 389});ghidra_proj/export_p06_b12_a.log;ghidra_proj/export_p06_b12_b.log;ghidra_proj/export_p06_b12_c.log;ghidra_proj/export_p06_b12_d.log;tracking/csv/function_progress.csv",
                   "78/78 asm+伪代码+DB 三方一致（75 E5+3 编译器机械 E2：e890e0/e892c0/ea1620）；"
                   "1895 条直呼 rel32 全量自证==DB 边（A282/B207/C665/D741；登记脚本常驻验证段 L1 逐条"
                   "字节重算+L2 与冻结 DB CALL_DIRECT/DIRECT 逐调用点双向集合相等，--verify 可复跑）；"
                   "外部复审 PASS-WITH-NOTES 全项处置：P2 勘误闭环（errno 0x27a9/0x27aa 误标 "
                   "10121/10122→实为 10153/10154，3 行整改抽验含 e876e0 跨目录矩阵扩散清除）+P3 四项"
                   "（C 组 774→665 汇总笔误闭环/New itab 槽位标注批内失真整改/chansend1 0x40a4e0 地址"
                   "标签修正/e97cc0 坐标密度注记落任务行）；78 全量程序化核验；双轨状态 F06+R01 落表",
                   "①三链/五核心契约：Browser/Prompt/Retrieval 三链 wrapper(26 指令)/handler/do/核心 "
                   "四层同构（仅 func1 地址异）；五核心=updateParamByBrowser(859)/updateParamByPrompt"
                   "(3213 全模块最大)/updateParamByRetrieval(1962)/updateParamByWebSearch(1899)/"
                   "queryRewriteCore(1092)；②New itab 78 槽全解码（0x1b13de8，slot77=sentinel；A 组 "
                   "getter 槽位 0/27/28/29/30/31/74/75/76 与 P05 链位互证）；③分段语义：Prompt 11 段"
                   "(S1..S11)/Retrieval 12 段(S1..S12)/WebSearch 9 段(S1..S9，S0 序言不计)；④P2 勘误："
                   "errno 10153/10154（3 行，含 e876e0 扩散清除）；⑤WSR 数据竞争 ISSUE-P06-050（OPEN）："
                   "0xe9dc05 TEST/0xe9dc08 JNZ 跳过 0xe9dc11 chanrecv + func1 0xe9e716 chansend1——"
                   "func1 未完成时主流程读零值→webSearch 结果静默丢失（置信 A 结构/B 频率），P10 双 "
                   "goroutine 时序矩阵；⑥P10 候选汇总：getUrlContent/getRetrievalResult 网络面"
                   "（SSRF/提示注入，禁真实外呼）、io.ReadAll err 丢弃（e92e00）、10113 生产点缺失"
                   "（e89980 特判无生产点）、B11 既往 Proxy 空放行/StyleTransfer GetKeyInfo-err 不阻断"
                   "（limit 负数下溢候选经 B11 勘误撤销）；⑦e97cc0 坐标密度低=P3-④ 注记级（落任务行不改"
                   "文件）；⑧B11 既往特例复述（MOD-011 收官归档）：e81480 Instructions 文案误用 name 串、"
                   "SimpleDraw tag「文本」vs 运行时 \"text\"；⑨EV 口径：75 函数 E5+3 编译器机械 E2；"
                   "7 函数次要 E2 条目 VERIFIED 限定后缀（留 P10/建议性/负向事实）如实保留；D 31+B 11 族级 "
                   "E5 同文行 claim=metadata.role 前缀拼接；CALL 权威总数勘误：A282+B207+C665+D741="
                   "1895（任务口径「1965」系组值自身加总笔误，L1+L2 双源证实）"])
    assert_cols(new_bt, 16, "batch_tasks(new)")

    # ---- project_tasks P06-B12 ----
    new_pt.append([TASK, "P06",
                   "P06-B12 MOD-011 收尾批语义分析（A 路由核心+Whitelist/Proxy 参数族 15+B "
                   "ModelRedirect/Dispatch 11+C Browser/Prompt/Retrieval 21+D WebSearch/意图分类 31，"
                   "78 函数）",
                   "P06-B11 复审通过后按 checkpoint 计划启动：MOD-011 余量 78 函数四组并行分析；78/78 "
                   "反编译成功（75 E5+3 编译器机械 E2）；外部复审 PASS-WITH-NOTES 全项处置",
                   "P06-B11", "", "COMPLETED", "AI", BATCH,
                   "ghidra_proj/export_p06_b12_a.log;ghidra_proj/export_p06_b12_b.log;ghidra_proj/export_p06_b12_c.log;ghidra_proj/export_p06_b12_d.log;analysis/disassembly/db v1.2(ART-P04-009 call_edges 钉扎);analysis/metadata/gin_core_interface_methods.json(ART-P06-094);B2..B11 批次报告",
                   f"{SCRIPT_REL};automation/validators/p06_registry_validation.json;analysis/function_reports/FUNC-0xe44300..FUNC-0xea2140;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "78/78 反编译成功；1895 条直呼 rel32 全量自证==DB 边（A282/B207/C665/D741；L1 字节重算+"
                   "L2 与冻结 DB CALL_DIRECT/DIRECT 逐调用点双向集合相等，--verify 可复跑）；外部复审 "
                   "PASS-WITH-NOTES 全项处置：P2 errno 10153/10154 勘误闭环（3 行整改抽验含 e876e0 扩散"
                   "清除）+P3 四项处置（774→665/New 槽位/chansend1 标签/e97cc0 密度注记）；ISSUE-P06-050 "
                   "新建 OPEN（WSR 数据竞争，不阻塞登记）；78 全量程序化核验；双轨状态 F06+R01 落表",
                   T, T,
                   "①三链/五核心契约摘要+New itab 78 槽全解码+Prompt 11/Retrieval 12/WebSearch 9 段"
                   "（S0 序言不计）；②P2 勘误闭环：errno 0x27a9/0x27aa 误标 10121/10122→实为 10153/10154"
                   "（3 行，含 e876e0 跨目录矩阵扩散清除）；③P3 四项：C 组 774→665 闭环/New itab 槽位标注"
                   "整改/chansend1 0x40a4e0 标签修正/e97cc0 坐标密度低注记级（本行+批次行落档，不改文件）；"
                   "④ISSUE-P06-050：WSR 数据竞争（0xe9dc05/0xe9dc08/0xe9dc11/0xe9e716 坐标链+func1 未"
                   "完成读零值→webSearch 结果静默丢失；置信 A 结构/B 频率；P10 双 goroutine 时序矩阵；"
                   "原程序行为发现，不阻塞本批登记）；⑤P10 候选清单：getUrlContent/getRetrievalResult "
                   "网络面（SSRF/提示注入）、io.ReadAll err 丢弃（e92e00）、10113 生产点缺失（e89980）、"
                   "B11 既往 Proxy 空放行/StyleTransfer GetKeyInfo-err（limit 负数下溢已撤销）；⑥B11 "
                   "既往特例复述：e81480 文案错位/SimpleDraw tag 差异；⑦EV 口径：75 E5+3 E2（编译器机械）"
                   "+7 行限定后缀披露+D 31+B 11 role 拼接；ART-P06-1032..1421 新登记+1422 登记脚本；"
                   "EV-P06-200..277（78 函数逐函数一条，登记前空闲号断言）；function_progress 78 行 F06+"
                   "R01；ART-P02-002 v16 重登记；module_tasks 269/269 收官；关联字段回填 156 文件（78×"
                   "metadata.json/evidence.json：session_id/artifact_ids/registered_evidence_ids/"
                   "created_at）"])
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- issue_tracker ISSUE-P06-050 (OPEN) ----
    wsr_art = ";".join(art_id(next(i for i, f in enumerate(FUNCS) if f[0] == fid), 2)
                       for fid in WSR_TRIO)
    new_it.append(["ISSUE-P06-050", "BEHAVIORAL_DEFECT/DATA_RACE",
                   "WSR 组合路由 webSearch 结果条件性丢失的数据竞争（retrieval 空路径不等待 chSearch "
                   "即读 goroutine 槽）",
                   "原程序行为发现（非分析缺陷，不阻塞本批登记）。asm 坐标链（E2，复审全量核验）："
                   "FUNC-0xe9d4a0 主流程 0xe9dc05 TEST RAX,RAX→0xe9dc08 JNZ 0xe9dc16 跳过 0xe9dc11 "
                   "CALL chanrecv(chSearch)——retrieval 空（case chRetrieveHit 不命中）路径不与 "
                   "webSearch goroutine 同步即读 *errWebSearch/*errCodeWebSearch/replyWebSearch 三槽"
                   "（0xe9dc16-0xe9dc3c）；FUNC-0xe9e3a0 func1 经 0xe9e716 CALL chansend1(0x40a4e0) "
                   "发送完成信号（两调用点均为发送，非 makechan——P3-③ 已修正我方假设）。func1 未完成时"
                   "主流程读到零值→webSearch 改写结果静默丢失（功能性缺陷补充）。Go 内存模型下未同步跨 "
                   "goroutine 读写，实际影响受时序影响（retrieval 空时 webSearch 大概率未完成）。"
                   "复审裁定：真实+条件可达，置信 A（结构）/B（频率）。P10 隔离验证计划：双 goroutine "
                   "时序矩阵（retrieval 空/非空 × webSearch 先/后完成），合成数据+模拟服务，禁真实外呼、"
                   "不连生产",
                   ";".join(WSR_TRIO), MODULE, "P2_HIGH", "MEDIUM", "OPEN",
                   SESSION, "",
                   "P10 隔离动态验证：双 goroutine 时序矩阵复现竞态窗口（结构坐标已钉扎），验证修复方向"
                   "（case chRetrieve 命中路径补 chanrecv(chSearch) 或等价同步）；P07 重建时按同步语义"
                   "恢复源码并在 analysis 留 ISSUE 引用",
                   "", wsr_art, T, T, ""])
    assert_cols(new_it, 17, "issue_tracker(new)")

    # ---- session_history S-20261127-007 ----
    new_sh.append([SESSION, "2026-11-28",
                   "P06-B12 MOD-011 收尾批语义分析（A 路由核心+Whitelist/Proxy 参数族+B "
                   "ModelRedirect/Dispatch+C Browser/Prompt/Retrieval+D WebSearch/意图分类，78 函数；"
                   "业务分母 269 全覆盖）",
                   "P06", BATCH, ";".join(f[0] for f in FUNCS),
                   "P06-B11 复审通过后启动 MOD-011 收官批：78 函数四组并行（A 15/B 11/C 21/D 31）。78/78 "
                   "反编译成功（75 E5+3 编译器机械 E2：e890e0/e892c0/ea1620）；1895 条直呼 rel32 两层"
                   "自证==DB 边（L1 逐条字节重算+L2 与冻结 DB CALL_DIRECT/DIRECT 逐调用点双向集合相等，"
                   "组界 A282/B207/C665/D741 断言，--verify 可复跑）；三链四层同构（wrapper 26 指令仅 "
                   "func1 地址异）+五核心契约（updateParamByBrowser 859/Prompt 3213 全模块最大/Retrieval "
                   "1962/WebSearch 1899/queryRewrite 1092）；New itab 78 槽全解码（slot77=sentinel，"
                   "A 组 getter 槽位与 P05 链位互证）；分段语义 Prompt 11/Retrieval 12/WebSearch 9 段"
                   "（S0 序言不计）；外部复审 PASS-WITH-NOTES 全项处置：P2 errno 勘误闭环（10153/10154，"
                   "3 行含 e876e0 扩散清除）+P3 四项（774→665 闭环/New 槽位标注整改/chansend1 0x40a4e0 "
                   "标签修正/e97cc0 密度注记落任务行）；ISSUE-P06-050 新建 OPEN（WSR 数据竞争："
                   "0xe9dc05/0xe9dc08/0xe9dc11/0xe9e716 坐标链+func1 未完成读零值→webSearch 结果静默"
                   "丢失；置信 A 结构/B 频率；P10 双 goroutine 时序矩阵；不阻塞登记）；P10 候选清单随 "
                   "checkpoint notes 维护。落登记：ART-P06-1032..1421+1422 脚本；EV-P06-200..277；"
                   "function_progress 78 行 F06+R01；module_tasks 269/269 收官（11 个 GENERATED "
                   "type:.eq 包装不入业务分母如实记录）；036 v41 快照；关联字段回填 156 文件。演练："
                   "--test-refusal 双场景+--test-rollback 两轮+一次性守卫重跑拒绝",
                   f"{SCRIPT_REL};ghidra_proj/export_p06_b12_a.log;ghidra_proj/export_p06_b12_b.log;ghidra_proj/export_p06_b12_c.log;ghidra_proj/export_p06_b12_d.log;analysis/function_reports/FUNC-0xe44300..FUNC-0xea2140;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "78", "1",
                   "新增 ISSUE-P06-050（WSR 数据竞争 BEHAVIORAL_DEFECT/DATA_RACE，OPEN，P2_HIGH/"
                   "MEDIUM，P10 候选）；ISSUE-P06-001..049 全部 CLOSED",
                   f"{ROOT}/tracking/session/session_checkpoint.json",
                   "P06-B12 待外部复审（通过后 MOD-011 269/269 收官宣告；随后按 module_tasks 优先级进入"
                   "下一模块：MOD-033 chat_service（94 函数）或 MOD-012 code；P10 候选清单随 notes 维护）",
                   "复现命令：python3 automation/scripts/p06_b12_register.py --self-test、--verify "
                   "与 --test-no-post-envelope-exit（应 PASS）；--test-refusal 与 --test-rollback"
                   "（主检出，依赖 git 历史 " + BASE_COMMIT[:7] + "，应 PASS）；git archive HEAD 干净"
                   "副本运行验证器应 PASS；Ghidra 导出命令与日志见 ghidra_proj/"
                   "export_p06_b12_{a,b,c,d}.log；本提交以 GIT_*_DATE 定点使记录时间==提交时间；"
                   "CALL 权威总数勘误：A282+B207+C665+D741=1895（任务口径「1965」系加总笔误，L1+L2 双源"
                   "证实）；SHA 见 git log"])
    assert_cols(new_sh, 14, "session_history(new)")

    # ---- checkpoint / manifest ----
    new_c["status"] = "P06_IN_PROGRESS"
    new_c["current_phase"] = "P06_IN_PROGRESS"
    new_c["last_session_id"] = SESSION
    new_c["last_completed_task_id"] = TASK
    new_c["current_batch_id"] = BATCH
    new_c["current_module_id"] = MODULE
    new_c["pending_task_ids"] = []
    new_c["open_issue_ids"] = ["ISSUE-P06-050"]
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = ("P06-B12 待外部复审（通过后 MOD-011 269/269 收官宣告；随后按 "
                                  "module_tasks 优先级进入下一模块：MOD-033 chat_service（94 函数）或 "
                                  "MOD-012 code；P10 候选清单随 notes 维护）")
    new_c["notes"] = (_ck0.get("notes", "") +
     f" P06-B12（{SESSION}，2026-11-28）：MOD-011 收尾批 78 函数完成（A 路由核心+Whitelist/Proxy 参数族 "
     f"15/B ModelRedirect+Dispatch 11/C Browser+Prompt+Retrieval 21/D WebSearch+意图分类 31 四组并行）"
     f"——78/78 反编译成功（75 E5+3 编译器机械 E2：e890e0/e892c0/ea1620）；1895 条直呼 rel32 两层自证==DB 边"
     f"（L1 字节重算+L2 逐调用点双向集合相等，A282/B207/C665/D741）；外部复审 PASS-WITH-NOTES 全项处置：P2 "
     f"errno 10153/10154 勘误闭环（3 行含 e876e0 扩散清除）、P3 四项（774→665 闭环/New 槽位标注整改/"
     f"chansend1 0x40a4e0 标签修正/e97cc0 密度注记落任务行）；三链四层同构+五核心契约、New itab 78 槽全解码、"
     f"Prompt 11/Retrieval 12/WebSearch 9 段分段；ISSUE-P06-050 新建 OPEN（WSR 数据竞争：0xe9dc05/0xe9dc08/"
     f"0xe9dc11/0xe9e716 坐标链+func1 未完成读零值→webSearch 结果静默丢失，置信 A 结构/B 频率，P10 双 "
     f"goroutine 时序矩阵）；P10 候选清单（随 notes 维护）：getUrlContent/getRetrievalResult 网络面（SSRF/"
     f"提示注入，禁真实外呼）、io.ReadAll err 丢弃（e92e00）、10113 生产点缺失（e89980）、B11 既往 Proxy 空"
     f"放行/StyleTransfer GetKeyInfo-err 不阻断（limit 负数下溢已撤销）；ART-P06-1032..1422/EV-P06-200..277；"
     f"关联字段回填 156 文件；MOD-011 269/269 收官待外部复审宣告（11 个 GENERATED type:.eq 等式包装不入业务"
     f"分母如实记录）；CALL 权威总数勘误 A282+B207+C665+D741=1895（「1965」系加总笔误）。036 v41 快照同步。"
     f"B12 待外部复审。")

    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B12 ({SESSION}, 2026-11-28): MOD-011 closing batch - 78 functions in four groups (A 15 "
     f"route core + Whitelist/Proxy param family, B 11 ModelRedirect/Dispatch, C 21 "
     f"Browser/Prompt/Retrieval, D 31 WebSearch/intent classification). 78/78 decompiled OK (E5 for "
     f"75; 3 compiler-mechanical trampoline/defer at E2 only). All 1895 direct rel32 calls two-layer "
     f"verified: L1 byte-recompute == displayed target and L2 per-callsite bidirectional exact-set "
     f"equality against the frozen DB CALL_DIRECT/DIRECT rows (call_edges ART-P04-009, sha-pinned "
     f"before read; group totals A282/B207/C665/D741 asserted; authoritative total 1895 — the "
     f"circulated 1965 was an arithmetic slip over its own correct components; --verify re-runnable). "
     f"External review PASS-WITH-NOTES, all items dispositioned: P2 errno 0x27a9/0x27aa mislabeled "
     f"10121/10122 -> actually 10153/10154 (3 lines, remediated + spot-checked incl. e876e0 "
     f"cross-directory sweep); P3 four items (C-group 774->665 census typo closed; New itab slot "
     f"annotations remediated; chansend1 0x40a4e0 label corrected — both call sites are sends; "
     f"e97cc0 coordinate density low recorded as note-level in task rows). Three process chains "
     f"wrapper/handler/do/core four-layer isomorphism; five core contracts (updateParamByBrowser 859 "
     f"/ updateParamByPrompt 3213 largest in module / updateParamByRetrieval 1962 / "
     f"updateParamByWebSearch 1899 / queryRewrite 1092); New itab 78 slots fully decoded "
     f"(slot77=sentinel); segment semantics Prompt 11 / Retrieval 12 / WebSearch 9 (S0 prologue "
     f"excluded). New ISSUE-P06-050 (OPEN, does not block registration): WSR data race — retrieval-"
     f"empty path reads webSearch goroutine slots without waiting chSearch (0xe9dc05/0xe9dc08/"
     f"0xe9dc11/0xe9e716); webSearch result silently lost when func1 unfinished (confidence A "
     f"structure / B frequency); P10 plan dual-goroutine timing matrix. P10 candidate list "
     f"(checkpoint notes): getUrlContent/getRetrievalResult network surface (SSRF/prompt-injection, "
     f"no real outbound), io.ReadAll err discard (e92e00), 10113 production site missing (e89980), "
     f"B11 carry-overs Proxy empty passthrough + StyleTransfer GetKeyInfo-err (limit negative-"
     f"overflow candidate withdrawn after B11 remediation), e97cc0 density note. "
     f"ART-P06-1032..1421 + 1422 carrier; EV-P06-200..277 (75 E5 / 3 E2-only, qualified secondary "
     f"statuses disclosed); 156 report files session/artifact-id backfilled; MOD-011 progress "
     f"269/269 — closing pending external review and user declaration (11 GENERATED type:.eq "
     f"equation wrappers outside the business denominator, recorded as-is). 036 snapshot v41. "
     f"P06-B12 awaits external review.")

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: backfill report files + registry + gate ----
        for rel, blob in blobs.items():
            p06_txn.atomic_write(f"{ROOT}/{rel}", blob)
        new_ar = [row[:] for row in ar0]
        append_art_rows(new_ar, T)  # sizes/sha computed post-write
        assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: commit remaining tracking files ----
        p06_txn.atomic_write(f"{ROOT}/{EVREG}", p06_txn.rows_to_bytes(new_ev))
        assert_cols(read_csv(f"{ROOT}/{EVREG}"), 13, "evidence_registry(final)")
        fp_path = f"{ROOT}/{FP}"
        p06_txn.atomic_write(fp_path, p06_txn.rows_to_bytes(new_fp))
        assert_cols(read_csv(fp_path), 15, "function_progress(final)")
        p06_txn.atomic_write(f"{ROOT}/{MT}", p06_txn.rows_to_bytes(new_mt))
        assert_cols(read_csv(f"{ROOT}/{MT}"), 14, "module_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{BT}", p06_txn.rows_to_bytes(new_bt))
        assert_cols(read_csv(f"{ROOT}/{BT}"), 16, "batch_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{PT}", p06_txn.rows_to_bytes(new_pt))
        assert_cols(read_csv(f"{ROOT}/{PT}"), 15, "project_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/{IT}", p06_txn.rows_to_bytes(new_it))
        assert_cols(read_csv(f"{ROOT}/{IT}"), 17, "issue_tracker(final)")
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{CK}",
                             json.dumps(new_c, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/{MF}",
                             json.dumps(new_m, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")

        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r = new_ar[byid2["ART-P06-036"]]
        assert r[10] == "40", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "41"
        r[11] = T
        r[12] = SESSION
        r[13] = ("VAL-P06-002 验证记录（v41：P06-B12 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        fp_row = new_ar[byid2["ART-P02-002"]]
        assert fp_row[10] == "15", fp_row[10]
        fp_row[8] = str(os.path.getsize(fp_path))
        fp_row[9] = sha256(fp_path)
        fp_row[10] = "16"
        fp_row[11] = T
        fp_row[12] = SESSION
        fp_row[13] = fp_row[13] + ("；v16（P06-B12/S-20261127-007）：78 行收尾批（A 路由核心+Whitelist/"
                                   "Proxy 参数族 15+B ModelRedirect/Dispatch 11+C Browser/Prompt/Retrieval "
                                   "21+D WebSearch/意图分类 31）升至 F06_SEMANTIC_ANALYZED/"
                                   "R01_SOURCE_IDENTIFIED（MOD-011 累计 269 行 F06 收官），sha/size 随写入重算")
        fp_row[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate_rc = 1  # test-only injection (R15 discipline: identical production code
        if not inject_gate:  # path; failure injected after all real-shaped writes)
            gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                                  capture_output=True, text=True)
            gate_rc = gate.returncode
            if gate_rc != 0:
                import tempfile
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b12gate-"), "gate.json")
                subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                                "--json-out", _dbg], capture_output=True, text=True)
                _det = ""
                try:
                    _j = json.load(open(_dbg, encoding="utf-8"))
                    _det = "\ndrift detail: " + json.dumps(_j.get("drift"))[:1600]
                except Exception:
                    pass
                sys.exit(f"FATAL: final gate failed (rc={gate_rc}); rolling back all files\n"
                         f"gate stdout: {gate.stdout[-400:]}{_det}\ngate stderr: {gate.stderr[-400:]}")
        if inject_gate:
            sys.exit("FATAL: final gate failure injected by --inject-final-gate (test mode); "
                     "rolling back all files")
    except BaseException:
        p06_txn.rollback(states)
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY (no validator invocation allowed
    # here — structurally asserted by --test-no-post-envelope-exit)
    print(f"OK P06-B12 records written with anchor {T}")
    print(f"  390 report artifacts ART-P06-{ART_BASE}..{ART_BASE + 389} + "
          f"{art_id(len(FUNCS), 0)} carrier; EV-P06-{EV_BASE}..{EV_BASE + 77}; "
          f"registry rows_total={final_rows}")
    print(f"  function_progress 78 rows F06+R01; module_tasks MOD-011 269/269; "
          f"batch_tasks/project_tasks {TASK}; session_history {SESSION}; "
          f"issue_tracker ISSUE-P06-050 OPEN; "
          f"VAL-P06-002 executed_at={T}; 036 snapshot v41 (gate-validated, 0 drift); "
          f"156 report files backfilled (78x metadata.json/evidence.json)")


if __name__ == "__main__":
    main()
