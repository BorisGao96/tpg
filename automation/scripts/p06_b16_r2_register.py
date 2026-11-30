#!/usr/bin/env python3
"""P06-B16-R2 registration: the B16-R1 external-review closure condition
(GitHub static review at HEAD f2b4d9d) — p06_b16_r1_register.py was added and
committed by B16-R1 under the zero-artifact-batch design but never registered
as an ART artifact, violating AGENTS §11 (every offline artifact must be
registered; precedent ART-P06-2439, the B15-R1 remediation script). Team-lead
ruling: register it (no exemption applies). THIS script retroactively
registers the R1 script AND itself in one transactional envelope.

THE THREE TEAM-LEAD RULINGS this build implements (2026-11-30, in reply to the
implementation session's pre-build evidence report):
  (1) SELF-REGISTRATION ADOPTED: this R2 script registers itself as
      ART-P06-2833 in the same run — every prior committed registration/
      remediation script is registered (034/1894/1996/2439...), B16-R1 was
      flagged by the external review for exactly the "registry grew but the
      script itself was not registered" gap, and B16-R1's own rationale
      ("zero-artifact batch, the registry must not move") does not hold here
      because this run grows the registry (+2832/+2833). FINAL_ROWS = 2911.
  (2) VR FOLLOW ADOPTED: VAL-P06-002 executed_at follows the freshly
      generated v51 snapshot = the anchor, notes gain the follow marker
      "；executed_at 跟随 v51 快照（B16-R2）", every other row/column
      untouched — the ISSUE-P06-024 single-row-follow policy embedded in the
      row's own notes takes precedence over the original brief's change-list
      omission (v48/v49/v50 precedents all followed).
  (3) current_module_id = MOD-038 (B16-R1 precedent: the working pointer
      follows the module last touched; R2 is a MOD-038-lineage remediation).

Change set (everything else byte-identical):
  - artifact_registry.csv: +2 rows — ART-P06-2832 registers
    automation/scripts/p06_b16_r1_register.py (REMEDIATION_SCRIPT; sha256/
    size recomputed from disk and pinned to the git-committed bytes
    e40773d4.../59479B; v1; created_at/by = anchor/session; description states
    the late registration under AGENTS §11 as the B16-R1 review condition;
    row convention aligned column-by-column with the ART-P06-2439/2831
    precedents) and ART-P06-2833 registers THIS script (same convention,
    self-registration per ruling 1);
  - 036 snapshot v50 -> v51 (automation/validators/p06_registry_validation.json
    regenerated via the bare validator inside the envelope; rows_total 2911,
    gate-checked 0 drift); the ART-P06-036 row is updated to v51 (sha/size
    recomputed, description = the v51 record);
  - validation_results.csv: only the VAL-P06-002 row changes (executed_at :=
    anchor, notes += follow marker) — VAL-P03-002 stays the single
    2026-11-30T04:35:34Z row;
  - session_checkpoint.json: last_session_id=S-20261130-009,
    last_completed_task_id=P06-B16-R2, current_batch_id=P06-B16-R2,
    current_module_id=MOD-038 (ruling 3), last_checkpoint_time=anchor, notes
    gain the R2 paragraph; next_session_plan and open_issue_ids
    [050,051,052,055,056,057,058] kept unchanged;
  - session_history.csv: +1 row S-20261130-009 (14-col constructor);
  - config/project_manifest.json: notes gain the B16-R2 paragraph.
  - batch_tasks.csv / project_tasks.csv: checked — neither table references
    the B16-R1 script anywhere -> both tables ZERO-TOUCH (asserted in the
    pre-write precondition so the zero-touch decision cannot go stale);
    function_progress/module_tasks/evidence_registry zero-touch by
    construction and proven by the drill's tree-wide assertion.

Preconditions (all verified on the live tree at build time): checkpoint at
the P06-B17/S-20261130-008 state (current_module_id MOD-022), open == the
seven ISSUE ids, next_session_plan pinned, registry 2909 rows tail ART-P06-
2831 with 2832/2833 free, 036 v50 with snapshot 2909-row PASS 0-drift and
executed_at == 036 created_at == VAL-P06-002 executed_at (the ISSUE-P06-024
coupled state), VR VAL-P03-002 exactly 1 row @2026-11-30T04:35:34Z, the
VAL-P06-002 follow marker absent, issue_tracker 100 rows tail ISSUE-P06-058,
the R1 script's disk bytes sha256 == the pinned committed value, session
history tail S-20261130-008, batch/project P06-B16 present without any
b16_r1_register/2832/B16-R2 reference, overlay pins 035/046 match their
registry rows.

Discipline (B13-R1..B15-R1 lineage, unchanged): ONE-SHOT guard over the
record classes (registry 2832/2833/036-v51, session_history, checkpoint task
pointer, checkpoint/manifest R2 paragraph marks) + full pre-write
precondition block; ONE transactional envelope (snapshot gate INSIDE; final
bare-validator gate the sole success confirmation INSIDE; BaseException
rollback restores pre-run bytes of every touched file); --self-test
(assert_cols negatives/positives, 2832-row construction positives/negatives
against the pinned committed bytes, row-convention shape checks, snapshot-
gate full-field positives/negatives with the R2 constants, VR-follow
positives/negatives on synthetic rows, FINAL_ROWS arithmetic) / --verify
(read-only post-state, ends with the bare validator) / --check-prestate
(read-only current-tree report; production may proceed iff CLEAN) /
--test-refusal (pre-seeded 2832 / 2833 / R2 checkpoint / 036 v51 -> ONE-SHOT
GUARD; drifted checkpoint / tampered R1 script / VR already followed ->
PRECONDITION REFUSAL; every refused run leaves TOUCHED files byte-unchanged) /
--test-rollback (isolated tree = git archive of the post-B17 commit +
version-pinned overlay 035/046 + THIS script; injected final-gate failure
rolls back every TOUCHED file byte-identically; clean retry succeeds with the
tree's own post-state --verify PASS including the bare validator and the
2911-row snapshot assertion; a tree-wide ZERO-OTHER-CHANGES assertion proves
every file outside TOUCHED byte-identical to the archived base and no new
files created; determinism across two independent drill trees until the
production run exists, production-tree changeset equality after; third run
refused by the one-shot guard) / --test-no-post-envelope-exit; all record
timestamps == the anchor (argv[1]). Zero report files touched; db/ and all
validator scripts untouched; p03_validate_classification.py deliberately NOT
invoked. THIS script never runs production itself — the main session
executes the production anchor.

Usage: p06_b16_r2_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --check-prestate |
            --test-no-post-envelope-exit | --test-refusal | --test-rollback |
            --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261130-009"
TASK = "P06-B16-R2"
BATCH = "P06-B16"  # base batch being remediated (2439 precedent: no R suffix in batch_id)
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
VR = "tracking/csv/validation_results.csv"
SH = "tracking/csv/session_history.csv"
CK = "tracking/session/session_checkpoint.json"
MF = "config/project_manifest.json"
TOUCHED = [REG, SNAP, VR, SH, CK, MF]
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "ec386011a13853780438a01282e6ad3ed6068000"  # post-B17 tree (HEAD at build time)
R1_SCRIPT_REL = "automation/scripts/p06_b16_r1_register.py"
SCRIPT_REL = "automation/scripts/p06_b16_r2_register.py"
NEW_ART = "ART-P06-2832"   # retroactive registration of the B16-R1 script
SELF_ART = "ART-P06-2833"  # THIS R2 script (ruling 1)
CARRIER = "ART-P06-2831"   # current registry tail
PRE_ROWS = 2909
FINAL_ROWS = 2911          # 2909 + 2832 + 2833 (ruling 1)
SNAP_VER_PRE, SNAP_VER_POST = "50", "51"
R1_SHA = "e40773d4e51339e4d5a99167405bc64bb17bd77bc445ab749374a597c2c45168"  # == git HEAD blob
R1_SIZE = "59479"
CK_PRE_SESSION, CK_PRE_TASK = "S-20261130-008", "P06-B17"
CK_PRE_MODULE = "MOD-022"
CK_MODULE_POST = "MOD-038"  # ruling 3
NEXT_PLAN = ("B17 待外部复审。下一批：P1_HIGH/P2 按优先级推进（候选见 module_tasks；"
             "P10 候选清单随 notes 维护）")
OPEN_ISSUES = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052", "ISSUE-P06-055",
               "ISSUE-P06-056", "ISSUE-P06-057", "ISSUE-P06-058"]
VR_VAL03 = "VAL-P03-002"
VR_VAL03_TS = "2026-11-30T04:35:34Z"
VAL002 = "VAL-P06-002"
VAL002_PRE_TS = "2026-11-30T08:17:08Z"  # == v50 snapshot executed_at == 036 created_at
VAL002_FOLLOW = "；executed_at 跟随 v51 快照（B16-R2）"
IT = "tracking/csv/issue_tracker.csv"
BT = "tracking/csv/batch_tasks.csv"
PT = "tracking/csv/project_tasks.csv"
CK_R2_MARK = f"P06-B16-R2（{SESSION}"   # checkpoint notes marker (full-width paren)
MF_R2_MARK = f"P06-B16-R2 ({SESSION}"   # manifest notes marker (ASCII paren)

R1_DESC = (
    "P06-B16-R1 外审整改登记脚本（B16-R1 整改载体；B16-R2 按 AGENTS §11 补登记——外审 B16-R1 "
    "有条件通过的闭环条件，主会话裁决「补登记（无例外依据）」；sha/size 磁盘实算==git 已提交版本）。"
    "脚本本体（P06-B16-R1，S-20261130-007 执行）：B16 外审（GitHub 静态审核，HEAD ae7f260）唯一条件"
    "一次事务闭环——FUNC-0xd30ee0 sse.(*Server).Publish 返回签名矛盾补录 issue_tracker "
    "ISSUE-P06-055（OPEN，REVIEW_FINDING/SIGNATURE_CONTRADICTION；矛盾=DWARF 原型无 ~r0/RTTI 无"
    "返回 vs nil-流分支构造并返回 error（fmt.Errorf \"stream nil,id: %s\"@0x10ff5ee）+select 成功"
    "分支把 selectgo 的 (chosen,recvOK) 原样透传返回寄存器（chosen=0 恰为 {0,0}=nil error 的 ABI "
    "巧合）；20 调用点（7 调用方全 chat_service）均不消费返回值；处置=P07/R03 按 error 返回重建并 "
    "R_NEEDS_REVIEW，源级真实签名待 E4 上游核对）；checkpoint open [050,051,052]→追加 055+任务指针+"
    "R1 notes 段；session_history S-20261130-007 行；manifest notes B16-R1 段；batch/project_tasks "
    "P06-B16 notes 尾注记；零 ART/EV 行、036 保持 v49、包络内只读裸验证器复核 2718 行 0 drift。"
    "当时按「零产物批次」设计未自登记（其 docstring 记录该决策与理由）——外审判定违反 AGENTS §11，"
    "本行即该缺口之补登；R2 脚本（ART-P06-2833）沿 2439 惯例同轮自登记")

SELF_DESC = (
    "P06-B16-R2 补登记脚本（本 R2 载体，沿 ART-P06-2439 先例同轮自登记——registry 增长即自登记，"
    "避免复发 B16-R1「registry 增长却不自登记」的 §11 缺口；sha/size 实算==本文件磁盘字节）。"
    "任务（外审 B16-R1 闭环条件落地，主会话三项裁决采纳实施会话提议）：外审（GitHub 静态审核，HEAD "
    "f2b4d9d）指出 p06_b16_r1_register.py 未按 AGENTS §11 登记为 ART 产物→①ART-P06-2832 补登该脚本"
    "（sha/size 实算==git 已提交版本）；②本行自登记；③036 快照 v50→v51（2911 行 0 drift，"
    "snapshot_gate 全字段校验）；④VAL-P06-002 executed_at 跟随 v51=锚点（ISSUE-P06-024 单行跟随"
    "策略，其余列零触碰）；⑤checkpoint 任务指针 P06-B16-R2/S-20261130-009+current_module_id=MOD-038"
    "（沿 B16-R1 先例）+notes R2 段+next_session_plan 保持现值；⑥session_history S-20261130-009 行；"
    "⑦manifest notes B16-R2 段；batch_tasks/project_tasks 实查无 B16-R1 脚本引用→两表零触碰；"
    "function_progress/module_tasks/evidence_registry 零触碰；事务载体：一次性守卫+写入前全量预检+"
    "最终门禁在包络内+包络外零验证器+BaseException 字节回滚；自带行构造正负自测/快照门禁正负自测/"
    "VR 跟随正负自测/拒绝与回滚演练（含树级「零其他变化」断言）；分析事实与逐函数报告零触碰")

SNAP51_DESC = ("VAL-P06-002 验证记录（v51：P06-B16-R2 补登记 ART-P06-2832/2833 后最终文件集重生成，"
               "行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；"
               "语义沿革见 035 v3 描述与 ISSUE-P06-014）")


def sha256(path):
    return hashlib.sha256(open(path, "rb").read()).hexdigest()


def read_csv(p):
    return list(csv.reader(open(p, newline="", encoding="utf-8")))


def assert_cols(rows, n, name):
    bad = [i for i, r in enumerate(rows) if len(r) != n]
    if bad:
        sys.exit(f"FATAL: {name} col mismatch: {bad[:5]}")


def iso_ok(t):
    return t.endswith("Z") and len(t) == 20


def _script_row(aid, task_id, batch_id, rel_path, blob, T, desc,
                want_sha=None, want_size=None):
    """Build a 16-column REMEDIATION_SCRIPT registry row (2439 convention).
    When want_sha/want_size are pinned, the blob MUST match them — a drift
    (mid-run TOCTOU included) refuses the run before any row is composed."""
    sha = hashlib.sha256(blob).hexdigest()
    size = str(len(blob))
    if want_sha is not None and (sha != want_sha or size != want_size):
        sys.exit(f"CARRIER REFUSAL: {aid} bytes drifted from the pinned "
                 f"registration (disk {sha[:12]}.../{size}B != pinned "
                 f"{want_sha[:12]}.../{want_size}B)")
    return [aid, task_id, batch_id, "", "", "REMEDIATION_SCRIPT", rel_path,
            "PYTHON", size, sha, "1", T, SESSION, desc, "VERIFIED",
            "ART-P06-035;ART-P06-046"]


def _assert_row_convention(row, aid):
    """Shape contract shared by production and self-test: the new rows follow
    the 2439/2831 column convention exactly."""
    assert len(row) == 16 and row[0] == aid, (aid, len(row))
    assert row[1] == TASK and row[2] == BATCH, (aid, row[1], row[2])
    assert row[3] == "" and row[4] == "", aid
    assert row[5] == "REMEDIATION_SCRIPT" and row[6].startswith("automation/scripts/"), aid
    assert row[7] == "PYTHON" and row[10] == "1", aid
    assert iso_ok(row[11]) and row[12] == SESSION, aid
    assert row[14] == "VERIFIED" and row[15] == "ART-P06-035;ART-P06-046", aid


def _follow_val002(rows, T, tag):
    """Pure helper (ruling 2 / ISSUE-P06-024 single-row-follow policy): the
    VAL-P06-002 row's executed_at follows the freshly generated v51 snapshot
    (= the anchor) and its notes gain the follow marker. Refuses unless
    exactly one VAL-P06-002 row exists at the pinned v50 pre-state
    (executed_at == VAL002_PRE_TS) without the marker already present. Every
    other row passes through untouched."""
    vi = [i for i, r in enumerate(rows) if i > 0 and r and r[0] == VAL002]
    if len(vi) != 1:
        sys.exit(f"WORDING REFUSAL: {tag}: {VAL002} rows {len(vi)} != 1")
    r = rows[vi[0]]
    if r[14] != VAL002_PRE_TS:
        sys.exit(f"WORDING REFUSAL: {tag}: {VAL002} executed_at {r[14]!r} != "
                 f"pinned v50 pre-state {VAL002_PRE_TS!r}")
    if VAL002_FOLLOW in r[15]:
        sys.exit(f"WORDING REFUSAL: {tag}: {VAL002} follow marker already present")
    new = [row[:] for row in rows]
    new[vi[0]][14] = T
    new[vi[0]][15] += VAL002_FOLLOW
    return new


# ------------------------------ self-test -----------------------------------

def run_self_test():
    # assert_cols: 15-col registry row / 13-col session row refused; well-formed 16/14 rows accepted
    _bad16 = ["ART-P06-X"] + ["x"] * 14   # 15 columns (registry rows need 16)
    try:
        assert_cols([["h"] * 16, _bad16], 16, "selftest-negative-15col-reg")
        sys.exit("SELF-TEST FAIL: 15-column registry row accepted")
    except SystemExit as e:
        if "col mismatch" not in str(e):
            raise
    _bad14 = ["S"] + ["x"] * 12           # 13 columns (session rows need 14)
    try:
        assert_cols([["h"] * 14, _bad14], 14, "selftest-negative-13col-sh")
        sys.exit("SELF-TEST FAIL: 13-column session_history row accepted")
    except SystemExit as e:
        if "col mismatch" not in str(e):
            raise
    try:
        assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-positive-16col")
        assert_cols([["h"] * 14, ["ok"] * 14], 14, "selftest-positive-14col")
    except SystemExit as e:
        sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
    # 2832-row construction: real R1 bytes must reproduce the pinned committed sha/size
    r1_blob = open(os.path.join(ROOT, R1_SCRIPT_REL), "rb").read()
    row = _script_row(NEW_ART, TASK, BATCH, R1_SCRIPT_REL, r1_blob, "2026-11-30T09:00:00Z",
                      R1_DESC, want_sha=R1_SHA, want_size=R1_SIZE)
    _assert_row_convention(row, NEW_ART)
    assert row[8] == R1_SIZE and row[9] == R1_SHA
    # negative: tampered blob vs the pin -> refusal
    try:
        _script_row(NEW_ART, TASK, BATCH, R1_SCRIPT_REL, r1_blob + b"\n",
                    "2026-11-30T09:00:00Z", R1_DESC, want_sha=R1_SHA, want_size=R1_SIZE)
        sys.exit("SELF-TEST FAIL: tampered carrier blob accepted against the pin")
    except SystemExit as e:
        if "CARRIER REFUSAL" not in str(e):
            raise
    # row-convention shape: wrong type rejected
    _badrow = row[:]
    _badrow[5] = "REGISTRATION_SCRIPT"
    try:
        _assert_row_convention(_badrow, NEW_ART)
        sys.exit("SELF-TEST FAIL: wrong artifact_type accepted")
    except AssertionError:
        pass
    # 2833 self-row: built from THIS file's bytes, convention holds
    self_blob = open(os.path.abspath(__file__), "rb").read()
    row2 = _script_row(SELF_ART, TASK, BATCH, SCRIPT_REL, self_blob, "2026-11-30T09:00:00Z",
                       SELF_DESC)
    _assert_row_convention(row2, SELF_ART)
    assert row2[8] == str(len(self_blob))
    # FINAL_ROWS arithmetic + snapshot-gate full-field check with the R2 constants
    assert PRE_ROWS == 2909 and FINAL_ROWS == PRE_ROWS + 2 == 2911, (PRE_ROWS, FINAL_ROWS)
    _snap = {"validation_id": "VAL-P06-002", "result": "PASS",
             "executed_at": "2026-11-30T09:00:00Z", "rows_total": FINAL_ROWS,
             "checked_on_disk": FINAL_ROWS - 1, "drift": [], "missing": [],
             "self_excluded": [{"artifact_id": "ART-P06-036",
                                "path": SNAP,
                                "reason": "snapshot is the record of this scan, not a scanned artifact"}]}
    _sp = os.path.join(tempfile.mkdtemp(prefix="p06b16r2selftest-"), "snap.json")
    with open(_sp, "w", encoding="utf-8") as f:
        json.dump(_snap, f)
    got = p06_txn.snapshot_gate(0, _sp, FINAL_ROWS, "2026-11-30T09:00:00Z")
    assert got["rows_total"] == FINAL_ROWS
    for _mut, _why in (
            ({"rows_total": FINAL_ROWS - 1}, "rows_total off by one"),
            ({"checked_on_disk": FINAL_ROWS}, "checked_on_disk not rows_total-1"),
            ({"result": "FAIL"}, "result not PASS"),
            ({"executed_at": "2026-11-30T09:00:01Z"}, "executed_at != anchor"),
            ({"drift": [{"artifact_id": "X"}]}, "drift present"),
            ({"missing": [{"artifact_id": "X"}]}, "missing present"),
            ({"self_excluded": []}, "self_excluded empty"),
            ({"self_excluded": [{"artifact_id": "ART-P06-035"}]}, "self_excluded wrong id")):
        _m = json.loads(json.dumps(_snap))
        _m.update(_mut)
        with open(_sp, "w", encoding="utf-8") as f:
            json.dump(_m, f)
        try:
            p06_txn.snapshot_gate(0, _sp, FINAL_ROWS, "2026-11-30T09:00:00Z")
            sys.exit(f"SELF-TEST FAIL: snapshot-gate negative accepted ({_why})")
        except SystemExit as e:
            if "FATAL" not in str(e):
                raise
    try:
        p06_txn.snapshot_gate(1, _sp, FINAL_ROWS, "2026-11-30T09:00:00Z")
        sys.exit("SELF-TEST FAIL: snapshot-gate accepted rc=1")
    except SystemExit as e:
        if "FATAL" not in str(e):
            raise
    # VR follow (ruling 2): positive + negatives on synthetic 16-col rows
    def _v2_row(ts, notes="old"):
        return [VAL002, "REGISTRY_DRIFT", "REPO", "", "t", "env", "bid", "rev",
                "exp", "act", "PASS", "none", "EV", "ART", ts, notes]
    _n1, _n2 = [VR_VAL03] + ["y"] * 15, ["VAL-P03-003"] + ["z"] * 15
    _v2new = _follow_val002([["h"] * 16] + [_n1, _v2_row(VAL002_PRE_TS), _n2],
                            "2026-11-30T09:00:00Z", "st")
    assert _v2new[2][14] == "2026-11-30T09:00:00Z"
    assert _v2new[2][15] == "old" + VAL002_FOLLOW
    assert _v2new[1] == _n1 and _v2new[3] == _n2
    for _tag, _rows in (
            ("missing", [["h"] * 16] + [_n1]),
            ("duplicated", [["h"] * 16] + [_v2_row(VAL002_PRE_TS), _v2_row(VAL002_PRE_TS)]),
            ("wrong-pre-ts", [["h"] * 16] + [_v2_row("2026-11-30T05:00:00Z")]),
            ("already-followed", [["h"] * 16] + [_v2_row(VAL002_PRE_TS, "x" + VAL002_FOLLOW)])):
        try:
            _follow_val002(_rows, "2026-11-30T09:00:00Z", "st-" + _tag)
            sys.exit(f"SELF-TEST FAIL: VAL-P06-002 follow negative '{_tag}' accepted")
        except SystemExit as e:
            if "WORDING REFUSAL" not in str(e):
                raise
    # marker constants: checkpoint uses the full-width paren, manifest the ASCII one
    assert CK_R2_MARK.endswith("（" + SESSION) and MF_R2_MARK.endswith("(" + SESSION)
    assert CK_R2_MARK != MF_R2_MARK and len(OPEN_ISSUES) == 7
    print("SELF-TEST PASS: assert_cols rejects the 15-col registry row and the "
          "13-col session_history row and accepts well-formed rows; ART-P06-2832 "
          "row construction reproduces the pinned committed sha/size from the real "
          "R1 bytes (tampered blob refused via CARRIER REFUSAL; wrong "
          "artifact_type rejected by the convention check); ART-P06-2833 self-row "
          "convention holds; FINAL_ROWS arithmetic 2909+2==2911; snapshot gate "
          "accepts the full-field positive and refuses rc!=0 / rows_total off-by-one / "
          "checked_on_disk / result / executed_at / drift / missing / self_excluded "
          "mutations; VR follow positive (executed_at := anchor, marker appended, "
          "other rows untouched) and four negatives (missing / duplicated / wrong "
          "pre-state executed_at / marker already present) refused")
    return


# ------------------------------ verify ---------------------------------------

def run_verify():
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != SELF_ART \
            or byid.get(CARRIER, [""] * 16)[0] != CARRIER:
        sys.exit(f"VERIFY FAIL: registry rows/tail not at the R2 post-state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected {FINAL_ROWS}/{SELF_ART})")
    r36, r32, r33 = byid.get("ART-P06-036"), byid.get(NEW_ART), byid.get(SELF_ART)
    if r36 is None or r36[10] != SNAP_VER_POST:
        sys.exit(f"VERIFY FAIL: 036 version {r36 and r36[10]} != {SNAP_VER_POST}")
    if r32 is None or r33 is None:
        sys.exit("VERIFY FAIL: 2832/2833 rows missing")
    _assert_row_convention(r32, NEW_ART)
    _assert_row_convention(r33, SELF_ART)
    r1 = open(os.path.join(ROOT, R1_SCRIPT_REL), "rb").read()
    if r32[9] != hashlib.sha256(r1).hexdigest() or r32[8] != str(len(r1)) \
            or hashlib.sha256(r1).hexdigest() != R1_SHA:
        sys.exit("VERIFY FAIL: ART-P06-2832 row != R1 script on disk (or disk != "
                 "the pinned committed bytes)")
    blob = open(os.path.abspath(__file__), "rb").read()
    if r33[9] != hashlib.sha256(blob).hexdigest() or r33[8] != str(len(blob)):
        sys.exit("VERIFY FAIL: ART-P06-2833 row does not match THIS script on disk")
    if R1_DESC[:40] not in r32[13] or "B16-R2 按 AGENTS §11 补登记" not in r32[13] \
            or SELF_DESC[:40] not in r33[13]:
        sys.exit("VERIFY FAIL: 2832/2833 descriptions")
    snap = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if snap.get("rows_total") != FINAL_ROWS or snap.get("result") != "PASS" \
            or snap.get("drift") != [] or snap.get("missing") != []:
        sys.exit("VERIFY FAIL: snapshot rows_total/result/drift")
    if snap.get("executed_at") != r36[11]:
        sys.exit(f"VERIFY FAIL: snapshot executed_at {snap.get('executed_at')!r} != "
                 f"036 created_at {r36[11]!r}")
    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results")
    p3 = [r for r in vr[1:] if r[0] == VR_VAL03]
    if len(p3) != 1 or p3[0][14] != VR_VAL03_TS:
        sys.exit("VERIFY FAIL: VAL-P03-002 no longer the single 04:35:34Z row "
                 "(zero-touch violated)")
    v2 = [r for r in vr[1:] if r[0] == VAL002]
    if len(v2) != 1 or v2[0][14] != snap.get("executed_at") \
            or not v2[0][15].endswith(VAL002_FOLLOW):
        sys.exit(f"VERIFY FAIL: {VAL002} not following the v51 snapshot "
                 f"(executed_at {v2 and v2[0][14]!r} vs snapshot "
                 f"{snap.get('executed_at')!r})")
    sh = read_csv(f"{ROOT}/{SH}")
    assert_cols(sh, 14, "session_history")
    if not any(r and r[0] == SESSION for r in sh[1:]):
        sys.exit(f"VERIFY FAIL: session_history {SESSION} row missing")
    ck = json.load(open(f"{ROOT}/{CK}"))
    if ck.get("last_completed_task_id") != TASK or ck.get("last_session_id") != SESSION \
            or ck.get("current_batch_id") != TASK or ck.get("current_module_id") != CK_MODULE_POST \
            or ck.get("open_issue_ids") != OPEN_ISSUES or ck.get("next_session_plan") != NEXT_PLAN \
            or CK_R2_MARK not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: checkpoint fields/wording")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if MF_R2_MARK not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest B16-R2 paragraph")
    bt = read_csv(f"{ROOT}/{BT}")
    assert_cols(bt, 16, "batch_tasks")
    pt = read_csv(f"{ROOT}/{PT}")
    assert_cols(pt, 15, "project_tasks")
    for tab, rows in (("batch_tasks", bt), ("project_tasks", pt)):
        hit = [r[0] for r in rows[1:] if "b16_r1_register" in " ".join(r)
               or "b16_r2_register" in " ".join(r) or "ART-P06-2832" in " ".join(r)]
        if hit:
            sys.exit(f"VERIFY FAIL: {tab} zero-touch violated: {hit[:3]}")
    it = read_csv(f"{ROOT}/{IT}")
    assert_cols(it, 17, "issue_tracker")
    if len(it) - 1 != 100 or it[-1][0] != "ISSUE-P06-058":
        sys.exit("VERIFY FAIL: issue_tracker tail")
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: resident validator rc={g.returncode}: {g.stdout[-300:]}")
    print(f"VERIFY PASS: registry {FINAL_ROWS} rows tail {SELF_ART} (2832 == R1 "
          f"script on disk == pinned committed bytes, 2833 == THIS script, 036 "
          f"v51); snapshot 2911-row PASS 0-drift with executed_at == 036 "
          f"created_at == {VAL002} executed_at (follow marker appended); "
          f"VAL-P03-002 still the single @{VR_VAL03_TS} row; checkpoint "
          f"P06-B16-R2/{SESSION} module {CK_MODULE_POST} open 7 kept "
          f"next_session_plan unchanged; session_history {SESSION}; manifest R2 "
          f"paragraph; batch/project_tasks zero-touch (no script references); "
          f"issue tail ISSUE-P06-058; full-table validator 0 drift")


# ------------------------------ read-only prestate report --------------------

def run_check_prestate():
    """--check-prestate: report the current tree's R2 pre-state without
    writing. Exit 0 iff every check passes (production may proceed)."""
    ok = True

    def rep(name, cond, detail=""):
        nonlocal ok
        print(f"  [{'PASS' if cond else 'FAIL'}] {name}" + (f" — {detail}" if detail else ""))
        ok = ok and cond

    print(f"CHECK-PRESTATE against {ROOT}")
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar[1:]}
    rep("registry rows == 2909", len(ar) - 1 == PRE_ROWS, str(len(ar) - 1))
    rep("registry tail == ART-P06-2831", ar[-1][0] == CARRIER, ar[-1][0])
    rep("2832/2833 free", NEW_ART not in byid and SELF_ART not in byid)
    r36 = byid.get("ART-P06-036")
    snap = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    rep("036 v50", r36 is not None and r36[10] == SNAP_VER_PRE, r36 and r36[10])
    rep("snapshot v50 2909-row 0-drift PASS",
        snap.get("rows_total") == PRE_ROWS and snap.get("result") == "PASS"
        and snap.get("drift") == [] and snap.get("missing") == [])
    rep("snapshot executed_at == 036 created_at (coupled state)",
        r36 is not None and snap.get("executed_at") == r36[11],
        f"{snap.get('executed_at')} vs {r36 and r36[11]}")
    ck = json.load(open(f"{ROOT}/{CK}"))
    rep("checkpoint at P06-B17/S-20261130-008 (module MOD-022)",
        ck.get("last_completed_task_id") == CK_PRE_TASK
        and ck.get("last_session_id") == CK_PRE_SESSION
        and ck.get("current_batch_id") == CK_PRE_TASK
        and ck.get("current_module_id") == CK_PRE_MODULE,
        f"{ck.get('last_completed_task_id')}/{ck.get('last_session_id')}/"
        f"{ck.get('current_module_id')}")
    rep("open == 7 issues, pending empty",
        ck.get("open_issue_ids") == OPEN_ISSUES and ck.get("pending_task_ids") == [])
    rep("next_session_plan unchanged", ck.get("next_session_plan") == NEXT_PLAN)
    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results(pre)")
    p3 = [r for r in vr[1:] if r[0] == VR_VAL03]
    v2 = [r for r in vr[1:] if r[0] == VAL002]
    rep(f"VR {VR_VAL03} single row @{VR_VAL03_TS}",
        len(p3) == 1 and p3[0][14] == VR_VAL03_TS, str(len(p3)))
    rep(f"VR {VAL002} single row at the v50 pre-state, follow marker absent",
        len(v2) == 1 and v2[0][14] == VAL002_PRE_TS and VAL002_FOLLOW not in v2[0][15],
        v2 and v2[0][14])
    it = read_csv(f"{ROOT}/{IT}")
    assert_cols(it, 17, "issue_tracker(pre)")
    rep("issue_tracker 100 rows tail ISSUE-P06-058",
        len(it) - 1 == 100 and it[-1][0] == "ISSUE-P06-058",
        f"{len(it) - 1}/{it[-1][0]}")
    r1p = os.path.join(ROOT, R1_SCRIPT_REL)
    disk_sha = sha256(r1p)
    rep("R1 script disk sha256 == pinned committed bytes",
        disk_sha == R1_SHA and str(os.path.getsize(r1p)) == R1_SIZE,
        f"{disk_sha[:12]}.../{os.path.getsize(r1p)}B")
    in_git = subprocess.run(["git", "ls-files", "--error-unmatch", R1_SCRIPT_REL],
                            cwd=ROOT, capture_output=True, text=True)
    head_sha = ""
    if in_git.returncode == 0:
        head_blob = subprocess.run(["git", "show", f"HEAD:{R1_SCRIPT_REL}"],
                                   cwd=ROOT, capture_output=True).stdout
        head_sha = hashlib.sha256(head_blob).hexdigest()
    rep("R1 script in git and HEAD blob == disk == pin",
        in_git.returncode == 0 and head_sha == disk_sha == R1_SHA,
        f"ls-files rc={in_git.returncode}, HEAD {head_sha[:12]}...")
    sh = read_csv(f"{ROOT}/{SH}")
    assert_cols(sh, 14, "session_history(pre)")
    rep("session_history tail == S-20261130-008", sh[-1][0] == CK_PRE_SESSION, sh[-1][0])
    bt = read_csv(f"{ROOT}/{BT}")
    assert_cols(bt, 16, "batch_tasks(pre)")
    pt = read_csv(f"{ROOT}/{PT}")
    assert_cols(pt, 15, "project_tasks(pre)")
    b16 = [r for r in bt[1:] if r and r[0] == BATCH]
    p16 = [r for r in pt[1:] if r and r[0] == BATCH]
    _btxt = " ".join(b16[0]) if b16 else ""
    _ptxt = " ".join(p16[0]) if p16 else ""
    rep("batch/project P06-B16 present without script references",
        len(b16) == 1 and len(p16) == 1
        and "b16_r1_register" not in _btxt and "2832" not in _btxt and "B16-R2" not in _btxt
        and "b16_r1_register" not in _ptxt and "2832" not in _ptxt and "B16-R2" not in _ptxt)
    live = byid
    for rel, aid in OVERLAY_PINNED:
        row = live.get(aid)
        blob = open(os.path.join(ROOT, rel), "rb").read()
        rep(f"overlay pin {rel}",
            row is not None and hashlib.sha256(blob).hexdigest() == row[9]
            and str(len(blob)) == row[8])
    print("CHECK-PRESTATE: " + ("CLEAN — production run may proceed" if ok
                                else "NOT CLEAN — fix the FAIL lines above first"))
    sys.exit(0 if ok else 1)


# ------------------------------ drills ---------------------------------------

def _overlay_test_tree(td):
    """Drill tree = git archive of the post-B17 commit + version-pinned shared
    scripts + THIS script. The R1 script arrives with the archive (committed
    at f2b4d9d, unchanged since); its pinned bytes are asserted before
    anything runs."""
    subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                   stdout=open(os.path.join(td, "base.tar"), "wb"))
    subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
    os.remove(os.path.join(td, "base.tar"))
    live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
    for rel, aid in OVERLAY_PINNED:
        row = live[aid]
        blob = open(os.path.join(ROOT, rel), "rb").read()
        if hashlib.sha256(blob).hexdigest() != row[9] or str(len(blob)) != row[8]:
            sys.exit(f"ROLLBACK-TEST FAIL: version pinning: {rel} does not match "
                     f"registry row {aid} (sha256/size)")
        dst = os.path.join(td, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        open(dst, "wb").write(blob)
    base_r1 = open(os.path.join(td, R1_SCRIPT_REL), "rb").read()
    if hashlib.sha256(base_r1).hexdigest() != R1_SHA \
            or str(len(base_r1)) != R1_SIZE:
        sys.exit("ROLLBACK-TEST FAIL: archived p06_b16_r1_register.py is not the "
                 "pinned committed bytes (sha256/size)")
    _ckb = json.load(open(os.path.join(td, CK), encoding="utf-8"))
    if _ckb.get("last_completed_task_id") != CK_PRE_TASK \
            or _ckb.get("last_session_id") != CK_PRE_SESSION:
        sys.exit("ROLLBACK-TEST FAIL: archived checkpoint is not at the "
                 "P06-B17/S-20261130-008 state")
    _arb = read_csv(os.path.join(td, REG))
    if len(_arb) - 1 != PRE_ROWS or _arb[-1][0] != CARRIER:
        sys.exit(f"ROLLBACK-TEST FAIL: archived registry is not the {PRE_ROWS}-row "
                 f"{CARRIER}-tail pre-state")
    blob = open(os.path.abspath(__file__), "rb").read()
    dst = os.path.join(td, SCRIPT_REL)
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    open(dst, "wb").write(blob)


def _tree_state(td):
    """Full relative-path -> bytes map of a drill tree (the zero-other-changes
    baseline and the post-run walk both use it). Python-transient bytecode
    (__pycache__/, *.pyc — gitignored) is excluded: it is an interpreter
    artifact of RUNNING the script, not a repo-file change."""
    out = {}
    for dirpath, _dirnames, filenames in os.walk(td):
        if "__pycache__" in dirpath.split(os.sep):
            continue
        for fn in filenames:
            if fn.endswith(".pyc"):
                continue
            p = os.path.join(dirpath, fn)
            out[os.path.relpath(p, td)] = open(p, "rb").read()
    return out


def _assert_zero_other_changes(td, base):
    """Every file outside TOUCHED byte-identical to the archived baseline; no
    file added or removed anywhere (the instruction's zero-other-changes
    assertion, tree-wide)."""
    now = _tree_state(td)
    base_keys = set(base)
    now_keys = set(now)
    touched = set(TOUCHED) | {SCRIPT_REL}
    added = sorted(now_keys - base_keys)
    removed = sorted(base_keys - now_keys)
    assert not added, f"ZERO-OTHER-CHANGES FAIL: new files appeared: {added[:5]}"
    assert not removed, f"ZERO-OTHER-CHANGES FAIL: files removed: {removed[:5]}"
    changed = [k for k in base_keys - touched
               if now[k] != base[k]]
    assert not changed, f"ZERO-OTHER-CHANGES FAIL: untouched files modified: {changed[:5]}"


def _write_csv(path, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)


def _assert_untouched(td, pre):
    for x in TOUCHED:
        now = open(os.path.join(td, x), "rb").read()
        assert now == pre[x], f"TOUCHED file modified: {x}"


def _run_in_tree(td, T, *extra):
    return subprocess.run([sys.executable, "-I", "-B", os.path.join(td, SCRIPT_REL), T,
                           "--root", td, *extra], capture_output=True, text=True, cwd=td)


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p06b16r2refusal-")
    try:
        def _seed_row(path, rows_new):
            _write_csv(path, rows_new)

        # scenario a: pre-existing ART-P06-2832 carrier -> ONE-SHOT GUARD
        _overlay_test_tree(td)
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        rows.append([NEW_ART] + ["seed"] * 15)
        _seed_row(regp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-a FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr, \
            f"REFUSAL-a FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario b: pre-existing ART-P06-2833 self row -> ONE-SHOT GUARD
        _overlay_test_tree(td)
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        rows.append([SELF_ART] + ["seed"] * 15)
        _seed_row(regp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-b FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr, \
            f"REFUSAL-b FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario c: checkpoint already at P06-B16-R2 -> ONE-SHOT GUARD
        _overlay_test_tree(td)
        ckp = os.path.join(td, CK)
        _ck = json.load(open(ckp, encoding="utf-8"))
        _ck["last_completed_task_id"] = TASK
        open(ckp, "w", encoding="utf-8").write(
            json.dumps(_ck, ensure_ascii=False, indent=2) + "\n")
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-c FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr, \
            f"REFUSAL-c FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario d: 036 already v51 -> ONE-SHOT GUARD
        _overlay_test_tree(td)
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        for r_ in rows[1:]:
            if r_[0] == "ART-P06-036":
                r_[10] = SNAP_VER_POST
        _seed_row(regp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-d FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr, \
            f"REFUSAL-d FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario e: checkpoint drifted off the P06-B17 state -> PRECONDITION
        _overlay_test_tree(td)
        ckp = os.path.join(td, CK)
        _ck = json.load(open(ckp, encoding="utf-8"))
        _ck["last_session_id"] = "S-99999999-999"
        open(ckp, "w", encoding="utf-8").write(
            json.dumps(_ck, ensure_ascii=False, indent=2) + "\n")
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-e FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRECONDITION REFUSAL" in r.stderr, \
            f"REFUSAL-e FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario f: R1 script bytes tampered on disk -> PRECONDITION (pin)
        _overlay_test_tree(td)
        r1p = os.path.join(td, R1_SCRIPT_REL)
        open(r1p, "ab").write(b"\n")
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-f FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRECONDITION REFUSAL" in r.stderr, \
            f"REFUSAL-f FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario g: VAL-P06-002 already followed -> PRECONDITION
        _overlay_test_tree(td)
        vrp = os.path.join(td, VR)
        rows = read_csv(vrp)
        for r_ in rows[1:]:
            if r_[0] == VAL002:
                r_[14] = "2026-11-30T09:00:00Z"
                r_[15] += VAL002_FOLLOW
        _seed_row(vrp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-g FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRECONDITION REFUSAL" in r.stderr, \
            f"REFUSAL-g FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        print("REFUSAL-TEST PASS: pre-seeded ART-P06-2832 / ART-P06-2833 / R2 "
              "checkpoint task pointer / 036 v51 -> ONE-SHOT GUARD refusal; "
              "checkpoint drifted off the P06-B17 state -> PRECONDITION REFUSAL; "
              "R1 script bytes tampered on disk -> PRECONDITION REFUSAL (pin "
              "mismatch); VAL-P06-002 already followed -> PRECONDITION REFUSAL "
              "(marker present); all seven runs left every TOUCHED file "
              "byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def _norm_tree_bytes(blob, tree):
    return blob.replace(tree.encode(), b"<TREE>")


def _reg_036_invariant_equal(ta, tb, tree_a, tree_b):
    """Registry comparison across trees: rows must match row-by-row except the
    ART-P06-036 row's size/sha columns (8/9), which embed the snapshot file
    bytes and differ only by the root_used path length."""
    ra = list(csv.reader(_norm_tree_bytes(ta, tree_a).decode().splitlines()))
    rb = list(csv.reader(_norm_tree_bytes(tb, tree_b).decode().splitlines()))
    assert len(ra) == len(rb), f"registry row count differs: {len(ra)} vs {len(rb)}"
    for i, (xa, xb) in enumerate(zip(ra, rb)):
        if xa == xb:
            continue
        assert xa[0] == "ART-P06-036" and xb[0] == "ART-P06-036", \
            f"registry row {i} differs (id={xa[0]})"
        assert len(xa) == len(xb) == 16
        for j in range(16):
            if j in (8, 9):
                continue
            assert xa[j] == xb[j], \
                f"registry 036 row col{j}: {xa[j]!r} vs {xb[j]!r}"


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p06b16r2rollback-a-")
    prod_ran = None
    td_b = None
    try:
        live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
        row = live.get(SELF_ART)
        prod_ran = (row is not None
                    and row[6] == SCRIPT_REL
                    and hashlib.sha256(open(os.path.abspath(__file__), "rb").read())
                    .hexdigest() == row[9])
        if not prod_ran:
            # pre-production: production-tree equality is impossible (the R2 is
            # not registered yet) — assert determinism across two independent
            # drill trees instead, and say so in the PASS line
            td_b = tempfile.mkdtemp(prefix="p06b16r2rollback-b-")
        _overlay_test_tree(td)
        base = _tree_state(td)
        base_counts = {x: len(base[x].splitlines()) for x in (REG, SH, VR)}
        # file line counts are header-inclusive: the DATA-row count must be PRE_ROWS
        _base_reg_rows = len(list(csv.reader(base[REG].decode("utf-8").splitlines()))) - 1
        assert _base_reg_rows == PRE_ROWS, (_base_reg_rows, PRE_ROWS)
        # round 1: injected final-gate failure -> byte-level rollback
        r1 = _run_in_tree(td, T, "--inject-final-gate")
        assert r1.returncode != 0, "ROLLBACK-TEST FAIL: injected run exited 0"
        _assert_untouched(td, base)
        _assert_zero_other_changes(td, base)
        for x, n in base_counts.items():
            assert len(open(os.path.join(td, x), "rb").read().splitlines()) == n, \
                f"ROLLBACK-TEST FAIL: row count changed: {x}"
        # round 2: clean retry -> success; the tree's own post-state --verify
        # must PASS (bare validator + 2911-row snapshot assertions inside —
        # this catches a missed Phase transform that determinism alone cannot)
        r2 = _run_in_tree(td, T)
        assert r2.returncode == 0, f"ROLLBACK-TEST FAIL: retry failed: {r2.stderr[-600:]}"
        _snapj = json.load(open(os.path.join(td, SNAP), encoding="utf-8"))
        assert _snapj.get("rows_total") == FINAL_ROWS and _snapj.get("result") == "PASS", \
            f"ROLLBACK-TEST FAIL: snapshot rows {(_snapj.get('rows_total'), _snapj.get('result'))}"
        rv = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL),
                             "--root", td, "--verify"],
                            capture_output=True, text=True, cwd=td)
        assert rv.returncode == 0, \
            f"ROLLBACK-TEST FAIL: in-tree --verify failed: {rv.stderr[-600:]}"
        # tree-wide zero-other-changes: everything outside TOUCHED == archive base
        _assert_zero_other_changes(td, base)
        if prod_ran:
            for rel in TOUCHED:
                prod = open(os.path.join(ROOT, rel), "rb").read()
                test = open(os.path.join(td, rel), "rb").read()
                if rel == SNAP:
                    pj = json.loads(prod)
                    tj = json.loads(test)
                    pj.pop("root_used", None)
                    tj.pop("root_used", None)
                    assert pj == tj, f"ROLLBACK-TEST FAIL: snapshot diff: {rel}"
                    continue
                if rel == REG:
                    _reg_036_invariant_equal(test, prod, td, ROOT)
                    continue
                if test != prod:
                    test2 = test.replace(td.encode(), ROOT.encode())
                    assert test2 == prod, \
                        f"ROLLBACK-TEST FAIL: changeset differs from production: {rel}"
        else:
            _overlay_test_tree(td_b)
            r2b = _run_in_tree(td_b, T)
            assert r2b.returncode == 0, \
                f"ROLLBACK-TEST FAIL: determinism tree run failed: {r2b.stderr[-600:]}"
            for rel in TOUCHED:
                ta = open(os.path.join(td, rel), "rb").read()
                tb = open(os.path.join(td_b, rel), "rb").read()
                if rel == SNAP:
                    aj = json.loads(ta)
                    bj = json.loads(tb)
                    aj.pop("root_used", None)
                    bj.pop("root_used", None)
                    assert aj == bj, f"ROLLBACK-TEST FAIL: snapshot determinism diff: {rel}"
                    continue
                if rel == REG:
                    _reg_036_invariant_equal(ta, tb, td, td_b)
                    continue
                if ta != tb:
                    ta2 = _norm_tree_bytes(ta, td)
                    tb2 = _norm_tree_bytes(tb, td_b)
                    assert ta2 == tb2, f"ROLLBACK-TEST FAIL: determinism diff: {rel}"
        # round 3: one-shot guard rerun refusal
        r3 = _run_in_tree(td, T)
        assert r3.returncode != 0, "RERUN-TEST FAIL: rerun exited 0"
        assert "ONE-SHOT GUARD" in r3.stderr, \
            f"RERUN-TEST FAIL: guard message missing ({r3.stderr[-400:]})"
        if prod_ran:
            print("ROLLBACK-TEST PASS: injected final-gate failure rolled back every TOUCHED "
                  "file byte-identically and preserved row counts; clean retry succeeded with "
                  "the tree's own post-state --verify PASS (bare validator + 2911-row snapshot "
                  "assertions) and the tree-wide zero-other-changes assertion (every file "
                  "outside TOUCHED byte-identical to the archived base, no new/removed files); "
                  "changeset byte-equal to the production tree (root_used/path normalization "
                  "only); third run refused by the one-shot guard")
        else:
            print("ROLLBACK-TEST PASS (PRE-PRODUCTION MODE): injected final-gate failure "
                  "rolled back every TOUCHED file byte-identically and preserved row counts; "
                  "clean runs succeeded in two independent drill trees with byte-identical "
                  "changesets, in-tree post-state --verify PASS in tree A (bare validator + "
                  "2911-row snapshot assertions) and the tree-wide zero-other-changes "
                  "assertion in both trees (determinism proxy — production-tree equality "
                  "deferred until the R2 is registered; root/path normalization only; "
                  "includes the 2832/2833/036-v51 registry rows and the snapshot); third "
                  "run refused by the one-shot guard")
    finally:
        shutil.rmtree(td, ignore_errors=True)
        if td_b is not None:
            shutil.rmtree(td_b, ignore_errors=True)


# ---------------------------------- main ------------------------------------

def main():
    global ROOT
    args = sys.argv[1:]
    if "--self-test" in args:
        run_self_test()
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
    ar0 = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar0, 16, "artifact_registry(pre)")
    reg_byid = {r[0]: r for r in ar0[1:]}

    if "--verify" in args:
        run_verify()
        return
    if "--check-prestate" in args:
        run_check_prestate()
        return

    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit("usage: p06_b16_r2_register.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert iso_ok(T), T
    TODAY = T[:10]

    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    if "--test-rollback" in args:
        run_test_rollback(T)
        return
    inject_gate = "--inject-final-gate" in args

    # ---- ONE-SHOT pre-flight: record classes + markers, BEFORE any write ----
    _hits = []
    if any(r and r[0] == NEW_ART for r in ar0[1:]):
        _hits.append(f"artifact_registry: {NEW_ART}")
    if any(r and r[0] == SELF_ART for r in ar0[1:]):
        _hits.append(f"artifact_registry: {SELF_ART}")
    _r036 = reg_byid.get("ART-P06-036")
    if _r036 is not None and _r036[10] == SNAP_VER_POST:
        _hits.append(f"artifact_registry: 036 already {SNAP_VER_POST}")
    if any(r and r[0] == SESSION for r in read_csv(f"{ROOT}/{SH}")[1:]):
        _hits.append(f"session_history: {SESSION}")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if _ck0.get("last_completed_task_id") == TASK:
        _hits.append(f"checkpoint: last_completed_task_id already {TASK}")
    if CK_R2_MARK in _ck0.get("notes", "") or MF_R2_MARK in _mf0.get("notes", ""):
        _hits.append("checkpoint/manifest: P06-B16-R2 paragraph already present")
    # precondition surfaces are deliberately NOT guard classes: a half-applied
    # state (follow marker without the registry row etc.) is caught by the
    # precondition layer below, which pins every pre-state value
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: continue exactly from the P06-B17 state ----
    if _ck0.get("last_completed_task_id") != CK_PRE_TASK \
            or _ck0.get("current_batch_id") != CK_PRE_TASK \
            or _ck0.get("last_session_id") != CK_PRE_SESSION \
            or _ck0.get("current_module_id") != CK_PRE_MODULE:
        sys.exit(f"PRECONDITION REFUSAL: checkpoint not at the P06-B17 state "
                 f"(last={_ck0.get('last_completed_task_id')}, "
                 f"batch={_ck0.get('current_batch_id')}, "
                 f"session={_ck0.get('last_session_id')}, "
                 f"module={_ck0.get('current_module_id')})")
    if _ck0.get("pending_task_ids") != [] or _ck0.get("open_issue_ids") != OPEN_ISSUES:
        sys.exit(f"PRECONDITION REFUSAL: pending/open drifted "
                 f"(pending={_ck0.get('pending_task_ids')}, "
                 f"open={_ck0.get('open_issue_ids')})")
    if _ck0.get("next_session_plan") != NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint next_session_plan drifted")
    if _r036 is None or _r036[10] != SNAP_VER_PRE:
        sys.exit(f"PRECONDITION REFUSAL: 036 snapshot version "
                 f"{_r036 and _r036[10]} != {SNAP_VER_PRE}")
    if len(ar0) - 1 != PRE_ROWS or ar0[-1][0] != CARRIER:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={ar0[-1][0]}; expected "
                 f"{PRE_ROWS} / {CARRIER})")
    if NEW_ART in reg_byid:
        sys.exit(f"PRECONDITION REFUSAL: {NEW_ART} not free")
    if SELF_ART in reg_byid:
        sys.exit(f"PRECONDITION REFUSAL: {SELF_ART} not free")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}"))
    if _snap0.get("rows_total") != PRE_ROWS or _snap0.get("result") != "PASS" \
            or _snap0.get("drift") != [] or _snap0.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: VAL-P06-002 snapshot state drifted "
                 f"(rows_total={_snap0.get('rows_total')}, result={_snap0.get('result')}; "
                 f"expected v{SNAP_VER_PRE} {PRE_ROWS}-row 0-drift PASS)")
    if _snap0.get("executed_at") != _r036[11]:
        sys.exit(f"PRECONDITION REFUSAL: snapshot executed_at "
                 f"{_snap0.get('executed_at')!r} != 036 created_at {_r036[11]!r} "
                 f"(coupled state broken)")
    for rel, aid in OVERLAY_PINNED:
        row = reg_byid.get(aid)
        blob = open(os.path.join(ROOT, rel), "rb").read()
        if row is None or hashlib.sha256(blob).hexdigest() != row[9] \
                or str(len(blob)) != row[8]:
            sys.exit(f"PRECONDITION REFUSAL: shared script {rel} does not match "
                     f"registry row {aid}")
    # the R1 script: disk bytes == the pinned git-committed value (the pin was
    # verified against `git show HEAD:` at build time; the drill tree asserts
    # the archived copy separately)
    _r1p = os.path.join(ROOT, R1_SCRIPT_REL)
    if not os.path.exists(_r1p):
        sys.exit(f"PRECONDITION REFUSAL: {R1_SCRIPT_REL} missing on disk")
    if sha256(_r1p) != R1_SHA or str(os.path.getsize(_r1p)) != R1_SIZE:
        sys.exit(f"PRECONDITION REFUSAL: {R1_SCRIPT_REL} disk bytes drifted from "
                 f"the pinned committed registration value "
                 f"({sha256(_r1p)[:12]}.../{os.path.getsize(_r1p)}B != "
                 f"{R1_SHA[:12]}.../{R1_SIZE}B)")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _v2 = [r for r in _vr0[1:] if r[0] == VAL002]
    if len(_v2) != 1 or _v2[0][14] != VAL002_PRE_TS or VAL002_FOLLOW in _v2[0][15]:
        sys.exit(f"PRECONDITION REFUSAL: {VAL002} not at the pinned v50 pre-state "
                 f"(rows={len(_v2)}, executed_at={_v2 and _v2[0][14]!r}, "
                 f"marker={'present' if _v2 and VAL002_FOLLOW in _v2[0][15] else 'absent'})")
    if _snap0.get("executed_at") != _v2[0][14]:
        sys.exit(f"PRECONDITION REFUSAL: {VAL002} executed_at "
                 f"{_v2[0][14]!r} != snapshot executed_at {_snap0.get('executed_at')!r} "
                 f"(ISSUE-P06-024 coupled state broken)")
    _p3 = [r for r in _vr0[1:] if r[0] == VR_VAL03]
    if len(_p3) != 1 or _p3[0][14] != VR_VAL03_TS:
        sys.exit(f"PRECONDITION REFUSAL: {VR_VAL03} rows {len(_p3)} / executed_at "
                 f"{_p3 and _p3[0][14]!r} drifted (expected single row @{VR_VAL03_TS})")
    _it0 = read_csv(f"{ROOT}/{IT}")
    assert_cols(_it0, 17, "issue_tracker(pre)")
    if len(_it0) - 1 != 100 or _it0[-1][0] != "ISSUE-P06-058":
        sys.exit(f"PRECONDITION REFUSAL: issue_tracker state drifted "
                 f"(rows={len(_it0) - 1}, tail={_it0[-1][0]}; expected 100 / ISSUE-P06-058)")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if _sh0[-1][0] != CK_PRE_SESSION:
        sys.exit(f"PRECONDITION REFUSAL: session_history tail {_sh0[-1][0]} != "
                 f"{CK_PRE_SESSION}")
    _bt0 = read_csv(f"{ROOT}/{BT}")
    assert_cols(_bt0, 16, "batch_tasks(pre)")
    _pt0 = read_csv(f"{ROOT}/{PT}")
    assert_cols(_pt0, 15, "project_tasks(pre)")
    _b16 = [r for r in _bt0[1:] if r and r[0] == BATCH]
    _p16 = [r for r in _pt0[1:] if r and r[0] == BATCH]
    _btxt = " ".join(_b16[0]) if _b16 else ""
    _ptxt = " ".join(_p16[0]) if _p16 else ""
    if len(_b16) != 1 or len(_p16) != 1:
        sys.exit(f"PRECONDITION REFUSAL: batch/project P06-{BATCH} rows missing "
                 f"(batch={len(_b16)}, project={len(_p16)})")
    if "b16_r1_register" in _btxt or "2832" in _btxt or "B16-R2" in _btxt \
            or "b16_r1_register" in _ptxt or "2832" in _ptxt or "B16-R2" in _ptxt:
        sys.exit("PRECONDITION REFUSAL: batch/project_tasks now reference the "
                 "B16-R1 script or the R2 — the zero-touch decision must be "
                 "re-examined before this run proceeds")

    # ================= Phase 1: read-only build =================
    r1_blob = open(_r1p, "rb").read()  # precondition re-read: pin-checked inside
    row2832 = _script_row(NEW_ART, TASK, BATCH, R1_SCRIPT_REL, r1_blob, T,
                          R1_DESC, want_sha=R1_SHA, want_size=R1_SIZE)
    _assert_row_convention(row2832, NEW_ART)
    self_blob = open(os.path.abspath(__file__), "rb").read()
    row2833 = _script_row(SELF_ART, TASK, BATCH, SCRIPT_REL, self_blob, T, SELF_DESC)
    _assert_row_convention(row2833, SELF_ART)

    # ---- validation_results: VAL-P06-002 follows the v51 snapshot (ruling 2) ----
    new_vr = _follow_val002(_vr0, T, "validation_results")
    _v2new = [r for r in new_vr[1:] if r[0] == VAL002][0]
    _v2old = [r for r in _vr0[1:] if r[0] == VAL002][0]
    assert _v2new[:14] == _v2old[:14] and _v2new[14] == T \
        and _v2new[15] == _v2old[15] + VAL002_FOLLOW
    assert [r for r in new_vr[1:] if r[0] != VAL002] == \
        [r for r in _vr0[1:] if r[0] != VAL002], "non-target VR rows changed"

    # ---- session_history S-20261130-009 (14-col constructor) ----
    new_sh = [row[:] for row in _sh0]
    new_sh.append([SESSION, TODAY,
                   "P06-B16-R2 补登记整改：外审 B16-R1 闭环条件——p06_b16_r1_register.py 入册 "
                   "ART-P06-2832+本脚本自登记 ART-P06-2833+快照 v51（AGENTS §11）",
                   "P06", BATCH + ";P06-B16-R2",
                   "零函数触碰（纯登记面整改：2832/2833 两行+036 v51；2439 惯例自登记避免复发 "
                   "B16-R1 缺口）",
                   "外审条件原文摘要（GitHub 静态审核，HEAD f2b4d9d）：B16-R1 有条件通过的闭环条件="
                   "补登记——p06_b16_r1_register.py 是 B16-R1 新增并已提交的自动化脚本，但当时按"
                   "「零产物批次」设计未登记为 ART 产物，违反 AGENTS §11「每个离线产物必须登记」；"
                   "B15-R1 的整改脚本已登记（ART-P06-2439 先例）；要求补登记并同步验证快照。主会话"
                   "裁决：补登记（无例外依据），并采纳实施会话三项提议：R2 脚本同轮自登记（registry "
                   "增长即沿 2439 惯例，避免复发 B16-R1 缺口）+VAL-P06-002 跟随 v51+"
                   "current_module_id=MOD-038（沿 B16-R1 先例）。本 R2 一次事务：①ART-P06-2832 "
                   "补登 p06_b16_r1_register.py（REMEDIATION_SCRIPT/PYTHON/v1，sha/size 磁盘实算"
                   "且==git 已提交版本，描述注明「B16-R1 整改载体，B16-R2 按 AGENTS §11 补登记"
                   "（外审条件）」，行格式与 2439/2831 惯例逐列对齐）；②ART-P06-2833 自登记本脚本；"
                   "③036 快照 v50→v51（2911 行 0 drift，生成经 p06_txn.snapshot_gate 全字段校验）；"
                   "④VAL-P06-002 executed_at=锚点+随记「executed_at 跟随 v51 快照（B16-R2）」"
                   "（其余列零触碰，ISSUE-P06-024 单行跟随策略）；⑤checkpoint 任务指针 "
                   "P06-B16-R2/S-20261130-009+current_module_id=MOD-038+notes R2 段+"
                   "next_session_plan 保持现值；⑥session_history 本行；⑦manifest notes B16-R2 段。"
                   "batch_tasks/project_tasks 实查无 B16-R1 脚本引用→两表零触碰；"
                   "function_progress/module_tasks/evidence_registry 零触碰；分析事实与逐函数"
                   "报告零触碰；既有 ISSUE-P06-050/051/052/055/056/057/058 保持 OPEN。外审范围"
                   "声明照录：GitHub 静态审核：未本地重跑验证器、未逐函数复核 ELF。",
                   f"{SCRIPT_REL};{REG}（ART-P06-2832 补登行+ART-P06-2833 自登记行）;{SNAP}（036 v51）",
                   "0", "0",
                   "本批零新增 issue；既有 ISSUE-P06-050/051/052/055/056/057/058 保持 OPEN",
                   f"{ROOT}/tracking/session/session_checkpoint.json",
                   NEXT_PLAN,
                   "复现命令：python3 automation/scripts/p06_b16_r2_register.py --self-test、"
                   "--verify、--check-prestate 与 --test-no-post-envelope-exit（应 PASS）；"
                   "--test-refusal 与 --test-rollback（隔离树，依赖 git 历史 "
                   + BASE_COMMIT[:7] + "，应 PASS）；python3 automation/validators/"
                   "p06_validate_registry.py（应 PASS 2911 行）；2832 行 sha 复算：sha256sum "
                   "automation/scripts/p06_b16_r1_register.py（==e40773d4…==git show HEAD "
                   "同路径）；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"])
    assert_cols(new_sh, 14, "session_history(new)")

    # ---- checkpoint: task pointers + module (ruling 3) + R2 notes paragraph ----
    new_ck = json.loads(json.dumps(_ck0))
    new_ck["current_module_id"] = CK_MODULE_POST
    new_ck["current_batch_id"] = TASK
    new_ck["last_session_id"] = SESSION
    new_ck["last_completed_task_id"] = TASK
    new_ck["last_checkpoint_time"] = T
    new_ck["notes"] = (_ck0.get("notes", "") +
     f" P06-B16-R2（{SESSION}，{TODAY}）：外审 B16-R1 有条件通过→条件闭环。外审（GitHub 静态审核，"
     f"HEAD f2b4d9d）指出：B16-R1 新增并已提交的 automation/scripts/p06_b16_r1_register.py 当时按"
     f"「零产物批次」设计未登记为 ART 产物，违反 AGENTS §11「每个离线产物必须登记」（B15-R1 整改脚本 "
     f"ART-P06-2439 先例）；要求补登记并同步验证快照；主会话裁决补登记（无例外依据），并采纳实施会话"
     f"三项提议：R2 脚本同轮自登记（registry 增长即沿 2439 惯例，避免复发 B16-R1 缺口）、"
     f"VAL-P06-002 跟随 v51、current_module_id=MOD-038（沿 B16-R1 先例）。本 R2 一次事务："
     f"ART-P06-2832 补登该脚本（REMEDIATION_SCRIPT，sha/size 实算==git 已提交版本 e40773d4…"
     f"59479B）+ART-P06-2833（本 R2 脚本）+036 快照 v50→v51（2911 行 0 drift）+VAL-P06-002 "
     f"executed_at 跟随 v51=锚点（ISSUE-P06-024 单行跟随策略）。零其他变化：batch_tasks/"
     f"project_tasks 实查无 B16-R1 脚本引用→零触碰；function_progress/module_tasks/"
     f"evidence_registry 零触碰；分析事实与逐函数报告零触碰；既有 ISSUE-P06-050/051/052/055/"
     f"056/057/058 保持 OPEN。外审范围声明照录：GitHub 静态审核：未本地重跑验证器、未逐函数复核 ELF。")

    # ---- manifest: B16-R2 paragraph ----
    new_mf = json.loads(json.dumps(_mf0))
    new_mf["notes"] = (new_mf.get("notes", "") +
     f" P06-B16-R2 ({SESSION}, {TODAY}): the external review of B16-R1 (GitHub static "
     f"review at HEAD f2b4d9d) flagged that p06_b16_r1_register.py - added and committed "
     f"by B16-R1 under the zero-artifact-batch design - was never registered as an ART "
     f"artifact, violating AGENTS §11 (every offline artifact must be registered; "
     f"precedent ART-P06-2439, the B15-R1 remediation script). Team-lead ruling: register "
     f"it (no exemption applies); this R2 script registers itself in the same run "
     f"(registry grows -> the 2439 convention applies, avoiding a recurrence of the exact "
     f"B16-R1 gap). One transaction: ART-P06-2832 registers the R1 script retroactively "
     f"(REMEDIATION_SCRIPT, sha256/size recomputed and asserted == the git-committed "
     f"bytes e40773d4.../59479B), ART-P06-2833 is this R2 script; 036 snapshot v50 -> v51 "
     f"(2911 rows, 0 drift); VAL-P06-002 executed_at follows the v51 snapshot = the "
     f"anchor (ISSUE-P06-024 single-row-follow policy); checkpoint task pointers move to "
     f"P06-B16-R2/{SESSION} with current_module_id=MOD-038 (B16-R1 precedent). Zero "
     f"other changes: batch_tasks/project_tasks checked - neither references the B16-R1 "
     f"script, untouched; function_progress/module_tasks/evidence_registry untouched; "
     f"analysis facts and per-function reports untouched; open issues "
     f"050/051/052/055/056/057/058 kept. Review-scope declaration quoted: GitHub static "
     f"review: validators NOT re-executed locally, no per-function ELF re-review.")

    # ============ Transaction: phases + final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: registry (+2832/+2833) -> snapshot gate ----
        new_ar = [row[:] for row in ar0]
        new_ar.append(row2832)
        new_ar.append(row2833)
        assert len(new_ar) - 1 == FINAL_ROWS, (len(new_ar) - 1, FINAL_ROWS)
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(snapshot-stage)")
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, FINAL_ROWS, T)

        # ---- Phase 3: VR follow + session_history + checkpoint + manifest ----
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/{CK}",
                             json.dumps(new_ck, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/{MF}",
                             json.dumps(new_mf, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")

        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r36 = new_ar[byid2["ART-P06-036"]]
        assert r36[10] == SNAP_VER_PRE, r36[10]
        r36[8] = str(os.path.getsize(snap_path))
        r36[9] = sha256(snap_path)
        r36[10] = SNAP_VER_POST
        r36[11] = T
        r36[12] = SESSION
        r36[13] = SNAP51_DESC
        r36[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate_rc = 1  # test-only injection (identical production code path)
        if not inject_gate:
            gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                                  capture_output=True, text=True)
            gate_rc = gate.returncode
            if gate_rc != 0:
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b16r2gate-"), "gate.json")
                subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                                "--json-out", _dbg], capture_output=True, text=True)
                _det = ""
                try:
                    _j = json.load(open(_dbg, encoding="utf-8"))
                    _det = "\ndrift detail: " + json.dumps(_j.get("drift"))[:1600]
                except Exception:
                    pass
                sys.exit(f"FATAL: final gate failed (rc={gate_rc}); rolling back all files\n"
                         f"gate stdout: {gate.stdout[-400:]}{_det}\ngate stderr: {gate.stderr[-400:]}")
        if inject_gate:
            sys.exit("FATAL: final gate failure injected by --inject-final-gate (test mode); "
                     "rolling back all files")
    except BaseException:
        p06_txn.rollback(states)
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY (no validator invocation allowed
    # here — structurally asserted by --test-no-post-envelope-exit)
    print(f"OK P06-B16-R2 records written with anchor {T} (session {SESSION})")
    print(f"  {NEW_ART}: {R1_SCRIPT_REL} retroactively registered (B16-R1 review "
          f"condition, AGENTS §11; sha/size == the pinned committed bytes "
          f"{R1_SHA[:12]}.../{R1_SIZE}B)")
    print(f"  {SELF_ART}: THIS script self-registered (2439 convention, ruling 1)")
    print(f"  036 snapshot v{SNAP_VER_PRE} -> v{SNAP_VER_POST} ({FINAL_ROWS} rows, "
          f"gate-validated 0 drift); {VAL002} executed_at follows the v{SNAP_VER_POST} "
          f"snapshot (= anchor) with the follow marker (ruling 2); VAL-P03-002 "
          f"untouched at @{VR_VAL03_TS}")
    print(f"  checkpoint P06-B16-R2/{SESSION} module {CK_MODULE_POST} (ruling 3); "
          f"next_session_plan unchanged; open issues 050/051/052/055/056/057/058 "
          f"kept; session_history {SESSION}; manifest R2 paragraph; batch/project "
          f"zero-touch (no script references)")


if __name__ == "__main__":
    main()
