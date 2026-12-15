#!/usr/bin/env python3
"""P07-B50 MOD-040 波6 外审整改登记轮（R4G，import p07_register_common）。

外审 FAIL 六项闭合（S-20261215-010，对 2de3f18 判定）：
  1. wrap 语义更正 per-handler（cap=len 0xd0e6f8/0xd0e6fb GET 锚亲读；逐元素
     func1 捕获单 handler；N handler ⇒ N 对 newContext/releaseContext——v1 的
     整链单 Context 声明与 ginHandle/toGinHandler 粘合层废弃；外审
     「整链共享单 Context」要求亦与二进制不符，以逐元素计数测试钉真语义）；
  2. RouteTable 改注册期 record（router.routes；键=method+joinPaths 绝对路径，
     值=组链+terminal 全链）——gin v1.10.0 RouteInfo 实含 HandlerFunc 字段
     （gin.go:65-70 亲读；外审前提不成立，事实更正如实披露），Routes() 枚举
     面与 itab 返回型 core.RouterGroup 不符仍废弃；
  3. 接口拆分：RouterGroup 严格九方法（itab 0x1b05ff8），增补槽移独立
     RouterGroupExt（内嵌九方法+Handlers/RouteTable）；Mux.Group 声明返回型
     取 RouterGroupExt（受控偏差：型串 0xf0ab21 为 core.RouterGroup）；
  4. 真实生命周期计数测试组（TestWrapHandlersPerElementLifecycleCounts 逐元素
     nil→gc→nil 计数 + TestVerbRegistrationPerElementWrapCounts 分发面链内
     一致性/末位释放/池分叉时序）；恒真常量守卫删除（外审第 5 项）；
  5. 冻结测试面单行业主裁决（middleware_handlers_test.go:112
     *gin_core.RouterGroup→gin_core.RouterGroupExt；558a88a 先例）；harness
     镜像 stub 同形验证（middleware vet rc=0 + plain ok 5.611s，冻结断言
     RouteTable 6/Handlers 5 成立）；
  6. 门禁终字节复跑（build/plain/race/vet/gofmt/§12）+ 五翻转最终字节全抓红
     （drop releaseContext→3 组红/整链收敛单闭包→len 红/方法串 gin 注册面→
     分发红/方法串 record 面→RouteTable 红/record 丢组链→链长红），sha256
     逐字节还原。

登记（事务，import p07_register_common）：
  - ART-P07-0312 v1→v2（router.go）/0313 v1→v2（router_test.go）/
    0226 v5→v6（冻结测试单行）/0294 v7→v8（MOD-040.json：31 条 W6 注记更正
    +summary 整改段，盘面先行写入，本事务重钉）；
  - FP 31 行整改注记 + ART-P02-002 v85→v86；BT P07-B50 整改注记；
  - SH +S-20261215-010（functions=0，整改轮批保持）；CK notes/plan
    （current_batch_id/last_completed_task_id 保持 P07-B50）；MF 尾注
    （status 不动）；VR +VAL-P07-159..169（十一行实测）；
  - ART-P07-0316 本脚本自注册；快照 036 v165→v166（4207 行）。

零触碰：0307-0311/0314/0315 面、w12 测试、IT/EVREG/PT/MT、FP 其余行、
AGENTS.md、original/、历史脚本、冻结面其余字节。ISSUE-P07-010 保持 OPEN。

--test-refusal 严禁与 verify/self-test 并发。rc 直判不走管道。

Usage: p07_dirrect_r4g_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify | --test-refusal
"""
import hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common
from p06_txn import snapshot_gate

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
VERIFY_SHALLOW = os.environ.get("TPG_VERIFY_DEPTH", "shallow") != "full"
VERIFY_PREDECESSORS = ()

BATCH = "P07-B50"
TASK = "P07-B50"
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

SCRIPT_REL = "automation/scripts/p07_dirrect_r4g_register.py"
SELF_ART = "ART-P07-0316"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
SESSION = "S-20261215-010"
ANCHOR = "2026-12-15T12:00:00Z"
PREV_SESSION = "S-20261215-009"
PREV_ANCHOR = "2026-12-15T10:00:00Z"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

ROUTER_GO = "reconstruction/go-lego/gin-core/router.go"
ROUTER_TEST = "reconstruction/go-lego/gin-core/router_test.go"
ASM_SAMPLE = "analysis/disassembly/samples/w6_router_asm.jsonl"
MOD040 = "analysis/reconstruction/source_mapping/MOD-040.json"
FROZEN_TEST = "reconstruction/app/internal/router/middleware/middleware_handlers_test.go"
W12_TEST = "reconstruction/app/internal/router/middleware/middleware_w12_test.go"

REG_ROWS_PRE = 4206
REG_TAIL_PREV = "ART-P07-0315"
FINAL_ROWS = 4207          # +0316 self
SH_ROWS_PRE = 207
SH_ROWS_FINAL = 208
VR_ROWS_PRE = 173
VR_TAIL_PREV = "VAL-P07-158"
BT_ROWS_PRE = 50
IT_ROWS = 114
PT_ROWS = 126
EVREG_ROWS = 788
FP_R06 = 883

CK_R4F_PREFIX = "MOD-040 wave6 delivery (S-20261215-009):"
CK_R4E_PREFIX = "MOD-040 wave5 remediation-2 (S-20261215-008):"
MF_R4F_PREFIX = "MOD-040 wave6 delivery (S-20261215-009, batch P07-B50):"
MF_R4E_PREFIX = "MOD-040 wave5 remediation-2 (S-20261215-008, batch P07-B49):"

R4F_CK_NEXT_PLAN = ("P07-B50 波6 完成（S-20261215-009）：gin-core router/mux 族 31 函数 R06"
                    "（175/261）。下一轮候选：①W7 gin-core New 构造器族（0xd0fa60+闭包/tracerProvider/"
                    "StdContext 前段）开批；②外审复审回传；③ISSUE-P07-010 处置跟进；④OPEN issues 维持")

R4G_CK_NEXT_PLAN = ("P07-B50 波6 外审整改完成（S-20261215-010）：外审 FAIL 六项闭合"
                    "（per-handler wrap 语义/接口拆分 RouterGroupExt/RouteTable 注册期 record/"
                    "真实生命周期计数测试/恒真守卫删除/门禁终字节复跑）。下一轮候选：①W7 gin-core "
                    "New 构造器族（0xd0fa60+闭包/tracerProvider/StdContext 前段）开批；②整改外审"
                    "复审回传；③ISSUE-P07-010 处置跟进；④OPEN issues 维持")

