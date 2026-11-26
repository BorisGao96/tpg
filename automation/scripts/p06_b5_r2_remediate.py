#!/usr/bin/env python3
"""P06-B5-R2 remediation: review finding on P06-B5/B5-R1 + same-class sweep.

1. FUNC-0xe49ac0 (checkApikeyLimitForImages, review-mandated): the v1
   analysis.md wrote the cache branch as `if err2 != nil` — the asm is
   unambiguous: after cache.Get (0xe4a0ae), 0xe4a0b1 `TEST RBX,RBX` tests the
   RETURNED STRING LENGTH (RBX=str.len; the error return RCX/RDI is never
   tested) and 0xe4a0b4 `JNZ 0xe4a0d0` enters the strings.Split/ParseInt block
   only when non-empty; the len==0 fall-through (0xe4a0b6-0xe4a0cb) sets both
   defaults 10000 (R10D/ESI=0x2710), zeroes EAX/R8/ECX/R9 and jumps to the
   main path at 0xe4a23b. v1 inverted the semantics (parse "on error").
   Fixed: analysis.md v2 (pseudo-code if len(v) != 0 + evidence-table row),
   evidence.json v3 (claim synced), metadata.json v2 (hash recomputed) —
   ART-P06-173/174/175 re-registered.

2. Same-class sweep (all cache.Get sites in MOD-011 reports verified against
   asm):
   - FUNC-0xe46ea0: the asm has the SAME empty-string guard (0xe47de6
     `TEST RBX,RBX` + 0xe47de9 `JNZ 0xe47e05`; len==0 fall-through
     0xe47deb-0xe47e00 loads pre-stored config slots -> JMP 0xe47fa0, skipping
     the parse) but v1 wrote an unconditional strings.Split(Get(...), "_").
     Fixed: analysis.md v2 (guard added + open item for the miss-path
     semantics), evidence.json v3, metadata.json v2 — ART-P06-105/106/107.
   - FUNC-0xe46ea0 evidence.json still claimed E5 with "decompiler(4/5)" in
     the source while metadata.decompile_status=FAILED and the pseudocode
     artifact is a failure marker — the same contradiction review ruled on
     e49ac0 in R1 (E5 -> E2, decompiler removed from source). Fixed in the
     same v3 rewrite.
   - Verified CORRECT and untouched: e58580 (limiter.Limit err branch —
     0xe58a85 TEST RBX tests err.tab, 0xe58a88 JZ 0xe58f76 skips the heal
     block on err==nil, matching the report), e45320 (license gate is a real
     value compare: 0xe458eb `CMP RBX,1` + 0xe458f1 `CMP byte[RAX],'1'`),
     and the 14 B1/B2-era reports whose pseudocode artifacts are real
     decompiler output (1.3-13KB, not failure markers), so their E5 claims
     are consistent with their schema.

Registers: ART-P06-178 (this carrier), 036 v24. Closes ISSUE-P06-041.
EV-P06-018/031 claims synced ("err 走默认" -> "串空走默认").

ONE-SHOT: four-record-class pre-flight before any write; the final gate runs
INSIDE the BaseException envelope (no validator after # POST-ENVELOPE).
All modified files are pre-existing and covered by byte-level backup/rollback.
Usage: p06_b5_r2_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
"""
import csv, hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261126-032"
TASK = "P06-B5-R2"
BATCH = "P06-B5"
MODULE = "MOD-011"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
FID_A = "FUNC-0xe49ac0"
DIR_A = f"analysis/function_reports/{FID_A}"
FID_B = "FUNC-0xe46ea0"
DIR_B = f"analysis/function_reports/{FID_B}"
TOUCHED = [REG, SNAP,
           f"{DIR_A}/analysis.md", f"{DIR_A}/metadata.json", f"{DIR_A}/evidence.json",
           f"{DIR_B}/analysis.md", f"{DIR_B}/metadata.json", f"{DIR_B}/evidence.json",
           "tracking/csv/issue_tracker.csv",
           "tracking/csv/evidence_registry.csv",
           "tracking/csv/project_tasks.csv",
           "tracking/csv/session_history.csv",
           "tracking/csv/validation_results.csv",
           "tracking/session/session_checkpoint.json",
           "config/project_manifest.json"]
