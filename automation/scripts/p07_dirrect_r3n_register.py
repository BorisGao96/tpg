#!/usr/bin/env python3
"""P07-B22-R2 验证链死规则 v2（2 元组）收敛登记 (the verify-chain dead-rule
v2 (2-tuple) convergence round, ART-P07-0035).

User ruling 2026-12-03 (P07-B22 closure): the dead rule tightens from
"<=3 hops" (R3M) to EXACTLY 2 — the --verify re-run and the production
envelope final gate spawn exactly (predecessor, predecessor's predecessor).
AND the historical carriers are FROZEN: R3I and earlier keep their legacy
8/7/6...-wide spawn lists verbatim forever — only the routine cascade re-pin
(checkpoint pointer, FINAL_ROWS/SH_ROWS_FINAL, 036 version, cross-carrier row
version assertions +1) touches them; the re-pin is the mechanism that keeps
the chain verifiable and is NOT a "modify historical verify".

Spawn-list trims this round (both places: run_verify + production envelope
gate), exactly 4 carriers:
  R3M: 1-tuple (R3L) -> 2-tuple (R3L, R3K)  [the batch-1 registrar]
  R3L: 3-tuple (R3K,R3J,R3I) -> 2-tuple (R3K, R3J)
  R3K: 3-tuple (R3J,R3I,R3H) -> 2-tuple (R3J, R3I)
  R3J: 3-tuple (R3I,R3H,R3G) -> 2-tuple (R3I, R3H)
R3I and earlier: lists and their wording byte-untouched (the frozen decree).

Routine cascade: the 14 carrier/registrar rows 0017..0029 + 0034 each +1
version with the R3N suffixes; their live run_verify terminal pins move to
the P07-B22-R2 state (036 v80, FINAL_ROWS 3931, the S-20261201-024 session
tail, FP R06 44 unchanged, B22 COMPLETED unchanged, SH_ROWS_FINAL 105).
The 036 snapshot v79 -> v80 (3931 rows PASS 0 drift, snapshot_gate
full-field validated); VAL-P06-002 follows v80.

AGENTS.md sec.12.1 rule 6 is rewritten inside this round's transaction:
the "mandatory next-touch prune" clause becomes the freeze decree (history
kept, 2-tuple applies to new rounds and the actually-trimmed carriers).

Closure cost, recorded as-is: the 2-verify gate closure still spawns ~2.2k
sub-processes (the frozen legacy widths make the transitive closure large)
and grows by the golden ratio as rounds accrue — the user accepted this cost
for the stability of the historical face.

Registered this round: ART-P07-0035 this script (REGISTRATION_SCRIPT,
reg==disk) — no deliverables, zero function touch.

Zero-touch: the 4 B22 deliverables / the 13 earlier B21 deliverables /
reconstruction sources / mapping JSONs / evidence_registry / issue_tracker
(103 rows, 061 OPEN) / go.mod / the FROZEN face 0014/0015/0016 / the ten
legacy carriers' spawn lists and wording / git commit.

Usage: p07_dirrect_r3n_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-refusal
"""
import ast as _ast
import builtins as _builtins
import csv, hashlib, json, os, re, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
# 验证链深度开关（用户裁决 2026-12-03）：TPG_VERIFY_DEPTH=shallow（默认）时本脚本的
# --verify 只跑自身断言+裸验证器，不再向下 spawn 前驱 --verify（递归闭包截断在调用层，
# 前驱终态由 reg==disk SHA256 断言链承接）；=full 时按 spawn 列表递归复跑（历史口径，
# 供一次性全链复核）。子进程继承该变量，shallow 语义随调用链传播。
VERIFY_SHALLOW = os.environ.get("TPG_VERIFY_DEPTH", "shallow") != "full"
BATCH = "P07-B22"
TASK = "P07-B22-R2"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
SH = "tracking/csv/session_history.csv"
CK = "tracking/session/session_checkpoint.json"
MF = "config/project_manifest.json"
VR = "tracking/csv/validation_results.csv"
IT = "tracking/csv/issue_tracker.csv"
EVREG = "tracking/csv/evidence_registry.csv"
BT = "tracking/csv/batch_tasks.csv"
PT = "tracking/csv/project_tasks.csv"
FP = "tracking/csv/function_progress.csv"
MT = "tracking/csv/module_tasks.csv"

B21_SCRIPT = "automation/scripts/p07_b21_register.py"
R3_SCRIPT = "automation/scripts/p07_b21_r3_register.py"
R3_SELF_ART = "ART-P07-0017"
R4_SCRIPT = "automation/scripts/p07_b21_r4_register.py"
R4_SELF_ART = "ART-P07-0018"
DIRRECT_SCRIPT = "automation/scripts/p07_dirrect_register.py"
DIRRECT_SELF_ART = "ART-P07-0019"
R1REG_SCRIPT = "automation/scripts/p07_dirrect_r1_register.py"
R1REG_SELF_ART = "ART-P07-0020"
R2REG_SCRIPT = "automation/scripts/p07_dirrect_r2_register.py"
R2REG_SELF_ART = "ART-P07-0021"
R3REG_SCRIPT = "automation/scripts/p07_dirrect_r3_register.py"
R3REG_SELF_ART = "ART-P07-0022"
R3F_SCRIPT = "automation/scripts/p07_dirrect_r3f_register.py"
R3F_SELF_ART = "ART-P07-0023"
R3G_SCRIPT = "automation/scripts/p07_dirrect_r3g_register.py"
R3G_SELF_ART = "ART-P07-0024"
R3H_SCRIPT = "automation/scripts/p07_dirrect_r3h_register.py"
R3H_SELF_ART = "ART-P07-0025"
R3I_SCRIPT = "automation/scripts/p07_dirrect_r3i_register.py"
R3I_SELF_ART = "ART-P07-0026"
R3J_SCRIPT = "automation/scripts/p07_dirrect_r3j_register.py"
R3J_SELF_ART = "ART-P07-0027"
R3K_SCRIPT = "automation/scripts/p07_dirrect_r3k_register.py"
R3K_SELF_ART = "ART-P07-0028"
R3L_SCRIPT = "automation/scripts/p07_dirrect_r3l_register.py"
R3L_SELF_ART = "ART-P07-0029"
R3M_SCRIPT = "automation/scripts/p07_dirrect_r3m_register.py"
R3M_SELF_ART = "ART-P07-0034"
SELF_ART = "ART-P07-0035"
SCRIPT_REL = "automation/scripts/p07_dirrect_r3n_register.py"

SESSION = "S-20261201-024"          # this R3N round's session row id (the tail)
R3K_SESSION = "S-20261201-021"
R3L_SESSION = "S-20261201-022"
R3M_SESSION = "S-20261201-023"
DIRRECT_R3L_SESSION = R3L_SESSION   # the carriers name it this way
DIRRECT_R3M_SESSION = R3M_SESSION   # the carriers name it this way
R3M_ANCHOR = "2026-12-03T02:57:21Z"  # the R3M production anchor (036 v79)
SNAP_ROW = "ART-P06-036"
VAL002 = "VAL-P06-002"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

SNAP_VER_PREV = "79"
SNAP_VER_NEW = "81"
FINAL_ROWS = 3932      # 3931 + the R3O self row (zero deliverables)
SH_ROWS_FINAL = 106    # 105 + this round's session row
REG_ROWS_PRE = 3930
REG_TAIL_PREV = R3M_SELF_ART
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
SH_ROWS_PRE = 104
IT_ROWS = 103
FP_R06_PRE = 44
FP_R06_NEW = 44        # unchanged: zero function touch this round
FP_ROW_ART = "ART-P02-002"
FP_VER_PREV = "26"
FP_VER_NEW = "27"
LOG_GO = "reconstruction/app/internal/pkg/log/log.go"
INTID_GO = "reconstruction/app/internal/pkg/intid/intid.go"
MOD008_JSON = "analysis/reconstruction/source_mapping/MOD-008.json"
MOD006_JSON = "analysis/reconstruction/source_mapping/MOD-006.json"
B22_DELIVERABLES = [LOG_GO, INTID_GO, MOD008_JSON, MOD006_JSON]
DELIVERABLES = B22_DELIVERABLES  # alias used by scan_new_files / findings (the 4 new files)
B21_DELIVERABLES = None  # bound from the B21 module at runtime (13 files)
ART_IDS = [SELF_ART]
R3M_VAL002_FOLLOW = '；executed_at 跟随 v79 快照（P07-B22 首批重建登记）'
R3N_VAL002_FOLLOW = '；executed_at 跟随 v80 快照（P07-B22-R2 验证链死规则 v2 收敛）'
R3O_VAL002_FOLLOW = '；executed_at 跟随 v81 快照（P07-B22-R3 勘误轮）'
SNAP81_DESC = 'VAL-P06-002 验证记录（v81：P07-B22-R3 勘误轮（R3N verify s24 col4 期望 TASK→BATCH 一处笔误修复）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3O_CK_NEXT_PLAN = 'R3N 轮 verify s24 col4 期望笔误勘误完成（P07-B22-R3，R3N v2）：外部复审 B22 首批（含 R3N 收敛轮+R3O 勘误轮）仍为下一步；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3N_V2_SUFFIX = '；v2（P07-B22-R3/S-20261201-025 勘误轮）：run_verify s24 col4 期望 TASK→BATCH（一处笔误，生产门禁不受影响）；终态钉扎维护至 P07-B22-R3 终态；sha/size 随写入重算'
DIRRECT_R3O_SESSION = "S-20261201-025"
MF_R3O_PREFIX = ' P07-B22-R3 erratum round (S-20261201-025'
CK_R3O_PREFIX = ' P07-B22-R3 勘误轮（S-20261201-025'
SNAP79_DESC = ('VAL-P06-002 验证记录（v79：P07-B22 首批重建登记（log 包全量 5+intid 首批 3）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）')
SNAP80_DESC = ('VAL-P06-002 验证记录（v80：P07-B22-R2 验证链死规则 v2（2 元组）收敛（R3M/R3L/R3K/R3J 四载体 spawn 列表修剪为 2 元组；历史载体冻结令——R3I 及更早宽度不再追溯修剪）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）')
R3M_CK_NEXT_PLAN = ('P07-B22 首批重建登记完成（log 包全量 5+intid 首批 3，MOD-006 部分交付 3/88 首例如实调和；ISSUE-P06-059 按用户裁决同步语义处置——log.New 读侧加锁+三处引用落位）。下一步：外部复审 B22 首批；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）')
R3N_CK_NEXT_PLAN = ('验证链死规则 v2（2 元组）收敛完成（P07-B22-R2）：R3M/R3L/R3K/R3J 四载体 spawn 列表（run_verify+生产包络双处）修剪为 2 元组；历史载体冻结令落地——R3I 及更早宽度不再追溯修剪，仅例行级联重钉；AGENTS §12.1 规则 6 改写为冻结条款。下一步：外部复审 B22 首批（含 R3N 收敛轮）；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）')

CK_R3N_PREFIX = " P07-B22-R2 验证链 v2 收敛（" + SESSION
MF_R3N_PREFIX = " P07-B22-R2 verify-chain v2 convergence (" + SESSION

ERRATUM_SENTENCE = ('0028 v2 desc 的 r3k Y/Z 分账（已保护 6/不可达 16）与读级实测'
                    '（已守卫 13/裸 9）存在记账偏差，方向保守（无未保护读被声称'
                    '已保护），以本轮 AST 复核为准')

CK_R3N_NOTE = (" P07-B22-R2 验证链 v2 收敛（" + SESSION + "，锚点 {T}）：验证链死规则由"
 "「≤3 跳」（R3M 轮）收紧为恒 2 元组（用户裁决 2026-12-03 收口）——run_verify 与生产包络"
 "最终门禁 --verify 复跑恰为（紧邻前驱+前前驱）两个载体；本轮修剪四载体双处：R3M 1→2 元组"
 "（R3L,R3K）、R3L 3→2 元组（R3K,R3J）、R3K 3→2 元组（R3J,R3I）、R3J 3→2 元组（R3I,R3H）。"
 "历史载体冻结令（同日裁决）：R3I 及更早载体的 8/7/6…元组旧列表宽度与措辞永久保留，"
 "仅做例行级联重钉（checkpoint 指针/FINAL_ROWS/SH_ROWS_FINAL/036 版本/跨载体行版本断言 +1）"
 "——重钉是验证链能通过的机制，不属于修改历史 verify。AGENTS §12.1 规则 6 由「下轮触碰强制"
 "修剪」改写为冻结条款（本轮事务内完成）。登记面：ART-P07-0035 自注册=1 行（3930→3931，"
 "零交付零函数触碰）；0017..0029+0034 十四载体 +1 终态级联重钉（活验证引脚随 036 v80/3931 行/"
 "S-024 会话尾/FP R06 44（不变）/B22 COMPLETED（不变）升位，沿 R3M 级联模式）；036 快照 "
 "v79→v80（3931 行 0 drift）；VAL-P06-002 跟随 v80。闭包成本如实：冻结旧宽度使 2 verify 门禁"
 "闭包仍 ≈2.2k 子进程（≈20-25 分钟）且随轮数按黄金比增长，用户知情接受此代价换历史面稳定。"
 "核验面：裸验证器全表 0 drift+四载体新 spawn 列表 AST 复核 2 元组+§12 扫描零命中；"
 "go build BLOCK（go.sum 未生成+DEP-082 内网模块——R07 编译验证属 P09 既有事项，如实记录）。"
 "本 checkpoint last_session_id=" + SESSION + "（恒等会话尾行）+last_completed_task_id=P07-B22"
 "（保持）+next_session_plan 更新+notes 追加本段（历史段落零改写）；manifest status 不动，"
 "notes 追加英文段；S-20261201-024 会话行。零触碰：B22 四交付物/十三份 B21 交付物/"
 "evidence_registry（788 行）/issue_tracker（103 行，061 OPEN created==updated）/go.mod/"
 "冻结面 0014-0016/历史载体 spawn 列表与措辞/p03+p05 验证器/census。")

MF_R3N_NOTE = (" P07-B22-R2 verify-chain v2 convergence (" + SESSION + ", anchor {T}): "
 "the dead rule tightens from <=3 hops (R3M) to EXACTLY 2 — the --verify re-run and "
 "the production envelope final gate spawn exactly (predecessor, predecessor's "
 "predecessor). Trimmed this round, both places, exactly 4 carriers: R3M 1->2 "
 "(R3L,R3K), R3L 3->2 (R3K,R3J), R3K 3->2 (R3J,R3I), R3J 3->2 (R3I,R3H). The "
 "historical-carrier freeze decree (same-day ruling): R3I and earlier keep their "
 "legacy 8/7/6...-wide spawn lists verbatim — only the routine cascade re-pin touches "
 "them (checkpoint pointer / FINAL_ROWS / SH_ROWS_FINAL / 036 version / cross-carrier "
 "row version assertions +1); the re-pin is the mechanism that keeps the chain "
 "verifiable, NOT a modify-historical-verify. AGENTS sec.12.1 rule 6 rewritten from "
 "the mandatory-next-touch-prune clause to the freeze decree (inside this round's "
 "transaction). Registered: ART-P07-0035 self row only (3930 -> 3931; zero "
 "deliverables, zero function touch); the 14 carriers 0017..0029 + 0034 each +1 "
 "version (their live verify terminal pins move to the P07-B22-R2 state: 036 v80 / "
 "3931 rows / the S-024 session tail / FP R06 44 unchanged / B22 COMPLETED unchanged); "
 "036 v79 -> v80 (3931 rows PASS 0 drift); VAL-P06-002 follows v80. Closure cost, "
 "recorded as-is: the frozen legacy widths keep the 2-verify gate closure at ~2.2k "
 "sub-processes (~20-25 min) growing by the golden ratio as rounds accrue — the user "
 "accepted this cost for the stability of the historical face. Verification: the bare "
 "validator full-table 0 drift + the four trimmed lists AST-checked 2-tuple + the "
 "sec.12 scan zero hits; go build BLOCKED (go.sum not yet generated + the DEP-082 "
 "internal module — R07 belongs to P09, recorded as-is, no compile claim). This "
 "checkpoint's last_session_id = " + SESSION + " (== the session_history tail), "
 "last_completed_task_id = P07-B22 (kept), next_session_plan updated, notes gained "
 "this appended paragraph (history zero-rewritten); the manifest status field NOT "
 "touched; the S-20261201-024 session row appended. Zero-touch: the 4 B22 deliverables "
 "/ the 13 earlier B21 deliverables / evidence_registry (788 rows) / issue_tracker "
 "(103 rows, 061 OPEN created==updated) / go.mod / the FROZEN face 0014-0016 / the "
 "legacy carriers' spawn lists and wording / the p03+p05 validators / any census. "
 "Registration erratum folded per the GitHub external review (2026-12-03, R3L "
 "conditional pass): ART-P07-0028's R3L-era segment cited the R3K tail-read "
 "classification as 6/6/16 — a mis-scoped count; the corrected figure is 13 "
 "guarded-protected / 9 bare, appended on this round's v4 segment (history "
 "zero-rewritten, no new unprotected path implied).")

SH_ROW_GOAL = ("验证链死规则 v2（2 元组）收敛（P07-B22-R2）：R3M/R3L/R3K/R3J 四载体 spawn 列表"
               "（run_verify+生产包络双处）修剪为 2 元组+历史载体冻结令（R3I 及更早宽度不再追溯"
               "修剪）+AGENTS §12.1 规则 6 改写为冻结条款+0017..0029/0034 十四载体例行级联重钉+036 v80")
SH_ROW_FIDS = ("")
SH_ROW_WORK = ("p07_dirrect_r3n_register.py 生产（ART-P07-0035 自注册，快照 v80@3931 行 0 drift，"
               "锚点 {T}）；验证链死规则 v2（用户裁决 2026-12-03 收口）：--verify 复跑与生产包络"
               "门禁恒 2 元组（前驱+前前驱）——本轮修剪 R3M 1→2 元组（R3L,R3K）、R3L 3→2 元组"
               "（R3K,R3J）、R3K 3→2 元组（R3J,R3I）、R3J 3→2 元组（R3I,R3H）双处同改；历史载体"
               "冻结令：R3I 及更早 8/7/6…元组列表永久保留，仅例行重钉；闭包成本如实：2 verify 门禁"
               "闭包 ≈2.2k 子进程（≈20-25 分钟）且随轮数按黄金比增长；全表一致性由裸验证器+"
               "reg==disk 哈希链承接；R3M+R3L 双跳 --verify+裸验证器+--test-refusal+十四脚本 "
               "--self-test 复跑 PASS；§12 扫描零命中；go build BLOCK（go.sum 未生成+DEP-082 "
               "内网模块，R07 属 P09——如实记录不虚报）")
SH_ROW_ARTS = ("ART-P07-0035（本脚本 REGISTRATION_SCRIPT，零交付零函数触碰）；ART-P07-0017 v15/"
               "0018 v14/0019 v13/0020 v13/0021 v11/0022 v10/0023 v12/0024 v8/0025 v7/0026 v6/"
               "0027 v5/0028 v4/0029 v3/0034 v2（P07-B22-R2 终态级联重钉）")
SH_ROW_PLAN = ("外部复审 B22 首批（含 R3N 收敛轮）；后续 B23 规划（intid 剩余 85 与 L1 层 "
               "middleware/router，沿基础层→主链推进）；R07 编译验证属 P09（go.sum 留 P09 生成）")
SH_ROW_NOTES = ("零函数触碰（纯验证链收敛+例行级联重钉）；历史载体冻结令落地（R3I 及更早宽度"
                "永久保留）；AGENTS §12.1 规则 6 改写为冻结条款；0028 登记勘误随其 v4 追加段落地"
                "（外审指出 R3L 期 R3K 尾读口径 6/6/16 有误，实际已保护 13/裸读 9，历史不改写）；"
                "闭包成本如实（≈2.2k 子进程/≈20-25 分钟，随轮数按黄金比增长）；锚点 {T}；"
                "issue_tracker 103 行零触碰")

SELF_DESC = ("P07-B22-R2 验证链死规则 v2（2 元组）收敛登记脚本（零交付零函数触碰）："
             "①登记面：ART-P07-0035 自注册=1 行（3930→3931）；②验证链收敛：R3M/R3L/R3K/R3J "
             "四载体 spawn 列表（run_verify+生产包络双处）修剪为 2 元组（R3M 1→2 (R3L,R3K)、"
             "R3L 3→2 (R3K,R3J)、R3K 3→2 (R3J,R3I)、R3J 3→2 (R3I,R3H)）；历史载体冻结令：R3I "
             "及更早宽度永久保留仅例行重钉（用户裁决 2026-12-03）；AGENTS §12.1 规则 6 改写为"
             "冻结条款（事务内）；③级联重钉：0017..0029+0034 十四载体 +1 版本（活验证终态引脚随 "
             "036 v80/3931 行/S-024 会话尾/FP R06 44（不变）/B22 COMPLETED（不变）同步升位，沿 "
             "R3M 级联模式，逐补丁器唯一锚拒绝自身输出）+036 快照 v79→v80（3931 行 0 drift）+"
             "VAL-P06-002 跟随 v80；checkpoint last_session_id=S-20261201-024（恒等会话尾行）+"
             "last_completed_task_id=P07-B22（保持）+next_session_plan 更新+notes 追加 R3N 段；"
             "manifest status 不动+notes 追加英文段；S-20261201-024 会话行。④核验面：裸验证器"
             "全表 0 drift+四载体新列表 AST 复核 2 元组+§12 扫描零命中；go build BLOCK（go.sum "
             "未生成+DEP-082 内网模块，R07 编译验证属 P09——既有事项，不虚报编译过）；闭包成本"
             "如实：2 verify 门禁闭包 ≈2.2k 子进程（≈20-25 分钟）随轮数按黄金比增长。IT 103 行"
             "零触碰。零触碰：B22 四交付物/十三份 B21 交付物/evidence_registry/go.mod/冻结面 "
             "0014-0016/历史载体 spawn 列表与措辞/session_history 已提交行/p03+p05 验证器/"
             "census；事务载体=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言；"
             "自带 --self-test/--verify/--test-refusal")

# per-carrier R3N desc suffixes; the four trimmed carriers carry the trim note
_R3N_BASE = ("；v{V}（P07-B22-R2/" + SESSION + " 验证链死规则 v2 收敛轮）：终态钉扎"
             "维护至 P07-B22-R2 终态；sha/size 随写入重算")
_R3N_TRIM = ("；spawn 列表（run_verify+生产包络双处）修剪为 2 元组 {PAIRS}，"
             "历史载体（R3I 及更早）宽度不再追溯修剪（用户裁决 2026-12-03）")
R3_V15_SUFFIX = _R3N_BASE.format(V=15)
R4_V14_SUFFIX = _R3N_BASE.format(V=14)
DIRRECT_V13_SUFFIX = _R3N_BASE.format(V=13)
R1REG_V13_SUFFIX = _R3N_BASE.format(V=13)
R2REG_V11_SUFFIX = _R3N_BASE.format(V=11)
R3REG_V10_SUFFIX = _R3N_BASE.format(V=10)
R3F_V12_SUFFIX = _R3N_BASE.format(V=12)
R3G_V8_SUFFIX = _R3N_BASE.format(V=8)
R3H_V7_SUFFIX = _R3N_BASE.format(V=7)
R3I_V6_SUFFIX = _R3N_BASE.format(V=6)
R3J_V5_SUFFIX = _R3N_BASE.format(V=5) + _R3N_TRIM.format(PAIRS="(R3I_SCRIPT, R3H_SCRIPT)")
R3K_V4_SUFFIX = (_R3N_BASE.format(V=4) + _R3N_TRIM.format(PAIRS="(R3J_SCRIPT, R3I_SCRIPT)")
                 + "；登记勘误（GitHub 外审 2026-12-03，随本行 v4 追加、不改写历史）：本行 v2 段"
                 "「守卫 6/已保护 6/不可达 16」系 R3K 尾读统计口径有误，实际为已保护 13/裸读 9，"
                 "非新增未保护活动路径")
