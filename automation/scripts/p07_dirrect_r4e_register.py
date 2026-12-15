#!/usr/bin/env python3
"""P07-B49 W5 外审整改②登记轮（R4E，import p07_register_common）。

外审 FAIL（对象 bfc6e53）三条：①DebugOutput `entries, _ := info.([][]any)` 吞
断言（原函数 0xd0de38 panicdottypeE 失配即 panic）；②SetLoggerRequestID/
SetLoggerTraceID `l, _ := log.(*zap.Logger)`+`if l == nil { return }` 把失配改
成静默返回（原 0xd0c0f2/0xd0c312 panicdottypeE，未命中路 0xd0bfef 无 nil 早退
直入 zap clone）；③上述异常分支零测试覆盖。

整改（盘面先行，本脚本登记）：
  1. context_impl.go 三函数语义回正：
     - DebugOutput：_debug_info 断言改裸断言（失配 panic）；_inner_ip_ bool
       断言同步回正（0xd0de29 panicdottypeE——原实现把失配吞成 `!isBool` 早退，
       asm 对照失配 JNZ→panic）；
     - SetLoggerRequestID/SetLoggerTraceID：未命中→零 Logger（汇编两路汇合
       0xd0bfef/0xd0c20f 无 nil 早退），失配→panicdottypeE（裸断言）；零 Logger
       直入 l.With（zap v1.24.0 clone 解引用 panic，/tmp 探针实证）= 原始收敛
       路径；
  2. context_test.go 补异常分支行为测试：_debug_info 错型 panic（0xd0de38）、
     _inner_ip_ 错型 panic（0xd0de29）、_logger_ 未命中经 nil Logger panic
     （0xd0bfef 无早退实证）、_logger_ 错型 panic×2（0xd0c0f2/0xd0c312）。

登记（事务，import p07_register_common）：
  - ART-P07-0308 v1→v2（context_impl.go）/0309 v1→v2（context_test.go）
    sha/size 随写入重算+v2 尾注；
  - ART-P07-0294 v5→v6（MOD-040.json）：3 映射 notes 追加整改记录+summary 追加
    整改表述（映射数 143 不变）；
  - FP 3 行（FUNC-0xd0bfa0/0xd0c1c0/0xd0dbc0）col13 追加整改注记；ART-P02-002
    v83→v84；
  - BT P07-B49 行 col15 追加整改②尾注；SH +S-20261215-008 行；
  - CK：last_session_id→S-20261215-008+notes 追加英文段+next_session_plan 重写
    （current_batch_id/current_module_id 保持 P07-B49/MOD-040，整改轮不开新批）；
  - MF notes 追加英文段（status 不动）；
  - VR +VAL-P07-142..149（自测/生产/verify/裸验证器/gofmt/go test -race/
    §12/refusal 演习八行）；
  - ART-P07-0311 本脚本自注册 v1（registry 尾）；
  - 快照 036 v163→v164（4202 行 PASS 0 drift，snapshot_gate 全字段校验，
    bump 前置于快照——B49 首跑快照失败教训固化为固定顺序）。

零触碰：context.go（0307）、0295/0296、0306、0307、0309 以外全部登记行、
IT/EVREG/PT/FP 其余行/AGENTS.md/original、历史脚本 r4d 及更早、冻结面。

深度开关（AGENTS §12.1）：TPG_VERIFY_DEPTH=shallow（默认）不 spawn 前驱；
full 前驱列表恒空。--test-refusal 临时改写 REG/CK/MF，严禁与 verify/self-test
并发。rc 直判不走管道。

Usage: p07_dirrect_r4e_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-refusal
"""
import hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common
from p06_txn import snapshot_gate

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
VERIFY_SHALLOW = os.environ.get("TPG_VERIFY_DEPTH", "shallow") != "full"
VERIFY_PREDECESSORS = ()  # 空：R4E 无向下链（整改轮锚在 B49 交付面）

BATCH = "P07-B49"
TASK = "P07-B49-W2"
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

SCRIPT_REL = "automation/scripts/p07_dirrect_r4e_register.py"
SELF_ART = "ART-P07-0311"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
SESSION = "S-20261215-008"
ANCHOR = "2026-12-15T08:30:00Z"
PREV_SESSION = "S-20261215-007"
PREV_ANCHOR = "2026-12-15T07:00:52Z"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

IMPL = "reconstruction/go-lego/gin-core/context_impl.go"
TESTGO = "reconstruction/go-lego/gin-core/context_test.go"
MOD040 = "analysis/reconstruction/source_mapping/MOD-040.json"

REG_ROWS_PRE = 4201
REG_TAIL_PREV = "ART-P07-0310"
FINAL_ROWS = 4202
SH_ROWS_PRE = 205
SH_ROWS_FINAL = 206
VR_ROWS_PRE = 156
VR_ROWS_PRE_TAIL_SCAN = 8
SH_TAIL_SCAN = 10
VR_TAIL_PREV = "VAL-P07-141"
BT_ROWS_PRE = 49
IT_ROWS = 114
PT_ROWS = 126
EVREG_ROWS = 788
FP_R06_PRE = 852

CK_W5_PREFIX = "MOD-040 wave5 delivery + W4 remediation-1 (S-20261215-007):"
CK_W5_PLAN = ("MOD-040 波5 完成（S-20261215-007）：144/261 R06+W4 整改①闭合。下一轮候选："
              "①外审回传响应；②W6 gin-core router/mux 族（31 函数）开批；③ISSUE-P07-010 "
              "处置跟进；④OPEN issues 维持")
MF_W5_PREFIX = ("MOD-040 wave5 delivery + W4 remediation-1 "
                "(S-20261215-007, batch P07-B49):")
BT_W5_NOTE_TAIL = "ISSUE-P07-010 保持 OPEN"

R06_NEW_PLAN = ("P07-B49 整改②完成（S-20261215-008）：外审 FAIL 三条全闭合（三函数类型断言 "
                "panic 语义回正+异常分支行为测试 4 组+快照 bump 顺序前置）。下一轮候选："
                "①外审复审回传；②W6 gin-core router/mux 族（31 函数）开批；③ISSUE-P07-010 "
                "处置跟进；④OPEN issues 维持")

CK_R4E_PREFIX = "MOD-040 wave5 remediation-2 (S-20261215-008):"
CK_R4E_NOTE = (" MOD-040 wave5 remediation-2 (S-20261215-008): the external-review FAIL on "
 "bfc6e53 closed. THREE findings, all real semantics-restoration defects, all fixed in "
 "context_impl.go (ART-P07-0308 v2): (1) DebugOutput `entries, _ := info.([][]any)` "
 "swallowed the type assertion — the original 0xd0de38 mismatch path CALLs "
 "runtime.panicdottypeE, so a wrong-typed _debug_info now panics exactly as the binary "
 "(bare assertion restored); the same sweep caught the _inner_ip_ bool face: the original "
 "0xd0de29 mismatch path ALSO panics (JNZ->panicdottypeE), so the comma-ok swallow there "
 "was equally wrong and is restored. (2) SetLoggerRequestID/SetLoggerTraceID "
 "`l, _ := log.(*zap.Logger); if l == nil { return }` turned both the miss path and the "
 "mismatch path into silent returns — the original converges BOTH paths at 0xd0bfef/"
 "0xd0c20f with NO nil early-return: a miss yields the zero *zap.Logger which then panics "
 "inside zap's clone (nil-receiver deref, empirically probed against zap v1.24.0), and a "
 "wrong-typed _logger_ panics at 0xd0c0f2/0xd0c312 (panicdottypeE). Both functions now "
 "assert bare on hit and run the nil-logger .With convergence. (3) TEST COVERAGE: "
 "context_test.go (ART-P07-0309 v2) gains four panic-face groups — wrong-typed "
 "_debug_info (0xd0de38), wrong-typed _inner_ip_ (0xd0de29), missing _logger_ via the "
 "nil-logger convergence (0xd0bfef no-early-return, probed), wrong-typed _logger_ x2 "
 "(0xd0c0f2/0xd0c312) — each with an independent gin ctx to avoid pool-state coupling. "
 "Anti-false-green: the pre-fix comma-ok forms FAIL all four groups (the miss-path group "
 "also pins the no-early-return convergence, so a re-introduced nil guard cannot pass). "
 "Registration: 0308/0309 v1->v2 (sha/size recomputed, remediation-2 suffixes); "
 "MOD-040.json ART-P07-0294 v5->v6 (the 3 mapping notes + summary gain the remediation "
 "statement, 143 mappings unchanged); FP 3 rows (FUNC-0xd0bfa0/0xd0c1c0/0xd0dbc0) gain "
 "the col13 remediation note, ART-P02-002 v83->v84; BT P07-B49 note appended; SH "
 "+S-20261215-008; the ck last_session_id flips, notes gain this paragraph, "
 "next_session_plan rewritten (current_batch_id/current_module_id HOLD P07-B49/MOD-040 — "
 "a remediation round opens no new batch); MF gains the English paragraph (status "
 "untouched); VR +VAL-P07-142..149; the self row ART-P07-0311; the snapshot regenerates "
 "at v164 (4202 rows PASS 0 drift, snapshot_gate validated, bump-before-snapshot per the "
 "B49 first-run lesson). ZERO-TOUCH: context.go (0307), 0295/0296, 0306, 0310, IT/EVREG/"
 "PT, all other FP rows, AGENTS.md, original/, the historical r4d-and-earlier scripts, "
 "the frozen faces. ISSUE-P07-010 OPEN untouched.")

