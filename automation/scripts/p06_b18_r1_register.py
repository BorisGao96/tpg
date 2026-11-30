#!/usr/bin/env python3
"""P06-B18-R1 registration: the external review REJECTED P06-B18 (commit
b1e44df, session S-20261130-010); the two file-plane remediations are already
done by the main session and THIS script closes the registration plane in ONE
transactional envelope.

THE TWO REMEDIATIONS ON DISK (bytes pinned, asserted before any write):
  1. analysis/function_reports/FUNC-0xd17160/analysis.md — the GetCnf
     (FUNC-0xd17160) pseudocode POINTER-SEMANTICS erratum: cnf is a HEAP
     object (cnf=new(ConfigExtCnfFile) @0xd171a0), the pointer is passed
     STRAIGHT into json.Unmarshal (@0xd1732d), and all three exits return
     *cnf by value-copy (duffcopy @0xd1730a / 0xd1744e / 0xd1748a) —
     consistent with the Ghidra decompiler output and the asm coordinates.
     On-disk: 9122 B / sha256 839bbd8f018a6be6cc520fa34a91b224da0d1f465f70eb8
     f5828837e453c1318 (asserted == the constant pin).
  2. analysis/function_reports/FUNC-0xd17160/metadata.json — the follow-along
     re-pin: files.analysis.md now pins the remediated analysis.md
     (9122 B / 839bbd8f…); every other field (session_id / artifact_ids /
     created_at / boundary / input pins) is byte-unchanged. On-disk:
     2382 B / sha256 ba597de224e2ad49730ce952a8e9a70a565b53d84ec6d408e12543ca
     1adc4cae (asserted == the constant pin).
  3. The MOD-008 STATISTICS-CALIBER unification (business denominator = 5,
     the three THIRD_PARTY closures outside the module business denominator
     per the MOD-011/MOD-022 precedent): main-session rewording across
     module_tasks (MOD-008 row + MOD-004 erratum note), function_progress
     (8 rows: FUNC-0xd1b960/bea0/c0c0/c400/c460/c4a0/c4c0/c4e0),
     evidence_registry (EV-P06-589..596), batch_tasks (P06-B18 notes) and
     the manifest notes. THIS script asserts all of it READ-ONLY: the
     module_tasks markers, the function_progress disk pin, and a
     stale-caliber scan — the three strings analyzed=8 / 以 function_master
     为准 / 27/1/5/8/1/2 must be absent from the four remediated record
     files (evidence_registry/batch_tasks/module_tasks/function_progress).
     Residue in the REST of tracking/csv is reported INFO-only: the
     remaining hits live in historical record planes this script must never
     rewrite (session_history past-session rows; artifact_registry
     historical version descriptions — append-only; project_tasks B18
     notes — main-session plane, flagged in the final report).

Registration plane (exactly what this script writes; TOUCHED = [REG, SNAP,
VR, SH]):
  - artifact_registry.csv: ART-P06-2971 and ART-P06-2972 upgraded IN PLACE
    v1 -> v2 following the ART-P06-2438 precedent (size/sha recomputed from
    disk and asserted == the pins above; description gains the "；v2（…外审
    整改…）：" erratum note; created_at/created_by move to THIS session's
    anchor; verification_status stays VERIFIED; related_artifact_ids
    untouched) — this clears exactly the two drift rows the bare validator
    reports for the main-session report edits; PLUS ART-P02-002 upgraded
    IN PLACE v22 -> v23 (the follow-along re-pin for the main-session
    function_progress.csv 8-row MOD-008 caliber rewording: 4060896 B /
    sha256 1e72660f… asserted from disk; description appends the v23 note
    in the row's own v22-note append style; related column pinned and
    carried verbatim); PLUS the self-registration row ART-P06-3055
    (REMEDIATION_SCRIPT per the five-row R-round precedent
    1894/1996/2439/2832/2833, sha/size == this script's own bytes, tail
    verified ART-P06-3054 with 3055 free before hard-coding);
  - 036 (ART-P06-036) snapshot row v52 -> v53: the validation snapshot is
    regenerated over the final file set (3133 rows = 3132 + 1 self row,
    0 drift) via the bare validator --json-out + p06_txn.snapshot_gate
    full-field check, then the 036 row is re-pinned (size/sha == the fresh
    snapshot bytes, created_at/created_by = anchor/session, description ->
    v53 wording);
  - validation_results.csv: VAL-P06-002 single row follows the v53 snapshot
    (executed_at := anchor, notes gain "；executed_at 跟随 v53 快照
    （B18-R1）" — the ISSUE-P06-024 single-row follow policy; every other
    column and row untouched; VAL-P03-002 stays the single 04:35:34Z row);
  - session_history.csv: +1 row S-20261130-011 (14-col constructor, the
    S-20261130-009 R-round shape: zero functions touched, pure registration-
    plane closure + the two file-erratum descriptions, checkpoint_path,
    next_session_plan unchanged — the checkpoint itself is NOT touched this
    round; the main session owns checkpoint/manifest/README at commit time).

Explicitly NOT done here (main session / later): no function-plane work of
any kind (R-round = zero functions; NO L1/L2 rel32 verification, NO
p03_validate_classification.py — every run appends rows); function_progress /
evidence_registry / issue_tracker / module_tasks / batch_tasks /
project_tasks / session_checkpoint.json / manifest / README byte-untouched;
no git commit (main session). Existing ISSUE-P06-050/051/052/055/056/057/058/
059 all stay OPEN.

Discipline (P06-B13-R1..B18 lineage, unchanged): ONE-SHOT guard over the
registration-plane record classes (registry 3055 / any target already
upgraded / 036 already v53 / snapshot already 3133 / VR follow marker / SH
row) BEFORE any write; full pre-write precondition block (checkpoint pinned
at the P06-B18/S-20261130-010 state with the pre-R1 next_session_plan and
the eight-issue open list; registry 3132 rows tail ART-P06-3054; the three
target rows at their exact pinned old states (v1/v1/v22) with the OLD
sha/size pins and the disk bytes at the NEW pins; snapshot v52 PASS
0-drift with executed_at == 036 created_at == VAL-P06-002 executed_at (the
coupled state); bare-validator drift set EXACTLY {ART-P02-002,
ART-P06-2971, ART-P06-2972} — the only registry-plane drift is the three
rows this script fixes; module_tasks markers + stale-caliber scan read-only;
overlay pins 035/046); ONE transactional envelope (the snapshot gate
INSIDE; the final gate the sole success confirmation INSIDE; BaseException
rollback restores pre-run bytes of every touched file); --self-test
(assert_cols negatives/positives, upgrade_row pure-function positives on
all three spec shapes + mutants, stale-string helper boundary, CRED_RE
boundary positive/negative (AGENTS §12: no credential body anywhere — a
"Bearer sk-…" shape mention passes, a real key body is refused),
session-row construction positive + mutants, VR follow
positives/negatives, snapshot arithmetic) / --verify (read-only
post-state: three re-pins == disk, four-way executed_at coupling, follow
marker, SH row, bare validator 0 drift) / --check-deliverables (read-only
pre-state report with INFO residue lines; exit 0 iff production may
proceed) / --test-refusal (eight scenarios, every run leaves TOUCHED
byte-unchanged) / --test-rollback (isolated tree = git archive b1e44df +
version-pinned overlay 035/046 + THIS script + the six main-session
remediated files copied from disk; injected final-gate failure rolls back
byte-identically; the clean round MUST end with the drill tree's own
--verify PASS — the B15-R1 lesson; third run refused by the one-shot
guard) / --test-no-post-envelope-exit; all record timestamps == the anchor
(argv[1]).

Usage: p06_b18_r1_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --check-deliverables |
            --test-no-post-envelope-exit | --test-refusal | --test-rollback |
            --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, re, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261130-011"
TASK = "P06-B18-R1"
BATCH = "P06-B18"
PREV_SESSION = "S-20261130-010"
PREV_TASK = "P06-B18"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
VR = "tracking/csv/validation_results.csv"
SH = "tracking/csv/session_history.csv"
MT = "tracking/csv/module_tasks.csv"   # read-only assertions only
CK = "tracking/session/session_checkpoint.json"  # read-only assertions only
TOUCHED = [REG, SNAP, VR, SH]
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "b1e44df9b6de84407ecf63e0755a1363bbf3318a"  # post-B18 tree (HEAD at build time)
SCRIPT_REL = "automation/scripts/p06_b18_r1_register.py"

REG_ROWS = 3132            # pre-run registry data rows
REG_TAIL_PREV = "ART-P06-3054"
SELF_AID = "ART-P06-3055"  # this script's self-registration row
FINAL_ROWS = 3133          # REG_ROWS + 1 self row
SNAP_VER_PREV = "52"
SNAP_VER_NEW = "53"
VR_P03 = "VAL-P03-002"
VR_P03_TS = "2026-11-30T04:35:34Z"
VAL002 = "VAL-P06-002"
VR_FOLLOW = "；executed_at 跟随 v53 快照（B18-R1）"
PREV_PLAN = ("B18 待外部复审。下一批：按剩余模块优先级推进（候选见 module_tasks；"
             "P10 候选清单随 notes 维护，含 056 处置门禁）")
OPEN_ISSUE_IDS = ["ISSUE-P06-050", "ISSUE-P06-051", "ISSUE-P06-052",
                  "ISSUE-P06-055", "ISSUE-P06-056", "ISSUE-P06-057",
                  "ISSUE-P06-058", "ISSUE-P06-059"]
# AGENTS §12 security boundary (B17/B18 carry-over): a REAL key body (6+
# alnum/_/- chars after sk-) matches CRED_RE and is refused in every written
# row; the "Bearer sk-…" shape mention with the ellipsis character passes.
CRED_RE = re.compile(r"sk-[A-Za-z0-9_-]{6,}")

# ---- the two in-place upgrades (main-session file remediations, pinned) ----

TARGET_2971 = {
    "aid": "ART-P06-2971",
    "path": "analysis/function_reports/FUNC-0xd17160/analysis.md",
    "task_id": BATCH, "batch_id": BATCH, "fid": "FUNC-0xd17160",
    "module_id": "MOD-004",
    "old_size": "8234",
    "old_sha": "2d237fe0bbf16a67f03338ce576cf41923fa2329c4421a32ec8f053b7f05140e",
    "new_size": 9122,
    "new_sha": "839bbd8f018a6be6cc520fa34a91b224da0d1f465f70eb8f5828837e453c1318",
    "old_desc": "P06-B18 语义分析报告",
    "type": "FUNCTION_ANALYSIS", "fmt": "MD", "fid": "FUNC-0xd17160",
    "v2_note": ("；v2（P06-B18-R1/S-20261130-011 外审整改①伪源码指针语义勘误）："
                "GetCnf（FUNC-0xd17160）伪源码指针语义修正——cnf=new(ConfigExtCnfFile) "
                "堆分配（0xd171a0）、指针直传 json.Unmarshal（0xd1732d）、三路出口 "
                "return *cnf（duffcopy 0xd1730a/0xd1744e/0xd1748a），与 Ghidra 反编译/"
                "汇编逐坐标一致（实质勘误注记见 module_tasks MOD-004 notes，主会话完成"
                "文件面修改）；sha/size 随写入重算"),
    "markers": ("cnf := new(ConfigExtCnfFile)", "return *cnf", "0xd171a0",
                "0xd1732d", "0xd1730a", "0xd1744e", "0xd1748a"),
}
TARGET_2972 = {
    "aid": "ART-P06-2972",
    "path": "analysis/function_reports/FUNC-0xd17160/metadata.json",
    "task_id": BATCH, "batch_id": BATCH, "fid": "FUNC-0xd17160",
    "module_id": "MOD-004",
    "old_size": "2382",
    "old_sha": "48c53e3db65e355b09b970e69293196da7093c210530d335415e2140a81b6316",
    "new_size": 2382,
    "new_sha": "ba597de224e2ad49730ce952a8e9a70a565b53d84ec6d408e12543ca1adc4cae",
    "old_desc": "函数报告元数据（边界/来源/输入钉扎/文件哈希）",
    "type": "FUNCTION_REPORT_METADATA", "fmt": "JSON", "fid": "FUNC-0xd17160",
    "v2_note": ("；v2（P06-B18-R1/S-20261130-011 整改①随动重钉）：files.analysis.md "
                "钉扎随整改①盘面重算（8234B/2d237fe0…→9122B/839bbd8f…），其余字段"
                "（session_id/artifact_ids/created_at/边界/来源钉扎）零变更；"
                "sha/size 随写入重算"),
}
TARGET_FP = {
    "aid": "ART-P02-002",
    "path": "tracking/csv/function_progress.csv",
    "task_id": "P02-001", "batch_id": "", "fid": "", "module_id": "",
    "type": "FUNCTION_PROGRESS", "fmt": "CSV",
    "old_version": "22", "new_version": "23",
    "old_size": "4060424",
    "old_sha": "83a3fc765f8108f373d89abd29fa0ef8bffe240176cdb0a87f4ea0e8988c3138",
    "new_size": 4060896,
    "new_sha": "1e72660f46171d075927c2e572dbd600e86e66eab1fe5119fb5220e3771b3b5a",
    "old_desc_frag": "；v22（P06-B18/S-20261130-010）",
    "related": ("ART-P02-001;v4: P06-B1 六行 F06 状态 + R1 六行时间锚定后重登记"
                "（与 2130fd9 差异仅该 6 行时间字段；git diff 实证）；S-20261126-007"),
    "note": ("；v23（P06-B18-R1/S-20261130-011 外审整改② MOD-008 统计口径勘误随动）："
             "8 行 notes 口径勘误后重算 sha/size"),
}
# registry upgrades (in-place, 2438/v22-note append precedent)
TARGETS = (TARGET_2971, TARGET_2972, TARGET_FP)
# the two report-file remediations additionally carry on-disk content checks
TARGET_CONTENT = (TARGET_2971, TARGET_2972)
assert TARGET_2972["new_sha"] != TARGET_2971["new_sha"] \
    and TARGET_FP["new_sha"] not in (TARGET_2971["new_sha"], TARGET_2972["new_sha"])

# external-review caliber unification (B18-R1 ②): the three stale strings must
# be GONE from the remediated record plane (the four files the main session
# reworded). Wider tracking/csv residue is reported INFO-only: the remaining
# hits live in historical record planes this script must never rewrite
# (session_history past-session rows; artifact_registry historical version
# descriptions — append-only per the 2438/v22 precedent; project_tasks B18
# notes — main-session plane, flagged in the final report).
STALE_STRINGS = ("analyzed=8", "以 function_master 为准", "27/1/5/8/1/2")
STALE_SCAN_FILES = ("tracking/csv/evidence_registry.csv",
                    "tracking/csv/batch_tasks.csv",
                    "tracking/csv/module_tasks.csv",
                    "tracking/csv/function_progress.csv")

MT_MARKERS = {
    "MOD-004": ("外审 B18-R1/S-20261130-011 整改①：GetCnf 伪源码指针语义勘误",
                "ART-P06-2971/2972 随 v2 重钉", "1", "1"),
    "MOD-008": ("统计口径统一（B18-R1/S-20261130-011 外审整改②）：分母/分子均按 "
                "P03 业务函数口径=5", "8 行登记", "5", "5"),
}

# ---- record texts ------------------------------------------------------------

SCRIPT_DESC = (
    "P06-B18-R1 外审整改登记脚本（本 R1 载体，沿 2439/2833 惯例同轮自登记，sha/size "
    "实算==本文件磁盘字节）。任务（B18 外审不通过整改的登记面收口，文件面修改由"
    "主会话完成、本脚本盘面实算断言后重钉）：①ART-P06-2971 v2 原地升版（2438 先例）："
    "FUNC-0xd17160 analysis.md GetCnf 伪源码指针语义勘误——cnf=new(ConfigExtCnfFile) "
    "堆分配（0xd171a0）、指针直传 json.Unmarshal（0xd1732d）、三路出口 return *cnf"
    "（duffcopy 0xd1730a/0xd1744e/0xd1748a），9122B/839bbd8f… 盘面重算==pin 断言，"
    "description 追加 v2 勘误注记、created_at/created_by 随本会话、VERIFIED/related "
    "不动；②ART-P06-2972 v2 随动重钉：metadata.json files.analysis.md 钉扎随整改①"
    "重算（2382B/ba597de2…），其余字段零变更；③ART-P02-002 v22→v23 随动重钉："
    "function_progress.csv 8 行（FUNC-0xd1b960/bea0/c0c0/c400/c460/c4a0/c4c0/c4e0）"
    "MOD-008 统计口径勘误随动（4060896B/1e72660f… 盘面重算==pin 断言，description "
    "沿 v22 注记风格追加）；④module_tasks MOD-008 统计口径统一 8→5+MOD-004 勘误"
    "注记+evidence_registry 8 行 MOD-008 EV notes+batch_tasks P06-B18 notes+manifest "
    "notes 均为主会话文件面整改，本脚本只读断言（module_tasks 两行标记在位；"
    "evidence_registry/batch_tasks/module_tasks/function_progress 四文件旧口径串 "
    "analyzed=8/以 function_master 为准/27/1/5/8/1/2 零残留；其余 tracking/csv "
    "残留（session_history 历史行/artifact_registry 历史描述/project_tasks B18 行）"
    "属历史记录面与主会话管辖，INFO 报告不阻塞）；⑤036 快照 v52→v53（3133 行="
    "3132+1 本自登记行，0 drift，生成经 p06_txn.snapshot_gate 全字段校验）；⑥VAL-"
    "P06-002 executed_at 跟随 v53=锚点（ISSUE-P06-024 单行跟随策略，其余列零触碰）；"
    "⑦session_history S-20261130-011 行（沿 S-20261130-009 R 轮形态）。零函数触碰"
    "（R 轮不跑 L1/L2 rel32、绝不运行 p03_validate_classification.py）；issue_"
    "tracker/project_tasks/session_checkpoint/README 零触碰（主会话 owns 其登记/"
    "收尾）；事务载体：一次性守卫+写入前全量预检（裸验证器 drift 集=={2971,2972,"
    "P02-002} 断言）+最终门禁在包络内+包络外零验证器+BaseException 字节回滚；"
    "CRED_RE 凭据守卫（AGENTS §12）；自带升级正负自测/拒绝与回滚演练/树内 --verify；"
    "既有 ISSUE-P06-050/051/052/055/056/057/058/059 保持 OPEN")

SH_GOAL = ("P06-B18-R1 外审整改登记收口：GetCnf 伪源码指针语义勘误重钉+MOD-008 "
           "统计口径勘误三行随动重钉+自登记（B18 复审前置）")
SH_FIDS = ("零函数触碰（纯登记面整改+主会话文件面勘误重钉：ART-P06-2971/2972 v2+"
           "ART-P02-002 v23+ART-P06-3055 自登记+036 v53）")
SH_WORK = (
    "B18 外审不通过（commit b1e44df，S-20261130-010），整改文件面由主会话完成并定稿"
    "（七个修改文件）：①FUNC-0xd17160 analysis.md GetCnf 伪源码指针语义勘误——"
    "cnf=new(ConfigExtCnfFile) 堆分配（0xd171a0）、指针直传 json.Unmarshal（0xd1732d）、"
    "三路出口 return *cnf（duffcopy 0xd1730a/0xd1744e/0xd1748a），与 Ghidra 反编译/"
    "汇编逐坐标一致；②MOD-008 统计口径统一 8→5（分母/分子均按 P03 业务函数口径=5，"
    "3 个 THIRD_PARTY 闭包沿 MOD-011/MOD-022 先例不入模块业务分母、交付件齐全如实"
    "记录，两口径并记=8 行登记/业务分母 5 全覆盖）：module_tasks MOD-008 行+"
    "MOD-004 勘误注记、function_progress 8 行（FUNC-0xd1b960/bea0/c0c0/c400/c460/"
    "c4a0/c4c0/c4e0）notes、evidence_registry EV-P06-589..596 八行 notes、batch_tasks "
    "P06-B18 notes、manifest notes 同步勘误。本 R1 一次事务登记面收口："
    "①ART-P06-2971 v2 原地升版（2438 先例：size/sha 盘面重算 9122B/839bbd8f…与 pin "
    "断言一致、description 追加 v2 勘误注记、created_at/created_by 更新为本会话锚点、"
    "verification_status 保持 VERIFIED、related 不动）；②ART-P06-2972 v2 随动重钉"
    "（files.analysis.md 钉扎随整改①重算 2382B/ba597de2…，其余字段零变更）；"
    "③ART-P02-002 v22→v23 随动重钉（function_progress 8 行 notes 勘误随动，"
    "4060896B/1e72660f… 盘面重算==pin 断言，description 沿 v22 注记风格追加）；"
    "④ART-P06-3055 自登记本脚本（REMEDIATION_SCRIPT 沿 2439/2833 惯例，sha/size "
    "实算==磁盘）；⑤036 快照 v52→v53（3133 行=3132+1 自登记行，0 drift，"
    "snapshot_gate 全字段校验）；⑥VAL-P06-002 executed_at 跟随 v53=锚点（ISSUE-"
    "P06-024 单行跟随策略，其余列零触碰）；⑦session_history 本行。预检扩围："
    "四整改面文件（evidence_registry/batch_tasks/module_tasks/function_progress）"
    "三串旧口径零残留硬断言（脚本自身扫描）；其余 tracking/csv 残留（session_history "
    "历史行、artifact_registry 历史版本描述、project_tasks P06-B18 notes）属历史"
    "记录面与主会话管辖，INFO 报告不阻塞、不改写历史。本脚本对全部 CSV/JSON 文件"
    "面零写入（只读断言），登记面仅 TOUCHED 四文件（registry/快照/VR/SH）；零函数"
    "触碰（R 轮不跑 L1/L2 rel32 验证；绝不运行 p03_validate_classification.py）；"
    "既有 ISSUE-P06-050/051/052/055/056/057/058/059 保持 OPEN")
SH_ARTS = ("automation/scripts/p06_b18_r1_register.py;tracking/csv/artifact_registry.csv"
           "（ART-P06-2971/2972 v2+ART-P02-002 v23+ART-P06-3055 自登记+ART-P06-036 "
           "v53）；automation/validators/p06_registry_validation.json（v53）；"
           "tracking/csv/validation_results.csv（VAL-P06-002 跟随）")
SH_ISSUES = ("本批零新增 issue；既有 ISSUE-P06-050/051/052/055/056/057/058/059 "
             "保持 OPEN")
SH_NOTES = ("复现命令：python3 automation/scripts/p06_b18_r1_register.py --self-test、"
            "--verify、--check-deliverables 与 --test-no-post-envelope-exit（应 PASS）；"
            "--test-refusal 与 --test-rollback（隔离树，依赖 git 历史 b1e44df，应 PASS）；"
            "python3 -I automation/validators/p06_validate_registry.py（应 PASS 3133 行 "
            "0 drift）；python3 -I automation/validators/p05_validate_call_graph.py"
            "（应 7/7 PASS）；2971 v2 sha 复算：sha256sum analysis/function_reports/"
            "FUNC-0xd17160/analysis.md（==839bbd8f…）；2972 v2 sha 复算：sha256sum "
            "analysis/function_reports/FUNC-0xd17160/metadata.json（==ba597de2…）；"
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
    """Pure in-place version upgrade (2438/v22-note append precedent) for one
    target row. Refuses anything but the exact pinned old state; every
    untouched column is carried over verbatim. size/sha_hex are passed in
    (the disk recompute lives at the call sites) so --self-test can exercise
    this production function on synthetic rows."""
    ov = spec.get("old_version", "1")
    nv = spec.get("new_version", "2")
    if row[0] != spec["aid"]:
        sys.exit(f"FATAL: upgrade_row called on {row[0]!r} != {spec['aid']}")
    if row[10] != ov:
        sys.exit(f"FATAL: {spec['aid']} version {row[10]!r} != {ov} "
                 "(target already upgraded, or drift)")
    if row[8] != spec["old_size"] or row[9] != spec["old_sha"]:
        sys.exit(f"FATAL: {spec['aid']} v{ov} pin mismatch (size/sha "
                 f"{row[8]!r}/{row[9][:12]}… != {spec['old_size']}/"
                 f"{spec['old_sha'][:12]}…)")
    frag = spec.get("old_desc_frag")
    if frag is not None:
        if frag not in row[13]:
            sys.exit(f"FATAL: {spec['aid']} description missing the v{ov} "
                     "append pin")
    elif row[13] != spec["old_desc"]:
        sys.exit(f"FATAL: {spec['aid']} description drifted from the v{ov} pin")
    if str(size) == spec["old_size"] and sha_hex == spec["old_sha"]:
        sys.exit(f"FATAL: {spec['aid']} recomputed bytes equal the v{ov} pin — "
                 "nothing to upgrade")
    r = list(row)
    r[8] = str(size)
    r[9] = sha_hex
    r[10] = nv
    r[11] = T
    r[12] = SESSION
    r[13] = row[13] + spec.get("note", spec.get("v2_note"))
    scan_cred([r], spec["aid"])
    return r


def build_self_row(T):
    """The ART-P06-3055 self-registration row (2833 column shape:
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
    """The S-20261130-011 session_history row (14 columns, the
    S-20261130-009 R-round shape)."""
    return [SESSION, T[:10], SH_GOAL, "P06", BATCH + ";" + TASK, SH_FIDS,
            SH_WORK, SH_ARTS, "0", "0", SH_ISSUES,
            f"{ROOT}/tracking/session/session_checkpoint.json",
            PREV_PLAN, SH_NOTES]


def validate_sh_row(row, tag, date):
    """Structural + content validation of the S-20261130-011 row (used
    before writing, in --verify, and in --self-test). `date` is the anchor
    date the row's session_date must carry."""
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
        ("GetCnf" in row[6] and "cnf=new(ConfigExtCnfFile)" in row[6]
         and "return *cnf" in row[6],
         "work_completed missing the GetCnf pointer-semantics erratum"),
        ("统计口径统一" in row[6] and "8→5" in row[6],
         "work_completed missing the MOD-008 caliber-unification record"),
        ("ART-P06-3055" in row[6] and "v53" in row[6]
         and "ART-P02-002" in row[6],
         "work_completed missing the self-row/P02-002/snapshot records"),
        (row[8] == "0" and row[9] == "0", "function counts != 0/0"),
        (row[10] == SH_ISSUES, "issues_created drifted"),
        (row[11].endswith("tracking/session/session_checkpoint.json"),
         "checkpoint_path wrong"),
        (row[12] == PREV_PLAN, "next_session_plan != the B18 pin (checkpoint "
                               "is not touched this round — plan stays)"),
        ("--self-test" in row[13] and "3133" in row[13],
         "notes missing reproduction commands"),
    ]
    bad = [m for ok, m in checks if not ok]
    if bad:
        sys.exit(f"{tag}: session row invalid: " + "; ".join(bad))
    scan_cred([row], tag)