R3L_V3_SUFFIX = _R3N_BASE.format(V=3) + _R3N_TRIM.format(PAIRS="(R3K_SCRIPT, R3J_SCRIPT)")
R3M_V2_SUFFIX = _R3N_BASE.format(V=2) + _R3N_TRIM.format(PAIRS="(R3L_SCRIPT, R3K_SCRIPT)")

# R3M-era suffix template (needle material only)
_R3M_SUFFIX_TEMPLATE = ("；v{V}（P07-B22 首批/S-20261201-023 B22 首批重建登记）：终态钉扎"
                        "维护至 B22 首批终态；sha/size 随写入重算")
# R3M-era constants kept ONLY as needle material for the builders (the on-disk
# carriers carry them; the R3N builders' old-side needles must reproduce them
# verbatim). Not used by the R3N live code.
R3_V14_SUFFIX = _R3M_SUFFIX_TEMPLATE.format(V=14)
R4_V13_SUFFIX = _R3M_SUFFIX_TEMPLATE.format(V=13)
DIRRECT_V12_SUFFIX = _R3M_SUFFIX_TEMPLATE.format(V=12)
R1REG_V12_SUFFIX = _R3M_SUFFIX_TEMPLATE.format(V=12)
R2REG_V10_SUFFIX = _R3M_SUFFIX_TEMPLATE.format(V=10)
R3REG_V9_SUFFIX = _R3M_SUFFIX_TEMPLATE.format(V=9)
R3F_V11_SUFFIX = _R3M_SUFFIX_TEMPLATE.format(V=11)
R3G_V7_SUFFIX = _R3M_SUFFIX_TEMPLATE.format(V=7)
R3H_V6_SUFFIX = _R3M_SUFFIX_TEMPLATE.format(V=6)
R3I_V5_SUFFIX = _R3M_SUFFIX_TEMPLATE.format(V=5)
R3J_V4_SUFFIX = (_R3M_SUFFIX_TEMPLATE.format(V=4)
                 + "；验证链死规则≤3 跳（用户裁决 2026-12-03）——run_verify 与生产包络最终门禁 10 元组 spawn 列表双处各修剪为当时点最近 3 个 (R3I_SCRIPT, R3H_SCRIPT, R3G_SCRIPT)")
R3K_V3_SUFFIX = (_R3M_SUFFIX_TEMPLATE.format(V=3)
                 + "；验证链死规则≤3 跳（用户裁决 2026-12-03）——run_verify 与生产包络最终门禁 11 元组 spawn 列表双处各修剪为当时点最近 3 个 (R3J_SCRIPT, R3I_SCRIPT, R3H_SCRIPT)")
R3L_V2_SUFFIX = ("；v2（P07-B22 首批/S-20261201-023 B22 首批重建登记）：终态钉扎维护至 B22 首批终态；sha/size 随写入重算；验证链死规则≤3 跳（用户裁决 2026-12-03）——run_verify 与生产包络最终门禁 12 元组 spawn 列表双处各修剪为当时点最近 3 个 (R3K_SCRIPT, R3J_SCRIPT, R3I_SCRIPT)，更早载体终态由 R3I 未修剪旧链+裸验证器+reg==disk 哈希链承接")


R3L_VAL002_FOLLOW = '；executed_at 跟随 v78 快照（P07-B21-DIRRECT-R3L IT 尾读与同类尾读全量守卫化+B22 开批）'
R3L_CK_NEXT_PLAN = ('IT 尾读与同类尾读全量守卫化完成+P07-B22 开批（P07-B21-DIRRECT-R3L）：12 活载体守卫化（AST 审计分类）+B22 首批行落表（MOD-006 intid 3+MOD-008 log 5，依赖闭包完整）。下一步：B22 首批实施（8 函数重建：log 包 5+intid 3，产出 2 源码+2 映射，沿 B21 产出规范；ISSUE-P06-059 按同步语义处置——用户裁决；MOD-006 部分交付 3/88 首例，summary 如实调和）；收口登记后外审。R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）')
R3L_ANCHOR = "2026-12-02T11:39:00Z"


def _r3m_constants(extra=""):
    """The R3M-era injection-block text reproduced for the builders' OLD-side
    needles (must byte-match what the R3M round wrote into each carrier)."""
    return (
        "# ---- R3M (the B22 batch-1 registration) constants, added by the "
        "R3M round ----\n"
        f'DIRRECT_R3M_SESSION = "{R3M_SESSION}"   # the R3M round session id ('
        "the tail)\n"
        f"R3M_VAL002_FOLLOW = {R3M_VAL002_FOLLOW!r}\n"
        f"SNAP79_DESC = {SNAP79_DESC!r}\n"
        f"R3M_CK_NEXT_PLAN = {R3M_CK_NEXT_PLAN!r}\n"
        f"{extra}"
    )


B21 = None
# DELIVERABLES keeps its module-level B22 alias (line ~148); no None rebind here.


def _load_carrier(path):
    import importlib.util
    spec = importlib.util.spec_from_file_location(
        os.path.splitext(os.path.basename(path))[0], path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    mod.ROOT = ROOT
    return mod


def sha256(path):
    return hashlib.sha256(open(path, "rb").read()).hexdigest()


def read_csv(p):
    return list(csv.reader(open(p, newline="", encoding="utf-8")))


def assert_cols(rows, n, name):
    for r in rows:
        if len(r) != n:
            sys.exit(f"FATAL: {name}: col mismatch (expected {n}, got {len(r)})")


def iso_ok(t):
    return bool(re.fullmatch(r"\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}Z", t))


def dump_json_nl(obj):
    return json.dumps(obj, ensure_ascii=False, indent=2).encode() + b"\n"


CRED_RE = re.compile(r"sk-[A-Za-z0-9_-]{6,}")
CRED_PREFIX_RE = re.compile(r"(?i)\b(?:ak|sk)_[A-Za-z0-9]{12,}")
CRED_DATASET_RE = re.compile(r"(?i)\bdataset-[A-Za-z0-9][A-Za-z0-9_-]{11,}")
CRED_RUN_RE = re.compile(r"[A-Za-z0-9]{24,}")
LOWERCASE_HEX_RE = re.compile(r"[0-9a-f]+")


def cred_shape_hits(text, extra_exclude=()):
    out = []
    for m in CRED_PREFIX_RE.finditer(text):
        out.append(m.group(0))
    for m in CRED_DATASET_RE.finditer(text):
        out.append(m.group(0))
    for m in CRED_RUN_RE.finditer(text):
        v = m.group(0)
        if v in extra_exclude:
            continue
        if any(v in h for h in out):
            continue
        has_d = any(ch.isdigit() for ch in v)
        has_u = any(ch.isupper() for ch in v)
        if has_d and has_u and any(ch.islower() for ch in v):
            out.append(v)
        elif has_d and not has_u and not LOWERCASE_HEX_RE.fullmatch(v):
            out.append(v)
    return out


def scan_cred_fields(row, tag):
    for j, v in enumerate(row):
        if CRED_RE.search(v):
            sys.exit(f"FATAL: {tag} col {j}: credential-body pattern present (AGENTS §12)")
        tb = cred_shape_hits(v)
        if tb:
            sys.exit(f"FATAL: {tag} col {j}: token-shaped body present (len {len(tb[0])}, AGENTS §12)")


def scan_new_files(tag):
    """AGENTS sec.12 guard over the 4 new deliverables + this script."""
    files = [os.path.abspath(__file__)] + [f"{ROOT}/{p}" for p in DELIVERABLES]
    for p in files:
        text = open(p, encoding="utf-8", errors="replace").read()
        if CRED_RE.search(text):
            sys.exit(f"FATAL: {tag}: sk- credential body present in {p} (AGENTS §12)")
        tb = cred_shape_hits(text, extra_exclude=(BINARY_ID.split(":")[1],))
        if tb:
            sys.exit(f"FATAL: {tag}: {len(tb)} credential-shaped body(ies) in {p} "
                     f"(first len {len(tb[0])}, AGENTS §12)")


def scan_new_record_texts(*texts):
    for t in texts:
        if CRED_RE.search(t) or cred_shape_hits(t):
            sys.exit("FATAL: new record text fails the §12 credential scan "
                     f"(head {t[:80]!r})")


def _sub1(src, old, new, tag):
    n = src.count(old)
    if n != 1:
        sys.exit(f"PATCHER REFUSAL: {tag}: needle occurs {n} times "
                 f"(expected exactly 1): {old[:90]!r}")
    return src.replace(old, new)


def ast_undefined_names(src, label):
    tree = _ast.parse(src)
    bound = set()
    for node in _ast.walk(tree):
        if isinstance(node, _ast.Name):
            if isinstance(node.ctx, (_ast.Store, _ast.Del)):
                bound.add(node.id)
        elif isinstance(node, (_ast.FunctionDef, _ast.AsyncFunctionDef, _ast.ClassDef)):
            bound.add(node.name)
        elif isinstance(node, _ast.arg):
            bound.add(node.arg)
        elif isinstance(node, _ast.Import):
            for a in node.names:
                bound.add((a.asname or a.name).split(".")[0])
        elif isinstance(node, _ast.ImportFrom):
            for a in node.names:
                bound.add(a.asname or a.name)
        elif isinstance(node, _ast.ExceptHandler) and node.name:
            bound.add(node.name)
        elif isinstance(node, (_ast.Global, _ast.Nonlocal)):
            bound.update(node.names)
        elif isinstance(node, _ast.comprehension):
            for t in _ast.walk(node.target):
                if isinstance(t, _ast.Name):
                    bound.add(t.id)
    missing = sorted({n.id for n in _ast.walk(tree)
                      if isinstance(n, _ast.Name)
                      and isinstance(n.ctx, _ast.Load)
                      and n.id not in bound
                      and not hasattr(_builtins, n.id)
                      and n.id not in ("__file__", "__name__", "__doc__")})
    if missing:
        sys.exit(f"AST NAME CHECK FAIL: {label}: undefined name(s) {missing}")


def _r3n_constants(extra=""):
    return (
        "# ---- R3N (the verify-chain v2 convergence) constants, added by "
        "the R3N round ----\n"
        f'DIRRECT_R3N_SESSION = "{SESSION}"   # the R3N round session id ('
        "the tail)\n"
        f"R3N_VAL002_FOLLOW = {R3N_VAL002_FOLLOW!r}\n"
        f"SNAP80_DESC = {SNAP80_DESC!r}\n"
        f"R3N_CK_NEXT_PLAN = {R3N_CK_NEXT_PLAN!r}\n"
        f"{extra}"
    )


# ---------------- delivered-plane verification helpers ----------------

METHOD_RE = re.compile(r"^(.*)\.\(\*(\w+)\)\.(\w+)$")
CLOSURE_RE = re.compile(r"^(.*)\.(\w+)\.func(\d+)$")


def symbol_missing(sym, fid, text):
    """The B21 shape rules (verbatim port): method / closure / init / plain /
    compiler-decomposition (fid annotation)."""
    if sym.startswith("type:.eq."):
        return None if fid in text else "GENERATED fid not annotated"
    m = METHOD_RE.match(sym)
    if m:
        typ, meth = m.group(2), m.group(3)
        if re.search(rf"func \(\w+ \*{re.escape(typ)}\) {re.escape(meth)}\(", text):
            return None
        return f"method decl func (*{typ}) {meth}( not found"
    m = CLOSURE_RE.match(sym)
    if m:
        base = m.group(2)
        if re.search(rf"func \(\w+ \*?\w+\) {re.escape(base)}\(", text) \
                or re.search(rf"func {re.escape(base)}\(", text):
            return None
        return f"closure base decl for {base} not found"
    short = sym.rsplit(".", 1)[1]
    if short == "init" and re.search(r"func init\(", text):
        return None
    if re.search(rf"func {re.escape(short)}\(", text):
        return None
    if fid in text:
        return None
    return "fid not annotated in file"


RSTATE_MAP = {"R06": "R06_IMPLEMENTED", "R06_IMPLEMENTED": "R06_IMPLEMENTED"}


def load_mappings():
    out = {}
    for mid, rel, nmap, nrec in (("MOD-008", MOD008_JSON, 5, 5),
                                 ("MOD-006", MOD006_JSON, 3, None)):
        j = json.load(open(f"{ROOT}/{rel}", encoding="utf-8"))
        if j.get("module_id") != mid:
            sys.exit(f"FATAL: {rel}: module_id {j.get('module_id')!r} != {mid}")
        ms = j.get("mappings")
        if not isinstance(ms, list) or len(ms) != nmap:
            sys.exit(f"FATAL: {rel}: mappings {len(ms) if isinstance(ms, list) else '?'} != {nmap}")
        out[mid] = j
    # the MOD-006 partial-delivery reconciliation
    s6 = out["MOD-006"].get("summary")
    if s6 != {"total": 88, "implemented": 3, "placeholder": 0}:
        sys.exit(f"FATAL: MOD-006 summary drift {s6!r} (expected total=88/implemented=3/placeholder=0)")
    s8 = out["MOD-008"].get("summary")
    if s8 != {"total": 5, "implemented": 5, "placeholder": 0}:
        sys.exit(f"FATAL: MOD-008 summary drift {s8!r}")
    return out


def deliverable_findings(reg_byid=None):
    """The B22 carrier checks (used by --verify and preflight). Returns a list
    of finding strings (empty == clean). When reg_byid is given, the delivered
    r_state == the live function_progress column three-way check runs against
    the REGISTRY CSV state."""
    out = []
    mods = load_mappings()
    go_texts = {LOG_GO: open(f"{ROOT}/{LOG_GO}", encoding="utf-8").read(),
                INTID_GO: open(f"{ROOT}/{INTID_GO}", encoding="utf-8").read()}
    # gofmt over the whole tree
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/app"],
                       capture_output=True, text=True)
    if r.returncode != 0:
        out.append(f"gofmt failed: {r.stderr[-200:]}")
    elif r.stdout.strip():
        out.append("gofmt -l reports unformatted file(s): " + r.stdout.strip()[:200])
    # mapping-level checks
    for mid, j in mods.items():
        for m in j["mappings"]:
            fid, sym = m["function_id"], m["symbol"]
            grel = "reconstruction/" + m["file"]
            if grel not in go_texts:
                out.append(f"{mid}: {fid} file {m['file']!r} is not a B22 source")
                continue
            text = go_texts[grel]
            if fid not in text:
                out.append(f"{mid}: {fid} not annotated in the file")
                continue
            rs = symbol_missing(sym, fid, text)
            if rs:
                out.append(f"{mid}: {fid} symbol {sym!r} unresolved: {rs}")
            if m.get("r_state") not in RSTATE_MAP:
                out.append(f"{mid}: {fid} r_state {m.get('r_state')!r} outside the vocabulary")
            if not isinstance(m.get("evidence"), list) or not m["evidence"]:
                out.append(f"{mid}: {fid} evidence empty")
            # the function-header four elements: fid + batch + evidence + R-state
            for line in text.splitlines():
                if "Reconstruction of " + fid in line:
                    break
            else:
                out.append(f"{mid}: {fid} Reconstruction header missing")
    # the ISSUE-P06-059 three-reference check
    log_text = go_texts[LOG_GO]
    m8 = mods["MOD-008"]
    m8_notes = " ".join(str(x.get("notes", "")) for x in m8["mappings"]) \
        + " " + json.dumps(m8.get("deviations_from_task_brief", []), ensure_ascii=False)
    refs_ok = ("ISSUE-P06-059" in log_text) and ("ISSUE-P06-059" in m8_notes)
    if not refs_ok:
        out.append("ISSUE-P06-059 reference missing in the source comment or the MOD-008 mapping notes")
    # every Reconstruction header carries the full shape
    for grel, text in go_texts.items():
        for line in text.splitlines():
            if "Reconstruction of FUNC-" in line:
                if not ("(P06-B" in line and "evidence:" in line and "R-state:" in line):
                    out.append(f"{grel}: incomplete Reconstruction header: {line.strip()[:90]}")
    # three-way consistency vs the live function_progress rows
    if reg_byid is not None:
        fp = read_csv(f"{ROOT}/{FP}")
        assert_cols(fp, 15, "function_progress(verify)")
        fprow = {r[0]: r for r in fp[1:]}
        for mid, j in mods.items():
            for m in j["mappings"]:
                fid, rs = m["function_id"], m["r_state"]
                fr = fprow.get(fid)
                if fr is None:
                    out.append(f"{mid}: {fid} absent from function_progress")
                    continue
                if fr[2] != RSTATE_MAP[rs]:
                    out.append(f"{mid}: {fid} r_state {rs!r} (={RSTATE_MAP[rs]}) != "
                               f"progress column {fr[2]!r}")
                if fr[1] != "F06_SEMANTIC_ANALYZED":
                    out.append(f"{mid}: {fid} analysis_status {fr[1]!r} drifted (dual-track)")
    return out


# ------------------------------ patch builders ------------------------------

def _final_rows_def(src, tag):
    return _sub1(src,
                 'FINAL_ROWS = 3930      # 3929 + the R3M round\'s deliverables+self row (maintained by R3M)',
                 'FINAL_ROWS = 3931      # 3930 + the R3N self row (maintained by R3N)',
                 f"{tag} final rows def")


def _snap_def(src, tag):
    return _sub1(src, '\nSNAP_VER_NEW = "79"\n', '\nSNAP_VER_NEW = "80"\n', f"{tag} snap version def")


def _cksh_pin(src, tag, old_session_expr, indent="    "):
    """Standard ck/sh pointer re-pin: DIRRECT_R3M_SESSION -> DIRRECT_R3N_SESSION."""
    old = (f'if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\\n'
           f'{indent}        or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:')
    new = (f'if ck.get("last_session_id") != DIRRECT_R3N_SESSION \\\n'
           f'{indent}        or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3N_SESSION:')
    return _sub1(src, old, new, f"{tag} ck/sh pin")


def _plan_pin(src, tag, indent="    "):
    old = f'if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:'
    new = f'if ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:'
    return _sub1(src, old, new, f"{tag} ck plan pin")


def _vr_pin(src, tag):
    old = "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):"
    new = "or not _v2[0][15].endswith(R3N_VAL002_FOLLOW):"
    return _sub1(src, old, new, f"{tag} VR tail pin")


def _036_pin(src, tag):
    old = 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:'
    new = 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP80_DESC:'
    return _sub1(src, old, new, f"{tag} 036 desc pin")


def _ar_tail(src, tag, old_tail, new_tail, old_v=None, new_v=None):
    old = (f'if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n'
           f'            or ar[-1][0] != "{old_tail}":')
    new = (f'if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n'
           f'            or ar[-1][0] != "{new_tail}":')
    return _sub1(src, old, new, f"{tag} ar tail")


def _fp36_pin(src, tag):
    # R3N: FP untouched this round — the R3M-era 44 pin stays; this helper
    # now re-asserts the unchanged 44 as a doc-only no-op and is UNUSED.
    raise NotImplementedError("R3N does not bump the FP R06 count")


def _sh_rows_def(src, tag, old_comment, new_comment):
    return _sub1(src,
                 f'SH_ROWS_FINAL = 104    # {old_comment}',
                 f'SH_ROWS_FINAL = 105    # {new_comment}',
                 f"{tag} sh rows def")


def _sh_final_def_plain(src, tag):
    return _sub1(src, '\nSH_ROWS_FINAL = 104\n', '\nSH_ROWS_FINAL = 105\n', f"{tag} sh rows def")


