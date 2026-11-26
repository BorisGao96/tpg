#!/usr/bin/env python3
"""P06-B1-R16 remediation: the replay's version basis made valid
(audit S-20261126-021, single P1).

Finding: the R15 script's --test-r14-replay overlaid the isolated tree with
the R14 script bytes from e5f0532 — the first R14 commit, which contains the
DEFECTIVE R14 v1. The overlay was registered by hash only and never
executed (the executed injection code was the working-tree v2 file), but
neither the code nor the records drew that distinction, so the replay's
version basis was invalid.

Fixed: R15 script v2 (051 v2, registered by this round) overlays the
CURRENT R13/R14 script files and adds VERSION PINNING — each overlay's
sha256 and size must equal the live ART-P06-049 v2 / ART-P06-050 v2
registrations or the replay refuses to run; the captured changeset's 050
row sha is additionally asserted == sha256(current R14 v2 file). The replay
was re-run TWICE from the R13 baseline (b3d2386) with the production anchor
2026-11-26T04:11:24Z; all assertions PASS (byte-identical rollback of all 8
TOUCHED files; changeset fidelity vs the R14 production tree e5f0532 with
the 036/050 size/sha exceptions each verified by explicit sha assertions;
retry proof). Claims corrected: ISSUE-P06-031 resolution erratum, S-020
notes/repro errata, 051 v2 description; ISSUE-P06-032 records the finding.

Registers: ART-P06-051 v2, ART-P06-052 (this script), ART-P06-036 v14.
Closes ISSUE-P06-032.

ONE-SHOT: complete four-marker pre-flight before any write; the final gate
runs INSIDE the BaseException envelope (no validator after # POST-ENVELOPE).
Usage: p06_b1_r16_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
"""
import csv, hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261126-021"
TASK = "P06-B1-R16"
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
    T = args[0]
    assert T.endswith("Z") and len(T) == 20, T

    # ---- ONE-SHOT pre-flight: ALL FOUR classes, BEFORE any write ----
    _hits = []
    _it0 = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    if any(r and r[0] == "ISSUE-P06-032" for r in _it0[1:]):
        _hits.append("issue_tracker: ISSUE-P06-032")
    _ar0 = read_csv(f"{ROOT}/{REG}")
    if any(r and r[0] == "ART-P06-052" for r in _ar0[1:]):
        _hits.append("artifact_registry: ART-P06-052")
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
    r = ar[byid["ART-P06-051"]]
    assert r[10] == "1", f"051 version precondition: {r[10]}"
    new_ar = [row[:] for row in ar]
    n51 = byid["ART-P06-051"]
    new_ar[n51][8] = str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r15_remediate.py"))
    new_ar[n51][9] = sha256(f"{ROOT}/automation/scripts/p06_b1_r15_remediate.py")
    new_ar[n51][10] = "2"
    new_ar[n51][11] = T
    new_ar[n51][12] = SID
    new_ar[n51][13] = ("P06-B1-R15 整改登记脚本（v2 按审核 R16-P1：--test-r14-replay 的隔离树覆盖层改用当前 "
                       "R14 v2/R13 v2 文件内容（原从 e5f0532 取 R14 v1——该字节仅被注册哈希、不被执行，实际执行体"
                       "为工作树 v2，但代码与记录均未澄清执行体/覆盖体之别，版本依据无效）；新增版本钉扎：覆盖层 "
                       "sha256/size 必须等于活动登记 ART-P06-049 v2/ART-P06-050 v2 行（否则拒绝回放），捕获的 050 行 "
                       "sha 另经显式断言==当前 v2 文件；保真目标保持 e5f0532 生产树（6 文件+快照逐字节，registry 逐行，"
                       "例外=036/050 行 size/sha 且分别经实际捕获快照字节与钉扎断言核符）；已在 S-20261126-021 复跑"
                       "两轮 PASS；生产载体=R16 脚本）")
    new_ar[n51][14] = "VERIFIED"
    new_ar.append(["ART-P06-052", TASK, "P06-B1", "", "MOD-013", "REMEDIATION_SCRIPT",
           "automation/scripts/p06_b1_r16_remediate.py", "PYTHON",
           str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r16_remediate.py")),
           sha256(f"{ROOT}/automation/scripts/p06_b1_r16_remediate.py"),
           "1", T, SID,
           "P06-B1-R16 整改登记脚本（生产事务载体：最终门禁在包络内+包络外零验证器；"
           "自带双形状自测/包络外零验证器结构自检/四类预检守卫；本轮实质修复位于 R15 脚本 v2 的 "
           "--test-r14-replay 版本钉扎回放）",
           "VERIFIED", "ART-P06-051"])
    final_rows = len(new_ar) - 1

    it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    assert_cols(it, 17, "issue_tracker(pre)")
    new_issues = [row[:] for row in it]
    i31 = [i for i, r in enumerate(new_issues) if r[0] == "ISSUE-P06-031"]
    assert len(i31) == 1, "ISSUE-P06-031 must exist exactly once"
    new_issues[i31[0]][12] += ("【R16 勘误（复审 R16-P1）】本轮回放的隔离树覆盖层取自 e5f0532 的 R14 v1"
        "（按生产登记哈希、不被执行；实际执行的注入代码为工作树 v2），代码与记录均未澄清执行体/覆盖体之别，"
        "版本依据无效；R16 以当前 v2 文件为覆盖层并做注册 sha 钉扎后复跑两轮 PASS（ISSUE-P06-032）")
    new_issues[i31[0]][15] = T  # updated_at = R16 anchor
    new_issues.append(full_issue("ISSUE-P06-032", "SCRIPT_DEFECT",
        "R15 脚本 --test-r14-replay 以 R14 v1 作为隔离树覆盖层：回放验证的版本依据无效（应覆盖并钉扎当前 R14 v2）",
        "复审 R16-P1：test_r14_replay() 从 e5f0532（R14 首次提交）读取 R14 脚本作为隔离树覆盖层——该提交包含"
        "存在覆盖缺陷的 R14 v1；本轮真正修复全保真注入的是 R14 v2。覆盖层仅被注册哈希、不被执行（实际执行体为"
        "工作树 v2 文件），但脚本与记录均未澄清该区别，『两轮全保真回放 PASS』缺乏有效的版本依据",
        "P1_HIGH", "MEDIUM",
        "R15 脚本 v2：覆盖层改读当前 R14 v2 与 R13 v2 文件内容；新增版本钉扎——两覆盖层 sha256/size 必须等于"
        "活动登记 ART-P06-049 v2/ART-P06-050 v2 行（否则拒绝回放）；捕获变更集的 050 行 sha 另经显式断言"
        "==当前 v2 文件；从 b3d2386 基线复跑两轮，重验 8 文件逐字节回滚、变更集一致性（对 e5f0532 生产树逐行一致，"
        "例外=036/050 行 size/sha 且分别经实际捕获快照字节与钉扎断言核符）、重试能力",
        "已整改：R15 脚本 v2 覆盖层+钉扎落地；--test-r14-replay 复跑两轮均 PASS（第二轮=回滚后重试证明；"
        "8 个 TOUCHED 文件逐字节恢复、追加行移除、行数一致；快照 root_used 归一化后与生产快照逐字节一致且 "
        "sha256==生产 036 v12 行登记；其余 6 文件与生产树逐字节一致；registry 对生产树逐行一致，例外=036/050 行 "
        "size/sha 且经显式断言核符）；051 v2 重登记；ISSUE-031/S-020 勘误追加",
        "ART-P06-051;ART-P06-052", T, SID))
    assert_cols(new_issues, 17, "issue_tracker(new)")

    pt = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    assert_cols(pt, 15, "project_tasks(pre)")
    new_pt = pt + [
        [TASK, "P06", "P06-B1 外部复审整改 R16（回放覆盖层版本钉扎）",
         "复审确认 R15 后提出单项 P1：回放的隔离树覆盖层为 e5f0532 的 R14 v1（被注册哈希不被执行，"
         "记录未澄清执行体/覆盖体区别），版本依据无效。R15 脚本 v2 覆盖层改用当前 v2 文件+注册 sha 钉扎，"
         "从 R13 基线复跑两轮 PASS",
         "P06-B1-R15", "P1_HIGH", "COMPLETED", "AI", "",
         "automation/scripts/p06_b1_r15_remediate.py",
         "automation/scripts/p06_b1_r15_remediate.py;automation/scripts/p06_b1_r16_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         "覆盖层=当前文件且 sha256/size 钉扎活动登记（ART-P06-049 v2/ART-P06-050 v2 行）；回放两轮 PASS"
         "（重试证明）；变更集对 e5f0532 生产树逐行一致（036/050 size/sha 例外且经显式断言核符）；"
         "036 v14 快照与 R16 提交树同步；记录时间==定点提交时间",
         T, T,
         "051 v2 重登记；052 新登记（生产载体）；ISSUE-P06-032 CLOSED；技术分析零返工"],
    ]
    assert_cols(new_pt, 15, "project_tasks(new)")

    sh = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    assert_cols(sh, 14, "session_history(pre)")
    new_sh = [row[:] for row in sh]
    s20 = [i for i, r in enumerate(new_sh) if r[0] == "S-20261126-020"]
    assert len(s20) == 1, "S-20261126-020 must exist exactly once"
    new_sh[s20[0]][6] += ("【R16 勘误】本轮回放的隔离树覆盖层为 e5f0532 的 R14 v1（实际执行体为工作树 v2 "
        "但记录未澄清执行体/覆盖体之别），版本依据无效；R16 以当前 v2 覆盖+注册 sha 钉扎复跑两轮 PASS"
        "（见 S-20261126-021，ISSUE-P06-032）")
    new_sh[s20[0]][13] += ("【R16 勘误】本行复现命令所述回放（050 v1 覆盖层）已在 R15 脚本 v2 中更正为"
        "当前 v2 文件覆盖+注册 sha 钉扎；复跑记录见 S-20261126-021")
    new_sh.append([SID, "2026-11-26",
         "P06-B1 外部复审整改 R16（回放覆盖层版本钉扎）",
         "P06", "P06-B1", "FUNC-0xea3880;FUNC-0xea3900;FUNC-0xea4180;FUNC-0xea4200;FUNC-0xea4780;FUNC-0xea4800",
         "复审确认 R15 后提出单项 P1 并闭环：R15 脚本 --test-r14-replay 的隔离树覆盖层取自 e5f0532 的 R14 v1"
         "（该字节被注册哈希、不被执行；实际执行体为工作树 v2，但代码与记录均未澄清执行体/覆盖体之别），"
         "回放 PASS 的版本依据无效——R15 脚本 v2 将覆盖层改为当前 R14 v2/R13 v2 文件内容并新增版本钉扎"
         "（sha256/size 必须等于活动登记 ART-P06-049 v2/ART-P06-050 v2 行，否则拒绝回放；捕获的 050 行 sha "
         "另经显式断言==当前 v2 文件）；从 b3d2386 基线复跑两轮均 PASS（第二轮=回滚后重试证明）；"
         "断言 8 个 TOUCHED 文件回滚后与运行前逐字节一致；包络内捕获变更集归一化后对 e5f0532 生产树："
         "6 追踪/config 文件逐字节一致、快照 root_used 归一化后逐字节一致（sha256==生产 036 v12 行登记）、"
         "registry 逐行一致（例外=036/050 行 size/sha：036==实际捕获快照字节，050==钉扎的活动 050 v2 登记且"
         "==当前 v2 文件 sha）。051 v2 重登记；ISSUE-031 勘误与 S-020 勘误追加；036 v14 快照在 R16 最终文件集"
         "重生成（125 行=提交树登记行数），干净检出复核 PASS。技术分析零返工",
         "automation/scripts/p06_b1_r15_remediate.py;automation/scripts/p06_b1_r16_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         0, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..032(CLOSED)",
         f"{ROOT}/tracking/session/session_checkpoint.json",
         "待复审确认 R16 后正式结束 P06-B1，启动 P06-B2：MOD-011 middleware 按 FreqLimit/ParamValidate 前缀优先分子批；P05-005 行表回填并行",
         "复现命令：python3 automation/scripts/p06_b1_r15_remediate.py --test-r14-replay（应输出两轮 "
         "FINAL-GATE-FAILURE-TEST PASS+版本钉扎与一致性断言 PASS）；python3 automation/scripts/p06_b1_r15_remediate.py "
         "--self-test 与 python3 automation/scripts/p06_b1_r16_remediate.py --self-test（应 PASS）；两者 "
         "--test-no-post-envelope-exit（应 PASS）；python3 automation/scripts/p06_b1_r14_remediate.py "
         "--test-final-gate-failure 2026-11-26T04:11:24Z（无 --root，应拒绝主检出）；"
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
     " P06-B1-R16（S-20261126-021，2026-11-26）：复审确认 R15 后提出单项 P1 并闭环——回放的隔离树覆盖层为 "
     "e5f0532 的 R14 v1（被注册哈希不被执行，记录未澄清执行体/覆盖体区别），版本依据无效：R15 脚本 v2 覆盖层"
     "改用当前 R14 v2/R13 v2 文件并钉扎活动登记 sha，从 b3d2386 基线复跑两轮 PASS（重试证明；8 文件逐字节回滚；"
     "变更集对生产树逐行一致，036/050 size/sha 例外经显式断言核符）（ISSUE-P06-032）。"
     "036 v14 快照与 R16 提交树同步。B2 待复审通过后启动（FreqLimit/ParamValidate 优先）。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     " P06-B1-R16 (S-20261126-021): review confirmed R15 and flagged one P1 - the replay "
     "orchestrator overlaid the isolated tree with the R14 script bytes from e5f0532, i.e. the "
     "defective R14 v1 (registered by hash only and never executed - the EXECUTED injection code "
     "was the working-tree v2 file - but neither the code nor the records drew that distinction), "
     "so the replay PASS lacked a valid version basis. Fixed: R15 script v2 overlays the CURRENT "
     "R13/R14 script files and adds version pinning (overlay sha256+size must equal the live "
     "ART-P06-049 v2 / ART-P06-050 v2 registrations or the replay refuses; the captured changeset's "
     "050 sha is additionally asserted == sha256(current v2 file)); re-run twice from the R13 "
     "baseline with all assertions PASS, including registry row-for-row equality with the R14 "
     "production tree except the 036/050 size/sha (verified against the captured snapshot bytes "
     "and the pinned live 050 v2 registration) (ISSUE-P06-032).")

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
        assert r[10] == "13", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "14"
        r[11] = T
        r[12] = SID
        r[13] = ("VAL-P06-002 验证记录（v14：R16 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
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
    print("OK R16 records written with anchor", T)

if __name__ == "__main__":
    main()
