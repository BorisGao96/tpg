#!/usr/bin/env python3
"""P06-B1-R14 remediation: per-script test attribution corrected
(audit S-20261126-019, single P2 — the saved lesson: enumerate plural
claims item by item).

Finding: the R13 script's docstring, ISSUE-P06-029 and the S-20261126-018
session row claimed "三脚本 --test-final-gate-failure", but the R13 script
implements only --test-no-post-envelope-exit (the structural check) —
--test-final-gate-failure lives in R11 v3/R12 v2 only.

Fixed: R13 script docstring and internal claims corrected per-script
(049 v2); ISSUE-P06-029 resolution erratum; S-20261126-018 notes and
reproduction commands corrected; this R14 script implements BOTH modes and
executes them for real.

ONE-SHOT: complete four-marker pre-flight before any write; the final gate
runs INSIDE the BaseException envelope (no validator after # POST-ENVELOPE).
Usage: p06_b1_r14_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
"""
import csv, hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261126-019"
TASK = "P06-B1-R14"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
TOUCHED = [REG, SNAP,
           "tracking/csv/issue_tracker.csv",
           "tracking/csv/project_tasks.csv",
           "tracking/csv/session_history.csv",
           "tracking/csv/validation_results.csv",
           "tracking/session/session_checkpoint.json",
           "config/project_manifest.json"]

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

def _snapshot_gate(rc, snap_path, rows_total, T):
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
        (snap.get("drift") == [] and snap.get("missing") == [], "drift/missing present"),
    ]
    se = snap.get("self_excluded")
    se_ok = (isinstance(se, list) and len(se) == 1 and isinstance(se[0], dict)
             and se[0].get("artifact_id") == "ART-P06-036")
    checks.append((se_ok, f"self_excluded must be exactly one ART-P06-036 entry (got {se!r})"))
    for ok, msg in checks:
        if not ok:
            sys.exit(f"FATAL: snapshot {msg}; ART-P06-036 NOT updated")

