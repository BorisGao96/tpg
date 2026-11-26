#!/usr/bin/env python3
"""P06-B5-R3 remediation: review finding on P06-B5-R2 (e46ea0 miss path).

FUNC-0xe46ea0 (checkApikeyLimitForEvaluate): the R2 analysis.md added the
empty-string guard but kept `elapsed` and the adjRpm/adjTpm minute-window
conversion OUTSIDE the if — wrongly implying the miss path also runs the
conversion. The asm control flow (re-verified line by line):
- hit path: 0xe47de6 `TEST RBX,RBX` + 0xe47de9 `JNZ 0xe47e05` -> genSplit
  0xe47e20 -> ParseInt x3 (0xe47e52/0xe47e8c/0xe47ecc) -> 0xe47ed1 `SUB`
  (elapsed = now - ts0) -> magic division 0xe47ee9-0xe47f8f -> CMOVG mins
  0xe47f92-0xe47f9c -> falls through into the join at 0xe47fa0;
- miss path: 0xe47deb/0xe47df3 load the pre-stored config slots, then
  0xe47e00 `JMP 0xe47fa0` — the ONLY jump into the join block — so
  0xe47e05-0xe47f9f (parse + elapsed + conversion) never execute on miss;
  the adjusted slots receive the config values directly.
Fixed: analysis.md v3 (hit/miss paths split; evidence-table rows synced;
open item 5 closed with the residual slot-name mapping left at confidence B),
evidence.json v4 (claim synced), metadata.json v3 (hash recomputed) —
ART-P06-105/106/107 re-registered. EV-P06-018 claim synced.

Registers: ART-P06-179 (this carrier), 036 v25. Closes ISSUE-P06-042.
Everything else from R2 was accepted by the review (e49ac0 fix conforms to
the asm; the e46ea0 E5->E2 downgrade accepted; registrations/snapshot synced).

ONE-SHOT: four-record-class pre-flight before any write; the final gate runs
INSIDE the BaseException envelope (no validator after # POST-ENVELOPE).
All modified files are pre-existing and covered by byte-level backup/rollback.
Usage: p06_b5_r3_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
"""
import csv, hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261126-033"
TASK = "P06-B5-R3"
BATCH = "P06-B5"
MODULE = "MOD-011"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
FID_B = "FUNC-0xe46ea0"
DIR_B = f"analysis/function_reports/{FID_B}"
TOUCHED = [REG, SNAP,
           f"{DIR_B}/analysis.md", f"{DIR_B}/metadata.json", f"{DIR_B}/evidence.json",
           "tracking/csv/issue_tracker.csv",
           "tracking/csv/evidence_registry.csv",
           "tracking/csv/project_tasks.csv",
           "tracking/csv/session_history.csv",
           "tracking/csv/validation_results.csv",
           "tracking/session/session_checkpoint.json",
           "config/project_manifest.json"]
# (artifact_id, relative path, expected version before this run)
ROWS = [("ART-P06-105", f"{DIR_B}/analysis.md", "2"),
        ("ART-P06-106", f"{DIR_B}/metadata.json", "2"),
        ("ART-P06-107", f"{DIR_B}/evidence.json", "3")]
NEW_VERSION = {"ART-P06-105": "3", "ART-P06-106": "3", "ART-P06-107": "4"}


def sha256(path):
    return hashlib.sha256(open(path, "rb").read()).hexdigest()


def sha_bytes(b):
    return hashlib.sha256(b).hexdigest()


def read_csv(p):
    return list(csv.reader(open(p, newline="", encoding="utf-8")))


def assert_cols(rows, n, name):
    bad = [i for i, r in enumerate(rows) if len(r) != n]
    if bad:
        sys.exit(f"FATAL: {name} col mismatch: {bad[:5]}")


