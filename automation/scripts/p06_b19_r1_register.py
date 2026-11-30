#!/usr/bin/env python3
"""P06-B19-R1 registration: the external review REJECTED P06-B19 (commit
796b7b7, session S-20261130-012); the two file-plane remediations are already
done by the main session and THIS script closes the registration plane in ONE
transactional envelope (the B18-R1 shape, extended by the issue/checkpoint/
manifest record classes and a carrier-re-verification drill).

THE TWO REMEDIATIONS ON DISK (bytes pinned, asserted before any write):
  1. THREE pseudocode exports §12-sanitized (外审整改①): the inline
     credential literals are replaced by ASCII <redacted:NB@0xADDR> markers
     that PRESERVE the length and the rodata coordinates; the Ghidra len
     fields and the code semantics are untouched:
       analysis/function_reports/FUNC-0xd448c0/pseudocode_ghidra.c —
         <redacted:20B@0x1103de0> (ak) + <redacted:40B@0x111fe07> (sk);
       analysis/function_reports/FUNC-0xd26100/pseudocode_ghidra.c and
       analysis/function_reports/FUNC-0xd27080/pseudocode_ghidra.c —
         <redacted:32B@0x1114145> + <redacted:32B@0x1114165>.
     The three metadata.json files re-pin files.pseudocode_ghidra.c to the
     sanitized bytes (every other field unchanged). On-disk pins asserted:
       d448c0 pc 23532 B / 9d047fa5…   d448c0 md 2289 B / 806ab654…
       d26100 pc 25057 B / 9abccd36…   d26100 md 2478 B / ab8d1fbd…
       d27080 pc 21730 B / 735d51ea…   d27080 md 2486 B / 6c5a4e47…
  2. automation/scripts/p06_b19_register.py — the CRED_RE scan section is
     RECTIFIED (外审整改②): the exclusion face collapses to the P01 frozen
     strings census (ART-P01-008) ONLY, the scan now covers the carrier's own
     source + ALL 255 batch report files (153 writing-plane + 102 new exports:
     disassembly.asm / pseudocode_ghidra.c), the detection shapes are
     ak_/sk_/dataset- prefixed long literals + >=24-char high-entropy
     alphanumeric literals (allowlist annotated per item), and synthetic-
     credential negative self-tests are added (ak_TESTSECRET… form + a 32-char
     high-entropy literal, runtime-assembled). Only the scanner section and
     its self-test block (plus the scanner's own scope print) were touched;
     the already-run registration logic and template texts are unchanged.
     On-disk: 177888 B / sha256 d595c7347e6c0a2014c43cb65dad9f8307f8d818aab1
     dc9e80e30600a73e87c5 (asserted == the constant pin). The production scan
     over the 256-file scope finds ZERO hits.

Registration plane (exactly what this script writes; TOUCHED = [REG, SNAP,
VR, SH, IT, CK, MF]):
  - artifact_registry.csv: the six rows ART-P06-3127/3129/3132/3134/3197/3199
    upgraded IN PLACE v1 -> v2 following the ART-P06-2438 precedent (size/sha
    recomputed from disk and asserted == the pins above; description gains the
    v2 note; created_at/created_by move to THIS session's anchor;
    verification_status stays VERIFIED; related untouched) — plus ART-P06-3311
    upgraded v1 -> v2 (the rectified scanner carrier; description gains the
    外审整改② note; related ART-P06-035;ART-P06-046 carried verbatim); PLUS the
    self-registration row ART-P06-3312 (REMEDIATION_SCRIPT per the
    1894/1996/2439/2832/2833/3055 precedent, sha/size == this script's own
    bytes, tail verified ART-P06-3311 with 3312 free before hard-coding);
  - 036 (ART-P06-036) snapshot row v54 -> v55: the validation snapshot is
    regenerated over the final file set (3390 rows = 3389 + 1 self row,
    0 drift) via the bare validator --json-out + p06_txn.snapshot_gate, then
    the 036 row is re-pinned;
  - validation_results.csv: VAL-P06-002 single row follows the v55 snapshot
    (executed_at := anchor, notes gain the follow marker — the ISSUE-P06-024
    single-row follow policy; VAL-P03-002 stays the single 04:35:34Z row);
  - issue_tracker.csv: the ISSUE-P06-060 row gains the B19-R1 sentence in
    proposed_solution (SINGLE-CELL append: created_at==updated_at preserved —
    the b19 carrier's verify asserts that equality; every other column and
    all other 101 rows untouched; the 056 row's B18 gate-constraint marker is
    asserted read-only);
  - session_history.csv: +1 row S-20261130-013 (14 columns, the R-round
    shape: zero functions touched);
  - session_checkpoint.json: last_completed_task_id=P06-B19-R1,
    last_session_id=S-20261130-013, current_batch_id/current_module_id/
    open_issue_ids/pending/blocked/status/current_phase unchanged (B13-R1
    convention), last_checkpoint_time := anchor, notes gain the Chinese R1
    paragraph, next_session_plan := "B19-R1 待外部复审。…";
  - config/project_manifest.json: notes gain the English R1 paragraph (status
    untouched).

The carrier re-verification gate: because THIS round edits the b19 carrier's
scanner section, --test-carrier-verify builds an isolated tree at the B19
post-state (git archive 796b7b7 + the six sanitized report files + the edited
carrier) with the seven registry rows upgraded EXACTLY as production will
(same upgrade_row code path, same pins) and re-runs the carrier's full
--verify surface there (L1+L2 over 51 functions, issue plane, VR coupling,
session row, reg==disk, bare validator) — PASS proves the registration logic
is unaffected by the scanner edit. The main-checkout carrier --verify stays
structurally pinned to the pre-R1 state (036 v54 / 3389 rows / tail 3311), so
post-R1 it reports exactly those three state-advance assertions as failed;
that is the documented consequence of the state advancing, not an edit
regression, and the final report quotes both runs verbatim.

Explicitly NOT done here: no function-plane work of any kind (R-round = zero
functions; NO L1/L2 rel32 verification, NO p03_validate_classification.py);
function_progress / analysis.md / evidence.json / module_tasks / batch_tasks /
project_tasks / strings_census.txt / .gitignore byte-untouched; ART-P02-002
untouched; export logs not registered; no git commit (main session). Existing
ISSUE-P06-050/051/052/055/056/057/058/059 all stay OPEN.

Discipline (P06-B13-R1..B19 lineage): ONE-SHOT guard over the registration-
plane record classes BEFORE any write; full pre-write precondition block
(checkpoint pinned at the P06-B19/S-20261130-012 state with the pre-R1 plan
and the nine-issue open list; registry 3389 rows tail ART-P06-3311; the seven
target rows at their exact pinned v1 states with the OLD sha/size pins while
the disk bytes sit at the NEW pins; snapshot v54 PASS 0-drift with
executed_at == 036 created_at == VAL-P06-002 executed_at; issue plane at the
pre-append state with the 056 marker; overlay pins 035/046; bare-validator
drift set EXACTLY {the six target rows + ART-P06-3311}); ONE transactional
envelope (the snapshot gate INSIDE; the final gate the sole success
confirmation INSIDE; BaseException rollback restores pre-run bytes of every
touched file); --self-test (assert_cols negatives/positives, upgrade_row pure
positives on the PC/MD/carrier shapes + mutants, the LIVE rectified scanner
driven against production data with positive and negative cases, IT append /
CK / MF / VR-follow / session-row helpers, snapshot arithmetic) / --verify
(read-only post-state) / --check-deliverables (read-only pre-state report:
51 x metadata pin full equality incl. the three re-pinned pseudocode pins,
seven rows at the v1 old values, the 060 R1 marker idempotency refusal; exit
0 iff production may proceed) / --test-refusal (eight scenarios) /
--test-carrier-verify / --test-rollback (isolated tree = git archive 796b7b7
+ version-pinned overlay 035/046 + the edited carrier + the six sanitized
report files + THIS script; injected final-gate failure rolls back
byte-identically; the clean round ends with THIS script's own in-tree
--verify PASS — the B15-R1 lesson; third run refused by the one-shot guard) /
--test-no-post-envelope-exit; all record timestamps == the anchor (argv[1]).

Usage: p06_b19_r1_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --check-deliverables |
            --test-carrier-verify | --test-no-post-envelope-exit |
            --test-refusal | --test-rollback | --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, re, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261130-013"
TASK = "P06-B19-R1"
BATCH = "P06-B19"
PREV_SESSION = "S-20261130-012"
PREV_TASK = "P06-B19"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
VR = "tracking/csv/validation_results.csv"
SH = "tracking/csv/session_history.csv"
IT = "tracking/csv/issue_tracker.csv"
CK = "tracking/session/session_checkpoint.json"
MF = "config/project_manifest.json"
TOUCHED = [REG, SNAP, VR, SH, IT, CK, MF]
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "796b7b7d651eb93a13523fccb65e7c4c25b2116b"  # post-B19 tree (HEAD at build time)
SCRIPT_REL = "automation/scripts/p06_b19_r1_register.py"
CARRIER_REL = "automation/scripts/p06_b19_register.py"

REG_ROWS = 3389             # pre-run registry data rows
REG_TAIL_PREV = "ART-P06-3311"
CARRIER_AID = REG_TAIL_PREV  # the b19 carrier row (upgraded v1 -> v2 here)
SELF_AID = "ART-P06-3312"    # this script's self-registration row
FINAL_ROWS = 3390            # REG_ROWS + 1 self row
SNAP_VER_PREV = "54"
SNAP_VER_NEW = "55"
VR_P03 = "VAL-P03-002"
VR_P03_TS = "2026-11-30T04:35:34Z"
VAL002 = "VAL-P06-002"
VR_FOLLOW = "；executed_at 跟随 v55 快照（B19-R1）"
PREV_ANCHOR = "2026-11-30T15:03:00Z"  # the B19 anchor (036/VR coupling pre-state)

PREV_PLAN = ("B19 待外部复审。下一批：剩余小模块 sweep 批与 MOD-028（19）随 B20 推进；"
             "MOD-040 按 AGENTS §5 版本级识别不入函数批；P10 候选清单随 notes 维护"
             "（059 log.New 并发+050/051/052/057/058+056 处置门禁+060 凭据处置门禁）")
NEW_PLAN = ("B19-R1 待外部复审。下一批：剩余小模块 sweep 批与 MOD-028（19）随 B20 推进；"
            "MOD-040 按 AGENTS §5 版本级识别不入函数批；P10 候选清单随 notes 维护"
            "（059 log.New 并发+050/051/052/057/058+056 处置门禁+060 凭据处置门禁）")
OPEN_ISSUE_IDS = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052",
                  "ISSUE-P06-055", "ISSUE-P06-056", "ISSUE-P06-057",
                  "ISSUE-P06-058", "ISSUE-P06-059", "ISSUE-P06-060"]
ISSUE_060 = "ISSUE-P06-060"
ISSUE_056_MARKER = "P10 门禁约束（B18"  # the B18-appended gate constraint (read-only)
ISSUE_060_TAIL = "P07 重建按配置化形态恢复并在 source_mapping 留 ISSUE 引用"
ISSUE_060_APPEND = ("；B19-R1（S-20261130-013）：三个伪代码导出件内联凭据字面量已按 §12 脱敏"
                    "（<redacted> 标记保留长度与坐标），本批撰写面+新导出件值暴露清零；"
                    "剩余暴露面=P01 strings_census（ART-P01-008 冻结件）与 git 历史"
                    "（既有条件）；轮换+配置迁移处置与 P10 门禁句不变")
# AGENTS §12 security boundary: a REAL key body (6+ alnum/_/- chars after sk-)
# matches CRED_RE and is refused in every row this script writes; the
# "Bearer sk-…" shape mention with the ellipsis passes.
CRED_RE = re.compile(r"sk-[A-Za-z0-9_-]{6,}")

# ---- the seven in-place upgrades (main-session file remediations, pinned) ----
# kind: PC = sanitized pseudocode export (content markers asserted);
#       MD = re-pinned function-report metadata (cross-pin asserted);
#       CARRIER = the rectified b19 registrar (reg==disk asserted).

TARGET_3127 = {
    "aid": "ART-P06-3127", "kind": "PC",
    "path": "analysis/function_reports/FUNC-0xd26100/pseudocode_ghidra.c",
    "task_id": BATCH, "batch_id": BATCH, "fid": "FUNC-0xd26100",
    "module_id": "MOD-017", "type": "PSEUDOCODE", "fmt": "C", "related": "",
    "old_size": "25081",
    "old_sha": "04d7940c193041ebde475a1367f2494362eef97953415870d0586730aee7023b",
    "new_size": 25057,
    "new_sha": "9abccd3642db436670d380317de5e48f47b102aa5dac8cfee049df5f314c7610",
    "old_desc": ("Ghidra 12.2 反编译输出（E2，非源码真相；FAILED 一函数 FUNC-0xd203e0 "
                 "为 exporter marker 文件，F05 规则）"),
    "markers": ("<redacted:32B@0x1114145>", "<redacted:32B@0x1114165>"),
    "v2_note": ("；v2（P06-B19-R1/S-20261130-013 外审整改① §12 凭据脱敏）："
                "伪代码导出件内联凭据字面量以 <redacted:…B@…> 标记脱敏"
                "（长度/坐标保留、Ghidra len 字段与语义未动），sha/size 随写入重算"),
}
TARGET_3132 = {
    "aid": "ART-P06-3132", "kind": "PC",
    "path": "analysis/function_reports/FUNC-0xd27080/pseudocode_ghidra.c",
    "task_id": BATCH, "batch_id": BATCH, "fid": "FUNC-0xd27080",
    "module_id": "MOD-017", "type": "PSEUDOCODE", "fmt": "C", "related": "",
    "old_size": "21754",
    "old_sha": "8285f76abae4b7b4d8258f6a5c19cfb2a3e3b5f76d818ebc3c48828b1dfbb676",
    "new_size": 21730,
    "new_sha": "735d51ea95748f82513196b60a73712fb68ee8774e831d1994de038463e72dca",
    "old_desc": ("Ghidra 12.2 反编译输出（E2，非源码真相；FAILED 一函数 FUNC-0xd203e0 "
                 "为 exporter marker 文件，F05 规则）"),
    "markers": ("<redacted:32B@0x1114145>", "<redacted:32B@0x1114165>"),
    "v2_note": TARGET_3127["v2_note"],
}
TARGET_3197 = {
    "aid": "ART-P06-3197", "kind": "PC",
    "path": "analysis/function_reports/FUNC-0xd448c0/pseudocode_ghidra.c",
    "task_id": BATCH, "batch_id": BATCH, "fid": "FUNC-0xd448c0",
    "module_id": "MOD-027", "type": "PSEUDOCODE", "fmt": "C", "related": "",
    "old_size": "23442",
    "old_sha": "06eaf3fad6c01d5def2e560d6252e6ed7f8aac5ae12dd585a9af9f399a821204",
    "new_size": 23532,
    "new_sha": "9d047fa5be06f72aaa86d0af39a908b355988528e817fcc76c0ab040d968bc56",
    "old_desc": ("Ghidra 12.2 反编译输出（E2，非源码真相；FAILED 一函数 FUNC-0xd203e0 "
                 "为 exporter marker 文件，F05 规则）"),
    "markers": ("<redacted:20B@0x1103de0>", "<redacted:40B@0x111fe07>"),
    "v2_note": TARGET_3127["v2_note"],
}
TARGET_3129 = {
    "aid": "ART-P06-3129", "kind": "MD",
    "path": "analysis/function_reports/FUNC-0xd26100/metadata.json",
    "task_id": BATCH, "batch_id": BATCH, "fid": "FUNC-0xd26100",
    "module_id": "MOD-017", "type": "FUNCTION_REPORT_METADATA", "fmt": "JSON",
    "related": "", "meta_pin_of": "ART-P06-3127",
    "old_size": "2478",
    "old_sha": "7e3ab0aac1afa6974a2987cd3ce9200f20f7b5b51d846797e11b07d51c0f9b45",
    "new_size": 2478,
    "new_sha": "ab8d1fbda66397c7d3d42f63e00f0fcd6795b9e244a9b939ce22c1d0d8508dd5",
    "old_desc": "函数报告元数据（边界/来源/输入钉扎/文件哈希）",
    "v2_note": ("；v2（P06-B19-R1/S-20261130-013 外审整改①随动重钉）："
                "files.pseudocode_ghidra.c 钉扎随 §12 凭据脱敏盘面重算"
                "（2478B/7e3ab0aa…→2478B/ab8d1fbd…），其余字段"
                "（session_id/artifact_ids/created_at/边界/来源钉扎）零变更；"
                "sha/size 随写入重算"),
}
TARGET_3134 = {
    "aid": "ART-P06-3134", "kind": "MD",
    "path": "analysis/function_reports/FUNC-0xd27080/metadata.json",
    "task_id": BATCH, "batch_id": BATCH, "fid": "FUNC-0xd27080",
    "module_id": "MOD-017", "type": "FUNCTION_REPORT_METADATA", "fmt": "JSON",
    "related": "", "meta_pin_of": "ART-P06-3132",
    "old_size": "2486",
    "old_sha": "1b11560911538488a4da32cddf3b6ab328a23854df766952801357f07aa1c1d5",
    "new_size": 2486,
    "new_sha": "6c5a4e47f4b3785ec5328ec71e561c76da7fae8772077ced123a077f1d0992db",
    "old_desc": "函数报告元数据（边界/来源/输入钉扎/文件哈希）",
    "v2_note": ("；v2（P06-B19-R1/S-20261130-013 外审整改①随动重钉）："
                "files.pseudocode_ghidra.c 钉扎随 §12 凭据脱敏盘面重算"
                "（2486B/1b115609…→2486B/6c5a4e47…），其余字段"
                "（session_id/artifact_ids/created_at/边界/来源钉扎）零变更；"
                "sha/size 随写入重算"),
}
TARGET_3199 = {
    "aid": "ART-P06-3199", "kind": "MD",
    "path": "analysis/function_reports/FUNC-0xd448c0/metadata.json",
    "task_id": BATCH, "batch_id": BATCH, "fid": "FUNC-0xd448c0",
    "module_id": "MOD-027", "type": "FUNCTION_REPORT_METADATA", "fmt": "JSON",
    "related": "", "meta_pin_of": "ART-P06-3197",
    "old_size": "2289",
    "old_sha": "d9ed7575949a2d9befa62b39ba72eee144cd8d2544ba2ab8a8bfafe0b4a9501c",
    "new_size": 2289,
    "new_sha": "806ab6544b0425b9b86c1643ca703eaf9cf526fbd6a73cb13f584193f07bb2e0",
    "old_desc": "函数报告元数据（边界/来源/输入钉扎/文件哈希）",
    "v2_note": ("；v2（P06-B19-R1/S-20261130-013 外审整改①随动重钉）："
                "files.pseudocode_ghidra.c 钉扎随 §12 凭据脱敏盘面重算"
                "（2289B/d9ed7575…→2289B/806ab654…），其余字段"
                "（session_id/artifact_ids/created_at/边界/来源钉扎）零变更；"
                "sha/size 随写入重算"),
}
TARGET_CARRIER = {
    "aid": "ART-P06-3311", "kind": "CARRIER", "path": CARRIER_REL,
    "task_id": BATCH, "batch_id": BATCH, "fid": "", "module_id": "",
    "type": "REGISTRATION_SCRIPT", "fmt": "PYTHON",
    "related": "ART-P06-035;ART-P06-046",
    "old_size": "171051",
    "old_sha": "191a7944bce8a940bfa3b87159601544f500825c72a2886d50cd05f544feaafa",
    "new_size": 177888,
    "new_sha": "d595c7347e6c0a2014c43cb65dad9f8307f8d818aab1dc9e80e30600a73e87c5",
    "old_desc_frag": "P06-B19 登记脚本（六仓库模块批",
    "v2_note": ("；v2（P06-B19-R1/S-20261130-013 外审整改②）：CRED_RE 扫描范围整改——"
                "排除面收敛至 P01 冻结 census，新增导出件（asm/伪代码）全覆盖+"
                "合成凭据负向测试；sha/size 随写入重算"),
}
TARGETS = (TARGET_3127, TARGET_3132, TARGET_3197,
           TARGET_3129, TARGET_3134, TARGET_3199, TARGET_CARRIER)
PC_TARGETS = (TARGET_3127, TARGET_3132, TARGET_3197)
MD_TARGETS = (TARGET_3129, TARGET_3134, TARGET_3199)
DRIFT_WANT = {s["aid"] for s in TARGETS}
assert len(DRIFT_WANT) == 7
assert len({s["new_sha"] for s in TARGETS}) == 7
assert all(len(s["old_sha"]) == 64 and len(s["new_sha"]) == 64
           and s["old_sha"] != s["new_sha"] for s in TARGETS)

# ---- record texts ------------------------------------------------------------

SCRIPT_DESC = (
    "P06-B19-R1 外审整改登记脚本（本 R1 载体，沿 3055 惯例同轮自登记，sha/size 实算"
    "==本文件磁盘字节）。任务（B19 外审不通过整改的登记面收口，文件面修改由主会话"
    "完成、本脚本盘面实算断言后重钉）：①外审整改① §12 凭据脱敏重钉——ART-P06-3127/"
    "3132/3197 三个伪代码导出件行 v2 原地升版（2438 先例）：内联凭据字面量以 "
    "<redacted:NB@0xADDR> ASCII 标记脱敏（长度/坐标保留、Ghidra len 字段与语义未动），"
    "25057B/9abccd36…、21730B/735d51ea…、23532B/9d047fa5… 盘面重算==pin 断言；"
    "ART-P06-3129/3134/3199 三个 metadata 行 v2 随动重钉（files.pseudocode_ghidra.c "
    "钉扎随脱敏重算，其余字段零变更）；②外审整改② ART-P06-3311 v2：b19 载体 CRED_RE "
    "扫描段整改（排除面收敛至 P01 冻结 census、脚本自身+255 个交付件全覆盖、"
    "ak_/sk_/dataset- 前缀长串+≥24 纯高熵字母数字字面量检测口径、逐项注释 allowlist、"
    "合成凭据负向自测；登记逻辑与模板文本零改动），177888B/d595c734… 实算==磁盘；"
    "③ART-P06-3312 自登记本脚本（REMEDIATION_SCRIPT）；④ISSUE-P06-060 "
    "proposed_solution 原地追加 B19-R1 句（单列追加、其余 101 行零触碰、056 行 B18 "
    "门禁句断言在位、created_at==updated_at 保持）；⑤036 快照 v54→v55（3390 行="
    "3389+1 本自登记行，0 drift，snapshot_gate 全字段校验）；⑥VAL-P06-002 executed_at "
    "跟随 v55=锚点（ISSUE-P06-024 单行跟随策略）；⑦session_history S-20261130-013 行；"
    "⑧checkpoint（task=P06-B19-R1/last_session=S-20261130-013/notes 追加 R1 段/"
    "next plan=B19-R1 待外部复审，B13-R1 先例：batch/module/open 列不变）与 manifest "
    "notes（英文 R1 段落）更新。零函数触碰（R 轮不跑 L1/L2 rel32、绝不运行 "
    "p03_validate_classification.py）；function_progress/analysis.md/evidence.json/"
    "module_tasks/batch_tasks/project_tasks/strings_census.txt/.gitignore 零触碰；"
    "ART-P02-002 不动；事务载体：一次性守卫+写入前全量预检（裸验证器 drift 集=="
    "{六目标行+3311} 七行断言）+最终门禁在包络内+包络外零验证器+BaseException 字节"
    "回滚；CRED_RE 凭据守卫（AGENTS §12）；自带升级正负自测/活体扫描器生产数据正负"
    "用例（--self-test 经 importlib 驱动整改后载体的 cred_shape_hits）/060 追加与 "
    "CK/MF/VR/会话行助手用例/--test-carrier-verify（B19+脱敏一致树内 b19 载体 "
    "--verify 全量复验 PASS=登记逻辑未受扫描器编辑影响）/拒绝与回滚演练；既有 "
    "ISSUE-P06-050/051/052/055/056/057/058/059/060 保持 OPEN（060 本轮仅单列追加）")

SH_GOAL = ("P06-B19-R1 外审整改登记收口：三个伪代码导出件 §12 凭据脱敏重钉+b19 载体 "
           "CRED_RE 扫描面整改升版+060 单列追加+自登记（B19 复审前置）")
SH_FIDS = ("零函数触碰（纯登记面整改+主会话文件面脱敏重钉：ART-P06-3127/3129/3132/"
           "3134/3197/3199 v2+ART-P06-3311 v2+ART-P06-3312 自登记+036 v55）")
SH_WORK = (
    "B19 外审不通过（commit 796b7b7，S-20261130-012），两项整改文件面由主会话完成并"
    "定稿（六个修改文件）：外审整改①——三个伪代码导出件 §12 凭据脱敏——FUNC-0xd448c0/"
    "pseudocode_ghidra.c（ak 20B @0x1103de0+sk 40B @0x111fe07）、FUNC-0xd26100/"
    "pseudocode_ghidra.c 与 FUNC-0xd27080/pseudocode_ghidra.c（32B @0x1114145/@0x1114165，"
    "Ghidra 合并串两种形态），内联凭据字面量以 <redacted:NB@0xADDR> ASCII 标记脱敏"
    "（长度与坐标保留，Ghidra len 字段与语义未动），三份 metadata.json 的 "
    "files.pseudocode_ghidra.c 钉扎随脱敏重算；外审整改②——b19 登记脚本 CRED_RE "
    "扫描面整改——排除面收敛至 P01 strings_census"
    "（ART-P01-008 冻结件），扫描面=脚本自身+本批 255 个交付件（撰写面 153+新导出件 "
    "102：disassembly.asm/pseudocode_ghidra.c），检测口径=ak_/sk_/dataset- 前缀长串+"
    "≥24 纯高熵字母数字字面量（allowlist 逐项注释），合成凭据负向自测（ak_TESTSECRET…/"
    "32 字节高熵串，运行期拼接）入 --self-test，生产面 256 文件残扫零命中（仅动扫描器段"
    "与其自测段，登记逻辑/模板文本零改动）。本 R1 一次事务登记面收口：①ART-P06-3127/"
    "3132/3197 v2 原地升版+ART-P06-3129/3134/3199 v2 随动重钉（2438 先例：size/sha "
    "盘面重算==pin 断言、description 追加 v2 注记、created_at/created_by=本会话锚点、"
    "VERIFIED/related 不动）；②ART-P06-3311 v2（扫描器整改载体，177888B/d595c734… "
    "实算==磁盘）；③ART-P06-3312 自登记本脚本（REMEDIATION_SCRIPT 沿 3055 惯例）；"
    "④ISSUE-P06-060 proposed_solution 原地追加 B19-R1 句（单列追加、其余列与其余 "
    "101 行零触碰、056 行 B18 门禁句断言在位、created_at==updated_at 保持——b19 载体 "
    "--verify 对 060 行的相等断言不被破坏）；⑤036 快照 v54→v55（3390 行=3389+1 自登记，"
    "0 drift，snapshot_gate 全字段校验）；⑥VAL-P06-002 executed_at 跟随 v55=锚点"
    "（ISSUE-P06-024 单行跟随策略，其余列零触碰）；⑦session_history 本行；⑧checkpoint"
    "（last_completed_task_id=P06-B19-R1、last_session_id=S-20261130-013、notes 追加 "
    "R1 段、next_session_plan=B19-R1 待外部复审；current_batch_id/current_module_id/"
    "open_issue_ids 不变沿 B13-R1 先例）与 manifest notes（英文 R1 段落）。载体复验："
    "b19 载体 --self-test（整改后扫描器正负用例）PASS；--test-carrier-verify 于 "
    "B19+脱敏一致树（796b7b7 基树+六脱敏文件+七行同代码路径升级）内对整改后载体全量 "
    "--verify 复跑 PASS=登记逻辑未受扫描器编辑影响；主检出 b19 --verify 的 036 v54/"
    "快照 3389/registry 尾 3311 三个 B19 定点断言随 R1 推进失效（结构性预期，非编辑"
    "缺陷，最终报告逐字引用两次输出）。零函数触碰（R 轮不跑 L1/L2 rel32、绝不运行 "
    "p03_validate_classification.py）；function_progress/analysis.md/evidence.json/"
    "module_tasks/batch_tasks/project_tasks/strings_census.txt/.gitignore 零触碰；"
    "ART-P02-002 不动；既有 ISSUE-P06-050/051/052/055/056/057/058/059 保持 OPEN")
SH_ARTS = ("automation/scripts/p06_b19_r1_register.py;automation/scripts/"
           "p06_b19_register.py（扫描器段+自测段整改）；tracking/csv/"
           "artifact_registry.csv（六目标行 v2+3311 v2+3312 自登记+036 v55）；"
           "automation/validators/p06_registry_validation.json（v55）；tracking/csv/"
           "validation_results.csv（VAL-P06-002 跟随）；tracking/csv/issue_tracker.csv"
           "（060 行 proposed_solution 单列追加）；tracking/csv/session_history.csv；"
           "tracking/session/session_checkpoint.json；config/project_manifest.json")
SH_ISSUES = ("本批零新增 issue；ISSUE-P06-060 proposed_solution 追加 B19-R1 句"
             "（单列追加、其余列与其余 101 行零触碰，056 行 B18 门禁句断言在位）；"
             "既有 ISSUE-P06-050/051/052/055/056/057/058/059 保持 OPEN")
SH_NOTES = ("复现命令：python3 automation/scripts/p06_b19_r1_register.py --self-test、"
            "--verify、--check-deliverables、--test-carrier-verify 与 "
            "--test-no-post-envelope-exit（应 PASS）；--test-refusal 与 "
            "--test-rollback（隔离树，依赖 git 历史 796b7b7，应 PASS）；python3 -I "
            "automation/validators/p06_validate_registry.py（应 PASS 3390 行 0 drift）；"
            "python3 -I automation/validators/p05_validate_call_graph.py（应 7/7 PASS）；"
            "python3 -I automation/scripts/p06_b19_register.py --self-test（整改后载体"
            "应 PASS）；3311 v2 sha 复算：sha256sum automation/scripts/"
            "p06_b19_register.py（==d595c734…）；六个伪代码/metadata 盘面复算==v2 pin "
            "（--check-deliverables 全等断言）；本提交以 GIT_*_DATE 定点使记录时间=="
            "提交时间；SHA 见 git log")

CK_R1_NOTE = (
    " P06-B19-R1（S-20261130-013，2026-11-30）：B19 外审不通过两项整改一次事务登记"
    "收口（文件面由主会话完成并定稿，六个修改文件）：①三个伪代码导出件 §12 凭据脱敏——"
    "FUNC-0xd448c0（ak 20B @0x1103de0+sk 40B @0x111fe07）/FUNC-0xd26100 与 "
    "FUNC-0xd27080（32B @0x1114145/@0x1114165），内联凭据字面量以 <redacted:NB@0xADDR> "
    "ASCII 标记脱敏（长度与坐标保留，Ghidra len 字段与语义未动），三份 metadata.json "
    "的 files.pseudocode_ghidra.c 钉扎随脱敏重算；②b19 登记脚本 CRED_RE 扫描面整改——"
    "排除面收敛至 P01 strings_census（ART-P01-008 冻结件），扫描面=脚本自身+本批 255 "
    "个交付件（撰写面 153+新导出件 102），检测口径=ak_/sk_/dataset- 前缀长串+≥24 纯"
    "高熵字母数字字面量（allowlist 逐项注释），合成凭据负向自测入 --self-test，生产面 "
    "256 文件残扫零命中（仅动扫描器段与其自测段）。登记面：ART-P06-3127/3129/3132/"
    "3134/3197/3199 六行 v2 原地升版+3311 v2+3312 自登记（REMEDIATION_SCRIPT）+060 "
    "proposed_solution 单列追加 B19-R1 句（其余 101 行零触碰）+036 v55（3390 行 "
    "0 drift）+VAL-P06-002 跟随 v55+session_history S-20261130-013 行。载体复验：b19 "
    "载体 --self-test PASS；--test-carrier-verify 于 B19+脱敏一致树内全量 --verify "
    "复跑 PASS=登记逻辑未受扫描器编辑影响。剩余暴露面=P01 strings_census（ART-P01-008 "
    "冻结件）与 git 历史（既有条件）；轮换+配置迁移处置与 P10 门禁句不变。零函数触碰；"
    "function_progress/analysis.md/evidence.json/module_tasks/batch_tasks/project_"
    "tasks/strings_census.txt/.gitignore 零触碰；ART-P02-002 不动；既有 "
    "ISSUE-P06-050/051/052/055/056/057/058/059 保持 OPEN。")
MF_R1_NOTE = (
    " P06-B19-R1 (S-20261130-013, 2026-11-30): external review REJECTED P06-B19 "
    "(commit 796b7b7); two remediations registered in ONE transaction (file plane "
    "completed by the main session). (1) Sanitization (外审整改①): the three "
    "pseudocode exports — FUNC-0xd448c0 (ak 20B @0x1103de0 + sk 40B @0x111fe07), "
    "FUNC-0xd26100 and FUNC-0xd27080 (32B @0x1114145 / @0x1114165) — carry ASCII "
    "<redacted:NB@0xADDR> markers preserving length and coordinates (Ghidra len "
    "fields and semantics untouched); the three metadata.json files re-pin "
    "files.pseudocode_ghidra.c to the sanitized bytes. (2) Scanner rectification "
    "(外审整改②): the b19 registrar's CRED_RE scan scope now excludes ONLY the P01 "
    "frozen strings census (ART-P01-008) and covers the script source + all 255 "
    "batch deliverables (153 writing-plane + 102 new exports: disassembly.asm / "
    "pseudocode_ghidra.c); detection shapes = ak_/sk_/dataset- prefixed long "
    "literals + >=24-char high-entropy alphanumeric literals with a per-item "
    "annotated allowlist; synthetic-credential negative self-tests added; the "
    "production scan over the 256-file scope finds ZERO hits (only the scanner "
    "section and its self-test block were touched — registration logic and "
    "template texts unchanged). Registration plane: ART-P06-3127/3129/3132/3134/"
    "3197/3199 upgraded v1->v2 in place (size/sha recomputed from disk, "
    "appended v2 notes), ART-P06-3311 upgraded v2 (rectified scanner carrier), ART-P06-3312 "
    "self-registered (REMEDIATION_SCRIPT), ISSUE-P06-060 proposed_solution gains "
    "the B19-R1 sentence (single-cell append, the other 101 rows untouched), 036 "
    "snapshot v54->v55 (3390 rows, 0 drift), VAL-P06-002 follows v55, "
    "session_history S-20261130-013 appended, checkpoint task pointers moved to "
    "P06-B19-R1. Carrier re-verification: the carrier's own --self-test PASSES "
    "post-edit and --test-carrier-verify re-runs the carrier's full --verify "
    "surface inside a B19+sanitization consistent tree with PASS — the "
    "registration logic is unaffected by the scanner edit. Remaining exposure "
    "planes = the P01 frozen strings census and git history (pre-existing "
    "conditions); rotation + config migration and the P10 gate wording unchanged. "
    "Zero function-plane touches; function_progress / analysis.md / evidence.json "
    "/ module_tasks / batch_tasks / project_tasks / strings_census.txt / "
    ".gitignore untouched; ART-P02-002 untouched; existing ISSUE-P06-050..059 "
    "stay OPEN. P06-B19-R1 awaits external re-review.")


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


def scan_cred(rows, tag):
    """AGENTS §12 guard: no credential body in any field of the rows this
    script writes (the shape mention with the ellipsis passes CRED_RE)."""
    for r in rows:
        for j, v in enumerate(r):
            if CRED_RE.search(v):
                sys.exit(f"FATAL: {tag} row {r[0]} col {j}: credential-body "
                         "pattern present (AGENTS §12 — value must never be "
                         "reproduced)")


# --------------------------- row construction helpers -------------------------

def upgrade_row(row, spec, T, size, sha_hex):
    """Pure in-place version upgrade (2438/v2-note append precedent) for one
    target row. Refuses anything but the exact pinned old state; every
    untouched column is carried over verbatim. size/sha_hex are passed in
    (the disk recompute lives at the call sites) so --self-test can exercise
    this production function on synthetic rows."""
    if row[0] != spec["aid"]:
        sys.exit(f"FATAL: upgrade_row called on {row[0]!r} != {spec['aid']}")
    if row[10] != "1":
        sys.exit(f"FATAL: {spec['aid']} version {row[10]!r} != 1 "
                 "(target already upgraded, or drift)")
    if row[8] != spec["old_size"] or row[9] != spec["old_sha"]:
        sys.exit(f"FATAL: {spec['aid']} v1 pin mismatch (size/sha "
                 f"{row[8]!r}/{row[9][:12]}… != {spec['old_size']}/"
                 f"{spec['old_sha'][:12]}…)")
    frag = spec.get("old_desc_frag")
    if frag is not None:
        if frag not in row[13]:
            sys.exit(f"FATAL: {spec['aid']} description missing the v1 "
                     "append pin")
    elif row[13] != spec["old_desc"]:
        sys.exit(f"FATAL: {spec['aid']} description drifted from the v1 pin")
    if str(size) == spec["old_size"] and sha_hex == spec["old_sha"]:
        sys.exit(f"FATAL: {spec['aid']} recomputed bytes equal the v1 pin — "
                 "nothing to upgrade")
    r = list(row)
    r[8] = str(size)
    r[9] = sha_hex
    r[10] = "2"
    r[11] = T
    r[12] = SESSION
    r[13] = row[13] + spec["v2_note"]
    scan_cred([r], spec["aid"])
    return r


def build_self_row(T):
    """The ART-P06-3312 self-registration row (3055 column shape:
    REMEDIATION_SCRIPT/PYTHON, empty function_id/module_id, related
    035;046), sha/size == this script's own bytes."""
    blob = open(os.path.abspath(__file__), "rb").read()
    row = [SELF_AID, TASK, BATCH, "", "", "REMEDIATION_SCRIPT", SCRIPT_REL,
           "PYTHON", str(len(blob)), hashlib.sha256(blob).hexdigest(),
           "1", T, SESSION, SCRIPT_DESC, "VERIFIED",
           "ART-P06-035;ART-P06-046"]
    scan_cred([row], SELF_AID)
    return row


