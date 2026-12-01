#!/usr/bin/env python3
"""P07-B21-R1 supplemental registration (same-session backfill, the p06_b20_r1
precedent): after the team-lead's responsibility reconciliation (message
crossing resolved), the B21 responsibility list gains ONE item — the
batch_tasks and project_tasks tables each get their P07-B21 row (the B20 row
shape: module list / evidence_driven_r02_r06 strategy / 37 rows / inputs =
reconstruction deliverables + the six modules' P06 deliverables / outputs =
source + source_mapping / acceptance = this batch's --verify + external
review).

Why a NEW remediation script: the B21 production carrier
automation/scripts/p07_b21_register.py is registered at ART-P07-0014 with a
reg==disk sha pin (its own one-shot discipline). Editing its bytes would
break the pin; the established post-registration convention (p06_b20_r1/
r2/r3_register.py lineage) is a NEW self-registering REMEDIATION_SCRIPT that
performs the supplementary writes in one transaction.

This script performs EXACTLY the supplemental writes and nothing else:
  - batch_tasks: append the P07-B21 row (16 columns, B20 row shape; the
    started/completed facts are the PRODUCTION anchor 2026-12-01T04:28:43Z —
    the batch registration itself ran then — while this row is created by
    this R1 run at the R1 anchor);
  - project_tasks: append the P07-B21 row (15 columns, B20 row shape);
  - session_history: the S-20261201-008 row's notes column (col 13) gains an
    appended erratum clarifying that the production round's 「两表零触碰」
    statement (work_completed, col 6, UNTOUCHED) was scoped to the production
    run — history is clarified by append, never rewritten;
  - registry: self-registration ART-P07-0015 (REMEDIATION_SCRIPT, reg==disk);
    registry grows 3910 -> 3911; ART-P06-036 snapshot row v62 -> v63 (3911
    rows PASS 0 drift, snapshot_gate full-field validated); VAL-P06-002
    executed_at follows v63 (v62/v61 history markers kept);
  - checkpoint: last_checkpoint_time = the R1 anchor; notes gain an appended
    R1 paragraph (last_session_id stays S-20261201-008 — same session);
  - manifest: notes gain an appended English R1 paragraph.

Explicitly NOT done here (all zero-touch asserted): the 13 reconstruction
deliverables, function_progress / module_tasks / evidence_registry /
issue_tracker (103 rows, 061 gate intact), ART-P07-0001..0014 rows and the
B21 carrier script bytes, the analysis plane, any census. The reconstruction
carrier is RE-VERIFIED by driving the B21 module's own checks via importlib
(the b20-r1 precedent): reconstruction_findings() (three-way + TODO
five-element + header coverage + gofmt + go.mod cross-check) must be empty
on the live delivered plane.

Discipline (B20-R1..R3 lineage, proportionate): ONE-SHOT guard over the
record classes + preconditions (checkpoint at the post-B21 state:
last_session_id=S-20261201-008 with the B21 notes marker, current_phase=
P07_IN_PROGRESS, current_batch_id=P07-B21, next_session_plan == the B21
plan; registry 3910 rows tail ART-P07-0014 v1 with reg==disk against the
executed B21 bytes; 036 v62 pinning the on-disk snapshot (3910 rows PASS 0
drift, executed_at == the production anchor 2026-12-01T04:28:43Z ==
036 created_at); ART-P02-002 v26 pinning function_progress; VR VAL-P06-002
executed_at == the production anchor with the v62(B21) marker and WITHOUT
the v63 marker, VAL-P03-002 at the single 2026-11-30T04:35:34Z PASS state;
batch_tasks 20 rows WITHOUT a P07-B21 row, project_tasks 106 rows WITHOUT a
P07-B21 row; issue_tracker 103 rows tail ISSUE-P06-061; evidence_registry
788 rows tail EV-P06-752; the S-20261201-008 session row exactly once with
the production 「两表零触碰」 phrase present in work_completed and no R1
erratum in notes yet; bare validator 0 drift); one transactional envelope
(snapshot gate INSIDE; final gate the sole success confirmation INSIDE;
BaseException rollback restores pre-run bytes; zero-touch byte-identity
asserted); --test-refusal (pre-seeded P07-B21 batch row / pre-registered
ART-P07-0015 -> ONE-SHOT GUARD) / --test-rollback (drill tree = git archive
f899080 + the LIVE tracking plane copied byte-identically (the committed
tree predates the uncommitted B21 production state) + version-pinned shared
scripts + the B21 carrier + THIS script + the 13 deliverables; injected
final-gate failure rolls back byte-identically; the clean round ends with
the drill tree's own --verify PASSING; changeset byte-equal to the
production tree once R1 has run, two-tree determinism before) / --self-test
(assert_cols negative+positive, the batch/project_tasks builders on
synthetic tables with pre-existing-row negatives, the session erratum
builder (notes appended, work_completed untouched), the importlib-driven
B21 delivered-plane check, sec.12 boundary positives/negatives with zero
hits on the real scope and runtime-assembled bodies caught) /
--test-no-post-envelope-exit; all record timestamps == the R1 anchor
(argv[1], date -u).

Usage: p07_b21_r1_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-no-post-envelope-exit |
            --test-refusal | --test-rollback | --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, re, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261201-008"          # same session as the B21 production round
BATCH = "P07-B21"
TASK = "P07-B21"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
FP = "tracking/csv/function_progress.csv"
MT = "tracking/csv/module_tasks.csv"
BT = "tracking/csv/batch_tasks.csv"
PT = "tracking/csv/project_tasks.csv"
SH = "tracking/csv/session_history.csv"
VR = "tracking/csv/validation_results.csv"
IT = "tracking/csv/issue_tracker.csv"
EVREG = "tracking/csv/evidence_registry.csv"
CK = "tracking/session/session_checkpoint.json"
MF = "config/project_manifest.json"

B21_SCRIPT = "automation/scripts/p07_b21_register.py"
B21_SELF_ART = "ART-P07-0014"
SELF_ART = "ART-P07-0015"
SCRIPT_REL = "automation/scripts/p07_b21_r1_register.py"

PROD_ANCHOR = "2026-12-01T04:28:43Z"  # the B21 production anchor (036 v62)
SNAP_VER_PREV = "62"
SNAP_VER_NEW = "63"
REG_ROWS_PRE = 3910
REG_TAIL_PREV = B21_SELF_ART
FINAL_ROWS = 3911  # 3910 + this script's self row
BT_ROWS_PRE = 20
PT_ROWS_PRE = 106
IT_ROWS_PRE = 103
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
FP_VER = "26"  # function_progress is NOT modified by R1 — v26 stays
SNAP63_DESC = ("VAL-P06-002 验证记录（v63：P07-B21-R1 补录后最终文件集重生成，行数=提交树"
               "登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；"
               "语义沿革见 035 v3 描述与 ISSUE-P06-014）")
VAL002 = "VAL-P06-002"
VR_KEEP_TS = "2026-11-30T04:35:34Z"
VAL002_FOLLOW_R1 = "；executed_at 跟随 v63 快照（P07-B21-R1）"
VAL002_FOLLOW_B21 = "；executed_at 跟随 v62 快照（P07-B21）"
SH_ERRATUM_MARK = "【R1 补录勘误"
SH_PROD_PHRASE = "两表零触碰"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"

B21 = None  # the importlib-loaded B21 module (set by _load_b21())


def _load_b21():
    """Load the registered B21 carrier module via importlib (the b20-r1
    precedent of driving the remediated carrier's own checks) and point its
    ROOT at this run's ROOT."""
    import importlib.util
    p = f"{ROOT}/{B21_SCRIPT}"
    spec = importlib.util.spec_from_file_location("p07_b21_register", p)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    mod.ROOT = ROOT
    return mod


def sha256(path):
    return hashlib.sha256(open(path, "rb").read()).hexdigest()


def read_csv(p):
    return list(csv.reader(open(p, newline="", encoding="utf-8")))


def assert_cols(rows, n, name):
    bad = [i for i, r in enumerate(rows) if len(r) != n]
    if bad:
        sys.exit(f"FATAL: {name} col mismatch: {bad[:5]}")


def iso_ok(t):
    return t.endswith("Z") and len(t) == 20


# ------------------------------- sec.12 guards -------------------------------

CRED_RE = re.compile(r"sk-[A-Za-z0-9_-]{6,}")
CRED_PREFIX_RE = re.compile(r"(?i)\b(?:ak|sk)_[A-Za-z0-9]{12,}")
CRED_DATASET_RE = re.compile(r"(?i)\bdataset-[A-Za-z0-9][A-Za-z0-9_-]{11,}")
CRED_RUN_RE = re.compile(r"[A-Za-z0-9]{24,}")
LOWERCASE_HEX_RE = re.compile(r"[0-9a-f]+")


def cred_shape_hits(text, extra_exclude=()):
    """The B19-R1 rectified credential-shape scanner (inherited caliber)."""
    import fnmatch
    out = []
    for m in CRED_PREFIX_RE.finditer(text):
        out.append(m.group(0))
    for m in CRED_DATASET_RE.finditer(text):
        out.append(m.group(0))
    for m in CRED_RUN_RE.finditer(text):
        v = m.group(0)
        if v in extra_exclude or v in CRED_ALLOWLIST():
            continue
        if any(v in h for h in out):
            continue
        has_d = any(ch.isdigit() for ch in v)
        has_u = any(ch.isupper() for ch in v)
        if has_d and has_u and any(ch.islower() for ch in v):
            out.append(v)                                    # (b3)
        elif has_d and not has_u \
                and not LOWERCASE_HEX_RE.fullmatch(v):
            out.append(v)                                    # (b4)
    return out


def CRED_ALLOWLIST():
    if B21 is not None:
        return B21.CRED_ALLOWLIST_EXACT
    return {}


def scan_cred_fields(row, tag):
    for j, v in enumerate(row):
        if CRED_RE.search(v):
            sys.exit(f"FATAL: {tag} col {j}: credential-body pattern present "
                     "(AGENTS §12 — value must never be reproduced)")
        tb = cred_shape_hits(v)
        if tb:
            sys.exit(f"FATAL: {tag} col {j}: token-shaped body present "
                     f"(len {len(tb[0])}, AGENTS §12)")


DELIVERABLES = None  # set from the B21 module once loaded


def scan_writing_plane(tag):
    """AGENTS sec.12 guard: THIS script's source + the B21 carrier source +
    all 13 reconstruction deliverables."""
    global DELIVERABLES
    if DELIVERABLES is None:
        DELIVERABLES = B21.DELIVERABLES
    files = [os.path.abspath(__file__), f"{ROOT}/{B21_SCRIPT}"] \
        + [f"{ROOT}/{p}" for p in DELIVERABLES]
    assert len(files) == 15, len(files)
    for p in files:
        text = open(p, encoding="utf-8", errors="replace").read()
        if CRED_RE.search(text):
            sys.exit(f"FATAL: {tag}: sk- credential body present in {p} "
                     "(AGENTS §12)")
        tb = cred_shape_hits(text, extra_exclude=(B21.BASE_COMMIT,))
        if tb:
            sys.exit(f"FATAL: {tag}: {len(tb)} credential-shaped body(ies) "
                     f"in {p} (first len {len(tb[0])}, AGENTS §12)")


# ------------------------------ record builders ------------------------------

def _all_fids():
    mods = B21.load_module_mappings()
    return ";".join(m["function_id"] for mid in B21.MOD_OF
                    for m in mods[mid]["mappings"])


B21_INPUTS = ("analysis/function_reports/FUNC-0x8c0640..FUNC-0xd1cd40"
              "(P06-B14/B18/B20 六模块交付件);ghidra_proj/tpg_app.gpr;"
              "analysis/disassembly/db(ART-P04-009);"
              "tracking/csv/function_master.csv(ART-P02-001);"
              "tracking/csv/dependency_master.csv;reconstruction/go.mod;"
              "reconstruction/app(六模块 6 源码+6 映射)")
B21_OUTPUTS = ("reconstruction/app/configs/configs.go;"
               "reconstruction/app/internal/pkg/cache/redis.go;"
               "reconstruction/app/internal/pkg/config/config.go;"
               "reconstruction/app/internal/pkg/util/common.go;"
               "reconstruction/app/internal/web/code/code.go;"
               "reconstruction/app/internal/web/service/audio_service/entity/"
               "param.go;reconstruction/app/*/source_mapping.json(6);"
               f"{B21_SCRIPT}(ART-P07-0014);ART-P07-0001..0014;"
               "tracking/csv/function_progress.csv(37 行)")
B21_ACCEPTANCE = ("三方一致 37/37（mapping.file 存在+symbol 按形态解析+映射 r_state"
                  "==function_progress 列，R06 短形归一；FUNC-0xd1cd40 GENERATED 按"
                  "注册豁免保持 R01）；函数头四要素 36/36；TODO_RECONSTRUCTION 五要素"
                  "格式（恰 1 处=受控访问器 configs.GetConfig()）；gofmt -l 零输出；"
                  "go.mod↔dependency_master 8/8；§12 扫描 14 文件零命中；本批 "
                  "--verify PASS（已兑现，锚点 " + PROD_ANCHOR + "）；外部复审"
                  "（P07-B21 待外审）")


def build_bt_row():
    """The P07-B21 batch_tasks row (16 columns, the B20 row shape)."""
    return [BATCH, B21.MOD_LIST,
            "P07-B21 基础层重建批：6 模块 37 行（36 业务 R02..R06+1 GENERATED "
            "不重建）Go 源码重建（configs/cache/config/util/code/"
            "audio_service_entity）",
            "evidence_driven_r02_r06", _all_fids(), "37",
            "MIXED(36 业务 R06_IMPLEMENTED+1 GENERATED type:.eq 保持 R01"
            "（MOD-022 先例）；占位 0；TODO_RECONSTRUCTION 五要素 ×1=受控访问器 "
            "configs.GetConfig()；编译 R07 留 P09)",
            "P06-B14;P06-B18;P06-B20", "1", "1", "COMPLETED", SESSION,
            B21_INPUTS, B21_OUTPUTS, B21_ACCEPTANCE,
            "①基础层先行沿 S-20261201-007 用户授权三项裁决（范围=37 行=36 业务+1 "
            "GENERATED；深度=R02..R06 每函数源码实现；占位纪律=证据驱动受控占位）；"
            "②登记载体=" + B21_SCRIPT + "（ART-P07-0014，生产锚点 " + PROD_ANCHOR +
            "，ART-P07-0001..0014+036 v62）；本行由 R1 补录（同会话职责调和，"
            "载体 p07_b21_r1_register.py 自登记 ART-P07-0015，见 session_history "
            "S-20261201-008 notes 勘误段）；③module_tasks 六行 IN_PROGRESS 待 "
            "P07 复审（MOD-001 P06 COMPLETED→重建复审重开）；④R07 编译属 P09"
            "（本批未跑 go build/go mod download，go.sum 留 P09 生成）"]


def build_pt_row():
    """The P07-B21 project_tasks row (15 columns, the B20 row shape;
    started/completed = the PRODUCTION anchor — the batch registration itself
    ran then; the row is created by this R1 run)."""
    return [TASK, "P07",
            "P07-B21 基础层重建批：6 模块 37 行（36 业务 R02..R06+1 GENERATED "
            "不重建）源码重建与登记（configs/cache/config/util/code/"
            "audio_service_entity）",
            "P07 启动授权（S-20261201-007 用户授权+三项初始裁决：基础层先行/"
            "R02..R06 实现深度/证据驱动受控占位）后首批：reconstruction/ 独立 Go "
            "工程（module app/go 1.21.5/8 requires 全录 dependency_master）6 源码"
            "+6 映射登记落盘，36 业务函数 R01→R06_IMPLEMENTED（analysis_status "
            "不动=§7 双轨铁律），占位 0，编译 R07 留 P09",
            "P06-B20-R3", "", "COMPLETED", "AI", BATCH,
            B21_INPUTS, B21_OUTPUTS, B21_ACCEPTANCE,
            PROD_ANCHOR, PROD_ANCHOR,
            "①本行由 " + SCRIPT_REL + " 补录（同会话职责调和：B21 生产载体 "
            + B21_SCRIPT + " 已钉扎 " + B21_SELF_ART + " 不可改，沿 b20_r1 惯例"
            "新开 REMEDIATION_SCRIPT 自登记 " + SELF_ART + "）；②生产轮完成于 " +
            PROD_ANCHOR + "（ART-P07-0001..0014+036 v62）；R1 补录本行+batch_tasks "
            "P07-B21 行+快照 v63+VAL-P06-002 跟随 v63+S-20261201-008 session 行 "
            "notes 勘误段；③模块复审状态见 module_tasks（6 行 IN_PROGRESS 待 P07 "
            "复审）；④无新增 issue（issue_tracker 103 行零触碰）"]


SH_ERRATUM = ("；【R1 补录勘误（同会话职责调和）】本行 work_completed 前文「batch_tasks/"
              "project_tasks 行……两表零触碰」系生产轮范围口径；主会话职责调和后由 "
              + SCRIPT_REL + " 补录 batch_tasks+project_tasks 各一行 P07-B21（B20 行"
              "形态/evidence_driven_r02_r06/37 行），自登记 " + SELF_ART +
              "，快照 v62→v63；其余记录不变")


def build_sh_notes(notes_now):
    return notes_now + SH_ERRATUM


CK_R1_NOTE = (" P07-B21-R1（S-20261201-008 同会话补录，锚点 {T}）：主会话职责调和后补录 "
              "batch_tasks+project_tasks 各一行 P07-B21（沿 B20 行形态/策略 "
              "evidence_driven_r02_r06/37 行/输入=reconstruction 产物+六模块 P06 交付件/"
              "验收=本批 --verify+外审）；载体=p07_b21_r1_register.py（ART-P07-0015 自"
              "登记，B21 生产载体 ART-P07-0014 字节钉扎不动）；快照 v62→v63；VAL-P06-002 "
              "跟随 v63；S-20261201-008 session 行 notes 追加勘误段（生产轮「两表零触碰」"
              "系当时范围口径）；其余登记面（ART-P07-0001..0014/function_progress/"
              "module_tasks/issue_tracker/evidence_registry/13 交付件）零触碰。")


def build_ck(new_c, T):
    new_c["last_checkpoint_time"] = T
    new_c["notes"] = new_c.get("notes", "") + CK_R1_NOTE.replace("{T}", T)
    return new_c


MF_R1_NOTE = (" P07-B21-R1 ({SESSION}, same-session supplemental registration, "
              "anchor {T}): after the team-lead's responsibility reconciliation "
              "(message crossing resolved), batch_tasks and project_tasks each "
              "gained their P07-B21 row (the B20 row shape: module list / "
              "evidence_driven_r02_r06 strategy / 37 rows / inputs = "
              "reconstruction deliverables + the six modules' P06 deliverables "
              "/ outputs = source + source_mapping / acceptance = this batch's "
              "--verify + external review), appended by " + SCRIPT_REL + " "
              "(self-registered as " + SELF_ART + "; the B21 production carrier "
              + B21_SCRIPT + " stays byte-pinned at " + B21_SELF_ART + ", "
              "untouched). Snapshot v62 -> v63 (3911 rows PASS 0 drift); "
              "VAL-P06-002 follows v63; the S-20261201-008 session row carries "
              "an appended erratum clarifying that its production-round "
              "zero-touch statement about the two tables was scoped to the "
              "production run (the historical text is never rewritten). "
              "Everything else (ART-P07-0001..0014, function_progress, "
              "module_tasks, issue_tracker, evidence_registry, the 13 "
              "reconstruction deliverables) untouched. P07-B21 awaits external "
              "review.")


def build_mf(new_m, T):
    new_m["notes"] = new_m.get("notes", "") + \
        MF_R1_NOTE.replace("{SESSION}", SESSION).replace("{T}", T)
    return new_m


# ------------------------------ overlay + drills -----------------------------

OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
# the committed tree (f899080) PREDATES the uncommitted B21 production state,
# so the drill tree overlays the LIVE tracking plane byte-identically
OVERLAY_TRACKING = [REG, SNAP, VR, SH, IT, CK, MF, EVREG, BT, PT, FP, MT]
TOUCHED = [REG, SNAP, VR, SH, BT, PT, CK, MF]
ZERO_TOUCH = [IT, EVREG, B21_SCRIPT]


def _overlay_test_tree(td):
    """Drill tree = git archive BASE_COMMIT + the LIVE tracking plane +
    version-pinned shared scripts + the B21 carrier + THIS script + the 13
    reconstruction deliverables (all copied pristine from disk)."""
    subprocess.run(["git", "archive", B21.BASE_COMMIT], cwd=ROOT, check=True,
                   stdout=open(os.path.join(td, "base.tar"), "wb"))
    subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
    os.remove(os.path.join(td, "base.tar"))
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
    for rel in OVERLAY_TRACKING + [B21_SCRIPT] + B21.DELIVERABLES:
        src = os.path.join(ROOT, rel)
        if not os.path.exists(src):
            sys.exit(f"ROLLBACK-TEST FAIL: overlay source missing: {rel}")
        dst = os.path.join(td, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        open(dst, "wb").write(open(src, "rb").read())
    # the B21 carrier must overlay byte-identically to its registry pin
    blob = open(os.path.join(ROOT, B21_SCRIPT), "rb").read()
    if hashlib.sha256(blob).hexdigest() != live[B21_SELF_ART][9] \
            or str(len(blob)) != live[B21_SELF_ART][8]:
        sys.exit(f"ROLLBACK-TEST FAIL: B21 carrier bytes drifted from "
                 f"{B21_SELF_ART} (reg==disk)")
    blob = open(os.path.abspath(__file__), "rb").read()
    row = live.get(SELF_ART)
    if row is not None and (hashlib.sha256(blob).hexdigest() != row[9]
                            or str(len(blob)) != row[8]):
        sys.exit(f"ROLLBACK-TEST FAIL: script overlay does not match its registry "
                 f"row {SELF_ART} (sha256/size) — the executed bytes and the "
                 f"registered bytes must be identical")
    dst = os.path.join(td, SCRIPT_REL)
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    open(dst, "wb").write(blob)


def _assert_untouched(td, pre):
    for x in TOUCHED + ZERO_TOUCH + B21.DELIVERABLES:
        now = open(os.path.join(td, x), "rb").read()
        assert now == pre[x], f"TOUCHED/ZERO-TOUCH file modified: {x}"


def _norm_tree_bytes(blob, tree):
    return blob.replace(tree.encode(), b"<TREE>")


def _registry_diff_ok(test_blob, prod_blob, tree=None):
    """Registry comparison between two trees: identical except the ART-P06-036
    row's size/sha columns (the snapshot JSON pins the tree root path via
    root_used, so its bytes — and therefore the 036 row's size/sha — differ
    legitimately between trees)."""
    if tree is not None:
        test_blob = test_blob.replace(tree.encode(), ROOT.encode())
    ra = list(csv.reader(test_blob.decode().splitlines()))
    rb = list(csv.reader(prod_blob.decode().splitlines()))
    assert len(ra) == len(rb), "ROLLBACK-TEST FAIL: registry row count"
    for i, (xa, xb) in enumerate(zip(ra, rb)):
        if xa == xb:
            continue
        assert xa[0] == SNAP_ROW and xb[0] == SNAP_ROW, \
            f"ROLLBACK-TEST FAIL: registry row {i} differs (id={xa[0]})"
        assert len(xa) == len(xb) == 16
        for j in range(16):
            if j in (8, 9):
                continue
            assert xa[j] == xb[j], \
                f"ROLLBACK-TEST FAIL: registry {SNAP_ROW} row col{j}: " \
                f"{xa[j]!r} vs {xb[j]!r}"


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p07b21r1refusal-")
    try:
        # scenario a: the P07-B21 batch_tasks row already present
        _overlay_test_tree(td)
        btp = os.path.join(td, BT)
        rows = read_csv(btp)
        rows.append([BATCH] + ["seed"] * 15)
        with open(btp, "w", newline="", encoding="utf-8") as f:
            csv.writer(f, lineterminator="\n").writerows(rows)
        pre = {x: open(os.path.join(td, x), "rb").read()
               for x in TOUCHED + ZERO_TOUCH + B21.DELIVERABLES}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-a FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr and "batch_tasks" in r.stderr, \
            f"REFUSAL-a FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario b: the P07-B21 project_tasks row already present
        _overlay_test_tree(td)
        ptp = os.path.join(td, PT)
        rows = read_csv(ptp)
        rows.append([TASK] + ["seed"] * 14)
        with open(ptp, "w", newline="", encoding="utf-8") as f:
            csv.writer(f, lineterminator="\n").writerows(rows)
        pre = {x: open(os.path.join(td, x), "rb").read()
               for x in TOUCHED + ZERO_TOUCH + B21.DELIVERABLES}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-b FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr and "project_tasks" in r.stderr, \
            f"REFUSAL-b FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario c: ART-P07-0015 already registered
        _overlay_test_tree(td)
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        blob = open(os.path.abspath(__file__), "rb").read()
        rows.append([SELF_ART, TASK, BATCH, "", "", "REMEDIATION_SCRIPT",
                     SCRIPT_REL, "PYTHON", str(len(blob)),
                     hashlib.sha256(blob).hexdigest(), "1", T, SESSION,
                     "seed", "VERIFIED", ""])
        with open(regp, "w", newline="", encoding="utf-8") as f:
            csv.writer(f, lineterminator="\n").writerows(rows)
        pre = {x: open(os.path.join(td, x), "rb").read()
               for x in TOUCHED + ZERO_TOUCH + B21.DELIVERABLES}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-c FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr and SELF_ART in r.stderr, \
            f"REFUSAL-c FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        print("REFUSAL-TEST PASS: pre-seeded P07-B21 batch_tasks row -> ONE-SHOT "
              "GUARD refusal; pre-seeded P07-B21 project_tasks row -> ONE-SHOT "
              f"GUARD refusal; pre-registered {SELF_ART} row -> ONE-SHOT GUARD "
              "refusal; all three runs left every TOUCHED/ZERO-TOUCH/deliverable "
              "file byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p07b21r1rollback-a-")
    td_b = None
    try:
        live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
        row = live.get(SELF_ART)
        prod_ran = (row is not None
                    and hashlib.sha256(open(os.path.abspath(__file__), "rb").read())
                    .hexdigest() == row[9])
        if not prod_ran:
            td_b = tempfile.mkdtemp(prefix="p07b21r1rollback-b-")
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read()
                for x in TOUCHED + ZERO_TOUCH + B21.DELIVERABLES}
        base_counts = {x: len(base[x].splitlines()) for x in TOUCHED + ZERO_TOUCH}
        # round 1: injected final-gate failure -> byte-level rollback
        r1 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td, "--inject-final-gate"],
                            capture_output=True, text=True, cwd=td)
        assert r1.returncode != 0, "ROLLBACK-TEST FAIL: injected run exited 0"
        _assert_untouched(td, base)
        for x, n in base_counts.items():
            assert len(open(os.path.join(td, x), "rb").read().splitlines()) == n, \
                f"ROLLBACK-TEST FAIL: row count changed: {x}"
        # round 2: clean retry -> success; then the tree's own --verify must
        # PASS (this R1 registration is its own terminal state)
        r2 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td], capture_output=True, text=True, cwd=td)
        assert r2.returncode == 0, f"ROLLBACK-TEST FAIL: retry failed: {r2.stderr[-600:]}"
        rv = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL),
                             "--root", td, "--verify"],
                            capture_output=True, text=True, cwd=td)
        _vout = rv.stdout + rv.stderr
        assert rv.returncode == 0 and "R1 VERIFY PASS" in _vout, \
            ("ROLLBACK-TEST FAIL: in-tree --verify did not pass at the clean R1 "
             f"post-state: {_vout[-800:]}")
        if prod_ran:
            for rel in TOUCHED + ZERO_TOUCH + B21.DELIVERABLES:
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
                    _registry_diff_ok(test, prod, tree=td)
                    continue
                if test != prod:
                    test2 = test.replace(td.encode(), ROOT.encode())
                    assert test2 == prod, \
                        f"ROLLBACK-TEST FAIL: changeset differs from production: {rel}"
        else:
            _overlay_test_tree(td_b)
            r2b = subprocess.run([sys.executable, "-I", os.path.join(td_b, SCRIPT_REL),
                                  T, "--root", td_b], capture_output=True, text=True,
                                 cwd=td_b)
            assert r2b.returncode == 0, \
                f"ROLLBACK-TEST FAIL: determinism tree run failed: {r2b.stderr[-600:]}"
            rvb = subprocess.run([sys.executable, "-I", os.path.join(td_b, SCRIPT_REL),
                                  "--root", td_b, "--verify"],
                                 capture_output=True, text=True, cwd=td_b)
            _vbout = rvb.stdout + rvb.stderr
            assert rvb.returncode == 0 and "R1 VERIFY PASS" in _vbout, \
                "ROLLBACK-TEST FAIL: determinism-tree in-tree --verify did not pass"
            for rel in TOUCHED + ZERO_TOUCH + B21.DELIVERABLES:
                ta = open(os.path.join(td, rel), "rb").read()
                tb = open(os.path.join(td_b, rel), "rb").read()
                if rel == SNAP:
                    aj = json.loads(ta)
                    bj = json.loads(tb)
                    aj.pop("root_used", None)
                    bj.pop("root_used", None)
                    assert aj == bj, f"ROLLBACK-TEST FAIL: snapshot determinism diff: {rel}"
                    continue
                if rel == REG:
                    _registry_diff_ok(_norm_tree_bytes(ta, td),
                                      _norm_tree_bytes(tb, td_b))
                    continue
                assert _norm_tree_bytes(ta, td) == _norm_tree_bytes(tb, td_b), \
                    f"ROLLBACK-TEST FAIL: changeset determinism diff: {rel}"
        # round 3: one-shot guard rerun refusal
        r3 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td], capture_output=True, text=True, cwd=td)
        assert r3.returncode != 0, "RERUN-TEST FAIL: rerun exited 0"
        assert "ONE-SHOT GUARD" in r3.stderr, \
            f"RERUN-TEST FAIL: guard message missing ({r3.stderr[-400:]})"
        if prod_ran:
            print("ROLLBACK-TEST PASS: injected final-gate failure rolled back every "
                  "TOUCHED/ZERO-TOUCH/deliverable file byte-identically and preserved "
                  "row counts; clean retry succeeded and the tree's own --verify "
                  "PASSED; changeset byte-equal to the production tree (root_used/"
                  "path normalization only); third run refused by the one-shot guard")
        else:
            print("ROLLBACK-TEST PASS (PRE-PRODUCTION MODE): injected final-gate failure "
                  "rolled back every TOUCHED/ZERO-TOUCH/deliverable file byte-identically "
                  "and preserved row counts; clean runs succeeded in two independent drill "
                  "trees with byte-identical changesets and the in-tree --verify PASSED "
                  "in BOTH trees (determinism proxy — production-tree equality deferred "
                  "until the R1 registration); third run refused by the one-shot guard")
    finally:
        shutil.rmtree(td, ignore_errors=True)
        if td_b is not None:
            shutil.rmtree(td_b, ignore_errors=True)


