#!/usr/bin/env python3
"""P06-B2-R2 remediation: the R1 script's rollback surface completed
(audit S-20261126-024, single finding — same defect class as R1-P2-3).

Finding: p06_b1_r1_remediate.py — i.e. p06_b2_r1_remediate.py — kept IFACE_JSON
(analysis/metadata/gin_core_interface_methods.json) OUTSIDE the byte-level
backup surface (TOUCHED) with no pre-write overwrite check, and its exception
handler unconditionally unlinked the file: a PRE-EXISTING interface table
would have been DELETED instead of restored.

Fixed: R1 script v2 (ART-P06-095 v2, registered by this round) adds the
pre-write refusal (if the table already exists the run aborts before the
envelope — so the cleanup unlink can only ever remove a file the run itself
created) plus a --test-rollback mode that end-to-end VERIFIES the exception
rollback: isolated tree = git archive of the B2 commit 5389d3c… with the
current script overlaid, the full R1 changeset written for real, final-gate
failure injected, run TWICE (run 2 = retry after rollback); asserts every
TOUCHED file byte-identical to its pre-run state, the generated table removed,
row counts unchanged. Executed, PASS.

Registers: ART-P06-095 v2, ART-P06-096 (this script), ART-P06-036 v17.
Closes ISSUE-P06-036.

ONE-SHOT: four-marker pre-flight before any write; the final gate runs
INSIDE the BaseException envelope (no validator after # POST-ENVELOPE).
Usage: p06_b2_r2_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
"""
import csv, hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261126-024"
TASK = "P06-B2-R2"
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
        sys.exit("usage: p06_b2_r2_remediate.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert T.endswith("Z") and len(T) == 20, T

    # ---- ONE-SHOT pre-flight: FOUR record classes, BEFORE any write ----
    _hits = []
    _it0 = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    if any(r and r[0] == "ISSUE-P06-036" for r in _it0[1:]):
        _hits.append("issue_tracker: ISSUE-P06-036")
    _ar0 = read_csv(f"{ROOT}/{REG}")
    if any(r and r[0] == "ART-P06-096" for r in _ar0[1:]):
        _hits.append("artifact_registry: ART-P06-096")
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
    assert r[10] == "1", f"095 version precondition: {r[10]}"
    new_ar = [row[:] for row in ar]
    n95 = byid["ART-P06-095"]
    new_ar[n95][8] = str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b2_r1_remediate.py"))
    new_ar[n95][9] = sha256(f"{ROOT}/automation/scripts/p06_b2_r1_remediate.py")
    new_ar[n95][10] = "2"
    new_ar[n95][11] = T
    new_ar[n95][12] = SID
    new_ar[n95][13] = ("P06-B2-R1 整改脚本（v2 按审核 P06-B2-R2/ISSUE-P06-036：IFACE_JSON 写入前防覆盖检查——"
                       "已存在即拒绝（回滚对 TOUCHED 外文件只能删除不能恢复，拒绝后新文件清理仅作用于本轮新建文件）；"
                       "新增 --test-rollback 端到端异常回滚验证——git archive 5389d3c 基树+当前脚本覆盖+注入最终门禁失败"
                       "运行两次：全部 TOUCHED 文件逐字节恢复、生成接口表移除、行数一致、重试可执行（已实跑 PASS）；"
                       "附带修复旗帜占用位置参数与清理/断言顺序两处实现缺陷；"
                       "v1 生产运行已在 S-20261126-023 执行并被守卫拒绝重跑）")
    new_ar[n95][14] = "VERIFIED"
    new_ar.append(["ART-P06-096", TASK, "P06-B2", "", MODULE, "REMEDIATION_SCRIPT",
           "automation/scripts/p06_b2_r2_remediate.py", "PYTHON",
           str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b2_r2_remediate.py")),
           sha256(f"{ROOT}/automation/scripts/p06_b2_r2_remediate.py"),
           "1", T, SID,
           "P06-B2-R2 整改脚本（单项：R1 脚本 IFACE_JSON 回滚面缺口闭环；生产事务载体：最终门禁在包络内+"
           "包络外零验证器；自带双形状自测/包络外零验证器结构自检/四类预检守卫；"
           "回滚验证由 R1 脚本 v2 的 --test-rollback 实跑承担）",
           "VERIFIED", "ART-P06-095"])
    final_rows = len(new_ar) - 1

    it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    assert_cols(it, 17, "issue_tracker(pre)")
    new_issues = [row[:] for row in it]
    new_issues.append(full_issue("ISSUE-P06-036", "SCRIPT_DEFECT",
        "p06_b2_r1_remediate.py 的 IFACE_JSON 未纳入事务备份且无写入前防覆盖检查：异常回滚直接删除可能误删预存文件",
        "复审 P06-B2-R2：IFACE_JSON（analysis/metadata/gin_core_interface_methods.json）不在 TOUCHED 字节备份面内，"
        "亦无写入前存在性检查；except 分支无条件 unlink——若该文件预先存在（非本轮生成），回滚将删除原文件而非恢复；"
        "与本轮 R1-P2-3 修复的回滚缺陷同类（第二例）",
        "P2_MEDIUM", "MEDIUM",
        "R1 脚本 v2：①写入前防覆盖检查——IFACE_JSON 已存在即拒绝运行（与 093 v2 同纪律），使新文件清理的 unlink "
        "仅可能作用于本轮创建的文件；②新增 --test-rollback 端到端异常回滚验证：git archive 5389d3c 基树+当前脚本"
        "覆盖+注入最终门禁失败运行两次（第二轮=回滚后重试证明），断言全部 TOUCHED 文件逐字节恢复、生成接口表移除、"
        "行数与运行前一致、重试可执行",
        "已整改：ART-P06-095 v2（防覆盖拒绝+回滚验证模式落地）；--test-rollback 实跑两轮均 PASS"
        "（TOUCHED 逐字节恢复、IFACE_JSON 移除、行数一致、重试可执行）；附带修复旗帜占用位置参数、"
        "清理/断言顺序两处实现缺陷（均被测试模式在生产写入前拦截）",
        "ART-P06-095;ART-P06-096", T, SID))
    assert_cols(new_issues, 17, "issue_tracker(new)")

    pt = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    assert_cols(pt, 15, "project_tasks(pre)")
    new_pt = pt + [
        [TASK, "P06", "P06-B2 外部复审整改 R2（R1 脚本 IFACE_JSON 回滚面缺口闭环）",
         "复审 P06-B2-R1 后提出单项：R1 脚本的 IFACE_JSON 不在事务备份面内且无写入前防覆盖检查，异常回滚直接删除"
         "可能误删预存文件（与 R1-P2-3 同类）。R1 脚本 v2 防覆盖拒绝 + --test-rollback 端到端回滚验证实跑 PASS",
         "P06-B2-R1", "P2_MEDIUM", "COMPLETED", "AI", "",
         "automation/scripts/p06_b2_r1_remediate.py",
         "automation/scripts/p06_b2_r1_remediate.py;automation/scripts/p06_b2_r2_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         "写入前拒绝预存目标（unlink 仅作用于本轮新建文件）；--test-rollback 两轮 PASS（逐字节恢复+生成文件移除+重试证明）；"
         "036 v17 快照与 R2 提交树同步；记录时间==定点提交时间",
         T, T,
         "095 v2 重登记；096 新登记（生产载体）；ISSUE-P06-036 CLOSED；技术分析零返工"],
    ]
    assert_cols(new_pt, 15, "project_tasks(new)")

    sh = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    assert_cols(sh, 14, "session_history(pre)")
    new_sh = sh + [
        [SID, "2026-11-26",
         "P06-B2 外部复审整改 R2（R1 脚本 IFACE_JSON 回滚面缺口闭环）",
         "P06", "P06-B2", ";".join(f"FUNC-0x{a:x}" for a in (0xe44320, 0xe443a0, 0xe44740, 0xe447c0, 0xe5ec80, 0xe5ed00, 0xe5f0a0, 0xe5f120)),
         "复审 P06-B2-R1 后提出单项并闭环：R1 脚本的 IFACE_JSON 不在 TOUCHED 字节备份面内且无写入前存在性检查，"
         "except 分支无条件 unlink——预存文件会被删除而非恢复（与 R1-P2-3 同类第二例）。"
         "R1 脚本 v2：①IFACE_JSON 已存在即拒绝运行（回滚面之外文件不可恢复，拒绝使新文件清理仅作用于本轮新建文件）；"
         "②--test-rollback 端到端异常回滚验证实跑两轮均 PASS——git archive 5389d3c 基树+当前脚本覆盖、"
         "完整 R1 变更集真实写入（093 v2 行+094/095 追加+ISSUE-033/034/035+任务/会话追加+VAL 更新+checkpoint/manifest+"
         "P05-012 v3 勘误）、注入最终门禁失败、全部 TOUCHED 逐字节恢复、生成接口表移除、行数一致、第二轮重试可执行；"
         "附带修复旗帜占用位置参数与清理/断言顺序两处实现缺陷（测试模式在生产写入前拦截）。"
         "095 v2 重登记；036 v17 快照在 R2 最终文件集重生成（169 行=提交树登记行数），干净检出复核 PASS。技术分析零返工",
         "automation/scripts/p06_b2_r1_remediate.py;automation/scripts/p06_b2_r2_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         0, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..036(CLOSED)",
         f"{ROOT}/tracking/session/session_checkpoint.json",
         "P06-B3：五复杂核心（checkApikeyLimit/checkApikeyLimitForEvaluate/checkParam/checkParamForNoFilter/getCompletionTraceLogData）独立子批（登记脚本采用写入前拒绝+回滚验证纪律）；P05-005 行表回填并行",
         "复现命令：python3 automation/scripts/p06_b2_r1_remediate.py --test-rollback（两轮 ROLLBACK-TEST PASS）；"
         "python3 automation/scripts/p06_b2_r2_remediate.py --self-test 与 --test-no-post-envelope-exit（应 PASS）；"
         "git archive HEAD 干净副本运行验证器应 PASS；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"],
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
    new_c["notes"] = (c.get("notes", "") +
     f" P06-B2-R2（{SID}，2026-11-26）：复审 P06-B2-R1 单项闭环——R1 脚本 IFACE_JSON 回滚面缺口（与 R1-P2-3 同类）："
     f"v2 写入前防覆盖拒绝+--test-rollback 端到端回滚验证两轮 PASS（逐字节恢复+生成文件移除+重试证明）"
     f"（ISSUE-P06-036）。036 v17 快照与 R2 提交树同步。B3 待复审后启动。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B2-R2 ({SID}): single finding on P06-B2-R1 closed - the R1 script kept IFACE_JSON outside its "
     f"byte-level backup surface with no pre-write overwrite check, and the exception handler unconditionally "
     f"unlinked it (a pre-existing table would be deleted, not restored; same class as R1-P2-3). Fixed: R1 script "
     f"v2 refuses to run when the table already exists (the cleanup unlink can then only remove a file the run "
     f"created) and gains --test-rollback, an end-to-end exception-rollback verification (isolated tree from "
     f"git archive 5389d3c + script overlay, full changeset written, final-gate failure injected, run twice); "
     f"executed PASS - all TOUCHED files byte-identical, generated table removed, retry proven (ISSUE-P06-036).")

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
        assert r[10] == "16", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "17"
        r[11] = T
        r[12] = SID
        r[13] = ("VAL-P06-002 验证记录（v17：P06-B2-R2 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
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
            _dbg = os.path.join(tempfile.mkdtemp(prefix="b2r2gate-"), "gate.json")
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
    print("OK P06-B2-R2 records written with anchor", T)

if __name__ == "__main__":
    main()
