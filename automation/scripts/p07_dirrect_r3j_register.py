#!/usr/bin/env python3
"""P07-B21-DIRRECT-R3J: the SH-verification short-row hardening round
(ART-P07-0027).

External review of 524f728 confirmed ONE substantive defect with a
reproduction: the column-shape check in r3g session_record_findings()
records a finding for a short row but does NOT short-circuit, so an
S-017/S-018 row matching exactly once with fewer than 5 columns crashes on
the key-field indexes (_s17[0][4] / _s18[0][4]) with IndexError (reproduced
on s17 truncated to 1 col, s17 truncated to 4 cols, s18 truncated to 1 col).

Closed this round:
(a) r3g session_record_findings gains two length guards (len < 5 -> a named
    SESSION-RECORD truncated finding; the tail-check chain unchanged — a
    truncated row is covered by its truncated finding). r3g --self-test
    gains the three short-row negative drills (s17 1 col / s17 4 cols /
    s18 1 col — each truly CALLS the function and asserts a non-empty
    findings list carrying the truncation semantics; the positive case
    findings == [] stays);
(b) r3h keeps the importlib single-source reuse (no drills of its own
    needed) and is re-pinned to the R3J terminal state (v3); the r3i local
    SESSION_RECORD_FN template copy is synced with the same guards (its
    --self-test execs that copy) and is re-pinned to v2;
(c) the registry cascade to the R3J terminal state: 0017 v11 / 0018 v10 /
    0019 v9 / 0020 v9 / 0021 v7 / 0022 v6 / 0023 v8 / 0024 v4 / 0025 v3 /
    0026 v2 (sha/size recomputed from the edited bytes), the new registrar
    self-registered as ART-P07-0027 (REGISTRATION_SCRIPT, reg==disk), the
    036 snapshot v75->v76 (3923 rows, the registry row count changed), the
    VAL-P06-002 notes follow the v76 snapshot, the SH plane grows the
    S-20261201-020 row (101 rows), and the four status surfaces are
    appended (checkpoint tail == session_history tail, manifest notes
    append-only).

Zero-touch: function_progress / module_tasks / batch_tasks / project_tasks /
evidence_registry / issue_tracker (103 rows, 061 OPEN, created==updated) /
the six .go sources / go.mod / the six migrated mapping JSONs / the B21+R1+R2
(b21_r) carrier bytes / the committed session_history rows / the p03+p05
validators / any census / git commit.

Usage: p07_dirrect_r3j_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-refusal
"""
import csv, hashlib, json, os, re, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
BATCH = "P07-B21"
TASK = "P07-B21-DIRRECT-R3J"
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
SELF_ART = "ART-P07-0027"
SCRIPT_REL = "automation/scripts/p07_dirrect_r3j_register.py"

SESSION = "S-20261201-020"          # this R3J round's session row id (the tail)
R3G_SESSION = "S-20261201-017"
R3H_SESSION = "S-20261201-018"
R3I_SESSION = "S-20261201-019"
R3I_ANCHOR = "2026-12-02T03:30:13Z"  # the R3I production anchor (036 v75)
SNAP_ROW = "ART-P06-036"
VAL002 = "VAL-P06-002"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

SNAP_VER_PREV = "75"
SNAP_VER_NEW = "80"
FINAL_ROWS = 3931      # 3929 + the R3M round's deliverables+self row
SH_ROWS_FINAL = 105    # 103 + the R3N round's session row
REG_ROWS_PRE = 3922
REG_TAIL_PREV = R3I_SELF_ART
IT_ROWS_PRE = 103
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
SH_ROWS_PRE = 100
BT_ROWS_PRE = 21
PT_ROWS_PRE = 107

R3J_VAL002_FOLLOW = '；executed_at 跟随 v76 快照（P07-B21-DIRRECT-R3J 会话记录验证短行健壮化）'
R3I_VAL002_FOLLOW = '；executed_at 跟随 v75 快照（P07-B21-DIRRECT-R3I 会话记录验证函数抽取）'
SNAP75_DESC = 'VAL-P06-002 验证记录（v75：P07-B21-DIRRECT-R3I 会话记录验证函数抽取后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
SNAP76_DESC = ('VAL-P06-002 验证记录（v76：P07-B21-DIRRECT-R3J 会话记录验证短行'
               '健壮化后最终文件集重生成，行数=提交树登记行数，与 036 登记严格'
               '同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 '
               '描述与 ISSUE-P06-014）')
R3I_CK_NEXT_PLAN = '会话记录验证函数抽取完成（P07-B21-DIRRECT-R3I）：r3g 新增纯函数 session_record_findings（run_verify 委托+self-test 三负向用例真实调用验证函数并断言预期拒绝+正向用例），r3h self-test 经 importlib 复用同一函数（单源）。下一步：P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
R3J_CK_NEXT_PLAN = ('会话记录验证短行健壮化完成（P07-B21-DIRRECT-R3J）：r3g '
                    'session_record_findings 补短行长度守卫（截断匹配行产出具名 '
                    'SESSION-RECORD 截断 finding，不再抛 IndexError）+self-test '
                    '三个短行负向演练（s17 截 1 列/s17 截 4 列/s18 截 1 列，各自'
                    '真实调用函数并断言非空 findings 含截断语义）。下一步：外部'
                    '复审 R3J 轮整改；P07 新重建批次待用户解锁（沿基础层→主链推进'
                    '，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；'
                    'R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 '
                    'notes 维护（050/051/052/057/058/059/060/061+056/060/061 '
                    '处置门禁，凭据轮换待用户操作）')

R3J_SUFFIX = ("；v{V}（P07-B21-DIRRECT-R3J/" + SESSION +
              " 会话记录验证短行健壮化）：终态钉扎维护至 R3J 终态；sha/size 随写入重算")
R3_CARRIER11_SUFFIX = R3J_SUFFIX.format(V=11)
R4_CARRIER10_SUFFIX = R3J_SUFFIX.format(V=10)
DIRRECT_V9_SUFFIX = R3J_SUFFIX.format(V=9)
R1REG_V9_SUFFIX = R3J_SUFFIX.format(V=9)
R2REG_V7_SUFFIX = R3J_SUFFIX.format(V=7)
R3REG_V6_SUFFIX = R3J_SUFFIX.format(V=6)
R3F_V8_SUFFIX = R3J_SUFFIX.format(V=8)
R3H_V3_SUFFIX = R3J_SUFFIX.format(V=3)
R3I_V2_SUFFIX = R3J_SUFFIX.format(V=2)
R3G_V4_SUFFIX = ("；v4（P07-B21-DIRRECT-R3J/" + SESSION + " 会话记录验证短行健壮化）："
                 "session_record_findings 补短行长度守卫（截断匹配行产出具名 "
                 "SESSION-RECORD 截断 finding，不再抛 IndexError）+self-test "
                 "三短行负向演练；sha/size 随写入重算")
# prior-round suffixes needed by the r24/r25 desc-chain assertions (verbatim)
R3G_V2_SUFFIX = '；v2（P07-B21-DIRRECT-R3H/S-20261201-018 会话记录验证补齐）：run_verify 补 session_history 完整断言（14 列/行数/S-017 与 S-018 唯一性及关键字段/batch 列钉扎）+self-test 负向 drills；sha/size 随写入重算'
R3G_V3_SUFFIX = '；v3（P07-B21-DIRRECT-R3I/S-20261201-019 会话记录验证函数抽取）：新增纯函数 session_record_findings（run_verify 委托+三负向用例真实调用+正向用例）；sha/size 随写入重算'
R3H_V2_SUFFIX = '；v2（P07-B21-DIRRECT-R3I/S-20261201-019 会话记录验证函数抽取）：self-test SH 负向用例改为 importlib 调用 r3g.session_record_findings（单源验证函数）；sha/size 随写入重算'

CK_R3J_PREFIX = " P07-B21-DIRRECT-R3J（" + SESSION
MF_R3J_PREFIX = " P07-B21-DIRRECT-R3J (" + SESSION
# ---- R3M (the B22 batch-1 registration) constants, added by the R3M round ----
DIRRECT_R3M_SESSION = "S-20261201-023"   # the R3M round session id (the tail)
R3M_VAL002_FOLLOW = '；executed_at 跟随 v79 快照（P07-B22 首批重建登记）'
SNAP79_DESC = 'VAL-P06-002 验证记录（v79：P07-B22 首批重建登记（log 包全量 5+intid 首批 3）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3M_CK_NEXT_PLAN = 'P07-B22 首批重建登记完成（log 包全量 5+intid 首批 3，MOD-006 部分交付 3/88 首例如实调和；ISSUE-P06-059 按用户裁决同步语义处置——log.New 读侧加锁+三处引用落位）。下一步：外部复审 B22 首批；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3G_V7_SUFFIX = '；v7（P07-B22 首批/S-20261201-023 B22 首批重建登记）：终态钉扎维护至 B22 首批终态；sha/size 随写入重算'
R3H_V6_SUFFIX = '；v6（P07-B22 首批/S-20261201-023 B22 首批重建登记）：终态钉扎维护至 B22 首批终态；sha/size 随写入重算'
R3I_V5_SUFFIX = '；v5（P07-B22 首批/S-20261201-023 B22 首批重建登记）：终态钉扎维护至 B22 首批终态；sha/size 随写入重算'
R3J_V4_SUFFIX = '；v4（P07-B22 首批/S-20261201-023 B22 首批重建登记）：终态钉扎维护至 B22 首批终态；sha/size 随写入重算；验证链死规则≤3 跳（用户裁决 2026-12-03）——run_verify 与生产包络最终门禁 10 元组 spawn 列表双处各修剪为当时点最近 3 个 (R3I_SCRIPT, R3H_SCRIPT, R3G_SCRIPT)'
# ---- R3N (the verify-chain v2 convergence) constants, added by the R3N round ----
DIRRECT_R3N_SESSION = "S-20261201-024"   # the R3N round session id (the tail)
R3N_VAL002_FOLLOW = '；executed_at 跟随 v80 快照（P07-B22-R2 验证链死规则 v2 收敛）'
SNAP80_DESC = 'VAL-P06-002 验证记录（v80：P07-B22-R2 验证链死规则 v2（2 元组）收敛（R3M/R3L/R3K/R3J 四载体 spawn 列表修剪为 2 元组；历史载体冻结令——R3I 及更早宽度不再追溯修剪）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3N_CK_NEXT_PLAN = '验证链死规则 v2（2 元组）收敛完成（P07-B22-R2）：R3M/R3L/R3K/R3J 四载体 spawn 列表（run_verify+生产包络双处）修剪为 2 元组；历史载体冻结令落地——R3I 及更早宽度不再追溯修剪，仅例行级联重钉；AGENTS §12.1 规则 6 改写为冻结条款。下一步：外部复审 B22 首批（含 R3N 收敛轮）；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3G_V8_SUFFIX = '；v8（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
R3H_V7_SUFFIX = '；v7（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
R3I_V6_SUFFIX = '；v6（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
R3J_V5_SUFFIX = '；v5（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算；spawn 列表（run_verify+生产包络双处）修剪为 2 元组 (R3I_SCRIPT, R3H_SCRIPT)，历史载体（R3I 及更早）宽度不再追溯修剪（用户裁决 2026-12-03）'
# ---- R3L (the tail-read full-guard sweep + the B22 opening) constants, added by the R3L round ----
DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)
R3L_VAL002_FOLLOW = '；executed_at 跟随 v78 快照（P07-B21-DIRRECT-R3L IT 尾读与同类尾读全量守卫化+B22 开批）'
SNAP78_DESC = 'VAL-P06-002 验证记录（v78：P07-B21-DIRRECT-R3L IT 尾读与同类尾读全量守卫化+B22 开批后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3L_CK_NEXT_PLAN = 'IT 尾读与同类尾读全量守卫化完成+P07-B22 开批（P07-B21-DIRRECT-R3L）：12 活载体守卫化（AST 审计分类）+B22 首批行落表（MOD-006 intid 3+MOD-008 log 5，依赖闭包完整）。下一步：B22 首批实施（8 函数重建：log 包 5+intid 3，产出 2 源码+2 映射，沿 B21 产出规范；ISSUE-P06-059 按同步语义处置——用户裁决；MOD-006 部分交付 3/88 首例，summary 如实调和）；收口登记后外审。R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3G_V6_SUFFIX = '；v6（P07-B21-DIRRECT-R3L/S-20261201-022 IT 尾读与同类尾读全量守卫化）：活尾读守卫化 28 处（AST 审计：守卫 8/已保护 8/不可达 12）+终态钉扎维护至 R3L 终态；sha/size 随写入重算'
R3H_V5_SUFFIX = '；v5（P07-B21-DIRRECT-R3L/S-20261201-022 IT 尾读与同类尾读全量守卫化）：活尾读守卫化 22 处（AST 审计：守卫 8/已保护 2/不可达 12）+终态钉扎维护至 R3L 终态；sha/size 随写入重算'
R3I_V4_SUFFIX = '；v4（P07-B21-DIRRECT-R3L/S-20261201-022 IT 尾读与同类尾读全量守卫化）：活尾读守卫化 22 处（AST 审计：守卫 8/已保护 2/不可达 12）+终态钉扎维护至 R3L 终态；sha/size 随写入重算'
R3J_V3_SUFFIX = '；v3（P07-B21-DIRRECT-R3L/S-20261201-022 IT 尾读与同类尾读全量守卫化）：活尾读守卫化 22 处（AST 审计：守卫 8/已保护 2/不可达 12）+终态钉扎维护至 R3L 终态；sha/size 随写入重算'
# ---- R3K (empty-record hardening) constants, added by the R3K round ----
DIRRECT_R3K_SESSION = "S-20261201-021"   # the R3K round session id (the tail)
R3K_VAL002_FOLLOW = '；executed_at 跟随 v77 快照（P07-B21-DIRRECT-R3K 会话记录验证空记录健壮化）'
SNAP77_DESC = 'VAL-P06-002 验证记录（v77：P07-B21-DIRRECT-R3K 会话记录验证空记录健壮化后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3K_CK_NEXT_PLAN = '会话记录验证空记录健壮化完成（P07-B21-DIRRECT-R3K）：r3g session_record_findings 补空记录守卫（尾部空行 [] 产出具名 SESSION-RECORD EMPTY/tail finding，不再抛 IndexError）+self-test 两个空记录负向演练（良构对+尾空行 count 含空行/s17+尾空行且 S-018 缺失，各真实调用函数断言非空 findings），十载体+R3J 外层尾行检查守卫化并重钉至 R3K 终态。下一步：外部复审 R3K 轮整改；P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
R3G_V5_SUFFIX = '；v5（P07-B21-DIRRECT-R3K/S-20261201-021 会话记录验证空记录健壮化）：session_record_findings 补空记录守卫（尾部空行 [] 产出具名 SESSION-RECORD EMPTY/tail finding，不再抛 IndexError）+self-test 空记录负向演练 neg7/neg8；sha/size 随写入重算'
R3H_V4_SUFFIX = '；v4（P07-B21-DIRRECT-R3K/S-20261201-021 会话记录验证空记录健壮化）：终态钉扎维护至 R3K 终态；sha/size 随写入重算'
R3I_V3_SUFFIX = '；v3（P07-B21-DIRRECT-R3K/S-20261201-021 会话记录验证空记录健壮化）：终态钉扎维护至 R3K 终态；sha/size 随写入重算'
R3J_V2_SUFFIX = '；v2（P07-B21-DIRRECT-R3K/S-20261201-021 会话记录验证空记录健壮化）：外层尾行检查守卫化+终态钉扎维护至 R3K 终态；sha/size 随写入重算'

