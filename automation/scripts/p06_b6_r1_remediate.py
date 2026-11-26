#!/usr/bin/env python3
"""P06-B6-R1 remediation: review finding on P06-B6 (e49200 coordinate typos).

FUNC-0xe49200/analysis.md cited two instruction coordinates with a dropped
digit: 0xe491a / 0xe491f must be 0xe4921a (CALL 0x412380 runtime.newobject)
and 0xe4921f (LEA RCX,[0xe49280] — func1 address into the closure object),
per the exported disassembly.asm lines 14-15 (evidence-citation error only;
the audit confirmed no semantic findings in the batch).

Same-class sweep (rule: every sibling wrapper checked against its asm):
FUNC-0xe486c0 (0xe486d3 LEA/0xe486df func1 LEA/0xe48706 m capture),
FUNC-0xe4bb40 (0xe4bb53/0xe4bb5f/0xe4bb86), FUNC-0xe52ec0 (0xe52ed3/0xe52edf/
0xe52f06) — all verified correct, no changes.

Fixed: analysis.md v2 (both lines), metadata.json v2 (analysis.md hash
recomputed) — ART-P06-183/184 re-registered. evidence.json/EV-P06-032 carry
no coordinate claims and stay at v1. The review pre-authorized P06-B6+ after
this commit (no re-review required for this fix).

Registers: ART-P06-232 (this carrier), 036 v28. Closes ISSUE-P06-044.

ONE-SHOT: four-record-class pre-flight before any write; the final gate runs
INSIDE the BaseException envelope (no validator after # POST-ENVELOPE).
All modified files are pre-existing and covered by byte-level backup/rollback.
Usage: p06_b6_r1_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
"""
import csv, hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261126-036"
TASK = "P06-B6-R1"
BATCH = "P06-B6"
MODULE = "MOD-011"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
FID_A = "FUNC-0xe49200"
DIR_A = f"analysis/function_reports/{FID_A}"
TOUCHED = [REG, SNAP,
           f"{DIR_A}/analysis.md", f"{DIR_A}/metadata.json",
           "tracking/csv/issue_tracker.csv",
           "tracking/csv/project_tasks.csv",
           "tracking/csv/session_history.csv",
           "tracking/csv/validation_results.csv",
           "tracking/session/session_checkpoint.json",
           "config/project_manifest.json"]
# (artifact_id, relative path, expected version before this run)
# B6 layout: 5 rows per function from ART-P06-181 (DISASSEMBLY, PSEUDOCODE,
# FUNCTION_ANALYSIS, FUNCTION_REPORT_METADATA, FUNCTION_EVIDENCE) — so
# FUNC-0xe49200's analysis.md is ART-P06-183 and its metadata.json is -184.
ROWS = [("ART-P06-183", f"{DIR_A}/analysis.md", "1"),
        ("ART-P06-184", f"{DIR_A}/metadata.json", "1")]