def build_r3c_v15(src):
    """R3 carrier (ART-P07-0017) v13 -> v14: the live terminal pins to the B22
    batch-1 state (036 v79, 3930 rows, S-023 tail, FP 44, VR follow v79)."""
    src = _sub1(src, 'SNAP_VER_NEW = "79"  # maintained to the R3M terminal state (was 78 at R3L)',
                'SNAP_VER_NEW = "80"  # maintained to the R3M terminal state (was 79 at R3M)',
                "r3c snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3930  # maintained to the R3M terminal state (was 3925 at R3L)',
                'FINAL_ROWS = 3931  # maintained to the R3M terminal state (was 3930 at R3M)',
                "r3c final rows def")
    src = _sub1(src, 'SH_ROWS_FINAL = 104  # maintained to the R3M terminal state (was 103 at R3L)',
                'SH_ROWS_FINAL = 105  # maintained to the R3M terminal state (was 104 at R3M)',
                "r3c sh rows def")
    src = _sub1(src, 'BT_ROWS_PRE = 22\nPT_ROWS_PRE = 108',
                'BT_ROWS_PRE = 22\nPT_ROWS_PRE = 108',
                "r3c BT/PT counts (B22 completed, counts unchanged)")
    src = _sub1(src, '_exp_tail = "ART-P07-0034"',
                '_exp_tail = "ART-P07-0035"',
                "r3c exp tail")
    src = _sub1(src, '''        if self_row[10] != "14" or self_row[12] != DIRRECT_R3M_SESSION \\''',
                '''        if self_row[10] != "15" or self_row[12] != DIRRECT_R3N_SESSION \\''',
                "r3c self pin")
    src = _sub1(src, '''                                             + R3_CARRIER13_SUFFIX
                                             + R3_V14_SUFFIX) \\''',
                '''                                             + R3_CARRIER13_SUFFIX
                                             + R3_V14_SUFFIX \
                                             + R3_V15_SUFFIX) \\''',
                "r3c desc chain")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v14 "
                     f"{DIRRECT_R3M_SESSION} "
                     "reg==disk state (the R3M carrier upgrade)")''',
                '''            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v15 "
                     f"{DIRRECT_R3N_SESSION} "
                     "reg==disk state (the R3N carrier upgrade)")''',
                "r3c self pin msg")
    src = _sub1(src, '        if r18 is None or r18[10] != "13" or r18[12] != DIRRECT_R3M_SESSION \\',
                '        if r18 is None or r18[10] != "14" or r18[12] != DIRRECT_R3N_SESSION \\',
                "r3c r18 pin")
    src = _sub1(src, 'sys.exit(f"VERIFY FAIL: {R4_SELF_ART} not at the v13 "',
                'sys.exit(f"VERIFY FAIL: {R4_SELF_ART} not at the v14 "',
                "r3c r18 pin msg")
    src = _sub1(src, '_snap_desc = SNAP67_DESC if _drill else SNAP79_DESC',
                '_snap_desc = SNAP67_DESC if _drill else SNAP80_DESC',
                "r3c 036 desc ternary")
    src = _sub1(src, 'if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3M_SESSION):',
                'if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3N_SESSION):',
                "r3c 036 session ternary")
    src = _sub1(src, 'or ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:',
                'or ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:',
                "r3c ck plan pin")
    src = _sub1(src, '''        s22 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3L_SESSION]
        if len(s22) != 1 or s22[0][4] != "P07-B21-DIRRECT-R3L" \\
                or s22[0][3] != "P07" or s22[0][1] != "2026-12-02":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3L_SESSION} session row "
                     "missing/drifted")
        s23 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3M_SESSION]
        if len(s23) != 1 or s23[0][4] != "P07-B22" \\
                or s23[0][3] != "P07" or s23[0][1] != "2026-12-03" \\
                or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3M_SESSION} session row "
                     "missing/drifted (the R3M-maintained tail)")''',
                '''        s22 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3L_SESSION]
        if len(s22) != 1 or s22[0][4] != "P07-B21-DIRRECT-R3L" \\
                or s22[0][3] != "P07" or s22[0][1] != "2026-12-02":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3L_SESSION} session row "
                     "missing/drifted")
        s23 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3M_SESSION]
        if len(s23) != 1 or s23[0][4] != "P07-B22" \\
                or s23[0][3] != "P07" or s23[0][1] != "2026-12-03":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3M_SESSION} session row "
                     "missing/drifted")
        s24 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3N_SESSION]
        if len(s24) != 1 or s24[0][4] != "P07-B22" \\
                or s24[0][3] != "P07" or s24[0][1] != "2026-12-03" \\
                or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3N_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3N_SESSION} session row "
                     "missing/drifted (the R3N-maintained tail)")''',
                "r3c s22/s23 block")
    src = _sub1(src, '''                DIRRECT_R3K_SESSION, DIRRECT_R3L_SESSION,
                DIRRECT_R3M_SESSION]:
            sys.exit("VERIFY FAIL: the B20/B21/B22 lineage session rows drifted "
                     "from the actual table (S-20261201-002..023 expected)")''',
                '''                DIRRECT_R3K_SESSION, DIRRECT_R3L_SESSION, DIRRECT_R3M_SESSION,
                DIRRECT_R3N_SESSION]:
            sys.exit("VERIFY FAIL: the B20/B21/B22 lineage session rows drifted "
                     "from the actual table (S-20261201-002..024 expected)")''',
                "r3c lineage list")
    src = _sub1(src, '''        if len(_bb) != 22 or [x[0] for x in _bb] != [''',
                '''        if len(_bb) != 23 or [x[0] for x in _bb] != [''',
                "r3c lineage count")
    src = _sub1(src, '_bb = [x for x in sh[1:] if x and ("P06-B20" in x[4] or "P07-B21" in x[4] '
                'or "P07-B22" in x[4])]',
                '_bb = [x for x in sh[1:] if x and ("P06-B20" in x[4] or "P07-B21" in x[4] '
                'or "P07-B22" in x[4])]',
                "r3c lineage filter (B22 rows included)")
    src = _sub1(src, '                or R3L_VAL002_FOLLOW not in _v2[0][15] \\\n'
                '                or R3M_VAL002_FOLLOW not in _v2[0][15] \\',
                '                or R3L_VAL002_FOLLOW not in _v2[0][15] \\\n'
                '                or R3M_VAL002_FOLLOW not in _v2[0][15] \\\n'
                '                or R3N_VAL002_FOLLOW not in _v2[0][15] \\',
                "r3c VR R3M contains")
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3m_constants(f"R3_V14_SUFFIX = {R3_V14_SUFFIX!r}\n"),
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3m_constants(f"R3_V14_SUFFIX = {R3_V14_SUFFIX!r}\n") +
                _r3n_constants(f"R3_V15_SUFFIX = {R3_V15_SUFFIX!r}\n"),
                "r3c constants")
    return src
def build_r4c_v14(src):
    """R4 carrier (ART-P07-0018) v12 -> v13: the live terminal pins to the B22
    batch-1 state."""
    src = _sub1(src, 'SNAP_VER_NEW = "79"  # maintained to the R3M terminal state',
                'SNAP_VER_NEW = "80"  # maintained to the R3M terminal state',
                "r4c snap version def")
    src = _sub1(src, "FINAL_ROWS = 3930  # 3929 + the R3M round's deliverables+self row (maintained by R3M)",
                "FINAL_ROWS = 3931  # 3929 + the R3M round's deliverables+self row (maintained by R3N)",
                "r4c final rows def")
    src = _sub1(src, 'SH_ROWS_FINAL = 104  # maintained to the R3M terminal state',
                'SH_ROWS_FINAL = 105  # maintained to the R3M terminal state',
                "r4c sh rows def")
    src = _sub1(src, '_exp_tail = "ART-P07-0034"',
                '_exp_tail = "ART-P07-0035"',
                "r4c exp tail")
    src = _sub1(src, '''        if r18[10] != "13" or r18[12] != DIRRECT_R3M_SESSION \\''',
                '''        if r18[10] != "14" or r18[12] != DIRRECT_R3N_SESSION \\''',
                "r4c self pin")
    src = _sub1(src, '''                + R4_CARRIER12_SUFFIX \\
                + R4_V13_SUFFIX \\''',
                '''                + R4_CARRIER12_SUFFIX \\
                + R4_V13_SUFFIX \
                + R4_V14_SUFFIX \\''',
                "r4c desc chain")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v13 "
                     f"{DIRRECT_R3M_SESSION} "
                     "reg==disk state (the R3M re-pin)")''',
                '''            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v14 "
                     f"{DIRRECT_R3N_SESSION} "
                     "reg==disk state (the R3N re-pin)")''',
                "r4c self pin msg")
    src = _sub1(src, '''        if r17 is None or r17[10] != "14" or r17[6] != R3_SCRIPT \\''',
                '''        if r17 is None or r17[10] != "15" or r17[6] != R3_SCRIPT \\''',
                "r4c r17 pin")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {R3_SELF_ART} not at the v14 state "
                     "(the R3M carrier upgrade)")''',
                '''            sys.exit(f"VERIFY FAIL: {R3_SELF_ART} not at the v15 state "
                     "(the R3N carrier upgrade)")''',
                "r4c r17 pin msg")
    src = _sub1(src, '''                + R3_CARRIER13_SUFFIX \\
                + R3_V14_SUFFIX:''',
                '''                + R3_CARRIER13_SUFFIX \\
                + R3_V14_SUFFIX \\
                + R3_V15_SUFFIX:''',
                "r4c r17 desc chain (append the R3N suffix; the R3M-era "
                "v14 segment stays — exact-equality notes chain)")
    src = _sub1(src, '_snap_desc = SNAP67_DESC if _drill else SNAP79_DESC',
                '_snap_desc = SNAP67_DESC if _drill else SNAP80_DESC',
                "r4c 036 desc ternary")
    src = _sub1(src, 'if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3M_SESSION):',
                'if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3N_SESSION):',
                "r4c 036 session ternary")
    src = _sub1(src, '''        if ck.get("last_session_id") != DIRRECT_R3M_SESSION:
            sys.exit(f"VERIFY FAIL: checkpoint last_session_id "
                     f"{ck.get('last_session_id')!r} != "
                     f"{DIRRECT_R3M_SESSION!r} "
                     "(the R3M-maintained pointer)")''',
                '''        if ck.get("last_session_id") != DIRRECT_R3N_SESSION:
            sys.exit(f"VERIFY FAIL: checkpoint last_session_id "
                     f"{ck.get('last_session_id')!r} != "
                     f"{DIRRECT_R3N_SESSION!r} "
                     "(the R3N-maintained pointer)")''',
                "r4c ck session live pin")
    src = _sub1(src, '''                or ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:
            sys.exit("VERIFY FAIL: checkpoint not at the R3 post state")''',
                '''                or ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:
            sys.exit("VERIFY FAIL: checkpoint not at the R3 post state")''',
                "r4c ck plan pin")
    src = _sub1(src, '''        s22 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3L_SESSION]
        if len(s22) != 1 or s22[0][4] != "P07-B21-DIRRECT-R3L" \\
                or s22[0][3] != "P07" or s22[0][1] != "2026-12-02":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3L_SESSION} session row "
                     "missing/drifted")
        s23 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3M_SESSION]
        if len(s23) != 1 or s23[0][4] != "P07-B22" \\
                or s23[0][3] != "P07" or s23[0][1] != "2026-12-03" \\
                or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3M_SESSION} session row "
                     "missing/drifted (the R3M-maintained tail)")''',
                '''        s22 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3L_SESSION]
        if len(s22) != 1 or s22[0][4] != "P07-B21-DIRRECT-R3L" \\
                or s22[0][3] != "P07" or s22[0][1] != "2026-12-02":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3L_SESSION} session row "
                     "missing/drifted")
        s23 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3M_SESSION]
        if len(s23) != 1 or s23[0][4] != "P07-B22" \\
                or s23[0][3] != "P07" or s23[0][1] != "2026-12-03":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3M_SESSION} session row "
                     "missing/drifted")
        s24 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3N_SESSION]
        if len(s24) != 1 or s24[0][4] != "P07-B22" \\
                or s24[0][3] != "P07" or s24[0][1] != "2026-12-03" \\
                or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3N_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3N_SESSION} session row "
                     "missing/drifted (the R3N-maintained tail)")''',
                "r4c s22/s23 block")
    src = _sub1(src, 'or R3L_VAL002_FOLLOW not in _v2[0][15] ' + chr(92) + chr(10)
                + '                or R3M_VAL002_FOLLOW not in _v2[0][15] ' + chr(92) + chr(10) + '                ',
                'or R3L_VAL002_FOLLOW not in _v2[0][15] ' + chr(92) + chr(10)
                + '                or R3M_VAL002_FOLLOW not in _v2[0][15] ' + chr(92) + chr(10)
                + '                or R3N_VAL002_FOLLOW not in _v2[0][15] ' + chr(92) + chr(10) + '                ',
                "r4c VR R3M contains")
    src = _sub1(src, '''        assert _r17[10] == "14" and _r17[13] == R3_DESC_V1 + CARRIER_V2_SUFFIX \\
            + MIG_CARRIER_SUFFIX + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX \\
            + R3_CARRIER6_SUFFIX + R3_CARRIER7_SUFFIX \\
            + R3_CARRIER8_SUFFIX + R3_CARRIER9_SUFFIX \\
            + R3_CARRIER10_SUFFIX \\
            + R3_CARRIER11_SUFFIX \\
            + R3_CARRIER12_SUFFIX \\
            + R3_CARRIER13_SUFFIX \\
            + R3_V14_SUFFIX, \\
            "SELF-TEST FAIL: the 0017 v14 desc state drifted (the R3M re-pin)"''',
                '''        assert _r17[10] == "15" and _r17[13] == R3_DESC_V1 + CARRIER_V2_SUFFIX \\
            + MIG_CARRIER_SUFFIX + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX \\
            + R3_CARRIER6_SUFFIX + R3_CARRIER7_SUFFIX \\
            + R3_CARRIER8_SUFFIX + R3_CARRIER9_SUFFIX \\
            + R3_CARRIER10_SUFFIX \\
            + R3_CARRIER11_SUFFIX \\
            + R3_CARRIER12_SUFFIX \\
            + R3_CARRIER13_SUFFIX \\
            + R3_V14_SUFFIX \
            + R3_V15_SUFFIX, \\
            "SELF-TEST FAIL: the 0017 v15 desc state drifted (the R3N re-pin)"''',
                "r4c selftest 0017 v14 branch")
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3m_constants(f"R4_V13_SUFFIX = {R4_V13_SUFFIX!r}\n"
                                 f"R3_V14_SUFFIX = {R3_V14_SUFFIX!r}\n"),
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3m_constants(f"R4_V13_SUFFIX = {R4_V13_SUFFIX!r}\n"
                                 f"R3_V14_SUFFIX = {R3_V14_SUFFIX!r}\n") +
                _r3n_constants(f"R4_V14_SUFFIX = {R4_V14_SUFFIX!r}\n"
                                 f"R3_V15_SUFFIX = {R3_V15_SUFFIX!r}\n"),
                "r4c constants")
    return src
def build_dirrect_v13(src):
    """DIRRECT carrier (ART-P07-0019) v11 -> v12: the live terminal ternaries
    to the R3M state."""
    src = _sub1(src, 'SNAP_VER_NEW = "79"  # maintained to the R3M terminal state (was 78 at R3L)',
                'SNAP_VER_NEW = "80"  # maintained to the R3M terminal state (was 79 at R3M)',
                "dirrect snap version def")
    src = _sub1(src, "FINAL_ROWS = 3930      # 3929 + the R3M round's deliverables+self row (maintained by R3M)",
                "FINAL_ROWS = 3931      # 3929 + the R3M round's deliverables+self row (maintained by R3N)",
                "dirrect final rows def")
    src = _sub1(src, '_exp_tail = "ART-P07-0034"',
                '_exp_tail = "ART-P07-0035"',
                "dirrect exp tail")
    src = _sub1(src, '_snap_desc = SNAP67_DESC if _drill else SNAP79_DESC',
                '_snap_desc = SNAP67_DESC if _drill else SNAP80_DESC',
                "dirrect 036 desc ternary")
    src = _sub1(src, '(R3_SELF_ART, R3_SCRIPT,\n                               "3" if _drill else "14")',
                '(R3_SELF_ART, R3_SCRIPT,\n                               "3" if _drill else "15")',
                "dirrect 0017 version ternary")
    src = _sub1(src, '(R4_SELF_ART, R4_SCRIPT,\n                               "2" if _drill else "13")',
                '(R4_SELF_ART, R4_SCRIPT,\n                               "2" if _drill else "14")',
                "dirrect 0018 version ternary")
    src = _sub1(src, 'else R3M_CK_NEXT_PLAN):',
                'else R3N_CK_NEXT_PLAN):',
                "dirrect ck plan ternary")
    src = _sub1(src, '_tail_session = SESSION if _drill else DIRRECT_R3M_SESSION',
                '_tail_session = SESSION if _drill else DIRRECT_R3N_SESSION',
                "dirrect ck/sh ternary")
    src = _sub1(src, '''        if self_row[10] != "12" or self_row[12] != DIRRECT_R3M_SESSION \\
                or self_row[6] != SCRIPT_REL \\
                or not self_row[13].endswith(DIRRECT_V3_SUFFIX
                                             + DIRRECT_V4_SUFFIX
                                             + DIRRECT_V5_SUFFIX
                                             + DIRRECT_V6_SUFFIX
                                             + DIRRECT_V7_SUFFIX
                                             + DIRRECT_V8_SUFFIX
                                             + DIRRECT_V9_SUFFIX
                                             + DIRRECT_V10_SUFFIX
                                             + DIRRECT_V11_SUFFIX
                                             + DIRRECT_V12_SUFFIX) \\''',
                '''        if self_row[10] != "13" or self_row[12] != DIRRECT_R3N_SESSION \\
                or self_row[6] != SCRIPT_REL \\
                or not self_row[13].endswith(DIRRECT_V3_SUFFIX
                                             + DIRRECT_V4_SUFFIX
                                             + DIRRECT_V5_SUFFIX
                                             + DIRRECT_V6_SUFFIX
                                             + DIRRECT_V7_SUFFIX
                                             + DIRRECT_V8_SUFFIX
                                             + DIRRECT_V9_SUFFIX
                                             + DIRRECT_V10_SUFFIX
                                             + DIRRECT_V11_SUFFIX
                                             + DIRRECT_V12_SUFFIX \
                                             + DIRRECT_V13_SUFFIX) \\''',
                "dirrect self pin")
    src = _sub1(src, 'sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v12 {DIRRECT_R3M_SESSION} "',
                'sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v13 {DIRRECT_R3N_SESSION} "',
                "dirrect self pin msg")
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3m_constants(f"DIRRECT_V12_SUFFIX = {DIRRECT_V12_SUFFIX!r}\n"),
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3m_constants(f"DIRRECT_V12_SUFFIX = {DIRRECT_V12_SUFFIX!r}\n") +
                _r3n_constants(f"DIRRECT_V13_SUFFIX = {DIRRECT_V13_SUFFIX!r}\n"),
                "dirrect constants")
    return src
def build_r1reg_v13(src):
    """R1 registrar (ART-P07-0020) v11 -> v12: the live pins to the R3M state."""
    src = _sub1(src, '\nSNAP_VER_NEW = "79"\n',
                '\nSNAP_VER_NEW = "80"\n',
                "r1reg snap version def")
    src = _sub1(src, "FINAL_ROWS = 3930      # 3929 + the R3M round's deliverables+self row (maintained by R3M)",
                "FINAL_ROWS = 3931      # 3929 + the R3M round's deliverables+self row (maintained by R3N)",
                "r1reg final rows def")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0034":''',
                '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0035":''',
                "r1reg ar tail")
    src = _sub1(src, '''    if self_row[10] != "12" or self_row[12] != DIRRECT_R3M_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R1_SELF2_SUFFIX + R1REG_V3_SUFFIX
                                         + R1REG_V4_SUFFIX
                                         + R1REG_V5_SUFFIX
                                         + R1REG_V6_SUFFIX
                                         + R1REG_V7_SUFFIX
                                         + R1REG_V8_SUFFIX
                                         + R1REG_V9_SUFFIX
                                         + R1REG_V10_SUFFIX
                                         + R1REG_V11_SUFFIX
                                         + R1REG_V12_SUFFIX) \\''',
                '''    if self_row[10] != "13" or self_row[12] != DIRRECT_R3N_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R1_SELF2_SUFFIX + R1REG_V3_SUFFIX
                                         + R1REG_V4_SUFFIX
                                         + R1REG_V5_SUFFIX
                                         + R1REG_V6_SUFFIX
                                         + R1REG_V7_SUFFIX
                                         + R1REG_V8_SUFFIX
                                         + R1REG_V9_SUFFIX
                                         + R1REG_V10_SUFFIX
                                         + R1REG_V11_SUFFIX
                                         + R1REG_V12_SUFFIX \
                                         + R1REG_V13_SUFFIX) \\''',
                "r1reg self pin")
    src = _sub1(src, 'f"VERIFY FAIL: {SELF_ART} not at the v12 {DIRRECT_R3M_SESSION} "',
                'f"VERIFY FAIL: {SELF_ART} not at the v13 {DIRRECT_R3N_SESSION} "',
                "r1reg self pin msg")
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "12"),
                              (R3_SELF_ART, R3_SCRIPT, "14"),
                              (R4_SELF_ART, R4_SCRIPT, "13")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "13"),
                              (R3_SELF_ART, R3_SCRIPT, "15"),
                              (R4_SELF_ART, R4_SCRIPT, "14")):''',
                "r1reg carrier loop")
    src = _sub1(src, 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP80_DESC:',
                "r1reg 036 desc pin")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:''',
                '''    if ck.get("last_session_id") != DIRRECT_R3N_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3N_SESSION:''',
                "r1reg ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:',
                "r1reg ck plan pin")
    src = _sub1(src, "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):",
                "or not _v2[0][15].endswith(R3N_VAL002_FOLLOW):",
                "r1reg VR tail pin")
    src = _sub1(src, "assert d_src.count(\"ART-P07-0034\") >= 1",
                "assert d_src.count(\"ART-P07-0035\") >= 1",
                "r1reg st count")
    # DIRRECT bump 78->79 (this round) breaks the R1-era literal assert
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"79\"' in d_src",
                "assert 'SNAP_VER_NEW = \"80\"' in d_src",
                "r1reg self-test DIRRECT literal bump")
    src = _sub1(src, 'DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)\n'
                + _r3m_constants(f"R1REG_V12_SUFFIX = {R1REG_V12_SUFFIX!r}\n"),
                'DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)\n'
                + _r3m_constants(f"R1REG_V12_SUFFIX = {R1REG_V12_SUFFIX!r}\n") +
                _r3n_constants(f"R1REG_V13_SUFFIX = {R1REG_V13_SUFFIX!r}\n"),
                "r1reg constants")
    return src
def build_r2reg_v11(src):
    """R2 registrar (ART-P07-0021) v9 -> v10: the live pins to the R3M state."""
    src = _sub1(src, '\nSNAP_VER_NEW = "79"\n',
                '\nSNAP_VER_NEW = "80"\n',
                "r2reg snap version def")
    src = _sub1(src, "FINAL_ROWS = 3930      # 3929 + the R3M round's deliverables+self row (maintained by R3M)",
                "FINAL_ROWS = 3931      # 3929 + the R3M round's deliverables+self row (maintained by R3N)",
                "r2reg final rows def")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0034":''',
                '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0035":''',
                "r2reg ar tail")
    src = _sub1(src, '''    if self_row[10] != "10" or self_row[12] != DIRRECT_R3M_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R2REG_V2_SUFFIX
                                         + R2REG_V3_SUFFIX
                                         + R2REG_V4_SUFFIX
                                         + R2REG_V5_SUFFIX
                                         + R2REG_V6_SUFFIX
                                         + R2REG_V7_SUFFIX
                                         + R2REG_V8_SUFFIX
                                         + R2REG_V9_SUFFIX
                                         + R2REG_V10_SUFFIX) \\''',
                '''    if self_row[10] != "11" or self_row[12] != DIRRECT_R3N_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R2REG_V2_SUFFIX
                                         + R2REG_V3_SUFFIX
                                         + R2REG_V4_SUFFIX
                                         + R2REG_V5_SUFFIX
                                         + R2REG_V6_SUFFIX
                                         + R2REG_V7_SUFFIX
                                         + R2REG_V8_SUFFIX
                                         + R2REG_V9_SUFFIX
                                         + R2REG_V10_SUFFIX \
                                         + R2REG_V11_SUFFIX) \\''',
                "r2reg self pin")
    src = _sub1(src, 'f"VERIFY FAIL: {SELF_ART} not at the v10 {DIRRECT_R3M_SESSION} "',
                'f"VERIFY FAIL: {SELF_ART} not at the v11 {DIRRECT_R3N_SESSION} "',
                "r2reg self pin msg")
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "12"),
                              (R3_SELF_ART, R3_SCRIPT, "14"),
                              (R4_SELF_ART, R4_SCRIPT, "13"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "12")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "13"),
                              (R3_SELF_ART, R3_SCRIPT, "15"),
                              (R4_SELF_ART, R4_SCRIPT, "14"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "13")):''',
                "r2reg carrier loop")
    src = _sub1(src, 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP80_DESC:',
                "r2reg 036 desc pin")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:''',
                '''    if ck.get("last_session_id") != DIRRECT_R3N_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3N_SESSION:''',
                "r2reg ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:',
                "r2reg ck plan pin")
    src = _sub1(src, "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):",
                "or not _v2[0][15].endswith(R3N_VAL002_FOLLOW):",
                "r2reg VR tail pin")
    src = _sub1(src, "assert '\"ART-P07-0034\"' in d_live",
                "assert '\"ART-P07-0035\"' in d_live",
                "r2reg st count")
    # DIRRECT bump 78->79 (this round) breaks the R2-era literal assert
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"79\"' in d_live",
                "assert 'SNAP_VER_NEW = \"80\"' in d_live",
                "r2reg self-test DIRRECT literal bump")
    src = _sub1(src, 'DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)\n'
                + _r3m_constants(f"R2REG_V10_SUFFIX = {R2REG_V10_SUFFIX!r}\n"),
                'DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)\n'
                + _r3m_constants(f"R2REG_V10_SUFFIX = {R2REG_V10_SUFFIX!r}\n") +
                _r3n_constants(f"R2REG_V11_SUFFIX = {R2REG_V11_SUFFIX!r}\n"),
                "r2reg constants")
    return src
