#!/usr/bin/env python3
"""P06-B16-R1 registration: the single external-review condition against
P06-B16 (GitHub static review at HEAD ae7f260; verdict "conditionally passed")
closed as a LIGHTWEIGHT record-plane transaction — one issue appended, record
surfaces updated, ZERO artifact/snapshot changes.

THE CONDITION. The B16 review required formal tracking of the
FUNC-0xd30ee0 sse.(*Server).Publish return-signature contradiction (already
on file as analysis.md open item 1, the group-b analysis): DWARF prototype has
no ~r0 return and RTTI shows no return, yet the machine code (E2) proves a
returned error — the nil-stream branch constructs fmt.Errorf("stream nil,id:
%s", id) (format string VA 0x10ff5ee, len 17, rodata-verified; convTstring
@0xd30fb2 + Errorf @0xd30fe1, RAX/RBX double-word) — and the select success
branch passes selectgo's (chosen, recvOK) straight through as the function
return registers with no following instruction (chosen=0 on a successful send
coincides with {0,0}=nil error — an ABI coincidence, not a typed return).
All 20 call sites (7 callers, all chat_service) discard the return value
(sampled processMain@0xe07e87 XOR EAX,EAX after CALL, E3). Disposition: P07/R03
rebuilds with error-return semantics and marks R_NEEDS_REVIEW; the source-level
signature must not be finalized from this evidence alone (E4 upstream check
pending). With this issue registered B16 closes: closure wording = review PASS
+ ISSUE-P06-055 registered.

Also recorded verbatim with the closure: the review's confirmations (the 345
rel32 bidirectional verification logic is complete; the exclusive-end
direct-equal caliber is correct, no legacy +1 caliber; no default-A confidence
carry-over; the status plane is reasonable — MOD-038 IN_PROGRESS placement and
ISSUE-P06-050/051/052 not wrongly closed) and its scope declaration (GitHub
static review: validators NOT re-executed locally, no per-function ELF
re-review). The concurrency leads (process in-place mutation / blocking send /
EventLog unbounded growth) stay static conclusions, not pre-judged.

Record surface (zero ART/EV rows, zero snapshot regeneration):
  - issue_tracker.csv: +1 row ISSUE-P06-055 (OPEN; 17-col header verified; id
    tail verified ISSUE-P06-054 with 055 free; 050/051/052 asserted still OPEN
    — the review checked exactly that);
  - session_checkpoint.json: open_issue_ids [050,051,052] -> [050,051,052,055]
    (order-preserving append); last_session_id=S-20261130-007;
    last_completed_task_id=P06-B16-R1; current_batch_id=P06-B16-R1; R1 notes
    paragraph; next_session_plan -> the B16-closure/B17 plan;
  - session_history.csv: +1 row S-20261130-007 (14-col constructor);
  - config/project_manifest.json: notes gain the B16-R1 paragraph;
  - batch_tasks.csv / project_tasks.csv P06-B16 notes: one tail marker each
    (neither table is on the registration plane — zero snapshot impact).
The registry is READ-ONLY here: rows stay 2718, ART-P06-036 stays v49, the
snapshot is NOT regenerated, and the success exit re-runs the bare validator
read-only (2718 rows, 0 drift) INSIDE the envelope. THIS script itself is NOT
registered (deliberate deviation from the B15-R1 template, team-lead
instruction: lightweight record-plane remediation, no artifact/snapshot
change; the B15-R1 carrier registered itself as ART-P06-2439 because the
registry grew — this one must not move the registry at all).

Discipline (B13-R1..B15-R1 lineage): ONE-SHOT guard over the six record
classes (issue/batch/project/checkpoint/manifest/session); full pre-write
precondition block (checkpoint at the P06-B16/S-20261130-006 state with the
pinned pre-R1 next_session_plan, open==[050,051,052], registry 2718 rows tail
ART-P06-2640, 036 v49, snapshot 2718-row PASS 0-drift with executed_at ==
036 created_at == VAL-P06-002 executed_at (the ISSUE-P06-024 coupled state),
VR VAL-P03-002 exactly 1 row @2026-11-30T04:35:34Z PASS, issue tail ISSUE-
P06-054 with 050/051/052 OPEN, batch/project P06-B16 present without the R1
marker, overlay pins 035/046); ONE transactional envelope (final gate the
sole success confirmation INSIDE; registry/snapshot byte-pinning asserted
INSIDE; BaseException rollback restores pre-run bytes of every touched file);
--self-test (assert_cols negatives/positives across the four written widths,
issue-row construction positives/negatives, VR coupling-state positives/
negatives on synthetic rows, issue-table pre-state positives/negatives,
marker/open-list arithmetic) / --verify (read-only post-state) /
--check-prestate (read-only current-tree report) / --test-refusal /
--test-rollback (isolated tree = git archive of the post-B16 commit +
version-pinned overlay 035/046 + THIS script; the clean round ends with the
tree's own bare validator PASS (2718 rows 0 drift) + in-tree --verify PASS;
pre-production runs assert A/B-tree determinism instead of production-tree
equality and say so) / --test-no-post-envelope-exit; all record timestamps ==
the anchor (argv[1]). Zero report files touched; db/ and all validator
scripts untouched; p03_validate_classification.py deliberately NOT invoked.

Usage: p06_b16_r1_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --check-prestate |
            --test-no-post-envelope-exit | --test-refusal | --test-rollback |
            --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261130-007"
TASK = "P06-B16-R1"
BATCH = "P06-B16"
PREV_SESSION = "S-20261130-006"
PREV_TASK = "P06-B16"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
IT = "tracking/csv/issue_tracker.csv"
BT = "tracking/csv/batch_tasks.csv"
PT = "tracking/csv/project_tasks.csv"
SH = "tracking/csv/session_history.csv"
VR = "tracking/csv/validation_results.csv"
CK = "tracking/session/session_checkpoint.json"
MF = "config/project_manifest.json"
TOUCHED = [IT, BT, PT, SH, CK, MF]  # registry/snapshot deliberately absent: zero-artifact batch
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "ae7f260eb634c68f6533ab81d49d3ae737fbd23d"  # post-B16 tree (HEAD at build time)
REG_ROWS = 2718
SNAP_VER = "49"
REG_TAIL = "ART-P06-2640"
IT_HDR = ["issue_id", "issue_type", "title", "description", "related_function_ids",
          "related_module_id", "priority", "severity", "status", "discovered_session_id",
          "blocker", "proposed_solution", "resolution", "artifact_ids", "created_at",
          "updated_at", "closed_at"]
OPEN_SET = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052"]
ISSUE_ID = "ISSUE-P06-055"
ISSUE_PREV_ID = "ISSUE-P06-054"
OPEN_NEW = OPEN_SET + [ISSUE_ID]
VR_P03 = "VAL-P03-002"
VR_P03_TS = "2026-11-30T04:35:34Z"
VAL002 = "VAL-P06-002"
PREV_PLAN = ("B16 待外部复审。下一批：P1_HIGH 按优先级推进（MOD-022 openai_model 37 等；"
             "P10 候选清单随 notes 维护）")
NEXT_PLAN = ("B16 收官（复审通过+ISSUE-P06-055 补录闭环）。下一批：P06-B17 MOD-022 "
             "openai_model 37（P1_HIGH）；P10 候选清单随 notes 维护")
MARK = ("；B16-R1：Publish 返回签名矛盾已立 ISSUE-P06-055 正式追踪"
        "（外审条件闭环，P07/R03 按 error 返回重建并 R_NEEDS_REVIEW）")
CK_MARK = f"P06-B16-R1（{SESSION}"
MF_MARK = f"P06-B16-R1 ({SESSION}"

# ---- ISSUE-P06-055 row constants (facts quoted from the on-file analysis) ----
ISSUE_TYPE = "REVIEW_FINDING/SIGNATURE_CONTRADICTION"
ISSUE_TITLE = ("FUNC-0xd30ee0 sse.(*Server).Publish 返回签名矛盾：DWARF/RTTI 均无返回类型，"
               "asm 实际构造并返回 error（重建阻断点，外审 B16-R1 条件项）")
ISSUE_DESC = (
    "外审 B16-R1 条件项补录（来源：P06-B16 组 b 分析落档事实+外审有条件通过的唯一条件，"
    "GitHub 静态审核 HEAD ae7f260；条件闭环即 B16 收官）。矛盾全文（FUNC-0xd30ee0 "
    "analysis.md 未决项 1 照录，E2/E5）：DWARF 原型无 ~r0 返回（server.go:114）、"
    "RTTI 无返回（func (*Server) Publish(string, *sse.Event)），但 asm nil-流分支"
    "构造并返回 error：fmt.Errorf(\"stream nil,id: %s\", id)（格式串 VA 0x10ff5ee "
    "len 17，rodata 直读一致；convTstring@0xd30fb2 + Errorf@0xd30fe1，RAX/RBX 双字返回）；"
    "select 成功分支把 selectgo（@0xd30f8e）的 (chosen,recvOK) 原样透传为函数返回寄存器"
    "且无后续指令（chosen=0 即发送成功时恰为 {0,0}=nil error 的 ABI 巧合，非类型化返回）。"
    "20 个调用站点（7 调用方，全部 chat_service）均不消费返回值（抽查 processMain@0xe07e87 "
    "CALL 后 XOR EAX,EAX，E3）。处置建议：P07/R03 按 error 返回语义重建"
    "（func Publish(id string, event *Event) error）并标 R_NEEDS_REVIEW，"
    "不得据此直接定型源码签名（源级真实签名待 E4 上游核对）")
ISSUE_FIDS = "FUNC-0xd30ee0;FUNC-0xe07040"
ISSUE_MODULE = "MOD-038"
ISSUE_PRIO = "P2_HIGH"
ISSUE_SEV = "MEDIUM"
ISSUE_SOLUTION = ("P07/R03 按 error 返回语义重建并标 R_NEEDS_REVIEW（P07 重建时在 "
                  "source_mapping 留 ISSUE 引用）；不得据此直接定型源码签名"
                  "（源级真实签名待 E4 上游核对）")
ISSUE_ARTS = ("ART-P06-2565;ART-P06-2566;ART-P06-2567;ART-P06-2568;ART-P06-2569")
ISSUE_DESC_REQUIRED = ("0x10ff5ee", "selectgo", "(chosen,recvOK)", "ABI 巧合",
                       "20 个调用站点", "R_NEEDS_REVIEW", "P06-B16 组 b 分析",
                       "外审 B16-R1", "DWARF", "RTTI", "fmt.Errorf")

# ---- record texts ------------------------------------------------------------
BTPT_MARK = MARK
CK_R1 = (
    f" P06-B16-R1（{SESSION}，{{TODAY}}）：B16 外审（GitHub 静态审核，HEAD ae7f260）有条件通过→"
    "唯一条件闭环：FUNC-0xd30ee0 sse.(*Server).Publish 返回签名矛盾补录为 ISSUE-P06-055"
    "（OPEN，REVIEW_FINDING/SIGNATURE_CONTRADICTION）——矛盾全文：DWARF 原型无 ~r0 返回/RTTI 无返回，"
    "但 nil-流分支构造并返回 error（fmt.Errorf(\"stream nil,id: %s\"@0x10ff5ee，RAX/RBX 双字）；"
    "select 成功分支把 selectgo 的 (chosen,recvOK) 原样透传返回寄存器——chosen=0 恰为 {0,0}=nil error "
    "的 ABI 巧合；20 调用站点（7 调用方全 chat_service）均不消费返回值；处置=P07/R03 按 error 返回重建"
    "并标 R_NEEDS_REVIEW、不得直接定型源码签名（源级真实签名待 E4 上游核对）。B16 收官宣告口径=复审通过+"
    "ISSUE-P06-055 补录闭环。复审确认随记录落档：①345 条 rel32 双向核验逻辑完整；②排他端直等口径正确"
    "（无 +1 旧口径）；③置信度无默认 A 沿用；④状态面合理（MOD-038 IN_PROGRESS 待复审定位合理、"
    "ISSUE-P06-050/051/052 未被误关闭）；并发线索（process 就地变异/阻塞发送/EventLog 无界增长）"
    "保持静态结论不提前判定。复审范围声明照录：GitHub 静态审核：未本地重跑验证器、未逐函数复核 ELF。"
    "零产物变化：registry 2718 行不变、036 保持 v49、最终门禁只读复跑裸验证器（2718 行 0 drift）"
    "在包络内、零新增 ART/EV 行、本 R1 脚本不登记入册（轻量记录面整改：单条 issue 补录+记录面，"
    "无产物/快照变化）。既有 ISSUE-P06-050/051/052 保持 OPEN。")


def _ck_r1(today):
    return CK_R1.replace("{TODAY}", today)


MF_R1_TMPL = (
    " P06-B16-R1 ({SESSION}, {TODAY}): the B16 conditional pass (GitHub static review at "
    "HEAD ae7f260) closed by registering its single condition as ISSUE-P06-055 (OPEN, "
    "REVIEW_FINDING/SIGNATURE_CONTRADICTION): the FUNC-0xd30ee0 sse.(*Server).Publish "
    "return-signature contradiction (group-b analysis on file, analysis.md open item 1) - "
    "DWARF prototype has no ~r0 return and RTTI shows no return, yet the nil-stream branch "
    "constructs and returns an error (fmt.Errorf \"stream nil,id: %s\" @0x10ff5ee, RAX/RBX "
    "double-word) and the select success branch passes selectgo's (chosen,recvOK) straight "
    "through as the return registers (chosen=0 on a successful send coincides with {{0,0}}=nil "
    "error, an ABI coincidence, not a typed return); all 20 call sites (7 callers, all "
    "chat_service) discard the return value. Disposition: P07/R03 rebuilds with error-return "
    "semantics and marks R_NEEDS_REVIEW; the source-level signature must not be finalized "
    "from this evidence alone (E4 upstream check pending). B16 closure wording = review PASS "
    "+ ISSUE-P06-055 registered. Review confirmations recorded: the 345 rel32 bidirectional "
    "verification logic is complete; the exclusive-end direct-equal caliber is correct (no "
    "legacy +1 caliber); no default-A confidence carry-over; the status plane is reasonable "
    "(MOD-038 IN_PROGRESS placement; ISSUE-P06-050/051/052 not wrongly closed); the "
    "concurrency leads (process in-place mutation / blocking send / EventLog unbounded "
    "growth) remain static conclusions, not pre-judged. Review-scope declaration quoted: "
    "GitHub static review: validators NOT re-executed locally, no per-function ELF "
    "re-review. Zero artifact changes: registry stays 2718 rows / 036 v49; the final gate "
    "re-ran the bare validator read-only (2718 rows, 0 drift) inside the envelope; no new "
    "ART/EV rows; this R1 script itself is not registered (lightweight record-plane "
    "remediation).")
SH_W6 = (
    "P06-B16-R1 外审条件闭环（B16 收官）。外审结论（GitHub 静态审核，HEAD ae7f260）：有条件通过——"
    "唯一条件=将 FUNC-0xd30ee0 sse.(*Server).Publish 返回签名矛盾补录为正式追踪项。本 R1 一次事务闭环："
    "issue_tracker 追加 ISSUE-P06-055（OPEN，REVIEW_FINDING/SIGNATURE_CONTRADICTION）——矛盾全文："
    "DWARF 原型无 ~r0 返回（server.go:114）、RTTI 无返回（func (*Server) Publish(string, *sse.Event)），"
    "但 asm nil-流分支构造并返回 error（fmt.Errorf(\"stream nil,id: %s\"@0x10ff5ee，convTstring@0xd30fb2+"
    "Errorf@0xd30fe1，RAX/RBX 双字）；select 成功分支把 selectgo（@0xd30f8e）的 (chosen,recvOK) 原样透传"
    "为返回寄存器且无后续指令（chosen=0 即发送成功时恰为 {0,0}=nil error 的 ABI 巧合）；20 个调用站点"
    "（7 调用方，全部 chat_service）均不消费返回值（抽查 processMain@0xe07e87 CALL 后 XOR EAX,EAX，E3）；"
    "处置=P07/R03 按 error 返回语义重建（func Publish(id string, event *Event) error）并标 R_NEEDS_REVIEW，"
    "不得据此直接定型源码签名（源级真实签名待 E4 上游核对）；来源=P06-B16 组 b 分析+外审 B16-R1 条件。"
    "checkpoint open_issue_ids 保序追加 [050,051,052,055]+R1 notes 段+next_session_plan=B16 收官/B17 计划；"
    "batch_tasks/project_tasks P06-B16 notes 尾各追加 R1 注记（两表均不在注册面，零快照影响）；manifest "
    "B16-R1 段；session_history 本行。复审确认随记录落档：①345 条 rel32 双向核验逻辑完整；②排他端直等口径"
    "正确（无 +1 旧口径）；③置信度无默认 A 沿用；④状态面合理（MOD-038 IN_PROGRESS 待复审定位合理、"
    "ISSUE-P06-050/051/052 未被误关闭）；并发线索（process 就地变异/阻塞发送/EventLog 无界增长）保持静态"
    "结论不提前判定。复审范围声明照录：GitHub 静态审核：未本地重跑验证器、未逐函数复核 ELF。零产物变化："
    "registry 2718 行不变、036 保持 v49、最终门禁只读复跑裸验证器（2718 行 0 drift）在包络内、零新增 "
    "ART/EV 行、本 R1 脚本不登记入册（轻量记录面整改：单条 issue 补录+记录面，无产物/快照变化）。"
    "既有 ISSUE-P06-050/051/052 保持 OPEN。")
SH_W7 = ("零新增登记产物（零 ART/EV 行、036 保持 v49、不重生成快照；登记面以包络内只读裸验证器 "
         "2718 行 0 drift 复核）")
SH_W10 = ("ISSUE-P06-055（OPEN，REVIEW_FINDING/SIGNATURE_CONTRADICTION，外审 B16-R1 条件项）；"
          "既有 ISSUE-P06-050/051/052 保持 OPEN")
SH_W13 = ("复现命令：python3 automation/scripts/p06_b16_r1_register.py --self-test、--verify、"
          "--check-prestate 与 --test-no-post-envelope-exit（应 PASS）；--test-refusal 与 "
          "--test-rollback（隔离树，依赖 git 历史 " + BASE_COMMIT[:7] + "，应 PASS）；"
          "python3 automation/validators/p06_validate_registry.py（应 PASS 2718 行 0 drift）；"
          "矛盾事实复核：analysis/function_reports/FUNC-0xd30ee0/analysis.md 未决项 1 与 "
          "disassembly.asm（0x10ff5ee 格式串/0xd30fe1 Errorf/0xd30f8e selectgo/RET 直证）；"
          "本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log")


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


# --------------------------- row construction helpers -------------------------

def _issue_row(T):
    """The ISSUE-P06-055 row exactly as written (single construction point so
    the production path and the self-test cannot drift apart)."""
    return [ISSUE_ID, ISSUE_TYPE, ISSUE_TITLE, ISSUE_DESC, ISSUE_FIDS, ISSUE_MODULE,
            ISSUE_PRIO, ISSUE_SEV, "OPEN", SESSION, "", ISSUE_SOLUTION, "", ISSUE_ARTS,
            T, T, ""]


def _validate_issue_row(row, tag):
    """Structural + content validation of the ISSUE-P06-055 row (used before
    writing, in --verify, and in --self-test)."""
    if len(row) != 17:
        sys.exit(f"{tag}: issue row has {len(row)} columns != 17")
    checks = [
        (row[0] == ISSUE_ID, f"issue_id {row[0]!r} != {ISSUE_ID}"),
        (row[1] == ISSUE_TYPE, f"issue_type {row[1]!r} != {ISSUE_TYPE}"),
        (row[5] == ISSUE_MODULE, f"related_module_id {row[5]!r} != {ISSUE_MODULE}"),
        (row[6] == ISSUE_PRIO, f"priority {row[6]!r} != {ISSUE_PRIO}"),
        (row[7] == ISSUE_SEV, f"severity {row[7]!r} != {ISSUE_SEV}"),
        (row[8] == "OPEN", f"status {row[8]!r} != OPEN"),
        (row[9] == SESSION, f"discovered_session_id {row[9]!r} != {SESSION}"),
        (row[12] == "" and row[16] == "",
         "open issue must carry empty resolution/closed_at"),
        (row[14] == row[15] and iso_ok(row[14]),
         f"created_at/updated_at must equal the anchor ({row[14]!r}/{row[15]!r})"),
        ("FUNC-0xd30ee0" in row[4], "related_function_ids missing FUNC-0xd30ee0"),
    ]
    checks += [(frag in row[3], f"description missing {frag!r}")
               for frag in ISSUE_DESC_REQUIRED]
    checks += [(frag in row[11], f"proposed_solution missing {frag!r}")
               for frag in ("R03", "error 返回", "R_NEEDS_REVIEW")]
    bad = [m for ok, m in checks if not ok]
    if bad:
        sys.exit(f"{tag}: issue row invalid: " + "; ".join(bad))


def _check_it_pre(rows, tag):
    """Pure helper: the issue_tracker pre/post-state contract. Pre-state: the
    row must NOT exist; post-state: it must exist exactly once, last, OPEN,
    and 050/051/052 must remain OPEN. `want` flips the polarity."""
    if rows[0] != IT_HDR:
        sys.exit(f"{tag}: issue_tracker header drifted: {rows[0]}")
    assert_cols(rows, 17, tag)
    ids = [r[0] for r in rows[1:]]
    if len(ids) != len(set(ids)):
        sys.exit(f"{tag}: duplicate issue ids")
    hits = [i for i, r in enumerate(rows[1:]) if r[0] == ISSUE_ID]
    return hits


def _check_vr_coupling(rows, snap_exec, tag):
    """Pure helper: the ISSUE-P06-024 coupled state — VAL-P03-002 exactly one
    row at the reviewed 04:35:34Z PASS point, and the VAL-P06-002 row's
    executed_at equal to the 036-snapshot executed_at (they were coupled in
    B15-R1/B16; this batch must not decouple them). Read-only check."""
    p3 = [r for r in rows[1:] if r and r[0] == VR_P03]
    if len(p3) != 1 or p3[0][10] != "PASS" or p3[0][14] != VR_P03_TS:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {VR_P03} not at the single-row "
                 f"{VR_P03_TS} PASS state (rows={len(p3)}, "
                 f"result={p3 and p3[0][10]!r}, executed_at={p3 and p3[0][14]!r})")
    v2 = [r for r in rows[1:] if r and r[0] == VAL002]
    if len(v2) != 1 or v2[0][14] != snap_exec:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {VAL002} executed_at "
                 f"{v2 and v2[0][14]!r} != snapshot/036 executed_at {snap_exec!r} "
                 "(the ISSUE-P06-024 coupled state is broken)")


# ------------------------------ self-test -----------------------------------

def run_self_test():
    # assert_cols: negatives (issue 16-col, session_history 13-col,
    # batch_tasks 15-col) then positives at all four written widths
    for _rows, _n, _name in (([["h"] * 17, ["x"] * 16], 17, "selftest-negative-16col-it"),
                             ([["h"] * 14, ["x"] * 13], 14, "selftest-negative-13col-sh"),
                             ([["h"] * 16, ["x"] * 15], 16, "selftest-negative-15col-bt")):
        try:
            assert_cols(_rows, _n, _name)
            sys.exit(f"SELF-TEST FAIL: short row accepted ({_name})")
        except SystemExit as e:
            if "col mismatch" not in str(e):
                raise
    try:
        assert_cols([["h"] * 17, ["ok"] * 17], 17, "selftest-positive-17col")
        assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-positive-16col")
        assert_cols([["h"] * 15, ["ok"] * 15], 15, "selftest-positive-15col")
        assert_cols([["h"] * 14, ["ok"] * 14], 14, "selftest-positive-14col")
    except SystemExit as e:
        sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
    # issue row construction: the production row passes; five mutants refused
    T0 = "2026-12-31T00:00:00Z"
    row = _issue_row(T0)
    _validate_issue_row(row, "selftest-issue-positive")
    assert row[14] == row[15] == T0 and row[16] == ""
    _mutants = [
        ("status-closed", lambda r: r.__setitem__(8, "CLOSED")),
        ("desc-missing-coordinate", lambda r: r.__setitem__(3, r[3].replace("0x10ff5ee", "0xdeadbee"))),
        ("desc-missing-abi-coincidence", lambda r: r.__setitem__(3, r[3].replace("ABI 巧合", "ABI 巧"))),
        ("solution-missing-review", lambda r: r.__setitem__(11, r[11].replace("R_NEEDS_REVIEW", ""))),
        ("closed-at-set", lambda r: r.__setitem__(16, T0)),
        ("wrong-session", lambda r: r.__setitem__(9, "S-20261130-006")),
        ("severity-drift", lambda r: r.__setitem__(7, "HIGH")),
    ]
    for _tag, _mut in _mutants:
        _r = row[:]
        _mut(_r)
        try:
            _validate_issue_row(_r, "selftest-issue-" + _tag)
            sys.exit(f"SELF-TEST FAIL: issue-row mutant accepted ({_tag})")
        except SystemExit as e:
            if "issue row invalid" not in str(e) and "columns != 17" not in str(e):
                raise
    try:
        _validate_issue_row(row[:16], "selftest-issue-short")
        sys.exit("SELF-TEST FAIL: 16-column issue row accepted")
    except SystemExit as e:
        if "columns != 17" not in str(e):
            raise
    # VR coupling: positive + five negatives on synthetic 16-col rows
    SNAP_EXEC0 = "2026-11-30T06:29:08Z"

    def _vr(vid, ts, result="PASS"):
        return [vid, "STATIC_CONSISTENCY", "REPO", "", "t", "env", "bid", "rev",
                "exp", "act", result, "diff", "EV", "ART", ts, "notes"]
    _good = [["h"] * 16, _vr("VAL-P03-001", "2026-11-30T00:00:00Z"),
             _vr(VR_P03, VR_P03_TS), _vr(VAL002, SNAP_EXEC0)]
    _check_vr_coupling(_good, SNAP_EXEC0, "selftest-vr-positive")
    for _tag, _rows, _se in (
            ("p03-wrong-ts", [["h"] * 16, _vr(VR_P03, "2026-11-30T04:35:35Z"),
                              _vr(VAL002, SNAP_EXEC0)], SNAP_EXEC0),
            ("p03-duplicated", [["h"] * 16, _vr(VR_P03, VR_P03_TS),
                                _vr(VR_P03, VR_P03_TS), _vr(VAL002, SNAP_EXEC0)], SNAP_EXEC0),
            ("p03-not-pass", [["h"] * 16, _vr(VR_P03, VR_P03_TS, result="FAIL"),
                              _vr(VAL002, SNAP_EXEC0)], SNAP_EXEC0),
            ("p062-missing", [["h"] * 16, _vr(VR_P03, VR_P03_TS)], SNAP_EXEC0),
            ("p062-decoupled", [["h"] * 16, _vr(VR_P03, VR_P03_TS),
                                _vr(VAL002, "2026-11-30T07:00:00Z")], SNAP_EXEC0)):
        try:
            _check_vr_coupling(_rows, _se, "selftest-vr-" + _tag)
            sys.exit(f"SELF-TEST FAIL: VR coupling negative accepted ({_tag})")
        except SystemExit as e:
            if "PRECONDITION REFUSAL" not in str(e):
                raise
    # issue-table contract: open-list arithmetic + marker once + plan pins
    assert OPEN_NEW == OPEN_SET + [ISSUE_ID] and OPEN_NEW[-1] == ISSUE_ID
    assert len(OPEN_NEW) == 4
    assert MARK.startswith("；") and MARK.count("ISSUE-P06-055") == 1
    _bt_sim = "…（本批不设整包级模板化概括）"
    assert (_bt_sim + MARK).count(MARK) == 1
    assert PREV_PLAN != NEXT_PLAN and "B16 收官" in NEXT_PLAN and "P06-B17" in NEXT_PLAN
    assert CK_MARK == f"P06-B16-R1（{SESSION}" and MF_MARK == f"P06-B16-R1 ({SESSION}"
    _ck_r1_txt = _ck_r1("2026-11-30")
    for _frag in ("ISSUE-P06-055", "0x10ff5ee", "selectgo", "ABI 巧合",
                  "R_NEEDS_REVIEW", "未本地重跑验证器、未逐函数复核 ELF",
                  "复审通过+ISSUE-P06-055 补录闭环", "2718 行不变"):
        assert _frag in _ck_r1_txt, _frag
    assert _ck_r1("2026-12-31") != _ck_r1_txt  # TODAY really parameterizes
    print("SELF-TEST PASS: assert_cols rejects the 16-col issue / 13-col "
          "session_history / 15-col batch_tasks rows and accepts well-formed "
          "17/16/15/14-col rows; ISSUE-P06-055 row construction: production "
          "row valid, seven mutants refused (status CLOSED / desc missing "
          "0x10ff5ee / desc missing ABI 巧合 / solution missing R_NEEDS_REVIEW "
          "/ closed_at set / wrong discovered session / severity drift) plus "
          "the 16-col row refused; VR coupling: positive passes, five "
          "negatives refused (P03 wrong-ts / duplicated / non-PASS, VAL-P06-002 "
          "missing / decoupled from the snapshot executed_at); open-list "
          "[050,051,052]+[055] order-preserving append, marker appears exactly "
          "once, B16-closure plan pinned, checkpoint R1 paragraph carries the "
          "full contradiction text and the quoted scope declaration")
    return


# ------------------------------ verify ---------------------------------------

def run_verify():
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry")
    byid = {r[0]: r for r in ar[1:]}
    r36 = byid.get("ART-P06-036")
    if len(ar) - 1 != REG_ROWS or ar[-1][0] != REG_TAIL \
            or r36 is None or r36[10] != SNAP_VER:
        sys.exit(f"VERIFY FAIL: registry not at the zero-change state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}, 036={r36 and r36[10]})")
    snap = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if snap.get("rows_total") != REG_ROWS or snap.get("result") != "PASS":
        sys.exit("VERIFY FAIL: snapshot rows_total/result")
    if snap.get("executed_at") != r36[11]:
        sys.exit(f"VERIFY FAIL: snapshot executed_at {snap.get('executed_at')!r} "
                 f"!= 036 created_at {r36[11]!r}")
    it = read_csv(f"{ROOT}/{IT}")
    if it[0] != IT_HDR:
        sys.exit("VERIFY FAIL: issue_tracker header drifted")
    assert_cols(it, 17, "issue_tracker(verify)")
    hits = [r for r in it[1:] if r[0] == ISSUE_ID]
    if len(hits) != 1:
        sys.exit(f"VERIFY FAIL: {ISSUE_ID} rows {len(hits)} != 1")
    _validate_issue_row(hits[0], "VERIFY")
    kept = [r for r in it[1:] if r[0] in OPEN_SET]
    if [r[8] for r in kept] != ["OPEN", "OPEN", "OPEN"]:
        sys.exit(f"VERIFY FAIL: 050/051/052 statuses {[r[8] for r in kept]} != OPEN x3")
    ck = json.load(open(f"{ROOT}/{CK}"))
    if ck.get("last_completed_task_id") != TASK or ck.get("last_session_id") != SESSION \
            or ck.get("current_batch_id") != TASK \
            or ck.get("open_issue_ids") != OPEN_NEW \
            or ck.get("next_session_plan") != NEXT_PLAN \
            or not iso_ok(ck.get("last_checkpoint_time", "")) \
            or CK_MARK not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: checkpoint fields/notes")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if MF_MARK not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest B16-R1 paragraph")
    bt = read_csv(f"{ROOT}/{BT}")
    assert_cols(bt, 16, "batch_tasks(verify)")
    b16 = [r for r in bt[1:] if r[0] == BATCH]
    pt = read_csv(f"{ROOT}/{PT}")
    assert_cols(pt, 15, "project_tasks(verify)")
    ptn = pt[0].index("notes")
    p16 = [r for r in pt[1:] if r[0] == BATCH]
    if len(b16) != 1 or len(p16) != 1 \
            or b16[0][15].count(MARK) != 1 or p16[0][ptn].count(MARK) != 1:
        sys.exit("VERIFY FAIL: batch/project P06-B16 R1 marker")
    sh = read_csv(f"{ROOT}/{SH}")
    assert_cols(sh, 14, "session_history(verify)")
    shr = [r for r in sh[1:] if r[0] == SESSION]
    if len(shr) != 1 or shr[0][3] != "P06" or BATCH not in shr[0][4] \
            or ISSUE_ID not in shr[0][10] or shr[0][12] != NEXT_PLAN:
        sys.exit("VERIFY FAIL: session_history row")
    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results(verify)")
    _check_vr_coupling(vr, snap.get("executed_at"), "VERIFY")
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: bare validator rc={g.returncode}: {g.stdout[-300:]}")
    print(f"VERIFY PASS: {ISSUE_ID} registered OPEN with the full contradiction "
          f"text (17-col row, anchor-dated, 050/051/052 still OPEN); checkpoint "
          f"at {TASK}/{SESSION} with open={OPEN_NEW} and the B16-closure plan; "
          f"manifest/batch/project/session records carry the R1 marker exactly "
          f"once; registry unchanged ({REG_ROWS} rows, tail {REG_TAIL}, 036 "
          f"v{SNAP_VER}); snapshot/036/{VAL002} executed_at still coupled at "
          f"{snap.get('executed_at')}; bare validator 0 drift")


# --------------------------- read-only prestate report -----------------------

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
    r36 = byid.get("ART-P06-036")
    rep(f"registry rows == {REG_ROWS}", len(ar) - 1 == REG_ROWS, str(len(ar) - 1))
    rep(f"registry tail == {REG_TAIL}", ar[-1][0] == REG_TAIL, ar[-1][0])
    rep(f"036 v{SNAP_VER}", r36 is not None and r36[10] == SNAP_VER, r36 and r36[10])
    snap = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    rep("snapshot PASS 0-drift 2718",
        snap.get("rows_total") == REG_ROWS and snap.get("result") == "PASS"
        and snap.get("drift") == [] and snap.get("missing") == [],
        f"{snap.get('rows_total')}/{snap.get('result')}")
    rep("snapshot executed_at == 036 created_at",
        snap.get("executed_at") == (r36 and r36[11]),
        f"{snap.get('executed_at')} vs {r36 and r36[11]}")
    ck = json.load(open(f"{ROOT}/{CK}"))
    rep(f"checkpoint at {PREV_TASK}/{PREV_SESSION}",
        ck.get("last_completed_task_id") == PREV_TASK
        and ck.get("last_session_id") == PREV_SESSION
        and ck.get("current_batch_id") == PREV_TASK,
        f"{ck.get('last_completed_task_id')}/{ck.get('last_session_id')}/"
        f"{ck.get('current_batch_id')}")
    rep("open == [050,051,052], pending/blocked empty",
        ck.get("open_issue_ids") == OPEN_SET and ck.get("pending_task_ids") == []
        and ck.get("blocked_task_ids") == [])
    rep("next_session_plan at the pre-R1 pin", ck.get("next_session_plan") == PREV_PLAN)
    rep("checkpoint R1 paragraph absent", CK_MARK not in ck.get("notes", ""))
    it = read_csv(f"{ROOT}/{IT}")
    rep("issue_tracker header exact", it[0] == IT_HDR, str(it[0][:3]))
    rep(f"issue tail == {ISSUE_PREV_ID} ({ISSUE_ID} free)",
        it[-1][0] == ISSUE_PREV_ID and not _check_it_pre(it, "prestate"),
        it[-1][0])
    rep("050/051/052 OPEN",
        [r[8] for r in it[1:] if r[0] in OPEN_SET] == ["OPEN"] * 3)
    bt = read_csv(f"{ROOT}/{BT}")
    assert_cols(bt, 16, "batch_tasks(pre)")
    b16 = [r for r in bt[1:] if r[0] == BATCH]
    rep("batch_tasks P06-B16 present without the R1 marker",
        len(b16) == 1 and b16[0][15].count(MARK) == 0,
        str(b16[0][15].count(MARK)) if len(b16) == 1 else "missing")
    pt = read_csv(f"{ROOT}/{PT}")
    assert_cols(pt, 15, "project_tasks(pre)")
    ptn = pt[0].index("notes")
    p16 = [r for r in pt[1:] if r[0] == BATCH]
    rep("project_tasks P06-B16 present without the R1 marker",
        len(p16) == 1 and p16[0][ptn].count(MARK) == 0,
        str(p16[0][ptn].count(MARK)) if len(p16) == 1 else "missing")
    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results(pre)")
    try:
        _check_vr_coupling(vr, snap.get("executed_at"), "prestate")
        rep("VR coupling: VAL-P03-002 single row @04:35:34Z PASS + VAL-P06-002 "
            "executed_at == snapshot", True)
    except SystemExit as e:
        rep("VR coupling", False, str(e))
    live = byid
    for rel, aid in OVERLAY_PINNED:
        row = live.get(aid)
        blob = open(os.path.join(ROOT, rel), "rb").read()
        rep(f"overlay pin {rel}",
            row is not None and hashlib.sha256(blob).hexdigest() == row[9]
            and str(len(blob)) == row[8])
    print("  read-only validator:")
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    rep("bare validator rc==0 (2718 rows 0 drift)", g.returncode == 0,
        g.stdout.strip()[:120])
    print("CHECK-PRESTATE: " + ("CLEAN — production run may proceed" if ok
                                else "NOT CLEAN — fix the FAIL lines above first"))
    sys.exit(0 if ok else 1)


# ------------------------------ drills ---------------------------------------

def _overlay_test_tree(td):
    """Drill tree = git archive of the post-B16 commit + version-pinned shared
    scripts + THIS script."""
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
    blob = open(os.path.abspath(__file__), "rb").read()
    dst = os.path.join(td, "automation/scripts/p06_b16_r1_register.py")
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
    return subprocess.run([sys.executable, "-I",
                           os.path.join(td, "automation/scripts/p06_b16_r1_register.py"),
                           T, "--root", td, *extra],
                          capture_output=True, text=True, cwd=td)


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p06b16r1refusal-")
    try:
        # scenario a: pre-existing ISSUE-P06-055 row -> ONE-SHOT GUARD
        _overlay_test_tree(td)
        itp = os.path.join(td, IT)
        rows = read_csv(itp)
        rows.append(_issue_row(T))
        _write_csv(itp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-a FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr, \
            f"REFUSAL-a FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario b: batch_tasks P06-B16 notes pre-marked -> ONE-SHOT GUARD
        _overlay_test_tree(td)
        btp = os.path.join(td, BT)
        rows = read_csv(btp)
        for r_ in rows[1:]:
            if r_[0] == BATCH:
                r_[15] += BTPT_MARK
        _write_csv(btp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-b FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr, \
            f"REFUSAL-b FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario c: session_history S-20261130-007 pre-seeded -> ONE-SHOT GUARD
        _overlay_test_tree(td)
        shp = os.path.join(td, SH)
        rows = read_csv(shp)
        rows.append([SESSION] + ["seed"] * 13)
        _write_csv(shp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-c FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr, \
            f"REFUSAL-c FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario d: checkpoint open_issue_ids drifted (052 removed) -> PRECONDITION
        _overlay_test_tree(td)
        ckp = os.path.join(td, CK)
        ckd = json.load(open(ckp, encoding="utf-8"))
        ckd["open_issue_ids"] = ["ISSUE-P06-050", "ISSUE-P06-051"]
        open(ckp, "w", encoding="utf-8").write(json.dumps(ckd, ensure_ascii=False, indent=2) + "\n")
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-d FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRECONDITION REFUSAL" in r.stderr, \
            f"REFUSAL-d FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario e: VAL-P06-002 decoupled from the snapshot -> PRECONDITION
        _overlay_test_tree(td)
        vrp = os.path.join(td, VR)
        rows = read_csv(vrp)
        for r_ in rows[1:]:
            if r_[0] == VAL002:
                r_[14] = "2026-11-30T07:00:00Z"
        _write_csv(vrp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-e FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRECONDITION REFUSAL" in r.stderr, \
            f"REFUSAL-e FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario f: registry row-count drift (2717) -> PRECONDITION
        _overlay_test_tree(td)
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        _write_csv(regp, rows[:-1])
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-f FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRECONDITION REFUSAL" in r.stderr, \
            f"REFUSAL-f FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        print("REFUSAL-TEST PASS: pre-seeded ISSUE-P06-055 row -> ONE-SHOT "
              "GUARD; batch_tasks P06-B16 notes pre-marked -> ONE-SHOT GUARD; "
              "session_history S-20261130-007 pre-seeded -> ONE-SHOT GUARD; "
              "checkpoint open_issue_ids drifted -> PRECONDITION REFUSAL; "
              "VAL-P06-002 decoupled from the snapshot executed_at -> "
              "PRECONDITION REFUSAL (ISSUE-P06-024 coupled state broken); "
              "registry row-count drift -> PRECONDITION REFUSAL; all six runs "
              "left every TOUCHED file byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def _norm_tree_bytes(blob, tree):
    return blob.replace(tree.encode(), b"<TREE>")


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p06b16r1rollback-a-")
    prod_ran = None
    td_b = None
    try:
        _ckp = json.load(open(os.path.join(ROOT, CK), encoding="utf-8"))
        prod_ran = (_ckp.get("last_completed_task_id") == TASK
                    and CK_MARK in _ckp.get("notes", ""))
        if not prod_ran:
            # pre-production: production-tree equality is impossible (the R1
            # records are not in the production tree yet) — assert determinism
            # across two independent drill trees instead, and say so
            td_b = tempfile.mkdtemp(prefix="p06b16r1rollback-b-")
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        base_counts = {x: len(base[x].splitlines()) for x in (IT, BT, PT, SH)}
        assert base_counts[IT] == 97, base_counts  # header + 96 rows; the run adds ISSUE-P06-055
        # round 1: injected final-gate failure -> byte-level rollback
        r1 = _run_in_tree(td, T, "--inject-final-gate")
        assert r1.returncode != 0, "ROLLBACK-TEST FAIL: injected run exited 0"
        _assert_untouched(td, base)
        for x, n in base_counts.items():
            assert len(open(os.path.join(td, x), "rb").read().splitlines()) == n, \
                f"ROLLBACK-TEST FAIL: row count changed: {x}"
        # round 2: clean retry -> success; then the tree's own read-only bare
        # validator (the zero-artifact success exit) and --verify must PASS
        r2 = _run_in_tree(td, T)
        assert r2.returncode == 0, f"ROLLBACK-TEST FAIL: retry failed: {r2.stderr[-600:]}"
        gv = subprocess.run([sys.executable, "-I",
                             os.path.join(td, "automation/validators/p06_validate_registry.py")],
                            capture_output=True, text=True, cwd=td)
        assert gv.returncode == 0, \
            f"ROLLBACK-TEST FAIL: in-tree bare validator failed: {gv.stdout[-300:]}"
        rv = _run_in_tree(td, T, "--verify")
        assert rv.returncode == 0, \
            f"ROLLBACK-TEST FAIL: in-tree --verify failed: {rv.stderr[-600:]}"
        if prod_ran:
            for rel in TOUCHED:
                prod = open(os.path.join(ROOT, rel), "rb").read()
                test = open(os.path.join(td, rel), "rb").read()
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
                  "the tree's own bare validator PASS (2718 rows 0 drift) and --verify PASS; "
                  "changeset byte-equal to the production tree (path normalization only); "
                  "third run refused by the one-shot guard")
        else:
            print("ROLLBACK-TEST PASS (PRE-PRODUCTION MODE): injected final-gate failure "
                  "rolled back every TOUCHED file byte-identically and preserved row counts; "
                  "clean runs succeeded in two independent drill trees with byte-identical "
                  "changesets, in-tree bare validator PASS (2718 rows 0 drift) and in-tree "
                  "--verify PASS in tree A (determinism proxy — production-tree equality "
                  "deferred until the R1 runs in production; path normalization only); "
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
        sys.exit("usage: p06_b16_r1_register.py <ANCHOR_ISO8601Z>")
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

    # ---- ONE-SHOT pre-flight: six record classes, BEFORE any write ----
    _hits = []
    if _check_it_pre(read_csv(f"{ROOT}/{IT}"), "issue_tracker(pre-guard)"):
        _hits.append(f"issue_tracker: {ISSUE_ID}")
    if any(r and r[0] == SESSION for r in read_csv(f"{ROOT}/{SH}")[1:]):
        _hits.append(f"session_history: {SESSION}")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if _ck0.get("last_completed_task_id") == TASK:
        _hits.append(f"checkpoint: last_completed_task_id already {TASK}")
    if CK_MARK in _ck0.get("notes", ""):
        _hits.append("checkpoint: B16-R1 paragraph already present")
    if MF_MARK in _mf0.get("notes", ""):
        _hits.append("manifest: B16-R1 paragraph already present")
    _bt0 = read_csv(f"{ROOT}/{BT}")
    assert_cols(_bt0, 16, "batch_tasks(pre)")
    _b16 = [r for r in _bt0[1:] if r and r[0] == BATCH]
    if len(_b16) == 1 and MARK in _b16[0][15]:
        _hits.append("batch_tasks: P06-B16 R1 marker already present")
    _pt0 = read_csv(f"{ROOT}/{PT}")
    assert_cols(_pt0, 15, "project_tasks(pre)")
    _ptn = _pt0[0].index("notes")
    _p16 = [r for r in _pt0[1:] if r and r[0] == BATCH]
    if len(_p16) == 1 and MARK in _p16[0][_ptn]:
        _hits.append("project_tasks: P06-B16 R1 marker already present")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: continue exactly from the P06-B16 state ----
    if _ck0.get("last_completed_task_id") != PREV_TASK \
            or _ck0.get("current_batch_id") != PREV_TASK \
            or _ck0.get("last_session_id") != PREV_SESSION \
            or _ck0.get("current_module_id") != "MOD-038":
        sys.exit(f"PRECONDITION REFUSAL: checkpoint not at the P06-B16 state "
                 f"(last={_ck0.get('last_completed_task_id')}, "
                 f"batch={_ck0.get('current_batch_id')}, "
                 f"session={_ck0.get('last_session_id')}, "
                 f"module={_ck0.get('current_module_id')})")
    if _ck0.get("pending_task_ids") != [] or _ck0.get("blocked_task_ids") != [] \
            or _ck0.get("open_issue_ids") != OPEN_SET:
        sys.exit(f"PRECONDITION REFUSAL: pending/blocked/open drifted "
                 f"(pending={_ck0.get('pending_task_ids')}, "
                 f"blocked={_ck0.get('blocked_task_ids')}, "
                 f"open={_ck0.get('open_issue_ids')})")
    if _ck0.get("next_session_plan") != PREV_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint next_session_plan drifted "
                 "(not at the B16 pre-review pin)")
    _r036 = reg_byid.get("ART-P06-036")
    if _r036 is None or _r036[10] != SNAP_VER:
        sys.exit(f"PRECONDITION REFUSAL: 036 snapshot version "
                 f"{_r036 and _r036[10]} != {SNAP_VER}")
    if len(ar0) - 1 != REG_ROWS or ar0[-1][0] != REG_TAIL:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={ar0[-1][0]}; expected "
                 f"{REG_ROWS} / {REG_TAIL})")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS or _snap0.get("result") != "PASS" \
            or _snap0.get("drift") != [] or _snap0.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: VAL-P06-002 snapshot state drifted "
                 f"(rows_total={_snap0.get('rows_total')}, result={_snap0.get('result')}; "
                 f"expected v{SNAP_VER} {REG_ROWS}-row 0-drift PASS)")
    if _snap0.get("executed_at") != _r036[11]:
        sys.exit(f"PRECONDITION REFUSAL: snapshot executed_at "
                 f"{_snap0.get('executed_at')!r} != 036 created_at {_r036[11]!r}")
    for rel, aid in OVERLAY_PINNED:
        row = reg_byid.get(aid)
        blob = open(os.path.join(ROOT, rel), "rb").read()
        if row is None or hashlib.sha256(blob).hexdigest() != row[9] \
                or str(len(blob)) != row[8]:
            sys.exit(f"PRECONDITION REFUSAL: shared script {rel} does not match "
                     f"registry row {aid}")
    _it0 = read_csv(f"{ROOT}/{IT}")
    if _it0[0] != IT_HDR:
        sys.exit(f"PRECONDITION REFUSAL: issue_tracker header drifted: {_it0[0]}")
    assert_cols(_it0, 17, "issue_tracker(pre)")
    _it_ids = [r[0] for r in _it0[1:]]
    if len(_it_ids) != len(set(_it_ids)):
        sys.exit("PRECONDITION REFUSAL: duplicate issue ids")
    if ISSUE_ID in _it_ids:
        sys.exit(f"PRECONDITION REFUSAL: {ISSUE_ID} not free")
    if _it0[-1][0] != ISSUE_PREV_ID:
        sys.exit(f"PRECONDITION REFUSAL: issue_tracker tail {_it0[-1][0]} != {ISSUE_PREV_ID} "
                 "(the id sequence must continue from 054)")
    if [r[8] for r in _it0[1:] if r[0] in OPEN_SET] != ["OPEN"] * 3:
        sys.exit("PRECONDITION REFUSAL: ISSUE-P06-050/051/052 not all OPEN "
                 "(the review explicitly confirmed them open)")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _check_vr_coupling(_vr0, _snap0.get("executed_at"), "validation_results(pre)")
    if len(_b16) != 1:
        sys.exit(f"PRECONDITION REFUSAL: batch_tasks {BATCH} rows {len(_b16)} != 1")
    if len(_p16) != 1:
        sys.exit(f"PRECONDITION REFUSAL: project_tasks {BATCH} rows {len(_p16)} != 1")
    assert _ptn == 14
    if MARK in _b16[0][15] or MARK in _p16[0][_ptn]:
        sys.exit("PRECONDITION REFUSAL: batch/project marker pre-present")

    # ================= Phase 1: read-only build =================
    new_issue = _issue_row(T)
    _validate_issue_row(new_issue, "BUILD")

    # ---- issue_tracker: append ISSUE-P06-055 ----
    new_it = [row[:] for row in _it0]
    new_it.append(new_issue)
    assert_cols(new_it, 17, "issue_tracker(new)")
    assert len(new_it) - 1 == len(_it0) - 1 + 1
    assert new_it[-1][0] == ISSUE_ID and new_it[-1][8] == "OPEN"
    assert sum(1 for r in new_it[1:] if r[0] == ISSUE_ID) == 1

    # ---- batch_tasks / project_tasks: P06-B16 notes tail marker ----
    new_bt = [row[:] for row in _bt0]
    b16i = [i for i, r in enumerate(new_bt) if r and r[0] == BATCH][0]
    new_bt[b16i][15] += BTPT_MARK
    assert new_bt[b16i][15].count(MARK) == 1
    new_pt = [row[:] for row in _pt0]
    p16i = [i for i, r in enumerate(new_pt) if r and r[0] == BATCH][0]
    new_pt[p16i][_ptn] += BTPT_MARK
    assert new_pt[p16i][_ptn].count(MARK) == 1

    # ---- session_history: S-20261130-007 ----
    new_sh = [row[:] for row in read_csv(f"{ROOT}/{SH}")]
    assert_cols(new_sh, 14, "session_history(pre)")
    new_sh.append([SESSION, TODAY,
                   "P06-B16-R1 外审有条件通过的条件闭环：ISSUE-P06-055 补录+记录面（B16 收官）",
                   "P06", PREV_TASK + ";" + TASK,
                   "FUNC-0xd30ee0（sse.(*Server).Publish 返回签名矛盾立册；其余 39 函数零触碰）",
                   SH_W6, SH_W7, "0", "0", SH_W10,
                   f"{ROOT}/tracking/session/session_checkpoint.json",
                   NEXT_PLAN, SH_W13])
    assert_cols(new_sh, 14, "session_history(new)")
    assert not any(r[0] == SESSION for r in new_sh[:-1])

    # ---- checkpoint / manifest ----
    new_ck = json.loads(json.dumps(_ck0))
    new_mf = json.loads(json.dumps(_mf0))
    new_ck["status"] = "P06_IN_PROGRESS"
    new_ck["current_phase"] = "P06_IN_PROGRESS"
    new_ck["current_module_id"] = "MOD-038"
    new_ck["last_session_id"] = SESSION
    new_ck["last_completed_task_id"] = TASK
    new_ck["current_batch_id"] = TASK
    new_ck["pending_task_ids"] = []
    new_ck["open_issue_ids"] = OPEN_NEW
    new_ck["last_checkpoint_time"] = T
    new_ck["next_session_plan"] = NEXT_PLAN
    new_ck["notes"] = _ck0.get("notes", "") + _ck_r1(TODAY)
    assert new_ck["notes"].count(CK_MARK) == 1
    new_mf["status"] = "P06_IN_PROGRESS"
    new_mf["notes"] = (_mf0.get("notes", "")
                       + MF_R1_TMPL.format(SESSION=SESSION, TODAY=TODAY))
    assert new_mf["notes"].count(MF_MARK) == 1

    # ============ Transaction: writes + read-only gate in one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    reg_bytes = open(reg_path, "rb").read()
    snap_bytes = open(snap_path, "rb").read()
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: the four CSV surfaces ----
        p06_txn.atomic_write(f"{ROOT}/{IT}", p06_txn.rows_to_bytes(new_it))
        assert_cols(read_csv(f"{ROOT}/{IT}"), 17, "issue_tracker(final)")
        p06_txn.atomic_write(f"{ROOT}/{BT}", p06_txn.rows_to_bytes(new_bt))
        assert_cols(read_csv(f"{ROOT}/{BT}"), 16, "batch_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{PT}", p06_txn.rows_to_bytes(new_pt))
        assert_cols(read_csv(f"{ROOT}/{PT}"), 15, "project_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")
        # ---- Phase 3: the two JSON surfaces ----
        p06_txn.atomic_write(f"{ROOT}/{CK}",
                             json.dumps(new_ck, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/{MF}",
                             json.dumps(new_mf, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        # ---- zero-artifact assertions: registry/snapshot byte-identical ----
        assert open(reg_path, "rb").read() == reg_bytes, \
            "ZERO-ARTIFACT VIOLATION: artifact_registry bytes changed"
        assert open(snap_path, "rb").read() == snap_bytes, \
            "ZERO-ARTIFACT VIOLATION: snapshot bytes changed"
        # ---- Final gate: bare validator READ-ONLY, INSIDE the envelope; ----
        # ---- sole success confirmation (2718 rows, 0 drift)             ----
        gate_rc = 1  # test-only injection (identical production code path)
        if not inject_gate:
            gate = subprocess.run([sys.executable, "-I",
                                   f"{ROOT}/automation/validators/p06_validate_registry.py"],
                                  capture_output=True, text=True)
            gate_rc = gate.returncode
            if gate_rc != 0:
                sys.exit(f"FATAL: final gate failed (rc={gate_rc}); rolling back all files\n"
                         f"gate stdout: {gate.stdout[-400:]}\ngate stderr: {gate.stderr[-400:]}")
        if inject_gate:
            sys.exit("FATAL: final gate failure injected by --inject-final-gate (test mode); "
                     "rolling back all files")
    except BaseException:
        p06_txn.rollback(states)
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY (no validator invocation allowed
    # here — structurally asserted by --test-no-post-envelope-exit)
    print(f"OK P06-B16-R1 records written with anchor {T} (session {SESSION})")
    print(f"  {ISSUE_ID} appended to issue_tracker (OPEN, {ISSUE_TYPE}; "
          f"{len(new_it) - 1} rows; 050/051/052 kept OPEN); B16 closure wording "
          f"= review PASS + ISSUE-P06-055")
    print(f"  checkpoint open={OPEN_NEW}, last={TASK}/{SESSION}, plan=B16 "
          f"closure + P06-B17 MOD-022; manifest/batch/project/session R1 "
          f"records written")
    print(f"  zero artifact change: registry byte-identical ({REG_ROWS} rows, "
          f"036 v{SNAP_VER}), snapshot not regenerated; bare validator "
          f"0 drift (read-only, inside the envelope); this R1 script not "
          f"registered")


if __name__ == "__main__":
    main()
