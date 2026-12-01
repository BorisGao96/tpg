#!/usr/bin/env python3
"""P07-B21 registration: the FIRST P07 source-reconstruction batch (base-layer
first, per the user's P07 authorization + the S-20261201-007 initial rulings):
six modules, 37 function rows = 36 business functions advanced
R01_SOURCE_IDENTIFIED -> R06_IMPLEMENTED + 1 GENERATED compiler artifact
(FUNC-0xd1cd40 type:.eq.AudioSpeechParam) kept at R01 with a
"reconstruction N/A (compiler artifact, MOD-022 precedent)" note.

Reconstructed deliverables (all delivered by the two P07 reconstruction groups
b21-grp-rb / b21-grp-ra and placed under reconstruction/; this script only
REGISTERS them and never writes them):
  reconstruction/go.mod                                  (module app, go 1.21.5
                                                          per P01 BuildInfo,
                                                          8 requires, every
                                                          version recorded in
                                                          dependency_master)
  reconstruction/app/configs/configs.go                  MOD-001 4 functions
  reconstruction/app/internal/pkg/cache/redis.go         MOD-003 27 functions
  reconstruction/app/internal/pkg/config/config.go       MOD-004 1 function
  reconstruction/app/internal/pkg/util/common.go         MOD-009 1 function
  reconstruction/app/internal/web/code/code.go           MOD-012 2 functions
  reconstruction/app/internal/web/service/audio_service/
          entity/param.go                                MOD-032 1 business
                                                          (+1 GENERATED not
                                                          reconstructed)
  + 6 per-module source_mapping.json (fid -> file/symbol/r_state/evidence/
    placeholder/deviations; delivered verbatim, including the MOD-003
    staging_note/go_mod_gap fields whose flagged DEP-082 gap was closed in the
    project go.mod afterwards).

ID-SERIES RULING (check required by the task, recorded here): the registry validator
automation/validators/p06_validate_registry.py treats artifact ids as OPAQUE
strings (row column 0 used only as an identity key; no prefix/sequence parsing
anywhere under automation/validators/), so a new P07 series is compatible.
This batch therefore starts ART-P07-0001..0014 and does NOT continue the
ART-P06 numeric tail (3818). The registration ranges are verified free before
hard-coding (no ART-P07-* id exists in the pre-run registry).

Registration plan (registry grows 3896 -> 3910):
  ART-P07-0001 reconstruction/go.mod (RECONSTRUCTION_CONFIG)
  ART-P07-0002..0007 six SOURCE_CODE rows (one per module, sha/size pinned)
  ART-P07-0008..0013 six SOURCE_MAPPING rows (one per module, sha/size
                     pinned; the source_mapping.csv TABLE is untouched -
                     its population belongs to a later P07 decision)
  ART-P07-0014 this script (REGISTRATION_SCRIPT, reg==disk asserted)
  ART-P06-036 snapshot row v61 -> v62 (3910 rows PASS 0 drift,
               snapshot_gate full-field validated)
  ART-P02-002 function_progress pin v25 -> v26 (37-row advance)

Tracking plane:
  function_progress 37 rows: 36 business rows reconstruction_status
  R01_SOURCE_IDENTIFIED -> R06_IMPLEMENTED (the analysis_status column is NOT
  touched - the AGENTS sec.7 dual-track rule; it stays F06_SEMANTIC_ANALYZED
  everywhere), last_session_id/last_updated = this session/anchor, the two
  new ART ids appended to artifact_ids, and a per-module B21 note APPENDED
  (P06 history preserved); the GENERATED row keeps R01_SOURCE_IDENTIFIED with
  the exact note "；P07-B21：reconstruction N/A（compiler artifact, MOD-022
  先例）". module_tasks six rows: reconstructed_function_count filled
  (MOD-001 4 / MOD-003 27 / MOD-004 1 / MOD-009 1 / MOD-012 2 / MOD-032 1 -
  the GENERATED wrapper is NOT counted), status IN_PROGRESS (MOD-001's P06
  analysis COMPLETED reopens for the P07 reconstruction review - the
  dispatcher ruling "status IN_PROGRESS 待复审"), notes APPENDED with the
  B21 reconstruction segment; analyzed/related/paths untouched. No
  batch_tasks/project_tasks rows are created (P07-B21 was already set as
  current_batch_id by the S-20261201-007 authorization session; the batch/
  project tables are zero-touch asserted). issue_tracker 103 rows ZERO-TOUCH
  (061 OPEN + gate sentence + created==updated asserted). evidence_registry
  zero-touch (788 rows, tail EV-P06-752).

Resident verification (re-runnable via --verify), the carrier checks for a
source-reconstruction batch:
  - THREE-WAY CONSISTENCY per function id (36 business): the mapping JSON's
    file exists on disk; the symbol resolves in that file (per-shape: method
    regex for pkg.(*T).M, base-decl for closures *.funcN with the base
    func/method present, plain "func Name(" for top-level funcs, func init(
    where present, documented compiler-decomposition forms - *.init /
    *.map.init.0 / type:.eq.* - require the fid annotated in the file);
    r_state == the function_progress reconstruction_status column with the
    delivered-notation normalization R06 == R06_IMPLEMENTED; the GENERATED
    mapping row (r_state R00_NOT_STARTED + placeholder
    GENERATED_NOT_RECONSTRUCTED) is exempt by the registered rule and must
    map to the untouched R01_SOURCE_IDENTIFIED progress row;
  - the analysis_status column of all 37 rows is still F06_SEMANTIC_ANALYZED
    (dual-track integrity);
  - TODO_RECONSTRUCTION five-element format: exactly ONE parenthesized
    TODO_RECONSTRUCTION(...) block across the six .go files (the controlled
    accessor configs.GetConfig() - a reconstructed NAME, not a placeholder
    function; placeholder count is 0), carrying function_id=, issue_id=,
    原因=, 预期替换条件=, 可能影响= (AGENTS sec.7.3);
  - function-header coverage 36/36: every business fid annotated in its
    file's comment plane, and every file carries the batch marker (its P06
    analysis batch), the evidence marker (analysis/function_reports/) and an
    R-state marker; every "Reconstruction of FUNC-..." header line that
    exists must carry the full shape (P06 batch + evidence: + R-state:);
  - gofmt -l over the reconstruction tree: zero output;
  - go.mod <-> dependency_master cross-check: 8 requires, each DEP-xxx
    comment resolves to dependency_master with an exactly equal
    module_path+module_version, plus "module app" and "go 1.21.5";
  - the AGENTS sec.12 credential scan over the script source + all 13 new
    reconstruction files (sk- lineage + the B19-R1 credential-shape
    scanner; zero hits asserted - the base layer must be credential-free);
  - the registry plane at the B21 terminal state: 3910 rows, tail
    ART-P07-0014 (this script, v1, reg==disk), the 12 deliverable rows
    reg==disk, 036 v62 pinning the on-disk snapshot (3910 rows PASS 0
    drift, executed_at == 036 created_at), ART-P02-002 v26 pinning
    function_progress.csv;
  - the coupled VR state (VAL-P06-002 executed_at == the 036 anchor with the
    v62(P07-B21) follow marker appended and the v58..v61 history kept,
    VAL-P03-002 at the single 2026-11-30T04:35:34Z PASS state);
  - the module_tasks / function_progress / session_history / checkpoint /
    manifest planes at the B21 post state;
  - the bare validator (subprocess, read-only) 0 drift.

--check-deliverables (read-only): the 13 reconstruction files exist; each
mapping JSON parses, its module_id matches, its mapping count matches the
registered composition (4/27/1/1/2/2), every mapping's file exists and its
symbol resolves per the shapes above, r_state inside the delivered
vocabulary {R06, R06_IMPLEMENTED, R01_SOURCE_IDENTIFIED, R00_NOT_STARTED},
evidence non-empty, summary consistent (total == mappings,
implemented == #R06*, placeholder == 0, MOD-032
generated_not_reconstructed == 1); each .go file declares the expected
package, contains all its business fids and the batch/evidence/R-state
markers; configs.go carries exactly one five-element TODO_RECONSTRUCTION;
go.mod module/go/8-requires/dependency_master cross-check; the sec.12 scan
over the 14-file scope. Missing files or any schema problem is a FAILURE
(this batch registers only complete deliveries). Production mode runs the
same precheck pre-envelope and refuses on any finding.

Discipline (P06-B2..B20-R3 lineage, adapted): ONE-SHOT guard over the
record classes + preconditions (checkpoint at the post-S-20261201-007
authorization state: current_phase=P07_IN_PROGRESS,
current_batch_id=P07-B21, last_session_id=S-20261201-006,
last_completed_task_id=P06-B20-R3, pending/blocked empty, open ==
[050,051,052,055,056,057,058,059,060,061]; 036 v61 == 3896 rows 0 drift,
ART-P02-002 v25, registry 3896 rows tail ART-P06-3818, EVREG 788 rows tail
EV-P06-752; VR VAL-P03-002 exactly 1 row at 2026-11-30T04:35:34Z, VAL-P06-002
executed_at == the v61 snapshot executed_at with the v61(B20-R3) marker and
WITHOUT the v62 marker; issue_tracker 103 rows tail ISSUE-P06-061 with the
B20 gate sentence and created==updated; module_tasks six rows at the
pre-state (recon 0; MOD-001 COMPLETED, the other five IN_PROGRESS;
analyzed/related at the registered figures); function_progress 37 rows at
F06/R01; bare validator 0 drift at pre-flight); pre-write refusal on
already-advanced function_progress targets; one transactional envelope
(snapshot gate INSIDE; final gate the sole success confirmation INSIDE;
BaseException rollback restores pre-run bytes of every touched file;
issue_tracker/batch_tasks/project_tasks/evidence_registry and all 13
delivered reconstruction files byte-identity asserted zero-touch);
--test-refusal (four scenarios: pre-registered ART-P07-0014 row /
pre-advanced function_progress target / pre-seeded session row /
pre-appended VAL-P06-002 v62 marker) / --test-rollback (isolated tree =
git archive f899080 + version-pinned shared scripts + THIS script + the 13
reconstruction deliverables copied pristine from disk; injected final-gate
failure rolls back byte-identically; the clean round ends with the drill
tree's own full --verify PASSING - this batch is its own terminal state,
the B15-R1 lesson exercised at full strength; production-tree changeset
equality once production has run, two-tree determinism before) /
--self-test (assert_cols negative+positive, the symbol resolver per shape
positive/negative, the r_state normalization positive/negative, the
TODO five-element parser positive on the live configs.go block + five
element-deletion mutants, the module_tasks builder on synthetic rows with
missing-row/pre-state-drift negatives, the function_progress builder
positive + advanced-row negative, the go.mod dependency_master cross-check
positive on the live tree + version-mutant negative in an isolated copy,
the ART row builder id/shape assertions, sec.12 scanner boundary
positives/negatives with zero hits on the real 14-file scope and a
runtime-assembled body detected when injected) / --test-no-post-envelope-exit;
all record timestamps == the production anchor (argv[1], date -u).

Not done by this script (explicit): go build / go mod download (R07 belongs
to P09), git commit, the source_mapping.csv table, batch_tasks/
project_tasks rows, evidence_registry rows, any census, any write to the
delivered reconstruction files.

Usage: p07_b21_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --check-deliverables |
            --test-no-post-envelope-exit | --test-refusal | --test-rollback |
            --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, re, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261201-008"
BATCH = "P07-B21"
TASK = "P07-B21"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"

BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
GEN_FID = "FUNC-0xd1cd40"  # type:.eq.AudioSpeechParam - GENERATED, not reconstructed

# (module_id, mapping json rel, go source rel, go package leaf, the module's
#  P06 analysis batch, #mappings in the JSON, #reconstructed business fids)
MODULES = [
    ("MOD-001", "app/configs/source_mapping.json",
     "app/configs/configs.go", "configs", "P06-B14", 4, 4),
    ("MOD-003", "app/internal/pkg/cache/source_mapping.json",
     "app/internal/pkg/cache/redis.go", "cache", "P06-B18", 27, 27),
    ("MOD-004", "app/internal/pkg/config/source_mapping.json",
     "app/internal/pkg/config/config.go", "config", "P06-B18", 1, 1),
    ("MOD-009", "app/internal/pkg/util/source_mapping.json",
     "app/internal/pkg/util/common.go", "util", "P06-B18", 1, 1),
    ("MOD-012", "app/internal/web/code/source_mapping.json",
     "app/internal/web/code/code.go", "code", "P06-B18", 2, 2),
    ("MOD-032", "app/internal/web/service/audio_service/entity/source_mapping.json",
     "app/internal/web/service/audio_service/entity/param.go", "entity",
     "P06-B20", 2, 1),
]
assert [m[0] for m in MODULES] == \
    ["MOD-001", "MOD-003", "MOD-004", "MOD-009", "MOD-012", "MOD-032"]
assert sum(m[6] for m in MODULES) == 36
assert sum(m[5] for m in MODULES) == 37
assert len(set(m[2] for m in MODULES)) == 6
assert len(set(m[1] for m in MODULES)) == 6
GO_MOD_REL = "reconstruction/go.mod"
MOD_OF = {m[0]: m for m in MODULES}
RECON_COUNT = {m[0]: m[6] for m in MODULES}

# ART id plan (P07 series; verified free pre-run - no ART-P07-* exists)
ART_PLAN = [("ART-P07-0001", GO_MOD_REL, "RECONSTRUCTION_CONFIG", "GO_MOD", "")]
_i = 2
for m in MODULES:
    ART_PLAN.append((f"ART-P07-{_i:04d}", "reconstruction/" + m[2],
                     "SOURCE_CODE", "GO", m[0]))
    _i += 1
for m in MODULES:
    ART_PLAN.append((f"ART-P07-{_i:04d}", "reconstruction/" + m[1],
                     "SOURCE_MAPPING", "JSON", m[0]))
    _i += 1
SCRIPT_REL = "automation/scripts/p07_b21_register.py"
SELF_ART = "ART-P07-0014"
assert _i == 14 and ART_PLAN[-1][0] == "ART-P07-0013"
ART_IDS = [a[0] for a in ART_PLAN] + [SELF_ART]
assert len(ART_IDS) == 14 == len(set(ART_IDS))
ART_OF_PATH = {a[1]: a[0] for a in ART_PLAN}
SC_ART = {m[0]: f"ART-P07-{2 + i:04d}" for i, m in enumerate(MODULES)}
SM_ART = {m[0]: f"ART-P07-{8 + i:04d}" for i, m in enumerate(MODULES)}
assert SC_ART["MOD-001"] == "ART-P07-0002" and SM_ART["MOD-001"] == "ART-P07-0008"
assert SC_ART["MOD-032"] == "ART-P07-0007" and SM_ART["MOD-032"] == "ART-P07-0013"

DELIVERABLES = [GO_MOD_REL] + ["reconstruction/" + m[2] for m in MODULES] \
                          + ["reconstruction/" + m[1] for m in MODULES]
assert len(DELIVERABLES) == 13

FP = "tracking/csv/function_progress.csv"
MT = "tracking/csv/module_tasks.csv"
BT = "tracking/csv/batch_tasks.csv"
PT = "tracking/csv/project_tasks.csv"
SH = "tracking/csv/session_history.csv"
VR = "tracking/csv/validation_results.csv"
IT = "tracking/csv/issue_tracker.csv"
EVREG = "tracking/csv/evidence_registry.csv"
CK = "tracking/session/session_checkpoint.json"
MF = "config/project_manifest.json"

# files this transaction may write (rollback envelope) ...
TOUCHED = [REG, SNAP, FP, MT, SH, VR, CK, MF]
# ... and the files it must NEVER write (byte-identity asserted zero-touch;
# the 13 reconstruction deliverables are covered by the same assertion via
# DELIVERABLES)
ZERO_TOUCH = [IT, BT, PT, EVREG]

# registry/snapshot version pins and the VR follow policy (module level so
# production, --verify and the drills share the exact same constants)
SNAP_VER_PREV = "61"
SNAP_VER_NEW = "62"
FP_VER_PREV = "25"
FP_VER_NEW = "26"
REG_ROWS_PRE = 3896
REG_TAIL_PREV = "ART-P06-3818"
FINAL_ROWS = 3910  # 3896 + 14
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
BT_ROWS_PRE = 20
PT_ROWS_PRE = 106
IT_ROWS_PRE = 103
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
SNAP36_DESC = ("VAL-P06-002 验证记录（v62：P07-B21 最终文件集重生成，行数=提交树登记行数，"
               "与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 "
               "035 v3 描述与 ISSUE-P06-014）")
VAL002 = "VAL-P06-002"
VR_KEEP_TS = "2026-11-30T04:35:34Z"   # the single VAL-P03-002 row (B15-R1 state)
VAL002_FOLLOW = "；executed_at 跟随 v62 快照（P07-B21）"
VAL002_PREV_FOLLOW = "；executed_at 跟随 v61 快照（B20-R3）"
GEN_FP_NOTE = "；P07-B21：reconstruction N/A（compiler artifact, MOD-022 先例）"
CK_PREV_PLAN = ("P06 阶段分析覆盖收官：700/700 业务函数 F06_SEMANTIC_ANALYZED+"
                "R01_SOURCE_IDENTIFIED（ISSUE-P06-054 改册口径），B1..B20 全批次外审通过"
                "（B15/B16/B17/B18/B19/B20 各经 R 轮整改闭环），MOD-040 go-lego 按 "
                "AGENTS §5 仅版本级识别。**P07 源码重建启动决策待用户宣告**（沿 P05 冻结"
                "先例）；候选预备：模块 P07 优先级沿 module_tasks P0→P1、Issues 055"
                "（R_NEEDS_REVIEW）随 P7 处置；P10 候选清单 050/051/052/057/058/059/"
                "060/061+056/060/061 处置门禁（凭据轮换 17 站点待用户操作）")
CK_NEXT_PLAN = ("P07-B21 基础层重建登记完成，待外部复审。后续批沿主会话 B21 裁决"
                "基础层→主链推进（批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；"
                "R07 编译验证属 P09（本批未跑 go build/go mod download，go.sum 留 P09 "
                "生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+"
                "056/060/061 处置门禁，凭据轮换待用户操作）")
OPEN_ISSUE_IDS = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052",
                  "ISSUE-P06-055", "ISSUE-P06-056", "ISSUE-P06-057",
                  "ISSUE-P06-058", "ISSUE-P06-059", "ISSUE-P06-060",
                  "ISSUE-P06-061"]
ISSUE_061_GATE = "P10 门禁约束（B20"
AUTH_SESSION = "S-20261201-007"  # the P07 authorization session (present)
BASE_COMMIT = "f89908022dfc77d6773e3ff1d6f06a982226deb2"  # post-P07-auth tree
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
MOD_LIST = "MOD-001;MOD-003;MOD-004;MOD-009;MOD-012;MOD-032"

# delivered r_state vocabulary and the normalization to the function_progress
# column (the delivered notation R06 is shorthand for R06_IMPLEMENTED; the
# GENERATED mapping row declares R00_NOT_STARTED + GENERATED_NOT_RECONSTRUCTED
# and maps to the untouched R01_SOURCE_IDENTIFIED progress row by the
# registered rule)
RSTATE_MAP = {"R06": "R06_IMPLEMENTED", "R06_IMPLEMENTED": "R06_IMPLEMENTED",
              "R01_SOURCE_IDENTIFIED": "R01_SOURCE_IDENTIFIED",
              "R00_NOT_STARTED": "R00_NOT_STARTED"}

# ------------------------------- basic helpers ------------------------------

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


def gofmt_clean(tag):
    """gofmt -l over the six reconstructed .go files must produce ZERO output
    (go.mod is module syntax, NOT gofmt-parseable, and is excluded by design —
    its structural check is gomod_findings())."""
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/app"],
                       capture_output=True, text=True)
    if r.returncode != 0:
        sys.exit(f"FATAL: {tag}: gofmt failed: {r.stderr[-300:]}")
    if r.stdout.strip():
        sys.exit(f"FATAL: {tag}: gofmt -l reports unformatted file(s): "
                 f"{r.stdout.strip()[:400]}")


# --------------------------- delivered-plane loading ------------------------

def load_module_mappings():
    """Read the six delivered source_mapping.json files; assert the registered
    composition (module_id / mapping count / summary shape). Returns
    {module_id: json-dict}."""
    out = {}
    for mid, mrel, grel, pkg, pbatch, nmap, nrec in MODULES:
        j = json.load(open(f"{ROOT}/reconstruction/{mrel}", encoding="utf-8"))
        if j.get("module_id") != mid:
            sys.exit(f"FATAL: {mrel}: module_id {j.get('module_id')!r} != {mid}")
        ms = j.get("mappings")
        if not isinstance(ms, list) or len(ms) != nmap:
            sys.exit(f"FATAL: {mrel}: mappings {len(ms) if isinstance(ms, list) else '?'}"
                     f" != {nmap}")
        summ = j.get("summary")
        if not isinstance(summ, dict) or summ.get("total") != nmap \
                or summ.get("implemented") != nrec or summ.get("placeholder") != 0:
            sys.exit(f"FATAL: {mrel}: summary drift {summ!r} "
                     f"(expected total={nmap}, implemented={nrec}, placeholder=0)")
        if mid == "MOD-032" and summ.get("generated_not_reconstructed") != 1:
            sys.exit(f"FATAL: {mrel}: generated_not_reconstructed != 1")
        out[mid] = j
    return out


def mapping_fids(j):
    return [m["function_id"] for m in j["mappings"]]


# ---------------------------- symbol resolution -----------------------------

METHOD_RE = re.compile(r"^(.*)\.\(\*(\w+)\)\.(\w+)$")
CLOSURE_RE = re.compile(r"^(.*)\.(\w+)\.func(\d+)$")


def symbol_missing(sym, fid, text):
    """Return None if the mapping symbol resolves in the file text (per the
    shape rules documented in the module docstring), else a reason string.
    Pure function over (sym, fid, text) so --self-test can exercise it."""
    if sym.startswith("type:.eq."):
        return None if fid in text else "GENERATED fid not annotated"
    m = METHOD_RE.match(sym)
    if m:
        typ, meth = m.group(2), m.group(3)
        if re.search(rf"func \(\w+ \*{re.escape(typ)}\) {re.escape(meth)}\(", text):
            return None
        return f"method decl func (*{typ}) {meth}( not found"
    m = CLOSURE_RE.match(sym)
    if m:
        base = m.group(2)
        if re.search(rf"func \(\w+ \*?\w+\) {re.escape(base)}\(", text) \
                or re.search(rf"func {re.escape(base)}\(", text):
            return None
        return f"closure base decl for {base} not found"
    if sym.endswith(".map.init.0"):
        return None if "map.init.0" in text else "map.init.0 decomposition not annotated"
    short = sym.rsplit(".", 1)[1]
    if short == "init" and re.search(r"func init\(", text):
        return None
    if re.search(rf"func {re.escape(short)}\(", text):
        return None  # plain top-level func decl (Init/New/GetCnf/...)
    # documented compiler-decomposition form (e.g. pkg.init via a package-level
    # var initializer): the fid annotation (checked by the caller) is the
    # source-level carrier
    if fid in text:
        return None
    return "fid not annotated in file"


# ---------------------- TODO_RECONSTRUCTION five elements -------------------

TODO_ELEM = ("function_id=", "issue_id=", "原因=", "预期替换条件=", "可能影响=")


def _todo_blocks(t):
    """All parenthesized TODO_RECONSTRUCTION(...) bodies in a Go text, with
    ASCII-paren BALANCING (the live block itself contains nested parens like
    configs.config(0x2261700), so a [^)]* regex would truncate at the first
    inner close)."""
    out = []
    marker = "TODO_RECONSTRUCTION("
    i = 0
    while True:
        k = t.find(marker, i)
        if k < 0:
            break
        j = k + len(marker)
        depth = 1
        while j < len(t) and depth:
            if t[j] == "(":
                depth += 1
            elif t[j] == ")":
                depth -= 1
            j += 1
        out.append(t[k + len(marker):j - 1])
        i = j
    return out


def todo_findings(go_texts):
    """AGENTS sec.7.3 format guard: across the six .go files exactly ONE
    parenthesized TODO_RECONSTRUCTION(...) block may exist (the controlled
    accessor - placeholder count stays 0), and it must carry all five
    elements. Returns a list of finding strings (empty == clean)."""
    out = []
    blocks = []
    for rel, t in go_texts:
        for body in _todo_blocks(t):
            blocks.append((rel, body))
    if len(blocks) != 1:
        out.append(f"TODO_RECONSTRUCTION( blocks = {len(blocks)} != 1 "
                   f"(the controlled accessor is the only allowed one)")
        return out
    rel, body = blocks[0]
    missing = [e for e in TODO_ELEM if e not in body]
    if missing:
        out.append(f"{rel}: TODO_RECONSTRUCTION missing element(s) {missing}")
    return out


# ------------------------------ sec.12 guards -------------------------------

CRED_RE = re.compile(r"sk-[A-Za-z0-9_-]{6,}")
CRED_PREFIX_RE = re.compile(r"(?i)\b(?:ak|sk)_[A-Za-z0-9]{12,}")
CRED_DATASET_RE = re.compile(r"(?i)\bdataset-[A-Za-z0-9][A-Za-z0-9_-]{11,}")
CRED_RUN_RE = re.compile(r"[A-Za-z0-9]{24,}")
LOWERCASE_HEX_RE = re.compile(r"[0-9a-f]+")
CRED_ALLOWLIST_EXACT = {}


def cred_shape_hits(text, extra_exclude=()):
    """Credential-shaped literal hits (the B19-R1 rectified caliber): (b1)
    ak_/sk_ prefixed bodies, (b2) dataset- bodies, (b3) >=24 alnum runs with
    digit+upper+lower, (b4) >=24 alnum runs with digit+lower and no upper that
    are not pure lowercase hex (machine encodings/sha pins exempt)."""
    import fnmatch
    out = []
    for m in CRED_PREFIX_RE.finditer(text):
        out.append(m.group(0))
    for m in CRED_DATASET_RE.finditer(text):
        out.append(m.group(0))
    for m in CRED_RUN_RE.finditer(text):
        v = m.group(0)
        if v in extra_exclude or v in CRED_ALLOWLIST_EXACT:
            continue
        if any(v in h for h in out):
            continue
        has_d = any(ch.isdigit() for ch in v)
        has_u = any(ch.isupper() for ch in v)
        if has_d and has_u and any(ch.islower() for ch in v):
            out.append(v)                                    # (b3)
        elif has_d and not has_u \
                and not LOWERCASE_HEX_RE.fullmatch(v):
            out.append(v)                                    # (b4)
    return out


def scan_cred_fields(row, tag):
    for j, v in enumerate(row):
        if CRED_RE.search(v):
            sys.exit(f"FATAL: {tag} col {j}: credential-body pattern present "
                     "(AGENTS §12 — value must never be reproduced)")
        tb = cred_shape_hits(v)
        if tb:
            sys.exit(f"FATAL: {tag} col {j}: token-shaped body present "
                     f"(len {len(tb[0])}, AGENTS §12)")


def scan_writing_plane(tag):
    """AGENTS sec.12 guard: the script source + all 13 reconstruction
    deliverables (go.mod + six .go + six source_mapping.json)."""
    files = [os.path.abspath(__file__)] + [f"{ROOT}/{p}" for p in DELIVERABLES]
    assert len(files) == 14, len(files)
    for p in files:
        text = open(p, encoding="utf-8", errors="replace").read()
        if CRED_RE.search(text):
            sys.exit(f"FATAL: {tag}: sk- credential body present in {p} "
                     "(AGENTS §12)")
        tb = cred_shape_hits(text, extra_exclude=(BASE_COMMIT,))
        if tb:
            sys.exit(f"FATAL: {tag}: {len(tb)} credential-shaped body(ies) "
                     f"in {p} (first len {len(tb[0])}, AGENTS §12)")


# ------------------------ go.mod <-> dependency_master ----------------------

GOMOD_MODULE = "app"
GOMOD_GO = "go 1.21.5"


def read_go_mod():
    return open(f"{ROOT}/{GO_MOD_REL}", encoding="utf-8").read()


def gomod_findings():
    """go.mod structure + dependency_master cross-check. Returns a list of
    finding strings (empty == clean). The 8 require lines carry a trailing
    "// DEP-xxx" comment; each must resolve to dependency_master with an
    exactly equal module_path + module_version."""
    out = []
    t = read_go_mod()
    if f"module {GOMOD_MODULE}\n" not in t:
        out.append("go.mod: 'module app' declaration missing")
    if GOMOD_GO not in t.split("require")[0]:
        out.append("go.mod: 'go 1.21.5' directive missing/misplaced")
    reqs = []
    in_req = False
    for line in t.splitlines():
        s = line.strip()
        if s.startswith("require ("):
            in_req = True
            continue
        if in_req:
            if s == ")":
                in_req = False
                continue
            if s:
                reqs.append(s)
    dm = {}
    for r in read_csv(f"{ROOT}/tracking/csv/dependency_master.csv")[1:]:
        dm[r[0]] = (r[1], r[2])
    if len(reqs) != 8:
        out.append(f"go.mod: {len(reqs)} require lines != 8")
    seen = set()
    for s in reqs:
        m = re.match(r"^(\S+)\s+(\S+)\s*//\s*(DEP-\d+)(?:\s*\([^)]*\))?$", s)
        if not m:
            out.append(f"go.mod: require line not in '<mod> <ver> // DEP-xxx' form: {s!r}")
            continue
        mod, ver, dep = m.group(1), m.group(2), m.group(3)
        seen.add(dep)
        if dep not in dm:
            out.append(f"go.mod: {dep} not recorded in dependency_master")
        elif dm[dep] != (mod, ver):
            out.append(f"go.mod: {dep} = {mod} {ver} != dependency_master "
                       f"{dm[dep][0]} {dm[dep][1]}")
    if len(seen) != 8:
        out.append(f"go.mod: {len(seen)} distinct DEP ids != 8")
    return out


# --------------------------- carrier verification ---------------------------

def reconstruction_findings(reg_byid=None):
    """The B21 carrier checks (used by --verify and, file-by-file, by
    --check-deliverables). Returns a list of finding strings (empty ==
    clean). When reg_byid is given, the delivered r_state == the live
    function_progress column three-way check runs against the REGISTRY CSV
    state; --check-deliverables passes None and checks only the delivered
    plane."""
    out = []
    mods = load_module_mappings()
    go_texts = [(m[2], open(f"{ROOT}/reconstruction/" + m[2], encoding="utf-8")
                 .read()) for m in MODULES]
    # gofmt + go.mod cross-check
    try:
        gofmt_clean("findings")
    except SystemExit as e:
        out.append(str(e))
    out.extend(gomod_findings())
    # TODO_RECONSTRUCTION five-element format
    out.extend(todo_findings(go_texts))
    # per-module: package decl, fid annotation coverage, marker bundle
    fids_by_mod = {}
    for mid, mrel, grel, pkg, pbatch, nmap, nrec in MODULES:
        j = mods[mid]
        text = dict(go_texts)[grel]
        pkg_line = None
        for line in text.splitlines():
            if line.startswith("package "):
                pkg_line = line.split()[1]
                break
        if pkg_line != pkg:
            out.append(f"{grel}: package {pkg_line!r} != {pkg!r}")
        fids = mapping_fids(j)
        fids_by_mod[mid] = fids
        for m in j["mappings"]:
            fid, sym = m["function_id"], m["symbol"]
            if fid not in text:
                out.append(f"{grel}: {fid} not annotated in the file")
                continue
            rs = symbol_missing(sym, fid, text)
            if rs:
                out.append(f"{grel}: {fid} symbol {sym!r} unresolved: {rs}")
            want_file = "reconstruction/" + m["file"]
            if want_file != "reconstruction/" + grel:
                out.append(f"{mrel}: {fid} file {m['file']!r} != {grel!r}")
            if not isinstance(m.get("evidence"), list) or not m["evidence"]:
                out.append(f"{mrel}: {fid} evidence empty")
            if m.get("r_state") not in RSTATE_MAP:
                out.append(f"{mrel}: {fid} r_state {m.get('r_state')!r} outside "
                           f"the delivered vocabulary {sorted(RSTATE_MAP)}")
        if pbatch not in text:
            out.append(f"{grel}: batch marker {pbatch} missing")
        if "analysis/function_reports/" not in text:
            out.append(f"{grel}: evidence marker missing")
        if "R-state" not in text and "R06" not in text:
            out.append(f"{grel}: R-state marker missing")
        # every "Reconstruction of FUNC-" header line must carry the full shape
        for line in text.splitlines():
            if "Reconstruction of FUNC-" in line:
                if not ("(P06-B" in line and "evidence:" in line
                        and "R-state:" in line):
                    out.append(f"{grel}: incomplete Reconstruction header: "
                               f"{line.strip()[:90]}")
    # three-way consistency vs the live function_progress rows
    if reg_byid is not None:
        fp = read_csv(f"{ROOT}/{FP}")
        assert_cols(fp, 15, "function_progress(verify)")
        fprow = {r[0]: r for r in fp[1:]}
        for mid, mrel, grel, pkg, pbatch, nmap, nrec in MODULES:
            for m in mods[mid]["mappings"]:
                fid, rs = m["function_id"], m["r_state"]
                fr = fprow.get(fid)
                if fr is None:
                    out.append(f"{mrel}: {fid} absent from function_progress")
                    continue
                want = RSTATE_MAP[rs]
                if want == "R00_NOT_STARTED":
                    ph = m.get("placeholder") or {}
                    if ph.get("kind") != "GENERATED_NOT_RECONSTRUCTED":
                        out.append(f"{mrel}: {fid} R00 mapping without the "
                                   "GENERATED_NOT_RECONSTRUCTED placeholder block")
                    if fr[2] != "R01_SOURCE_IDENTIFIED":
                        out.append(f"{mrel}: {fid} progress {fr[2]!r} != "
                                   "R01_SOURCE_IDENTIFIED (the registered "
                                   "GENERATED exemption)")
                    if GEN_FP_NOTE.strip("；") not in fr[14]:
                        out.append(f"{mrel}: {fid} progress note lacks the "
                                   "reconstruction N/A marker")
                elif fr[2] != want:
                    out.append(f"{mrel}: {fid} r_state {rs!r} (={want}) != "
                               f"progress column {fr[2]!r}")
                if fr[1] != "F06_SEMANTIC_ANALYZED":
                    out.append(f"{mrel}: {fid} analysis_status {fr[1]!r} drifted "
                               "(AGENTS sec.7 dual-track)")
        n06 = sum(1 for mid in fids_by_mod for m in mods[mid]["mappings"]
                  if RSTATE_MAP[m["r_state"]] == "R06_IMPLEMENTED")
        if n06 != 36:
            out.append(f"R06_IMPLEMENTED mapping count {n06} != 36")
    return out


# ------------------------------ record builders -----------------------------

B21_FP_NOTE = {
    "MOD-001": ("；P07-B21/S-20261201-008：R06_IMPLEMENTED 落位 reconstruction/"
                "app/configs/configs.go（4/4；跨包消费经受控访问器 configs.GetConfig()"
                "——TODO_RECONSTRUCTION 五要素在位；映射 ART-P07-0008；编译 R07 留 P09）"),
    "MOD-003": ("；P07-B21/S-20261201-008：R06_IMPLEMENTED 落位 reconstruction/app/"
                "internal/pkg/cache/redis.go（27/27；映射 ART-P07-0009；编译 R07 留 P09）"),
    "MOD-004": ("；P07-B21/S-20261201-008：R06_IMPLEMENTED 落位 reconstruction/app/"
                "internal/pkg/config/config.go（1/1 GetCnf；ConfigExtCnfFile 类型身份归 "
                "app/configs（DWARF 类型名），跨包消费经受控访问器 configs.GetConfig()"
                "（B21 统一惯例）；映射 ART-P07-0010；编译 R07 留 P09）"),
    "MOD-009": ("；P07-B21/S-20261201-008：R06_IMPLEMENTED 落位 reconstruction/app/"
                "internal/pkg/util/common.go（1/1 ContextIsNil；映射 ART-P07-0011；"
                "编译 R07 留 P09）"),
    "MOD-012": ("；P07-B21/S-20261201-008：R06_IMPLEMENTED 落位 reconstruction/app/"
                "internal/web/code/code.go（2/2 init+map.init.0；编译器拆分形态按交付"
                "注释如实落位；映射 ART-P07-0012；编译 R07 留 P09）"),
    "MOD-032": ("；P07-B21/S-20261201-008：R06_IMPLEMENTED 落位 reconstruction/app/"
                "internal/web/service/audio_service/entity/param.go（1/1 业务函数；"
                "1 个 GENERATED type:.eq 不重建沿 MOD-022 先例；映射 ART-P07-0013；"
                "编译 R07 留 P09）"),
}
assert set(B21_FP_NOTE) == set(MOD_OF)

B21_MT_NOTE = {
    "MOD-001": ("；P07-B21/S-20261201-008：重建 4/4 落位 reconstruction/app/configs/"
                "configs.go（SOURCE_CODE ART-P07-0002+SOURCE_MAPPING ART-P07-0008；"
                "占位 0；受控访问器 configs.GetConfig()=TODO_RECONSTRUCTION 五要素标注"
                "的受控重建命名，非占位函数；P06 分析 COMPLETED→P07 重建复审转 "
                "IN_PROGRESS；编译 R07 留 P09）"),
    "MOD-003": ("；P07-B21/S-20261201-008：重建 27/27 落位 reconstruction/app/internal/"
                "pkg/cache/redis.go（SOURCE_CODE ART-P07-0003+SOURCE_MAPPING "
                "ART-P07-0009；占位 0；status 保持 IN_PROGRESS 待 P07 复审；编译 R07 "
                "留 P09）"),
    "MOD-004": ("；P07-B21/S-20261201-008：重建 1/1 落位 reconstruction/app/internal/"
                "pkg/config/config.go（SOURCE_CODE ART-P07-0004+SOURCE_MAPPING "
                "ART-P07-0010；占位 0；status 保持 IN_PROGRESS 待 P07 复审；编译 R07 "
                "留 P09）"),
    "MOD-009": ("；P07-B21/S-20261201-008：重建 1/1 落位 reconstruction/app/internal/"
                "pkg/util/common.go（SOURCE_CODE ART-P07-0005+SOURCE_MAPPING "
                "ART-P07-0011；占位 0；status 保持 IN_PROGRESS 待 P07 复审；编译 R07 "
                "留 P09）"),
    "MOD-012": ("；P07-B21/S-20261201-008：重建 2/2 落位 reconstruction/app/internal/"
                "web/code/code.go（SOURCE_CODE ART-P07-0006+SOURCE_MAPPING "
                "ART-P07-0012；占位 0；status 保持 IN_PROGRESS 待 P07 复审；编译 R07 "
                "留 P09）"),
    "MOD-032": ("；P07-B21/S-20261201-008：重建 1/1 业务函数落位 reconstruction/app/"
                "internal/web/service/audio_service/entity/param.go（SOURCE_CODE "
                "ART-P07-0007+SOURCE_MAPPING ART-P07-0013；1 个 GENERATED type:.eq "
                "不重建沿 MOD-022 先例（映射 summary generated_not_reconstructed=1）；"
                "占位 0；status 保持 IN_PROGRESS 待 P07 复审；编译 R07 留 P09）"),
}
assert set(B21_MT_NOTE) == set(MOD_OF)


def build_fp_updates(fp_rows, T):
    """function_progress 37-row advance (pure function; --self-test exercises
    it on synthetic rows). 36 business rows: R01_SOURCE_IDENTIFIED ->
    R06_IMPLEMENTED; the GENERATED row keeps R01_SOURCE_IDENTIFIED + the N/A
    note. analysis_status untouched; last_session/last_updated set; the two
    new ART ids appended to artifact_ids; the B21 note APPENDED (P06 notes
    history preserved)."""
    out = [r[:] for r in fp_rows]
    idx = {r[0]: i for i, r in enumerate(out)}
    mods = load_module_mappings()
    seen = set()
    for mid, mrel, grel, pkg, pbatch, nmap, nrec in MODULES:
        for m in mods[mid]["mappings"]:
            fid = m["function_id"]
            if fid in seen:
                sys.exit(f"FATAL: fid {fid} mapped twice")
            seen.add(fid)
            i = idx.get(fid)
            if i is None:
                sys.exit(f"FATAL: function_progress: {fid} row missing")
            r = out[i]
            if r[1] != "F06_SEMANTIC_ANALYZED" or r[2] != "R01_SOURCE_IDENTIFIED":
                sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} not at the "
                         f"F06/R01 pre-state ({r[1]!r}/{r[2]!r} - registration "
                         "target spent)")
            want = RSTATE_MAP[m["r_state"]]
            if want == "R00_NOT_STARTED":
                ph = m.get("placeholder") or {}
                if ph.get("kind") != "GENERATED_NOT_RECONSTRUCTED" \
                        or fid != GEN_FID:
                    sys.exit(f"FATAL: {fid} R00 mapping without the registered "
                             "GENERATED exemption shape")
                r[14] = r[14] + GEN_FP_NOTE
            else:
                r[2] = "R06_IMPLEMENTED"
                r[14] = r[14] + B21_FP_NOTE[mid]
            r[10] = SESSION
            r[11] = T
            arts = f"{SC_ART[mid]};{SM_ART[mid]}"
            r[13] = (r[13] + ";" + arts) if r[13] else arts
    if seen != {m["function_id"] for j in mods.values()
                for m in j["mappings"]} or len(seen) != 37:
        sys.exit("FATAL: mapping fid union drift")
    return out


def build_mt_updates(mt_rows):
    """module_tasks six-row update (pure function; --self-test exercises it on
    synthetic rows). reconstructed_function_count := the business recon
    figure (GENERATED not counted); status IN_PROGRESS (MOD-001's P06
    COMPLETED reopens for the P07 review per the dispatcher ruling);
    analyzed/related/paths untouched; notes APPENDED."""
    out = [r[:] for r in mt_rows]
    idx = {r[0]: i for i, r in enumerate(out)}
    for mid, mrel, grel, pkg, pbatch, nmap, nrec in MODULES:
        i = idx.get(mid)
        if i is None:
            sys.exit(f"FATAL: module_tasks: {mid} row missing")
        r = out[i]
        if r[6] != "0":
            sys.exit(f"PRE-WRITE REFUSAL: module_tasks {mid} reconstructed "
                     f"count {r[6]!r} != 0 (registration target spent)")
        want_status = "COMPLETED" if mid == "MOD-001" else "IN_PROGRESS"
        if r[9] != want_status:
            sys.exit(f"PRE-WRITE REFUSAL: module_tasks {mid} status {r[9]!r} "
                     f"!= {want_status} (pre-state)")
        if r[5] != str(nrec):
            sys.exit(f"PRE-WRITE REFUSAL: module_tasks {mid} analyzed "
                     f"{r[5]!r} != {nrec} (registered figure)")
        if r[4] != str(nrec):
            sys.exit(f"PRE-WRITE REFUSAL: module_tasks {mid} related "
                     f"{r[4]!r} != {nrec} (registered figure)")
        r[6] = str(nrec)
        r[9] = "IN_PROGRESS"
        r[13] = r[13] + B21_MT_NOTE[mid]
    return out


SC_DESC = {
    "MOD-001": ("P07-B21 重建源码 MOD-001 app/configs：configs.go（4 函数 "
                "R06_IMPLEMENTED：Init/checkConfigValidation/Init.func1/init；"
                "Config 608B 与 ConfigExtCnfFile 512B/44 字段等类型恢复自 DWARF+运行时"
                "元数据（StructField 标签逐项复核）；受控访问器 configs.GetConfig()="
                "TODO_RECONSTRUCTION 五要素标注的受控重建命名（非占位函数，占位 0）；"
                "函数头注释含原 fid+批号+证据+R-state；gofmt 全净；编译 R07 留 P09）"),
    "MOD-003": ("P07-B21 重建源码 MOD-003 app/internal/pkg/cache：redis.go（27 函数 "
                "R06_IMPLEMENTED：New+redisConnect+cacheRepo 22 方法+4 延迟追踪闭包；"
                "逐函数语义以各函数交付映射与 P06-B18 报告为准，本行不设跨函数语义概括"
                "（B15-R1 措辞纪律）；函数头注释含原 fid+批号+证据+R-state；gofmt 全净；"
                "编译 R07 留 P09）"),
    "MOD-004": ("P07-B21 重建源码 MOD-004 app/internal/pkg/config：config.go（1 函数 "
                "R06_IMPLEMENTED：GetCnf；ConfigExtCnfFile 512B/44 字段类型身份归 "
                "app/configs（DWARF 类型名），configs.config 经受控访问器 "
                "configs.GetConfig() 引用（B21 统一惯例）；函数头注释含原 fid+批号+证据+"
                "R-state；gofmt 全净；编译 R07 留 P09）"),
    "MOD-009": ("P07-B21 重建源码 MOD-009 app/internal/pkg/util：common.go（1 函数 "
                "R06_IMPLEMENTED：ContextIsNil；函数头注释含原 fid+批号+证据+R-state；"
                "gofmt 全净；编译 R07 留 P09）"),
    "MOD-012": ("P07-B21 重建源码 MOD-012 app/internal/web/code：code.go（2 函数 "
                "R06_IMPLEMENTED：init 桩+map.init.0——源码级为包级 map 复合字面量，"
                "编译器拆分形态按交付注释如实落位；304 键全量 ELF 直读；函数头注释含原 "
                "fid+批号+证据+R-state；gofmt 全净；编译 R07 留 P09）"),
    "MOD-032": ("P07-B21 重建源码 MOD-032 app/internal/web/service/audio_service/"
                "entity：param.go（1 业务函数 R06_IMPLEMENTED：init=audioTypeMap 包级"
                "初始化；1 个 GENERATED type:.eq.AudioSpeechParam 编译器产物不重建沿 "
                "MOD-022 先例（映射内 GENERATED_NOT_RECONSTRUCTED 块如实登记）；函数头"
                "注释含原 fid+批号+证据+R-state；gofmt 全净；编译 R07 留 P09）"),
}
SM_DESC_EXTRA = {
    "MOD-003": ("；r_state 记法 R06 短形==R06_IMPLEMENTED（三方核验归一）；交付含 "
                "staging_note/go_mod_gap 字段原样（staging 期标记，其指出的 DEP-082 "
                "缺口已在工程 go.mod 补入）"),
    "MOD-032": ("；含 1 条 GENERATED 映射（r_state R00_NOT_STARTED+"
                "GENERATED_NOT_RECONSTRUCTED 占位块：不入业务源码恢复分母，编译器由 "
                "AudioSpeechParam 自动生成等价等式函数）"),
}


def build_art_rows(T):
    """The 14 registry rows. sha/size are computed from the on-disk files at
    call time (post-write for the script itself, so the self row is
    reg==disk)."""
    mods = load_module_mappings()
    rows = []
    gmod = f"{ROOT}/{GO_MOD_REL}"
    rows.append((ART_PLAN[0][0], "", GO_MOD_REL, "RECONSTRUCTION_CONFIG",
                 GO_MOD_REL[len("reconstruction/"):], ""))
    for i, m in enumerate(MODULES):
        mid, mrel, grel, pkg, pbatch, nmap, nrec = m
        fids = ";".join(mapping_fids(mods[mid]))
        p = f"{ROOT}/reconstruction/{grel}"
        rows.append((SC_ART[mid], fids, "reconstruction/" + grel,
                     "SOURCE_CODE", grel, mid))
    for i, m in enumerate(MODULES):
        mid, mrel, grel, pkg, pbatch, nmap, nrec = m
        fids = ";".join(mapping_fids(mods[mid]))
        p = f"{ROOT}/reconstruction/{mrel}"
        rows.append((SM_ART[mid], fids, "reconstruction/" + mrel,
                     "SOURCE_MAPPING", mrel, mid))
    out = []
    for aid, fids, rel, typ, fname, mid in rows:
        if typ == "RECONSTRUCTION_CONFIG":
            desc = ("P07-B21 重建工程配置 reconstruction/go.mod（独立 Go 工程："
                    "module app、go 1.21.5（P01 BuildInfo）；8 requires 版本全录 "
                    "dependency_master（DEP-008/013/022/023/039/053/068/082，含 B21 "
                    "staging 期 go_mod_gap 标记后补入的 DEP-082 go-lego v1.12.38——"
                    "MOD-003 映射 JSON 的 go_mod_gap 字段系交付原样历史标记）；go.sum "
                    "留 P09 编译期生成；本批不跑 go build/go mod download（R07 属 P09）")
        elif typ == "SOURCE_CODE":
            desc = SC_DESC[mid] + f"（SOURCE_MAPPING 关联行 {SM_ART[mid]}）"
        else:
            desc = (f"P07-B21 重建映射 {mid}：{fname}（{len(mapping_fids(mods[mid]))} "
                    f"mappings fid→file/symbol/r_state/evidence"
                    + ("；deviations_from_task_brief 如实登记" if mods[mid].get("deviations_from_task_brief") else "")
                    + "；summary implemented/total 与映射数一致、placeholder 0"
                    + SM_DESC_EXTRA.get(mid, "")
                    + f"；SOURCE_CODE 关联行 {SC_ART[mid]}）")
        out.append([aid, TASK, BATCH, fids, mid, typ, rel,
                    {"RECONSTRUCTION_CONFIG": "GO_MOD", "SOURCE_CODE": "GO",
                     "SOURCE_MAPPING": "JSON"}[typ],
                    str(os.path.getsize(f"{ROOT}/{rel}")), sha256(f"{ROOT}/{rel}"),
                    "1", T, SESSION, desc, "VERIFIED",
                    "" if typ == "RECONSTRUCTION_CONFIG" else
                    (SM_ART[mid] if typ == "SOURCE_CODE" else SC_ART[mid])])
    scan_cred_fields(out[-1], "art-row-smoke")
    return out


def build_script_row(T):
    desc = ("P07-B21 首个 P07 重建批次登记脚本（基础层先行沿 S-20261201-007 用户授权"
            "三项裁决：B21 范围=MOD-001/003/004/009/012/032 共 37 行=36 业务+1 "
            "GENERATED；深度=R02..R06 每函数源码实现；占位纪律=证据驱动受控占位）。"
            "ID 系列裁决（任务指定核验）：automation/validators/p06_validate_registry.py "
            "将 artifact_id 作不透明字符串（仅作身份键，无前缀/序号解析），故启用新 "
            "P07 系列 ART-P07-0001..0014，不沿 ART-P06-3818 续号；登记区间实查：ART 尾 "
            "3818→本批 0001..0014（ART-P07-* 全系列登记前空闲断言）。登记面：go.mod 1 行"
            "（RECONSTRUCTION_CONFIG）+6 SOURCE_CODE+6 SOURCE_MAPPING（逐文件 sha/size "
            "钉扎）+本行自注册=14 行；function_progress 37 行推进（36 业务 R01→"
            "R06_IMPLEMENTED，analysis_status 列不动=§7 双轨铁律；FUNC-0xd1cd40 "
            "GENERATED 保持 R01+notes 追加 reconstruction N/A（compiler artifact, "
            "MOD-022 先例））；module_tasks 6 行 notes 追加重建段+reconstructed_function_"
            "count 填数（27/4/1/1/2/1，GEN 不计）+status IN_PROGRESS 待 P07 复审"
            "（MOD-001 P06 COMPLETED→重建复审重开）；ART-P02-002 v26 随动；036 快照 "
            "v61→v62（3910 行 0 drift，snapshot_gate 全字段校验）；VAL-P06-002 "
            "executed_at 跟随 v62；session_history S-20261201-008 行；checkpoint/manifest "
            "B21 段。载体验证（--verify 可复跑）：三方一致（逐 fid：mapping.file 存在+"
            "symbol 按形态解析+映射 r_state（R06 短形归一）==function_progress 列；"
            "GENERATED 行按注册豁免 R00+GENERATED_NOT_RECONSTRUCTED↔R01 保持）；"
            "TODO_RECONSTRUCTION 五要素格式（全树恰 1 处括注块=configs.GetConfig 受控"
            "访问器，占位 0）；函数头四要素 36/36（批号+证据+R-state 文件级+Reconstruction "
            "行全形状）；gofmt -l 零输出；go.mod↔dependency_master 8/8 交叉；§12 "
            "CRED_RE+形体扫描 14 文件（脚本+13 交付件）零命中；裸验证器 0 drift。"
            "明确不做：go build/go mod download（R07 属 P09）、git commit、"
            "source_mapping.csv 表、batch_tasks/project_tasks 行、evidence_registry 行、"
            "census、交付件写入（issue_tracker 103 行/batch_tasks 20 行/project_tasks "
            "106 行/evidence_registry 788 行零触碰断言）。事务载体：一次性守卫+写入前"
            "全量预检+最终门禁在包络内+包络外零验证器+BaseException 字节回滚+"
            "IT/BT/PT/EVREG/交付件零触碰断言；自带 --self-test/--test-refusal 四场景/"
            "--test-rollback（清跑后树内全量 --verify PASS=本批即终态，B15-R1 教训全"
            "强度行使）/--test-no-post-envelope-exit")
    return [SELF_ART, TASK, BATCH, "", "", "REGISTRATION_SCRIPT", SCRIPT_REL,
            "PYTHON", str(os.path.getsize(os.path.abspath(__file__))),
            sha256(os.path.abspath(__file__)), "1", T, SESSION, desc, "VERIFIED",
            "ART-P06-035;ART-P06-046"]


def _assert_script_matches_registry(reg):
    live = {r[0]: r for r in reg[1:]}.get(SELF_ART)
    if live is None:
        return  # production pre-run / drill base: not yet registered
    blob = open(os.path.abspath(__file__), "rb").read()
    if live[9] != hashlib.sha256(blob).hexdigest() or live[8] != str(len(blob)):
        sys.exit(f"FATAL: executed script bytes differ from registered row {SELF_ART} "
                 "(reg==disk assertion)")


# ------------------------------ deliverables precheck -----------------------

def check_deliverables():
    """Read-only deliverables precheck (--check-deliverables; production runs
    the same pre-envelope and refuses on ANY finding). All 13 reconstruction
    files must exist (this batch registers only complete deliveries); the
    delivered-plane half of reconstruction_findings plus the sec.12 scan."""
    missing = [p for p in DELIVERABLES if not os.path.exists(f"{ROOT}/{p}")]
    problems = []
    if missing:
        return missing, ["deliverable file(s) missing: " + "; ".join(missing)]
    problems.extend(reconstruction_findings(reg_byid=None))
    try:
        scan_writing_plane("check-deliverables")
    except SystemExit as e:
        problems.append(f"sec.12 scan: {e}")
    return [], problems


def run_check_deliverables():
    missing, problems = check_deliverables()
    if missing:
        print(f"MISSING ({len(missing)} of {len(DELIVERABLES)} reconstruction "
              "files):")
        for p in missing:
            print(f"  [MISSING] {p}")
    else:
        print(f"MISSING: none — all {len(DELIVERABLES)} reconstruction files present")
    if problems:
        print(f"PROBLEMS ({len(problems)}): schema defects in DELIVERED files "
              "(production would refuse):")
        for d in problems:
            print(f"  [PROBLEM] {d}")
        sys.exit(1)
    print("PROBLEMS: none among delivered files")
    print("CHECK-DELIVERABLES PASS: all reconstruction deliverables present "
          "and schema-clean (composition 4/27/1/1/2/2 mappings, 36 business "
          "R06, 1 GENERATED not-reconstructed, placeholder 0; go.mod 8/8 "
          "dependency_master; gofmt clean; sec.12 scan 14-file scope zero "
          "hits)")


# ------------------------------ overlay + drills ----------------------------

def _overlay_test_tree(td):
    """Drill tree = git archive BASE_COMMIT + version-pinned shared scripts +
    THIS script + the 13 reconstruction deliverables copied pristine from disk
    (untracked in git; this script never writes them, so no backfill reversal
    is needed)."""
    subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                   stdout=open(os.path.join(td, "base.tar"), "wb"))
    subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
    os.remove(os.path.join(td, "base.tar"))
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
    row = live.get(SELF_ART)
    if row is not None and (hashlib.sha256(blob).hexdigest() != row[9]
                            or str(len(blob)) != row[8]):
        sys.exit(f"ROLLBACK-TEST FAIL: script overlay does not match its registry "
                 f"row {SELF_ART} (sha256/size) — the executed bytes and the "
                 f"registered bytes must be identical")
    dst = os.path.join(td, SCRIPT_REL)
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    open(dst, "wb").write(blob)
    for rel in DELIVERABLES:
        src = os.path.join(ROOT, rel)
        if not os.path.exists(src):
            sys.exit(f"ROLLBACK-TEST FAIL: deliverable missing on disk: {rel}")
        dst = os.path.join(td, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        open(dst, "wb").write(open(src, "rb").read())


def _write_csv(path, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)


def _snapshot_bytes(td):
    return open(os.path.join(td, SNAP), "rb").read()


def _assert_untouched(td, pre):
    for x in TOUCHED + ZERO_TOUCH + DELIVERABLES:
        now = open(os.path.join(td, x), "rb").read()
        assert now == pre[x], f"TOUCHED/ZERO-TOUCH file modified: {x}"


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p07b21refusal-")
    try:
        # scenario a: the self-registration ART row already present
        _overlay_test_tree(td)
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
        blob = open(os.path.abspath(__file__), "rb").read()
        rows.append([SELF_ART, TASK, BATCH, "", "", "REGISTRATION_SCRIPT",
                     SCRIPT_REL, "PYTHON", str(len(blob)),
                     hashlib.sha256(blob).hexdigest(), "1", T, SESSION,
                     "seed", "VERIFIED", ""])
        _write_csv(regp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read()
               for x in TOUCHED + ZERO_TOUCH + DELIVERABLES}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-a FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr, \
            f"REFUSAL-a FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario b: one function_progress target already advanced
        _overlay_test_tree(td)
        fpp = os.path.join(td, FP)
        rows = read_csv(fpp)
        for r_ in rows[1:]:
            if r_ and r_[0] == "FUNC-0x8c0640":
                r_[2] = "R06_IMPLEMENTED"  # simulate a completed advance
        _write_csv(fpp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read()
               for x in TOUCHED + ZERO_TOUCH + DELIVERABLES}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-b FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "function_progress drift" in r.stderr \
            and "FUNC-0x8c0640" in r.stderr and "wrong-state" in r.stderr, \
            f"REFUSAL-b FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario c: the session_history row already present
        _overlay_test_tree(td)
        shp = os.path.join(td, SH)
        rows = read_csv(shp)
        rows.append([SESSION] + ["seed"] * 13)
        _write_csv(shp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read()
               for x in TOUCHED + ZERO_TOUCH + DELIVERABLES}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-c FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr and SESSION in r.stderr, \
            f"REFUSAL-c FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario d: the VAL-P06-002 v62 follow marker already appended
        _overlay_test_tree(td)
        vrp = os.path.join(td, VR)
        rows = read_csv(vrp)
        for r_ in rows[1:]:
            if r_ and r_[0] == VAL002:
                r_[15] = r_[15] + VAL002_FOLLOW
        _write_csv(vrp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read()
               for x in TOUCHED + ZERO_TOUCH + DELIVERABLES}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-d FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr, \
            f"REFUSAL-d FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        print("REFUSAL-TEST PASS: pre-registered ART-P07-0014 row -> ONE-SHOT "
              "GUARD refusal; pre-advanced function_progress target "
              "(FUNC-0x8c0640) -> refusal naming the fid at the precondition "
              "plane (the F06/R01 pre-state check fires before the pre-write "
              "layer; the registration target is spent); pre-seeded "
              f"{SESSION} session row -> ONE-SHOT GUARD refusal naming the id; "
              "pre-appended VAL-P06-002 v62 follow marker -> ONE-SHOT GUARD "
              "refusal; all four runs left every TOUCHED/ZERO-TOUCH/deliverable "
              "file byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def _norm_tree_bytes(blob, tree):
    return blob.replace(tree.encode(), b"<TREE>")


def _registry_diff_ok(test_blob, prod_blob, tree=None):
    """Registry comparison between two trees: identical except the ART-P06-036
    row's size/sha columns (the snapshot JSON pins the tree root path via
    root_used, so its bytes — and therefore the 036 row's size/sha — differ
    legitimately between trees)."""
    if tree is not None:
        test_blob = test_blob.replace(tree.encode(), ROOT.encode())
    ra = list(csv.reader(test_blob.decode().splitlines()))
    rb = list(csv.reader(prod_blob.decode().splitlines()))
    assert len(ra) == len(rb), f"ROLLBACK-TEST FAIL: registry row count"
    for i, (xa, xb) in enumerate(zip(ra, rb)):
        if xa == xb:
            continue
        assert xa[0] == SNAP_ROW and xb[0] == SNAP_ROW, \
            f"ROLLBACK-TEST FAIL: registry row {i} differs (id={xa[0]})"
        assert len(xa) == len(xb) == 16
        for j in range(16):
            if j in (8, 9):
                continue
            assert xa[j] == xb[j], \
                f"ROLLBACK-TEST FAIL: registry {SNAP_ROW} row col{j}: " \
                f"{xa[j]!r} vs {xb[j]!r}"


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p07b21rollback-a-")
    td_b = None
    try:
        live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
        row = live.get(SELF_ART)
        prod_ran = (row is not None
                    and hashlib.sha256(open(os.path.abspath(__file__), "rb").read())
                    .hexdigest() == row[9])
        if not prod_ran:
            # pre-production: production-tree equality is impossible (the batch
            # is not registered yet) — assert determinism across two independent
            # drill trees instead, and say so in the PASS line
            td_b = tempfile.mkdtemp(prefix="p07b21rollback-b-")
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read()
                for x in TOUCHED + ZERO_TOUCH + DELIVERABLES}
        base_counts = {x: len(base[x].splitlines()) for x in TOUCHED + ZERO_TOUCH}
        # round 1: injected final-gate failure -> byte-level rollback
        r1 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td, "--inject-final-gate"],
                            capture_output=True, text=True, cwd=td)
        assert r1.returncode != 0, "ROLLBACK-TEST FAIL: injected run exited 0"
        _assert_untouched(td, base)
        for x, n in base_counts.items():
            assert len(open(os.path.join(td, x), "rb").read().splitlines()) == n, \
                f"ROLLBACK-TEST FAIL: row count changed: {x}"
        # round 2: clean retry -> success; then the tree's own FULL --verify
        # must PASS (this batch is its own terminal state - the B15-R1 lesson
        # at full strength: no state advance is documented between the
        # registration constants and run_verify's pins)
        r2 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td], capture_output=True, text=True, cwd=td)
        assert r2.returncode == 0, f"ROLLBACK-TEST FAIL: retry failed: {r2.stderr[-600:]}"
        rv = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL),
                             "--root", td, "--verify"],
                            capture_output=True, text=True, cwd=td)
        _vout = rv.stdout + rv.stderr
        assert rv.returncode == 0, \
            ("ROLLBACK-TEST FAIL: in-tree full --verify did NOT pass at the "
             f"clean B21 post-state (本批即终态 discipline): {_vout[-800:]}")
        assert "VERIFY PASS" in _vout, \
            f"ROLLBACK-TEST FAIL: no VERIFY PASS line: {_vout[-400:]}"
        if prod_ran:
            for rel in TOUCHED + ZERO_TOUCH + DELIVERABLES:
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
                    _registry_diff_ok(test, prod, tree=td)
                    continue
                if test != prod:
                    test2 = test.replace(td.encode(), ROOT.encode())
                    assert test2 == prod, \
                        f"ROLLBACK-TEST FAIL: changeset differs from production: {rel}"
        else:
            _overlay_test_tree(td_b)
            r2b = subprocess.run([sys.executable, "-I", os.path.join(td_b, SCRIPT_REL),
                                  T, "--root", td_b], capture_output=True, text=True,
                                 cwd=td_b)
            assert r2b.returncode == 0, \
                f"ROLLBACK-TEST FAIL: determinism tree run failed: {r2b.stderr[-600:]}"
            rvb = subprocess.run([sys.executable, "-I", os.path.join(td_b, SCRIPT_REL),
                                  "--root", td_b, "--verify"],
                                 capture_output=True, text=True, cwd=td_b)
            _vbout = rvb.stdout + rvb.stderr
            assert rvb.returncode == 0 and "VERIFY PASS" in _vbout, \
                "ROLLBACK-TEST FAIL: determinism-tree in-tree --verify did not pass"
            for rel in TOUCHED + ZERO_TOUCH + DELIVERABLES:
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
                    _registry_diff_ok(_norm_tree_bytes(ta, td),
                                      _norm_tree_bytes(tb, td_b))
                    continue
                assert _norm_tree_bytes(ta, td) == _norm_tree_bytes(tb, td_b), \
                    f"ROLLBACK-TEST FAIL: changeset determinism diff: {rel}"
        # round 3: one-shot guard rerun refusal
        r3 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td], capture_output=True, text=True, cwd=td)
        assert r3.returncode != 0, "RERUN-TEST FAIL: rerun exited 0"
        assert "ONE-SHOT GUARD" in r3.stderr, \
            f"RERUN-TEST FAIL: guard message missing ({r3.stderr[-400:]})"
        if prod_ran:
            print("ROLLBACK-TEST PASS: injected final-gate failure rolled back every "
                  "TOUCHED/ZERO-TOUCH/deliverable file byte-identically and preserved "
                  "row counts; clean retry succeeded and the tree's own FULL --verify "
                  "PASSED (this batch is its own terminal state - 本批即终态, the "
                  "B15-R1 lesson at full strength); changeset byte-equal to the "
                  "production tree (root_used/path normalization only); third run "
                  "refused by the one-shot guard")
        else:
            print("ROLLBACK-TEST PASS (PRE-PRODUCTION MODE): injected final-gate failure "
                  "rolled back every TOUCHED/ZERO-TOUCH/deliverable file byte-identically "
                  "and preserved row counts; clean runs succeeded in two independent drill "
                  "trees with byte-identical changesets and the in-tree FULL --verify "
                  "PASSED in BOTH trees (this batch is its own terminal state - 本批即终态; "
                  "determinism proxy — production-tree equality deferred until the B21 "
                  "registration; both trees built from one disk snapshot; root/path "
                  "normalization only); third run refused by the one-shot guard")
    finally:
        shutil.rmtree(td, ignore_errors=True)
        if td_b is not None:
            shutil.rmtree(td_b, ignore_errors=True)


# --------------------------------- self-test --------------------------------

def run_self_test():
    global ROOT
    _bad14 = ["x"] * 13  # 14 columns (artifact_registry rows need 16)
    try:
        assert_cols([["h"] * 16, _bad14], 16, "selftest-negative-14col-art")
        sys.exit("SELF-TEST FAIL: 14-column artifact_registry row accepted")
    except SystemExit as e:
        if "col mismatch" not in str(e):
            raise
    _bad13 = ["x"] * 12  # 13 columns (function_progress rows need 15)
    try:
        assert_cols([["h"] * 15, _bad13], 15, "selftest-negative-13col-fp")
        sys.exit("SELF-TEST FAIL: 13-column function_progress row accepted")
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
    # module composition arithmetic
    assert sum(m[6] for m in MODULES) == 36 and sum(m[5] for m in MODULES) == 37
    assert RECON_COUNT == {"MOD-001": 4, "MOD-003": 27, "MOD-004": 1,
                           "MOD-009": 1, "MOD-012": 2, "MOD-032": 1}
    # r_state normalization: the delivered vocabulary maps as registered; an
    # out-of-vocabulary state is refused downstream (vocabulary guard in
    # reconstruction_findings)
    assert RSTATE_MAP["R06"] == "R06_IMPLEMENTED"
    assert RSTATE_MAP["R06_IMPLEMENTED"] == "R06_IMPLEMENTED"
    assert RSTATE_MAP["R00_NOT_STARTED"] == "R00_NOT_STARTED"
    # symbol resolver per shape (unit level)
    _text_method = "func (c *cacheRepo) Set(key string) error {\n}\n"
    assert symbol_missing("cache.(*cacheRepo).Set", "FUNC-0x1", _text_method) is None
    assert symbol_missing("cache.(*cacheRepo).Get", "FUNC-0x1", _text_method) \
        == "method decl func (*cacheRepo) Get( not found"
    _text_closure = "func Del(key string) bool {\n\tdefer func() {\n\t}()\n}\n"
    assert symbol_missing("cache.(*cacheRepo).Del.func1", "FUNC-0x2", _text_closure) is None
    assert symbol_missing("cache.(*cacheRepo).Set.func1", "FUNC-0x2", _text_closure) \
        == "closure base decl for Set not found"
    _text_plain = "func Init() {\n}\nfunc checkConfigValidation() error {\n}\n"
    assert symbol_missing("app/configs.Init", "FUNC-0x3", _text_plain) is None
    assert symbol_missing("app/configs.init", "FUNC-0x4", _text_plain) \
        == "fid not annotated in file"
    _text_init = "func init() {\n}\n"
    assert symbol_missing("app/internal/web/service/audio_service/entity.init",
                          "FUNC-0x5", _text_init) is None
    _text_compiled = "// map.init.0 decomposition documented\n// FUNC-0x6 header\n"
    assert symbol_missing("app/internal/web/code.map.init.0", "FUNC-0x6",
                          _text_compiled) is None
    assert symbol_missing("app/internal/web/code.map.init.0", "FUNC-0x6",
                          "// unrelated\n") == "map.init.0 decomposition not annotated"
    assert symbol_missing("type:.eq.X", "FUNC-0x7", "// FUNC-0x7 noted") is None
    assert symbol_missing("type:.eq.X", "FUNC-0x7", "// nothing") \
        == "GENERATED fid not annotated"
    # TODO five-element parser: positive on the LIVE configs.go block, then
    # five element-deletion mutants on an isolated copy
    _live = open(f"{ROOT}/reconstruction/app/configs/configs.go",
                 encoding="utf-8").read()
    assert todo_findings([("configs.go", _live)]) == [], \
        "SELF-TEST FAIL: the live configs.go TODO block fails the five-element check"
    _live_blocks = _todo_blocks(_live)
    assert len(_live_blocks) == 1, "SELF-TEST FAIL: live TODO block count != 1"
    _body = _live_blocks[0]
    for elem in TODO_ELEM:
        assert elem in _body, f"SELF-TEST FAIL: element {elem} not in live block"
        _mut = _live.replace(_body, _body.replace(elem, "XXX="))
        _f = todo_findings([("configs.go", _mut)])
        assert any("missing element(s)" in x and elem.strip("=") in x for x in _f), \
            (elem, _f)
    _f = todo_findings([("a.go", _live), ("b.go", _live)])
    assert any("blocks = 2 != 1" in x for x in _f), _f
    # module_tasks builder on synthetic rows: six rows update correctly
    # (recon count / IN_PROGRESS / appended note; analyzed+related untouched);
    # negatives = missing module row, non-zero recon pre-state, drifted status
    _mt = [["module_id"] + ["h"] * 13]
    for mid, _mrel, _grel, _pkg, _pb, _nm, _nr in MODULES:
        _st = "COMPLETED" if mid == "MOD-001" else "IN_PROGRESS"
        _mt.append([mid, "n", "n", "n", str(_nr), str(_nr), "0", "0", "p",
                    _st, "", "", "", "P06 分析行"])
    _new = build_mt_updates(_mt)
    for mid, _mrel, _grel, _pkg, _pb, _nm, _nr in MODULES:
        _row = next(r for r in _new[1:] if r[0] == mid)
        assert _row[6] == str(RECON_COUNT[mid]) and _row[9] == "IN_PROGRESS" \
            and "P07-B21" in _row[13] and _row[13].startswith("P06 分析行"), _row
        assert _row[4] == str(_nr) and _row[5] == str(_nr), _row
    try:
        build_mt_updates([r for r in _mt if r[0] != "MOD-012"])
        sys.exit("SELF-TEST FAIL: missing module row accepted")
    except SystemExit as e:
        if "module_tasks" not in str(e):
            raise
    _mt_bad = [r[:] for r in _mt]
    for r in _mt_bad[1:]:
        if r[0] == "MOD-003":
            r[6] = "9"
    try:
        build_mt_updates(_mt_bad)
        sys.exit("SELF-TEST FAIL: non-zero recon pre-state accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _mt_bad2 = [r[:] for r in _mt]
    for r in _mt_bad2[1:]:
        if r[0] == "MOD-001":
            r[9] = "IN_PROGRESS"
    try:
        build_mt_updates(_mt_bad2)
        sys.exit("SELF-TEST FAIL: drifted MOD-001 pre-state accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # function_progress builder positive + advanced-row negative (synthetic
    # rows carrying the delivered r_state notation incl. the R06 shorthand)
    _mods = load_module_mappings()
    _fp = [["function_id", "analysis_status", "reconstruction_status"] + ["h"] * 12]
    _map = {}
    for mid in MOD_OF:
        for m in _mods[mid]["mappings"]:
            _fp.append([m["function_id"], "F06_SEMANTIC_ANALYZED",
                        "R01_SOURCE_IDENTIFIED"] + ["x"] * 12)
            _map[m["function_id"]] = mid
            _fp[-1][14] = "P06 历史注记"
            _fp[-1][13] = "ART-P06-0000"
    _new_fp = build_fp_updates(_fp, "2026-12-01T00:00:00Z")
    _n06 = 0
    for r in _new_fp[1:]:
        mid = _map[r[0]]
        if r[0] == GEN_FID:
            assert r[2] == "R01_SOURCE_IDENTIFIED" \
                and "reconstruction N/A" in r[14], r
        else:
            assert r[2] == "R06_IMPLEMENTED", r
            _n06 += 1
        assert r[1] == "F06_SEMANTIC_ANALYZED" and r[10] == SESSION \
            and f"{SC_ART[mid]};{SM_ART[mid]}" in r[13] \
            and r[14].startswith("P06 历史注记"), r
    assert _n06 == 36, _n06
    _fp_bad = [r[:] for r in _fp]
    for r in _fp_bad[1:]:
        if r[0] == "FUNC-0x8c0640":
            r[2] = "R06_IMPLEMENTED"
    try:
        build_fp_updates(_fp_bad, "2026-12-01T00:00:00Z")
        sys.exit("SELF-TEST FAIL: advanced function_progress row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # go.mod <-> dependency_master cross-check: positive on the LIVE tree,
    # then a version mutant + a require-count mutant in isolated copies
    assert gomod_findings() == [], \
        f"SELF-TEST FAIL: live go.mod findings {gomod_findings()}"
    _saved_root = ROOT
    _etd = tempfile.mkdtemp(prefix="p07b21gomod-")
    try:
        os.makedirs(os.path.join(_etd, "reconstruction"), exist_ok=True)
        os.makedirs(os.path.join(_etd, "tracking/csv"), exist_ok=True)
        shutil.copyfile(f"{ROOT}/{GO_MOD_REL}", os.path.join(_etd, GO_MOD_REL))
        shutil.copyfile(f"{ROOT}/tracking/csv/dependency_master.csv",
                        os.path.join(_etd, "tracking/csv/dependency_master.csv"))
        ROOT = _etd
        _t = open(os.path.join(_etd, GO_MOD_REL), encoding="utf-8").read()
        open(os.path.join(_etd, GO_MOD_REL), "w", encoding="utf-8").write(
            _t.replace("v1.7.0", "v1.7.1"))
        _f = gomod_findings()
        assert any("DEP-008" in x and "v1.7.1" in x for x in _f), _f
        open(os.path.join(_etd, GO_MOD_REL), "w", encoding="utf-8").write(
            _t.replace("github.com/pkg/errors v0.9.1 // DEP-039\n", ""))
        _f = gomod_findings()
        assert any("7 require lines != 8" in x or "7 distinct DEP ids != 8" in x
                   for x in _f), _f
    finally:
        ROOT = _saved_root
        shutil.rmtree(_etd, ignore_errors=True)
    assert gomod_findings() == []
    # ART row builder: id/shape assertions (sha/size computed from the files
    # on disk; the self row is only built post-write so it is excluded here)
    _arts = build_art_rows("2026-12-01T00:00:00Z")
    assert [r[0] for r in _arts] == [a[0] for a in ART_PLAN] and len(_arts) == 13
    assert sum(1 for r in _arts if r[5] == "SOURCE_CODE") == 6
    assert sum(1 for r in _arts if r[5] == "SOURCE_MAPPING") == 6
    assert _arts[0][5] == "RECONSTRUCTION_CONFIG"
    for r in _arts:
        assert r[8] == str(os.path.getsize(f"{ROOT}/{r[6]}"))
        assert r[9] == sha256(f"{ROOT}/{r[6]}")
    # sec.12 boundary (B19-R1 rectified scanner, inherited): shape mentions
    # and structural values pass, real credential bodies are caught. The
    # synthetic bodies are assembled at runtime so this source never carries
    # a matching literal.
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    _synth_tok = "A1b2C3" + "d4E5f6G7h8" + "J9k0L1m2Np4q6"
    assert not CRED_RE.search("以 \"Bearer sk-…\" 形态硬编码")
    assert CRED_RE.search("Bearer " + _synth_cred)
    assert cred_shape_hits("Go identifier GetAiCloudImageResult here") == []
    assert cred_shape_hits("digest " + "a1" * 32) == []
    assert cred_shape_hits("lowercaseconcatenatedruntimeidentifier") == []
    assert cred_shape_hits("marker <redacted:53B@0x112c303> kept") == []
    _synth_ak = "ak_" + "TESTSECRET" + "0123456789" + "abcdef"
    _synth_he = "Qm8Xk2" + "Nv9Rt4Ww7" + "Yz3Bc6Ff1" + "Jj5Ll0Hd"
    assert cred_shape_hits("token " + _synth_tok + " value") == [_synth_tok]
    assert cred_shape_hits("body " + _synth_ak) == [_synth_ak]
    assert cred_shape_hits("secret " + _synth_he) == [_synth_he]
    assert cred_shape_hits("id dataset-" + "9f8e7d6c5b4a3219") == \
        ["dataset-" + "9f8e7d6c5b4a3219"]
    # production-data checks: zero hits on the real 14-file scope; a synthetic
    # body injected into a real .go file's TEXT (in memory) is caught by the
    # same live implementation
    for rel in DELIVERABLES:
        assert cred_shape_hits(open(f"{ROOT}/{rel}", encoding="utf-8").read()) == [], rel
    assert cred_shape_hits(open(os.path.abspath(__file__), encoding="utf-8").read(),
                           extra_exclude=(BASE_COMMIT,)) == []
    _real = open(f"{ROOT}/reconstruction/app/configs/configs.go",
                 encoding="utf-8").read() + " body " + _synth_ak
    assert cred_shape_hits(_real) == [_synth_ak]
    # live-tree delivered-plane findings must be EMPTY (the production
    # precondition uses the same function)
    assert reconstruction_findings(reg_byid=None) == [], \
        f"SELF-TEST FAIL: live delivered-plane findings " \
        f"{reconstruction_findings(reg_byid=None)}"
    print("SELF-TEST PASS: assert_cols rejects the 14-col ART row and the "
          "13-col function_progress row and accepts well-formed rows; module "
          "arithmetic 36 business + 1 GENERATED over 4/27/1/1/2/2 mappings; "
          "r_state normalization (R06 == R06_IMPLEMENTED; R00_NOT_STARTED "
          "reserved for the GENERATED exemption); symbol resolver per shape "
          "(method/closure/init/compiler-decomposition/type:.eq) positives and "
          "negatives; TODO five-element parser: the LIVE configs.go block "
          "passes and all five element-deletion mutants plus the two-block "
          "mutant are detected; module_tasks builder updates all six synthetic "
          "rows (recon counts, IN_PROGRESS, appended notes, analyzed/related "
          "untouched) and refuses missing-row / non-zero-recon / drifted-"
          "MOD-001-status pre-states; function_progress builder advances 36 "
          "synthetic rows to R06_IMPLEMENTED and keeps the GENERATED row at "
          "R01 with the N/A note (analysis_status untouched, ART ids appended, "
          "P06 notes preserved) and refuses an already-advanced row; go.mod "
          "cross-check: live tree clean, version mutant (DEP-008 v1.7.1) and "
          "require-count mutant (7 != 8) detected in isolated copies; ART row "
          "builder: 13 ids in plan order with reg==disk sha/size; sec.12 "
          "boundary: shape mentions/64-hex/lowercase identifiers pass while "
          "sk-/ak_/high-entropy/dataset- bodies are caught — zero hits across "
          "the real 14-file scope and a synthetic body injected into real "
          "configs.go text is caught; live delivered-plane findings empty")
    return


# ------------------------------- state verification -------------------------

def run_verify():
    """Post-state read-only verification (re-runnable). Every check claimed
    in the module docstring's --verify section is executed by this function."""
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    findings = reconstruction_findings(reg_byid=byid)
    if findings:
        sys.exit("VERIFY FAIL: reconstruction carrier findings:\n"
                 + "\n".join(f"  {x}" for x in findings[:20])
                 + (f"\n  (+{len(findings) - 20} more)" if len(findings) > 20 else ""))
    print(f"§12 SCAN (VERIFY): scope = the script source + {len(DELIVERABLES)} "
          f"reconstruction deliverables = {1 + len(DELIVERABLES)} files")
    scan_writing_plane("VERIFY")
    print(f"§12 SCAN (VERIFY) PASS: 0 credential body / credential-shaped "
          f"literal across the {1 + len(DELIVERABLES)}-file scope")
    # registry plane at the B21 terminal state
    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the B21 terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / {SELF_ART})")
    self_row = byid.get(SELF_ART)
    if self_row[10] != "1" or self_row[12] != SESSION:
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} state")
    _assert_script_matches_registry(ar)
    for aid, rel, _typ, _fmt, _mid in ART_PLAN:
        r = byid.get(aid)
        if r is None or r[6] != rel:
            sys.exit(f"VERIFY FAIL: {aid} row missing or path drifted")
        p = f"{ROOT}/{rel}"
        if r[8] != str(os.path.getsize(p)) or r[9] != sha256(p):
            sys.exit(f"VERIFY FAIL: {aid} does not pin the on-disk {rel} "
                     "(reg==disk)")
    snap_path = f"{ROOT}/{SNAP}"
    r36 = byid.get(SNAP_ROW)
    if r36 is None or r36[10] != SNAP_VER_NEW:
        sys.exit(f"VERIFY FAIL: 036 version {r36 and r36[10]} != {SNAP_VER_NEW} "
                 "(the B21 terminal state)")
    if r36[8] != str(os.path.getsize(snap_path)) or r36[9] != sha256(snap_path):
        sys.exit("VERIFY FAIL: 036 row does not pin the on-disk snapshot")
    snap = json.load(open(snap_path, encoding="utf-8"))
    if snap.get("rows_total") != FINAL_ROWS or snap.get("result") != "PASS" \
            or snap.get("drift") != [] or snap.get("missing") != []:
        sys.exit(f"VERIFY FAIL: snapshot state "
                 f"({snap.get('rows_total')}/{snap.get('result')}/"
                 f"{len(snap.get('drift') or [])} drift)")
    anchor = r36[11]
    if snap.get("executed_at") != anchor:
        sys.exit("VERIFY FAIL: snapshot executed_at != 036 created_at")
    fp_path = f"{ROOT}/{FP}"
    fp_row = byid.get(FP_ROW_ART)
    if fp_row is None or fp_row[10] != FP_VER_NEW:
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} version {fp_row and fp_row[10]} "
                 f"!= {FP_VER_NEW}")
    if fp_row[8] != str(os.path.getsize(fp_path)) or fp_row[9] != sha256(fp_path):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} row does not pin function_progress.csv")
    # coupled VR state
    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results(verify)")
    _p3 = [r for r in vr[1:] if r and r[0] == "VAL-P03-002"]
    if len(_p3) != 1 or _p3[0][10] != "PASS" or _p3[0][14] != VR_KEEP_TS:
        sys.exit(f"VERIFY FAIL: VAL-P03-002 drifted from the single-row "
                 f"{VR_KEEP_TS} PASS state")
    _v2 = [r for r in vr[1:] if r and r[0] == VAL002]
    if len(_v2) != 1 or _v2[0][14] != anchor \
            or VAL002_FOLLOW not in _v2[0][15] \
            or VAL002_PREV_FOLLOW not in _v2[0][15]:
        sys.exit(f"VERIFY FAIL: {VAL002} not at the coupled v{SNAP_VER_NEW} "
                 "follow state")
    # function_progress plane (36 R06 + 1 R01 + dual-track integrity)
    fp = read_csv(fp_path)
    assert_cols(fp, 15, "function_progress(verify)")
    _mods = load_module_mappings()
    _n06 = 0
    for mid in MOD_OF:
        for m in _mods[mid]["mappings"]:
            fr = {r[0]: r for r in fp[1:]}.get(m["function_id"])
            if fr is None:
                sys.exit(f"VERIFY FAIL: {m['function_id']} absent from "
                         "function_progress")
            if fr[1] != "F06_SEMANTIC_ANALYZED":
                sys.exit(f"VERIFY FAIL: {m['function_id']} analysis_status "
                         f"{fr[1]!r} drifted (AGENTS sec.7 dual-track)")
            if fr[10] != SESSION:
                sys.exit(f"VERIFY FAIL: {m['function_id']} last_session_id "
                         f"{fr[10]!r} != {SESSION}")
            if RSTATE_MAP[m["r_state"]] == "R06_IMPLEMENTED":
                _n06 += 1
                if fr[2] != "R06_IMPLEMENTED":
                    sys.exit(f"VERIFY FAIL: {m['function_id']} reconstruction "
                             f"status {fr[2]!r} != R06_IMPLEMENTED")
                if B21_FP_NOTE[mid].strip("；")[:24] not in fr[14]:
                    sys.exit(f"VERIFY FAIL: {m['function_id']} note lacks the "
                             "B21 segment")
            else:
                if fr[2] != "R01_SOURCE_IDENTIFIED" \
                        or "reconstruction N/A" not in fr[14]:
                    sys.exit(f"VERIFY FAIL: {m['function_id']} not at the "
                             "GENERATED R01+NA state")
    if _n06 != 36:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED progress count {_n06} != 36")
    # module_tasks plane
    mt = read_csv(f"{ROOT}/{MT}")
    assert_cols(mt, 14, "module_tasks(verify)")
    mtd = {r[0]: r for r in mt[1:]}
    for mid in MOD_OF:
        r = mtd.get(mid)
        if r is None:
            sys.exit(f"VERIFY FAIL: module_tasks {mid} missing")
        if r[6] != str(RECON_COUNT[mid]) or r[9] != "IN_PROGRESS":
            sys.exit(f"VERIFY FAIL: module_tasks {mid} recon/status "
                     f"{r[6]!r}/{r[9]!r} != {RECON_COUNT[mid]}/IN_PROGRESS")
        if "P07-B21" not in r[13]:
            sys.exit(f"VERIFY FAIL: module_tasks {mid} notes lack the B21 segment")
    # zero-touch planes at their pre-state
    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_PRE or ev[-1][0] != EV_TAIL_PREV:
        sys.exit(f"VERIFY FAIL: evidence_registry drifted "
                 f"(rows={len(ev) - 1}, tail={ev[-1][0]}; expected "
                 f"{EVREG_ROWS_PRE} / {EV_TAIL_PREV})")
    bt = read_csv(f"{ROOT}/{BT}")
    if len(bt) - 1 != BT_ROWS_PRE or any(r and r[0] == BATCH for r in bt[1:]):
        sys.exit("VERIFY FAIL: batch_tasks drifted (P07-B21 row must not exist)")
    pt = read_csv(f"{ROOT}/{PT}")
    if len(pt) - 1 != PT_ROWS_PRE or any(r and r[0] == TASK for r in pt[1:]):
        sys.exit("VERIFY FAIL: project_tasks drifted (P07-B21 row must not exist)")
    it = read_csv(f"{ROOT}/{IT}")
    assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS_PRE or it[-1][0] != "ISSUE-P06-061":
        sys.exit(f"VERIFY FAIL: issue_tracker state "
                 f"(rows={len(it) - 1}, tail={it[-1][0]}; expected "
                 f"{IT_ROWS_PRE} / ISSUE-P06-061)")
    i61 = it[-1]
    if i61[8] != "OPEN" or ISSUE_061_GATE not in i61[11] or i61[14] != i61[15]:
        sys.exit("VERIFY FAIL: ISSUE-P06-061 not at the OPEN/gate/created==updated "
                 "state (the row must stay untouched)")
    for j, v in enumerate(i61):
        if CRED_RE.search(v) or cred_shape_hits(v):
            sys.exit(f"VERIFY FAIL: ISSUE-P06-061 col {j} fails the §12 scan")
    # session plane
    shr = [r for r in read_csv(f"{ROOT}/{SH}")[1:] if r and r[0] == SESSION]
    if len(shr) != 1:
        sys.exit(f"VERIFY FAIL: {SESSION} session_history rows {len(shr)} != 1")
    shr1 = [r for r in read_csv(f"{ROOT}/{SH}")[1:] if r and r[0] == AUTH_SESSION]
    if len(shr1) != 1:
        sys.exit(f"VERIFY FAIL: {AUTH_SESSION} session_history rows {len(shr1)} "
                 "!= 1 (the P07 authorization session)")
    # checkpoint / manifest markers
    ck = json.load(open(f"{ROOT}/{CK}"))
    if ck.get("last_session_id") != SESSION \
            or ck.get("current_phase") != "P07_IN_PROGRESS" \
            or ck.get("current_batch_id") != BATCH:
        sys.exit(f"VERIFY FAIL: checkpoint not at the B21 post state")
    if CK_NEXT_PLAN[:20] not in ck.get("next_session_plan", ""):
        sys.exit("VERIFY FAIL: checkpoint next_session_plan not at the B21 plan")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if f"P07-B21 ({SESSION}" not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest notes lack the English B21 paragraph")
    if mf.get("binary_id") != BINARY_ID or ck.get("binary_id") != BINARY_ID:
        sys.exit("VERIFY FAIL: binary_id drift")
    # bare validator
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: bare validator rc={g.returncode}: {g.stdout[-300:]}")
    print(f"VERIFY PASS: reconstruction carrier verified — 37/37 mappings "
          f"three-way consistent (36 business: mapping.file exists + symbol "
          f"resolved per shape + r_state==progress column with the R06 "
          f"notation normalized; FUNC-0xd1cd40 GENERATED exempt per the "
          f"registered rule: R00+GENERATED_NOT_RECONSTRUCTED <-> R01 kept with "
          f"the N/A note); analysis_status F06_SEMANTIC_ANALYZED on all 37 "
          f"(AGENTS sec.7 dual-track); TODO_RECONSTRUCTION exactly one "
          f"five-element block (the controlled accessor; placeholder 0); "
          f"function-header coverage 36/36 with per-file batch/evidence/"
          f"R-state markers; gofmt -l zero output; go.mod 8/8 "
          f"dependency_master (module app, go 1.21.5); §12 writing-plane scan "
          f"EXECUTED and clean over the {1 + len(DELIVERABLES)}-file scope; "
          f"registry {FINAL_ROWS} rows tail {SELF_ART} (v1, reg==disk) with "
          f"all 12 deliverable rows reg==disk; {SNAP_ROW} v{SNAP_VER_NEW} "
          f"pinning the on-disk snapshot ({FINAL_ROWS} rows PASS 0 drift); "
          f"{FP_ROW_ART} v{FP_VER_NEW} pinning function_progress; VAL-P06-002 "
          f"following v{SNAP_VER_NEW} with the follow markers, VAL-P03-002 "
          f"untouched; function_progress 36 R06_IMPLEMENTED + 1 R01(N/A); "
          f"module_tasks six rows at the B21 recon counts / IN_PROGRESS; "
          f"{SESSION} and {AUTH_SESSION} session rows present; checkpoint/"
          f"manifest at the B21 state; issue_tracker {IT_ROWS_PRE} rows "
          f"tail ISSUE-P06-061 OPEN (gate sentence + created==updated, "
          f"untouched); batch_tasks/project_tasks carry no P07-B21 rows "
          f"(zero-touch); evidence_registry {EVREG_ROWS_PRE} rows tail "
          f"{EV_TAIL_PREV} (zero-touch); bare validator 0 drift against {ROOT}")


