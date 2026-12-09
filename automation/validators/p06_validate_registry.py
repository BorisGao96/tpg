#!/usr/bin/env python3
"""VAL-P06-003: repo-wide artifact-registry drift validator.

For EVERY artifact_registry row, verifies the on-disk file's sha256 and size
match the registered values. Closes the drift class that previously required
per-finding audits (ART-P05-010 R13-R15, ART-P02-002/ART-P04-015 in P06-B1-R2).

Repo root is located from this script's own path (automation/validators/ is
two levels below the root), so the validator runs from any checkout location;
--root overrides for out-of-tree use. Portability proven in P06-B1-R3
(ISSUE-P06-009): PASS from a pristine git-archive checkout at a different
path and via --root from the primary checkout.

VAL-P06-002 (v3, P06-B1-R5): when --json-out writes the run record, that
record's own registry row is excluded from the drift check — the snapshot is
the RECORD of the scan, not a scanned artifact; including it made every
snapshot generation self-drift (regenerate -> registered sha goes stale) and
stalled the R4 snapshot at its R3 state (ISSUE-P06-014). Check-semantics
change, so the validation record id is bumped per the R15 audit rule; the
stdout gate mode checks ALL rows including the snapshot row.

VAL-P06-003 (v4, P07-B40 W2-R5M remediation): artifact_id uniqueness check
across all registry rows + --self-test negative scenario (a duplicated id
with zero drift/missing must FAIL; ISSUE-P07-008 — four W1 ids were
double-booked and every prior scan passed because uniqueness was never
checked). Check-semantics change, id bumped per the R15 audit rule.

R5N review follow-up (P07-B40, S-20261210-003): --self-test deepened from
in-process scan() assertion to PRODUCTION-GATE subprocess form — duplicated
id must yield result=FAIL with non-zero exit code, plus a clean-twin
positive control expecting PASS with exit 0. Gate check semantics
unchanged, validation record id stays VAL-P06-003.

Usage: p06_validate_registry.py [--json-out PATH] [--executed-at ISO8601Z] [--root DIR] [--self-test]
Exit code 0 iff every checked file exists, matches its registration, and all
artifact_ids are unique. --self-test runs the hermetic negative scenario and
ignores the repo registry.
Note: --json-out writes a point-in-time run record; it is NOT byte-reproducible
across runs once the registry row count changes (self-referential scan).
"""
import csv, hashlib, json, os, subprocess, sys, tempfile
from pathlib import Path

VALIDATION_ID = "VAL-P06-003"

def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()

def scan(root, self_exclude_rel=None):
    """Full registry scan: drift + missing + artifact_id uniqueness."""
    reg = os.path.join(root, "tracking/csv/artifact_registry.csv")
    if not os.path.exists(reg):
        sys.exit(f"FATAL: artifact_registry not found under root {root}")
    rows = list(csv.reader(open(reg, newline="", encoding="utf-8")))
    id_counts = {}
    for r in rows[1:]:
        id_counts[r[0]] = id_counts.get(r[0], 0) + 1
    duplicates = sorted(a for a, n in id_counts.items() if n > 1)
    drift, missing, self_excluded = [], [], []
    checked = 0
    for r in rows[1:]:
        aid, path, reg_size, reg_sha = r[0], r[6], r[8], r[9]
        if self_exclude_rel and path == self_exclude_rel:
            self_excluded.append({"artifact_id": aid, "path": path,
                                  "reason": "snapshot is the record of this scan, not a scanned artifact"})
            continue
        p = os.path.join(root, path)
        if not os.path.exists(p):
            missing.append({"artifact_id": aid, "path": path})
            continue
        checked += 1
        d_sha = sha256(p)
        d_size = os.path.getsize(p)
        if d_sha != reg_sha or str(d_size) != reg_size:
            drift.append({"artifact_id": aid, "path": path,
                          "registered": {"size": int(reg_size), "sha256": reg_sha},
                          "disk": {"size": d_size, "sha256": d_sha}})
    return rows, checked, self_excluded, drift, missing, duplicates

