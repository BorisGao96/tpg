#!/usr/bin/env python3
"""P07-B21-DIRRECT-R3G consistency rectification: the external review of
cef0cfa ruled conditionally passed with two items —
  1. tracking/csv/validation_results.csv: the VAL-P06-002 notes tail still
     reads "跟随 v71 快照（P07-B21-DIRRECT-R3F）" while ART-P06-036 is at
     v72 (the same-round v70->v72 convergence left the marker text behind);
     the one v71 mention in session_history is a committed row (append-only,
     never rewritten) — the erratum is recorded in the new S-20261201-017
     row instead.
  2. automation/scripts/p07_dirrect_r3f_register.py: run_verify() asserts
     the self row's session/path but not its VERSION — the version pin is
     added (and kept current as this round re-pins the row to v5).

Closed this round: (a) the VAL-P06-002 notes gain an appended v72-correction
suffix (history append-only; the four endswith() assertions in r1reg/r2reg/
r3reg/r3f advance to the new tail; R3/R4 use contains-checks and stay green);
(b) r3f run_verify gains the version assert; (c) the registry cascade: 0023
v4->v5 (r3f bytes), 0017 v7->v8, 0018 v6->v7, 0019 v5->v6, 0020 v5->v6,
0021 v3->v4, 0022 v2->v3 (terminal pins to the R3G state), the new registrar
self-registered as ART-P07-0024; (d) the 036 snapshot v72->v73 (3920 rows,
the registry row count changed); (e) the four status surfaces appended
(S-20261201-017, checkpoint tail == session_history tail, manifest notes
append-only).

Zero-touch: function_progress / module_tasks / batch_tasks / project_tasks /
evidence_registry / issue_tracker (103 rows, 061 OPEN, created==updated) /
the six .go sources / go.mod / the six migrated mapping JSONs / the
B21+R1+R2 (b21_r) carrier bytes / the p03+p05 validators / any census /
the committed session_history rows.
"""
import csv, hashlib, json, os, re, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
BATCH = "P07-B21"
TASK = "P07-B21-DIRRECT-R3G"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
SH = "tracking/csv/session_history.csv"
VR = "tracking/csv/validation_results.csv"
IT = "tracking/csv/issue_tracker.csv"
EVREG = "tracking/csv/evidence_registry.csv"
CK = "tracking/session/session_checkpoint.json"
MF = "config/project_manifest.json"
FP = "tracking/csv/function_progress.csv"
MT = "tracking/csv/module_tasks.csv"
BT = "tracking/csv/batch_tasks.csv"
PT = "tracking/csv/project_tasks.csv"

DIRRECT_SCRIPT = "automation/scripts/p07_dirrect_register.py"
DIRRECT_SELF_ART = "ART-P07-0019"
B21_SCRIPT = "automation/scripts/p07_b21_register.py"
R3_SCRIPT = "automation/scripts/p07_b21_r3_register.py"
R3_SELF_ART = "ART-P07-0017"
R4_SCRIPT = "automation/scripts/p07_b21_r4_register.py"
R4_SELF_ART = "ART-P07-0018"
R1REG_SCRIPT = "automation/scripts/p07_dirrect_r1_register.py"
R1REG_SELF_ART = "ART-P07-0020"
R2REG_SCRIPT = "automation/scripts/p07_dirrect_r2_register.py"
R2REG_SELF_ART = "ART-P07-0021"
R3REG_SCRIPT = "automation/scripts/p07_dirrect_r3_register.py"
R3REG_SELF_ART = "ART-P07-0022"
R3F_SCRIPT = "automation/scripts/p07_dirrect_r3f_register.py"
R3F_SELF_ART = "ART-P07-0023"
SELF_ART = "ART-P07-0024"
SCRIPT_REL = "automation/scripts/p07_dirrect_r3g_register.py"

SESSION = "S-20261201-017"
SNAP_ROW = "ART-P06-036"
VAL002 = "VAL-P06-002"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

SNAP_VER_PREV = "72"
SNAP_VER_NEW = "80"
REG_ROWS_PRE = 3919
REG_TAIL_PREV = R3F_SELF_ART
FINAL_ROWS = 3931      # 3929 + the R3M round's deliverables+self row
IT_ROWS_PRE = 103
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
SH_ROWS_PRE = 97
BT_ROWS_PRE = 21
PT_ROWS_PRE = 107

R3F_ANCHOR = "2026-12-01T11:40:37Z"
R3F_CK_NEXT_PLAN = ('登记脚本自测断言修复完成（P07-B21-DIRRECT-R3F）：r1reg --self-test '
                    '的 DIRRECT 0022 计数断言放宽至实际计数（>=1），R3 登记脚本补丁器'
                    '针同步修复。下一步：P07 新重建批次待用户解锁（沿基础层→主链推进，'
                    '批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译'
                    '验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护'
                    '（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换'
                    '待用户操作）')
R3F_SESSION = "S-20261201-016"
R3G_DATE = "2026-12-01"

R3F_VAL002_FOLLOW = "；executed_at 跟随 v71 快照（P07-B21-DIRRECT-R3F）"
R3G_VAL002_FOLLOW = ("；executed_at 跟随 v72 快照（P07-B21-DIRRECT-R3G，v71 措辞"
                     "系同轮 v70→v72 收敛时的滞后标记，实际 executed_at/快照自 "
                     "R3F 起已为 v72，登记见 ART-P06-036）")
SNAP73_DESC = ('VAL-P06-002 验证记录（v73：P07-B21-DIRRECT-R3G 一致性整改'
               '（VR v71 措辞校正后缀+R3F 自行版本断言补齐+七载体终态级联）'
               '后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；'
               '生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 '
               '描述与 ISSUE-P06-014）')
R3G_CK_NEXT_PLAN = ('一致性整改完成（P07-B21-DIRRECT-R3G）：VAL-P06-002 notes '
                    '追加 v72 校正后缀（v71 措辞勘误，历史不改写），R3F 载体 '
                    'run_verify 补自行版本断言，七载体终态级联重钉。下一步：'
                    'P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 '
                    'module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译'
                    '验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes '
                    '维护（050/051/052/057/058/059/060/061+056/060/061 处置'
                    '门禁，凭据轮换待用户操作）')

R3G_SUFFIX = "；v+1（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）：终态钉扎维护至 R3G 终态；sha/size 随写入重算"
R3F_V5_SUFFIX = ("；v5（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）：run_verify "
                 "补自行登记行版本断言+终态钉扎维护至 R3G 终态；sha/size 随写入重算")
R3_CARRIER8_SUFFIX = ("；v8（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）："
                      "活树终态钉扎维护至 R3G 终态；sha/size 随写入重算")
R4_CARRIER7_SUFFIX = ("；v7（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）："
                      "活树终态钉扎维护至 R3G 终态；sha/size 随写入重算")
DIRRECT_V6_SUFFIX = ("；v6（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）："
                     "活树终态钉扎维护至 R3G 终态；sha/size 随写入重算")
R1REG_V6_SUFFIX = ("；v6（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）："
                   "VR 尾随新校正后缀推进+终态钉扎维护至 R3G 终态；sha/size 随写入重算")
R2REG_V4_SUFFIX = ("；v4（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）："
                   "VR 尾随新校正后缀推进+终态钉扎维护至 R3G 终态；sha/size 随写入重算")
R3REG_V3_SUFFIX = ("；v3（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）："
                   "VR 尾随新校正后缀推进+终态钉扎维护至 R3G 终态；sha/size 随写入重算")
R3_CARRIER7_TAIL = "；sha/size 随写入重算"
R4_CARRIER6_TAIL = "；sha/size 随写入重算"

CK_R3G_PREFIX = " P07-B21-DIRRECT-R3G（S-20261201-017"
MF_R3G_PREFIX = " P07-B21-DIRRECT-R3G (S-20261201-017"
# ---- R3M (the B22 batch-1 registration) constants, added by the R3M round ----
DIRRECT_R3M_SESSION = "S-20261201-023"   # the R3M round session id (the tail)
R3M_VAL002_FOLLOW = '；executed_at 跟随 v79 快照（P07-B22 首批重建登记）'
SNAP79_DESC = 'VAL-P06-002 验证记录（v79：P07-B22 首批重建登记（log 包全量 5+intid 首批 3）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3M_CK_NEXT_PLAN = 'P07-B22 首批重建登记完成（log 包全量 5+intid 首批 3，MOD-006 部分交付 3/88 首例如实调和；ISSUE-P06-059 按用户裁决同步语义处置——log.New 读侧加锁+三处引用落位）。下一步：外部复审 B22 首批；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3G_V7_SUFFIX = '；v7（P07-B22 首批/S-20261201-023 B22 首批重建登记）：终态钉扎维护至 B22 首批终态；sha/size 随写入重算'
R3F_V11_SUFFIX = '；v11（P07-B22 首批/S-20261201-023 B22 首批重建登记）：终态钉扎维护至 B22 首批终态；sha/size 随写入重算'
# ---- R3N (the verify-chain v2 convergence) constants, added by the R3N round ----
DIRRECT_R3N_SESSION = "S-20261201-024"   # the R3N round session id (the tail)
R3N_VAL002_FOLLOW = '；executed_at 跟随 v80 快照（P07-B22-R2 验证链死规则 v2 收敛）'
SNAP80_DESC = 'VAL-P06-002 验证记录（v80：P07-B22-R2 验证链死规则 v2（2 元组）收敛（R3M/R3L/R3K/R3J 四载体 spawn 列表修剪为 2 元组；历史载体冻结令——R3I 及更早宽度不再追溯修剪）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3N_CK_NEXT_PLAN = '验证链死规则 v2（2 元组）收敛完成（P07-B22-R2）：R3M/R3L/R3K/R3J 四载体 spawn 列表（run_verify+生产包络双处）修剪为 2 元组；历史载体冻结令落地——R3I 及更早宽度不再追溯修剪，仅例行级联重钉；AGENTS §12.1 规则 6 改写为冻结条款。下一步：外部复审 B22 首批（含 R3N 收敛轮）；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3G_V8_SUFFIX = '；v8（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
R3F_V12_SUFFIX = '；v12（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
# ---- R3L (the tail-read full-guard sweep + the B22 opening) constants, added by the R3L round ----
DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)
R3L_VAL002_FOLLOW = '；executed_at 跟随 v78 快照（P07-B21-DIRRECT-R3L IT 尾读与同类尾读全量守卫化+B22 开批）'
SNAP78_DESC = 'VAL-P06-002 验证记录（v78：P07-B21-DIRRECT-R3L IT 尾读与同类尾读全量守卫化+B22 开批后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3L_CK_NEXT_PLAN = 'IT 尾读与同类尾读全量守卫化完成+P07-B22 开批（P07-B21-DIRRECT-R3L）：12 活载体守卫化（AST 审计分类）+B22 首批行落表（MOD-006 intid 3+MOD-008 log 5，依赖闭包完整）。下一步：B22 首批实施（8 函数重建：log 包 5+intid 3，产出 2 源码+2 映射，沿 B21 产出规范；ISSUE-P06-059 按同步语义处置——用户裁决；MOD-006 部分交付 3/88 首例，summary 如实调和）；收口登记后外审。R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3G_V6_SUFFIX = '；v6（P07-B21-DIRRECT-R3L/S-20261201-022 IT 尾读与同类尾读全量守卫化）：活尾读守卫化 28 处（AST 审计：守卫 8/已保护 8/不可达 12）+终态钉扎维护至 R3L 终态；sha/size 随写入重算'
R3F_V10_SUFFIX = '；v10（P07-B21-DIRRECT-R3L/S-20261201-022 IT 尾读与同类尾读全量守卫化）：活尾读守卫化 19 处（AST 审计：守卫 6/已保护 2/不可达 11）+终态钉扎维护至 R3L 终态；sha/size 随写入重算'
# ---- R3K (empty-record hardening) constants, added by the R3K round ----
DIRRECT_R3K_SESSION = "S-20261201-021"   # the R3K round session id (the tail)
R3K_VAL002_FOLLOW = '；executed_at 跟随 v77 快照（P07-B21-DIRRECT-R3K 会话记录验证空记录健壮化）'
SNAP77_DESC = 'VAL-P06-002 验证记录（v77：P07-B21-DIRRECT-R3K 会话记录验证空记录健壮化后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3K_CK_NEXT_PLAN = '会话记录验证空记录健壮化完成（P07-B21-DIRRECT-R3K）：r3g session_record_findings 补空记录守卫（尾部空行 [] 产出具名 SESSION-RECORD EMPTY/tail finding，不再抛 IndexError）+self-test 两个空记录负向演练（良构对+尾空行 count 含空行/s17+尾空行且 S-018 缺失，各真实调用函数断言非空 findings），十载体+R3J 外层尾行检查守卫化并重钉至 R3K 终态。下一步：外部复审 R3K 轮整改；P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
R3G_V5_SUFFIX = '；v5（P07-B21-DIRRECT-R3K/S-20261201-021 会话记录验证空记录健壮化）：session_record_findings 补空记录守卫（尾部空行 [] 产出具名 SESSION-RECORD EMPTY/tail finding，不再抛 IndexError）+self-test 空记录负向演练 neg7/neg8；sha/size 随写入重算'
R3F_V9_SUFFIX = '；v9（P07-B21-DIRRECT-R3K/S-20261201-021 会话记录验证空记录健壮化）：终态钉扎维护至 R3K 终态；sha/size 随写入重算'
# ---- R3J (short-row hardening) constants, added by the R3J round ----
DIRRECT_R3J_SESSION = "S-20261201-020"   # the R3J round session id (the tail)
R3J_VAL002_FOLLOW = '；executed_at 跟随 v76 快照（P07-B21-DIRRECT-R3J 会话记录验证短行健壮化）'
SNAP76_DESC = 'VAL-P06-002 验证记录（v76：P07-B21-DIRRECT-R3J 会话记录验证短行健壮化后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3J_CK_NEXT_PLAN = '会话记录验证短行健壮化完成（P07-B21-DIRRECT-R3J）：r3g session_record_findings 补短行长度守卫（截断匹配行产出具名 SESSION-RECORD 截断 finding，不再抛 IndexError）+self-test 三个短行负向演练（s17 截 1 列/s17 截 4 列/s18 截 1 列，各自真实调用函数并断言非空 findings 含截断语义）。下一步：外部复审 R3J 轮整改；P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
R3G_V4_SUFFIX = '；v4（P07-B21-DIRRECT-R3J/S-20261201-020 会话记录验证短行健壮化）：session_record_findings 补短行长度守卫（截断匹配行产出具名 SESSION-RECORD 截断 finding，不再抛 IndexError）+self-test 三短行负向演练；sha/size 随写入重算'
R3F_V8_SUFFIX = '；v8（P07-B21-DIRRECT-R3J/S-20261201-020 会话记录验证短行健壮化）：终态钉扎维护至 R3J 终态；sha/size 随写入重算'
# ---- R3I (SH-verification-function extraction) constants, added by the R3I round ----
DIRRECT_R3I_SESSION = "S-20261201-019"   # the R3I round session id (the tail)
R3I_VAL002_FOLLOW = '；executed_at 跟随 v75 快照（P07-B21-DIRRECT-R3I 会话记录验证函数抽取）'
SNAP75_DESC = 'VAL-P06-002 验证记录（v75：P07-B21-DIRRECT-R3I 会话记录验证函数抽取后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3I_CK_NEXT_PLAN = '会话记录验证函数抽取完成（P07-B21-DIRRECT-R3I）：r3g 新增纯函数 session_record_findings（run_verify 委托+self-test 三负向用例真实调用验证函数并断言预期拒绝+正向用例），r3h self-test 经 importlib 复用同一函数（单源）。下一步：P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
R3G_V3_SUFFIX = '；v3（P07-B21-DIRRECT-R3I/S-20261201-019 会话记录验证函数抽取）：新增纯函数 session_record_findings（run_verify 委托+三负向用例真实调用+正向用例）；sha/size 随写入重算'
R3H_SESSION = 'S-20261201-018'
R3F_V7_SUFFIX = '；v7（P07-B21-DIRRECT-R3I/S-20261201-019 会话记录验证函数抽取）：终态钉扎维护至 R3I 终态；sha/size 随写入重算'
# ---- R3H (SH-verification rectification) constants, added by the R3H round ----
DIRRECT_R3H_SESSION = "S-20261201-018"   # the R3H round session id (the tail)
R3H_VAL002_FOLLOW = '；executed_at 跟随 v74 快照（P07-B21-DIRRECT-R3H 会话记录验证补齐）'
SNAP74_DESC = 'VAL-P06-002 验证记录（v74：P07-B21-DIRRECT-R3H 会话记录验证补齐后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3H_CK_NEXT_PLAN = '会话记录验证补齐完成（P07-B21-DIRRECT-R3H）：r3g run_verify 补 session_history 完整断言（14 列/行数/S-017 与 S-018 唯一性及关键字段钉扎）+self-test 负向 drills（尾行错值/行删除/列数破坏被拒）。下一步：P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
R3G_V2_SUFFIX = '；v2（P07-B21-DIRRECT-R3H/S-20261201-018 会话记录验证补齐）：run_verify 补 session_history 完整断言（14 列/行数/S-017 与 S-018 唯一性及关键字段/batch 列钉扎）+self-test 负向 drills；sha/size 随写入重算'
R3F_V6_SUFFIX = '；v6（P07-B21-DIRRECT-R3H/S-20261201-018 会话记录验证补齐）：终态钉扎维护至 R3H 终态；sha/size 随写入重算'
SH_ROWS_FINAL = 105
R3G_SESSION = "S-20261201-017"

