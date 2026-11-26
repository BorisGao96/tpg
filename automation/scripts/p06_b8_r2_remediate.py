#!/usr/bin/env python3
"""P06-B8-R2 remediation: review findings on P06-B8 (CALL coords + AdsPicture samples).

Two review findings, both verified by three read-only sub-agents against the
exported asm (rel32 arithmetic self-checked, target resolves to 0xe49ac0):

1. All 9 func1 analysis.md files wrote the checkApikeyLimitForImages CALL
   address as the address of the following `CMP RAX,0xc8` (+5, or +0xf for
   AdsPicture which has alignment NOPs between CALL and CMP). True CALLs:
   e4cae0/e4d3c0/e4dca0/e4e580/e4ee60/e4f751/e50040/e50920/e51200.

2. FUNC-0xe4f100 (AdsPicture) missed a semantic block: 0xe4f714-0xe4f728
   initializes samples to 1 (0xe4f70b) and then, if reply.Samples(+0x28) is
   non-nil, overwrites the local with *reply.Samples (MOV R9,[RDX+0x28]/TEST/
   JZ 0xe4f72d/MOV R9,[R9]/MOV [RSP+0x60],R9) before passing &samples. The
   +5 instruction delta vs the family (389 vs 384) is exactly this block —
   the v1 "non-call orchestration difference" attribution was wrong, and the
   blanket claim "limiting count is decoupled from the business Samples
   field" is falsified by this function.

Per-function sample-count semantics (all instruction-level verified):
- override (default 1, *reply.Samples when non-nil): e4f100 only;
- constant &1 with a Samples field present but never dereferenced:
  e4d660 (+0x50), e4df40 (+0x48), e4e820 (+0x28) — zero dereferences of the
  field offset in the whole function;
- constant &1, type has no Samples field at all: e4c4a0, e4cd80, e4fa00,
  e502e0, e50bc0.

Fixed per function: analysis.md v2 (CALL coords x3, samples semantics by
kind, v2 header note), evidence.json v2 (claim tail corrected), metadata.json
v2 (role corrected + analysis.md hash recomputed) — ART rows for
analysis.md/metadata.json re-registered (276/286/296/306/316/326/336/346/356
and 277/287/297/307/317/327/337/347/357). EV-P06-050/052/054/056/058/060/062/
064/066 claims/details corrected with v2 notes (EV-P06-060 is the
review-flagged one). batch_tasks P06-B8 acceptance text and project_tasks
P06-B8 summary cell amended (v2 notes). Checkpoint/manifest receive appended
correction notes (historical entries preserved).

Registers: ART-P06-361 (this carrier), 036 v32. Closes ISSUE-P06-046.
Review holds P06-B8+ until this remediation is re-reviewed.

ONE-SHOT: four-record-class pre-flight before any write; the final gate runs
INSIDE the BaseException envelope (no validator after # POST-ENVELOPE).
All modified files are pre-existing and covered by byte-level backup/rollback.
Usage: p06_b8_r2_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
"""
import csv, hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261126-040"
TASK = "P06-B8-R2"
BATCH = "P06-B8"
MODULE = "MOD-011"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
BT = "tracking/csv/batch_tasks.csv"
PT = "tracking/csv/project_tasks.csv"
IT = "tracking/csv/issue_tracker.csv"
EVREG = "tracking/csv/evidence_registry.csv"
SH = "tracking/csv/session_history.csv"
VR = "tracking/csv/validation_results.csv"
CK = "tracking/session/session_checkpoint.json"
MF = "config/project_manifest.json"

