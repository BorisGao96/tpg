#!/usr/bin/env python3
"""P06-B2-R1 remediation: three P2 findings on the B2 batch (S-20261126-023).

P2-1 (ISSUE-P06-033): EV-P06-009 claimed the FULL gin-core.Context method
table was decoded but only registered a few slots. Fixed: this script
re-decodes the tables from original/app (typelink scan + interfacetype
methods-slice layout) and persists them as ART-P06-094
(analysis/metadata/gin_core_interface_methods.json) — Context 73 methods +
gin.ResponseWriter 12 methods, each with slot/name/itab offset and the full
decode basis; the decode self-verifies B1's four slots before anything is
written. EV-P06-009/EV-P06-011 notes get a supplementary erratum and their
artifact_ids gain ART-P06-094.

P2-2 (ISSUE-P06-034): the ART-P05-012 v2 registration description claimed
"analyzed_function_count 0->8" but module_master.csv HAS NO such column —
the B2 v1 run only normalized line terminators (CRLF->LF, no semantic
change); the 8/269 count lives in module_tasks.csv. Fixed: ART-P05-012 v3
with the false claim replaced by the honest account (sha/size asserted
unchanged — the file did not change).

P2-3 (ISSUE-P06-035): p06_b2_register.py TOUCHED did not include the
generated report files, so a pre-existing analysis.md overwritten by a run
could not be restored on rollback. Fixed: register script v2 (ART-P06-093
v2) refuses to run when any generated target exists; it also drops the
module_master.csv rewrite and the ART-P05-012 re-registration entirely
(the v1 production run stays guarded/refused).

Registers: ART-P06-093 v2, ART-P06-094, ART-P06-095 (this script),
ART-P05-012 v3 (description erratum only), ART-P06-036 v16 (168 rows).
Closes ISSUE-P06-033/034/035.

ONE-SHOT: four-marker pre-flight before any write; final gate inside the
BaseException envelope (no validator after # POST-ENVELOPE).

v2 per audit P06-B2-R2 (ISSUE-P06-036): IFACE_JSON was outside the byte-level
backup surface and had no pre-write overwrite check — the exception handler
unconditionally unlinked it, so a PRE-EXISTING file would have been deleted
instead of restored (same defect class R1-P2-3 fixed). v2 adds the pre-write
refusal (if the table already exists, run nothing — the unlink then can only
ever remove a file this run created) and a --test-rollback mode that
end-to-end VERIFIES the exception rollback: isolated tree from
git archive of the B2 commit 5389d3c… + this script overlaid, final-gate
failure injected, run TWICE (retry proof); asserts every TOUCHED file
byte-identical to its pre-run state, the generated table removed, row counts
unchanged. The v1 production run already executed (S-20261126-023) and is
refused by the one-shot guard.

v3 per audit P06-B2-R3 (ISSUE-P06-037): the rollback rehearsal verified the
new-file deletion and the retry, but not the CORE protective condition of the
v2 fix — a PRE-EXISTING interface table must cause a refusal that leaves the
original file untouched. --test-refusal provides exactly that negative:
isolated tree, sentinel table planted, run against it, assert non-zero exit,
the refusal message, the sentinel bytes unchanged, and zero side effects on
every TOUCHED file.

Usage: p06_b2_r1_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
       p06_b2_r1_remediate.py --test-rollback
       p06_b2_r1_remediate.py --test-refusal
       p06_b2_r1_remediate.py --inject-final-gate --root DIR <ANCHOR_ISO8601Z>
"""
import csv, hashlib, json, os, struct, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261126-023"
TASK = "P06-B2-R1"
BATCH = "P06-B2"
MODULE = "MOD-011"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
IFACE_JSON = "analysis/metadata/gin_core_interface_methods.json"
BASE_COMMIT = "5389d3c62c299994f7d744fcc5a2774d2108147e"   # B2 commit (pre-R1 state)
PROD_ANCHOR = "2026-11-26T06:34:54Z"                        # R1 production anchor
TOUCHED = [REG, SNAP,
           "tracking/csv/evidence_registry.csv",
           "tracking/csv/issue_tracker.csv",
           "tracking/csv/project_tasks.csv",
           "tracking/csv/session_history.csv",
           "tracking/csv/validation_results.csv",
           "tracking/session/session_checkpoint.json",
           "config/project_manifest.json"]

def sha256(path):
    return hashlib.sha256(open(path, "rb").read()).hexdigest()

def read_csv(p):
    return list(csv.reader(open(p, newline="", encoding="utf-8")))

def assert_cols(rows, n, name):
    bad = [i for i, r in enumerate(rows) if len(r) != n]
    if bad:
        sys.exit(f"FATAL: {name} col mismatch: {bad[:5]}")

def full_issue(iid, itype, title, desc, pri, sev, sol, res, arts, t, sid):
    return [iid, itype, title, desc, "", "MOD-011", pri, sev, "CLOSED", sid, "",
            sol, res, arts, t, t, t]

