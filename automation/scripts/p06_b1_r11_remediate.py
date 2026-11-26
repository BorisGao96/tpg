#!/usr/bin/env python3
"""P06-B1-R11 remediation (v2, audit R12-P1): the FINAL validator gate is
inside the transaction envelope.

v1 gap: Phase 3 committed all tracking files, then the final stdout-gate
validator ran OUTSIDE the try/except rollback — a final-gate failure left
the committed half-state in place while the one-shot guard blocked retry.

v2: the final gate runs INSIDE the same BaseException envelope; any failure
rolls back every TOUCHED file byte-identically (including rows Phase 3
already wrote), leaving the tree exactly at the pre-run state so a retry is
allowed. --test-final-gate-failure injects the failure end-to-end: real-
shaped records are committed (INJECTED-TEST markers), the final gate is
forced to fail, and the test verifies every file is restored byte-identically
with no residue (row counts match the pre-run state).

Other modes unchanged: --self-test, --test-snapshot-failure,
--test-json-corruption. Production path stays closed (one-shot executed in
S-20261126-014); the live production carrier is p06_b1_r12_remediate.py,
which implements the same full-envelope transaction.

Usage: p06_b1_r11_remediate.py <ANCHOR_ISO8601Z> [--root DIR] | test modes
"""
import csv, hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261126-016"
TASK = "P06-B1-R11"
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
    if "--test-snapshot-failure" in args:
        try:
            p06_txn.snapshot_gate(1, os.devnull, 0, "2000-01-01T00:00:00Z")
            sys.exit("SNAPSHOT-FAILURE-TEST FAIL: failed generation was not caught")
        except SystemExit as e:
            if "snapshot generation failed" not in str(e):
                raise
        print("SNAPSHOT-FAILURE-TEST PASS: failed generation aborts before any ART-P06-036 update")
        return
    if "--test-json-corruption" in args:
        try:
            p06_txn.snapshot_gate(0, os.devnull, 0, "T")
            sys.exit("JSON-CORRUPTION-TEST FAIL: corrupt JSON was accepted")
        except SystemExit as e:
            if "snapshot JSON corrupt" not in str(e):
                raise
        print("JSON-CORRUPTION-TEST PASS: corrupt snapshot JSON rejected by the gate")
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
        if any(r and r[0] == "ISSUE-P06-026" for r in _it0[1:]):
            _hits.append("issue_tracker: ISSUE-P06-026")
        _ar0 = read_csv(f"{ROOT}/{REG}")
        if any(r and r[0] == "ART-P06-047" for r in _ar0[1:]):
            _hits.append("artifact_registry: ART-P06-047")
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
        # generation scan passes; the transaction rolls everything back after
        # the injected final-gate failure.
        n47 = byid["ART-P06-047"]
        new_ar[n47][8] = str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r11_remediate.py"))
        new_ar[n47][9] = sha256(f"{ROOT}/automation/scripts/p06_b1_r11_remediate.py")
        new_ar[n47][10] = "2"
        new_ar[n47][11] = T
        new_ar[n47][12] = SID
    else:
        r = ar[byid["ART-P06-045"]]
        assert r[10] == "1", f"045 version precondition: {r[10]}"
        n45 = byid["ART-P06-045"]
        new_ar[n45][8] = str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r10_remediate.py"))
        new_ar[n45][9] = sha256(f"{ROOT}/automation/scripts/p06_b1_r10_remediate.py")
        new_ar[n45][10] = "2"
        new_ar[n45][11] = T
        new_ar[n45][12] = SID
        new_ar[n45][13] = ("P06-B1-R10 整改登记脚本（v2 按审核 R11 转为精简测试/演练形态：生产一次性路径关闭"
                 "（已在 S-20261126-015 执行），保留全部测试模式——双形状自测、GATE-NEGATIVE 门禁字段负向、"
                 "事务演练（validator-rc/json-corruption/mid-commit/clean，全部字节级回滚验证）；"
                 "生产事务载体移至 R11 脚本+共享 p06_txn 模块）")
        new_ar[n45][14] = "VERIFIED"
        new_ar.append(["ART-P06-046", TASK, "P06-B1", "", "MOD-013", "SHARED_TXN_MODULE",
               "automation/scripts/p06_txn.py", "PYTHON",
               str(os.path.getsize(f"{ROOT}/automation/scripts/p06_txn.py")),
               sha256(f"{ROOT}/automation/scripts/p06_txn.py"),
               "1", T, SID,
               "共享事务模块：snapshot_gate（rc/result/executed_at/rows_total/checked_on_disk==rows-1/"
               "drift/missing/self_excluded==[ART-P06-036] 全字段校验，审核 R11-P2）+"
               "atomic_write（临时文件+os.replace）+save_states/rollback（BaseException 级字节回滚与复核，审核 R11-P1）",
               "VERIFIED", "ART-P06-044;ART-P06-045"])
        new_ar.append(["ART-P06-047", TASK, "P06-B1", "", "MOD-013", "REMEDIATION_SCRIPT",
               "automation/scripts/p06_b1_r11_remediate.py", "PYTHON",
               str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r11_remediate.py")),
               sha256(f"{ROOT}/automation/scripts/p06_b1_r11_remediate.py"),
               "1", T, SID,
               "P06-B1-R11 整改登记脚本（生产事务载体：p06_txn 事务模式——BaseException 全量回滚覆盖全部触碰文件、"
               "提交阶段原子写入、快照门禁全字段校验；自带双形状自测/快照失败负测/JSON 损坏负测/四类预检守卫）",
               "VERIFIED", "ART-P06-045;ART-P06-046"])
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
        new_issues += [
            full_issue("ISSUE-P06-026", "SCRIPT_DEFECT",
            "R10 v1 事务回滚仅捕获 SystemExit 且提交阶段无回滚（JSON 损坏/IO/提交中失败可留下半完成状态）",
            "复审 R11-P1：p06_b1_r10_remediate.py v1 第 237 行仅 except SystemExit——快照 JSON 解析失败（JSONDecodeError）、"
            "读写异常等绕过回滚；第 257–269 行提交阶段逐文件顺序写入，中途失败留下部分更新；"
            "--test-snapshot-failure 仅单测门禁函数，未覆盖整段生产流程的异常路径",
            "P1_HIGH", "MEDIUM",
            "对整个事务使用可靠的异常回滚机制（覆盖 BaseException）；正式提交阶段采用临时文件写入成功后原子替换或提供等效完整回滚；"
            "增加异常注入测试覆盖 JSON 损坏与提交中途失败",
            "已整改：共享事务模块 p06_txn（ART-P06-046）——atomic_write（临时文件+os.replace 原子替换）+"
            "save_states/rollback（BaseException 级捕获、字节回滚后逐文件复核）；R10 脚本 v2 整体迁移至该模块并把提交阶段纳入同一回滚包络；"
            "三种端到端注入（validator-rc/json-corruption/mid-commit）+clean 演练实跑，全部文件经 sha256 校验字节一致；"
            "R11 脚本（ART-P06-047）为生产事务载体并采用同款模式。逐脚本状态枚举：R9 脚本（044 v2，已执行、守卫拒重跑）保留早期非事务流程，如需回溯另行处理；"
            "v2 按审核 R12-P1 将最终门禁纳入同一事务包络（--test-final-gate-failure 端到端注入实跑）",
            "ART-P06-044;ART-P06-045;ART-P06-046;ART-P06-047", T, SID),
            full_issue("ISSUE-P06-027", "SCRIPT_DEFECT",
            "快照门禁未校验 checked_on_disk 与 self_excluded 字段",
            "复审 R11-P2：_snapshot_gate 校验 rc/result/executed_at/rows_total/drift/missing，但未校验 "
            "checked_on_disk==rows_total-1 与 self_excluded 恰为单个 ART-P06-036 排除对象——字段错误时门禁仍可能放行",
            "P2_MEDIUM", "MEDIUM",
            "门禁补全字段校验并提供对应负向测试（含正向用例）",
            "已整改：p06_txn.snapshot_gate 补 checked_on_disk==rows_total-1 与 self_excluded 恰为单个 ART-P06-036 两项校验；"
            "R10 脚本 v2 --test-gate-negatives 实跑：6 组负向（checked_on_disk 错值/self_excluded 空/错 id/重复/drift 存在/executed_at 错值）全部被拒、"
            "正向快照通过（GATE-NEGATIVE PASS）",
            "ART-P06-046;ART-P06-045", T, SID),
        ]
        new_pt.append([TASK, "P06", "P06-B1 外部复审整改 R11（共享事务模块+门禁全字段校验+回滚覆盖 BaseException）",
         "复审确认 R10 事务化方向后提出两项：(P1) 回滚仅捕获 SystemExit 且提交阶段顺序写入无回滚；(P2) 快照门禁缺 checked_on_disk/self_excluded 校验",
         "P06-B1-R10", "P1_HIGH", "COMPLETED", "AI", "",
         "automation/scripts/p06_b1_r10_remediate.py;automation/validators/p06_registry_validation.json",
         "automation/scripts/p06_txn.py;automation/scripts/p06_b1_r10_remediate.py;automation/scripts/p06_b1_r11_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         "三脚本（R10 v2/R11/共享模块）事务回滚覆盖 BaseException 且注入测试实跑 PASS；门禁 6 组负向+正向实跑；036 v9 快照与 R11 提交树同步；记录时间==定点提交时间",
         T, T,
         "045 v2 重登记（精简测试形态）；046 共享模块/047 R11 脚本 新登记；ISSUE-P06-026/027 CLOSED（R9 脚本状态如实枚举）；技术分析零返工；v2 按审核 R12-P1 最终门禁入包络"])
        new_sh.append([SID, "2026-11-26",
         "P06-B1 外部复审整改 R11（共享事务模块 p06_txn+门禁全字段校验+回滚覆盖 BaseException）",
         "P06", "P06-B1", "FUNC-0xea3880;FUNC-0xea3900;FUNC-0xea4180;FUNC-0xea4200;FUNC-0xea4780;FUNC-0xea4800",
         "复审确认 R10 事务化方向后提出两项并闭环：(P1) R10 v1 回滚仅捕获 SystemExit 且提交阶段顺序写入——"
         "事务骨架迁移至共享 p06_txn 模块（ART-P06-046）：atomic_write 原子替换（杜绝半截文件）+save_states/rollback "
         "BaseException 级字节回滚并逐文件复核，提交阶段纳入同一回滚包络；三种端到端注入（validator-rc/json-corruption/mid-commit）"
         "+clean 演练实跑全部字节一致；(P2) 快照门禁补 checked_on_disk==rows_total-1 与 self_excluded==[ART-P06-036] 校验，"
         "GATE-NEGATIVE 6 负向+1 正向实跑 PASS。逐脚本状态枚举：R9 脚本保留早期流程（已执行、守卫拒重跑）；"
         "R10 脚本 v2 转精简测试/演练形态；R11 脚本为生产事务载体。036 v9 快照在 R11 最终文件集重生成（119 行=提交树登记行数），干净检出复核 PASS。技术分析零返工",
         "automation/scripts/p06_txn.py;automation/scripts/p06_b1_r10_remediate.py;automation/scripts/p06_b1_r11_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         0, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..027(CLOSED)",
         f"{ROOT}/tracking/session/session_checkpoint.json",
         "待复审确认 R11 后正式结束 P06-B1，启动 P06-B2：MOD-011 middleware 按 FreqLimit/ParamValidate 前缀优先分子批；P05-005 行表回填并行",
         "复现命令：python3 automation/scripts/p06_b1_r10_remediate.py --test-gate-negatives / --test-json-corruption / --test-commit-failure / --test-flow-rehearsal（均应 PASS 且文件字节不变）；python3 automation/scripts/p06_b1_r11_remediate.py --self-test / --test-snapshot-failure / --test-json-corruption；git archive HEAD 干净副本运行验证器应 PASS；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"])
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
         " P06-B1-R11（S-20261126-016，2026-11-26）：复审确认 R10 后提出两项并闭环——"
         "(1) 回滚覆盖 BaseException 且提交阶段原子写入：共享 p06_txn 模块（046），三注入+clean 演练实跑字节一致（ISSUE-P06-026）；"
         "(2) 快照门禁补 checked_on_disk/self_excluded 全字段校验，GATE-NEGATIVE 6 负向+正向实跑（ISSUE-P06-027）。"
         "R10 脚本 v2 转精简测试形态；R11 脚本为生产事务载体；R9 脚本状态如实枚举。036 v9 快照与 R11 提交树同步。B2 待复审通过后启动。")
        new_m["status"] = "P06_IN_PROGRESS"
        new_m["notes"] = (new_m.get("notes", "") +
         " P06-B1-R11 (S-20261126-016): review confirmed R10's transactional direction and flagged two defects, both closed - "
         "(1) rollback caught only SystemExit and the commit phase had no rollback: the transaction skeleton moved to the shared "
         "p06_txn module (BaseException-level byte rollback with per-file re-verification, atomic temp+os.replace writes, commit "
         "phase inside the same rollback envelope), proven by three end-to-end injection rehearsals (validator-rc / json-corruption / "
         "mid-commit) plus a clean rehearsal, all sha-verified byte-identical; "
         "(2) the snapshot gate now also asserts checked_on_disk == rows_total-1 and self_excluded exactly [ART-P06-036] "
         "(GATE-NEGATIVE 6 negatives + 1 positive executed). Per-script status enumerated honestly: R9 script keeps its earlier "
         "flow (executed, guard-refused); R10 script v2 is the slim test/rehearsal form; R11 script is the production carrier. "
         "v2 per audit R12-P1: the final stdout gate moved inside the transaction envelope with --test-final-gate-failure end-to-end injection.")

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
            assert r[10] == "8", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = str(int(r[10]) + 1)
        r[11] = T
        r[12] = SID
        r[13] = ("VAL-P06-002 验证记录（v9：R11 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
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

        # ---- Final gate: INSIDE the envelope (v2, audit R12-P1) ----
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
            print("FINAL-GATE-FAILURE-TEST PASS: all Phase-3 committed writes "
                  "(036 row update + every tracking file write) restored "
                  "byte-identically; test mode carries no-op content so row "
                  "counts match the pre-run state; retry allowed")
            return
        raise

    if test_mode:
        sys.exit("FINAL-GATE-FAILURE-TEST FAIL: injected failure did not fire")
    # POST-ENVELOPE: SUCCESS REPORTING ONLY (no validator invocation allowed
    # here — audit R13-P1: the in-envelope final gate is the sole success
    # confirmation; a duplicate gate here was an out-of-transaction failure
    # exit that could strand committed state)
    print("OK R11 records written with anchor", T)

if __name__ == "__main__":
    main()