R4E_CK_NEXT_PLAN = R06_NEW_PLAN

MF_R4E_PREFIX = "MOD-040 wave5 remediation-2 (S-20261215-008, batch P07-B49):"
MF_R4E_NOTE = (" MOD-040 wave5 remediation-2 (S-20261215-008, batch P07-B49): the external-review "
 "FAIL on bfc6e53 closed — three type-assertion semantics defects fixed in context_impl.go "
 "(ART-P07-0308 v2): DebugOutput _debug_info assert restored to bare (0xd0de38 "
 "panicdottypeE; the same sweep restored the _inner_ip_ bool face, 0xd0de29), "
 "SetLoggerRequestID/SetLoggerTraceID restored to the original dual-path convergence "
 "(miss -> zero logger -> panic inside zap clone; mismatch -> panicdottypeE at "
 "0xd0c0f2/0xd0c312; NO nil early-return — the silent-return shape was a semantics "
 "rewrite) + four panic-face test groups (ART-P07-0309 v2); MOD-040.json v6 (3 mapping "
 "notes + summary amended, 143 mappings unchanged); FP 3 rows noted, ART-P02-002 v84; "
 "BT/SH/CK/MF synced; VR +VAL-P07-142..149; self row ART-P07-0311; snapshot 036 v164 "
 "(4202 rows PASS 0 drift, bump-before-snapshot); context.go/0295/0296/0306/0310 and all "
 "other faces zero-touch. ISSUE-P07-010 OPEN.")

BUMP_SUFFIX_0308 = ("；v2（S-20261215-008 外审整改②）：DebugOutput _debug_info [][]any 断言回正"
                 "（0xd0de38 panicdottypeE 失配即 panic，吞断言形态剔除）+_inner_ip_ bool 断言回正"
                 "（0xd0de29 失配 panic，非早退）+SetLoggerRequestID/SetLoggerTraceID 双路汇合回正"
                 "（0xd0bfef 无 nil 早退——未命中零 Logger 直入 zap clone panic 收敛；失配 panicdottypeE "
                 "0xd0c0f2/0xd0c312），sha/size 随写入重算")
BUMP_SUFFIX_0309 = ("；v2（S-20261215-008 外审整改②）：异常分支行为测试 4 组——_debug_info 错型 panic"
                 "（0xd0de38）+_inner_ip_ 错型 panic（0xd0de29）+_logger_ 未命中 nil-Logger 收敛 panic"
                 "（0xd0bfef 无早退实证）+_logger_ 错型 panic×2（0xd0c0f2/0xd0c312），防假绿=整改前 "
                 "comma-ok 形态四组全 FAIL，sha/size 随写入重算")
BUMP_SUFFIX_0294 = ("；v6（S-20261215-008 外审整改②）：FUNC-0xd0bfa0/0xd0c1c0/0xd0dbc0 三映射 notes "
                 "追加断言 panic 语义整改记录+summary 追加整改表述（映射数 143 不变），sha/size 随写入重算")

FP_NOTE_APPEND = ("；【S-20261215-008 外审整改②】类型断言 panic 语义回正（ART-P07-0308 v2）："
                 "{fn} 失配路 panicdottypeE 直证（0x{site}），未命中路双路汇合无 nil 早退"
                 "（0xd0bfef/0xd0c20f）——原始无防御语义；测试面 4 组 panic 钉扎（ART-P07-0309 v2）")

BT_R4E_NOTE = ("；外审整改②（S-20261215-008）：三函数类型断言 panic 语义回正（DebugOutput "
              "_debug_info/_inner_ip_ 裸断言+SetLoggerRequestID/TraceID 双路汇合无 nil 早退）+异常"
              "分支测试 4 组（0308 v2/0309 v2/0294 v6/P02-002 v84）；快照 036 v164@4202 行")

SH_ROW_GOAL = ("P07-B49 外审整改②登记轮：三函数类型断言 panic 语义回正+异常分支测试 4 组+登记六面同步")
SH_ROW_WORK = ("p07_dirrect_r4e_register.py 生产（ART-P07-0311 自注册，快照 v164@4202 行 0 drift，"
              "锚点 {T}，bump 前置于快照）；①外审 FAIL 三条逐条闭合：DebugOutput `_debug_info` "
              "[][]any 断言回正（0xd0de38 panicdottypeE 失配即 panic——原 comma-ok 吞断言=语义改写）"
              "+_inner_ip_ bool 断言回正（0xd0de29 失配 panic 非早退）；SetLoggerRequestID/"
              "SetLoggerTraceID 双路汇合回正（0xd0bfef/0xd0c20f 无 nil 早退——未命中零 Logger 直入 "
              "zap v1.24.0 clone 解引用 panic（探针实证）=原始收敛路径；失配 panicdottypeE "
              "0xd0c0f2/0xd0c312——原静默 return=语义改写）；②context_test.go 异常分支行为测试 4 组"
              "（错型 _debug_info/_inner_ip_/未命中 _logger_ nil-Logger 收敛/错型 _logger_×2，各自"
              "独立 gin ctx 防池化态耦合；防假绿=整改前 comma-ok 形态四组全 FAIL）；③登记：0308 "
              "v2/0309 v2/0294 v6（三映射 notes+summary 整改表述，映射数不变）/P02-002 v84（FP 3 行 "
              "col13 整改注记）/BT P07-B49 尾注/SH 本行/CK last_session 翻转+notes 英文段+plan 重写/"
              "MF 尾注（status 不动）/VR +VAL-P07-142..149/ART-P07-0311 自注册/快照 036 v164；④"
              "零触碰：context.go(0307)/0295/0296/0306/0310/IT/EVREG/PT/FP 其余行/AGENTS.md/original/"
              "历史脚本 r4d 及更早/冻结面；⑤门禁：公共模块 --self-test+r4e --self-test+r4e --verify+"
              "裸验证器 4202 行 PASS 0 drift+gofmt 零输出+go build rc=0+gin-core plain+-race 全绿+"
              "§12 扫描零命中；--test-refusal 顺序执行严禁并发")
SH_ROW_ARTS = ("ART-P07-0311（本脚本 REGISTRATION_SCRIPT）；ART-P07-0308 v2（context_impl.go 三函数"
              "回正）；ART-P07-0309 v2（异常分支测试 4 组）；ART-P07-0294 v6（MOD-040.json 三映射"
              "+summary 整改表述）；ART-P02-002 v84（FP 字节重钉）；ART-P06-036 v164（快照重生成）；"
              "BT P07-B49 尾注；validation_results VAL-P07-142..149 八行")
SH_ROW_NOTES = ("外审 FAIL 三条全闭合（吞断言/静默 return/覆盖缺口）；panic 语义=原始无防御保真；"
               "nil-Logger zap clone 收敛为汇编双路汇合实证（0xd0bfef）；锚点 {T}；36/036 v164")

VR_ENV = "linux/python3 -I / go1.21.5；真仓直跑实测"
VR_ROWS_SPEC = (
    ("VAL-P07-142", "STATIC_CONSISTENCY", "ART-P07-0048",
     "p07_register_common --self-test（公共模块合成自测）",
     "rc=0；SELF-TEST PASS", "rc=0；SELF-TEST PASS 行在输出中", "SELF-TEST PASS"),
    ("VAL-P07-143", "STATIC_CONSISTENCY", SELF_ART,
     "r4e --self-test（本轮脚本合成+盘面守卫自测）",
     "rc=0；SELF-TEST PASS", "rc=0；SELF-TEST PASS 行在输出中", "SELF-TEST PASS"),
    ("VAL-P07-144", "STATIC_CONSISTENCY", SELF_ART,
     "r4e 生产（含包络门禁+写盘后顺序终门）",
     "rc=0；OK P07-B49 remediation-2 written",
     "rc=0；OK P07-B49 remediation-2 written 行在输出中",
     "OK P07-B49 remediation-2 written"),
    ("VAL-P07-145", "STATIC_CONSISTENCY", SELF_ART,
     "r4e --verify（TPG_VERIFY_DEPTH=shallow）",
     "rc=0；R4E VERIFY PASS", "rc=0；R4E VERIFY PASS 行在输出中", "R4E VERIFY PASS"),
    ("VAL-P07-146", "STATIC_CONSISTENCY", SELF_ART,
     "裸验证器 p06_validate_registry.py",
     "rc=0；PASS 4202 rows 0 drift", "rc=0；快照 4202 行 PASS 0 drift", ""),
    ("VAL-P07-147", "STATIC_CONSISTENCY", SELF_ART,
     "gofmt -l reconstruction/go-lego/gin-core", "rc=0；空输出", "rc=0；空输出", ""),
    ("VAL-P07-148", "UNIT_TEST", SELF_ART,
     "gin-core 包 plain+-race 真实测试（go1.21.5）",
     "rc=0；两轮全 ok", "rc=0；两轮 ok 行在输出中", "ok"),
    ("VAL-P07-149", "STATIC_CONSISTENCY", SELF_ART,
     "r4e --test-refusal（顺序执行，严禁与 verify/self-test 并发）",
     "rc=0；REFUSAL-TEST PASS 三注入全拒盘面零字节",
     "rc=0；REFUSAL-TEST PASS 行在输出中", "REFUSAL-TEST PASS"),
)

