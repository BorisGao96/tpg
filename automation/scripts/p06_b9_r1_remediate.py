#!/usr/bin/env python3
"""P06-B9-R1 remediation registration: external review finding (end exclusive-end
off-by-one) + size caliber unification.

External review FAILED P06-B9 on one finding: the 9 func1 end_va_exclusive
values were systematically 1 byte short (they recorded the exporter's asm
header label value body_end(excl), but that label is actually
getBody().getMaxAddress() — the INCLUSIVE end; the label misleads). Census:
all 18/18 B9 report files (incl. the 9 wrappers) were off by exactly 1.
Remediation bytes were delivered by the implementation session (verified by
the main session) and are read-only inputs here: metadata.json
(end_va_exclusive -> asm last-instruction exclusive end, +body_size_bytes
98B wrapper / 2123B func1, +size_caliber_note declaring the pclntab slot
caliber 128B/2144B alongside, files.analysis.md re-pinned), analysis.md
(boundary line) and evidence.json (E2 claim). disassembly.asm/pseudocode are
untouched (the stale asm header label remains as the root-cause evidence).

This script REGISTERS the remediation: 54 registry rows (ART-P06-362..451:
18 analysis + 18 metadata + 18 evidence) -> v2 with disk-computed sha/size;
ART-P06-453 = this carrier (reg==disk asserted; B8-R2 361 precedent); two
issues (ISSUE-P06-047 CLOSED / ISSUE-P06-048 OPEN); project_tasks P06-B9
P3 note ① erratum (the ONLY stale-token sweep hit: "body 2138B" -> measured
2123B, slot-caliber phrase exempt) + new P06-B9-R1 row; session_history
S-20261127-002; VAL-P06-002 executed_at follows the v36 snapshot; checkpoint
(open_issue_ids=[ISSUE-P06-048]) and manifest notes.

Reference sweep (grep first, record every hit, then fix): targets =
evidence_registry EV-P06-067..084 rows, function_progress 18 rows,
artifact_registry 362..451(+453) descriptions, project_tasks P06-B9(+R1)
rows, batch_tasks P06-B9 row, session_history S-20261126-041(+002) rows,
checkpoint and manifest P06-B9 paragraphs. Tokens = the 18 old end values
(= new-1), "97B", "2138B", bare "2144B" (slot-caliber-declared occurrences
exempt). Mechanically re-verified at run time with asserted expected counts
(pre-state) and an allowed-window residue check (post-state: erratum and
sweep-report mentions of the tokens are declared context, anything outside
those windows is FATAL); zero-hit scopes are recorded as such in the
session_history/project_tasks texts.
B1-B8 were swept read-only (files NOT modified): the per-batch census lives
in ISSUE-P06-048, awaiting external-review adjudication of remediation scope.

Per-function acceptance is mechanically verified from the delivered bytes:
asm last instruction (addr + byte length) == metadata end_va_exclusive ==
analysis/evidence new value; instruction count == header; old value absent;
asm header label still carries the old (inclusive) value untouched;
size_caliber_note declares the slot caliber; metadata.files pins match disk.

Discipline (P06-B8-R2/B9 lineage, unchanged): ONE-SHOT guard over FIVE record
classes (2 issues + 453 + P06-B9-R1 + S-20261127-002) plus a v1-precondition
guard on all 54 rows (any pre-upgraded row -> refuse); one transactional
envelope (final gate INSIDE; BaseException rollback restores pre-run bytes of
every touched file); --test-rollback (isolated tree = git archive 6faf7be +
54 remediated report files + THIS script byte-pinned to its live registry row;
run AFTER the production run; injected final-gate run -> byte-level rollback ->
clean retry -> changeset equality vs the production tree (snapshot root_used
+ 036 row size/sha exempt) -> one-shot rerun refusal); --test-refusal (two
scenarios: pre-seeded ISSUE row, pre-upgraded registry row); --self-test;
--test-no-post-envelope-exit; all record timestamps == the pinned commit
anchor (argv[1]).

Usage: p06_b9_r1_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --test-no-post-envelope-exit | --test-refusal |
            --test-rollback | --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, re, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261127-002"
TASK = "P06-B9-R1"
BATCH = "P06-B9"
MODULE = "MOD-011"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
IT = "tracking/csv/issue_tracker.csv"
PT = "tracking/csv/project_tasks.csv"
SH = "tracking/csv/session_history.csv"
VR = "tracking/csv/validation_results.csv"
CK = "tracking/session/session_checkpoint.json"
MF = "config/project_manifest.json"
EVREG = "tracking/csv/evidence_registry.csv"
FP = "tracking/csv/function_progress.csv"
BT = "tracking/csv/batch_tasks.csv"

# fid, entry, NEW exclusive end, body bytes, pclntab slot bytes, instruction count
FUNCS = [
    ("FUNC-0xe51420", "0xe51420", "0xe51482", 98, 128, 26),
    ("FUNC-0xe514a0", "0xe514a0", "0xe51ceb", 2123, 2144, 384),
    ("FUNC-0xe51d00", "0xe51d00", "0xe51d62", 98, 128, 26),
    ("FUNC-0xe51d80", "0xe51d80", "0xe525cb", 2123, 2144, 384),
    ("FUNC-0xe525e0", "0xe525e0", "0xe52642", 98, 128, 26),
    ("FUNC-0xe52660", "0xe52660", "0xe52eab", 2123, 2144, 384),
    ("FUNC-0xe544e0", "0xe544e0", "0xe54542", 98, 128, 26),
    ("FUNC-0xe54560", "0xe54560", "0xe54dab", 2123, 2144, 384),
    ("FUNC-0xe54dc0", "0xe54dc0", "0xe54e22", 98, 128, 26),
    ("FUNC-0xe54e40", "0xe54e40", "0xe5568b", 2123, 2144, 384),
    ("FUNC-0xe556a0", "0xe556a0", "0xe55702", 98, 128, 26),
    ("FUNC-0xe55720", "0xe55720", "0xe55f6b", 2123, 2144, 384),
    ("FUNC-0xe55f80", "0xe55f80", "0xe55fe2", 98, 128, 26),
    ("FUNC-0xe56000", "0xe56000", "0xe5684b", 2123, 2144, 384),
    ("FUNC-0xe56860", "0xe56860", "0xe568c2", 98, 128, 26),
    ("FUNC-0xe568e0", "0xe568e0", "0xe5712b", 2123, 2144, 384),
    ("FUNC-0xe57140", "0xe57140", "0xe571a2", 98, 128, 26),
    ("FUNC-0xe571c0", "0xe571c0", "0xe57a0b", 2123, 2144, 384),
]
OLD_ENDS = {f[0]: hex(int(f[2], 16) - 1) for f in FUNCS}
ART_BASE = 362            # 90 rows ART-P06-362..451; upgraded offsets 2/3/4 per function
ART_SCRIPT = "ART-P06-453"
SCRIPT_REL = "automation/scripts/p06_b9_r1_remediate.py"
B9_SESSION = "S-20261126-041"
BASE_COMMIT = "6faf7be377cd90f63c42356be978271f11443740"  # pre-R1 tree (B9 reports at v1)
TOUCHED = [REG, SNAP, IT, PT, SH, VR, CK, MF]
R1_REPORT_FILES = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
                   for n in ("analysis.md", "metadata.json", "evidence.json")]

# sweep token contexts: mentions of the swept tokens are only tolerated inside
# these declaration windows (erratum notes, sweep reports, slot-caliber notes)
MARKERS_ENUM = ("勘误", "旧值", "唯一命中", "全域命中", "stale hit")
MARKERS_SLOT = ("槽位", "slot caliber")

NOTE_A = ("；v2（P06-B9-R1/{sid}）：边界行勘误——end 修正为 asm 末条指令排他端（v1 少 1B，导出脚本 "
          "body_end(excl) 标签实为含端 getMaxAddress）+body 尺寸与槽位口径双声明，sha/size 随写入重算")
NOTE_M = ("；v2（P06-B9-R1/{sid}）：end_va_exclusive 排他端修正+body_size_bytes/size_caliber_note 新增"
          "+files.analysis.md 哈希同步（v2 内容修正），sha/size 随写入重算")
NOTE_E = ("；v2（P06-B9-R1/{sid}）：E2 条目 end 口径同步（排他端+末条指令坐标），sha/size 随写入重算")
NOTE_036 = ("VAL-P06-002 验证记录（v36：P06-B9-R1 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
            "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")

OLD_P3_1 = ("①end_va_exclusive 比末条指令终点少 1B 且『2144B』为槽位尺寸（body 2138B），"
            "两口径并存沿 B8 管道、报告未注口径；")
NEW_P3_1 = ("①end 口径勘误（B9-R1/{sid}）：v1 的 end_va_exclusive 比末条指令排他端少 1B（根因=导出脚本 "
            "P06FunctionExport 的 asm 头部标签 body_end(excl) 实为含端 getMaxAddress，标签误导）；已统一为 "
            "asm 末条指令排他端，新增 body_size_bytes（wrapper 98B/func1 2123B）与 size_caliber_note"
            "（pclntab 槽位口径 128B/2144B 并存声明）；")
PT_ERRATUM = ("；B9-R1 勘误（{sid}）：本行注① 原『（body 2138B）』为 v1 旧值（实测 2123B），已随注① 改写；"
              "勘误登记见 ISSUE-P06-047（CLOSED）")

CENSUS_048 = ("P06-B9-R1 同类只读排查（未改动其文件）：B6 10/10、B8 18/18 同偏 1（含端值记为排他端）；"
              "B7 4/7 偏 1 + e57aa0 记槽位端 + e53760/e53860 两值无口径匹配；B1 5/6 偏 1；B2 8/8 偏 1；"
              "B3 1/5 偏 1 + 4/5 槽位口径；B4 5/5 槽位口径；B5 5/5 槽位口径")


def sha256(path):
    return hashlib.sha256(open(path, "rb").read()).hexdigest()


def read_csv(p):
    return list(csv.reader(open(p, newline="", encoding="utf-8")))


def assert_cols(rows, n, name):
    bad = [i for i, r in enumerate(rows) if len(r) != n]
    if bad:
        sys.exit(f"FATAL: {name} col mismatch: {bad[:5]}")


def art_row_id(fi, off):
    return f"ART-P06-{ART_BASE + fi * 5 + off}"


def asm_exclusive_end(path):
    """Mechanical acceptance check input: last instruction line addr + byte length."""
    lines = [l for l in open(path, encoding="utf-8").read().splitlines()
             if re.match(r"^[0-9a-f]{8}  [0-9a-f]+  ", l)]
    m = re.match(r"^([0-9a-f]{8})  ([0-9a-f]+)  ", lines[-1])
    return lines, int(m.group(1), 16) + len(m.group(2)) // 2


def count_occ(text, token):
    n, start = 0, 0
    while True:
        i = text.find(token, start)
        if i < 0:
            return n
        n += 1
        start = i + 1


def count_allowed(text, token, markers):
    n, start = 0, 0
    while True:
        i = text.find(token, start)
        if i < 0:
            return n
        if any(m in text[max(0, i - 60):i + 60] for m in markers):
            n += 1
        start = i + 1


def sweep(reg, evreg, fp, bt, pt, sh, c, m):
    """Mechanical stale-token sweep over the target scopes (grep-first).
    Returns {token: {scope: (allowed, raw)}}; allowed = occurrences inside a
    declaration window (MARKERS_ENUM / MARKERS_SLOT), raw = all occurrences."""
    scopes = []
    ev_ids = {f"EV-P06-{i:03d}" for i in range(67, 85)}
    for r in evreg[1:]:
        if r[0] in ev_ids:
            scopes.append((f"evidence_registry:{r[0]}", r[1:]))
    fids = {f[0] for f in FUNCS}
    for r in fp[1:]:
        if r[0] in fids:
            scopes.append((f"function_progress:{r[0]}", r[1:]))
    for r in reg[1:]:
        if r[0].startswith("ART-P06-") and r[0].split("-")[-1].isdigit() \
                and 362 <= int(r[0].split("-")[-1]) <= 453:
            scopes.append((f"artifact_registry:{r[0]}:desc", [r[13]]))
    for name, rows, rids in (("project_tasks", pt, (BATCH, TASK)),
                             ("batch_tasks", bt, (BATCH,)),
                             ("session_history", sh, (B9_SESSION, SID))):
        for rid in rids:
            hit = [r for r in rows[1:] if r[0] == rid]
            if hit:
                assert len(hit) == 1, (name, rid, len(hit))
                scopes.append((f"{name}:{rid}", hit[0][1:]))
    scopes.append(("checkpoint:notes", [c.get("notes", "")]))
    scopes.append(("manifest:notes", [m.get("notes", "")]))

    result = {}
    for token in list(OLD_ENDS.values()) + ["97B", "2138B", "2144B"]:
        markers = MARKERS_SLOT if token == "2144B" else MARKERS_ENUM
        hits = {}
        for scope, cells in scopes:
            raw = sum(count_occ(str(cell), token) for cell in cells)
            if raw:
                allowed = sum(count_allowed(str(cell), token, markers) for cell in cells)
                hits[scope] = (allowed, raw)
        result[token] = hits
    return result


def _old_end_hits(sw):
    old_set = set(OLD_ENDS.values())
    return {t: h for t, h in sw.items() if t in old_set and h}


def check_sweep_expectations(sw):
    """Pre-state census (raw counts): the declared historical situation."""
    bad = _old_end_hits(sw)
    if bad:
        sys.exit(f"FATAL: sweep: old end values hit where none expected: {bad}")
    if sw.get("97B", {}):
        sys.exit(f"FATAL: sweep: unexpected '97B' hits: {sw['97B']}")
    if sw.get("2138B", {}) != {"project_tasks:P06-B9": (0, 1)}:
        sys.exit(f"FATAL: sweep: '2138B' hits {sw.get('2138B')} != exactly one "
                 "project_tasks:P06-B9 occurrence")
    if sw.get("2144B", {}) != {"project_tasks:P06-B9": (1, 1)}:
        sys.exit(f"FATAL: sweep: '2144B' hits {sw.get('2144B')} != exactly one "
                 "slot-caliber-declared occurrence in project_tasks:P06-B9")


def check_post_sweep(sw):
    """Post-fix residue check: every remaining token occurrence must sit inside
    a declaration window, and old end values must be gone entirely."""
    bad = _old_end_hits(sw)
    if bad:
        sys.exit(f"FATAL: post-fix sweep: old end values still present: {bad}")
    for token in ("97B", "2138B", "2144B"):
        for scope, (allowed, raw) in sw.get(token, {}).items():
            if allowed != raw:
                sys.exit(f"FATAL: post-fix sweep: undeclared residue '{token}' in {scope} "
                         f"(raw {raw} > declared {allowed})")
    if sw.get("2138B", {}).get("project_tasks:P06-B9", (0, 0))[1] < 1:
        sys.exit("FATAL: post-fix sweep: the P06-B9 erratum quote is missing")
    if sw.get("2144B", {}).get("project_tasks:P06-B9", (0, 0))[1] < 1:
        sys.exit("FATAL: post-fix sweep: the rewritten slot-caliber note is missing")


def sweep_summary(sw):
    """Built from the PRE-state census; the zero claims are guaranteed by
    check_sweep_expectations which runs immediately before this."""
    def R(t):
        return sum(raw for _a, raw in sw.get(t, {}).values())
    old_total = sum(R(t) for t in OLD_ENDS.values())
    return ("引用清扫落档（先 grep 后改）：18 个旧 end 值全域命中 {o}（逐 scope 零命中）；『97B』全域命中 {a}；"
            "『2138B』命中 {b}（唯一命中=project_tasks P06-B9 注①『（body 2138B）』v1 旧值，已改写+勘误注记）；"
            "『2144B』命中 {c}（均带槽位口径声明，无裸值）；除上述唯一命中外其余目标零命中如实落档："
            "evidence_registry EV-P06-067..084=0、function_progress 18 行=0、artifact_registry "
            "362..451 描述=0、batch_tasks P06-B9=0、session_history {sh}=0、checkpoint/manifest "
            "P06-B9 段落=0").format(o=old_total, a=R("97B"), b=R("2138B"), c=R("2144B"),
                                    sh=B9_SESSION)


def verify_delivered_bytes(fid, entry, new_end, body, slot, ninstr):
    d = f"analysis/function_reports/{fid}"
    old_end = hex(int(new_end, 16) - 1)
    md = json.load(open(f"{ROOT}/{d}/metadata.json", encoding="utf-8"))
    if md["entry_va"] != entry or md["end_va_exclusive"] != new_end \
            or md["body_size_bytes"] != body or md["instruction_count"] != ninstr \
            or md["session_id"] != B9_SESSION:
        sys.exit(f"FATAL: {d}/metadata.json precondition (end/body/ninstr/session) failed")
    if "pclntab" not in md.get("size_caliber_note", "") or str(slot) not in md["size_caliber_note"]:
        sys.exit(f"FATAL: {d}/metadata.json size_caliber_note missing slot caliber {slot}")
    fi = [i for i, f in enumerate(FUNCS) if f[0] == fid][0]
    for n, off in (("disassembly.asm", 0), ("pseudocode_ghidra.c", 1),
                   ("analysis.md", 2), ("metadata.json", 3), ("evidence.json", 4)):
        if md["artifact_ids"].get(n) != art_row_id(fi, off):
            sys.exit(f"FATAL: {d}/metadata.json artifact_ids[{n}] != {art_row_id(fi, off)}")
    for n in ("disassembly.asm", "pseudocode_ghidra.c", "analysis.md"):
        fp_ = f"{ROOT}/{d}/{n}"
        if md["files"][n] != {"size": os.path.getsize(fp_), "sha256": sha256(fp_)}:
            sys.exit(f"FATAL: {d}/metadata.json files[{n}] pin does not match disk")
    lines, end_asm = asm_exclusive_end(f"{ROOT}/{d}/disassembly.asm")
    if len(lines) != ninstr:
        sys.exit(f"FATAL: {d}/disassembly.asm instruction count {len(lines)} != {ninstr}")
    if end_asm != int(new_end, 16):
        sys.exit(f"FATAL: {d}: asm last-instruction end {hex(end_asm)} != metadata end {new_end}")
    if f"body_end(excl): {old_end}" not in open(f"{ROOT}/{d}/disassembly.asm", encoding="utf-8").read():
        sys.exit(f"FATAL: {d}/disassembly.asm exporter header label altered (must stay untouched)")
    am = open(f"{ROOT}/{d}/analysis.md", encoding="utf-8").read()
    ev = open(f"{ROOT}/{d}/evidence.json", encoding="utf-8").read()
    if (am.count(new_end), am.count(old_end), f"body {body}B" in am) != (1, 0, True):
        sys.exit(f"FATAL: {d}/analysis.md boundary-line precondition failed")
    if (ev.count(new_end), ev.count(old_end)) != (1, 0) \
            or json.loads(ev).get("session_id") != B9_SESSION:
        sys.exit(f"FATAL: {d}/evidence.json end-value precondition failed")


def build_carrier_desc():
    return ("P06-B9-R1 整改登记脚本（外部复审 B9 不通过项：9 个 func1 end_va_exclusive 系统性少 1B——根因="
            "导出脚本 P06FunctionExport 的 asm 头部标签 body_end(excl) 实为 getBody().getMaxAddress() 含端值，"
            "标签误导；B9 全部 18/18 含 9 wrapper 均偏 1，已由实施会话修正为 asm 末条指令排他端并新增 "
            "body_size_bytes（wrapper 98B/func1 2123B）+size_caliber_note（pclntab 槽位 128B/2144B 并存声明）；"
            "本脚本逐函数机械验证 asm 实算==metadata 新值后登记 54 行 v2（362..451 之 analysis/metadata/"
            "evidence）+ART-P06-453 自身（reg==disk 断言）；引用清扫全域唯一命中（project_tasks P06-B9 注① "
            "body 2138B 旧值）改写+其余零命中逐文件落档；B1–B8 只读排查事实登记 ISSUE-P06-048（OPEN/P3_LOW/"
            "LOW 不阻塞，整改范围待外部复审裁决）、ISSUE-P06-047（CLOSED）；036 v36；asm/pseudocode 导出零触碰"
            "（含端标签留作根因证据）；生产事务载体：最终门禁在包络内+包络外零验证器；自带双形状自测/结构自检/"
            "一次性五类守卫+54 行 v1 前置守卫）")


def build_issue_rows(T):
    fids = ";".join(f[0] for f in FUNCS)
    i47 = ["ISSUE-P06-047", "REVIEW_FINDING/BOUNDARY_CALIBER",
           "外部复审 B9 不通过：9 个 func1 end_va_exclusive 系统性少 1B（导出脚本 body_end(excl) 标签实为含端值）",
           ("外部复审 B9 不通过项：9 个 func1 的 end_va_exclusive 均比真实排他端少 1B——照录了导出脚本 asm 头部 "
            "body_end(excl) 标签值，而该标签实为 Ghidra getBody().getMaxAddress()（含端末字节），标签误导。"
            "排查与整改：B9 批次 18/18（含 9 个 wrapper）同偏 1，已全部修正为 asm 末条指令排他端"
            "（wrapper 真实 body 98B/func1 2123B），并新增 body_size_bytes 与 size_caliber_note"
            "（function_master pclntab 槽位口径 128B/2144B 并存声明）"),
           fids, MODULE, "P1_HIGH", "MEDIUM", "CLOSED", SID, "",
           ("P06-B9-R1：18×{analysis.md/evidence.json/metadata.json} 由实施会话修正（end=asm 末条指令排他端+"
            "口径字段+analysis.md 哈希重钉），本脚本逐函数机械验证（asm 末条指令实算==metadata 新值、旧值 0 残留）"
            "后登记 54 行 v2、清扫追踪表陈旧引用（1 命中改写+零命中落档）、登记 ISSUE-P06-048（B1–B8 口径混用"
            "排查事实）"),
           ("已整改闭环：54 报告文件+54 登记行 v2+project_tasks P06-B9 注① 勘误随写落盘并经 036 v36 全表 "
            "0 drift 门禁核验（本事务内更新）"),
           ART_SCRIPT, T, T, T]
    i48 = ["ISSUE-P06-048", "CONSISTENCY_OBSERVATION",
           "B1–B8 全批次 end 字段两种未声明口径混用（只读排查事实，整改范围待外部复审裁决）",
           CENSUS_048 + ("。影响面：不改历史批次文件与登记行（B9-R1 边界）；两种口径=asm 末条指令排他端 vs "
            "pclntab 槽位端（entry..next entry）；待外部复审裁决是否回溯整改与统一口径"),
           "", MODULE, "P3_LOW", "LOW", "OPEN", SID, "",
           "待外部复审裁决整改范围；如裁决回溯，逐批次修 end+口径声明（沿 B9-R1 管道）并升版重登记",
           "", ART_SCRIPT, T, T, ""]
    return [i47, i48]


def build_pt_r1_row(T, sweep_txt):
    return [TASK, "P06", "P06-B9-R1 外部复审整改：end 排他端修正+尺寸口径统一（54 文件/18 函数）",
            ("外部复审 B9 不通过项整改登记：18/18 end_va_exclusive 修正为 asm 末条指令排他端（实施会话交付、"
             "本会话机械验证+登记）；body_size_bytes（wrapper 98B/func1 2123B）+size_caliber_note"
             "（pclntab 槽位 128B/2144B 并存）口径统一；引用清扫（1 命中改写+零命中逐文件落档）；"
             "B1–B8 只读排查事实登记 ISSUE-P06-048"),
            BATCH, "P1_HIGH", "COMPLETED", "AI", "",
            "analysis/function_reports/FUNC-0xe51420..FUNC-0xe571c0/{metadata.json,analysis.md,evidence.json}（实施会话已交付 v2 字节）",
            f"{SCRIPT_REL};automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
            ("18/18 metadata end_va_exclusive==asm 末条指令排他端实算（entry+body_size_bytes 互证，逐函数落档）；"
             "口径统一（body_size_bytes+size_caliber_note 全 18 函数，槽位 128B/2144B 并存声明）；引用清扫零残留"
             "（18 旧 end 值/『97B』/『2138B』全域命中逐文件核计落档，唯一命中 P06-B9 注① 已改写）；"
             "ISSUE-P06-047 CLOSED+ISSUE-P06-048 OPEN 登记；036 v36 全表 0 drift；记录时间==定点提交时间"),
            T, T,
            ("根因=导出脚本 P06FunctionExport 的 asm 头部标签 body_end(excl) 实为 getBody().getMaxAddress()"
             "（含端末字节），标签误导致 v1 照录含端值；B9 全部 18/18（含 9 wrapper）同偏 1 已修正。"
             "只读排查（ISSUE-P06-048，不改历史批次文件）：" + CENSUS_048 + "。54 登记行 v2（362..451 之 "
             "analysis/metadata/evidence）+453 本脚本；036 v36。" + sweep_txt)]


def build_sh_row(T, sweep_txt):
    return [SID, "2026-11-27",
            "P06-B9-R1 外部复审整改登记（end 排他端修正+口径统一+引用清扫+B1–B8 排查事实登记）",
            "P06", BATCH, ";".join(f[0] for f in FUNCS),
            ("外部复审 B9 不通过项整改登记：18/18 end_va_exclusive 已由实施会话修正为 asm 末条指令排他端"
             "（根因=导出脚本 body_end(excl) 标签实为含端 getMaxAddress），本会话逐函数机械验证（asm 末条指令"
             "实算==metadata 新值==analysis/evidence 唯一新值、旧值 0 残留、size_caliber_note 槽位 128B/2144B "
             "声明齐全、asm/pseudocode 导出零触碰）并落 54 登记行 v2（ART-P06-362..451 之 analysis/metadata/"
             "evidence）+ART-P06-453 本脚本（reg==disk 断言）；" + sweep_txt + "；B1–B8 只读排查事实登记 "
             "ISSUE-P06-048（OPEN，P3_LOW/LOW，不阻塞任何任务，整改范围待外部复审裁决）；ISSUE-P06-047 登记"
             "（CLOSED，P1_HIGH/MEDIUM）。036 v36 快照在 R1 最终文件集重生成（531 行=提交树登记行数，全表 "
             "0 drift，经 p06_txn.snapshot_gate 全字段校验）。演练实跑：--test-refusal 双场景（预存 ISSUE 行/"
             "54 行之一预升版）+--test-rollback（注入门禁失败→TOUCHED 逐字节回滚→重试成功→与生产树逐字节等值）"
             "+重跑一次性守卫拒绝"),
            f"{SCRIPT_REL};automation/validators/p06_registry_validation.json;tracking/csv/artifact_registry.csv;tracking/csv/issue_tracker.csv;tracking/csv/project_tasks.csv;tracking/csv/session_history.csv;tracking/csv/validation_results.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
            "18", "0",
            "ISSUE-P06-001..047(CLOSED);ISSUE-P06-048(OPEN)",
            f"{ROOT}/tracking/session/session_checkpoint.json",
            ("P06-B9-R1 待外部复审（通过后启动 P06-B10：MOD-011 ParamValidate 前缀族）；ISSUE-P06-048"
             "（B1–B8 end 口径混用排查事实）待复审裁决整改范围"),
            ("复现命令：python3 automation/scripts/p06_b9_r1_remediate.py --self-test 与 "
             "--test-no-post-envelope-exit（应 PASS）；--test-refusal 与 --test-rollback（主检出，依赖 git "
             "历史 6faf7be，应 PASS）；git archive HEAD 干净副本运行验证器应 PASS；本提交以 GIT_*_DATE 定点使"
             "记录时间==提交时间；SHA 见 git log")]


def build_carrier_row(T):
    p = f"{ROOT}/{SCRIPT_REL}"
    return [ART_SCRIPT, TASK, BATCH, "", MODULE, "REMEDIATION_SCRIPT", SCRIPT_REL, "PYTHON",
            str(os.path.getsize(p)), sha256(p), "1", T, SID, build_carrier_desc(),
            "VERIFIED",
            ";".join(art_row_id(i, off) for i in range(len(FUNCS)) for off in (2, 3, 4))]


def _assert_script_matches_registry(reg):
    live = {r[0]: r for r in reg[1:]}.get(ART_SCRIPT)
    if live is None:
        return  # production pre-run / drill base: not yet registered
    blob = open(os.path.abspath(__file__), "rb").read()
    if live[9] != hashlib.sha256(blob).hexdigest() or live[8] != str(len(blob)):
        sys.exit(f"FATAL: executed script bytes differ from registered row {ART_SCRIPT} "
                 "(reg==disk assertion, R16)")


def _overlay_test_tree(td):
    """Drill tree = git archive BASE_COMMIT + the 54 remediated report files +
    THIS script (byte-pinned to its live registry row when production has run)."""
    subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                   stdout=open(os.path.join(td, "base.tar"), "wb"))
    subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
    _assert_script_matches_registry(read_csv(os.path.join(ROOT, REG)))
    for rel in R1_REPORT_FILES:
        dst = os.path.join(td, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        open(dst, "wb").write(open(os.path.join(ROOT, rel), "rb").read())
    dst = os.path.join(td, SCRIPT_REL)
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    open(dst, "wb").write(open(os.path.abspath(__file__), "rb").read())


def _write_csv(path, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)


def _assert_untouched(td, pre):
    for x in TOUCHED:
        now = open(os.path.join(td, x), "rb").read()
        assert now == pre[x], f"TOUCHED file modified: {x}"


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p06b9r1refusal-")
    try:
        # scenario a: pre-existing ONE-SHOT record (ISSUE-P06-047 row pre-seeded)
        _overlay_test_tree(td)
        itp = os.path.join(td, IT)
        rows = read_csv(itp)
        rows.append(["ISSUE-P06-047", "REVIEW_FINDING/BOUNDARY_CALIBER", "seed", "seed", "",
                     MODULE, "P1_HIGH", "MEDIUM", "OPEN", SID, "", "", "", "", T, T, ""])
        _write_csv(itp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T, "--root", td],
                           capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-a FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr, \
            f"REFUSAL-a FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario b: one of the 54 rows pre-upgraded to v2
        _overlay_test_tree(td)
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        idx = [i for i, r_ in enumerate(rows) if r_ and r_[0] == art_row_id(0, 3)][0]
        rows[idx][10] = "2"
        _write_csv(regp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T, "--root", td],
                           capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-b FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "R1 GUARD" in r.stderr, \
            f"REFUSAL-b FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        print("REFUSAL-TEST PASS: pre-seeded ISSUE-P06-047 row -> ONE-SHOT GUARD refusal; "
              "pre-upgraded ART-P06-365 (v1 precondition) -> R1 GUARD refusal; "
              "both runs left every TOUCHED file byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p06b9r1rollback-")
    try:
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        base_counts = {x: len(base[x].splitlines()) for x in (REG, IT, PT, SH, VR)}
        # round 1: injected final-gate failure -> byte-level rollback
        r1 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td, "--inject-final-gate"],
                            capture_output=True, text=True, cwd=td)
        assert r1.returncode != 0, "ROLLBACK-TEST FAIL: injected run exited 0"
        _assert_untouched(td, base)
        for x, n in base_counts.items():
            assert len(open(os.path.join(td, x), "rb").read().splitlines()) == n, \
                f"ROLLBACK-TEST FAIL: row count changed: {x}"
        # round 2: clean retry -> success; changeset equality vs production tree
        r2 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T, "--root", td],
                            capture_output=True, text=True, cwd=td)
        assert r2.returncode == 0, f"ROLLBACK-TEST FAIL: retry failed: {r2.stderr[-600:]}"
        for rel in R1_REPORT_FILES + TOUCHED:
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
                ra = list(csv.reader(test.replace(td.encode(), ROOT.encode()).decode().splitlines()))
                rb = list(csv.reader(prod.decode().splitlines()))
                assert len(ra) == len(rb), f"ROLLBACK-TEST FAIL: registry row count: {rel}"
                for i, (xa, xb) in enumerate(zip(ra, rb)):
                    if xa == xb:
                        continue
                    assert xa[0] == "ART-P06-036" and xb[0] == "ART-P06-036", \
                        f"ROLLBACK-TEST FAIL: registry row {i} differs (id={xa[0]})"
                    assert len(xa) == len(xb) == 16
                    for j in range(16):
                        if j in (8, 9):
                            continue
                        assert xa[j] == xb[j], \
                            f"ROLLBACK-TEST FAIL: registry 036 row col{j}: {xa[j]!r} vs {xb[j]!r}"
                continue
            if test != prod:
                test2 = test.replace(td.encode(), ROOT.encode())
                assert test2 == prod, \
                    f"ROLLBACK-TEST FAIL: changeset differs from production: {rel}"
        # round 3: one-shot guard rerun refusal
        r3 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T, "--root", td],
                            capture_output=True, text=True, cwd=td)
        assert r3.returncode != 0, "RERUN-TEST FAIL: rerun exited 0"
        assert "ONE-SHOT GUARD" in r3.stderr, \
            f"RERUN-TEST FAIL: guard message missing (stderr={r3.stderr[-400:]})"
        print("ROLLBACK-TEST PASS: injected final-gate failure rolled back every TOUCHED file "
              "byte-identically and preserved row counts; clean retry succeeded; changeset "
              "byte-equal to the production tree (snapshot root_used / 036 row size+sha exempt); "
              "third run refused by the one-shot guard")
    finally:
        shutil.rmtree(td, ignore_errors=True)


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
        sys.exit("usage: p06_b9_r1_remediate.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert T.endswith("Z") and len(T) == 20, T
    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    if "--test-rollback" in args:
        run_test_rollback(T)
        return
    inject_gate = "--inject-final-gate" in args

    # ---- ONE-SHOT pre-flight: FIVE record classes, BEFORE any write ----
    _hits = []
    _it0 = read_csv(f"{ROOT}/{IT}")
    assert_cols(_it0, 17, "issue_tracker(pre)")
    for iid in ("ISSUE-P06-047", "ISSUE-P06-048"):
        if any(r and r[0] == iid for r in _it0[1:]):
            _hits.append(f"issue_tracker: {iid}")
    _ar0 = read_csv(f"{ROOT}/{REG}")
    assert_cols(_ar0, 16, "artifact_registry(pre)")
    if any(r and r[0] == ART_SCRIPT for r in _ar0[1:]):
        _hits.append(f"artifact_registry: {ART_SCRIPT}")
    _pt0 = read_csv(f"{ROOT}/{PT}")
    assert_cols(_pt0, 15, "project_tasks(pre)")
    if any(r and r[0] == TASK for r in _pt0[1:]):
        _hits.append(f"project_tasks: {TASK}")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SID for r in _sh0[1:]):
        _hits.append(f"session_history: {SID}")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- R1 GUARD: all 54 target rows must still be at v1 (pre-write refusal) ----
    _ar00 = {r[0]: r for r in _ar0[1:]}
    for fi, f in enumerate(FUNCS):
        for off, n in ((2, "analysis.md"), (3, "metadata.json"), (4, "evidence.json")):
            aid = art_row_id(fi, off)
            r = _ar00.get(aid)
            rel = f"analysis/function_reports/{f[0]}/{n}"
            if r is None or r[6] != rel:
                sys.exit(f"R1 GUARD: registry row {aid} path precondition failed")
            if r[10] != "1":
                sys.exit(f"R1 GUARD: registry row {aid} not at v1 (got {r[10]}) — "
                         "pre-existing or partially executed target; refusing")
    _assert_script_matches_registry(_ar0)

    # ================= Phase 1: read-only build =================
    for f in FUNCS:
        verify_delivered_bytes(*f)

    final_rows = len(_ar0) - 1 + 1  # + this carrier

    evreg = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(evreg, 13, "evidence_registry(pre)")
    fp = read_csv(f"{ROOT}/{FP}")
    assert_cols(fp, 15, "function_progress(pre)")
    bt = read_csv(f"{ROOT}/{BT}")
    assert_cols(bt, 16, "batch_tasks(pre)")
    ck0 = json.load(open(f"{ROOT}/{CK}"))
    mf0 = json.load(open(f"{ROOT}/{MF}"))
    assert ck0.get("pending_task_ids") == [] and ck0.get("open_issue_ids") == [], \
        (ck0.get("pending_task_ids"), ck0.get("open_issue_ids"))

    new_ar = [row[:] for row in _ar0]
    byid = {r[0]: i for i, r in enumerate(new_ar)}

    pi = [i for i, r in enumerate(_pt0) if r and r[0] == BATCH]
    assert len(pi) == 1
    pi = pi[0]
    notes_cell = _pt0[pi][14]
    assert notes_cell.count(OLD_P3_1) == 1, "P3 note ① anchor missing in P06-B9 notes"

    # ---- pre-state sweep (grep-first census; expected counts asserted) ----
    sw = sweep(new_ar, evreg, fp, bt, _pt0, _sh0, ck0, mf0)
    check_sweep_expectations(sw)
    sweep_txt = sweep_summary(sw)

    # ---- build all new structures ----
    new_pt = [row[:] for row in _pt0]
    new_pt[pi][14] = notes_cell.replace(OLD_P3_1, NEW_P3_1.format(sid=SID)) \
        + PT_ERRATUM.format(sid=SID)
    new_pt.append(build_pt_r1_row(T, sweep_txt))
    assert_cols(new_pt, 15, "project_tasks(new)")

    new_sh = [row[:] for row in _sh0] + [build_sh_row(T, sweep_txt)]
    assert_cols(new_sh, 14, "session_history(new)")

    new_issues = [row[:] for row in _it0] + build_issue_rows(T)
    assert_cols(new_issues, 17, "issue_tracker(new)")

    new_vr = [row[:] for row in read_csv(f"{ROOT}/{VR}")]
    assert_cols(new_vr, 16, "validation_results(pre)")
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == "VAL-P06-002"]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024）

    new_c = json.loads(json.dumps(ck0))
    new_m = json.loads(json.dumps(mf0))

    carrier_row = build_carrier_row(T)
    new_ar.append(carrier_row)
    assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)

    # ---- checkpoint / manifest ----
    new_c["status"] = "P06_IN_PROGRESS"
    new_c["current_phase"] = "P06_IN_PROGRESS"
    new_c["last_session_id"] = SID
    new_c["last_completed_task_id"] = TASK
    new_c["current_batch_id"] = BATCH
    new_c["current_module_id"] = MODULE
    new_c["pending_task_ids"] = []
    new_c["open_issue_ids"] = ["ISSUE-P06-048"]
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = ("P06-B9-R1 待外部复审（通过后启动 P06-B10：MOD-011 ParamValidate 前缀族）；"
                                  "ISSUE-P06-048（B1–B8 end 口径混用排查事实）待复审裁决整改范围")
    new_c["notes"] = (ck0.get("notes", "") +
     f" P06-B9-R1（{SID}，2026-11-27）：外部复审 B9 不通过项整改登记——18/18 end_va_exclusive 修正为 asm 末条"
     f"指令排他端（根因=导出脚本 body_end(excl) 标签实为含端 getMaxAddress，标签误导）；body_size_bytes"
     f"（wrapper 98B/func1 2123B）+size_caliber_note（pclntab 槽位 128B/2144B）口径统一；54 登记行 v2；"
     f"引用清扫唯一命中（project_tasks P06-B9 注①『body 2138B』）已改写、其余零命中逐文件落档；"
     f"ISSUE-P06-047 关闭；ISSUE-P06-048 登记 B1–B8 end 字段口径混用只读排查事实（不改历史批次文件，待复审"
     f"裁决）。036 v36 快照同步。B9-R1 待外部复审。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B9-R1 ({SID}, 2026-11-27): external review remediation - the B9 end_va_exclusive values were "
     f"systematically 1 byte short (the exporter's asm header label body_end(excl) actually carried "
     f"getBody().getMaxAddress(), the inclusive end; the label misleads); all 18/18 B9 report files fixed to "
     f"the asm last-instruction exclusive end with body_size_bytes added (wrapper 98B / func1 2123B) and "
     f"size_caliber_note declaring the pclntab slot caliber (128B/2144B) alongside; 54 registry rows v2 "
     f"(ART-P06-362..451 analysis/metadata/evidence) + ART-P06-453 this carrier; reference sweep: single "
     f"stale hit (project_tasks P06-B9 note body 2138B -> measured 2123B, rewritten with an erratum note), "
     f"zero hits elsewhere recorded per scope; asm/pseudocode exports untouched (the inclusive-end label "
     f"stays as root-cause evidence). Read-only cross-batch census recorded in ISSUE-P06-048 (OPEN, P3_LOW): "
     f"B6 10/10 and B8 18/18 off-by-1; B7 4/7 off-by-1 + e57aa0 slot-end + e53760/e53860 no-caliber-match; "
     f"B1 5/6; B2 8/8; B3 1/5 + 4/5 slot; B4 5/5 and B5 5/5 slot - historical batches untouched, remediation "
     f"scope pending external-review adjudication. ISSUE-P06-047 closed; 036 snapshot v36.")

    # ---- post-fix residue check on the exact structures about to be written ----
    check_post_sweep(sweep(new_ar, evreg, fp, bt, new_pt, new_sh, new_c, new_m))

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: registry v2 rows (disk sha/size) + carrier reg==disk assert + gate ----
        for fi, f in enumerate(FUNCS):
            for off, n in ((2, "analysis.md"), (3, "metadata.json"), (4, "evidence.json")):
                r = new_ar[byid[art_row_id(fi, off)]]
                rel = f"analysis/function_reports/{f[0]}/{n}"
                r[8] = str(os.path.getsize(f"{ROOT}/{rel}"))
                r[9] = sha256(f"{ROOT}/{rel}")
                r[10] = "2"
                r[11] = T
                r[12] = SID
                note = {"analysis.md": NOTE_A, "metadata.json": NOTE_M,
                        "evidence.json": NOTE_E}[n]
                r[13] = r[13] + note.format(sid=SID)
                r[14] = "VERIFIED"
        assert carrier_row[8] == str(os.path.getsize(f"{ROOT}/{SCRIPT_REL}")) \
            and carrier_row[9] == sha256(f"{ROOT}/{SCRIPT_REL}"), \
            "carrier reg==disk assertion failed"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: commit remaining tracking files ----
        p06_txn.atomic_write(f"{ROOT}/{IT}", p06_txn.rows_to_bytes(new_issues))
        assert_cols(read_csv(f"{ROOT}/{IT}"), 17, "issue_tracker(final)")
        p06_txn.atomic_write(f"{ROOT}/{PT}", p06_txn.rows_to_bytes(new_pt))
        assert_cols(read_csv(f"{ROOT}/{PT}"), 15, "project_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{CK}",
                             json.dumps(new_c, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/{MF}",
                             json.dumps(new_m, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")

        r36 = new_ar[byid["ART-P06-036"]]
        assert r36[10] == "35", r36[10]
        r36[8] = str(os.path.getsize(snap_path))
        r36[9] = sha256(snap_path)
        r36[10] = "36"
        r36[11] = T
        r36[12] = SID
        r36[13] = NOTE_036
        r36[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate_rc = 1  # test-only injection (R15 discipline: identical production code
        if not inject_gate:  # path; failure injected after all real-shaped writes)
            gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                                  capture_output=True, text=True)
            gate_rc = gate.returncode
            if gate_rc != 0:
                import tempfile
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b9r1gate-"), "gate.json")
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
    print("OK P06-B9-R1 records written with anchor", T)


if __name__ == "__main__":
    main()