# --------------------------- anchor carrier -----------------------------------
# T_ANCHOR[0] = the full production anchor (set in main before the build);
# self-test sections that exercise anchor-dependent helpers set and restore it.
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
    follow marker. `tag` names the call site."""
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
    """--verify surface: the coupled state moved to the v53 anchor."""
    p3 = [r for r in rows[1:] if r and r[0] == VR_P03]
    if len(p3) != 1 or p3[0][10] != "PASS" or p3[0][14] != VR_P03_TS:
        sys.exit(f"VERIFY FAIL: {VR_P03} drifted from the single-row "
                 f"{VR_P03_TS} PASS state")
    v2 = [r for r in rows[1:] if r and r[0] == VAL002]
    if len(v2) != 1 or v2[0][14] != snap_exec or VR_FOLLOW not in v2[0][15]:
        sys.exit(f"VERIFY FAIL: {VAL002} not at the coupled v53 follow state "
                 f"(rows={len(v2)}, executed_at={v2 and v2[0][14]!r} vs "
                 f"{snap_exec!r}, marker="
                 f"{'present' if v2 and VR_FOLLOW in v2[0][15] else 'absent'})")


def _check_module_tasks(rows, tag):
    """Read-only assertion: the main-session module_tasks remediation is on
    disk (MOD-004 erratum note, MOD-008 caliber unification with the
    registered 8-row/5-denominator dual caliber) — the registration plane
    must not pin a file plane that is not there. Never writes."""
    assert_cols(rows, 14, tag)
    byid = {r[0]: r for r in rows[1:]}
    for m, (frag1, frag2, related, analyzed) in MT_MARKERS.items():
        r = byid.get(m)
        if r is None:
            sys.exit(f"PRECONDITION REFUSAL: {tag}: {m} row missing")
        if frag1 not in r[13] or frag2 not in r[13]:
            sys.exit(f"PRECONDITION REFUSAL: {tag}: {m} notes missing the "
                     f"B18-R1 remediation markers ({frag1[:20]}…/"
                     f"{frag2[:12]}…)")
        if r[4] != related or r[5] != analyzed:
            sys.exit(f"PRECONDITION REFUSAL: {tag}: {m} related/analyzed "
                     f"{r[4]!r}/{r[5]!r} != {related!r}/{analyzed!r} "
                     "(main-session caliber unification not in place)")


def _disk_target_check(tag):
    """The remediated file bytes on disk must equal the constant pins, the
    analysis.md must carry the corrected pointer semantics, and the
    metadata.json must re-pin the remediated analysis.md. The third target
    (function_progress) is pin-checked in the registry precondition loop and
    content-checked by the stale-caliber scan. Read-only."""
    for spec in TARGET_CONTENT:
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
        if len(blob) == 0:
            sys.exit(f"PRECONDITION REFUSAL: {tag}: {spec['path']} empty")
    text = open(os.path.join(ROOT, TARGET_2971["path"]), encoding="utf-8").read()
    for frag in TARGET_2971["markers"]:
        if frag not in text:
            sys.exit(f"PRECONDITION REFUSAL: {tag}: analysis.md missing the "
                     f"remediation marker {frag!r}")
    md = json.loads(open(os.path.join(ROOT, TARGET_2972["path"]),
                         encoding="utf-8").read())
    pin = md.get("files", {}).get("analysis.md")
    want = {"size": TARGET_2971["new_size"], "sha256": TARGET_2971["new_sha"]}
    if pin != want:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: metadata.json files.analysis.md "
                 f"pin {pin} != {want} (the follow-along re-pin is not in place)")
    fp = open(os.path.join(ROOT, TARGET_FP["path"]), "rb").read()
    if len(fp) != TARGET_FP["new_size"] \
            or hashlib.sha256(fp).hexdigest() != TARGET_FP["new_sha"]:
        sys.exit(f"PRECONDITION REFUSAL: {tag}: function_progress.csv disk bytes "
                 "!= the B18-R1 remediation pin (main-session 8-row note "
                 "rewording not in place)")


def _stale_hits(text):
    """Pure helper: the stale-caliber strings present in a CSV's text."""
    return [s for s in STALE_STRINGS if s in text]