F = [
 dict(fid='FUNC-0xe4c4a0', cmp='0xe4cae5', call='0xe4cae0', local1='0xe4caab',
      kind='nofield', off='', art_a='ART-P06-276', art_m='ART-P06-277', art_e='ART-P06-278', ev='EV-P06-050',
      role_old='核心调用 (Model,&栈局部1)——限流计数与业务 Samples 字段分离）',
      role_new='核心调用 (Model,&samples)——samples 恒 &1（类型无 Samples 字段，逐指令核实））'),
 dict(fid='FUNC-0xe4cd80', cmp='0xe4d3c5', call='0xe4d3c0', local1='0xe4d38b',
      kind='nofield', off='', art_a='ART-P06-286', art_m='ART-P06-287', art_e='ART-P06-288', ev='EV-P06-052',
      role_old='核心调用 (Model,&栈局部1)——限流计数与业务 Samples 字段分离）',
      role_new='核心调用 (Model,&samples)——samples 恒 &1（类型无 Samples 字段，逐指令核实））'),
 dict(fid='FUNC-0xe4d660', cmp='0xe4dca5', call='0xe4dca0', local1='0xe4dc6b',
      kind='field_noderef', off='0x50', art_a='ART-P06-296', art_m='ART-P06-297', art_e='ART-P06-298', ev='EV-P06-054',
      role_old='核心调用 (Model,&栈局部1)——限流计数与业务 Samples 字段分离）',
      role_new='核心调用 (Model,&samples)——samples 恒 &1（型有 Samples(@0x50) 字段但 asm 对该偏移零解引用））'),
 dict(fid='FUNC-0xe4df40', cmp='0xe4e585', call='0xe4e580', local1='0xe4e54b',
      kind='field_noderef', off='0x48', art_a='ART-P06-306', art_m='ART-P06-307', art_e='ART-P06-308', ev='EV-P06-056',
      role_old='核心调用 (Model,&栈局部1)——限流计数与业务 Samples 字段分离）',
      role_new='核心调用 (Model,&samples)——samples 恒 &1（型有 Samples(@0x48) 字段但 asm 对该偏移零解引用））'),
 dict(fid='FUNC-0xe4e820', cmp='0xe4ee65', call='0xe4ee60', local1='0xe4ee2b',
      kind='field_noderef', off='0x28', art_a='ART-P06-316', art_m='ART-P06-317', art_e='ART-P06-318', ev='EV-P06-058',
      role_old='核心调用 (Model,&栈局部1)——限流计数与业务 Samples 字段分离）',
      role_new='核心调用 (Model,&samples)——samples 恒 &1（型有 Samples(@0x28) 字段但 asm 对该偏移零解引用））'),
 dict(fid='FUNC-0xe4f100', cmp='0xe4f760', call='0xe4f751', local1='0xe4f70b',
      kind='override', off='0x28', art_a='ART-P06-326', art_m='ART-P06-327', art_e='ART-P06-328', ev='EV-P06-060',
      role_old='核心调用 (Model,&栈局部1)——限流计数与业务 Samples 字段分离）',
      role_new='核心调用 (Model,&samples)——samples 默认 1、reply.Samples(@0x28) 非空时取请求值'
               '（0xe4f714-0xe4f728 条件覆盖块；v2 补录））'),
 dict(fid='FUNC-0xe4fa00', cmp='0xe50045', call='0xe50040', local1='0xe5000b',
      kind='nofield', off='', art_a='ART-P06-336', art_m='ART-P06-337', art_e='ART-P06-338', ev='EV-P06-062',
      role_old='核心调用 (Model,&栈局部1)——限流计数与业务 Samples 字段分离）',
      role_new='核心调用 (Model,&samples)——samples 恒 &1（类型无 Samples 字段，逐指令核实））'),
 dict(fid='FUNC-0xe502e0', cmp='0xe50925', call='0xe50920', local1='0xe508eb',
      kind='nofield', off='', art_a='ART-P06-346', art_m='ART-P06-347', art_e='ART-P06-348', ev='EV-P06-064',
      role_old='核心调用 (Model,&栈局部1)——限流计数与业务 Samples 字段分离）',
      role_new='核心调用 (Model,&samples)——samples 恒 &1（类型无 Samples 字段，逐指令核实））'),
 dict(fid='FUNC-0xe50bc0', cmp='0xe51205', call='0xe51200', local1='0xe511cb',
      kind='nofield', off='', art_a='ART-P06-356', art_m='ART-P06-357', art_e='ART-P06-358', ev='EV-P06-066',
      role_old='核心调用 (Model,&栈局部1)——限流计数与业务 Samples 字段分离）',
      role_new='核心调用 (Model,&samples)——samples 恒 &1（类型无 Samples 字段，逐指令核实））'),
]
TOUCHED = [REG, SNAP, BT, PT, IT, EVREG, SH, VR, CK, MF]
for f in F:
    d = f"analysis/function_reports/{f['fid']}"
    TOUCHED += [f"{d}/analysis.md", f"{d}/metadata.json", f"{d}/evidence.json"]

U1_OLD = "1. &samples（常量 1）解读同 B6 StyleTransfer（该端点按 1 张图计额；asm 传参形态实证，置信 A）。"
U2_OLD = ("2. 型含 Samples 字段者（BoxTextGen/Document/IDPicture/AdsPicture）限流仍按栈局部 &1 计额"
          "——限流计数与业务字段分离（asm 实证，置信 A）。")
FAM_NOTE = ("2. 家族注记（v2 修正）：本批 9 函数中仅 FUNC-0xe4f100（AdsPicture）存在 samples 条件覆盖块"
            "（默认 1、reply.Samples 非空取请求值）——v1 的全称结论“限流计数与业务字段分离”被该反例证伪并撤回"
            "（复审 P06-B8 指正）。")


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


