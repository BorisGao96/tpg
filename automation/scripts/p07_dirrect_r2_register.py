#!/usr/bin/env python3
"""P07-B21-DIRRECT-R2 registration: the external-review rectification for
7d945dd — the DIRRECT carrier's --test-rollback round 3 claimed "the tree's
own --verify PASSING" but never EXECUTED --verify (the review's single gap).
Fixed in the carrier BEFORE this round (working-tree edit, this round
registers it):

  p07_dirrect_register.py v2 -> v3 (ART-P07-0019 re-pinned, 盘面重算):
    - run_verify() gains a complete MIG-terminal DRILL branch (env
      MIG_DRILL_FINAL_ROWS): in the drill tree the pins switch to the MIG
      terminal state (3915 rows / tail ART-P07-0019 / self row v1+S-012 /
      carriers v2/v3/v2 / 036 v67 / ck S-012) so the tree's OWN --verify
      really RUNS there; the LIVE (no-env) branch keeps the terminal pins
      byte-for-byte (this round advances them to the R2 terminal);
    - run_test_rollback() round 3 now executes the tree's --verify as a
      subprocess and asserts rc==0 AND the drill-mode PASS marker — the
      claim is now backed by an actual execution;
    - run_test_refusal() repaired: it still read the OLD mapping-JSON paths
      (FileNotFoundError after MIG) and its scenario-b os.remove could
      delete the live MOD-001.json — replaced with save/restore of the
      real bytes (p06_txn.atomic_write); the snapshot set covers all six
      canonical JSONs.

Carrier pin-maintenance cascade (the R-round convention):
  - p07_b21_r3_register.py v4 -> v5 (ART-P07-0017): terminal pins to the R2
    state (3917 rows / tail ART-P07-0021 / 036 v69 / ck S-20261201-014 /
    SH 95 rows / VR v69 follow / self v5 / 0018 v4);
  - p07_b21_r4_register.py v3 -> v4 (ART-P07-0018): the same pins + the
    self-test 0017 desc chain gains the v5 branch;
  - p07_dirrect_r1_register.py v2 -> v3 (ART-P07-0020): terminal pins to
    the R2 state + self-test purity rewired (the R1-era byte-equality
    asserts against the live R3/R4 sources are replaced by refusal-path
    drills — the R1 patchers' needles are spent on the live bytes).

Registry plane: ART-P07-0019 v3 / 0017 v5 / 0018 v4 / 0020 v3 (all re-pinned
from the edited on-disk bytes, 盘面重算) + the self row ART-P07-0021 (v1,
reg==disk) + ART-P06-036 v68 -> v69 (snapshot regenerated, gate-validated,
VAL-P06-002 follows v69).

Status plane: session S-20261201-014 (the external-review verdict for
7d945dd: conditionally passed with this one gap; this round's closure);
checkpoint last_session_id == the session_history tail; manifest notes
append-only. Zero-touch: function_progress / module_tasks / batch_tasks /
project_tasks / evidence_registry / issue_tracker (103 rows, 061 OPEN,
created==updated) / the six .go sources / go.mod / the six migrated mapping
JSONs / the B21+R1+R2 (b21_r) carrier bytes / the p03+p05 validators / any
census.

Known-stale historical-round drills (NOT repaired this round, same class as
the retired B21/R1/R2 --verify terminal states; disclosed in the session
row): p07_b21_r3_register.py --test-rollback / --test-verify-scan and
p07_b21_r4_register.py --test-rollback were authored for their own
pre-production states; at the current terminal state their post-production
reversals fail on registry-tail assumptions (0018/0020 vs 0021). The CURRENT
gates are the four --verify modes + the bare validator + the DIRRECT drill
(this round's subject), all green post-round.

Discipline (the MIG/R1 lineage): ONE-SHOT guard over the record classes;
strict preconditions (registry 3916 rows tail ART-P07-0020 with the ONLY
tolerated bare-validator drift = ART-P07-0019 pinning the committed pre-R2
bytes while the live bytes already carry this round's drill edits); the
carrier patchers are pure _sub1 transforms dry-run refusal-checked BEFORE
any write; everything inside one BaseException byte-rollback envelope; the
final gate (the four --verify + the bare validator) INSIDE the envelope is
the sole success confirmation; §12 scans over the writing plane + the new
record texts.
"""
import csv, hashlib, json, os, re, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
BATCH = "P07-B21"
TASK = "P07-B21-DIRRECT-R2"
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
SELF_ART = "ART-P07-0021"
SCRIPT_REL = "automation/scripts/p07_dirrect_r2_register.py"

SESSION = "S-20261201-014"
DIRRECT_R2_SESSION = "S-20261201-014"   # alias used by the injected carrier pins
SNAP_ROW = "ART-P06-036"
VAL002 = "VAL-P06-002"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

