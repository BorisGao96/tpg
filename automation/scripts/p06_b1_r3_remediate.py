#!/usr/bin/env python3
"""P06-B1-R3 remediation: validator portability (audit S-20261126-008).

ONE-SHOT (v3, audit R5): this script already executed in S-20261126-008;
a complete pre-flight guard aborts on re-run or partial-interrupt retry.
Run with --self-test for negative tests (implemented since v3 — the v2
docstring promised them while the implementation lived only in the R4
script; that mismatch is recorded in ISSUE-P06-013).

Findings: p06_validate_registry.py hardcoded ROOT=/home/bas/Projects/tpg
(audit P2) — fixed to Path(__file__).resolve().parents[2] + --root override.
The clean-checkout portability test additionally exposed ART-P04-001
(ghidra_headless_smoke.log, registered since P04/S-20261125-003) never
committed to git — blocked by the global *.log gitignore rule; worktree-only
file. Same class as R1's P1. Fixed via gitignore exception + tracking.
All record times anchored to argv[1] (= pinned commit time).
"""
import csv, hashlib, json, os, subprocess, sys

ROOT = "/home/bas/Projects/tpg"
SID = "S-20261126-008"
TASK = "P06-B1-R3"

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

# --self-test (v4, audit R6-P1): calls the PRODUCTION assert_cols (single
# definition since v4 — a duplicate shadowing def was removed), catching the
# SystemExit it raises on violation; includes positive cases that must pass.
if "--self-test" in sys.argv:
    _bad9 = ["ISSUE-X", "T", "t", "d", "P1", "LOW", "s", "r", "a"]
    assert len(_bad9) == 9
    try:
        assert_cols([["h"] * 17, _bad9], 17, "selftest-negative-9col-issue")
        sys.exit("SELF-TEST FAIL: 9-column issue row accepted")
    except SystemExit as e:
        if "col mismatch" not in str(e):
            raise
    _bad13 = ["S-X", "2026-01-01", "g", "P06", "b", "f", "w", "a", "0", "0", "i", "c", "n"]
    assert len(_bad13) == 13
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
    sys.exit(0)

# ONE-SHOT GUARD (v4, audit R6-P2): complete pre-flight BEFORE any writes —
# checks ALL FOUR record classes this script would create, so neither full
# re-runs nor partial-interrupt retries can double-append.
_gh = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
_rg = read_csv(f"{ROOT}/tracking/csv/artifact_registry.csv")
_pt = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
_sh = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
_hit = []
if any(r and r[0] in ("ISSUE-P06-009", "ISSUE-P06-010") for r in _gh[1:]):
    _hit.append("issue_tracker: ISSUE-P06-009/010")
if any(r and r[0] == "ART-P06-038" for r in _rg[1:]):
    _hit.append("artifact_registry: ART-P06-038")
if any(r and r[0] == "P06-B1-R3" for r in _pt[1:]):
    _hit.append("project_tasks: P06-B1-R3")
if any(r and r[0] == "S-20261126-008" for r in _sh[1:]):
    _hit.append("session_history: S-20261126-008")
if _hit:
    sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
             + "; ".join(_hit) + "; refusing to re-run")

T = sys.argv[1]
assert T.endswith("Z") and len(T) == 20, T
# sanity: the smoke log's disk sha must equal its registration (registration
# itself is fine — the defect is that git never carried the file)
reg_rows = read_csv(f"{ROOT}/tracking/csv/artifact_registry.csv")
assert_cols(reg_rows, 16, "artifact_registry")
r001 = [r for r in reg_rows[1:] if r[0] == "ART-P04-001"][0]
disk = sha256(f"{ROOT}/{r001[6]}")
assert disk == r001[9] and r001[8] == str(os.path.getsize(f"{ROOT}/{r001[6]}")), "ART-P04-001 disk drift?"

# ---------- 1. ART-P06-035 v2 (portable validator) ----------
byid = {r[0]: i for i, r in enumerate(reg_rows)}
i = byid["ART-P06-035"]
p = f"{ROOT}/{reg_rows[i][6]}"
reg_rows[i][8] = str(os.path.getsize(p))
reg_rows[i][9] = sha256(p)
reg_rows[i][10] = "2"
reg_rows[i][15] = (reg_rows[i][15] + ";" if reg_rows[i][15] else "") + \
    "v2: 仓库根目录改为脚本自身路径推导（parents[2]）+ --root 覆盖；异路径检出副本实跑验证（ISSUE-P06-009）；S-20261126-008"

