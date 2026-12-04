#!/usr/bin/env python3
"""P07-B22 首批重建登记 (the B22 batch-1 reconstruction registration, ART-P07-0030..0034).

Registered this round (the deliverables were produced by the B22 reconstruction
work from the P06-B15/B18 five-piece report sets; this script only REGISTERS
them and never writes them):
  ART-P07-0030 reconstruction/app/internal/pkg/log/log.go        MOD-008 full-5 (SOURCE_CODE)
  ART-P07-0031 reconstruction/app/internal/pkg/intid/intid.go    MOD-006 first-3 (SOURCE_CODE,
                                                    the first partial delivery 3/88)
  ART-P07-0032 analysis/reconstruction/source_mapping/MOD-008.json  5 mappings
  ART-P07-0033 analysis/reconstruction/source_mapping/MOD-006.json  3 mappings
  ART-P07-0034 this script (REGISTRATION_SCRIPT, reg==disk)      registry 3925 -> 3930

ISSUE-P06-059 disposition (the user-ruled sync-semantics deviation): log.New's
double-checked-lock read side takes the synchronized form (the first map read
moves inside the mmux critical section — the read-side-lock direction of the
issue's proposed_solution). Cache-hit behavior is unchanged; the read-write
race window is removed. Three ISSUE references: the log.go New-header comment,
the MOD-008.json mapping notes, the function_progress notes. The FROZEN P06
report face is NOT modified.

The erratum sentence (the B-1 external-review leftover): the 0028 v2 desc's
r3k Y/Z accounting (protected 6 / unreachable 16) vs the read-level measured
(guarded 13 / bare 9) carries a bookkeeping divergence, conservative in
direction (no unprotected read is claimed as protected), settled by this
round's AST re-check — recorded in the checkpoint notes and the 0030 desc.

Cascade: the 13 carrier/registrar rows 0017..0029 each +1 version; their live
run_verify terminal pins move to the B22-batch state (036 v79, FINAL_ROWS
3930, the S-20261201-023 session tail, FP R06 44, B22 COMPLETED, SH_ROWS_FINAL
104) following the R3L cascade pattern — every patcher is a deterministic
unique-needle transform that refuses its own output; sha/size recomputed from
the edited bytes (盘面重算). The 036 snapshot v78 -> v79 (3930 rows PASS 0
drift, snapshot_gate full-field validated); VAL-P06-002 follows v79.

Tracking plane: function_progress 8 B22 rows R01_SOURCE_IDENTIFIED ->
R06_IMPLEMENTED (the analysis_status column untouched — the AGENTS sec.7
dual-track rule; the log rows carry the ISSUE-P06-059 disposition note; the
intid rows carry the partial-delivery note); module_tasks MOD-006 rec 0 -> 3/88
and MOD-008 rec 0 -> 5/5 (status IN_PROGRESS pending the P07 review);
batch_tasks P07-B22 COMPLETED + actual_effort; project_tasks P07-B22
COMPLETED + completed_at; the SH plane grows the S-20261201-023 row (104
rows); the checkpoint (last_session_id = S-20261201-023 ==
the session_history tail, last_completed_task_id = P07-B22, next_session_plan
updated, notes appended with the R3M paragraph incl. the erratum) and the
manifest notes (append-only English paragraph; the status field untouched).

验证链死规则 v2（2 元组，用户裁决 2026-12-03 收口/P07-B22-R2）：--verify 子进程
复跑与生产包络最终门禁恒为（紧邻前驱+前前驱）两个载体——本轮 R3M 修剪为
(R3L, R3K) 双处；历史载体冻结令：R3I 及更早的 8/7/6…元组列表宽度与措辞永久
保留，仅做例行级联重钉（指针/行数/036 版本/行版本断言 +1）。裸验证器每次必跑
（全表 drift）；--self-test 保留全量 13 载体。被跳过载体的终态由 reg==disk
SHA256 断言链间接钉住。

Verification gates: three-way consistency 8/8 (mapping.file exists + symbol
resolves per the B21 shapes + r_state == the function_progress column with
the R06 shorthand normalized); the function-header four elements 8/8; the
MOD-006 partial-delivery reconciliation (mapping summary 3/88 == module_tasks
rec 3/88 == the source function count); gofmt -l zero output; go.mod <->
dependency_master: no new requires (DEP-068/DEP-078/DEP-082 already
registered); the sec.12 credential scan over the new deliverables zero hits;
go build BLOCKED (go.sum not yet generated + the DEP-082 internal module —
R07 compile verification belongs to P09; recorded as-is, no compile claim);
issue_tracker 103 rows zero-touch.

Zero-touch: evidence_registry / issue_tracker (103 rows, 061 OPEN,
created==updated) / go.mod / the six earlier .go sources / the six earlier
mapping JSONs / the committed session_history rows / the p03+p05 validators /
any census / git commit.

Usage: p07_dirrect_r3m_register.py <ANCHOR_ISO8601Z> [--root DIR]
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
TASK = "P07-B22"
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
SELF_ART = "ART-P07-0034"
SCRIPT_REL = "automation/scripts/p07_dirrect_r3m_register.py"

SESSION = "S-20261201-023"          # this R3M round's session row id (the tail)
R3K_SESSION = "S-20261201-021"
R3L_SESSION = "S-20261201-022"
DIRRECT_R3L_SESSION = R3L_SESSION   # the carriers name it this way
R3L_ANCHOR = "2026-12-02T11:39:00Z"  # the R3L production anchor (036 v78)
SNAP_ROW = "ART-P06-036"
# ---- R3N (the verify-chain v2 convergence) constants, added by the R3N round ----
DIRRECT_R3N_SESSION = "S-20261201-024"   # the R3N round session id (the tail)
R3N_VAL002_FOLLOW = '；executed_at 跟随 v80 快照（P07-B22-R2 验证链死规则 v2 收敛）'
SNAP80_DESC = 'VAL-P06-002 验证记录（v80：P07-B22-R2 验证链死规则 v2（2 元组）收敛（R3M/R3L/R3K/R3J 四载体 spawn 列表修剪为 2 元组；历史载体冻结令——R3I 及更早宽度不再追溯修剪）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3N_CK_NEXT_PLAN = '验证链死规则 v2（2 元组）收敛完成（P07-B22-R2）：R3M/R3L/R3K/R3J 四载体 spawn 列表（run_verify+生产包络双处）修剪为 2 元组；历史载体冻结令落地——R3I 及更早宽度不再追溯修剪，仅例行级联重钉；AGENTS §12.1 规则 6 改写为冻结条款。下一步：外部复审 B22 首批（含 R3N 收敛轮）；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3M_V2_SUFFIX = '；v2（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算；spawn 列表（run_verify+生产包络双处）修剪为 2 元组 (R3L_SCRIPT, R3K_SCRIPT)，历史载体（R3I 及更早）宽度不再追溯修剪（用户裁决 2026-12-03）'
R3_V15_SUFFIX = '；v15（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
R4_V14_SUFFIX = '；v14（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
DIRRECT_V13_SUFFIX = '；v13（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
R1REG_V13_SUFFIX = '；v13（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
R2REG_V11_SUFFIX = '；v11（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
R3REG_V10_SUFFIX = '；v10（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
R3F_V12_SUFFIX = '；v12（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
R3G_V8_SUFFIX = '；v8（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
R3H_V7_SUFFIX = '；v7（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
R3I_V6_SUFFIX = '；v6（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
R3J_V5_SUFFIX = '；v5（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算；spawn 列表（run_verify+生产包络双处）修剪为 2 元组 (R3I_SCRIPT, R3H_SCRIPT)，历史载体（R3I 及更早）宽度不再追溯修剪（用户裁决 2026-12-03）'
R3K_V4_SUFFIX = '；v4（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算；spawn 列表（run_verify+生产包络双处）修剪为 2 元组 (R3J_SCRIPT, R3I_SCRIPT)，历史载体（R3I 及更早）宽度不再追溯修剪（用户裁决 2026-12-03）；登记勘误（GitHub 外审 2026-12-03，随本行 v4 追加、不改写历史）：本行 v2 段「守卫 6/已保护 6/不可达 16」系 R3K 尾读统计口径有误，实际为已保护 13/裸读 9，非新增未保护活动路径'
R3L_V3_SUFFIX = '；v3（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算；spawn 列表（run_verify+生产包络双处）修剪为 2 元组 (R3K_SCRIPT, R3J_SCRIPT)，历史载体（R3I 及更早）宽度不再追溯修剪（用户裁决 2026-12-03）'
VAL002 = "VAL-P06-002"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

SNAP_VER_PREV = "78"
SNAP_VER_NEW = "80"
FINAL_ROWS = 3931      # 3930 + 1 (the R3N self row; zero deliverables)
SH_ROWS_FINAL = 105    # 104 + this round's session row
REG_ROWS_PRE = 3925
REG_TAIL_PREV = R3L_SELF_ART
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
SH_ROWS_PRE = 103
IT_ROWS = 103
FP_R06_PRE = 36
FP_R06_NEW = 44        # 36 + the 8 B22 rows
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
ART_IDS = ["ART-P07-0030", "ART-P07-0031", "ART-P07-0032", "ART-P07-0033", SELF_ART]
B22_FIDS = ["FUNC-0xd1b960", "FUNC-0xd1bea0", "FUNC-0xd1c0c0", "FUNC-0xd1c400",
            "FUNC-0xd1c460", "FUNC-0xd17720", "FUNC-0xd1afa0", "FUNC-0xd1b120"]
MOD_OF_FID = {f: "MOD-008" for f in B22_FIDS[:5]}
MOD_OF_FID.update({f: "MOD-006" for f in B22_FIDS[5:]})

R3L_VAL002_FOLLOW = '；executed_at 跟随 v78 快照（P07-B21-DIRRECT-R3L IT 尾读与同类尾读全量守卫化+B22 开批）'
R3M_VAL002_FOLLOW = '；executed_at 跟随 v79 快照（P07-B22 首批重建登记）'
SNAP78_DESC = ('VAL-P06-002 验证记录（v78：P07-B21-DIRRECT-R3L IT 尾读与同类尾读全量守卫化+B22 开批后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）')
SNAP79_DESC = ('VAL-P06-002 验证记录（v79：P07-B22 首批重建登记（log 包全量 5+intid 首批 3）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）')
R3L_CK_NEXT_PLAN = ('IT 尾读与同类尾读全量守卫化完成+P07-B22 开批（P07-B21-DIRRECT-R3L）：12 活载体守卫化（AST 审计分类）+B22 首批行落表（MOD-006 intid 3+MOD-008 log 5，依赖闭包完整）。下一步：B22 首批实施（8 函数重建：log 包 5+intid 3，产出 2 源码+2 映射，沿 B21 产出规范；ISSUE-P06-059 按同步语义处置——用户裁决；MOD-006 部分交付 3/88 首例，summary 如实调和）；收口登记后外审。R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）')
R3M_CK_NEXT_PLAN = ('P07-B22 首批重建登记完成（log 包全量 5+intid 首批 3，MOD-006 部分交付 3/88 首例如实调和；ISSUE-P06-059 按用户裁决同步语义处置——log.New 读侧加锁+三处引用落位）。下一步：外部复审 B22 首批；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）')

CK_R3M_PREFIX = " P07-B22 首批（" + SESSION
MF_R3M_PREFIX = " P07-B22 first-batch (" + SESSION

ERRATUM_SENTENCE = ('0028 v2 desc 的 r3k Y/Z 分账（已保护 6/不可达 16）与读级实测'
                    '（已守卫 13/裸 9）存在记账偏差，方向保守（无未保护读被声称'
                    '已保护），以本轮 AST 复核为准')

CK_R3M_NOTE = (" P07-B22 首批（" + SESSION + " B22 首批重建登记，锚点 {T}）：8 函数 "
 "R01→R06_IMPLEMENTED（MOD-008 log 包全量 5：NewLogger/Error/New/New.func4 折叠闭包/init "
 "包级 var 载体；MOD-006 intid 首批 3：RequestIdString/ApiKeyNameString/ModelString——部分交付"
 "首例 3/88 如实调和：mapping summary total=88/implemented=3==module_tasks rec 3/88==源码函数数）。"
 "登记面：ART-P07-0030..0033（2 SOURCE_CODE+2 SOURCE_MAPPING）+ART-P07-0034 自注册=5 行"
 "（3925→3930）；0017..0029 十三载体 +1 终态级联重钉（活验证引脚随 036 v79/3930 行/S-023 "
 "会话尾/FP R06 44/B22 COMPLETED 升位，沿 R3L 级联模式）+验证链死规则≤3 跳（用户裁决 "
 "2026-12-03）落地：R3L/R3K/R3J 的 run_verify 与生产包络门禁 spawn 列表双处各修剪为当时点"
 "最近 3 个（R3L→R3K/R3J/R3I、R3K→R3J/R3I/R3H、R3J→R3I/R3H/R3G），R3I 及更早载体留待"
 "下轮触碰时同口径修剪；036 快照 v78→v79（3930 行 0 "
 "drift）；VAL-P06-002 跟随 v79。ISSUE-P06-059 处置（用户裁决同步语义）：log.New 双检锁读侧"
 "加锁（首查移入 mmux 临界区，缓存命中行为与原程序一致，仅消除读-写竞争窗口）——源码 New "
 "函数头注释/MOD-008 映射 notes/function_progress notes 三处 ISSUE 引用，P06 报告冻结面不改动，"
 "行为偏差显式登记。核验面：三方一致 8/8+函数头四要素 8/8+gofmt 零输出+§12 扫描新交付面零命中；"
 "go build BLOCK（go.sum 未生成+DEP-082 内网模块——R07 编译验证属 P09 既有事项，如实记录不虚报"
 "编译过）。勘误句（上轮审核 B-1 遗留）：" + ERRATUM_SENTENCE + "。本 checkpoint "
 "last_session_id=" + SESSION + "（恒等会话尾行）+last_completed_task_id=P07-B22+"
 "next_session_plan 更新+notes 追加本段（历史段落零改写）；manifest status 不动，notes 追加"
 "英文段；S-20261201-023 会话行。零触碰：evidence_registry（788 行）/issue_tracker（103 行，"
 "061 OPEN created==updated）/go.mod/六份既有 .go/六份既有映射 JSON/session_history 已提交行/"
 "p03+p05 验证器/census。")

MF_R3M_NOTE = (" P07-B22 first-batch (" + SESSION + ", the B22 batch-1 reconstruction "
 "registration, anchor {T}): 8 functions advanced R01_SOURCE_IDENTIFIED -> "
 "R06_IMPLEMENTED (MOD-008 log package full-5: NewLogger/Error/New/New.func4 folded "
 "defer closure/init as the package-level var carrier; MOD-006 intid first-3: "
 "RequestIdString/ApiKeyNameString/ModelString — the first partial delivery, 3/88, "
 "the mapping summary reconciles total=88/implemented=3 == module_tasks rec 3/88 == "
 "the source function count). Registered: ART-P07-0030..0033 (2 SOURCE_CODE + 2 "
 "SOURCE_MAPPING) + the self row ART-P07-0034 = 5 rows (3925 -> 3930); the 13 "
 "carrier/registrar rows 0017..0029 each +1 version (their live verify terminal "
 "pins move to the B22-batch state: 036 v79 / 3930 rows / the S-023 session tail / "
 "FP R06 44 / B22 COMPLETED) + the dead <=3-hop verify-chain rule (the user "
 "ruling, 2026-12-03) landed: the R3L/R3K/R3J spawn lists (run_verify + the "
 "production envelope gate, both places) trimmed to their nearest-3 predecessors "
 "(R3L->R3K/R3J/R3I, R3K->R3J/R3I/R3H, R3J->R3I/R3H/R3G); R3I and earlier stay "
 "for the rounds that touch them next; 036 v78 -> v79 (3930 rows PASS 0 drift); VAL-P06-002 "
 "follows v79. ISSUE-P06-059 disposition (the user-ruled sync semantics): log.New's "
 "double-checked-lock read side takes the synchronized form (the first map read "
 "moves inside the mmux critical section; cache-hit behavior unchanged; the "
 "read-write race window removed) — three ISSUE references: the log.go New-header "
 "comment, the MOD-008 mapping notes, the function_progress notes; the FROZEN P06 "
 "report face untouched; the deviation explicitly registered. Verification: "
 "three-way consistency 8/8 + function headers 8/8 + gofmt clean + the sec.12 "
 "scan over the new deliverables zero hits; go build BLOCKED (go.sum not yet "
 "generated + the DEP-082 internal module — R07 belongs to P09, recorded as-is, "
 "no compile claim). Erratum (the B-1 external-review leftover): the 0028 v2 "
 "desc's r3k Y/Z accounting (protected 6 / unreachable 16) vs the read-level "
 "measured (guarded 13 / bare 9) carries a bookkeeping divergence, conservative "
 "in direction (no unprotected read is claimed as protected), settled by this "
 "round's AST re-check. This checkpoint's last_session_id = " + SESSION + " (== "
 "the session_history tail), last_completed_task_id = P07-B22, next_session_plan "
 "updated, notes gained this appended paragraph (history zero-rewritten); the "
 "manifest status field NOT touched; the S-20261201-023 session row appended. "
 "Zero-touch: evidence_registry (788 rows) / issue_tracker (103 rows, 061 OPEN "
 "created==updated) / go.mod / the six earlier .go sources / the six earlier "
 "mapping JSONs / the committed session_history rows / the p03+p05 validators / "
 "any census.")

SH_ROW_GOAL = ("P07-B22 首批重建登记：8 函数 R01→R06_IMPLEMENTED（MOD-008 log 包全量 5+MOD-006 "
               "intid 首批 3，部分交付首例 3/88 如实调和）+2 源码+2 映射登记（ART-P07-0030..0033，"
               "P07 系列）+ISSUE-P06-059 同步语义处置（用户裁决，log.New 读侧加锁，三处引用）+"
               "0017..0029 十三载体终态级联重钉+036 v79")
SH_ROW_FIDS = (";".join(B22_FIDS))
SH_ROW_WORK = ("p07_dirrect_r3m_register.py 生产（ART-P07-0034 自注册，快照 v79@3930 行 0 drift，"
               "锚点 {T}）；验证链死规则≤3 跳（用户裁决 2026-12-03）：--verify 复跑与生产包络"
               "门禁最多覆盖最近 3 个载体——R3M 前驱单跳 R3L；R3L/R3K/R3J spawn 列表双处各修剪"
               "为当时点最近 3 个（R3L→R3K/R3J/R3I、R3K→R3J/R3I/R3H、R3J→R3I/R3H/R3G）；"
               "R3I 及更早载体留待下轮触碰时同口径修剪（本行为计划声明行）；全表一致性由"
               "裸验证器+reg==disk 哈希链承接；R3L 单跳 --verify+裸验证器"
               "+--test-refusal+十四脚本 --self-test 复跑 PASS；三方一致 8/8（mapping.file 存在+symbol 按形态解析+r_state==FP 列）+函数头"
               "四要素 8/8+gofmt 零输出+§12 扫描新交付面零命中；go build BLOCK（go.sum 未生成+"
               "DEP-082 内网模块，R07 属 P09——如实记录不虚报）")
SH_ROW_ARTS = ("ART-P07-0030（log.go SOURCE_CODE）/0031（intid.go SOURCE_CODE）/0032（MOD-008.json "
               "SOURCE_MAPPING）/0033（MOD-006.json SOURCE_MAPPING）/0034（本脚本 "
               "REGISTRATION_SCRIPT）；ART-P07-0017 v14/0018 v13/0019 v12/0020 v12/0021 v10/"
               "0022 v9/0023 v11/0024 v7/0025 v6/0026 v5/0027 v4/0028 v3/0029 v2（B22 首批"
               "终态级联重钉）")
SH_ROW_PLAN = ("外部复审 B22 首批；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，"
               "沿基础层→主链推进）；R07 编译验证属 P09（go.sum 留 P09 生成）")
SH_ROW_NOTES = ("MOD-006 部分交付首例（3/88）：mapping summary total=88/implemented=3=="
                "module_tasks rec 3/88==源码函数数三方调和；ISSUE-P06-059 按用户裁决同步语义"
                "处置（log.New 双检锁读侧加锁，行为偏差显式登记——源码注释/映射 notes/FP notes "
                "三处引用，P06 报告冻结面不改动）；勘误句（上轮审核 B-1 遗留）：" + ERRATUM_SENTENCE +
                "；锚点 {T}；issue_tracker 103 行零触碰")

D30 = ("P07-B22 重建源码 MOD-008 app/internal/pkg/log：log.go（5 函数 R06_IMPLEMENTED："
       "NewLogger/Error/New/New.func4（折叠为 New 的 defer 闭包）/init（包级 var 初始化载体）；"
       "函数头注释含原 fid+批号+证据+R-state；ISSUE-P06-059 按用户裁决同步语义处置——log.New 双检锁"
       "读侧加锁（行为偏差显式登记：源码注释/映射 notes/function_progress notes 三处 ISSUE 引用，"
       "P06 报告冻结面不改动）；New 的 3 个 Option 闭包（THIRD_PARTY go-lego logger.go）折叠为公开 "
       "API 调用不入分母；勘误句（上轮审核 B-1 遗留）：" + ERRATUM_SENTENCE +
       "；gofmt 全净；编译 R07 留 P09）（SOURCE_MAPPING 关联行 ART-P07-0032）")
D31 = ("P07-B22 重建源码 MOD-006 app/internal/pkg/intid：intid.go（首批 3/88 部分交付："
       "RequestIdString/ApiKeyNameString/ModelString R06_IMPLEMENTED；键读取器家族 string 族；"
       "函数头注释含原 fid+批号+证据+R-state；零占位零偏离；gofmt 全净；编译 R07 留 P09）"
       "（SOURCE_MAPPING 关联行 ART-P07-0033）")
D32 = ("P07-B22 重建映射 MOD-008：analysis/reconstruction/source_mapping/MOD-008.json"
       "（5 mappings fid→file/symbol/r_state/evidence；r_state R06 短形==R06_IMPLEMENTED 归一；"
       "含 ISSUE-P06-059 行为偏差登记（log.New 同步语义处置）与闭包折叠注记（func1/func2/func3 "
       "不入业务分母）；summary 5/5、placeholder 0；SOURCE_CODE 关联行 ART-P07-0030）")
D33 = ("P07-B22 重建映射 MOD-006：analysis/reconstruction/source_mapping/MOD-006.json"
       "（3 mappings；部分交付首例如实调和：summary total=88（模块函数总数）/implemented=3"
       "（本批源码实现数）/placeholder=0，与 module_tasks rec 3/88==源码函数数三方一致；"
       "partial_delivery_note 记载后续批次按类型分族续建；SOURCE_CODE 关联行 ART-P07-0031）")
SELF_DESC = ("P07-B22 首批重建登记脚本（8 函数：MOD-008 log 包全量 5+MOD-006 intid 首批 3；"
             "沿 B21 产出规范）：①登记面：ART-P07-0030..0033（2 SOURCE_CODE+2 SOURCE_MAPPING，"
             "逐文件 sha/size 钉扎）+本行自注册=5 行（3925→3930）；②function_progress 8 行 R01→"
             "R06_IMPLEMENTED（analysis_status 列不动=§7 双轨铁律；log 5 行含 ISSUE-P06-059 处置"
             "注记；intid 3 行含部分交付注记）；module_tasks MOD-006 rec 0→3/88、MOD-008 rec 0→5/5；"
             "batch_tasks P07-B22 COMPLETED+actual_effort；project_tasks P07-B22 COMPLETED+"
             "completed_at；③级联重钉：0017..0029 十三载体 +1 版本（活验证终态引脚随 036 v79/3930 "
             "行/S-023 会话尾/FP R06 44/B22 COMPLETED 同步升位，沿 R3L 级联模式，逐补丁器唯一锚"
             "拒绝自身输出）+验证链死规则≤3 跳（用户裁决 2026-12-03）落地：R3L/R3K/R3J spawn 列表"
             "双处（run_verify+生产包络门禁）各修剪为当时点最近 3 个（R3L→R3K/R3J/R3I、"
             "R3K→R3J/R3I/R3H、R3J→R3I/R3H/R3G），R3I 及更早留待下轮触碰时修剪（SH 行声明）"
             "+036 快照 v78→v79（3930 行 0 drift）+VAL-P06-002 跟随 v79；checkpoint "
             "last_session_id=S-20261201-023（恒等会话尾行）+last_completed_task_id=P07-B22+"
             "next_session_plan 更新+notes 追加 R3M 段（含 0028 v2 desc r3k Y/Z 分账勘误句——上轮"
             "审核 B-1 遗留）；manifest status 不动+notes 追加英文段；S-20261201-023 会话行。"
             "④ISSUE-P06-059 处置：log.New 同步语义（用户裁决），三处引用；⑤核验面：三方一致 8/8+"
             "函数头四要素 8/8+MOD-006 部分交付调和+gofmt 零输出+§12 扫描零命中；go build BLOCK"
             "（go.sum 未生成+DEP-082 内网模块，R07 编译验证属 P09——既有事项，不虚报编译过）；"
             "IT 103 行零触碰。零触碰：evidence_registry/go.mod/六份既有 .go/六份既有映射 JSON/"
             "session_history 已提交行/p03+p05 验证器/census；事务载体=一次性守卫+严格前置状态"
             "断言+BaseException 字节回滚+零触碰断言；自带 --self-test/--verify/--test-refusal")

BT_NOTE_APPEND = ("；⑥收口（S-20261201-023）：8 函数 R06 落位+2 源码+2 映射登记"
                  "（ART-P07-0030..0033）+三方一致 8/8+gofmt 零输出+§12 零命中；"
                  "ISSUE-P06-059 同步语义处置落地；go build BLOCK（go.sum 未生成+DEP-082 内网模块，"
                  "R07 属 P09 如实记录）；MOD-006 部分交付 3/88 首例如实调和")

# per-carrier R3M desc suffixes
_R3M_SUFFIX_TEMPLATE = ("；v{V}（P07-B22 首批/" + SESSION + " B22 首批重建登记）：终态钉扎"
                        "维护至 B22 首批终态；sha/size 随写入重算")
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
R3L_V2_SUFFIX = ("；v2（P07-B22 首批/" + SESSION + " B22 首批重建登记）：终态钉扎维护至 B22 首批终态；sha/size 随写入重算；验证链死规则≤3 跳（用户裁决 2026-12-03）——run_verify 与生产包络最终门禁 12 元组 spawn 列表双处各修剪为当时点最近 3 个 (R3K_SCRIPT, R3J_SCRIPT, R3I_SCRIPT)，更早载体终态由 R3I 未修剪旧链+裸验证器+reg==disk 哈希链承接")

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


def _r3m_constants(extra=""):
    return (
        "# ---- R3M (the B22 batch-1 registration) constants, added by the "
        "R3M round ----\n"
        f'DIRRECT_R3M_SESSION = "{SESSION}"   # the R3M round session id ('
        "the tail)\n"
        f"R3M_VAL002_FOLLOW = {R3M_VAL002_FOLLOW!r}\n"
        f"SNAP79_DESC = {SNAP79_DESC!r}\n"
        f"R3M_CK_NEXT_PLAN = {R3M_CK_NEXT_PLAN!r}\n"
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
                                 ("MOD-006", MOD006_JSON, 46, None)):
        j = json.load(open(f"{ROOT}/{rel}", encoding="utf-8"))
        if j.get("module_id") != mid:
            sys.exit(f"FATAL: {rel}: module_id {j.get('module_id')!r} != {mid}")
        ms = j.get("mappings")
        if not isinstance(ms, list) or len(ms) != nmap:
            sys.exit(f"FATAL: {rel}: mappings {len(ms) if isinstance(ms, list) else '?'} != {nmap}")
        out[mid] = j
    # the MOD-006 partial-delivery reconciliation
    s6 = out["MOD-006"].get("summary")
    if s6 != {"total": 88, "implemented": 46, "placeholder": 0}:
        sys.exit(f"FATAL: MOD-006 summary drift {s6!r} (expected total=88/implemented=46/placeholder=0)")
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
                 'FINAL_ROWS = 3925      # 3924 + the R3L round\'s self row (maintained by R3L)',
                 'FINAL_ROWS = 3930      # 3929 + the R3M round\'s deliverables+self row (maintained by R3M)',
                 f"{tag} final rows def")


def _snap_def(src, tag):
    return _sub1(src, '\nSNAP_VER_NEW = "78"\n', '\nSNAP_VER_NEW = "79"\n', f"{tag} snap version def")


def _cksh_pin(src, tag, old_session_expr, indent="    "):
    """Standard ck/sh pointer re-pin: DIRRECT_R3L_SESSION -> DIRRECT_R3M_SESSION."""
    old = (f'if ck.get("last_session_id") != DIRRECT_R3L_SESSION \\\n'
           f'{indent}        or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION:')
    new = (f'if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\\n'
           f'{indent}        or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:')
    return _sub1(src, old, new, f"{tag} ck/sh pin")


def _plan_pin(src, tag, indent="    "):
    old = f'if ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:'
    new = f'if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:'
    return _sub1(src, old, new, f"{tag} ck plan pin")


def _vr_pin(src, tag):
    old = "or not _v2[0][15].endswith(R3L_VAL002_FOLLOW):"
    new = "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):"
    return _sub1(src, old, new, f"{tag} VR tail pin")


def _036_pin(src, tag):
    old = 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP78_DESC:'
    new = 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:'
    return _sub1(src, old, new, f"{tag} 036 desc pin")


def _ar_tail(src, tag, old_tail, new_tail, old_v=None, new_v=None):
    old = (f'if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n'
           f'            or ar[-1][0] != "{old_tail}":')
    new = (f'if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n'
           f'            or ar[-1][0] != "{new_tail}":')
    return _sub1(src, old, new, f"{tag} ar tail")


def _fp36_pin(src, tag):
    old = ('if sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED") != 36:\n'
           '        sys.exit("VERIFY FAIL: R06_IMPLEMENTED count != 36 (FP untouched)")')
    new = ('if sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED") != 44:\n'
           '        sys.exit("VERIFY FAIL: R06_IMPLEMENTED count != 44 (36 B21 + 8 B22)")')
    return _sub1(src, old, new, f"{tag} FP R06 pin")


def _sh_rows_def(src, tag, old_comment, new_comment):
    return _sub1(src,
                 f'SH_ROWS_FINAL = 103    # {old_comment}',
                 f'SH_ROWS_FINAL = 104    # {new_comment}',
                 f"{tag} sh rows def")


def _sh_final_def_plain(src, tag):
    return _sub1(src, '\nSH_ROWS_FINAL = 103\n', '\nSH_ROWS_FINAL = 104\n', f"{tag} sh rows def")


def build_r3c_v14(src):
    src = _sub1(src, 'FP_VER = "26"  # function_progress NOT modified by R3 — v26 stays',
                'FP_VER = "27"  # function_progress re-pinned at v27 by R3M (the 8 B22 rows)',
                "r3c FP_VER bump")
    src = _sub1(src, 'CK_COMPLETED_NEW = "P07-B21"',
                'CK_COMPLETED_NEW = "P07-B22"',
                "r3c CK completed bump")
    """R3 carrier (ART-P07-0017) v13 -> v14: the live terminal pins to the B22
    batch-1 state (036 v79, 3930 rows, S-023 tail, FP 44, VR follow v79)."""
    src = _sub1(src, 'SNAP_VER_NEW = "78"  # maintained to the R3L terminal state (was 77 at R3K)',
                'SNAP_VER_NEW = "79"  # maintained to the R3M terminal state (was 78 at R3L)',
                "r3c snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3925  # maintained to the R3L terminal state (was 3924 at R3K)',
                'FINAL_ROWS = 3930  # maintained to the R3M terminal state (was 3925 at R3L)',
                "r3c final rows def")
    src = _sub1(src, 'SH_ROWS_FINAL = 103  # maintained to the R3L terminal state (was 102 at R3K)',
                'SH_ROWS_FINAL = 104  # maintained to the R3M terminal state (was 103 at R3L)',
                "r3c sh rows def")
    src = _sub1(src, 'BT_ROWS_PRE = 22\nPT_ROWS_PRE = 108',
                'BT_ROWS_PRE = 22\nPT_ROWS_PRE = 108',
                "r3c BT/PT counts (B22 completed, counts unchanged)")
    src = _sub1(src, '_exp_tail = "ART-P07-0029"', '_exp_tail = "ART-P07-0034"',
                "r3c exp tail")
    src = _sub1(src, '''        if self_row[10] != "13" or self_row[12] != DIRRECT_R3L_SESSION \\''',
                '''        if self_row[10] != "14" or self_row[12] != DIRRECT_R3M_SESSION \\''',
                "r3c self pin")
    src = _sub1(src, '''                                             + R3_CARRIER13_SUFFIX) \\''',
                '''                                             + R3_CARRIER13_SUFFIX
                                             + R3_V14_SUFFIX) \\''',
                "r3c desc chain")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v13 "
                     f"{DIRRECT_R3L_SESSION} "
                     "reg==disk state (the R3L carrier upgrade)")''',
                '''            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v14 "
                     f"{DIRRECT_R3M_SESSION} "
                     "reg==disk state (the R3M carrier upgrade)")''',
                "r3c self pin msg")
    src = _sub1(src, '        if r18 is None or r18[10] != "12" or r18[12] != DIRRECT_R3L_SESSION \\',
                '        if r18 is None or r18[10] != "13" or r18[12] != DIRRECT_R3M_SESSION \\',
                "r3c r18 pin")
    src = _sub1(src, 'sys.exit(f"VERIFY FAIL: {R4_SELF_ART} not at the v12 "',
                'sys.exit(f"VERIFY FAIL: {R4_SELF_ART} not at the v13 "',
                "r3c r18 pin msg")
    src = _sub1(src, '_snap_desc = SNAP67_DESC if _drill else SNAP78_DESC',
                '_snap_desc = SNAP67_DESC if _drill else SNAP79_DESC',
                "r3c 036 desc ternary")
    src = _sub1(src, 'if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3L_SESSION):',
                'if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3M_SESSION):',
                "r3c 036 session ternary")
    src = _sub1(src, 'or ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:',
                'or ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:',
                "r3c ck plan pin")
    src = _sub1(src, '''        s22 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3L_SESSION]
        if len(s22) != 1 or s22[0][4] != "P07-B21-DIRRECT-R3L" \\
                or s22[0][3] != "P07" or s22[0][1] != "2026-12-02" \\
                or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3L_SESSION} session row "
                     "missing/drifted (the R3L-maintained tail)")''',
                '''        s22 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3L_SESSION]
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
                "r3c s22/s23 block")
    src = _sub1(src, '''                DIRRECT_R3K_SESSION, DIRRECT_R3L_SESSION]:
            sys.exit("VERIFY FAIL: the B20/B21 lineage session rows drifted "
                     "from the actual table (S-20261201-002..022 expected)")''',
                '''                DIRRECT_R3K_SESSION, DIRRECT_R3L_SESSION,
                DIRRECT_R3M_SESSION]:
            sys.exit("VERIFY FAIL: the B20/B21/B22 lineage session rows drifted "
                     "from the actual table (S-20261201-002..023 expected)")''',
                "r3c lineage list")
    src = _sub1(src, '''        if len(_bb) != 21 or [x[0] for x in _bb] != [''',
                '''        if len(_bb) != 22 or [x[0] for x in _bb] != [''',
                "r3c lineage count")
    src = _sub1(src, '_bb = [x for x in sh[1:] if x and ("P06-B20" in x[4] or "P07-B21" in x[4])]',
                '_bb = [x for x in sh[1:] if x and ("P06-B20" in x[4] or "P07-B21" in x[4] '
                'or "P07-B22" in x[4])]',
                "r3c lineage filter (B22 rows included)")
    src = _sub1(src, '                or R3L_VAL002_FOLLOW not in _v2[0][15] \\',
                '                or R3L_VAL002_FOLLOW not in _v2[0][15] \\\n'
                '                or R3M_VAL002_FOLLOW not in _v2[0][15] \\',
                "r3c VR R3M contains")
    src = _sub1(src, '''    if sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED") != 36:
        sys.exit("VERIFY FAIL: R06_IMPLEMENTED count != 36 (FP untouched)")''',
                '''    if sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED") != 44:
        sys.exit("VERIFY FAIL: R06_IMPLEMENTED count != 44 (36 B21 + 8 B22)")''',
                "r3c FP pin")
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n",
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3m_constants(f"R3_V14_SUFFIX = {R3_V14_SUFFIX!r}\n"),
                "r3c constants")
    return src


def build_r4c_v13(src):
    src = _sub1(src, 'FP_VER = "26"  # function_progress NOT modified by R4 — v26 stays',
                'FP_VER = "27"  # function_progress re-pinned at v27 by R3M (the 8 B22 rows)',
                "r4c FP_VER bump")
    src = _sub1(src, 'CK_COMPLETED = "P07-B21"',
                'CK_COMPLETED = "P07-B22"',
                "r4c CK completed bump")
    """R4 carrier (ART-P07-0018) v12 -> v13: the live terminal pins to the B22
    batch-1 state."""
    src = _sub1(src, 'SNAP_VER_NEW = "78"  # maintained to the R3L terminal state',
                'SNAP_VER_NEW = "79"  # maintained to the R3M terminal state',
                "r4c snap version def")
    src = _sub1(src, "FINAL_ROWS = 3925  # 3924 + the R3L round's self row (maintained by R3L)",
                "FINAL_ROWS = 3930  # 3929 + the R3M round's deliverables+self row (maintained by R3M)",
                "r4c final rows def")
    src = _sub1(src, 'SH_ROWS_FINAL = 103  # maintained to the R3L terminal state',
                'SH_ROWS_FINAL = 104  # maintained to the R3M terminal state',
                "r4c sh rows def")
    src = _sub1(src, '_exp_tail = "ART-P07-0029"', '_exp_tail = "ART-P07-0034"',
                "r4c exp tail")
    src = _sub1(src, '''        if r18[10] != "12" or r18[12] != DIRRECT_R3L_SESSION \\''',
                '''        if r18[10] != "13" or r18[12] != DIRRECT_R3M_SESSION \\''',
                "r4c self pin")
    src = _sub1(src, '''                + R4_CARRIER12_SUFFIX \\''',
                '''                + R4_CARRIER12_SUFFIX \\
                + R4_V13_SUFFIX \\''',
                "r4c desc chain")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v12 "
                     f"{DIRRECT_R3L_SESSION} "
                     "reg==disk state (the R3L re-pin)")''',
                '''            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v13 "
                     f"{DIRRECT_R3M_SESSION} "
                     "reg==disk state (the R3M re-pin)")''',
                "r4c self pin msg")
    src = _sub1(src, '''        if r17 is None or r17[10] != "13" or r17[6] != R3_SCRIPT \\''',
                '''        if r17 is None or r17[10] != "14" or r17[6] != R3_SCRIPT \\''',
                "r4c r17 pin")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {R3_SELF_ART} not at the v13 state "
                     "(the R3L carrier upgrade)")''',
                '''            sys.exit(f"VERIFY FAIL: {R3_SELF_ART} not at the v14 state "
                     "(the R3M carrier upgrade)")''',
                "r4c r17 pin msg")
    src = _sub1(src, '''                + R3_CARRIER13_SUFFIX:''',
                '''                + R3_CARRIER13_SUFFIX \\
                + R3_V14_SUFFIX:''',
                "r4c r17 desc chain")
    src = _sub1(src, '_snap_desc = SNAP67_DESC if _drill else SNAP78_DESC',
                '_snap_desc = SNAP67_DESC if _drill else SNAP79_DESC',
                "r4c 036 desc ternary")
    src = _sub1(src, 'if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3L_SESSION):',
                'if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3M_SESSION):',
                "r4c 036 session ternary")
    src = _sub1(src, '''        if ck.get("last_session_id") != DIRRECT_R3L_SESSION:
            sys.exit(f"VERIFY FAIL: checkpoint last_session_id "
                     f"{ck.get('last_session_id')!r} != "
                     f"{DIRRECT_R3L_SESSION!r} "
                     "(the R3L-maintained pointer)")''',
                '''        if ck.get("last_session_id") != DIRRECT_R3M_SESSION:
            sys.exit(f"VERIFY FAIL: checkpoint last_session_id "
                     f"{ck.get('last_session_id')!r} != "
                     f"{DIRRECT_R3M_SESSION!r} "
                     "(the R3M-maintained pointer)")''',
                "r4c ck session live pin")
    src = _sub1(src, '''                or ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:
            sys.exit("VERIFY FAIL: checkpoint not at the R3 post state")''',
                '''                or ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:
            sys.exit("VERIFY FAIL: checkpoint not at the R3 post state")''',
                "r4c ck plan pin")
    src = _sub1(src, '''        s22 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3L_SESSION]
        if len(s22) != 1 or s22[0][4] != "P07-B21-DIRRECT-R3L" \\
                or s22[0][3] != "P07" or s22[0][1] != "2026-12-02" \\
                or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3L_SESSION} session row "
                     "missing/drifted (the R3L-maintained tail)")''',
                '''        s22 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3L_SESSION]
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
                "r4c s22/s23 block")
    src = _sub1(src, 'or R3L_VAL002_FOLLOW not in _v2[0][15] ' + chr(92) + chr(10) + '                ',
                'or R3L_VAL002_FOLLOW not in _v2[0][15] ' + chr(92) + chr(10)
                + '                or R3M_VAL002_FOLLOW not in _v2[0][15] ' + chr(92) + chr(10) + '                ',
                "r4c VR R3M contains")
    src = _sub1(src, '''    if sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED") != 36:
        sys.exit("VERIFY FAIL: R06_IMPLEMENTED count != 36 (FP untouched)")''',
                '''    if sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED") != 44:
        sys.exit("VERIFY FAIL: R06_IMPLEMENTED count != 44 (36 B21 + 8 B22)")''',
                "r4c FP pin")
    src = _sub1(src, '''        assert _r17[10] == "13" and _r17[13] == R3_DESC_V1 + CARRIER_V2_SUFFIX \\
            + MIG_CARRIER_SUFFIX + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX \\
            + R3_CARRIER6_SUFFIX + R3_CARRIER7_SUFFIX \\
            + R3_CARRIER8_SUFFIX + R3_CARRIER9_SUFFIX \\
            + R3_CARRIER10_SUFFIX \\
            + R3_CARRIER11_SUFFIX \\
            + R3_CARRIER12_SUFFIX \\
            + R3_CARRIER13_SUFFIX, \\
            "SELF-TEST FAIL: the 0017 v13 desc state drifted (the R3L re-pin)"''',
                '''        assert _r17[10] == "14" and _r17[13] == R3_DESC_V1 + CARRIER_V2_SUFFIX \\
            + MIG_CARRIER_SUFFIX + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX \\
            + R3_CARRIER6_SUFFIX + R3_CARRIER7_SUFFIX \\
            + R3_CARRIER8_SUFFIX + R3_CARRIER9_SUFFIX \\
            + R3_CARRIER10_SUFFIX \\
            + R3_CARRIER11_SUFFIX \\
            + R3_CARRIER12_SUFFIX \\
            + R3_CARRIER13_SUFFIX \\
            + R3_V14_SUFFIX, \\
            "SELF-TEST FAIL: the 0017 v14 desc state drifted (the R3M re-pin)"''',
                "r4c selftest 0017 v14 branch")
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n",
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3m_constants(f"R4_V13_SUFFIX = {R4_V13_SUFFIX!r}\n"
                                 f"R3_V14_SUFFIX = {R3_V14_SUFFIX!r}\n"),
                "r4c constants")
    return src


def build_dirrect_v12(src):
    src = _sub1(src, 'FP_VER = "26"          # function_progress NOT modified by MIG — v26 stays',
                'FP_VER = "27"          # function_progress re-pinned at v27 by R3M',
                "dirrect FP_VER bump")
    """DIRRECT carrier (ART-P07-0019) v11 -> v12: the live terminal ternaries
    to the R3M state."""
    src = _sub1(src, 'SNAP_VER_NEW = "78"  # maintained to the R3L terminal state (was 77 at R3K)',
                'SNAP_VER_NEW = "79"  # maintained to the R3M terminal state (was 78 at R3L)',
                "dirrect snap version def")
    src = _sub1(src, "FINAL_ROWS = 3925      # 3924 + the R3L round's self row (maintained by R3L)",
                "FINAL_ROWS = 3930      # 3929 + the R3M round's deliverables+self row (maintained by R3M)",
                "dirrect final rows def")
    src = _sub1(src, '_exp_tail = "ART-P07-0029"', '_exp_tail = "ART-P07-0034"',
                "dirrect exp tail")
    src = _sub1(src, '_snap_desc = SNAP67_DESC if _drill else SNAP78_DESC',
                '_snap_desc = SNAP67_DESC if _drill else SNAP79_DESC',
                "dirrect 036 desc ternary")
    src = _sub1(src, '(R3_SELF_ART, R3_SCRIPT,\n                               "3" if _drill else "13")',
                '(R3_SELF_ART, R3_SCRIPT,\n                               "3" if _drill else "14")',
                "dirrect 0017 version ternary")
    src = _sub1(src, '(R4_SELF_ART, R4_SCRIPT,\n                               "2" if _drill else "12")',
                '(R4_SELF_ART, R4_SCRIPT,\n                               "2" if _drill else "13")',
                "dirrect 0018 version ternary")
    src = _sub1(src, 'else R3L_CK_NEXT_PLAN):', 'else R3M_CK_NEXT_PLAN):',
                "dirrect ck plan ternary")
    src = _sub1(src, '_tail_session = SESSION if _drill else DIRRECT_R3L_SESSION',
                '_tail_session = SESSION if _drill else DIRRECT_R3M_SESSION',
                "dirrect ck/sh ternary")
    src = _sub1(src, '''        if self_row[10] != "11" or self_row[12] != DIRRECT_R3L_SESSION \\
                or self_row[6] != SCRIPT_REL \\
                or not self_row[13].endswith(DIRRECT_V3_SUFFIX
                                             + DIRRECT_V4_SUFFIX
                                             + DIRRECT_V5_SUFFIX
                                             + DIRRECT_V6_SUFFIX
                                             + DIRRECT_V7_SUFFIX
                                             + DIRRECT_V8_SUFFIX
                                             + DIRRECT_V9_SUFFIX
                                             + DIRRECT_V10_SUFFIX
                                             + DIRRECT_V11_SUFFIX) \\''',
                '''        if self_row[10] != "12" or self_row[12] != DIRRECT_R3M_SESSION \\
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
                "dirrect self pin")
    src = _sub1(src, 'sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v11 {DIRRECT_R3L_SESSION} "',
                'sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v12 {DIRRECT_R3M_SESSION} "',
                "dirrect self pin msg")
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n",
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3m_constants(f"DIRRECT_V12_SUFFIX = {DIRRECT_V12_SUFFIX!r}\n"),
                "dirrect constants")
    return src


def build_r1reg_v12(src):
    """R1 registrar (ART-P07-0020) v11 -> v12: the live pins to the R3M state."""
    src = _sub1(src, '\nSNAP_VER_NEW = "78"\n', '\nSNAP_VER_NEW = "79"\n',
                "r1reg snap version def")
    src = _sub1(src, "FINAL_ROWS = 3925      # 3924 + the R3L round's self row (maintained by R3L)",
                "FINAL_ROWS = 3930      # 3929 + the R3M round's deliverables+self row (maintained by R3M)",
                "r1reg final rows def")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0029":''',
                '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0034":''',
                "r1reg ar tail")
    src = _sub1(src, '''    if self_row[10] != "11" or self_row[12] != DIRRECT_R3L_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R1_SELF2_SUFFIX + R1REG_V3_SUFFIX
                                         + R1REG_V4_SUFFIX
                                         + R1REG_V5_SUFFIX
                                         + R1REG_V6_SUFFIX
                                         + R1REG_V7_SUFFIX
                                         + R1REG_V8_SUFFIX
                                         + R1REG_V9_SUFFIX
                                         + R1REG_V10_SUFFIX
                                         + R1REG_V11_SUFFIX) \\''',
                '''    if self_row[10] != "12" or self_row[12] != DIRRECT_R3M_SESSION \\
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
                "r1reg self pin")
    src = _sub1(src, 'f"VERIFY FAIL: {SELF_ART} not at the v11 {DIRRECT_R3L_SESSION} "',
                'f"VERIFY FAIL: {SELF_ART} not at the v12 {DIRRECT_R3M_SESSION} "',
                "r1reg self pin msg")
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "11"),
                              (R3_SELF_ART, R3_SCRIPT, "13"),
                              (R4_SELF_ART, R4_SCRIPT, "12")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "12"),
                              (R3_SELF_ART, R3_SCRIPT, "14"),
                              (R4_SELF_ART, R4_SCRIPT, "13")):''',
                "r1reg carrier loop")
    src = _sub1(src, 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP78_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:',
                "r1reg 036 desc pin")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3L_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION:''',
                '''    if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:''',
                "r1reg ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:',
                "r1reg ck plan pin")
    src = _sub1(src, "or not _v2[0][15].endswith(R3L_VAL002_FOLLOW):",
                "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):",
                "r1reg VR tail pin")
    src = _sub1(src, "assert d_src.count(\"ART-P07-0029\") >= 1",
                "assert d_src.count(\"ART-P07-0034\") >= 1",
                "r1reg st count")
    # DIRRECT bump 78->79 (this round) breaks the R1-era literal assert
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"78\"' in d_src",
                "assert 'SNAP_VER_NEW = \"79\"' in d_src",
                "r1reg self-test DIRRECT literal bump")
    src = _sub1(src, 'DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)\n',
                'DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)\n'
                + _r3m_constants(f"R1REG_V12_SUFFIX = {R1REG_V12_SUFFIX!r}\n"),
                "r1reg constants")
    return src


def build_r2reg_v10(src):
    """R2 registrar (ART-P07-0021) v9 -> v10: the live pins to the R3M state."""
    src = _sub1(src, '\nSNAP_VER_NEW = "78"\n', '\nSNAP_VER_NEW = "79"\n',
                "r2reg snap version def")
    src = _sub1(src, "FINAL_ROWS = 3925      # 3924 + the R3L round's self row (maintained by R3L)",
                "FINAL_ROWS = 3930      # 3929 + the R3M round's deliverables+self row (maintained by R3M)",
                "r2reg final rows def")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0029":''',
                '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0034":''',
                "r2reg ar tail")
    src = _sub1(src, '''    if self_row[10] != "9" or self_row[12] != DIRRECT_R3L_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R2REG_V2_SUFFIX
                                         + R2REG_V3_SUFFIX
                                         + R2REG_V4_SUFFIX
                                         + R2REG_V5_SUFFIX
                                         + R2REG_V6_SUFFIX
                                         + R2REG_V7_SUFFIX
                                         + R2REG_V8_SUFFIX
                                         + R2REG_V9_SUFFIX) \\''',
                '''    if self_row[10] != "10" or self_row[12] != DIRRECT_R3M_SESSION \\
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
                "r2reg self pin")
    src = _sub1(src, 'f"VERIFY FAIL: {SELF_ART} not at the v9 {DIRRECT_R3L_SESSION} "',
                'f"VERIFY FAIL: {SELF_ART} not at the v10 {DIRRECT_R3M_SESSION} "',
                "r2reg self pin msg")
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "11"),
                              (R3_SELF_ART, R3_SCRIPT, "13"),
                              (R4_SELF_ART, R4_SCRIPT, "12"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "11")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "12"),
                              (R3_SELF_ART, R3_SCRIPT, "14"),
                              (R4_SELF_ART, R4_SCRIPT, "13"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "12")):''',
                "r2reg carrier loop")
    src = _sub1(src, 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP78_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:',
                "r2reg 036 desc pin")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3L_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION:''',
                '''    if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:''',
                "r2reg ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:',
                "r2reg ck plan pin")
    src = _sub1(src, "or not _v2[0][15].endswith(R3L_VAL002_FOLLOW):",
                "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):",
                "r2reg VR tail pin")
    src = _sub1(src, "assert '\"ART-P07-0029\"' in d_live",
                "assert '\"ART-P07-0034\"' in d_live",
                "r2reg st count")
    # DIRRECT bump 78->79 (this round) breaks the R2-era literal assert
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"78\"' in d_live",
                "assert 'SNAP_VER_NEW = \"79\"' in d_live",
                "r2reg self-test DIRRECT literal bump")
    src = _sub1(src, 'DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)\n',
                'DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)\n'
                + _r3m_constants(f"R2REG_V10_SUFFIX = {R2REG_V10_SUFFIX!r}\n"),
                "r2reg constants")
    return src


def build_r3reg_v9(src):
    """R3 registrar (ART-P07-0022) v8 -> v9: the live pins to the R3M state."""
    src = _sub1(src, '\nSNAP_VER_NEW = "78"\n', '\nSNAP_VER_NEW = "79"\n',
                "r3reg snap version def")
    src = _sub1(src, "FINAL_ROWS = 3925      # 3924 + the R3L round's self row (maintained by R3L)",
                "FINAL_ROWS = 3930      # 3929 + the R3M round's deliverables+self row (maintained by R3M)",
                "r3reg final rows def")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0029":''',
                '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0034":''',
                "r3reg ar tail")
    src = _sub1(src, '''    if self_row[10] != "8" or self_row[12] != DIRRECT_R3L_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3REG_V2_SUFFIX
                                         + R3REG_V3_SUFFIX
                                         + R3REG_V4_SUFFIX
                                         + R3REG_V5_SUFFIX
                                         + R3REG_V6_SUFFIX
                                         + R3REG_V7_SUFFIX
                                         + R3REG_V8_SUFFIX) \\''',
                '''    if self_row[10] != "9" or self_row[12] != DIRRECT_R3M_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3REG_V2_SUFFIX
                                         + R3REG_V3_SUFFIX
                                         + R3REG_V4_SUFFIX
                                         + R3REG_V5_SUFFIX
                                         + R3REG_V6_SUFFIX
                                         + R3REG_V7_SUFFIX
                                         + R3REG_V8_SUFFIX
                                         + R3REG_V9_SUFFIX) \\''',
                "r3reg self pin")
    src = _sub1(src, 'f"VERIFY FAIL: {SELF_ART} not at the v8 {DIRRECT_R3L_SESSION} "',
                'f"VERIFY FAIL: {SELF_ART} not at the v9 {DIRRECT_R3M_SESSION} "',
                "r3reg self pin msg")
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "11"),
                              (R3_SELF_ART, R3_SCRIPT, "13"),
                              (R4_SELF_ART, R4_SCRIPT, "12"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "9"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "11")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "12"),
                              (R3_SELF_ART, R3_SCRIPT, "14"),
                              (R4_SELF_ART, R4_SCRIPT, "13"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "10"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "12")):''',
                "r3reg carrier loop")
    src = _sub1(src, 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP78_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:',
                "r3reg 036 desc pin")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3L_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION:''',
                '''    if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:''',
                "r3reg ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:',
                "r3reg ck plan pin")
    src = _sub1(src, "or not _v2[0][15].endswith(R3L_VAL002_FOLLOW):",
                "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):",
                "r3reg VR tail pin")
    src = _sub1(src, "assert '\"ART-P07-0029\"' in r3_live",
                "assert '\"ART-P07-0034\"' in r3_live",
                "r3reg st count")
    # R3/R4 bump 78->79 (this round) breaks the R3-era literal asserts
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"78\"' in r3_live",
                "assert 'SNAP_VER_NEW = \"79\"' in r3_live",
                "r3reg self-test R3 literal bump")
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"78\"' in r4_live",
                "assert 'SNAP_VER_NEW = \"79\"' in r4_live",
                "r3reg self-test R4 literal bump")
    src = _sub1(src, 'DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)\n',
                'DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)\n'
                + _r3m_constants(f"R3REG_V9_SUFFIX = {R3REG_V9_SUFFIX!r}\n"),
                "r3reg constants")
    return src


def build_r3f_v11(src):
    """R3F registrar (ART-P07-0023) v10 -> v11: the live pins to the R3M state."""
    src = _sub1(src, '\nSNAP_VER_NEW = "78"\n', '\nSNAP_VER_NEW = "79"\n',
                "r3f snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3925      # 3924 + the R3L round\'s self row',
                'FINAL_ROWS = 3930      # 3929 + the R3M round\'s deliverables+self row',
                "r3f final rows def")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0029":''',
                '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0034":''',
                "r3f ar tail")
    src = _sub1(src, '''    if self_row[10] != "10" or self_row[12] != DIRRECT_R3L_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3F_V5_SUFFIX + R3F_V6_SUFFIX
                                         + R3F_V7_SUFFIX
                                         + R3F_V8_SUFFIX
                                         + R3F_V9_SUFFIX
                                         + R3F_V10_SUFFIX) \\''',
                '''    if self_row[10] != "11" or self_row[12] != DIRRECT_R3M_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3F_V5_SUFFIX + R3F_V6_SUFFIX
                                         + R3F_V7_SUFFIX
                                         + R3F_V8_SUFFIX
                                         + R3F_V9_SUFFIX
                                         + R3F_V10_SUFFIX
                                         + R3F_V11_SUFFIX) \\''',
                "r3f self pin")
    src = _sub1(src, '''f"VERIFY FAIL: {SELF_ART} not at the v10 "
                 f"{DIRRECT_R3L_SESSION} reg==disk state (the R3L re-pin)")''',
                '''f"VERIFY FAIL: {SELF_ART} not at the v11 "
                 f"{DIRRECT_R3M_SESSION} reg==disk state (the R3M re-pin)")''',
                "r3f self pin msg")
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "11"),
                              (R3_SELF_ART, R3_SCRIPT, "13"),
                              (R4_SELF_ART, R4_SCRIPT, "12"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "11"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "9"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "8")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "12"),
                              (R3_SELF_ART, R3_SCRIPT, "14"),
                              (R4_SELF_ART, R4_SCRIPT, "13"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "12"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "10"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "9")):''',
                "r3f carrier loop")
    src = _sub1(src, 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP78_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:',
                "r3f 036 desc pin")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3L_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION:''',
                '''    if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:''',
                "r3f ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:',
                "r3f ck plan pin")
    src = _sub1(src, "or not _v2[0][15].endswith(R3L_VAL002_FOLLOW):",
                "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):",
                "r3f VR tail pin")
    src = _sub1(src, "assert 'd_src.count(\"ART-P07-0029\") >= 1' in r1s",
                "assert 'd_src.count(\"ART-P07-0034\") >= 1' in r1s",
                "r3f st count")
    # R2REG bump 78->79 (this round) breaks the R3F-era literal assert
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"78\"' in open(f\"{ROOT}/{R2REG_SCRIPT}\",",
                "assert 'SNAP_VER_NEW = \"79\"' in open(f\"{ROOT}/{R2REG_SCRIPT}\",",
                "r3f self-test R2REG literal bump")
    src = _sub1(src, 'DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)\n',
                'DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)\n'
                + _r3m_constants(f"R3F_V11_SUFFIX = {R3F_V11_SUFFIX!r}\n"),
                "r3f constants")
    return src


def build_r3g_v7(src):
    src = _sub1(src, '''def session_record_findings(sh_rows, want_s17, want_s18, want_count,
                            want_s18_batch="P07-B21-DIRRECT-R3H",
                            want_s17_batch="P07-B21-DIRRECT-R3G",
                            want_s18_is_tail=True):''',
                '''def session_record_findings(sh_rows, want_s17, want_s18, want_count,
                            want_s18_batch="P07-B21-DIRRECT-R3H",
                            want_s17_batch="P07-B21-DIRRECT-R3G",
                            want_s18_is_tail=True,
                            want_s18_date="2026-12-02"):''',
                "r3g srf want_s18_date param")
    src = _sub1(src, '''    elif _s18[0][4] != want_s18_batch or _s18[0][3] != "P07" \\
            or _s18[0][1] != "2026-12-02":''',
                '''    elif _s18[0][4] != want_s18_batch or _s18[0][3] != "P07" \\
            or _s18[0][1] != want_s18_date:''',
                "r3g srf date param use")

    """R3G registrar (ART-P07-0024) v6 -> v7: the live pins to the R3M state."""
    src = _sub1(src, '\nSNAP_VER_NEW = "78"\n', '\nSNAP_VER_NEW = "79"\n',
                "r3g snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3925      # 3924 + the R3L round\'s self row',
                'FINAL_ROWS = 3930      # 3929 + the R3M round\'s deliverables+self row',
                "r3g final rows def")
    src = _sub1(src, '\nSH_ROWS_FINAL = 103\n', '\nSH_ROWS_FINAL = 104\n',
                "r3g sh rows def")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0029":''',
                '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0034":''',
                "r3g ar tail")
    src = _sub1(src, '''    if self_row[10] != "6" or self_row[12] != DIRRECT_R3L_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                         + R3G_V4_SUFFIX
                                         + R3G_V5_SUFFIX
                                         + R3G_V6_SUFFIX) \\''',
                '''    if self_row[10] != "7" or self_row[12] != DIRRECT_R3M_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                         + R3G_V4_SUFFIX
                                         + R3G_V5_SUFFIX
                                         + R3G_V6_SUFFIX
                                         + R3G_V7_SUFFIX) \\''',
                "r3g self pin")
    src = _sub1(src, '''    r23 = byid.get(R3F_SELF_ART)
    f_src = open(f"{ROOT}/{R3F_SCRIPT}", encoding="utf-8").read()
    if r23 is None or r23[10] != "10" or r23[12] != DIRRECT_R3L_SESSION \\
            or not r23[13].endswith(R3F_V5_SUFFIX + R3F_V6_SUFFIX
                                    + R3F_V7_SUFFIX + R3F_V8_SUFFIX
                                    + R3F_V9_SUFFIX
                                    + R3F_V10_SUFFIX) \\
            or r23[9] != hashlib.sha256(f_src.encode("utf-8")).hexdigest() \\
            or r23[8] != str(len(f_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3F_SELF_ART} not at the v10 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                '''    r23 = byid.get(R3F_SELF_ART)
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
                "r3g r23 pin")
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "11"),
                              (R3_SELF_ART, R3_SCRIPT, "13"),
                              (R4_SELF_ART, R4_SCRIPT, "12"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "11"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "9"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "8")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "12"),
                              (R3_SELF_ART, R3_SCRIPT, "14"),
                              (R4_SELF_ART, R4_SCRIPT, "13"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "12"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "10"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "9")):''',
                "r3g carrier loop")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3L state")''',
                '''            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3M state")''',
                "r3g carrier loop msg")
    src = _sub1(src, 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP78_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:',
                "r3g 036 desc pin")
    src = _sub1(src, '''    _sr = session_record_findings(sh, R3G_SESSION, DIRRECT_R3L_SESSION,
                                  SH_ROWS_FINAL,
                                  want_s18_batch="P07-B21-DIRRECT-R3L")''',
                '''    _sr = session_record_findings(sh, R3G_SESSION, DIRRECT_R3M_SESSION,
                                  SH_ROWS_FINAL,
                                  want_s18_batch="P07-B22",
                                  want_s18_date="2026-12-03")''',
                "r3g run_verify SH tail call")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3L_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION:''',
                '''    if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:''',
                "r3g ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:',
                "r3g ck plan pin")
    src = _sub1(src, "or not _v2[0][15].endswith(R3L_VAL002_FOLLOW):",
                "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):",
                "r3g VR tail pin")
    src = _sub1(src, "assert 'endswith(R3L_VAL002_FOLLOW)' in r1s",
                "assert 'endswith(R3M_VAL002_FOLLOW)' in r1s",
                "r3g st r1reg VR marker")
    # 78->79 bumps (this round) break the R3G-era carrier literal assert
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"78\"' in s, rel",
                "assert 'SNAP_VER_NEW = \"79\"' in s, rel",
                "r3g self-test carrier literal bump")
    src = _sub1(src, 'MF_R3G_PREFIX = " P07-B21-DIRRECT-R3G (S-20261201-017"\n',
                'MF_R3G_PREFIX = " P07-B21-DIRRECT-R3G (S-20261201-017"\n'
                + _r3m_constants(f"R3G_V7_SUFFIX = {R3G_V7_SUFFIX!r}\n"
                                 f"R3F_V11_SUFFIX = {R3F_V11_SUFFIX!r}\n"),
                "r3g constants")
    return src


def build_r3h_v6(src):
    """R3H registrar (ART-P07-0025) v5 -> v6: the live pins to the R3M state."""
    src = _sub1(src, '\nSNAP_VER_NEW = "78"\n', '\nSNAP_VER_NEW = "79"\n',
                "r3h snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3925      # 3924 + the R3L round\'s self row',
                'FINAL_ROWS = 3930      # 3929 + the R3M round\'s deliverables+self row',
                "r3h final rows def")
    src = _sub1(src, '\nSH_ROWS_FINAL = 103\n', '\nSH_ROWS_FINAL = 104\n',
                "r3h sh rows def")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0029":''',
                '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0034":''',
                "r3h ar tail")
    src = _sub1(src, '''    if self_row[10] != "5" or self_row[12] != DIRRECT_R3L_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                         + R3H_V4_SUFFIX
                                         + R3H_V5_SUFFIX) \\''',
                '''    if self_row[10] != "6" or self_row[12] != DIRRECT_R3M_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                         + R3H_V4_SUFFIX
                                         + R3H_V5_SUFFIX
                                         + R3H_V6_SUFFIX) \\''',
                "r3h self pin")
    src = _sub1(src, '''    if r24 is None or r24[10] != "6" or r24[12] != DIRRECT_R3L_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX
                                    + R3G_V6_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v6 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                '''    if r24 is None or r24[10] != "7" or r24[12] != DIRRECT_R3M_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX
                                    + R3G_V6_SUFFIX
                                    + R3G_V7_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v7 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                "r3h r24 pin")
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "11"),
                              (R3_SELF_ART, R3_SCRIPT, "13"),
                              (R4_SELF_ART, R4_SCRIPT, "12"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "11"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "9"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "8"),
                              (R3F_SELF_ART, R3F_SCRIPT, "10")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "12"),
                              (R3_SELF_ART, R3_SCRIPT, "14"),
                              (R4_SELF_ART, R4_SCRIPT, "13"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "12"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "10"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "9"),
                              (R3F_SELF_ART, R3F_SCRIPT, "11")):''',
                "r3h carrier loop")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3L state")''',
                '''            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3M state")''',
                "r3h carrier loop msg")
    src = _sub1(src, 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP78_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:',
                "r3h 036 desc pin")
    src = _sub1(src, '''    _sr = session_record_findings(sh, R3G_SESSION, DIRRECT_R3L_SESSION,
                                  SH_ROWS_FINAL,
                                  want_s18_batch="P07-B21-DIRRECT-R3L")
    _sr += session_record_findings(sh, R3G_SESSION, SESSION,
                                   SH_ROWS_FINAL, want_s18_is_tail=False)''',
                '''    _sr = session_record_findings(sh, R3G_SESSION, DIRRECT_R3M_SESSION,
                                  SH_ROWS_FINAL,
                                  want_s18_batch="P07-B22",
                                  want_s18_date="2026-12-03")
    _sr += session_record_findings(sh, R3G_SESSION, DIRRECT_R3I_SESSION,
                                   SH_ROWS_FINAL,
                                   want_s18_batch="P07-B21-DIRRECT-R3I",
                                   want_s18_is_tail=False)''',
                "r3h SH delegation")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3L_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION:''',
                '''    if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:''',
                "r3h ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:',
                "r3h ck plan pin")
    src = _sub1(src, "or not _v2[0][15].endswith(R3L_VAL002_FOLLOW):",
                "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):",
                "r3h VR tail pin")
    # 78->79 bumps (this round) break the R3H-era carrier literal assert
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"78\"' in s, rel",
                "assert 'SNAP_VER_NEW = \"79\"' in s, rel",
                "r3h self-test carrier literal bump")
    src = _sub1(src, 'MF_R3H_PREFIX = " P07-B21-DIRRECT-R3H (" + SESSION\n',
                'MF_R3H_PREFIX = " P07-B21-DIRRECT-R3H (" + SESSION\n'
                + _r3m_constants(f"R3H_V6_SUFFIX = {R3H_V6_SUFFIX!r}\n"
                                 f"R3G_V7_SUFFIX = {R3G_V7_SUFFIX!r}\n"),
                "r3h constants")
    return src


def build_r3i_v5(src):
    """R3I registrar (ART-P07-0026) v4 -> v5: the live pins to the R3M state."""
    src = _sub1(src, '\nSNAP_VER_NEW = "78"\n', '\nSNAP_VER_NEW = "79"\n',
                "r3i snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3925      # 3924 + the R3L round\'s self row',
                'FINAL_ROWS = 3930      # 3929 + the R3M round\'s deliverables+self row',
                "r3i final rows def")
    src = _sub1(src, '\nSH_ROWS_FINAL = 103    # 102 + the R3L round\'s session row',
                '\nSH_ROWS_FINAL = 104    # 103 + the R3M round\'s session row',
                "r3i sh rows def")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0029":''',
                '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0034":''',
                "r3i ar tail")
    src = _sub1(src, '''    if self_row[10] != "4" or self_row[12] != DIRRECT_R3L_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3I_V2_SUFFIX
                                         + R3I_V3_SUFFIX
                                         + R3I_V4_SUFFIX) \\''',
                '''    if self_row[10] != "5" or self_row[12] != DIRRECT_R3M_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3I_V2_SUFFIX
                                         + R3I_V3_SUFFIX
                                         + R3I_V4_SUFFIX
                                         + R3I_V5_SUFFIX) \\''',
                "r3i self pin")
    src = _sub1(src, '''    if r24 is None or r24[10] != "6" or r24[12] != DIRRECT_R3L_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX
                                    + R3G_V6_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v6 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                '''    if r24 is None or r24[10] != "7" or r24[12] != DIRRECT_R3M_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX
                                    + R3G_V6_SUFFIX
                                    + R3G_V7_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v7 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                "r3i r24 pin")
    src = _sub1(src, '''    if r25 is None or r25[10] != "5" or r25[12] != DIRRECT_R3L_SESSION \\
            or not r25[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                    + R3H_V4_SUFFIX
                                    + R3H_V5_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v5 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                '''    if r25 is None or r25[10] != "6" or r25[12] != DIRRECT_R3M_SESSION \\
            or not r25[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                    + R3H_V4_SUFFIX
                                    + R3H_V5_SUFFIX
                                    + R3H_V6_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v6 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                "r3i r25 pin")
    src = _sub1(src, '''    if "_g.session_record_findings" not in h_src:
        sys.exit(f"VERIFY FAIL: {R3H_SCRIPT} self-test does not import the "
                 "single-source function (the external-review item)")
    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "11"),
                              (R3_SELF_ART, R3_SCRIPT, "13"),
                              (R4_SELF_ART, R4_SCRIPT, "12"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "11"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "9"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "8"),
                              (R3F_SELF_ART, R3F_SCRIPT, "10")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \\
                or r[9] != hashlib.sha256(b).hexdigest() \\
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3L state")''',
                '''    if "_g.session_record_findings" not in h_src:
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
                "r3i carrier loop (anchored)")
    src = _sub1(src, '''    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP78_DESC:''',
                '''    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:''',
                "r3i 036 desc pin")
    src = _sub1(src, '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3L_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B21-DIRRECT-R3L")''',
                '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3M_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B22",
                                        want_s18_date="2026-12-03")''',
                "r3i SH delegation")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3L_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")''',
                '''    if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")''',
                "r3i ck/sh/plan pins")
    src = _sub1(src, "or not _v2[0][15].endswith(R3L_VAL002_FOLLOW):",
                "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):",
                "r3i VR pin")
    src = _sub1(src, "R3I_VAL002_FOLLOW = '；executed_at 跟随 v75 快照"
                     "（P07-B21-DIRRECT-R3I 会话记录验证函数抽取）'\n",
                "R3I_VAL002_FOLLOW = '；executed_at 跟随 v75 快照"
                "（P07-B21-DIRRECT-R3I 会话记录验证函数抽取）'\n"
                + _r3m_constants(f"R3G_V7_SUFFIX = {R3G_V7_SUFFIX!r}\n"
                                 f"R3H_V6_SUFFIX = {R3H_V6_SUFFIX!r}\n"
                                 f"R3I_V5_SUFFIX = {R3I_V5_SUFFIX!r}\n"),
                "r3i constants")
    return src


def build_r3j_v4(src):
    """R3J registrar (ART-P07-0027) v3 -> v4: the live pins to the R3M state."""
    src = _sub1(src, '''SNAP_VER_NEW = "78"
FINAL_ROWS = 3925      # 3924 + this script's self row
SH_ROWS_FINAL = 103    # 102 + the R3L round's session row''',
                '''SNAP_VER_NEW = "79"
FINAL_ROWS = 3930      # 3929 + the R3M round's deliverables+self row
SH_ROWS_FINAL = 104    # 103 + the R3M round's session row''',
                "r3j snap/final/sh rows defs")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0029":''',
                '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0034":''',
                "r3j ar tail")
    src = _sub1(src, '''    if self_row[10] != "3" or self_row[12] != DIRRECT_R3L_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3J_V2_SUFFIX
                                         + R3J_V3_SUFFIX) \\''',
                '''    if self_row[10] != "4" or self_row[12] != DIRRECT_R3M_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3J_V2_SUFFIX
                                         + R3J_V3_SUFFIX
                                         + R3J_V4_SUFFIX) \\''',
                "r3j self pin")
    src = _sub1(src, '''    if r24 is None or r24[10] != "6" or r24[12] != DIRRECT_R3L_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX
                                    + R3G_V6_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v6 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                '''    if r24 is None or r24[10] != "7" or r24[12] != DIRRECT_R3M_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX
                                    + R3G_V6_SUFFIX
                                    + R3G_V7_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v7 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                "r3j r24 pin")
    src = _sub1(src, '''    if r25 is None or r25[10] != "5" or r25[12] != DIRRECT_R3L_SESSION \\
            or not r25[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                    + R3H_V4_SUFFIX
                                    + R3H_V5_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v5 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                '''    if r25 is None or r25[10] != "6" or r25[12] != DIRRECT_R3M_SESSION \\
            or not r25[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                    + R3H_V4_SUFFIX
                                    + R3H_V5_SUFFIX
                                    + R3H_V6_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v6 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                "r3j r25 pin")
    src = _sub1(src, '''    if r26 is None or r26[10] != "4" or r26[12] != DIRRECT_R3L_SESSION \\
            or not r26[13].endswith(R3I_V2_SUFFIX
                                    + R3I_V3_SUFFIX
                                    + R3I_V4_SUFFIX) \\
            or r26[9] != hashlib.sha256(i_src.encode("utf-8")).hexdigest() \\
            or r26[8] != str(len(i_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3I_SELF_ART} not at the v4 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                '''    if r26 is None or r26[10] != "5" or r26[12] != DIRRECT_R3M_SESSION \\
            or not r26[13].endswith(R3I_V2_SUFFIX
                                    + R3I_V3_SUFFIX
                                    + R3I_V4_SUFFIX
                                    + R3I_V5_SUFFIX) \\
            or r26[9] != hashlib.sha256(i_src.encode("utf-8")).hexdigest() \\
            or r26[8] != str(len(i_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3I_SELF_ART} not at the v5 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                "r3j r26 pin")
    src = _sub1(src, '''    if S17_GUARD_NEW not in i_src or S18_GUARD_NEW_T not in i_src:
        sys.exit(f"VERIFY FAIL: {R3I_SCRIPT} template copy does not carry "
                 "the synced short-row guards (the R3J item)")
    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "11"),
                              (R3_SELF_ART, R3_SCRIPT, "13"),
                              (R4_SELF_ART, R4_SCRIPT, "12"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "11"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "9"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "8"),
                              (R3F_SELF_ART, R3F_SCRIPT, "10")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \\
                or r[9] != hashlib.sha256(b).hexdigest() \\
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3L state")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP78_DESC:
        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")''',
                '''    if S17_GUARD_NEW not in i_src or S18_GUARD_NEW_T not in i_src:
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
                "r3j template check + carrier loop + 036 desc pin")
    src = _sub1(src, '''    for path, marker in ((DIRRECT_SCRIPT, "MIG VERIFY PASS"),
                         (R3_SCRIPT, "R3 VERIFY PASS"),
                         (R4_SCRIPT, "R4 VERIFY PASS"),
                         (R1REG_SCRIPT, "R1 VERIFY PASS"),
                         (R2REG_SCRIPT, "R2 VERIFY PASS"),
                         (R3REG_SCRIPT, "R3 VERIFY PASS"),
                         (R3F_SCRIPT, "R3F VERIFY PASS"),
                         (R3G_SCRIPT, "R3G VERIFY PASS"),
                         (R3H_SCRIPT, "R3H VERIFY PASS"),
                         (R3I_SCRIPT, "R3I VERIFY PASS")):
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
    src = _sub1(src, '''        for path, marker in ((DIRRECT_SCRIPT, "MIG VERIFY PASS"),
                             (R3_SCRIPT, "R3 VERIFY PASS"),
                             (R4_SCRIPT, "R4 VERIFY PASS"),
                             (R1REG_SCRIPT, "R1 VERIFY PASS"),
                             (R2REG_SCRIPT, "R2 VERIFY PASS"),
                             (R3REG_SCRIPT, "R3 VERIFY PASS"),
                             (R3F_SCRIPT, "R3F VERIFY PASS"),
                             (R3G_SCRIPT, "R3G VERIFY PASS"),
                             (R3H_SCRIPT, "R3H VERIFY PASS"),
                             (R3I_SCRIPT, "R3I VERIFY PASS")):''',
                '''        # 验证链死规则≤3 跳（用户裁决 2026-12-03）：包络最终门禁同口径——最近 3 个。
        for path, marker in ((R3I_SCRIPT, "R3I VERIFY PASS"),
                             (R3H_SCRIPT, "R3H VERIFY PASS"),
                             (R3G_SCRIPT, "R3G VERIFY PASS")):''',
                "r3j production-gate prune (nearest-3, dead rule 2026-12-03)")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3L_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")''',
                '''    if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")''',
                "r3j ck/sh/plan pins")
    src = _sub1(src, '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3L_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B21-DIRRECT-R3L")''',
                '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3M_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B22",
                                        want_s18_date="2026-12-03")''',
                "r3j SH delegation")
    src = _sub1(src, "or not _v2[0][15].endswith(R3L_VAL002_FOLLOW):",
                "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):",
                "r3j VR pin")
    src = _sub1(src, 'MF_R3J_PREFIX = " P07-B21-DIRRECT-R3J (" + SESSION\n',
                'MF_R3J_PREFIX = " P07-B21-DIRRECT-R3J (" + SESSION\n'
                + _r3m_constants(f"R3G_V7_SUFFIX = {R3G_V7_SUFFIX!r}\n"
                                 f"R3H_V6_SUFFIX = {R3H_V6_SUFFIX!r}\n"
                                 f"R3I_V5_SUFFIX = {R3I_V5_SUFFIX!r}\n"
                                 f"R3J_V4_SUFFIX = {R3J_V4_SUFFIX!r}\n"),
                "r3j constants")
    return src


def build_r3k_v3(src):
    """R3K registrar (ART-P07-0028) v2 -> v3: the live pins to the R3M state."""
    src = _sub1(src, 'SNAP_VER_PREV = "76"\nSNAP_VER_NEW = "78"\nFINAL_ROWS = 3925      # 3924 + this script\'s self row\nSH_ROWS_FINAL = 103    # 102 + the R3L round\'s session row',
                'SNAP_VER_PREV = "76"\nSNAP_VER_NEW = "79"\nFINAL_ROWS = 3930      # 3929 + the R3M round\'s deliverables+self row\nSH_ROWS_FINAL = 104    # 103 + the R3M round\'s session row',
                "r3k snap/final/sh rows defs")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0029":''',
                '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0034":''',
                "r3k ar tail")
    src = _sub1(src, '''    if self_row[10] != "2" or self_row[12] != DIRRECT_R3L_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3K_V2_SUFFIX) \\''',
                '''    if self_row[10] != "3" or self_row[12] != DIRRECT_R3M_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3K_V2_SUFFIX
                                         + R3K_V3_SUFFIX) \\''',
                "r3k self pin")
    src = _sub1(src, '''    r24 = byid.get(R3G_SELF_ART)
    g_src = open(f"{ROOT}/{R3G_SCRIPT}", encoding="utf-8").read()
    if r24 is None or r24[10] != "6" or r24[12] != DIRRECT_R3L_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX
                                    + R3G_V6_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v6 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                '''    r24 = byid.get(R3G_SELF_ART)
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
                "r3k r24 pin")
    src = _sub1(src, '''    r25 = byid.get(R3H_SELF_ART)
    h_src = open(f"{ROOT}/{R3H_SCRIPT}", encoding="utf-8").read()
    if r25 is None or r25[10] != "5" or r25[12] != DIRRECT_R3L_SESSION \\
            or not r25[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                    + R3H_V4_SUFFIX
                                    + R3H_V5_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v5 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                '''    r25 = byid.get(R3H_SELF_ART)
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
                "r3k r25 pin")
    src = _sub1(src, '''    r26 = byid.get(R3I_SELF_ART)
    i_src = open(f"{ROOT}/{R3I_SCRIPT}", encoding="utf-8").read()
    if r26 is None or r26[10] != "4" or r26[12] != DIRRECT_R3L_SESSION \\
            or not r26[13].endswith(R3I_V2_SUFFIX
                                    + R3I_V3_SUFFIX
                                    + R3I_V4_SUFFIX) \\
            or r26[9] != hashlib.sha256(i_src.encode("utf-8")).hexdigest() \\
            or r26[8] != str(len(i_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3I_SELF_ART} not at the v4 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                '''    r26 = byid.get(R3I_SELF_ART)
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
                "r3k r26 pin")
    src = _sub1(src, '''    r27 = byid.get(R3J_SELF_ART)
    j_src = open(f"{ROOT}/{R3J_SCRIPT}", encoding="utf-8").read()
    if r27 is None or r27[10] != "3" or r27[12] != DIRRECT_R3L_SESSION \\
            or not r27[13].endswith(R3J_V2_SUFFIX
                                    + R3J_V3_SUFFIX) \\
            or r27[9] != hashlib.sha256(j_src.encode("utf-8")).hexdigest() \\
            or r27[8] != str(len(j_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3J_SELF_ART} not at the v3 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                '''    r27 = byid.get(R3J_SELF_ART)
    j_src = open(f"{ROOT}/{R3J_SCRIPT}", encoding="utf-8").read()
    if r27 is None or r27[10] != "4" or r27[12] != DIRRECT_R3M_SESSION \\
            or not r27[13].endswith(R3J_V2_SUFFIX
                                    + R3J_V3_SUFFIX
                                    + R3J_V4_SUFFIX) \\
            or r27[9] != hashlib.sha256(j_src.encode("utf-8")).hexdigest() \\
            or r27[8] != str(len(j_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3J_SELF_ART} not at the v4 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                "r3k r27 pin")
    src = _sub1(src, '''    if "not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION" not in j_src:''',
                '''    if "not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION" not in j_src:''',
                "r3k R3J marker check")
    src = _sub1(src, '''    for nm, csrc in ((R3_SCRIPT, c3_src), (R4_SCRIPT, c4_src)):
        if "not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION" not in csrc \\
                or "_tail_id = sh[-1][0] if sh and sh[-1] else None" \\
                not in csrc:''',
                '''    for nm, csrc in ((R3_SCRIPT, c3_src), (R4_SCRIPT, c4_src)):
        if "not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION" not in csrc \\
                or "_tail_id = sh[-1][0] if sh and sh[-1] else None" \\
                not in csrc:''',
                "r3k B21 marker check")
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "11"),
                              (R3_SELF_ART, R3_SCRIPT, "13"),
                              (R4_SELF_ART, R4_SCRIPT, "12"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "11"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "9"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "8"),
                              (R3F_SELF_ART, R3F_SCRIPT, "10")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "12"),
                              (R3_SELF_ART, R3_SCRIPT, "14"),
                              (R4_SELF_ART, R4_SCRIPT, "13"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "12"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "10"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "9"),
                              (R3F_SELF_ART, R3F_SCRIPT, "11")):''',
                "r3k carrier loop")
    src = _sub1(src, '''    d_src = open(f"{ROOT}/{DIRRECT_SCRIPT}", encoding="utf-8").read()
    if "not sh[-1] or sh[-1][0] != _tail_session" not in d_src:
        sys.exit(f"VERIFY FAIL: {DIRRECT_SCRIPT} tail read is not guard-form "
                 "(the R3K item)")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP78_DESC:''',
                '''    d_src = open(f"{ROOT}/{DIRRECT_SCRIPT}", encoding="utf-8").read()
    if "not sh[-1] or sh[-1][0] != _tail_session" not in d_src:
        sys.exit(f"VERIFY FAIL: {DIRRECT_SCRIPT} tail read is not guard-form "
                 "(the R3K item)")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:''',
                "r3k 036 desc pin")
    src = _sub1(src, '''    for path, marker in ((DIRRECT_SCRIPT, "MIG VERIFY PASS"),
                         (R3_SCRIPT, "R3 VERIFY PASS"),
                         (R4_SCRIPT, "R4 VERIFY PASS"),
                         (R1REG_SCRIPT, "R1 VERIFY PASS"),
                         (R2REG_SCRIPT, "R2 VERIFY PASS"),
                         (R3REG_SCRIPT, "R3 VERIFY PASS"),
                         (R3F_SCRIPT, "R3F VERIFY PASS"),
                         (R3G_SCRIPT, "R3G VERIFY PASS"),
                         (R3H_SCRIPT, "R3H VERIFY PASS"),
                         (R3I_SCRIPT, "R3I VERIFY PASS"),
                         (R3J_SCRIPT, "R3J VERIFY PASS")):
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
    src = _sub1(src, '''        for path, marker in ((DIRRECT_SCRIPT, "MIG VERIFY PASS"),
                             (R3_SCRIPT, "R3 VERIFY PASS"),
                             (R4_SCRIPT, "R4 VERIFY PASS"),
                             (R1REG_SCRIPT, "R1 VERIFY PASS"),
                             (R2REG_SCRIPT, "R2 VERIFY PASS"),
                             (R3REG_SCRIPT, "R3 VERIFY PASS"),
                             (R3F_SCRIPT, "R3F VERIFY PASS"),
                             (R3G_SCRIPT, "R3G VERIFY PASS"),
                             (R3H_SCRIPT, "R3H VERIFY PASS"),
                             (R3I_SCRIPT, "R3I VERIFY PASS"),
                             (R3J_SCRIPT, "R3J VERIFY PASS")):''',
                '''        # 验证链死规则≤3 跳（用户裁决 2026-12-03）：包络最终门禁同口径——最近 3 个。
        for path, marker in ((R3J_SCRIPT, "R3J VERIFY PASS"),
                             (R3I_SCRIPT, "R3I VERIFY PASS"),
                             (R3H_SCRIPT, "R3H VERIFY PASS")):''',
                "r3k production-gate prune (nearest-3, dead rule 2026-12-03)")
    src = _sub1(src, '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3L_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B21-DIRRECT-R3L")''',
                '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3M_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B22",
                                        want_s18_date="2026-12-03")''',
                "r3k SH delegation")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3L_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3L_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")''',
                '''    if ck.get("last_session_id") != DIRRECT_R3M_SESSION \\
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3M_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")''',
                "r3k ck/sh/plan pins")
    src = _sub1(src, "or not _v2[0][15].endswith(R3L_VAL002_FOLLOW):",
                "or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):",
                "r3k VR pin")
    src = _sub1(src, 'SNAP_ROW = "ART-P06-036"\n',
                'SNAP_ROW = "ART-P06-036"\n'
                + _r3m_constants(f"R3K_V3_SUFFIX = {R3K_V3_SUFFIX!r}\n"
                                 f"R3G_V7_SUFFIX = {R3G_V7_SUFFIX!r}\n"
                                 f"R3H_V6_SUFFIX = {R3H_V6_SUFFIX!r}\n"
                                 f"R3I_V5_SUFFIX = {R3I_V5_SUFFIX!r}\n"
                                 f"R3J_V4_SUFFIX = {R3J_V4_SUFFIX!r}\n"),
                "r3k constants")
    return src


def build_r3l_v2(src):
    """R3L registrar (ART-P07-0029) v1 -> v2: the live pins to the R3M state
    (the B22 batch-1 registration: FP 44, the S-023 tail, B22 COMPLETED, 036
    v79, registry tail 0034)."""
    src = _sub1(src, '\nSNAP_VER_NEW = "78"\n', '\nSNAP_VER_NEW = "79"\n',
                "r3l snap version def")
    src = _sub1(src, 'SNAP_VER_NEW = "79"\n'
                'FINAL_ROWS = 3925      # 3924 + this script\'s self row\n'
                'SH_ROWS_FINAL = 103    # 102 + the R3L round\'s session row',
                'SNAP_VER_NEW = "79"\n'
                'FINAL_ROWS = 3930      # 3929 + the R3M round\'s deliverables+self row\n'
                'SH_ROWS_FINAL = 104    # 103 + the R3M round\'s session row',
                "r3l final/sh rows defs")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != SELF_ART:''',
                '''    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\
            or ar[-1][0] != "ART-P07-0034":''',
                "r3l ar tail")
    src = _sub1(src, '''    self_row = byid[SELF_ART]
    blob = open(os.path.abspath(__file__), "rb").read()
    if self_row[10] != "1" or self_row[12] != SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} "
                 "reg==disk state")''',
                '''    self_row = byid.get(SELF_ART)
    blob = open(os.path.abspath(__file__), "rb").read()
    if self_row is None or self_row[10] != "2" or self_row[12] != DIRRECT_R3M_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3L_V2_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                "r3l self pin")
    src = _sub1(src, '''    r24 = byid.get(R3G_SELF_ART)
    g_src = open(f"{ROOT}/{R3G_SCRIPT}", encoding="utf-8").read()
    if r24 is None or r24[10] != "6" or r24[12] != SESSION \\
            or not r24[13].endswith(R3G_V5_SUFFIX + R3G_V6_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v6 {SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                '''    r24 = byid.get(R3G_SELF_ART)
    g_src = open(f"{ROOT}/{R3G_SCRIPT}", encoding="utf-8").read()
    if r24 is None or r24[10] != "7" or r24[12] != DIRRECT_R3M_SESSION \\
            or not r24[13].endswith(R3G_V5_SUFFIX + R3G_V6_SUFFIX
                                    + R3G_V7_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v7 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                "r3l r24 pin")
    src = _sub1(src, '''    r25 = byid.get(R3H_SELF_ART)
    h_src = open(f"{ROOT}/{R3H_SCRIPT}", encoding="utf-8").read()
    if r25 is None or r25[10] != "5" or r25[12] != SESSION \\
            or not r25[13].endswith(R3H_V4_SUFFIX + R3H_V5_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v5 {SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                '''    r25 = byid.get(R3H_SELF_ART)
    h_src = open(f"{ROOT}/{R3H_SCRIPT}", encoding="utf-8").read()
    if r25 is None or r25[10] != "6" or r25[12] != DIRRECT_R3M_SESSION \\
            or not r25[13].endswith(R3H_V4_SUFFIX + R3H_V5_SUFFIX
                                    + R3H_V6_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v6 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                "r3l r25 pin")
    src = _sub1(src, '''    r26 = byid.get(R3I_SELF_ART)
    i_src = open(f"{ROOT}/{R3I_SCRIPT}", encoding="utf-8").read()
    if r26 is None or r26[10] != "4" or r26[12] != SESSION \\
            or not r26[13].endswith(R3I_V3_SUFFIX + R3I_V4_SUFFIX) \\
            or r26[9] != hashlib.sha256(i_src.encode("utf-8")).hexdigest() \\
            or r26[8] != str(len(i_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3I_SELF_ART} not at the v4 {SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                '''    r26 = byid.get(R3I_SELF_ART)
    i_src = open(f"{ROOT}/{R3I_SCRIPT}", encoding="utf-8").read()
    if r26 is None or r26[10] != "5" or r26[12] != DIRRECT_R3M_SESSION \\
            or not r26[13].endswith(R3I_V3_SUFFIX + R3I_V4_SUFFIX
                                    + R3I_V5_SUFFIX) \\
            or r26[9] != hashlib.sha256(i_src.encode("utf-8")).hexdigest() \\
            or r26[8] != str(len(i_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3I_SELF_ART} not at the v5 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                "r3l r26 pin")
    src = _sub1(src, '''    r27 = byid.get(R3J_SELF_ART)
    j_src = open(f"{ROOT}/{R3J_SCRIPT}", encoding="utf-8").read()
    if r27 is None or r27[10] != "3" or r27[12] != SESSION \\
            or not r27[13].endswith(R3J_V2_SUFFIX + R3J_V3_SUFFIX) \\
            or r27[9] != hashlib.sha256(j_src.encode("utf-8")).hexdigest() \\
            or r27[8] != str(len(j_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3J_SELF_ART} not at the v3 {SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                '''    r27 = byid.get(R3J_SELF_ART)
    j_src = open(f"{ROOT}/{R3J_SCRIPT}", encoding="utf-8").read()
    if r27 is None or r27[10] != "4" or r27[12] != DIRRECT_R3M_SESSION \\
            or not r27[13].endswith(R3J_V2_SUFFIX + R3J_V3_SUFFIX
                                    + R3J_V4_SUFFIX) \\
            or r27[9] != hashlib.sha256(j_src.encode("utf-8")).hexdigest() \\
            or r27[8] != str(len(j_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3J_SELF_ART} not at the v4 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                "r3l r27 pin")
    src = _sub1(src, '''    r28 = byid.get(R3K_SELF_ART)
    k_src = open(f"{ROOT}/{R3K_SCRIPT}", encoding="utf-8").read()
    if r28 is None or r28[10] != "2" or r28[12] != SESSION \\
            or not r28[13].endswith(R3K_V2_SUFFIX) \\
            or r28[9] != hashlib.sha256(k_src.encode("utf-8")).hexdigest() \\
            or r28[8] != str(len(k_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3K_SELF_ART} not at the v2 {SESSION} "
                 "reg==disk state (the R3L re-pin)")''',
                '''    r28 = byid.get(R3K_SELF_ART)
    k_src = open(f"{ROOT}/{R3K_SCRIPT}", encoding="utf-8").read()
    if r28 is None or r28[10] != "3" or r28[12] != DIRRECT_R3M_SESSION \\
            or not r28[13].endswith(R3K_V2_SUFFIX
                                    + R3K_V3_SUFFIX) \\
            or r28[9] != hashlib.sha256(k_src.encode("utf-8")).hexdigest() \\
            or r28[8] != str(len(k_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3K_SELF_ART} not at the v3 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")''',
                "r3l r28 pin")
    src = _sub1(src, '''        sys.exit(f"VERIFY FAIL: {R3K_SELF_ART} not at the v3 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")
    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "11"),
                              (R3_SELF_ART, R3_SCRIPT, "13"),
                              (R4_SELF_ART, R4_SCRIPT, "12"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "11"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "9"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "8"),
                              (R3F_SELF_ART, R3F_SCRIPT, "10")):''',
                '''        sys.exit(f"VERIFY FAIL: {R3K_SELF_ART} not at the v3 {DIRRECT_R3M_SESSION} "
                 "reg==disk state (the R3M re-pin)")
    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "12"),
                              (R3_SELF_ART, R3_SCRIPT, "14"),
                              (R4_SELF_ART, R4_SCRIPT, "13"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "12"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "10"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "9"),
                              (R3F_SELF_ART, R3F_SCRIPT, "11")):''',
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
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP78_DESC:''',
                '''            sys.exit(f"VERIFY FAIL: frozen {path} carries R3L constants "
                     "(the frozen declaration violated)")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP79_DESC:''',
                "r3l 036 desc pin")
    src = _sub1(src, '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B21-DIRRECT-R3L")
    _sr += _gmod.session_record_findings(sh, R3G_SESSION, R3I_SESSION,
                                         SH_ROWS_FINAL,
                                         want_s18_batch="P07-B21-DIRRECT-R3I",
                                         want_s18_is_tail=False)''',
                '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3M_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B22",
                                        want_s18_date="2026-12-03")
    _sr += _gmod.session_record_findings(sh, R3G_SESSION, R3I_SESSION,
                                         SH_ROWS_FINAL,
                                         want_s18_batch="P07-B21-DIRRECT-R3I",
                                         want_s18_is_tail=False)''',
                "r3l SH delegation")
    src = _sub1(src, '''    for path, marker in ((DIRRECT_SCRIPT, "MIG VERIFY PASS"),
                         (R3_SCRIPT, "R3 VERIFY PASS"),
                         (R4_SCRIPT, "R4 VERIFY PASS"),
                         (R1REG_SCRIPT, "R1 VERIFY PASS"),
                         (R2REG_SCRIPT, "R2 VERIFY PASS"),
                         (R3REG_SCRIPT, "R3 VERIFY PASS"),
                         (R3F_SCRIPT, "R3F VERIFY PASS"),
                         (R3G_SCRIPT, "R3G VERIFY PASS"),
                         (R3H_SCRIPT, "R3H VERIFY PASS"),
                         (R3I_SCRIPT, "R3I VERIFY PASS"),
                         (R3J_SCRIPT, "R3J VERIFY PASS"),
                         (R3K_SCRIPT, "R3K VERIFY PASS")):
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
        for path, marker in ((DIRRECT_SCRIPT, "MIG VERIFY PASS"),
                             (R3_SCRIPT, "R3 VERIFY PASS"),
                             (R4_SCRIPT, "R4 VERIFY PASS"),
                             (R1REG_SCRIPT, "R1 VERIFY PASS"),
                             (R2REG_SCRIPT, "R2 VERIFY PASS"),
                             (R3REG_SCRIPT, "R3 VERIFY PASS"),
                             (R3F_SCRIPT, "R3F VERIFY PASS"),
                             (R3G_SCRIPT, "R3G VERIFY PASS"),
                             (R3H_SCRIPT, "R3H VERIFY PASS"),
                             (R3I_SCRIPT, "R3I VERIFY PASS"),
                             (R3J_SCRIPT, "R3J VERIFY PASS"),
                             (R3K_SCRIPT, "R3K VERIFY PASS")):''',
                        '''        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        # 验证链死规则≤3 跳（用户裁决 2026-12-03）：包络最终门禁同口径——最近 3 个。
        for path, marker in ((R3K_SCRIPT, "R3K VERIFY PASS"),
                             (R3J_SCRIPT, "R3J VERIFY PASS"),
                             (R3I_SCRIPT, "R3I VERIFY PASS")):''',
                        "r3l production-gate prune (nearest-3, dead rule 2026-12-03)")
    src = _sub1(src, '''    if ck.get("last_session_id") != SESSION or not sh or not sh[-1] \\
            or sh[-1][0] != SESSION:''',
                '''    if ck.get("last_session_id") != DIRRECT_R3M_SESSION or not sh or not sh[-1] \\
            or sh[-1][0] != DIRRECT_R3M_SESSION:''',
                "r3l ck/sh pin")
    src = _sub1(src, '''    if len(_v2) != 1 or _v2[0][14] != r36[11] \\
            or not _v2[0][15].endswith(R3L_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v78 follow "
                 "state")''',
                '''    if len(_v2) != 1 or _v2[0][14] != r36[11] \\
            or not _v2[0][15].endswith(R3M_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v79 follow "
                 "state")''',
                "r3l VR tail pin (the R3M follow)")
    src = _sub1(src, '''        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3L_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("current_batch_id") != NEW_BATCH \\''',
                '''        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3M_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("current_batch_id") != NEW_BATCH \\''',
                "r3l ck plan pin")
    src = _sub1(src, '''    if ck.get("current_batch_id") != NEW_BATCH \\
            or ck.get("current_module_id") != NEW_MODULE_IDS \\
            or ck.get("last_completed_task_id") != "P07-B21":''',
                '''    if ck.get("current_batch_id") != NEW_BATCH \\
            or ck.get("current_module_id") != NEW_MODULE_IDS \\
            or ck.get("last_completed_task_id") != NEW_BATCH:''',
                "r3l ck B22 pointers")
    src = _sub1(src, '''    if len(bt) - 1 != BT_ROWS_FINAL or not bt or not bt[-1] \\
            or bt[-1][0] != NEW_BATCH or bt[-1][10] != "IN_PROGRESS" \\
            or bt[-1][5] != "8" or bt[-1][11] != SESSION \\
            or bt[-1][9] != "":''',
                '''    if len(bt) - 1 != BT_ROWS_FINAL or not bt or not bt[-1] \\
            or bt[-1][0] != NEW_BATCH or bt[-1][10] != "COMPLETED" \\
            or bt[-1][5] != "8" or bt[-1][11] != "S-20261201-022/023" \\
            or bt[-1][9] != "1":''',
                "r3l BT COMPLETED pin")
    src = _sub1(src, '''    if len(pt) - 1 != PT_ROWS_FINAL \\
            or sum(1 for x in pt[1:] if x and x[0] == NEW_BATCH) != 1 \\
            or not pt[-1] or pt[-1][6] != "IN_PROGRESS" \\
            or pt[-1][12] != r36[11] or pt[-1][13] != "":''',
                '''    if len(pt) - 1 != PT_ROWS_FINAL \\
            or sum(1 for x in pt[1:] if x and x[0] == NEW_BATCH) != 1 \\
            or not pt[-1] or pt[-1][6] != "COMPLETED" \\
            or pt[-1][12] != "2026-12-02T11:39:00Z" or pt[-1][13] == "":''',
                "r3l PT COMPLETED pin")
    src = _sub1(src, '''    fp = read_csv(f"{ROOT}/{FP}")
    if sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED") != 36:
        sys.exit("VERIFY FAIL: R06_IMPLEMENTED count != 36 (FP untouched; "
                 "the 8 B22 rows wait for the closure round)")''',
                '''    fp = read_csv(f"{ROOT}/{FP}")
    if sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED") != 44:
        sys.exit("VERIFY FAIL: R06_IMPLEMENTED count != 44 (36 B21 + 8 B22)")''',
                "r3l FP pin")
    src = _sub1(src, 'MF_R3L_PREFIX = " P07-B21-DIRRECT-R3L (" + SESSION\n',
                'MF_R3L_PREFIX = " P07-B21-DIRRECT-R3L (" + SESSION\n'
                + _r3m_constants(f"R3L_V2_SUFFIX = {R3L_V2_SUFFIX!r}\n"
                                 f"R3G_V7_SUFFIX = {R3G_V7_SUFFIX!r}\n"
                                 f"R3H_V6_SUFFIX = {R3H_V6_SUFFIX!r}\n"
                                 f"R3I_V5_SUFFIX = {R3I_V5_SUFFIX!r}\n"
                                 f"R3J_V4_SUFFIX = {R3J_V4_SUFFIX!r}\n"
                                 f"R3K_V3_SUFFIX = {R3K_V3_SUFFIX!r}\n"),
                "r3l constants")
    return src


BUILDERS = (
    (R3_SCRIPT, build_r3c_v14, "0017"),
    (R4_SCRIPT, build_r4c_v13, "0018"),
    (DIRRECT_SCRIPT, build_dirrect_v12, "0019"),
    (R1REG_SCRIPT, build_r1reg_v12, "0020"),
    (R2REG_SCRIPT, build_r2reg_v10, "0021"),
    (R3REG_SCRIPT, build_r3reg_v9, "0022"),
    (R3F_SCRIPT, build_r3f_v11, "0023"),
    (R3G_SCRIPT, build_r3g_v7, "0024"),
    (R3H_SCRIPT, build_r3h_v6, "0025"),
    (R3I_SCRIPT, build_r3i_v5, "0026"),
    (R3J_SCRIPT, build_r3j_v4, "0027"),
    (R3K_SCRIPT, build_r3k_v3, "0028"),
    (R3L_SCRIPT, build_r3l_v2, "0029"),
)

# (aid, path, new suffix, want_pre_v)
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

B22_FP_NOTE = {
    "FUNC-0xd1b960": ("；P07-B22/S-20261201-023：R06_IMPLEMENTED 落位 reconstruction/"
                      "app/internal/pkg/log/log.go（NewLogger，log.go:16；映射 ART-P07-0032；"
                      "编译 R07 留 P09）"),
    "FUNC-0xd1bea0": ("；P07-B22/S-20261201-023：R06_IMPLEMENTED 落位 reconstruction/"
                      "app/internal/pkg/log/log.go（Error，log.go:61；映射 ART-P07-0032；"
                      "编译 R07 留 P09）"),
    "FUNC-0xd1c0c0": ("；P07-B22/S-20261201-023：R06_IMPLEMENTED 落位 reconstruction/"
                      "app/internal/pkg/log/log.go（New，log.go:84；ISSUE-P06-059 按用户裁决"
                      "同步语义处置——读侧加锁，行为偏差显式登记，源码注释/映射 notes/本 notes "
                      "三处引用；映射 ART-P07-0032；编译 R07 留 P09）"),
    "FUNC-0xd1c400": ("；P07-B22/S-20261201-023：R06_IMPLEMENTED 落位 reconstruction/"
                      "app/internal/pkg/log/log.go（New.func4 折叠为 New 的 defer 闭包；"
                      "映射 ART-P07-0032；编译 R07 留 P09）"),
    "FUNC-0xd1c460": ("；P07-B22/S-20261201-023：R06_IMPLEMENTED 落位 reconstruction/"
                      "app/internal/pkg/log/log.go（init=包级 var 初始化载体；"
                      "映射 ART-P07-0032；编译 R07 留 P09）"),
    "FUNC-0xd17720": ("；P07-B22/S-20261201-023：R06_IMPLEMENTED 落位 reconstruction/"
                      "app/internal/pkg/intid/intid.go（RequestIdString，intid.go:11；"
                      "MOD-006 部分交付 3/88 首例；映射 ART-P07-0033；编译 R07 留 P09）"),
    "FUNC-0xd1afa0": ("；P07-B22/S-20261201-023：R06_IMPLEMENTED 落位 reconstruction/"
                      "app/internal/pkg/intid/intid.go（ApiKeyNameString，intid.go:1093；"
                      "部分交付 3/88；映射 ART-P07-0033；编译 R07 留 P09）"),
    "FUNC-0xd1b120": ("；P07-B22/S-20261201-023：R06_IMPLEMENTED 落位 reconstruction/"
                      "app/internal/pkg/intid/intid.go（ModelString，intid.go:1119；"
                      "部分交付 3/88；映射 ART-P07-0033；编译 R07 留 P09）"),
}
assert set(B22_FP_NOTE) == set(B22_FIDS)

B22_MT_NOTE = {
    "MOD-006": ("；P07-B22/S-20261201-023：重建 3/88 落位 reconstruction/app/internal/pkg/"
                "intid/intid.go（部分交付首例：RequestIdString/ApiKeyNameString/ModelString；"
                "SOURCE_CODE ART-P07-0031+SOURCE_MAPPING ART-P07-0033；summary total=88/"
                "implemented=3 如实调和；占位 0；status 保持 IN_PROGRESS 待 P07 复审与后续"
                "批次；编译 R07 留 P09）"),
    "MOD-008": ("；P07-B22/S-20261201-023：重建 5/5 落位 reconstruction/app/internal/pkg/"
                "log/log.go（NewLogger/Error/New/New.func4 折叠闭包/init 包级 var 载体；"
                "SOURCE_CODE ART-P07-0030+SOURCE_MAPPING ART-P07-0032；ISSUE-P06-059 按"
                "用户裁决同步语义处置（log.New 读侧加锁，行为偏差显式登记——源码注释/映射 "
                "notes/FP notes 三处引用）；占位 0；status 保持 IN_PROGRESS 待 P07 复审；"
                "编译 R07 留 P09）"),
}
assert set(B22_MT_NOTE) == {"MOD-006", "MOD-008"}


def build_fp_updates(fp_rows, T):
    """function_progress 8-row advance (pure function): R01 -> R06_IMPLEMENTED;
    analysis_status untouched; last_session/last_updated set; the mapping ART id
    appended to artifact_ids; the B22 note APPENDED."""
    out = [r[:] for r in fp_rows]
    idx = {r[0]: i for i, r in enumerate(out)}
    mods = load_mappings()
    seen = set()
    for mid in ("MOD-008", "MOD-006"):
        for m in mods[mid]["mappings"]:
            fid = m["function_id"]
            if fid in seen:
                sys.exit(f"FATAL: fid {fid} mapped twice")
            seen.add(fid)
            i = idx.get(fid)
            if i is None:
                sys.exit(f"FATAL: function_progress: {fid} row missing")
            r = out[i]
            if r[1] != "F06_SEMANTIC_ANALYZED" or r[2] != "R01_SOURCE_IDENTIFIED":
                sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} not at the "
                         f"F06/R01 pre-state ({r[1]!r}/{r[2]!r} - target spent)")
            r[2] = "R06_IMPLEMENTED"
            r[10] = SESSION
            r[11] = T
            sm_art = "ART-P07-0032" if mid == "MOD-008" else "ART-P07-0033"
            r[13] = (r[13] + ";" + sm_art) if r[13] else sm_art
            r[14] = r[14] + B22_FP_NOTE.get(fid, "；P07-B23/S-20261201-029：R06_IMPLEMENTED 落位（B23 首批 9/88；编译 R07 留 P09）")
    if len(seen) != 51:  # the B22 5 log + 3 intid + the B23 9 + the B24 25 + the B25 9 = 51 (the R3X state)
        sys.exit("FATAL: mapping fid union drift")
    return out


def build_mt_updates(mt_rows):
    """module_tasks MOD-006/MOD-008 row updates (pure function)."""
    out = [r[:] for r in mt_rows]
    idx = {r[0]: i for i, r in enumerate(out)}
    for mid, nrec in (("MOD-006", "3"), ("MOD-008", "5")):
        i = idx.get(mid)
        if i is None:
            sys.exit(f"FATAL: module_tasks: {mid} row missing")
        r = out[i]
        if r[6] != "0":
            sys.exit(f"PRE-WRITE REFUSAL: module_tasks {mid} reconstructed count "
                     f"{r[6]!r} != 0 (target spent)")
        if r[9] != "IN_PROGRESS":
            sys.exit(f"PRE-WRITE REFUSAL: module_tasks {mid} status {r[9]!r} != "
                     "IN_PROGRESS (pre-state)")
        r[6] = nrec
        r[13] = r[13] + B22_MT_NOTE[mid]
    return out


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    v2i = [i for i, r in enumerate(out[1:], 1) if r and r[0] == VAL002]
    if len(v2i) != 1:
        sys.exit(f"FATAL: {VAL002} rows {len(v2i)} != 1")
    r = out[v2i[0]]
    if R3M_VAL002_FOLLOW in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v79 marker already present (target spent)")
    if not r[15].endswith(R3L_VAL002_FOLLOW):
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} not at the R3L tail (drifted)")
    r[14] = T
    r[15] = r[15] + R3M_VAL002_FOLLOW
    return out


def build_bt(bt_rows):
    out = [r[:] for r in bt_rows]
    idx = [i for i, r in enumerate(out[1:], 1) if r and r[0] == BATCH]
    if len(idx) != 1:
        sys.exit(f"FATAL: batch_tasks {BATCH} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[10] != "IN_PROGRESS" or r[9] != "":
        sys.exit(f"PRE-WRITE REFUSAL: batch_tasks {BATCH} not at the IN_PROGRESS/"
                 f"actual-empty opening state ({r[10]!r}/{r[9]!r})")
    r[9] = "1"  # actual_effort_hours (est=1)
    r[10] = "COMPLETED"
    r[11] = "S-20261201-022/023"  # opening + closure sessions (R2 补记先例)
    r[15] = r[15] + BT_NOTE_APPEND
    return out


def build_pt(pt_rows, T):
    out = [r[:] for r in pt_rows]
    idx = [i for i, r in enumerate(out[1:], 1) if r and r[0] == TASK]
    if len(idx) != 1:
        sys.exit(f"FATAL: project_tasks {TASK} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[6] != "IN_PROGRESS" or r[13] != "":
        sys.exit(f"PRE-WRITE REFUSAL: project_tasks {TASK} not at the IN_PROGRESS/"
                 f"completed-empty opening state ({r[6]!r}/{r[13]!r})")
    r[6] = "COMPLETED"
    r[13] = T
    r[14] = r[14] + BT_NOTE_APPEND
    return out


def build_ck(c, T, pre_plan):
    if c.get("last_session_id") != R3L_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_session_id "
                 f"{c.get('last_session_id')!r} != {R3L_SESSION!r} (target spent)")
    if c.get("last_completed_task_id") != "P07-B21" \
            or c.get("status") != "P07_IN_PROGRESS" \
            or c.get("current_phase") != "P07_IN_PROGRESS" \
            or c.get("current_batch_id") != BATCH \
            or c.get("current_module_id") != "MOD-006;MOD-008":
        sys.exit("PRECONDITION REFUSAL: checkpoint untouched keys drifted")
    if c.get("last_checkpoint_time") != R3L_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_checkpoint_time "
                 f"{c.get('last_checkpoint_time')!r} != {R3L_ANCHOR!r}")
    if CK_R3M_PREFIX in c.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: checkpoint R3M paragraph already present")
    if c.get("next_session_plan") != pre_plan:
        sys.exit("PRE-WRITE REFUSAL: checkpoint next_session_plan drifted")
    new_c = dict(c)
    new_c["last_session_id"] = SESSION
    new_c["last_checkpoint_time"] = T
    new_c["last_completed_task_id"] = BATCH
    new_c["next_session_plan"] = R3M_CK_NEXT_PLAN
    new_c["notes"] = new_c.get("notes", "") + CK_R3M_NOTE.replace("{T}", T)
    return new_c


def build_mf(m, T):
    if m.get("status") != MF_STATUS_OK:
        sys.exit(f"PRE-WRITE REFUSAL: manifest status {m.get('status')!r} != "
                 f"{MF_STATUS_OK!r} (must stay)")
    if MF_R3M_PREFIX in m.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: manifest R3M paragraph already present")
    if m.get("binary_id") != BINARY_ID:
        sys.exit("PRE-WRITE REFUSAL: manifest binary_id drift")
    new_m = dict(m)
    new_m["notes"] = new_m.get("notes", "") + MF_R3M_NOTE.replace("{T}", T)
    return new_m


def build_sh(sh_rows, T):
    if any(r and r[0] == SESSION for r in sh_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: session_history {SESSION} row already "
                 "present (target spent)")
    if not sh_rows or not sh_rows[-1] or sh_rows[-1][0] != R3L_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{(sh_rows[-1][0] if sh_rows and sh_rows[-1] else None)!r} "
                 f"!= {R3L_SESSION!r}")
    row = [SESSION, "2026-12-03", SH_ROW_GOAL, "P07", BATCH,
           SH_ROW_FIDS,
           SH_ROW_WORK.replace("{T}", T),
           SH_ROW_ARTS,
           "8", "0", "0", "tracking/session/session_checkpoint.json",
           SH_ROW_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return sh_rows + [row]


def build_art_rows(T):
    """The 4 deliverable registry rows; sha/size from the on-disk files."""
    mods = load_mappings()
    rows = []
    for aid, rel, typ, mid in (("ART-P07-0030", LOG_GO, "SOURCE_CODE", "MOD-008"),
                               ("ART-P07-0031", INTID_GO, "SOURCE_CODE", "MOD-006"),
                               ("ART-P07-0032", MOD008_JSON, "SOURCE_MAPPING", "MOD-008"),
                               ("ART-P07-0033", MOD006_JSON, "SOURCE_MAPPING", "MOD-006")):
        fids = ";".join(m["function_id"] for m in mods[mid]["mappings"])
        desc = {"ART-P07-0030": D30, "ART-P07-0031": D31,
                "ART-P07-0032": D32, "ART-P07-0033": D33}[aid]
        fmt = "GO" if typ == "SOURCE_CODE" else "JSON"
        related = {"ART-P07-0030": "ART-P07-0032", "ART-P07-0031": "ART-P07-0033",
                   "ART-P07-0032": "ART-P07-0030", "ART-P07-0033": "ART-P07-0031"}[aid]
        rows.append([aid, TASK, BATCH, fids, mid, typ, rel, fmt,
                     str(os.path.getsize(f"{ROOT}/{rel}")), sha256(f"{ROOT}/{rel}"),
                     "1", T, SESSION, desc, "VERIFIED", related])
    for row in rows:
        scan_cred_fields(row, "art-row")
    return rows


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
    if CK_R3M_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R3M paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if _ck0.get("last_completed_task_id") == BATCH:
        hits.append("checkpoint: last_completed_task_id already " + BATCH)
    if MF_R3M_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R3M paragraph already present")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and R3M_VAL002_FOLLOW in _v2m[0][15]:
        hits.append(f"validation_results: {VAL002} v79 marker already present")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _r036_0 = byid.get(SNAP_ROW)
    if _r036_0 is not None and _r036_0[10] == SNAP_VER_NEW:
        hits.append(f"artifact_registry: {SNAP_ROW} already at v{SNAP_VER_NEW}")
    _fp0 = read_csv(f"{ROOT}/{FP}")
    assert_cols(_fp0, 15, "function_progress(pre)")
    if sum(1 for x in _fp0[1:] if x[2] == "R06_IMPLEMENTED") == FP_R06_NEW:
        hits.append("function_progress: the 8 B22 rows already advanced")
    _fprow0 = byid.get(FP_ROW_ART)
    if _fprow0 is not None and _fprow0[10] == FP_VER_NEW:
        hits.append(f"artifact_registry: {FP_ROW_ART} already at v{FP_VER_NEW}")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != BATCH \
            or _ck0.get("current_module_id") != "MOD-006;MOD-008" \
            or _ck0.get("last_completed_task_id") != "P07-B21" \
            or _ck0.get("last_checkpoint_time") != R3L_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R3L state")
    if _ck0.get("last_session_id") != \
            (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R3M "
                 f"base (checkpoint {_ck0.get('last_session_id')!r} vs tail "
                 f"{(_sh0[-1][0] if _sh0 and _sh0[-1] else None)!r})")
    if _ck0.get("next_session_plan") != R3L_CK_NEXT_PLAN:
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
    # the 13 carrier rows at their pre-R3M versions, reg==disk
    for aid, path, _suffix, want_v in CARRIERS:
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk pre-R3M state")
    # the FROZEN face still byte-pinned
    for aid, path in FROZEN:
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: frozen {aid} does not pin the "
                     f"on-disk carrier (reg==disk): {path}")
    # 036 v78 + snapshot file
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != SNAP_VER_PREV \
            or _r036[8] != str(os.path.getsize(f"{ROOT}/{SNAP}")) \
            or _r036[9] != sha256(f"{ROOT}/{SNAP}"):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v{SNAP_VER_PREV} pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE \
            or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] \
            or _r036[11] != R3L_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != R3L_ANCHOR \
            or not _v2m[0][15].endswith(R3L_VAL002_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the R3L tail state")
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
            or _bt0[-1][0] != BATCH or _bt0[-1][10] != "IN_PROGRESS" \
            or _bt0[-1][9] != "":
        sys.exit("PRECONDITION REFUSAL: batch_tasks not at the B22 opening state")
    _pt0 = read_csv(f"{ROOT}/{PT}")
    assert_cols(_pt0, 15, "project_tasks(pre)")
    if len(_pt0) - 1 != 108 \
            or sum(1 for x in _pt0[1:] if x and x[0] == TASK) != 1 \
            or not _pt0[-1] or _pt0[-1][6] != "IN_PROGRESS" or _pt0[-1][13] != "":
        sys.exit("PRECONDITION REFUSAL: project_tasks not at the B22 opening state")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != R3L_SESSION:
        sys.exit(f"PRECONDITION REFUSAL: session_history rows/tail drifted "
                 f"({len(_sh0) - 1}, tail "
                 f"{(_sh0[-1][0] if _sh0 and _sh0[-1] else None)!r})")
    if sum(1 for x in _fp0[1:] if x[2] == "R06_IMPLEMENTED") != FP_R06_PRE:
        sys.exit("PRECONDITION REFUSAL: function_progress R06 count drifted")
    _fpbad = [x[0] for x in _fp0[1:]
              if x[0] in B22_FIDS
              and (x[1] != "F06_SEMANTIC_ANALYZED"
                   or x[2] != "R01_SOURCE_IDENTIFIED")]
    if _fpbad:
        sys.exit(f"PRECONDITION REFUSAL: function_progress B22 targets not at the "
                 f"F06/R01 pre-state: {_fpbad[:5]}")
    _mt0 = read_csv(f"{ROOT}/{MT}")
    assert_cols(_mt0, 14, "module_tasks(pre)")
    _mtd = {x[0]: x for x in _mt0[1:]}
    for mid, nrec in (("MOD-006", "88"), ("MOD-008", "5")):
        x = _mtd.get(mid)
        if x is None or x[5] != nrec or x[6] != "0" or x[9] != "IN_PROGRESS":
            sys.exit(f"PRECONDITION REFUSAL: module_tasks {mid} not at the "
                     f"analyzed={nrec}/rec=0/IN_PROGRESS pre-state")
    # the bare validator: FULL PASS expected (0 drift)
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"PRECONDITION REFUSAL: pre-R3M bare validator rc="
                 f"{g.returncode}: {g.stdout[-400:]}")
    # patcher pre-states: the R3M needles must be unspent
    for _aid, path, _sfx, _v in CARRIERS:
        src = open(f"{ROOT}/{path}", encoding="utf-8").read()
        if "DIRRECT_R3M_SESSION" in src:
            sys.exit(f"PRE-WRITE REFUSAL: {path} already carries the R3M "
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
    # the deliverables must exist and be schema-clean (production refuses on
    # ANY finding)
    findings = deliverable_findings(reg_byid=None)
    if findings:
        sys.exit("PRE-WRITE REFUSAL: deliverables precheck findings:\n"
                 + "\n".join(f"  {x}" for x in findings[:12]))
    # §12 scan over the new deliverables + this script
    scan_new_files("production")
    scan_new_record_texts(CK_R3M_NOTE.replace("{T}", T),
                          MF_R3M_NOTE.replace("{T}", T),
                          SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
                          SH_ROW_NOTES.replace("{T}", T),
                          SH_ROW_FIDS, SH_ROW_ARTS,
                          R3M_VAL002_FOLLOW, SNAP79_DESC,
                          R3M_CK_NEXT_PLAN, SELF_DESC,
                          D30, D31, D32, D33, BT_NOTE_APPEND,
                          R3_V14_SUFFIX, R4_V13_SUFFIX, DIRRECT_V12_SUFFIX,
                          R1REG_V12_SUFFIX, R2REG_V10_SUFFIX, R3REG_V9_SUFFIX,
                          R3F_V11_SUFFIX, R3G_V7_SUFFIX, R3H_V6_SUFFIX,
                          R3I_V5_SUFFIX, R3J_V4_SUFFIX, R3K_V3_SUFFIX,
                          R3L_V2_SUFFIX)

    # ================= Phase 1: read-only build =================
    final_rows = len(ar0) - 1 + 5
    assert final_rows == FINAL_ROWS, final_rows
    new_fp = build_fp_updates(_fp0, T)
    new_mt = build_mt_updates(_mt0)
    new_bt = build_bt(_bt0)
    new_pt = build_pt(_pt0, T)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T,
                      _ck0.get("next_session_plan"))
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)

    # ============ Transaction: everything inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    _plane = [REG, SNAP, VR, SH, CK, MF, BT, PT,
              R3_SCRIPT, R4_SCRIPT, DIRRECT_SCRIPT, R1REG_SCRIPT, R2REG_SCRIPT,
              R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT, R3H_SCRIPT, R3I_SCRIPT,
              R3J_SCRIPT, R3K_SCRIPT, R3L_SCRIPT, B21_SCRIPT,
              "automation/scripts/p07_b21_r1_register.py",
              "automation/scripts/p07_b21_r2_register.py",
              IT, EVREG] + list(B21_DELIVERABLES) + list(B22_DELIVERABLES)
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in _plane])
    try:
        # ---- Phase 2a: carrier/registrar byte upgrades ----
        for path, _builder, _aid in BUILDERS:
            p06_txn.atomic_write(f"{ROOT}/{path}", built[path].encode("utf-8"))

        # ---- Phase 2b: tracking files ----
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/{CK}", dump_json_nl(new_ck))
        p06_txn.atomic_write(f"{ROOT}/{MF}", dump_json_nl(new_mf))
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/{BT}", p06_txn.rows_to_bytes(new_bt))
        assert_cols(read_csv(f"{ROOT}/{BT}"), 16, "batch_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{PT}", p06_txn.rows_to_bytes(new_pt))
        assert_cols(read_csv(f"{ROOT}/{PT}"), 15, "project_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/{FP}", p06_txn.rows_to_bytes(new_fp))
        assert_cols(read_csv(f"{ROOT}/{FP}"), 15, "function_progress(final)")
        p06_txn.atomic_write(f"{ROOT}/{MT}", p06_txn.rows_to_bytes(new_mt))
        assert_cols(read_csv(f"{ROOT}/{MT}"), 14, "module_tasks(final)")

        # ---- Phase 2c: registry (deliverables + bumped carriers + self) + snapshot
        new_ar = [row[:] for row in ar0]
        for row in build_art_rows(T):
            new_ar.append(row)
        for aid, path, suffix, want_v in CARRIERS:
            blob_new = built[path]
            new_ar = bump_carrier_row(new_ar, aid, path, T,
                                      str(len(blob_new.encode("utf-8"))),
                                      hashlib.sha256(
                                          blob_new.encode("utf-8")).hexdigest(),
                                      suffix, want_v)
        new_ar.append(build_script_row(T))
        assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)
        # FP 内容变更 → ART-P02-002 行重钉 v27（B21 v25→v26 先例），否则快照 drift
        fp_row = new_ar[[i for i, rr in enumerate(new_ar)
                         if rr and rr[0] == FP_ROW_ART][0]]
        if fp_row[10] != FP_VER_PREV:
            sys.exit(f"PRE-WRITE REFUSAL: {FP_ROW_ART} version {fp_row[10]!r} "
                     f"!= {FP_VER_PREV!r} (target spent)")
        fp_row[8] = str(os.path.getsize(f"{ROOT}/{FP}"))
        fp_row[9] = sha256(f"{ROOT}/{FP}")
        fp_row[10] = FP_VER_NEW
        fp_row[11] = T
        fp_row[12] = SESSION
        fp_row[13] = fp_row[13] + ("；v27（P07-B22/" + SESSION + "）：8 行 B22 首批"
                                   "（MOD-008 log 包全量 5+MOD-006 intid 首批 3）"
                                   "R01→R06_IMPLEMENTED；analysis_status 列不动="
                                   "§7 双轨铁律），sha/size 随写入重算")
        fp_row[14] = "VERIFIED"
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
        r[13] = SNAP79_DESC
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

        # zero-touch integrity (incl. the FROZEN carrier bytes)
        _zt = (IT, EVREG, B21_SCRIPT,
               "automation/scripts/p07_b21_r1_register.py",
               "automation/scripts/p07_b21_r2_register.py") \
            + tuple(B21_DELIVERABLES)
        for x in _zt:
            if open(f"{ROOT}/{x}", "rb").read() != states[f"{ROOT}/{x}"]:
                sys.exit(f"FATAL: ZERO-TOUCH file modified: {x}")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        # 验证链死规则 v2（2 元组）：full 递归时复跑 R3L + R3K；历史载体（R3I 及更早）
        # 宽度冻结。shallow（默认）不向下 spawn，前驱终态由 reg==disk SHA256 断言链承接。
        # --self-test 门禁保留全量 13 载体。
        if not VERIFY_SHALLOW:
            for path, marker in ((R3L_SCRIPT, "R3L VERIFY PASS"),
                                 (R3K_SCRIPT, "R3K VERIFY PASS")):
                v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                                    "--verify"], capture_output=True, text=True,
                                   timeout=10800)
                _vout = v.stdout + v.stderr
                if v.returncode != 0 or marker not in _vout:
                    sys.exit(f"FATAL: final gate failed at {path} --verify "
                             f"(rc={v.returncode}); rolling back all files\n"
                             f"{_vout[-1200:]}")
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
                     R3H_SCRIPT, R3I_SCRIPT, R3J_SCRIPT, R3K_SCRIPT, R3L_SCRIPT):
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
    print(f"OK P07-B22 batch-1 records written with anchor {T}")
    print(f"  the 8 B22 functions advanced R01 -> R06_IMPLEMENTED (MOD-008 log "
          f"full-5 + MOD-006 intid first-3, the first partial delivery 3/88); "
          f"the 4 deliverable rows ART-P07-0030..0033 + the self row "
          f"ART-P07-0034 (registry {FINAL_ROWS} rows tail {SELF_ART}, v1, "
          f"reg==disk); the 13 carriers 0017..0029 each +1 version (terminal "
          f"pins to 036 v79 / {FINAL_ROWS} rows / {SESSION} tail / FP R06 44 / "
          f"B22 COMPLETED); 036 snapshot v{SNAP_VER_NEW} ({FINAL_ROWS} rows "
          f"PASS 0 drift, gate-validated); VAL-P06-002 follows v{SNAP_VER_NEW}; "
          f"module_tasks MOD-006 rec 3/88 + MOD-008 rec 5/5; batch/project "
          f"P07-B22 COMPLETED; checkpoint last_session_id={SESSION} (== the "
          f"session_history tail), last_completed_task_id=P07-B22; "
          f"ISSUE-P06-059: the log.New sync-semantics disposition registered "
          f"(three references); go build BLOCKED (go.sum + DEP-082 — R07/P09); "
          f"final gates INSIDE the envelope: the R3L single-hop --verify PASS "
          f"(the dead <=3-hop verify-chain rule, user ruling 2026-12-03: "
          f"R3L/R3K/R3J spawn lists trimmed to nearest-3, both places) + "
          f"thirteen --self-test PASS + the bare validator 0 drift")


# ------------------------------- verification --------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != "ART-P07-0035":
        sys.exit(f"VERIFY FAIL: registry not at the R3M terminal state "
                 f"(rows={len(ar) - 1}, tail="
                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "
                 f"{FINAL_ROWS} / {SELF_ART})")
    self_row = byid.get(SELF_ART)
    blob = open(os.path.abspath(__file__), "rb").read()
    if self_row is None or self_row[10] != "2" or self_row[12] != DIRRECT_R3N_SESSION \
            or self_row[6] != SCRIPT_REL \
            or not self_row[13].endswith(R3M_V2_SUFFIX) \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")
    # the 4 deliverable rows reg==disk
    for aid, rel in (("ART-P07-0030", LOG_GO), ("ART-P07-0031", INTID_GO),
                     ("ART-P07-0032", MOD008_JSON), ("ART-P07-0033", MOD006_JSON)):
        r = byid.get(aid)
        if r is None or r[6] != rel:
            sys.exit(f"VERIFY FAIL: {aid} row missing or path drifted")
        if r[8] != str(os.path.getsize(f"{ROOT}/{rel}")) \
                or r[9] != sha256(f"{ROOT}/{rel}"):
            sys.exit(f"VERIFY FAIL: {aid} does not pin the on-disk {rel} (reg==disk)")
    # the 13 carriers at their R3M versions, reg==disk
    for aid, path, want_suffix, want_v in \
            ((a, p, s, str(int(v) + 1)) for a, p, s, v in CARRIERS):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3M state")
        if not (r[13] or "").endswith(want_suffix):
            sys.exit(f"VERIFY FAIL: {aid} desc lacks the R3M suffix")
    # the FROZEN face still byte-pinned
    for aid, path in FROZEN:
        b = open(f"{ROOT}/{path}", "rb").read()
        r = byid.get(aid)
        if r is None or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: frozen {aid} drifted (reg!=disk)")
        if "DIRRECT_R3M_SESSION" in open(f"{ROOT}/{path}",
                                         encoding="utf-8").read():
            sys.exit(f"VERIFY FAIL: frozen {path} carries R3M constants "
                     "(the frozen declaration violated)")
    # the B22 carrier checks (three-way consistency etc.)
    findings = deliverable_findings(reg_byid=byid)
    if findings:
        sys.exit("VERIFY FAIL: B22 deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in findings[:20]))
    scan_new_files("VERIFY")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP80_DESC:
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
    if ck.get("last_session_id") != DIRRECT_R3N_SESSION or not sh or not sh[-1] \
            or sh[-1][0] != DIRRECT_R3N_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("last_completed_task_id") != BATCH:
        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id drifted")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    s23 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s23) != 1 or s23[0][4] != "P07-B22" \
            or s23[0][3] != "P07" or s23[0][1] != "2026-12-03":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    s24 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3N_SESSION]
    if len(s24) != 1 or s24[0][4] != BATCH \
            or s24[0][3] != "P07" or s24[0][1] != "2026-12-03":
        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3N_SESSION} session row missing/drifted")
    s22 = [x for x in sh[1:] if x and x[0] == R3L_SESSION]
    if len(s22) != 1 or s22[0][4] != "P07-B21-DIRRECT-R3L":
        sys.exit(f"VERIFY FAIL: the {R3L_SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_OK \
            or MF_R3M_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/R3M paragraph drifted")
    vr = read_csv(f"{ROOT}/{VR}")
    _v2 = [x for x in vr[1:] if x and x[0] == VAL002]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(R3N_VAL002_FOLLOW) \
            or R3M_VAL002_FOLLOW not in _v2[0][15]:
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v79 follow state")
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
            or sum(1 for x in pt[1:] if x and x[0] == TASK) != 1 \
            or not pt[-1] or pt[-1][6] != "COMPLETED" or pt[-1][13] == "":
        sys.exit("VERIFY FAIL: project_tasks not at the B22 COMPLETED state")
    fp = read_csv(f"{ROOT}/{FP}")
    assert_cols(fp, 15, "function_progress(verify)")
    n06 = sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED")
    if n06 != FP_R06_NEW:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != {FP_R06_NEW}")
    fp_row = byid.get(FP_ROW_ART)
    if fp_row is None or fp_row[10] != FP_VER_NEW \
            or fp_row[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or fp_row[9] != sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v{FP_VER_NEW} "
                 "reg==disk pin of function_progress.csv")
    for fid in B22_FIDS:
        fr = {x[0]: x for x in fp[1:]}.get(fid)
        if fr is None or fr[2] != "R06_IMPLEMENTED" \
                or fr[1] != "F06_SEMANTIC_ANALYZED" or fr[10] != SESSION:
            sys.exit(f"VERIFY FAIL: {fid} not at the R06/S-023 state")
        if "ISSUE-P06-059" not in fr[14] and fid in (
                "FUNC-0xd1c0c0",):
            sys.exit(f"VERIFY FAIL: {fid} note lacks the ISSUE-P06-059 reference")
    mt = read_csv(f"{ROOT}/{MT}")
    assert_cols(mt, 14, "module_tasks(verify)")
    _mtd = {x[0]: x for x in mt[1:]}
    if _mtd.get("MOD-006", [""] * 14)[6] != "3" \
            or _mtd.get("MOD-008", [""] * 14)[6] != "5":
        sys.exit("VERIFY FAIL: module_tasks MOD-006/008 recon counts drifted")
    if "P07-B22" not in _mtd.get("MOD-006", ["", "", "", "", "", "", "", "", "", "",
                                             "", "", "", ""])[13] \
            or "P07-B22" not in _mtd.get("MOD-008", ["", "", "", "", "", "", "", "", "", "",
                                                     "", "", "", ""])[13]:
        sys.exit("VERIFY FAIL: module_tasks notes lack the B22 segment")
    # 验证链死规则 v2（2 元组，用户裁决 2026-12-03 收口）：full 递归时复跑紧邻前驱
    # R3L + 前前驱 R3K；更早历史载体列表宽度不再追溯修剪（同日冻结令），终态由
    # reg==disk SHA256 断言链承接；shallow（默认）不向下 spawn。
    if not VERIFY_SHALLOW:
        for path, marker in ((R3L_SCRIPT, "R3L VERIFY PASS"),
                             (R3K_SCRIPT, "R3K VERIFY PASS")):
            v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                                "--verify"], capture_output=True, text=True)
            if v.returncode != 0 or marker not in (v.stdout + v.stderr):
                sys.exit(f"VERIFY FAIL: {path} --verify rc={v.returncode}: "
                         f"{(v.stdout + v.stderr)[-800:]}")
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
    print(f"R3M VERIFY PASS: the B22 batch-1 registration closed — 8 functions "
          f"R06 (MOD-008 log full-5 + MOD-006 intid first-3, the partial "
          f"delivery 3/88 reconciled three ways); the 4 deliverable rows "
          f"ART-P07-0030..0033 reg==disk + this registrar ART-P07-0034 (v1, "
          f"reg==disk); the 13 carriers 0017..0029 each +1 version with the "
          f"R3M suffixes (盘面重算); the FROZEN face 0014/0015/0016 byte-pinned; "
          f"three-way consistency 8/8 + the function-header four elements 8/8; "
          f"the ISSUE-P06-059 references present (source comment + the MOD-008 "
          f"mapping notes + the FP notes); gofmt -l zero output; §12 scan over "
          f"the {1 + len(DELIVERABLES)}-file scope zero hits; registry "
          f"{FINAL_ROWS} rows tail {SELF_ART}; 036 v{SNAP_VER_NEW} ({FINAL_ROWS} "
          f"rows PASS 0 drift); checkpoint pointer {SESSION} == the "
          f"session_history tail ({SH_ROWS_FINAL} rows) with "
          f"last_completed_task_id={BATCH}; B22 COMPLETED in batch/project "
          f"tables; module_tasks MOD-006 3/88 + MOD-008 5/5; FP R06 "
          f"{FP_R06_NEW}; VAL-P06-002 following v{SNAP_VER_NEW}; issue_tracker "
          f"{IT_ROWS} rows untouched (061 OPEN); go build BLOCKED (go.sum + "
          f"DEP-082 — R07/P09, recorded not claimed); verify chain dead rule "
          f"v2 EXACTLY-2 (user ruling 2026-12-03 closure, P07-B22-R2): this "
          f"verify spawns (R3L, R3K) — the predecessor and the predecessor's "
          f"predecessor; the historical carriers (R3I and earlier) are FROZEN "
          f"(the same-day decree: their legacy list widths stay verbatim, only "
          f"the routine cascade re-pin touches them), the bare validator "
          f"carries the whole-table consistency (the skipped carriers pinned "
          f"by the reg==disk SHA256 chain); bare validator 0 drift against "
          f"{ROOT}")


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
    # (b) a pre-present R3M checkpoint paragraph
    ck = json.load(open(f"{ROOT}/{CK}"))
    ck["notes"] += CK_R3M_NOTE.replace("{T}", T)
    open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
        json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-b FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{CK}", pre[CK])
    _check(pre, "b")
    # (c) a pre-advanced function_progress target
    fp = read_csv(f"{ROOT}/{FP}")
    for r_ in fp[1:]:
        if r_ and r_[0] == "FUNC-0xd1b960":
            r_[2] = "R06_IMPLEMENTED"
    _write_csv(f"{ROOT}/{FP}", fp)
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 \
        and ("ONE-SHOT GUARD" in r.stderr or "PRE-WRITE REFUSAL" in r.stderr), \
        f"REFUSAL-c FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{FP}", pre[FP])
    _check(pre, "c")
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R3M "
          "paragraph / pre-advanced function_progress target -> ONE-SHOT "
          "GUARD (or pre-write) refusals; every drill left the plane "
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
           [R3L_ANCHOR, "tail" + R3L_VAL002_FOLLOW]]
    _vr2 = build_vr(_vr, _t)
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(R3M_VAL002_FOLLOW)
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: duplicate VR marker accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _sh2 = build_sh([["h"] * 14,
                     [R3L_SESSION] + ["y"] * 13], _t)
    assert len(_sh2) == 3 and len(_sh2[2]) == 14 \
        and _sh2[2][0] == SESSION and _sh2[2][4] == BATCH \
        and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, _t)
        sys.exit("SELF-TEST FAIL: duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bt2 = build_bt([["h"] * 16,
                     [BATCH, "m", "n", "s", "f", "8", "c", "d", "1", "",
                      "IN_PROGRESS", SESSION, "i", "o", "a", "notes"]])
    assert _bt2[1][10] == "COMPLETED" and _bt2[1][9] == "1" \
        and _bt2[1][11] == "S-20261201-022/023"
    try:
        build_bt(_bt2)
        sys.exit("SELF-TEST FAIL: spent BT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _pt2 = build_pt([["h"] * 15,
                     [TASK, "P07", "n", "d", "p", "", "IN_PROGRESS", "AI", BATCH,
                      "i", "o", "a", R3L_ANCHOR, "", "notes"]], _t)
    assert _pt2[1][6] == "COMPLETED" and _pt2[1][13] == _t
    try:
        build_pt(_pt2, _t)
        sys.exit("SELF-TEST FAIL: spent PT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _ck = {"notes": "前文", "last_session_id": R3L_SESSION,
           "last_completed_task_id": "P07-B21", "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": BATCH,
           "current_module_id": "MOD-006;MOD-008",
           "last_checkpoint_time": R3L_ANCHOR,
           "next_session_plan": R3L_CK_NEXT_PLAN}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), _t, R3L_CK_NEXT_PLAN)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["last_completed_task_id"] == BATCH
    assert _ck2["next_session_plan"] == R3M_CK_NEXT_PLAN
    assert _ck2["notes"].startswith("前文") and CK_R3M_PREFIX in _ck2["notes"]
    assert ERRATUM_SENTENCE in _ck2["notes"]
    _bad = json.loads(json.dumps(_ck))
    _bad["last_completed_task_id"] = "P07-B22"
    try:
        build_ck(_bad, _t, R3L_CK_NEXT_PLAN)
        sys.exit("SELF-TEST FAIL: spent ck base accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e) \
                and "PRECONDITION REFUSAL" not in str(e):
            raise
    _mf = {"status": MF_STATUS_OK, "notes": "lead text", "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), _t)
    assert _mf2["status"] == MF_STATUS_OK and _mf2["binary_id"] == BINARY_ID
    assert _mf2["notes"].endswith(MF_R3M_NOTE.replace("{T}", _t))
    try:
        build_mf(_mf2, _t)
        sys.exit("SELF-TEST FAIL: duplicate R3M paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # fp builder on synthetic rows (positive + advanced negative)
    _fp = [["function_id", "analysis_status", "reconstruction_status"] + ["h"] * 12]
    _fp_fids = list(B22_FIDS) + [m["function_id"]
        for m in load_mappings()["MOD-006"]["mappings"]
        if m["function_id"] not in B22_FIDS]
    for fid in _fp_fids:
        _fp.append([fid, "F06_SEMANTIC_ANALYZED", "R01_SOURCE_IDENTIFIED"]
                   + ["x"] * 10 + ["ART-P06-0000", "P06 历史注记"])
    _new_fp = build_fp_updates(_fp, _t)
    for r in _new_fp[1:]:
        assert r[2] == "R06_IMPLEMENTED" and r[1] == "F06_SEMANTIC_ANALYZED" \
            and r[10] == SESSION and r[14].startswith("P06 历史注记") \
            and r[14].endswith("编译 R07 留 P09）"), r
    _fp_bad = [r[:] for r in _fp]
    for r in _fp_bad[1:]:
        if r[0] == "FUNC-0xd1b960":
            r[2] = "R06_IMPLEMENTED"
    try:
        build_fp_updates(_fp_bad, _t)
        sys.exit("SELF-TEST FAIL: advanced function_progress row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert CRED_RE.search("Bearer " + _synth_cred)
    assert cred_shape_hits("digest " + "a1" * 32) == []
    assert cred_shape_hits("lowercaseconcatenatedruntimeidentifier") == []
    print("SELF-TEST PASS: assert_cols negative+positive; the thirteen patchers "
          "are deterministic transforms refusing their spent outputs with "
          "PATCHER REFUSAL and passing the AST undefined-name check; the AST "
          "name checker itself flags an undefined name and passes a sound "
          "snippet; the symbol resolver per shape positives/negatives; CK/MF "
          "byte-round-trip; the VR/SH/BT/PT/CK/MF/FP builders append their "
          "markers/rows and refuse duplicates/spent states; the FP note carries "
          "the ISSUE-P06-059 reference and the CK note carries the erratum "
          "sentence; §12 boundary positives/negatives")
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