def build_sh_row(T):
    """The S-20261130-013 session_history row (14 columns, the R-round
    shape)."""
    return [SESSION, T[:10], SH_GOAL, "P06", BATCH + ";" + TASK, SH_FIDS,
            SH_WORK, SH_ARTS, "0", "0", SH_ISSUES,
            f"{ROOT}/tracking/session/session_checkpoint.json",
            NEW_PLAN, SH_NOTES]


def validate_sh_row(row, tag, date):
    """Structural + content validation of the S-20261130-013 row (used before
    writing, in --verify, and in --self-test)."""
    if len(row) != 14:
        sys.exit(f"{tag}: session row has {len(row)} columns != 14")
    checks = [
        (row[0] == SESSION, f"session_id {row[0]!r} != {SESSION}"),
        (row[1] == date, f"session_date {row[1]!r} != {date}"),
        (row[2] == SH_GOAL, "session_goal drifted"),
        (row[3] == "P06", "phase_id != P06"),
        (row[4] == BATCH + ";" + TASK, "batch_ids drifted"),
        ("零函数触碰" in row[5], "function_ids missing the zero-touch marker"),
        (row[6] == SH_WORK, "work_completed drifted"),
        ("外审整改①" in row[6] and "外审整改②" in row[6],
         "work_completed missing the two remediation records"),
        ("ART-P06-3312" in row[6] and "v55" in row[6] and "ART-P06-3311" in row[6],
         "work_completed missing the self-row/carrier/snapshot records"),
        ("--test-carrier-verify" in row[6],
         "work_completed missing the carrier re-verification record"),
        (row[8] == "0" and row[9] == "0", "function counts != 0/0"),
        (row[10] == SH_ISSUES, "issues_created drifted"),
        (row[11].endswith("tracking/session/session_checkpoint.json"),
         "checkpoint_path wrong"),
        (row[12] == NEW_PLAN, "next_session_plan != the R1 plan pin "
                              "(the checkpoint IS updated this round)"),
        ("--self-test" in row[13] and "3390" in row[13],
         "notes missing reproduction commands"),
    ]
    bad = [m for ok, m in checks if not ok]
    if bad:
        sys.exit(f"{tag}: session row invalid: " + "; ".join(bad))
    scan_cred([row], tag)


