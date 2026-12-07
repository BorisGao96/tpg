#!/usr/bin/env python3
"""Shared P07 registration helpers (ART-P07-0048; ISSUE-P07-001 solution (b)).

Extracted from the R3Z round script's real re-use surface (NOT a copy shell):
the r3z-round semantics are preserved function-for-function, with the round
globals (ROOT/SESSION) turned into explicit parameters so any round script can
import the module. Landed by the R4A round (S-20261207-036); the r4a script
already imports it, and from R4B every new registration script imports THIS
module instead of copying the historical carriers. The historical carrier
sources 0036..0047 stay byte-frozen at their own registration terminals — the
per-round full re-pin maintenance mode is terminated per the ISSUE-P07-001
resolution; registry integrity is carried by the bare validator's reg==disk
full-table pin.

Surface:
  io/csv          sha256 / read_csv / write_csv / assert_cols / iso_ok /
                  dump_json_nl
  sec.12 scan     CRED_RE / cred_shape_hits / scan_cred_fields /
                  scan_new_files / scan_new_record_texts
  needle patcher  apply_patches (unique-match; spent/missing/ambiguous ->
                  PATCHER REFUSAL, identical to the r3z table-driven shape) /
                  ast_undefined_names
  registry        bump_in_place_row (in-place version bump: size/sha recomputed
                  from the new bytes; want_pre_v / path / suffix-spent guards) /
                  build_registry_row / append_registry_row
  tracking plane  find_row (exactly-one) / append_note (BT/PT in+endswith) /
                  update_fields / append_row / checkpoint_update /
                  manifest_update
  zero-touch      save_states / rollback (p06_txn re-exports) /
                  assert_zero_touch
  txn re-exports  atomic_write / rows_to_bytes / save_states / rollback /
                  snapshot_gate

The module is a library plus a SYNTHETIC --self-test (positive/negative on
synthetic inputs only; no live-state dependency, runnable at any time):

Usage: p07_register_common.py --self-test
"""
import ast as _ast
import builtins as _builtins
import csv, hashlib, json, os, re, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

# ---- txn primitives re-exported: a round script imports one module ----
atomic_write = p06_txn.atomic_write
rows_to_bytes = p06_txn.rows_to_bytes
save_states = p06_txn.save_states
rollback = p06_txn.rollback
snapshot_gate = p06_txn.snapshot_gate


# ------------------------------- io/csv ---------------------------------------

def sha256(path):
    return hashlib.sha256(open(path, "rb").read()).hexdigest()


def read_csv(p):
    return list(csv.reader(open(p, newline="", encoding="utf-8")))


def write_csv(path, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)


def assert_cols(rows, n, name):
    for r in rows:
        if len(r) != n:
            sys.exit(f"FATAL: {name}: col mismatch (expected {n}, got {len(r)})")


def iso_ok(t):
    return bool(re.fullmatch(r"\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}Z", t))


def dump_json_nl(obj):
    return json.dumps(obj, ensure_ascii=False, indent=2).encode() + b"\n"


# ---------------------------- sec.12 credential scan --------------------------

CRED_RE = re.compile(r"sk-[A-Za-z0-9_-]{6,}")
CRED_PREFIX_RE = re.compile(r"(?i)\b(?:ak|sk)_[A-Za-z0-9]{12,}")
CRED_DATASET_RE = re.compile(r"(?i)\bdataset-[A-Za-z0-9][A-Za-z0-9_-]{11,}")
CRED_RUN_RE = re.compile(r"[A-Za-z0-9]{24,}")
LOWERCASE_HEX_RE = re.compile(r"[0-9a-f]+")


def cred_shape_hits(text, extra_exclude=()):
    out = []
    for m in CRED_PREFIX_RE.finditer(text):
        out.append(m.group(0))
    for m in CRED_DATASET_RE.finditer(text):
        out.append(m.group(0))
    for m in CRED_RUN_RE.finditer(text):
        v = m.group(0)
        if v in extra_exclude:
            continue
        if any(v in h for h in out):
            continue
        has_d = any(ch.isdigit() for ch in v)
        has_u = any(ch.isupper() for ch in v)
        if has_d and has_u and any(ch.islower() for ch in v):
            out.append(v)
        elif has_d and not has_u and not LOWERCASE_HEX_RE.fullmatch(v):
            out.append(v)
    return out


