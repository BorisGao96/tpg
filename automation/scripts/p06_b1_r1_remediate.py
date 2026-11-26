#!/usr/bin/env python3
"""P06-B1-R1 remediation registration (audit S-20261126-006, 4 findings).

All record timestamps are rewritten to the anchor T (= the pinned commit time
of the remediation commit, passed as argv[1]) per the R15/R6-d rule:
record time == time of the git commit first containing the record.
"""
import csv, hashlib, json, os, subprocess, sys

ROOT = "/home/bas/Projects/tpg"
T = sys.argv[1]
assert T.endswith("Z") and len(T) == 20, T
SID = "S-20261126-005"
RSID = "S-20261126-006"
TASK = "P06-B1-R1"
OLD_T = "2026-11-25T16:52:08Z"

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

FUNCS = ["FUNC-0xea3880", "FUNC-0xea3900", "FUNC-0xea4180",
         "FUNC-0xea4200", "FUNC-0xea4780", "FUNC-0xea4800"]

# ---------- 1. rewrite created_at in metadata.json / evidence.json (12 files) ----------
JSON_ARTS = []
for fid in FUNCS:
    for fn in ("metadata.json", "evidence.json"):
        p = os.path.join(ROOT, "analysis/function_reports", fid, fn)
        d = json.load(open(p, encoding="utf-8"))
        d["created_at"] = T
        json.dump(d, open(p, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
        open(p, "a", encoding="utf-8").write("\n")
        JSON_ARTS.append(f"analysis/function_reports/{fid}/{fn}")
assert len(JSON_ARTS) == 12

# ---------- 2. function_progress: 6 rows last_updated -> T (15 cols) ----------
fp = read_csv(f"{ROOT}/tracking/csv/function_progress.csv")
assert_cols(fp, 15, "function_progress")
n = 0
for r in fp[1:]:
    if r[0] in FUNCS and r[10] == SID:
        assert r[11] == OLD_T, f"unexpected last_updated {r[11]} for {r[0]}"
        r[11] = T
        n += 1
assert n == 6, n
write_csv(f"{ROOT}/tracking/csv/function_progress.csv", fp)

# ---------- 3. artifact_registry (16 cols) ----------
ar = read_csv(f"{ROOT}/tracking/csv/artifact_registry.csv")
assert_cols(ar, 16, "artifact_registry")
reg = {r[0]: i for i, r in enumerate(ar)}
n = 0
for r in ar[1:]:
    if r[12] == SID:  # created_by == S-20261126-005
        assert r[11] == OLD_T
        r[11] = T
        n += 1
assert n == 33, n
# ART-P06-002: file now committed to git; registered size/sha must equal disk
i2 = reg["ART-P06-002"]
disk = (os.path.getsize(f"{ROOT}/ghidra_proj/export_p06_b1.log"), sha256(f"{ROOT}/ghidra_proj/export_p06_b1.log"))
assert (int(ar[i2][8]), ar[i2][9]) == disk, f"ART-P06-002 drift: reg={ar[i2][8]},{ar[i2][9]} disk={disk}"
ar[i2][14] = "VERIFIED"
ar[i2][15] = (ar[i2][15] + ";git-tracked since S-20261126-006 (.gitignore ghidra_proj/** exception; log contains 6/6 EXPORT-OK incl. all six batch addresses)" if ar[i2][15] else "")
# 12 metadata/evidence JSONs: created_at changed -> re-register v2 with new sha/size
for p in JSON_ARTS:
    hit = [r for r in ar[1:] if r[6] == p]
    assert len(hit) == 1, p
    r = hit[0]
    r[8] = str(os.path.getsize(f"{ROOT}/{p}"))
    r[9] = sha256(f"{ROOT}/{p}")
    r[10] = str(int(r[10]) + 1)
    r[14] = "VERIFIED"
# ART-P05-010: report erratum -> re-register v10
i10 = reg["ART-P05-010"]
assert ar[i10][10] == "9", ar[i10][10]
ar[i10][8] = str(os.path.getsize(f"{ROOT}/analysis/modules/p05_module_callchain_report.md"))
ar[i10][9] = sha256(f"{ROOT}/analysis/modules/p05_module_callchain_report.md")
ar[i10][10] = "10"
ar[i10][14] = "VERIFIED"
write_csv(f"{ROOT}/tracking/csv/artifact_registry.csv", ar)

# ---------- 4. evidence_registry (13 cols) ----------
er = read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv")
assert_cols(er, 13, "evidence_registry")
n = 0
for r in er[1:]:
    if r[0].startswith("EV-P06-"):
        assert r[11] == OLD_T
        r[11] = T
        n += 1
assert n == 7, n
write_csv(f"{ROOT}/tracking/csv/evidence_registry.csv", er)

# ---------- 5. project_tasks (15 cols): P06-B1 times -> T, append P06-B1-R1 ----------
pt = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
assert_cols(pt, 15, "project_tasks")
n = 0
for r in pt[1:]:
    if r[0] == "P06-B1":
        assert r[12] == OLD_T and r[13] == OLD_T
        r[12] = T
        r[13] = T
        n += 1
assert n == 1
pt.append([TASK, "P06", "P06-B1 外部复审整改 R1（导出日志纳管+时间锚定+P05 冻结文档勘误+function_progress 观察取证）",
           "外部复审（只读，基于 2130fd9）四项发现：(P1) ART-P06-002 导出日志被 .gitignore 排除致远端 404；(P2) P06-B1 全部记录时间早于包含提交（违反 R15 锚定规则）；(P3) README ISSUE 范围 ..023 残留+P05 报告冻结状态行残留；(P4) function_progress.csv 远端读出为空（观察与 HEAD 实际状态不符）",
           "P06-B1", "P1_HIGH", "COMPLETED", "AI", "",
           "git show 2130fd9:tracking/csv/function_progress.csv;ghidra_proj/export_p06_b1.log",
           ".gitignore;analysis/modules/p05_module_callchain_report.md;README.md;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json;12 个 metadata/evidence JSON v2;ART-P05-010 v10",
           "四项全部闭环且有可复核证据；VAL-P05-008 复跑 7/7 PASS；记录时间==包含提交时间（定点提交）",
           T, T,
           "P1: .gitignore 改 ghidra_proj/** 内容级排除+再包含登记日志（登记 5527B/sha 不变，6/6 EXPORT-OK 含六个批次地址）；P2: 全部 P06-B1 记录时间重写为定点提交时间 T，12 个 JSON 升 v2 重登记；P3: README ..023→..025、报告末行正式勘误（技术基线零变更，ART-P05-010 v10，C7 复核 PASS）；P4: HEAD 实测 3,895,066B/28,215 行/sha256=1726638a…/含 6 条 F06 行，工作区==HEAD，判定为 GitHub contents API >1MB 读取限制所致（ISSUE-P05-018 同类先例），证据登记 ISSUE-P06-004"])
write_csv(f"{ROOT}/tracking/csv/project_tasks.csv", pt)

# ---------- 6. issue_tracker (17 cols): ISSUE-P06-001..004 ----------
it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
assert_cols(it, 17, "issue_tracker")
def issue(iid, itype, title, desc, pri, sev, sol, res, arts):
    return [iid, itype, title, desc, "", "MOD-013", pri, sev, "CLOSED", RSID, "",
            sol, res, arts, T, T, T]
it.append(issue("ISSUE-P06-001", "ARTIFACT_REGISTRY_DRIFT",
    "P06-B1 导出日志登记路径被 .gitignore 排除（远端 404）",
    "ART-P06-002 登记 ghidra_proj/export_p06_b1.log（5527B）为 VERIFIED，但 .gitignore 的 ghidra_proj/ 目录级排除使该文件未入库，外部复审从 GitHub 读取 404，导出过程（6/6 EXPORT-OK、fail=0、-readOnly）不可独立复核",
    "P1_HIGH", "MEDIUM",
    "修正 .gitignore 为内容级排除（ghidra_proj/**）并显式再包含登记日志；提交后登记哈希与磁盘实算比对",
    "已整改：.gitignore 改 ghidra_proj/** + !ghidra_proj/export_p06_b1.log 并入库；磁盘 5527B/sha256 与登记值逐字节一致（登记无需变更，登记行补 git-tracked 说明）；日志含 6/6 EXPORT-OK（0xea3880/0xea3900/0xea4180/0xea4200/0xea4780/0xea4800）与 fail=0，地址与本批次一致",
    "ART-P06-002"))
it.append(issue("ISSUE-P06-002", "TRACKING_INCONSISTENCY",
    "P06-B1 记录时间早于包含提交（违反 R15 提交锚定规则）",
    "P06-B1 产物/证据/任务/进度记录时间 16:52:08Z、checkpoint 16:52:33Z，均早于包含提交 2130fd9 的 16:53:06Z，未延续 R5–R6 确立并经 R15 固化的『记录时间=首次包含该记录的提交时间』锚定规则",
    "P1_HIGH", "MEDIUM",
    "全部 P06-B1 记录时间重写为整改提交定点时间；以 GIT_AUTHOR_DATE/GIT_COMMITTER_DATE 定点提交使记录时间==提交时间",
    "已整改：artifact_registry 33 行、evidence_registry 7 行、project_tasks P06-B1 行、function_progress 6 行、checkpoint、12 个 metadata/evidence JSON（重写 created_at 后升 v2 重登记）的记录时间统一重锚定为定点提交时间；本提交以 GIT_*_DATE=T 创建并断言 git log 时间==T",
    "ART-P06-001..033;EV-P06-001..007"))
it.append(issue("ISSUE-P06-003", "DOCUMENTATION_DRIFT",
    "P05 冻结后叙述文档状态残留（README ISSUE 范围+报告冻结状态行）",
    "(a) README 整改历史仍写 ISSUE-P05-001..023 均关闭，实际已新增并关闭 024/025；(b) p05_module_callchain_report.md 末行保留『P05 的正式冻结声明待复审通过后由用户作出』，与 R16 已执行的正式冻结及 manifest/checkpoint 矛盾；报告属冻结范围且 ART-P05-010 被 C7 钉扎",
    "P2_MEDIUM", "MEDIUM",
    "README 范围更新至 ..025；报告末行做正式冻结基线文档勘误并重登记 ART-P05-010（升版+实算 sha256）；复跑 VAL-P05-008 验证门禁；技术基线零变更",
    "已整改：README 更新为 ISSUE-P05-001..025；报告末行改写为冻结状态声明+勘误说明（仅文档状态，调用图/路由证据未动）；ART-P05-010 升 v10（磁盘实算 sha256 入登记）；p05_validate_call_graph.py 复跑 VAL-P05-008 7/7 PASS（C7 钉扎含 010 新哈希复核通过）；manifest/checkpoint 同步",
    "ART-P05-010;ART-P05-013"))
it.append(issue("ISSUE-P06-004", "AUDIT_OBSERVATION_NOT_REPRODUCIBLE",
    "复审观察 function_progress.csv 为空文件与 HEAD 实际状态不符",
    "外部复审从 GitHub 读取 tracking/csv/function_progress.csv 得到空内容（连表头都没有），判定双轨状态未落表；本地 HEAD=2130fd9 实测该文件完整",
    "P1_HIGH", "MEDIUM",
    "按 ISSUE-P05-018 先例：以可复算证据核对 HEAD 实际内容；若完整则登记证据并给出复审侧可执行的验证命令",
    "证据：git show 2130fd9:tracking/csv/function_progress.csv = 3,895,066 字节 / 28,215 行 / sha256 1726638a35dbd86394858b82480f6182e8dc82964e4bb0b287e7ae32aad7494a，含 6 条 F06_SEMANTIC_ANALYZED 行（FUNC-0xea3880/3900/4180/4200/4780/4800，15 列全表校验 bad=0）；工作区与 HEAD 逐位一致。判定：该文件 3.9MB 超过 GitHub contents API 1MB 返回上限导致复审侧读到空内容，非仓库缺陷；文件无需修复。复审侧验证命令：git show <commit>:tracking/csv/function_progress.csv | wc -l（应为 28215，含表头）与 sha256sum 比对登记值",
    "ART-P06-008;ART-P06-011"))
write_csv(f"{ROOT}/tracking/csv/issue_tracker.csv", it)

# ---------- 7. session_history (14 cols) ----------
sh = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
assert_cols(sh, 14, "session_history")
sh.append([RSID, "2026-11-26",
 "P06-B1 外部复审整改 R1（日志纳管+时间锚定+P05 冻结文档勘误+进度表观察取证）",
 "P06", "P06-B1", "FUNC-0xea3880;FUNC-0xea3900;FUNC-0xea4180;FUNC-0xea4200;FUNC-0xea4780;FUNC-0xea4800",
 "外部复审（只读，基于 2130fd9）确认 P05 冻结有效、P06-B1 技术分析主体认可，四项工程追踪发现全部整改：(P1) ART-P06-002 因 .gitignore 目录级排除未入库→改为 ghidra_proj/** 内容级排除+再包含，登记哈希与磁盘逐字节一致，日志含 6/6 EXPORT-OK；(P2) 违反 R15 锚定规则→全部 P06-B1 记录（33 产物+7 证据+任务+进度+checkpoint+12 JSON）时间重锚定为定点提交时间，GIT_AUTHOR_DATE/GIT_COMMITTER_DATE 定点提交，JSON 升 v2 重登记；(P3) README ISSUE 范围 ..023→..025、P05 报告末行正式勘误（ART-P05-010 v10 重登记，VAL-P05-008 复跑 7/7 PASS，技术基线零变更）；(P4) function_progress.csv 远端空读不复现（HEAD 实测 3,895,066B/28,215 行/sha 1726638a…/6 条 F06 行）——GitHub contents API >1MB 限制所致，证据登记 ISSUE-P06-004（ISSUE-P05-018 同类先例）；另回填 checkpoint frozen_baselines.p05 冻结提交 SHA=2639af4（冻结登记时留下的待办字段）",
 ".gitignore;ghidra_proj/export_p06_b1.log;analysis/modules/p05_module_callchain_report.md;README.md;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
 0, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..004(CLOSED)",
 f"{ROOT}/tracking/session/session_checkpoint.json",
 "P06-B2：MOD-011 middleware 按 FreqLimit/ParamValidate 优先分子批（外部复审建议），其余前缀（InitParam/Whitelist/ModelRedirect/Process 等）续批；或 MOD-033 chat_service processMain 簇；MOD-012 code 轻批次随时可插；P05-005 行表回填并行",
 "技术分析成果未被推翻；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"])
write_csv(f"{ROOT}/tracking/csv/session_history.csv", sh)

# ---------- 8. checkpoint ----------
cp = f"{ROOT}/tracking/session/session_checkpoint.json"
c = json.load(open(cp))
c["current_phase"] = "P06_IN_PROGRESS"
c["last_session_id"] = RSID
c["last_completed_task_id"] = TASK
c["current_batch_id"] = "P06-B1"
c["current_module_id"] = "MOD-013"
c["pending_task_ids"] = ["P05-005"]
c["next_session_plan"] = [
 "P06-B2（外部复审建议）：MOD-011 middleware 269 函数按 FreqLimit/ParamValidate 前缀优先分子批（请求路径关键），其余前缀（InitParam/Whitelist/ModelRedirect/Process 等）续批；备选 MOD-033 chat_service 94 函数（processMain 簇最高扇出）",
 "P06 批次纪律（AGENTS §8）：每批登记 batch_tasks；复杂核心函数单独批次；导出器 P06FunctionExport.java 可复用（注意导出日志必须入库可复核）",
 "时间锚定纪律（R15/ISSUE-P06-002）：记录时间=定点提交时间，以 GIT_AUTHOR_DATE/GIT_COMMITTER_DATE 定点",
 "MOD-012 app/internal/web/code（codeText 文案）为 P08 直接供体轻批次；P05-005（ISSUE-P02-001）行表回填并行",
]
c["last_checkpoint_time"] = T
c["notes"] = (c.get("notes", "") +
 " P06-B1 外部复审整改 R1（S-20261126-006，2026-11-26）：复审认可 P05 冻结有效与 P06-B1 技术分析主体，四项追踪发现闭环——"
 "(1) 导出日志纳入版本控制（.gitignore ghidra_proj/**+再包含，ART-P06-002 登记值不变）；"
 "(2) P06-B1 全部记录时间重锚定至定点提交时间（12 个 metadata/evidence JSON 升 v2 重登记）；"
 "(3) P05 冻结文档残留勘误（README ISSUE 范围 ..023→..025；报告末行正式勘误，ART-P05-010 v10，VAL-P05-008 复跑 7/7 PASS，技术基线零变更）；"
 "(4) function_progress.csv 远端空读观察不复现（HEAD 实测 3,895,066B/28,215 行/sha 1726638a…，GitHub contents API >1MB 限制，ISSUE-P05-018 同类先例）。"
 "ISSUE-P06-001..004 全部 CLOSED；checkpoint frozen_baselines.p05 冻结提交 SHA 回填 2639af4。")
fb = c.get("frozen_baselines", {}).get("p05_module_callchain", {})
if isinstance(fb, dict) and "amend-anchored" in str(fb.get("commit", "")):
    fb["commit"] = "2639af4"
json.dump(c, open(cp, "w"), ensure_ascii=False, indent=2)

# ---------- 9. manifest notes ----------
mf = f"{ROOT}/config/project_manifest.json"
m = json.load(open(mf))
m["notes"] = (m["notes"] +
 " P06 started (S-20261126-005, P06-B1 = MOD-013 chat_handler, 6 functions F06_SEMANTIC_ANALYZED + R01_SOURCE_IDENTIFIED, ART-P06-001..033 / EV-P06-001..007; request/response schemas recovered at E1 from runtime type metadata; gin-core.Context method names decoded from itab metadata). "
 "P06-B1 external review remediation (S-20261126-006, four findings closed): (1) export log committed to git (.gitignore ghidra_proj/** content-level exception; ART-P06-002 registration unchanged and byte-identical to disk); "
 "(2) all P06-B1 record timestamps re-anchored to the pinned remediation-commit time per the R15 rule (12 metadata/evidence JSONs re-registered as v2); "
 "(3) P05 freeze documentation erratum: README issue range ..023->..025, report freeze-status line formally corrected as a frozen-baseline erratum with ART-P05-010 re-registered v10, VAL-P05-008 re-run 7/7 PASS, technical baseline untouched; "
 "(4) the audit's empty-function_progress observation is not reproducible at HEAD (3,895,066B / 28,215 rows / sha256 1726638a..., 6 F06 rows) - caused by the GitHub contents API 1MB cap, evidence in ISSUE-P06-004 (same class as ISSUE-P05-018).")
json.dump(m, open(mf, "w"), ensure_ascii=False, indent=2)

print("OK remediation records written with anchor", T)