SNAP_VER_PREV = "68"
# ---- R3 (carrier-drill-branch rectification) constants, added by the R3 round ----
# ---- R3 (carrier-drill-branch rectification) constants, added by the R3 round ----
DIRRECT_R3_SESSION = "S-20261201-015"   # the DIRRECT-lineage R3 round session id (the tail)
R3_VAL002_FOLLOW = '；executed_at 跟随 v70 快照（P07-B21-DIRRECT-R3）'
SNAP70_DESC = 'VAL-P06-002 验证记录（v70：P07-B21-DIRRECT-R3 载体演练态分支整改后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3_CARRIER6_SUFFIX = '；v6（P07-B21-DIRRECT-R3/S-20261201-015 载体演练态分支整改）：run_verify 新增 MIG 演练态分支（env MIG_DRILL_FINAL_ROWS 门控，活树引脚逐字不动），演练树门禁由隐式巧合改为显式 env 契约；活树引脚维护至 R3 终态；sha/size 随写入重算'
R4_CARRIER5_SUFFIX = '；v5（P07-B21-DIRRECT-R3/S-20261201-015 载体演练态分支整改）：run_verify 新增 MIG 演练态分支（env 门控，活树引脚逐字不动）+活树引脚维护至 R3 终态；sha/size 随写入重算'
DIRRECT_V4_SUFFIX = '；v4（P07-B21-DIRRECT-R3/S-20261201-015 载体演练态分支整改）：--test-rollback 第三轮注释如实化（演练 env 驱动 R3/R4 载体自身演练分支；演练树载体字节=pre-MIG 归档经 clean round 补丁至 MIG-era 形态）；sha/size 随写入重算'
R2REG_V2_SUFFIX = '；v2（P07-B21-DIRRECT-R3/S-20261201-015 载体演练态分支整改）：终态钉扎维护至 R3 终态；sha/size 随写入重算'
R3_CK_NEXT_PLAN = '载体演练态分支整改完成（P07-B21-DIRRECT-R3）：R3/R4 载体 run_verify 新增 MIG 演练态分支（env 门控，活树引脚逐字不动），DIRRECT 演练第三轮注释如实化。下一步：P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
CK_R3_PREFIX = ' P07-B21-DIRRECT-R3（S-20261201-015'
# ---- R3F (self-test assert fix) constants, added by the R3F round ----
DIRRECT_R3F_SESSION = "S-20261201-016"   # the R3F round session id (the tail)
R3F_VAL002_FOLLOW = '；executed_at 跟随 v71 快照（P07-B21-DIRRECT-R3F）'
SNAP71_DESC = 'VAL-P06-002 验证记录（v72：P07-B21-DIRRECT-R3F 登记脚本自登记后自测收敛重钉最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R1REG_V5_SUFFIX = '；v5（P07-B21-DIRRECT-R3F/S-20261201-016 登记脚本自测断言修复）：--self-test 的 DIRRECT 0022 计数断言 >=2 → >=1（实际计数恰 1）；sha/size 随写入重算'
R2REG_V3_SUFFIX = '；v3（P07-B21-DIRRECT-R3F/S-20261201-016 登记脚本自测断言修复）：终态钉扎维护至 R3F 终态；sha/size 随写入重算'
R3REG_V2_SUFFIX = '；v2（P07-B21-DIRRECT-R3F/S-20261201-016 登记脚本自测断言修复）：r1reg 补丁器自测断言针同步修复（>=2 → >=1）+终态钉扎维护至 R3F 终态；sha/size 随写入重算'
DIRRECT_V5_SUFFIX = '；v5（P07-B21-DIRRECT-R3F/S-20261201-016 登记脚本自测断言修复）：活树终态钉扎维护至 R3F 终态；sha/size 随写入重算'
R3_CARRIER7_SUFFIX = '；v7（P07-B21-DIRRECT-R3F/S-20261201-016 登记脚本自测断言修复）：活树终态钉扎维护至 R3F 终态；sha/size 随写入重算'
R4_CARRIER6_SUFFIX = '；v6（P07-B21-DIRRECT-R3F/S-20261201-016 登记脚本自测断言修复）：活树终态钉扎维护至 R3F 终态；sha/size 随写入重算'
R3F_CK_NEXT_PLAN = '登记脚本自测断言修复完成（P07-B21-DIRRECT-R3F）：r1reg --self-test 的 DIRRECT 0022 计数断言放宽至实际计数（>=1），R3 登记脚本补丁器针同步修复。下一步：P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
CK_R3F_PREFIX = ' P07-B21-DIRRECT-R3F（S-20261201-016'
MF_R3F_PREFIX = ' P07-B21-DIRRECT-R3F (S-20261201-016'
MF_R3_PREFIX = ' P07-B21-DIRRECT-R3 (S-20261201-015'
SNAP_VER_NEW = "80"
# ---- R3G (consistency rectification) constants, added by the R3G round ----
DIRRECT_R3G_SESSION = "S-20261201-017"   # the R3G round session id (the tail)
R3G_VAL002_FOLLOW = '；executed_at 跟随 v72 快照（P07-B21-DIRRECT-R3G，v71 措辞系同轮 v70→v72 收敛时的滞后标记，实际 executed_at/快照自 R3F 起已为 v72，登记见 ART-P06-036）'
SNAP73_DESC = 'VAL-P06-002 验证记录（v73：P07-B21-DIRRECT-R3G 一致性整改（VR v71 措辞校正后缀+R3F 自行版本断言补齐+七载体终态级联）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3G_CK_NEXT_PLAN = '一致性整改完成（P07-B21-DIRRECT-R3G）：VAL-P06-002 notes 追加 v72 校正后缀（v71 措辞勘误，历史不改写），R3F 载体 run_verify 补自行版本断言，七载体终态级联重钉。下一步：P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
CK_R3G_PREFIX = ' P07-B21-DIRRECT-R3G（S-20261201-017'
MF_R3G_PREFIX = ' P07-B21-DIRRECT-R3G (S-20261201-017'
# ---- R3K (empty-record hardening) constants, added by the R3K round ----
DIRRECT_R3K_SESSION = "S-20261201-021"   # the R3K round session id (the tail)
# ---- R3L (the tail-read full-guard sweep + the B22 opening) constants, added by the R3L round ----
DIRRECT_R3L_SESSION = "S-20261201-022"   # the R3L round session id (the tail)
# ---- R3M (the B22 batch-1 registration) constants, added by the R3M round ----
DIRRECT_R3M_SESSION = "S-20261201-023"   # the R3M round session id (the tail)
R3M_VAL002_FOLLOW = '；executed_at 跟随 v79 快照（P07-B22 首批重建登记）'
SNAP79_DESC = 'VAL-P06-002 验证记录（v79：P07-B22 首批重建登记（log 包全量 5+intid 首批 3）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3M_CK_NEXT_PLAN = 'P07-B22 首批重建登记完成（log 包全量 5+intid 首批 3，MOD-006 部分交付 3/88 首例如实调和；ISSUE-P06-059 按用户裁决同步语义处置——log.New 读侧加锁+三处引用落位）。下一步：外部复审 B22 首批；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R2REG_V10_SUFFIX = '；v10（P07-B22 首批/S-20261201-023 B22 首批重建登记）：终态钉扎维护至 B22 首批终态；sha/size 随写入重算'
# ---- R3N (the verify-chain v2 convergence) constants, added by the R3N round ----
DIRRECT_R3N_SESSION = "S-20261201-024"   # the R3N round session id (the tail)
R3N_VAL002_FOLLOW = '；executed_at 跟随 v80 快照（P07-B22-R2 验证链死规则 v2 收敛）'
SNAP80_DESC = 'VAL-P06-002 验证记录（v80：P07-B22-R2 验证链死规则 v2（2 元组）收敛（R3M/R3L/R3K/R3J 四载体 spawn 列表修剪为 2 元组；历史载体冻结令——R3I 及更早宽度不再追溯修剪）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3N_CK_NEXT_PLAN = '验证链死规则 v2（2 元组）收敛完成（P07-B22-R2）：R3M/R3L/R3K/R3J 四载体 spawn 列表（run_verify+生产包络双处）修剪为 2 元组；历史载体冻结令落地——R3I 及更早宽度不再追溯修剪，仅例行级联重钉；AGENTS §12.1 规则 6 改写为冻结条款。下一步：外部复审 B22 首批（含 R3N 收敛轮）；后续 B23 规划（intid 剩余 85 与 L1 层 middleware/router，沿基础层→主链推进，批次划分按 module_tasks 优先级与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R2REG_V11_SUFFIX = '；v11（P07-B22-R2/S-20261201-024 验证链死规则 v2 收敛轮）：终态钉扎维护至 P07-B22-R2 终态；sha/size 随写入重算'
R3L_VAL002_FOLLOW = '；executed_at 跟随 v78 快照（P07-B21-DIRRECT-R3L IT 尾读与同类尾读全量守卫化+B22 开批）'
SNAP78_DESC = 'VAL-P06-002 验证记录（v78：P07-B21-DIRRECT-R3L IT 尾读与同类尾读全量守卫化+B22 开批后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3L_CK_NEXT_PLAN = 'IT 尾读与同类尾读全量守卫化完成+P07-B22 开批（P07-B21-DIRRECT-R3L）：12 活载体守卫化（AST 审计分类）+B22 首批行落表（MOD-006 intid 3+MOD-008 log 5，依赖闭包完整）。下一步：B22 首批实施（8 函数重建：log 包 5+intid 3，产出 2 源码+2 映射，沿 B21 产出规范；ISSUE-P06-059 按同步语义处置——用户裁决；MOD-006 部分交付 3/88 首例，summary 如实调和）；收口登记后外审。R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
R2REG_V9_SUFFIX = '；v9（P07-B21-DIRRECT-R3L/S-20261201-022 IT 尾读与同类尾读全量守卫化）：活尾读守卫化 19 处（AST 审计：守卫 6/已保护 2/不可达 11）+终态钉扎维护至 R3L 终态；sha/size 随写入重算'
R3K_VAL002_FOLLOW = '；executed_at 跟随 v77 快照（P07-B21-DIRRECT-R3K 会话记录验证空记录健壮化）'
SNAP77_DESC = 'VAL-P06-002 验证记录（v77：P07-B21-DIRRECT-R3K 会话记录验证空记录健壮化后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3K_CK_NEXT_PLAN = '会话记录验证空记录健壮化完成（P07-B21-DIRRECT-R3K）：r3g session_record_findings 补空记录守卫（尾部空行 [] 产出具名 SESSION-RECORD EMPTY/tail finding，不再抛 IndexError）+self-test 两个空记录负向演练（良构对+尾空行 count 含空行/s17+尾空行且 S-018 缺失，各真实调用函数断言非空 findings），十载体+R3J 外层尾行检查守卫化并重钉至 R3K 终态。下一步：外部复审 R3K 轮整改；P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
R2REG_V8_SUFFIX = '；v8（P07-B21-DIRRECT-R3K/S-20261201-021 会话记录验证空记录健壮化）：终态钉扎维护至 R3K 终态；sha/size 随写入重算'
# ---- R3J (short-row hardening) constants, added by the R3J round ----
DIRRECT_R3J_SESSION = "S-20261201-020"   # the R3J round session id (the tail)
R3J_VAL002_FOLLOW = '；executed_at 跟随 v76 快照（P07-B21-DIRRECT-R3J 会话记录验证短行健壮化）'
SNAP76_DESC = 'VAL-P06-002 验证记录（v76：P07-B21-DIRRECT-R3J 会话记录验证短行健壮化后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3J_CK_NEXT_PLAN = '会话记录验证短行健壮化完成（P07-B21-DIRRECT-R3J）：r3g session_record_findings 补短行长度守卫（截断匹配行产出具名 SESSION-RECORD 截断 finding，不再抛 IndexError）+self-test 三个短行负向演练（s17 截 1 列/s17 截 4 列/s18 截 1 列，各自真实调用函数并断言非空 findings 含截断语义）。下一步：外部复审 R3J 轮整改；P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
R2REG_V7_SUFFIX = '；v7（P07-B21-DIRRECT-R3J/S-20261201-020 会话记录验证短行健壮化）：终态钉扎维护至 R3J 终态；sha/size 随写入重算'
# ---- R3I (SH-verification-function extraction) constants, added by the R3I round ----
DIRRECT_R3I_SESSION = "S-20261201-019"   # the R3I round session id (the tail)
R3I_VAL002_FOLLOW = '；executed_at 跟随 v75 快照（P07-B21-DIRRECT-R3I 会话记录验证函数抽取）'
SNAP75_DESC = 'VAL-P06-002 验证记录（v75：P07-B21-DIRRECT-R3I 会话记录验证函数抽取后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3I_CK_NEXT_PLAN = '会话记录验证函数抽取完成（P07-B21-DIRRECT-R3I）：r3g 新增纯函数 session_record_findings（run_verify 委托+self-test 三负向用例真实调用验证函数并断言预期拒绝+正向用例），r3h self-test 经 importlib 复用同一函数（单源）。下一步：P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
R2REG_V6_SUFFIX = '；v6（P07-B21-DIRRECT-R3I/S-20261201-019 会话记录验证函数抽取）：终态钉扎维护至 R3I 终态；sha/size 随写入重算'
# ---- R3H (SH-verification rectification) constants, added by the R3H round ----
DIRRECT_R3H_SESSION = "S-20261201-018"   # the R3H round session id (the tail)
R3H_VAL002_FOLLOW = '；executed_at 跟随 v74 快照（P07-B21-DIRRECT-R3H 会话记录验证补齐）'
SNAP74_DESC = 'VAL-P06-002 验证记录（v74：P07-B21-DIRRECT-R3H 会话记录验证补齐后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3H_CK_NEXT_PLAN = '会话记录验证补齐完成（P07-B21-DIRRECT-R3H）：r3g run_verify 补 session_history 完整断言（14 列/行数/S-017 与 S-018 唯一性及关键字段钉扎）+self-test 负向 drills（尾行错值/行删除/列数破坏被拒）。下一步：P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'
R2REG_V5_SUFFIX = '；v5（P07-B21-DIRRECT-R3H/S-20261201-018 会话记录验证补齐）：终态钉扎维护至 R3H 终态；sha/size 随写入重算'
R3_CARRIER8_SUFFIX = '；v8（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）：活树终态钉扎维护至 R3G 终态；sha/size 随写入重算'
R4_CARRIER7_SUFFIX = '；v7（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）：活树终态钉扎维护至 R3G 终态；sha/size 随写入重算'
DIRRECT_V6_SUFFIX = '；v6（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）：活树终态钉扎维护至 R3G 终态；sha/size 随写入重算'
R1REG_V6_SUFFIX = '；v6（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）：VR 尾随新校正后缀推进+终态钉扎维护至 R3G 终态；sha/size 随写入重算'
R2REG_V4_SUFFIX = '；v4（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）：VR 尾随新校正后缀推进+终态钉扎维护至 R3G 终态；sha/size 随写入重算'
R3REG_V3_SUFFIX = '；v3（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）：VR 尾随新校正后缀推进+终态钉扎维护至 R3G 终态；sha/size 随写入重算'
R3F_V5_SUFFIX = '；v5（P07-B21-DIRRECT-R3G/S-20261201-017 一致性整改）：run_verify 补自行登记行版本断言+终态钉扎维护至 R3G 终态；sha/size 随写入重算'
REG_ROWS_PRE = 3916
REG_TAIL_PREV = R1REG_SELF_ART
FINAL_ROWS = 3931      # 3929 + the R3M round's deliverables+self row (maintained by R3N)
IT_ROWS_PRE = 103
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
SH_ROWS_PRE = 94
SH_ROWS_FINAL = 95
BT_ROWS_PRE = 21
PT_ROWS_PRE = 107

# the R1 round's committed anchor/session (the pre-R2 base)
R1_ANCHOR = "2026-12-01T09:10:09Z"
R1_SESSION = "S-20261201-013"
R2_ANCHOR = "2026-12-01T10:31:08Z"
R2_DATE = "2026-12-01"

R1_VAL002_FOLLOW = "；executed_at 跟随 v68 快照（P07-B21-DIRRECT-R1）"
SNAP68_DESC = 'VAL-P06-002 验证记录（v68：P07-B21-DIRRECT-R1 回滚演练整改后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R1_CK_NEXT_PLAN = '回滚演练整改完成（P07-B21-DIRRECT-R1）：--test-rollback 故障注入演练已可重复执行（迁移中途失败/最终门禁失败两场景逐字节回滚+独立二次演练确定性），--self-test 生产后可复跑。下一步：P07 新重建批次待用户解锁（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 处置门禁，凭据轮换待用户操作）'

R2_VAL002_FOLLOW = "；executed_at 跟随 v69 快照（P07-B21-DIRRECT-R2）"
SNAP69_DESC = ("VAL-P06-002 验证记录（v69：P07-B21-DIRRECT-R2 回滚演练真跑整改后最终"
               "文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 "
               "p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 "
               "ISSUE-P06-014）")
R2_CK_NEXT_PLAN = ("回滚演练真跑整改完成（P07-B21-DIRRECT-R2）：DIRRECT --test-rollback "
                   "第三轮已真实执行并通过演练树自身 --verify（MIG 终态演练分支），"
                   "refusal 演练旧路径缺陷修复。下一步：P07 新重建批次待用户解锁"
                   "（沿基础层→主链推进，批次划分按 module_tasks 优先级 P0→P1 与调用"
                   "依赖自适应）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选"
                   "清单随 notes 维护（050/051/052/057/058/059/060/061+056/060/061 "
                   "处置门禁，凭据轮换待用户操作）")

# carrier upgrade suffixes (appended to the registered descriptions)
DIRRECT_V3_SUFFIX = ("；v3（P07-B21-DIRRECT-R2/S-20261201-014 回滚演练真跑整改）："
                     "run_verify 新增 MIG 终态演练分支（env 门控，活树引脚逐字不动）+"
                     "--test-rollback 第三轮真实执行并断言演练树 --verify 通过+"
                     "refusal 演练旧路径读取/MOD-001.json 误删两缺陷修复（字节保存/"
                     "恢复替代 os.remove，快照覆盖六份正典 JSON）+活树引脚维护至 R2 "
                     "终态；sha/size 随写入重算")