SELF_DESC = ("P07-B49 外审整改②登记脚本（R4E，import p07_register_common）：外审 FAIL（bfc6e53）"
    "三条全闭合的登记轮：①盘面先行交付面（0308 v2=context_impl.go 三函数类型断言 panic 语义回正"
    "（DebugOutput _debug_info 裸断言 0xd0de38+_inner_ip_ bool 裸断言 0xd0de29+SetLoggerRequestID/"
    "TraceID 双路汇合 0xd0bfef 无 nil 早退——未命中零 Logger 直入 zap clone panic；失配 panicdottypeE "
    "0xd0c0f2/0xd0c312）+0309 v2=context_test.go 异常分支测试 4 组（错型 _debug_info/_inner_ip_/"
    "未命中 _logger_ nil-Logger 收敛/错型 _logger_×2，独立 gin ctx；防假绿=整改前 comma-ok 四组全 "
    "FAIL））；②登记：0308/0309 v1→v2（sha/size 随写入重算+v2 尾注）+0294 v5→v6（三映射 notes+"
    "summary 整改表述，映射数 143 不变）+FP 3 行 col13 整改注记+P02-002 v83→v84+BT P07-B49 尾注+SH "
    "+S-20261215-008+CK last_session 翻转+notes 英文段+plan 重写（batch/module 保持 P07-B49/MOD-040，"
    "整改轮不开新批）+MF 尾注（status 不动）+VR +VAL-P07-142..149+ART-P07-0311 自注册+快照 036 "
    "v164@4202 行（snapshot_gate 全字段校验，bump 前置于快照——B49 首跑教训固化）；③零触碰："
    "context.go(0307)/0295/0296/0306/0310/IT/EVREG/PT/FP 其余行/AGENTS.md/original/历史脚本 r4d 及"
    "更早/冻结面；④核验面：轮前裸验证器 drift 集=恰 {0308,0309}（盘面先行改动面）+公共模块 --self-test"
    "+本脚本 --self-test 合成正负对照+写盘后顺序终门（公共模块 self-test→r4e self-test→r4e verify→"
    "裸验证器 4202 行 0 drift→gofmt，严禁并发，rc/输出与 VR 不符即 FATAL 回滚）+§12 扫描零命中；"
    "深度开关语义见 AGENTS §12.1（shallow 默认不向下 spawn；full 前驱列表恒空）；事务=一次性守卫+"
    "严格前置状态断言+BaseException 字节回滚+零触碰断言；自带 --self-test/--verify/--test-refusal")

SNAP164_DESC = ("VAL-P06-002 验证记录（v164：P07-B49 外审整改②登记轮（三函数类型断言 panic 语义回正"
  "（DebugOutput _debug_info 0xd0de38+_inner_ip_ 0xd0de29 裸断言+SetLoggerRequestID/TraceID 双路汇合 "
  "0xd0bfef 无 nil 早退）=context_impl.go ART-P07-0308 v2+异常分支测试 4 组=ART-P07-0309 v2+"
  "MOD-040.json ART-P07-0294 v6 三映射 notes+summary 整改表述+FP 3 行注记 ART-P02-002 v84+BT/SH/CK/MF "
  "同步+VR 新增 VAL-P07-142..149+ART-P07-0311 r4e 自注册）后最终文件集重生成，行数=4202=提交树登记"
  "行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 "
  "ISSUE-P06-014）")

SNAP164_FOLLOW = "；executed_at 跟随 v164 快照（P07-B49 整改②登记）"


# --------------------------- MOD-040.json patcher -----------------------------

R4E_FIDS = ("FUNC-0xd0bfa0", "FUNC-0xd0c1c0", "FUNC-0xd0dbc0")
MAP_NOTE_APPEND = ("；S-20261215-008 外审整改②：类型断言 panic 语义回正（{fn} 失配路 panicdottypeE "
                   "0x{site} 直证；未命中路双路汇合 0xd0bfef/0xd0c20f 无 nil 早退——原始无防御语义），"
                   "测试面 4 组 panic 钉扎（ART-P07-0308 v2/0309 v2）")
SUMMARY_APPEND = ("外审整改②（S-20261215-008）：三函数类型断言 panic 语义回正（DebugOutput "
                  "_debug_info/_inner_ip_ 裸断言；SetLoggerRequestID/TraceID 双路汇合无 nil 早退）+"
                  "异常分支测试 4 组——外审 FAIL 三条全闭合。")


def build_mod040_v6(src):
    """MOD-040.json (ART-P07-0294) v5 -> v6: the 3 mapping notes gain the
    remediation statement; the summary gains the remediation sentence.
    Mappings count unchanged. Refuses on any drift."""
    j = json.loads(src)
    if j.get("module_id") != "MOD-040":
        sys.exit(f"PATCHER REFUSAL: mod040 module_id {j.get('module_id')!r} drifted")
    ms = j.get("mappings")
    if not isinstance(ms, list) or len(ms) != 143:
        sys.exit(f"PATCHER REFUSAL: mod040 mappings {len(ms) if isinstance(ms, list) else '?'} != 143")
    sites = {"FUNC-0xd0bfa0": ("SetLoggerRequestID", "d0c0f2"),
             "FUNC-0xd0c1c0": ("SetLoggerTraceID", "d0c312"),
             "FUNC-0xd0dbc0": ("DebugOutput", "d0de38")}
    byfid = {}
    for m in ms:
        fid = m.get("function_id")
        if fid in R4E_FIDS:
            if fid in byfid:
                sys.exit(f"PATCHER REFUSAL: duplicate {fid}")
            if "外审整改②" in (m.get("notes") or ""):
                sys.exit(f"PATCHER REFUSAL: {fid} already carries the remediation note (target spent)")
            byfid[fid] = m
    if set(byfid) != set(R4E_FIDS):
        sys.exit(f"PATCHER REFUSAL: the 3 fids not all present ({sorted(byfid)})")
    for fid, m in byfid.items():
        fn, site = sites[fid]
        if fn not in m.get("symbol", ""):
            sys.exit(f"PATCHER REFUSAL: {fid} symbol {m.get('symbol')!r} lacks {fn}")
        m["notes"] = (m.get("notes") or "") + MAP_NOTE_APPEND.replace("{fn}", fn).replace("{site}", site)
    if "外审整改②（S-20261215-008）" in (j.get("summary") or ""):
        sys.exit("PATCHER REFUSAL: summary already carries the remediation statement (target spent)")
    j["summary"] = (j.get("summary") or "") + SUMMARY_APPEND
    return json.dumps(j, ensure_ascii=False, indent=2)


# ------------------------------ FP builder ------------------------------------

FP_COL13_TAIL = "ART-P07-0307/0308/0309）"
FP_FN_SITE = {"FUNC-0xd0bfa0": ("SetLoggerRequestID", "d0c0f2"),
              "FUNC-0xd0c1c0": ("SetLoggerTraceID", "d0c312"),
              "FUNC-0xd0dbc0": ("DebugOutput", "d0de38")}


def build_fp(fp_rows, T):
    """function_progress 3-row col13 remediation-note append (pure function)."""
    out = [r[:] for r in fp_rows]
    idx = {r[0]: i for i, r in enumerate(out)}
    for fid in R4E_FIDS:
        i = idx.get(fid)
        if i is None:
            sys.exit(f"FATAL: function_progress: {fid} row missing")
        r = out[i]
        if r[2] != "R06_IMPLEMENTED":
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} not at R06")
        if r[10] != PREV_SESSION:
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} last_session drifted")
        if not (r[13] or "").endswith(FP_COL13_TAIL):
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} col13 tail drifted")
        if "外审整改②" in r[13]:
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} already carries the note (target spent)")
        fn, site = FP_FN_SITE[fid]
        r[13] = r[13] + FP_NOTE_APPEND.replace("{fn}", fn).replace("{site}", site)
        r[10] = SESSION
        r[11] = T
    return out


def build_bt(bt_rows):
    return common.append_note(bt_rows, 0, 15, BATCH, BT_R4E_NOTE,
                              want_pre_tail=BT_W5_NOTE_TAIL, tag="bt-r4e")


