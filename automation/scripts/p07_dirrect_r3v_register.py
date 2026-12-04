#!/usr/bin/env python3
"""P07-B24 batch registration: homogeneous-family scale-up delivery (ART-P07-0043, S-20261201-031).

The B24 deliverables were written out-of-band by the implementation fork and
passed an independent adversarial review (zero P1 findings): intid.go now
carries 37 functions (B22 3 + B23 9 + B24 25) and intid_test.go 8 test
functions (B22 3 + B23 4 + B24 1, incl. TestPotVarString and the
TestHomogeneousReaders table extended to 30 entries). The 25 B24 functions:
FUNC-0xd177e0 IpString / 0xd178a0 PathString / 0xd17ae0 ExternalAppString /
0xd17ba0 AppNameString / 0xd17d20 ParamMessageString / 0xd17f80
ParamSystemPromptIdString / 0xd18040 ParamUserPromptIdString / 0xd18100
ParamUserPromptIdVersionString / 0xd181c0 ParamSystemPromptTplParamString /
0xd18280 ParamUserPromptTplParamString / 0xd18340 PotVarString (THE divergence
member: the Get key is built at runtime as "pot_" + potVal — prefix constant
0x10ea9eb/4B, buf=nil XOR EAX @0xd1836f, CALL runtime.concatstring2 0x459480
@0xd18387; the family's only 4-register-arg instance) / 0xd18420
ParamUserString / 0xd184e0 CompletionReplyRstString / 0xd185a0
CompletionReplyRstSourceString / 0xd19c20 HttpResString / 0xd19ce0
HttpReqString / 0xd19da0 DstUrlString / 0xd1aca0 RetrievalWhiteAnswer (no
String suffix, full family skeleton) / 0xd1ae20 OrgId / 0xd1b060
ApiKeyActionString / 0xd1b1e0 RealModelString / 0xd1b2a0 ProxyModelString /
0xd1b360 MMApiUserString / 0xd1b420 MMApiQidString / 0xd1b4e0 MMApiMidString.
24 homogeneous 48-instruction members + 1 divergence member; string-descriptor
family completeness 36 = 11 + 25 (B22/B23 11 + B24 25); the review verified
25/25 coordinates against the frozen DB and 25/25 DWARF source positions.

This round (P07-B24, S-20261201-031) — the R3T delivery shape, with the
opening AND closure of B24 in ONE script/transaction (no separate opening
round: the §8 relaxed norm 87630ce scales the verified string-family template
into a single 25-function batch):

  1. THE DELIVERABLE REGISTRATION (ONE-SHOT uses REGISTRY ROW existence,
     never file existence — the R3P-era lesson):
     - MOD-006.json updated IN-TRANSACTION (build_mod006_v4): 12 -> 37
       mapping entries (the 25 new entries derived from the P06-B15 reports
       + the metadata.json DWARF source positions), summary implemented
       12 -> 37, the partial-delivery note appended; ART-P07-0033 v3 -> v4.
     - intid.go / intid_test.go asserted on disk (37 `^func [A-Z]`, zero
       comma-ok, the 25 new Reconstruction headers, TestPotVarString, the
       30-entry table) and pinned: ART-P07-0031 v3 -> v4 / ART-P07-0037
       v3 -> v4.
     - function_progress: the 25 rows R01_SOURCE_IDENTIFIED -> R06_IMPLEMENTED
       (analysis_status untouched; last_session S-20261201-031; artifact_ids
       gain ART-P07-0031;ART-P07-0033; the B24 note appended); R06 count
       53 -> 78; the FP file bytes change -> ART-P02-002 v29 -> v30.
     - module_tasks: MOD-006 reconstructed_function_count 12 -> 37 (the B24
       note appended; MOD-008 stays 5); the three-way reconciliation holds:
       mapping summary 37 == MT rec 37 == the intid.go source function count 37.
  2. THE B24 BATCH OPENING+CLOSURE (one row each, terminal state): batch_tasks
     gains the P07-B24 row COMPLETED (actual_effort_hours "1", session
     S-20261201-031, the note carrying the opening rationale AND the closure
     story); project_tasks gains the P07-B24 row COMPLETED (completed_at =
     the anchor); the checkpoint last_completed_task_id FLIPS to P07-B24 (a
     delivery round) and current_batch_id MOVES to P07-B24 (no separate
     opening round preceded this one); current_module_id stays MOD-006.
  3. THE SEVEN-CARRIER RE-PIN (the spawn-closure rule; every VERIFY FAIL
     assertion AND every PASS-message literal audited, the R3P/R3U lesson):
     this script's full spawn is (R3U, R3T); r3u full-spawns (R3T, R3S);
     r3t (R3S, R3R); r3s (R3R, R3P); r3r (R3P, R3O); r3p (R3O, R3N-frozen);
     r3o (R3N-frozen, R3M). The boundary is confirmed empirically after the edit
     (each carrier's --verify re-run; the rehearsal repeats it):
     - R3U (ART-P07-0042 v1 -> v2) / R3T (0041 v2 -> v3) / R3S (0040 v3 ->
       v4) / R3R (0039 v4 -> v5) / R3P (0038 v5 -> v6) / R3O (0036 v6 -> v7):
       FINAL_ROWS 3939 / tail ART-P07-0043 / SH 112 / 036 v87 / ck pointer
       S-031 / the R3V plan/VAL/MF pins / the self-row +1 pins / the
       0031+0033+0037 v4 deliverable-row pins / the FP-row v30 + R06-78 +
       MT-37 pins / the BT-24 (B22+B23+B24 COMPLETED) and PT-110 (B24
       COMPLETED) pins / the ck P07-B24 flip + current_batch move / the
       load_mappings 37 pins (r3t/r3p/r3o read the live MOD-006.json) /
       the PASS literals. All prior-era constants are KEPT.
     - R3M (ART-P07-0034 v4 -> v5, build_r3m_v5): DISCLOSED state-coupling
       update (the R3T precedent) — R3M's run_self_test calls
       build_fp_updates -> load_mappings which reads the LIVE MOD-006.json;
       the R3V delivery writes 37 mappings + summary 37, breaking R3M's
       12-mapping self-test pins and its 17-fid seen-set check. Only the
       load_mappings pins (nmap 12 -> 37, summary 12 -> 37, the FATAL literal
       kept message-aligned) and the seen-set (17 -> 42) are updated; R3M's
       frozen-stale verify pins are NOT touched; R3M LEAVES the UNTOUCHED set
       this round. R3N and earlier carriers stay frozen-stale per the freeze
       decree (their full-mode descent is the standing disclosure, NOT a
       full-chain PASS).
  4. Tracking: 036 snapshot v86 -> v87 (3939 rows); VAL-P06-002 follows v87;
     the checkpoint pointer S-20261201-031 + the appended R3V paragraph; the
     manifest notes append; the S-20261201-031 session row. No new issue.

Next-batch plan (mechanically derived): intid remaining 51 = function_master
88 - implemented 37, by name suffix: Int-suffix 41 + Bool-suffix 8 +
Float 1 + Time 1 (the int/int64 subdivision awaits DWARF signature recovery
in the implementation batch; batch width stays adaptive, no numeric caps).

Zero-touch: log.go, MOD-008.json, the 13 B21 deliverables, the FROZEN face
0014-0016, the R3N and earlier carrier sources (R3M updated per the disclosed
coupling), the UNTOUCHED registry rows (0017..0029+0035), issue_tracker (103
rows, 061 OPEN created==updated), evidence_registry (788 rows), go.mod,
AGENTS.md, the p03+p05 validators, the 44 R3R-era report rows (v2,
byte-untouched), session_history committed rows.

ONE-SHOT ordering: the guard fires on the persistent checkpoint/manifest
paragraph markers and the registry self-row absence BEFORE any precondition.

Depth-switch semantics unchanged per AGENTS sec.12.1: TPG_VERIFY_DEPTH=shallow
(default) keeps --verify / the production gate from spawning predecessor
verifies; =full spawns the 2-tuple (R3U, R3T). The --test-refusal drill
rewrites REG/CK temporarily and MUST NOT run concurrently with --verify /
--self-test.

Usage: p07_dirrect_r3v_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-refusal
"""
import ast as _ast
import builtins as _builtins
import csv, hashlib, json, os, re, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
# 验证链深度开关（AGENTS §12.1）：shallow（默认）时本脚本的 --verify 只跑自身断言+
# 裸验证器，不向下 spawn 前驱 --verify（被跳过前驱的文件完整性由 registry 的
# reg==disk SHA256 断言链钉住）；=full 时按 spawn 列表递归复跑（2 元组：R3U+R3T），
# 子进程继承该变量。
VERIFY_SHALLOW = os.environ.get("TPG_VERIFY_DEPTH", "shallow") != "full"
BATCH = "P07-B23"          # the pre-round completed batch (the flip source)
NEW_BATCH = "P07-B24"      # this round's opening+closure batch
TASK = "P07-B24"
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
DIRRECT_SCRIPT = "automation/scripts/p07_dirrect_register.py"
R3_SCRIPT = "automation/scripts/p07_b21_r3_register.py"
R4_SCRIPT = "automation/scripts/p07_b21_r4_register.py"
R1REG_SCRIPT = "automation/scripts/p07_dirrect_r1_register.py"
R2REG_SCRIPT = "automation/scripts/p07_dirrect_r2_register.py"
R3REG_SCRIPT = "automation/scripts/p07_dirrect_r3_register.py"
R3F_SCRIPT = "automation/scripts/p07_dirrect_r3f_register.py"
R3G_SCRIPT = "automation/scripts/p07_dirrect_r3g_register.py"
R3H_SCRIPT = "automation/scripts/p07_dirrect_r3h_register.py"
R3I_SCRIPT = "automation/scripts/p07_dirrect_r3i_register.py"
R3J_SCRIPT = "automation/scripts/p07_dirrect_r3j_register.py"
R3K_SCRIPT = "automation/scripts/p07_dirrect_r3k_register.py"
R3L_SCRIPT = "automation/scripts/p07_dirrect_r3l_register.py"
R3M_SCRIPT = "automation/scripts/p07_dirrect_r3m_register.py"
R3N_SCRIPT = "automation/scripts/p07_dirrect_r3n_register.py"
R3O_SCRIPT = "automation/scripts/p07_dirrect_r3o_register.py"
R3P_SCRIPT = "automation/scripts/p07_dirrect_r3p_register.py"
R3R_SCRIPT = "automation/scripts/p07_dirrect_r3r_register.py"
R3S_SCRIPT = "automation/scripts/p07_dirrect_r3s_register.py"
R3T_SCRIPT = "automation/scripts/p07_dirrect_r3t_register.py"
R3U_SCRIPT = "automation/scripts/p07_dirrect_r3u_register.py"
R3M_ART = "ART-P07-0034"
R3O_SELF_ART = "ART-P07-0036"
R3P_SELF_ART = "ART-P07-0038"
R3R_SELF_ART = "ART-P07-0039"
R3S_SELF_ART = "ART-P07-0040"
R3T_SELF_ART = "ART-P07-0041"
R3U_SELF_ART = "ART-P07-0042"
SELF_ART = "ART-P07-0043"
SCRIPT_REL = "automation/scripts/p07_dirrect_r3v_register.py"

SESSION = "S-20261201-031"          # this R3V round's session row id (the tail)
R3U_SESSION = "S-20261201-030"
R3T_SESSION = "S-20261201-029"
R3U_ANCHOR = "2026-12-03T13:03:22Z"  # the R3U production anchor (036 v86)
R3T_ANCHOR = "2026-12-03T11:22:00Z"  # the R3T production anchor (the PT B23 completed_at)
SNAP_ROW = "ART-P06-036"
VAL002 = "VAL-P06-002"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

SNAP_VER_PREV = "89"
SNAP_VER_NEW = "91"
FINAL_ROWS = 3943      # 3942 + 1 (the R3Z self row; the r3y-v2/0046 row and carrier rows re-pinned in place)
SH_ROWS_FINAL = 116    # 115 + this round's session row
REG_ROWS_PRE = 3938
REG_TAIL_PREV = R3U_SELF_ART
EVREG_ROWS_PRE = 788
EV_TAIL_PREV = "EV-P06-752"
SH_ROWS_PRE = 111
IT_ROWS = 104
FP_R06_PRE = 53
FP_R06_NEW = 87        # 78 + the 9 B25 rows
FP_ROW_ART = "ART-P02-002"
FP_VER_PREV = "29"
FP_VER_NEW = "31"
MT_M6_PRE = "12"
MT_M6_NEW = "46"
BT_ROWS_PRE = 24
BT_ROWS_NEW = 25
PT_ROWS_PRE = 110
PT_ROWS_NEW = 111
LOG_GO = "reconstruction/app/internal/pkg/log/log.go"
INTID_GO = "reconstruction/app/internal/pkg/intid/intid.go"
INTID_TEST_GO = "reconstruction/app/internal/pkg/intid/intid_test.go"
MOD008_JSON = "analysis/reconstruction/source_mapping/MOD-008.json"
MOD006_JSON = "analysis/reconstruction/source_mapping/MOD-006.json"
B22_DELIVERABLES = [LOG_GO, INTID_GO, MOD008_JSON, MOD006_JSON]
DELIVERABLES = B22_DELIVERABLES + [INTID_TEST_GO]
B21_DELIVERABLES = None  # bound from the B21 module at runtime (13 files)
ART_IDS = [SELF_ART]

B24_FIDS = ("FUNC-0xd177e0", "FUNC-0xd178a0", "FUNC-0xd17ae0",
            "FUNC-0xd17ba0", "FUNC-0xd17d20", "FUNC-0xd17f80",
            "FUNC-0xd18040", "FUNC-0xd18100", "FUNC-0xd181c0",
            "FUNC-0xd18280", "FUNC-0xd18340", "FUNC-0xd18420",
            "FUNC-0xd184e0", "FUNC-0xd185a0", "FUNC-0xd19c20",
            "FUNC-0xd19ce0", "FUNC-0xd19da0", "FUNC-0xd1aca0",
            "FUNC-0xd1ae20", "FUNC-0xd1b060", "FUNC-0xd1b1e0",
            "FUNC-0xd1b2a0", "FUNC-0xd1b360", "FUNC-0xd1b420",
            "FUNC-0xd1b4e0")
B23_FIDS = ("FUNC-0xd1ab20", "FUNC-0xd17960", "FUNC-0xd1abe0",
            "FUNC-0xd1ad60", "FUNC-0xd17ec0", "FUNC-0xd17de0",
            "FUNC-0xd1a220", "FUNC-0xd17a20", "FUNC-0xd17c60")
B23_TEST_FUNCS = ("TestApiKeyShortString", "TestParamMessageOuterString",
                  "TestIsFlagInnerBool", "TestHomogeneousReaders")

# ---- this round's record texts ----
R3V_VAL002_FOLLOW = '；executed_at 跟随 v87 快照（P07-B24 交付登记）'
SNAP87_DESC = 'VAL-P06-002 验证记录（v87：P07-B24 交付登记（string 描述符族 25 函数 R01→R06+MOD-006 映射 37/88+B24 开批收口同轮+七载体重钉 0042 v2/0041 v3/0040 v4/0039 v5/0038 v6/0036 v7/0034 v5（0034 系跨载体 self-test 状态耦合随动，已披露）+0043 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3V_CK_NEXT_PLAN = ('B24 同族放量批交付完成（P07-B24，S-20261201-031）：string 描述符族 36=11+25 全量收尾'
                    '（24×48 指令同构+PotVarString 60 指令键拼接分化 runtime.concatstring2），intid 37/88 '
                    '三方如实调和（mapping summary implemented=37==module_tasks rec 37==源码函数数 37）；'
                    '独立对抗 review PASS 零 P1（25/25 坐标与冻结 DB 相符/DWARF 源位 25/25/族完整性 '
                    '36=11+25/PotVarString 拼接序 ABI 实证）。下一步：待外审复审 B24；复审通过前不推进 '
                    'B25（沿 B22/B23 约束先例）；后续批次规划（intid 剩余 51 机械推导=function_master 88−'
                    '已实现 37：int 族 41+bool 族 8+float64 1+time.Time 1，按函数名后缀机械分族，int/int64 '
                    '细分以 DWARF 签名恢复为准，按 §8 模板成熟度自适应放量，批宽不写死数值）；R07 编译验证'
                    '属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/'
                    '061+056 处置门禁，凭据轮换待用户操作）')
CK_R3V_PREFIX = " P07-B24 B24 交付轮（S-20261201-031"
MF_R3V_PREFIX = " P07-B24 B24 delivery (S-20261201-031"

R3U_V2_SUFFIX = '；v2（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3T_V3_SUFFIX = '；v3（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3S_V4_SUFFIX = '；v4（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3R_V5_SUFFIX = '；v5（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3P_V6_SUFFIX = '；v6（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3O_V7_SUFFIX = '；v7（P07-B24/S-20261201-031 B24 交付轮）：终态钉扎维护至 P07-B24 终态；sha/size 随写入重算'
R3M_V5_SUFFIX = '；v5（P07-B24/S-20261201-031 B24 交付轮）：跨载体 self-test 状态耦合随动——load_mappings 接受 37 映射/summary 37（历史 verify 引脚不触碰）；sha/size 随写入重算'
D31_V4_SUFFIX = ('；v4（P07-B24/S-20261201-031 B24 交付）：intid.go 续建 25 函数（B22 3+B23 9+B24 25=37/88；'
                 'string 描述符族 36=11+25 收尾；24 同构+PotVarString 键拼接分化；零 comma-ok；与 P06-B15 '
                 '报告逐坐标一致）')
D33_V4_SUFFIX = ('；v4（P07-B24/S-20261201-031 B24 交付）：mappings 12→37 条（25 新增，P06-B15 报告+'
                 'DWARF 源位派生）+summary implemented 12→37+partial_delivery_note 续段（37/88 三方调和）')
D37_V4_SUFFIX = ('；v4（P07-B24/S-20261201-031 B24 交付）：新增 TestPotVarString（键拼接分化含 wantPanic '
                 '断言）+TestHomogeneousReaders 表驱动扩至 30 例（B24 24 同构成员）')

# the R3U-era literals (the pre-round state this round pins against)
R3U_VAL002_FOLLOW = '；executed_at 跟随 v86 快照（P07-B23/S-20261201-030 R3U 勘误轮）'
R3S_VAL002_FOLLOW = '；executed_at 跟随 v85 快照（P07-B23 首批交付登记）'
R3U_CK_NEXT_PLAN = ('R3U 勘误轮完成（P07-B23，S-20261201-030）：外审（GitHub 静态审核 HEAD ecfc012）两项勘误'
                    '已实施——①BT/PT P07-B23 验收表述勘误（IsFlagInnerBool 缺省 false 非「缺省 true」例外族，'
                    '依据 XOR EAX,EAX @0xd1a283/@0xd1a28b 冻结 DB 31c0；源码/MOD-006.json/报告语义面零改动）；'
                    '②r3m/r3o/r3p FATAL 消息字面量与期望值 12 对齐（期望值逻辑零改动；r3n 3/3 自洽冻结面'
                    '零触碰）+级联重钉（0034 v4/0036 v6/0038 v5+0039 v4/0040 v3/0041 v2+0042 自注册+036 v86）。'
                    '下一步：待外审复审 R3U 勘误轮；复审通过前不推进 B24（沿 B22/B23 约束先例）；后续批次规划'
                    '（intid 剩余 76：string 族余量可放量单批+int64 族 28+int 族 13+bool 族余 8+float64/'
                    'time.Time 各 1，按 §8 模板成熟度自适应，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 '
                    'P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，'
                    '凭据轮换待用户操作）')
CK_R3U_PREFIX = " P07-B23 R3U 勘误轮（S-20261201-030"
MF_R3U_PREFIX = " P07-B23 R3U erratum round (S-20261201-030"
CK_R3T_PREFIX = " P07-B23 B23 首批交付轮（S-20261201-029"
MF_R3T_PREFIX = " P07-B23 B23 batch-1 delivery (S-20261201-029"
R3U_TAIL_SUFFIX = '；sha/size 随写入重算'
R3U_ERRATUM_NOTE_TAIL = '不受影响）；验收文字已就地改为无歧义表述；语义结论面（源码/MOD-006.json/P06-B15 报告）本就正确零改动'
D37_V3_TAIL = 'wrong-type 用例衔接 wantPanic runtime.Error+interface conversion 断言）'
D31_V3_TAIL = '与 P06-B15 报告逐坐标一致）'
D33_V3_TAIL = 'partial_delivery_note 续段（12/88 三方调和）'

CK_R3V_NOTE = (" P07-B24 B24 交付轮（" + SESSION + "，锚点 {T}）：R3U 轮（S-20261201-030）勘误后，外审未提新 "
 "修正，实施 fork 按 AGENTS §8 放量口径（87630ce：string 族同族模板经 B22/B23 两批验证→放量单批）带外完成 "
 "25 函数重建并经独立对抗 review（PASS 零 P1：25/25 函数坐标与冻结 DB 逐条相符/DWARF 源位 25/25 相符/"
 "族完整性 string 描述符 36=11+25 零遗漏/PotVarString 拼接序 ABI 实证正确）。本登记轮（开批收口同轮，R3T "
 "交付形状）：①交付登记（ONE-SHOT 用 registry 行存在性而非文件存在性）：intid.go 37 函数（B22 3+B23 9+B24 25）"
 "断言在盘+0031 v3→v4 重钉；intid_test.go 8 测试（+TestPotVarString+表驱动扩 30 例）+0037 v3→v4 重钉；"
 "MOD-006.json 事务内 12→37 条映射+summary implemented 37/88+partial_delivery_note 续段+0033 v3→v4 重钉；"
 "FP 25 行 R01→R06_IMPLEMENTED（R06 53→78，artifact_ids 增 ART-P07-0031;ART-P07-0033）+ART-P02-002 "
 "v29→v30；module_tasks MOD-006 rec 12→37（MOD-008 保持 5）——三方调和：mapping summary 37==MT rec 37=="
 "源码函数数 37。②B24 批次开批收口同轮：BT 新增 P07-B24 行→COMPLETED（actual=1，session=S-20261201-031，"
 "§8 放量口径+review 结论入注记）+PT 新增行→COMPLETED（completed_at=锚点）；checkpoint "
 "last_completed_task_id 翻转至 P07-B24（交付轮）+current_batch_id 移至 P07-B24（B24 无独立开批轮，本轮一并"
 "落位；区别于 R3T 的保持语义）+current_module_id 保持 MOD-006。③七载体重钉（spawn 闭包=本轮 (R3U,R3T)+"
 "r3u (R3T,R3S)+r3t (R3S,R3R)+r3s (R3R,R3P)+r3r (R3P,R3O)+r3p (R3O,R3N 冻结)+r3o (R3N 冻结,R3M)，六个活载体 "
 "全部升 S-031 终态；每载体 VERIFY FAIL 断言+PASS 消息字面量逐条审计重定向——含 ck 翻转+current_batch "
 "移动断言、BT/PT 三行 COMPLETED 新形状、FP v30/R06 78/MT 37 新 pin、r3t/r3p/r3o load_mappings 37 随动）；"
 "0042 v2+0041 v3+0040 v4+0039 v5+0038 v6+0036 v7 重钉；0034 v5（r3m 系跨载体 self-test 状态耦合随动——"
 "load_mappings 12→37+seen 集 17→42，已披露，UNTOUCHED 面本轮移除 0034，历史冻结陈旧 verify 引脚不触碰）；"
 "036 快照 v86→v87（3939 行 0 drift）+VAL-P06-002 跟随 v87。不新开 issue。零触碰：log.go/MOD-008.json/"
 "十三份 B21 交付物/冻结面 0014-0016/R3N 及更早载体源码（0034 本轮随动已披露）/UNTOUCHED 行（0017..0029+"
 "0035）/44 份 R3R 期报告行（v2）/IT（103 行，061 OPEN created==updated）/EVREG（788 行）/go.mod/AGENTS.md/"
 "p03+p05 验证器/session_history 已提交行。深度开关语义不变（AGENTS §12.1：shallow 默认不向下 spawn；full "
 "递归 (R3U,R3T)；full 继续下探仍触及冻结陈旧 R3N 链——既定披露，非全链 PASS）。核验面：gofmt -l 零输出+"
 "裸验证器全表 0 drift+§12 扫描新交付面（intid.go/intid_test.go/本脚本）零命中；go build BLOCK（go.sum 未"
 "生成+DEP-082 内网模块——R07 属 P09 既有事项，如实记录不虚报，测试未实际运行）。本 checkpoint "
 "last_session_id=" + SESSION + "（恒等会话尾行）+current_batch_id=P07-B24（B24 交付轮移位）+"
 "current_module_id=MOD-006（保持）+last_completed_task_id=P07-B24（翻转）+next_session_plan 更新（剩余 "
 "51 机械推导：int 41+bool 8+float64 1+time.Time 1，int/int64 细分以 DWARF 签名恢复为准）+notes 追加本段"
 "（历史段落零改写）；manifest status 不动，notes 追加英文段；S-20261201-031 会话行。")

MF_R3V_NOTE = (" P07-B24 B24 delivery (" + SESSION + ", anchor {T}): the B24 deliverables were written "
 "out-of-band by the implementation fork under the AGENTS sec.8 relaxed norm (87630ce — the string-family "
 "template verified by the B22/B23 batches scales into ONE 25-function homogeneous batch; no separate "
 "opening round) and an independent adversarial review returned PASS with zero P1 findings (25/25 "
 "coordinates match the frozen DB, 25/25 DWARF source positions match, the string-descriptor family "
 "completeness holds 36 = 11 + 25 with zero omissions, the PotVarString concat order is ABI-verified). "
 "This registration round (the R3T delivery shape; the ONE-SHOT guard uses registry ROW existence, never "
 "file existence): (1) intid.go asserted on disk at 37 functions (B22 3 + B23 9 + B24 25: 24 homogeneous "
 "48-instruction members + PotVarString 60i — the divergence member building its Get key at runtime as "
 "\"pot_\" + potVal via runtime.concatstring2 0x459480 @0xd18387, prefix 0x10ea9eb/4B) + ART-P07-0031 "
 "v3 -> v4; intid_test.go 8 tests (+TestPotVarString, the TestHomogeneousReaders table extended to 30 "
 "entries) + ART-P07-0037 v3 -> v4; MOD-006.json updated IN-TRANSACTION (12 -> 37 mappings + summary "
 "implemented=37/88 + the partial-delivery note continuation) + ART-P07-0033 v3 -> v4; function_progress "
 "25 rows R01 -> R06_IMPLEMENTED (R06 53 -> 78, the artifact_ids gain ART-P07-0031;ART-P07-0033) + "
 "ART-P02-002 v29 -> v30; module_tasks MOD-006 reconstructed 12 -> 37 (MOD-008 stays 5) — the three-way "
 "reconciliation: mapping summary 37 == MT rec 37 == the source function count 37. (2) The B24 batch "
 "opening+closure in one round: BT gains the P07-B24 row COMPLETED (actual=1, session S-20261201-031) + "
 "PT gains the row COMPLETED (completed_at = the anchor); the checkpoint last_completed_task_id FLIPS to "
 "P07-B24 and current_batch_id MOVES to P07-B24 (no separate opening round; unlike R3T's keep "
 "semantics); current_module_id stays MOD-006. (3) The seven-carrier re-pin (the spawn closure = this "
 "round's (R3U,R3T) + r3u (R3T,R3S) + r3t (R3S,R3R) + r3s (R3R,R3P) + r3r (R3P,R3O) + r3p (R3O,R3N-"
 "frozen) + r3o (R3N-frozen, R3M) — the six live carriers move to the S-031 terminal state; every VERIFY FAIL "
 "assertion and PASS-message literal audited, incl. the ck flip + current_batch-move assertions, the "
 "BT/PT three-row COMPLETED shapes, the FP v30/R06-78/MT-37 pins, and the r3t/r3p/r3o load_mappings "
 "37 updates since their deliverable_findings read the live MOD-006.json); 0042 v2 + 0041 v3 + 0040 v4 + "
 "0039 v5 + 0038 v6 + 0036 v7; 0034 v5 (the R3M state-coupling update disclosed — load_mappings 12 -> 37 "
 "+ the seen-set 17 -> 42; its frozen-stale verify pins untouched); 036 v86 -> v87 (3939 rows PASS 0 "
 "drift); VAL-P06-002 follows v87. No new issue. Zero-touch: log.go / MOD-008.json / the 13 B21 "
 "deliverables / the FROZEN face 0014-0016 / the R3N and earlier carrier sources (R3M updated per the "
 "disclosed coupling) / the UNTOUCHED rows (0017..0029+0035) / the 44 R3R-era report rows (v2) / IT (103 "
 "rows, 061 OPEN created==updated) / EVREG (788 rows) / go.mod / AGENTS.md / the p03+p05 validators / "
 "the committed session_history rows. Depth-switch semantics unchanged (shallow: no predecessor verify "
 "spawn; full: the (R3U,R3T) 2-tuple; full below the repaired boundary still descends into the "
 "frozen-stale R3N chain — disclosed, NOT a full-chain PASS). Verification: gofmt -l zero output + the "
 "bare validator full-table 0 drift + the sec.12 scan zero hits over the new deliverable face "
 "(intid.go/intid_test.go/this script); go build BLOCKED (go.sum not yet generated + the DEP-082 "
 "internal module — R07 belongs to P09, recorded as-is; the tests are NOT claimed to have run). This "
 "checkpoint's last_session_id = " + SESSION + " (== the session_history tail), current_batch_id = "
 "P07-B24 (the B24 delivery move), current_module_id = MOD-006 (kept), last_completed_task_id = P07-B24 "
 "(flipped), next_session_plan updated (the remaining 51 mechanically derived: Int 41 + Bool 8 + Float 1 "
 "+ Time 1 by name suffix; the int/int64 subdivision awaits DWARF signature recovery), notes gained this "
 "appended paragraph (history zero-rewritten); the manifest status field NOT touched; the S-20261201-031 "
 "session row appended.")

