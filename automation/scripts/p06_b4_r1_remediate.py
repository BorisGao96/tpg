#!/usr/bin/env python3
"""P06-B4-R1 remediation: checkFunctionParamExist branch direction corrected
(P06-B4 external review, single semantic finding).

Finding: analysis/function_reports/FUNC-0xe64ce0/analysis.md rendered the
checkFunctionParamExist branch REVERSED. The asm is unambiguous:
  0xe65733 CALL 0xe65820 (checkFunctionParamExist)
  0xe65738 TEST AL,AL
  0xe6573a JZ 0xe6578a        <- AL==0 (false) enters the ERROR return
  0xe6578a..0xe657dc: MOV EAX,1 (bad=true) + reason
  "tool_choice指定的function在tools参数里不存在" (54B @0x112c8a4)
  0xe6573c..0xe65789: 0xe65773 XOR-all-zero = the PASS return (false,"",nil,0)
So checkFunctionParamExist's bool means "tool_choice-referenced functions all
exist in tools" — FALSE triggers the error. The v1 report wrote true->error.
This round corrects: analysis.md (pseudo-code + evidence table + semantics
note), evidence.json entry claim, metadata.json analysis.md hash, and
re-registers ART-P06-131/132/133 as version 2; EV-P06-023 row claim synced.

Registers: ART-P06-150 (this carrier), 036 v21. Closes ISSUE-P06-039.
Other four functions: no rework required by the review (their reports and
registrations are untouched).

ONE-SHOT: four-record-class pre-flight before any write; the final gate runs
INSIDE the BaseException envelope (no validator after # POST-ENVELOPE).
All modified files are pre-existing and covered by byte-level backup/rollback.
Usage: p06_b4_r1_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
"""
import csv, hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261126-029"
TASK = "P06-B4-R1"
BATCH = "P06-B4"
MODULE = "MOD-011"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
FID = "FUNC-0xe64ce0"
DIR = f"analysis/function_reports/{FID}"
TOUCHED = [REG, SNAP,
           f"{DIR}/analysis.md", f"{DIR}/metadata.json", f"{DIR}/evidence.json",
           "tracking/csv/issue_tracker.csv",
           "tracking/csv/evidence_registry.csv",
           "tracking/csv/project_tasks.csv",
           "tracking/csv/session_history.csv",
           "tracking/csv/validation_results.csv",
           "tracking/session/session_checkpoint.json",
           "config/project_manifest.json"]
EV_ROW = "EV-P06-023"
ART_ANALYSIS, ART_META, ART_EVIDENCE = "ART-P06-131", "ART-P06-132", "ART-P06-133"

_HEADER = """// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::{name}
// function_id: {fid}
"""