def scan_cred_fields(row, tag):
    for j, v in enumerate(row):
        if CRED_RE.search(v):
            sys.exit(f"FATAL: {tag} col {j}: credential-body pattern present (AGENTS §12)")
        tb = cred_shape_hits(v)
        if tb:
            sys.exit(f"FATAL: {tag} col {j}: token-shaped body present (len {len(tb[0])}, AGENTS §12)")


def scan_new_files(tag, files, extra_exclude=()):
    """AGENTS sec.12 guard over the round's changed face; `files` are
    absolute paths (the round script passes its own __file__ explicitly)."""
    for p in files:
        text = open(p, encoding="utf-8", errors="replace").read()
        if CRED_RE.search(text):
            sys.exit(f"FATAL: {tag}: sk- credential body present in {p} (AGENTS §12)")
        tb = cred_shape_hits(text, extra_exclude=extra_exclude)
        if tb:
            sys.exit(f"FATAL: {tag}: {len(tb)} credential-shaped body(ies) in {p} "
                     f"(first len {len(tb[0])}, AGENTS §12)")


def scan_new_record_texts(*texts):
    for t in texts:
        if CRED_RE.search(t) or cred_shape_hits(t):
            sys.exit("FATAL: new record text fails the §12 credential scan "
                     f"(head {t[:80]!r})")


# -------------------- the generic deterministic patcher -----------------------

def apply_patches(src, patches, tag):
    """Each needle must occur EXACTLY ONCE in the current text; spent (0),
    missing (0) or ambiguous (>=2) -> PATCHER REFUSAL — the refusal semantics
    identical to the historical _sub1 and the r3z table-driven patcher.
    Sequential application; the caller dry-runs each table twice (once ->
    changed, twice -> REFUSAL)."""
    out = src
    for i, (old, new) in enumerate(patches):
        n = out.count(old)
        if n != 1:
            sys.exit(f"PATCHER REFUSAL: {tag}[{i}]: needle occurs {n} times "
                     f"(expected exactly 1): {old[:90]!r}")
        out = out.replace(old, new, 1)
    return out


def ast_undefined_names(src, label):
    tree = _ast.parse(src)
    bound = set()
    for node in _ast.walk(tree):
        if isinstance(node, _ast.Name):
            if isinstance(node.ctx, (_ast.Store, _ast.Del)):
                bound.add(node.id)
        elif isinstance(node, (_ast.FunctionDef, _ast.AsyncFunctionDef, _ast.ClassDef)):
            bound.add(node.name)
        elif isinstance(node, _ast.arg):
            bound.add(node.arg)
        elif isinstance(node, _ast.Import):
            for a in node.names:
                bound.add((a.asname or a.name).split(".")[0])
        elif isinstance(node, _ast.ImportFrom):
            for a in node.names:
                bound.add(a.asname or a.name)
        elif isinstance(node, _ast.ExceptHandler) and node.name:
            bound.add(node.name)
        elif isinstance(node, (_ast.Global, _ast.Nonlocal)):
            bound.update(node.names)
        elif isinstance(node, _ast.comprehension):
            for t in _ast.walk(node.target):
                if isinstance(t, _ast.Name):
                    bound.add(t.id)
    missing = sorted({n.id for n in _ast.walk(tree)
                      if isinstance(n, _ast.Name)
                      and isinstance(n.ctx, _ast.Load)
                      and n.id not in bound
                      and not hasattr(_builtins, n.id)
                      and n.id not in ("__file__", "__name__", "__doc__")})
    if missing:
        sys.exit(f"AST NAME CHECK FAIL: {label}: undefined name(s) {missing}")


# --------------------------- registry row operations --------------------------