# --------------------------------- self-test --------------------------------

def run_self_test():
    global ROOT
    _bad16 = ["x"] * 15  # 16 columns (batch_tasks rows need 16)
    try:
        assert_cols([["h"] * 16, _bad16], 16, "selftest-negative-15col-bt")
        sys.exit("SELF-TEST FAIL: 15-column batch_tasks row accepted")
    except SystemExit as e:
        if "col mismatch" not in str(e):
            raise
    _bad15 = ["x"] * 14  # 15 columns (project_tasks rows need 15)
    try:
        assert_cols([["h"] * 15, _bad15], 15, "selftest-negative-14col-pt")
        sys.exit("SELF-TEST FAIL: 14-column project_tasks row accepted")
    except SystemExit as e:
        if "col mismatch" not in str(e):
            raise
    try:
        assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-positive-16col")
        assert_cols([["h"] * 15, ["ok"] * 15], 15, "selftest-positive-15col")
    except SystemExit as e:
        sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
    # importlib-driven B21 carrier: the delivered plane must be clean live
    global B21
    B21 = _load_b21()
    global DELIVERABLES
    DELIVERABLES = B21.DELIVERABLES
    assert len(B21.MODULES) == 6 and sum(m[6] for m in B21.MODULES) == 36
    assert B21.reconstruction_findings(reg_byid=None) == [], \
        "SELF-TEST FAIL: live delivered-plane findings via the B21 module"
    # batch_tasks builder: the real row passes the column+content assertions;
    # a pre-existing P07-B21 row is the one-shot refusal class (asserted in
    # --test-refusal); here assert the built row's shape and §12 scan
    _bt_row = build_bt_row()
    assert len(_bt_row) == 16 and _bt_row[0] == BATCH \
        and _bt_row[1] == B21.MOD_LIST and _bt_row[3] == "evidence_driven_r02_r06" \
        and _bt_row[5] == "37" and len(_bt_row[4].split(";")) == 37 \
        and _bt_row[10] == "COMPLETED" and _bt_row[11] == SESSION \
        and "P06-B14;P06-B18;P06-B20" in _bt_row[7] and _bt_row[14] and _bt_row[15]
    scan_cred_fields(_bt_row, "SELFTEST-bt")
    _pt_row = build_pt_row()
    assert len(_pt_row) == 15 and _pt_row[0] == TASK and _pt_row[1] == "P07" \
        and _pt_row[6] == "COMPLETED" and _pt_row[7] == "AI" \
        and _pt_row[8] == BATCH and _pt_row[12] == PROD_ANCHOR \
        and _pt_row[13] == PROD_ANCHOR and _pt_row[14]
    scan_cred_fields(_pt_row, "SELFTEST-pt")
    # session erratum builder: notes appended, work_completed untouched
    _notes = "复现命令：……"
    _new = build_sh_notes(_notes)
    assert _new.startswith(_notes) and SH_ERRATUM_MARK in _new \
        and SH_PROD_PHRASE in _new
    # §12 boundary (runtime-assembled bodies)
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    _synth_tok = "A1b2C3" + "d4E5f6G7h8" + "J9k0L1m2Np4q6"
    assert not CRED_RE.search("以 \"Bearer sk-…\" 形态硬编码")
    assert CRED_RE.search("Bearer " + _synth_cred)
    assert cred_shape_hits("digest " + "a1" * 32) == []
    assert cred_shape_hits("lowercaseconcatenatedruntimeidentifier") == []
    assert cred_shape_hits("token " + _synth_tok + " value") == [_synth_tok]
    _synth_ak = "ak_" + "TESTSECRET" + "0123456789" + "abcdef"
    assert cred_shape_hits("body " + _synth_ak) == [_synth_ak]
    # production-data checks: zero hits on the real 15-file scope; a synthetic
    # body injected into real text is caught
    for rel in [B21_SCRIPT] + DELIVERABLES:
        assert cred_shape_hits(open(f"{ROOT}/{rel}", encoding="utf-8").read()) == [], rel
    assert cred_shape_hits(open(os.path.abspath(__file__), encoding="utf-8").read(),
                           extra_exclude=(B21.BASE_COMMIT,)) == []
    _real = open(f"{ROOT}/{DELIVERABLES[1]}", encoding="utf-8").read() + " body " + _synth_ak
    assert cred_shape_hits(_real) == [_synth_ak]
    print("SELF-TEST PASS: assert_cols rejects the 15-col batch row and the "
          "14-col project row and accepts well-formed rows; the B21 carrier "
          "module loads via importlib and its delivered-plane findings are "
          "empty on the live tree (36 business over 4/27/1/1/2/2 mappings); "
          "the batch_tasks builder emits the 16-col B20-shape row (module "
          "list / evidence_driven_r02_r06 / 37 fids / COMPLETED / session "
          "pinned / dependency batches P06-B14;B18;B20) and the project_tasks "
          "builder the 15-col row (production anchor timestamps); both pass "
          "the sec.12 scan; the session erratum appends to notes and carries "
          "the marker + the production phrase; sec.12 boundary: shape "
          "mentions pass while sk-/ak_/high-entropy bodies are caught — zero "
          "hits across the real 15-file scope and a synthetic body injected "
          "into real text is caught")
    return