# --------------------------- issue/checkpoint/manifest helpers ----------------

def _find_issue_row(rows, iid, tag):
    hits = [i for i, r in enumerate(rows[1:], 1) if r and r[0] == iid]
    if len(hits) != 1:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {iid} rows {len(hits)} != 1")
    return hits[0]


def check_issue_plane(rows, tag):
    """Read-only pre-state: 102 data rows x 17 cols; the 056 row carries the
    B18 gate marker; the 060 row is OPEN, discovered by the B19 session,
    created_at == updated_at, proposed_solution ends at the registered tail
    and does NOT yet carry the R1 marker. Returns the 060 data index."""
    assert_cols(rows, 17, tag)
    if len(rows) - 1 != 102:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: issue_tracker rows "
                 f"{len(rows) - 1} != 102")
    r56 = rows[_find_issue_row(rows, "ISSUE-P06-056", tag)]
    if ISSUE_056_MARKER not in r56[11]:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: ISSUE-P06-056 proposed_solution "
                 "missing the B18 gate-constraint marker")
    i60 = _find_issue_row(rows, ISSUE_060, tag)
    r60 = rows[i60]
    if r60[8] != "OPEN":
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {ISSUE_060} status {r60[8]!r}")
    if r60[9] != PREV_SESSION:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {ISSUE_060} discovered_session_id "
                 f"{r60[9]!r} != {PREV_SESSION}")
    if r60[14] != r60[15]:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {ISSUE_060} created_at != "
                 "updated_at (the b19 carrier's verify asserts the equality)")
    if not r60[11].endswith(ISSUE_060_TAIL):
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {ISSUE_060} proposed_solution "
                 "does not end at the registered tail")
    if "B19-R1（S-20261130-013）" in r60[11]:
        sys.exit(f"ONE-SHOT GUARD: {tag}: {ISSUE_060} R1 marker already present "
                 "(partially executed run) — refusing to double-append")
    return i60


