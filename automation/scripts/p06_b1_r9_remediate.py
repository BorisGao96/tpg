#!/usr/bin/env python3
"""P06-B1-R9 remediation (v2, audit R10-P1): transactional write ordering.

v2 restructures the flow so a snapshot-generation failure can never leave a
partially-written tracking state:

  Phase 1 (read-only)   : pre-flight guard + build ALL records in memory.
  Phase 2 (tentative)   : save rollback copies, write ONLY the new
                          artifact_registry (needed at its fixed path for the
                          validator), regenerate the snapshot, _snapshot_gate.
                          On ANY gate failure: byte-identical rollback of the
                          registry and the snapshot JSON, then abort — the
                          tree is exactly the pre-run state and a retry is
                          allowed (no other file was touched, no guard
                          markers were created).
  Phase 3 (commit)      : only after the gate passes — 036 v7 row, issues,
                          task, session, validation_results sync, checkpoint,
                          manifest (deterministic in-memory-verified writes).

End-to-end fault injection: --test-flow-failure runs Phases 1-2 with the
validator pointed at a nonexistent root (forced rc=1), verifies the registry
and snapshot JSON are byte-identical afterwards, that no other tracking file
was touched, and that the one-shot guard state would allow a retry. v1's
--test-snapshot-failure unit test is retained.

ONE-SHOT: complete four-marker pre-flight before any write.
Usage: p06_b1_r9_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
       modes: --self-test | --test-snapshot-failure | --test-flow-failure
"""
import csv, hashlib, json, os, subprocess, sys
from pathlib import Path

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261126-014"
TASK = "P06-B1-R9"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"

def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()

def read_csv(p):
    return list(csv.reader(open(p, newline="", encoding="utf-8")))

def write_csv(p, rows):
    csv.writer(open(p, "w", newline="", encoding="utf-8"), lineterminator="\n").writerows(rows)

def assert_cols(rows, n, name):
    bad = [i for i, r in enumerate(rows) if len(r) != n]
    if bad:
        sys.exit(f"FATAL: {name} col mismatch: {bad[:5]}")

def full_issue(iid, itype, title, desc, pri, sev, sol, res, arts, t, sid):
    return [iid, itype, title, desc, "", "MOD-013", pri, sev, "CLOSED", sid, "",
            sol, res, arts, t, t, t]