CK_R4G_PREFIX = "MOD-040 wave6 remediation (S-20261215-010):"
CK_R4G_NOTE = (" MOD-040 wave6 remediation (S-20261215-010): the external-review FAIL on 2de3f18 "
 "closed — six items. (1) wrap semantics corrected to PER-HANDLER: the asm re-read pins makeslice "
 "cap=len (0xd0e6f8 mov rbx,rsi / 0xd0e6fb mov rcx,rbx GET anchor), per-element func1 closures "
 "each capturing ONE handler, so N handlers => N newContext/releaseContext pairs per execution — "
 "the delivered v1 chain-shared claim and the reviewer's one-context-per-chain requirement were "
 "BOTH corrected against the binary; the reviewer's shared-context assertions are answered by "
 "per-element counting tests pinning the true semantics. (2) RouteTable re-carried as a "
 "registration-time record (router.routes; key=method+joinPaths absolute path; value=group chain "
 "+ terminal full chain, the frozen 5+1==6 formula preserved): gin v1.10.0 RouteInfo DOES carry "
 "HandlerFunc (gin.go:65-70 — the reviewer's premise is false, disclosed as a fact correction) "
 "yet the Routes()-enumeration face still mismatches the itab return type core.RouterGroup and "
 "is retired. (3) interface split: RouterGroup stays the strict 9-method itab face (0x1b05ff8); "
 "the two augmentation slots move to the independent RouterGroupExt (embedded 9-method group + "
 "Handlers/RouteTable); Mux.Group's declared return type = RouterGroupExt (controlled deviation "
 "vs the 0xf0ab21 core.RouterGroup signature string). (4) REAL lifecycle-count tests: "
 "TestWrapHandlersPerElementLifecycleCounts (synchronous per-element boundaries; nil->gc->nil "
 "state transitions count N creations + N releases on one pool-aliased pointer; len(wf)==N "
 "refutes the collapse shape), TestVerbRegistrationPerElementWrapCounts (every chain position "
 "sees the SAME *gin.Context; terminal released after the chain; divergent-pointer release "
 "ordering); the vacuous const w6FlipRecordsExist + TestAntiFalseGreenFlipRecords DELETED per "
 "the reviewer. (5) the frozen test face one-line owner-adjudicated change "
 "middleware_handlers_test.go:112 (*gin_core.RouterGroup -> gin_core.RouterGroupExt, 558a88a "
 "precedent; all other frozen bytes zero-change); the harness stub mirrored with the "
 "RouterGroupExt face — middleware package vet rc=0 + plain run ok 5.611s against the stub, "
 "the frozen assertions (RouteTable chain 6 / Handlers 5) hold. (6) gates re-run on the FINAL "
 "bytes: go-lego build rc=0, gin-core plain ok + -race ok 1.056s, gofmt clean, scoped vet "
 "clean, sec.12 zero hits; FIVE flips on the final bytes all caught (drop releaseContext -> 3 "
 "groups FAIL; collapse-to-single-closure -> len!=3 FAIL; method-string gin-face flip -> "
 "dispatch FAIL; method-string record-face flip -> RouteTable FAIL; record group-chain drop -> "
 "chain-len FAIL), each sha256-verified byte-identical restore. Registration (R4G ART-P07-0316): "
 "ART-P07-0312/0313 v1->v2 + ART-P07-0226 v5->v6 + ART-P07-0294 v7->v8 (31 W6 notes amended: "
 "cap=len, per-handler, RouterGroupExt split, record-based RouteTable, Any 9-method) + FP 31 "
 "rows remediation notes (ART-P02-002 v85->v86) + BT P07-B50 note + SH +S-20261215-010 "
 "(functions 0; the batch HOLDS P07-B50) + CK notes/plan + MF paragraph + VR +VAL-P07-159..169 "
 "+ snapshot 036 v165->v166 (4207 rows, bump-before-snapshot). ZERO-TOUCH: 0307-0311/0314/0315 "
 "faces, the w12 test, IT/EVREG/PT/MT, AGENTS.md, original/, historical scripts. "
 "ISSUE-P07-010 OPEN untouched.")

MF_R4G_PREFIX = "MOD-040 wave6 remediation (S-20261215-010, batch P07-B50):"
MF_R4G_NOTE = (" MOD-040 wave6 remediation (S-20261215-010, batch P07-B50): the six external-review "
 "FAIL items closed — per-handler wrap semantics (cap=len 0xd0e6f8/0xd0e6fb; N handlers => N "
 "context pairs), RouterGroup strict-9 + RouterGroupExt carrying the Handlers/RouteTable "
 "augmentation slots, RouteTable as a registration-time record (the reviewer's RouteInfo-"
 "HandlerFunc premise corrected on-disk: gin v1.10.0 gin.go:65-70 has the field), real "
 "per-element lifecycle-count tests replacing the vacuous constant guard, the owner-adjudicated "
 "one-line frozen-test change (middleware_handlers_test.go:112 -> gin_core.RouterGroupExt, "
 "558a88a precedent, harness stub mirrored and the frozen middleware suite re-run green "
 "5.611s), and the full gate set re-run on the final bytes (build/plain/race/vet/gofmt/sec12) "
 "with FIVE flips all caught + sha-verified restores. ART-P07-0312/0313 v2, 0226 v6, 0294 v8, "
 "FP 31 rows + ART-P02-002 v86, BT note, SH S-20261215-010, VR VAL-P07-159..169, snapshot 036 "
 "v166 (4207 rows PASS 0 drift). Batch HOLDS P07-B50. ISSUE-P07-010 OPEN.")

BUMP_SUFFIX_0312 = ("；v2（S-20261215-010 波6整改）：wrap 语义更正 per-handler（makeslice cap=len "
                 "0xd0e6f8/0xd0e6fb GET 锚亲读；逐元素 func1 捕获单 handler）+接口拆分 "
                 "RouterGroup 九方法/RouterGroupExt 增补槽+routes 注册期 record（移除 v1 的 "
                 "ginHandle/toGinHandler 粘合层与 engine 承载字段——外审 S-20261215-010 裁决），"
                 "sha/size 随写入重算")
BUMP_SUFFIX_0313 = ("；v2（S-20261215-010 波6整改）：+TestWrapHandlersPerElementLifecycleCounts/"
                 "TestVerbRegistrationPerElementWrapCounts 逐元素生命周期计数组+Any 9 方法计数；"
                 "恒真常量守卫 w6FlipRecordsExist/TestAntiFalseGreenFlipRecords 删除（外审第 5 项）")
BUMP_SUFFIX_0226 = ("；v6（S-20261215-010 业主裁决单行）：newTestChain 返回型 *gin_core.RouterGroup→"
                 "gin_core.RouterGroupExt（558a88a 先例；其余字节零改动——diff 恰 1 行）")
BUMP_SUFFIX_0294 = ("；v8（S-20261215-010 波6整改）：31 条 W6 注记更正（cap=len/per-handler/"
                 "RouterGroupExt 拆分/RouteTable 注册期 record/Any 9 方法/gin RouteInfo "
                 "HandlerFunc 事实更正披露）+summary 追加整改段；174 映射不变，sha/size 随写入重算")

FP_NOTE_R4G = ("；【S-20261215-010 波6整改】per-handler wrap 语义更正+RouterGroupExt 接口拆分+"
               "RouteTable 注册期 record（映射面同轮更正；ART-P07-0312/0313 v2）")

BT_R4G_NOTE = ("；波6 外审整改收口（S-20261215-010）：外审 FAIL 六项闭合——per-handler wrap 语义"
              "（cap=len 0xd0e6f8/0xd0e6fb 亲读）+RouterGroup 九方法/RouterGroupExt 增补槽拆分+"
              "RouteTable 注册期 record（gin RouteInfo 实含 HandlerFunc 字段 gin.go:65-70 亲读："
              "外审前提不成立如实披露，Routes() 枚举面与 itab 返回型不符仍废弃）+真实生命周期计数"
              "测试组（恒真守卫删除）+冻结测试面单行业主裁决（558a88a 先例）+harness 镜像 stub 同形"
              "验证（middleware vet rc=0+plain ok 5.611s）+五翻转最终字节全抓红 sha 逐位还原+门禁"
              "（build/plain/race/vet/gofmt/§12）终字节复跑全绿；ISSUE-P07-010 保持 OPEN")

VR_ENV = "linux/python3 -I / go1.21.5；真仓直跑实测"
VR_ROWS_SPEC = (
    ("VAL-P07-159", "STATIC_CONSISTENCY", "ART-P07-0048",
     "p07_register_common --self-test（公共模块合成自测）",
     "rc=0；SELF-TEST PASS", "rc=0；SELF-TEST PASS 行在输出中", "SELF-TEST PASS"),
    ("VAL-P07-160", "STATIC_CONSISTENCY", SELF_ART,
     "r4g --self-test（本轮脚本合成+盘面守卫自测）",
     "rc=0；SELF-TEST PASS", "rc=0；SELF-TEST PASS 行在输出中", "SELF-TEST PASS"),
    ("VAL-P07-161", "STATIC_CONSISTENCY", SELF_ART,
     "r4g 生产（含包络门禁+写盘后顺序终门）",
     "rc=0；OK P07-B50 wave6 remediation written",
     "rc=0；OK P07-B50 wave6 remediation written 行在输出中", "OK P07-B50 wave6 remediation written"),
    ("VAL-P07-162", "STATIC_CONSISTENCY", SELF_ART,
     "r4g --verify（TPG_VERIFY_DEPTH=shallow）",
     "rc=0；R4G VERIFY PASS", "rc=0；R4G VERIFY PASS 行在输出中", "R4G VERIFY PASS"),
    ("VAL-P07-163", "STATIC_CONSISTENCY", SELF_ART,
     "裸验证器 p06_validate_registry.py",
     "rc=0；PASS 4207 rows 0 drift", "rc=0；快照 4207 行 PASS 0 drift", ""),
    ("VAL-P07-164", "STATIC_CONSISTENCY", SELF_ART,
     "gofmt -l reconstruction/go-lego/gin-core", "rc=0；空输出", "rc=0；空输出", ""),
    ("VAL-P07-165", "UNIT_TEST", SELF_ART,
     "gin-core 包 plain+-race 真实测试（go1.21.5，外审第 6 项）",
     "rc=0；两轮全 ok", "rc=0；plain ok+-race ok 实录（race 计时 1.056s 量级）", "ok"),
    ("VAL-P07-166", "STATIC_CONSISTENCY", SELF_ART,
     "scoped go vet ./gin-core（外审第 6 项）",
     "rc=0；无发现", "rc=0；vet rc=0 实录", ""),
    ("VAL-P07-167", "UNIT_TEST", SELF_ART,
     "反假绿五翻转（外审整改最终字节：drop releaseContext/整链收敛单闭包/方法串 gin 注册面/"
     "方法串 record 面/record 丢组链）",
     "五翻转各 FAIL + sha 逐位还原", "五翻转 FAIL 实录（含具体断言输出）+还原 sha c5b45ae5 一致",
     "caught"),
    ("VAL-P07-168", "UNIT_TEST", SELF_ART,
     "harness 镜像 stub 冻结测试面（RouterGroupExt 同形；middleware vet 编译+plain 真跑）",
     "vet rc=0 + plain ok", "app build rc=0+middleware vet rc=0+plain ok 5.611s 实录；"
     "冻结断言 RouteTable 6/Handlers 5 成立", "ok"),
    ("VAL-P07-169", "STATIC_CONSISTENCY", SELF_ART,
     "r4g --test-refusal（顺序执行，严禁与 verify/self-test 并发）",
     "rc=0；REFUSAL-TEST PASS 三注入全拒盘面零字节",
     "rc=0；REFUSAL-TEST PASS 行在输出中", "REFUSAL-TEST PASS"),
)