def apply_issue_append(row):
    """Pure: the ISSUE-060 single-cell proposed_solution append."""
    if "B19-R1（S-20261130-013）" in row[11]:
        sys.exit("FATAL: ISSUE-060 R1 marker already present")
    r = list(row)
    r[11] = r[11] + ISSUE_060_APPEND
    scan_cred([r], ISSUE_060)
    return r


def apply_checkpoint(ck, T):
    """Pure: the R1 checkpoint update (B13-R1 convention: batch/module/open/
    pending/blocked/status/current_phase unchanged). Refuses a partially
    executed run via the session marker."""
    if "（S-20261130-013" in ck.get("notes", ""):
        sys.exit("ONE-SHOT GUARD: checkpoint notes already carry the R1 marker")
    if not iso_ok(T):
        sys.exit("FATAL: production anchor not set")
    want_pre = {"last_completed_task_id": PREV_TASK,
                "last_session_id": PREV_SESSION,
                "current_batch_id": PREV_TASK}
    for k, v in want_pre.items():
        if ck.get(k) != v:
            sys.exit(f"PRECONDITION REFUSAL: checkpoint {k} {ck.get(k)!r} != {v!r}")
    r = json.loads(json.dumps(ck))
    r["last_session_id"] = SESSION
    r["last_completed_task_id"] = TASK
    r["last_checkpoint_time"] = T
    r["next_session_plan"] = NEW_PLAN
    r["notes"] = ck.get("notes", "") + CK_R1_NOTE
    # §12 guard covers the ADDED paragraph only: the pre-existing notes are
    # the main session's committed record (they already contain English
    # "disk-hash-pinned" wording that the sk- lineage pattern false-positives
    # on; rewriting committed history is out of this round's scope)
    scan_cred([[CK_R1_NOTE]], "checkpoint-notes")
    return r


def apply_manifest(mf, T):
    """Pure: the manifest notes gain the English R1 paragraph (status
    untouched). Refuses a partially executed run."""
    if "(S-20261130-013" in mf.get("notes", ""):
        sys.exit("ONE-SHOT GUARD: manifest notes already carry the R1 marker")
    if not iso_ok(T):
        sys.exit("FATAL: production anchor not set")
    r = json.loads(json.dumps(mf))
    r["notes"] = mf.get("notes", "") + MF_R1_NOTE
    # §12 guard covers the ADDED paragraph only (see apply_checkpoint: the
    # committed notes already contain "disk-hash-pinned", a lineage-pattern
    # false positive outside this round's rewrite scope)
    scan_cred([[MF_R1_NOTE]], "manifest-notes")
    return r


# --------------------------- disk / prestate checks ---------------------------

def _disk_targets_check(tag, byid=None):
    """The remediated file bytes on disk must equal the constant pins; the PC
    exports must carry their redaction markers; each MD metadata must re-pin
    the sanitized pseudocode; the carrier bytes must equal the rectified
    pin. Read-only."""
    by_pin = {s["aid"]: s for s in TARGETS}
    for spec in TARGETS:
        p = os.path.join(ROOT, spec["path"])
        if not os.path.exists(p):
            sys.exit(f"PRECONDITION REFUSAL: {tag}: {spec['path']} missing")
        blob = open(p, "rb").read()
        if len(blob) != spec["new_size"] \
                or hashlib.sha256(blob).hexdigest() != spec["new_sha"]:
            sys.exit(f"PRECONDITION REFUSAL: {tag}: {spec['path']} disk bytes "
                     f"({len(blob)}B/{hashlib.sha256(blob).hexdigest()[:12]}…) "
                     f"!= the remediation pin ({spec['new_size']}B/"
                     f"{spec['new_sha'][:12]}…)")
    for spec in PC_TARGETS:
        text = open(os.path.join(ROOT, spec["path"]), encoding="utf-8").read()
        for frag in spec["markers"]:
            if frag not in text:
                sys.exit(f"PRECONDITION REFUSAL: {tag}: {spec['path']} missing "
                         f"the redaction marker {frag!r}")
    for spec in MD_TARGETS:
        pc = by_pin[spec["meta_pin_of"]]
        md = json.loads(open(os.path.join(ROOT, spec["path"]),
                             encoding="utf-8").read())
        pin = md.get("files", {}).get("pseudocode_ghidra.c")
        want = {"size": pc["new_size"], "sha256": pc["new_sha"]}
        if pin != want:
            sys.exit(f"PRECONDITION REFUSAL: {tag}: {spec['path']} "
                     f"files.pseudocode_ghidra.c pin {pin} != {want} "
                     "(the sanitized re-pin is not in place)")


def _check_metadata_pins_all51(tag):
    """Read-only: for ALL 51 B19 functions, the delivered metadata.json pins
    for disassembly.asm / pseudocode_ghidra.c / analysis.md must equal the
    disk bytes (full equality — includes the three re-pinned pseudocode
    pins). The function set is derived from the registry B19 metadata rows."""
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, f"artifact_registry({tag})")
    mds = [r for r in ar[1:] if r[1] == BATCH and r[5] == "FUNCTION_REPORT_METADATA"]
    if len(mds) != 51:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: B19 metadata rows {len(mds)} != 51")
    for r in mds:
        md = json.loads(open(os.path.join(ROOT, r[6]), encoding="utf-8").read())
        d = os.path.dirname(os.path.join(ROOT, r[6]))
        for n in ("disassembly.asm", "pseudocode_ghidra.c", "analysis.md"):
            fp = os.path.join(d, n)
            want = {"size": os.path.getsize(fp), "sha256": sha256(fp)}
            if md.get("files", {}).get(n) != want:
                sys.exit(f"PRECONDITION REFUSAL: {tag}: {r[6]} files[{n}] pin "
                         "does not match disk")


def _assert_script_matches_registry(reg_byid):
    """reg==disk for the self row when it already exists (pre-run skip)."""
    row = reg_byid.get(SELF_AID)
    if row is None:
        return
    blob = open(os.path.abspath(__file__), "rb").read()
    if row[9] != hashlib.sha256(blob).hexdigest() or row[8] != str(len(blob)):
        sys.exit(f"FATAL: executed script bytes differ from registered row "
                 f"{SELF_AID} (reg==disk assertion)")


def _bare_validator_drift(tag):
    """Run the bare validator with a throwaway --json-out (never the tracked
    snapshot) and return (rc, drift artifact-id set). The tracked snapshot is
    not touched."""
    td = tempfile.mkdtemp(prefix="b19r1gate-")
    try:
        out = os.path.join(td, "drift.json")
        proc = subprocess.run([sys.executable, "-I",
                               f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", out,
                               "--executed-at", "2000-01-01T00:00:00Z"],
                              capture_output=True, text=True)
        try:
            j = json.load(open(out, encoding="utf-8"))
        except (json.JSONDecodeError, UnicodeDecodeError, OSError) as e:
            sys.exit(f"FATAL: {tag}: validator snapshot unreadable ({e}); "
                     f"stdout: {proc.stdout[-200:]}")
        return proc.returncode, {d["artifact_id"] for d in j.get("drift", [])}
    finally:
        shutil.rmtree(td, ignore_errors=True)


# --------------------------- VR follow helpers --------------------------------

T_ANCHOR = [""]


def _apply_vr_follow(row):
    """VAL-P06-002 single-row follow update (ISSUE-P06-024): executed_at :=
    anchor, notes += the follow marker. Refuses an already-marked row."""
    if VR_FOLLOW in row[15]:
        sys.exit(f"FATAL: {VAL002} follow marker already present "
                 "(partially executed run) — refusing to double-append")
    if not iso_ok(T_ANCHOR[0]):
        sys.exit("FATAL: production anchor not set")
    r = list(row)
    r[14] = T_ANCHOR[0]
    r[15] = r[15] + VR_FOLLOW
    return r


def _check_vr_pre(rows, snap_exec, tag):
    """Pure helper: the validation_results pre/post contract. Pre-state:
    VAL-P03-002 exactly one row at the 04:35:34Z PASS point; VAL-P06-002
    exactly one row, executed_at == the snapshot executed_at (coupled), no
    follow marker for THIS round."""
    p3 = [r for r in rows[1:] if r and r[0] == VR_P03]
    if len(p3) != 1 or p3[0][10] != "PASS" or p3[0][14] != VR_P03_TS:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {VR_P03} not at the single-row "
                 f"{VR_P03_TS} PASS state (rows={len(p3)}, "
                 f"result={p3 and p3[0][10]!r}, executed_at={p3 and p3[0][14]!r})")
    v2 = [r for r in rows[1:] if r and r[0] == VAL002]
    if len(v2) != 1:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {VAL002} rows {len(v2)} != 1")
    if v2[0][14] != snap_exec:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: {VAL002} executed_at "
                 f"{v2[0][14]!r} != snapshot/036 executed_at {snap_exec!r} "
                 "(the ISSUE-P06-024 coupled state is broken)")
    if VR_FOLLOW in v2[0][15]:
        sys.exit(f"ONE-SHOT GUARD: {tag}: {VAL002} follow marker "
                 f"{VR_FOLLOW!r} already present")
    return v2[0]