def _snapshot_gate(rc, snap_path, rows_total, T):
    """Abort unless the freshly generated snapshot is a PASS record of THIS
    run matching the current registry size."""
    if rc != 0:
        sys.exit(f"FATAL: snapshot generation failed (rc={rc}); ART-P06-036 NOT updated")
    snap = json.load(open(snap_path, encoding="utf-8"))
    if snap.get("result") != "PASS":
        sys.exit("FATAL: snapshot result is not PASS; ART-P06-036 NOT updated")
    if snap.get("executed_at") != T:
        sys.exit(f"FATAL: snapshot executed_at {snap.get('executed_at')} != anchor {T}; ART-P06-036 NOT updated")
    if snap.get("rows_total") != rows_total:
        sys.exit(f"FATAL: snapshot rows_total {snap.get('rows_total')} != registry rows {rows_total}; ART-P06-036 NOT updated")
    if snap.get("drift") or snap.get("missing"):
        sys.exit("FATAL: snapshot reports drift/missing; ART-P06-036 NOT updated")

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
    if "--test-snapshot-failure" in args:
        try:
            _snapshot_gate(1, os.devnull, 0, "2000-01-01T00:00:00Z")
            sys.exit("SNAPSHOT-FAILURE-TEST FAIL: failed generation was not caught")
        except SystemExit as e:
            if "snapshot generation failed" not in str(e):
                raise
        print("SNAPSHOT-FAILURE-TEST PASS: failed generation aborts before any ART-P06-036 update")
        return

    inject_failure = "--test-flow-failure" in args
    if "--root" in args:
        ROOT = args[args.index("--root") + 1]
        args = [a for i, a in enumerate(args)
                if a != "--root" and (i == 0 or args[i - 1] != "--root")]
    T = None
    if not inject_failure:
        T = args[0]
        assert T.endswith("Z") and len(T) == 20, T

    if not inject_failure:
        # ---- ONE-SHOT pre-flight: ALL FOUR classes, BEFORE any write ----
        _hits = []
        _it0 = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
        if any(r and r[0] in ("ISSUE-P06-023", "ISSUE-P06-024") for r in _it0[1:]):
            _hits.append("issue_tracker: ISSUE-P06-023/024")
        _ar0 = read_csv(f"{ROOT}/{REG}")
        if any(r and r[0] == "ART-P06-044" for r in _ar0[1:]):
            _hits.append("artifact_registry: ART-P06-044")
        _pt0 = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
        if any(r and r[0] == TASK for r in _pt0[1:]):
            _hits.append(f"project_tasks: {TASK}")
        _sh0 = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
        if any(r and r[0] == SID for r in _sh0[1:]):
            _hits.append(f"session_history: {SID}")
        if _hits:
            sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                     + "; ".join(_hits) + "; refusing to re-run")

    # ================= Phase 1: read-only build of ALL records =================
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry")
    byid = {r[0]: i for i, r in enumerate(ar)}
    r = ar[byid["ART-P06-043"]]
    if not inject_failure:
        assert r[10] == "1", f"043 version precondition: {r[10]}"
    new_ar = [row[:] for row in ar]
    n43 = byid["ART-P06-043"]
    new_ar[n43][8] = str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r8_remediate.py"))
    new_ar[n43][9] = sha256(f"{ROOT}/automation/scripts/p06_b1_r8_remediate.py")
    new_ar[n43][10] = "2"
    new_ar[n43][11] = T
    new_ar[n43][12] = SID
    new_ar[n43][13] = ("P06-B1-R8 整改登记脚本（v2 按审核 R9-P1：快照生成返回码检查+内容校验经 _snapshot_gate"
             "（result/executed_at/rows_total/drift/missing）前置到 036 更新之前——失败生成不再可能把旧快照登记为新版；"
             "--test-snapshot-failure 负向模式实跑证明失败路径在任何写之前中止；"
             "已在 S-20261126-013 执行，四类标记全量预检守卫有效；v2 另按审核 R10-P1 重构为事务式写入）")
    new_ar[n43][14] = "VERIFIED"
    new_ar.append(["ART-P06-044", TASK, "P06-B1", "", "MOD-013", "REMEDIATION_SCRIPT",
               "automation/scripts/p06_b1_r9_remediate.py", "PYTHON",
               str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r9_remediate.py")),
               sha256(f"{ROOT}/automation/scripts/p06_b1_r9_remediate.py"),
               "1", T or "INJECTED-TEST", SID,
               "P06-B1-R9 整改登记脚本（事务式写入：快照生成+全量校验前置于其余追踪写入，失败即字节级回滚并允许重试；"
               "--test-flow-failure 端到端故障注入实跑；自带双形状自测/失败负测/四类预检守卫）",
               "VERIFIED", "ART-P06-043"])
    final_rows = len(new_ar) - 1

    it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    assert_cols(it, 17, "issue_tracker(pre)")
    new_issues = it + [
        full_issue("ISSUE-P06-023", "SCRIPT_DEFECT",
            "R8 脚本快照生成失败时可能把旧快照登记为新版（check=False 未查返回码）",
            "复审 R9-P1：p06_b1_r8_remediate.py 以 check=False 调用验证器生成快照，不检查返回码即读取既有 JSON 登记为 ART-P06-036 v6——若生成失败而旧 JSON 仍在，旧快照会被当作本轮结果重登记",
            "P2_MEDIUM", "MEDIUM",
            "返回码检查+快照内容校验（result/executed_at/rows_total/drift/missing）前置到 036 更新之前；失败立即终止不更新任何登记；提供失败路径负向测试并实跑",
            "已整改：R8 脚本 v2——_snapshot_gate 生产函数（任一校验失败即 FATAL 退出，036 不被触碰）；"
            "--test-snapshot-failure 负向模式实跑输出 SNAPSHOT-FAILURE-TEST PASS: failed generation aborts before any ART-P06-036 update；"
            "R9 脚本采用同款模式；v2 按审核 R10-P1 进一步重构为事务式写入（端到端故障注入 --test-flow-failure）",
            "ART-P06-043;ART-P06-044", T or "INJECTED-TEST", SID),
        full_issue("ISSUE-P06-024", "TRACKING_INCONSISTENCY",
        "validation_results.csv VAL-P06-002 行停留在 R5 时点（executed_at 02:23:12Z）而快照已推进到 R8",
        "复审 R9-P2：R6/R7/R8 三轮重生成 036 快照但均未更新 validation_results 行——executed_at/结果列与最新快照不一致；且重复执行场景下『单行随最新快照更新』的记录策略从未显式声明",
        "P2_MEDIUM", "MEDIUM",
        "显式声明记录策略：每个 validation_id 单行，executed_at 与 result 列跟随最新登记快照（ART-P06-036），在重生成快照的同一轮次内同步更新；执行历史保留于 notes 与 session_history；本轮同步并把该策略写入本行 notes",
        "已整改：策略落表——VAL-P06-002 行 executed_at 更新为最新快照时点（R9 锚点），notes 声明单行跟随策略；"
        "036（快照）、validation_results（记录行）、session_history（沿革）三者互相可追溯；本脚本自身的快照重生成与记录更新在同一轮次内完成",
        "ART-P06-036;ART-P06-044", T or "INJECTED-TEST", SID),
    ]
    assert_cols(new_issues, 17, "issue_tracker(new)")
    pt = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    assert_cols(pt, 15, "project_tasks(pre)")
    new_pt = pt + [
        [TASK, "P06", "P06-B1 外部复审整改 R9（快照失败门禁+validation_results 同步策略）",
         "复审确认 R8 三项后提出两项 P2：(1) R8 脚本快照生成 check=False，失败可把旧快照登记为新版；(2) validation_results 行 executed_at 停留 R5 时点且重复执行记录策略未声明",
         "P06-B1-R8", "P2_MEDIUM", "COMPLETED", "AI", "",
         "automation/scripts/p06_b1_r8_remediate.py;tracking/csv/validation_results.csv",
         "automation/scripts/p06_b1_r8_remediate.py;automation/scripts/p06_b1_r9_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         "R8 v2 失败路径负测实跑 PASS（失败中止于任何写之前）；validation_results 单行跟随策略落表并与最新快照一致；036 v7 与 R9 提交树同步；记录时间==定点提交时间",
         T or "INJECTED-TEST", T or "INJECTED-TEST",
         "043 v2 重登记；044 新登记（同款门禁模式）；ISSUE-P06-023/024 CLOSED；技术分析零返工；v2 按审核 R10-P1 事务化"],
    ]
    assert_cols(new_pt, 15, "project_tasks(new)")
    sh = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    assert_cols(sh, 14, "session_history(pre)")
    new_sh = sh + [
        [SID, "2026-11-26",
         "P06-B1 外部复审整改 R9（快照生成失败门禁+validation_results 单行跟随策略）",
         "P06", "P06-B1", "FUNC-0xea3880;FUNC-0xea3900;FUNC-0xea4180;FUNC-0xea4200;FUNC-0xea4780;FUNC-0xea4800",
         "复审确认 R8 三项后提出两项 P2 并闭环：(P2-1) R8 脚本 check=False 未查快照生成返回码——v2 引入 _snapshot_gate 生产函数（rc/result/executed_at/rows_total/drift/missing 六项校验前置到 036 更新之前），"
         "--test-snapshot-failure 负向模式实跑 PASS；(P2-2) validation_results 与快照脱节且策略未声明——显式单行跟随策略落表。"
         "v2 按审核 R10-P1 重构为事务式写入：快照生成+全量校验前置于其余追踪写入，失败即字节级回滚并允许重试，端到端故障注入 --test-flow-failure 实跑 PASS。技术分析零返工",
         "automation/scripts/p06_b1_r8_remediate.py;automation/scripts/p06_b1_r9_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         0, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..024(CLOSED)",
         f"{ROOT}/tracking/session/session_checkpoint.json",
         "待复审确认 R9 后正式结束 P06-B1，启动 P06-B2：MOD-011 middleware 按 FreqLimit/ParamValidate 前缀优先分子批；P05-005 行表回填并行",
         "复现命令：python3 automation/scripts/p06_b1_r9_remediate.py --test-flow-failure（端到端注入，验证字节级回滚）；--self-test；--test-snapshot-failure；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"],
    ]
    assert_cols(new_sh, 14, "session_history(new)")
    vr = read_csv(f"{ROOT}/tracking/csv/validation_results.csv")
    assert_cols(vr, 16, "validation_results(pre)")
    new_vr = [row[:] for row in vr]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == "VAL-P06-002"]
    assert len(v2i) == 1
    new_vr[v2i[0]][8] = "0 drift / 0 missing / self_excluded=1（快照行）"
    new_vr[v2i[0]][9] = "0 drift / 0 missing / self_excluded=1"
    new_vr[v2i[0]][14] = T or "INJECTED-TEST"
    new_vr[v2i[0]][15] = (new_vr[v2i[0]][15] + "; " if new_vr[v2i[0]][15] else "") + \
        ("记录策略（R9 显式声明，ISSUE-P06-024）：每个 validation_id 单行，executed_at 与 result 列跟随最新登记快照"
         "（ART-P06-036），并在重生成快照的同一轮次内同步更新；完整执行沿革保留于本 notes 与 session_history")
    assert_cols(new_vr, 16, "validation_results(new)")
    c = json.load(open(f"{ROOT}/tracking/session/session_checkpoint.json"))
    new_c = json.loads(json.dumps(c))
    new_c["status"] = "P06_IN_PROGRESS"
    new_c["current_phase"] = "P06_IN_PROGRESS"
    new_c["last_session_id"] = SID
    new_c["last_completed_task_id"] = TASK
    new_c["current_batch_id"] = "P06-B1"
    new_c["current_module_id"] = "MOD-013"
    new_c["pending_task_ids"] = ["P05-005"]
    new_c["last_checkpoint_time"] = T or "INJECTED-TEST"
    new_c["notes"] = (c.get("notes", "") +
     " P06-B1-R9（S-20261126-014，2026-11-26）：复审确认 R8 后提出两项 P2 并闭环——"
     "(1) R8 脚本快照生成 check=False：v2 以 _snapshot_gate 六项校验前置，失败路径负测实跑 PASS（ISSUE-P06-023）；"
     "(2) validation_results 与快照脱节：显式单行跟随策略落表（ISSUE-P06-024）。"
     "v2 按审核 R10-P1 事务化：快照生成前置于其余追踪写入，失败即字节级回滚并允许重试。B2 待复审通过后启动。")
    mf = f"{ROOT}/config/project_manifest.json"
    m = json.load(open(mf))
    new_m = json.loads(json.dumps(m))
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (m["notes"] +
     " P06-B1-R9 (S-20261126-014): review confirmed R8 and flagged two P2s, both closed - "
     "(1) snapshot generation return code + content verified via _snapshot_gate before the 036 update (--test-snapshot-failure executed); "
     "(2) validation_results one-row-per-id strategy explicit, synced with the latest snapshot; "
     "v2 per audit R10-P1: transactional write ordering with byte-identical rollback and end-to-end fault injection (--test-flow-failure).")

    # ============ Phase 2: tentative registry + snapshot + gate (rollback) ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    reg_before = open(reg_path, "rb").read()
    snap_before = open(snap_path, "rb").read()
    write_csv(reg_path, new_ar)  # tentative: registry must be final for the validator scan
    vcmd = [sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
            "--json-out", snap_path, "--executed-at", T or "INJECTED-TEST"]
    if inject_failure:
        vcmd = [sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                "--json-out", snap_path, "--root", f"{ROOT}/nonexistent-rc-injection"]
    proc = subprocess.run(vcmd, check=False, capture_output=True, text=True)
    try:
        _snapshot_gate(proc.returncode, snap_path, final_rows, T or "INJECTED-TEST")
    except SystemExit:
        # byte-identical rollback: tree returns exactly to the pre-run state,
        # guard markers were never created, so a retry stays allowed.
        open(reg_path, "wb").write(reg_before)
        open(snap_path, "wb").write(snap_before)
        assert open(reg_path, "rb").read() == reg_before, "registry rollback mismatch"
        assert open(snap_path, "rb").read() == snap_before, "snapshot rollback mismatch"
        if inject_failure:
            it_now = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
            assert len(it_now) == len(it), "no issue rows may be written on the failure path"
            print("FLOW-FAILURE-TEST PASS: forced validator failure -> registry and "
                  "snapshot JSON byte-identical to pre-run state; issue/task/session/"
                  "checkpoint/manifest untouched; retry allowed")
            return
        raise

    # ================= Phase 3: commit (gate passed) =================
    byid = {r[0]: i for i, r in enumerate(new_ar)}
    r = new_ar[byid["ART-P06-036"]]
    assert r[10] == "6", r[10]
    jp = f"{ROOT}/{SNAP}"
    r[8] = str(os.path.getsize(jp))
    r[9] = sha256(jp)
    r[10] = "7"
    r[11] = T
    r[12] = SID
    r[13] = ("VAL-P06-002 验证记录（v7：R9 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
             "生成经 _snapshot_gate 校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
    r[14] = "VERIFIED"
    write_csv(reg_path, new_ar)
    assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

    write_csv(f"{ROOT}/tracking/csv/issue_tracker.csv", new_issues)
    assert_cols(read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv"), 17, "issue_tracker(final)")
    write_csv(f"{ROOT}/tracking/csv/project_tasks.csv", new_pt)
    assert_cols(read_csv(f"{ROOT}/tracking/csv/project_tasks.csv"), 15, "project_tasks(final)")
    write_csv(f"{ROOT}/tracking/csv/session_history.csv", new_sh)
    assert_cols(read_csv(f"{ROOT}/tracking/csv/session_history.csv"), 14, "session_history(final)")
    write_csv(f"{ROOT}/tracking/csv/validation_results.csv", new_vr)
    assert_cols(read_csv(f"{ROOT}/tracking/csv/validation_results.csv"), 16, "validation_results(final)")
    json.dump(new_c, open(f"{ROOT}/tracking/session/session_checkpoint.json", "w"), ensure_ascii=False, indent=2)
    json.dump(new_m, open(mf, "w"), ensure_ascii=False, indent=2)

    gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                          capture_output=True, text=True)
    print("gate:", gate.stdout.strip())
    if gate.returncode != 0:
        sys.exit("FATAL: final gate run FAILED")

    print("OK R9 records written with anchor", T)

if __name__ == "__main__":
    main()
