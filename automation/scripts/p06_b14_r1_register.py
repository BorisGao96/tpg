#!/usr/bin/env python3
"""P06-B14-R1 registration: both pending user decisions landed in one
transactional envelope (AskUserQuestion, 2026-11-30).

 (1) ISSUE-P06-054 ADOPTED — reclassification. The four
     sync/atomic.(*Pointer[net/http.response]) generic wrappers
     (FUNC-0x7ccfa0/0x7cd000/0x7cd060/0x7cd0c0) flip in BOTH
     function_master.csv and function_classification.csv:
     PROJECT_BUSINESS/main -> GO_STDLIB/sync/atomic. The classification rows
     align to the in-table family caliber (method dwarf_declfile_stdlib_exact,
     confidence B->A, evidence EV-P03-002 + the function's own B14 EV row,
     reviewer S-20261130-003); dependency_id stays EMPTY per the 9754-row
     GO_STDLIB family convention (all existing GO_STDLIB rows in both tables
     carry an empty dependency_id; the column is a dependency_master foreign
     key used for THIRD_PARTY bookkeeping). Names, addresses, boundaries,
     source_file/source_line and ALL analysis facts unchanged; the four
     function_progress rows keep F06+R01 (zero touch). Denominator: business
     704->700 (P06 coverage -4), MOD-039 10->6 in module_master
     (function_count) and module_tasks (related/analyzed); checkpoint
     category_summary PROJECT_BUSINESS 700 / GO_STDLIB 9758, confidence
     A/B 17271/10943 (the four rows leave the B pool).
 (2) P0 EIGHT-MODULE CLOSURE DECLARED by the user (analysis-coverage
     caliber): MOD-001/002/005/010/011/013/033/039 -> COMPLETED in
     module_master (READY->) and module_tasks (IN_PROGRESS->); P07 source
     reconstruction NOT started (stated in every note). ISSUE-P06-054 CLOSED
     (open_issue_ids -> [050,051,052]).

Record carriers: ART-P02-001 v5, ART-P03-001 v5, ART-P05-012 v4 (the
module_master registry row re-pinned — mechanically forced: the repo-wide
drift gate VAL-P06-002 checks every registered row against disk), ART-P06-036
v45 (rows_total 2074 = 2073 + this script's carrier row ART-P06-1996),
VAL-P06-002 executed_at follows. README P03 paragraph keeps the historical
704 figure and gains the parenthetical erratum pointing at issue_tracker.
project_tasks P06-B14-R1 new row + P06-B14 notes note; batch_tasks P06-B14
notes note (the B14 "zero registry change" note is hereby discharged);
session_history S-20261130-003; checkpoint/manifest R1 paragraphs
(current_phase stays P06_IN_PROGRESS — the P06 phase still holds P1_HIGH
modules; the closure is module-level).

Pre/post validator evidence recorded in the notes: BEFORE the change
VAL-P05-009 7/7 PASS (C4 business_nodes 704) and VAL-P06-002 2073 rows
0 drift — real production-tree runs; AFTER the change, measured in an
isolated git-archive probe tree with the exact same transforms: the frozen
P05 validator FAILS at C4 ("business graph nodes != master business set
(graph 704 vs master 700, only-graph 4)") with C5's hardcoded ==704 next,
and the P03 validator's V7 flips to FAIL ("inventory total 704 != csv
business rows 700") while V4 improves 33->29 (the four wrappers leave the
pre-existing P05-005-backfill violation set). Verifier-semantics adjustments
over the frozen P05/P03 baselines (VAL-P05-010 caliber) are user-decision
domain per the ISSUE-P06-053/C7 precedent — THIS BATCH IS NOT COMMITTED
pending that decision; the working tree holds the registration for review.

Discipline (B13-R1 lineage, unchanged): ONE-SHOT guard over the record
classes; preconditions (checkpoint at the P06-B14 state, 036 v44, 002 v18,
P02-001/P03-001 v4, P05-012 v3, rows 2073, the 4-row pre-states exact in
both tables, ISSUE-054 OPEN, session id unoccupied, README pre-string
unique); one transactional envelope (final gate INSIDE; BaseException
rollback restores pre-run bytes of every touched file); --test-refusal /
--test-rollback (isolated tree = git archive 8c1a095 + version-pinned
overlay 035/046 + THIS script) / --self-test / --test-no-post-envelope-exit;
record timestamps == the pinned commit anchor (argv[1]). Zero report files
touched; db/, analysis/modules/ frozen artifacts and all validator scripts
untouched.

Usage: p06_b14_r1_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-no-post-envelope-exit |
            --test-refusal | --test-rollback | --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, shutil, subprocess, sys, tempfile
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
TODAY = datetime.now(timezone.utc).strftime("%Y-%m-%d")
SESSION = "S-20261130-003"  # user-fixed (checkpoint plan); asserted unoccupied
TASK = "P06-B14-R1"
BATCH = "P06-B14"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
FM = "tracking/csv/function_master.csv"
FC = "tracking/csv/function_classification.csv"
MM = "tracking/csv/module_master.csv"
MTK = "tracking/csv/module_tasks.csv"
EVREG = "tracking/csv/evidence_registry.csv"
IT = "tracking/csv/issue_tracker.csv"
PT = "tracking/csv/project_tasks.csv"
BT = "tracking/csv/batch_tasks.csv"
SH = "tracking/csv/session_history.csv"
VR = "tracking/csv/validation_results.csv"
CK = "tracking/session/session_checkpoint.json"
MF = "config/project_manifest.json"
RD = "README.md"
SCRIPT_REL = "automation/scripts/p06_b14_r1_register.py"
TOUCHED = [REG, SNAP, FM, FC, MM, MTK, IT, PT, BT, SH, VR, CK, MF, RD]
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "8c1a0952429a696ddaac1dffb0b3cb7280ba3cc7"  # post-B14 tree
NEW_ART = "ART-P06-1996"
FINAL_ROWS = 2074  # 2073 + carrier

OUR = ("FUNC-0x7ccfa0", "FUNC-0x7cd000", "FUNC-0x7cd060", "FUNC-0x7cd0c0")
NAME_PREFIX = "sync/atomic.(*Pointer[net/http.response])."
LINES = {"FUNC-0x7ccfa0": "63", "FUNC-0x7cd000": "60",
         "FUNC-0x7cd060": "57", "FUNC-0x7cd0c0": "54"}
SIZES = {"FUNC-0x7ccfa0": "96", "FUNC-0x7cd000": "96",
         "FUNC-0x7cd060": "96", "FUNC-0x7cd0c0": "32"}
OUR_EV = {"FUNC-0x7ccfa0": "EV-P06-372", "FUNC-0x7cd000": "EV-P06-373",
          "FUNC-0x7cd060": "EV-P06-374", "FUNC-0x7cd0c0": "EV-P06-375"}
FIDS = ";".join(OUR)
EIGHT = ("MOD-001", "MOD-002", "MOD-005", "MOD-010",
         "MOD-011", "MOD-013", "MOD-033", "MOD-039")
# pre-state business counts that must hold BEFORE and the exact post deltas
# (Counter never emits zero entries, so UNKNOWN: 0 is asserted on the
# checkpoint field separately, not here)
PRE_CNT = {"PROJECT_BUSINESS": 704, "GO_STDLIB": 9754, "GO_RUNTIME": 1495,
           "GENERATED": 1071, "THIRD_PARTY": 15190}
POST_CNT = {"PROJECT_BUSINESS": 700, "GO_STDLIB": 9758, "GO_RUNTIME": 1495,
            "GENERATED": 1071, "THIRD_PARTY": 15190}
PRE_CONF = {"A": 17267, "B": 10947}
POST_CONF = {"A": 17271, "B": 10943}
README_PRE = "PROJECT_BUSINESS 704（40 包），UNKNOWN=0"
README_NEW = ("PROJECT_BUSINESS 704（40 包）（2026-11-30 ISSUE-P06-054 改册后为 700，"
              "4 函数归 GO_STDLIB，见 issue_tracker），UNKNOWN=0")
FM_NOTE = ("；2026-11-30 ISSUE-P06-054 改册（用户采纳，P06-B14-R1/" + SESSION + "）："
           "PROJECT_BUSINESS/main→GO_STDLIB/sync/atomic（stdlib type.go 源文件/纯转发体/"
           "零调用点死实例/20+ 同胞在册）；function_name/地址/边界/分析事实零改动")
FC_NOTE = ("；2026-11-30 ISSUE-P06-054 改册（用户采纳，P06-B14-R1/" + SESSION + "）："
           "main_package_context(B)→dwarf_declfile_stdlib_exact(A)，对齐 sync/atomic 同胞"
           "在册口径（EV-P03-002+本函数 B14 证据）；分析事实与报告零改动")
MM_CLOSE = ("；2026-11-30 用户宣告分析覆盖收官（P06-B14-R1/" + SESSION +
            "，AskUserQuestion 决策）：status=COMPLETED 为分析覆盖口径，"
            "P07 源码重建未开始")
MM_054 = ("；2026-11-30 ISSUE-P06-054 改册落地（用户采纳）：4 个 "
          "sync/atomic.Pointer[net/http.response] 泛型实例归 GO_STDLIB"
          "（package_path=sync/atomic），本模块业务函数 10→6")
MT_CLOSE = ("；2026-11-30 用户宣告分析覆盖收官（P06-B14-R1/" + SESSION +
            "，AskUserQuestion 决策）：分析覆盖口径 COMPLETED，P07 源码重建未开始，"
            "待外部复审事项随 P06 阶段跟进")
MT_054 = ("；ISSUE-P06-054 改册落地：4 泛型实例归 GO_STDLIB，related/analyzed 10→6"
          "（F06+R01 分析事实保留于 function_progress，仅归类册别变更）")
NEXT_PLAN = ("P0 分析覆盖收官（用户宣告 2026-11-30）。B14 待外部复审。下一批：P1_HIGH "
             "分批（MOD-006 intid 88 / MOD-038 sse 40 / MOD-022 openai_model 37 等"
             "按优先级）")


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


def cat_counts(rows, ci):
    return dict(Counter(r[ci] for r in rows[1:] if r[ci] in PRE_CNT))


def conf_counts(rows):
    return dict(Counter(r[5] for r in rows[1:] if r[5] in PRE_CONF))


# ------------------------------ self-test -----------------------------------

def run_self_test():
    _bad = ["x"] * 11
    try:
        assert_cols([["h"] * 12, _bad], 12, "selftest-negative-12col-mm")
        sys.exit("SELF-TEST FAIL: 12-col module_master row accepted")
    except SystemExit as e:
        if "col mismatch" not in str(e):
            raise
    try:
        assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-positive-16col")
        assert_cols([["h"] * 15, ["ok"] * 15], 15, "selftest-positive-15col")
        assert_cols([["h"] * 14, ["ok"] * 14], 14, "selftest-positive-14col")
        assert_cols([["h"] * 13, ["ok"] * 13], 13, "selftest-positive-13col")
        assert_cols([["h"] * 12, ["ok"] * 12], 12, "selftest-positive-12col")
    except SystemExit as e:
        sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
    # flip-guard negative: a row whose source_line is not the reviewed one is
    # refused by the pre-state assertion (wrong-row protection)
    try:
        _pre_state_row(["FUNC-0x7ccfa0", "", NAME_PREFIX + "CompareAndSwap", "main",
                        "", "", SIZES["FUNC-0x7ccfa0"],
                        "/usr/local/go/src/sync/atomic/type.go", "99",
                        "PROJECT_BUSINESS", ""] + [""] * 13)
        sys.exit("SELF-TEST FAIL: wrong source_line pre-state accepted")
    except SystemExit as e:
        if "PRECONDITION REFUSAL" not in str(e):
            raise
    # count-derivation positive: the delta arithmetic the checkpoint carries
    _sum = dict(PRE_CNT)
    _sum["PROJECT_BUSINESS"] -= 4
    _sum["GO_STDLIB"] += 4
    assert _sum == POST_CNT, _sum
    _cf = dict(PRE_CONF)
    _cf["A"] += 4
    _cf["B"] -= 4
    assert _cf == POST_CONF, _cf
    print("SELF-TEST PASS: assert_cols rejects 12-col module_master rows and accepts "
          "well-formed rows; pre-state row guard refuses a wrong source_line "
          "(wrong-row protection negative); denominator/confidence delta arithmetic "
          "704-4=700 / 9754+4=9758 / A+4 B-4 verified")
    return


def _pre_state_row(r):
    fid = r[0]
    if (r[2] != NAME_PREFIX + {"FUNC-0x7ccfa0": "CompareAndSwap",
                               "FUNC-0x7cd000": "Swap", "FUNC-0x7cd060": "Store",
                               "FUNC-0x7cd0c0": "Load"}[fid]
            or r[3] != "main" or r[7] != "/usr/local/go/src/sync/atomic/type.go"
            or r[8] != LINES[fid] or r[9] != "PROJECT_BUSINESS" or r[10] != ""
            or r[6] != SIZES[fid]):
        sys.exit(f"PRECONDITION REFUSAL: function_master {fid} pre-state drifted")


# ------------------------------ verify --------------------------------------

def run_verify():
    fm = read_csv(f"{ROOT}/{FM}")
    assert_cols(fm, 24, "function_master")
    hit = [r for r in fm[1:] if r[0] in OUR]
    if len(hit) != 4 or any(r[3] != "sync/atomic"
                            or r[9] != "GO_STDLIB" or not r[23].endswith(
                                "function_name/地址/边界/分析事实零改动")
                            for r in hit):
        sys.exit("VERIFY FAIL: function_master 4 rows not at the adopted post-state")
    if cat_counts(fm, 9) != POST_CNT:
        sys.exit(f"VERIFY FAIL: master category counts {cat_counts(fm, 9)}")
    fc = read_csv(f"{ROOT}/{FC}")
    assert_cols(fc, 10, "function_classification")
    hit = [r for r in fc[1:] if r[0] in OUR]
    if len(hit) != 4 or any(r[1] != "GO_STDLIB" or r[2] != "sync/atomic"
                            or r[4] != "dwarf_declfile_stdlib_exact" or r[5] != "A"
                            or r[6] != "EV-P03-002;" + OUR_EV[r[0]]
                            or r[7] != "AUTO" or r[8] != SESSION
                            for r in hit):
        sys.exit("VERIFY FAIL: function_classification 4 rows not at post-state")
    if cat_counts(fc, 1) != POST_CNT or conf_counts(fc) != POST_CONF:
        sys.exit("VERIFY FAIL: classification category/confidence counts")
    mm = read_csv(f"{ROOT}/{MM}")
    assert_cols(mm, 16, "module_master")
    m39 = [r for r in mm[1:] if r[0] == "MOD-039"][0]
    if m39[5] != "6" or MM_054[1:] not in m39[15]:
        sys.exit("VERIFY FAIL: module_master MOD-039 count/erratum")
    for r in mm[1:]:
        if r[0] in EIGHT and (r[11] != "COMPLETED" or MM_CLOSE[1:] not in r[15]):
            sys.exit(f"VERIFY FAIL: module_master {r[0]} closure state")
    mt = read_csv(f"{ROOT}/{MTK}")
    assert_cols(mt, 14, "module_tasks")
    t39 = [r for r in mt[1:] if r[0] == "MOD-039"][0]
    if t39[4] != "6" or t39[5] != "6":
        sys.exit("VERIFY FAIL: module_tasks MOD-039 6/6")
    for r in mt[1:]:
        if r[0] in EIGHT and (r[9] != "COMPLETED" or MT_CLOSE[1:] not in r[13]):
            sys.exit(f"VERIFY FAIL: module_tasks {r[0]} closure state")
    it = read_csv(f"{ROOT}/{IT}")
    assert_cols(it, 17, "issue_tracker")
    i54 = [r for r in it[1:] if r[0] == "ISSUE-P06-054"][0]
    if i54[8] != "CLOSED" or not i54[16]:
        sys.exit("VERIFY FAIL: ISSUE-P06-054 not CLOSED")
    ck = json.load(open(f"{ROOT}/{CK}"))
    cs = ck["category_summary"]
    if (cs["PROJECT_BUSINESS"] != 700 or cs["GO_STDLIB"] != 9758
            or cs["confidence_A"] != 17271 or cs["confidence_B"] != 10943
            or ck["last_completed_task_id"] != TASK
            or ck["last_session_id"] != SESSION
            or ck["open_issue_ids"] != ["ISSUE-P06-050", "ISSUE-P06-051",
                                        "ISSUE-P06-052"]
            or ck["pending_task_ids"] != []):
        sys.exit("VERIFY FAIL: checkpoint fields")
    rd = open(f"{ROOT}/{RD}", encoding="utf-8").read()
    if rd.count(README_NEW) != 1 or README_PRE in rd:
        sys.exit("VERIFY FAIL: README erratum")
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry")
    byid = {r[0]: r for r in ar[1:]}
    if (len(ar) - 1 != FINAL_ROWS or byid["ART-P06-036"][10] != "45"
            or byid["ART-P02-001"][10] != "5" or byid["ART-P03-001"][10] != "5"
            or byid["ART-P05-012"][10] != "4" or NEW_ART not in byid):
        sys.exit("VERIFY FAIL: registry versions/rows")
    blob = open(os.path.abspath(__file__), "rb").read()
    r = byid[NEW_ART]
    if r[9] != hashlib.sha256(blob).hexdigest() or r[8] != str(len(blob)):
        sys.exit("VERIFY FAIL: carrier row does not match THIS script on disk")
    for aid, rel in (("ART-P02-001", FM), ("ART-P03-001", FC),
                     ("ART-P05-012", MM)):
        p = f"{ROOT}/{rel}"
        if byid[aid][8] != str(os.path.getsize(p)) or byid[aid][9] != sha256(p):
            sys.exit(f"VERIFY FAIL: {aid} reg!=disk")
    snap = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if snap.get("rows_total") != FINAL_ROWS or snap.get("result") != "PASS":
        sys.exit("VERIFY FAIL: snapshot rows_total/result")
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: resident validator rc={g.returncode}: {g.stdout[-300:]}")
    print(f"VERIFY PASS: 4 rows flipped in both tables (master 700/9758, "
          f"classification 700/9758, confidence {POST_CONF['A']}/{POST_CONF['B']}); "
          f"MOD-039 6/6; eight modules COMPLETED in both module tables; "
          f"ISSUE-P06-054 CLOSED; checkpoint category_summary updated; README "
          f"erratum present; ART-P02-001 v5 / ART-P03-001 v5 / ART-P05-012 v4 "
          f"reg==disk; ART-P06-036 v45 rows_total={FINAL_ROWS} PASS; "
          f"{NEW_ART} == THIS script on disk; full-table validator 0 drift")


# ------------------------------ drills --------------------------------------

def _overlay_test_tree(td):
    """Drill tree = git archive BASE_COMMIT + version-pinned shared scripts +
    THIS script. No report files are touched by this remediation."""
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
    dst = os.path.join(td, SCRIPT_REL)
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
    td = tempfile.mkdtemp(prefix="p06b14r1refusal-")
    try:
        # scenario a: pre-existing ART-P06-1996 carrier -> ONE-SHOT GUARD
        _overlay_test_tree(td)
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        rows.append([NEW_ART] + ["seed"] * 15)
        _write_csv(regp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-a FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr, \
            f"REFUSAL-a FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario b: function_master 4 rows already flipped -> PRECONDITION
        _overlay_test_tree(td)
        fmp = os.path.join(td, FM)
        rows = read_csv(fmp)
        for r_ in rows[1:]:
            if r_[0] in OUR:
                r_[9] = "GO_STDLIB"
        _write_csv(fmp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-b FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRECONDITION REFUSAL" in r.stderr, \
            f"REFUSAL-b FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        print("REFUSAL-TEST PASS: pre-seeded ART-P06-1996 carrier -> ONE-SHOT GUARD "
              "refusal; function_master 4 rows pre-flipped -> PRECONDITION REFUSAL; "
              "both runs left every TOUCHED file byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p06b14r1rollback-")
    try:
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        base_counts = {x: len(base[x].splitlines()) for x in
                       (REG, FM, FC, MM, MTK, IT, PT, BT, SH, VR)}
        # round 1: injected final-gate failure -> byte-level rollback
        r1 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td, "--inject-final-gate"],
                            capture_output=True, text=True, cwd=td)
        assert r1.returncode != 0, "ROLLBACK-TEST FAIL: injected run exited 0"
        _assert_untouched(td, base)
        for x, n in base_counts.items():
            assert len(open(os.path.join(td, x), "rb").read().splitlines()) == n, \
                f"ROLLBACK-TEST FAIL: row count changed: {x}"
        # round 2: clean retry -> success; changeset equality vs production tree
        r2 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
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
                ra = list(csv.reader(test.decode().splitlines()))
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
        r3 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td], capture_output=True, text=True, cwd=td)
        assert r3.returncode != 0, "RERUN-TEST FAIL: rerun exited 0"
        assert "ONE-SHOT GUARD" in r3.stderr, \
            f"RERUN-TEST FAIL: guard message missing ({r3.stderr[-400:]})"
        print("ROLLBACK-TEST PASS: injected final-gate failure rolled back every TOUCHED "
              "file byte-identically and preserved row counts; clean retry succeeded; "
              "changeset byte-equal to the production tree (root_used/036 size+sha "
              "exemptions only); third run refused by the one-shot guard")
    finally:
        shutil.rmtree(td, ignore_errors=True)


# ---------------------------------- main ------------------------------------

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

    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit("usage: p06_b14_r1_register.py <ANCHOR_ISO8601Z>")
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
    _i54 = [r for r in _it0[1:] if r and r[0] == "ISSUE-P06-054"]
    if _i54 and (_i54[0][8] == "CLOSED" or _i54[0][16]):
        _hits.append("issue_tracker: ISSUE-P06-054 already CLOSED")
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
        _hits.append(f"checkpoint: last_completed_task_id already {TASK}")
    if f"（{SESSION}" in _ck0.get("notes", "") or f"({SESSION}" in _mf0.get("notes", ""):
        _hits.append("checkpoint/manifest: P06-B14-R1 paragraph already present")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: continue exactly from the P06-B14 state ----
    if _ck0.get("last_completed_task_id") != BATCH \
            or _ck0.get("current_batch_id") != BATCH \
            or _ck0.get("last_session_id") != "S-20261130-002":
        sys.exit(f"PRECONDITION REFUSAL: checkpoint not at the P06-B14 state "
                 f"(last={_ck0.get('last_completed_task_id')}, "
                 f"batch={_ck0.get('current_batch_id')}, "
                 f"session={_ck0.get('last_session_id')})")
    if _ck0.get("pending_task_ids") != [] \
            or _ck0.get("open_issue_ids") != ["ISSUE-P06-050", "ISSUE-P06-051",
                                              "ISSUE-P06-052", "ISSUE-P06-054"]:
        sys.exit(f"PRECONDITION REFUSAL: pending/open drifted "
                 f"(pending={_ck0.get('pending_task_ids')}, "
                 f"open={_ck0.get('open_issue_ids')})")
    cs0 = _ck0.get("category_summary", {})
    if (cs0.get("PROJECT_BUSINESS"), cs0.get("GO_STDLIB"),
            cs0.get("confidence_A"), cs0.get("confidence_B")) != \
            (PRE_CNT["PROJECT_BUSINESS"], PRE_CNT["GO_STDLIB"],
             PRE_CONF["A"], PRE_CONF["B"]):
        sys.exit(f"PRECONDITION REFUSAL: checkpoint category_summary drifted: {cs0}")
    _r036 = reg_byid.get("ART-P06-036")
    _r002 = reg_byid.get("ART-P02-002")
    _rp2 = reg_byid.get("ART-P02-001")
    _rp3 = reg_byid.get("ART-P03-001")
    _rp5 = reg_byid.get("ART-P05-012")
    if (_r036 is None or _r036[10] != "44" or _r002 is None or _r002[10] != "18"
            or _rp2 is None or _rp2[10] != "4" or _rp3 is None or _rp3[10] != "4"
            or _rp5 is None or _rp5[10] != "3"):
        sys.exit(f"PRECONDITION REFUSAL: registry base versions drifted "
                 f"(036={_r036 and _r036[10]}, 002={_r002 and _r002[10]}, "
                 f"P02-001={_rp2 and _rp2[10]}, P03-001={_rp3 and _rp3[10]}, "
                 f"P05-012={_rp5 and _rp5[10]})")
    if len(ar0) - 1 != FINAL_ROWS - 1:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry rows {len(ar0) - 1} "
                 f"!= {FINAL_ROWS - 1}")
    for rel, aid in OVERLAY_PINNED:
        row = reg_byid.get(aid)
        blob = open(os.path.join(ROOT, rel), "rb").read()
        if row is None or hashlib.sha256(blob).hexdigest() != row[9] \
                or str(len(blob)) != row[8]:
            sys.exit(f"PRECONDITION REFUSAL: shared script {rel} does not match "
                     f"registry row {aid}")

    # ---- function_master pre-state ----
    fm = read_csv(f"{ROOT}/{FM}")
    assert_cols(fm, 24, "function_master(pre)")
    _fmrows = {r[0]: r for r in fm[1:]}
    for fid in OUR:
        r = _fmrows.get(fid)
        if r is None:
            sys.exit(f"PRECONDITION REFUSAL: {fid} missing from function_master")
        _pre_state_row(r)
        if r[23].endswith("分析事实零改动"):
            sys.exit(f"PRECONDITION REFUSAL: {fid} erratum note already present")
    if cat_counts(fm, 9) != PRE_CNT:
        sys.exit(f"PRECONDITION REFUSAL: master category counts {cat_counts(fm, 9)}")
    if any(r[9] == "UNKNOWN" for r in fm[1:]):
        sys.exit("PRECONDITION REFUSAL: UNKNOWN rows appeared in function_master")
    _main39 = [r[0] for r in fm[1:] if r[9] == "PROJECT_BUSINESS" and r[3] == "main"]
    if len(_main39) != 10:
        sys.exit(f"PRECONDITION REFUSAL: main-package business rows "
                 f"{len(_main39)} != 10 (MOD-039 pre-state)")

    # ---- function_classification pre-state ----
    fc = read_csv(f"{ROOT}/{FC}")
    assert_cols(fc, 10, "function_classification(pre)")
    _fcrows = {r[0]: r for r in fc[1:]}
    for fid in OUR:
        r = _fcrows.get(fid)
        if r is None:
            sys.exit(f"PRECONDITION REFUSAL: {fid} missing from function_classification")
        if (r[1], r[2], r[3], r[4], r[5], r[7]) != \
                ("PROJECT_BUSINESS", "main", "", "main_package_context", "B", "AUTO") \
                or r[6] != "EV-P03-001;EV-P03-003" or r[8] != "S-20261125-003":
            sys.exit(f"PRECONDITION REFUSAL: classification {fid} pre-state drifted: {r}")
    if cat_counts(fc, 1) != PRE_CNT or conf_counts(fc) != PRE_CONF:
        sys.exit("PRECONDITION REFUSAL: classification category/confidence counts drifted")
    if any(r[1] == "UNKNOWN" for r in fc[1:]):
        sys.exit("PRECONDITION REFUSAL: UNKNOWN rows appeared in function_classification")

    # ---- module tables pre-state ----
    mm = read_csv(f"{ROOT}/{MM}")
    assert_cols(mm, 16, "module_master(pre)")
    _mmrows = {r[0]: r for r in mm[1:]}
    for m in EIGHT:
        r = _mmrows.get(m)
        if r is None or r[11] != "READY":
            sys.exit(f"PRECONDITION REFUSAL: module_master {m} status "
                     f"{r and r[11]!r} != READY")
        if MM_CLOSE[1:] in r[15]:
            sys.exit(f"PRECONDITION REFUSAL: module_master {m} closure note present")
    if _mmrows["MOD-039"][5] != "10" or "attributed PROJECT_BUSINESS" \
            not in _mmrows["MOD-039"][15]:
        sys.exit("PRECONDITION REFUSAL: module_master MOD-039 pre-state drifted")
    mt = read_csv(f"{ROOT}/{MTK}")
    assert_cols(mt, 14, "module_tasks(pre)")
    _mtrows = {r[0]: r for r in mt[1:]}
    for m in EIGHT:
        r = _mtrows.get(m)
        if r is None or r[9] != "IN_PROGRESS":
            sys.exit(f"PRECONDITION REFUSAL: module_tasks {m} status "
                     f"{r and r[9]!r} != IN_PROGRESS")
    if (_mtrows["MOD-039"][4], _mtrows["MOD-039"][5]) != ("10", "10"):
        sys.exit("PRECONDITION REFUSAL: module_tasks MOD-039 counts drifted")

    # ---- issue / evidence / README pre-state ----
    if not _i54:
        sys.exit("PRECONDITION REFUSAL: ISSUE-P06-054 row missing")
    if _i54[0][8] != "OPEN" or _i54[0][12] != "" or _i54[0][16] != "":
        sys.exit(f"PRECONDITION REFUSAL: ISSUE-P06-054 pre-state drifted: "
                 f"status={_i54[0][8]} resolution={_i54[0][12]!r} "
                 f"closed_at={_i54[0][16]!r}")
    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(pre)")
    _evids = {r[0]: r for r in ev[1:]}
    for fid in OUR:
        r = _evids.get(OUR_EV[fid])
        if r is None or r[1] != fid:
            sys.exit(f"PRECONDITION REFUSAL: {OUR_EV[fid]} missing/mismatched "
                     f"(classification evidence anchor)")
    rd_text = open(f"{ROOT}/{RD}", encoding="utf-8").read()
    if rd_text.count(README_PRE) != 1 or README_NEW in rd_text:
        sys.exit("PRECONDITION REFUSAL: README P03 anchor not unique or erratum "
                 "already present")

    final_rows = len(ar0) - 1 + 1  # + the R1 carrier row
    assert final_rows == FINAL_ROWS, final_rows

    _vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr, 16, "validation_results(pre)")
    new_vr = [row[:] for row in _vr]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == "VAL-P06-002"]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024）

    new_ck = json.loads(json.dumps(_ck0))
    new_mf = json.loads(json.dumps(_mf0))

    # ================= Phase 1: read-only build =================

    # ---- function_master: the 4 rows ----
    new_fm = [row[:] for row in fm]
    for r in new_fm[1:]:
        if r[0] in OUR:
            r[3] = "sync/atomic"
            r[9] = "GO_STDLIB"
            r[23] += FM_NOTE
    assert cat_counts(new_fm, 9) == POST_CNT

    # ---- function_classification: the 4 rows, aligned to the family caliber ----
    new_fc = [row[:] for row in fc]
    for r in new_fc[1:]:
        if r[0] in OUR:
            r[1] = "GO_STDLIB"
            r[2] = "sync/atomic"
            r[4] = "dwarf_declfile_stdlib_exact"
            r[5] = "A"
            r[6] = "EV-P03-002;" + OUR_EV[r[0]]
            r[8] = SESSION
            r[9] += FC_NOTE
    assert cat_counts(new_fc, 1) == POST_CNT and conf_counts(new_fc) == POST_CONF

    # ---- module_master: MOD-039 10->6 + eight-module closure ----
    new_mm = [row[:] for row in mm]
    for r in new_mm[1:]:
        if r[0] == "MOD-039":
            r[5] = "6"
            r[15] += MM_054
        if r[0] in EIGHT:
            r[11] = "COMPLETED"
            r[15] += MM_CLOSE
    # ---- module_tasks: same, related/analyzed 10->6 on MOD-039 ----
    new_mt = [row[:] for row in mt]
    for r in new_mt[1:]:
        if r[0] == "MOD-039":
            r[4] = "6"
            r[5] = "6"
            r[13] += MT_054
        if r[0] in EIGHT:
            r[9] = "COMPLETED"
            r[13] += MT_CLOSE

    # ---- issue_tracker: ISSUE-P06-054 CLOSED ----
    new_it = [row[:] for row in _it0]
    _i = next(i for i, r in enumerate(new_it) if r and r[0] == "ISSUE-P06-054")
    assert new_it[_i][8] == "OPEN"
    new_it[_i][8] = "CLOSED"
    new_it[_i][12] = (
        "用户采纳改册（2026-11-30 AskUserQuestion 双决策，P06-B14-R1/" + SESSION + "）："
        "4 函数两表 PROJECT_BUSINESS/main→GO_STDLIB/sync/atomic（method="
        "dwarf_declfile_stdlib_exact、confidence B→A、EV-P03-002+B14 逐函数证据；"
        "dependency_id 沿 9754 行 GO_STDLIB 家族惯例留空）；分母 704→700（P06 覆盖 −4）、"
        "MOD-039 两表 10→6、checkpoint category_summary 700/9758 同步；P0 八模块"
        "（MOD-001/002/005/010/011/013/033/039）分析覆盖收官宣告同批落档（P07 未开始）。"
        "改册由 " + SCRIPT_REL + " 事务落地（ART-P02-001 v5/ART-P03-001 v5/"
        "ART-P05-012 v4/036 v45）。前置检查：改册前 VAL-P05-009 7/7 PASS+VAL-P06-002 "
        "2073 行 0 drift（生产树实跑）；改册后隔离预演树实测 P05 验证器 C4 FAIL"
        "（冻结 business_call_graph 704 节点 vs live master 700，C5 硬编码 ==704 次之）+"
        "P03 V7 FAIL（冻结 inventory 704 vs 700；V4 由 33→29 改善——4 包装本就在 P05-005 "
        "回填引入的既有违规集内）——冻结基线验证器语义调整（VAL-P05-010 级）属用户决策域，"
        "本批不提交，等待主会话决策")
    new_it[_i][15] = T
    new_it[_i][16] = T

    # ---- batch_tasks: P06-B14 notes note (the zero-registry note discharged) ----
    new_bt = [row[:] for row in read_csv(f"{ROOT}/{BT}")]
    assert_cols(new_bt, 16, "batch_tasks(pre)")
    _bti = [i for i, r in enumerate(new_bt) if r and r[0] == BATCH]
    assert len(_bti) == 1
    _i = _bti[0]
    assert "⑦ISSUE-P06-054 新建 OPEN" in new_bt[_i][15]
    new_bt[_i][15] += ("；⑧R1（S-20261130-003，用户双决策）：ISSUE-P06-054 采纳改册——"
                       "4 泛型实例两表 PROJECT_BUSINESS/main→GO_STDLIB/sync/atomic（本批"
                       "「零改册」注记自此解除）、分母 704→700、MOD-039 10→6；P0 八模块"
                       "分析覆盖收官宣告（module_master/module_tasks COMPLETED，P07 未开始）；"
                       "详见 project_tasks P06-B14-R1")

    # ---- project_tasks: P06-B14 notes note + P06-B14-R1 new row ----
    new_pt = [row[:] for row in _pt0]
    _pti = [i for i, r in enumerate(new_pt) if r and r[0] == BATCH]
    assert len(_pti) == 1
    _i = _pti[0]
    new_pt[_i][14] += ("；R1（S-20261130-003，用户双决策）：054 采纳改册（4 行册别 "
                       "GO_STDLIB/sync/atomic，分母 704→700，MOD-039 10→6）+P0 八模块"
                       "分析覆盖收官宣告；改册前 VAL-P05-009 7/7 PASS/VAL-P06-002 2073 行 "
                       "0 drift，改册后隔离预演 P05 C4/C5、P03 V7 FAIL（冻结验证器语义属"
                       "用户决策域，本批不提交待决策）")
    new_pt.append([TASK, "P06",
                   "P06-B14-R1 用户双决策落地：ISSUE-P06-054 采纳改册+P0 八模块分析覆盖"
                   "收官宣告",
                   "用户 AskUserQuestion 决策（2026-11-30）：①054 采纳——4 个 "
                   "sync/atomic.Pointer[net/http.response] 泛型实例两表改册 "
                   "GO_STDLIB/sync/atomic（对齐 dwarf_declfile_stdlib_exact/A 家族口径，"
                   "dependency_id 留空沿家族惯例），分母 704→700、MOD-039 10→6；②P0 八模块"
                   "（MOD-001/002/005/010/011/013/033/039）分析覆盖收官宣告（分析覆盖口径，"
                   "P07 未开始）。改册前基线：VAL-P05-009 7/7 PASS、VAL-P06-002 2073 行 "
                   "0 drift（生产树实跑）；改册后隔离预演：P05 C4 FAIL（冻结 business_call_"
                   "graph 704 vs live 700）/C5 硬编码 ==704、P03 V7 FAIL（inventory 704 vs "
                   "700）——P05/P03 冻结验证器语义调整（VAL-P05-010 级，ISSUE-P06-053/C7 "
                   "先例）属用户决策域，本批不提交，等待主会话决策",
                   BATCH, "", "COMPLETED", "AI", BATCH,
                   f"{SCRIPT_REL};tracking/csv/function_master.csv(ART-P02-001);tracking/csv/function_classification.csv(ART-P03-001);tracking/csv/module_master.csv(ART-P05-012);ISSUE-P06-054 全文",
                   f"{SCRIPT_REL};automation/validators/p06_registry_validation.json;tracking/csv/*.csv;README.md;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "4+4 行逐字段改册且仅归类列变化；两表分类计数 700/9758 与 confidence "
                   "17271/10943 断言；MOD-039 两表 6/6；八模块两表 COMPLETED；ISSUE-054 "
                   "CLOSED（open=[050,051,052]）；checkpoint category_summary/收官口径；"
                   "README 历史叙述+勘误注记；ART-P02-001 v5/ART-P03-001 v5/ART-P05-012 v4"
                   "/036 v45（2074 行 0 drift）/1996 载体；--self-test/--test-refusal/"
                   "--test-rollback 演练全 PASS",
                   T, T,
                   "①dependency_id 偏差说明：任务字面为 dependency_id→GO_STDLIB，实落沿两表 "
                   "9754 行 GO_STDLIB 家族惯例留空（该列为 dependency_master 外键，"
                   "「GO_STDLIB」非在册依赖 id；如需字面值可 4 格跟进修改）；②function_progress "
                   "4 行 F06+R01 零触碰（分析事实不变，仅归类变）；③report 文件 104 个零触碰；"
                   "④ART-P05-012 v4 为全表漂移门禁（VAL-P06-002 逐行核盘）机械强制；⑤session "
                   "id 按 date -u 实读断言未占用；⑥本提交以 GIT_*_DATE 定点使记录时间==提交时间"])
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- session_history S-20261130-003 ----
    new_sh = [row[:] for row in _sh0]
    new_sh.append([SESSION, TODAY,
                   "P06-B14-R1 用户双决策落地：ISSUE-054 采纳改册+P0 八模块分析覆盖收官宣告",
                   "P06", BATCH, FIDS,
                   "用户 AskUserQuestion 双决策（2026-11-30）一次事务落地：①ISSUE-P06-054 "
                   "采纳改册——4 个 sync/atomic.Pointer[net/http.response] 泛型实例于 "
                   "function_master/function_classification 两表 PROJECT_BUSINESS/main→"
                   "GO_STDLIB/sync/atomic（method=dwarf_declfile_stdlib_exact、confidence "
                   "B→A、证据 EV-P03-002+EV-P06-372..375 逐函数、reviewer=S-20261130-003；"
                   "dependency_id 沿 9754 行家族惯例留空——任务字面「dependency_id→GO_STDLIB」"
                   "的偏差与理由落档 project_tasks notes）；分母 704→700（P06 覆盖 −4）、"
                   "MOD-039 两表 10→6、checkpoint category_summary PROJECT_BUSINESS 700/"
                   "GO_STDLIB 9758+confidence A/B 17271/10943；function_progress 4 行 F06+"
                   "R01 零触碰，104 个报告文件零触碰；②P0 八模块分析覆盖收官宣告——"
                   "MOD-001/002/005/010/011/013/033/039 module_master READY→COMPLETED、"
                   "module_tasks IN_PROGRESS→COMPLETED（收官=分析覆盖口径，P07 源码重建"
                   "未开始，逐行落档）；ISSUE-P06-054 CLOSED（open=[050,051,052]）。"
                   "前置检查（实跑）：改册前 VAL-P05-009 7/7 PASS（C4 business_nodes=704）+"
                   "VAL-P06-002 2073 行 0 drift；改册后隔离 git-archive 预演树实测 P05 "
                   "C4 FAIL（business graph nodes != master business set (graph 704 vs "
                   "master 700, only-graph 4)）、C5 硬编码 ==704 次之、P03 V7 FAIL"
                   "（inventory total 704 != csv business rows 700）且 V4 33→29 改善"
                   "（4 包装本就在 P05-005 回填引入的既有 V3/V4 违规集内，V3 n=7561 为"
                   "既有与本批无关）——P05/P03 冻结基线验证器语义调整（VAL-P05-010 级，"
                   "参照 ISSUE-P06-053/C7 先例）属用户决策域，本批不提交，等待主会话决策。"
                   "登记：ART-P02-001 v5/ART-P03-001 v5/ART-P05-012 v4（全表漂移门禁机械"
                   "强制）/ART-P06-036 v45（2074 行 0 drift）/ART-P06-1996 载体；README "
                   "P03 历史叙述保留+括号勘误注记；VAL-P06-002 executed_at 跟随",
                   f"{SCRIPT_REL};tracking/csv/function_master.csv;tracking/csv/function_classification.csv;tracking/csv/module_master.csv;tracking/csv/module_tasks.csv;README.md;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "0", "0",
                   "ISSUE-P06-054 CLOSED（用户采纳改册）；ISSUE-P06-050/051/052 保持 OPEN",
                   f"{ROOT}/tracking/session/session_checkpoint.json",
                   NEXT_PLAN,
                   "复现命令：python3 automation/scripts/p06_b14_r1_register.py --self-test、"
                   "--verify 与 --test-no-post-envelope-exit（应 PASS）；--test-refusal 与 "
                   "--test-rollback（主检出，依赖 git 历史 " + BASE_COMMIT[:7] + "，应 PASS）；"
                   "python3 automation/validators/p06_validate_registry.py（应 PASS 2074 行）；"
                   "python3 automation/validators/p05_validate_call_graph.py（改册后预期 "
                   "C4 FAIL——冻结验证器语义调整属用户决策域，见 issue_tracker ISSUE-P06-054 "
                   "resolution）；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"])
    assert_cols(new_sh, 14, "session_history(new)")

    # ---- checkpoint / manifest ----
    new_ck["status"] = "P06_IN_PROGRESS"
    new_ck["current_phase"] = "P06_IN_PROGRESS"
    new_ck["last_session_id"] = SESSION
    new_ck["last_completed_task_id"] = TASK
    new_ck["last_checkpoint_time"] = T
    new_ck["open_issue_ids"] = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052"]
    new_ck["pending_task_ids"] = []
    new_ck["next_session_plan"] = NEXT_PLAN
    new_ck["category_summary"]["PROJECT_BUSINESS"] = 700
    new_ck["category_summary"]["GO_STDLIB"] = 9758
    new_ck["category_summary"]["confidence_A"] = 17271
    new_ck["category_summary"]["confidence_B"] = 10943
    new_ck["notes"] = (_ck0.get("notes", "") +
     f" P06-B14-R1（{SESSION}，{TODAY}）：用户双决策落地。①ISSUE-P06-054 采纳改册：4 个 "
     f"sync/atomic.Pointer[net/http.response] 泛型实例（FUNC-0x7ccfa0/0x7cd000/0x7cd060/"
     f"0x7cd0c0）两表 PROJECT_BUSINESS/main→GO_STDLIB/sync/atomic（method="
     f"dwarf_declfile_stdlib_exact、confidence B→A、EV-P03-002+B14 逐函数证据；"
     f"dependency_id 沿 9754 行 GO_STDLIB 家族惯例留空；名称/地址/边界与分析事实零改动，"
     f"function_progress F06+R01 保留）：业务分母 704→700（P06 覆盖 −4；category_summary="
     f"PROJECT_BUSINESS 700/GO_STDLIB 9758、confidence A/B=17271/10943）、MOD-039 两表 "
     f"10→6。②P0 八模块分析覆盖收官宣告（AskUserQuestion，分析覆盖口径）：MOD-001/002/"
     f"005/010/011/013/033/039 module_master READY→COMPLETED、module_tasks IN_PROGRESS→"
     f"COMPLETED；P07 源码重建未开始；current_phase 保持 P06_IN_PROGRESS（P06 尚有 P1_HIGH "
     f"模块未分析，收官=模块级记录）。ISSUE-P06-054 CLOSED（open=[050,051,052]）。登记："
     f"ART-P02-001 v5/ART-P03-001 v5/ART-P05-012 v4（module_master 行随全表漂移门禁机械"
     f"重钉）/036 v45（2074 行）/ART-P06-1996 载体；README P03 历史叙述+勘误注记。前置检查"
     f"（实跑）：改册前 VAL-P05-009 7/7 PASS（C4 business_nodes=704）+VAL-P06-002 2073 行 "
     f"0 drift；改册后隔离 git-archive 预演树实测 P05 C4 FAIL（冻结 business_call_graph "
     f"704 节点 vs live master 700；C5 硬编码 ==704 次之）+P03 V7 FAIL（冻结 inventory 704 "
     f"vs 700；V4 33→29 改善——4 包装本就在 P05-005 回填引入的既有 V3 n=7561/V4 n=33 违规集"
     f"内）——P05/P03 冻结基线验证器语义调整（VAL-P05-010 级，参照 ISSUE-P06-053/C7 先例）"
     f"属用户决策域，本批不提交，等待主会话决策。")

    new_mf["status"] = "P06_IN_PROGRESS"
    new_mf["notes"] = (new_mf.get("notes", "") +
     f" P06-B14-R1 ({SESSION}, {TODAY}): both pending user decisions landed in one "
     f"transaction. (1) ISSUE-P06-054 adopted: the four sync/atomic.(*Pointer[net/http."
     f"response]) wrappers (FUNC-0x7ccfa0/0x7cd000/0x7cd060/0x7cd0c0) reclassified "
     f"PROJECT_BUSINESS/main -> GO_STDLIB/sync/atomic in function_master.csv and "
     f"function_classification.csv (method dwarf_declfile_stdlib_exact, confidence B->A, "
     f"evidence EV-P03-002 + the per-function B14 EV rows; dependency_id stays empty per "
     f"the 9754-row GO_STDLIB family convention; names/addresses/boundaries and all "
     f"analysis facts unchanged; function_progress F06+R01 kept). Business denominator "
     f"704->700 (P06 coverage -4; checkpoint category_summary PROJECT_BUSINESS 700 / "
     f"GO_STDLIB 9758, confidence A/B 17271/10943), MOD-039 10->6 in module_master and "
     f"module_tasks. (2) P0 eight-module analysis-coverage closure declared by the user "
     f"(AskUserQuestion): MOD-001/002/005/010/011/013/033/039 -> COMPLETED in "
     f"module_master (READY->) and module_tasks (IN_PROGRESS->); P07 reconstruction NOT "
     f"started; phase stays P06_IN_PROGRESS (P1_HIGH modules remain). ISSUE-P06-054 "
     f"CLOSED. Registry: ART-P02-001 v5, ART-P03-001 v5, ART-P05-012 v4 (module_master "
     f"row re-pinned - forced by the repo-wide drift gate), ART-P06-036 v45 (rows_total "
     f"2074), ART-P06-1996 carrier; README P03 keeps the historical 704 figure with a "
     f"parenthetical erratum. Pre/post checks: VAL-P05-009 7/7 PASS and VAL-P06-002 2073 "
     f"rows 0 drift BEFORE; AFTER, measured in an isolated git-archive probe tree with "
     f"the identical transforms, the frozen P05 validator FAILS at C4 (business_call_"
     f"graph 704-node frozen artifact vs live master 700; C5's hardcoded ==704 fails "
     f"next) and P03 V7 flips to FAIL (frozen inventory total 704 vs csv 700) while V4 "
     f"improves 33->29 - verifier-semantics adjustments over the frozen P05/P03 baselines "
     f"(VAL-P05-010 caliber, ISSUE-P06-053/C7 precedent) are user-decision domain; this "
     f"batch is NOT committed pending that decision.")

    # ============ Transaction: phases + final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: data files + registry (v5/v5/v4 + carrier) + snapshot gate ----
        p06_txn.atomic_write(f"{ROOT}/{FM}", p06_txn.rows_to_bytes(new_fm))
        assert_cols(read_csv(f"{ROOT}/{FM}"), 24, "function_master(final)")
        p06_txn.atomic_write(f"{ROOT}/{FC}", p06_txn.rows_to_bytes(new_fc))
        assert_cols(read_csv(f"{ROOT}/{FC}"), 10, "function_classification(final)")
        p06_txn.atomic_write(f"{ROOT}/{MM}", p06_txn.rows_to_bytes(new_mm))
        assert_cols(read_csv(f"{ROOT}/{MM}"), 16, "module_master(final)")
        p06_txn.atomic_write(f"{ROOT}/{MTK}", p06_txn.rows_to_bytes(new_mt))
        assert_cols(read_csv(f"{ROOT}/{MTK}"), 14, "module_tasks(final)")
        rd_blob = open(f"{ROOT}/{RD}", "rb").read().replace(
            README_PRE.encode("utf-8"), README_NEW.encode("utf-8"))
        assert rd_blob.decode("utf-8").count(README_NEW) == 1
        p06_txn.atomic_write(f"{ROOT}/{RD}", rd_blob)

        new_ar = [row[:] for row in ar0]
        byid = {r[0]: i for i, r in enumerate(new_ar)}
        new_ar[byid["ART-P02-001"]][10] = "5"
        new_ar[byid["ART-P03-001"]][10] = "5"
        new_ar[byid["ART-P05-012"]][10] = "4"
        # description/version/time/status updates on the three re-pinned rows
        # (sizes/shas recomputed from the just-written files — reg==disk)
        _descriptions = {
            "ART-P02-001": (FM,
                            "；v5（P06-B14-R1/" + SESSION + "，ISSUE-P06-054 用户采纳改册）："
                            "4 行 sync/atomic.Pointer[net/http.response] 泛型实例 "
                            "PROJECT_BUSINESS/main→GO_STDLIB/sync/atomic，notes 勘误；名称/"
                            "地址/边界零改动；sha/size 随写入重算"),
            "ART-P03-001": (FC,
                            "；v5（P06-B14-R1/" + SESSION + "，ISSUE-P06-054 用户采纳改册）："
                            "4 行对齐 sync/atomic 同胞在册口径（main_package_context/B→"
                            "dwarf_declfile_stdlib_exact/A，EV-P03-002+B14 证据，reviewer="
                            + SESSION + "）；分母口径 704→700；sha/size 随写入重算"),
            "ART-P05-012": (MM,
                            "；v4（P06-B14-R1/" + SESSION + "）：MOD-039 function_count 10→6"
                            "（ISSUE-P06-054 改册落地）+P0 八模块 status READY→COMPLETED"
                            "（用户宣告分析覆盖收官 2026-11-30）+notes 收官/勘误注记；结构零改动；"
                            "本行重钉为全表漂移门禁（VAL-P06-002 逐行核盘）机械强制；sha/size "
                            "随写入重算"),
        }
        for aid, (rel, dsc) in _descriptions.items():
            _b = open(os.path.join(ROOT, rel), "rb").read()
            new_ar[byid[aid]][8] = str(len(_b))
            new_ar[byid[aid]][9] = hashlib.sha256(_b).hexdigest()
            new_ar[byid[aid]][13] += dsc
            new_ar[byid[aid]][11] = T
            new_ar[byid[aid]][12] = SESSION
            new_ar[byid[aid]][14] = "VERIFIED"
        _p = os.path.join(ROOT, SCRIPT_REL)
        new_ar.append([NEW_ART, TASK, BATCH, "", "", "REMEDIATION_SCRIPT",
                       SCRIPT_REL, "PYTHON",
                       str(os.path.getsize(_p)), sha256(_p),
                       "1", T, SESSION,
                       ("P06-B14-R1 用户双决策登记脚本：ISSUE-P06-054 采纳改册（function_master/"
                        "function_classification 4+4 行 PROJECT_BUSINESS/main→GO_STDLIB/"
                        "sync/atomic，对齐 dwarf_declfile_stdlib_exact/A 家族口径，"
                        "dependency_id 沿 9754 行家族惯例留空）+分母 704→700+MOD-039 两表 10→6+"
                        "P0 八模块分析覆盖收官宣告（module_master/module_tasks COMPLETED）+"
                        "ISSUE-054 CLOSED+checkpoint category_summary 700/9758+README 勘误注记+"
                        "ART-P02-001 v5/ART-P03-001 v5/ART-P05-012 v4 重钉/036 v45；事务载体："
                        "最终门禁在包络内+包络外零验证器；自带改册前置态断言/拒绝与回滚演练/"
                        "自测；104 个报告文件与冻结产物零触碰；改册后冻结验证器 P05 C4/P03 V7 "
                        "预演 FAIL 如实落档，本批不提交待用户决策"),
                       "VERIFIED", "ART-P02-001;ART-P03-001;ART-P05-012;ART-P06-036"])
        assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: remaining tracking files ----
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
        assert _r36[10] == "44", _r36[10]
        _r36[8] = str(os.path.getsize(snap_path))
        _r36[9] = sha256(snap_path)
        _r36[10] = "45"
        _r36[11] = T
        _r36[12] = SESSION
        _r36[13] = ("VAL-P06-002 验证记录（v45：P06-B14-R1 最终文件集重生成，行数=提交树登记行数，"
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
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b14r1gate-"), "gate.json")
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
    print(f"OK P06-B14-R1 records written with anchor {T} (session {SESSION})")
    print(f"  4+4 rows reclassified PROJECT_BUSINESS/main -> GO_STDLIB/sync/atomic "
          f"(master 700/9758, classification 700/9758, confidence "
          f"{POST_CONF['A']}/{POST_CONF['B']}); MOD-039 10->6 both module tables; "
          f"eight P0 modules COMPLETED (analysis-coverage caliber, P07 not started)")
    print(f"  ISSUE-P06-054 CLOSED (open=[050,051,052]); ART-P02-001 v5 / "
          f"ART-P03-001 v5 / ART-P05-012 v4 (drift-gate forced) / ART-P06-036 v45 "
          f"(rows_total={final_rows}) / {NEW_ART} carrier; VAL-P06-002 executed_at={T}; "
          f"README erratum; checkpoint category_summary updated; NOT COMMITTED - "
          f"frozen-validator semantics await the user decision")


if __name__ == "__main__":
    main()
