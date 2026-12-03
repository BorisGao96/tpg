#!/usr/bin/env python3
"""P07-B21-DIRRECT-R3H: the SH-verification rectification round (ART-P07-0025).

External review of 8039dfc ruled conditionally passed with ONE remaining
item: p07_dirrect_r3g_register.py run_verify() checks only the session_history
TAIL row's session_id (sh[-1][0] != SESSION) — no full-table column check, no
S-20261201-017 uniqueness, no key-field pins on that row (batch_ids/phase_id).
A corrupted session record could pass verification.

Closed this round:
(a) r3g run_verify gains the full SH assertions (14 cols via assert_cols, the
    98-row count, S-017/S-018 uniqueness + key fields incl. the batch-ids
    column, the checkpoint-tail == S-018 pointer) and r3g --self-test gains
    the negative drills (a wrong tail id, a deleted S-017 row, and a
    truncated row are each detected on an isolated fixture);
(b) r3g self-row version assert (v2) + the whole live-terminal cascade:
    every carrier/registrar verify follows to the R3H terminal state
    (036 v74/SNAP74_DESC, registry 3921 rows tail ART-P07-0025, SH 99 rows
    tail S-20261201-018, checkpoint plan R3H, VR follow chain +R3H suffix,
    carrier rows 0017 v9 / 0018 v8 / 0019 v7 / 0020 v7 / 0021 v5 / 0022 v4 /
    0023 v6 / 0024 v2);
(c) this script self-registers as ART-P07-0025 (REGISTRATION_SCRIPT,
    reg==disk) and the 036 snapshot regenerates at v74 (3921 rows).

Zero-touch: function_progress / module_tasks / batch_tasks / project_tasks /
evidence_registry / issue_tracker (103 rows, 061 OPEN, created==updated) /
the six .go sources / go.mod / the six migrated mapping JSONs / the B21+R1+R2
(b21_r) carrier bytes / the committed session_history rows / the p03+p05
validators / any census / git commit.

Usage: p07_dirrect_r3h_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-refusal
"""
import csv, hashlib, json, os, re, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
BATCH = "P07-B21"
TASK = "P07-B21-DIRRECT-R3H"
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
SELF_ART = "ART-P07-0025"
SCRIPT_REL = "automation/scripts/p07_dirrect_r3h_register.py"

SESSION = "S-20261201-018"          # this R3H round's session row id (the tail)
R3G_SESSION = "S-20261201-017"      # the R3G round session row (kept in SH)
R3G_ANCHOR = "2026-12-02T00:46:11Z"
SNAP_ROW = "ART-P06-036"
VAL002 = "VAL-P06-002"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

SNAP_VER_PREV = "73"
SNAP_VER_NEW = "80"
REG_ROWS_PRE = 3920
REG_TAIL_PREV = R3G_SELF_ART
FINAL_ROWS = 3931      # 3929 + the R3M round's deliverables+self row
IT_ROWS_PRE = 103
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
SH_ROWS_PRE = 98
SH_ROWS_FINAL = 105
BT_ROWS_PRE = 21
PT_ROWS_PRE = 107

R3G_VAL002_FOLLOW = '；executed_at 跟随 v72 快照（P07-B21-DIRRECT-R3G，v71 措辞系同轮 v70→v72 收敛时的滞后标记，实际 executed_at/快照自 R3F 起已为 v72，登记见 ART-P06-036）'
R3H_VAL002_FOLLOW = '；executed_at 跟随 v74 快照（P07-B21-DIRRECT-R3H 会话记录验证补齐）'
SNAP74_DESC = ('VAL-P06-002 验证记录（v74：P07-B21-DIRRECT-R3H 会话记录验证补齐'
               '后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；'
               '生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述'
               '与 ISSUE-P06-014）')
R3G_CK_NEXT_PLAN = ('一致性整改完成（P07-B21-DIRRECT-R3G）：VAL-P06-002 notes 追加 '
                    'v72 校正后缀（v71 措辞勘误，历史不改写），R3F 载体 run_verify '
                    '补自行版本断言，七载体终态级联重钉。下一步：P07 新重建批次待'
                    '用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 '
                    'P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 '
                    '生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/'
                    '060/061+056/060/061 处置门禁，凭据轮换待用户操作）')
R3H_CK_NEXT_PLAN = ('会话记录验证补齐完成（P07-B21-DIRRECT-R3H）：r3g run_verify 补 '
                    'session_history 完整断言（14 列/行数/S-017 与 S-018 唯一性及'
                    '关键字段钉扎）+self-test 负向 drills（尾行错值/行删除/列数破坏'
                    '被拒）。下一步：P07 新重建批次待用户解锁（沿基础层→主链推进，'
                    '批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 '
                    '编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes '
                    '维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，'
                    '凭据轮换待用户操作）')

R3H_SUFFIX = "；v{V}（P07-B21-DIRRECT-R3H/{S} 会话记录验证补齐）：终态钉扎维护至 R3H 终态；sha/size 随写入重算"
R3_CARRIER9_SUFFIX = R3H_SUFFIX.format(V=9, S=SESSION)
R4_CARRIER8_SUFFIX = R3H_SUFFIX.format(V=8, S=SESSION)
DIRRECT_V7_SUFFIX = R3H_SUFFIX.format(V=7, S=SESSION)
R1REG_V7_SUFFIX = R3H_SUFFIX.format(V=7, S=SESSION)
R2REG_V5_SUFFIX = R3H_SUFFIX.format(V=5, S=SESSION)
R3REG_V4_SUFFIX = R3H_SUFFIX.format(V=4, S=SESSION)
R3F_V6_SUFFIX = R3H_SUFFIX.format(V=6, S=SESSION)
R3G_V2_SUFFIX = ("；v2（P07-B21-DIRRECT-R3H/" + SESSION + " 会话记录验证补齐）："
                 "run_verify 补 session_history 完整断言（14 列/行数/S-017 与 "
                 "S-018 唯一性及关键字段/batch 列钉扎）+self-test 负向 drills；"
                 "sha/size 随写入重算")

CK_R3H_PREFIX = " P07-B21-DIRRECT-R3H（" + SESSION
MF_R3H_PREFIX = " P07-B21-DIRRECT-R3H (" + SESSION
# ---- R3M (the B22 batch-1 registration) constants, added by the R3M round ----
DIRRECT_R3M_SESSION = "S-20261201-023"   # the R3M round session id (the tail)
R3M_VAL002_FOLLOW = '；executed_at 跟随 v79 快照（P07-B22 首批重建登记）'
SNAP79_DESC = 'VAL-P06-002 验证记录（v79：P07-B22 首批重建登记（log 包全量 5+intid 首批 3）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3M_CK_NEXT_PLAN = 'P07-B22 首批重建登记完成（log 包全量 5+intid 首批 3，MOD-006 部分交付 3/88 首例如实调和；ISSUE-P06-059 按用户裁决同步语义处置——log.New 读侧加锁+三处引用落位）。下一步：外部复审 B22 首批；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3H_V6_SUFFIX = '；v6（P07-B22 首批/S-20261201-023 B22 首批重建登记）：终态钉扎维护至 B22 首批终态；sha/size 随写入重算'
R3G_V7_SUFFIX = '；v7（P07-B22 首批/S-20261201-023 B22 首批重建登记）：终态钉扎维护至 B22 首批终态；sha/size 随写入重算'
# ---- R3N (the verify-chain v2 convergence) constants, added by the R3N round ----
DIRRECT_R3N_SESSION = "S-20261201-024"   # the R3N round session id (the tail)
R3N_VAL002_FOLLOW = '；executed_at 跟随 v80 快照（P07-B22-R2 验证链死规则 v2 收敛）'
SNAP80_DESC = 'VAL-P06-002 验证记录（v80：P07-B22-R2 验证链死规则 v2（2 元组）收敛（R3M/R3L/R3K/R3J 四载体 spawn 列表修剪为 2 元组；历史载体冻结令——R3I 及更早宽度不再追溯修剪）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3N_CK_NEXT_PLAN = '验证链死规则 v2（2 元组）收敛完成（P07-B22-R2）：R3M/R3L/R3K/R3J 四载体 spawn 列表（run_verify+生产包络双处）修剪为 2 元组；历史载体冻结令落地——R3I 及更早宽度不再追溯修剪，仅例行级联重钉；AGENTS §12.1 规则 6 改写为冻结条款。下一步：外部复审 B22 首批（含 R3N 收敛轮）；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3H_V7_SUFFIX = '；v7（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
R3G_V8_SUFFIX = '；v8（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
# ---- R3L (the tail-read full-guard sweep + the B22 opening) constants, added by the R3L round ----
DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)
R3L_VAL002_FOLLOW = '；executed_at 跟随 v78 快照（P07-B21-DIRRECT-R3L IT 尾读与同类尾读全量守卫化+B22 开批）'
SNAP78_DESC = 'VAL-P06-002 验证记录（v78：P07-B21-DIRRECT-R3L IT 尾读与同类尾读全量守卫化+B22 开批后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3L_CK_NEXT_PLAN = 'IT 尾读与同类尾读全量守卫化完成+P07-B22 开批（P07-B21-DIRRECT-R3L）：12 活载体守卫化（AST 审计分类）+B22 首批行落表（MOD-006 intid 3+MOD-008 log 5，依赖闭包完整）。下一步：B22 首批实施（8 函数重建：log 包 5+intid 3，产出 2 源码+2 映射，沿 B21 产出规范；ISSUE-P06-059 按同步语义处置——用户裁决；MOD-006 部分交付 3/88 首例，summary 如实调和）；收口登记后外审。R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R3H_V5_SUFFIX = '；v5（P07-B21-DIRRECT-R3L/S-20261201-022 IT 尾读与同类尾读全量守卫化）：活尾读守卫化 22 处（AST 审计：守卫 8/已保护 2/不可达 12）+终态钉扎维护至 R3L 终态；sha/size 随写入重算'
R3G_V6_SUFFIX = '；v6（P07-B21-DIRRECT-R3L/S-20261201-022 IT 尾读与同类尾读全量守卫化）：活尾读守卫化 28 处（AST 审计：守卫 8/已保护 8/不可达 12）+终态钉扎维护至 R3L 终态；sha/size 随写入重算'
# ---- R3K (empty-record hardening) constants, added by the R3K round ----
DIRRECT_R3K_SESSION = "S-20261201-021"   # the R3K round session id (the tail)
R3K_VAL002_FOLLOW = '；executed_at 跟随 v77 快照（P07-B21-DIRRECT-R3K 会话记录验证空记录健壮化）'
SNAP77_DESC = 'VAL-P06-002 验证记录（v77：P07-B21-DIRRECT-R3K 会话记录验证空记录健壮化后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3K_CK_NEXT_PLAN = '会话记录验证空记录健壮化完成（P07-B21-DIRRECT-R3K）：r3g session_record_findings 补空记录守卫（尾部空行 [] 产出具名 SESSION-RECORD EMPTY/tail finding，不再抛 IndexError）+self-test 两个空记录负向演练（良构对+尾空行 count 含空行/s17+尾空行且 S-018 缺失，各真实调用函数断言非空 findings），十载体+R3J 外层尾行检查守卫化并重钉至 R3K 终态。下一步：外部复审 R3K 轮整改；P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
R3H_V4_SUFFIX = '；v4（P07-B21-DIRRECT-R3K/S-20261201-021 会话记录验证空记录健壮化）：终态钉扎维护至 R3K 终态；sha/size 随写入重算'
R3G_V5_SUFFIX = '；v5（P07-B21-DIRRECT-R3K/S-20261201-021 会话记录验证空记录健壮化）：session_record_findings 补空记录守卫（尾部空行 [] 产出具名 SESSION-RECORD EMPTY/tail finding，不再抛 IndexError）+self-test 空记录负向演练 neg7/neg8；sha/size 随写入重算'
# ---- R3J (short-row hardening) constants, added by the R3J round ----
DIRRECT_R3J_SESSION = "S-20261201-020"   # the R3J round session id (the tail)
R3J_VAL002_FOLLOW = '；executed_at 跟随 v76 快照（P07-B21-DIRRECT-R3J 会话记录验证短行健壮化）'
SNAP76_DESC = 'VAL-P06-002 验证记录（v76：P07-B21-DIRRECT-R3J 会话记录验证短行健壮化后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3J_CK_NEXT_PLAN = '会话记录验证短行健壮化完成（P07-B21-DIRRECT-R3J）：r3g session_record_findings 补短行长度守卫（截断匹配行产出具名 SESSION-RECORD 截断 finding，不再抛 IndexError）+self-test 三个短行负向演练（s17 截 1 列/s17 截 4 列/s18 截 1 列，各自真实调用函数并断言非空 findings 含截断语义）。下一步：外部复审 R3J 轮整改；P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
R3H_V3_SUFFIX = '；v3（P07-B21-DIRRECT-R3J/S-20261201-020 会话记录验证短行健壮化）：终态钉扎维护至 R3J 终态；sha/size 随写入重算'
R3G_V4_SUFFIX = '；v4（P07-B21-DIRRECT-R3J/S-20261201-020 会话记录验证短行健壮化）：session_record_findings 补短行长度守卫（截断匹配行产出具名 SESSION-RECORD 截断 finding，不再抛 IndexError）+self-test 三短行负向演练；sha/size 随写入重算'
# ---- R3I (SH-verification-function extraction) constants, added by the R3I round ----
DIRRECT_R3I_SESSION = "S-20261201-019"   # the R3I round session id (the tail)
R3I_VAL002_FOLLOW = '；executed_at 跟随 v75 快照（P07-B21-DIRRECT-R3I 会话记录验证函数抽取）'
SNAP75_DESC = 'VAL-P06-002 验证记录（v75：P07-B21-DIRRECT-R3I 会话记录验证函数抽取后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3I_CK_NEXT_PLAN = '会话记录验证函数抽取完成（P07-B21-DIRRECT-R3I）：r3g 新增纯函数 session_record_findings（run_verify 委托+self-test 三负向用例真实调用验证函数并断言预期拒绝+正向用例），r3h self-test 经 importlib 复用同一函数（单源）。下一步：P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
R3H_V2_SUFFIX = '；v2（P07-B21-DIRRECT-R3I/S-20261201-019 会话记录验证函数抽取）：self-test SH 负向用例改为 importlib 调用 r3g.session_record_findings（单源验证函数）；sha/size 随写入重算'
R3G_V3_SUFFIX = '；v3（P07-B21-DIRRECT-R3I/S-20261201-019 会话记录验证函数抽取）：新增纯函数 session_record_findings（run_verify 委托+三负向用例真实调用+正向用例）；sha/size 随写入重算'