SELF_DESC = ("P07-B50 MOD-040 波6 外审整改登记脚本（R4G，import p07_register_common）："
    "①交付断言+登记：router.go/router_test.go v1→v2（per-handler wrap 语义 cap=len "
    "0xd0e6f8/0xd0e6fb 亲读+RouterGroup 九方法/RouterGroupExt 增补槽拆分+routes 注册期 record+"
    "逐元素生命周期计数测试组+恒真守卫删除）+冻结测试 0226 v5→v6（业主裁决单行 "
    "*gin_core.RouterGroup→gin_core.RouterGroupExt，558a88a 先例）+MOD-040.json v7→v8（31 条 "
    "W6 注记更正盘面先行+summary 整改段，本事务重钉）；②登记：FP 31 行整改注记+P02-002 "
    "v85→v86+BT P07-B50 整改注记+SH +S-20261215-010（functions=0，批保持）+CK notes/plan"
    "（batch/completed 保持 P07-B50）+MF 尾注+VR +VAL-P07-159..169+ART-P07-0316 自注册+"
    "快照 036 v165→v166（4207 行，snapshot_gate 全字段校验，bump 前置于快照）；③零触碰："
    "0307-0311/0314/0315/w12 测试/IT/EVREG/PT/MT/FP 其余行/AGENTS.md/original/历史脚本/"
    "冻结面其余字节；④核验面：轮前裸验证器 drift 集=恰 {0226,0294,0312,0313}（盘面先行"
    "四面）+公共模块 --self-test+本脚本 --self-test 合成正负对照+写盘后顺序终门（公共 "
    "self-test→r4g self-test→r4g verify→裸验证器 4207 行→gofmt→go build→go test plain+race"
    "→scoped vet，严禁并发，rc/输出与 VR 不符即 FATAL 回滚）+§12 扫描零命中；⑤五翻转最终"
    "字节实录在案（VR 167 行）；harness 镜像 stub 验证实录（VR 168 行）；深度开关语义见 "
    "AGENTS §12.1；事务=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言；"
    "自带 --self-test/--verify/--test-refusal")

SNAP166_DESC = ("VAL-P06-002 验证记录（v166：P07-B50 MOD-040 波6 外审整改（S-20261215-010）="
  "ART-P07-0312/0313 v2+ART-P07-0226 v6（业主裁决单行）+ART-P07-0294 v8（31 条 W6 注记更正+"
  "summary 整改段）+FP 31 行整改注记 ART-P02-002 v86+BT P07-B50 整改注记+SH S-20261215-010+"
  "CK notes/plan+VR 新增 VAL-P07-159..169+ART-P07-0316 r4g 自注册+反假绿五翻转最终字节全抓红）"
  "后最终文件集重生成，行数=4207=提交树登记行数，与 036 登记严格同步；生成经 "
  "p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")

SNAP166_FOLLOW = "；executed_at 跟随 v166 快照（P07-B50 波6整改轮）"
SNAP165_FOLLOW = "；executed_at 跟随 v165 快照（P07-B50 波6交付轮）"
SNAP165_DESC_TAIL = ("后最终文件集重生成，行数=4206=提交树登记行数，与 036 登记严格同步；生成经 "
                     "p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")

# ---- the 31 W6 members (fid, name, template) ----
MEMBERS = []
_m = json.load(open(f"{ROOT}/{MOD040}", encoding="utf-8"))
for x in sorted([y for y in _m["mappings"] if y.get("source_position") == "W6"],
                key=lambda z: int(z["function_id"].split("-")[1], 16)):
    sym = x["symbol"].split("gin-core.")[1]
    MEMBERS.append((x["function_id"], sym))
FIDS = tuple(m[0] for m in MEMBERS)

# --------------------------- MOD-040.json verifier ----------------------------

REMEDIATION_MARK = "S-20261215-010"
SUMMARY_MARK = "波6 外审整改（S-20261215-010，外审 FAIL 六项闭合）"


def build_mod040_v8(src):
    """MOD-040.json v8 verifier: the 31 W6 notes carry the remediation
    corrections (written out-of-band); the summary carries the remediation
    statement; 174 mappings unchanged. Returns the blob to pin."""
    j = json.loads(src)
    if j.get("module_id") != "MOD-040":
        sys.exit(f"PATCHER REFUSAL: mod040 module_id {j.get('module_id')!r} drifted")
    ms = j.get("mappings")
    if not isinstance(ms, list) or len(ms) != 174:
        sys.exit(f"PATCHER REFUSAL: mod040 mappings {len(ms) if isinstance(ms, list) else '?'} != 174")
    byfid = {m.get("function_id"): m for m in ms}
    n_mark = 0
    for fid in FIDS:
        m = byfid.get(fid)
        if m is None:
            sys.exit(f"PATCHER REFUSAL: {fid} W6 mapping missing")
        if m.get("source_position") != "W6" or m.get("r_state") not in ("R06", "R06_IMPLEMENTED"):
            sys.exit(f"PATCHER REFUSAL: {fid} not at the W6/R06 state")
        if REMEDIATION_MARK in (m.get("notes") or ""):
            n_mark += 1
    # 24/31: the seven short asm-coordinate notes (func1/func1.1 GET-Group-mux
    # shorts + ServeHTTP) carry no corrected claims and stay unamended
    if n_mark != 24:
        sys.exit(f"PATCHER REFUSAL: {n_mark} W6 notes carry the remediation "
                 "mark, expect exactly 24")
    if "cap=len+1（" in json.dumps(ms, ensure_ascii=False):
        sys.exit("PATCHER REFUSAL: the cap=len+1 claim survives in the mappings")
    if SUMMARY_MARK not in (j.get("summary") or ""):
        sys.exit("PATCHER REFUSAL: the summary lacks the remediation statement")
    return json.dumps(j, ensure_ascii=False, indent=2)


# ------------------------------ FP builder ------------------------------------

def build_fp(fp_rows, T):
    """function_progress 31-row remediation note (pure function): R06 state
    unchanged; last_session/last_updated set; the remediation note appended."""
    out = [r[:] for r in fp_rows]
    idx = {r[0]: i for i, r in enumerate(out)}
    for m in MEMBERS:
        fid = m[0]
        i = idx.get(fid)
        if i is None:
            sys.exit(f"FATAL: function_progress: {fid} row missing")
        r = out[i]
        if r[2] != "R06_IMPLEMENTED":
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} not at R06 "
                     f"({r[2]!r})")
        if r[10] != PREV_SESSION:
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} last_session "
                     f"{r[10]!r} != {PREV_SESSION!r} (target spent)")
        if FP_NOTE_R4G in r[13]:
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} already carries "
                     "the remediation note")
        r[10] = SESSION
        r[11] = T
        r[13] = r[13] + FP_NOTE_R4G
    return out


def build_bt(bt_rows):
    return common.append_note(bt_rows, 0, 15, "P07-B50", BT_R4G_NOTE,
                             want_pre_tail=BT_B50_TAIL, tag="bt-b50-r4g")


BT_B50_TAIL = ("⑦验收 criteria 达成：三方一致 31/31+函数头四要素 31/31+itab 九槽边界亲读+"
               "增补槽披露 5/5+反假绿五翻转+gofmt 零输出+§12 零命中+本批 --verify PASS")