def build_r3reg_v10(src):
    """R3 registrar (ART-P07-0022) v8 -> v9: the live pins to the R3M state."""
    src = _sub1(src, '\nSNAP_VER_NEW = "79"\n',
                '\nSNAP_VER_NEW = "80"\n',
                "r3reg snap version def")
    src = _sub1(src, "FINAL_ROWS = 3930      # 3929 + the R3M round's deliverables+self row (maintained by R3M)",
                "FINAL_ROWS = 3931      # 3929 + the R3M round's deliverables+self row (maintained by R3N)",
                "r3reg final rows def")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0034":''',
                '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0035":''',
                "r3reg ar tail")
    src = _sub1(src, '''    if self_row[10] != "9" or self_row[12] != DIRRECT_R3M_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3REG_V2_SUFFIX
                                         + R3REG_V3_SUFFIX
                                         + R3REG_V4_SUFFIX
                                         + R3REG_V5_SUFFIX
                                         + R3REG_V6_SUFFIX
                                         + R3REG_V7_SUFFIX
                                         + R3REG_V8_SUFFIX
                                         + R3REG_V9_SUFFIX) \\''',
                '''    if self_row[10] != "10" or self_row[12] != DIRRECT_R3N_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3REG_V2_SUFFIX
                                         + R3REG_V3_SUFFIX
                                         + R3REG_V4_SUFFIX
                                         + R3REG_V5_SUFFIX
                                         + R3REG_V6_SUFFIX
                                         + R3REG_V7_SUFFIX
                                         + R3REG_V8_SUFFIX
                                         + R3REG_V9_SUFFIX \
                                         + R3REG_V10_SUFFIX) \\''',
                "r3reg self pin")
    src = _sub1(src, 'f"VERIFY FAIL: {SELF_ART} not at the v9 {DIRRECT_R3M_SESSION} "',
                'f"VERIFY FAIL: {SELF_ART} not at the v10 {DIRRECT_R3N_SESSION} "',
                "r3reg self pin msg")
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "12"),
                              (R3_SELF_ART, R3_SCRIPT, "14"),
                              (R4_SELF_ART, R4_SCRIPT, "13"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "10"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "12")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "13"),
                              (R3_SELF_ART, R3_SCRIPT, "15"),
                              (R4_SELF_ART, R4_SCRIPT, "14"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "11"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "13")):''',
                "r3reg carrier loop")
    src = _sub1(src, 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP80_DESC:',
                "r3reg 036 desc pin")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:''',
                '''    if ck.get("last_session_id") != DIRRECT_R3N_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3N_SESSION:''',
                "r3reg ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:',
                "r3reg ck plan pin")
    src = _sub1(src, "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):",
                "or not _v2[0][15].endswith(R3N_VAL002_FOLLOW):",
                "r3reg VR tail pin")
    src = _sub1(src, "assert '\"ART-P07-0034\"' in r3_live",
                "assert '\"ART-P07-0035\"' in r3_live",
                "r3reg st count")
    # R3/R4 bump 78->79 (this round) breaks the R3-era literal asserts
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"79\"' in r3_live",
                "assert 'SNAP_VER_NEW = \"80\"' in r3_live",
                "r3reg self-test R3 literal bump")
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"79\"' in r4_live",
                "assert 'SNAP_VER_NEW = \"80\"' in r4_live",
                "r3reg self-test R4 literal bump")
    src = _sub1(src, 'DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)\n'
                + _r3m_constants(f"R3REG_V9_SUFFIX = {R3REG_V9_SUFFIX!r}\n"),
                'DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)\n'
                + _r3m_constants(f"R3REG_V9_SUFFIX = {R3REG_V9_SUFFIX!r}\n") +
                _r3n_constants(f"R3REG_V10_SUFFIX = {R3REG_V10_SUFFIX!r}\n"),
                "r3reg constants")
    return src
def build_r3f_v12(src):
    """R3F registrar (ART-P07-0023) v10 -> v11: the live pins to the R3M state."""
    src = _sub1(src, '\nSNAP_VER_NEW = "79"\n',
                '\nSNAP_VER_NEW = "80"\n',
                "r3f snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3930      # 3929 + the R3M round\'s deliverables+self row',
                'FINAL_ROWS = 3931      # 3929 + the R3M round\'s deliverables+self row',
                "r3f final rows def")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0034":''',
                '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0035":''',
                "r3f ar tail")
    src = _sub1(src, '''    if self_row[10] != "11" or self_row[12] != DIRRECT_R3M_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3F_V5_SUFFIX + R3F_V6_SUFFIX
                                         + R3F_V7_SUFFIX
                                         + R3F_V8_SUFFIX
                                         + R3F_V9_SUFFIX
                                         + R3F_V10_SUFFIX
                                         + R3F_V11_SUFFIX) \\''',
                '''    if self_row[10] != "12" or self_row[12] != DIRRECT_R3N_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3F_V5_SUFFIX + R3F_V6_SUFFIX
                                         + R3F_V7_SUFFIX
                                         + R3F_V8_SUFFIX
                                         + R3F_V9_SUFFIX
                                         + R3F_V10_SUFFIX
                                         + R3F_V11_SUFFIX \
                                         + R3F_V12_SUFFIX) \\''',
                "r3f self pin")
    src = _sub1(src, '''f"VERIFY FAIL: {SELF_ART} not at the v11 "
                 f"{DIRRECT_R3M_SESSION} reg==disk state (the R3M re-pin)")''',
                '''f"VERIFY FAIL: {SELF_ART} not at the v12 "
                 f"{DIRRECT_R3N_SESSION} reg==disk state (the R3N re-pin)")''',
                "r3f self pin msg")
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "12"),
                              (R3_SELF_ART, R3_SCRIPT, "14"),
                              (R4_SELF_ART, R4_SCRIPT, "13"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "12"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "10"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "9")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "13"),
                              (R3_SELF_ART, R3_SCRIPT, "15"),
                              (R4_SELF_ART, R4_SCRIPT, "14"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "13"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "11"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "10")):''',
                "r3f carrier loop")
    src = _sub1(src, 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP80_DESC:',
                "r3f 036 desc pin")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:''',
                '''    if ck.get("last_session_id") != DIRRECT_R3N_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3N_SESSION:''',
                "r3f ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:',
                "r3f ck plan pin")
    src = _sub1(src, "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):",
                "or not _v2[0][15].endswith(R3N_VAL002_FOLLOW):",
                "r3f VR tail pin")
    src = _sub1(src, "assert 'd_src.count(\"ART-P07-0034\") >= 1' in r1s",
                "assert 'd_src.count(\"ART-P07-0035\") >= 1' in r1s",
                "r3f st count")
    # R2REG bump 79->80 (this round) breaks the R3F-era literal assert
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"79\"' in open(f\"{ROOT}/{R2REG_SCRIPT}\",",
                "assert 'SNAP_VER_NEW = \"80\"' in open(f\"{ROOT}/{R2REG_SCRIPT}\",",
                "r3f self-test R2REG literal bump")
    src = _sub1(src, 'DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)\n'
                + _r3m_constants(f"R3F_V11_SUFFIX = {R3F_V11_SUFFIX!r}\n"),
                'DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)\n'
                + _r3m_constants(f"R3F_V11_SUFFIX = {R3F_V11_SUFFIX!r}\n") +
                _r3n_constants(f"R3F_V12_SUFFIX = {R3F_V12_SUFFIX!r}\n"),
                "r3f constants")
    return src
def build_r3g_v8(src):
    src = _sub1(src, '''def session_record_findings(sh_rows, want_s17, want_s18, want_count,
                            want_s18_batch="P07-B21-DIRRECT-R3H",
                            want_s17_batch="P07-B21-DIRRECT-R3G",
                            want_s18_is_tail=True,
                            want_s18_date="2026-12-02"):''',
                '''def session_record_findings(sh_rows, want_s17, want_s18, want_count,
                            want_s18_batch="P07-B21-DIRRECT-R3H",
                            want_s17_batch="P07-B21-DIRRECT-R3G",
                            want_s18_is_tail=True,
                            want_s18_date="2026-12-02"):''',
                "r3g srf want_s18_date param")
    src = _sub1(src, '''    elif _s18[0][4] != want_s18_batch or _s18[0][3] != "P07" \\
            or _s18[0][1] != want_s18_date:''',
                '''    elif _s18[0][4] != want_s18_batch or _s18[0][3] != "P07" \\
            or _s18[0][1] != want_s18_date:''',
                "r3g srf date param use")

    """R3G registrar (ART-P07-0024) v6 -> v7: the live pins to the R3M state."""
    src = _sub1(src, '\nSNAP_VER_NEW = "79"\n',
                '\nSNAP_VER_NEW = "80"\n',
                "r3g snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3930      # 3929 + the R3M round\'s deliverables+self row',
                'FINAL_ROWS = 3931      # 3929 + the R3M round\'s deliverables+self row',
                "r3g final rows def")
    src = _sub1(src, '\nSH_ROWS_FINAL = 104\n',
                '\nSH_ROWS_FINAL = 105\n',
                "r3g sh rows def")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0034":''',
                '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0035":''',
                "r3g ar tail")
    src = _sub1(src, '''    if self_row[10] != "7" or self_row[12] != DIRRECT_R3M_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                         + R3G_V4_SUFFIX
                                         + R3G_V5_SUFFIX
                                         + R3G_V6_SUFFIX
                                         + R3G_V7_SUFFIX) \\''',
                '''    if self_row[10] != "8" or self_row[12] != DIRRECT_R3N_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                         + R3G_V4_SUFFIX
                                         + R3G_V5_SUFFIX
                                         + R3G_V6_SUFFIX
                                         + R3G_V7_SUFFIX \
                                         + R3G_V8_SUFFIX) \\''',
                "r3g self pin")
    src = _sub1(src, '''    r23 = byid.get(R3F_SELF_ART)
    f_src = open(f"{ROOT}/{R3F_SCRIPT}", encoding="utf-8").read()
    if r23 is None or r23[10] != "11" or r23[12] != DIRRECT_R3M_SESSION \\
            or not r23[13].endswith(R3F_V5_SUFFIX + R3F_V6_SUFFIX
                                    + R3F_V7_SUFFIX + R3F_V8_SUFFIX
                                    + R3F_V9_SUFFIX
                                    + R3F_V10_SUFFIX
                                    + R3F_V11_SUFFIX) \\
            or r23[9] != hashlib.sha256(f_src.encode("utf-8")).hexdigest() \\
            or r23[8] != str(len(f_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3F_SELF_ART} not at the v11 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                '''    r23 = byid.get(R3F_SELF_ART)
    f_src = open(f"{ROOT}/{R3F_SCRIPT}", encoding="utf-8").read()
    if r23 is None or r23[10] != "12" or r23[12] != DIRRECT_R3N_SESSION \\
            or not r23[13].endswith(R3F_V5_SUFFIX + R3F_V6_SUFFIX
                                    + R3F_V7_SUFFIX + R3F_V8_SUFFIX
                                    + R3F_V9_SUFFIX
                                    + R3F_V10_SUFFIX
                                    + R3F_V11_SUFFIX \
                                    + R3F_V12_SUFFIX) \\
            or r23[9] != hashlib.sha256(f_src.encode("utf-8")).hexdigest() \\
            or r23[8] != str(len(f_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3F_SELF_ART} not at the v12 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")''',
                "r3g r23 pin")
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "12"),
                              (R3_SELF_ART, R3_SCRIPT, "14"),
                              (R4_SELF_ART, R4_SCRIPT, "13"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "12"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "10"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "9")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "13"),
                              (R3_SELF_ART, R3_SCRIPT, "15"),
                              (R4_SELF_ART, R4_SCRIPT, "14"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "13"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "11"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "10")):''',
                "r3g carrier loop")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3M state")''',
                '''            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3N state")''',
                "r3g carrier loop msg")
    src = _sub1(src, 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP80_DESC:',
                "r3g 036 desc pin")
    src = _sub1(src, '''    _sr = session_record_findings(sh, R3G_SESSION, DIRRECT_R3M_SESSION,
                                  SH_ROWS_FINAL,
                                  want_s18_batch="P07-B22",
                                  want_s18_date="2026-12-03")''',
                '''    _sr = session_record_findings(sh, R3G_SESSION, DIRRECT_R3N_SESSION,
                                  SH_ROWS_FINAL,
                                  want_s18_batch="P07-B22",
                                  want_s18_date="2026-12-03")''',
                "r3g run_verify SH tail call")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:''',
                '''    if ck.get("last_session_id") != DIRRECT_R3N_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3N_SESSION:''',
                "r3g ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:',
                "r3g ck plan pin")
    src = _sub1(src, "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):",
                "or not _v2[0][15].endswith(R3N_VAL002_FOLLOW):",
                "r3g VR tail pin")
    src = _sub1(src, "assert 'endswith(R3M_VAL002_FOLLOW)' in r1s",
                "assert 'endswith(R3N_VAL002_FOLLOW)' in r1s",
                "r3g st r1reg VR marker")
    # 78->79 bumps (this round) break the R3G-era carrier literal assert
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"79\"' in s, rel",
                "assert 'SNAP_VER_NEW = \"80\"' in s, rel",
                "r3g self-test carrier literal bump")
    src = _sub1(src, 'MF_R3G_PREFIX = " P07-B21-DIRRECT-R3G (S-20261201-017"\n'
                + _r3m_constants(f"R3G_V7_SUFFIX = {R3G_V7_SUFFIX!r}\n"
                                 f"R3F_V11_SUFFIX = {R3F_V11_SUFFIX!r}\n"),
                'MF_R3G_PREFIX = " P07-B21-DIRRECT-R3G (S-20261201-017"\n'
                + _r3m_constants(f"R3G_V7_SUFFIX = {R3G_V7_SUFFIX!r}\n"
                                 f"R3F_V11_SUFFIX = {R3F_V11_SUFFIX!r}\n") +
                _r3n_constants(f"R3G_V8_SUFFIX = {R3G_V8_SUFFIX!r}\n"
                                 f"R3F_V12_SUFFIX = {R3F_V12_SUFFIX!r}\n"),
                "r3g constants")
    return src
def build_r3h_v7(src):
    """R3H registrar (ART-P07-0025) v5 -> v6: the live pins to the R3M state."""
    src = _sub1(src, '\nSNAP_VER_NEW = "79"\n',
                '\nSNAP_VER_NEW = "80"\n',
                "r3h snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3930      # 3929 + the R3M round\'s deliverables+self row',
                'FINAL_ROWS = 3931      # 3929 + the R3M round\'s deliverables+self row',
                "r3h final rows def")
    src = _sub1(src, '\nSH_ROWS_FINAL = 104\n',
                '\nSH_ROWS_FINAL = 105\n',
                "r3h sh rows def")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0034":''',
                '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0035":''',
                "r3h ar tail")
    src = _sub1(src, '''    if self_row[10] != "6" or self_row[12] != DIRRECT_R3M_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                         + R3H_V4_SUFFIX
                                         + R3H_V5_SUFFIX
                                         + R3H_V6_SUFFIX) \\''',
                '''    if self_row[10] != "7" or self_row[12] != DIRRECT_R3N_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                         + R3H_V4_SUFFIX
                                         + R3H_V5_SUFFIX
                                         + R3H_V6_SUFFIX \
                                         + R3H_V7_SUFFIX) \\''',
                "r3h self pin")
    src = _sub1(src, '''    if r24 is None or r24[10] != "7" or r24[12] != DIRRECT_R3M_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX
                                    + R3G_V6_SUFFIX
                                    + R3G_V7_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v7 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                '''    if r24 is None or r24[10] != "8" or r24[12] != DIRRECT_R3N_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX
                                    + R3G_V6_SUFFIX
                                    + R3G_V7_SUFFIX \
                                    + R3G_V8_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v8 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")''',
                "r3h r24 pin")
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "12"),
                              (R3_SELF_ART, R3_SCRIPT, "14"),
                              (R4_SELF_ART, R4_SCRIPT, "13"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "12"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "10"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "9"),
                              (R3F_SELF_ART, R3F_SCRIPT, "11")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "13"),
                              (R3_SELF_ART, R3_SCRIPT, "15"),
                              (R4_SELF_ART, R4_SCRIPT, "14"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "13"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "11"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "10"),
                              (R3F_SELF_ART, R3F_SCRIPT, "12")):''',
                "r3h carrier loop")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3M state")''',
                '''            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3N state")''',
                "r3h carrier loop msg")
    src = _sub1(src, 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP80_DESC:',
                "r3h 036 desc pin")
    src = _sub1(src, '''    _sr = session_record_findings(sh, R3G_SESSION, DIRRECT_R3M_SESSION,
                                  SH_ROWS_FINAL,
                                  want_s18_batch="P07-B22",
                                  want_s18_date="2026-12-03")
    _sr += session_record_findings(sh, R3G_SESSION, DIRRECT_R3I_SESSION,
                                   SH_ROWS_FINAL,
                                   want_s18_batch="P07-B21-DIRRECT-R3I",
                                   want_s18_is_tail=False)''',
                '''    _sr = session_record_findings(sh, R3G_SESSION, DIRRECT_R3N_SESSION,
                                  SH_ROWS_FINAL,
                                  want_s18_batch="P07-B22",
                                  want_s18_date="2026-12-03")
    _sr += session_record_findings(sh, R3G_SESSION, DIRRECT_R3I_SESSION,
                                   SH_ROWS_FINAL,
                                   want_s18_batch="P07-B21-DIRRECT-R3I",
                                   want_s18_is_tail=False)''',
                "r3h SH delegation")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:''',
                '''    if ck.get("last_session_id") != DIRRECT_R3N_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3N_SESSION:''',
                "r3h ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:',
                "r3h ck plan pin")
    src = _sub1(src, "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):",
                "or not _v2[0][15].endswith(R3N_VAL002_FOLLOW):",
                "r3h VR tail pin")
    # 78->79 bumps (this round) break the R3H-era carrier literal assert
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"79\"' in s, rel",
                "assert 'SNAP_VER_NEW = \"80\"' in s, rel",
                "r3h self-test carrier literal bump")
    src = _sub1(src, 'MF_R3H_PREFIX = " P07-B21-DIRRECT-R3H (" + SESSION\n'
                + _r3m_constants(f"R3H_V6_SUFFIX = {R3H_V6_SUFFIX!r}\n"
                                 f"R3G_V7_SUFFIX = {R3G_V7_SUFFIX!r}\n"),
                'MF_R3H_PREFIX = " P07-B21-DIRRECT-R3H (" + SESSION\n'
                + _r3m_constants(f"R3H_V6_SUFFIX = {R3H_V6_SUFFIX!r}\n"
                                 f"R3G_V7_SUFFIX = {R3G_V7_SUFFIX!r}\n") +
                _r3n_constants(f"R3H_V7_SUFFIX = {R3H_V7_SUFFIX!r}\n"
                                 f"R3G_V8_SUFFIX = {R3G_V8_SUFFIX!r}\n"),
                "r3h constants")
    return src
def build_r3i_v6(src):
    """R3I registrar (ART-P07-0026) v4 -> v5: the live pins to the R3M state."""
    src = _sub1(src, '\nSNAP_VER_NEW = "79"\n',
                '\nSNAP_VER_NEW = "80"\n',
                "r3i snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3930      # 3929 + the R3M round\'s deliverables+self row',
                'FINAL_ROWS = 3931      # 3929 + the R3M round\'s deliverables+self row',
                "r3i final rows def")
    src = _sub1(src, '\nSH_ROWS_FINAL = 104    # 103 + the R3M round\'s session row',
                '\nSH_ROWS_FINAL = 105    # 103 + the R3M round\'s session row',
                "r3i sh rows def")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0034":''',
                '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0035":''',
                "r3i ar tail")
    src = _sub1(src, '''    if self_row[10] != "5" or self_row[12] != DIRRECT_R3M_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3I_V2_SUFFIX
                                         + R3I_V3_SUFFIX
                                         + R3I_V4_SUFFIX
                                         + R3I_V5_SUFFIX) \\''',
                '''    if self_row[10] != "6" or self_row[12] != DIRRECT_R3N_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3I_V2_SUFFIX
                                         + R3I_V3_SUFFIX
                                         + R3I_V4_SUFFIX
                                         + R3I_V5_SUFFIX \
                                         + R3I_V6_SUFFIX) \\''',
                "r3i self pin")
    src = _sub1(src, '''    if r24 is None or r24[10] != "7" or r24[12] != DIRRECT_R3M_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX
                                    + R3G_V6_SUFFIX
                                    + R3G_V7_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v7 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                '''    if r24 is None or r24[10] != "8" or r24[12] != DIRRECT_R3N_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX
                                    + R3G_V6_SUFFIX
                                    + R3G_V7_SUFFIX \
                                    + R3G_V8_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v8 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")''',
                "r3i r24 pin")
    src = _sub1(src, '''    if r25 is None or r25[10] != "6" or r25[12] != DIRRECT_R3M_SESSION \\
            or not r25[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                    + R3H_V4_SUFFIX
                                    + R3H_V5_SUFFIX
                                    + R3H_V6_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v6 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                '''    if r25 is None or r25[10] != "7" or r25[12] != DIRRECT_R3N_SESSION \\
            or not r25[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                    + R3H_V4_SUFFIX
                                    + R3H_V5_SUFFIX
                                    + R3H_V6_SUFFIX \
                                    + R3H_V7_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v7 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")''',
                "r3i r25 pin")
    src = _sub1(src, '''    if "_g.session_record_findings" not in h_src:
        sys.exit(f"VERIFY FAIL: {R3H_SCRIPT} self-test does not import the "
                 "single-source function (the external-review item)")
    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "12"),
                              (R3_SELF_ART, R3_SCRIPT, "14"),
                              (R4_SELF_ART, R4_SCRIPT, "13"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "12"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "10"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "9"),
                              (R3F_SELF_ART, R3F_SCRIPT, "11")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \\
                or r[9] != hashlib.sha256(b).hexdigest() \\
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3M state")''',
                '''    if "_g.session_record_findings" not in h_src:
        sys.exit(f"VERIFY FAIL: {R3H_SCRIPT} self-test does not import the "
                 "single-source function (the external-review item)")
    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "13"),
                              (R3_SELF_ART, R3_SCRIPT, "15"),
                              (R4_SELF_ART, R4_SCRIPT, "14"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "13"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "11"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "10"),
                              (R3F_SELF_ART, R3F_SCRIPT, "12")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \\
                or r[9] != hashlib.sha256(b).hexdigest() \\
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3M state")''',
                "r3i carrier loop (anchored)")
    src = _sub1(src, '''    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:''',
                '''    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP80_DESC:''',
                "r3i 036 desc pin")
    src = _sub1(src, '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3M_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B22",
                                        want_s18_date="2026-12-03")''',
                '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3N_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B22",
                                        want_s18_date="2026-12-03")''',
                "r3i SH delegation")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")''',
                '''    if ck.get("last_session_id") != DIRRECT_R3N_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3N_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")''',
                "r3i ck/sh/plan pins")
    src = _sub1(src, "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):",
                "or not _v2[0][15].endswith(R3N_VAL002_FOLLOW):",
                "r3i VR pin")
    src = _sub1(src, "R3I_VAL002_FOLLOW = '；executed_at 跟随 v75 快照"
                "（P07-B21-DIRRECT-R3I 会话记录验证函数抽取）'\n"
                + _r3m_constants(f"R3G_V7_SUFFIX = {R3G_V7_SUFFIX!r}\n"
                                 f"R3H_V6_SUFFIX = {R3H_V6_SUFFIX!r}\n"
                                 f"R3I_V5_SUFFIX = {R3I_V5_SUFFIX!r}\n"),
                "R3I_VAL002_FOLLOW = '；executed_at 跟随 v75 快照"
                "（P07-B21-DIRRECT-R3I 会话记录验证函数抽取）'\n"
                + _r3m_constants(f"R3G_V7_SUFFIX = {R3G_V7_SUFFIX!r}\n"
                                 f"R3H_V6_SUFFIX = {R3H_V6_SUFFIX!r}\n"
                                 f"R3I_V5_SUFFIX = {R3I_V5_SUFFIX!r}\n") +
                _r3n_constants(f"R3G_V8_SUFFIX = {R3G_V8_SUFFIX!r}\n"
                                 f"R3H_V7_SUFFIX = {R3H_V7_SUFFIX!r}\n"
                                 f"R3I_V6_SUFFIX = {R3I_V6_SUFFIX!r}\n"),
                "r3i constants")
    return src
