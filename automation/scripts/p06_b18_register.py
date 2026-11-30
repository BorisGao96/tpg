#!/usr/bin/env python3
"""P06-B18 registration: six-module multi-module batch (B14 precedent)
MOD-003 app/internal/pkg/cache 27 + MOD-008 app/internal/pkg/log 8 +
MOD-007 app/internal/pkg/kafka_reporter 5 + MOD-004 app/internal/pkg/config 1
+ MOD-009 app/internal/pkg/util 1 + MOD-012 app/internal/web/code 2 = 44
functions of full semantic analysis (F06 + R01), delivered in three export
groups (Ghidra 12.2): export_p06_b18_a.log 27 (MOD-003) / b 13 (MOD-008 +
MOD-007) / c 4 (MOD-004 + MOD-009 + MOD-012). Three functions carry the
THIRD_PARTY category as delivered (FUNC-0xd1c4a0 / FUNC-0xd1c4c0 /
FUNC-0xd1c4e0, the closures logger.go:56/145/139 inside MOD-008): they are
analyzed and registered normally and COUNT toward the module analyzed figure
— unlike the B17 GENERATED type:.eq wrapper (kept outside the business
denominator per the MOD-011 precedent), the registered caliber here is the
function_master actuals (analyzed lands at 27/1/5/8/1/2 per the main-session
instruction). MOD-008 carries a registered-count discrepancy: module_tasks
related=5 while function_master carries 8 — the function_master caliber
governs (analyzed lands 8), the related figure is NOT touched, and both
calibers are stated in the module_tasks note (the MOD-006/MOD-022
precedent). Per the B15-R1 external-review wording discipline, NO
cross-function family summary is preset in any module/batch/EV template
text: module-level notes carry only neutral, mechanically derived facts
(path, file composition by DWARF decl_file redis.go 27 / config.go 1 /
reporter.go 5 / log.go 5 + logger.go 3 / common.go 1 / code.go 2;
instruction span 2-223; slot-size span 32-1344 B per
function_master.function_size), and per-function semantics live in the
per-function deliverables.

End-caliber note (NO erratum, direct-equal asserted — the B16/B17 caliber):
the authoritative funcs_full.tsv `end_excl` column is already the TRUE
asm-measured exclusive end (main session computed it from the last
instruction; unlike B15 there is no +1 read-time calibration — CALIB-style
algebra is gone and the script asserts, for every function, asm_end ==
TSV_end and metadata_end == asm_end DIRECTLY). Verified over all 44
delivered asm files at build time (44/44 direct-equal; slot adjacency
44/44). The Ghidra listing header comment still labels body_end(excl) at
the old -1-byte caliber — header labels are not adopted, per the
B14/B15/B16 precedent ("Ghidra 导出头 body_end 恒 -1 字节，头标签未采信").

Two-topic session record: this session also records (session_history /
checkpoint / manifest, same text family) the P06-B16-R2 + P06-B17 external
review PASS — B16-R2's registration condition closed (ART-P06-2832/2833
back-registered, 036 v51 2911-row 0-drift snapshot, VAL-P06-002 following
v51); B17's analysis delivery passed with three attention directives — and
the ISSUE-P06-056 P10 gate constraint: the external review MANDATES that no
dynamic verification involving real upstreams may run until credential
rotation + config migration remediation is complete. The constraint is
APPENDED to the OPEN ISSUE-P06-056 row's proposed_solution field (the
17-column issue schema has no separate notes column; no other field of the
row and no other row of the table is touched — the other 99 rows remain
byte-identical), and the checkpoint's P10 candidate-list area carries the
same gate. MOD-009 dependency-closure note (session/checkpoint notes):
util.ContextIsNil (FUNC-0xd174c0) reaches F06 in this batch — B15's MOD-006
intid 88-function family had only recorded its call contract as an external
dependency; the dependency chain closes here. B18 formally registers ONE new
issue (B12 precedent): ISSUE-P06-059 BEHAVIORAL_DEFECT/DATA_RACE_SUSPECT —
log.New's (FUNC-0xd1c0c0) double-checked-lock cache reads the Go map without
holding the mutex (mapaccess2_faststr @0xd1c16f outside the lock vs
mapassign_faststr @0xd1c329 under it; mlog map @0x2262390 / mutex @0x2299110
— coordinates mechanically re-verified in the delivered asm at build time),
a concurrency suspect because Go map read access is unlocked and the
request-path callers are concurrently reachable (P2_HIGH/MEDIUM, disposition
= P10 concurrent timing-matrix verification following the ISSUE-050 record
shape + fix direction sync.Once or read-side locking). One source-text
erratum pair stays at REPORT level only (B17 precedent, no issue row):
ZRangeWithScores (FUNC-0xa5ea00) reuses the ZIncrBy string @0x1109c48 and
TTL (FUNC-0xa5ec20) reuses the Get string @0x1104a41 — recorded in the
checkpoint notes' B18 summary (P07 reconstruction must reproduce the
original strings faithfully). The checkpoint's open list lands
[050,051,052,055,056,057,058,059] (order-preserving append); the
PRE-REGISTRATION precondition open list stays [050,051,052,055,056,057,058].

Registration ranges (verified free before hard-coding): artifacts
ART-P06-2834..3053 (44 x 5) + carrier ART-P06-3054 (registry tail verified
ART-P06-2833 — the B16-R2 script row); evidence EV-P06-558..601 (44; tail
verified EV-P06-557). Registry grows 2911 -> 3132; 036 v51 -> v52;
ART-P02-002 v21 -> v22.

Resident verification (re-runnable via --verify): L1 — per function,
metadata entry/end/instruction_count re-derived from the asm (last-instruction
exclusive end == TSV end column DIRECTLY, no +1), body == end-entry, slot
caliber re-derived from function_master adjacency and declared in
size_caliber_note, the three read-only file pins == disk, export-log letter ==
delivered log; L2 — every E8 rel32 target recomputes byte-exactly and the
per-callsite set bidirectionally equals the frozen DB CALL_DIRECT/DIRECT rows
(call_edges ART-P04-009, sha-pinned before read); totals asserted from the
DB-derived values pinned at build time: rel32 229 = a 114 + b 84 + c 31
(40/44 functions carry at least one direct rel32 call; the four
zero-direct-call functions FUNC-0xa5e200 / FUNC-0xd1c4a0 / FUNC-0xd1c4c0 /
FUNC-0xd1c4e0 are registered as-is). B18 has NO uniform-family target census
(unlike B15's per-function census) — per-function rel32 callsite/target
exact-set equality against the DB is the whole L2 contract (B17 caliber).
The R1 EV-confidence resident guard (EV row confidence column ==
schema-derived confidence, no-default) carries over.

--check-deliverables (read-only): per function, the five report files,
session_id null on metadata/evidence, JSON parseable, metadata key fields
(entry == TSV column 3, end == TSV column 4 DIRECTLY — no +1, ninstr/
dwarf_source/module/batch == input — the dwarf_source consistency check is
exactly this comparison, no separate decl-file verdict —, decompile OK,
body == end-entry, slot-caliber note, a non-empty role field (EV-note
derivation input), files pin == disk, inputs.export_log), evidence entries
non-empty with level in {E1..E5} and confidence in {A, B, 未提供}. Missing
files are reported, not a failure (the parallel analysis groups may still be
delivering); a schema problem in a DELIVERED file is a failure (exit 1).
Production mode runs the same function pre-envelope and refuses on any
finding.

Discipline (P06-B2-R1/R2/R3 + B3..B17 lineage, unchanged): ONE-SHOT guard
over six record classes + preconditions (checkpoint at the P06-B16-R2 state:
last_completed_task_id=P06-B16-R2, last_session_id=S-20261130-009,
current_batch_id=P06-B16-R2, open==[050,051,052,055,056,057,058],
pending/blocked empty; 036 v51 == 2911 rows 0 drift, ART-P02-002 v21,
registry rows 2911 tail ART-P06-2833, EV rows 593 tail EV-P06-557, snapshot
rows_total 2911; module_tasks six rows NOT_STARTED/analyzed 0 with related
27/1/5/5/1/2; VR VAL-P03-002 exactly 1 row at 2026-11-30T04:35:34Z; VR
VAL-P06-002 executed_at == the v51 snapshot executed_at — the coupled
state); pre-write refusal on backfill targets (any metadata.json/evidence.json
already carrying session_id -> refuse) and on missing delivered files; one
transactional envelope (snapshot gate INSIDE; final gate the sole success
confirmation INSIDE; BaseException rollback restores pre-run bytes of every
touched file); --test-refusal (four scenarios: pre-seeded P06-B18 batch row
/ pre-backfilled metadata target / pre-appended ISSUE-P06-056 constraint
marker / pre-seeded ISSUE-P06-059 issue row) / --test-rollback (isolated
tree = git archive 434036f + version-pinned overlay 035/046 + THIS script +
the 44 report dirs copied from disk where delivered and drill-synthesized
where not; the clean round MUST end with the drill tree's own --verify
PASS — the B15-R1 lesson) / --self-test (production assert_cols
negative+positive, DB cross-check positive control on real FUNC-0xa5ed20
bytes + four negatives, confidence-transparency negatives, status vocabulary
three-values-pass / bare-PARTIAL-refused, claim uniqueness, six-module
module_tasks row construction, ISSUE-056 constraint append positive/negative,
ISSUE-059 row construction positive/negative) / --test-no-post-envelope-exit;
all record timestamps == the pinned commit anchor (argv[1]).

Usage: p06_b18_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --check-deliverables |
            --test-no-post-envelope-exit | --test-refusal | --test-rollback |
            --inject-final-gate (test-only)
"""
import csv, gzip, hashlib, json, os, re, shutil, subprocess, sys, tempfile
from collections import Counter
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261130-010"
BATCH = "P06-B18"
TASK = "P06-B18"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
# (fid, full name, entry, end exclusive per funcs_full.tsv == TRUE asm-measured
#  exclusive end (direct, NO calibration), ninstr, dwarf_source, module_id,
#  code_category, delivered export log) — funcs_full.tsv verbatim COLUMN ORDER
#  (module_id at index 6 BEFORE code_category at index 7 per the B18 TSV),
#  9 columns.
FUNCS = [
    ("FUNC-0xa5dc60", "app/internal/pkg/cache.New", "0xa5dc60", "0xa5ddca", 84, "redis.go:62", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5dde0", "app/internal/pkg/cache.redisConnect", "0xa5dde0", "0xa5df2f", 76, "redis.go:81", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5df40", "app/internal/pkg/cache.(*cacheRepo).Set", "0xa5df40", "0xa5e088", 70, "redis.go:109", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5e0a0", "app/internal/pkg/cache.(*cacheRepo).SetNX", "0xa5e0a0", "0xa5e1ee", 70, "redis.go:118", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5e200", "app/internal/pkg/cache.(*cacheRepo).Client", "0xa5e200", "0xa5e205", 2, "redis.go:126", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5e220", "app/internal/pkg/cache.(*cacheRepo).Get", "0xa5e220", "0xa5e34e", 71, "redis.go:131", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5e360", "app/internal/pkg/cache.(*cacheRepo).ZAdd", "0xa5e360", "0xa5e488", 66, "redis.go:140", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5e4a0", "app/internal/pkg/cache.(*cacheRepo).ZRem", "0xa5e4a0", "0xa5e5b5", 62, "redis.go:147", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5e5c0", "app/internal/pkg/cache.(*cacheRepo).ZCard", "0xa5e5c0", "0xa5e6bd", 58, "redis.go:154", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5e6c0", "app/internal/pkg/cache.(*cacheRepo).ZRemRangeByRank", "0xa5e6c0", "0xa5e7b7", 58, "redis.go:162", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5e7c0", "app/internal/pkg/cache.(*cacheRepo).ZScore", "0xa5e7c0", "0xa5e8c5", 60, "redis.go:169", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5e8e0", "app/internal/pkg/cache.(*cacheRepo).ZIncrBy", "0xa5e8e0", "0xa5e9f8", 63, "redis.go:177", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5ea00", "app/internal/pkg/cache.(*cacheRepo).ZRangeWithScores", "0xa5ea00", "0xa5ec0b", 95, "redis.go:185", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5ec20", "app/internal/pkg/cache.(*cacheRepo).TTL", "0xa5ec20", "0xa5ed0e", 56, "redis.go:194", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5ed20", "app/internal/pkg/cache.(*cacheRepo).Expire", "0xa5ed20", "0xa5ed9b", 31, "redis.go:204", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5eda0", "app/internal/pkg/cache.(*cacheRepo).ExpireAt", "0xa5eda0", "0xa5ee35", 36, "redis.go:210", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5ee40", "app/internal/pkg/cache.(*cacheRepo).Exists", "0xa5ee40", "0xa5eec6", 35, "redis.go:215", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5eee0", "app/internal/pkg/cache.(*cacheRepo).Del", "0xa5eee0", "0xa5f119", 104, "redis.go:223", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5f120", "app/internal/pkg/cache.(*cacheRepo).Del.func1", "0xa5f120", "0xa5f28b", 85, "redis.go:226", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5f2a0", "app/internal/pkg/cache.(*cacheRepo).Incr", "0xa5f2a0", "0xa5f48b", 88, "redis.go:248", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5f4a0", "app/internal/pkg/cache.(*cacheRepo).Incr.func1", "0xa5f4a0", "0xa5f60b", 85, "redis.go:251", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5f620", "app/internal/pkg/cache.(*cacheRepo).IncrBy", "0xa5f620", "0xa5f82d", 94, "redis.go:268", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5f840", "app/internal/pkg/cache.(*cacheRepo).IncrBy.func1", "0xa5f840", "0xa5f9ab", 85, "redis.go:271", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5f9c0", "app/internal/pkg/cache.(*cacheRepo).HSet", "0xa5f9c0", "0xa5fa55", 36, "redis.go:288", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5fa60", "app/internal/pkg/cache.(*cacheRepo).HGet", "0xa5fa60", "0xa5faec", 34, "redis.go:293", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5fb00", "app/internal/pkg/cache.(*cacheRepo).HGetAll", "0xa5fb00", "0xa5fb62", 25, "redis.go:298", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xa5fb80", "app/internal/pkg/cache.(*cacheRepo).Close", "0xa5fb80", "0xa5fc55", 57, "redis.go:304", "MOD-003", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_a.log"),
    ("FUNC-0xd17160", "app/internal/pkg/config.GetCnf", "0xd17160", "0xd174ab", 180, "config.go:27", "MOD-004", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_c.log"),
    ("FUNC-0xd174c0", "app/internal/pkg/util.ContextIsNil", "0xd174c0", "0xd175ec", 93, "common.go:10", "MOD-009", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_c.log"),
    ("FUNC-0xd17600", "app/internal/web/code.init", "0xd17600", "0xd17618", 9, "code.go:508", "MOD-012", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_c.log"),
    ("FUNC-0xd17620", "app/internal/web/code.map.init.0", "0xd17620", "0xd1770e", 56, "code.go:508", "MOD-012", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_c.log"),
    ("FUNC-0xd1b960", "app/internal/pkg/log.NewLogger", "0xd1b960", "0xd1be8a", 223, "log.go:16", "MOD-008", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_b.log"),
    ("FUNC-0xd1bea0", "app/internal/pkg/log.Error", "0xd1bea0", "0xd1c0aa", 91, "log.go:61", "MOD-008", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_b.log"),
    ("FUNC-0xd1c0c0", "app/internal/pkg/log.New", "0xd1c0c0", "0xd1c3e7", 152, "log.go:84", "MOD-008", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_b.log"),
    ("FUNC-0xd1c400", "app/internal/pkg/log.New.func4", "0xd1c400", "0xd1c443", 21, "log.go:97", "MOD-008", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_b.log"),
    ("FUNC-0xd1c460", "app/internal/pkg/log.init", "0xd1c460", "0xd1c49b", 16, "log.go:79", "MOD-008", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_b.log"),
    ("FUNC-0xd1c4a0", "app/internal/pkg/log.New.WithInfoLevel.func1", "0xd1c4a0", "0xd1c4a4", 2, "logger.go:56", "MOD-008", "THIRD_PARTY", "ghidra_proj/export_p06_b18_b.log"),
    ("FUNC-0xd1c4c0", "app/internal/pkg/log.New.WithDisableGlobalLogger.func2", "0xd1c4c0", "0xd1c4c5", 2, "logger.go:145", "MOD-008", "THIRD_PARTY", "ghidra_proj/export_p06_b18_b.log"),
    ("FUNC-0xd1c4e0", "app/internal/pkg/log.New.WithDisableConsole.func3", "0xd1c4e0", "0xd1c4e5", 2, "logger.go:139", "MOD-008", "THIRD_PARTY", "ghidra_proj/export_p06_b18_b.log"),
    ("FUNC-0xdf16c0", "app/internal/pkg/kafka_reporter.getWriter", "0xdf16c0", "0xdf1702", 19, "reporter.go:18", "MOD-007", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_b.log"),
    ("FUNC-0xdf1720", "app/internal/pkg/kafka_reporter.ReportAgentTools", "0xdf1720", "0xdf17b9", 36, "reporter.go:29", "MOD-007", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_b.log"),
    ("FUNC-0xdf17c0", "app/internal/pkg/kafka_reporter.ReportAgentTools.func1", "0xdf17c0", "0xdf1a2a", 119, "reporter.go:30", "MOD-007", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_b.log"),
    ("FUNC-0xdf1a40", "app/internal/pkg/kafka_reporter.ReportAgentTools.func1.1", "0xdf1a40", "0xdf1b15", 48, "reporter.go:31", "MOD-007", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_b.log"),
    ("FUNC-0xdf1b20", "app/internal/pkg/kafka_reporter.getWriter.func1", "0xdf1b20", "0xdf1bfe", 46, "reporter.go:19", "MOD-007", "PROJECT_BUSINESS", "ghidra_proj/export_p06_b18_b.log"),
]
assert len(FUNCS) == 44
_entries = [int(f[2], 16) for f in FUNCS]
assert _entries == sorted(_entries) and len(set(_entries)) == 44, "FUNCS must be entry-VA ascending"
_mod = {}
for f in FUNCS:
    _mod.setdefault(f[6], []).append(f)
assert {k: len(v) for k, v in sorted(_mod.items())} == \
    {"MOD-003": 27, "MOD-004": 1, "MOD-007": 5, "MOD-008": 8,
     "MOD-009": 1, "MOD-012": 2}, "module counts drifted from the batch definition"
# code-category composition (funcs_full.tsv column 8): 41 PROJECT_BUSINESS +
# 3 THIRD_PARTY closures registered as delivered (counted toward analyzed —
# the registered caliber is function_master actuals, NOT a denominator split)
assert Counter(f[7] for f in FUNCS) == Counter({"PROJECT_BUSINESS": 41, "THIRD_PARTY": 3})
_third = [f for f in FUNCS if f[7] == "THIRD_PARTY"]
assert [t[0] for t in _third] == ["FUNC-0xd1c4a0", "FUNC-0xd1c4c0", "FUNC-0xd1c4e0"]
assert all(t[6] == "MOD-008" and t[5].startswith("logger.go:") for t in _third)
# three delivered export groups: a 27 / b 13 / c 4 (funcs_full.tsv column 9)
GROUP_OF = {f[0]: f[8].rsplit("_", 1)[-1][0] for f in FUNCS}
assert Counter(GROUP_OF.values()) == Counter({"a": 27, "b": 13, "c": 4})
assert {f[0]: f[8] for f in FUNCS} == \
    {f[0]: f"ghidra_proj/export_p06_b18_{GROUP_OF[f[0]]}.log" for f in FUNCS}, \
    "export-log letter != delivered log column"
MOD_OF = {f[0]: f[6] for f in FUNCS}
# end caliber: funcs_full.tsv column 4 is ALREADY the true asm-measured
# exclusive end (main session computed it from the last instruction). NO
# calibration anywhere in this script — end is compared directly at every
# surface.
TSV_SHA256 = "0ca8c0b4ec1c7c6daf068b5d281e2a93e6d6b9c274684364288373d35349c9f8"
TSV_PATH = "/tmp/tpg_b18/funcs_full.tsv"
# rel32 totals, DERIVED from the frozen call_edges DB at build time (no family
# census in this batch; the DB derivation is the source of these constants and
# --verify re-derives both sides live):
#   229 = a 114 + b 84 + c 31; 40/44 functions carry >= 1 direct rel32 call;
#   the four zero-direct-call functions FUNC-0xa5e200 / FUNC-0xd1c4a0 /
#   FUNC-0xd1c4c0 / FUNC-0xd1c4e0 are registered as-is.
REL32_TOTAL = 229
GROUP_REL32 = {"a": 114, "b": 84, "c": 31}
ZERO_DIRECT_CALL = ("FUNC-0xa5e200", "FUNC-0xd1c4a0", "FUNC-0xd1c4c0", "FUNC-0xd1c4e0")
assert all(fid in MOD_OF for fid in ZERO_DIRECT_CALL)

ART_BASE = 2834  # 220 report rows -> ART-P06-2834..3053; script row -> ART-P06-3054
EV_BASE = 558    # 44 functions -> EV-P06-558..601
SCRIPT_REL = "automation/scripts/p06_b18_register.py"
REPORT_FILES = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
                for n in ("analysis.md", "disassembly.asm", "pseudocode_ghidra.c",
                          "metadata.json", "evidence.json")]
assert len(REPORT_FILES) == 220
BACKFILLED = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
              for n in ("metadata.json", "evidence.json")]
assert len(BACKFILLED) == 88
TOUCHED = [REG, SNAP,
           "tracking/csv/evidence_registry.csv",
           "tracking/csv/function_progress.csv",
           "tracking/csv/module_tasks.csv",
           "tracking/csv/batch_tasks.csv",
           "tracking/csv/project_tasks.csv",
           "tracking/csv/session_history.csv",
           "tracking/csv/validation_results.csv",
           "tracking/csv/issue_tracker.csv",
           "tracking/session/session_checkpoint.json",
           "config/project_manifest.json"] + BACKFILLED
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "434036ffc440543becd5d927cca2334b306b99c5"  # post-B16-R2 tree (HEAD at build time)
FINAL_ROWS = 3132  # 2911 + 220 report artifacts + 1 carrier

DB_EDGES = "analysis/disassembly/db/call_edges.jsonl.gz"
DB_EDGES_ART = "ART-P04-009"  # frozen call_edges registry row
EVREG = "tracking/csv/evidence_registry.csv"
FP = "tracking/csv/function_progress.csv"
MT = "tracking/csv/module_tasks.csv"
BT = "tracking/csv/batch_tasks.csv"
PT = "tracking/csv/project_tasks.csv"
SH = "tracking/csv/session_history.csv"
VR = "tracking/csv/validation_results.csv"
IT = "tracking/csv/issue_tracker.csv"
CK = "tracking/session/session_checkpoint.json"
MF = "config/project_manifest.json"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"

# multi-module batch shape (B14 precedent): module_tasks SIX rows updated;
# MOD-008's registered-count discrepancy is a REGISTERED fact (related=5,
# function_master 8) — the master caliber governs analyzed, the related
# figure stays untouched.
MOD_LIST = "MOD-003;MOD-004;MOD-007;MOD-008;MOD-009;MOD-012"
MT_MODULES = [("MOD-003", 27, "27"), ("MOD-004", 1, "1"), ("MOD-007", 5, "5"),
              ("MOD-008", 8, "5"), ("MOD-009", 1, "1"), ("MOD-012", 2, "2")]
# pre-registration open list (precondition / guard baseline) vs the checkpoint
# FINAL open list (059 order-preserving append)
OPEN_ISSUE_IDS = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052",
                  "ISSUE-P06-055", "ISSUE-P06-056", "ISSUE-P06-057",
                  "ISSUE-P06-058"]
NEW_ISSUE_IDS = ["ISSUE-P06-059"]
OPEN_ISSUE_IDS_POST = OPEN_ISSUE_IDS + NEW_ISSUE_IDS
FI = {f[0]: i for i, f in enumerate(FUNCS)}

# ------------------------- new issue: ISSUE-P06-059 --------------------------

# Group-b finding, formally registered per the B12 precedent (OPEN;
# BEHAVIORAL_DEFECT/DATA_RACE_SUSPECT following the ISSUE-050 type shape,
# P2_HIGH/MEDIUM). Coordinates mechanically re-verified at build time in the
# delivered asm: 0xd1c16f CALL runtime.mapaccess2_faststr (0x417a80, outside
# the lock), 0xd1c329 CALL runtime.mapassign_faststr (0x417e60, under the
# lock), mlog map @0x2262390 and mutex @0x2299110 both referenced.
ISSUE_059_FUNC = "FUNC-0xd1c0c0"


def build_issue_rows(T):
    """The one OPEN issue row (17 columns, ISSUE-050 row caliber: compound
    issue_type, coordinate-chained description with provenance clause, OPEN
    status, empty blocker/resolution/closed_at, created_at == updated_at)."""
    assert ISSUE_059_FUNC in FI, ISSUE_059_FUNC
    r059 = [
        "ISSUE-P06-059",
        "BEHAVIORAL_DEFECT/DATA_RACE_SUSPECT",
        "log.New 双检锁缓存读侧无锁 map 访问：锁外 mapaccess2 @0xd1c16f 与持锁 "
        "mapassign @0xd1c329 并发嫌疑",
        "分析组发现按 B12 先例正式登记（原程序并发行为嫌疑，非分析缺陷，不阻塞本批登记；"
        "静态语义定位，置信 A 结构/B 触发频率）。FUNC-0xd1c0c0 log.New 双检锁缓存："
        "锁外 runtime.mapaccess2_faststr @0xd1c16f 直读 mlog map（@0x2262390），写侧持 "
        "mmux 互斥锁（@0x2299110）后 runtime.mapassign_faststr @0xd1c329（本会话 asm "
        "复核坐标成立：两调用点与 mlog/mmux 引用均在交付 asm 实查，调用目标经 "
        "function_master 解析为 runtime.mapaccess2_faststr/runtime.mapassign_faststr）；"
        "Go map 读侧无锁+请求路径调用方并发可达——并发调用 log.New 时读-写竞争嫌疑"
        "（触发频率受调用时序影响，静态不可定案）",
        ISSUE_059_FUNC,
        "MOD-008",
        "P2_HIGH",
        "MEDIUM",
        "OPEN",
        SESSION,
        "",
        "P10 隔离动态验证：并发时序矩阵复现读-写竞争窗口（沿 ISSUE-P06-050 落档形态，"
        "结构坐标已钉扎）；修复方向=sync.Once 或读侧加锁；P07 重建按同步语义恢复源码并"
        "在 analysis 留 ISSUE 引用",
        "",
        ";".join(art_id(FI[ISSUE_059_FUNC], i) for i in range(5)),
        T, T, "",
    ]
    return [r059]


def assert_issue_rows_clean(rows):
    """Discipline guard over the new issue row(s): exact ids in order; 17
    columns; OPEN; discovered_session_id == this session; empty
    blocker/resolution/closed_at; created_at == updated_at; all referenced
    function ids are batch functions; type/priority/severity as registered;
    and NO credential body anywhere (CRED_RE — the AGENTS §12 boundary)."""
    if [r[0] for r in rows] != NEW_ISSUE_IDS:
        sys.exit(f"FATAL: issue ids drifted: {[r[0] for r in rows]}")
    for r in rows:
        if len(r) != 17:
            sys.exit(f"FATAL: issue row {r[0]}: {len(r)} columns != 17")
        if r[8] != "OPEN":
            sys.exit(f"FATAL: issue row {r[0]}: status {r[8]!r} != OPEN")
        if r[9] != SESSION:
            sys.exit(f"FATAL: issue row {r[0]}: discovered_session_id drifted")
        if r[10] or r[12] or r[16]:
            sys.exit(f"FATAL: issue row {r[0]}: blocker/resolution/closed_at not empty")
        if r[14] != r[15]:
            sys.exit(f"FATAL: issue row {r[0]}: created_at != updated_at")
        for fid in r[4].split(";"):
            if fid not in FI:
                sys.exit(f"FATAL: issue row {r[0]}: unknown function id {fid}")
        for j, v in enumerate(r):
            if CRED_RE.search(v):
                sys.exit(f"FATAL: issue row {r[0]} col {j}: credential-body pattern "
                         "present (AGENTS §12 — value must never be reproduced)")
    want = {NEW_ISSUE_IDS[0]: ("BEHAVIORAL_DEFECT/DATA_RACE_SUSPECT", "P2_HIGH", "MEDIUM")}
    for r in rows:
        if (r[1], r[6], r[7]) != want[r[0]]:
            sys.exit(f"FATAL: issue row {r[0]}: type/priority/severity drifted "
                     f"({r[1]!r}, {r[6]!r}, {r[7]!r})")

ART_TYPES = [("disassembly.asm", "DISASSEMBLY", "ASM", "Ghidra 12.2 listing 导出（E2）"),
             ("pseudocode_ghidra.c", "PSEUDOCODE", "C", "Ghidra 12.2 反编译输出（E2，非源码真相）"),
             ("analysis.md", "FUNCTION_ANALYSIS", "MD", "P06-B18 语义分析报告"),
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


def assert_funcs_matches_tsv():
    """Self-assertion: the embedded FUNCS literal is line-identical to the
    authoritative /tmp/tpg_b18/funcs_full.tsv (tab-separated, 9 columns,
    compared VERBATIM — the end column is already the true exclusive end and
    is never rewritten or calibrated in this script). Skipped when the /tmp
    file is absent (production-safe); the build-time run records the verified
    SHA256 in TSV_SHA256."""
    if not os.path.exists(TSV_PATH):
        return
    import hashlib as _h
    raw = open(TSV_PATH, "rb").read()
    if _h.sha256(raw).hexdigest() != TSV_SHA256:
        sys.exit(f"FATAL: {TSV_PATH} sha256 drifted from the build-time pinned "
                 f"value {TSV_SHA256} — the authoritative input changed; re-verify "
                 "FUNCS before registering")
    rows = [l.rstrip("\n").split("\t") for l in raw.decode("utf-8").splitlines() if l.strip()]
    if len(rows) != len(FUNCS):
        sys.exit(f"FATAL: funcs_full.tsv rows {len(rows)} != FUNCS {len(FUNCS)}")
    for i, (r, f) in enumerate(zip(rows, FUNCS)):
        if len(r) != 9:
            sys.exit(f"FATAL: funcs_full.tsv line {i+1}: {len(r)} columns != 9")
        want = (f[0], f[1], f[2], f[3], str(f[4]), f[5], f[6], f[7], f[8])
        if tuple(r) != want:
            sys.exit(f"FATAL: funcs_full.tsv line {i+1} != FUNCS[{i}]: {r} vs {want}")


# ---------------- resident verification (re-runnable via --verify) ----------

ASM_RE = re.compile(r"^([0-9a-f]{8})  ([0-9a-f]+)  (.+)$")
# B18 asm dialect == B13..B17: uppercase mnemonics, CALL targets 0x00xxxxxx
CALL_RE = re.compile(r"^([0-9a-f]{8})  (e8[0-9a-f]{8})\s+CALL (0x[0-9a-f]+)$")


def _norm(s):
    return int(s, 16)  # accepts 00e5b6f0 / 0xe5b6f0 alike (asm vs DB formats)


def load_db_direct(reg_byid):
    """L2 input: frozen-DB CALL_DIRECT/DIRECT edges for the batch functions,
    keyed by from-VA. The input file is pinned to its registry row
    (ART-P04-009) before any read, so the cross-check is reproducible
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
    CALL_DIRECT/DIRECT rows of this function. Candidate (CALL_COMPUTED) and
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


def _src_ok(delivered, tsv):
    """dwarf-source caliber: funcs_full.tsv column 6 is the basename:line form
    ("redis.go:62" / "logger.go:56" / "common.go:10"); the delivered metadata
    and function_master both carry the full DWARF path:line (the
    B14/B15/B16/B17 convention; decl-file facts are carried as-is). Accepted
    = exact match, or the full-path form of the same file:line."""
    return delivered == tsv or delivered.endswith("/" + tsv)


def verify_func(fid, entry, end_tsv, ninstr, src, mod, log, slot, adjacency_ok, reg_byid):
    """L1 for one function. The metadata end must equal the asm-measured
    exclusive end AND the funcs_full.tsv column 4 value DIRECTLY (this batch
    carries no end-caliber erratum — direct equality asserted against the raw
    bytes). No family-target census in this batch: the rel32 callsites are
    byte-recomputed and handed to L2."""
    d = f"analysis/function_reports/{fid}"
    md = json.load(open(f"{ROOT}/{d}/metadata.json", encoding="utf-8"))
    if int(md["entry_va"], 16) != int(entry, 16) \
            or int(md["end_va_exclusive"], 16) != int(end_tsv, 16) \
            or md["instruction_count"] != ninstr or not _src_ok(md["dwarf_source"], src):
        sys.exit(f"FATAL: {d}/metadata.json boundary/source precondition failed "
                 f"(end must equal funcs_full.tsv column 4 {end_tsv} DIRECTLY — "
                 "this batch has no +1 calibration)")
    if md["batch_id"] != BATCH or md["module_id"] != mod:
        sys.exit(f"FATAL: {d}/metadata.json batch/module mismatch")
    if not md["decompile_status"].startswith("OK"):
        sys.exit(f"FATAL: {d}: metadata decompile_status not OK (batch declares 44/44 OK)")
    if md["body_size_bytes"] != int(end_tsv, 16) - int(entry, 16):
        sys.exit(f"FATAL: {d}: body != end-entry")
    if adjacency_ok is not None and slot != adjacency_ok:
        sys.exit(f"FATAL: {d}: slot {slot} != entry..next-entry {adjacency_ok} "
                 "(pclntab adjacency re-derivation)")
    if "function_master.function_size" not in md.get("size_caliber_note", ""):
        sys.exit(f"FATAL: {d}/metadata.json size_caliber_note missing slot caliber declaration")
    if md["inputs"]["export_log"] != log:
        sys.exit(f"FATAL: {d}/metadata.json export_log != delivered {log}")
    ms = []
    for l in open(f"{ROOT}/{d}/disassembly.asm", encoding="utf-8"):
        m = ASM_RE.match(l.rstrip("\n"))
        if m:
            ms.append(m)
    if len(ms) != ninstr:
        sys.exit(f"FATAL: {d}/disassembly.asm instruction count {len(ms)} != {ninstr}")
    last = ms[-1]
    asm_end = int(last.group(1), 16) + len(last.group(2)) // 2
    if asm_end != int(end_tsv, 16):
        sys.exit(f"BOUNDARY FAIL: {d}: asm last-instruction end {hex(asm_end)} != "
                 f"funcs_full.tsv end column {end_tsv} (direct equality — no "
                 "calibration in this batch)")
    if int(md["end_va_exclusive"], 16) != asm_end:
        sys.exit(f"FATAL: {d}: metadata end != asm last-instruction exclusive end")
    nrel = 0
    asm_cs = {}
    for m in ms:
        c = CALL_RE.match(m.group(1) + "  " + m.group(2) + "  " + m.group(3))
        if c:
            nrel += 1
            rel = int.from_bytes(bytes.fromhex(c.group(2)[2:]), "little", signed=True)
            if int(c.group(1), 16) + 5 + rel != int(c.group(3), 16):
                sys.exit(f"FATAL: {d}: rel32 target recompute mismatch @ {c.group(1)}")
            asm_cs[int(c.group(1), 16)] = int(c.group(3), 16)
    for n in ("disassembly.asm", "pseudocode_ghidra.c", "analysis.md"):
        fp_ = f"{ROOT}/{d}/{n}"
        if md["files"][n] != {"size": os.path.getsize(fp_), "sha256": sha256(fp_)}:
            sys.exit(f"FATAL: {d}/metadata.json files[{n}] pin does not match disk")
    if md.get("artifact_ids"):
        for n, aid in md["artifact_ids"].items():
            r = reg_byid.get(aid)
            if r is None or r[6] != f"{d}/{n}":
                sys.exit(f"FATAL: {d}: artifact_ids[{n}]={aid} registry path mismatch")
    return nrel, asm_cs


def verify_ev_confidence(evrows):
    """Post-R1 resident guard (ISSUE-P06-053 caliber): the EV rows' confidence
    column must equal the schema-derived confidence of the delivered evidence —
    the real field value where the schema carries one, BF_NOCONF where it does
    not; a default-A on a missing field is exactly the defect class this
    guards against. evrows: dict evidence_id -> row; --verify passes the live
    registry rows (post-production), the Phase-1 build passes the in-memory
    new_ev rows BEFORE anything is written."""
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


def verify_all(reg_byid, evrows="auto"):
    """Two verification layers (P06-B10-R1 caliber): L1 = ASM self-consistency
    (last-instruction exclusive end == metadata end == funcs_full.tsv column 4
    DIRECTLY per function — no calibration in this batch; body == end-entry;
    slot caliber re-derived and declared; three read-only file pins == disk;
    export log == delivered); L2 = per-callsite bidirectional exact-set
    equality against the frozen DB CALL_DIRECT/DIRECT rows (ART-P04-009,
    sha-pinned), totals asserted at the build-time DB-derived values:
    rel32 229 = a 114 + b 84 + c 31 (40/44 functions carry at least one;
    four zero-direct-call functions registered as-is; no family census). The
    R1 EV-confidence guard runs against evrows — "auto" (the --verify path)
    reads the live registry; None skips it (the pre-write Phase-1 build,
    where the EV rows do not exist yet); a dict checks that candidate row
    set."""
    slots, entries = load_master_slots()
    nxt = {entries[i][1]: entries[i + 1][0] - entries[i][0]
           for i in range(len(entries) - 1)}
    db, n_db = load_db_direct(reg_byid)
    total = 0
    grel = {"a": 0, "b": 0, "c": 0}
    for fid, _name, entry, end_tsv, ninstr, src, mod, _cat, log in FUNCS:
        nrel, asm_cs = verify_func(fid, entry, end_tsv, ninstr, src, mod, log,
                                   slots[fid], nxt.get(fid), reg_byid)
        total += nrel
        grel[GROUP_OF[fid]] += nrel
        check_db_callsites(fid, asm_cs, db.get(entry, []))
    if total != REL32_TOTAL:
        sys.exit(f"FATAL: asm direct rel32 CALL total {total} != {REL32_TOTAL}")
    for g, n in GROUP_REL32.items():
        if grel[g] != n:
            sys.exit(f"FATAL: group {g} rel32 total {grel[g]} != {n}")
    if n_db != REL32_TOTAL:
        sys.exit(f"FATAL: DB CALL_DIRECT/DIRECT rows for the batch {n_db} != "
                 f"{REL32_TOTAL} (build-time DB-derived constant drifted)")
    if evrows == "auto":  # --verify path: check the live registry rows
        evrows = {r[0]: r for r in read_csv(f"{ROOT}/{EVREG}")[1:]}
    if evrows is not None:
        verify_ev_confidence(evrows)
    return slots


# ------------------------------ mechanical extraction -----------------------

RANK = {"E1": 1, "E2": 2, "E3": 3, "E4": 4, "E5": 5}
# B13-R1 (ISSUE-P06-053): explicit marker for a delivered schema that carries
# NO confidence field. Missing != A — no default anywhere.
BF_NOCONF = "未提供"
# delivered verification-status vocabulary (B12/B15 lineage, three values):
# VERIFIED-prefixed (VERIFIED/VERIFIED_*) / PARTIAL_VERIFIED / HYPOTHESIS;
# anything else (bare "PARTIAL", "FAILED", "PARTIALLY_VERIFIED", ...) refused —
# the refusal message names the vocabulary. B12 precedent: PARTIAL_VERIFIED is
# the honest-documentation value, NOT a defect.
ALLOWED_STATUSES = ("PARTIAL_VERIFIED", "HYPOTHESIS")
# B15 transparency rule: a REAL delivered confidence field must be A or B
# (both passed through verbatim); anything else is a schema problem.
ALLOWED_CONF = ("A", "B")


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


def assert_entry_statuses(fid, lst):
    """Delivered verification_status vocabulary (B12/B15 lineage): every entry's
    status must be VERIFIED-prefixed or in ALLOWED_STATUSES (PARTIAL_VERIFIED /
    HYPOTHESIS); the refusal names the vocabulary so a bare "PARTIAL"-class
    delivery slip is diagnosable at the refusal site."""
    for e in lst:
        ver = e.get("verification_status", "")
        if ver and not ver.startswith("VERIFIED") and ver not in ALLOWED_STATUSES:
            sys.exit(f"FATAL: {fid}: entry verification_status outside the delivered "
                     f"vocabulary {{VERIFIED*, PARTIAL_VERIFIED, HYPOTHESIS}}: {ver}")


def load_best_claim(fid):
    """Mechanical extraction from the delivered evidence.json (no re-analysis).
    The batch may deliver TWO schemas — claims[{claim,grade,source,verification}]
    and entries[{claim,level,confidence,verification_status}] — normalized
    schema-transparently (normalize_evidence_entries). The confidence of the
    selected entry is returned VERBATIM: the real delivered value where the
    field exists (A or B), BF_NOCONF where the schema has none. Selection: the
    first entry whose rank (max E-token of the level/grade) equals the
    function's top rank; corroboration claims refused as the selected claim;
    every entry status must be VERIFIED-prefixed or in ALLOWED_STATUSES; a REAL
    confidence field must be in ALLOWED_CONF — a missing field is never
    assumed.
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
        if conf != BF_NOCONF:  # real delivered field -> assert vocabulary, never invent
            if conf not in ALLOWED_CONF:
                sys.exit(f"FATAL: {fid}: entry confidence outside the delivered "
                         f"vocabulary {ALLOWED_CONF}: {conf}")
    assert_entry_statuses(fid, lst)
    lvl = "E5" if top == 5 else {4: "E4", 3: "E3", 2: "E2", 1: "E1", 0: "E0"}[top]
    return sel["claim"], lvl, sel["verification_status"] or "VERIFIED", \
        sel.get("confidence", BF_NOCONF)


def load_role(fid):
    """Mechanical extraction of the function role from the delivered
    metadata.json (EV-notes derivation input — never invented here)."""
    md = json.load(open(f"{ROOT}/analysis/function_reports/{fid}/metadata.json",
                        encoding="utf-8"))
    role = md.get("role")
    if not isinstance(role, str) or not role.strip():
        sys.exit(f"FATAL: {fid}: metadata role missing/empty (EV note derivation "
                 "requires it)")
    return role


def cited_evs(fid, known):
    t = open(f"{ROOT}/analysis/function_reports/{fid}/analysis.md",
             encoding="utf-8").read()
    out = sorted(set(re.findall(r"EV-P06-\d+", t)))
    bad = [e for e in out if e not in known]
    if bad:
        sys.exit(f"FATAL: {fid}/analysis.md cites unknown evidence ids: {bad}")
    return out


def assert_claims_unique(raw):
    """Claim uniqueness across the batch (mechanical-extraction guard; named
    function so --self-test can exercise it). raw: dict fid -> selected claim."""
    if len(raw) != len(FUNCS):
        sys.exit(f"FATAL: selected-claim map covers {len(raw)} functions != {len(FUNCS)}")
    if len(set(raw.values())) != len(raw):
        sys.exit("FATAL: selected claims must be function-unique (claim uniqueness "
                 "guard)")


CORROBORATION_PREFIXES = ("跨批互证", "P05 互证", "与 B")

# ------------------------- ISSUE-P06-056 constraint append ------------------

# B18 does NOT create issue rows; the ONLY issue_tracker change is appending
# the external-review P10 gate constraint to the OPEN ISSUE-P06-056 row's
# proposed_solution field (the 17-column schema has no separate notes column;
# no other field of the row and no other row of the table is touched).
ISSUE_056_MARKER = "P10 门禁约束（B18"
ISSUE_056_CONSTRAINT = ("；P10 门禁约束（B18/S-20261130-010 同录，外审明令）：凭据轮换+"
                        "配置化迁移完成处置前，不得进行涉及真实上游的动态验证")
# AGENTS §12 security boundary guard (carried from B17): a REAL key body
# (6+ alnum/_/- chars after sk-) matches CRED_RE and is refused anywhere the
# touched row is built or re-verified; the "Bearer sk-…" shape mention with
# the ellipsis character passes.
CRED_RE = re.compile(r"sk-[A-Za-z0-9_-]{6,}")


def apply_056_constraint(row):
    """Append the P10 gate constraint to an ISSUE-P06-056 row's
    proposed_solution field (column 11) — the only field this batch changes
    on the issue table. Refuses when the marker is already present (a
    partially executed run must one-shot-refuse, never double-append)."""
    if row[0] != "ISSUE-P06-056":
        sys.exit(f"FATAL: apply_056_constraint called on {row[0]!r}")
    if ISSUE_056_MARKER in row[11]:
        sys.exit("FATAL: ISSUE-P06-056 constraint already appended (partially "
                 "executed run) — refusing to double-append")
    r = list(row)
    r[11] = r[11] + ISSUE_056_CONSTRAINT
    return r


def verify_issue_rows(itrows):
    """--verify surface (B18): the eight OPEN issues (050..058 + the new 059)
    exist exactly once; the ISSUE-P06-056 row is OPEN and carries the appended
    P10 gate constraint in proposed_solution; the ISSUE-P06-059 row matches
    the registered shape; touched rows pass the AGENTS §12 credential-body
    scan."""
    byid = {}
    for r in itrows[1:]:
        if r and r[0] in OPEN_ISSUE_IDS_POST:
            byid.setdefault(r[0], []).append(r)
    dup = {k: len(v) for k, v in byid.items() if len(v) != 1}
    miss = [i for i in OPEN_ISSUE_IDS_POST if i not in byid]
    if dup or miss:
        sys.exit(f"VERIFY FAIL: issue rows missing/duplicated (dup={dup}, "
                 f"missing={miss})")
    r = byid["ISSUE-P06-056"][0]
    if r[8] != "OPEN":
        sys.exit(f"VERIFY FAIL: ISSUE-P06-056 status {r[8]!r} != OPEN")
    if ISSUE_056_MARKER not in r[11]:
        sys.exit("VERIFY FAIL: ISSUE-P06-056 proposed_solution missing the P10 "
                 "gate constraint marker")
    for j, v in enumerate(r):
        if CRED_RE.search(v):
            sys.exit(f"VERIFY FAIL: ISSUE-P06-056 col {j}: credential-body pattern "
                     "present (AGENTS §12 — value must never be reproduced)")
    r59 = byid["ISSUE-P06-059"][0]
    assert_issue_rows_clean([r59])


# ------------------------------ deliverables precheck -----------------------

def check_deliverables():
    """Read-only deliverables precheck (--check-deliverables; production runs
    the same function pre-envelope and refuses on ANY finding). Per function:
    the five report files exist; metadata/evidence carry no session_id (not yet
    backfilled); both parse; metadata key fields match the authoritative input
    (entry == TSV column 3, end == column 4 DIRECTLY — no +1 in this batch,
    ninstr/dwarf_source/module_id/batch_id == input — the dwarf_source check
    against the TSV column IS the decl-file consistency assertion, no separate
    divergence verdict —, decompile OK, body == end-entry, size_caliber_note
    declares the slot caliber, a non-empty role field, the three read-only
    file pins == disk, inputs.export_log); evidence entries/claims non-empty
    with level in {E1..E5} and confidence in {A, B, 未提供}.
    Returns (missing, problems): missing = [(fid, filename)] — informational
    only (the parallel analysis groups may still be delivering); problems =
    [(fid, detail)] — schema defects in DELIVERED files, a production refusal
    class."""
    missing = []
    problems = []
    for fid, _name, entry, end_tsv, ninstr, src, mod, _cat, log in FUNCS:
        d = f"analysis/function_reports/{fid}"
        blobs = {}
        for n in ("analysis.md", "disassembly.asm", "pseudocode_ghidra.c",
                  "metadata.json", "evidence.json"):
            p = f"{ROOT}/{d}/{n}"
            if not os.path.exists(p):
                missing.append((fid, n))
            else:
                blobs[n] = open(p, "rb").read()
        if len(blobs) != 5:
            continue  # incomplete delivery: missing lines are the report
        for n in ("metadata.json", "evidence.json"):
            try:
                blobs[n + ":j"] = json.loads(blobs[n].decode("utf-8"))
            except (json.JSONDecodeError, UnicodeDecodeError) as e:
                problems.append((fid, f"{n} not parseable: {e}"))
        mdj = blobs.get("metadata.json:j")
        evj = blobs.get("evidence.json:j")
        if mdj is None or evj is None:
            continue
        if mdj.get("session_id") is not None or evj.get("session_id") is not None:
            problems.append((fid, "metadata/evidence session_id non-null "
                                  "(already backfilled — registration target spent)"))
        try:
            boundary_ok = (int(mdj.get("entry_va"), 16) == int(entry, 16)
                           and int(mdj.get("end_va_exclusive"), 16) == int(end_tsv, 16)
                           and mdj.get("instruction_count") == ninstr
                           and _src_ok(mdj.get("dwarf_source"), src))
        except (TypeError, ValueError):
            boundary_ok = False
        if not boundary_ok:
            problems.append((fid, f"metadata boundary/source mismatch (entry/end/"
                                  f"ninstr/dwarf vs TSV; end must be {end_tsv} "
                                  "= TSV column 4 directly, no calibration)"))
        if mdj.get("batch_id") != BATCH or mdj.get("module_id") != mod:
            problems.append((fid, "metadata batch/module mismatch"))
        if not str(mdj.get("decompile_status", "")).startswith("OK"):
            problems.append((fid, f"metadata decompile_status not OK: "
                                  f"{mdj.get('decompile_status')!r}"))
        if mdj.get("body_size_bytes") != int(end_tsv, 16) - int(entry, 16):
            problems.append((fid, "metadata body_size_bytes != end-entry"))
        if "function_master.function_size" not in mdj.get("size_caliber_note", ""):
            problems.append((fid, "metadata size_caliber_note missing slot caliber"))
        if not isinstance(mdj.get("role"), str) or not mdj.get("role", "").strip():
            problems.append((fid, "metadata role missing/empty (EV note derivation "
                                  "input)"))
        if mdj.get("inputs", {}).get("export_log") != log:
            problems.append((fid, f"metadata export_log != delivered {log}"))
        for n in ("disassembly.asm", "pseudocode_ghidra.c", "analysis.md"):
            fp_ = f"{ROOT}/{d}/{n}"
            pin = {"size": os.path.getsize(fp_), "sha256": sha256(fp_)}
            if mdj.get("files", {}).get(n) != pin:
                problems.append((fid, f"metadata files[{n}] pin != disk"))
        lst = normalize_evidence_entries(evj)
        if not lst:
            problems.append((fid, "evidence entries/claims empty"))
        for e in lst:
            if not re.findall(r"E[1-5]", e.get("level", "")) \
                    or re.findall(r"E[06-9]", e.get("level", "")):
                problems.append((fid, f"evidence level outside E1..E5: "
                                      f"{e.get('level')!r}"))
                break
            conf = e.get("confidence", BF_NOCONF)
            if conf not in (BF_NOCONF,) + ALLOWED_CONF:
                problems.append((fid, f"evidence confidence outside {{A, B, 未提供}}: "
                                      f"{conf!r}"))
                break
    return missing, problems


# ------------------------------ record builders -----------------------------

# NEUTRAL module/EV template prefix (B15-R1 wording discipline), PER MODULE
# (six-module batch): mechanical facts only — path, file composition (DWARF
# decl_file caliber), instruction and slot-size spans; NO cross-function
# family/semantic summary.
_MODULE_COMMON = ("逐函数语义以各函数交付件为准，本批不设跨函数家族概括（B15-R1 外审措辞"
                  "纪律）；边界口径：funcs_full.tsv end 列==asm 末条指令推导排他端=="
                  "metadata end 直等（本批无勘误；Ghidra 导出头 body_end 标签仍为 -1 旧"
                  "口径，头标签未采信沿 B14/B15/B16 先例）")
MODULE_EV_PREFIX = {
    "MOD-003": ("B18/MOD-003 app/internal/pkg/cache 27 函数语义分析（六模块多模块批 "
                "44 函数之一，三导出组并行 a 27/b 13/c 4；文件构成（DWARF decl_file 口径）"
                "redis.go 27；指令数跨度 2–104，槽位尺寸跨度 32–576B"
                "（function_master.function_size 口径）；" + _MODULE_COMMON),
    "MOD-004": ("B18/MOD-004 app/internal/pkg/config 1 函数语义分析（六模块多模块批 "
                "44 函数之一，三导出组并行 a 27/b 13/c 4；文件构成（DWARF decl_file 口径）"
                "config.go 1；指令数 180，槽位尺寸 864B"
                "（function_master.function_size 口径）；" + _MODULE_COMMON),
    "MOD-007": ("B18/MOD-007 app/internal/pkg/kafka_reporter 5 函数语义分析（六模块"
                "多模块批 44 函数之一，三导出组并行 a 27/b 13/c 4；文件构成（DWARF "
                "decl_file 口径）reporter.go 5；指令数跨度 19–119，槽位尺寸跨度 96–640B"
                "（function_master.function_size 口径）；" + _MODULE_COMMON),
    "MOD-008": ("B18/MOD-008 app/internal/pkg/log 8 函数语义分析（六模块多模块批 "
                "44 函数之一，三导出组并行 a 27/b 13/c 4；文件构成（DWARF decl_file 口径）"
                "log.go 5 + logger.go 3，其中 3 个 THIRD_PARTY 闭包（logger.go:56/145/"
                "139）沿交付分类正常登记、计入 analyzed=8（function_master 口径，册面 "
                "related=5 差异注记见 module_tasks）；指令数跨度 2–223，槽位尺寸跨度 "
                "32–1344B（function_master.function_size 口径）；" + _MODULE_COMMON),
    "MOD-009": ("B18/MOD-009 app/internal/pkg/util 1 函数语义分析（六模块多模块批 "
                "44 函数之一，三导出组并行 a 27/b 13/c 4；文件构成（DWARF decl_file 口径）"
                "common.go 1；指令数 93，槽位尺寸 320B"
                "（function_master.function_size 口径）；" + _MODULE_COMMON),
    "MOD-012": ("B18/MOD-012 app/internal/web/code 2 函数语义分析（六模块多模块批 "
                "44 函数之一，三导出组并行 a 27/b 13/c 4；文件构成（DWARF decl_file 口径）"
                "code.go 2；指令数跨度 9–56，槽位尺寸跨度 32–256B"
                "（function_master.function_size 口径）；" + _MODULE_COMMON),
}
assert set(MODULE_EV_PREFIX) == {m[0] for m in MT_MODULES}
EV_DISCLOSE_PV = "；选定 claim PARTIAL_VERIFIED 如实落档"
EV_DISCLOSE_HYP = "；次要条目 HYPOTHESIS 如实保留"
EV_DISCLOSE_NOCONF = "；claims-schema 无 confidence 字段→未提供（B13-R1 后归一化规则，无默认 A）"

FP_NOTE = {
    "MOD-003": ("P06-B18：cache 27 函数全量 F06（六模块多模块批，三导出组并行 "
                "a 27/b 13/c 4；end 口径=TSV end 列直等无勘误）；R02+ 留 P07"),
    "MOD-004": ("P06-B18：config 1 函数全量 F06（六模块多模块批，三导出组并行 "
                "a 27/b 13/c 4；end 口径=TSV end 列直等无勘误）；R02+ 留 P07"),
    "MOD-007": ("P06-B18：kafka_reporter 5 函数全量 F06（六模块多模块批，三导出组并行 "
                "a 27/b 13/c 4；end 口径=TSV end 列直等无勘误）；R02+ 留 P07"),
    "MOD-008": ("P06-B18：log 8 函数全量 F06（六模块多模块批，三导出组并行 a 27/b 13/"
                "c 4；含 3 个 THIRD_PARTY 闭包沿交付分类计入 analyzed=8，册面 related=5 "
                "差异注记见 module_tasks；end 口径=TSV end 列直等无勘误）；R02+ 留 P07"),
    "MOD-009": ("P06-B18：util 1 函数全量 F06（六模块多模块批，三导出组并行 a 27/b 13/"
                "c 4；end 口径=TSV end 列直等无勘误）；R02+ 留 P07"),
    "MOD-012": ("P06-B18：code 2 函数全量 F06（六模块多模块批，三导出组并行 a 27/b 13/"
                "c 4；end 口径=TSV end 列直等无勘误）；R02+ 留 P07"),
}
assert set(FP_NOTE) == {m[0] for m in MT_MODULES}

MT_NOTES = {
    "MOD-003": ("P06-B18/S-20261130-010：27/27 函数 F06_SEMANTIC_ANALYZED（"
                "app/internal/pkg/cache；文件构成（DWARF decl_file 口径）redis.go 27；"
                "指令数跨度 2–104，槽位尺寸跨度 32–576B（function_master.function_size "
                "口径）；边界口径 funcs_full.tsv end 列==asm 末条指令推导排他端=="
                "metadata end 直等（本批无勘误）；逐函数语义以各函数交付件为准，本批不设"
                "跨函数家族概括（B15-R1 措辞纪律）；P07 重建未开始故 IN_PROGRESS，待外部复审"),
    "MOD-004": ("P06-B18/S-20261130-010：1/1 函数 F06_SEMANTIC_ANALYZED（"
                "app/internal/pkg/config；文件构成（DWARF decl_file 口径）config.go 1；"
                "指令数 180，槽位尺寸 864B（function_master.function_size 口径）；边界"
                "口径 funcs_full.tsv end 列==asm 末条指令推导排他端==metadata end 直等"
                "（本批无勘误）；逐函数语义以各函数交付件为准，本批不设跨函数家族概括"
                "（B15-R1 措辞纪律）；P07 重建未开始故 IN_PROGRESS，待外部复审"),
    "MOD-007": ("P06-B18/S-20261130-010：5/5 函数 F06_SEMANTIC_ANALYZED（"
                "app/internal/pkg/kafka_reporter；文件构成（DWARF decl_file 口径）"
                "reporter.go 5；指令数跨度 19–119，槽位尺寸跨度 96–640B"
                "（function_master.function_size 口径）；边界口径 funcs_full.tsv end 列"
                "==asm 末条指令推导排他端==metadata end 直等（本批无勘误）；逐函数语义以"
                "各函数交付件为准，本批不设跨函数家族概括（B15-R1 措辞纪律）；P07 重建"
                "未开始故 IN_PROGRESS，待外部复审"),
    "MOD-008": ("P06-B18/S-20261130-010：8/8 函数 F06_SEMANTIC_ANALYZED（"
                "app/internal/pkg/log；文件构成（DWARF decl_file 口径）log.go 5 + "
                "logger.go 3，其中 3 个 THIRD_PARTY 闭包（logger.go:56/145/139）沿交付"
                "分类正常登记；指令数跨度 2–223，槽位尺寸跨度 32–1344B"
                "（function_master.function_size 口径）；册面差异注记：related=5 而 "
                "function_master 实为 8，以 function_master 为准 analyzed=8、册面 "
                "related 数字不动，沿 MOD-006/MOD-022 先例两口径并记；边界口径 "
                "funcs_full.tsv end 列==asm 末条指令推导排他端==metadata end 直等"
                "（本批无勘误）；逐函数语义以各函数交付件为准，本批不设跨函数家族概括"
                "（B15-R1 措辞纪律）；P07 重建未开始故 IN_PROGRESS，待外部复审"),
    "MOD-009": ("P06-B18/S-20261130-010：1/1 函数 F06_SEMANTIC_ANALYZED（"
                "app/internal/pkg/util；文件构成（DWARF decl_file 口径）common.go 1；"
                "指令数 93，槽位尺寸 320B（function_master.function_size 口径）；边界"
                "口径 funcs_full.tsv end 列==asm 末条指令推导排他端==metadata end 直等"
                "（本批无勘误）；逐函数语义以各函数交付件为准，本批不设跨函数家族概括"
                "（B15-R1 措辞纪律）；P07 重建未开始故 IN_PROGRESS，待外部复审"),
    "MOD-012": ("P06-B18/S-20261130-010：2/2 函数 F06_SEMANTIC_ANALYZED（"
                "app/internal/web/code；文件构成（DWARF decl_file 口径）code.go 2；"
                "指令数跨度 9–56，槽位尺寸跨度 32–256B（function_master.function_size "
                "口径）；边界口径 funcs_full.tsv end 列==asm 末条指令推导排他端=="
                "metadata end 直等（本批无勘误）；逐函数语义以各函数交付件为准，本批不设"
                "跨函数家族概括（B15-R1 措辞纪律）；P07 重建未开始故 IN_PROGRESS，待外部复审"),
}
assert set(MT_NOTES) == {m[0] for m in MT_MODULES}


def build_mt_updates(mt_rows):
    """B18 multi-module module_tasks update (pure function; --self-test
    exercises it on synthetic rows). Per module: NOT_STARTED / analyzed=0
    pre-state asserted; related asserted at the registered figure (MOD-008's
    registered discrepancy: related=5 while function_master carries 8 — the
    master caliber governs analyzed, the related figure is untouched, both
    calibers stated in the note per the MOD-006/MOD-022 precedent);
    analyzed := function_master actual; status IN_PROGRESS; neutral note."""
    out = [r[:] for r in mt_rows]
    idx = {r[0]: i for i, r in enumerate(out)}
    for m, analyzed, related in MT_MODULES:
        i = idx.get(m)
        if i is None:
            sys.exit(f"FATAL: module_tasks: {m} row missing")
        r = out[i]
        if r[9] != "NOT_STARTED":
            sys.exit(f"FATAL: module_tasks {m}: status {r[9]!r} != NOT_STARTED "
                     "(pre-state)")
        if r[5] != "0":
            sys.exit(f"FATAL: module_tasks {m}: analyzed {r[5]!r} != 0 (pre-state)")
        if r[4] != related:
            sys.exit(f"FATAL: module_tasks {m}: related {r[4]!r} != registered "
                     f"{related!r}"
                     + (" (MOD-008 registered discrepancy — master caliber governs "
                        "analyzed)" if m == "MOD-008" else ""))
        r[5] = str(analyzed)
        r[9] = "IN_PROGRESS"
        r[13] = MT_NOTES[m]
    return out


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
    for fi, (fid, *_rest) in enumerate(FUNCS):
        d = f"analysis/function_reports/{fid}"
        descs = {t[0]: t[3] for t in ART_TYPES}
        for i, (n, typ, fmt, _d) in enumerate(ART_TYPES):
            rows.append((art_id(fi, i), fid, d + "/" + n, typ, fmt, descs[n]))
    rows.append((art_id(len(FUNCS), 0), "", SCRIPT_REL, "REGISTRATION_SCRIPT", "PYTHON",
                 "P06-B18 登记脚本（六模块多模块批沿 B14 先例：MOD-003 cache 27+"
                 "MOD-008 log 8+MOD-007 kafka_reporter 5+MOD-004 config 1+MOD-009 "
                 "util 1+MOD-012 code 2=44 函数全量语义分析 F06+R01，三导出组并行 "
                 "a 27/b 13/c 4，指令 2-223；MOD-008 含 3 个 THIRD_PARTY 闭包 "
                 "FUNC-0xd1c4a0/FUNC-0xd1c4c0/FUNC-0xd1c4e0（logger.go:56/145/139）"
                 "沿交付分类正常登记、计入 analyzed=8（function_master 口径；册面 "
                 "related=5 差异注记见 module_tasks，沿 MOD-006/MOD-022 先例两口径并记）；"
                 "文件构成（DWARF decl_file 口径）redis.go 27/config.go 1/reporter.go 5/"
                 "log.go 5+logger.go 3/common.go 1/code.go 2，槽位尺寸 32–1344B，逐函数"
                 "语义以交付件为准，注册措辞不预设家族概括（B15-R1 外审措辞纪律），EV notes "
                 "每函数一条中性模块批行+role 由交付 metadata 派生；229 条直呼 rel32 由本"
                 "脚本常驻验证段两层自证：L1 逐条字节重算==显示目标，L2 与冻结 DB "
                 "CALL_DIRECT/DIRECT 逐调用点双向集合相等==229（a 114/b 84/c 31，总数由 "
                 "DB 推导钉扎，40/44 函数含直呼、4 个零直呼函数 FUNC-0xa5e200/"
                 "FUNC-0xd1c4a0/FUNC-0xd1c4c0/FUNC-0xd1c4e0 如实登记），--verify 可复跑；"
                 "end 口径：funcs_full.tsv end 列==asm 末条指令推导排他端==metadata end "
                 "直等断言（本批无勘误；Ghidra 导出头 body_end 标签恒 -1 旧口径，头标签"
                 "未采信沿 B14/B15/B16 先例）；登记区间实查：ART 尾 2833→2834..3053+本行 "
                 "3054（reg==disk 断言），EV 558..601；报告文件由并行分析组交付、本脚本仅"
                 "机械回填 session_id/artifact_ids/registered_evidence_ids/created_at"
                 "（写入前拒绝已回填目标，生产模式包络前先跑 --check-deliverables 同源"
                 "预检）；登记纪律=五类预检+回滚验证+拒绝负测+清跑后树内 --verify（B15-R1 "
                 "教训：determinism 对比对「两树同漏」盲）；生产事务载体：最终门禁在包络内+"
                 "包络外零验证器；自带 TSV 逐行一致性自断言/双形状自测/结构自检；本会话双"
                 "主题同录：B16-R2+B17 外审通过（B16-R2 登记条件闭环；B17 分析交付通过+"
                 "三项关注指令）+ISSUE-P06-056 P10 门禁约束落档（外审明令：凭据轮换+配置化"
                 "迁移完成处置前不得进行涉及真实上游的动态验证；056 solution 追加约束句，"
                 "其余 99 行零触碰）+MOD-009 依赖闭环注记（ContextIsNil 本批 F06，B15 "
                 "intid 88 族契约闭环）"))
    return rows


def append_art_rows(new_ar, T):
    for aid, fid, path, typ, fmt, desc in build_art_rows(T):
        p = f"{ROOT}/{path}"
        new_ar.append([aid, TASK, BATCH, fid, MOD_OF.get(fid, ""), typ, path, fmt,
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

def _synth_report_files(td, fid):
    """Drill-tree synthesis of the three analysis deliverables that the parallel
    groups have not delivered yet (refusal/rollback drills must exercise the
    full production path). Files are unmistakably marked DRILL-SYNTH, carry
    correct boundary/pin facts derived from the delivered asm, and are written
    ONLY inside the isolated drill tree. Post-delivery reruns never take this
    path (the disk copies exist and are used instead)."""
    rec = next(f for f in FUNCS if f[0] == fid)
    _f, name, entry, end_tsv, ninstr, src, mod, _cat, log = rec
    d = os.path.join(td, f"analysis/function_reports/{fid}")
    os.makedirs(d, exist_ok=True)
    amd = (f"# DRILL-SYNTH analysis stub — {fid} ({name})\n\n"
           "Synthesized by p06_b18_register.py drill overlay (no delivered "
           "analysis.md at drill time). Not an analysis deliverable.\n")
    open(os.path.join(d, "analysis.md"), "w", encoding="utf-8").write(amd)
    pins = {}
    for n in ("disassembly.asm", "pseudocode_ghidra.c", "analysis.md"):
        p = os.path.join(d, n)
        pins[n] = {"size": os.path.getsize(p), "sha256": sha256(p)}
    md = {
        "function_id": fid,
        "binary_id": BINARY_ID,
        "function_name": name,
        "entry_va": entry,
        "end_va_exclusive": end_tsv,
        "body_size_bytes": int(end_tsv, 16) - int(entry, 16),
        "size_caliber_note": ("DRILL-SYNTH: body_size_bytes/end_va_exclusive 按 asm 末条"
                              "指令排他端计算（== funcs_full.tsv end 列，本批直等无勘误）；"
                              "function_master.function_size 为 pclntab 槽位口径"
                              "（entry..next entry，含对齐填充），两者并存已声明"),
        "instruction_count": ninstr,
        "address_space": "VA, non-PIE imageBase 0x400000",
        "dwarf_source": src,
        "module_id": mod,
        "batch_id": BATCH,
        "session_id": None,
        "role": "DRILL-SYNTH stub",
        "decompile_status": "OK (Ghidra 12.2)",
        "analysis_status": "F06_SEMANTIC_ANALYZED",
        "reconstruction_status": "R01_SOURCE_IDENTIFIED",
        "artifact_ids": {},
        "inputs": {"export_log": log},
        "files": pins,
        "created_at": None,
    }
    open(os.path.join(d, "metadata.json"), "w", encoding="utf-8").write(
        json.dumps(md, ensure_ascii=False, indent=2) + "\n")
    ev = {
        "function_id": fid,
        "binary_id": BINARY_ID,
        "generated": "DRILL-SYNTH (p06_b18_register.py drill overlay)",
        "batch_id": BATCH,
        "session_id": None,
        "registered_evidence_ids": [],
        "artifact_ids": {},
        "entries": [
            {"claim": f"DRILL-SYNTH {fid}: asm 导出边界与冻结 DB 一致（entry {entry}/"
                      f"排他端 {end_tsv}/{ninstr} 指令）",
             "level": "E2",
             "source": "disassembly.asm + analysis/disassembly/db",
             "confidence": "A",
             "verification_status": "VERIFIED"},
        ],
        "created_at": None,
    }
    open(os.path.join(d, "evidence.json"), "w", encoding="utf-8").write(
        json.dumps(ev, ensure_ascii=False, indent=2) + "\n")


def _pristine_report(rel, blob):
    """Drill input reconstruction: pre-production the delivered bytes are already
    pristine — pass through; post-production reverse the mechanical backfill in
    place, then round-trip verified: re-applying the backfill at the live values
    must reproduce the live bytes exactly, else hard-fail. This batch's
    delivered files are homogeneous in shape: session_id/registered_evidence_ids/
    artifact_ids exist pristine (in-place overwrite) and created_at exists in
    metadata (in-place) but is appended at the evidence tail when the schema
    lacks it — the appended suffix is re-derived from the live key order, so
    both shapes (and mixes) reverse exactly. created_at's delivered value is
    not recoverable post-run and no verification depends on it (the backfill
    overwrites it with the anchor)."""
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


def _build_report_stage():
    """One coherent disk snapshot of the 44 report dirs, taken once per drill:
    parallel analysis groups may keep writing while a drill runs, and two
    overlay trees built from two separate disk passes would silently diverge.
    Maps rel -> bytes for every report file that exists on disk right now."""
    stage = {}
    for fid, *_rest in FUNCS:
        for n in ("analysis.md", "disassembly.asm", "pseudocode_ghidra.c",
                  "metadata.json", "evidence.json"):
            rel = f"analysis/function_reports/{fid}/{n}"
            p = os.path.join(ROOT, rel)
            if os.path.exists(p):
                stage[rel] = open(p, "rb").read()
    return stage


def _overlay_test_tree(td, stage=None):
    """Drill tree = git archive BASE_COMMIT + version-pinned shared scripts +
    THIS script + the 44 report dirs: delivered files copied pristine from the
    one-shot disk snapshot (metadata/evidence backfill reversed in place,
    round-trip verified); not-yet-delivered analysis files drill-synthesized
    (DRILL-SYNTH markers; isolated tree only). asm/pseudocode are required to
    exist (the L1 verification reads their real bytes)."""
    if stage is None:
        stage = _build_report_stage()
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
        for n in ("disassembly.asm", "pseudocode_ghidra.c"):
            rel = f"analysis/function_reports/{fid}/{n}"
            if rel not in stage:
                sys.exit(f"ROLLBACK-TEST FAIL: delivered export file missing on disk: "
                         f"{rel} (drills require the real asm bytes)")
            dst = os.path.join(td, rel)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            open(dst, "wb").write(stage[rel])
        synthesized = False
        for n in ("analysis.md", "metadata.json", "evidence.json"):
            rel = f"analysis/function_reports/{fid}/{n}"
            dst = os.path.join(td, rel)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            if rel in stage:
                b = stage[rel]
                if n in ("metadata.json", "evidence.json"):
                    b = _pristine_report(rel, b)
                open(dst, "wb").write(b)
            else:
                synthesized = True
        if synthesized:
            _synth_report_files(td, fid)


def _write_csv(path, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)


def _assert_untouched(td, pre):
    for x in TOUCHED:
        now = open(os.path.join(td, x), "rb").read()
        assert now == pre[x], f"TOUCHED file modified: {x}"


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p06b18refusal-")
    try:
        stage = _build_report_stage()
        # scenario a: pre-existing P06-B18 batch_tasks row
        _overlay_test_tree(td, stage)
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
        _overlay_test_tree(td, stage)
        sentinel = os.path.join(td, "analysis/function_reports/FUNC-0xa5dc60/metadata.json")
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
        # scenario c: the ISSUE-P06-056 constraint already appended
        # (partially executed run)
        _overlay_test_tree(td, stage)
        itp = os.path.join(td, "tracking/csv/issue_tracker.csv")
        rows = read_csv(itp)
        for _r in rows[1:]:
            if _r and _r[0] == "ISSUE-P06-056":
                _r[11] = _r[11] + ISSUE_056_CONSTRAINT
        _write_csv(itp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-c FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr and "ISSUE-P06-056" in r.stderr, \
            f"REFUSAL-c FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario d: the new ISSUE-P06-059 row already present (partially
        # executed run)
        _overlay_test_tree(td, stage)
        itp = os.path.join(td, "tracking/csv/issue_tracker.csv")
        rows = read_csv(itp)
        rows.append(build_issue_rows(T)[0])  # pre-seeded ISSUE-P06-059 row
        _write_csv(itp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-d FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr and "ISSUE-P06-059" in r.stderr, \
            f"REFUSAL-d FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        print("REFUSAL-TEST PASS: pre-seeded P06-B18 batch row -> ONE-SHOT GUARD refusal; "
              "pre-backfilled metadata target -> PRE-WRITE REFUSAL; pre-appended "
              "ISSUE-P06-056 constraint marker -> ONE-SHOT GUARD refusal naming the id; "
              "pre-seeded ISSUE-P06-059 row -> ONE-SHOT GUARD refusal naming the id; "
              "all four runs left every TOUCHED file byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def _norm_tree_bytes(blob, tree):
    return blob.replace(tree.encode(), b"<TREE>")


def _changeset_equal(a_bytes, b_bytes, tag):
    assert a_bytes == b_bytes, f"ROLLBACK-TEST FAIL: changeset differs: {tag}"


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p06b18rollback-a-")
    prod_ran = None
    td_b = None
    try:
        live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
        row = live.get(art_id(len(FUNCS), 0))
        prod_ran = (row is not None
                    and hashlib.sha256(open(os.path.abspath(__file__), "rb").read())
                    .hexdigest() == row[9])
        td_b = None
        stage = _build_report_stage()
        if not prod_ran:
            # pre-production: production-tree equality is impossible (the batch
            # is not registered yet) — assert determinism across two independent
            # drill trees instead, and say so in the PASS line
            td_b = tempfile.mkdtemp(prefix="p06b18rollback-b-")
        _overlay_test_tree(td, stage)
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
        # round 2: clean retry -> success; then the tree's own post-state
        # --verify must PASS in both modes (full post-B18 state in either case;
        # this in-tree verify is what catches a missed Phase-1 transform that
        # determinism comparison alone cannot see — the B15-R1 lesson)
        r2 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td], capture_output=True, text=True, cwd=td)
        assert r2.returncode == 0, f"ROLLBACK-TEST FAIL: retry failed: {r2.stderr[-600:]}"
        rv = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL),
                             "--root", td, "--verify"],
                            capture_output=True, text=True, cwd=td)
        assert rv.returncode == 0, \
            f"ROLLBACK-TEST FAIL: in-tree --verify failed: {rv.stderr[-600:]}"
        if prod_ran:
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
        else:
            _overlay_test_tree(td_b, stage)
            r2b = subprocess.run([sys.executable, "-I", os.path.join(td_b, SCRIPT_REL), T,
                                  "--root", td_b], capture_output=True, text=True, cwd=td_b)
            assert r2b.returncode == 0, \
                f"ROLLBACK-TEST FAIL: determinism tree run failed: {r2b.stderr[-600:]}"
            rvb = subprocess.run([sys.executable, "-I", os.path.join(td_b, SCRIPT_REL),
                                  "--root", td_b, "--verify"],
                                 capture_output=True, text=True, cwd=td_b)
            assert rvb.returncode == 0, \
                f"ROLLBACK-TEST FAIL: determinism-tree in-tree --verify failed: {rvb.stderr[-600:]}"
            for rel in REPORT_FILES + TOUCHED:
                ta = open(os.path.join(td, rel), "rb").read()
                tb = open(os.path.join(td_b, rel), "rb").read()
                if rel == SNAP:
                    aj = json.loads(ta)
                    bj = json.loads(tb)
                    aj.pop("root_used", None)
                    bj.pop("root_used", None)
                    assert aj == bj, f"ROLLBACK-TEST FAIL: snapshot determinism diff: {rel}"
                    continue
                if rel == REG:
                    ra = list(csv.reader(_norm_tree_bytes(ta, td).decode().splitlines()))
                    rb = list(csv.reader(_norm_tree_bytes(tb, td_b).decode().splitlines()))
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
                _changeset_equal(_norm_tree_bytes(ta, td), _norm_tree_bytes(tb, td_b), rel)
        # round 3: one-shot guard rerun refusal
        r3 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td], capture_output=True, text=True, cwd=td)
        assert r3.returncode != 0, "RERUN-TEST FAIL: rerun exited 0"
        assert "ONE-SHOT GUARD" in r3.stderr, \
            f"RERUN-TEST FAIL: guard message missing ({r3.stderr[-400:]})"
        if prod_ran:
            print("ROLLBACK-TEST PASS: injected final-gate failure rolled back every TOUCHED "
                  "file byte-identically and preserved row counts; clean retry succeeded with "
                  "the tree's own post-state --verify PASS; changeset byte-equal to the "
                  "production tree (root_used/path normalization only); third run refused by "
                  "the one-shot guard")
        else:
            print("ROLLBACK-TEST PASS (PRE-PRODUCTION MODE): injected final-gate failure "
                  "rolled back every TOUCHED file byte-identically and preserved row counts; "
                  "clean runs succeeded in two independent drill trees with byte-identical "
                  "changesets and in-tree post-state --verify PASS in BOTH trees (determinism "
                  "proxy — production-tree equality deferred until the batch is registered; "
                  "both trees built from one disk snapshot so parallel group edits cannot "
                  "split them; root/path normalization only); third run refused by the "
                  "one-shot guard")
    finally:
        shutil.rmtree(td, ignore_errors=True)
        if td_b is not None:
            shutil.rmtree(td_b, ignore_errors=True)


# ---------------------------------- main ------------------------------------

def main():
    global ROOT
    args = sys.argv[1:]
    if "--self-test" in args:
        assert_funcs_matches_tsv()
        _bad13 = ["EV-P06-X", "FUNC-0x0", "MOD-0", "DATA_FLOW", "E9", "src", "loc",
                  "arts", "c", "C", "S", "T"]  # 12 columns (evidence rows need 13)
        try:
            assert_cols([["h"] * 13, _bad13], 13, "selftest-negative-12col-ev")
            sys.exit("SELF-TEST FAIL: 12-column evidence row accepted")
        except SystemExit as e:
            if "col mismatch" not in str(e):
                raise
        _bad15 = ["V"] + ["x"] * 13  # 14 columns (validation_results rows need 16)
        try:
            assert_cols([["h"] * 16, _bad15], 16, "selftest-negative-14col-vr")
            sys.exit("SELF-TEST FAIL: 14-column validation_results row accepted")
        except SystemExit as e:
            if "col mismatch" not in str(e):
                raise
        try:
            assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-positive-16col")
            assert_cols([["h"] * 15, ["ok"] * 15], 15, "selftest-positive-15col")
            assert_cols([["h"] * 14, ["ok"] * 14], 14, "selftest-positive-14col")
            assert_cols([["h"] * 13, ["ok"] * 13], 13, "selftest-positive-13col")
        except SystemExit as e:
            sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
        # DB cross-check layer (P06-B10-R1 caliber): positive control on real
        # B18 bytes (FUNC-0xa5ed20, both direct rel32 calls, byte-recomputed
        # from the delivered asm at build time — build-time assertion confirmed
        # the recompute == the displayed targets == the frozen DB rows)
        _ga = {int("a5ed58", 16): int("97bfc0", 16),
               int("a5ed80", 16): int("471de0", 16)}
        _gd = [("0xa5ed58", "0x97bfc0"), ("0xa5ed80", "0x471de0")]
        check_db_callsites("SELFTEST-positive", dict(_ga), list(_gd))
        _neg = [
            ("missing-edge", _gd[:1]),                                    # one DB edge deleted
            ("phantom-edge", _gd + [("0xa5ee10", "0xdead000")]),          # extra DB edge
            ("duplicate-edge", _gd + [("0xa5ed58", "0x97bfc0")]),         # duplicate row
            ("target-tamper", [("0xa5ed58", "0x97bfc1")] + _gd[1:]),
        ]
        for _tag, _db in _neg:
            try:
                check_db_callsites("SELFTEST-" + _tag, dict(_ga), list(_db))
                sys.exit(f"SELF-TEST FAIL: DB-xcheck negative '{_tag}' was accepted")
            except SystemExit as e:
                if "DB-XCHECK FAIL" not in str(e):
                    raise
        # B13-R1 negatives (ISSUE-P06-053): a claims-schema entry WITHOUT a
        # confidence field must surface the explicit marker — never a default;
        # delivered fields pass through verbatim (A and the B15-legal B both)
        _nc = normalize_evidence_entries(
            {"claims": [{"claim": "c", "grade": "E2", "source": "s",
                         "verification": "VERIFIED"}]})
        assert _nc[0]["confidence"] == BF_NOCONF, \
            f"SELF-TEST FAIL: missing confidence defaulted to {_nc[0]['confidence']!r}"
        assert _nc[0]["confidence"] != "A", "SELF-TEST FAIL: default-A resurfaced"
        for _c in ("A", "B"):
            _wc = normalize_evidence_entries(
                {"claims": [{"claim": "c", "grade": "E2", "source": "s",
                             "verification": "VERIFIED", "confidence": _c}]})
            assert _wc[0]["confidence"] == _c, \
                f"SELF-TEST FAIL: delivered confidence {_c} not passed through"
        # group arithmetic: the DB-derived constants must compose
        assert sum(GROUP_REL32.values()) == REL32_TOTAL
        # claim uniqueness guard (B18 named function): 44 unique synthetic
        # claims pass; a duplicate is refused
        _raw_ok = {f"FUNC-{i:04d}": f"claim {i}" for i in range(44)}
        assert_claims_unique(_raw_ok)
        _raw_dup = dict(_raw_ok)
        _raw_dup["FUNC-0001"] = "claim 0"  # duplicate claim, still 44 entries
        try:
            assert_claims_unique(_raw_dup)
            sys.exit("SELF-TEST FAIL: duplicate claim accepted")
        except SystemExit as e:
            if "function-unique" not in str(e):
                raise
        # six-module module_tasks construction (B18 multi-module batch):
        # synthetic six-row table updates correctly (MOD-008 analyzed=8 with
        # the registered related=5 untouched); negatives = missing module row,
        # drifted pre-state, MOD-008 related drift
        _mt_rows = [["module_id"] + ["h"] * 13]
        for _m, _n, _rel in MT_MODULES:
            _mt_rows.append([_m, "n1", "n2", "n3", _rel, "0", "0", "0", "p",
                             "NOT_STARTED", "pred", "paths", "crit", ""])
        _mt_new = build_mt_updates(_mt_rows)
        for _m, _n, _rel in MT_MODULES:
            _row = next(r for r in _mt_new[1:] if r[0] == _m)
            assert _row[5] == str(_n) and _row[9] == "IN_PROGRESS" and _row[13], \
                (_m, _row[5], _row[9])
        _r8 = next(r for r in _mt_new[1:] if r[0] == "MOD-008")
        assert _r8[4] == "5", "SELF-TEST FAIL: MOD-008 registered related figure was touched"
        try:
            build_mt_updates([r for r in _mt_rows if r[0] != "MOD-012"])
            sys.exit("SELF-TEST FAIL: missing module row accepted")
        except SystemExit as e:
            if "module_tasks" not in str(e):
                raise
        _mt_bad = [r[:] for r in _mt_rows]
        for r in _mt_bad[1:]:
            if r[0] == "MOD-003":
                r[9] = "IN_PROGRESS"
        try:
            build_mt_updates(_mt_bad)
            sys.exit("SELF-TEST FAIL: drifted pre-state accepted")
        except SystemExit as e:
            if "NOT_STARTED" not in str(e):
                raise
        _mt_bad2 = [r[:] for r in _mt_rows]
        for r in _mt_bad2[1:]:
            if r[0] == "MOD-008":
                r[4] = "8"
        try:
            build_mt_updates(_mt_bad2)
            sys.exit("SELF-TEST FAIL: MOD-008 related drift accepted")
        except SystemExit as e:
            if "MOD-008" not in str(e):
                raise
        # ISSUE-056 constraint append (B18): positive = single-field append;
        # negatives = double-append refused, verify accepts the appended row,
        # verify refuses a row without the marker and a CLOSED row
        _r056 = ["ISSUE-P06-056", "REVIEW_FINDING/SECURITY_CREDENTIAL_EMBEDDED", "t",
                 "d", "fids", "MOD-022", "P1_HIGH", "MEDIUM", "OPEN", "S-X", "",
                 "密钥轮换（凭据已内嵌发布物，视同已泄露）+配置化迁移（外部注入：环境变量/"
                 "配置中心）；P10 动态验证前必须先完成处置", "", "arts", "T1", "T1", ""]
        _r056b = apply_056_constraint(_r056)
        assert len(_r056b) == 17 and ISSUE_056_MARKER in _r056b[11]
        for _j in range(17):
            if _j != 11:
                assert _r056b[_j] == _r056[_j], f"col {_j} drifted"
        try:
            apply_056_constraint(_r056b)
            sys.exit("SELF-TEST FAIL: double constraint append accepted")
        except SystemExit as e:
            if "already" not in str(e):
                raise
        _it_hdr = [["issue_id"] + ["h"] * 16]
        _it_pre = _it_hdr + [
            [i, "t", "t", "d", "f", "M", "P", "S", "OPEN", "S", "", "sol", "", "a",
             "T1", "T1", ""]
            for i in OPEN_ISSUE_IDS if i != "ISSUE-P06-056"]
        # new-issue record class (059): positive = the built row passes the
        # full discipline guard and verify_issue_rows accepts the eight-row
        # post-B18 table; negatives = missing 059 row, marker-less 056, CLOSED
        # 056, 16-column row, credential body in a field, non-OPEN status,
        # type/priority/severity drift
        _ir = build_issue_rows("2026-11-30T00:00:00Z")
        assert_issue_rows_clean(_ir)
        _it8 = _it_pre + [_r056b] + _ir
        verify_issue_rows(_it8)
        try:
            verify_issue_rows(_it_pre + [_r056b])  # 059 missing from the table
            sys.exit("SELF-TEST FAIL: missing issue row accepted by verify_issue_rows")
        except SystemExit as e:
            if "missing/duplicated" not in str(e):
                raise
        try:
            verify_issue_rows(_it_pre + [_r056] + _ir)
            sys.exit("SELF-TEST FAIL: verify accepted 056 without the constraint marker")
        except SystemExit as e:
            if "constraint" not in str(e):
                raise
        _r056d = list(_r056b)
        _r056d[8] = "CLOSED"
        try:
            verify_issue_rows(_it_pre + [_r056d] + _ir)
            sys.exit("SELF-TEST FAIL: verify accepted CLOSED 056")
        except SystemExit as e:
            if "OPEN" not in str(e):
                raise
        _ir_cols = [r[:] for r in _ir]
        _ir_cols[0] = _ir_cols[0][:16]
        try:
            assert_issue_rows_clean(_ir_cols)
            sys.exit("SELF-TEST FAIL: 16-column issue row accepted")
        except SystemExit as e:
            if "columns != 17" not in str(e):
                raise
        _ir_cred = [r[:] for r in _ir]
        _ir_cred[0][3] = _ir_cred[0][3] + " sk-abc123DEFxyz456"
        try:
            assert_issue_rows_clean(_ir_cred)
            sys.exit("SELF-TEST FAIL: credential body accepted in issue row")
        except SystemExit as e:
            if "credential-body" not in str(e):
                raise
        _ir_closed = [r[:] for r in _ir]
        _ir_closed[0][8] = "CLOSED"
        try:
            assert_issue_rows_clean(_ir_closed)
            sys.exit("SELF-TEST FAIL: non-OPEN issue row accepted")
        except SystemExit as e:
            if "status" not in str(e):
                raise
        _ir_type = [r[:] for r in _ir]
        _ir_type[0][1] = "REVIEW_FINDING/OTHER"
        try:
            assert_issue_rows_clean(_ir_type)
            sys.exit("SELF-TEST FAIL: drifted issue type accepted")
        except SystemExit as e:
            if "type/priority/severity" not in str(e):
                raise
        # the shape mention passes the guard, a real key body does not (the
        # exact boundary of the AGENTS §12 no-reproduction rule)
        assert not CRED_RE.search("以 \"Bearer sk-…\" 形态硬编码")
        assert CRED_RE.search("Bearer sk-abc123DEFxyz456")
        # delivered verification_status vocabulary (B12/B15 lineage, three
        # values): all three pass (HYPOTHESIS and PARTIAL_VERIFIED are the
        # honest-documentation precedents, not defects); out-of-vocabulary
        # values (bare PARTIAL / FAILED / PARTIALLY_VERIFIED) refused with the
        # vocabulary named at the refusal site
        assert_entry_statuses("SELFTEST-status-ok", [
            {"claim": "c1", "level": "E2", "confidence": "B",
             "verification_status": "VERIFIED"},
            {"claim": "c2", "level": "E2", "confidence": "B",
             "verification_status": "PARTIAL_VERIFIED"},
            {"claim": "c3", "level": "E2", "confidence": "B",
             "verification_status": "HYPOTHESIS"},
        ])
        assert_entry_statuses("SELFTEST-status-ok-prefix", [
            {"claim": "c4", "level": "E2", "confidence": "B",
             "verification_status": "VERIFIED_PARTIAL"}])
        for _bad in ("PARTIAL", "FAILED", "PARTIALLY_VERIFIED"):
            try:
                assert_entry_statuses("SELFTEST-status-bad",
                                      [{"claim": "c", "level": "E2", "confidence": "B",
                                        "verification_status": _bad}])
                sys.exit(f"SELF-TEST FAIL: out-of-vocabulary status {_bad!r} accepted")
            except SystemExit as e:
                if "outside the delivered vocabulary" not in str(e):
                    raise
        print("SELF-TEST PASS: funcs_full.tsv line-identity asserted (44/44, sha "
              f"{TSV_SHA256[:12]}...); production assert_cols rejects the 12-col "
              "evidence row and the 14-col validation_results row and accepts "
              "well-formed rows; DB cross-check layer: positive control accepted "
              "(real FUNC-0xa5ed20 bytes, both 2 callsite/target pairs) and four "
              "negatives (missing-edge / phantom-edge / duplicate-edge / "
              "target-tamper) all refused with DB-XCHECK FAIL; confidence "
              "schema-transparency: claims-schema entry without the field surfaces "
              "未提供 (never default A) and delivered A/B fields pass through "
              "verbatim (ISSUE-P06-053 negative); group rel32 arithmetic "
              "114+84+31==229; claim uniqueness guard passes 44-unique and refuses "
              "a duplicate; six-module module_tasks construction updates all six "
              "rows (MOD-008 analyzed=8 with the registered related=5 untouched) "
              "and refuses missing-row / drifted-pre-state / related-drift; ISSUE-"
              "056 constraint append: single-field append verified, double-append "
              "refused, verify accepts the appended OPEN row and refuses a "
              "marker-less or CLOSED row; issue class 059: built row passes the "
              "discipline guard (17 cols / OPEN / session / empty closure fields / "
              "batch function id / type-priority-severity pins), verify accepts the "
              "eight-row table and negatives refused (missing row, 16-col row, "
              "synthetic credential body in a field, CLOSED status, drifted type); "
              "the \"Bearer sk-…\" shape mention passes "
              "CRED_RE while a real key body matches (AGENTS §12 boundary); "
              "verification_status vocabulary {VERIFIED*, PARTIAL_VERIFIED, "
              "HYPOTHESIS}: all three values + VERIFIED_ prefix pass, bare "
              "PARTIAL / FAILED / PARTIALLY_VERIFIED refused with the vocabulary "
              "named (B12/B15 lineage)")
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
        assert_funcs_matches_tsv()
        verify_all(reg_byid)
        verify_issue_rows(read_csv(f"{ROOT}/{IT}"))
        print(f"VERIFY PASS: 44/44 functions two-layer verified (L1 ASM "
              f"self-consistency: last-instruction exclusive end == metadata end == "
              f"funcs_full.tsv column 4 asserted DIRECTLY per function (no "
              f"calibration in this batch); body == end-entry; slot caliber "
              f"re-derived (entry+slot==next-entry) and declared; three read-only "
              f"file pins == disk; export log == delivered; L2 DB cross-check: "
              f"229/229 callsite/target pairs bidirectionally equal to the frozen "
              f"DB CALL_DIRECT/DIRECT rows of {DB_EDGES_ART}; group totals rel32 "
              f"a={GROUP_REL32['a']}/b={GROUP_REL32['b']}/c={GROUP_REL32['c']} "
              f"(40/44 functions carry at least one direct rel32 call; the four "
              f"zero-direct-call functions FUNC-0xa5e200/FUNC-0xd1c4a0/"
              f"FUNC-0xd1c4c0/FUNC-0xd1c4e0 registered as-is); no family census "
              f"(per the B15-R1 wording discipline); EV confidence column == "
              f"schema-derived confidence for 44/44 (no-default guard per "
              f"ISSUE-P06-053); issues 050/051/052/055/056/057/058/059 present "
              f"OPEN exactly once, 056 carrying the appended P10 gate constraint "
              f"and 059 matching the registered DATA_RACE_SUSPECT shape) "
              f"against {ROOT}")
        return

    if "--check-deliverables" in args:
        assert_funcs_matches_tsv()
        missing, problems = check_deliverables()
        if missing:
            print(f"MISSING ({len(missing)} of {5 * len(FUNCS)} report files) — "
                  "informational: the parallel analysis groups may still be delivering")
            byf = {}
            for fid, n in missing:
                byf.setdefault(fid, []).append(n)
            for fid in sorted(byf):
                print(f"  [MISSING] {fid}: {', '.join(byf[fid])}")
        else:
            print(f"MISSING: none — all {5 * len(FUNCS)} report files present")
        if problems:
            print(f"PROBLEMS ({len(problems)}): schema defects in DELIVERED files "
                  "(production would refuse):")
            for fid, det in problems:
                print(f"  [PROBLEM] {fid}: {det}")
            sys.exit(1)
        print("PROBLEMS: none among delivered files")
        if missing:
            print("CHECK-DELIVERABLES: incomplete delivery only (missing files are "
                  "not a failure); delivered files are schema-clean so far")
        else:
            print("CHECK-DELIVERABLES PASS: all deliverables present and schema-clean")
        return

    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit("usage: p06_b18_register.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert iso_ok(T), T
    TODAY = T[:10]

    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    if "--test-rollback" in args:
        run_test_rollback(T)
        return
    inject_gate = "--inject-final-gate" in args

    PREV_PLAN = ("B17 待外部复审。下一批：P1_HIGH/P2 按优先级推进（候选见 module_tasks；"
                 "P10 候选清单随 notes 维护）")
    NEXT_PLAN = ("B18 待外部复审。下一批：按剩余模块优先级推进（候选见 module_tasks；"
                 "P10 候选清单随 notes 维护，含 056 处置门禁）")
    VR_KEEP_TS = "2026-11-30T04:35:34Z"   # the single VAL-P03-002 row (B15-R1 state)
    VAL002 = "VAL-P06-002"
    VAL002_FOLLOW = "；executed_at 跟随 v52 快照（B18）"

    # ---- ONE-SHOT pre-flight: FIVE record classes + markers, BEFORE any write ----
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
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    _it0 = read_csv(f"{ROOT}/{IT}")
    _i056 = [r for r in _it0[1:] if r and r[0] == "ISSUE-P06-056"]
    if len(_i056) != 1:
        _hits.append("issue_tracker: ISSUE-P06-056 row missing/duplicated")
    elif ISSUE_056_MARKER in _i056[0][11]:
        _hits.append("issue_tracker: ISSUE-P06-056 constraint already appended")
    _inew = [r[0] for r in _it0[1:] if r and r[0] in NEW_ISSUE_IDS]
    if _inew:
        _hits.append("issue_tracker: " + "/".join(_inew))
    if _ck0.get("last_completed_task_id") == TASK:
        _hits.append("checkpoint: last_completed_task_id already P06-B18")
    if f"（{SESSION}" in _ck0.get("notes", "") or f"({SESSION}" in _mf0.get("notes", ""):
        _hits.append("checkpoint/manifest: P06-B18 paragraph already present")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: this run continues exactly from the P06-B16-R2 state ----
    if _ck0.get("last_completed_task_id") != "P06-B16-R2" \
            or _ck0.get("last_session_id") != "S-20261130-009" \
            or _ck0.get("current_batch_id") != "P06-B16-R2":
        sys.exit(f"PRECONDITION REFUSAL: checkpoint not at the P06-B16-R2 state "
                 f"(last_completed_task_id={_ck0.get('last_completed_task_id')}, "
                 f"last_session_id={_ck0.get('last_session_id')}, "
                 f"current_batch_id={_ck0.get('current_batch_id')})")
    if _ck0.get("pending_task_ids") != [] \
            or _ck0.get("blocked_task_ids") != [] \
            or _ck0.get("open_issue_ids") != OPEN_ISSUE_IDS:
        sys.exit(f"PRECONDITION REFUSAL: pending/blocked/open drifted "
                 f"(pending={_ck0.get('pending_task_ids')}, "
                 f"blocked={_ck0.get('blocked_task_ids')}, "
                 f"open={_ck0.get('open_issue_ids')})")
    if _ck0.get("next_session_plan") != PREV_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint next_session_plan drifted")
    _r036 = reg_byid.get("ART-P06-036")
    _r002 = reg_byid.get("ART-P02-002")
    if _r036 is None or _r036[10] != "51" or _r002 is None or _r002[10] != "21":
        sys.exit(f"PRECONDITION REFUSAL: registry base versions drifted "
                 f"(036={_r036 and _r036[10]}, 002={_r002 and _r002[10]})")
    if len(ar0) - 1 != 2911 or ar0[-1][0] != "ART-P06-2833":
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={ar0[-1][0]}; expected 2911 / "
                 f"ART-P06-2833)")
    _ev0 = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(_ev0, 13, "evidence_registry(pre)")
    if len(_ev0) - 1 != 593 or _ev0[-1][0] != "EV-P06-557":
        sys.exit(f"PRECONDITION REFUSAL: evidence_registry state drifted "
                 f"(rows={len(_ev0) - 1}, tail={_ev0[-1][0]}; expected 593 / "
                 f"EV-P06-557)")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}"))
    if _snap0.get("rows_total") != 2911 or _snap0.get("result") != "PASS" \
            or _snap0.get("drift") != [] or _snap0.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: VAL-P06-002 snapshot state drifted "
                 f"(rows_total={_snap0.get('rows_total')}, result={_snap0.get('result')}, "
                 f"drift={_snap0.get('drift')}, missing={_snap0.get('missing')}; "
                 f"expected v51 2911-row 0-drift PASS)")
    _mt0 = read_csv(f"{ROOT}/{MT}")
    assert_cols(_mt0, 14, "module_tasks(pre)")
    _mt_pre = {r[0]: r for r in _mt0[1:] if r and r[0] in {m[0] for m in MT_MODULES}}
    if len(_mt_pre) != 6:
        sys.exit(f"PRECONDITION REFUSAL: module_tasks six-row state drifted "
                 f"(found {sorted(_mt_pre)})")
    for _m, _n, _rel in MT_MODULES:
        _r = _mt_pre[_m]
        if _r[9] != "NOT_STARTED" or _r[5] != "0" or _r[4] != _rel:
            sys.exit(f"PRECONDITION REFUSAL: module_tasks {_m} not at the "
                     f"NOT_STARTED/analyzed=0/related={_rel} state ({_r})")
    _itc = read_csv(f"{ROOT}/{IT}")
    assert_cols(_itc, 17, "issue_tracker(pre)")
    if len(_itc) - 1 != 100 or _itc[-1][0] != "ISSUE-P06-058":
        sys.exit(f"PRECONDITION REFUSAL: issue_tracker state drifted "
                 f"(rows={len(_itc) - 1}, tail={_itc[-1][0]}; expected 100 / "
                 f"ISSUE-P06-058)")
    if len(_i056) != 1 or _i056[0][8] != "OPEN" \
            or ISSUE_056_MARKER in _i056[0][11]:
        sys.exit(f"PRECONDITION REFUSAL: ISSUE-P06-056 not at the OPEN/no-constraint "
                 f"state (rows={len(_i056)}, status={_i056 and _i056[0][8]!r}, "
                 f"marker={'present' if _i056 and ISSUE_056_MARKER in _i056[0][11] else 'absent'})")
    _present_new = [r[0] for r in _itc[1:] if r and r[0] in NEW_ISSUE_IDS]
    if _present_new:
        sys.exit(f"PRECONDITION REFUSAL: issue_tracker already carries "
                 f"{_present_new} (registration target spent)")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _p3 = [r for r in _vr0[1:] if r and r[0] == "VAL-P03-002"]
    if len(_p3) != 1 or _p3[0][14] != VR_KEEP_TS or _p3[0][10] != "PASS":
        sys.exit(f"PRECONDITION REFUSAL: VAL-P03-002 not at the B15-R1 single-row "
                 f"state (rows={len(_p3)}, executed_at={_p3 and _p3[0][14]!r}, "
                 f"result={_p3 and _p3[0][10]!r}; expected 1 row @ {VR_KEEP_TS} PASS)")
    _v2 = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2) != 1 or _v2[0][14] != _snap0.get("executed_at") \
            or VAL002_FOLLOW in _v2[0][15]:
        sys.exit(f"PRECONDITION REFUSAL: {VAL002} not at the coupled v51 state "
                 f"(rows={len(_v2)}, executed_at={_v2 and _v2[0][14]!r} vs snapshot "
                 f"{_snap0.get('executed_at')!r}, "
                 f"marker={'present' if _v2 and VAL002_FOLLOW in _v2[0][15] else 'absent'})")
    _assert_script_matches_registry(ar0)
    assert_funcs_matches_tsv()

    # ---- pre-write refusal (B9..B18 shape: backfill targets must be pristine) ----
    _backfilled = [p for p in BACKFILLED
                   if os.path.exists(f"{ROOT}/{p}")
                   and json.load(open(f"{ROOT}/{p}", encoding="utf-8")).get("session_id") is not None]
    if _backfilled:
        sys.exit("PRE-WRITE REFUSAL: backfill target(s) already registered (session_id "
                 "non-null — fully or partially executed run): " + "; ".join(_backfilled))
    _missing = [p for p in REPORT_FILES if not os.path.exists(f"{ROOT}/{p}")]
    if _missing:
        sys.exit("PRE-WRITE REFUSAL: expected delivered report file(s) missing: "
                 + "; ".join(_missing[:8])
                 + (f" (+{len(_missing) - 8} more)" if len(_missing) > 8 else ""))

    # ---- deliverables precheck (same function as --check-deliverables) ----
    _cd_missing, _cd_problems = check_deliverables()
    if _cd_missing:
        sys.exit("PRE-WRITE REFUSAL: deliverables precheck found missing file(s): "
                 + "; ".join(f"{f}/{n}" for f, n in _cd_missing[:8])
                 + (f" (+{len(_cd_missing) - 8} more)" if len(_cd_missing) > 8 else ""))
    if _cd_problems:
        sys.exit("PRE-WRITE REFUSAL: deliverables precheck found schema problem(s):\n"
                 + "\n".join(f"  {f}: {d}" for f, d in _cd_problems[:12])
                 + (f"\n  (+{len(_cd_problems) - 12} more)" if len(_cd_problems) > 12 else ""))

    # ================= Phase 1: read-only build =================
    verify_all(reg_byid, evrows=None)  # EV rows do not exist yet; guarded below

    ar_ids = set(reg_byid)
    _want = {art_id(fi, i) for fi in range(len(FUNCS) + 1) for i in range(5)
             if not (fi == len(FUNCS) and i > 0)}
    _clash = sorted(_want & ar_ids)
    assert not _clash, f"ART id clash: {_clash[:5]}"
    final_rows = len(ar0) - 1 + 221  # 220 report artifacts + script row
    assert final_rows == FINAL_ROWS, final_rows

    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(pre)")
    ev_ids = {r[0] for r in ev[1:]}
    _ev_clash = sorted({ev_id(i) for i in range(len(FUNCS))} & ev_ids)
    assert not _ev_clash, f"EV id clash: {_ev_clash}"
    new_ev = [row[:] for row in ev]

    fp = read_csv(f"{ROOT}/{FP}")
    assert_cols(fp, 15, "function_progress(pre)")
    _fpid = {r[0]: r for r in fp[1:]}
    _fpmiss = [f[0] for f in FUNCS if f[0] not in _fpid]
    _fpbad = [f[0] for f in FUNCS if f[0] in _fpid
              and (_fpid[f[0]][1] != "F01_DISCOVERED" or _fpid[f[0]][2] != "R00_NOT_STARTED")]
    if _fpmiss or _fpbad:
        sys.exit(f"PRECONDITION REFUSAL: function_progress drift "
                 f"(missing={_fpmiss[:5]}, wrong-state={_fpbad[:5]})")
    new_fp = [row[:] for row in fp]

    mt = read_csv(f"{ROOT}/{MT}")
    assert_cols(mt, 14, "module_tasks(pre)")
    new_mt = [row[:] for row in mt]

    new_bt = [row[:] for row in _bt0]
    new_pt = [row[:] for row in _pt0]
    new_sh = [row[:] for row in _sh0]
    new_it = [row[:] for row in _itc]

    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results(pre)")
    new_vr = [row[:] for row in vr]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == VAL002]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024；B18 耦合 v52 快照）
    new_vr[v2i[0]][15] += VAL002_FOLLOW

    new_c = json.loads(json.dumps(_ck0))
    new_m = json.loads(json.dumps(_mf0))

    # ---- mechanical extraction over the batch (stratification guard) ----
    RAW = {}
    LVL = {}
    ST = {}
    CONF = {}
    HYP = {}
    ROLE = {}
    for f in FUNCS:
        fid = f[0]
        c, lv, st, cf = load_best_claim(fid)
        RAW[fid] = c
        LVL[fid] = lv
        ST[fid] = st
        CONF[fid] = cf
        ROLE[fid] = load_role(fid)
        evj = json.load(open(f"{ROOT}/analysis/function_reports/{fid}/evidence.json",
                             encoding="utf-8"))
        lst = evj.get("claims") or evj["entries"]
        HYP[fid] = any(e.get("verification", e.get("verification_status")) == "HYPOTHESIS"
                       for e in lst)
    assert set(LVL.values()) <= set(RANK), "top levels must be E1..E5"
    assert set(CONF.values()) <= {BF_NOCONF} | set(ALLOWED_CONF), \
        "confidences must be schema-derived (A/B) or the explicit 未提供 marker"
    assert_claims_unique(RAW)
    _lvl_cnt = Counter(LVL.values())
    _conf_cnt = Counter(CONF.values())
    _st_cnt = Counter(ST.values())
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

    # ---- evidence registry rows (this batch; zero-padded; NEUTRAL per-function
    #      notes: one per-module neutral batch line + the delivered-metadata-
    #      derived role; NO cross-function semantic summary — B15-R1 wording
    #      discipline) ----
    for fi, (fid, _name, _entry, _end, _ninstr, _src, mod, _cat, _log) in enumerate(FUNCS):
        note = MODULE_EV_PREFIX[mod] + f"；本函数 role（交付 metadata 派生）：{ROLE[fid]}"
        if ST[fid] == "PARTIAL_VERIFIED":
            note += EV_DISCLOSE_PV
        if HYP[fid]:
            note += EV_DISCLOSE_HYP
        if CONF[fid] == BF_NOCONF:
            note += EV_DISCLOSE_NOCONF
        new_ev.append([ev_id(fi), fid, mod,
                       "DATA_FLOW",
                       LVL[fid], "original/app",
                       f"analysis/function_reports/{fid}/ (asm 逐坐标+analysis.md)",
                       ";".join(art_id(fi, i) for i in range(5)),
                       RAW[fid], CONF[fid], ST[fid], T, note])
    assert_cols(new_ev, 13, "evidence_registry(new)")
    # R1 resident guard against the candidate rows, pre-write (ISSUE-P06-053)
    verify_ev_confidence({r[0]: r for r in new_ev[1:]})

    # ---- issue_tracker: the ISSUE-P06-056 row's proposed_solution gets the
    #      appended P10 gate constraint (single-field append; the other 99
    #      pre-registration rows and every other column stay byte-identical),
    #      and the new ISSUE-P06-059 row is appended (B12 precedent, OPEN) ----
    _i056i = [i for i, r in enumerate(new_it) if r and r[0] == "ISSUE-P06-056"]
    assert len(_i056i) == 1
    new_it = [apply_056_constraint(r) if i == _i056i[0] else r[:]
              for i, r in enumerate(new_it)]
    new_it.extend(build_issue_rows(T))
    _chg = [(k, j) for k, (a, b) in enumerate(zip(_itc, new_it))
            for j in range(17) if a[j] != b[j]]
    assert _chg == [(_i056i[0], 11)], \
        f"issue_tracker diff drifted (expected single-field 056 append): {_chg}"
    assert new_it[-1] == build_issue_rows(T)[0]
    assert_issue_rows_clean(new_it[-1:])
    assert_cols(new_it, 17, "issue_tracker(new)")

    # ---- function_progress rows ----
    fpid = {r[0]: i for i, r in enumerate(new_fp)}
    for fi, (fid, _name, _entry, _end, _ninstr, _src, mod, _cat, _log) in enumerate(FUNCS):
        i = fpid[fid]
        r = new_fp[i]
        assert r[1] == "F01_DISCOVERED" and r[2] == "R00_NOT_STARTED", (fid, r[1], r[2])
        r[1] = "F06_SEMANTIC_ANALYZED"
        r[2] = "R01_SOURCE_IDENTIFIED"
        r[9] = "ANALYSIS_VERIFIED"
        r[10] = SESSION
        r[11] = T
        r[13] = ";".join(art_id(fi, k) for k in range(5))
        r[14] = FP_NOTE[mod]
    assert_cols(new_fp, 15, "function_progress(new)")

    # ---- module_tasks: six modules reach analyzed coverage per the
    #      function_master actuals (B14 multi-module precedent; MOD-008
    #      carries the registered related=5-vs-master-8 discrepancy note) ----
    new_mt = build_mt_updates(new_mt)
    assert_cols(new_mt, 14, "module_tasks(new)")

    # ---- batch_tasks P06-B18 ----
    FIDS = ";".join(f[0] for f in FUNCS)
    new_bt.append([BATCH, MOD_LIST,
                   "六模块多模块批 44 函数语义分析（cache 27/log 8/kafka_reporter 5/"
                   "config 1/util 1/code 2；三导出组并行：a 27/b 13/c 4）",
                   "adaptive_multi_module_three_groups",
                   FIDS, 44,
                   "MIXED(指令 2-223；41 PROJECT_BUSINESS+3 THIRD_PARTY 闭包；"
                   "44/44 反编译成功)",
                   "P06-B16-R2", "1", "1", "COMPLETED", SESSION,
                   "ghidra_proj/export_p06_b18_a.log;ghidra_proj/export_p06_b18_b.log;"
                   "ghidra_proj/export_p06_b18_c.log;"
                   "analysis/disassembly/db(ART-P04-009 call_edges 钉扎);"
                   "tracking/csv/function_master.csv(ART-P02-001);B1..B17 批次报告;"
                   "ghidra_proj/tpg_app.gpr",
                   f"analysis/function_reports/FUNC-0xa5dc60..FUNC-0xdf1b20(ART-P06-{ART_BASE}.."
                   f"ART-P06-{ART_BASE + 219});ghidra_proj/export_p06_b18_a.log;"
                   "ghidra_proj/export_p06_b18_b.log;ghidra_proj/export_p06_b18_c.log;"
                   "tracking/csv/function_progress.csv",
                   "44/44 asm+伪代码+ELF 解码一致（44/44 反编译成功）；229 条直呼 rel32 两层"
                   "自证==DB 边（a 114/b 84/c 31；L1 逐条字节重算+L2 与冻结 DB "
                   "CALL_DIRECT/DIRECT 逐调用点双向集合相等，--verify 可复跑，总数由 DB "
                   "推导钉扎；40/44 函数含直呼，4 个零直呼函数 FUNC-0xa5e200/"
                   "FUNC-0xd1c4a0/FUNC-0xd1c4c0/FUNC-0xd1c4e0 如实登记）；边界口径："
                   "funcs_full.tsv end 列==asm 末条指令推导排他端==metadata end 直等"
                   "（本批无勘误；Ghidra 导出头 body_end 标签仍为 -1 旧口径，头标签未采信"
                   "沿 B14/B15/B16 先例）；44 全量程序化核验；双轨状态 F06+R01 落表",
                   "①多模块批沿 B14 先例：module_tasks 六行各自 IN_PROGRESS，analyzed 按"
                   "函数册面实际 27/1/5/8/1/2（MOD-008 册面差异注记：related=5 而 "
                   "function_master 实为 8，以 function_master 为准、册面 related 不动，"
                   "沿 MOD-006/MOD-022 先例两口径并记）；②MOD-008 含 3 个 THIRD_PARTY "
                   "闭包（FUNC-0xd1c4a0/FUNC-0xd1c4c0/FUNC-0xd1c4e0，logger.go:56/145/"
                   "139）沿交付分类正常登记；③本批 funcs_full.tsv end 列已=末条指令推导"
                   "排他端（主会话按末条指令算好交付），metadata==asm==TSV 直等断言，无"
                   "校准代数；④登记区间实查：ART 尾 2833→本批 2834..3053+3054 载体、"
                   "EV 558..601（登记前空闲号断言）；⑤本会话双主题同录：B16-R2+B17 外审"
                   "通过（B16-R2 登记条件闭环；B17 分析交付通过+三项关注指令）+"
                   "ISSUE-P06-056 P10 门禁约束落档（外审明令：凭据轮换+配置化迁移完成处置"
                   "前不得进行涉及真实上游的动态验证；约束追加至 056 solution 字段，其余 "
                   "99 行零触碰；本批新增 ISSUE-P06-059 BEHAVIORAL_DEFECT/"
                   "DATA_RACE_SUSPECT（log.New 数据竞争嫌疑 P2_HIGH/MEDIUM，沿 B12 "
                   "先例正式登记 OPEN，asm 坐标本会话复核成立，处置=P10 并发时序矩阵"
                   "验证（沿 050 落档形态）+sync.Once/读侧加锁方向））；⑥MOD-009 依赖闭环注记：util.ContextIsNil"
                   "（FUNC-0xd174c0）本批 F06，B15 MOD-006 intid 88 族此前仅记录契约；"
                   "逐函数语义以各函数交付件为准（本批不设整包级模板化概括）"])
    assert_cols(new_bt, 16, "batch_tasks(new)")

    # ---- project_tasks P06-B18 ----
    new_pt.append([TASK, "P06",
                   "P06-B18 六模块多模块批 44 函数语义分析（cache/log/kafka_reporter/"
                   "config/util/code；三导出组并行）",
                   "P06-B16-R2 后按 checkpoint 计划启动：剩余模块按优先级一批推进"
                   "（MOD-003 cache 27+MOD-008 log 8+MOD-007 kafka_reporter 5+MOD-004 "
                   "config 1+MOD-009 util 1+MOD-012 code 2）；229 条直呼 rel32 两层"
                   "自证==冻结 DB 边",
                   "P06-B16-R2", "", "COMPLETED", "AI", BATCH,
                   "ghidra_proj/export_p06_b18_a.log;ghidra_proj/export_p06_b18_b.log;"
                   "ghidra_proj/export_p06_b18_c.log;"
                   "analysis/disassembly/db(ART-P04-009 call_edges 钉扎);B1..B17 批次报告",
                   f"{SCRIPT_REL};automation/validators/p06_registry_validation.json;"
                   "analysis/function_reports/FUNC-0xa5dc60..FUNC-0xdf1b20;tracking/csv/"
                   "*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "44/44 反编译成功；229 条直呼 rel32 两层自证==DB 边（a 114/b 84/"
                   "c 31；L1 字节重算+L2 与冻结 DB CALL_DIRECT/DIRECT 逐调用点双向集合相等，"
                   "--verify 可复跑）；end 口径=TSV end 列直等无勘误；44 全量程序化核验；"
                   "双轨状态 F06+R01 落表",
                   T, T,
                   "①逐函数语义以交付件为准，注册措辞不设家族/整包概括（B15-R1 措辞纪律）；"
                   "②多模块批沿 B14 先例：module_tasks 六行 IN_PROGRESS、analyzed "
                   "27/1/5/8/1/2（MOD-008 册面差异注记 related=5 vs function_master 8，"
                   "以 function_master 为准）；③end 口径本批无勘误（TSV==asm==metadata "
                   "直等；Ghidra 头标签 -1 旧口径未采信）；④登记区间实查（ART 尾 2833→"
                   "本批 2834..3054；EV 558..601）；⑤双主题同录：B16-R2+B17 外审通过+"
                   "ISSUE-P06-056 P10 门禁约束落档（056 solution 追加约束句，其余 99 行"
                   "零触碰）；⑥EV-P06-558..601（44 函数逐函数一条，登记前空闲号断言，"
                   "EV notes=中性模块批行+交付 metadata 派生 role）；function_progress "
                   "44 行 F06+R01；ART-P02-002 v22 重登记；六模块 module_tasks "
                   "IN_PROGRESS 待复审；关联字段回填 88 文件（44×metadata.json/"
                   "evidence.json）；⑦MOD-009 依赖闭环注记（ContextIsNil 本批 F06，"
                   "B15 intid 88 族契约闭环）；⑧新增 ISSUE-P06-059（log.New 数据竞争"
                   "嫌疑 P2_HIGH/MEDIUM，沿 B12 先例正式登记 OPEN）；既有 "
                   "ISSUE-P06-050/051/052/055/056/057/058 保持 OPEN"])
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- session_history S-20261130-010 ----
    new_sh.append([SESSION, TODAY,
                   "P06-B18 六模块多模块批 44 函数语义分析（三导出组并行：a 27/b 13/c 4）",
                   "P06", BATCH, FIDS,
                   "会话双主题：（一）B16-R2+B17 外审通过同录——B16-R2 登记条件闭环"
                   "（ART-P06-2832/2833 补登记+036 v51 快照 2911 行 0 drift+VAL-P06-002 "
                   "跟随 v51）；B17 分析交付通过+三项关注指令（ISSUE-P06-056/057/058 登记"
                   "形态确认）。ISSUE-P06-056 P10 门禁约束落档：外审明令『凭据轮换+配置化"
                   "迁移完成处置前，不得进行涉及真实上游的动态验证』——本约束追加至 056 "
                   "solution 字段（更新 OPEN 行单列追加，其余 99 行与其余列零触碰），并"
                   "纳入 P10 候选清单门禁（P10 候选清单随 notes 维护，含 056 处置门禁）。"
                   "（二）P06-B18 批次：B17 后按剩余模块优先级启动六模块多模块批 44 函数"
                   "语义分析（沿 B14 多模块先例），三导出组并行（a 27 MOD-003 cache/"
                   "b 13 MOD-008 log+MOD-007 kafka_reporter/c 4 MOD-004 config+"
                   "MOD-009 util+MOD-012 code）。文件构成（DWARF decl_file 口径）"
                   "redis.go 27/config.go 1/reporter.go 5/log.go 5+logger.go 3/"
                   "common.go 1/code.go 2；指令数跨度 2–223、槽位尺寸跨度 32–1344B"
                   "（function_master.function_size 口径）；MOD-008 含 3 个 THIRD_PARTY "
                   "闭包（FUNC-0xd1c4a0/FUNC-0xd1c4c0/FUNC-0xd1c4e0，logger.go:56/145/"
                   "139）沿交付分类正常登记；MOD-008 册面差异注记：related=5 而 "
                   "function_master 实为 8，以 function_master 为准 analyzed=8、册面 "
                   "related 数字不动（沿 MOD-006/MOD-022 先例两口径并记）；逐函数语义以"
                   "各函数交付件为准，本批不设跨函数家族概括（B15-R1 外审措辞纪律）。"
                   "229 条直呼 rel32 两层自证==冻结 DB 边（L1 逐条字节重算+L2 与冻结 DB "
                   "CALL_DIRECT/DIRECT 逐调用点双向集合相等；a 114/b 84/c 31，总数由 DB "
                   "推导钉扎，--verify 可复跑；40/44 函数含直呼 rel32，4 个零直呼函数 "
                   "FUNC-0xa5e200/FUNC-0xd1c4a0/FUNC-0xd1c4c0/FUNC-0xd1c4e0 如实登记）；"
                   "边界口径：funcs_full.tsv end 列已=末条指令推导排他端（主会话按末条"
                   "指令算好交付），metadata==asm==TSV 直等逐函数断言，无校准代数（Ghidra "
                   "导出头 body_end 标签仍为 -1 旧口径，头标签未采信沿 B14/B15/B16 先例）；"
                   "登记区间实查：ART 尾 2833→本批 ART-P06-2834..3053+3054 载体、"
                   "EV-P06-558..601（登记前空闲号断言）。落登记：ART-P06-2834..3054；"
                   "EV-P06-558..601；function_progress 44 行 F06+R01；module_tasks 六行 "
                   "IN_PROGRESS 待复审（MOD-008 含册面差异注记；analyzed 27/1/5/8/1/2）；"
                   "ART-P02-002 v22；036 v52 快照；VAL-P06-002 executed_at 跟随 v52；"
                   "关联字段回填 88 文件。MOD-009 依赖闭环注记：util.ContextIsNil"
                   "（FUNC-0xd174c0）本批 F06——B15 MOD-006 intid 88 族此前仅以外部依赖"
                   "记录其调用契约，依赖链闭环。演练：--self-test+--check-deliverables+"
                   "--test-refusal 四场景+--test-rollback（清跑后树内 --verify PASS，"
                   "B15-R1 教训入制）+一次性守卫重跑拒绝。本批新增 ISSUE-P06-059 "
                   "BEHAVIORAL_DEFECT/DATA_RACE_SUSPECT（组 b 发现按 B12 先例正式登记 "
                   "OPEN：log.New FUNC-0xd1c0c0 双检锁缓存读侧无锁 map 访问——锁外 "
                   "mapaccess2_faststr @0xd1c16f 与持锁 mapassign_faststr @0xd1c329 "
                   "并发嫌疑，mlog@0x2262390/mmux@0x2299110，静态语义定位置信 A 结构/"
                   "B 触发频率，P2_HIGH/MEDIUM，P10 并发时序矩阵验证（沿 050 落档形态）+"
                   "修复方向 sync.Once 或读侧加锁）；既有 ISSUE-P06-050/051/052/055/"
                   "056/057/058 保持 OPEN（056 solution 追加 P10 门禁约束句）；"
                   "原源码 erratum 2 处留报告级（P07 重建须如实）",
                   f"{SCRIPT_REL};ghidra_proj/export_p06_b18_a.log;ghidra_proj/export_p06_b18_b.log;"
                   "ghidra_proj/export_p06_b18_c.log;"
                   "analysis/function_reports/FUNC-0xa5dc60..FUNC-0xdf1b20;"
                   "automation/validators/p06_registry_validation.json;tracking/csv/*.csv;"
                   "tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "44", "0",
                   "新增 ISSUE-P06-059（分析组发现按 B12 先例正式登记，OPEN）；"
                   "既有 ISSUE-P06-050/051/052/055/056/057/058 保持 OPEN"
                   "（ISSUE-P06-056 solution 本批追加 P10 门禁约束句，单列追加、"
                   "其余列与其余 99 行零触碰）",
                   f"{ROOT}/tracking/session/session_checkpoint.json",
                   NEXT_PLAN,
                   "复现命令：python3 automation/scripts/p06_b18_register.py --self-test、"
                   "--verify、--check-deliverables 与 --test-no-post-envelope-exit（应 "
                   "PASS）；--test-refusal 与 --test-rollback（主检出，依赖 git 历史 "
                   + BASE_COMMIT[:7] + "，应 PASS）；git archive HEAD 干净副本运行验证器应 "
                   "PASS；Ghidra 导出命令与日志见 ghidra_proj/export_p06_b18_{a,b,c}.log；"
                   "本提交以 GIT_*_DATE 定点使记录时间==提交时间；CALL 权威口径：rel32 直呼 "
                   "229（a 114/b 84/c 31，DB 推导钉扎）；end 权威口径：funcs_full.tsv "
                   "end 列==排他端（直等，无勘误）；SHA 见 git log"])
    assert_cols(new_sh, 14, "session_history(new)")

    # ---- checkpoint / manifest ----
    new_c["status"] = "P06_IN_PROGRESS"
    new_c["current_phase"] = "P06_IN_PROGRESS"
    new_c["last_session_id"] = SESSION
    new_c["last_completed_task_id"] = TASK
    new_c["current_batch_id"] = BATCH
    new_c["current_module_id"] = MOD_LIST
    new_c["pending_task_ids"] = []
    new_c["blocked_task_ids"] = []
    new_c["open_issue_ids"] = list(OPEN_ISSUE_IDS_POST)
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = NEXT_PLAN
    new_c["notes"] = (_ck0.get("notes", "") +
     " B16-R2+B17 外审通过（S-20261130-010 同录）：B16-R2 登记条件闭环（ART-P06-2832/"
     "2833 补登记+036 v51 快照 2911 行 0 drift+VAL-P06-002 跟随 v51）；B17 分析交付通过+"
     "三项关注指令（ISSUE-P06-056/057/058 登记形态确认）。ISSUE-P06-056 P10 门禁约束落档："
     "外审明令『凭据轮换+配置化迁移完成处置前，不得进行涉及真实上游的动态验证』——本约束"
     "已追加至 ISSUE-056 solution 字段，并纳入 P10 候选清单门禁（P10 候选清单随 notes "
     "维护，含 056 处置门禁）。"
     f" P06-B18（{SESSION}，{TODAY}）：六模块多模块批 44 函数语义分析完成（沿 B14 多模块"
     "先例，三导出组并行：a 27 MOD-003 cache/b 13 MOD-008 log+MOD-007 kafka_reporter/"
     "c 4 MOD-004 config+MOD-009 util+MOD-012 code）——文件构成（DWARF decl_file 口径）"
     "redis.go 27/config.go 1/reporter.go 5/log.go 5+logger.go 3/common.go 1/code.go 2；"
     "指令数跨度 2–223，槽位尺寸跨度 32–1344B（function_master.function_size 口径）；"
     "MOD-008 含 3 个 THIRD_PARTY 闭包（FUNC-0xd1c4a0/FUNC-0xd1c4c0/FUNC-0xd1c4e0，"
     "logger.go:56/145/139）沿交付分类正常登记、计入 analyzed=8；MOD-008 册面差异注记："
     "related=5 而 function_master 实为 8，以 function_master 为准 analyzed=8、册面 "
     "related 数字不动（沿 MOD-006/MOD-022 先例两口径并记）；逐函数语义以各交付件为准"
     "（B15-R1 措辞纪律：不预设跨函数家族概括）；229 条直呼 rel32 两层自证==冻结 DB 边"
     "（L1 字节重算+L2 逐调用点双向集合相等；a 114/b 84/c 31，总数由 DB 推导钉扎；"
     "40/44 函数含直呼 rel32，4 个零直呼函数 FUNC-0xa5e200/FUNC-0xd1c4a0/FUNC-0xd1c4c0/"
     "FUNC-0xd1c4e0 如实登记）；边界口径：funcs_full.tsv end 列==asm 末条指令推导排他端=="
     "metadata end 直等逐函数断言（本批无勘误；Ghidra 导出头 body_end 标签仍为 -1 旧"
     "口径，头标签未采信）；登记区间实查：ART 尾 2833→本批 ART-P06-2834..3053+3054/"
     "EV-P06-558..601；MOD-009 依赖闭环注记：util.ContextIsNil（FUNC-0xd174c0）本批 "
     "F06——B15 MOD-006 intid 88 族此前仅以外部依赖记录其调用契约，依赖链闭环；六模块 "
     "module_tasks 全 IN_PROGRESS 待复审（MOD-008 含册面差异注记，analyzed 27/1/5/8/1/2）；"
     "既有 ISSUE-P06-050/051/052/055/056/057/058 保持 OPEN（056 "
     "solution 追加 P10 门禁约束句，单列追加、其余列与其余 99 行零触碰）；"
     "EV 归一化机械提取（B13-R1 无默认 A 规则），EV notes 每函数一条中性模块批行+role 由"
     "交付 metadata 派生；关联字段回填 88 文件（44×metadata.json/evidence.json）；"
     "ART-P02-002 v22。036 v52 快照同步。本批新增一 issue（分析组发现按 B12 先例正式"
     "登记，OPEN）：ISSUE-P06-059 BEHAVIORAL_DEFECT/DATA_RACE_SUSPECT（log.New "
     "FUNC-0xd1c0c0 双检锁缓存读侧无锁 map 访问：锁外 runtime.mapaccess2_faststr "
     "@0xd1c16f 直读 mlog map @0x2262390，写侧持 mmux 锁 @0x2299110 后 "
     "runtime.mapassign_faststr @0xd1c329（本会话 asm 复核坐标成立，调用目标经 "
     "function_master 解析确认），Go map 读侧无锁+请求路径调用方并发可达，静态语义定位"
     "置信 A 结构/B 触发频率，P2_HIGH/MEDIUM；处置=P10 并发时序矩阵验证（沿 050 落档"
     "形态）+修复建议 sync.Once 或读侧加锁）。原源码 erratum 2 处留报告级（P07 重建须"
     "如实）：ZRangeWithScores（FUNC-0xa5ea00）用 ZIncrBy 串 @0x1109c48、TTL"
     "（FUNC-0xa5ec20）用 Get 串 @0x1104a41（组 a 发现，沿 B17 先例不立 issue）。"
     "P06-B18 待外部复审。")

    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B18 ({SESSION}, {TODAY}): six-module multi-module semantic-analysis "
     f"batch (B14 precedent) - MOD-003 cache 27 + MOD-008 log 8 + MOD-007 "
     f"kafka_reporter 5 + MOD-004 config 1 + MOD-009 util 1 + MOD-012 code 2 = "
     f"44 functions (F06 + R01), three export groups parallel (a 27 / b 13 / "
     f"c 4). Also recorded this session (two-topic record): the P06-B16-R2 + "
     f"P06-B17 external review PASS (B16-R2 registration-condition closure: "
     f"ART-P06-2832/2833 back-registered, 036 v51 2911-row 0-drift snapshot, "
     f"VAL-P06-002 following v51; B17 analysis delivery passed with three "
     f"attention directives) and the ISSUE-P06-056 P10 gate constraint - the "
     f"external review MANDATES that no dynamic verification involving real "
     f"upstreams may run until credential rotation + config migration "
     f"remediation is complete (constraint appended to the OPEN 056 row's "
     f"proposed_solution field only; the other 99 rows untouched; P10 "
     f"candidate list gated on it). File composition (DWARF decl_file "
     f"caliber): redis.go 27 / config.go 1 / reporter.go 5 / log.go 5 + "
     f"logger.go 3 / common.go 1 / code.go 2. Instruction-count span 2-223; "
     f"slot-size span 32-1344 B (function_master.function_size caliber). "
     f"MOD-008 registered-count discrepancy noted: related=5 while "
     f"function_master carries 8 (three THIRD_PARTY closures logger.go:56/145/"
     f"139 registered as delivered and counted toward analyzed=8) - the "
     f"function_master caliber governs, the related figure untouched (MOD-006/"
     f"MOD-022 precedent, both calibers stated). MOD-009 dependency closure: "
     f"util.ContextIsNil (FUNC-0xd174c0) reaches F06 this batch - B15's "
     f"MOD-006 intid 88-function family had only recorded its call contract as "
     f"an external dependency. Per-function semantics are carried by the "
     f"per-function deliverables and no cross-function family summary is "
     f"preset in the registry wording (B15-R1 wording discipline). All 229 "
     f"direct rel32 calls two-layer verified: L1 byte-recompute == displayed "
     f"target, and L2 per-callsite bidirectional exact-set equality against "
     f"the frozen DB CALL_DIRECT/DIRECT rows (call_edges ART-P04-009, "
     f"sha-pinned before read); totals asserted at the build-time DB-derived "
     f"values rel32 229 = a 114 / b 84 / c 31 (40/44 functions carry at least "
     f"one direct rel32 call; the four zero-direct-call functions "
     f"FUNC-0xa5e200/FUNC-0xd1c4a0/FUNC-0xd1c4c0/FUNC-0xd1c4e0 registered "
     f"as-is). End caliber: the funcs_full.tsv end column is ALREADY the true "
     f"asm-measured exclusive end (main session delivered the last-instruction "
     f"caliber), so metadata end == asm end == TSV column asserted directly "
     f"equal per function - no calibration algebra (the Ghidra listing header "
     f"body_end label still carries the -1-byte old caliber; header labels not "
     f"adopted, B14/B15/B16 precedent). Registration ranges verified free then "
     f"pinned: ART tail 2833 -> ART-P06-2834..3053 + carrier 3054, "
     f"EV-P06-558..601. EV normalization mechanically extracted (B13-R1 "
     f"no-default-confidence rule); EV notes carry one neutral per-module "
     f"batch line + the role derived from the delivered metadata. Six "
     f"module_tasks rows IN_PROGRESS pending review (MOD-008 with the "
     f"discrepancy note; analyzed 27/1/5/8/1/2). ISSUE-P06-059 BEHAVIORAL_"
     f"DEFECT/DATA_RACE_SUSPECT formally registered (group-b finding, B12 "
     f"precedent, OPEN, P2_HIGH/MEDIUM): log.New's (FUNC-0xd1c0c0) "
     f"double-checked-lock cache reads the Go map without holding the mutex - "
     f"mapaccess2_faststr @0xd1c16f outside the lock vs mapassign_faststr "
     f"@0xd1c329 under it (mlog map @0x2262390 / mutex @0x2299110; "
     f"coordinates mechanically re-verified in the delivered asm, call "
     f"targets resolved via function_master) - a concurrency suspect because "
     f"Go map read access is unlocked and the request-path callers are "
     f"concurrently reachable (static semantic localization, confidence A "
     f"structure / B trigger frequency); disposition = P10 concurrent "
     f"timing-matrix verification following the ISSUE-050 record shape + fix "
     f"direction sync.Once or read-side locking. One source-text erratum pair "
     f"stays at REPORT level only (B17 precedent, no issue row): "
     f"ZRangeWithScores (FUNC-0xa5ea00) reuses the ZIncrBy string @0x1109c48 "
     f"and TTL (FUNC-0xa5ec20) reuses the Get string @0x1104a41 (checkpoint "
     f"notes; P07 reconstruction must reproduce the original strings "
     f"faithfully). Existing ISSUE-P06-050/051/052/055/056/057/058 stay OPEN "
     f"(056 solution carries the appended P10 gate constraint). "
     f"ART-P02-002 v22. 036 snapshot v52. P06-B18 "
     f"awaits external review.")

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
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{IT}", p06_txn.rows_to_bytes(new_it))
        assert_cols(read_csv(f"{ROOT}/{IT}"), 17, "issue_tracker(final)")
        p06_txn.atomic_write(f"{ROOT}/{CK}",
                             json.dumps(new_c, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/{MF}",
                             json.dumps(new_m, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")

        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r = new_ar[byid2["ART-P06-036"]]
        assert r[10] == "51", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "52"
        r[11] = T
        r[12] = SESSION
        r[13] = ("VAL-P06-002 验证记录（v52：P06-B18 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        fp_row = new_ar[byid2["ART-P02-002"]]
        assert fp_row[10] == "21", fp_row[10]
        fp_row[8] = str(os.path.getsize(fp_path))
        fp_row[9] = sha256(fp_path)
        fp_row[10] = "22"
        fp_row[11] = T
        fp_row[12] = SESSION
        fp_row[13] = fp_row[13] + ("；v22（P06-B18/S-20261130-010）：44 行六模块多模块批"
                                   "（MOD-003 cache 27/MOD-004 config 1/MOD-007 "
                                   "kafka_reporter 5/MOD-008 log 8/MOD-009 util 1/MOD-012 "
                                   "code 2，三导出组 a 27/b 13/c 4 并行）升至 "
                                   "F06_SEMANTIC_ANALYZED/R01_SOURCE_IDENTIFIED（MOD-008 "
                                   "册面差异注记：related=5 而 function_master 实为 8，以 "
                                   "function_master 为准），sha/size 随写入重算")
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
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b18gate-"), "gate.json")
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
    print(f"OK P06-B18 records written with anchor {T}")
    print(f"  220 report artifacts ART-P06-{ART_BASE}..{ART_BASE + 219} + "
          f"{art_id(len(FUNCS), 0)} carrier; EV-P06-{EV_BASE}..{EV_BASE + 43}; "
          f"registry rows_total={final_rows}")
    print(f"  function_progress 44 rows F06+R01; module_tasks six rows IN_PROGRESS "
          f"(MOD-003 27 / MOD-004 1 / MOD-007 5 / MOD-008 8 [related=5 discrepancy "
          f"noted] / MOD-009 1 / MOD-012 2, pending review); batch_tasks/project_tasks "
          f"{TASK}; session_history {SESSION} (two-topic record: B16-R2+B17 external "
          f"review PASS + ISSUE-056 P10 gate constraint appended to its solution "
          f"field only); new issue ISSUE-P06-059 registered OPEN (B12 precedent; "
          f"log.New data-race suspect, asm coordinates re-verified); existing "
          f"issues 050/051/052/055/056/057/058 kept OPEN; "
          f"VAL-P06-002 executed_at={T} (follows the v52 snapshot); 036 snapshot v52 "
          f"(gate-validated, 0 drift); ART-P02-002 v22; 88 report files backfilled "
          f"(44x metadata.json/evidence.json)")
    print(f"  extraction: levels {_lvl_cnt or '{}'}; confidences {_conf_cnt or '{}'}; "
          f"statuses {_st_cnt or '{}'}")


if __name__ == "__main__":
    main()