CK_R3G_NOTE = (" P07-B21-DIRRECT-R3G（S-20261201-017 一致性整改，锚点 {T}）：外审对 "
               "cef0cfa 有条件通过提出两处一致性整改——①VAL-P06-002 notes 尾部 v71 "
               "措辞与 036 实际 v72 不一致：本轮在 VR notes 追加 v72 校正后缀（历史"
               "不改写；R1reg/R2reg/R3reg/R3F 四处 endswith 断言随新尾推进，R3/R4 "
               "contains 断言原样通过）；session_history 已提交行的 v71 字样不改写，"
               "勘误记于本会话行；②R3F 载体 run_verify 缺自行登记行版本断言：本轮"
               "补齐（v5）并随重钉保持。登记级联：0017 v8/0018 v7/0019 v6/0020 v6/"
               "0021 v4/0022 v3/0023 v5（终态钉扎至 R3G）+ART-P07-0024 自登记+036 "
               "快照 v72→v73（3920 行 0 drift）+VAL-P06-002 跟随 v72 校正；本 "
               "checkpoint last_session_id=S-20261201-017（恒等会话尾行）+"
               "last_checkpoint_time=锚点+next_session_plan 更新+notes 追加本段"
               "（历史段落零改写）；manifest status 不动，notes 追加英文 R3G 段；"
               "S-20261201-017 会话行。零触碰：function_progress/module_tasks/"
               "batch_tasks/project_tasks/evidence_registry/issue_tracker（103 行）/"
               "6 个 .go/go.mod/六份已迁移映射 JSON/B21+R1+R2（b21_r）载体字节/"
               "session_history 已提交行/p03+p05 验证器/census。")

MF_R3G_NOTE = (" P07-B21-DIRRECT-R3G (S-20261201-017, consistency rectification, "
               "anchor {T}): the external review of cef0cfa ruled conditionally "
               "passed with two consistency items. Closed this round: (1) the "
               "VAL-P06-002 notes gain an appended v72-correction suffix (the "
               "v71 wording was a stale marker from the same-round v70->v72 "
               "convergence; the actual executed_at/snapshot have been v72 "
               "since R3F; history append-only — the four endswith() "
               "assertions in r1reg/r2reg/r3reg/r3f advance to the new tail, "
               "the R3/R4 contains-checks pass unchanged; the one committed "
               "v71 mention in session_history is never rewritten and the "
               "erratum is recorded in the new session row); (2) the R3F "
               "carrier run_verify gains its own-row version assert (v5). "
               "Cascade: 0017 v8 / 0018 v7 / 0019 v6 / 0020 v6 / 0021 v4 / "
               "0022 v3 / 0023 v5 (terminal pins to the R3G state) + the "
               "self row ART-P07-0024 + the 036 snapshot v72->v73 (3920 rows "
               "PASS 0 drift) + VAL-P06-002 follows the v72 correction; this "
               "checkpoint's last_session_id = S-20261201-017 (== the "
               "session_history tail), last_checkpoint_time = the anchor, "
               "next_session_plan updated, notes gained this appended "
               "paragraph (history zero-rewritten); the manifest status field "
               "NOT touched (already correct); the S-20261201-017 session row "
               "appended. Explicitly NOT done: function_progress, "
               "module_tasks, batch_tasks, project_tasks, evidence_registry, "
               "issue_tracker (103 rows, 061 OPEN), the six .go sources, "
               "go.mod, the six migrated mapping JSONs, the B21/R1/R2 (b21_r) "
               "carrier bytes, the committed session_history rows, the "
               "p03/p05 validators, any census, git commit.")

SH_ROW_GOAL = ("P07-B21-DIRRECT-R3G 一致性整改：外审两处整改（VAL-P06-002 notes v71 "
               "措辞追加 v72 校正后缀（历史不改写）+R3F run_verify 自行版本断言补齐）；"
               "P07 新批次暂停待用户解锁")
SH_ROW_FIDS = ("零函数触碰（纯登记/状态面：VR v72 校正后缀+R3F 版本断言+七载体终态"
               "级联重钉+ART-P07-0024 自登记+036 v73+checkpoint/manifest/VR/SH 同步）")
SH_ROW_WORK = ("p07_dirrect_r3g_register.py 生产（ART-P07-0024 自注册，快照 v73@3920 "
               "行 0 drift，锚点 {T}）；七 --verify+裸验证器+--test-rollback+八 "
               "--self-test 复跑 PASS；VAL-P06-002 notes 追加 v72 校正后缀（勘误本行："
               "S-20261201-016 行的 v71 措辞系同轮 v70→v72 收敛滞后标记，不改写历史）")
SH_ROW_ARTS = ("ART-P07-0024（p07_dirrect_r3g_register.py REGISTRATION_SCRIPT）；"
               "ART-P07-0017 v8/0018 v7/0019 v6/0020 v6/0021 v4/0022 v3/0023 v5"
               "（载体终态级联重钉）")
SH_ROW_PLAN = "一致性整改完成，P07 新重建批次待用户解锁；后续沿基础层→主链推进"
SH_ROW_NOTES = ("外审有条件通过整改轮（cef0cfa 两处一致性项）；已提交 SH 行的 v71 "
                "字样按 append-only 纪律不改写，勘误记于本行；锚点 {T}；"
                "issue_tracker 103 行零触碰")

SELF_DESC = ("P07-B21-DIRRECT-R3G 一致性整改登记脚本（S-20261201-017，沿 R3F 轮"
             "惯例；外审对 cef0cfa 有条件通过两处整改）：①VAL-P06-002 notes 追加 "
             "v72 校正后缀（v71 措辞勘误；R1reg/R2reg/R3reg/R3F 的 endswith 断言随"
             "新尾推进，R3/R4 contains 断言不变；session_history 已提交行不改写，"
             "勘误记会话行）；②R3F 载体 run_verify 补自行登记行版本断言（v5）；"
             "③登记级联：0017 v8/0018 v7/0019 v6/0020 v6/0021 v4/0022 v3/0023 v5"
             "（终态钉扎至 R3G）+ART-P07-0024 自登记+036 快照 v72→v73（3920 行 0 "
             "drift，snapshot_gate 全字段校验）+VAL-P06-002 跟随 v72 校正；④"
             "checkpoint last_session_id=S-20261201-017（恒等会话尾行）+last_"
             "checkpoint_time=锚点+next_session_plan 更新+notes 追加 R3G 段（历史"
             "零改写）；manifest status 不动+notes 追加英文 R3G 段；S-20261201-017 "
             "会话行。零触碰：function_progress/module_tasks/batch_tasks/project_"
             "tasks/evidence_registry/issue_tracker（103 行）/6 个 .go/go.mod/六份"
             "已迁移映射 JSON/B21+R1+R2（b21_r）载体字节/session_history 已提交行/"
             "p03+p05 验证器/census；§12 扫描新面零命中；最终门禁在包络内：七 "
             "--verify+裸验证器+八 --self-test 复跑；事务载体=一次性守卫+严格前置"
             "状态断言+BaseException 字节回滚+零触碰断言；自带 --self-test/--verify/"
             "--test-refusal")

B21 = None
DELIVERABLES = None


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
            sys.exit(f"FATAL: {name}: col mismatch (expected {n}, got "
                     f"{len(r)})")


def iso_ok(t):
    return bool(re.fullmatch(r"\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}Z", t))


def dump_json_nl(obj):
    return json.dumps(obj, ensure_ascii=False, indent=2) + "\n"


# ------------------------------ §12 scanners ---------------------------------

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
        elif has_d and not has_u \
                and not LOWERCASE_HEX_RE.fullmatch(v):
            out.append(v)
    return out


def scan_cred_fields(row, tag):
    for j, v in enumerate(row):
        if CRED_RE.search(v):
            sys.exit(f"FATAL: {tag} col {j}: credential-body pattern present "
                     "(AGENTS §12)")
        tb = cred_shape_hits(v)
        if tb:
            sys.exit(f"FATAL: {tag} col {j}: token-shaped body present "
                     f"(len {len(tb[0])}, AGENTS §12)")


def scan_writing_plane(tag):
    """AGENTS sec.12 guard: THIS script + the seven edited carriers/registrars
    + the 13 reconstruction deliverables."""
    files = [os.path.abspath(__file__), f"{ROOT}/{R3F_SCRIPT}",
             f"{ROOT}/{R1REG_SCRIPT}", f"{ROOT}/{R2REG_SCRIPT}",
             f"{ROOT}/{R3REG_SCRIPT}", f"{ROOT}/{DIRRECT_SCRIPT}",
             f"{ROOT}/{R3_SCRIPT}", f"{ROOT}/{R4_SCRIPT}",
             f"{ROOT}/{B21_SCRIPT}"] + [f"{ROOT}/{p}" for p in DELIVERABLES]
    for p in files:
        text = open(p, encoding="utf-8", errors="replace").read()
        if CRED_RE.search(text):
            sys.exit(f"FATAL: {tag}: sk- credential body present in {p} "
                     "(AGENTS §12)")
        tb = cred_shape_hits(text, extra_exclude=(
            "f89908022dfc77d6773e3ff1d6f06a982226deb2",
            "680bf4b36c500137334225202ff842d928f452e2"))
        if tb:
            sys.exit(f"FATAL: {tag}: {len(tb)} credential-shaped body(ies) "
                     f"in {p} (first len {len(tb[0])}, AGENTS §12)")


