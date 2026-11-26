#!/usr/bin/env python3
"""P06-B2-R3 remediation: refusal negative test + stale checkpoint plan
(audit S-20261126-025, two findings).

1. (ISSUE-P06-037) The rollback rehearsal verified the new-file deletion and
   the retry but NOT the core protective condition of the v2 fix: a
   PRE-EXISTING interface table must cause a refusal that leaves the original
   file untouched. Fixed: R1 script v3 (ART-P06-095 v3) adds --test-refusal —
   isolated tree from git archive 5389d3c…, sentinel table planted, run
   against it; asserts non-zero exit + the refusal message + the sentinel
   bytes unchanged + every TOUCHED file equal to its pre-run state. Executed,
   PASS.

2. (ISSUE-P06-038) session_checkpoint.json next_session_plan still said
   "启动 P06-B2", conflicting with last_completed_task_id=P06-B2-R2 and the
   session records' P06-B3 plan. Fixed: this round sets
   next_session_plan to the current plan (P06-B3 five complex cores +
   P05-005 parallel), consistent with the S-20261126-024 session row.

Registers: ART-P06-095 v3, ART-P06-097 (this script), ART-P06-036 v18.
Closes ISSUE-P06-037/038.

ONE-SHOT: four-marker pre-flight before any write; the final gate runs
INSIDE the BaseException envelope (no validator after # POST-ENVELOPE).
Usage: p06_b2_r3_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
"""
import csv, hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261126-025"
TASK = "P06-B2-R3"
BATCH = "P06-B2"
MODULE = "MOD-011"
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
    return [iid, itype, title, desc, "", MODULE, pri, sev, "CLOSED", sid, "",
            sol, res, arts, t, t, t]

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

    if "--root" in args:
        ROOT = args[args.index("--root") + 1]
        args = [a for i, a in enumerate(args)
                if a != "--root" and (i == 0 or args[i - 1] != "--root")]
    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit("usage: p06_b2_r3_remediate.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert T.endswith("Z") and len(T) == 20, T

    # ---- ONE-SHOT pre-flight: FOUR record classes, BEFORE any write ----
    _hits = []
    _it0 = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    if any(r and r[0] == "ISSUE-P06-037" for r in _it0[1:]):
        _hits.append("issue_tracker: ISSUE-P06-037")
    _ar0 = read_csv(f"{ROOT}/{REG}")
    if any(r and r[0] == "ART-P06-097" for r in _ar0[1:]):
        _hits.append("artifact_registry: ART-P06-097")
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
    r = ar[byid["ART-P06-095"]]
    assert r[10] == "2", f"095 version precondition: {r[10]}"
    new_ar = [row[:] for row in ar]
    n95 = byid["ART-P06-095"]
    new_ar[n95][8] = str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b2_r1_remediate.py"))
    new_ar[n95][9] = sha256(f"{ROOT}/automation/scripts/p06_b2_r1_remediate.py")
    new_ar[n95][10] = "3"
    new_ar[n95][11] = T
    new_ar[n95][12] = SID
    new_ar[n95][13] = ("P06-B2-R1 整改脚本（v3 按审核 P06-B2-R3/ISSUE-P06-037：新增 --test-refusal 负向测试——"
                       "隔离树预存哨兵接口表后运行，断言非零退出+拒绝消息+哨兵字节不变+全部 TOUCHED 文件与运行前一致"
                       "（v2 修复的核心保护条件『目标已存在即拒绝且原文件不动』首次获得直接实证）；"
                       "v2 的防覆盖拒绝/--test-rollback 回滚验证与 v1 生产运行沿革不变）")
    new_ar[n95][14] = "VERIFIED"
    new_ar.append(["ART-P06-097", TASK, "P06-B2", "", MODULE, "REMEDIATION_SCRIPT",
           "automation/scripts/p06_b2_r3_remediate.py", "PYTHON",
           str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b2_r3_remediate.py")),
           sha256(f"{ROOT}/automation/scripts/p06_b2_r3_remediate.py"),
           "1", T, SID,
           "P06-B2-R3 整改脚本（两项：R1 脚本拒绝负测落地实证 + checkpoint next_session_plan 过期修正为 P06-B3 计划；"
           "生产事务载体：最终门禁在包络内+包络外零验证器；自带双形状自测/结构自检/四类预检守卫）",
           "VERIFIED", "ART-P06-095"])
    final_rows = len(new_ar) - 1

    it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    assert_cols(it, 17, "issue_tracker(pre)")
    new_issues = [row[:] for row in it]
    new_issues.append(full_issue("ISSUE-P06-037", "TEST_COVERAGE_GAP",
        "回滚演练未覆盖 v2 修复的核心保护条件：『目标文件预存时拒绝执行且原文件保持不变』缺负向测试",
        "复审 P06-B2-R3：--test-rollback 验证了新文件删除与两轮重试，但未测 IFACE_JSON 预存场景——"
        "写入前拒绝守卫（v2 修复的存在理由）无直接实证",
        "P2_MEDIUM", "MEDIUM",
        "R1 脚本 v3 新增 --test-refusal：隔离树（git archive 5389d3c）预存哨兵接口表后运行，断言非零退出、"
        "拒绝消息、哨兵字节不变、全部 TOUCHED 文件与运行前一致",
        "已整改：--test-refusal 实跑 PASS（哨兵字节不变、零副作用）；与 --test-rollback 合成完整保护矩阵"
        "（预存→拒绝+原文件不动；新建→回滚+移除+重试）",
        "ART-P06-095;ART-P06-097", T, SID))
    new_issues.append(full_issue("ISSUE-P06-038", "STATE_INCONSISTENCY",
        "session_checkpoint.json 的 next_session_plan 仍为『启动 P06-B2』，与 R2 完成状态及 P06-B3 计划冲突",
        "复审 P06-B2-R3：checkpoint.last_completed_task_id=P06-B2-R2 且会话记录的下一步均为 P06-B3，"
        "但 next_session_plan 字段停留于 B2 启动前状态（R2 整改脚本未刷新该字段）",
        "P2_MEDIUM", "MEDIUM",
        "R3 事务将 next_session_plan 更新为当前计划（P06-B3 五复杂核心独立子批+P05-005 并行），"
        "与 S-20261126-024 会话行一致；后续轮次脚本固化刷新该字段的纪律",
        "已整改：next_session_plan 与 last_completed_task_id/会话记录三方一致（本事务内更新并经门禁核验）",
        "ART-P06-097", T, SID))
    assert_cols(new_issues, 17, "issue_tracker(new)")

    pt = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    assert_cols(pt, 15, "project_tasks(pre)")
    new_pt = pt + [
        [TASK, "P06", "P06-B2 外部复审整改 R3（拒绝负测补齐+checkpoint 计划字段过期修正）",
         "复审 P06-B2-R2 后提出两项：①回滚演练缺『预存目标→拒绝且原文件不动』负向测试；②checkpoint "
         "next_session_plan 仍为 B2 启动前文案。R1 脚本 v3 --test-refusal 实跑 PASS；checkpoint 计划字段同步为 P06-B3",
         "P06-B2-R2", "P2_MEDIUM", "COMPLETED", "AI", "",
         "automation/scripts/p06_b2_r1_remediate.py;tracking/session/session_checkpoint.json",
         "automation/scripts/p06_b2_r1_remediate.py;automation/scripts/p06_b2_r3_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         "--test-refusal 实跑 PASS（哨兵不变+零副作用）；next_session_plan 与 R2 状态/会话记录三方一致；"
         "036 v18 快照与 R3 提交树同步；记录时间==定点提交时间",
         T, T,
         "095 v3 重登记；097 新登记（生产载体）；ISSUE-P06-037/038 CLOSED；技术分析零返工"],
    ]
    assert_cols(new_pt, 15, "project_tasks(new)")

    sh = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    assert_cols(sh, 14, "session_history(pre)")
    new_sh = sh + [
        [SID, "2026-11-26",
         "P06-B2 外部复审整改 R3（拒绝负测补齐+checkpoint 计划字段过期修正）",
         "P06", "P06-B2", ";".join(f"FUNC-0x{a:x}" for a in (0xe44320, 0xe443a0, 0xe44740, 0xe447c0, 0xe5ec80, 0xe5ed00, 0xe5f0a0, 0xe5f120)),
         "复审 P06-B2-R2 后提出两项并闭环：①回滚演练未测 v2 修复的核心保护条件（预存目标→拒绝且原文件不动）——"
         "R1 脚本 v3 新增 --test-refusal 并实跑 PASS（隔离树预存哨兵接口表：非零退出+拒绝消息+哨兵字节不变+"
         "全部 TOUCHED 文件与运行前一致；与 --test-rollback 合成完整保护矩阵：预存→拒绝不动/新建→回滚移除重试）；"
         "②checkpoint next_session_plan 停留于 B2 启动前文案——本事务更新为 P06-B3 计划（五复杂核心独立子批+"
         "P05-005 并行），与 last_completed_task_id=P06-B2-R2 及 S-20261126-024 会话行三方一致；"
         "后续轮次脚本固化刷新该字段。095 v3 重登记；036 v18 快照在 R3 最终文件集重生成"
         "（170 行=提交树登记行数），干净检出复核 PASS。技术分析零返工",
         "automation/scripts/p06_b2_r1_remediate.py;automation/scripts/p06_b2_r3_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         0, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..038(CLOSED)",
         f"{ROOT}/tracking/session/session_checkpoint.json",
         "P06-B3：五复杂核心（checkApikeyLimit/checkApikeyLimitForEvaluate/checkParam/checkParamForNoFilter/getCompletionTraceLogData）独立子批（登记脚本采用写入前拒绝+回滚验证+拒绝负测纪律）；P05-005 行表回填并行",
         "复现命令：python3 automation/scripts/p06_b2_r1_remediate.py --test-refusal（REFUSAL-TEST PASS）与 "
         "--test-rollback（两轮 ROLLBACK-TEST PASS）；python3 automation/scripts/p06_b2_r3_remediate.py --self-test "
         "与 --test-no-post-envelope-exit（应 PASS）；git archive HEAD 干净副本运行验证器应 PASS；"
         "本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"],
    ]
    assert_cols(new_sh, 14, "session_history(new)")

    vr = read_csv(f"{ROOT}/tracking/csv/validation_results.csv")
    assert_cols(vr, 16, "validation_results(pre)")
    new_vr = [row[:] for row in vr]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == "VAL-P06-002"]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024）

    c = json.load(open(f"{ROOT}/tracking/session/session_checkpoint.json"))
    new_c = json.loads(json.dumps(c))
    new_m = json.loads(json.dumps(json.load(open(f"{ROOT}/config/project_manifest.json"))))
    new_c["status"] = "P06_IN_PROGRESS"
    new_c["current_phase"] = "P06_IN_PROGRESS"
    new_c["last_session_id"] = SID
    new_c["last_completed_task_id"] = TASK
    new_c["current_batch_id"] = "P06-B2"
    new_c["current_module_id"] = MODULE
    new_c["pending_task_ids"] = ["P05-005"]
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = ("P06-B3：五复杂核心（checkApikeyLimit/checkApikeyLimitForEvaluate/"
     "checkParam/checkParamForNoFilter/getCompletionTraceLogData）独立子批（登记脚本采用写入前拒绝+回滚验证+"
     "拒绝负测纪律）；P05-005 行表回填并行")
    new_c["notes"] = (c.get("notes", "") +
     f" P06-B2-R3（{SID}，2026-11-26）：复审 P06-B2-R2 两项闭环——①R1 脚本 v3 --test-refusal 实跑 PASS"
     f"（预存哨兵→拒绝+字节不变+零副作用，补齐 v2 修复的核心保护条件实证）；②next_session_plan 由 B2 启动前"
     f"文案更新为 P06-B3 计划，与 R2 状态/会话记录三方一致（ISSUE-P06-037/038）。036 v18 快照与 R3 提交树同步。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B2-R3 ({SID}): two findings on P06-B2-R2 closed - (1) R1 script v3 adds --test-refusal, the "
     f"negative test for the core protective condition of the v2 fix (pre-existing table planted in an isolated "
     f"tree: non-zero exit, refusal message, sentinel bytes unchanged, zero side effects on all TOUCHED files; "
     f"executed PASS); (2) session_checkpoint.json next_session_plan updated from the stale pre-B2 wording to "
     f"the current P06-B3 plan, consistent with last_completed_task_id=P06-B2-R2 and the session records "
     f"(ISSUE-P06-037/038).")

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
        assert r[10] == "17", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "18"
        r[11] = T
        r[12] = SID
        r[13] = ("VAL-P06-002 验证记录（v18：P06-B2-R3 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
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
        p06_txn.atomic_write(f"{ROOT}/tracking/session/session_checkpoint.json",
                             json.dumps(new_c, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/config/project_manifest.json",
                             json.dumps(new_m, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                              capture_output=True, text=True)
        if gate.returncode != 0:
            import tempfile
            _dbg = os.path.join(tempfile.mkdtemp(prefix="b2r3gate-"), "gate.json")
            subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                            "--json-out", _dbg], capture_output=True, text=True)
            _det = ""
            try:
                _j = json.load(open(_dbg, encoding="utf-8"))
                _det = "\ndrift detail: " + json.dumps(_j.get("drift"))[:1600]
            except Exception:
                pass
            sys.exit(f"FATAL: final gate failed (rc={gate.returncode}); rolling back all files\n"
                     f"gate stdout: {gate.stdout[-400:]}{_det}\ngate stderr: {gate.stderr[-400:]}")
    except BaseException:
        p06_txn.rollback(states)
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY (no validator invocation allowed
    # here — structurally asserted by --test-no-post-envelope-exit)
    print("OK P06-B2-R3 records written with anchor", T)

if __name__ == "__main__":
    main()
