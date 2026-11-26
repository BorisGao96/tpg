#!/usr/bin/env python3
"""P06-B5-R4 remediation: review finding on P06-B5-R3 (e46ea0 RPM/TPM mapping).

FUNC-0xe46ea0: the pseudo-code branch variables were name-flipped while the
trailing open item said the slot mapping was unresolved — self-contradictory.
Verified against the asm (auditor mapping confirmed, now pinned A):
- [RSP+0xf8] = adjRpm (request-count left): loaded at 0xe48125, TEST at
  0xe4812d, JLE 0xe483fc -> the "hit minute req limit req_count" 429 path;
- [RSP+0xe0] = adjTpm (token left): loaded at 0xe48136, compared at
  0xe48146 against needed [RSP+0x158] (JGE 0xe4829b passes), and used as
  the token_count Sprintf argument at 0xe481dc;
- 0xe4814f TEST RAX,RAX re-uses RAX = [RSP+0xf8] (RPM) for the inner <= 0
  check inside the token branch (v1 had THAT name right);
- pairing chains pinned: parts[0] -> [RSP+0xf0] (0xe47e6a) with rpm config
  [RSP+0xe8] (0xe47ee9) -> RCX -> [RSP+0xf8]; parts[1] -> [RSP+0xd8]
  (0xe47eaa) with tpm config [RSP+0xc8] (0xe47f42) -> RSI -> [RSP+0xe0];
  parts[2] -> RAX = ts0 (SUB 0xe47ed9). The conversion line and the miss
  else-branch were already correctly paired — only the downstream branch
  names were flipped.
Fixed: analysis.md v4 (branch renames + slot pins in init/conversion/join
comments + evidence-table rows + open item 5 fully closed), evidence.json v5
(claim synced), metadata.json v4 (hash recomputed) — ART-P06-105/106/107
re-registered. EV-P06-018 note synced. The R3 miss-path split is retained
unchanged (review: no rollback needed).

Registers: ART-P06-180 (this carrier), 036 v26. Closes ISSUE-P06-043.

ONE-SHOT: four-record-class pre-flight before any write; the final gate runs
INSIDE the BaseException envelope (no validator after # POST-ENVELOPE).
All modified files are pre-existing and covered by byte-level backup/rollback.
Usage: p06_b5_r4_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
"""
import csv, hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261126-034"
TASK = "P06-B5-R4"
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
ROWS = [("ART-P06-105", f"{DIR_B}/analysis.md", "3"),
        ("ART-P06-106", f"{DIR_B}/metadata.json", "3"),
        ("ART-P06-107", f"{DIR_B}/evidence.json", "4")]
