#!/usr/bin/env python3
"""P06-B5-R1 remediation: two review findings on P06-B5.

1. FUNC-0xe646c0 (getMultiModalText): the v1 analysis.md pseudo-code omitted
   the type VALUE comparison. The asm is unambiguous: after the string-type
   assertion (0xe64940 CMP + 0xe64943 JZ), 0xe6495c-0xe64971 loads the value
   (typ=RDX, data=[RAX+8]) and calls runtime.efaceeq (0x4088c0) against the
   static "text" string header @0x1af1ae0 {ptr=0x10ea55f, len=4}; TEST AL +
   0xe64971 JNZ 0xe64991 gates the "text" extraction. So only parts with
   type == "text" are processed — v1 checked the type assertion only.
   Fixed: analysis.md v2 (pseudo-code if t == "text" + evidence table
   coordinates), evidence.json v2 (claim synced), metadata.json v2 (hash
   recomputed) — ART-P06-153/154/155 re-registered.

2. FUNC-0xe49ac0 evidence.json: the function's decompile FAILED but the
   evidence entry claimed E5 with "decompiler" in the source — contradicting
   metadata.decompile_status. Fixed: downgraded to E2, source rewritten
   (asm + runtime metadata + DB call_edges + gopclntab, no decompiler),
   confidence note synced — ART-P06-175 re-registered.

Registers: ART-P06-177 (this carrier), 036 v23. Closes ISSUE-P06-040.
The other three functions: no rework required by the review.

ONE-SHOT: four-record-class pre-flight before any write; the final gate runs
INSIDE the BaseException envelope (no validator after # POST-ENVELOPE).
All modified files are pre-existing and covered by byte-level backup/rollback.
Usage: p06_b5_r1_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
"""
import csv, hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261126-031"
TASK = "P06-B5-R1"
BATCH = "P06-B5"
MODULE = "MOD-011"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
FID_A = "FUNC-0xe646c0"
DIR_A = f"analysis/function_reports/{FID_A}"
FID_B = "FUNC-0xe49ac0"
DIR_B = f"analysis/function_reports/{FID_B}"
TOUCHED = [REG, SNAP,
           f"{DIR_A}/analysis.md", f"{DIR_A}/metadata.json", f"{DIR_A}/evidence.json",
           f"{DIR_B}/evidence.json",
           "tracking/csv/issue_tracker.csv",
           "tracking/csv/evidence_registry.csv",
           "tracking/csv/project_tasks.csv",
           "tracking/csv/session_history.csv",
           "tracking/csv/validation_results.csv",
           "tracking/session/session_checkpoint.json",
           "config/project_manifest.json"]
ART_A_ANALYSIS, ART_A_META, ART_A_EVIDENCE = "ART-P06-153", "ART-P06-154", "ART-P06-155"
ART_B_EVIDENCE = "ART-P06-175"

_HEADER = """// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::{name}
// function_id: {fid}
"""