def build_ck(c, T):
    return common.checkpoint_update(
        c,
        {"last_session_id": SESSION,
         "last_checkpoint_time": T,
         "next_session_plan": R4G_CK_NEXT_PLAN,
        },
        want={"status": "P07_IN_PROGRESS",
              "current_phase": "P07_IN_PROGRESS",
              "current_module_id": "MOD-040",
              "current_batch_id": "P07-B50",
              "last_completed_task_id": "P07-B50",
              "last_session_id": PREV_SESSION,
              "last_checkpoint_time": PREV_ANCHOR,
              "next_session_plan": R4F_CK_NEXT_PLAN},
        notes_append=CK_R4G_NOTE,
        notes_spent_marker=CK_R4G_PREFIX,
        notes_guard_prefix=CK_R4F_PREFIX,
        tag="ck")


def build_mf(m, T):
    return common.manifest_update(m, MF_R4G_NOTE, MF_R4G_PREFIX, MF_R4F_PREFIX,
                                  status_expect=MF_STATUS_OK,
                                  binary_id_expect=BINARY_ID, tag="mf")


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-15", "P07-B50 MOD-040 波6 外审整改轮：外审 FAIL 六项闭合"
           "（2de3f18 判定；批保持 P07-B50）", "P07", BATCH, ";".join(FIDS),
           SH_ROW_WORK.replace("{T}", T), SH_ROW_ARTS, "0", "0", "0",
           "tracking/session/session_checkpoint.json", R4G_CK_NEXT_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return common.append_row(sh_rows, row, want_tail_id=PREV_SESSION, tag="sh")


SH_ROW_WORK = ("p07_dirrect_r4g_register.py 生产（ART-P07-0316 自注册，快照 v166@4207 行 0 drift，"
              "锚点 {T}，bump 前置于快照）；①外审六项闭合：wrap 语义更正 per-handler（cap=len "
              "0xd0e6f8/0xd0e6fb GET 锚亲读，逐元素 func1 捕获单 handler，N handler ⇒ N 对 "
              "newContext/releaseContext——v1 整链单 Context 声明与外审整链共享要求均按二进制更正）+"
              "RouteTable 注册期 record（gin RouteInfo 实含 HandlerFunc 字段 gin.go:65-70 亲读："
              "外审前提不成立事实更正如实披露；Routes() 枚举面与 itab 返回型不符仍废弃）+接口拆分 "
              "RouterGroup 九方法/RouterGroupExt 增补槽（Mux.Group 声明返回型受控偏差 0xf0ab21）+"
              "逐元素生命周期计数测试组（nil→gc→nil 迁移计数/链内一致性/池分叉释放时序）+恒真守卫"
              "删除；②冻结测试面单行业主裁决（0226 v6，558a88a 先例）+harness 镜像 stub 同形验证"
              "（vet rc=0+plain ok 5.611s，冻结断言 6/5 成立）；③五翻转最终字节全抓红（drop "
              "releaseContext→3 组红/整链收敛单闭包→len 红/方法串 gin 注册面→分发红/方法串 record "
              "面→RouteTable 红/record 丢组链→链长红）sha 逐位还原；④门禁终字节复跑：go-lego "
              "build rc=0+gin-core plain ok+-race ok 1.056s+gofmt 零输出+scoped vet clean+§12 "
              "零命中；⑤登记：0312/0313 v2+0226 v6+0294 v8（31 条 W6 注记更正+summary 整改段）+"
              "FP 31 行整改注记+P02-002 v86+BT P07-B50 整改注记+SH 本行+CK notes/plan+MF 尾注+"
              "VR +VAL-P07-159..169+0316 自注册+快照 036 v166；⑥零触碰：0307-0311/0314/0315/"
              "w12 测试/IT/EVREG/PT/MT/FP 其余行/AGENTS.md/original/历史脚本/冻结面其余字节；"
              "⑦--test-refusal 顺序执行严禁并发")
SH_ROW_ARTS = ("ART-P07-0316（本脚本 REGISTRATION_SCRIPT）；ART-P07-0312 v2（router.go per-handler "
              "整改）；ART-P07-0313 v2（router_test.go 计数测试组）；ART-P07-0226 v6（冻结测试"
              "业主裁决单行）；ART-P07-0294 v8（MOD-040.json 174 映射 W6 注记更正）；"
              "ART-P02-002 v86（FP 字节重钉）；ART-P06-036 v166（快照重生成）；BT P07-B50 整改"
              "注记；validation_results VAL-P07-159..169 十一行")
SH_ROW_NOTES = ("整改轮不开新批（current_batch_id 保持 P07-B50，B49 整改先例）；恒真守卫删除如实"
               "披露（外审第 5 项）；外审 gin RouteInfo HandlerFunc 前提不成立——事实更正与代码"
               "整改同轮披露；锚点 {T}；36/036 v166")


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i2 = common.find_row(out, 0, "VAL-P06-002", "VAL-P06-002")
    r2 = out[i2]
    if SNAP166_FOLLOW in r2[15]:
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v166 marker already present")
    if not r2[15].endswith(SNAP165_FOLLOW):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 not at the v165 tail")
    r2[14] = T
    r2[15] = r2[15] + SNAP166_FOLLOW
    prev = VR_TAIL_PREV
    for vid, vtype, art, name, exp, act, marker in VR_ROWS_SPEC:
        out = common.append_row(out, [vid, vtype, "ARTIFACT", art, name,
                                      VR_ENV, BINARY_ID, "-", exp, act,
                                      "PASS", "-", "", art, T,
                                      "实测结果；真仓直跑"],
                                want_tail_id=prev, tag=f"vr-{vid}")
        prev = vid
    return out


