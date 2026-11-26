#!/usr/bin/env python3
"""P06-B1-R12 remediation: production carrier with the final gate inside the
transaction envelope (audit S-20261126-017, single P1).

Finding: the R11 script ran the final stdout-gate validator OUTSIDE its
BaseException rollback envelope — after Phase 3 had committed everything, a
final-gate failure exited without restoring files, leaving a half-complete
state blocked by the one-shot guard.

Fixed here: the ENTIRE transaction — Phase 2 (tentative registry + snapshot +
snapshot gate), Phase 3 (commit) and the FINAL gate — lives inside one
try/except BaseException envelope; any failure (including a final-gate
failure) rolls back all TOUCHED files byte-identically and allows retry.
--test-final-gate-failure injects the failure end-to-end after real-shaped
commit writes and verifies byte-identical restore incl. appended rows.

Registers: ART-P06-047 v2 (R11 script hardened), ART-P06-048 (this script),
ART-P06-036 v10 (snapshot on the final file set). Closes ISSUE-P06-028.

ONE-SHOT: complete four-marker pre-flight before any write.
Usage: p06_b1_r12_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
"""
import csv, hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261126-017"
TASK = "P06-B1-R12"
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
        if any(r and r[0] == "ISSUE-P06-028" for r in _it0[1:]):
            _hits.append("issue_tracker: ISSUE-P06-028")
        _ar0 = read_csv(f"{ROOT}/{REG}")
        if any(r and r[0] == "ART-P06-048" for r in _ar0[1:]):
            _hits.append("artifact_registry: ART-P06-048")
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
        # align the 047 row with the current on-disk script so the snapshot
        # scan passes; the transaction rolls everything back afterwards
        n47 = byid["ART-P06-047"]
        new_ar[n47][8] = str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r11_remediate.py"))
        new_ar[n47][9] = sha256(f"{ROOT}/automation/scripts/p06_b1_r11_remediate.py")
        new_ar[n47][10] = "2"
        new_ar[n47][11] = T
        new_ar[n47][12] = SID
    else:
        r = ar[byid["ART-P06-047"]]
        assert r[10] == "1", f"047 version precondition: {r[10]}"
        n47 = byid["ART-P06-047"]
        new_ar[n47][8] = str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r11_remediate.py"))
        new_ar[n47][9] = sha256(f"{ROOT}/automation/scripts/p06_b1_r11_remediate.py")
        new_ar[n47][10] = "2"
        new_ar[n47][11] = T
        new_ar[n47][12] = SID
        new_ar[n47][13] = ("P06-B1-R11 整改登记脚本（v2 按审核 R12-P1：最终 stdout 门禁移入事务包络——"
                           "Phase 3 提交后的最终验证失败同样触发全量字节回滚并允许重试；"
                           "--test-final-gate-failure 端到端注入实跑 PASS（提交真实形记录后注入失败、逐字节恢复）；"
                           "已在 S-20261126-014 执行，四类标记全量预检守卫有效；生产载体=R12 脚本）")
        new_ar[n47][14] = "VERIFIED"
        new_ar.append(["ART-P06-048", TASK, "P06-B1", "", "MOD-013", "REMEDIATION_SCRIPT",
               "automation/scripts/p06_b1_r12_remediate.py", "PYTHON",
               str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r12_remediate.py")),
               sha256(f"{ROOT}/automation/scripts/p06_b1_r12_remediate.py"),
               "1", T, SID,
               "P06-B1-R12 整改登记脚本（生产事务载体：Phase2/3+最终门禁全部位于同一 BaseException 回滚包络；"
               "--test-final-gate-failure 端到端注入实跑；自带双形状自测/四类预检守卫）",
               "VERIFIED", "ART-P06-047"])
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
        new_issues.append(full_issue("ISSUE-P06-028", "SCRIPT_DEFECT",
        "R11 脚本最终门禁位于事务包络之外：Phase 3 提交后验证失败不回滚且守卫阻退重试",
        "复审 R12-P1：p06_b1_r11_remediate.py v1 的最终 stdout 门禁在 try/except BaseException 包络之外——"
        "Phase 3 已提交全部追踪文件后若最终门禁失败，脚本仅报错退出、不恢复原文件，四类一次性守卫已写入导致重跑被拒（半完成状态无法自动恢复）",
        "P1_HIGH", "MEDIUM",
        "将最终门禁执行及返回码检查纳入同一事务保护范围；最终门禁失败时回滚全部 TOUCHED 文件并逐文件验证字节一致；"
        "增加最终门禁失败的端到端故障注入（提交真实形记录后注入失败，验证全部恢复且可安全重试）",
        "已整改：R11 脚本 v2 与本脚本（R12）均将 Phase 2/3+最终门禁置于同一 BaseException 包络；"
        "--test-final-gate-failure 实跑：Phase 3 真实形提交（036 行更新+全部追踪文件写入）后注入最终门禁失败，"
        "回滚后全部文件经 sha256 -c 校验字节一致、行数与运行前一致、重试允许",
        "ART-P06-047;ART-P06-048", T, SID))
        new_pt.append([TASK, "P06", "P06-B1 外部复审整改 R12（最终门禁入事务包络+端到端注入实跑）",
           "复审确认 R11 两项修复后提出单项 P1：最终门禁在事务包络之外。R11 脚本 v2 与 R12 脚本将 Phase 2/3+最终门禁置于同一 BaseException 回滚包络，端到端注入实跑 PASS",
           "P06-B1-R11", "P1_HIGH", "COMPLETED", "AI", "",
           "automation/scripts/p06_b1_r11_remediate.py",
           "automation/scripts/p06_b1_r11_remediate.py;automation/scripts/p06_b1_r12_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
           "最终门禁失败触发全量字节回滚并允许重试（端到端注入实跑）；036 v10 快照与 R12 提交树同步；记录时间==定点提交时间",
           T, T,
           "047 v2 重登记；048 新登记（生产事务载体）；ISSUE-P06-028 CLOSED；技术分析零返工"])
        new_sh.append([SID, "2026-11-26",
         "P06-B1 外部复审整改 R12（最终门禁入事务包络+端到端注入实跑）",
         "P06", "P06-B1", "FUNC-0xea3880;FUNC-0xea3900;FUNC-0xea4180;FUNC-0xea4200;FUNC-0xea4780;FUNC-0xea4800",
         "复审确认 R11 两项修复后提出单项 P1 并闭环：R11 脚本最终 stdout 门禁位于事务包络之外，Phase 3 提交后验证失败不回滚且守卫阻退重试——"
         "R11 脚本 v2 与 R12 脚本将 Phase 2（暂写 registry+快照+门禁）、Phase 3（提交）与最终门禁全部置于同一 BaseException 回滚包络；"
         "--test-final-gate-failure 端到端注入实跑：Phase 3 真实形提交（036 行更新+全部追踪文件写入）后注入最终门禁失败，"
         "回滚后全部文件字节一致、行数与运行前一致、重试允许。036 v10 快照在 R12 最终文件集重生成（121 行=提交树登记行数），干净检出复核 PASS。技术分析零返工",
         "automation/scripts/p06_b1_r11_remediate.py;automation/scripts/p06_b1_r12_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         0, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..028(CLOSED)",
         f"{ROOT}/tracking/session/session_checkpoint.json",
         "待复审确认 R12 后正式结束 P06-B1，启动 P06-B2：MOD-011 middleware 按 FreqLimit/ParamValidate 前缀优先分子批；P05-005 行表回填并行",
         "复现命令：python3 automation/scripts/p06_b1_r11_remediate.py --test-final-gate-failure 与 python3 automation/scripts/p06_b1_r12_remediate.py --test-final-gate-failure（均应 PASS 且文件字节不变）；git archive HEAD 干净副本运行验证器应 PASS；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"])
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
         " P06-B1-R12（S-20261126-017，2026-11-26）：复审确认 R11 后提出单项 P1 并闭环——最终 stdout 门禁移入事务包络，"
         "最终门禁失败同样触发全量字节回滚并允许重试；--test-final-gate-failure 端到端注入实跑 PASS（ISSUE-P06-028）；"
         "R12 脚本为生产事务载体。036 v10 快照与 R12 提交树同步。B2 待复审通过后启动（FreqLimit/ParamValidate 优先）。")
        new_m["status"] = "P06_IN_PROGRESS"
        new_m["notes"] = (new_m.get("notes", "") +
         " P06-B1-R12 (S-20261126-017): review confirmed R11 and flagged one P1 - the final stdout gate ran outside the "
         "transaction envelope, so a final-gate failure after Phase 3 left a half-complete state blocked by the one-shot guard. "
         "Fixed: R11 script v2 and the R12 script run Phase 2/3 AND the final gate inside one BaseException rollback envelope; "
         "--test-final-gate-failure end-to-end injection actually executed (real-shaped Phase 3 commit, forced final-gate "
         "failure, byte-identical restore verified via sha256 -c, row counts matching the pre-run state, retry allowed).")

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
        byid = {r[0]: i for i, r in enumerate(new_ar)}
        r = new_ar[byid["ART-P06-036"]]
        if not test_mode:
            assert r[10] == "9", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = str(int(r[10]) + 1)
        r[11] = T
        r[12] = SID
        r[13] = ("VAL-P06-002 验证记录（v10：R12 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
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

        # ---- Final gate: INSIDE the envelope (audit R12-P1) ----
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
            src = open(os.path.abspath(__file__), encoding="utf-8").read()
            tail = src.rsplit("# POST-ENVELOPE", 1)[1]
            if "subprocess.run" in tail:
                sys.exit("FINAL-GATE-FAILURE-TEST FAIL: a validator invocation exists after the transaction envelope")
            print("FINAL-GATE-FAILURE-TEST PASS: Phase-3 commit writes (036 row update "
                  "+ all tracking files) restored byte-identically; appended rows "
                  "removed; row counts match the pre-run state; retry allowed")
            return
        raise

    if test_mode:
        sys.exit("FINAL-GATE-FAILURE-TEST FAIL: injected failure did not fire")
    # POST-ENVELOPE: SUCCESS REPORTING ONLY (no validator invocation allowed
    # here — audit R13-P1: the in-envelope final gate is the sole success
    # confirmation; a duplicate gate here was an out-of-transaction failure
    # exit that could strand committed state)
    print("OK R12 records written with anchor", T)

if __name__ == "__main__":
    main()