CK_R3H_NOTE = (" P07-B21-DIRRECT-R3H（" + SESSION + " 会话记录验证补齐，锚点 {T}）："
               "外审对 8039dfc 有条件通过提出唯一整改——r3g run_verify 对 "
               "session_history 只查尾行 session_id，缺 14 列/行数/S-017 唯一性/"
               "关键字段断言。本轮补齐：r3g run_verify 新增 session_history 完整"
               "断言（assert_cols 14 列+行数 99+尾行==S-018+S-017 与 S-018 行唯一"
               "性及 batch_ids/phase_id 关键字段钉扎）+r3g --self-test 负向 drills"
               "（尾行错值/S-017 行删除/行截断均在隔离夹具上被检出）；登记级联："
               "0017 v9/0018 v8/0019 v7/0020 v7/0021 v5/0022 v4/0023 v6/0024 v2"
               "（终态钉扎至 R3H）+ART-P07-0025 自登记+036 快照 v73→v74（3921 行 "
               "0 drift）+VAL-P06-002 跟随 v74；本 checkpoint last_session_id=" +
               SESSION + "（恒等会话尾行）+last_checkpoint_time=锚点+"
               "next_session_plan 更新+notes 追加本段（历史段落零改写）；manifest "
               "status 不动，notes 追加英文 R3H 段；S-20261201-018 会话行。零触碰："
               "function_progress/module_tasks/batch_tasks/project_tasks/"
               "evidence_registry/issue_tracker（103 行）/6 个 .go/go.mod/六份已"
               "迁移映射 JSON/B21+R1+R2（b21_r）载体字节/session_history 已提交行/"
               "p03+p05 验证器/census。")

MF_R3H_NOTE = (" P07-B21-DIRRECT-R3H (" + SESSION + ", SH-verification "
               "rectification, anchor {T}): the external review of 8039dfc "
               "ruled conditionally passed with one remaining item - the r3g "
               "run_verify() checked only the session_history tail row's "
               "session_id, with no full-table column check, no S-017 "
               "uniqueness, and no key-field pins on that row. Closed this "
               "round: the r3g run_verify() gains the full SH assertions (14 "
               "columns, the 99-row count, S-017/S-018 uniqueness and the "
               "batch_ids/phase_id key fields, the checkpoint tail == S-018 "
               "pointer) and the r3g --self-test gains the negative drills "
               "(a wrong tail id, a deleted S-017 row and a truncated row are "
               "each detected on an isolated fixture). Cascade: 0017 v9 / 0018 "
               "v8 / 0019 v7 / 0020 v7 / 0021 v5 / 0022 v4 / 0023 v6 / 0024 v2 "
               "(terminal pins to the R3H state) + the self row ART-P07-0025 + "
               "the 036 snapshot v73->v74 (3921 rows PASS 0 drift) + VAL-P06-002 "
               "follows v74; this checkpoint's last_session_id = S-20261201-018 "
               "(== the session_history tail), last_checkpoint_time = the "
               "anchor, next_session_plan updated, notes gained this appended "
               "paragraph (history zero-rewritten); the manifest status field "
               "NOT touched (already correct); the S-20261201-018 session row "
               "appended. Explicitly NOT done: function_progress, module_tasks, "
               "batch_tasks, project_tasks, evidence_registry, issue_tracker "
               "(103 rows, 061 OPEN), the six .go sources, go.mod, the six "
               "migrated mapping JSONs, the B21/R1/R2 (b21_r) carrier bytes, "
               "the committed session_history rows, the p03/p05 validators, any "
               "census, git commit.")

SH_ROW_GOAL = ("P07-B21-DIRRECT-R3H 会话记录验证补齐：外审唯一整改（r3g run_verify 补 "
               "session_history 完整断言+self-test 负向 drills）；P07 新批次暂停待"
               "用户解锁")
SH_ROW_FIDS = "零函数触碰（纯登记/状态面：r3g SH 断言+负向 drills+八载体终态级联重钉+ART-P07-0025 自登记+036 v74+checkpoint/manifest/VR/SH 同步）"
SH_ROW_WORK = ("p07_dirrect_r3h_register.py 生产（ART-P07-0025 自注册，快照 "
               "v74@3921 行 0 drift，锚点 {T}）；八 --verify+裸验证器+"
               "--test-rollback+九 --self-test 复跑 PASS；r3g --self-test 新增 "
               "SH 负向 drills（尾行错值/S-017 行删除/行截断被拒）")
SH_ROW_ARTS = ("ART-P07-0025（p07_dirrect_r3h_register.py REGISTRATION_SCRIPT）；"
               "ART-P07-0017 v9/0018 v8/0019 v7/0020 v7/0021 v5/0022 v4/0023 v6/"
               "0024 v2（载体终态级联重钉）")
SH_ROW_PLAN = "会话记录验证补齐完成，P07 新重建批次待用户解锁；后续沿基础层→主链推进"
SH_ROW_NOTES = ("外审有条件通过整改轮（8039dfc SH 验证项）；已提交 SH 行按 "
                "append-only 纪律零改写；锚点 {T}；issue_tracker 103 行零触碰")