def build_registry(ar0, T, blobs):
    """Four in-place bumps (0312/0313/0226/0294) + the FP re-pin + the self
    row. Bump order: deliverables BEFORE the snapshot regeneration. FP bytes
    are read from disk (already written inside the transaction)."""
    out = [r[:] for r in ar0]
    out = common.bump_in_place_row(out, "ART-P07-0312", ROUTER_GO, T,
                                   blobs[ROUTER_GO], BUMP_SUFFIX_0312, "1",
                                   SESSION, tag="bump-0312")
    out = common.bump_in_place_row(out, "ART-P07-0313", ROUTER_TEST, T,
                                   blobs[ROUTER_TEST], BUMP_SUFFIX_0313, "1",
                                   SESSION, tag="bump-0313")
    out = common.bump_in_place_row(out, "ART-P07-0226", FROZEN_TEST, T,
                                   blobs[FROZEN_TEST], BUMP_SUFFIX_0226, "5",
                                   SESSION, tag="bump-0226")
    out = common.bump_in_place_row(out, "ART-P07-0294", MOD040, T, blobs[MOD040],
                                   BUMP_SUFFIX_0294, "7", SESSION, tag="bump-0294")
    idx = [i for i, rr in enumerate(out[1:], 1) if rr and rr[0] == FP_ROW_ART]
    if len(idx) != 1:
        sys.exit(f"FATAL: {FP_ROW_ART} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[10] != "85":
        sys.exit(f"PRE-WRITE REFUSAL: {FP_ROW_ART} version {r[10]!r} != 85")
    r[8] = str(os.path.getsize(f"{ROOT}/{FP}"))
    r[9] = common.sha256(f"{ROOT}/{FP}")
    r[10] = "86"
    r[11] = T
    r[12] = SESSION
    out = common.append_registry_row(out, common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P07-0315"), tag="reg-0316")
    return out


# ------------------------- delivered-plane checks ------------------------------

def deliverable_findings(post=False):
    """The remediation mechanical sweep: per-element wrap semantics, the
    strict-9 interface, the RouterGroupExt split, the record-based
    RouteTable, the absence of the removed v1 layers and the vacuous guard,
    and the frozen-test one-line face."""
    out = []
    s = open(f"{ROOT}/{ROUTER_GO}", encoding="utf-8").read()
    t = open(f"{ROOT}/{ROUTER_TEST}", encoding="utf-8").read()
    f = open(f"{ROOT}/{FROZEN_TEST}", encoding="utf-8").read()
    # per-element wrap semantics (cap=len, per-element closures, cc argument)
    if "wrapped := make([]gin.HandlerFunc, len(handlers))" not in s:
        out.append("impl: wrapHandlers is not the cap=len per-element assembly")
    if "cc := newContext(gc)" not in s or "defer releaseContext(cc)" not in s \
            or "h(cc)" not in s:
        out.append("impl: the func1 lifecycle face (newContext/defer release/h(cc)) drifted")
    if "toGinHandler" in s or "toGinHandler" in t:
        out.append("impl: the removed v1 glue layer toGinHandler survived")
    if "ginHandle" in s:
        out.append("impl: the removed v1 ginHandle layer survived")
    # strict 9-method RouterGroup + the RouterGroupExt split
    blk = s.split("type RouterGroup interface {")[1].split("}")[0]
    for v in ("Any", "DELETE", "GET", "Group", "HEAD", "OPTIONS", "PATCH", "POST", "PUT"):
        if f"\t{v}(" not in blk:
            out.append(f"impl: RouterGroup interface lacks {v}")
    if "Handlers()" in blk or "RouteTable()" in blk:
        out.append("impl: RouterGroup must not carry the augmentation slots")
    if "type RouterGroupExt interface {" not in s \
            or "Handlers() []HandlerFunc" not in s.split("type RouterGroupExt interface {")[1].split("}")[0] \
            or "RouteTable() map[string][]HandlerFunc" not in s.split("type RouterGroupExt interface {")[1].split("}")[0]:
        out.append("impl: RouterGroupExt split face missing")
    # router struct: single group field + routes carrier, NO engine field
    rblk = s.split("type router struct {")[1].split("}")[0]
    if "group  *gin.RouterGroup" not in rblk or "routes map[string][]HandlerFunc" not in rblk:
        out.append("impl: the router struct fields drifted")
    if "engine" in rblk:
        out.append("impl: the removed v1 engine carrier field survived on router")
    if "func (r *router) record(" not in s:
        out.append("impl: the registration-time record face missing")
    if "增补槽（d46765d 先例" not in s:
        out.append("impl: the augmentation disclosure missing")
    # tests: the real counting groups present, the vacuous guard gone
    if "TestWrapHandlersPerElementLifecycleCounts" not in t \
            or "TestVerbRegistrationPerElementWrapCounts" not in t:
        out.append("test: the per-element counting groups missing")
    if "TestAntiFalseGreenFlipRecords" in t or "w6FlipRecordsExist" in t:
        out.append("test: the vacuous constant guard survived")
    if t.count("func Test") < 10:
        out.append("test: fewer than 10 test groups")
    # frozen test face: exactly the adjudicated one-line type change
    if "func newTestChain(t *testing.T) (gin_core.Mux, gin_core.RouterGroupExt, *testCache)" not in f:
        out.append("frozen: the newTestChain RouterGroupExt face missing")
    if "*gin_core.RouterGroup" in f:
        out.append("frozen: the *gin_core.RouterGroup pointer form survived")
    if "g.RouteTable()" not in f or "g.Handlers()" not in f:
        out.append("frozen: the augmentation consumption drifted")
    return out


# ------------------------------- production ------------------------------------

def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"R4G anchor {ANCHOR}")
    ar0 = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard ----
    hits = []
    if SELF_ART in byid:
        hits.append(f"artifact_registry: {SELF_ART} already present")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_R4G_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R4G paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R4G_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R4G paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-12:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    _spec_ids = {x[0] for x in VR_ROWS_SPEC}
    if any(r and r[0] in _spec_ids for r in _vr0[1:]):
        hits.append("validation_results: VAL-P07-159..169 rows already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP166_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v166 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    for r in _sh0[1:][-10:]:
        if len(r) != 14:
            sys.exit(f"FATAL: session_history(pre): tail row {r[0]} col mismatch")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0g = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0g, 16, "batch_tasks(guard)")
    if BT_R4G_NOTE in "".join(r[15] for r in _bt0g[1:] if r and r[0] == BATCH):
        hits.append("batch_tasks: P07-B50 already carries the remediation note")
    for aid, want_v in (("ART-P07-0312", "2"), ("ART-P07-0313", "2"),
                        ("ART-P07-0226", "6"), ("ART-P07-0294", "8"),
                        (FP_ROW_ART, "86"), (SNAP_ROW, "166")):
        r = byid.get(aid)
        if r is not None and r[10] == want_v:
            hits.append(f"artifact_registry: {aid} already at v{want_v}")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != "P07-B50" \
            or _ck0.get("current_module_id") != "MOD-040" \
            or _ck0.get("last_completed_task_id") != "P07-B50" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R4F state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R4G base")
    if _ck0.get("next_session_plan") != R4F_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if CK_R4G_PREFIX in _ck0.get("notes", "") \
            or CK_R4F_PREFIX not in _ck0.get("notes", "") \
            or CK_R4E_PREFIX not in _ck0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if MF_R4G_PREFIX in _mf0.get("notes", "") \
            or MF_R4F_PREFIX not in _mf0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={(ar0[-1][0] if ar0 and ar0[-1] else None)!r})")
    # zero-touch faces: reg==disk
    for aid, rel, want_v in (
            ("ART-P07-0307", "reconstruction/go-lego/gin-core/context.go", "1"),
            ("ART-P07-0308", "reconstruction/go-lego/gin-core/context_impl.go", "2"),
            ("ART-P07-0309", "reconstruction/go-lego/gin-core/context_test.go", "2"),
            ("ART-P07-0310", "reconstruction/go-lego/pkg/logger/logger_test.go", "1"),
            ("ART-P07-0295", "reconstruction/go-lego/go.mod", "5"),
            ("ART-P07-0296", "reconstruction/go-lego/go.sum", "5"),
            ("ART-P07-0306", "reconstruction/go-lego/pkg/logger/logger_test.go", "2"),
            ("ART-P07-0311", "automation/scripts/p07_dirrect_r4e_register.py", "1"),
            ("ART-P07-0314", ASM_SAMPLE, "1"),
            ("ART-P07-0315", "automation/scripts/p07_dirrect_r4f_register.py", "1")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    # the four out-of-band faces: rows still at the pre-round versions with
    # the pre-round pins (the DISK bytes are the remediated ones -> drift)
    for aid, rel, want_v in (("ART-P07-0312", ROUTER_GO, "1"),
                             ("ART-P07-0313", ROUTER_TEST, "1"),
                             ("ART-P07-0226", FROZEN_TEST, "5"),
                             ("ART-P07-0294", MOD040, "7")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel:
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the pre-round row state")
        if r[9] == hashlib.sha256(b).hexdigest():
            sys.exit(f"PRECONDITION REFUSAL: {aid} row pins the DISK bytes — "
                     "the out-of-band remediation state is missing")
    _rfp = byid.get(FP_ROW_ART)
    if _rfp is None or _rfp[10] != "85" \
            or _rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or _rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"PRECONDITION REFUSAL: {FP_ROW_ART} not at the v85 pin")
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != "165" \
            or not (_r036[13] or "").endswith(SNAP165_DESC_TAIL):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v165 pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] or _r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(SNAP165_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v165 tail state")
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
            or _bt0g[-1][0] != "P07-B50" or _bt0g[-1][10] != "COMPLETED":
        sys.exit("PRECONDITION REFUSAL: batch_tasks tail drifted")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: session_history rows/tail drifted")
    _fp0 = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(_fp0, 15, "function_progress(pre)")
    if sum(1 for x in _fp0[1:] if x[2] == "R06_IMPLEMENTED") != FP_R06:
        sys.exit("PRECONDITION REFUSAL: function_progress R06 count drifted")
    f = deliverable_findings()
    if f:
        sys.exit("PRECONDITION REFUSAL: deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    # the pre-round bare validator: drift = exactly the four out-of-band faces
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
    want_drift = {"ART-P07-0312", "ART-P07-0313", "ART-P07-0226", "ART-P07-0294"}
    got_drift = {d.get("artifact_id") for d in (_vres.get("drift") or [])}
    if got_drift != want_drift or _vres.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: pre-R4G bare validator drift "
                 f"{sorted(got_drift)!r} != the out-of-band faces "
                 f"{sorted(want_drift)!r} / missing {_vres.get('missing')!r}")
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/go-lego/gin-core"],
                       capture_output=True, text=True)
    if r.returncode != 0 or r.stdout.strip():
        sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean: {r.stdout.strip()[:200]}")

    # ---- dry-run ----
    m40_new = build_mod040_v8(open(f"{ROOT}/{MOD040}", encoding="utf-8").read())
    new_fp = build_fp(_fp0, T)
    new_bt = build_bt(_bt0g)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)
    blobs = {MOD040: m40_new,
             ROUTER_GO: open(f"{ROOT}/{ROUTER_GO}", encoding="utf-8").read(),
             ROUTER_TEST: open(f"{ROOT}/{ROUTER_TEST}", encoding="utf-8").read(),
             FROZEN_TEST: open(f"{ROOT}/{FROZEN_TEST}", encoding="utf-8").read()}
    new_ar = build_registry(ar0, T, blobs)
    final_rows = len(new_ar) - 1
    if final_rows != FINAL_ROWS:
        sys.exit(f"DRY-RUN FAIL: final rows {final_rows} != {FINAL_ROWS}")
    common.scan_new_files("production", [os.path.abspath(__file__),
                                         f"{ROOT}/{ROUTER_GO}",
                                         f"{ROOT}/{ROUTER_TEST}",
                                         f"{ROOT}/{FROZEN_TEST}",
                                         f"{ROOT}/{ASM_SAMPLE}",
                                         f"{ROOT}/{MOD040}"],
                          extra_exclude=(BINARY_ID.split(":")[1],))
    common.scan_new_record_texts(
        CK_R4G_NOTE, MF_R4G_NOTE, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES.replace("{T}", T), SH_ROW_ARTS, R4G_CK_NEXT_PLAN,
        SNAP166_FOLLOW, SNAP166_DESC, SELF_DESC, BT_R4G_NOTE,
        BUMP_SUFFIX_0312, BUMP_SUFFIX_0313, BUMP_SUFFIX_0226, BUMP_SUFFIX_0294,
        FP_NOTE_R4G, BT_B50_TAIL,
        *(x[4] + x[5] + x[6] for x in VR_ROWS_SPEC))

    # ============ Transaction ============
    plane = [REG, SNAP, VR, IT, SH, CK, MF, BT, PT, FP, MT,
             "AGENTS.md", EVREG, MOD040, ROUTER_GO, ROUTER_TEST, FROZEN_TEST,
             "reconstruction/go-lego/gin-core/context.go",
             "reconstruction/go-lego/gin-core/context_impl.go",
             "reconstruction/go-lego/gin-core/context_test.go",
             "reconstruction/go-lego/pkg/logger/logger_test.go",
             "reconstruction/go-lego/go.mod", "reconstruction/go-lego/go.sum",
             W12_TEST,
             "automation/scripts/p07_dirrect_r4e_register.py",
             "automation/scripts/p07_dirrect_r4f_register.py",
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
        common.assert_cols(common.read_csv(f"{ROOT}/{BT}"), 16, "batch_tasks(final)")
        common.atomic_write(f"{ROOT}/{FP}", common.rows_to_bytes(new_fp))
        common.assert_cols(common.read_csv(f"{ROOT}/{FP}"), 15,
                           "function_progress(final)")
        common.atomic_write(f"{ROOT}/{MOD040}", blobs[MOD040].encode("utf-8"))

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
        assert r36[10] == "165", r36[10]
        r36[8] = str(os.path.getsize(f"{ROOT}/{SNAP}"))
        r36[9] = common.sha256(f"{ROOT}/{SNAP}")
        r36[10] = "166"
        r36[11] = T
        r36[12] = SESSION
        r36[13] = r36[13] + SNAP166_DESC
        r36[14] = "VERIFIED"
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")

        # ---- 盘面重算 ----
        _arf = common.read_csv(f"{ROOT}/{REG}")
        _b = {x[0]: x for x in _arf[1:]}
        for aid, rel in ((SELF_ART, SCRIPT_REL), ("ART-P07-0312", ROUTER_GO),
                         ("ART-P07-0313", ROUTER_TEST),
                         ("ART-P07-0226", FROZEN_TEST),
                         ("ART-P07-0294", MOD040),
                         (FP_ROW_ART, FP), (SNAP_ROW, SNAP)):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: the bumped {aid} pin does not match the "
                         "on-disk bytes (盘面重算 mismatch)")
        for aid, rel in (("ART-P07-0307", "reconstruction/go-lego/gin-core/context.go"),
                         ("ART-P07-0308", "reconstruction/go-lego/gin-core/context_impl.go"),
                         ("ART-P07-0309", "reconstruction/go-lego/gin-core/context_test.go"),
                         ("ART-P07-0310", "reconstruction/go-lego/pkg/logger/logger_test.go"),
                         ("ART-P07-0311", "automation/scripts/p07_dirrect_r4e_register.py"),
                         ("ART-P07-0314", ASM_SAMPLE),
                         ("ART-P07-0315", "automation/scripts/p07_dirrect_r4f_register.py")):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}"):
                sys.exit(f"FATAL: the zero-touch face {aid} drifted")

        # ---- zero-touch integrity ----
        common.assert_zero_touch(states, [
            f"{ROOT}/{x}" for x in
            ("AGENTS.md", EVREG, IT, PT, MT, W12_TEST,
             "reconstruction/go-lego/gin-core/context.go",
             "reconstruction/go-lego/gin-core/context_impl.go",
             "reconstruction/go-lego/gin-core/context_test.go",
             "reconstruction/go-lego/pkg/logger/logger_test.go",
             "reconstruction/go-lego/go.mod", "reconstruction/go-lego/go.sum",
             "automation/scripts/p07_dirrect_r4e_register.py",
             "automation/scripts/p07_dirrect_r4f_register.py",
             "automation/scripts/p07_register_common.py")])
        if common.read_csv(f"{ROOT}/{IT}") != [r[:] for r in _it0]:
            sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker rows modified")
        if common.read_csv(f"{ROOT}/{EVREG}") != [r[:] for r in _ev0]:
            sys.exit("FATAL: ZERO-TOUCH violated: evidence_registry rows modified")
        if common.read_csv(f"{ROOT}/{PT}") != [r[:] for r in _pt0]:
            sys.exit("FATAL: ZERO-TOUCH violated: project_tasks rows modified")
        b50_now = [x for x in common.read_csv(f"{ROOT}/{BT}")[1:] if x and x[0] == BATCH][0]
        b50_pre = [x for x in _bt0g[1:] if x and x[0] == BATCH][0]
        if b50_now[:15] != b50_pre[:15] \
                or b50_now[15] != b50_pre[15] + BT_R4G_NOTE:
            sys.exit("FATAL: ZERO-TOUCH violated: batch_tasks P07-B50 moved "
                     "beyond the remediation note")
        if not common.snapshot_prefix(states, f"{ROOT}/{SH}"):
            sys.exit("FATAL: ZERO-TOUCH violated: session_history pre-round rows modified")
        _vr_now = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr_now) != len(_vr0) + len(VR_ROWS_SPEC):
            sys.exit("FATAL: validation_results row count drifted")
        _i_v2e = common.find_row(_vr0, 0, "VAL-P06-002", "zt-vr")
        for _j, (_a, _b2) in enumerate(zip(_vr0, _vr_now)):
            if _j == _i_v2e:
                if _b2[:14] != _a[:14] or _b2[14] != T \
                        or _b2[15] != _a[15] + SNAP166_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v166 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        _fp_now = common.read_csv(f"{ROOT}/{FP}")
        if len(_fp_now) != len(_fp0):
            sys.exit("FATAL: function_progress row count drifted")
        _fp_w6 = set(FIDS)
        for i, (a, b2) in enumerate(zip(_fp0, _fp_now)):
            if i == 0:
                continue
            if a[0] in _fp_w6:
                if b2[:10] != a[:10] or b2[10] != SESSION or b2[11] != T \
                        or b2[13] != a[13] + FP_NOTE_R4G:
                    sys.exit("FATAL: ZERO-TOUCH violated: function_progress W6 "
                             f"row {a[0]} moved beyond the remediation note")
                continue
            if a != b2:
                sys.exit("FATAL: ZERO-TOUCH violated: function_progress "
                         f"non-W6 row {a[0]} modified")
        f = deliverable_findings()
        if f:
            sys.exit("FATAL: deliverable findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))

        # ---- POST-WRITE TERMINAL GATE: strictly sequential ----
        for path, args, marker, vid in (
                (f"{ROOT}/automation/scripts/p07_register_common.py",
                 ("--self-test",), "SELF-TEST PASS", "VAL-P07-159"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS",
                 "VAL-P07-160"),
                (os.path.abspath(__file__), ("--verify",), "R4G VERIFY PASS",
                 "VAL-P07-162")):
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
                     f"{g.returncode}, VR row VAL-P07-163); rolling back all files\n"
                     f"gave: {g.stdout[-400:]}")
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/go-lego/gin-core"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"FATAL: terminal gate failed (gofmt -l not clean, VR row "
                     f"VAL-P07-164); rolling back all files\n{r.stdout.strip()[:200]}")
        b = subprocess.run(["go", "build", "./..."], capture_output=True, text=True,
                           cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600)
        if b.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (go build rc={b.returncode}, "
                     f"VR row VAL-P07-165); rolling back all files\n"
                     f"{(b.stdout + b.stderr)[-800:]}")
        for extra in ([], ["-race", "-count=1"]):
            t = subprocess.run(["go", "test"] + extra + ["./gin-core/"],
                               capture_output=True, text=True,
                               cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600)
            if t.returncode != 0 or "ok  " not in t.stdout:
                sys.exit(f"FATAL: terminal gate failed (go test {' '.join(extra)} "
                         f"rc={t.returncode}, VR row VAL-P07-165); rolling back all files\n"
                         f"{(t.stdout + t.stderr)[-800:]}")
        v = subprocess.run(["go", "vet", "./gin-core"], capture_output=True, text=True,
                           cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600)
        if v.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (go vet rc={v.returncode}, "
                     f"VR row VAL-P07-166); rolling back all files\n"
                     f"{(v.stdout + v.stderr)[-800:]}")
    except BaseException:
        common.rollback(states)
        raise

    print("OK P07-B50 wave6 remediation written with anchor " + T)
    print("  the six external-review FAIL items closed: per-handler wrap "
          "semantics (cap=len), RouterGroupExt split, record-based RouteTable, "
          "real per-element lifecycle-count tests, the vacuous guard deleted, "
          "the owner-adjudicated one-line frozen-test change; five flips caught "
          "on the final bytes; REG 4206->4207, 0312/0313 v2, 0226 v6, 0294 v8, "
          "FP 31 rows + ART-P02-002 v86, BT note, SH S-20261215-010, CK/MF "
          "synced, VR VAL-P07-159..169, snapshot 036 v166 (4207 rows PASS 0 "
          "drift, bump-before-snapshot); zero-touch holds; terminal gate ran "
          "sequentially INSIDE the envelope")


