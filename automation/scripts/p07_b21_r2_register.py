#!/usr/bin/env python3
"""P07-B21-R2 correction round (same-session continuation of S-20261201-009,
the p06_b20_r1/r2/r3 lineage): after the team-lead's ruling landed the R1
record-plane supplements directly (checkpoint status P06_IN_PROGRESS ->
P07_IN_PROGRESS + the S-20261201-009 session row, both recorded in the
S-009 row as 「主会话补齐 R1 漏执行的两项记录面」), ONE delta of the ruling
remains unapplied — the batch_tasks P07-B21 row's two fields:

  batch_strategy "evidence_driven_r02_r06" -> "evidence_driven_r02_r06_two_groups"
      (the two parallel reconstruction groups R-A/R-B, the ruling's wording)
  session_id     "S-20261201-008"         -> "S-20261201-008/009"
      (008 = the R1 supplemental registration production; 009 = the main
      session's review + record-plane supplements)

plus an appended erratum on the row's notes (history clarified by append,
never rewritten). The project_tasks row already satisfies the ruling (it
declares the R02..R06 delivery depth and 占位 0) and is NOT touched.

This script performs EXACTLY that correction and nothing else:
  - batch_tasks: the two field corrections + the notes erratum suffix;
  - checkpoint: notes gain an appended R2 paragraph; last_checkpoint_time =
    the R2 anchor (last_session_id STAYS S-20261201-009 — the round the
    main session opened; status STAYS P07_IN_PROGRESS as the main session
    set it);
  - registry: self-registration ART-P07-0016 (REMEDIATION_SCRIPT, reg==disk);
    registry grows 3911 -> 3912; ART-P06-036 snapshot row v63 -> v64 (3912
    rows PASS 0 drift, snapshot_gate full-field validated); VAL-P06-002
    executed_at follows v64 (v63/v62/v61 history markers kept);
  - ART-P02-002 NOT touched (function_progress is untouched by R2 — v26
    stays).

Explicitly NOT done here (all zero-touch asserted): the 13 reconstruction
deliverables, function_progress / module_tasks / evidence_registry /
issue_tracker (103 rows, 061 gate intact), ART-P07-0001..0015 rows and the
B21/R1 carrier script bytes, the S-20261201-008/S-20261201-009 session-row
content written by earlier rounds, the manifest, any census. The
reconstruction carrier is RE-VERIFIED by driving the B21 module's own checks
via importlib (reconstruction_findings must be empty on the delivered plane)
and --check-deliverables delegates to the B21 carrier's implementation.

ROLLBACK DRILL with a WORKING post-production equality branch (the R1
disclosure resolved inside R2): the pre-R2 tracking state is uncommitted,
but R2's changeset is FULLY mechanical, so the drill rebuilds it in-tree by
the EXACT REVERSAL of the mechanical changes (drop the self row; revert the
two BT fields and strip the notes suffix; strip the checkpoint suffix and
restore its time; strip the VR marker and restore its executed_at) plus the
DETERMINISTIC v63 snapshot regeneration (the VAL-P06-002 snapshot is a pure
function of registry bytes x root x executed_at — regenerated at the R1
anchor 2026-12-01T04:35:44Z with the 036 row restored to its v63 pin), and
the bare validator (0 drift) PROVES the reconstruction is exactly the
registered pre-R2 state. The clean round then reproduces the R2 changeset
for byte-equality against the production tree. Any inexact reversal
hard-fails before any round proceeds.

Discipline (B20-R1..R3 lineage, proportionate): ONE-SHOT guard over the
record classes + preconditions (checkpoint at the post-main-session state:
status=P07_IN_PROGRESS, last_session_id=S-20261201-009,
last_checkpoint_time=2026-12-01T04:40:19Z, current_phase=P07_IN_PROGRESS,
current_batch_id=P07-B21, the R1 notes marker present, WITHOUT an R2 marker,
next_session_plan == the B21 plan; registry 3911 rows tail ART-P07-0015 v1
with reg==disk against the executed R1 bytes; 036 v63 pinning the on-disk
snapshot (3911 rows PASS 0 drift, executed_at == the R1 anchor
2026-12-01T04:35:44Z == 036 created_at); ART-P02-002 v26 pinning
function_progress; VR VAL-P06-002 executed_at == the R1 anchor with the
v63(B21-R1) marker and WITHOUT the v64 marker, VAL-P03-002 at the single
2026-11-30T04:35:34Z PASS state, VAL-P05-010 at its single PASS 7/7 state;
batch_tasks 21 rows with the P07-B21 row at the pre-R2 field state;
project_tasks 107 rows with exactly one P07-B21 row; issue_tracker 103 rows
tail ISSUE-P06-061; evidence_registry 788 rows tail EV-P06-752; the
S-20261201-008 row exactly once WITH the R1 erratum and the S-20261201-009
row exactly once; NO S-20261201-010+ rows; bare validator 0 drift); one
transactional envelope (snapshot gate INSIDE; final gate the sole success
confirmation INSIDE; BaseException rollback restores pre-run bytes;
zero-touch byte-identity asserted); --test-refusal (pre-corrected BT row /
pre-registered ART-P07-0016 -> ONE-SHOT GUARD) / --test-rollback (drill tree
= git archive f899080 + the LIVE tracking plane + version-pinned shared
scripts + the B21 carrier + the R1 carrier + THIS script + the 13
deliverables; injected final-gate failure rolls back byte-identically; the
clean round ends with the drill tree's own --verify PASSING; the
post-production mode runs the exact-reversal reconstruction for byte-
equality against the production tree; two-tree determinism before
production) / --self-test (assert_cols negative+positive, the BT correction
builder positive + pre-state negatives, the suffix round-trip, the
importlib-driven B21 delivered-plane check and the R1 constant cross-check,
sec.12 boundary positives/negatives with zero hits on the real scope and
runtime-assembled bodies caught) / --test-no-post-envelope-exit; all record
timestamps == the R2 anchor (argv[1], date -u).

Usage: p07_b21_r2_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --check-deliverables |
            --test-no-post-envelope-exit | --test-refusal | --test-rollback |
            --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, re, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
BATCH = "P07-B21"
TASK = "P07-B21"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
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

B21_SCRIPT = "automation/scripts/p07_b21_register.py"
B21_SELF_ART = "ART-P07-0014"
R1_SCRIPT = "automation/scripts/p07_b21_r1_register.py"
R1_SELF_ART = "ART-P07-0015"
SELF_ART = "ART-P07-0016"
SCRIPT_REL = "automation/scripts/p07_b21_r2_register.py"

R1_ANCHOR = "2026-12-01T04:35:44Z"    # the R1 production anchor (036 v63)
LEAD_CK_TIME = "2026-12-01T04:40:19Z"  # the main session's checkpoint bump
LEAD_SESSION = "S-20261201-009"        # the main session's R1 round id
SNAP_VER_PREV = "63"
SNAP_VER_NEW = "64"
REG_ROWS_PRE = 3911
REG_TAIL_PREV = R1_SELF_ART
FINAL_ROWS = 3912  # 3911 + this script's self row
BT_ROWS_PRE = 21
PT_ROWS_PRE = 107
IT_ROWS_PRE = 103
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
SH_ROWS_PRE = 90
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
FP_VER = "26"  # function_progress NOT modified by R2 — v26 stays
SNAP64_DESC = ("VAL-P06-002 验证记录（v64：P07-B21-R2 勘误后最终文件集重生成，行数=提交树"
               "登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；"
               "语义沿革见 035 v3 描述与 ISSUE-P06-014）")
VAL002 = "VAL-P06-002"
VR_KEEP_TS = "2026-11-30T04:35:34Z"
VAL002_FOLLOW_R2 = "；executed_at 跟随 v64 快照（P07-B21-R2）"
VAL002_FOLLOW_R1 = "；executed_at 跟随 v63 快照（P07-B21-R1）"
SH_ERRATUM_MARK = "【R1 补录勘误"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"

BT_STRATEGY_PRE = "evidence_driven_r02_r06"
BT_STRATEGY_NEW = "evidence_driven_r02_r06_two_groups"
BT_SESSION_PRE = "S-20261201-008"
BT_SESSION_NEW = "S-20261201-008/009"
BT_ERRATUM = ("；R2/S-20261201-009 勘误：batch_strategy 补 two_groups 后缀"
              "（两组 R-A/R-B 并行交付形态，主会话裁决），session_id 补记 "
              "S-20261201-008/009（008=R1 补录生产/009=主会话复核+记录面补齐轮）")

CK_R2_NOTE = (" P07-B21-R2（S-20261201-009 职责裁决落地，锚点 {T}）：主会话已直接补齐 "
              "R1 漏执行的两项记录面（checkpoint 顶层 status P06_IN_PROGRESS→"
              "P07_IN_PROGRESS + S-20261201-009 会话行，见该行「主会话补齐」声明）；"
              "本脚本落地裁决剩余 delta：batch_tasks P07-B21 行 batch_strategy 补 "
              "two_groups 后缀+session_id 补记 S-20261201-008/009+notes 勘误段；"
              "ART-P07-0016 自登记；快照 v63→v64；VAL-P06-002 跟随 v64；"
              "ART-P02-002 不动（FP 零触碰）；PT/S-008/S-009/IT/EVREG/交付件/"
              "manifest 零触碰。")

B21 = None
DELIVERABLES = None


def _load_carrier(path):
    import importlib.util
    spec = importlib.util.spec_from_file_location(
        os.path.splitext(os.path.basename(path))[0], path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    mod.ROOT = ROOT
    return mod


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


# ------------------------------- sec.12 guards -------------------------------

CRED_RE = re.compile(r"sk-[A-Za-z0-9_-]{6,}")
CRED_PREFIX_RE = re.compile(r"(?i)\b(?:ak|sk)_[A-Za-z0-9]{12,}")
CRED_DATASET_RE = re.compile(r"(?i)\bdataset-[A-Za-z0-9][A-Za-z0-9_-]{11,}")
CRED_RUN_RE = re.compile(r"[A-Za-z0-9]{24,}")
LOWERCASE_HEX_RE = re.compile(r"[0-9a-f]+")


def cred_shape_hits(text, extra_exclude=()):
    """The B19-R1 rectified credential-shape scanner (inherited caliber)."""
    import fnmatch
    out = []
    for m in CRED_PREFIX_RE.finditer(text):
        out.append(m.group(0))
    for m in CRED_DATASET_RE.finditer(text):
        out.append(m.group(0))
    for m in CRED_RUN_RE.finditer(text):
        v = m.group(0)
        if v in extra_exclude or v in (B21.CRED_ALLOWLIST_EXACT if B21 else {}):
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
    """AGENTS sec.12 guard: THIS script + the B21 carrier + the R1 carrier +
    all 13 reconstruction deliverables = 16 files."""
    files = [os.path.abspath(__file__), f"{ROOT}/{B21_SCRIPT}",
             f"{ROOT}/{R1_SCRIPT}"] + [f"{ROOT}/{p}" for p in DELIVERABLES]
    assert len(files) == 16, len(files)
    for p in files:
        text = open(p, encoding="utf-8", errors="replace").read()
        if CRED_RE.search(text):
            sys.exit(f"FATAL: {tag}: sk- credential body present in {p} "
                     "(AGENTS §12)")
        tb = cred_shape_hits(text, extra_exclude=(B21.BASE_COMMIT,))
        if tb:
            sys.exit(f"FATAL: {tag}: {len(tb)} credential-shaped body(ies) "
                     f"in {p} (first len {len(tb[0])}, AGENTS §12)")


# ------------------------------ record builders ------------------------------

def bt_row_index(bt_rows):
    idx = [i for i, r in enumerate(bt_rows) if r and r[0] == BATCH]
    if len(idx) != 1:
        sys.exit(f"FATAL: batch_tasks {BATCH} rows {len(idx)} != 1")
    return idx[0]


def build_bt_correction(bt_rows):
    """The batch_tasks in-place correction (pure function; --self-test
    exercises it on synthetic rows): the two ruled fields are replaced, the
    notes erratum is APPENDED, every other column is untouched. Refuses on
    any pre-state drift."""
    out = [r[:] for r in bt_rows]
    i = bt_row_index(out)
    r = out[i]
    if r[3] != BT_STRATEGY_PRE:
        sys.exit(f"PRE-WRITE REFUSAL: batch_tasks {BATCH} strategy "
                 f"{r[3]!r} != {BT_STRATEGY_PRE!r} (pre-state; correction "
                 "target spent)")
    if r[11] != BT_SESSION_PRE:
        sys.exit(f"PRE-WRITE REFUSAL: batch_tasks {BATCH} session_id "
                 f"{r[11]!r} != {BT_SESSION_PRE!r} (pre-state)")
    if BT_ERRATUM in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: batch_tasks {BATCH} erratum already "
                 "present (correction target spent)")
    r[3] = BT_STRATEGY_NEW
    r[11] = BT_SESSION_NEW
    r[15] = r[15] + BT_ERRATUM
    return out


CK_R2_PREFIX = " P07-B21-R2（S-20261201-009 职责裁决落地，锚点 "


def build_ck(new_c, T):
    new_c["last_checkpoint_time"] = T
    new_c["notes"] = new_c.get("notes", "") + CK_R2_NOTE.replace("{T}", T)
    return new_c


# ------------------------------ overlay + drills -----------------------------

OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
OVERLAY_TRACKING = [REG, SNAP, VR, SH, IT, CK, MF, EVREG, BT, PT, FP, MT]
TOUCHED = [REG, SNAP, VR, BT, CK]
ZERO_TOUCH = [IT, EVREG, PT, SH, MF, B21_SCRIPT, R1_SCRIPT]


def _overlay_test_tree(td):
    """Drill tree = git archive BASE_COMMIT + the LIVE tracking plane +
    version-pinned shared scripts + the B21 carrier + the R1 carrier + THIS
    script + the 13 reconstruction deliverables."""
    subprocess.run(["git", "archive", B21.BASE_COMMIT], cwd=ROOT, check=True,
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
    for rel in OVERLAY_TRACKING + [B21_SCRIPT, R1_SCRIPT] + DELIVERABLES:
        src = os.path.join(ROOT, rel)
        if not os.path.exists(src):
            sys.exit(f"ROLLBACK-TEST FAIL: overlay source missing: {rel}")
        dst = os.path.join(td, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        open(dst, "wb").write(open(src, "rb").read())
    for aid, path in ((B21_SELF_ART, B21_SCRIPT), (R1_SELF_ART, R1_SCRIPT)):
        blob = open(os.path.join(ROOT, path), "rb").read()
        if hashlib.sha256(blob).hexdigest() != live[aid][9] \
                or str(len(blob)) != live[aid][8]:
            sys.exit(f"ROLLBACK-TEST FAIL: carrier bytes drifted from {aid} "
                     f"(reg==disk): {path}")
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


def _write_csv(path, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)


def _assert_untouched(td, pre):
    for x in TOUCHED + ZERO_TOUCH + DELIVERABLES:
        now = open(os.path.join(td, x), "rb").read()
        assert now == pre[x], f"TOUCHED/ZERO-TOUCH file modified: {x}"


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
    assert len(ra) == len(rb), "ROLLBACK-TEST FAIL: registry row count"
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


def _reverse_r2_plane(td):
    """Rebuild the PRE-R2 tracking plane inside the drill tree by EXACTLY
    reversing the mechanical R2 changes. R2's changeset is fully mechanical
    (no delivered-file bytes are involved), and the VAL-P06-002 snapshot is a
    pure function of (registry bytes, root, executed_at), so the v63 snapshot
    regenerates deterministically at the R1 anchor; the 036 row is restored
    to its v63 pin and the bare validator (0 drift) PROVES the reconstruction
    is exactly the registered pre-R2 state."""
    rows = read_csv(os.path.join(td, REG))
    assert rows[-1][0] == SELF_ART, "reversal: registry tail is not the R2 self row"
    rows = rows[:-1]
    # BT: revert the two fields and strip the notes erratum
    bt = read_csv(os.path.join(td, BT))
    i = bt_row_index(bt)
    r = bt[i]
    assert r[3] == BT_STRATEGY_NEW and r[11] == BT_SESSION_NEW \
        and r[15].endswith(BT_ERRATUM), "reversal: BT row is not at the R2 state"
    r[3] = BT_STRATEGY_PRE
    r[11] = BT_SESSION_PRE
    r[15] = r[15][: -len(BT_ERRATUM)]
    _write_csv(os.path.join(td, BT), bt)
    # CK: strip the R2 paragraph and restore the main session's checkpoint time
    ck = json.load(open(os.path.join(td, CK), encoding="utf-8"))
    cnotes = ck["notes"]
    pos = cnotes.find(CK_R2_PREFIX)
    assert pos >= 0, "reversal: checkpoint R2 paragraph not found"
    suffix = cnotes[pos:]
    _anchor = suffix.split("锚点 ")[1].split("）")[0]
    assert suffix == CK_R2_NOTE.replace("{T}", _anchor), \
        "reversal: checkpoint suffix != the builder text"
    ck["notes"] = cnotes[:pos]
    ck["last_checkpoint_time"] = LEAD_CK_TIME
    open(os.path.join(td, CK), "w", encoding="utf-8").write(
        json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    # VR: strip the R2 follow marker and restore the coupled executed_at
    vr = read_csv(os.path.join(td, VR))
    v2i = [i for i, rr in enumerate(vr) if rr and rr[0] == VAL002]
    assert len(v2i) == 1, "reversal: VAL-P06-002 row"
    note = vr[v2i[0]][15]
    assert note.endswith(VAL002_FOLLOW_R2), "reversal: VR note tail is not the R2 marker"
    vr[v2i[0]][15] = note[: -len(VAL002_FOLLOW_R2)]
    vr[v2i[0]][14] = R1_ANCHOR
    _write_csv(os.path.join(td, VR), vr)
    # snapshot: regenerate the v63 bytes at the R1 anchor
    g = subprocess.run([sys.executable, "-I",
                        f"{td}/automation/validators/p06_validate_registry.py",
                        "--json-out", os.path.join(td, SNAP),
                        "--executed-at", R1_ANCHOR],
                       capture_output=True, text=True, cwd=td)
    assert g.returncode == 0, \
        f"reversal: v63 snapshot regeneration failed: {g.stdout[-200:]}"
    snap = json.load(open(os.path.join(td, SNAP), encoding="utf-8"))
    assert snap.get("rows_total") == REG_ROWS_PRE and snap.get("result") == "PASS" \
        and snap.get("executed_at") == R1_ANCHOR and snap.get("drift") == [], \
        "reversal: regenerated snapshot is not the v63 state"
    # 036 row: restore the v63 pin (desc == the R1 carrier's registered desc)
    r36i = [i for i, rr in enumerate(rows) if rr[0] == SNAP_ROW]
    assert len(r36i) == 1, "reversal: 036 row"
    r36 = rows[r36i[0]]
    assert r36[10] == SNAP_VER_NEW and r36[12] == "S-20261201-009", \
        "reversal: 036 row is not at the v64 R2 state"
    r36[8] = str(os.path.getsize(os.path.join(td, SNAP)))
    r36[9] = sha256(os.path.join(td, SNAP))
    r36[10] = SNAP_VER_PREV
    r36[11] = R1_ANCHOR
    r36[13] = R1.SNAP63_DESC
    _write_csv(os.path.join(td, REG), rows)
    # the reconstructed plane must be exactly the registered pre-R2 state
    g = subprocess.run([sys.executable, "-I",
                        f"{td}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True, cwd=td)
    assert g.returncode == 0, \
        f"reversal: reconstructed plane fails the bare validator: {g.stdout[-300:]}"


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p07b21r2refusal-")
    try:
        # scenario a: the BT row already corrected
        _overlay_test_tree(td)
        btp = os.path.join(td, BT)
        rows = read_csv(btp)
        i = bt_row_index(rows)
        rows[i][3] = BT_STRATEGY_NEW
        _write_csv(btp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read()
               for x in TOUCHED + ZERO_TOUCH + DELIVERABLES}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-a FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr and "strategy already corrected" in r.stderr, \
            f"REFUSAL-a FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario b: the notes erratum already appended
        _overlay_test_tree(td)
        btp = os.path.join(td, BT)
        rows = read_csv(btp)
        i = bt_row_index(rows)
        rows[i][15] = rows[i][15] + BT_ERRATUM
        _write_csv(btp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read()
               for x in TOUCHED + ZERO_TOUCH + DELIVERABLES}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-b FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr and "erratum already present" in r.stderr, \
            f"REFUSAL-b FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario c: ART-P07-0016 already registered
        _overlay_test_tree(td)
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        blob = open(os.path.abspath(__file__), "rb").read()
        rows.append([SELF_ART, TASK, BATCH, "", "", "REMEDIATION_SCRIPT",
                     SCRIPT_REL, "PYTHON", str(len(blob)),
                     hashlib.sha256(blob).hexdigest(), "1", T, "S-20261201-009",
                     "seed", "VERIFIED", ""])
        _write_csv(regp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read()
               for x in TOUCHED + ZERO_TOUCH + DELIVERABLES}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-c FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr and SELF_ART in r.stderr, \
            f"REFUSAL-c FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        print("REFUSAL-TEST PASS: pre-corrected BT strategy -> ONE-SHOT GUARD "
              "refusal naming the corrected strategy; pre-appended BT erratum "
              "-> ONE-SHOT GUARD refusal naming the erratum; pre-registered "
              f"{SELF_ART} row -> ONE-SHOT GUARD refusal; all three runs left "
              "every TOUCHED/ZERO-TOUCH/deliverable file byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p07b21r2rollback-a-")
    td_b = None
    try:
        live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
        row = live.get(SELF_ART)
        prod_ran = (row is not None
                    and hashlib.sha256(open(os.path.abspath(__file__), "rb").read())
                    .hexdigest() == row[9])
        if not prod_ran:
            td_b = tempfile.mkdtemp(prefix="p07b21r2rollback-b-")
        _overlay_test_tree(td)
        if prod_ran:
            # post-production: the live plane already carries the R2 records
            # — rebuild the pre-R2 state IN-TREE first (the exact reversal +
            # the deterministic v63 snapshot regeneration, bare-validator
            # proven), so the rounds below run against a true pre-R2 state
            # and round 2 reproduces the R2 changeset for byte-equality
            # against the production tree (the R1 disclosure resolved here)
            _reverse_r2_plane(td)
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
        # round 2: clean retry -> success; then the tree's own --verify must
        # PASS (this R2 registration is its own terminal state)
        r2 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td], capture_output=True, text=True, cwd=td)
        assert r2.returncode == 0, f"ROLLBACK-TEST FAIL: retry failed: {r2.stderr[-600:]}"
        rv = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL),
                             "--root", td, "--verify"],
                            capture_output=True, text=True, cwd=td)
        _vout = rv.stdout + rv.stderr
        assert rv.returncode == 0 and "R2 VERIFY PASS" in _vout, \
            ("ROLLBACK-TEST FAIL: in-tree --verify did not pass at the clean R2 "
             f"post-state: {_vout[-800:]}")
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
            assert rvb.returncode == 0 and "R2 VERIFY PASS" in _vbout, \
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
            print("ROLLBACK-TEST PASS: the pre-R2 plane was reconstructed in-tree by "
                  "the exact reversal of the mechanical R2 changes (bare-validator "
                  "proven, the R1 disclosure resolved); injected final-gate failure "
                  "rolled back every TOUCHED/ZERO-TOUCH/deliverable file "
                  "byte-identically and preserved row counts; the clean retry from the "
                  "reconstructed state succeeded with the tree's own --verify PASSING "
                  "and the changeset byte-equal to the production tree (root_used/path "
                  "normalization only); third run refused by the one-shot guard")
        else:
            print("ROLLBACK-TEST PASS (PRE-PRODUCTION MODE): injected final-gate failure "
                  "rolled back every TOUCHED/ZERO-TOUCH/deliverable file byte-identically "
                  "and preserved row counts; clean runs succeeded in two independent drill "
                  "trees with byte-identical changesets and the in-tree --verify PASSED "
                  "in BOTH trees (determinism proxy — production-tree equality via the "
                  "exact-reversal reconstruction runs post-registration); third run "
                  "refused by the one-shot guard")
    finally:
        shutil.rmtree(td, ignore_errors=True)
        if td_b is not None:
            shutil.rmtree(td_b, ignore_errors=True)


# --------------------------------- self-test --------------------------------

def run_self_test():
    global ROOT, B21, DELIVERABLES, R1
    _bad16 = ["x"] * 15
    try:
        assert_cols([["h"] * 16, _bad16], 16, "selftest-negative-15col-bt")
        sys.exit("SELF-TEST FAIL: 15-column batch_tasks row accepted")
    except SystemExit as e:
        if "col mismatch" not in str(e):
            raise
    try:
        assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-positive-16col")
        assert_cols([["h"] * 15, ["ok"] * 15], 15, "selftest-positive-15col")
    except SystemExit as e:
        sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
    # carriers via importlib: the B21 delivered plane is clean live; the R1
    # module carries the registered v63 snapshot description used by the
    # reversal
    B21 = _load_carrier(f"{ROOT}/{B21_SCRIPT}")
    DELIVERABLES = B21.DELIVERABLES
    global R1
    R1 = _load_carrier(f"{ROOT}/{R1_SCRIPT}")
    assert R1.SNAP63_DESC.startswith("VAL-P06-002 验证记录（v63")
    assert len(B21.MODULES) == 6 and sum(m[6] for m in B21.MODULES) == 36
    assert B21.reconstruction_findings(reg_byid=None) == [], \
        "SELF-TEST FAIL: live delivered-plane findings via the B21 module"
    # BT correction builder on synthetic rows: positive + negatives
    _row = [BATCH, B21.MOD_LIST, "n", BT_STRATEGY_PRE, "f1;f2", "2", "c",
            "P06-B14;P06-B18;P06-B20", "1", "1", "COMPLETED", BT_SESSION_PRE,
            "i", "o", "a", "P07-B21 注记"]
    _new = build_bt_correction([["h"] * 16, _row])
    _r = _new[1]
    assert _r[3] == BT_STRATEGY_NEW and _r[11] == BT_SESSION_NEW \
        and _r[15].endswith(BT_ERRATUM) and _r[15].startswith("P07-B21 注记"), _r
    for j in (0, 1, 2, 4, 5, 6, 7, 8, 9, 10, 12, 13, 14):
        assert _r[j] == _row[j], f"SELF-TEST FAIL: col{j} was touched"
    for mutate, tag in (
            ((3,), "strategy-pre"),
            ((11,), "session-pre"),
    ):
        _bad = _row[:]
        for j in mutate:
            _bad[j] = "drifted"
        try:
            build_bt_correction([["h"] * 16, _bad])
            sys.exit(f"SELF-TEST FAIL: drifted pre-state accepted ({tag})")
        except SystemExit as e:
            if "PRE-WRITE REFUSAL" not in str(e):
                raise
    _done = _row[:]
    _done[3] = BT_STRATEGY_NEW
    try:
        build_bt_correction([["h"] * 16, _done])
        sys.exit("SELF-TEST FAIL: already-corrected row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _dup = [["h"] * 16, _row, _row]
    try:
        build_bt_correction(_dup)
        sys.exit("SELF-TEST FAIL: duplicate batch id accepted")
    except SystemExit as e:
        if "rows 2 != 1" not in str(e):
            raise
    # CK suffix round-trip
    _t = "2026-12-01T00:00:00Z"
    _ck = {"notes": "前文", "last_checkpoint_time": LEAD_CK_TIME}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), _t)
    assert _ck2["notes"].startswith("前文") and CK_R2_PREFIX in _ck2["notes"] \
        and _ck2["last_checkpoint_time"] == _t
    _suffix = _ck2["notes"][len("前文"):]
    assert _suffix == CK_R2_NOTE.replace("{T}", _t)
    # §12 boundary (runtime-assembled bodies)
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    _synth_tok = "A1b2C3" + "d4E5f6G7h8" + "J9k0L1m2Np4q6"
    assert not CRED_RE.search("以 \"Bearer sk-…\" 形态硬编码")
    assert CRED_RE.search("Bearer " + _synth_cred)
    assert cred_shape_hits("digest " + "a1" * 32) == []
    assert cred_shape_hits("lowercaseconcatenatedruntimeidentifier") == []
    assert cred_shape_hits("token " + _synth_tok + " value") == [_synth_tok]
    _synth_ak = "ak_" + "TESTSECRET" + "0123456789" + "abcdef"
    assert cred_shape_hits("body " + _synth_ak) == [_synth_ak]
    # production-data checks: zero hits on the real 16-file scope; a synthetic
    # body injected into real text is caught
    for rel in [B21_SCRIPT, R1_SCRIPT] + DELIVERABLES:
        assert cred_shape_hits(open(f"{ROOT}/{rel}", encoding="utf-8").read()) == [], rel
    assert cred_shape_hits(open(os.path.abspath(__file__), encoding="utf-8").read(),
                           extra_exclude=(B21.BASE_COMMIT,)) == []
    _real = open(f"{ROOT}/{DELIVERABLES[1]}", encoding="utf-8").read() + " body " + _synth_ak
    assert cred_shape_hits(_real) == [_synth_ak]
    print("SELF-TEST PASS: assert_cols rejects the 15-col batch row and "
          "accepts well-formed rows; both carriers load via importlib (the "
          "B21 delivered-plane findings empty live; the R1 module carries the "
          "registered v63 snapshot description); the BT correction builder "
          "replaces exactly the two ruled fields and appends the erratum "
          "(all other columns untouched) and refuses strategy/session "
          "pre-state drift, an already-corrected row and a duplicate batch "
          "id; the checkpoint suffix round-trips; sec.12 boundary: shape "
          "mentions pass while sk-/ak_/high-entropy bodies are caught — zero "
          "hits across the real 16-file scope and a synthetic body injected "
          "into real text is caught")
    return


# ------------------------------- state verification -------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    findings = B21.reconstruction_findings(reg_byid=None)
    if findings:
        sys.exit("VERIFY FAIL: reconstruction carrier findings:\n"
                 + "\n".join(f"  {x}" for x in findings[:20]))
    print(f"§12 SCAN (VERIFY): scope = this script + the B21 carrier + the R1 "
          f"carrier + {len(DELIVERABLES)} reconstruction deliverables = "
          f"{3 + len(DELIVERABLES)} files")
    scan_writing_plane("VERIFY")
    print(f"§12 SCAN (VERIFY) PASS: 0 credential body / credential-shaped "
          f"literal across the {3 + len(DELIVERABLES)}-file scope")
    # registry plane at the R2 terminal state
    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the R2 terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / {SELF_ART})")
    self_row = byid.get(SELF_ART)
    blob = open(os.path.abspath(__file__), "rb").read()
    if self_row[10] != "1" or self_row[12] != LEAD_SESSION \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {LEAD_SESSION} "
                 "reg==disk state")
    for aid, path in ((B21_SELF_ART, B21_SCRIPT), (R1_SELF_ART, R1_SCRIPT)):
        crow = byid.get(aid)
        cblob = open(f"{ROOT}/{path}", "rb").read()
        if crow is None or crow[9] != hashlib.sha256(cblob).hexdigest() \
                or crow[8] != str(len(cblob)):
            sys.exit(f"VERIFY FAIL: {aid} no longer pins the carrier bytes "
                     f"(reg==disk): {path}")
    snap_path = f"{ROOT}/{SNAP}"
    r36 = byid.get(SNAP_ROW)
    if r36 is None or r36[10] != SNAP_VER_NEW:
        sys.exit(f"VERIFY FAIL: 036 version {r36 and r36[10]} != {SNAP_VER_NEW} "
                 "(the R2 terminal state)")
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
    if fp_row is None or fp_row[10] != FP_VER:
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} version {fp_row and fp_row[10]} "
                 f"!= {FP_VER} (function_progress untouched by R2)")
    if fp_row[8] != str(os.path.getsize(fp_path)) or fp_row[9] != sha256(fp_path):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} row does not pin function_progress.csv")
    # the corrected BT row
    bt = read_csv(f"{ROOT}/{BT}")
    assert_cols(bt, 16, "batch_tasks(verify)")
    if len(bt) - 1 != BT_ROWS_PRE:
        sys.exit(f"VERIFY FAIL: batch_tasks rows {len(bt) - 1} != {BT_ROWS_PRE}")
    i = bt_row_index(bt)
    r = bt[i]
    if r[3] != BT_STRATEGY_NEW or r[11] != BT_SESSION_NEW \
            or not r[15].endswith(BT_ERRATUM):
        sys.exit("VERIFY FAIL: batch_tasks P07-B21 row not at the corrected "
                 "state (strategy/session/erratum)")
    # PT / SH untouched planes
    pt = read_csv(f"{ROOT}/{PT}")
    assert_cols(pt, 15, "project_tasks(verify)")
    if len(pt) - 1 != PT_ROWS_PRE or sum(1 for x in pt[1:] if x and x[0] == TASK) != 1:
        sys.exit("VERIFY FAIL: project_tasks drifted (exactly one P07-B21 row "
                 "expected, count untouched)")
    sh = read_csv(f"{ROOT}/{SH}")
    assert_cols(sh, 14, "session_history(verify)")
    if len(sh) - 1 != SH_ROWS_PRE:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != "
                 f"{SH_ROWS_PRE}")
    s8 = [x for x in sh[1:] if x and x[0] == "S-20261201-008"]
    s9 = [x for x in sh[1:] if x and x[0] == LEAD_SESSION]
    if len(s8) != 1 or SH_ERRATUM_MARK not in s8[0][13]:
        sys.exit("VERIFY FAIL: the S-20261201-008 erratum state drifted")
    if len(s9) != 1:
        sys.exit(f"VERIFY FAIL: {LEAD_SESSION} session rows {len(s9)} != 1")
    # coupled VR state
    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results(verify)")
    _p3 = [x for x in vr[1:] if x and x[0] == "VAL-P03-002"]
    if len(_p3) != 1 or _p3[0][10] != "PASS" or _p3[0][14] != VR_KEEP_TS:
        sys.exit("VERIFY FAIL: VAL-P03-002 drifted from the single-row "
                 f"{VR_KEEP_TS} PASS state")
    _p5 = [x for x in vr[1:] if x and x[0] == "VAL-P05-010"]
    if len(_p5) != 1 or _p5[0][10] != "PASS" or "7/7" not in _p5[0][9]:
        sys.exit("VERIFY FAIL: VAL-P05-010 not at the single PASS 7/7 state")
    _v2 = [x for x in vr[1:] if x and x[0] == VAL002]
    if len(_v2) != 1 or _v2[0][14] != anchor \
            or VAL002_FOLLOW_R2 not in _v2[0][15] \
            or VAL002_FOLLOW_R1 not in _v2[0][15]:
        sys.exit(f"VERIFY FAIL: {VAL002} not at the coupled v{SNAP_VER_NEW} "
                 "follow state")
    # zero-touch planes
    it = read_csv(f"{ROOT}/{IT}")
    assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS_PRE or it[-1][0] != "ISSUE-P06-061" \
            or it[-1][8] != "OPEN" or it[-1][14] != it[-1][15]:
        sys.exit("VERIFY FAIL: issue_tracker drifted (103 rows, tail 061 OPEN "
                 "created==updated)")
    i61 = it[-1]
    if B21.ISSUE_061_GATE not in i61[11]:
        sys.exit("VERIFY FAIL: ISSUE-P06-061 gate sentence missing")
    for j, v in enumerate(i61):
        if CRED_RE.search(v) or cred_shape_hits(v):
            sys.exit(f"VERIFY FAIL: ISSUE-P06-061 col {j} fails the §12 scan")
    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_PRE or ev[-1][0] != EV_TAIL_PREV:
        sys.exit("VERIFY FAIL: evidence_registry drifted")
    fp = read_csv(fp_path)
    assert_cols(fp, 15, "function_progress(verify)")
    if sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED") != 36:
        sys.exit("VERIFY FAIL: R06_IMPLEMENTED count != 36 (FP untouched)")
    mt = read_csv(f"{ROOT}/{MT}")
    assert_cols(mt, 14, "module_tasks(verify)")
    mtd = {x[0]: x for x in mt[1:]}
    for mid in B21.MOD_OF:
        x = mtd.get(mid)
        if x is None or x[6] != str(B21.RECON_COUNT[mid]) or x[9] != "IN_PROGRESS":
            sys.exit(f"VERIFY FAIL: module_tasks {mid} drifted")
    # checkpoint / manifest
    ck = json.load(open(f"{ROOT}/{CK}"))
    if ck.get("last_session_id") != LEAD_SESSION \
            or ck.get("status") != "P07_IN_PROGRESS" \
            or ck.get("current_phase") != "P07_IN_PROGRESS" \
            or ck.get("current_batch_id") != BATCH \
            or ck.get("last_checkpoint_time") != anchor \
            or "P07-B21-R2" not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: checkpoint not at the R2 post state")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("binary_id") != BINARY_ID:
        sys.exit("VERIFY FAIL: binary_id drift")
    # bare validator
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: bare validator rc={g.returncode}: {g.stdout[-300:]}")
    print(f"R2 VERIFY PASS: batch_tasks P07-B21 row corrected per the ruling "
          f"(strategy {BT_STRATEGY_NEW} / session {BT_SESSION_NEW} / erratum "
          f"appended); project_tasks, the S-20261201-008 erratum and the "
          f"main session's {LEAD_SESSION} row untouched; registry {FINAL_ROWS} "
          f"rows tail {SELF_ART} (v1, reg==disk) with {B21_SELF_ART}/"
          f"{R1_SELF_ART} still pinning the carrier bytes; {SNAP_ROW} v"
          f"{SNAP_VER_NEW} pinning the on-disk snapshot ({FINAL_ROWS} rows "
          f"PASS 0 drift); {FP_ROW_ART} v{FP_VER} still pinning "
          f"function_progress (untouched); VAL-P06-002 following v"
          f"{SNAP_VER_NEW} with the v63+v64 markers, VAL-P03-002 untouched, "
          f"VAL-P05-010 at its single PASS 7/7 state; issue_tracker "
          f"{IT_ROWS_PRE} rows tail 061 OPEN (untouched); evidence_registry "
          f"{EVREG_ROWS_PRE} rows tail {EV_TAIL_PREV} (untouched); "
          f"function_progress 36 R06 + module_tasks six rows at the B21 "
          f"state (untouched); checkpoint at the ruled state (status "
          f"P07_IN_PROGRESS, last_session {LEAD_SESSION}) with the R2 note; "
          f"the B21 delivered-plane findings empty (importlib-driven carrier "
          f"checks); §12 scan clean over the {3 + len(DELIVERABLES)}-file "
          f"scope; bare validator 0 drift against {ROOT}")


def run_check_deliverables():
    """Delegates to the B21 carrier's implementation (importlib, the b20-r1
    precedent) — the same 13 delivered files, composition, gofmt, go.mod and
    the carrier-scoped §12 scan."""
    B21.run_check_deliverables()


# ----------------------------------- main -----------------------------------

def main():
    global ROOT, B21, DELIVERABLES, R1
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
    B21 = _load_carrier(f"{ROOT}/{B21_SCRIPT}")
    DELIVERABLES = B21.DELIVERABLES
    R1 = _load_carrier(f"{ROOT}/{R1_SCRIPT}")
    ar0 = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar0, 16, "artifact_registry(pre)")

    if "--verify" in args:
        run_verify()
        return
    if "--check-deliverables" in args:
        run_check_deliverables()
        return

    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit(f"usage: {SCRIPT_REL} <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert iso_ok(T), T

    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    if "--test-rollback" in args:
        run_test_rollback(T)
        return
    inject_gate = "--inject-final-gate" in args

    # ---- ONE-SHOT pre-flight, BEFORE any write ----
    _hits = []
    if any(r and r[0] == SELF_ART for r in ar0[1:]):
        _hits.append(f"artifact_registry: {SELF_ART}")
    _bt0 = read_csv(f"{ROOT}/{BT}")
    assert_cols(_bt0, 16, "batch_tasks(pre)")
    _i = bt_row_index(_bt0)
    if _bt0[_i][3] == BT_STRATEGY_NEW:
        _hits.append(f"batch_tasks: {BATCH} strategy already corrected")
    if BT_ERRATUM in _bt0[_i][15]:
        _hits.append(f"batch_tasks: {BATCH} erratum already present")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and VAL002_FOLLOW_R2 in _v2m[0][15]:
        _hits.append(f"validation_results: {VAL002} v64 follow marker already present")
    if "P07-B21-R2" in _ck0.get("notes", ""):
        _hits.append("checkpoint: P07-B21-R2 paragraph already present")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: continue exactly from the post-main-session state ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("last_session_id") != LEAD_SESSION \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != BATCH \
            or _ck0.get("last_checkpoint_time") != LEAD_CK_TIME:
        sys.exit(f"PRECONDITION REFUSAL: checkpoint not at the post-main-session "
                 f"state (status={_ck0.get('status')}, "
                 f"last_session_id={_ck0.get('last_session_id')}, "
                 f"last_checkpoint_time={_ck0.get('last_checkpoint_time')})")
    if "P07-B21-R1（S-20261201-008 同会话补录" not in _ck0.get("notes", "") \
            or _ck0.get("next_session_plan") != B21.CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint notes/plan drifted")
    _r036 = {r[0]: r for r in ar0[1:]}.get(SNAP_ROW)
    _r002 = {r[0]: r for r in ar0[1:]}.get(FP_ROW_ART)
    if _r036 is None or _r036[10] != SNAP_VER_PREV or _r002 is None or _r002[10] != FP_VER:
        sys.exit(f"PRECONDITION REFUSAL: registry base versions drifted "
                 f"(036={_r036 and _r036[10]}, P02-002={_r002 and _r002[10]})")
    if len(ar0) - 1 != REG_ROWS_PRE or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={ar0[-1][0]}; expected "
                 f"{REG_ROWS_PRE} / {REG_TAIL_PREV})")
    for aid, path in ((B21_SELF_ART, B21_SCRIPT), (R1_SELF_ART, R1_SCRIPT)):
        crow = {r[0]: r for r in ar0[1:]}.get(aid)
        cblob = open(f"{ROOT}/{path}", "rb").read()
        if crow is None or crow[9] != hashlib.sha256(cblob).hexdigest() \
                or crow[8] != str(len(cblob)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} does not pin the on-disk "
                     f"carrier (reg==disk): {path}")
    snap_path = f"{ROOT}/{SNAP}"
    _snap0 = json.load(open(snap_path, encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE or _snap0.get("result") != "PASS" \
            or _snap0.get("drift") != [] or _snap0.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: snapshot state drifted "
                 f"(rows_total={_snap0.get('rows_total')}, result={_snap0.get('result')})")
    if _snap0.get("executed_at") != _r036[11] or _r036[11] != R1_ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: snapshot/036 anchor drifted "
                 f"(executed_at={_snap0.get('executed_at')!r}, "
                 f"036 created_at={_r036[11]!r}; expected {R1_ANCHOR!r})")
    if str(os.path.getsize(snap_path)) != _r036[8] or sha256(snap_path) != _r036[9]:
        sys.exit("PRECONDITION REFUSAL: on-disk snapshot file does not match the "
                 "036 v63 pin")
    _p3 = [r for r in _vr0[1:] if r and r[0] == "VAL-P03-002"]
    if len(_p3) != 1 or _p3[0][14] != VR_KEEP_TS or _p3[0][10] != "PASS":
        sys.exit(f"PRECONDITION REFUSAL: VAL-P03-002 not at the single-row "
                 f"{VR_KEEP_TS} PASS state")
    _p5 = [r for r in _vr0[1:] if r and r[0] == "VAL-P05-010"]
    if len(_p5) != 1 or _p5[0][10] != "PASS" or "7/7" not in _p5[0][9]:
        sys.exit("PRECONDITION REFUSAL: VAL-P05-010 not at the single PASS "
                 "7/7 state")
    if len(_v2m) != 1 or _v2m[0][14] != _snap0.get("executed_at") \
            or VAL002_FOLLOW_R2 in _v2m[0][15] \
            or VAL002_FOLLOW_R1 not in _v2m[0][15]:
        sys.exit(f"PRECONDITION REFUSAL: {VAL002} not at the coupled v63 state "
                 f"(executed_at={_v2m and _v2m[0][14]!r}, "
                 f"v63-marker={'present' if _v2m and VAL002_FOLLOW_R1 in _v2m[0][15] else 'absent'}, "
                 f"v64-marker={'present' if _v2m and VAL002_FOLLOW_R2 in _v2m[0][15] else 'absent'})")
    if len(_bt0) - 1 != BT_ROWS_PRE:
        sys.exit(f"PRECONDITION REFUSAL: batch_tasks rows {len(_bt0) - 1} != "
                 f"{BT_ROWS_PRE}")
    if _bt0[_i][15].endswith(BT_ERRATUM) and _bt0[_i][3] == BT_STRATEGY_NEW:
        sys.exit("PRECONDITION REFUSAL: batch_tasks correction target spent")
    _pt0 = read_csv(f"{ROOT}/{PT}")
    assert_cols(_pt0, 15, "project_tasks(pre)")
    if len(_pt0) - 1 != PT_ROWS_PRE \
            or sum(1 for x in _pt0[1:] if x and x[0] == TASK) != 1:
        sys.exit(f"PRECONDITION REFUSAL: project_tasks state drifted "
                 f"(rows={len(_pt0) - 1}; expected {PT_ROWS_PRE} rows and "
                 f"exactly one {TASK} row)")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if len(_sh0) - 1 != SH_ROWS_PRE:
        sys.exit(f"PRECONDITION REFUSAL: session_history rows "
                 f"{len(_sh0) - 1} != {SH_ROWS_PRE}")
    _s8 = [x for x in _sh0[1:] if x and x[0] == "S-20261201-008"]
    _s9 = [x for x in _sh0[1:] if x and x[0] == LEAD_SESSION]
    if len(_s8) != 1 or SH_ERRATUM_MARK not in _s8[0][13] or len(_s9) != 1:
        sys.exit("PRECONDITION REFUSAL: session_history S-008/S-009 state "
                 "drifted (the main session's supplements must be present)")
    _it0 = read_csv(f"{ROOT}/{IT}")
    assert_cols(_it0, 17, "issue_tracker(pre)")
    if len(_it0) - 1 != IT_ROWS_PRE or _it0[-1][0] != "ISSUE-P06-061" \
            or _it0[-1][8] != "OPEN" or _it0[-1][14] != _it0[-1][15]:
        sys.exit(f"PRECONDITION REFUSAL: issue_tracker state drifted")
    _ev0 = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(_ev0, 13, "evidence_registry(pre)")
    if len(_ev0) - 1 != EVREG_ROWS_PRE or _ev0[-1][0] != EV_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: evidence_registry state drifted")
    _missing = [p for p in DELIVERABLES if not os.path.exists(f"{ROOT}/{p}")]
    if _missing:
        sys.exit("PRE-WRITE REFUSAL: reconstruction deliverable(s) missing: "
                 + "; ".join(_missing))
    scan_writing_plane("production")
    _td0 = tempfile.mkdtemp(prefix="b21r2preflight-")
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
    final_rows = len(ar0) - 1 + 1
    assert final_rows == FINAL_ROWS, final_rows

    new_bt = build_bt_correction(_bt0)
    new_vr = [row[:] for row in _vr0]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == VAL002]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024；R2 耦合 v64 快照）
    new_vr[v2i[0]][15] += VAL002_FOLLOW_R2
    new_c = build_ck(json.loads(json.dumps(_ck0)), T)

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED + ZERO_TOUCH
                                  + DELIVERABLES])
    try:
        # ---- Phase 2: registry append + snapshot + gate ----
        new_ar = [row[:] for row in ar0]
        desc = ("P07-B21-R2 勘误登记脚本（S-20261201-009 职责裁决落地，沿 b20_r "
                "轮惯例；R1 载体 " + R1_SCRIPT + " 已钉扎 " + R1_SELF_ART +
                " 字节不可改；主会话已直接补齐 R1 漏执行的两项记录面——checkpoint "
                "顶层 status P06_IN_PROGRESS→P07_IN_PROGRESS+S-20261201-009 "
                "会话行，见该行「主会话补齐」声明）：①batch_tasks P07-B21 行两字段"
                "勘误（batch_strategy evidence_driven_r02_r06→"
                "evidence_driven_r02_r06_two_groups=两组 R-A/R-B 并行交付形态；"
                "session_id S-20261201-008→S-20261201-008/009=008 R1 补录生产+"
                "009 主会话复核轮）+notes 勘误段（追加不改写）；②checkpoint notes "
                "R2 段+last_checkpoint_time=R2 锚点（status/last_session 由主会话"
                "已落，本脚本只读断言）；③ART-P07-0016 自登记；④036 快照 v63→v64"
                "（3912 行 0 drift，snapshot_gate 全字段校验）+VAL-P06-002 跟随 "
                "v64。零触碰：ART-P07-0001..0015/ART-P02-002/function_progress/"
                "module_tasks/project_tasks/session_history/evidence_registry/"
                "issue_tracker/manifest/13 交付件/B21+R1 载体字节；§12 扫描 16 "
                "文件零命中；重建载体验证经 importlib 驱动 B21 模块 "
                "reconstruction_findings 复验零 finding；--test-rollback 生产后"
                "等值=精确逆转 R2 变更集+快照纯函数再生+bare validator 证明（兑现 "
                "R1 披露的修复设计）；事务载体=一次性守卫+预检+最终门禁在包络内+"
                "包络外零验证器+BaseException 字节回滚+零触碰断言；自带 "
                "--self-test/--check-deliverables（委托 B21 载体实现）/"
                "--test-refusal 三场景/--test-rollback/--test-no-post-envelope-exit")
        new_ar.append([SELF_ART, TASK, BATCH, "", "", "REMEDIATION_SCRIPT",
                       SCRIPT_REL, "PYTHON",
                       str(os.path.getsize(os.path.abspath(__file__))),
                       sha256(os.path.abspath(__file__)), "1", T, LEAD_SESSION,
                       desc, "VERIFIED", "ART-P06-035;ART-P06-046"])
        assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)
        scan_cred_fields(new_ar[-1], "art-row")
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: commit remaining tracking files ----
        p06_txn.atomic_write(f"{ROOT}/{BT}", p06_txn.rows_to_bytes(new_bt))
        assert_cols(read_csv(f"{ROOT}/{BT}"), 16, "batch_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{CK}",
                             json.dumps(new_c, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")

        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r = new_ar[byid2[SNAP_ROW]]
        assert r[10] == SNAP_VER_PREV, r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = SNAP_VER_NEW
        r[11] = T
        r[12] = LEAD_SESSION
        r[13] = SNAP64_DESC
        r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # zero-touch integrity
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
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b21r2gate-"), "gate.json")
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
    print(f"OK P07-B21-R2 records written with anchor {T}")
    print(f"  batch_tasks P07-B21 row corrected: strategy "
          f"{BT_STRATEGY_NEW} / session {BT_SESSION_NEW} / erratum appended; "
          f"checkpoint notes carry the R2 paragraph (status/last_session "
          f"stayed as the main session set them: P07_IN_PROGRESS/"
          f"{LEAD_SESSION}); registry rows_total={FINAL_ROWS} ({SELF_ART} "
          f"self, reg==disk; {R1_SELF_ART}/{B21_SELF_ART} untouched); 036 "
          f"snapshot v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift, "
          f"gate-validated); VAL-P06-002 executed_at={T} (follows v"
          f"{SNAP_VER_NEW}); ART-P02-002 v26 untouched; project_tasks/"
          f"session_history/evidence_registry/issue_tracker/manifest and the "
          f"13 reconstruction deliverables ZERO-TOUCH")


if __name__ == "__main__":
    main()