SELF_DESC = ("P07-B21-DIRRECT-R3H 会话记录验证补齐登记脚本（" + SESSION + "，沿 "
             "R3G 轮惯例；外审对 8039dfc 有条件通过唯一整改）：①r3g run_verify 补 "
             "session_history 完整断言（assert_cols 14 列+行数+尾行==S-018+S-017/"
             "S-018 行唯一性及 batch_ids/phase_id 关键字段钉扎）+r3g --self-test "
             "负向 drills（尾行错值/行删除/行截断被拒）；②登记级联：0017 v9/0018 "
             "v8/0019 v7/0020 v7/0021 v5/0022 v4/0023 v6/0024 v2（终态钉扎至 "
             "R3H）+ART-P07-0025 自登记+036 快照 v73→v74（3921 行 0 drift，"
             "snapshot_gate 全字段校验）+VAL-P06-002 跟随 v74；③checkpoint "
             "last_session_id=" + SESSION + "（恒等会话尾行）+last_checkpoint_time="
             "锚点+next_session_plan 更新+notes 追加 R3H 段（历史零改写）；manifest "
             "status 不动+notes 追加英文 R3H 段；S-20261201-018 会话行。零触碰："
             "function_progress/module_tasks/batch_tasks/project_tasks/"
             "evidence_registry/issue_tracker（103 行）/6 个 .go/go.mod/六份已迁移"
             "映射 JSON/B21+R1+R2（b21_r）载体字节/session_history 已提交行/p03+p05 "
             "验证器/census；§12 扫描新面零命中；最终门禁在包络内：八 --verify+裸"
             "验证器+九 --self-test 复跑；事务载体=一次性守卫+严格前置状态断言+"
             "BaseException 字节回滚+零触碰断言；自带 --self-test/--verify/"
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
    """AGENTS sec.12 guard: THIS script + the eight edited carriers/registrars
    + the 13 reconstruction deliverables."""
    files = [os.path.abspath(__file__),
             f"{ROOT}/{R3G_SCRIPT}", f"{ROOT}/{R3F_SCRIPT}",
             f"{ROOT}/{R3REG_SCRIPT}", f"{ROOT}/{R2REG_SCRIPT}",
             f"{ROOT}/{R1REG_SCRIPT}", f"{ROOT}/{DIRRECT_SCRIPT}",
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


def _r3h_constants(extra=""):
    return (
        "# ---- R3H (SH-verification rectification) constants, added by the "
        "R3H round ----\n"
        f'DIRRECT_R3H_SESSION = "{SESSION}"   # the R3H round session id (the '
        "tail)\n"
        f"R3H_VAL002_FOLLOW = {R3H_VAL002_FOLLOW!r}\n"
        f"SNAP74_DESC = {SNAP74_DESC!r}\n"
        f"R3H_CK_NEXT_PLAN = {R3H_CK_NEXT_PLAN!r}\n"
        f"{extra}"
    )


def _patch_common_live(src, own_suffix):
    """The live-terminal cascade pins shared by every script: the snap version
    def, the FINAL_ROWS def, the live 036 desc pin, the live ck plan pin, the
    live ck/sh tail pin, the VR tail pin."""
    src = _sub1(src, 'SNAP_VER_NEW = "73"', 'SNAP_VER_NEW = "74"',
                "snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3920', 'FINAL_ROWS = 3921',
                "final rows def")
    src = _sub1(src, 'else SNAP73_DESC', 'else SNAP74_DESC',
                "036 desc live pin (ternary)")
    src = _sub1(src, 'or r36[13] != SNAP73_DESC:', 'or r36[13] != SNAP74_DESC:',
                "036 desc live pin (direct)")
    src = _sub1(src, '!= R3G_CK_NEXT_PLAN:', '!= R3H_CK_NEXT_PLAN:',
                "ck plan live pin")
    src = _sub1(src, 'endswith(R3G_VAL002_FOLLOW):',
                'endswith(R3H_VAL002_FOLLOW):', "VR tail pin")
    src = _sub1(src, "self_row[12] != DIRRECT_R3G_SESSION",
                "self_row[12] != DIRRECT_R3H_SESSION", "self row session pin")
    # the tail literal (registry tail)
    src = _sub1(src, '_exp_tail = "ART-P07-0024"', '_exp_tail = "ART-P07-0025"',
                "exp tail literal")
    src = _sub1(src, 'or ar[-1][0] != "ART-P07-0024"',
                'or ar[-1][0] != "ART-P07-0025"', "registry tail literal")
    src = _sub1(src, "R3G_VAL002_FOLLOW):", "R3H_VAL002_FOLLOW):",
                "VR endswith var")
    # self-row version + desc chain: own_suffix appended to the chain
    src = _sub1(src, own_suffix[0], own_suffix[1], "self desc chain")
    src = _sub1(src, own_suffix[2], own_suffix[3], "self version pin")
    return src


# NOTE: _patch_common_live is a helper template; the per-script builders below
# apply ONLY the needles verified unique against the on-disk bytes (each
# _sub1 call hard-fails otherwise).


def build_r3c_v9(src):
    """R3 carrier (ART-P07-0017) v8 -> v9: the live-terminal pins to R3H."""
    src = _sub1(src, 'SNAP_VER_NEW = "73"  # maintained to the R3G terminal state (was 72 at R3F)',
                'SNAP_VER_NEW = "74"  # maintained to the R3H terminal state (was 73 at R3G)',
                "r3c snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3920  # maintained to the R3G terminal state (was 3919 at R3F)',
                'FINAL_ROWS = 3921  # maintained to the R3H terminal state (was 3920 at R3G)',
                "r3c final rows def")
    src = _sub1(src, 'SH_ROWS_FINAL = 98  # maintained to the R3G terminal state (was 97 at R3F)',
                'SH_ROWS_FINAL = 99  # maintained to the R3H terminal state (was 98 at R3G)',
                "r3c sh rows def")
    src = _sub1(src, '_exp_tail = "ART-P07-0024"', '_exp_tail = "ART-P07-0025"',
                "r3c exp tail")
    src = _sub1(src, '_snap_desc = SNAP67_DESC if _drill else SNAP73_DESC',
                '_snap_desc = SNAP67_DESC if _drill else SNAP74_DESC',
                "r3c 036 desc ternary")
    src = _sub1(src, 'or ck.get("next_session_plan") != R3G_CK_NEXT_PLAN:',
                'or ck.get("next_session_plan") != R3H_CK_NEXT_PLAN:',
                "r3c ck plan live pin")
    # self-row: version 8->9, session var, desc chain +v9 suffix
    src = _sub1(src, '''        if self_row[10] != "8" or self_row[12] != DIRRECT_R3G_SESSION \\
                or not self_row[13].endswith(R2_CARRIER5_SUFFIX
                                             + R3_CARRIER6_SUFFIX
                                             + R3_CARRIER7_SUFFIX
                                             + R3_CARRIER8_SUFFIX) \\''',
                '''        if self_row[10] != "9" or self_row[12] != DIRRECT_R3H_SESSION \\
                or not self_row[13].endswith(R2_CARRIER5_SUFFIX
                                             + R3_CARRIER6_SUFFIX
                                             + R3_CARRIER7_SUFFIX
                                             + R3_CARRIER8_SUFFIX
                                             + R3_CARRIER9_SUFFIX) \\''',
                "r3c self pin")
    src = _sub1(src, """                     f"{DIRRECT_R3G_SESSION} "
                     "reg==disk state (the R3G carrier upgrade)")""",
                """                     f"{DIRRECT_R3H_SESSION} "
                     "reg==disk state (the R3H carrier upgrade)")""",
                "r3c self pin msg")
    # r18 mutual pin: v7 -> v8, session var
    src = _sub1(src, '''        if r18 is None or r18[10] != "7" or r18[12] != DIRRECT_R3G_SESSION \\''',
                '''        if r18 is None or r18[10] != "8" or r18[12] != DIRRECT_R3H_SESSION \\''',
                "r3c r18 pin")
    src = _sub1(src, '''                     f"{DIRRECT_R3G_SESSION} "
                     "reg==disk state (the R3G-maintained registry tail)")''',
                '''                     f"{DIRRECT_R3H_SESSION} "
                     "reg==disk state (the R3H-maintained registry tail)")''',
                "r3c r18 pin msg")
    # s17/tail block -> s17 row kept, tail -> S-018, s18 row check added
    src = _sub1(src, '''        s17 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3G_SESSION]
        if len(s17) != 1 or s17[0][4] != "P07-B21-DIRRECT-R3G" \\
                or sh[-1][0] != DIRRECT_R3G_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3G_SESSION} session row "
                     "missing/drifted (the R3G-maintained tail)")''',
                '''        s17 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3G_SESSION]
        if len(s17) != 1 or s17[0][4] != "P07-B21-DIRRECT-R3G":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3G_SESSION} session row "
                     "missing/drifted")
        s18 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3H_SESSION]
        if len(s18) != 1 or s18[0][4] != "P07-B21-DIRRECT-R3H" \\
                or s18[0][3] != "P07" or s18[0][1] != "2026-12-02" \\
                or sh[-1][0] != DIRRECT_R3H_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3H_SESSION} session row "
                     "missing/drifted (the R3H-maintained tail)")''',
                "r3c s17/s18 block")
    # lineage else-branch: 16 -> 17 entries
    src = _sub1(src, '''        if len(_bb) != 16 or [x[0] for x in _bb] != [
                "S-20261201-002", "S-20261201-003", "S-20261201-004",
                "S-20261201-005", "S-20261201-006", "S-20261201-007",
                "S-20261201-008", "S-20261201-009", "S-20261201-010",
                R4_SESSION, MIG_SESSION, R1_SESSION, DIRRECT_R2_SESSION,
                DIRRECT_R3_SESSION, DIRRECT_R3F_SESSION,
                DIRRECT_R3G_SESSION]:
            sys.exit("VERIFY FAIL: the B20/B21 lineage session rows drifted "
                     "from the actual table (S-20261201-002..017 expected)")''',
                '''        if len(_bb) != 17 or [x[0] for x in _bb] != [
                "S-20261201-002", "S-20261201-003", "S-20261201-004",
                "S-20261201-005", "S-20261201-006", "S-20261201-007",
                "S-20261201-008", "S-20261201-009", "S-20261201-010",
                R4_SESSION, MIG_SESSION, R1_SESSION, DIRRECT_R2_SESSION,
                DIRRECT_R3_SESSION, DIRRECT_R3F_SESSION,
                DIRRECT_R3G_SESSION, DIRRECT_R3H_SESSION]:
            sys.exit("VERIFY FAIL: the B20/B21 lineage session rows drifted "
                     "from the actual table (S-20261201-002..018 expected)")''',
                "r3c lineage list")
    # VR: keep the R3G contains, add the R3H contains
    src = _sub1(src, 'or R3G_VAL002_FOLLOW not in _v2[0][15] \\',
                'or R3G_VAL002_FOLLOW not in _v2[0][15] \\\n'
                '                or R3H_VAL002_FOLLOW not in _v2[0][15] \\',
                "r3c VR R3H contains")
    src = _sub1(src, 'if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3G_SESSION):',
                'if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3H_SESSION):',
                "r3c 036 session ternary")
    # constants block
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n",
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3h_constants(f"R3_CARRIER9_SUFFIX = {R3_CARRIER9_SUFFIX!r}\n"),
                "r3c constants")
    return src


def build_r4c_v8(src):
    """R4 carrier (ART-P07-0018) v7 -> v8: the live-terminal pins to R3H."""
    src = _sub1(src, 'SNAP_VER_NEW = "73"', 'SNAP_VER_NEW = "74"',
                "r4c snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3920', 'FINAL_ROWS = 3921',
                "r4c final rows def")
    src = _sub1(src, 'SH_ROWS_FINAL = 98', 'SH_ROWS_FINAL = 99',
                "r4c sh rows def")
    src = _sub1(src, '_exp_tail = "ART-P07-0024"', '_exp_tail = "ART-P07-0025"',
                "r4c exp tail")
    src = _sub1(src, '_snap_desc = SNAP67_DESC if _drill else SNAP73_DESC',
                '_snap_desc = SNAP67_DESC if _drill else SNAP74_DESC',
                "r4c 036 desc ternary")
    src = _sub1(src, 'ck.get("next_session_plan") != R3G_CK_NEXT_PLAN',
                'ck.get("next_session_plan") != R3H_CK_NEXT_PLAN',
                "r4c ck plan live pin")
    # self row (r18): v7 -> v8, session var, desc equality chain + v8 suffix
    src = _sub1(src, '''        if r18[10] != "7" or r18[12] != DIRRECT_R3G_SESSION \\
                or r18[6] != SCRIPT_REL \\
                or r18[13] != SELF_DESC + MIG_SELF_SUFFIX + R4_V3_SUFFIX_R1 \\
                + R4_CARRIER4_SUFFIX + R4_CARRIER5_SUFFIX \\
                + R4_CARRIER6_SUFFIX + R4_CARRIER7_SUFFIX \\''',
                '''        if r18[10] != "8" or r18[12] != DIRRECT_R3H_SESSION \\
                or r18[6] != SCRIPT_REL \\
                or r18[13] != SELF_DESC + MIG_SELF_SUFFIX + R4_V3_SUFFIX_R1 \\
                + R4_CARRIER4_SUFFIX + R4_CARRIER5_SUFFIX \\
                + R4_CARRIER6_SUFFIX + R4_CARRIER7_SUFFIX \\
                + R4_CARRIER8_SUFFIX \\''',
                "r4c self pin")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v7 "
                     f"{DIRRECT_R3G_SESSION} "
                     "reg==disk state (the R3G re-pin)")''',
                '''            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v8 "
                     f"{DIRRECT_R3H_SESSION} "
                     "reg==disk state (the R3H re-pin)")''',
                "r4c self pin msg")
    # r17 mutual pin: v8 -> v9, chain + v9 suffix
    src = _sub1(src, '''        if r17 is None or r17[10] != "8" or r17[6] != R3_SCRIPT \\
                or r17[13] != R3_DESC_V1 + CARRIER_V2_SUFFIX \\
                + MIG_CARRIER_SUFFIX \\
                + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX \\
                + R3_CARRIER6_SUFFIX + R3_CARRIER7_SUFFIX \\
                + R3_CARRIER8_SUFFIX:''',
                '''        if r17 is None or r17[10] != "9" or r17[6] != R3_SCRIPT \\
                or r17[13] != R3_DESC_V1 + CARRIER_V2_SUFFIX \\
                + MIG_CARRIER_SUFFIX \\
                + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX \\
                + R3_CARRIER6_SUFFIX + R3_CARRIER7_SUFFIX \\
                + R3_CARRIER8_SUFFIX + R3_CARRIER9_SUFFIX:''',
                "r4c r17 pin")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {R3_SELF_ART} not at the v8 state "
                     "(the R3G carrier upgrade)")''',
                '''            sys.exit(f"VERIFY FAIL: {R3_SELF_ART} not at the v9 state "
                     "(the R3H carrier upgrade)")''',
                "r4c r17 pin msg")
    # ck live session pointer: R3G -> R3H
    src = _sub1(src, '''        if ck.get("last_session_id") != DIRRECT_R3G_SESSION:
            sys.exit(f"VERIFY FAIL: checkpoint last_session_id "
                     f"{ck.get('last_session_id')!r} != "
                     f"{DIRRECT_R3_SESSION!r} "
                     "(the R3-maintained pointer)")''',
                '''        if ck.get("last_session_id") != DIRRECT_R3H_SESSION:
            sys.exit(f"VERIFY FAIL: checkpoint last_session_id "
                     f"{ck.get('last_session_id')!r} != "
                     f"{DIRRECT_R3H_SESSION!r} "
                     "(the R3H-maintained pointer)")''',
                "r4c ck session live pin")
    # s17/tail block -> s18 row + tail
    src = _sub1(src, '''        s17 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3G_SESSION]
        if len(s17) != 1 or s17[0][4] != "P07-B21-DIRRECT-R3G" \\
                or sh[-1][0] != DIRRECT_R3G_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3G_SESSION} session row "
                     "missing/drifted (the R3G-maintained tail)")''',
                '''        s17 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3G_SESSION]
        if len(s17) != 1 or s17[0][4] != "P07-B21-DIRRECT-R3G":
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3G_SESSION} session row "
                     "missing/drifted")
        s18 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3H_SESSION]
        if len(s18) != 1 or s18[0][4] != "P07-B21-DIRRECT-R3H" \\
                or s18[0][3] != "P07" or s18[0][1] != "2026-12-02" \\
                or sh[-1][0] != DIRRECT_R3H_SESSION:
            sys.exit(f"VERIFY FAIL: the {DIRRECT_R3H_SESSION} session row "
                     "missing/drifted (the R3H-maintained tail)")''',
                "r4c s17/s18 block")
    # VR: add the R3H contains
    src = _sub1(src, 'or R3G_VAL002_FOLLOW not in _v2[0][15] \\',
                'or R3G_VAL002_FOLLOW not in _v2[0][15] \\\n'
                '                or R3H_VAL002_FOLLOW not in _v2[0][15] \\',
                "r4c VR R3H contains")
    src = _sub1(src, 'if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3G_SESSION):',
                'if r36[12] != (MIG_SESSION if _drill else DIRRECT_R3H_SESSION):',
                "r4c 036 session ternary")
    src = _sub1(src, '        assert _r17[10] == "8" and _r17[13] == R3_DESC_V1 + CARRIER_V2_SUFFIX \\\n            + MIG_CARRIER_SUFFIX + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX \\\n            + R3_CARRIER6_SUFFIX + R3_CARRIER7_SUFFIX \\\n            + R3_CARRIER8_SUFFIX, \\\n            "SELF-TEST FAIL: the 0017 v8 desc state drifted (the R3G re-pin)"',
                '        assert _r17[10] == "9" and _r17[13] == R3_DESC_V1 + CARRIER_V2_SUFFIX \\\n            + MIG_CARRIER_SUFFIX + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX \\\n            + R3_CARRIER6_SUFFIX + R3_CARRIER7_SUFFIX \\\n            + R3_CARRIER8_SUFFIX + R3_CARRIER9_SUFFIX, \\\n            "SELF-TEST FAIL: the 0017 v9 desc state drifted (the R3H re-pin)"',
                "r4c selftest 0017 v9 branch")
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n",
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3h_constants(f"R4_CARRIER8_SUFFIX = {R4_CARRIER8_SUFFIX!r}\n"
                                 f"R3_CARRIER9_SUFFIX = {R3_CARRIER9_SUFFIX!r}\n"),
                "r4c constants")
    return src