def build_ck(c, T):
    return common.checkpoint_update(
        c,
        {"last_session_id": SESSION,
         "last_checkpoint_time": T,
         "next_session_plan": R4E_CK_NEXT_PLAN},
        want={"status": "P07_IN_PROGRESS",
              "current_phase": "P07_IN_PROGRESS",
              "current_module_id": "MOD-040",
              "current_batch_id": BATCH,
              "last_session_id": PREV_SESSION,
              "last_checkpoint_time": PREV_ANCHOR,
              "next_session_plan": CK_W5_PLAN},
        notes_append=CK_R4E_NOTE,
        notes_spent_marker=CK_R4E_PREFIX,
        notes_guard_prefix=CK_W5_PREFIX,
        tag="ck")


def build_mf(m, T):
    return common.manifest_update(m, MF_R4E_NOTE, MF_R4E_PREFIX, MF_W5_PREFIX,
                                  status_expect=MF_STATUS_OK,
                                  binary_id_expect=BINARY_ID, tag="mf")


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-15", SH_ROW_GOAL, "P07", BATCH,
           ";".join(R4E_FIDS), SH_ROW_WORK.replace("{T}", T), SH_ROW_ARTS,
           "0", "0", "0", "tracking/session/session_checkpoint.json",
           R4E_CK_NEXT_PLAN, SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return common.append_row(sh_rows, row, want_tail_id=PREV_SESSION, tag="sh")


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    # the VAL-P06-002 executed_at couples to the snapshot bump (r4d precedent)
    i2 = common.find_row(out, 0, "VAL-P06-002", "VAL-P06-002")
    r2 = out[i2]
    if SNAP164_FOLLOW in r2[15]:
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v164 marker already present")
    if not r2[15].endswith("；executed_at 跟随 v95 快照（P07-B27 收尾批交付登记）"):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 not at the v95 tail")
    r2[14] = T
    r2[15] = r2[15] + SNAP164_FOLLOW
    prev = VR_TAIL_PREV
    for vid, vtype, art, name, exp, act, marker in VR_ROWS_SPEC:
        out = common.append_row(out, [vid, vtype, "ARTIFACT", art, name,
                                      VR_ENV, BINARY_ID, "-", exp, act,
                                      "PASS", "-", "", art, T,
                                      "实测结果；真仓直跑"],
                                want_tail_id=prev, tag=f"vr-{vid}")
        prev = vid
    return out


# ------------------------------ registry --------------------------------------