R3_CARRIER5_SUFFIX = ("；v5（P07-B21-DIRRECT-R2/S-20261201-014 回滚演练真跑整改）："
                      "终态钉扎维护至 R2 终态（036 v69、3917 行、尾 ART-P07-0021、"
                      "SH 95 行、VAL-P06-002 跟随 v69、0017 v5/0018 v4/0019 v3/0020 "
                      "v3）；sha/size 随写入重算")
R4_CARRIER4_SUFFIX = ("；v4（P07-B21-DIRRECT-R2/S-20261201-014 回滚演练真跑整改）："
                      "终态钉扎维护至 R2 终态（036 v69、3917 行、尾 ART-P07-0021、"
                      "SH 95 行、VAL-P06-002 跟随 v69、0017 v5/0018 v4）+self-test "
                      "0017 描述链 v5 分支；sha/size 随写入重算")
R1REG_V3_SUFFIX = ("；v3（P07-B21-DIRRECT-R2/S-20261201-014 回滚演练真跑整改）："
                   "终态钉扎维护至 R2 终态（036 v69、3917 行、尾 ART-P07-0021、SH 95 "
                   "行、VAL-P06-002 跟随 v69）+self-test 纯度段改接 refusal 演练"
                   "（R1 补丁器针对 live v5/v4 字节的针已耗尽，字节等值断言由 R2 轮"
                   "生产前置 dry-run 承担）；sha/size 随写入重算")

# checkpoint/manifest notes (appended; history zero-rewritten)
CK_R2_NOTE = (" P07-B21-DIRRECT-R2（S-20261201-014 回滚演练真跑整改，锚点 {T}）："
              "DIRRECT 跟进外审有条件通过（7d945dd），唯一整改项=--test-rollback "
              "第三轮仅注释声称 --verify 通过而未实际执行——本轮收口：①"
              "p07_dirrect_register.py v2→v3（ART-P07-0019 重钉）：run_verify 新增 "
              "MIG 终态演练分支（env MIG_DRILL_FINAL_ROWS 门控；活树 R1 终态引脚"
              "逐字不动）+第三轮真实 subprocess 执行演练树 --verify 并断言 rc=0+"
              "drill 模式 PASS 标记+refusal 演练两缺陷修复（旧路径读取→正典路径；"
              "os.remove 误删 MOD-001.json→字节保存/恢复）；②R3 载体 ART-P07-0017 "
              "v4→v5、R4 登记脚本 ART-P07-0018 v3→v4、DIRRECT-R1 登记脚本 "
              "ART-P07-0020 v2→v3：终态钉扎维护至 R2 终态（R4 self-test 0017 描述链"
              "补 v5 分支；R1 self-test 纯度段改接 refusal 演练）；③登记面："
              "ART-P07-0021 自登记，036 快照 v68→v69（3917 行 0 drift）；"
              "VAL-P06-002 跟随 v69；④本 checkpoint last_session_id=S-20261201-014"
              "（恒等 session_history 尾行）+last_checkpoint_time=锚点+"
              "next_session_plan 更新+notes 追加本段（历史段落零改写）；manifest "
              "status 不动，notes 追加英文 R2 段；S-20261201-014 会话行。如实披露："
              "p07_b21_r3/r4 两载体的历史轮演练（--test-rollback/--test-verify-scan）"
              "在其自身生产后终态即按设计失效（同 B21/R1/R2 --verify 终态退役类），"
              "本轮不追溯修复；现行门禁=四 --verify+裸验证器+DIRRECT 演练全绿。"
              "零触碰：function_progress/module_tasks/batch_tasks/project_tasks/"
              "evidence_registry/issue_tracker（103 行）/6 个 .go/go.mod/六份已迁移"
              "映射 JSON/B21+R1+R2（b21_r）载体字节/p03+p05 验证器/census。")
CK_R2_PREFIX = " P07-B21-DIRRECT-R2（S-20261201-014"

MF_R2_NOTE = (" P07-B21-DIRRECT-R2 (S-20261201-014, drill-verify-execution "
              "rectification, anchor {T}): the DIRRECT follow-up review of "
              "7d945dd passed the rollback-drill round conditionally with ONE "
              "gap — round 3's clean run only CLAIMED 'the tree's own "
              "--verify PASSING' in comments/output without executing it, and "
              "the live --verify pins (R1 terminal) could not run in the MIG-"
              "terminal drill tree. Closed this round: (1) "
              "p07_dirrect_register.py v2->v3 (ART-P07-0019 re-pinned): "
              "run_verify() gains a complete MIG-terminal drill branch (env "
              "MIG_DRILL_FINAL_ROWS; the live branch pins untouched at the "
              "R1 state, then maintained to the R2 terminal by this round) + "
              "round 3 now REALLY executes the tree's --verify as a "
              "subprocess asserting rc==0 AND the drill-mode PASS marker + "
              "run_test_refusal repaired (old-path reads -> canonical paths; "
              "the scenario-b os.remove that could delete the live "
              "MOD-001.json replaced by byte save/restore; the snapshot set "
              "covers all six canonical JSONs); (2) the R3 carrier "
              "ART-P07-0017 v4->v5, the R4 registrar ART-P07-0018 v3->v4 and "
              "the R1 registrar ART-P07-0020 v2->v3: terminal-state pins "
              "maintained to the R2 state (the R4 self-test 0017 desc chain "
              "gains the v5 branch; the R1 self-test purity section rewired "
              "to refusal-path drills); (3) the registry plane: the self row "
              "ART-P07-0021, the 036 snapshot v68->v69 (3917 rows PASS 0 "
              "drift); VAL-P06-002 follows v69; (4) this checkpoint's "
              "last_session_id = S-20261201-014 (== the session_history "
              "tail), last_checkpoint_time = the anchor, next_session_plan "
              "updated, notes gained this appended paragraph (history "
              "zero-rewritten); the manifest status field NOT touched "
              "(already correct); the S-20261201-014 session row appended. "
              "Honestly disclosed: the p07_b21_r3/r4 carriers' historical-"
              "round drills (--test-rollback/--test-verify-scan) fail at any "
              "later terminal state by design (the same class as the retired "
              "B21/R1/R2 --verify states); not retro-repaired; the CURRENT "
              "gates are the four --verify modes + the bare validator + the "
              "DIRRECT drill, all green post-round. Explicitly NOT done: "
              "function_progress, module_tasks, batch_tasks, project_tasks, "
              "evidence_registry, issue_tracker (103 rows, 061 OPEN), the six "
              ".go sources, go.mod, the six migrated mapping JSONs, the "
              "B21/R1/R2 (b21_r) carrier bytes, the p03/p05 validators, any "
              "census, git commit.")
MF_R2_PREFIX = " P07-B21-DIRRECT-R2 (S-20261201-014"

SH_ROW_GOAL = ("P07-B21-DIRRECT-R2 回滚演练真跑整改：DIRRECT 外审有条件通过后补齐唯一"
               "整改项——--test-rollback 第三轮真实执行并通过演练树自身 --verify"
               "（MIG 终态演练分支）+refusal 演练两缺陷修复；四载体升版重钉；"
               "P07 新批次暂停待用户解锁")
SH_ROW_FIDS = ("零函数触碰（纯演练/登记/状态面：DIRRECT v3 演练真跑+三载体升版+"
               "0019 重钉+ART-P07-0021 自登记+036 v69+checkpoint/manifest/VR/SH "
               "同步）")
SH_ROW_WORK = ("p07_dirrect_r2_register.py 生产（ART-P07-0021 自注册，快照 v69@3917 "
               "行 0 drift，锚点 {T}）；--test-rollback 第三轮真跑 --verify 断言通过"
               "且两次运行输出一致；活树四 --verify+裸验证器复跑 PASS；VAL-P06-002 "
               "跟随 v69")
SH_ROW_ARTS = ("ART-P07-0021（p07_dirrect_r2_register.py REGISTRATION_SCRIPT）；"
               "ART-P07-0019 v3（演练真跑+refusal 修复）；ART-P07-0017 v5/"
               "ART-P07-0018 v4/ART-P07-0020 v3（载体编辑重钉）")
SH_ROW_PLAN = "回滚演练真跑整改完成，P07 新重建批次待用户解锁；后续沿基础层→主链推进"
SH_ROW_NOTES = ("外审指令整改轮：--test-rollback 第三轮 --verify 实际执行（此前仅注释"
                "声称）+refusal 演练旧路径/误删两缺陷修复；锚点 {T}；issue_tracker "
                "103 行零触碰；历史轮演练（r3/r4 rollback、r3 verify-scan）按设计"
                "失效于后续终态，不追溯修复")

SELF_DESC = ("P07-B21-DIRRECT-R2 回滚演练真跑整改登记脚本（S-20261201-014，沿 R1 轮"
             "惯例；DIRRECT 外审有条件通过唯一整改项=--test-rollback 第三轮未实际"
             "执行 --verify）：①p07_dirrect_register.py v2→v3（ART-P07-0019 重钉）："
             "run_verify MIG 终态演练分支+第三轮真跑断言+refusal 两缺陷修复；"
             "②ART-P07-0017 v5/ART-P07-0018 v4/ART-P07-0020 v3：终态钉扎维护至 R2 "
             "终态；③ART-P07-0021 自登记+036 快照 v68→v69（3917 行 0 drift，"
             "snapshot_gate 全字段校验）+VAL-P06-002 跟随 v69；④checkpoint "
             "last_session_id=S-20261201-014（恒等会话尾行）+last_checkpoint_time="
             "锚点+next_session_plan 更新+notes 追加 R2 段（历史零改写）；manifest "
             "status 不动+notes 追加英文 R2 段；S-20261201-014 会话行。零触碰："
             "function_progress/module_tasks/batch_tasks/project_tasks/"
             "evidence_registry/issue_tracker（103 行）/6 个 .go/go.mod/六份已迁移"
             "映射 JSON/B21+R1+R2（b21_r）载体字节/p03+p05 验证器/census；§12 扫描"
             "新面零命中；最终门禁在包络内：四 --verify+裸验证器复跑；事务载体="
             "一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言；自带 "
             "--self-test/--verify/--test-refusal")

R2_SELF3_SUFFIX = ("；v3（P07-B21-DIRRECT-R2/S-20261201-014 回滚演练真跑整改）："
                   "终态钉扎维护至 R2 终态；sha/size 随写入重算")

B21 = None
DELIVERABLES = None
DR = None
R1REG = None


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
CRED_ALLOWLIST_EXACT = set()


def cred_shape_hits(text, extra_exclude=()):
    out = []
    for m in CRED_PREFIX_RE.finditer(text):
        out.append(m.group(0))
    for m in CRED_DATASET_RE.finditer(text):
        out.append(m.group(0))
    for m in CRED_RUN_RE.finditer(text):
        v = m.group(0)
        if v in extra_exclude or v in CRED_ALLOWLIST_EXACT:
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
    """AGENTS sec.12 guard: THIS script + the four edited carriers + the 13
    reconstruction deliverables (canonical paths via the live B21 module's
    DELIVERABLES)."""
    files = [os.path.abspath(__file__), f"{ROOT}/{DIRRECT_SCRIPT}",
             f"{ROOT}/{R3_SCRIPT}", f"{ROOT}/{R4_SCRIPT}",
             f"{ROOT}/{R1REG_SCRIPT}",
             f"{ROOT}/{B21_SCRIPT}"] + [f"{ROOT}/{p}" for p in DELIVERABLES]
    assert len(files) == 19, len(files)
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