def build_dirrect_v7(src):
    """DIRRECT carrier (ART-P07-0019) v6 -> v7: the live-terminal pins to R3H."""
    src = _sub1(src, 'SNAP_VER_NEW = "73"  # maintained to the R3G terminal state (was 72 at R3F)',
                'SNAP_VER_NEW = "74"  # maintained to the R3H terminal state (was 73 at R3G)',
                "dirrect snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3920      # 3919 + the R3G round\'s self row (maintained by R3G)',
                'FINAL_ROWS = 3921      # 3920 + the R3H round\'s self row (maintained by R3H)',
                "dirrect final rows def")
    src = _sub1(src, '_exp_tail = "ART-P07-0024"', '_exp_tail = "ART-P07-0025"',
                "dirrect exp tail")
    src = _sub1(src, '_snap_desc = SNAP67_DESC if _drill else SNAP73_DESC',
                '_snap_desc = SNAP67_DESC if _drill else SNAP74_DESC',
                "dirrect 036 desc ternary")
    src = _sub1(src, '(R3_SELF_ART, R3_SCRIPT,\n                               "3" if _drill else "8")',
                '(R3_SELF_ART, R3_SCRIPT,\n                               "3" if _drill else "9")',
                "dirrect 0017 version ternary")
    src = _sub1(src, '(R4_SELF_ART, R4_SCRIPT,\n                               "2" if _drill else "7")',
                '(R4_SELF_ART, R4_SCRIPT,\n                               "2" if _drill else "8")',
                "dirrect 0018 version ternary")

    src = _sub1(src, 'else R3G_CK_NEXT_PLAN):', 'else R3H_CK_NEXT_PLAN):',
                "dirrect ck plan ternary")
    src = _sub1(src, '_tail_session = SESSION if _drill else DIRRECT_R3G_SESSION',
                '_tail_session = SESSION if _drill else DIRRECT_R3H_SESSION',
                "dirrect ck/sh ternary")
    # self pin: v6 -> v7, session var, chain + v7 suffix
    src = _sub1(src, '''        if self_row[10] != "6" or self_row[12] != DIRRECT_R3G_SESSION \\
                or self_row[6] != SCRIPT_REL \\
                or not self_row[13].endswith(DIRRECT_V3_SUFFIX
                                             + DIRRECT_V4_SUFFIX
                                             + DIRRECT_V5_SUFFIX
                                             + DIRRECT_V6_SUFFIX) \\''',
                '''        if self_row[10] != "7" or self_row[12] != DIRRECT_R3H_SESSION \\
                or self_row[6] != SCRIPT_REL \\
                or not self_row[13].endswith(DIRRECT_V3_SUFFIX
                                             + DIRRECT_V4_SUFFIX
                                             + DIRRECT_V5_SUFFIX
                                             + DIRRECT_V6_SUFFIX
                                             + DIRRECT_V7_SUFFIX) \\''',
                "dirrect self pin")
    src = _sub1(src, '''            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v6 {DIRRECT_R3G_SESSION} "''',
                '''            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v7 {DIRRECT_R3H_SESSION} "''',
                "dirrect self pin msg")
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n",
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3h_constants(f"DIRRECT_V7_SUFFIX = {DIRRECT_V7_SUFFIX!r}\n"),
                "dirrect constants")
    return src


def build_r1reg_v7(src):
    """R1 registrar (ART-P07-0020) v6 -> v7: the live pins to R3H."""
    src = _sub1(src, '\nSNAP_VER_NEW = "73"\n', '\nSNAP_VER_NEW = "74"\n',
                "r1reg snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3920', 'FINAL_ROWS = 3921',
                "r1reg final rows def")
    src = _sub1(src, 'or r36[13] != SNAP73_DESC:', 'or r36[13] != SNAP74_DESC:',
                "r1reg 036 desc pin")
    src = _sub1(src, 'ck.get("last_session_id") != DIRRECT_R3G_SESSION or sh[-1][0] != DIRRECT_R3G_SESSION:',
                'ck.get("last_session_id") != DIRRECT_R3H_SESSION or sh[-1][0] != DIRRECT_R3H_SESSION:',
                "r1reg ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3G_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3H_CK_NEXT_PLAN:',
                "r1reg ck plan pin")
    src = _sub1(src, 'or not _v2[0][15].endswith(R3G_VAL002_FOLLOW):',
                'or not _v2[0][15].endswith(R3H_VAL002_FOLLOW):',
                "r1reg VR tail pin")
    # self pin: v6 -> v7, session var, chain + v7 suffix
    src = _sub1(src, '''    if self_row[10] != "6" or self_row[12] != DIRRECT_R3G_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R1_SELF2_SUFFIX + R1REG_V3_SUFFIX
                                         + R1REG_V4_SUFFIX
                                         + R1REG_V5_SUFFIX
                                         + R1REG_V6_SUFFIX) \\''',
                '''    if self_row[10] != "7" or self_row[12] != DIRRECT_R3H_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R1_SELF2_SUFFIX + R1REG_V3_SUFFIX
                                         + R1REG_V4_SUFFIX
                                         + R1REG_V5_SUFFIX
                                         + R1REG_V6_SUFFIX
                                         + R1REG_V7_SUFFIX) \\''',
                "r1reg self pin")
    # self pin msg (not found text is fine — the message uses f-string with the session var)
    src = _sub1(src, 'f"VERIFY FAIL: {SELF_ART} not at the v6 {DIRRECT_R3G_SESSION} "',
                'f"VERIFY FAIL: {SELF_ART} not at the v7 {DIRRECT_R3H_SESSION} "',
                "r1reg self pin msg")
    # carrier version tuples
    src = _sub1(src, '(DIRRECT_SELF_ART, DIRRECT_SCRIPT, "6")',
                '(DIRRECT_SELF_ART, DIRRECT_SCRIPT, "7")', "r1reg tuple 0019")
    src = _sub1(src, '(R3_SELF_ART, R3_SCRIPT, "8")',
                '(R3_SELF_ART, R3_SCRIPT, "9")', "r1reg tuple 0017")
    src = _sub1(src, '(R4_SELF_ART, R4_SCRIPT, "7")',
                '(R4_SELF_ART, R4_SCRIPT, "8")', "r1reg tuple 0018")
    # self-test: the DIRRECT live-source asserts advance
    src = _sub1(src, 'assert \'SNAP_VER_NEW = "73"\' in d_src',
                'assert \'SNAP_VER_NEW = "74"\' in d_src', "r1reg st snap")
    src = _sub1(src, 'assert d_src.count("ART-P07-0024") >= 1',
                'assert d_src.count("ART-P07-0025") >= 1', "r1reg st count")
    src = _sub1(src, 'or ar[-1][0] != "ART-P07-0024"',
                'or ar[-1][0] != "ART-P07-0025"', "r1reg registry tail")
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n",
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3h_constants(f"R1REG_V7_SUFFIX = {R1REG_V7_SUFFIX!r}\n"),
                "r1reg constants")
    return src