def _check_stale_caliber(tag):
    """Hard assertion: the remediated record plane (the four files the main
    session reworded) carries none of the three stale caliber strings."""
    for rel in STALE_SCAN_FILES:
        text = open(os.path.join(ROOT, rel), encoding="utf-8").read()
        hits = _stale_hits(text)
        if hits:
            sys.exit(f"PRECONDITION REFUSAL: {tag}: {rel} still carries the "
                     f"stale caliber string(s) {hits} — the B18-R1 caliber "
                     "unification is not (fully) in place")


def _stale_residue():
    """INFO-only residue report for the REST of tracking/csv (historical
    record planes: session_history past-session rows, artifact_registry
    historical version descriptions — append-only, never rewritten;
    project_tasks B18 notes — main-session plane)."""
    out = []
    base = os.path.join(ROOT, "tracking", "csv")
    for name in sorted(os.listdir(base)):
        rel = f"tracking/csv/{name}"
        if not name.endswith(".csv") or rel in STALE_SCAN_FILES:
            continue
        hits = _stale_hits(open(os.path.join(base, name), encoding="utf-8").read())
        if hits:
            out.append((rel, hits))
    return out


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
    snapshot) and return the drift artifact-id set. The tracked snapshot is
    not touched."""
    td = tempfile.mkdtemp(prefix="b18r1gate-")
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


# ------------------------------ self-test -----------------------------------

def run_self_test():
    # assert_cols: negatives (15-col registry row, 13-col session row,
    # 15-col VR row) then positives at the written widths
    for _rows, _n, _name in (([["h"] * 16, ["x"] * 15], 16, "selftest-negative-15col-reg"),
                             ([["h"] * 14, ["x"] * 13], 14, "selftest-negative-13col-sh"),
                             ([["h"] * 16, ["x"] * 15], 16, "selftest-negative-15col-vr")):
        try:
            assert_cols(_rows, _n, _name)
            sys.exit(f"SELF-TEST FAIL: short row accepted ({_name})")
        except SystemExit as e:
            if "col mismatch" not in str(e):
                raise
    try:
        assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-positive-16col")
        assert_cols([["h"] * 14, ["ok"] * 14], 14, "selftest-positive-14col")
    except SystemExit as e:
        sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
    # upgrade_v2 (production function, pure entry): positive + four mutants
    T0 = "2026-12-31T00:00:00Z"
    v1 = ["ART-P06-2971", "P06-B18", "P06-B18", "FUNC-0xd17160", "MOD-004",
          "FUNCTION_ANALYSIS", TARGET_2971["path"], "MD",
          TARGET_2971["old_size"], TARGET_2971["old_sha"], "1",
          "2026-11-30T10:43:37Z", "S-20261130-010", TARGET_2971["old_desc"],
          "VERIFIED", ""]
    up = upgrade_row(v1, TARGET_2971, T0, TARGET_2971["new_size"],
                     TARGET_2971["new_sha"])
    assert up[0:8] == v1[0:8], "identity columns drifted"
    assert up[8] == str(TARGET_2971["new_size"]) and up[9] == TARGET_2971["new_sha"]
    assert up[10] == "2" and up[11] == T0 and up[12] == SESSION
    assert up[13] == TARGET_2971["old_desc"] + TARGET_2971["v2_note"]
    assert up[13].count("；v2（") == 1 and up[13].endswith("；sha/size 随写入重算")
    assert up[14] == "VERIFIED" and up[15] == "" , "VERIFIED/related drifted"
    _mutants = [
        ("wrong-id", lambda r: r.__setitem__(0, "ART-P06-9999"), "upgrade_row called on"),
        ("already-v2", lambda r: r.__setitem__(10, "2"), "version"),
        ("old-sha-drift", lambda r: r.__setitem__(9, "0" * 64), "v1 pin mismatch"),
        ("desc-drift", lambda r: r.__setitem__(13, "x"), "description drifted"),
    ]
    for _tag, _mut, _msg in _mutants:
        _r = v1[:]
        _mut(_r)
        try:
            upgrade_row(_r, TARGET_2971, T0, TARGET_2971["new_size"],
                        TARGET_2971["new_sha"])
            sys.exit(f"SELF-TEST FAIL: upgrade mutant accepted ({_tag})")
        except SystemExit as e:
            if _msg not in str(e):
                raise
    try:  # recomputed bytes == the v1 pin -> nothing to upgrade
        upgrade_row(v1, TARGET_2971, T0, int(TARGET_2971["old_size"]),
                    TARGET_2971["old_sha"])
        sys.exit("SELF-TEST FAIL: no-op upgrade accepted")
    except SystemExit as e:
        if "nothing to upgrade" not in str(e):
            raise
    # the second target through the same production function (different spec)
    v1b = ["ART-P06-2972", "P06-B18", "P06-B18", "FUNC-0xd17160", "MOD-004",
           "FUNCTION_REPORT_METADATA", TARGET_2972["path"], "JSON",
           TARGET_2972["old_size"], TARGET_2972["old_sha"], "1",
           "2026-11-30T10:43:37Z", "S-20261130-010", TARGET_2972["old_desc"],
           "VERIFIED", ""]
    upb = upgrade_row(v1b, TARGET_2972, T0, TARGET_2972["new_size"],
                      TARGET_2972["new_sha"])
    assert upb[10] == "2" and upb[13].endswith("；sha/size 随写入重算") \
        and upb[13].startswith(TARGET_2972["old_desc"])
    # the v22->v23 target: version pair, fragment pin, related carried verbatim
    v1c = [TARGET_FP["aid"], "P02-001", "", "", "", "FUNCTION_PROGRESS",
           TARGET_FP["path"], "CSV", TARGET_FP["old_size"], TARGET_FP["old_sha"],
           "22", "2026-11-30T10:43:37Z", "S-20261130-010",
           "28214 行起表；v13（…）；v22（P06-B18/S-20261130-010）：44 行六模块批"
           "（MOD-008 册面差异注记：related=5 而 function_master 实为 8，以 "
           "function_master 为准），sha/size 随写入重算",
           "VERIFIED", TARGET_FP["related"]]
    upc = upgrade_row(v1c, TARGET_FP, T0, TARGET_FP["new_size"],
                      TARGET_FP["new_sha"])
    assert upc[10] == "23" and upc[13].endswith(TARGET_FP["note"]) \
        and upc[13].index("；v22（") < upc[13].index("；v23（") \
        and upc[15] == TARGET_FP["related"] and upc[1] == "P02-001" \
        and upc[8] == str(TARGET_FP["new_size"])
    _v1c_mut = v1c[:]
    _v1c_mut[10] = "23"
    try:
        upgrade_row(_v1c_mut, TARGET_FP, T0, TARGET_FP["new_size"],
                    TARGET_FP["new_sha"])
        sys.exit("SELF-TEST FAIL: pre-upgraded v23 target accepted")
    except SystemExit as e:
        if "version" not in str(e):
            raise
    # stale-caliber pure helper: positives and negatives
    assert _stale_hits("clean text 分母/分子均按 P03 业务函数口径=5") == []
    assert _stale_hits("x analyzed=8 y") == ["analyzed=8"]
    assert _stale_hits("以 function_master 为准 与 27/1/5/8/1/2") == \
        ["以 function_master 为准", "27/1/5/8/1/2"]
    # CRED_RE boundary (AGENTS §12): the shape mention passes, a real key
    # body is refused by the row scanner
    assert not CRED_RE.search("以 \"Bearer sk-…\" 形态硬编码")
    assert CRED_RE.search("Bearer sk-abc123DEFxyz456")
    _cred_row = ["X", "fine"]
    scan_cred([_cred_row], "selftest-cred-positive")
    try:
        scan_cred([["X", "body sk-abc123DEFxyz456"]], "selftest-cred-negative")
        sys.exit("SELF-TEST FAIL: credential body accepted")
    except SystemExit as e:
        if "credential-body" not in str(e):
            raise
    # session row: production construction passes the validator; mutants refused
    T_ANCHOR[0] = "2026-11-30T00:00:00Z"
    row = build_sh_row("2026-11-30T00:00:00Z")
    validate_sh_row(row, "selftest-sh-positive", "2026-11-30")
    assert row[12] == PREV_PLAN and row[8] == row[9] == "0"
    try:
        validate_sh_row(row, "selftest-sh-date-mismatch", "2026-12-31")
        sys.exit("SELF-TEST FAIL: session row with drifted date accepted")
    except SystemExit as e:
        if "session_date" not in str(e):
            raise
    for _tag, _mut in (
            ("wrong-session", lambda r: r.__setitem__(0, "S-20261130-010")),
            ("short", lambda r: r.__delitem__(13)),
            ("plan-drift", lambda r: r.__setitem__(12, "another plan")),
            ("work-erratum-missing", lambda r: r.__setitem__(
                6, r[6].replace("return *cnf", ""))),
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
    # VR follow: positive + negatives on synthetic 16-col rows
    SNAP_EXEC0 = "2026-11-30T10:43:37Z"

    def _vr(vid, ts, result="PASS", notes="n"):
        return [vid, "STATIC_CONSISTENCY", "REPO", "", "t", "env", "bid", "rev",
                "exp", "act", result, "diff", "EV", "ART", ts, notes]
    _good = [["h"] * 16, _vr(VR_P03, VR_P03_TS), _vr(VAL002, SNAP_EXEC0)]
    got = _check_vr_pre(_good, SNAP_EXEC0, "selftest-vr-positive")
    assert got[14] == SNAP_EXEC0 and VR_FOLLOW not in got[15]
    for _tag, _rows, _se in (
            ("p03-wrong-ts", [["h"] * 16, _vr(VR_P03, "2026-11-30T04:35:35Z"),
                              _vr(VAL002, SNAP_EXEC0)], SNAP_EXEC0),
            ("p03-not-pass", [["h"] * 16, _vr(VR_P03, VR_P03_TS, result="FAIL"),
                              _vr(VAL002, SNAP_EXEC0)], SNAP_EXEC0),
            ("v2-decoupled", [["h"] * 16, _vr(VR_P03, VR_P03_TS),
                              _vr(VAL002, "2026-11-30T07:00:00Z")], SNAP_EXEC0),
            ("v2-marked", [["h"] * 16, _vr(VR_P03, VR_P03_TS),
                           _vr(VAL002, SNAP_EXEC0, notes="x" + VR_FOLLOW)], SNAP_EXEC0),
            ("v2-missing", [["h"] * 16, _vr(VR_P03, VR_P03_TS)], SNAP_EXEC0)):
        try:
            _check_vr_pre(_rows, _se, "selftest-vr-" + _tag)
            sys.exit(f"SELF-TEST FAIL: VR negative accepted ({_tag})")
        except SystemExit as e:
            if "PRECONDITION REFUSAL" not in str(e) and "ONE-SHOT GUARD" not in str(e):
                raise
    T_ANCHOR[0] = "2026-12-31T00:00:00Z"
    _marked = _apply_vr_follow(_vr(VAL002, SNAP_EXEC0))
    assert _marked[14] == "2026-12-31T00:00:00Z" and VR_FOLLOW in _marked[15]
    try:
        _apply_vr_follow(_marked)
        sys.exit("SELF-TEST FAIL: double VR follow append accepted")
    except SystemExit as e:
        if "already present" not in str(e):
            raise
    T_ANCHOR[0] = ""
    assert FINAL_ROWS == REG_ROWS + 1
    assert SNAP_VER_NEW != SNAP_VER_PREV and REG_TAIL_PREV.endswith("3054")
    assert SELF_AID == "ART-P06-3055"
    assert len(OPEN_ISSUE_IDS) == 8 and len(set(OPEN_ISSUE_IDS)) == 8
    for spec in TARGETS:
        assert len(spec["new_sha"]) == 64 and len(spec["old_sha"]) == 64
        assert spec["old_sha"] != spec["new_sha"]
    print("SELF-TEST PASS: assert_cols rejects 15/13/15-col rows and accepts "
          "well-formed 16/14-col rows; upgrade_row production function: "
          "positives on all three spec shapes (v1->v2 x2 with identity "
          "columns verbatim and only size/sha/version/created_at/created_by/"
          "description rewritten, v22->v23 with the fragment pin and related "
          "carried verbatim), six mutants refused (wrong id / already-v2 / "
          "old-sha drift / description drift / no-op upgrade / pre-upgraded "
          "v23); CRED_RE boundary: the 'Bearer sk-…' shape mention passes and "
          "a real key body is refused by scan_cred (AGENTS §12); session row: "
          "production construction validates, six mutants refused (wrong "
          "session / 13-col / plan drift / erratum text missing / nonzero "
          "counts / date mismatch); VR pre-contract: positive passes, five "
          "negatives refused (P03 wrong-ts / non-PASS, VAL-P06-002 decoupled "
          "/ pre-marked / missing) and the single-row follow appends exactly "
          "once; stale-caliber helper: clean text zero hits, single and dual "
          "hits detected in order; snapshot arithmetic 3133==3132+1, version "
          "pair 52->53, tail 3054, self id 3055, eight-issue open list, sha "
          "pin shapes")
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
    if r36[8] != str(os.path.getsize(snap_path)) \
            or r36[9] != sha256(snap_path):
        sys.exit("VERIFY FAIL: 036 row does not pin the on-disk snapshot")
    snap = json.load(open(snap_path, encoding="utf-8"))
    if snap.get("rows_total") != FINAL_ROWS or snap.get("result") != "PASS" \
            or snap.get("drift") != [] or snap.get("missing") != []:
        sys.exit(f"VERIFY FAIL: snapshot state "
                 f"({snap.get('rows_total')}/{snap.get('result')}/"
                 f"{len(snap.get('drift') or [])} drift)")
    # the four-way coupling: anchor == 036 created_at == snapshot executed_at
    # == VAL-P06-002 executed_at
    anchor = r36[11]
    if snap.get("executed_at") != anchor:
        sys.exit("VERIFY FAIL: snapshot executed_at != 036 created_at")
    for spec in TARGETS:
        r = byid.get(spec["aid"])
        disk = open(os.path.join(ROOT, spec["path"]), "rb").read()
        want = {"size": str(len(disk)), "sha256": hashlib.sha256(disk).hexdigest()}
        frag = spec.get("old_desc_frag")
        if r is None or [r[8], r[9]] != [want["size"], want["sha256"]] \
                or r[10] != spec.get("new_version", "2") \
                or r[12] != SESSION or r[11] != anchor \
                or r[14] != "VERIFIED" or r[15] != spec.get("related", ""):
            sys.exit(f"VERIFY FAIL: {spec['aid']} not at the expected upgraded "
                     "state (disk re-pin, session stamps, VERIFIED, related)")
        note = spec.get("note", spec.get("v2_note"))
        if frag is not None:
            if not (r[13].endswith(note) and frag in r[13]
                    and r[13].index(frag) <= len(r[13]) - len(note)):
                sys.exit(f"VERIFY FAIL: {spec['aid']} description append shape")
        elif r[13] != spec["old_desc"] + note:
            sys.exit(f"VERIFY FAIL: {spec['aid']} description != v2 append shape")
    if byid.get(SELF_AID) is None:
        sys.exit(f"VERIFY FAIL: {SELF_AID} missing")
    _assert_script_matches_registry(byid)
    vr = read_csv(f"{ROOT}/{VR}")
    assert_cols(vr, 16, "validation_results(verify)")
    _check_vr_post(vr, anchor, "VERIFY")
    sh = read_csv(f"{ROOT}/{SH}")
    assert_cols(sh, 14, "session_history(verify)")
    shr = [r for r in sh[1:] if r and r[0] == SESSION]
    if len(shr) != 1:
        sys.exit(f"VERIFY FAIL: {SESSION} rows {len(shr)} != 1")
    validate_sh_row(shr[0], "VERIFY", anchor[:10])
    scan_cred([byid[SELF_AID], shr[0]], "VERIFY")
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: bare validator rc={g.returncode}: {g.stdout[-300:]}")
    print(f"VERIFY PASS: registry {FINAL_ROWS} rows tail {SELF_AID}; "
          f"2971/2972 at v2 and ART-P02-002 at v23 with disk-recomputed "
          f"size/sha, appended version notes, session stamps, VERIFIED and "
          f"related untouched; 036 v53 pinning the "
          f"on-disk v53 snapshot ({FINAL_ROWS} rows PASS 0 drift); four-way "
          f"anchor coupling at {anchor}; VAL-P06-002 following v53 with the "
          f"follow marker, VAL-P03-002 untouched; {SESSION} session row valid; "
          f"script reg==disk; bare validator 0 drift")


# --------------------------- read-only prestate report -----------------------

def run_check_deliverables():
    """--check-deliverables: read-only report of the R1 pre-state (the two
    remediated files + the whole registration plane). Exit 0 iff production
    may proceed."""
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
        rep(f"{spec['aid']} at the pinned pre-upgrade state",
            r is not None and r[10] == spec.get("old_version", "1")
            and r[8] == spec["old_size"] and r[9] == spec["old_sha"]
            and (spec.get("old_desc_frag") in r[13]
                 if spec.get("old_desc_frag") else r[13] == spec["old_desc"])
            and r[14] == "VERIFIED" and r[15] == spec.get("related", ""),
            r and f"v{r[10]} {r[8]}B")
        p = os.path.join(ROOT, spec["path"])
        disk_ok = os.path.exists(p) and os.path.getsize(p) == spec["new_size"] \
            and sha256(p) == spec["new_sha"]
        rep(f"{spec['path']} disk bytes == the remediation pin", disk_ok)
    text_ok = os.path.exists(os.path.join(ROOT, TARGET_2971["path"])) and all(
        f in open(os.path.join(ROOT, TARGET_2971["path"]), encoding="utf-8").read()
        for f in TARGET_2971["markers"])
    rep("analysis.md carries the corrected pointer semantics", text_ok)
    md_pin_ok = False
    try:
        md = json.load(open(os.path.join(ROOT, TARGET_2972["path"]), encoding="utf-8"))
        md_pin_ok = md.get("files", {}).get("analysis.md") == \
            {"size": TARGET_2971["new_size"], "sha256": TARGET_2971["new_sha"]}
    except (json.JSONDecodeError, UnicodeDecodeError, OSError):
        pass
    rep("metadata.json files.analysis.md re-pin in place", md_pin_ok)
    fp_pin_ok = os.path.exists(os.path.join(ROOT, TARGET_FP["path"])) and \
        sha256(os.path.join(ROOT, TARGET_FP["path"])) == TARGET_FP["new_sha"]
    rep("function_progress.csv disk bytes == the 8-row rewording pin", fp_pin_ok)
    try:
        _check_stale_caliber("check-deliverables")
        rep("stale caliber strings absent from the four remediated record "
            "files (" + ", ".join(STALE_SCAN_FILES) + ")", True)
    except SystemExit as e:
        rep("stale caliber scan", False, str(e))
    _res = _stale_residue()
    for rel, hits in _res:
        print(f"  [INFO] {rel}: historical-plane residue {hits} (session_history "
              "past-session rows / registry version descriptions / project_tasks "
              "main-session plane — never rewritten by this script)")
    rep(f"INFO residue confined to the historical planes "
        f"({len(_res)} file(s))", True)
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
            "executed_at == snapshot, no follow marker", True)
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
    rep("checkpoint open list == the eight B18 issues, pending/blocked empty",
        ck.get("open_issue_ids") == OPEN_ISSUE_IDS
        and ck.get("pending_task_ids") == [] and ck.get("blocked_task_ids") == [])
    rep("checkpoint next_session_plan at the pre-R1 pin",
        ck.get("next_session_plan") == PREV_PLAN)
    mt = read_csv(f"{ROOT}/{MT}")
    try:
        _check_module_tasks(mt, "check-deliverables")
        rep("module_tasks MOD-004/MOD-008 remediation markers in place "
            "(read-only)", True)
    except SystemExit as e:
        rep("module_tasks remediation markers", False, str(e))
    live = byid
    for rel, aid in OVERLAY_PINNED:
        row = live.get(aid)
        blob = open(os.path.join(ROOT, rel), "rb").read()
        rep(f"overlay pin {rel}",
            row is not None and hashlib.sha256(blob).hexdigest() == row[9]
            and str(len(blob)) == row[8])
    rc, drift = _bare_validator_drift("check-deliverables")
    rep(f"bare validator drift set == exactly {{{', '.join(s['aid'] for s in TARGETS)}}}",
        rc != 0 and drift == {s["aid"] for s in TARGETS},
        f"rc={rc}, drift={sorted(drift)}")
    print("CHECK-DELIVERABLES: " + ("CLEAN — production run may proceed" if ok
                                    else "NOT CLEAN — fix the FAIL lines above first"))
    sys.exit(0 if ok else 1)


# ------------------------------ drills ---------------------------------------

def _overlay_test_tree(td):
    """Drill tree = git archive BASE_COMMIT + version-pinned shared scripts +
    THIS script + the six main-session remediated files copied from disk
    (analysis.md / metadata.json carry the post-remediation bytes; the four
    record CSVs carry the reworded caliber the read-only preconditions
    assert) — the base tree's own copies are pre-remediation."""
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
    row = live.get(SELF_AID)
    if row is not None and (hashlib.sha256(blob).hexdigest() != row[9]
                            or str(len(blob)) != row[8]):
        sys.exit(f"ROLLBACK-TEST FAIL: script overlay does not match its registry "
                 f"row {SELF_AID} (sha256/size) — the executed bytes and the "
                 f"registered bytes must be identical (R16)")
    dst = os.path.join(td, SCRIPT_REL)
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    open(dst, "wb").write(blob)
    for spec in TARGETS:
        dst = os.path.join(td, spec["path"])
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        open(dst, "wb").write(open(os.path.join(ROOT, spec["path"]), "rb").read())
    # the remediated record plane the preconditions scan read-only (FP covered
    # above via TARGET_FP["path"] == function_progress.csv)
    for rel in ("tracking/csv/evidence_registry.csv",
                "tracking/csv/batch_tasks.csv",
                "tracking/csv/module_tasks.csv"):
        dst = os.path.join(td, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        open(dst, "wb").write(open(os.path.join(ROOT, rel), "rb").read())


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


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p06b18r1refusal-")
    try:
        # scenario a: pre-existing ART-P06-3055 self row -> ONE-SHOT GUARD
        _overlay_test_tree(td)
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        # build the self row as the tree's own script would (bytes differ from
        # THIS file only in path; the guard only checks presence)
        rows.append([SELF_AID, TASK, BATCH, "", "", "REMEDIATION_SCRIPT",
                     SCRIPT_REL, "PYTHON", "1", "0" * 64, "1", T, SESSION,
                     "seed", "VERIFIED", ""])
        _write_csv(regp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-a FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr and SELF_AID in r.stderr, \
            f"REFUSAL-a FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario b: ART-P06-2971 already v2 (partially executed run)
        _overlay_test_tree(td)
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        for r_ in rows[1:]:
            if r_[0] == TARGET_2971["aid"]:
                r_[10] = "2"
        _write_csv(regp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-b FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr and TARGET_2971["aid"] in r.stderr, \
            f"REFUSAL-b FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario c: session_history S-20261130-011 pre-seeded -> ONE-SHOT GUARD
        _overlay_test_tree(td)
        shp = os.path.join(td, SH)
        rows = read_csv(shp)
        rows.append([SESSION] + ["seed"] * 13)
        _write_csv(shp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-c FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr and SESSION in r.stderr, \
            f"REFUSAL-c FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario d: VAL-P06-002 follow marker pre-present -> ONE-SHOT GUARD
        _overlay_test_tree(td)
        vrp = os.path.join(td, VR)
        rows = read_csv(vrp)
        for r_ in rows[1:]:
            if r_ and r_[0] == VAL002:
                r_[15] = r_[15] + VR_FOLLOW
        _write_csv(vrp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-d FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr, \
            f"REFUSAL-d FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario e: analysis.md disk bytes drifted from the pin -> PRECONDITION
        _overlay_test_tree(td)
        amd = os.path.join(td, TARGET_2971["path"])
        open(amd, "ab").write(b"tampered\n")
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-e FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRECONDITION REFUSAL" in r.stderr and "pin" in r.stderr, \
            f"REFUSAL-e FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario f: checkpoint open-issue list drifted -> PRECONDITION
        _overlay_test_tree(td)
        ckp = os.path.join(td, CK)
        ckd = json.load(open(ckp, encoding="utf-8"))
        ckd["open_issue_ids"] = OPEN_ISSUE_IDS[:-1]  # one issue dropped
        open(ckp, "w", encoding="utf-8").write(
            json.dumps(ckd, ensure_ascii=False, indent=2) + "\n")
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-f FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRECONDITION REFUSAL" in r.stderr, \
            f"REFUSAL-f FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario g: ART-P02-002 pre-upgraded to v23 -> ONE-SHOT GUARD
        _overlay_test_tree(td)
        regp = os.path.join(td, REG)
        rows = read_csv(regp)
        for r_ in rows[1:]:
            if r_ and r_[0] == TARGET_FP["aid"]:
                r_[10] = TARGET_FP["new_version"]
        _write_csv(regp, rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-g FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "ONE-SHOT GUARD" in r.stderr and TARGET_FP["aid"] in r.stderr, \
            f"REFUSAL-g FAIL: guard message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        # scenario h: a stale caliber string reintroduced into a remediated
        # record file -> PRECONDITION REFUSAL (stale-caliber scan)
        _overlay_test_tree(td)
        mtp = os.path.join(td, "tracking/csv/module_tasks.csv")
        _rows = read_csv(mtp)
        for r_ in _rows[1:]:
            if r_ and r_[0] == "MOD-004":
                r_[13] = r_[13] + "（以 function_master 为准 analyzed=8）"
        _write_csv(mtp, _rows)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = _run_in_tree(td, T)
        assert r.returncode != 0, f"REFUSAL-h FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRECONDITION REFUSAL" in r.stderr and "stale caliber" in r.stderr, \
            f"REFUSAL-h FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        _assert_untouched(td, pre)
        print("REFUSAL-TEST PASS: pre-seeded ART-P06-3055 row -> ONE-SHOT GUARD; "
              "ART-P06-2971 pre-upgraded to v2 -> ONE-SHOT GUARD; session_history "
              "S-20261130-011 pre-seeded -> ONE-SHOT GUARD; VAL-P06-002 follow "
              "marker pre-present -> ONE-SHOT GUARD; analysis.md disk bytes "
              "drifted from the pin -> PRECONDITION REFUSAL; checkpoint open list "
              "drifted -> PRECONDITION REFUSAL; ART-P02-002 pre-upgraded to v23 -> "
              "ONE-SHOT GUARD; stale caliber string reintroduced into "
              "module_tasks -> PRECONDITION REFUSAL (stale-caliber scan); all "
              "eight runs left every TOUCHED file byte-unchanged")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def _norm_tree_bytes(blob, tree):
    return blob.replace(tree.encode(), b"<TREE>")


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p06b18r1rollback-a-")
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
            td_b = tempfile.mkdtemp(prefix="p06b18r1rollback-b-")
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        base_counts = {x: len(base[x].splitlines()) for x in (REG, VR, SH)}
        assert base_counts[REG] == REG_ROWS + 1, base_counts  # header + 3132 rows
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
                            if j in (8, 9):  # snapshot size/sha carry root_used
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
                  "production tree (root_used/path normalization only); third run refused by "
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
        sys.exit("usage: p06_b18_r1_register.py <ANCHOR_ISO8601Z>")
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
    T_ANCHOR[0] = T

    # ---- ONE-SHOT pre-flight: registration-plane record classes, BEFORE any write ----
    _hits = []
    if SELF_AID in reg_byid:
        _hits.append(f"artifact_registry: {SELF_AID}")
    for spec in TARGETS:
        r = reg_byid.get(spec["aid"])
        if r is not None and r[10] != spec.get("old_version", "1"):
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
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # ---- preconditions: continue exactly from the P06-B18 post-registration state ----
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
                 "(not at the B18 pre-review pin)")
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
    # the recorded v52 snapshot is history now: the disk snapshot FILE must
    # still be the one 036 pins (size/sha), proving no one regenerated it
    if str(os.path.getsize(f"{ROOT}/{SNAP}")) != _r036[8] \
            or sha256(f"{ROOT}/{SNAP}") != _r036[9]:
        sys.exit("PRECONDITION REFUSAL: on-disk snapshot file does not match the "
                 "036 v52 pin (a stale or regenerated snapshot is in place)")
    # the three target rows must sit at the exact pinned old state
    for spec in TARGETS:
        r = reg_byid.get(spec["aid"])
        if r is None or r[1] != spec["task_id"] or r[2] != spec["batch_id"] \
                or r[3] != spec["fid"] or r[4] != spec["module_id"] \
                or r[5] != spec["type"] or r[6] != spec["path"] or r[7] != spec["fmt"] \
                or r[10] != spec.get("old_version", "1") \
                or r[8] != spec["old_size"] or r[9] != spec["old_sha"] \
                or r[14] != "VERIFIED":
            sys.exit(f"PRECONDITION REFUSAL: {spec['aid']} not at the pinned "
                     f"pre-upgrade state (row={r})")
        frag = spec.get("old_desc_frag")
        if frag is not None:
            if frag not in r[13]:
                sys.exit(f"PRECONDITION REFUSAL: {spec['aid']} description "
                         f"missing the v{spec['old_version']} append pin")
        elif r[13] != spec["old_desc"]:
            sys.exit(f"PRECONDITION REFUSAL: {spec['aid']} description drifted")
        if r[15] != spec.get("related", ""):
            sys.exit(f"PRECONDITION REFUSAL: {spec['aid']} related column "
                     f"drifted ({r[15]!r})")
    # the remediated file plane must be on disk (pins + content markers)
    _disk_target_check("production")
    # the main-session module_tasks remediation must be in place (read-only)
    _check_module_tasks(read_csv(f"{ROOT}/{MT}"), "module_tasks(pre)")
    # the reworded record plane must be free of the stale caliber strings
    _check_stale_caliber("production")
    for rel, aid in OVERLAY_PINNED:
        row = reg_byid.get(aid)
        blob = open(os.path.join(ROOT, rel), "rb").read()
        if row is None or hashlib.sha256(blob).hexdigest() != row[9] \
                or str(len(blob)) != row[8]:
            sys.exit(f"PRECONDITION REFUSAL: shared script {rel} does not match "
                     f"registry row {aid}")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        sys.exit(f"PRECONDITION REFUSAL: session_history already carries {SESSION}")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _check_vr_pre(_vr0, _snap0.get("executed_at"), "validation_results(pre)")
    _assert_script_matches_registry(reg_byid)
    # the ONLY registry-plane drift allowed is the two rows this script fixes
    gate_rc, drift = _bare_validator_drift("pre-flight")
    want_drift = {s["aid"] for s in TARGETS}
    if drift != want_drift:
        sys.exit(f"PRECONDITION REFUSAL: bare-validator drift set {sorted(drift)} "
                 f"!= exactly {sorted(want_drift)} — the file plane has moved "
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
    assert _r036n[10] == SNAP_VER_PREV  # still v52 in the Phase-1 build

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
    scan_cred(new_ar[-1:] + new_sh[-1:], "BUILD")

    # ============ Transaction: writes + snapshot + final gate in one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2: registry with the v2 rows + self row (036 still v52) ----
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final-1)")
        proc = subprocess.run([sys.executable, "-I",
                               f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, FINAL_ROWS, T)
        # ---- Phase 3: re-pin 036 -> v53, then VR + SH ----
        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r36 = new_ar[byid2["ART-P06-036"]]
        assert r36[10] == SNAP_VER_PREV, r36[10]
        r36[8] = str(os.path.getsize(snap_path))
        r36[9] = sha256(snap_path)
        r36[10] = SNAP_VER_NEW
        r36[11] = T
        r36[12] = SESSION
        r36[13] = (f"VAL-P06-002 验证记录（v{SNAP_VER_NEW}：P06-B18-R1 最终文件集重生成，"
                   "行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate "
                   "全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r36[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final-2)")
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")
        # ---- Final gate: bare validator READ-ONLY, INSIDE the envelope; ----
        # ---- sole success confirmation (3133 rows, 0 drift)              ----
        gate_rc = 1  # test-only injection (identical production code path)
        if not inject_gate:
            gate = subprocess.run([sys.executable, "-I",
                                   f"{ROOT}/automation/validators/p06_validate_registry.py"],
                                  capture_output=True, text=True)
            gate_rc = gate.returncode
            if gate_rc != 0:
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b18r1gate-"), "gate.json")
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
    print(f"OK P06-B18-R1 records written with anchor {T} (session {SESSION})")
    print(f"  ART-P06-2971/2972 upgraded v1->v2 and ART-P02-002 v22->v23 in "
          f"place (disk-recomputed 9122B/839bbd8f…, 2382B/ba597de2… and "
          f"4060896B/1e72660f…, appended version notes, VERIFIED/related "
          f"untouched); {SELF_AID} self-registered (REMEDIATION_SCRIPT, "
          f"reg==disk); registry rows_total={FINAL_ROWS}")
    print(f"  036 snapshot v{SNAP_VER_PREV}->v{SNAP_VER_NEW} (gate-validated, "
          f"{FINAL_ROWS} rows 0 drift); VAL-P06-002 executed_at={T} (follows "
          f"v53, single-row policy); session_history {SESSION} appended; "
          f"zero functions touched; checkpoint/manifest/module_tasks and all "
          f"function-plane files untouched")


if __name__ == "__main__":
    main()