NEW_VERSION = {"ART-P06-105": "4", "ART-P06-106": "4", "ART-P06-107": "5"}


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
        sys.exit("usage: p06_b5_r4_remediate.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert T.endswith("Z") and len(T) == 20, T

    # ---- ONE-SHOT pre-flight: FOUR record classes, BEFORE any write ----
    _hits = []
    _it0 = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    if any(r and r[0] == "ISSUE-P06-043" for r in _it0[1:]):
        _hits.append("issue_tracker: ISSUE-P06-043")
    _ar0 = read_csv(f"{ROOT}/{REG}")
    if any(r and r[0] == "ART-P06-180" for r in _ar0[1:]):
        _hits.append("artifact_registry: ART-P06-180")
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
            sys.exit(f"R4 GUARD: registry row {aid} precondition failed "
                     f"(v={r[10] if r else None}, path={r[6] if r else None})")
        if r[9] != sha256(f"{ROOT}/{rel}"):
            sys.exit(f"R4 GUARD: registry row {aid} sha does not match file on disk")
    _ev0 = {r[0]: r for r in read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv")[1:]}
    if _ev0.get("EV-P06-018", ["?"] * 5)[1] != FID_B or _ev0["EV-P06-018"][4] != "E2":
        sys.exit("R4 GUARD: evidence row precondition failed for EV-P06-018")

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

    # ---- corrected analysis.md for e46ea0 (RPM/TPM names + slot pins) ----
    b_lines = open(f"{ROOT}/{DIR_B}/analysis.md", encoding="utf-8").read().split("\n")
    # init line: pin config slots
    b_lines = replace_line(b_lines, "rpm, tpm := 100, 120000", [
        "    rpm, tpm := 100, 120000                                   // 0xe475fa-0xe475ff（ECX=0x64=100=rpm 配置→[RSP+0xe8]/EBX=0x1d4c0=120000=tpm 配置→[RSP+0xc8]；v4 槽位追认）",
    ], "e46ea0/初始化行")
    # conversion line: pin pairing chains
    b_lines = replace_line(b_lines, "adjRpm = min(rpm 配置", [
        "        adjRpm = min(rpm 配置, rpm0 + elapsed 折算); adjTpm = min(tpm 配置, tpm0 + elapsed 折算)   // ÷60e9 魔数除法 0xe47ee9-0xe47f9c + CMOVG 取 min（仅命中路径；0xe47f9c 落空入汇合点；v4 配对实锚：rpm0=[RSP+0xf0]（0xe47e6a 存）×rpm 配置 [RSP+0xe8]（0xe47ee9 取）→min 0xe47f92→RCX→[RSP+0xf8]；tpm0=[RSP+0xd8]（0xe47eaa 存）×tpm 配置 [RSP+0xc8]（0xe47f42 取）→min 0xe47f99→RSI→[RSP+0xe0]）",
    ], "e46ea0/折算行")
    # join comment: pin slot->name mapping
    b_lines = replace_line(b_lines, "0xe47fa0 汇合：RSI", [
        "    // 0xe47fa0 汇合：RSI→[RSP+0xe0]=adjTpm/RCX→[RSP+0xf8]=adjRpm（命中=CMOVG 折算结果；miss=配置值；槽位用途经下游分支追认 0xe48125/0xe48136，v4）",
    ], "e46ea0/汇合注释行")
    # branch renames (downstream usage; conversion/else lines above stay as-is)
    b_lines = replace_line(b_lines, "if adjTpm <= 0 {", [
        "    if adjRpm <= 0 {                                          // 0xe48125-0xe48130（读 [RSP+0xf8]=RPM 槽；v4 修正 v1-v3 的 adjTpm 误名，复审 P06-B5-R3）",
    ], "e46ea0/次数分支行")
    b_lines = replace_line(b_lines, "\"hit minute req limit req_count:%d\", adjTpm)", [
        "        logger.log(fmt.Sprintf(\"hit minute req limit req_count:%d\", adjRpm))    // 0xe483fc-0xe484b9（33B@0x11153fe）",
    ], "e46ea0/次数文案行")
    b_lines = replace_line(b_lines, "if adjRpm < needed {", [
        "    if adjTpm < needed {                                      // 0xe48136-0xe48149（读 [RSP+0xe0]=TPM 槽 vs [RSP+0x158]=needed；JGE 0xe4829b 放行）",
    ], "e46ea0/token分支行")
    b_lines = replace_line(b_lines, "0xe48152→0xe483fc） }", [
        "        if adjRpm <= 0 { → 同 429/1005 次数路径（0xe4814f TEST RAX 复用 [RSP+0xf8]=RPM；0xe48152→0xe483fc） }",
    ], "e46ea0/内层检查行")
    b_lines = replace_line(b_lines, "\"hit minute token limit prompt_token", [
        "        logger.log(fmt.Sprintf(\"hit minute token limit prompt_token:%d,max_token:%d,token_count:%d\", ...))  // 0xe48158-0xe48220（66B@0x113385d；token_count 实参 [RSP+0xe0]=adjTpm @0xe481dc）",
    ], "e46ea0/token文案行")
    # evidence-table rows: pin slot loads
    b_lines = replace_line(b_lines, "| token 超限 |", [
        "| token 超限 | 0xe48136 读 [RSP+0xe0]=adjTpm 槽 vs 0xe4813e [RSP+0x158]=needed；0xe48146 CMP+0xe48149 JGE 放行；0xe48220 Sprintf 66B@0x113385d（token_count 实参 [RSP+0xe0] @0xe481dc）；0xe4827c 返回 (0x1ad,0x3ed,39B@0x111e218)；v4 修正 v1-v3 的 adjRpm 误名（复审 P06-B5-R3） |",
    ], "e46ea0/token超限行")
    b_lines = replace_line(b_lines, "| 次数超限 |", [
        "| 次数超限 | 0xe48125 读 [RSP+0xf8]=adjRpm 槽+0xe4812d TEST+0xe48130 JLE→0xe483fc；0xe48446 Sprintf 33B@0x11153fe；0xe484be 返回 (0x1ad,0x3ed,37B@0x111b260)；SetNX 拒绝路径 0xe484dd-0xe4857f（0xe4850d Sprintf 20B@0x11034e4，同返回）；v4 修正 v1-v3 的 adjTpm 误名（复审 P06-B5-R3） |",
    ], "e46ea0/次数超限行")
    # open item 5: mapping resolved (A)
    b_lines = replace_line(b_lines, "5.（v3 闭环", [
        "5.（v4 全闭环：R2 指正控制流/R3 指正映射）miss 路径控制流已实锚：0xe47e00 `JMP 0xe47fa0` 为唯一入汇合点跳转，0xe47e05-0xe47f9f（解析+elapsed+折算）miss 全程不执行。槽位映射已追认（v4，置信 A）：[RSP+0xf8]=adjRpm——0xe48125 读取/0xe4812d TEST/0xe48130 JLE 次数路径；[RSP+0xe0]=adjTpm——0xe48136 读取 vs needed/0xe48149 JGE 放行、0xe481dc 作 token_count 实参；0xe4814f TEST RAX 复用 [RSP+0xf8]（RPM）。配对链：rpm0 [RSP+0xf0]（0xe47e6a）×rpm 配置 [RSP+0xe8]（0xe47ee9）→RCX；tpm0 [RSP+0xd8]（0xe47eaa）×tpm 配置 [RSP+0xc8]（0xe47f42）→RSI。",
    ], "e46ea0/未决5行")
    analysis_b = ("\n".join(b_lines)).encode("utf-8")

    # ---- corrected evidence.json for e46ea0 (claim: mapping pinned) ----
    evj_b = json.loads(open(f"{ROOT}/{DIR_B}/evidence.json", encoding="utf-8").read())
    fixed_b = 0
    for e in evj_b.get("entries", []):
        if e.get("claim", "").startswith("语义结论见 analysis.md"):
            e["claim"] = ("语义结论见 analysis.md（证据坐标逐条给出；v4 miss 路径控制流拆分——"
                          "守卫 0xe47de6 TEST RBX,RBX+0xe47de9 JNZ 后，命中路径 parse+elapsed+÷60e9 折算"
                          "（0xe47e05-0xe47f9f），miss 0xe47e00 JMP 0xe47fa0（唯一入汇合点跳转）全程跳过、"
                          "adj 位直接取预存配置槽；v5 adjRpm/adjTpm 槽位映射追认（置信 A）——"
                          "[RSP+0xf8]=adjRpm（0xe48125 读/0xe48130 JLE 次数路径）、[RSP+0xe0]=adjTpm"
                          "（0xe48136 读 vs needed/0xe481dc token_count 实参），v1-v3 伪源码分支误名，"
                          "复审 P06-B5-R3 指正）；反编译 FAILED（metadata.decompile_status 如实登记），"
                          "证据上限为 asm+元数据两方一致；接口/结构体/常量由 ELF 运行时元数据解码互证"
                          "（Context 槽位表 ART-P06-094 沿革）；跨批依赖与未决问题显式记录")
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
    carrier = "automation/scripts/p06_b5_r4_remediate.py"
    new_ar.append(["ART-P06-180", TASK, BATCH, "", MODULE, "REMEDIATION_SCRIPT",
                   carrier, "PYTHON",
                   str(os.path.getsize(f"{ROOT}/{carrier}")), sha256(f"{ROOT}/{carrier}"),
                   "1", T, SID,
                   "P06-B5-R4 整改脚本（复审 P06-B5-R3：e46ea0 adjRpm/adjTpm 槽位映射追认并修正分支"
                   "误名——asm 实锚 [RSP+0xf8]=adjRpm（0xe48125 读/0xe4812d TEST/0xe48130 JLE 次数"
                   "路径）、[RSP+0xe0]=adjTpm（0xe48136 读 vs needed/0xe48149 JGE 放行/0xe481dc "
                   "token_count 实参）、0xe4814f TEST RAX 复用 RPM；配对链 rpm0 [RSP+0xf0]×配置 "
                   "[RSP+0xe8]→RCX、tpm0 [RSP+0xd8]×配置 [RSP+0xc8]→RSI（折算行/else 行配对本就正确，"
                   "仅下游分支名翻转）；analysis.md v4 分支改名+初始化/折算/汇合注释槽位钉扎+证据表两行"
                   "+未决项 5 全闭环（置信 A）；evidence.json v5/metadata.json v4；EV-P06-018 行同步；"
                   "R3 miss 控制流拆分保留不回退；生产事务载体：最终门禁在包络内+包络外零验证器；"
                   "自带双形状自测/结构自检/四类预检守卫；修改均为预存文件，字节级备份回滚覆盖）",
                   "VERIFIED",
                   "ART-P06-105;ART-P06-106;ART-P06-107"])
    assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)

    # ---- evidence row note sync (EV-P06-018) ----
    er18 = new_ev[[i for i, r in enumerate(new_ev) if r and r[0] == "EV-P06-018"][0]]
    er18[11] = T
    er18[12] = (er18[12] + "；v5（P06-B5-R4/" + SID + "）：adjRpm/adjTpm 槽位映射追认——"
                "[RSP+0xf8]=RPM/[RSP+0xe0]=TPM（下游分支读取实锚 0xe48125/0xe48136/0xe481dc），"
                "伪源码分支误名修正（复审指正）")
    assert_cols(new_ev, 13, "evidence_registry(new)")

    # ---- issue ----
    def full_issue(iid, itype, title, desc, pri, sev, sol, res, arts, t, sid):
        return [iid, itype, title, desc, "", MODULE, pri, sev, "CLOSED", sid, "",
                sol, res, arts, t, t, t]
    new_issues.append(full_issue("ISSUE-P06-043", "SEMANTIC_ANALYSIS_ERROR",
        "e46ea0 adjRpm/adjTpm 槽位映射误名（复审）——伪源码分支与未决项自相矛盾",
        "复审 P06-B5-R3：RPM/TPM 语义映射写反——伪源码把 adjTpm<=0 写成请求次数超限判断、"
        "adjRpm<needed 写成 token 超限判断，而未决项 5 又将槽位映射留作未决，前后矛盾。"
        "按 ASM 分支用途 [RSP+0xf8] 是 RPM（请求次数限制）、[RSP+0xe0] 是 TPM（token 限制）。"
        "本方逐行实锚：0xe48125 MOV RAX,[RSP+0xf8]→0xe4812d TEST→0xe48130 JLE→0xe483fc 次数"
        "路径（req_count 文案）；0xe48136 MOV RCX,[RSP+0xe0] vs 0xe4813e [RSP+0x158]=needed→"
        "0xe48146 CMP/0xe48149 JGE 放行→0xe481dc 作 token_count Sprintf 实参；0xe4814f TEST "
        "RAX 复用 [RSP+0xf8]（内层次数检查）；配对链 rpm0 [RSP+0xf0]（0xe47e6a）×rpm 配置 "
        "[RSP+0xe8]（0xe47ee9）→RCX→[RSP+0xf8]、tpm0 [RSP+0xd8]（0xe47eaa）×tpm 配置 [RSP+0xc8]"
        "（0xe47f42）→RSI→[RSP+0xe0]——折算行/else 行配对本就正确，仅下游分支名翻转",
        "P1_HIGH", "MEDIUM",
        "P06-B5-R4：analysis.md v4——分支改名（0xe4812d 块 adjTpm→adjRpm、0xe48146 块 adjRpm→"
        "adjTpm、内层 0xe48152 保持 adjRpm）+初始化/折算/汇合注释槽位钉扎+证据表 token/次数两行"
        "槽位读取坐标+未决项 5 全闭环（置信 A）；evidence.json v5/metadata.json v4；"
        "EV-P06-018 行同步；R3 miss 控制流拆分保留不回退",
        "已整改：105/106/107 三行随写重算落盘并经登记同步（本事务内更新并经门禁核验）",
        "ART-P06-105;ART-P06-106;ART-P06-107;ART-P06-180", T, SID))
    assert_cols(new_issues, 17, "issue_tracker(new)")

    # ---- project task ----
    new_pt.append([TASK, "P06", "P06-B5 复审整改 R4（e46ea0 adjRpm/adjTpm 槽位映射追认）",
         "复审 P06-B5-R3：[RSP+0xf8]=RPM/[RSP+0xe0]=TPM——伪源码分支误名与未决项矛盾。"
         "本方下游分支读取逐行实锚（0xe48125/0xe48136/0xe481dc/0xe4814f）后 analysis.md v4 分支"
         "改名+全链槽位钉扎+未决项 5 全闭环；evidence.json v5/metadata.json v4；EV-P06-018 同步；"
         "R3 miss 控制流不回退",
         "P06-B5", "P1_HIGH", "COMPLETED", "AI", "",
         "analysis/function_reports/FUNC-0xe46ea0/analysis.md",
         "automation/scripts/p06_b5_r4_remediate.py;analysis/function_reports/FUNC-0xe46ea0/analysis.md;analysis/function_reports/FUNC-0xe46ea0/metadata.json;analysis/function_reports/FUNC-0xe46ea0/evidence.json;tracking/csv/evidence_registry.csv;automation/validators/p06_registry_validation.json",
         "槽位映射按分支用途追认（次数分支读 [RSP+0xf8]/token 分支读 [RSP+0xe0]）；未决项 5 全闭环"
         "（置信 A）；三行 v4/v5 重登记；036 v26 快照与本提交树同步；记录时间==定点提交时间",
         T, T,
         "ISSUE-P06-043 CLOSED；R3 miss 控制流拆分经复审确认无需回退"],
        )
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- session history ----
    new_sh.append([SID, "2026-11-26",
         "P06-B5 复审整改 R4（e46ea0 adjRpm/adjTpm 槽位映射追认）",
         "P06", BATCH, f"{FID_B}",
         "复审指正伪源码分支误名与未决项自相矛盾：[RSP+0xf8] 是 RPM（请求次数限制）、[RSP+0xe0] "
         "是 TPM（token 限制）。本方逐行实锚下游分支读取：0xe48125 MOV RAX,[RSP+0xf8]→0xe4812d "
         "TEST→0xe48130 JLE→次数路径；0xe48136 MOV RCX,[RSP+0xe0] vs [RSP+0x158]=needed→"
         "0xe48149 JGE 放行→0xe481dc token_count 实参；0xe4814f TEST RAX 复用 [RSP+0xf8]；"
         "配对链 rpm0 [RSP+0xf0]×[RSP+0xe8]→RCX→[RSP+0xf8]、tpm0 [RSP+0xd8]×[RSP+0xc8]→RSI→"
         "[RSP+0xe0]（0xe47e6a/0xe47eaa 存、0xe47ee9/0xe47f42 取、0xe47f92/0xe47f99 min）——"
         "折算行/else 行配对本就正确，仅下游分支名翻转。analysis.md v4：分支改名（0xe4812d 块 "
         "adjTpm→adjRpm、0xe48146 块 adjRpm→adjTpm）+初始化/折算/汇合注释槽位钉扎+证据表两行+"
         "未决项 5 全闭环（置信 A）。evidence.json v5/metadata.json v4，EV-P06-018 行同步；"
         "R3 miss 控制流拆分保留不回退。036 v26 快照在 R4 最终文件集重生成（253 行=提交树登记行数）",
         "automation/scripts/p06_b5_r4_remediate.py;analysis/function_reports/FUNC-0xe46ea0/analysis.md;analysis/function_reports/FUNC-0xe46ea0/metadata.json;analysis/function_reports/FUNC-0xe46ea0/evidence.json;tracking/csv/evidence_registry.csv;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         1, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..043(CLOSED)",
         f"{ROOT}/tracking/session/session_checkpoint.json",
         "P06-B5+：MOD-011 剩余前缀族子批（图片闭包族约 40 对/ParamValidate 前缀族等，AGENTS §8 自适应子批；"
         "纪律沿用）；P05-005 行表回填并行",
         "复现命令：python3 automation/scripts/p06_b5_r4_remediate.py --self-test 与 "
         "--test-no-post-envelope-exit（应 PASS）；git archive HEAD 干净副本运行验证器应 PASS；"
         "objdump 反汇编 0xe48120-0xe48290 段可复核分支槽位读取（0xe48125/0xe48136/0xe481dc/"
         "0xe4814f）；本提交以 GIT_*_DATE 定点使记录时间==提交时间"],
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
     f" P06-B5-R4（{SID}，2026-11-26）：复审 e46ea0 adjRpm/adjTpm 槽位映射追认——[RSP+0xf8]=RPM/"
     f"[RSP+0xe0]=TPM（下游分支读取实锚），分支误名修正+未决项 5 全闭环（ISSUE-P06-043）。"
     f"036 v26 快照同步。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B5-R4 ({SID}): review fix - e46ea0 slot mapping pinned per branch usage: "
     f"[RSP+0xf8]=adjRpm (request-count, 0xe48125/TEST/JLE -> req-limit 429), [RSP+0xe0]=adjTpm "
     f"(token, 0xe48136 vs needed/JGE pass, token_count argument at 0xe481dc); the v1-v3 branch "
     f"names were flipped and contradicting the open item - analysis.md v4 renames branches and "
     f"closes open item 5 at confidence A (ISSUE-P06-043); the R3 miss-path split is retained.")

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: write corrected files + registry (post-write sha) + gate ----
        for rel, blob in report_blobs.items():
            p06_txn.atomic_write(f"{ROOT}/{rel}", blob)
        _notes = {
            "ART-P06-105": ("；v4（P06-B5-R4/{sid}）：adjRpm/adjTpm 槽位映射追认——[RSP+0xf8]=RPM/"
                            "[RSP+0xe0]=TPM（下游分支读取实锚），分支误名修正+未决项 5 全闭环（置信 A），"
                            "sha/size 随写入重算"),
            "ART-P06-106": ("；v4（P06-B5-R4/{sid}）：analysis.md 哈希重算（v4 内容修正），"
                            "sha/size 随写入重算"),
            "ART-P06-107": ("；v5（P06-B5-R4/{sid}）：条目声明同步槽位映射追认，sha/size 随写入重算"),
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
        assert r[10] == "25", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "26"
        r[11] = T
        r[12] = SID
        r[13] = ("VAL-P06-002 验证记录（v26：P06-B5-R4 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                              capture_output=True, text=True)
        if gate.returncode != 0:
            import tempfile
            _dbg = os.path.join(tempfile.mkdtemp(prefix="b5r4gate-"), "gate.json")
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
    print("OK P06-B5-R4 records written with anchor", T)


if __name__ == "__main__":
    main()