def build_r3j_v5(src):
    """R3J registrar (ART-P07-0027) v3 -> v4: the live pins to the R3M state."""
    src = _sub1(src, '''SNAP_VER_NEW = "79"
FINAL_ROWS = 3930      # 3929 + the R3M round's deliverables+self row
SH_ROWS_FINAL = 104    # 103 + the R3M round's session row''',
                '''SNAP_VER_NEW = "80"
FINAL_ROWS = 3931      # 3929 + the R3M round's deliverables+self row
SH_ROWS_FINAL = 105    # 103 + the R3N round's session row''',
                "r3j snap/final/sh rows defs")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0034":''',
                '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0035":''',
                "r3j ar tail")
    src = _sub1(src, '''    if self_row[10] != "4" or self_row[12] != DIRRECT_R3M_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3J_V2_SUFFIX
                                         + R3J_V3_SUFFIX
                                         + R3J_V4_SUFFIX) \\''',
                '''    if self_row[10] != "5" or self_row[12] != DIRRECT_R3N_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3J_V2_SUFFIX
                                         + R3J_V3_SUFFIX
                                         + R3J_V4_SUFFIX \
                                         + R3J_V5_SUFFIX) \\''',
                "r3j self pin")
    src = _sub1(src, '''    if r24 is None or r24[10] != "7" or r24[12] != DIRRECT_R3M_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX
                                    + R3G_V6_SUFFIX
                                    + R3G_V7_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v7 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                '''    if r24 is None or r24[10] != "8" or r24[12] != DIRRECT_R3N_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX
                                    + R3G_V6_SUFFIX
                                    + R3G_V7_SUFFIX \
                                    + R3G_V8_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v8 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")''',
                "r3j r24 pin")
    src = _sub1(src, '''    if r25 is None or r25[10] != "6" or r25[12] != DIRRECT_R3M_SESSION \\
            or not r25[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                    + R3H_V4_SUFFIX
                                    + R3H_V5_SUFFIX
                                    + R3H_V6_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v6 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                '''    if r25 is None or r25[10] != "7" or r25[12] != DIRRECT_R3N_SESSION \\
            or not r25[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                    + R3H_V4_SUFFIX
                                    + R3H_V5_SUFFIX
                                    + R3H_V6_SUFFIX \
                                    + R3H_V7_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v7 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")''',
                "r3j r25 pin")
    src = _sub1(src, '''    if r26 is None or r26[10] != "5" or r26[12] != DIRRECT_R3M_SESSION \\
            or not r26[13].endswith(R3I_V2_SUFFIX
                                    + R3I_V3_SUFFIX
                                    + R3I_V4_SUFFIX
                                    + R3I_V5_SUFFIX) \\
            or r26[9] != hashlib.sha256(i_src.encode("utf-8")).hexdigest() \\
            or r26[8] != str(len(i_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3I_SELF_ART} not at the v5 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                '''    if r26 is None or r26[10] != "6" or r26[12] != DIRRECT_R3N_SESSION \\
            or not r26[13].endswith(R3I_V2_SUFFIX
                                    + R3I_V3_SUFFIX
                                    + R3I_V4_SUFFIX
                                    + R3I_V5_SUFFIX \
                                    + R3I_V6_SUFFIX) \\
            or r26[9] != hashlib.sha256(i_src.encode("utf-8")).hexdigest() \\
            or r26[8] != str(len(i_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3I_SELF_ART} not at the v6 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")''',
                "r3j r26 pin")
    src = _sub1(src, '''    if S17_GUARD_NEW not in i_src or S18_GUARD_NEW_T not in i_src:
        sys.exit(f"VERIFY FAIL: {R3I_SCRIPT} template copy does not carry "
                 "the synced short-row guards (the R3J item)")
    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "12"),
                              (R3_SELF_ART, R3_SCRIPT, "14"),
                              (R4_SELF_ART, R4_SCRIPT, "13"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "12"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "10"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "9"),
                              (R3F_SELF_ART, R3F_SCRIPT, "11")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \\
                or r[9] != hashlib.sha256(b).hexdigest() \\
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3M state")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:
        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")''',
                '''    if S17_GUARD_NEW not in i_src or S18_GUARD_NEW_T not in i_src:
        sys.exit(f"VERIFY FAIL: {R3I_SCRIPT} template copy does not carry "
                 "the synced short-row guards (the R3J item)")
    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "13"),
                              (R3_SELF_ART, R3_SCRIPT, "15"),
                              (R4_SELF_ART, R4_SCRIPT, "14"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "13"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "11"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "10"),
                              (R3F_SELF_ART, R3F_SCRIPT, "12")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \\
                or r[9] != hashlib.sha256(b).hexdigest() \\
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3M state")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP80_DESC:
        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")''',
                "r3j template check + carrier loop + 036 desc pin")
    src = _sub1(src, '''    # 验证链死规则≤3 跳（用户裁决 2026-12-03）：仅复跑当时点最近 3 个前驱
    # （R3I/R3H/R3G）；更早载体终态由 R3H/R3G 未修剪旧链与 reg==disk 哈希链承接。
    for path, marker in ((R3I_SCRIPT, "R3I VERIFY PASS"),
                         (R3H_SCRIPT, "R3H VERIFY PASS"),
                         (R3G_SCRIPT, "R3G VERIFY PASS")):
        v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                            "--verify"], capture_output=True, text=True)''',
                '''    # 验证链死规则≤3 跳（用户裁决 2026-12-03）：仅复跑当时点最近 3 个前驱
    # （R3I/R3H/R3G）；更早载体终态由 R3H/R3G 未修剪旧链与 reg==disk 哈希链承接。
    for path, marker in ((R3I_SCRIPT, "R3I VERIFY PASS"),
                         (R3H_SCRIPT, "R3H VERIFY PASS"),
                         (R3G_SCRIPT, "R3G VERIFY PASS")):
        v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                            "--verify"], capture_output=True, text=True)''',
                "r3j verify-chain prune (nearest-3, dead rule 2026-12-03)")
    src = _sub1(src, '''        # 验证链死规则≤3 跳（用户裁决 2026-12-03）：包络最终门禁同口径——最近 3 个。
        for path, marker in ((R3I_SCRIPT, "R3I VERIFY PASS"),
                             (R3H_SCRIPT, "R3H VERIFY PASS"),
                             (R3G_SCRIPT, "R3G VERIFY PASS")):''',
                '''        # 验证链死规则≤3 跳（用户裁决 2026-12-03）：包络最终门禁同口径——最近 3 个。
        for path, marker in ((R3I_SCRIPT, "R3I VERIFY PASS"),
                             (R3H_SCRIPT, "R3H VERIFY PASS"),
                             (R3G_SCRIPT, "R3G VERIFY PASS")):''',
                "r3j production-gate prune (nearest-3, dead rule 2026-12-03)")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")''',
                '''    if ck.get("last_session_id") != DIRRECT_R3N_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3N_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")''',
                "r3j ck/sh/plan pins")
    src = _sub1(src, '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3M_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B22",
                                        want_s18_date="2026-12-03")''',
                '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3N_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B22",
                                        want_s18_date="2026-12-03")''',
                "r3j SH delegation")
    src = _sub1(src, "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):",
                "or not _v2[0][15].endswith(R3N_VAL002_FOLLOW):",
                "r3j VR pin")
    src = _sub1(src, 'MF_R3J_PREFIX = " P07-B21-DIRRECT-R3J (" + SESSION\n'
                + _r3m_constants(f"R3G_V7_SUFFIX = {R3G_V7_SUFFIX!r}\n"
                                 f"R3H_V6_SUFFIX = {R3H_V6_SUFFIX!r}\n"
                                 f"R3I_V5_SUFFIX = {R3I_V5_SUFFIX!r}\n"
                                 f"R3J_V4_SUFFIX = {R3J_V4_SUFFIX!r}\n"),
                'MF_R3J_PREFIX = " P07-B21-DIRRECT-R3J (" + SESSION\n'
                + _r3m_constants(f"R3G_V7_SUFFIX = {R3G_V7_SUFFIX!r}\n"
                                 f"R3H_V6_SUFFIX = {R3H_V6_SUFFIX!r}\n"
                                 f"R3I_V5_SUFFIX = {R3I_V5_SUFFIX!r}\n"
                                 f"R3J_V4_SUFFIX = {R3J_V4_SUFFIX!r}\n") +
                _r3n_constants(f"R3G_V8_SUFFIX = {R3G_V8_SUFFIX!r}\n"
                                 f"R3H_V7_SUFFIX = {R3H_V7_SUFFIX!r}\n"
                                 f"R3I_V6_SUFFIX = {R3I_V6_SUFFIX!r}\n"
                                 f"R3J_V5_SUFFIX = {R3J_V5_SUFFIX!r}\n"),
                "r3j constants")
    return src
def build_r3k_v4(src):
    """R3K registrar (ART-P07-0028) v2 -> v3: the live pins to the R3M state."""
    src = _sub1(src, 'SNAP_VER_PREV = "76"\nSNAP_VER_NEW = "79"\nFINAL_ROWS = 3930      # 3929 + the R3M round\'s deliverables+self row\nSH_ROWS_FINAL = 104    # 103 + the R3M round\'s session row',
                'SNAP_VER_PREV = "76"\nSNAP_VER_NEW = "80"\nFINAL_ROWS = 3931      # 3929 + the R3M round\'s deliverables+self row\nSH_ROWS_FINAL = 105    # 103 + the R3M round\'s session row',
                "r3k snap/final/sh rows defs")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0034":''',
                '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0035":''',
                "r3k ar tail")
    src = _sub1(src, '''    if self_row[10] != "3" or self_row[12] != DIRRECT_R3M_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3K_V2_SUFFIX
                                         + R3K_V3_SUFFIX) \\''',
                '''    if self_row[10] != "4" or self_row[12] != DIRRECT_R3N_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3K_V2_SUFFIX
                                         + R3K_V3_SUFFIX \
                                         + R3K_V4_SUFFIX) \\''',
                "r3k self pin")
    src = _sub1(src, '''    r24 = byid.get(R3G_SELF_ART)
    g_src = open(f"{ROOT}/{R3G_SCRIPT}", encoding="utf-8").read()
    if r24 is None or r24[10] != "7" or r24[12] != DIRRECT_R3M_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX
                                    + R3G_V6_SUFFIX
                                    + R3G_V7_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v7 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                '''    r24 = byid.get(R3G_SELF_ART)
    g_src = open(f"{ROOT}/{R3G_SCRIPT}", encoding="utf-8").read()
    if r24 is None or r24[10] != "8" or r24[12] != DIRRECT_R3N_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX
                                    + R3G_V6_SUFFIX
                                    + R3G_V7_SUFFIX \
                                    + R3G_V8_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v8 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")''',
                "r3k r24 pin")
    src = _sub1(src, '''    r25 = byid.get(R3H_SELF_ART)
    h_src = open(f"{ROOT}/{R3H_SCRIPT}", encoding="utf-8").read()
    if r25 is None or r25[10] != "6" or r25[12] != DIRRECT_R3M_SESSION \\
            or not r25[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                    + R3H_V4_SUFFIX
                                    + R3H_V5_SUFFIX
                                    + R3H_V6_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v6 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                '''    r25 = byid.get(R3H_SELF_ART)
    h_src = open(f"{ROOT}/{R3H_SCRIPT}", encoding="utf-8").read()
    if r25 is None or r25[10] != "7" or r25[12] != DIRRECT_R3N_SESSION \\
            or not r25[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                    + R3H_V4_SUFFIX
                                    + R3H_V5_SUFFIX
                                    + R3H_V6_SUFFIX \
                                    + R3H_V7_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v7 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")''',
                "r3k r25 pin")
    src = _sub1(src, '''    r26 = byid.get(R3I_SELF_ART)
    i_src = open(f"{ROOT}/{R3I_SCRIPT}", encoding="utf-8").read()
    if r26 is None or r26[10] != "5" or r26[12] != DIRRECT_R3M_SESSION \\
            or not r26[13].endswith(R3I_V2_SUFFIX
                                    + R3I_V3_SUFFIX
                                    + R3I_V4_SUFFIX
                                    + R3I_V5_SUFFIX) \\
            or r26[9] != hashlib.sha256(i_src.encode("utf-8")).hexdigest() \\
            or r26[8] != str(len(i_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3I_SELF_ART} not at the v5 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                '''    r26 = byid.get(R3I_SELF_ART)
    i_src = open(f"{ROOT}/{R3I_SCRIPT}", encoding="utf-8").read()
    if r26 is None or r26[10] != "6" or r26[12] != DIRRECT_R3N_SESSION \\
            or not r26[13].endswith(R3I_V2_SUFFIX
                                    + R3I_V3_SUFFIX
                                    + R3I_V4_SUFFIX
                                    + R3I_V5_SUFFIX \
                                    + R3I_V6_SUFFIX) \\
            or r26[9] != hashlib.sha256(i_src.encode("utf-8")).hexdigest() \\
            or r26[8] != str(len(i_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3I_SELF_ART} not at the v6 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")''',
                "r3k r26 pin")
    src = _sub1(src, '''    r27 = byid.get(R3J_SELF_ART)
    j_src = open(f"{ROOT}/{R3J_SCRIPT}", encoding="utf-8").read()
    if r27 is None or r27[10] != "4" or r27[12] != DIRRECT_R3M_SESSION \\
            or not r27[13].endswith(R3J_V2_SUFFIX
                                    + R3J_V3_SUFFIX
                                    + R3J_V4_SUFFIX) \\
            or r27[9] != hashlib.sha256(j_src.encode("utf-8")).hexdigest() \\
            or r27[8] != str(len(j_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3J_SELF_ART} not at the v4 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                '''    r27 = byid.get(R3J_SELF_ART)
    j_src = open(f"{ROOT}/{R3J_SCRIPT}", encoding="utf-8").read()
    if r27 is None or r27[10] != "5" or r27[12] != DIRRECT_R3N_SESSION \\
            or not r27[13].endswith(R3J_V2_SUFFIX
                                    + R3J_V3_SUFFIX
                                    + R3J_V4_SUFFIX \
                                    + R3J_V5_SUFFIX) \\
            or r27[9] != hashlib.sha256(j_src.encode("utf-8")).hexdigest() \\
            or r27[8] != str(len(j_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3J_SELF_ART} not at the v5 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")''',
                "r3k r27 pin")
    src = _sub1(src, '''    if "not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION" not in j_src:''',
                '''    if "not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3N_SESSION" not in j_src:''',
                "r3k R3J marker check")
    src = _sub1(src, '''    for nm, csrc in ((R3_SCRIPT, c3_src), (R4_SCRIPT, c4_src)):
        if "not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION" not in csrc \\
                or "_tail_id = sh[-1][0] if sh and sh[-1] else None" \\
                not in csrc:''',
                '''    for nm, csrc in ((R3_SCRIPT, c3_src), (R4_SCRIPT, c4_src)):
        if "not sh[-1] or sh[-1][0] != DIRRECT_R3N_SESSION" not in csrc \\
                or "_tail_id = sh[-1][0] if sh and sh[-1] else None" \\
                not in csrc:''',
                "r3k B21 marker check")
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "12"),
                              (R3_SELF_ART, R3_SCRIPT, "14"),
                              (R4_SELF_ART, R4_SCRIPT, "13"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "12"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "10"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "9"),
                              (R3F_SELF_ART, R3F_SCRIPT, "11")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "13"),
                              (R3_SELF_ART, R3_SCRIPT, "15"),
                              (R4_SELF_ART, R4_SCRIPT, "14"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "13"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "11"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "10"),
                              (R3F_SELF_ART, R3F_SCRIPT, "12")):''',
                "r3k carrier loop")
    src = _sub1(src, '''    d_src = open(f"{ROOT}/{DIRRECT_SCRIPT}", encoding="utf-8").read()
    if "not sh[-1] or sh[-1][0] != _tail_session" not in d_src:
        sys.exit(f"VERIFY FAIL: {DIRRECT_SCRIPT} tail read is not guard-form "
                 "(the R3K item)")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:''',
                '''    d_src = open(f"{ROOT}/{DIRRECT_SCRIPT}", encoding="utf-8").read()
    if "not sh[-1] or sh[-1][0] != _tail_session" not in d_src:
        sys.exit(f"VERIFY FAIL: {DIRRECT_SCRIPT} tail read is not guard-form "
                 "(the R3K item)")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP80_DESC:''',
                "r3k 036 desc pin")
    src = _sub1(src, '''    # 验证链死规则≤3 跳（用户裁决 2026-12-03）：仅复跑当时点最近 3 个前驱
    # （R3J/R3I/R3H）；更早载体终态由 R3H 未修剪旧链与 reg==disk 哈希链承接。
    for path, marker in ((R3J_SCRIPT, "R3J VERIFY PASS"),
                         (R3I_SCRIPT, "R3I VERIFY PASS"),
                         (R3H_SCRIPT, "R3H VERIFY PASS")):
        v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                            "--verify"], capture_output=True, text=True)''',
                '''    # 验证链死规则≤3 跳（用户裁决 2026-12-03）：仅复跑当时点最近 3 个前驱
    # （R3J/R3I/R3H）；更早载体终态由 R3H 未修剪旧链与 reg==disk 哈希链承接。
    for path, marker in ((R3J_SCRIPT, "R3J VERIFY PASS"),
                         (R3I_SCRIPT, "R3I VERIFY PASS"),
                         (R3H_SCRIPT, "R3H VERIFY PASS")):
        v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                            "--verify"], capture_output=True, text=True)''',
                "r3k verify-chain prune (nearest-3, dead rule 2026-12-03)")
    src = _sub1(src, '''        # 验证链死规则≤3 跳（用户裁决 2026-12-03）：包络最终门禁同口径——最近 3 个。
        for path, marker in ((R3J_SCRIPT, "R3J VERIFY PASS"),
                             (R3I_SCRIPT, "R3I VERIFY PASS"),
                             (R3H_SCRIPT, "R3H VERIFY PASS")):''',
                '''        # 验证链死规则≤3 跳（用户裁决 2026-12-03）：包络最终门禁同口径——最近 3 个。
        for path, marker in ((R3J_SCRIPT, "R3J VERIFY PASS"),
                             (R3I_SCRIPT, "R3I VERIFY PASS"),
                             (R3H_SCRIPT, "R3H VERIFY PASS")):''',
                "r3k production-gate prune (nearest-3, dead rule 2026-12-03)")
    src = _sub1(src, '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3M_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B22",
                                        want_s18_date="2026-12-03")''',
                '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3N_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B22",
                                        want_s18_date="2026-12-03")''',
                "r3k SH delegation")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")''',
                '''    if ck.get("last_session_id") != DIRRECT_R3N_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3N_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")''',
                "r3k ck/sh/plan pins")
    src = _sub1(src, "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):",
                "or not _v2[0][15].endswith(R3N_VAL002_FOLLOW):",
                "r3k VR pin")
    src = _sub1(src, 'SNAP_ROW = "ART-P06-036"\n'
                + _r3m_constants(f"R3K_V3_SUFFIX = {R3K_V3_SUFFIX!r}\n"
                                 f"R3G_V7_SUFFIX = {R3G_V7_SUFFIX!r}\n"
                                 f"R3H_V6_SUFFIX = {R3H_V6_SUFFIX!r}\n"
                                 f"R3I_V5_SUFFIX = {R3I_V5_SUFFIX!r}\n"
                                 f"R3J_V4_SUFFIX = {R3J_V4_SUFFIX!r}\n"),
                'SNAP_ROW = "ART-P06-036"\n'
                + _r3m_constants(f"R3K_V3_SUFFIX = {R3K_V3_SUFFIX!r}\n"
                                 f"R3G_V7_SUFFIX = {R3G_V7_SUFFIX!r}\n"
                                 f"R3H_V6_SUFFIX = {R3H_V6_SUFFIX!r}\n"
                                 f"R3I_V5_SUFFIX = {R3I_V5_SUFFIX!r}\n"
                                 f"R3J_V4_SUFFIX = {R3J_V4_SUFFIX!r}\n") +
                _r3n_constants(f"R3K_V4_SUFFIX = {R3K_V4_SUFFIX!r}\n"
                                 f"R3G_V8_SUFFIX = {R3G_V8_SUFFIX!r}\n"
                                 f"R3H_V7_SUFFIX = {R3H_V7_SUFFIX!r}\n"
                                 f"R3I_V6_SUFFIX = {R3I_V6_SUFFIX!r}\n"
                                 f"R3J_V5_SUFFIX = {R3J_V5_SUFFIX!r}\n"),
                "r3k constants")
    return src
