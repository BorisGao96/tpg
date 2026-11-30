#!/usr/bin/env python3
"""P06-B14-R1 validator-upgrade registration (user decision: upgrade BOTH
validators, then close out in one commit).

Carries the two upgraded validators into the ledger in one transactional
envelope (the R1 registration itself already ran; see
p06_b14_r1_register.py / ART-P06-1996):

 1. p05_validate_call_graph.py -> VAL-P05-010: C4 business closure now
    asserts frozen-704 graph == live-700 ∪ RECLASS_DELTA_054 (the four
    ISSUE-P06-054 wrappers, pinned, disjoint from live) and the live total ==
    frozen 704 - len(delta); C5 uses the same LIVE_BUSINESS_TOTAL; C1-C3/
    C6/C7 unchanged; --self-test extended to 8 cases. This script runs its
    --self-test and its main() in the production tree (7/7 PASS), rewriting
    p05_call_graph_validation.json (ART-P05-013 v9) and
    p05_validator_selftest.json (ART-P05-014 v4).
 2. p03_validate_classification.py -> VAL-P03-002: V3 aligns autogen FORM vs
    owning-package CATEGORY (GENERATED method families or package_path_*
    attribution sanctioned); V4 sanctions decl/pkg divergence only when
    review-flagged or in the pinned BACKFILL_DECL_DIVERGENCE inventory
    (29 rows per ISSUE-P02-001; conf=B asserted; stale pins refuse); V7
    compares the frozen inventory total (704) against live rows (700) +
    the pinned delta (4); the report is deterministic (--executed-at);
    --self-test 7 cases. This script runs both in the production tree
    (11/11 PASS), rewriting p03_validation_report.json (ART-P03-008 v3)
    and appending the VAL-P03-002 row to validation_results.csv.
 3. validation_results: the VAL-P05-010 row is appended by THIS script;
    the VAL-P05-009 row gains the superseded note (house pattern).
 4. artifact_registry: ART-P05-013 v9, ART-P05-014 v4, ART-P03-007 v3,
    ART-P03-008 v3 re-pinned (reg==disk), ART-P06-1997 carrier for THIS
    script, ART-P06-036 v46 (rows_total 2075 = 2074 + carrier).
 5. checkpoint/manifest R1 supplement paragraphs (VAL-P05-010/VAL-P03-002,
    delta-pinning semantics, V3/V4/V7 diagnosis = stale caliber, not data
    defects); session_history S-20261130-003 row and project_tasks
    P06-B14-R1 row gain the upgrade summary.

Drill note: the pre-state of this run is the UNCOMMITTED R1 working tree, so
the isolated drill tree is built as git archive 8c1a095 + the R1 script run
at its anchor (reproducing the R1-post state in the tree) + the upgraded
validators + THIS script - the working-tree pre-state cannot come from git
archive because R1 is not yet committed.

Discipline: save_states runs BEFORE the precondition self-tests (they write
the self-test json files), so every write from the first precondition to the
final gate is rollback-protected; ONE-SHOT guard; preconditions at the exact
R1-post state; final gate (p06 registry validator, all rows) INSIDE the
envelope; BaseException rollback; --self-test / --test-refusal /
--test-rollback / --test-no-post-envelope-exit; record timestamps == the
pinned commit anchor (argv[1]).

Usage: p06_b14_r1_val_upgrade.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --test-no-post-envelope-exit | --test-refusal |
            --test-rollback | --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261130-003"
TASK = "P06-B14-R1"
BATCH = "P06-B14"
R1_ANCHOR = "2026-11-30T03:30:22Z"  # the R1 registration's anchor (reproduced in drill trees)
R1_SCRIPT_REL = "automation/scripts/p06_b14_r1_register.py"
SCRIPT_REL = "automation/scripts/p06_b14_r1_val_upgrade.py"
P05_SCRIPT = "automation/validators/p05_validate_call_graph.py"
P03_SCRIPT = "automation/validators/p03_validate_classification.py"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
VR = "tracking/csv/validation_results.csv"
SH = "tracking/csv/session_history.csv"
PT = "tracking/csv/project_tasks.csv"
CK = "tracking/session/session_checkpoint.json"
MF = "config/project_manifest.json"
P05VAL = "analysis/modules/p05_call_graph_validation.json"
P05ST = "analysis/modules/p05_validator_selftest.json"
P03REP = "analysis/dependencies/p03_validation_report.json"
TOUCHED = [REG, SNAP, VR, SH, PT, CK, MF, P05VAL, P05ST, P03REP]
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "8c1a0952429a696ddaac1dffb0b3cb7280ba3cc7"  # pre-R1 tree
NEW_ART = "ART-P06-1997"
FINAL_ROWS = 2075
CK_MARKER = "P06-B14-R1 验证器升版补录（S-20261130-003"
P005_ROW = ["VAL-P05-010", "STATIC_CONSISTENCY", "PHASE", "P05",
            "P06-B14-R1 delta 对齐版验证器复算 7 项——C4 业务闭合改为冻结 704 节点集=="
            "live 700∪RECLASS_DELTA_054（ISSUE-P06-054 钉扎 4 泛型实例）且交集空、"
            "live 总数==700==冻结 704−len(delta)；C5 总数断言同源 LIVE_BUSINESS_TOTAL；"
            "C1 三类计数三方核对/C2 两分支字段级+集合完整性/C3 thunk/C6 路由 ELF 复算/"
            "C7 钉扎语义零变更；--self-test 扩展 C4/C5 用例（aligned 正对照+未列差异 "
            "C4/C5 负向+delta 篡改负向）",
            "linux/python3 -I 独立复算 + --self-test（8 用例）",
            "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd",
            "-", "7/7 PASS", "7/7 PASS", "PASS", "", "EV-P05-003",
            "ART-P05-013;ART-P05-014;ART-P05-001;ART-P05-010;ART-P02-001",
            None,  # executed_at = anchor, filled at build time
            "P06-B14-R1（用户决策）：054 采纳改册使冻结 P05 产物与 live 分类必然失配"
            "（改册后生产树实跑 FAIL 于 C4=graph 704 vs master 700 已复现落档）；"
            "C4/C5 对齐钉扎 delta，冻结产物零触碰；VAL-P05-009 superseded 保留"]
P009_SUPERSEDED = ("；P06-B14-R1 (S-20261130-003): superseded by VAL-P05-010 "
                   "(C4/C5 frozen-vs-live comparison aligned to the user-adopted "
                   "ISSUE-P06-054 reclassification via the pinned RECLASS_DELTA_054; "
                   "frozen artifacts untouched); 保留为历史")
CK_NOTE = (
    " P06-B14-R1 验证器升版补录（S-20261130-003，用户决策「P05+P03 一并升版」）："
    "VAL-P05-010（p05_validate_call_graph.py）C4 业务闭合改为冻结 704 节点集==live 700∪"
    "RECLASS_DELTA_054（ISSUE-P06-054 钉扎 4 泛型实例，交集空）、C5 总数断言同源 "
    "LIVE_BUSINESS_TOTAL=700，C1-C3/C6/C7 零变更，--self-test 8 用例（aligned 正对照+"
    "未列差异 C4/C5 负向+delta 篡改负向全拒绝），生产树实跑 7/7 PASS；VAL-P03-002"
    "（p03_validate_classification.py）V3 autogen 形态正交于归属类别（GENERATED 方法族 "
    "dwarf_autogenerated_decl/name_pattern_compiler_generated 或 package_path_* 归属法 "
    "sanctioned，其余拒绝）、V4 decl/pkg 偏差 sanction=review 标记或 BACKFILL_DECL_"
    "DIVERGENCE 29 行钉扎清单（ISSUE-P02-001 依据：sync/atomic.Pointer[T] 泛型实例 "
    "24 stdlib+4 third-party 宿主+1 httplib_filter 方法值包装——decl=起源/声明包、"
    "归属=宿主/实例化包，类别均正确、conf=B 断言、陈旧钉拒绝）、V7 冻结 inventory 总数=="
    "live 行数+054 delta 4，V1/V2/V5/V6/V8-V11 零变更，报告确定性化（去墙钟字段，"
    "--executed-at），--self-test 7 用例，生产树实跑 11/11 PASS；诊断结论：V3 n=7561/"
    "V4 n=33/V7 FAIL 均为「已采纳变更（回填+改册）vs 冻结口径」的结构性失配（口径过期），"
    "未发现真实数据缺陷（29 行偏差全数鉴别为泛型实例/方法值包装的宿主归属语义，类别正确）；"
    "冻结产物（business_call_graph/inventory 等）零触碰；ART-P05-013 v9/ART-P05-014 v4/"
    "ART-P03-007 v3/ART-P03-008 v3 重钉（reg==disk）；036 v46（2075 行）。")
MF_NOTE = (
    " P06-B14-R1 validator upgrade (S-20261130-003, user decision 'upgrade both'): "
    "VAL-P05-010 - C4 asserts frozen-704 graph == live-700 ∪ RECLASS_DELTA_054 "
    "(four ISSUE-P06-054 wrappers, pinned, disjoint from live; live total == frozen "
    "704 - len(delta)); C5 uses the same LIVE_BUSINESS_TOTAL; C1-C3/C6/C7 unchanged; "
    "--self-test 8 cases; 7/7 PASS in the production tree. VAL-P03-002 - V3 aligns "
    "autogen FORM vs owning-package CATEGORY (GENERATED method families or "
    "package_path_* sanctioned; anything else refuses); V4 sanctions decl/pkg "
    "divergence only when review-flagged or in the pinned BACKFILL_DECL_DIVERGENCE "
    "inventory (29 rows per ISSUE-P02-001: sync/atomic.Pointer[T] generic instances "
    "hosted in stdlib/third-party packages plus one httplib_filter method-value "
    "wrapper - decl file = origin, attribution = host; categories correct, conf=B "
    "asserted, stale pins refuse); V7 compares the frozen inventory total (704) "
    "against live rows (700) + the pinned delta (4); V1/V2/V5/V6/V8-V11 unchanged; "
    "the report is deterministic (--executed-at); --self-test 7 cases; 11/11 PASS. "
    "Diagnosis: V3 n=7561 / V4 n=33 / V7 FAIL were structural stale-caliber "
    "mismatches against adopted changes (backfill + reclassification), no real data "
    "defects. Frozen artifacts untouched. ART-P05-013 v9 / ART-P05-014 v4 / "
    "ART-P03-007 v3 / ART-P03-008 v3 re-pinned; ART-P06-036 v46 (rows_total 2075).")
SH_NOTE = (
    "；验证器升版补录（同会话，用户决策「P05+P03 一并升版」）：VAL-P05-010（C4/C5 钉扎 "
    "delta 对齐：冻结 704==live 700∪054 delta，自测 8 用例，生产树 7/7 PASS）+"
    "VAL-P03-002（V3 autogen 形态/归属法正交化+V4 29 行偏差钉扎清单 BACKFILL_DECL_"
    "DIVERGENCE（ISSUE-P02-001）+V7 冻结总数==live+delta+报告确定性化，自测 7 用例，"
    "生产树 11/11 PASS）；诊断结论=V3 n=7561/V4 n=33/V7 均口径过期非数据缺陷；"
    "ART-P05-013 v9/P05-014 v4/P03-007 v3/P03-008 v3 重钉；036 v46（2075 行）")
SH_REPRO_APPEND = ("；python3 automation/validators/p05_validate_call_graph.py"
                   "（VAL-P05-010 应 7/7 PASS）与 p03_validate_classification.py "
                   "--executed-at <锚点>（VAL-P03-002 应 11/11 PASS）与两者 --self-test"
                   "（应 PASS）")
PT_NOTE = ("；验证器升版补录（用户决策「一并升版」）：VAL-P05-010+VAL-P03-002 落地"
           "（C4/C5、V3/V4/V7 钉扎 delta 对齐；29 行偏差钉扎清单；诊断=口径过期非数据缺陷；"
           "报告确定性化）；ART-P05-013 v9/P05-014 v4/P03-007 v3/P03-008 v3 重钉；"
           "036 v46（2075 行）")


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


def run_self_test():
    _bad = ["x"] * 15
    try:
        assert_cols([["h"] * 16, _bad], 16, "selftest-negative-16col-vr")
        sys.exit("SELF-TEST FAIL: 15-col validation_results row accepted")
    except SystemExit as e:
        if "col mismatch" not in str(e):
            raise
    try:
        for n in (13, 14, 15, 16):
            assert_cols([["h"] * n, ["ok"] * n], n, f"selftest-positive-{n}col")
    except SystemExit as e:
        sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
    assert len(P005_ROW) == 16 and P005_ROW[14] is None
    print("SELF-TEST PASS: assert_cols rejects 15-col validation_results rows and "
          "accepts well-formed rows; the VAL-P05-010 row template is 16 columns with "
          "the executed_at slot unfilled at build definition")
    return


# ------------------------------ drills --------------------------------------

def _overlay_test_tree(td):
    """Drill tree = git archive BASE_COMMIT + the R1 script run at its anchor
    (reproduces the uncommitted R1-post pre-state) + version-pinned shared
    scripts + the two upgraded validators + THIS script."""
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
    # R1 script + run it at its anchor -> the R1-post pre-state in the tree
    # (must run BEFORE the upgraded validators are overlaid: the archive's
    # registry pins the pre-upgrade p03 bytes, so the snapshot gate inside
    # the R1 run needs the pristine validator files)
    blob = open(os.path.join(ROOT, R1_SCRIPT_REL), "rb").read()
    dst = os.path.join(td, R1_SCRIPT_REL)
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    open(dst, "wb").write(blob)
    r = subprocess.run([sys.executable, "-I", os.path.join(td, R1_SCRIPT_REL),
                        R1_ANCHOR, "--root", td], capture_output=True, text=True, cwd=td)
    if r.returncode != 0:
        sys.exit(f"ROLLBACK-TEST FAIL: R1 script failed in the drill tree: "
                 f"{r.stderr[-500:]}")
    for rel in (SCRIPT_REL, P05_SCRIPT, P03_SCRIPT):
        blob = open(os.path.join(ROOT, rel), "rb").read()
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
    td = tempfile.mkdtemp(prefix="b14r1valrefusal-")
    try:
        # scenario a: pre-existing ART-P06-1997 carrier -> ONE-SHOT GUARD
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
        # scenario b: registry 036 version regressed to v44 -> PRECONDITION
        _overlay_test_tree(td)
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        hit = [i for i, r_ in enumerate(rows) if r_ and r_[0] == "ART-P06-036"]
        assert len(hit) == 1
        rows[hit[0]][10] = "44"
        _write_csv(regp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-b FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRECONDITION REFUSAL" in r.stderr, \
            f"REFUSAL-b FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        print("REFUSAL-TEST PASS: pre-seeded ART-P06-1997 carrier -> ONE-SHOT GUARD "
              "refusal; registry 036 regressed to v44 -> PRECONDITION REFUSAL; both "
              "runs left every TOUCHED file byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="b14r1valrollback-")
    try:
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        base_counts = {x: len(base[x].splitlines()) for x in (REG, VR, SH, PT)}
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

    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit("usage: p06_b14_r1_val_upgrade.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert iso_ok(T), T

    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    if "--test-rollback" in args:
        run_test_rollback(T)
        return
    inject_gate = "--inject-final-gate" in args

    # ---- ONE-SHOT pre-flight ----
    _hits = []
    if any(r and r[0] == NEW_ART for r in ar0[1:]):
        _hits.append(f"artifact_registry: {NEW_ART}")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    if any(r and r[0] == "VAL-P05-010" for r in _vr0[1:]):
        _hits.append("validation_results: VAL-P05-010 row already present")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_MARKER in _ck0.get("notes", ""):
        _hits.append("checkpoint: validator-upgrade paragraph already present")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: continue exactly from the R1-post state ----
    if _ck0.get("last_completed_task_id") != TASK \
            or _ck0.get("current_batch_id") != BATCH \
            or _ck0.get("last_session_id") != SESSION:
        sys.exit(f"PRECONDITION REFUSAL: checkpoint not at the R1 state "
                 f"(last={_ck0.get('last_completed_task_id')}, "
                 f"batch={_ck0.get('current_batch_id')}, "
                 f"session={_ck0.get('last_session_id')})")
    if _ck0.get("pending_task_ids") != [] \
            or _ck0.get("open_issue_ids") != ["ISSUE-P06-050", "ISSUE-P06-051",
                                              "ISSUE-P06-052"]:
        sys.exit(f"PRECONDITION REFUSAL: pending/open drifted "
                 f"(pending={_ck0.get('pending_task_ids')}, "
                 f"open={_ck0.get('open_issue_ids')})")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if not any(r and r[0] == SESSION for r in _sh0[1:]):
        sys.exit(f"PRECONDITION REFUSAL: session_history row {SESSION} missing "
                 f"(the R1 registration must run first)")
    _it0 = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    assert_cols(_it0, 17, "issue_tracker(pre)")
    _i54 = [r for r in _it0[1:] if r and r[0] == "ISSUE-P06-054"]
    if not _i54 or _i54[0][8] != "CLOSED":
        sys.exit("PRECONDITION REFUSAL: ISSUE-P06-054 not CLOSED (R1 state required)")
    _r036 = reg_byid.get("ART-P06-036")
    _r002 = reg_byid.get("ART-P02-002")
    _rp2 = reg_byid.get("ART-P02-001")
    _rp3 = reg_byid.get("ART-P03-001")
    _rp5 = reg_byid.get("ART-P05-012")
    _r013 = reg_byid.get("ART-P05-013")
    _r014 = reg_byid.get("ART-P05-014")
    _rp07 = reg_byid.get("ART-P03-007")
    _rp08 = reg_byid.get("ART-P03-008")
    if (_r036 is None or _r036[10] != "45" or _r002 is None or _r002[10] != "18"
            or _rp2 is None or _rp2[10] != "5" or _rp3 is None or _rp3[10] != "5"
            or _rp5 is None or _rp5[10] != "4" or _r013 is None or _r013[10] != "8"
            or _r014 is None or _r014[10] != "3" or _rp07 is None or _rp07[10] != "2"
            or _rp08 is None or _rp08[10] != "2"):
        sys.exit(f"PRECONDITION REFUSAL: registry base versions drifted "
                 f"(036={_r036 and _r036[10]}, 002={_r002 and _r002[10]}, "
                 f"P02-001={_rp2 and _rp2[10]}, P03-001={_rp3 and _rp3[10]}, "
                 f"P05-012={_rp5 and _rp5[10]}, P05-013={_r013 and _r013[10]}, "
                 f"P05-014={_r014 and _r014[10]}, P03-007={_rp07 and _rp07[10]}, "
                 f"P03-008={_rp08 and _rp08[10]})")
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
    # the upgraded validators must be on disk (semantic markers), and their
    # VR pre-state must be pre-upgrade
    for rel, marker in ((P05_SCRIPT, "VAL-P05-010"), (P03_SCRIPT, "VAL-P03-002")):
        if marker not in open(os.path.join(ROOT, rel), encoding="utf-8").read():
            sys.exit(f"PRECONDITION REFUSAL: {rel} does not carry the {marker} "
                     f"upgrade — apply the validator upgrades first")
    _v059 = [r for r in _vr0[1:] if r and r[0] == "VAL-P05-009"]
    if len(_v059) != 1 or P009_SUPERSEDED[1:] in _v059[0][15]:
        sys.exit("PRECONDITION REFUSAL: VAL-P05-009 row missing or already "
                 "marked superseded")

    final_rows = len(ar0) - 1 + 1  # + the carrier row
    assert final_rows == FINAL_ROWS, final_rows

    # ==== save_states FIRST: every write below (precondition self-tests
    # included) is rollback-protected ====
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- run the upgraded validators in the production tree ----
        r = subprocess.run([sys.executable, "-I", os.path.join(ROOT, P05_SCRIPT),
                            "--self-test"], capture_output=True, text=True, cwd=ROOT)
        if r.returncode != 0:
            sys.exit(f"FATAL: p05 --self-test failed (rc={r.returncode}): "
                     f"{r.stdout[-300:]}{r.stderr[-300:]}")
        r = subprocess.run([sys.executable, "-I", os.path.join(ROOT, P05_SCRIPT)],
                           capture_output=True, text=True, cwd=ROOT)
        if r.returncode != 0 or "VAL-P05-010: 7/7 PASS" not in r.stdout:
            sys.exit(f"FATAL: p05 main failed (rc={r.returncode}): "
                     f"{r.stdout[-400:]}{r.stderr[-400:]}")
        r = subprocess.run([sys.executable, "-I", os.path.join(ROOT, P03_SCRIPT),
                            "--self-test"], capture_output=True, text=True, cwd=ROOT)
        if r.returncode != 0:
            sys.exit(f"FATAL: p03 --self-test failed (rc={r.returncode}): "
                     f"{r.stdout[-300:]}{r.stderr[-300:]}")
        r = subprocess.run([sys.executable, "-I", os.path.join(ROOT, P03_SCRIPT),
                            "--executed-at", T], capture_output=True, text=True, cwd=ROOT)
        if r.returncode != 0 or '"overall": "PASS"' not in r.stdout:
            sys.exit(f"FATAL: p03 main failed (rc={r.returncode}): "
                     f"{r.stdout[-400:]}{r.stderr[-400:]}")

        # ---- validation_results: append VAL-P05-010 + supersede 009 ----
        vr = read_csv(f"{ROOT}/{VR}")
        assert_cols(vr, 16, "validation_results(post-validators)")
        _p03row = [x for x in vr[1:] if x and x[0] == "VAL-P03-002"]
        if len(_p03row) != 1 or _p03row[0][14] != T or _p03row[0][10] != "PASS":
            sys.exit(f"PRECONDITION REFUSAL: VAL-P03-002 row state drifted "
                     f"(n={len(_p03row)}, executed_at={_p03row and _p03row[0][14]}, "
                     f"result={_p03row and _p03row[0][10]})")
        new_vr = [row[:] for row in vr]
        row = P005_ROW[:]
        row[14] = T
        new_vr.append(row)
        v9i = [i for i, r_ in enumerate(new_vr[1:], 1) if r_ and r_[0] == "VAL-P05-009"]
        assert len(v9i) == 1
        new_vr[v9i[0]][15] += P009_SUPERSEDED
        assert_cols(new_vr, 16, "validation_results(new)")

        # ---- checkpoint / manifest / session_history / project_tasks ----
        new_ck = json.loads(json.dumps(_ck0))
        new_ck["last_checkpoint_time"] = T
        new_ck["notes"] = _ck0.get("notes", "") + CK_NOTE
        new_mf = json.loads(json.dumps(_mf0))
        new_mf["notes"] = _mf0.get("notes", "") + MF_NOTE
        new_sh = [row[:] for row in _sh0]
        _si = [i for i, r_ in enumerate(new_sh) if r_ and r_[0] == SESSION]
        assert len(_si) == 1
        new_sh[_si[0]][6] += SH_NOTE
        new_sh[_si[0]][13] += SH_REPRO_APPEND
        _pt0 = read_csv(f"{ROOT}/{PT}")
        assert_cols(_pt0, 15, "project_tasks(pre)")
        new_pt = [row[:] for row in _pt0]
        _pi = [i for i, r_ in enumerate(new_pt) if r_ and r_[0] == TASK]
        assert len(_pi) == 1
        new_pt[_pi[0]][14] += PT_NOTE

        # ---- registry: re-pin the four upgraded artifacts + carrier ----
        new_ar = [row[:] for row in ar0]
        byid = {r[0]: i for i, r in enumerate(new_ar)}
        new_ar[byid["ART-P05-013"]][10] = "9"
        new_ar[byid["ART-P05-014"]][10] = "4"
        new_ar[byid["ART-P03-007"]][10] = "3"
        new_ar[byid["ART-P03-008"]][10] = "3"
        _descriptions = {
            "ART-P05-013": (P05VAL,
                            "；v9（P06-B14-R1/" + SESSION + "，VAL-P05-010）：C4 业务闭合对齐 "
                            "ISSUE-P06-054 钉扎 delta（冻结 704==live 700∪4 且交集空）、C5 总数"
                            "同源 LIVE_BUSINESS_TOTAL；C1-C3/C6/C7 零变更；--self-test 8 用例；"
                            "本文件随升版重生成重钉"),
            "ART-P05-014": (P05ST,
                            "；v4（P06-B14-R1/" + SESSION + "，VAL-P05-010）：自测扩展至 8 用例"
                            "（C4/C5 delta 正负对照：aligned 正对照/未列差异 C4+C5 负向/delta "
                            "篡改负向）"),
            "ART-P03-007": (P03_SCRIPT,
                            "；v3（P06-B14-R1/" + SESSION + "，VAL-P03-002）：V3 autogen 形态/"
                            "归属法正交化（GENERATED 方法族或 package_path_* sanctioned）、V4 "
                            "BACKFILL_DECL_DIVERGENCE 29 行钉扎清单（ISSUE-P02-001，conf=B "
                            "断言+陈旧钉拒绝）、V7 冻结总数==live+054 delta；V1/V2/V5/V6/V8-V11 "
                            "零变更；报告确定性化（--executed-at）；--self-test 7 用例；sha/size "
                            "随升版重算"),
            "ART-P03-008": (P03REP,
                            "；v3（P06-B14-R1/" + SESSION + "，VAL-P03-002）：报告确定性化"
                            "（validation_id/history 字段，去 generated_at 墙钟字段）；11 检查"
                            "全 PASS（V3/V4/V7 对齐语义）"),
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
        new_ar.append([NEW_ART, TASK, BATCH, "", "", "REGISTRATION_SCRIPT",
                       SCRIPT_REL, "PYTHON",
                       str(os.path.getsize(_p)), sha256(_p),
                       "1", T, SESSION,
                       ("P06-B14-R1 验证器升版登记脚本（用户决策「P05+P03 一并升版」）：运行升级后"
                        "验证器（VAL-P05-010 7/7+VAL-P03-002 11/11，各自 --self-test 全 PASS）+"
                        "validation_results 追加 VAL-P05-010 行/009 superseded 注记+ART-P05-013 "
                        "v9/P05-014 v4/P03-007 v3/P03-008 v3 重钉+036 v46（2075 行）+checkpoint/"
                        "manifest/session_history/project_tasks R1 补录段；事务载体：save_states "
                        "先于前置自测（全部写入受回滚保护）+最终门禁在包络内；隔离演练树=git "
                        "archive 8c1a095+R1 脚本按其锚点重放（未提交 R1 态的还原）+升版覆盖；"
                        "诊断=V3/V4/V7 口径过期非数据缺陷（29 行偏差=泛型实例/方法值包装宿主归属）"),
                       "VERIFIED", "ART-P05-013;ART-P05-014;ART-P03-007;ART-P03-008;ART-P06-036"])
        assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)

        # ---- Phase 2 writes: data files, then registry + snapshot gate ----
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{CK}",
                             json.dumps(new_ck, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/{MF}",
                             json.dumps(new_mf, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/{PT}", p06_txn.rows_to_bytes(new_pt))
        assert_cols(read_csv(f"{ROOT}/{PT}"), 15, "project_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{REG}", p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", f"{ROOT}/{SNAP}", "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, f"{ROOT}/{SNAP}", final_rows, T)

        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        _r36 = new_ar[byid2["ART-P06-036"]]
        assert _r36[10] == "45", _r36[10]
        _r36[8] = str(os.path.getsize(f"{ROOT}/{SNAP}"))
        _r36[9] = sha256(f"{ROOT}/{SNAP}")
        _r36[10] = "46"
        _r36[11] = T
        _r36[12] = SESSION
        _r36[13] = ("VAL-P06-002 验证记录（v46：P06-B14-R1 验证器升版最终文件集重生成，行数=提交树"
                    "登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；"
                    "语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        _r36[14] = "VERIFIED"
        p06_txn.atomic_write(f"{ROOT}/{REG}", p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(f"{ROOT}/{REG}"), 16, "artifact_registry(final)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate_rc = 1  # test-only injection (identical production code path)
        if not inject_gate:
            gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                                  capture_output=True, text=True)
            gate_rc = gate.returncode
            if gate_rc != 0:
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b14r1valgate-"), "gate.json")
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
    print(f"OK P06-B14-R1 validator upgrade written with anchor {T} (session {SESSION})")
    print(f"  VAL-P05-010 7/7 PASS + VAL-P03-002 11/11 PASS (production tree, "
          f"--self-tests green); VAL-P05-009 marked superseded")
    print(f"  ART-P05-013 v9 / ART-P05-014 v4 / ART-P03-007 v3 / ART-P03-008 v3 "
          f"re-pinned; ART-P06-1997 carrier; ART-P06-036 v46 (rows_total={final_rows}); "
          f"checkpoint/manifest/session_history/project_tasks R1 supplement paragraphs")


if __name__ == "__main__":
    main()