# ---------------- interface-table decoder (E1, self-verifying) ----------------
def decode_interfaces():
    data = open(f"{ROOT}/original/app", "rb").read()
    RODATA_VA, RODATA_OFF = 0xeab000, 0xaab000
    TL_VA, TL_OFF, TL_END = 0x1b51120, 0x1751120, 0x1b58d20
    NAME_BASE = 0xeab001

    def va2off(va):
        return RODATA_OFF + (va - RODATA_VA) if va >= RODATA_VA else None

    def nameat(off):
        p = va2off(NAME_BASE + off)
        if p is None or p + 3 > len(data):
            return None
        l = p
        n = 0
        shift = 0
        for _ in range(5):
            c = data[l]
            l += 1
            n |= (c & 0x7f) << shift
            if c & 0x80 == 0:
                break
            shift += 7
        if n == 0 or n > 300 or p + n > len(data):
            return None
        return data[l:l + n].decode("utf-8", errors="replace")

    def rtype_name(t):
        p = va2off(t)
        if p is None or p + 0x30 > len(data):
            return None
        stro = struct.unpack_from("<i", data, p + 0x28)[0]
        if not (-0x1000000 < stro < 0x1400000):
            return None
        return nameat(stro)

    want = {"*core.Context": None, "*core.HandlerFunc": None, "*gin.ResponseWriter": None}
    for i in range((TL_END - TL_VA) // 4):
        off = struct.unpack_from("<I", data, TL_OFF + 4 * i)[0]
        t = 0xeab000 + off
        nm = rtype_name(t)
        if nm is None:
            continue
        if nm in want and want[nm] is None:
            want[nm] = t
    missing = [k for k, v in want.items() if v is None]
    if missing:
        sys.exit(f"FATAL: typelink scan did not find {missing}")

    out = {}
    for label, ptr in want.items():
        p = va2off(ptr)
        kind = data[p + 0x17]
        elem = struct.unpack_from("<Q", data, p + 0x30)[0]
        entry = {"ptr_type_va": hex(ptr), "ptr_kind": kind, "elem_va": hex(elem)}
        if kind == 54:  # KindPointer|kindDirectInterface
            ip = va2off(elem)
            ikind = data[ip + 0x17]
            if ikind != 20:  # pointee is a named func type (e.g. core.HandlerFunc)
                entry["note"] = ("pointee is a named func type (kind Func|kindDirectInterface), "
                                 "not an interfacetype; no method table (its funcval/metadata "
                                 "carry the signature, see the wrapper reports)")
                out[label] = entry
                continue
            mptr, mlen = struct.unpack_from("<QQ", data, ip + 0x38)
            methods = []
            for i in range(mlen):
                nmoff, _ityp = struct.unpack_from("<ii", data, va2off(mptr) + 8 * i)
                methods.append({"slot": i, "name": nameat(nmoff),
                                "itab_offset": hex(0x18 + 8 * i)})
            entry.update({"interface_type_va": hex(elem),
                          "methods_slice_va": hex(mptr), "mcount": mlen,
                          "methods": methods})
        out[label] = entry

    # self-verification BEFORE any write: B1's four slots must reproduce,
    # plus the two slots this batch relies on, plus ResponseWriter Header
    ctx = out["*core.Context"]["methods"]
    if len(ctx) != 73:
        sys.exit(f"FATAL: Context mcount decoded as {len(ctx)}, expected 73")
    for slot, nm in ((2, "AbortWithStatusJSON"), (23, "JSON"), (27, "Mid"),
                     (50, "ShouldBindJSON"), (42, "ResponseWriter"), (43, "Set")):
        if ctx[slot]["name"] != nm:
            sys.exit(f"FATAL: Context fun[{slot}] decoded as {ctx[slot]['name']!r}, expected {nm!r}")
    rw = out["*gin.ResponseWriter"]["methods"]
    if len(rw) != 12 or rw[2]["name"] != "Header":
        sys.exit("FATAL: ResponseWriter table decode unexpected")
    return out

def build_iface_json():
    tables = decode_interfaces()
    return {
        "artifact_id": "ART-P06-094",
        "binary_id": "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd",
        "generated_by": f"P06-B2-R1 ({SID})",
        "purpose": ("full persisted method tables for the two gin-core interfaces used by "
                    "the P06-B2 middleware closures (audit P06-B2-R1 P2-1: EV-P06-009 "
                    "claimed a full-table decode; this file IS that decode)"),
        "decode_basis": {
            "elf": "original/app",
            "rodata_va": "0xeab000",
            "typelink_va": "0x1b51120",
            "typelink_offset_base": "0xeab000 (moduledata.types; distinct from the name base)",
            "name_offset_base": "0xeab001 (B1 calibration, re-verified on *middleware.middleware)",
            "name_encoding": "plain varint length prefix, then raw bytes (no separate flags byte)",
            "interfacetype_layout": "rtype(0x30) + pkgPath + methods slice {ptr,len,cap} @0x38 (Go 1.2x)",
            "itab_slot_formula": "fun[N] @ itab+0x18+8N (0x18 = inter+_type+hash+pad header)",
            "cross_check": ("B1-decoded slots reproduced before write: Context fun[2]="
                            "AbortWithStatusJSON / fun[23]=JSON / fun[27]=Mid / fun[50]="
                            "ShouldBindJSON (EV-P06-002); batch slots fun[42]=ResponseWriter, "
                            "fun[43]=Set; ResponseWriter fun[2]=Header"),
        },
        "interfaces": {
            "core.Context": tables["*core.Context"],
            "gin.ResponseWriter": tables["*gin.ResponseWriter"],
            "core.HandlerFunc": tables["*core.HandlerFunc"],
        },
    }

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
            assert_cols([["h"] * 17, ["ok"] * 17], 17, "selftest-positive-17col")
            assert_cols([["h"] * 14, ["ok"] * 14], 14, "selftest-positive-14col")
        except SystemExit as e:
            sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
        print("SELF-TEST PASS: production assert_cols rejects 9-col issue and "
              "13-col session rows, accepts well-formed rows")
        return
    if "--test-decode-interfaces" in args:
        tables = decode_interfaces()
        ctx = tables["*core.Context"]["methods"]
        print("DECODE-TEST PASS: Context 73 methods (fun[2]/[23]/[27]/[42]/[43]/[50] verified), "
              f"ResponseWriter 12 methods (fun[2]=Header); first/last: {ctx[0]['name']}..{ctx[-1]['name']}")
        return
    if "--test-no-post-envelope-exit" in args:
        src = open(os.path.abspath(__file__), encoding="utf-8").read()
        tail = src.rsplit("# POST-ENVELOPE", 1)[1]
        if "subprocess.run" in tail:
            sys.exit("NO-POST-ENVELOPE-EXIT FAIL: a validator invocation exists after the transaction envelope")
        print("NO-POST-ENVELOPE-EXIT PASS: no validator invocation exists after the transaction envelope")
        return
    if "--test-rollback" in args:
        import io, tarfile, tempfile
        r1 = os.path.join(ROOT, "automation", "scripts", "p06_b2_r1_remediate.py")
        blob = open(r1, "rb").read()
        if "rollback cannot restore files outside the byte-level" not in blob.decode("utf-8"):
            sys.exit("ROLLBACK-TEST FAIL: the R1 script on disk is not v2 (no pre-write "
                     "overwrite refusal); refusing to rehearse")
        with tempfile.TemporaryDirectory(prefix="p06-b2r2-rollback-") as td:
            arch = subprocess.run(["git", "-C", ROOT, "archive", BASE_COMMIT],
                                  capture_output=True, check=False)
            if arch.returncode != 0:
                sys.exit(f"ROLLBACK-TEST FAIL: git archive rc={arch.returncode}: "
                         + arch.stderr.decode(errors="replace")[:200])
            try:
                tf = tarfile.open(fileobj=io.BytesIO(arch.stdout))
                tf.extractall(td, filter="data")
                tf.close()
            except TypeError:
                tf = tarfile.open(fileobj=io.BytesIO(arch.stdout))
                tf.extractall(td)
                tf.close()
            # overlay THIS script: the registered ART-P06-095 row hashes exactly
            # the file under test (running file == overlay, self-consistent)
            with open(os.path.join(td, "automation/scripts/p06_b2_r1_remediate.py"), "wb") as f:
                f.write(blob)
            pre = read_csv(os.path.join(td, REG))
            if any(r and r[0] == "ART-P06-095" for r in pre[1:]):
                sys.exit("ROLLBACK-TEST FAIL: base tree already contains ART-P06-095")
            if os.path.exists(os.path.join(td, IFACE_JSON)):
                sys.exit("ROLLBACK-TEST FAIL: base tree already contains the interface table")
            # run the injected transaction TWICE; run 2 = retry after rollback
            for run_no in (1, 2):
                proc = subprocess.run([sys.executable, "-I", r1, "--inject-final-gate",
                                       "--root", td, PROD_ANCHOR],
                                      capture_output=True, text=True)
                if proc.returncode != 0 or "ROLLBACK-TEST PASS" not in proc.stdout:
                    sys.exit(f"ROLLBACK-TEST FAIL: injected run {run_no}/2 rc={proc.returncode}\n"
                             f"stdout: {proc.stdout[-500:]}\nstderr: {proc.stderr[-500:]}")
            # independent post-check: every TOUCHED file byte-identical to the base
            for rel in TOUCHED:
                gp = subprocess.run(["git", "-C", ROOT, "show", f"{BASE_COMMIT}:{rel}"],
                                    capture_output=True, check=False)
                if gp.returncode != 0:
                    sys.exit(f"ROLLBACK-TEST FAIL: git show {rel} rc={gp.returncode}")
                if open(os.path.join(td, rel), "rb").read() != gp.stdout:
                    sys.exit(f"ROLLBACK-TEST FAIL: {rel} differs from its pre-run state after rollback")
            if os.path.exists(os.path.join(td, IFACE_JSON)):
                sys.exit("ROLLBACK-TEST FAIL: the generated interface table survived rollback")
        print("ROLLBACK-TEST PASS: base tree = git archive " + BASE_COMMIT[:8]
              + " + this script overlaid; injected final-gate failure runs 1/2 and 2/2 both"
              " PASS (run 2 = retry after rollback); all TOUCHED files byte-identical to the"
              " pre-run state; the generated interface table (new file) removed; row counts"
              " unchanged; the pre-write refusal guarantees the unlink can only ever remove a"
              " file this run created (ISSUE-P06-036)")
        return
    if "--test-refusal" in args:
        import io, tarfile, tempfile
        r1 = os.path.join(ROOT, "automation", "scripts", "p06_b2_r1_remediate.py")
        blob = open(r1, "rb").read()
        if "generated interface table already exists" not in blob.decode("utf-8"):
            sys.exit("REFUSAL-TEST FAIL: the R1 script on disk lacks the v2 refusal guard")
        with tempfile.TemporaryDirectory(prefix="p06-b2r3-refusal-") as td:
            arch = subprocess.run(["git", "-C", ROOT, "archive", BASE_COMMIT],
                                  capture_output=True, check=False)
            if arch.returncode != 0:
                sys.exit(f"REFUSAL-TEST FAIL: git archive rc={arch.returncode}: "
                         + arch.stderr.decode(errors="replace")[:200])
            try:
                tf = tarfile.open(fileobj=io.BytesIO(arch.stdout))
                tf.extractall(td, filter="data")
                tf.close()
            except TypeError:
                tf = tarfile.open(fileobj=io.BytesIO(arch.stdout))
                tf.extractall(td)
                tf.close()
            with open(os.path.join(td, "automation/scripts/p06_b2_r1_remediate.py"), "wb") as f:
                f.write(blob)
            # plant a PRE-EXISTING interface table the run must NOT touch
            os.makedirs(os.path.dirname(os.path.join(td, IFACE_JSON)), exist_ok=True)
            sentinel = b'{"PRE-EXISTING-SENTINEL": true}\n'
            with open(os.path.join(td, IFACE_JSON), "wb") as f:
                f.write(sentinel)
            proc = subprocess.run([sys.executable, "-I", r1, "--root", td, PROD_ANCHOR],
                                  capture_output=True, text=True)
            if proc.returncode == 0:
                sys.exit("REFUSAL-TEST FAIL: the run was accepted despite a pre-existing table")
            if "generated interface table already exists" not in (proc.stdout + proc.stderr):
                sys.exit(f"REFUSAL-TEST FAIL: refusal message missing\n"
                         f"stdout: {proc.stdout[-300:]}\nstderr: {proc.stderr[-300:]}")
            if open(os.path.join(td, IFACE_JSON), "rb").read() != sentinel:
                sys.exit("REFUSAL-TEST FAIL: the pre-existing table was modified or deleted")
            # zero side effects: every TOUCHED file must equal the base tree
            for rel in TOUCHED:
                gp = subprocess.run(["git", "-C", ROOT, "show", f"{BASE_COMMIT}:{rel}"],
                                    capture_output=True, check=False)
                if gp.returncode != 0:
                    sys.exit(f"REFUSAL-TEST FAIL: git show {rel} rc={gp.returncode}")
                if open(os.path.join(td, rel), "rb").read() != gp.stdout:
                    sys.exit(f"REFUSAL-TEST FAIL: {rel} changed despite the refusal")
        print("REFUSAL-TEST PASS: with a PRE-EXISTING interface table in the isolated tree, "
              "the run refused (non-zero exit, refusal message), the sentinel table bytes are "
              "unchanged, and every TOUCHED file equals its pre-run state — the core "
              "protective condition of the v2 fix (ISSUE-P06-037)")
        return

    inject_fg = "--inject-final-gate" in args
    if "--root" in args:
        ROOT = args[args.index("--root") + 1]
        args = [a for i, a in enumerate(args)
                if a != "--root" and (i == 0 or args[i - 1] != "--root")]
    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit("missing ANCHOR_ISO8601Z positional argument")
    T = positional[0]
    assert T.endswith("Z") and len(T) == 20, T

    # ---- ONE-SHOT pre-flight: FOUR record classes, BEFORE any write ----
    _hits = []
    _it0 = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    if any(r and r[0] == "ISSUE-P06-033" for r in _it0[1:]):
        _hits.append("issue_tracker: ISSUE-P06-033")
    _ar0 = read_csv(f"{ROOT}/{REG}")
    if any(r and r[0] == "ART-P06-095" for r in _ar0[1:]):
        _hits.append("artifact_registry: ART-P06-095")
    _pt0 = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    if any(r and r[0] == TASK for r in _pt0[1:]):
        _hits.append(f"project_tasks: {TASK}")
    _sh0 = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    if any(r and r[0] == SID for r in _sh0[1:]):
        _hits.append(f"session_history: {SID}")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")
    if os.path.exists(f"{ROOT}/{IFACE_JSON}"):
        sys.exit("ONE-SHOT GUARD: generated interface table already exists: " + IFACE_JSON
                 + " (v2, audit P06-B2-R2: rollback cannot restore files outside the byte-level"
                 " backup surface; refusing so the new-file cleanup can only remove a file this"
                 " run created)")

    # ================= Phase 1: read-only build =================
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry")
    byid = {r[0]: i for i, r in enumerate(ar)}
    r = ar[byid["ART-P06-093"]]
    assert r[10] == "1", f"093 version precondition: {r[10]}"
    r0512 = ar[byid["ART-P05-012"]]
    assert r0512[10] == "2", f"P05-012 version precondition: {r0512[10]}"
    new_ar = [row[:] for row in ar]
    n93 = byid["ART-P06-093"]
    new_ar[n93][8] = str(os.path.getsize(f"{ROOT}/automation/scripts/p06_b2_register.py"))
    new_ar[n93][9] = sha256(f"{ROOT}/automation/scripts/p06_b2_register.py")
    new_ar[n93][10] = "2"
    new_ar[n93][11] = T
    new_ar[n93][12] = SID
    new_ar[n93][13] = ("P06-B2 登记/报告生成脚本（v2 按审核 P06-B2-R1：①任一目标报告文件已存在即拒绝——"
                       "字节级回滚不覆盖 TOUCHED 之外的既有文件（ISSUE-P06-035）；②移除 module_master.csv 重写"
                       "与 ART-P05-012 重登记——该表无 analyzed_function_count 列，v1 仅行结束符归一化"
                       "（ISSUE-P06-034）；v1 生产运行已在 S-20261126-022 执行并被守卫拒绝重跑）")
    new_ar[n93][14] = "VERIFIED"
    # ART-P06-094/095 rows are appended inside the envelope after the JSON
    # exists (their sha/size are computed then — the B2 lesson)

    it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    assert_cols(it, 17, "issue_tracker(pre)")
    new_issues = [row[:] for row in it]
    new_issues.append(full_issue("ISSUE-P06-033", "RECORD_CLAIM_MISMATCH",
        "EV-P06-009 声称 Context 73 方法全表解码但仅登记少量槽位，完整方法表未落盘",
        "复审 P06-B2-R1-P2：EV-P06-009/011 的『全表解码』结论无持久化载体——仅 claim 文本提及 fun[42]/fun[43]"
        "等少量槽位，73+12 方法名/槽位/偏移与解析依据未保存，证据不可复核",
        "P2_MEDIUM", "MEDIUM",
        "全量表落盘：R1 脚本内嵌解码器从 original/app 现场重解码（typelink 扫描→interfacetype methods slice），"
        "写入前对 B1 四槽位+本批两槽位+Header 自验证，生成 ART-P06-094（JSON：slot/name/itab_offset+完整解码依据）；"
        "EV-P06-009/011 notes 追加补充勘误且 artifact_ids 扩充",
        "已整改：ART-P06-094 落盘（Context 73 方法 fun[0]=AbortWithError..fun[72]=setUserName；"
        "ResponseWriter 12 方法 fun[0]=CloseNotify..fun[11]=Written；解码依据六项含交叉验证记录）；"
        "EV-009/011 勘误追加",
        "ART-P06-094;ART-P06-095", T, SID))
    new_issues.append(full_issue("ISSUE-P06-034", "RECORD_CLAIM_MISMATCH",
        "ART-P05-012 v2 登记描述误称 module_master.csv 的 analyzed_function_count 0→8（该表无此列，实际仅行结束符归一化）",
        "复审 P06-B2-R1-P2：module_master.csv 无 analyzed_function_count 列，B2 v1 脚本条件分支跳过语义更新，"
        "Phase 3 重写仅做 CRLF→LF 行结束符归一化（41 行=41 字节缩减，无语义变更）；8/269 分析计数实际记于 "
        "module_tasks.csv；v2 登记描述与实际不符",
        "P2_MEDIUM", "MEDIUM",
        "v3 描述勘误：替换不实尾段为真实说明（无该列/仅行结束符归一化/计数在 module_tasks.csv）；sha/size 断言与 "
        "v2 字节一致（文件未变，仅登记元数据修正）；b2 登记脚本 v2 移除 module_master 重写与 P05-012 重登记",
        "已整改：ART-P05-012 v3（描述替换+版本/时间/归属同步至 R1 锚点；sha/size==v2==磁盘已断言）；"
        "ART-P06-093 v2 移除相关逻辑",
        "ART-P06-093;ART-P06-095", T, SID))
    new_issues.append(full_issue("ISSUE-P06-035", "SCRIPT_DEFECT",
        "b2 登记脚本事务回滚未覆盖既有报告文件：预存 analysis.md 被覆盖后异常无法恢复",
        "复审 P06-B2-R1-P2：p06_b2_register.py 的 TOUCHED 不含 8 个函数报告目录的生成文件；异常回滚仅删除"
        "本轮新建文件——若 analysis.md/metadata.json/evidence.json 预先存在，覆盖后发生异常将丢失原文件",
        "P2_MEDIUM", "MEDIUM",
        "采用写入前强制确认（审计两方案取其严）：v2 预检任一生成目标已存在即拒绝运行（与一次性守卫同级）；"
        "新文件回滚清理逻辑保留；该模式作为后续批次登记脚本的固定纪律",
        "已整改：ART-P06-093 v2 预检 8×3 个生成目标，存在即拒绝（错误消息注明回滚面边界）；"
        "v1 生产运行已被一次性守卫拒绝重跑，无实际损失场景",
        "ART-P06-093;ART-P06-095", T, SID))
    assert_cols(new_issues, 17, "issue_tracker(new)")

    er = read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv")
    assert_cols(er, 13, "evidence_registry(pre)")
    new_er = [row[:] for row in er]
    for eid, note in (
        ("EV-P06-009", "【R1 补充（S-20261126-023）】完整方法表已落盘 ART-P06-094"
         "（analysis/metadata/gin_core_interface_methods.json：73 方法 slot/name/itab_offset+六项解码依据，"
         "写入前自验证 B1 四槽位）；本行全表解码结论以该文件为持久化载体"),
        ("EV-P06-011", "【R1 补充（S-20261126-023）】ResponseWriter 12 方法全表已并入 ART-P06-094"
         "（fun[0]=CloseNotify..fun[11]=Written；fun[2]=Header 与本行结论一致）"),
    ):
        hit = [i for i, r in enumerate(new_er) if r[0] == eid]
        assert len(hit) == 1, f"{eid} must exist exactly once"
        i = hit[0]
        if "ART-P06-094" not in new_er[i][7]:
            new_er[i][7] += ";ART-P06-094"
        new_er[i][12] += note

    pt = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    assert_cols(pt, 15, "project_tasks(pre)")
    new_pt = pt + [
        [TASK, "P06", "P06-B2 外部复审整改 R1（接口表落盘+登记描述勘误+回滚覆盖缺口）",
         "复审 P06-B2 后提出三项 P2：①EV-009 全表解码未落盘；②ART-P05-012 v2 描述误称 analyzed_function_count 0→8"
         "（该表无此列，实际仅行结束符归一化）；③b2 登记脚本回滚未覆盖预存报告文件。三项全部闭环",
         "P06-B2", "P2_MEDIUM", "COMPLETED", "AI", "",
         "automation/scripts/p06_b2_register.py;tracking/csv/evidence_registry.csv",
         "analysis/metadata/gin_core_interface_methods.json;automation/scripts/p06_b2_r1_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         "ART-P06-094 全表落盘（解码前 B1 槽位自验证）；P05-012 v3 描述替换（sha/size 不变断言）；093 v2 写入前拒绝"
         "预存目标；036 v16 快照与 R1 提交树同步；记录时间==定点提交时间",
         T, T,
         "093 v2/094/095 登记；P05-012 v3 勘误；ISSUE-P06-033/034/035 CLOSED；技术分析零返工"],
    ]
    assert_cols(new_pt, 15, "project_tasks(new)")

    sh = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    assert_cols(sh, 14, "session_history(pre)")
    new_sh = sh + [
        [SID, "2026-11-26",
         "P06-B2 外部复审整改 R1（接口表落盘+登记描述勘误+回滚覆盖缺口）",
         "P06", "P06-B2", ";".join(f"FUNC-0x{a:x}" for a in (0xe44320, 0xe443a0, 0xe44740, 0xe447c0, 0xe5ec80, 0xe5ed00, 0xe5f0a0, 0xe5f120)),
         "复审 P06-B2 后提出三项 P2 并全部闭环：①EV-P06-009/011 的全表解码结论补持久化载体——R1 脚本内嵌解码器"
         "从 original/app 现场重解码并生成 ART-P06-094（Context 73 方法+ResponseWriter 12 方法：slot/name/itab_offset"
         "+六项解码依据；写入前对 B1 四槽位/fun[42]/fun[43]/Header 自验证 PASS），EV-009/011 notes 补充勘误且 "
         "artifact_ids 扩充；②ART-P05-012 v2 描述误称 analyzed_function_count 0→8（module_master.csv 无该列，"
         "B2 v1 实际仅行结束符 CRLF→LF 归一化；8/269 实记于 module_tasks.csv）——v3 描述替换为真实说明，"
         "sha/size 与 v2 字节一致已断言；③b2 登记脚本 TOUCHED 不含报告文件、回滚不恢复预存文件——093 v2 改为"
         "任一生成目标已存在即拒绝（写入前强制确认），并移除 module_master 重写与 P05-012 重登记。"
         "036 v16 快照在 R1 最终文件集重生成（168 行=提交树登记行数），干净检出复核 PASS。技术分析零返工",
         "analysis/metadata/gin_core_interface_methods.json;automation/scripts/p06_b2_register.py;automation/scripts/p06_b2_r1_remediate.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         0, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..035(CLOSED)",
         f"{ROOT}/tracking/session/session_checkpoint.json",
         "P06-B3：五复杂核心（checkApikeyLimit/checkApikeyLimitForEvaluate/checkParam/checkParamForNoFilter/getCompletionTraceLogData）独立子批（登记脚本采用 v2 写入前拒绝纪律）；P05-005 行表回填并行",
         "复现命令：python3 automation/scripts/p06_b2_r1_remediate.py --test-decode-interfaces（解码自检应 PASS）；"
         "python3 automation/scripts/p06_b2_r1_remediate.py --self-test 与 --test-no-post-envelope-exit（应 PASS）；"
         "python3 -c \"json.load(open('analysis/metadata/gin_core_interface_methods.json'))\"（表文件可解析）；"
         "git archive HEAD 干净副本运行验证器应 PASS；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"],
    ]
    assert_cols(new_sh, 14, "session_history(new)")

    vr = read_csv(f"{ROOT}/tracking/csv/validation_results.csv")
    assert_cols(vr, 16, "validation_results(pre)")
    new_vr = [row[:] for row in vr]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == "VAL-P06-002"]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024）

    c = json.load(open(f"{ROOT}/tracking/session/session_checkpoint.json"))
    new_c = json.loads(json.dumps(c))
    new_m = json.loads(json.dumps(json.load(open(f"{ROOT}/config/project_manifest.json"))))
    new_c["status"] = "P06_IN_PROGRESS"
    new_c["current_phase"] = "P06_IN_PROGRESS"
    new_c["last_session_id"] = SID
    new_c["last_completed_task_id"] = TASK
    new_c["current_batch_id"] = "P06-B2"
    new_c["current_module_id"] = MODULE
    new_c["pending_task_ids"] = ["P05-005"]
    new_c["last_checkpoint_time"] = T
    new_c["notes"] = (c.get("notes", "") +
     f" P06-B2-R1（{SID}，2026-11-26）：复审 P06-B2 三项 P2 闭环——①接口方法表全量落盘 ART-P06-094"
     f"（解码自验证 B1 槽位）；②ART-P05-012 v3 描述勘误（module_master 无 analyzed_function_count 列，"
     f"v1 仅行结束符归一化；计数在 module_tasks.csv）；③b2 登记脚本 v2 写入前拒绝预存目标+移除无效重写"
     f"（ISSUE-P06-033/034/035）。036 v16 快照与 R1 提交树同步。B3 待复审后启动。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B2-R1 ({SID}): three P2 findings on P06-B2 closed - (1) the full Context/ResponseWriter method "
     f"tables decoded and persisted as ART-P06-094 (decode self-verifies B1's slots before write; EV-P06-009/011 "
     f"errata appended); (2) ART-P05-012 v3 description erratum - module_master.csv has no analyzed_function_count "
     f"column, the B2 run only normalized line terminators, the 8/269 count lives in module_tasks.csv; "
     f"(3) register script v2 refuses pre-existing generated targets (rollback cannot restore files outside its "
     f"byte-level surface) and drops the no-op module_master rewrite (ISSUE-P06-033/034/035).")

    # ============ Transaction: everything inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    os.makedirs(os.path.dirname(f"{ROOT}/{IFACE_JSON}"), exist_ok=True)
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2a: persist the interface tables (hash input for ART-P06-094) ----
        with open(f"{ROOT}/{IFACE_JSON}", "w", encoding="utf-8") as f:
            json.dump(build_iface_json(), f, ensure_ascii=False, indent=1)
            f.write("\n")

        # ---- Phase 2b: tentative registry + snapshot + gate ----
        def art(aid_, path, atype, fmt, desc, fid="", ver="1", rel=""):
            p = f"{ROOT}/{path}"
            return [aid_, TASK, "P06-B2", fid, MODULE if fid else "", atype, path, fmt,
                    str(os.path.getsize(p)), sha256(p), ver, T, SID, desc, "VERIFIED", rel]

        new_ar2rows = [
            art("ART-P06-094", IFACE_JSON, "INTERFACE_METADATA", "JSON",
                "gin-core 接口方法表全量落盘（Context 73 方法+ResponseWriter 12 方法：槽位/名称/itab 偏移+解码依据"
                "——typelink 扫描+interfacetype methods slice 布局+nameOff 基址 0xeab001；由本脚本从 original/app "
                "现场解码生成，写入前对 B1 四槽位自验证；EV-P06-009/011 的全表解码结论以此文件为持久化载体）",
                "", "1", "ART-P06-061;ART-P06-071"),
            art("ART-P06-095", "automation/scripts/p06_b2_r1_remediate.py", "REMEDIATION_SCRIPT", "PYTHON",
                "P06-B2-R1 整改脚本（三项 P2：接口表落盘/登记描述勘误/回滚覆盖缺口；内嵌解码器+自验证；"
                "事务式含新文件回滚清理；自带双形状自测/解码自测/结构自检/四类预检守卫）",
                "", "1", "ART-P06-093;ART-P06-094"),
        ]
        final_rows_now = len(new_ar) - 1 + len(new_ar2rows)
        new_ar_t = new_ar + new_ar2rows
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar_t))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows_now, T)

        # ---- Phase 3: commit ----
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/evidence_registry.csv", p06_txn.rows_to_bytes(new_er))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv"), 13, "evidence_registry(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/issue_tracker.csv", p06_txn.rows_to_bytes(new_issues))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv"), 17, "issue_tracker(final)")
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

        byid3 = {r[0]: i for i, r in enumerate(new_ar_t)}
        # 036 -> v16
        r36 = new_ar_t[byid3["ART-P06-036"]]
        assert r36[10] == "15", r36[10]
        r36[8] = str(os.path.getsize(snap_path))
        r36[9] = sha256(snap_path)
        r36[10] = "16"
        r36[11] = T
        r36[12] = SID
        r36[13] = ("VAL-P06-002 验证记录（v16：P06-B2-R1 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                   "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r36[14] = "VERIFIED"
        # P05-012 -> v3 (description erratum ONLY; sha/size asserted unchanged)
        r12 = new_ar_t[byid3["ART-P05-012"]]
        pp = f"{ROOT}/tracking/csv/module_master.csv"
        assert r12[9] == sha256(pp) and r12[8] == str(os.path.getsize(pp)), \
            "P05-012 v3 precondition: file bytes must equal the v2 registration"
        _false = "v2（P06-B2/S-20261126-022）：MOD-011 analyzed_function_count 0→8，sha/size 随写入重算"
        _true = ("v2（P06-B2/S-20261126-022）：仅行结束符 CRLF→LF 归一化（无语义变更；该重写本不必要）；"
                 "v3（P06-B2-R1/S-20261126-023）：描述勘误——本表无 analyzed_function_count 列（v2 描述误称 0→8，"
                 "8/269 分析计数实记于 module_tasks.csv），sha/size 与 v2 字节一致")
        assert r12[13].count(_false) == 1, "P05-012 v2 claim tail not found exactly once"
        r12[13] = r12[13].replace(_false, _true)
        r12[10] = "3"
        r12[11] = T
        r12[12] = SID
        new_ar_t[byid3["ART-P05-012"]] = r12
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar_t))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gcmd = [sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"]
        if inject_fg:
            gcmd = [sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                    "--root", f"{ROOT}/nonexistent-final-gate-injection"]
        gate = subprocess.run(gcmd, capture_output=True, text=True)
        if gate.returncode != 0:
            import tempfile
            _dbg = os.path.join(tempfile.mkdtemp(prefix="b2r1gate-"), "gate.json")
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
        # the new-file cleanup runs in BOTH modes — it is exactly the code path
        # under test; the v2 pre-write refusal guarantees IFACE_JSON can only be
        # a file this run created, so the unlink can never destroy a pre-existing
        # table (that case refuses before the envelope)
        if os.path.exists(f"{ROOT}/{IFACE_JSON}"):
            os.unlink(f"{ROOT}/{IFACE_JSON}")
        d = os.path.dirname(f"{ROOT}/{IFACE_JSON}")
        if os.path.isdir(d) and not os.listdir(d):
            os.rmdir(d)
        if inject_fg:
            if os.path.exists(f"{ROOT}/{IFACE_JSON}"):
                sys.exit("ROLLBACK-TEST FAIL: the generated interface table still present after rollback")
            for rel, before in states.items():
                if open(rel, "rb").read() != before:
                    sys.exit(f"ROLLBACK-TEST FAIL: {rel} not byte-identical after rollback")
            _ar_now = read_csv(f"{ROOT}/{REG}")
            _it_now = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
            _pt_now = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
            _sh_now = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
            if (len(_ar_now) != len(ar) or len(_it_now) != len(it) or len(_pt_now) != len(pt)
                    or len(_sh_now) != len(sh)):
                sys.exit("ROLLBACK-TEST FAIL: tracking row residue after rollback")
            print("ROLLBACK-TEST PASS: the full R1 changeset (ART-P06-093 v2 row + 094/095 "
                  "appends + ISSUE-033/034/035 + task/session appends + VAL update + "
                  "checkpoint + manifest + ART-P05-012 v3 erratum) was written for real, then "
                  "the injected final-gate failure restored all TOUCHED files byte-identically "
                  "and removed the generated interface table; row counts match the pre-run "
                  "state; retry allowed")
            return
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY (no validator invocation allowed
    # here — structurally asserted by --test-no-post-envelope-exit)
    print("OK P06-B2-R1 records written with anchor", T)

if __name__ == "__main__":
    main()