SH_ROW_GOAL = ("B24 同族放量批交付登记（P07-B24）：string 描述符族 36=11+25 全量收尾（24 同构+PotVarString "
               "键拼接分化）+B24 开批收口同轮+七载体重钉（含 0034 状态耦合随动已披露）+036 v87")
SH_ROW_FIDS = (";".join(B24_FIDS))
SH_ROW_WORK = ("p07_dirrect_r3v_register.py 生产（ART-P07-0043 自注册，快照 v87@3939 行 0 drift，锚点 {T}）；"
               "B24 放量批 25 函数 R01→R06_IMPLEMENTED（§8 放量口径 87630ce 同族模板放量单批；实施 fork 带外"
               "交付+独立对抗 review PASS 零 P1：24×48 指令同构 IpString/PathString/ExternalAppString/"
               "AppNameString/ParamMessageString/ParamSystemPromptIdString/ParamUserPromptIdString/"
               "ParamUserPromptIdVersionString/ParamSystemPromptTplParamString/ParamUserPromptTplParamString/"
               "ParamUserString/CompletionReplyRstString/CompletionReplyRstSourceString/HttpResString/"
               "HttpReqString/DstUrlString/RetrievalWhiteAnswer/OrgId/ApiKeyActionString/RealModelString/"
               "ProxyModelString/MMApiUserString/MMApiQidString/MMApiMidString+PotVarString(60 指令键拼接"
               "分化 pot_ 0x10ea9eb/4B+concatstring2 0x459480 @0xd18387)）；MOD-006.json 事务内 12→37 条映射"
               "+summary 37/88+MT rec 12→37 三方调和（37==37==37）；intid_test.go 续建 TestPotVarString+表"
               "驱动扩 30 例；FP 25 行落表（R06 53→78，ART-P02-002 v29→v30）；零 comma-ok（同类扫）；B24 开批"
               "收口同轮：BT/PT 新增行 COMPLETED（actual=1）+ck last_completed_task_id 翻转 P07-B24+"
               "current_batch_id 移至 P07-B24；级联：r3u/r3t/r3s/r3r/r3p/r3o 六活载体重钉+0034 v5 状态耦合"
               "随动（load_mappings 37+seen 42，已披露）——VERIFY FAIL 断言+PASS 字面量全审计+0042 v2+0041 v3+"
               "0040 v4+0039 v5+0038 v6+0036 v7+036 v86→v87+VAL-P06-002 跟随 v87；不新开 issue；§12 扫描零"
               "命中；gofmt -l 零输出；go build BLOCK（go.sum 未生成+DEP-082 内网模块，R07 属 P09——如实记录"
               "不虚报，测试未实际运行）")
SH_ROW_ARTS = ("ART-P07-0043（本脚本 REGISTRATION_SCRIPT）；ART-P07-0031 v4（intid.go 37 函数）；"
               "ART-P07-0033 v4（MOD-006.json 37 映射）；ART-P07-0037 v4（intid_test.go 8 测试）；"
               "ART-P02-002 v30（FP 字节重钉）；ART-P07-0042 v2/ART-P07-0041 v3/ART-P07-0040 v4/"
               "ART-P07-0039 v5/ART-P07-0038 v6/ART-P07-0036 v7（六活载体重钉）；ART-P07-0034 v5"
               "（r3m 状态耦合随动，已披露）")
SH_ROW_PLAN = ("待外审复审 B24（复审通过前不推进 B25——沿 B22/B23 约束先例）；后续批次规划（intid 剩余 51 "
               "机械推导=function_master 88−已实现 37：int 族 41+bool 族 8+float64 1+time.Time 1，按函数名"
               "后缀机械分族，int/int64 细分以 DWARF 签名恢复为准，按 §8 模板成熟度自适应放量，批宽不写死"
               "数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/"
               "057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）")
SH_ROW_NOTES = ("B24 交付（25 函数 R06，37/88 三方调和）；实施 fork 带外交付+独立 review PASS 零 P1（25/25 "
                "坐标+DWARF 源位 25/25+族完整性 36=11+25+PotVarString 拼接序 ABI 实证）；零 comma-ok；§8 放量"
                "先例（同族模板放量单批 25）；七载体重钉含 ck 翻转+current_batch 移动断言审计（0034 系跨载体 "
                "self-test 状态耦合随动——load_mappings 12→37+seen 17→42，已披露，UNTOUCHED 面本轮移除 0034）；"
                "不新开 issue；R3N 及更早载体零触碰（0034 除外，已披露）；锚点 {T}；issue_tracker 103 行零触碰")

B24_FP_NOTE = ("；P07-B24/S-20261201-031：R06_IMPLEMENTED 落位 reconstruction/app/internal/pkg/intid/"
               "intid.go（B24 放量批 25/88；string 描述符族 36=11+25 收尾；映射 ART-P07-0031+ART-P07-0033；"
               "编译 R07 留 P09）")
B24_BT_NOTE = ("①开批收口同轮：B24 无独立开批轮——AGENTS §8 放量口径（87630ce）：string 族同族模板经 B22/B23 "
               "两批验证→放量单批 25 函数（24×48 指令同构+PotVarString 60 指令键拼接分化）；②25 函数坐标与冻结 "
               "DB 逐条相符+DWARF 源位 25/25 相符+族完整性 string 描述符 36=11+25 零遗漏；③分化 PotVarString "
               "键拼接（pot_ 前缀 0x10ea9eb/4B+runtime.concatstring2 0x459480 @0xd18387）逐 asm 坐标核实；"
               "④独立对抗 review PASS 零 P1；⑤三方调和 37==37==37（mapping summary==MT rec==源码函数数）；"
               "⑥R07 编译验证属 P09（go.sum 留 P09 生成）")

MOD006_NOTE_APPEND = ("；B24 放量批续建（P07-B24/S-20261201-031）：+25 函数（string 描述符族 24 同构+"
                      "PotVarString 键拼接分化 concatstring2），string 族 36=11+25 全量收尾；累计 37/88；"
                      "summary 如实调和：implemented=37==module_tasks rec 37==源码函数数 37；剩余 51 沿类型"
                      "分族续建（int 族 41+bool 族 8+float64 1+time.Time 1，函数名后缀机械分族）")

SELF_DESC = ("P07-B24 B24 交付登记脚本（开批收口同轮）：①交付登记（ONE-SHOT 用 registry 行存在性）：intid.go "
             "37 函数（B22 3+B23 9+B24 25）断言在盘+ART-P07-0031 v4；intid_test.go 8 测试+ART-P07-0037 v4；"
             "MOD-006.json 事务内 12→37 条映射+summary 37/88+ART-P07-0033 v4；FP 25 行 R01→R06（R06 53→78）+"
             "ART-P02-002 v29→v30；module_tasks MOD-006 rec 12→37（三方调和 37==37==37）；②B24 开批收口同轮"
             "（§8 放量口径 87630ce：string 族模板 B22/B23 已验证→放量单批 25=24 同构+PotVarString 键拼接"
             "分化）：BT/PT 新增 P07-B24 行→COMPLETED（actual=1，session S-20261201-031）+checkpoint "
             "last_completed_task_id 翻转 P07-B24+current_batch_id 移至 P07-B24（current 保持 MOD-006）；"
             "③级联：r3u/r3t/r3s/r3r/r3p/r3o 六活载体源码例行重钉（spawn 闭包 (R3U,R3T)+(R3T,R3S)+(R3S,R3R)+"
             "(R3R,R3P)+(R3P,R3O)+(R3O,R3N 冻结,R3M) 全审计——每载体 VERIFY FAIL 断言+PASS 消息字面量逐条重"
             "定向，含 ck 翻转+current_batch 移动断言/BT-PT 三行 COMPLETED 新形状/FP v30·R06 78·MT 37 新 pin/"
             "r3t·r3p·r3o load_mappings 37 随动）+0042 v2+0041 v3+0040 v4+0039 v5+0038 v6+0036 v7+0034 v5"
             "（r3m 系跨载体 self-test 状态耦合随动：load_mappings 12→37+seen 集 17→42，已披露，UNTOUCHED 面"
             "本轮移除 0034，历史冻结陈旧 verify 引脚不触碰）+036 快照 v86→v87（3939 行 0 drift）+"
             "VAL-P06-002 跟随 v87+checkpoint 指针 " + SESSION + "；不新开 issue；R3N 及更早载体零触碰（0034 "
             "本轮随动已披露）；深度开关语义不变（AGENTS §12.1：shallow 默认不向下 spawn，full 递归 (R3U,R3T)，"
             "full 下探仍触及冻结陈旧 R3N 链——既定披露非全链 PASS）；④核验面：gofmt -l 零输出+裸验证器全表 "
             "0 drift+§12 扫描零命中；go build BLOCK（go.sum 未生成+DEP-082 内网模块，R07 编译验证属 P09——"
             "既有事项，不虚报编译过，测试未实际运行）。IT 103 行零触碰。零触碰：log.go/MOD-008.json/十三份 "
             "B21 交付物/冻结面 0014-0016/UNTOUCHED 行/44 份 R3R 期报告行（v2）/go.mod/AGENTS.md/"
             "session_history 已提交行/p03+p05 验证器/census；事务载体=一次性守卫（registry 行存在性判据）+"
             "严格前置状态断言+BaseException 字节回滚+零触碰断言；自带 --self-test/--verify/--test-refusal")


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
    """AGENTS sec.12 guard over the deliverables + this script."""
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


# --------------------------- registry row bumps -------------------------------

