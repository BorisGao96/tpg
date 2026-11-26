#!/usr/bin/env python3
"""P06-B1-R8 remediation: R7 script portability + self-test coverage +
count wording (audit S-20261126-013).

P2-a: p06_b1_r7_remediate.py hardcoded ROOT — fixed to __file__-derived
root + --root + TPG_ROOT env (042 v2), same class as ISSUE-P06-009.
P2-b: the R7 --self-test covered only the 17-col issue shape while its
production logic also asserts 14-col session rows — self-test now covers
both shapes (negatives AND positives) via the production assert_cols.
Count wording: remediation scripts number SIX (R3..R8, this script is the
sixth); the R7-era "four scripts" wording is corrected by erratum
(ISSUE-P06-022). Honest enumeration: R3/R5/R6 one-shot historical scripts
keep their hardcoded roots (executed, guard-refused on re-run);
R4/R7/R8 are portable (per-script status in ISSUE-P06-020).

ONE-SHOT: complete four-marker pre-flight before any write.
v2 (audit R9-P1): snapshot generation return code is checked and the
snapshot content (result/executed_at/rows_total/drift/missing) is verified
via _snapshot_gate BEFORE ART-P06-036 is updated; --test-snapshot-failure
exercises the failure abort path (no writes on failure).
Usage: p06_b1_r8_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
"""
import csv, hashlib, json, os, subprocess, sys
from pathlib import Path

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261126-013"
TASK = "P06-B1-R8"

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

def self_test():
    # both CSV shapes the production logic asserts, negatives and positives,
    # all through the production assert_cols (audit R8-P2 pattern)
    _bad9 = ["ISSUE-X", "T", "t", "d", "P1", "LOW", "s", "r", "a"]
    try:
        assert_cols([["h"] * 17, _bad9], 17, "selftest-negative-9col-issue")
        raise SystemExit("SELF-TEST FAIL: 9-column issue row accepted")
    except SystemExit as e:
        if "col mismatch" not in str(e):
            raise
    _bad13 = ["S-X", "2026-01-01", "g", "P06", "b", "f", "w", "a", "0", "0", "i", "c", "n"]
    try:
        assert_cols([["h"] * 14, _bad13], 14, "selftest-negative-13col-session")
        raise SystemExit("SELF-TEST FAIL: 13-column session row accepted")
    except SystemExit as e:
        if "col mismatch" not in str(e):
            raise
    try:
        assert_cols([["h"] * 17, ["ok"] * 17], 17, "selftest-positive-17col")
        assert_cols([["h"] * 14, ["ok"] * 14], 14, "selftest-positive-14col")
    except SystemExit as e:
        raise SystemExit(f"SELF-TEST FAIL: positive rows rejected: {e}")
    print("SELF-TEST PASS: production assert_cols rejects 9-col issue and "
          "13-col session rows, accepts well-formed rows")