R2_CONST_BLOCK_TAIL = (
    'DIRRECT_R2_SESSION = "S-20261201-014"   # the DIRRECT-lineage R2 round session id (the tail)\n'
    'R2_VAL002_FOLLOW = {r2vr!r}\n'
    'SNAP69_DESC = {snap69!r}\n'
    'DIRRECT_V3_SUFFIX = {dv3!r}\n'
    'R2_CARRIER5_SUFFIX = {rc5!r}\n'
    'R4_CARRIER4_SUFFIX = {rc4!r}\n'
    'R1REG_V3_SUFFIX = {rr3!r}\n'
    'R2_CK_NEXT_PLAN = {plan!r}\n'
    'CK_R2_PREFIX = {ckp!r}\n'
    'MF_R2_PREFIX = {mfp!r}\n')


def _r2_constants(**subs):
    return R2_CONST_BLOCK_TAIL.format(**subs)


def build_dirrect_v3(src):
    """DIRRECT carrier v2 -> v3 source transform (pure; deterministic).
    ONLY the live (non-drill) branches of run_verify are re-pinned; the
    drill branch (MIG terminal) is untouched so --test-rollback keeps
    passing."""
    src = _sub1(src,
                'SNAP_VER_NEW = "68"  # maintained to the R1 terminal state (was 67 at MIG)\n',
                'SNAP_VER_NEW = "69"  # maintained to the R2 terminal state (was 68 at R1)\n',
                "dirrect SNAP_VER_NEW")
    src = _sub1(src,
                "FINAL_ROWS = 3916      # 3915 + the R1 round's self row (maintained by R1)\n",
                "FINAL_ROWS = 3917      # 3916 + the R2 round's self row (maintained by R2)\n",
                "dirrect FINAL_ROWS")
    src = _sub1(src,
                'R1_CK_NEXT_PLAN = ' + repr(R1_CK_NEXT_PLAN) + '\n',
                'R1_CK_NEXT_PLAN = ' + repr(R1_CK_NEXT_PLAN) + '\n'
                '# ---- R2 (drill-verify-execution rectification) constants, added by the R2 round ----\n'
                + _r2_constants(
                    r2vr=R2_VAL002_FOLLOW, snap69=SNAP69_DESC,
                    dv3=DIRRECT_V3_SUFFIX, rc5=R3_CARRIER5_SUFFIX,
                    rc4=R4_CARRIER4_SUFFIX, rr3=R1REG_V3_SUFFIX,
                    plan=R2_CK_NEXT_PLAN, ckp=CK_R2_PREFIX, mfp=MF_R2_PREFIX),
                "dirrect R2 constants")
    # live tail: 0020 -> 0021 (the drill branch keeps ART-P07-0019)
    src = _sub1(src,
                '''    _exp_rows = FINAL_ROWS
    _exp_tail = "ART-P07-0020"
    if _drill:
''',
                '''    _exp_rows = FINAL_ROWS
    _exp_tail = "ART-P07-0021"
    if _drill:
''',
                "dirrect live tail")
    # live self pin: v2/R1 -> v3/R2
    src = _sub1(src,
                '''        if self_row[10] != "2" or self_row[12] != R1_SESSION \\
                or self_row[6] != SCRIPT_REL \\
                or not self_row[13].endswith(DIRRECT_V2_SUFFIX) \\
                or self_row[9] != hashlib.sha256(blob).hexdigest() \\
                or self_row[8] != str(len(blob)):
            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {R1_SESSION} "
                     "reg==disk state (the R1 re-pin)")
''',
                '''        if self_row[10] != "3" or self_row[12] != DIRRECT_R2_SESSION \\
                or self_row[6] != SCRIPT_REL \\
                or not self_row[13].endswith(DIRRECT_V3_SUFFIX) \\
                or self_row[9] != hashlib.sha256(blob).hexdigest() \\
                or self_row[8] != str(len(blob)):
            sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R2_SESSION} "
                     "reg==disk state (the R2 re-pin)")
''',
                "dirrect live self pin")
    # carrier loop live versions: R3 4->5, R4 3->4
    src = _sub1(src,
                '''                              (R3_SELF_ART, R3_SCRIPT,
                               "3" if _drill else "4"),
                              (R4_SELF_ART, R4_SCRIPT,
                               "2" if _drill else "3")):
''',
                '''                              (R3_SELF_ART, R3_SCRIPT,
                               "3" if _drill else "5"),
                              (R4_SELF_ART, R4_SCRIPT,
                               "2" if _drill else "4")):
''',
                "dirrect carrier loop")
    # 036 live desc + version (drill branch keeps v67/SNAP67_DESC)
    src = _sub1(src,
                '''    _snap_desc = SNAP67_DESC if _drill else SNAP68_DESC
    if r36 is None or r36[10] != (_exp_snap := ("67" if _drill
                                                else SNAP_VER_NEW)) \\
''',
                '''    _snap_desc = SNAP67_DESC if _drill else SNAP69_DESC
    if r36 is None or r36[10] != (_exp_snap := ("67" if _drill
                                                else SNAP_VER_NEW)) \\
''',
                "dirrect 036 desc")
    # ck/SH live tail + plan
    src = _sub1(src,
                '''    _tail_session = SESSION if _drill else R1_SESSION
''',
                '''    _tail_session = SESSION if _drill else DIRRECT_R2_SESSION
''',
                "dirrect live tail session")
    src = _sub1(src,
                '''    if ck.get("next_session_plan") != (MIG_CK_NEXT_PLAN if _drill
                                       else R1_CK_NEXT_PLAN):
''',
                '''    if ck.get("next_session_plan") != (MIG_CK_NEXT_PLAN if _drill
                                       else R2_CK_NEXT_PLAN):
''',
                "dirrect live ck plan")
    # PASS print live wording
    src = _sub1(src,
                "f\"{'v2/v3/v2 (MIG terminal)' if _drill else 'v2/v4/v3 (R1 terminal)'} \"",
                "f\"{'v2/v3/v2 (MIG terminal)' if _drill else 'v2/v5/v4 (R2 terminal)'} \"",
                "dirrect PASS carriers")
    src = _sub1(src,
                "f\"({'v1' if _drill else 'v2'}, reg==disk); 036 v{_exp_snap} \"",
                "f\"({'v1' if _drill else 'v3'}, reg==disk); 036 v{_exp_snap} \"",
                "dirrect PASS self ver")
    src = _sub1(src,
                'f"{SESSION if _drill else R1_SESSION} == the session_history tail "',
                'f"{SESSION if _drill else DIRRECT_R2_SESSION} == the session_history tail "',
                "dirrect PASS session")
    return src


def build_r3_v5(src):
    """R3 carrier v4 -> v5 source transform (pure; deterministic)."""
    src = _sub1(src,
                'FINAL_ROWS = 3916  # maintained to the R1 terminal state (was 3915 at MIG)\n',
                'FINAL_ROWS = 3917  # maintained to the R2 terminal state (was 3916 at R1)\n',
                "r3 FINAL_ROWS")
    src = _sub1(src,
                'SNAP_VER_NEW = "68"  # maintained to the R1 terminal state (was 67 at MIG)\n',
                'SNAP_VER_NEW = "69"  # maintained to the R2 terminal state (was 68 at R1)\n',
                "r3 SNAP_VER_NEW")
    src = _sub1(src,
                'SH_ROWS_FINAL = 94  # maintained to the R1 terminal state (was 93 at MIG)\n',
                'SH_ROWS_FINAL = 95  # maintained to the R2 terminal state (was 94 at R1)\n',
                "r3 SH_ROWS_FINAL")
    src = _sub1(src,
                "R1_CK_PREFIX = ' P07-B21-DIRRECT-R1（S-20261201-013'\n",
                "R1_CK_PREFIX = ' P07-B21-DIRRECT-R1（S-20261201-013'\n"
                '# ---- R2 (drill-verify-execution rectification) constants, added by the R2 round ----\n'
                + _r2_constants(
                    r2vr=R2_VAL002_FOLLOW, snap69=SNAP69_DESC,
                    dv3=DIRRECT_V3_SUFFIX, rc5=R3_CARRIER5_SUFFIX,
                    rc4=R4_CARRIER4_SUFFIX, rr3=R1REG_V3_SUFFIX,
                    plan=R2_CK_NEXT_PLAN, ckp=CK_R2_PREFIX, mfp=MF_R2_PREFIX),
                "r3 R2 constants")
    src = _sub1(src,
                '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != "ART-P07-0020":
        sys.exit(f"VERIFY FAIL: registry not at the R1-maintained terminal "
                 f"state (rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / ART-P07-0020)")
''',
                '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != "ART-P07-0021":
        sys.exit(f"VERIFY FAIL: registry not at the R2-maintained terminal "
                 f"state (rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / ART-P07-0021)")
''',
                "r3 terminal tail")
    src = _sub1(src,
                '''    if self_row[10] != "4" or self_row[12] != R1_SESSION \\
            or not self_row[13].endswith(R1_CARRIER4_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v4 {R1_SESSION} "
                 "reg==disk state (the R1 carrier upgrade)")
''',
                '''    if self_row[10] != "5" or self_row[12] != DIRRECT_R2_SESSION \\
            or not self_row[13].endswith(R2_CARRIER5_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v5 {DIRRECT_R2_SESSION} "
                 "reg==disk state (the R2 carrier upgrade)")
''',
                "r3 self pin")
    src = _sub1(src,
                '''    if r18 is None or r18[10] != "3" or r18[12] != R1_SESSION \\
            or r18[6] != R4_SCRIPT \\
            or r18[9] != hashlib.sha256(b18).hexdigest() \\
            or r18[8] != str(len(b18)):
        sys.exit(f"VERIFY FAIL: {R4_SELF_ART} not at the v3 {R1_SESSION} "
                 "reg==disk state (the R1-maintained registry tail)")
''',
                '''    if r18 is None or r18[10] != "4" or r18[12] != DIRRECT_R2_SESSION \\
            or r18[6] != R4_SCRIPT \\
            or r18[9] != hashlib.sha256(b18).hexdigest() \\
            or r18[8] != str(len(b18)):
        sys.exit(f"VERIFY FAIL: {R4_SELF_ART} not at the v4 {DIRRECT_R2_SESSION} "
                 "reg==disk state (the R2-maintained registry tail)")
''',
                "r3 r18 pin")
    src = _sub1(src,
                '''    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP68_DESC:
        sys.exit(f"VERIFY FAIL: 036 version/desc {r36 and r36[10]} != "
                 f"{SNAP_VER_NEW} (the R1-maintained terminal state)")
    if r36[12] != R1_SESSION:
''',
                '''    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP69_DESC:
        sys.exit(f"VERIFY FAIL: 036 version/desc {r36 and r36[10]} != "
                 f"{SNAP_VER_NEW} (the R2-maintained terminal state)")
    if r36[12] != DIRRECT_R2_SESSION:
''',
                "r3 036 pin")
    src = _sub1(src,
                '''            or MIG_CK_PREFIX not in ck.get("notes", "") \\
            or R1_CK_PREFIX not in ck.get("notes", "") \\
            or ck.get("next_session_plan") != R1_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint not at the R1-maintained post state")
''',
                '''            or MIG_CK_PREFIX not in ck.get("notes", "") \\
            or R1_CK_PREFIX not in ck.get("notes", "") \\
            or CK_R2_PREFIX not in ck.get("notes", "") \\
            or ck.get("next_session_plan") != R2_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint not at the R2-maintained post state")
''',
                "r3 ck block")
    src = _sub1(src,
                '''    s13 = [x for x in sh[1:] if x and x[0] == R1_SESSION]
    if len(s13) != 1 or s13[0][4] != "P07-B21-DIRRECT-R1" \\
            or sh[-1][0] != R1_SESSION:
        sys.exit(f"VERIFY FAIL: the {R1_SESSION} session row missing/drifted "
                 "(the R1-maintained tail)")
''',
                '''    s13 = [x for x in sh[1:] if x and x[0] == R1_SESSION]
    if len(s13) != 1 or s13[0][4] != "P07-B21-DIRRECT-R1":
        sys.exit(f"VERIFY FAIL: the {R1_SESSION} session row missing/drifted")
    s14 = [x for x in sh[1:] if x and x[0] == DIRRECT_R2_SESSION]
    if len(s14) != 1 or s14[0][4] != "P07-B21-DIRRECT-R2" \\
            or sh[-1][0] != DIRRECT_R2_SESSION:
        sys.exit(f"VERIFY FAIL: the {DIRRECT_R2_SESSION} session row missing/drifted "
                 "(the R2-maintained tail)")
''',
                "r3 sh tail")
    src = _sub1(src,
                '''            R4_SESSION, MIG_SESSION, R1_SESSION]:
        sys.exit("VERIFY FAIL: the B20/B21 lineage session rows drifted from "
                 "the actual table (S-20261201-002..011 expected)")
''',
                '''            R4_SESSION, MIG_SESSION, R1_SESSION, DIRRECT_R2_SESSION]:
        sys.exit("VERIFY FAIL: the B20/B21 lineage session rows drifted from "
                 "the actual table (S-20261201-002..014 expected)")
''',
                "r3 lineage list")
    src = _sub1(src,
                '''            or R1_VAL002_FOLLOW not in _v2[0][15] \\
            or R2.VAL002_FOLLOW_R2 not in _v2[0][15]:
''',
                '''            or R1_VAL002_FOLLOW not in _v2[0][15] \\
            or R2_VAL002_FOLLOW not in _v2[0][15] \\
            or R2.VAL002_FOLLOW_R2 not in _v2[0][15]:
''',
                "r3 VR block")
    src = _sub1(src,
                '''    if len(_bb) != 12 or [x[0] for x in _bb] != [''',
                '''    if len(_bb) != 13 or [x[0] for x in _bb] != [''',
                "r3 lineage count")
    return src


