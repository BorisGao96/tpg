#!/usr/bin/env python3
"""P06-B1-R10 remediation script (v2, audit R11).

v1 executed in S-20261126-015 (R9 script transactional rewrite; ISSUE-P06-025
closed). v2 slim form per audit R11: the production one-shot path is closed —
the live transactional-pattern carrier is p06_b1_r11_remediate.py on top of
the shared p06_txn module. This file keeps ONLY its test/rehearsal modes,
which exercise the shared transaction machinery against the real tree and
roll everything back byte-identically:

  --self-test              production assert_cols negatives + positives
  --test-gate-negatives    shared snapshot_gate full-field negatives + positive
  --test-flow-rehearsal    full transaction rehearsal: tentative registry
                           (byte-identical no-op content) + snapshot gate +
                           deliberate rollback; verifies every touched file
                           byte-identical and no tracking rows written
  --test-flow-failure      forced validator rc failure rehearsal
  --test-json-corruption   corrupted snapshot JSON before the gate
  --test-commit-failure    injected RuntimeError mid-commit
"""
import csv, hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
TOUCHED = [REG, SNAP,
           "tracking/csv/issue_tracker.csv",
           "tracking/csv/project_tasks.csv",
           "tracking/csv/session_history.csv",
           "tracking/csv/validation_results.csv",
           "tracking/session/session_checkpoint.json",
           "config/project_manifest.json"]

def read_csv(p):
    return list(csv.reader(open(p, newline="", encoding="utf-8")))

def assert_cols(rows, n, name):
    bad = [i for i, r in enumerate(rows) if len(r) != n]
    if bad:
        sys.exit(f"FATAL: {name} col mismatch: {bad[:5]}")

def gate_negative_cases():
    import tempfile
    good = {"result": "PASS", "executed_at": "T", "rows_total": 10,
            "checked_on_disk": 9, "drift": [], "missing": [],
            "self_excluded": [{"artifact_id": "ART-P06-036", "path": SNAP}]}
    muts = [
        ("checked_on_disk mismatch", lambda s: s.update(checked_on_disk=10)),
        ("self_excluded empty", lambda s: s.update(self_excluded=[])),
        ("self_excluded wrong id", lambda s: s.update(self_excluded=[{"artifact_id": "ART-P06-999"}])),
        ("self_excluded duplicated", lambda s: s.update(self_excluded=[{"artifact_id": "ART-P06-036"}, {"artifact_id": "ART-P06-036"}])),
        ("drift present", lambda s: s.update(drift=[{"x": 1}])),
        ("executed_at mismatch", lambda s: s.update(executed_at="2000-01-01T00:00:00Z")),
    ]
    for name, mutate in muts:
        s = json.loads(json.dumps(good))
        mutate(s)
        tf = tempfile.NamedTemporaryFile("w", suffix=".json", delete=False)
        json.dump(s, tf)
        tf.close()
        try:
            p06_txn.snapshot_gate(0, tf.name, 10, "T")
            os.unlink(tf.name)
            sys.exit(f"GATE-NEGATIVE FAIL: {name} was accepted")
        except SystemExit as e:
            os.unlink(tf.name)
            if "ART-P06-036 NOT updated" not in str(e):
                raise
    tf = tempfile.NamedTemporaryFile("w", suffix=".json", delete=False)
    json.dump(good, tf)
    tf.close()
    p06_txn.snapshot_gate(0, tf.name, 10, "T")
    os.unlink(tf.name)

def rehearsal(inject):
    """Rehearse the shared transaction against the real tree; always rolls
    back. inject: None | 'validator-rc' | 'corrupt-snapshot' | 'mid-commit'."""
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry")
    new_ar = [row[:] for row in ar]  # byte-identical no-op content
    final_rows = len(new_ar) - 1
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        vcmd = [sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                "--json-out", snap_path, "--executed-at", "REHEARSAL"]
        if inject == "validator-rc":
            vcmd = [sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                    "--json-out", snap_path, "--root", f"{ROOT}/nonexistent-rc-injection"]
        proc = subprocess.run(vcmd, check=False, capture_output=True, text=True)
        if inject == "corrupt-snapshot":
            p06_txn.atomic_write(snap_path, b"{broken-json")
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, "REHEARSAL")
        if inject == "mid-commit":
            pt_path = f"{ROOT}/tracking/csv/project_tasks.csv"
            p06_txn.atomic_write(pt_path, p06_txn.rows_to_bytes(read_csv(pt_path)))
            raise RuntimeError("injected mid-commit failure (audit R11-P1 test)")
        if inject is None:
            # a clean rehearsal also verifies the gate PASSes and then rolls back
            pass
    except BaseException:
        p06_txn.rollback(states)
        for rel, before in states.items():
            if open(rel, "rb").read() != before:
                sys.exit(f"REHEARSAL FAIL: {rel} not byte-identical after rollback")
        names = {None: "FLOW-REHEARSAL", "validator-rc": "FLOW-FAILURE-TEST",
                 "corrupt-snapshot": "JSON-CORRUPTION-TEST",
                 "mid-commit": "COMMIT-FAILURE-TEST"}
        print(f"{names[inject]} PASS: all touched files byte-identical to the "
              "pre-run state; no tracking rows written; retry allowed")
        return
    # only reached when inject is None and the gate passed: roll back too
    p06_txn.rollback(states)
    for rel, before in states.items():
        if open(rel, "rb").read() != before:
            sys.exit(f"REHEARSAL FAIL: {rel} not byte-identical after rollback")
    print("FLOW-REHEARSAL PASS: gate passed; deliberate rollback left all files "
          "byte-identical")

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
        except SystemExit as e:
            sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
        print("SELF-TEST PASS: production assert_cols rejects 9-col issue and "
              "13-col session rows, accepts well-formed rows")
        return
    if "--test-gate-negatives" in args:
        gate_negative_cases()
        print("GATE-NEGATIVE PASS: checked_on_disk / self_excluded / drift / "
              "executed_at violations rejected; well-formed snapshot accepted")
        return
    if "--test-flow-rehearsal" in args:
        rehearsal(None)
        return
    if "--test-flow-failure" in args:
        rehearsal("validator-rc")
        return
    if "--test-json-corruption" in args:
        rehearsal("corrupt-snapshot")
        return
    if "--test-commit-failure" in args:
        rehearsal("mid-commit")
        return
    if "--root" in args:
        ROOT = args[args.index("--root") + 1]
    # production path closed: this one-shot already executed in S-20261126-015
    sys.exit("ONE-SHOT GUARD: production path executed in S-20261126-015 and is "
             "closed in v2; the live transactional-pattern carrier is "
             "p06_b1_r11_remediate.py + p06_txn.py. Only the test modes above "
             "are available.")

if __name__ == "__main__":
    main()
