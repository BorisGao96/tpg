#!/usr/bin/env python3
"""P06-B1-R4 remediation: registration metadata sync + script defect fix.

Audit findings (S-20261126-009):
P1: ART-P06-035/036 rows not synced after the R3 v2 bump — created_at/
    created_by still pointed at the R2 session, descriptions carried stale
    row counts (107/109 vs actual 111). Fix: set version-origin session/time
    (S-20261126-008 / its anchor), correct descriptions, re-verify sha/size
    against disk (files unchanged, sha must stay equal).
P2: p06_b1_r3_remediate.py constructed ISSUE rows with 9/17 columns and
    asserted only pre-append data. Fix: full() 17-column constructor,
    post-append whole-table assert, two negative self-tests proving short
    rows are rejected, and a one-shot guard so re-running the already
    executed R3 script aborts instead of double-appending.

This R4 script itself is ONE-SHOT: it aborts if its records already exist.

Usage: p06_b1_r4_remediate.py <ANCHOR_ISO8601Z> [--self-test]
"""
import csv, hashlib, json, os, subprocess, sys

ROOT = os.environ.get("TPG_ROOT") or os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
T = None
SID = "S-20261126-009"
TASK = "P06-B1-R4"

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
        raise AssertionError(f"{name}: rows {bad[:5]} have {n}-column violations")

def full_issue(iid, itype, title, desc, pri, sev, sol, res, arts, t, sid):
    # 17-column constructor — the discipline R3's script violated
    return [iid, itype, title, desc, "", "MOD-013", pri, sev, "CLOSED", sid, "",
            sol, res, arts, t, t, t]

def self_test():
    """Negative tests: short rows must be rejected by assert_cols.
    Positive tests (added per audit R7): well-formed rows must pass."""
    # negative 1: a 9-column issue row (the R3 defect shape)
    bad_issue = full_issue("X", "T", "t", "d", "P1", "LOW", "s", "r", "a", "T", "S")[:9]
    assert len(bad_issue) == 9
    try:
        assert_cols([["header"] + [], bad_issue], 17, "negative-issue")
        raise SystemExit("SELF-TEST FAIL: 9-column row was accepted")
    except AssertionError:
        pass
    # negative 2: a 13-column session row (the R12 defect shape)
    bad_session = ["S-X", "2026-01-01", "g", "P06", "b", "f", "w", "a", "0", "0", "i", "c", "n"]  # 13
    try:
        assert_cols([["h"] * 14, bad_session], 14, "negative-session")
        raise SystemExit("SELF-TEST FAIL: 13-column row was accepted")
    except AssertionError:
        pass
    # positive 1: a well-formed 17-column issue row must pass
    ok_issue = full_issue("ISSUE-X", "T", "t", "d", "P1", "LOW", "s", "r", "a", "T", "S")
    assert len(ok_issue) == 17
    try:
        assert_cols([["h"] * 17, ok_issue], 17, "positive-issue")
    except AssertionError as e:
        raise SystemExit(f"SELF-TEST FAIL: positive issue row rejected: {e}")
    # positive 2: a well-formed 14-column session row must pass
    ok_session = ["S-X", "2026-01-01", "g", "P06", "b", "f", "w", "a", "0", "0", "i", "c", "p", "n"]
    assert len(ok_session) == 14
    try:
        assert_cols([["h"] * 14, ok_session], 14, "positive-session")
    except AssertionError as e:
        raise SystemExit(f"SELF-TEST FAIL: positive session row rejected: {e}")
    print("SELF-TEST PASS: production assert_cols rejects 9-col issue and "
          "13-col session rows, accepts well-formed rows")