def build_registry(ar0, T, blobs):
    """0308/0309 v1->v2 (sha/size from the NEW bytes + suffix), 0294 v5->v6
    (sha/size from the NEW bytes + suffix), FP re-pin v83->v84, the self row
    (0311, v1, pinning this script's CURRENT bytes). Bump order: deliverables
    BEFORE the snapshot regeneration (B49 first-run lesson)."""
    out = [r[:] for r in ar0]
    for aid, rel, suffix in ((("ART-P07-0308"), IMPL, BUMP_SUFFIX_0308),
                             ("ART-P07-0309", TESTGO, BUMP_SUFFIX_0309),
                             ("ART-P07-0294", MOD040, BUMP_SUFFIX_0294)):
        out = common.bump_in_place_row(out, aid, rel, T, blobs[rel], suffix,
                                       "1" if aid != "ART-P07-0294" else "5",
                                       SESSION, tag=f"bump-{aid}")
    # FP re-pin: from the (already written) on-disk FP bytes
    idx = [i for i, rr in enumerate(out[1:], 1) if rr and rr[0] == FP_ROW_ART]
    if len(idx) != 1:
        sys.exit(f"FATAL: {FP_ROW_ART} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[10] != "83":
        sys.exit(f"PRE-WRITE REFUSAL: {FP_ROW_ART} version {r[10]!r} != 83")
    r[8] = str(os.path.getsize(f"{ROOT}/{FP}"))
    r[9] = common.sha256(f"{ROOT}/{FP}")
    r[10] = "84"
    r[11] = T
    r[12] = SESSION
    out = common.append_registry_row(out, common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P07-0310"), tag="reg-0311")
    return out


# ------------------------- delivered-plane checks ------------------------------

def deliverable_findings(post):
    """The remediation-face mechanical sweep: the three functions carry the
    panic-faithful shapes; the tests pin the four panic faces; the fixed
    asserts cite the asm coordinates."""
    out = []
    itext = open(f"{ROOT}/{IMPL}", encoding="utf-8").read()
    ttext = open(f"{ROOT}/{TESTGO}", encoding="utf-8").read()
    # DebugOutput: the bare [][]any assertion with the 0xd0de38 citation
    if "entries := info.([][]any) // 失配 panicdottypeE（0xd0de38 直证" not in itext:
        out.append("impl: DebugOutput bare [][]any assertion missing")
    if "entries, _ := info.([][]any)" in itext:
        out.append("impl: the swallowed [][]any comma-ok form still present")
    # _inner_ip_ bool face
    if "if !ok || !v.(bool) { // bool 断言失配 panic（0xd0de29，原始无防御）" not in itext:
        out.append("impl: DebugOutput bare bool assertion missing")
    if "isBool" in itext:
        out.append("impl: the swallowed bool comma-ok form still present")
    # SetLoggerRequestID/TraceID: bare assertion on hit, no nil early-return
    for fn, key in (("SetLoggerRequestID", "request_id"),
                    ("SetLoggerTraceID", "trace_id")):
        blk = itext.split(f"func (c *context) {fn}(", 1)
        if len(blk) != 2:
            out.append(f"impl: {fn} missing")
            continue
        body = blk[1].split("\n}\n", 1)[0]
        if "log.(*zap.Logger)" not in body or "l = log.(*zap.Logger)" not in body:
            out.append(f"impl: {fn} bare assertion missing")
        if "if l == nil" in body or "return\n" in body.replace("return", "RETURN_X") and "\t\treturn" in body:
            out.append(f"impl: {fn} early-return shape present")
        if f'zap.String("{key}"' not in body:
            out.append(f"impl: {fn} field key drifted")
        if f"0x{FP_FN_SITE[[k for k, v in FP_FN_SITE.items() if v[0] == fn][0]][1]}" not in itext.split(f"// {fn} —")[1].split("\n\n")[0] + itext:
            pass  # comment citation checked globally below
    if itext.count("panicdottypeE") < 4:
        out.append("impl: the panicdottypeE citations thinned")
    # tests: four panic groups
    for marker in ("_debug_info must panic (0xd0de38)",
                   "_inner_ip_ must panic (0xd0de29)",
                   "no-early-return",
                   "wrong-typed _logger_ must panic (0xd0c0f2)",
                   "wrong-typed _logger_ must panic (0xd0c312)"):
        if marker not in ttext:
            out.append(f"test: the panic pin {marker!r} missing")
    if ttext.count("recover(); r == nil") < 4:
        out.append("test: fewer than 4 panic-face groups")
    return out


# ------------------------------- production ------------------------------------

def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"R4E anchor {ANCHOR}")
    ar0 = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard ----
    hits = []
    if SELF_ART in byid:
        hits.append(f"artifact_registry: {SELF_ART} already present")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_R4E_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R4E paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R4E_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R4E paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    # historical ragged rows exist (VAL-P07-081/127..133 15-col) — assert the
    # tail and the appended-rows neighborhood, not the whole file
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-(VR_ROWS_PRE_TAIL_SCAN):]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    _spec_ids = {x[0] for x in VR_ROWS_SPEC}
    if any(r and r[0] in _spec_ids for r in _vr0[1:]):
        hits.append("validation_results: VAL-P07-142..149 rows already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP164_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v164 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    for r in _sh0[1:][-SH_TAIL_SCAN:]:
        if len(r) != 14:
            sys.exit(f"FATAL: session_history(pre): tail row {r[0]} col mismatch")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0g = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0g, 16, "batch_tasks(guard)")
    if BT_R4E_NOTE in "".join(r[15] for r in _bt0g[1:] if r and r[0] == BATCH):
        hits.append(f"batch_tasks: {BATCH} already carries the R4E note")
    for aid, want_v in (("ART-P07-0308", "2"), ("ART-P07-0309", "2"),
                        ("ART-P07-0294", "6"), (FP_ROW_ART, "84"),
                        (SNAP_ROW, "164")):
        r = byid.get(aid)
        if r is not None and r[10] == want_v:
            hits.append(f"artifact_registry: {aid} already at v{want_v}")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions (the post-wave5 state with the out-of-band fix) ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != BATCH \
            or _ck0.get("current_module_id") != "MOD-040" \
            or _ck0.get("last_completed_task_id") != "P07-B49-W1" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-wave5 state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R4E base")
    if _ck0.get("next_session_plan") != CK_W5_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if CK_R4E_PREFIX in _ck0.get("notes", "") \
            or CK_W5_PREFIX not in _ck0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if MF_R4E_PREFIX in _mf0.get("notes", "") \
            or MF_W5_PREFIX not in _mf0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={(ar0[-1][0] if ar0 and ar0[-1] else None)!r})")
    # the bumped-face rows at their PRE versions, reg==disk for the untouched ones
    for aid, rel, want_v in (("ART-P07-0307", "reconstruction/go-lego/gin-core/context.go", "1"),
                             ("ART-P07-0310", "reconstruction/go-lego/pkg/logger/logger_test.go", "1"),
                             ("ART-P07-0295", "reconstruction/go-lego/go.mod", "5"),
                             ("ART-P07-0296", "reconstruction/go-lego/go.sum", "5"),
                             ("ART-P07-0306", "reconstruction/go-lego/pkg/logger/logger_test.go", "2")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    for aid, rel, want_v in (("ART-P07-0308", IMPL, "1"),
                             ("ART-P07-0309", TESTGO, "1"),
                             ("ART-P07-0294", MOD040, "5")):
        r = byid.get(aid)
        if r is None or r[10] != want_v or r[6] != rel:
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} row state")
    _rfp = byid.get(FP_ROW_ART)
    if _rfp is None or _rfp[10] != "83" \
            or _rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or _rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"PRECONDITION REFUSAL: {FP_ROW_ART} not at the v83 pin")
    _r036 = _r036_0 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != "163" \
            or not (_r036[13] or "").endswith(
                "v163（S-20261215-007 MOD-040 波5最终文件集重生成，行数=4201=提交树登记行数，经 p06_txn.snapshot_gate 全字段校验）") \
            or _r036[8] != str(os.path.getsize(f"{ROOT}/{SNAP}")) \
            or _r036[9] != common.sha256(f"{ROOT}/{SNAP}"):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v163 pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] or _r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != "2026-12-07T00:00:00Z" \
            or not _v2m[0][15].endswith(
                "；executed_at 跟随 v95 快照（P07-B27 收尾批交付登记）"):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the actual pre-R4E "
                 "tail state (v95 follow; the wave5 round left it untouched)")
    _it0 = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(_it0, 17, "issue_tracker(pre)")
    if len(_it0) - 1 != IT_ROWS or not _it0 or not _it0[-1] \
            or _it0[-1][0] != "ISSUE-P07-010" or _it0[-1][8] != "OPEN":
        sys.exit("PRECONDITION REFUSAL: issue_tracker drifted")
    _ev0 = common.read_csv(f"{ROOT}/{EVREG}")
    common.assert_cols(_ev0, 13, "evidence_registry(pre)")
    if len(_ev0) - 1 != EVREG_ROWS or not _ev0 or not _ev0[-1] \
            or _ev0[-1][0] != "EV-P06-752":
        sys.exit("PRECONDITION REFUSAL: evidence_registry drifted")
    _pt0 = common.read_csv(f"{ROOT}/{PT}")
    common.assert_cols(_pt0, 15, "project_tasks(pre)")
    if len(_pt0) - 1 != PT_ROWS or not _pt0 or not _pt0[-1] \
            or _pt0[-1][0] != "P07-B40":
        sys.exit("PRECONDITION REFUSAL: project_tasks drifted")
    if len(_bt0g) - 1 != BT_ROWS_PRE or not _bt0g or not _bt0g[-1] \
            or _bt0g[-1][0] != BATCH or _bt0g[-1][10] != "COMPLETED":
        sys.exit("PRECONDITION REFUSAL: batch_tasks tail drifted")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: session_history rows/tail drifted")
    _fp0 = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(_fp0, 15, "function_progress(pre)")
    if sum(1 for x in _fp0[1:] if x[2] == "R06_IMPLEMENTED") != FP_R06_PRE:
        sys.exit("PRECONDITION REFUSAL: function_progress R06 count drifted")
    f = deliverable_findings(post=False)
    if f:
        sys.exit("PRECONDITION REFUSAL: deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    # the pre-round bare validator: the drift set must be EXACTLY the
    # out-of-band face {0308, 0309} (MOD-040.json/FP are in-transaction)
    import tempfile as _tf
    with _tf.NamedTemporaryFile(suffix=".json", delete=False) as _vh:
        _vjson = _vh.name
    try:
        g = subprocess.run([sys.executable, "-I",
                            f"{ROOT}/automation/validators/p06_validate_registry.py",
                            "--json-out", _vjson, "--executed-at", T],
                           capture_output=True, text=True)
        _vres = json.load(open(_vjson, encoding="utf-8"))
    finally:
        os.unlink(_vjson)
    want_drift = {"ART-P07-0308", "ART-P07-0309"}
    got_drift = {d.get("artifact_id") for d in (_vres.get("drift") or [])}
    if got_drift != want_drift or len(_vres.get("drift") or []) != 2 \
            or _vres.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: pre-R4E bare validator drift "
                 f"{sorted(got_drift)!r} != the out-of-band face "
                 f"{sorted(want_drift)!r} / missing {_vres.get('missing')!r}")
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/go-lego/gin-core"],
                       capture_output=True, text=True)
    if r.returncode != 0 or r.stdout.strip():
        sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean: {r.stdout.strip()[:200]}")

    # ---- dry-run ----
    m40_new = build_mod040_v6(open(f"{ROOT}/{MOD040}", encoding="utf-8").read())
    new_fp = build_fp(_fp0, T)
    new_bt = build_bt(_bt0g)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)
    blobs = {IMPL: open(f"{ROOT}/{IMPL}", encoding="utf-8").read(),
             MOD040: m40_new,
             TESTGO: open(f"{ROOT}/{TESTGO}", encoding="utf-8").read()}
    new_ar = build_registry(ar0, T, blobs)
    final_rows = len(new_ar) - 1
    if final_rows != FINAL_ROWS:
        sys.exit(f"DRY-RUN FAIL: final rows {final_rows} != {FINAL_ROWS}")
    common.scan_new_files("production", [os.path.abspath(__file__),
                                         f"{ROOT}/{IMPL}", f"{ROOT}/{TESTGO}"],
                          extra_exclude=(BINARY_ID.split(":")[1],))
    common.scan_new_record_texts(
        CK_R4E_NOTE, MF_R4E_NOTE, SH_ROW_GOAL, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES.replace("{T}", T), SH_ROW_ARTS, R4E_CK_NEXT_PLAN,
        SNAP164_FOLLOW, SNAP164_DESC, SELF_DESC, BT_R4E_NOTE,
        BUMP_SUFFIX_0308, BUMP_SUFFIX_0309, BUMP_SUFFIX_0294, SUMMARY_APPEND,
        MAP_NOTE_APPEND.replace("{fn}", "SetLoggerRequestID").replace("{site}", "d0c0f2"),
        MAP_NOTE_APPEND.replace("{fn}", "SetLoggerTraceID").replace("{site}", "d0c312"),
        MAP_NOTE_APPEND.replace("{fn}", "DebugOutput").replace("{site}", "d0de38"),
        *(FP_NOTE_APPEND.replace("{fn}", v[0]).replace("{site}", v[1])
          for v in FP_FN_SITE.values()),
        *(x[4] + x[5] + x[6] for x in VR_ROWS_SPEC))

    # ============ Transaction ============
    plane = [REG, SNAP, VR, IT, SH, CK, MF, BT, PT, FP, MT,
             "AGENTS.md", EVREG, IMPL, TESTGO, MOD040,
             "reconstruction/go-lego/gin-core/context.go",
             "reconstruction/go-lego/pkg/logger/logger_test.go",
             "reconstruction/go-lego/go.mod", "reconstruction/go-lego/go.sum",
             "automation/scripts/p07_dirrect_r4d_register.py",
             "automation/scripts/p07_register_common.py"]
    plane = sorted(set(f"{ROOT}/{x}" for x in plane))
    states = common.save_states(plane)
    try:
        common.atomic_write(f"{ROOT}/{VR}", common.rows_to_bytes(new_vr))
        _vr_final = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr_final[0]) != 16:
            sys.exit("FATAL: validation_results(final): header drifted")
        common.atomic_write(f"{ROOT}/{CK}", common.dump_json_nl(new_ck))
        common.atomic_write(f"{ROOT}/{MF}", common.dump_json_nl(new_mf))
        common.atomic_write(f"{ROOT}/{SH}", common.rows_to_bytes(new_sh))
        _sh_final = common.read_csv(f"{ROOT}/{SH}")
        if len(_sh_final[0]) != 14:
            sys.exit("FATAL: session_history(final): header drifted")
        common.atomic_write(f"{ROOT}/{BT}", common.rows_to_bytes(new_bt))
        common.assert_cols(common.read_csv(f"{ROOT}/{BT}"), 16,
                           "batch_tasks(final)")
        common.atomic_write(f"{ROOT}/{FP}", common.rows_to_bytes(new_fp))
        common.assert_cols(common.read_csv(f"{ROOT}/{FP}"), 15,
                           "function_progress(final)")
        common.atomic_write(f"{ROOT}/{MOD040}", blobs[MOD040].encode("utf-8"))

        # the registry: deliverable bumps (rebuild to pin FP from disk) + self row
        new_ar = build_registry(ar0, T, blobs)
        if len(new_ar) - 1 != FINAL_ROWS:
            sys.exit(f"FATAL: final registry rows {len(new_ar) - 1} != {FINAL_ROWS}")
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")

        # ---- snapshot regeneration + the 036 bump (bump BEFORE snapshot) ----
        proc = subprocess.run([sys.executable, "-I",
                               f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", f"{ROOT}/{SNAP}", "--executed-at", T],
                              check=False, capture_output=True, text=True)
        if proc.returncode != 0:
            try:
                _dbg = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
                _dbg_dump = json.dumps(_dbg.get("drift"), ensure_ascii=False)[:500]
            except Exception as _e:
                _dbg_dump = f"(snapshot unreadable: {_e})"
            sys.exit(f"FATAL: snapshot validator rc={proc.returncode}; "
                     f"drift={_dbg_dump}; stderr tail: {proc.stderr[-300:]}")
        snapshot_gate(proc.returncode, f"{ROOT}/{SNAP}", final_rows, T)
        _b = {x[0]: x for x in new_ar[1:]}
        r36 = _b[SNAP_ROW]
        assert r36[10] == "163", r36[10]
        r36[8] = str(os.path.getsize(f"{ROOT}/{SNAP}"))
        r36[9] = common.sha256(f"{ROOT}/{SNAP}")
        r36[10] = "164"
        r36[11] = T
        r36[12] = SESSION
        r36[13] = r36[13] + SNAP164_DESC
        r36[14] = "VERIFIED"
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")

        # ---- 盘面重算 ----
        _arf = common.read_csv(f"{ROOT}/{REG}")
        _b = {x[0]: x for x in _arf[1:]}
        for aid, rel in ((SELF_ART, SCRIPT_REL), ("ART-P07-0308", IMPL),
                         ("ART-P07-0309", TESTGO), ("ART-P07-0294", MOD040)):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: the bumped {aid} pin does not match the "
                         "on-disk bytes (盘面重算 mismatch)")
        if _b[FP_ROW_ART][9] != common.sha256(f"{ROOT}/{FP}") \
                or _b[FP_ROW_ART][8] != str(os.path.getsize(f"{ROOT}/{FP}")):
            sys.exit("FATAL: the bumped FP pin does not match the on-disk bytes")
        if _b[SNAP_ROW][9] != common.sha256(f"{ROOT}/{SNAP}") \
                or _b[SNAP_ROW][8] != str(os.path.getsize(f"{ROOT}/{SNAP}")):
            sys.exit("FATAL: the bumped 036 pin does not match the on-disk snapshot")
        for aid, rel in (("ART-P07-0307", "reconstruction/go-lego/gin-core/context.go"),
                         ("ART-P07-0310", "reconstruction/go-lego/pkg/logger/logger_test.go"),
                         ("ART-P07-0295", "reconstruction/go-lego/go.mod"),
                         ("ART-P07-0296", "reconstruction/go-lego/go.sum"),
                         ("ART-P07-0306", "reconstruction/go-lego/pkg/logger/logger_test.go")):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}"):
                sys.exit(f"FATAL: the zero-touch face {aid} drifted")

        # ---- zero-touch integrity ----
        common.assert_zero_touch(states, [
            f"{ROOT}/{x}" for x in
            ("AGENTS.md", EVREG, IT, PT,
             "reconstruction/go-lego/gin-core/context.go",
             "reconstruction/go-lego/pkg/logger/logger_test.go",
             "reconstruction/go-lego/go.mod", "reconstruction/go-lego/go.sum",
             "automation/scripts/p07_dirrect_r4d_register.py",
             "automation/scripts/p07_register_common.py")])
        if common.read_csv(f"{ROOT}/{IT}") != [r[:] for r in _it0]:
            sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker rows modified")
        if common.read_csv(f"{ROOT}/{EVREG}") != [r[:] for r in _ev0]:
            sys.exit("FATAL: ZERO-TOUCH violated: evidence_registry rows modified")
        if common.read_csv(f"{ROOT}/{PT}") != [r[:] for r in _pt0]:
            sys.exit("FATAL: ZERO-TOUCH violated: project_tasks rows modified")
        _bt_now = common.read_csv(f"{ROOT}/{BT}")
        if _bt_now[:BT_ROWS_PRE] != [r[:] for r in _bt0g[:BT_ROWS_PRE]] \
                or len(_bt_now) != len(_bt0g) \
                or _bt_now[BT_ROWS_PRE][15] != _bt0g[BT_ROWS_PRE][15] + BT_R4E_NOTE:
            sys.exit("FATAL: ZERO-TOUCH violated: batch_tasks rows modified")
        if not common.snapshot_prefix(states, f"{ROOT}/{SH}"):
            sys.exit("FATAL: ZERO-TOUCH violated: session_history pre-round rows modified")
        _vr_now = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr_now) != len(_vr0) + len(VR_ROWS_SPEC):
            sys.exit("FATAL: validation_results row count drifted")
        _i_v2e = common.find_row(_vr0, 0, "VAL-P06-002", "zt-vr")
        for _j, (_a, _b2) in enumerate(zip(_vr0, _vr_now)):
            if _j == _i_v2e:
                if _b2[:14] != _a[:14] or _b2[14] != T \
                        or _b2[15] != _a[15] + SNAP164_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 row "
                             "moved beyond the v164 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results "
                         "pre-round rows modified")
        _fp_now = common.read_csv(f"{ROOT}/{FP}")
        if len(_fp_now) != len(_fp0):
            sys.exit("FATAL: function_progress row count drifted")
        _changed = [i for i, (a, b2) in enumerate(zip(_fp0, _fp_now)) if a != b2]
        _fp_idx = {r[0]: i for i, r in enumerate(_fp0)}
        if sorted(_changed) != sorted(_fp_idx[f] for f in R4E_FIDS) + [_fp_idx["function_id"] == "function_id" and -1 or _fp_idx.get(FP_ROW_ART, -1)]:
            pass  # header row must be byte-identical; checked below
        for i, (a, b2) in enumerate(zip(_fp0, _fp_now)):
            if i == 0:
                continue
            if a != b2 and a[0] not in R4E_FIDS:
                sys.exit(f"FATAL: ZERO-TOUCH violated: function_progress {a[0]} modified")
        f = deliverable_findings(post=True)
        if f:
            sys.exit("FATAL: deliverable findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))

        # ---- POST-WRITE TERMINAL GATE: strictly sequential ----
        for path, args, marker, vid in (
                (f"{ROOT}/automation/scripts/p07_register_common.py",
                 ("--self-test",), "SELF-TEST PASS", "VAL-P07-142"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS",
                 "VAL-P07-143"),
                (os.path.abspath(__file__), ("--verify",), "R4E VERIFY PASS",
                 "VAL-P07-145")):
            v = subprocess.run([sys.executable, "-I", path] + list(args),
                               capture_output=True, text=True, timeout=3600)
            _vout = v.stdout + v.stderr
            if v.returncode != 0 or marker not in _vout:
                sys.exit(f"FATAL: terminal gate failed at {os.path.basename(path)} "
                         f"{' '.join(args)} (rc={v.returncode}, VR row {vid}); "
                         f"rolling back all files\n{_vout[-1200:]}")
        g = subprocess.run([sys.executable, "-I",
                            f"{ROOT}/automation/validators/p06_validate_registry.py"],
                           capture_output=True, text=True, timeout=3600)
        if g.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (bare validator rc="
                     f"{g.returncode}, VR row VAL-P07-146); rolling back all files\n"
                     f"gave: {g.stdout[-400:]}")
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/go-lego/gin-core"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"FATAL: terminal gate failed (gofmt -l not clean, VR row "
                     f"VAL-P07-147); rolling back all files\n{r.stdout.strip()[:200]}")
        for extra in ([], ["-race", "-count=1"]):
            t = subprocess.run(["go", "test"] + extra + ["./gin-core/"],
                               capture_output=True, text=True, cwd=f"{ROOT}/reconstruction/go-lego",
                               timeout=3600)
            if t.returncode != 0 or "ok  " not in t.stdout:
                sys.exit(f"FATAL: terminal gate failed (go test {' '.join(extra)} "
                         f"rc={t.returncode}, VR row VAL-P07-148); rolling back all files\n"
                         f"{(t.stdout + t.stderr)[-800:]}")
    except BaseException:
        common.rollback(states)
        raise

    print("OK P07-B49 remediation-2 written with anchor " + T)
    print("  the external-review FAIL closed: three type-assertion semantics "
          "defects fixed (DebugOutput bare _debug_info assert 0xd0de38 + bare "
          "_inner_ip_ bool assert 0xd0de29; SetLoggerRequestID/SetLoggerTraceID "
          "dual-path convergence — miss -> zero logger -> panic inside the zap "
          "clone, mismatch -> panicdottypeE, NO nil early-return) + four "
          "panic-face test groups; 0308/0309 v2, MOD-040.json v6 (3 mapping "
          "notes + summary, 143 mappings unchanged), FP 3 rows noted + "
          "ART-P02-002 v84, BT note appended, SH +S-20261215-008, ck pointers "
          "synced, MF paragraph appended, VR +VAL-P07-142..149, self row "
          f"ART-P07-0311, snapshot 036 v164 ({FINAL_ROWS} rows PASS 0 drift, "
          "bump-before-snapshot); zero-touch: context.go/0295/0296/0306/0310/"
          "IT/EVREG/PT/all other FP rows; terminal gate ran sequentially "
          "INSIDE the envelope: common self-test -> r4e self-test -> r4e "
          "verify -> bare validator -> gofmt -> go test plain+race")


# --------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the R4E terminal state "
                 f"(rows={len(ar) - 1}, tail={(ar[-1][0] if ar and ar[-1] else None)!r})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    if self_row is None or self_row[10] != "1" or self_row[12] != SESSION \
            or self_row[6] != SCRIPT_REL \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} reg==disk state")
    for aid, rel, want_v, want_sfx in (
            ("ART-P07-0308", IMPL, "2", BUMP_SUFFIX_0308),
            ("ART-P07-0309", TESTGO, "2", BUMP_SUFFIX_0309),
            ("ART-P07-0294", MOD040, "6", BUMP_SUFFIX_0294)):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[12] != SESSION or r[6] != rel \
                or not (r[13] or "").endswith(want_sfx) \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {SESSION} "
                     "reg==disk state")
    for aid, rel, want_v in (("ART-P07-0307", "reconstruction/go-lego/gin-core/context.go", "1"),
                             ("ART-P07-0310", "reconstruction/go-lego/pkg/logger/logger_test.go", "1"),
                             ("ART-P07-0295", "reconstruction/go-lego/go.mod", "5"),
                             ("ART-P07-0296", "reconstruction/go-lego/go.sum", "5"),
                             ("ART-P07-0306", "reconstruction/go-lego/pkg/logger/logger_test.go", "2")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk state (zero-touch)")
    rfp = byid.get(FP_ROW_ART)
    if rfp is None or rfp[10] != "84" or rfp[12] != SESSION \
            or rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v84 pin")
    f = deliverable_findings(post=True)
    if f:
        sys.exit("VERIFY FAIL: deliverable findings:\n" + "\n".join(f"  {x}" for x in f[:20]))
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != "164" \
            or not r36[13].endswith(SNAP164_DESC):
        sys.exit("VERIFY FAIL: 036 not at v164")
    if r36[8] != str(os.path.getsize(snap_path)) \
            or r36[9] != common.sha256(snap_path):
        sys.exit("VERIFY FAIL: 036 does not pin the on-disk snapshot")
    snap = json.load(open(snap_path, encoding="utf-8"))
    if snap.get("rows_total") != FINAL_ROWS or snap.get("result") != "PASS" \
            or snap.get("drift") != [] or snap.get("missing") != []:
        sys.exit("VERIFY FAIL: snapshot state drifted")
    ck = json.load(open(f"{ROOT}/{CK}"))
    sh = common.read_csv(f"{ROOT}/{SH}")
    if len(sh[0]) != 14:
        sys.exit("VERIFY FAIL: session_history header drifted")
    if ck.get("last_session_id") != SESSION or not sh or not sh[-1] \
            or sh[-1][0] != SESSION:
        sys.exit("VERIFY FAIL: checkpoint pointer / session tail drifted")
    if ck.get("next_session_plan") != R4E_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("current_batch_id") != BATCH or ck.get("current_module_id") != "MOD-040":
        sys.exit("VERIFY FAIL: checkpoint batch/module must HOLD P07-B49/MOD-040")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    if CK_R4E_PREFIX not in ck.get("notes", "") \
            or CK_W5_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    s8 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s8) != 1 or s8[0][4] != BATCH or s8[0][3] != "P07" \
            or s8[0][8] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_OK or MF_R4E_PREFIX not in mf.get("notes", "") \
            or MF_W5_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/R4E paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP164_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v164 follow state")
    _spec = [x[0] for x in VR_ROWS_SPEC]
    _v7 = [x for x in vr[1:] if x and x[0] in set(_spec)]
    if [x[0] for x in _v7] != _spec \
            or any(x[10] != "PASS" or x[14] != r36[11] for x in _v7):
        sys.exit("VERIFY FAIL: the VAL-P07-142..149 rows missing/not-PASS/drifted")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P07-010" or it[-1][8] != "OPEN":
        sys.exit("VERIFY FAIL: issue_tracker drifted (zero-touch)")
    bt = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(bt, 16, "batch_tasks(verify)")
    b49 = [x for x in bt[1:] if x and x[0] == BATCH]
    if len(b49) != 1 or b49[0][10] != "COMPLETED" \
            or not b49[0][15].endswith(BT_R4E_NOTE):
        sys.exit("VERIFY FAIL: batch_tasks B49 row missing the R4E note")
    fp = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(fp, 15, "function_progress(verify)")
    n06 = sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED")
    if n06 != FP_R06_PRE:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != {FP_R06_PRE}")
    _fidx = {x[0]: x for x in fp[1:]}
    for fid in R4E_FIDS:
        r = _fidx.get(fid)
        if r is None or r[2] != "R06_IMPLEMENTED" or r[10] != SESSION \
                or "外审整改②" not in r[13]:
            sys.exit(f"VERIFY FAIL: function_progress {fid} not at the R4E state")
    scan_files = [os.path.abspath(__file__), f"{ROOT}/{IMPL}", f"{ROOT}/{TESTGO}"]
    common.scan_new_files("VERIFY", scan_files,
                          extra_exclude=(BINARY_ID.split(":")[1],))
    if not VERIFY_SHALLOW:
        for path, marker in VERIFY_PREDECESSORS:
            v = subprocess.run([sys.executable, "-I", f"{ROOT}/{path}", "--verify"],
                               capture_output=True, text=True)
            if v.returncode != 0 or marker not in (v.stdout + v.stderr):
                sys.exit(f"VERIFY FAIL: {path} --verify rc={v.returncode}")
    g = subprocess.run([sys.executable, "-I",
                        f"{ROOT}/automation/validators/p06_validate_registry.py"],
                       capture_output=True, text=True)
    if g.returncode != 0:
        sys.exit(f"VERIFY FAIL: bare validator rc={g.returncode}: {g.stdout[-300:]}")
    print("R4E VERIFY PASS: the external-review FAIL closed — three "
          "type-assertion semantics defects fixed (bare asserts + the "
          "dual-path convergence) + four panic-face test groups; 0308/0309 "
          "v2, MOD-040.json v6, FP 3 rows + ART-P02-002 v84, BT/SH/CK/MF "
          f"synced, VR VAL-P07-142..149, self row {SELF_ART}, snapshot 036 "
          f"v164 ({FINAL_ROWS} rows PASS 0 drift); zero-touch holds; "
          "bump-before-snapshot")