_A_646C0 = """# FUNC-0xe646c0 — `middleware.getMultiModalText`（多模态文本提取器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getMultiModalText(messages []Message) []string` |
| 源位 | __SRC__（DWARF） |
| 指令数 | 331（entry 0xe646c0，body_end(excl) 0xe64ce0，1568B） |
| 调用方 | getPromptTokens（FUNC-0xe64460 @0xe644cd，P06-B4；文本聚合供 rune 计数） |

## 语义（伪源码重建；反编译可用，三方一致 E5；v2 修正 type=="text" 值比较遗漏）
```go
func getMultiModalText(messages []Message) []string {{
    out := make([]string, 0)
    for _, msg := range messages {{
        switch content := msg.Content.(type) {{          // Content any @Message+0x10（B4 已解码 0x70B 结构）
        case string:                                     // hash 0x778cdb8 分派
            out = append(out, content)
        case []any:                                      // hash 0xd99de76 分派
            for _, part := range content {{
                m := part.(map[string]any)               // 强断言（panicdottypeE 0xe64cac）
                t, ok := m["type"].(string)               // 键 "type" 4B@0x10ea543 @0xe64922；string 断言
                if !ok || t != "text" {{ continue }}      // 0xe64940 CMP+0xe64943 JZ（非 string 跳过）；
                                                          // 0xe6495c-0xe64971 efaceeq(值, 静态 "text" 头
                                                          // @0x1af1ae0{{ptr=0x10ea55f,len=4}})+TEST AL/JNZ——
                                                          // 值 ≠ "text" 跳过（0xe64973-0xe6498c 下一分片）
                if v, ok := m["text"]; ok {{              // 键 "text" 4B@0x10ea55f @0xe649a0
                    if s, ok := v.(string); ok {{         // hash 0x778cdb8 CMP @0xe649c1
                        out = append(out, s)              // growslice 0xe647b5
                    }}
                }}
            }}
        }}
    }}
    return out
}}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Content 分派 | 0xe6472d duffcopy(Message)；slice 型判 0xe6478x（nil→空 slice 出口）；string 型 hash 0x778cdb8 |
| 分片遍历 | []any 循环+map 强断言 panicdottypeE 0xe64cac |
| type 键 | 0xe64922 `LEA RCX,[0x10ea543]`+0xe64929 EDI=4 mapaccess1_faststr；0xe64940 CMP+0xe64943 JZ（非 string 跳过） |
| **type=="text" 值比较** | 0xe6495c `MOV RBX,[RAX+0x8]`+0xe64960 `MOV RAX,RDX`+0xe64963 `LEA RCX,[0x1af1ae0]`（静态 "text" 串头{{ptr=0x10ea55f,len=4}}）+0xe6496a `CALL efaceeq(0x4088c0)`；0xe6496f `TEST AL`+0xe64971 `JNZ 0xe64991`（值=="text" 才继续）；≠"text" 落 0xe64973-0xe6498c 下一分片。v1 报告遗漏该比较，本 v2 修正（复审 P06-B5） |
| text 键 | 0xe649a0 `LEA RCX,[0x10ea55f]`+0xe649a7 EDI=4；0xe649c1 hash CMP→append |
| 追加 | 0xe647b5 growslice（string slice，步长 0x10） |

## 未决问题（置信声明）
1. 与 trimMessagesImgBase64（FUNC-0xe449e0）构成多模态消息处理对：后者裁剪 image_url base64 载荷，本函数只处理 type=="text" 分片（其余类型分片——含 image_url——双跳过，置信 A）。
2. 纯文本 Content（string 型）直取不加工（置信 A）。
3. type 值比较经 runtime.efaceeq（接口相等语义）而非直字符串 memequal——常量侧为静态 eface 装箱（置信 A，asm 直证）。

## 证据分级
E1 类型/接口（Message、map/slice/string hash 分派、静态 "text" eface 常量）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""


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
        sys.exit("usage: p06_b5_r1_remediate.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert T.endswith("Z") and len(T) == 20, T

    # ---- ONE-SHOT pre-flight: FOUR record classes, BEFORE any write ----
    _hits = []
    _it0 = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    if any(r and r[0] == "ISSUE-P06-040" for r in _it0[1:]):
        _hits.append("issue_tracker: ISSUE-P06-040")
    _ar0 = read_csv(f"{ROOT}/{REG}")
    if any(r and r[0] == "ART-P06-177" for r in _ar0[1:]):
        _hits.append("artifact_registry: ART-P06-177")
    _pt0 = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    if any(r and r[0] == TASK for r in _pt0[1:]):
        _hits.append(f"project_tasks: {TASK}")
    _sh0 = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    if any(r and r[0] == SID for r in _sh0[1:]):
        _hits.append(f"session_history: {SID}")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")
    # ---- preconditions: v1 rows in expected state ----
    _ar00 = {r[0]: r for r in _ar0[1:]}
    for aid, rel in ((ART_A_ANALYSIS, f"{DIR_A}/analysis.md"),
                     (ART_A_META, f"{DIR_A}/metadata.json"),
                     (ART_A_EVIDENCE, f"{DIR_A}/evidence.json"),
                     (ART_B_EVIDENCE, f"{DIR_B}/evidence.json")):
        r = _ar00.get(aid)
        if r is None or r[6] != rel or r[10] != "1":
            sys.exit(f"R1 GUARD: registry row {aid} precondition failed "
                     f"(v={r[10] if r else None}, path={r[6] if r else None})")
    _ev0 = {r[0]: r for r in read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv")[1:]}
    if _ev0.get("EV-P06-027", ["?"] * 3)[1] != FID_A or _ev0.get("EV-P06-031", ["?"] * 3)[1] != FID_B:
        sys.exit("R1 GUARD: evidence row precondition failed")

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

    # ---- corrected analysis.md for e646c0 (deterministic regeneration) ----
    name = "app/internal/router/middleware.getMultiModalText".split(".")[-1]
    analysis_bytes = (_HEADER.format(name=name, fid=FID_A).encode("utf-8") +
                      _A_646C0.replace("__SRC__", "middle_param_validate.go:643")
                      .replace("{{", "{").replace("}}", "}").encode("utf-8"))

    # ---- corrected evidence.json for e646c0 ----
    evj_a = json.loads(open(f"{ROOT}/{DIR_A}/evidence.json", encoding="utf-8").read())
    fixed_a = False
    for e in evj_a.get("entries", []):
        if "语义结论见 analysis.md" in e.get("claim", ""):
            e["claim"] = ("语义结论见 analysis.md（证据坐标逐条给出；v2 补正 type==\"text\" 值比较——"
                          "0xe6495c-0xe64971 efaceeq(值, 静态 \"text\" 头 @0x1af1ae0)+TEST AL/JNZ，"
                          "值≠\"text\" 跳过）；接口/结构体/常量由 ELF 运行时元数据解码互证（Context 槽位表 "
                          "ART-P06-094 沿革）；与 P06-B4 已记录调用契约一致")
            fixed_a = True
    assert fixed_a, "e646c0 evidence entry claim not found"
    evj_a["created_at"] = T
    evidence_a = (json.dumps(evj_a, ensure_ascii=False, indent=2) + "\n").encode("utf-8")

    # ---- corrected metadata.json for e646c0 (analysis.md hash recomputed) ----
    mdj_a = json.loads(open(f"{ROOT}/{DIR_A}/metadata.json", encoding="utf-8").read())
    mdj_a["files"]["analysis.md"] = {"size": len(analysis_bytes),
                                     "sha256": sha_bytes(analysis_bytes)}
    mdj_a["created_at"] = T
    metadata_a = (json.dumps(mdj_a, ensure_ascii=False, indent=2) + "\n").encode("utf-8")

    # ---- corrected evidence.json for e49ac0 (E5→E2, source without decompiler) ----
    evj_b_path = f"{ROOT}/{DIR_B}/evidence.json"
    evj_b = json.loads(open(evj_b_path, encoding="utf-8").read())
    fixed_b = False
    for e in evj_b.get("entries", []):
        if e.get("level") == "E5":
            e["level"] = "E2"
            e["claim"] = ("语义结论见 analysis.md（证据坐标逐条给出）；反编译 FAILED（metadata."
                          "decompile_status 如实登记），证据上限为 asm+元数据两方一致；"
                          "接口/结构体/常量由 ELF 运行时元数据解码互证（Context 槽位表 ART-P06-094 沿革）")
            e["source"] = ("asm + runtime type/interface metadata + DB call_edges + gopclntab "
                           "(decompiler FAILED — excluded)")
            fixed_b = True
    assert fixed_b, "e49ac0 E5 entry not found"
    evj_b["created_at"] = T
    evidence_b = (json.dumps(evj_b, ensure_ascii=False, indent=2) + "\n").encode("utf-8")

    report_blobs = {
        f"{DIR_A}/analysis.md": analysis_bytes,
        f"{DIR_A}/metadata.json": metadata_a,
        f"{DIR_A}/evidence.json": evidence_a,
        f"{DIR_B}/evidence.json": evidence_b,
    }

    # ---- registry precondition row handles (sha updates post-write in Phase 2) ----
    byid = {r[0]: i for i, r in enumerate(new_ar)}
    for aid, rel in ((ART_A_ANALYSIS, f"{DIR_A}/analysis.md"),
                     (ART_A_META, f"{DIR_A}/metadata.json"),
                     (ART_A_EVIDENCE, f"{DIR_A}/evidence.json"),
                     (ART_B_EVIDENCE, f"{DIR_B}/evidence.json")):
        r = new_ar[byid[aid]]
        assert r[6] == rel and r[10] == "1", (aid, r[6], r[10])
    carrier = "automation/scripts/p06_b5_r1_remediate.py"
    new_ar.append(["ART-P06-177", TASK, BATCH, "", MODULE, "REMEDIATION_SCRIPT",
                   carrier, "PYTHON",
                   str(os.path.getsize(f"{ROOT}/{carrier}")), sha256(f"{ROOT}/{carrier}"),
                   "1", T, SID,
                   "P06-B5-R1 整改脚本（两项：①e646c0 getMultiModalText 伪源码补正 type==\"text\" 值比较"
                   "（0xe6495c-0xe64971 efaceeq+TEST AL/JNZ，静态 \"text\" 头 @0x1af1ae0）——analysis.md/"
                   "evidence.json/metadata.json v2 重登记；②e49ac0 evidence.json E5→E2 降级并移除 "
                   "decompiler 来源（与 metadata.decompile_status=FAILED 一致）v2 重登记；"
                   "生产事务载体：最终门禁在包络内+包络外零验证器；自带双形状自测/结构自检/四类预检守卫；"
                   "修改均为预存文件，字节级备份回滚覆盖）",
                   "VERIFIED", "ART-P06-153;ART-P06-154;ART-P06-155;ART-P06-175"])
    assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)

    # ---- evidence row claim sync (EV-P06-027 detail + EV-P06-031 note) ----
    er27 = new_ev[[i for i, r in enumerate(new_ev) if r and r[0] == "EV-P06-027"][0]]
    er27[8] = ("多模态文本提取器：Content string 直取；分片仅 type==\"text\"（值比较）取 text 字段拼接"
             "：Message.Content 三型分派（string 直取/[]any 分片/map 强断言 panicdottypeE 0xe64cac）；"
             "type 键 4B@0x10ea543（非 string 跳过 0xe64940）；type 值比较 0xe6495c-0xe64971 "
             "efaceeq(值, 静态 \"text\" 头 @0x1af1ae0)+TEST AL/JNZ（值≠\"text\" 跳过）；text 键 4B@0x10ea55f；"
             "与 trimMessagesImgBase64 构成多模态处理对（image_url 分片被跳过）")
    er27[11] = T
    er27[12] = (er27[12] + "；v2（P06-B5-R1/S-20261126-031）：复审补正 type==\"text\" 值比较坐标，"
                "与 analysis.md v2 同步")
    er31 = new_ev[[i for i, r in enumerate(new_ev) if r and r[0] == "EV-P06-031"][0]]
    assert er31[4] == "E2", er31[4]
    er31[12] = (er31[12] + "；v2（P06-B5-R1/S-20261126-031）：复审对齐——evidence.json 条目 E5→E2、"
                "来源移除 decompiler（与 metadata.decompile_status=FAILED 一致）")
    assert_cols(new_ev, 13, "evidence_registry(new)")

    # ---- issue ----
    def full_issue(iid, itype, title, desc, pri, sev, sol, res, arts, t, sid):
        return [iid, itype, title, desc, "", MODULE, pri, sev, "CLOSED", sid, "",
                sol, res, arts, t, t, t]
    new_issues.append(full_issue("ISSUE-P06-040", "SEMANTIC_ANALYSIS_ERROR",
        "两项：①e646c0 analysis.md 伪源码遗漏 type==\"text\" 值比较；②e49ac0 evidence.json 声明 E5 与反编译 FAILED 矛盾",
        "复审 P06-B5：①getMultiModalText asm 0xe6495c-0xe64971 存在 efaceeq(值, \"text\")+TEST AL/JNZ "
        "值比较，v1 伪源码只检查 type 是否字符串——会把其他类型值分片也纳入处理；②e49ac0 反编译 FAILED "
        "（metadata 已如实登记）但 evidence.json 条目仍 E5 且来源含 decompiler",
        "P1_HIGH", "MEDIUM",
        "P06-B5-R1：①analysis.md v2（伪源码 if !ok || t != \"text\" 补正+证据表坐标）+evidence.json/"
        "metadata.json 同步重登记；②evidence.json 降级 E2、来源移除 decompiler、置信度说明同步重登记；"
        "EV-P06-027/031 行声明同步",
        "已整改：153/154/155/175 四行 v2 落盘并经登记同步（本事务内更新并经门禁核验）；"
        "其余三函数按复审意见不返工",
        "ART-P06-153;ART-P06-154;ART-P06-155;ART-P06-175;ART-P06-177", T, SID))
    assert_cols(new_issues, 17, "issue_tracker(new)")

    # ---- project task ----
    new_pt.append([TASK, "P06", "P06-B5 外部复审整改 R1（type==text 值比较补正+e49ac0 证据分级对齐）",
         "复审 P06-B5 后提出两项：①e646c0 伪源码遗漏 type==\"text\" 值比较（0xe6495c-0xe64971 efaceeq）；"
         "②e49ac0 evidence.json E5 与反编译 FAILED 矛盾。两文件组 v2 重登记并同步 EV 行；其余三函数不返工",
         "P06-B5", "P1_HIGH", "COMPLETED", "AI", "",
         "analysis/function_reports/FUNC-0xe646c0/analysis.md;analysis/function_reports/FUNC-0xe49ac0/evidence.json",
         "automation/scripts/p06_b5_r1_remediate.py;analysis/function_reports/FUNC-0xe646c0/analysis.md;analysis/function_reports/FUNC-0xe646c0/metadata.json;analysis/function_reports/FUNC-0xe646c0/evidence.json;analysis/function_reports/FUNC-0xe49ac0/evidence.json;tracking/csv/evidence_registry.csv;automation/validators/p06_registry_validation.json",
         "0xe6495c-0xe64971 efaceeq 值比较按 asm 补正；e49ac0 证据降级 E2（来源移除 decompiler）；"
         "153/154/155/175 v2 重登记；036 v23 快照与本提交树同步；记录时间==定点提交时间",
         T, T,
         "ISSUE-P06-040 CLOSED；技术分析返工仅两处声明面"],
        )
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- session history ----
    new_sh.append([SID, "2026-11-26",
         "P06-B5 外部复审整改 R1（type==text 值比较补正+e49ac0 证据分级对齐）",
         "P06", BATCH, f"{FID_A};{FID_B}",
         "复审 P06-B5 两项闭环：①getMultiModalText asm 0xe6495c-0xe64971 为 efaceeq(值, 静态 \"text\" 头 "
         "@0x1af1ae0{{ptr=0x10ea55f,len=4}})+TEST AL+0xe64971 JNZ——type 值必须等于 \"text\" 才取 text 字段，"
         "analysis.md v2 伪源码补正（if !ok || t != \"text\" continue）并显式记录比较坐标；"
         "②e49ac0 反编译 FAILED 但 evidence.json 条目 E5 且来源含 decompiler——降级 E2、来源改写为 "
         "asm+运行时元数据+DB 调用边+gopclntab（排除 decompiler）、置信度说明同步。四行 v2 重登记"
         "（153/154/155/175），EV-P06-027/031 行同步。其余三函数不返工。036 v23 快照在 R1 最终文件集重生成"
         "（250 行=提交树登记行数）",
         "automation/scripts/p06_b5_r1_remediate.py;analysis/function_reports/FUNC-0xe646c0/analysis.md;analysis/function_reports/FUNC-0xe646c0/metadata.json;analysis/function_reports/FUNC-0xe646c0/evidence.json;analysis/function_reports/FUNC-0xe49ac0/evidence.json;tracking/csv/evidence_registry.csv;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         2, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..040(CLOSED)",
         f"{ROOT}/tracking/session/session_checkpoint.json",
         "P06-B5+：MOD-011 剩余前缀族子批（图片闭包族约 40 对/ParamValidate 前缀族等，AGENTS §8 自适应子批；"
         "纪律沿用）；P05-005 行表回填并行",
         "复现命令：python3 automation/scripts/p06_b5_r1_remediate.py --self-test 与 "
         "--test-no-post-envelope-exit（应 PASS）；git archive HEAD 干净副本运行验证器应 PASS；"
         "objdump 反汇编 0xe64940-0xe6499e 段可复核 efaceeq 值比较；本提交以 GIT_*_DATE 定点使记录时间==提交时间"],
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
     f" P06-B5-R1（{SID}，2026-11-26）：复审 P06-B5 两项闭环——①e646c0 补正 type==\"text\" 值比较"
     f"（efaceeq 坐标落档）；②e49ac0 evidence.json 降级 E2 与 FAILED 一致（ISSUE-P06-040）。036 v23 快照同步。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B5-R1 ({SID}): two review findings closed - (1) the getMultiModalText analysis.md now includes "
     f"the type==\"text\" value comparison (0xe6495c-0xe64971 efaceeq against the static \"text\" header); "
     f"(2) the e49ac0 evidence.json downgraded E5->E2 with the decompiler removed from the source line, "
     f"consistent with its FAILED decompile status (ISSUE-P06-040); four artifact rows re-registered v2.")

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: write corrected files + registry (post-write sha) + gate ----
        for rel, blob in report_blobs.items():
            p06_txn.atomic_write(f"{ROOT}/{rel}", blob)
        for aid, rel in ((ART_A_ANALYSIS, f"{DIR_A}/analysis.md"),
                         (ART_A_META, f"{DIR_A}/metadata.json"),
                         (ART_A_EVIDENCE, f"{DIR_A}/evidence.json"),
                         (ART_B_EVIDENCE, f"{DIR_B}/evidence.json")):
            r = new_ar[byid[aid]]
            r[8] = str(os.path.getsize(f"{ROOT}/{rel}"))
            r[9] = sha256(f"{ROOT}/{rel}")
            r[10] = "2"
            r[11] = T
            r[12] = SID
            if aid == ART_A_ANALYSIS:
                r[13] = (r[13] + f"；v2（P06-B5-R1/{SID}）：复审补正 type==\"text\" 值比较"
                         "（0xe6495c-0xe64971 efaceeq+TEST AL/JNZ）——伪源码与证据表同步，sha/size 随写入重算")
            elif aid == ART_A_EVIDENCE:
                r[13] = (r[13] + f"；v2（P06-B5-R1/{SID}）：条目声明同步 type==\"text\" 值比较坐标，"
                         "sha/size 随写入重算")
            elif aid == ART_A_META:
                r[13] = (r[13] + f"；v2（P06-B5-R1/{SID}）：analysis.md 哈希重算（v2 内容修正），"
                         "sha/size 随写入重算")
            else:
                r[13] = (r[13] + f"；v2（P06-B5-R1/{SID}）：E5→E2 降级+来源移除 decompiler"
                         "（与 metadata.decompile_status=FAILED 一致），sha/size 随写入重算")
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
        assert r[10] == "22", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "23"
        r[11] = T
        r[12] = SID
        r[13] = ("VAL-P06-002 验证记录（v23：P06-B5-R1 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                              capture_output=True, text=True)
        if gate.returncode != 0:
            import tempfile
            _dbg = os.path.join(tempfile.mkdtemp(prefix="b5r1gate-"), "gate.json")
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
    print("OK P06-B5-R1 records written with anchor", T)


if __name__ == "__main__":
    main()