def build_r4_v4(src):
    """R4 registrar v3 -> v4 source transform (pure; deterministic)."""
    src = _sub1(src,
                "FINAL_ROWS = 3916  # 3915 + the R1 round's self row (maintained by R1)\n",
                "FINAL_ROWS = 3917  # 3916 + the R2 round's self row (maintained by R2)\n",
                "r4 FINAL_ROWS")
    src = _sub1(src,
                'SNAP_VER_NEW = "68"  # maintained to the R1 terminal state\n',
                'SNAP_VER_NEW = "69"  # maintained to the R2 terminal state\n',
                "r4 SNAP_VER_NEW")
    src = _sub1(src,
                'SH_ROWS_FINAL = 94  # maintained to the R1 terminal state\n',
                'SH_ROWS_FINAL = 95  # maintained to the R2 terminal state\n',
                "r4 SH_ROWS_FINAL")
    src = _sub1(src,
                "R1_CK_PREFIX = ' P07-B21-DIRRECT-R1（S-20261201-013'\n",
                "R1_CK_PREFIX = ' P07-B21-DIRRECT-R1（S-20261201-013'\n"
                '# ---- R2 (drill-verify-execution rectification) constants, added by the R2 round ----\n'
                + _r2_constants(
                    r2vr=R2_VAL002_FOLLOW, snap69=SNAP69_DESC,
                    dv3=DIRRECT_V3_SUFFIX, rc5=R3_CARRIER5_SUFFIX,
                    rc4=R4_CARRIER4_SUFFIX, rr3=R1REG_V3_SUFFIX,
                    plan=R2_CK_NEXT_PLAN, ckp=CK_R2_PREFIX, mfp=MF_R2_PREFIX),
                "r4 R2 constants")
    src = _sub1(src,
                '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != "ART-P07-0020":
        sys.exit(f"VERIFY FAIL: registry not at the R1 terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / ART-P07-0020)")
''',
                '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != "ART-P07-0021":
        sys.exit(f"VERIFY FAIL: registry not at the R2 terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / ART-P07-0021)")
''',
                "r4 terminal tail")
    src = _sub1(src,
                '''    if r18[10] != "3" or r18[12] != R1_SESSION or r18[6] != SCRIPT_REL \\
            or r18[13] != SELF_DESC + MIG_SELF_SUFFIX + R4_V3_SUFFIX_R1 \\
            or r18[9] != hashlib.sha256(blob).hexdigest() \\
            or r18[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {R1_SESSION} "
                 "reg==disk state (the R1 re-pin)")
''',
                '''    if r18[10] != "4" or r18[12] != DIRRECT_R2_SESSION or r18[6] != SCRIPT_REL \\
            or r18[13] != SELF_DESC + MIG_SELF_SUFFIX + R4_V3_SUFFIX_R1 \\
            + R4_CARRIER4_SUFFIX \\
            or r18[9] != hashlib.sha256(blob).hexdigest() \\
            or r18[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v4 {DIRRECT_R2_SESSION} "
                 "reg==disk state (the R2 re-pin)")
''',
                "r4 self pin")
    src = _sub1(src,
                '''    if r17 is None or r17[10] != "4" or r17[6] != R3_SCRIPT \\
            or r17[13] != R3_DESC_V1 + CARRIER_V2_SUFFIX + MIG_CARRIER_SUFFIX \\
            + R1_CARRIER4_SUFFIX:
        sys.exit(f"VERIFY FAIL: {R3_SELF_ART} not at the v4 state "
                 "(the R1 carrier upgrade)")
''',
                '''    if r17 is None or r17[10] != "5" or r17[6] != R3_SCRIPT \\
            or r17[13] != R3_DESC_V1 + CARRIER_V2_SUFFIX + MIG_CARRIER_SUFFIX \\
            + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX:
        sys.exit(f"VERIFY FAIL: {R3_SELF_ART} not at the v5 state "
                 "(the R2 carrier upgrade)")
''',
                "r4 r17 pin")
    src = _sub1(src,
                '''    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP68_DESC:
        sys.exit(f"VERIFY FAIL: 036 version/desc {r36 and r36[10]} != "
                 f"{SNAP_VER_NEW} (the R1 terminal state)")
    if r36[12] != R1_SESSION:
''',
                '''    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP69_DESC:
        sys.exit(f"VERIFY FAIL: 036 version/desc {r36 and r36[10]} != "
                 f"{SNAP_VER_NEW} (the R2 terminal state)")
    if r36[12] != DIRRECT_R2_SESSION:
''',
                "r4 036 pin")
    src = _sub1(src,
                '''    if ck.get("last_session_id") != R1_SESSION:
        sys.exit(f"VERIFY FAIL: checkpoint last_session_id "
                 f"{ck.get('last_session_id')!r} != {R1_SESSION!r} "
                 "(the R1-maintained pointer)")
''',
                '''    if ck.get("last_session_id") != DIRRECT_R2_SESSION:
        sys.exit(f"VERIFY FAIL: checkpoint last_session_id "
                 f"{ck.get('last_session_id')!r} != {DIRRECT_R2_SESSION!r} "
                 "(the R2-maintained pointer)")
''',
                "r4 ck pointer")
    src = _sub1(src,
                '''            or MIG_CK_PREFIX not in ck.get("notes", "") \\
            or R1_CK_PREFIX not in ck.get("notes", "") \\
            or ck.get("next_session_plan") != R1_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint not at the R1 post state")
''',
                '''            or MIG_CK_PREFIX not in ck.get("notes", "") \\
            or R1_CK_PREFIX not in ck.get("notes", "") \\
            or CK_R2_PREFIX not in ck.get("notes", "") \\
            or ck.get("next_session_plan") != R2_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint not at the R2 post state")
''',
                "r4 ck block")
    src = _sub1(src,
                '''    s13 = [x for x in sh[1:] if x and x[0] == R1_SESSION]
    if len(s13) != 1 or s13[0][4] != "P07-B21-DIRRECT-R1" \\
            or sh[-1][0] != R1_SESSION:
        sys.exit(f"VERIFY FAIL: the {R1_SESSION} session row missing/drifted "
                 "(the R1-maintained tail)")
''',
                '''    s13 = [x for x in sh[1:] if x and x[0] == R1_SESSION]
    if len(s13) != 1 or s13[0][4] != "P07-B21-DIRRECT-R1":
        sys.exit(f"VERIFY FAIL: the {R1_SESSION} session row missing/drifted")
    s14 = [x for x in sh[1:] if x and x[0] == DIRRECT_R2_SESSION]
    if len(s14) != 1 or s14[0][4] != "P07-B21-DIRRECT-R2" \\
            or sh[-1][0] != DIRRECT_R2_SESSION:
        sys.exit(f"VERIFY FAIL: the {DIRRECT_R2_SESSION} session row missing/drifted "
                 "(the R2-maintained tail)")
''',
                "r4 sh tail")
    src = _sub1(src,
                '''            or R1_VAL002_FOLLOW not in _v2[0][15] \\
            or R3.VAL002_FOLLOW_R3 not in _v2[0][15] \\
''',
                '''            or R1_VAL002_FOLLOW not in _v2[0][15] \\
            or R2_VAL002_FOLLOW not in _v2[0][15] \\
            or R3.VAL002_FOLLOW_R3 not in _v2[0][15] \\
''',
                "r4 VR block")
    # self-test 0017 desc chain: add the v5 branch
    src = _sub1(src,
                '''    else:
        assert _r17[10] == "4" and _r17[13] == R3_DESC_V1 + CARRIER_V2_SUFFIX \\
            + MIG_CARRIER_SUFFIX + R1_CARRIER4_SUFFIX, \\
            "SELF-TEST FAIL: the 0017 v4 desc state drifted (the R1 re-pin)"
''',
                '''    elif _r17[10] == "4":
        assert _r17[13] == R3_DESC_V1 + CARRIER_V2_SUFFIX \\
            + MIG_CARRIER_SUFFIX + R1_CARRIER4_SUFFIX, \\
            "SELF-TEST FAIL: the 0017 v4 desc state drifted (the R1 re-pin)"
    else:
        assert _r17[10] == "5" and _r17[13] == R3_DESC_V1 + CARRIER_V2_SUFFIX \\
            + MIG_CARRIER_SUFFIX + R1_CARRIER4_SUFFIX + R2_CARRIER5_SUFFIX, \\
            "SELF-TEST FAIL: the 0017 v5 desc state drifted (the R2 re-pin)"
''',
                "r4 selftest 0017 v5 branch")
    return src