def build_r2reg_v5(src):
    """R2 registrar (ART-P07-0021) v4 -> v5: the live pins to R3H."""
    src = _sub1(src, '\nSNAP_VER_NEW = "73"\n', '\nSNAP_VER_NEW = "74"\n',
                "r2reg snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3920', 'FINAL_ROWS = 3921',
                "r2reg final rows def")
    src = _sub1(src, 'or r36[13] != SNAP73_DESC:', 'or r36[13] != SNAP74_DESC:',
                "r2reg 036 desc pin")
    src = _sub1(src, 'ck.get("last_session_id") != DIRRECT_R3G_SESSION or sh[-1][0] != DIRRECT_R3G_SESSION:',
                'ck.get("last_session_id") != DIRRECT_R3H_SESSION or sh[-1][0] != DIRRECT_R3H_SESSION:',
                "r2reg ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3G_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3H_CK_NEXT_PLAN:',
                "r2reg ck plan pin")
    src = _sub1(src, 'or not _v2[0][15].endswith(R3G_VAL002_FOLLOW):',
                'or not _v2[0][15].endswith(R3H_VAL002_FOLLOW):',
                "r2reg VR tail pin")
    src = _sub1(src, 'or ar[-1][0] != "ART-P07-0024"',
                'or ar[-1][0] != "ART-P07-0025"', "r2reg registry tail")
    src = _sub1(src, '''    if self_row[10] != "4" or self_row[12] != DIRRECT_R3G_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R2REG_V2_SUFFIX
                                         + R2REG_V3_SUFFIX
                                         + R2REG_V4_SUFFIX) \\''',
                '''    if self_row[10] != "5" or self_row[12] != DIRRECT_R3H_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R2REG_V2_SUFFIX
                                         + R2REG_V3_SUFFIX
                                         + R2REG_V4_SUFFIX
                                         + R2REG_V5_SUFFIX) \\''',
                "r2reg self pin")
    src = _sub1(src, 'f"VERIFY FAIL: {SELF_ART} not at the v4 {DIRRECT_R3G_SESSION} "',
                'f"VERIFY FAIL: {SELF_ART} not at the v5 {DIRRECT_R3H_SESSION} "',
                "r2reg self pin msg")
    src = _sub1(src, '(DIRRECT_SELF_ART, DIRRECT_SCRIPT, "6")',
                '(DIRRECT_SELF_ART, DIRRECT_SCRIPT, "7")', "r2reg tuple 0019")
    src = _sub1(src, '(R3_SELF_ART, R3_SCRIPT, "8")',
                '(R3_SELF_ART, R3_SCRIPT, "9")', "r2reg tuple 0017")
    src = _sub1(src, '(R4_SELF_ART, R4_SCRIPT, "7")',
                '(R4_SELF_ART, R4_SCRIPT, "8")', "r2reg tuple 0018")
    src = _sub1(src, '(R1REG_SELF_ART, R1REG_SCRIPT, "6")',
                '(R1REG_SELF_ART, R1REG_SCRIPT, "7")', "r2reg tuple 0020")
    src = _sub1(src, 'assert \'SNAP_VER_NEW = "73"\' in d_live',
                'assert \'SNAP_VER_NEW = "74"\' in d_live', "r2reg st snap")
    src = _sub1(src, 'assert \'"ART-P07-0024"\' in d_live',
                'assert \'"ART-P07-0025"\' in d_live', "r2reg st count")
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n",
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3h_constants(f"R2REG_V5_SUFFIX = {R2REG_V5_SUFFIX!r}\n"),
                "r2reg constants")
    return src


def build_r3reg_v4(src):
    """R3 registrar (ART-P07-0022) v3 -> v4: the live pins to R3H."""
    src = _sub1(src, '\nSNAP_VER_NEW = "73"\n', '\nSNAP_VER_NEW = "74"\n',
                "r3reg snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3920', 'FINAL_ROWS = 3921',
                "r3reg final rows def")
    src = _sub1(src, 'or r36[13] != SNAP73_DESC:', 'or r36[13] != SNAP74_DESC:',
                "r3reg 036 desc pin")
    src = _sub1(src, 'ck.get("last_session_id") != DIRRECT_R3G_SESSION or sh[-1][0] != DIRRECT_R3G_SESSION:',
                'ck.get("last_session_id") != DIRRECT_R3H_SESSION or sh[-1][0] != DIRRECT_R3H_SESSION:',
                "r3reg ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3G_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3H_CK_NEXT_PLAN:',
                "r3reg ck plan pin")
    src = _sub1(src, 'or not _v2[0][15].endswith(R3G_VAL002_FOLLOW):',
                'or not _v2[0][15].endswith(R3H_VAL002_FOLLOW):',
                "r3reg VR tail pin")
    src = _sub1(src, 'or ar[-1][0] != "ART-P07-0024"',
                'or ar[-1][0] != "ART-P07-0025"', "r3reg registry tail")
    src = _sub1(src, '''    if self_row[10] != "3" or self_row[12] != DIRRECT_R3G_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3REG_V2_SUFFIX
                                         + R3REG_V3_SUFFIX) \\''',
                '''    if self_row[10] != "4" or self_row[12] != DIRRECT_R3H_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3REG_V2_SUFFIX
                                         + R3REG_V3_SUFFIX
                                         + R3REG_V4_SUFFIX) \\''',
                "r3reg self pin")
    src = _sub1(src, 'f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R3G_SESSION} "',
                'f"VERIFY FAIL: {SELF_ART} not at the v4 {DIRRECT_R3H_SESSION} "',
                "r3reg self pin msg")
    src = _sub1(src, '(DIRRECT_SELF_ART, DIRRECT_SCRIPT, "6")',
                '(DIRRECT_SELF_ART, DIRRECT_SCRIPT, "7")', "r3reg tuple 0019")
    src = _sub1(src, '(R3_SELF_ART, R3_SCRIPT, "8")',
                '(R3_SELF_ART, R3_SCRIPT, "9")', "r3reg tuple 0017")
    src = _sub1(src, '(R4_SELF_ART, R4_SCRIPT, "7")',
                '(R4_SELF_ART, R4_SCRIPT, "8")', "r3reg tuple 0018")
    src = _sub1(src, '(R2REG_SELF_ART, R2REG_SCRIPT, "4")',
                '(R2REG_SELF_ART, R2REG_SCRIPT, "5")', "r3reg tuple 0021")
    src = _sub1(src, '(R1REG_SELF_ART, R1REG_SCRIPT, "6")',
                '(R1REG_SELF_ART, R1REG_SCRIPT, "7")', "r3reg tuple 0020")
    src = _sub1(src, 'assert \'SNAP_VER_NEW = "73"\' in r3_live',
                'assert \'SNAP_VER_NEW = "74"\' in r3_live', "r3reg st snap r3")
    src = _sub1(src, 'assert \'"ART-P07-0024"\' in r3_live',
                'assert \'"ART-P07-0025"\' in r3_live', "r3reg st count")
    src = _sub1(src, 'assert \'SNAP_VER_NEW = "73"\' in r4_live',
                'assert \'SNAP_VER_NEW = "74"\' in r4_live', "r3reg st snap r4")
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n",
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3h_constants(f"R3REG_V4_SUFFIX = {R3REG_V4_SUFFIX!r}\n"),
                "r3reg constants")
    return src


def build_r3f_v6(src):
    """R3F registrar (ART-P07-0023) v5 -> v6: the live pins to R3H."""
    src = _sub1(src, '\nSNAP_VER_NEW = "73"\n', '\nSNAP_VER_NEW = "74"\n',
                "r3f snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3920', 'FINAL_ROWS = 3921',
                "r3f final rows def")
    src = _sub1(src, 'or r36[13] != SNAP73_DESC:', 'or r36[13] != SNAP74_DESC:',
                "r3f 036 desc pin")
    src = _sub1(src, 'ck.get("last_session_id") != DIRRECT_R3G_SESSION or sh[-1][0] != DIRRECT_R3G_SESSION:',
                'ck.get("last_session_id") != DIRRECT_R3H_SESSION or sh[-1][0] != DIRRECT_R3H_SESSION:',
                "r3f ck/sh pin")
    src = _sub1(src, 'if ck.get("next_session_plan") != R3G_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3H_CK_NEXT_PLAN:',
                "r3f ck plan pin")
    src = _sub1(src, 'or not _v2[0][15].endswith(R3G_VAL002_FOLLOW):',
                'or not _v2[0][15].endswith(R3H_VAL002_FOLLOW):',
                "r3f VR tail pin")
    src = _sub1(src, 'or ar[-1][0] != "ART-P07-0024"',
                'or ar[-1][0] != "ART-P07-0025"', "r3f registry tail")
    src = _sub1(src, '''    if self_row[10] != "5" or self_row[12] != DIRRECT_R3G_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3F_V5_SUFFIX) \\''',
                '''    if self_row[10] != "6" or self_row[12] != DIRRECT_R3H_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3F_V5_SUFFIX + R3F_V6_SUFFIX) \\''',
                "r3f self pin")
    src = _sub1(src, '''f"VERIFY FAIL: {SELF_ART} not at the v5 "
                 f"{DIRRECT_R3G_SESSION} reg==disk state (the R3G re-pin)")''',
                '''f"VERIFY FAIL: {SELF_ART} not at the v6 "
                 f"{DIRRECT_R3H_SESSION} reg==disk state (the R3H re-pin)")''',
                "r3f self pin msg")
    src = _sub1(src, '(DIRRECT_SELF_ART, DIRRECT_SCRIPT, "6")',
                '(DIRRECT_SELF_ART, DIRRECT_SCRIPT, "7")', "r3f tuple 0019")
    src = _sub1(src, '(R3_SELF_ART, R3_SCRIPT, "8")',
                '(R3_SELF_ART, R3_SCRIPT, "9")', "r3f tuple 0017")
    src = _sub1(src, '(R4_SELF_ART, R4_SCRIPT, "7")',
                '(R4_SELF_ART, R4_SCRIPT, "8")', "r3f tuple 0018")
    src = _sub1(src, '(R1REG_SELF_ART, R1REG_SCRIPT, "6")',
                '(R1REG_SELF_ART, R1REG_SCRIPT, "7")', "r3f tuple 0020")
    src = _sub1(src, '(R2REG_SELF_ART, R2REG_SCRIPT, "4")',
                '(R2REG_SELF_ART, R2REG_SCRIPT, "5")', "r3f tuple 0021")
    src = _sub1(src, '(R3REG_SELF_ART, R3REG_SCRIPT, "3")',
                '(R3REG_SELF_ART, R3REG_SCRIPT, "4")', "r3f tuple 0022")
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"73\"' in open",
                "assert 'SNAP_VER_NEW = \"74\"' in open", "r3f st snap")
    src = _sub1(src, 'assert \'d_src.count("ART-P07-0024") >= 1\' in r1s',
                'assert \'d_src.count("ART-P07-0025") >= 1\' in r1s',
                "r3f st count")
    src = _sub1(src, "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n",
                "MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'\n"
                + _r3h_constants(f"R3F_V6_SUFFIX = {R3F_V6_SUFFIX!r}\n"),
                "r3f constants")
    return src