def replace_line(lines, marker, new_lines, name):
    idx = [i for i, ln in enumerate(lines) if marker in ln]
    if len(idx) != 1:
        sys.exit(f"FATAL: marker {name!r} matched {len(idx)} lines in {name}")
    return lines[:idx[0]] + new_lines + lines[idx[0] + 1:]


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
            assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-positive-16col")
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
        sys.exit("usage: p06_b5_r3_remediate.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert T.endswith("Z") and len(T) == 20, T

    # ---- ONE-SHOT pre-flight: FOUR record classes, BEFORE any write ----
    _hits = []
    _it0 = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    if any(r and r[0] == "ISSUE-P06-042" for r in _it0[1:]):
        _hits.append("issue_tracker: ISSUE-P06-042")
    _ar0 = read_csv(f"{ROOT}/{REG}")
    if any(r and r[0] == "ART-P06-179" for r in _ar0[1:]):
        _hits.append("artifact_registry: ART-P06-179")
    _pt0 = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    if any(r and r[0] == TASK for r in _pt0[1:]):
        _hits.append(f"project_tasks: {TASK}")
    _sh0 = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    if any(r and r[0] == SID for r in _sh0[1:]):
        _hits.append(f"session_history: {SID}")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")
    # ---- preconditions: three rows in expected version AND file bytes ----
    _ar00 = {r[0]: r for r in _ar0[1:]}
    for aid, rel, ver in ROWS:
        r = _ar00.get(aid)
        if r is None or r[6] != rel or r[10] != ver:
            sys.exit(f"R3 GUARD: registry row {aid} precondition failed "
                     f"(v={r[10] if r else None}, path={r[6] if r else None})")
        if r[9] != sha256(f"{ROOT}/{rel}"):
            sys.exit(f"R3 GUARD: registry row {aid} sha does not match file on disk")
    _ev0 = {r[0]: r for r in read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv")[1:]}
    if _ev0.get("EV-P06-018", ["?"] * 5)[1] != FID_B or _ev0["EV-P06-018"][4] != "E2":
        sys.exit("R3 GUARD: evidence row precondition failed for EV-P06-018")

    # ================= Phase 1: read-only build =================
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry")
    new_ar = [row[:] for row in ar]
    final_rows = len(new_ar) - 1 + 1  # + this carrier

    it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    assert_cols(it, 17, "issue_tracker(pre)")
    new_issues = [row[:] for row in it]

    ev = read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv")
    assert_cols(ev, 13, "evidence_registry(pre)")
    new_ev = [row[:] for row in ev]

    pt = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    assert_cols(pt, 15, "project_tasks(pre)")
    new_pt = [row[:] for row in pt]

    sh = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    assert_cols(sh, 14, "session_history(pre)")
    new_sh = [row[:] for row in sh]

    vr = read_csv(f"{ROOT}/tracking/csv/validation_results.csv")
    assert_cols(vr, 16, "validation_results(pre)")
    new_vr = [row[:] for row in vr]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == "VAL-P06-002"]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024）

    c = json.load(open(f"{ROOT}/tracking/session/session_checkpoint.json"))
    new_c = json.loads(json.dumps(c))
    new_m = json.loads(json.dumps(json.load(open(f"{ROOT}/config/project_manifest.json"))))

    # ---- corrected analysis.md for e46ea0 (hit/miss paths split) ----
    b_lines = open(f"{ROOT}/{DIR_B}/analysis.md", encoding="utf-8").read().split("\n")
    _i = [i for i, ln in enumerate(b_lines) if "sv := m.cache.Get(ep.Model" in ln]
    if len(_i) != 1:
        sys.exit("FATAL: e46ea0/sv-line marker not unique")
    _i = _i[0]
    _expect = ["var rpm0, tpm0, ts0 int", "if len(sv) != 0 {",
               "parts := strings.Split(sv", "rpm0, tpm0, ts0 = ParseInt(parts[0])"]
    for k, sub in enumerate(_expect, 1):
        if sub not in b_lines[_i + k]:
            sys.exit(f"FATAL: e46ea0/context line +{k} does not contain {sub!r}")
    if (b_lines[_i + 5].strip() != "}"
            or "elapsed := now - ts0" not in b_lines[_i + 6]
            or "adjRpm = min(rpm 配置" not in b_lines[_i + 7]):
        sys.exit("FATAL: e46ea0/tail lines after ParseInt do not match")
    b_lines = (b_lines[:_i] + [
        "    sv := m.cache.Get(ep.Model+\"_\"+admQid+\"_status\")                  // Get fun[6]@+0x48 0xe47de3；err 返回未测",
        "    if len(sv) != 0 {                                                  // 命中路径：0xe47de6 `TEST RBX,RBX`（Get 返回串长度，非 err）+0xe47de9 `JNZ 0xe47e05`——非空才解析折算（R2 补守卫/R3 拆路径）",
        "        parts := strings.Split(sv, \"_\")                               // 0xe47e20 genSplit（len≤1/2/3 → runtime.panicIndex 0xe48685/0xe48675/0xe48668 防御）",
        "        rpm0, tpm0, ts0 := ParseInt(parts[0]), ParseInt(parts[1]), ParseInt(parts[2])   // 0xe47e52/0xe47e8c/0xe47ecc（base 10, bits 64）",
        "        elapsed := now - ts0                                          // 0xe47ed1-0xe47ee6 `SUB`（仅命中路径）",
        "        adjRpm = min(rpm 配置, rpm0 + elapsed 折算); adjTpm = min(tpm 配置, tpm0 + elapsed 折算)   // ÷60e9 魔数除法 0xe47ee9-0xe47f9c + CMOVG 取 min（仅命中路径；0xe47f9c 落空入汇合点）",
        "    } else {                                                           // miss 路径：0xe47deb/0xe47df3 取预存配置槽（[RSP+0xc8]/[RSP+0xe8]，初值 120000/100 @0xe475fa-0xe475ff，白名单命中后为匹配值）",
        "        adjRpm, adjTpm = rpm 配置, tpm 配置                            // 0xe47e00 `JMP 0xe47fa0`（全函数唯一入汇合点跳转）——解析+elapsed+折算全程（0xe47e05-0xe47f9f）均不执行",
        "    }",
        "    // 0xe47fa0 汇合：RSI→[RSP+0xe0]/RCX→[RSP+0xf8]（命中=CMOVG 折算结果；miss=配置值）",
    ] + b_lines[_i + 8:])
    b_lines = replace_line(b_lines, "| status 键 |", [
        "| status 键 | 0xe47db2 \"_status\" 7B@0x10f3cd5；0xe47de3 cache Get（fun[6]@+0x48）；**守卫+双路径（v2 补守卫/v3 拆路径）** 0xe47de6 `TEST RBX,RBX`（返回串长度，非 err）+0xe47de9 `JNZ 0xe47e05`（非空→命中路径）；miss 0xe47deb-0xe47e00 取预存槽→`JMP 0xe47fa0`（唯一入汇合点跳转）跳过解析与折算全程 0xe47e05-0xe47f9f（预存槽写入 0xe47649/0xe47651；P06-B5-R2 同类排查/R3 复审拆分） |",
    ], "e46ea0/status键行")
    b_lines = replace_line(b_lines, "| 解析与折算 |", [
        "| 解析与折算 | 0xe47e20 genSplit(0x511740, sep \"_\"@0x1af0ef8)；0xe47e52/0xe47e8c/0xe47ecc ParseInt(0x488480, base 10 bits 64)；0xe47d2d 分钟取整（BT RAX,0x3f, 0xdd7b17f80）；0xe47ee9-0xe47f9c 魔数除法（÷60e9）+CMOVG 取 min（0xe47f92-0xe47f9c）——**v3 控制流**：仅命中路径执行，0xe47ed1 `SUB` elapsed→折算→0xe47f9c 落空 0xe47fa0 汇合（存 RSI/RCX）；miss 不经本段 |",
    ], "e46ea0/解析与折算行")
    b_lines = replace_line(b_lines, "5. status 缓存 miss（串空）路径", [
        "5.（v3 闭环，复审 P06-B5-R2 指正）miss 路径控制流已实锚：0xe47e00 `JMP 0xe47fa0` 为唯一入汇合点跳转，0xe47e05-0xe47f9f（解析+elapsed+折算）miss 全程不执行，adj 位直接取预存配置槽值；汇合点 0xe47fa0 存 RSI→[RSP+0xe0]/RCX→[RSP+0xf8]。残余置信 B：adjRpm/adjTpm 与 [RSP+0xe0]/[RSP+0xf8] 槽位命名映射（下游 0xe4812d/0xe48146 检查位序未逐一追认）。",
    ], "e46ea0/未决5行")
    analysis_b = ("\n".join(b_lines)).encode("utf-8")

    # ---- corrected evidence.json for e46ea0 (claim: control-flow split) ----
    evj_b = json.loads(open(f"{ROOT}/{DIR_B}/evidence.json", encoding="utf-8").read())
    fixed_b = 0
    for e in evj_b.get("entries", []):
        if e.get("claim", "").startswith("语义结论见 analysis.md"):
            e["claim"] = ("语义结论见 analysis.md（证据坐标逐条给出；v4 miss 路径控制流拆分——"
                          "守卫 0xe47de6 TEST RBX,RBX+0xe47de9 JNZ 后，命中路径 parse+elapsed+÷60e9 折算"
                          "（0xe47e05-0xe47f9f），miss 0xe47e00 JMP 0xe47fa0（唯一入汇合点跳转）全程跳过、"
                          "adj 位直接取预存配置槽；v3 只补守卫未拆折算，复审指正）；"
                          "反编译 FAILED（metadata.decompile_status 如实登记），证据上限为 asm+元数据两方一致；"
                          "接口/结构体/常量由 ELF 运行时元数据解码互证（Context 槽位表 ART-P06-094 沿革）；"
                          "跨批依赖与未决问题显式记录")
            fixed_b += 1
    if fixed_b != 1:
        sys.exit(f"FATAL: e46ea0 evidence entry match count {fixed_b} != 1")
    evj_b["created_at"] = T
    evidence_b = (json.dumps(evj_b, ensure_ascii=False, indent=2) + "\n").encode("utf-8")

    # ---- corrected metadata.json (analysis.md hash recomputed) ----
    mdj_b = json.loads(open(f"{ROOT}/{DIR_B}/metadata.json", encoding="utf-8").read())
    mdj_b["files"]["analysis.md"] = {"size": len(analysis_b),
                                     "sha256": sha_bytes(analysis_b)}
    mdj_b["created_at"] = T
    metadata_b = (json.dumps(mdj_b, ensure_ascii=False, indent=2) + "\n").encode("utf-8")

    report_blobs = {
        f"{DIR_B}/analysis.md": analysis_b,
        f"{DIR_B}/metadata.json": metadata_b,
        f"{DIR_B}/evidence.json": evidence_b,
    }

    # ---- registry row handles (sha updates post-write in Phase 2) ----
    byid = {r[0]: i for i, r in enumerate(new_ar)}
    carrier = "automation/scripts/p06_b5_r3_remediate.py"
    new_ar.append(["ART-P06-179", TASK, BATCH, "", MODULE, "REMEDIATION_SCRIPT",
                   carrier, "PYTHON",
                   str(os.path.getsize(f"{ROOT}/{carrier}")), sha256(f"{ROOT}/{carrier}"),
                   "1", T, SID,
                   "P06-B5-R3 整改脚本（复审 P06-B5-R2：e46ea0 miss 路径控制流拆分——v2 折算被误置于 "
                   "if 外；asm 实锚 0xe47e00 JMP 0xe47fa0 为唯一入汇合点跳转，miss 跳过解析+elapsed+"
                   "折算全程（0xe47e05-0xe47f9f），adj 位直接取预存配置槽；analysis.md v3 双路径拆分+"
                   "证据表两行同步+未决项 5 闭环，evidence.json v4/metadata.json v3；EV-P06-018 行"
                   "声明同步；生产事务载体：最终门禁在包络内+包络外零验证器；自带双形状自测/结构自检/"
                   "四类预检守卫；修改均为预存文件，字节级备份回滚覆盖）",
                   "VERIFIED",
                   "ART-P06-105;ART-P06-106;ART-P06-107"])
    assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)

    # ---- evidence row claim sync (EV-P06-018 control-flow wording) ----
    er18 = new_ev[[i for i, r in enumerate(new_ev) if r and r[0] == "EV-P06-018"][0]]
    _old18 = ("status 键空串守卫(0xe47de6 TEST RBX/RBX+0xe47de9 JNZ——非空才 parse，miss 跳过解析)"
              "+分钟窗 ÷60e9 折算→min→429/1005 双文案或放行回写(60s TTL)")
    if _old18 not in er18[8]:
        sys.exit("FATAL: EV-P06-018 claim substring not found")
    er18[8] = er18[8].replace(_old18,
        "status 命中路径：0xe47de6 TEST RBX/RBX+0xe47de9 JNZ 守卫后 parse+分钟窗 ÷60e9 折算→min；"
        "miss(串空) 0xe47e00 JMP 0xe47fa0 跳过 parse 与折算全程、adj 位直接取预存配置值"
        "→429/1005 双文案或放行回写(60s TTL)")
    er18[11] = T
    er18[12] = (er18[12] + "；v4（P06-B5-R3/" + SID + "）：miss 路径控制流声明修正——0xe47e00 "
                "JMP 0xe47fa0 跳过解析与折算全程（v3 表述不完整，复审指正）")
    assert_cols(new_ev, 13, "evidence_registry(new)")

    # ---- issue ----
    def full_issue(iid, itype, title, desc, pri, sev, sol, res, arts, t, sid):
        return [iid, itype, title, desc, "", MODULE, pri, sev, "CLOSED", sid, "",
                sol, res, arts, t, t, t]
    new_issues.append(full_issue("ISSUE-P06-042", "SEMANTIC_ANALYSIS_ERROR",
        "e46ea0 miss 路径控制流未拆分（复审）——折算被误置于 if 外",
        "复审 P06-B5-R2：asm 0xe47deb-0xe47e00 miss 路径直接 JMP 0xe47fa0，跳过解析及后续分钟窗"
        "折算计算（0xe47e05-0xe47f9f 全程）；R2 伪源码把 elapsed 与 adjRpm/adjTpm 折算留在 if 外，"
        "错误表达为 miss 后也执行折算。本方复核坐标逐条成立：0xe47e00 JMP 0xe47fa0 为唯一入汇合点"
        "跳转；命中路径 0xe47ed1 SUB elapsed→0xe47ee9-0xe47f9c 魔数除法+0xe47f92-0xe47f9c CMOVG "
        "min→0xe47f9c 落空 0xe47fa0（存 RSI→[RSP+0xe0]/RCX→[RSP+0xf8]）",
        "P1_HIGH", "MEDIUM",
        "P06-B5-R3：analysis.md v3 按 miss 落点拆分双路径（命中 parse+折算/miss adj=配置值直达"
        "汇合点），证据表 status 键/解析与折算两行同步，未决项 5 闭环（残余 adjRpm/adjTpm 槽位命名"
        "映射置信 B）；evidence.json v4/metadata.json v3；EV-P06-018 行声明同步",
        "已整改：105/106/107 三行随写重算落盘并经登记同步（本事务内更新并经门禁核验）",
        "ART-P06-105;ART-P06-106;ART-P06-107;ART-P06-179", T, SID))
    assert_cols(new_issues, 17, "issue_tracker(new)")

    # ---- project task ----
    new_pt.append([TASK, "P06", "P06-B5 复审整改 R3（e46ea0 miss 路径控制流拆分）",
         "复审 P06-B5-R2：e46ea0 miss 路径 0xe47e00 JMP 0xe47fa0 跳过解析与折算全程（0xe47e05-"
         "0xe47f9f），R2 伪源码折算仍在 if 外。analysis.md v3 双路径拆分+证据表两行+未决项 5 闭环；"
         "evidence.json v4/metadata.json v3；EV-P06-018 同步",
         "P06-B5", "P1_HIGH", "COMPLETED", "AI", "",
         "analysis/function_reports/FUNC-0xe46ea0/analysis.md",
         "automation/scripts/p06_b5_r3_remediate.py;analysis/function_reports/FUNC-0xe46ea0/analysis.md;analysis/function_reports/FUNC-0xe46ea0/metadata.json;analysis/function_reports/FUNC-0xe46ea0/evidence.json;tracking/csv/evidence_registry.csv;automation/validators/p06_registry_validation.json",
         "miss 路径按 asm 拆分（唯一入汇合点跳转实锚）；未决项 5 闭环（槽位命名映射留置信 B）；"
         "三行 v3/v4 重登记；036 v25 快照与本提交树同步；记录时间==定点提交时间",
         T, T,
         "ISSUE-P06-042 CLOSED；R2 其余整改经复审确认符合 ASM"],
        )
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- session history ----
    new_sh.append([SID, "2026-11-26",
         "P06-B5 复审整改 R3（e46ea0 miss 路径控制流拆分）",
         "P06", BATCH, f"{FID_B}",
         "复审指正 R2 只补守卫未拆控制流：e46ea0 miss 路径 0xe47deb-0xe47e00 直接 JMP 0xe47fa0"
         "（唯一入汇合点跳转），0xe47e05-0xe47f9f（解析+elapsed+折算）全程不执行——R2 伪源码把 "
         "elapsed/adjRpm/adjTpm 留在 if 外。本方逐行复核命中路径落点链（0xe47ed1 SUB→0xe47ee9-"
         "0xe47f9c 魔数除法+CMOVG min→0xe47f9c 落空汇合，存 RSI/RCX）后 analysis.md v3 拆分为 "
         "if len(sv) != 0 命中路径（parse+折算）与 else miss 路径（adj=配置值直达汇合点）；证据表 "
         "status 键/解析与折算两行同步；未决项 5 闭环（残余 adjRpm/adjTpm 槽位命名映射置信 B）。"
         "evidence.json v4/metadata.json v3，EV-P06-018 行声明同步。036 v25 快照在 R3 最终文件集"
         "重生成（252 行=提交树登记行数）",
         "automation/scripts/p06_b5_r3_remediate.py;analysis/function_reports/FUNC-0xe46ea0/analysis.md;analysis/function_reports/FUNC-0xe46ea0/metadata.json;analysis/function_reports/FUNC-0xe46ea0/evidence.json;tracking/csv/evidence_registry.csv;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         1, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..042(CLOSED)",
         f"{ROOT}/tracking/session/session_checkpoint.json",
         "P06-B5+：MOD-011 剩余前缀族子批（图片闭包族约 40 对/ParamValidate 前缀族等，AGENTS §8 自适应子批；"
         "纪律沿用）；P05-005 行表回填并行",
         "复现命令：python3 automation/scripts/p06_b5_r3_remediate.py --self-test 与 "
         "--test-no-post-envelope-exit（应 PASS）；git archive HEAD 干净副本运行验证器应 PASS；"
         "objdump 反汇编 0xe47de0-0xe47fb0 段可复核 miss 唯一入汇合点跳转与命中路径落空链；"
         "本提交以 GIT_*_DATE 定点使记录时间==提交时间"],
        )
    assert_cols(new_sh, 14, "session_history(new)")

    # ---- checkpoint / manifest ----
    new_c["status"] = "P06_IN_PROGRESS"
    new_c["current_phase"] = "P06_IN_PROGRESS"
    new_c["last_session_id"] = SID
    new_c["last_completed_task_id"] = TASK
    new_c["current_batch_id"] = BATCH
    new_c["current_module_id"] = MODULE
    new_c["pending_task_ids"] = ["P05-005"]
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = ("P06-B5+：MOD-011 剩余前缀族子批（图片闭包族约 40 对/ParamValidate 前缀族"
     "等，AGENTS §8 自适应子批推进；登记脚本沿用写入前拒绝+回滚验证+拒绝负测纪律；EV 编号零填充惯例延续）；"
     "P05-005 行表回填并行")
    new_c["notes"] = (c.get("notes", "") +
     f" P06-B5-R3（{SID}，2026-11-26）：复审 e46ea0 miss 路径控制流拆分——0xe47e00 JMP 0xe47fa0 "
     f"跳过解析与折算全程，伪源码双路径化+未决项 5 闭环（ISSUE-P06-042）。036 v25 快照同步。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B5-R3 ({SID}): review fix - the e46ea0 miss path in the R2 pseudo-code kept the "
     f"elapsed/adj conversion outside the guard; the asm jumps 0xe47e00 -> 0xe47fa0 (the only jump "
     f"into the join block), so parse + elapsed + conversion never run on a cache miss and the "
     f"adjusted slots take the pre-stored config values directly. analysis.md v3 splits hit/miss "
     f"paths, open item 5 closed (ISSUE-P06-042); evidence.json v4/metadata.json v3; EV-P06-018 synced.")

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: write corrected files + registry (post-write sha) + gate ----
        for rel, blob in report_blobs.items():
            p06_txn.atomic_write(f"{ROOT}/{rel}", blob)
        _notes = {
            "ART-P06-105": ("；v3（P06-B5-R3/{sid}）：miss 路径控制流拆分——0xe47e00 JMP 0xe47fa0 "
                            "跳过解析与折算全程（R2 折算仍在 if 外，复审指正），sha/size 随写入重算"),
            "ART-P06-106": ("；v3（P06-B5-R3/{sid}）：analysis.md 哈希重算（v3 内容修正），"
                            "sha/size 随写入重算"),
            "ART-P06-107": ("；v4（P06-B5-R3/{sid}）：条目声明同步 miss 路径控制流拆分，"
                            "sha/size 随写入重算"),
        }
        for aid, rel, _ver in ROWS:
            r = new_ar[byid[aid]]
            r[8] = str(os.path.getsize(f"{ROOT}/{rel}"))
            r[9] = sha256(f"{ROOT}/{rel}")
            r[10] = NEW_VERSION[aid]
            r[11] = T
            r[12] = SID
            r[13] = r[13] + _notes[aid].format(sid=SID)
            r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: commit remaining tracking files, then the registry ----
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/issue_tracker.csv", p06_txn.rows_to_bytes(new_issues))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv"), 17, "issue_tracker(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/evidence_registry.csv", p06_txn.rows_to_bytes(new_ev))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv"), 13, "evidence_registry(final)")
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

        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r = new_ar[byid2["ART-P06-036"]]
        assert r[10] == "24", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "25"
        r[11] = T
        r[12] = SID
        r[13] = ("VAL-P06-002 验证记录（v25：P06-B5-R3 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                              capture_output=True, text=True)
        if gate.returncode != 0:
            import tempfile
            _dbg = os.path.join(tempfile.mkdtemp(prefix="b5r3gate-"), "gate.json")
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
    print("OK P06-B5-R3 records written with anchor", T)


if __name__ == "__main__":
    main()