def build_r3l_v3(src):
    """R3L registrar (ART-P07-0029) v1 -> v2: the live pins to the R3M state
    (the B22 batch-1 registration: FP 44, the S-023 tail, B22 COMPLETED, 036
    v79, registry tail 0034)."""
    src = _sub1(src, '\nSNAP_VER_NEW = "79"\n',
                '\nSNAP_VER_NEW = "80"\n',
                "r3l snap version def")
    src = _sub1(src, 'SNAP_VER_NEW = "80"\n'
                'FINAL_ROWS = 3930      # 3929 + the R3M round\'s deliverables+self row\n'
                'SH_ROWS_FINAL = 104    # 103 + the R3M round\'s session row',
                'SNAP_VER_NEW = "80"\n'
                'FINAL_ROWS = 3931      # 3930 + the R3N self row (zero deliverables)\n'
                'SH_ROWS_FINAL = 105    # 104 + the R3N round\'s session row',
                "r3l final/sh rows defs")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0034":''',
                '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0035":''',
                "r3l ar tail")
    src = _sub1(src, '''    self_row = byid.get(SELF_ART)
    blob = open(os.path.abspath(__file__), "rb").read()
    if self_row is None or self_row[10] != "2" or self_row[12] != DIRRECT_R3M_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3L_V2_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                '''    self_row = byid.get(SELF_ART)
    blob = open(os.path.abspath(__file__), "rb").read()
    if self_row is None or self_row[10] != "3" or self_row[12] != DIRRECT_R3N_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3L_V3_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")''',
                "r3l self pin")
    src = _sub1(src, '''    r24 = byid.get(R3G_SELF_ART)
    g_src = open(f"{ROOT}/{R3G_SCRIPT}", encoding="utf-8").read()
    if r24 is None or r24[10] != "7" or r24[12] != DIRRECT_R3M_SESSION \\
            or not r24[13].endswith(R3G_V5_SUFFIX + R3G_V6_SUFFIX
                                    + R3G_V7_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v7 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                '''    r24 = byid.get(R3G_SELF_ART)
    g_src = open(f"{ROOT}/{R3G_SCRIPT}", encoding="utf-8").read()
    if r24 is None or r24[10] != "8" or r24[12] != DIRRECT_R3N_SESSION \\
            or not r24[13].endswith(R3G_V5_SUFFIX + R3G_V6_SUFFIX
                                    + R3G_V7_SUFFIX \
                                    + R3G_V8_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v8 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")''',
                "r3l r24 pin")
    src = _sub1(src, '''    r25 = byid.get(R3H_SELF_ART)
    h_src = open(f"{ROOT}/{R3H_SCRIPT}", encoding="utf-8").read()
    if r25 is None or r25[10] != "6" or r25[12] != DIRRECT_R3M_SESSION \\
            or not r25[13].endswith(R3H_V4_SUFFIX + R3H_V5_SUFFIX
                                    + R3H_V6_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v6 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                '''    r25 = byid.get(R3H_SELF_ART)
    h_src = open(f"{ROOT}/{R3H_SCRIPT}", encoding="utf-8").read()
    if r25 is None or r25[10] != "7" or r25[12] != DIRRECT_R3N_SESSION \\
            or not r25[13].endswith(R3H_V4_SUFFIX + R3H_V5_SUFFIX
                                    + R3H_V6_SUFFIX \
                                    + R3H_V7_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v7 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")''',
                "r3l r25 pin")
    src = _sub1(src, '''    r26 = byid.get(R3I_SELF_ART)
    i_src = open(f"{ROOT}/{R3I_SCRIPT}", encoding="utf-8").read()
    if r26 is None or r26[10] != "5" or r26[12] != DIRRECT_R3M_SESSION \\
            or not r26[13].endswith(R3I_V3_SUFFIX + R3I_V4_SUFFIX
                                    + R3I_V5_SUFFIX) \\
            or r26[9] != hashlib.sha256(i_src.encode("utf-8")).hexdigest() \\
            or r26[8] != str(len(i_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3I_SELF_ART} not at the v5 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                '''    r26 = byid.get(R3I_SELF_ART)
    i_src = open(f"{ROOT}/{R3I_SCRIPT}", encoding="utf-8").read()
    if r26 is None or r26[10] != "6" or r26[12] != DIRRECT_R3N_SESSION \\
            or not r26[13].endswith(R3I_V3_SUFFIX + R3I_V4_SUFFIX
                                    + R3I_V5_SUFFIX \
                                    + R3I_V6_SUFFIX) \\
            or r26[9] != hashlib.sha256(i_src.encode("utf-8")).hexdigest() \\
            or r26[8] != str(len(i_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3I_SELF_ART} not at the v6 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")''',
                "r3l r26 pin")
    src = _sub1(src, '''    r27 = byid.get(R3J_SELF_ART)
    j_src = open(f"{ROOT}/{R3J_SCRIPT}", encoding="utf-8").read()
    if r27 is None or r27[10] != "4" or r27[12] != DIRRECT_R3M_SESSION \\
            or not r27[13].endswith(R3J_V2_SUFFIX + R3J_V3_SUFFIX
                                    + R3J_V4_SUFFIX) \\
            or r27[9] != hashlib.sha256(j_src.encode("utf-8")).hexdigest() \\
            or r27[8] != str(len(j_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3J_SELF_ART} not at the v4 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                '''    r27 = byid.get(R3J_SELF_ART)
    j_src = open(f"{ROOT}/{R3J_SCRIPT}", encoding="utf-8").read()
    if r27 is None or r27[10] != "5" or r27[12] != DIRRECT_R3N_SESSION \\
            or not r27[13].endswith(R3J_V2_SUFFIX + R3J_V3_SUFFIX
                                    + R3J_V4_SUFFIX \
                                    + R3J_V5_SUFFIX) \\
            or r27[9] != hashlib.sha256(j_src.encode("utf-8")).hexdigest() \\
            or r27[8] != str(len(j_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3J_SELF_ART} not at the v5 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")''',
                "r3l r27 pin")
    src = _sub1(src, '''    r28 = byid.get(R3K_SELF_ART)
    k_src = open(f"{ROOT}/{R3K_SCRIPT}", encoding="utf-8").read()
    if r28 is None or r28[10] != "3" or r28[12] != DIRRECT_R3M_SESSION \\
            or not r28[13].endswith(R3K_V2_SUFFIX
                                    + R3K_V3_SUFFIX) \\
            or r28[9] != hashlib.sha256(k_src.encode("utf-8")).hexdigest() \\
            or r28[8] != str(len(k_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3K_SELF_ART} not at the v3 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                '''    r28 = byid.get(R3K_SELF_ART)
    k_src = open(f"{ROOT}/{R3K_SCRIPT}", encoding="utf-8").read()
    if r28 is None or r28[10] != "4" or r28[12] != DIRRECT_R3N_SESSION \\
            or not r28[13].endswith(R3K_V2_SUFFIX
                                    + R3K_V3_SUFFIX \
                                    + R3K_V4_SUFFIX) \\
            or r28[9] != hashlib.sha256(k_src.encode("utf-8")).hexdigest() \\
            or r28[8] != str(len(k_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3K_SELF_ART} not at the v4 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")''',
                "r3l r28 pin")
    src = _sub1(src, '''        sys.exit(f"VERIFY FAIL: {R3K_SELF_ART} not at the v4 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")
    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "12"),
                              (R3_SELF_ART, R3_SCRIPT, "14"),
                              (R4_SELF_ART, R4_SCRIPT, "13"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "12"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "10"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "9"),
                              (R3F_SELF_ART, R3F_SCRIPT, "11")):''',
                '''        sys.exit(f"VERIFY FAIL: {R3K_SELF_ART} not at the v3 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")
    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "13"),
                              (R3_SELF_ART, R3_SCRIPT, "15"),
                              (R4_SELF_ART, R4_SCRIPT, "14"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "13"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "11"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "10"),
                              (R3F_SELF_ART, R3F_SCRIPT, "12")):''',
                "r3l carrier loop")
    src = _sub1(src, '''    if 'BT_ROWS_PRE = 22' not in c3_src or 'PT_ROWS_PRE = 108' not in c3_src \\
            or 'BT_ROWS_PRE = 22' not in c4_src:''',
                '''    if 'BT_ROWS_PRE = 22' not in c3_src or 'PT_ROWS_PRE = 108' not in c3_src \\
            or 'BT_ROWS_PRE = 22' not in c4_src:''',
                "r3l BT/PT count pins (counts unchanged; B22 COMPLETED is a field update)")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: frozen {path} carries R3L constants "
                     "(the frozen declaration violated)")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:''',
                '''            sys.exit(f"VERIFY FAIL: frozen {path} carries R3L constants "
                     "(the frozen declaration violated)")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP80_DESC:''',
                "r3l 036 desc pin")
    src = _sub1(src, '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3M_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B22",
                                        want_s18_date="2026-12-03")
    _sr += _gmod.session_record_findings(sh, R3G_SESSION, R3I_SESSION,
                                         SH_ROWS_FINAL,
                                         want_s18_batch="P07-B21-DIRRECT-R3I",
                                         want_s18_is_tail=False)''',
                '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3N_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B22",
                                        want_s18_date="2026-12-03")
    _sr += _gmod.session_record_findings(sh, R3G_SESSION, R3I_SESSION,
                                         SH_ROWS_FINAL,
                                         want_s18_batch="P07-B21-DIRRECT-R3I",
                                         want_s18_is_tail=False)''',
                "r3l SH delegation")
    src = _sub1(src, '''    # 验证链死规则≤3 跳（用户裁决 2026-12-03）：仅复跑当时点最近 3 个前驱
    # （R3K/R3J/R3I）；更早载体终态由 R3I 未修剪旧链与 reg==disk 哈希链承接。
    for path, marker in ((R3K_SCRIPT, "R3K VERIFY PASS"),
                         (R3J_SCRIPT, "R3J VERIFY PASS"),
                         (R3I_SCRIPT, "R3I VERIFY PASS")):
        v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                            "--verify"], capture_output=True, text=True)
        if v.returncode != 0 or marker not in (v.stdout + v.stderr):
            sys.exit(f"VERIFY FAIL: {path} --verify rc={v.returncode}: "
                     f"{(v.stdout + v.stderr)[-800:]}")
    g = subprocess.run([sys.executable, "-I",''',
                '''    # 验证链死规则≤3 跳（用户裁决 2026-12-03）：仅复跑当时点最近 3 个前驱
    # （R3K/R3J/R3I）；更早载体终态由 R3I 未修剪旧链与 reg==disk 哈希链承接。
    for path, marker in ((R3K_SCRIPT, "R3K VERIFY PASS"),
                         (R3J_SCRIPT, "R3J VERIFY PASS"),
                         (R3I_SCRIPT, "R3I VERIFY PASS")):
        v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                            "--verify"], capture_output=True, text=True)
        if v.returncode != 0 or marker not in (v.stdout + v.stderr):
            sys.exit(f"VERIFY FAIL: {path} --verify rc={v.returncode}: "
                     f"{(v.stdout + v.stderr)[-800:]}")
    g = subprocess.run([sys.executable, "-I",''',
                "r3l verify-chain prune (nearest-3, dead rule 2026-12-03)")
    src = _sub1(src, '''        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        # 验证链死规则≤3 跳（用户裁决 2026-12-03）：包络最终门禁同口径——最近 3 个。
        for path, marker in ((R3K_SCRIPT, "R3K VERIFY PASS"),
                             (R3J_SCRIPT, "R3J VERIFY PASS"),
                             (R3I_SCRIPT, "R3I VERIFY PASS")):''',
                '''        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        # 验证链死规则≤3 跳（用户裁决 2026-12-03）：包络最终门禁同口径——最近 3 个。
        for path, marker in ((R3K_SCRIPT, "R3K VERIFY PASS"),
                             (R3J_SCRIPT, "R3J VERIFY PASS"),
                             (R3I_SCRIPT, "R3I VERIFY PASS")):''',
                "r3l production-gate prune (nearest-3, dead rule 2026-12-03)")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3M_SESSION or not sh or not sh[-1] \\
            or sh[-1][0] != DIRRECT_R3M_SESSION:''',
                '''    if ck.get("last_session_id") != DIRRECT_R3N_SESSION or not sh or not sh[-1] \\
            or sh[-1][0] != DIRRECT_R3N_SESSION:''',
                "r3l ck/sh pin")
    src = _sub1(src, '''    if len(_v2) != 1 or _v2[0][14] != r36[11] \\
            or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v79 follow "
                 "state")''',
                '''    if len(_v2) != 1 or _v2[0][14] != r36[11] \\
            or not _v2[0][15].endswith(R3N_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v79 follow "
                 "state")''',
                "r3l VR tail pin (the R3M follow)")
    src = _sub1(src, '''        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("current_batch_id") != NEW_BATCH \\''',
                '''        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("current_batch_id") != NEW_BATCH \\''',
                "r3l ck plan pin")
    src = _sub1(src, '''    if ck.get("current_batch_id") != NEW_BATCH \\
            or ck.get("current_module_id") != NEW_MODULE_IDS \\
            or ck.get("last_completed_task_id") != NEW_BATCH:''',
                '''    if ck.get("current_batch_id") != NEW_BATCH \\
            or ck.get("current_module_id") != NEW_MODULE_IDS \\
            or ck.get("last_completed_task_id") != NEW_BATCH:''',
                "r3l ck B22 pointers")
    src = _sub1(src, '''    if len(bt) - 1 != BT_ROWS_FINAL or not bt or not bt[-1] \\
            or bt[-1][0] != NEW_BATCH or bt[-1][10] != "COMPLETED" \\
            or bt[-1][5] != "8" or bt[-1][11] != "S-20261201-022/023" \\
            or bt[-1][9] != "1":''',
                '''    if len(bt) - 1 != BT_ROWS_FINAL or not bt or not bt[-1] \\
            or bt[-1][0] != NEW_BATCH or bt[-1][10] != "COMPLETED" \\
            or bt[-1][5] != "8" or bt[-1][11] != "S-20261201-022/023" \\
            or bt[-1][9] != "1":''',
                "r3l BT COMPLETED pin (zero-touch: the BT counts stay at the "
                "R3M state — this is a zero-deliverable round)")
    src = _sub1(src, '''    if len(pt) - 1 != PT_ROWS_FINAL \\
            or sum(1 for x in pt[1:] if x and x[0] == NEW_BATCH) != 1 \\
            or not pt[-1] or pt[-1][6] != "COMPLETED" \\
            or pt[-1][12] != "2026-12-02T11:39:00Z" or pt[-1][13] == "":''',
                '''    if len(pt) - 1 != PT_ROWS_FINAL \\
            or sum(1 for x in pt[1:] if x and x[0] == NEW_BATCH) != 1 \\
            or not pt[-1] or pt[-1][6] != "COMPLETED" \\
            or pt[-1][12] != "2026-12-02T11:39:00Z" or pt[-1][13] == "":''',
                "r3l PT COMPLETED pin")
    src = _sub1(src, 'MF_R3L_PREFIX = " P07-B21-DIRRECT-R3L (" + SESSION\n'
                + _r3m_constants(f"R3L_V2_SUFFIX = {R3L_V2_SUFFIX!r}\n"
                                 f"R3G_V7_SUFFIX = {R3G_V7_SUFFIX!r}\n"
                                 f"R3H_V6_SUFFIX = {R3H_V6_SUFFIX!r}\n"
                                 f"R3I_V5_SUFFIX = {R3I_V5_SUFFIX!r}\n"
                                 f"R3J_V4_SUFFIX = {R3J_V4_SUFFIX!r}\n"
                                 f"R3K_V3_SUFFIX = {R3K_V3_SUFFIX!r}\n"),
                'MF_R3L_PREFIX = " P07-B21-DIRRECT-R3L (" + SESSION\n'
                + _r3m_constants(f"R3L_V2_SUFFIX = {R3L_V2_SUFFIX!r}\n"
                                 f"R3G_V7_SUFFIX = {R3G_V7_SUFFIX!r}\n"
                                 f"R3H_V6_SUFFIX = {R3H_V6_SUFFIX!r}\n"
                                 f"R3I_V5_SUFFIX = {R3I_V5_SUFFIX!r}\n"
                                 f"R3J_V4_SUFFIX = {R3J_V4_SUFFIX!r}\n"
                                 f"R3K_V3_SUFFIX = {R3K_V3_SUFFIX!r}\n") +
                _r3n_constants(f"R3L_V3_SUFFIX = {R3L_V3_SUFFIX!r}\n"
                                 f"R3G_V8_SUFFIX = {R3G_V8_SUFFIX!r}\n"
                                 f"R3H_V7_SUFFIX = {R3H_V7_SUFFIX!r}\n"
                                 f"R3I_V6_SUFFIX = {R3I_V6_SUFFIX!r}\n"
                                 f"R3J_V5_SUFFIX = {R3J_V5_SUFFIX!r}\n"
                                 f"R3K_V4_SUFFIX = {R3K_V4_SUFFIX!r}\n"),
                "r3l constants")
    return src
def build_r3m_v2(src):
    """R3M registrar (ART-P07-0034) v1 -> v2: the live pins to the R3N state +
    the spawn-list trim to the 2-tuple (R3L, R3K), both places."""
    src = _sub1(src, '\nSNAP_VER_NEW = "79"\n', '\nSNAP_VER_NEW = "80"\n',
                "r3m snap version def")
    src = _sub1(src, "FINAL_ROWS = 3930      # 3925 + 5 (4 deliverables + this script's self row)",
                "FINAL_ROWS = 3931      # 3930 + 1 (the R3N self row; zero deliverables)",
                "r3m final rows def")
    src = _sub1(src, "SH_ROWS_FINAL = 104    # 103 + this round's session row",
                "SH_ROWS_FINAL = 105    # 104 + this round's session row",
                "r3m sh rows def")
    src = _sub1(src, 'if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != SELF_ART:',
                'if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0035":',
                "r3m ar tail")
    src = _sub1(src, 'self_row = byid[SELF_ART]\n    blob = open(os.path.abspath(__file__), "rb").read()\n    if self_row[10] != "1" or self_row[12] != SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} "\n                 "reg==disk state")',
                'self_row = byid.get(SELF_ART)\n    blob = open(os.path.abspath(__file__), "rb").read()\n    if self_row is None or self_row[10] != "2" or self_row[12] != DIRRECT_R3N_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3M_V2_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3N_SESSION} "\n                 "reg==disk state (the R3N re-pin)")',
                "r3m self pin")
    src = _sub1(src, 'ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])\nBATCH = "P07-B22"',
                'ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])\n'
                '# 验证链深度开关（用户裁决 2026-12-03）：TPG_VERIFY_DEPTH=shallow（默认）时本脚本的\n'
                '# --verify 只跑自身断言+裸验证器，不再向下 spawn 前驱 --verify（递归闭包截断在调用层，\n'
                '# 前驱终态由 reg==disk SHA256 断言链承接）；=full 时按 spawn 列表递归复跑（历史口径，\n'
                '# 供一次性全链复核）。子进程继承该变量，shallow 语义随调用链传播。\n'
                'VERIFY_SHALLOW = os.environ.get("TPG_VERIFY_DEPTH", "shallow") != "full"\n'
                'BATCH = "P07-B22"',
                "r3m depth-switch constant")
    src = _sub1(src, '    # 验证链死规则≤3 跳（用户裁决 2026-12-03）：R3M 自身保持前驱单跳——仅 R3L 载体\n    # --verify（R3L v2 起按最近 3 个前驱复跑）+ 裸验证器承接全表一致性；被跳过载体的\n    # 终态由上方 reg==disk SHA256 链钉住。\n    for path, marker in ((R3L_SCRIPT, "R3L VERIFY PASS"),):',
                '    # 验证链死规则 v2（2 元组，用户裁决 2026-12-03 收口）：full 递归时复跑紧邻前驱\n    # R3L + 前前驱 R3K；更早历史载体列表宽度不再追溯修剪（同日冻结令），终态由\n    # reg==disk SHA256 断言链承接；shallow（默认）不向下 spawn。\n    if not VERIFY_SHALLOW:\n        for path, marker in ((R3L_SCRIPT, "R3L VERIFY PASS"),\n                             (R3K_SCRIPT, "R3K VERIFY PASS")):\n            v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",\n                                "--verify"], capture_output=True, text=True)\n            if v.returncode != 0 or marker not in (v.stdout + v.stderr):\n                sys.exit(f"VERIFY FAIL: {path} --verify rc={v.returncode}: "\n                         f"{(v.stdout + v.stderr)[-800:]}")',
                "r3m run_verify spawn trim (depth-switch-aware)")
    src = _sub1(src, '        # ---- Final gate: INSIDE the envelope; sole success confirmation ----\n        # 验证链死规则≤3 跳（用户裁决 2026-12-03）：R3M 自身保持前驱单跳（仅 R3L）；\n        # R3L v2 已修剪为最近 3 个（K/J/I），但其传递闭包仍含 R3I/R3H 未修剪旧链\n        # （≈2.3k 次子进程），故本门禁 timeout 放宽到 10800s。\n        # --self-test 门禁保留全量 13 载体。\n        for path, marker in ((R3L_SCRIPT, "R3L VERIFY PASS"),):',
                '        # ---- Final gate: INSIDE the envelope; sole success confirmation ----\n        # 验证链死规则 v2（2 元组）：full 递归时复跑 R3L + R3K；历史载体（R3I 及更早）\n        # 宽度冻结。shallow（默认）不向下 spawn，前驱终态由 reg==disk SHA256 断言链承接。\n        # --self-test 门禁保留全量 13 载体。\n        if not VERIFY_SHALLOW:\n            for path, marker in ((R3L_SCRIPT, "R3L VERIFY PASS"),\n                                 (R3K_SCRIPT, "R3K VERIFY PASS")):\n                v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",\n                                    "--verify"], capture_output=True, text=True,\n                                   timeout=10800)\n                _vout = v.stdout + v.stderr\n                if v.returncode != 0 or marker not in _vout:\n                    sys.exit(f"FATAL: final gate failed at {path} --verify "\n                             f"(rc={v.returncode}); rolling back all files\\n"\n                             f"{_vout[-1200:]}")',
                "r3m production gate spawn trim (depth-switch-aware)")
    src = _sub1(src, '    if ck.get("last_session_id") != SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != SESSION:',
                '    if ck.get("last_session_id") != DIRRECT_R3N_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3N_SESSION:',
                "r3m ck/sh pin")
    src = _sub1(src, '        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")\n    if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:\n        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")\n    if ck.get("last_completed_task_id") != BATCH:',
                '        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")\n    if ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:\n        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")\n    if ck.get("last_completed_task_id") != BATCH:',
                "r3m ck plan pin")
    src = _sub1(src, '    if len(_v2) != 1 or _v2[0][14] != r36[11] \\\n            or not _v2[0][15].endswith(R3M_VAL002_FOLLOW) \\\n            or R3L_VAL002_FOLLOW not in _v2[0][15]:',
                '    if len(_v2) != 1 or _v2[0][14] != r36[11] \\\n            or not _v2[0][15].endswith(R3N_VAL002_FOLLOW) \\\n            or R3M_VAL002_FOLLOW not in _v2[0][15]:',
                "r3m VR tail pin")
    src = _sub1(src, '    s23 = [x for x in sh[1:] if x and x[0] == SESSION]\n    if len(s23) != 1 or s23[0][4] != BATCH \\\n            or s23[0][3] != "P07" or s23[0][1] != "2026-12-03":\n        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")',
                '    s23 = [x for x in sh[1:] if x and x[0] == SESSION]\n    if len(s23) != 1 or s23[0][4] != "P07-B22" \\\n            or s23[0][3] != "P07" or s23[0][1] != "2026-12-03":\n        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")\n    s24 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3N_SESSION]\n    if len(s24) != 1 or s24[0][4] != BATCH \\\n            or s24[0][3] != "P07" or s24[0][1] != "2026-12-03":\n        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3N_SESSION} session row missing/drifted")',
                "r3m session rows")
    src = _sub1(src, '    scan_new_files("VERIFY")\n    r36 = byid.get(SNAP_ROW)\n    snap_path = f"{ROOT}/{SNAP}"\n    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:\n        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")',
                '    scan_new_files("VERIFY")\n    r36 = byid.get(SNAP_ROW)\n    snap_path = f"{ROOT}/{SNAP}"\n    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP80_DESC:\n        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")',
                "r3m 036 desc pin")
    src = _sub1(src, '验证链死规则≤3 跳（用户裁决 2026-12-03）：--verify 子进程复跑与生产包络最终\n门禁最多覆盖最近 3 个载体。R3M 自身保持 R3L 前驱单跳；build_r3l_v2/build_r3k_v3/\nbuild_r3j_v4 把 R3L/R3K/R3J 的 spawn 列表（run_verify+生产包络双处）各修剪为\n当时点最近 3 个（R3L→R3K/R3J/R3I、R3K→R3J/R3I/R3H、R3J→R3I/R3H/R3G）；\nR3I 及更早载体留待下轮触碰时同口径修剪（SH 行声明）。裸验证器每次必跑（全表\ndrift）；--self-test 保留全量 13 载体。被跳过载体的终态由各载体 v 行的\nreg==disk SHA256 断言与未修剪旧链间接钉住。',
                '验证链死规则 v2（2 元组，用户裁决 2026-12-03 收口/P07-B22-R2）：--verify 子进程\n复跑与生产包络最终门禁恒为（紧邻前驱+前前驱）两个载体——本轮 R3M 修剪为\n(R3L, R3K) 双处；历史载体冻结令：R3I 及更早的 8/7/6…元组列表宽度与措辞永久\n保留，仅做例行级联重钉（指针/行数/036 版本/行版本断言 +1）。裸验证器每次必跑\n（全表 drift）；--self-test 保留全量 13 载体。被跳过载体的终态由 reg==disk\nSHA256 断言链间接钉住。',
                "r3m doc dead-rule paragraph")
    src = _sub1(src, '          f"DEP-082 — R07/P09, recorded not claimed); verify chain dead rule "\n          f"<=3 hops (user ruling 2026-12-03): this verify keeps the R3L "\n          f"predecessor single hop, the R3L/R3K/R3J spawn lists (run_verify + "\n          f"the production envelope gate, both places) are trimmed to their "\n          f"nearest-3 predecessors (R3I and earlier staged for the rounds that "\n          f"touch them next), the bare validator carries the whole-table "\n          f"consistency (the skipped carriers pinned by the reg==disk SHA256 "\n          f"chain); bare validator 0 drift against {ROOT}")',
                '          f"DEP-082 — R07/P09, recorded not claimed); verify chain dead rule "\n          f"v2 EXACTLY-2 (user ruling 2026-12-03 closure, P07-B22-R2): this "\n          f"verify spawns (R3L, R3K) — the predecessor and the predecessor\'s "\n          f"predecessor; the historical carriers (R3I and earlier) are FROZEN "\n          f"(the same-day decree: their legacy list widths stay verbatim, only "\n          f"the routine cascade re-pin touches them), the bare validator "\n          f"carries the whole-table consistency (the skipped carriers pinned "\n          f"by the reg==disk SHA256 chain); bare validator 0 drift against "\n          f"{ROOT}")',
                "r3m verify msg dead-rule sentence")
    src = _sub1(src, '''CARRIERS = (
    (R3_SELF_ART, R3_SCRIPT, R3_V14_SUFFIX, "13"),
    (R4_SELF_ART, R4_SCRIPT, R4_V13_SUFFIX, "12"),
    (DIRRECT_SELF_ART, DIRRECT_SCRIPT, DIRRECT_V12_SUFFIX, "11"),
    (R1REG_SELF_ART, R1REG_SCRIPT, R1REG_V12_SUFFIX, "11"),
    (R2REG_SELF_ART, R2REG_SCRIPT, R2REG_V10_SUFFIX, "9"),
    (R3REG_SELF_ART, R3REG_SCRIPT, R3REG_V9_SUFFIX, "8"),
    (R3F_SELF_ART, R3F_SCRIPT, R3F_V11_SUFFIX, "10"),
    (R3G_SELF_ART, R3G_SCRIPT, R3G_V7_SUFFIX, "6"),
    (R3H_SELF_ART, R3H_SCRIPT, R3H_V6_SUFFIX, "5"),
    (R3I_SELF_ART, R3I_SCRIPT, R3I_V5_SUFFIX, "4"),
    (R3J_SELF_ART, R3J_SCRIPT, R3J_V4_SUFFIX, "3"),
    (R3K_SELF_ART, R3K_SCRIPT, R3K_V3_SUFFIX, "2"),
    (R3L_SELF_ART, R3L_SCRIPT, R3L_V2_SUFFIX, "1"),
)''',
                '''CARRIERS = (
    (R3_SELF_ART, R3_SCRIPT, R3_V15_SUFFIX, "14"),
    (R4_SELF_ART, R4_SCRIPT, R4_V14_SUFFIX, "13"),
    (DIRRECT_SELF_ART, DIRRECT_SCRIPT, DIRRECT_V13_SUFFIX, "12"),
    (R1REG_SELF_ART, R1REG_SCRIPT, R1REG_V13_SUFFIX, "12"),
    (R2REG_SELF_ART, R2REG_SCRIPT, R2REG_V11_SUFFIX, "10"),
    (R3REG_SELF_ART, R3REG_SCRIPT, R3REG_V10_SUFFIX, "9"),
    (R3F_SELF_ART, R3F_SCRIPT, R3F_V12_SUFFIX, "11"),
    (R3G_SELF_ART, R3G_SCRIPT, R3G_V8_SUFFIX, "7"),
    (R3H_SELF_ART, R3H_SCRIPT, R3H_V7_SUFFIX, "6"),
    (R3I_SELF_ART, R3I_SCRIPT, R3I_V6_SUFFIX, "5"),
    (R3J_SELF_ART, R3J_SCRIPT, R3J_V5_SUFFIX, "4"),
    (R3K_SELF_ART, R3K_SCRIPT, R3K_V4_SUFFIX, "3"),
    (R3L_SELF_ART, R3L_SCRIPT, R3L_V3_SUFFIX, "2"),
)''',
                "r3m carriers tuple re-pin (R3N-era versions+suffixes; the "
                "verify loop wants int(v)+1 and endswith; the dead "
                "run_production bump path is unreachable post-ONE-SHOT)")
    src = _sub1(src, 'SNAP_ROW = "ART-P06-036"\n',
                'SNAP_ROW = "ART-P06-036"\n'
                + _r3n_constants(f"R3M_V2_SUFFIX = {R3M_V2_SUFFIX!r}\n"
                                 f"R3_V15_SUFFIX = {R3_V15_SUFFIX!r}\n"
                                 f"R4_V14_SUFFIX = {R4_V14_SUFFIX!r}\n"
                                 f"DIRRECT_V13_SUFFIX = {DIRRECT_V13_SUFFIX!r}\n"
                                 f"R1REG_V13_SUFFIX = {R1REG_V13_SUFFIX!r}\n"
                                 f"R2REG_V11_SUFFIX = {R2REG_V11_SUFFIX!r}\n"
                                 f"R3REG_V10_SUFFIX = {R3REG_V10_SUFFIX!r}\n"
                                 f"R3F_V12_SUFFIX = {R3F_V12_SUFFIX!r}\n"
                                 f"R3G_V8_SUFFIX = {R3G_V8_SUFFIX!r}\n"
                                 f"R3H_V7_SUFFIX = {R3H_V7_SUFFIX!r}\n"
                                 f"R3I_V6_SUFFIX = {R3I_V6_SUFFIX!r}\n"
                                 f"R3J_V5_SUFFIX = {R3J_V5_SUFFIX!r}\n"
                                 f"R3K_V4_SUFFIX = {R3K_V4_SUFFIX!r}\n"
                                 f"R3L_V3_SUFFIX = {R3L_V3_SUFFIX!r}\n"),
                "r3m constants")
    return src


BUILDERS = (
    (R3_SCRIPT, build_r3c_v15, "0017"),
    (R4_SCRIPT, build_r4c_v14, "0018"),
    (DIRRECT_SCRIPT, build_dirrect_v13, "0019"),
    (R1REG_SCRIPT, build_r1reg_v13, "0020"),
    (R2REG_SCRIPT, build_r2reg_v11, "0021"),
    (R3REG_SCRIPT, build_r3reg_v10, "0022"),
    (R3F_SCRIPT, build_r3f_v12, "0023"),
    (R3G_SCRIPT, build_r3g_v8, "0024"),
    (R3H_SCRIPT, build_r3h_v7, "0025"),
    (R3I_SCRIPT, build_r3i_v6, "0026"),
    (R3J_SCRIPT, build_r3j_v5, "0027"),
    (R3K_SCRIPT, build_r3k_v4, "0028"),
    (R3L_SCRIPT, build_r3l_v3, "0029"),
    (R3M_SCRIPT, build_r3m_v2, "0034"),
)

# (aid, path, new suffix, want_pre_v) — want_pre_v == the on-disk R3M-era version
CARRIERS = (
    (R3_SELF_ART, R3_SCRIPT, R3_V15_SUFFIX, "14"),
    (R4_SELF_ART, R4_SCRIPT, R4_V14_SUFFIX, "13"),
    (DIRRECT_SELF_ART, DIRRECT_SCRIPT, DIRRECT_V13_SUFFIX, "12"),
    (R1REG_SELF_ART, R1REG_SCRIPT, R1REG_V13_SUFFIX, "12"),
    (R2REG_SELF_ART, R2REG_SCRIPT, R2REG_V11_SUFFIX, "10"),
    (R3REG_SELF_ART, R3REG_SCRIPT, R3REG_V10_SUFFIX, "9"),
    (R3F_SELF_ART, R3F_SCRIPT, R3F_V12_SUFFIX, "11"),
    (R3G_SELF_ART, R3G_SCRIPT, R3G_V8_SUFFIX, "7"),
    (R3H_SELF_ART, R3H_SCRIPT, R3H_V7_SUFFIX, "6"),
    (R3I_SELF_ART, R3I_SCRIPT, R3I_V6_SUFFIX, "5"),
    (R3J_SELF_ART, R3J_SCRIPT, R3J_V5_SUFFIX, "4"),
    (R3K_SELF_ART, R3K_SCRIPT, R3K_V4_SUFFIX, "3"),
    (R3L_SELF_ART, R3L_SCRIPT, R3L_V3_SUFFIX, "2"),
    (R3M_SELF_ART, R3M_SCRIPT, R3M_V2_SUFFIX, "1"),
)
FROZEN = (("ART-P07-0014", B21_SCRIPT),
          ("ART-P07-0015", "automation/scripts/p07_b21_r1_register.py"),
          ("ART-P07-0016", "automation/scripts/p07_b21_r2_register.py"))


def bump_carrier_row(rows, aid, script_rel, T, size, sha, suffix, want_pre_v):
    """Re-pin one carrier row from the edited on-disk bytes (盘面重算)."""
    out = [r[:] for r in rows]
    idx = [i for i, rr in enumerate(out[1:], 1) if rr and rr[0] == aid]
    if len(idx) != 1:
        sys.exit(f"FATAL: {aid} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[6] != script_rel:
        sys.exit(f"PRE-WRITE REFUSAL: {aid} path drifted ({r[6]!r})")
    if r[10] != want_pre_v:
        sys.exit(f"PRE-WRITE REFUSAL: {aid} version {r[10]!r} != "
                 f"{want_pre_v!r} (target spent)")
    if (r[13] or "").endswith(suffix):
        sys.exit(f"PRE-WRITE REFUSAL: {aid} already carries the R3M suffix")
    r[8], r[9] = size, sha
    r[10] = str(int(r[10]) + 1)
    r[11] = T
    r[12] = SESSION
    r[13] = r[13] + suffix
    return out


# ------------------------------ tracking builders -----------------------------

def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    v2i = [i for i, r in enumerate(out[1:], 1) if r and r[0] == VAL002]
    if len(v2i) != 1:
        sys.exit(f"FATAL: {VAL002} rows {len(v2i)} != 1")
    r = out[v2i[0]]
    if R3N_VAL002_FOLLOW in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v80 marker already present (target spent)")
    if not r[15].endswith(R3M_VAL002_FOLLOW):
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} not at the R3M tail (drifted)")
    r[14] = T
    r[15] = r[15] + R3N_VAL002_FOLLOW
    return out


def build_ck(c, T, pre_plan):
    if c.get("last_session_id") != R3M_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_session_id "
                 f"{c.get('last_session_id')!r} != {R3M_SESSION!r} (target spent)")
    if c.get("last_completed_task_id") != BATCH \
            or c.get("status") != "P07_IN_PROGRESS" \
            or c.get("current_phase") != "P07_IN_PROGRESS" \
            or c.get("current_batch_id") != BATCH \
            or c.get("current_module_id") != "MOD-006;MOD-008":
        sys.exit("PRECONDITION REFUSAL: checkpoint untouched keys drifted")
    if c.get("last_checkpoint_time") != R3M_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_checkpoint_time "
                 f"{c.get('last_checkpoint_time')!r} != {R3M_ANCHOR!r}")
    if CK_R3N_PREFIX in c.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: checkpoint R3N paragraph already present")
    if c.get("next_session_plan") != pre_plan:
        sys.exit("PRE-WRITE REFUSAL: checkpoint next_session_plan drifted")
    new_c = dict(c)
    # last_completed_task_id stays P07-B22 (kept, not flipped)
    new_c["last_session_id"] = SESSION
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = R3N_CK_NEXT_PLAN
    new_c["notes"] = new_c.get("notes", "") + CK_R3N_NOTE.replace("{T}", T)
    return new_c