# ------------------------------- state verification -------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    # B21 carrier re-verification via importlib (delivered plane unchanged)
    findings = B21.reconstruction_findings(reg_byid=None)
    if findings:
        sys.exit("VERIFY FAIL: reconstruction carrier findings:\n"
                 + "\n".join(f"  {x}" for x in findings[:20]))
    global DELIVERABLES
    DELIVERABLES = B21.DELIVERABLES
    print(f"§12 SCAN (VERIFY): scope = this script + the B21 carrier + "
          f"{len(DELIVERABLES)} reconstruction deliverables = "
          f"{2 + len(DELIVERABLES)} files")
    scan_writing_plane("VERIFY")
    print(f"§12 SCAN (VERIFY) PASS: 0 credential body / credential-shaped "
          f"literal across the {2 + len(DELIVERABLES)}-file scope")
    # registry plane at the R1 terminal state
    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the R1 terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / {SELF_ART})")
    self_row = byid.get(SELF_ART)
    blob = open(os.path.abspath(__file__), "rb").read()
    if self_row[10] != "1" or self_row[12] != SESSION \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} reg==disk state")
    b21_row = byid.get(B21_SELF_ART)
    b21blob = open(f"{ROOT}/{B21_SCRIPT}", "rb").read()
    if b21_row is None or b21_row[9] != hashlib.sha256(b21blob).hexdigest() \
            or b21_row[8] != str(len(b21blob)):
        sys.exit(f"VERIFY FAIL: {B21_SELF_ART} no longer pins the B21 carrier "
                 "bytes (reg==disk)")
    snap_path = f"{ROOT}/{SNAP}"
    r36 = byid.get(SNAP_ROW)
    if r36 is None or r36[10] != SNAP_VER_NEW:
        sys.exit(f"VERIFY FAIL: 036 version {r36 and r36[10]} != {SNAP_VER_NEW} "
                 "(the R1 terminal state)")
    if r36[8] != str(os.path.getsize(snap_path)) or r36[9] != sha256(snap_path):
        sys.exit("VERIFY FAIL: 036 row does not pin the on-disk snapshot")
    snap = json.load(open(snap_path, encoding="utf-8"))
    if snap.get("rows_total") != FINAL_ROWS or snap.get("result") != "PASS" \
            or snap.get("drift") != [] or snap.get("missing") != []:
        sys.exit(f"VERIFY FAIL: snapshot state "
                 f"({snap.get('rows_total')}/{snap.get('result')}/"
                 f"{len(snap.get('drift') or [])} drift)")
    anchor = r36[11]
    if snap.get("executed_at") != anchor:
        sys.exit("VERIFY FAIL: snapshot executed_at != 036 created_at")
    fp_path = f"{ROOT}/{FP}"
    fp_row = byid.get(FP_ROW_ART)
    if fp_row is None or fp_row[10] != FP_VER:
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} version {fp_row and fp_row[10]} "
                 f"!= {FP_VER} (function_progress untouched by R1)")
    if fp_row[8] != str(os.path.getsize(fp_path)) or fp_row[9] != sha256(fp_path):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} row does not pin function_progress.csv")
    # batch/project rows
    bt = read_csv(f"{ROOT}/{BT}")
    assert_cols(bt, 16, "batch_tasks(verify)")
    btrow = [r for r in bt[1:] if r and r[0] == BATCH]
    if len(bt) - 1 != BT_ROWS_PRE + 1 or len(btrow) != 1:
        sys.exit(f"VERIFY FAIL: batch_tasks P07-B21 rows "
                 f"{len(btrow)} != 1 (table rows {len(bt) - 1})")
    want_bt = build_bt_row()
    for j in range(16):
        if btrow[0][j] != want_bt[j]:
            sys.exit(f"VERIFY FAIL: batch_tasks P07-B21 col{j} drifted "
                     f"({btrow[0][j]!r} != {want_bt[j]!r})")
    pt = read_csv(f"{ROOT}/{PT}")
    assert_cols(pt, 15, "project_tasks(verify)")
    ptrow = [r for r in pt[1:] if r and r[0] == TASK]
    if len(pt) - 1 != PT_ROWS_PRE + 1 or len(ptrow) != 1:
        sys.exit(f"VERIFY FAIL: project_tasks P07-B21 rows "
                 f"{len(ptrow)} != 1 (table rows {len(pt) - 1})")
    want_pt = build_pt_row()
    for j in range(15):
        if ptrow[0][j] != want_pt[j]:
            sys.exit(f"VERIFY FAIL: project_tasks P07-B21 col{j} drifted "
                     f"({ptrow[0][j]!r} != {want_pt[j]!r})")
    # session erratum
    sh = read_csv(f"{ROOT}/{SH}")
    assert_cols(sh, 14, "session_history(verify)")
    s8 = [r for r in sh[1:] if r and r[0] == SESSION]
    if len(s8) != 1:
        sys.exit(f"VERIFY FAIL: {SESSION} session_history rows {len(s8)} != 1")
    if SH_ERRATUM_MARK not in s8[0][13] or SH_ERRATUM not in s8[0][13]:
        sys.exit("VERIFY FAIL: session notes lack the R1 erratum")
    if SH_PROD_PHRASE not in s8[0][6]:
        sys.exit("VERIFY FAIL: session work_completed lost the production "
                 "phrase (history must never be rewritten)")
    # coupled VR state
    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results(verify)")
    _p3 = [r for r in vr[1:] if r and r[0] == "VAL-P03-002"]
    if len(_p3) != 1 or _p3[0][10] != "PASS" or _p3[0][14] != VR_KEEP_TS:
        sys.exit("VERIFY FAIL: VAL-P03-002 drifted from the single-row "
                 f"{VR_KEEP_TS} PASS state")
    _v2 = [r for r in vr[1:] if r and r[0] == VAL002]
    if len(_v2) != 1 or _v2[0][14] != anchor \
            or VAL002_FOLLOW_R1 not in _v2[0][15] \
            or VAL002_FOLLOW_B21 not in _v2[0][15]:
        sys.exit(f"VERIFY FAIL: {VAL002} not at the coupled v{SNAP_VER_NEW} "
                 "follow state")
    # zero-touch planes
    it = read_csv(f"{ROOT}/{IT}")
    assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS_PRE or it[-1][0] != "ISSUE-P06-061" \
            or it[-1][8] != "OPEN" or it[-1][14] != it[-1][15]:
        sys.exit("VERIFY FAIL: issue_tracker drifted (must stay 103 rows, tail "
                 "061 OPEN created==updated)")
    i61 = it[-1]
    if B21.ISSUE_061_GATE not in i61[11]:
        sys.exit("VERIFY FAIL: ISSUE-P06-061 gate sentence missing")
    for j, v in enumerate(i61):
        if CRED_RE.search(v) or cred_shape_hits(v):
            sys.exit(f"VERIFY FAIL: ISSUE-P06-061 col {j} fails the §12 scan")
    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_PRE or ev[-1][0] != EV_TAIL_PREV:
        sys.exit("VERIFY FAIL: evidence_registry drifted")
    fp = read_csv(fp_path)
    assert_cols(fp, 15, "function_progress(verify)")
    n06 = sum(1 for r in fp[1:] if r[2] == "R06_IMPLEMENTED")
    if n06 != 36:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != 36 (FP untouched)")
    mt = read_csv(f"{ROOT}/{MT}")
    assert_cols(mt, 14, "module_tasks(verify)")
    mtd = {r[0]: r for r in mt[1:]}
    for mid in B21.MOD_OF:
        r = mtd.get(mid)
        if r is None or r[6] != str(B21.RECON_COUNT[mid]) or r[9] != "IN_PROGRESS":
            sys.exit(f"VERIFY FAIL: module_tasks {mid} drifted (must stay at "
                     "the B21 recon/IN_PROGRESS state)")
    # checkpoint / manifest
    ck = json.load(open(f"{ROOT}/{CK}"))
    if ck.get("last_session_id") != SESSION \
            or ck.get("current_phase") != "P07_IN_PROGRESS" \
            or ck.get("current_batch_id") != BATCH \
            or ck.get("last_checkpoint_time") != anchor \
            or "P07-B21-R1" not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: checkpoint not at the R1 post state")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if f"P07-B21-R1 ({SESSION}" not in mf.get("notes", "") \
            or mf.get("binary_id") != BINARY_ID:
        sys.exit("VERIFY FAIL: manifest not at the R1 post state")
    # bare validator
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: bare validator rc={g.returncode}: {g.stdout[-300:]}")
    print(f"R1 VERIFY PASS: batch_tasks+project_tasks each carry exactly one "
          f"P07-B21 row (B20 row shape: module list / evidence_driven_r02_r06 / "
          f"37 fids / COMPLETED / session {SESSION}; project timestamps = the "
          f"production anchor {PROD_ANCHOR}); the S-20261201-008 session row "
          f"notes carry the R1 erratum (work_completed production phrase "
          f"intact); registry {FINAL_ROWS} rows tail {SELF_ART} (v1, reg==disk) "
          f"with {B21_SELF_ART} still pinning the untouched B21 carrier bytes; "
          f"{SNAP_ROW} v{SNAP_VER_NEW} pinning the on-disk snapshot "
          f"({FINAL_ROWS} rows PASS 0 drift); {FP_ROW_ART} v{FP_VER} still "
          f"pinning function_progress (untouched by R1); VAL-P06-002 following "
          f"v{SNAP_VER_NEW} with the v62+v63 markers, VAL-P03-002 untouched; "
          f"issue_tracker {IT_ROWS_PRE} rows tail 061 OPEN (untouched); "
          f"evidence_registry {EVREG_ROWS_PRE} rows tail {EV_TAIL_PREV} "
          f"(untouched); function_progress 36 R06 + module_tasks six rows at "
          f"the B21 state (untouched); checkpoint/manifest at the R1 state; "
          f"the B21 delivered-plane findings empty (importlib-driven carrier "
          f"checks); §12 scan clean over the {2 + len(DELIVERABLES)}-file "
          f"scope; bare validator 0 drift against {ROOT}")


# ----------------------------------- main -----------------------------------

def main():
    global ROOT, B21
    args = sys.argv[1:]
    if "--self-test" in args:
        run_self_test()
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
    B21 = _load_b21()
    ar0 = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar0, 16, "artifact_registry(pre)")

    if "--verify" in args:
        run_verify()
        return

    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit(f"usage: {SCRIPT_REL} <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert iso_ok(T), T

    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    if "--test-rollback" in args:
        run_test_rollback(T)
        return
    inject_gate = "--inject-final-gate" in args

    # ---- ONE-SHOT pre-flight, BEFORE any write ----
    _hits = []
    if any(r and r[0] == SELF_ART for r in ar0[1:]):
        _hits.append(f"artifact_registry: {SELF_ART}")
    _bt0 = read_csv(f"{ROOT}/{BT}")
    assert_cols(_bt0, 16, "batch_tasks(pre)")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        _hits.append(f"batch_tasks: {BATCH}")
    _pt0 = read_csv(f"{ROOT}/{PT}")
    assert_cols(_pt0, 15, "project_tasks(pre)")
    if any(r and r[0] == TASK for r in _pt0[1:]):
        _hits.append(f"project_tasks: {TASK}")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    _s8 = [r for r in _sh0[1:] if r and r[0] == SESSION]
    if len(_s8) == 1 and SH_ERRATUM_MARK in _s8[0][13]:
        _hits.append(f"session_history: {SESSION} erratum already present")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and VAL002_FOLLOW_R1 in _v2m[0][15]:
        _hits.append(f"validation_results: {VAL002} v63 follow marker already present")
    if "P07-B21-R1" in _ck0.get("notes", "") or f"P07-B21-R1 ({SESSION}" in _mf0.get("notes", ""):
        _hits.append("checkpoint/manifest: P07-B21-R1 paragraph already present")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: this run continues exactly from the post-B21 state ----
    if _ck0.get("last_session_id") != SESSION \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != BATCH \
            or "P07-B21（S-20261201-008" not in _ck0.get("notes", "") \
            or _ck0.get("next_session_plan") != B21.CK_NEXT_PLAN:
        sys.exit(f"PRECONDITION REFUSAL: checkpoint not at the post-B21 state "
                 f"(last_session_id={_ck0.get('last_session_id')}, "
                 f"current_phase={_ck0.get('current_phase')}, "
                 f"current_batch_id={_ck0.get('current_batch_id')})")
    _r036 = {r[0]: r for r in ar0[1:]}.get(SNAP_ROW)
    _r002 = {r[0]: r for r in ar0[1:]}.get(FP_ROW_ART)
    if _r036 is None or _r036[10] != SNAP_VER_PREV or _r002 is None or _r002[10] != FP_VER:
        sys.exit(f"PRECONDITION REFUSAL: registry base versions drifted "
                 f"(036={_r036 and _r036[10]}, P02-002={_r002 and _r002[10]})")
    if len(ar0) - 1 != REG_ROWS_PRE or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={ar0[-1][0]}; expected "
                 f"{REG_ROWS_PRE} / {REG_TAIL_PREV})")
    _b21row = {r[0]: r for r in ar0[1:]}.get(B21_SELF_ART)
    _b21blob = open(f"{ROOT}/{B21_SCRIPT}", "rb").read()
    if _b21row is None or _b21row[9] != hashlib.sha256(_b21blob).hexdigest() \
            or _b21row[8] != str(len(_b21blob)):
        sys.exit(f"PRECONDITION REFUSAL: {B21_SELF_ART} does not pin the on-disk "
                 "B21 carrier (reg==disk)")
    snap_path = f"{ROOT}/{SNAP}"
    _snap0 = json.load(open(snap_path, encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE or _snap0.get("result") != "PASS" \
            or _snap0.get("drift") != [] or _snap0.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: snapshot state drifted "
                 f"(rows_total={_snap0.get('rows_total')}, result={_snap0.get('result')})")
    if _snap0.get("executed_at") != _r036[11] or _r036[11] != PROD_ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: snapshot/036 anchor drifted "
                 f"(executed_at={_snap0.get('executed_at')!r}, "
                 f"036 created_at={_r036[11]!r}; expected {PROD_ANCHOR!r})")
    if str(os.path.getsize(snap_path)) != _r036[8] or sha256(snap_path) != _r036[9]:
        sys.exit("PRECONDITION REFUSAL: on-disk snapshot file does not match the "
                 "036 v62 pin")
    _p3 = [r for r in _vr0[1:] if r and r[0] == "VAL-P03-002"]
    if len(_p3) != 1 or _p3[0][14] != VR_KEEP_TS or _p3[0][10] != "PASS":
        sys.exit(f"PRECONDITION REFUSAL: VAL-P03-002 not at the single-row "
                 f"{VR_KEEP_TS} PASS state")
    if len(_v2m) != 1 or _v2m[0][14] != _snap0.get("executed_at") \
            or VAL002_FOLLOW_R1 in _v2m[0][15] \
            or VAL002_FOLLOW_B21 not in _v2m[0][15]:
        sys.exit(f"PRECONDITION REFUSAL: {VAL002} not at the coupled v62 state "
                 f"(executed_at={_v2m and _v2m[0][14]!r}, "
                 f"v62-marker={'present' if _v2m and VAL002_FOLLOW_B21 in _v2m[0][15] else 'absent'}, "
                 f"v63-marker={'present' if _v2m and VAL002_FOLLOW_R1 in _v2m[0][15] else 'absent'})")
    if len(_bt0) - 1 != BT_ROWS_PRE or any(r and r[0] == BATCH for r in _bt0[1:]):
        sys.exit(f"PRECONDITION REFUSAL: batch_tasks state drifted "
                 f"(rows={len(_bt0) - 1}; expected {BT_ROWS_PRE} rows and NO "
                 f"{BATCH} row)")
    if len(_pt0) - 1 != PT_ROWS_PRE or any(r and r[0] == TASK for r in _pt0[1:]):
        sys.exit(f"PRECONDITION REFUSAL: project_tasks state drifted "
                 f"(rows={len(_pt0) - 1}; expected {PT_ROWS_PRE} rows and NO "
                 f"{TASK} row)")
    _it0 = read_csv(f"{ROOT}/{IT}")
    assert_cols(_it0, 17, "issue_tracker(pre)")
    if len(_it0) - 1 != IT_ROWS_PRE or _it0[-1][0] != "ISSUE-P06-061" \
            or _it0[-1][8] != "OPEN" or _it0[-1][14] != _it0[-1][15]:
        sys.exit(f"PRECONDITION REFUSAL: issue_tracker state drifted "
                 f"(rows={len(_it0) - 1}, tail={_it0[-1][0]})")
    _ev0 = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(_ev0, 13, "evidence_registry(pre)")
    if len(_ev0) - 1 != EVREG_ROWS_PRE or _ev0[-1][0] != EV_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: evidence_registry state drifted "
                 f"(rows={len(_ev0) - 1}, tail={_ev0[-1][0]})")
    if len(_s8) != 1:
        sys.exit(f"PRECONDITION REFUSAL: {SESSION} session_history rows "
                 f"{len(_s8)} != 1")
    if SH_PROD_PHRASE not in _s8[0][6]:
        sys.exit("PRECONDITION REFUSAL: the S-20261201-008 session row lost the "
                 "production 「两表零触碰」 phrase (history must be intact before "
                 "the erratum is appended)")
    _missing = [p for p in B21.DELIVERABLES if not os.path.exists(f"{ROOT}/{p}")]
    if _missing:
        sys.exit("PRE-WRITE REFUSAL: reconstruction deliverable(s) missing: "
                 + "; ".join(_missing))
    scan_writing_plane("production")
    # the base tree must be fully pinned before this batch starts
    _td0 = tempfile.mkdtemp(prefix="b21r1preflight-")
    try:
        _out0 = os.path.join(_td0, "drift.json")
        _p0 = subprocess.run([sys.executable, "-I",
                              f"{ROOT}/automation/validators/p06_validate_registry.py",
                              "--json-out", _out0,
                              "--executed-at", "2000-01-01T00:00:00Z"],
                             capture_output=True, text=True)
        _j0 = json.load(open(_out0, encoding="utf-8"))
        if _p0.returncode != 0 or _j0.get("drift") or _j0.get("missing"):
            sys.exit(f"PRECONDITION REFUSAL: base tree not fully pinned "
                     f"(bare validator rc={_p0.returncode}, "
                     f"drift={[d['artifact_id'] for d in _j0.get('drift', [])][:6]})")
    finally:
        shutil.rmtree(_td0, ignore_errors=True)

    # ================= Phase 1: read-only build =================
    final_rows = len(ar0) - 1 + 1
    assert final_rows == FINAL_ROWS, final_rows

    new_bt = [row[:] for row in _bt0]
    new_bt.append(build_bt_row())
    assert_cols(new_bt, 16, "batch_tasks(new)")
    new_pt = [row[:] for row in _pt0]
    new_pt.append(build_pt_row())
    assert_cols(new_pt, 15, "project_tasks(new)")
    new_sh = [row[:] for row in _sh0]
    _i8 = [i for i, r in enumerate(new_sh) if r and r[0] == SESSION]
    assert len(_i8) == 1
    new_sh[_i8[0]][13] = build_sh_notes(new_sh[_i8[0]][13])
    new_vr = [row[:] for row in _vr0]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == VAL002]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024；R1 耦合 v63 快照）
    new_vr[v2i[0]][15] += VAL002_FOLLOW_R1
    new_c = build_ck(json.loads(json.dumps(_ck0)), T)
    new_m = build_mf(json.loads(json.dumps(_mf0)), T)

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED + ZERO_TOUCH
                                  + B21.DELIVERABLES])
    try:
        # ---- Phase 2: registry append + snapshot + gate ----
        new_ar = [row[:] for row in ar0]
        desc = ("P07-B21-R1 补录登记脚本（同会话职责调和，沿 b20_r1 惯例新开 "
                "REMEDIATION_SCRIPT；B21 生产载体 " + B21_SCRIPT + " 已钉扎 " +
                B21_SELF_ART + " 字节不可改）：①batch_tasks 追加 P07-B21 行（B20 行"
                "形态：模块清单 " + B21.MOD_LIST + "/策略 evidence_driven_r02_r06/"
                "37 行/输入=reconstruction 产物+六模块 P06 交付件/输出=源码+"
                "source_mapping/验收=本批 --verify+外审）；②project_tasks 沿例追加 "
                "P07-B21 行（started/completed=生产锚点 " + PROD_ANCHOR + "）；③"
                "session_history S-20261201-008 行 notes 追加勘误段（生产轮「两表零"
                "触碰」系当时范围口径；work_completed 历史文本不动）；④036 快照 v62→"
                "v63（3911 行 0 drift，snapshot_gate 全字段校验）+VAL-P06-002 跟随 "
                "v63；⑤checkpoint/manifest R1 段。零触碰：ART-P07-0001..0014/"
                "function_progress/module_tasks/evidence_registry/issue_tracker/"
                "13 交付件/B21 载体字节；§12 扫描 15 文件零命中；重建载体验证经 "
                "importlib 驱动 B21 模块 reconstruction_findings（交付面）复验零 "
                "finding；事务载体=一次性守卫+预检+最终门禁在包络内+包络外零验证器+"
                "BaseException 字节回滚+零触碰断言；--self-test/--test-refusal "
                "三场景/--test-rollback（清跑后树内本脚本 --verify PASS）/"
                "--test-no-post-envelope-exit")
        new_ar.append([SELF_ART, TASK, BATCH, "", "", "REMEDIATION_SCRIPT",
                       SCRIPT_REL, "PYTHON",
                       str(os.path.getsize(os.path.abspath(__file__))),
                       sha256(os.path.abspath(__file__)), "1", T, SESSION, desc,
                       "VERIFIED", "ART-P06-035;ART-P06-046"])
        assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)
        scan_cred_fields(new_ar[-1], "art-row")
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: commit remaining tracking files ----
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
        r = new_ar[byid2[SNAP_ROW]]
        assert r[10] == SNAP_VER_PREV, r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = SNAP_VER_NEW
        r[11] = T
        r[12] = SESSION
        r[13] = SNAP63_DESC
        r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # zero-touch integrity
        for x in ZERO_TOUCH + B21.DELIVERABLES:
            if open(f"{ROOT}/{x}", "rb").read() != states[f"{ROOT}/{x}"]:
                sys.exit(f"FATAL: ZERO-TOUCH file modified: {x}")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate_rc = 1  # test-only injection (R15 discipline: identical production code
        if not inject_gate:  # path; failure injected after all real-shaped writes)
            gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                                  capture_output=True, text=True)
            gate_rc = gate.returncode
            if gate_rc != 0:
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b21r1gate-"), "gate.json")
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
    print(f"OK P07-B21-R1 records written with anchor {T}")
    print(f"  batch_tasks P07-B21 row appended (evidence_driven_r02_r06, 37 "
          f"rows, COMPLETED, session {SESSION}); project_tasks P07-B21 row "
          f"appended (timestamps = the production anchor {PROD_ANCHOR}); "
          f"session_history S-20261201-008 notes carry the R1 erratum "
          f"(work_completed history intact); registry rows_total={FINAL_ROWS} "
          f"({SELF_ART} self, reg==disk; {B21_SELF_ART} untouched); 036 "
          f"snapshot v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift, "
          f"gate-validated); VAL-P06-002 executed_at={T} (follows v"
          f"{SNAP_VER_NEW}); checkpoint/manifest R1 paragraphs appended; "
          f"function_progress/module_tasks/evidence_registry/issue_tracker "
          f"and the 13 reconstruction deliverables ZERO-TOUCH")


if __name__ == "__main__":
    main()
