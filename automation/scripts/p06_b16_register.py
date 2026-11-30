#!/usr/bin/env python3
"""P06-B16 registration: MOD-038 app/pkg/r3labs/sse — the whole-module
semantic-analysis batch, 40 functions in three delivered export groups
(Ghidra 12.2, 40/40 decompiled OK):

  export_p06_b16_a.log 13 / b 12 / c 15. MOD-038 is an SSE client/server
  implementation and NOT a uniform family (file composition client 11 /
  server 12 / stream 8 / event 4 / event_log 3 / http 2; slot-size span
  32-3296 B per function_master.function_size). Per the B15-R1 external-
  review wording discipline, NO cross-function family summary is preset in
  any module/batch/EV template text: module-level notes carry only neutral,
  mechanically derived facts, and per-function semantics live in the
  per-function deliverables. The EV row notes template carries one neutral
  batch line + that function's role, derived mechanically from the delivered
  metadata.json (never invented here). Package-path provenance (E4, from the
  P03 registration and the P05 report — pre-existing facts, not new
  conclusions of this batch): the package path keeps the upstream name
  github.com/r3labs/sse (localized fork); dependency table DEP-012
  github.com/gin-contrib/sse is a DIFFERENT package.

End-caliber note (NO erratum this batch, direct-equal asserted): the
authoritative funcs_full.tsv `end_excl` column is already the TRUE
asm-measured exclusive end (main session delivered the corrected caliber;
unlike B15 there is no +1 read-time calibration — CALIB-style algebra is
gone and the script asserts, for every function, asm_end == TSV_end and
metadata_end == asm_end DIRECTLY). Verified over all 40 delivered asm files
at build time (40/40 direct-equal). The Ghidra listing header comment still
labels body_end(excl) at the old -1-byte caliber (e.g. FUNC-0xd2cfa0 header
0xd2d134 vs true 0xd2d135) — header labels are not adopted, per the B14/B15
precedent ("Ghidra 导出头 body_end 恒 -1 字节，头标签未采信").

This session also records the P06-B15-R1 external review PASS closure
(GitHub static review: the six-way family-description correction accepted,
the P07 per-type-family rebuild guidance accepted, the VAL-P03-002 single-row
consolidation accepted, registration completeness 2517 static cross-check
passed; review-scope declaration = the validators were NOT re-executed
locally by the reviewer and no per-function ELF re-review was performed).

Registration ranges (verified free before hard-coding): artifacts
ART-P06-2440..2639 (40 x 5) + carrier ART-P06-2640 (registry tail verified
ART-P06-2439 — the B15-R1 remediation carrier); evidence EV-P06-480..519
(40; tail verified EV-P06-479). Registry grows 2517 -> 2718; 036 v48 -> v49;
ART-P02-002 v19 -> v20.

Resident verification (re-runnable via --verify): L1 — per function,
metadata entry/end/instruction_count re-derived from the asm (last-instruction
exclusive end == TSV end column DIRECTLY, no +1), body == end-entry, slot
caliber re-derived from function_master adjacency and declared in
size_caliber_note, the three read-only file pins == disk, export-log letter ==
delivered log; L2 — every E8 rel32 target recomputes byte-exactly and the
per-callsite set bidirectionally equals the frozen DB CALL_DIRECT/DIRECT rows
(call_edges ART-P04-009, sha-pinned before read); totals asserted from the
DB-derived values pinned at build time: rel32 345 = a 199 + b 56 + c 90
(39/40 functions carry at least one direct call). B16 has NO uniform-family
target census (unlike B15's per-function ContextIsNil/panicdottypeE/morestack
census) — per-function rel32 callsite/target exact-set equality against the
DB is the whole L2 contract. The R1 EV-confidence resident guard (EV row
confidence column == schema-derived confidence, no-default) carries over.

--check-deliverables (read-only): per function, the five report files,
session_id null on metadata/evidence, JSON parseable, metadata key fields
(entry == TSV column 3, end == TSV column 4 DIRECTLY — no +1, ninstr/
dwarf_source/module/batch == input, decompile OK, body == end-entry,
slot-caliber note, a non-empty role field (EV-note derivation input), files
pin == disk, inputs.export_log), evidence entries non-empty with level in
{E1..E5} and confidence in {A, B, 未提供}. Missing files are reported, not a
failure (the parallel analysis groups may still be delivering); a schema
problem in a DELIVERED file is a failure (exit 1). Production mode runs the
same function pre-envelope and refuses on any finding.

Discipline (P06-B2-R1/R2/R3 + B3..B15-R1 lineage, unchanged): ONE-SHOT guard
over five record classes + preconditions (checkpoint at the P06-B15-R1 state:
last_completed_task_id=P06-B15-R1, last_session_id=S-20261130-005,
current_batch_id=P06-B15-R1, open==[050,051,052], pending empty; 036 v48 ==
2517 rows 0 drift, ART-P02-002 v19, registry rows 2517 tail ART-P06-2439,
EV rows 515 tail EV-P06-479, snapshot rows_total 2517, module_tasks MOD-038
NOT_STARTED/analyzed 0; VR VAL-P03-002 exactly 1 row at 2026-11-30T04:35:34Z;
VR VAL-P06-002 executed_at == the v48 snapshot executed_at — the coupled
state); pre-write refusal on backfill targets (any metadata.json/evidence.json
already carrying session_id -> refuse) and on missing delivered files; one
transactional envelope (snapshot gate INSIDE; final gate the sole success
confirmation INSIDE; BaseException rollback restores pre-run bytes of every
touched file); --test-refusal / --test-rollback (isolated tree = git archive
6503087 + version-pinned overlay 035/046 + THIS script + the 40 report dirs
copied from disk where delivered and drill-synthesized where not; the clean
round MUST end with the drill tree's own --verify PASS — the B15-R1 lesson:
a determinism comparison alone is blind to "two trees with the same
omission") / --self-test (production assert_cols negative+positive, DB
cross-check positive control on real FUNC-0xd2cfa0 bytes + four negatives,
confidence-transparency negatives) / --test-no-post-envelope-exit; all
record timestamps == the pinned commit anchor (argv[1]).

Usage: p06_b16_register.py <ANCHOR_ISO8601Z> [--root DIR]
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
SESSION = "S-20261130-006"
BATCH = "P06-B16"
TASK = "P06-B16"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
# (fid, full name, entry, end exclusive per funcs_full.tsv == TRUE asm-measured
#  exclusive end (direct, NO calibration), ninstr, dwarf_source, module,
#  delivered export log) — funcs_full.tsv verbatim, 8 columns.
FUNCS = [
    ("FUNC-0xd2cfa0", "app/pkg/r3labs/sse.NewClient", "0xd2cfa0", "0xd2d135", 90, "client.go:82", "MOD-038", "ghidra_proj/export_p06_b16_a.log"),
    ("FUNC-0xd2d140", "app/pkg/r3labs/sse.(*Client).SubscribeWithContext", "0xd2d140", "0xd2d23a", 54, "client.go:105", "MOD-038", "ghidra_proj/export_p06_b16_a.log"),
    ("FUNC-0xd2d240", "app/pkg/r3labs/sse.(*Client).SubscribeWithContext.func1", "0xd2d240", "0xd2d8b0", 288, "client.go:106", "MOD-038", "ghidra_proj/export_p06_b16_a.log"),
    ("FUNC-0xd2d8c0", "app/pkg/r3labs/sse.(*Client).SubscribeWithContext.func1.2", "0xd2d8c0", "0xd2d903", 22, "client.go:128", "MOD-038", "ghidra_proj/export_p06_b16_a.log"),
    ("FUNC-0xd2d920", "app/pkg/r3labs/sse.(*Client).SubscribeWithContext.func1.1", "0xd2d920", "0xd2d963", 22, "client.go:121", "MOD-038", "ghidra_proj/export_p06_b16_a.log"),
    ("FUNC-0xd2d980", "app/pkg/r3labs/sse.(*Client).startReadLoop", "0xd2d980", "0xd2da65", 53, "client.go:234", "MOD-038", "ghidra_proj/export_p06_b16_a.log"),
    ("FUNC-0xd2da80", "app/pkg/r3labs/sse.(*Client).startReadLoop.func1", "0xd2da80", "0xd2dacc", 24, "client.go:237", "MOD-038", "ghidra_proj/export_p06_b16_a.log"),
    ("FUNC-0xd2dae0", "app/pkg/r3labs/sse.(*Client).readLoop", "0xd2dae0", "0xd2dda6", 159, "client.go:241", "MOD-038", "ghidra_proj/export_p06_b16_a.log"),
    ("FUNC-0xd2ddc0", "app/pkg/r3labs/sse.(*Client).request", "0xd2ddc0", "0xd2e594", 394, "client.go:320", "MOD-038", "ghidra_proj/export_p06_b16_a.log"),
    ("FUNC-0xd2e5a0", "app/pkg/r3labs/sse.(*Client).processEvent", "0xd2e5a0", "0xd2f1e9", 686, "client.go:351", "MOD-038", "ghidra_proj/export_p06_b16_a.log"),
    ("FUNC-0xd2f200", "app/pkg/r3labs/sse.NewEventStreamReader", "0xd2f200", "0xd2f39a", 93, "event.go:35", "MOD-038", "ghidra_proj/export_p06_b16_c.log"),
    ("FUNC-0xd2f3a0", "app/pkg/r3labs/sse.containsDoubleNewline", "0xd2f3a0", "0xd2f58a", 124, "event.go:67", "MOD-038", "ghidra_proj/export_p06_b16_c.log"),
    ("FUNC-0xd2f5a0", "app/pkg/r3labs/sse.(*EventStreamReader).ReadEvent", "0xd2f5a0", "0xd2f6cf", 85, "event.go:102", "MOD-038", "ghidra_proj/export_p06_b16_c.log"),
    ("FUNC-0xd2f6e0", "app/pkg/r3labs/sse.(*EventLog).Add", "0xd2f6e0", "0xd2f836", 86, "event_log.go:16", "MOD-038", "ghidra_proj/export_p06_b16_c.log"),
    ("FUNC-0xd2f840", "app/pkg/r3labs/sse.(*EventLog).Clear", "0xd2f840", "0xd2f882", 18, "event_log.go:27", "MOD-038", "ghidra_proj/export_p06_b16_c.log"),
    ("FUNC-0xd2f8a0", "app/pkg/r3labs/sse.(*EventLog).Replay", "0xd2f8a0", "0xd2f965", 52, "event_log.go:32", "MOD-038", "ghidra_proj/export_p06_b16_c.log"),
    ("FUNC-0xd2f980", "app/pkg/r3labs/sse.(*Server).ServeHTTP", "0xd2f980", "0xd30645", 587, "http.go:16", "MOD-038", "ghidra_proj/export_p06_b16_a.log"),
    ("FUNC-0xd30660", "app/pkg/r3labs/sse.(*Server).ServeHTTP.func1", "0xd30660", "0xd3074a", 59, "http.go:61", "MOD-038", "ghidra_proj/export_p06_b16_a.log"),
    ("FUNC-0xd30760", "app/pkg/r3labs/sse.(*Server).Close", "0xd30760", "0xd308b6", 68, "server.go:67", "MOD-038", "ghidra_proj/export_p06_b16_b.log"),
    ("FUNC-0xd308c0", "app/pkg/r3labs/sse.(*Server).Close.func1", "0xd308c0", "0xd30903", 21, "server.go:69", "MOD-038", "ghidra_proj/export_p06_b16_b.log"),
    ("FUNC-0xd30920", "app/pkg/r3labs/sse.(*Server).CreateStream", "0xd30920", "0xd30c6c", 166, "server.go:78", "MOD-038", "ghidra_proj/export_p06_b16_b.log"),
    ("FUNC-0xd30c80", "app/pkg/r3labs/sse.(*Server).CreateStream.func1", "0xd30c80", "0xd30cc3", 21, "server.go:80", "MOD-038", "ghidra_proj/export_p06_b16_b.log"),
    ("FUNC-0xd30ce0", "app/pkg/r3labs/sse.(*Server).RemoveStream", "0xd30ce0", "0xd30e05", 62, "server.go:95", "MOD-038", "ghidra_proj/export_p06_b16_b.log"),
    ("FUNC-0xd30e20", "app/pkg/r3labs/sse.(*Server).RemoveStream.func1", "0xd30e20", "0xd30e63", 21, "server.go:97", "MOD-038", "ghidra_proj/export_p06_b16_b.log"),
    ("FUNC-0xd30e80", "app/pkg/r3labs/sse.(*Server).StreamExists", "0xd30e80", "0xd30ec9", 20, "server.go:106", "MOD-038", "ghidra_proj/export_p06_b16_b.log"),
    ("FUNC-0xd30ee0", "app/pkg/r3labs/sse.(*Server).Publish", "0xd30ee0", "0xd31025", 66, "server.go:114", "MOD-038", "ghidra_proj/export_p06_b16_b.log"),
    ("FUNC-0xd31040", "app/pkg/r3labs/sse.(*Server).TryPublish", "0xd31040", "0xd310ea", 46, "server.go:131", "MOD-038", "ghidra_proj/export_p06_b16_b.log"),
    ("FUNC-0xd31100", "app/pkg/r3labs/sse.(*Server).getStream", "0xd31100", "0xd31207", 57, "server.go:145", "MOD-038", "ghidra_proj/export_p06_b16_b.log"),
    ("FUNC-0xd31220", "app/pkg/r3labs/sse.(*Server).getStream.func1", "0xd31220", "0xd31263", 21, "server.go:147", "MOD-038", "ghidra_proj/export_p06_b16_b.log"),
    ("FUNC-0xd31280", "app/pkg/r3labs/sse.(*Server).process", "0xd31280", "0xd313c5", 78, "server.go:151", "MOD-038", "ghidra_proj/export_p06_b16_b.log"),
    ("FUNC-0xd313e0", "app/pkg/r3labs/sse.(*Stream).run", "0xd313e0", "0xd31452", 29, "stream.go:50", "MOD-038", "ghidra_proj/export_p06_b16_c.log"),
    ("FUNC-0xd31460", "app/pkg/r3labs/sse.(*Stream).run.func2", "0xd31460", "0xd314a5", 23, "stream.go:51", "MOD-038", "ghidra_proj/export_p06_b16_c.log"),
    ("FUNC-0xd314c0", "app/pkg/r3labs/sse.(*Stream).close", "0xd314c0", "0xd31513", 23, "stream.go:91", "MOD-038", "ghidra_proj/export_p06_b16_c.log"),
    ("FUNC-0xd31520", "app/pkg/r3labs/sse.(*Stream).close.func1", "0xd31520", "0xd31548", 13, "stream.go:92", "MOD-038", "ghidra_proj/export_p06_b16_c.log"),
    ("FUNC-0xd31560", "app/pkg/r3labs/sse.(*Stream).addSubscriber", "0xd31560", "0xd31729", 103, "stream.go:107", "MOD-038", "ghidra_proj/export_p06_b16_c.log"),
    ("FUNC-0xd31740", "app/pkg/r3labs/sse.(*Stream).addSubscriber.func1", "0xd31740", "0xd3178d", 25, "stream.go:123", "MOD-038", "ghidra_proj/export_p06_b16_c.log"),
    ("FUNC-0xd317a0", "app/pkg/r3labs/sse.(*Stream).run.func1", "0xd317a0", "0xd31e12", 351, "stream.go:51", "MOD-038", "ghidra_proj/export_p06_b16_c.log"),
    ("FUNC-0xd31e20", "app/pkg/r3labs/sse.(*Stream).run.func1.1", "0xd31e20", "0xd31e6d", 25, "stream.go:69", "MOD-038", "ghidra_proj/export_p06_b16_c.log"),
    ("FUNC-0xd31e80", "app/pkg/r3labs/sse.NewEventStreamReader.func1", "0xd31e80", "0xd31f78", 74, "event.go:40", "MOD-038", "ghidra_proj/export_p06_b16_c.log"),
    ("FUNC-0xd31f80", "app/pkg/r3labs/sse.(*Client).processEvent.func1", "0xd31f80", "0xd31f95", 8, "client.go:360", "MOD-038", "ghidra_proj/export_p06_b16_a.log"),
]
assert len(FUNCS) == 40
_entries = [int(f[2], 16) for f in FUNCS]
assert _entries == sorted(_entries) and len(set(_entries)) == 40, "FUNCS must be entry-VA ascending"
_mod = {}
for f in FUNCS:
    _mod.setdefault(f[6], []).append(f)
assert {k: len(v) for k, v in sorted(_mod.items())} == {"MOD-038": 40}
# three delivered export groups: a13/b12/c15 (funcs_full.tsv column 8)
GROUP_OF = {f[0]: f[7].rsplit("_", 1)[-1][0] for f in FUNCS}
assert Counter(GROUP_OF.values()) == Counter({"a": 13, "c": 15, "b": 12})
assert {f[0]: f[7] for f in FUNCS} == \
    {f[0]: f"ghidra_proj/export_p06_b16_{GROUP_OF[f[0]]}.log" for f in FUNCS}, \
    "export-log letter != delivered log column"
MOD_OF = {f[0]: f[6] for f in FUNCS}
# end caliber: funcs_full.tsv column 4 is ALREADY the true asm-measured
# exclusive end (main session delivered the corrected caliber). NO calibration
# anywhere in this script — end is compared directly at every surface.
TSV_SHA256 = "9f14e0ebccb7501a1e5b8ec9c81ba7ae9467b7405dc8372bf9239e47ed6dc2de"
TSV_PATH = "/tmp/tpg_b16/funcs_full.tsv"
# rel32 totals, DERIVED from the frozen call_edges DB at build time (no family
# census in this batch — MOD-038 is not a uniform family; the DB derivation is
# the source of these constants and --verify re-derives both sides live):
#   345 = a 199 + b 56 + c 90; 39/40 functions carry >= 1 direct rel32 call.
REL32_TOTAL = 345
GROUP_REL32 = {"a": 199, "b": 56, "c": 90}

ART_BASE = 2440  # 200 report rows -> ART-P06-2440..2639; script row -> ART-P06-2640
EV_BASE = 480    # 40 functions -> EV-P06-480..519
SCRIPT_REL = "automation/scripts/p06_b16_register.py"
REPORT_FILES = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
                for n in ("analysis.md", "disassembly.asm", "pseudocode_ghidra.c",
                          "metadata.json", "evidence.json")]
assert len(REPORT_FILES) == 200
BACKFILLED = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
              for n in ("metadata.json", "evidence.json")]
assert len(BACKFILLED) == 80
TOUCHED = [REG, SNAP,
           "tracking/csv/evidence_registry.csv",
           "tracking/csv/function_progress.csv",
           "tracking/csv/module_tasks.csv",
           "tracking/csv/batch_tasks.csv",
           "tracking/csv/project_tasks.csv",
           "tracking/csv/session_history.csv",
           "tracking/csv/validation_results.csv",
           "tracking/session/session_checkpoint.json",
           "config/project_manifest.json"] + BACKFILLED
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "65030876456ad6ff0ea00bba3dc9fd15a7098f74"  # post-B15-R1 tree (HEAD at build time)
FINAL_ROWS = 2718  # 2517 + 200 report rows + 1 carrier

DB_EDGES = "analysis/disassembly/db/call_edges.jsonl.gz"
DB_EDGES_ART = "ART-P04-009"  # frozen call_edges registry row
EVREG = "tracking/csv/evidence_registry.csv"
FP = "tracking/csv/function_progress.csv"
MT = "tracking/csv/module_tasks.csv"
BT = "tracking/csv/batch_tasks.csv"
PT = "tracking/csv/project_tasks.csv"
SH = "tracking/csv/session_history.csv"
VR = "tracking/csv/validation_results.csv"
CK = "tracking/session/session_checkpoint.json"
MF = "config/project_manifest.json"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"

ART_TYPES = [("disassembly.asm", "DISASSEMBLY", "ASM", "Ghidra 12.2 listing 导出（E2）"),
             ("pseudocode_ghidra.c", "PSEUDOCODE", "C", "Ghidra 12.2 反编译输出（E2，非源码真相）"),
             ("analysis.md", "FUNCTION_ANALYSIS", "MD", "P06-B16 语义分析报告"),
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
    authoritative /tmp/tpg_b16/funcs_full.tsv (tab-separated, 8 columns,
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
        if len(r) != 8:
            sys.exit(f"FATAL: funcs_full.tsv line {i+1}: {len(r)} columns != 8")
        want = (f[0], f[1], f[2], f[3], str(f[4]), f[5], f[6], f[7])
        if tuple(r) != want:
            sys.exit(f"FATAL: funcs_full.tsv line {i+1} != FUNCS[{i}]: {r} vs {want}")


# ---------------- resident verification (re-runnable via --verify) ----------

ASM_RE = re.compile(r"^([0-9a-f]{8})  ([0-9a-f]+)  (.+)$")
# B16 asm dialect == B13..B15: uppercase mnemonics, CALL targets 0x00xxxxxx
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
    ("client.go:82"); the delivered metadata and function_master both carry the
    full DWARF path:line (the B14/B15 convention). Accepted = exact match, or
    the full-path form of the same file:line."""
    return delivered == tsv or delivered.endswith("/" + tsv)


