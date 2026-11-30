#!/usr/bin/env python3
"""P06-B13 registration: MOD-033 chat_service — the full module in one batch,
94 functions in five parallel groups: A 4 main-chain (processMain 4712 /
processMainNotStream 2401 dual mega-cores, export_p06_b13_a.log),
B 9 param/billing/trace (b.log), C 33 six orchestration cores + goroutine
family (c.log), D 21 evaluate dispatch / sensitive review (d.log),
E 27 service assembly / handling (e.log).

Batch scope (AGENTS §8): MOD-033's whole business denominator (94) reaches F06
coverage. 92/94 decompiled OK; 2 FAILED (FUNC-0xe19380 getCompletionTraceLogData
/ FUNC-0xe16380 getModelParam — Ghidra low-level errors) are analyzed asm-first
along the e46ea0 precedent: the delivered pseudocode file is the exporter
MARKER (F05 rule declared), pinned and asserted as such. External review
PASS-WITH-NOTES: full multiset 94/94 zero mismatch; row verdict = 91 full F06
+ 3 conditional F06 (the 2 FAILED asm-first + FUNC-0xe25f60 whose tail block
0xe26d2f-0xe29801 (~2000 instructions, isomorphic concat units) is skeleton-
level PARTIAL) — conclusions and evidence grades recorded as delivered and
kept distinct ("结论与证据等级如实区分"). Three P2 single-cell fixes were
remediated pre-registration and spot-checked by the main session (dff2e0 errno
30102 wording "expire"; e19380 PARTIAL entry completion; e07040 S8e fallback
answer 45B).

Adjudicated ownership (json-level note; metadata kept as delivered): the four
overlapping directories finally belong to E/E/D/D — FUNC-0xe11900 c->E,
FUNC-0xe25400 d->E, FUNC-0xe2a920/e2aa40 c->D. Under that board the
authoritative CALL census is A737/B720/C964/D777/E421; the components sum to
3619 (the circulated "=3631" is an arithmetic slip over its own correct
components — same failure mode as B12's "=1965"), and the circulated
C978/D763 did not move e2a920/e2aa40 (7+7 direct calls) with their ownership.
All 3619 direct rel32 calls are verified two-layer (B10-R1 caliber): L1 —
every E8 target recomputes byte-exactly and equals the displayed target; L2 —
per-callsite bidirectional exact-set equality against the frozen DB
CALL_DIRECT/DIRECT rows (call_edges ART-P04-009, sha-pinned before any read),
group totals asserted (resident verification, --verify re-runnable).

Cross-batch factual corrections recorded here (files of earlier batches
untouched): call direction proven as Completions -> doProcessQuestion* ->
processMain; trace in-edge correction — getCompletionTraceLogData's 55
in-edges are all from chat_service internals, middleware func1 contributes 0
direct in-edges (fixing the B2-B12 narrative). PARTIAL regions recorded for
all three conditional functions; the panic-recover log-defer family totals 23
instances across B12-D (7) and this batch (16: 14 shared + 2 func1 guards,
same string box 0x1af1c60); EV-P06-021 is cross-cited (service-side
preReportUse dff2e0 vs the B2 middleware-side PreReportUse 401 family).
New OPEN issues (behavior discoveries, do NOT block registration):
ISSUE-P06-051 messagesDataMask dead store ([]any branch: the Replace result at
0xe1f6f2 has no mapassign consumer while the string branch writes back —
multi-part messages' "text" chunks are not masked; P07 must reproduce
faithfully or register a deviation) and ISSUE-P06-052 getCompletionTraceLogData
goroutine output-parameter race suspicion (0 synchronization primitives,
captured-pointer read/write collision [RSP+0x8b8..]; statically undecided,
P10 isolated dynamic verification).

DELTA vs the B12 template (discipline otherwise unchanged): (1) this batch's
evidence files come in TWO delivered schemas — 67 functions use
entries[{claim,level,confidence,verification_status}] and 27 use
claims[{claim,grade,source,verification}]; the EV extraction is
schema-normalized before the selection rule (first max-rank VERIFIED entry;
confidence asserted only where the field REALLY exists). B13-R1 (external
review P1, ISSUE-P06-053, CLOSED): the original normalization dropped the
confidence field for the claims schema and a get-default silently filled A —
missing != A. Fixed: the schema normalization is field-transparent, a missing
confidence surfaces the explicit BF_NOCONF marker ("未提供"), the EV row
confidence column carries the derived value (67 real A / 27 未提供), a
--self-test negative proves the no-default behavior, and --verify carries a
resident EV-confidence-consistency guard. Stratification guard: EV top
levels E5 x49 / E3 x29 / E2 x15 / E4 x1 (the single E4 = processVector's
third-party itab offset evidence) and confidence A x67 / 未提供 x27 (the
claims-schema 27 at E2 x15 / E5 x6 / E3 x5 / E4 x1); the 33 C-group functions
share one family-level E5 claim (claim = metadata.role prefix join,
disclosed); the 4 A-group functions carry E2/B OPEN sub-items (disclosed, not
downgraded); dff2e0 carries VERIFIED(映射留 P07). (2) asm dialect differs: uppercase
mnemonics and 0x00-prefixed CALL targets — the parsers are dialect-exact.
The 470 report files were delivered by the analysis sessions
(analysis.md/disassembly.asm/pseudocode_ghidra.c are read-only inputs here —
never rewritten). The script mechanically BACKFILLS metadata.json/evidence.json
only (session_id, artifact_ids, registered_evidence_ids, created_at=anchor).
Pre-write refusal guards the backfill targets: any metadata.json/evidence.json
already carrying session_id -> refuse; any of the 470 expected files missing
-> refuse.

Resident verification (re-runnable via --verify): for all 94 functions,
metadata entry/end/body/ninstr re-derived from the asm (last-instruction
exclusive end), slot caliber re-derived from function_master (entry+slot ==
next entry, adjacency convention), caliber declaration present in
size_caliber_note, export_log pin == the delivered group log (adjudicated
four keep their delivered log), FAILED pair marker-form assertion (metadata
decompile_status error text == pseudocode marker line), asm/pseudocode/analysis
pins == disk, artifact_ids -> registry path check, and the two-layer 3619-call
verification above with adjudicated group totals.

Discipline (P06-B2-R1/R2/R3 + B3..B12 lineage, unchanged): ONE-SHOT guard over
six record classes (now including both new issues) + preconditions (checkpoint
at the P06-B12 state, open==[ISSUE-P06-050], pending empty, 036 v41, 002 v16);
one transactional envelope (final gate INSIDE the envelope; BaseException
rollback restores pre-run bytes of every touched file); --test-refusal (two
scenarios); --test-rollback (isolated tree = git archive 68e1e5b +
version-pinned overlay 035/046/THIS script + the 94 pristine report dirs +
injected run -> byte-level rollback -> clean retry -> changeset equality vs
the production tree -> one-shot rerun refusal); --self-test (production
assert_cols negative+positive; DB cross-check four negatives + positive
control on real bytes); --test-no-post-envelope-exit; all record timestamps ==
the pinned commit anchor (argv[1]).

Usage: p06_b13_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-no-post-envelope-exit |
            --test-refusal | --test-rollback | --inject-final-gate (test-only)
"""
import csv, gzip, hashlib, json, os, re, shutil, subprocess, sys, tempfile
from collections import Counter
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261127-008"
BATCH = "P06-B13"
TASK = "P06-B13"
MODULE = "MOD-033"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
# (fid, short name, entry, end exclusive, ninstr, dwarf_source, group, delivered export log)
FUNCS = [
    ("FUNC-0xdf4ac0", "buildPlatformURL", "0xdf4ac0", "0xdf4c9c", 100, "agent_tools_report.go:15", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xdf4ca0", "New", "0xdf4ca0", "0xdf5425", 388, "service.go:56", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xdf5440", "contentAuditEnabledForContext", "0xdf5440", "0xdf557f", 75, "service_completions.go:154", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xdf5580", "Completions", "0xdf5580", "0xdf5cf3", 325, "service_completions.go:176", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xdf5d00", "reportToolCallMessages", "0xdf5d00", "0xdf613f", 205, "service_completions.go:236", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xdf6140", "reportToolCallGoroutine", "0xdf6140", "0xdf6295", 78, "service_completions.go:258", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xdf62a0", "GetChatPrompt", "0xdf62a0", "0xdf675c", 242, "service_completions.go:274", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xdf6760", "CompletionsEvaluate", "0xdf6760", "0xdf7133", 447, "service_completions.go:427", "D", "ghidra_proj/export_p06_b13_d.log"),
    ("FUNC-0xdf7140", "completionsEvaluateGoroutine", "0xdf7140", "0xdf79ea", 379, "service_completions.go:468", "D", "ghidra_proj/export_p06_b13_d.log"),
    ("FUNC-0xdf7a00", "CompletionsEval", "0xdf7a00", "0xdf82be", 407, "service_completions.go:529", "D", "ghidra_proj/export_p06_b13_d.log"),
    ("FUNC-0xdf82c0", "completionsEvalGoroutine", "0xdf82c0", "0xdf8b4a", 385, "service_completions.go:560", "D", "ghidra_proj/export_p06_b13_d.log"),
    ("FUNC-0xdf8b60", "getStreamId", "0xdf8b60", "0xdf8d25", 93, "service_completions.go:622", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xdf8d40", "setStreamParams", "0xdf8d40", "0xdf9025", 157, "service_completions.go:633", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xdf9040", "doProcessQuestionForEvaluate", "0xdf9040", "0xdfbbdf", 2134, "service_completions.go:645", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xdfbbe0", "evaluateModelStreamGoroutine", "0xdfbbe0", "0xdfc2ea", 317, "service_completions.go:652", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xdfc300", "doProcessQuestionForEval", "0xdfc300", "0xdfee45", 2123, "service_completions.go:805", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xdfee60", "evalModelStreamGoroutine", "0xdfee60", "0xdff2d8", 215, "service_completions.go:812", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xdff2e0", "preReportUse", "0xdff2e0", "0xdffe53", 519, "service_completions.go:953", "B", "ghidra_proj/export_p06_b13_b.log"),
    ("FUNC-0xdffe60", "doProcessWhiteAnswer", "0xdffe60", "0xe00788", 396, "service_completions.go:1013", "D", "ghidra_proj/export_p06_b13_d.log"),
    ("FUNC-0xe007a0", "doProcessWhiteAnswerNotStream", "0xe007a0", "0xe00dec", 271, "service_completions.go:1072", "D", "ghidra_proj/export_p06_b13_d.log"),
    ("FUNC-0xe00e00", "doProcessSensitiveInputReject", "0xe00e00", "0xe01754", 404, "service_completions.go:1115", "D", "ghidra_proj/export_p06_b13_d.log"),
    ("FUNC-0xe01760", "doProcessSensitiveInputRejectNotStream", "0xe01760", "0xe01d95", 268, "service_completions.go:1179", "D", "ghidra_proj/export_p06_b13_d.log"),
    ("FUNC-0xe01da0", "processVector", "0xe01da0", "0xe02aca", 672, "service_completions.go:1223", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xe02ae0", "processSensitiveInput", "0xe02ae0", "0xe034d7", 453, "service_completions.go:1277", "D", "ghidra_proj/export_p06_b13_d.log"),
    ("FUNC-0xe034e0", "processModelGenerate", "0xe034e0", "0xe03ed0", 432, "service_completions.go:1328", "A", "ghidra_proj/export_p06_b13_a.log"),
    ("FUNC-0xe03ee0", "processModelGenerateNotStream", "0xe03ee0", "0xe048dd", 440, "service_completions.go:1390", "A", "ghidra_proj/export_p06_b13_a.log"),
    ("FUNC-0xe048e0", "doProcessQuestionStream", "0xe048e0", "0xe05bae", 888, "service_completions.go:1474", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe05bc0", "streamRunWrapper9", "0xe05bc0", "0xe05c1e", 21, "service_completions.go:1673", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe05c20", "safeModelWorkerGoroutine8", "0xe05c20", "0xe05d6a", 63, "service_completions.go:1651", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe05d80", "streamRunWrapper7", "0xe05d80", "0xe05dde", 21, "service_completions.go:1637", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe05de0", "streamRunWrapper6", "0xe05de0", "0xe05e3e", 21, "service_completions.go:1615", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe05e40", "streamRunWrapper5", "0xe05e40", "0xe05e9e", 21, "service_completions.go:1603", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe05ea0", "disconnectWatchGoroutine4", "0xe05ea0", "0xe0615e", 140, "service_completions.go:1559", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe06160", "modelFallbackGoroutine3", "0xe06160", "0xe0638b", 103, "service_completions.go:1533", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe063a0", "sensitiveInputGoroutine2", "0xe063a0", "0xe0676b", 170, "service_completions.go:1518", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe06780", "vectorGoroutine1", "0xe06780", "0xe06b4b", 170, "service_completions.go:1503", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe06b60", "streamInit", "0xe06b60", "0xe06eae", 169, "service_completions.go:1688", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xe06ec0", "streamServerRun", "0xe06ec0", "0xe0702a", 80, "service_completions.go:1708", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xe07040", "processMain", "0xe07040", "0xe0d525", 4712, "service_completions.go:1738", "A", "ghidra_proj/export_p06_b13_a.log"),
    ("FUNC-0xe0d540", "processMainNotStream", "0xe0d540", "0xe108da", 2401, "service_completions.go:2215", "A", "ghidra_proj/export_p06_b13_a.log"),
    ("FUNC-0xe108e0", "doProcessQuestionNotStream", "0xe108e0", "0xe118ec", 785, "service_completions.go:2440", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe11900", "notStreamModelFallbackGoroutine3", "0xe11900", "0xe11b3e", 107, "service_completions.go:2449", "E", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe11b40", "notStreamSensitiveGoroutine2", "0xe11b40", "0xe11f0b", 170, "service_completions.go:2481", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe11f20", "notStreamVectorGoroutine1", "0xe11f20", "0xe122eb", 170, "service_completions.go:2466", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe12300", "doProcessQuestionNotStreamForEvaluate", "0xe12300", "0xe13aaa", 1044, "service_completions.go:2570", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe13ac0", "doProcessQuestionNotStreamForEval", "0xe13ac0", "0xe14ff9", 937, "service_completions.go:2689", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe15000", "getModelParamForEvaluate", "0xe15000", "0xe156a8", 330, "service_completions.go:2796", "B", "ghidra_proj/export_p06_b13_b.log"),
    ("FUNC-0xe156c0", "getModelParamForEval", "0xe156c0", "0xe16046", 462, "service_completions.go:2852", "B", "ghidra_proj/export_p06_b13_b.log"),
    ("FUNC-0xe16060", "getModelRedirect", "0xe16060", "0xe16365", 153, "service_completions.go:2930", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xe16380", "getModelParam", "0xe16380", "0xe18fd3", 2174, "service_completions.go:2947", "B", "ghidra_proj/export_p06_b13_b.log"),
    ("FUNC-0xe18fe0", "getErrorEventDataFromErrCode", "0xe18fe0", "0xe19065", 30, "service_completions.go:3301", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xe19080", "getTraceFieldData", "0xe19080", "0xe1910d", 41, "service_completions.go:3309", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xe19120", "getTraceFieldDataInt", "0xe19120", "0xe191a5", 39, "service_completions.go:3321", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xe191c0", "ParseEndpoint", "0xe191c0", "0xe19365", 114, "service_completions.go:3332", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xe19380", "getCompletionTraceLogData", "0xe19380", "0xe1cef9", 2453, "service_completions.go:3363", "B", "ghidra_proj/export_p06_b13_b.log"),
    ("FUNC-0xe1cf00", "safeReviewTrampoline", "0xe1cf00", "0xe1cf4c", 25, "service_completions.go:3621", "B", "ghidra_proj/export_p06_b13_b.log"),
    ("FUNC-0xe1cf60", "safeReviewGoroutine", "0xe1cf60", "0xe1d72c", 395, "service_completions.go:3621", "B", "ghidra_proj/export_p06_b13_b.log"),
    ("FUNC-0xe1d740", "isNeedSafeReview", "0xe1d740", "0xe1df65", 418, "service_completions.go:3670", "D", "ghidra_proj/export_p06_b13_d.log"),
    ("FUNC-0xe1df80", "getMultiModalText", "0xe1df80", "0xe1e5c5", 334, "service_completions.go:3751", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xe1e5e0", "getImgUrl", "0xe1e5e0", "0xe1e98f", 199, "service_completions.go:3773", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xe1e9a0", "trimMessagesImgBase64", "0xe1e9a0", "0xe1f339", 516, "service_completions.go:3813", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xe1f340", "messagesDataMask", "0xe1f340", "0xe1f93d", 315, "service_completions.go:3845", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xe1f940", "getSplitMessages", "0xe1f940", "0xe1ffdb", 361, "service_completions.go:3867", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xe1ffe0", "processSensitiveQuestionNew", "0xe1ffe0", "0xe219b1", 1195, "service_completions.go:3900", "D", "ghidra_proj/export_p06_b13_d.log"),
    ("FUNC-0xe219c0", "questionChunkBindTrampoline", "0xe219c0", "0xe21a05", 23, "service_completions.go:3935", "D", "ghidra_proj/export_p06_b13_d.log"),
    ("FUNC-0xe21a20", "questionChunkWorker", "0xe21a20", "0xe23545", 1173, "service_completions.go:3935", "D", "ghidra_proj/export_p06_b13_d.log"),
    ("FUNC-0xe23560", "questionChunkPanicGuard", "0xe23560", "0xe2367e", 58, "service_completions.go:3936", "D", "ghidra_proj/export_p06_b13_d.log"),
    ("FUNC-0xe23680", "processSensitiveAnswerNewForNotStream", "0xe23680", "0xe241eb", 606, "service_completions.go:4244", "D", "ghidra_proj/export_p06_b13_d.log"),
    ("FUNC-0xe24200", "answerChunkBindTrampoline", "0xe24200", "0xe24245", 23, "service_completions.go:4277", "D", "ghidra_proj/export_p06_b13_d.log"),
    ("FUNC-0xe24260", "answerChunkWorker", "0xe24260", "0xe24808", 290, "service_completions.go:4277", "D", "ghidra_proj/export_p06_b13_d.log"),
    ("FUNC-0xe24820", "answerChunkPanicGuard", "0xe24820", "0xe2493e", 58, "service_completions.go:4278", "D", "ghidra_proj/export_p06_b13_d.log"),
    ("FUNC-0xe24940", "processSensitiveAnswerCommon", "0xe24940", "0xe253f0", 479, "service_completions.go:4380", "D", "ghidra_proj/export_p06_b13_d.log"),
    ("FUNC-0xe25400", "processSensitiveAnswerNewForStream", "0xe25400", "0xe25464", 25, "service_completions.go:4419", "E", "ghidra_proj/export_p06_b13_d.log"),
    ("FUNC-0xe25480", "getCompletionTokens", "0xe25480", "0xe259b5", 220, "service_completions.go:4423", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xe259c0", "needConcat", "0xe259c0", "0xe25f45", 312, "service_completions.go:4457", "E", "ghidra_proj/export_p06_b13_e.log"),
    ("FUNC-0xe25f60", "appendBufferData", "0xe25f60", "0xe2982e", 3033, "service_completions.go:4486", "B", "ghidra_proj/export_p06_b13_b.log"),
    ("FUNC-0xe29840", "safeReviewDeferGuard", "0xe29840", "0xe29945", 53, "service_completions.go:3622", "B", "ghidra_proj/export_p06_b13_b.log"),
    ("FUNC-0xe29960", "sharedPanicDeferL2467", "0xe29960", "0xe29a65", 53, "service_completions.go:2467", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe29a80", "sharedPanicDeferL2482", "0xe29a80", "0xe29b85", 53, "service_completions.go:2482", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe29ba0", "sharedPanicDeferL2497", "0xe29ba0", "0xe29ca5", 53, "service_completions.go:2497", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe29cc0", "sharedPanicDeferL1504", "0xe29cc0", "0xe29dc5", 53, "service_completions.go:1504", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe29de0", "sharedPanicDeferL1519", "0xe29de0", "0xe29ee5", 53, "service_completions.go:1519", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe29f00", "sharedPanicDeferL1534", "0xe29f00", "0xe2a005", 53, "service_completions.go:1534", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe2a020", "sharedPanicDeferL1560", "0xe2a020", "0xe2a125", 53, "service_completions.go:1560", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe2a140", "sharedPanicDeferL1604", "0xe2a140", "0xe2a245", 53, "service_completions.go:1604", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe2a260", "sharedPanicDeferL1616", "0xe2a260", "0xe2a365", 53, "service_completions.go:1616", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe2a380", "sharedPanicDeferL1638", "0xe2a380", "0xe2a485", 53, "service_completions.go:1638", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe2a4a0", "sharedPanicDeferL1652", "0xe2a4a0", "0xe2a5a5", 53, "service_completions.go:1652", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe2a5c0", "sharedPanicDeferL1674", "0xe2a5c0", "0xe2a6c5", 53, "service_completions.go:1674", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe2a6e0", "sharedPanicDeferL813", "0xe2a6e0", "0xe2a7e5", 53, "service_completions.go:813", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe2a800", "sharedPanicDeferL653", "0xe2a800", "0xe2a905", 53, "service_completions.go:653", "C", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe2a920", "evalGoroutinePanicGuard", "0xe2a920", "0xe2aa25", 53, "service_completions.go:561", "D", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe2aa40", "evaluateGoroutinePanicGuard", "0xe2aa40", "0xe2ab45", 53, "service_completions.go:469", "D", "ghidra_proj/export_p06_b13_c.log"),
    ("FUNC-0xe2ab60", "reportToolDeferGuard", "0xe2ab60", "0xe2ac65", 53, "service_completions.go:259", "E", "ghidra_proj/export_p06_b13_e.log"),
]
assert len(FUNCS) == 94
_entries = [int(f[2], 16) for f in FUNCS]
assert _entries == sorted(_entries) and len(set(_entries)) == 94, "FUNCS must be entry-VA ascending"
_grp = {}
for f in FUNCS:
    _grp.setdefault(f[6], []).append(f)
assert {k: len(v) for k, v in sorted(_grp.items())} == {"A": 4, "B": 9, "C": 33, "D": 21, "E": 27}
GRP_OF = {f[0]: f[6] for f in FUNCS}
# adjudicated ownership of the four overlapping directories (final board E/E/D/D);
# the value is the RAW export-log letter the delivered metadata still carries
ADJUDICATED = {"FUNC-0xe11900": "C", "FUNC-0xe25400": "D", "FUNC-0xe2a920": "C", "FUNC-0xe2aa40": "C"}
assert {f[0]: f[7][-5].upper() for f in FUNCS if f[0] in ADJUDICATED} == ADJUDICATED
# conditional-F06 trio: 2 decompile-FAILED asm-first + 1 PARTIAL tail block
TRIO = ("FUNC-0xe19380", "FUNC-0xe16380", "FUNC-0xe25f60")
assert set(TRIO) <= {f[0] for f in FUNCS}
# exporter MARKER form of the 2 FAILED pseudocode artifacts:
# (marker-file line, metadata decompile_status error text — prefixes differ)
FAILED_MARKER = {
    "FUNC-0xe19380": ("DECOMPILE FAILED: Low-level Error: Joined varnode does not match size of record",
                      "FAILED: Low-level Error: Joined varnode does not match size of record"),
    "FUNC-0xe16380": ("DECOMPILE FAILED: Low-level Error: Join address range not covered",
                      "FAILED: Low-level Error: Join address range not covered"),
}
assert set(FAILED_MARKER) == set(TRIO[:2])
# A-group functions carrying an E2/B OPEN sub-item (disclosed in the EV note)
OPEN_SUBITEMS = ("FUNC-0xe034e0", "FUNC-0xe03ee0", "FUNC-0xe07040", "FUNC-0xe0d540")
assert set(OPEN_SUBITEMS) <= {f[0] for f in FUNCS if f[6] == "A"}
# function whose secondary entry carries a qualified VERIFIED suffix
QUALIFIERS = {"FUNC-0xdff2e0": "映射留 P07"}
# issue anchor functions
ISSUE_051_FUNCS = ("FUNC-0xe1f340", "FUNC-0xe02ae0")
ISSUE_052_FUNCS = ("FUNC-0xe19380", "FUNC-0xe1cf60")
CORROBORATION_PREFIXES = ("跨批互证", "P05 互证", "与 B2")
ART_BASE = 1423  # 470 report rows -> ART-P06-1423..1892; script row -> ART-P06-1893
EV_BASE = 278    # 94 functions -> EV-P06-278..371
SCRIPT_REL = "automation/scripts/p06_b13_register.py"
REPORT_FILES = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
                for n in ("analysis.md", "disassembly.asm", "pseudocode_ghidra.c",
                          "metadata.json", "evidence.json")]
assert len(REPORT_FILES) == 470
BACKFILLED = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
              for n in ("metadata.json", "evidence.json")]
assert len(BACKFILLED) == 188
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
BASE_COMMIT = "68e1e5ba5202d7791f99821e5704dcc16b1a5c89"  # pre-B13 tree (post P06-B12)

REL32_TOTAL = 3619
GROUP_TOTALS = {"A": 737, "B": 720, "C": 964, "D": 777, "E": 421}  # adjudicated board, L1+L2 confirmed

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
             ("pseudocode_ghidra.c", "PSEUDOCODE", "C", "Ghidra 12.2 反编译输出（E2，非源码真相；FAILED 两函数为 exporter marker 文件）"),
             ("analysis.md", "FUNCTION_ANALYSIS", "MD", "P06-B13 语义分析报告"),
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
# B13 asm dialect: uppercase mnemonics, CALL targets displayed as 0x00xxxxxx
CALL_RE = re.compile(r"^([0-9a-f]{8})  (e8[0-9a-f]{8})\s+CALL (0x[0-9a-f]+)$")


def _norm(s):
    return int(s, 16)  # accepts 00e5b6f0 / 0xe5b6f0 alike (B13 vs DB formats)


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
    (asm 8-digit zero-padded 0x00-prefix vs DB 0x forms). Independent failures:
    DB duplicate rows, asm callsites missing from the DB, DB callsites absent
    from the asm, and per-callsite target mismatch. Candidate (CALL_COMPUTED)
    and unresolved (CALL_INDIRECT) edges are outside L2 by the frozen P05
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


def verify_func(fid, entry, end, ninstr, src, grp, log, slot, adjacency_ok, reg_byid):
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
    if md["inputs"]["export_log"] != log:
        sys.exit(f"FATAL: {d}/metadata.json export_log != delivered {log}")
    # ownership consistency: adjudicated four keep their delivered log letter
    if fid in ADJUDICATED:
        if log[-5].upper() != ADJUDICATED[fid]:
            sys.exit(f"FATAL: {d}: delivered log {log} != adjudicated raw letter "
                     f"{ADJUDICATED[fid]}")
    elif log[-5].upper() != grp:
        sys.exit(f"FATAL: {d}: log letter != group {grp} (ownership drift)")
    if fid in FAILED_MARKER:
        file_mark, md_mark = FAILED_MARKER[fid]
        if not md["decompile_status"].startswith("FAILED"):
            sys.exit(f"FATAL: {d}: metadata decompile_status not FAILED")
        if md_mark not in md["decompile_status"]:
            sys.exit(f"FATAL: {d}: metadata decompile_status error text drifted")
        mark = open(f"{ROOT}/{d}/pseudocode_ghidra.c", encoding="utf-8").read()
        if file_mark not in mark or "no reliable pseudocode produced" not in mark:
            sys.exit(f"FATAL: {d}: pseudocode exporter MARKER form not asserted")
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
        c = CALL_RE.match(m.group(1) + "  " + m.group(2) + "  " + m.group(3))
        if not c:
            continue
        nrel += 1
        rel = int.from_bytes(bytes.fromhex(c.group(2)[2:]), "little", signed=True)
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


def verify_ev_confidence():
    """B13-R1 resident guard (ISSUE-P06-053): the EV rows' confidence column
    must equal the schema-derived confidence of the delivered evidence — the
    real field value where the schema carries one, BF_NOCONF where it does
    not; a default-A on a missing field is exactly the defect class this
    guards against."""
    evrows = {r[0]: r for r in read_csv(f"{ROOT}/{EVREG}")[1:]}
    bad = []
    for fi, (fid, *_r) in enumerate(FUNCS):
        row = evrows.get(ev_id(fi))
        if row is None or row[1] != fid:
            sys.exit(f"FATAL: EV row {ev_id(fi)} missing or function_id mismatch")
        want = load_best_claim(fid)[3]
        if row[9] != want:
            bad.append(f"{fid}: registry {row[9]!r} != derived {want!r}")
    if bad:
        sys.exit("FATAL: EV confidence column drift (default-A class): "
                 + "; ".join(bad[:6]))


def verify_all(reg_byid):
    """Two verification layers (P06-B10-R1 caliber): L1 = ASM self-consistency
    (byte recompute == displayed target, per function); L2 = per-callsite
    cross-check against the frozen DB CALL_DIRECT/DIRECT rows (ART-P04-009,
    sha-pinned), bidirectional exact-set equality per function, with the
    total == 3619 and the adjudicated group totals A737/B720/C964/D777/E421
    asserted."""
    slots, entries = load_master_slots()
    nxt = {entries[i][1]: entries[i + 1][0] - entries[i][0]
           for i in range(len(entries) - 1)}
    db, n_db = load_db_direct(reg_byid)
    total = 0
    gtot = {g: 0 for g in "ABCDE"}
    for fid, _name, entry, end, ninstr, src, grp, log in FUNCS:
        nrel, asm_cs = verify_func(fid, entry, end, ninstr, src, grp, log,
                                   slots[fid], nxt.get(fid), reg_byid)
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
    verify_ev_confidence()
    return slots


# ------------------------------ mechanical extraction -----------------------

RANK = {"E1": 1, "E2": 2, "E3": 3, "E4": 4, "E5": 5}
# B13-R1 (ISSUE-P06-053): explicit marker for a delivered schema that carries
# NO confidence field. Missing != A — no default anywhere.
BF_NOCONF = "未提供"


def normalize_evidence_entries(ev):
    """Schema-transparent normalization. entries-schema passes through as-is
    (real confidence fields); claims-schema keeps every delivered field and
    surfaces a MISSING confidence as the explicit BF_NOCONF marker — never a
    default (B13-R1: the get-default-A pattern is forbidden)."""
    if "claims" in ev:
        return [dict(claim=e["claim"], level=e["grade"],
                     verification_status=e["verification"],
                     confidence=e.get("confidence", BF_NOCONF))
                for e in ev["claims"]]
    return ev["entries"]


def load_best_claim(fid):
    """Mechanical extraction from the delivered evidence.json (no re-analysis).
    The batch delivers TWO schemas — entries[{claim,level,confidence,
    verification_status}] (67) and claims[{claim,grade,source,verification}]
    (27) — normalized schema-transparently (normalize_evidence_entries). The
    confidence of the selected entry is returned VERBATIM: the real delivered
    value where the field exists, BF_NOCONF where the schema has none.
    Selection: the first entry whose rank (max E-token of the level/grade)
    equals the function's top rank; corroboration claims refused as the
    selected claim; every entry must be VERIFIED-prefixed where the field
    exists; a REAL confidence field must be A (B allowed only for the
    disclosed OPEN/PARTIAL entries) — a missing field is never assumed A.
    Returns (claim, top_level, status, confidence)."""
    ev = json.load(open(f"{ROOT}/analysis/function_reports/{fid}/evidence.json",
                        encoding="utf-8"))
    lst = normalize_evidence_entries(ev)
    ranks = [max(RANK.get(t, 0) for t in re.findall(r"E\d", e.get("level", "")))
             for e in lst]
    top = max(ranks)
    sel = [e for r, e in zip(ranks, lst) if r == top][0]
    if sel["claim"].startswith(CORROBORATION_PREFIXES):
        sys.exit(f"FATAL: {fid}: selected entry is a corroboration claim — "
                 "selection rule violated")
    for e in lst:
        conf = e.get("confidence", BF_NOCONF)
        ver = e.get("verification_status", "")
        if conf != BF_NOCONF:  # real delivered field -> assert it, never invent
            if conf != "A" and not (conf == "B" and ver in ("OPEN", "PARTIAL")):
                sys.exit(f"FATAL: {fid}: entry confidence/status drifted: {conf}/{ver}")
            if ver.startswith("VERIFIED") and conf != "A":
                sys.exit(f"FATAL: {fid}: VERIFIED entry with non-A confidence")
        if ver and not ver.startswith("VERIFIED") and ver not in ("OPEN", "PARTIAL"):
            sys.exit(f"FATAL: {fid}: entry status not VERIFIED-prefixed: {ver}")
        if ver == "OPEN" and fid not in OPEN_SUBITEMS:
            sys.exit(f"FATAL: {fid}: unexpected OPEN entry outside the disclosed set")
        if ver == "PARTIAL" and fid not in TRIO:
            sys.exit(f"FATAL: {fid}: unexpected PARTIAL entry outside the trio")
    lvl = "E5" if top == 5 else {4: "E4", 3: "E3", 2: "E2", 1: "E1", 0: "E0"}[top]
    return sel["claim"], lvl, sel["verification_status"] or "VERIFIED", \
        sel.get("confidence", BF_NOCONF)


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
    "A": ("B13 主链路组（processModelGenerate/NotStream 模型调度对+processMain 流式消费-改发巨核 "
          "4712 指令+processMainNotStream 非流式主核 2401 指令；EV 编号沿用零填充惯例）"),
    "B": ("B13 参数/计费/trace 组（服务端计费预报告 preReportUse PreReportUseParam 144B/12 字段+"
          "Evaluate/Eval 参数组装对+getModelRedirect+getModelParam FAILED asm-first+"
          "getCompletionTraceLogData trace 巨核 FAILED asm-first（入边 55 全 chat_service=中间件 "
          "func1 0 直接入边勘误）+appendBufferData SSE 流缓冲尾区 PARTIAL+safe-review "
          "goroutine/trampoline；EV-P06-021 补引（B2 中间件侧 PreReportUse 401 族服务侧对照）；"
          "EV 编号沿用零填充惯例）"),
    "C": ("B13 编排六核组（doProcessQuestion* 六编排核流式/非流式×问答/评测/评估变体+模型流发起/"
          "回退/向量/敏感词/断连监视 goroutine 协作族+streamRunWrapper 21 指令模板族+共享 "
          "panic-recover defer 14 实例；EV 编号沿用零填充惯例）"),
    "D": ("B13 评测分发/敏感审核组（CompletionsEvaluate/CompletionsEval 分发入口对+流式协程体对+"
          "白名单答流式/非流式+敏感输入拒绝流式/非流式+输入侧敏感检测调度+LLM 安全复判+问题侧敏感"
          "聚合核+逐片跳板/协程/panic 守卫族+答案侧检测核；EV 编号沿用零填充惯例）"),
    "E": ("B13 服务装配/处置组（buildPlatformURL+服务构造器 New 14 仓库实例+内容审核开关+服务入口 "
          "Completions+POST_TOOL 行为审计+搜索结果拼 prompt+streamId/setStreamParams+向量分派+"
          "流式会话初始化/SSE 运行+消息脱敏（死存储 ISSUE-P06-051）/多模态提取/图片瘦身/问题切分+"
          "token 结算/SSE 尾块判定+模型重定向+辅助 getter+panic-recover 守卫族；EV 编号沿用零填充"
          "惯例）"),
}
TRIO_EV_NOTE = {
    "FUNC-0xe19380": ("条件口径（复审裁定 3 条件 F06 之一）：decompile FAILED→asm-first 分析"
                      "（伪代码产物为 exporter marker 文件）；PARTIAL 区域 0xe1b284 起后半区"
                      "（打点/字符串装配/闭包派发区）骨架级 E2/B 如实保留"),
    "FUNC-0xe16380": ("条件口径（复审裁定 3 条件 F06 之一）：decompile FAILED→asm-first 分析"
                      "（伪代码产物为 exporter marker 文件）；未逐指令展开区三段（0xe17113-0xe179a5/"
                      "0xe17fd3-0xe18ab5/0xe18e40 起 N 分支循环）骨架级 E2/B 如实保留"),
    "FUNC-0xe25f60": ("条件口径（复审裁定 3 条件 F06 之一）：尾区 0xe26d2f-0xe29801（约 2000 指令"
                      "同构重复拼接单元）骨架级 E2/B PARTIAL 如实保留"),
}
SHARED_EV_NOTE = ("族级共享 claim=metadata.role 逐函数语义锚点前缀拼接（本批 C 组 33 函数族级 E5 "
                  "同文，机械拼接）")

FP_HEAD = ("P06-B13：asm+伪代码（92/94 反编译成功；e19380/e16380 FAILED→asm-first，伪代码产物为 "
           "exporter marker 文件）+ELF 解码一致；")

FP_NOTE = {
    "A": FP_HEAD + "主链路组（模型调度对+processMain 4712/processMainNotStream 2401 双巨核）；R02+ 留 P07",
    "B": FP_HEAD + "参数/计费/trace 组（preReportUse 计费预报告+Evaluate/Eval 参数组装对+getModelParam/"
                   "getCompletionTraceLogData FAILED asm-first+appendBufferData 尾区 PARTIAL+"
                   "safe-review goroutine）；R02+ 留 P07",
    "C": FP_HEAD + "编排六核组（六核同构矩阵 2134/2123/1044/937/888/785 指令+goroutine 扇出协作族+"
                   "共享 panic-recover defer 14 实例）；R02+ 留 P07",
    "D": FP_HEAD + "评测分发/敏感审核组（分发入口/协程体/白名单答流/敏感拒绝四对+敏感词族矩阵问题/答案×"
                   "流式/非流式+逐片协程族+LLM 安全复判）；R02+ 留 P07",
    "E": FP_HEAD + "服务装配/处置组（New 14 仓库+服务入口+白名单/敏感词答流处置+消息脱敏死存储 "
                   "ISSUE-P06-051+多模态提取/切分+向量分派+token 结算+SSE 尾块）；R02+ 留 P07",
}
FP_TRIO_NOTE = {
    "FUNC-0xe19380": FP_HEAD + "getCompletionTraceLogData chat trace 日志全景组装（≈60 上下文字段+双 "
                     "prom 打点+zap+safe-review 派发）；decompile FAILED→asm-first（条件 F06，复审"
                     "裁定）；R02+ 留 P07",
    "FUNC-0xe16380": FP_HEAD + "getModelParam 主链模型参数组装（GetCnf 快照/360 门控/gpuUsage -1.0 哨兵/"
                     "zhinao 注入/function 0x800 门控）；decompile FAILED→asm-first（条件 F06，复审"
                     "裁定）；R02+ 留 P07",
    "FUNC-0xe25f60": FP_HEAD + "appendBufferData SSE 流缓冲（旗标 0/1 双路径+needConcat 拼接）；尾区约 "
                     "2000 指令骨架级 PARTIAL（条件 F06，复审裁定）；R02+ 留 P07",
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
    for fi, (fid, _n, _e, _d, ninstr, _s, _g, _l) in enumerate(FUNCS):
        d = f"analysis/function_reports/{fid}"
        descs = {t[0]: t[3] for t in ART_TYPES}
        for i, (n, typ, fmt, _d) in enumerate(ART_TYPES):
            rows.append((art_id(fi, i), fid, d + "/" + n, typ, fmt, descs[n]))
    rows.append((art_id(len(FUNCS), 0), "", SCRIPT_REL, "REGISTRATION_SCRIPT", "PYTHON",
                 "P06-B13 登记脚本（MOD-033 chat_service 全模块 94 函数五组并行：A 主链路 4+"
                 "B 参数/计费/trace 9+C 编排六核 33+D 评测分发/敏感审核 21+E 服务装配/处置 27——"
                 "指令 21-4712，92/94 反编译成功+2 FAILED asm-first（e19380/e16380，exporter "
                 "marker 文件钉扎）；3619 条直呼 rel32 由本脚本常驻验证段两层自证：L1 逐条字节重算=="
                 "显示目标+L2 与冻结 DB CALL_DIRECT/DIRECT 逐调用点双向集合相等==3619、最终盘面 "
                 "E/E/D/D 组界 A737/B720/C964/D777/E421 断言（--verify 可复跑）；重叠四目录归属裁决"
                 "与 CALL 权威总数勘误（任务口径 3631 系组值加总笔误、C978/D763 未随 e2a920/e2aa40 "
                 "归属调整）落档；外部复审 PASS-WITH-NOTES 三 P2 闭环+91 全量 F06+3 条件 F06 口径；"
                 "跨批勘误：调用方向实证 Completions→doProcessQuestion*→processMain+trace 入边 "
                 "55 全 chat_service/中间件 func1 0 直接入边（B2–B12 叙述修正）；ISSUE-P06-051"
                 "（messagesDataMask 死存储）/ISSUE-P06-052（trace goroutine 出参竞争嫌疑）新建 "
                 "OPEN；470 产物 ART-P06-1423..1892+本行 1893（reg==disk 断言）；EV-P06-278..371 "
                 "双 schema（entries 67/claims 27）归一化机械提取（E5 49/E3 29/E2 15/E4 1；C 组 33 "
                 "族级同文 role 拼接；4 OPEN 子项+dff2e0 限定后缀披露）；报告文件由分析会话交付、本脚本"
                 "仅机械回填 session_id/artifact_ids/registered_evidence_ids/created_at（写入前拒绝"
                 "已回填目标）；登记纪律=六类预检+回滚验证+拒绝负测；生产事务载体：最终门禁在包络内+"
                 "包络外零验证器；自带双形状自测/结构自检）"))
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
    pristine — pass through; post-production reverse the mechanical backfill in
    place, then round-trip verified: re-applying the backfill at the live values
    must reproduce the live bytes exactly, else hard-fail. The batch delivery is
    heterogeneous: the backfill overwrites keys that existed pristine
    (metadata-style: session_id:null / artifact_ids:{}) and appends the missing
    ones in BF_KEYS order at the tail (evidence-style). The appended suffix is
    re-derived from the live key order, so both shapes (and mixes) reverse
    exactly. created_at's delivered value is not recoverable post-run and no
    verification depends on it (the backfill overwrites it with the anchor)."""
    BF_KEYS = ("session_id", "registered_evidence_ids", "artifact_ids", "created_at")
    d = json.loads(blob.decode("utf-8"))
    if d.get("session_id") is None:
        return blob
    ks = list(d.keys())
    appended = set()
    for k in reversed(BF_KEYS):
        if ks and ks[-1] == k:
            appended.add(k)
            ks.pop()
        else:
            break
    rev = json.loads(json.dumps(d))
    for k in appended:
        del rev[k]
    if "session_id" in rev:
        rev["session_id"] = None
    if "registered_evidence_ids" in rev:
        rev["registered_evidence_ids"] = []
    if "artifact_ids" in rev:
        rev["artifact_ids"] = {}
    fwd = json.loads(json.dumps(rev))
    for k in BF_KEYS:
        if k in d:
            fwd[k] = d[k]
    if (json.dumps(fwd, ensure_ascii=False, indent=2) + "\n").encode("utf-8") != blob:
        sys.exit(f"DRILL FAIL: pristine reconstruction round-trip mismatch: {rel}")
    return (json.dumps(rev, ensure_ascii=False, indent=2) + "\n").encode("utf-8")


def _overlay_test_tree(td):
    """Drill tree = git archive BASE_COMMIT + version-pinned shared scripts +
    THIS script + the 94 pristine report dirs."""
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
    td = tempfile.mkdtemp(prefix="p06b13refusal-")
    try:
        # scenario a: pre-existing P06-B13 batch_tasks row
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
        sentinel = os.path.join(td, "analysis/function_reports/FUNC-0xdf4ac0/metadata.json")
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
        print("REFUSAL-TEST PASS: pre-seeded P06-B13 batch row -> ONE-SHOT GUARD refusal; "
              "pre-backfilled metadata target -> PRE-WRITE REFUSAL; both runs left every "
              "TOUCHED file byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p06b13rollback-")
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
        # DB cross-check layer (P06-B10-R1 caliber): positive control on real B13
        # bytes (df4ac0 callsites 0xdf4b0e->0x73ebc0 / 0xdf4b20->0x514f80,
        # byte-recomputed) + four negatives
        _ga = {int("df4b0e", 16): int("73ebc0", 16), int("df4b20", 16): int("514f80", 16)}
        _gd = [("0xdf4b0e", "0x73ebc0"), ("0xdf4b20", "0x514f80")]
        check_db_callsites("SELFTEST-positive", dict(_ga), list(_gd))
        _neg = [
            ("missing-edge", _gd[:1]),                                    # one DB edge deleted
            ("phantom-edge", _gd + [("0xdf4b77", "0xdead000")]),          # extra DB edge
            ("duplicate-edge", _gd + [("0xdf4b0e", "0x73ebc0")]),         # duplicate row
            ("target-tamper", [("0xdf4b0e", "0x73ebc1"), ("0xdf4b20", "0x514f80")]),
        ]
        for _tag, _db in _neg:
            try:
                check_db_callsites("SELFTEST-" + _tag, dict(_ga), list(_db))
                sys.exit(f"SELF-TEST FAIL: DB-xcheck negative '{_tag}' was accepted")
            except SystemExit as e:
                if "DB-XCHECK FAIL" not in str(e):
                    raise
        # B13-R1 negative (ISSUE-P06-053): a claims-schema entry WITHOUT a
        # confidence field must surface the explicit marker — never a
        # default A; a delivered field passes through verbatim
        _nc = normalize_evidence_entries(
            {"claims": [{"claim": "c", "grade": "E2", "source": "s",
                         "verification": "VERIFIED"}]})
        assert _nc[0]["confidence"] == BF_NOCONF, \
            f"SELF-TEST FAIL: missing confidence defaulted to {_nc[0]['confidence']!r}"
        assert _nc[0]["confidence"] != "A", "SELF-TEST FAIL: default-A resurfaced"
        _wc = normalize_evidence_entries(
            {"claims": [{"claim": "c", "grade": "E2", "source": "s",
                         "verification": "VERIFIED", "confidence": "B"}]})
        assert _wc[0]["confidence"] == "B", \
            "SELF-TEST FAIL: delivered confidence field not passed through"
        print("SELF-TEST PASS: production assert_cols rejects 9-col issue and 13-col "
              "session rows and accepts well-formed rows; DB cross-check layer: positive "
              "control accepted and four negatives (missing-edge / phantom-edge / "
              "duplicate-edge / target-tamper) all refused with DB-XCHECK FAIL; "
              "confidence schema-transparency: claims-schema entry without the field "
              "surfaces 未提供 (never default A) and a delivered field passes through "
              "verbatim (ISSUE-P06-053 negative)")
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
        print(f"VERIFY PASS: 94/94 functions two-layer verified (L1 ASM self-consistency: "
              f"last-instruction exclusive end == metadata end; body == end-entry; slot "
              f"caliber re-derived (entry+slot==next-entry) and declared; export-log and "
              f"adjudicated-ownership pins consistent; FAILED pair marker form asserted; "
              f"asm/pseudocode/analysis pins == disk; 3619/3619 rel32 targets recompute "
              f"from raw bytes; L2 DB cross-check: 3619/3619 callsite/target pairs "
              f"bidirectionally equal to the frozen DB CALL_DIRECT/DIRECT rows of "
              f"{DB_EDGES_ART}; adjudicated group totals A={GROUP_TOTALS['A']}/"
              f"B={GROUP_TOTALS['B']}/C={GROUP_TOTALS['C']}/D={GROUP_TOTALS['D']}/"
              f"E={GROUP_TOTALS['E']}; EV confidence column == schema-derived "
              f"confidence for 94/94 (67 real A / 27 未提供, no-default guard "
              f"per ISSUE-P06-053)) against {ROOT}")
        return

    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit("usage: p06_b13_register.py <ANCHOR_ISO8601Z>")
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
    for _iid in ("ISSUE-P06-051", "ISSUE-P06-052"):
        if any(r and r[0] == _iid for r in _it0[1:]):
            _hits.append(f"issue_tracker: {_iid}")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if _ck0.get("last_completed_task_id") == TASK:
        _hits.append("checkpoint: last_completed_task_id already P06-B13")
    if f"（{SESSION}" in _ck0.get("notes", "") or f"({SESSION}" in _mf0.get("notes", ""):
        _hits.append("checkpoint/manifest: P06-B13 paragraph already present")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: this run continues exactly from the P06-B12 state ----
    if _ck0.get("last_completed_task_id") != "P06-B12" \
            or _ck0.get("current_batch_id") != "P06-B12":
        sys.exit(f"PRECONDITION REFUSAL: checkpoint not at the P06-B12 state "
                 f"(last_completed_task_id={_ck0.get('last_completed_task_id')}, "
                 f"current_batch_id={_ck0.get('current_batch_id')})")
    if _ck0.get("pending_task_ids") != [] \
            or _ck0.get("open_issue_ids") != ["ISSUE-P06-050"]:
        sys.exit(f"PRECONDITION REFUSAL: pending/open drifted "
                 f"(pending={_ck0.get('pending_task_ids')}, "
                 f"open={_ck0.get('open_issue_ids')})")
    _r036 = reg_byid.get("ART-P06-036")
    _r002 = reg_byid.get("ART-P02-002")
    if _r036 is None or _r036[10] != "41" or _r002 is None or _r002[10] != "16":
        sys.exit(f"PRECONDITION REFUSAL: registry base versions drifted "
                 f"(036={_r036 and _r036[10]}, 002={_r002 and _r002[10]})")
    if len(ar0) - 1 != 1500:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry rows {len(ar0) - 1} != 1500")
    _assert_script_matches_registry(ar0)

    # ---- pre-write refusal (B9..B12 shape: backfill targets must be pristine) ----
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
    final_rows = len(ar0) - 1 + 471  # 470 report artifacts + script row
    assert final_rows == 1971, final_rows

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
    CONF = {}
    DECOMP = {}
    for f in FUNCS:
        c, lv, st, cf = load_best_claim(f[0])
        RAW[f[0]] = c
        LVL[f[0]] = lv
        ST[f[0]] = st
        CONF[f[0]] = cf
        DECOMP[f[0]] = json.load(open(
            f"{ROOT}/analysis/function_reports/{f[0]}/metadata.json",
            encoding="utf-8"))["decompile_status"]
    _dc = Counter("FAILED" if v.startswith("FAILED") else "OK" for v in DECOMP.values())
    assert _dc == Counter({"OK": 92, "FAILED": 2}), _dc
    assert {f[0] for f in FUNCS if DECOMP[f[0]].startswith("FAILED")} == set(FAILED_MARKER)
    _lvl_cnt = Counter(LVL.values())
    assert _lvl_cnt == Counter({"E5": 49, "E3": 29, "E2": 15, "E4": 1}), _lvl_cnt
    assert {f[0] for f in FUNCS if LVL[f[0]] == "E4"} == {"FUNC-0xe01da0"}
    # B13-R1 confidence stratification: real A only where the delivered schema
    # carries the field; the claims-schema 27 surface BF_NOCONF (never default A)
    _conf_cnt = Counter(CONF.values())
    assert _conf_cnt == Counter({"A": 67, BF_NOCONF: 27}), _conf_cnt
    _noconf = sorted(f[0] for f in FUNCS if CONF[f[0]] == BF_NOCONF)
    _nlvl = Counter(LVL[f] for f in _noconf)
    assert _nlvl == Counter({"E2": 15, "E5": 6, "E3": 5, "E4": 1}), _nlvl
    # trio conditional entries (E2/B PARTIAL) delivered exactly as reviewed
    for fid in TRIO:
        evj = json.load(open(f"{ROOT}/analysis/function_reports/{fid}/evidence.json",
                             encoding="utf-8"))
        lst = evj.get("claims") or evj["entries"]
        assert any(e.get("verification_status", e.get("verification")) == "PARTIAL"
                   for e in lst), f"{fid}: PARTIAL conditional entry missing"
    _open_seen = set()
    for f in FUNCS:
        evj = json.load(open(f"{ROOT}/analysis/function_reports/{f[0]}/evidence.json",
                             encoding="utf-8"))
        lst = evj.get("claims") or evj["entries"]
        if any(e.get("verification_status", e.get("verification")) == "OPEN" for e in lst):
            _open_seen.add(f[0])
    assert _open_seen == set(OPEN_SUBITEMS), _open_seen
    # qualified suffix disclosure
    evj = json.load(open(f"{ROOT}/analysis/function_reports/FUNC-0xdff2e0/evidence.json",
                         encoding="utf-8"))
    lst = evj.get("claims") or evj["entries"]
    assert any(e.get("verification_status", e.get("verification")) == "VERIFIED(映射留 P07)"
               for e in lst), "dff2e0 qualifier disclosure drifted"
    _cnt = Counter(RAW.values())
    _shared = {c for c, n in _cnt.items() if n > 1}
    assert len(_shared) == 1, f"expected exactly one family-level statement, got {len(_shared)}"
    _shared_claim = next(iter(_shared))
    _shared_fs = {f[0] for f in FUNCS if RAW[f[0]] == _shared_claim}
    assert len(_shared_fs) == 33 and _shared_fs == {f[0] for f in FUNCS if f[6] == "C"}, \
        "shared-claim membership must equal the adjudicated C group"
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
    for fi, (fid, _name, _entry, _end, _ninstr, _src, grp, _log) in enumerate(FUNCS):
        note = EV_NOTE[grp]
        if fid in TRIO:
            note += "；" + TRIO_EV_NOTE[fid]
        if fid in OPEN_SUBITEMS:
            note += "；次要 E2/B OPEN 未决子项如实保留"
        if fid in QUALIFIERS:
            note += f"；次要条目 VERIFIED({QUALIFIERS[fid]}) 如实保留"
        if RAW[fid] in _shared:
            note += "；" + SHARED_EV_NOTE
        new_ev.append([ev_id(fi), fid, MODULE,
                       "DATA_FLOW",
                       LVL[fid], "original/app",
                       f"analysis/function_reports/{fid}/ (asm 逐坐标+analysis.md)",
                       ";".join(art_id(fi, i) for i in range(5)),
                       EX[fid], CONF[fid], ST[fid], T, note])
    assert_cols(new_ev, 13, "evidence_registry(new)")

    # ---- function_progress rows ----
    fpid = {r[0]: i for i, r in enumerate(new_fp)}
    for fi, (fid, _name, _entry, _end, _ninstr, _src, grp, _log) in enumerate(FUNCS):
        i = fpid[fid]
        r = new_fp[i]
        assert r[1] == "F01_DISCOVERED" and r[2] == "R00_NOT_STARTED", (fid, r[1], r[2])
        r[1] = "F06_SEMANTIC_ANALYZED"
        r[2] = "R01_SOURCE_IDENTIFIED"
        r[9] = "ANALYSIS_VERIFIED"
        r[10] = SESSION
        r[11] = T
        r[13] = ";".join(art_id(fi, k) for k in range(5))
        r[14] = FP_TRIO_NOTE[fid] if fid in FP_TRIO_NOTE else FP_NOTE[grp]
    assert_cols(new_fp, 15, "function_progress(new)")

    # ---- module_tasks MOD-033 ----
    mti = [i for i, r in enumerate(new_mt) if r and r[0] == MODULE]
    assert len(mti) == 1
    i = mti[0]
    assert new_mt[i][4] == "94" and new_mt[i][5] == "0", (new_mt[i][4], new_mt[i][5])
    assert new_mt[i][9] == "NOT_STARTED", new_mt[i][9]
    new_mt[i][5] = "94"
    new_mt[i][9] = "IN_PROGRESS"
    new_mt[i][13] = ("P06-B13/S-20261127-008：94/94 函数 F06_SEMANTIC_ANALYZED（B13 五组并行："
                     "A 主链路组 4（processMain 4712/processMainNotStream 2401 双巨核段表）+"
                     "B 参数/计费/trace 组 9+C 编排六核组 33（六核同构矩阵 2134/2123/1044/937/888/785）+"
                     "D 评测分发/敏感审核组 21（敏感词族矩阵问题/答案×流式/非流式）+E 服务装配/处置组 27）；"
                     "2 FAILED asm-first（e19380/e16380）+1 PARTIAL 尾区（e25f60）条件口径如实落档"
                     "（91 全量+3 条件）；ISSUE-P06-051（messagesDataMask 死存储）/ISSUE-P06-052"
                     "（getCompletionTraceLogData goroutine 出参竞争嫌疑）新建 OPEN；P07 重建未开始"
                     "故 IN_PROGRESS，待外部复审通过后由用户宣告模块完成")
    assert_cols(new_mt, 14, "module_tasks(new)")

    # ---- batch_tasks P06-B13 ----
    new_bt.append([BATCH, MODULE,
                   "MOD-033 chat_service 全模块语义分析（A 主链路 4+B 参数/计费/trace 9+"
                   "C 编排六核 33+D 评测分发/敏感审核 21+E 服务装配/处置 27，五组并行）",
                   "adaptive_full_module_five_groups",
                   ";".join(f[0] for f in FUNCS), 94,
                   "SMALL-LARGE(指令 21-4712；92 OK+2 FAILED asm-first)",
                   "P06-B12", "1", "1", "COMPLETED", SESSION,
                   "ghidra_proj/export_p06_b13_a.log;ghidra_proj/export_p06_b13_b.log;ghidra_proj/export_p06_b13_c.log;ghidra_proj/export_p06_b13_d.log;ghidra_proj/export_p06_b13_e.log;analysis/disassembly/db v1.2(ART-P04-009 call_edges 钉扎);analysis/metadata/gin_core_interface_methods.json(ART-P06-094);tracking/csv/function_master.csv(ART-P02-001);B2..B12 批次报告;ghidra_proj/tpg_app.gpr",
                   f"analysis/function_reports/FUNC-0xdf4ac0..FUNC-0xe2ab60(ART-P06-{ART_BASE}..ART-P06-{ART_BASE + 469});ghidra_proj/export_p06_b13_a.log;ghidra_proj/export_p06_b13_b.log;ghidra_proj/export_p06_b13_c.log;ghidra_proj/export_p06_b13_d.log;ghidra_proj/export_p06_b13_e.log;tracking/csv/function_progress.csv",
                   "94/94 asm+伪代码+DB 三方一致（92 OK+2 FAILED exporter-marker/asm-first："
                   "e19380/e16380）；3619 条直呼 rel32 两层自证==DB 边（最终盘面 E/E/D/D 组界 "
                   "A737/B720/C964/D777/E421；登记脚本常驻验证段 L1 逐条字节重算+L2 与冻结 DB "
                   "CALL_DIRECT/DIRECT 逐调用点双向集合相等，--verify 可复跑）；外部复审 "
                   "PASS-WITH-NOTES：全量 multiset 94/94 零失配，三 P2 单格修正闭环（dff2e0 30102 "
                   "文案 expire/e19380 PARTIAL 条目补齐/e07040 S8e 兜底答案 45B）；91 全量 F06+"
                   "3 条件 F06（2 FAILED asm-first+1 PARTIAL 尾区）口径落表；94 全量程序化核验；"
                   "双轨状态 F06+R01 落表",
                   "①五组分组与归属裁决：重叠目录 e11900/e25400/e2a920/e2aa40 最终盘面 E/E/D/D"
                   "（json 归属注记，metadata 按交付原样 c/d/c/c）；②CALL 权威总数勘误：任务口径 "
                   "A737/B720/C978/D763/E421=3631——组值实加=3619（3631 系加总笔误，同 B12「1965」"
                   "先例），且 C978/D763 未随 e2a920/e2aa40（各 7 条直呼）归属调整；按 E/E/D/D 盘面"
                   "组界=A737/B720/C964/D777/E421，L1+L2 双源证实总边 3619；③调用方向实证修正："
                   "Completions→doProcessQuestion*→processMain（B1 以来叙述随之修正）；④trace 入边"
                   "勘误：getCompletionTraceLogData 入边 55 全部来自 chat_service 内部、中间件 "
                   "func1 0 直接入边（B2–B12 叙述修正）；⑤PARTIAL 增补三区间：e19380 0xe1b284 起"
                   "后半区、e16380 三段（0xe17113-0xe179a5/0xe17fd3-0xe18ab5/0xe18e40 起）、"
                   "e25f60 尾区 0xe26d2f-0xe29801（约 2000 指令同构拼接单元）；⑥23 实例 "
                   "panic-recover 全族（B12-D 7+本批 16：共享 14+func1 守卫 2，同箱 0x1af1c60）；"
                   "⑦EV-P06-021 补引：服务侧 preReportUse（dff2e0）与 B2 中间件侧 PreReportUse "
                   "401 族跨批对照；⑧ISSUE-P06-051（messagesDataMask 死存储：[]any 分支 Replace@"
                   "0xe1f6f2 结果无 mapassign 消费、string 分支写回对照；多分片消息 text 不脱敏；"
                   "P07 复刻须如实或登记差异）/ISSUE-P06-052（trace goroutine 出参竞争嫌疑："
                   "0 处同步原语、捕获指针读写对撞 [RSP+0x8b8..]；静态不可定案，P10 隔离动态验证）"
                   "均 OPEN；⑨P10 候选清单随 checkpoint/manifest notes 维护；⑩EV 口径：E5 49/"
                   "E3 29/E2 15/E4 1 机械提取+C 组 33 族级同文 role 拼接+dff2e0 限定后缀 "
                   "VERIFIED（映射留 P07）+4 OPEN 子项披露"])
    assert_cols(new_bt, 16, "batch_tasks(new)")

    # ---- project_tasks P06-B13 ----
    new_pt.append([TASK, "P06",
                   "P06-B13 MOD-033 chat_service 全模块语义分析（五组并行 94 函数：A 主链路 4+B "
                   "参数/计费/trace 9+C 编排六核 33+D 评测分发/敏感审核 21+E 服务装配/处置 27）",
                   "P06-B12 复审通过后按 checkpoint 计划启动：MOD-033 全模块 94 函数一批完成；"
                   "92/94 反编译成功（2 FAILED asm-first）；外部复审 PASS-WITH-NOTES 三 P2 闭环",
                   "P06-B12", "", "COMPLETED", "AI", BATCH,
                   "ghidra_proj/export_p06_b13_a.log;ghidra_proj/export_p06_b13_b.log;ghidra_proj/export_p06_b13_c.log;ghidra_proj/export_p06_b13_d.log;ghidra_proj/export_p06_b13_e.log;analysis/disassembly/db v1.2(ART-P04-009 call_edges 钉扎);analysis/metadata/gin_core_interface_methods.json(ART-P06-094);B2..B12 批次报告",
                   f"{SCRIPT_REL};automation/validators/p06_registry_validation.json;analysis/function_reports/FUNC-0xdf4ac0..FUNC-0xe2ab60;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "94/94 反编译口径如实（92 OK+2 FAILED asm-first）；3619 条直呼 rel32 全量自证=="
                   "DB 边（最终盘面 E/E/D/D 组界 A737/B720/C964/D777/E421；L1 字节重算+L2 与冻结 "
                   "DB CALL_DIRECT/DIRECT 逐调用点双向集合相等，--verify 可复跑）；外部复审 "
                   "PASS-WITH-NOTES 三 P2 闭环（dff2e0 30102 expire/e19380 PARTIAL 补齐/e07040 "
                   "S8e 45B）；91 全量 F06+3 条件 F06 口径；ISSUE-P06-051/052 新建 OPEN；"
                   "94 全量程序化核验；双轨状态 F06+R01 落表",
                   T, T,
                   "①重叠四目录归属裁决 E/E/D/D+json 归属注记；②CALL 权威总数勘误：3631 系组值加总"
                   "笔误（实加=3619）+C978/D763 未随 e2a920/e2aa40 调整→盘面组界 C964/D777；③调用"
                   "方向实证 Completions→doProcessQuestion*→processMain；④trace 入边勘误（55 全 "
                   "chat_service/中间件 func1 0 直接入边，B2–B12 叙述修正）；⑤PARTIAL 三区间落档；"
                   "⑥23 实例 panic-recover 全族（B12-D 7+本批 16）；⑦EV-P06-021 补引；⑧主链路双巨核"
                   "段表（processMain 4712 S1..S12/processMainNotStream 2401）+六核同构矩阵+敏感词族"
                   "矩阵；⑨EV-P06-278..371（94 函数逐函数一条，登记前空闲号断言）；function_progress "
                   "94 行 F06+R01；ART-P02-002 v17 重登记；module_tasks 94/94 IN_PROGRESS 待复审；"
                   "关联字段回填 188 文件（94×metadata.json/evidence.json：session_id/artifact_ids/"
                   "registered_evidence_ids/created_at）"])
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- issue_tracker ISSUE-P06-051/052 (OPEN) ----
    _art051 = ";".join(art_id(next(i for i, f in enumerate(FUNCS) if f[0] == fid), 2)
                       for fid in ISSUE_051_FUNCS)
    _art052 = ";".join(art_id(next(i for i, f in enumerate(FUNCS) if f[0] == fid), 2)
                       for fid in ISSUE_052_FUNCS)
    new_it.append(["ISSUE-P06-051", "BEHAVIORAL_DEFECT",
                   "messagesDataMask 死存储：多分片消息 text 分支脱敏结果未写回（[]any 分支 "
                   "Replace 结果无 mapassign 消费）",
                   "原程序行为发现（复审确认，非分析缺陷，不阻塞本批登记）。FUNC-0xe1f340 "
                   "messagesDataMask：Content 为 string 时 strings.Replace 脱敏结果写回 map"
                   "（对照分支）；Content 为 []any 多分片时 0xe1f6f2 CALL strings.Replace 的结果"
                   "无后续 mapassign 消费（死存储）——多分片消息的 \"text\" 分片不脱敏（下游 "
                   "FUNC-0xe02ae0 processSensitiveInput 经 getSplitMessages 多分片路径）。"
                   "P07 复刻须如实恢复该行为或登记差异",
                   ";".join(ISSUE_051_FUNCS), MODULE, "P2_HIGH", "MEDIUM", "OPEN",
                   SESSION, "",
                   "P07 重建如实复刻（含死存储行为）并在 source_mapping 留 ISSUE 引用；或按用户"
                   "决策登记行为差异；P10 可选注入多分片敏感消息对照脱敏输出（合成数据，隔离环境）",
                   "", _art051, T, T, ""])
    new_it.append(["ISSUE-P06-052", "SUSPECTED_DEFECT/CONCURRENCY",
                   "getCompletionTraceLogData 异步 safe-review goroutine 出参竞争嫌疑"
                   "（0 同步原语、捕获指针读写对撞）",
                   "静态嫌疑（复审裁定真嫌疑，静态不可定案）。FUNC-0xe19380 "
                   "getCompletionTraceLogData 派发 FUNC-0xe1cf60 func1（safe-review goroutine）："
                   "0 处同步原语（无 chanrecv/chansend/mutex），goroutine 捕获指针与父流程读写对撞"
                   "（[RSP+0x8b8..] 槽位族）；实际后果取决于时序，静态证据不足以定案",
                   ";".join(ISSUE_052_FUNCS), MODULE, "P2_HIGH", "MEDIUM", "OPEN",
                   SESSION, "",
                   "P10 隔离动态验证：双 goroutine 时序矩阵复现竞争窗口（捕获指针槽位已钉扎），"
                   "合成 trace 数据+模拟服务，禁真实外呼、不连生产；P07 重建时按判定结果恢复同步"
                   "语义并在 analysis 留 ISSUE 引用",
                   "", _art052, T, T, ""])
    assert_cols(new_it, 17, "issue_tracker(new)")

    # ---- session_history S-20261127-008 ----
    new_sh.append([SESSION, "2026-11-28",
                   "P06-B13 MOD-033 chat_service 全模块语义分析（五组并行 94 函数：A 主链路 4+B "
                   "参数/计费/trace 9+C 编排六核 33+D 评测分发/敏感审核 21+E 服务装配/处置 27；"
                   "业务分母 94 全覆盖）",
                   "P06", BATCH, ";".join(f[0] for f in FUNCS),
                   "P06-B12 复审通过后启动 MOD-033 全模块批：94 函数五组并行（A 4/B 9/C 33/"
                   "D 21/E 27）。92/94 反编译成功（2 FAILED asm-first：e19380/e16380，exporter "
                   "marker 口径沿 e46ea0 先例）；3619 条直呼 rel32 两层自证==DB 边（L1 逐条字节"
                   "重算+L2 与冻结 DB CALL_DIRECT/DIRECT 逐调用点双向集合相等，最终盘面 E/E/D/D "
                   "组界 A737/B720/C964/D777/E421 断言，--verify 可复跑）；重叠四目录归属裁决"
                   "（json 注记，metadata 原样）+CALL 权威总数勘误（任务口径 3631 系组值加总笔误/"
                   "C978+D763 未随归属调整）；主链路双巨核段表（processMain 4712+"
                   "processMainNotStream 2401）+六核同构矩阵（2134/2123/1044/937/888/785）+敏感词"
                   "族矩阵（问题/答案×流式/非流式四对+逐片协程族）；外部复审 PASS-WITH-NOTES 三 P2 "
                   "闭环（dff2e0 30102 expire/e19380 PARTIAL 条目补齐/e07040 S8e 兜底答案 45B）；"
                   "跨批勘误：调用方向实证 Completions→doProcessQuestion*→processMain+trace 入边 "
                   "55 全 chat_service/中间件 func1 0 直接入边（B2–B12 叙述修正）；PARTIAL 增补三"
                   "区间+23 实例 panic-recover 全族（B12-D 7+本批 16）+EV-P06-021 补引；"
                   "ISSUE-P06-051（messagesDataMask 死存储）/ISSUE-P06-052（trace goroutine 出参"
                   "竞争嫌疑）新建 OPEN（不阻塞登记）；P10 候选清单随 checkpoint notes 维护。落登记："
                   "ART-P06-1423..1892+1893 脚本；EV-P06-278..371（双 schema 67+27 归一化机械提取："
                   "E5 49/E3 29/E2 15/E4 1，C 组 33 族级同文 role 拼接）；function_progress 94 行 "
                   "F06+R01（3 行条件口径）；module_tasks 94/94 IN_PROGRESS 待复审；036 v42 快照；"
                   "关联字段回填 188 文件。演练：--test-refusal 双场景+--test-rollback 两轮+一次性"
                   "守卫重跑拒绝",
                   f"{SCRIPT_REL};ghidra_proj/export_p06_b13_a.log;ghidra_proj/export_p06_b13_b.log;ghidra_proj/export_p06_b13_c.log;ghidra_proj/export_p06_b13_d.log;ghidra_proj/export_p06_b13_e.log;analysis/function_reports/FUNC-0xdf4ac0..FUNC-0xe2ab60;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "94", "1",
                   "新增 ISSUE-P06-051（messagesDataMask 死存储 BEHAVIORAL_DEFECT，OPEN，P2_HIGH/"
                   "MEDIUM）与 ISSUE-P06-052（getCompletionTraceLogData goroutine 出参竞争嫌疑 "
                   "SUSPECTED_DEFECT/CONCURRENCY，OPEN，P2_HIGH/MEDIUM，均 P10 候选）；既有 "
                   "ISSUE-P06-050 保持 OPEN",
                   f"{ROOT}/tracking/session/session_checkpoint.json",
                   "P06-B13 待外部复审（通过后 MOD-033 94/94 收官；随后 P0 小模块收尾批："
                   "MOD-001/002/005/010/039 共 20 函数；P10 候选清单随 notes 维护）",
                   "复现命令：python3 automation/scripts/p06_b13_register.py --self-test、"
                   "--verify 与 --test-no-post-envelope-exit（应 PASS）；--test-refusal 与 "
                   "--test-rollback（主检出，依赖 git 历史 " + BASE_COMMIT[:7] + "，应 PASS）；"
                   "git archive HEAD 干净副本运行验证器应 PASS；Ghidra 导出命令与日志见 "
                   "ghidra_proj/export_p06_b13_{a,b,c,d,e}.log；本提交以 GIT_*_DATE 定点使记录"
                   "时间==提交时间；CALL 权威总数勘误：A737/B720/C964/D777/E421 实加=3619（任务"
                   "口径「3631」系加总笔误，L1+L2 双源证实）；SHA 见 git log"])
    assert_cols(new_sh, 14, "session_history(new)")

    # ---- checkpoint / manifest ----
    new_c["status"] = "P06_IN_PROGRESS"
    new_c["current_phase"] = "P06_IN_PROGRESS"
    new_c["last_session_id"] = SESSION
    new_c["last_completed_task_id"] = TASK
    new_c["current_batch_id"] = BATCH
    new_c["current_module_id"] = MODULE
    new_c["pending_task_ids"] = []
    new_c["open_issue_ids"] = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052"]
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = ("P06-B13 待外部复审（通过后 MOD-033 94/94 收官；随后 P0 小模块"
                                  "收尾批：MOD-001/002/005/010/039 共 20 函数；P10 候选清单随 "
                                  "notes 维护）")
    new_c["notes"] = (_ck0.get("notes", "") +
     f" P06-B13（{SESSION}，2026-11-28）：MOD-033 chat_service 全模块 94 函数完成（五组并行：A 主链路 "
     f"4/B 参数计费 trace 9/C 编排六核 33/D 评测分发敏感审核 21/E 服务装配处置 27）——92/94 反编译成功"
     f"（2 FAILED asm-first：e19380/e16380，exporter marker 口径沿 e46ea0 先例）；3619 条直呼 rel32 两层"
     f"自证==DB 边（L1 字节重算+L2 逐调用点双向集合相等）；重叠四目录归属裁决（e11900/e25400/e2a920/"
     f"e2aa40 最终盘面 E/E/D/D，json 归属注记，metadata 原样）+CALL 权威总数勘误（任务口径 A737/B720/"
     f"C978/D763/E421=3631 系组值加总笔误——实加=3619，且 C978/D763 未随 e2a920/e2aa40（各 7 条）归属"
     f"调整，盘面组界=A737/B720/C964/D777/E421，L1+L2 双源证实）；外部复审 PASS-WITH-NOTES：全量 "
     f"multiset 94/94 零失配、91 全量 F06+3 条件 F06（2 FAILED asm-first+1 PARTIAL 尾区，结论与证据等级"
     f"如实区分）、三 P2 单格修正闭环（dff2e0 30102 文案 expire/e19380 PARTIAL 条目补齐/e07040 S8e 兜底"
     f"答案 45B）；跨批勘误：调用方向实证 Completions→doProcessQuestion*→processMain、trace 入边 55 全 "
     f"chat_service/中间件 func1 0 直接入边（B2–B12 叙述修正）；主链路双巨核段表（processMain 4712/"
     f"processMainNotStream 2401）+六核同构矩阵（2134/2123/1044/937/888/785）+敏感词族矩阵（问题/答案×"
     f"流式/非流式）；PARTIAL 增补三区间（e19380 0xe1b284 起/e16380 三段/e25f60 尾区 0xe26d2f-0xe29801）；"
     f"23 实例 panic-recover 全族（B12-D 7+本批 16，同箱 0x1af1c60）；EV-P06-021 补引（服务侧 preReportUse "
     f"对照 B2 中间件侧 PreReportUse 401 族）；ISSUE-P06-051 新建 OPEN（messagesDataMask 死存储：[]any "
     f"分支 Replace@0xe1f6f2 结果无 mapassign 消费、string 分支写回对照，多分片消息 text 不脱敏；P07 复刻"
     f"须如实或登记差异）；ISSUE-P06-052 新建 OPEN（getCompletionTraceLogData goroutine 出参竞争嫌疑："
     f"0 处同步原语、捕获指针读写对撞 [RSP+0x8b8..]，静态不可定案，P10 隔离动态验证）；既有 ISSUE-P06-050 "
     f"（WSR 竞争）保持 OPEN；P10 候选清单（随 notes 维护）：既有 getUrlContent/getRetrievalResult 网络面"
     f"（SSRF/提示注入，禁真实外呼）、io.ReadAll err 丢弃（e92e00）、10113 生产点缺失（e89980）、Proxy 空"
     f"放行、StyleTransfer GetKeyInfo-err 不阻断、WSR 竞争（050）+本批新增 死存储（051）、goroutine 竞争"
     f"（052）、rand 伪延迟窗（e00e00 敏感拒绝 0-2s）、白名单模拟打字流（dffe60 0-6s）；ART-P06-1423..1893/"
     f"EV-P06-278..371；关联字段回填 188 文件；MOD-033 94/94 待外部复审宣告；ART-P02-002 v17。036 v42 快照"
     f"同步。B13 待外部复审。")

    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B13 ({SESSION}, 2026-11-28): MOD-033 chat_service complete - 94 functions in five "
     f"groups (A 4 main chain, B 9 param/billing/trace, C 33 six orchestration cores + goroutine "
     f"family, D 21 evaluate dispatch / sensitive review, E 27 service assembly / handling). "
     f"92/94 decompiled OK; 2 FAILED (getCompletionTraceLogData/getModelParam) analyzed asm-first "
     f"along the e46ea0 precedent with exporter marker pseudocode artifacts pinned and asserted. "
     f"External review PASS-WITH-NOTES: full multiset 94/94 zero mismatch; row verdict 91 full F06 "
     f"+ 3 conditional F06 (2 FAILED asm-first + appendBufferData tail PARTIAL), conclusions and "
     f"evidence grades kept distinct; three P2 single-cell fixes closed (dff2e0 errno 30102 wording "
     f"expire, e19380 PARTIAL entry completion, e07040 S8e fallback answer 45B). All 3619 direct "
     f"rel32 calls two-layer verified: L1 byte-recompute == displayed target and L2 per-callsite "
     f"bidirectional exact-set equality against the frozen DB CALL_DIRECT/DIRECT rows (call_edges "
     f"ART-P04-009, sha-pinned before read). Ownership adjudication of the four overlapping "
     f"directories (final board E/E/D/D, json-level note, metadata as delivered) and the CALL "
     f"total correction recorded: the circulated A737/B720/C978/D763/E421=3631 sums to 3619 "
     f"(addition slip, same failure mode as B12's 1965) and its C978/D763 did not move "
     f"e2a920/e2aa40 (7+7 calls) with their ownership — the board totals are A737/B720/C964/D777/"
     f"E421 = 3619, L1+L2 confirmed. Cross-batch corrections: call direction proven as "
     f"Completions -> doProcessQuestion* -> processMain; trace in-edges 55 all chat_service / "
     f"middleware func1 0 direct (B2-B12 narrative fix). Dual mega-core segment tables "
     f"(processMain 4712 / processMainNotStream 2401), six-core isomorphism matrix "
     f"(2134/2123/1044/937/888/785), sensitive-word family matrix (question/answer x "
     f"stream/non-stream). PARTIAL regions recorded (e19380 from 0xe1b284, e16380 three segments, "
     f"e25f60 tail 0xe26d2f-0xe29801); 23-instance panic-recover log-defer family (B12-D 7 + this "
     f"batch 16, same string box 0x1af1c60); EV-P06-021 cross-cited (service-side preReportUse vs "
     f"the B2 middleware-side PreReportUse 401 family). New OPEN issues (behavior discoveries, do "
     f"not block registration): ISSUE-P06-051 messagesDataMask dead store ([]any branch Replace "
     f"result at 0xe1f6f2 has no mapassign consumer, string branch writes back — multi-part "
     f"messages' text chunks unmasked; P07 must reproduce faithfully or register a deviation); "
     f"ISSUE-P06-052 getCompletionTraceLogData goroutine output-parameter race suspicion (0 sync "
     f"primitives, captured-pointer collision [RSP+0x8b8..], statically undecided, P10 isolation). "
     f"ISSUE-P06-050 (WSR race) remains OPEN. P10 candidate list (checkpoint notes): carry-overs "
     f"(getUrlContent/getRetrievalResult network surface SSRF/prompt-injection no real outbound, "
     f"io.ReadAll err discard e92e00, 10113 production site missing e89980, Proxy empty passthrough, "
     f"StyleTransfer GetKeyInfo-err, WSR race 050) plus new (dead store 051, goroutine race 052, "
     f"rand pseudo-delay window e00e00 0-2s, whitelist simulated typing stream dffe60 0-6s). "
     f"ART-P06-1423..1892 + 1893 carrier; EV-P06-278..371 (dual delivered schema entries 67 / "
     f"claims 27 normalized mechanically; E5 49 / E3 29 / E2 15 / E4 1; C-group 33 family-level "
     f"claim role-prefixed; OPEN sub-items and the dff2e0 VERIFIED(映射留 P07) suffix disclosed); "
     f"188 report files session/artifact-id backfilled; MOD-033 progress 94/94 — module completion "
     f"pending external review and user declaration. ART-P02-002 v17. 036 snapshot v42. "
     f"P06-B13 awaits external review.")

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
        assert r[10] == "41", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "42"
        r[11] = T
        r[12] = SESSION
        r[13] = ("VAL-P06-002 验证记录（v42：P06-B13 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        fp_row = new_ar[byid2["ART-P02-002"]]
        assert fp_row[10] == "16", fp_row[10]
        fp_row[8] = str(os.path.getsize(fp_path))
        fp_row[9] = sha256(fp_path)
        fp_row[10] = "17"
        fp_row[11] = T
        fp_row[12] = SESSION
        fp_row[13] = fp_row[13] + ("；v17（P06-B13/S-20261127-008）：94 行全模块批（A 主链路 4+B 参数/计费/"
                                   "trace 9+C 编排六核 33+D 评测分发/敏感审核 21+E 服务装配/处置 27）升至 "
                                   "F06_SEMANTIC_ANALYZED/R01_SOURCE_IDENTIFIED（3 行条件口径：2 FAILED "
                                   "asm-first+1 PARTIAL 尾区），MOD-033 94/94，sha/size 随写入重算")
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
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b13gate-"), "gate.json")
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
    print(f"OK P06-B13 records written with anchor {T}")
    print(f"  470 report artifacts ART-P06-{ART_BASE}..{ART_BASE + 469} + "
          f"{art_id(len(FUNCS), 0)} carrier; EV-P06-{EV_BASE}..{EV_BASE + 93}; "
          f"registry rows_total={final_rows}")
    print(f"  function_progress 94 rows F06+R01 (3 conditional); module_tasks MOD-033 94/94 "
          f"IN_PROGRESS; batch_tasks/project_tasks {TASK}; session_history {SESSION}; "
          f"issue_tracker ISSUE-P06-051/052 OPEN (050 kept); "
          f"VAL-P06-002 executed_at={T}; 036 snapshot v42 (gate-validated, 0 drift); "
          f"188 report files backfilled (94x metadata.json/evidence.json)")


if __name__ == "__main__":
    main()