# register this remediation script
new = ["ART-P06-038", TASK, "P06-B1", "", "MOD-013", "REMEDIATION_SCRIPT",
       "automation/scripts/p06_b1_r3_remediate.py", "PYTHON",
       str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b1_r3_remediate.py")),
       sha256(f"{ROOT}/automation/scripts/p06_b1_r3_remediate.py"),
       "1", T, SID, "P06-B1-R3 整改登记脚本（035 v2+gitignore 例外+010/009 issue+常态验证器复跑登记）", "VERIFIED", "ART-P06-035"]
reg_rows.append(new)
write_csv(f"{ROOT}/tracking/csv/artifact_registry.csv", reg_rows)

# ---------- 2. issues ----------

def full_issue(iid, itype, title, desc, pri, sev, sol, res, arts, t, sid):
    return [iid, itype, title, desc, "", "MOD-013", pri, sev, "CLOSED", sid, "",
            sol, res, arts, t, t, t]

it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
assert_cols(it, 17, "issue_tracker")
it.append(full_issue("ISSUE-P06-009", "VALIDATOR_DEFECT", "p06_validate_registry.py 仓库根目录写死（可移植性缺陷）", "VAL-P06-001 验证器 ROOT='/home/bas/Projects/tpg' 硬编码：克隆到其他路径即无法运行，登记的独立验证器不构成可在任意检出位置复现的工具（外部复审 R3 发现）", "P2_MEDIUM", "MEDIUM", "根目录改为脚本自身路径推导（Path(__file__).resolve().parents[2]）并提供 --root 覆盖；在异目录临时检出副本中实际运行验证；更新验证记录与产物登记", "已整改：v2 修复落地；(1) 异 CWD --root 指向工作区实跑 PASS；(2) git archive 干净检出副本实跑——首跑抓出 ART-P04-001 未入库（ISSUE-P06-010），修复后干净副本复跑 PASS（结果与本提交同树，命令：git archive HEAD | tar -x -C <dir> 后于 <dir>/automation/validators/ 运行本验证器）；ART-P06-035 升 v2、ART-P06-036 升 v2（验证 JSON 以 v2 脚本重生成）；p05_validate_call_graph.py 复核确认本就采用 __file__ 推导（可移植），未改动", "ART-P06-035;ART-P06-036", T, SID))
it.append(full_issue("ISSUE-P06-010", "ARTIFACT_REGISTRY_DRIFT", "ART-P04-001（ghidra_headless_smoke.log）自 P04 起登记但从未入库（仅存在于本地工作区）", "R3 的干净检出副本可移植性首跑抓出：该文件被全局 *.log gitignore 规则拦截，自 S-20261125-003 登记以来从未提交，任何克隆检出都无法复现该登记产物（R1 ISSUE-P06-001 同类缺陷的历史遗留，彼时仅修复了 ghidra_proj 一处）", "P1_HIGH", "MEDIUM", "gitignore 增加内容级例外并入库该日志；磁盘实算与登记比对（预期一致，无需重登记）；今后全表验证器在干净检出环境下运行即成为此类缺陷的机器门禁", "已整改：.gitignore 增加 !analysis/disassembly/smoke/ghidra_headless_smoke.log 并入库（磁盘 sha256==登记 b04054ed… 逐字节一致，登记无需变更）；干净检出副本复跑 missing=0", "ART-P04-001", T, SID))
assert_cols(it, 17, "issue_tracker(post-append)")
write_csv(f"{ROOT}/tracking/csv/issue_tracker.csv", it)

# ---------- 3. project_tasks ----------
pt = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
assert_cols(pt, 15, "project_tasks")
pt.append([TASK, "P06", "P06-B1 外部复审整改 R3（验证器可移植性+检出副本报出 ART-P04-001 未入库）",
           "复审确认 R2 全部通过（有条件通过）后提出一项 P2：p06_validate_registry.py ROOT 硬编码。修复为脚本路径推导+--root，并以干净检出副本实跑验证——首跑额外抓出 ART-P04-001 自 P04 起登记但从未入库（*.log gitignore 同类历史遗留）",
           "P06-B1-R2", "P2_MEDIUM", "COMPLETED", "AI", "",
           "automation/validators/p06_validate_registry.py",
           "automation/validators/p06_validate_registry.py;automation/validators/p06_registry_validation.json;.gitignore;analysis/disassembly/smoke/ghidra_headless_smoke.log;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
           "验证器可移植（异路径实跑 PASS）；干净检出副本复跑 0 drift/0 missing；ART-P04-001 可从 git 复现；记录时间==定点提交时间",
           T, T,
           "035 v2（__file__ 推导+--root）；036 v2（v2 脚本重生成）；ART-P04-001 入库（磁盘==登记，无需重登记）；p05 验证器复核本就可移植未改动；B2 仍待复审通过后启动"])
