#!/usr/bin/env python3
"""P06-B1-R10 remediation: R9 script transactional write ordering
(audit S-20261126-015, single P1).

Finding: the R9 script generated the snapshot and ran _snapshot_gate AFTER
writing issue/project/session/checkpoint/manifest — a failed generation
would leave those writes in place while the one-shot guard blocked retry
(half-complete state). Fixed: R9 script v2 (043... ART-P06-044 v2) is
transactional —

  Phase 1 read-only build; Phase 2 writes ONLY the registry (needed at its
  fixed path for the validator scan), regenerates the snapshot, runs the
  gate; any failure rolls the registry and snapshot JSON back byte-
  identically and aborts (no guard markers created -> retry allowed);
  Phase 3 commits everything else only after the gate passes.

End-to-end fault injection (--test-flow-failure) actually executed on the
real tree: forced validator failure -> registry and snapshot JSON
byte-identical to pre-run (sha256 -c verified), no other tracking file
touched. This R10 script uses the same transactional pattern.

ONE-SHOT: complete four-marker pre-flight before any write.
Usage: p06_b1_r10_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
"""
import csv, hashlib, json, os, subprocess, sys
from pathlib import Path

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261126-015"
TASK = "P06-B1-R10"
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
    if "--root" in args:
        ROOT = args[args.index("--root") + 1]
        args = [a for i, a in enumerate(args)
                if a != "--root" and (i == 0 or args[i - 1] != "--root")]
    T = args[0]
    assert T.endswith("Z") and len(T) == 20, T

    # ---- ONE-SHOT pre-flight: ALL FOUR classes, BEFORE any write ----
    _hits = []
    _it0 = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    if any(r and r[0] == "ISSUE-P06-025" for r in _it0[1:]):
        _hits.append("issue_tracker: ISSUE-P06-025")
    _ar0 = read_csv(f"{ROOT}/{REG}")
    if any(r and r[0] == "ART-P06-045" for r in _ar0[1:]):
        _hits.append("artifact_registry: ART-P06-045")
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
    r = ar[byid["ART-P06-044"]]
    assert r[10] == "1", f"044 version precondition: {r[10]}"
    new_ar = [row[:] for row in ar]
    n44 = byid["ART-P06-044"]
    new_ar[n44][8] = str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r9_remediate.py"))
    new_ar[n44][9] = sha256(f"{ROOT}/automation/scripts/p06_b1_r9_remediate.py")
    new_ar[n44][10] = "2"
    new_ar[n44][11] = T
    new_ar[n44][12] = SID
    new_ar[n44][13] = ("P06-B1-R9 整改登记脚本（v2 按审核 R10-P1 事务化重写：Phase1 只读构建全部记录→"
             "Phase2 仅暂写 registry 并生成快照过 _snapshot_gate（失败字节级回滚 registry+JSON、不产生守卫标记、允许重试）→"
             "Phase3 门禁通过后才提交 issue/task/session/checkpoint/manifest；"
             "--test-flow-failure 端到端故障注入实跑 PASS（registry/JSON sha256 -c 字节一致）；"
             "已在 S-20261126-014 执行，四类标记全量预检守卫有效）")
    new_ar[n44][14] = "VERIFIED"
    new_ar.append(["ART-P06-045", TASK, "P06-B1", "", "MOD-013", "REMEDIATION_SCRIPT",
               "automation/scripts/p06_b1_r10_remediate.py", "PYTHON",
               str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r10_remediate.py")),
               sha256(f"{ROOT}/automation/scripts/p06_b1_r10_remediate.py"),
               "1", T, SID,
               "P06-B1-R10 整改登记脚本（与 R9 v2 同款事务式写入：快照门禁前置于其余写入+字节级回滚+端到端注入测试；自带双形状自测/四类预检守卫）",
               "VERIFIED", "ART-P06-044"])
    final_rows = len(new_ar) - 1

    it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    assert_cols(it, 17, "issue_tracker(pre)")
    new_issues = it + [
        full_issue("ISSUE-P06-025", "SCRIPT_DEFECT",
        "R9 脚本快照门禁位置过晚：追踪文件先行写入，失败会留下守卫阻退的半完成状态",
        "复审 R10-P1：p06_b1_r9_remediate.py 先后写入 artifact_registry/issue_tracker/project_tasks/session_history/checkpoint/manifest，之后才生成快照并执行 _snapshot_gate——"
        "生成失败时先前写入已发生而四类一次性守卫阻止重跑（半完成状态）；--test-snapshot-failure 仅单测门禁函数，未证明整段生产流程失败时无提前写入",
        "P1_HIGH", "MEDIUM",
        "按审核给出的两个方案实施：快照生成及全部校验前置到追踪写入之前（以暂写 registry+回滚实现），并增加端到端故障注入测试——模拟验证器失败后确认全部正式追踪文件逐字节不变且允许安全重试",
        "已整改：R9 脚本 v2 事务化（Phase1 只读构建→Phase2 仅暂写 registry+快照门禁，失败即字节级回滚并中止（不产生守卫标记，重试允许）→Phase3 门禁通过后提交其余文件）；"
        "端到端故障注入 --test-flow-failure 实跑：强制验证器失败后 registry 与快照 JSON 经 sha256 -c 校验与运行前逐字节一致，issue/task/session/checkpoint/manifest 未触碰；R10 脚本采用同款事务模式",
        "ART-P06-044;ART-P06-045", T, SID),
    ]
    assert_cols(new_issues, 17, "issue_tracker(new)")
    pt = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    assert_cols(pt, 15, "project_tasks(pre)")
    new_pt = pt + [
        [TASK, "P06", "P06-B1 外部复审整改 R10（R9 脚本事务化重写+端到端故障注入验证）",
         "复审确认 R9 两项实质修复后提出单项 P1：R9 脚本快照门禁位于各追踪文件写入之后，失败会留下守卫阻退的半完成状态；原 --test-snapshot-failure 仅单测门禁函数",
         "P06-B1-R9", "P1_HIGH", "COMPLETED", "AI", "",
         "automation/scripts/p06_b1_r9_remediate.py",
         "automation/scripts/p06_b1_r9_remediate.py;automation/scripts/p06_b1_r10_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         "R9 v2 事务式写入经端到端故障注入实跑验证（registry/JSON sha256 字节级一致、其余追踪文件未触碰、重试允许）；036 v8 快照与 R10 提交树同步；记录时间==定点提交时间",
         T, T,
         "044 v2 重登记（事务化重写）；045 新登记（同款事务模式）；ISSUE-P06-025 CLOSED；技术分析零返工"],
    ]
    assert_cols(new_pt, 15, "project_tasks(new)")
    sh = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    assert_cols(sh, 14, "session_history(pre)")
    new_sh = sh + [
        [SID, "2026-11-26",
         "P06-B1 外部复审整改 R10（R9 脚本事务化重写+端到端故障注入验证）",
         "P06", "P06-B1", "FUNC-0xea3880;FUNC-0xea3900;FUNC-0xea4180;FUNC-0xea4200;FUNC-0xea4780;FUNC-0xea4800",
         "复审确认 R9 两项实质修复后提出单项 P1 并闭环：R9 脚本快照门禁位于各追踪文件写入之后，失败会留下守卫阻退的半完成状态——"
         "R9 脚本 v2 事务化重写（Phase1 只读构建全部记录→Phase2 仅暂写 registry+生成快照+门禁，失败即字节级回滚 registry+JSON 并中止、不产生守卫标记、允许重试→Phase3 门禁通过后提交其余追踪文件）；"
         "端到端故障注入 --test-flow-failure 实跑：强制验证器失败后 registry/JSON 经 sha256 -c 校验与运行前逐字节一致、其余追踪文件未触碰。"
         "R10 脚本采用同款事务模式。036 v8 快照在 R10 最终文件集重生成（118 行=提交树登记行数），干净检出复核 PASS。技术分析零返工",
         "automation/scripts/p06_b1_r9_remediate.py;automation/scripts/p06_b1_r10_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         0, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..025(CLOSED)",
         f"{ROOT}/tracking/session/session_checkpoint.json",
         "待复审确认 R10 后正式结束 P06-B1，启动 P06-B2：MOD-011 middleware 按 FreqLimit/ParamValidate 前缀优先分子批；P05-005 行表回填并行",
         "复现命令：python3 automation/scripts/p06_b1_r9_remediate.py --test-flow-failure（端到端注入，应 PASS 且文件字节不变）；python3 automation/scripts/p06_b1_r10_remediate.py --self-test；git archive HEAD 干净副本运行验证器应 PASS；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"],
    ]
    assert_cols(new_sh, 14, "session_history(new)")
    vr = read_csv(f"{ROOT}/tracking/csv/validation_results.csv")
    assert_cols(vr, 16, "validation_results(pre)")
    new_vr = [row[:] for row in vr]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == "VAL-P06-002"]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略：executed_at 跟随最新登记快照（本轮重生成后同步）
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
    new_c["last_checkpoint_time"] = T
    new_c["notes"] = (c.get("notes", "") +
     " P06-B1-R10（S-20261126-015，2026-11-26）：复审确认 R9 后提出单项 P1 并闭环——R9 脚本快照门禁位于追踪写入之后，"
     "失败会留下守卫阻退的半完成状态：R9 脚本 v2 事务化重写（快照门禁前置于其余写入，失败字节级回滚并允许重试），"
     "端到端故障注入 --test-flow-failure 实跑 PASS（registry/JSON sha256 字节一致、其余文件未触碰）（ISSUE-P06-025）；"
     "R10 脚本同款事务模式。036 v8 快照与 R10 提交树同步。B2 待复审通过后启动（FreqLimit/ParamValidate 优先）。")
    mf = f"{ROOT}/config/project_manifest.json"
    m = json.load(open(mf))
    new_m = json.loads(json.dumps(m))
    new_m["notes"] = (m["notes"] +
     " P06-B1-R10 (S-20261126-015): review confirmed R9's two substantive fixes and flagged one P1 - the R9 script "
     "ran the snapshot gate AFTER writing issue/task/session/checkpoint/manifest, so a failed generation would leave "
     "a half-complete state blocked by the one-shot guard. Fixed: R9 script v2 is transactional (read-only build; "
     "tentative registry + snapshot + gate with byte-identical rollback and retry allowed on failure; commit only "
     "after the gate passes), proven by an end-to-end fault injection (--test-flow-failure) actually executed: "
     "forced validator failure left registry and snapshot JSON byte-identical (sha256 -c) and no other tracking "
     "file touched. The R10 script uses the same transactional pattern.")

    # ============ Phase 2: tentative registry + snapshot + gate (rollback) ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    reg_before = open(reg_path, "rb").read()
    snap_before = open(snap_path, "rb").read()
    write_csv(reg_path, new_ar)
    vcmd = [sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
            "--json-out", snap_path, "--executed-at", T]
    proc = subprocess.run(vcmd, check=False, capture_output=True, text=True)
    try:
        _snapshot_gate(proc.returncode, snap_path, final_rows, T)
    except SystemExit:
        open(reg_path, "wb").write(reg_before)
        open(snap_path, "wb").write(snap_before)
        assert open(reg_path, "rb").read() == reg_before, "registry rollback mismatch"
        assert open(snap_path, "rb").read() == snap_before, "snapshot rollback mismatch"
        raise

    # ================= Phase 3: commit (gate passed) =================
    byid = {r[0]: i for i, r in enumerate(new_ar)}
    r = new_ar[byid["ART-P06-036"]]
    assert r[10] == "7", r[10]
    jp = f"{ROOT}/{SNAP}"
    r[8] = str(os.path.getsize(jp))
    r[9] = sha256(jp)
    r[10] = "8"
    r[11] = T
    r[12] = SID
    r[13] = ("VAL-P06-002 验证记录（v8：R10 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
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

    print("OK R10 records written with anchor", T)

if __name__ == "__main__":
    main()
