#!/usr/bin/env python3
"""Shared transaction helpers for P06 remediation scripts (created R11).

- snapshot_gate(): full field validation of a freshly generated registry
  validation snapshot (VAL-P06-002 JSON) — rc, result, executed_at,
  rows_total, checked_on_disk == rows_total-1, drift/missing empty, and
  self_excluded exactly [ART-P06-036]. Any violation exits FATAL before the
  ART-P06-036 registration is updated (audit R11-P2).
- atomic_write(): temp-file write + os.replace, so a torn write can never
  leave a half-truncated tracking file (audit R11-P1).
- save_states()/rollback(): byte-level save and verified restore of every
  file a transaction may touch; rollback() re-verifies each file after
  restore and hard-fails if any byte differs (audit R11-P1).
"""
import hashlib, json, os, sys

def sha256_bytes(b):
    return hashlib.sha256(b).hexdigest()

def atomic_write(path, data):
    if isinstance(data, str):
        data = data.encode("utf-8")
    tmp = path + ".rtmp"
    with open(tmp, "wb") as f:
        f.write(data)
        f.flush()
        os.fsync(f.fileno())
    os.replace(tmp, path)

def rows_to_bytes(rows):
    import csv, io
    buf = io.StringIO()
    csv.writer(buf, lineterminator="\n").writerows(rows)
    return buf.getvalue().encode("utf-8")

def save_states(paths):
    return {p: open(p, "rb").read() for p in paths}

def rollback(states):
    """Restore every saved file atomically, then re-verify byte-identity.
    Hard-fails (without masking the original error) if any restore differs."""
    bad = []
    for p, b in states.items():
        atomic_write(p, b)
    for p, b in states.items():
        if open(p, "rb").read() != b:
            bad.append(p)
    if bad:
        sys.exit(f"FATAL: rollback verification failed for {bad}; manual recovery required")

def snapshot_gate(rc, snap_path, rows_total, T, expect_id="ART-P06-036"):
    """Full-field gate: abort via sys.exit (FATAL, ART-P06-036 NOT updated)
    unless the freshly generated snapshot is a PASS record of THIS run for
    the current registry size, with exactly one self-excluded snapshot row."""
    if rc != 0:
        sys.exit(f"FATAL: snapshot generation failed (rc={rc}); ART-P06-036 NOT updated")
    try:
        snap = json.load(open(snap_path, encoding="utf-8"))
    except (json.JSONDecodeError, UnicodeDecodeError) as e:
        sys.exit(f"FATAL: snapshot JSON corrupt ({e}); ART-P06-036 NOT updated")
    checks = [
        (snap.get("result") == "PASS", f"result is not PASS ({snap.get('result')!r})"),
        (snap.get("executed_at") == T, f"executed_at {snap.get('executed_at')!r} != anchor {T!r}"),
        (snap.get("rows_total") == rows_total, f"rows_total {snap.get('rows_total')!r} != {rows_total}"),
        (snap.get("checked_on_disk") == rows_total - 1,
         f"checked_on_disk {snap.get('checked_on_disk')!r} != rows_total-1 ({rows_total - 1})"),
        (snap.get("drift") == [] and snap.get("missing") == [],
         f"drift/missing present ({snap.get('drift')!r}/{snap.get('missing')!r})"),
    ]
    se = snap.get("self_excluded")
    se_ok = (isinstance(se, list) and len(se) == 1 and isinstance(se[0], dict)
             and se[0].get("artifact_id") == expect_id)
    checks.append((se_ok, f"self_excluded must be exactly one {expect_id} entry (got {se!r})"))
    for ok, msg in checks:
        if not ok:
            sys.exit(f"FATAL: snapshot {msg}; ART-P06-036 NOT updated")
    return snap