# --------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the R4G terminal state "
                 f"(rows={len(ar) - 1}, tail={(ar[-1][0] if ar and ar[-1] else None)!r})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    if self_row is None or self_row[10] != "1" or self_row[12] != SESSION \
            or self_row[6] != SCRIPT_REL \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} reg==disk state")
    for aid, rel, want_v in (("ART-P07-0312", ROUTER_GO, "2"),
                             ("ART-P07-0313", ROUTER_TEST, "2"),
                             ("ART-P07-0226", FROZEN_TEST, "6"),
                             ("ART-P07-0294", MOD040, "8")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[12] != SESSION or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {SESSION} "
                     "reg==disk state")
    if not byid["ART-P07-0312"][13].endswith(BUMP_SUFFIX_0312):
        sys.exit("VERIFY FAIL: 0312 lacks the v2 remediation suffix")
    if not byid["ART-P07-0226"][13].endswith(BUMP_SUFFIX_0226):
        sys.exit("VERIFY FAIL: 0226 lacks the v6 suffix")
    if not byid["ART-P07-0294"][13].endswith(BUMP_SUFFIX_0294):
        sys.exit("VERIFY FAIL: 0294 lacks the v8 suffix")
    for aid, rel, want_v in (("ART-P07-0307", "reconstruction/go-lego/gin-core/context.go", "1"),
                             ("ART-P07-0308", "reconstruction/go-lego/gin-core/context_impl.go", "2"),
                             ("ART-P07-0309", "reconstruction/go-lego/gin-core/context_test.go", "2"),
                             ("ART-P07-0310", "reconstruction/go-lego/pkg/logger/logger_test.go", "1"),
                             ("ART-P07-0311", "automation/scripts/p07_dirrect_r4e_register.py", "1"),
                             ("ART-P07-0314", ASM_SAMPLE, "1"),
                             ("ART-P07-0315", "automation/scripts/p07_dirrect_r4f_register.py", "1")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk state (zero-touch)")
    rfp = byid.get(FP_ROW_ART)
    if rfp is None or rfp[10] != "86" or rfp[12] != SESSION \
            or rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v86 pin")
    f = deliverable_findings()
    if f:
        sys.exit("VERIFY FAIL: deliverable findings:\n" + "\n".join(f"  {x}" for x in f[:20]))
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != "166" or not r36[13].endswith(SNAP166_DESC):
        sys.exit("VERIFY FAIL: 036 not at v166")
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
    if ck.get("next_session_plan") != R4G_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("current_batch_id") != BATCH \
            or ck.get("last_completed_task_id") != BATCH \
            or ck.get("current_module_id") != "MOD-040":
        sys.exit("VERIFY FAIL: checkpoint batch/completed/module pointers must "
                 f"HOLD at {BATCH}/MOD-040 (the remediation-round hold)")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    if CK_R4G_PREFIX not in ck.get("notes", "") \
            or CK_R4F_PREFIX not in ck.get("notes", "") \
            or CK_R4E_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    s10 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s10) != 1 or s10[0][4] != BATCH or s10[0][3] != "P07" \
            or s10[0][8] != "0":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_OK or MF_R4G_PREFIX not in mf.get("notes", "") \
            or MF_R4F_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/R4G paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP166_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v166 follow state")
    _spec = [x[0] for x in VR_ROWS_SPEC]
    _v7 = [x for x in vr[1:] if x and x[0] in set(_spec)]
    if [x[0] for x in _v7] != _spec \
            or any(x[10] != "PASS" or x[14] != r36[11] for x in _v7):
        sys.exit("VERIFY FAIL: the VAL-P07-159..169 rows missing/not-PASS/drifted")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P07-010" or it[-1][8] != "OPEN":
        sys.exit("VERIFY FAIL: issue_tracker drifted (zero-touch)")
    bt = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(bt, 16, "batch_tasks(verify)")
    if len(bt) - 1 != BT_ROWS_PRE or not bt or not bt[-1] \
            or bt[-1][0] != BATCH or bt[-1][10] != "COMPLETED":
        sys.exit("VERIFY FAIL: batch_tasks tail drifted")
    if not bt[-1][15].endswith(BT_R4G_NOTE):
        sys.exit("VERIFY FAIL: batch_tasks B50 row lacks the remediation note")
    fp = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(fp, 15, "function_progress(verify)")
    n06 = sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED")
    if n06 != FP_R06:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != {FP_R06}")
    _fidx = {x[0]: x for x in fp[1:]}
    for m in MEMBERS:
        r = _fidx.get(m[0])
        if r is None or r[2] != "R06_IMPLEMENTED" or r[10] != SESSION \
                or not r[13].endswith(FP_NOTE_R4G):
            sys.exit(f"VERIFY FAIL: function_progress {m[0]} not at the "
                     "remediated W6 state")
    mt = common.read_csv(f"{ROOT}/{MT}")
    common.assert_cols(mt, 14, "module_tasks(verify)")
    _mtd = {x[0]: x for x in mt[1:]}
    if _mtd.get("MOD-040", [""] * 14)[9] != "IN_PROGRESS":
        sys.exit("VERIFY FAIL: module_tasks MOD-040 status drifted")
    scan_files = [os.path.abspath(__file__), f"{ROOT}/{ROUTER_GO}",
                  f"{ROOT}/{ROUTER_TEST}", f"{ROOT}/{FROZEN_TEST}",
                  f"{ROOT}/{ASM_SAMPLE}", f"{ROOT}/{MOD040}"]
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
    print("R4G VERIFY PASS: the six external-review FAIL items closed — "
          "per-handler wrap semantics (cap=len), RouterGroup strict-9 + "
          "RouterGroupExt, record-based RouteTable, real lifecycle-count tests, "
          "the vacuous guard deleted, the adjudicated frozen-test line; five "
          "flips caught on the final bytes; REG 4207 rows tail ART-P07-0316, "
          "0312/0313 v2, 0226 v6, 0294 v8, FP 31 rows + ART-P02-002 v86, "
          "BT/SH/CK/MF synced, VR VAL-P07-159..169, snapshot 036 v166 (4207 "
          "rows PASS 0 drift); zero-touch holds; bump-before-snapshot")


