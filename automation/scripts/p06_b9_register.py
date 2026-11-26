#!/usr/bin/env python3
"""P06-B9 registration: MOD-011 image-closure family remainder (9 pairs, 18 fns).

Batch scope (AGENTS §8 adaptive mini-batch; checkpoint plan "P06-B8+", review
passed on P06-B8 incl. R1/R2): the last 9 image-closure wrapper/func1 pairs —
ExtractImageFeature, SamClickMatting, SamAutoMask, ChangeBg, Color, Ocr,
AutoRmWatermark, OcrTable, SimpleDraw — 18 functions, all 384-instruction
StyleTransfer-shaped func1 (no defaults/marshal; every param type lacks a
Samples field, so no conditional-override block anywhere in this batch).
Core split: 7x V1 (checkApikeyLimitForImages FUNC-0xe49ac0) + 2x V2
(checkApikeyLimitForImagesV2 FUNC-0xe58580 — ChangeBg.func1/SimpleDraw.func1,
the only two in the whole family; their call sites 0xe54ba0/0xe57800 pass
R8=&1 *int stack-local, call-side corroboration for the B5 third-param *T
open item). 9/9 constant &1 counting double-verified (7xV1 in-function asm +
2xV2 call-side). External review passed 0xP1; rel32 constant fixes applied
during review on 4 functions (e51d80/e55720/e56000/e568e0) are already in the
delivered files. middle_freq_limit.go family closed: 64/64.

DELTA vs the B8 template (all other discipline unchanged): the 90 report files
were delivered by the analysis session (analysis.md/disassembly.asm/
pseudocode_ghidra.c are read-only inputs here — never rewritten). The script
mechanically BACKFILLS metadata.json/evidence.json only (session_id,
artifact_ids, registered_evidence_ids, created_at=anchor; the fulfilled
"registration_note" is dropped); EV claims are extracted mechanically from
each evidence.json (no re-analysis). Pre-write refusal therefore guards the
backfill targets: any metadata.json already carrying session_id (a completed
registration) -> refuse; any of the 90 expected files missing -> refuse.

Discipline (P06-B2-R1/R2/R3 + B3/B4/B5/B6/B7/B8 lineage, unchanged): ONE-SHOT
four-record-class guard; one transactional envelope (final gate INSIDE the
envelope; BaseException rollback restores pre-run bytes of every touched
file); --test-rollback (isolated tree = git archive HEAD a915d2c2… + version-
pinned overlay 035/046/THIS script + report overlay whose metadata/evidence
are round-trip-verified pristine reconstructions of the delivered bytes +
injected run then clean retry + changeset equality vs the production tree,
ART-P06-036 size/sha exempted); --test-refusal; --self-test (production
assert_cols negative+positive); --test-no-post-envelope-exit; all record
timestamps == the pinned commit anchor (argv[1]).

Usage: p06_b9_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --test-no-post-envelope-exit | --test-rollback |
            --test-refusal | --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, re, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261126-041"
BATCH = "P06-B9"
TASK = "P06-B9"
MODULE = "MOD-011"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
FUNCS = [
    ("FUNC-0xe51420", "app/internal/router/middleware.(*middleware).FreqLimitForImagesExtractImageFeature",
     "0xe51420", "0xe51481", 26, "middle_freq_limit.go:1020", False),
    ("FUNC-0xe514a0", "app/internal/router/middleware.(*middleware).FreqLimitForImagesExtractImageFeature.func1",
     "0xe514a0", "0xe51cea", 384, "middle_freq_limit.go:1021", False),
    ("FUNC-0xe51d00", "app/internal/router/middleware.(*middleware).FreqLimitForImagesSamClickMatting",
     "0xe51d00", "0xe51d61", 26, "middle_freq_limit.go:1057", False),
    ("FUNC-0xe51d80", "app/internal/router/middleware.(*middleware).FreqLimitForImagesSamClickMatting.func1",
     "0xe51d80", "0xe525ca", 384, "middle_freq_limit.go:1058", False),
    ("FUNC-0xe525e0", "app/internal/router/middleware.(*middleware).FreqLimitForImagesSamAutoMask",
     "0xe525e0", "0xe52641", 26, "middle_freq_limit.go:1094", False),
    ("FUNC-0xe52660", "app/internal/router/middleware.(*middleware).FreqLimitForImagesSamAutoMask.func1",
     "0xe52660", "0xe52eaa", 384, "middle_freq_limit.go:1095", False),
    ("FUNC-0xe544e0", "app/internal/router/middleware.(*middleware).FreqLimitForImagesChangeBg",
     "0xe544e0", "0xe54541", 26, "middle_freq_limit.go:1263", False),
    ("FUNC-0xe54560", "app/internal/router/middleware.(*middleware).FreqLimitForImagesChangeBg.func1",
     "0xe54560", "0xe54daa", 384, "middle_freq_limit.go:1264", True),
    ("FUNC-0xe54dc0", "app/internal/router/middleware.(*middleware).FreqLimitForImagesColor",
     "0xe54dc0", "0xe54e21", 26, "middle_freq_limit.go:1300", False),
    ("FUNC-0xe54e40", "app/internal/router/middleware.(*middleware).FreqLimitForImagesColor.func1",
     "0xe54e40", "0xe5568a", 384, "middle_freq_limit.go:1301", False),
    ("FUNC-0xe556a0", "app/internal/router/middleware.(*middleware).FreqLimitForImagesOcr",
     "0xe556a0", "0xe55701", 26, "middle_freq_limit.go:1337", False),
    ("FUNC-0xe55720", "app/internal/router/middleware.(*middleware).FreqLimitForImagesOcr.func1",
     "0xe55720", "0xe55f6a", 384, "middle_freq_limit.go:1338", False),
    ("FUNC-0xe55f80", "app/internal/router/middleware.(*middleware).FreqLimitForImagesAutoRmWatermark",
     "0xe55f80", "0xe55fe1", 26, "middle_freq_limit.go:1374", False),
    ("FUNC-0xe56000", "app/internal/router/middleware.(*middleware).FreqLimitForImagesAutoRmWatermark.func1",
     "0xe56000", "0xe5684a", 384, "middle_freq_limit.go:1375", False),
    ("FUNC-0xe56860", "app/internal/router/middleware.(*middleware).FreqLimitForImagesOcrTable",
     "0xe56860", "0xe568c1", 26, "middle_freq_limit.go:1411", False),
    ("FUNC-0xe568e0", "app/internal/router/middleware.(*middleware).FreqLimitForImagesOcrTable.func1",
     "0xe568e0", "0xe5712a", 384, "middle_freq_limit.go:1412", False),
    ("FUNC-0xe57140", "app/internal/router/middleware.(*middleware).FreqLimitForImagesSimpleDraw",
     "0xe57140", "0xe571a1", 26, "middle_freq_limit.go:1448", False),
    ("FUNC-0xe571c0", "app/internal/router/middleware.(*middleware).FreqLimitForImagesSimpleDraw.func1",
     "0xe571c0", "0xe57a0a", 384, "middle_freq_limit.go:1449", True),
]
REPORT_FILES = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
                for n in ("analysis.md", "disassembly.asm", "pseudocode_ghidra.c",
                          "metadata.json", "evidence.json")]
BACKFILLED = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
              for n in ("metadata.json", "evidence.json")]
ART_TYPES = [("disassembly.asm", "DISASSEMBLY", "ASM", "Ghidra 12.2 listing 导出（E2）"),
             ("pseudocode_ghidra.c", "PSEUDOCODE", "C", "Ghidra 12.2 反编译输出（E2，非源码真相）"),
             ("analysis.md", "FUNCTION_ANALYSIS", "MD", "P06-B9 语义分析报告"),
             ("metadata.json", "FUNCTION_REPORT_METADATA", "JSON", "函数报告元数据（边界/来源/输入钉扎/文件哈希）"),
             ("evidence.json", "FUNCTION_EVIDENCE", "JSON", "函数级证据登记")]
ART_BASE = 362  # 90 report rows -> ART-P06-362..451; script row -> ART-P06-452 (asserted free)
EV_BASE = 67    # 18 functions -> EV-P06-067..084 (zero-padded, asserted free)
SCRIPT_REL = "automation/scripts/p06_b9_register.py"
TOUCHED = [REG, SNAP,
           "tracking/csv/evidence_registry.csv",
           "tracking/csv/function_progress.csv",
           "tracking/csv/module_tasks.csv",
           "tracking/csv/batch_tasks.csv",
           "tracking/csv/project_tasks.csv",
           "tracking/csv/session_history.csv",
           "tracking/csv/validation_results.csv",
           "tracking/session/session_checkpoint.json",
           "config/project_manifest.json"] + BACKFILLED
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "a915d2c2aa029ec2185dbf27bd6c421497f3ea06"  # P06-B8-R2 (pre-B9 tree)
V2_REFS_EV = "EV-P06-030"  # B5 FUNC-0xe58580 evidence (call-side corroboration target)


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


def art_id(fi, i):
    return f"ART-P06-{ART_BASE + fi * 5 + i}"


def ev_id(fi):
    return f"EV-P06-{EV_BASE + fi:03d}"


def extract_claim(fid):
    """Mechanical extraction from the delivered evidence.json (no re-analysis):
    the E5 semantic entry plus the core-call / stack-local coordinates."""
    ev = json.load(open(f"{ROOT}/analysis/function_reports/{fid}/evidence.json", encoding="utf-8"))
    e5 = [e for e in ev["entries"] if e["level"] == "E5"]
    assert len(e5) == 1, (fid, "E5 entries", len(e5))
    claim = e5[0]["claim"]
    tgt = re.search(r"核心 CALL (0x[0-9a-f]+) @(0x[0-9a-f]+) rel32 自证", claim)
    cnt = re.search(r"@(?P<mov>0x[0-9a-f]+) `MOV \[RSP\+0x60\],0x1`.*?@(?P<lea>0x[0-9a-f]+) LEA R8",
                    claim, re.S)
    bind = re.search(r"绑定 (Images\w+)（(\d+) 字段", claim)
    return {"claim": claim,
            "call": (tgt.group(1), tgt.group(2)) if tgt else None,
            "mov": cnt.group("mov") if cnt else None,
            "lea": cnt.group("lea") if cnt else None,
            "ptype": bind.group(1) if bind else None,
            "nfields": int(bind.group(2)) if bind else None}


def build_metadata(fid, T, art_ids):
    """Backfill the delivered metadata.json: session/artifact ids, anchor time;
    drop the fulfilled registration_note; re-verify the embedded file hashes."""
    p = f"{ROOT}/analysis/function_reports/{fid}/metadata.json"
    md = json.load(open(p, encoding="utf-8"))
    md["session_id"] = SESSION
    md["artifact_ids"] = art_ids
    md.pop("registration_note", None)  # fulfilled by this run
    md["created_at"] = T
    for n in ("disassembly.asm", "pseudocode_ghidra.c", "analysis.md"):
        fp = f"{ROOT}/analysis/function_reports/{fid}/{n}"
        md["files"][n] = {"size": os.path.getsize(fp), "sha256": sha256(fp)}
    return (json.dumps(md, ensure_ascii=False, indent=2) + "\n").encode("utf-8")


def build_evidence(fid, T, art_ids, refs):
    p = f"{ROOT}/analysis/function_reports/{fid}/evidence.json"
    ev = json.load(open(p, encoding="utf-8"))
    ev["session_id"] = SESSION
    ev["registered_evidence_ids"] = refs
    ev["artifact_ids"] = art_ids
    ev["created_at"] = T
    return (json.dumps(ev, ensure_ascii=False, indent=2) + "\n").encode("utf-8")


def build_art_rows(T):
    rows = []
    for fi, (fid, name, entry, end, ninstr, src, v2) in enumerate(FUNCS):
        d = f"analysis/function_reports/{fid}"
        descs = {t[0]: t[3] for t in ART_TYPES}
        for i, (n, typ, fmt, _d) in enumerate(ART_TYPES):
            rows.append((art_id(fi, i), fid, d + "/" + n, typ, fmt, descs[n]))
    rows.append((art_id(len(FUNCS), 0), "", SCRIPT_REL, "REGISTRATION_SCRIPT", "PYTHON",
                 "P06-B9 登记脚本（MOD-011 图片闭包族收尾 9 对 18 函数：ExtractImageFeature/SamClickMatting/"
                 "SamAutoMask/ChangeBg/Color/Ocr/AutoRmWatermark/OcrTable/SimpleDraw——384 指令型骨架（全部参数型"
                 "无 Samples 字段、无条件覆盖块）；核心 7×V1（0xe49ac0）+2×V2（0xe58580 唯二，调用侧 R8=&1 补证 "
                 "B5 第三参 *T）；9/9 恒 &1 双重验证；9 参数类型全字段解码（7-17 字段）；报告文件由分析会话交付、"
                 "本脚本仅机械回填 session_id/artifact_ids/created_at（写入前拒绝已回填目标）；EV claim 从 "
                 "evidence.json 机械提取；登记纪律=四类预检+回滚验证+拒绝负测；生产事务载体：最终门禁在包络内+"
                 "包络外零验证器；自带双形状自测/结构自检）"))
    return rows


def append_art_rows(new_ar, T):
    for aid, fid, path, typ, fmt, desc in build_art_rows(T):
        p = f"{ROOT}/{path}"
        new_ar.append([aid, TASK, BATCH, fid, MODULE, typ, path, fmt,
                       str(os.path.getsize(p)), sha256(p),
                       "1", T, SESSION, desc, "VERIFIED",
                       "ART-P06-035;ART-P06-046" if fid == "" else ""])


def iso_ok(t):
    return t.endswith("Z") and len(t) == 20


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p06b9refusal-")
    try:
        subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                       stdout=open(os.path.join(td, "base.tar"), "wb"))
        subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
        _overlay_test_tree(td)
        sentinel_path = os.path.join(td, "analysis/function_reports/FUNC-0xe51420/metadata.json")
        md = json.load(open(sentinel_path, encoding="utf-8"))
        md["session_id"] = "S-20261126-041"  # simulate a completed backfill
        open(sentinel_path, "w", encoding="utf-8").write(json.dumps(md, ensure_ascii=False, indent=2) + "\n")
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-TEST FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRE-WRITE REFUSAL" in r.stderr, \
            f"REFUSAL-TEST FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        for x in TOUCHED:
            assert open(os.path.join(td, x), "rb").read() == pre[x], \
                f"REFUSAL-TEST FAIL: TOUCHED file modified: {x}"
        print("REFUSAL-TEST PASS: pre-backfilled metadata target -> refused (non-zero exit, "
              "refusal message), all TOUCHED files byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p06b9rollback-")
    try:
        subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                       stdout=open(os.path.join(td, "base.tar"), "wb"))
        subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        base_counts = {x: len(base[x].splitlines()) for x in
                       ("tracking/csv/artifact_registry.csv",
                        "tracking/csv/evidence_registry.csv",
                        "tracking/csv/function_progress.csv",
                        "tracking/csv/batch_tasks.csv",
                        "tracking/csv/project_tasks.csv",
                        "tracking/csv/session_history.csv")}
        r1 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td, "--inject-final-gate"],
                            capture_output=True, text=True, cwd=td)
        assert r1.returncode != 0, "ROLLBACK-TEST FAIL: injected run exited 0"
        for x in TOUCHED:
            now = open(os.path.join(td, x), "rb").read()
            assert now == base[x], f"ROLLBACK-TEST FAIL: {x} not restored byte-identically"
        for x, n in base_counts.items():
            assert len(open(os.path.join(td, x), "rb").read().splitlines()) == n, \
                f"ROLLBACK-TEST FAIL: row count changed: {x}"
        r2 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td], capture_output=True, text=True, cwd=td)
        assert r2.returncode == 0, f"ROLLBACK-TEST FAIL: retry failed: {r2.stderr[-600:]}"
        for rel in REPORT_FILES + TOUCHED:
            prod = open(os.path.join(ROOT, rel), "rb").read()
            test = open(os.path.join(td, rel), "rb").read()
            if SNAP in rel:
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
        print("ROLLBACK-TEST PASS: injected final-gate failure rolled back every TOUCHED "
              "file byte-identically and preserved row counts; clean retry succeeded; "
              "changeset byte-equal to the production tree "
              "(root_used/path normalization only)")
    finally:
        shutil.rmtree(td, ignore_errors=True)


DELIVERED_AT = "2026-11-26T15:18:49Z"  # analyst-delivered report created_at (B9 analysis session)
REG_NOTE = ("session_id/artifact_ids/registered evidence ids 由主会话在 P06-B9 登记阶段回填"
            "（本批仅产出报告文件，不改 tracking CSV）")


def _pristine_report(rel, blob):
    """Drill input reconstruction: reverse the mechanical backfill on a live
    metadata.json/evidence.json to the analyst-delivered bytes. Round-trip
    verified — re-applying the backfill at the live anchor must reproduce the
    live bytes exactly, else the drill hard-fails (executed-vs-registered input
    identity, R16 lineage)."""
    d = json.loads(blob.decode("utf-8"))
    rev = {}
    for k, v in d.items():
        if k == "session_id":
            rev[k] = None
            if rel.endswith("metadata.json"):
                rev["registration_note"] = REG_NOTE
        elif k == "artifact_ids":
            rev[k] = {}
        elif k == "registered_evidence_ids":
            rev[k] = []
        else:
            rev[k] = v
    rev["created_at"] = DELIVERED_AT
    fwd = json.loads(json.dumps(rev))
    fwd["session_id"] = SESSION
    fwd["artifact_ids"] = d["artifact_ids"]
    if rel.endswith("metadata.json"):
        fwd.pop("registration_note", None)
    else:
        fwd["registered_evidence_ids"] = d["registered_evidence_ids"]
    fwd["created_at"] = d["created_at"]
    if (json.dumps(fwd, ensure_ascii=False, indent=2) + "\n").encode("utf-8") != blob:
        sys.exit(f"DRILL FAIL: pristine reconstruction round-trip mismatch: {rel}")
    return (json.dumps(rev, ensure_ascii=False, indent=2) + "\n").encode("utf-8")


def _overlay_test_tree(td):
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
    dst = os.path.join(td, SCRIPT_REL)
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    blob = open(os.path.abspath(__file__), "rb").read()
    row = live[art_id(len(FUNCS), 0)]
    if hashlib.sha256(blob).hexdigest() != row[9] or str(len(blob)) != row[8]:
        sys.exit(f"ROLLBACK-TEST FAIL: script overlay does not match its registry row "
                 f"{art_id(len(FUNCS), 0)} (sha256/size) — the executed bytes and the "
                 f"registered bytes must be identical (R16)")
    open(dst, "wb").write(blob)
    for fid, *_rest in FUNCS:
        for n in ("analysis.md", "disassembly.asm", "pseudocode_ghidra.c",
                  "metadata.json", "evidence.json"):
            rel = f"analysis/function_reports/{fid}/{n}"
            dst = os.path.join(td, rel)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            blob = open(os.path.join(ROOT, rel), "rb").read()
            if n in ("metadata.json", "evidence.json"):
                blob = _pristine_report(rel, blob)  # delivered (pre-backfill) bytes
            open(dst, "wb").write(blob)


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
        sys.exit("usage: p06_b9_register.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert iso_ok(T), T
    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    if "--test-rollback" in args:
        run_test_rollback(T)
        return
    inject_gate = "--inject-final-gate" in args

    # ---- ONE-SHOT pre-flight: FOUR record classes, BEFORE any write ----
    _hits = []
    _bt0 = read_csv(f"{ROOT}/tracking/csv/batch_tasks.csv")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        _hits.append(f"batch_tasks: {BATCH}")
    _ar0 = read_csv(f"{ROOT}/{REG}")
    if any(r and r[0] == art_id(len(FUNCS), 0) for r in _ar0[1:]):
        _hits.append(f"artifact_registry: {art_id(len(FUNCS), 0)}")
    _pt0 = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    if any(r and r[0] == TASK for r in _pt0[1:]):
        _hits.append(f"project_tasks: {TASK}")
    _sh0 = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        _hits.append(f"session_history: {SESSION}")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")
    # ---- pre-write refusal (B9 shape: backfill targets must be pristine) ----
    _backfilled = [p for p in BACKFILLED
                   if json.load(open(f"{ROOT}/{p}", encoding="utf-8")).get("session_id") is not None]
    if _backfilled:
        sys.exit("PRE-WRITE REFUSAL: backfill target(s) already registered (session_id "
                 "non-null — fully or partially executed run): " + "; ".join(_backfilled))
    _missing = [p for p in REPORT_FILES if not os.path.exists(f"{ROOT}/{p}")]
    if _missing:
        sys.exit("PRE-WRITE REFUSAL: expected delivered report file(s) missing: "
                 + "; ".join(_missing))

    # ================= Phase 1: read-only build =================
    _v2 = {FUNCS[i][0] for i in range(len(FUNCS)) if FUNCS[i][6]}
    for fi, (fid, name, entry, end, ninstr, src, v2) in enumerate(FUNCS):
        md = json.load(open(f"{ROOT}/analysis/function_reports/{fid}/metadata.json", encoding="utf-8"))
        assert md["entry_va"] == entry and md["end_va_exclusive"] == end \
            and md["instruction_count"] == ninstr and md["dwarf_source"] == src, fid
        c = extract_claim(fid)
        if v2:
            assert c["call"][0] == "0xe58580", (fid, c["call"])
        elif ninstr == 384:
            assert c["call"][0] == "0xe49ac0", (fid, c["call"])
        if ninstr == 384:
            assert c["mov"] and c["lea"], (fid, "stack-local coords")
            assert re.match(r"^Images\w+$", c["ptype"]) and c["nfields"] >= 7, (fid, c["ptype"])

    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry")
    _ar_ids = {r[0] for r in ar[1:]}
    _want = {art_id(fi, i) for fi in range(len(FUNCS) + 1) for i in range(5) if not (fi == len(FUNCS) and i > 0)}
    _clash = sorted(_want & _ar_ids)
    assert not _clash, f"ART id clash: {_clash[:5]}"
    final_rows = len(ar) - 1 + 91  # 90 report artifacts + script row

    it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    assert_cols(it, 17, "issue_tracker(pre)")  # zero new issues this batch

    ev = read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv")
    assert_cols(ev, 13, "evidence_registry(pre)")
    _ev_ids = {r[0] for r in ev[1:]}
    _ev_clash = sorted({ev_id(i) for i in range(len(FUNCS))} & _ev_ids)
    assert not _ev_clash, f"EV id clash: {_ev_clash}"
    new_ev = [row[:] for row in ev]

    fp = read_csv(f"{ROOT}/tracking/csv/function_progress.csv")
    assert_cols(fp, 15, "function_progress(pre)")
    new_fp = [row[:] for row in fp]

    mt = read_csv(f"{ROOT}/tracking/csv/module_tasks.csv")
    assert_cols(mt, 14, "module_tasks(pre)")
    new_mt = [row[:] for row in mt]

    bt = read_csv(f"{ROOT}/tracking/csv/batch_tasks.csv")
    assert_cols(bt, 16, "batch_tasks(pre)")
    new_bt = [row[:] for row in bt]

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
    assert c.get("pending_task_ids") == ["P05-005"], c.get("pending_task_ids")
    new_c = json.loads(json.dumps(c))
    new_m = json.loads(json.dumps(json.load(open(f"{ROOT}/config/project_manifest.json"))))

    # ---- mechanical extraction over the batch (stratification guard) ----
    EX = {f[0]: extract_claim(f[0]) for f in FUNCS}
    _v2_extracted = {fid for fid, cc in EX.items() if cc["call"] and cc["call"][0] == "0xe58580"}
    assert _v2_extracted == _v2, (_v2_extracted, _v2)
    _func1 = [f[0] for f in FUNCS if f[4] == 384]
    assert len(_func1) == 9 and sum(1 for f in FUNCS if f[6]) == 2
    _pair_names = ["ExtractImageFeature", "SamClickMatting", "SamAutoMask", "ChangeBg",
                   "Color", "Ocr", "AutoRmWatermark", "OcrTable", "SimpleDraw"]
    _field_summary = "；".join(f"{EX[fid]['ptype']} {EX[fid]['nfields']} 字段" for fid in _func1)
    _v2_detail = "；".join(
        f"{_pair_names[i]}（FUNC-{fid}）调用点 {EX[fid]['call'][1]} 传 R8=&1 *int 栈局部"
        f"（@{EX[fid]['mov']} MOV 1→@{EX[fid]['lea']} LEA R8）"
        for i, fid in enumerate(_func1) if fid in _v2)

    # ---- report backfill blobs (built read-only; writes in Phase 2) ----
    blobs = {}
    for fi, (fid, *_rest) in enumerate(FUNCS):
        d = f"analysis/function_reports/{fid}"
        art_ids = {n: art_id(fi, i) for i, n in
                   enumerate(("disassembly.asm", "pseudocode_ghidra.c",
                              "analysis.md", "metadata.json", "evidence.json"))}
        refs = [ev_id(fi), "EV-P06-016", "EV-P06-009"] + ([V2_REFS_EV] if FUNCS[fi][6] else [])
        blobs[f"{d}/metadata.json"] = build_metadata(fid, T, art_ids)
        blobs[f"{d}/evidence.json"] = build_evidence(fid, T, art_ids, refs)

    # ---- evidence registry rows (this batch; zero-padded) ----
    for fi, (fid, name, entry, end, ninstr, src, v2) in enumerate(FUNCS):
        cc = EX[fid]
        is_wrapper = ninstr == 26
        typ = "CALL_GRAPH" if is_wrapper else "DATA_FLOW"
        claim = cc["claim"]
        if v2:
            claim += (f"；V2 调用侧补证（E3/A）：CALL 0xe58580 @{cc['call'][1]} 传 R8=&1 *int 栈局部"
                      f"（@{cc['mov']} MOV 1→@{cc['lea']} LEA R8）——B5 FUNC-0xe58580（{V2_REFS_EV}）"
                      "第三参 *T 未决项的调用侧证据")
        if is_wrapper:
            note = "B9 图片闭包族收尾九对之一（wrapper 与 B6/B8 同构）；核心契约沿 B5/B8 落档；EV 编号沿用零填充惯例"
        elif v2:
            note = ("核心契约调用侧落地（checkApikeyLimitForImagesV2=FUNC-0xe58580，" + V2_REFS_EV +
                    "）——9/9 恒 &1 双重验证之 V2（调用侧补证）；EV 编号沿用零填充惯例")
        else:
            note = ("B5/B8 核心契约沿用（checkApikeyLimitForImages (m,c,Model,&samples)）——9/9 恒 &1 "
                    "双重验证之 V1（函数内 asm）；EV 编号沿用零填充惯例")
        new_ev.append([ev_id(fi), fid, MODULE, typ, "E5", "original/app",
                       f"analysis/function_reports/{fid}/ (asm 逐坐标+analysis.md)",
                       ";".join(art_id(fi, i) for i in range(5)),
                       claim, "A", "VERIFIED", T, note])
    assert_cols(new_ev, 13, "evidence_registry(new)")

    # ---- function_progress rows ----
    fpid = {r[0]: i for i, r in enumerate(new_fp)}
    for fi, (fid, name, entry, end, ninstr, src, v2) in enumerate(FUNCS):
        i = fpid[fid]
        r = new_fp[i]
        assert r[1] == "F01_DISCOVERED" and r[2] == "R00_NOT_STARTED", (fid, r[1], r[2])
        r[1] = "F06_SEMANTIC_ANALYZED"
        r[2] = "R01_SOURCE_IDENTIFIED"
        r[9] = "ANALYSIS_VERIFIED"
        r[10] = SESSION
        r[11] = T
        r[13] = ";".join(art_id(fi, k) for k in range(5))
        cc = EX[fid]
        if ninstr == 26:
            r[14] = ("P06-B9：asm+伪代码（18/18 反编译成功）+ELF 解码一致（E5）；图片闭包族收尾 wrapper"
                     "（func1 装配 rel32 自证）；R02+ 留 P07")
        else:
            core = "V2 唯二之一" if v2 else "V1"
            r[14] = (f"P06-B9：asm+伪代码（18/18 反编译成功）+ELF 解码一致（E5）；{cc['ptype']} "
                     f"{cc['nfields']} 字段全解码；核心 CALL {cc['call'][0]}（{core}）——计数恒栈局部 &1"
                     "（7×V1+2×V2 双重验证）；R02+ 留 P07")
    assert_cols(new_fp, 15, "function_progress(new)")

    # ---- module_tasks MOD-011 ----
    mti = [i for i, r in enumerate(new_mt) if r and r[0] == MODULE]
    assert len(mti) == 1
    i = mti[0]
    assert new_mt[i][5] == "58", new_mt[i][5]
    new_mt[i][5] = "76"
    new_mt[i][13] = ("P06-B9/S-20261126-041：76/269 函数 F06_SEMANTIC_ANALYZED（B2 前缀族 8+五复杂核心 5+"
                     "已识别依赖 5+依赖闭合与限流核心 5+图片闭包族首批 10+语音/审核链 7+图片闭包族第二批 18+"
                     "图片闭包族收尾 18：ExtractImageFeature/SamClickMatting/SamAutoMask/ChangeBg/Color/Ocr/"
                     "AutoRmWatermark/OcrTable/SimpleDraw 九对）；middle_freq_limit.go 64/64 全族闭环；"
                     "ParamValidate 前缀族为 MOD-011 余量；P07 重建未开始故 IN_PROGRESS")
    assert_cols(new_mt, 14, "module_tasks(new)")

    # ---- batch_tasks P06-B9 ----
    new_bt.append([BATCH, MODULE, "MOD-011 图片闭包族收尾（9 对 wrapper/func1）",
                   "adaptive_mini_batch_image_closure_family_rest",
                   ";".join(f[0] for f in FUNCS), 18, "SMALL(26-384 指令；18/18 反编译成功)",
                   "P06-B8", "1", "1", "COMPLETED", SESSION,
                   "analysis/disassembly/db v1.2(ART-P04-007..017);analysis/metadata/gin_core_interface_methods.json(ART-P06-094);tracking/csv/function_master.csv(ART-P02-001);ghidra_proj/tpg_app.gpr",
                   f"analysis/function_reports/FUNC-0xe51420..FUNC-0xe571c0(ART-P06-{ART_BASE}..ART-P06-{ART_BASE + 89});tracking/csv/function_progress.csv",
                   "18/18 asm+反编译三方一致；9 参数类型全字段解码（7-17 字段，全部无 Samples 字段）；9/9 恒 &1 "
                   "双重验证（7×V1+2×V2——唯二 V2 核心调用侧补证 B5 第三参 *T）；rel32 整改 4 函数；双轨状态 "
                   "F06+R01 落表",
                   "checkpoint 计划『P06-B8+』（B8-R2 复审通过后启动）；ParamValidate 前缀族留 B10；P3 口径注记见 "
                   "project_tasks P06-B9 行"])
    assert_cols(new_bt, 16, "batch_tasks(new)")

    # ---- project_tasks P06-B9 ----
    new_pt.append([TASK, "P06", "P06-B9 MOD-011 图片闭包族收尾语义分析（9 对 18 函数）",
                   "P06-B8-R2 复审通过后按 checkpoint 计划启动：ExtractImageFeature/SamClickMatting/SamAutoMask/"
                   "ChangeBg/Color/Ocr/AutoRmWatermark/OcrTable/SimpleDraw 九对 wrapper/func1；18/18 反编译成功 "
                   "E5（复审 0×P1）；middle_freq_limit.go 64/64 全族闭环",
                   "P06-B8", "", "COMPLETED", "AI", "",
                   "automation/scripts/p06_b9_register.py;ghidra_proj/export_p06_b9.log",
                   "automation/scripts/p06_b9_register.py;automation/validators/p06_registry_validation.json;analysis/function_reports/FUNC-0xe51420..FUNC-0xe571c0;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "18/18 反编译成功；复审 0×P1（rel32 整改 4 函数：e51d80/e55720/e56000/e568e0）；9/9 恒 &1 双重"
                   "验证（7×V1 函数内 asm+2×V2 调用侧）；036 v33 快照与本批提交树同步；记录时间==定点提交时间",
                   T, T,
                   "ART-P06-362..451 新登记；452 登记脚本；EV-P06-067..084（18 函数逐函数一条，登记前空闲号断言）；"
                   "function_progress 18 行 F06+R01；ART-P02-002 v12 重登记；module_tasks 76/269；ISSUE 零新增；"
                   "P3 口径注记：①end_va_exclusive 比末条指令终点少 1B 且『2144B』为槽位尺寸（body 2138B），两口径"
                   "并存沿 B8 管道、报告未注口径；②『归一化 diff=0』仅在全部绝对地址归一时严格成立（严格口径每 func1 "
                   "vs Doodle 差 2 处身份操作数，ChangeBg/SimpleDraw +1 处 CALL 目标）；③『与 AdsPicture 差恰 5 指令』"
                   "系语义口径；④V2 第三参 *T（B9 调用侧）与 B5『第三参=场景串』措辞并存，R8=&1 *int 识别无歧义；"
                   "⑤简报曾把 MOV 默认值坐标称『LEA R8 坐标』（交付文件标注正确）"])
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- session_history S-20261126-041 ----
    new_sh.append([SESSION, "2026-11-26",
                   "P06-B9 图片闭包族收尾语义分析（9 对 18 函数）",
                   "P06", BATCH, ";".join(f[0] for f in FUNCS),
                   "P06-B8-R2 复审通过后按 checkpoint 计划启动：9 对 wrapper/func1（26/384 指令；18/18 反编译成功 "
                   "E5；外部复审 0×P1）。语义结论：wrapper 与 B6/B8 逐字节同构；九个 func1 全部 384 指令型骨架"
                   "（ShouldBindJSON 绑定错误信封+核心调用 (Model,&栈局部 1)+200 放行/超限信封；全部参数型无 "
                   "Samples 字段、无条件覆盖块）；9 参数类型全字段解码：" + _field_summary + "；9/9 恒 &1 双重验证——"
                   "7×V1（函数内 asm：MOV 1→LEA R8→CALL 0xe49ac0）+2×V2（ChangeBg/SimpleDraw 调用 "
                   "checkApikeyLimitForImagesV2 本批唯二：" + _v2_detail + "，为 B5 FUNC-0xe58580 第三参 *T 未决项"
                   "调用侧补证）；rel32 常数整改 4 函数（e51d80/e55720/e56000/e568e0）经复审闭环；middle_freq_limit.go "
                   "64/64 全族闭环；P3 口径注记落 project_tasks P06-B9 行。036 v33 快照在本批最终文件集重生成",
                   "automation/scripts/p06_b9_register.py;ghidra_proj/export_p06_b9.log;analysis/function_reports/FUNC-0xe51420..FUNC-0xe571c0;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "0", "0", "ISSUE-P02-001(OPEN);ISSUE-P06-001..046(CLOSED)",
                   f"{ROOT}/tracking/session/session_checkpoint.json",
                   "P06-B10：MOD-011 ParamValidate 前缀族（~75 函数按前缀分子批）；P06-B9 待外部复审；"
                   "P05-005 登记随后本会话完成",
                   "复现命令：python3 automation/scripts/p06_b9_register.py --self-test 与 "
                   "--test-no-post-envelope-exit（应 PASS）；--test-refusal 与 --test-rollback（主检出，依赖 "
                   "git 历史，应 PASS）；git archive HEAD 干净副本运行验证器应 PASS；Ghidra 导出命令与日志见 "
                   "ghidra_proj/export_p06_b9.log；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"])
    assert_cols(new_sh, 14, "session_history(new)")

    # ---- checkpoint / manifest ----
    new_c["status"] = "P06_IN_PROGRESS"
    new_c["current_phase"] = "P06_IN_PROGRESS"
    new_c["last_session_id"] = SESSION
    new_c["last_completed_task_id"] = TASK
    new_c["current_batch_id"] = BATCH
    new_c["current_module_id"] = MODULE
    new_c["pending_task_ids"] = ["P05-005"]
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = ("P06-B10：MOD-011 ParamValidate 前缀族（~75 函数按前缀分子批）；"
                                  "P06-B9 待外部复审；P05-005 登记随后本会话完成")
    new_c["notes"] = (c.get("notes", "") +
     f" P06-B9（{SESSION}，2026-11-26）：图片闭包族收尾 9 对 18 函数完成（18/18 反编译"
     f"成功 E5；复审 0×P1，rel32 整改 4 函数）——middle_freq_limit.go 64/64 全族闭环；9/9 恒 &1 双重验证"
     f"（7×V1+2×V2，唯二 V2 调用侧补证 B5 FUNC-0xe58580 第三参 *T）；P3 口径注记落 project_tasks。036 v33 快照"
     "同步。B9 待外部复审；ParamValidate 前缀族留 B10。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B9 ({SESSION}, 2026-11-26): image-closure family "
     f"remainder — 9 pairs / 18 functions (18/18 decompiled OK, E5; external review passed 0xP1 with rel32 "
     f"constant fixes on 4 functions: e51d80/e55720/e56000/e568e0). middle_freq_limit.go family fully closed "
     f"(64/64). Constant &1 stack-local counting double-verified 9/9 — 7x V1 (in-function asm) + 2x V2 "
     f"(ChangeBg/SimpleDraw call checkApikeyLimitForImagesV2, the only two; call sites 0xe54ba0/0xe57800 pass "
     f"R8=&1 *int, call-side corroboration for the B5 FUNC-0xe58580 third-param *T open item). Nine param "
     f"types decoded in full (7-17 fields; none carries a Samples field). ART-P06-362..451 + script 452; "
     f"EV-P06-067..084; module progress 76/269; ParamValidate prefix family remains for B10. P3 caliber notes "
     f"recorded in the project_tasks row. 036 snapshot v33.")

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    created = []
    try:
        # ---- Phase 2: backfill report files + registry + gate ----
        for rel, blob in blobs.items():
            p = f"{ROOT}/{rel}"
            if not os.path.exists(p):  # defensive: B9 backfills pre-delivered files only
                created.append(p)
            p06_txn.atomic_write(p, blob)
        new_ar = [row[:] for row in ar]
        append_art_rows(new_ar, T)  # sizes/sha computed post-write
        assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: commit remaining tracking files ----
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/evidence_registry.csv", p06_txn.rows_to_bytes(new_ev))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv"), 13, "evidence_registry(final)")
        fp_path = f"{ROOT}/tracking/csv/function_progress.csv"
        p06_txn.atomic_write(fp_path, p06_txn.rows_to_bytes(new_fp))
        assert_cols(read_csv(fp_path), 15, "function_progress(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/module_tasks.csv", p06_txn.rows_to_bytes(new_mt))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/module_tasks.csv"), 14, "module_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/batch_tasks.csv", p06_txn.rows_to_bytes(new_bt))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/batch_tasks.csv"), 16, "batch_tasks(final)")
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
        assert r[10] == "32", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "33"
        r[11] = T
        r[12] = SESSION
        r[13] = ("VAL-P06-002 验证记录（v33：P06-B9 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        fp_row = new_ar[byid2["ART-P02-002"]]
        assert fp_row[10] == "11", fp_row[10]
        fp_row[8] = str(os.path.getsize(fp_path))
        fp_row[9] = sha256(fp_path)
        fp_row[10] = "12"
        fp_row[11] = T
        fp_row[12] = SESSION
        fp_row[13] = ("28214 行 F01_DISCOVERED / R00_NOT_STARTED 起表；v12（P06-B9/S-20261126-041）："
                      "18 行图片闭包族收尾（ExtractImageFeature/SamClickMatting/SamAutoMask/ChangeBg/Color/Ocr/"
                      "AutoRmWatermark/OcrTable/SimpleDraw 九对 wrapper/func1）升至 F06_SEMANTIC_ANALYZED/"
                      "R01_SOURCE_IDENTIFIED（MOD-011 累计 76 行 F06），sha/size 随写入重算")
        fp_row[14] = "VERIFIED"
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
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b9gate-"), "gate.json")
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
        for p in created:  # only files this run created (none in B9; defensive)
            try:
                os.unlink(p)
            except FileNotFoundError:
                pass
            d = os.path.dirname(p)
            if os.path.isdir(d) and not os.listdir(d):
                os.rmdir(d)
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY (no validator invocation allowed
    # here — structurally asserted by --test-no-post-envelope-exit)
    print("OK P06-B9 records written with anchor", T)


if __name__ == "__main__":
    main()