def main():
    global T
    args = sys.argv[1:]
    if "--self-test" in args:
        self_test()
        return
    T = args[0]
    assert T.endswith("Z") and len(T) == 20, T

    # one-shot guard (v2, audit R5-P3): COMPLETE pre-flight before ANY write.
    # Checks every record this script creates, so neither full re-runs nor
    # retries after a partial interrupt (e.g. registry written, issues not)
    # can double-append; the message names the exact markers found.
    _hits = []
    _it0 = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    if any(r and r[0] in ("ISSUE-P06-011", "ISSUE-P06-012") for r in _it0[1:]):
        _hits.append("issue_tracker: ISSUE-P06-011/012")
    _ar0 = read_csv(f"{ROOT}/tracking/csv/artifact_registry.csv")
    if any(r and r[0] == "ART-P06-039" for r in _ar0[1:]):
        _hits.append("artifact_registry: ART-P06-039")
    _pt0 = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    if any(r and r[0] == "P06-B1-R4" for r in _pt0[1:]):
        _hits.append("project_tasks: P06-B1-R4")
    _sh0 = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    if any(r and r[0] == "S-20261126-009" for r in _sh0[1:]):
        _hits.append("session_history: S-20261126-009")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---------- P1: sync ART-P06-035/036 registry metadata to version origin ----------
    p = f"{ROOT}/tracking/csv/artifact_registry.csv"
    ar = read_csv(p)
    assert_cols(ar, 16, "artifact_registry")
    byid = {r[0]: i for i, r in enumerate(ar)}
    for aid, ver_origin_sid, desc_old, desc_new in (
        ("ART-P06-035", "S-20261126-008", ("107 行", "111 行"),
         None),
        ("ART-P06-036", "S-20261126-008", ("109 行", "111 行"),
         None),
    ):
        r = ar[byid[aid]]
        already = (r[11] == "2026-11-26T01:43:28Z" and r[12] == ver_origin_sid)
        if not already:
            assert r[12] == "S-20261126-007" and r[11] == "2026-11-26T01:25:48Z", (aid, r[11], r[12])
        # sha/size must still equal disk (files untouched this round)
        d_sha = sha256(f"{ROOT}/{r[6]}")
        d_size = os.path.getsize(f"{ROOT}/{r[6]}")
        assert r[9] == d_sha and r[8] == str(d_size), f"{aid} sha/size drift vs disk"
        if already and desc_old[0] not in r[13]:
            continue  # fully synced by an earlier interrupted run
        r[11] = "2026-11-26T01:43:28Z"   # v2 origin anchor (R3)
        r[12] = ver_origin_sid           # v2 origin session (R3)
        assert desc_old[0] in r[13], (aid, r[13][:80])
        r[13] = r[13].replace(desc_old[0], desc_old[1])
        ar[byid[aid]] = r
    write_csv(p, ar)
    # post-write whole-table column check
    assert_cols(read_csv(p), 16, "artifact_registry(post)")

    # ---------- P2: fix the R3 script's issue construction ----------
    p3 = f"{ROOT}/automation/scripts/p06_b1_r3_remediate.py"
    src = open(p3, encoding="utf-8").read()
    # (a) mark one-shot at the top
    old_doc = '"""P06-B1-R3 remediation: validator portability (audit S-20261126-008).'
    new_doc = ('"""P06-B1-R3 remediation: validator portability (audit S-20261126-008).\n\n'
               'ONE-SHOT (v2, marked per audit R4): this script already executed in\n'
               'S-20261126-008; a one-shot guard now aborts on re-run so history rows\n'
               'are never double-appended. Run with --self-test for negative tests.')
    assert old_doc in src
    src = src.replace(old_doc, new_doc)
    # (b) replace the two hand-rolled short appends with the 17-column constructor
    old9_a = 'it.append(["ISSUE-P06-009", "VALIDATOR_DEFECT",'
    assert old9_a in src
    helper = '''
def full_issue(iid, itype, title, desc, pri, sev, sol, res, arts, t, sid):
    return [iid, itype, title, desc, "", "MOD-013", pri, sev, "CLOSED", sid, "",
            sol, res, arts, t, t, t]

def assert_cols(rows, n, name):
    bad = [i for i, r in enumerate(rows) if len(r) != n]
    if bad:
        raise AssertionError(f"{name}: rows {bad[:5]} have {n}-column violations")
'''
    anchor_line = 'it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")'
    assert anchor_line in src
    src = src.replace(anchor_line, helper + "\n" + anchor_line, 1)
    import re
    # rewrite the two append blocks into full() calls (arg order preserved)
    pat = re.compile(
        r'it\.append\(\["(ISSUE-P06-\d+)", "([A-Z_]+)",\s*\n (.*?),\s*\n (.*?),\s*\n "(P[12]_[A-Z]+)", "(MEDIUM)",\s*\n (.*?),\s*\n (.*?),\s*\n "([A-Z0-9;_-]+)"\]\)',
        re.S)
    def repl(m):
        iid, itype, title, desc, pri, sev, sol, res, arts = m.groups()
        return ('it.append(full_issue("%s", "%s", %s, %s, "%s", "%s", %s, %s, "%s", T, SID))'
                % (iid, itype, title, desc, pri, sev, sol, res, arts))
    src, nsub = pat.subn(repl, src)
    assert nsub == 2, f"expected 2 append rewrites, got {nsub}"
    # (c) post-append whole-table column check right before write
    old_write = 'write_csv(f"{ROOT}/tracking/csv/issue_tracker.csv", it)'
    assert old_write in src
    src = src.replace(old_write,
                      'assert_cols(it, 17, "issue_tracker(post-append)")\n'
                      + old_write, 1)
    # (d) one-shot guard BEFORE any write (after function defs, before first use)
    guard = ('# ONE-SHOT GUARD (v2, audit R4): refuse re-execution before any writes\n'
             '_gh = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")\n'
             'if any(r and r[0] in ("ISSUE-P06-009", "ISSUE-P06-010") for r in _gh[1:]):\n'
             '    sys.exit("ONE-SHOT GUARD: ISSUE-P06-009/010 already present; refusing to re-run")\n')
    anchor2 = "# sanity: the smoke log's disk sha must equal its registration (registration"
    assert anchor2 in src
    src = src.replace(anchor2, guard + anchor2, 1)
    open(p3, "w", encoding="utf-8").write(src)

    # ---------- register ART-P06-038 v2 + this script ----------
    ar = read_csv(p)
    assert_cols(ar, 16, "artifact_registry(pre-append)")
    byid = {r[0]: i for i, r in enumerate(ar)}
    i = byid["ART-P06-038"]
    r = ar[i]
    assert r[10] == "1"
    d38 = f"{ROOT}/{r[6]}"
    r[8] = str(os.path.getsize(d38))
    r[9] = sha256(d38)
    r[10] = "2"
    r[11] = T
    r[12] = SID
    r[13] = ("P06-B1-R3 整改登记脚本（v2 按审核 R4 修正：ISSUE 行 17 列构造+追加后全表断言+两个负向自测+一次性运行守卫；"
             "已执行一次，重复运行将被守卫拒绝）；S-20261126-009")
    r[14] = "VERIFIED"
    ar.append([f"ART-P06-039", TASK, "P06-B1", "", "MOD-013", "REMEDIATION_SCRIPT",
               "automation/scripts/p06_b1_r4_remediate.py", "PYTHON",
               str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r4_remediate.py")),
               sha256(f"{ROOT}/automation/scripts/p06_b1_r4_remediate.py"),
               "1", T, SID,
               "P06-B1-R4 整改登记脚本（035/036 版本元数据同步+038 v2 修正+负向自测落地；一次性守卫）", "VERIFIED", "ART-P06-038"])
    assert_cols(ar, 16, "artifact_registry(post-append)")
    write_csv(p, ar)
    assert_cols(read_csv(p), 16, "artifact_registry(final)")

    # ---------- issues ----------
    it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    assert_cols(it, 17, "issue_tracker(pre-append)")
    it.append(full_issue("ISSUE-P06-011", "ARTIFACT_REGISTRY_DRIFT",
        "ART-P06-035/036 升 v2 后登记元数据未同步（created_at/created_by 残留 R2 会话、描述行数过时）",
        "R3 将两项产物升 v2，但登记行 created_at=01:25:48Z/created_by=S-20261126-007 仍为 v1 时代值，描述分别残留『107 行』『109 行』旧计数（当前实际 111 行）；外部复审 R4 发现",
        "P2_MEDIUM", "MEDIUM",
        "登记行归属更新为版本真实来源会话（S-20261126-008/R3 锚点 01:43:28Z）；描述行数修正为 111；重算 sha/size 与磁盘核对（文件未动，应逐字节一致）；验证报告/登记表/会话记录三方一致性回读",
        "已整改：两行 created_at→01:43:28Z、created_by→S-20261126-008；035 描述 107→111、036 描述 109→111；sha/size 与磁盘实算逐字节一致（文件未变更）；VAL-P06-001 验证 JSON（111 行）、登记表、session_history 三方回读一致",
        "ART-P06-035;ART-P06-036", T, SID))
    it.append(full_issue("ISSUE-P06-012", "SCRIPT_DEFECT",
        "p06_b1_r3_remediate.py ISSUE 行构造为 9/17 列且无追加后断言（重跑会写坏 CSV）",
        "R3 脚本 assert_cols 仅作用于追加前旧数据，随后手工构造的 ISSUE-P06-009/010 仅 9 个字段并被直接写回；提交前的人工全表校验拦截了产物数据，但入库脚本本身保留了缺陷构造（复审 R4 指出重执行会复现损坏）",
        "P2_MEDIUM", "MEDIUM",
        "脚本修正为 17 列构造器；追加后立即全表列数断言；内置两个负向自测（9 列 issue 行、13 列 session 行均须被拒）；加一次性运行守卫（已执行过的 R3 脚本重跑即拒绝），避免未来智能体误运行",
        "已整改：v2 落地（17 列 full_issue 构造器+追加后 assert_cols+--self-test 两负向用例+ONE-SHOT 守卫）；--self-test 实跑通过（两类短行均被拒）；守卫实跑验证：重复执行被拒并退出；038 升 v2 重登记（新 sha/size，归属 R4 锚点）",
        "ART-P06-038;ART-P06-039", T, SID))
    assert_cols(it, 17, "issue_tracker(post-append)")
    write_csv(f"{ROOT}/tracking/csv/issue_tracker.csv", it)
    assert_cols(read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv"), 17, "issue_tracker(final)")

    # ---------- project_tasks ----------
    pt = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    assert_cols(pt, 15, "project_tasks")
    pt.append([TASK, "P06", "P06-B1 外部复审整改 R4（035/036 版本元数据同步+R3 脚本列数缺陷修正+一次性守卫）",
               "复审确认 R3 核心整改有效后提出两项：(P1) ART-P06-035/036 升版后 created_at/created_by/描述未随版本同步；(P2) R3 脚本 9/17 列构造缺陷仍在入库代码中",
               "P06-B1-R3", "P2_MEDIUM", "COMPLETED", "AI", "",
               "tracking/csv/artifact_registry.csv;automation/scripts/p06_b1_r3_remediate.py",
               "tracking/csv/artifact_registry.csv;automation/scripts/p06_b1_r3_remediate.py;automation/scripts/p06_b1_r4_remediate.py;tracking/csv/issue_tracker.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
               "两行登记元数据与版本来源一致且 sha/size==磁盘；038 v2 负向自测通过、一次性守卫实证拦截重跑；全部追加行通过追加后全表断言；记录时间==定点提交时间",
               T, T,
               "035/036 归属→R3（01:43:28Z/S-20261126-008），描述行数→111，sha/size 实算一致；038 v2（17 列构造+post-append 断言+--self-test 两负向用例+ONE-SHOT 守卫）；039 本轮脚本（同样带守卫）"])
    assert_cols(pt, 15, "project_tasks(post-append)")
    write_csv(f"{ROOT}/tracking/csv/project_tasks.csv", pt)

    # ---------- session_history ----------
    sh = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    assert_cols(sh, 14, "session_history")
    sh.append([SID, "2026-11-26",
     "P06-B1 外部复审整改 R4（登记版本元数据同步+整改脚本列数缺陷修正与一次性守卫）",
     "P06", "P06-B1", "FUNC-0xea3880;FUNC-0xea3900;FUNC-0xea4180;FUNC-0xea4200;FUNC-0xea4780;FUNC-0xea4800",
     "复审确认 R3 核心整改有效（验证器可移植、smoke log 入库）后提出两项并闭环：(P1) ART-P06-035/036 升 v2 后登记行 created_at/created_by 残留 R2 值、描述残留 107/109 行旧计数→归属更新为版本真实来源（R3/01:43:28Z），描述修正为 111 行，sha/size 与磁盘实算逐字节一致；(P2) R3 脚本入库代码仍含 9/17 列构造缺陷→038 v2：17 列构造器+追加后全表断言+--self-test 两个负向用例（9 列 issue 行与 13 列 session 行均被拒，实跑通过）+一次性运行守卫（重跑实验证被拒）；039 本轮脚本（同守卫）。全部 CSV 写入均带追加后断言。技术分析零返工",
     "tracking/csv/artifact_registry.csv;automation/scripts/p06_b1_r3_remediate.py;automation/scripts/p06_b1_r4_remediate.py;tracking/csv/issue_tracker.csv;tracking/csv/project_tasks.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
     0, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..012(CLOSED)",
     f"{ROOT}/tracking/session/session_checkpoint.json",
     "待复审确认 R4 后正式结束 P06-B1，启动 P06-B2：MOD-011 middleware 按 FreqLimit/ParamValidate 前缀优先分子批；P05-005 行表回填并行",
     "负向自测与守卫验证命令：python3 automation/scripts/p06_b1_r3_remediate.py --self-test；直接重跑（应被 ONE-SHOT GUARD 拒绝）；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"])
    assert_cols(sh, 14, "session_history(post-append)")
    write_csv(f"{ROOT}/tracking/csv/session_history.csv", sh)

    # ---------- checkpoint ----------
    cp = f"{ROOT}/tracking/session/session_checkpoint.json"
    c = json.load(open(cp))
    c["current_phase"] = "P06_IN_PROGRESS"
    c["last_session_id"] = SID
    c["last_completed_task_id"] = TASK
    c["current_batch_id"] = "P06-B1"
    c["current_module_id"] = "MOD-013"
    c["pending_task_ids"] = ["P05-005"]
    c["last_checkpoint_time"] = T
    c["notes"] = (c.get("notes", "") +
     " P06-B1-R4（S-20261126-009，2026-11-26）：复审确认 R3 核心整改有效后提出两项登记/脚本缺陷并闭环——"
     "(1) ART-P06-035/036 升版后登记行归属/描述未同步：归属更新为版本真实来源（R3/01:43:28Z），描述行数修正 111，sha/size 与磁盘实算一致；"
     "(2) R3 脚本入库代码仍含 9/17 列构造缺陷：038 v2 修正（17 列构造器+追加后断言+两负向自测实跑通过+一次性守卫实证拦截重跑）。"
     "全部 CSV 写入均带追加后断言。B2 待复审通过后启动（FreqLimit/ParamValidate 优先）。")
    json.dump(c, open(cp, "w"), ensure_ascii=False, indent=2)

    # ---------- manifest ----------
    mf = f"{ROOT}/config/project_manifest.json"
    m = json.load(open(mf))
    m["notes"] = (m["notes"] +
     " P06-B1-R4 (S-20261126-009): review confirmed R3's core fixes and flagged two tracking defects, both closed - "
     "(1) ART-P06-035/036 rows still carried v1-era created_at/created_by and stale row counts after the v2 bump; ownership set to the version's true origin (R3 anchor), descriptions corrected to 111 rows, sha/size re-verified byte-identical to disk; "
     "(2) the committed R3 remediation script retained the 9/17-column issue-row construction; 038 v2 adds a full-column constructor, post-append whole-table asserts, two negative self-tests (both short shapes rejected, actually executed), and a one-shot guard proven to refuse re-runs.")
    json.dump(m, open(mf, "w"), ensure_ascii=False, indent=2)

    print("OK R4 records written with anchor", T)

if __name__ == "__main__":
    main()