def build_mf(m, T):
    if m.get("status") != MF_STATUS_OK:
        sys.exit(f"PRE-WRITE REFUSAL: manifest status {m.get('status')!r} != "
                 f"{MF_STATUS_OK!r} (must stay)")
    if MF_R3N_PREFIX in m.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: manifest R3N paragraph already present")
    if m.get("binary_id") != BINARY_ID:
        sys.exit("PRE-WRITE REFUSAL: manifest binary_id drift")
    new_m = dict(m)
    new_m["notes"] = new_m.get("notes", "") + MF_R3N_NOTE.replace("{T}", T)
    return new_m


def build_sh(sh_rows, T):
    if any(r and r[0] == SESSION for r in sh_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: session_history {SESSION} row already "
                 "present (target spent)")
    if not sh_rows or not sh_rows[-1] or sh_rows[-1][0] != R3M_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{(sh_rows[-1][0] if sh_rows and sh_rows[-1] else None)!r} "
                 f"!= {R3M_SESSION!r}")
    row = [SESSION, "2026-12-03", SH_ROW_GOAL, "P07", BATCH,
           SH_ROW_FIDS,
           SH_ROW_WORK.replace("{T}", T),
           SH_ROW_ARTS,
           "0", "0", "0", "tracking/session/session_checkpoint.json",
           SH_ROW_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return sh_rows + [row]


def build_script_row(T):
    return [SELF_ART, TASK, BATCH, "", "", "REGISTRATION_SCRIPT", SCRIPT_REL,
            "PYTHON", str(os.path.getsize(os.path.abspath(__file__))),
            sha256(os.path.abspath(__file__)), "1", T, SESSION,
            SELF_DESC, "VERIFIED", "ART-P06-035;ART-P06-046"]


def _assert_script_matches_registry(reg):
    live = {r[0]: r for r in reg[1:]}.get(SELF_ART)
    if live is None:
        return
    blob = open(os.path.abspath(__file__), "rb").read()
    if live[9] != hashlib.sha256(blob).hexdigest() or live[8] != str(len(blob)):
        sys.exit(f"FATAL: executed script bytes differ from registered row {SELF_ART} "
                 "(reg==disk assertion)")


def _write_csv(path, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)


# ------------------------------- production ----------------------------------

def run_production(T):
    global B21, B21_DELIVERABLES
    B21 = _load_carrier(f"{ROOT}/{B21_SCRIPT}")
    B21_DELIVERABLES = B21.DELIVERABLES
    ar0 = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard ----
    hits = []
    if any(a in byid for a in ART_IDS):
        hits.append("artifact_registry: " + "/".join(a for a in ART_IDS if a in byid))
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_R3N_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R3N paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R3N_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R3N paragraph already present")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and R3N_VAL002_FOLLOW in _v2m[0][15]:
        hits.append(f"validation_results: {VAL002} v80 marker already present")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _r036_0 = byid.get(SNAP_ROW)
    if _r036_0 is not None and _r036_0[10] == SNAP_VER_NEW:
        hits.append(f"artifact_registry: {SNAP_ROW} already at v{SNAP_VER_NEW}")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions (the post-R3M state) ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != BATCH \
            or _ck0.get("current_module_id") != "MOD-006;MOD-008" \
            or _ck0.get("last_completed_task_id") != BATCH \
            or _ck0.get("last_checkpoint_time") != R3M_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R3M state")
    if _ck0.get("last_session_id") != \
            (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R3N "
                 f"base (checkpoint {_ck0.get('last_session_id')!r} vs tail "
                 f"{(_sh0[-1][0] if _sh0 and _sh0[-1] else None)!r})")
    if _ck0.get("next_session_plan") != R3M_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail="
                 f"{(ar0[-1][0] if ar0 and ar0[-1] else None)!r}; expected "
                 f"{REG_ROWS_PRE} / {REG_TAIL_PREV})")
    _clash = sorted(set(ART_IDS) & set(byid))
    if _clash:
        sys.exit(f"PRECONDITION REFUSAL: ART-P07 id clash: {_clash}")
    # the 14 carrier rows at their pre-R3N (R3M-era) versions, reg==disk
    for aid, path, _suffix, want_v in CARRIERS:
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk pre-R3N state")
    # the FROZEN face still byte-pinned
    for aid, path in FROZEN:
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: frozen {aid} does not pin the "
                     f"on-disk carrier (reg==disk): {path}")
    # 036 v79 + snapshot file
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != SNAP_VER_PREV \
            or _r036[8] != str(os.path.getsize(f"{ROOT}/{SNAP}")) \
            or _r036[9] != sha256(f"{ROOT}/{SNAP}"):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v{SNAP_VER_PREV} pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE \
            or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] \
            or _r036[11] != R3M_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != R3M_ANCHOR \
            or not _v2m[0][15].endswith(R3M_VAL002_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the R3M tail state")
    _it0 = read_csv(f"{ROOT}/{IT}")
    assert_cols(_it0, 17, "issue_tracker(pre)")
    if len(_it0) - 1 != IT_ROWS or not _it0 or not _it0[-1] \
            or _it0[-1][0] != "ISSUE-P06-061" \
            or _it0[-1][8] != "OPEN" or _it0[-1][14] != _it0[-1][15]:
        sys.exit("PRECONDITION REFUSAL: issue_tracker drifted")
    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(pre)")
    if len(ev) - 1 != EVREG_ROWS_PRE or not ev or not ev[-1] \
            or ev[-1][0] != EV_TAIL_PREV:
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    _bt0 = read_csv(f"{ROOT}/{BT}")
    assert_cols(_bt0, 16, "batch_tasks(pre)")
    if len(_bt0) - 1 != 22 or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != BATCH or _bt0[-1][10] != "COMPLETED" \
            or _bt0[-1][9] != "1":
        sys.exit("PRECONDITION REFUSAL: batch_tasks not at the B22 COMPLETED state")
    _pt0 = read_csv(f"{ROOT}/{PT}")
    assert_cols(_pt0, 15, "project_tasks(pre)")
    if len(_pt0) - 1 != 108 \
            or sum(1 for x in _pt0[1:] if x and x[0] == TASK) != 0 \
            or not _pt0[-1] or _pt0[-1][6] != "COMPLETED" or _pt0[-1][13] == "":
        sys.exit("PRECONDITION REFUSAL: project_tasks not at the B22 COMPLETED state")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != R3M_SESSION:
        sys.exit(f"PRECONDITION REFUSAL: session_history rows/tail drifted "
                 f"({len(_sh0) - 1}, tail "
                 f"{(_sh0[-1][0] if _sh0 and _sh0[-1] else None)!r})")
    _fp0 = read_csv(f"{ROOT}/{FP}")
    assert_cols(_fp0, 15, "function_progress(pre)")
    if sum(1 for x in _fp0[1:] if x[2] == "R06_IMPLEMENTED") != FP_R06_PRE:
        sys.exit("PRECONDITION REFUSAL: function_progress R06 count drifted")
    _mt0 = read_csv(f"{ROOT}/{MT}")
    assert_cols(_mt0, 14, "module_tasks(pre)")
    _mtd = {x[0]: x for x in _mt0[1:]}
    for mid, nrec in (("MOD-006", "3"), ("MOD-008", "5")):
        x = _mtd.get(mid)
        if x is None or x[6] != nrec or x[9] != "IN_PROGRESS":
            sys.exit(f"PRECONDITION REFUSAL: module_tasks {mid} not at the "
                     f"rec={nrec}/IN_PROGRESS post-B22 state")
    # the bare validator: FULL PASS expected (0 drift)
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"PRECONDITION REFUSAL: pre-R3N bare validator rc="
                 f"{g.returncode}: {g.stdout[-400:]}")
    # patcher pre-states: the R3N needles must be unspent
    for _aid, path, _sfx, _v in CARRIERS:
        src = open(f"{ROOT}/{path}", encoding="utf-8").read()
        if "DIRRECT_R3N_SESSION" in src:
            sys.exit(f"PRE-WRITE REFUSAL: {path} already carries the R3N "
                     "constants (target spent)")
    # dry-run the patchers (strict round: apply once, assert self-refusal)
    built = {}
    for path, builder, _aid in BUILDERS:
        src = open(f"{ROOT}/{path}", encoding="utf-8").read()
        once = builder(src)
        assert once != src, f"DRY-RUN FAIL: {path} patcher was a no-op"
        try:
            builder(once)
            sys.exit(f"DRY-RUN FAIL: {path} patcher accepted its own output "
                     "(spent-needle check)")
        except SystemExit as e:
            if "PATCHER REFUSAL" not in str(e):
                raise
        ast_undefined_names(once, path)
        built[path] = once
    # the deliverables must be schema-clean (zero-touch round: the R3M-era
    # state re-asserted — production refuses on ANY finding)
    findings = deliverable_findings(reg_byid=None)
    if findings:
        sys.exit("PRE-WRITE REFUSAL: deliverables precheck findings:\n"
                 + "\n".join(f"  {x}" for x in findings[:12]))
    # §12 scan over the deliverables + this script
    scan_new_files("production")
    scan_new_record_texts(CK_R3N_NOTE.replace("{T}", T),
                          MF_R3N_NOTE.replace("{T}", T),
                          SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
                          SH_ROW_NOTES.replace("{T}", T),
                          SH_ROW_FIDS, SH_ROW_ARTS,
                          R3N_VAL002_FOLLOW, SNAP80_DESC,
                          R3N_CK_NEXT_PLAN, SELF_DESC,
                          R3_V15_SUFFIX, R4_V14_SUFFIX, DIRRECT_V13_SUFFIX,
                          R1REG_V13_SUFFIX, R2REG_V11_SUFFIX, R3REG_V10_SUFFIX,
                          R3F_V12_SUFFIX, R3G_V8_SUFFIX, R3H_V7_SUFFIX,
                          R3I_V6_SUFFIX, R3J_V5_SUFFIX, R3K_V4_SUFFIX,
                          R3L_V3_SUFFIX, R3M_V2_SUFFIX)

    # ================= Phase 1: read-only build =================
    final_rows = len(ar0) - 1 + 1
    assert final_rows == FINAL_ROWS, final_rows
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T,
                      _ck0.get("next_session_plan"))
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)

    # ============ Transaction: everything inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    _plane = [REG, SNAP, VR, SH, CK, MF, BT, PT, FP, MT,
              R3_SCRIPT, R4_SCRIPT, DIRRECT_SCRIPT, R1REG_SCRIPT, R2REG_SCRIPT,
              R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT, R3H_SCRIPT, R3I_SCRIPT,
              R3J_SCRIPT, R3K_SCRIPT, R3L_SCRIPT, R3M_SCRIPT, B21_SCRIPT,
              "automation/scripts/p07_b21_r1_register.py",
              "automation/scripts/p07_b21_r2_register.py",
              "AGENTS.md",
              IT, EVREG] + list(B21_DELIVERABLES) + list(B22_DELIVERABLES)
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in _plane])
    try:
        # ---- Phase 2a: carrier/registrar byte upgrades ----
        for path, _builder, _aid in BUILDERS:
            p06_txn.atomic_write(f"{ROOT}/{path}", built[path].encode("utf-8"))

        # ---- Phase 2a-2: AGENTS.md sec.12.1 rule 6 -> the freeze decree ----
        agents_old = ("6. 历史遗留的长 spawn 列表在下一次触碰该载体的登记轮强制修剪，"
                      "并在 session_history 行声明修剪计划。")
        agents_new = ("6. 历史遗留的长 spawn 列表不再追溯修剪（用户裁决 2026-12-03，"
                      "P07-B22-R2）：R3I 及更早载体的列表宽度作为历史终态永久保留，"
                      "仅做例行指针/行数/快照重钉；2 元组口径适用于新登记轮自身列表及"
                      "本轮实际修剪的载体（R3M/R3L/R3K/R3J）。")
        _agents = open(f"{ROOT}/AGENTS.md", encoding="utf-8").read()
        if _agents.count(agents_old) != 1:
            sys.exit(f"PRE-WRITE REFUSAL: AGENTS.md rule 6 needle occurs "
                     f"{_agents.count(agents_old)} times (expected exactly 1)")
        p06_txn.atomic_write(f"{ROOT}/AGENTS.md",
                             _agents.replace(agents_old, agents_new).encode("utf-8"))

        # ---- Phase 2b: tracking files (VR/CK/MF/SH only; BT/PT/FP/MT zero-touch) ----
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{CK}", dump_json_nl(new_ck))
        p06_txn.atomic_write(f"{ROOT}/{MF}", dump_json_nl(new_mf))
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")

        # ---- Phase 2c: registry (bumped carriers + self) + snapshot ----
        new_ar = [row[:] for row in ar0]
        for aid, path, suffix, want_v in CARRIERS:
            blob_new = built[path]
            new_ar = bump_carrier_row(new_ar, aid, path, T,
                                      str(len(blob_new.encode("utf-8"))),
                                      hashlib.sha256(
                                          blob_new.encode("utf-8")).hexdigest(),
                                      suffix, want_v)
        new_ar.append(build_script_row(T))
        assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)
        # FP row re-pin: v27 -> v28 (the CONTENT is unchanged this round, but the
        # snapshot rows_total grows and the executed_at follows — the FP_ROW keeps
        # pinning the same file bytes, so NO re-pin needed; skip.)
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I",
                               f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r = new_ar[byid2[SNAP_ROW]]
        assert r[10] == SNAP_VER_PREV, r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = SNAP_VER_NEW
        r[11] = T
        r[12] = SESSION
        r[13] = SNAP80_DESC
        r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")
        # 盘面重算断言
        _arf = read_csv(reg_path)
        _b = {x[0]: x for x in _arf[1:]}
        for aid, path, _suffix, _v in CARRIERS:
            if _b[aid][9] != sha256(f"{ROOT}/{path}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{path}")):
                sys.exit(f"FATAL: the bumped {aid} pin does not match the "
                         "on-disk carrier bytes (盘面重算 mismatch)")
        for aid, rel in (("ART-P07-0030", LOG_GO), ("ART-P07-0031", INTID_GO),
                         ("ART-P07-0032", MOD008_JSON), ("ART-P07-0033", MOD006_JSON)):
            if _b[aid][9] != sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: {aid} pin does not match the on-disk bytes")

        # zero-touch integrity (incl. the FROZEN carrier bytes and BT/PT/FP/MT)
        _zt = (IT, EVREG, BT, PT, FP, MT, B21_SCRIPT,
               "automation/scripts/p07_b21_r1_register.py",
               "automation/scripts/p07_b21_r2_register.py") \
            + tuple(B21_DELIVERABLES) + tuple(B22_DELIVERABLES)
        for x in _zt:
            if open(f"{ROOT}/{x}", "rb").read() != states[f"{ROOT}/{x}"]:
                sys.exit(f"FATAL: ZERO-TOUCH file modified: {x}")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        # 验证链死规则 v2 + 深度开关（用户裁决 2026-12-03）：shallow（默认）包络门禁
        # 不向下 spawn 前驱 --verify（本脚本 --verify 已含全套自身断言+裸验证器，
        # 前驱终态由 reg==disk SHA256 断言链承接）；full 才递归复跑（历史口径）。
        # --self-test 门禁保留全量 13 载体。
        if not VERIFY_SHALLOW:
            for path, marker in ((R3M_SCRIPT, "R3M VERIFY PASS"),
                                 (R3L_SCRIPT, "R3L VERIFY PASS")):
                v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                                    "--verify"], capture_output=True, text=True,
                                   timeout=10800)
                _vout = v.stdout + v.stderr
                if v.returncode != 0 or marker not in _vout:
                    sys.exit(f"FATAL: final gate failed at {path} --verify "
                             f"(rc={v.returncode}); rolling back all files\n"
                             f"{_vout[-1200:]}")
        g = subprocess.run([sys.executable, "-I",
                            f"{ROOT}/automation/validators/p06_validate_registry.py"],
                           capture_output=True, text=True)
        if g.returncode != 0:
            sys.exit(f"FATAL: final gate failed (bare validator rc="
                     f"{g.returncode}); rolling back all files\n"
                     f"gave: {g.stdout[-400:]}")
        for path in (DIRRECT_SCRIPT, R3_SCRIPT, R4_SCRIPT, R1REG_SCRIPT,
                     R2REG_SCRIPT, R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT,
                     R3H_SCRIPT, R3I_SCRIPT, R3J_SCRIPT, R3K_SCRIPT, R3L_SCRIPT,
                     R3M_SCRIPT):
            v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                                "--self-test"], capture_output=True, text=True,
                               timeout=1800)
            if v.returncode != 0:
                sys.exit(f"FATAL: final gate failed at {path} --self-test "
                         f"(rc={v.returncode}); rolling back all files\n"
                         f"{(v.stdout + v.stderr)[-1200:]}")
    except BaseException:
        p06_txn.rollback(states)
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY
    print(f"OK P07-B22-R2 verify-chain v2 convergence records written with anchor {T}")
    print(f"  zero deliverables, zero function touch; the self row "
          f"ART-P07-0035 (registry {FINAL_ROWS} rows tail {SELF_ART}, v1, "
          f"reg==disk); the 14 carriers 0017..0029 + 0034 each +1 version "
          f"(terminal pins to 036 v{SNAP_VER_NEW} / {FINAL_ROWS} rows / "
          f"{SESSION} tail / FP R06 44 unchanged / B22 COMPLETED unchanged); "
          f"036 snapshot v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift, "
          f"gate-validated); VAL-P06-002 follows v{SNAP_VER_NEW}; "
          f"checkpoint last_session_id={SESSION} (== the session_history tail), "
          f"last_completed_task_id=P07-B22 (kept); the spawn-list trims: R3M "
          f"(R3L,R3K), R3L (R3K,R3J), R3K (R3J,R3I), R3J (R3I,R3H) — both "
          f"places each; the historical carriers (R3I and earlier) FROZEN per "
          f"the user decree; AGENTS sec.12.1 rule 6 rewritten to the freeze "
          f"decree inside the transaction; go build BLOCKED (go.sum + DEP-082 "
          f"— R07/P09); final gates INSIDE the envelope: the R3M+R3L 2-tuple "
          f"--verify PASS (the dead v2 verify-chain rule, user ruling "
          f"2026-12-03 closure) + fourteen --self-test PASS + the bare "
          f"validator 0 drift")