def scan_new_record_texts(*texts):
    for t in texts:
        if CRED_RE.search(t) or cred_shape_hits(t):
            sys.exit("FATAL: new record text fails the §12 credential scan "
                     f"(head {t[:80]!r})")


# ------------------------------ carrier patchers ------------------------------

def _sub1(src, old, new, tag):
    n = src.count(old)
    if n != 1:
        sys.exit(f"PATCHER REFUSAL: {tag}: needle occurs {n} times "
                 f"(expected exactly 1): {old[:90]!r}")
    return src.replace(old, new)


def _r3g_constants_block():
    return ('# ---- R3G (consistency rectification) constants, added by the R3G round ----\n'
            f'DIRRECT_R3G_SESSION = "{SESSION}"   # the R3G round session id (the tail)\n'
            f'R3G_VAL002_FOLLOW = {R3G_VAL002_FOLLOW!r}\n'
            f'SNAP73_DESC = {SNAP73_DESC!r}\n'
            f'R3G_CK_NEXT_PLAN = {R3G_CK_NEXT_PLAN!r}\n'
            f'CK_R3G_PREFIX = {CK_R3G_PREFIX!r}\n'
            f'MF_R3G_PREFIX = {MF_R3G_PREFIX!r}\n'
            f'R3_CARRIER8_SUFFIX = {R3_CARRIER8_SUFFIX!r}\n'
            f'R4_CARRIER7_SUFFIX = {R4_CARRIER7_SUFFIX!r}\n'
            f'DIRRECT_V6_SUFFIX = {DIRRECT_V6_SUFFIX!r}\n'
            f'R1REG_V6_SUFFIX = {R1REG_V6_SUFFIX!r}\n'
            f'R2REG_V4_SUFFIX = {R2REG_V4_SUFFIX!r}\n'
            f'R3REG_V3_SUFFIX = {R3REG_V3_SUFFIX!r}\n'
            f'R3F_V5_SUFFIX = {R3F_V5_SUFFIX!r}\n')


def build_r3f_v5(src):
    """R3F registrar v4 -> v5: the self-row VERSION assert added (the
    external-review item 2) + terminal pins to the R3G state."""
    src = _sub1(src,
                '''    self_row = byid[SELF_ART]
    blob = open(os.path.abspath(__file__), "rb").read()
    if self_row[12] != SESSION or self_row[6] != SCRIPT_REL:
        sys.exit(f"VERIFY FAIL: {SELF_ART} session/path drifted "
                 f"({self_row[10]!r}/{self_row[12]!r})")
''',
                '''    self_row = byid[SELF_ART]
    blob = open(os.path.abspath(__file__), "rb").read()
    if self_row[10] != "5" or self_row[12] != DIRRECT_R3G_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3F_V5_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v5 "
                 f"{DIRRECT_R3G_SESSION} reg==disk state (the R3G re-pin)")
''',
                "r3f self pin (version assert added)")
    src = _sub1(src,
                '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the R3F terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / {SELF_ART})")
''',
                '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != "ART-P07-0024":
        sys.exit(f"VERIFY FAIL: registry not at the R3G terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / ART-P07-0024)")
''',
                "r3f terminal tail")
    src = _sub1(src,
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "5"),
                              (R3_SELF_ART, R3_SCRIPT, "7"),
                              (R4_SELF_ART, R4_SCRIPT, "6"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "5"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "3"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "2")):
''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "6"),
                              (R3_SELF_ART, R3_SCRIPT, "8"),
                              (R4_SELF_ART, R4_SCRIPT, "7"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "6"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "4"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "3")):
''',
                "r3f carrier loop")
    src = _sub1(src,
                '''                     "post-R3F state")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP71_DESC:
        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")
''',
                '''                     "post-R3F state")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP73_DESC:
        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")
''',
                "r3f 036 pin")
    src = _sub1(src,
                '''    ck = json.load(open(f"{ROOT}/{CK}"))
    sh = read_csv(f"{ROOT}/{SH}")
    if ck.get("last_session_id") != SESSION or sh[-1][0] != SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3F_CK_NEXT_PLAN:
''',
                '''    ck = json.load(open(f"{ROOT}/{CK}"))
    sh = read_csv(f"{ROOT}/{SH}")
    if ck.get("last_session_id") != DIRRECT_R3G_SESSION or sh[-1][0] != DIRRECT_R3G_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3G_CK_NEXT_PLAN:
''',
                "r3f ck pins")
    src = _sub1(src,
                '''    if mf.get("status") != MF_STATUS_OK \\
            or MF_R3F_PREFIX not in mf.get("notes", ""):
''',
                '''    if mf.get("status") != MF_STATUS_OK \\
            or MF_R3F_PREFIX not in mf.get("notes", "") \\
            or MF_R3G_PREFIX not in mf.get("notes", ""):
''',
                "r3f manifest")
    src = _sub1(src,
                '''    if len(_v2) != 1 or _v2[0][14] != r36[11] \\
            or not _v2[0][15].endswith(R3F_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v71 follow state")
''',
                '''    if len(_v2) != 1 or _v2[0][14] != r36[11] \\
            or not _v2[0][15].endswith(R3G_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v72-correction "
                 "follow state")
''',
                "r3f VR")
    src = _sub1(src,
                'SNAP_VER_NEW = "72"\n',
                'SNAP_VER_NEW = "73"\n'
                + _r3g_constants_block(),
                "r3f SNAP_VER_NEW + R3G constants")
    src = _sub1(src,
                'FINAL_ROWS = 3919      # 3918 + this script\'s self row\n',
                'FINAL_ROWS = 3920      # 3919 + this script\'s self row\n',
                "r3f FINAL_ROWS")
    src = _sub1(src,
                '''    print(f"R3F VERIFY PASS: the self-test assert fix closed — the R1 "
''',
                '''    print(f"R3F VERIFY PASS (maintained to the R3G terminal state): "
''',
                "r3f PASS print")
    src = _sub1(src,
                "        assert 'SNAP_VER_NEW = \"72\"' in open(f\"{ROOT}/{R2REG_SCRIPT}\",\n",
                "        assert 'SNAP_VER_NEW = \"73\"' in open(f\"{ROOT}/{R2REG_SCRIPT}\",\n",
                "r3f selftest r2reg SNAP marker")
    src = _sub1(src,
                "        assert 'd_src.count(\"ART-P07-0023\") >= 1' in r1s\n",
                "        assert 'd_src.count(\"ART-P07-0024\") >= 1' in r1s\n",
                "r3f selftest r1reg count marker")
    return src


def build_r1reg_v6(src):
    """R1 registrar v5 -> v6: terminal pins to the R3G state (VR tail)."""
    src = _sub1(src,
                '''    if self_row[10] != "5" or self_row[12] != DIRRECT_R3F_SESSION \\
''',
                '''    if self_row[10] != "6" or self_row[12] != DIRRECT_R3G_SESSION \\
''',
                "r1reg self pin head")
    src = _sub1(src,
                '''            or not self_row[13].endswith(R1_SELF2_SUFFIX + R1REG_V3_SUFFIX
                                         + R1REG_V4_SUFFIX
                                         + R1REG_V5_SUFFIX) \\
''',
                '''            or not self_row[13].endswith(R1_SELF2_SUFFIX + R1REG_V3_SUFFIX
                                         + R1REG_V4_SUFFIX
                                         + R1REG_V5_SUFFIX
                                         + R1REG_V6_SUFFIX) \\
''',
                "r1reg self pin desc")
    src = _sub1(src,
                '''        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v5 {DIRRECT_R3F_SESSION} "
                 "reg==disk state (the R3F re-pin)")
''',
                '''        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v6 {DIRRECT_R3G_SESSION} "
                 "reg==disk state (the R3G re-pin)")
''',
                "r1reg self pin tail")
    src = _sub1(src,
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "5"),
                              (R3_SELF_ART, R3_SCRIPT, "7"),
                              (R4_SELF_ART, R4_SCRIPT, "6")):
''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "6"),
                              (R3_SELF_ART, R3_SCRIPT, "8"),
                              (R4_SELF_ART, R4_SCRIPT, "7")):
''',
                "r1reg carrier loop")
    src = _sub1(src,
                'SNAP_VER_NEW = "72"\n',
                'SNAP_VER_NEW = "73"\n',
                "r1reg SNAP_VER_NEW")
    src = _sub1(src,
                "FINAL_ROWS = 3919      # 3918 + the R3F round's self row (maintained by R3F)\n",
                "FINAL_ROWS = 3920      # 3919 + the R3G round's self row (maintained by R3G)\n",
                "r1reg FINAL_ROWS")
    src = _sub1(src,
                '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != "ART-P07-0023":
        sys.exit(f"VERIFY FAIL: registry not at the R3F terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / ART-P07-0023)")
''',
                '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != "ART-P07-0024":
        sys.exit(f"VERIFY FAIL: registry not at the R3G terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / ART-P07-0024)")
''',
                "r1reg terminal tail")
    src = _sub1(src,
                '''    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP71_DESC:
''',
                '''    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP73_DESC:
''',
                "r1reg 036 pin")
    src = _sub1(src,
                '''    if ck.get("last_session_id") != DIRRECT_R3F_SESSION or sh[-1][0] != DIRRECT_R3F_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3F_CK_NEXT_PLAN:
''',
                '''    if ck.get("last_session_id") != DIRRECT_R3G_SESSION or sh[-1][0] != DIRRECT_R3G_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3G_CK_NEXT_PLAN:
''',
                "r1reg ck pins")
    src = _sub1(src,
                '''            or MF_R3F_PREFIX not in mf.get("notes", ""):
''',
                '''            or MF_R3F_PREFIX not in mf.get("notes", "") \\
            or MF_R3G_PREFIX not in mf.get("notes", ""):
''',
                "r1reg manifest")
    src = _sub1(src,
                '''            or not _v2[0][15].endswith(R3F_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v71 follow state")
''',
                '''            or not _v2[0][15].endswith(R3G_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v72-correction "
                 "follow state")
''',
                "r1reg VR")
    src = _sub1(src,
                """    print(f"R1 VERIFY PASS (maintained to the R3F terminal state): the "
""",
                """    print(f"R1 VERIFY PASS (maintained to the R3G terminal state): the "
""",
                "r1reg PASS print")
    src = _sub1(src,
                "    assert 'SNAP_VER_NEW = \"72\"' in d_src\n",
                "    assert 'SNAP_VER_NEW = \"73\"' in d_src\n",
                "r1reg selftest SNAP assert")
    src = _sub1(src,
                "    assert d_src.count(\"ART-P07-0023\") >= 1\n",
                "    assert d_src.count(\"ART-P07-0024\") >= 1\n",
                "r1reg selftest count assert")
    src = _sub1(src,
                "CK_R3F_PREFIX = ' P07-B21-DIRRECT-R3F（S-20261201-016'\n",
                "CK_R3F_PREFIX = ' P07-B21-DIRRECT-R3F（S-20261201-016'\n"
                + _r3g_constants_block(),
                "r1reg R3G constants")
    return src


def build_r2reg_v4(src):
    """R2 registrar v3 -> v4: terminal pins to the R3G state (VR tail)."""
    src = _sub1(src,
                '''    if self_row[10] != "3" or self_row[12] != DIRRECT_R3F_SESSION \\
''',
                '''    if self_row[10] != "4" or self_row[12] != DIRRECT_R3G_SESSION \\
''',
                "r2reg self pin head")
    src = _sub1(src,
                '''            or not self_row[13].endswith(R2REG_V2_SUFFIX
                                         + R2REG_V3_SUFFIX) \\
''',
                '''            or not self_row[13].endswith(R2REG_V2_SUFFIX
                                         + R2REG_V3_SUFFIX
                                         + R2REG_V4_SUFFIX) \\
''',
                "r2reg self pin desc")
    src = _sub1(src,
                '''        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R3F_SESSION} "
                 "reg==disk state (the R3F re-pin)")
''',
                '''        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v4 {DIRRECT_R3G_SESSION} "
                 "reg==disk state (the R3G re-pin)")
''',
                "r2reg self pin tail")
    src = _sub1(src,
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "5"),
                              (R3_SELF_ART, R3_SCRIPT, "7"),
                              (R4_SELF_ART, R4_SCRIPT, "6"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "5")):
''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "6"),
                              (R3_SELF_ART, R3_SCRIPT, "8"),
                              (R4_SELF_ART, R4_SCRIPT, "7"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "6")):
''',
                "r2reg carrier loop")
    src = _sub1(src,
                '''    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP71_DESC:
''',
                '''    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP73_DESC:
''',
                "r2reg 036 pin")
    src = _sub1(src,
                '''    if ck.get("last_session_id") != DIRRECT_R3F_SESSION or sh[-1][0] != DIRRECT_R3F_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3F_CK_NEXT_PLAN:
''',
                '''    if ck.get("last_session_id") != DIRRECT_R3G_SESSION or sh[-1][0] != DIRRECT_R3G_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3G_CK_NEXT_PLAN:
''',
                "r2reg ck pins")
    src = _sub1(src,
                '''            or MF_R3F_PREFIX not in mf.get("notes", ""):
''',
                '''            or MF_R3F_PREFIX not in mf.get("notes", "") \\
            or MF_R3G_PREFIX not in mf.get("notes", ""):
''',
                "r2reg manifest")
    src = _sub1(src,
                '''            or not _v2[0][15].endswith(R3F_VAL002_FOLLOW):