def verify_func(fid, entry, end_tsv, ninstr, src, mod, log, slot, adjacency_ok, reg_byid):
    """L1 for one function. The metadata end must equal the asm-measured
    exclusive end AND the funcs_full.tsv column 4 value DIRECTLY (this batch
    carries no end-caliber erratum — direct equality asserted against the raw
    bytes). No family-target census in this batch (MOD-038 is not a uniform
    family): the rel32 callsites are byte-recomputed and handed to L2."""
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
        sys.exit(f"FATAL: {d}: metadata decompile_status not OK (batch declares 40/40 OK)")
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
    rel32 345 = a 199 + b 56 + c 90 (no family census — MOD-038 is not a
    uniform family). The R1 EV-confidence guard runs against evrows — "auto"
    (the --verify path) reads the live registry; None skips it (the pre-write
    Phase-1 build, where the EV rows do not exist yet); a dict checks that
    candidate row set."""
    slots, entries = load_master_slots()
    nxt = {entries[i][1]: entries[i + 1][0] - entries[i][0]
           for i in range(len(entries) - 1)}
    db, n_db = load_db_direct(reg_byid)
    total = 0
    grel = {"a": 0, "b": 0, "c": 0}
    for fid, _name, entry, end_tsv, ninstr, src, mod, log in FUNCS:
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
# delivered verification-status vocabulary of this batch; anything else refused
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
        ver = e.get("verification_status", "")
        if conf != BF_NOCONF:  # real delivered field -> assert vocabulary, never invent
            if conf not in ALLOWED_CONF:
                sys.exit(f"FATAL: {fid}: entry confidence outside the delivered "
                         f"vocabulary {ALLOWED_CONF}: {conf}")
        if ver and not ver.startswith("VERIFIED") and ver not in ALLOWED_STATUSES:
            sys.exit(f"FATAL: {fid}: entry status outside the delivered vocabulary: {ver}")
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


CORROBORATION_PREFIXES = ("跨批互证", "P05 互证", "与 B")


# ------------------------------ deliverables precheck -----------------------

def check_deliverables():
    """Read-only deliverables precheck (--check-deliverables; production runs
    the same function pre-envelope and refuses on ANY finding). Per function:
    the five report files exist; metadata/evidence carry no session_id (not yet
    backfilled); both parse; metadata key fields match the authoritative input
    (entry == TSV column 3, end == column 4 DIRECTLY — no +1 in this batch,
    ninstr/dwarf_source/module_id/batch_id == input, decompile OK, body ==
    end-entry, size_caliber_note declares the slot caliber, a non-empty role
    field, the three read-only file pins == disk, inputs.export_log);
    evidence entries/claims non-empty with level in {E1..E5} and confidence in
    {A, B, 未提供}.
    Returns (missing, problems): missing = [(fid, filename)] — informational
    only (the parallel analysis groups may still be delivering); problems =
    [(fid, detail)] — schema defects in DELIVERED files, a production refusal
    class."""
    missing = []
    problems = []
    for fid, _name, entry, end_tsv, ninstr, src, _mod, log in FUNCS:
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
        if mdj.get("batch_id") != BATCH or mdj.get("module_id") != "MOD-038":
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

# NEUTRAL module/EV template prefix (B15-R1 wording discipline): mechanical
# facts only — file composition and slot-size span derived from the delivery
# inputs at build time; the E4 provenance sentence quotes pre-existing P03/P05
# registration facts; NO cross-function family/semantic summary.
MODULE_EV_PREFIX = ("B16/MOD-038 app/pkg/r3labs/sse 全模块 40 函数 SSE 客户端/服务端实现"
                    "（文件构成 client 11/server 12/stream 8/event 4/event_log 3/http 2；"
                    "槽位尺寸跨度 32–3296B（function_master.function_size 口径）；非均一族——"
                    "逐函数语义以各函数交付件为准，本批不设跨函数家族概括（B15-R1 外审措辞"
                    "纪律）；包路径保留 github.com/r3labs/sse 上游名（本地化派生码），依赖表 "
                    "DEP-012 github.com/gin-contrib/sse 为另一不同包（P03 登记与 P05 报告"
                    "既有事实）；边界口径：funcs_full.tsv end 列==asm 末条指令推导排他端=="
                    "metadata end 直等（本批无勘误；Ghidra 导出头 body_end 标签仍为 -1 旧"
                    "口径，头标签未采信沿 B14/B15 先例）")
EV_DISCLOSE_PV = "；选定 claim PARTIAL_VERIFIED 如实落档"
EV_DISCLOSE_HYP = "；次要条目 HYPOTHESIS 如实保留"
EV_DISCLOSE_NOCONF = "；claims-schema 无 confidence 字段→未提供（B13-R1 后归一化规则，无默认 A）"

FP_NOTE = {
    "MOD-038": ("P06-B16：r3labs/sse 40 函数全量 F06（SSE 客户端/服务端实现非均一族，"
                "逐函数语义以交付件为准；end 口径=TSV end 列直等无勘误）；R02+ 留 P07"),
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
    for fi, (fid, _n, _e, _d, ninstr, _s, _m, _l) in enumerate(FUNCS):
        d = f"analysis/function_reports/{fid}"
        descs = {t[0]: t[3] for t in ART_TYPES}
        for i, (n, typ, fmt, _d) in enumerate(ART_TYPES):
            rows.append((art_id(fi, i), fid, d + "/" + n, typ, fmt, descs[n]))
    rows.append((art_id(len(FUNCS), 0), "", SCRIPT_REL, "REGISTRATION_SCRIPT", "PYTHON",
                 "P06-B16 登记脚本（MOD-038 app/pkg/r3labs/sse 全模块 40 函数单批三导出组"
                 "并行 a 13/b 12/c 15，指令 8-686，40/40 反编译成功；模块为 SSE 客户端/服务端"
                 "实现非均一族——文件构成 client 11/server 12/stream 8/event 4/event_log 3/"
                 "http 2、槽位尺寸 32–3296B，逐函数语义以交付件为准，注册措辞不预设家族概括"
                 "（B15-R1 外审措辞纪律），EV notes 每函数一条中性描述+role 由交付 metadata "
                 "派生；345 条直呼 rel32 由本脚本常驻验证段两层自证：L1 逐条字节重算==显示"
                 "目标，L2 与冻结 DB CALL_DIRECT/DIRECT 逐调用点双向集合相等==345（a 199/"
                 "b 56/c 90，总数由 DB 推导钉扎，本批无家族目标普查），--verify 可复跑；"
                 "end 口径：funcs_full.tsv end 列==asm 末条指令推导排他端==metadata end "
                 "直等断言（本批无勘误；Ghidra 导出头 body_end 标签恒 -1 旧口径，头标签未"
                 "采信沿 B14/B15 先例）；登记区间实查：ART 尾 2439→2440..2639+本行 2640"
                 "（reg==disk 断言），EV 480..519；报告文件由并行分析组交付、本脚本仅机械"
                 "回填 session_id/artifact_ids/registered_evidence_ids/created_at（写入前"
                 "拒绝已回填目标，生产模式包络前先跑 --check-deliverables 同源预检）；"
                 "登记纪律=五类预检+回滚验证+拒绝负测+清跑后树内 --verify（B15-R1 教训："
                 "determinism 对比对「两树同漏」盲）；生产事务载体：最终门禁在包络内+包络外"
                 "零验证器；自带 TSV 逐行一致性自断言/双形状自测/结构自检；本会话同录 "
                 "B15-R1 外部复审通过收官（范围声明=未本地重跑验证器、未逐函数复核 ELF））"))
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
    _f, name, entry, end_tsv, ninstr, src, _mod, log = rec
    d = os.path.join(td, f"analysis/function_reports/{fid}")
    os.makedirs(d, exist_ok=True)
    amd = (f"# DRILL-SYNTH analysis stub — {fid} ({name})\n\n"
           "Synthesized by p06_b16_register.py drill overlay (no delivered "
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
        "module_id": "MOD-038",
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
        "generated": "DRILL-SYNTH (p06_b16_register.py drill overlay)",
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
    """One coherent disk snapshot of the 40 report dirs, taken once per drill:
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
    THIS script + the 40 report dirs: delivered files copied pristine from the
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
    td = tempfile.mkdtemp(prefix="p06b16refusal-")
    try:
        stage = _build_report_stage()
        # scenario a: pre-existing P06-B16 batch_tasks row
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
        sentinel = os.path.join(td, "analysis/function_reports/FUNC-0xd2cfa0/metadata.json")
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
        print("REFUSAL-TEST PASS: pre-seeded P06-B16 batch row -> ONE-SHOT GUARD refusal; "
              "pre-backfilled metadata target -> PRE-WRITE REFUSAL; both runs left every "
              "TOUCHED file byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def _norm_tree_bytes(blob, tree):
    return blob.replace(tree.encode(), b"<TREE>")


def _changeset_equal(a_bytes, b_bytes, tag):
    assert a_bytes == b_bytes, f"ROLLBACK-TEST FAIL: changeset differs: {tag}"


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p06b16rollback-a-")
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
            td_b = tempfile.mkdtemp(prefix="p06b16rollback-b-")
        _overlay_test_tree(td, stage)
        base = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        base_counts = {x: len(base[x].splitlines()) for x in
                       (REG, EVREG, FP, MT, BT, PT, SH, VR)}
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
        # --verify must PASS in both modes (full post-B16 state in either case;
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
        # B16 bytes (FUNC-0xd2cfa0 all 8 direct rel32 calls, byte-recomputed
        # from the delivered asm at build time — build-time assertion confirmed
        # the recompute == the displayed targets == the frozen DB rows)
        _ga = {int("d2cfc6", 16): int("412de0", 16),
               int("d2cfd0", 16): int("412de0", 16),
               int("d2cfe1", 16): int("412380", 16),
               int("d2d000", 16): int("473ca0", 16),
               int("d2d020", 16): int("412380", 16),
               int("d2d040", 16): int("473d40", 16),
               int("d2d0a9", 16): int("473ca0", 16),
               int("d2d112", 16): int("471de0", 16)}
        _gd = [("0xd2cfc6", "0x412de0"), ("0xd2cfd0", "0x412de0"),
               ("0xd2cfe1", "0x412380"), ("0xd2d000", "0x473ca0"),
               ("0xd2d020", "0x412380"), ("0xd2d040", "0x473d40"),
               ("0xd2d0a9", "0x473ca0"), ("0xd2d112", "0x471de0")]
        check_db_callsites("SELFTEST-positive", dict(_ga), list(_gd))
        _neg = [
            ("missing-edge", _gd[:7]),                                    # one DB edge deleted
            ("phantom-edge", _gd + [("0xd2d120", "0xdead000")]),          # extra DB edge
            ("duplicate-edge", _gd + [("0xd2cfc6", "0x412de0")]),         # duplicate row
            ("target-tamper", [("0xd2cfc6", "0x412de1")] + _gd[1:]),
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
        print("SELF-TEST PASS: funcs_full.tsv line-identity asserted (40/40, sha "
              f"{TSV_SHA256[:12]}...); production assert_cols rejects the 12-col "
              "evidence row and the 14-col validation_results row and accepts "
              "well-formed rows; DB cross-check layer: positive control accepted "
              "(real FUNC-0xd2cfa0 bytes, all 8 callsite/target pairs) and four "
              "negatives (missing-edge / phantom-edge / duplicate-edge / "
              "target-tamper) all refused with DB-XCHECK FAIL; confidence "
              "schema-transparency: claims-schema entry without the field surfaces "
              "未提供 (never default A) and delivered A/B fields pass through "
              "verbatim (ISSUE-P06-053 negative); group rel32 arithmetic "
              "199+56+90==345")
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
        print(f"VERIFY PASS: 40/40 functions two-layer verified (L1 ASM "
              f"self-consistency: last-instruction exclusive end == metadata end == "
              f"funcs_full.tsv column 4 asserted DIRECTLY per function (no "
              f"calibration in this batch); body == end-entry; slot caliber "
              f"re-derived (entry+slot==next-entry) and declared; three read-only "
              f"file pins == disk; export log == delivered; L2 DB cross-check: "
              f"345/345 callsite/target pairs bidirectionally equal to the frozen "
              f"DB CALL_DIRECT/DIRECT rows of {DB_EDGES_ART}; group totals rel32 "
              f"a={GROUP_REL32['a']}/b={GROUP_REL32['b']}/c={GROUP_REL32['c']}; "
              f"no family census (MOD-038 is not a uniform family, per the B15-R1 "
              f"wording discipline); EV confidence column == schema-derived "
              f"confidence for 40/40 (no-default guard per ISSUE-P06-053)) against "
              f"{ROOT}")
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
        sys.exit("usage: p06_b16_register.py <ANCHOR_ISO8601Z>")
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

    PREV_PLAN = ("B15 待外部复审。下一批：P1_HIGH 按优先级推进（MOD-038 sse 40 / "
                 "MOD-022 openai_model 37 等；P10 候选清单随 notes 维护）")
    NEXT_PLAN = ("B16 待外部复审。下一批：P1_HIGH 按优先级推进（MOD-022 openai_model 37 等；"
                 "P10 候选清单随 notes 维护）")
    VR_KEEP_TS = "2026-11-30T04:35:34Z"   # the single VAL-P03-002 row (B15-R1 state)
    VAL002 = "VAL-P06-002"
    VAL002_FOLLOW = "；executed_at 跟随 v49 快照（B16）"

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
    if _ck0.get("last_completed_task_id") == TASK:
        _hits.append("checkpoint: last_completed_task_id already P06-B16")
    if f"（{SESSION}" in _ck0.get("notes", "") or f"({SESSION}" in _mf0.get("notes", ""):
        _hits.append("checkpoint/manifest: P06-B16 paragraph already present")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: this run continues exactly from the P06-B15-R1 state ----
    if _ck0.get("last_completed_task_id") != "P06-B15-R1" \
            or _ck0.get("last_session_id") != "S-20261130-005" \
            or _ck0.get("current_batch_id") != "P06-B15-R1":
        sys.exit(f"PRECONDITION REFUSAL: checkpoint not at the P06-B15-R1 state "
                 f"(last_completed_task_id={_ck0.get('last_completed_task_id')}, "
                 f"last_session_id={_ck0.get('last_session_id')}, "
                 f"current_batch_id={_ck0.get('current_batch_id')})")
    if _ck0.get("pending_task_ids") != [] \
            or _ck0.get("open_issue_ids") != ["ISSUE-P06-050", "ISSUE-P06-051",
                                              "ISSUE-P06-052"]:
        sys.exit(f"PRECONDITION REFUSAL: pending/open drifted "
                 f"(pending={_ck0.get('pending_task_ids')}, "
                 f"open={_ck0.get('open_issue_ids')})")
    if _ck0.get("next_session_plan") != PREV_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint next_session_plan drifted")
    _r036 = reg_byid.get("ART-P06-036")
    _r002 = reg_byid.get("ART-P02-002")
    if _r036 is None or _r036[10] != "48" or _r002 is None or _r002[10] != "19":
        sys.exit(f"PRECONDITION REFUSAL: registry base versions drifted "
                 f"(036={_r036 and _r036[10]}, 002={_r002 and _r002[10]})")
    if len(ar0) - 1 != 2517 or ar0[-1][0] != "ART-P06-2439":
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={ar0[-1][0]}; expected 2517 / "
                 f"ART-P06-2439)")
    _ev0 = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(_ev0, 13, "evidence_registry(pre)")
    if len(_ev0) - 1 != 515 or _ev0[-1][0] != "EV-P06-479":
        sys.exit(f"PRECONDITION REFUSAL: evidence_registry state drifted "
                 f"(rows={len(_ev0) - 1}, tail={_ev0[-1][0]}; expected 515 / "
                 f"EV-P06-479)")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}"))
    if _snap0.get("rows_total") != 2517 or _snap0.get("result") != "PASS" \
            or _snap0.get("drift") != [] or _snap0.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: VAL-P06-002 snapshot state drifted "
                 f"(rows_total={_snap0.get('rows_total')}, result={_snap0.get('result')}, "
                 f"drift={_snap0.get('drift')}, missing={_snap0.get('missing')}; "
                 f"expected v48 2517-row 0-drift PASS)")
    _mt0 = read_csv(f"{ROOT}/{MT}")
    assert_cols(_mt0, 14, "module_tasks(pre)")
    _m38 = [r for r in _mt0[1:] if r and r[0] == "MOD-038"]
    if len(_m38) != 1 or _m38[0][9] != "NOT_STARTED" or _m38[0][5] != "0" \
            or _m38[0][4] != "40":
        sys.exit(f"PRECONDITION REFUSAL: module_tasks MOD-038 not at the "
                 f"NOT_STARTED/analyzed=0/related=40 state ({_m38})")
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
        sys.exit(f"PRECONDITION REFUSAL: {VAL002} not at the coupled v48 state "
                 f"(rows={len(_v2)}, executed_at={_v2 and _v2[0][14]!r} vs snapshot "
                 f"{_snap0.get('executed_at')!r}, "
                 f"marker={'present' if _v2 and VAL002_FOLLOW in _v2[0][15] else 'absent'})")
    _assert_script_matches_registry(ar0)
    assert_funcs_matches_tsv()

    # ---- pre-write refusal (B9..B15 shape: backfill targets must be pristine) ----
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
    final_rows = len(ar0) - 1 + 201  # 200 report artifacts + script row
    assert final_rows == FINAL_ROWS, final_rows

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

    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results(pre)")
    new_vr = [row[:] for row in vr]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == VAL002]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024；B16 耦合 v49 快照）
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
    assert len(set(RAW.values())) == 40, "selected claims must be function-unique"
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
    #      notes: one batch fact line + the delivered-metadata-derived role;
    #      NO cross-function semantic summary — B15-R1 wording discipline) ----
    for fi, (fid, _name, _entry, _end, _ninstr, _src, mod, _log) in enumerate(FUNCS):
        note = MODULE_EV_PREFIX + f"；本函数 role（交付 metadata 派生）：{ROLE[fid]}"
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

    # ---- function_progress rows ----
    fpid = {r[0]: i for i, r in enumerate(new_fp)}
    for fi, (fid, _name, _entry, _end, _ninstr, _src, mod, _log) in enumerate(FUNCS):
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

    # ---- module_tasks: MOD-038 reaches full analyzed coverage ----
    mti = [i for i, r in enumerate(new_mt) if r and r[0] == "MOD-038"]
    assert len(mti) == 1
    i = mti[0]
    assert new_mt[i][9] == "NOT_STARTED", new_mt[i][9]
    assert new_mt[i][5] == "0", new_mt[i][5]
    assert new_mt[i][4] == "40", new_mt[i][4]
    new_mt[i][5] = new_mt[i][4]
    new_mt[i][9] = "IN_PROGRESS"
    new_mt[i][13] = ("P06-B16/S-20261130-006：40/40 函数 F06_SEMANTIC_ANALYZED（MOD-038 "
                     "app/pkg/r3labs/sse 全模块单批三导出组 a 13/b 12/c 15 并行；文件构成 "
                     "client 11/server 12/stream 8/event 4/event_log 3/http 2，槽位尺寸"
                     "跨度 32–3296B（function_master.function_size 口径）；SSE 客户端/服务端"
                     "实现非均一族，逐函数语义以各函数交付件为准，本批不设跨函数家族概括"
                     "（B15-R1 外审措辞纪律）；包路径保留 github.com/r3labs/sse 上游名"
                     "（本地化派生码），依赖表 DEP-012 github.com/gin-contrib/sse 为另一"
                     "不同包（P03 登记与 P05 报告既有事实）；345 条直呼 rel32 两层自证=="
                     "冻结 DB 边 a 199/b 56/c 90）；P07 重建未开始故 IN_PROGRESS，待外部复审")
    assert_cols(new_mt, 14, "module_tasks(new)")

    # ---- batch_tasks P06-B16 ----
    FIDS = ";".join(f[0] for f in FUNCS)
    new_bt.append([BATCH, "MOD-038",
                   "MOD-038 app/pkg/r3labs/sse 全模块 40 函数语义分析（单模块三导出组"
                   "并行：a 13/b 12/c 15）",
                   "adaptive_single_module_three_groups",
                   FIDS, 40,
                   "MIXED(指令 8-686；SSE 客户端/服务端实现非均一族；40/40 反编译成功)",
                   "P06-B15-R1", "1", "1", "COMPLETED", SESSION,
                   "ghidra_proj/export_p06_b16_a.log;ghidra_proj/export_p06_b16_b.log;"
                   "ghidra_proj/export_p06_b16_c.log;"
                   "analysis/disassembly/db(ART-P04-009 call_edges 钉扎);"
                   "tracking/csv/function_master.csv(ART-P02-001);B1..B15 批次报告;"
                   "ghidra_proj/tpg_app.gpr",
                   f"analysis/function_reports/FUNC-0xd2cfa0..FUNC-0xd31f80(ART-P06-{ART_BASE}.."
                   f"ART-P06-{ART_BASE + 199});ghidra_proj/export_p06_b16_a.log;"
                   "ghidra_proj/export_p06_b16_b.log;ghidra_proj/export_p06_b16_c.log;"
                   "tracking/csv/function_progress.csv",
                   "40/40 asm+伪代码+ELF 解码一致（40/40 反编译成功）；345 条直呼 rel32 两层"
                   "自证==DB 边（a 199/b 56/c 90；L1 逐条字节重算+L2 与冻结 DB "
                   "CALL_DIRECT/DIRECT 逐调用点双向集合相等，--verify 可复跑，总数由 DB "
                   "推导钉扎）；边界口径：funcs_full.tsv end 列==asm 末条指令推导排他端=="
                   "metadata end 直等（本批无勘误；Ghidra 导出头 body_end 标签仍为 -1 旧"
                   "口径，头标签未采信沿 B14/B15 先例）；40 全量程序化核验；双轨状态 "
                   "F06+R01 落表",
                   "①MOD-038 为 SSE 客户端/服务端实现非均一族（client 11/server 12/"
                   "stream 8/event 4/event_log 3/http 2，槽位尺寸 32–3296B），逐函数语义"
                   "以各函数交付件为准，本批不设跨函数家族概括（B15-R1 外审措辞纪律）；"
                   "②本批 funcs_full.tsv end 列已=末条指令推导排他端（主会话按正确口径"
                   "交付），metadata==asm==TSV 直等断言，无 B15 式 +1 校准；③登记区间"
                   "实查：ART 尾 2439→本批 2440..2639+2640 载体、EV 480..519（登记前"
                   "空闲号断言）；④本会话同录 B15-R1 外部复审通过收官（GitHub 静态审核："
                   "家族描述六面纠正认可、P07 分族重建指引认可、VAL-P03-002 单行整理认可、"
                   "登记完整性 2517 静态核对通过；复审范围声明=未本地重跑验证器、未逐函数"
                   "复核 ELF）；⑤本批零新增 issue，既有 ISSUE-P06-050/051/052 保持 OPEN；"
                   "P07 重建素材以各函数交付件为准（本批不设整包级模板化概括）"])
    assert_cols(new_bt, 16, "batch_tasks(new)")

    # ---- project_tasks P06-B16 ----
    new_pt.append([TASK, "P06",
                   "P06-B16 MOD-038 r3labs/sse 全模块 40 函数语义分析（单模块三导出组并行）",
                   "P06-B15-R1 后按 checkpoint 计划启动：P1_HIGH MOD-038 app/pkg/"
                   "r3labs/sse 40 函数一批完成；40/40 反编译成功；345 条直呼 rel32 两层"
                   "自证==冻结 DB 边",
                   "P06-B15-R1", "", "COMPLETED", "AI", BATCH,
                   "ghidra_proj/export_p06_b16_a.log;ghidra_proj/export_p06_b16_b.log;"
                   "ghidra_proj/export_p06_b16_c.log;"
                   "analysis/disassembly/db(ART-P04-009 call_edges 钉扎);B1..B15 批次报告",
                   f"{SCRIPT_REL};automation/validators/p06_registry_validation.json;"
                   "analysis/function_reports/FUNC-0xd2cfa0..FUNC-0xd31f80;tracking/csv/"
                   "*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "40/40 反编译成功；345 条直呼 rel32 两层自证==DB 边（a 199/b 56/"
                   "c 90；L1 字节重算+L2 与冻结 DB CALL_DIRECT/DIRECT 逐调用点双向集合相等，"
                   "--verify 可复跑）；end 口径=TSV end 列直等无勘误；40 全量程序化核验；"
                   "双轨状态 F06+R01 落表",
                   T, T,
                   "①模块为 SSE 客户端/服务端实现非均一族，逐函数语义以交付件为准，注册"
                   "措辞不设家族/整包概括（B15-R1 措辞纪律）；②end 口径本批无勘误"
                   "（TSV==asm==metadata 直等；Ghidra 头标签 -1 旧口径未采信）；③登记"
                   "区间实查（ART 尾 2439→本批 2440..2640；EV 480..519）；④B15-R1 外部"
                   "复审通过收官同录（范围声明=未本地重跑验证器、未逐函数复核 ELF）；"
                   "⑤EV-P06-480..519（40 函数逐函数一条，登记前空闲号断言，EV notes="
                   "中性批行+交付 metadata 派生 role）；function_progress 40 行 F06+R01；"
                   "ART-P02-002 v20 重登记；MOD-038 module_tasks analyzed 40/40 "
                   "IN_PROGRESS 待复审；关联字段回填 80 文件（40×metadata.json/"
                   "evidence.json：session_id/artifact_ids/registered_evidence_ids/"
                   "created_at）"])
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- session_history S-20261130-006 ----
    new_sh.append([SESSION, TODAY,
                   "P06-B16 MOD-038 r3labs/sse 全模块 40 函数语义分析（单模块三导出组"
                   "并行：a 13/b 12/c 15）",
                   "P06", BATCH, FIDS,
                   "会话双主题：（一）P06-B15-R1 外部复审通过收官——GitHub 静态审核：家族"
                   "描述六面纠正认可、P07 分族重建指引认可、VAL-P03-002 单行整理认可、"
                   "登记完整性 2517 静态核对通过；复审范围声明=未本地重跑验证器、未逐函数"
                   "复核 ELF。（二）P06-B16 批次：P06-B15-R1 后启动 MOD-038 app/pkg/"
                   "r3labs/sse 全模块 40 函数语义分析，三导出组并行（a 13/b 12/c 15）。"
                   "40/40 反编译成功；模块为 SSE 客户端/服务端实现非均一族（文件构成 "
                   "client 11/server 12/stream 8/event 4/event_log 3/http 2，槽位尺寸"
                   "跨度 32–3296B），逐函数语义以各函数交付件为准，本批不设跨函数家族"
                   "概括（B15-R1 外审措辞纪律）；包路径保留 github.com/r3labs/sse 上游名"
                   "（本地化派生码），依赖表 DEP-012 github.com/gin-contrib/sse 为另一"
                   "不同包（P03 登记与 P05 报告既有事实）。345 条直呼 rel32 两层自证=="
                   "冻结 DB 边（L1 逐条字节重算+L2 与冻结 DB CALL_DIRECT/DIRECT 逐调用点"
                   "双向集合相等；a 199/b 56/c 90，总数由 DB 推导钉扎，--verify 可复跑）；"
                   "边界口径：funcs_full.tsv end 列已=末条指令推导排他端（主会话按正确"
                   "口径交付），metadata==asm==TSV 直等逐函数断言，无 B15 式 +1 校准"
                   "（Ghidra 导出头 body_end 标签仍为 -1 旧口径，头标签未采信沿 B14/B15 "
                   "先例）；登记区间实查：ART 尾 2439→本批 ART-P06-2440..2639+2640 载体、"
                   "EV-P06-480..519（登记前空闲号断言）。落登记：ART-P06-2440..2640；"
                   "EV-P06-480..519；function_progress 40 行 F06+R01；module_tasks "
                   "MOD-038 40/40 IN_PROGRESS 待复审；ART-P02-002 v20；036 v49 快照；"
                   "关联字段回填 80 文件。演练：--self-test+--check-deliverables+"
                   "--test-refusal 双场景+--test-rollback（清跑后树内 --verify PASS，"
                   "B15-R1 教训入制）+一次性守卫重跑拒绝",
                   f"{SCRIPT_REL};ghidra_proj/export_p06_b16_a.log;ghidra_proj/export_p06_b16_b.log;"
                   "ghidra_proj/export_p06_b16_c.log;"
                   "analysis/function_reports/FUNC-0xd2cfa0..FUNC-0xd31f80;"
                   "automation/validators/p06_registry_validation.json;tracking/csv/*.csv;"
                   "tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "40", "0",
                   "本批零新增 issue；既有 ISSUE-P06-050/051/052 保持 OPEN",
                   f"{ROOT}/tracking/session/session_checkpoint.json",
                   NEXT_PLAN,
                   "复现命令：python3 automation/scripts/p06_b16_register.py --self-test、"
                   "--verify、--check-deliverables 与 --test-no-post-envelope-exit（应 "
                   "PASS）；--test-refusal 与 --test-rollback（主检出，依赖 git 历史 "
                   + BASE_COMMIT[:7] + "，应 PASS）；git archive HEAD 干净副本运行验证器应 "
                   "PASS；Ghidra 导出命令与日志见 ghidra_proj/export_p06_b16_{a,b,c}.log；"
                   "本提交以 GIT_*_DATE 定点使记录时间==提交时间；CALL 权威口径：rel32 直呼 "
                   "345（a 199/b 56/c 90，DB 推导钉扎）；end 权威口径：funcs_full.tsv end "
                   "列==排他端（直等，无勘误）；SHA 见 git log"])
    assert_cols(new_sh, 14, "session_history(new)")

    # ---- checkpoint / manifest ----
    new_c["status"] = "P06_IN_PROGRESS"
    new_c["current_phase"] = "P06_IN_PROGRESS"
    new_c["last_session_id"] = SESSION
    new_c["last_completed_task_id"] = TASK
    new_c["current_batch_id"] = BATCH
    new_c["current_module_id"] = "MOD-038"
    new_c["pending_task_ids"] = []
    new_c["open_issue_ids"] = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052"]
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = NEXT_PLAN
    new_c["notes"] = (_ck0.get("notes", "") +
     " P06-B15-R1 外部复审通过收官（GitHub 静态审核：家族描述六面纠正认可、P07 分族重建"
     "指引认可、VAL-P03-002 单行整理认可、登记完整性 2517 静态核对通过；复审范围声明=未本地"
     "重跑验证器、未逐函数复核 ELF）。"
     f" P06-B16（{SESSION}，{TODAY}）：MOD-038 app/pkg/r3labs/sse 全模块 40 函数语义分析"
     "完成（单模块三导出组并行：a 13/b 12/c 15）——40/40 反编译成功；文件构成 client 11/"
     "server 12/stream 8/event 4/event_log 3/http 2，槽位尺寸跨度 32–3296B"
     "（function_master.function_size 口径）；模块为 SSE 客户端/服务端实现非均一族，逐函数"
     "语义以各交付件为准（B15-R1 措辞纪律：不预设跨函数家族概括）；包路径保留 "
     "github.com/r3labs/sse 上游名（本地化派生码），依赖表 DEP-012 github.com/gin-contrib/"
     "sse 为另一不同包（P03 登记与 P05 报告既有事实）；345 条直呼 rel32 两层自证==冻结 DB "
     "边（L1 字节重算+L2 逐调用点双向集合相等；a 199/b 56/c 90，总数由 DB 推导钉扎，本批无"
     "家族目标普查）；边界口径：funcs_full.tsv end 列==asm 末条指令推导排他端==metadata end "
     "直等逐函数断言（本批无勘误；Ghidra 导出头 body_end 标签仍为 -1 旧口径，头标签未采信）；"
     "登记区间实查：ART 尾 2439→本批 ART-P06-2440..2640/EV-P06-480..519；既有 "
     "ISSUE-P06-050/051/052 保持 OPEN，本批零新增 issue；EV 归一化机械提取（B13-R1 无默认 A "
     "规则），EV notes 每函数一条中性描述+role 由交付 metadata 派生；关联字段回填 80 文件"
     "（40×metadata.json/evidence.json）；MOD-038 40/40 IN_PROGRESS 待复审；ART-P02-002 "
     "v20。036 v49 快照同步。P06-B16 待外部复审。")

    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B16 ({SESSION}, {TODAY}): MOD-038 app/pkg/r3labs/sse whole-module "
     f"semantic analysis - 40 functions in three export groups (a 13 / b 12 / c 15), "
     f"40/40 decompiled OK. File composition client 11 / server 12 / stream 8 / "
     f"event 4 / event_log 3 / http 2; slot-size span 32-3296 B "
     f"(function_master.function_size caliber). The module is an SSE client/server "
     f"implementation, NOT a uniform family: per-function semantics are carried by "
     f"the per-function deliverables and no cross-function family summary is preset "
     f"in the registry wording (B15-R1 wording discipline). Package-path provenance "
     f"(pre-existing P03/P05 facts): the package path keeps the upstream name "
     f"github.com/r3labs/sse (localized fork); dependency table DEP-012 "
     f"github.com/gin-contrib/sse is a different package. All 345 direct rel32 "
     f"calls two-layer verified: L1 byte-recompute == displayed target, and L2 "
     f"per-callsite bidirectional exact-set equality against the frozen DB "
     f"CALL_DIRECT/DIRECT rows (call_edges ART-P04-009, sha-pinned before read); "
     f"totals asserted at the build-time DB-derived values rel32 345 = a 199 / "
     f"b 56 / c 90 (no family-target census in this batch). End caliber: the "
     f"funcs_full.tsv end column is ALREADY the true asm-measured exclusive end "
     f"(main session delivered the corrected caliber), so metadata end == asm end "
     f"== TSV column asserted directly equal per function — no B15-style +1 "
     f"calibration erratum (the Ghidra listing header body_end label still carries "
     f"the -1-byte old caliber; header labels not adopted, B14/B15 precedent). "
     f"This session also records the P06-B15-R1 external review PASS closure "
     f"(GitHub static review: the six-way family-description correction accepted, "
     f"the P07 per-type-family rebuild guidance accepted, the VAL-P03-002 "
     f"single-row consolidation accepted, registration completeness 2517 static "
     f"cross-check passed; review-scope declaration = validators NOT re-executed "
     f"locally, no per-function ELF re-review). Registration ranges verified free "
     f"then pinned: ART tail 2439 -> ART-P06-2440..2639 + carrier 2640, EV-P06-"
     f"480..519. EV normalization mechanically extracted (B13-R1 no-default-"
     f"confidence rule); EV notes carry one neutral line per function + the role "
     f"derived from the delivered metadata. ART-P06-2440..2640; EV-P06-480..519; "
     f"80 report files session/artifact-id backfilled; MOD-038 module_tasks "
     f"reaches full analyzed coverage 40/40 IN_PROGRESS pending review. "
     f"ART-P02-002 v20. 036 snapshot v49. P06-B16 awaits external review.")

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
        p06_txn.atomic_write(f"{ROOT}/{CK}",
                             json.dumps(new_c, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/{MF}",
                             json.dumps(new_m, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")

        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r = new_ar[byid2["ART-P06-036"]]
        assert r[10] == "48", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "49"
        r[11] = T
        r[12] = SESSION
        r[13] = ("VAL-P06-002 验证记录（v49：P06-B16 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        fp_row = new_ar[byid2["ART-P02-002"]]
        assert fp_row[10] == "19", fp_row[10]
        fp_row[8] = str(os.path.getsize(fp_path))
        fp_row[9] = sha256(fp_path)
        fp_row[10] = "20"
        fp_row[11] = T
        fp_row[12] = SESSION
        fp_row[13] = fp_row[13] + ("；v20（P06-B16/S-20261130-006）：40 行 MOD-038 "
                                   "r3labs/sse 全模块单批（三导出组 a 13/b 12/c 15 并行）升至 "
                                   "F06_SEMANTIC_ANALYZED/R01_SOURCE_IDENTIFIED，单模块 "
                                   "40/40 全覆盖，sha/size 随写入重算")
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
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b16gate-"), "gate.json")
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
    print(f"OK P06-B16 records written with anchor {T}")
    print(f"  200 report artifacts ART-P06-{ART_BASE}..{ART_BASE + 199} + "
          f"{art_id(len(FUNCS), 0)} carrier; EV-P06-{EV_BASE}..{EV_BASE + 39}; "
          f"registry rows_total={final_rows}")
    print(f"  function_progress 40 rows F06+R01; module_tasks MOD-038 40/40 "
          f"IN_PROGRESS; batch_tasks/project_tasks {TASK}; session_history {SESSION}; "
          f"open issues 050/051/052 kept (no new issue); "
          f"VAL-P06-002 executed_at={T} (follows the v49 snapshot); 036 snapshot v49 "
          f"(gate-validated, 0 drift); ART-P02-002 v20; 80 report files backfilled "
          f"(40x metadata.json/evidence.json)")
    print(f"  extraction: levels {_lvl_cnt or '{}'}; confidences {_conf_cnt or '{}'}; "
          f"statuses {_st_cnt or '{}'}")


if __name__ == "__main__":
    main()