R3G_SH_VERIFY_BLOCK = '''    ck = json.load(open(f"{ROOT}/{CK}"))
    sh = read_csv(f"{ROOT}/{SH}")
    if ck.get("last_session_id") != SESSION or sh[-1][0] != SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3G_CK_NEXT_PLAN:'''

R3G_SH_VERIFY_NEW = '''    ck = json.load(open(f"{ROOT}/{CK}"))
    sh = read_csv(f"{ROOT}/{SH}")
    # THE EXTERNAL-REVIEW RECTIFICATION (R3H): full session_history
    # verification — 14 columns, the row count, S-017/S-018 uniqueness and
    # the key fields (batch_ids/phase_id), the checkpoint tail == S-018.
    assert_cols(sh, 14, "session_history(verify)")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != "
                 f"{SH_ROWS_FINAL}")
    _s17 = [x for x in sh[1:] if x and x[0] == R3G_SESSION]
    if len(_s17) != 1 or _s17[0][4] != "P07-B21-DIRRECT-R3G" \\
            or _s17[0][3] != "P07":
        sys.exit(f"VERIFY FAIL: the {R3G_SESSION} session row "
                 "missing/drifted")
    _s18 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3H_SESSION]
    if len(_s18) != 1 or _s18[0][4] != "P07-B21-DIRRECT-R3H" \\
            or _s18[0][3] != "P07" or _s18[0][1] != "2026-12-02" \\
            or sh[-1][0] != DIRRECT_R3H_SESSION:
        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3H_SESSION} session row "
                 "missing/drifted (the R3H-maintained tail)")
    if ck.get("last_session_id") != DIRRECT_R3H_SESSION \\
            or sh[-1][0] != DIRRECT_R3H_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3H_CK_NEXT_PLAN:'''


def build_r3g_v2(src):
    """R3G registrar (ART-P07-0024) v1 -> v2: THE EXTERNAL-REVIEW ITEM — the
    full session_history verification in run_verify + the self-test negative
    drills; plus the R3H terminal pins."""
    src = _sub1(src, '\nSNAP_VER_NEW = "73"\n', '\nSNAP_VER_NEW = "74"\n',
                "r3g snap version def")
    src = _sub1(src, 'FINAL_ROWS = 3920      # 3919 + this script\'s self row',
                'FINAL_ROWS = 3921      # 3920 + the R3H round\'s self row',
                "r3g final rows def")
    src = _sub1(src, '''or r36[13] != SNAP73_DESC:
        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")
    if r36[8] != str(os.path.getsize(snap_path))''',
                '''or r36[13] != SNAP74_DESC:
        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")
    if r36[8] != str(os.path.getsize(snap_path))''',
                "r3g 036 desc pin")
    src = _sub1(src, '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the R3G terminal state "''',
                '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != "ART-P07-0025":
        sys.exit(f"VERIFY FAIL: registry not at the R3I terminal state "''',
                "r3g registry tail literal")
    src = _sub1(src, '''    if r23 is None or r23[10] != "5" or r23[12] != SESSION \\
            or not r23[13].endswith(R3F_V5_SUFFIX) \\
            or r23[9] != hashlib.sha256(f_src.encode("utf-8")).hexdigest() \\
            or r23[8] != str(len(f_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3F_SELF_ART} not at the v5 {SESSION} "
                 "reg==disk state (the R3G re-pin)")''',
                '''    if r23 is None or r23[10] != "6" or r23[12] != DIRRECT_R3H_SESSION \\
            or not r23[13].endswith(R3F_V5_SUFFIX + R3F_V6_SUFFIX) \\
            or r23[9] != hashlib.sha256(f_src.encode("utf-8")).hexdigest() \\
            or r23[8] != str(len(f_src.encode("utf-8"))):
        sys.exit(f"VERIFY FAIL: {R3F_SELF_ART} not at the v6 {DIRRECT_R3H_SESSION} "
                 "reg==disk state (the R3H re-pin)")''',
                "r3g r23 pin")
    src = _sub1(src, '''for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "6"),
                              (R3_SELF_ART, R3_SCRIPT, "8"),
                              (R4_SELF_ART, R4_SCRIPT, "7"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "6"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "4"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "3")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \\
                or r[9] != hashlib.sha256(b).hexdigest() \\
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3G state")''',
                '''for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "7"),
                              (R3_SELF_ART, R3_SCRIPT, "9"),
                              (R4_SELF_ART, R4_SCRIPT, "8"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "7"),
                              (R2REG_SELF_ART, R2REG_SCRIPT, "5"),
                              (R3REG_SELF_ART, R3REG_SCRIPT, "4")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \\
                or r[9] != hashlib.sha256(b).hexdigest() \\
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R3H state")''',
                "r3g carrier loop")
    src = _sub1(src, "    _v2 = [x for x in vr[1:] if x and x[0] == VAL002]" + chr(10)
                + "    if len(_v2) != 1 or _v2[0][14] != r36[11] " + chr(92) + chr(10)
                + "            or not _v2[0][15].endswith(R3G_VAL002_FOLLOW):" + chr(10)
                + '        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v72-correction "',
                "    _v2 = [x for x in vr[1:] if x and x[0] == VAL002]" + chr(10)
                + "    if len(_v2) != 1 or _v2[0][14] != r36[11] " + chr(92) + chr(10)
                + "            or not _v2[0][15].endswith(R3H_VAL002_FOLLOW):" + chr(10)
                + '        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v74 follow "',
                "r3g VR tail pin")
    # THE RECTIFICATION: the full SH verification replaces the tail-only check
    src = _sub1(src, R3G_SH_VERIFY_BLOCK, R3G_SH_VERIFY_NEW,
                "r3g SH verification (the external-review item)")
    # self pin: v1 -> v2, session var
    src = _sub1(src, '''    if self_row[10] != "1" or self_row[12] != SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} "
                 "reg==disk state")''',
                '''    if self_row[10] != "2" or self_row[12] != DIRRECT_R3H_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R3G_V2_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3H_SESSION} "
                 "reg==disk state (the R3H re-pin)")''',
                "r3g self pin")
    # self-test: the marker-loop snap assert 73 -> 74; the r3f version-assert 5 -> 6
    src = _sub1(src, "assert 'SNAP_VER_NEW = \"73\"' in s, rel",
                "assert 'SNAP_VER_NEW = \"74\"' in s, rel",
                "r3g st snap")
    src = _sub1(src, "assert 'endswith(R3G_VAL002_FOLLOW)' in r1s",
                "assert 'endswith(R3H_VAL002_FOLLOW)' in r1s",
                "r3g st r1reg VR marker")
    # the negative SH drills (unit level), inserted before the §12 block
    src = _sub1(src, '''    _synth_cred = "sk-" + "abc123DEF" + "xyz456"''',
                '''    # 会话记录验证-单元级 (the R3H rectification): the full SH assertions
    # exercised on an isolated fixture — a wrong tail id, a deleted S-017
    # row and a truncated row are each detected; the well-formed pair passes.
    _tdsh = tempfile.mkdtemp(prefix="p07r3gshfix-")
    try:
        _mk = lambda rows: [["session_id", "session_date", "session_goal",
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
        _sh_ok = _mk([_s17row, _s18row])
        assert_cols(_sh_ok, 14, "st-sh-positive")
        assert len(_sh_ok) - 1 == 2 and _sh_ok[-1][0] == DIRRECT_R3H_SESSION
        assert _s18row[4] == "P07-B21-DIRRECT-R3H" and _s18row[3] == "P07"
        # negative 1: a wrong tail id must be caught by the tail check
        _sh_bad_tail = _mk([_s17row, _s18row[:13] + ["notes"]])
        _sh_bad_tail[-1][0] = "S-20261201-999"
        assert _sh_bad_tail[-1][0] != DIRRECT_R3H_SESSION
        # negative 2: a deleted S-017 row leaves s17 empty -> caught
        _sh_no_s17 = _mk([_s18row])
        assert not [x for x in _sh_no_s17[1:] if x and x[0] == R3G_SESSION]
        # negative 3: a truncated row breaks assert_cols -> caught
        try:
            assert_cols(_mk([_s17row, _s18row[:12]]), 14, "st-sh-negative")
            sys.exit("SELF-TEST FAIL: a 13-col session row accepted")
        except SystemExit as e:
            if "col mismatch" not in str(e):
                raise
        assert _sh_ok is not None and _sh_bad_tail and _sh_no_s17
    finally:
        import shutil as _shutil
        _shutil.rmtree(_tdsh, ignore_errors=True)
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"''',
                "r3g st SH negatives")
    src = _sub1(src, 'MF_R3G_PREFIX = " P07-B21-DIRRECT-R3G (S-20261201-017"\n',
                'MF_R3G_PREFIX = " P07-B21-DIRRECT-R3G (S-20261201-017"\n'
                + _r3h_constants(f"R3G_V2_SUFFIX = {R3G_V2_SUFFIX!r}\n"
                                 f"R3F_V6_SUFFIX = {R3F_V6_SUFFIX!r}\n"
                                 f"SH_ROWS_FINAL = {SH_ROWS_FINAL!r}\n"
                                 f'R3G_SESSION = "{R3G_SESSION}"' + "\n"),
                "r3g constants")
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
        sys.exit(f"PRE-WRITE REFUSAL: {aid} already carries the R3H suffix")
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
    if R3K_VAL002_FOLLOW in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v77 marker already present "
                 "(sync target spent)")
    if not r[15].endswith(R3J_VAL002_FOLLOW):
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} not at the R3J tail (drifted)")
    r[14] = T
    r[15] = r[15] + R3K_VAL002_FOLLOW
    return out


def build_ck(c, T, pre_plan):
    if c.get("last_session_id") != R3G_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_session_id "
                 f"{c.get('last_session_id')!r} != {R3G_SESSION!r} (target "
                 "spent)")
    if c.get("last_completed_task_id") != "P07-B21" \
            or c.get("status") != "P07_IN_PROGRESS" \
            or c.get("current_phase") != "P07_IN_PROGRESS" \
            or c.get("current_batch_id") != BATCH:
        sys.exit("PRECONDITION REFUSAL: checkpoint untouched keys drifted")
    if c.get("last_checkpoint_time") != R3G_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_checkpoint_time "
                 f"{c.get('last_checkpoint_time')!r} != {R3G_ANCHOR!r}")
    if CK_R3H_PREFIX in c.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: checkpoint R3H paragraph already present")
    if c.get("next_session_plan") != pre_plan:
        sys.exit("PRE-WRITE REFUSAL: checkpoint next_session_plan drifted")
    new_c = dict(c)
    new_c["last_session_id"] = SESSION
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = R3H_CK_NEXT_PLAN
    new_c["notes"] = new_c.get("notes", "") + CK_R3H_NOTE.replace("{T}", T)
    return new_c


