#!/usr/bin/env python3
"""P06-B1-R15 remediation: the R14 injection test made FULL-FIDELITY
(audit S-20261126-020, single P1 — the saved lesson: a test's declared
coverage must equal its actual executed coverage). v2 per audit R16-P1.

R15 finding: p06_b1_r14_remediate.py v1's --test-final-gate-failure updated
only the ART-P06-049 row; `if not test_mode` excluded the ART-P06-050
append, the ISSUE-P06-030/P06-B1-R14/S-20261126-019 appends and the
checkpoint/manifest/validation updates from test mode, so Phase 3 wrote
un-appended copies — the rollback of real appended rows was never
exercised. Fixed: R14 script v2 makes its injection mode FULL-FIDELITY via
the identical production code path (requires --root pointing at an isolated
pre-R14 checkout because the production one-shot already ran).

R16 finding (v2): this script's --test-r14-replay overlaid the isolated
tree with the R14 script bytes from e5f0532 — i.e. the defective R14 v1.
(The overlay was registered by hash only and never executed — the EXECUTED
injection code was the working-tree v2 file — but neither the code nor the
records drew that distinction, so the replay's version basis was invalid.)
v2 overlays the CURRENT R13/R14 script files instead and adds VERSION
PINNING: each overlay's sha256 and size must equal the live ART-P06-049 v2
/ ART-P06-050 v2 registrations, or the replay refuses to run.

--test-r14-replay (v2) builds the isolated tree (git archive of the R13
commit b3d2386… + the two pinned current script files), runs the R14 v2
injection twice with the production anchor 2026-11-26T04:11:24Z (the second
run proves retry after rollback), then asserts: all 8 TOUCHED files
byte-identical to their pre-run state after rollback; the changeset —
captured inside the envelope before the injected failure — after
normalizing the temp root path: the six tracking/config files byte-equal to
the committed R14 production tree (e5f0532…, the fidelity target); the
snapshot byte-equal after root_used normalization with sha256 equal to the
production 036 row sha; the registry row-for-row equal to the production
tree except the 036 row's size/sha (hash the temp snapshot by construction)
and the 050 row's size/sha (the replay registers the CURRENT v2 content —
pinned to the live registration instead), both re-verified by explicit sha
assertions.

v1 production run: registered ART-P06-050 v2, ART-P06-051 (this file, now
v2 via the R16 round), ART-P06-036 v13; closed ISSUE-P06-031 (erratum added
by the R16 round). The production path (no test flags) is unchanged and
refused by the one-shot guard on the primary checkout.

ONE-SHOT: complete four-marker pre-flight before any write; the final gate
runs INSIDE the BaseException envelope (no validator after # POST-ENVELOPE).
Usage: p06_b1_r15_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
"""
import csv, hashlib, io, json, os, subprocess, sys, tarfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261126-020"
TASK = "P06-B1-R15"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
TOUCHED = [REG, SNAP,
           "tracking/csv/issue_tracker.csv",
           "tracking/csv/project_tasks.csv",
           "tracking/csv/session_history.csv",
           "tracking/csv/validation_results.csv",
           "tracking/session/session_checkpoint.json",
           "config/project_manifest.json"]
BASE_COMMIT = "b3d238685065e5016453ea43a6eb7559aec85f19"   # R13 commit (pre-R14 tracking state)
PROD_COMMIT = "e5f0532b9e238242f5e6698a7c0cbe68e81045f2"   # R14 commit (production tree)
PROD_ANCHOR = "2026-11-26T04:11:24Z"                        # R14 production run anchor

def sha256(path):
    return hashlib.sha256(open(path, "rb").read()).hexdigest()

def read_csv(p):
    return list(csv.reader(open(p, newline="", encoding="utf-8")))

def assert_cols(rows, n, name):
    bad = [i for i, r in enumerate(rows) if len(r) != n]
    if bad:
        sys.exit(f"FATAL: {name} col mismatch: {bad[:5]}")

def full_issue(iid, itype, title, desc, pri, sev, sol, res, arts, t, sid):
    return [iid, itype, title, desc, "", "MOD-013", pri, sev, "CLOSED", sid, "",
            sol, res, arts, t, t, t]

