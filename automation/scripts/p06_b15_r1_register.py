#!/usr/bin/env python3
"""P06-B15-R1 registration: the two external-review findings against P06-B15
(GitHub static review at HEAD 539ea49; verdict "not yet passing") closed in one
transactional envelope.

 (1) FAMILY-DESCRIPTION ERRATUM (review finding 1). The B15 records summarized
     the 88 MOD-006 intid functions as a "pure String/Int getter family with a
     uniform zero-value fallback". That is inaccurate on two axes: the
     machine-asserted return types are SIX-WAY (string / int / int64 / bool /
     float64 / time.Time), and the default behavior diverges (most functions
     fall back to the zero value; exceptions below). The R1 script MECHANICALLY
     DERIVES the descriptor/type distribution from the 88 delivered
     evidence.json files (the E5 type-assertion claims), asserts it sums to 88
     and equals the reviewed distribution, and refuses to run otherwise — the
     counts in the corrected wording are derived, not transcribed:
       string@0xf3a4c0=36, int@0xf3a640=13, int64@0xf3a700=28 (this group's
       DWARF ~r0 says int while the machine asserts int64 — the two-caliber
       fact is already on file per function), bool@0xf3a500=9,
       float64@0xf3a600=1, time.Time struct@0x10c7ca0=1.
     Default-behavior divergence exceptions (typed against the derived
     distribution): IsRetrievalEmptyBool (FUNC-0xd19e60) / IsPrivateBool
     (FUNC-0xd1a0a0) / IsContentFilterBool (FUNC-0xd1a2e0) default TRUE,
     HttpCodeInt (FUNC-0xd1a760) defaults 200, InitTime (FUNC-0xd18a20) falls
     back to time.Now(), ApiKeyShortString (FUNC-0xd1ad60) truncates to
     min(len,16), ParamMessageOuterString (FUNC-0xd17de0) reads two keys,
     PotVarString (FUNC-0xd18340) reads a concatenated key.
     Corrected surfaces, with asserted hit counts (1/88/1/1/1/2):
       - module_tasks.csv MOD-006 notes: "纯 String/Int 取值器家族统一语义：" ->
         the full Context-key-getter erratum text ending "统一骨架语义：";
         "；外审 B15-R1 两项整改闭环" appended at the notes tail;
       - evidence_registry.csv EV-P06-392..479 notes (col 13, idx 12): per-row
         "纯 String/Int 取值器家族，" -> "Context 键读取取值器家族（返回类型/缺省
         行为多类分化——B15-R1 勘误，详见 module_tasks MOD-006），"; 88/88
         replaced, zero residual in the whole table;
       - batch_tasks.csv P06-B15 notes (4): the "纯取值器家族（零值回退语义一致）
         可整包模板化重建" claim withdrawn and replaced;
       - project_tasks.csv P06-B15 notes (4, col 15, idx 14): "intid 整包模板化
         重建" replaced (same source and same P07 mis-template risk as the
         batch_tasks (4) claim — team-lead ruling 2026-11-30);
       - session_checkpoint.json notes: same claim replaced with the same text;
       - automation/scripts/p06_b15_register.py: BOTH wording spots (the
         MODULE_EV_NOTES template and the module_tasks notes template) get the
         full corrected description, so a future re-run of the fixed script
         reproduces the corrected wording. Script bytes change -> the registry
         row ART-P06-2438 is re-registered as v2 (sha256/size recomputed from
         the patched bytes; version/time == anchor).
     Analysis facts, function ids, addresses and all per-function report files
     are untouched: the 88 EV rows change their notes wording only.
 (2) VAL-P03-002 SINGLE-ROW POLICY (review finding 2; ISSUE-P06-024 caliber).
     validation_results.csv carried four VAL-P03-002 rows across time points
     (03:59:59Z x2, 04:03:01Z, 04:35:34Z). The three earlier rows are removed;
     the 2026-11-30T04:35:34Z row stays as the ONLY valid record and its notes
     (col 16, idx 15) are replaced with the consolidated record (kept row,
     removal history, pointer to session_history S-20261130-003/004/005 and git
     history, and the validator content lineage = the B14-R1 upgrade edition).
     Every other row of the table passes through untouched, with the ONE
     team-lead-ruled coupling exception (2026-11-30; the ISSUE-P06-024
     single-row-follow policy every batch B13-R1/B14/B15 followed): the
     VAL-P06-002 row's executed_at follows the freshly generated v48 snapshot
     (= the anchor) and its notes gain the follow marker — snapshot v48
     executed_at == anchor while the VR row stayed behind would be the real
     inconsistency the next review round would hit.

Registration: ART-P06-2438 -> v2 (patched p06_b15_register.py, reg==disk);
ART-P06-2439 (this R1 script; range-freedom asserted: registry tail is 2438);
registry grows 2516 -> 2517; 036 snapshot v47 -> v48 (rows_total 2517,
snapshot gate 0 drift inside the envelope). Checkpoint: last_session_id=
S-20261130-005, last_completed_task_id=P06-B15-R1, current_batch_id=
P06-B15-R1, open_issue_ids kept [050,051,052], next_session_plan unchanged;
notes gain the R1 paragraph including the review-scope declaration quoted
verbatim ("GitHub 静态审核：未本地重跑验证器、未逐函数独立复核").
session_history S-20261130-005 row; project_manifest.json notes gain the
B15-R1 paragraph.

Discipline (B14-R1/B15 lineage, unchanged): ONE-SHOT guard over the record
classes + preconditions (checkpoint at the P06-B15 state, 036 v47 == 2516 rows
0 drift, ART-P06-2438 v1 sha256/size pinned, VR VAL-P03-002 exactly 4 rows with
the reviewed executed_at multiset, registry 2516 rows tail 2438, wording hit
counts module_tasks 1 / EV 88 / batch_tasks 1 / project_tasks 1 / checkpoint 1 /
script 2, VAL-P06-002 at its B15 pre-state — old
text missing or miscounted REFUSES the run); one transactional envelope
(snapshot gate INSIDE; final gate the sole success confirmation INSIDE;
BaseException rollback restores pre-run bytes of every touched file including
the patched script); --self-test (assert_cols negatives/positives, wording
replacement negatives: missing old text / wrong count -> refuse, VR cleanup
negatives + VAL-P06-002-follow negatives on synthetic rows,
descriptor-resolution negatives, distribution
arithmetic) / --verify / --check-prestate (read-only current-tree report) /
--test-refusal / --test-rollback (isolated tree = git archive of the post-B15
commit + version-pinned overlay 035/046 + THIS script; pre-production runs
assert A/B-tree determinism instead of production-tree equality and say so) /
--test-no-post-envelope-exit; all record timestamps == the anchor (argv[1]).
Zero report files touched; db/ and all validator scripts untouched.

Usage: p06_b15_r1_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --check-prestate |
            --test-no-post-envelope-exit | --test-refusal | --test-rollback |
            --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, re, shutil, subprocess, sys, tempfile
from collections import Counter
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261130-005"
TASK = "P06-B15-R1"
BATCH = "P06-B15"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
EVREG = "tracking/csv/evidence_registry.csv"
MT = "tracking/csv/module_tasks.csv"
BT = "tracking/csv/batch_tasks.csv"
PT = "tracking/csv/project_tasks.csv"
SH = "tracking/csv/session_history.csv"
VR = "tracking/csv/validation_results.csv"
CK = "tracking/session/session_checkpoint.json"
MF = "config/project_manifest.json"
FM = "tracking/csv/function_master.csv"
SCRIPT_FIXED = "automation/scripts/p06_b15_register.py"
SCRIPT_REL = "automation/scripts/p06_b15_r1_register.py"
TOUCHED = [REG, SNAP, EVREG, MT, BT, PT, SH, VR, CK, MF, SCRIPT_FIXED]
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "539ea49345083f1c1169fd611d99b728fcfb5cae"  # post-B15 tree (HEAD at build time)
NEW_ART = "ART-P06-2439"
CARRIER = "ART-P06-2438"
FINAL_ROWS = 2517  # 2516 + this R1 carrier row
CARRIER_V1_SHA = "7a87c1e9f33d28f1ee425b64946cc9d9a0e02e9b501533d07d5f8c311a39d838"
CARRIER_V1_SIZE = "111646"
NEXT_PLAN = ("B15 待外部复审。下一批：P1_HIGH 按优先级推进（MOD-038 sse 40 / "
             "MOD-022 openai_model 37 等；P10 候选清单随 notes 维护）")

# ---- wording constants (all replacements are count-asserted) ----------------
MT_OLD = "纯 String/Int 取值器家族统一语义："          # module_tasks + script spot B
# script spot A (MODULE_EV_NOTES): the phrase is SPLIT across two adjacent
# source literals in p06_b15_register.py (…取值器"\n<16sp>"家族，…), so the
# byte-level old string must carry the literal-quote/newline/indent separator;
# the replacement (no quotes, no newlines) merges the two literals into one
SCRIPT_OLD_A = '纯 String/Int 取值器"\n                "家族，统一语义：'
EV_OLD = "纯 String/Int 取值器家族，"                  # the 88 EV rows
BT_OLD = "intid 为纯取值器家族（零值回退语义一致）可整包模板化重建"  # batch_tasks (4) + checkpoint
DESC_SEG_LIT = "0xf3a4c0×36/0xf3a640×13/0xf3a700×28/0xf3a500×9/0xf3a600×1/0x10c7ca0×1"
MT_NEW_TMPL = ("Context 键读取取值器家族（B15-R1 勘误：返回类型 string/int/int64/bool/"
               "float64/time.Time 六种并存——断言描述符 {seg}，分布由交付件机械推导断言；"
               "缺省行为分化：多数零值回退，例外三 bool 缺省 true/HttpCodeInt 缺省 200/"
               "InitTime 回退 time.Now/ApiKeyShortString min(len,16) 截断；"
               "P07 重建须按类型分族+缺省分化模板化）统一骨架语义：")
EV_NEW = ("Context 键读取取值器家族（返回类型/缺省行为多类分化——B15-R1 勘误，"
          "详见 module_tasks MOD-006），")
BT_NEW = ("intid 为 Context 键读取取值器家族（骨架统一、返回类型/缺省行为多类分化——"
          "B15-R1 勘误：原「纯取值器、零值回退一致、整包模板化」表述失准已撤；"
          "P07 须按类型分族模板化，分化清单见 module_tasks MOD-006）")
PT_OLD = "intid 整包模板化重建"   # project_tasks P06-B15 notes (4) — same-source claim
PT_NEW = ("intid 为 Context 键读取取值器家族（骨架统一、返回类型/缺省行为多类分化——"
          "B15-R1 勘误；P07 须按类型分族+缺省分化模板化，分化清单见 module_tasks MOD-006）")
VR_ID = "VAL-P03-002"
VR_DROP1_TS = "2026-11-30T03:59:59Z"  # x2
VR_DROP2_TS = "2026-11-30T04:03:01Z"
VR_KEEP_TS = "2026-11-30T04:35:34Z"
VAL002 = "VAL-P06-002"
VR_P062_TS = "2026-11-30T04:35:34Z"  # VAL-P06-002 executed_at pre-state (B15 anchor)
VAL002_FOLLOW = "；executed_at 跟随 v48 快照（B15-R1）"
VR_NEW_NOTES = ("VAL-P03-002（P06-B15 时点复跑，--executed-at=2026-11-30T04:35:34Z 锚点，"
                "exit 0）：11/11 PASS；ISSUE-P06-024 单行策略整理（B15-R1，外审整改②）："
                "本行为唯一有效记录；移除的三行沿革=03:59:59Z×2（B14-R1 升版验证，"
                "S-20261130-003）+04:03:01Z（S-20261130-003 提交后复跑残留），沿革详情见 "
                "session_history S-20261130-003/004/005 与 git 历史；验证器内容=B14-R1 升版权"
                "（V3 autogen 形态正交/V4 29 行钉扎/V7 delta 4）")

# ---- descriptor derivation constants (reviewed facts the run must REPRODUCE) --
FIXED_VA_ORDER = ["0xf3a4c0", "0xf3a640", "0xf3a700", "0xf3a500", "0xf3a600", "0x10c7ca0"]
DESCRIPTOR_TYPES = {"0xf3a4c0": "string", "0xf3a640": "int", "0xf3a700": "int64",
                    "0xf3a500": "bool", "0xf3a600": "float64", "0x10c7ca0": "time.Time"}
EXPECTED_DIST = {"string": 36, "int": 13, "int64": 28, "bool": 9,
                 "float64": 1, "time.Time": 1}
EV_BASE, EV_END = 392, 479
EXCEPTION_TYPES = {
    "FUNC-0xd19e60": ("IsRetrievalEmptyBool", "bool"),      # 缺省 true
    "FUNC-0xd1a0a0": ("IsPrivateBool", "bool"),             # 缺省 true
    "FUNC-0xd1a2e0": ("IsContentFilterBool", "bool"),       # 缺省 true
    "FUNC-0xd1a760": ("HttpCodeInt", "int"),                # 缺省 200
    "FUNC-0xd18a20": ("InitTime", "time.Time"),             # 回退 time.Now
    "FUNC-0xd1ad60": ("ApiKeyShortString", "string"),       # min(len,16) 截断
    "FUNC-0xd17de0": ("ParamMessageOuterString", "string"),  # 双键
    "FUNC-0xd18340": ("PotVarString", "string"),            # 拼接键
}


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


def ev_ids():
    return {f"EV-P06-{i:03d}" for i in range(EV_BASE, EV_END + 1)}


def desc_seg_from(dist):
    """Compose the descriptor segment from a type->count distribution (the
    wording is written from derived values, never transcribed blindly)."""
    return "/".join(f"{va}×{dist[DESCRIPTOR_TYPES[va]]}" for va in FIXED_VA_ORDER)


# --------------------- mechanical descriptor derivation ----------------------

def _resolve_descriptor(text):
    """Pure helper: which descriptor VA does THIS evidence file assert? One hit
    among the six known descriptors resolves directly; multiple hits resolve if
    and only if exactly one of them has an occurrence NOT preceded (within 40
    chars) by 而非 — the dual-caliber int64 files cite the rejected int
    descriptor solely in "而非 Int 族 int 描述符 0xf3a640" form."""
    hits = [va for va in FIXED_VA_ORDER if va in text]
    if not hits:
        sys.exit("DESCRIPTOR REFUSAL: no assertion descriptor found in evidence")
    if len(hits) == 1:
        return hits[0]
    keep = [va for va in hits
            if any("而非" not in text[max(0, m.start() - 40):m.start()]
                   for m in re.finditer(re.escape(va), text))]
    if len(keep) != 1:
        sys.exit(f"DESCRIPTOR REFUSAL: ambiguous assertion descriptors {hits} "
                 f"(non-rejected: {keep})")
    return keep[0]


def _type_marker_ok(text, va, ty):
    """Pure helper: the file must itself state the type for its descriptor —
    any of the five delivered phrasing families. Never inferred from the VA
    alone."""
    return (f"{va} = {ty} 类型描述符" in text                       # family A
            or f"类型断言目标 {ty} 描述符 {va}" in text              # family C
            or f"断言 {ty} 描述符 {va}" in text                     # family E (dual)
            or ("（=" + ty in text and f"类型断言目标 {va}" in text)  # family B
            or (f"类型断言目标 ELF 直读互证：{va}" in text            # family D
                and f"名 *{ty}（" in text))


def derive_return_types(root):
    """Derive the return-type/assertion-descriptor distribution from the 88
    delivered evidence.json files and assert it reproduces the reviewed
    distribution (sum == 88, every value exact). Refuses the run on any
    mismatch — the corrected wording is only written from derived counts."""
    ev = read_csv(f"{root}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(derivation)")
    want = ev_ids()
    tgt = [r for r in ev[1:] if r[0] in want]
    if len(tgt) != 88 or len({r[0] for r in tgt}) != 88 \
            or any(r[2] != "MOD-006" for r in tgt):
        sys.exit(f"PRECONDITION REFUSAL: EV-P06-{EV_BASE}..{EV_END} rows drifted "
                 f"(found {len(tgt)}, unique {len({r[0] for r in tgt})})")
    dist = Counter()
    per = {}
    for r in tgt:
        fid = r[1]
        p = f"{root}/analysis/function_reports/{fid}/evidence.json"
        if not os.path.exists(p):
            sys.exit(f"PRECONDITION REFUSAL: missing derivation input: {p}")
        text = open(p, encoding="utf-8").read()
        try:
            json.loads(text)
        except (json.JSONDecodeError, UnicodeDecodeError) as e:
            sys.exit(f"PRECONDITION REFUSAL: {p} not parseable: {e}")
        va = _resolve_descriptor(text)
        ty = DESCRIPTOR_TYPES[va]
        if not _type_marker_ok(text, va, ty):
            sys.exit(f"DESCRIPTOR REFUSAL: {fid}: evidence does not state type "
                     f"{ty} for descriptor {va} in any delivered phrasing family")
        dist[ty] += 1
        per[fid] = ty
    if dict(dist) != EXPECTED_DIST or sum(dist.values()) != 88:
        sys.exit(f"DESCRIPTOR REFUSAL: derived distribution {dict(dist)} != "
                 f"reviewed {EXPECTED_DIST} (sum {sum(dist.values())} != 88) — "
                 "the family-description erratum would embed wrong counts")
    seg = desc_seg_from(dist)
    assert seg == DESC_SEG_LIT, seg
    # named default-behavior exceptions must carry the derived types the
    # corrected wording attributes to them (mechanical type consistency)
    fm = read_csv(f"{root}/{FM}")
    assert_cols(fm, 24, "function_master(derivation)")
    byid = {r[0]: r for r in fm[1:]}
    ni = fm[0].index("function_name")
    for fid, (name, ty) in EXCEPTION_TYPES.items():
        if fid not in per:
            sys.exit(f"PRECONDITION REFUSAL: exception {fid} outside the batch")
        if per[fid] != ty:
            sys.exit(f"DESCRIPTOR REFUSAL: exception {fid} derived type "
                     f"{per[fid]} != wording type {ty}")
        row = byid.get(fid)
        if row is None or not row[ni].endswith("intid." + name):
            sys.exit(f"PRECONDITION REFUSAL: {fid} master name drifted "
                     f"({row and row[ni]!r} != intid.{name})")
    return per, seg


# --------------------------- wording helpers ---------------------------------

def _replace_checked(text, old, new, want, tag):
    """Count-asserted replacement: refuse unless the old text occurs exactly
    `want` times (missing old text and wrong counts both refuse)."""
    n = text.count(old)
    if n != want:
        sys.exit(f"WORDING REFUSAL: {tag}: old-text count {n} != {want} — "
                 "pre-state drifted or partially remediated")
    return text.replace(old, new)


def _cleanup_vr(rows, tag):
    """Pure helper: apply the VAL-P03-002 single-row policy to full table rows.
    Refuses unless exactly 4 VAL-P03-002 rows exist with the reviewed
    executed_at multiset {03:59:59Z x2, 04:03:01Z, 04:35:34Z}; keeps only the
    04:35:34Z row, replaces its notes; every other row passes through
    untouched. Returns (new_rows, dropped_count)."""
    p3 = [i for i, r in enumerate(rows) if i > 0 and r and r[0] == VR_ID]
    if len(p3) != 4:
        sys.exit(f"WORDING REFUSAL: {tag}: {VR_ID} rows {len(p3)} != 4 — "
                 "already cleaned or drifted")
    execs = Counter(rows[i][14] for i in p3)
    if execs != Counter({VR_DROP1_TS: 2, VR_DROP2_TS: 1, VR_KEEP_TS: 1}):
        sys.exit(f"WORDING REFUSAL: {tag}: {VR_ID} executed_at multiset {dict(execs)} "
                 f"!= {{{VR_DROP1_TS}: 2, {VR_DROP2_TS}: 1, {VR_KEEP_TS}: 1}}")
    keep = [i for i in p3 if rows[i][14] == VR_KEEP_TS][0]
    if rows[keep][10] != "PASS":
        sys.exit(f"WORDING REFUSAL: {tag}: kept {VR_ID} row result "
                 f"{rows[keep][10]!r} != PASS")
    drop = set(p3) - {keep}
    new = [r[:] for i, r in enumerate(rows) if i == 0 or i not in drop]
    ki = [i for i, r in enumerate(new) if r[0] == VR_ID][0]
    new[ki][15] = VR_NEW_NOTES
    return new, len(drop)


def _follow_val002(rows, T, tag):
    """Pure helper: the ISSUE-P06-024 single-row-follow coupling (team-lead
    ruling 2026-11-30) — the VAL-P06-002 row's executed_at follows the freshly
    generated v48 snapshot (= the anchor), notes gain the follow marker.
    Refuses unless exactly one VAL-P06-002 row exists at the pinned B15
    pre-state (executed_at == VR_P062_TS) without the marker already present.
    Every other row passes through untouched. Returns new rows."""
    vi = [i for i, r in enumerate(rows) if i > 0 and r and r[0] == VAL002]
    if len(vi) != 1:
        sys.exit(f"WORDING REFUSAL: {tag}: {VAL002} rows {len(vi)} != 1")
    r = rows[vi[0]]
    if r[14] != VR_P062_TS:
        sys.exit(f"WORDING REFUSAL: {tag}: {VAL002} executed_at {r[14]!r} != "
                 f"pinned pre-state {VR_P062_TS!r}")
    if VAL002_FOLLOW in r[15]:
        sys.exit(f"WORDING REFUSAL: {tag}: {VAL002} follow marker already present")
    new = [row[:] for row in rows]
    new[vi[0]][14] = T
    new[vi[0]][15] += VAL002_FOLLOW
    return new


# ------------------------------ self-test -----------------------------------

def run_self_test():
    _bad13 = ["EV-P06-X", "FUNC-0x0", "MOD-0", "DATA_FLOW", "E2", "src", "loc",
              "arts", "c", "C", "S", "T"]  # 12 columns (evidence rows need 13)
    try:
        assert_cols([["h"] * 13, _bad13], 13, "selftest-negative-12col-ev")
        sys.exit("SELF-TEST FAIL: 12-column evidence row accepted")
    except SystemExit as e:
        if "col mismatch" not in str(e):
            raise
    _bad16 = ["V"] + ["x"] * 14  # 15 columns (validation_results rows need 16)
    try:
        assert_cols([["h"] * 16, _bad16], 16, "selftest-negative-15col-vr")
        sys.exit("SELF-TEST FAIL: 15-column validation_results row accepted")
    except SystemExit as e:
        if "col mismatch" not in str(e):
            raise
    try:
        assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-positive-16col")
        assert_cols([["h"] * 15, ["ok"] * 15], 15, "selftest-positive-15col")
        assert_cols([["h"] * 14, ["ok"] * 14], 14, "selftest-positive-14col")
        assert_cols([["h"] * 13, ["ok"] * 13], 13, "selftest-positive-13col")
    except SystemExit as e:
        sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
    # wording replacement: positive + missing-old negative + miscount negative
    out = _replace_checked("a纯 String/Int 取值器家族统一语义：b", MT_OLD, MT_NEW_TMPL, 1, "st")
    assert out == "a" + MT_NEW_TMPL + "b"
    for _txt, _want in (("nothing here", 1), ("xx" + MT_OLD + MT_OLD, 1)):
        try:
            _replace_checked(_txt, MT_OLD, MT_NEW_TMPL, _want, "st-neg")
            sys.exit(f"SELF-TEST FAIL: wording negative accepted ({_txt!r})")
        except SystemExit as e:
            if "WORDING REFUSAL" not in str(e):
                raise
    # project_tasks (4) surface: positive + negatives (ruling 2026-11-30)
    _pt_out = _replace_checked("a" + PT_OLD + "b", PT_OLD, PT_NEW, 1, "st-pt")
    assert _pt_out == "a" + PT_NEW + "b" and PT_OLD not in _pt_out
    for _txt, _want in (("no claim here", 1), (PT_OLD + PT_OLD, 1)):
        try:
            _replace_checked(_txt, PT_OLD, PT_NEW, _want, "st-pt-neg")
            sys.exit(f"SELF-TEST FAIL: project_tasks negative accepted ({_txt!r})")
        except SystemExit as e:
            if "WORDING REFUSAL" not in str(e):
                raise
    # descriptor resolution: positive (dual-caliber 而非 rejection) + negatives
    assert _resolve_descriptor("断言 0xf3a700 这里") == "0xf3a700"
    assert _resolve_descriptor("0xf3a700 真断言；而非 Int 族 int 描述符 0xf3a640") == "0xf3a700"
    for _txt in ("", "没有描述符", "0xf3a700 与 0xf3a640 并存均未拒绝"):
        try:
            _resolve_descriptor(_txt)
            sys.exit(f"SELF-TEST FAIL: descriptor negative accepted ({_txt!r})")
        except SystemExit as e:
            if "DESCRIPTOR REFUSAL" not in str(e):
                raise
    # type markers: every delivered phrasing family recognized, wrong type not
    _fams = [
        ("类型断言目标描述符 VA 0xf3a4c0 = string 类型描述符", "0xf3a4c0", "string", True),
        ("类型断言目标 string 描述符 0xf3a4c0 自证：ELF 直读", "0xf3a4c0", "string", True),
        ("类型断言目标 0x10c7ca0 ELF 直读 size=24/kind=reflect.Struct（=time.Time）",
         "0x10c7ca0", "time.Time", True),
        ("断言 int64 描述符 0xf3a700（kind6）而非", "0xf3a700", "int64", True),
        ("类型断言目标 ELF 直读互证：0xf3a640 runtime._type str 名 *int（剥星）",
         "0xf3a640", "int", True),
        ("描述符 0xf3a4c0 存在但类型是 int", "0xf3a4c0", "int", False),
    ]
    for _txt, _va, _ty, _want in _fams:
        assert _type_marker_ok(_txt, _va, _ty) is _want, (_txt, _ty)
    # VR cleanup: positive + negatives (already cleaned / wrong multiset /
    # wrong count / non-PASS kept row)
    def _vr_row(ts, notes="old", result="PASS"):
        return [VR_ID, "STATIC_CONSISTENCY", "PHASE", "P03", "t", "env", "bid",
                "rev", "exp", "act", result, "none", "EV", "ART", ts, notes]
    _oth1, _oth2 = ["VAL-P06-002"] + ["x"] * 15, ["VAL-P03-001"] + ["y"] * 15
    _four = [_vr_row(VR_DROP1_TS), _oth1, _vr_row(VR_DROP1_TS), _oth2,
             _vr_row(VR_DROP2_TS), _vr_row(VR_KEEP_TS)]
    _new, _ndrop = _cleanup_vr([["h"] * 16] + _four, "st")
    assert _ndrop == 3 and len(_new) == 4
    _kept = [r for r in _new[1:] if r[0] == VR_ID]
    assert len(_kept) == 1 and _kept[0][14] == VR_KEEP_TS \
        and _kept[0][15] == VR_NEW_NOTES
    assert [r for r in _new[1:] if r[0] == "VAL-P06-002"] == [_oth1]
    assert [r for r in _new[1:] if r[0] == "VAL-P03-001"] == [_oth2]
    for _tag, _rows in (
            ("already-cleaned", [["h"] * 16] + [_oth1, _vr_row(VR_KEEP_TS)]),
            ("wrong-count", [["h"] * 16] + [_vr_row(VR_KEEP_TS)]),
            ("wrong-multiset", [["h"] * 16] + [_vr_row(VR_DROP1_TS), _oth1,
                                               _vr_row(VR_DROP2_TS),
                                               _vr_row(VR_KEEP_TS)]),
            ("kept-not-pass", [["h"] * 16] + [_vr_row(VR_DROP1_TS), _oth1,
                                              _vr_row(VR_DROP1_TS),
                                              _vr_row(VR_DROP2_TS),
                                              _vr_row(VR_KEEP_TS, result="FAIL")])):
        try:
            _cleanup_vr(_rows, "st-" + _tag)
            sys.exit(f"SELF-TEST FAIL: VR negative '{_tag}' accepted")
        except SystemExit as e:
            if "WORDING REFUSAL" not in str(e):
                raise
    # VAL-P06-002 follow (ruling 2026-11-30): positive + negatives
    def _v2_row(ts, notes="old"):
        return [VAL002, "REGISTRY_DRIFT", "REPO", "", "t", "env", "bid", "rev",
                "exp", "act", "PASS", "none", "EV", "ART", ts, notes]
    _n1, _n2 = ["VAL-P03-001"] + ["y"] * 15, ["VAL-P03-003"] + ["z"] * 15
    _v2new = _follow_val002([["h"] * 16] + [_n1, _v2_row(VR_P062_TS), _n2],
                            "2026-12-31T00:00:00Z", "st")
    assert _v2new[2][14] == "2026-12-31T00:00:00Z"
    assert _v2new[2][15] == "old" + VAL002_FOLLOW
    assert _v2new[1] == _n1 and _v2new[3] == _n2
    for _tag, _rows in (
            ("missing", [["h"] * 16] + [_oth1]),
            ("duplicated", [["h"] * 16] + [_v2_row(VR_P062_TS), _v2_row(VR_P062_TS)]),
            ("wrong-pre-ts", [["h"] * 16] + [_v2_row("2026-11-30T05:00:00Z")]),
            ("already-followed", [["h"] * 16] + [_v2_row(VR_P062_TS, "x" + VAL002_FOLLOW)])):
        try:
            _follow_val002(_rows, "2026-12-31T00:00:00Z", "st-" + _tag)
            sys.exit(f"SELF-TEST FAIL: VAL-P06-002 follow negative '{_tag}' accepted")
        except SystemExit as e:
            if "WORDING REFUSAL" not in str(e):
                raise
    # distribution arithmetic: the reviewed constants compose the exact
    # descriptor segment the corrected wording embeds
    assert sum(EXPECTED_DIST.values()) == 88
    assert desc_seg_from(EXPECTED_DIST) == DESC_SEG_LIT
    print("SELF-TEST PASS: assert_cols rejects the 12-col evidence row and the "
          "15-col validation_results row and accepts well-formed rows; wording "
          "replacement positive + missing-old/miscount negatives refused; "
          "descriptor resolution: direct single-hit positive, dual-caliber 而非 "
          "rejection positive, zero-hit and two-real-hit negatives refused; type "
          "markers: five delivered phrasing families recognized, wrong type "
          "rejected; VR cleanup: positive (3 dropped, kept row re-noted, other "
          "rows byte-preserved) and four negatives (already-cleaned / wrong-count "
          "/ wrong-multiset / kept-not-PASS) refused; project_tasks (4) surface "
          "positive + missing/miscount negatives refused; VAL-P06-002 follow: "
          "positive (executed_at := anchor, marker appended, other rows "
          "untouched) and four negatives (missing / duplicated / wrong pre-state "
          "executed_at / marker already present) refused; distribution arithmetic "
          "36+13+28+9+1+1==88 composes the exact descriptor segment")
    return


# ------------------------------ verify ---------------------------------------

def run_verify():
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or byid.get(CARRIER, [""] * 16)[10] != "2" \
            or byid.get("ART-P06-036", [""] * 16)[10] != "48" \
            or NEW_ART not in byid:
        sys.exit("VERIFY FAIL: registry rows/versions not at the R1 post-state")
    fixed = open(f"{ROOT}/{SCRIPT_FIXED}", "rb").read()
    r2438, r2439 = byid[CARRIER], byid[NEW_ART]
    if r2438[9] != hashlib.sha256(fixed).hexdigest() \
            or r2438[8] != str(len(fixed)) \
            or "纯 String/Int 取值器" in fixed.decode("utf-8"):
        sys.exit("VERIFY FAIL: ART-P06-2438 v2 != patched script on disk (or "
                 "unpatched wording residual)")
    blob = open(os.path.abspath(__file__), "rb").read()
    if r2439[9] != hashlib.sha256(blob).hexdigest() or r2439[8] != str(len(blob)):
        sys.exit("VERIFY FAIL: ART-P06-2439 row does not match THIS script on disk")
    mt = read_csv(f"{ROOT}/{MT}")
    assert_cols(mt, 14, "module_tasks")
    m06 = [r for r in mt[1:] if r[0] == "MOD-006"][0]
    if MT_OLD in m06[13] or MT_NEW_TMPL.format(seg=DESC_SEG_LIT) not in m06[13] \
            or not m06[13].endswith("外审 B15-R1 两项整改闭环"):
        sys.exit("VERIFY FAIL: module_tasks MOD-006 notes not at the corrected state")
    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry")
    hit = [r for r in ev[1:] if r[0] in ev_ids()]
    if any(EV_OLD in r[12] for r in ev[1:]) \
            or sum(1 for r in hit if EV_NEW in r[12]) != 88:
        sys.exit("VERIFY FAIL: evidence_registry 88-row wording replacement")
    bt = read_csv(f"{ROOT}/{BT}")
    assert_cols(bt, 16, "batch_tasks")
    b15 = [r for r in bt[1:] if r[0] == BATCH][0]
    if BT_OLD in b15[15] or BT_NEW not in b15[15]:
        sys.exit("VERIFY FAIL: batch_tasks P06-B15 notes not corrected")
    pt = read_csv(f"{ROOT}/{PT}")
    assert_cols(pt, 15, "project_tasks")
    ptn = pt[0].index("notes")
    pb15 = [r for r in pt[1:] if r[0] == BATCH][0]
    if any(PT_OLD in r[ptn] for r in pt[1:]) or PT_NEW not in pb15[ptn]:
        sys.exit("VERIFY FAIL: project_tasks P06-B15 notes not corrected")
    ck = json.load(open(f"{ROOT}/{CK}"))
    if BT_OLD in ck.get("notes", "") or BT_NEW not in ck.get("notes", "") \
            or ck.get("last_completed_task_id") != TASK \
            or ck.get("last_session_id") != SESSION \
            or ck.get("current_batch_id") != TASK \
            or ck.get("open_issue_ids") != ["ISSUE-P06-050", "ISSUE-P06-051",
                                            "ISSUE-P06-052"] \
            or ck.get("next_session_plan") != NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint fields/wording")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if f"({SESSION}" not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest R1 paragraph")
    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results")
    p3 = [r for r in vr[1:] if r[0] == VR_ID]
    if len(p3) != 1 or p3[0][14] != VR_KEEP_TS or p3[0][15] != VR_NEW_NOTES:
        sys.exit("VERIFY FAIL: VAL-P03-002 not at the single-row post-state")
    snap = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    v2 = [r for r in vr[1:] if r[0] == VAL002]
    if len(v2) != 1 or v2[0][14] != snap.get("executed_at") \
            or not v2[0][15].endswith(VAL002_FOLLOW):
        sys.exit(f"VERIFY FAIL: {VAL002} not following the v48 snapshot "
                 f"(executed_at {v2 and v2[0][14]!r} vs snapshot "
                 f"{snap.get('executed_at')!r})")
    derive_return_types(ROOT)
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: resident validator rc={g.returncode}: {g.stdout[-300:]}")
    if snap.get("rows_total") != FINAL_ROWS or snap.get("result") != "PASS":
        sys.exit("VERIFY FAIL: snapshot rows_total/result")
    print(f"VERIFY PASS: registry {FINAL_ROWS} rows (2438 v2 == patched script "
          f"on disk, 2439 == THIS script, 036 v48); module_tasks MOD-006 notes "
          f"corrected with the derived descriptor segment; EV-P06-392..479 88/88 "
          f"reworded, zero residual; batch_tasks and project_tasks (4) claims "
          f"withdrawn; VAL-P03-002 single row @{VR_KEEP_TS} with consolidated "
          f"notes; {VAL002} executed_at follows the v48 snapshot; distribution "
          f"re-derived == {EXPECTED_DIST}; full-table validator 0 drift")


# ------------------------------ read-only prestate report --------------------

def run_check_prestate():
    """--check-prestate: report the current tree's R1 pre-state without
    writing. Exit 0 iff every check passes (production may proceed)."""
    ok = True

    def rep(name, cond, detail=""):
        nonlocal ok
        print(f"  [{'PASS' if cond else 'FAIL'}] {name}" + (f" — {detail}" if detail else ""))
        ok = ok and cond

    print(f"CHECK-PRESTATE against {ROOT}")
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar[1:]}
    rep("registry rows == 2516", len(ar) - 1 == FINAL_ROWS - 1, str(len(ar) - 1))
    rep("registry tail == ART-P06-2438", ar[-1][0] == CARRIER, ar[-1][0])
    rep("ART-P06-2439 free", NEW_ART not in byid)
    r36, r2438 = byid.get("ART-P06-036"), byid.get(CARRIER)
    rep("036 v47", r36 is not None and r36[10] == "47", r36 and r36[10])
    rep("2438 v1 sha/size pinned",
        r2438 is not None and r2438[9] == CARRIER_V1_SHA and r2438[8] == CARRIER_V1_SIZE,
        f"{r2438 and r2438[8]}/{r2438 and r2438[9][:12]}...")
    snap = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    rep("snapshot v47 2516-row 0-drift PASS",
        snap.get("rows_total") == FINAL_ROWS - 1 and snap.get("result") == "PASS"
        and snap.get("drift") == [] and snap.get("missing") == [])
    ck = json.load(open(f"{ROOT}/{CK}"))
    rep("checkpoint at P06-B15/S-20261130-004",
        ck.get("last_completed_task_id") == BATCH and ck.get("last_session_id") == "S-20261130-004"
        and ck.get("current_batch_id") == BATCH, f"{ck.get('last_completed_task_id')}/"
        f"{ck.get('last_session_id')}/{ck.get('current_batch_id')}")
    rep("open == [050,051,052], pending empty",
        ck.get("open_issue_ids") == ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052"]
        and ck.get("pending_task_ids") == [])
    rep("next_session_plan unchanged", ck.get("next_session_plan") == NEXT_PLAN)
    mt = read_csv(f"{ROOT}/{MT}")
    assert_cols(mt, 14, "module_tasks(pre)")
    m06 = [r for r in mt[1:] if r[0] == "MOD-006"]
    rep("module_tasks MOD-006 88/88 IN_PROGRESS + wording x1",
        len(m06) == 1 and (m06[0][4], m06[0][5], m06[0][9]) == ("88", "88", "IN_PROGRESS")
        and m06[0][13].count(MT_OLD) == 1,
        str(m06[0][13].count(MT_OLD)) if len(m06) == 1 else "missing")
    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(pre)")
    tgt = [r for r in ev[1:] if r[0] in ev_ids()]
    per = [r[12].count(EV_OLD) for r in tgt]
    oth = sum(r[12].count(EV_OLD) for r in ev[1:] if r[0] not in ev_ids())
    rep("EV registry 515 rows tail 479", len(ev) - 1 == 515 and ev[-1][0] == "EV-P06-479",
        f"{len(ev) - 1}/{ev[-1][0]}")
    rep("EV wording 88 rows x1 each, 0 elsewhere",
        len(tgt) == 88 and sum(per) == 88 and min(per) == max(per) == 1 and oth == 0,
        f"target-sum={sum(per)} other={oth}")
    bt = read_csv(f"{ROOT}/{BT}")
    assert_cols(bt, 16, "batch_tasks(pre)")
    cnt = sum(r[15].count(BT_OLD) for r in bt[1:])
    rep("batch_tasks wording x1", cnt == 1, str(cnt))
    pt = read_csv(f"{ROOT}/{PT}")
    assert_cols(pt, 15, "project_tasks(pre)")
    ptn = pt[0].index("notes")
    ptcnt = sum(r[ptn].count(PT_OLD) for r in pt[1:])
    rep("project_tasks wording x1", ptcnt == 1, str(ptcnt))
    rep("checkpoint wording x1", ck.get("notes", "").count(BT_OLD) == 1,
        str(ck.get("notes", "").count(BT_OLD)))
    fixed = open(f"{ROOT}/{SCRIPT_FIXED}", encoding="utf-8").read()
    rep("script wording spots A x1 + B x1",
        fixed.count(SCRIPT_OLD_A) == 1 and fixed.count(MT_OLD) == 1,
        f"A={fixed.count(SCRIPT_OLD_A)} B={fixed.count(MT_OLD)}")
    rep("script bytes == 2438 v1 registration",
        sha256(f"{ROOT}/{SCRIPT_FIXED}") == CARRIER_V1_SHA)
    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results(pre)")
    p3 = Counter(r[14] for r in vr[1:] if r[0] == VR_ID)
    rep("VR VAL-P03-002 exactly 4 rows with reviewed multiset",
        p3 == Counter({VR_DROP1_TS: 2, VR_DROP2_TS: 1, VR_KEEP_TS: 1}), str(dict(p3)))
    v2 = [r for r in vr[1:] if r[0] == VAL002]
    rep("VR VAL-P06-002 single row at the B15 pre-state, follow marker absent",
        len(v2) == 1 and v2[0][14] == VR_P062_TS and VAL002_FOLLOW not in v2[0][15],
        v2 and v2[0][14])
    live = byid
    for rel, aid in OVERLAY_PINNED:
        row = live.get(aid)
        blob = open(os.path.join(ROOT, rel), "rb").read()
        rep(f"overlay pin {rel}",
            row is not None and hashlib.sha256(blob).hexdigest() == row[9]
            and str(len(blob)) == row[8])
    print("  derivation (read-only):")
    try:
        per_types, seg = derive_return_types(ROOT)
        print(f"  [{'PASS'}] descriptor distribution {EXPECTED_DIST} (segment {seg})")
    except SystemExit as e:
        print(f"  [FAIL] derivation: {e}")
        ok = False
    print("CHECK-PRESTATE: " + ("CLEAN — production run may proceed" if ok
                                else "NOT CLEAN — fix the FAIL lines above first"))
    sys.exit(0 if ok else 1)


# ------------------------------ drills ---------------------------------------

def _overlay_test_tree(td):
    """Drill tree = git archive of the post-B15 commit + version-pinned shared
    scripts + THIS script. p06_b15_register.py arrives with the archive's
    pre-R1 bytes; its v1 registration is asserted before anything runs."""
    subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                   stdout=open(os.path.join(td, "base.tar"), "wb"))
    subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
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
    base_script = open(os.path.join(td, SCRIPT_FIXED), "rb").read()
    if hashlib.sha256(base_script).hexdigest() != CARRIER_V1_SHA \
            or str(len(base_script)) != CARRIER_V1_SIZE:
        sys.exit("ROLLBACK-TEST FAIL: archived p06_b15_register.py is not the "
                 "pinned v1 bytes (sha256/size)")
    blob = open(os.path.abspath(__file__), "rb").read()
    dst = os.path.join(td, SCRIPT_REL)
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    open(dst, "wb").write(blob)


def _write_csv(path, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)


def _assert_untouched(td, pre):
    for x in TOUCHED:
        now = open(os.path.join(td, x), "rb").read()
        assert now == pre[x], f"TOUCHED file modified: {x}"


def _run_in_tree(td, T, *extra):
    return subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                           "--root", td, *extra], capture_output=True, text=True, cwd=td)


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p06b15r1refusal-")
    try:
        # scenario a: pre-existing ART-P06-2439 carrier -> ONE-SHOT GUARD
        _overlay_test_tree(td)
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        rows.append([NEW_ART] + ["seed"] * 15)
        _write_csv(regp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-a FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr, \
            f"REFUSAL-a FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario b: module_tasks MOD-006 notes pre-patched -> PRECONDITION
        _overlay_test_tree(td)
        mtp = os.path.join(td, MT)
        rows = read_csv(mtp)
        for r_ in rows[1:]:
            if r_[0] == "MOD-006":
                r_[13] = r_[13].replace(MT_OLD, MT_NEW_TMPL.format(seg=DESC_SEG_LIT))
        _write_csv(mtp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-b FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRECONDITION REFUSAL" in r.stderr, \
            f"REFUSAL-b FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario c: VR VAL-P03-002 already single-row -> PRECONDITION
        _overlay_test_tree(td)
        vrp = os.path.join(td, VR)
        rows, _ = _cleanup_vr(read_csv(vrp), "refusal-c")
        _write_csv(vrp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-c FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRECONDITION REFUSAL" in r.stderr, \
            f"REFUSAL-c FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario d: project_tasks (4) claim pre-patched -> PRECONDITION
        _overlay_test_tree(td)
        ptp = os.path.join(td, PT)
        rows = read_csv(ptp)
        for r_ in rows[1:]:
            if r_[0] == BATCH:
                r_[14] = r_[14].replace(PT_OLD, PT_NEW)
        _write_csv(ptp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-d FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRECONDITION REFUSAL" in r.stderr, \
            f"REFUSAL-d FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario e: VAL-P06-002 executed_at already following -> PRECONDITION
        _overlay_test_tree(td)
        vrp = os.path.join(td, VR)
        rows = read_csv(vrp)
        for r_ in rows[1:]:
            if r_[0] == VAL002:
                r_[14] = T
        _write_csv(vrp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-e FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRECONDITION REFUSAL" in r.stderr, \
            f"REFUSAL-e FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        print("REFUSAL-TEST PASS: pre-seeded ART-P06-2439 carrier -> ONE-SHOT "
              "GUARD refusal; module_tasks MOD-006 notes pre-patched -> "
              "PRECONDITION REFUSAL (wording old-text gone); VAL-P03-002 "
              "pre-cleaned -> PRECONDITION REFUSAL (row count 1 != 4); "
              "project_tasks (4) claim pre-patched -> PRECONDITION REFUSAL; "
              "VAL-P06-002 executed_at pre-set to the anchor -> PRECONDITION "
              "REFUSAL (not at the pinned B15 pre-state); all five runs left "
              "every TOUCHED file byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def _norm_tree_bytes(blob, tree):
    return blob.replace(tree.encode(), b"<TREE>")


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p06b15r1rollback-a-")
    prod_ran = None
    td_b = None
    try:
        live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
        row = live.get(NEW_ART)
        prod_ran = (row is not None
                    and row[6] == SCRIPT_REL
                    and hashlib.sha256(open(os.path.abspath(__file__), "rb").read())
                    .hexdigest() == row[9])
        if not prod_ran:
            # pre-production: production-tree equality is impossible (the R1 is
            # not registered yet) — assert determinism across two independent
            # drill trees instead, and say so in the PASS line
            td_b = tempfile.mkdtemp(prefix="p06b15r1rollback-b-")
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        base_counts = {x: len(base[x].splitlines()) for x in
                       (REG, EVREG, MT, BT, SH, VR)}
        assert base_counts[REG] == FINAL_ROWS, base_counts
        # round 1: injected final-gate failure -> byte-level rollback
        r1 = _run_in_tree(td, T, "--inject-final-gate")
        assert r1.returncode != 0, "ROLLBACK-TEST FAIL: injected run exited 0"
        _assert_untouched(td, base)
        for x, n in base_counts.items():
            assert len(open(os.path.join(td, x), "rb").read().splitlines()) == n, \
                f"ROLLBACK-TEST FAIL: row count changed: {x}"
        # round 2: clean retry -> success; then the tree's own post-state
        # --verify must PASS in both modes (full post-R1 state in either case;
        # this in-tree verify is what catches a missed Phase-1 transform that
        # determinism comparison alone cannot see)
        r2 = _run_in_tree(td, T)
        assert r2.returncode == 0, f"ROLLBACK-TEST FAIL: retry failed: {r2.stderr[-600:]}"
        rv = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL),
                             "--root", td, "--verify"],
                            capture_output=True, text=True, cwd=td)
        assert rv.returncode == 0, \
            f"ROLLBACK-TEST FAIL: in-tree --verify failed: {rv.stderr[-600:]}"
        if prod_ran:
            for rel in TOUCHED:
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
        else:
            _overlay_test_tree(td_b)
            r2b = _run_in_tree(td_b, T)
            assert r2b.returncode == 0, \
                f"ROLLBACK-TEST FAIL: determinism tree run failed: {r2b.stderr[-600:]}"
            for rel in TOUCHED:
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
                    ra = list(csv.reader(_norm_tree_bytes(ta, td).decode().splitlines()))
                    rb = list(csv.reader(_norm_tree_bytes(tb, td_b).decode().splitlines()))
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
                if ta != tb:
                    ta2 = _norm_tree_bytes(ta, td)
                    tb2 = _norm_tree_bytes(tb, td_b)
                    assert ta2 == tb2, f"ROLLBACK-TEST FAIL: determinism diff: {rel}"
        # round 3: one-shot guard rerun refusal
        r3 = _run_in_tree(td, T)
        assert r3.returncode != 0, "RERUN-TEST FAIL: rerun exited 0"
        assert "ONE-SHOT GUARD" in r3.stderr, \
            f"RERUN-TEST FAIL: guard message missing ({r3.stderr[-400:]})"
        if prod_ran:
            print("ROLLBACK-TEST PASS: injected final-gate failure rolled back every TOUCHED "
                  "file byte-identically and preserved row counts; clean retry succeeded with "
                  "the tree's own post-state --verify PASS; changeset byte-equal to the "
                  "production tree (root_used/path normalization only); third run refused by "
                  "the one-shot guard")
        else:
            print("ROLLBACK-TEST PASS (PRE-PRODUCTION MODE): injected final-gate failure "
                  "rolled back every TOUCHED file byte-identically and preserved row counts; "
                  "clean runs succeeded in two independent drill trees with byte-identical "
                  "changesets and in-tree post-state --verify PASS in tree A (determinism "
                  "proxy — production-tree equality deferred until the R1 is registered; "
                  "root/path normalization only; includes the patched "
                  "p06_b15_register.py bytes and the v2/v2439/036-v48 registry rows); "
                  "third run refused by the one-shot guard")
    finally:
        shutil.rmtree(td, ignore_errors=True)
        if td_b is not None:
            shutil.rmtree(td_b, ignore_errors=True)


# ---------------------------------- main ------------------------------------

def main():
    global ROOT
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
    ar0 = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar0, 16, "artifact_registry(pre)")
    reg_byid = {r[0]: r for r in ar0[1:]}

    if "--verify" in args:
        run_verify()
        return
    if "--check-prestate" in args:
        run_check_prestate()
        return

    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit("usage: p06_b15_r1_register.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert iso_ok(T), T
    TODAY = T[:10]

    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    if "--test-rollback" in args:
        run_test_rollback(T)
        return
    inject_gate = "--inject-final-gate" in args

    MT_NEW = MT_NEW_TMPL.format(seg=DESC_SEG_LIT)

    # ---- ONE-SHOT pre-flight: record classes + markers, BEFORE any write ----
    _hits = []
    if any(r and r[0] == NEW_ART for r in ar0[1:]):
        _hits.append(f"artifact_registry: {NEW_ART}")
    _c38 = reg_byid.get(CARRIER)
    if _c38 is not None and _c38[10] == "2":
        _hits.append(f"artifact_registry: {CARRIER} already v2")
    if any(r and r[0] == SESSION for r in read_csv(f"{ROOT}/{SH}")[1:]):
        _hits.append(f"session_history: {SESSION}")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if _ck0.get("last_completed_task_id") == TASK:
        _hits.append(f"checkpoint: last_completed_task_id already {TASK}")
    if f"P06-B15-R1（{SESSION}" in _ck0.get("notes", "") \
            or f"({SESSION}" in _mf0.get("notes", ""):
        _hits.append("checkpoint/manifest: P06-B15-R1 paragraph already present")
    _mt0 = read_csv(f"{ROOT}/{MT}")
    assert_cols(_mt0, 14, "module_tasks(pre)")
    _m06 = [r for r in _mt0[1:] if r and r[0] == "MOD-006"]
    _ev0 = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(_ev0, 13, "evidence_registry(pre)")
    _bt0 = read_csv(f"{ROOT}/{BT}")
    assert_cols(_bt0, 16, "batch_tasks(pre)")
    _b15 = [r for r in _bt0[1:] if r and r[0] == BATCH]
    _pt0 = read_csv(f"{ROOT}/{PT}")
    assert_cols(_pt0, 15, "project_tasks(pre)")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    # wording surfaces are deliberately NOT guard classes: a half-applied state
    # (corrected notes without the registry row) is caught by the precondition
    # layer below, which requires every old-text count to be intact
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: continue exactly from the P06-B15 state ----
    if _ck0.get("last_completed_task_id") != BATCH \
            or _ck0.get("current_batch_id") != BATCH \
            or _ck0.get("last_session_id") != "S-20261130-004":
        sys.exit(f"PRECONDITION REFUSAL: checkpoint not at the P06-B15 state "
                 f"(last={_ck0.get('last_completed_task_id')}, "
                 f"batch={_ck0.get('current_batch_id')}, "
                 f"session={_ck0.get('last_session_id')})")
    if _ck0.get("pending_task_ids") != [] \
            or _ck0.get("open_issue_ids") != ["ISSUE-P06-050", "ISSUE-P06-051",
                                              "ISSUE-P06-052"]:
        sys.exit(f"PRECONDITION REFUSAL: pending/open drifted "
                 f"(pending={_ck0.get('pending_task_ids')}, "
                 f"open={_ck0.get('open_issue_ids')})")
    if _ck0.get("next_session_plan") != NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint next_session_plan drifted")
    _r036 = reg_byid.get("ART-P06-036")
    if _r036 is None or _r036[10] != "47":
        sys.exit(f"PRECONDITION REFUSAL: 036 snapshot version "
                 f"{_r036 and _r036[10]} != 47")
    if len(ar0) - 1 != FINAL_ROWS - 1 or ar0[-1][0] != CARRIER:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={ar0[-1][0]}; expected "
                 f"{FINAL_ROWS - 1} / {CARRIER})")
    if NEW_ART in reg_byid:
        sys.exit(f"PRECONDITION REFUSAL: {NEW_ART} not free")
    if _c38 is None or _c38[9] != CARRIER_V1_SHA or _c38[8] != CARRIER_V1_SIZE \
            or _c38[10] != "1":
        sys.exit(f"PRECONDITION REFUSAL: {CARRIER} row not at the pinned v1 state "
                 f"(sha={_c38 and _c38[9][:12]}..., size={_c38 and _c38[8]}, "
                 f"ver={_c38 and _c38[10]})")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}"))
    if _snap0.get("rows_total") != FINAL_ROWS - 1 or _snap0.get("result") != "PASS" \
            or _snap0.get("drift") != [] or _snap0.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: VAL-P06-002 snapshot state drifted "
                 f"(rows_total={_snap0.get('rows_total')}, result={_snap0.get('result')}; "
                 f"expected v47 {FINAL_ROWS - 1}-row 0-drift PASS)")
    for rel, aid in OVERLAY_PINNED:
        row = reg_byid.get(aid)
        blob = open(os.path.join(ROOT, rel), "rb").read()
        if row is None or hashlib.sha256(blob).hexdigest() != row[9] \
                or str(len(blob)) != row[8]:
            sys.exit(f"PRECONDITION REFUSAL: shared script {rel} does not match "
                     f"registry row {aid}")
    if len(_ev0) - 1 != 515 or _ev0[-1][0] != "EV-P06-479":
        sys.exit(f"PRECONDITION REFUSAL: evidence_registry state drifted "
                 f"(rows={len(_ev0) - 1}, tail={_ev0[-1][0]}; expected 515 / EV-P06-479)")
    if len(_m06) != 1 or (_m06[0][4], _m06[0][5], _m06[0][9]) != ("88", "88", "IN_PROGRESS"):
        sys.exit(f"PRECONDITION REFUSAL: module_tasks MOD-006 not at the "
                 f"88/88 IN_PROGRESS state ({_m06})")
    if not _b15:
        sys.exit("PRECONDITION REFUSAL: batch_tasks P06-B15 row missing")

    # ---- wording pre-state (old text missing / miscounted -> REFUSE) ----
    if _m06[0][13].count(MT_OLD) != 1:
        sys.exit(f"PRECONDITION REFUSAL: module_tasks MOD-006 wording count "
                 f"{_m06[0][13].count(MT_OLD)} != 1")
    _ev_tgt = [r for r in _ev0[1:] if r[0] in ev_ids()]
    _ev_per = [r[12].count(EV_OLD) for r in _ev_tgt]
    _ev_oth = sum(r[12].count(EV_OLD) for r in _ev0[1:] if r[0] not in ev_ids())
    if len(_ev_tgt) != 88 or sum(_ev_per) != 88 or min(_ev_per) != max(_ev_per) == 1 \
            or _ev_oth != 0:
        sys.exit(f"PRECONDITION REFUSAL: evidence_registry wording state drifted "
                 f"(target rows {len(_ev_tgt)}, per-row counts {min(_ev_per)}.."
                 f"{max(_ev_per)}, other-row hits {_ev_oth}; expected 88 rows x1, 0 elsewhere)")
    if sum(r[15].count(BT_OLD) for r in _bt0[1:]) != 1:
        sys.exit(f"PRECONDITION REFUSAL: batch_tasks wording count "
                 f"{sum(r[15].count(BT_OLD) for r in _bt0[1:])} != 1")
    assert _pt0[0].index("notes") == 14
    if sum(r[14].count(PT_OLD) for r in _pt0[1:]) != 1:
        sys.exit(f"PRECONDITION REFUSAL: project_tasks wording count "
                 f"{sum(r[14].count(PT_OLD) for r in _pt0[1:])} != 1")
    _v2 = [r for r in _vr0[1:] if r[0] == VAL002]
    if len(_v2) != 1 or _v2[0][14] != VR_P062_TS or VAL002_FOLLOW in _v2[0][15]:
        sys.exit(f"PRECONDITION REFUSAL: {VAL002} not at the pinned B15 pre-state "
                 f"(rows={len(_v2)}, executed_at={_v2 and _v2[0][14]!r}, "
                 f"marker={'present' if _v2 and VAL002_FOLLOW in _v2[0][15] else 'absent'})")
    if _ck0.get("notes", "").count(BT_OLD) != 1:
        sys.exit(f"PRECONDITION REFUSAL: checkpoint wording count "
                 f"{_ck0.get('notes', '').count(BT_OLD)} != 1")
    _fixed0 = open(f"{ROOT}/{SCRIPT_FIXED}", encoding="utf-8").read()
    if _fixed0.count(SCRIPT_OLD_A) != 1 or _fixed0.count(MT_OLD) != 1:
        sys.exit(f"PRECONDITION REFUSAL: script wording spots A/B counts "
                 f"{_fixed0.count(SCRIPT_OLD_A)}/{_fixed0.count(MT_OLD)} != 1/1")
    if sha256(f"{ROOT}/{SCRIPT_FIXED}") != CARRIER_V1_SHA:
        sys.exit("PRECONDITION REFUSAL: script bytes drifted from the 2438 v1 "
                 "registration")
    _p3 = [r for r in _vr0[1:] if r[0] == VR_ID]
    if Counter(r[14] for r in _p3) != Counter({VR_DROP1_TS: 2, VR_DROP2_TS: 1,
                                               VR_KEEP_TS: 1}):
        sys.exit(f"PRECONDITION REFUSAL: {VR_ID} rows {len(_p3)} / executed_at "
                 f"multiset {dict(Counter(r[14] for r in _p3))} drifted")

    # ================= Phase 1: read-only build =================
    per_types, seg = derive_return_types(ROOT)
    assert seg == DESC_SEG_LIT
    MT_NEW_CHECK = MT_NEW_TMPL.format(seg=seg)
    assert MT_NEW_CHECK == MT_NEW

    # ---- module_tasks: MOD-006 notes erratum + tail closure marker ----
    new_mt = [row[:] for row in _mt0]
    m06i = [i for i, r in enumerate(new_mt) if r and r[0] == "MOD-006"][0]
    new_mt[m06i][13] = _replace_checked(new_mt[m06i][13], MT_OLD, MT_NEW, 1,
                                        "module_tasks MOD-006")
    new_mt[m06i][13] += "；外审 B15-R1 两项整改闭环"
    assert MT_OLD not in new_mt[m06i][13]

    # ---- evidence_registry: 88 EV rows, per-row count-asserted ----
    new_ev = [row[:] for row in _ev0]
    _n_ev = 0
    for r in new_ev[1:]:
        if r[0] in ev_ids():
            r[12] = _replace_checked(r[12], EV_OLD, EV_NEW, 1, f"EV {r[0]}")
            _n_ev += 1
    assert _n_ev == 88, _n_ev
    assert sum(r[12].count(EV_OLD) for r in new_ev[1:]) == 0

    # ---- batch_tasks: P06-B15 notes (4) claim withdrawal ----
    new_bt = [row[:] for row in _bt0]
    b15i = [i for i, r in enumerate(new_bt) if r and r[0] == BATCH][0]
    new_bt[b15i][15] = _replace_checked(new_bt[b15i][15], BT_OLD, BT_NEW, 1,
                                        "batch_tasks P06-B15 (4)")

    # ---- project_tasks: P06-B15 notes (4) same-source claim (ruling 2026-11-30) ----
    new_pt = [row[:] for row in _pt0]
    pti = [i for i, r in enumerate(new_pt) if r and r[0] == BATCH][0]
    new_pt[pti][14] = _replace_checked(new_pt[pti][14], PT_OLD, PT_NEW, 1,
                                       "project_tasks P06-B15 (4)")
    assert sum(r[14].count(PT_OLD) for r in new_pt[1:]) == 0

    # ---- validation_results: VAL-P03-002 single-row policy + VAL-P06-002 follow ----
    new_vr, _ndrop = _cleanup_vr(_vr0, "validation_results")
    assert _ndrop == 3
    new_vr = _follow_val002(new_vr, T, "validation_results")
    assert [r for r in new_vr[1:] if r[0] not in (VR_ID, VAL002)] == \
        [r for r in _vr0[1:] if r[0] not in (VR_ID, VAL002)], "non-target VR rows changed"
    _v2new = [r for r in new_vr[1:] if r[0] == VAL002][0]
    _v2old = [r for r in _vr0[1:] if r[0] == VAL002][0]
    assert _v2new[:14] == _v2old[:14] and _v2new[14] == T \
        and _v2new[15] == _v2old[15] + VAL002_FOLLOW
    assert len(new_vr) == len(_vr0) - 3

    # ---- script patch: both wording spots -> the full corrected description ----
    patched = _replace_checked(_fixed0, SCRIPT_OLD_A, MT_NEW, 1, "script spot A")
    patched = _replace_checked(patched, MT_OLD, MT_NEW, 1, "script spot B")
    assert "纯 String/Int 取值器" not in patched
    assert patched.count("B15-R1 勘误：返回类型") == 2
    patched_blob = patched.encode("utf-8")

    # ---- session_history S-20261130-005 ----
    FIDS_TXT = "MOD-006 intid 88 函数（EV-P06-392..479；仅措辞勘误，分析事实零改动）"
    new_sh = [row[:] for row in read_csv(f"{ROOT}/{SH}")]
    assert_cols(new_sh, 14, "session_history(pre)")
    new_sh.append([SESSION, TODAY,
                   "P06-B15-R1 外审两项整改落地：家族描述勘误（六类返回类型+缺省分化）+"
                   "VAL-P03-002 单行策略整理",
                   "P06", BATCH + ";P06-B15-R1", FIDS_TXT,
                   "外审（GitHub 静态审核，HEAD 539ea49）判 B15 暂不通过，两项整改一次事务"
                   "闭环。①家族描述勘误（整改①）：88 函数并非「纯 String/Int 取值器家族」——"
                   "返回类型 string/int/int64/bool/float64/time.Time 六种并存，断言描述符 "
                   f"{seg}（分布由 88 份 evidence.json 逐份机械推导并断言合计==88、各值吻合，"
                   "不符即拒收）；缺省行为分化：多数零值回退，例外 IsRetrievalEmptyBool/"
                   "IsPrivateBool/IsContentFilterBool 缺省 true、HttpCodeInt 缺省 200、"
                   "InitTime 回退 time.Now、ApiKeyShortString min(len,16) 截断、"
                   "ParamMessageOuterString 双键、PotVarString 拼接键（8 例外函数的类型"
                   "一致性机械断言）。修正面（实测替换计数 module_tasks 1/EV 88/batch_tasks 1/"
                   "project_tasks 1/checkpoint 1/脚本 2，旧文本缺失或计数"
                   "不符即拒）：module_tasks MOD-006 notes 统一语义段替换+尾部并入「外审 "
                   "B15-R1 两项整改闭环」；evidence_registry EV-P06-392..479 88 行 notes "
                   "逐行替换（全表 0 残留）；batch_tasks P06-B15 notes ④「纯取值器、零值"
                   "回退一致、整包模板化」表述撤换；project_tasks P06-B15 notes ④「intid "
                   "整包模板化重建」同源同险一并撤换（team-lead 裁决 2026-11-30）；"
                   "checkpoint notes 同句替换；"
                   "p06_b15_register.py 两处模板（MODULE_EV_NOTES+module_tasks notes）按"
                   "同口径修正→ART-P06-2438 升 v2（sha/size 实算，reg==disk）。②"
                   f"VAL-P03-002 单行策略整理（整改②，ISSUE-P06-024）：删除 03:59:59Z×2 与 "
                   "04:03:01Z 三行跨时点重复，仅保留 04:35:34Z 唯一有效记录并重写 notes"
                   "（移除沿革入档）；其余行除 VAL-P06-002 executed_at 耦合更新（跟随 v48 "
                   "快照=锚点，notes 加「executed_at 跟随 v48 快照（B15-R1）」，"
                   "ISSUE-P06-024 单行跟随策略、team-lead 裁决 2026-11-30）外逐行零触碰。"
                   "登记：ART-P06-2438 v2/ART-P06-2439"
                   "（本脚本）/036 v48（2517 行，snapshot gate 0 drift）。分析事实、函数"
                   "身份与逐函数报告文件零改动。外审范围声明照录：GitHub 静态审核：未本地"
                   "重跑验证器、未逐函数独立复核。",
                   f"{SCRIPT_REL};{SCRIPT_FIXED};tracking/csv/module_tasks.csv;"
                   "tracking/csv/evidence_registry.csv;tracking/csv/batch_tasks.csv;"
                   "tracking/csv/validation_results.csv;"
                   "automation/validators/p06_registry_validation.json;"
                   "tracking/csv/*.csv;tracking/session/session_checkpoint.json;"
                   "config/project_manifest.json",
                   "0", "0",
                   "本批零新增 issue；既有 ISSUE-P06-050/051/052 保持 OPEN",
                   f"{ROOT}/tracking/session/session_checkpoint.json",
                   NEXT_PLAN,
                   "复现命令：python3 automation/scripts/p06_b15_r1_register.py --self-test、"
                   "--verify、--check-prestate 与 --test-no-post-envelope-exit（应 PASS）；"
                   "--test-refusal 与 --test-rollback（主检出，依赖 git 历史 "
                   + BASE_COMMIT[:7] + "，应 PASS）；python3 automation/validators/"
                   "p06_validate_registry.py（应 PASS 2517 行）；描述符分布复算：88 份 "
                   "analysis/function_reports/FUNC-0xd1*/evidence.json 断言描述符 "
                   "0xf3a4c0×36/0xf3a640×13/0xf3a700×28/0xf3a500×9/0xf3a600×1/0x10c7ca0×1"
                   "（==88）；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"])
    assert_cols(new_sh, 14, "session_history(new)")

    # ---- checkpoint: notes (4) same claim withdrawn, then the R1 paragraph ----
    _ck_notes = _replace_checked(_ck0.get("notes", ""), BT_OLD, BT_NEW, 1,
                                 "checkpoint notes")
    assert BT_OLD not in _ck_notes and BT_NEW in _ck_notes

    # ---- checkpoint / manifest ----
    new_ck = json.loads(json.dumps(_ck0))
    new_mf = json.loads(json.dumps(_mf0))
    new_ck["status"] = "P06_IN_PROGRESS"
    new_ck["current_phase"] = "P06_IN_PROGRESS"
    new_ck["last_session_id"] = SESSION
    new_ck["last_completed_task_id"] = TASK
    new_ck["current_batch_id"] = TASK
    new_ck["current_module_id"] = "MOD-006"
    new_ck["pending_task_ids"] = []
    new_ck["open_issue_ids"] = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052"]
    new_ck["last_checkpoint_time"] = T
    new_ck["next_session_plan"] = NEXT_PLAN
    new_ck["notes"] = (_ck_notes +
     f" P06-B15-R1（{SESSION}，{TODAY}）：外审（GitHub 静态审核，HEAD 539ea49）两项整改闭环。"
     f"①家族描述勘误（整改①）：module_tasks MOD-006/evidence_registry 88 行/batch_tasks ④/"
     f"project_tasks ④/session_checkpoint/p06_b15_register.py 两处的「纯 String/Int 取值器"
     f"家族」及同源「整包模板化重建」概括统一修正为 "
     f"Context 键读取取值器家族——返回类型 string/int/int64/bool/float64/time.Time 六种并存"
     f"（断言描述符 {seg}，分布由 88 份 evidence.json 机械推导断言合计==88，不符即拒收）；"
     f"缺省行为分化：多数零值回退，例外 IsRetrievalEmptyBool/IsPrivateBool/IsContentFilterBool "
     f"缺省 true、HttpCodeInt 缺省 200、InitTime 回退 time.Now、ApiKeyShortString min(len,16) "
     f"截断、ParamMessageOuterString 双键、PotVarString 拼接键；P07 重建须按类型分族+缺省分化"
     f"模板化（88 行 EV 仅 notes 措辞替换，分析事实与逐函数报告零改动）。②VAL-P03-002 单行策略"
     f"整理（整改②，ISSUE-P06-024）：删除 03:59:59Z×2 与 04:03:01Z 三行跨时点重复，仅保留 "
     f"04:35:34Z 唯一有效记录并重写 notes（移除沿革入档）；其余行除 VAL-P06-002 executed_at "
     f"耦合更新（跟随 v48 快照=锚点，notes 加随记；单行跟随策略，team-lead 裁决 2026-11-30）外"
     f"零触碰。登记：ART-P06-2438 v2"
     f"（p06_b15_register.py 措辞勘误后重登记，sha/size 实算）/ART-P06-2439（本 R1 脚本）/036 v48"
     f"（2517 行 0 drift）。外审范围声明照录：GitHub 静态审核：未本地重跑验证器、未逐函数独立复核。")

    new_mf["status"] = "P06_IN_PROGRESS"
    new_mf["notes"] = (new_mf.get("notes", "") +
     f" P06-B15-R1 ({SESSION}, {TODAY}): both external-review findings (GitHub static "
     f"review at HEAD 539ea49) closed in one transaction. (1) Family-description erratum: "
     f"the \"pure String/Int getter family\" wording in module_tasks MOD-006, the 88 "
     f"EV-P06-392..479 rows, batch_tasks note (4), project_tasks note (4) (same-source "
     f"\"intid integral template rebuild\" claim, team-lead ruling 2026-11-30), the session "
     f"checkpoint and two spots of "
     f"p06_b15_register.py is corrected to Context-key getter family - return types "
     f"string/int/int64/bool/float64/time.Time six-way (assertion descriptors {seg}; "
     f"distribution mechanically derived from the 88 evidence.json files and asserted == 88, "
     f"refusal on any mismatch); default behavior diverges (most zero-value fallback; "
     f"exceptions: IsRetrievalEmptyBool/IsPrivateBool/IsContentFilterBool default true, "
     f"HttpCodeInt default 200, InitTime falls back to time.Now, ApiKeyShortString truncates "
     f"to min(len,16), ParamMessageOuterString dual keys, PotVarString concatenated keys); "
     f"P07 reconstruction must template per type family + default divergence (88 EV rows: "
     f"notes wording replacement only; analysis facts and per-function report files "
     f"untouched). (2) VAL-P03-002 single-row policy (ISSUE-P06-024): the three historical "
     f"duplicate rows (03:59:59Z x2, 04:03:01Z) removed; the 04:35:34Z row kept as the only "
     f"valid record with the removal history in its notes; every other row untouched except "
     f"the VAL-P06-002 executed_at coupling (follows the freshly generated v48 snapshot = "
     f"the anchor, notes gain the follow marker; the ISSUE-P06-024 single-row-follow policy "
     f"every batch followed, team-lead ruling 2026-11-30). "
     f"Registry: ART-P06-2438 v2 (p06_b15_register.py re-registered after the wording "
     f"erratum, sha/size recomputed), ART-P06-2439 (this R1 script), 036 v48 (2517 rows, "
     f"0 drift). Review-scope declaration quoted: GitHub static review: validators NOT "
     f"re-executed locally, no per-function independent re-review.")

    # ============ Transaction: phases + final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: patched script + reworded CSVs + registry (2438 v2 + 2439) + snapshot gate ----
        p06_txn.atomic_write(f"{ROOT}/{SCRIPT_FIXED}", patched_blob)
        assert hashlib.sha256(open(f"{ROOT}/{SCRIPT_FIXED}", "rb").read()).hexdigest() \
            == hashlib.sha256(patched_blob).hexdigest()
        p06_txn.atomic_write(f"{ROOT}/{EVREG}", p06_txn.rows_to_bytes(new_ev))
        assert_cols(read_csv(f"{ROOT}/{EVREG}"), 13, "evidence_registry(final)")
        p06_txn.atomic_write(f"{ROOT}/{MT}", p06_txn.rows_to_bytes(new_mt))
        assert_cols(read_csv(f"{ROOT}/{MT}"), 14, "module_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{BT}", p06_txn.rows_to_bytes(new_bt))
        assert_cols(read_csv(f"{ROOT}/{BT}"), 16, "batch_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{PT}", p06_txn.rows_to_bytes(new_pt))
        assert_cols(read_csv(f"{ROOT}/{PT}"), 15, "project_tasks(final)")

        new_ar = [row[:] for row in ar0]
        byid = {r[0]: i for i, r in enumerate(new_ar)}
        i38 = byid[CARRIER]
        assert new_ar[i38][10] == "1", new_ar[i38][10]
        _b = open(f"{ROOT}/{SCRIPT_FIXED}", "rb").read()
        new_ar[i38][8] = str(len(_b))
        new_ar[i38][9] = hashlib.sha256(_b).hexdigest()
        new_ar[i38][10] = "2"
        new_ar[i38][11] = T
        new_ar[i38][12] = SESSION
        new_ar[i38][13] += ("；v2（P06-B15-R1/" + SESSION + " 外审整改①措辞勘误）："
                            "MODULE_EV_NOTES 与 module_tasks 模板两处「纯 String/Int 取值器家族」"
                            "概括修正为 Context 键读取取值器家族（返回类型/缺省行为多类分化，"
                            "分布由交付件机械推导断言），与已登记 88 行 EV 勘误同口径；"
                            "sha/size 随写入重算")
        new_ar[i38][14] = "VERIFIED"
        _p = os.path.abspath(__file__)
        new_ar.append([NEW_ART, TASK, BATCH, "", "", "REMEDIATION_SCRIPT",
                       SCRIPT_REL, "PYTHON",
                       str(os.path.getsize(_p)), sha256(_p),
                       "1", T, SESSION,
                       ("P06-B15-R1 外审整改登记脚本（两项一次事务）：①家族描述勘误——"
                        "module_tasks MOD-006 1 处/evidence_registry EV-P06-392..479 88 行/"
                        "batch_tasks ④/project_tasks ④（同源「整包模板化重建」一并撤换，"
                        "team-lead 裁决 2026-11-30）/session_checkpoint/p06_b15_register.py 两处"
                        "「纯 String/Int 取值器家族」表述修正，返回类型六种并存分布（" + seg + "）"
                        "由 88 份 evidence.json 机械推导并断言==88（不符即拒收），缺省行为"
                        "分化 8 例外函数类型一致性机械断言；②VAL-P03-002 单行整理"
                        "（ISSUE-P06-024）——删除 03:59:59Z×2+04:03:01Z 三行仅留 04:35:34Z "
                        "唯一有效记录，其余行除 VAL-P06-002 executed_at 耦合更新（跟随 v48 "
                        "快照=锚点）外零触碰；ART-P06-2438 v2 重登记+036 v48（2517 行 "
                        "0 drift）；事务载体：最终门禁在包络内+包络外零验证器；自带分布推导"
                        "拒收/措辞替换计数断言/VR 整理与跟随负测/拒绝与回滚演练；分析事实与"
                        "逐函数报告零触碰"),
                       "VERIFIED", "ART-P06-035;ART-P06-046"])
        assert len(new_ar) - 1 == FINAL_ROWS, (len(new_ar) - 1, FINAL_ROWS)
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, FINAL_ROWS, T)

        # ---- Phase 3: remaining tracking files ----
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/{CK}",
                             json.dumps(new_ck, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/{MF}",
                             json.dumps(new_mf, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")

        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r36 = new_ar[byid2["ART-P06-036"]]
        assert r36[10] == "47", r36[10]
        r36[8] = str(os.path.getsize(snap_path))
        r36[9] = sha256(snap_path)
        r36[10] = "48"
        r36[11] = T
        r36[12] = SESSION
        r36[13] = ("VAL-P06-002 验证记录（v48：P06-B15-R1 最终文件集重生成，行数=提交树登记行数，"
                   "与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 "
                   "035 v3 描述与 ISSUE-P06-014）")
        r36[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate_rc = 1  # test-only injection (identical production code path)
        if not inject_gate:
            gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                                  capture_output=True, text=True)
            gate_rc = gate.returncode
            if gate_rc != 0:
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b15r1gate-"), "gate.json")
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
    print(f"OK P06-B15-R1 records written with anchor {T} (session {SESSION})")
    print(f"  finding 1: family wording corrected (module_tasks 1 / EV 88 / "
          f"batch_tasks 1 / project_tasks 1 / checkpoint 1 / script 2; derived "
          f"distribution {EXPECTED_DIST}, segment {seg}); ART-P06-2438 v2 (reg==disk)")
    print(f"  finding 2: VAL-P03-002 4 rows -> 1 ({VR_KEEP_TS} kept, notes "
          f"consolidated; 3 historical rows removed; {VAL002} executed_at "
          f"follows the v48 snapshot (= anchor) with the follow marker; every "
          f"other row untouched)")
    print(f"  {NEW_ART} carrier; registry rows_total={FINAL_ROWS}; 036 v48 "
          f"(gate-validated, 0 drift); VAL-P06-002 snapshot executed_at={T}; "
          f"checkpoint/manifest R1 paragraphs; session_history {SESSION}; "
          f"open issues 050/051/052 kept")


if __name__ == "__main__":
    main()