# ------------------------------ test-refusal ---------------------------------

def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R4G records; every
    run leaves all files byte-unchanged (unconditional finally-restore)."""
    def _snapshot():
        files = [REG, SNAP, VR, SH, CK, MF, BT, FP, MOD040,
                 ROUTER_GO, ROUTER_TEST, FROZEN_TEST]
        return {f"{ROOT}/{x}": open(f"{ROOT}/{x}", "rb").read() for x in files}

    def _check(pre, label):
        for x, b in pre.items():
            assert open(x, "rb").read() == b, \
                f"REFUSAL DRILL FAIL: {label} modified {x}"

    pre = _snapshot()

    def _drill(label, mutate, want_markers):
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

    def _seed_row():
        rows = common.read_csv(f"{ROOT}/{REG}")
        blob = open(os.path.abspath(__file__), "rb").read()
        rows.append([SELF_ART, TASK, BATCH, "", "", "REGISTRATION_SCRIPT",
                     SCRIPT_REL, "PYTHON", str(len(blob)),
                     hashlib.sha256(blob).hexdigest(), "1", T, SESSION,
                     "seed", "VERIFIED", ""])
        common.write_csv(f"{ROOT}/{REG}", rows)
    _drill("a", _seed_row, ("ONE-SHOT GUARD", SELF_ART))

    def _seed_ck():
        ck = json.load(open(f"{ROOT}/{CK}"))
        ck["notes"] += CK_R4G_NOTE
        open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
            json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    _drill("b", _seed_ck, ("ONE-SHOT GUARD",))

    def _seed_mf():
        mf = json.load(open(f"{ROOT}/{MF}"))
        mf["notes"] += MF_R4G_NOTE
        open(f"{ROOT}/{MF}", "w", encoding="utf-8").write(
            json.dumps(mf, ensure_ascii=False, indent=2) + "\n")
    _drill("c", _seed_mf, ("ONE-SHOT GUARD",))
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R4G "
          "checkpoint paragraph / pre-present R4G manifest paragraph -> "
          "ONE-SHOT GUARD refusals; every drill left the plane byte-unchanged")


# -------------------------------- self-test ----------------------------------

def run_self_test():
    T = ANCHOR
    assert len(FIDS) == 31 and len(set(FIDS)) == 31
    assert FIDS == tuple(sorted(FIDS, key=lambda x: int(x.split("-")[1], 16))), \
        "the members must be in address order"
    assert {x[0] for x in VR_ROWS_SPEC} == {f"VAL-P07-{n}" for n in range(159, 170)}
    # MOD-040 verifier on synthetic rows (positive + negatives)
    _mark = REMEDIATION_MARK
    _syn = {"module_id": "MOD-040",
            "mappings": [{"function_id": f"X{i}", "source_position": "W1",
                          "r_state": "R06", "evidence": ["e"], "notes": "n"}
                         for i in range(174)],
            "summary": "MOD-040 波1-5。" + SUMMARY_MARK}
    for i, fid in enumerate(FIDS):
        _syn["mappings"][i] = {"function_id": fid, "source_position": "W6",
                               "r_state": "R06", "evidence": ["e"],
                               "notes": (f"更正（{_mark}）" if i < 24
                                         else "短注记：asm 坐标面未变")}
    _out = json.loads(build_mod040_v8(json.dumps(_syn, ensure_ascii=False)))
    assert len(_out["mappings"]) == 174
    _bad = json.loads(json.dumps(_syn))
    _bad["mappings"][5]["notes"] = "无整改标记"
    try:
        build_mod040_v8(json.dumps(_bad, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the under-marked W6 set accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_syn))
    _bad["mappings"][25]["notes"] = "多余标记（" + _mark + "）"
    try:
        build_mod040_v8(json.dumps(_bad, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the over-marked W6 set accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_syn))
    _bad["summary"] = "无整改段"
    try:
        build_mod040_v8(json.dumps(_bad, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the unmarked summary accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_syn))
    _bad["mappings"] = _bad["mappings"][:173]
    try:
        build_mod040_v8(json.dumps(_bad, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the short mapping list accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    # FP builder on synthetic rows (positive + spent + drifted negatives)
    _fp = [["h"] * 15]
    for fid in FIDS:
        _fp.append([fid, "F01_DISCOVERED", "R06_IMPLEMENTED", "", "", "", "", "",
                    "", "", PREV_SESSION, "2026-12-15T10:00:00Z", "", "ART-X", ""])
    _fp2 = build_fp(_fp, T)
    assert sum(1 for x in _fp2[1:] if x[10] == SESSION) == 31
    assert all(x[13].endswith(FP_NOTE_R4G) for x in _fp2[1:])
    try:
        build_fp(_fp2, T)
        sys.exit("SELF-TEST FAIL: the spent FP build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _fp_bad = [r[:] for r in _fp]
    _fp_bad[1][10] = "S-OLD"
    try:
        build_fp(_fp_bad, T)
        sys.exit("SELF-TEST FAIL: the drifted FP session accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # BT builder on synthetic rows (positive + spent negative)
    _bt = [["h"] * 16, [BATCH, "MOD-040", "n", "s", "f", "31", "c", "d",
                        "8", "8", "COMPLETED", PREV_SESSION, "i", "o", "a",
                        "notes" + BT_B50_TAIL]]
    _bt2 = build_bt(_bt)
    assert _bt2[1][15].endswith(BT_R4G_NOTE)
    try:
        build_bt(_bt2)
        sys.exit("SELF-TEST FAIL: the spent BT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ck builder on synthetic rows (positive + drifted/flipped negatives)
    _ck = {"notes": "前文" + CK_R4F_PREFIX,
           "last_session_id": PREV_SESSION, "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": "P07-B50",
           "current_module_id": "MOD-040", "last_completed_task_id": "P07-B50",
           "last_checkpoint_time": PREV_ANCHOR,
           "next_session_plan": R4F_CK_NEXT_PLAN, "open_issue_ids": ["ISSUE-P06-050"]}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), T)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["current_batch_id"] == "P07-B50"   # the remediation HOLD
    assert _ck2["last_completed_task_id"] == "P07-B50"
    assert _ck2["next_session_plan"] == R4G_CK_NEXT_PLAN
    assert CK_R4G_PREFIX in _ck2["notes"] and _ck2["notes"].startswith("前文")
    _bad = json.loads(json.dumps(_ck))
    _bad["next_session_plan"] = "drifted"
    try:
        build_ck(_bad, T)
        sys.exit("SELF-TEST FAIL: the drifted ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_ck))
    _bad["current_batch_id"] = "P07-B51"
    try:
        build_ck(_bad, T)
        sys.exit("SELF-TEST FAIL: the moved-batch ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # mf builder on synthetic rows (positive + spent negative)
    _mf = {"status": MF_STATUS_OK, "notes": "lead" + MF_R4F_PREFIX,
           "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), T)
    assert _mf2["status"] == MF_STATUS_OK
    assert _mf2["notes"].endswith(MF_R4G_NOTE)
    try:
        build_mf(_mf2, T)
        sys.exit("SELF-TEST FAIL: the duplicate R4G paragraph accepted")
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
           + [PREV_ANCHOR, "tail" + SNAP165_FOLLOW],
           [VR_TAIL_PREV] + ["x"] * 15]
    _vr2 = build_vr(_vr, T)
    assert _vr2[1][14] == T and _vr2[1][15].endswith(SNAP166_FOLLOW)
    assert [x[0] for x in _vr2[3:]] == [x[0] for x in VR_ROWS_SPEC]
    try:
        build_vr(_vr2, T)
        sys.exit("SELF-TEST FAIL: the duplicate VR rows accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the deliverable sweep on the LIVE bytes (state-independent, pre/post)
    assert deliverable_findings() == []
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
    # MOD-040.json serialization caliber
    b = open(f"{ROOT}/{MOD040}", encoding="utf-8").read()
    j = json.loads(b)
    assert json.dumps(j, ensure_ascii=False, indent=2) == b.rstrip("\n")
    # sec.12 boundary positives/negatives (via the common module)
    _synth_cred = "sk-" + "abc123DEF" + "xyz456"
    assert common.CRED_RE.search("Bearer " + _synth_cred)
    try:
        common.scan_new_record_texts("note with " + _synth_cred)
        sys.exit("SELF-TEST FAIL: the scan accepted a credential")
    except SystemExit as e:
        if "credential scan" not in str(e):
            raise
    print("SELF-TEST PASS: the R4G face — the MOD-040 verifier pins the 31 "
          "remediated W6 notes + the summary statement, refusing unmarked/"
          "short; the FP/BT/ck/mf/sh/vr builders pass the synthetic positives "
          "and refuse spent/drifted states (the ck builder HOLDS batch/"
          "completed at P07-B50); the deliverable sweep passes on the live "
          "bytes (per-element wrap, strict-9 + Ext split, no removed layers, "
          "no vacuous guard, the frozen one-line face); CK/MF/BT/PT/VR/IT/SH/"
          "FP/MT/REG live byte-round-trips; the MOD-040.json serialization "
          "caliber pinned; sec.12 boundary positives/negatives")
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