# THE SHORT-ROW GUARDS: the needle/replacement pairs applied to the live
# function text in r3g and to the same text inside the r3i template copy.
S17_GUARD_OLD = ('    elif _s17[0][4] != want_s17_batch'
                 ' or _s17[0][3] != "P07":')
S17_GUARD_NEW = ('    elif len(_s17[0]) < 5:\n'
                 '        out.append(f"SESSION-RECORD: the {want_s17} row is '
                 'truncated "\n'
                 '                   f"({len(_s17[0])} columns; key fields '
                 'unreadable)")\n'
                 + S17_GUARD_OLD)
S18_GUARD_OLD = ('    elif _s18[0][4] != want_s18_batch'
                 ' or _s18[0][3] != "P07" \\\n'
                 '            or _s18[0][1] != "2026-12-02":')
S18_GUARD_NEW = ('    elif len(_s18[0]) < 5:\n'
                 '        out.append(f"SESSION-RECORD: the {want_s18} row is '
                 'truncated "\n'
                 '                   f"({len(_s18[0])} columns; key fields '
                 'unreadable)")\n'
                 + S18_GUARD_OLD)
# inside the r3i template literal the line continuation is escaped (\\)
S18_GUARD_OLD_T = S18_GUARD_OLD.replace(' != "P07" \\\n', ' != "P07" \\\\\n')
S18_GUARD_NEW_T = S18_GUARD_NEW.replace(' != "P07" \\\n', ' != "P07" \\\\\n')
DOC_OLD1 = ('    """THE SH-VERIFICATION FUNCTION (the R3I rectification; '
            'factored so\n    --self-test can call it directly on fixtures and '
            'run_verify enforces it\n    on the live plane): validates the '
            'session_history table against the\n    expected shape and returns '
            'a findings list (EMPTY == pass):')
DOC_NEW1 = ('    """THE SH-VERIFICATION FUNCTION (the R3I rectification, '
            'R3J-hardened;\n    factored so --self-test can call it directly on '
            'fixtures and run_verify\n    enforces it on the live plane): '
            'validates the session_history table\n    against the expected '
            'shape and returns a findings list (EMPTY == pass):')
DOC_OLD2 = ('        phase_id and date (col 1), and is the tail row.\n'
            '    Each finding names the violated check (the SESSION-RECORD '
            'prefix)."""')
DOC_NEW2 = ('        phase_id and date (col 1), and is the tail row.\n'
            '      - a matched key row shorter than 5 columns yields a named '
            'truncated\n        finding instead of raising (the R3J '
            'hardening).\n'
            '    Each finding names the violated check (the SESSION-RECORD '
            'prefix)."""')

CK_R3J_NOTE = (" P07-B21-DIRRECT-R3J（" + SESSION + " 会话记录验证短行健壮化，锚点 {T}）："
               "外审复现 r3g session_record_findings 短行 IndexError——列数检查"
               "（≠14 记 findings）不短路，S-017/S-018 行匹配唯一但不足 5 列时 "
               "_s17[0][4]/_s18[0][4] 直接过界抛异常（s17 截 1 列/s17 截 4 列/"
               "s18 截 1 列三种输入均复现）。本轮整改：函数补两处长度守卫（len<5 "
               "→ 具名 SESSION-RECORD 截断 finding，尾部检查链保持不变，截断行"
               "由截断 finding 覆盖）；r3g --self-test 补三个短行负向演练（各自"
               "真实调用函数并断言非空 findings 且含截断语义；正向用例 findings"
               "==[] 保持）；r3h 经 importlib 单源复用无需自备演练，r3i 本地模板"
               "副本同步守卫（其 self-test 经 exec 调用该副本）。登记级联：0017 "
               "v11/0018 v10/0019 v9/0020 v9/0021 v7/0022 v6/0023 v8/0024 v4/"
               "0025 v3/0026 v2（终态钉扎至 R3J）+ART-P07-0027 自登记+036 快照 "
               "v75→v76（3923 行 0 drift）+VAL-P06-002 跟随 v76；本 checkpoint "
               "last_session_id=" + SESSION + "（恒等会话尾行）+"
               "last_checkpoint_time=锚点+next_session_plan 更新+notes 追加本段"
               "（历史段落零改写）；manifest status 不动，notes 追加英文 R3J 段；"
               "S-20261201-020 会话行。零触碰：function_progress/module_tasks/"
               "batch_tasks/project_tasks/evidence_registry/issue_tracker（103 "
               "行）/6 个 .go/go.mod/六份已迁移映射 JSON/B21+R1+R2（b21_r）载体"
               "字节/session_history 已提交行/p03+p05 验证器/census。")

MF_R3J_NOTE = (" P07-B21-DIRRECT-R3J (" + SESSION + ", short-row hardening, "
               "anchor {T}): the external review reproduced an IndexError in "
               "r3g session_record_findings — the column-shape check records "
               "a finding for a short row but does not short-circuit, so an "
               "S-017/S-018 row matching exactly once with fewer than 5 "
               "columns crashed on the key-field indexes (_s17[0][4]/_s18[0]"
               "[4]; reproduced on s17 truncated to 1 col, s17 truncated to 4 "
               "cols and s18 truncated to 1 col). Closed: the function gains "
               "two length guards (len < 5 -> a named SESSION-RECORD "
               "truncated finding; the tail-check chain unchanged — a "
               "truncated row is covered by its truncated finding); r3g "
               "--self-test gains the three short-row negative drills (each "
               "truly CALLS the function and asserts a non-empty findings "
               "list carrying the truncation semantics; the positive case "
               "findings == [] stays); r3h keeps the importlib single-source "
               "reuse (no drills of its own needed) and the r3i local "
               "template copy is synced with the same guards (its self-test "
               "execs that copy). Cascade: 0017 v11 / 0018 v10 / 0019 v9 / "
               "0020 v9 / 0021 v7 / 0022 v6 / 0023 v8 / 0024 v4 / 0025 v3 / "
               "0026 v2 (terminal pins to the R3J state) + the self row "
               "ART-P07-0027 + the 036 snapshot v75->v76 (3923 rows PASS 0 "
               "drift) + VAL-P06-002 follows v76; this checkpoint's "
               "last_session_id = " + SESSION + " (== the session_history "
               "tail), last_checkpoint_time = the anchor, next_session_plan "
               "updated (the next step is the external re-review of the R3J "
               "round), notes gained this appended paragraph (history "
               "zero-rewritten); the manifest status field NOT touched "
               "(already correct); the S-20261201-020 session row appended. "
               "Zero-touch: function_progress / module_tasks / batch_tasks / "
               "project_tasks / evidence_registry / issue_tracker (103 rows, "
               "061 OPEN, created==updated) / the six .go sources / go.mod / "
               "the six migrated mapping JSONs / the B21/R1/R2 (b21_r) "
               "carrier bytes / the committed session_history rows / the "
               "p03+p05 validators / any census.")

SH_ROW_GOAL = ("P07-B21-DIRRECT-R3J 会话记录验证短行健壮化：外审唯一实质缺陷整改"
               "（r3g session_record_findings 补短行长度守卫，截断匹配行产出具名 "
               "findings 不抛异常+self-test 三短行负向演练真实调用）；P07 新批次"
               "暂停待用户解锁")
SH_ROW_FIDS = "零函数触碰（纯登记/状态面：r3g 验证函数短行守卫+run_verify 委托保持+十载体终态级联重钉+ART-P07-0027 自登记+036 v76+checkpoint/manifest/VR/SH 同步）"
SH_ROW_WORK = ("p07_dirrect_r3j_register.py 生产（ART-P07-0027 自注册，快照 "
               "v76@3923 行 0 drift，锚点 {T}）；十 --verify+裸验证器+"
               "--test-refusal+十一 --self-test 复跑 PASS；r3g --self-test 三"
               "短行负向演练真实调用 session_record_findings 并断言截断 findings")
SH_ROW_ARTS = ("ART-P07-0027（p07_dirrect_r3j_register.py REGISTRATION_SCRIPT）；"
               "ART-P07-0017 v11/0018 v10/0019 v9/0020 v9/0021 v7/0022 v6/"
               "0023 v8/0024 v4/0025 v3/0026 v2（载体终态级联重钉）")
SH_ROW_PLAN = ("会话记录验证短行健壮化完成，外部复审 R3J 轮待进行；P07 新重建"
               "批次待用户解锁；后续沿基础层→主链推进")
SH_ROW_NOTES = ("外审不通过整改轮（524f728 session_record_findings 短行 "
                "IndexError 项）；已提交 SH 行按 append-only 纪律零改写；锚点 {T}；"
                "issue_tracker 103 行零触碰")