def bump_in_place_row(rows, aid, rel, T, blob_new, suffix, want_pre_v,
                      session, tag="bump"):
    """Re-pin a registry row IN PLACE: version +1 from the new bytes, size and
    sha256 recomputed from blob_new, the suffix appended to the description.
    Refuses unless the version is still want_pre_v (target spent), the path
    matches, the id is unique, and the suffix is not already present."""
    out = [r[:] for r in rows]
    idx = [i for i, rr in enumerate(out[1:], 1) if rr and rr[0] == aid]
    if len(idx) != 1:
        sys.exit(f"FATAL: {tag}: {aid} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[6] != rel:
        sys.exit(f"PRE-WRITE REFUSAL: {tag}: {aid} path drifted ({r[6]!r})")
    if r[10] != want_pre_v:
        sys.exit(f"PRE-WRITE REFUSAL: {tag}: {aid} version {r[10]!r} != "
                 f"{want_pre_v!r} (target spent)")
    if (r[13] or "").endswith(suffix):
        sys.exit(f"PRE-WRITE REFUSAL: {tag}: {aid} already carries the {tag} suffix")
    r[8] = str(len(blob_new.encode("utf-8")))
    r[9] = hashlib.sha256(blob_new.encode("utf-8")).hexdigest()
    r[10] = str(int(r[10]) + 1)
    r[11] = T
    r[12] = session
    r[13] = r[13] + suffix
    return out


def build_registry_row(aid, task, batch, atype, rel, blob_path, desc, T,
                       session, verification="VERIFIED", related=""):
    """A fresh registry row pinning the CURRENT bytes at blob_path (size/sha
    computed, not asserted — the caller preconditions pin the pre-state)."""
    return [aid, task, batch, "", "", atype, rel, "PYTHON",
            str(os.path.getsize(blob_path)), sha256(blob_path), "1", T,
            session, desc, verification, related]


def append_registry_row(rows, row, tag="append"):
    """Append a registry row; refuses a duplicate artifact id."""
    if any(r and r[0] == row[0] for r in rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: {tag}: {row[0]} already present")
    return rows + [row[:]]


# -------------------------- tracking-plane updaters ---------------------------

def find_row(rows, key_col, key, tag):
    idx = [i for i, r in enumerate(rows[1:], 1) if r and r[key_col] == key]
    if len(idx) != 1:
        sys.exit(f"FATAL: {tag}: rows with key {key!r} at col {key_col}: "
                 f"{len(idx)} != 1")
    return idx[0]


def append_note(rows, key_col, note_col, key, note, want_pre_tail=None,
                tag="note"):
    """THE BT/PT note-append entry: the 'in' guard refuses a note already
    present (target spent); the 'endswith' guard refuses unless the pre-round
    note tail matches want_pre_tail (append-only design). Other fields of the
    row are untouched."""
    out = [r[:] for r in rows]
    i = find_row(out, key_col, key, tag)
    r = out[i]
    if note in (r[note_col] or ""):
        sys.exit(f"PRE-WRITE REFUSAL: {tag}: {key} already carries the note "
                 f"(head {note[:60]!r})")
    if want_pre_tail is not None and not (r[note_col] or "").endswith(want_pre_tail):
        sys.exit(f"PRE-WRITE REFUSAL: {tag}: {key} note tail drifted "
                 f"(want endswith {want_pre_tail[-60:]!r})")
    r[note_col] = (r[note_col] or "") + note
    return out


def update_fields(rows, key_col, key, updates, want_cols=None, tag="update"):
    """Generic row-field update (the IT status/resolution entry): want_cols
    pins the pre-state; an update whose target column already equals the new
    value is refused (no-op = target spent)."""
    out = [r[:] for r in rows]
    i = find_row(out, key_col, key, tag)
    r = out[i]
    for col, want in (want_cols or {}).items():
        if r[col] != want:
            sys.exit(f"PRE-WRITE REFUSAL: {tag}: {key} col {col} "
                     f"{r[col]!r} != {want!r} (pre-state drifted)")
    for col, val in updates.items():
        if r[col] == val:
            sys.exit(f"PRE-WRITE REFUSAL: {tag}: {key} col {col} already "
                     f"{val!r} (target spent)")
    for col, val in updates.items():
        r[col] = val
    return out


def append_row(rows, row, want_tail_id=None, tag="append"):
    """Generic data-row append (SH/VR/BT/PT): refuses a duplicate col-0 id and
    a drifted tail (want_tail_id pins the pre-round last row)."""
    if any(r and r[0] == row[0] for r in rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: {tag}: {row[0]} already present "
                 "(target spent)")
    if want_tail_id is not None \
            and (not rows or not rows[-1] or rows[-1][0] != want_tail_id):
        sys.exit(f"PRE-WRITE REFUSAL: {tag}: tail "
                 f"{(rows[-1][0] if rows and rows[-1] else None)!r} != "
                 f"{want_tail_id!r}")
    return rows + [row[:]]


def checkpoint_update(ck, updates, want=None, notes_append=None,
                      notes_spent_marker=None, notes_guard_prefix=None,
                      open_issue_add=(), open_issue_remove=(), tag="ck"):
    """THE checkpoint entry: `want` pins pre-round field values; updates
    writes new ones; notes_append appends (spent-marker + history-guard);
    open_issue_ids gains/loses ids with in/not-in guards."""
    for k, v in (want or {}).items():
        if ck.get(k) != v:
            sys.exit(f"PRE-WRITE REFUSAL: {tag}: {k} {ck.get(k)!r} != {v!r} "
                     "(pre-state drifted)")
    notes = ck.get("notes", "")
    if notes_spent_marker and notes_spent_marker in notes:
        sys.exit(f"PRE-WRITE REFUSAL: {tag}: checkpoint paragraph already "
                 f"present ({notes_spent_marker[:60]!r})")
    if notes_guard_prefix and notes_guard_prefix not in notes:
        sys.exit(f"PRE-WRITE REFUSAL: {tag}: checkpoint history paragraph "
                 f"missing ({notes_guard_prefix[:60]!r})")
    ids = list(ck.get("open_issue_ids") or [])
    for i in open_issue_add:
        if i in ids:
            sys.exit(f"PRE-WRITE REFUSAL: {tag}: open_issue_ids already lists {i}")
        ids.append(i)
    for i in open_issue_remove:
        if i not in ids:
            sys.exit(f"PRE-WRITE REFUSAL: {tag}: open_issue_ids does not "
                     f"list {i}")
        ids.remove(i)
    new_c = dict(ck)
    new_c.update(updates)
    if open_issue_add or open_issue_remove:
        new_c["open_issue_ids"] = ids
    if notes_append:
        new_c["notes"] = notes + notes_append
    return new_c


def manifest_update(mf, notes_append, notes_spent_marker,
                    notes_guard_prefix=None, status_expect=None,
                    binary_id_expect=None, tag="mf"):
    """THE manifest entry: the status field is NEVER written (refused unless
    it equals status_expect); the notes gain exactly one appended paragraph."""
    if status_expect is not None and mf.get("status") != status_expect:
        sys.exit(f"PRE-WRITE REFUSAL: {tag}: manifest status "
                 f"{mf.get('status')!r} != {status_expect!r} (must stay)")
    if binary_id_expect is not None and mf.get("binary_id") != binary_id_expect:
        sys.exit(f"PRE-WRITE REFUSAL: {tag}: manifest binary_id drift")
    notes = mf.get("notes", "")
    if notes_spent_marker and notes_spent_marker in notes:
        sys.exit(f"PRE-WRITE REFUSAL: {tag}: manifest paragraph already present")
    if notes_guard_prefix and notes_guard_prefix not in notes:
        sys.exit(f"PRE-WRITE REFUSAL: {tag}: manifest history paragraph missing")
    new_m = dict(mf)
    new_m["notes"] = notes + notes_append
    return new_m


# -------------------------------- zero-touch ----------------------------------

def assert_zero_touch(states, paths, tag="zero-touch"):
    """Assert every path in `paths` is byte-identical to its saved state
    (states keys are the same absolute paths). A path missing from states is
    itself a FATAL — asserting an unsaved file is a caller bug."""
    for x in paths:
        if x not in states:
            sys.exit(f"FATAL: {tag}: {x} was not snapshotted (caller bug)")
        if open(x, "rb").read() != states[x]:
            sys.exit(f"FATAL: ZERO-TOUCH file modified: {x}")


def snapshot_prefix(states, path):
    """True iff the current bytes of `path` still start with the saved bytes
    (the append-only CSV shape: pre-round rows byte-preserved as a prefix)."""
    saved = states[path].rstrip(b"\n") + b"\n"
    return open(path, "rb").read().startswith(saved)


# -------------------------------- self-test -----------------------------------

def run_self_test():
    _t = "2026-12-07T00:00:00Z"
    # assert_cols: negative (col mismatch refused) + positive
    try:
        assert_cols([["h"] * 16, ["x"] * 15], 16, "selftest-negative-15col")
        sys.exit("SELF-TEST FAIL: 15-column row accepted")
    except SystemExit as e:
        if "col mismatch" not in str(e):
            raise
    assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-positive")
    # iso_ok pos/neg
    assert iso_ok(_t) and not iso_ok("2026-12-07 00:00:00") \
        and not iso_ok("2026-12-07T00:00:00"), "SELF-TEST FAIL: iso_ok"
    # apply_patches: once -> changed; spent/missing/ambiguous -> REFUSAL
    _syn = "alpha\nNEEDLE_X\nbeta\nNEEDLE_X_DONE\ngamma\n"
    _out = apply_patches(_syn, [("NEEDLE_X\n", "NEEDLE_Y\n")], "selftest-syn")
    assert _out == "alpha\nNEEDLE_Y\nbeta\nNEEDLE_X_DONE\ngamma\n"
    _seq = apply_patches("a X b\n", [("X", "Y"), ("a Y b", "done")], "selftest-seq")
    assert _seq == "done\n", _seq
    for bad, label in ((_out, "spent"), ("no needle here\n", "missing"),
                       ("NEEDLE_X\nNEEDLE_X\n", "ambiguous")):
        try:
            apply_patches(bad, [("NEEDLE_X\n", "z\n")], f"selftest-{label}")
            sys.exit(f"SELF-TEST FAIL: the {label} needle accepted")
        except SystemExit as e:
            if "PATCHER REFUSAL" not in str(e):
                raise
    # ast_undefined_names: flags an undefined name; passes a sound snippet
    try:
        ast_undefined_names("def f():\n    return UNDEFINED_NAME_XYZ\n",
                            "selftest-negative-undefined")
        sys.exit("SELF-TEST FAIL: the AST checker accepted an undefined name")
    except SystemExit as e:
        if "AST NAME CHECK FAIL" not in str(e):
            raise
    ast_undefined_names("UNDEFINED_OK = 1\n\ndef f(v):\n    return v + UNDEFINED_OK\n",
                        "selftest-positive-names")
    # bump_in_place_row: real size/sha recompute, guards on spent/path/suffix
    _blob = "new bytes"
    _row = ["ART-X", "T", "B", "", "", "X", "rel/path", "TXT",
            str(len(_blob) - 1), "0" * 64, "1", "2026-12-01T00:00:00Z",
            "S-OLD", "old desc", "VERIFIED", ""]
    _rows2 = bump_in_place_row([["h"] * 16, _row], "ART-X", "rel/path", _t,
                               _blob, "SFX", "1", "S-NEW", "selftest-bump")
    _b = _rows2[1]
    assert _b[10] == "2" and _b[12] == "S-NEW" and _b[13].endswith("SFX") \
        and _b[11] == _t, "SELF-TEST FAIL: bump fields"
    assert _b[8] == str(len(_blob.encode("utf-8"))) \
        and _b[9] == hashlib.sha256(_blob.encode("utf-8")).hexdigest(), \
        "SELF-TEST FAIL: bump size/sha not recomputed from the bytes"
    try:
        bump_in_place_row([["h"] * 16, _rows2[1][:]], "ART-X", "rel/path", _t,
                          _blob, "SFX2", "1", "S-NEW", "selftest-bump-spent")
        sys.exit("SELF-TEST FAIL: the spent bump row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    try:
        bump_in_place_row([["h"] * 16, _row[:]], "ART-X", "drifted/path", _t,
                          _blob, "SFX", "1", "S-NEW", "selftest-bump-path")
        sys.exit("SELF-TEST FAIL: the drifted bump path accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # find_row: 0 and 2 matches -> FATAL; 1 -> index
    _h16 = [["h"] * 16]
    assert find_row(_h16 + [["K"] + ["x"] * 15], 0, "K", "st") == 1
    for rr in (_h16, _h16 + [["K"] + ["x"] * 15, ["K"] + ["y"] * 15]):
        try:
            find_row(rr, 0, "K", "st")
            sys.exit(f"SELF-TEST FAIL: find_row accepted {len(rr)-1} matches")
        except SystemExit as e:
            if "!= 1" not in str(e):
                raise
    # append_note: in-guard + endswith-guard + happy path
    _bt = [["h"] * 16,
           ["P07-BX", "M", "n", "s", "f", "9", "c", "d", "1", "",
            "IN_PROGRESS", "S-A", "i", "o", "a", "base" + "TAIL0"]]
    _bt2 = append_note(_bt, 0, 15, "P07-BX", "；⑪new note", "TAIL0",
                       "selftest-note")
    assert _bt2[1][15] == "baseTAIL0；⑪new note"
    try:
        append_note(_bt2, 0, 15, "P07-BX", "；⑪new note", None, "selftest-note-in")
        sys.exit("SELF-TEST FAIL: the in-guard accepted a spent note")
    except SystemExit as e:
        if "already carries the note" not in str(e):
            raise
    try:
        append_note(_bt, 0, 15, "P07-BX", "；⑫x", "WRONG_TAIL", "selftest-note-tail")
        sys.exit("SELF-TEST FAIL: the endswith guard accepted a drifted tail")
    except SystemExit as e:
        if "note tail drifted" not in str(e):
            raise
    # update_fields: want_cols + no-op refusal + happy path
    _it = [["h"] * 17,
           ["ISSUE-X", "T", "t", "d", "", "M", "P2", "LOW", "OPEN", "S-A",
            "", "ps", "", "a", "2026-12-04T00:00:00Z", "2026-12-04T00:00:00Z",
            ""]]
    _it2 = update_fields(_it, 0, "ISSUE-X",
                         {8: "RESOLVED", 12: "done", 15: _t, 16: _t},
                         {8: "OPEN", 16: ""}, "selftest-update")
    assert _it2[1][8] == "RESOLVED" and _it2[1][16] == _t
    try:
        update_fields(_it2, 0, "ISSUE-X", {8: "RESOLVED"}, None, "selftest-noop")
        sys.exit("SELF-TEST FAIL: the no-op update accepted")
    except SystemExit as e:
        if "target spent" not in str(e):
            raise
    try:
        update_fields(_it, 0, "ISSUE-X", {8: "RESOLVED"}, {8: "WRONG"},
                      "selftest-want")
        sys.exit("SELF-TEST FAIL: the want_cols guard accepted a drift")
    except SystemExit as e:
        if "pre-state drifted" not in str(e):
            raise
    # append_row: duplicate + tail guards + happy path
    _sh = [["h"] * 14, ["S-OLD"] + ["y"] * 13]
    _sh2 = append_row(_sh, ["S-NEW"] + ["z"] * 13, "S-OLD", "selftest-append")
    assert _sh2[-1][0] == "S-NEW"
    try:
        append_row(_sh2, ["S-NEW"] + ["z"] * 13, None, "selftest-dup")
        sys.exit("SELF-TEST FAIL: the duplicate append accepted")
    except SystemExit as e:
        if "already present" not in str(e):
            raise
    try:
        append_row(_sh, ["S-NEW"] + ["z"] * 13, "S-WRONG", "selftest-tail")
        sys.exit("SELF-TEST FAIL: the tail guard accepted a drift")
    except SystemExit as e:
        if "tail" not in str(e):
            raise
    # checkpoint_update: want + spent + guard + ids add/remove
    _ck = {"last_session_id": "S-OLD", "notes": "lead" + "GUARD0",
           "open_issue_ids": ["I-A", "I-B"], "current_batch_id": "B0"}
    _ck2 = checkpoint_update(
        _ck, {"last_session_id": "S-NEW", "current_batch_id": "B1"},
        want={"last_session_id": "S-OLD", "current_batch_id": "B0"},
        notes_append=";para", notes_spent_marker=";paraR3X",
        notes_guard_prefix="GUARD0", open_issue_add=("I-C",),
        open_issue_remove=("I-A",), tag="selftest-ck")
    assert _ck2["last_session_id"] == "S-NEW" \
        and _ck2["current_batch_id"] == "B1" \
        and _ck2["open_issue_ids"] == ["I-B", "I-C"] \
        and _ck2["notes"].endswith(";para") and "GUARD0" in _ck2["notes"]
    try:
        checkpoint_update(_ck2, {}, notes_spent_marker=";para", tag="selftest-ck-spent")
        sys.exit("SELF-TEST FAIL: the spent ck paragraph accepted")
    except SystemExit as e:
        if "already present" not in str(e):
            raise
    try:
        checkpoint_update(_ck, {}, want={"nope": "x"}, tag="selftest-ck-want")
        sys.exit("SELF-TEST FAIL: the ck want guard accepted a drift")
    except SystemExit as e:
        if "pre-state drifted" not in str(e):
            raise
    try:
        checkpoint_update(_ck2, {}, open_issue_remove=("I-A",), tag="selftest-ck-id")
        sys.exit("SELF-TEST FAIL: removing a missing open issue accepted")
    except SystemExit as e:
        if "does not" not in str(e) and "does not list" not in str(e):
            raise
    # manifest_update: status pin + spent + happy path
    _mf = {"status": "P07_IN_PROGRESS", "binary_id": "sha256:x", "notes": "lead" + "MG0"}
    _mf2 = manifest_update(_mf, " mpara", "mparaR3X", "MG0",
                           status_expect="P07_IN_PROGRESS",
                           binary_id_expect="sha256:x", tag="selftest-mf")
    assert _mf2["status"] == "P07_IN_PROGRESS" and _mf2["notes"].endswith(" mpara")
    try:
        manifest_update(_mf2, " mpara2", "mpara", None,
                        status_expect="P07_IN_PROGRESS", tag="selftest-mf-spent")
        sys.exit("SELF-TEST FAIL: the spent mf paragraph accepted")
    except SystemExit as e:
        if "already present" not in str(e):
            raise
    try:
        manifest_update(_mf, " m3", "mR3X", None, status_expect="DRIFTED",
                        tag="selftest-mf-status")
        sys.exit("SELF-TEST FAIL: the mf status pin accepted a drift")
    except SystemExit as e:
        if "must stay" not in str(e):
            raise
    # assert_zero_touch: unchanged passes; a modified file is a FATAL;
    # an unsaved path is a caller-bug FATAL
    import tempfile
    with tempfile.TemporaryDirectory() as td:
        _fa, _fb = os.path.join(td, "a.txt"), os.path.join(td, "b.txt")
        open(_fa, "w").write("same")
        open(_fb, "w").write("same")
        st = save_states([_fa, _fb])
        assert_zero_touch(st, [_fa, _fb], "selftest-zt")
        open(_fb, "w").write("changed")
        try:
            assert_zero_touch(st, [_fa, _fb], "selftest-zt-mod")
            sys.exit("SELF-TEST FAIL: the zero-touch assert accepted a change")
        except SystemExit as e:
            if "ZERO-TOUCH file modified" not in str(e):
                raise
        try:
            assert_zero_touch(st, [os.path.join(td, "missing.txt")],
                              "selftest-zt-missing")
            sys.exit("SELF-TEST FAIL: the unsaved-path check accepted")
        except SystemExit as e:
            if "not snapshotted" not in str(e):
                raise
    # snapshot_prefix: the append-only CSV shape
    with tempfile.TemporaryDirectory() as td:
        _f = os.path.join(td, "x.csv")
        write_csv(_f, [["h"], ["r1"]])
        st = save_states([_f])
        assert snapshot_prefix(st, _f)
        write_csv(_f, [["h"], ["r1"], ["r2"]])
        assert snapshot_prefix(st, _f)
        write_csv(_f, [["h"], ["MUTATED"]])
        assert not snapshot_prefix(st, _f)
    # build_registry_row pins the real bytes; append_registry_row refuses dups
    with tempfile.TemporaryDirectory() as td:
        _f = os.path.join(td, "m.py")
        open(_f, "w", encoding="utf-8").write("# module bytes\n")
        _row = build_registry_row("ART-Z", "T", "B", "SHARED_TXN_MODULE",
                                  "rel/m.py", _f, "d", _t, "S-NEW",
                                  related="ART-P0")
        assert _row[8] == str(os.path.getsize(_f)) \
            and _row[9] == sha256(_f) and _row[10] == "1" \
            and _row[12] == "S-NEW"
        _ar = [["h"] * 16, ["ART-Y"] + ["x"] * 15]
        _ar2 = append_registry_row(_ar, _row, "selftest-arr")
        assert _ar2[-1][0] == "ART-Z"
        try:
            append_registry_row(_ar2, _row, "selftest-arr-dup")
            sys.exit("SELF-TEST FAIL: the duplicate registry append accepted")
        except SystemExit as e:
            if "already present" not in str(e):
                raise
    # csv/json round-trips through the canonical writers
    _rows = [["a", "b\nc", "d"], ["1", "2", "3"]]
    with tempfile.TemporaryDirectory() as td:
        _f = os.path.join(td, "rt.csv")
        write_csv(_f, _rows)
        assert rows_to_bytes(read_csv(_f)) == open(_f, "rb").read()
    _obj = {"k": "中文值", "n": [1, 2]}
    with tempfile.TemporaryDirectory() as td:
        _f = os.path.join(td, "rt.json")
        open(_f, "wb").write(dump_json_nl(_obj))
        assert dump_json_nl(json.loads(open(_f, encoding="utf-8").read())) \
            == open(_f, "rb").read()
    # sec.12 scan boundary positives/negatives
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert CRED_RE.search("Bearer " + _synth_cred)
    assert cred_shape_hits("digest " + "a1" * 32) == []
    assert cred_shape_hits("lowercaseconcatenatedruntimeidentifier") == []
    try:
        scan_new_record_texts("note with " + _synth_cred)
        sys.exit("SELF-TEST FAIL: the record-text scan accepted a credential")
    except SystemExit as e:
        if "credential scan" not in str(e):
            raise
    scan_new_record_texts("clean text, no credentials here")
    print("SELF-TEST PASS: assert_cols/iso_ok positive+negative; apply_patches "
          "once->changed and spent/missing/ambiguous -> PATCHER REFUSAL "
          "(multi-patch sequencing); ast_undefined_names flags an undefined "
          "name and passes a sound snippet; bump_in_place_row recomputes "
          "size/sha256 from the new bytes and refuses spent/path states; "
          "find_row exactly-one; append_note in+endswith guards; "
          "update_fields want_cols+no-op guards; append_row duplicate+tail "
          "guards; checkpoint_update want/spent/guard + open_issue_ids "
          "add/remove; manifest_update status pin + spent guard; "
          "assert_zero_touch modified/unsaved negatives; snapshot_prefix "
          "append-only shape; build_registry_row pins real bytes + "
          "append_registry_row duplicate guard; csv/json canonical "
          "round-trips; sec.12 boundary positives/negatives")
    return


def main():
    args = sys.argv[1:]
    if "--self-test" in args:
        run_self_test()
        return
    sys.exit("usage: p07_register_common.py --self-test  (library module; "
             "round scripts import it)")


if __name__ == "__main__":
    main()