''',
                '''            or not _v2[0][15].endswith(R3G_VAL002_FOLLOW):
''',
                "r2reg VR")
    src = _sub1(src,
                "    assert 'DIRRECT_R2_SESSION = \"S-20261201-014\"' in d_live\n"
                "    assert 'SNAP_VER_NEW = \"72\"' in d_live\n"
                "    assert '\"ART-P07-0023\"' in d_live\n",
                "    assert 'DIRRECT_R2_SESSION = \"S-20261201-014\"' in d_live\n"
                "    assert 'SNAP_VER_NEW = \"73\"' in d_live\n"
                "    assert '\"ART-P07-0024\"' in d_live\n",
                "r2reg selftest markers")
    src = _sub1(src,
                'SNAP_VER_NEW = "72"\n',
                'SNAP_VER_NEW = "73"\n'
                + _r3g_constants_block(),
                "r2reg SNAP_VER_NEW + R3G constants")
    src = _sub1(src,
                'FINAL_ROWS = 3919      # 3918 + the R3F round\'s self row (maintained by R3F)\n',
                'FINAL_ROWS = 3920      # 3919 + the R3G round\'s self row (maintained by R3G)\n',
                "r2reg FINAL_ROWS")
    src = _sub1(src,
                '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != "ART-P07-0023":
        sys.exit(f"VERIFY FAIL: registry not at the R3F terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / ART-P07-0023)")
''',
                '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != "ART-P07-0024":
        sys.exit(f"VERIFY FAIL: registry not at the R3G terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / ART-P07-0024)")
''',
                "r2reg terminal tail")
    src = _sub1(src,
                '''    print(f"R2 VERIFY PASS (maintained to the R3F terminal state): the "
''',
                '''    print(f"R2 VERIFY PASS (maintained to the R3G terminal state): the "
''',
                "r2reg PASS print")
    return src


def build_r3reg_v3(src):
    """R3 registrar v2 -> v3: terminal pins to the R3G state (VR tail)."""
    src = _sub1(src,
                '''    if self_row[10] != "2" or self_row[12] != DIRRECT_R3F_SESSION \\
''',
                '''    if self_row[10] != "3" or self_row[12] != DIRRECT_R3G_SESSION \\
''',
                "r3reg self pin head")
    src = _sub1(src,
                '''            or not self_row[13].endswith(R3REG_V2_SUFFIX) \\
''',
                '''            or not self_row[13].endswith(R3REG_V2_SUFFIX
                                         + R3REG_V3_SUFFIX) \\
''',
                "r3reg self pin desc")
    src = _sub1(src,
                '''        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3F_SESSION} "
                 "reg==disk state (the R3F re-pin)")
''',
                '''        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R3G_SESSION} "
                 "reg==disk state (the R3G re-pin)")
''',
                "r3reg self pin tail")
    src = _sub1(src,
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "5"),
                              (R3_SELF_ART, R3_SCRIPT, "7"),
                              (R4_SELF_ART, R4_SCRIPT, "6"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "3"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "5")):
''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "6"),
                              (R3_SELF_ART, R3_SCRIPT, "8"),
                              (R4_SELF_ART, R4_SCRIPT, "7"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "4"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "6")):
''',
                "r3reg carrier loop")
    src = _sub1(src,
                '''    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP71_DESC:
''',
                '''    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP73_DESC:
''',
                "r3reg 036 pin")
    src = _sub1(src,
                '''    if ck.get("last_session_id") != DIRRECT_R3F_SESSION or sh[-1][0] != DIRRECT_R3F_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3F_CK_NEXT_PLAN:
''',
                '''    if ck.get("last_session_id") != DIRRECT_R3G_SESSION or sh[-1][0] != DIRRECT_R3G_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3G_CK_NEXT_PLAN:
''',
                "r3reg ck pins")
    src = _sub1(src,
                '''            or MF_R3F_PREFIX not in mf.get("notes", ""):
''',
                '''            or MF_R3F_PREFIX not in mf.get("notes", "") \\
            or MF_R3G_PREFIX not in mf.get("notes", ""):
''',
                "r3reg manifest")
    src = _sub1(src,
                '''    if len(_v2) != 1 or _v2[0][14] != r36[11] \\
            or not _v2[0][15].endswith(R3F_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v71 follow state")
''',
                '''    if len(_v2) != 1 or _v2[0][14] != r36[11] \\
            or not _v2[0][15].endswith(R3G_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v72-correction "
                 "follow state")
''',
                "r3reg VR")
    src = _sub1(src,
                "        assert 'SNAP_VER_NEW = \"72\"' in r3_live\n"
                "        assert '\"ART-P07-0023\"' in r3_live\n",
                "        assert 'SNAP_VER_NEW = \"73\"' in r3_live\n"
                "        assert '\"ART-P07-0024\"' in r3_live\n",
                "r3reg selftest r3_live markers")
    src = _sub1(src,
                "        assert 'SNAP_VER_NEW = \"72\"' in r4_live\n",
                "        assert 'SNAP_VER_NEW = \"73\"' in r4_live\n",
                "r3reg selftest r4_live marker")
    src = _sub1(src,
                'SNAP_VER_NEW = "72"\n',
                'SNAP_VER_NEW = "73"\n'
                + _r3g_constants_block(),
                "r3reg SNAP_VER_NEW + R3G constants")
    src = _sub1(src,
                'FINAL_ROWS = 3919      # 3918 + the R3F round\'s self row (maintained by R3F)\n',
                'FINAL_ROWS = 3920      # 3919 + the R3G round\'s self row (maintained by R3G)\n',
                "r3reg FINAL_ROWS")
    src = _sub1(src,
                '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != "ART-P07-0023":
        sys.exit(f"VERIFY FAIL: registry not at the R3F terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / ART-P07-0023)")
''',
                '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != "ART-P07-0024":
        sys.exit(f"VERIFY FAIL: registry not at the R3G terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / ART-P07-0024)")
''',
                "r3reg terminal tail")
    src = _sub1(src,
                '''    print(f"R3 VERIFY PASS (maintained to the R3F terminal state): the "
''',
                '''    print(f"R3 VERIFY PASS (maintained to the R3G terminal state): the "
''',
                "r3reg PASS print")
    return src


def build_dirrect_v6(src):
    """DIRRECT carrier v5 -> v6: live pins to the R3G terminal (drill branch
    frozen)."""
    src = _sub1(src,
                'SNAP_VER_NEW = "72"  # maintained to the R3F terminal state (was 70 at R3)\n',
                'SNAP_VER_NEW = "73"  # maintained to the R3G terminal state (was 72 at R3F)\n',
                "dirrect SNAP_VER_NEW")
    src = _sub1(src,
                'FINAL_ROWS = 3919      # 3918 + the R3F round\'s self row (maintained by R3F)\n',
                'FINAL_ROWS = 3920      # 3919 + the R3G round\'s self row (maintained by R3G)\n',
                "dirrect FINAL_ROWS")
    src = _sub1(src,
                "CK_R3F_PREFIX = ' P07-B21-DIRRECT-R3F（S-20261201-016'\n",
                "CK_R3F_PREFIX = ' P07-B21-DIRRECT-R3F（S-20261201-016'\n"
                + _r3g_constants_block(),
                "dirrect R3G constants")
    src = _sub1(src,
                '    _exp_tail = "ART-P07-0023"\n',
                '    _exp_tail = "ART-P07-0024"\n',
                "dirrect live tail")
    src = _sub1(src,
                """                              (R3_SELF_ART, R3_SCRIPT,
                               "3" if _drill else "7"),
                              (R4_SELF_ART, R4_SCRIPT,
                               "2" if _drill else "6")):
""",
                """                              (R3_SELF_ART, R3_SCRIPT,
                               "3" if _drill else "8"),
                              (R4_SELF_ART, R4_SCRIPT,
                               "2" if _drill else "7")):
""",
                "dirrect carrier loop")
    src = _sub1(src,
                '''        if self_row[10] != "5" or self_row[12] != DIRRECT_R3F_SESSION \\
                or self_row[6] != SCRIPT_REL \\
                or not self_row[13].endswith(DIRRECT_V3_SUFFIX
                                             + DIRRECT_V4_SUFFIX
                                             + DIRRECT_V5_SUFFIX) \\
                or self_row[9] != hashlib.sha256(blob).hexdigest() \\
                or self_row[8] != str(len(blob)):
            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v5 {DIRRECT_R3F_SESSION} "
                     "reg==disk state (the R3F re-pin)")
''',
                '''        if self_row[10] != "6" or self_row[12] != DIRRECT_R3G_SESSION \\
                or self_row[6] != SCRIPT_REL \\
                or not self_row[13].endswith(DIRRECT_V3_SUFFIX
                                             + DIRRECT_V4_SUFFIX
                                             + DIRRECT_V5_SUFFIX
                                             + DIRRECT_V6_SUFFIX) \\
                or self_row[9] != hashlib.sha256(blob).hexdigest() \\
                or self_row[8] != str(len(blob)):
            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v6 {DIRRECT_R3G_SESSION} "
                     "reg==disk state (the R3G re-pin)")
''',
                "dirrect self pin")
    src = _sub1(src,
                '    _snap_desc = SNAP67_DESC if _drill else SNAP71_DESC\n',
                '    _snap_desc = SNAP67_DESC if _drill else SNAP73_DESC\n',
                "dirrect 036 desc")
    src = _sub1(src,
                '    _tail_session = SESSION if _drill else DIRRECT_R3F_SESSION\n',
                '    _tail_session = SESSION if _drill else DIRRECT_R3G_SESSION\n',
                "dirrect tail session")
    src = _sub1(src,
                """                                       else R3F_CK_NEXT_PLAN):
""",
                """                                       else R3G_CK_NEXT_PLAN):
""",
                "dirrect ck plan")
    src = _sub1(src,
                """          f"{'v2/v3/v2 (MIG terminal)' if _drill else 'v2/v6/v5 (R3F terminal)'} "
""",
                """          f"{'v2/v3/v2 (MIG terminal)' if _drill else 'v2/v8/v7 (R3G terminal)'} "
""",
                "dirrect PASS carriers")
    src = _sub1(src,
                """          f"({'v1' if _drill else 'v5'}, reg==disk); 036 v{_exp_snap} "
""",
                """          f"({'v1' if _drill else 'v6'}, reg==disk); 036 v{_exp_snap} "
""",
                "dirrect PASS self ver")
    src = _sub1(src,
                '          f"{SESSION if _drill else DIRRECT_R3F_SESSION} == the session_history tail "\n',
                '          f"{SESSION if _drill else DIRRECT_R3G_SESSION} == the session_history tail "\n',
                "dirrect PASS session")
    return src