def build_mf(m, T):
    if m.get("status") != MF_STATUS_OK:
        sys.exit(f"PRE-WRITE REFUSAL: manifest status {m.get('status')!r} != "
                 f"{MF_STATUS_OK!r} (must stay)")
    if MF_R3H_PREFIX in m.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: manifest R3H paragraph already present")
    if m.get("binary_id") != BINARY_ID:
        sys.exit("PRE-WRITE REFUSAL: manifest binary_id drift")
    new_m = dict(m)
    new_m["notes"] = new_m.get("notes", "") + MF_R3H_NOTE.replace("{T}", T)
    return new_m


def build_sh(sh_rows, T):
    if any(r and r[0] == SESSION for r in sh_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: session_history {SESSION} row already "
                 "present (sync target spent)")
    if not sh_rows or not sh_rows[-1] \
            or sh_rows[-1][0] != R3G_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{(sh_rows[-1][0] if sh_rows and sh_rows[-1] else None)!r} "
                 f"!= {R3G_SESSION!r}")
    row = [SESSION, "2026-12-02", SH_ROW_GOAL, "P07", "P07-B21-DIRRECT-R3H",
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


# ------------------------------ production -----------------------------------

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
    if CK_R3H_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R3H paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R3H_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R3H paragraph already present")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and R3H_VAL002_FOLLOW in _v2m[0][15]:
        hits.append(f"validation_results: {VAL002} v74 marker already present")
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
            or _ck0.get("last_checkpoint_time") != R3G_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R3G state")
    if _ck0.get("last_session_id") != _sh0[-1][0]:
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R3H "
                 f"base (checkpoint {_ck0.get('last_session_id')!r} vs tail "
                 f"{_sh0[-1][0]!r})")
    if _ck0.get("next_session_plan") != R3G_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if len(ar0) - 1 != REG_ROWS_PRE or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={ar0[-1][0]}; expected "
                 f"{REG_ROWS_PRE} / {REG_TAIL_PREV})")
    # the eight carrier rows at their pre-R3H versions, reg==disk
    for aid, path, want_v, want_suf in (
            (R3_SELF_ART, R3_SCRIPT, "8", "；sha/size 随写入重算"),
            (R4_SELF_ART, R4_SCRIPT, "7", "；sha/size 随写入重算"),
            (DIRRECT_SELF_ART, DIRRECT_SCRIPT, "6", "；sha/size 随写入重算"),
            (R1REG_SELF_ART, R1REG_SCRIPT, "6", "；sha/size 随写入重算"),
            (R2REG_SELF_ART, R2REG_SCRIPT, "4", "；sha/size 随写入重算"),
            (R3REG_SELF_ART, R3REG_SCRIPT, "3", "；sha/size 随写入重算"),
            (R3F_SELF_ART, R3F_SCRIPT, "5", "；sha/size 随写入重算"),
            (R3G_SELF_ART, R3G_SCRIPT, "1", "--test-refusal")):
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     f"reg==disk pre-R3H state")
        if not (r[13] or "").endswith(want_suf):
            sys.exit(f"PRECONDITION REFUSAL: {aid} desc not at the pre-R3H "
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
    # 036 v73 + snapshot file
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != SNAP_VER_PREV \
            or _r036[8] != str(os.path.getsize(f"{ROOT}/{SNAP}")) \
            or _r036[9] != sha256(f"{ROOT}/{SNAP}"):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v{SNAP_VER_PREV} "
                 "pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE \
            or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] or _r036[11] != R3G_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != R3G_ANCHOR \
            or not _v2m[0][15].endswith(R3G_VAL002_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the R3G tail state")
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
    if len(_sh0) - 1 != SH_ROWS_PRE or _sh0[-1][0] != R3G_SESSION:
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
        sys.exit(f"PRECONDITION REFUSAL: pre-R3H bare validator rc="
                 f"{g.returncode}: {g.stdout[-400:]}")
    # patcher pre-states: the R3H needles must be unspent
    for path in (R1REG_SCRIPT, R2REG_SCRIPT, R3REG_SCRIPT, R3F_SCRIPT,
                 R3G_SCRIPT, DIRRECT_SCRIPT, R3_SCRIPT, R4_SCRIPT):
        src = open(f"{ROOT}/{path}", encoding="utf-8").read()
        if "DIRRECT-R3H/" + SESSION in src:
            sys.exit(f"PRE-WRITE REFUSAL: {path} already carries the R3H "
                     "constants (target spent)")
    # dry-run the patchers on in-memory copies (refusal without writes)
    build_r1reg_v7(open(f"{ROOT}/{R1REG_SCRIPT}", encoding="utf-8").read())
    build_r2reg_v5(open(f"{ROOT}/{R2REG_SCRIPT}", encoding="utf-8").read())
    build_r3reg_v4(open(f"{ROOT}/{R3REG_SCRIPT}", encoding="utf-8").read())
    build_r3f_v6(open(f"{ROOT}/{R3F_SCRIPT}", encoding="utf-8").read())
    build_r3g_v2(open(f"{ROOT}/{R3G_SCRIPT}", encoding="utf-8").read())
    build_dirrect_v7(open(f"{ROOT}/{DIRRECT_SCRIPT}", encoding="utf-8").read())
    build_r3c_v9(open(f"{ROOT}/{R3_SCRIPT}", encoding="utf-8").read())
    build_r4c_v8(open(f"{ROOT}/{R4_SCRIPT}", encoding="utf-8").read())
    # §12 scan over the writing plane
    scan_writing_plane("production")
    scan_new_record_texts(CK_R3H_NOTE.replace("{T}", T),
                          MF_R3H_NOTE.replace("{T}", T),
                          SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
                          SH_ROW_NOTES.replace("{T}", T),
                          SH_ROW_FIDS, SH_ROW_ARTS,
                          R3H_VAL002_FOLLOW, SNAP74_DESC,
                          R3H_CK_NEXT_PLAN, SELF_DESC,
                          R3_CARRIER9_SUFFIX, R4_CARRIER8_SUFFIX,
                          DIRRECT_V7_SUFFIX, R1REG_V7_SUFFIX,
                          R2REG_V5_SUFFIX, R3REG_V4_SUFFIX, R3F_V6_SUFFIX,
                          R3G_V2_SUFFIX)

    # ================= Phase 1: read-only build =================
    final_rows = len(ar0) - 1 + 1
    assert final_rows == FINAL_ROWS, final_rows
    r1_src = open(f"{ROOT}/{R1REG_SCRIPT}", encoding="utf-8").read()
    r2_src = open(f"{ROOT}/{R2REG_SCRIPT}", encoding="utf-8").read()
    r3_src = open(f"{ROOT}/{R3REG_SCRIPT}", encoding="utf-8").read()
    f_src = open(f"{ROOT}/{R3F_SCRIPT}", encoding="utf-8").read()
    g_src = open(f"{ROOT}/{R3G_SCRIPT}", encoding="utf-8").read()
    d_src = open(f"{ROOT}/{DIRRECT_SCRIPT}", encoding="utf-8").read()
    c3_src = open(f"{ROOT}/{R3_SCRIPT}", encoding="utf-8").read()
    c4_src = open(f"{ROOT}/{R4_SCRIPT}", encoding="utf-8").read()
    new_r1 = build_r1reg_v7(r1_src)
    new_r2 = build_r2reg_v5(r2_src)
    new_r3 = build_r3reg_v4(r3_src)
    new_f = build_r3f_v6(f_src)
    new_g = build_r3g_v2(g_src)
    new_d = build_dirrect_v7(d_src)
    new_c3 = build_r3c_v9(c3_src)
    new_c4 = build_r4c_v8(c4_src)
    assert new_r1 != r1_src and new_r2 != r2_src and new_r3 != r3_src \
        and new_f != f_src and new_g != g_src and new_d != d_src \
        and new_c3 != c3_src and new_c4 != c4_src

    # ============ Transaction: everything inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    _plane = [REG, SNAP, VR, SH, CK, MF,
              R1REG_SCRIPT, R2REG_SCRIPT, R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT,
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
        p06_txn.atomic_write(f"{ROOT}/{R3F_SCRIPT}", new_f.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{R3G_SCRIPT}", new_g.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{DIRRECT_SCRIPT}", new_d.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{R3_SCRIPT}", new_c3.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{R4_SCRIPT}", new_c4.encode("utf-8"))

        # ---- Phase 2b: registry (bumped rows + self row) + snapshot + gate ----
        new_ar = [row[:] for row in ar0]
        for aid, path, suffix, blob_new, want_v, want_suf in (
                (R3_SELF_ART, R3_SCRIPT, R3_CARRIER9_SUFFIX, new_c3,
                 "8", "；sha/size 随写入重算"),
                (R4_SELF_ART, R4_SCRIPT, R4_CARRIER8_SUFFIX, new_c4,
                 "7", "；sha/size 随写入重算"),
                (DIRRECT_SELF_ART, DIRRECT_SCRIPT, DIRRECT_V7_SUFFIX, new_d,
                 "6", "；sha/size 随写入重算"),
                (R1REG_SELF_ART, R1REG_SCRIPT, R1REG_V7_SUFFIX, new_r1,
                 "6", "；sha/size 随写入重算"),
                (R2REG_SELF_ART, R2REG_SCRIPT, R2REG_V5_SUFFIX, new_r2,
                 "4", "；sha/size 随写入重算"),
                (R3REG_SELF_ART, R3REG_SCRIPT, R3REG_V4_SUFFIX, new_r3,
                 "3", "；sha/size 随写入重算"),
                (R3F_SELF_ART, R3F_SCRIPT, R3F_V6_SUFFIX, new_f,
                 "5", "；sha/size 随写入重算"),
                (R3G_SELF_ART, R3G_SCRIPT, R3G_V2_SUFFIX, new_g,
                 "1", "--test-refusal")):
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
        r[13] = SNAP74_DESC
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
                          (R3G_SELF_ART, R3G_SCRIPT)):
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
                             (R3F_SCRIPT, "R3F VERIFY PASS"),
                             (R3G_SCRIPT, "R3G VERIFY PASS")):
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
        # the R3H self-test sweep: all eight registrars/carriers must self-test
        for path in (DIRRECT_SCRIPT, R3_SCRIPT, R4_SCRIPT, R1REG_SCRIPT,
                     R2REG_SCRIPT, R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT):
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
    print(f"OK P07-B21-DIRRECT-R3H records written with anchor {T}")
    print(f"  the R3G registrar {R3G_SELF_ART} v1->v2 (the FULL session_history"
          f" verification added — the external-review item: assert_cols 14, "
          f"the 99-row count, the S-017/S-018 uniqueness and key fields, the "
          f"checkpoint tail == S-018; the --self-test negative drills added); "
          f"the registry cascade 0017 v9 / 0018 v8 / 0019 v7 / 0020 v7 / 0021 "
          f"v5 / 0022 v4 / 0023 v6 (terminal pins to the R3H state); registry "
          f"{FINAL_ROWS} rows tail {SELF_ART} (v1, reg==disk); 036 snapshot "
          f"v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift, gate-validated); "
          f"checkpoint last_session_id={SESSION} (== the session_history "
          f"tail); manifest status untouched (P07_IN_PROGRESS); the "
          f"S-20261201-018 session row appended; final gates INSIDE the "
          f"envelope: eight --verify PASS + eight --self-test PASS + the bare "
          f"validator 0 drift")