def _check_vr_post(rows, snap_exec, tag):
    """--verify surface: the coupled state moved to the v55 anchor."""
    p3 = [r for r in rows[1:] if r and r[0] == VR_P03]
    if len(p3) != 1 or p3[0][10] != "PASS" or p3[0][14] != VR_P03_TS:
        sys.exit(f"VERIFY FAIL: {VR_P03} drifted from the single-row "
                 f"{VR_P03_TS} PASS state")
    v2 = [r for r in rows[1:] if r and r[0] == VAL002]
    if len(v2) != 1 or v2[0][14] != snap_exec or VR_FOLLOW not in v2[0][15]:
        sys.exit(f"VERIFY FAIL: {VAL002} not at the coupled v55 follow state "
                 f"(rows={len(v2)}, executed_at={v2 and v2[0][14]!r} vs "
                 f"{snap_exec!r}, marker="
                 f"{'present' if v2 and VR_FOLLOW in v2[0][15] else 'absent'})")


# ------------------------------ self-test -----------------------------------

def _load_carrier():
    """Import the LIVE edited b19 carrier module (its scanner section is the
    object of the 外审整改② verification). Module level is side-effect free
    (constants + self-asserts only)."""
    import importlib.util
    spec = importlib.util.spec_from_file_location(
        "p06_b19_register_carrier", os.path.join(ROOT, CARRIER_REL))
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def run_self_test():
    # assert_cols: negatives then positives at the written widths
    for _rows, _n, _name in (([["h"] * 16, ["x"] * 15], 16, "neg-15col-reg"),
                             ([["h"] * 17, ["x"] * 16], 17, "neg-16col-it"),
                             ([["h"] * 14, ["x"] * 13], 14, "neg-13col-sh")):
        try:
            assert_cols(_rows, _n, "selftest-" + _name)
            sys.exit(f"SELF-TEST FAIL: short row accepted ({_name})")
        except SystemExit as e:
            if "col mismatch" not in str(e):
                raise
    try:
        assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-pos-16")
        assert_cols([["h"] * 17, ["ok"] * 17], 17, "selftest-pos-17")
        assert_cols([["h"] * 14, ["ok"] * 14], 14, "selftest-pos-14")
    except SystemExit as e:
        sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
    # upgrade_row (production function, pure entry): positives + mutants
    T0 = "2026-12-31T00:00:00Z"
    v1pc = ["ART-P06-3127", BATCH, BATCH, "FUNC-0xd26100", "MOD-017",
            "PSEUDOCODE", TARGET_3127["path"], "C",
            TARGET_3127["old_size"], TARGET_3127["old_sha"], "1",
            PREV_ANCHOR, PREV_SESSION, TARGET_3127["old_desc"], "VERIFIED", ""]
    up = upgrade_row(v1pc, TARGET_3127, T0, TARGET_3127["new_size"],
                     TARGET_3127["new_sha"])
    assert up[0:8] == v1pc[0:8], "identity columns drifted"
    assert up[8] == str(TARGET_3127["new_size"]) and up[9] == TARGET_3127["new_sha"]
    assert up[10] == "2" and up[11] == T0 and up[12] == SESSION
    assert up[13] == TARGET_3127["old_desc"] + TARGET_3127["v2_note"]
    assert up[13].count("；v2（") == 1 and up[13].endswith("sha/size 随写入重算")
    assert up[14] == "VERIFIED" and up[15] == "", "VERIFIED/related drifted"
    for _tag, _mut, _msg in (
            ("wrong-id", lambda r: r.__setitem__(0, "ART-P06-9999"),
             "upgrade_row called on"),
            ("already-v2", lambda r: r.__setitem__(10, "2"), "version"),
            ("old-sha-drift", lambda r: r.__setitem__(9, "0" * 64),
             "v1 pin mismatch"),
            ("desc-drift", lambda r: r.__setitem__(13, "x"), "description drifted")):
        _r = v1pc[:]
        _mut(_r)
        try:
            upgrade_row(_r, TARGET_3127, T0, TARGET_3127["new_size"],
                        TARGET_3127["new_sha"])
            sys.exit(f"SELF-TEST FAIL: upgrade mutant accepted ({_tag})")
        except SystemExit as e:
            if _msg not in str(e):
                raise
    try:  # recomputed bytes == the v1 pin -> nothing to upgrade
        upgrade_row(v1pc, TARGET_3127, T0, int(TARGET_3127["old_size"]),
                    TARGET_3127["old_sha"])
        sys.exit("SELF-TEST FAIL: no-op upgrade accepted")
    except SystemExit as e:
        if "nothing to upgrade" not in str(e):
            raise
    # the MD shape and the carrier shape through the same production function
    v1md = ["ART-P06-3129", BATCH, BATCH, "FUNC-0xd26100", "MOD-017",
            "FUNCTION_REPORT_METADATA", TARGET_3129["path"], "JSON",
            TARGET_3129["old_size"], TARGET_3129["old_sha"], "1",
            PREV_ANCHOR, PREV_SESSION, TARGET_3129["old_desc"], "VERIFIED", ""]
    upmd = upgrade_row(v1md, TARGET_3129, T0, TARGET_3129["new_size"],
                       TARGET_3129["new_sha"])
    assert upmd[10] == "2" and upmd[13].endswith(TARGET_3129["v2_note"]) \
        and "7e3ab0aa…→2478B/ab8d1fbd…" in upmd[13]
    v1ca = ["ART-P06-3311", BATCH, BATCH, "", "", "REGISTRATION_SCRIPT",
            CARRIER_REL, "PYTHON", TARGET_CARRIER["old_size"],
            TARGET_CARRIER["old_sha"], "1", PREV_ANCHOR, PREV_SESSION,
            "P06-B19 登记脚本（六仓库模块批沿 B14/B18 先例……）", "VERIFIED",
            TARGET_CARRIER["related"]]
    upca = upgrade_row(v1ca, TARGET_CARRIER, T0, TARGET_CARRIER["new_size"],
                       TARGET_CARRIER["new_sha"])
    assert upca[10] == "2" and upca[13].endswith(TARGET_CARRIER["v2_note"]) \
        and upca[15] == TARGET_CARRIER["related"]
    # CRED_RE boundary (AGENTS §12): the shape mention passes, a real key
    # body is refused by the row scanner
    assert not CRED_RE.search("以 \"Bearer sk-…\" 形态硬编码")
    assert CRED_RE.search("Bearer sk-abc123DEFxyz456")
    scan_cred([["X", "fine"]], "selftest-cred-positive")
    try:
        scan_cred([["X", "body sk-abc123DEFxyz456"]], "selftest-cred-negative")
        sys.exit("SELF-TEST FAIL: credential body accepted")
    except SystemExit as e:
        if "credential-body" not in str(e):
            raise
    # 外审整改② scanner verification: drive the LIVE rectified carrier scanner
    # against PRODUCTION data — zero hits on a real sanitized export and on
    # BOTH script sources; synthetic shapes (runtime-assembled so neither
    # source carries a matching literal) are caught
    carrier = _load_carrier()
    real_pc = open(f"{ROOT}/analysis/function_reports/"
                   "FUNC-0xd448c0/pseudocode_ghidra.c", encoding="utf-8").read()
    assert carrier.cred_shape_hits(real_pc) == []
    assert carrier.cred_shape_hits(open(os.path.abspath(__file__),
                                        encoding="utf-8").read()) == []
    assert carrier.cred_shape_hits(open(os.path.join(ROOT, CARRIER_REL),
                                        encoding="utf-8").read()) == []
    _ak = "ak_" + "TESTSECRET" + "0123456789" + "abcdef"
    _he = "Qm8Xk2" + "Nv9Rt4Ww7" + "Yz3Bc6Ff1" + "Jj5Ll0Hd"
    _ds = "dataset-" + "9f8e7d6c5b4a3219"
    _tk = "A1b2C3" + "d4E5f6G7h8" + "J9k0L1m2Np4q6"
    assert carrier.cred_shape_hits("body " + _ak) == [_ak]
    assert carrier.cred_shape_hits("secret " + _he) == [_he]
    assert carrier.cred_shape_hits("id " + _ds) == [_ds]
    assert carrier.cred_shape_hits("token " + _tk) == [_tk]
    assert carrier.cred_shape_hits(
        "config gpu_usage_local_expire_second model 360gpt-S2-V9 path "
        "/apis/adm/v1 digest " + "a1" * 32 + " ident "
        "getPreReportActionResult marker <redacted:32B@0x1114145>") == []
    assert carrier.cred_shape_hits(real_pc + " body " + _ak) == [_ak]
    # the carrier's own full self-test (its updated §12 block) must pass too
    # (run in-process is not possible — the carrier's main() is entry-guarded;
    # the production run below exercises its scan path instead)
    # ISSUE-060 single-cell append: positive once, double refused
    _r60 = ([ISSUE_060] + ["x"] * 10 + ["密钥轮换；" + ISSUE_060_TAIL]
            + ["", "a1", PREV_ANCHOR, PREV_ANCHOR, ""])
    assert len(_r60) == 17
    _r60[8], _r60[9] = "OPEN", PREV_SESSION
    _r60n = apply_issue_append(_r60)
    assert _r60n[11].endswith(ISSUE_060_APPEND) \
        and _r60n[11].index(ISSUE_060_TAIL) < _r60n[11].index("；B19-R1（")
    assert len(_r60n) == 17
    try:
        apply_issue_append(_r60n)
        sys.exit("SELF-TEST FAIL: double issue append accepted")
    except SystemExit as e:
        if "already present" not in str(e):
            raise
    # checkpoint apply: positive with exact field diff; negative on marker
    _ck = {"last_completed_task_id": PREV_TASK, "last_session_id": PREV_SESSION,
           "current_batch_id": PREV_TASK, "current_module_id": "MOD-014",
           "status": "P06_IN_PROGRESS", "notes": "seed", "next_session_plan":
           PREV_PLAN, "last_checkpoint_time": PREV_ANCHOR,
           "open_issue_ids": list(OPEN_ISSUE_IDS), "pending_task_ids": [],
           "blocked_task_ids": [], "current_phase": "P06_IN_PROGRESS"}
    T_ANCHOR[0] = T0
    _ckn = apply_checkpoint(_ck, T0)
    _diff = {k for k in set(_ck) | set(_ckn) if _ck.get(k) != _ckn.get(k)}
    assert _diff == {"last_session_id", "last_completed_task_id",
                     "last_checkpoint_time", "next_session_plan", "notes"}, _diff
    assert _ckn["current_batch_id"] == PREV_TASK \
        and _ckn["current_module_id"] == "MOD-014" \
        and _ckn["open_issue_ids"] == list(OPEN_ISSUE_IDS)
    _ck2 = json.loads(json.dumps(_ckn))
    try:
        apply_checkpoint(_ck2, T0)
        sys.exit("SELF-TEST FAIL: checkpoint R1 marker re-apply accepted")
    except SystemExit as e:
        if "already carry the R1 marker" not in str(e):
            raise
    _mf = {"status": "P06_IN_PROGRESS", "notes": "seed"}
    _mfn = apply_manifest(_mf, T0)
    assert set(_mf) | set(_mfn) and _mf["status"] == _mfn["status"] \
        and "(S-20261130-013" in _mfn["notes"]
    try:
        apply_manifest(_mfn, T0)
        sys.exit("SELF-TEST FAIL: manifest R1 marker re-apply accepted")
    except SystemExit as e:
        if "already carry the R1 marker" not in str(e):
            raise
    # production-data coverage: the LIVE pre-R1 checkpoint/manifest plus the
    # appended paragraphs (the drill-native path — catches §12 shapes in the
    # pre-existing record text interacting with this round's appends)
    _ck_live = json.load(open(f"{ROOT}/{CK}", encoding="utf-8"))
    _mf_live = json.load(open(f"{ROOT}/{MF}", encoding="utf-8"))
    assert "（S-20261130-013" not in _ck_live.get("notes", "")
    assert "(S-20261130-013" not in _mf_live.get("notes", "")
    assert apply_checkpoint(_ck_live, T0)["notes"].endswith(CK_R1_NOTE)
    assert apply_manifest(_mf_live, T0)["notes"].endswith(MF_R1_NOTE)
    # VR follow: positive + negatives on synthetic 16-col rows
    def _vr(vid, ts, result="PASS", notes="n"):
        return [vid, "STATIC_CONSISTENCY", "REPO", "", "t", "env", "bid", "rev",
                "exp", "act", result, "diff", "EV", "ART", ts, notes]
    _good = [["h"] * 16, _vr(VR_P03, VR_P03_TS), _vr(VAL002, PREV_ANCHOR)]
    got = _check_vr_pre(_good, PREV_ANCHOR, "selftest-vr-positive")
    assert got[14] == PREV_ANCHOR and VR_FOLLOW not in got[15]
    for _tag, _rows, _se in (
            ("p03-wrong-ts", [["h"] * 16, _vr(VR_P03, "2026-11-30T04:35:35Z"),
                              _vr(VAL002, PREV_ANCHOR)], PREV_ANCHOR),
            ("v2-decoupled", [["h"] * 16, _vr(VR_P03, VR_P03_TS),
                              _vr(VAL002, "2026-11-30T07:00:00Z")], PREV_ANCHOR),
            ("v2-marked", [["h"] * 16, _vr(VR_P03, VR_P03_TS),
                           _vr(VAL002, PREV_ANCHOR, notes="x" + VR_FOLLOW)],
             PREV_ANCHOR),
            ("v2-missing", [["h"] * 16, _vr(VR_P03, VR_P03_TS)], PREV_ANCHOR)):
        try:
            _check_vr_pre(_rows, _se, "selftest-vr-" + _tag)
            sys.exit(f"SELF-TEST FAIL: VR negative accepted ({_tag})")
        except SystemExit as e:
            if "PRECONDITION REFUSAL" not in str(e) and "ONE-SHOT GUARD" not in str(e):
                raise
    _marked = _apply_vr_follow(_vr(VAL002, PREV_ANCHOR))
    assert _marked[14] == T0 and VR_FOLLOW in _marked[15]
    try:
        _apply_vr_follow(_marked)
        sys.exit("SELF-TEST FAIL: double VR follow append accepted")
    except SystemExit as e:
        if "already present" not in str(e):
            raise
    T_ANCHOR[0] = ""
    # session row: production construction passes the validator; mutants refused
    T_ANCHOR[0] = "2026-11-30T00:00:00Z"
    row = build_sh_row("2026-11-30T00:00:00Z")
    validate_sh_row(row, "selftest-sh-positive", "2026-11-30")
    assert row[12] == NEW_PLAN and row[8] == row[9] == "0"
    for _tag, _mut in (
            ("wrong-session", lambda r: r.__setitem__(0, "S-20261130-012")),
            ("short", lambda r: r.__delitem__(13)),
            ("plan-drift", lambda r: r.__setitem__(12, PREV_PLAN)),
            ("counts-nonzero", lambda r: r.__setitem__(8, "3"))):
        _r = row[:]
        _mut(_r)
        try:
            validate_sh_row(_r, "selftest-sh-" + _tag, "2026-11-30")
            sys.exit(f"SELF-TEST FAIL: session-row mutant accepted ({_tag})")
        except SystemExit as e:
            if "session row invalid" not in str(e) and "columns != 14" not in str(e):
                raise
    T_ANCHOR[0] = ""
    # arithmetic pins
    assert FINAL_ROWS == REG_ROWS + 1
    assert SNAP_VER_NEW != SNAP_VER_PREV and REG_TAIL_PREV == CARRIER_AID
    assert SELF_AID == "ART-P06-3312" and CARRIER_AID == "ART-P06-3311"
    assert DRIFT_WANT == {s["aid"] for s in TARGETS}
    assert len(OPEN_ISSUE_IDS) == 9 and len(set(OPEN_ISSUE_IDS)) == 9
    print("SELF-TEST PASS: assert_cols rejects 15/16/13-col rows and accepts "
          "well-formed 16/17/14-col rows; upgrade_row production function: "
          "positives on the PC/MD/carrier spec shapes (identity columns "
          "verbatim, only size/sha/version/created_at/created_by/description "
          "rewritten) and four mutants + the no-op upgrade refused; CRED_RE "
          "boundary: the 'Bearer sk-…' shape mention passes and a real key "
          "body is refused (AGENTS §12); 外审整改② scanner: the LIVE rectified "
          "carrier cred_shape_hits finds ZERO hits on the real FUNC-0xd448c0 "
          "pseudocode export and on BOTH script sources, catches the "
          "ak_TESTSECRET… prefixed body, a 32-char high-entropy literal, a "
          "dataset- prefixed id and a >=24 mixed-case digit-bearing token, "
          "passes the allowlisted config-key/model-name/endpoint-path/digest/"
          "identifier/redaction-marker mentions, and catches a synthetic body "
          "injected into the real export bytes; ISSUE-060 single-cell append "
          "applies once and refuses a double; checkpoint/manifest applies move "
          "exactly the declared field sets and refuse the R1 marker re-apply; "
          "VR pre-contract: positive passes, four negatives refused and the "
          "single-row follow appends exactly once; session row: production "
          "construction validates, four mutants refused; arithmetic 3390=="
          "3389+1, snapshot 54->55, tail 3311, self id 3312, drift set == the "
          "seven target rows, nine-issue open list")
    return


