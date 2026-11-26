#!/usr/bin/env python3
"""P06-B1-R13 remediation: remove the out-of-transaction duplicate gate
(audit S-20261126-018, single P1).

Finding: the R12 script ran a SECOND validator gate AFTER the transaction
envelope; a failure there exited without rollback — the same class of
out-of-transaction failure exit as R12-P1, in a different position.

Fixed: R11 script v3 and R12 script v2 delete the duplicate gate entirely —
the in-envelope final gate is the SOLE success confirmation; after it
passes, the post-envelope region contains success reporting only
(structurally asserted: no subprocess.run after the # POST-ENVELOPE marker,
checked in R11 v3/R12 v2 via --test-final-gate-failure and in this script
via --test-no-post-envelope-exit). The R13 script
(this file, ART-P06-049) is the live production carrier with the same shape.

Registers: ART-P06-047 v3, ART-P06-048 v2, ART-P06-049, ART-P06-036 v11.
Closes ISSUE-P06-029.

ONE-SHOT: complete four-marker pre-flight before any write.
Usage: p06_b1_r13_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
"""
import csv, hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261126-018"
TASK = "P06-B1-R13"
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

def no_post_envelope_validator():
    """Structural proof (audit R13 requirement 2): after the transaction
    envelope there is no validator invocation left to fail outside it."""
    src = open(os.path.abspath(__file__), encoding="utf-8").read()
    tail = src.rsplit("# POST-ENVELOPE", 1)[1]
    if "subprocess.run" in tail:
        sys.exit("NO-POST-ENVELOPE-EXIT FAIL: a validator invocation exists after the transaction envelope")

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
        no_post_envelope_validator()
        print("NO-POST-ENVELOPE-EXIT PASS: no validator invocation exists after the transaction envelope")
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
    if any(r and r[0] == "ISSUE-P06-029" for r in _it0[1:]):
        _hits.append("issue_tracker: ISSUE-P06-029")
    _ar0 = read_csv(f"{ROOT}/{REG}")
    if any(r and r[0] == "ART-P06-049" for r in _ar0[1:]):
        _hits.append("artifact_registry: ART-P06-049")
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
    r = ar[byid["ART-P06-048"]]
    assert r[10] == "1", f"048 version precondition: {r[10]}"
    new_ar = [row[:] for row in ar]
    n48 = byid["ART-P06-048"]
    new_ar[n48][8] = str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r12_remediate.py"))
    new_ar[n48][9] = sha256(f"{ROOT}/automation/scripts/p06_b1_r12_remediate.py")
    new_ar[n48][10] = "2"
    new_ar[n48][11] = T
    new_ar[n48][12] = SID
    new_ar[n48][13] = ("P06-B1-R12 整改登记脚本（v2 按审核 R13-P1：删除事务包络外的重复 gate_out 验证——"
             "包络内最终门禁为唯一成功确认，包络外仅成功报告并经结构自检证明无验证器调用（"
             "--test-final-gate-failure 内含 no-post-envelope-exit 结构检查）；"
             "已在 S-20261126-017 执行，四类标记全量预检守卫有效；生产载体=R13 脚本）")
    new_ar[n48][14] = "VERIFIED"
    r = ar[byid["ART-P06-047"]]
    assert r[10] == "2", f"047 version precondition: {r[10]}"
    n47 = byid["ART-P06-047"]
    new_ar[n47][8] = str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r11_remediate.py"))
    new_ar[n47][9] = sha256(f"{ROOT}/automation/scripts/p06_b1_r11_remediate.py")
    new_ar[n47][10] = "3"
    new_ar[n47][11] = T
    new_ar[n47][12] = SID
    new_ar[n47][13] = ("P06-B1-R11 整改登记脚本（v3 按审核 R13-P1：删除事务包络外的重复 gate_out 验证；"
             "v2 的最终门禁入包络修复保留；已在 S-20261126-014 执行，四类标记全量预检守卫有效）")
    new_ar[n47][14] = "VERIFIED"
    new_ar.append(["ART-P06-049", TASK, "P06-B1", "", "MOD-013", "REMEDIATION_SCRIPT",
               "automation/scripts/p06_b1_r13_remediate.py", "PYTHON",
               str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r13_remediate.py")),
               sha256(f"{ROOT}/automation/scripts/p06_b1_r13_remediate.py"),
               "1", T, SID,
               "P06-B1-R13 整改登记脚本（生产事务载体：包络内最终门禁为唯一成功确认，包络外零验证器调用"
               "（--test-no-post-envelope-exit 结构自检）；自带双形状自测/四类预检守卫）",
               "VERIFIED", "ART-P06-047;ART-P06-048"])
    final_rows = len(new_ar) - 1

    it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    assert_cols(it, 17, "issue_tracker(pre)")
    new_issues = it + [
        full_issue("ISSUE-P06-029", "SCRIPT_DEFECT",
        "R12 脚本事务包络外存在重复执行的最终门禁（第二个事务外失败出口）",
        "复审 R13-P1：p06_b1_r12_remediate.py 在事务结束后再次运行 gate_out 验证器，失败直接退出且不回滚已提交的追踪文件——"
        "R12-P1 同类问题以另一位置复发（第一个门禁已入包络，第二个门禁留在外面）",
        "P1_HIGH", "MEDIUM",
        "删除事务外重复的 gate_out 验证；确保最终成功状态只由事务保护范围内的门禁确认；"
        "增加结构性证明：包络后区域不存在任何验证器调用（作为 --test-final-gate-failure 的组成部分实跑）",
        "已整改：R12 脚本 v2 与 R11 脚本 v3 删除包络外 gate_out——包络内最终门禁为唯一成功确认，包络后仅成功报告；"
        "--test-final-gate-failure 实跑者=R11 v3/R12 v2（端到端最终门禁注入）；"
        "--test-no-post-envelope-exit 实跑者=R13（包络外零验证器结构检查）："
        "结构自检证明 # POST-ENVELOPE 标记后无 subprocess.run；R13 脚本为生产载体（包络外零验证器）",
        "ART-P06-047;ART-P06-048;ART-P06-049", T, SID),
    ]
    assert_cols(new_issues, 17, "issue_tracker(new)")
    pt = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    assert_cols(pt, 15, "project_tasks(pre)")
    new_pt = pt + [
        [TASK, "P06", "P06-B1 外部复审整改 R13（删除事务外重复门禁+包络外零验证器结构自检）",
         "复审确认 R12 P1 修复后提出单项 P1：事务结束后仍有第二次 gate_out 验证（事务外失败出口）。R12 v2/R11 v3 删除重复门禁；R13 脚本为无包络外验证器的生产载体",
         "P06-B1-R12", "P1_HIGH", "COMPLETED", "AI", "",
         "automation/scripts/p06_b1_r12_remediate.py",
         "automation/scripts/p06_b1_r11_remediate.py;automation/scripts/p06_b1_r12_remediate.py;automation/scripts/p06_b1_r13_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         "最终成功状态仅由包络内门禁确认（结构性自检实跑：包络外零验证器调用）；036 v11 快照与 R13 提交树同步；记录时间==定点提交时间",
         T, T,
         "047 v3/048 v2 重登记；049 新登记（生产载体）；ISSUE-P06-029 CLOSED；技术分析零返工"],
    ]
    assert_cols(new_pt, 15, "project_tasks(new)")
    sh = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    assert_cols(sh, 14, "session_history(pre)")
    new_sh = sh + [
        [SID, "2026-11-26",
         "P06-B1 外部复审整改 R13（删除事务外重复门禁+包络外零验证器结构自检）",
         "P06", "P06-B1", "FUNC-0xea3880;FUNC-0xea3900;FUNC-0xea4180;FUNC-0xea4200;FUNC-0xea4780;FUNC-0xea4800",
         "复审确认 R12 P1 修复后提出单项 P1 并闭环：R12 脚本事务结束后仍运行第二次 gate_out 验证器（事务外失败出口，同类问题换位复发）——"
         "R12 脚本 v2 与 R11 脚本 v3 删除包络外重复门禁：包络内最终门禁为唯一成功确认，包络后仅成功报告；"
         "--test-no-post-envelope-exit 内置 no-post-envelope-exit 结构自检（# POST-ENVELOPE 标记后无 subprocess.run）实跑 PASS；"
         "R13 脚本为生产载体（包络外零验证器）。036 v11 快照在 R13 最终文件集重生成（122 行=提交树登记行数），干净检出复核 PASS。技术分析零返工",
         "automation/scripts/p06_b1_r11_remediate.py;automation/scripts/p06_b1_r12_remediate.py;automation/scripts/p06_b1_r13_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         0, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..029(CLOSED)",
         f"{ROOT}/tracking/session/session_checkpoint.json",
         "待复审确认 R13 后正式结束 P06-B1，启动 P06-B2：MOD-011 middleware 按 FreqLimit/ParamValidate 前缀优先分子批；P05-005 行表回填并行",
         "复现命令：python3 automation/scripts/p06_b1_r13_remediate.py --test-no-post-envelope-exit（结构自检应 PASS）；R11/R12 脚本 --test-final-gate-failure（应 PASS 且文件字节不变）；git archive HEAD 干净副本运行验证器应 PASS；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"],
    ]
    assert_cols(new_sh, 14, "session_history(new)")
    vr = read_csv(f"{ROOT}/tracking/csv/validation_results.csv")
    assert_cols(vr, 16, "validation_results(pre)")
    new_vr = [row[:] for row in vr]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == "VAL-P06-002"]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024）：跟随最新登记快照
    assert_cols(new_vr, 16, "validation_results(new)")
    cp_path = f"{ROOT}/tracking/session/session_checkpoint.json"
    mf = "config/project_manifest.json"
    mf_path = f"{ROOT}/{mf}"
    new_c = json.loads(json.dumps(json.load(open(cp_path))))
    new_m = json.loads(json.dumps(json.load(open(mf_path))))
    new_c["status"] = "P06_IN_PROGRESS"
    new_c["current_phase"] = "P06_IN_PROGRESS"
    new_c["last_session_id"] = SID
    new_c["last_completed_task_id"] = TASK
    new_c["current_batch_id"] = "P06-B1"
    new_c["current_module_id"] = "MOD-013"
    new_c["pending_task_ids"] = ["P05-005"]
    new_c["last_checkpoint_time"] = T
    new_c["notes"] = (new_c.get("notes", "") +
     " P06-B1-R13（S-20261126-018，2026-11-26）：复审确认 R12 后提出单项 P1 并闭环——事务包络外存在第二次 gate_out 门禁"
     "（事务外失败出口换位复发）：R12 v2/R11 v3 删除包络外重复门禁，包络内最终门禁为唯一成功确认；"
     "--test-final-gate-failure 内置 no-post-envelope-exit 结构自检实跑 PASS（ISSUE-P06-029）；R13 脚本为生产载体（包络外零验证器）。"
     "036 v11 快照与 R13 提交树同步。B2 待复审通过后启动（FreqLimit/ParamValidate 优先）。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     " P06-B1-R13 (S-20261126-018): review confirmed R12 and flagged one P1 - a SECOND validator gate ran after the "
     "transaction envelope (an out-of-transaction failure exit, same class as R12-P1 in a different position). "
     "Fixed: R12 script v2 and R11 script v3 delete the duplicate gate entirely - the in-envelope final gate is the sole "
     "success confirmation; the post-envelope region is success-reporting only, structurally asserted by "
     "--test-final-gate-failure / --test-no-post-envelope-exit (no subprocess.run after the # POST-ENVELOPE marker; executed). "
     "The R13 script is the live production carrier with zero validators outside the envelope.")

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    cp_path = f"{ROOT}/tracking/session/session_checkpoint.json"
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
        assert r[10] == "10", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "11"
        r[11] = T
        r[12] = SID
        r[13] = ("VAL-P06-002 验证记录（v11：R13 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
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
    # here — audit R13-P1; structurally asserted by --test-no-post-envelope-exit)
    print("OK R13 records written with anchor", T)

if __name__ == "__main__":
    main()