def build_r3c_v8(src):
    """R3 carrier v7 -> v8: live pins to the R3G terminal (drill branch
    frozen)."""
    src = _sub1(src,
                'SNAP_VER_NEW = "72"  # maintained to the R3F terminal state (was 70 at R3)\n',
                'SNAP_VER_NEW = "73"  # maintained to the R3G terminal state (was 72 at R3F)\n',
                "r3c SNAP_VER_NEW")
    src = _sub1(src,
                'FINAL_ROWS = 3919  # maintained to the R3F terminal state (was 3918 at R3)\n',
                'FINAL_ROWS = 3920  # maintained to the R3G terminal state (was 3919 at R3F)\n',
                "r3c FINAL_ROWS")
    src = _sub1(src,
                'SH_ROWS_FINAL = 97  # maintained to the R3F terminal state (was 96 at R3)\n',
                'SH_ROWS_FINAL = 98  # maintained to the R3G terminal state (was 97 at R3F)\n',
                "r3c SH_ROWS_FINAL")
    src = _sub1(src,
                "CK_R3F_PREFIX = ' P07-B21-DIRRECT-R3F（S-20261201-016'\n",
                "CK_R3F_PREFIX = ' P07-B21-DIRRECT-R3F（S-20261201-016'\n"
                + _r3g_constants_block(),
                "r3c R3G constants")
    src = _sub1(src,
                '''    _exp_tail = "ART-P07-0023"
''',
                '''    _exp_tail = "ART-P07-0024"
''',
                "r3c terminal tail")
    src = _sub1(src,
                '''        if self_row[10] != "7" or self_row[12] != DIRRECT_R3F_SESSION \\
                or not self_row[13].endswith(R2_CARRIER5_SUFFIX
                                             + R3_CARRIER6_SUFFIX
                                             + R3_CARRIER7_SUFFIX) \\
                or self_row[9] != hashlib.sha256(blob).hexdigest() \\
                or self_row[8] != str(len(blob)):
            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v7 "
                     f"{DIRRECT_R3F_SESSION} "
                     "reg==disk state (the R3F carrier upgrade)")
''',
                '''        if self_row[10] != "8" or self_row[12] != DIRRECT_R3G_SESSION \\
                or not self_row[13].endswith(R2_CARRIER5_SUFFIX
                                             + R3_CARRIER6_SUFFIX
                                             + R3_CARRIER7_SUFFIX
                                             + R3_CARRIER8_SUFFIX) \\
                or self_row[9] != hashlib.sha256(blob).hexdigest() \\
                or self_row[8] != str(len(blob)):
            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v8 "
                     f"{DIRRECT_R3G_SESSION} "
                     "reg==disk state (the R3G carrier upgrade)")
''',
                "r3c self pin")
    src = _sub1(src,
                '''        if r18 is None or r18[10] != "6" or r18[12] != DIRRECT_R3F_SESSION \\
                or r18[6] != R4_SCRIPT \\
                or r18[9] != hashlib.sha256(b18).hexdigest() \\
                or r18[8] != str(len(b18)):
            sys.exit(f"VERIFY FAIL: {R4_SELF_ART} not at the v6 "
                     f"{DIRRECT_R3F_SESSION} "
                     "reg==disk state (the R3F-maintained registry tail)")
''',
                '''        if r18 is None or r18[10] != "7" or r18[12] != DIRRECT_R3G_SESSION \\
                or r18[6] != R4_SCRIPT \\
                or r18[9] != hashlib.sha256(b18).hexdigest() \\
                or r18[8] != str(len(b18)):
            sys.exit(f"VERIFY FAIL: {R4_SELF_ART} not at the v7 "
                     f"{DIRRECT_R3G_SESSION} "
                     "reg==disk state (the R3G-maintained registry tail)")
''',
                "r3c r18 pin")
    src = _sub1(src,
                '    _snap_desc = SNAP67_DESC if _drill else SNAP71_DESC\n',
                '    _snap_desc = SNAP67_DESC if _drill else SNAP73_DESC\n',
                "r3c 036 desc")
    src = _sub1(src,
                '''    if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3F_SESSION):
''',
                '''    if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3G_SESSION):
''',
                "r3c 036 session")
    src = _sub1(src,
                '''    if MF_R3_PREFIX not in mf.get("notes", "") \\
            or MF_R4_PREFIX not in mf.get("notes", "") \\
            or MF_R3F_PREFIX not in mf.get("notes", "") \\
            or MIG_MF_PREFIX not in mf.get("notes", ""):
''',
                '''    if MF_R3_PREFIX not in mf.get("notes", "") \\
            or MF_R4_PREFIX not in mf.get("notes", "") \\
            or MF_R3F_PREFIX not in mf.get("notes", "") \\
            or MF_R3G_PREFIX not in mf.get("notes", "") \\
            or MIG_MF_PREFIX not in mf.get("notes", ""):
''',
                "r3c manifest")
    src = _sub1(src,
                '''                or ck.get("next_session_plan") != R3F_CK_NEXT_PLAN:
''',
                '''                or ck.get("next_session_plan") != R3G_CK_NEXT_PLAN:
''',
                "r3c ck plan")
    src = _sub1(src,
                '''        s16 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3F_SESSION]
        if len(s16) != 1 or s16[0][4] != "P07-B21-DIRRECT-R3F" \\
                or sh[-1][0] != DIRRECT_R3F_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3F_SESSION} session row "
                     "missing/drifted (the R3F-maintained tail)")
''',
                '''        s16 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3F_SESSION]
        if len(s16) != 1 or s16[0][4] != "P07-B21-DIRRECT-R3F":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3F_SESSION} session row "
                     "missing/drifted")
        s17 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3G_SESSION]
        if len(s17) != 1 or s17[0][4] != "P07-B21-DIRRECT-R3G" \\
                or sh[-1][0] != DIRRECT_R3G_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3G_SESSION} session row "
                     "missing/drifted (the R3G-maintained tail)")
''',
                "r3c sh tail")
    src = _sub1(src,
                '''    else:
        if len(_bb) != 15 or [x[0] for x in _bb] != [
                "S-20261201-002", "S-20261201-003", "S-20261201-004",
                "S-20261201-005", "S-20261201-006", "S-20261201-007",
                "S-20261201-008", "S-20261201-009", "S-20261201-010",
                R4_SESSION, MIG_SESSION, R1_SESSION, DIRRECT_R2_SESSION,
                DIRRECT_R3_SESSION, DIRRECT_R3F_SESSION]:
            sys.exit("VERIFY FAIL: the B20/B21 lineage session rows drifted "
                     "from the actual table (S-20261201-002..016 expected)")
''',
                '''    else:
        if len(_bb) != 16 or [x[0] for x in _bb] != [
                "S-20261201-002", "S-20261201-003", "S-20261201-004",
                "S-20261201-005", "S-20261201-006", "S-20261201-007",
                "S-20261201-008", "S-20261201-009", "S-20261201-010",
                R4_SESSION, MIG_SESSION, R1_SESSION, DIRRECT_R2_SESSION,
                DIRRECT_R3_SESSION, DIRRECT_R3F_SESSION,
                DIRRECT_R3G_SESSION]:
            sys.exit("VERIFY FAIL: the B20/B21 lineage session rows drifted "
                     "from the actual table (S-20261201-002..017 expected)")
''',
                "r3c lineage")
    src = _sub1(src,
                '''                or R3F_VAL002_FOLLOW not in _v2[0][15] \\
                or R2.VAL002_FOLLOW_R2 not in _v2[0][15]:
''',
                '''                or R3F_VAL002_FOLLOW not in _v2[0][15] \\
                or R3G_VAL002_FOLLOW not in _v2[0][15] \\
                or R2.VAL002_FOLLOW_R2 not in _v2[0][15]:
''',
                "r3c VR")
    src = _sub1(src,
                """    print(f"R3 VERIFY PASS (maintained to the R3F terminal state): the R3 "
""",
                """    print(f"R3 VERIFY PASS (maintained to the R3G terminal state): the R3 "
""",
                "r3c PASS print")
    return src


def build_r4c_v7(src):
    """R4 carrier v6 -> v7: live pins to the R3G terminal (drill branch
    frozen)."""
    src = _sub1(src,
                'SNAP_VER_NEW = "72"  # maintained to the R3F terminal state\n',
                'SNAP_VER_NEW = "73"  # maintained to the R3G terminal state\n',
                "r4c SNAP_VER_NEW")
    src = _sub1(src,
                'FINAL_ROWS = 3919  # 3918 + the R3F round\'s self row (maintained by R3F)\n',
                'FINAL_ROWS = 3920  # 3919 + the R3G round\'s self row (maintained by R3G)\n',
                "r4c FINAL_ROWS")
    src = _sub1(src,
                'SH_ROWS_FINAL = 97  # maintained to the R3F terminal state\n',
                'SH_ROWS_FINAL = 98  # maintained to the R3G terminal state\n',
                "r4c SH_ROWS_FINAL")
    src = _sub1(src,
                "CK_R3F_PREFIX = ' P07-B21-DIRRECT-R3F（S-20261201-016'\n",
                "CK_R3F_PREFIX = ' P07-B21-DIRRECT-R3F（S-20261201-016'\n"
                + _r3g_constants_block(),
                "r4c R3G constants")
    src = _sub1(src,
                '''    _exp_tail = "ART-P07-0023"
''',
                '''    _exp_tail = "ART-P07-0024"
''',
                "r4c terminal tail")
    src = _sub1(src,
                '''    else:
        if r18[10] != "6" or r18[12] != DIRRECT_R3F_SESSION \\
                or r18[6] != SCRIPT_REL \\
                or r18[13] != SELF_DESC + MIG_SELF_SUFFIX + R4_V3_SUFFIX_R1 \\
                + R4_CARRIER4_SUFFIX + R4_CARRIER5_SUFFIX \\
                + R4_CARRIER6_SUFFIX \\
                or r18[9] != hashlib.sha256(blob).hexdigest() \\
                or r18[8] != str(len(blob)):
            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v6 "
                     f"{DIRRECT_R3F_SESSION} "
                     "reg==disk state (the R3F re-pin)")
''',
                '''    else:
        if r18[10] != "7" or r18[12] != DIRRECT_R3G_SESSION \\
                or r18[6] != SCRIPT_REL \\
                or r18[13] != SELF_DESC + MIG_SELF_SUFFIX + R4_V3_SUFFIX_R1 \\
                + R4_CARRIER4_SUFFIX + R4_CARRIER5_SUFFIX \\
                + R4_CARRIER6_SUFFIX + R4_CARRIER7_SUFFIX \\
                or r18[9] != hashlib.sha256(blob).hexdigest() \\
                or r18[8] != str(len(blob)):
            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v7 "
                     f"{DIRRECT_R3G_SESSION} "
                     "reg==disk state (the R3G re-pin)")
''',
                "r4c self pin")
    src = _sub1(src,
                '''    else:
        if r17 is None or r17[10] != "7" or r17[6] != R3_SCRIPT \\
                or r17[13] != R3_DESC_V1 + CARRIER_V2_SUFFIX \\
                + MIG_CARRIER_SUFFIX \\
                + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX \\
                + R3_CARRIER6_SUFFIX + R3_CARRIER7_SUFFIX:
            sys.exit(f"VERIFY FAIL: {R3_SELF_ART} not at the v7 state "
                     "(the R3F carrier upgrade)")
''',
                '''    else:
        if r17 is None or r17[10] != "8" or r17[6] != R3_SCRIPT \\
                or r17[13] != R3_DESC_V1 + CARRIER_V2_SUFFIX \\
                + MIG_CARRIER_SUFFIX \\
                + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX \\
                + R3_CARRIER6_SUFFIX + R3_CARRIER7_SUFFIX \\
                + R3_CARRIER8_SUFFIX:
            sys.exit(f"VERIFY FAIL: {R3_SELF_ART} not at the v8 state "
                     "(the R3G carrier upgrade)")
''',
                "r4c r17 pin")
    src = _sub1(src,
                '    _snap_desc = SNAP67_DESC if _drill else SNAP71_DESC\n',
                '    _snap_desc = SNAP67_DESC if _drill else SNAP73_DESC\n',
                "r4c 036 desc")
    src = _sub1(src,
                '''    if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3F_SESSION):
''',
                '''    if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3G_SESSION):
''',
                "r4c 036 session")
    src = _sub1(src,
                '''    if ck.get("last_session_id") != DIRRECT_R3F_SESSION:
''',
                '''    if ck.get("last_session_id") != DIRRECT_R3G_SESSION:
''',
                "r4c ck pointer")
    src = _sub1(src,
                '''                or ck.get("next_session_plan") != R3F_CK_NEXT_PLAN:
''',
                '''                or ck.get("next_session_plan") != R3G_CK_NEXT_PLAN:
''',
                "r4c ck plan")
    src = _sub1(src,
                '''        s16 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3F_SESSION]
        if len(s16) != 1 or s16[0][4] != "P07-B21-DIRRECT-R3F" \\
                or sh[-1][0] != DIRRECT_R3F_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3F_SESSION} session row "
                     "missing/drifted (the R3F-maintained tail)")
''',
                '''        s16 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3F_SESSION]
        if len(s16) != 1 or s16[0][4] != "P07-B21-DIRRECT-R3F":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3F_SESSION} session row "
                     "missing/drifted")
        s17 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3G_SESSION]
        if len(s17) != 1 or s17[0][4] != "P07-B21-DIRRECT-R3G" \\
                or sh[-1][0] != DIRRECT_R3G_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3G_SESSION} session row "
                     "missing/drifted (the R3G-maintained tail)")
''',
                "r4c sh tail")
    src = _sub1(src,
                '''                or R3F_VAL002_FOLLOW not in _v2[0][15] \\
''',
                '''                or R3F_VAL002_FOLLOW not in _v2[0][15] \\
                or R3G_VAL002_FOLLOW not in _v2[0][15] \\
''',
                "r4c VR")
    src = _sub1(src,
                '''    else:
        assert _r17[10] == "7" and _r17[13] == R3_DESC_V1 + CARRIER_V2_SUFFIX \\
            + MIG_CARRIER_SUFFIX + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX \\
            + R3_CARRIER6_SUFFIX + R3_CARRIER7_SUFFIX, \\
            "SELF-TEST FAIL: the 0017 v7 desc state drifted (the R3F re-pin)"
''',
                '''    elif _r17[10] == "7":
        assert _r17[13] == R3_DESC_V1 + CARRIER_V2_SUFFIX \\
            + MIG_CARRIER_SUFFIX + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX \\
            + R3_CARRIER6_SUFFIX + R3_CARRIER7_SUFFIX, \\
            "SELF-TEST FAIL: the 0017 v7 desc state drifted (the R3F re-pin)"
    else:
        assert _r17[10] == "8" and _r17[13] == R3_DESC_V1 + CARRIER_V2_SUFFIX \\
            + MIG_CARRIER_SUFFIX + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX \\
            + R3_CARRIER6_SUFFIX + R3_CARRIER7_SUFFIX \\
            + R3_CARRIER8_SUFFIX, \\
            "SELF-TEST FAIL: the 0017 v8 desc state drifted (the R3G re-pin)"
''',
                "r4c selftest 0017 v8 branch")
    return src


# ------------------------------ record builders ------------------------------

def bump_carrier_row(rows, aid, script_rel, T, size, sha, suffix, want_pre_v,
                     want_pre_suffix):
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
    if not (r[13] or "").endswith(want_pre_suffix):
        sys.exit(f"PRE-WRITE REFUSAL: {aid} desc does not end with the "
                 f"pre-round suffix ({want_pre_suffix[-40:]!r})")
    if (r[13] or "").endswith(suffix):
        sys.exit(f"PRE-WRITE REFUSAL: {aid} already carries the R3G suffix")
    r[8], r[9] = size, sha
    r[10] = str(int(r[10]) + 1)
    r[11] = T
    r[12] = SESSION
    r[13] = r[13] + suffix
    return out


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    v2i = [i for i, r in enumerate(out[1:], 1) if r and r[0] == VAL002]
    if len(v2i) != 1:
        sys.exit(f"FATAL: {VAL002} rows {len(v2i)} != 1")
    r = out[v2i[0]]
    if R3G_VAL002_FOLLOW in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v72-correction marker already "
                 "present (sync target spent)")
    if not r[15].endswith(R3F_VAL002_FOLLOW):
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} not at the v71 tail (drifted)")
    r[14] = T
    r[15] = r[15] + R3G_VAL002_FOLLOW
    return out