# ------------------------------ verify ---------------------------------------

def run_verify():
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != SELF_AID:
        sys.exit(f"VERIFY FAIL: registry not at the post-R1 state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]})")
    r36 = byid.get("ART-P06-036")
    if r36 is None or r36[10] != SNAP_VER_NEW:
        sys.exit(f"VERIFY FAIL: 036 version {r36 and r36[10]} != {SNAP_VER_NEW}")
    snap_path = f"{ROOT}/{SNAP}"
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
    for spec in TARGETS:
        r = byid.get(spec["aid"])
        disk = open(os.path.join(ROOT, spec["path"]), "rb").read()
        if r is None or [r[8], r[9]] != [str(len(disk)),
                                         hashlib.sha256(disk).hexdigest()] \
                or r[10] != "2" or r[12] != SESSION or r[11] != anchor \
                or r[14] != "VERIFIED" or r[15] != spec["related"]:
            sys.exit(f"VERIFY FAIL: {spec['aid']} not at the expected upgraded "
                     "state (disk re-pin, session stamps, VERIFIED, related)")
        frag = spec.get("old_desc_frag")
        note = spec["v2_note"]
        if frag is not None:
            if not (r[13].endswith(note) and frag in r[13]):
                sys.exit(f"VERIFY FAIL: {spec['aid']} description append shape")
        elif r[13] != spec["old_desc"] + note:
            sys.exit(f"VERIFY FAIL: {spec['aid']} description != v2 append shape")
    if byid.get(SELF_AID) is None:
        sys.exit(f"VERIFY FAIL: {SELF_AID} missing")
    _assert_script_matches_registry(byid)
    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results(verify)")
    _check_vr_post(vr, anchor, "VERIFY")
    it = read_csv(f"{ROOT}/{IT}")
    assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != 102:
        sys.exit(f"VERIFY FAIL: issue_tracker rows {len(it) - 1} != 102")
    r56 = it[_find_issue_row(it, "ISSUE-P06-056", "VERIFY")]
    if ISSUE_056_MARKER not in r56[11]:
        sys.exit("VERIFY FAIL: ISSUE-P06-056 B18 gate marker missing")
    r60 = it[_find_issue_row(it, ISSUE_060, "VERIFY")]
    if r60[8] != "OPEN" or r60[14] != r60[15] \
            or not r60[11].endswith(ISSUE_060_APPEND):
        sys.exit(f"VERIFY FAIL: {ISSUE_060} not at the single-cell appended state")
    scan_cred([r60], "VERIFY")
    sh = read_csv(f"{ROOT}/{SH}")
    assert_cols(sh, 14, "session_history(verify)")
    shr = [r for r in sh[1:] if r and r[0] == SESSION]
    if len(shr) != 1:
        sys.exit(f"VERIFY FAIL: {SESSION} rows {len(shr)} != 1")
    validate_sh_row(shr[0], "VERIFY", anchor[:10])
    ck = json.load(open(f"{ROOT}/{CK}", encoding="utf-8"))
    if ck.get("last_completed_task_id") != TASK \
            or ck.get("last_session_id") != SESSION \
            or ck.get("current_batch_id") != PREV_TASK \
            or ck.get("next_session_plan") != NEW_PLAN \
            or ck.get("last_checkpoint_time") != anchor \
            or not ck.get("notes", "").endswith(CK_R1_NOTE) \
            or ck.get("open_issue_ids") != OPEN_ISSUE_IDS \
            or ck.get("pending_task_ids") != [] \
            or ck.get("blocked_task_ids") != []:
        sys.exit("VERIFY FAIL: checkpoint not at the R1 post-state")
    mf = json.load(open(f"{ROOT}/{MF}", encoding="utf-8"))
    if mf.get("status") != "P06_IN_PROGRESS" \
            or not mf.get("notes", "").endswith(MF_R1_NOTE):
        sys.exit("VERIFY FAIL: manifest not at the R1 post-state")
    scan_cred([shr[0]], "VERIFY")
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: bare validator rc={g.returncode}: {g.stdout[-300:]}")
    print(f"VERIFY PASS: registry {FINAL_ROWS} rows tail {SELF_AID}; "
          f"six target rows + {CARRIER_AID} at v2 with disk-recomputed "
          f"size/sha, appended version notes, session stamps, VERIFIED and "
          f"related untouched; {SELF_AID} self-registered (REMEDIATION_SCRIPT, "
          f"reg==disk); 036 v55 pinning the on-disk v55 snapshot ({FINAL_ROWS} "
          f"rows PASS 0 drift); four-way anchor coupling at {anchor}; "
          f"VAL-P06-002 following v55 with the follow marker, VAL-P03-002 "
          f"untouched; {ISSUE_060} single-cell R1 append in place (102 rows, "
          f"056 marker asserted, created_at==updated_at preserved); "
          f"{SESSION} session row valid; checkpoint/manifest at the R1 "
          f"post-state; bare validator 0 drift")


# --------------------------- read-only prestate report -----------------------

def run_check_deliverables():
    """--check-deliverables: read-only report of the R1 pre-state (the seven
    target rows + the six remediated files + the whole registration plane +
    the 51x metadata pin full-equality + the 060 idempotency marker). Exit 0
    iff production may proceed."""
    ok = True

    def rep(name, cond, detail=""):
        nonlocal ok
        print(f"  [{'PASS' if cond else 'FAIL'}] {name}" + (f" — {detail}" if detail else ""))
        ok = ok and cond

    print(f"CHECK-DELIVERABLES against {ROOT}")
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar[1:]}
    r36 = byid.get("ART-P06-036")
    rep(f"registry rows == {REG_ROWS}", len(ar) - 1 == REG_ROWS, str(len(ar) - 1))
    rep(f"registry tail == {REG_TAIL_PREV}", ar[-1][0] == REG_TAIL_PREV, ar[-1][0])
    rep(f"{SELF_AID} free", SELF_AID not in byid)
    rep(f"036 v{SNAP_VER_PREV}", r36 is not None and r36[10] == SNAP_VER_PREV,
        r36 and r36[10])
    for spec in TARGETS:
        r = byid.get(spec["aid"])
        frag = spec.get("old_desc_frag")
        rep(f"{spec['aid']} at the pinned v1 pre-upgrade state",
            r is not None and r[10] == "1" and r[8] == spec["old_size"]
            and r[9] == spec["old_sha"]
            and (frag in r[13] if frag is not None else r[13] == spec["old_desc"])
            and r[14] == "VERIFIED" and r[15] == spec["related"]
            and r[11] == PREV_ANCHOR and r[12] == PREV_SESSION,
            r and f"v{r[10]} {r[8]}B")
        p = os.path.join(ROOT, spec["path"])
        disk_ok = os.path.exists(p) and os.path.getsize(p) == spec["new_size"] \
            and sha256(p) == spec["new_sha"]
        rep(f"{spec['path']} disk bytes == the remediation pin", disk_ok)
    try:
        _disk_targets_check("check-deliverables")
        rep("redaction markers + metadata cross-pins in place "
            "(" + ", ".join(m for s in PC_TARGETS for m in s["markers"]) + ")",
            True)
    except SystemExit as e:
        rep("disk content checks", False, str(e))
    try:
        _check_metadata_pins_all51("check-deliverables")
        rep("51 x metadata.json files.{asm,pseudocode,analysis.md} pins == disk "
            "(full equality, incl. the three re-pinned pseudocode pins)", True)
    except SystemExit as e:
        rep("51 x metadata pin equality", False, str(e))
    it = read_csv(f"{ROOT}/{IT}")
    try:
        i60 = check_issue_plane(it, "check-deliverables")
        rep("issue plane at the pre-append state (102 rows, 056 B18 marker, "
            "060 tail pin, created_at==updated_at)", True)
        rep(f"{ISSUE_060} R1 marker absent (idempotency: a second run refuses)",
            "B19-R1（S-20261130-013）" not in it[i60][11])
    except SystemExit as e:
        rep("issue plane pre-state", False, str(e))
    snap_path = f"{ROOT}/{SNAP}"
    try:
        snap = json.load(open(snap_path, encoding="utf-8"))
    except (json.JSONDecodeError, UnicodeDecodeError, OSError):
        snap = {}
    rep(f"snapshot at v{SNAP_VER_PREV} PASS 0-drift {REG_ROWS}",
        snap.get("rows_total") == REG_ROWS and snap.get("result") == "PASS"
        and snap.get("drift") == [] and snap.get("missing") == [],
        f"{snap.get('rows_total')}/{snap.get('result')}")
    rep("snapshot executed_at == 036 created_at",
        snap.get("executed_at") == (r36 and r36[11]),
        f"{snap.get('executed_at')} vs {r36 and r36[11]}")
    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results(pre)")
    try:
        _check_vr_pre(vr, snap.get("executed_at"), "check-deliverables")
        rep(f"VR coupling: {VR_P03} single row @{VR_P03_TS} PASS + {VAL002} "
            "executed_at == snapshot, no R1 follow marker", True)
    except SystemExit as e:
        rep("VR coupling", False, str(e))
    sh = read_csv(f"{ROOT}/{SH}")
    assert_cols(sh, 14, "session_history(pre)")
    rep(f"{SESSION} free in session_history",
        not any(r and r[0] == SESSION for r in sh[1:]))
    ck = json.load(open(f"{ROOT}/{CK}", encoding="utf-8"))
    rep(f"checkpoint at {PREV_TASK}/{PREV_SESSION}",
        ck.get("last_completed_task_id") == PREV_TASK
        and ck.get("last_session_id") == PREV_SESSION
        and ck.get("current_batch_id") == PREV_TASK,
        f"{ck.get('last_completed_task_id')}/{ck.get('last_session_id')}")
    rep("checkpoint open list == the nine issues, pending/blocked empty",
        ck.get("open_issue_ids") == OPEN_ISSUE_IDS
        and ck.get("pending_task_ids") == [] and ck.get("blocked_task_ids") == [])
    rep("checkpoint next_session_plan at the pre-R1 pin",
        ck.get("next_session_plan") == PREV_PLAN)
    mf = json.load(open(f"{ROOT}/{MF}", encoding="utf-8"))
    rep("manifest status P06_IN_PROGRESS without the R1 marker",
        mf.get("status") == "P06_IN_PROGRESS"
        and "(S-20261130-013" not in mf.get("notes", ""))
    live = byid
    for rel, aid in OVERLAY_PINNED:
        row = live.get(aid)
        blob = open(os.path.join(ROOT, rel), "rb").read()
        rep(f"overlay pin {rel}",
            row is not None and hashlib.sha256(blob).hexdigest() == row[9]
            and str(len(blob)) == row[8])
    rc, drift = _bare_validator_drift("check-deliverables")
    rep(f"bare validator drift set == exactly the seven target rows "
        f"{{{', '.join(sorted(DRIFT_WANT))}}}",
        rc != 0 and drift == DRIFT_WANT,
        f"rc={rc}, drift={sorted(drift)}")
    print("CHECK-DELIVERABLES: " + ("CLEAN — production run may proceed" if ok
                                    else "NOT CLEAN — fix the FAIL lines above first"))
    sys.exit(0 if ok else 1)