# (artifact_id, relative path, expected version before this run)
ROWS = [("ART-P06-173", f"{DIR_A}/analysis.md", "1"),
        ("ART-P06-174", f"{DIR_A}/metadata.json", "1"),
        ("ART-P06-175", f"{DIR_A}/evidence.json", "2"),
        ("ART-P06-105", f"{DIR_B}/analysis.md", "1"),
        ("ART-P06-106", f"{DIR_B}/metadata.json", "1"),
        ("ART-P06-107", f"{DIR_B}/evidence.json", "2")]
NEW_VERSION = {"ART-P06-173": "2", "ART-P06-174": "2", "ART-P06-175": "3",
               "ART-P06-105": "2", "ART-P06-106": "2", "ART-P06-107": "3"}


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
        sys.exit("usage: p06_b5_r2_remediate.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert T.endswith("Z") and len(T) == 20, T

    # ---- ONE-SHOT pre-flight: FOUR record classes, BEFORE any write ----
    _hits = []
    _it0 = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    if any(r and r[0] == "ISSUE-P06-041" for r in _it0[1:]):
        _hits.append("issue_tracker: ISSUE-P06-041")
    _ar0 = read_csv(f"{ROOT}/{REG}")
    if any(r and r[0] == "ART-P06-178" for r in _ar0[1:]):
        _hits.append("artifact_registry: ART-P06-178")
    _pt0 = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    if any(r and r[0] == TASK for r in _pt0[1:]):
        _hits.append(f"project_tasks: {TASK}")
    _sh0 = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    if any(r and r[0] == SID for r in _sh0[1:]):
        _hits.append(f"session_history: {SID}")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")
    # ---- preconditions: six rows in expected version AND file bytes ----
    _ar00 = {r[0]: r for r in _ar0[1:]}
    for aid, rel, ver in ROWS:
        r = _ar00.get(aid)
        if r is None or r[6] != rel or r[10] != ver:
            sys.exit(f"R2 GUARD: registry row {aid} precondition failed "
                     f"(v={r[10] if r else None}, path={r[6] if r else None})")
        if r[9] != sha256(f"{ROOT}/{rel}"):
            sys.exit(f"R2 GUARD: registry row {aid} sha does not match file on disk")
    _ev0 = {r[0]: r for r in read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv")[1:]}
    for evid, fid in (("EV-P06-031", FID_A), ("EV-P06-018", FID_B)):
        if _ev0.get(evid, ["?"] * 3)[1] != fid:
            sys.exit(f"R2 GUARD: evidence row precondition failed for {evid}")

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

    # ---- corrected analysis.md for e49ac0 (line-targeted replacements) ----
    a_lines = open(f"{ROOT}/{DIR_A}/analysis.md", encoding="utf-8").read().split("\n")
    _j = [i for i, ln in enumerate(a_lines) if "v, err2 := m.cache.Get(c, statusKey)" in ln]
    if len(_j) != 1:
        sys.exit("FATAL: e49ac0/Get-line marker not unique")
    _j = _j[0]
    if ("Get 成功→默认双 1 万" not in a_lines[_j + 1]
            or "if err2 != nil {" not in a_lines[_j + 2]):
        sys.exit("FATAL: e49ac0/context lines after Get marker do not match")
    a_lines = (a_lines[:_j] + [
        "    v, _ := m.cache.Get(c, statusKey)                                  // 0xe4a0ae `CALL R12`（fun[6] Get）；err 返回（RCX/RDI）全程未测——被忽略（v2 修正：门控非 err，见下行）",
        "    reqLeft, imgLeft := 10000, 10000                                  // 0xe4a0b6 R10D=0x2710/0xe4a0c6 ESI=0x2710——len==0（缓存 miss/空串）落空块置双默认+EAX/R8/ECX/R9 清零→JMP 0xe4a23b 回主路径",
        "    if len(v) != 0 {                                                   // 0xe4a0b1 TEST RBX,RBX（RBX=Get 返回串长度，非 err）+ 0xe4a0b4 JNZ 0xe4a0d0——非空才解析（v1 误作 err2!=nil 分支，语义反转，复审 P06-B5+R1 指正）",
    ] + a_lines[_j + 3:])
    assert sum("Get 成功→默认双 1 万" in ln for ln in a_lines) == 0
    assert sum("if err2 != nil {" in ln for ln in a_lines) == 0
    a_lines = replace_line(a_lines, "| 双阈值默认 |", [
        "| **缓存分支门控（v2 修正）** | 0xe4a0b1 `TEST RBX,RBX`（Get 返回串 len，非 err）+0xe4a0b4 `JNZ 0xe4a0d0`（len>0→Split/ParseInt）；len==0 落空 0xe4a0b6-0xe4a0cb（双 0x2710+寄存器清零+`JMP 0xe4a23b`）；Get 的 err 返回未测——v1 误作 err2!=nil 分支（语义反转），复审 P06-B5+R1 指正 |",
        "| 双阈值默认 | 0xe4a0b6 R10D=0x2710(10000)/0xe4a0c6 ESI=0x2710 |",
    ], "e49ac0/双阈值行")
    analysis_a = ("\n".join(a_lines)).encode("utf-8")

    # ---- corrected analysis.md for e46ea0 (guard added) ----
    b_lines = open(f"{ROOT}/{DIR_B}/analysis.md", encoding="utf-8").read().split("\n")
    _i = [i for i, ln in enumerate(b_lines) if "parts := strings.Split(m.cache.Get" in ln]
    if len(_i) != 1:
        sys.exit("FATAL: e46ea0/Split-line marker not unique")
    _i = _i[0]
    if ("panicIndex（0xe48685/0xe48675/0xe48668 防御）" not in b_lines[_i + 1]
            or "rpm0, tpm0, ts0 := ParseInt" not in b_lines[_i + 2]):
        sys.exit("FATAL: e46ea0/context lines after Split marker do not match")
    b_lines = (b_lines[:_i] + [
        "    sv := m.cache.Get(ep.Model+\"_\"+admQid+\"_status\")                  // Get fun[6]@+0x48 0xe47de3；err 返回未测（v2：门控见下）",
        "    var rpm0, tpm0, ts0 int                                            // 空串守卫：0xe47de6 `TEST RBX,RBX`（Get 返回串长度，非 err）+0xe47de9 `JNZ 0xe47e05`——非空才解析（v1 漏此守卫，P06-B5-R2 同类排查补正）",
        "    if len(sv) != 0 {                                                  // len==0（缓存 miss）落空 0xe47deb-0xe47e00（取预存配置槽 [RSP+0xc8]/[RSP+0xe8]，初值 120000/100 @0xe475fa-0xe475ff）`JMP 0xe47fa0` 跳过解析",
        "        parts := strings.Split(sv, \"_\")                               // 0xe47e20 genSplit（len≤1/2/3 → runtime.panicIndex 0xe48685/0xe48675/0xe48668 防御）",
        "        rpm0, tpm0, ts0 = ParseInt(parts[0]), ParseInt(parts[1]), ParseInt(parts[2])   // 0xe47e52/0xe47e8c/0xe47ecc（base 10, bits 64）",
        "    }",
    ] + b_lines[_i + 3:])
    b_lines = replace_line(b_lines, "| status 键 |", [
        "| status 键 | 0xe47db2 \"_status\" 7B@0x10f3cd5；0xe47de3 cache Get（fun[6]@+0x48）；**空串守卫（v2 补）** 0xe47de6 `TEST RBX,RBX`（返回串长度，非 err）+0xe47de9 `JNZ 0xe47e05`（非空→genSplit）；len==0 落空 0xe47deb-0xe47e00→`JMP 0xe47fa0` 跳过解析（预存槽写入 0xe47649/0xe47651；P06-B5-R2 同类排查） |",
    ], "e46ea0/status键行")
    b_lines = replace_line(b_lines, "4. `getPromptTokens`", [
        "4. `getPromptTokens`（FUNC-0xe64460）本批只记录调用契约（另见 checkApikeyLimit/e592a0 引用）。",
        "5. status 缓存 miss（串空）路径的折算入参精确语义：rpm0/tpm0 位取预存配置槽 [RSP+0xc8]/[RSP+0xe8]（初值 120000/100，白名单扫描命中后为匹配项值），ts0 不经 parse——下游 ÷60e9 折算行为置信 B（v2 补守卫坐标后新识别，P06-B5-R2）。",
    ], "e46ea0/未决4行")
    analysis_b = ("\n".join(b_lines)).encode("utf-8")

    # ---- corrected evidence.json for e49ac0 (claim: branch correction) ----
    evj_a = json.loads(open(f"{ROOT}/{DIR_A}/evidence.json", encoding="utf-8").read())
    fixed_a = 0
    for e in evj_a.get("entries", []):
        if e.get("claim", "").startswith("语义结论见 analysis.md"):
            e["claim"] = ("语义结论见 analysis.md（证据坐标逐条给出；v3 修正缓存分支门控——"
                          "0xe4a0b1 TEST RBX,RBX 为 Get 返回串长度（非 err）、0xe4a0b4 JNZ 0xe4a0d0 "
                          "非空才解析，len==0 落空走默认双 10000+JMP 0xe4a23b；v2 前误作 err2!=nil 分支，"
                          "语义反转）；反编译 FAILED（metadata.decompile_status 如实登记），"
                          "证据上限为 asm+元数据两方一致；接口/结构体/常量由 ELF 运行时元数据解码互证"
                          "（Context 槽位表 ART-P06-094 沿革）")
            fixed_a += 1
    if fixed_a != 1:
        sys.exit(f"FATAL: e49ac0 evidence entry match count {fixed_a} != 1")
    evj_a["created_at"] = T
    evidence_a = (json.dumps(evj_a, ensure_ascii=False, indent=2) + "\n").encode("utf-8")

    # ---- corrected evidence.json for e46ea0 (E5→E2 + guard sync) ----
    evj_b = json.loads(open(f"{ROOT}/{DIR_B}/evidence.json", encoding="utf-8").read())
    fixed_b = 0
    for e in evj_b.get("entries", []):
        if e.get("level") == "E5":
            e["level"] = "E2"
            e["claim"] = ("语义结论见 analysis.md（证据坐标逐条给出；v3 同步 status 缓存空串守卫——"
                          "0xe47de6 TEST RBX,RBX+0xe47de9 JNZ，非空才解析，miss 落空取预存配置槽跳过解析）；"
                          "反编译 FAILED（metadata.decompile_status 如实登记），证据上限为 asm+元数据两方一致；"
                          "接口/结构体/常量由 ELF 运行时元数据解码互证（Context 槽位表 ART-P06-094 沿革）；"
                          "跨批依赖与未决问题显式记录")
            e["source"] = ("asm + runtime type/interface metadata + DB call_edges + gopclntab "
                           "(decompiler FAILED — excluded)")
            fixed_b += 1
    if fixed_b != 1:
        sys.exit(f"FATAL: e46ea0 E5 entry match count {fixed_b} != 1")
    evj_b["created_at"] = T
    evidence_b = (json.dumps(evj_b, ensure_ascii=False, indent=2) + "\n").encode("utf-8")

    # ---- corrected metadata.json for both (analysis.md hash recomputed) ----
    mdj_a = json.loads(open(f"{ROOT}/{DIR_A}/metadata.json", encoding="utf-8").read())
    mdj_a["files"]["analysis.md"] = {"size": len(analysis_a),
                                     "sha256": sha_bytes(analysis_a)}
    mdj_a["created_at"] = T
    metadata_a = (json.dumps(mdj_a, ensure_ascii=False, indent=2) + "\n").encode("utf-8")
    mdj_b = json.loads(open(f"{ROOT}/{DIR_B}/metadata.json", encoding="utf-8").read())
    mdj_b["files"]["analysis.md"] = {"size": len(analysis_b),
                                     "sha256": sha_bytes(analysis_b)}
    mdj_b["created_at"] = T
    metadata_b = (json.dumps(mdj_b, ensure_ascii=False, indent=2) + "\n").encode("utf-8")

    report_blobs = {
        f"{DIR_A}/analysis.md": analysis_a,
        f"{DIR_A}/metadata.json": metadata_a,
        f"{DIR_A}/evidence.json": evidence_a,
        f"{DIR_B}/analysis.md": analysis_b,
        f"{DIR_B}/metadata.json": metadata_b,
        f"{DIR_B}/evidence.json": evidence_b,
    }

    # ---- registry row handles (sha updates post-write in Phase 2) ----
    byid = {r[0]: i for i, r in enumerate(new_ar)}
    carrier = "automation/scripts/p06_b5_r2_remediate.py"
    new_ar.append(["ART-P06-178", TASK, BATCH, "", MODULE, "REMEDIATION_SCRIPT",
                   carrier, "PYTHON",
                   str(os.path.getsize(f"{ROOT}/{carrier}")), sha256(f"{ROOT}/{carrier}"),
                   "1", T, SID,
                   "P06-B5-R2 整改脚本（复审缓存分支语义修正+同类排查：①e49ac0 analysis.md v2——"
                   "0xe4a0b1 TEST RBX,RBX 为 Get 返回串长度（非 err）、0xe4a0b4 JNZ 0xe4a0d0 非空才解析、"
                   "len==0 落空走默认双 10000+JMP 0xe4a23b（v1 误作 err2!=nil 分支，语义反转），"
                   "evidence.json v3/metadata.json v2；②同类排查：e46ea0 analysis.md v2 补空串守卫"
                   "（0xe47de6/0xe47de9/JMP 0xe47fa0）+evidence.json v3 E5→E2 降级（与 R1 对 e49ac0 "
                   "裁定同类）+metadata.json v2；e58580 Limit err 分支与 e45320 license 值比较经 asm "
                   "复核正确不改动；EV-P06-018/031 行声明同步；生产事务载体：最终门禁在包络内+包络外"
                   "零验证器；自带双形状自测/结构自检/四类预检守卫；修改均为预存文件，字节级备份回滚覆盖）",
                   "VERIFIED",
                   "ART-P06-173;ART-P06-174;ART-P06-175;ART-P06-105;ART-P06-106;ART-P06-107"])
    assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)

    # ---- evidence rows sync (EV-P06-031 claim fix + EV-P06-018 guard mention) ----
    er31 = new_ev[[i for i, r in enumerate(new_ev) if r and r[0] == "EV-P06-031"][0]]
    assert er31[4] == "E2", er31[4]
    _old31 = "Get→err 走默认 10000/10000（0xe4a0b6/0xe4a0c6）else Split+ParseInt+分钟折算"
    if _old31 not in er31[8]:
        sys.exit("FATAL: EV-P06-031 claim substring not found")
    er31[8] = er31[8].replace(_old31,
        "Get 返回串空(len==0) 走默认 10000/10000（0xe4a0b6/0xe4a0c6+JMP 0xe4a23b）else(非空) "
        "Split+ParseInt+分钟折算（门控 0xe4a0b1 TEST RBX,RBX+0xe4a0b4 JNZ 0xe4a0d0，err 未测）")
    er31[11] = T
    er31[12] = (er31[12] + "；v3（P06-B5-R2/" + SID + "）：缓存分支门控声明修正——0xe4a0b1 TEST RBX,RBX "
                "为 Get 返回串长度（非 err），len==0 才走默认（v1/v2 误作 err 分支，语义反转，"
                "复审 P06-B5+R1 指正）")
    er18 = new_ev[[i for i, r in enumerate(new_ev) if r and r[0] == "EV-P06-018"][0]]
    _old18 = "status 键 parse(分钟窗 ÷60e9 折算→min)→429/1005 双文案或放行回写(60s TTL)"
    if _old18 not in er18[8]:
        sys.exit("FATAL: EV-P06-018 claim substring not found")
    er18[8] = er18[8].replace(_old18,
        "status 键空串守卫(0xe47de6 TEST RBX/RBX+0xe47de9 JNZ——非空才 parse，miss 跳过解析)+"
        "分钟窗 ÷60e9 折算→min→429/1005 双文案或放行回写(60s TTL)")
    er18[11] = T
    er18[12] = (er18[12] + "；v3（P06-B5-R2/" + SID + "）：analysis.md v2 补 status 缓存空串守卫坐标"
                "（同类排查）；evidence.json v3 E5→E2 对齐 FAILED 反编译")
    assert_cols(new_ev, 13, "evidence_registry(new)")

    # ---- issue ----
    def full_issue(iid, itype, title, desc, pri, sev, sol, res, arts, t, sid):
        return [iid, itype, title, desc, "", MODULE, pri, sev, "CLOSED", sid, "",
                sol, res, arts, t, t, t]
    new_issues.append(full_issue("ISSUE-P06-041", "SEMANTIC_ANALYSIS_ERROR",
        "e49ac0 缓存分支语义反转（复审）；同类排查：e46ea0 漏空串守卫+evidence E5/decompiler 矛盾",
        "复审 P06-B5+R1：checkApikeyLimitForImages 对缓存返回值的分支判断写反——asm 0xe4a0b1 "
        "TEST RBX,RBX 检查 Get 返回串长度（非 err2），0xe4a0b4 JNZ 0xe4a0d0 非空才解析，len==0 "
        "落空走默认双 10000；v1 报告写成错误状态判断。同类排查新增两项：①e46ea0 asm 0xe47de6/"
        "0xe47de9 存在同构空串守卫（len==0 落空 0xe47deb-0xe47e00→JMP 0xe47fa0 跳过解析），"
        "v1 伪源码写成无条件 Split；②e46ea0 evidence.json 仍声明 E5 且来源含 decompiler(4/5)，"
        "与 metadata.decompile_status=FAILED 矛盾（R1 对 e49ac0 的同类裁定未覆盖到 B3）",
        "P1_HIGH", "MEDIUM",
        "P06-B5-R2：e49ac0 analysis.md v2（if len(v) != 0 门控+证据表坐标）+evidence.json v3/"
        "metadata.json v2；e46ea0 analysis.md v2（补守卫+新增 miss 路径未决项）+evidence.json v3"
        "（E5→E2、来源移除 decompiler）+metadata.json v2；EV-P06-018/031 行声明同步；"
        "e58580（0xe58a85 TEST RBX=err.tab/JZ 0xe58f76）与 e45320（0xe458eb CMP RBX,1+"
        "0xe458f1 CMP byte[RAX],'1'）经 asm 复核正确不改动",
        "已整改：173/174/175/105/106/107 六行随写重算落盘并经登记同步（本事务内更新并经门禁核验）；"
        "复核正确位点不改动",
        "ART-P06-173;ART-P06-174;ART-P06-175;ART-P06-105;ART-P06-106;ART-P06-107;ART-P06-178",
        T, SID))
    assert_cols(new_issues, 17, "issue_tracker(new)")

    # ---- project task ----
    new_pt.append([TASK, "P06", "P06-B5 复审整改 R2（e49ac0 缓存分支门控修正+同类排查）",
         "复审 P06-B5+R1：e49ac0 缓存分支门控为 Get 返回串长度（0xe4a0b1 TEST RBX,RBX），非 err"
         "——v1 语义反转。同类排查：e46ea0 补空串守卫（0xe47de6/0xe47de9）+evidence E5→E2 对齐 "
         "FAILED；e58580/e45320 位点复核正确不改动",
         "P06-B5", "P1_HIGH", "COMPLETED", "AI", "",
         "analysis/function_reports/FUNC-0xe49ac0/analysis.md;analysis/function_reports/FUNC-0xe46ea0/analysis.md",
         "automation/scripts/p06_b5_r2_remediate.py;analysis/function_reports/FUNC-0xe49ac0/analysis.md;analysis/function_reports/FUNC-0xe49ac0/metadata.json;analysis/function_reports/FUNC-0xe49ac0/evidence.json;analysis/function_reports/FUNC-0xe46ea0/analysis.md;analysis/function_reports/FUNC-0xe46ea0/metadata.json;analysis/function_reports/FUNC-0xe46ea0/evidence.json;tracking/csv/evidence_registry.csv;automation/validators/p06_registry_validation.json",
         "缓存分支门控按 asm 修正（TEST RBX=串长，非 err）；e46ea0 同类两项补正；"
         "六行 v2/v3 重登记；036 v24 快照与本提交树同步；记录时间==定点提交时间",
         T, T,
         "ISSUE-P06-041 CLOSED；同类排查结果全部落档"],
        )
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- session history ----
    new_sh.append([SID, "2026-11-26",
         "P06-B5 复审整改 R2（e49ac0 缓存分支门控修正+同类排查）",
         "P06", BATCH, f"{FID_A};{FID_B}",
         "复审指正缓存分支语义反转：e49ac0 asm 0xe4a0b1 TEST RBX,RBX 为 Get 返回串长度（err 返回 "
         "RCX/RDI 全程未测）、0xe4a0b4 JNZ 0xe4a0d0 非空才 Split/ParseInt，len==0 落空块 "
         "0xe4a0b6-0xe4a0cb 置双默认 0x2710+寄存器清零→JMP 0xe4a23b——analysis.md v2 改 if len(v) != 0 "
         "并新增证据表行。同类排查全部 cache.Get 位点：e46ea0 asm 0xe47de6/0xe47de9 同构守卫存在"
         "（miss 落空 0xe47deb-0xe47e00 取预存配置槽→JMP 0xe47fa0），v1 无条件 Split 补正为 if len(sv) != 0 "
         "+新增未决项 5（miss 路径折算入参置信 B）；e46ea0 evidence.json E5+decompiler(4/5) 与 FAILED "
         "矛盾（R1 对 e49ac0 同类裁定未覆盖 B3）降级 E2；e58580 Limit err 分支（0xe58a85 TEST RBX/"
         "JZ 0xe58f76）与 e45320 license 值比较（0xe458eb/CMP RBX,1+0xe458f1 CMP byte[RAX],'1'）复核"
         "正确不改动；B1/B2 旧 schema 14 个报告伪代码 1.3-13KB 均为真反编译输出、E5 声明一致不改动。"
         "EV-P06-031/018 行声明同步。036 v24 快照在 R2 最终文件集重生成（251 行=提交树登记行数）",
         "automation/scripts/p06_b5_r2_remediate.py;analysis/function_reports/FUNC-0xe49ac0/analysis.md;analysis/function_reports/FUNC-0xe49ac0/metadata.json;analysis/function_reports/FUNC-0xe49ac0/evidence.json;analysis/function_reports/FUNC-0xe46ea0/analysis.md;analysis/function_reports/FUNC-0xe46ea0/metadata.json;analysis/function_reports/FUNC-0xe46ea0/evidence.json;tracking/csv/evidence_registry.csv;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         2, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..041(CLOSED)",
         f"{ROOT}/tracking/session/session_checkpoint.json",
         "P06-B5+：MOD-011 剩余前缀族子批（图片闭包族约 40 对/ParamValidate 前缀族等，AGENTS §8 自适应子批；"
         "纪律沿用）；P05-005 行表回填并行",
         "复现命令：python3 automation/scripts/p06_b5_r2_remediate.py --self-test 与 "
         "--test-no-post-envelope-exit（应 PASS）；git archive HEAD 干净副本运行验证器应 PASS；"
         "objdump 反汇编 0xe4a0ae-0xe4a0d0（e49ac0 TEST RBX/JNZ）与 0xe47de0-0xe47e20（e46ea0 "
         "同构守卫）段可复核；本提交以 GIT_*_DATE 定点使记录时间==提交时间"],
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
     f" P06-B5-R2（{SID}，2026-11-26）：复审缓存分支修正——e49ac0 门控为 Get 返回串长度（非 err，"
     f"len==0 走默认双 10000）analysis.md v2；同类排查：e46ea0 补空串守卫+evidence E5→E2 对齐 FAILED，"
     f"e58580/e45320 复核正确（ISSUE-P06-041）。036 v24 快照同步。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B5-R2 ({SID}): review fix - the e49ac0 cache branch gate is the returned string length "
     f"(TEST RBX,RBX @0xe4a0b1), not an error check; len==0 takes the 10000/10000 defaults. "
     f"Same-class sweep: e46ea0 empty-string guard added (0xe47de6/0xe47de9) and its evidence.json "
     f"downgraded E5->E2 consistent with its FAILED decompile; e58580 and e45320 cache sites verified "
     f"correct and untouched (ISSUE-P06-041); six artifact rows re-registered v2/v3.")

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: write corrected files + registry (post-write sha) + gate ----
        for rel, blob in report_blobs.items():
            p06_txn.atomic_write(f"{ROOT}/{rel}", blob)
        _notes = {
            "ART-P06-173": ("；v2（P06-B5-R2/{sid}）：复审修正缓存分支门控——0xe4a0b1 TEST RBX,RBX 为 "
                            "Get 返回串长度（非 err），len==0 才走默认（v1 语义反转），sha/size 随写入重算"),
            "ART-P06-174": ("；v2（P06-B5-R2/{sid}）：analysis.md 哈希重算（v2 内容修正），"
                            "sha/size 随写入重算"),
            "ART-P06-175": ("；v3（P06-B5-R2/{sid}）：条目声明同步缓存分支门控修正，sha/size 随写入重算"),
            "ART-P06-105": ("；v2（P06-B5-R2/{sid}）：补 status 缓存空串守卫（0xe47de6/0xe47de9/"
                            "JMP 0xe47fa0——同类排查发现 v1 漏守卫），sha/size 随写入重算"),
            "ART-P06-106": ("；v2（P06-B5-R2/{sid}）：analysis.md 哈希重算（v2 内容修正），"
                            "sha/size 随写入重算"),
            "ART-P06-107": ("；v3（P06-B5-R2/{sid}）：E5→E2 降级+来源移除 decompiler（与 "
                            "metadata.decompile_status=FAILED 一致，同 R1 对 e49ac0 的裁定），"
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
        assert r[10] == "23", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "24"
        r[11] = T
        r[12] = SID
        r[13] = ("VAL-P06-002 验证记录（v24：P06-B5-R2 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                              capture_output=True, text=True)
        if gate.returncode != 0:
            import tempfile
            _dbg = os.path.join(tempfile.mkdtemp(prefix="b5r2gate-"), "gate.json")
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
    print("OK P06-B5-R2 records written with anchor", T)


if __name__ == "__main__":
    main()