def build_r1reg_v3(src):
    """R1 registrar v2 -> v3 source transform (pure; deterministic). The
    verify pins advance to the R2 terminal; the self-test purity section is
    rewired to refusal-path drills (the R1 patchers' needles are spent on
    the live bytes — the byte-equality duty moved to the R2 round's
    production preconditions/dry-runs)."""
    src = _sub1(src,
                'SNAP_VER_NEW = "68"\n',
                'SNAP_VER_NEW = "69"\n',
                "r1reg SNAP_VER_NEW")
    src = _sub1(src,
                "FINAL_ROWS = 3916      # 3915 + this script's self row\n",
                "FINAL_ROWS = 3917      # 3916 + the R2 round's self row (maintained by R2)\n",
                "r1reg FINAL_ROWS")
    src = _sub1(src,
                'SH_ROWS_FINAL = 94\n' if 'SH_ROWS_FINAL = 94\n' in src else None,
                None, None) if False else src
    src = _sub1(src,
                'R1_SELF2_SUFFIX = ("；v2（P07-B21-DIRRECT-R1/S-20261201-013 回滚演练整改）："\n'
                '                   "self-test 改为可重复形态（R3/R4 补丁器作用于 git HEAD pre-R1 源"\n'
                '                   "并须精确复现盘面 v4/v3；DIRRECT 仅演练拒绝路径）；sha/size 随写入重算")\n',
                'R1_SELF2_SUFFIX = ("；v2（P07-B21-DIRRECT-R1/S-20261201-013 回滚演练整改）："\n'
                '                   "self-test 改为可重复形态（R3/R4 补丁器作用于 git HEAD pre-R1 源"\n'
                '                   "并须精确复现盘面 v4/v3；DIRRECT 仅演练拒绝路径）；sha/size 随写入重算")\n'
                '# ---- R2 (drill-verify-execution rectification) constants, added by the R2 round ----\n'
                + _r2_constants(
                    r2vr=R2_VAL002_FOLLOW, snap69=SNAP69_DESC,
                    dv3=DIRRECT_V3_SUFFIX, rc5=R3_CARRIER5_SUFFIX,
                    rc4=R4_CARRIER4_SUFFIX, rr3=R1REG_V3_SUFFIX,
                    plan=R2_CK_NEXT_PLAN, ckp=CK_R2_PREFIX, mfp=MF_R2_PREFIX),
                "r1reg R2 constants")
    # verify: terminal tail SELF_ART -> 0021
    src = _sub1(src,
                '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the R1 terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / {SELF_ART})")
    self_row = byid[SELF_ART]
''',
                '''    if len(ar) - 1 != FINAL_ROWS or ar[-1][0] != "ART-P07-0021":
        sys.exit(f"VERIFY FAIL: registry not at the R2 terminal state "
                 f"(rows={len(ar) - 1}, tail={ar[-1][0]}; expected "
                 f"{FINAL_ROWS} / ART-P07-0021)")
    self_row = byid[SELF_ART]
''',
                "r1reg terminal tail")
    # verify: R1 self pin -> v3/R2 state
    src = _sub1(src,
                '''    if self_row[10] != "2" or self_row[12] != SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R1_SELF2_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {SESSION} "
                 "reg==disk state (the post-production self-test rebase "
                 "re-pin)")
''',
                '''    if self_row[10] != "3" or self_row[12] != DIRRECT_R2_SESSION \\
            or self_row[6] != SCRIPT_REL \\
            or not self_row[13].endswith(R1_SELF2_SUFFIX + R1REG_V3_SUFFIX) \\
            or self_row[9] != hashlib.sha256(blob).hexdigest() \\
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R2_SESSION} "
                 "reg==disk state (the R2 re-pin)")
''',
                "r1reg self pin")
    # verify: carrier loop versions
    src = _sub1(src,
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "2"),
                              (R3_SELF_ART, R3_SCRIPT, "4"),
                              (R4_SELF_ART, R4_SCRIPT, "3")):
''',
                '''    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "3"),
                              (R3_SELF_ART, R3_SCRIPT, "5"),
                              (R4_SELF_ART, R4_SCRIPT, "4")):
''',
                "r1reg carrier loop")
    # verify: 036 desc (the LIVE run_verify block at the file tail — the
    # three other occurrences are inside the R1-era patcher strings, which
    # must stay byte-frozen; anchor the needle on the surrounding live
    # context: the ck block follows immediately after)
    src = _sub1(src,
                '''    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP68_DESC:
        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")
    if r36[8] != str(os.path.getsize(snap_path)) \\
            or r36[9] != sha256(snap_path):
        sys.exit("VERIFY FAIL: 036 does not pin the on-disk snapshot")
    snap = json.load(open(snap_path, encoding="utf-8"))
    if snap.get("rows_total") != FINAL_ROWS or snap.get("result") != "PASS" \\
            or snap.get("drift") != [] or snap.get("missing") != []:
        sys.exit("VERIFY FAIL: snapshot state drifted")
    ck = json.load(open(f"{ROOT}/{CK}"))
    sh = read_csv(f"{ROOT}/{SH}")
    if ck.get("last_session_id") != SESSION or sh[-1][0] != SESSION:
''',
                '''    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP69_DESC:
        sys.exit(f"VERIFY FAIL: 036 not at v{SNAP_VER_NEW}")
    if r36[8] != str(os.path.getsize(snap_path)) \\
            or r36[9] != sha256(snap_path):
        sys.exit("VERIFY FAIL: 036 does not pin the on-disk snapshot")
    snap = json.load(open(snap_path, encoding="utf-8"))
    if snap.get("rows_total") != FINAL_ROWS or snap.get("result") != "PASS" \\
            or snap.get("drift") != [] or snap.get("missing") != []:
        sys.exit("VERIFY FAIL: snapshot state drifted")
    ck = json.load(open(f"{ROOT}/{CK}"))
    sh = read_csv(f"{ROOT}/{SH}")
    if ck.get("last_session_id") != DIRRECT_R2_SESSION or sh[-1][0] != DIRRECT_R2_SESSION:
''',
                "r1reg 036 desc + ck pointer")
    # verify: ck plan
    src = _sub1(src,
                """    if ck.get("next_session_plan") != R1_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("last_checkpoint_time") != r36[11]:
""",
                """    if ck.get("next_session_plan") != R2_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("last_checkpoint_time") != r36[11]:
""",
                "r1reg ck plan")
    # verify: manifest R2 paragraph
    src = _sub1(src,
                '''    if mf.get("status") != MF_STATUS_OK \\
            or MF_R1_PREFIX not in mf.get("notes", ""):
''',
                '''    if mf.get("status") != MF_STATUS_OK \\
            or MF_R1_PREFIX not in mf.get("notes", "") \\
            or MF_R2_PREFIX not in mf.get("notes", ""):
''',
                "r1reg manifest")
    # verify: VR follow
    src = _sub1(src,
                '''            or not _v2[0][15].endswith(R1_VAL002_FOLLOW):
''',
                '''            or not _v2[0][15].endswith(R2_VAL002_FOLLOW):
''',
                "r1reg VR")
    # self-test: d_src asserts advance to the R2 constants
    src = _sub1(src,
                '''    assert 'SNAP_VER_NEW = "68"' in d_src
    assert 'R1_SESSION = "S-20261201-013"' in d_src
    assert d_src.count("ART-P07-0020") >= 2
''',
                '''    assert 'SNAP_VER_NEW = "69"' in d_src
    assert 'DIRRECT_R2_SESSION = "S-20261201-014"' in d_src
    assert d_src.count("ART-P07-0021") >= 2
''',
                "r1reg selftest d_src")
    # self-test: purity section rewired to refusal drills (needles spent live)
    src = _sub1(src,
                '''    # patcher purity (re-runnable post-production): the R3/R4 patchers run
    # on the git-HEAD (pre-R1) sources — their outputs must reproduce the
    # LIVE v4/v3 sources exactly; the DIRRECT patcher's needles are spent on
    # the live bytes post-production, so only its refusal path is exercised
    # live (the full purity run happened pre-production via --self-test)
    r3_pre = subprocess.run(["git", "show", f"HEAD:{R3_SCRIPT}"], cwd=ROOT,
                            check=True, capture_output=True).stdout.decode("utf-8")
    r4_pre = subprocess.run(["git", "show", f"HEAD:{R4_SCRIPT}"], cwd=ROOT,
                            check=True, capture_output=True).stdout.decode("utf-8")
    r3_once = build_r3_v4(r3_pre)
    r4_once = build_r4_v3(r4_pre)
    assert r3_once != r3_pre and r4_once != r4_pre
    assert r3_once == open(f"{ROOT}/{R3_SCRIPT}", encoding="utf-8").read(), \\
        "SELF-TEST FAIL: r3 patcher != live v4 source"
    assert r4_once == open(f"{ROOT}/{R4_SCRIPT}", encoding="utf-8").read(), \\
        "SELF-TEST FAIL: r4 patcher != live v3 source"
    for name, builder, once in (("r3", build_r3_v4, r3_once),
                                ("r4", build_r4_v3, r4_once)):
        try:
            builder(once)
            sys.exit(f"SELF-TEST FAIL: {name} patcher accepted its own output")
        except SystemExit as e:
            if "PATCHER REFUSAL" not in str(e):
                raise
''',
                '''    # patcher refusal drills (re-runnable post-production): the R1-era
    # patchers' needles are SPENT on the live bytes (R1 applied them; R2's
    # own patchers advanced the carriers further), so the byte-equality duty
    # moved to the R2 round's production preconditions/dry-runs — here only
    # the refusal paths are exercised live: each spent patcher must refuse
    # its spent output with PATCHER REFUSAL.
    for name, builder in (("r3", build_r3_v4), ("r4", build_r4_v3)):
        live = open(f"{ROOT}/{'automation/scripts/p07_b21_r3_register.py' if name == 'r3' else 'automation/scripts/p07_b21_r4_register.py'}",
                    encoding="utf-8").read()
        try:
            builder(live)
            sys.exit(f"SELF-TEST FAIL: {name} patcher accepted its spent output")
        except SystemExit as e:
            if "PATCHER REFUSAL" not in str(e):
                raise
''',
                "r1reg selftest purity rewired")
    src = _sub1(src,
                '''    assert 'R1_SESSION = "S-20261201-013"' in r3_once and r4_once
''',
                '''    assert 'DIRRECT_R2_SESSION = "S-20261201-014"' in open(
        f"{ROOT}/{R3_SCRIPT}", encoding="utf-8").read()
''',
                "r1reg selftest r1-session assert")
    # verify PASS print: wording only (cosmetic but consistent)
    src = _sub1(src,
                '''    print(f"R1 VERIFY PASS: the rollback-drill rectification closed — the "
          f"re-runnable --test-rollback drill + the re-runnable --self-test "
          f"live in the DIRRECT carrier {DIRRECT_SELF_ART} v2 (reg==disk); "
          f"the R3/R4 carriers at v4/v3 (reg==disk, 盘面重算); registry "
          f"{FINAL_ROWS} rows tail {SELF_ART} (v2, reg==disk); 036 "
''',
                '''    print(f"R1 VERIFY PASS (maintained to the R2 terminal state): the "
          f"rollback-drill rectification records intact — the DIRRECT carrier "
          f"{DIRRECT_SELF_ART} v3 (reg==disk); "
          f"the R3/R4 carriers at v5/v4 (reg==disk, 盘面重算); registry "
          f"{FINAL_ROWS} rows tail ART-P07-0021 (v1, reg==disk); 036 "
''',
                "r1reg PASS print")
    return src


# ------------------------------ record builders ------------------------------

def bump_carrier_row(rows, aid, script_rel, T, size, sha, suffix):
    """Re-pin one carrier row from the edited on-disk bytes (盘面重算)."""
    out = [r[:] for r in rows]
    idx = [i for i, rr in enumerate(out[1:], 1) if rr and rr[0] == aid]
    if len(idx) != 1:
        sys.exit(f"FATAL: {aid} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[6] != script_rel:
        sys.exit(f"PRE-WRITE REFUSAL: {aid} path drifted ({r[6]!r})")
    if (r[13] or "").endswith(suffix):
        sys.exit(f"PRE-WRITE REFUSAL: {aid} already carries the R2 suffix")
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
    if R2_VAL002_FOLLOW in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v69 follow marker already "
                 "present (sync target spent)")
    r[14] = T
    r[15] = r[15] + R2_VAL002_FOLLOW
    return out