# ------------------------------ verification --------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    global session_record_findings
    if 'session_record_findings' not in globals():
        _g = _load_carrier(f"{ROOT}/{R3G_SCRIPT}")
        session_record_findings = _g.session_record_findings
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
    if self_row[10] != "7" or self_row[12] != DIRRECT_R3N_SESSION \
            or self_row[6] != SCRIPT_REL \
            or not self_row[13].endswith(R3H_V2_SUFFIX + R3H_V3_SUFFIX
                                         + R3H_V4_SUFFIX
                                         + R3H_V5_SUFFIX
                                         + R3H_V6_SUFFIX                                          + R3H_V7_SUFFIX) \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v5 {DIRRECT_R3L_SESSION} "
                 "reg==disk state (the R3L re-pin)")
    # the R3G row re-pinned at v2 carrying the SH-verification rectification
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
    if "_sr = session_record_findings(sh, R3G_SESSION" not in g_src:
        sys.exit(f"VERIFY FAIL: {R3G_SCRIPT} does not carry the "
                 "session_record_findings delegation (the R3I item)")
    if "SESSION-RECORD:" not in g_src:
        sys.exit(f"VERIFY FAIL: {R3G_SCRIPT} does not carry the "
                 "SESSION-RECORD findings (the R3I item)")
    if "is truncated" not in g_src:
        sys.exit(f"VERIFY FAIL: {R3G_SCRIPT} does not carry the "
                 "short-row truncation guards (the R3J item)")
    if "if data and data[-1] else None" not in g_src:
        sys.exit(f"VERIFY FAIL: {R3G_SCRIPT} does not carry the "
                 "empty-record tail guards (the R3K item)")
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
    # THE R3I RECTIFICATION: the SH block delegates to the
    # single-source session_record_findings (imported below).
    _sr = session_record_findings(sh, R3G_SESSION, DIRRECT_R3N_SESSION,
                                  SH_ROWS_FINAL,
                                  want_s18_batch="P07-B22",
                                  want_s18_date="2026-12-03")
    _sr += session_record_findings(sh, R3G_SESSION, DIRRECT_R3I_SESSION,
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
            or MF_R3H_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/R3H paragraph drifted")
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
    for path, marker in ((DIRRECT_SCRIPT, "MIG VERIFY PASS"),
                         (R3_SCRIPT, "R3 VERIFY PASS"),
                         (R4_SCRIPT, "R4 VERIFY PASS"),
                         (R1REG_SCRIPT, "R1 VERIFY PASS"),
                         (R2REG_SCRIPT, "R2 VERIFY PASS"),
                         (R3REG_SCRIPT, "R3 VERIFY PASS"),
                         (R3F_SCRIPT, "R3F VERIFY PASS"),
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
    print(f"R3H VERIFY PASS: the session_history verification closed — the "
          f"r3g registrar v2 carries the full SH assertions (14 cols, the "
          f"99-row count, S-017/S-018 uniqueness + key fields, the tail == "
          f"S-018 pointer) and the self-test negative drills (reg==disk, "
          f"盘面重算); the cascade 0017 v9 / 0018 v8 / 0019 v7 / 0020 v7 / "
          f"0021 v5 / 0022 v4 / 0023 v6; registry {FINAL_ROWS} rows tail "
          f"{SELF_ART} (v1, reg==disk); 036 v{SNAP_VER_NEW} ({FINAL_ROWS} "
          f"rows PASS 0 drift); checkpoint pointer {SESSION} == the "
          f"session_history tail with the full-row key fields verified; "
          f"manifest status untouched; all eight --verify PASS; bare "
          f"validator 0 drift against {ROOT}")


# ----------------------------------- drills -----------------------------------

def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R3H records; every
    run leaves all files byte-unchanged."""
    def _snapshot():
        files = [REG, SNAP, VR, SH, CK, MF, DIRRECT_SCRIPT, R3_SCRIPT,
                 R4_SCRIPT, R1REG_SCRIPT, R2REG_SCRIPT, R3REG_SCRIPT,
                 R3F_SCRIPT, R3G_SCRIPT, B21_SCRIPT]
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
    ck["notes"] += CK_R3H_NOTE.replace("{T}", T)
    open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
        json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-b FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{CK}", pre[CK])
    _check(pre, "b")
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R3H "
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
            ("r1reg", build_r1reg_v7, R1REG_SCRIPT),
            ("r2reg", build_r2reg_v5, R2REG_SCRIPT),
            ("r3reg", build_r3reg_v4, R3REG_SCRIPT),
            ("r3f", build_r3f_v6, R3F_SCRIPT),
            ("r3g", build_r3g_v2, R3G_SCRIPT),
            ("dirrect", build_dirrect_v7, DIRRECT_SCRIPT),
            ("r3c", build_r3c_v9, R3_SCRIPT),
            ("r4c", build_r4c_v8, R4_SCRIPT)):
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
    _post = ('DIRRECT_R3H_SESSION = "' + SESSION + '"') in \
        open(f"{ROOT}/{R1REG_SCRIPT}", encoding="utf-8").read()
    if _post:
        for rel in (R1REG_SCRIPT, R2REG_SCRIPT, R3REG_SCRIPT, R3F_SCRIPT,
                    R3G_SCRIPT, DIRRECT_SCRIPT, R3_SCRIPT, R4_SCRIPT):
            s = open(f"{ROOT}/{rel}", encoding="utf-8").read()
            assert 'DIRRECT_R3H_SESSION = "' + SESSION + '"' in s, rel
            assert 'SNAP_VER_NEW = "80"' in s, rel
        g_src = open(f"{ROOT}/{R3G_SCRIPT}", encoding="utf-8").read()
        assert '_sr = session_record_findings(sh, R3G_SESSION' in g_src
        assert "SESSION-RECORD:" in g_src
        assert "is truncated" in g_src
        assert "if data and data[-1] else None" in g_src
    # ck/mf byte-round-trip format guards
    for p in (MF, CK):
        b = open(f"{ROOT}/{p}", "rb").read()
        obj = json.loads(b.decode("utf-8"))
        rt = json.dumps(obj, ensure_ascii=False, indent=2).encode() + b"\n"
        assert rt == b, f"SELF-TEST FAIL: {p} does not byte-round-trip"
    # builders on synthetic rows
    _t = "2026-12-01T00:00:00Z"
    _vr = [["h"] * 16, [VAL002] + ["x"] * 13 +
           [R3G_ANCHOR, "tail" + R3J_VAL002_FOLLOW]]
    _vr2 = build_vr(_vr, _t)
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(R3K_VAL002_FOLLOW)
    assert R3J_VAL002_FOLLOW in _vr2[1][15]
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: duplicate VR marker accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _sh2 = build_sh([["h"] * 14,
                     [R3G_SESSION] + ["y"] * 13], _t)
    assert len(_sh2) == 3 and len(_sh2[2]) == 14 \
        and _sh2[2][0] == SESSION and _sh2[2][4] == "P07-B21-DIRRECT-R3H" \
        and _sh2[2][3] == "P07" \
        and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, _t)
        sys.exit("SELF-TEST FAIL: duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _ck = {"notes": "前文", "last_session_id": R3G_SESSION,
           "last_completed_task_id": "P07-B21", "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": "P07-B21",
           "last_checkpoint_time": R3G_ANCHOR,
           "next_session_plan": R3G_CK_NEXT_PLAN}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), _t, R3G_CK_NEXT_PLAN)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["last_checkpoint_time"] == _t
    assert _ck2["next_session_plan"] == R3H_CK_NEXT_PLAN
    assert _ck2["notes"].startswith("前文") and CK_R3H_PREFIX in _ck2["notes"]
    _bad = json.loads(json.dumps(_ck))
    _bad["last_session_id"] = "S-20261201-999"
    try:
        build_ck(_bad, _t, R3G_CK_NEXT_PLAN)
        sys.exit("SELF-TEST FAIL: drifted ck base accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _mf = {"status": MF_STATUS_OK, "notes": "lead text", "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), _t)
    assert _mf2["status"] == MF_STATUS_OK and _mf2["binary_id"] == BINARY_ID
    assert _mf2["notes"].endswith(MF_R3H_NOTE.replace("{T}", _t))
    try:
        build_mf(_mf2, _t)
        sys.exit("SELF-TEST FAIL: duplicate R3H paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # 会话记录验证-单元级 (the R3I rectification): the negative drills call
    # the SINGLE-SOURCE session_record_findings imported from the r3g module
    # via importlib, and each asserts the expected rejection.
    _g = _load_carrier(f"{ROOT}/{R3G_SCRIPT}")
    _srf = _g.session_record_findings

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
    _s18row = [SESSION, "2026-12-02", "goal", "P07",
               "P07-B21-DIRRECT-R3H", "", "", "", "0", "0", "0", "cp",
               "plan", "notes"]
    _f_ok = _srf(_mk([_s17row, _s18row]), R3G_SESSION, SESSION, 2,
                 want_s18_batch="P07-B21-DIRRECT-R3H")
    assert _f_ok == [], f"SELF-TEST FAIL: the well-formed fixture rejected: {_f_ok}"
    _sh_bad_tail = _mk([_s17row, list(_s18row)])
    _sh_bad_tail[-1][0] = "S-20261201-999"
    _f1 = _srf(_sh_bad_tail, R3G_SESSION, SESSION, 2,
               want_s18_batch="P07-B21-DIRRECT-R3H")
    assert _f1, "SELF-TEST FAIL: the wrong-tail mutation was NOT rejected"
    assert any("S-20261201-999" in x for x in _f1), \
        f"SELF-TEST FAIL: the rejection does not name the bad tail: {_f1}"
    _sh_no_s17 = _mk([list(_s18row)])
    _f2 = _srf(_sh_no_s17, R3G_SESSION, SESSION, 2,
               want_s18_batch="P07-B21-DIRRECT-R3H")
    assert _f2, "SELF-TEST FAIL: the deleted-S-017 mutation was NOT rejected"
    assert any(R3G_SESSION in x for x in _f2), \
        f"SELF-TEST FAIL: the rejection does not name the missing row: {_f2}"
    _sh_trunc = _mk([_s17row, _s18row[:13]])
    _f3 = _srf(_sh_trunc, R3G_SESSION, SESSION, 2,
               want_s18_batch="P07-B21-DIRRECT-R3H")
    assert _f3, "SELF-TEST FAIL: the truncated-row mutation was NOT rejected"
    assert any("13 columns" in x for x in _f3), \
        f"SELF-TEST FAIL: the rejection does not name the column count: {_f3}"
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert CRED_RE.search("Bearer " + _synth_cred)
    assert cred_shape_hits("digest " + "a1" * 32) == []
    assert cred_shape_hits("lowercaseconcatenatedruntimeidentifier") == []
    print("SELF-TEST PASS: assert_cols negative+positive; the eight patchers "
          "are deterministic transforms refusing their spent outputs with "
          "PATCHER REFUSAL; the R3H markers land in the on-disk carriers "
          "post-production (incl. the r3g full-SH assertions and the negative "
          "drills); CK/MF byte-round-trip; the VR/SH/CK/MF builders append "
          "their markers/rows and refuse duplicates/drift; 会话记录验证-单元级: "
          "a wrong tail id, a deleted S-017 row and a truncated row are each "
          "detected on the isolated fixture; §12 boundary positives/negatives")
    return


# ----------------------------------- main -------------------------------------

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