def bump_in_place_row(rows, aid, rel, T, blob_new, suffix, want_pre_v,
                      tag="R3V"):
    """Re-pin a row in place: version +1 from the new bytes, the suffix
    appended. Refuses unless version == want_pre_v, the path matches, and
    the suffix is not already present."""
    out = [r[:] for r in rows]
    idx = [i for i, rr in enumerate(out[1:], 1) if rr and rr[0] == aid]
    if len(idx) != 1:
        sys.exit(f"FATAL: {aid} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[6] != rel:
        sys.exit(f"PRE-WRITE REFUSAL: {aid} path drifted ({r[6]!r})")
    if r[10] != want_pre_v:
        sys.exit(f"PRE-WRITE REFUSAL: {aid} version {r[10]!r} != "
                 f"{want_pre_v!r} (target spent)")
    if (r[13] or "").endswith(suffix):
        sys.exit(f"PRE-WRITE REFUSAL: {aid} already carries the {tag} suffix")
    r[8] = str(len(blob_new.encode("utf-8")))
    r[9] = hashlib.sha256(blob_new.encode("utf-8")).hexdigest()
    r[10] = str(int(r[10]) + 1)
    r[11] = T
    r[12] = SESSION
    r[13] = r[13] + suffix
    return out


def build_script_row(T):
    return [SELF_ART, TASK, NEW_BATCH, "", "", "REGISTRATION_SCRIPT", SCRIPT_REL,
            "PYTHON", str(os.path.getsize(os.path.abspath(__file__))),
            sha256(os.path.abspath(__file__)), "1", T, SESSION,
            SELF_DESC, "VERIFIED", "ART-P06-035;ART-P06-046"]


def _write_csv(path, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)


# ---------------------- the MOD-006.json builder ------------------------------

# The 25 new mapping entries (derived from the P06-B15 reports + the
# metadata.json DWARF source positions; the same field shape as the
# existing entries). Keys/edges extracted from the frozen reports.
B24_MAPPINGS = [
    {"function_id": "FUNC-0xd177e0",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.IpString",
     "source_position": "intid.go:23 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd177e0/analysis.md (E1/E2/E3/E5)",
         "键常量 ip（0x10e8e64,2B）ELF 直读",
         "3 入边/3 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→itab fun[12]@+0x78 Get 槽→panicdottypeE 失配（单值断言）"
              "→零值回退"},
    {"function_id": "FUNC-0xd178a0",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.PathString",
     "source_position": "intid.go:35 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd178a0/analysis.md (E1/E2/E3/E5)",
         "键常量 path（0x10e9f1f,4B）ELF 直读",
         "4 入边/2 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
    {"function_id": "FUNC-0xd17ae0",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.ExternalAppString",
     "source_position": "intid.go:74 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd17ae0/analysis.md (E1/E2/E3/E5)",
         "键常量 external_app（0x10f9d59,12B）ELF 直读",
         "4 入边/4 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
    {"function_id": "FUNC-0xd17ba0",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.AppNameString",
     "source_position": "intid.go:87 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd17ba0/analysis.md (E1/E2/E3/E5)",
         "键常量 app_name（0x10f5647,8B）ELF 直读",
         "4 入边/4 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
    {"function_id": "FUNC-0xd17d20",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.ParamMessageString",
     "source_position": "intid.go:113 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd17d20/analysis.md (E1/E2/E3/E5)",
         "键常量 messages（0x10f568f,8B）ELF 直读（与 ParamMessageOuterString 的 messages 键同 VA 同串）",
         "4 入边/3 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
    {"function_id": "FUNC-0xd17f80",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.ParamSystemPromptIdString",
     "source_position": "intid.go:157 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd17f80/analysis.md (E1/E2/E3/E5)",
         "键常量 system_prompt_id（0x10fe1d8,16B）ELF 直读",
         "1 入边/1 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
    {"function_id": "FUNC-0xd18040",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.ParamUserPromptIdString",
     "source_position": "intid.go:170 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd18040/analysis.md (E1/E2/E3/E5)",
         "键常量 user_prompt_id（0x10fbded,14B）ELF 直读",
         "2 入边/2 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
    {"function_id": "FUNC-0xd18100",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.ParamUserPromptIdVersionString",
     "source_position": "intid.go:183 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd18100/analysis.md (E1/E2/E3/E5)",
         "键常量 user_prompt_id_version（0x1105d46,22B）ELF 直读",
         "2 入边/2 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
    {"function_id": "FUNC-0xd181c0",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.ParamSystemPromptTplParamString",
     "source_position": "intid.go:196 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd181c0/analysis.md (E1/E2/E3/E5)",
         "键常量 system_prompt_tpl_param（0x11072e9,23B）ELF 直读",
         "3 入边/2 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
    {"function_id": "FUNC-0xd18280",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.ParamUserPromptTplParamString",
     "source_position": "intid.go:209 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd18280/analysis.md (E1/E2/E3/E5)",
         "键常量 user_prompt_tpl_param（0x1104abf,21B）ELF 直读",
         "4 入边/3 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
    {"function_id": "FUNC-0xd18340",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.PotVarString",
     "source_position": "intid.go:222 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd18340/analysis.md (E1/E2/E3/E5)",
         "键前缀常量 pot_（0x10ea9eb,4B）ELF 直读（键=前缀+potVal 运行时拼接）",
         "2 入边/2 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族偏差实例（键拼接分化）：键= \"pot_\"+potVal 运行时拼接（buf=nil XOR EAX @0xd1836f；前缀 LEA "
              "RBX,[0x10ea9eb] @0xd18371+MOV ECX,4 @0xd18378；CALL runtime.concatstring2 0x459480 "
              "@0xd18387），返回串直接作 Get 键；4 参寄存器入口为家族唯一带业务实参实例；其余骨架同族"},
    {"function_id": "FUNC-0xd18420",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.ParamUserString",
     "source_position": "intid.go:234 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd18420/analysis.md (E1/E2/E3/E5)",
         "键常量 user（0x10ea553,4B）ELF 直读",
         "2 入边/2 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
    {"function_id": "FUNC-0xd184e0",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.CompletionReplyRstString",
     "source_position": "intid.go:246 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd184e0/analysis.md (E1/E2/E3/E5)",
         "键常量 reply_rst（0x10f6947,9B）ELF 直读",
         "4 入边/4 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
    {"function_id": "FUNC-0xd185a0",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.CompletionReplyRstSourceString",
     "source_position": "intid.go:259 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd185a0/analysis.md (E1/E2/E3/E5)",
         "键常量 reply_rst_source（0x10fe758,16B）ELF 直读",
         "2 入边/2 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
    {"function_id": "FUNC-0xd19c20",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.HttpResString",
     "source_position": "intid.go:660 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd19c20/analysis.md (E1/E2/E3/E5)",
         "键常量 http_res（0x10f5b27,8B）ELF 直读",
         "2 入边（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
    {"function_id": "FUNC-0xd19ce0",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.HttpReqString",
     "source_position": "intid.go:673 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd19ce0/analysis.md (E1/E2/E3/E5)",
         "键常量 http_req（0x10f563f,8B）ELF 直读",
         "1 入边（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
    {"function_id": "FUNC-0xd19da0",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.DstUrlString",
     "source_position": "intid.go:686 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd19da0/analysis.md (E1/E2/E3/E5)",
         "键常量 dst_url（0x10f4231,7B）ELF 直读",
         "1 入边（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
    {"function_id": "FUNC-0xd1aca0",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.RetrievalWhiteAnswer",
     "source_position": "intid.go:1037 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd1aca0/analysis.md (E1/E2/E3/E5)",
         "键常量 retrieval_white_answer（0x1105d72,22B）ELF 直读",
         "3 入边/2 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "函数名无 String 后缀但完全符合 String 族骨架（键 retrieval_white_answer、断言 string 描述符 "
              "0xf3a4c0）；其余骨架同族"},
    {"function_id": "FUNC-0xd1ae20",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.OrgId",
     "source_position": "intid.go:1067 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd1ae20/analysis.md (E1/E2/E3/E5)",
         "键常量 org_id（0x10f2554,6B）ELF 直读",
         "3 入边/3 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "函数名无 String 后缀但完全符合 String 族骨架（键 org_id、断言 string 描述符 0xf3a4c0）；"
              "其余骨架同族"},
    {"function_id": "FUNC-0xd1b060",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.ApiKeyActionString",
     "source_position": "intid.go:1106 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd1b060/analysis.md (E1/E2/E3/E5)",
         "键常量 api-key-action（0x10fc24d,14B）ELF 直读",
         "1 入边/1 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
    {"function_id": "FUNC-0xd1b1e0",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.RealModelString",
     "source_position": "intid.go:1132 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd1b1e0/analysis.md (E1/E2/E3/E5)",
         "键常量 real_model（0x10f8222,10B）ELF 直读",
         "4 入边/4 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
    {"function_id": "FUNC-0xd1b2a0",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.ProxyModelString",
     "source_position": "intid.go:1145 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd1b2a0/analysis.md (E1/E2/E3/E5)",
         "键常量 proxy_model（0x10f92ee,11B）ELF 直读",
         "2 入边/2 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
    {"function_id": "FUNC-0xd1b360",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.MMApiUserString",
     "source_position": "intid.go:1184 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd1b360/analysis.md (E1/E2/E3/E5)",
         "键常量 mm_api_user（0x10f92f9,11B）ELF 直读",
         "1 入边/1 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
    {"function_id": "FUNC-0xd1b420",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.MMApiQidString",
     "source_position": "intid.go:1197 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd1b420/analysis.md (E1/E2/E3/E5)",
         "键常量 mm_api_qid（0x10f822c,10B）ELF 直读",
         "1 入边/1 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
    {"function_id": "FUNC-0xd1b4e0",
     "file": "app/internal/pkg/intid/intid.go",
     "symbol": "app/internal/pkg/intid.MMApiMidString",
     "source_position": "intid.go:1210 (DWARF)",
     "r_state": "R06",
     "evidence": [
         "analysis/function_reports/FUNC-0xd1b4e0/analysis.md (E1/E2/E3/E5)",
         "键常量 mm_api_mid（0x10f8236,10B）ELF 直读",
         "1 入边/1 调用方（call_graph_determined v1.2 DETERMINED）",
     ],
     "placeholder": None,
     "notes": "家族统一骨架：util.ContextIsNil→Get→panicdottypeE 失配（单值断言）→零值回退"},
]

MOD006_BASE_FIDS = ("FUNC-0xd17720", "FUNC-0xd1afa0", "FUNC-0xd1b120")

# ---- R3W (the B24 re-review closure + the B25 opening) constants, added by the R3W round ----
DIRRECT_R3W_SESSION = "S-20261201-032"
R3W_VAL002_FOLLOW = '；executed_at 跟随 v88 快照（P07-B24 复审通过收口+B25 开批）'
SNAP88_DESC = 'VAL-P06-002 验证记录（v88：P07-B24 复审通过收口+B25 开批（BT/PT B25 开批行+R3V/R3U/R3T/R3S/R3R/R3P/R3O 七活载体重钉（0034 审计零触碰）+0044 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3W_CK_NEXT_PLAN = 'B24 外审复审通过（P07-B24 R3W 收口，GitHub 静态复审 @HEAD 25bd36e：B24 通过，25 函数交付零新 P1；3 项保留如实入档——go.sum/DEP-082 编译阻塞 R07/P09 测试设计通过≠测试运行通过、R3M/R3N 历史冻结验证状态未解决 full 模式不得宣称全链 PASS、本轮未本地复跑 R3V 自测/七载体验证/ELF 独立复核依据提交内独立审查记录），B25 阻塞解除并开批（9 函数：d1a520 PromptTokensInt/d1a5e0 PromptCacheHitTokensInt/d1a8e0 CompletionTokensInt/d1aa60 AdmQidInt/d187e0 CreatedInt/d18660 DemoteLevelInt/d1a820 PromptOrgTokensInt/d1aee0 RealOrgIdInt/d1a760 HttpCodeInt 45i 分化双路零值返 200，int 断言模板首例批高入度降序）。下一步：B25 首批实施（intid.go 同文件续建 8×int 断言同构+HttpCodeInt 45 指令分化，产出源码+映射+FP 行，沿 B23/B24 产出规范；intid 剩余 51→42 如实调和，实施收口轮落表；DWARF 细分=int 断言 13（0xf3a640）+int64 断言 28（0xf3a700 断言后同宽转 int）+bool 8（0xf3a500）+float64 1+time.Time 1 已由 P06-B15 报告恢复，无需新分析；int64/bool/float/time 模板批次随后续轮次按 §8 自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
MF_R3W_PREFIX = " P07-B24 R3W B24 re-review PASS closure + B25 opening (S-20261201-032"
CK_R3W_PREFIX = " P07-B24 R3W B24 复审通过收口+B25 开批轮（S-20261201-032"
R3V_ANCHOR = "2026-12-03T14:53:45Z"
R3V_V2_SUFFIX = '；v2（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3U_V3_SUFFIX = '；v3（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3T_V4_SUFFIX = '；v4（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3S_V5_SUFFIX = '；v5（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3R_V6_SUFFIX = '；v6（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3P_V7_SUFFIX = '；v7（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'
R3O_V8_SUFFIX = '；v8（P07-B24/S-20261201-032 R3W 复审收口+B25 开批轮）：终态钉扎维护至 R3W 终态；sha/size 随写入重算'

# ---- R3X (the P07-B25 delivery) constants, added by the R3X round ----
DIRRECT_R3X_SESSION = "S-20261201-033"
R3X_ANCHOR = "2026-12-04T00:00:00Z"  # the R3X production anchor (pre-committed)
R3X_VAL002_FOLLOW = '；executed_at 跟随 v89 快照（P07-B25 交付登记）'
SNAP89_DESC = 'VAL-P06-002 验证记录（v89：P07-B25 交付登记（int 断言族首例批 9 函数 R01→R06+MOD-006 映射 46/88+B25 收口（BT/PT B25 行就地 COMPLETED，沿 B23 区间先例 session=S-032/033）+R3W/R3V/R3U/R3T/R3S/R3R/R3P/R3O 八活载体重钉（0034 系跨载体 self-test 状态耦合随动，已披露）+0045 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3X_CK_NEXT_PLAN = 'B25 首批交付完成（P07-B25，S-20261201-033）：int 断言族首例批 9 函数 R01→R06（8 同构+HttpCodeInt 45 指令分化双路零值返 200 MOV EAX,0xc8 @0xd1a7c3/@0xd1a7ce；real_org 键名独立取证非 real_org_id），intid 46/88 三方如实调和（mapping summary implemented=46==module_tasks rec 46==源码函数数 46）；独立对抗 review PASS 零 P1/P2（键常量 9/9 ELF dd 直读三方一致、asm 全量直读 ≥6 坐标/函数、HttpCodeInt 双 200 分化保真）。审查 NOTE 随附（如实）：P06-B15 冻结面 FUNC-0xd1a760 analysis.md 第二条 JZ 误标 @0xd1a7a7（asm 实测 @0xd1a7ac，语义零影响），属冻结面 erratum 范畴待后续轮，不混入本批。下一步：待外审复审 B25（复审通过前不推进 B26——沿 B22/B23/B24 约束先例）；B26 规划：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
MF_R3X_PREFIX = " P07-B25 B25 delivery (S-20261201-033"
CK_R3X_PREFIX = " P07-B25 B25 交付轮（S-20261201-033"
R3V_V3_SUFFIX = '；v3（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3U_V4_SUFFIX = '；v4（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3T_V5_SUFFIX = '；v5（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3S_V6_SUFFIX = '；v6（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3R_V7_SUFFIX = '；v7（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3P_V8_SUFFIX = '；v8（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3O_V9_SUFFIX = '；v9（P07-B25/S-20261201-033 B25 交付轮）：终态钉扎维护至 R3X 终态；sha/size 随写入重算'
R3M_R3X_SUFFIX = '；v6（P07-B25/S-20261201-033 B25 交付轮）：跨载体 self-test 状态耦合随动——load_mappings 接受 46 映射/summary 46+seen 集 51（历史 verify 引脚不触碰）；sha/size 随写入重算'
D37_V5_SUFFIX = '；v5（P07-B25/S-20261201-033 B25 交付）：TestHomogeneousReaders 表驱动扩至 38 例（B25 8 同构成员）+新增 TestHttpCodeInt（分化成员双路零值返 200 含 wantPanic 断言）+intCases 8 成员'

# ---- R3Y (the P07-B25 re-review rework) constants, added by the R3Y round ----
DIRRECT_R3Y_SESSION = "S-20261204-034"
R3Y_ANCHOR = "2026-12-04T00:00:00Z"  # the R3Y production anchor (pre-committed; == the R3X anchor value)
R3Y_VAL002_FOLLOW = '；executed_at 跟随 v90 快照（P07-B25 外审复审整改登记）'
SNAP90_DESC = 'VAL-P06-002 验证记录（v90：P07-B25 外审复审整改登记（3 份函数报告 analysis.md v1→v2 伪源码顺序重排+勘误 bullet+metadata.json files.analysis.md 钉扎随动 3 行 v1→v2+BT/PT B25 行复审整改注记+九活载体重钉（0045 v2/0044 v3/0043 v4/0042 v5/0041 v6/0040 v7/0039 v8/0038 v9/0036 v10，0034 冻结零触碰审计）+0046 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3Y_CK_NEXT_PLAN = 'R3Y 外审复审整改轮完成（P07-B25，S-20261204-034）：B25 外审有条件通过（GitHub 静态复审 @HEAD 2c771b4），主体一致项全部核实（9 函数 R06、mapping/进度 46/88、HttpCodeInt 双路 200 分化、real_org 键名、B26 未提前开批）；唯一整改项已落地=3 份函数报告（FUNC-0xd1a8e0/0xd1aa60/0xd1aee0）analysis.md v1→v2（手写伪源码块 c.Get 置于 ContextIsNil 闸之前与本报告汇编坐标矛盾，已按汇编控制流重排为前置 if 块+勘误 bullet；metadata.json files.analysis.md 钉扎随动 v1→v2），其余 6 份逐份实测正确零触碰；外审举例 FUNC-0xd1a520 经逐份实测顺序正确（L16 ContextIsNil < L19 Get），外审举例有误已如实注明。下一步：待外审复审 R3Y 整改轮（复审通过前不推进 B26——沿 B22/B23/B24 约束先例）；复审通过后开 B26：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值）；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
MF_R3Y_PREFIX = " P07-B25 B25 external-review rework (S-20261204-034"
CK_R3Y_PREFIX = " P07-B25 B25 外审复审整改轮（S-20261204-034"

# ---- R3Z (the P07-B25 round-2 rework: self-test negatives + the
# table-driven re-pin) constants, added by the R3Z round ----
DIRRECT_R3Z_SESSION = "S-20261204-035"
R3Z_ANCHOR = "2026-12-04T00:00:00Z"  # the R3Z production anchor (pre-committed; == the R3Y anchor value)
R3Z_VAL002_FOLLOW = '；executed_at 跟随 v91 快照（P07-B25 外审二轮整改自测补强登记）'
SNAP91_DESC = 'VAL-P06-002 验证记录（v91：P07-B25 外审二轮整改自测补强登记（r3y 0046 v1→v2 run_self_test 补合成负向用例（错误顺序/正确块/缺勘误 bullet/丢坐标）+report_findings 抽纯函数 _go_block_findings+IT 新增 ISSUE-P07-001（登记脚本膨胀表驱动收敛，OPEN）+VR 新增 VAL-P07-001..008 执行实测记录+BT/PT B25 行整改随注+十活载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）+0047 自注册）后最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）'
R3Z_CK_NEXT_PLAN = 'R3Z 外审二轮整改登记轮完成（P07-B25，S-20261204-035）：外审二轮有条件通过 @HEAD 746d12e 三项发现全落地。①r3y 0046 v1→v2 自测负向补强：report_findings 每文件 go 块检查抽纯函数 _go_block_findings（盘面行为不变），run_self_test 补真实负向用例 4 条（合成错误顺序块（Get 前置+旧注释形闸行）断言 findings 非空且含顺序违规、合成正确块断言空、缺勘误 bullet、丢坐标）——修复 v1 自测注释声称负向而代码仅正对照的缺陷（外审二轮发现①）。②登记脚本膨胀 ISSUE-P07-001 登记（OPEN，AUDIT_FINDING）：R3Z 已践行 (a) 表驱动重钉+共享 helper（单表+通用确定性 patcher，needle 唯一/spent-missing 即 FATAL）；(b) B26 开批轮引入 automation/scripts/p07_register_common.py 公共模块（登记行 bump/needle 审计/状态面更新统一入口），历史冻结载体源码不再改写。③VR 执行实测记录 VAL-P07-001..008：r3y v2 self-test/refusal/verify+r3z self-test/生产/verify+裸验证器（3943 行 PASS 0 drift）+gofmt 零输出，r3z 写盘后顺序终门逐项复核 rc 与关键输出片段（预演副本逐字节实测，真仓收口复跑比对确认）。下一步：待外审复审 R3Z（复审通过前不推进 B26——沿 B22/B23/B24/B25 约束先例）；通过后开 B26：int64 断言族 28 函数（描述符 0xf3a700，断言后同宽转 int）首例批+放量候选（DWARF 细分事实已备=intid 剩余 42=int64 断言 28+bool 8（0xf3a500）+float64 1+time.Time 1+int 断言余 4，P06-B15 报告已恢复无需新分析；按 §8 模板成熟度自适应放量，批宽不写死数值），且 B26 开批轮须践行 ISSUE-P07-001 公共模块收敛；R07 编译验证属 P09（go.sum 留 P09 生成）；P10 候选清单随 notes 维护（050/051/052/057/058/059/060/061+056 处置门禁，凭据轮换待用户操作）'
MF_R3Z_PREFIX = ' P07-B25 B25 external-review round-2 rework: the r3y v2 self-test negatives + the table-driven ten-carrier re-pin (S-20261204-035'
CK_R3Z_PREFIX = ' P07-B25 B25 外审二轮整改自测补强轮（S-20261204-035'
R3Z_B25_NOTE = '；⑩外审二轮整改（S-20261204-035 R3Z 轮）：外审二轮有条件通过 @HEAD 746d12e，3 项发现全落地=r3y 0046 v2 自测负向补强（report_findings 抽纯函数 _go_block_findings+run_self_test 合成错误顺序/正确/缺 bullet/丢坐标 4 负向+正确正对照）+登记脚本膨胀 ISSUE-P07-001 登记（OPEN：(a) R3Z 表驱动重钉已践行 (b) B26 引入 p07_register_common.py 公共模块）+VR VAL-P07-001..008 执行实测记录（r3z 写盘后顺序终门逐一复核）；R3Z 表驱动十载体重钉（0046 v2/0045 v3/0044 v4/0043 v5/0042 v6/0041 v7/0040 v8/0039 v9/0038 v10/0036 v11，0034 冻结零触碰再审计）；B26 仍锁（待 R3Z 复审通过）'
R3Y_V2_SUFFIX = '；v2（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：run_self_test 补真实负向用例+report_findings 抽纯函数+终态钉扎维护至 R3Z 终态；sha/size 随写入重算'
R3X_V3_SUFFIX = '；v3（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算'
R3W_V4_SUFFIX = '；v4（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算'
R3V_V5_SUFFIX = '；v5（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算'
R3U_V6_SUFFIX = '；v6（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算'
R3T_V7_SUFFIX = '；v7（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算'
R3S_V8_SUFFIX = '；v8（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算'
R3R_V9_SUFFIX = '；v9（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算'
R3P_V10_SUFFIX = '；v10（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算'
R3O_V11_SUFFIX = '；v11（P07-B25/S-20261204-035 外审二轮整改自测补强轮）：终态钉扎维护至 R3Z 终态；sha/size 随写入重算'
R3V_V4_SUFFIX = '；v4（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3U_V5_SUFFIX = '；v5（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3T_V6_SUFFIX = '；v6（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3S_V7_SUFFIX = '；v7（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3R_V8_SUFFIX = '；v8（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3P_V9_SUFFIX = '；v9（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'
R3O_V10_SUFFIX = '；v10（P07-B25/S-20261204-034 复审整改轮）：终态钉扎维护至 R3Y 终态；sha/size 随写入重算'


def build_mod006_v4(src):
    """MOD-006.json (ART-P07-0033) v3 -> v4: 12 -> 37 mappings (the 25 B24
    entries), summary implemented 12 -> 37, the partial-delivery note
    continuation. Refuses on any drift."""
    j = json.loads(src)
    if j.get("module_id") != "MOD-006":
        sys.exit(f"PATCHER REFUSAL: mod006 module_id {j.get('module_id')!r} drifted")
    ms = j.get("mappings")
    if not isinstance(ms, list) or len(ms) != 12:
        sys.exit(f"PATCHER REFUSAL: mod006 mappings {len(ms) if isinstance(ms, list) else '?'} != 12 (target spent)")
    have = [m.get("function_id") for m in ms]
    if set(have) != set(MOD006_BASE_FIDS + B23_FIDS):
        sys.exit(f"PATCHER REFUSAL: mod006 base mappings drift {sorted(set(have))!r}")
    if any(m.get("function_id") in have for m in B24_MAPPINGS):
        sys.exit("PATCHER REFUSAL: a B24 mapping already present (target spent)")
    want_note = "累计 37/88"
    if want_note in (j.get("partial_delivery_note") or ""):
        sys.exit("PATCHER REFUSAL: mod006 partial-delivery note already carries the B24 continuation")
    want_sum = {"total": 88, "implemented": 12, "placeholder": 0}
    if j.get("summary") != want_sum:
        sys.exit(f"PATCHER REFUSAL: mod006 summary drift {j.get('summary')!r} (expected the 12/88 state)")
    ms.extend(json.loads(json.dumps(m, ensure_ascii=False)) for m in B24_MAPPINGS)
    j["summary"]["implemented"] = 37
    j["partial_delivery_note"] = (j.get("partial_delivery_note") or "") + MOD006_NOTE_APPEND
    return json.dumps(j, ensure_ascii=False, indent=2) + "\n"


# ---------------------- the tracking-file builders ----------------------------

def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    v2i = [i for i, r in enumerate(out[1:], 1) if r and r[0] == VAL002]
    if len(v2i) != 1:
        sys.exit(f"FATAL: {VAL002} rows {len(v2i)} != 1")
    r = out[v2i[0]]
    if R3V_VAL002_FOLLOW in r[15]:
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} v87 marker already present (target spent)")
    if not r[15].endswith(R3U_VAL002_FOLLOW):
        sys.exit(f"PRE-WRITE REFUSAL: {VAL002} not at the R3U tail (drifted)")
    r[14] = T
    r[15] = r[15] + R3V_VAL002_FOLLOW
    return out


def build_ck(c, T, pre_plan):
    if c.get("last_session_id") != R3U_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_session_id "
                 f"{c.get('last_session_id')!r} != {R3U_SESSION!r} (target spent)")
    if c.get("last_completed_task_id") != BATCH \
            or c.get("status") != "P07_IN_PROGRESS" \
            or c.get("current_phase") != "P07_IN_PROGRESS" \
            or c.get("current_batch_id") != BATCH \
            or c.get("current_module_id") != "MOD-006":
        sys.exit("PRECONDITION REFUSAL: checkpoint untouched keys drifted")
    if c.get("last_checkpoint_time") != R3U_ANCHOR:
        sys.exit(f"PRE-WRITE REFUSAL: checkpoint last_checkpoint_time "
                 f"{c.get('last_checkpoint_time')!r} != {R3U_ANCHOR!r}")
    if CK_R3V_PREFIX in c.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: checkpoint R3V paragraph already present")
    if c.get("next_session_plan") != pre_plan:
        sys.exit("PRE-WRITE REFUSAL: checkpoint next_session_plan drifted")
    new_c = dict(c)
    # the DELIVERY flip + the batch-pointer move (no separate opening round
    # preceded this one): last_completed_task_id P07-B23 -> P07-B24,
    # current_batch_id P07-B23 -> P07-B24 (the R3M/R3S opening precedent,
    # fused into the delivery round); the module pointer stays MOD-006
    new_c["last_session_id"] = SESSION
    new_c["last_checkpoint_time"] = T
    new_c["last_completed_task_id"] = NEW_BATCH
    new_c["current_batch_id"] = NEW_BATCH
    new_c["next_session_plan"] = R3V_CK_NEXT_PLAN
    new_c["notes"] = new_c.get("notes", "") + CK_R3V_NOTE.replace("{T}", T)
    return new_c


def build_mf(m, T):
    if m.get("status") != MF_STATUS_OK:
        sys.exit(f"PRE-WRITE REFUSAL: manifest status {m.get('status')!r} != "
                 f"{MF_STATUS_OK!r} (must stay)")
    if MF_R3V_PREFIX in m.get("notes", ""):
        sys.exit("PRE-WRITE REFUSAL: manifest R3V paragraph already present")
    if m.get("binary_id") != BINARY_ID:
        sys.exit("PRE-WRITE REFUSAL: manifest binary_id drift")
    new_m = dict(m)
    new_m["notes"] = new_m.get("notes", "") + MF_R3V_NOTE.replace("{T}", T)
    return new_m


def build_sh(sh_rows, T):
    if any(r and r[0] == SESSION for r in sh_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: session_history {SESSION} row already "
                 "present (target spent)")
    if not sh_rows or not sh_rows[-1] or sh_rows[-1][0] != R3U_SESSION:
        sys.exit(f"PRE-WRITE REFUSAL: session_history tail "
                 f"{(sh_rows[-1][0] if sh_rows and sh_rows[-1] else None)!r} "
                 f"!= {R3U_SESSION!r}")
    row = [SESSION, "2026-12-03", SH_ROW_GOAL, "P07", TASK,
           SH_ROW_FIDS,
           SH_ROW_WORK.replace("{T}", T),
           SH_ROW_ARTS,
           "25", "0", "0", "tracking/session/session_checkpoint.json",
           SH_ROW_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return sh_rows + [row]


def build_bt(bt_rows, T):
    """The P07-B24 row appended directly at its COMPLETED terminal state
    (16 columns, the B22/B23 opening-row shape; the opening+closure fused in
    one round — the §8 scale-up has no separate opening registration)."""
    if any(r and r[0] == NEW_BATCH for r in bt_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: batch_tasks {NEW_BATCH} row already "
                 "present (target spent)")
    if not bt_rows or not bt_rows[-1] or bt_rows[-1][0] != BATCH \
            or bt_rows[-1][10] != "COMPLETED" or bt_rows[-1][9] != "1":
        sys.exit(f"PRE-WRITE REFUSAL: batch_tasks tail is not the {BATCH} "
                 "COMPLETED row (drifted)")
    row = [NEW_BATCH, "MOD-006",
           "B24 同族放量批：intid string 描述符族全量收尾（24 同构+键拼接分化）",
           "adaptive_homogeneous_family_scale_up",
           ";".join(B24_FIDS), "25",
           "MIXED(25 业务 R01_SOURCE_IDENTIFIED 起批；24×48 指令同构+PotVarString 60 指令键拼接分化 "
           "runtime.concatstring2；深度=R02..R06 每函数源码实现；占位纪律=证据驱动受控占位；编译 R07 留 P09)",
           "P06-B15;P07-B21;P07-B22;P07-B23",
           "1", "1", "COMPLETED", SESSION,
           "analysis/function_reports/FUNC-0xd177e0..FUNC-0xd1b4e0(P06-B15 五件套交付件);"
           "ghidra_proj/tpg_app.gpr;analysis/disassembly/db(ART-P04-009);"
           "tracking/csv/function_master.csv(ART-P02-001);tracking/csv/dependency_master.csv;"
           "reconstruction/go.mod;reconstruction/app/internal/pkg/intid/intid.go(B23 后 12 函数)",
           "reconstruction/app/internal/pkg/intid/intid.go(续建 37 函数，本批登记);"
           "analysis/reconstruction/source_mapping/MOD-006.json(37 映射，本批登记);"
           "reconstruction/app/internal/pkg/intid/intid_test.go(8 测试，本批登记);"
           "tracking/csv/function_progress.csv(25 行 R06，本批落表)",
           "三方一致 25/25（mapping.file 存在+symbol 按形态解析+映射 r_state==function_progress 列，"
           "R06 短形归一）；函数头四要素 25/25；string 描述符族完整性 36=11+25 零遗漏；PotVarString 键拼接"
           "（pot_ 0x10ea9eb/4B+concatstring2 0x459480）逐 asm 坐标核实；DWARF 源位 25/25 相符；"
           "gofmt -l 零输出；go.mod↔dependency_master 无新增依赖；§12 扫描新交付面零命中；"
           "独立对抗 review PASS 零 P1；本批 --verify PASS",
           B24_BT_NOTE]
    assert len(row) == 16
    for col in (2, 6, 12, 13, 14, 15):
        scan_cred_fields([row[col]], f"bt[{col}]")
    return bt_rows + [row]


def build_pt(pt_rows, T):
    """The P07-B24 row appended directly at its COMPLETED terminal state
    (15 columns, the B23 row shape)."""
    if any(r and r[0] == NEW_BATCH for r in pt_rows[1:]):
        sys.exit(f"PRE-WRITE REFUSAL: project_tasks {NEW_BATCH} row already "
                 "present (target spent)")
    if not pt_rows or not pt_rows[-1] or pt_rows[-1][0] != BATCH \
            or pt_rows[-1][6] != "COMPLETED" or pt_rows[-1][13] == "":
        sys.exit(f"PRE-WRITE REFUSAL: project_tasks tail is not the {BATCH} "
                 "COMPLETED row (drifted)")
    row = [NEW_BATCH, "P07",
           "P07-B24 同族放量批：intid string 描述符族全量收尾（MOD-006 25 函数）源码重建",
           "B24 开批收口同轮（S-20261201-031，§8 放量口径 87630ce：同族模板 B22/B23 已验证→放量单批）："
           "intid string 描述符族 24×48 同构+PotVarString（60 指令键拼接 runtime.concatstring2 分化）；"
           "深度 R02..R06；编译 R07 留 P09",
           "P07-B23", "", "COMPLETED", "AI", NEW_BATCH,
           "analysis/function_reports/FUNC-0xd177e0..FUNC-0xd1b4e0(P06-B15 五件套交付件);"
           "ghidra_proj/tpg_app.gpr;analysis/disassembly/db(ART-P04-009);"
           "tracking/csv/function_master.csv(ART-P02-001);reconstruction/go.mod",
           "reconstruction/app/internal/pkg/intid/intid.go(续建 37 函数);"
           "analysis/reconstruction/source_mapping/MOD-006.json(37 映射);"
           "reconstruction/app/internal/pkg/intid/intid_test.go(8 测试);"
           "tracking/csv/function_progress.csv(25 行 R06)",
           "三方一致 25/25（mapping.file 存在+symbol 按形态解析+映射 r_state==function_progress 列）；"
           "函数头四要素 25/25；string 描述符族 36=11+25 零遗漏；PotVarString 键拼接逐 asm 坐标核实；"
           "DWARF 源位 25/25；gofmt -l 零输出；§12 扫描零命中；独立对抗 review PASS 零 P1",
           T[:13] + ":00:00Z", T, B24_BT_NOTE]
    assert len(row) == 15
    for col in (2, 3, 9, 10, 11, 14):
        scan_cred_fields([row[col]], f"pt[{col}]")
    return pt_rows + [row]


def build_fp_updates(fp_rows, T):
    """function_progress 25-row advance (pure function): R01 -> R06_IMPLEMENTED;
    analysis_status untouched; last_session/last_updated set; the source+mapping
    ART ids appended to artifact_ids; the B24 note APPENDED."""
    out = [r[:] for r in fp_rows]
    idx = {r[0]: i for i, r in enumerate(out)}
    for fid in B24_FIDS:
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
        sm_art = "ART-P07-0031;ART-P07-0033"
        r[13] = (r[13] + ";" + sm_art) if r[13] else sm_art
        r[14] = r[14] + B24_FP_NOTE
    return out


def build_mt_updates(mt_rows):
    """module_tasks MOD-006 row update (pure function): reconstructed 12 -> 37;
    MOD-008 asserted untouched (5)."""
    out = [r[:] for r in mt_rows]
    idx = {r[0]: i for i, r in enumerate(out)}
    i = idx.get("MOD-006")
    if i is None:
        sys.exit("FATAL: module_tasks: MOD-006 row missing")
    r = out[i]
    if r[6] != MT_M6_PRE:
        sys.exit(f"PRE-WRITE REFUSAL: module_tasks MOD-006 reconstructed count "
                 f"{r[6]!r} != {MT_M6_PRE!r} (target spent)")
    if r[9] != "IN_PROGRESS":
        sys.exit(f"PRE-WRITE REFUSAL: module_tasks MOD-006 status {r[9]!r} != "
                 "IN_PROGRESS (pre-state)")
    r[6] = MT_M6_NEW
    r[13] = r[13] + MOD006_NOTE_APPEND
    i8 = idx.get("MOD-008")
    if i8 is None or out[i8][6] != "5":
        sys.exit("FATAL: module_tasks MOD-008 reconstructed count drifted (expected 5)")
    return out


# ---------------------- the delivered-plane checks ----------------------------

RSTATE_MAP = {"R06": "R06_IMPLEMENTED", "R06_IMPLEMENTED": "R06_IMPLEMENTED"}


def load_mappings():
    out = {}
    for mid, rel, nmap in (("MOD-008", MOD008_JSON, 5),
                           ("MOD-006", MOD006_JSON, 46)):
        j = json.load(open(f"{ROOT}/{rel}", encoding="utf-8"))
        if j.get("module_id") != mid:
            sys.exit(f"FATAL: {rel}: module_id {j.get('module_id')!r} != {mid}")
        ms = j.get("mappings")
        if not isinstance(ms, list) or len(ms) != nmap:
            sys.exit(f"FATAL: {rel}: mappings {len(ms) if isinstance(ms, list) else '?'} != {nmap}")
        out[mid] = j
    # the MOD-006 partial-delivery reconciliation (37/88 post-R3V)
    s6 = out["MOD-006"].get("summary")
    if s6 != {"total": 88, "implemented": 46, "placeholder": 0}:
        sys.exit(f"FATAL: MOD-006 summary drift {s6!r} (expected total=88/implemented=46/placeholder=0)")
    s8 = out["MOD-008"].get("summary")
    if s8 != {"total": 5, "implemented": 5, "placeholder": 0}:
        sys.exit(f"FATAL: MOD-008 summary drift {s8!r}")
    return out


def homogeneous_table_entries(ttext):
    """Count the `{"...` case rows inside the TestHomogeneousReaders table."""
    m = re.search(r"func TestHomogeneousReaders\(.*?\n\}\n", ttext, re.S)
    if m is None:
        return -1
    body = m.group(0)
    return len(re.findall(r'^\s*\{"', body, re.M))


def deliverable_findings(reg_byid=None):
    """The live checks (extended from the R3T round to the 37-function
    delivered plane): gofmt-clean + the single-value form sweep + the
    37-mapping three-way consistency + the header four-elements + the test
    coverage (B22 3 + B23 4 + B24 1 + the 30-entry table) + the
    ISSUE-P06-059 refs. When reg_byid is given, the mapping r_state == the
    live function_progress column check runs against the REGISTRY CSV state."""
    out = []
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/app"],
                       capture_output=True, text=True)
    if r.returncode != 0:
        out.append(f"gofmt failed: {r.stderr[-200:]}")
    elif r.stdout.strip():
        out.append("gofmt -l reports unformatted file(s): " + r.stdout.strip()[:200])
    itext = open(f"{ROOT}/{INTID_GO}", encoding="utf-8").read()
    if "s, _ := v.(string)" in itext:
        out.append("intid.go: the comma-ok form survives (the R3P erratum unapplied)")
    if ", ok := " in itext and re.search(r", ok := \w+\.\(", itext):
        out.append("intid.go: an unevidenced comma-ok type assertion survives")
    if "return v.(string)" not in itext or "return v.(bool)" not in itext:
        out.append("intid.go: the single-value assertion forms missing")
    nfunc = len(re.findall(r"^func [A-Z]", itext, re.M))
    if nfunc != 46:
        out.append(f"intid.go: {nfunc} exported function declarations != 46")
    mods = load_mappings()
    go_texts = {INTID_GO: itext,
                LOG_GO: open(f"{ROOT}/{LOG_GO}", encoding="utf-8").read()}
    ttext = open(f"{ROOT}/{INTID_TEST_GO}", encoding="utf-8").read()
    for sym in ("RequestIdString", "ApiKeyNameString", "ModelString"):
        if sym not in ttext:
            out.append(f"{INTID_TEST_GO}: no behavior test for {sym}")
    for sym in B23_TEST_FUNCS:
        if f"func {sym}(" not in ttext:
            out.append(f"{INTID_TEST_GO}: the B23 test {sym} missing")
    if "func TestPotVarString(" not in ttext:
        out.append(f"{INTID_TEST_GO}: the B24 test TestPotVarString missing")
    if "func TestHttpCodeInt(" not in ttext:
        out.append(f"{INTID_TEST_GO}: the B25 divergence test TestHttpCodeInt missing")
    nt = homogeneous_table_entries(ttext)
    if nt != 38:
        out.append(f"{INTID_TEST_GO}: the TestHomogeneousReaders table has {nt} "
                   "entries != 38 (the B25 8-member extension)")
    if "runtime.Error" not in ttext or "interface conversion" not in ttext:
        out.append(f"{INTID_TEST_GO}: the wantPanic runtime.Error/interface-conversion "
                   "assertions missing (the R3R review item 2)")
    # the 25 new Reconstruction headers carry the four elements
    for fid in B24_FIDS:
        hdr = next((line for line in itext.splitlines()
                    if "Reconstruction of " + fid in line), None)
        if hdr is None:
            out.append(f"{INTID_GO}: {fid} Reconstruction header missing")
        elif not ("(P06-B" in hdr and "evidence:" in hdr and "R-state:" in hdr):
            out.append(f"{INTID_GO}: {fid} incomplete Reconstruction header: {hdr.strip()[:90]}")
    # the B24 divergence function appears with its signature
    if "func PotVarString(c gin_core.Context, potVal string) string" not in itext:
        out.append("intid.go: the PotVarString divergence signature missing")
    # the B23 divergence functions appear with their signatures (carry-over)
    for sig in ("func ApiKeyShortString(", "func ParamMessageOuterString(",
                "func IsFlagInnerBool(c gin_core.Context) bool"):
        if sig not in itext:
            out.append(f"intid.go: the divergence signature {sig!r} missing")
    # the ISSUE-P06-059 three-reference check (B22 carry-over)
    log_text = go_texts[LOG_GO]
    m8 = mods["MOD-008"]
    m8_notes = " ".join(str(x.get("notes", "")) for x in m8["mappings"]) \
        + " " + json.dumps(m8.get("deviations_from_task_brief", []), ensure_ascii=False)
    if not (("ISSUE-P06-059" in log_text) and ("ISSUE-P06-059" in m8_notes)):
        out.append("ISSUE-P06-059 reference missing in the source comment or the MOD-008 mapping notes")
    # every Reconstruction header carries the full shape (both files)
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


# --------------------------- the carrier re-pins ------------------------------

def build_r3u_v2(src):
    """R3U registrar (ART-P07-0042) v1 -> v2: the live shallow-verify pins move
    to the S-031 terminal state (the ck P07-B24 flip + current_batch move,
    the BT/PT three-row COMPLETED shapes, the FP v30/R06-78/MT-37 pins, the
    deliverable-row v4 pins, the CARRIERS rows at the R3V versions). Every
    VERIFY FAIL assertion and PASS-message literal audited. All R3U-era
    constants are KEPT (nothing removed)."""
    src = _sub1(src, '\nSNAP_VER_PREV = "85"\n', '\nSNAP_VER_PREV = "86"\n',
                "r3u snap prev def")
    src = _sub1(src, '\nSNAP_VER_NEW = "86"\n', '\nSNAP_VER_NEW = "87"\n',
                "r3u snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3938      # 3937 + 1 (this script's self row; the erratum rows re-pinned in place)",
                '\nFINAL_ROWS = 3939      # 3938 + 1 (the R3V self row; the B24 delivery rows re-pinned in place)',
                "r3u final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 111    # 110 + this round's session row",
                "\nSH_ROWS_FINAL = 112    # 111 + this round's session row",
                "r3u sh rows def")
    src = _sub1(src,
                'FP_VER_STAY = "29"     # FP zero-touch this round (the R3T-era v29 pin stays)',
                'FP_VER_STAY = "30"     # the B24 delivery re-pin (v29 -> v30)',
                "r3u fp ver def")
    src = _sub1(src, '\nMT_M6 = "12"\n', '\nMT_M6 = "37"\n',
                "r3u mt def")
    # the diagnostic-erratum expectation moves to 37 (the R3U-era check
    # asserted the 12-aligned FATAL literal; the R3V delivery re-aligns it)
    src = _sub1(src,
                "FATAL_NEW = ('sys.exit(f\"FATAL: MOD-006 summary drift {s6!r} '\n             '(expected total=88/implemented=12/placeholder=0)\")')",
                "FATAL_NEW = ('sys.exit(f\"FATAL: MOD-006 summary drift {s6!r} '\n             '(expected total=88/implemented=37/placeholder=0)\")')",
                "r3u fatal new def")
    src = _sub1(src,
                'if src.count(FATAL_NEW) != 1 or FATAL_OLD in src:\n            sys.exit(f"VERIFY FAIL: {path} diagnostic erratum not at the "\n                     "12-aligned state")',
                'if src.count(FATAL_NEW) != 1 or FATAL_OLD in src:\n            sys.exit(f"VERIFY FAIL: {path} diagnostic erratum not at the "\n                     "37-aligned state")',
                "r3u fatal check msg")
    # run_verify pins
    src = _sub1(src,
                '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != SELF_ART:\n        sys.exit(f"VERIFY FAIL: registry not at the R3U terminal state "',
                '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0043":\n        sys.exit(f"VERIFY FAIL: registry not at the R3V terminal state (the R3V re-pin target) "',
                "r3u ar tail")
    src = _sub1(src,
                '                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / {SELF_ART})")',
                '                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "\n                 f"{FINAL_ROWS} / \\"ART-P07-0043\\")")',
                "r3u ar tail msg")
    src = _sub1(src,
                '    if self_row is None or self_row[10] != "1" or self_row[12] != SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} "\n                 "reg==disk state")',
                '    if self_row is None or self_row[10] != "2" or self_row[12] != DIRRECT_R3V_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3U_V2_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                "r3u self pin")
    src = _sub1(src,
                'CARRIERS = (\n    (R3M_ART, R3M_SCRIPT, R3M_R3U_SUFFIX, "3"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_R3U_SUFFIX, "5"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_R3U_SUFFIX, "4"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_R3U_SUFFIX, "3"),\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_R3U_SUFFIX, "2"),\n    (R3T_SELF_ART, R3T_SCRIPT, R3T_R3U_SUFFIX, "1"),\n)',
                'CARRIERS = (\n    (R3M_ART, R3M_SCRIPT, R3M_R3V_SUFFIX, "4"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_R3V_SUFFIX, "6"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_R3V_SUFFIX, "5"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_R3V_SUFFIX, "4"),\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_R3V_SUFFIX, "3"),\n    (R3T_SELF_ART, R3T_SCRIPT, R3T_R3V_SUFFIX, "2"),\n)',
                "r3u carriers")
    src = _sub1(src,
                '        b = open(f"{ROOT}/{path}", "rb").read()\n        if r is None or r[10] != want_v or r[12] != SESSION \\',
                '        b = open(f"{ROOT}/{path}", "rb").read()\n        if r is None or r[10] != want_v or r[12] != DIRRECT_R3V_SESSION \\',
                "r3u carriers loop session")
    src = _sub1(src,
                '            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {SESSION} "\n                     "reg==disk state (the R3U re-pin)")',
                '            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3V_SESSION} "\n                     "reg==disk state (the R3V re-pin)")',
                "r3u carriers loop msg")
    src = _sub1(src,
                'STABLE_ROWS = (\n    ("ART-P07-0030", LOG_GO, "1"),\n    ("ART-P07-0031", INTID_GO, "3"),\n    ("ART-P07-0032", MOD008_JSON, "1"),\n    ("ART-P07-0033", MOD006_JSON, "3"),\n    ("ART-P07-0037", INTID_TEST_GO, "3"),\n)',
                'STABLE_ROWS = (\n    ("ART-P07-0030", LOG_GO, "1"),\n    ("ART-P07-0031", INTID_GO, "4"),\n    ("ART-P07-0032", MOD008_JSON, "1"),\n    ("ART-P07-0033", MOD006_JSON, "4"),\n    ("ART-P07-0037", INTID_TEST_GO, "4"),\n)',
                "r3u stable rows")
    src = _sub1(src,
                '    snap_path = f"{ROOT}/{SNAP}"\n    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP86_DESC:',
                '    snap_path = f"{ROOT}/{SNAP}"\n    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP87_DESC:',
                "r3u 036 desc pin")
    src = _sub1(src,
                '    if ck.get("last_session_id") != SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != SESSION:',
                '    if ck.get("last_session_id") != DIRRECT_R3V_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3V_SESSION:',
                "r3u ck ptr pin")
    src = _sub1(src,
                '    if ck.get("next_session_plan") != R3U_CK_NEXT_PLAN:\n        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")',
                '    if ck.get("next_session_plan") != R3V_CK_NEXT_PLAN:\n        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")',
                "r3u ck plan pin")
    src = _sub1(src,
                '    if ck.get("last_completed_task_id") != BATCH:\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id moved (an "\n                 "erratum round must keep P07-B23)")',
                '    if ck.get("last_completed_task_id") != "P07-B24":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id did not flip "\n                 "to P07-B24")',
                "r3u ck completed pin")
    src = _sub1(src,
                '    if ck.get("current_batch_id") != BATCH \\\n            or ck.get("current_module_id") != "MOD-006":\n        sys.exit("VERIFY FAIL: checkpoint batch/module pointers drifted")',
                '    if ck.get("current_batch_id") != "P07-B24" \\\n            or ck.get("current_module_id") != "MOD-006":\n        sys.exit("VERIFY FAIL: checkpoint batch/module pointers did not move "\n                 "to P07-B24")',
                "r3u ck current pin")
    src = _sub1(src,
                '    if len(bt) - 1 != 23 or not bt or len(bt) < 3 or not bt[-1] \\\n            or bt[-1][0] != BATCH or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-028/029":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B23 closure state")\n    _btr = bt[-1]',
                '    if len(bt) - 1 != 24 or not bt or len(bt) < 4 or not bt[-1] \\\n            or bt[-1][0] != "P07-B24" or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-031" \\\n            or bt[-2][0] != BATCH or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-028/029":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B23+B24 COMPLETED state")\n    _btr = bt[-2]',
                "r3u bt pin")
    src = _sub1(src,
                '    if len(pt) - 1 != 109 \\\n            or not pt[-1] or len(pt) < 3 or pt[-1][0] != BATCH \\\n            or pt[-1][6] != "COMPLETED" or pt[-1][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B23 closure state")\n    _ptr = pt[-1]',
                '    if len(pt) - 1 != 110 \\\n            or not pt[-1] or len(pt) < 4 or pt[-1][0] != "P07-B24" \\\n            or pt[-1][6] != "COMPLETED" or pt[-1][13] == "" \\\n            or pt[-2][0] != BATCH or pt[-2][6] != "COMPLETED" \\\n            or pt[-2][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B23+B24 COMPLETED state")\n    _ptr = pt[-2]',
                "r3u pt pin")
    src = _sub1(src,
                '    n06 = sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED")\n    if n06 != 53:\n        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != 53")',
                '    n06 = sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED")\n    if n06 != 78:\n        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != 78 (the B24 delivery)")',
                "r3u fp count pin")
    src = _sub1(src,
                'or not _v2[0][15].endswith(R3U_VAL002_FOLLOW) \\\n            or R3T_VAL002_FOLLOW not in _v2[0][15]:',
                'or not _v2[0][15].endswith(R3V_VAL002_FOLLOW) \\\n            or R3T_VAL002_FOLLOW not in _v2[0][15]:',
                "r3u vr endswith pin")
    src = _sub1(src,
                '            or MF_R3U_PREFIX not in mf.get("notes", "") \\\n            or MF_R3T_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3U paragraph drifted")',
                '            or MF_R3V_PREFIX not in mf.get("notes", "") \\\n            or MF_R3U_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3V paragraph drifted")',
                "r3u mf pin")
    # the new R3V constants block (appended after the R3U constants; nothing removed)
    src = _sub1(src,
                'MF_R3U_PREFIX = " P07-B23 R3U erratum round (S-20261201-030"\n',
                'MF_R3U_PREFIX = " P07-B23 R3U erratum round (S-20261201-030"\n\n'
                '# ---- R3V (the P07-B24 delivery) constants, added by the R3V round ----\n'
                'DIRRECT_R3V_SESSION = "S-20261201-031"\n'
                'R3V_VAL002_FOLLOW = \'；executed_at 跟随 v87 快照（P07-B24 交付登记）\'\n'
                f'SNAP87_DESC = {SNAP87_DESC!r}\n'
                f'R3V_CK_NEXT_PLAN = {R3V_CK_NEXT_PLAN!r}\n'
                'MF_R3V_PREFIX = " P07-B24 B24 delivery (S-20261201-031"\n'
                f'R3U_V2_SUFFIX = {R3U_V2_SUFFIX!r}\n'
                f'R3T_R3V_SUFFIX = {R3T_V3_SUFFIX!r}\n'
                f'R3S_R3V_SUFFIX = {R3S_V4_SUFFIX!r}\n'
                f'R3R_R3V_SUFFIX = {R3R_V5_SUFFIX!r}\n'
                f'R3P_R3V_SUFFIX = {R3P_V6_SUFFIX!r}\n'
                f'R3O_R3V_SUFFIX = {R3O_V7_SUFFIX!r}\n'
                f'R3M_R3V_SUFFIX = {R3M_V5_SUFFIX!r}\n',
                "r3u constants")
    # the PASS message literals (the r3p lesson: audit them too)
    src = _sub1(src,
                '          f"bounded): 0034 v4 / 0036 v6 / 0038 v5 + 0039 v4 / 0040 v3 / "\n          f"0041 v2 + the self row {SELF_ART} (registry {FINAL_ROWS} rows "\n          f"tail {SELF_ART}, v1, reg==disk); 036 v{SNAP_VER_NEW} "',
                '          f"bounded); the R3V B24 delivery re-pinned the cascade (0034 v5 / "\n          f"0036 v7 / 0038 v6 + 0039 v5 / 0040 v4 / 0041 v3 + 0042 v2) + the "\n          f"self row ART-P07-0043 (registry {FINAL_ROWS} rows tail "\n          f"\\"ART-P07-0043\\", v1, reg==disk); 036 v{SNAP_VER_NEW} "',
                "r3u msg rows phrase")
    src = _sub1(src,
                '          f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer {SESSION} "\n          f"== the session_history tail ({SH_ROWS_FINAL} rows), "',
                '          f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer "\n          f"{DIRRECT_R3V_SESSION} == the session_history tail "\n          f"({SH_ROWS_FINAL} rows), "',
                "r3u msg ck phrase")
    src = _sub1(src,
                '          f"literals at r3m:555/r3o:541/r3p:487 aligned with the actual "\n          f"expectation 12 (the expectation logic untouched; the frozen r3n "',
                '          f"literals at r3m:555/r3o:541/r3p:487 aligned by R3U with the "\n          f"then-actual expectation 12 — superseded by the R3V 37-alignment "\n          f"(the expectation logic untouched; the frozen r3n "',
                "r3u msg fatal phrase")
    src = _sub1(src,
                '          f"last_completed_task_id=P07-B23 kept (an erratum round); r3m\'s "',
                '          f"last_completed_task_id=P07-B24 (the R3V delivery flip, "\n          f"current_batch_id moved to P07-B24); r3m\'s "',
                "r3u msg completed phrase")
    return src


def build_r3t_v3(src):
    """R3T registrar (ART-P07-0041) v2 -> v3: the live shallow-verify pins move
    to the S-031 terminal state, PLUS the load_mappings 12 -> 37 + summary
    update and the 37-function delivered plane (its deliverable_findings reads
    the live MOD-006.json and counts intid.go functions). Every VERIFY FAIL
    assertion and PASS-message literal audited. All R3T-era constants KEPT."""
    src = _sub1(src, '\nSNAP_VER_PREV = "85"\n', '\nSNAP_VER_PREV = "86"\n',
                "r3t snap prev def")
    src = _sub1(src, '\nSNAP_VER_NEW = "86"\n', '\nSNAP_VER_NEW = "87"\n',
                "r3t snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3938      # 3937 + 1 (the R3U self row; the erratum cascade rows re-pinned in place)",
                '\nFINAL_ROWS = 3939      # 3938 + 1 (the R3V self row; the B24 delivery rows re-pinned in place)',
                "r3t final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 111    # 110 + this round's session row",
                "\nSH_ROWS_FINAL = 112    # 111 + this round's session row",
                "r3t sh rows def")
    src = _sub1(src,
                '\nMT_M6_PRE = "3"\n',
                '\nMT_M6_PRE = "12"\n',
                "r3t mt pre def")
    src = _sub1(src,
                '\nMT_M6_NEW = "12"\n',
                '\nMT_M6_NEW = "37"\n',
                "r3t mt new def")
    src = _sub1(src,
                '\nFP_R06_NEW = 53        # 44 + the 9 B23 rows\n',
                '\nFP_R06_NEW = 78        # 53 + the 25 B24 rows\n',
                "r3t fp r06 def")
    src = _sub1(src, '\nFP_VER_PREV = "28"\n', '\nFP_VER_PREV = "29"\n',
                "r3t fp ver prev def")
    src = _sub1(src, '\nFP_VER_NEW = "29"\n', '\nFP_VER_NEW = "30"\n',
                "r3t fp ver new def")
    # the load_mappings state coupling (its verify reads the live MOD-006.json)
    src = _sub1(src,
                '    out = {}\n    for mid, rel, nmap in (("MOD-008", MOD008_JSON, 5),\n                           ("MOD-006", MOD006_JSON, 12)):',
                '    out = {}\n    for mid, rel, nmap in (("MOD-008", MOD008_JSON, 5),\n                           ("MOD-006", MOD006_JSON, 37)):',
                "r3t load_mappings nmap")
    src = _sub1(src,
                '    s6 = out["MOD-006"].get("summary")\n    if s6 != {"total": 88, "implemented": 12, "placeholder": 0}:',
                '    s6 = out["MOD-006"].get("summary")\n    if s6 != {"total": 88, "implemented": 37, "placeholder": 0}:',
                "r3t load_mappings summary")
    # the delivered-plane function count (37)
    src = _sub1(src,
                '    if nfunc != 12:\n        out.append(f"intid.go: {nfunc} exported function declarations != 12")',
                '    if nfunc != 37:\n        out.append(f"intid.go: {nfunc} exported function declarations != 37")',
                "r3t nfunc pin")
    # run_verify pins
    src = _sub1(src,
                '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0042":\n        sys.exit(f"VERIFY FAIL: registry not at the R3U terminal state "',
                '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0043":\n        sys.exit(f"VERIFY FAIL: registry not at the R3V terminal state (the R3V re-pin target) "',
                "r3t ar tail")
    src = _sub1(src,
                '                 f"{FINAL_ROWS} / \\"ART-P07-0042\\")")',
                '                 f"{FINAL_ROWS} / \\"ART-P07-0043\\")")',
                "r3t ar tail msg")
    src = _sub1(src,
                '    if self_row is None or self_row[10] != "2" or self_row[12] != DIRRECT_R3U_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3T_R3U_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v2 {DIRRECT_R3U_SESSION} "\n                 "reg==disk state (the R3U re-pin)")',
                '    if self_row is None or self_row[10] != "3" or self_row[12] != DIRRECT_R3V_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3T_V3_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                "r3t self pin")
    src = _sub1(src,
                '    if rs is None or rs[10] != "3" or rs[12] != DIRRECT_R3U_SESSION \\\n            or rs[6] != R3S_SCRIPT \\\n            or not rs[13].endswith(R3S_R3U_SUFFIX) \\\n            or rs[9] != hashlib.sha256(rs_blob).hexdigest() \\\n            or rs[8] != str(len(rs_blob)):\n        sys.exit(f"VERIFY FAIL: {R3S_SELF_ART} not at the v3 {DIRRECT_R3U_SESSION} "\n                 "reg==disk state (the R3U re-pin)")',
                '    if rs is None or rs[10] != "4" or rs[12] != DIRRECT_R3V_SESSION \\\n            or rs[6] != R3S_SCRIPT \\\n            or not rs[13].endswith(R3S_V4_SUFFIX) \\\n            or rs[9] != hashlib.sha256(rs_blob).hexdigest() \\\n            or rs[8] != str(len(rs_blob)):\n        sys.exit(f"VERIFY FAIL: {R3S_SELF_ART} not at the v4 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                "r3t rs pin")
    src = _sub1(src,
                'CARRIERS = (\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_R3U_SUFFIX, "2"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_R3U_SUFFIX, "3"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_R3U_SUFFIX, "4"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_R3U_SUFFIX, "5"),\n    ("ART-P07-0034", R3M_SCRIPT, R3M_R3U_SUFFIX, "3"),\n)',
                'CARRIERS = (\n    (R3S_SELF_ART, R3S_SCRIPT, R3S_V4_SUFFIX, "3"),\n    (R3R_SELF_ART, R3R_SCRIPT, R3R_V5_SUFFIX, "4"),\n    (R3P_SELF_ART, R3P_SCRIPT, R3P_V6_SUFFIX, "5"),\n    (R3O_SELF_ART, R3O_SCRIPT, R3O_V7_SUFFIX, "6"),\n    ("ART-P07-0034", R3M_SCRIPT, R3M_V5_SUFFIX, "4"),\n)',
                "r3t carriers")
    src = _sub1(src,
                '        if r is None or r[10] != want_v or r[12] != DIRRECT_R3U_SESSION \\',
                '        if r is None or r[10] != want_v or r[12] != DIRRECT_R3V_SESSION \\',
                "r3t carriers loop session")
    src = _sub1(src,
                '            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3U_SESSION} "',
                '            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3V_SESSION} "',
                "r3t carriers loop msg")
    src = _sub1(src,
                '    # the deliverable rows at v3, reg==disk\n    for aid, rel in (("ART-P07-0031", INTID_GO), ("ART-P07-0033", MOD006_JSON)):\n        r = byid.get(aid)\n        b = open(f"{ROOT}/{rel}", "rb").read()\n        if r is None or r[10] != "3" or r[6] != rel \\\n                or r[9] != hashlib.sha256(b).hexdigest() \\\n                or r[8] != str(len(b)):\n            sys.exit(f"VERIFY FAIL: {aid} not at the v3 reg==disk state")',
                '    # the deliverable rows at v4, reg==disk (the B24 delivery)\n    for aid, rel in (("ART-P07-0031", INTID_GO), ("ART-P07-0033", MOD006_JSON)):\n        r = byid.get(aid)\n        b = open(f"{ROOT}/{rel}", "rb").read()\n        if r is None or r[10] != "4" or r[6] != rel \\\n                or r[9] != hashlib.sha256(b).hexdigest() \\\n                or r[8] != str(len(b)):\n            sys.exit(f"VERIFY FAIL: {aid} not at the v4 reg==disk state")',
                "r3t 0031/0033 pin")
    src = _sub1(src,
                '    # the 0037 test row at v3, reg==disk\n    r37 = byid.get("ART-P07-0037")\n    tb = open(f"{ROOT}/{INTID_TEST_GO}", "rb").read()\n    if r37 is None or r37[10] != "3" or r37[6] != INTID_TEST_GO \\\n            or not (r37[13] or "").endswith(D37_V3_SUFFIX) \\\n            or r37[9] != hashlib.sha256(tb).hexdigest() \\\n            or r37[8] != str(len(tb)):\n        sys.exit(f"VERIFY FAIL: ART-P07-0037 not at the v3 reg==disk state")',
                '    # the 0037 test row at v4, reg==disk (the B24 delivery)\n    r37 = byid.get("ART-P07-0037")\n    tb = open(f"{ROOT}/{INTID_TEST_GO}", "rb").read()\n    if r37 is None or r37[10] != "4" or r37[6] != INTID_TEST_GO \\\n            or not (r37[13] or "").endswith(D37_V4_SUFFIX) \\\n            or r37[9] != hashlib.sha256(tb).hexdigest() \\\n            or r37[8] != str(len(tb)):\n        sys.exit(f"VERIFY FAIL: ART-P07-0037 not at the v4 reg==disk state")',
                "r3t 0037 pin")
    src = _sub1(src,
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP86_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP87_DESC:',
                "r3t 036 desc pin")
    src = _sub1(src,
                '    if ck.get("last_session_id") != DIRRECT_R3U_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3U_SESSION:',
                '    if ck.get("last_session_id") != DIRRECT_R3V_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3V_SESSION:',
                "r3t ck ptr pin")
    src = _sub1(src,
                '    if ck.get("next_session_plan") != R3U_CK_NEXT_PLAN:',
                '    if ck.get("next_session_plan") != R3V_CK_NEXT_PLAN:',
                "r3t ck plan pin")
    src = _sub1(src,
                '    if ck.get("last_completed_task_id") != BATCH:\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id did not flip "\n                 "to P07-B23")',
                '    if ck.get("last_completed_task_id") != "P07-B24":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id did not flip "\n                 "to P07-B24")',
                "r3t ck completed pin")
    src = _sub1(src,
                '    if ck.get("current_batch_id") != BATCH \\\n            or ck.get("current_module_id") != "MOD-006":\n        sys.exit("VERIFY FAIL: checkpoint batch/module pointers drifted")',
                '    if ck.get("current_batch_id") != "P07-B24" \\\n            or ck.get("current_module_id") != "MOD-006":\n        sys.exit("VERIFY FAIL: checkpoint batch/module pointers did not move "\n                 "to P07-B24")',
                "r3t ck current pin")
    src = _sub1(src,
                '    if len(bt) - 1 != 23 or not bt or len(bt) < 3 or not bt[-1] \\\n            or bt[-1][0] != BATCH or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-028/029" \\\n            or bt[-2][0] != "P07-B22" or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-022/023":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B22+B23 COMPLETED state")',
                '    if len(bt) - 1 != 24 or not bt or len(bt) < 4 or not bt[-1] \\\n            or bt[-1][0] != "P07-B24" or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-031" \\\n            or bt[-2][0] != "P07-B23" or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-028/029" \\\n            or bt[-3][0] != "P07-B22" or bt[-3][10] != "COMPLETED" \\\n            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-022/023":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B22+B23+B24 COMPLETED state")',
                "r3t bt pin")
    src = _sub1(src,
                '    if len(pt) - 1 != 109 \\\n            or not pt[-1] or len(pt) < 3 or pt[-1][0] != BATCH \\\n            or pt[-1][6] != "COMPLETED" or pt[-1][13] == "" \\\n            or pt[-2][6] != "COMPLETED" or pt[-2][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B22+B23 COMPLETED state")',
                '    if len(pt) - 1 != 110 \\\n            or not pt[-1] or len(pt) < 4 or pt[-1][0] != "P07-B24" \\\n            or pt[-1][6] != "COMPLETED" or pt[-1][13] == "" \\\n            or pt[-2][0] != "P07-B23" or pt[-2][6] != "COMPLETED" \\\n            or pt[-2][13] == "" \\\n            or pt[-3][6] != "COMPLETED" or pt[-3][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B22+B23+B24 COMPLETED state")',
                "r3t pt pin")
    src = _sub1(src,
                'not _v2[0][15].endswith(R3U_VAL002_FOLLOW) \\\n            or R3S_VAL002_FOLLOW not in _v2[0][15]:',
                'not _v2[0][15].endswith(R3V_VAL002_FOLLOW) \\\n            or R3S_VAL002_FOLLOW not in _v2[0][15]:',
                "r3t vr endswith pin")
    src = _sub1(src,
                '            or MF_R3T_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3T paragraph drifted")',
                '            or MF_R3V_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3V paragraph drifted")',
                "r3t mf pin")
    # the new R3V constants block (appended after the R3U constants; nothing
    # removed; anchored at the resolved R3M_R3U_SUFFIX literal line)
    src = _sub1(src,
                "R3M_R3U_SUFFIX = '；v4（P07-B23/S-20261201-030 R3U 勘误轮）：FATAL 消息字面量与期望值 12 对齐（诊断信息勘误，期望值逻辑零改动）；sha/size 随写入重算'\n",
                "R3M_R3U_SUFFIX = '；v4（P07-B23/S-20261201-030 R3U 勘误轮）：FATAL 消息字面量与期望值 12 对齐（诊断信息勘误，期望值逻辑零改动）；sha/size 随写入重算'\n\n"
                '# ---- R3V (the P07-B24 delivery) constants, added by the R3V round ----\n'
                'DIRRECT_R3V_SESSION = "S-20261201-031"\n'
                'R3V_VAL002_FOLLOW = \'；executed_at 跟随 v87 快照（P07-B24 交付登记）\'\n'
                f'SNAP87_DESC = {SNAP87_DESC!r}\n'
                f'R3V_CK_NEXT_PLAN = {R3V_CK_NEXT_PLAN!r}\n'
                'MF_R3V_PREFIX = " P07-B24 B24 delivery (S-20261201-031"\n'
                f'R3U_V2_SUFFIX = {R3U_V2_SUFFIX!r}\n'
                f'R3T_V3_SUFFIX = {R3T_V3_SUFFIX!r}\n'
                f'R3S_V4_SUFFIX = {R3S_V4_SUFFIX!r}\n'
                f'R3R_V5_SUFFIX = {R3R_V5_SUFFIX!r}\n'
                f'R3P_V6_SUFFIX = {R3P_V6_SUFFIX!r}\n'
                f'R3O_V7_SUFFIX = {R3O_V7_SUFFIX!r}\n'
                f'R3M_V5_SUFFIX = {R3M_V5_SUFFIX!r}\n'
                f'D31_V4_SUFFIX = {D31_V4_SUFFIX!r}\n'
                f'D33_V4_SUFFIX = {D33_V4_SUFFIX!r}\n'
                f'D37_V4_SUFFIX = {D37_V4_SUFFIX!r}\n',
                "r3t constants")
    # the PASS message literals — the message HEAD must be rewritten to the
    # S-031 terminal caliber too (the review P1: the head still claimed the
    # 12/88 B23 state while the tail fragments had been re-pinned; the R3U
    # erratum precedent — every PASS-message literal audited means the whole
    # message, not just fragments)
    src = _sub1(src,
                '    print(f"R3T VERIFY PASS: the B23 batch-1 delivery closed — the 9 functions "\n          f"R01 -> R06_IMPLEMENTED (intid.go 12 functions = B22 3 + B23 9; "\n          f"12/88 partially delivered and reconciled three-way: the MOD-006 "\n          f"mapping summary implemented=12 == module_tasks rec 12 == the "\n          f"source function count 12); MOD-006.json in-transaction 3 -> 12 "\n          f"mappings (0033 v3); intid_test.go 7 tests (0037 v3); the FP 9 "',
                '    print(f"R3T VERIFY PASS: the B23 batch-1 delivery closed and the B24 "\n          f"delivery re-pinned by R3V — intid.go 37 functions = B22 3 + "\n          f"B23 9 + B24 25; 37/88 reconciled three-way: the MOD-006 "\n          f"mapping summary implemented=37 == module_tasks rec 37 == the "\n          f"source function count 37); MOD-006.json updated by R3T (3 -> 12) "\n          f"then by R3V (12 -> 37 mappings, 0033 v4); intid_test.go 8 tests "\n          f"(0037 v4); the FP 25 B24 rows folded in "',
                "r3t msg head")
    src = _sub1(src,
                '          f"rows (R06 53, ART-P02-002 v29); the B23 batch closed (BT/PT "',
                '          f"(R06 78 total, ART-P02-002 v30); the B23+B24 batches closed (BT/PT "',
                "r3t msg fp phrase")
    src = _sub1(src,
                '          f"P07-B23); the six erratum rows re-pinned by R3U (0040 v3 / 0039 v4 "\n          f"/ 0038 v5 / 0036 v6 / 0034 v4 — the diagnostic-message erratum cascade; every "\n          f"VERIFY FAIL assertion + PASS literal audited); the self row "\n          f"ART-P07-0041 (v2, the R3U re-pin, "\n          f"reg==disk); registry {FINAL_ROWS} rows tail \\"ART-P07-0042\\"; 036 "',
                '          f"P07-B23, B24 delivered by R3V); the seven rows re-pinned by R3V "\n          f"(0042 v2 / 0041 v3 / 0040 v4 / 0039 v5 / 0038 v6 / 0036 v7 / 0034 v5 "\n          f"— the B24 delivery cascade incl. the disclosed R3M coupling; every "\n          f"VERIFY FAIL assertion + PASS literal audited); the self row "\n          f"ART-P07-0041 (v3, the R3V re-pin, "\n          f"reg==disk); registry {FINAL_ROWS} rows tail \\"ART-P07-0043\\"; 036 "',
                "r3t msg carriers phrase")
    src = _sub1(src,
                '          f"COMPLETED actual=1, the ck last_completed_task_id flipped to "\n          f"P07-B23, B24 delivered by R3V); the seven rows re-pinned by R3V "',
                '          f"COMPLETED actual=1, the ck flipped to P07-B23 by R3T then to "\n          f"P07-B24 by R3V); the seven rows re-pinned by R3V "',
                "r3t msg flip phrase")
    src = _sub1(src,
                '          f"v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift); checkpoint "\n          f"pointer {SESSION} == the session_history tail ({SH_ROWS_FINAL} "',
                '          f"v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift); checkpoint "\n          f"pointer {DIRRECT_R3V_SESSION} == the session_history tail ({SH_ROWS_FINAL} "',
                "r3t msg ck phrase")
    src = _sub1(src,
                '          f"rows); R3N and earlier carriers byte-untouched (R3M updated per the "\n          f"disclosed coupling); the "',
                '          f"rows); R3N and earlier carriers byte-untouched (R3M re-pinned v5 "\n          f"per the disclosed coupling, the R3V delivery); the "',
                "r3t msg untouched")
    return src


def build_r3s_v4(src):
    """R3S registrar (ART-P07-0040) v3 -> v4: the live shallow-verify pins move
    to the S-031 terminal state (the ck P07-B24 flip + current move, the BT/PT
    three-row shapes, the FP v30/R06-78/MT-37 pins, the deliverable-row v4
    pins). Every VERIFY FAIL assertion and PASS-message literal audited.
    All R3S-era constants KEPT."""
    src = _sub1(src, '\nSNAP_VER_PREV = "85"\n', '\nSNAP_VER_PREV = "86"\n',
                "r3s snap prev def")
    src = _sub1(src, '\nSNAP_VER_NEW = "86"\n', '\nSNAP_VER_NEW = "87"\n',
                "r3s snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3938      # 3937 + 1 (the R3U self row; the erratum cascade rows re-pinned in place)",
                '\nFINAL_ROWS = 3939      # 3938 + 1 (the R3V self row; the B24 delivery rows re-pinned in place)',
                "r3s final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 111    # 110 + this round's session row",
                "\nSH_ROWS_FINAL = 112    # 111 + this round's session row",
                "r3s sh rows def")
    # run_verify pins
    src = _sub1(src,
                '            or ar[-1][0] != "ART-P07-0042":\n        sys.exit(f"VERIFY FAIL: registry not at the R3U terminal state (the R3U re-pin target) "',
                '            or ar[-1][0] != "ART-P07-0043":\n        sys.exit(f"VERIFY FAIL: registry not at the R3V terminal state (the R3V re-pin target) "',
                "r3s ar tail")
    src = _sub1(src,
                '    if self_row is None or self_row[10] != "3" or self_row[12] != DIRRECT_R3U_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3S_R3U_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v3 {DIRRECT_R3U_SESSION} "\n                 "reg==disk state (the R3U re-pin)")',
                '    if self_row is None or self_row[10] != "4" or self_row[12] != DIRRECT_R3V_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3S_V4_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v4 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                "r3s self pin")
    src = _sub1(src,
                '    if rr is None or rr[10] != "4" or rr[12] != DIRRECT_R3U_SESSION \\\n            or rr[6] != R3R_SCRIPT \\\n            or not rr[13].endswith(R3R_R3U_SUFFIX) \\\n            or rr[9] != hashlib.sha256(rr_blob).hexdigest() \\\n            or rr[8] != str(len(rr_blob)):\n        sys.exit(f"VERIFY FAIL: {R3R_SELF_ART} not at the v4 {DIRRECT_R3U_SESSION} "\n                 "reg==disk state (the R3T re-pin)")',
                '    if rr is None or rr[10] != "5" or rr[12] != DIRRECT_R3V_SESSION \\\n            or rr[6] != R3R_SCRIPT \\\n            or not rr[13].endswith(R3R_V5_SUFFIX) \\\n            or rr[9] != hashlib.sha256(rr_blob).hexdigest() \\\n            or rr[8] != str(len(rr_blob)):\n        sys.exit(f"VERIFY FAIL: {R3R_SELF_ART} not at the v5 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                "r3s rr pin")
    src = _sub1(src,
                '    if rp is None or rp[10] != "5" or rp[12] != DIRRECT_R3U_SESSION \\\n            or rp[6] != R3P_SCRIPT \\\n            or not rp[13].endswith(R3P_R3U_SUFFIX) \\\n            or rp[9] != hashlib.sha256(rp_blob).hexdigest() \\\n            or rp[8] != str(len(rp_blob)):\n        sys.exit(f"VERIFY FAIL: {R3P_SELF_ART} not at the v5 {DIRRECT_R3U_SESSION} "\n                 "reg==disk state (the R3T re-pin)")',
                '    if rp is None or rp[10] != "6" or rp[12] != DIRRECT_R3V_SESSION \\\n            or rp[6] != R3P_SCRIPT \\\n            or not rp[13].endswith(R3P_V6_SUFFIX) \\\n            or rp[9] != hashlib.sha256(rp_blob).hexdigest() \\\n            or rp[8] != str(len(rp_blob)):\n        sys.exit(f"VERIFY FAIL: {R3P_SELF_ART} not at the v6 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                "r3s rp pin")
    src = _sub1(src,
                '    if ro is None or ro[10] != "6" or ro[12] != DIRRECT_R3U_SESSION \\\n            or ro[6] != R3O_SCRIPT \\\n            or not ro[13].endswith(R3O_R3U_SUFFIX) \\\n            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \\\n            or ro[8] != str(len(ro_blob)):\n        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v6 {DIRRECT_R3U_SESSION} "\n                 "reg==disk state (the R3T re-pin)")',
                '    if ro is None or ro[10] != "7" or ro[12] != DIRRECT_R3V_SESSION \\\n            or ro[6] != R3O_SCRIPT \\\n            or not ro[13].endswith(R3O_V7_SUFFIX) \\\n            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \\\n            or ro[8] != str(len(ro_blob)):\n        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v7 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                "r3s ro pin")
    src = _sub1(src,
                '    # the test row (0037) at v3, reg==disk (the B23 delivery)\n    r37 = byid.get("ART-P07-0037")\n    tb = open(f"{ROOT}/{INTID_TEST_GO}", "rb").read()\n    if r37 is None or r37[10] != "3" or r37[6] != INTID_TEST_GO \\\n            or not (r37[13] or "").endswith(D37_V3_SUFFIX) \\\n            or r37[9] != hashlib.sha256(tb).hexdigest() \\\n            or r37[8] != str(len(tb)):\n        sys.exit(f"VERIFY FAIL: ART-P07-0037 not at the v3 reg==disk state")',
                '    # the test row (0037) at v4, reg==disk (the B24 delivery)\n    r37 = byid.get("ART-P07-0037")\n    tb = open(f"{ROOT}/{INTID_TEST_GO}", "rb").read()\n    if r37 is None or r37[10] != "4" or r37[6] != INTID_TEST_GO \\\n            or not (r37[13] or "").endswith(D37_V4_SUFFIX) \\\n            or r37[9] != hashlib.sha256(tb).hexdigest() \\\n            or r37[8] != str(len(tb)):\n        sys.exit(f"VERIFY FAIL: ART-P07-0037 not at the v4 reg==disk state")',
                "r3s 0037 pin")
    src = _sub1(src,
                '    # the deliverable rows (0031/0033 v3, reg==disk — the B23 delivery)\n    for aid, rel in (("ART-P07-0031", INTID_GO), ("ART-P07-0033", MOD006_JSON)):\n        r = byid.get(aid)\n        b = open(f"{ROOT}/{rel}", "rb").read()\n        if r is None or r[10] != "3" or r[6] != rel \\\n                or r[9] != hashlib.sha256(b).hexdigest() \\\n                or r[8] != str(len(b)):\n            sys.exit(f"VERIFY FAIL: {aid} not at the v3 reg==disk state")',
                '    # the deliverable rows (0031/0033 v4, reg==disk — the B24 delivery)\n    for aid, rel in (("ART-P07-0031", INTID_GO), ("ART-P07-0033", MOD006_JSON)):\n        r = byid.get(aid)\n        b = open(f"{ROOT}/{rel}", "rb").read()\n        if r is None or r[10] != "4" or r[6] != rel \\\n                or r[9] != hashlib.sha256(b).hexdigest() \\\n                or r[8] != str(len(b)):\n            sys.exit(f"VERIFY FAIL: {aid} not at the v4 reg==disk state")',
                "r3s 0031/0033 pin")
    src = _sub1(src,
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP86_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP87_DESC:',
                "r3s 036 desc pin")
    src = _sub1(src,
                '    if ck.get("last_session_id") != DIRRECT_R3U_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3U_SESSION:',
                '    if ck.get("last_session_id") != DIRRECT_R3V_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3V_SESSION:',
                "r3s ck ptr pin")
    src = _sub1(src,
                '    if ck.get("next_session_plan") != R3U_CK_NEXT_PLAN:',
                '    if ck.get("next_session_plan") != R3V_CK_NEXT_PLAN:',
                "r3s ck plan pin")
    src = _sub1(src,
                '    if ck.get("last_completed_task_id") != "P07-B23":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id drifted")',
                '    if ck.get("last_completed_task_id") != "P07-B24":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id did not flip "\n                 "to P07-B24")',
                "r3s ck completed pin")
    src = _sub1(src,
                '    if ck.get("current_batch_id") != NEW_BATCH \\\n            or ck.get("current_module_id") != "MOD-006":\n        sys.exit("VERIFY FAIL: checkpoint batch/module pointers did not flip")',
                '    if ck.get("current_batch_id") != "P07-B24" \\\n            or ck.get("current_module_id") != "MOD-006":\n        sys.exit("VERIFY FAIL: checkpoint batch/module pointers did not move "\n                 "to P07-B24")',
                "r3s ck current pin")
    src = _sub1(src,
                '            or MF_R3T_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3T paragraph drifted")',
                '            or MF_R3V_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3V paragraph drifted")',
                "r3s mf pin")
    src = _sub1(src,
                '            or not _v2[0][15].endswith(R3U_VAL002_FOLLOW) \\\n            or R3S_VAL002_FOLLOW not in _v2[0][15]:',
                '            or not _v2[0][15].endswith(R3V_VAL002_FOLLOW) \\\n            or R3S_VAL002_FOLLOW not in _v2[0][15]:',
                "r3s vr endswith pin")
    src = _sub1(src,
                '    if len(bt) - 1 != 23 or not bt or len(bt) < 3 or not bt[-1] \\\n            or bt[-1][0] != "P07-B23" or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-028/029" \\\n            or bt[-2][0] != "P07-B22" or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-022/023":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B22 COMPLETED + B23 "\n                 "COMPLETED state")',
                '    if len(bt) - 1 != 24 or not bt or len(bt) < 4 or not bt[-1] \\\n            or bt[-1][0] != "P07-B24" or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-031" \\\n            or bt[-2][0] != "P07-B23" or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-028/029" \\\n            or bt[-3][0] != "P07-B22" or bt[-3][10] != "COMPLETED" \\\n            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-022/023":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B22+B23+B24 "\n                 "COMPLETED state")',
                "r3s bt pin")
    src = _sub1(src,
                '    if len(pt) - 1 != 109 \\\n            or sum(1 for x in pt[1:] if x and x[0] == "P07-B22-R6") != 0 \\\n            or not pt[-1] or len(pt) < 3 or pt[-1][0] != "P07-B23" \\\n            or pt[-1][6] != "COMPLETED" or pt[-1][13] == "" \\\n            or pt[-2][6] != "COMPLETED" or pt[-2][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B22 COMPLETED + B23 "\n                 "COMPLETED state")',
                '    if len(pt) - 1 != 110 \\\n            or sum(1 for x in pt[1:] if x and x[0] == "P07-B22-R6") != 0 \\\n            or not pt[-1] or len(pt) < 4 or pt[-1][0] != "P07-B24" \\\n            or pt[-1][6] != "COMPLETED" or pt[-1][13] == "" \\\n            or pt[-2][6] != "COMPLETED" or pt[-2][13] == "" \\\n            or pt[-3][6] != "COMPLETED" or pt[-3][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B22 COMPLETED + B23 "\n                 "+B24 COMPLETED state")',
                "r3s pt pin")
    src = _sub1(src,
                '    if n06 != 53:\n        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != 53 (the B23 delivery)")',
                '    if n06 != 78:\n        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != 78 (the B24 delivery)")',
                "r3s fp count pin")
    src = _sub1(src,
                '    if fp_row is None or fp_row[10] != "29" \\\n            or fp_row[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \\\n            or fp_row[9] != sha256(f"{ROOT}/{FP}"):\n        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v29 "\n                 "reg==disk pin of function_progress.csv (the B23 delivery)")',
                '    if fp_row is None or fp_row[10] != "30" \\\n            or fp_row[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \\\n            or fp_row[9] != sha256(f"{ROOT}/{FP}"):\n        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v30 "\n                 "reg==disk pin of function_progress.csv (the B24 delivery)")',
                "r3s fp row pin")
    src = _sub1(src,
                '    if _mtd.get("MOD-006", [""] * 14)[6] != "12" \\\n            or _mtd.get("MOD-008", [""] * 14)[6] != "5":\n        sys.exit("VERIFY FAIL: module_tasks MOD-006/008 recon counts drifted (the B23 delivery)")',
                '    if _mtd.get("MOD-006", [""] * 14)[6] != "37" \\\n            or _mtd.get("MOD-008", [""] * 14)[6] != "5":\n        sys.exit("VERIFY FAIL: module_tasks MOD-006/008 recon counts drifted (the B24 delivery)")',
                "r3s mt pin")
    # the new R3V constants block (appended after the R3U constants; nothing removed)
    src = _sub1(src,
                "MF_R3T_PREFIX = ' P07-B23 B23 batch-1 delivery (S-20261201-029'\n",
                "MF_R3T_PREFIX = ' P07-B23 B23 batch-1 delivery (S-20261201-029'\n\n"
                '# ---- R3V (the P07-B24 delivery) constants, added by the R3V round ----\n'
                'DIRRECT_R3V_SESSION = "S-20261201-031"\n'
                'R3V_VAL002_FOLLOW = \'；executed_at 跟随 v87 快照（P07-B24 交付登记）\'\n'
                f'SNAP87_DESC = {SNAP87_DESC!r}\n'
                f'R3V_CK_NEXT_PLAN = {R3V_CK_NEXT_PLAN!r}\n'
                f'R3S_V4_SUFFIX = {R3S_V4_SUFFIX!r}\n'
                f'R3R_V5_SUFFIX = {R3R_V5_SUFFIX!r}\n'
                f'R3P_V6_SUFFIX = {R3P_V6_SUFFIX!r}\n'
                f'R3O_V7_SUFFIX = {R3O_V7_SUFFIX!r}\n'
                'MF_R3V_PREFIX = " P07-B24 B24 delivery (S-20261201-031"\n'
                f'D37_V4_SUFFIX = {D37_V4_SUFFIX!r}\n',
                "r3s constants")
    # the PASS message literals
    src = _sub1(src,
                '          f"the R3R/R3P/R3O/R3M carriers re-pinned by R3U (0039 v4 / 0038 v5 "\n          f"/ 0036 v6 / 0034 v4 — the R3U diagnostic-message erratum cascade; "\n          f"every VERIFY FAIL assertion + PASS literal audited); the self "\n          f"row ART-P07-0040 (v3, reg==disk, the R3U re-pin); registry "\n          f"{FINAL_ROWS} rows tail \\"ART-P07-0042\\"; 036 v{SNAP_VER_NEW} "\n          f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer "\n          f"{DIRRECT_R3U_SESSION} == the session_history tail ({SH_ROWS_FINAL} "',
                '          f"the R3R/R3P/R3O carriers re-pinned by R3V (0039 v5 / 0038 v6 "\n          f"/ 0036 v7 — the B24 delivery cascade; "\n          f"every VERIFY FAIL assertion + PASS literal audited); the self "\n          f"row ART-P07-0040 (v4, reg==disk, the R3V re-pin); registry "\n          f"{FINAL_ROWS} rows tail \\"ART-P07-0043\\"; 036 v{SNAP_VER_NEW} "\n          f"({FINAL_ROWS} rows PASS 0 drift); checkpoint pointer "\n          f"{DIRRECT_R3V_SESSION} == the session_history tail ({SH_ROWS_FINAL} "',
                "r3s msg carriers phrase")
    src = _sub1(src,
                '          f"rows); FP re-pinned v29 (R06 53 — the 9 B23 rows); MT "\n          f"MOD-006 rec 12; R3N and earlier carriers byte-untouched (R3M "\n          f"updated, disclosed); the depth-switch semantics unchanged "',
                '          f"rows); FP re-pinned v30 (R06 78 — the 25 B24 rows); MT "\n          f"MOD-006 rec 37; R3N and earlier carriers byte-untouched (R3M "\n          f"re-pinned v5, disclosed); the depth-switch semantics unchanged "',
                "r3s msg fp phrase")
    return src


def build_r3r_v5(src):
    """R3R registrar (ART-P07-0039) v4 -> v5: the live shallow-verify pins move
    to the S-031 terminal state (the ck flip, the BT/PT three-row shapes, the
    FP v30/R06-78/MT-37 pins, the deliverable-row v4 pins). Every VERIFY FAIL
    assertion and PASS-message literal audited. All R3R-era constants KEPT
    (r3s's verify greps this source for R3S_CK_NEXT_PLAN)."""
    src = _sub1(src, '\nSNAP_VER_PREV = "85"\n', '\nSNAP_VER_PREV = "86"\n',
                "r3r snap prev def")
    src = _sub1(src, '\nSNAP_VER_NEW = "86"\n', '\nSNAP_VER_NEW = "87"\n',
                "r3r snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3938      # 3937 + 1 (the R3U self row; the erratum cascade rows re-pinned in place)",
                '\nFINAL_ROWS = 3939      # 3938 + 1 (the R3V self row; the B24 delivery rows re-pinned in place)',
                "r3r final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 111    # 110 + this round's session row",
                "\nSH_ROWS_FINAL = 112    # 111 + this round's session row",
                "r3r sh rows def")
    src = _sub1(src,
                'FP_R06_NEW = 53        # the B23 delivery: 44 + the 9 R06 rows',
                'FP_R06_NEW = 78        # the B24 delivery: 53 + the 25 R06 rows',
                "r3r fp r06 def")
    src = _sub1(src,
                'FP_VER_STAY = "29"     # the B23 delivery re-pin (v28 -> v29)',
                'FP_VER_STAY = "30"     # the B24 delivery re-pin (v29 -> v30)',
                "r3r fp ver def")
    # run_verify pins
    src = _sub1(src,
                '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0042":',
                '    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \\\n            or ar[-1][0] != "ART-P07-0043":',
                "r3r ar tail")
    src = _sub1(src,
                '        sys.exit(f"VERIFY FAIL: registry not at the R3U terminal state (the R3U re-pin target) "',
                '        sys.exit(f"VERIFY FAIL: registry not at the R3V terminal state (the R3V re-pin target) "',
                "r3r ar tail msg")
    src = _sub1(src,
                '    if self_row is None or self_row[10] != "4" or self_row[12] != DIRRECT_R3U_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3R_R3U_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v4 {DIRRECT_R3U_SESSION} "\n                 "reg==disk state (the R3U re-pin)")',
                '    if self_row is None or self_row[10] != "5" or self_row[12] != DIRRECT_R3V_SESSION \\\n            or self_row[6] != SCRIPT_REL \\\n            or not self_row[13].endswith(R3R_V5_SUFFIX) \\\n            or self_row[9] != hashlib.sha256(blob).hexdigest() \\\n            or self_row[8] != str(len(blob)):\n        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v5 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                "r3r self pin")
    src = _sub1(src,
                '    if rp is None or rp[10] != "5" or rp[12] != DIRRECT_R3U_SESSION \\\n            or rp[6] != R3P_SCRIPT \\\n            or not rp[13].endswith(R3P_R3U_SUFFIX) \\\n            or rp[9] != hashlib.sha256(rp_blob).hexdigest() \\\n            or rp[8] != str(len(rp_blob)):\n        sys.exit(f"VERIFY FAIL: {R3P_SELF_ART} not at the v5 {DIRRECT_R3U_SESSION} "\n                 "reg==disk state (the R3S re-pin)")',
                '    if rp is None or rp[10] != "6" or rp[12] != DIRRECT_R3V_SESSION \\\n            or rp[6] != R3P_SCRIPT \\\n            or not rp[13].endswith(R3P_V6_SUFFIX) \\\n            or rp[9] != hashlib.sha256(rp_blob).hexdigest() \\\n            or rp[8] != str(len(rp_blob)):\n        sys.exit(f"VERIFY FAIL: {R3P_SELF_ART} not at the v6 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                "r3r rp pin")
    src = _sub1(src,
                '    if ro is None or ro[10] != "6" or ro[12] != DIRRECT_R3U_SESSION \\\n            or ro[6] != R3O_SCRIPT \\\n            or not ro[13].endswith(R3O_R3U_SUFFIX) \\\n            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \\\n            or ro[8] != str(len(ro_blob)):\n        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v6 {DIRRECT_R3U_SESSION} "\n                 "reg==disk state (the R3S re-pin)")',
                '    if ro is None or ro[10] != "7" or ro[12] != DIRRECT_R3V_SESSION \\\n            or ro[6] != R3O_SCRIPT \\\n            or not ro[13].endswith(R3O_V7_SUFFIX) \\\n            or ro[9] != hashlib.sha256(ro_blob).hexdigest() \\\n            or ro[8] != str(len(ro_blob)):\n        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v7 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                "r3r ro pin")
    src = _sub1(src,
                '    # the strengthened test row (0037) at v2, reg==disk\n    r37 = byid.get("ART-P07-0037")\n    tb = open(f"{ROOT}/{INTID_TEST_GO}", "rb").read()\n    if r37 is None or r37[10] != "3" or r37[6] != INTID_TEST_GO \\\n            or not (r37[13] or "").endswith(D37_V3_SUFFIX) \\\n            or r37[9] != hashlib.sha256(tb).hexdigest() \\\n            or r37[8] != str(len(tb)):\n        sys.exit(f"VERIFY FAIL: ART-P07-0037 not at the v3 reg==disk state")',
                '    # the strengthened test row (0037) at v4, reg==disk (the B24 delivery)\n    r37 = byid.get("ART-P07-0037")\n    tb = open(f"{ROOT}/{INTID_TEST_GO}", "rb").read()\n    if r37 is None or r37[10] != "4" or r37[6] != INTID_TEST_GO \\\n            or not (r37[13] or "").endswith(D37_V4_SUFFIX) \\\n            or r37[9] != hashlib.sha256(tb).hexdigest() \\\n            or r37[8] != str(len(tb)):\n        sys.exit(f"VERIFY FAIL: ART-P07-0037 not at the v4 reg==disk state")',
                "r3r 0037 pin")
    src = _sub1(src,
                '    # the deliverable rows (0031/0033 v3, reg==disk — the B23 delivery)\n    for aid, rel in (("ART-P07-0031", INTID_GO), ("ART-P07-0033", MOD006_JSON)):\n        r = byid.get(aid)\n        b = open(f"{ROOT}/{rel}", "rb").read()\n        if r is None or r[10] != "3" or r[6] != rel \\\n                or r[9] != hashlib.sha256(b).hexdigest() \\\n                or r[8] != str(len(b)):\n            sys.exit(f"VERIFY FAIL: {aid} not at the v3 reg==disk state")',
                '    # the deliverable rows (0031/0033 v4, reg==disk — the B24 delivery)\n    for aid, rel in (("ART-P07-0031", INTID_GO), ("ART-P07-0033", MOD006_JSON)):\n        r = byid.get(aid)\n        b = open(f"{ROOT}/{rel}", "rb").read()\n        if r is None or r[10] != "4" or r[6] != rel \\\n                or r[9] != hashlib.sha256(b).hexdigest() \\\n                or r[8] != str(len(b)):\n            sys.exit(f"VERIFY FAIL: {aid} not at the v4 reg==disk state")',
                "r3r 0031/0033 pin")
    src = _sub1(src,
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP86_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP87_DESC:',
                "r3r 036 desc pin")
    src = _sub1(src,
                '    if ck.get("last_session_id") != DIRRECT_R3U_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3U_SESSION:',
                '    if ck.get("last_session_id") != DIRRECT_R3V_SESSION or not sh or not sh[-1] \\\n            or sh[-1][0] != DIRRECT_R3V_SESSION:',
                "r3r ck ptr pin")
    src = _sub1(src,
                '    if ck.get("next_session_plan") != R3U_CK_NEXT_PLAN:',
                '    if ck.get("next_session_plan") != R3V_CK_NEXT_PLAN:',
                "r3r ck plan pin")
    src = _sub1(src,
                '    if ck.get("last_completed_task_id") != "P07-B23":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id did not flip")',
                '    if ck.get("last_completed_task_id") != "P07-B24":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id did not flip "\n                 "to P07-B24")',
                "r3r ck completed pin")
    src = _sub1(src,
                '            or MF_R3T_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3S paragraph drifted")',
                '            or MF_R3V_PREFIX not in mf.get("notes", ""):\n        sys.exit("VERIFY FAIL: manifest status/R3V paragraph drifted")',
                "r3r mf pin")
    src = _sub1(src,
                '            or not _v2[0][15].endswith(R3U_VAL002_FOLLOW) \\\n            or R3S_VAL002_FOLLOW not in _v2[0][15]:',
                '            or not _v2[0][15].endswith(R3V_VAL002_FOLLOW) \\\n            or R3S_VAL002_FOLLOW not in _v2[0][15]:',
                "r3r vr endswith pin")
    src = _sub1(src,
                '    if len(bt) - 1 != 23 or not bt or len(bt) < 3 or not bt[-1] \\\n            or bt[-1][0] != "P07-B23" or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" \\\n            or bt[-2][0] != BATCH or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-022/023":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B22 COMPLETED + B23 opening state")',
                '    if len(bt) - 1 != 24 or not bt or len(bt) < 4 or not bt[-1] \\\n            or bt[-1][0] != "P07-B24" or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-031" \\\n            or bt[-2][0] != "P07-B23" or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-028/029" \\\n            or bt[-3][0] != BATCH or bt[-3][10] != "COMPLETED" \\\n            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-022/023":\n        sys.exit("VERIFY FAIL: batch_tasks not at the B22+B23+B24 COMPLETED state")',
                "r3r bt pin")
    src = _sub1(src,
                '    if len(pt) - 1 != 109 \\\n            or not pt[-1] or len(pt) < 3 or pt[-1][0] != "P07-B23" \\\n            or pt[-1][6] != "COMPLETED" or pt[-1][13] == "" \\\n            or pt[-2][6] != "COMPLETED" or pt[-2][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B22 COMPLETED + B23 opening state")',
                '    if len(pt) - 1 != 110 \\\n            or not pt[-1] or len(pt) < 4 or pt[-1][0] != "P07-B24" \\\n            or pt[-1][6] != "COMPLETED" or pt[-1][13] == "" \\\n            or pt[-2][6] != "COMPLETED" or pt[-2][13] == "" \\\n            or pt[-3][6] != "COMPLETED" or pt[-3][13] == "":\n        sys.exit("VERIFY FAIL: project_tasks not at the B22+B23+B24 COMPLETED state")',
                "r3r pt pin")
    src = _sub1(src,
                '    if _mtd.get("MOD-006", [""] * 14)[6] != "12" \\\n            or _mtd.get("MOD-008", [""] * 14)[6] != "5":\n        sys.exit("VERIFY FAIL: module_tasks MOD-006/008 recon counts drifted")',
                '    if _mtd.get("MOD-006", [""] * 14)[6] != "37" \\\n            or _mtd.get("MOD-008", [""] * 14)[6] != "5":\n        sys.exit("VERIFY FAIL: module_tasks MOD-006/008 recon counts drifted (the B24 delivery)")',
                "r3r mt pin")
    # the new R3V constants block (appended after the R3U constants; nothing removed)
    src = _sub1(src,
                "MF_R3T_PREFIX = ' P07-B23 B23 batch-1 delivery (S-20261201-029'\n",
                "MF_R3T_PREFIX = ' P07-B23 B23 batch-1 delivery (S-20261201-029'\n\n"
                '# ---- R3V (the P07-B24 delivery) constants, added by the R3V round ----\n'
                'DIRRECT_R3V_SESSION = "S-20261201-031"\n'
                'R3V_VAL002_FOLLOW = \'；executed_at 跟随 v87 快照（P07-B24 交付登记）\'\n'
                f'SNAP87_DESC = {SNAP87_DESC!r}\n'
                f'R3V_CK_NEXT_PLAN = {R3V_CK_NEXT_PLAN!r}\n'
                f'R3R_V5_SUFFIX = {R3R_V5_SUFFIX!r}\n'
                f'R3P_V6_SUFFIX = {R3P_V6_SUFFIX!r}\n'
                f'R3O_V7_SUFFIX = {R3O_V7_SUFFIX!r}\n'
                'MF_R3V_PREFIX = " P07-B24 B24 delivery (S-20261201-031"\n'
                f'D37_V4_SUFFIX = {D37_V4_SUFFIX!r}\n',
                "r3r constants")
    # the PASS message literals
    src = _sub1(src,
                '          f"recomputed; 0036 v6 / 0038 v5 reg==disk (the R3U erratum re-pin "\n          f"disclosed); the self row ART-P07-0039 (v4, reg==disk, the R3U re-pin); registry "\n          f"{FINAL_ROWS} rows tail \\"ART-P07-0042\\"; 036 v{SNAP_VER_NEW} ({FINAL_ROWS} "',
                '          f"recomputed; 0036 v7 / 0038 v6 reg==disk (the R3V B24 delivery re-pin "\n          f"disclosed); the self row ART-P07-0039 (v5, reg==disk, the R3V re-pin); registry "\n          f"{FINAL_ROWS} rows tail \\"ART-P07-0043\\"; 036 v{SNAP_VER_NEW} ({FINAL_ROWS} "',
                "r3r msg rows tail")
    src = _sub1(src,
                '          f"rows PASS 0 drift); checkpoint pointer {DIRRECT_R3U_SESSION} == the "\n          f"session_history tail ({SH_ROWS_FINAL} rows) with "\n          f"last_completed_task_id=P07-B23 (the R3T delivery flip); the B22 re-review PASSED "\n          f"(2026-12-03); FP at v{FP_VER_STAY} (R06 {FP_R06_NEW}, the 9 B23 rows); "\n          f"R3N and earlier carriers byte-untouched (R3M re-pinned v4 in the R3U diagnostic erratum, disclosed); "',
                '          f"rows PASS 0 drift); checkpoint pointer {DIRRECT_R3V_SESSION} == the "\n          f"session_history tail ({SH_ROWS_FINAL} rows) with "\n          f"last_completed_task_id=P07-B24 (the R3V delivery flip); the B22 re-review PASSED "\n          f"(2026-12-03); FP at v{FP_VER_STAY} (R06 {FP_R06_NEW}, the 25 B24 rows); "\n          f"R3N and earlier carriers byte-untouched (R3M re-pinned v5 in the R3V delivery, disclosed); "',
                "r3r msg ck phrase")
    return src


def build_r3p_v6(src):
    """R3P registrar (ART-P07-0038) v5 -> v6: the live shallow-verify pins move
    to the S-031 terminal state, PLUS the load_mappings 12 -> 37 + summary
    update (its deliverable_findings reads the live MOD-006.json in its
    re-pinned verify) and the IN_PLACE_ROWS/0037 deliverable-row pins."""
    src = _sub1(src, '\nSNAP_VER_NEW = "86"\n', '\nSNAP_VER_NEW = "87"\n',
                "r3p snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3938      # 3937 + 1 (the R3U self row; the erratum cascade rows re-pinned in place)",
                '\nFINAL_ROWS = 3939      # 3938 + 1 (the R3V self row; the B24 delivery rows re-pinned in place)',
                "r3p final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 111    # 110 + this round's session row",
                "\nSH_ROWS_FINAL = 112    # 111 + this round's session row",
                "r3p sh rows def")
    src = _sub1(src,
                'FP_R06_NEW = 53        # the B23 delivery: 44 + the 9 R06 rows',
                'FP_R06_NEW = 78        # the B24 delivery: 53 + the 25 R06 rows',
                "r3p fp r06 def")
    src = _sub1(src,
                '\nFP_VER_NEW = "29"\n',
                '\nFP_VER_NEW = "30"\n',
                "r3p fp ver def")
    # the load_mappings state coupling (its verify reads the live MOD-006.json)
    src = _sub1(src,
                '("MOD-006", MOD006_JSON, 12)):',
                '("MOD-006", MOD006_JSON, 37)):',
                "r3p load_mappings nmap")
    src = _sub1(src,
                'if s6 != {"total": 88, "implemented": 12, "placeholder": 0}:',
                'if s6 != {"total": 88, "implemented": 37, "placeholder": 0}:',
                "r3p load_mappings summary")
    src = _sub1(src,
                'sys.exit(f"FATAL: MOD-006 summary drift {s6!r} (expected total=88/implemented=12/placeholder=0)")',
                'sys.exit(f"FATAL: MOD-006 summary drift {s6!r} (expected total=88/implemented=37/placeholder=0)")',
                "r3p fatal msg")
    # run_verify pins
    src = _sub1(src,
                '            or ar[-1][0] != "ART-P07-0042":\n        sys.exit(f"VERIFY FAIL: registry not at the R3U terminal state (the R3U re-pin target) "',
                '            or ar[-1][0] != "ART-P07-0043":\n        sys.exit(f"VERIFY FAIL: registry not at the R3V terminal state (the R3V re-pin target) "',
                "r3p ar tail")
    src = _sub1(src,
                'if self_row is None or self_row[10] != "5" or self_row[12] != DIRRECT_R3U_SESSION',
                'if self_row is None or self_row[10] != "6" or self_row[12] != DIRRECT_R3V_SESSION',
                "r3p self pin ver")
    src = _sub1(src,
                'or not self_row[13].endswith(R3P_R3U_SUFFIX) \\',
                'or not self_row[13].endswith(R3P_V6_SUFFIX) \\',
                "r3p self pin suffix")
    src = _sub1(src,
                '        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v5 {DIRRECT_R3U_SESSION} "\n                 "reg==disk state (the R3U re-pin)")',
                '        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v6 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                "r3p self pin msg")
    src = _sub1(src,
                'if ro is None or ro[10] != "6" or ro[12] != DIRRECT_R3U_SESSION',
                'if ro is None or ro[10] != "7" or ro[12] != DIRRECT_R3V_SESSION',
                "r3p ro pin ver")
    src = _sub1(src,
                'or not ro[13].endswith(R3O_R3U_SUFFIX) \\',
                'or not ro[13].endswith(R3O_V7_SUFFIX) \\',
                "r3p ro pin suffix")
    src = _sub1(src,
                '        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v6 {DIRRECT_R3U_SESSION} "',
                '        sys.exit(f"VERIFY FAIL: {R3O_SELF_ART} not at the v7 {DIRRECT_R3V_SESSION} "',
                "r3p ro pin msg")
    src = _sub1(src,
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP86_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP87_DESC:',
                "r3p 036 desc pin")
    src = _sub1(src,
                'if ck.get("last_session_id") != DIRRECT_R3U_SESSION or not sh or not sh[-1]',
                'if ck.get("last_session_id") != DIRRECT_R3V_SESSION or not sh or not sh[-1]',
                "r3p ck ptr pin")
    src = _sub1(src,
                'or sh[-1][0] != DIRRECT_R3U_SESSION:',
                'or sh[-1][0] != DIRRECT_R3V_SESSION:',
                "r3p sh tail pin")
    src = _sub1(src,
                'if ck.get("next_session_plan") != R3U_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3V_CK_NEXT_PLAN:',
                "r3p ck plan pin")
    src = _sub1(src,
                'if ck.get("last_completed_task_id") != "P07-B23":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id did not flip")',
                'if ck.get("last_completed_task_id") != "P07-B24":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id did not flip "\n                 "to P07-B24")',
                "r3p ck completed pin")
    src = _sub1(src,
                '            or MF_R3T_PREFIX not in mf.get("notes", ""):',
                '            or MF_R3V_PREFIX not in mf.get("notes", ""):',
                "r3p mf pin")
    src = _sub1(src,
                'not _v2[0][15].endswith(R3U_VAL002_FOLLOW)',
                'not _v2[0][15].endswith(R3V_VAL002_FOLLOW)',
                "r3p vr endswith pin")
    src = _sub1(src,
                'R3S_VAL002_FOLLOW not in _v2[0][15]',
                'R3S_VAL002_FOLLOW not in _v2[0][15]',
                "r3p vr contains pin (no-op keep)")
    src = _sub1(src,
                'bt[-1][0] != "P07-B23" or bt[-1][10] != "COMPLETED"',
                'bt[-1][0] != "P07-B24" or bt[-1][10] != "COMPLETED"',
                "r3p bt pin")
    src = _sub1(src,
                '    if len(bt) - 1 != 23 or not bt or len(bt) < 3 or not bt[-1] \\\n            or bt[-1][0] != "P07-B24" or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" \\\n            or bt[-2][0] != BATCH or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-022/023":',
                '    if len(bt) - 1 != 24 or not bt or len(bt) < 4 or not bt[-1] \\\n            or bt[-1][0] != "P07-B24" or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-031" \\\n            or bt[-2][0] != "P07-B23" or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-028/029" \\\n            or bt[-3][0] != BATCH or bt[-3][10] != "COMPLETED" \\\n            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-022/023":',
                "r3p bt rows pin")
    src = _sub1(src,
                '    if len(pt) - 1 != 109 \\\n            or not pt[-1] or len(pt) < 3 or pt[-1][0] != "P07-B23" \\\n            or pt[-1][6] != "COMPLETED" or pt[-1][13] == "" \\\n            or pt[-2][6] != "COMPLETED" or pt[-2][13] == "":',
                '    if len(pt) - 1 != 110 \\\n            or not pt[-1] or len(pt) < 4 or pt[-1][0] != "P07-B24" \\\n            or pt[-1][6] != "COMPLETED" or pt[-1][13] == "" \\\n            or pt[-2][6] != "COMPLETED" or pt[-2][13] == "" \\\n            or pt[-3][6] != "COMPLETED" or pt[-3][13] == "":',
                "r3p pt pin")
    src = _sub1(src,
                '_mtd.get("MOD-006", [""] * 14)[6] != "12"',
                '_mtd.get("MOD-006", [""] * 14)[6] != "37"',
                "r3p mt pin")
    # the deliverable rows: IN_PLACE_ROWS suffixes + the 0037 pin
    src = _sub1(src,
                'IN_PLACE_ROWS = (\n    ("ART-P07-0031", INTID_GO, D31_V3_SUFFIX),\n    ("ART-P07-0033", MOD006_JSON, D33_V3_SUFFIX),\n)',
                'IN_PLACE_ROWS = (\n    ("ART-P07-0031", INTID_GO, D31_V4_SUFFIX),\n    ("ART-P07-0033", MOD006_JSON, D33_V4_SUFFIX),\n)',
                "r3p in_place rows")
    src = _sub1(src,
                '    # the deliverable rows (0031/0033 at v3, reg==disk — the B23 delivery)\n    for aid, rel, sfx in IN_PLACE_ROWS:\n        r = byid.get(aid)\n        b = open(f"{ROOT}/{rel}", "rb").read()\n        if r is None or r[10] != "3" or r[6] != rel \\',
                '    # the deliverable rows (0031/0033 at v4, reg==disk — the B24 delivery)\n    for aid, rel, sfx in IN_PLACE_ROWS:\n        r = byid.get(aid)\n        b = open(f"{ROOT}/{rel}", "rb").read()\n        if r is None or r[10] != "4" or r[6] != rel \\',
                "r3p 0031/0033 pin")
    src = _sub1(src,
                '    # the test row (0037) at v3, reg==disk (the B23 delivery)\n    r37 = byid.get(ART_IDS[1])\n    tb = open(f"{ROOT}/{INTID_TEST_GO}", "rb").read()\n    if r37 is None or r37[10] != "3" or r37[6] != INTID_TEST_GO \\\n            or not (r37[13] or "").endswith(D37_V3_SUFFIX) \\\n            or r37[9] != hashlib.sha256(tb).hexdigest() \\\n            or r37[8] != str(len(tb)):\n        sys.exit(f"VERIFY FAIL: {ART_IDS[1]} not at the v3 reg==disk state (the R3T re-pin)")',
                '    # the test row (0037) at v4, reg==disk (the B24 delivery)\n    r37 = byid.get(ART_IDS[1])\n    tb = open(f"{ROOT}/{INTID_TEST_GO}", "rb").read()\n    if r37 is None or r37[10] != "4" or r37[6] != INTID_TEST_GO \\\n            or not (r37[13] or "").endswith(D37_V4_SUFFIX) \\\n            or r37[9] != hashlib.sha256(tb).hexdigest() \\\n            or r37[8] != str(len(tb)):\n        sys.exit(f"VERIFY FAIL: {ART_IDS[1]} not at the v4 reg==disk state (the R3V re-pin)")',
                "r3p 0037 pin")
    # the PASS message literals
    src = _sub1(src,
                'f"0031/0033 at v3 + 0036 v6/0038 v5 (the R3U re-pin) reg==disk; the self row ART-P07-0038 (v5, "',
                'f"0031/0033 at v4 + 0036 v7/0038 v6 (the R3V re-pin) reg==disk; the self row ART-P07-0038 (v6, "',
                "r3p msg self phrase")
    src = _sub1(src,
                'f"reg==disk); registry {FINAL_ROWS} rows tail \\"ART-P07-0042\\"; 036 "',
                'f"reg==disk); registry {FINAL_ROWS} rows tail \\"ART-P07-0043\\"; 036 "',
                "r3p msg rows tail")
    src = _sub1(src,
                'f"pointer {DIRRECT_R3U_SESSION} == the session_history tail ({SH_ROWS_FINAL} "',
                'f"pointer {DIRRECT_R3V_SESSION} == the session_history tail ({SH_ROWS_FINAL} "',
                "r3p msg ck phrase")
    src = _sub1(src,
                'f"rows) with last_completed_task_id=P07-B23 (the R3T delivery flip); the B22 re-review PASSED "',
                'f"rows) with last_completed_task_id=P07-B24 (the R3V delivery flip); the B22 re-review PASSED "',
                "r3p msg completed phrase")
    src = _sub1(src,
                'f"(R3M re-pinned v4 in the R3U diagnostic erratum, disclosed); log.go/MOD-008.json zero-touch; the depth-switch "',
                'f"(R3M re-pinned v5 in the R3V B24 delivery, disclosed); log.go/MOD-008.json zero-touch; the depth-switch "',
                "r3p msg untouched")
    # the new R3V constants block (appended after the R3U constants; nothing removed)
    src = _sub1(src,
                "MF_R3T_PREFIX = ' P07-B23 B23 batch-1 delivery (S-20261201-029'\n",
                "MF_R3T_PREFIX = ' P07-B23 B23 batch-1 delivery (S-20261201-029'\n\n"
                '# ---- R3V (the P07-B24 delivery) constants, added by the R3V round ----\n'
                'DIRRECT_R3V_SESSION = "S-20261201-031"\n'
                'R3V_VAL002_FOLLOW = \'；executed_at 跟随 v87 快照（P07-B24 交付登记）\'\n'
                f'SNAP87_DESC = {SNAP87_DESC!r}\n'
                f'R3V_CK_NEXT_PLAN = {R3V_CK_NEXT_PLAN!r}\n'
                'MF_R3V_PREFIX = " P07-B24 B24 delivery (S-20261201-031"\n'
                f'R3P_V6_SUFFIX = {R3P_V6_SUFFIX!r}\n'
                f'R3O_V7_SUFFIX = {R3O_V7_SUFFIX!r}\n'
                f'D31_V4_SUFFIX = {D31_V4_SUFFIX!r}\n'
                f'D33_V4_SUFFIX = {D33_V4_SUFFIX!r}\n'
                f'D37_V4_SUFFIX = {D37_V4_SUFFIX!r}\n',
                "r3p constants")
    return src


def build_r3o_v7(src):
    """R3O registrar (ART-P07-0036) v6 -> v7: the live shallow-verify pins move
    to the S-031 terminal state, PLUS the load_mappings 12 -> 37 + summary
    update (its deliverable_findings reads the live MOD-006.json)."""
    src = _sub1(src, '\nSNAP_VER_NEW = "86"\n', '\nSNAP_VER_NEW = "87"\n',
                "r3o snap new def")
    src = _sub1(src,
                "\nFINAL_ROWS = 3938      # 3937 + 1 (the R3U self row; the erratum cascade rows re-pinned in place)",
                '\nFINAL_ROWS = 3939      # 3938 + 1 (the R3V self row; the B24 delivery rows re-pinned in place)',
                "r3o final rows def")
    src = _sub1(src,
                "\nSH_ROWS_FINAL = 111    # 110 + this round's session row",
                "\nSH_ROWS_FINAL = 112    # 111 + this round's session row",
                "r3o sh rows def")
    src = _sub1(src,
                'FP_R06_NEW = 53        # unchanged: zero function touch this round',
                'FP_R06_NEW = 78        # the B24 delivery: 53 + the 25 R06 rows',
                "r3o fp r06 def")
    # the load_mappings state coupling
    src = _sub1(src,
                '("MOD-006", MOD006_JSON, 12, None)):',
                '("MOD-006", MOD006_JSON, 37, None)):',
                "r3o load_mappings nmap")
    src = _sub1(src,
                'if s6 != {"total": 88, "implemented": 12, "placeholder": 0}:',
                'if s6 != {"total": 88, "implemented": 37, "placeholder": 0}:',
                "r3o load_mappings summary")
    src = _sub1(src,
                'sys.exit(f"FATAL: MOD-006 summary drift {s6!r} (expected total=88/implemented=12/placeholder=0)")',
                'sys.exit(f"FATAL: MOD-006 summary drift {s6!r} (expected total=88/implemented=37/placeholder=0)")',
                "r3o fatal msg")
    # run_verify pins
    src = _sub1(src,
                '            or ar[-1][0] != "ART-P07-0042":\n        sys.exit(f"VERIFY FAIL: registry not at the R3U terminal state "',
                '            or ar[-1][0] != "ART-P07-0043":\n        sys.exit(f"VERIFY FAIL: registry not at the R3V terminal state "',
                "r3o ar tail")
    src = _sub1(src,
                'if self_row is None or self_row[10] != "6" or self_row[12] != DIRRECT_R3U_SESSION',
                'if self_row is None or self_row[10] != "7" or self_row[12] != DIRRECT_R3V_SESSION',
                "r3o self pin ver")
    src = _sub1(src,
                'or not self_row[13].endswith(R3O_R3U_SUFFIX) \\',
                'or not self_row[13].endswith(R3O_V7_SUFFIX) \\',
                "r3o self pin suffix")
    src = _sub1(src,
                '        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v6 {DIRRECT_R3U_SESSION} "\n                 "reg==disk state (the R3U re-pin)")',
                '        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v7 {DIRRECT_R3V_SESSION} "\n                 "reg==disk state (the R3V re-pin)")',
                "r3o self pin msg")
    src = _sub1(src,
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP86_DESC:',
                'if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP87_DESC:',
                "r3o 036 desc pin")
    src = _sub1(src,
                'if ck.get("last_session_id") != DIRRECT_R3U_SESSION or not sh or not sh[-1]',
                'if ck.get("last_session_id") != DIRRECT_R3V_SESSION or not sh or not sh[-1]',
                "r3o ck ptr pin")
    src = _sub1(src,
                'or sh[-1][0] != DIRRECT_R3U_SESSION:',
                'or sh[-1][0] != DIRRECT_R3V_SESSION:',
                "r3o sh tail pin")
    src = _sub1(src,
                'if ck.get("next_session_plan") != R3U_CK_NEXT_PLAN:',
                'if ck.get("next_session_plan") != R3V_CK_NEXT_PLAN:',
                "r3o ck plan pin")
    src = _sub1(src,
                'if ck.get("last_completed_task_id") != "P07-B23":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id did not flip")',
                'if ck.get("last_completed_task_id") != "P07-B24":\n        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id did not flip "\n                 "to P07-B24")',
                "r3o ck completed pin")
    src = _sub1(src,
                '            or MF_R3T_PREFIX not in mf.get("notes", ""):',
                '            or MF_R3V_PREFIX not in mf.get("notes", ""):',
                "r3o mf pin")
    src = _sub1(src,
                'not _v2[0][15].endswith(R3U_VAL002_FOLLOW)',
                'not _v2[0][15].endswith(R3V_VAL002_FOLLOW)',
                "r3o vr endswith pin")
    src = _sub1(src,
                'bt[-1][0] != "P07-B23" or bt[-1][10] != "COMPLETED"',
                'bt[-1][0] != "P07-B24" or bt[-1][10] != "COMPLETED"',
                "r3o bt pin")
    src = _sub1(src,
                '    if len(bt) - 1 != 23 or not bt or len(bt) < 3 or not bt[-1] \\\n            or bt[-1][0] != "P07-B24" or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" \\\n            or bt[-2][0] != BATCH or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-022/023":',
                '    if len(bt) - 1 != 24 or not bt or len(bt) < 4 or not bt[-1] \\\n            or bt[-1][0] != "P07-B24" or bt[-1][10] != "COMPLETED" \\\n            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-031" \\\n            or bt[-2][0] != "P07-B23" or bt[-2][10] != "COMPLETED" \\\n            or bt[-2][9] != "1" or bt[-2][11] != "S-20261201-028/029" \\\n            or bt[-3][0] != BATCH or bt[-3][10] != "COMPLETED" \\\n            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-022/023":',
                "r3o bt rows pin")
    src = _sub1(src,
                '    if len(pt) - 1 != 109 \\\n            or not pt[-1] or len(pt) < 3 or pt[-1][0] != "P07-B23" \\\n            or pt[-1][6] != "COMPLETED" or pt[-1][13] == "" \\\n            or pt[-2][6] != "COMPLETED" or pt[-2][13] == "":',
                '    if len(pt) - 1 != 110 \\\n            or not pt[-1] or len(pt) < 4 or pt[-1][0] != "P07-B24" \\\n            or pt[-1][6] != "COMPLETED" or pt[-1][13] == "" \\\n            or pt[-2][6] != "COMPLETED" or pt[-2][13] == "" \\\n            or pt[-3][6] != "COMPLETED" or pt[-3][13] == "":',
                "r3o pt pin")
    src = _sub1(src,
                '_mtd.get("MOD-006", [""] * 14)[6] != "12"',
                '_mtd.get("MOD-006", [""] * 14)[6] != "37"',
                "r3o mt pin")
    src = _sub1(src,
                'if fp_row is None or fp_row[10] != "29" \\',
                'if fp_row is None or fp_row[10] != "30" \\',
                "r3o fp row pin")
    src = _sub1(src,
                '        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v28 "\n                 "reg==disk pin of function_progress.csv")',
                '        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v30 "\n                 "reg==disk pin of function_progress.csv (the B24 delivery)")',
                "r3o fp row msg")
    # the PASS message literals
    src = _sub1(src,
                'checkpoint pointer {DIRRECT_R3U_SESSION} == "',
                'checkpoint pointer {DIRRECT_R3V_SESSION} == "',
                "r3o msg ck phrase")
    src = _sub1(src,
                'f"last_completed_task_id=P07-B23 (the R3T delivery flip); B22+B23 COMPLETED rows; "',
                'f"last_completed_task_id=P07-B24 (the R3V delivery flip); B22+B23+B24 COMPLETED rows; "',
                "r3o msg completed phrase")
    # the new R3V constants block (appended after the R3U constants; nothing removed)
    src = _sub1(src,
                "MF_R3T_PREFIX = ' P07-B23 B23 batch-1 delivery (S-20261201-029'\n",
                "MF_R3T_PREFIX = ' P07-B23 B23 batch-1 delivery (S-20261201-029'\n\n"
                '# ---- R3V (the P07-B24 delivery) constants, added by the R3V round ----\n'
                'DIRRECT_R3V_SESSION = "S-20261201-031"\n'
                'R3V_VAL002_FOLLOW = \'；executed_at 跟随 v87 快照（P07-B24 交付登记）\'\n'
                f'SNAP87_DESC = {SNAP87_DESC!r}\n'
                f'R3V_CK_NEXT_PLAN = {R3V_CK_NEXT_PLAN!r}\n'
                'MF_R3V_PREFIX = " P07-B24 B24 delivery (S-20261201-031"\n'
                f'R3O_V7_SUFFIX = {R3O_V7_SUFFIX!r}\n',
                "r3o constants")
    src = _sub1(src,
                '          f"appended, reg==disk); the self row ART-P07-0036 (v6, reg==disk, the R3U re-pin); "',
                '          f"appended, reg==disk); the self row ART-P07-0036 (v7, reg==disk, the R3V re-pin); "',
                "r3o msg self phrase")
    src = _sub1(src,
                '          f"registry {FINAL_ROWS} rows tail \\"ART-P07-0042\\"; 036 v{SNAP_VER_NEW} "',
                '          f"registry {FINAL_ROWS} rows tail \\"ART-P07-0043\\"; 036 v{SNAP_VER_NEW} "',
                "r3o msg rows tail")
    src = _sub1(src,
                '          f"FP R06 {FP_R06_NEW} (the B23 delivery); VAL-P06-002 following "',
                '          f"FP R06 {FP_R06_NEW} (the B24 delivery); VAL-P06-002 following "',
                "r3o msg fp phrase")
    return src


def build_r3m_v5(src):
    """R3M registrar (ART-P07-0034) v4 -> v5: THE CROSS-CARRIER SELF-TEST
    STATE-COUPLING UPDATE (disclosed — R3M leaves the UNTOUCHED set this
    round; the R3T precedent). R3M's run_self_test calls build_fp_updates ->
    load_mappings which reads the LIVE MOD-006.json; after the R3V delivery
    writes 37 mappings + summary 37, R3M's 12-mapping self-test pins and its
    17-fid seen-set check break. This patch updates ONLY the load_mappings
    pins (nmap 12 -> 37, the summary 12 -> 37, the FATAL literal kept
    message-aligned) and the seen-set (17 -> 42). R3M's frozen-stale verify
    pins are NOT touched (they stay at the R3N-era state per the freeze
    decree; R3M's row is bumped for the source change)."""
    src = _sub1(src,
                '("MOD-006", MOD006_JSON, 12, None)):',
                '("MOD-006", MOD006_JSON, 37, None)):',
                "r3m load_mappings nmap")
    src = _sub1(src,
                'if s6 != {"total": 88, "implemented": 12, "placeholder": 0}:',
                'if s6 != {"total": 88, "implemented": 37, "placeholder": 0}:',
                "r3m load_mappings summary")
    src = _sub1(src,
                'sys.exit(f"FATAL: MOD-006 summary drift {s6!r} (expected total=88/implemented=12/placeholder=0)")',
                'sys.exit(f"FATAL: MOD-006 summary drift {s6!r} (expected total=88/implemented=37/placeholder=0)")',
                "r3m fatal msg")
    src = _sub1(src,
                'if len(seen) != 17:  # the B22 5 log + 3 intid + the B23 9 = 17 (the R3T state)',
                'if len(seen) != 42:  # the B22 5 log + 3 intid + the B23 9 + the B24 25 = 42 (the R3V state)',
                "r3m seen set")
    return src


BUILDERS = (
    (R3U_SCRIPT, build_r3u_v2, R3U_SELF_ART),
    (R3T_SCRIPT, build_r3t_v3, R3T_SELF_ART),
    (R3S_SCRIPT, build_r3s_v4, R3S_SELF_ART),
    (R3R_SCRIPT, build_r3r_v5, R3R_SELF_ART),
    (R3P_SCRIPT, build_r3p_v6, R3P_SELF_ART),
    (R3O_SCRIPT, build_r3o_v7, R3O_SELF_ART),
    (R3M_SCRIPT, build_r3m_v5, R3M_ART),
)

# the spent-needle markers the production precheck refuses on
CARRIER_SPENT_MARKERS = {
    R3U_SCRIPT: ("DIRRECT_R3V_SESSION",),
    R3T_SCRIPT: ("DIRRECT_R3V_SESSION",),
    R3S_SCRIPT: ("DIRRECT_R3V_SESSION",),
    R3R_SCRIPT: ("DIRRECT_R3V_SESSION",),
    R3P_SCRIPT: ("DIRRECT_R3V_SESSION", '(expected total=88/implemented=37/placeholder=0)'),
    R3O_SCRIPT: ("DIRRECT_R3V_SESSION", '(expected total=88/implemented=37/placeholder=0)'),
    R3M_SCRIPT: ('("MOD-006", MOD006_JSON, 37',
                 '(expected total=88/implemented=37/placeholder=0)'),
}

# (aid, path, new suffix, want_pre_v) — the routine-re-pin carrier rows
CARRIERS = (
    (R3U_SELF_ART, R3U_SCRIPT, R3U_V6_SUFFIX, "5"),
    (R3T_SELF_ART, R3T_SCRIPT, R3T_V7_SUFFIX, "6"),
    (R3S_SELF_ART, R3S_SCRIPT, R3S_V8_SUFFIX, "7"),
    (R3R_SELF_ART, R3R_SCRIPT, R3R_V9_SUFFIX, "8"),
    (R3P_SELF_ART, R3P_SCRIPT, R3P_V10_SUFFIX, "9"),
    (R3O_SELF_ART, R3O_SCRIPT, R3O_V11_SUFFIX, "10"),
)
# deliverable rows re-pinned in place this round (version +1, no new row);
# 0030/0032 (log.go/MOD-008.json) stay v1 zero-touch
IN_PLACE_ROWS = (
    ("ART-P07-0031", INTID_GO, D31_V4_SUFFIX),
    ("ART-P07-0033", MOD006_JSON, D33_V4_SUFFIX),
    ("ART-P07-0037", INTID_TEST_GO, D37_V4_SUFFIX),
)
# UNTOUCHED NOTE: ART-P07-0034 (R3M) LEAVES this set this round — the
# disclosed cross-carrier self-test state coupling (its run_self_test reads
# the live MOD-006.json through build_fp_updates -> load_mappings). R3N
# (ART-P07-0035) and earlier stay untouched.
UNTOUCHED_IDS = ("ART-P07-0017", "ART-P07-0018", "ART-P07-0019", "ART-P07-0020",
                 "ART-P07-0021", "ART-P07-0022", "ART-P07-0023", "ART-P07-0024",
                 "ART-P07-0025", "ART-P07-0026", "ART-P07-0027", "ART-P07-0028",
                 "ART-P07-0029", "ART-P07-0035")
FROZEN = (("ART-P07-0014", B21_SCRIPT),
          ("ART-P07-0015", "automation/scripts/p07_b21_r1_register.py"),
          ("ART-P07-0016", "automation/scripts/p07_b21_r2_register.py"))
# the deliverable/test rows re-pinned by earlier rounds — zero-touch here
STABLE_ROWS = (
    ("ART-P07-0030", LOG_GO, "1"),
    ("ART-P07-0032", MOD008_JSON, "1"),
)
# the 0031/0037 rows at their pre-R3V versions (reg!=disk is this round's
# whole job — the fork extended those files out-of-band; assert row
# version/path/suffix only)
PRE_DELIVERABLE_ROWS = (
    ("ART-P07-0031", INTID_GO, "3", D31_V3_TAIL),
    ("ART-P07-0037", INTID_TEST_GO, "3", D37_V3_TAIL),
)

SELF_TEST_SWEEP = (DIRRECT_SCRIPT, R3_SCRIPT, R4_SCRIPT, R1REG_SCRIPT,
                   R2REG_SCRIPT, R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT,
                   R3H_SCRIPT, R3I_SCRIPT, R3J_SCRIPT, R3K_SCRIPT, R3L_SCRIPT,
                   R3M_SCRIPT, R3N_SCRIPT, R3O_SCRIPT, R3P_SCRIPT, R3R_SCRIPT,
                   R3S_SCRIPT, R3T_SCRIPT, R3U_SCRIPT)


# ------------------------------- production ----------------------------------

def run_production(T):
    global B21, B21_DELIVERABLES
    B21 = _load_carrier(f"{ROOT}/{B21_SCRIPT}")
    B21_DELIVERABLES = B21.DELIVERABLES
    ar0 = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard (BEFORE all preconditions) ----
    # NOTE: the deliverable FILES are pre-written on disk by the
    # implementation fork — the guard keys on REGISTRY ROW existence
    # (the R3P-era lesson), never file existence.
    hits = []
    if any(a in byid for a in ART_IDS):
        hits.append("artifact_registry: " + "/".join(a for a in ART_IDS if a in byid))
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_R3V_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R3V paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R3V_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R3V paragraph already present")
    _vr0 = read_csv(f"{ROOT}/{VR}")
    assert_cols(_vr0, 16, "validation_results(pre)")
    _v2m = [r for r in _vr0[1:] if r and r[0] == VAL002]
    if len(_v2m) == 1 and R3V_VAL002_FOLLOW in _v2m[0][15]:
        hits.append(f"validation_results: {VAL002} v87 marker already present")
    _sh0 = read_csv(f"{ROOT}/{SH}")
    assert_cols(_sh0, 14, "session_history(pre)")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _r036_0 = byid.get(SNAP_ROW)
    if _r036_0 is not None and _r036_0[10] == SNAP_VER_NEW:
        hits.append(f"artifact_registry: {SNAP_ROW} already at v{SNAP_VER_NEW}")
    if any(r and r[10] == "4" and r[6] == INTID_GO for r in ar0[1:]):
        hits.append("artifact_registry: ART-P07-0031 already at v4 (the delivery spent)")
    _bt0g = read_csv(f"{ROOT}/{BT}")
    assert_cols(_bt0g, 16, "batch_tasks(guard)")
    if any(r and r[0] == NEW_BATCH for r in _bt0g[1:]):
        hits.append(f"batch_tasks: {NEW_BATCH} row already present")
    _pt0g = read_csv(f"{ROOT}/{PT}")
    assert_cols(_pt0g, 15, "project_tasks(guard)")
    if any(r and r[0] == NEW_BATCH for r in _pt0g[1:]):
        hits.append(f"project_tasks: {NEW_BATCH} row already present")
    for path, markers in CARRIER_SPENT_MARKERS.items():
        src = open(f"{ROOT}/{path}", encoding="utf-8").read()
        if any(m in src for m in markers):
            hits.append(f"{path}: already carries an R3V marker (target spent)")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions (the post-R3U state) ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != BATCH \
            or _ck0.get("current_module_id") != "MOD-006" \
            or _ck0.get("last_completed_task_id") != BATCH \
            or _ck0.get("last_checkpoint_time") != R3U_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R3U state")
    if _ck0.get("last_session_id") != \
            (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R3V "
                 f"base (checkpoint {_ck0.get('last_session_id')!r} vs tail "
                 f"{(_sh0[-1][0] if _sh0 and _sh0[-1] else None)!r})")
    if _ck0.get("next_session_plan") != R3U_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if CK_R3U_PREFIX not in _ck0.get("notes", "") \
            or CK_R3T_PREFIX not in _ck0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: checkpoint R3U/R3T history paragraphs missing")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if MF_R3U_PREFIX not in _mf0.get("notes", "") \
            or MF_R3T_PREFIX not in _mf0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: manifest R3U/R3T paragraphs missing")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail="
                 f"{(ar0[-1][0] if ar0 and ar0[-1] else None)!r}; expected "
                 f"{REG_ROWS_PRE} / {REG_TAIL_PREV})")
    _clash = sorted(set(ART_IDS) & set(byid))
    if _clash:
        sys.exit(f"PRECONDITION REFUSAL: ART-P07 id clash: {_clash}")
    # the seven carrier rows at their pre-R3V versions, reg==disk, session S-030
    for aid, path, _suffix, want_v in CARRIERS:
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[6] != path \
                or r[12] != R3U_SESSION \
                or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk pre-R3V state")
        if aid != R3U_SELF_ART \
                and not (r[13] or "").endswith(R3U_TAIL_SUFFIX):
            sys.exit(f"PRECONDITION REFUSAL: {aid} desc lacks the R3U-era "
                     "suffix tail")
    # the B24 deliverable FILES pre-written on disk (assert their shapes):
    itext = open(f"{ROOT}/{INTID_GO}", encoding="utf-8").read()
    if len(re.findall(r"^func [A-Z]", itext, re.M)) != 37 \
            or len(re.findall(r"^func ", itext, re.M)) != 37:
        sys.exit("PRECONDITION REFUSAL: intid.go does not carry exactly 37 "
                 "function declarations")
    for fid in B24_FIDS:
        hdr = next((line for line in itext.splitlines()
                    if "Reconstruction of " + fid in line), None)
        if hdr is None or "R-state: R06" not in hdr:
            sys.exit(f"PRECONDITION REFUSAL: intid.go {fid} Reconstruction "
                     "header missing or R-state wrong")
    if re.search(r", ok := \w+\.\(", itext):
        sys.exit("PRECONDITION REFUSAL: intid.go carries an unevidenced "
                 "comma-ok type assertion (the same-class sweep must stay clean)")
    ttext = open(f"{ROOT}/{INTID_TEST_GO}", encoding="utf-8").read()
    if "func TestPotVarString(" not in ttext:
        sys.exit("PRECONDITION REFUSAL: intid_test.go missing TestPotVarString")
    nt = homogeneous_table_entries(ttext)
    if nt != 30:
        sys.exit(f"PRECONDITION REFUSAL: intid_test.go table entries {nt} != 30")
    for sym in B23_TEST_FUNCS:
        if f"func {sym}(" not in ttext:
            sys.exit(f"PRECONDITION REFUSAL: intid_test.go missing {sym}")
    if "runtime.Error" not in ttext or "interface conversion" not in ttext:
        sys.exit("PRECONDITION REFUSAL: intid_test.go lost the wantPanic hardening")
    # the deliverable rows at their pre-R3V versions. NOTE: 0031/0037 were
    # pinned by R3U at the PRE-B24 bytes and the implementation fork then
    # extended those files out-of-band — the reg pin intentionally does NOT
    # match disk for them (this round's whole job is the re-pin), so the
    # precondition asserts the row version/path/suffix only. 0033 was NOT
    # touched by the fork, so its reg==disk pin must still hold.
    for aid, rel, want_v, want_tail in PRE_DELIVERABLE_ROWS:
        r = byid.get(aid)
        if r is None or r[10] != want_v or r[6] != rel \
                or not (r[13] or "").endswith(want_tail):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} pre-R3V "
                     "row state")
    r33 = byid.get("ART-P07-0033")
    m6b = open(f"{ROOT}/{MOD006_JSON}", "rb").read()
    if r33 is None or r33[10] != "3" or r33[6] != MOD006_JSON \
            or r33[9] != hashlib.sha256(m6b).hexdigest() \
            or r33[8] != str(len(m6b)):
        sys.exit("PRECONDITION REFUSAL: ART-P07-0033 not at the v3 reg==disk "
                 "pre-R3V state")
    # the untouched carriers (the R3N-era rows): versions/hashes must NOT move
    for aid in UNTOUCHED_IDS:
        r = byid.get(aid)
        if r is None:
            sys.exit(f"PRECONDITION REFUSAL: untouched carrier {aid} missing")
        r_pre = {x[0]: x for x in ar0[1:]}.get(aid)
        if r[10] != r_pre[10] or r[9] != r_pre[9] or r[8] != r_pre[8] \
                or r[13] != r_pre[13]:
            sys.exit(f"PRECONDITION REFUSAL: untouched carrier {aid} row drifted")
    # the FP row at the pre-R3V version, reg==disk
    _rfp = byid.get(FP_ROW_ART)
    if _rfp is None or _rfp[10] != FP_VER_PREV \
            or _rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or _rfp[9] != sha256(f"{ROOT}/{FP}"):
        sys.exit(f"PRECONDITION REFUSAL: {FP_ROW_ART} not at the v{FP_VER_PREV} pin")
    # the FROZEN face still byte-pinned
    for aid, path in FROZEN:
        r = byid.get(aid)
        blob = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[9] != hashlib.sha256(blob).hexdigest() \
                or r[8] != str(len(blob)):
            sys.exit(f"PRECONDITION REFUSAL: frozen {aid} does not pin the "
                     f"on-disk carrier (reg==disk): {path}")
    # 036 v86 + snapshot file
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != SNAP_VER_PREV \
            or not (_r036[13] or "").startswith("VAL-P06-002 验证记录（v86：") \
            or _r036[8] != str(os.path.getsize(f"{ROOT}/{SNAP}")) \
            or _r036[9] != sha256(f"{ROOT}/{SNAP}"):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v{SNAP_VER_PREV} pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE \
            or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] \
            or _r036[11] != R3U_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != R3U_ANCHOR \
            or not _v2m[0][15].endswith(R3U_VAL002_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the R3U tail state")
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
    _bt0 = _bt0g
    if len(_bt0) - 1 != BT_ROWS_PRE or not _bt0 or not _bt0[-1] \
            or _bt0[-1][0] != BATCH or _bt0[-1][10] != "COMPLETED" \
            or _bt0[-1][9] != "1" or _bt0[-1][11] != "S-20261201-028/029":
        sys.exit("PRECONDITION REFUSAL: batch_tasks not at the B23 closure state")
    if not _bt0[-1][15].endswith(R3U_ERRATUM_NOTE_TAIL):
        sys.exit("PRECONDITION REFUSAL: batch_tasks B23 row lacks the R3U "
                 "erratum note tail")
    _pt0 = _pt0g
    if len(_pt0) - 1 != PT_ROWS_PRE \
            or not _pt0[-1] or _pt0[-1][0] != BATCH \
            or _pt0[-1][6] != "COMPLETED" or _pt0[-1][13] != R3T_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: project_tasks not at the B23 closure state")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != R3U_SESSION:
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
    for mid, nrec in (("MOD-006", MT_M6_PRE), ("MOD-008", "5")):
        x = _mtd.get(mid)
        if x is None or x[6] != nrec or x[9] != "IN_PROGRESS":
            sys.exit(f"PRECONDITION REFUSAL: module_tasks {mid} not at the "
                     f"rec={nrec}/IN_PROGRESS post-R3U state")
    if "例外三 bool 缺省 true" not in _mtd["MOD-006"][13]:
        sys.exit("PRECONDITION REFUSAL: the module_tasks MOD-006 exception "
                 "note (例外三 bool 缺省 true) must stay untouched")
    # the bare validator: the pre-R3V state carries EXACTLY TWO expected
    # drift rows — 0031/0037 (the implementation fork extended those files
    # out-of-band after R3U pinned them; this round's whole job is the
    # re-pin). The drift set is asserted to be exactly those two rows (with
    # the expected registered values read live from the registry), everything
    # else clean.
    import tempfile as _tf
    with _tf.NamedTemporaryFile(suffix=".json", delete=False) as _vh:
        _vjson = _vh.name
    try:
        g = subprocess.run([sys.executable, "-I",
                            f"{ROOT}/automation/validators/p06_validate_registry.py",
                            "--json-out", _vjson, "--executed-at", T],
                           capture_output=True, text=True)
        # rc==1 is EXPECTED here: the two out-of-band deliverable rows drift
        # pre-re-pin (the validator exits 1 on any drift). Any other rc is a
        # refusal.
        if g.returncode not in (0, 1):
            sys.exit(f"PRECONDITION REFUSAL: pre-R3V bare validator rc="
                     f"{g.returncode}: {g.stdout[-400:]}")
        _vres = json.load(open(_vjson, encoding="utf-8"))
    finally:
        os.unlink(_vjson)
    _drift_ids = sorted(d["artifact_id"] for d in _vres.get("drift", []))
    if _drift_ids != ["ART-P07-0031", "ART-P07-0037"] \
            or _vres.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: pre-R3V bare validator drift set "
                 f"{_drift_ids!r} != the expected out-of-band pair "
                 f"['ART-P07-0031', 'ART-P07-0037'] (missing "
                 f"{_vres.get('missing')!r})")
    for d in _vres["drift"]:
        _want_reg = byid.get(d["artifact_id"])
        if _want_reg is None \
                or d["registered"]["sha256"] != _want_reg[9]:
            sys.exit(f"PRECONDITION REFUSAL: {d['artifact_id']} drift registered "
                     f"sha is not the live registry v3 pin")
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
    # dry-run the MOD-006 builder + build the tracking planes
    m6_src = open(f"{ROOT}/{MOD006_JSON}", encoding="utf-8").read()
    built_mod006 = build_mod006_v4(m6_src)
    _ck0b = json.loads(json.dumps(_ck0))
    new_ck = build_ck(_ck0b, T, _ck0.get("next_session_plan"))
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)
    new_bt = build_bt(_bt0, T)
    new_pt = build_pt(_pt0, T)
    new_fp = build_fp_updates(_fp0, T)
    new_mt = build_mt_updates(_mt0)
    # the MOD-006 byte round-trip guard (the builder's serializer must be exact)
    m6b = open(f"{ROOT}/{MOD006_JSON}", "rb").read()
    m6rt = json.dumps(json.loads(m6b.decode("utf-8")),
                      ensure_ascii=False, indent=2).encode() + b"\n"
    assert m6rt == m6b, "DRY-RUN FAIL: MOD-006.json does not byte-round-trip"
    # gofmt: the whole tree must stay clean (no .go writes this round)
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/app"],
                       capture_output=True, text=True)
    if r.returncode != 0 or r.stdout.strip():
        sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean: {r.stdout.strip()[:200]}")
    # §12 scan over the deliverables + this script + all new record texts
    scan_new_files("production")
    scan_new_record_texts(CK_R3V_NOTE.replace("{T}", T),
                          MF_R3V_NOTE.replace("{T}", T),
                          SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
                          SH_ROW_NOTES.replace("{T}", T),
                          SH_ROW_FIDS, SH_ROW_ARTS,
                          R3V_VAL002_FOLLOW, SNAP87_DESC,
                          R3V_CK_NEXT_PLAN, SELF_DESC,
                          R3U_V2_SUFFIX, R3T_V3_SUFFIX, R3S_V4_SUFFIX,
                          R3R_V5_SUFFIX, R3P_V6_SUFFIX, R3O_V7_SUFFIX,
                          R3M_V5_SUFFIX, D31_V4_SUFFIX, D33_V4_SUFFIX,
                          D37_V4_SUFFIX, MOD006_NOTE_APPEND, B24_FP_NOTE,
                          B24_BT_NOTE)
    for m in B24_MAPPINGS:
        scan_new_record_texts(json.dumps(m, ensure_ascii=False))
    scan_new_record_texts(built_mod006)

    # ================= Phase 1: read-only build =================
    final_rows = len(ar0) - 1 + 1
    assert final_rows == FINAL_ROWS, final_rows

    # ============ Transaction: everything inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    _plane = [REG, SNAP, VR, SH, CK, MF, BT, PT, FP, MT,
              R3_SCRIPT, R4_SCRIPT, DIRRECT_SCRIPT, R1REG_SCRIPT, R2REG_SCRIPT,
              R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT, R3H_SCRIPT, R3I_SCRIPT,
              R3J_SCRIPT, R3K_SCRIPT, R3L_SCRIPT, R3M_SCRIPT, R3N_SCRIPT,
              R3O_SCRIPT, R3P_SCRIPT, R3R_SCRIPT, R3S_SCRIPT, R3T_SCRIPT,
              R3U_SCRIPT,
              B21_SCRIPT,
              "automation/scripts/p07_b21_r1_register.py",
              "automation/scripts/p07_b21_r2_register.py",
              "AGENTS.md",
              IT, EVREG, INTID_GO, INTID_TEST_GO, MOD006_JSON] \
        + list(B21_DELIVERABLES) + list(B22_DELIVERABLES)
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in _plane])
    try:
        # ---- Phase 2a: the MOD-006.json + carrier byte upgrades ----
        p06_txn.atomic_write(f"{ROOT}/{MOD006_JSON}",
                             built_mod006.encode("utf-8"))
        for path, _builder, _aid in BUILDERS:
            p06_txn.atomic_write(f"{ROOT}/{path}", built[path].encode("utf-8"))

        # ---- Phase 2b: tracking files (VR/CK/MF/SH/BT/PT/FP/MT) ----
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

        # ---- Phase 2c: registry (deliverable + carrier bumps + self row) + snapshot ----
        new_ar = [row[:] for row in ar0]
        for aid, rel, suffix in IN_PLACE_ROWS:
            blob_new = open(f"{ROOT}/{rel}", "rb").read().decode("utf-8")
            new_ar = bump_in_place_row(new_ar, aid, rel, T, blob_new, suffix, "3")
        for aid, path, suffix, want_v in CARRIERS:
            blob_new = built[path]
            new_ar = bump_in_place_row(new_ar, aid, path, T, blob_new,
                                       suffix, want_v, tag="R3V-carrier")
        # the FP file bytes changed -> re-pin ART-P02-002 v29 -> v30
        new_ar = bump_fp_row(new_ar, T)
        new_ar.append(build_script_row(T))
        assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)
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
        r[13] = SNAP87_DESC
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
        for aid, rel in (("ART-P07-0030", LOG_GO),
                         ("ART-P07-0031", INTID_GO),
                         ("ART-P07-0032", MOD008_JSON),
                         ("ART-P07-0033", MOD006_JSON),
                         ("ART-P07-0037", INTID_TEST_GO)):
            if _b[aid][9] != sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: {aid} pin does not match the on-disk bytes")
        if _b["ART-P07-0030"][10] != "1" or _b["ART-P07-0032"][10] != "1":
            sys.exit("FATAL: the zero-touch deliverable rows moved (0030/0032)")
        if _b[FP_ROW_ART][10] != FP_VER_NEW:
            sys.exit(f"FATAL: the FP row not at v{FP_VER_NEW}")

        # zero-touch integrity (IT/EVREG, the frozen bytes, the B22 sources
        # untouched this round — log.go/MOD-008.json, the R3N carrier
        # source, AGENTS.md, the B21 deliverables, intid.go/intid_test.go
        # (pre-written, assert-only))
        _zt_files = [f"{ROOT}/{x}" for x in
                     (IT, EVREG, LOG_GO, MOD008_JSON, INTID_GO, INTID_TEST_GO,
                      B21_SCRIPT,
                      "automation/scripts/p07_b21_r1_register.py",
                      "automation/scripts/p07_b21_r2_register.py",
                      R3N_SCRIPT, "AGENTS.md")
                     + tuple(B21_DELIVERABLES)]
        for x in _zt_files:
            if x in states and open(x, "rb").read() != states[x]:
                sys.exit(f"FATAL: ZERO-TOUCH file modified: {x}")
        # the UNTOUCHED carrier sources stay pinned by their registry rows
        _ar_by = {x[0]: x for x in _arf[1:]}
        for aid in UNTOUCHED_IDS:
            rel = _ar_by[aid][6]
            if _ar_by[aid][9] != sha256(f"{ROOT}/{rel}") \
                    or _ar_by[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: untouched carrier {aid} drifted (reg!=disk)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        # 验证链死规则 v2 + 深度开关（AGENTS §12.1）：shallow（默认）包络门禁
        # 不向下 spawn 前驱 --verify；full 才递归复跑（2 元组 R3U+R3T）。
        # --self-test 门禁保留全量 21 载体（不受深度开关控制）。
        if not VERIFY_SHALLOW:
            for path, marker in ((R3U_SCRIPT, "R3U VERIFY PASS"),
                                 (R3T_SCRIPT, "R3T VERIFY PASS")):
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
        for path in SELF_TEST_SWEEP:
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
    print(f"OK P07-B24 delivery written with anchor {T}")
    print(f"  the 25 functions R01 -> R06_IMPLEMENTED (intid.go 37 functions = "
          f"B22 3 + B23 9 + B24 25; the string-descriptor family complete at "
          f"36 = 11 + 25; 37/88 reconciled three-way: the MOD-006 mapping "
          f"summary implemented=37 == module_tasks rec 37 == the source "
          f"function count 37); MOD-006.json updated in-transaction "
          f"(12 -> 37 mappings + summary + the note continuation, 0033 v4); "
          f"intid_test.go 8 tests (+TestPotVarString, the 30-entry table, "
          f"0037 v4); the FP 25 rows flipped (R06 53 -> 78, ART-P02-002 v29 "
          f"-> v30); the B24 batch opened AND closed in one round (BT/PT gain "
          f"COMPLETED rows, actual=1, session {SESSION}; the checkpoint "
          f"last_completed_task_id FLIPPED to P07-B24 and current_batch_id "
          f"MOVED to P07-B24); the seven carrier sources re-pinned (0042 v2 / "
          f"0041 v3 / 0040 v4 / 0039 v5 / 0038 v6 / 0036 v7 / 0034 v5 — the "
          f"R3M state-coupling update disclosed; every VERIFY FAIL assertion "
          f"+ PASS literal audited, incl. the ck-flip/current-move/BT-PT/FP/"
          f"MT pins and the r3t/r3p/r3o load_mappings 37 updates); the self "
          f"row ART-P07-0043 (registry {FINAL_ROWS} rows tail {SELF_ART}, v1, "
          f"reg==disk); 036 snapshot v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS "
          f"0 drift, gate-validated); VAL-P06-002 follows v{SNAP_VER_NEW}; "
          f"checkpoint last_session_id={SESSION} (== the session_history "
          f"tail), current_batch_id=P07-B24, last_completed_task_id=P07-B24; "
          f"R3N and earlier carriers byte-untouched (0034 updated per the "
          f"disclosed coupling); the depth-switch semantics unchanged per "
          f"AGENTS sec.12.1 (shallow: this gate spawns nothing below; full: "
          f"the R3U+R3T 2-tuple; full below the repaired boundary still "
          f"descends into the frozen-stale R3N chain — disclosed, NOT a "
          f"full-chain PASS); gofmt -l zero output; the tests are NOT claimed "
          f"to have run (compile R07/P09, go build BLOCKED — go.sum + "
          f"DEP-082); final gates INSIDE the envelope: "
          f"{'the bare validator only (shallow)' if VERIFY_SHALLOW else 'the R3U+R3T 2-tuple --verify (full)'}"
          f" + twenty-one --self-test PASS + the bare validator 0 drift")


def bump_fp_row(rows, T):
    """Re-pin the FP row (ART-P02-002) in place: the FP file bytes change this
    round (the 25-row R06 flip)."""
    out = [r[:] for r in rows]
    idx = [i for i, rr in enumerate(out[1:], 1) if rr and rr[0] == FP_ROW_ART]
    if len(idx) != 1:
        sys.exit(f"FATAL: {FP_ROW_ART} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[10] != FP_VER_PREV:
        sys.exit(f"PRE-WRITE REFUSAL: {FP_ROW_ART} version {r[10]!r} != {FP_VER_PREV!r}")
    r[8] = str(os.path.getsize(f"{ROOT}/{FP}"))
    r[9] = sha256(f"{ROOT}/{FP}")
    r[10] = FP_VER_NEW
    r[11] = T
    r[12] = SESSION
    return out


def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != "ART-P07-0047":
        sys.exit(f"VERIFY FAIL: registry not at the R3Z terminal state (the R3Z re-pin target) "
                 f"(rows={len(ar) - 1}, tail="
                 f"{(ar[-1][0] if ar and ar[-1] else None)!r}; expected "
                 f"{FINAL_ROWS} / \"ART-P07-0047\")")
    self_row = byid.get(SELF_ART)
    blob = open(os.path.abspath(__file__), "rb").read()
    if self_row is None or self_row[10] != "5" or self_row[12] != DIRRECT_R3Z_SESSION \
            or self_row[6] != SCRIPT_REL \
            or not self_row[13].endswith(R3V_V5_SUFFIX) \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v5 {DIRRECT_R3Z_SESSION} "
                 "reg==disk state (the R3Z re-pin)")
    # the seven re-pinned carrier rows at their R3V versions, reg==disk
    for aid, path, sfx, want_pre_v in CARRIERS:
        want_v = str(int(want_pre_v) + 1)  # the bump's post version
        r = byid.get(aid)
        b = open(f"{ROOT}/{path}", "rb").read()
        if r is None or r[10] != want_v or r[12] != DIRRECT_R3Z_SESSION \
                or r[6] != path \
                or not r[13].endswith(sfx) \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {DIRRECT_R3Z_SESSION} "
                     "reg==disk state (the R3Z re-pin)")
    # the R3M row at v6 (the R3X disclosed load_mappings coupling;
    # its frozen-stale verify pins stay per the freeze decree)
    r34 = byid.get(R3M_ART)
    b34 = open(f"{ROOT}/{R3M_SCRIPT}", "rb").read()
    if r34 is None or r34[10] != "6" or r34[12] != DIRRECT_R3X_SESSION \
            or r34[6] != R3M_SCRIPT \
            or not r34[13].endswith(R3M_R3X_SUFFIX) \
            or r34[9] != hashlib.sha256(b34).hexdigest() \
            or r34[8] != str(len(b34)):
        sys.exit(f"VERIFY FAIL: {R3M_ART} not at the v6 {DIRRECT_R3X_SESSION} "
                 "reg==disk state (the R3M coupling pin)")
    # the re-pinned sources carry the R3Z constants
    for path in (R3U_SCRIPT, R3T_SCRIPT, R3S_SCRIPT, R3R_SCRIPT, R3P_SCRIPT,
                 R3O_SCRIPT):
        if "DIRRECT_R3Z_SESSION" not in open(f"{ROOT}/{path}",
                                             encoding="utf-8").read():
            sys.exit(f"VERIFY FAIL: {path} does not carry the R3Z constants")
    # the load_mappings erratum lands exactly once per live reader
    for path in (R3P_SCRIPT, R3O_SCRIPT, R3M_SCRIPT):
        src = open(f"{ROOT}/{path}", encoding="utf-8").read()
        if src.count('("MOD-006", MOD006_JSON, 46') != 1 \
                or '("MOD-006", MOD006_JSON, 37' in src:
            sys.exit(f"VERIFY FAIL: {path} load_mappings not at the 46 state")    # the frozen r3n keeps its self-consistent 3/3 FATAL message
    if open(f"{ROOT}/{R3N_SCRIPT}", encoding="utf-8").read().count(
            "implemented=3/placeholder=0") != 1:
        sys.exit("VERIFY FAIL: the frozen r3n 3/3 FATAL message moved "
                 "(frozen face violated)")
    # the deliverable rows at v5, reg==disk (the B25 delivery)
    for aid, rel in (("ART-P07-0031", INTID_GO), ("ART-P07-0033", MOD006_JSON)):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != "5" or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v5 reg==disk state")
    # the 0037 test row at v5, reg==disk (the B25 delivery)
    r37 = byid.get("ART-P07-0037")
    tb = open(f"{ROOT}/{INTID_TEST_GO}", "rb").read()
    if r37 is None or r37[10] != "5" or r37[6] != INTID_TEST_GO \
            or not (r37[13] or "").endswith(D37_V5_SUFFIX) \
            or r37[9] != hashlib.sha256(tb).hexdigest() \
            or r37[8] != str(len(tb)):
        sys.exit(f"VERIFY FAIL: ART-P07-0037 not at the v5 reg==disk state")
    # the delivered plane (37 functions)
    findings = deliverable_findings(reg_byid=byid)
    if findings:
        sys.exit("VERIFY FAIL: deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in findings[:20]))
    # the untouched carriers: their registry rows stay at the R3N-era state
    for aid in UNTOUCHED_IDS:
        r = byid.get(aid)
        if r is None:
            sys.exit(f"VERIFY FAIL: untouched carrier {aid} missing")
        b = open(f"{ROOT}/{r[6]}", "rb").read()
        if r[9] != hashlib.sha256(b).hexdigest() or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: untouched carrier {aid} drifted (reg!=disk)")
    # log.go / MOD-008.json zero-touch pins
    for aid, rel, want_v in STABLE_ROWS:
        r = byid.get(aid)
        if r is None or r[6] != rel:
            sys.exit(f"VERIFY FAIL: {aid} row missing or path drifted")
        if r[10] != want_v or r[8] != str(os.path.getsize(f"{ROOT}/{rel}")) \
                or r[9] != sha256(f"{ROOT}/{rel}"):
            sys.exit(f"VERIFY FAIL: {aid} moved (zero-touch violated)")
    # the FROZEN face still byte-pinned
    for aid, path in FROZEN:
        b = open(f"{ROOT}/{path}", "rb").read()
        r = byid.get(aid)
        if r is None or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: frozen {aid} drifted (reg!=disk)")
    # the 44 report rows at v2 with the erratum suffixes, reg==disk (zero-touch)
    for fid, aids in (("d17720", ("ART-P06-2000", "ART-P06-2001")),
                      ("d177e0", ("ART-P06-2005", "ART-P06-2006")),
                      ("d178a0", ("ART-P06-2010", "ART-P06-2011")),
                      ("d17960", ("ART-P06-2015", "ART-P06-2016")),
                      ("d17a20", ("ART-P06-2020", "ART-P06-2021")),
                      ("d17ae0", ("ART-P06-2025", "ART-P06-2026")),
                      ("d17ba0", ("ART-P06-2030", "ART-P06-2031")),
                      ("d17c60", ("ART-P06-2035", "ART-P06-2036")),
                      ("d17d20", ("ART-P06-2040", "ART-P06-2041")),
                      ("d17de0", ("ART-P06-2045", "ART-P06-2046")),
                      ("d17ec0", ("ART-P06-2050", "ART-P06-2051")),
                      ("d17f80", ("ART-P06-2055", "ART-P06-2056")),
                      ("d18040", ("ART-P06-2060", "ART-P06-2061")),
                      ("d18100", ("ART-P06-2065", "ART-P06-2066")),
                      ("d181c0", ("ART-P06-2070", "ART-P06-2071")),
                      ("d18280", ("ART-P06-2075", "ART-P06-2076")),
                      ("d18340", ("ART-P06-2080", "ART-P06-2081")),
                      ("d18420", ("ART-P06-2085", "ART-P06-2086")),
                      ("d184e0", ("ART-P06-2090", "ART-P06-2091")),
                      ("d185a0", ("ART-P06-2095", "ART-P06-2096")),
                      ("d18660", ("ART-P06-2100", "ART-P06-2101")),
                      ("d18720", ("ART-P06-2105", "ART-P06-2106"))):
        for aid in aids:
            r = byid.get(aid)
            b = open(f"{ROOT}/{r[6]}", "rb").read() if r else b""
            if r is None or r[10] != "2" or r[9] != hashlib.sha256(b).hexdigest() \
                    or r[8] != str(len(b)):
                sys.exit(f"VERIFY FAIL: {aid} not at the v2 reg==disk state")
    scan_new_files("VERIFY")
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != SNAP_VER_NEW or r36[13] != SNAP91_DESC:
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
    if ck.get("last_session_id") != DIRRECT_R3Z_SESSION or not sh or not sh[-1] \
            or sh[-1][0] != DIRRECT_R3Z_SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R3Z_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("last_completed_task_id") != "P07-B25":
        sys.exit("VERIFY FAIL: checkpoint last_completed_task_id must stay "
                 "P07-B25 (the R3X delivery flip, kept by the R3Y/R3Z reworks)")
    if ck.get("current_batch_id") != "P07-B25" \
            or ck.get("current_module_id") != "MOD-006":
        sys.exit("VERIFY FAIL: checkpoint batch/module pointers did not move "
                 "to P07-B25/MOD-006")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    if CK_R3Z_PREFIX not in ck.get("notes", "") \
            or CK_R3Y_PREFIX not in ck.get("notes", "") \
            or CK_R3X_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    s31 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s31) != 1 or s31[0][4] != TASK \
            or s31[0][3] != "P07" or s31[0][1] != "2026-12-03" \
            or s31[0][8] != "25":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    s30 = [x for x in sh[1:] if x and x[0] == R3U_SESSION]
    if len(s30) != 1 or s30[0][4] != "P07-B23":
        sys.exit(f"VERIFY FAIL: the {R3U_SESSION} session row missing/drifted")
    s32 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3W_SESSION]
    if len(s32) != 1 or s32[0][4] != TASK \
            or s32[0][3] != "P07" or s32[0][1] != "2026-12-03" \
            or s32[0][8] != "0":
        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3W_SESSION} session row missing/drifted")
    s33 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3X_SESSION]
    if len(s33) != 1 or s33[0][4] != "P07-B25" \
            or s33[0][3] != "P07" or s33[0][1] != "2026-12-04" \
            or s33[0][8] != "9":
        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3X_SESSION} session row missing/drifted")
    s34 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3Y_SESSION]
    if len(s34) != 1 or s34[0][4] != "P07-B25" \
            or s34[0][3] != "P07" or s34[0][1] != "2026-12-04" \
            or s34[0][8] != "0":
        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Y_SESSION} session row missing/drifted")
    s35 = [x for x in sh[1:] if x and x[0] == DIRRECT_R3Z_SESSION]
    if len(s35) != 1 or s35[0][4] != "P07-B25" \
            or s35[0][3] != "P07" or s35[0][1] != "2026-12-04" \
            or s35[0][8] != "0":
        sys.exit(f"VERIFY FAIL: the {DIRRECT_R3Z_SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_OK \
            or MF_R3Z_PREFIX not in mf.get("notes", "") \
            or MF_R3X_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/R3Y paragraph drifted")
    vr = read_csv(f"{ROOT}/{VR}")
    _v2 = [x for x in vr[1:] if x and x[0] == VAL002]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(R3Z_VAL002_FOLLOW) \
            or R3Y_VAL002_FOLLOW not in _v2[0][15]:
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v91 follow state")
    it = read_csv(f"{ROOT}/{IT}")
    assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P07-001" \
            or it[-1][8] != "OPEN" or it[-1][14] != it[-1][15]:
        sys.exit("VERIFY FAIL: issue_tracker drifted")
    ev = read_csv(f"{ROOT}/{EVREG}")
    assert_cols(ev, 13, "evidence_registry(verify)")
    if len(ev) - 1 != EVREG_ROWS_PRE or not ev or not ev[-1] \
            or ev[-1][0] != EV_TAIL_PREV:
        sys.exit("VERIFY FAIL: evidence_registry drifted")
    bt = read_csv(f"{ROOT}/{BT}")
    assert_cols(bt, 16, "batch_tasks(verify)")
    if len(bt) - 1 != 25 or not bt or len(bt) < 5 or not bt[-1] \
            or bt[-1][0] != "P07-B25" or bt[-1][10] != "COMPLETED" \
            or bt[-1][9] != "1" or bt[-1][11] != "S-20261201-032/033" \
            or bt[-2][0] != "P07-B24" or bt[-2][10] != "COMPLETED" \
            or bt[-2][9] != "1" or bt[-2][11] != SESSION \
            or bt[-3][0] != BATCH or bt[-3][10] != "COMPLETED" \
            or bt[-3][9] != "1" or bt[-3][11] != "S-20261201-028/029":
        sys.exit("VERIFY FAIL: batch_tasks not at the B23+B24+B25 COMPLETED state")
    pt = read_csv(f"{ROOT}/{PT}")
    assert_cols(pt, 15, "project_tasks(verify)")
    if len(pt) - 1 != 111 \
            or not pt[-1] or len(pt) < 5 or pt[-1][0] != "P07-B25" \
            or pt[-1][6] != "COMPLETED" or pt[-1][13] != R3X_ANCHOR \
            or pt[-2][0] != "P07-B24" or pt[-2][6] != "COMPLETED" \
            or pt[-2][13] != R3V_ANCHOR \
            or pt[-3][0] != BATCH or pt[-3][6] != "COMPLETED" \
            or pt[-3][13] == "":
        sys.exit("VERIFY FAIL: project_tasks not at the B23+B24+B25 COMPLETED state")
    fp = read_csv(f"{ROOT}/{FP}")
    assert_cols(fp, 15, "function_progress(verify)")
    n06 = sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED")
    if n06 != FP_R06_NEW:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != {FP_R06_NEW}")
    _fd = {x[0]: x for x in fp[1:]}
    for fid in B24_FIDS:
        r = _fd.get(fid)
        if r is None or r[2] != "R06_IMPLEMENTED" \
                or r[10] != SESSION \
                or "ART-P07-0031;ART-P07-0033" not in (r[13] or ""):
            sys.exit(f"VERIFY FAIL: the {fid} FP row not at the R06 delivered state")
    _d20 = _fd.get("FUNC-0xd17720")
    if _d20 is None or "P07-B22-R4" not in _d20[14] \
            or _d20[2] != "R06_IMPLEMENTED":
        sys.exit("VERIFY FAIL: the d17720 FP row erratum/state drifted")
    _d220 = _fd.get("FUNC-0xd1a220")
    if _d220 is None or _d220[2] != "R06_IMPLEMENTED" \
            or _d220[10] != R3T_SESSION:
        sys.exit("VERIFY FAIL: the IsFlagInnerBool FP row drifted (zero-touch)")
    fp_row = byid.get(FP_ROW_ART)
    if fp_row is None or fp_row[10] != FP_VER_NEW \
            or fp_row[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or fp_row[9] != sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v{FP_VER_NEW} "
                 "reg==disk pin of function_progress.csv")
    mt = read_csv(f"{ROOT}/{MT}")
    assert_cols(mt, 14, "module_tasks(verify)")
    _mtd = {x[0]: x for x in mt[1:]}
    if _mtd.get("MOD-006", [""] * 14)[6] != MT_M6_NEW \
            or _mtd.get("MOD-008", [""] * 14)[6] != "5":
        sys.exit("VERIFY FAIL: module_tasks MOD-006/008 recon counts drifted")
    if "例外三 bool 缺省 true" not in _mtd["MOD-006"][13]:
        sys.exit("VERIFY FAIL: the module_tasks MOD-006 exception note moved "
                 "(the correct 例外三 bool 缺省 true statement must stay)")
    # 验证链死规则 v2 + 深度开关（AGENTS §12.1）：shallow（默认）不向下 spawn，
    # 终态由上方 reg==disk SHA256 断言链钉住；full 才复跑前驱列表（R3U+R3T）。
    # full 继续下探仍触及冻结陈旧的 R3N 链（既定披露）。
    if not VERIFY_SHALLOW:
        for path, marker in ((R3U_SCRIPT, "R3U VERIFY PASS"),
                             (R3T_SCRIPT, "R3T VERIFY PASS")):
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
    print(f"R3W VERIFY PASS: the B24 re-review PASSED, the B25 batch "
          f"delivered by R3X, and the B25 external-review rework delivered "
          f"by R3Y (3 report analysis.md v2 + the metadata follow-pins; the "
          f"review exemplar FUNC-0xd1a520 measured correct — the exemplar "
          f"itself was wrong, recorded as-is) — intid.go 46 functions (B22 3 + B23 9 + B24 25 "
          f"+ B25 9, 46/88 reconciled three-way: the MOD-006 mapping "
          f"summary implemented=46 == module_tasks rec 46 == the source "
          f"function count 46); MOD-006.json updated by R3T (3 -> 12) "
          f"then by R3V (12 -> 37) then by R3X (37 -> 46 mappings, 0033 v5); "
          f"intid_test.go 9 tests (0037 v5); the FP 9 B25 rows folded in "
          f"(R06 87 total, ART-P02-002 v31); the B23+B24+B25 batches closed "
          f"(BT/PT COMPLETED actual=1, the ck flipped to P07-B23 by R3T then "
          f"to P07-B24 by R3V, kept by R3W and flipped to P07-B25 by R3X); "
          f"the nine live rows re-pinned by R3Y (0045 v2 / 0044 v3 / "
          f"0043 v4 / 0042 v5 / 0041 v6 / 0040 v7 / 0039 v8 / 0038 v9 / "
          f"0036 v11 — the R3Z cascade; 0034 audited zero-touch at v6; "
          f"every VERIFY FAIL assertion + PASS literal audited); the self "
          f"row ART-P07-0043 (v5, the R3Z re-pin, reg==disk); registry "
          f"{FINAL_ROWS} rows tail \"ART-P07-0047\"; 036 "
          f"v{SNAP_VER_NEW} ({FINAL_ROWS} rows PASS 0 drift); checkpoint "
          f"pointer {DIRRECT_R3Z_SESSION} == the session_history tail "
          f"({SH_ROWS_FINAL} rows); R3N and earlier carriers byte-untouched "
          f"(0034 at v6 per the disclosed coupling); the depth-switch "
          f"semantics unchanged (shallow: this verify spawns nothing below; "
          f"full: the R3U+R3T 2-tuple; full below the repaired boundary "
          f"still descends into the frozen-stale R3N chain — disclosed, NOT "
          f"a full-chain PASS); gofmt -l zero output; the tests NOT claimed "
          f"to have run (compile R07/P09, go build BLOCKED — go.sum + "
          f"DEP-082, recorded not claimed); bare validator 0 drift against "
          f"{ROOT}")


def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R3V records; every
    run leaves all files byte-unchanged."""
    def _snapshot():
        files = [REG, SNAP, VR, SH, CK, MF, BT, PT, FP, MT, INTID_TEST_GO,
                 INTID_GO, MOD006_JSON] + \
            [R3_SCRIPT, R4_SCRIPT, DIRRECT_SCRIPT, R1REG_SCRIPT, R2REG_SCRIPT,
             R3REG_SCRIPT, R3F_SCRIPT, R3G_SCRIPT, R3H_SCRIPT, R3I_SCRIPT,
             R3J_SCRIPT, R3K_SCRIPT, R3L_SCRIPT, B21_SCRIPT, R3M_SCRIPT,
             R3N_SCRIPT, R3O_SCRIPT, R3P_SCRIPT, R3R_SCRIPT, R3S_SCRIPT,
             R3T_SCRIPT, R3U_SCRIPT] + B21_DELIVERABLES + DELIVERABLES
        return {x: open(f"{ROOT}/{x}", "rb").read() for x in files}

    def _check(pre, label):
        for x, b in pre.items():
            assert open(f"{ROOT}/{x}", "rb").read() == b, \
                f"REFUSAL DRILL FAIL: {label} modified {x}"

    pre = _snapshot()
    # (a) a pre-registered self row
    rows = read_csv(f"{ROOT}/{REG}")
    blob = open(os.path.abspath(__file__), "rb").read()
    rows.append([SELF_ART, TASK, NEW_BATCH, "", "", "REGISTRATION_SCRIPT",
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
    # (b) a pre-present R3V checkpoint paragraph
    ck = json.load(open(f"{ROOT}/{CK}"))
    ck["notes"] += CK_R3V_NOTE.replace("{T}", T)
    open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
        json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-b FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{CK}", pre[CK])
    _check(pre, "b")
    # (c) a pre-present R3V manifest paragraph
    mf = json.load(open(f"{ROOT}/{MF}"))
    mf["notes"] += MF_R3V_NOTE.replace("{T}", T)
    open(f"{ROOT}/{MF}", "w", encoding="utf-8").write(
        json.dumps(mf, ensure_ascii=False, indent=2) + "\n")
    r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "ONE-SHOT GUARD" in r.stderr, \
        f"REFUSAL-c FAIL: {r.stderr[-300:]}"
    p06_txn.atomic_write(f"{ROOT}/{MF}", pre[MF])
    _check(pre, "c")
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R3V "
          "checkpoint paragraph / pre-present R3V manifest paragraph -> "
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
    # ck/mf byte-round-trip format guards
    for p in (MF, CK):
        b = open(f"{ROOT}/{p}", "rb").read()
        obj = json.loads(b.decode("utf-8"))
        rt = json.dumps(obj, ensure_ascii=False, indent=2).encode() + b"\n"
        assert rt == b, f"SELF-TEST FAIL: {p} does not byte-round-trip"
    # the BT/PT/FP/MT byte round-trip guards (they are rewritten by rows_to_bytes)
    for p in (BT, PT, FP, MT):
        b = open(f"{ROOT}/{p}", "rb").read()
        rows = read_csv(f"{ROOT}/{p}")
        assert p06_txn.rows_to_bytes(rows) == b, \
            f"SELF-TEST FAIL: {p} does not byte-round-trip"
    # the MOD-006 round-trip guard (the builder's serializer must be exact)
    m6b = open(f"{ROOT}/{MOD006_JSON}", "rb").read()
    m6rt = json.dumps(json.loads(m6b.decode("utf-8")),
                      ensure_ascii=False, indent=2).encode() + b"\n"
    assert m6rt == m6b, "SELF-TEST FAIL: MOD-006.json does not byte-round-trip"
    # the MOD-006 builder on a synthetic mapping (append + spent refusal)
    _m6 = {"module_id": "MOD-006", "summary": {"total": 88, "implemented": 12,
                                               "placeholder": 0},
           "partial_delivery_note": "orig",
           "mappings": [{"function_id": f, "notes": "x"} for f in
                        MOD006_BASE_FIDS + B23_FIDS]}
    _m6s = build_mod006_v4(json.dumps(_m6, ensure_ascii=False, indent=2) + "\n")
    _m6j = json.loads(_m6s)
    assert len(_m6j["mappings"]) == 37
    assert _m6j["summary"] == {"total": 88, "implemented": 37, "placeholder": 0}
    assert MOD006_NOTE_APPEND in _m6j["partial_delivery_note"]
    assert all(m["function_id"] in B24_FIDS for m in _m6j["mappings"][12:])
    try:
        build_mod006_v4(_m6s)
        sys.exit("SELF-TEST FAIL: the spent mod006 accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    # builders on synthetic rows
    _t = "2026-12-01T00:00:00Z"
    _vr = [["h"] * 16, [VAL002] + ["x"] * 13 +
           [R3U_ANCHOR, "tail" + R3U_VAL002_FOLLOW]]
    _vr2 = build_vr(_vr, _t)
    assert _vr2[1][14] == _t and _vr2[1][15].endswith(R3V_VAL002_FOLLOW)
    try:
        build_vr(_vr2, _t)
        sys.exit("SELF-TEST FAIL: duplicate VR marker accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _sh2 = build_sh([["h"] * 14,
                     [R3U_SESSION] + ["y"] * 13], _t)
    assert len(_sh2) == 3 and len(_sh2[2]) == 14 \
        and _sh2[2][0] == SESSION and _sh2[2][4] == TASK \
        and _sh2[2][8] == "25" \
        and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, _t)
        sys.exit("SELF-TEST FAIL: duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _ck = {"notes": "前文" + CK_R3U_PREFIX, "last_session_id": R3U_SESSION,
           "last_completed_task_id": BATCH, "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": BATCH,
           "current_module_id": "MOD-006",
           "last_checkpoint_time": R3U_ANCHOR,
           "next_session_plan": R3U_CK_NEXT_PLAN}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), _t, R3U_CK_NEXT_PLAN)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["last_completed_task_id"] == NEW_BATCH  # the delivery FLIP
    assert _ck2["current_batch_id"] == NEW_BATCH  # the delivery MOVE
    assert _ck2["current_module_id"] == "MOD-006"
    assert _ck2["next_session_plan"] == R3V_CK_NEXT_PLAN
    assert _ck2["notes"].startswith("前文") and CK_R3V_PREFIX in _ck2["notes"] \
        and CK_R3U_PREFIX in _ck2["notes"]
    _bad = json.loads(json.dumps(_ck))
    _bad["last_completed_task_id"] = "P07-B22"
    try:
        build_ck(_bad, _t, R3U_CK_NEXT_PLAN)
        sys.exit("SELF-TEST FAIL: the drifted completed ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e) \
                and "PRECONDITION REFUSAL" not in str(e):
            raise
    _bad2 = json.loads(json.dumps(_ck))
    _bad2["current_batch_id"] = "P07-B25"
    try:
        build_ck(_bad2, _t, R3U_CK_NEXT_PLAN)
        sys.exit("SELF-TEST FAIL: the drifted current-batch ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e) \
                and "PRECONDITION REFUSAL" not in str(e):
            raise
    # the mf builder
    _mf = {"status": MF_STATUS_OK, "notes": "lead text" + MF_R3U_PREFIX,
           "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), _t)
    assert _mf2["status"] == MF_STATUS_OK and _mf2["binary_id"] == BINARY_ID
    assert _mf2["notes"].endswith(MF_R3V_NOTE.replace("{T}", _t))
    try:
        build_mf(_mf2, _t)
        sys.exit("SELF-TEST FAIL: duplicate R3V paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the BT/PT add-builders on synthetic tails (terminal-state rows)
    _btt = [["h"] * 16,
            [BATCH, "MOD-006", "n", "s", "f", "9", "c", "d",
             "1", "1", "COMPLETED", "S-20261201-028/029", "i", "o",
             "a", B24_BT_NOTE]]
    _bt2 = build_bt(_btt, _t)
    assert len(_bt2) == 3 and len(_bt2[2]) == 16 \
        and _bt2[2][0] == NEW_BATCH and _bt2[2][10] == "COMPLETED" \
        and _bt2[2][9] == "1" and _bt2[2][11] == SESSION \
        and _bt2[2][15] == B24_BT_NOTE
    try:
        build_bt(_bt2, _t)
        sys.exit("SELF-TEST FAIL: duplicate BT batch row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _btt_bad = [["h"] * 16,
                [BATCH, "MOD-006", "n", "s", "f", "9", "c", "d",
                 "1", "", "IN_PROGRESS", "S-X", "i", "o", "a", "n"]]
    try:
        build_bt(_btt_bad, _t)
        sys.exit("SELF-TEST FAIL: the IN_PROGRESS BT tail accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _ptt = [["h"] * 15,
            [BATCH, "P07", "n", "d", "P07-B22", "", "COMPLETED", "AI",
             BATCH, "i", "o", "a", "x", R3T_ANCHOR, "n"]]
    _pt2 = build_pt(_ptt, _t)
    assert len(_pt2) == 3 and len(_pt2[2]) == 15 \
        and _pt2[2][0] == NEW_BATCH and _pt2[2][6] == "COMPLETED" \
        and _pt2[2][13] == _t
    try:
        build_pt(_pt2, _t)
        sys.exit("SELF-TEST FAIL: duplicate PT batch row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the FP/MT builders on synthetic rows
    _fph = ["function_id", "analysis_status", "reconstruction_status",
            "s4", "s5", "s6", "s7", "s8", "s9", "s10", "last_session_id",
            "last_updated", "blocker", "artifact_ids", "notes"]
    _fp = [_fph] + [[fid, "F06_SEMANTIC_ANALYZED", "R01_SOURCE_IDENTIFIED"]
                    + ["x"] * 7 + ["S-OLD", "T-OLD", "", "ART-P06-0000",
                                   "P06 历史注记"] for fid in B24_FIDS]
    _fp2 = build_fp_updates(json.loads(json.dumps(_fp)), _t)
    assert all(r[2] == "R06_IMPLEMENTED" and r[10] == SESSION
               and "ART-P07-0031;ART-P07-0033" in r[13]
               and B24_FP_NOTE in r[14] for r in _fp2[1:])
    assert all(r[1] == "F06_SEMANTIC_ANALYZED" for r in _fp2[1:])  # dual-track
    _badfp = json.loads(json.dumps(_fp))
    _badfp[1][2] = "R06_IMPLEMENTED"
    try:
        build_fp_updates(_badfp, _t)
        sys.exit("SELF-TEST FAIL: the spent FP row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _mth = ["module_id", "b", "c", "d", "e", "f", "reconstructed_function_count",
            "h", "i", "status", "k", "l", "m", "notes"]
    _mt = [_mth,
           ["MOD-006"] + ["x"] * 5 + [MT_M6_PRE, "h", "i", "IN_PROGRESS",
                                      "k", "l", "m", "旧注记；例外三 bool 缺省 true"],
           ["MOD-008"] + ["x"] * 5 + ["5", "h", "i", "IN_PROGRESS",
                                      "k", "l", "m", "旧注记"]]
    _mt2 = build_mt_updates(json.loads(json.dumps(_mt)))
    assert _mt2[1][6] == MT_M6_NEW and MOD006_NOTE_APPEND in _mt2[1][13]
    assert _mt2[2][6] == "5"
    try:
        build_mt_updates(json.loads(json.dumps(_mt2)))
        sys.exit("SELF-TEST FAIL: the spent MT accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the in-place bump on synthetic rows (version/pin guards)
    _blob = "new bytes"
    _row = ["ART-X", TASK, NEW_BATCH, "", "", "X", "rel/path", "TXT",
            str(len(_blob) - 1), "0" * 64, "1", "2026-12-01T00:00:00Z",
            "S-OLD", "old desc", "VERIFIED", ""]
    _rows2 = bump_in_place_row([["h"] * 16, _row], "ART-X", "rel/path", _t,
                               _blob, "SFX", "1")
    assert _rows2[1][10] == "2" and _rows2[1][13].endswith("SFX") \
        and _rows2[1][12] == SESSION
    try:
        bump_in_place_row([["h"] * 16, _rows2[1]], "ART-X", "rel/path", _t,
                          _blob, "SFX", "1")
        sys.exit("SELF-TEST FAIL: the spent bump row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    try:
        bump_in_place_row([["h"] * 16, _row], "ART-X", "other/path", _t,
                          _blob, "SFX", "1")
        sys.exit("SELF-TEST FAIL: the path-drifted bump accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert CRED_RE.search("Bearer " + _synth_cred)
    assert cred_shape_hits("digest " + "a1" * 32) == []
    assert cred_shape_hits("lowercaseconcatenatedruntimeidentifier") == []
    print("SELF-TEST PASS: assert_cols negative+positive; the seven carrier "
          "patchers are deterministic transforms refusing their spent "
          "outputs with PATCHER REFUSAL and passing the AST undefined-name "
          "check; the AST name checker itself flags an undefined name and "
          "passes a sound snippet; CK/MF/BT/PT/FP/MT/MOD-006 byte-round-trip; "
          "the VR/SH/CK/MF/BT/PT/FP/MT/MOD-006 builders apply the "
          "markers/rows and refuse duplicates/spent/wrong-state inputs "
          "(incl. the delivery FLIP+MOVE ck shape, the FP dual-track "
          "untouch, the MOD-008 keep); the in-place bump version/path "
          "guards; §12 boundary positives/negatives")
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
        args = [a for a in args if a != "--root"]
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