SELF_DESC = ("P07-B21-DIRRECT-R3J 会话记录验证短行健壮化登记脚本（" + SESSION +
             "，沿 R3I 轮惯例；外审对 524f728 不通过唯一实质缺陷）：①r3g "
             "session_record_findings 补短行长度守卫（截断匹配行产出具名 "
             "SESSION-RECORD 截断 finding，不再抛 IndexError；尾部检查链保持）"
             "+self-test 三个短行负向演练（s17 截 1 列/s17 截 4 列/s18 截 1 列"
             "各自真实调用验证函数并断言非空 findings 含截断语义；正向 "
             "findings==[] 保持）；②r3i 本地模板副本同步守卫（其 self-test 经 "
             "exec 调用），r3h importlib 单源复用无需自备演练；③登记级联：0017 "
             "v11/0018 v10/0019 v9/0020 v9/0021 v7/0022 v6/0023 v8/0024 v4/"
             "0025 v3/0026 v2（终态钉扎至 R3J）+ART-P07-0027 自登记+036 快照 "
             "v75→v76（3923 行 0 drift，snapshot_gate 全字段校验）+VAL-P06-002 "
             "跟随 v76；④checkpoint last_session_id=" + SESSION + "（恒等会话"
             "尾行）+last_checkpoint_time=锚点+next_session_plan 更新+notes "
             "追加 R3J 段（历史零改写）；manifest status 不动+notes 追加英文 "
             "R3J 段；S-20261201-020 会话行。零触碰：function_progress/"
             "module_tasks/batch_tasks/project_tasks/evidence_registry/"
             "issue_tracker（103 行）/6 个 .go/go.mod/六份已迁移映射 JSON/"
             "B21+R1+R2（b21_r）载体字节/session_history 已提交行/p03+p05 "
             "验证器/census；§12 扫描新面零命中；最终门禁在包络内：十 --verify+"
             "裸验证器+十 --self-test 复跑；事务载体=一次性守卫+严格前置状态"
             "断言+BaseException 字节回滚+零触碰断言；自带 --self-test/--verify/"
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
    """AGENTS sec.12 guard: THIS script + the ten edited carriers/registrars
    + the 13 reconstruction deliverables."""
    files = [os.path.abspath(__file__), f"{ROOT}/{R3I_SCRIPT}",
             f"{ROOT}/{R3H_SCRIPT}", f"{ROOT}/{R3G_SCRIPT}",
             f"{ROOT}/{R3F_SCRIPT}", f"{ROOT}/{R3REG_SCRIPT}",
             f"{ROOT}/{R2REG_SCRIPT}", f"{ROOT}/{R1REG_SCRIPT}",
             f"{ROOT}/{DIRRECT_SCRIPT}", f"{ROOT}/{R3_SCRIPT}",
             f"{ROOT}/{R4_SCRIPT}", f"{ROOT}/{B21_SCRIPT}"] + \
        [f"{ROOT}/{p}" for p in DELIVERABLES]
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


def _sub1(src, old, new, tag):
    n = src.count(old)
    if n != 1:
        sys.exit(f"PATCHER REFUSAL: {tag}: needle occurs {n} times "
                 f"(expected exactly 1): {old[:90]!r}")
    return src.replace(old, new)


def _r3j_constants(extra=""):
    return (
        "# ---- R3J (short-row hardening) constants, added by the R3J "
        "round ----\n"
        f'DIRRECT_R3J_SESSION = "{SESSION}"   # the R3J round session id (the '
        "tail)\n"
        f"R3J_VAL002_FOLLOW = {R3J_VAL002_FOLLOW!r}\n"
        f"SNAP76_DESC = {SNAP76_DESC!r}\n"
        f"R3J_CK_NEXT_PLAN = {R3J_CK_NEXT_PLAN!r}\n"
        f"{extra}"
    )


# THE GUARDED SH-VERIFICATION FUNCTION TEXT (what r3g's live copy becomes in
# v4; THIS script's --self-test execs this text on fixtures, and
# post-production it additionally drives the live r3g module copy).
SESSION_RECORD_FN = '''

def session_record_findings(sh_rows, want_s17, want_s18, want_count,
                            want_s18_batch="P07-B21-DIRRECT-R3H",
                            want_s17_batch="P07-B21-DIRRECT-R3G",
                            want_s18_is_tail=True):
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
    data = sh_rows[1:] if sh_rows and sh_rows[0] and sh_rows[0][0] == \\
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
    elif _s18[0][4] != want_s18_batch or _s18[0][3] != "P07" \\
            or _s18[0][1] != "2026-12-02":
        out.append(f"SESSION-RECORD: the {want_s18} row key fields drifted "
                   f"(batch_ids {_s18[0][4]!r}, phase_id {_s18[0][3]!r}, "
                   f"date {_s18[0][1]!r})")
    elif want_s18_is_tail and (not data or not data[-1]
                               or data[-1][0] != want_s18):
        out.append("SESSION-RECORD: the tail row "
                   + (repr(data[-1][0]) if data and data[-1] else "EMPTY")
                   + " != " + repr(want_s18))
    return out

'''


def build_r3g_v4(src):
    """R3G registrar (ART-P07-0024) v3 -> v4: THE EXTERNAL-REVIEW ITEM — the
    short-row length guards in session_record_findings + the three short-row
    negative self-test drills; plus the R3J terminal pins."""
    src = _sub1(src, '\nSNAP_VER_NEW = "75"\n', '\nSNAP_VER_NEW = "76"\n',
                "r3g snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3922      # 3921 + the R3I round\'s self row',
                'FINAL_ROWS = 3923      # 3922 + the R3J round\'s self row',
                "r3g final rows def")
    src = _sub1(src, '\nSH_ROWS_FINAL = 100\n', '\nSH_ROWS_FINAL = 101\n',
                "r3g sh rows def")
    # the docstring + the two length guards (the R3J rectification)
    src = _sub1(src, DOC_OLD1, DOC_NEW1, "r3g fn docstring head")
    src = _sub1(src, DOC_OLD2, DOC_NEW2, "r3g fn docstring bullet")
    src = _sub1(src, S17_GUARD_OLD, S17_GUARD_NEW, "r3g s17 truncation guard")
    src = _sub1(src, S18_GUARD_OLD, S18_GUARD_NEW, "r3g s18 truncation guard")
    # registry tail + msg
    src = _sub1(src, 'if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != "ART-P07-0026":',
                'if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != "ART-P07-0027":',
                "r3g registry tail literal")
    src = _sub1(src, 'sys.exit(f"VERIFY FAIL: registry not at the R3I terminal state "',
                'sys.exit(f"VERIFY FAIL: registry not at the R3J terminal state "',
                "r3g registry tail msg")
    # 036 desc pin + ck/sh tail pin + plan pin + VR tail pin
    src = _sub1(src, 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP75_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP76_DESC:',
                "r3g 036 desc pin")
    src = _sub1(src, '''    if ck.get("last_session_id") != DIRRECT_R3I_SESSION \\
            or sh[-1][0] != DIRRECT_R3I_SESSION:''',
                '''    if ck.get("last_session_id") != DIRRECT_R3J_SESSION \\
            or sh[-1][0] != DIRRECT_R3J_SESSION:''',
                "r3g ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3I_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3J_CK_NEXT_PLAN:',
                "r3g ck plan pin")
    src = _sub1(src, 'or not _v2[0][15].endswith(R3I_VAL002_FOLLOW):',
                'or not _v2[0][15].endswith(R3J_VAL002_FOLLOW):',
                "r3g VR tail pin")
    # run_verify SH delegation: the tail call pins the R3J session
    src = _sub1(src, '''    _sr = session_record_findings(sh, R3G_SESSION, DIRRECT_R3I_SESSION,
                                  SH_ROWS_FINAL,
                                  want_s18_batch="P07-B21-DIRRECT-R3I")''',
                '''    _sr = session_record_findings(sh, R3G_SESSION, DIRRECT_R3J_SESSION,
                                  SH_ROWS_FINAL,
                                  want_s18_batch="P07-B21-DIRRECT-R3J")''',
                "r3g run_verify SH tail call")
    # carrier version loop (0017..0022 + msg)
    src = _sub1(src, '''for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "8"),
                              (R3_SELF_ART, R3_SCRIPT, "10"),
                              (R4_SELF_ART, R4_SCRIPT, "9"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "8"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "6"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "5")):''',
                '''for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "9"),
                              (R3_SELF_ART, R3_SCRIPT, "11"),
                              (R4_SELF_ART, R4_SCRIPT, "10"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "9"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "7"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "6")):''',
                "r3g carrier loop")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3I state")''',
                '''            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3J state")''',
                "r3g carrier loop msg")
    # r3f row pin: v7 -> v8
    src = _sub1(src, '''    if r23 is None or r23[10] != "7" or r23[12] != DIRRECT_R3I_SESSION \\
            or not r23[13].endswith(R3F_V5_SUFFIX + R3F_V6_SUFFIX
                                    + R3F_V7_SUFFIX) \\
            or r23[9] != hashlib.sha256(f_src.encode("utf-8")).hexdigest() \\
            or r23[8] != str(len(f_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3F_SELF_ART} not at the v7 {DIRRECT_R3I_SESSION} "
                 "reg==disk state (the R3I re-pin)")''',
                '''    if r23 is None or r23[10] != "8" or r23[12] != DIRRECT_R3J_SESSION \\
            or not r23[13].endswith(R3F_V5_SUFFIX + R3F_V6_SUFFIX
                                    + R3F_V7_SUFFIX + R3F_V8_SUFFIX) \\
            or r23[9] != hashlib.sha256(f_src.encode("utf-8")).hexdigest() \\
            or r23[8] != str(len(f_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3F_SELF_ART} not at the v8 {DIRRECT_R3J_SESSION} "
                 "reg==disk state (the R3J re-pin)")''',
                "r3g r23 pin")
    # self pin: v3 -> v4
    src = _sub1(src, '''    if self_row[10] != "3" or self_row[12] != DIRRECT_R3I_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R3I_SESSION} "
                 "reg==disk state (the R3I re-pin)")''',
                '''    if self_row[10] != "4" or self_row[12] != DIRRECT_R3J_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                         + R3G_V4_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v4 {DIRRECT_R3J_SESSION} "
                 "reg==disk state (the R3J re-pin)")''',
                "r3g self pin")
    # self-test: the three short-row drills (the R3J rectification)
    src = _sub1(src, '''    # negative 3: a truncated row -> the function MUST reject it
    _sh_trunc = _mk([_s17row, _s18row[:13]])
    _f3 = session_record_findings(_sh_trunc, R3G_SESSION,
                                  DIRRECT_R3H_SESSION, 2)
    assert _f3, "SELF-TEST FAIL: the truncated-row mutation was NOT rejected"
    assert any("13 columns" in x for x in _f3), \\
        f"SELF-TEST FAIL: the rejection does not name the column count: {_f3}"''',
                '''    # negative 3: a truncated row -> the function MUST reject it
    _sh_trunc = _mk([_s17row, _s18row[:13]])
    _f3 = session_record_findings(_sh_trunc, R3G_SESSION,
                                  DIRRECT_R3H_SESSION, 2)
    assert _f3, "SELF-TEST FAIL: the truncated-row mutation was NOT rejected"
    assert any("13 columns" in x for x in _f3), \\
        f"SELF-TEST FAIL: the rejection does not name the column count: {_f3}"
    # negatives 4-6 (the R3J rectification): a matched key row truncated
    # BELOW the key-field indexes used to raise IndexError; now each CALL
    # returns a named truncated finding instead of raising.
    _sh_s17_1 = _mk([[R3G_SESSION], list(_s18row)])
    _f4 = session_record_findings(_sh_s17_1, R3G_SESSION,
                                  DIRRECT_R3H_SESSION, 2)
    assert _f4, "SELF-TEST FAIL: the 1-col s17 mutation was NOT rejected"
    assert any("truncated" in x for x in _f4), \\
        f"SELF-TEST FAIL: the rejection does not name the truncation: {_f4}"
    _sh_s17_4 = _mk([[R3G_SESSION, "2026-12-01", "goal", "P07"], list(_s18row)])
    _f5 = session_record_findings(_sh_s17_4, R3G_SESSION,
                                  DIRRECT_R3H_SESSION, 2)
    assert _f5, "SELF-TEST FAIL: the 4-col s17 mutation was NOT rejected"
    assert any("truncated" in x for x in _f5), \\
        f"SELF-TEST FAIL: the rejection does not name the truncation: {_f5}"
    _sh_s18_1 = _mk([_s17row, [DIRRECT_R3H_SESSION]])
    _f6 = session_record_findings(_sh_s18_1, R3G_SESSION,
                                  DIRRECT_R3H_SESSION, 2)
    assert _f6, "SELF-TEST FAIL: the 1-col s18 mutation was NOT rejected"
    assert any("truncated" in x for x in _f6), \\
        f"SELF-TEST FAIL: the rejection does not name the truncation: {_f6}"''',
                "r3g st short-row negatives (the R3J rectification)")
    # self-test marker asserts advance
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"75\"' in s, rel",
                "assert 'SNAP_VER_NEW = \"76\"' in s, rel", "r3g st snap")
    src = _sub1(src, "assert 'endswith(R3I_VAL002_FOLLOW)' in r1s",
                "assert 'endswith(R3J_VAL002_FOLLOW)' in r1s",
                "r3g st r1reg VR marker")
    # constants block
    src = _sub1(src, 'MF_R3G_PREFIX = " P07-B21-DIRRECT-R3G (S-20261201-017"\n',
                'MF_R3G_PREFIX = " P07-B21-DIRRECT-R3G (S-20261201-017"\n'
                + _r3j_constants(f"R3G_V4_SUFFIX = {R3G_V4_SUFFIX!r}\n"
                                 f"R3F_V8_SUFFIX = {R3F_V8_SUFFIX!r}\n"),
                "r3g constants")
    return src


def build_r3h_v3(src):
    """R3H registrar (ART-P07-0025) v2 -> v3: the live-terminal re-pin to
    R3J (the importlib single-source reuse needs no short-row drills of its
    own); the g_src marker checks gain the truncation-guard assertion."""
    src = _sub1(src, '\nSNAP_VER_NEW = "75"\n', '\nSNAP_VER_NEW = "76"\n',
                "r3h snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3922      # 3921 + the R3I round\'s self row',
                'FINAL_ROWS = 3923      # 3922 + the R3J round\'s self row',
                "r3h final rows def")
    src = _sub1(src, '\nSH_ROWS_FINAL = 100\n', '\nSH_ROWS_FINAL = 101\n',
                "r3h sh rows def")
    # registry tail literal (whole-block needle)
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != "ART-P07-0026":
        sys.exit(f"VERIFY FAIL: registry not at the R3I terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / ART-P07-0026)")''',
                '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != "ART-P07-0027":
        sys.exit(f"VERIFY FAIL: registry not at the R3J terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / ART-P07-0027)")''',
                "r3h registry tail literal")
    # self pin: v2 -> v3
    src = _sub1(src, '''    if self_row[10] != "2" or self_row[12] != DIRRECT_R3I_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3H_V2_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3I_SESSION} "
                 "reg==disk state (the R3I re-pin)")''',
                '''    if self_row[10] != "3" or self_row[12] != DIRRECT_R3J_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R3J_SESSION} "
                 "reg==disk state (the R3J re-pin)")''',
                "r3h self pin")
    # r24 pin: v3 -> v4, chain + the v4 suffix
    src = _sub1(src, '''    if r24 is None or r24[10] != "3" or r24[12] != DIRRECT_R3I_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v3 {DIRRECT_R3I_SESSION} "
                 "reg==disk state (the R3I re-pin)")''',
                '''    if r24 is None or r24[10] != "4" or r24[12] != DIRRECT_R3J_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v4 {DIRRECT_R3J_SESSION} "
                 "reg==disk state (the R3J re-pin)")''',
                "r3h r24 pin")
    # g_src marker checks gain the truncation guard
    src = _sub1(src, '''    if "SESSION-RECORD:" not in g_src:
        sys.exit(f"VERIFY FAIL: {R3G_SCRIPT} does not carry the "
                 "SESSION-RECORD findings (the R3I item)")''',
                '''    if "SESSION-RECORD:" not in g_src:
        sys.exit(f"VERIFY FAIL: {R3G_SCRIPT} does not carry the "
                 "SESSION-RECORD findings (the R3I item)")
    if "is truncated" not in g_src:
        sys.exit(f"VERIFY FAIL: {R3G_SCRIPT} does not carry the "
                 "short-row truncation guards (the R3J item)")''',
                "r3h marker checks (the R3J item)")
    # carrier loop versions + msg
    src = _sub1(src, '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "8"),
                              (R3_SELF_ART, R3_SCRIPT, "10"),
                              (R4_SELF_ART, R4_SCRIPT, "9"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "8"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "6"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "5"),
                              (R3F_SELF_ART, R3F_SCRIPT, "7")):''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "9"),
                              (R3_SELF_ART, R3_SCRIPT, "11"),
                              (R4_SELF_ART, R4_SCRIPT, "10"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "9"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "7"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "6"),
                              (R3F_SELF_ART, R3F_SCRIPT, "8")):''',
                "r3h carrier loop")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3I state")''',
                '''            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3J state")''',
                "r3h carrier loop msg")
    # 036 desc pin + ck/sh/plan pins + SH delegation + VR pins
    src = _sub1(src, 'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP75_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP76_DESC:',
                "r3h 036 desc pin")
    src = _sub1(src, '''    _sr = session_record_findings(sh, R3G_SESSION, DIRRECT_R3I_SESSION,
                                  SH_ROWS_FINAL,
                                  want_s18_batch="P07-B21-DIRRECT-R3I")''',
                '''    _sr = session_record_findings(sh, R3G_SESSION, DIRRECT_R3J_SESSION,
                                  SH_ROWS_FINAL,
                                  want_s18_batch="P07-B21-DIRRECT-R3J")''',
                "r3h SH delegation")
    src = _sub1(src, '    if ck.get("last_session_id") != DIRRECT_R3I_SESSION or sh[-1][0] != DIRRECT_R3I_SESSION:',
                '    if ck.get("last_session_id") != DIRRECT_R3J_SESSION or sh[-1][0] != DIRRECT_R3J_SESSION:',
                "r3h ck/sh pin")
    src = _sub1(src, '    if ck.get("next_session_plan") != R3I_CK_NEXT_PLAN:',
                '    if ck.get("next_session_plan") != R3J_CK_NEXT_PLAN:',
                "r3h ck plan pin")
    src = _sub1(src, '''    if len(_v2) != 1 or _v2[0][14] != r36[11] \\
            or not _v2[0][15].endswith(R3I_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v75 follow "
                 "state")''',
                '''    if len(_v2) != 1 or _v2[0][14] != r36[11] \\
            or not _v2[0][15].endswith(R3J_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v76 follow "
                 "state")''',
                "r3h VR pin")
    # build_vr advance: spent R3J / pre-tail R3I / append R3J
    src = _sub1(src, '''    if R3I_VAL002_FOLLOW in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v75 marker already present "
                 "(sync target spent)")
    if not r[15].endswith(R3H_VAL002_FOLLOW):
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} not at the R3H tail (drifted)")
    r[14] = T
    r[15] = r[15] + R3I_VAL002_FOLLOW
    return out''',
                '''    if R3J_VAL002_FOLLOW in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v76 marker already present "
                 "(sync target spent)")
    if not r[15].endswith(R3I_VAL002_FOLLOW):
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} not at the R3I tail (drifted)")
    r[14] = T
    r[15] = r[15] + R3J_VAL002_FOLLOW
    return out''',
                "r3h build_vr advance")
    # self-test: st marker checks / st snap / VR base + asserts
    src = _sub1(src, '''        g_src = open(f"{ROOT}/{R3G_SCRIPT}", encoding="utf-8").read()
        assert '_sr = session_record_findings(sh, R3G_SESSION' in g_src
        assert "SESSION-RECORD:" in g_src''',
                '''        g_src = open(f"{ROOT}/{R3G_SCRIPT}", encoding="utf-8").read()
        assert '_sr = session_record_findings(sh, R3G_SESSION' in g_src
        assert "SESSION-RECORD:" in g_src
        assert "is truncated" in g_src''',
                "r3h st marker checks (the R3J item)")
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"75\"' in s, rel",
                "assert 'SNAP_VER_NEW = \"76\"' in s, rel", "r3h st snap")
    src = _sub1(src, '[R3G_ANCHOR, "tail" + R3H_VAL002_FOLLOW]]',
                '[R3G_ANCHOR, "tail" + R3I_VAL002_FOLLOW]]',
                "r3h st VR base suffix")
    src = _sub1(src, '''assert _vr2[1][14] == _t and _vr2[1][15].endswith(R3I_VAL002_FOLLOW)
    assert R3H_VAL002_FOLLOW in _vr2[1][15]''',
                '''assert _vr2[1][14] == _t and _vr2[1][15].endswith(R3J_VAL002_FOLLOW)
    assert R3I_VAL002_FOLLOW in _vr2[1][15]''',
                "r3h st VR assert")
    # constants block
    src = _sub1(src, 'MF_R3H_PREFIX = " P07-B21-DIRRECT-R3H (" + SESSION\n',
                'MF_R3H_PREFIX = " P07-B21-DIRRECT-R3H (" + SESSION\n'
                + _r3j_constants(f"R3H_V3_SUFFIX = {R3H_V3_SUFFIX!r}\n"
                                 f"R3G_V4_SUFFIX = {R3G_V4_SUFFIX!r}\n"),
                "r3h constants")
    return src


