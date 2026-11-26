#!/usr/bin/env python3
"""VAL-P06-002: repo-wide artifact-registry drift validator.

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

Usage: p06_validate_registry.py [--json-out PATH] [--executed-at ISO8601Z] [--root DIR]
Exit code 0 iff every checked file exists and matches its registration.
Note: --json-out writes a point-in-time run record; it is NOT byte-reproducible
across runs once the registry row count changes (self-referential scan).
"""
import csv, hashlib, json, os, subprocess, sys
from pathlib import Path

VALIDATION_ID = "VAL-P06-002"

def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()

def main():
    executed_at = subprocess.run(["date", "-u", "+%Y-%m-%dT%H:%M:%SZ"],
                                 capture_output=True, text=True).stdout.strip()
    args = sys.argv[1:]
    root = str(Path(__file__).resolve().parents[2])  # any checkout location
    if "--root" in args:
        root = args[args.index("--root") + 1]
    if "--executed-at" in args:
        executed_at = args[args.index("--executed-at") + 1]
    json_out = None
    if "--json-out" in args:
        json_out = args[args.index("--json-out") + 1]
    reg = os.path.join(root, "tracking/csv/artifact_registry.csv")
    if not os.path.exists(reg):
        sys.exit(f"FATAL: artifact_registry not found under root {root}")

    rows = list(csv.reader(open(reg, newline="", encoding="utf-8")))
    self_exclude_rel = os.path.relpath(json_out, root) if json_out else None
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
    ok = not drift and not missing
    out = {
        "validation_id": VALIDATION_ID,
        "binary_id": "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd",
        "root_used": root,
        "scope": "all artifact_registry rows vs on-disk files (repo-wide, not only C7 pins); the --json-out snapshot row is self-excluded (VAL-P06-002 semantics, ISSUE-P06-014)",
        "rows_total": len(rows) - 1,
        "checked_on_disk": checked,
        "self_excluded": self_excluded,
        "drift": drift,
        "missing": missing,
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
                   "audit rule for check-semantics changes (ISSUE-P06-014)."),
        "executed_at": executed_at,
    }
    print(json.dumps({"result": out["result"], "id": VALIDATION_ID, "root": root,
                      "rows": len(rows) - 1, "checked": checked,
                      "self_excluded": len(self_excluded),
                      "drift": len(drift), "missing": len(missing)}))
    if json_out:
        with open(json_out, "w", encoding="utf-8") as f:
            json.dump(out, f, ensure_ascii=False, indent=1)
            f.write("\n")
    sys.exit(0 if ok else 1)

if __name__ == "__main__":
    main()