# ------------------------------ drills ---------------------------------------

def _overlay_test_tree(td):
    """Drill tree = git archive BASE_COMMIT + version-pinned shared scripts +
    the EDITED b19 carrier + the six sanitized report files + THIS script —
    the exact pre-R1 production state (the base tree's report files are
    pre-sanitization and its carrier is pre-rectification). The seven fix
    targets (six report files + the carrier) are overlaid WITHOUT a registry
    pin check: pre-run their live rows legitimately still pin the OLD bytes;
    only the shared 035/046 scripts are pin-checked (R16 discipline applies
    to the shared infrastructure and to the self row, checked in main)."""
    subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                   stdout=open(os.path.join(td, "base.tar"), "wb"))
    subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
    live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
    overlay = [(rel, aid) for rel, aid in OVERLAY_PINNED]
    overlay.append((CARRIER_REL, None))
    overlay.append((SCRIPT_REL, None))
    for spec in TARGETS:
        if spec["kind"] in ("PC", "MD"):
            overlay.append((spec["path"], None))
    for rel, aid in overlay:
        blob = open(os.path.join(ROOT, rel), "rb").read()
        if aid is not None:
            row = live[aid]
            if hashlib.sha256(blob).hexdigest() != row[9] \
                    or str(len(blob)) != row[8]:
                sys.exit(f"DRILL FAIL: version pinning: {rel} does not match "
                         f"registry row {aid} (sha256/size)")
        dst = os.path.join(td, rel)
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
                           os.path.join(td, SCRIPT_REL),
                           T, "--root", td, *extra],
                          capture_output=True, text=True, cwd=td)