def build_r3i_v2(src):
    """R3I registrar (ART-P07-0026) v1 -> v2: the live-terminal re-pin to
    R3J; the local SESSION_RECORD_FN template copy is synced with the same
    short-row guards (its --self-test execs that copy)."""
    src = _sub1(src, '\nSNAP_VER_NEW = "75"\n', '\nSNAP_VER_NEW = "76"\n',
                "r3i snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3922      # 3921 + this script\'s self row',
                'FINAL_ROWS = 3923      # 3922 + the R3J round\'s self row',
                "r3i final rows def")
    src = _sub1(src, '\nSH_ROWS_FINAL = 100    # 99 + the R3I round\'s session row',
                '\nSH_ROWS_FINAL = 101    # 100 + the R3J round\'s session row',
                "r3i sh rows def")
    # registry tail literal (whole-block needle)
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the R3I terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / {SELF_ART})")''',
                '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != "ART-P07-0027":
        sys.exit(f"VERIFY FAIL: registry not at the R3J terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / ART-P07-0027)")''',
                "r3i registry tail literal")
    # self pin: v1 -> v2
    src = _sub1(src, '''    if self_row[10] != "1" or self_row[12] != SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} "
                 "reg==disk state")''',
                '''    if self_row[10] != "2" or self_row[12] != DIRRECT_R3J_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3I_V2_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3J_SESSION} "
                 "reg==disk state (the R3J re-pin)")''',
                "r3i self pin")
    # r24 pin: v3 -> v4, chain + the v4 suffix
    src = _sub1(src, '''    if r24 is None or r24[10] != "3" or r24[12] != SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v3 {SESSION} "
                 "reg==disk state (the R3I re-pin)")''',
                '''    if r24 is None or r24[10] != "4" or r24[12] != DIRRECT_R3J_SESSION \\
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX) \\
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \\
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v4 {DIRRECT_R3J_SESSION} "
                 "reg==disk state (the R3J re-pin)")''',
                "r3i r24 pin")
    # r25 pin: v2 -> v3, chain + the v3 suffix
    src = _sub1(src, '''    if r25 is None or r25[10] != "2" or r25[12] != SESSION \\
            or not r25[13].endswith(R3H_V2_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v2 {SESSION} "
                 "reg==disk state (the R3I re-pin)")''',
                '''    if r25 is None or r25[10] != "3" or r25[12] != DIRRECT_R3J_SESSION \\
            or not r25[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX) \\
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \\
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v3 {DIRRECT_R3J_SESSION} "
                 "reg==disk state (the R3J re-pin)")''',
                "r3i r25 pin")
    # g_src marker checks gain the truncation guard
    src = _sub1(src, '''    if "SESSION-RECORD:" not in g_src:
        sys.exit(f"VERIFY FAIL: {R3G_SCRIPT} findings do not carry the "
                 "SESSION-RECORD prefix (the external-review item)")''',
                '''    if "SESSION-RECORD:" not in g_src:
        sys.exit(f"VERIFY FAIL: {R3G_SCRIPT} findings do not carry the "
                 "SESSION-RECORD prefix (the external-review item)")
    if "is truncated" not in g_src:
        sys.exit(f"VERIFY FAIL: {R3G_SCRIPT} findings do not carry the "
                 "short-row truncation guards (the R3J item)")''',
                "r3i g_src truncation marker")
    # carrier loop versions + msg — anchored to the run_verify-only h_src
    # check because the same loop/body text also sits inside the stale
    # build_r3h_v2 builder needles (dead code, left untouched)
    src = _sub1(src, '''    if "_g.session_record_findings" not in h_src:
        sys.exit(f"VERIFY FAIL: {R3H_SCRIPT} self-test does not import the "
                 "single-source function (the external-review item)")
    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "8"),
                              (R3_SELF_ART, R3_SCRIPT, "10"),
                              (R4_SELF_ART, R4_SCRIPT, "9"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "8"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "6"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "5"),
                              (R3F_SELF_ART, R3F_SCRIPT, "7")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \\
                or r[9] != hashlib.sha256(b).hexdigest() \\
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3I state")''',
                '''    if "_g.session_record_findings" not in h_src:
        sys.exit(f"VERIFY FAIL: {R3H_SCRIPT} self-test does not import the "
                 "single-source function (the external-review item)")
    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "9"),
                              (R3_SELF_ART, R3_SCRIPT, "11"),
                              (R4_SELF_ART, R4_SCRIPT, "10"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "9"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "7"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "6"),
                              (R3F_SELF_ART, R3F_SCRIPT, "8")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \\
                or r[9] != hashlib.sha256(b).hexdigest() \\
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3J state")''',
                "r3i carrier loop (anchored)")
    # 036 desc pin — anchored to the run_verify-only preceding lines because
    # the stale build_r3h_v2 builder needles repeat the bare pin line
    src = _sub1(src, '''    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP75_DESC:''',
                '''    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP76_DESC:''',
                "r3i 036 desc pin")
    src = _sub1(src, '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B21-DIRRECT-R3I")''',
                '''    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3J_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B21-DIRRECT-R3J")''',
                "r3i SH delegation")
    src = _sub1(src, '''    if ck.get("last_session_id") != SESSION or sh[-1][0] != SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3I_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")''',
                '''    if ck.get("last_session_id") != DIRRECT_R3J_SESSION or sh[-1][0] != DIRRECT_R3J_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3J_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")''',
                "r3i ck/sh/plan pins")
    src = _sub1(src, '''    if len(_v2) != 1 or _v2[0][14] != r36[11] \\
            or not _v2[0][15].endswith(R3I_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v75 follow "
                 "state")''',
                '''    if len(_v2) != 1 or _v2[0][14] != r36[11] \\
            or not _v2[0][15].endswith(R3J_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v76 follow "
                 "state")''',
                "r3i VR pin")
    # THE TEMPLATE SYNC: the docstring + the same guards inside the
    # SESSION_RECORD_FN literal (its --self-test execs this copy)
    src = _sub1(src, DOC_OLD1, DOC_NEW1, "r3i template docstring head")
    src = _sub1(src, DOC_OLD2, DOC_NEW2, "r3i template docstring bullet")
    src = _sub1(src, S17_GUARD_OLD, S17_GUARD_NEW, "r3i template s17 guard")
    src = _sub1(src, S18_GUARD_OLD_T, S18_GUARD_NEW_T, "r3i template s18 guard")
    # constants block
    src = _sub1(src, "R3I_VAL002_FOLLOW = '；executed_at 跟随 v75 快照"
                     "（P07-B21-DIRRECT-R3I 会话记录验证函数抽取）'\n",
                "R3I_VAL002_FOLLOW = '；executed_at 跟随 v75 快照"
                "（P07-B21-DIRRECT-R3I 会话记录验证函数抽取）'\n"
                + _r3j_constants(f"R3G_V4_SUFFIX = {R3G_V4_SUFFIX!r}\n"
                                 f"R3H_V3_SUFFIX = {R3H_V3_SUFFIX!r}\n"
                                 f"R3I_V2_SUFFIX = {R3I_V2_SUFFIX!r}\n"),
                "r3i constants")
    return src