# ----------------------------------- main -----------------------------------

def main():
    global ROOT
    args = sys.argv[1:]
    if "--self-test" in args:
        run_self_test()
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
        run_verify()
        return
    if "--check-deliverables" in args:
        run_check_deliverables()
        return

    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit("usage: p07_b21_register.py <ANCHOR_ISO8601Z>")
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

    # ---- ONE-SHOT pre-flight: record classes + markers, BEFORE any write ----
    _hits = []
    if any(r and r[0] in ART_IDS for r in ar0[1:]):
        _present = [r[0] for r in ar0[1:] if r and r[0] in ART_IDS]
        _hits.append("artifact_registry: " + "/".join(_present))
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        _hits.append(f"session_history: {SESSION}")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and VAL002_FOLLOW in _v2m[0][15]:
        _hits.append(f"validation_results: {VAL002} v62 follow marker already present")
    if _ck0.get("last_session_id") == SESSION:
        _hits.append("checkpoint: last_session_id already " + SESSION)
    if f"（{SESSION}" in _ck0.get("notes", "") or f"P07-B21 ({SESSION}" in _mf0.get("notes", ""):
        _hits.append("checkpoint/manifest: P07-B21 paragraph already present")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: this run continues exactly from the post-S-007 state ----
    if _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != BATCH \
            or _ck0.get("last_session_id") != "S-20261201-006" \
            or _ck0.get("last_completed_task_id") != "P06-B20-R3":
        sys.exit(f"PRECONDITION REFUSAL: checkpoint not at the post-authorization "
                 f"state (current_phase={_ck0.get('current_phase')}, "
                 f"current_batch_id={_ck0.get('current_batch_id')}, "
                 f"last_session_id={_ck0.get('last_session_id')}, "
                 f"last_completed_task_id={_ck0.get('last_completed_task_id')})")
    if _ck0.get("status") != "P06_IN_PROGRESS" \
            or _ck0.get("last_checkpoint_time") != "2026-12-01T03:55:26Z":
        sys.exit(f"PRECONDITION REFUSAL: checkpoint status/time drifted "
                 f"(status={_ck0.get('status')}, "
                 f"last_checkpoint_time={_ck0.get('last_checkpoint_time')})")
    if _ck0.get("pending_task_ids") != [] \
            or _ck0.get("blocked_task_ids") != [] \
            or _ck0.get("open_issue_ids") != OPEN_ISSUE_IDS:
        sys.exit(f"PRECONDITION REFUSAL: pending/blocked/open drifted "
                 f"(pending={_ck0.get('pending_task_ids')}, "
                 f"blocked={_ck0.get('blocked_task_ids')}, "
                 f"open={_ck0.get('open_issue_ids')})")
    if _ck0.get("next_session_plan") != CK_PREV_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint next_session_plan drifted")
    if _ck0.get("binary_id") != BINARY_ID or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: binary_id drift")
    _r036 = reg_byid.get(SNAP_ROW)
    _r002 = reg_byid.get(FP_ROW_ART)
    if _r036 is None or _r036[10] != SNAP_VER_PREV or _r002 is None or _r002[10] != FP_VER_PREV:
        sys.exit(f"PRECONDITION REFUSAL: registry base versions drifted "
                 f"(036={_r036 and _r036[10]}, P02-002={_r002 and _r002[10]})")
    if len(ar0) - 1 != REG_ROWS_PRE or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={ar0[-1][0]}; expected "
                 f"{REG_ROWS_PRE} / {REG_TAIL_PREV})")
    _clash = sorted(set(ART_IDS) & set(reg_byid))
    if _clash:
        sys.exit(f"PRECONDITION REFUSAL: ART-P07 id clash: {_clash}")
    _ev0 = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(_ev0, 13, "evidence_registry(pre)")
    if len(_ev0) - 1 != EVREG_ROWS_PRE or _ev0[-1][0] != EV_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: evidence_registry state drifted "
                 f"(rows={len(_ev0) - 1}, tail={_ev0[-1][0]}; expected "
                 f"{EVREG_ROWS_PRE} / {EV_TAIL_PREV})")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}"))
    if _snap0.get("rows_total") != REG_ROWS_PRE or _snap0.get("result") != "PASS" \
            or _snap0.get("drift") != [] or _snap0.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: VAL-P06-002 snapshot state drifted "
                 f"(rows_total={_snap0.get('rows_total')}, result={_snap0.get('result')}, "
                 f"drift={_snap0.get('drift')}, missing={_snap0.get('missing')}; "
                 f"expected v61 {REG_ROWS_PRE}-row 0-drift PASS)")
    if _snap0.get("executed_at") != _r036[11]:
        sys.exit(f"PRECONDITION REFUSAL: snapshot executed_at "
                 f"{_snap0.get('executed_at')!r} != 036 created_at {_r036[11]!r}")
    if str(os.path.getsize(f"{ROOT}/{SNAP}")) != _r036[8] \
            or sha256(f"{ROOT}/{SNAP}") != _r036[9]:
        sys.exit("PRECONDITION REFUSAL: on-disk snapshot file does not match the "
                 "036 v61 pin (a stale or regenerated snapshot is in place)")
    _p3 = [r for r in _vr0[1:] if r and r[0] == "VAL-P03-002"]
    if len(_p3) != 1 or _p3[0][14] != VR_KEEP_TS or _p3[0][10] != "PASS":
        sys.exit(f"PRECONDITION REFUSAL: VAL-P03-002 not at the B15-R1 single-row "
                 f"state (rows={len(_p3)}, executed_at={_p3 and _p3[0][14]!r}, "
                 f"result={_p3 and _p3[0][10]!r}; expected 1 row @ {VR_KEEP_TS} PASS)")
    if len(_v2m) != 1 or _v2m[0][14] != _snap0.get("executed_at") \
            or VAL002_FOLLOW in _v2m[0][15] \
            or VAL002_PREV_FOLLOW not in _v2m[0][15]:
        sys.exit(f"PRECONDITION REFUSAL: {VAL002} not at the coupled v61 state "
                 f"(rows={len(_v2m)}, executed_at={_v2m and _v2m[0][14]!r} vs snapshot "
                 f"{_snap0.get('executed_at')!r}, "
                 f"v61-marker={'present' if _v2m and VAL002_PREV_FOLLOW in _v2m[0][15] else 'absent'}, "
                 f"v62-marker={'present' if _v2m and VAL002_FOLLOW in _v2m[0][15] else 'absent'})")
    _mt0 = read_csv(f"{ROOT}/{MT}")
    assert_cols(_mt0, 14, "module_tasks(pre)")
    _mt_pre = {r[0]: r for r in _mt0[1:] if r and r[0] in MOD_OF}
    if len(_mt_pre) != 6:
        sys.exit(f"PRECONDITION REFUSAL: module_tasks six-row state drifted "
                 f"(found {len(_mt_pre)} of the 6 batch modules)")
    for mid, _mrel, _grel, _pkg, _pb, _nm, _nr in MODULES:
        _r = _mt_pre[mid]
        _want = "COMPLETED" if mid == "MOD-001" else "IN_PROGRESS"
        if _r[9] != _want or _r[6] != "0" or _r[5] != str(_nr) or _r[4] != str(_nr):
            sys.exit(f"PRECONDITION REFUSAL: module_tasks {mid} not at the "
                     f"{_want}/recon=0/analyzed={_nr}/related={_nr} state ({_r})")
    _fp0 = read_csv(f"{ROOT}/{FP}")
    assert_cols(_fp0, 15, "function_progress(pre)")
    _fpid = {r[0]: r for r in _fp0[1:]}
    _mods = load_module_mappings()
    _fpmiss = [m["function_id"] for j in _mods.values() for m in j["mappings"]
               if m["function_id"] not in _fpid]
    _fpbad = [m["function_id"] for j in _mods.values() for m in j["mappings"]
              if m["function_id"] in _fpid
              and (_fpid[m["function_id"]][1] != "F06_SEMANTIC_ANALYZED"
                   or _fpid[m["function_id"]][2] != "R01_SOURCE_IDENTIFIED")]
    if _fpmiss or _fpbad:
        sys.exit(f"PRECONDITION REFUSAL: function_progress drift "
                 f"(missing={_fpmiss[:5]}, wrong-state={_fpbad[:5]})")
    _it0 = read_csv(f"{ROOT}/{IT}")
    assert_cols(_it0, 17, "issue_tracker(pre)")
    if len(_it0) - 1 != IT_ROWS_PRE or _it0[-1][0] != "ISSUE-P06-061":
        sys.exit(f"PRECONDITION REFUSAL: issue_tracker state drifted "
                 f"(rows={len(_it0) - 1}, tail={_it0[-1][0]}; expected "
                 f"{IT_ROWS_PRE} / ISSUE-P06-061)")
    _i61 = _it0[-1]
    if _i61[8] != "OPEN" or ISSUE_061_GATE not in _i61[11] or _i61[14] != _i61[15]:
        sys.exit(f"PRECONDITION REFUSAL: ISSUE-P06-061 not at the OPEN/gate/"
                 f"created==updated state")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        sys.exit("PRECONDITION REFUSAL: session_history already carries the "
                 f"{SESSION} row")
    if len([r for r in _sh0[1:] if r and r[0] == AUTH_SESSION]) != 1:
        sys.exit(f"PRECONDITION REFUSAL: the {AUTH_SESSION} authorization "
                 "session row missing")
    _bt0 = read_csv(f"{ROOT}/{BT}")
    assert_cols(_bt0, 16, "batch_tasks(pre)")
    if len(_bt0) - 1 != BT_ROWS_PRE or any(r and r[0] == BATCH for r in _bt0[1:]):
        sys.exit(f"PRECONDITION REFUSAL: batch_tasks state drifted "
                 f"(rows={len(_bt0) - 1}; expected {BT_ROWS_PRE} rows and NO "
                 f"{BATCH} row - the batch/project tables are zero-touch)")
    _pt0 = read_csv(f"{ROOT}/{PT}")
    assert_cols(_pt0, 15, "project_tasks(pre)")
    if len(_pt0) - 1 != PT_ROWS_PRE or any(r and r[0] == TASK for r in _pt0[1:]):
        sys.exit(f"PRECONDITION REFUSAL: project_tasks state drifted "
                 f"(rows={len(_pt0) - 1}; expected {PT_ROWS_PRE} rows and NO "
                 f"{TASK} row - the batch/project tables are zero-touch)")
    _assert_script_matches_registry(ar0)

    # ---- pre-write refusal (targets must be pristine) ----
    _missing = [p for p in DELIVERABLES if not os.path.exists(f"{ROOT}/{p}")]
    if _missing:
        sys.exit("PRE-WRITE REFUSAL: reconstruction deliverable(s) missing: "
                 + "; ".join(_missing))
    _advanced = [r[0] for r in _fp0[1:]
                 if r and r[0] in {m["function_id"] for j in _mods.values()
                                   for m in j["mappings"]}
                 and r[2] != "R01_SOURCE_IDENTIFIED"]
    if _advanced:
        sys.exit("PRE-WRITE REFUSAL: function_progress target(s) already advanced "
                 "(reconstruction_status != R01_SOURCE_IDENTIFIED - fully or "
                 "partially executed run): " + "; ".join(_advanced[:8]))

    # ---- deliverables precheck (same function as --check-deliverables) ----
    _cd_missing, _cd_problems = check_deliverables()
    if _cd_missing:
        sys.exit("PRE-WRITE REFUSAL: deliverables precheck found missing file(s): "
                 + "; ".join(_cd_missing))
    if _cd_problems:
        sys.exit("PRE-WRITE REFUSAL: deliverables precheck found schema problem(s):\n"
                 + "\n".join(f"  {d}" for d in _cd_problems[:12])
                 + (f"\n  (+{len(_cd_problems) - 12} more)" if len(_cd_problems) > 12 else ""))
    scan_writing_plane("production")

    # ---- the base tree must be fully pinned before this batch starts ----
    _td0 = tempfile.mkdtemp(prefix="b21preflight-")
    try:
        _out0 = os.path.join(_td0, "drift.json")
        _p0 = subprocess.run([sys.executable, "-I",
                              f"{ROOT}/automation/validators/p06_validate_registry.py",
                              "--json-out", _out0,
                              "--executed-at", "2000-01-01T00:00:00Z"],
                             capture_output=True, text=True)
        _j0 = json.load(open(_out0, encoding="utf-8"))
        if _p0.returncode != 0 or _j0.get("drift") or _j0.get("missing"):
            sys.exit(f"PRECONDITION REFUSAL: base tree not fully pinned "
                     f"(bare validator rc={_p0.returncode}, "
                     f"drift={[d['artifact_id'] for d in _j0.get('drift', [])][:6]})")
    finally:
        shutil.rmtree(_td0, ignore_errors=True)

    # ================= Phase 1: read-only build =================
    final_rows = len(ar0) - 1 + 14
    assert final_rows == FINAL_ROWS, final_rows

    new_fp = build_fp_updates(_fp0, T)
    new_mt = build_mt_updates(_mt0)
    new_sh = [row[:] for row in _sh0]
    new_vr = [row[:] for row in _vr0]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == VAL002]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024；B21 耦合 v62 快照）
    new_vr[v2i[0]][15] += VAL002_FOLLOW

    new_c = json.loads(json.dumps(_ck0))
    new_m = json.loads(json.dumps(_mf0))

    FIDS = ";".join(m["function_id"] for j in _mods.values()
                    for m in j["mappings"])

    # ---- session_history S-20261201-008 ----
    new_sh.append([SESSION, TODAY,
                   "P07-B21 基础层重建登记：6 模块 37 行函数重建推进（36 业务 R01→"
                   "R06_IMPLEMENTED+1 GENERATED 保持 R01）+reconstruction/ 工程面登记"
                   "（go.mod+6 源码+6 映射+脚本自注册=14 ART 行，P07 新 ID 系列）",
                   "P07", BATCH, FIDS,
                   "P07 授权（S-20261201-007 用户授权+三项初始裁决：基础层先行/R02..R06 "
                   "实现深度/证据驱动受控占位）后首批落地：reconstruction/ 交付面登记——"
                   "go.mod（module app/go 1.21.5/8 requires 全录 dependency_master，含 "
                   "staging 期 go_mod_gap 标记后补入的 DEP-082 go-lego v1.12.38）+6 个 "
                   ".go 源文件（configs.go 4/redis.go 27/config.go 1/common.go 1/code.go 2/"
                   "param.go 1 业务+1 GENERATED 不重建沿 MOD-022 先例）+6 个 "
                   "source_mapping.json（逐模块 fid→file/symbol/r_state/evidence/"
                   "placeholder/deviations；MOD-003 r_state R06 短形==R06_IMPLEMENTED "
                   "归一核验）。R-state 推进：36 业务函数 R01_SOURCE_IDENTIFIED→"
                   "R06_IMPLEMENTED（analysis_status 列全批不动=§7 双轨铁律）；"
                   "FUNC-0xd1cd40（type:.eq.AudioSpeechParam 编译器产物）保持 R01+notes "
                   "追加 reconstruction N/A（MOD-022 先例）。占位纪律：占位 0（证据驱动，"
                   "全部 E2 坐标级）；受控访问器 configs.GetConfig()=B21 统一惯例"
                   "（跨包读未导出全局 configs.config 的重建命名），TODO_RECONSTRUCTION "
                   "五要素括注块全树恰 1 处（configs.go），非占位函数。核验面：三方一致 "
                   "37/37（mapping.file 存在+symbol 按形态解析+r_state==progress 列）；"
                   "函数头四要素 36/36（批号+证据+R-state）；gofmt -l 零输出；go.mod↔"
                   "dependency_master 8/8；§12 CRED_RE+形体扫描 14 文件（脚本+13 交付件）"
                   "零命中——基础层应零命中兑现。落登记：ART-P07-0001..0014（新 P07 系列；"
                   "ID 系列裁决=验证器将 artifact_id 作不透明字符串无前缀解析，经任务指定"
                   "核验后启用）；ART-P02-002 v26；036 快照 v61→v62（3910 行 0 drift）；"
                   "VAL-P06-002 executed_at 跟随 v62；module_tasks 6 行 recon 填数"
                   "（27/4/1/1/2/1，GEN 不计）+notes 追加重建段+status IN_PROGRESS 待 P07 "
                   "复审（MOD-001 P06 COMPLETED→重建复审重开）。明确不做：go build/go mod "
                   "download（R07 属 P09，go.sum 留 P09 生成）、git commit（主会话执行）、"
                   "source_mapping.csv 表、batch_tasks/project_tasks 行（P07-B21 已由 "
                   "S-20261201-007 置为 current_batch_id，两表零触碰）、evidence_registry "
                   "行、census、交付件写入；issue_tracker 103 行零触碰（061 OPEN+门禁句+"
                   "created==updated 只读断言）。演练：--self-test+--check-deliverables+"
                   "--test-refusal 四场景+--test-rollback（清跑后树内全量 --verify PASS="
                   "本批即终态，B15-R1 教训全强度行使）+一次性守卫重跑拒绝",
                   f"{SCRIPT_REL};{GO_MOD_REL};reconstruction/app（6 源码+6 映射）;tracking/csv/*.csv;"
                   f"tracking/session/session_checkpoint.json;config/project_manifest.json;"
                   "automation/validators/p06_registry_validation.json",
                   "36", "0",
                   "无新增（issue_tracker 103 行零触碰；既有 ISSUE-P06-050/051/052/055/"
                   "056/057/058/059/060/061 保持 OPEN，061 门禁句/created==updated 只读"
                   "断言）",
                   f"{ROOT}/tracking/session/session_checkpoint.json",
                   CK_NEXT_PLAN,
                   "复现命令：python3 automation/scripts/p07_b21_register.py --self-test、"
                   "--verify、--check-deliverables 与 --test-no-post-envelope-exit（应 "
                   "PASS）；--test-refusal 与 --test-rollback（主检出，依赖 git 历史 "
                   + BASE_COMMIT[:7] + "，应 PASS）；git archive HEAD 干净副本运行验证器"
                   "应 PASS；go build/go mod download 本批未跑（R07 属 P09）；本提交以 "
                   "GIT_*_DATE 定点使记录时间==提交时间；R-state 权威口径：36 业务 "
                   "R06_IMPLEMENTED+1 GENERATED R01（MOD-022 先例）；统计口径：37 行=36 "
                   "业务+1 GENERATED（GEN 不入 recon 计数）；SHA 见 git log"])
    assert_cols(new_sh, 14, "session_history(new)")

    # ---- checkpoint / manifest ----
    new_c["last_session_id"] = SESSION
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = CK_NEXT_PLAN
    new_c["notes"] = (_ck0.get("notes", "") +
     f" P07-B21（{SESSION}，{TODAY}）：P07 授权后首批落地（基础层先行沿 S-20261201-007 "
     "三项裁决），reconstruction/ 交付面登记：go.mod（module app/go 1.21.5/8 requires 全录 "
     "dependency_master，含 DEP-082 go-lego v1.12.38——MOD-003 映射 JSON 内 staging 期 "
     "go_mod_gap 标记已在工程 go.mod 补入）+6 个 .go 源文件（configs.go 4/redis.go 27/"
     "config.go 1/common.go 1/code.go 2/param.go 1 业务+1 GENERATED 不重建）+6 个 "
     "source_mapping.json（逐模块 fid→file/symbol/r_state/evidence/placeholder/"
     "deviations）。R-state 推进：36 业务函数 R01→R06_IMPLEMENTED（analysis_status 全批不动="
     "§7 双轨铁律）；FUNC-0xd1cd40 GENERATED 保持 R01+notes 追加 reconstruction N/A"
     "（compiler artifact, MOD-022 先例）。占位纪律兑现：占位 0（证据驱动 E2 坐标级）；"
     "受控访问器 configs.GetConfig()=B21 统一惯例（跨包读未导出全局 configs.config 的重建"
     "命名，TODO_RECONSTRUCTION 五要素括注块全树恰 1 处，非占位函数）。核验面：三方一致 "
     "37/37+函数头四要素 36/36+gofmt 零输出+go.mod↔dependency_master 8/8+§12 扫描 14 文件"
     "零命中（基础层应零命中兑现）。落登记：ART-P07-0001..0014（新 P07 系列——ID 系列裁决="
     "验证器将 artifact_id 作不透明字符串无前缀解析，任务指定核验后启用，不沿 ART-P06-3818 "
     "续号）；ART-P02-002 v26；036 快照 v61→v62（3910 行 0 drift）；VAL-P06-002 跟随 v62；"
     "module_tasks 6 行 recon 填数（MOD-003 27/MOD-001 4/MOD-004 1/MOD-009 1/MOD-012 2/"
     "MOD-032 1，GEN 不计）+notes 追加重建段+status IN_PROGRESS 待 P07 复审（MOD-001 P06 "
     "COMPLETED→重建复审重开）。明确不做：go build/go mod download（R07 属 P09）、"
     "source_mapping.csv 表、batch_tasks/project_tasks 行、evidence_registry 行、census、"
     "交付件写入；issue_tracker 103 行零触碰（061 OPEN+门禁句+created==updated 只读断言）。"
     "既有 ISSUE-P06-050/051/052/055/056/057/058/059/060/061 保持 OPEN。P07-B21 待外部"
     "复审。")

    new_m["notes"] = (new_m.get("notes", "") +
     f" P07-B21 ({SESSION}, {TODAY}): the FIRST P07 source-reconstruction "
     f"registration (base layer first, per the user authorization + the "
     f"S-20261201-007 initial rulings). reconstruction/ deliverables "
     f"registered: go.mod (module app, go 1.21.5 per P01 BuildInfo, 8 "
     f"requires all recorded in dependency_master incl. DEP-082 go-lego "
     f"v1.12.38 - the MOD-003 mapping JSON's staging-time go_mod_gap flag was "
     f"closed in the project go.mod) + six .go source files (configs.go 4 / "
     f"redis.go 27 / config.go 1 / common.go 1 / code.go 2 / param.go 1 "
     f"business + 1 GENERATED not reconstructed) + six source_mapping.json "
     f"files (per-module fid -> file/symbol/r_state/evidence/placeholder/"
     f"deviations; the delivered R06 shorthand normalized to "
     f"R06_IMPLEMENTED in the three-way check). R-state advance: 36 business "
     f"functions R01_SOURCE_IDENTIFIED -> R06_IMPLEMENTED (the analysis_status "
     f"column untouched everywhere - the AGENTS sec.7 dual-track rule); "
     f"FUNC-0xd1cd40 (type:.eq.AudioSpeechParam, compiler artifact) stays "
     f"R01_SOURCE_IDENTIFIED with the reconstruction N/A note (MOD-022 "
     f"precedent). Placeholder discipline held: 0 placeholders (evidence-"
     f"driven, E2 coordinate level); the controlled accessor configs.GetConfig()"
     f" is the B21 unified convention for cross-package reads of the unexported "
     f"configs.config global (a reconstructed NAME carrying the only "
     f"TODO_RECONSTRUCTION five-element block, NOT a placeholder function). "
     f"Verification: three-way consistency 37/37 (mapping.file exists + symbol "
     f"resolved per shape + r_state == progress column), function-header "
     f"coverage 36/36 (batch+evidence+R-state), gofmt -l clean, go.mod <-> "
     f"dependency_master 8/8, the sec.12 credential scan over the 14-file "
     f"scope with ZERO hits (the base layer is credential-free as expected). "
     f"Registry grows 3896 -> 3910 via the NEW P07 id series ART-P07-0001.."
     f"0014 (id-series ruling: the VAL-P06-002 validator treats artifact ids "
     f"as opaque strings with no prefix parsing, verified per the task "
     f"mandate; the ART-P06 numeric tail is not continued): go.mod + 6 "
     f"SOURCE_CODE + 6 SOURCE_MAPPING + the registrar self row. ART-P02-002 "
     f"v25 -> v26; 036 snapshot v61 -> v62 (3910 rows PASS 0 drift); VAL-P06-"
     f"002 follows v62. module_tasks six rows: reconstructed_function_count "
     f"filled (MOD-001 4 / MOD-003 27 / MOD-004 1 / MOD-009 1 / MOD-012 2 / "
     f"MOD-032 1, the GENERATED wrapper NOT counted), notes appended with the "
     f"B21 segment, status IN_PROGRESS pending the P07 review (MOD-001's P06 "
     f"COMPLETED reopens for the reconstruction review). Explicitly NOT done: "
     f"go build / go mod download (R07 belongs to P09), the source_mapping.csv "
     f"table, batch_tasks/project_tasks rows, evidence_registry rows, any "
     f"census, any write to the delivered reconstruction files; issue_tracker "
     f"untouched (103 rows, 061 OPEN + gate sentence + created==updated). "
     f"Existing ISSUE-P06-050/051/052/055/056/057/058/059/060/061 stay OPEN. "
     f"P07-B21 awaits external review.")

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED + ZERO_TOUCH
                                  + DELIVERABLES])
    try:
        # ---- Phase 2: registry append + snapshot + gate ----
        new_ar = [row[:] for row in ar0]
        for row in build_art_rows(T):
            new_ar.append(row)
        new_ar.append(build_script_row(T))
        assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)
        for row in new_ar[len(ar0):]:
            scan_cred_fields(row, "art-row")
            assert row[13] and row[14] == "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: commit remaining tracking files ----
        fp_path = f"{ROOT}/{FP}"
        p06_txn.atomic_write(fp_path, p06_txn.rows_to_bytes(new_fp))
        assert_cols(read_csv(fp_path), 15, "function_progress(final)")
        p06_txn.atomic_write(f"{ROOT}/{MT}", p06_txn.rows_to_bytes(new_mt))
        assert_cols(read_csv(f"{ROOT}/{MT}"), 14, "module_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{CK}",
                             json.dumps(new_c, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/{MF}",
                             json.dumps(new_m, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")

        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r = new_ar[byid2[SNAP_ROW]]
        assert r[10] == SNAP_VER_PREV, r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = SNAP_VER_NEW
        r[11] = T
        r[12] = SESSION
        r[13] = SNAP36_DESC
        r[14] = "VERIFIED"
        fp_row = new_ar[byid2[FP_ROW_ART]]
        assert fp_row[10] == FP_VER_PREV, fp_row[10]
        fp_row[8] = str(os.path.getsize(fp_path))
        fp_row[9] = sha256(fp_path)
        fp_row[10] = FP_VER_NEW
        fp_row[11] = T
        fp_row[12] = SESSION
        fp_row[13] = fp_row[13] + ("；v26（P07-B21/S-20261201-008）：37 行 P07 基础层"
                                   "重建登记（MOD-001 configs 4/MOD-003 cache 27/MOD-004 "
                                   "config 1/MOD-009 util 1/MOD-012 code 2/MOD-032 "
                                   "audio entity 1 业务函数 R01→R06_IMPLEMENTED，"
                                   "FUNC-0xd1cd40 GENERATED 保持 R01+notes 追加 "
                                   "reconstruction N/A（MOD-022 先例）；analysis_status "
                                   "列不动=§7 双轨铁律；reconstruction/ 交付面 6 源码+6 "
                                   "映射+go.mod 登记 ART-P07-0001..0014），sha/size 随写入"
                                   "重算")
        fp_row[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # zero-touch integrity: the guarded planes and all 13 deliverables
        for x in ZERO_TOUCH + DELIVERABLES:
            if open(f"{ROOT}/{x}", "rb").read() != states[f"{ROOT}/{x}"]:
                sys.exit(f"FATAL: ZERO-TOUCH file modified: {x}")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate_rc = 1  # test-only injection (R15 discipline: identical production code
        if not inject_gate:  # path; failure injected after all real-shaped writes)
            gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                                  capture_output=True, text=True)
            gate_rc = gate.returncode
            if gate_rc != 0:
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b21gate-"), "gate.json")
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
    print(f"OK P07-B21 records written with anchor {T}")
    print(f"  registry rows_total={FINAL_ROWS}: ART-P07-0001 (go.mod) + "
          f"ART-P07-0002..0007 (6 SOURCE_CODE) + ART-P07-0008..0013 (6 "
          f"SOURCE_MAPPING) + {SELF_ART} (self, reg==disk); ID series ruling: "
          f"the validator parses artifact ids as opaque strings -> the new P07 "
          f"series starts at 0001 (no ART-P06 continuation); registry tail "
          f"precheck was {REG_ROWS_PRE} rows / {REG_TAIL_PREV}")
    print(f"  function_progress 37 rows advanced: 36 business "
          f"R01_SOURCE_IDENTIFIED -> R06_IMPLEMENTED (analysis_status untouched "
          f"per the AGENTS sec.7 dual-track rule) + FUNC-0xd1cd40 GENERATED kept "
          f"at R01 with the reconstruction N/A note (MOD-022 precedent); "
          f"module_tasks six rows: recon counts 4/27/1/1/2/1 filled, notes "
          f"appended, status IN_PROGRESS pending the P07 review (MOD-001 "
          f"COMPLETED reopened); placeholders 0; controlled accessor "
          f"configs.GetConfig() carries the only TODO_RECONSTRUCTION "
          f"(five-element block); ART-P02-002 v26; 036 snapshot v62 (3910 rows "
          f"PASS 0 drift, gate-validated); VAL-P06-002 executed_at={T} (follows "
          f"the v62 snapshot); session_history {SESSION}; checkpoint/manifest "
          f"B21 paragraphs appended; issue_tracker/batch_tasks/project_tasks/"
          f"evidence_registry and all 13 delivered reconstruction files "
          f"ZERO-TOUCH (byte-identity asserted); go build / go mod download "
          f"NOT run (R07 belongs to P09); compilation and unit testing stay in "
          f"P09/P10")


if __name__ == "__main__":
    main()
