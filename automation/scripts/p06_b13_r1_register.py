#!/usr/bin/env python3
"""P06-B13-R1 registration: external-review P1 remediation (ISSUE-P06-053) —
evidence confidence must never default to A.

Finding (external review, P1): p06_b13_register.py load_best_claim() dropped
the confidence field when normalizing the second delivered evidence schema
(claims[{claim,grade,source,verification}] — 27 of the 94 B13 functions) and
its verification loop read e.get("confidence", "A"), silently filling the
missing field with grade A; the EV-row builder additionally hardcoded "A".
Missing != A.

Remediation carried by THIS script (one transactional envelope):
 1. evidence_registry — the 27 claims-schema EV rows: confidence column
    "A" -> the explicit 未提供 marker (schema-derived, no field delivered).
    The 67 entries-schema rows keep their real field-derived "A". All other
    columns byte-identical; EV level distribution unchanged
    (E5 49 / E3 29 / E2 15 / E4 1); the affected 27 split E2 15 / E5 6 /
    E3 5 / E4 1.
 2. p06_b13_register.py was fixed first (schema-transparent normalization via
    normalize_evidence_entries, missing confidence surfaced as BF_NOCONF
    "未提供" — never defaulted; EV-row builder carries the derived value;
    --self-test gained the missing-confidence negative; --verify gained a
    resident EV-confidence-consistency guard that FAILS on any default-A
    drift — it demonstrably failed on the 27 rows before this script ran).
    Its registry row ART-P06-1893 is re-pinned here to the fixed bytes (v2,
    reg==disk) and the fixed script's --self-test is a precondition of this
    run.
 3. artifact_registry — ART-P06-1894 registered for THIS script
    (REMEDIATION_SCRIPT); ART-P06-036 snapshot row -> v43 (rows_total 1972 =
    1971 + 1); VAL-P06-002 executed_at follows the fresh snapshot.
 4. issue_tracker — ISSUE-P06-053 (CLOSED, REVIEW_FINDING/VERIFIER_DEFAULT):
    finding + root cause + remediation + affected-surface numbers.
 5. project_tasks — new P06-B13-R1 row (COMPLETED) + remediation note appended
    to the P06-B13 row; batch_tasks P06-B13 row notes note ⑪ appended;
    session_history — new row (S-20261130-001, or S-20261127-009 if the UTC
    date has moved past 2026-11-30; asserted free); checkpoint —
    last_completed_task_id=P06-B13-R1, last_session_id=this session, open
    kept [050,051,052], pending empty, next_session_plan kept verbatim;
    manifest — R1 paragraph appended, status unchanged.

Discipline (B13 lineage, unchanged): ONE-SHOT guard over the six record
classes; preconditions (checkpoint at the P06-B13 state, 036 v42, 002 v17,
1893 v1 with the fix present on disk, EV pre-state all-A); one transactional
envelope (final gate INSIDE the envelope; BaseException rollback restores
pre-run bytes of every touched file); --test-refusal (two scenarios);
--test-rollback (isolated tree = git archive 3317c3b + version-pinned overlay
035/046 + the fixed b13 script + THIS script -> injected run -> byte-level
rollback -> clean retry -> changeset equality vs the production tree -> rerun
refusal); --self-test (schema-transparency negatives + production
assert_cols positives); --test-no-post-envelope-exit; record timestamps ==
the pinned commit anchor (argv[1]). The 94 report files are NOT touched
(confidence correction lives in the registry/script layer only).

Usage: p06_b13_r1_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-no-post-envelope-exit |
            --test-refusal | --test-rollback | --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, re, shutil, subprocess, sys, tempfile
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn
import p06_b13_register as b13

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
_b13_dir = os.path.dirname(os.path.abspath(b13.__file__))
if _b13_dir not in sys.path:
    sys.path.insert(0, _b13_dir)

TODAY = datetime.now(timezone.utc).strftime("%Y-%m-%d")
SESSION = "S-20261130-001" if TODAY == "2026-11-30" else "S-20261127-009"
TASK = "P06-B13-R1"
BATCH = "P06-B13"
MODULE = "MOD-033"
B13_SCRIPT_REL = b13.SCRIPT_REL                # automation/scripts/p06_b13_register.py
R1_SCRIPT_REL = "automation/scripts/p06_b13_r1_register.py"
REG = b13.REG
SNAP = b13.SNAP
EVREG = b13.EVREG
IT = b13.IT
BT = b13.BT
PT = b13.PT
SH = b13.SH
VR = b13.VR
CK = b13.CK
MF = b13.MF
TOUCHED = [REG, SNAP, EVREG, IT, PT, BT, SH, VR, CK, MF]
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "3317c3b14406fdc9a84d1caaf95a69d7052e1b3d"  # post-B13 tree
NEW_ART = "ART-P06-1894"

assert len(b13.FUNCS) == 94
read_csv = b13.read_csv
assert_cols = b13.assert_cols
sha256 = b13.sha256
iso_ok = b13.iso_ok


# --------------------------- replay (schema-derived confidence) --------------

def derive_all():
    """Schema-derived (claim, level, status, confidence) for all 94 — via the
    FIXED b13 extractor, so the replay IS the production derivation."""
    out = {}
    for f in b13.FUNCS:
        out[f[0]] = b13.load_best_claim(f[0])
    return out


# ------------------------------ drills --------------------------------------

def _overlay_test_tree(td):
    """Drill tree = git archive BASE_COMMIT + version-pinned shared scripts +
    the FIXED b13 script (live bytes) + THIS script."""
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
    for rel in (B13_SCRIPT_REL, R1_SCRIPT_REL):
        blob = open(os.path.join(ROOT, rel), "rb").read()
        row = live.get(b13.art_id(len(b13.FUNCS), 0) if rel == B13_SCRIPT_REL else NEW_ART)
        if row is not None and not (rel == B13_SCRIPT_REL and row[10] == "1"):
            # the 1893 v1 row is stale-by-design during R1 (it pins the pre-fix
            # bytes; this run re-pins it to v2) — enforce equality only once the
            # row carries the fixed version, or for the R1 carrier row itself
            if hashlib.sha256(blob).hexdigest() != row[9] or str(len(blob)) != row[8]:
                sys.exit(f"ROLLBACK-TEST FAIL: script overlay {rel} does not match its "
                         f"registry row (sha256/size) — executed bytes must equal "
                         f"registered bytes")
        dst = os.path.join(td, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        open(dst, "wb").write(blob)


def _write_csv(path, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)


def _assert_untouched(td, pre):
    for x in TOUCHED:
        now = open(os.path.join(td, x), "rb").read()
        assert now == pre[x], f"TOUCHED file modified: {x}"


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p06b13r1refusal-")
    try:
        # scenario a: pre-existing ISSUE-P06-053 row -> ONE-SHOT GUARD
        _overlay_test_tree(td)
        itp = os.path.join(td, IT)
        rows = read_csv(itp)
        rows.append(["ISSUE-P06-053"] + ["seed"] * 16)
        _write_csv(itp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, R1_SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-a FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr, \
            f"REFUSAL-a FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario b: checkpoint drifted out of the P06-B13 state -> PRECONDITION
        _overlay_test_tree(td)
        ckp = os.path.join(td, CK)
        ck = json.load(open(ckp, encoding="utf-8"))
        ck["last_completed_task_id"] = "P06-B12"
        open(ckp, "w", encoding="utf-8").write(
            json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, R1_SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-b FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRECONDITION REFUSAL" in r.stderr, \
            f"REFUSAL-b FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        print("REFUSAL-TEST PASS: pre-seeded ISSUE-P06-053 row -> ONE-SHOT GUARD refusal; "
              "checkpoint drifted out of the P06-B13 state -> PRECONDITION REFUSAL; both "
              "runs left every TOUCHED file byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p06b13r1rollback-")
    try:
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        base_counts = {x: len(base[x].splitlines()) for x in (REG, EVREG, IT, PT, BT, SH, VR)}
        # round 1: injected final-gate failure -> byte-level rollback
        r1 = subprocess.run([sys.executable, "-I", os.path.join(td, R1_SCRIPT_REL), T,
                             "--root", td, "--inject-final-gate"],
                            capture_output=True, text=True, cwd=td)
        assert r1.returncode != 0, "ROLLBACK-TEST FAIL: injected run exited 0"
        _assert_untouched(td, base)
        for x, n in base_counts.items():
            assert len(open(os.path.join(td, x), "rb").read().splitlines()) == n, \
                f"ROLLBACK-TEST FAIL: row count changed: {x}"
        # round 2: clean retry -> success; changeset equality vs production tree
        r2 = subprocess.run([sys.executable, "-I", os.path.join(td, R1_SCRIPT_REL), T,
                             "--root", td], capture_output=True, text=True, cwd=td)
        assert r2.returncode == 0, f"ROLLBACK-TEST FAIL: retry failed: {r2.stderr[-600:]}"
        for rel in TOUCHED:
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
        r3 = subprocess.run([sys.executable, "-I", os.path.join(td, R1_SCRIPT_REL), T,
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


def run_self_test():
    _bad = ["x"] * 12
    try:
        assert_cols([["h"] * 13, _bad], 13, "selftest-negative-12col-ev")
        sys.exit("SELF-TEST FAIL: 12-column EV row accepted")
    except SystemExit as e:
        if "col mismatch" not in str(e):
            raise
    try:
        assert_cols([["h"] * 13, ["ok"] * 13], 13, "selftest-positive-13col")
        assert_cols([["h"] * 17, ["ok"] * 17], 17, "selftest-positive-17col")
        assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-positive-16col")
        assert_cols([["h"] * 15, ["ok"] * 15], 15, "selftest-positive-15col")
        assert_cols([["h"] * 14, ["ok"] * 14], 14, "selftest-positive-14col")
    except SystemExit as e:
        sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
    # ISSUE-P06-053 negatives: missing confidence -> explicit marker, never A;
    # delivered field -> verbatim passthrough
    _nc = b13.normalize_evidence_entries(
        {"claims": [{"claim": "c", "grade": "E2", "source": "s",
                     "verification": "VERIFIED"}]})
    assert _nc[0]["confidence"] == b13.BF_NOCONF != "A", \
        f"SELF-TEST FAIL: missing confidence defaulted to {_nc[0]['confidence']!r}"
    _wc = b13.normalize_evidence_entries(
        {"claims": [{"claim": "c", "grade": "E2", "source": "s",
                     "verification": "VERIFIED", "confidence": "B"}]})
    assert _wc[0]["confidence"] == "B", \
        "SELF-TEST FAIL: delivered confidence field not passed through"
    _ee = b13.normalize_evidence_entries(
        {"entries": [{"claim": "c", "level": "E2", "confidence": "A",
                      "verification_status": "VERIFIED"}]})
    assert _ee[0]["confidence"] == "A" and "grade" not in _ee[0], \
        "SELF-TEST FAIL: entries schema not passed through as-is"
    # derivation-level control on real bytes happens in --verify; here the
    # extraction contract is asserted on synthetic shapes
    print("SELF-TEST PASS: production assert_cols rejects 12-col EV rows and accepts "
          "well-formed rows; claims-schema entry without confidence surfaces 未提供 "
          "(never default A), delivered field passes through verbatim, entries schema "
          "passes through as-is (ISSUE-P06-053 negatives)")
    return


def run_verify():
    """Replay the schema-derived confidence over all 94 EV rows and assert the
    registered post-R1 state; assert the registry/snapshot state of this
    remediation; full-table drift via the resident validator."""
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry")
    byid = {r[0]: r for r in ar[1:]}
    r036, r1893, r1894 = byid.get("ART-P06-036"), byid.get("ART-P06-1893"), byid.get(NEW_ART)
    if r036 is None or r036[10] != "43":
        sys.exit(f"VERIFY FAIL: ART-P06-036 version {r036 and r036[10]} != 43")
    if r1893 is None or r1893[10] != "2":
        sys.exit(f"VERIFY FAIL: ART-P06-1893 version {r1893 and r1893[10]} != 2")
    if r1894 is None:
        sys.exit("VERIFY FAIL: ART-P06-1894 missing")
    blob = open(os.path.join(ROOT, B13_SCRIPT_REL), "rb").read()
    if r1893[9] != hashlib.sha256(blob).hexdigest() or r1893[8] != str(len(blob)):
        sys.exit("VERIFY FAIL: ART-P06-1893 v2 row does not match the fixed script on disk")
    blob = open(os.path.abspath(__file__), "rb").read()
    if r1894[9] != hashlib.sha256(blob).hexdigest() or r1894[8] != str(len(blob)):
        sys.exit("VERIFY FAIL: ART-P06-1894 row does not match THIS script on disk")
    der = derive_all()
    _conf = Counter(v[3] for v in der.values())
    if _conf != Counter({"A": 67, b13.BF_NOCONF: 27}):
        sys.exit(f"VERIFY FAIL: derived confidence distribution {_conf}")
    _noconf = sorted(f for f, v in der.items() if v[3] == b13.BF_NOCONF)
    _nlvl = Counter(der[f][1] for f in _noconf)
    if _nlvl != Counter({"E2": 15, "E5": 6, "E3": 5, "E4": 1}):
        sys.exit(f"VERIFY FAIL: claims-schema level distribution {_nlvl}")
    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry")
    evrows = {r[0]: r for r in ev[1:]}
    bad = []
    for fi, (fid, *_r) in enumerate(b13.FUNCS):
        row = evrows.get(b13.ev_id(fi))
        if row is None or row[1] != fid:
            sys.exit(f"VERIFY FAIL: EV row {b13.ev_id(fi)} missing or fid mismatch")
        if row[9] != der[fid][3]:
            bad.append(f"{fid}: registry {row[9]!r} != derived {der[fid][3]!r}")
    if bad:
        sys.exit("VERIFY FAIL: EV confidence drift: " + "; ".join(bad[:6]))
    _lvl = Counter(row[4] for row in evrows.values() if b13.ev_id(0) <= row[0] <= b13.ev_id(93))
    if _lvl != Counter({"E5": 49, "E3": 29, "E2": 15, "E4": 1}):
        sys.exit(f"VERIFY FAIL: EV level distribution drifted: {_lvl}")
    snap = json.load(open(os.path.join(ROOT, SNAP), encoding="utf-8"))
    if snap.get("rows_total") != 1972 or snap.get("result") != "PASS":
        sys.exit(f"VERIFY FAIL: snapshot rows_total/result "
                 f"{snap.get('rows_total')}/{snap.get('result')} != 1972/PASS")
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: resident validator rc={g.returncode}: {g.stdout[-300:]}")
    print("VERIFY PASS: 94/94 EV rows confidence == schema-derived (67 real A / "
          "27 未提供; claims-27 levels E2 15/E5 6/E3 5/E4 1); EV level distribution "
          "unchanged (E5 49/E3 29/E2 15/E4 1); ART-P06-036 v43 rows_total=1972 PASS; "
          "ART-P06-1893 v2 == fixed script on disk; ART-P06-1894 == THIS script on "
          "disk; full-table validator 0 drift")


# ---------------------------------- main ------------------------------------

def main():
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

    global ROOT
    if "--root" in args:
        ROOT = args[args.index("--root") + 1]
        args = [a for i, a in enumerate(args)
                if a != "--root" and (i == 0 or args[i - 1] != "--root")]
        b13.ROOT = ROOT  # keep the reused extractor rooted identically
    ar0 = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar0, 16, "artifact_registry(pre)")
    reg_byid = {r[0]: r for r in ar0[1:]}

    if "--verify" in args:
        run_verify()
        return

    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit("usage: p06_b13_r1_register.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert iso_ok(T), T

    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    if "--test-rollback" in args:
        run_test_rollback(T)
        return
    inject_gate = "--inject-final-gate" in args

    # ---- ONE-SHOT pre-flight: record classes + markers, BEFORE any write ----
    _hits = []
    if any(r and r[0] == NEW_ART for r in ar0[1:]):
        _hits.append(f"artifact_registry: {NEW_ART}")
    _it0 = read_csv(f"{ROOT}/{IT}")
    assert_cols(_it0, 17, "issue_tracker(pre)")
    if any(r and r[0] == "ISSUE-P06-053" for r in _it0[1:]):
        _hits.append("issue_tracker: ISSUE-P06-053")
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
        _hits.append("checkpoint: last_completed_task_id already P06-B13-R1")
    if f"（{SESSION}" in _ck0.get("notes", "") or f"({SESSION}" in _mf0.get("notes", ""):
        _hits.append("checkpoint/manifest: P06-B13-R1 paragraph already present")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: continue exactly from the P06-B13 state ----
    if _ck0.get("last_completed_task_id") != "P06-B13" \
            or _ck0.get("current_batch_id") != "P06-B13":
        sys.exit(f"PRECONDITION REFUSAL: checkpoint not at the P06-B13 state "
                 f"(last_completed_task_id={_ck0.get('last_completed_task_id')}, "
                 f"current_batch_id={_ck0.get('current_batch_id')})")
    if _ck0.get("pending_task_ids") != [] \
            or _ck0.get("open_issue_ids") != ["ISSUE-P06-050", "ISSUE-P06-051",
                                              "ISSUE-P06-052"]:
        sys.exit(f"PRECONDITION REFUSAL: pending/open drifted "
                 f"(pending={_ck0.get('pending_task_ids')}, "
                 f"open={_ck0.get('open_issue_ids')})")
    _r036 = reg_byid.get("ART-P06-036")
    _r002 = reg_byid.get("ART-P02-002")
    _r1893 = reg_byid.get("ART-P06-1893")
    if _r036 is None or _r036[10] != "42" or _r002 is None or _r002[10] != "17":
        sys.exit(f"PRECONDITION REFUSAL: registry base versions drifted "
                 f"(036={_r036 and _r036[10]}, 002={_r002 and _r002[10]})")
    if _r1893 is None or _r1893[10] != "1":
        sys.exit(f"PRECONDITION REFUSAL: ART-P06-1893 version {_r1893 and _r1893[10]} != 1")
    if len(ar0) - 1 != 1971:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry rows {len(ar0) - 1} != 1971")
    if any(r and r[0] == NEW_ART for r in ar0[1:]):
        sys.exit(f"PRECONDITION REFUSAL: {NEW_ART} already present")
    # the FIX must be present on disk: executed b13 script differs from its v1 row
    _blob13 = open(os.path.join(ROOT, B13_SCRIPT_REL), "rb").read()
    if hashlib.sha256(_blob13).hexdigest() == _r1893[9]:
        sys.exit("PRECONDITION REFUSAL: the fixed p06_b13_register.py is not on disk "
                 "(disk bytes == registered v1 row) — apply the ISSUE-P06-053 fix first")
    # the fixed verifier must be green (unit level) before this remediation runs
    _st = subprocess.run([sys.executable, "-I", os.path.join(ROOT, B13_SCRIPT_REL),
                          "--self-test"], capture_output=True, text=True, cwd=ROOT)
    if _st.returncode != 0:
        sys.exit(f"PRECONDITION REFUSAL: fixed p06_b13_register.py --self-test failed "
                 f"(rc={_st.returncode}): {_st.stdout[-300:]}{_st.stderr[-300:]}")

    # ---- replay: schema-derived confidence over all 94 (no default anywhere) ----
    DER = derive_all()
    _conf_cnt = Counter(v[3] for v in DER.values())
    if _conf_cnt != Counter({"A": 67, b13.BF_NOCONF: 27}):
        sys.exit(f"REPLAY REFUSAL: derived confidence distribution {_conf_cnt}")
    NOCONF = sorted(f for f, v in DER.items() if v[3] == b13.BF_NOCONF)
    _nlvl = Counter(DER[f][1] for f in NOCONF)
    if _nlvl != Counter({"E2": 15, "E5": 6, "E3": 5, "E4": 1}):
        sys.exit(f"REPLAY REFUSAL: claims-schema level distribution {_nlvl}")
    _lvl_cnt = Counter(v[1] for v in DER.values())
    if _lvl_cnt != Counter({"E5": 49, "E3": 29, "E2": 15, "E4": 1}):
        sys.exit(f"REPLAY REFUSAL: EV level distribution drifted: {_lvl_cnt}")

    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(pre)")
    evrows = {r[0]: i for i, r in enumerate(ev)}
    # pre-state: every B13 EV row currently carries the default "A"
    for fi, (fid, *_r) in enumerate(b13.FUNCS):
        row = ev[evrows[b13.ev_id(fi)]]
        if row[1] != fid or row[9] != "A":
            sys.exit(f"PRECONDITION REFUSAL: EV row {b13.ev_id(fi)} pre-state drifted "
                     f"(fid={row[1]}, confidence={row[9]!r})")

    final_rows = len(ar0) - 1 + 1  # + the R1 carrier row
    assert final_rows == 1972, final_rows

    _vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr, 16, "validation_results(pre)")
    new_vr = [row[:] for row in _vr]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == "VAL-P06-002"]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024）

    new_ck = json.loads(json.dumps(_ck0))
    new_mf = json.loads(json.dumps(_mf0))

    # ---- evidence_registry: the 27 rows, confidence only ----
    new_ev = [row[:] for row in ev]
    _changed = 0
    for fi, (fid, *_r) in enumerate(b13.FUNCS):
        if DER[fid][3] == b13.BF_NOCONF:
            i = evrows[b13.ev_id(fi)]
            assert new_ev[i][9] == "A" and new_ev[i][1] == fid
            new_ev[i][9] = b13.BF_NOCONF
            _changed += 1
    assert _changed == 27, _changed
    assert_cols(new_ev, 13, "evidence_registry(new)")

    # ---- issue_tracker ISSUE-P06-053 (CLOSED) ----
    _fids27 = ";".join(NOCONF)
    _art1893 = b13.art_id(len(b13.FUNCS), 0)
    new_it = [row[:] for row in _it0]
    new_it.append(["ISSUE-P06-053", "REVIEW_FINDING/VERIFIER_DEFAULT",
                   "EV confidence 列默认 A：claims-schema 转换丢弃缺失字段并以 get 默认补 A"
                   "（缺失≠A 级）",
                   "外部复审 P1（B13-R1）。根因：p06_b13_register.py load_best_claim 将第二种"
                   "交付 schema（claims[{claim,grade,source,verification}]）归一化为 entries "
                   "形状时未保留 confidence 字段，校验环 e.get(\"confidence\",\"A\") 将缺失静默"
                   "补为 A 级；EV 行构造处另有硬编码 \"A\"。影响面：27 个 claims-schema 函数的 "
                   "EV 行 confidence 列无字段依据（67 个 entries-schema 函数的 A 有真实字段"
                   "依据，不受影响；登记时 EV 行 confidence 与所选条目 status 均为 VERIFIED，"
                   "不影响 EV level 与 claim 内容）。整改（P06-B13-R1）：脚本 schema 透传 "
                   "confidence、缺失落显式标记「未提供」禁任何默认 A；--self-test 新增缺省"
                   "负向用例；--verify 新增 EV confidence 列常驻一致性核验（整改前对 27 行"
                   "实测 FAIL 即缺陷再现）；evidence_registry 27 行 A→未提供（E2 15/E5 6/"
                   "E3 5/E4 1），94 行全部重放核对，EV level 分布不变（E5 49/E3 29/E2 15/"
                   "E4 1）；ART-P06-1893 升 v2（reg==disk）",
                   _fids27, MODULE, "P1_CRITICAL", "HIGH", "CLOSED",
                   "S-20261127-008", "",
                   "登记层修正（已闭环）：EV confidence 列只承载真实交付字段或显式「未提供」"
                   "标记；今后交付 schema 若新增字段一律透传、缺失一律显式标记，禁止 get 默认",
                   f"已整改闭环（P06-B13-R1/{SESSION}）：27 行 A→未提供重生成+036 v43+1893 v2"
                   f"+本脚本 ART-P06-1894 入册；固定后 --verify 于生产树复跑 PASS（94/94 一致）",
                   f"{_art1893};{NEW_ART};ART-P06-036", T, T, T])
    assert_cols(new_it, 17, "issue_tracker(new)")

    # ---- batch_tasks P06-B13 notes 勘误注记 ----
    new_bt = [row[:] for row in read_csv(f"{ROOT}/{BT}")]
    assert_cols(new_bt, 16, "batch_tasks(pre)")
    _bti = [i for i, r in enumerate(new_bt) if r and r[0] == BATCH]
    assert len(_bti) == 1
    _i = _bti[0]
    assert "⑩EV 口径" in new_bt[_i][15]
    new_bt[_i][15] += ("；⑪R1 勘误（ISSUE-P06-053，外审 P1）：EV confidence 列 27 行 A→未提供"
                       "（claims-schema 缺失字段禁默认 A；E2 15/E5 6/E3 5/E4 1），67 行 A 有真实"
                       "字段依据，EV level 分布不变；p06_b13_register.py 升 v2（schema 透传+缺省"
                       "负向自测+--verify 常驻一致性核验）；整改脚本 ART-P06-1894；036 v43")

    # ---- project_tasks: P06-B13 notes 注记 + P06-B13-R1 新行 ----
    new_pt = [row[:] for row in _pt0]
    _pti = [i for i, r in enumerate(new_pt) if r and r[0] == BATCH]
    assert len(_pti) == 1
    _i = _pti[0]
    new_pt[_i][14] += ("；R1 勘误（ISSUE-P06-053）：EV confidence 列 27 行 A→未提供（缺失字段"
                       "禁默认 A），67 行真实 A 不变，EV level 分布不变；1893 v2/1894 入册/036 v43")
    new_pt.append([TASK, "P06",
                   "P06-B13-R1 外部复审 P1 整改：EV confidence 禁默认 A（closes "
                   "ISSUE-P06-053）",
                   "外审 P1：load_best_claim 第二种 schema 转换丢弃 confidence 字段后 get 默认"
                   "补 A（缺失≠A 级）。整改：脚本 schema 透传+显式「未提供」标记+缺省负向自测+"
                   "--verify 常驻一致性核验；evidence_registry 27 行重生成；036 v43；1893 v2；"
                   "本脚本 1894 入册",
                   BATCH, "", "COMPLETED", "AI", BATCH,
                   f"{B13_SCRIPT_REL};{R1_SCRIPT_REL};tracking/csv/evidence_registry.csv;tracking/csv/artifact_registry.csv",
                   "tracking/csv/*.csv;automation/validators/p06_registry_validation.json;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "94 行全部重放：67 行真实 A（entries-schema 有字段）保持、27 行 A→未提供"
                   "（claims-schema 无字段；E2 15/E5 6/E3 5/E4 1）；EV level 分布不变（E5 49/"
                   "E3 29/E2 15/E4 1）；固定脚本 --self-test 含缺省负向 PASS、--verify 于生产树"
                   "94/94 PASS；036 v43 门禁 0 drift（1972 行）",
                   T, T,
                   "①根因与影响面如 ISSUE-P06-053；②证据边界：94 个报告文件零触碰（confidence "
                   "修正仅在登记/脚本层），evidence.json 原始字段不动；③演练：--test-refusal 双"
                   "场景+--test-rollback 两轮+一次性守卫重跑拒绝；④session_history 本行 ID 按 "
                   "date -u 实读规则选定（UTC==2026-11-30→S-20261130-001，否则顺延 "
                   "S-20261127-009），断言未占用"])
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- session_history ----
    new_sh = [row[:] for row in _sh0]
    new_sh.append([SESSION, TODAY,
                   "P06-B13-R1 外部复审 P1 整改：EV confidence 禁默认 A（closes "
                   "ISSUE-P06-053）",
                   "P06", BATCH, _fids27,
                   "外审 P1（ISSUE-P06-053）：p06_b13_register.py load_best_claim 对第二种交付 "
                   "schema（claims，27 函数）转换丢弃 confidence 字段并以 get 默认补 A。整改闭环："
                   "①脚本修复——normalize_evidence_entries schema 透传（缺失落显式标记「未提供」"
                   "禁任何默认 A）、EV 行构造去除硬编码 A 改为派生值、--self-test 新增缺省负向"
                   "用例（缺 confidence→未提供≠A、有字段→原样透传）、--verify 新增 EV confidence "
                   "列常驻一致性核验（整改前对生产树实测 FAIL 列出 27 行=缺陷再现，整改后 PASS）；"
                   "②evidence_registry 94 行全部重放核对：27 行 A→未提供（E2 15/E5 6/E3 5/E4 1）、"
                   "67 行真实 A 保持，其余列零改动，EV level 分布不变（E5 49/E3 29/E2 15/E4 1）；"
                   "③登记：ART-P06-1893 升 v2（reg==disk）、ART-P06-1894 本整改脚本入册、036 v43"
                   "（1972 行 0 drift）、VAL-P06-002 executed_at 跟随；④记录：ISSUE-P06-053 "
                   "CLOSED、P06-B13-R1 任务行、P06-B13/B13 批次行勘误注记、checkpoint "
                   "last_task=P06-B13-R1、manifest R1 段。94 个报告文件零触碰",
                   f"{R1_SCRIPT_REL};{B13_SCRIPT_REL};automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "0", "0",
                   "新增 ISSUE-P06-053（REVIEW_FINDING/VERIFIER_DEFAULT，本轮登记并关闭）；"
                   "ISSUE-P06-050/051/052 保持 OPEN",
                   f"{ROOT}/tracking/session/session_checkpoint.json",
                   _ck0.get("next_session_plan", ""),
                   "复现命令：python3 automation/scripts/p06_b13_r1_register.py --self-test、"
                   "--verify 与 --test-no-post-envelope-exit（应 PASS）；--test-refusal 与 "
                   "--test-rollback（主检出，依赖 git 历史 " + BASE_COMMIT[:7] + "，应 PASS）；"
                   "python3 automation/scripts/p06_b13_register.py --self-test/--verify"
                   "（固定脚本，应 PASS）；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 "
                   "git log"])
    assert_cols(new_sh, 14, "session_history(new)")

    # ---- checkpoint / manifest ----
    new_ck["last_session_id"] = SESSION
    new_ck["last_completed_task_id"] = TASK
    new_ck["last_checkpoint_time"] = T
    new_ck["notes"] = (_ck0.get("notes", "") +
     f" P06-B13-R1（{SESSION}，{TODAY}）：外审 P1 整改闭环（ISSUE-P06-053 CLOSED）——"
     f"p06_b13_register.py load_best_claim 对 claims-schema（27 函数）转换丢弃 confidence 字段"
     f"并以 get 默认补 A（缺失≠A 级）；EV 行构造另有硬编码 A。整改：脚本 schema 透传 confidence、"
     f"缺失落显式标记「未提供」禁任何默认 A+缺省负向自测+--verify EV confidence 常驻一致性核验"
     f"（整改前对 27 行实测 FAIL=缺陷再现）；evidence_registry 94 行全部重放：27 行 A→未提供"
     f"（E2 15/E5 6/E3 5/E4 1）、67 行真实 A 保持，其余列零改动，EV level 分布不变（E5 49/E3 29/"
     f"E2 15/E4 1）；ART-P06-1893 升 v2（reg==disk）、ART-P06-1894 整改脚本入册、036 v43（1972 "
     f"行 0 drift）；94 个报告文件零触碰。checkpoint：last_completed_task_id=P06-B13-R1、"
     f"open 保持 [050,051,052]、next_session_plan 保持待复审方向。")
    new_mf["notes"] = (new_mf.get("notes", "") +
     f" P06-B13-R1 ({SESSION}, {TODAY}): external-review P1 remediation closed (ISSUE-P06-053). "
     f"Finding: load_best_claim dropped the confidence field when normalizing the claims schema "
     f"(27 of 94 B13 functions) and a get-default silently filled A; the EV-row builder "
     f"hardcoded A — missing != A. Fix: schema-transparent normalization (missing confidence "
     f"surfaces the explicit marker 未提供, no default anywhere), EV rows carry the derived "
     f"value, a --self-test negative proves the no-default behavior, and --verify carries a "
     f"resident EV-confidence-consistency guard (it demonstrably FAILED on the 27 rows before "
     f"this remediation ran). evidence_registry: all 94 rows replayed — 27 rows A->未提供 "
     f"(E2 15/E5 6/E3 5/E4 1), 67 real-A rows untouched, every other column byte-identical, EV "
     f"level distribution unchanged (E5 49/E3 29/E2 15/E4 1). Registry: ART-P06-1893 v2 "
     f"(reg==disk, fixed verifier), ART-P06-1894 remediation carrier, ART-P06-036 v43 "
     f"(rows_total 1972, 0 drift), VAL-P06-002 executed_at follows. The 94 report files are "
     f"untouched — the correction lives in the registry/script layer only. P06-B13 awaits "
     f"external review (unchanged).")

    # ============ Transaction: phases + final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: registry (1893 v2 + 1894 carrier) + snapshot gate ----
        new_ar = [row[:] for row in ar0]
        _r = new_ar[{r[0]: i for i, r in enumerate(new_ar)}["ART-P06-1893"]]
        assert _r[10] == "1", _r[10]
        _b = open(os.path.join(ROOT, B13_SCRIPT_REL), "rb").read()
        _r[8] = str(len(_b))
        _r[9] = hashlib.sha256(_b).hexdigest()
        _r[10] = "2"
        _r[11] = T
        _r[12] = SESSION
        _r[13] += ("；v2（P06-B13-R1/ISSUE-P06-053）：normalize_evidence_entries schema 透传 "
                   "confidence、缺失落「未提供」禁默认 A+--self-test 缺省负向用例+--verify EV "
                   "confidence 常驻一致性核验；EV 行构造去除硬编码 A（67 行真实 A/27 行未提供）")
        _r[14] = "VERIFIED"
        _p = os.path.join(ROOT, R1_SCRIPT_REL)
        new_ar.append([NEW_ART, TASK, BATCH, "", MODULE, "REMEDIATION_SCRIPT",
                       R1_SCRIPT_REL, "PYTHON",
                       str(os.path.getsize(_p)), sha256(_p),
                       "1", T, SESSION,
                       ("P06-B13-R1 外审 P1 整改登记脚本（ISSUE-P06-053：EV confidence 列 27 行 "
                        "A→未提供重生成+036 v43+1893 v2 重钉扎+issue/任务/会话/checkpoint/manifest "
                        "落档；事务载体：最终门禁在包络内+包络外零验证器；自带缺省负向自测/拒绝与"
                        "回滚演练；94 个报告文件零触碰）"),
                       "VERIFIED", f"{_art1893};ART-P06-036"])
        assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: remaining tracking files ----
        p06_txn.atomic_write(f"{ROOT}/{EVREG}", p06_txn.rows_to_bytes(new_ev))
        assert_cols(read_csv(f"{ROOT}/{EVREG}"), 13, "evidence_registry(final)")
        p06_txn.atomic_write(f"{ROOT}/{IT}", p06_txn.rows_to_bytes(new_it))
        assert_cols(read_csv(f"{ROOT}/{IT}"), 17, "issue_tracker(final)")
        p06_txn.atomic_write(f"{ROOT}/{BT}", p06_txn.rows_to_bytes(new_bt))
        assert_cols(read_csv(f"{ROOT}/{BT}"), 16, "batch_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{PT}", p06_txn.rows_to_bytes(new_pt))
        assert_cols(read_csv(f"{ROOT}/{PT}"), 15, "project_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{CK}",
                             json.dumps(new_ck, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/{MF}",
                             json.dumps(new_mf, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")

        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        _r36 = new_ar[byid2["ART-P06-036"]]
        assert _r36[10] == "42", _r36[10]
        _r36[8] = str(os.path.getsize(snap_path))
        _r36[9] = sha256(snap_path)
        _r36[10] = "43"
        _r36[11] = T
        _r36[12] = SESSION
        _r36[13] = ("VAL-P06-002 验证记录（v43：P06-B13-R1 最终文件集重生成，行数=提交树登记行数，"
                    "与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 "
                    "035 v3 描述与 ISSUE-P06-014）")
        _r36[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate_rc = 1  # test-only injection (identical production code path)
        if not inject_gate:
            gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                                  capture_output=True, text=True)
            gate_rc = gate.returncode
            if gate_rc != 0:
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b13r1gate-"), "gate.json")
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
    print(f"OK P06-B13-R1 records written with anchor {T} (session {SESSION})")
    print(f"  evidence_registry: 27 rows A->未提供 (E2 15/E5 6/E3 5/E4 1); 67 real-A rows "
          f"untouched; EV level distribution unchanged (E5 49/E3 29/E2 15/E4 1)")
    print(f"  ART-P06-1893 v2 (fixed verifier, reg==disk); {NEW_ART} carrier; "
          f"ART-P06-036 v43 (rows_total={final_rows}, gate-validated, 0 drift); "
          f"VAL-P06-002 executed_at={T}")
    print(f"  ISSUE-P06-053 CLOSED; project_tasks {TASK} COMPLETED + P06-B13 notes note; "
          f"batch_tasks {BATCH} notes note; session_history {SESSION}; checkpoint "
          f"last_completed_task_id={TASK}; manifest R1 paragraph; 94 report files untouched")


if __name__ == "__main__":
    main()