def build_ck(c, T, pre_plan):
    if c.get("last_session_id") != R3F_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_session_id "
                 f"{c.get('last_session_id')!r} != {R3F_SESSION!r} (target "
                 "spent)")
    if c.get("last_completed_task_id") != "P07-B21" \
            or c.get("status") != "P07_IN_PROGRESS" \
            or c.get("current_phase") != "P07_IN_PROGRESS" \
            or c.get("current_batch_id") != BATCH:
        sys.exit("PRECONDITION REFUSAL: checkpoint untouched keys drifted")
    if c.get("last_checkpoint_time") != R3F_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_checkpoint_time "
                 f"{c.get('last_checkpoint_time')!r} != {R3F_ANCHOR!r}")
    if CK_R3G_PREFIX in c.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: checkpoint R3G paragraph already present")
    if c.get("next_session_plan") != pre_plan:
        sys.exit("PRE-WRITE REFUSAL: checkpoint next_session_plan drifted")
    new_c = dict(c)
    new_c["last_session_id"] = SESSION
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = R3G_CK_NEXT_PLAN
    new_c["notes"] = new_c.get("notes", "") + CK_R3G_NOTE.replace("{T}", T)
    return new_c


def build_mf(m, T):
    if m.get("status") != MF_STATUS_OK:
        sys.exit(f"PRE-WRITE REFUSAL: manifest status {m.get('status')!r} != "
                 f"{MF_STATUS_OK!r} (must stay)")
    if MF_R3G_PREFIX in m.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: manifest R3G paragraph already present")
    if m.get("binary_id") != BINARY_ID:
        sys.exit("PRE-WRITE REFUSAL: manifest binary_id drift")
    new_m = dict(m)
    new_m["notes"] = new_m.get("notes", "") + MF_R3G_NOTE.replace("{T}", T)
    return new_m


def build_sh(sh_rows, T):
    if any(r and r[0] == SESSION for r in sh_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: session_history {SESSION} row already "
                 "present (sync target spent)")
    if not sh_rows or not sh_rows[-1] \
            or sh_rows[-1][0] != R3F_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{(sh_rows[-1][0] if sh_rows and sh_rows[-1] else None)!r} "
                 f"!= {R3F_SESSION!r}")
    row = [SESSION, R3G_DATE, SH_ROW_GOAL, "P07", "P07-B21-DIRRECT-R3G",
           SH_ROW_FIDS,
           SH_ROW_WORK.replace("{T}", T),
           SH_ROW_ARTS,
           "0", "0", "0", "tracking/session/session_checkpoint.json",
           SH_ROW_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return sh_rows + [row]


def _write_csv(path, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)


# --------------------------------- production --------------------------------

def run_production(T):
    global B21, DELIVERABLES
    ar0 = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard ----
    hits = []
    if SELF_ART in byid:
        hits.append(f"artifact_registry: {SELF_ART}")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_R3G_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R3G paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R3G_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R3G paragraph already present")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and R3G_VAL002_FOLLOW in _v2m[0][15]:
        hits.append(f"validation_results: {VAL002} v72-correction marker "
                    "already present")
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

    # ---- preconditions ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != BATCH \
            or _ck0.get("last_completed_task_id") != "P07-B21" \
            or _ck0.get("last_checkpoint_time") != R3F_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R3F state")
    if _ck0.get("last_session_id") != _sh0[-1][0]:
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R3G "
                 f"base (checkpoint {_ck0.get('last_session_id')!r} vs tail "
                 f"{_sh0[-1][0]!r})")
    if _ck0.get("next_session_plan") != R3F_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if len(ar0) - 1 != REG_ROWS_PRE or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={ar0[-1][0]}; expected "
                 f"{REG_ROWS_PRE} / {REG_TAIL_PREV})")
    # the seven carrier rows at their pre-R3G versions, reg==disk
    for aid, path, want_v in ((R3_SELF_ART, R3_SCRIPT, "7"),
                              (R4_SELF_ART, R4_SCRIPT, "6"),
                              (DIRRECT_SELF_ART, DIRRECT_SCRIPT, "5"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "5"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "3"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "2"),
                              (R3F_SELF_ART, R3F_SCRIPT, "4")):
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     f"reg==disk pre-R3G state")
    # the untouched carriers still byte-pinned
    for aid, path in (("ART-P07-0014", B21_SCRIPT),
                      ("ART-P07-0015", "automation/scripts/p07_b21_r1_register.py"),
                      ("ART-P07-0016", "automation/scripts/p07_b21_r2_register.py")):
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} does not pin the on-disk "
                     f"carrier (reg==disk): {path}")
    # 036 v72 + snapshot file
    snap_path = f"{ROOT}/{SNAP}"
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != SNAP_VER_PREV:
        sys.exit("PRECONDITION REFUSAL: 036 not at v72")
    _snap0 = json.load(open(snap_path, encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE or _snap0.get("result") != "PASS" \
            or _snap0.get("drift") != [] or _snap0.get("missing") != []:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if _snap0.get("executed_at") != _r036[11] or _r036[11] != R3F_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot/036 anchor drifted")
    if str(os.path.getsize(snap_path)) != _r036[8] \
            or sha256(snap_path) != _r036[9]:
        sys.exit("PRECONDITION REFUSAL: on-disk snapshot does not match the "
                 "036 v72 pin")
    # VR at the v71 follow state without the correction marker
    if len(_v2m) != 1 or _v2m[0][14] != R3F_ANCHOR \
            or not _v2m[0][15].endswith(R3F_VAL002_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the coupled v71 "
                 "follow state")
    # zero-touch planes
    it = read_csv(f"{ROOT}/{IT}")
    assert_cols(it, 17, "issue_tracker(pre)")
    if len(it) - 1 != IT_ROWS_PRE or it[-1][0] != "ISSUE-P06-061" \
            or it[-1][8] != "OPEN" or it[-1][14] != it[-1][15]:
        sys.exit("PRECONDITION REFUSAL: issue_tracker drifted")
    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(pre)")
    if len(ev) - 1 != EVREG_ROWS_PRE or ev[-1][0] != EV_TAIL_PREV:
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    bt = read_csv(f"{ROOT}/{BT}")
    assert_cols(bt, 16, "batch_tasks(pre)")
    if len(bt) - 1 != BT_ROWS_PRE:
        sys.exit("PRECONDITION REFUSAL: batch_tasks rows drifted")
    pt = read_csv(f"{ROOT}/{PT}")
    assert_cols(pt, 15, "project_tasks(pre)")
    if len(pt) - 1 != PT_ROWS_PRE \
            or sum(1 for x in pt[1:] if x and x[0] == "P07-B21") != 1:
        sys.exit("PRECONDITION REFUSAL: project_tasks drifted")
    if len(_sh0) - 1 != SH_ROWS_PRE or _sh0[-1][0] != R3F_SESSION:
        sys.exit(f"PRECONDITION REFUSAL: session_history rows/tail drifted "
                 f"({len(_sh0) - 1}, tail {_sh0[-1][0]!r})")
    fp = read_csv(f"{ROOT}/{FP}")
    assert_cols(fp, 15, "function_progress(pre)")
    if sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED") != 36:
        sys.exit("PRECONDITION REFUSAL: function_progress R06 count drifted")
    # the bare validator: FULL PASS expected (0 drift)
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"PRECONDITION REFUSAL: pre-R3G bare validator rc="
                 f"{g.returncode}: {g.stdout[-400:]}")
    # patcher pre-states: the R3G needles must be unspent
    for path in (R1REG_SCRIPT, R2REG_SCRIPT, R3REG_SCRIPT, DIRRECT_SCRIPT,
                 R3_SCRIPT, R4_SCRIPT, R3F_SCRIPT):
        src = open(f"{ROOT}/{path}", encoding="utf-8").read()
        if "DIRRECT-R3G/S-20261201-017" in src:
            sys.exit(f"PRE-WRITE REFUSAL: {path} already carries the R3G "
                     "constants (target spent)")
    # dry-run the patchers on in-memory copies (refusal without writes)
    build_r1reg_v6(open(f"{ROOT}/{R1REG_SCRIPT}", encoding="utf-8").read())
    build_r2reg_v4(open(f"{ROOT}/{R2REG_SCRIPT}", encoding="utf-8").read())
    build_r3reg_v3(open(f"{ROOT}/{R3REG_SCRIPT}", encoding="utf-8").read())
    build_dirrect_v6(open(f"{ROOT}/{DIRRECT_SCRIPT}", encoding="utf-8").read())
    build_r3c_v8(open(f"{ROOT}/{R3_SCRIPT}", encoding="utf-8").read())
    build_r4c_v7(open(f"{ROOT}/{R4_SCRIPT}", encoding="utf-8").read())
    build_r3f_v5(open(f"{ROOT}/{R3F_SCRIPT}", encoding="utf-8").read())
    # §12 scan over the writing plane
    scan_writing_plane("production")
    scan_new_record_texts(CK_R3G_NOTE.replace("{T}", T),
                          MF_R3G_NOTE.replace("{T}", T),
                          SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
                          SH_ROW_NOTES.replace("{T}", T),
                          SH_ROW_FIDS, SH_ROW_ARTS,
                          R3G_VAL002_FOLLOW, SNAP73_DESC,
                          R3G_CK_NEXT_PLAN, SELF_DESC, R3F_V5_SUFFIX)

    # ================= Phase 1: read-only build =================
    final_rows = len(ar0) - 1 + 1
    assert final_rows == FINAL_ROWS, final_rows
    r1_src = open(f"{ROOT}/{R1REG_SCRIPT}", encoding="utf-8").read()
    r2_src = open(f"{ROOT}/{R2REG_SCRIPT}", encoding="utf-8").read()
    r3_src = open(f"{ROOT}/{R3REG_SCRIPT}", encoding="utf-8").read()
    d_src = open(f"{ROOT}/{DIRRECT_SCRIPT}", encoding="utf-8").read()
    c3_src = open(f"{ROOT}/{R3_SCRIPT}", encoding="utf-8").read()
    c4_src = open(f"{ROOT}/{R4_SCRIPT}", encoding="utf-8").read()
    f_src = open(f"{ROOT}/{R3F_SCRIPT}", encoding="utf-8").read()
    new_r1 = build_r1reg_v6(r1_src)
    new_r2 = build_r2reg_v4(r2_src)
    new_r3 = build_r3reg_v3(r3_src)
    new_d = build_dirrect_v6(d_src)
    new_c3 = build_r3c_v8(c3_src)
    new_c4 = build_r4c_v7(c4_src)
    new_f = build_r3f_v5(f_src)
    assert new_r1 != r1_src and new_r2 != r2_src and new_r3 != r3_src \
        and new_d != d_src and new_c3 != c3_src and new_c4 != c4_src \
        and new_f != f_src

    # ============ Transaction: everything inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    _plane = [REG, SNAP, VR, SH, CK, MF,
              R1REG_SCRIPT, R2REG_SCRIPT, R3REG_SCRIPT, R3F_SCRIPT,
              B21_SCRIPT, DIRRECT_SCRIPT, R3_SCRIPT, R4_SCRIPT,
              "automation/scripts/p07_b21_r1_register.py",
              "automation/scripts/p07_b21_r2_register.py",
              BT, PT, IT, EVREG, FP, MT] + list(DELIVERABLES)
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in _plane])
    try:
        # ---- Phase 2a: carrier/registrar byte upgrades ----
        p06_txn.atomic_write(f"{ROOT}/{R1REG_SCRIPT}", new_r1.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{R2REG_SCRIPT}", new_r2.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{R3REG_SCRIPT}", new_r3.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{DIRRECT_SCRIPT}", new_d.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{R3_SCRIPT}", new_c3.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{R4_SCRIPT}", new_c4.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{R3F_SCRIPT}", new_f.encode("utf-8"))

        # ---- Phase 2b: registry (bumped rows + self row) + snapshot + gate ----
        new_ar = [row[:] for row in ar0]
        for aid, path, suffix, blob_new, want_v, want_suf in (
                (R3_SELF_ART, R3_SCRIPT, R3_CARRIER8_SUFFIX, new_c3,
                 "7", R3_CARRIER7_TAIL),
                (R4_SELF_ART, R4_SCRIPT, R4_CARRIER7_SUFFIX, new_c4,
                 "6", R4_CARRIER6_TAIL),
                (DIRRECT_SELF_ART, DIRRECT_SCRIPT, DIRRECT_V6_SUFFIX, new_d,
                 "5", "；sha/size 随写入重算"),
                (R1REG_SELF_ART, R1REG_SCRIPT, R1REG_V6_SUFFIX, new_r1,
                 "5", "；sha/size 随写入重算"),
                (R2REG_SELF_ART, R2REG_SCRIPT, R2REG_V4_SUFFIX, new_r2,
                 "3", "；sha/size 随写入重算"),
                (R3REG_SELF_ART, R3REG_SCRIPT, R3REG_V3_SUFFIX, new_r3,
                 "2", "；sha/size 随写入重算"),
                (R3F_SELF_ART, R3F_SCRIPT, R3F_V5_SUFFIX, new_f,
                 "4", "；sha/size 随写入重算）")):
            new_ar = bump_carrier_row(new_ar, aid, path, T,
                                      str(len(blob_new.encode("utf-8"))),
                                      hashlib.sha256(
                                          blob_new.encode("utf-8")).hexdigest(),
                                      suffix, want_v, want_suf)
        self_row = [SELF_ART, TASK, BATCH, "", "", "REGISTRATION_SCRIPT",
                    SCRIPT_REL, "PYTHON",
                    str(os.path.getsize(os.path.abspath(__file__))),
                    sha256(os.path.abspath(__file__)), "1", T, SESSION,
                    SELF_DESC, "VERIFIED", "ART-P06-035;ART-P06-046"]
        new_ar.append(self_row)
        assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)
        for row in new_ar[len(ar0):]:
            scan_cred_fields(row, "art-row")
            assert row[13] and row[14] == "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I",
                               f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: remaining tracking files ----
        new_vr = build_vr(_vr0, T)
        p06_txn.atomic_write(f"{ROOT}/{VR}", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/{VR}"), 16, "validation_results(final)")
        new_ck = build_ck(json.loads(json.dumps(_ck0)), T, _ck0.get("next_session_plan"))
        new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
        p06_txn.atomic_write(f"{ROOT}/{CK}", dump_json_nl(new_ck))
        p06_txn.atomic_write(f"{ROOT}/{MF}", dump_json_nl(new_mf))
        new_sh = build_sh(_sh0, T)
        p06_txn.atomic_write(f"{ROOT}/{SH}", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/{SH}"), 14, "session_history(final)")

        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r = new_ar[byid2[SNAP_ROW]]
        assert r[10] == SNAP_VER_PREV, r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = SNAP_VER_NEW
        r[11] = T
        r[12] = SESSION
        r[13] = SNAP73_DESC
        r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")
        # 盘面重算断言
        _arf = read_csv(reg_path)
        _b = {x[0]: x for x in _arf[1:]}
        for aid, path in ((R3_SELF_ART, R3_SCRIPT),
                          (R4_SELF_ART, R4_SCRIPT),
                          (DIRRECT_SELF_ART, DIRRECT_SCRIPT),
                          (R1REG_SELF_ART, R1REG_SCRIPT),
                          (R2REG_SELF_ART, R2REG_SCRIPT),
                          (R3REG_SELF_ART, R3REG_SCRIPT),
                          (R3F_SELF_ART, R3F_SCRIPT)):
            if _b[aid][9] != sha256(f"{ROOT}/{path}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{path}")):
                sys.exit(f"FATAL: the bumped {aid} pin does not match the "
                         "on-disk carrier bytes (盘面重算 mismatch)")

        # zero-touch integrity
        for x in (BT, PT, IT, EVREG, FP, MT, B21_SCRIPT,
                  "automation/scripts/p07_b21_r1_register.py",
                  "automation/scripts/p07_b21_r2_register.py") + \
                tuple(DELIVERABLES):
            if open(f"{ROOT}/{x}", "rb").read() != states[f"{ROOT}/{x}"]:
                sys.exit(f"FATAL: ZERO-TOUCH file modified: {x}")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        for path, marker in ((DIRRECT_SCRIPT, "MIG VERIFY PASS"),
                             (R3_SCRIPT, "R3 VERIFY PASS"),
                             (R4_SCRIPT, "R4 VERIFY PASS"),
                             (R1REG_SCRIPT, "R1 VERIFY PASS"),
                             (R2REG_SCRIPT, "R2 VERIFY PASS"),
                             (R3REG_SCRIPT, "R3 VERIFY PASS"),
                             (R3F_SCRIPT, "R3F VERIFY PASS")):
            v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                                "--verify"], capture_output=True, text=True)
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
        # the R3G self-test sweep: all seven registrars/carriers must self-test
        for path in (DIRRECT_SCRIPT, R3_SCRIPT, R4_SCRIPT, R1REG_SCRIPT,
                     R2REG_SCRIPT, R3REG_SCRIPT, R3F_SCRIPT):
            v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                                "--self-test"], capture_output=True, text=True)
            if v.returncode != 0:
                sys.exit(f"FATAL: final gate failed at {path} --self-test "
                         f"(rc={v.returncode}); rolling back all files\n"
                         f"{(v.stdout + v.stderr)[-1200:]}")
    except BaseException:
        p06_txn.rollback(states)
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY
    print(f"OK P07-B21-DIRRECT-R3G records written with anchor {T}")
    print(f"  the R3F registrar {R3F_SELF_ART} v4->v5 (the self-row VERSION "
          f"assert added — external-review item 2) with the terminal pins to "
          f"the R3G state; the VAL-P06-002 notes gained the appended "
          f"v72-correction suffix (external-review item 1; the four endswith "
          f"assertions advanced, the R3/R4 contains-checks pass unchanged; "
          f"the committed session_history rows never rewritten); the "
          f"registry cascade 0017 v8 / 0018 v7 / 0019 v6 / 0020 v6 / 0021 v4 "
          f"/ 0022 v3 (terminal pins); registry {FINAL_ROWS} rows tail "
          f"{SELF_ART} (v1, reg==disk); 036 snapshot v{SNAP_VER_NEW} "
          f"({FINAL_ROWS} rows PASS 0 drift, gate-validated); checkpoint "
          f"last_session_id={SESSION} (== the session_history tail); manifest "
          f"status untouched (P07_IN_PROGRESS); the S-20261201-017 session "
          f"row appended; final gates INSIDE the envelope: seven --verify "
          f"PASS + seven --self-test PASS + the bare validator 0 drift")