write_csv(f"{ROOT}/tracking/csv/project_tasks.csv", pt)

# ---------- 4. session_history ----------
sh = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
assert_cols(sh, 14, "session_history")
sh.append([SID, "2026-11-26",
 "P06-B1 外部复审整改 R3（验证器可移植性修复+检出副本报出 ART-P04-001 未入库）",
 "P06", "P06-B1", "FUNC-0xea3880;FUNC-0xea3900;FUNC-0xea4180;FUNC-0xea4200;FUNC-0xea4780;FUNC-0xea4800",
 "复审确认 R2 两项整改与两项主动发现全部通过（有条件通过）后提出 P2：p06_validate_registry.py ROOT 硬编码至 /home/bas/Projects/tpg。整改：v2 改为脚本自身路径推导（parents[2]）+--root 覆盖；异 CWD --root 实跑 PASS；git archive 干净检出副本首跑额外抓出 ART-P04-001（P04 时代 smoke log，874,629B）被全局 *.log 规则拦截从未入库——.gitignore 内容级例外+入库（磁盘 sha==登记 b04054ed…，登记无需变更），干净副本复跑 0 drift/0 missing。ART-P06-035/036 升 v2；p05 验证器复核确认本就采用 __file__ 推导（可移植）未改动。技术分析零返工",
 "automation/validators/p06_validate_registry.py;automation/validators/p06_registry_validation.json;.gitignore;analysis/disassembly/smoke/ghidra_headless_smoke.log;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
 0, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..010(CLOSED)",
 f"{ROOT}/tracking/session/session_checkpoint.json",
 "待复审确认 R3 后启动 P06-B2：MOD-011 middleware 按 FreqLimit/ParamValidate 前缀优先分子批；P05-005 行表回填并行",
 "干净检出复现命令：git archive HEAD | tar -x -C <dir> && python3 <dir>/automation/validators/p06_validate_registry.py；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"])
write_csv(f"{ROOT}/tracking/csv/session_history.csv", sh)

# ---------- 5. validation_results VAL-P06-001 notes ----------
vr = read_csv(f"{ROOT}/tracking/csv/validation_results.csv")
assert_cols(vr, 16, "validation_results")
hit = [i for i, r in enumerate(vr[1:], 1) if r[0] == "VAL-P06-001"]
assert len(hit) == 1
r = vr[hit[0]]
r[14] = T
r[15] = (r[15] + "; " if r[15] else "") + \
    "v2（R3）：验证器可移植性修复后复跑 PASS；异 CWD --root 实跑与干净检出副本实跑均通过（ISSUE-P06-009），副本首跑另报出 ART-P04-001 未入库并已修复（ISSUE-P06-010）"
write_csv(f"{ROOT}/tracking/csv/validation_results.csv", vr)

# ---------- 6. checkpoint ----------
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
 " P06-B1-R3（S-20261126-008，2026-11-26）：复审确认 R2 全部通过后提出验证器可移植性缺陷——p06_validate_registry.py ROOT 硬编码，已改为脚本路径推导+--root（035 v2），异 CWD 与干净检出副本实跑均 PASS；"
 "副本首跑额外抓出 ART-P04-001（P04 smoke log）被 *.log 规则拦截从未入库（010），gitignore 例外+入库修复（磁盘==登记）。"
 "p05 验证器复核本就可移植。B2 待复审通过后启动（FreqLimit/ParamValidate 优先）。")
json.dump(c, open(cp, "w"), ensure_ascii=False, indent=2)

# ---------- 7. manifest ----------
mf = f"{ROOT}/config/project_manifest.json"
m = json.load(open(mf))
m["notes"] = (m["notes"] +
 " P06-B1-R3 (S-20261126-008): review passed all R2 findings and flagged one P2 - the new p06_validate_registry.py hardcoded ROOT=/home/bas/Projects/tpg. "
 "Fixed (v2): repo root derived from the script's own path plus a --root override; PASS verified from a foreign-CWD --root run and from a pristine git-archive checkout copy. "
 "That checkout run additionally exposed ART-P04-001 (ghidra_headless_smoke.log, registered since P04) never committed to git - blocked by the global *.log gitignore rule; now committed with a content-level exception (disk sha == registration). "
 "The p05 validator was confirmed already path-derived and untouched.")
json.dump(m, open(mf, "w"), ensure_ascii=False, indent=2)

print("OK R3 records written with anchor", T)