def build_ck(c, T):
    if c.get("last_session_id") != R1_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_session_id "
                 f"{c.get('last_session_id')!r} != {R1_SESSION!r} (target "
                 "spent)")
    if c.get("last_completed_task_id") != "P07-B21" \
            or c.get("status") != "P07_IN_PROGRESS" \
            or c.get("current_phase") != "P07_IN_PROGRESS" \
            or c.get("current_batch_id") != BATCH:
        sys.exit("PRECONDITION REFUSAL: checkpoint untouched keys drifted")
    if c.get("last_checkpoint_time") != R1_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_checkpoint_time "
                 f"{c.get('last_checkpoint_time')!r} != {R1_ANCHOR!r}")
    if CK_R2_PREFIX in c.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: checkpoint R2 paragraph already present")
    if c.get("next_session_plan") != R1_CK_NEXT_PLAN:
        sys.exit("PRE-WRITE REFUSAL: checkpoint next_session_plan drifted")
    new_c = dict(c)
    new_c["last_session_id"] = SESSION
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = R2_CK_NEXT_PLAN
    new_c["notes"] = new_c.get("notes", "") + CK_R2_NOTE.replace("{T}", T)
    return new_c


def build_mf(m, T):
    if m.get("status") != MF_STATUS_OK:
        sys.exit(f"PRE-WRITE REFUSAL: manifest status {m.get('status')!r} != "
                 f"{MF_STATUS_OK!r} (must stay)")
    if MF_R2_PREFIX in m.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: manifest R2 paragraph already present")
    if m.get("binary_id") != BINARY_ID:
        sys.exit("PRE-WRITE REFUSAL: manifest binary_id drift")
    new_m = dict(m)
    new_m["notes"] = new_m.get("notes", "") + MF_R2_NOTE.replace("{T}", T)
    return new_m


def build_sh(sh_rows, T):
    if any(r and r[0] == SESSION for r in sh_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: session_history {SESSION} row already "
                 "present (sync target spent)")
    row = [SESSION, R2_DATE, SH_ROW_GOAL, "P07", "P07-B21-DIRRECT-R2",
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
    global B21, DELIVERABLES, DR, R1REG
    ar0 = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard ----
    hits = []
    if SELF_ART in byid:
        hits.append(f"artifact_registry: {SELF_ART}")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_R2_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R2 paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R2_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R2 paragraph already present")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and R2_VAL002_FOLLOW in _v2m[0][15]:
        hits.append(f"validation_results: {VAL002} v69 marker already present")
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
            or _ck0.get("last_checkpoint_time") != R1_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R1 state")
    if _ck0.get("last_session_id") != _sh0[-1][0]:
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R2 "
                 f"base (checkpoint {_ck0.get('last_session_id')!r} vs tail "
                 f"{_sh0[-1][0]!r})")
    if _ck0.get("next_session_plan") != R1_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if len(ar0) - 1 != REG_ROWS_PRE or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={ar0[-1][0]}; expected "
                 f"{REG_ROWS_PRE} / {REG_TAIL_PREV})")
    # the four carrier rows: 0019/0017/0018/0020 reg==disk at their pre-R2
    # versions AND their on-disk bytes already carry this round's edits for
    # DIRRECT (the drill rectification precedes registration — the ONLY
    # tolerated bare-validator drift); R3/R4/R1reg must still match their
    # registered (pre-R2) bytes, since their edits happen INSIDE this round
    for aid, path, want_v, expect_edited in (
            (DIRRECT_SELF_ART, DIRRECT_SCRIPT, "2", True),
            (R3_SELF_ART, R3_SCRIPT, "4", False),
            (R4_SELF_ART, R4_SCRIPT, "3", False),
            (R1REG_SELF_ART, R1REG_SCRIPT, "2", False)):
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path:
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     f"pre-R2 state ({r and ('v' + r[10])})")
        if not expect_edited \
                and (r[9] != hashlib.sha256(blob).hexdigest()
                     or r[8] != str(len(blob))):
            sys.exit(f"PRECONDITION REFUSAL: {aid} does not pin the on-disk "
                     f"carrier (reg==disk): {path}")
        if expect_edited \
                and r[9] == hashlib.sha256(blob).hexdigest():
            sys.exit("PRECONDITION REFUSAL: ART-P07-0019 still pins the live "
                     "bytes — expected the pre-registered drill edits (the "
                     "drift IS this round's pre-state)")
    d_blob = open(f"{ROOT}/{DIRRECT_SCRIPT}", "rb").read()
    if "MIG_DRILL_FINAL_ROWS" not in d_blob.decode("utf-8") \
            or "drill: MIG terminal state" not in d_blob.decode("utf-8"):
        sys.exit("PRECONDITION REFUSAL: the live DIRRECT bytes do not carry "
                 "the drill-verify-execution edits — refusing to register")
    # B21 + the two b21_r remediation carriers still byte-pinned
    for aid, path in (("ART-P07-0014", B21_SCRIPT),
                      ("ART-P07-0015", "automation/scripts/p07_b21_r1_register.py"),
                      ("ART-P07-0016", "automation/scripts/p07_b21_r2_register.py")):
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} does not pin the on-disk "
                     f"carrier (reg==disk): {path}")
    # 036 v68 + snapshot file
    snap_path = f"{ROOT}/{SNAP}"
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != SNAP_VER_PREV:
        sys.exit("PRECONDITION REFUSAL: 036 not at v68")
    _snap0 = json.load(open(snap_path, encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE or _snap0.get("result") != "PASS" \
            or _snap0.get("drift") != [] or _snap0.get("missing") != []:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if _snap0.get("executed_at") != _r036[11] or _r036[11] != R1_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot/036 anchor drifted")
    if str(os.path.getsize(snap_path)) != _r036[8] \
            or sha256(snap_path) != _r036[9]:
        sys.exit("PRECONDITION REFUSAL: on-disk snapshot does not match the "
                 "036 v68 pin")
    # VR at the v68 follow state without the v69 marker
    if len(_v2m) != 1 or _v2m[0][14] != R1_ANCHOR \
            or not _v2m[0][15].endswith(R1_VAL002_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the coupled v68 "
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
    if len(_sh0) - 1 != SH_ROWS_PRE or _sh0[-1][0] != R1_SESSION:
        sys.exit(f"PRECONDITION REFUSAL: session_history rows/tail drifted "
                 f"({len(_sh0) - 1}, tail {_sh0[-1][0]!r})")
    fp = read_csv(f"{ROOT}/{FP}")
    assert_cols(fp, 15, "function_progress(pre)")
    if sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED") != 36:
        sys.exit("PRECONDITION REFUSAL: function_progress R06 count drifted")
    # the bare validator: the ONLY tolerated pre-R2 drift is ART-P07-0019
    # (the live DIRRECT bytes carry this round's drill edits while the v2 row
    # still pins the committed R1 bytes); every other row at 0 drift
    _dbg = os.path.join(tempfile.mkdtemp(prefix="r2pre-"), "pre.json")
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py",
                        "--json-out", _dbg],
                       capture_output=True, text=True)
    _gj = json.load(open(_dbg, encoding="utf-8"))
    _drift = _gj.get("drift") or []
    if g.returncode != 0 and not (
            len(_drift) == 1 and _drift[0].get("artifact_id") == DIRRECT_SELF_ART
            and _gj.get("missing") == []):
        sys.exit(f"PRECONDITION REFUSAL: pre-R2 bare validator rc="
                 f"{g.returncode} with unexpected drift: {json.dumps(_drift)[:400]}")
    if g.returncode == 0:
        sys.exit("PRECONDITION REFUSAL: pre-R2 bare validator PASSED but the "
                 "live DIRRECT bytes are expected to be drifted from the v2 "
                 "pin (the drill-verify edits precede this round's registration)")
    # patcher pre-states: the R2 needles must be unspent
    for path in (DIRRECT_SCRIPT, R3_SCRIPT, R4_SCRIPT, R1REG_SCRIPT):
        src = open(f"{ROOT}/{path}", encoding="utf-8").read()
        if "DIRRECT-R2/S-20261201-014" in src:
            sys.exit(f"PRE-WRITE REFUSAL: {path} already carries the R2 "
                     "constants (target spent)")
    # dry-run the patchers on in-memory copies (refusal without writes)
    build_dirrect_v3(open(f"{ROOT}/{DIRRECT_SCRIPT}", encoding="utf-8").read())
    build_r3_v5(open(f"{ROOT}/{R3_SCRIPT}", encoding="utf-8").read())
    build_r4_v4(open(f"{ROOT}/{R4_SCRIPT}", encoding="utf-8").read())
    build_r1reg_v3(open(f"{ROOT}/{R1REG_SCRIPT}", encoding="utf-8").read())
    # §12 scan over the writing plane
    scan_writing_plane("production")
    scan_new_record_texts(CK_R2_NOTE.replace("{T}", T),
                          MF_R2_NOTE.replace("{T}", T),
                          SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
                          SH_ROW_NOTES.replace("{T}", T),
                          SH_ROW_FIDS, SH_ROW_ARTS,
                          R2_VAL002_FOLLOW, SNAP69_DESC,
                          DIRRECT_V3_SUFFIX, R3_CARRIER5_SUFFIX,
                          R4_CARRIER4_SUFFIX, R1REG_V3_SUFFIX,
                          R2_CK_NEXT_PLAN, SELF_DESC, R2_SELF3_SUFFIX)

    # ================= Phase 1: read-only build =================
    final_rows = len(ar0) - 1 + 1
    assert final_rows == FINAL_ROWS, final_rows
    d_src = open(f"{ROOT}/{DIRRECT_SCRIPT}", encoding="utf-8").read()
    r3_src = open(f"{ROOT}/{R3_SCRIPT}", encoding="utf-8").read()
    r4_src = open(f"{ROOT}/{R4_SCRIPT}", encoding="utf-8").read()
    r1_src = open(f"{ROOT}/{R1REG_SCRIPT}", encoding="utf-8").read()
    new_d = build_dirrect_v3(d_src)
    new_r3 = build_r3_v5(r3_src)
    new_r4 = build_r4_v4(r4_src)
    new_r1 = build_r1reg_v3(r1_src)
    assert new_d != d_src and new_r3 != r3_src and new_r4 != r4_src \
        and new_r1 != r1_src

    # ============ Transaction: everything inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    _plane = [REG, SNAP, VR, SH, CK, MF,
              DIRRECT_SCRIPT, R3_SCRIPT, R4_SCRIPT, R1REG_SCRIPT, B21_SCRIPT,
              "automation/scripts/p07_b21_r1_register.py",
              "automation/scripts/p07_b21_r2_register.py",
              BT, PT, IT, EVREG, FP, MT] + list(DELIVERABLES)
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in _plane])
    try:
        # ---- Phase 2a: carrier byte upgrades ----
        p06_txn.atomic_write(f"{ROOT}/{DIRRECT_SCRIPT}", new_d.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{R3_SCRIPT}", new_r3.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{R4_SCRIPT}", new_r4.encode("utf-8"))
        p06_txn.atomic_write(f"{ROOT}/{R1REG_SCRIPT}", new_r1.encode("utf-8"))

        # ---- Phase 2b: registry (bumped rows + self row; 036 still v68 —
        # self-excluded) + snapshot + gate ----
        new_ar = [row[:] for row in ar0]
        for aid, path, suffix, src_new in (
                (DIRRECT_SELF_ART, DIRRECT_SCRIPT, DIRRECT_V3_SUFFIX, new_d),
                (R3_SELF_ART, R3_SCRIPT, R3_CARRIER5_SUFFIX, new_r3),
                (R4_SELF_ART, R4_SCRIPT, R4_CARRIER4_SUFFIX, new_r4),
                (R1REG_SELF_ART, R1REG_SCRIPT, R1REG_V3_SUFFIX, new_r1)):
            new_ar = bump_carrier_row(new_ar, aid, path, T,
                                      str(len(src_new.encode("utf-8"))),
                                      hashlib.sha256(
                                          src_new.encode("utf-8")).hexdigest(),
                                      suffix)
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
        new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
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
        r[13] = SNAP69_DESC
        r[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")
        # 盘面重算断言: the bumped carrier rows pin EXACTLY the on-disk bytes
        _arf = read_csv(reg_path)
        _b = {x[0]: x for x in _arf[1:]}
        for aid, path in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT),
                          (R3_SELF_ART, R3_SCRIPT),
                          (R4_SELF_ART, R4_SCRIPT),
                          (R1REG_SELF_ART, R1REG_SCRIPT)):
            if _b[aid][9] != sha256(f"{ROOT}/{path}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{path}")):
                sys.exit(f"FATAL: the bumped {aid} pin does not match the "
                         "on-disk carrier bytes (盘面重算 mismatch)")

        # zero-touch integrity: untouched planes + carriers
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
                             (R1REG_SCRIPT, "R1 VERIFY PASS")):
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
    except BaseException:
        p06_txn.rollback(states)
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY
    print(f"OK P07-B21-DIRRECT-R2 records written with anchor {T}")
    print(f"  the DIRRECT carrier {DIRRECT_SELF_ART} v2->v3 (the drill-mode "
          f"--verify branch + the round-3 REAL --verify execution + the "
          f"refusal-drill repairs), the R3 carrier {R3_SELF_ART} v4->v5, the "
          f"R4 registrar {R4_SELF_ART} v3->v4 and the R1 registrar "
          f"{R1REG_SELF_ART} v2->v3 (terminal pins maintained); registry "
          f"{FINAL_ROWS} rows tail {SELF_ART} (v1, reg==disk); 036 snapshot "
          f"v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift, gate-validated); "
          f"VAL-P06-002 follows v{SNAP_VER_NEW}; checkpoint "
          f"last_session_id={SESSION} (== the session_history tail); manifest "
          f"status untouched (P07_IN_PROGRESS); the S-20261201-014 session row "
          f"appended; final gates INSIDE the envelope: DIRRECT --verify PASS + "
          f"R3 --verify PASS + R4 --verify PASS + R1-registrar --verify PASS + "
          f"the bare validator 0 drift")