def self_test():
    """Hermetic gate-level scenarios, each running the PRODUCTION gate as a
    subprocess on this script (real main(), real exit-code semantics):

    negative — duplicated artifact_id (zero drift/missing) must FAIL with a
    non-zero exit code (R5N review: the v4 self-test only called scan()
    directly and never exercised the gate's FAIL path);
    positive — the clean twin registry must PASS with exit 0."""
    tmp = tempfile.mkdtemp(prefix="p06_selftest_")
    try:
        os.makedirs(os.path.join(tmp, "tracking", "csv"))
        payload = os.path.join(tmp, "payload.txt")
        with open(payload, "wb") as f:
            f.write(b"self-test payload")
        sha = sha256(payload)
        size = str(os.path.getsize(payload))
        reg = os.path.join(tmp, "tracking", "csv", "artifact_registry.csv")
        hdr = ("artifact_id,task_id,batch_id,function_id,module_id,artifact_type,file_path,"
               "file_format,file_size,sha256,version,created_at,created_by,description,"
               "verification_status,related_artifact_ids")
        row = "{aid},T,T,,,SOURCE_CODE,{p},TXT,{s},{h},1,2026-12-10T00:00:00Z,T,S,OK,,\n"

        def run_gate(ids):
            with open(reg, "w", encoding="utf-8", newline="") as f:
                f.write(hdr + "\n")
                for aid in ids:
                    f.write(row.format(aid=aid, p=payload, s=size, h=sha))
            return subprocess.run([sys.executable, os.path.abspath(__file__),
                                   "--root", tmp],
                                  capture_output=True, text=True)

        def gate_verdict(proc):
            line = proc.stdout.strip().splitlines()[-1] if proc.stdout.strip() else "{}"
            verdict = json.loads(line)
            return proc.returncode, verdict

        rc_neg, neg = gate_verdict(run_gate(["GOOD-1", "DUP-A", "DUP-A"]))
        neg_ok = (rc_neg != 0 and neg.get("result") == "FAIL"
                  and neg.get("dup_ids") == 1 and neg.get("drift") == 0
                  and neg.get("missing") == 0 and neg.get("checked") == 3)
        rc_pos, pos = gate_verdict(run_gate(["GOOD-1", "GOOD-2", "GOOD-3"]))
        pos_ok = (rc_pos == 0 and pos.get("result") == "PASS"
                  and pos.get("dup_ids") == 0 and pos.get("checked") == 3)
        ok = neg_ok and pos_ok
        print(json.dumps({
            "self_test": "PASS" if ok else "FAIL",
            "negative": {"gate_result": neg.get("result"), "exit_code": rc_neg,
                         "dup_ids": neg.get("dup_ids"), "drift": neg.get("drift"),
                         "missing": neg.get("missing"),
                         "expect": "FAIL non-zero (duplicated artifact_id rejected by production gate)"},
            "positive": {"gate_result": pos.get("result"), "exit_code": rc_pos,
                         "dup_ids": pos.get("dup_ids"),
                         "expect": "PASS exit 0 (clean twin registry)"},
        }))
        return ok
    finally:
        import shutil
        shutil.rmtree(tmp, ignore_errors=True)

def main():
    executed_at = subprocess.run(["date", "-u", "+%Y-%m-%dT%H:%M:%SZ"],
                                 capture_output=True, text=True).stdout.strip()
    args = sys.argv[1:]
    if "--self-test" in args:
        sys.exit(0 if self_test() else 1)
    root = str(Path(__file__).resolve().parents[2])  # any checkout location
    if "--root" in args:
        root = args[args.index("--root") + 1]
    if "--executed-at" in args:
        executed_at = args[args.index("--executed-at") + 1]
    json_out = None
    if "--json-out" in args:
        json_out = args[args.index("--json-out") + 1]
    self_exclude_rel = os.path.relpath(json_out, root) if json_out else None
    rows, checked, self_excluded, drift, missing, duplicates = scan(root, self_exclude_rel)
    ok = not drift and not missing and not duplicates
    out = {
        "validation_id": VALIDATION_ID,
        "binary_id": "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd",
        "root_used": root,
        "scope": "all artifact_registry rows vs on-disk files (repo-wide, not only C7 pins) + artifact_id uniqueness; the --json-out snapshot row is self-excluded (VAL-P06-002 semantics, ISSUE-P06-014); uniqueness added in VAL-P06-003 (ISSUE-P07-008)",
        "rows_total": len(rows) - 1,
        "checked_on_disk": checked,
        "self_excluded": self_excluded,
        "drift": drift,
        "missing": missing,
        "duplicate_artifact_ids": duplicates,
        "result": "PASS" if ok else "FAIL",
        "origin": ("VAL-P06-001 created in P06-B1-R2 (S-20261126-007) after the audit round found "
                   "ART-P02-002 drift and a systematic scan additionally found "
                   "ART-P04-015 drift; makes this class machine-checked repo-wide. "
                   "v2 (P06-B1-R3, S-20261126-008): repo root now derived from the "
                   "script's own path (was hardcoded to one machine's directory); "
                   "portability verified from a pristine checkout copy at a different "
                   "path and via --root (ISSUE-P06-009). "
                   "v3 -> VAL-P06-002 (P06-B1-R5, S-20261126-010): snapshot row "
                   "self-exclusion when --json-out is used; id bumped per the R15 "
                   "audit rule for check-semantics changes (ISSUE-P06-014). "
                   "v4 -> VAL-P06-003 (P07-B40 W2-R5M remediation, S-20261210-002): "
                   "artifact_id uniqueness check + --self-test negative scenario; "
                   "ISSUE-P07-008 (W1 rows ART-P07-0104..0107 double-booked, "
                   "undetected for two rounds; stub rows renumbered to 0137..0140)."),
        "executed_at": executed_at,
    }
    print(json.dumps({"result": out["result"], "id": VALIDATION_ID, "root": root,
                      "rows": len(rows) - 1, "checked": checked,
                      "self_excluded": len(self_excluded),
                      "drift": len(drift), "missing": len(missing),
                      "dup_ids": len(duplicates)}))
    if json_out:
        with open(json_out, "w", encoding="utf-8") as f:
            json.dump(out, f, ensure_ascii=False, indent=1)
            f.write("\n")
    sys.exit(0 if ok else 1)

if __name__ == "__main__":
    main()