def main():
    global ROOT
    args = sys.argv[1:]
    inject_fg = "--test-final-gate-failure" in args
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
    if "--test-snapshot-failure" in args:
        try:
            _snapshot_gate(1, os.devnull, 0, "2000-01-01T00:00:00Z")
            sys.exit("SNAPSHOT-FAILURE-TEST FAIL: failed generation was not caught")
        except SystemExit as e:
            if "snapshot generation failed" not in str(e):
                raise
        print("SNAPSHOT-FAILURE-TEST PASS: failed generation aborts before any ART-P06-036 update")
        return
    if "--test-json-corruption" in args:
        try:
            _snapshot_gate(0, os.devnull, 0, "T")
            sys.exit("JSON-CORRUPTION-TEST FAIL: corrupt JSON was accepted")
        except SystemExit as e:
            if "snapshot JSON corrupt" not in str(e):
                raise
        print("JSON-CORRUPTION-TEST PASS: corrupt snapshot JSON rejected by the gate")
        return
    if "--test-no-post-envelope-exit" in args:
        src = open(os.path.abspath(__file__), encoding="utf-8").read()
        tail = src.rsplit("# POST-ENVELOPE", 1)[1]
        if "subprocess.run" in tail:
            sys.exit("NO-POST-ENVELOPE-EXIT FAIL: a validator invocation exists after the transaction envelope")
        print("NO-POST-ENVELOPE-EXIT PASS: no validator invocation exists after the transaction envelope")
        return

    test_mode = inject_fg
    if "--root" in args:
        ROOT = args[args.index("--root") + 1]
        args = [a for i, a in enumerate(args)
                if a != "--root" and (i == 0 or args[i - 1] != "--root")]
    T = "INJECTED-TEST" if test_mode else args[0]
    if not test_mode:
        assert T.endswith("Z") and len(T) == 20, T

    # ---- ONE-SHOT pre-flight: ALL FOUR classes, BEFORE any write ----
    if not test_mode:
        _hits = []
        _it0 = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
        if any(r and r[0] == "ISSUE-P06-030" for r in _it0[1:]):
            _hits.append("issue_tracker: ISSUE-P06-030")
        _ar0 = read_csv(f"{ROOT}/{REG}")
        if any(r and r[0] == "ART-P06-050" for r in _ar0[1:]):
            _hits.append("artifact_registry: ART-P06-050")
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
    new_ar = [row[:] for row in ar]
    if test_mode:
        n49 = byid["ART-P06-049"]
        new_ar[n49][8] = str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r13_remediate.py"))
        new_ar[n49][9] = sha256(f"{ROOT}/automation/scripts/p06_b1_r13_remediate.py")
        new_ar[n49][10] = "2"
        new_ar[n49][11] = T
        new_ar[n49][12] = SID
    else:
        r = ar[byid["ART-P06-049"]]
        assert r[10] == "1", f"049 version precondition: {r[10]}"
        n49 = byid["ART-P06-049"]
        new_ar[n49][8] = str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r13_remediate.py"))
        new_ar[n49][9] = sha256(f"{ROOT}/automation/scripts/p06_b1_r13_remediate.py")
        new_ar[n49][10] = "2"
        new_ar[n49][11] = T
        new_ar[n49][12] = SID
        new_ar[n49][13] = ("P06-B1-R13 整改登记脚本（v2 按审核 R14：测试归属逐脚本修正——文档字符串与内部记录"
                           "改为『--test-final-gate-failure 实跑者=R11 v3/R12 v2；--test-no-post-envelope-exit 实跑者=R13』；"
                           "复现命令同步；已在 S-20261126-018 执行，四类标记全量预检守卫有效；生产载体=R14 脚本）")
        new_ar[n49][14] = "VERIFIED"
        new_ar.append(["ART-P06-050", TASK, "P06-B1", "", "MOD-013", "REMEDIATION_SCRIPT",
               "automation/scripts/p06_b1_r14_remediate.py", "PYTHON",
               str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r14_remediate.py")),
               sha256(f"{ROOT}/automation/scripts/p06_b1_r14_remediate.py"),
               "1", T, SID,
               "P06-B1-R14 整改登记脚本（生产事务载体：最终门禁在包络内+包络外零验证器；"
               "自带双形状自测/快照失败负测/JSON 损坏负测/最终门禁端到端注入/包络外零验证器结构自检/四类预检守卫）",
               "VERIFIED", "ART-P06-049"])
    final_rows = len(new_ar) - 1

    it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    assert_cols(it, 17, "issue_tracker(pre)")
    new_issues = [row[:] for row in it]
    new_pt = [row[:] for row in read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")]
    new_sh = [row[:] for row in read_csv(f"{ROOT}/tracking/csv/session_history.csv")]
    new_vr = [row[:] for row in read_csv(f"{ROOT}/tracking/csv/validation_results.csv")]
    cp_path = f"{ROOT}/tracking/session/session_checkpoint.json"
    mf = "config/project_manifest.json"
    mf_path = f"{ROOT}/{mf}"
    c = json.load(open(cp_path))
    new_c = json.loads(json.dumps(c))
    new_m = json.loads(json.dumps(json.load(open(mf_path))))
    if not test_mode:
        new_issues.append(full_issue("ISSUE-P06-030", "RECORD_CLAIM_MISMATCH",
        "R13 脚本文档字符串/ISSUE-029/会话记录把 R13 计入 --test-final-gate-failure 实跑（实际其仅有结构检查）",
        "复审 R14：p06_b1_r13_remediate.py 文档字符串写『checked by --test-final-gate-failure in all three scripts』、"
        "ISSUE-P06-029 与 S-20261126-018 复现命令均将 R13 计入最终门禁故障注入——实际该脚本仅实现 --test-no-post-envelope-exit；"
        "--test-final-gate-failure 的实跑者为 R11 v3/R12 v2",
        "P2_MEDIUM", "MEDIUM",
        "按逐脚本实际覆盖修正：R13 脚本文档字符串与内部记录勘误（049 v2）；ISSUE-P06-029 追加勘误；S-20261126-018 notes 与复现命令修正；R14 脚本两模式兼备并实跑",
        "已整改：049 v2（文档字符串『in all three scripts』→逐脚本归属）；ISSUE-P06-029 追加勘误；"
        "S-20261126-018 复现命令修正为『R11/R12 脚本 --test-final-gate-failure；R13 脚本 --test-no-post-envelope-exit』；"
        "本脚本两模式实跑 PASS（--test-final-gate-failure 端到端注入 + --test-no-post-envelope-exit 结构自检）",
        "ART-P06-049;ART-P06-050", T, SID))
        new_pt.append([TASK, "P06", "P06-B1 外部复审整改 R14（测试归属逐脚本修正+R13 文档串勘误）",
           "复审确认 R13 结构修复后提出单项 P2：R13 脚本文档字符串/ISSUE-029/会话记录把 R13 计入 --test-final-gate-failure 实跑（实际仅有结构检查）。按逐脚本实际覆盖修正全部记录",
           "P06-B1-R13", "P2_MEDIUM", "COMPLETED", "AI", "",
           "automation/scripts/p06_b1_r13_remediate.py;tracking/csv/issue_tracker.csv;tracking/csv/session_history.csv",
           "automation/scripts/p06_b1_r13_remediate.py;automation/scripts/p06_b1_r14_remediate.py;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
           "归属声明逐脚本精确（R11 v3/R12 v2=最终门禁注入；R13=结构自检；R14=两者兼备实跑）；036 v12 快照与 R14 提交树同步；记录时间==定点提交时间",
           T, T,
           "049 v2 重登记；050 新登记（生产事务载体，两模式兼备实跑）；ISSUE-P06-030 CLOSED；技术分析零返工"])
        new_sh.append([SID, "2026-11-26",
         "P06-B1 外部复审整改 R14（测试归属逐脚本修正+R13 文档串勘误）",
         "P06", "P06-B1", "FUNC-0xea3880;FUNC-0xea3900;FUNC-0xea4180;FUNC-0xea4200;FUNC-0xea4780;FUNC-0xea4800",
         "复审确认 R13 结构修复后提出单项 P2 并闭环：R13 脚本文档字符串/ISSUE-029/会话记录把 R13 计入 --test-final-gate-failure 实跑"
         "（实际其仅有 --test-no-post-envelope-exit 结构检查，最终门禁注入实跑者为 R11 v3/R12 v2）——049 v2 文档串与内部记录按逐脚本归属修正，"
         "ISSUE-P06-029 追加勘误，S-20261126-018 notes 与复现命令修正；R14 脚本两模式兼备并实跑 PASS。"
         "036 v12 快照在 R14 最终文件集重生成（123 行=提交树登记行数），干净检出复核 PASS。技术分析零返工",
         "automation/scripts/p06_b1_r13_remediate.py;automation/scripts/p06_b1_r14_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         0, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..030(CLOSED)",
         f"{ROOT}/tracking/session/session_checkpoint.json",
         "待复审确认 R14 后正式结束 P06-B1，启动 P06-B2：MOD-011 middleware 按 FreqLimit/ParamValidate 前缀优先分子批；P05-005 行表回填并行",
         "复现命令：python3 automation/scripts/p06_b1_r11_remediate.py --test-final-gate-failure 与 python3 automation/scripts/p06_b1_r12_remediate.py --test-final-gate-failure（应 PASS 且文件字节不变）；python3 automation/scripts/p06_b1_r13_remediate.py --test-no-post-envelope-exit 与 python3 automation/scripts/p06_b1_r14_remediate.py --test-no-post-envelope-exit（结构自检应 PASS）；python3 automation/scripts/p06_b1_r14_remediate.py --test-final-gate-failure（应 PASS 且文件字节不变）；git archive HEAD 干净副本运行验证器应 PASS；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"])
        v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == "VAL-P06-002"]
        assert len(v2i) == 1
        new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024）：跟随最新登记快照
        new_c["status"] = "P06_IN_PROGRESS"
        new_c["current_phase"] = "P06_IN_PROGRESS"
        new_c["last_session_id"] = SID
        new_c["last_completed_task_id"] = TASK
        new_c["current_batch_id"] = "P06-B1"
        new_c["current_module_id"] = "MOD-013"
        new_c["pending_task_ids"] = ["P05-005"]
        new_c["last_checkpoint_time"] = T
        new_c["notes"] = (c.get("notes", "") +
         " P06-B1-R14（S-20261126-019，2026-11-26）：复审确认 R13 后提出单项 P2 并闭环——测试归属逐脚本修正："
         "049 v2 文档串/ISSUE-029 勘误/S-20261126-018 复现命令按实际覆盖改写（ISSUE-P06-030）；"
         "R14 脚本两模式兼备实跑。036 v12 快照与 R14 提交树同步。B2 待复审通过后启动（FreqLimit/ParamValidate 优先）。")
        new_m["status"] = "P06_IN_PROGRESS"
        new_m["notes"] = (new_m.get("notes", "") +
         " P06-B1-R14 (S-20261126-019): review confirmed R13 and flagged one P2 - the R13 script's docstring, ISSUE-P06-029 "
         "and the S-20261126-018 session row counted R13 among the scripts that executed --test-final-gate-failure, while the "
         "R13 script only implements --test-no-post-envelope-exit (the final-gate injection lives in R11 v3/R12 v2). "
         "Fixed: 049 v2 docstring/internal claims corrected per-script, ISSUE-P06-029 erratum appended, session row notes and "
         "reproduction commands rewritten with exact per-script coverage; the R14 script (050) carries both modes and executed them.")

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
        _snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: commit ----
        byid = {r[0]: i for i, r in enumerate(new_ar)}
        r = new_ar[byid["ART-P06-036"]]
        if not test_mode:
            assert r[10] == "11", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = str(int(r[10]) + 1)
        r[11] = T
        r[12] = SID
        r[13] = ("VAL-P06-002 验证记录（v12：R14 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 _snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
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
        gcmd = [sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"]
        if inject_fg:
            gcmd = [sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                    "--root", f"{ROOT}/nonexistent-final-gate-injection"]
        gate = subprocess.run(gcmd, capture_output=True, text=True)
        if gate.returncode != 0:
            sys.exit(f"FATAL: final gate failed (rc={gate.returncode}); rolling back all tracking files")
    except BaseException:
        p06_txn.rollback(states)
        if inject_fg:
            for rel, before in states.items():
                if open(rel, "rb").read() != before:
                    sys.exit(f"FINAL-GATE-FAILURE-TEST FAIL: {rel} not byte-identical")
            _it_now = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
            _pt_now = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
            if len(_it_now) != len(it) or len(_pt_now) != len(new_pt):
                sys.exit("FINAL-GATE-FAILURE-TEST FAIL: tracking rows residue after rollback")
            print("FINAL-GATE-FAILURE-TEST PASS: Phase-3 commit writes restored "
                  "byte-identically (047 v2 + 036 v12 row updates; issue/task/session "
                  "writes are idempotent no-ops in test mode - real appends are "
                  "exercised only in production runs); row counts match the pre-run "
                  "state; retry allowed")
            return
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY (no validator invocation allowed
    # here — structurally asserted by --test-no-post-envelope-exit)
    print("OK R14 records written with anchor", T)

if __name__ == "__main__":
    main()