# ------------------------------ verification --------------------------------



def session_record_findings(sh_rows, want_s17, want_s18, want_count,
                            want_s18_batch="P07-B21-DIRRECT-R3H",
                            want_s17_batch="P07-B21-DIRRECT-R3G",
                            want_s18_is_tail=True,
                            want_s18_date="2026-12-02"):
    """THE SH-VERIFICATION FUNCTION (the R3I rectification, R3J/R3K-hardened;
    factored so --self-test can call it directly on fixtures and run_verify
    enforces it on the live plane): validates the session_history table
    against the expected shape and returns a findings list (EMPTY == pass):
      - every row has exactly 14 columns;
      - the table has exactly want_count data rows;
      - the want_s17 row appears exactly once with the expected batch_ids
        (col 4) and phase_id (col 3);
      - the want_s18 row appears exactly once with the expected batch_ids,
        phase_id and date (col 1), and is the tail row.
      - a matched key row shorter than 5 columns yields a named truncated
        finding instead of raising (the R3J hardening).
      - an empty record ([] — a blank CSV line) at the tail yields a named
        finding instead of raising (the R3K hardening).
    Each finding names the violated check (the SESSION-RECORD prefix)."""
    out = []
    for i, r in enumerate(sh_rows):
        if len(r) != 14:
            out.append(f"SESSION-RECORD: row {i} has {len(r)} columns "
                       "(expected 14)")
    data = sh_rows[1:] if sh_rows and sh_rows[0] and sh_rows[0][0] == \
        "session_id" else sh_rows
    if len(data) != want_count:
        out.append(f"SESSION-RECORD: row count {len(data)} != {want_count}")
    _s17 = [x for x in data if x and x[0] == want_s17]
    if len(_s17) != 1:
        out.append(f"SESSION-RECORD: the {want_s17} row appears "
                   f"{len(_s17)} times (expected exactly 1)")
    elif len(_s17[0]) < 5:
        out.append(f"SESSION-RECORD: the {want_s17} row is truncated "
                   f"({len(_s17[0])} columns; key fields unreadable)")
    elif _s17[0][4] != want_s17_batch or _s17[0][3] != "P07":
        out.append(f"SESSION-RECORD: the {want_s17} row key fields drifted "
                   f"(batch_ids {_s17[0][4]!r}, phase_id {_s17[0][3]!r})")
    _s18 = [x for x in data if x and x[0] == want_s18]
    if len(_s18) != 1:
        _tail = data[-1][0] if data and data[-1] else None
        out.append(f"SESSION-RECORD: the {want_s18} row appears "
                   f"{len(_s18)} times (expected exactly 1; the actual tail "
                   f"row id is {_tail!r})")
    elif len(_s18[0]) < 5:
        out.append(f"SESSION-RECORD: the {want_s18} row is truncated "
                   f"({len(_s18[0])} columns; key fields unreadable)")
    elif _s18[0][4] != want_s18_batch or _s18[0][3] != "P07" \
            or _s18[0][1] != want_s18_date:
        out.append(f"SESSION-RECORD: the {want_s18} row key fields drifted "
                   f"(batch_ids {_s18[0][4]!r}, phase_id {_s18[0][3]!r}, "
                   f"date {_s18[0][1]!r})")
    elif want_s18_is_tail and (not data or not data[-1]
                               or data[-1][0] != want_s18):
        out.append("SESSION-RECORD: the tail row "
                   + (repr(data[-1][0]) if data and data[-1] else "EMPTY")
                   + " != " + repr(want_s18))
    return out


def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != "ART-P07-0035":
        sys.exit(f"VERIFY FAIL: registry not at the R3L terminal state "
                 f"(rows={len(ar) - 1}, "
                 f"tail={ar[-1][0] if ar and ar[-1] else None}; expected "
                 f"{FINAL_ROWS} / ART-P07-0029)")
    self_row = byid[SELF_ART]
    blob = open(os.path.abspath(__file__), "rb").read()
    if self_row[10] != "8" or self_row[12] != DIRRECT_R3N_SESSION \
            or self_row[6] != SCRIPT_REL \
            or not self_row[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                         + R3G_V4_SUFFIX
                                         + R3G_V5_SUFFIX
                                         + R3G_V6_SUFFIX
                                         + R3G_V7_SUFFIX                                          + R3G_V8_SUFFIX) \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v6 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")
    # the R3F row re-pinned at v5 with the version assert in its bytes
    r23 = byid.get(R3F_SELF_ART)
    f_src = open(f"{ROOT}/{R3F_SCRIPT}", encoding="utf-8").read()
    if r23 is None or r23[10] != "12" or r23[12] != DIRRECT_R3N_SESSION \
            or not r23[13].endswith(R3F_V5_SUFFIX + R3F_V6_SUFFIX
                                    + R3F_V7_SUFFIX + R3F_V8_SUFFIX
                                    + R3F_V9_SUFFIX
                                    + R3F_V10_SUFFIX
                                    + R3F_V11_SUFFIX                                     + R3F_V12_SUFFIX) \
            or r23[9] != hashlib.sha256(f_src.encode("utf-8")).hexdigest() \
            or r23[8] != str(len(f_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3F_SELF_ART} not at the v12 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")
    if 'self_row[10] != "5"' not in f_src:
        sys.exit(f"VERIFY FAIL: {R3F_SCRIPT} does not carry the self-row "
                 "version assert (the external-review item 2)")
    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "13"),
                              (R3_SELF_ART, R3_SCRIPT, "15"),
                              (R4_SELF_ART, R4_SCRIPT, "14"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "13"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "11"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "10")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3N state")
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
    # THE R3I RECTIFICATION: the whole SH block is delegated to the
    # pure function session_record_findings (the same function the
    # self-test negatives call) — a non-empty findings list is a hard failure.
    _sr = session_record_findings(sh, R3G_SESSION, DIRRECT_R3N_SESSION,
                                  SH_ROWS_FINAL,
                                  want_s18_batch="P07-B22",
                                  want_s18_date="2026-12-03")
    _sr += session_record_findings(sh, R3G_SESSION, DIRRECT_R3H_SESSION,
                                   SH_ROWS_FINAL, want_s18_is_tail=False)
    if _sr:
        sys.exit("VERIFY FAIL: " + "; ".join(_sr))
    if ck.get("last_session_id") != DIRRECT_R3N_SESSION \
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3N_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_OK \
            or MF_R3G_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/R3G paragraph drifted")
    vr = read_csv(f"{ROOT}/{VR}")
    _v2 = [x for x in vr[1:] if x and x[0] == VAL002]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(R3N_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v74 follow "
                 "follow state")
    it = read_csv(f"{ROOT}/{IT}")
    if len(it) - 1 != IT_ROWS_PRE or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P06-061" \
            or it[-1][8] != "OPEN" or it[-1][14] != it[-1][15]:
        sys.exit("VERIFY FAIL: issue_tracker drifted")
    for path, marker in ((DIRRECT_SCRIPT, "MIG VERIFY PASS"),
                         (R3_SCRIPT, "R3 VERIFY PASS"),
                         (R4_SCRIPT, "R4 VERIFY PASS"),
                         (R1REG_SCRIPT, "R1 VERIFY PASS"),
                         (R2REG_SCRIPT, "R2 VERIFY PASS"),
                         (R3REG_SCRIPT, "R3 VERIFY PASS"),
                         (R3F_SCRIPT, "R3F VERIFY PASS")):
        v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                            "--verify"], capture_output=True, text=True)
        if v.returncode != 0 or marker not in (v.stdout + v.stderr):
            sys.exit(f"VERIFY FAIL: {path} --verify rc={v.returncode}: "
                     f"{(v.stdout + v.stderr)[-800:]}")
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: bare validator rc={g.returncode}: "
                 f"{g.stdout[-300:]}")
    print(f"R3G VERIFY PASS: the consistency rectification closed — the "
          f"VAL-P06-002 notes carry the appended v72-correction suffix "
          f"(item 1; the committed SH rows never rewritten), the R3F "
          f"registrar v5 carries the self-row version assert (item 2) "
          f"(reg==disk, 盘面重算); the cascade 0017 v8 / 0018 v7 / 0019 v6 / "
          f"0020 v6 / 0021 v4 / 0022 v3; registry {FINAL_ROWS} rows tail "
          f"{SELF_ART} (v1, reg==disk); 036 v{SNAP_VER_NEW} ({FINAL_ROWS} "
          f"rows PASS 0 drift); checkpoint pointer {SESSION} == the "
          f"session_history tail; manifest status untouched; all seven "
          f"--verify PASS; bare validator 0 drift against {ROOT}")


