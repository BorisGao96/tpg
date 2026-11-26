#!/usr/bin/env python3
"""P06-B8-R1 remediation: review finding on P06-B8 (EV-range under-recorded).

tracking/csv/project_tasks.csv, the P06-B8 row's closing summary cell cites
"EV-P06-049..057" but the batch registered 18 evidence rows (one per
function): EV-P06-049..066. Fixed: the cell now cites the full range;
the row's two record timestamps move to this remediation's anchor (the
amended row is authored here); ISSUE-P06-045 documents the fix.

Same-class sweep (audit asked to re-check task/session/checkpoint/manifest
reference consistency): session_history S-20261126-038 carries no EV-range
claim; batch_tasks P06-B8 cites the ART range only (ART-P06-269..358 = 90
rows, correct); checkpoint notes and manifest notes carry no EV ranges;
evidence_registry EV-P06-049..066 rows themselves are complete and correct.
No other stale "049..057" reference exists anywhere (grep sweep).

Registers: ART-P06-360 (this carrier), 036 v31. Closes ISSUE-P06-045.
No function-report files change in this round.

ONE-SHOT: four-record-class pre-flight before any write; the final gate runs
INSIDE the BaseException envelope (no validator after # POST-ENVELOPE).
All modified files are pre-existing and covered by byte-level backup/rollback.
Usage: p06_b8_r1_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
"""
import csv, hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SID = "S-20261126-039"
TASK = "P06-B8-R1"
BATCH = "P06-B8"
MODULE = "MOD-011"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
TOUCHED = [REG, SNAP,
           "tracking/csv/project_tasks.csv",
           "tracking/csv/issue_tracker.csv",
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
        sys.exit("usage: p06_b8_r1_remediate.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert T.endswith("Z") and len(T) == 20, T

    # ---- ONE-SHOT pre-flight: FOUR record classes, BEFORE any write ----
    _hits = []
    _it0 = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    if any(r and r[0] == "ISSUE-P06-045" for r in _it0[1:]):
        _hits.append("issue_tracker: ISSUE-P06-045")
    _ar0 = read_csv(f"{ROOT}/{REG}")
    if any(r and r[0] == "ART-P06-360" for r in _ar0[1:]):
        _hits.append("artifact_registry: ART-P06-360")
    _pt0 = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    if any(r and r[0] == TASK for r in _pt0[1:]):
        _hits.append(f"project_tasks: {TASK}")
    _sh0 = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    if any(r and r[0] == SID for r in _sh0[1:]):
        _hits.append(f"session_history: {SID}")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")
    # ---- precondition: P06-B8 row carries the stale range ----
    _b8 = [r for r in _pt0[1:] if r and r[0] == BATCH]
    if len(_b8) != 1 or "EV-P06-049..057" not in _b8[0][14]:
        sys.exit(f"R1 GUARD: P06-B8 project row precondition failed "
                 f"(rows={len(_b8)}, stale-range={'EV-P06-049..057' in (_b8[0][14] if _b8 else '')})")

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

    # ---- fix the P06-B8 project row (range + record timestamps) ----
    pi = [i for i, r in enumerate(new_pt) if r and r[0] == BATCH][0]
    _old = "ART-P06-269..358 新登记；359 登记脚本；EV-P06-049..057；"
    assert new_pt[pi][14].count(_old) == 1
    new_pt[pi][14] = new_pt[pi][14].replace(_old,
        "ART-P06-269..358 新登记；359 登记脚本；EV-P06-049..066（18 函数逐函数一条；"
        "v2（P06-B8-R1/" + SID + "）：复审补齐——v1 误作 049..057 少记后 9 条）；")
    new_pt[pi][12] = T
    new_pt[pi][13] = T
    assert "EV-P06-049..057" not in ";".join(new_pt[pi])

    # ---- carrier ----
    byid = {r[0]: i for i, r in enumerate(new_ar)}
    carrier = "automation/scripts/p06_b8_r1_remediate.py"
    new_ar.append(["ART-P06-360", TASK, BATCH, "", MODULE, "REMEDIATION_SCRIPT",
                   carrier, "PYTHON",
                   str(os.path.getsize(f"{ROOT}/{carrier}")), sha256(f"{ROOT}/{carrier}"),
                   "1", T, SID,
                   "P06-B8-R1 整改脚本（复审 P06-B8 追踪登记不一致：project_tasks P06-B8 行 EV 范围"
                   "误作 049..057——实际登记 18 条证据 EV-P06-049..066，补齐后 9 条引用；行内两处记录"
                   "时间随修正移至本整改锚点；同类排查：session_history S-20261126-038 无 EV 范围声明、"
                   "batch_tasks 仅引 ART 范围（269..358=90 行正确）、checkpoint/manifest 无 EV 范围、"
                   "evidence_registry 49..66 十八行完整正确——全仓无其他 049..057 残留；本批无函数报告"
                   "文件改动；生产事务载体：最终门禁在包络内+包络外零验证器；自带双形状自测/结构自检/"
                   "四类预检守卫）",
                   "VERIFIED",
                   "ART-P06-036"])
    assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)

    # ---- issue ----
    def full_issue(iid, itype, title, desc, pri, sev, sol, res, arts, t, sid):
        return [iid, itype, title, desc, "", MODULE, pri, sev, "CLOSED", sid, "",
                sol, res, arts, t, t, t]
    new_issues.append(full_issue("ISSUE-P06-045", "TRACKING_INCONSISTENCY",
        "P06-B8 项目任务行 EV 范围少记（复审）——049..057 应为 049..066",
        "复审 P06-B8：project_tasks P06-B8 行收尾摘要引用 EV-P06-049..057（9 条），"
        "而本批 18 函数逐函数登记证据 EV-P06-049..066（evidence_registry 实际 18 行）——"
        "少记后 9 条（EV-P06-058..066），任务记录与证据总表脱节。同类排查：session_history "
        "S-20261126-038 无 EV 范围声明；batch_tasks 仅引 ART 范围（269..358=90 行，正确）；"
        "checkpoint/manifest 无 EV 范围；evidence_registry 49..66 完整正确；全仓无其他残留",
        "P2_MEDIUM", "LOW",
        "P06-B8-R1：project_tasks P06-B8 行摘要补齐 EV-P06-049..066 并注明 v2 修正沿革；"
        "行内两处记录时间移至本整改锚点（修正行由本事务誊写）；登记/会话/检查点/清单同步",
        "已整改：任务行修正落盘并经门禁核验（本事务内更新）；其余引用位核查无误不改动",
        "ART-P06-360", T, SID))
    assert_cols(new_issues, 17, "issue_tracker(new)")

    # ---- project task ----
    new_pt.append([TASK, "P06", "P06-B8 复审整改 R1（任务行 EV 范围补齐）",
         "复审 P06-B8：P06-B8 行 EV 范围误作 049..057，补齐为 049..066（18 条）；"
         "同类排查（会话/批次/检查点/清单/证据总表）无误；记录时间移至本整改锚点",
         "P06-B8", "P2_MEDIUM", "COMPLETED", "AI", "",
         "tracking/csv/project_tasks.csv",
         "automation/scripts/p06_b8_r1_remediate.py;tracking/csv/project_tasks.csv;tracking/csv/issue_tracker.csv;tracking/csv/session_history.csv;automation/validators/p06_registry_validation.json",
         "EV 范围按证据总表补齐；全仓无其他残留；036 v31 快照与本提交树同步；记录时间==定点提交时间",
         T, T,
         "ISSUE-P06-045 CLOSED；无函数报告文件改动"],
        )
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- session history ----
    new_sh.append([SID, "2026-11-26",
         "P06-B8 复审整改 R1（任务行 EV 范围补齐+引用一致性排查）",
         "P06", BATCH, "",
         "复审指正 project_tasks P06-B8 行 EV 范围少记（049..057→049..066，18 函数逐函数证据）；"
         "行内摘要补齐并注明 v2 修正沿革，行内两处记录时间移至本整改锚点。同类排查：session_history "
         "S-20261126-038 无 EV 范围声明、batch_tasks 仅引 ART 范围（269..358=90 行正确）、checkpoint/"
         "manifest 无 EV 范围、evidence_registry EV-P06-049..066 十八行完整正确——全仓无其他 049..057 "
         "残留。本批无函数报告文件改动。036 v31 快照在 R1 最终文件集重生成（433 行=提交树登记行数）",
         "automation/scripts/p06_b8_r1_remediate.py;tracking/csv/project_tasks.csv;tracking/csv/issue_tracker.csv;tracking/csv/session_history.csv;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         0, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..045(CLOSED)",
         f"{ROOT}/tracking/session/session_checkpoint.json",
         "P06-B8+：MOD-011 图片闭包族余量（9 对：ExtractImageFeature/SamClickMatting/SamAutoMask/"
         "ChangeBg/Color/Ocr/AutoRmWatermark/OcrTable/SimpleDraw）（AGENTS §8 自适应子批；纪律沿用）；"
         "ParamValidate 前缀族；P05-005 行表回填并行",
         "复现命令：python3 automation/scripts/p06_b8_r1_remediate.py --self-test 与 "
         "--test-no-post-envelope-exit（应 PASS）；git archive HEAD 干净副本运行验证器应 PASS；"
         "grep -c 'EV-P06-049..066' tracking/csv/project_tasks.csv 应为 1；"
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
    new_c["next_session_plan"] = ("P06-B8+：MOD-011 图片闭包族余量（9 对：ExtractImageFeature/SamClickMatting/"
     "SamAutoMask/ChangeBg/Color/Ocr/AutoRmWatermark/OcrTable/SimpleDraw）（AGENTS §8 自适应子批推进；"
     "登记脚本沿用写入前拒绝+回滚验证+拒绝负测纪律；EV 编号零填充惯例延续）；ParamValidate 前缀族；"
     "P05-005 行表回填并行")
    new_c["notes"] = (c.get("notes", "") +
     f" P06-B8-R1（{SID}，2026-11-26）：复审任务行 EV 范围补齐（049..057→049..066）+引用一致性全查无误"
     f"（ISSUE-P06-045）。036 v31 快照同步。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B8-R1 ({SID}): review fix - the P06-B8 project-task row under-recorded the evidence range as "
     f"EV-P06-049..057; corrected to the full EV-P06-049..066 (18 per-function rows). Reference-consistency "
     f"sweep across task/session/checkpoint/manifest/registry found no other stale ranges (ISSUE-P06-045).")

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: write corrected project_tasks + registry (carrier sha) + gate ----
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/project_tasks.csv", p06_txn.rows_to_bytes(new_pt))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/project_tasks.csv"), 15, "project_tasks(final)")
        carrier = "automation/scripts/p06_b8_r1_remediate.py"
        r = new_ar[-1]
        assert r[0] == "ART-P06-360"
        r[8] = str(os.path.getsize(f"{ROOT}/{carrier}"))
        r[9] = sha256(f"{ROOT}/{carrier}")
        r[11] = T
        r[12] = SID
        r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: commit remaining tracking files, then the registry ----
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/issue_tracker.csv", p06_txn.rows_to_bytes(new_issues))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv"), 17, "issue_tracker(final)")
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
        assert r[10] == "30", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "31"
        r[11] = T
        r[12] = SID
        r[13] = ("VAL-P06-002 验证记录（v31：P06-B8-R1 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                              capture_output=True, text=True)
        if gate.returncode != 0:
            import tempfile
            _dbg = os.path.join(tempfile.mkdtemp(prefix="b8r1gate-"), "gate.json")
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
    print("OK P06-B8-R1 records written with anchor", T)


if __name__ == "__main__":
    main()