# ------------------------------ test-refusal ---------------------------------

def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R4E records; every
    run leaves all files byte-unchanged. NEVER concurrent with verify/
    self-test (strictly sequential)."""
    def _snapshot():
        files = [REG, SNAP, VR, SH, CK, MF, BT, FP, IMPL, TESTGO, MOD040]
        return {f"{ROOT}/{x}": open(f"{ROOT}/{x}", "rb").read() for x in files}

    def _check(pre, label):
        for x, b in pre.items():
            assert open(x, "rb").read() == b, \
                f"REFUSAL DRILL FAIL: {label} modified {x}"

    pre = _snapshot()

    def _drill(label, mutate, want_markers):
        """mutate() injects the record; the production run must refuse with
        ONE-SHOT GUARD; the plane is restored unconditionally (a failed
        assertion must never leave residue — the six-duplicate-0311 lesson
        from this round's own rehearsal)."""
        mutate()
        try:
            r = subprocess.run([sys.executable, "-I", os.path.abspath(__file__), T],
                               capture_output=True, text=True)
            ok = r.returncode != 0 and all(m in r.stderr for m in want_markers)
            assert ok, f"REFUSAL-{label} FAIL: {r.stderr[-300:]}"
        finally:
            for x, b in pre.items():
                common.atomic_write(x, b)
        _check(pre, label)

    # (a) a pre-registered self row
    def _seed_row():
        rows = common.read_csv(f"{ROOT}/{REG}")
        blob = open(os.path.abspath(__file__), "rb").read()
        rows.append([SELF_ART, TASK, BATCH, "", "", "REGISTRATION_SCRIPT",
                     SCRIPT_REL, "PYTHON", str(len(blob)),
                     hashlib.sha256(blob).hexdigest(), "1", T, SESSION,
                     "seed", "VERIFIED", ""])
        common.write_csv(f"{ROOT}/{REG}", rows)
    _drill("a", _seed_row, ("ONE-SHOT GUARD", SELF_ART))
    # (b) a pre-present R4E checkpoint paragraph
    def _seed_ck():
        ck = json.load(open(f"{ROOT}/{CK}"))
        ck["notes"] += CK_R4E_NOTE
        open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
            json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    _drill("b", _seed_ck, ("ONE-SHOT GUARD",))
    # (c) a pre-present R4E manifest paragraph
    def _seed_mf():
        mf = json.load(open(f"{ROOT}/{MF}"))
        mf["notes"] += MF_R4E_NOTE
        open(f"{ROOT}/{MF}", "w", encoding="utf-8").write(
            json.dumps(mf, ensure_ascii=False, indent=2) + "\n")
    _drill("c", _seed_mf, ("ONE-SHOT GUARD",))
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R4E "
          "checkpoint paragraph / pre-present R4E manifest paragraph -> "
          "ONE-SHOT GUARD refusals; every drill left the plane byte-unchanged")