def git_show(commit, rel):
    p = subprocess.run(["git", "-C", ROOT, "show", f"{commit}:{rel}"],
                       capture_output=True, check=False)
    if p.returncode != 0:
        sys.exit(f"REPLAY FAIL: git show {commit}:{rel} rc={p.returncode}: "
                 + p.stderr.decode(errors="replace")[:200])
    return p.stdout

def test_r14_replay():
    import tempfile
    r14 = os.path.join(ROOT, "automation", "scripts", "p06_b1_r14_remediate.py")
    r13 = os.path.join(ROOT, "automation", "scripts", "p06_b1_r13_remediate.py")
    if "FINAL-GATE-FAILURE-TEST requires --root" not in open(r14, encoding="utf-8").read():
        sys.exit("REPLAY FAIL: the R14 script on disk is not v2 (no --root-isolated "
                 "full-fidelity injection mode); refusing to replay")
    # v2, audit R16-P1: overlay the CURRENT script files (the R14 v2
    # full-fidelity executor is exactly what must be validated), VERSION-PINNED
    # to their live registrations — sha256+size must equal the ART-P06-049 v2 /
    # ART-P06-050 v2 registry rows or the replay refuses to run
    live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
    overlays = []
    for aid, path in (("ART-P06-049", r13), ("ART-P06-050", r14)):
        reg = live.get(aid)
        if reg is None:
            sys.exit(f"REPLAY FAIL: {aid} not present in the live registry")
        blob = open(path, "rb").read()
        if hashlib.sha256(blob).hexdigest() != reg[9] or str(len(blob)) != reg[8]:
            sys.exit(f"REPLAY FAIL: version pinning (audit R16-P1): {path} sha256/size "
                     f"do not match the live {aid} registration (v{reg[10]})")
        overlays.append((os.path.relpath(path, ROOT), blob))
    with tempfile.TemporaryDirectory(prefix="p06-r15-replay-") as td:
        arch = subprocess.run(["git", "-C", ROOT, "archive", BASE_COMMIT],
                              capture_output=True, check=False)
        if arch.returncode != 0:
            sys.exit(f"REPLAY FAIL: git archive rc={arch.returncode}: "
                     + arch.stderr.decode(errors="replace")[:200])
        try:
            tf = tarfile.open(fileobj=io.BytesIO(arch.stdout))
            tf.extractall(td, filter="data")
            tf.close()
        except TypeError:  # python < 3.12 has no filter kwarg
            tf = tarfile.open(fileobj=io.BytesIO(arch.stdout))
            tf.extractall(td)
            tf.close()
        # overlay the two remediation scripts at their CURRENT pinned state:
        # the replayed 049 v2 / 050 v2 rows hash exactly the live registrations
        for rel, blob in overlays:
            with open(os.path.join(td, rel), "wb") as f:
                f.write(blob)
        base_reg = read_csv(os.path.join(td, REG))
        if any(r and r[0] == "ART-P06-050" for r in base_reg[1:]):
            sys.exit("REPLAY FAIL: the base tree already contains ART-P06-050")
        with tempfile.TemporaryDirectory(prefix="p06-r15-cap-") as capd:
            cap = os.path.join(capd, "touched")
            # run the R14 v2 injection mode TWICE in the isolated tree;
            # run 2 exercises the one-shot guard AFTER rollback = the retry proof;
            # run 1 captures the fully-written changeset for the fidelity asserts
            for run_no, extra in ((1, ["--capture-dir", cap]), (2, [])):
                proc = subprocess.run([sys.executable, "-I", r14, "--test-final-gate-failure",
                                       "--root", td, PROD_ANCHOR] + extra,
                                      capture_output=True, text=True)
                if proc.returncode != 0 or "FINAL-GATE-FAILURE-TEST PASS" not in proc.stdout:
                    sys.exit(f"REPLAY FAIL: injection run {run_no}/2 rc={proc.returncode}\n"
                             f"stdout: {proc.stdout[-400:]}\nstderr: {proc.stderr[-400:]}")
            # post-rollback: every TOUCHED file byte-identical to its pre-run state
            for rel in TOUCHED:
                if open(os.path.join(td, rel), "rb").read() != git_show(BASE_COMMIT, rel):
                    sys.exit(f"REPLAY FAIL: {rel} differs from its pre-run state after rollback")
            # changeset fidelity vs the committed production tree, using the
            # changeset CAPTURED inside the envelope (after all real-shaped
            # writes, before the injected failure); the temp root path is
            # normalized first — the only root-dependent content is the session
            # row's checkpoint-path cell and the snapshot's root_used field
            tdb, rootb = td.encode(), ROOT.encode()
            norm = lambda b: b.replace(tdb, rootb)
            mism = []
            for rel in ("tracking/csv/issue_tracker.csv", "tracking/csv/project_tasks.csv",
                        "tracking/csv/session_history.csv", "tracking/csv/validation_results.csv",
                        "tracking/session/session_checkpoint.json", "config/project_manifest.json"):
                if norm(open(os.path.join(cap, rel), "rb").read()) != git_show(PROD_COMMIT, rel):
                    mism.append(rel)
            if mism:
                sys.exit("REPLAY FAIL: changeset differs from the production tree (after root "
                         f"normalization): {mism}")
            snap_t = open(os.path.join(cap, SNAP), "rb").read()
            if norm(snap_t) != git_show(PROD_COMMIT, SNAP):
                sys.exit("REPLAY FAIL: the captured snapshot differs from the production "
                         "snapshot after root_used normalization")
            prod_rows = list(csv.reader(io.StringIO(git_show(PROD_COMMIT, REG).decode("utf-8"))))
            cap_rows = read_csv(os.path.join(cap, REG))
            if len(cap_rows) != len(prod_rows) or len(cap_rows) != 124:  # 1 header + 123 data rows
                sys.exit(f"REPLAY FAIL: registry row count prod={len(prod_rows)} "
                         f"captured={len(cap_rows)} (expected 124 incl. header)")
            diff = []
            for rp, rt in zip(prod_rows, cap_rows):
                if rp[0] in ("ART-P06-036", "ART-P06-050"):
                    # size/sha exempt: 036 hashes the captured snapshot (root_used
                    # differs by construction); 050 registers the CURRENT v2
                    # content (audit R16-P1) — pinned to the live registration
                    # below. Every other column must match production.
                    if rp[:8] + rp[10:] != rt[:8] + rt[10:]:
                        diff.append(rp[0])
                elif rp != rt:
                    diff.append(rp[0])
            if diff:
                sys.exit(f"REPLAY FAIL: registry rows differ from production: {diff[:5]}")
            r36t = next(r for r in cap_rows if r[0] == "ART-P06-036")
            r36p = next(r for r in prod_rows if r[0] == "ART-P06-036")
            r50t = next(r for r in cap_rows if r[0] == "ART-P06-050")
            live50 = live["ART-P06-050"]
            if r50t[8] != live50[8] or r50t[9] != live50[9]:
                sys.exit("REPLAY FAIL: captured 050 row size/sha != the live ART-P06-050 v2 registration")
            if r50t[9] != hashlib.sha256(open(r14, "rb").read()).hexdigest():
                sys.exit("REPLAY FAIL: captured 050 sha != sha256(current R14 v2 file)")
            if r36t[9] != hashlib.sha256(snap_t).hexdigest() or r36t[8] != str(len(snap_t)):
                sys.exit("REPLAY FAIL: captured 036 row size/sha do not match the actual captured snapshot bytes")
            if hashlib.sha256(norm(snap_t)).hexdigest() != r36p[9]:
                sys.exit("REPLAY FAIL: sha256(root-normalized captured snapshot) != production 036 row sha")
        print("R14-REPLAY PASS: base tree = git archive " + BASE_COMMIT[:8]
              + " + script overlay = the CURRENT files, version-pinned to the live"
              " ART-P06-049 v2 / ART-P06-050 v2 registrations (audit R16-P1); injection"
              " runs 1/2 and 2/2 both FINAL-GATE-FAILURE-TEST PASS (run 2 = retry after"
              " rollback); all 8 TOUCHED files byte-identical to the pre-run state after"
              " rollback; the changeset captured inside the envelope (after all"
              " real-shaped writes, before the injected failure) equals the committed R14"
              " production tree " + PROD_COMMIT[:8] + " after root normalization: 6"
              " tracking/config files byte-identical, snapshot root_used-normalized"
              " byte-identical with sha256 == the production 036 row sha, registry"
              " row-for-row identical except the 036/050 size/sha, which match the"
              " captured snapshot bytes and the pinned live 050 v2 registration")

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
    if "--test-no-post-envelope-exit" in args:
        src = open(os.path.abspath(__file__), encoding="utf-8").read()
        tail = src.rsplit("# POST-ENVELOPE", 1)[1]
        if "subprocess.run" in tail:
            sys.exit("NO-POST-ENVELOPE-EXIT FAIL: a validator invocation exists after the transaction envelope")
        print("NO-POST-ENVELOPE-EXIT PASS: no validator invocation exists after the transaction envelope")
        return
    if "--test-r14-replay" in args:
        test_r14_replay()
        return

    if "--root" in args:
        ROOT = args[args.index("--root") + 1]
        args = [a for i, a in enumerate(args)
                if a != "--root" and (i == 0 or args[i - 1] != "--root")]
    T = args[0]
    assert T.endswith("Z") and len(T) == 20, T

    # ---- ONE-SHOT pre-flight: ALL FOUR classes, BEFORE any write ----
    _hits = []
    _it0 = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    if any(r and r[0] == "ISSUE-P06-031" for r in _it0[1:]):
        _hits.append("issue_tracker: ISSUE-P06-031")
    _ar0 = read_csv(f"{ROOT}/{REG}")
    if any(r and r[0] == "ART-P06-051" for r in _ar0[1:]):
        _hits.append("artifact_registry: ART-P06-051")
    _pt0 = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    if any(r and r[0] == TASK for r in _pt0[1:]):
        _hits.append(f"project_tasks: {TASK}")
    _sh0 = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    if any(r and r[0] == SID for r in _sh0[1:]):
        _hits.append(f"session_history: {SID}")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ================= Phase 1: read-only build =================
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry")
    byid = {r[0]: i for i, r in enumerate(ar)}
    r = ar[byid["ART-P06-050"]]
    assert r[10] == "1", f"050 version precondition: {r[10]}"
    new_ar = [row[:] for row in ar]
    n50 = byid["ART-P06-050"]
    new_ar[n50][8] = str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r14_remediate.py"))
    new_ar[n50][9] = sha256(f"{ROOT}/automation/scripts/p06_b1_r14_remediate.py")
    new_ar[n50][10] = "2"
    new_ar[n50][11] = T
    new_ar[n50][12] = SID
    new_ar[n50][13] = ("P06-B1-R14 整改登记脚本（v2 按审核 R15-P1：--test-final-gate-failure 改为全保真——"
                       "与生产同代码路径构造完整变更集（049 v2 行更新+050 追加+ISSUE-030 追加+任务/会话追加+"
                       "VAL 更新+checkpoint/manifest）全部真实写入后注入最终门禁失败，验证逐字节回滚/"
                       "追加行移除/行数一致；注入模式限定 --root 隔离树，由 R15 脚本 --test-r14-replay 对 "
                       "b3d2386 基树+e5f0532 脚本覆盖层以生产锚点 2026-11-26T04:11:24Z 编排回放（运行两次="
                       "重试证明）并与生产登记树断言一致；生产路径与 v1 不变）")
    new_ar[n50][14] = "VERIFIED"
    new_ar.append(["ART-P06-051", TASK, "P06-B1", "", "MOD-013", "REMEDIATION_SCRIPT",
           "automation/scripts/p06_b1_r15_remediate.py", "PYTHON",
           str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r15_remediate.py")),
           sha256(f"{ROOT}/automation/scripts/p06_b1_r15_remediate.py"),
           "1", T, SID,
           "P06-B1-R15 整改登记脚本（生产事务载体：最终门禁在包络内+包络外零验证器；"
           "--test-r14-replay 全保真回放编排器——b3d2386 基树+e5f0532 脚本覆盖层+生产锚点，"
           "R14 脚本 v2 注入模式运行两次（重试证明），断言 8 个 TOUCHED 文件回滚后与运行前逐字节一致、"
           "root_used 归一化后与生产登记树逐字节/逐行一致；"
           "自带双形状自测/包络外零验证器结构自检/四类预检守卫）",
           "VERIFIED", "ART-P06-050"])
    final_rows = len(new_ar) - 1

    it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    assert_cols(it, 17, "issue_tracker(pre)")
    new_issues = [row[:] for row in it]
    i30 = [i for i, r in enumerate(new_issues) if r[0] == "ISSUE-P06-030"]
    assert len(i30) == 1, "ISSUE-P06-030 must exist exactly once"
    new_issues[i30[0]][12] += ("【R15 勘误（复审 R15-P1）】本行 resolution 所称『--test-final-gate-failure "
        "端到端注入』的 v1 实跑并非全保真：仅更新 049 行，未真实追加 050/ISSUE/任务/会话，"
        "checkpoint/manifest 亦未真实写入（Phase 3 写入的是未追加记录的副本）；"
        "全保真回放由 R14 脚本 v2 经 R15 脚本 --test-r14-replay 在隔离树补跑（ISSUE-P06-031）")
    new_issues[i30[0]][15] = T  # updated_at = R15 anchor
    new_issues.append(full_issue("ISSUE-P06-031", "RECORD_CLAIM_MISMATCH",
        "R14 脚本 --test-final-gate-failure 测试覆盖声明大于实际执行（变更集不完整：050/ISSUE/任务/会话/checkpoint/manifest 未真实写入）",
        "复审 R15-P1：p06_b1_r14_remediate.py v1 注入模式仅更新 ART-P06-049 行，`if not test_mode` 把 "
        "ISSUE-P06-030/P06-B1-R14/S-20261126-019 的追加及 checkpoint/manifest/validation_results 的实际更新"
        "全部排除在测试模式之外——Phase 3 写入的是未追加记录的原始副本，真实记录追加后的事务回滚未被证明；"
        "测试输出自认『真实追加仅在生产运行发生』，与 R14 提交说明『真实形提交、追加行删除、全部追踪文件回滚』"
        "的覆盖声明不一致",
        "P1_HIGH", "MEDIUM",
        "R14 脚本 v2：注入模式与生产同代码路径构造完整变更集（049 v2 行更新+050 追加+ISSUE-030 追加+任务/会话追加+"
        "VAL 更新+checkpoint/manifest）全部真实写入后注入最终门禁失败；注入模式限定 --root 隔离树；"
        "R15 脚本 --test-r14-replay 编排：git archive b3d2386 基树+e5f0532 脚本覆盖层+生产锚点 "
        "2026-11-26T04:11:24Z 回放两轮（第二轮=回滚后重试证明）；断言 8 个 TOUCHED 文件回滚后与运行前逐字节一致、"
        "root_used 归一化后与生产树逐字节/逐行一致；修正 050 v2 描述与 ISSUE-030/S-019 勘误",
        "已整改：R14 脚本 v2 注入模式全保真；--test-r14-replay 实跑两轮均 PASS（回滚后 8 文件逐字节一致、"
        "追加行移除、行数一致、重试可执行；快照 root_used 归一化后与生产快照逐字节一致且 sha256==生产 036 v12 行登记、"
        "其余 6 文件与生产树逐字节一致、registry 123 行逐行一致且临时 036 行 size/sha==实际临时快照字节）；"
        "050 v2 重登记；ISSUE-030/S-019 勘误追加",
        "ART-P06-050;ART-P06-051", T, SID))
    assert_cols(new_issues, 17, "issue_tracker(new)")

    pt = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    assert_cols(pt, 15, "project_tasks(pre)")
    new_pt = pt + [
        [TASK, "P06", "P06-B1 外部复审整改 R15（R14 注入测试全保真化+覆盖声明勘误）",
         "复审确认 R14 归属修正后提出单项 P1：R14 脚本 --test-final-gate-failure 的 v1 实跑变更集不完整"
         "（仅 049 行更新，050/ISSUE/任务/会话追加与 checkpoint/manifest 更新被测试模式排除），"
         "测试覆盖声明大于实际执行。R14 脚本 v2 全保真化+R15 编排回放实证",
         "P06-B1-R14", "P1_HIGH", "COMPLETED", "AI", "",
         "automation/scripts/p06_b1_r14_remediate.py",
         "automation/scripts/p06_b1_r14_remediate.py;automation/scripts/p06_b1_r15_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         "注入模式与生产同代码路径构造完整变更集并实证逐字节回滚（--test-r14-replay 回放两轮=重试证明；"
         "root_used 归一化后与生产树一致）；036 v13 快照与 R15 提交树同步；记录时间==定点提交时间",
         T, T,
         "050 v2 重登记；051 新登记（生产载体+回放编排器）；ISSUE-P06-031 CLOSED；技术分析零返工"],
    ]
    assert_cols(new_pt, 15, "project_tasks(new)")

    sh = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    assert_cols(sh, 14, "session_history(pre)")
    new_sh = [row[:] for row in sh]
    s19 = [i for i, r in enumerate(new_sh) if r[0] == "S-20261126-019"]
    assert len(s19) == 1, "S-20261126-019 must exist exactly once"
    new_sh[s19[0]][6] += ("【R15 勘误】本轮『R14 脚本两模式兼备并实跑 PASS』中 --test-final-gate-failure 的 "
        "v1 实跑非全保真（仅 049 行更新，未真实追加 050/ISSUE/任务/会话/checkpoint/manifest）；"
        "全保真回放见 S-20261126-020（ISSUE-P06-031）")
    new_sh[s19[0]][13] += ("【R15 勘误】『p06_b1_r14_remediate.py --test-final-gate-failure（应 PASS 且文件字节不变）』"
        "自 v2 起需 --root <隔离临时树>（主检出运行将被拒绝：生产记录已在）；"
        "由 R15 脚本 --test-r14-replay 编排回放")
    new_sh.append([SID, "2026-11-26",
         "P06-B1 外部复审整改 R15（R14 注入测试全保真化+覆盖声明勘误）",
         "P06", "P06-B1", "FUNC-0xea3880;FUNC-0xea3900;FUNC-0xea4180;FUNC-0xea4200;FUNC-0xea4780;FUNC-0xea4800",
         "复审确认 R14 归属修正后提出单项 P1 并闭环：R14 脚本 --test-final-gate-failure 的 v1 实跑变更集不完整"
         "（仅 049 行更新；050/ISSUE/任务/会话追加与 checkpoint/manifest/VAL 更新被 if not test_mode 排除），"
         "提交说明的覆盖声明大于实际执行——R14 脚本 v2 将注入模式全保真化（与生产同代码路径构造完整变更集："
         "049 v2 行+050 追加+ISSUE-030 追加+任务/会话追加+VAL 更新+checkpoint/manifest，全部真实写入后注入"
         "最终门禁失败）并限定 --root 隔离树；R15 脚本 --test-r14-replay 编排回放：git archive b3d2386 基树+"
         "e5f0532 脚本覆盖层（049 v2 R13 脚本+050 v1 R14 脚本）+生产锚点 2026-11-26T04:11:24Z，运行两轮均 PASS"
         "（第二轮=回滚后重试证明）；断言 8 个 TOUCHED 文件回滚后与运行前逐字节一致、追加行移除、行数一致；"
         "root_used 归一化后快照与生产快照逐字节一致（sha256==生产 036 v12 行登记）、其余 6 文件与生产树逐字节一致、"
         "registry 123 行逐行一致（临时 036 行 size/sha==实际临时快照字节）。"
         "050 v2 重登记；ISSUE-030/S-019 勘误追加；036 v13 快照在 R15 最终文件集重生成"
         "（124 行=提交树登记行数），干净检出复核 PASS。技术分析零返工",
         "automation/scripts/p06_b1_r14_remediate.py;automation/scripts/p06_b1_r15_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         0, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..031(CLOSED)",
         f"{ROOT}/tracking/session/session_checkpoint.json",
         "待复审确认 R15 后正式结束 P06-B1，启动 P06-B2：MOD-011 middleware 按 FreqLimit/ParamValidate 前缀优先分子批；P05-005 行表回填并行",
         "复现命令：python3 automation/scripts/p06_b1_r15_remediate.py --test-r14-replay（应输出两轮 "
         "FINAL-GATE-FAILURE-TEST PASS+与生产树一致性断言 PASS）；python3 automation/scripts/p06_b1_r14_remediate.py "
         "--test-final-gate-failure --root <隔离树> 2026-11-26T04:11:24Z（主检出运行将被拒绝）；"
         "python3 automation/scripts/p06_b1_r14_remediate.py --test-no-post-envelope-exit 与 "
         "python3 automation/scripts/p06_b1_r15_remediate.py --test-no-post-envelope-exit（结构自检应 PASS）；"
         "python3 automation/scripts/p06_b1_r14_remediate.py --self-test、--test-snapshot-failure、"
         "--test-json-corruption 与 python3 automation/scripts/p06_b1_r15_remediate.py --self-test（应 PASS）；"
         "git archive HEAD 干净副本运行验证器应 PASS；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"])
    assert_cols(new_sh, 14, "session_history(new)")

    vr = read_csv(f"{ROOT}/tracking/csv/validation_results.csv")
    assert_cols(vr, 16, "validation_results(pre)")
    new_vr = [row[:] for row in vr]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == "VAL-P06-002"]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024）：跟随最新登记快照

    cp_path = f"{ROOT}/tracking/session/session_checkpoint.json"
    mf = "config/project_manifest.json"
    mf_path = f"{ROOT}/{mf}"
    c = json.load(open(cp_path))
    new_c = json.loads(json.dumps(c))
    new_m = json.loads(json.dumps(json.load(open(mf_path))))
    new_c["status"] = "P06_IN_PROGRESS"
    new_c["current_phase"] = "P06_IN_PROGRESS"
    new_c["last_session_id"] = SID
    new_c["last_completed_task_id"] = TASK
    new_c["current_batch_id"] = "P06-B1"
    new_c["current_module_id"] = "MOD-013"
    new_c["pending_task_ids"] = ["P05-005"]
    new_c["last_checkpoint_time"] = T
    new_c["notes"] = (c.get("notes", "") +
     " P06-B1-R15（S-20261126-020，2026-11-26）：复审确认 R14 后提出单项 P1 并闭环——R14 脚本 "
     "--test-final-gate-failure 的 v1 实跑变更集不完整（050/ISSUE/任务/会话追加与 checkpoint/manifest 更新被"
     "测试模式排除，覆盖声明大于实际执行）：v2 注入模式与生产同代码路径全保真构造并限定 --root 隔离树；"
     "R15 --test-r14-replay 对 b3d2386 基树+e5f0532 脚本覆盖层以生产锚点回放两轮（重试证明），"
     "8 个 TOUCHED 文件逐字节回滚、root_used 归一化后与生产树一致（ISSUE-P06-031）。"
     "036 v13 快照与 R15 提交树同步。B2 待复审通过后启动（FreqLimit/ParamValidate 优先）。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     " P06-B1-R15 (S-20261126-020): review confirmed R14 and flagged one P1 - the R14 script's "
     "--test-final-gate-failure executed an INCOMPLETE changeset: only the ART-P06-049 row update; "
     "`if not test_mode` excluded the ART-P06-050/ISSUE-P06-030/task/session appends and the "
     "checkpoint/manifest/validation updates, so the rollback of real appended rows was never "
     "exercised while the commit message claimed full-fidelity coverage. Fixed: R14 script v2 makes "
     "the injection mode full-fidelity via the identical production code path (requires --root "
     "pointing at an isolated pre-R14 checkout); the R15 script's --test-r14-replay orchestrates the "
     "replay (git archive of b3d2386 + script overlay from e5f0532, production anchor "
     "2026-11-26T04:11:24Z), runs it twice (retry proof) and asserts all 8 TOUCHED files "
     "byte-identical after rollback and the changeset equal to the committed production tree after "
     "root normalization. Claims corrected: 050 v2 description, ISSUE-P06-030 erratum, "
     "S-20261126-019 errata (ISSUE-P06-031).")

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: tentative registry + snapshot + gate ----
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: commit ----
        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r = new_ar[byid2["ART-P06-036"]]
        assert r[10] == "12", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "13"
        r[11] = T
        r[12] = SID
        r[13] = ("VAL-P06-002 验证记录（v13：R15 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/issue_tracker.csv", p06_txn.rows_to_bytes(new_issues))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv"), 17, "issue_tracker(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/project_tasks.csv", p06_txn.rows_to_bytes(new_pt))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/project_tasks.csv"), 15, "project_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/session_history.csv", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/session_history.csv"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/validation_results.csv", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/validation_results.csv"), 16, "validation_results(final)")
        p06_txn.atomic_write(cp_path, json.dumps(new_c, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(mf_path, json.dumps(new_m, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                              capture_output=True, text=True)
        if gate.returncode != 0:
            sys.exit(f"FATAL: final gate failed (rc={gate.returncode}); rolling back all tracking files")
    except BaseException:
        p06_txn.rollback(states)
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY (no validator invocation allowed
    # here — structurally asserted by --test-no-post-envelope-exit)
    print("OK R15 records written with anchor", T)

if __name__ == "__main__":
    main()