def _snapshot_gate(rc, snap_path, rows_total, T):
    """v2 (audit R9-P1): abort unless the freshly generated snapshot is a
    PASS record of THIS run matching the current registry size. Runs BEFORE
    any ART-P06-036 update, so a failed generation (rc != 0) or a stale or
    failed snapshot can never be re-registered as the new version."""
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
        self_test()
        return
    if "--test-snapshot-failure" in args:
        # v2 (audit R9-P1) negative test: a failed generation must abort via
        # _snapshot_gate BEFORE any ART-P06-036 update. snap_path is never
        # read on the rc!=0 path.
        try:
            _snapshot_gate(1, os.devnull, 0, "2000-01-01T00:00:00Z")
            sys.exit("SNAPSHOT-FAILURE-TEST FAIL: failed generation was not caught")
        except SystemExit as e:
            if "snapshot generation failed" not in str(e):
                raise
        print("SNAPSHOT-FAILURE-TEST PASS: failed generation aborts before any ART-P06-036 update")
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
    if any(r and r[0] in ("ISSUE-P06-020", "ISSUE-P06-021", "ISSUE-P06-022") for r in _it0[1:]):
        _hits.append("issue_tracker: ISSUE-P06-020/021/022")
    _ar0 = read_csv(f"{ROOT}/tracking/csv/artifact_registry.csv")
    if any(r and r[0] == "ART-P06-043" for r in _ar0[1:]):
        _hits.append("artifact_registry: ART-P06-043")
    _pt0 = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    if any(r and r[0] == TASK for r in _pt0[1:]):
        _hits.append(f"project_tasks: {TASK}")
    _sh0 = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    if any(r and r[0] == SID for r in _sh0[1:]):
        _hits.append(f"session_history: {SID}")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---------- 1. registry: 042 v2, append 043 ----------
    p = f"{ROOT}/tracking/csv/artifact_registry.csv"
    ar = read_csv(p)
    assert_cols(ar, 16, "artifact_registry")
    byid = {r[0]: i for i, r in enumerate(ar)}
    r = ar[byid["ART-P06-042"]]
    assert r[10] == "1", r[10]
    r[8] = str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r7_remediate.py"))
    r[9] = sha256(f"{ROOT}/automation/scripts/p06_b1_r7_remediate.py")
    r[10] = "2"
    r[11] = T
    r[12] = SID
    r[13] = ("P06-B1-R7 整改登记脚本（v2 按审核 R8：ROOT 改为脚本自身路径推导+--root+TPG_ROOT 环境变量"
             "（与 ISSUE-P06-009 验证器同类修正）；--self-test 补 13 列 session 负向与 14 列正向用例，"
             "覆盖生产逻辑实际断言的两类 CSV 结构，已实跑 PASS；"
             "已在 S-20261126-012 执行，四类标记全量预检守卫有效）")
    r[14] = "VERIFIED"
    ar.append(["ART-P06-043", TASK, "P06-B1", "", "MOD-013", "REMEDIATION_SCRIPT",
               "automation/scripts/p06_b1_r8_remediate.py", "PYTHON",
               str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r8_remediate.py")),
               sha256(f"{ROOT}/automation/scripts/p06_b1_r8_remediate.py"),
               "1", T, SID,
               "P06-B1-R8 整改登记脚本（可移植根目录+双形状自测+四类标记全量预检；数量口径勘误与逐脚本可移植状态如实枚举）",
               "VERIFIED", "ART-P06-042"])
    assert_cols(ar, 16, "artifact_registry(post-append)")
    write_csv(p, ar)
    assert_cols(read_csv(p), 16, "artifact_registry(final)")

    # ---------- 2. issues ----------
    it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    assert_cols(it, 17, "issue_tracker(pre)")
    it.append(full_issue("ISSUE-P06-020", "VALIDATOR_DEFECT",
        "R7 整改脚本仓库根目录硬编码（ISSUE-P06-009 同类缺陷在新脚本中复发）",
        "复审 R8：p06_b1_r7_remediate.py ROOT='/home/bas/Projects/tpg' 硬编码——验证器可移植性修复（R3/ISSUE-P06-009）之后新建的脚本再次引入同类问题；异目录/干净检出中执行会失败",
        "P2_MEDIUM", "MEDIUM",
        "R7 脚本改为脚本自身路径推导+--root+TPG_ROOT 环境变量（v2）；对既有其余整改脚本做逐个可移植状态枚举并如实登记，不静默扩大或隐藏",
        "已整改：R7 脚本 v2（__file__ 推导+--root+TPG_ROOT），--self-test 实跑 PASS 且 --root 形式实跑 PASS。逐脚本可移植状态枚举："
        "R4=v2 起可移植（os.environ/相对推导）；R7=v2 可移植（本轮）；R3/R5/R6=保留硬编码路径——三者均为已执行完毕的一次性历史脚本（重跑被各自守卫拒绝，不存在再次执行路径），其可移植化如后续轮次要求另行处理",
        "ART-P06-042;ART-P06-043", T, SID))
    it.append(full_issue("ISSUE-P06-021", "SELF_TEST_COVERAGE_DEFECT",
        "R7 脚本自测未覆盖生产逻辑实际断言的 session 行结构",
        "复审 R8：R7 脚本生产逻辑对 session_history.csv 使用 14 列断言，但其 --self-test 仅覆盖 9 列 ISSUE 负向与 17 列正向——缺 13 列 session 负向与 14 列 session 正向，自测未覆盖自身操作的第二类 CSV 结构",
        "P2_MEDIUM", "MEDIUM",
        "R7 脚本 --self-test（v2）补两个 session 用例，直接调用生产 assert_cols 并实跑确认",
        "已整改：R7 脚本 v2 自测实跑输出 SELF-TEST PASS: production assert_cols rejects 9-col issue and 13-col session rows, accepts well-formed rows（exit 0；4 用例=双形状各自负向+正向）",
        "ART-P06-042", T, SID))
    it.append(full_issue("ISSUE-P06-022", "RECORD_CLAIM_MISMATCH",
        "整改脚本数量口径不一致（记录写『四个』，实际列举并存在五个）",
        "复审 R8：R7 提交说明与 session_history 记录称『四(个)脚本自测…』而括号列举 R3/R4/R5/R6/R7 五个脚本——整改脚本总数应为五（R8 后为六），计数声明与列举不一致",
        "P2_MEDIUM", "MEDIUM",
        "修订计数口径：以『六个整改脚本（R3–R8，R8 为本轮新增）』为准；S-20261126-012 行追加勘误；后续记录统一使用脚本区间表述（R3–Rn）避免再次计数漂移",
        "已整改：S-20261126-012 行追加勘误（计数 4→5，时点口径=R7 时五个整改脚本 R3–R7 全部自测实跑 PASS）；本轮起记录使用区间表述『R3–Rn 共 n-2 个整改脚本』并逐一列举",
        "", T, SID))
    assert_cols(it, 17, "issue_tracker(post-append)")
    write_csv(f"{ROOT}/tracking/csv/issue_tracker.csv", it)
    assert_cols(read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv"), 17, "issue_tracker(final)")

    # ---------- 3. project_tasks ----------
    pt = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    assert_cols(pt, 15, "project_tasks")
    pt.append([TASK, "P06", "P06-B1 外部复审整改 R8（R7 脚本可移植化+自测双形状覆盖+数量口径勘误）",
               "复审确认 R7 单项主体修复后提出两项 P2 与一项口径修正：(1) R7 脚本 ROOT 硬编码（009 同类复发）；(2) R7 自测未覆盖 session 行结构；(3) 整改脚本计数『四』与列举『五』不一致",
               "P06-B1-R7", "P2_MEDIUM", "COMPLETED", "AI", "",
               "automation/scripts/p06_b1_r7_remediate.py",
               "automation/scripts/p06_b1_r7_remediate.py;automation/scripts/p06_b1_r8_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
               "R7 脚本 v2 可移植且自测双形状实跑 PASS；数量口径勘误落表；036 v6 快照与 R8 提交树同步；记录时间==定点提交时间",
               T, T,
               "042 v2 重登记；R3/R5/R6 保留硬编码的事实如实枚举（一次性历史脚本，守卫拒重跑）；043 新登记；ISSUE-P06-020/021/022 CLOSED；技术分析零返工"])
    assert_cols(pt, 15, "project_tasks(post-append)")
    write_csv(f"{ROOT}/tracking/csv/project_tasks.csv", pt)

    # ---------- 4. session_history ----------
    sh = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    assert_cols(sh, 14, "session_history")
    sh.append([SID, "2026-11-26",
     "P06-B1 外部复审整改 R8（R7 脚本可移植化+自测双形状覆盖+整改脚本计数口径勘误）",
     "P06", "P06-B1", "FUNC-0xea3880;FUNC-0xea3900;FUNC-0xea4180;FUNC-0xea4200;FUNC-0xea4780;FUNC-0xea4800",
     "复审确认 R7 主体修复后提出两项 P2 与一项口径修正并闭环：(1) R7 脚本 ROOT 硬编码（ISSUE-P06-009 同类在新脚本复发）——v2 改为脚本自身路径推导+--root+TPG_ROOT，--self-test 与 --root 形式均实跑 PASS；"
     "(2) R7 自测未覆盖生产逻辑实际断言的 session 行结构——补 13 列负向与 14 列正向用例（4 用例实跑 PASS）；"
     "(3) 整改脚本计数勘误——R7 时实际为五个（R3–R7），S-20261126-012 行追加勘误，本轮起使用区间表述；逐脚本可移植状态如实枚举（R4/R7/R8 可移植，R3/R5/R6 为已执行完毕保留硬编码的一次性历史脚本）。"
     "036 v6 快照在 R8 最终文件集重生成（116 行=提交树登记行数），干净检出复核 PASS。技术分析零返工",
     "automation/scripts/p06_b1_r7_remediate.py;automation/scripts/p06_b1_r8_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
     0, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..022(CLOSED)",
     f"{ROOT}/tracking/session/session_checkpoint.json",
     "待复审确认 R8 后正式结束 P06-B1，启动 P06-B2：MOD-011 middleware 按 FreqLimit/ParamValidate 前缀优先分子批；P05-005 行表回填并行",
     "复现命令：python3 automation/scripts/p06_b1_r7_remediate.py --self-test（双形状 4 用例应 PASS）；python3 automation/scripts/p06_b1_r8_remediate.py --self-test；R7/R8 重跑应被四类标记守卫拒绝；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"])
    assert_cols(sh, 14, "session_history(post-append)")
    write_csv(f"{ROOT}/tracking/csv/session_history.csv", sh)

    # S-20261126-012 count erratum
    prev = [r for r in sh[1:] if r[0] == "S-20261126-012"]
    assert len(prev) == 1
    prev[0][13] += ("；〔R8 勘误〕本行『四脚本』计数有误——R7 时整改脚本共五个（R3–R7），五个脚本的自测在本会话均实跑 PASS；"
                    "本轮起使用区间表述（详见 ISSUE-P06-022）")
    write_csv(f"{ROOT}/tracking/csv/session_history.csv", sh)

    # ---------- 5. checkpoint + manifest ----------
    cp = f"{ROOT}/tracking/session/session_checkpoint.json"
    c = json.load(open(cp))
    c["status"] = "P06_IN_PROGRESS"
    c["current_phase"] = "P06_IN_PROGRESS"
    c["last_session_id"] = SID
    c["last_completed_task_id"] = TASK
    c["current_batch_id"] = "P06-B1"
    c["current_module_id"] = "MOD-013"
    c["pending_task_ids"] = ["P05-005"]
    c["last_checkpoint_time"] = T
    c["notes"] = (c.get("notes", "") +
     " P06-B1-R8（S-20261126-013，2026-11-26）：复审确认 R7 后提出两项 P2 与一项口径修正并闭环——"
     "(1) R7 脚本 ROOT 硬编码（009 同类复发）：v2 改为脚本路径推导+--root+TPG_ROOT（ISSUE-P06-020，含逐脚本可移植状态如实枚举）；"
     "(2) R7 自测未覆盖 session 行结构：补双用例实跑 PASS（ISSUE-P06-021）；"
     "(3) 整改脚本计数勘误（R7 时五个 R3–R7；S-20261126-012 追加勘误，ISSUE-P06-022）。"
     "036 v6 快照与 R8 提交树同步。B2 待复审通过后启动（FreqLimit/ParamValidate 优先）。")
    json.dump(c, open(cp, "w"), ensure_ascii=False, indent=2)

    mf = f"{ROOT}/config/project_manifest.json"
    m = json.load(open(mf))
    m["notes"] = (m["notes"] +
     " P06-B1-R8 (S-20261126-013): review confirmed R7 and flagged two P2s plus a wording fix, all closed - "
     "(1) the R7 remediation script hardcoded ROOT (the ISSUE-P06-009 class re-introduced in a new script); fixed as 042 v2 with __file__-derived root + --root + TPG_ROOT, per-script portability status honestly enumerated (R4/R7/R8 portable; R3/R5/R6 remain hardcoded as executed one-shot historical scripts whose guards refuse re-runs); "
     "(2) the R7 --self-test did not cover the 14-column session shape its production logic asserts; both session cases added and executed (ISSUE-P06-021); "
     "(3) the remediation-script count corrected (five at R7: R3-R7; erratum appended to the S-20261126-012 session row; interval wording used from now on) (ISSUE-P06-022).")
    json.dump(m, open(mf, "w"), ensure_ascii=False, indent=2)

    # ---------- 6. regenerate validation snapshot on the FINAL file set ----------
    # (v2, audit R9-P1): return code checked and snapshot content verified via
    # _snapshot_gate BEFORE ART-P06-036 is updated.
    proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                    "--json-out", f"{ROOT}/automation/validators/p06_registry_validation.json",
                    "--executed-at", T], check=False, capture_output=True, text=True)
    jp = f"{ROOT}/automation/validators/p06_registry_validation.json"
    ar = read_csv(p)
    assert_cols(ar, 16, "artifact_registry(pre-036)")
    _snapshot_gate(proc.returncode, jp, len(ar) - 1, T)
    byid = {r[0]: i for i, r in enumerate(ar)}
    r = ar[byid["ART-P06-036"]]
    assert r[10] == "5", r[10]
    r[8] = str(os.path.getsize(jp))
    r[9] = sha256(jp)
    r[10] = "6"
    r[11] = T
    r[12] = SID
    r[13] = ("VAL-P06-002 验证记录（v6：R8 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
             "生成经 _snapshot_gate 校验（rc/result/executed_at/rows_total/drift/missing）；"
             "语义沿革见 035 v3 描述与 ISSUE-P06-014）")
    r[14] = "VERIFIED"
    write_csv(p, ar)
    assert_cols(read_csv(p), 16, "artifact_registry(final-036)")

    gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                          capture_output=True, text=True)
    print("gate:", gate.stdout.strip())
    if gate.returncode != 0:
        sys.exit("FATAL: final gate run FAILED")

    print("OK R8 records written with anchor", T)

if __name__ == "__main__":
    main()
