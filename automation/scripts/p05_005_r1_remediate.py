#!/usr/bin/env python3
"""P05-005-R1 registration: frozen-validator C7 function_master pin migration.

User-decided disposition of the registered post-freeze side effect of P05-005
(commit a9f7f1b): the backfill changed tracking/csv/function_master.csv from
845424d1... to bcd03261... (ART-P02-001 v4, synced at its registration), so
the FROZEN validator's C7 assertion against db_metadata's
input_pins.function_master_sha256 (a P05 build-time snapshot inside the frozen
DB, untouched) necessarily failed on re-run (FAIL reproduced at a9f7f1b before
the migration; C1-C6 PASS). The validator itself is migrated BEFORE this
script runs; this script is the registration carrier that
  1. pre-write-verifies the migrated validator's outputs (VAL-P05-009 7/7
     PASS with the C7 ART-P02-001 basis + db_metadata provenance INFO; the
     4-scenario self-test with the new registry-mismatch negative rejected),
  2. registers them: ART-P05-013 v8 (p05_call_graph_validation.json) and
     ART-P05-014 v3 (p05_validator_selftest.json), live-disk sha/size,
  3. appends the VAL-P05-009 row to validation_results (executed_at ==
     anchor) and marks VAL-P05-008 superseded (history retained),
  4. regenerates the 036 snapshot as v35 (rows_total == 530 - two version
     bumps, no new rows - checked_on_disk == 529, self_excluded ==
     [ART-P06-036], 0 drift / 0 missing, snapshot gate INSIDE the envelope);
     VAL-P06-002 executed_at follows the snapshot (single-row strategy,
     ISSUE-P06-024),
  5. appends session_history (14-col constructor), updates checkpoint
     (last_session_id / last_completed_task_id=P05-005-R1 /
     frozen_baselines validation string / next_session_plan /
     last_checkpoint_time == anchor), syncs manifest
     frozen_deliverables.validation to VAL-P05-009 + notes migration
     paragraph, and syncs the README P05 validation-chain wording to
     002..009 with the one-sentence migration reason.
No new artifact/issue/task/evidence rows: the remediation script itself is
committed but intentionally not registered (P05 R-series remediation
precedent; honestly disclosed in the session row notes).

Frozen deliverables (analysis/modules/** frozen texts,
analysis/disassembly/db/**, function_master.csv, ...) stay byte-untouched;
only the two living validation-chain JSONs change (they are the validator's
own outputs whose re-registration this migration orders). The frozen
deliverables' true-at-the-time statements stand; current pointers live in
the living documents (README/manifest/checkpoint/validation_results).

Discipline (P06-B2-R1/R2/R3 + B3..B9 + P05-005 lineage): ONE-SHOT pre-flight
guard before ANY write; pre-write refusal on drifted anchor rows, missing or
invalid validator outputs, or README patterns not found exactly once; ONE
transactional envelope (snapshot gate + final gate INSIDE as the sole
success confirmation; BaseException byte rollback of every TOUCHED file);
CSV rows via column-count-asserted constructors with post-append whole-table
asserts; --self-test (production assert_cols negative+positive);
--test-refusal; --test-rollback; --test-no-post-envelope-exit; all record
timestamps == the pinned commit anchor (argv[1]; the commit is created with
GIT_*_DATE pinned to the same value so record time == commit time); SESSION
derived from the anchor date (2026-11-26 -> S-20261126-043, 2026-11-27 ->
S-20261127-001).

Usage: p05_005_r1_remediate.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --test-no-post-envelope-exit | --test-refusal |
            --test-rollback | --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = None  # derived from the anchor in main(); every record uses it
TASK = "P05-005-R1"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
SHREG = "tracking/csv/session_history.csv"
VRREG = "tracking/csv/validation_results.csv"
CKPT = "tracking/session/session_checkpoint.json"
MANIFEST = "config/project_manifest.json"
README = "README.md"
VALJSON = "analysis/modules/p05_call_graph_validation.json"
STJSON = "analysis/modules/p05_validator_selftest.json"
VALIDATOR = "automation/validators/p05_validate_call_graph.py"
SCRIPT_REL = "automation/scripts/p05_005_r1_remediate.py"
TOUCHED = [REG, SNAP, VRREG, SHREG, CKPT, MANIFEST, README]
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
OVERLAY_LIVE = [VALIDATOR, VALJSON, STJSON]  # migrated-validator outputs; not registry rows
BASE_COMMIT = "a9f7f1b507544c05152580c882e9796a385f3221"  # P05-005 (pre-migration tree)
ART_013, ART_014, ART_036 = "ART-P05-013", "ART-P05-014", "ART-P06-036"
FINAL_ROWS = 530  # registry row count unchanged: two version bumps, no new rows
EXPECTED_BIN = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
DB_META_PIN = "845424d1afe0e71220843d4be4d753080572805b5ba139297da292717269682a"
FM_DISK_PIN = "bcd03261b5f1e2bb3aa162a1663d1f4407bb40e8eeb60ca87ae78c5b12e2b3d9"
VR8_OLD_NOTES = "R15 整改：验证语义变化→验证记录升版（非文档变化）；VAL-P05-007 保留历史"
VR8_SUPERSEDED = (" | P05-005-R1 (S-20261127-001): superseded by VAL-P05-009 "
                  "(C7 function_master pin migrated to the ART-P02-001 registry row "
                  "after the sanctioned P05-005 backfill changed function_master); "
                  "保留为历史")
CKPT_VAL_OLD = ("VAL-P05-008 7/7 PASS (independent validator "
                "p05_validate_call_graph.py; C7 pins 6 DB files + 13 registered artifacts)")
VAL_NEW = ("VAL-P05-009 7/7 PASS (C7 function_master pin migrated to "
           "ART-P02-001 registry row post-P05-005; frozen deliverables untouched)")
MAN_VAL_OLD = "VAL-P05-008 7/7 PASS"
NEXT_PLAN = ("P06-B10：MOD-011 ParamValidate 前缀族（按前缀计数分子批）；"
             "P06-B9 待外部复审；P05-005-R1 已完成（C7 钉扎迁移，VAL-P05-009 7/7 PASS）")
README_OLD_A = ("当前验证记录 VAL-P05-008 7/7 PASS（检查语义较 007 有一处变更：C7 钉扎 12→13；"
                "002..007 superseded 保留），自测三用例（正对照/未解析重复+遗漏变异被拒/"
                "确定边重复+遗漏变异被拒），R7 补齐确定边调用点集合完整性")
README_NEW_A = ("当前验证记录 VAL-P05-009 7/7 PASS（检查语义较 008 有一处变更：P05-005-R1 将 "
                "C7 function_master 钉扎由 db_metadata 构建时点值迁移至 ART-P02-001 登记行 "
                "sha256+size 双断言，db_metadata 原值保留为溯源 INFO；002..008 superseded 保留），"
                "自测四用例（正对照/未解析重复+遗漏变异被拒/确定边重复+遗漏变异被拒/"
                "function_master 与 ART-P02-001 登记行失配变异被拒），R7 补齐确定边调用点集合完整性")
README_OLD_B = "（验证链 VAL-P05-002..008，仅 008 7/7 PASS 当前有效）"
README_NEW_B = ("（验证链 VAL-P05-002..009，仅 009 7/7 PASS 当前有效；009 为 P05-005 回填后的 "
                "C7 钉扎迁移升版记录，冻结交付物零触碰）")
DESC_013 = ("VAL-P05-009（P05-005-R1，用户决策的冻结后置变更钉扎迁移）：7/7 PASS；C7 语义变更——"
            "function_master 比对基准由 db_metadata 构建时点输入钉扎（845424d1…，P05-005 回填合法改变"
            "该文件后必然失配）迁移至 ART-P02-001 登记行（sha256+size 双断言，登记值 bcd03261…/"
            "12021188B），db_metadata 原钉扎保留为构建溯源 INFO 非断言；C1–C6 与其余 C7 钉扎（6 DB 文件+"
            "13 登记产物）零变更；v1–v7 见 git 历史与对应登记行；登记哈希随本次内容变更重算")
DESC_014 = ("C2 调用点集合不变量负向自测 v3（P05-005-R1 扩展第 4 用例）：正对照接受；未解析重复+遗漏变异"
            "被拒；确定边重复+遗漏变异被拒；新增 function_master 与 ART-P02-001 登记行失配变异被拒"
            "（前两负向用例总行数不变变异口径保留）；v1–v2 见 git 历史；登记哈希随本次内容变更重算")
DESC_036 = ("VAL-P06-002 验证记录（v35：P05-005-R1 验证器 C7 钉扎迁移与 ART-P05-013 v8/ART-P05-014 v3 "
            "重登记后的最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 "
            "p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")


def sha256(path):
    return hashlib.sha256(open(path, "rb").read()).hexdigest()


def read_csv(p):
    return list(csv.reader(open(p, newline="", encoding="utf-8")))


def assert_cols(rows, n, name):
    bad = [i for i, r in enumerate(rows) if len(r) != n]
    if bad:
        sys.exit(f"FATAL: {name} col mismatch: {bad[:5]}")


def derive_session(T):
    d = T[:10]
    if d == "2026-11-26":
        s = "S-20261126-043"
    elif d == "2026-11-27":
        s = "S-20261127-001"
    else:
        sys.exit(f"FATAL: anchor date {d} outside the authorized window (2026-11-26/27)")
    return s


def preflight(T):
    """ONE-SHOT guard + anchor checks + read-only build. Runs BEFORE any write."""
    hits = []
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(pre)")
    byid = {r[0]: i for i, r in enumerate(ar)}
    for aid, want in ((ART_013, "7"), (ART_014, "2"), (ART_036, "34")):
        if byid.get(aid) is None or ar[byid[aid]][10] != want:
            hits.append(f"artifact_registry: {aid} not at v{want}")
    fm = ar[byid["ART-P02-001"]]
    fm_path = f"{ROOT}/tracking/csv/function_master.csv"
    if fm[9] != sha256(fm_path) or fm[8] != str(os.path.getsize(fm_path)):
        hits.append("artifact_registry: ART-P02-001 sha/size != disk (migration basis drifted)")

    vr = read_csv(f"{ROOT}/{VRREG}")
    assert_cols(vr, 16, "validation_results(pre)")
    v9 = [i for i, r in enumerate(vr[1:], 1) if r[0] == "VAL-P05-009"]
    if v9:
        hits.append(f"validation_results: VAL-P05-009")
    v8 = [i for i, r in enumerate(vr[1:], 1) if r[0] == "VAL-P05-008"]
    v6 = [i for i, r in enumerate(vr[1:], 1) if r[0] == "VAL-P06-002"]
    if len(v8) != 1 or len(v6) != 1:
        hits.append("validation_results: VAL-P05-008/VAL-P06-002 row anchor broken")
    if len(v8) == 1 and vr[v8[0]][15] != VR8_OLD_NOTES:
        hits.append("validation_results: VAL-P05-008 notes drifted")
    if len(v6) == 1 and vr[v6[0]][14] != "2026-11-26T16:35:59Z":
        hits.append("validation_results: VAL-P06-002 executed_at not at v34 anchor")

    sh = read_csv(f"{ROOT}/{SHREG}")
    assert_cols(sh, 14, "session_history(pre)")
    if any(r and r[0] == SESSION for r in sh[1:]):
        hits.append(f"session_history: {SESSION}")

    c = json.load(open(f"{ROOT}/{CKPT}", encoding="utf-8"))
    if c.get("last_completed_task_id") != "P05-005" or c.get("last_session_id") != "S-20261126-042":
        hits.append("checkpoint: last_completed_task_id/last_session_id anchor drifted")
    if c.get("frozen_baselines", {}).get("p05_module_callchain", {}).get("validation") != CKPT_VAL_OLD:
        hits.append("checkpoint: frozen_baselines validation not at VAL-P05-008")
    m = json.load(open(f"{ROOT}/{MANIFEST}", encoding="utf-8"))
    if m.get("status") != "P06_IN_PROGRESS":
        hits.append(f"manifest: status={m.get('status')}")
    if m.get("frozen_deliverables", {}).get("p05_module_callchain", {}).get("validation") != MAN_VAL_OLD:
        hits.append("manifest: frozen_deliverables validation not at VAL-P05-008")

    if hits:
        sys.exit("ONE-SHOT GUARD: records already present or anchors drifted "
                 "(fully or partially executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- migrated-validator outputs must be on disk and self-consistent ----
    v = json.load(open(f"{ROOT}/{VALJSON}", encoding="utf-8"))
    if not (v.get("validation_id") == "VAL-P05-009" and v.get("result") == "PASS"
            and v.get("checks_total") == v.get("checks_passed") == 7):
        sys.exit(f"PRE-WRITE REFUSAL: {VALJSON} is not the VAL-P05-009 7/7 PASS record")
    c7 = v["checks"]["C7_db_file_pins"]
    info = c7.get("db_metadata_input_pin_info", {})
    if (c7.get("function_master_pin") != "ART-P02-001 registry row (sha256+file_size)"
            or info.get("matches_current_master") is not False
            or info.get("p05_build_time_function_master_sha256") != DB_META_PIN):
        sys.exit("PRE-WRITE REFUSAL: C7 details do not carry the migrated ART-P02-001 "
                 "basis + db_metadata provenance INFO (run the migrated validator first)")
    s = json.load(open(f"{ROOT}/{STJSON}", encoding="utf-8"))
    sc = s.get("scenarios", {})
    want_sc = {"positive_control", "negative_unresolved_duplicate_plus_missing",
               "negative_determined_duplicate_plus_missing",
               "negative_function_master_vs_art_p02_001_mismatch"}
    if s.get("overall") != "PASS" or set(sc) != want_sc or \
            not all(x.startswith("PASS") for x in sc.values()):
        sys.exit(f"PRE-WRITE REFUSAL: {STJSON} is not the 4-scenario all-PASS self-test record")

    rb = open(f"{ROOT}/{README}", "rb").read()
    for old in (README_OLD_A, README_OLD_B):
        if rb.count(old.encode("utf-8")) != 1:
            sys.exit(f"PRE-WRITE REFUSAL: README sync pattern not found exactly once: {old[:40]}...")

    meta = json.load(open(f"{ROOT}/analysis/disassembly/db/db_metadata.json", encoding="utf-8"))
    assert meta["input_pins"]["function_master_sha256"] == DB_META_PIN

    # ---- read-only builds ----
    new_ar = [row[:] for row in ar]
    sz13, sh13 = os.path.getsize(f"{ROOT}/{VALJSON}"), sha256(f"{ROOT}/{VALJSON}")
    sz14, sh14 = os.path.getsize(f"{ROOT}/{STJSON}"), sha256(f"{ROOT}/{STJSON}")
    for aid, size, sha_, ver, desc in ((ART_013, sz13, sh13, "8", DESC_013),
                                       (ART_014, sz14, sh14, "3", DESC_014)):
        r = new_ar[byid[aid]]
        r[8], r[9], r[10], r[11], r[12], r[13], r[14] = \
            str(size), sha_, ver, T, SESSION, desc, "VERIFIED"

    new_vr = [row[:] for row in vr]
    new_vr[v8[0]][15] += VR8_SUPERSEDED
    new_vr[v6[0]][14] = T  # 单行跟随策略（ISSUE-P06-024）
    new_vr.append([
        "VAL-P05-009", "STATIC_CONSISTENCY", "PHASE", "P05",
        "P05-005-R1 钉扎迁移版验证器复算 7 项——C7 function_master 比对基准由 db_metadata 构建时点"
        "输入钉扎迁移至 ART-P02-001 登记行（sha256+size 双断言），db_metadata 原钉扎保留为溯源 INFO "
        "非断言；C1 三类计数三方核对；C2 两分支字段级+集合完整性；C3 thunk 97 条+链尾一致；C4 业务 704 "
        "闭合；C5 模块双向覆盖；C6 路由 ELF 复算（5 itab 槽位地址==code_va+路径字面量+19 处指令字节）；"
        "C7 六 DB 文件+13 登记产物磁盘哈希==登记+ART-P02-001 双断言",
        "linux/python3 -I 独立复算 + --self-test（4 用例）",
        EXPECTED_BIN, "-", "7/7 PASS", "7/7 PASS", "PASS", "",
        "EV-P05-003", "ART-P05-013;ART-P05-014;ART-P05-001;ART-P05-010;ART-P02-001", T,
        "P05-005-R1 整改（用户决策的冻结验证器 C7 钉扎迁移）：P05-005 回填（a9f7f1b）把 function_master.csv "
        "从 845424d1… 变为 bcd03261…（ART-P02-001 v4 已同步），冻结验证器 C7 与 db_metadata "
        "input_pins.function_master_sha256（P05 构建时点快照，845424d1…，冻结 DB 文件未触碰）必然失配——"
        "迁移前在 a9f7f1b 实跑复现 C7 FAIL（C1–C6 PASS）；本次将比对基准迁移至 ART-P02-001 登记行"
        "（sha256+size 双断言，登记值 bcd03261…/12021188B），db_metadata 原钉扎保留为构建溯源并以 INFO "
        "输出（matches_current_master=false 如实记录，非断言）；C1–C6 与 C7 其余钉扎（6 DB 文件+13 登记"
        "产物）语义零变更；检查语义变化→按审核规则升版验证记录；--self-test 扩展第 4 负向用例（function_master "
        "与 ART-P02-001 登记行失配变异被拒），既有 3 用例保留全 PASS；冻结交付物文本零触碰"])
    assert_cols(new_vr, 16, "validation_results(new)")

    new_sh = [row[:] for row in sh]
    new_sh.append([
        SESSION, T[:10],
        "P05-005-R1 冻结验证器 C7 function_master 钉扎迁移（VAL-P05-009 7/7 PASS）",
        "P05", "", "",
        "P05-005-R1（用户决策的冻结后置变更处置）：P05-005 回填（a9f7f1b）把 function_master.csv 从 "
        "845424d1… 变为 bcd03261…（ART-P02-001 v4 已同步），冻结验证器 C7 与 db_metadata "
        "input_pins.function_master_sha256（P05 构建时点快照，冻结 DB 文件未触碰）必然失配——迁移前在 "
        "a9f7f1b 实跑复现 C7 FAIL（C1–C6 PASS）。本次将 C7 的 function_master 比对基准迁移至 ART-P02-001 "
        "登记行（sha256+file_size 双断言），db_metadata 原钉扎保留为构建溯源并以 INFO 输出（非断言，"
        "matches_current_master=false 如实记录）；C1–C6 与 C7 其余钉扎（6 DB 文件+13 登记产物）语义零变更；"
        "迁移后全量实跑 VAL-P05-009 7/7 PASS（检查语义变化→按审核规则升版验证记录，VAL-P05-008 标注 "
        "superseded 保留历史）；--self-test 四用例全 PASS（正对照/未解析重复+遗漏被拒/确定边重复+遗漏被拒/"
        "新增 function_master 与 ART-P02-001 登记行失配变异被拒）；ART-P05-013 v8/ART-P05-014 v3 重登记"
        "（磁盘实算）；036 快照 v35（530 行 0 drift，checked_on_disk=529，self_excluded=[ART-P06-036]）；"
        "VAL-P06-002 executed_at 跟随新快照；checkpoint/manifest/README 指针同步为 VAL-P05-009 口径；"
        "冻结交付物（analysis/modules/**、analysis/disassembly/db/**、function_master.csv 等）文本零触碰——"
        "其『当时为真』陈述由 living 文档（README/manifest/checkpoint/validation_results）承载当前指针",
        f"automation/validators/p05_validate_call_graph.py;"
        f"analysis/modules/p05_call_graph_validation.json(ART-P05-013 v8);"
        f"analysis/modules/p05_validator_selftest.json(ART-P05-014 v3);"
        f"tracking/csv/validation_results.csv(VAL-P05-009);tracking/csv/artifact_registry.csv;"
        f"automation/validators/p06_registry_validation.json(v35);"
        f"tracking/session/session_checkpoint.json;config/project_manifest.json;README.md;"
        f"automation/scripts/p05_005_r1_remediate.py",
        "0", "0", "",
        "tracking/session/session_checkpoint.json",
        NEXT_PLAN,
        "复现命令：python3 -I automation/validators/p05_validate_call_graph.py（应 7/7 PASS）；--self-test"
        "（应四用例全 PASS）；python3 -I automation/validators/p06_validate_registry.py（应 0 drift）；"
        "迁移前 C7 FAIL 复现与迁移理由见 validation_results VAL-P05-009 行 notes 与 manifest 迁移段落；"
        "本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log。登记口径说明：本任务按指令仅升版重登记 "
        "ART-P05-013/ART-P05-014 并重生成 036 v35，未新增登记行（整改脚本自身入提交但不登记，沿 P05 R 系列"
        "整改先例，如实披露）"])
    assert_cols(new_sh, 14, "session_history(new)")

    new_c = json.loads(json.dumps(c))
    new_c["last_session_id"] = SESSION
    new_c["last_completed_task_id"] = TASK
    new_c["frozen_baselines"]["p05_module_callchain"]["validation"] = VAL_NEW
    new_c["next_session_plan"] = NEXT_PLAN
    new_c["last_checkpoint_time"] = T
    new_c["notes"] = (c.get("notes", "") +
     f" P05-005-R1（{SESSION}，{T[:10]}）：冻结验证器 C7 function_master 钉扎迁移（用户决策，获准冻结后置"
     "变更的处置闭环）——P05-005 回填把 function_master.csv 从 845424d1… 变为 bcd03261…（ART-P02-001 v4），"
     "冻结验证器 C7 与 db_metadata input_pins.function_master_sha256（P05 构建时点快照，冻结 DB 文件未触碰）"
     "必然失配，迁移前 a9f7f1b 实跑复现 C7 FAIL；本次将比对基准迁移至 ART-P02-001 登记行（sha256+size 双断言），"
     "db_metadata 原钉扎保留为构建溯源 INFO（非断言）；C1–C6 与其余 C7 钉扎（6 DB 文件+13 登记产物）语义零变更；"
     "VAL-P05-009 7/7 PASS（VAL-P05-008 superseded 保留）；--self-test 四用例（新增登记行失配负向用例被拒）；"
     "ART-P05-013 v8/ART-P05-014 v3；036 v35。冻结交付物文本零触碰——其『当时为真』陈述由 living 文档"
     "（README/manifest/checkpoint/validation_results）承载当前指针。")

    new_m = json.loads(json.dumps(m))
    new_m["frozen_deliverables"]["p05_module_callchain"]["validation"] = VAL_NEW
    new_m["notes"] = (new_m.get("notes", "") +
     " P05-005-R1 (S-20261127-001, 2026-11-27): frozen-validator C7 function_master pin migrated "
     "per user decision - the disposition of the registered post-freeze side effect of P05-005. "
     "The backfill (a9f7f1b) changed function_master.csv to bcd03261.../12021188B (ART-P02-001 v4, "
     "synced at its registration), so the frozen validator's C7 assertion against db_metadata "
     "input_pins.function_master_sha256 (a P05 build-time snapshot, 845424d1..., inside the frozen "
     "DB, untouched) necessarily failed on re-run (FAIL reproduced at a9f7f1b before the migration; "
     "C1-C6 PASS). C7's function_master comparison basis is now the ART-P02-001 artifact_registry "
     "row (sha256 AND file_size asserted); the db_metadata pin is retained as build provenance and "
     "reported as INFO (matches_current_master=false recorded honestly), no longer an assertion. "
     "All other C7 pins (6 DB files + 13 registered artifacts) and C1-C6 check semantics unchanged; "
     "the check-semantics change bumps the validation record to VAL-P05-009 7/7 PASS (VAL-P05-008 "
     "superseded, retained). --self-test extended to four cases (new: function_master vs "
     "ART-P02-001 registry-row mismatch rejected). ART-P05-013 v8 / ART-P05-014 v3; 036 snapshot "
     "v35. Frozen deliverable texts (analysis/modules/, analysis/disassembly/db/) are "
     "byte-untouched: their true-at-the-time statements stand, and the current pointers live in "
     "the living documents (README/manifest/checkpoint/validation_results) - this choice is the "
     "user-selected disposition.")

    new_readme = rb
    new_readme = new_readme.replace(README_OLD_A.encode("utf-8"), README_NEW_A.encode("utf-8"))
    new_readme = new_readme.replace(README_OLD_B.encode("utf-8"), README_NEW_B.encode("utf-8"))
    assert new_readme != rb

    return {"ar": ar, "new_ar": new_ar, "byid": byid,
            "vr": vr, "new_vr": new_vr, "sh": sh, "new_sh": new_sh,
            "new_c": new_c, "new_m": new_m, "new_readme": new_readme}


def _overlay_test_tree(td):
    """Isolated-tree overlay for the drills: version-pinned txn/validator-035,
    this script (executed bytes == registered-by-commit bytes), the migrated
    validator, and its two output JSONs."""
    live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
    for rel, aid in OVERLAY_PINNED:
        row = live[aid]
        blob = open(os.path.join(ROOT, rel), "rb").read()
        if hashlib.sha256(blob).hexdigest() != row[9] or str(len(blob)) != row[8]:
            sys.exit(f"DRILL FAIL: version pinning: {rel} does not match registry row {aid}")
        dst = os.path.join(td, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        open(dst, "wb").write(blob)
    for rel in OVERLAY_LIVE + [SCRIPT_REL]:
        src = os.path.abspath(__file__) if rel == SCRIPT_REL else os.path.join(ROOT, rel)
        dst = os.path.join(td, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        open(dst, "wb").write(open(src, "rb").read())


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p05005r1refusal-")
    try:
        subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                       stdout=open(os.path.join(td, "base.tar"), "wb"))
        subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
        _overlay_test_tree(td)
        sentinel_path = os.path.join(td, VRREG)
        rows = list(csv.reader(open(sentinel_path, newline="", encoding="utf-8")))
        rows.append(["VAL-P05-009"] + ["sentinel"] * 15)  # well-formed 16-col row
        with open(sentinel_path, "w", newline="", encoding="utf-8") as f:
            csv.writer(f, lineterminator="\n").writerows(rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-TEST FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr, \
            f"REFUSAL-TEST FAIL: guard message missing (stderr={r.stderr[-400:]})"
        for x in TOUCHED:
            assert open(os.path.join(td, x), "rb").read() == pre[x], \
                f"REFUSAL-TEST FAIL: TOUCHED file modified: {x}"
        print("REFUSAL-TEST PASS: pre-existing VAL-P05-009 row -> ONE-SHOT GUARD refusal "
              "(non-zero exit), all TOUCHED files byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p05005r1rollback-")
    try:
        subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                       stdout=open(os.path.join(td, "base.tar"), "wb"))
        subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        base_counts = {x: len(base[x].splitlines()) for x in (REG, SHREG, VRREG)}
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
        for rel in TOUCHED:
            prod = open(os.path.join(ROOT, rel), "rb").read()
            test = open(os.path.join(td, rel), "rb").read()
            if rel == SNAP:
                pj, tj = json.loads(prod), json.loads(test)
                pj.pop("root_used", None)
                tj.pop("root_used", None)
                assert pj == tj, f"ROLLBACK-TEST FAIL: snapshot diff: {rel}"
                continue
            if rel == REG:
                ra = list(csv.reader(test.decode().splitlines()))
                rb_ = list(csv.reader(prod.decode().splitlines()))
                assert len(ra) == len(rb_), f"ROLLBACK-TEST FAIL: registry row count: {rel}"
                for i, (xa, xb) in enumerate(zip(ra, rb_)):
                    if xa == xb:
                        continue
                    assert xa[0] == ART_036 and xb[0] == ART_036, \
                        f"ROLLBACK-TEST FAIL: registry row {i} differs (id={xa[0]})"
                    assert len(xa) == len(xb) == 16
                    for j in range(16):
                        if j in (8, 9):
                            continue  # snapshot bytes carry root_used -> sha/size exempt
                        assert xa[j] == xb[j], \
                            f"ROLLBACK-TEST FAIL: registry {ART_036} row col{j}: {xa[j]!r} vs {xb[j]!r}"
                continue
            if test != prod:
                test2 = test.replace(td.encode(), ROOT.encode())
                assert test2 == prod, \
                    f"ROLLBACK-TEST FAIL: changeset differs from production: {rel}"
        print("ROLLBACK-TEST PASS: injected final-gate failure rolled back every TOUCHED file "
              "byte-identically (registry/validation_results/session_history/checkpoint/manifest/"
              "README/snapshot all restored) and preserved row counts; clean retry succeeded; "
              "changeset equal to the production tree (root_used normalization + 036 size/sha "
              "exemption only)")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def main():
    global ROOT, SESSION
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
        _bad15 = ["VAL-X"] + ["x"] * 14
        try:
            assert_cols([["h"] * 16, _bad15], 16, "selftest-negative-15col-validation")
            sys.exit("SELF-TEST FAIL: 15-column validation_results row accepted")
        except SystemExit as e:
            if "col mismatch" not in str(e):
                raise
        try:
            assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-positive-16col")
            assert_cols([["h"] * 14, ["ok"] * 14], 14, "selftest-positive-14col")
            assert_cols([["h"] * 13, ["ok"] * 13], 13, "selftest-positive-13col")
            assert_cols([["h"] * 17, ["ok"] * 17], 17, "selftest-positive-17col")
        except SystemExit as e:
            sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
        print("SELF-TEST PASS: production assert_cols rejects 9-col issue, 13-col session and "
              "15-col validation_results rows, accepts well-formed rows")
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
        sys.exit("usage: p05_005_r1_remediate.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert T.endswith("Z") and len(T) == 20, T
    SESSION = derive_session(T)
    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    if "--test-rollback" in args:
        run_test_rollback(T)
        return
    inject_gate = "--inject-final-gate" in args

    # ---- ONE-SHOT pre-flight guard + anchor checks + read-only build ----
    built = preflight(T)

    # ============ Transaction: writes + gates inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    created = []
    try:
        # ---- Phase 2: README + tentative registry (013 v8 / 014 v3) + snapshot gate ----
        p06_txn.atomic_write(f"{ROOT}/{README}", built["new_readme"])
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(built["new_ar"]))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(tentative)")
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, FINAL_ROWS, T)

        # ---- Phase 3: remaining tracking files ----
        p06_txn.atomic_write(f"{ROOT}/{VRREG}", p06_txn.rows_to_bytes(built["new_vr"]))
        assert_cols(read_csv(f"{ROOT}/{VRREG}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{SHREG}", p06_txn.rows_to_bytes(built["new_sh"]))
        assert_cols(read_csv(f"{ROOT}/{SHREG}"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/{CKPT}",
                             json.dumps(built["new_c"], ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/{MANIFEST}",
                             json.dumps(built["new_m"], ensure_ascii=False, indent=2).encode("utf-8") + b"\n")

        r = built["new_ar"][built["byid"][ART_036]]
        assert r[10] == "34", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "35"
        r[11] = T
        r[12] = SESSION
        r[13] = DESC_036
        r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(built["new_ar"]))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate_rc = 1  # test-only injection (R15 discipline: identical production code
        if not inject_gate:  # path; failure injected after all real-shaped writes)
            gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                                  capture_output=True, text=True)
            gate_rc = gate.returncode
            if gate_rc != 0:
                import tempfile
                _dbg = os.path.join(tempfile.mkdtemp(prefix="p05005r1gate-"), "gate.json")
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
        for p in created:  # only files this run created (none here; defensive)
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
    print(f"OK P05-005-R1 records written with anchor {T} (session {SESSION}; "
          f"ART-P05-013 v8 / ART-P05-014 v3; snapshot v35 @ {FINAL_ROWS} rows)")


if __name__ == "__main__":
    main()