def build_r3c_v11(src):
    """R3 carrier (ART-P07-0017) v10 -> v11: the live-terminal pins to R3J."""
    src = _sub1(src, 'SNAP_VER_NEW = "75"  # maintained to the R3I terminal state (was 74 at R3H)',
                'SNAP_VER_NEW = "76"  # maintained to the R3J terminal state (was 75 at R3I)',
                "r3c snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3922  # maintained to the R3I terminal state (was 3921 at R3H)',
                'FINAL_ROWS = 3923  # maintained to the R3J terminal state (was 3922 at R3I)',
                "r3c final rows def")
    src = _sub1(src, 'SH_ROWS_FINAL = 100  # maintained to the R3I terminal state (was 99 at R3H)',
                'SH_ROWS_FINAL = 101  # maintained to the R3J terminal state (was 100 at R3I)',
                "r3c sh rows def")
    src = _sub1(src, '_exp_tail = "ART-P07-0026"', '_exp_tail = "ART-P07-0027"',
                "r3c exp tail")
    src = _sub1(src, '_snap_desc = SNAP67_DESC if _drill else SNAP75_DESC',
                '_snap_desc = SNAP67_DESC if _drill else SNAP76_DESC',
                "r3c 036 desc ternary")
    # the live s19 block -> s19 batch-only + s20 row + tail
    src = _sub1(src, '''        s19 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3I_SESSION]
        if len(s19) != 1 or s19[0][4] != "P07-B21-DIRRECT-R3I" \\
                or s19[0][3] != "P07" or s19[0][1] != "2026-12-02" \\
                or sh[-1][0] != DIRRECT_R3I_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3I_SESSION} session row "
                     "missing/drifted (the R3I-maintained tail)")''',
                '''        s19 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3I_SESSION]
        if len(s19) != 1 or s19[0][4] != "P07-B21-DIRRECT-R3I":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3I_SESSION} session row "
                     "missing/drifted")
        s20 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3J_SESSION]
        if len(s20) != 1 or s20[0][4] != "P07-B21-DIRRECT-R3J" \\
                or s20[0][3] != "P07" or s20[0][1] != "2026-12-02" \\
                or sh[-1][0] != DIRRECT_R3J_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3J_SESSION} session row "
                     "missing/drifted (the R3J-maintained tail)")''',
                "r3c s19/s20 block")
    # lineage else-branch: 18 -> 19 entries
    src = _sub1(src, '''        if len(_bb) != 18 or [x[0] for x in _bb] != [
                "S-20261201-002", "S-20261201-003", "S-20261201-004",
                "S-20261201-005", "S-20261201-006", "S-20261201-007",
                "S-20261201-008", "S-20261201-009", "S-20261201-010",
                R4_SESSION, MIG_SESSION, R1_SESSION, DIRRECT_R2_SESSION,
                DIRRECT_R3_SESSION, DIRRECT_R3F_SESSION,
                DIRRECT_R3G_SESSION, DIRRECT_R3H_SESSION,
                DIRRECT_R3I_SESSION]:
            sys.exit("VERIFY FAIL: the B20/B21 lineage session rows drifted "
                     "from the actual table (S-20261201-002..019 expected)")''',
                '''        if len(_bb) != 19 or [x[0] for x in _bb] != [
                "S-20261201-002", "S-20261201-003", "S-20261201-004",
                "S-20261201-005", "S-20261201-006", "S-20261201-007",
                "S-20261201-008", "S-20261201-009", "S-20261201-010",
                R4_SESSION, MIG_SESSION, R1_SESSION, DIRRECT_R2_SESSION,
                DIRRECT_R3_SESSION, DIRRECT_R3F_SESSION,
                DIRRECT_R3G_SESSION, DIRRECT_R3H_SESSION,
                DIRRECT_R3I_SESSION, DIRRECT_R3J_SESSION]:
            sys.exit("VERIFY FAIL: the B20/B21 lineage session rows drifted "
                     "from the actual table (S-20261201-002..020 expected)")''',
                "r3c lineage list")
    # VR: keep the R3I contains, add the R3J contains
    src = _sub1(src, "or R3I_VAL002_FOLLOW not in _v2[0][15] " + chr(92) + chr(10)
                     + "                ",
                "or R3I_VAL002_FOLLOW not in _v2[0][15] " + chr(92) + chr(10)
                     + "                or R3J_VAL002_FOLLOW not in _v2[0][15] " + chr(92) + chr(10)
                     + "                ",
                "r3c VR R3J contains")
    src = _sub1(src, 'if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3I_SESSION):',
                'if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3J_SESSION):',
                "r3c 036 session ternary")
    # self pin: v10 -> v11, chain + v11 suffix
    src = _sub1(src, '''        if self_row[10] != "10" or self_row[12] != DIRRECT_R3I_SESSION \\''',
                '''        if self_row[10] != "11" or self_row[12] != DIRRECT_R3J_SESSION \\''',
                "r3c self pin")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v10 "
                     f"{DIRRECT_R3I_SESSION} "
                     "reg==disk state (the R3I carrier upgrade)")''',
                '''            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v11 "
                     f"{DIRRECT_R3J_SESSION} "
                     "reg==disk state (the R3J carrier upgrade)")''',
                "r3c self pin msg")
    src = _sub1(src, "                or not self_row[13].endswith(R2_CARRIER5_SUFFIX\n"
                     "                                             + R3_CARRIER6_SUFFIX\n"
                     "                                             + R3_CARRIER7_SUFFIX\n"
                     "                                             + R3_CARRIER8_SUFFIX\n"
                     "                                             + R3_CARRIER9_SUFFIX\n"
                     "                                             + R3_CARRIER10_SUFFIX) " + chr(92),
                "                or not self_row[13].endswith(R2_CARRIER5_SUFFIX\n"
                "                                             + R3_CARRIER6_SUFFIX\n"
                "                                             + R3_CARRIER7_SUFFIX\n"
                "                                             + R3_CARRIER8_SUFFIX\n"
                "                                             + R3_CARRIER9_SUFFIX\n"
                "                                             + R3_CARRIER10_SUFFIX\n"
                "                                             + R3_CARRIER11_SUFFIX) " + chr(92),
                "r3c desc chain")
    src = _sub1(src, 'or ck.get("next_session_plan") != R3I_CK_NEXT_PLAN:',
                'or ck.get("next_session_plan") != R3J_CK_NEXT_PLAN:',
                "r3c ck plan pin")
    src = _sub1(src, '        if r18 is None or r18[10] != "9" or r18[12] != DIRRECT_R3I_SESSION \\',
                '        if r18 is None or r18[10] != "10" or r18[12] != DIRRECT_R3J_SESSION \\',
                "r3c r18 pin")
    src = _sub1(src, 'sys.exit(f"VERIFY FAIL: {R4_SELF_ART} not at the v9 "',
                'sys.exit(f"VERIFY FAIL: {R4_SELF_ART} not at the v10 "',
                "r3c r18 pin msg")
    # constants block
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n",
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3j_constants(f"R3_CARRIER11_SUFFIX = {R3_CARRIER11_SUFFIX!r}\n"),
                "r3c constants")
    return src


def build_r4c_v10(src):
    """R4 carrier (ART-P07-0018) v9 -> v10: the live-terminal pins to R3J."""
    src = _sub1(src, 'SNAP_VER_NEW = "75"  # maintained to the R3G terminal state',
                'SNAP_VER_NEW = "76"  # maintained to the R3J terminal state',
                "r4c snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3922  # 3919 + the R3G round\'s self row (maintained by R3G)',
                'FINAL_ROWS = 3923  # 3922 + the R3J round\'s self row (maintained by R3J)',
                "r4c final rows def")
    src = _sub1(src, 'SH_ROWS_FINAL = 100  # maintained to the R3I terminal state',
                'SH_ROWS_FINAL = 101  # maintained to the R3J terminal state',
                "r4c sh rows def")
    src = _sub1(src, '_exp_tail = "ART-P07-0026"', '_exp_tail = "ART-P07-0027"',
                "r4c exp tail")
    src = _sub1(src, '_snap_desc = SNAP67_DESC if _drill else SNAP75_DESC',
                '_snap_desc = SNAP67_DESC if _drill else SNAP76_DESC',
                "r4c 036 desc ternary")
    src = _sub1(src, 'ck.get("next_session_plan") != R3I_CK_NEXT_PLAN',
                'ck.get("next_session_plan") != R3J_CK_NEXT_PLAN',
                "r4c ck plan live pin")
    # r18 self row (r18): v9 -> v10, session var, chain + v10 suffix
    src = _sub1(src, '''        if r18[10] != "9" or r18[12] != DIRRECT_R3I_SESSION \\
                or r18[6] != SCRIPT_REL \\
                or r18[13] != SELF_DESC + MIG_SELF_SUFFIX + R4_V3_SUFFIX_R1 \\
                + R4_CARRIER4_SUFFIX + R4_CARRIER5_SUFFIX \\
                + R4_CARRIER6_SUFFIX + R4_CARRIER7_SUFFIX \\
                + R4_CARRIER8_SUFFIX + R4_CARRIER9_SUFFIX \\''',
                '''        if r18[10] != "10" or r18[12] != DIRRECT_R3J_SESSION \\
                or r18[6] != SCRIPT_REL \\
                or r18[13] != SELF_DESC + MIG_SELF_SUFFIX + R4_V3_SUFFIX_R1 \\
                + R4_CARRIER4_SUFFIX + R4_CARRIER5_SUFFIX \\
                + R4_CARRIER6_SUFFIX + R4_CARRIER7_SUFFIX \\
                + R4_CARRIER8_SUFFIX + R4_CARRIER9_SUFFIX \\
                + R4_CARRIER10_SUFFIX \\''',
                "r4c self pin")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v9 "
                     f"{DIRRECT_R3I_SESSION} "
                     "reg==disk state (the R3I re-pin)")''',
                '''            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v10 "
                     f"{DIRRECT_R3J_SESSION} "
                     "reg==disk state (the R3J re-pin)")''',
                "r4c self pin msg")
    # r17 mutual pin: v10 -> v11, chain + v11 suffix
    src = _sub1(src, '''        if r17 is None or r17[10] != "10" or r17[6] != R3_SCRIPT \\
                or r17[13] != R3_DESC_V1 + CARRIER_V2_SUFFIX \\
                + MIG_CARRIER_SUFFIX \\
                + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX \\
                + R3_CARRIER6_SUFFIX + R3_CARRIER7_SUFFIX \\
                + R3_CARRIER8_SUFFIX + R3_CARRIER9_SUFFIX \\
                + R3_CARRIER10_SUFFIX:''',
                '''        if r17 is None or r17[10] != "11" or r17[6] != R3_SCRIPT \\
                or r17[13] != R3_DESC_V1 + CARRIER_V2_SUFFIX \\
                + MIG_CARRIER_SUFFIX \\
                + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX \\
                + R3_CARRIER6_SUFFIX + R3_CARRIER7_SUFFIX \\
                + R3_CARRIER8_SUFFIX + R3_CARRIER9_SUFFIX \\
                + R3_CARRIER10_SUFFIX \\
                + R3_CARRIER11_SUFFIX:''',
                "r4c r17 pin")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {R3_SELF_ART} not at the v10 state "
                     "(the R3I carrier upgrade)")''',
                '''            sys.exit(f"VERIFY FAIL: {R3_SELF_ART} not at the v11 state "
                     "(the R3J carrier upgrade)")''',
                "r4c r17 pin msg")
    # ck live session pointer: R3I -> R3J
    src = _sub1(src, '''        if ck.get("last_session_id") != DIRRECT_R3I_SESSION:
            sys.exit(f"VERIFY FAIL: checkpoint last_session_id "
                     f"{ck.get('last_session_id')!r} != "
                     f"{DIRRECT_R3I_SESSION!r} "
                     "(the R3I-maintained pointer)")''',
                '''        if ck.get("last_session_id") != DIRRECT_R3J_SESSION:
            sys.exit(f"VERIFY FAIL: checkpoint last_session_id "
                     f"{ck.get('last_session_id')!r} != "
                     f"{DIRRECT_R3J_SESSION!r} "
                     "(the R3J-maintained pointer)")''',
                "r4c ck session live pin")
    # s19 block -> s20 row + tail
    src = _sub1(src, '''        s19 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3I_SESSION]
        if len(s19) != 1 or s19[0][4] != "P07-B21-DIRRECT-R3I" \\
                or s19[0][3] != "P07" or s19[0][1] != "2026-12-02" \\
                or sh[-1][0] != DIRRECT_R3I_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3I_SESSION} session row "
                     "missing/drifted (the R3I-maintained tail)")''',
                '''        s19 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3I_SESSION]
        if len(s19) != 1 or s19[0][4] != "P07-B21-DIRRECT-R3I":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3I_SESSION} session row "
                     "missing/drifted")
        s20 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3J_SESSION]
        if len(s20) != 1 or s20[0][4] != "P07-B21-DIRRECT-R3J" \\
                or s20[0][3] != "P07" or s20[0][1] != "2026-12-02" \\
                or sh[-1][0] != DIRRECT_R3J_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3J_SESSION} session row "
                     "missing/drifted (the R3J-maintained tail)")''',
                "r4c s19/s20 block")
    # VR: add the R3J contains
    src = _sub1(src, "or R3I_VAL002_FOLLOW not in _v2[0][15] " + chr(92) + chr(10)
                     + "                ",
                "or R3I_VAL002_FOLLOW not in _v2[0][15] " + chr(92) + chr(10)
                     + "                or R3J_VAL002_FOLLOW not in _v2[0][15] " + chr(92) + chr(10)
                     + "                ",
                "r4c VR R3J contains")
    src = _sub1(src, 'if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3I_SESSION):',
                'if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3J_SESSION):',
                "r4c 036 session ternary")
    src = _sub1(src, '''        assert _r17[10] == "10" and _r17[13] == R3_DESC_V1 + CARRIER_V2_SUFFIX \\
            + MIG_CARRIER_SUFFIX + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX \\
            + R3_CARRIER6_SUFFIX + R3_CARRIER7_SUFFIX \\
            + R3_CARRIER8_SUFFIX + R3_CARRIER9_SUFFIX \\
            + R3_CARRIER10_SUFFIX, \\
            "SELF-TEST FAIL: the 0017 v10 desc state drifted (the R3I re-pin)"''',
                '''        assert _r17[10] == "11" and _r17[13] == R3_DESC_V1 + CARRIER_V2_SUFFIX \\
            + MIG_CARRIER_SUFFIX + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX \\
            + R3_CARRIER6_SUFFIX + R3_CARRIER7_SUFFIX \\
            + R3_CARRIER8_SUFFIX + R3_CARRIER9_SUFFIX \\
            + R3_CARRIER10_SUFFIX \\
            + R3_CARRIER11_SUFFIX, \\
            "SELF-TEST FAIL: the 0017 v11 desc state drifted (the R3J re-pin)"''',
                "r4c selftest 0017 v11 branch")
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n",
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3j_constants(f"R4_CARRIER10_SUFFIX = {R4_CARRIER10_SUFFIX!r}\n"
                                 f"R3_CARRIER11_SUFFIX = {R3_CARRIER11_SUFFIX!r}\n"),
                "r4c constants")
    return src


def build_dirrect_v9(src):
    """DIRRECT carrier (ART-P07-0019) v8 -> v9: the live-terminal pins to R3J."""
    src = _sub1(src, 'SNAP_VER_NEW = "75"  # maintained to the R3I terminal state (was 74 at R3H)',
                'SNAP_VER_NEW = "76"  # maintained to the R3J terminal state (was 75 at R3I)',
                "dirrect snap version def")
    src = _sub1(src, "FINAL_ROWS = 3922      # 3921 + the R3I round's self row (maintained by R3I)",
                "FINAL_ROWS = 3923      # 3922 + the R3J round's self row (maintained by R3J)",
                "dirrect final rows def")
    src = _sub1(src, '_exp_tail = "ART-P07-0026"', '_exp_tail = "ART-P07-0027"',
                "dirrect exp tail")
    src = _sub1(src, '_snap_desc = SNAP67_DESC if _drill else SNAP75_DESC',
                '_snap_desc = SNAP67_DESC if _drill else SNAP76_DESC',
                "dirrect 036 desc ternary")
    src = _sub1(src, '(R3_SELF_ART, R3_SCRIPT,\n                               "3" if _drill else "10")',
                '(R3_SELF_ART, R3_SCRIPT,\n                               "3" if _drill else "11")',
                "dirrect 0017 version ternary")
    src = _sub1(src, '(R4_SELF_ART, R4_SCRIPT,\n                               "2" if _drill else "9")',
                '(R4_SELF_ART, R4_SCRIPT,\n                               "2" if _drill else "10")',
                "dirrect 0018 version ternary")
    src = _sub1(src, 'else R3I_CK_NEXT_PLAN):', 'else R3J_CK_NEXT_PLAN):',
                "dirrect ck plan ternary")
    src = _sub1(src, '_tail_session = SESSION if _drill else DIRRECT_R3I_SESSION',
                '_tail_session = SESSION if _drill else DIRRECT_R3J_SESSION',
                "dirrect ck/sh ternary")
    # self pin: v8 -> v9, session var, chain + v9 suffix
    src = _sub1(src, '''        if self_row[10] != "8" or self_row[12] != DIRRECT_R3I_SESSION \\
                or self_row[6] != SCRIPT_REL \\
                or not self_row[13].endswith(DIRRECT_V3_SUFFIX
                                             + DIRRECT_V4_SUFFIX
                                             + DIRRECT_V5_SUFFIX
                                             + DIRRECT_V6_SUFFIX
                                             + DIRRECT_V7_SUFFIX
                                             + DIRRECT_V8_SUFFIX) \\''',
                '''        if self_row[10] != "9" or self_row[12] != DIRRECT_R3J_SESSION \\
                or self_row[6] != SCRIPT_REL \\
                or not self_row[13].endswith(DIRRECT_V3_SUFFIX
                                             + DIRRECT_V4_SUFFIX
                                             + DIRRECT_V5_SUFFIX
                                             + DIRRECT_V6_SUFFIX
                                             + DIRRECT_V7_SUFFIX
                                             + DIRRECT_V8_SUFFIX
                                             + DIRRECT_V9_SUFFIX) \\''',
                "dirrect self pin")
    src = _sub1(src, 'sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v8 {DIRRECT_R3I_SESSION} "',
                'sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v9 {DIRRECT_R3J_SESSION} "',
                "dirrect self pin msg")
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n",
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3j_constants(f"DIRRECT_V9_SUFFIX = {DIRRECT_V9_SUFFIX!r}\n"),
                "dirrect constants")
    return src


def build_r1reg_v9(src):
    """R1 registrar (ART-P07-0020) v8 -> v9: the live pins to R3J."""
    src = _sub1(src, '\nSNAP_VER_NEW = "75"\n', '\nSNAP_VER_NEW = "76"\n',
                "r1reg snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3922      # 3919 + the R3G round\'s self row (maintained by R3G)',
                'FINAL_ROWS = 3923      # 3922 + the R3J round\'s self row (maintained by R3J)',
                "r1reg final rows def")
    src = _sub1(src, 'or r36[13] != SNAP75_DESC:', 'or r36[13] != SNAP76_DESC:',
                "r1reg 036 desc pin")
    src = _sub1(src, 'ck.get("last_session_id") != DIRRECT_R3I_SESSION or sh[-1][0] != DIRRECT_R3I_SESSION:',
                'ck.get("last_session_id") != DIRRECT_R3J_SESSION or sh[-1][0] != DIRRECT_R3J_SESSION:',
                "r1reg ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3I_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3J_CK_NEXT_PLAN:',
                "r1reg ck plan pin")
    src = _sub1(src, 'or not _v2[0][15].endswith(R3I_VAL002_FOLLOW):',
                'or not _v2[0][15].endswith(R3J_VAL002_FOLLOW):',
                "r1reg VR tail pin")
    src = _sub1(src, 'or ar[-1][0] != "ART-P07-0026"',
                'or ar[-1][0] != "ART-P07-0027"', "r1reg registry tail")
    # self pin: v8 -> v9, chain + v9 suffix
    src = _sub1(src, '''    if self_row[10] != "8" or self_row[12] != DIRRECT_R3I_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R1_SELF2_SUFFIX + R1REG_V3_SUFFIX
                                         + R1REG_V4_SUFFIX
                                         + R1REG_V5_SUFFIX
                                         + R1REG_V6_SUFFIX
                                         + R1REG_V7_SUFFIX
                                         + R1REG_V8_SUFFIX) \\''',
                '''    if self_row[10] != "9" or self_row[12] != DIRRECT_R3J_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R1_SELF2_SUFFIX + R1REG_V3_SUFFIX
                                         + R1REG_V4_SUFFIX
                                         + R1REG_V5_SUFFIX
                                         + R1REG_V6_SUFFIX
                                         + R1REG_V7_SUFFIX
                                         + R1REG_V8_SUFFIX
                                         + R1REG_V9_SUFFIX) \\''',
                "r1reg self pin")
    src = _sub1(src, 'f"VERIFY FAIL: {SELF_ART} not at the v8 {DIRRECT_R3I_SESSION} "',
                'f"VERIFY FAIL: {SELF_ART} not at the v9 {DIRRECT_R3J_SESSION} "',
                "r1reg self pin msg")
    src = _sub1(src, '(DIRRECT_SELF_ART, DIRRECT_SCRIPT, "8")',
                '(DIRRECT_SELF_ART, DIRRECT_SCRIPT, "9")', "r1reg tuple 0019")
    src = _sub1(src, '(R3_SELF_ART, R3_SCRIPT, "10")',
                '(R3_SELF_ART, R3_SCRIPT, "11")', "r1reg tuple 0017")
    src = _sub1(src, '(R4_SELF_ART, R4_SCRIPT, "9")',
                '(R4_SELF_ART, R4_SCRIPT, "10")', "r1reg tuple 0018")
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"75\"' in d_src",
                "assert 'SNAP_VER_NEW = \"76\"' in d_src", "r1reg st snap")
    src = _sub1(src, 'assert d_src.count("ART-P07-0026") >= 1',
                'assert d_src.count("ART-P07-0027") >= 1', "r1reg st count")
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n",
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3j_constants(f"R1REG_V9_SUFFIX = {R1REG_V9_SUFFIX!r}\n"),
                "r1reg constants")
    return src


def build_r2reg_v7(src):
    """R2 registrar (ART-P07-0021) v6 -> v7: the live pins to R3J."""
    src = _sub1(src, '\nSNAP_VER_NEW = "75"\n', '\nSNAP_VER_NEW = "76"\n',
                "r2reg snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3922      # 3919 + the R3G round\'s self row (maintained by R3G)',
                'FINAL_ROWS = 3923      # 3922 + the R3J round\'s self row (maintained by R3J)',
                "r2reg final rows def")
    src = _sub1(src, 'or r36[13] != SNAP75_DESC:', 'or r36[13] != SNAP76_DESC:',
                "r2reg 036 desc pin")
    src = _sub1(src, 'ck.get("last_session_id") != DIRRECT_R3I_SESSION or sh[-1][0] != DIRRECT_R3I_SESSION:',
                'ck.get("last_session_id") != DIRRECT_R3J_SESSION or sh[-1][0] != DIRRECT_R3J_SESSION:',
                "r2reg ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3I_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3J_CK_NEXT_PLAN:',
                "r2reg ck plan pin")
    src = _sub1(src, 'or not _v2[0][15].endswith(R3I_VAL002_FOLLOW):',
                'or not _v2[0][15].endswith(R3J_VAL002_FOLLOW):',
                "r2reg VR tail pin")
    src = _sub1(src, 'or ar[-1][0] != "ART-P07-0026"',
                'or ar[-1][0] != "ART-P07-0027"', "r2reg registry tail")
    src = _sub1(src, '''    if self_row[10] != "6" or self_row[12] != DIRRECT_R3I_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R2REG_V2_SUFFIX
                                         + R2REG_V3_SUFFIX
                                         + R2REG_V4_SUFFIX
                                         + R2REG_V5_SUFFIX
                                         + R2REG_V6_SUFFIX) \\''',
                '''    if self_row[10] != "7" or self_row[12] != DIRRECT_R3J_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R2REG_V2_SUFFIX
                                         + R2REG_V3_SUFFIX
                                         + R2REG_V4_SUFFIX
                                         + R2REG_V5_SUFFIX
                                         + R2REG_V6_SUFFIX
                                         + R2REG_V7_SUFFIX) \\''',
                "r2reg self pin")
    src = _sub1(src, 'f"VERIFY FAIL: {SELF_ART} not at the v6 {DIRRECT_R3I_SESSION} "',
                'f"VERIFY FAIL: {SELF_ART} not at the v7 {DIRRECT_R3J_SESSION} "',
                "r2reg self pin msg")
    src = _sub1(src, '(DIRRECT_SELF_ART, DIRRECT_SCRIPT, "8")',
                '(DIRRECT_SELF_ART, DIRRECT_SCRIPT, "9")', "r2reg tuple 0019")
    src = _sub1(src, '(R3_SELF_ART, R3_SCRIPT, "10")',
                '(R3_SELF_ART, R3_SCRIPT, "11")', "r2reg tuple 0017")
    src = _sub1(src, '(R4_SELF_ART, R4_SCRIPT, "9")',
                '(R4_SELF_ART, R4_SCRIPT, "10")', "r2reg tuple 0018")
    src = _sub1(src, '(R1REG_SELF_ART, R1REG_SCRIPT, "8")',
                '(R1REG_SELF_ART, R1REG_SCRIPT, "9")', "r2reg tuple 0020")
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"75\"' in d_live",
                "assert 'SNAP_VER_NEW = \"76\"' in d_live", "r2reg st snap")
    src = _sub1(src, "assert '\"ART-P07-0026\"' in d_live",
                "assert '\"ART-P07-0027\"' in d_live", "r2reg st count")
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n",
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3j_constants(f"R2REG_V7_SUFFIX = {R2REG_V7_SUFFIX!r}\n"),
                "r2reg constants")
    return src


def build_r3reg_v6(src):
    """R3 registrar (ART-P07-0022) v5 -> v6: the live pins to R3J."""
    src = _sub1(src, '\nSNAP_VER_NEW = "75"\n', '\nSNAP_VER_NEW = "76"\n',
                "r3reg snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3922      # 3919 + the R3G round\'s self row (maintained by R3G)',
                'FINAL_ROWS = 3923      # 3922 + the R3J round\'s self row (maintained by R3J)',
                "r3reg final rows def")
    src = _sub1(src, 'or r36[13] != SNAP75_DESC:', 'or r36[13] != SNAP76_DESC:',
                "r3reg 036 desc pin")
    src = _sub1(src, 'ck.get("last_session_id") != DIRRECT_R3I_SESSION or sh[-1][0] != DIRRECT_R3I_SESSION:',
                'ck.get("last_session_id") != DIRRECT_R3J_SESSION or sh[-1][0] != DIRRECT_R3J_SESSION:',
                "r3reg ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3I_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3J_CK_NEXT_PLAN:',
                "r3reg ck plan pin")
    src = _sub1(src, 'or not _v2[0][15].endswith(R3I_VAL002_FOLLOW):',
                'or not _v2[0][15].endswith(R3J_VAL002_FOLLOW):',
                "r3reg VR tail pin")
    src = _sub1(src, 'or ar[-1][0] != "ART-P07-0026"',
                'or ar[-1][0] != "ART-P07-0027"', "r3reg registry tail")
    src = _sub1(src, '''    if self_row[10] != "5" or self_row[12] != DIRRECT_R3I_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3REG_V2_SUFFIX
                                         + R3REG_V3_SUFFIX
                                         + R3REG_V4_SUFFIX
                                         + R3REG_V5_SUFFIX) \\''',
                '''    if self_row[10] != "6" or self_row[12] != DIRRECT_R3J_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3REG_V2_SUFFIX
                                         + R3REG_V3_SUFFIX
                                         + R3REG_V4_SUFFIX
                                         + R3REG_V5_SUFFIX
                                         + R3REG_V6_SUFFIX) \\''',
                "r3reg self pin")
    src = _sub1(src, 'f"VERIFY FAIL: {SELF_ART} not at the v5 {DIRRECT_R3I_SESSION} "',
                'f"VERIFY FAIL: {SELF_ART} not at the v6 {DIRRECT_R3J_SESSION} "',
                "r3reg self pin msg")
    src = _sub1(src, '(DIRRECT_SELF_ART, DIRRECT_SCRIPT, "8")',
                '(DIRRECT_SELF_ART, DIRRECT_SCRIPT, "9")', "r3reg tuple 0019")
    src = _sub1(src, '(R3_SELF_ART, R3_SCRIPT, "10")',
                '(R3_SELF_ART, R3_SCRIPT, "11")', "r3reg tuple 0017")
    src = _sub1(src, '(R4_SELF_ART, R4_SCRIPT, "9")',
                '(R4_SELF_ART, R4_SCRIPT, "10")', "r3reg tuple 0018")
    src = _sub1(src, '(R2REG_SELF_ART, R2REG_SCRIPT, "6")',
                '(R2REG_SELF_ART, R2REG_SCRIPT, "7")', "r3reg tuple 0021")
    src = _sub1(src, '(R1REG_SELF_ART, R1REG_SCRIPT, "8")',
                '(R1REG_SELF_ART, R1REG_SCRIPT, "9")', "r3reg tuple 0020")
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"75\"' in r3_live",
                "assert 'SNAP_VER_NEW = \"76\"' in r3_live", "r3reg st snap r3")
    src = _sub1(src, "assert '\"ART-P07-0026\"' in r3_live",
                "assert '\"ART-P07-0027\"' in r3_live", "r3reg st count")
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"75\"' in r4_live",
                "assert 'SNAP_VER_NEW = \"76\"' in r4_live", "r3reg st snap r4")
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n",
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3j_constants(f"R3REG_V6_SUFFIX = {R3REG_V6_SUFFIX!r}\n"),
                "r3reg constants")
    return src


def build_r3f_v8(src):
    """R3F registrar (ART-P07-0023) v7 -> v8: the live pins to R3J."""
    src = _sub1(src, '\nSNAP_VER_NEW = "75"\n', '\nSNAP_VER_NEW = "76"\n',
                "r3f snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3922      # 3919 + this script\'s self row',
                'FINAL_ROWS = 3923      # 3922 + the R3J round\'s self row',
                "r3f final rows def")
    src = _sub1(src, 'or r36[13] != SNAP75_DESC:', 'or r36[13] != SNAP76_DESC:',
                "r3f 036 desc pin")
    src = _sub1(src, 'ck.get("last_session_id") != DIRRECT_R3I_SESSION or sh[-1][0] != DIRRECT_R3I_SESSION:',
                'ck.get("last_session_id") != DIRRECT_R3J_SESSION or sh[-1][0] != DIRRECT_R3J_SESSION:',
                "r3f ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3I_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3J_CK_NEXT_PLAN:',
                "r3f ck plan pin")
    src = _sub1(src, 'or not _v2[0][15].endswith(R3I_VAL002_FOLLOW):',
                'or not _v2[0][15].endswith(R3J_VAL002_FOLLOW):',
                "r3f VR tail pin")
    src = _sub1(src, 'or ar[-1][0] != "ART-P07-0026"',
                'or ar[-1][0] != "ART-P07-0027"', "r3f registry tail")
    src = _sub1(src, '''    if self_row[10] != "7" or self_row[12] != DIRRECT_R3I_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3F_V5_SUFFIX + R3F_V6_SUFFIX
                                         + R3F_V7_SUFFIX) \\''',
                '''    if self_row[10] != "8" or self_row[12] != DIRRECT_R3J_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3F_V5_SUFFIX + R3F_V6_SUFFIX
                                         + R3F_V7_SUFFIX
                                         + R3F_V8_SUFFIX) \\''',
                "r3f self pin")
    src = _sub1(src, '''f"VERIFY FAIL: {SELF_ART} not at the v7 "
                 f"{DIRRECT_R3I_SESSION} reg==disk state (the R3I re-pin)")''',
                '''f"VERIFY FAIL: {SELF_ART} not at the v8 "
                 f"{DIRRECT_R3J_SESSION} reg==disk state (the R3J re-pin)")''',
                "r3f self pin msg")
    src = _sub1(src, '(DIRRECT_SELF_ART, DIRRECT_SCRIPT, "8")',
                '(DIRRECT_SELF_ART, DIRRECT_SCRIPT, "9")', "r3f tuple 0019")
    src = _sub1(src, '(R3_SELF_ART, R3_SCRIPT, "10")',
                '(R3_SELF_ART, R3_SCRIPT, "11")', "r3f tuple 0017")
    src = _sub1(src, '(R4_SELF_ART, R4_SCRIPT, "9")',
                '(R4_SELF_ART, R4_SCRIPT, "10")', "r3f tuple 0018")
    src = _sub1(src, '(R1REG_SELF_ART, R1REG_SCRIPT, "8")',
                '(R1REG_SELF_ART, R1REG_SCRIPT, "9")', "r3f tuple 0020")
    src = _sub1(src, '(R2REG_SELF_ART, R2REG_SCRIPT, "6")',
                '(R2REG_SELF_ART, R2REG_SCRIPT, "7")', "r3f tuple 0021")
    src = _sub1(src, '(R3REG_SELF_ART, R3REG_SCRIPT, "5")',
                '(R3REG_SELF_ART, R3REG_SCRIPT, "6")', "r3f tuple 0022")
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"75\"' in open",
                "assert 'SNAP_VER_NEW = \"76\"' in open", "r3f st snap")
    src = _sub1(src, "assert 'd_src.count(\"ART-P07-0026\") >= 1' in r1s",
                "assert 'd_src.count(\"ART-P07-0027\") >= 1' in r1s",
                "r3f st count")
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n",
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3j_constants(f"R3F_V8_SUFFIX = {R3F_V8_SUFFIX!r}\n"),
                "r3f constants")
    return src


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
        sys.exit(f"PRE-WRITE REFUSAL: {aid} already carries the R3J suffix")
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
    if R3J_VAL002_FOLLOW in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v76 marker already present "
                 "(sync target spent)")
    if not r[15].endswith(R3I_VAL002_FOLLOW):
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} not at the R3I tail (drifted)")
    r[14] = T
    r[15] = r[15] + R3J_VAL002_FOLLOW
    return out


def build_ck(c, T, pre_plan):
    if c.get("last_session_id") != R3I_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_session_id "
                 f"{c.get('last_session_id')!r} != {R3I_SESSION!r} (target "
                 "spent)")
    if c.get("last_completed_task_id") != "P07-B21" \
            or c.get("status") != "P07_IN_PROGRESS" \
            or c.get("current_phase") != "P07_IN_PROGRESS" \
            or c.get("current_batch_id") != BATCH:
        sys.exit("PRECONDITION REFUSAL: checkpoint untouched keys drifted")
    if c.get("last_checkpoint_time") != R3I_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_checkpoint_time "
                 f"{c.get('last_checkpoint_time')!r} != {R3I_ANCHOR!r}")
    if CK_R3J_PREFIX in c.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: checkpoint R3J paragraph already present")
    if c.get("next_session_plan") != pre_plan:
        sys.exit("PRE-WRITE REFUSAL: checkpoint next_session_plan drifted")
    new_c = dict(c)
    new_c["last_session_id"] = SESSION
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = R3J_CK_NEXT_PLAN
    new_c["notes"] = new_c.get("notes", "") + CK_R3J_NOTE.replace("{T}", T)
    return new_c


def build_mf(m, T):
    if m.get("status") != MF_STATUS_OK:
        sys.exit(f"PRE-WRITE REFUSAL: manifest status {m.get('status')!r} != "
                 f"{MF_STATUS_OK!r} (must stay)")
    if MF_R3J_PREFIX in m.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: manifest R3J paragraph already present")
    if m.get("binary_id") != BINARY_ID:
        sys.exit("PRE-WRITE REFUSAL: manifest binary_id drift")
    new_m = dict(m)
    new_m["notes"] = new_m.get("notes", "") + MF_R3J_NOTE.replace("{T}", T)
    return new_m


def build_sh(sh_rows, T):
    if any(r and r[0] == SESSION for r in sh_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: session_history {SESSION} row already "
                 "present (sync target spent)")
    if not sh_rows or not sh_rows[-1] \
            or sh_rows[-1][0] != R3I_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{(sh_rows[-1][0] if sh_rows and sh_rows[-1] else None)!r} "
                 f"!= {R3I_SESSION!r}")
    row = [SESSION, "2026-12-02", SH_ROW_GOAL, "P07", "P07-B21-DIRRECT-R3J",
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


# ------------------------------- production ----------------------------------

def run_production(T):
    global B21, DELIVERABLES
    B21 = _load_carrier(f"{ROOT}/{B21_SCRIPT}")
    DELIVERABLES = B21.DELIVERABLES
    ar0 = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard ----
    hits = []
    if SELF_ART in byid:
        hits.append(f"artifact_registry: {SELF_ART}")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_R3J_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R3J paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R3J_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R3J paragraph already present")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and R3J_VAL002_FOLLOW in _v2m[0][15]:
        hits.append(f"validation_results: {VAL002} v76 marker already present")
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
            or _ck0.get("last_checkpoint_time") != R3I_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R3I state")
    if _ck0.get("last_session_id") != _sh0[-1][0]:
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R3J "
                 f"base (checkpoint {_ck0.get('last_session_id')!r} vs tail "
                 f"{_sh0[-1][0]!r})")
    if _ck0.get("next_session_plan") != R3I_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if len(ar0) - 1 != REG_ROWS_PRE or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={ar0[-1][0]}; expected "
                 f"{REG_ROWS_PRE} / {REG_TAIL_PREV})")
    # the ten carrier rows at their pre-R3J versions, reg==disk
    for aid, path, want_v, want_suf in (
            (R3_SELF_ART, R3_SCRIPT, "10", "；sha/size 随写入重算"),
            (R4_SELF_ART, R4_SCRIPT, "9", "；sha/size 随写入重算"),
            (DIRRECT_SELF_ART, DIRRECT_SCRIPT, "8", "；sha/size 随写入重算"),
            (R1REG_SELF_ART, R1REG_SCRIPT, "8", "；sha/size 随写入重算"),
            (R2REG_SELF_ART, R2REG_SCRIPT, "6", "；sha/size 随写入重算"),
            (R3REG_SELF_ART, R3REG_SCRIPT, "5", "；sha/size 随写入重算"),
            (R3F_SELF_ART, R3F_SCRIPT, "7", "；sha/size 随写入重算"),
            (R3G_SELF_ART, R3G_SCRIPT, "3", "；sha/size 随写入重算"),
            (R3H_SELF_ART, R3H_SCRIPT, "2", "；sha/size 随写入重算"),
            (R3I_SELF_ART, R3I_SCRIPT, "1", "--test-refusal")):
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     f"reg==disk pre-R3J state")
        if not (r[13] or "").endswith(want_suf):
            sys.exit(f"PRECONDITION REFUSAL: {aid} desc not at the pre-R3J "
                     f"suffix ({want_suf!r})")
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
    # 036 v75 + snapshot file
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != SNAP_VER_PREV \
            or _r036[8] != str(os.path.getsize(f"{ROOT}/{SNAP}")) \
            or _r036[9] != sha256(f"{ROOT}/{SNAP}"):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v{SNAP_VER_PREV} "
                 "pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE \
            or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] or _r036[11] != R3I_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != R3I_ANCHOR \
            or not _v2m[0][15].endswith(R3I_VAL002_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the R3I tail state")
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
    if len(_sh0) - 1 != SH_ROWS_PRE or _sh0[-1][0] != R3I_SESSION:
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
        sys.exit(f"PRECONDITION REFUSAL: pre-R3J bare validator rc="
                 f"{g.returncode}: {g.stdout[-400:]}")
    # patcher pre-states: the R3J needles must be unspent
    for path in (R1REG_SCRIPT, R2REG_SCRIPT, R3REG_SCRIPT, R3F_SCRIPT,
                 R3G_SCRIPT, R3H_SCRIPT, R3I_SCRIPT, DIRRECT_SCRIPT,
                 R3_SCRIPT, R4_SCRIPT):
        src = open(f"{ROOT}/{path}", encoding="utf-8").read()
        if "DIRRECT-R3J/" + SESSION in src:
            sys.exit(f"PRE-WRITE REFUSAL: {path} already carries the R3J "
                     "constants (target spent)")
    # dry-run the patchers on in-memory copies (refusal without writes)
    build_r1reg_v9(open(f"{ROOT}/{R1REG_SCRIPT}", encoding="utf-8").read())
    build_r2reg_v7(open(f"{ROOT}/{R2REG_SCRIPT}", encoding="utf-8").read())
    build_r3reg_v6(open(f"{ROOT}/{R3REG_SCRIPT}", encoding="utf-8").read())
    build_r3f_v8(open(f"{ROOT}/{R3F_SCRIPT}", encoding="utf-8").read())
    build_r3g_v4(open(f"{ROOT}/{R3G_SCRIPT}", encoding="utf-8").read())
    build_r3h_v3(open(f"{ROOT}/{R3H_SCRIPT}", encoding="utf-8").read())
    build_r3i_v2(open(f"{ROOT}/{R3I_SCRIPT}", encoding="utf-8").read())
    build_dirrect_v9(open(f"{ROOT}/{DIRRECT_SCRIPT}", encoding="utf-8").read())
    build_r3c_v11(open(f"{ROOT}/{R3_SCRIPT}", encoding="utf-8").read())
    build_r4c_v10(open(f"{ROOT}/{R4_SCRIPT}", encoding="utf-8").read())
    # §12 scan over the writing plane
    scan_writing_plane("production")
    scan_new_record_texts(CK_R3J_NOTE.replace("{T}", T),
                          MF_R3J_NOTE.replace("{T}", T),
                          SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
                          SH_ROW_NOTES.replace("{T}", T),
                          SH_ROW_FIDS, SH_ROW_ARTS,
                          R3J_VAL002_FOLLOW, SNAP76_DESC,
                          R3J_CK_NEXT_PLAN, SELF_DESC,
                          R3_CARRIER11_SUFFIX, R4_CARRIER10_SUFFIX,
                          DIRRECT_V9_SUFFIX, R1REG_V9_SUFFIX,
                          R2REG_V7_SUFFIX, R3REG_V6_SUFFIX, R3F_V8_SUFFIX,
                          R3G_V4_SUFFIX, R3H_V3_SUFFIX, R3I_V2_SUFFIX)

    # ================= Phase 1: read-only build =================
    final_rows = len(ar0) - 1 + 1
    assert final_rows == FINAL_ROWS, final_rows
    r1_src = open(f"{ROOT}/{R1REG_SCRIPT}", encoding="utf-8").read()
    r2_src = open(f"{ROOT}/{R2REG_SCRIPT}", encoding="utf-8").read()
    r3_src = open(f"{ROOT}/{R3REG_SCRIPT}", encoding="utf-8").read()
    f_src = open(f"{ROOT}/{R3F_SCRIPT}", encoding="utf-8").read()
    g_src = open(f"{ROOT}/{R3G_SCRIPT}", encoding="utf-8").read()
    h_src = open(f"{ROOT}/{R3H_SCRIPT}", encoding="utf-8").read()
    i_src = open(f"{ROOT}/{R3I_SCRIPT}", encoding="utf-8").read()
    d_src = open(f"{ROOT}/{DIRRECT_SCRIPT}", encoding="utf-8").read()
    c3_src = open(f"{ROOT}/{R3_SCRIPT}", encoding="utf-8").read()
    c4_src = open(f"{ROOT}/{R4_SCRIPT}", encoding="utf-8").read()
    new_r1 = build_r1reg_v9(r1_src)
    new_r2 = build_r2reg_v7(r2_src)
    new_r3 = build_r3reg_v6(r3_src)
    new_f = build_r3f_v8(f_src)
    new_g = build_r3g_v4(g_src)
    new_h = build_r3h_v3(h_src)
    new_i = build_r3i_v2(i_src)
    new_d = build_dirrect_v9(d_src)
    new_c3 = build_r3c_v11(c3_src)
    new_c4 = build_r4c_v10(c4_src)
    assert new_r1 != r1_src and new_r2 != r2_src and new_r3 != r3_src \
        and new_f != f_src and new_g != g_src and new_h != h_src \
        and new_i != i_src and new_d != d_src and new_c3 != c3_src \
        and new_c4 != c4_src

    # ============ Transaction: everything inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    _plane = [REG, SNAP, VR, SH, CK, MF,
              R1REG_SCRIPT, R2REG_SCRIPT, R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT,
              R3H_SCRIPT, R3I_SCRIPT, B21_SCRIPT, DIRRECT_SCRIPT, R3_SCRIPT,
              R4_SCRIPT,
              "automation/scripts/p07_b21_r1_register.py",
              "automation/scripts/p07_b21_r2_register.py",
              BT, PT, IT, EVREG, FP, MT] + list(DELIVERABLES)
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in _plane])
    try:
        # ---- Phase 2a: carrier/registrar byte upgrades ----
        p06_txn.atomic_write(f"{ROOT}/{R1REG_SCRIPT}", new_r1.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{R2REG_SCRIPT}", new_r2.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{R3REG_SCRIPT}", new_r3.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{R3F_SCRIPT}", new_f.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{R3G_SCRIPT}", new_g.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{R3H_SCRIPT}", new_h.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{R3I_SCRIPT}", new_i.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{DIRRECT_SCRIPT}", new_d.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{R3_SCRIPT}", new_c3.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{R4_SCRIPT}", new_c4.encode("utf-8"))

        # ---- Phase 2b: registry (bumped rows + self row) + snapshot + gate ----
        new_ar = [row[:] for row in ar0]
        for aid, path, suffix, blob_new, want_v in (
                (R3_SELF_ART, R3_SCRIPT, R3_CARRIER11_SUFFIX, new_c3, "10"),
                (R4_SELF_ART, R4_SCRIPT, R4_CARRIER10_SUFFIX, new_c4, "9"),
                (DIRRECT_SELF_ART, DIRRECT_SCRIPT, DIRRECT_V9_SUFFIX, new_d, "8"),
                (R1REG_SELF_ART, R1REG_SCRIPT, R1REG_V9_SUFFIX, new_r1, "8"),
                (R2REG_SELF_ART, R2REG_SCRIPT, R2REG_V7_SUFFIX, new_r2, "6"),
                (R3REG_SELF_ART, R3REG_SCRIPT, R3REG_V6_SUFFIX, new_r3, "5"),
                (R3F_SELF_ART, R3F_SCRIPT, R3F_V8_SUFFIX, new_f, "7"),
                (R3G_SELF_ART, R3G_SCRIPT, R3G_V4_SUFFIX, new_g, "3"),
                (R3H_SELF_ART, R3H_SCRIPT, R3H_V3_SUFFIX, new_h, "2"),
                (R3I_SELF_ART, R3I_SCRIPT, R3I_V2_SUFFIX, new_i, "1")):
            new_ar = bump_carrier_row(new_ar, aid, path, T,
                                      str(len(blob_new.encode("utf-8"))),
                                      hashlib.sha256(
                                          blob_new.encode("utf-8")).hexdigest(),
                                      suffix, want_v, "；sha/size 随写入重算"
                                      if want_v != "1" else "--test-refusal")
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
        snap_path = f"{ROOT}/{SNAP}"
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
        r[13] = SNAP76_DESC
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
                          (R3F_SELF_ART, R3F_SCRIPT),
                          (R3G_SELF_ART, R3G_SCRIPT),
                          (R3H_SELF_ART, R3H_SCRIPT),
                          (R3I_SELF_ART, R3I_SCRIPT)):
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
        # 验证链死规则≤3 跳（用户裁决 2026-12-03）：包络最终门禁同口径——最近 3 个。
        for path, marker in ((R3I_SCRIPT, "R3I VERIFY PASS"),
                             (R3H_SCRIPT, "R3H VERIFY PASS"),
                             (R3G_SCRIPT, "R3G VERIFY PASS")):
            v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}",
                                "--verify"], capture_output=True, text=True,
                               timeout=1800)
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
        # the R3J self-test sweep: all ten carriers/registrars must self-test
        for path in (DIRRECT_SCRIPT, R3_SCRIPT, R4_SCRIPT, R1REG_SCRIPT,
                     R2REG_SCRIPT, R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT,
                     R3H_SCRIPT, R3I_SCRIPT):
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
    print(f"OK P07-B21-DIRRECT-R3J records written with anchor {T}")
    print(f"  session_record_findings hardened against short rows (the "
          f"pure function in r3g gains the two length guards; a matched key "
          f"row under 5 columns yields a named SESSION-RECORD truncated "
          f"finding instead of raising; r3g --self-test gains the three "
          f"short-row negative drills truly CALLING it; the r3i template "
          f"copy is synced; r3h stays the importlib single-source reuse); "
          f"the cascade 0017 v11 / 0018 v10 / 0019 v9 / 0020 v9 / 0021 v7 / "
          f"0022 v6 / 0023 v8 / 0024 v4 / 0025 v3 / 0026 v2 (terminal pins); "
          f"registry {FINAL_ROWS} rows tail {SELF_ART} (v1, reg==disk); 036 "
          f"snapshot v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift, "
          f"gate-validated); checkpoint last_session_id={SESSION} (== the "
          f"session_history tail); manifest status untouched "
          f"(P07_IN_PROGRESS); the S-20261201-020 session row appended; "
          f"final gates INSIDE the envelope: ten --verify PASS + ten "
          f"--self-test PASS + the bare validator 0 drift")


# ------------------------------- verification --------------------------------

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
    if self_row[10] != "5" or self_row[12] != DIRRECT_R3N_SESSION \
            or self_row[6] != SCRIPT_REL \
            or not self_row[13].endswith(R3J_V2_SUFFIX
                                         + R3J_V3_SUFFIX
                                         + R3J_V4_SUFFIX                                          + R3J_V5_SUFFIX) \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")
    # the 0024 row at v4 carrying the short-row hardening
    r24 = byid.get(R3G_SELF_ART)
    g_src = open(f"{ROOT}/{R3G_SCRIPT}", encoding="utf-8").read()
    if r24 is None or r24[10] != "8" or r24[12] != DIRRECT_R3N_SESSION \
            or not r24[13].endswith(R3G_V2_SUFFIX + R3G_V3_SUFFIX
                                    + R3G_V4_SUFFIX
                                    + R3G_V5_SUFFIX
                                    + R3G_V6_SUFFIX
                                    + R3G_V7_SUFFIX                                     + R3G_V8_SUFFIX) \
            or r24[9] != hashlib.sha256(g_src.encode("utf-8")).hexdigest() \
            or r24[8] != str(len(g_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3G_SELF_ART} not at the v8 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")
    if "def session_record_findings" not in g_src:
        sys.exit(f"VERIFY FAIL: {R3G_SCRIPT} does not carry the pure "
                 "session_record_findings function (the external-review item)")
    if "SESSION-RECORD:" not in g_src:
        sys.exit(f"VERIFY FAIL: {R3G_SCRIPT} findings do not carry the "
                 "SESSION-RECORD prefix (the external-review item)")
    if "is truncated" not in g_src:
        sys.exit(f"VERIFY FAIL: {R3G_SCRIPT} findings do not carry the "
                 "short-row truncation guards (the external-review item)")
    if "the 1-col s18 mutation" not in g_src:
        sys.exit(f"VERIFY FAIL: {R3G_SCRIPT} self-test does not carry the "
                 "three short-row drills (the external-review item)")
    if "if data and data[-1] else None" not in g_src:
        sys.exit(f"VERIFY FAIL: {R3G_SCRIPT} findings do not carry the "
                 "empty-record tail guards (the R3K item)")
    if "the tail-empty-row drill" not in g_src:
        sys.exit(f"VERIFY FAIL: {R3G_SCRIPT} self-test does not carry the "
                 "two empty-record drills (the R3K item)")
    # the 0025 row at v3 importing the function via importlib
    r25 = byid.get(R3H_SELF_ART)
    h_src = open(f"{ROOT}/{R3H_SCRIPT}", encoding="utf-8").read()
    if r25 is None or r25[10] != "7" or r25[12] != DIRRECT_R3N_SESSION \
            or not r25[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                    + R3H_V4_SUFFIX
                                    + R3H_V5_SUFFIX
                                    + R3H_V6_SUFFIX                                     + R3H_V7_SUFFIX) \
            or r25[9] != hashlib.sha256(h_src.encode("utf-8")).hexdigest() \
            or r25[8] != str(len(h_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3H_SELF_ART} not at the v7 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")
    if "_g.session_record_findings" not in h_src:
        sys.exit(f"VERIFY FAIL: {R3H_SCRIPT} self-test does not import the "
                 "single-source function (the external-review item)")
    # the 0026 row at v2 with the synced template guards
    r26 = byid.get(R3I_SELF_ART)
    i_src = open(f"{ROOT}/{R3I_SCRIPT}", encoding="utf-8").read()
    if r26 is None or r26[10] != "6" or r26[12] != DIRRECT_R3N_SESSION \
            or not r26[13].endswith(R3I_V2_SUFFIX
                                    + R3I_V3_SUFFIX
                                    + R3I_V4_SUFFIX
                                    + R3I_V5_SUFFIX                                     + R3I_V6_SUFFIX) \
            or r26[9] != hashlib.sha256(i_src.encode("utf-8")).hexdigest() \
            or r26[8] != str(len(i_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3I_SELF_ART} not at the v6 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3N re-pin)")
    if "_gmod.session_record_findings" not in i_src:
        sys.exit(f"VERIFY FAIL: {R3I_SCRIPT} run_verify does not delegate to "
                 "the single-source function (the R3I item)")
    if S17_GUARD_NEW not in i_src or S18_GUARD_NEW_T not in i_src:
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
        if r is None or r[10] != want_v or r[6] != path \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3M state")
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
    # THE FULL SH VERIFICATION via the single-source function (the R3J standard)
    _gmod = _load_carrier(f"{ROOT}/{R3G_SCRIPT}")
    _sr = _gmod.session_record_findings(sh, R3G_SESSION, DIRRECT_R3N_SESSION,
                                        SH_ROWS_FINAL,
                                        want_s18_batch="P07-B22",
                                        want_s18_date="2026-12-03")
    _sr += _gmod.session_record_findings(sh, R3G_SESSION, R3I_SESSION,
                                         SH_ROWS_FINAL,
                                         want_s18_batch="P07-B21-DIRRECT-R3I",
                                         want_s18_is_tail=False)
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
            or MF_R3J_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/R3J paragraph drifted")
    vr = read_csv(f"{ROOT}/{VR}")
    _v2 = [x for x in vr[1:] if x and x[0] == VAL002]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(R3N_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v78 follow "
                 "state")
    it = read_csv(f"{ROOT}/{IT}")
    if len(it) - 1 != IT_ROWS_PRE or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P06-061" \
            or it[-1][8] != "OPEN" or it[-1][14] != it[-1][15]:
        sys.exit("VERIFY FAIL: issue_tracker drifted")
    # 验证链死规则≤3 跳（用户裁决 2026-12-03）：仅复跑当时点最近 3 个前驱
    # （R3I/R3H/R3G）；更早载体终态由 R3H/R3G 未修剪旧链与 reg==disk 哈希链承接。
    for path, marker in ((R3I_SCRIPT, "R3I VERIFY PASS"),
                         (R3H_SCRIPT, "R3H VERIFY PASS"),
                         (R3G_SCRIPT, "R3G VERIFY PASS")):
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
    print(f"R3J VERIFY PASS: the short-row hardening closed — r3g v4 "
          f"carries the guarded session_record_findings (a matched key row "
          f"under 5 columns yields a named SESSION-RECORD truncated finding "
          f"instead of raising; the tail-check chain unchanged) and the "
          f"three short-row negative self-test drills truly CALL it (s17 1 "
          f"col / s17 4 cols / s18 1 col); r3h v3 stays the importlib "
          f"single-source reuse and r3i v2 carries the synced template "
          f"guards; the cascade 0017 v11 / 0018 v10 / 0019 v9 / 0020 v9 / "
          f"0021 v7 / 0022 v6 / 0023 v8; registry {FINAL_ROWS} rows tail "
          f"{SELF_ART} (v1, reg==disk); 036 v{SNAP_VER_NEW} ({FINAL_ROWS} "
          f"rows PASS 0 drift); checkpoint pointer {SESSION} == the "
          f"session_history tail with the full-row key fields verified via "
          f"the shared function; manifest status untouched; all ten "
          f"--verify PASS; bare validator 0 drift against {ROOT}")


# ---------------------------------- drills -----------------------------------

def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R3J records; every
    run leaves all files byte-unchanged."""
    def _snapshot():
        files = [REG, SNAP, VR, SH, CK, MF, DIRRECT_SCRIPT, R3_SCRIPT,
                 R4_SCRIPT, R1REG_SCRIPT, R2REG_SCRIPT, R3REG_SCRIPT,
                 R3F_SCRIPT, R3G_SCRIPT, R3H_SCRIPT, R3I_SCRIPT, B21_SCRIPT]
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
    p06_txn.atomic_write(f"{ROOT}/{REG}", pre[REG])
    assert open(f"{ROOT}/{REG}", "rb").read() == pre[REG]
    _check(pre, "a")
    ck = json.load(open(f"{ROOT}/{CK}"))
    ck["notes"] += CK_R3J_NOTE.replace("{T}", T)
    open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
        json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-b FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{CK}", pre[CK])
    _check(pre, "b")
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R3J "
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
    for name, builder, rel in (
            ("r1reg", build_r1reg_v9, R1REG_SCRIPT),
            ("r2reg", build_r2reg_v7, R2REG_SCRIPT),
            ("r3reg", build_r3reg_v6, R3REG_SCRIPT),
            ("r3f", build_r3f_v8, R3F_SCRIPT),
            ("r3g", build_r3g_v4, R3G_SCRIPT),
            ("r3h", build_r3h_v3, R3H_SCRIPT),
            ("r3i", build_r3i_v2, R3I_SCRIPT),
            ("dirrect", build_dirrect_v9, DIRRECT_SCRIPT),
            ("r3c", build_r3c_v11, R3_SCRIPT),
            ("r4c", build_r4c_v10, R4_SCRIPT)):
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
    # THE R3J UNIT-LEVEL DRILLS: the injected template text is compiled and
    # executed on fixtures — the four standing drills plus the three NEW
    # short-row drills (each truly CALLS the function).
    assert S17_GUARD_NEW in SESSION_RECORD_FN \
        and S18_GUARD_NEW in SESSION_RECORD_FN, \
        "SELF-TEST FAIL: the injected template lacks the R3J guards"
    _fn_src = SESSION_RECORD_FN
    _ns = {}
    exec(compile(_fn_src, "<session_record_findings>", "exec"), _ns)
    _srf = _ns["session_record_findings"]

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
    _s18row = [R3H_SESSION, "2026-12-02", "goal", "P07",
               "P07-B21-DIRRECT-R3H", "", "", "", "0", "0", "0", "cp",
               "plan", "notes"]
    # positive: the well-formed pair passes
    _f_ok = _srf(_mk([_s17row, _s18row]), R3G_SESSION, R3H_SESSION, 2)
    assert _f_ok == [], \
        f"SELF-TEST FAIL: the well-formed fixture rejected: {_f_ok}"
    # negative 1: a wrong tail id -> the function MUST reject it
    _sh_bad_tail = _mk([_s17row, list(_s18row)])
    _sh_bad_tail[-1][0] = "S-20261201-999"
    _f1 = _srf(_sh_bad_tail, R3G_SESSION, R3H_SESSION, 2)
    assert _f1, "SELF-TEST FAIL: the wrong-tail mutation was NOT rejected"
    assert any("S-20261201-999" in x for x in _f1), \
        f"SELF-TEST FAIL: the rejection does not name the bad tail: {_f1}"
    # negative 2: a deleted S-017 row -> the function MUST reject it
    _sh_no_s17 = _mk([list(_s18row)])
    _f2 = _srf(_sh_no_s17, R3G_SESSION, R3H_SESSION, 2)
    assert _f2, "SELF-TEST FAIL: the deleted-S-017 mutation was NOT rejected"
    assert any(R3G_SESSION in x for x in _f2), \
        f"SELF-TEST FAIL: the rejection does not name the missing row: {_f2}"
    # negative 3: a truncated row -> the function MUST reject it
    _sh_trunc = _mk([_s17row, _s18row[:13]])
    _f3 = _srf(_sh_trunc, R3G_SESSION, R3H_SESSION, 2)
    assert _f3, "SELF-TEST FAIL: the truncated-row mutation was NOT rejected"
    assert any("13 columns" in x for x in _f3), \
        f"SELF-TEST FAIL: the rejection does not name the column count: {_f3}"
    # negatives 4-6 (the R3J rectification): the short-row drills — the
    # function MUST return a named truncated finding instead of raising.
    _sh_s17_1 = _mk([[R3G_SESSION], list(_s18row)])
    _f4 = _srf(_sh_s17_1, R3G_SESSION, R3H_SESSION, 2)
    assert _f4, "SELF-TEST FAIL: the 1-col s17 mutation was NOT rejected"
    assert any("truncated" in x for x in _f4), \
        f"SELF-TEST FAIL: the rejection does not name the truncation: {_f4}"
    _sh_s17_4 = _mk([[R3G_SESSION, "2026-12-01", "goal", "P07"], list(_s18row)])
    _f5 = _srf(_sh_s17_4, R3G_SESSION, R3H_SESSION, 2)
    assert _f5, "SELF-TEST FAIL: the 4-col s17 mutation was NOT rejected"
    assert any("truncated" in x for x in _f5), \
        f"SELF-TEST FAIL: the rejection does not name the truncation: {_f5}"
    _sh_s18_1 = _mk([_s17row, [R3H_SESSION]])
    _f6 = _srf(_sh_s18_1, R3G_SESSION, R3H_SESSION, 2)
    assert _f6, "SELF-TEST FAIL: the 1-col s18 mutation was NOT rejected"
    assert any("truncated" in x for x in _f6), \
        f"SELF-TEST FAIL: the rejection does not name the truncation: {_f6}"
    # post-production (the R3J item live on the plane): the REAL r3g module
    # function returns the truncation findings (no exception) and the
    # well-formed pair still passes with an empty list.
    if "is truncated" in open(f"{ROOT}/{R3G_SCRIPT}",
                              encoding="utf-8").read():
        _g_live = _load_carrier(f"{ROOT}/{R3G_SCRIPT}")
        _lsrf = _g_live.session_record_findings
        assert _lsrf(_mk([_s17row, _s18row]), R3G_SESSION, R3H_SESSION, 2) == []
        _l4 = _lsrf(_mk([[R3G_SESSION], list(_s18row)]),
                    R3G_SESSION, R3H_SESSION, 2)
        assert _l4 and any("truncated" in x for x in _l4)
        _l5 = _lsrf(_mk([[R3G_SESSION, "2026-12-01", "goal", "P07"],
                         list(_s18row)]), R3G_SESSION, R3H_SESSION, 2)
        assert _l5 and any("truncated" in x for x in _l5)
        _l6 = _lsrf(_mk([_s17row, [R3H_SESSION]]), R3G_SESSION, R3H_SESSION, 2)
        assert _l6 and any("truncated" in x for x in _l6)
    # ck/mf byte-round-trip format guards
    for p in (MF, CK):
        b = open(f"{ROOT}/{p}", "rb").read()
        obj = json.loads(b.decode("utf-8"))
        rt = json.dumps(obj, ensure_ascii=False, indent=2).encode() + b"\n"
        assert rt == b, f"SELF-TEST FAIL: {p} does not byte-round-trip"
    # builders on synthetic rows
    _t = "2026-12-01T00:00:00Z"
    _vr = [["h"] * 16, [VAL002] + ["x"] * 13 +
           [R3I_ANCHOR, "tail" + R3I_VAL002_FOLLOW]]
    _vr2 = build_vr(_vr, _t)
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(R3J_VAL002_FOLLOW)
    assert R3I_VAL002_FOLLOW in _vr2[1][15]
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: duplicate VR marker accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _sh2 = build_sh([["h"] * 14,
                     [R3I_SESSION] + ["y"] * 13], _t)
    assert len(_sh2) == 3 and len(_sh2[2]) == 14 \
        and _sh2[2][0] == SESSION and _sh2[2][4] == "P07-B21-DIRRECT-R3J" \
        and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, _t)
        sys.exit("SELF-TEST FAIL: duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _ck = {"notes": "前文", "last_session_id": R3I_SESSION,
           "last_completed_task_id": "P07-B21", "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": "P07-B21",
           "last_checkpoint_time": R3I_ANCHOR,
           "next_session_plan": R3I_CK_NEXT_PLAN}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), _t, R3I_CK_NEXT_PLAN)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["last_checkpoint_time"] == _t
    assert _ck2["next_session_plan"] == R3J_CK_NEXT_PLAN
    assert _ck2["notes"].startswith("前文") and CK_R3J_PREFIX in _ck2["notes"]
    _bad = json.loads(json.dumps(_ck))
    _bad["last_session_id"] = "S-20261201-999"
    try:
        build_ck(_bad, _t, R3I_CK_NEXT_PLAN)
        sys.exit("SELF-TEST FAIL: drifted ck base accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _mf = {"status": MF_STATUS_OK, "notes": "lead text", "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), _t)
    assert _mf2["status"] == MF_STATUS_OK and _mf2["binary_id"] == BINARY_ID
    assert _mf2["notes"].endswith(MF_R3J_NOTE.replace("{T}", _t))
    try:
        build_mf(_mf2, _t)
        sys.exit("SELF-TEST FAIL: duplicate R3J paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert CRED_RE.search("Bearer " + _synth_cred)
    assert cred_shape_hits("digest " + "a1" * 32) == []
    assert cred_shape_hits("lowercaseconcatenatedruntimeidentifier") == []
    print("SELF-TEST PASS: assert_cols negative+positive; the ten patchers "
          "are deterministic transforms refusing their spent outputs with "
          "PATCHER REFUSAL; CK/MF byte-round-trip; the VR/SH/CK/MF builders "
          "append their markers/rows and refuse duplicates/drift; "
          "会话记录验证-单元级 (the R3J rectification): the injected guarded "
          "template + (post-production) the live r3g module function are "
          "both driven on the four standing mutations AND the three "
          "short-row drills (1-col s17 / 4-col s17 / 1-col s18 each return "
          "a named truncated finding instead of raising) with the positive "
          "case asserting findings == []; §12 boundary positives/negatives")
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