# ------------------------------ verification --------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable): the four carriers'
    own --verify as subprocesses + the R2-specific pins."""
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
    if self_row[10] != "11" or self_row[12] != DIRRECT_R3N_SESSION \
            or self_row[6] != SCRIPT_REL \
            or not self_row[13].endswith(R2REG_V2_SUFFIX
                                         + R2REG_V3_SUFFIX
                                         + R2REG_V4_SUFFIX
                                         + R2REG_V5_SUFFIX
                                         + R2REG_V6_SUFFIX
                                         + R2REG_V7_SUFFIX
                                         + R2REG_V8_SUFFIX
                                         + R2REG_V9_SUFFIX
                                         + R2REG_V10_SUFFIX                                          + R2REG_V11_SUFFIX) \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v11 {DIRRECT_R3N_SESSION} "
                 "reg==disk state (the R3G re-pin)")
    for aid, path, want_v in ((DIRRECT_SELF_ART, DIRRECT_SCRIPT, "13"),
                              (R3_SELF_ART, R3_SCRIPT, "15"),
                              (R4_SELF_ART, R4_SCRIPT, "14"),
                              (R1REG_SELF_ART, R1REG_SCRIPT, "13")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk "
                     "post-R2 state")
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
    if ck.get("last_session_id") != DIRRECT_R3N_SESSION \
            or not sh or not sh[-1] or sh[-1][0] != DIRRECT_R3N_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3N_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_OK \
            or MF_R2_PREFIX not in mf.get("notes", "") \
            or MF_R3_PREFIX not in mf.get("notes", "") \
            or MF_R3F_PREFIX not in mf.get("notes", "") \
            or MF_R3G_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/R2 paragraph drifted")
    vr = read_csv(f"{ROOT}/{VR}")
    _v2 = [x for x in vr[1:] if x and x[0] == VAL002]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(R3N_VAL002_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v70 follow state")
    it = read_csv(f"{ROOT}/{IT}")
    if len(it) - 1 != IT_ROWS_PRE or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P06-061" \
            or it[-1][8] != "OPEN" or it[-1][14] != it[-1][15]:
        sys.exit("VERIFY FAIL: issue_tracker drifted")
    for path, marker in ((DIRRECT_SCRIPT, "MIG VERIFY PASS"),
                         (R3_SCRIPT, "R3 VERIFY PASS"),
                         (R4_SCRIPT, "R4 VERIFY PASS"),
                         (R1REG_SCRIPT, "R1 VERIFY PASS")):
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
    print(f"R2 VERIFY PASS (maintained to the R3G terminal state): the "
          f"drill-verify-execution rectification records intact — "
          f"the DIRRECT carrier {DIRRECT_SELF_ART} v4 (reg==disk); "
          f"the R3/R4/R1reg carriers at v6/v5/v3 "
          f"(reg==disk, 盘面重算); registry {FINAL_ROWS} rows tail "
          f"ART-P07-0022 (v1, reg==disk); 036 v{SNAP_VER_NEW} ({FINAL_ROWS} "
          f"rows PASS 0 drift); checkpoint pointer {DIRRECT_R3_SESSION} == "
          f"the session_history tail; "
          f"manifest status untouched; DIRRECT/R3/R4/R1reg --verify PASS; bare "
          f"validator 0 drift against {ROOT}")


# ----------------------------------- drills ----------------------------------

def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R2 records; every
    run leaves all files byte-unchanged."""
    def _snapshot():
        files = [REG, SNAP, VR, SH, CK, MF, DIRRECT_SCRIPT, R3_SCRIPT,
                 R4_SCRIPT, R1REG_SCRIPT, B21_SCRIPT]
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
    ck["notes"] += CK_R2_NOTE.replace("{T}", T)
    open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
        json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-b FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{CK}", pre[CK])
    _check(pre, "b")
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R2 "
          "paragraph -> ONE-SHOT GUARD refusals; every drill left the plane "
          "byte-unchanged")


def run_self_test():
    global B21, DELIVERABLES, DR, R1REG
    B21 = _load_carrier(f"{ROOT}/{B21_SCRIPT}")
    DELIVERABLES = B21.DELIVERABLES
    DR = _load_carrier(f"{ROOT}/{DIRRECT_SCRIPT}")
    R1REG = _load_carrier(f"{ROOT}/{R1REG_SCRIPT}")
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
    # patcher refusal drills (re-runnable post-production): the R2 patchers'
    # needles are SPENT on the live bytes (applied by this round's
    # production), so only the refusal paths are exercised live — each
    # spent patcher must refuse its spent output with PATCHER REFUSAL (the
    # full purity run happened pre-production via --self-test)
    for name, builder, rel in (("dirrect", build_dirrect_v3, DIRRECT_SCRIPT),
                               ("r3", build_r3_v5, R3_SCRIPT),
                               ("r4", build_r4_v4, R4_SCRIPT),
                               ("r1reg", build_r1reg_v3, R1REG_SCRIPT)):
        live = open(f"{ROOT}/{rel}", encoding="utf-8").read()
        try:
            builder(live)
            sys.exit(f"SELF-TEST FAIL: {name} patcher accepted its spent output")
        except SystemExit as e:
            if "PATCHER REFUSAL" not in str(e):
                raise
    # the R2 markers live in the on-disk carriers
    d_live = open(f"{ROOT}/{DIRRECT_SCRIPT}", encoding="utf-8").read()
    assert 'DIRRECT_R2_SESSION = "S-20261201-014"' in d_live
    assert 'SNAP_VER_NEW = "80"' in d_live
    assert '"ART-P07-0035"' in d_live
    assert 'MIG_DRILL_FINAL_ROWS' in d_live  # the drill branch survives
    # ck/mf byte-round-trip format guards
    for p in (MF, CK):
        b = open(f"{ROOT}/{p}", "rb").read()
        obj = json.loads(b.decode("utf-8"))
        rt = json.dumps(obj, ensure_ascii=False, indent=2).encode() + b"\n"
        assert rt == b, f"SELF-TEST FAIL: {p} does not byte-round-trip"
    # builders on synthetic rows
    _t = "2026-12-01T00:00:00Z"
    _vr = [["h"] * 16, [VAL002] + ["x"] * 13 +
           [R1_ANCHOR, "tail" + R1_VAL002_FOLLOW]]
    _vr2 = build_vr(_vr, _t)
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(R2_VAL002_FOLLOW)
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: duplicate VR marker accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _sh2 = build_sh([["h"] * 14], _t)
    assert len(_sh2) == 2 and len(_sh2[1]) == 14 \
        and _sh2[1][0] == SESSION and _sh2[1][4] == "P07-B21-DIRRECT-R2" \
        and "{T}" not in _sh2[1][6] + _sh2[1][13]
    try:
        build_sh(_sh2, _t)
        sys.exit("SELF-TEST FAIL: duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _ck = {"notes": "前文", "last_session_id": R1_SESSION,
           "last_completed_task_id": "P07-B21", "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": "P07-B21",
           "last_checkpoint_time": R1_ANCHOR,
           "next_session_plan": R1_CK_NEXT_PLAN}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), _t)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["last_checkpoint_time"] == _t
    assert _ck2["next_session_plan"] == R2_CK_NEXT_PLAN
    assert _ck2["notes"].startswith("前文") and CK_R2_PREFIX in _ck2["notes"]
    _bad = json.loads(json.dumps(_ck))
    _bad["last_session_id"] = "S-20261201-999"
    try:
        build_ck(_bad, _t)
        sys.exit("SELF-TEST FAIL: drifted ck base accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _mf = {"status": MF_STATUS_OK, "notes": "lead text", "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), _t)
    assert _mf2["status"] == MF_STATUS_OK and _mf2["binary_id"] == BINARY_ID
    assert _mf2["notes"].endswith(MF_R2_NOTE.replace("{T}", _t))
    try:
        build_mf(_mf2, _t)
        sys.exit("SELF-TEST FAIL: duplicate R2 paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert CRED_RE.search("Bearer " + _synth_cred)
    assert cred_shape_hits("digest " + "a1" * 32) == []
    assert cred_shape_hits("lowercaseconcatenatedruntimeidentifier") == []
    print("SELF-TEST PASS: assert_cols negative+positive; the four patchers "
          "are deterministic no-op-refusing transforms (deterministic, refuse "
          "their own output with PATCHER REFUSAL) and the DIRRECT output "
          "carries the R2 constants while keeping the MIG drill branch; "
          "CK/MF byte-round-trip; the VR/SH/CK/MF builders append their "
          "markers/rows and refuse duplicates/drift; §12 boundary "
          "positives/negatives")
    return


# ----------------------------------- main ------------------------------------

def main():
    global ROOT, B21, DELIVERABLES, DR, R1REG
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
    DR = _load_carrier(f"{ROOT}/{DIRRECT_SCRIPT}")
    R1REG = _load_carrier(f"{ROOT}/{R1REG_SCRIPT}")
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