def run_test_carrier_verify(T):
    """--test-carrier-verify: the B19+sanitization consistent tree (git
    archive 796b7b7 + the six sanitized report files + the EDITED carrier)
    with the seven registry rows upgraded by THIS script's own production
    upgrade_row code path — then the carrier's full --verify surface must
    PASS there, proving the registration logic is unaffected by the 外审整改②
    scanner edit."""
    td = tempfile.mkdtemp(prefix="p06b19r1carrierverify-")
    try:
        _overlay_test_tree(td)
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        assert_cols(rows, 16, "artifact_registry(carrier-verify-tree)")
        byid = {r[0]: i for i, r in enumerate(rows)}
        for spec in TARGETS:
            i = byid[spec["aid"]]
            disk = open(os.path.join(td, spec["path"]), "rb").read()
            rows[i] = upgrade_row(rows[i], spec, T, len(disk),
                                  hashlib.sha256(disk).hexdigest())
        _write_csv(regp, rows)
        r = subprocess.run([sys.executable, "-I",
                            os.path.join(td, CARRIER_REL), "--verify",
                            "--root", td],
                           capture_output=True, text=True, cwd=td)
        assert r.returncode == 0, \
            f"CARRIER-VERIFY FAIL: edited carrier --verify failed in the " \
            f"B19+sanitization tree: {r.stdout[-400:]} {r.stderr[-600:]}"
        print("CARRIER-VERIFY PASS: the EDITED b19 carrier's full --verify "
              "surface (L1+L2 over 51 functions, issue plane with the 056 "
              "marker and the 060 shape, VR coupling, session row, reg==disk "
              "for the carrier row at v2, bare validator 0 drift) PASSED "
              "inside the B19+sanitization consistent tree (git archive "
              "796b7b7 + the six sanitized report files, the seven registry "
              "rows upgraded via this script's own upgrade_row code path) — "
              "the 外审整改② scanner edit did not touch the registration logic")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p06b19r1refusal-")
    try:
        # scenario a: pre-existing ART-P06-3312 self row -> ONE-SHOT GUARD
        def fresh():
            shutil.rmtree(td, ignore_errors=True)
            os.makedirs(td)
            _overlay_test_tree(td)

        def expect_refusal(needle):
            # pre is snapshotted AFTER the scenario's mutation (the mutated
            # state is the state the refusal must leave untouched)
            pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
            r = _run_in_tree(td, T)
            assert r.returncode != 0, \
                f"REFUSAL FAIL: exit 0 (stderr={r.stderr[-400:]})"
            assert needle in r.stderr, \
                f"REFUSAL FAIL: message missing (stderr={r.stderr[-400:]})"
            _assert_untouched(td, pre)

        fresh()
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        rows.append([SELF_AID, TASK, BATCH, "", "", "REMEDIATION_SCRIPT",
                     SCRIPT_REL, "PYTHON", "1", "0" * 64, "1", T, SESSION,
                     "seed", "VERIFIED", ""])
        _write_csv(regp, rows)
        expect_refusal("ONE-SHOT GUARD")
        # scenario b: ART-P06-3127 already v2 (partially executed run)
        fresh()
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        for r_ in rows[1:]:
            if r_[0] == TARGET_3127["aid"]:
                r_[10] = "2"
        _write_csv(regp, rows)
        expect_refusal("ONE-SHOT GUARD")
        # scenario c: session_history S-20261130-013 pre-seeded
        fresh()
        shp = os.path.join(td, SH)
        rows = read_csv(shp)
        rows.append([SESSION] + ["seed"] * 13)
        _write_csv(shp, rows)
        expect_refusal("ONE-SHOT GUARD")
        # scenario d: VAL-P06-002 R1 follow marker pre-present
        fresh()
        vrp = os.path.join(td, VR)
        rows = read_csv(vrp)
        for r_ in rows[1:]:
            if r_ and r_[0] == VAL002:
                r_[15] = r_[15] + VR_FOLLOW
        _write_csv(vrp, rows)
        expect_refusal("ONE-SHOT GUARD")
        # scenario e: ISSUE-060 R1 marker pre-present
        fresh()
        itp = os.path.join(td, IT)
        rows = read_csv(itp)
        for r_ in rows[1:]:
            if r_ and r_[0] == ISSUE_060:
                r_[11] = r_[11] + ISSUE_060_APPEND
        _write_csv(itp, rows)
        expect_refusal("ONE-SHOT GUARD")
        # scenario f: checkpoint already at the R1 task
        fresh()
        ckp = os.path.join(td, CK)
        ckd = json.load(open(ckp, encoding="utf-8"))
        ckd["last_completed_task_id"] = TASK
        open(ckp, "w", encoding="utf-8").write(
            json.dumps(ckd, ensure_ascii=False, indent=2) + "\n")
        expect_refusal("ONE-SHOT GUARD")
        # scenario g: 3197 disk bytes drifted from the pin -> PRECONDITION
        fresh()
        open(os.path.join(td, TARGET_3197["path"]), "ab").write(b"tampered\n")
        expect_refusal("PRECONDITION REFUSAL")
        # scenario h: checkpoint next_session_plan drifted -> PRECONDITION
        fresh()
        ckp = os.path.join(td, CK)
        ckd = json.load(open(ckp, encoding="utf-8"))
        ckd["next_session_plan"] = "another plan"
        open(ckp, "w", encoding="utf-8").write(
            json.dumps(ckd, ensure_ascii=False, indent=2) + "\n")
        expect_refusal("PRECONDITION REFUSAL")
        print("REFUSAL-TEST PASS: pre-seeded ART-P06-3312 row / ART-P06-3127 "
              "pre-upgraded to v2 / session_history S-20261130-013 pre-seeded / "
              "VAL-P06-002 R1 follow marker pre-present / ISSUE-P06-060 R1 "
              "marker pre-present / checkpoint already at P06-B19-R1 -> "
              "ONE-SHOT GUARD; 3197 disk bytes drifted from the pin / "
              "checkpoint plan drifted -> PRECONDITION REFUSAL; all eight "
              "runs left every TOUCHED file byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def _norm_tree_bytes(blob, tree):
    return blob.replace(tree.encode(), b"<TREE>")


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p06b19r1rollback-a-")
    prod_ran = None
    td_b = None
    try:
        live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
        row = live.get(SELF_AID)
        prod_ran = (row is not None
                    and hashlib.sha256(open(os.path.abspath(__file__), "rb").read())
                    .hexdigest() == row[9])
        if not prod_ran:
            # pre-production: production-tree equality is impossible (the R1
            # records are not in the production tree yet) — assert determinism
            # across two independent drill trees instead, and say so
            td_b = tempfile.mkdtemp(prefix="p06b19r1rollback-b-")
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        base_counts = {x: len(base[x].splitlines()) for x in (REG, VR, SH, IT)}
        assert base_counts[REG] == REG_ROWS + 1, base_counts  # header + 3389 rows
        # round 1: injected final-gate failure -> byte-level rollback
        r1 = _run_in_tree(td, T, "--inject-final-gate")
        assert r1.returncode != 0, "ROLLBACK-TEST FAIL: injected run exited 0"
        _assert_untouched(td, base)
        for x, n in base_counts.items():
            assert len(open(os.path.join(td, x), "rb").read().splitlines()) == n, \
                f"ROLLBACK-TEST FAIL: row count changed: {x}"
        # round 2: clean retry -> success; then the tree's own post-state
        # --verify must PASS (this in-tree verify is what catches a missed
        # Phase-1 transform that determinism comparison alone cannot see —
        # the B15-R1 lesson)
        r2 = _run_in_tree(td, T)
        assert r2.returncode == 0, f"ROLLBACK-TEST FAIL: retry failed: {r2.stderr[-600:]}"
        rv = _run_in_tree(td, T, "--verify")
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
                            if j in (8, 9):  # snapshot size/sha carry root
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
            rvb = _run_in_tree(td_b, T, "--verify")
            assert rvb.returncode == 0, \
                f"ROLLBACK-TEST FAIL: determinism-tree in-tree --verify failed: {rvb.stderr[-600:]}"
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
                  "production tree (root/path normalization only); third run refused by "
                  "the one-shot guard")
        else:
            print("ROLLBACK-TEST PASS (PRE-PRODUCTION MODE): injected final-gate failure "
                  "rolled back every TOUCHED file byte-identically and preserved row counts; "
                  "clean runs succeeded in two independent drill trees with byte-identical "
                  "changesets and in-tree post-state --verify PASS in BOTH trees (determinism "
                  "proxy — production-tree equality deferred until the R1 runs in production; "
                  "path normalization only); third run refused by the one-shot guard")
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
    if "--check-deliverables" in args:
        run_check_deliverables()
        return

    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit("usage: p06_b19_r1_register.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert iso_ok(T), T
    TODAY = T[:10]

    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    if "--test-rollback" in args:
        run_test_rollback(T)
        return
    if "--test-carrier-verify" in args:
        run_test_carrier_verify(T)
        return
    inject_gate = "--inject-final-gate" in args
    T_ANCHOR[0] = T

    # ---- ONE-SHOT pre-flight: registration-plane record classes, BEFORE any write ----
    _hits = []
    if SELF_AID in reg_byid:
        _hits.append(f"artifact_registry: {SELF_AID}")
    for spec in TARGETS:
        r = reg_byid.get(spec["aid"])
        if r is not None and r[10] != "1":
            _hits.append(f"artifact_registry: {spec['aid']} already v{r[10]}")
    if any(r and r[0] == SESSION for r in read_csv(f"{ROOT}/{SH}")[1:]):
        _hits.append(f"session_history: {SESSION}")
    _ck0 = json.load(open(f"{ROOT}/{CK}", encoding="utf-8"))
    if _ck0.get("last_completed_task_id") == TASK:
        _hits.append(f"checkpoint: last_completed_task_id already {TASK}")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") == FINAL_ROWS or \
            (reg_byid.get("ART-P06-036") or ["", "", "", "", "", "", "", "", "", "", ""])[10] == SNAP_VER_NEW:
        _hits.append(f"snapshot/036: already at v{SNAP_VER_NEW}")
    _it0 = read_csv(f"{ROOT}/{IT}")
    for r in _it0[1:]:
        if r and r[0] == ISSUE_060 and "B19-R1（S-20261130-013）" in r[11]:
            _hits.append(f"issue_tracker: {ISSUE_060} R1 marker present")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: continue exactly from the P06-B19 post-registration state ----
    if _ck0.get("last_completed_task_id") != PREV_TASK \
            or _ck0.get("last_session_id") != PREV_SESSION \
            or _ck0.get("current_batch_id") != PREV_TASK:
        sys.exit(f"PRECONDITION REFUSAL: checkpoint not at the {PREV_TASK} state "
                 f"(last={_ck0.get('last_completed_task_id')}, "
                 f"session={_ck0.get('last_session_id')}, "
                 f"batch={_ck0.get('current_batch_id')})")
    if _ck0.get("pending_task_ids") != [] or _ck0.get("blocked_task_ids") != [] \
            or _ck0.get("open_issue_ids") != OPEN_ISSUE_IDS:
        sys.exit(f"PRECONDITION REFUSAL: pending/blocked/open drifted "
                 f"(pending={_ck0.get('pending_task_ids')}, "
                 f"blocked={_ck0.get('blocked_task_ids')}, "
                 f"open={_ck0.get('open_issue_ids')})")
    if _ck0.get("next_session_plan") != PREV_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint next_session_plan drifted "
                 "(not at the B19 pre-review pin)")
    _mf0 = json.load(open(f"{ROOT}/{MF}", encoding="utf-8"))
    if "(S-20261130-013" in _mf0.get("notes", ""):
        sys.exit("ONE-SHOT GUARD: manifest notes already carry the R1 marker")
    _r036 = reg_byid.get("ART-P06-036")
    if _r036 is None or _r036[10] != SNAP_VER_PREV:
        sys.exit(f"PRECONDITION REFUSAL: 036 snapshot version "
                 f"{_r036 and _r036[10]} != {SNAP_VER_PREV}")
    if len(ar0) - 1 != REG_ROWS or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={ar0[-1][0]}; expected "
                 f"{REG_ROWS} / {REG_TAIL_PREV})")
    if _snap0.get("rows_total") != REG_ROWS or _snap0.get("result") != "PASS" \
            or _snap0.get("drift") != [] or _snap0.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: VAL-P06-002 snapshot state drifted "
                 f"(rows_total={_snap0.get('rows_total')}, result={_snap0.get('result')}, "
                 f"drift={len(_snap0.get('drift') or [])}, missing={len(_snap0.get('missing') or [])}; "
                 f"expected v{SNAP_VER_PREV} {REG_ROWS}-row 0-drift PASS)")
    if _snap0.get("executed_at") != _r036[11]:
        sys.exit(f"PRECONDITION REFUSAL: snapshot executed_at "
                 f"{_snap0.get('executed_at')!r} != 036 created_at {_r036[11]!r}")
    # the recorded v54 snapshot is history now: the disk snapshot FILE must
    # still be the one 036 pins (size/sha), proving no one regenerated it
    if str(os.path.getsize(f"{ROOT}/{SNAP}")) != _r036[8] \
            or sha256(f"{ROOT}/{SNAP}") != _r036[9]:
        sys.exit("PRECONDITION REFUSAL: on-disk snapshot file does not match the "
                 "036 v54 pin (a stale or regenerated snapshot is in place)")
    # the seven target rows must sit at the exact pinned v1 state
    for spec in TARGETS:
        r = reg_byid.get(spec["aid"])
        if r is None or r[1] != spec["task_id"] or r[2] != spec["batch_id"] \
                or r[3] != spec["fid"] or r[4] != spec["module_id"] \
                or r[5] != spec["type"] or r[6] != spec["path"] or r[7] != spec["fmt"] \
                or r[10] != "1" or r[8] != spec["old_size"] or r[9] != spec["old_sha"] \
                or r[14] != "VERIFIED" or r[15] != spec["related"]:
            sys.exit(f"PRECONDITION REFUSAL: {spec['aid']} not at the pinned "
                     f"v1 pre-upgrade state (row={r})")
        frag = spec.get("old_desc_frag")
        if frag is not None:
            if frag not in r[13]:
                sys.exit(f"PRECONDITION REFUSAL: {spec['aid']} description "
                         "missing the v1 append pin")
        elif r[13] != spec["old_desc"]:
            sys.exit(f"PRECONDITION REFUSAL: {spec['aid']} description drifted")
    # the remediated file plane must be on disk (pins + content markers)
    _disk_targets_check("production")
    # the issue plane must be at the pre-append state (read-only)
    i60 = check_issue_plane(_it0, "issue_tracker(pre)")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _check_vr_pre(_vr0, _snap0.get("executed_at"), "validation_results(pre)")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        sys.exit(f"PRECONDITION REFUSAL: session_history already carries {SESSION}")
    _assert_script_matches_registry(reg_byid)
    for rel, aid in OVERLAY_PINNED:
        row = reg_byid.get(aid)
        blob = open(os.path.join(ROOT, rel), "rb").read()
        if row is None or hashlib.sha256(blob).hexdigest() != row[9] \
                or str(len(blob)) != row[8]:
            sys.exit(f"PRECONDITION REFUSAL: shared script {rel} does not match "
                     f"registry row {aid}")
    # the ONLY registry-plane drift allowed is the seven rows this script fixes
    gate_rc, drift = _bare_validator_drift("pre-flight")
    if drift != DRIFT_WANT:
        sys.exit(f"PRECONDITION REFUSAL: bare-validator drift set {sorted(drift)} "
                 f"!= exactly {sorted(DRIFT_WANT)} — the file plane has moved "
                 "beyond this script's registered scope; re-coordinate before "
                 "running")

    # ================= Phase 1: read-only build =================
    new_ar = [row[:] for row in ar0]
    for spec in TARGETS:
        i = next(i for i, r in enumerate(new_ar) if r[0] == spec["aid"])
        disk = open(os.path.join(ROOT, spec["path"]), "rb").read()
        new_ar[i] = upgrade_row(new_ar[i], spec, T, len(disk),
                                hashlib.sha256(disk).hexdigest())
    assert sum(1 for r in new_ar if r[0] == SELF_AID) == 0
    new_ar.append(build_self_row(T))
    assert_cols(new_ar, 16, "artifact_registry(new)")
    assert len(new_ar) - 1 == FINAL_ROWS and new_ar[-1][0] == SELF_AID
    assert new_ar[-1][8] == str(os.path.getsize(os.path.abspath(__file__)))
    _r036n = next(r for r in new_ar if r[0] == "ART-P06-036")
    assert _r036n[10] == SNAP_VER_PREV  # still v54 in the Phase-1 build

    new_it = [row[:] for row in _it0]
    new_it[i60] = apply_issue_append(new_it[i60])
    assert_cols(new_it, 17, "issue_tracker(new)")
    _chg = [(i, j) for i, (a, b) in enumerate(zip(_it0, new_it))
            for j in range(17) if a[j] != b[j]]
    assert _chg == [(i60, 11)], \
        f"issue_tracker diff drifted (expected the single {ISSUE_060} col11 cell): {_chg}"

    new_ck = apply_checkpoint(_ck0, T)
    new_mf = apply_manifest(_mf0, T)

    new_vr = [row[:] for row in _vr0]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == VAL002]
    assert len(v2i) == 1
    new_vr[v2i[0]] = _apply_vr_follow(new_vr[v2i[0]])
    assert_cols(new_vr, 16, "validation_results(new)")
    _chg = [(k, j) for k, (a, b) in enumerate(zip(_vr0, new_vr))
            for j in range(16) if a[j] != b[j]]
    assert _chg == [(v2i[0], 14), (v2i[0], 15)], \
        f"validation_results diff drifted (expected the single {VAL002} row): {_chg}"

    new_sh = [row[:] for row in _sh0]
    sh_row = build_sh_row(T)
    validate_sh_row(sh_row, "BUILD", TODAY)
    new_sh.append(sh_row)
    assert_cols(new_sh, 14, "session_history(new)")
    assert not any(r[0] == SESSION for r in new_sh[:-1])
    scan_cred(new_ar[-1:] + new_sh[-1:] + [new_it[i60]], "BUILD")

    # ============ Transaction: writes + snapshot + final gate in one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: registry with the v2 rows + self row (036 still v54) ----
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final-1)")
        proc = subprocess.run([sys.executable, "-I",
                               f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, FINAL_ROWS, T)
        # ---- Phase 3: re-pin 036 -> v55, then VR + SH + IT + CK + MF ----
        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r36 = new_ar[byid2["ART-P06-036"]]
        assert r36[10] == SNAP_VER_PREV, r36[10]
        r36[8] = str(os.path.getsize(snap_path))
        r36[9] = sha256(snap_path)
        r36[10] = SNAP_VER_NEW
        r36[11] = T
        r36[12] = SESSION
        r36[13] = (f"VAL-P06-002 验证记录（v{SNAP_VER_NEW}：P06-B19-R1 最终文件集重生成，"
                   "行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate "
                   "全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r36[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final-2)")
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/{IT}", p06_txn.rows_to_bytes(new_it))
        assert_cols(read_csv(f"{ROOT}/{IT}"), 17, "issue_tracker(final)")
        p06_txn.atomic_write(f"{ROOT}/{CK}",
                             json.dumps(new_ck, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/{MF}",
                             json.dumps(new_mf, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        # ---- Final gate: bare validator READ-ONLY, INSIDE the envelope; ----
        # ---- sole success confirmation (3390 rows, 0 drift)              ----
        gate_rc = 1  # test-only injection (identical production code path)
        if not inject_gate:
            gate = subprocess.run([sys.executable, "-I",
                                   f"{ROOT}/automation/validators/p06_validate_registry.py"],
                                  capture_output=True, text=True)
            gate_rc = gate.returncode
            if gate_rc != 0:
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b19r1gate-"), "gate.json")
                subprocess.run([sys.executable, "-I",
                                f"{ROOT}/automation/validators/p06_validate_registry.py",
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
    print(f"OK P06-B19-R1 records written with anchor {T} (session {SESSION})")
    print(f"  six target rows (3127/3129/3132/3134/3197/3199) + {CARRIER_AID} "
          f"upgraded v1->v2 in place (disk-recomputed pins, appended version "
          f"notes, VERIFIED/related untouched); {SELF_AID} self-registered "
          f"(REMEDIATION_SCRIPT, reg==disk); registry rows_total={FINAL_ROWS}")
    print(f"  036 snapshot v{SNAP_VER_PREV}->v{SNAP_VER_NEW} (gate-validated, "
          f"{FINAL_ROWS} rows 0 drift); VAL-P06-002 executed_at={T} (follows "
          f"v55, single-row policy); ISSUE-P06-060 proposed_solution gained "
          f"the B19-R1 sentence (single cell, 102 rows); session_history "
          f"{SESSION} appended; checkpoint task={TASK} session={SESSION} "
          f"plan=B19-R1 待外部复审; manifest notes R1 paragraph appended; "
          f"zero functions touched")


if __name__ == "__main__":
    main()