NEW_VERSION = {"ART-P06-183": "2", "ART-P06-184": "2"}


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
        sys.exit("usage: p06_b6_r1_remediate.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert T.endswith("Z") and len(T) == 20, T

    # ---- ONE-SHOT pre-flight: FOUR record classes, BEFORE any write ----
    _hits = []
    _it0 = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    if any(r and r[0] == "ISSUE-P06-044" for r in _it0[1:]):
        _hits.append("issue_tracker: ISSUE-P06-044")
    _ar0 = read_csv(f"{ROOT}/{REG}")
    if any(r and r[0] == "ART-P06-232" for r in _ar0[1:]):
        _hits.append("artifact_registry: ART-P06-232")
    _pt0 = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    if any(r and r[0] == TASK for r in _pt0[1:]):
        _hits.append(f"project_tasks: {TASK}")
    _sh0 = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    if any(r and r[0] == SID for r in _sh0[1:]):
        _hits.append(f"session_history: {SID}")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")
    # ---- preconditions: two rows in expected version AND file bytes ----
    _ar00 = {r[0]: r for r in _ar0[1:]}
    for aid, rel, ver in ROWS:
        r = _ar00.get(aid)
        if r is None or r[6] != rel or r[10] != ver:
            sys.exit(f"R1 GUARD: registry row {aid} precondition failed "
                     f"(v={r[10] if r else None}, path={r[6] if r else None})")
        if r[9] != sha256(f"{ROOT}/{rel}"):
            sys.exit(f"R1 GUARD: registry row {aid} sha does not match file on disk")

    # ================= Phase 1: read-only build =================
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry")
    new_ar = [row[:] for row in ar]
    final_rows = len(new_ar) - 1 + 1  # + this carrier

    it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    assert_cols(it, 17, "issue_tracker(pre)")
    new_issues = [row[:] for row in it]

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

    # ---- corrected analysis.md (content-level substring fixes) ----
    txt = open(f"{ROOT}/{DIR_A}/analysis.md", encoding="utf-8").read()
    _old_a = "+0xe491a newobject（0x412380）；0xe491f `LEA RCX,[0xe49280]` 写 [RAX]（fun 槽）"
    if txt.count(_old_a) != 1:
        sys.exit(f"FATAL: semantic-bullet typo substring count {txt.count(_old_a)} != 1")
    txt = txt.replace(_old_a,
        "+0xe4921a newobject（0x412380）；0xe4921f `LEA RCX,[0xe49280]` 写 [RAX]（fun 槽）")
    _old_b = "| func1 装配 | 0xe491f `LEA RCX,[0xe49280]`→`MOV [RAX],RCX`；m 捕获 0xe49246 `[RAX+0x8]` |"
    if txt.count(_old_b) != 1:
        sys.exit(f"FATAL: evidence-table typo substring count {txt.count(_old_b)} != 1")
    txt = txt.replace(_old_b,
        "| func1 装配 | 0xe4921f `LEA RCX,[0xe49280]`→`MOV [RAX],RCX`；m 捕获 0xe49246 `[RAX+0x8]` |")
    if "0xe491a" in txt or "0xe491f" in txt:
        sys.exit("FATAL: stale typo coordinates remain in analysis.md")
    txt = txt.replace("## 关键证据坐标",
        "## 关键证据坐标（v2 修正：0xe491a→0xe4921a/0xe491f→0xe4921f，复审 P06-B6 指正；"
        "兄弟 wrapper e486c0/e4bb40/e52ec0 同类位坐标已逐一对照 asm 核对无误）", 1)
    analysis_a = txt.encode("utf-8")

    # ---- corrected metadata.json (analysis.md hash recomputed) ----
    mdj_a = json.loads(open(f"{ROOT}/{DIR_A}/metadata.json", encoding="utf-8").read())
    mdj_a["files"]["analysis.md"] = {"size": len(analysis_a),
                                     "sha256": sha_bytes(analysis_a)}
    mdj_a["created_at"] = T
    metadata_a = (json.dumps(mdj_a, ensure_ascii=False, indent=2) + "\n").encode("utf-8")

    report_blobs = {
        f"{DIR_A}/analysis.md": analysis_a,
        f"{DIR_A}/metadata.json": metadata_a,
    }

    # ---- registry row handles (sha updates post-write in Phase 2) ----
    byid = {r[0]: i for i, r in enumerate(new_ar)}
    carrier = "automation/scripts/p06_b6_r1_remediate.py"
    new_ar.append(["ART-P06-232", TASK, BATCH, "", MODULE, "REMEDIATION_SCRIPT",
                   carrier, "PYTHON",
                   str(os.path.getsize(f"{ROOT}/{carrier}")), sha256(f"{ROOT}/{carrier}"),
                   "1", T, SID,
                   "P06-B6-R1 整改脚本（复审 P06-B6 证据引用坐标笔误：e49200 analysis.md 的 0xe491a/"
                   "0xe491f 应为 0xe4921a（newobject CALL 0x412380）/0xe4921f（LEA RCX func1 地址）——"
                   "asm 原文明确，语义结论不受影响；analysis.md v2 两行修正+证据表标题注明+metadata.json v2 "
                   "哈希重算；同类排查：兄弟 wrapper e486c0（0xe486d3/0xe486df/0xe48706）/e4bb40"
                   "（0xe4bb53/0xe4bb5f/0xe4bb86）/e52ec0（0xe52ed3/0xe52edf/0xe52f06）逐一对照 asm "
                   "无误不改动；evidence.json/EV-P06-032 无坐标声明不动；复审预授权本修复提交后可继续 "
                   "P06-B6+；生产事务载体：最终门禁在包络内+包络外零验证器；自带双形状自测/结构自检/"
                   "四类预检守卫；修改均为预存文件，字节级备份回滚覆盖）",
                   "VERIFIED",
                   "ART-P06-183;ART-P06-184"])
    assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)

    # ---- issue ----
    def full_issue(iid, itype, title, desc, pri, sev, sol, res, arts, t, sid):
        return [iid, itype, title, desc, "", MODULE, pri, sev, "CLOSED", sid, "",
                sol, res, arts, t, t, t]
    new_issues.append(full_issue("ISSUE-P06-044", "EVIDENCE_CITATION_ERROR",
        "e49200 analysis.md 两处指令坐标笔误（复审）——0xe491a/0xe491f 应为 0xe4921a/0xe4921f",
        "复审 P06-B6：闭包工厂的 newobject 调用与 func1 地址装载坐标少写一位——asm 原文 "
        "0xe4921a `CALL 0x41280`/0xe4921f `LEA RCX,[0xe49280]`（导出清单 14-15 行），"
        "analysis.md 语义段与证据表误作 0xe491a/0xe491f。语义结论不受影响（复审确认其余抽查无语义问题）。"
        "同类排查：兄弟 wrapper e486c0（0xe486d3 LEA/0xe486df func1/0xe48706 捕获）、e4bb40"
        "（0xe4bb53/0xe4bb5f/0xe4bb86）、e52ec0（0xe52ed3/0xe52edf/0xe52f06）逐一对照 asm 均无误",
        "P2_MEDIUM", "LOW",
        "P06-B6-R1：analysis.md v2（语义段+证据表两行坐标修正+表头注明）；metadata.json v2 "
        "（analysis.md sha/size 重算）；ART-P06-183/184 重登记（登记随写同步，避免漂移）；"
        "evidence.json/EV-P06-032 无坐标声明不动",
        "已整改：183/184 两行 v2 随写重算落盘并经登记同步（本事务内更新并经门禁核验）；"
        "兄弟 wrapper 同类位核对无误不改动",
        "ART-P06-183;ART-P06-184;ART-P06-232", T, SID))
    assert_cols(new_issues, 17, "issue_tracker(new)")

    # ---- project task ----
    new_pt.append([TASK, "P06", "P06-B6 复审整改 R1（e49200 坐标笔误修正）",
         "复审 P06-B6 有条件通过：e49200 analysis.md 两处坐标笔误（0xe491a/0xe491f→0xe4921a/0xe4921f）；"
         "兄弟 wrapper 同类位核对无误；analysis.md v2/metadata.json v2/183/184 重登记",
         "P06-B6", "P2_MEDIUM", "COMPLETED", "AI", "",
         "analysis/function_reports/FUNC-0xe49200/analysis.md",
         "automation/scripts/p06_b6_r1_remediate.py;analysis/function_reports/FUNC-0xe49200/analysis.md;analysis/function_reports/FUNC-0xe49200/metadata.json;automation/validators/p06_registry_validation.json",
         "两处坐标按 asm 原文修正；同类排查（三兄弟 wrapper）无误不改动；登记随写同步；"
         "036 v28 快照与本提交树同步；记录时间==定点提交时间",
         T, T,
         "ISSUE-P06-044 CLOSED；复审预授权修复提交后可继续 P06-B6+"],
        )
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- session history ----
    new_sh.append([SID, "2026-11-26",
         "P06-B6 复审整改 R1（e49200 坐标笔误修正+同类排查）",
         "P06", BATCH, f"{FID_A}",
         "复审有条件通过：e49200 analysis.md 语义段与证据表两处坐标少写一位（0xe491a/0xe491f 应为 "
         "0xe4921a newobject CALL/0xe4921f LEA RCX func1 地址，asm 清单 14-15 行实证）；analysis.md v2 "
         "修正并表头注明，metadata.json v2 哈希重算，183/184 重登记（登记随写同步避免漂移）。同类排查："
         "兄弟 wrapper e486c0/e4bb40/e52ec0 的 LEA/func1/捕获三坐标逐一对照 asm 无误不改动；"
         "evidence.json/EV-P06-032 无坐标声明不动。复审预授权本修复提交后可继续 P06-B6+。"
         "036 v28 快照在 R1 最终文件集重生成（305 行=提交树登记行数）",
         "automation/scripts/p06_b6_r1_remediate.py;analysis/function_reports/FUNC-0xe49200/analysis.md;analysis/function_reports/FUNC-0xe49200/metadata.json;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         1, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..044(CLOSED)",
         f"{ROOT}/tracking/session/session_checkpoint.json",
         "P06-B6+：MOD-011 图片闭包族余量（约 17 对）+Moderations 链+AudioSpeech/Moderations 核心"
         "（AGENTS §8 自适应子批；纪律沿用）；ParamValidate 前缀族与 P05-005 并行",
         "复现命令：python3 automation/scripts/p06_b6_r1_remediate.py --self-test 与 "
         "--test-no-post-envelope-exit（应 PASS）；git archive HEAD 干净副本运行验证器应 PASS；"
         "objdump/sed -n '14,15p' FUNC-0xe49200/disassembly.asm 可复核 0xe4921a/0xe4921f；"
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
    new_c["next_session_plan"] = ("P06-B6+：MOD-011 图片闭包族余量（约 17 对）+Moderations 链+AudioSpeech/"
     "Moderations 核心（AGENTS §8 自适应子批推进；登记脚本沿用写入前拒绝+回滚验证+拒绝负测纪律；"
     "EV 编号零填充惯例延续）；ParamValidate 前缀族；P05-005 行表回填并行")
    new_c["notes"] = (c.get("notes", "") +
     f" P06-B6-R1（{SID}，2026-11-26）：复审坐标笔误修正——e49200 analysis.md v2"
     f"（0xe491a→0xe4921a/0xe491f→0xe4921f）；兄弟 wrapper 同类位核对无误（ISSUE-P06-044）。036 v28 同步。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B6-R1 ({SID}): review fix - two instruction-coordinate typos in FUNC-0xe49200/analysis.md "
     f"corrected per the asm (0xe491a -> 0xe4921a newobject call, 0xe491f -> 0xe4921f func1-address LEA); "
     f"sibling wrappers verified correct against their asm, no changes (ISSUE-P06-044); "
     f"ART-P06-183/184 re-registered v2.")

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: write corrected files + registry (post-write sha) + gate ----
        for rel, blob in report_blobs.items():
            p06_txn.atomic_write(f"{ROOT}/{rel}", blob)
        _notes = {
            "ART-P06-183": ("；v2（P06-B6-R1/{sid}）：复审修正证据引用坐标——0xe491a→0xe4921a"
                            "（newobject CALL）/0xe491f→0xe4921f（LEA RCX func1 地址），sha/size 随写入重算"),
            "ART-P06-184": ("；v2（P06-B6-R1/{sid}）：analysis.md 哈希重算（v2 内容修正），"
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
        assert r[10] == "27", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "28"
        r[11] = T
        r[12] = SID
        r[13] = ("VAL-P06-002 验证记录（v28：P06-B6-R1 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                              capture_output=True, text=True)
        if gate.returncode != 0:
            import tempfile
            _dbg = os.path.join(tempfile.mkdtemp(prefix="b6r1gate-"), "gate.json")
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
    print("OK P06-B6-R1 records written with anchor", T)


if __name__ == "__main__":
    main()