def fix_analysis(path, f):
    txt = open(path, encoding="utf-8").read()

    def sub(old, new, n):
        c = txt.count(old)
        if c != n:
            sys.exit(f"FATAL: {path}: {old[:40]!r} count {c} != {n}")
        return txt.replace(old, new)

    # 1. CALL coordinates (caller line x1, semantic+evidence rows x2)
    txt = sub(f"（FUNC-0xe49ac0 @{f['cmp']} 直呼）", f"（FUNC-0xe49ac0 @{f['call']} 直呼）", 1)
    txt = sub(f"CALL 0xe49ac0 @{f['cmp']}", f"CALL 0xe49ac0 @{f['call']}", 2)
    # 2. kind-specific samples semantics (semantic/evidence wording + open items)
    if f["kind"] == "nofield":
        u1_new = (f"1. samples 计额恒为栈局部 &1（{f['local1']} 常量初始化；类型无 Samples 字段——"
                  f"{f['local1']}→LEA R8 间无字段解引用，逐指令核实，v2）。")
        old_row = f"| 栈局部 Samples | {f['local1']} `MOV qword [RSP+0x60],0x1` |"
        new_row = (f"| samples 计额 | {f['local1']} `MOV qword [RSP+0x60],0x1`（常量初始化；"
                   "类型无 Samples 字段——恒 &1，v2 逐指令核实） |")
    elif f["kind"] == "field_noderef":
        u1_new = (f"1. samples 计额恒为栈局部 &1（{f['local1']} 常量初始化；型有 Samples(@{f['off']}) "
                  f"字段但整函数对该偏移零解引用——逐指令核实，v2）。")
        old_row = f"| 栈局部 Samples | {f['local1']} `MOV qword [RSP+0x60],0x1` |"
        new_row = (f"| samples 计额 | {f['local1']} `MOV qword [RSP+0x60],0x1`（常量初始化；"
                   f"型有 Samples(@{f['off']}) 字段但 asm 零解引用——恒 &1，v2 逐指令核实） |")
        old_p = "（&samples——型含 Samples 字段仍传栈局部 &1）"
        new_p = f"（&samples——型有 Samples(@{f['off']}) 字段但 asm 零解引用，恒 &1）"
        txt = sub(old_p, new_p, 2)
    else:
        u1_new = ("1. samples 计额：默认 1（0xe4f70b），reply.Samples(@0x28) 非空时取 *reply.Samples"
                  "（0xe4f714-0xe4f728 条件覆盖块逐指令实证——v2 补录，复审指正；v1 漏记该块且误称与业务字段分离）。")
        old_row = f"| 栈局部 Samples | {f['local1']} `MOV qword [RSP+0x60],0x1` |"
        new_row = f"| samples 默认 | {f['local1']} `MOV qword [RSP+0x60],0x1` |"
        old_p = "（&samples——型含 Samples 字段仍传栈局部 &1）"
        new_p = "（&samples——覆盖后值，见下方覆盖块）"
        txt = sub(old_p, new_p, 2)
    txt = sub(U1_OLD, u1_new, 1)
    txt = sub(U2_OLD, FAM_NOTE, 1)
    txt = sub(old_row, new_row, 1)
    if f["kind"] == "override":
        # semantic section: annotate init + insert the override pseudo-line
        old_sem = "// 0xe4f70b `MOV qword [RSP+0x60],0x1`（栈局部）"
        new_sem = ("// 0xe4f70b `MOV qword [RSP+0x60],0x1`（默认 1）\n"
                   "    if reply.Samples != nil { samples = *reply.Samples }                            "
                   "// 0xe4f714-0xe4f728：MOV R9,[RDX+0x28]/TEST R9/`JZ 0xe4f72d`/MOV R9,[R9]/"
                   "MOV [RSP+0x60],R9（0x28=Samples *int；v2 补录）")
        txt = sub(old_sem, new_sem, 1)
        # attribution fix for the +5 instructions
        txt = sub("（389 指令（较同族 +5：非调用编排差异——独有 CALL 集为空，diff 实证））",
                  "（389 指令（+5 恰为 samples 条件覆盖块 5 条——v2 修正归因：v1 误作编排差异，复审指正））", 1)
        # evidence table: add the override block rows after the 限流调用 row
        anchor = (f"| 限流调用 | 0xe4f72d RDI=[reply]/0xe4f730 RSI=[+0x8]（Model 串）"
                  f"/0xe4f74c LEA R8,[RSP+0x60]（&samples——覆盖后值，见下方覆盖块）"
                  f"；CALL 0xe49ac0 @{f['call']} |")
        new_rows = (anchor + "\n| **samples 默认** | 0xe4f70b `MOV qword [RSP+0x60],0x1` |\n"
                    "| **Samples 条件覆盖（v2 补录）** | 0xe4f714 `MOV R9,[RDX+0x28]`（reply.Samples @0x28）"
                    "+0xe4f720 `TEST R9,R9`+0xe4f723 `JZ 0xe4f72d`+0xe4f725 `MOV R9,[R9]`+0xe4f728 "
                    "`MOV [RSP+0x60],R9`——非空取 *reply.Samples（复审指正，v1 漏记） |")
        txt = sub(anchor, new_rows, 1)
    # 3. v2 header note on the open-items section
    txt = sub("## 未决问题（置信声明）\n",
              "## 未决问题（置信声明；v2（P06-B8-R2）：CALL 坐标修正——v1 误用 CMP 地址；"
              "samples 计额逐函数核实，复审 P06-B8 指正）\n", 1)
    # 4. no stale CALL coordinate may remain
    if f"CALL 0xe49ac0 @{f['cmp']}" in txt:
        sys.exit(f"FATAL: {path}: stale CALL coordinate remains")
    return txt.encode("utf-8")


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
        sys.exit("usage: p06_b8_r2_remediate.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert T.endswith("Z") and len(T) == 20, T

    # ---- ONE-SHOT pre-flight ----
    _hits = []
    if any(r and r[0] == "ISSUE-P06-046" for r in read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")[1:]):
        _hits.append("issue_tracker: ISSUE-P06-046")
    _ar0 = read_csv(f"{ROOT}/{REG}")
    if any(r and r[0] == "ART-P06-361" for r in _ar0[1:]):
        _hits.append("artifact_registry: ART-P06-361")
    if any(r and r[0] == TASK for r in read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")[1:]):
        _hits.append(f"project_tasks: {TASK}")
    if any(r and r[0] == SID for r in read_csv(f"{ROOT}/tracking/csv/session_history.csv")[1:]):
        _hits.append(f"session_history: {SID}")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present -> " + "; ".join(_hits) + "; refusing to re-run")
    # ---- preconditions: 18 registry rows at v1 + file bytes match ----
    _ar00 = {r[0]: r for r in _ar0[1:]}
    for f in F:
        for aid, suffix in ((f["art_a"], "analysis.md"), (f["art_m"], "metadata.json"),
                            (f["art_e"], "evidence.json")):
            r = _ar00.get(aid)
            rel = f"analysis/function_reports/{f['fid']}/{suffix}"
            if r is None or r[6] != rel or r[10] != "1":
                sys.exit(f"R2 GUARD: registry row {aid} precondition failed")
            if r[9] != sha256(f"{ROOT}/{rel}"):
                sys.exit(f"R2 GUARD: registry row {aid} sha does not match file on disk")

    # ================= Phase 1: read-only build =================
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry")
    new_ar = [row[:] for row in ar]
    final_rows = len(new_ar) - 1 + 1  # + this carrier

    it = read_csv(f"{ROOT}/{IT}")
    assert_cols(it, 17, "issue_tracker(pre)")
    new_issues = [row[:] for row in it]

    evreg = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(evreg, 13, "evidence_registry(pre)")
    new_ev = [row[:] for row in evreg]

    bt = read_csv(f"{ROOT}/{BT}")
    assert_cols(bt, 16, "batch_tasks(pre)")
    new_bt = [row[:] for row in bt]

    pt = read_csv(f"{ROOT}/{PT}")
    assert_cols(pt, 15, "project_tasks(pre)")
    new_pt = [row[:] for row in pt]

    sh = read_csv(f"{ROOT}/{SH}")
    assert_cols(sh, 14, "session_history(pre)")
    new_sh = [row[:] for row in sh]

    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results(pre)")
    new_vr = [row[:] for row in vr]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == "VAL-P06-002"]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T

    c = json.load(open(f"{ROOT}/{CK}"))
    new_c = json.loads(json.dumps(c))
    new_m = json.loads(json.dumps(json.load(open(f"{ROOT}/{MF}"))))

    # ---- build corrected report blobs ----
    report_blobs = {}
    metas = {}
    for f in F:
        d = f"analysis/function_reports/{f['fid']}"
        analysis_bytes = fix_analysis(f"{ROOT}/{d}/analysis.md", f)
        evj = json.loads(open(f"{ROOT}/{d}/evidence.json", encoding="utf-8").read())
        fixed = 0
        for e in evj.get("entries", []):
            if "本批 9 func1 全部传栈局部 &1" in e.get("claim", ""):
                e["claim"] = e["claim"].replace(
                    "——本批 9 func1 全部传栈局部 &1",
                    "——samples 计额分层（v2 修正）：仅 FUNC-0xe4f100 存在条件覆盖"
                    "（默认 1、reply.Samples 非空取 *reply.Samples），其余 8 函数恒 &1"
                    "（其中三个函数型有 Samples 字段但 asm 零解引用）")
                fixed += 1
        if fixed != 1:
            sys.exit(f"FATAL: {d}/evidence.json claim match count {fixed} != 1")
        evj["created_at"] = T
        evidence_b = (json.dumps(evj, ensure_ascii=False, indent=2) + "\n").encode("utf-8")
        mdj = json.loads(open(f"{ROOT}/{d}/metadata.json", encoding="utf-8").read())
        if f["role_old"] not in mdj["role"]:
            sys.exit(f"FATAL: {d}/metadata.json role substring not found")
        mdj["role"] = mdj["role"].replace(f["role_old"], f["role_new"])
        mdj["files"]["analysis.md"] = {"size": len(analysis_bytes), "sha256": sha_bytes(analysis_bytes)}
        mdj["created_at"] = T
        metadata_b = (json.dumps(mdj, ensure_ascii=False, indent=2) + "\n").encode("utf-8")
        report_blobs[f"{d}/analysis.md"] = analysis_bytes
        report_blobs[f"{d}/evidence.json"] = evidence_b
        report_blobs[f"{d}/metadata.json"] = metadata_b
        metas[f["fid"]] = (analysis_bytes, evidence_b, metadata_b)

    # ---- registry rows (post-write sha in Phase 2) ----
    byid = {r[0]: i for i, r in enumerate(new_ar)}
    carrier = "automation/scripts/p06_b8_r2_remediate.py"
    new_ar.append(["ART-P06-361", TASK, BATCH, "", MODULE, "REMEDIATION_SCRIPT",
                   carrier, "PYTHON",
                   str(os.path.getsize(f"{ROOT}/{carrier}")), sha256(f"{ROOT}/{carrier}"),
                   "1", T, SID,
                   "P06-B8-R2 整改脚本（复审 P06-B8 两项：①9 个 func1 报告 CALL 坐标误写为后续 CMP "
                   "RAX,0xc8 地址——真实 CALL 0xe4cae0/0xe4d3c0/0xe4dca0/0xe4e580/0xe4ee60/0xe4f751/"
                   "0xe50040/0xe50920/0xe51200（三只读子代理 rel32 反算自证，目标均解得 0xe49ac0）；"
                   "②FUNC-0xe4f100 漏记 samples 条件覆盖块（0xe4f714-0xe4f728：默认 1、reply.Samples"
                   "(@0x28) 非空取 *reply.Samples——&samples 传覆盖后值，限流计数与业务字段不分离），"
                   "+5 指令恰为该块（v1 归因错误修正）；逐函数分层核实：其余 8 函数恒 &1（其中 "
                   "BoxTextGen/Document/IDPicture 型有 Samples 字段但整函数零解引用该偏移）；"
                   "9×(analysis.md v2+evidence.json v2+metadata.json v2)=27 文件修正、18 登记行 v2、"
                   "EV-P06-050..066 奇数九条 claim 修正、batch/project 两行验收文本 v2 修正；"
                   "三只读子代理核实+生产事务载体：最终门禁在包络内+包络外零验证器；自带双形状自测/"
                   "结构自检/预检守卫）",
                   "VERIFIED",
                   ";".join(f["art_a"] for f in F) + ";" + ";".join(f["art_m"] for f in F) + ";" +
                   ";".join(f["art_e"] for f in F)])
    assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)

    # ---- EV rows: claim/detail corrections + notes ----
    for f in F:
        ei = [i for i, r in enumerate(new_ev) if r and r[0] == f["ev"]][0]
        r = new_ev[ei]
        old_claim = "核心调用 (Model,&栈局部1)"
        if r[8].count(old_claim) != 1:
            sys.exit(f"FATAL: EV {f['ev']} claim anchor count != 1")
        if f["kind"] == "override":
            r[8] = r[8].replace(old_claim,
                "核心调用 (Model,&samples——默认 1、reply.Samples 非空取请求值)")
        else:
            r[8] = r[8].replace(old_claim, "核心调用 (Model,&samples)")
        old_det = (f"栈局部 {f['local1']} MOV 1+LEA R8——限流计数与业务 Samples 字段分离"
                   "（型含 Samples 字段者亦然）；"
                   f"CALL 0xe49ac0 @{f['cmp']}；无默认值块/Marshal 回填")
        if r[8].count(old_det) != 1:
            sys.exit(f"FATAL: EV {f['ev']} detail anchor count != 1")
        if f["kind"] == "nofield":
            new_det = (f"samples 初始化 {f['local1']} MOV 1——类型无 Samples 字段、恒 &1"
                       "（init→LEA 间无字段解引用，逐指令核实）；"
                       f"CALL 0xe49ac0 @{f['call']}；无默认值块/Marshal 回填")
        elif f["kind"] == "field_noderef":
            new_det = (f"samples 初始化 {f['local1']} MOV 1——型有 Samples(@{f['off']}) 字段但整函数"
                       "对该偏移零解引用、恒 &1（逐指令核实）；"
                       f"CALL 0xe49ac0 @{f['call']}；无默认值块/Marshal 回填")
        else:
            new_det = ("samples 默认 1（0xe4f70b）+条件覆盖块 0xe4f714-0xe4f728"
                       "（reply.Samples(@0x28) 非空取 *reply.Samples——限流计数取请求值，不复分离）；"
                       f"CALL 0xe49ac0 @{f['call']}；无默认值块/Marshal 回填")
        r[8] = r[8].replace(old_det, new_det)
        r[11] = T
        r[12] = (r[12] + f"；v2（P06-B8-R2/{SID}）：CALL 坐标修正（v1 误作 CMP 地址 @{f['cmp']}）"
                 "+samples 计额逐函数核实修正")
    assert_cols(new_ev, 13, "evidence_registry(new)")

    # ---- batch_tasks acceptance text ----
    bi = [i for i, r in enumerate(new_bt) if r and r[0] == BATCH][0]
    _old_bt = "限流计数与业务 Samples 字段分离实证（四处型含 Samples 仍传栈局部 &1）"
    _new_bt = ("samples 计额逐函数核实（v2 修正：仅 AdsPicture 条件覆盖——默认 1/Samples 非空取请求值；"
               "其余 8 函数恒 &1，其中三个函数型有字段但零解引用）")
    _hit_cols = [j for j in range(1, 16) if _old_bt in new_bt[bi][j]]
    if len(_hit_cols) != 1:
        sys.exit(f"FATAL: batch_tasks acceptance substring hits {_hit_cols} != [1 col]")
    new_bt[bi][_hit_cols[0]] = new_bt[bi][_hit_cols[0]].replace(_old_bt, _new_bt)
    assert_cols(new_bt, 16, "batch_tasks(new)")

    # ---- project_tasks summary cell ----
    pi = [i for i, r in enumerate(new_pt) if r and r[0] == BATCH][0]
    _old_pt = "限流计数与业务 Samples 分离实证"
    _hit_cols = [j for j in range(1, 15) if _old_pt in new_pt[pi][j]]
    if len(_hit_cols) != 1:
        sys.exit(f"FATAL: project_tasks summary substring hits {_hit_cols} != [1 col]")
    new_pt[pi][_hit_cols[0]] = new_pt[pi][_hit_cols[0]].replace(_old_pt,
        "samples 计额逐函数核实修正（v2：仅 AdsPicture 条件覆盖）")

    # ---- issue ----
    def full_issue(iid, itype, title, desc, pri, sev, sol, res, arts, t, sid):
        return [iid, itype, title, desc, "", MODULE, pri, sev, "CLOSED", sid, "",
                sol, res, arts, t, t, t]
    new_issues.append(full_issue("ISSUE-P06-046", "SEMANTIC_ANALYSIS_ERROR",
        "两项（复审）：①9 func1 CALL 坐标误用 CMP 地址；②e4f100 漏记 samples 条件覆盖块且全称分离结论被证伪",
        "复审 P06-B8：①9 个 func1 报告把 checkApikeyLimitForImages 的 CALL 地址写成后续 CMP RAX,0xc8 "
        "地址（+5；AdsPicture +0xf 系 CALL/CMP 间对齐 NOP）——真实 CALL 0xe4cae0/0xe4d3c0/0xe4dca0/"
        "0xe4e580/0xe4ee60/0xe4f751/0xe50040/0xe50920/0xe51200（三只读子代理 rel32 反算自证）；"
        "②AdsPicture asm 0xe4f714-0xe4f728 为 samples 条件覆盖块（默认 1，reply.Samples(@0x28) 非空取 "
        "*reply.Samples 后传 &samples——限流计数与业务字段不分离），报告与 EV-P06-060 漏记并误称分离；"
        "+5 指令恰为该块（v1 归因编排差异错误）。逐函数分层核实：BoxTextGen/Document/IDPicture 型有 "
        "Samples 字段但整函数零解引用（恒 &1）；Doodle/PanoramaGen/SR/InPaint/Infer 类型无字段（恒 &1）",
        "P1_HIGH", "MEDIUM",
        "P06-B8-R2：9×(analysis.md v2+evidence.json v2+metadata.json v2)——CALL 坐标修正+samples 计额"
        "分层表述（AdsPicture 补录覆盖块坐标）+role 修正；18 登记行 v2 重登记（276/286/296/306/316/326/"
        "336/346/356+metadata 各 +1）；EV-P06-050/052/054/056/058/060/062/064/066 claim/detail 修正；"
        "batch/project 验收文本 v2 修正；三只读子代理核实+生产事务载体",
        "已整改：27 报告文件+18 登记行+9 EV 行+2 追踪行随写重算落盘并经门禁核验（本事务内更新）",
        "ART-P06-361", T, SID))
    assert_cols(new_issues, 17, "issue_tracker(new)")

    # ---- project task ----
    new_pt.append([TASK, "P06", "P06-B8 复审整改 R2（CALL 坐标+AdsPicture samples 覆盖块）",
         "复审 P06-B8 两项：①9 func1 CALL 坐标误作 CMP 地址；②e4f100 漏记 samples 条件覆盖块"
         "（0xe4f714-0xe4f728）且分离结论被证伪。三只读子代理逐指令核实后分层修正：27 报告文件+18 登记行+"
         "9 EV 行+batch/project 验收文本",
         "P06-B8", "P1_HIGH", "COMPLETED", "AI", "",
         "analysis/function_reports/FUNC-0xe4f100/analysis.md",
         "automation/scripts/p06_b8_r2_remediate.py;analysis/function_reports/FUNC-0xe4c4a0..FUNC-0xe50bc0;tracking/csv/*.csv;automation/validators/p06_registry_validation.json",
         "CALL 坐标按 asm 修正；samples 计额分层（override 1/恒 &1×8）逐函数落档；"
         "036 v32 快照与本提交树同步；记录时间==定点提交时间",
         T, T,
         "ISSUE-P06-046 CLOSED；B8+ 暂缓待复审（复审指令）"],
        )
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- session history ----
    new_sh.append([SID, "2026-11-26",
         "P06-B8 复审整改 R2（CALL 坐标修正+AdsPicture samples 覆盖块补录）",
         "P06", BATCH, ";".join(f["fid"] for f in F),
         "复审两项成立，派发三只读子代理逐指令核实（rel32 反算自证 CALL 目标均 0xe49ac0）：①9 func1 CALL "
         "坐标误作 CMP 地址——真实 0xe4cae0/0xe4d3c0/0xe4dca0/0xe4e580/0xe4ee60/0xe4f751/0xe50040/"
         "0xe50920/0xe51200，analysis.md×9 三处坐标修正；②AdsPicture 0xe4f714-0xe4f728 samples 条件覆盖块"
         "漏记（默认 1、reply.Samples(@0x28) 非空取 *reply.Samples）——语义补录+未决项改写+++5 归因修正；"
         "逐函数分层核实：BoxTextGen/Document/IDPicture 型有字段但零解引用（恒 &1）、其余 5 函数类型无字段"
         "（恒 &1）——v1 全称分离结论撤回。27 报告文件 v2+18 登记行 v2+9 EV 行修正+batch/project 验收文本"
         "修正。036 v32 快照在 R2 最终文件集重生成（434 行=提交树登记行数）",
         "automation/scripts/p06_b8_r2_remediate.py;analysis/function_reports/FUNC-0xe4c4a0..FUNC-0xe50bc0;tracking/csv/*.csv;automation/validators/p06_registry_validation.json;tracking/session/session_checkpoint.json;config/project_manifest.json",
         9, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..046(CLOSED)",
         f"{ROOT}/tracking/session/session_checkpoint.json",
         "P06-B8+：MOD-011 图片闭包族余量（9 对）暂缓——R2 待复审（复审指令：暂不进入 B8+）；"
         "ParamValidate 前缀族与 P05-005 并行待办",
         "复现命令：python3 automation/scripts/p06_b8_r2_remediate.py --self-test 与 "
         "--test-no-post-envelope-exit（应 PASS）；git archive HEAD 干净副本运行验证器应 PASS；"
         "sed -n '295p' analysis/function_reports/FUNC-0xe4c4a0/disassembly.asm 可复核 CALL@0xe4cae0；"
         "sed -n '288,300p' FUNC-0xe4f100/disassembly.asm 可复核覆盖块；本提交以 GIT_*_DATE 定点"],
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
    new_c["next_session_plan"] = ("P06-B8+：MOD-011 图片闭包族余量（9 对）——R2 待复审后启动（复审指令暂缓）；"
     "ParamValidate 前缀族；P05-005 行表回填并行")
    new_c["notes"] = (c.get("notes", "") +
     f" P06-B8-R2（{SID}，2026-11-26）：复审两项修正——9 func1 CALL 坐标（v1 误作 CMP 地址）+"
     f"AdsPicture samples 条件覆盖块补录（0xe4f714-0xe4f728，限流计数取请求值）；逐函数分层核实恒 &1×8"
     f"（三只读子代理核实）（ISSUE-P06-046）。036 v32 快照同步。B8+ 暂缓待复审。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B8-R2 ({SID}): review fix - (1) the 9 func1 CALL coordinates were the following CMP address; "
     f"true CALLs pinned via rel32 self-check (e4cae0/e4d3c0/e4dca0/e4e580/e4ee60/e4f751/e50040/e50920/"
     f"e51200); (2) AdsPicture carries a samples conditional-override block (0xe4f714-0xe4f728: default 1, "
     f"*reply.Samples when non-nil) missed in v1 — the blanket decoupled-count claim is retracted; "
     f"per-function semantics stratified and pinned (three read-only sub-agents verified). "
     f"ISSUE-P06-046 closed; 036 snapshot v32.")

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: write corrected files + registry (post-write sha) + gate ----
        for rel, blob in report_blobs.items():
            p06_txn.atomic_write(f"{ROOT}/{rel}", blob)
        _notes = {
            "a": ("；v2（P06-B8-R2/{sid}）：CALL 坐标修正（v1 误作 CMP 地址 @{cmp}）+samples 计额"
                  "分层修正（{kindtxt}），sha/size 随写入重算"),
            "m": ("；v2（P06-B8-R2/{sid}）：role 修正+analysis.md 哈希重算（v2 内容修正），"
                  "sha/size 随写入重算"),
        }
        for f in F:
            for aid, rel in ((f["art_a"], f"analysis/function_reports/{f['fid']}/analysis.md"),
                             (f["art_m"], f"analysis/function_reports/{f['fid']}/metadata.json"),
                             (f["art_e"], f"analysis/function_reports/{f['fid']}/evidence.json")):
                r = new_ar[byid[aid]]
                r[8] = str(os.path.getsize(f"{ROOT}/{rel}"))
                r[9] = sha256(f"{ROOT}/{rel}")
                r[10] = "2"
                r[11] = T
                r[12] = SID
                kindtxt = {
                    "nofield": "恒 &1（无字段×5 组之一）",
                    "field_noderef": "恒 &1（型有字段但零解引用）",
                    "override": "AdsPicture 条件覆盖补录",
                }[f["kind"]]
                if aid == f["art_a"]:
                    r[13] = r[13] + _notes["a"].format(sid=SID, cmp=f["cmp"], kindtxt=kindtxt)
                elif aid == f["art_m"]:
                    r[13] = r[13] + _notes["m"].format(sid=SID)
                else:
                    r[13] = r[13] + ("；v2（P06-B8-R2/{sid}）：条目声明同步 samples 计额分层"
                                     "（CALL 坐标+覆盖块补录），sha/size 随写入重算").format(sid=SID)
                r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: commit remaining tracking files, then the registry ----
        p06_txn.atomic_write(f"{ROOT}/{IT}", p06_txn.rows_to_bytes(new_issues))
        assert_cols(read_csv(f"{ROOT}/{IT}"), 17, "issue_tracker(final)")
        p06_txn.atomic_write(f"{ROOT}/{EVREG}", p06_txn.rows_to_bytes(new_ev))
        assert_cols(read_csv(f"{ROOT}/{EVREG}"), 13, "evidence_registry(final)")
        p06_txn.atomic_write(f"{ROOT}/{BT}", p06_txn.rows_to_bytes(new_bt))
        assert_cols(read_csv(f"{ROOT}/{BT}"), 16, "batch_tasks(final)")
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

        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r = new_ar[byid2["ART-P06-036"]]
        assert r[10] == "31", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "32"
        r[11] = T
        r[12] = SID
        r[13] = ("VAL-P06-002 验证记录（v32：P06-B8-R2 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                              capture_output=True, text=True)
        if gate.returncode != 0:
            import tempfile
            _dbg = os.path.join(tempfile.mkdtemp(prefix="b8r2gate-"), "gate.json")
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
    print("OK P06-B8-R2 records written with anchor", T)


if __name__ == "__main__":
    main()