_A_64CE0 = """# FUNC-0xe64ce0 — `middleware.(*middleware).checkParamRange`（参数范围校验）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkParamRange(c core.Context, p *CompletionsParam 展开参数) (*CompletionsParam, bool, string, error, int)` —— 入参为 CompletionsParam 全字段展开（调用方 duffcopy 传参），返回（回填默认值后的 CompletionsParam 栈返回, 越界 bool, 动态 reason, err, errCode） |
| 源位 | __SRC__（DWARF） |
| 指令数 | 552（entry 0xe64ce0，body_end(excl) 0xe65820，2880B） |
| 调用方 | checkParam（FUNC-0xe5f600 @0xe5fdd1）、checkParamForNoFilter（FUNC-0xe60be0）——B3 已记录调用契约 |

## 语义（伪源码重建；反编译可用，三方一致 E5；v2 修正 function 存在性分支方向）
```go
func (m *middleware) checkParamRange(c, p...) (*CompletionsParam, bool, string, error, int) {{
    is360 := strings.HasPrefix(p.Model, "360GPT") || strings.Index(p.Model, "360gpt") >= 0   // 0xe64d60/0xe64d8c
    if is360 {{
        mc, err, errCode := m.admManageApi.GetModelConfig(c, p.Model)   // fun[1]（0xe64dee）
        if err != nil {{ return nil, false, "", err, errCode }}          // 0xe64e6a duffcopy 栈返回
        dest := mc.SuperParamsDataDetail 默认表                          // newobject 0xe64ea0 + duffcopy 链
        if p.MaxTokens != nil && (*p.MaxTokens <= min || max < *p.MaxTokens) {{
            return nil, true, "max_tokens参数应>" + itoa(min) + "，<=" + itoa(max), nil, 0   // concatstring4 0xe64fc4；返回 (…,1,reason,nil,0) 0xe64fd6
        }}
        if p.Temperature != nil && 越界 {{ "temperature参数应>="+FormatFloat(min,"f",-1,64)+"，<="+… }}   // 0xe6504a FormatFloat
        if p.TopP != nil && 越界       {{ "top_p参数应>="+… }}
        if p.TopK != nil && 越界       {{ "top_k参数应>="+… }}
        if p.RepetitionPenalty != nil && 越界 {{ "repetition_penalty参数应>="+… }}
        _ = p.PresencePenalty; _ = p.FrequencyPenalty          // 仅默认值回填，无范围校验
        if p.NumBeams != nil && 越界   {{ "num_beams参数应>="+… }}
    }}
    // tools 扫描：tools[i].FunctionCall=="function"（0x6e6f6974636e7566）且 ToolChoice==nil → ToolChoice="auto" 装箱
    params := CompletionsParam{{ 全字段来自入参 + 上述默认回填 }}      // 栈上重建
    if !checkFunctionParamExist(params) {{                            // 0xe65733 → 0xe65820；返回语义=「tool_choice
        // 引用的 function 均存在于 tools」的校验通过布尔——false(AL=0) 经 0xe6573a JZ 0xe6578a 进错误返回
        return &params, true, "tool_choice指定的function在tools参数里不存在", nil, 0   // 0xe6578a-0xe657dc（MOV EAX,1 @0xe657bd；54B@0x112c8a4）
    }}
    return &params, false, "", nil, 0                                 // 0xe6573c-0xe65789（0xe65773 全零寄存器 = 通过）
}}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 360GPT 判定 | 0xe64d60 memequal("360GPT")；0xe64d8c strings.Index("360gpt") |
| GetModelConfig | 0xe64dee 间接调用（fun[1]）；duffcopy 栈返回 0xe64e0a/0xe64e6a |
| 默认表 | 0xe64ea0 newobject(SuperParamsDataDetail)；0xe64f8a duffcopy ×11 默认回填 |
| 六项范围 | MaxTokens 0xe64f27 FormatInt+0xe64fc4 concatstring4；Temperature/TopP/TopK/RepetitionPenalty/NumBeams 0xe6504a FormatFloat("f",-1,64)+concatstring4 ×6；分隔 "，<=" 5B@0x10eeedb；文案前缀 20/22/16/16/29/20B @0x1103520/0x1105cc2/0x10fe1a8/0x10fe1b8/0x110f61e/0x1103534 |
| bad 返回 | 0xe64fd6 `MOV EAX,1`（越界 bool=1），reason=(RBX,RCX)，err=nil，errCode=0 |
| tools 扫描 | 伪代码 tools 循环区段：FunctionCall=="function" 判（8B 常量比较）→ ToolChoice="auto" 装箱 |
| function 存在性 | 0xe65733 `CALL 0xe65820`（checkFunctionParamExist）；0xe65738 `TEST AL`；0xe6573a `JZ 0xe6578a`——**false(AL=0) 进错误返回**（0xe6578a 块：0xe657bd `MOV EAX,1`，reason 54B@0x112c8a4 "tool_choice指定的function在tools参数里不存在"，err/errCode 全零）；true(AL≠0) 落 0xe6573c 放行（0xe65773 全零寄存器）。v1 报告将方向写反，本 v2 修正（复审 P06-B4） |
| 放行/参数回填 | 0xe6573c-0xe65789 params 栈重建 + (false,"",nil,0)；0xe6578a-0xe657dc 同型错误返回 |

## 未决问题（置信声明）
1. `checkFunctionParamExist`（FUNC-0xe65820）本批只记录调用契约、返回布尔语义（true=校验通过/false=tool_choice 引用的 function 缺失→错误）与固定 reason（其内部留后续子批）。
2. SuperParamsDataDetail 六项 min/max 的数值语义 = adm_manage_api_entity 默认表（Ghidra DWARF 名，置信 B；数值由 GetModelConfig 运行时提供）。
3. PresencePenalty/FrequencyPenalty 仅默认回填无范围校验（伪代码两处 `== nil → dest 默认` 直通，置信 A）。
4. 非 360GPT 模型跳过全部范围校验与 function 存在性检查（goto 0xe6573c，置信 A）。

## 证据分级
E1 类型/接口（ModelConfigData/SuperParamsDataDetail、CompletionsParam 全字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

_B3_FID_NAMES = {
    "FUNC-0xe46680": "app/internal/router/middleware.(*middleware).freqLimitFunc",
}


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
        sys.exit("usage: p06_b4_r1_remediate.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert T.endswith("Z") and len(T) == 20, T

    # ---- ONE-SHOT pre-flight: FOUR record classes, BEFORE any write ----
    _hits = []
    _it0 = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    if any(r and r[0] == "ISSUE-P06-039" for r in _it0[1:]):
        _hits.append("issue_tracker: ISSUE-P06-039")
    _ar0 = read_csv(f"{ROOT}/{REG}")
    if any(r and r[0] == "ART-P06-150" for r in _ar0[1:]):
        _hits.append("artifact_registry: ART-P06-150")
    _pt0 = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    if any(r and r[0] == TASK for r in _pt0[1:]):
        _hits.append(f"project_tasks: {TASK}")
    _sh0 = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    if any(r and r[0] == SID for r in _sh0[1:]):
        _hits.append(f"session_history: {SID}")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")
    # ---- precondition: the v1 files and rows are in the expected state ----
    _ar00 = {r[0]: r for r in _ar0[1:]}
    for aid in (ART_ANALYSIS, ART_META, ART_EVIDENCE):
        r = _ar00.get(aid)
        if r is None or r[10] != "1" or not r[6].startswith(DIR + "/"):
            sys.exit(f"R1 GUARD: registry row {aid} precondition failed "
                     f"(v={r[10] if r else None}, path={r[6] if r else None})")
    _ev0 = {r[0]: r for r in read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv")[1:]}
    if EV_ROW not in _ev0 or _ev0[EV_ROW][1] != FID:
        sys.exit(f"R1 GUARD: evidence row {EV_ROW} precondition failed")

    # ================= Phase 1: read-only build =================
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry")
    new_ar = [row[:] for row in ar]
    final_rows = len(new_ar) - 1 + 1  # + this carrier

    it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    assert_cols(it, 17, "issue_tracker(pre)")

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

    # ---- corrected analysis.md (deterministic regeneration with the fix) ----
    name = "app/internal/router/middleware.(*middleware).checkParamRange".split(".")[-1]
    analysis_bytes = (_HEADER.format(name=name, fid=FID).encode("utf-8") +
                      _A_64CE0.replace("__SRC__", "middle_param_validate.go:696")
                      .replace("{{", "{").replace("}}", "}").encode("utf-8"))

    # ---- corrected evidence.json (entry claim direction fixed) ----
    evj_path = f"{ROOT}/{DIR}/evidence.json"
    evj = json.loads(open(evj_path, encoding="utf-8").read())
    fixed = False
    for e in evj.get("entries", []):
        if "语义结论见 analysis.md" in e.get("claim", ""):
            e["claim"] = ("语义结论见 analysis.md（证据坐标逐条给出；v2 修正 checkFunctionParamExist "
                          "分支方向：0xe6573a JZ 0xe6578a——false(AL=0) 进错误返回，true 落 0xe6573c 放行）；"
                          "接口/结构体/常量由 ELF 运行时元数据解码互证（Context 槽位表 ART-P06-094 沿革）；"
                          "与 P06-B3 已记录调用契约逐寄存器复核一致")
            fixed = True
    assert fixed, "evidence.json entry claim not found"
    evj["created_at"] = T
    evidence_bytes = (json.dumps(evj, ensure_ascii=False, indent=2) + "\n").encode("utf-8")

    # ---- corrected metadata.json (analysis.md hash recomputed) ----
    mdj_path = f"{ROOT}/{DIR}/metadata.json"
    mdj = json.loads(open(mdj_path, encoding="utf-8").read())
    mdj["files"]["analysis.md"] = {"size": len(analysis_bytes),
                                   "sha256": sha_bytes(analysis_bytes)}
    mdj["created_at"] = T
    metadata_bytes = (json.dumps(mdj, ensure_ascii=False, indent=2) + "\n").encode("utf-8")

    report_blobs = {
        f"{DIR}/analysis.md": analysis_bytes,
        f"{DIR}/metadata.json": metadata_bytes,
        f"{DIR}/evidence.json": evidence_bytes,
    }

    # ---- registry rows: carrier row appended here; the three v2 sha/size
    # updates happen AFTER the corrected files are written (Phase 2) —
    # computing them here would record the pre-write hashes (B3 ordering lesson)
    byid = {r[0]: i for i, r in enumerate(new_ar)}
    for aid, rel in ((ART_ANALYSIS, f"{DIR}/analysis.md"),
                     (ART_META, f"{DIR}/metadata.json"),
                     (ART_EVIDENCE, f"{DIR}/evidence.json")):
        r = new_ar[byid[aid]]
        assert r[6] == rel and r[10] == "1", (aid, r[6], r[10])
    carrier = "automation/scripts/p06_b4_r1_remediate.py"
    new_ar.append(["ART-P06-150", TASK, BATCH, "", MODULE, "REMEDIATION_SCRIPT",
                   carrier, "PYTHON",
                   str(os.path.getsize(f"{ROOT}/{carrier}")), sha256(f"{ROOT}/{carrier}"),
                   "1", T, SID,
                   "P06-B4-R1 整改脚本（单项：checkFunctionParamExist 分支方向语义修正——analysis.md 伪源码/"
                   "证据表/未决项更正、evidence.json 条目同步、metadata.json 哈希重算、131/132/133 三行 v2 重登记、"
                   "EV-P06-023 行声明同步；生产事务载体：最终门禁在包络内+包络外零验证器；自带双形状自测/"
                   "结构自检/四类预检守卫；修改均为预存文件，字节级备份回滚覆盖）",
                   "VERIFIED", "ART-P06-131;ART-P06-132;ART-P06-133"])
    assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)

    # ---- evidence row EV-P06-023 claim sync ----
    er = new_ev[[i for i, r in enumerate(new_ev) if r and r[0] == EV_ROW][0]]
    assert er[1] == FID
    er[8] = ("参数范围校验：360GPT 系六项范围+默认回填+function 存在性"
             "：仅 360GPT 系启用范围校验（非 360GPT goto 直通 0xe6573c）；GetModelConfig→SuperParamsDataDetail 默认表；"
             "max_tokens/temperature/top_p/top_k/repetition_penalty/num_beams 六项越界即 (1, prefix+min+，<=+max)；"
             "presence/frequency penalty 仅默认回填；tools FunctionCall==function→ToolChoice=auto 兜底；"
             "checkFunctionParamExist 返回 false（AL=0，0xe6573a JZ 0xe6578a）→(1, tool_choice指定的function"
             "在tools参数里不存在 54B@0x112c8a4)——true(AL≠0) 落 0xe6573c 放行")
    er[11] = T
    er[12] = (er[12] + "；v2（P06-B4-R1/S-20261126-029）：复审语义修正——分支方向按 asm 更正"
              "（false=错误返回），与 analysis.md v2 同步")
    assert_cols(new_ev, 13, "evidence_registry(new)")

    # ---- issue ----
    def full_issue(iid, itype, title, desc, pri, sev, sol, res, arts, t, sid):
        return [iid, itype, title, desc, "", MODULE, pri, sev, "CLOSED", sid, "",
                sol, res, arts, t, t, t]
    new_issues = [row[:] for row in it]
    new_issues.append(full_issue("ISSUE-P06-039", "SEMANTIC_ANALYSIS_ERROR",
        "FUNC-0xe64ce0 analysis.md 将 checkFunctionParamExist 分支方向写反（true=错误返回，实际 false=错误返回）",
        "复审 P06-B4：0xe65733 CALL 后 0xe65738 TEST AL、0xe6573a JZ 0xe6578a——返回值 false(AL=0) 进入错误返回"
        "（0xe6578a 块 MOV EAX,1 + 固定 reason），true(AL≠0) 落 0xe6573c 放行；v1 报告伪源码与证据表写成 true 报错",
        "P1_HIGH", "HIGH",
        "P06-B4-R1：analysis.md v2（伪源码+证据表+未决项按 asm 更正并显式记录 JZ 方向）；evidence.json 条目同步；"
        "metadata.json analysis.md 哈希重算；ART-P06-131/132/133 v2 重登记；EV-P06-023 行声明同步",
        "已整改：analysis.md v2 与 evidence.json v2 落盘并经登记同步（本事务内更新并经门禁核验）；"
        "其余四函数按复审意见不返工",
        "ART-P06-131;ART-P06-132;ART-P06-133;ART-P06-150", T, SID))
    assert_cols(new_issues, 17, "issue_tracker(new)")

    # ---- project task ----
    new_pt.append([TASK, "P06", "P06-B4 外部复审整改 R1（checkFunctionParamExist 分支方向语义修正）",
         "复审 P06-B4 后提出单项：FUNC-0xe64ce0 analysis.md 将 checkFunctionParamExist 分支方向写反"
         "（false 才是错误返回）。analysis.md/evidence.json/metadata.json 修正并 v2 重登记，EV-P06-023 同步；"
         "其余四函数不返工",
         "P06-B4", "P1_HIGH", "COMPLETED", "AI", "",
         "analysis/function_reports/FUNC-0xe64ce0/analysis.md",
         "automation/scripts/p06_b4_r1_remediate.py;analysis/function_reports/FUNC-0xe64ce0/analysis.md;analysis/function_reports/FUNC-0xe64ce0/metadata.json;analysis/function_reports/FUNC-0xe64ce0/evidence.json;tracking/csv/evidence_registry.csv;automation/validators/p06_registry_validation.json",
         "0xe6573a JZ 0xe6578a 方向按 asm 更正（false=错误返回）；131/132/133 v2 + EV-P06-023 同步；"
         "036 v21 快照与本提交树同步；记录时间==定点提交时间",
         T, T,
         "ISSUE-P06-039 CLOSED；技术分析返工仅 FUNC-0xe64ce0 单函数"],
        )
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- session history ----
    new_sh.append([SID, "2026-11-26",
         "P06-B4 外部复审整改 R1（checkFunctionParamExist 分支方向语义修正）",
         "P06", BATCH, FID,
         "复审 P06-B4 单项闭环：FUNC-0xe64ce0 analysis.md 将 checkFunctionParamExist 分支方向写反——asm 为 "
         "0xe65738 TEST AL + 0xe6573a JZ 0xe6578a（false/AL=0 进错误返回块：MOV EAX,1@0xe657bd + 固定 reason "
         "54B@0x112c8a4；true/AL≠0 落 0xe6573c/0xe65773 全零放行）。修正：analysis.md v2（伪源码 if !exist、"
         "证据表显式记录 JZ 方向、未决项返回语义更正）、evidence.json 条目同步、metadata.json analysis.md 哈希"
         "重算、ART-P06-131/132/133 v2 重登记、EV-P06-023 行声明同步。其余四函数按复审意见不返工。"
         "036 v21 快照在 R1 最终文件集重生成（223 行=提交树登记行数）",
         "automation/scripts/p06_b4_r1_remediate.py;analysis/function_reports/FUNC-0xe64ce0/analysis.md;analysis/function_reports/FUNC-0xe64ce0/metadata.json;analysis/function_reports/FUNC-0xe64ce0/evidence.json;tracking/csv/evidence_registry.csv;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         1, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..039(CLOSED)",
         f"{ROOT}/tracking/session/session_checkpoint.json",
         "P06-B4+：MOD-011 剩余前缀族函数子批（约 251 个，AGENTS §8 自适应子批；纪律沿用）；P05-005 行表回填并行",
         "复现命令：python3 automation/scripts/p06_b4_r1_remediate.py --self-test 与 "
         "--test-no-post-envelope-exit（应 PASS）；git archive HEAD 干净副本运行验证器应 PASS；"
         "objdump 反汇编 0xe65733-0xe657dc 段可复核 JZ 方向；本提交以 GIT_*_DATE 定点使记录时间==提交时间"],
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
    new_c["next_session_plan"] = ("P06-B4+：MOD-011 剩余前缀族函数子批（约 251 个，FreqLimit*/ParamValidate* "
     "及其余中间件前缀，按 AGENTS §8 自适应子批推进；登记脚本沿用写入前拒绝+回滚验证+拒绝负测纪律；EV 编号"
     "零填充惯例延续）；P05-005 行表回填并行")
    new_c["notes"] = (c.get("notes", "") +
     f" P06-B4-R1（{SID}，2026-11-26）：复审 P06-B4 单项闭环——FUNC-0xe64ce0 checkFunctionParamExist 分支方向"
     f"按 asm 更正（false/AL=0 经 0xe6573a JZ 0xe6578a 进错误返回），analysis.md/evidence.json/metadata.json "
     f"修正并 v2 重登记，EV-P06-023 同步（ISSUE-P06-039）；其余四函数不返工。036 v21 快照同步。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B4-R1 ({SID}): single review finding on P06-B4 closed - the FUNC-0xe64ce0 analysis.md had the "
     f"checkFunctionParamExist branch direction reversed; corrected per the asm (0xe6573a JZ 0xe6578a: "
     f"false/AL=0 enters the error return), analysis.md/evidence.json/metadata.json re-registered as v2, "
     f"EV-P06-023 claim synced (ISSUE-P06-039); the other four functions unchanged per the review.")

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: write corrected files + registry + snapshot + gate ----
        for rel, blob in report_blobs.items():
            p06_txn.atomic_write(f"{ROOT}/{rel}", blob)
        for aid, rel in ((ART_ANALYSIS, f"{DIR}/analysis.md"),
                         (ART_META, f"{DIR}/metadata.json"),
                         (ART_EVIDENCE, f"{DIR}/evidence.json")):
            r = new_ar[byid[aid]]
            r[8] = str(os.path.getsize(f"{ROOT}/{rel}"))
            r[9] = sha256(f"{ROOT}/{rel}")
            r[10] = "2"
            r[11] = T
            r[12] = SID
            r[13] = (r[13] + f"；v2（P06-B4-R1/{SID}）：复审语义修正——checkFunctionParamExist 分支方向"
                     "（0xe6573a JZ 0xe6578a，false=错误返回）更正并同步哈希，sha/size 随写入重算")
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
        assert r[10] == "20", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "21"
        r[11] = T
        r[12] = SID
        r[13] = ("VAL-P06-002 验证记录（v21：P06-B4-R1 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                              capture_output=True, text=True)
        if gate.returncode != 0:
            import tempfile
            _dbg = os.path.join(tempfile.mkdtemp(prefix="b4r1gate-"), "gate.json")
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
    print("OK P06-B4-R1 records written with anchor", T)


if __name__ == "__main__":
    main()