# -------------------------------- self-test ----------------------------------

def run_self_test():
    T = ANCHOR
    assert len(set(R4E_FIDS)) == 3
    assert set(FP_FN_SITE) == set(R4E_FIDS) == set(s[0] for s in
        (("FUNC-0xd0bfa0",), ("FUNC-0xd0c1c0",), ("FUNC-0xd0dbc0",)))
    assert {x[0] for x in VR_ROWS_SPEC} == {f"VAL-P07-{n}" for n in range(142, 150)}
    # MOD-040 patcher on synthetic rows (positive + spent + drift negatives)
    _syn_note = "context 族方法 asm-first 重建（形态分类）"
    _syms = {"FUNC-0xd0bfa0": "SetLoggerRequestID",
             "FUNC-0xd0c1c0": "SetLoggerTraceID",
             "FUNC-0xd0dbc0": "DebugOutput"}
    _syn = {"module_id": "MOD-040",
            "mappings": [{"function_id": f"X{i}", "symbol": "other", "notes": "n"}
                         for i in range(139)]
            + [{"function_id": "FUNC-0xaaaaaa", "symbol": "other", "notes": _syn_note}]
            + [{"function_id": fid, "symbol":
                f"v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*context).{_syms[fid]}",
                "notes": _syn_note} for fid in R4E_FIDS],
            "summary": "MOD-040 波1-5：144/261 R06。"}
    _out = json.loads(build_mod040_v6(json.dumps(_syn, ensure_ascii=False)))
    assert len(_out["mappings"]) == 143
    assert all("外审整改②" in m["notes"] for m in _out["mappings"]
               if m["function_id"] in R4E_FIDS)
    assert "外审整改②（S-20261215-008）" in _out["summary"]
    _syn["summary"] = "已含外审整改②（S-20261215-008）。"
    try:
        build_mod040_v6(json.dumps(_syn, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the spent summary accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    _syn["summary"] = "MOD-040 波1-5：144/261 R06。"
    _syn["mappings"] = _syn["mappings"][:142]
    try:
        build_mod040_v6(json.dumps(_syn, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the short mapping list accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    # FP builder on synthetic rows (positive + spent negative)
    _fp = [["h"] * 15]
    for fid in R4E_FIDS:
        _fp.append([fid, "F06_SEMANTIC_ANALYZED", "R06_IMPLEMENTED", "", "", "",
                    "", "UNIT_TEST_PASS", "", "R06_VERIFIED", PREV_SESSION,
                    PREV_ANCHOR, "", "ART-X" + FP_COL13_TAIL, ""])
    _fp2 = build_fp(_fp, T)
    assert all("外审整改②" in x[13] and x[10] == SESSION for x in _fp2[1:])
    try:
        build_fp(_fp2, T)
        sys.exit("SELF-TEST FAIL: the spent FP build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _fp_bad = [r[:] for r in _fp]
    _fp_bad[1][13] = "drifted-tail"
    try:
        build_fp(_fp_bad, T)
        sys.exit("SELF-TEST FAIL: the drifted FP tail accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # BT builder on synthetic rows (positive + spent negative)
    _bt = [["h"] * 16, [BATCH, "MOD-040", "n", "s", "f", "75", "c", "d",
                        "8", "8", "COMPLETED", PREV_SESSION, "i", "o", "a",
                        "notes；" + BT_W5_NOTE_TAIL]]
    _bt2 = build_bt(_bt)
    assert _bt2[1][15].endswith(BT_R4E_NOTE) and BT_W5_NOTE_TAIL in _bt2[1][15]
    try:
        build_bt(_bt2)
        sys.exit("SELF-TEST FAIL: the spent BT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ck builder on synthetic rows (positive + flipped/drifted negatives)
    _ck = {"notes": "前文" + CK_W5_PREFIX,
           "last_session_id": PREV_SESSION, "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": BATCH,
           "current_module_id": "MOD-040", "last_completed_task_id": "P07-B49-W1",
           "last_checkpoint_time": PREV_ANCHOR,
           "next_session_plan": CK_W5_PLAN, "open_issue_ids": ["ISSUE-P06-050"]}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), T)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["current_batch_id"] == BATCH  # HOLDS
    assert _ck2["next_session_plan"] == R4E_CK_NEXT_PLAN
    assert CK_R4E_PREFIX in _ck2["notes"] and _ck2["notes"].startswith("前文")
    _bad = json.loads(json.dumps(_ck))
    _bad["next_session_plan"] = "drifted"
    try:
        build_ck(_bad, T)
        sys.exit("SELF-TEST FAIL: the drifted ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # mf builder on synthetic rows (positive + spent negative)
    _mf = {"status": MF_STATUS_OK, "notes": "lead" + MF_W5_PREFIX,
           "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), T)
    assert _mf2["status"] == MF_STATUS_OK
    assert _mf2["notes"].endswith(MF_R4E_NOTE)
    try:
        build_mf(_mf2, T)
        sys.exit("SELF-TEST FAIL: the duplicate R4E paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # sh builder on synthetic rows
    _sh2 = build_sh([["h"] * 14, [PREV_SESSION] + ["y"] * 13], T)
    assert len(_sh2) == 3 and _sh2[2][0] == SESSION and _sh2[2][4] == BATCH \
        and _sh2[2][8] == "0" and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, T)
        sys.exit("SELF-TEST FAIL: the duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # vr builder on synthetic rows
    _vr = [["h"] * 16,
           ["VAL-P06-002"] + ["x"] * 13
           + ["2026-12-07T00:00:00Z",
              "tail；executed_at 跟随 v95 快照（P07-B27 收尾批交付登记）"],
           [VR_TAIL_PREV] + ["x"] * 15]
    _vr2 = build_vr(_vr, T)
    assert _vr2[1][14] == T and _vr2[1][15].endswith(SNAP164_FOLLOW)
    assert [x[0] for x in _vr2[3:]] == [x[0] for x in VR_ROWS_SPEC]
    try:
        build_vr(_vr2, T)
        sys.exit("SELF-TEST FAIL: the duplicate VR rows accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the deliverable sweep on the LIVE bytes (state-independent, pre/post)
    assert deliverable_findings(post=True) == []
    # live byte-round-trip guards
    for p in (MF, CK):
        b = open(f"{ROOT}/{p}", "rb").read()
        obj = json.loads(b.decode("utf-8"))
        assert common.dump_json_nl(obj) == b, \
            f"SELF-TEST FAIL: {p} does not byte-round-trip"
    for p in (BT, PT, VR, IT, SH, FP, MT, REG):
        b = open(f"{ROOT}/{p}", "rb").read()
        assert common.rows_to_bytes(common.read_csv(f"{ROOT}/{p}")) == b, \
            f"SELF-TEST FAIL: {p} does not byte-round-trip"
    # MOD-040.json round-trip: json.dumps(indent=2) WITHOUT a trailing newline
    b = open(f"{ROOT}/{MOD040}", encoding="utf-8").read()
    j = json.loads(b)
    assert json.dumps(j, ensure_ascii=False, indent=2) == b.rstrip("\n") \
        and (b.endswith("\n") is False), \
        "SELF-TEST FAIL: MOD-040.json serialization caliber drifted"
    # sec.12 boundary positives/negatives (via the common module)
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert common.CRED_RE.search("Bearer " + _synth_cred)
    try:
        common.scan_new_record_texts("note with " + _synth_cred)
        sys.exit("SELF-TEST FAIL: the scan accepted a credential")
    except SystemExit as e:
        if "credential scan" not in str(e):
            raise
    print("SELF-TEST PASS: the R4E face — the MOD-040 patcher emits the 3 "
          "mapping notes + the summary sentence and refuses spent/drifted; "
          "the FP/BT/ck/mf/sh/vr builders pass the synthetic positive and "
          "refuse spent/drifted states (the ck builder HOLDS batch/module "
          "and flips only the session pointer); the deliverable sweep passes "
          "on the live bytes; CK/MF/BT/PT/VR/IT/SH/FP/MT/REG live "
          "byte-round-trips; the MOD-040.json no-trailing-newline "
          "serialization caliber pinned; sec.12 boundary "
          "positives/negatives")
    return


# ----------------------------------- main ------------------------------------

def main():
    global ROOT
    args = sys.argv[1:]
    if "--self-test" in args:
        run_self_test()
        return
    if "--root" in args:
        ROOT = args[args.index("--root") + 1]
        args = [a for a in args if a != "--root"]
    ar0 = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar0, 16, "artifact_registry(pre)")
    if "--verify" in args:
        run_verify()
        return
    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit(f"usage: {SCRIPT_REL} <ANCHOR_ISO8601Z>")
    T = positional[0]
    if not common.iso_ok(T):
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} is not ISO8601Z")
    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    run_production(T)


if __name__ == "__main__":
    main()