# ----------------------------------- drills ----------------------------------

def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R3G records; every
    run leaves all files byte-unchanged."""
    def _snapshot():
        files = [REG, SNAP, VR, SH, CK, MF, DIRRECT_SCRIPT, R3_SCRIPT,
                 R4_SCRIPT, R1REG_SCRIPT, R2REG_SCRIPT, R3REG_SCRIPT,
                 R3F_SCRIPT, B21_SCRIPT]
        return {x: open(f"{ROOT}/{x}", "rb").read() for x in files}

    def _check(pre, label):
        for x, b in pre.items():
            assert open(f"{ROOT}/{x}", "rb").read() == b, \
                f"REFUSAL DRILL FAIL: {label} modified {x}"

    pre = _snapshot()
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
    _write_csv(f"{ROOT}/{REG}", read_csv(f"{ROOT}/{REG}")[:-1])
    assert open(f"{ROOT}/{REG}", "rb").read() == pre[REG]
    _check(pre, "a")
    ck = json.load(open(f"{ROOT}/{CK}"))
    ck["notes"] += CK_R3G_NOTE.replace("{T}", T)
    open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
        json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-b FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{CK}", pre[CK])
    _check(pre, "b")
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R3G "
          "paragraph -> ONE-SHOT GUARD refusals; every drill left the plane "
          "byte-unchanged")


def run_self_test():
    global B21, DELIVERABLES
    B21 = _load_carrier(f"{ROOT}/{B21_SCRIPT}")
    DELIVERABLES = B21.DELIVERABLES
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
    for name, builder, rel in (("r1reg", build_r1reg_v6, R1REG_SCRIPT),
                               ("r2reg", build_r2reg_v4, R2REG_SCRIPT),
                               ("r3reg", build_r3reg_v3, R3REG_SCRIPT),
                               ("dirrect", build_dirrect_v6, DIRRECT_SCRIPT),
                               ("r3c", build_r3c_v8, R3_SCRIPT),
                               ("r4c", build_r4c_v7, R4_SCRIPT),
                               ("r3f", build_r3f_v5, R3F_SCRIPT)):
        live = open(f"{ROOT}/{rel}", encoding="utf-8").read()
        try:
            once = builder(live)
        except SystemExit as e:
            if "PATCHER REFUSAL" not in str(e):
                raise
            continue
        assert once != live, f"SELF-TEST FAIL: {name} patcher was a no-op"
        try:
            builder(once)
            sys.exit(f"SELF-TEST FAIL: {name} patcher accepted its own output")
        except SystemExit as e:
            if "PATCHER REFUSAL" not in str(e):
                raise
    # post-production markers
    _post = ('DIRRECT_R3G_SESSION = "' + SESSION + '"') in \
        open(f"{ROOT}/{R1REG_SCRIPT}", encoding="utf-8").read()
    if _post:
        for rel in (R1REG_SCRIPT, R2REG_SCRIPT, R3REG_SCRIPT, R3F_SCRIPT,
                    DIRRECT_SCRIPT, R3_SCRIPT, R4_SCRIPT):
            s = open(f"{ROOT}/{rel}", encoding="utf-8").read()
            assert 'DIRRECT_R3G_SESSION = "' + SESSION + '"' in s, rel
            assert 'SNAP_VER_NEW = "80"' in s, rel
        f_src = open(f"{ROOT}/{R3F_SCRIPT}", encoding="utf-8").read()
        assert 'self_row[10] != "5"' in f_src
        r1s = open(f"{ROOT}/{R1REG_SCRIPT}", encoding="utf-8").read()
        assert 'endswith(R3N_VAL002_FOLLOW)' in r1s
    # ck/mf byte-round-trip format guards
    for p in (MF, CK):
        b = open(f"{ROOT}/{p}", "rb").read()
        obj = json.loads(b.decode("utf-8"))
        rt = json.dumps(obj, ensure_ascii=False, indent=2).encode() + b"\n"
        assert rt == b, f"SELF-TEST FAIL: {p} does not byte-round-trip"
    # builders on synthetic rows
    _t = "2026-12-01T00:00:00Z"
    _vr = [["h"] * 16, [VAL002] + ["x"] * 13 +
           [R3F_ANCHOR, "tail" + R3F_VAL002_FOLLOW]]
    _vr2 = build_vr(_vr, _t)
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(R3G_VAL002_FOLLOW)
    assert R3F_VAL002_FOLLOW in _vr2[1][15]
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: duplicate VR marker accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _sh2 = build_sh([["h"] * 14,
                     [R3F_SESSION] + ["y"] * 13], _t)
    assert len(_sh2) == 3 and len(_sh2[2]) == 14 \
        and _sh2[2][0] == SESSION and _sh2[2][4] == "P07-B21-DIRRECT-R3G" \
        and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, _t)
        sys.exit("SELF-TEST FAIL: duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _ck = {"notes": "前文", "last_session_id": R3F_SESSION,
           "last_completed_task_id": "P07-B21", "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": "P07-B21",
           "last_checkpoint_time": R3F_ANCHOR,
           "next_session_plan": R3F_CK_NEXT_PLAN}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), _t, R3F_CK_NEXT_PLAN)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["last_checkpoint_time"] == _t
    assert _ck2["next_session_plan"] == R3G_CK_NEXT_PLAN
    assert _ck2["notes"].startswith("前文") and CK_R3G_PREFIX in _ck2["notes"]
    _bad = json.loads(json.dumps(_ck))
    _bad["last_session_id"] = "S-20261201-999"
    try:
        build_ck(_bad, _t, R3F_CK_NEXT_PLAN)
        sys.exit("SELF-TEST FAIL: drifted ck base accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _mf = {"status": MF_STATUS_OK, "notes": "lead text", "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), _t)
    assert _mf2["status"] == MF_STATUS_OK and _mf2["binary_id"] == BINARY_ID
    assert _mf2["notes"].endswith(MF_R3G_NOTE.replace("{T}", _t))
    try:
        build_mf(_mf2, _t)
        sys.exit("SELF-TEST FAIL: duplicate R3G paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # 会话记录验证-单元级 (the R3I rectification): the negative drills
    # each CALL session_record_findings on a mutated fixture and ASSERT the
    # expected rejection (a non-empty findings list naming the violated
    # check); the well-formed pair passes with an EMPTY findings list.
    def _mk(rows):
        return [["session_id", "session_date", "session_goal",
                 "phase_id", "batch_ids", "function_ids",
                 "work_completed", "artifacts_created",
                 "functions_completed", "functions_blocked",
                 "issues_created", "checkpoint_path",
                 "next_session_plan", "notes"]] + rows
    _s17row = [R3G_SESSION, "2026-12-01", "goal", "P07",
               "P07-B21-DIRRECT-R3G", "", "", "", "0", "0", "0", "cp",
               "plan", "notes"]
    _s18row = [DIRRECT_R3H_SESSION, "2026-12-02", "goal", "P07",
               "P07-B21-DIRRECT-R3H", "", "", "", "0", "0", "0", "cp",
               "plan", "notes"]
    # positive: the well-formed pair passes
    _f_ok = session_record_findings(_mk([_s17row, _s18row]),
                                    R3G_SESSION, DIRRECT_R3H_SESSION, 2)
    assert _f_ok == [], f"SELF-TEST FAIL: the well-formed fixture rejected: {_f_ok}"
    # negative 1: a wrong tail id -> the function MUST reject it
    _sh_bad_tail = _mk([_s17row, list(_s18row)])
    _sh_bad_tail[-1][0] = "S-20261201-999"
    _f1 = session_record_findings(_sh_bad_tail, R3G_SESSION,
                                  DIRRECT_R3H_SESSION, 2)
    assert _f1, "SELF-TEST FAIL: the wrong-tail mutation was NOT rejected"
    assert any("S-20261201-999" in x for x in _f1), \
        f"SELF-TEST FAIL: the rejection does not name the bad tail: {_f1}"
    # negative 2: a deleted S-017 row -> the function MUST reject it
    _sh_no_s17 = _mk([list(_s18row)])
    _f2 = session_record_findings(_sh_no_s17, R3G_SESSION,
                                  DIRRECT_R3H_SESSION, 2)
    assert _f2, "SELF-TEST FAIL: the deleted-S-017 mutation was NOT rejected"
    assert any(R3G_SESSION in x for x in _f2), \
        f"SELF-TEST FAIL: the rejection does not name the missing row: {_f2}"
    # negative 3: a truncated row -> the function MUST reject it
    _sh_trunc = _mk([_s17row, _s18row[:13]])
    _f3 = session_record_findings(_sh_trunc, R3G_SESSION,
                                  DIRRECT_R3H_SESSION, 2)
    assert _f3, "SELF-TEST FAIL: the truncated-row mutation was NOT rejected"
    assert any("13 columns" in x for x in _f3), \
        f"SELF-TEST FAIL: the rejection does not name the column count: {_f3}"
    # negatives 4-6 (the R3J rectification): a matched key row truncated
    # BELOW the key-field indexes used to raise IndexError; now each CALL
    # returns a named truncated finding instead of raising.
    _sh_s17_1 = _mk([[R3G_SESSION], list(_s18row)])
    _f4 = session_record_findings(_sh_s17_1, R3G_SESSION,
                                  DIRRECT_R3H_SESSION, 2)
    assert _f4, "SELF-TEST FAIL: the 1-col s17 mutation was NOT rejected"
    assert any("truncated" in x for x in _f4), \
        f"SELF-TEST FAIL: the rejection does not name the truncation: {_f4}"
    _sh_s17_4 = _mk([[R3G_SESSION, "2026-12-01", "goal", "P07"], list(_s18row)])
    _f5 = session_record_findings(_sh_s17_4, R3G_SESSION,
                                  DIRRECT_R3H_SESSION, 2)
    assert _f5, "SELF-TEST FAIL: the 4-col s17 mutation was NOT rejected"
    assert any("truncated" in x for x in _f5), \
        f"SELF-TEST FAIL: the rejection does not name the truncation: {_f5}"
    _sh_s18_1 = _mk([_s17row, [DIRRECT_R3H_SESSION]])
    _f6 = session_record_findings(_sh_s18_1, R3G_SESSION,
                                  DIRRECT_R3H_SESSION, 2)
    assert _f6, "SELF-TEST FAIL: the 1-col s18 mutation was NOT rejected"
    assert any("truncated" in x for x in _f6), \
        f"SELF-TEST FAIL: the rejection does not name the truncation: {_f6}"
    # negatives 7-8 (the R3K rectification): the tail-empty-row drills —
    # a blank CSV line ([] in the parsed table) at the tail used to raise
    # IndexError on data[-1][0]; now each CALL returns named findings
    # instead of raising.
    _sh_tail_empty = _mk([_s17row, list(_s18row), []])
    _f7 = session_record_findings(_sh_tail_empty, R3G_SESSION,
                                  DIRRECT_R3H_SESSION, 3)
    assert _f7, "SELF-TEST FAIL: the tail-empty-row mutation was NOT rejected"
    assert any("EMPTY" in x for x in _f7), \
        f"SELF-TEST FAIL: the rejection does not name the empty tail: {_f7}"
    assert any("0 columns" in x for x in _f7), \
        f"SELF-TEST FAIL: the rejection does not name the empty row's " \
        f"column count: {_f7}"
    _sh_s18_missing_empty = _mk([_s17row, []])
    _f8 = session_record_findings(_sh_s18_missing_empty, R3G_SESSION,
                                  DIRRECT_R3H_SESSION, 2)
    assert _f8, \
        "SELF-TEST FAIL: the s18-missing tail-empty mutation was NOT rejected"
    assert any("0 times" in x for x in _f8), \
        f"SELF-TEST FAIL: the rejection does not name the s18 count: {_f8}"
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert CRED_RE.search("Bearer " + _synth_cred)
    assert cred_shape_hits("digest " + "a1" * 32) == []
    assert cred_shape_hits("lowercaseconcatenatedruntimeidentifier") == []
    print("SELF-TEST PASS: assert_cols negative+positive; the seven patchers "
          "are deterministic transforms refusing their spent outputs with "
          "PATCHER REFUSAL; the R3G markers land in the on-disk carriers "
          "post-production (incl. the R3F self-row version assert); CK/MF "
          "byte-round-trip; the VR/SH/CK/MF builders append their markers/"
          "rows and refuse duplicates/drift; §12 boundary positives/negatives")
    return


# ----------------------------------- main ------------------------------------

def main():
    global ROOT, B21, DELIVERABLES
    args = sys.argv[1:]
    if "--self-test" in args:
        run_self_test()
        return
    if "--root" in args:
        ROOT = args[args.index("--root") + 1]
        args = [a for i, a in enumerate(args)
                if a != "--root" and (i == 0 or args[i - 1] != "--root")]
    B21 = _load_carrier(f"{ROOT}/{B21_SCRIPT}")
    DELIVERABLES = B21.DELIVERABLES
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