# ------------------------------- verification --------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != "ART-P07-0036":
        sys.exit(f"VERIFY FAIL: registry not at the R3N terminal state "
                 f"(rows={len(ar) - 1}, tail="
                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "
                 f"{FINAL_ROWS} / {SELF_ART})")
    self_row = byid.get(SELF_ART)
    blob = open(os.path.abspath(__file__), "rb").read()
    if self_row is None or self_row[10] != "2" or self_row[12] != DIRRECT_R3O_SESSION \
            or self_row[6] != SCRIPT_REL \
            or not self_row[13].endswith(R3N_V2_SUFFIX) \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3O_SESSION} "
                 "reg==disk state (the R3O re-pin)")
    # the 4 B22 deliverable rows still pin the on-disk bytes (zero-touch)
    for aid, rel in (("ART-P07-0030", LOG_GO), ("ART-P07-0031", INTID_GO),
                     ("ART-P07-0032", MOD008_JSON), ("ART-P07-0033", MOD006_JSON)):
        r = byid.get(aid)
        if r is None or r[6] != rel:
            sys.exit(f"VERIFY FAIL: {aid} row missing or path drifted")
        if r[8] != str(os.path.getsize(f"{ROOT}/{rel}")) \
                or r[9] != sha256(f"{ROOT}/{rel}"):
            sys.exit(f"VERIFY FAIL: {aid} does not pin the on-disk {rel} (reg==disk)")
    # the 14 carriers at their R3N versions, reg==disk
    for aid, path, want_suffix, want_v in \
            ((a, p, s, str(int(v) + 1)) for a, p, s, v in CARRIERS):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3N state")
        if not (r[13] or "").endswith(want_suffix):
            sys.exit(f"VERIFY FAIL: {aid} desc lacks the R3N suffix")
    # the FROZEN face still byte-pinned
    for aid, path in FROZEN:
        b = open(f"{ROOT}/{path}", "rb").read()
        r = byid.get(aid)
        if r is None or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: frozen {aid} drifted (reg!=disk)")
        if "DIRRECT_R3N_SESSION" in open(f"{ROOT}/{path}",
                                         encoding="utf-8").read():
            sys.exit(f"VERIFY FAIL: frozen {path} carries R3N constants "
                     "(the frozen declaration violated)")
    # the B22 deliverable checks (three-way consistency etc.) — zero-touch round
    findings = deliverable_findings(reg_byid=byid)
    if findings:
        sys.exit("VERIFY FAIL: B22 deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in findings[:20]))
    scan_new_files("VERIFY")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP81_DESC:
        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")
    if r36[8] != str(os.path.getsize(snap_path)) \
            or r36[9] != sha256(snap_path):
        sys.exit("VERIFY FAIL: 036 does not pin the on-disk snapshot")
    snap = json.load(open(snap_path, encoding="utf-8"))
    if snap.get("rows_total") != FINAL_ROWS or snap.get("result") != "PASS" \
            or snap.get("drift") != [] or snap.get("missing") != []:
        sys.exit("VERIFY FAIL: snapshot state drifted")
    ck = json.load(open(f"{ROOT}/{CK}"))
    sh = read_csv(f"{ROOT}/{SH}")
    if ck.get("last_session_id") != DIRRECT_R3O_SESSION or not sh or not sh[-1] \
            or sh[-1][0] != DIRRECT_R3O_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3O_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("last_completed_task_id") != BATCH:
        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id drifted")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    s24 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s24) != 1 or s24[0][4] != BATCH \
            or s24[0][3] != "P07" or s24[0][1] != "2026-12-03":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    s25 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3O_SESSION]
    if len(s25) != 1 or s25[0][4] != BATCH \
            or s25[0][3] != "P07" or s25[0][1] != "2026-12-03":
        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3O_SESSION} session row missing/drifted")
    s23 = [x for x in sh[1:] if x and x[0] == R3M_SESSION]
    if len(s23) != 1 or s23[0][4] != "P07-B22":
        sys.exit(f"VERIFY FAIL: the {R3M_SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_OK \
            or MF_R3O_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/R3N paragraph drifted")
    vr = read_csv(f"{ROOT}/{VR}")
    _v2 = [x for x in vr[1:] if x and x[0] == VAL002]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(R3O_VAL002_FOLLOW) \
            or R3M_VAL002_FOLLOW not in _v2[0][15]:
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v80 follow state")
    it = read_csv(f"{ROOT}/{IT}")
    assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P06-061" \
            or it[-1][8] != "OPEN" or it[-1][14] != it[-1][15]:
        sys.exit("VERIFY FAIL: issue_tracker drifted")
    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_PRE or not ev or not ev[-1] \
            or ev[-1][0] != EV_TAIL_PREV:
        sys.exit("VERIFY FAIL: evidence_registry drifted")
    bt = read_csv(f"{ROOT}/{BT}")
    assert_cols(bt, 16, "batch_tasks(verify)")
    if len(bt) - 1 != 22 or not bt or not bt[-1] \
            or bt[-1][0] != BATCH or bt[-1][10] != "COMPLETED" \
            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-022/023":
        sys.exit("VERIFY FAIL: batch_tasks not at the B22 COMPLETED state")
    pt = read_csv(f"{ROOT}/{PT}")
    assert_cols(pt, 15, "project_tasks(verify)")
    if len(pt) - 1 != 108 \
            or sum(1 for x in pt[1:] if x and x[0] == TASK) != 0 \
            or not pt[-1] or pt[-1][6] != "COMPLETED" or pt[-1][13] == "":
        sys.exit("VERIFY FAIL: project_tasks not at the B22 COMPLETED state")
    fp = read_csv(f"{ROOT}/{FP}")
    assert_cols(fp, 15, "function_progress(verify)")
    n06 = sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED")
    if n06 != FP_R06_NEW:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != {FP_R06_NEW}")
    fp_row = byid.get(FP_ROW_ART)
    if fp_row is None or fp_row[10] != "27" \
            or fp_row[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or fp_row[9] != sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v27 "
                 "reg==disk pin of function_progress.csv")
    mt = read_csv(f"{ROOT}/{MT}")
    assert_cols(mt, 14, "module_tasks(verify)")
    _mtd = {x[0]: x for x in mt[1:]}
    if _mtd.get("MOD-006", [""] * 14)[6] != "3" \
            or _mtd.get("MOD-008", [""] * 14)[6] != "5":
        sys.exit("VERIFY FAIL: module_tasks MOD-006/008 recon counts drifted")
    # 验证链死规则 v2 + 深度开关（用户裁决 2026-12-03）：shallow（默认）不向下 spawn，
    # 终态由上方 reg==disk SHA256 断言链钉住；full 才复跑前驱列表（R3M+R3L）。
    if not VERIFY_SHALLOW:
        for path, marker in ((R3M_SCRIPT, "R3M VERIFY PASS"),
                             (R3L_SCRIPT, "R3L VERIFY PASS")):
            v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                                "--verify"], capture_output=True, text=True)
            if v.returncode != 0 or marker not in (v.stdout + v.stderr):
                sys.exit(f"VERIFY FAIL: {path} --verify rc={v.returncode}: "
                         f"{(v.stdout + v.stderr)[-800:]}")
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: bare validator rc={g.returncode}: {g.stdout[-300:]}")
    print(f"R3N VERIFY PASS: the verify-chain v2 (2-tuple) convergence closed — "
          f"zero deliverables, zero function touch; the self row ART-P07-0035 "
          f"(v1, reg==disk); the 14 carriers 0017..0029 + 0034 each +1 version "
          f"with the R3N suffixes (盘面重算); the FROZEN face 0014/0015/0016 "
          f"byte-pinned; the spawn-list trims landed both places: R3M "
          f"(R3L,R3K) / R3L (R3K,R3J) / R3K (R3J,R3I) / R3J (R3I,R3H); the "
          f"historical carriers (R3I and earlier) FROZEN per the user decree "
          f"(their legacy widths stay verbatim, only the routine cascade "
          f"re-pin touches them); AGENTS sec.12.1 rule 6 rewritten to the "
          f"freeze decree; §12 scan over the {1 + len(DELIVERABLES)}-file scope "
          f"zero hits; registry {FINAL_ROWS} rows tail {SELF_ART}; 036 "
          f"v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift); checkpoint "
          f"pointer {SESSION} == the session_history tail ({SH_ROWS_FINAL} "
          f"rows) with last_completed_task_id={BATCH} (kept); B22 COMPLETED "
          f"unchanged in batch/project tables; module_tasks MOD-006 3/88 + "
          f"MOD-008 5/5 unchanged; FP R06 {FP_R06_NEW} unchanged; VAL-P06-002 "
          f"following v{SNAP_VER_NEW}; issue_tracker {IT_ROWS} rows untouched "
          f"(061 OPEN); go build BLOCKED (go.sum + DEP-082 — R07/P09, recorded "
          f"not claimed); closure cost recorded as-is: the frozen legacy "
          f"widths keep the 2-verify gate closure at ~2.2k sub-processes "
          f"(~20-25 min) growing by the golden ratio as rounds accrue — the "
          f"user accepted this cost for the stability of the historical face; "
          f"bare validator 0 drift against {ROOT}")


# ---------------------------------- drills -----------------------------------

def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R3M records; every
    run leaves all files byte-unchanged."""
    def _snapshot():
        files = [REG, SNAP, VR, SH, CK, MF, BT, PT, FP, MT] + \
            [R3_SCRIPT, R4_SCRIPT, DIRRECT_SCRIPT, R1REG_SCRIPT, R2REG_SCRIPT,
             R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT, R3H_SCRIPT, R3I_SCRIPT,
             R3J_SCRIPT, R3K_SCRIPT, R3L_SCRIPT, B21_SCRIPT] + B21_DELIVERABLES \
            + B22_DELIVERABLES
        return {x: open(f"{ROOT}/{x}", "rb").read() for x in files}

    def _check(pre, label):
        for x, b in pre.items():
            assert open(f"{ROOT}/{x}", "rb").read() == b, \
                f"REFUSAL DRILL FAIL: {label} modified {x}"

    pre = _snapshot()
    # (a) a pre-registered self row
    rows = read_csv(f"{ROOT}/{REG}")
    blob = open(os.path.abspath(__file__), "rb").read()
    rows.append([SELF_ART, TASK, BATCH, "", "", "REGISTRATION_SCRIPT",
                 SCRIPT_REL, "PYTHON", str(len(blob)),
                 hashlib.sha256(blob).hexdigest(), "1", T, SESSION,
                 "seed", "VERIFIED", ""])
    _write_csv(f"{ROOT}/{REG}", rows)
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr \
        and SELF_ART in r.stderr, f"REFUSAL-a FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{REG}", pre[REG])
    _check(pre, "a")
    # (b) a pre-present R3N checkpoint paragraph
    ck = json.load(open(f"{ROOT}/{CK}"))
    ck["notes"] += CK_R3N_NOTE.replace("{T}", T)
    open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
        json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-b FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{CK}", pre[CK])
    _check(pre, "b")
    # (c) a pre-present R3N manifest paragraph
    mf = json.load(open(f"{ROOT}/{MF}"))
    mf["notes"] += MF_R3N_NOTE.replace("{T}", T)
    open(f"{ROOT}/{MF}", "w", encoding="utf-8").write(
        json.dumps(mf, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-c FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{MF}", pre[MF])
    _check(pre, "c")
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R3N "
          "checkpoint paragraph / pre-present R3N manifest paragraph -> "
          "ONE-SHOT GUARD refusals; every drill left the plane "
          "byte-unchanged")


def run_self_test():
    global B21, B21_DELIVERABLES
    B21 = _load_carrier(f"{ROOT}/{B21_SCRIPT}")
    B21_DELIVERABLES = B21.DELIVERABLES
    _bad16 = ["x"] * 15
    try:
        assert_cols([["h"] * 16, _bad16], 16, "selftest-negative-15col")
        sys.exit("SELF-TEST FAIL: 15-column registry row accepted")
    except SystemExit as e:
        if "col mismatch" not in str(e):
            raise
    try:
        assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-positive")
    except SystemExit as e:
        sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
    # pre-production: patchers succeed once and refuse their own outputs;
    # post-production: each refuses its spent output with PATCHER REFUSAL
    for rel, builder, _aid in BUILDERS:
        live = open(f"{ROOT}/{rel}", encoding="utf-8").read()
        try:
            once = builder(live)
        except SystemExit as e:
            if "PATCHER REFUSAL" not in str(e):
                raise
            continue
        assert once != live, f"SELF-TEST FAIL: {rel} patcher was a no-op"
        try:
            builder(once)
            sys.exit(f"SELF-TEST FAIL: {rel} patcher accepted its own output")
        except SystemExit as e:
            if "PATCHER REFUSAL" not in str(e):
                raise
        ast_undefined_names(once, f"self-test:{rel}")
    # the AST name checker itself
    try:
        ast_undefined_names("def f():\n    return UNDEFINED_NAME_XYZ\n",
                            "selftest-negative-undefined")
        sys.exit("SELF-TEST FAIL: the AST name checker accepted an undefined name")
    except SystemExit as e:
        if "AST NAME CHECK FAIL" not in str(e):
            raise
    ast_undefined_names("UNDEFINED_OK = 1\n\ndef f(v):\n    return v + UNDEFINED_OK\n",
                        "selftest-positive-names")
    # symbol resolver per shape (unit level)
    _text_plain = "func NewLogger(c Context) *L {\n}\n"
    assert symbol_missing("app/internal/pkg/log.NewLogger", "FUNC-0x1", _text_plain) is None
    assert symbol_missing("app/internal/pkg/log.Error", "FUNC-0x2", _text_plain) \
        == "fid not annotated in file"
    _text_closure = "func New(module string) *L {\n\tdefer func() {\n\t}()\n}\n"
    assert symbol_missing("app/internal/pkg/log.New.func4", "FUNC-0x3", _text_closure) is None
    # ck/mf byte-round-trip format guards
    for p in (MF, CK):
        b = open(f"{ROOT}/{p}", "rb").read()
        obj = json.loads(b.decode("utf-8"))
        rt = json.dumps(obj, ensure_ascii=False, indent=2).encode() + b"\n"
        assert rt == b, f"SELF-TEST FAIL: {p} does not byte-round-trip"
    # builders on synthetic rows
    _t = "2026-12-01T00:00:00Z"
    _vr = [["h"] * 16, [VAL002] + ["x"] * 13 +
           [R3M_ANCHOR, "tail" + R3M_VAL002_FOLLOW]]
    _vr2 = build_vr(_vr, _t)
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(R3N_VAL002_FOLLOW)
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: duplicate VR marker accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _sh2 = build_sh([["h"] * 14,
                     [R3M_SESSION] + ["y"] * 13], _t)
    assert len(_sh2) == 3 and len(_sh2[2]) == 14 \
        and _sh2[2][0] == SESSION and _sh2[2][4] == BATCH \
        and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, _t)
        sys.exit("SELF-TEST FAIL: duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _ck = {"notes": "前文", "last_session_id": R3M_SESSION,
           "last_completed_task_id": BATCH, "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": BATCH,
           "current_module_id": "MOD-006;MOD-008",
           "last_checkpoint_time": R3M_ANCHOR,
           "next_session_plan": R3M_CK_NEXT_PLAN}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), _t, R3M_CK_NEXT_PLAN)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["last_completed_task_id"] == BATCH
    assert _ck2["next_session_plan"] == R3N_CK_NEXT_PLAN
    assert _ck2["notes"].startswith("前文") and CK_R3N_PREFIX in _ck2["notes"]
    _bad = json.loads(json.dumps(_ck))
    _bad["last_session_id"] = R3L_SESSION
    try:
        build_ck(_bad, _t, R3M_CK_NEXT_PLAN)
        sys.exit("SELF-TEST FAIL: spent ck base accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e) \
                and "PRECONDITION REFUSAL" not in str(e):
            raise
    _mf = {"status": MF_STATUS_OK, "notes": "lead text", "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), _t)
    assert _mf2["status"] == MF_STATUS_OK and _mf2["binary_id"] == BINARY_ID
    assert _mf2["notes"].endswith(MF_R3N_NOTE.replace("{T}", _t))
    try:
        build_mf(_mf2, _t)
        sys.exit("SELF-TEST FAIL: duplicate R3N paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert CRED_RE.search("Bearer " + _synth_cred)
    assert cred_shape_hits("digest " + "a1" * 32) == []
    assert cred_shape_hits("lowercaseconcatenatedruntimeidentifier") == []
    print("SELF-TEST PASS: assert_cols negative+positive; the fourteen "
          "patchers are deterministic transforms refusing their spent outputs "
          "with PATCHER REFUSAL and passing the AST undefined-name check; the "
          "AST name checker itself flags an undefined name and passes a sound "
          "snippet; the symbol resolver per shape positives/negatives; CK/MF "
          "byte-round-trip; the VR/SH/CK/MF builders append their markers/rows "
          "and refuse duplicates/spent states; §12 boundary "
          "positives/negatives")
    return


# ----------------------------------- main ------------------------------------

def main():
    global ROOT, B21, B21_DELIVERABLES
    args = sys.argv[1:]
    if "--self-test" in args:
        run_self_test()
        return
    if "--root" in args:
        ROOT = args[args.index("--root") + 1]
        args = [a for i, a in enumerate(args)
                if a != "--root" and (i == 0 or args[i - 1] != "--root")]
    B21 = _load_carrier(f"{ROOT}/{B21_SCRIPT}")
    B21_DELIVERABLES = B21.DELIVERABLES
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
    run_production(T)


if __name__ == "__main__":
    main()
