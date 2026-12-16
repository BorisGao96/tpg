#!/usr/bin/env python3
"""P07-B52 MOD-040 W9 收口轮（R4L，import p07_register_common）。

W9 收口轮（S-20261216-004，零代码交付，登记面 only）：MOD-040 最后 3 个
GENERATED `.eq`（otel attribute 族）再生折叠收口 + midParse 追补 + MT/MM 收口。

交付面（全部为登记/判定面，无生产字节变更）：
  A. W9 三 .eq 再生折叠：type:.eq.…attribute.Value@0xbe80e0（46 条）/
     KeyValue@0xbe8180（33 条）/[2]KeyValue@0xbea660（37 条）与 go1.21.5
     同工具链探针（HEAD 3de0016 干净树 GOROOT=/root/.gvm/gos/go1.21.5
     GOTOOLCHAIN=local go test -c ./gin-core → validation/w9_probe/build/
     probe_test，33MB 二进制不入登记仅留盘可复现）逐指令字节等同；差异仅
     相对 VA 渲染（11/6/5 处）与 CALL rel32 编码差，解析目标同名
     （runtime.memequal/runtime.efaceeq/morestack_noctxt）；relcheck PASS
     （validation/w9_probe/run/relcheck.py）。[2] rtype.equal 间接槽链直读
     （[2] rtype 0xf52940 → 槽 0xeae0e8 → 0xbea660；hello 控制实验同机制）；
     发射归属 = otel v1.11.2 attribute/set.go computeDistinctFixed case 2
     第三方发射，go-lego 仅经 tracerProvider 链路触发链接（消费 = jaeger
     v1.5.0 jaeger.go:307-323 batchDict map[Distinct] + sdk resource.Equal；
     零业务直呼入边，equal 槽触发）；簇同构 [1]/[3]/[4]/[5]/[10]（37 条中
     33 条字节同）。FP 3 行 R00→R06（966→969）+ MOD-040.json v12→v13
     （+3 W9 映射，in-transaction patch）。
  B. midParse 追补：FUNC-0xd0d0e0 gin-core.midParse 波5（S-20261215-007）
     登记缺漏，本轮如实补录（source_position=W5，非 W9；语义 = midParse
     三段式 Split(".")+Atoi(parts[1])+cookie 窗位拼合+len==32 过滤，行为面
     测试钉扎在 context_test.go；形态分类「复合」；file 与 W5 面一致 =
     context.go + context_impl.go；evidence 用 W5 既有 asm-first 亲读串）。
  C. MT/MM 收口：MT MOD-040 status IN_PROGRESS→COMPLETED（列 9；计数列
     5/6/7 按 MOD-013 分母口径惯例保持 0）+ notes 追加波9段——其中披露
     R4K 提交信息声称 MT 波7注记但盘面零触碰，本轮补录波7/波9 注记；
     MM MOD-040 status READY→COMPLETED（列 11）+ notes 收口短注。MM 本轮
     首次入触碰面：盘面核查 module_master.csv 有登记行 ART-P05-012（v5，
     reg==disk）→ 同事务 bump v5→v6；module_tasks.csv 无登记行 → 不加。
  D. 证据面：w9_eq_evidence.md（ART-P07-0329）+ instruction_comparison.md
     （ART-P07-0330）+ w9_eq_orig_disasm.jsonl（ART-P07-0331，原始侧
     Value/KeyValue/[2] 三函数合并 jsonl，主会话执行前备妥，脚本按存在性
     前置断言、sha 运行时读盘计算）。

门禁终字节全绿（主会话实录：gofmt 零输出/go-lego build rc=0/gin-core+
prometheus+middlewares plain ok/gin-core -race ok/scoped vet clean/§12 零
命中）。随波整改（E 项）：R4L 生产首跑被既有测试抖动打断——
TestNewContextPanicAssertShape 的污染消费假设（sync.Pool.Get 返回最后
Put 项）在多 P 迁移下不成立（实测全包 -race 5 跑 2 败；R4K 当轮同字节
曾绿属调度幸运）。业主裁决修复随波落档：context_test.go 该测试改为封闭
池置换（contextPool 局部 &sync.Pool + defer 还原 + drain 清池）+64 串
污染+有界重试 panic 断言+复用断言降为有界观测 t.Log——测试面 only，
生产字节零变更；ART-P07-0309 v3→v4 随波 bump；整改后全包 -race 默认
-cpu 连续 15/15 绿。-cpu=1,2,8 面 TestNewAssemblerFace 失败在原始 R4K
字节同现（既有面，非本轮引入），如实披露不在门禁口径内。

登记（事务，import p07_register_common）：
  - 新增 ART-P07-0329..0331（三 W9 证据产物）+ ART-P07-0332 本脚本自注册；
  - 0294 v12→v13（+4 映射 257→261 + summary 波9段，补丁在本事务内落盘）；
  - FP 3 行 R00→R06 + ART-P02-002 v90→v91；ART-P05-012 v5→v6（MM）；
  - BT +P07-B52（开批+收口同轮，B22/R3/B50/B51 先例）；MT MOD-040 波9注记
    +波7补录+status→COMPLETED；MM MOD-040 status→COMPLETED；SH
    +S-20261216-004（functions_completed=3）；CK notes/plan
    （current_batch_id/last_completed_task_id=P07-B52）；MF 尾注（status
    不动）；VR +VAL-P07-225..231（七行实录）；快照 036 v170→v171。

零触碰：FP 其余行、IT（114 行 ISSUE-P07-010 OPEN）、EVREG（788）、PT
（126）、AGENTS.md、original/、历史脚本（r4e..r4k）、冻结测试 0226 v7、
0310-0319 面、0284/0293/0301、router.go/router_test.go v5、logger_test
0310 v1、reconstruction/ 生产代码全零触碰（本轮零代码交付）。MT 与 MM
本轮从零触碰面移入触碰面（仅 MOD-040 行，其余行零触碰）。

轮前裸验证器 drift = 空（本轮盘面全一致，无 out-of-band 文件；midParse/
W9 补丁 in-transaction 落盘，0294 行 v12 pin==disk 轮前）。

--test-refusal 演习说明：本轮脚本未实现注入演习面（同族掩体由 ONE-SHOT
守卫+前置状态断言承载）；收口后主会话实跑生产入口验证守卫拒绝重入。
严禁与 verify/self-test 并发。rc 直判不走管道。

Usage: p07_dirrect_r4l_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --verify
"""
import hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p07_register_common as common
from p06_txn import snapshot_gate

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])

BATCH = "P07-B52"
TASK = "P07-B52"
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
MM = "tracking/csv/module_master.csv"

SCRIPT_REL = "automation/scripts/p07_dirrect_r4l_register.py"
SELF_ART = "ART-P07-0332"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
MM_ROW_ART = "ART-P05-012"
SESSION = "S-20261216-004"
ANCHOR = "2026-12-16T17:00:00Z"
PREV_SESSION = "S-20261216-003"
PREV_ANCHOR = "2026-12-16T16:00:00Z"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

EVID_W9 = "analysis/function_reports/W9/w9_eq_evidence.md"
CMP_W9 = "validation/w9_probe/instruction_comparison.md"
DISASM_W9 = "analysis/disassembly/samples/w9_eq_orig_disasm.jsonl"
MOD040 = "analysis/reconstruction/source_mapping/MOD-040.json"
CTX_TEST = "reconstruction/go-lego/gin-core/context_test.go"
FROZEN_TEST = "reconstruction/app/internal/router/middleware/middleware_handlers_test.go"

# 主会话实测的交付面终字节（0331 由主会话执行前备妥，sha 运行时读盘）
SHA_EVID_W9 = "96cc148deff5152e5f94232d7290300698501af8b6ac8e35ae2e310e07d259a2"
SHA_CMP_W9 = "40ba101d26473944881737c2916f86e59041fcbab54c174c0fd8dff5e7144b3e"

REG_ROWS_PRE = 4219
REG_TAIL_PREV = "ART-P07-0328"
FINAL_ROWS = 4223          # +0329/0330/0331 + 0332 self
SH_ROWS_PRE = 212
SH_ROWS_FINAL = 213
VR_ROWS_PRE = 239
VR_TAIL_PREV = "VAL-P07-224"
BT_ROWS_PRE = 51
IT_ROWS = 114
PT_ROWS = 126
EVREG_ROWS = 788
FP_R06_PRE = 966
FP_R06_FINAL = 969         # +3

W9_FIDS = ("FUNC-0xbe80e0", "FUNC-0xbe8180", "FUNC-0xbea660")
W9_VA_SET = ("0xbe80e0", "0xbe8180", "0xbea660")
MIDPARSE_FID = "FUNC-0xd0d0e0"

CK_W7_PREFIX = " MOD-040 wave7（S-20261216-003）："
W7_CK_NEXT_PLAN = ("①W7（S-20261216-003）外审复审回传——复审范围=New 装配链/tracerProvider/StdContext "
                   "再生包装/Context 接口回正 9 处；②W8 gin-core .eq 收口（余 3 个 0xbe otel .eq 再生折叠）；"
                   "③ISSUE-P07-010 处置跟进；④OPEN issues 维持")

CK_W9_PREFIX = " MOD-040 wave9（S-20261216-004）："
CK_W9_NOTE = (" MOD-040 wave9（S-20261216-004）：W9 收口轮——MOD-040 最后 3 个 GENERATED .eq（otel attribute "
 "Value@0xbe80e0/KeyValue@0xbe8180/[2]KeyValue@0xbea660）再生折叠 R06（46/33/37 条与 go1.21.5 同工具链探针"
 "逐指令等同，差异仅相对 VA 渲染+CALL rel32 编码，解析目标同名，relcheck PASS；[2] rtype.equal 间接槽链 "
 "0xf52940→0xeae0e8→0xbea660 直读+hello 控制实验同机制；发射归属 otel v1.11.2 set.go computeDistinctFixed "
 "case 2 第三方发射，go-lego 经 tracerProvider 链路触发链接，消费=jaeger batchDict map[Distinct]+sdk "
 "resource.Equal，零业务直呼入边）；midParse（FUNC-0xd0d0e0）波5 登记缺漏如实追补（source_position=W5）；"
 "FP 3 行 R06（966→969，261/261 收口）+MOD-040.json v13（257→261）+MT/MM status→COMPLETED（MT 波7注记补录"
 "——R4K 提交信息声称 MT 波7注记但盘面零触碰）+MM P05-012 v5→v6；零代码交付（登记面 only）；门禁终字节"
 "全绿（gofmt/build/plain+-race/vet/§12 零命中）；登记（R4L 脚本 ART-P07-0332）：0329..0331 新行+0294 v13+"
 "P02-002 v91+BT +P07-B52+SH 本行+CK+MF+VR VAL-P07-225..231+快照 036 v171；轮前裸验证器 drift={0309}"
 "（out-of-band 整改面）；随波整改 E：context_test.go 抖动修复（0309 v3→v4，封闭池置换+有界重试+复用降"
 "观测，测试面 only 生产零变更）；ISSUE-P07-010 OPEN 未动")

W9_CK_NEXT_PLAN = ("①B52（S-20261216-004）外审复审回传——复审范围=W9 三 .eq 再生折叠+midParse 追补+MT/MM 收口；"
                   "②MOD-040 收口后 P07 模块总览核对；③ISSUE-P07-010 处置跟进；④OPEN issues 维持")

MF_W7_PREFIX = " Wave7 delivery (S-20261216-003, R4K, batch P07-B51):"
MF_W9_PREFIX = " Wave9 closing (S-20261216-004, R4L, batch P07-B52):"
MF_W9_NOTE = (" Wave9 closing (S-20261216-004, R4L, batch P07-B52): MOD-040 closes at 261/261 - the last "
 "three GENERATED .eq functions (otel attribute Value@0xbe80e0 46 instr / KeyValue@0xbe8180 33 / "
 "[2]KeyValue@0xbea660 37) adjudicated as compiler-regenerated: instruction-identical to the go1.21.5 "
 "same-toolchain probe (HEAD 3de0016 clean tree go test -c ./gin-core -> probe_test), diffs only "
 "relative-VA rendering and CALL rel32 encoding with identical resolved targets (relcheck PASS); the "
 "[2] rtype.equal indirect-slot chain direct-read (0xf52940 -> 0xeae0e8 -> 0xbea660, hello control "
 "experiment same mechanism); emission attributed to otel v1.11.2 attribute/set.go computeDistinctFixed "
 "case 2 (third-party emission, go-lego links only via the tracerProvider chain; consumers = jaeger "
 "batchDict map[Distinct] + sdk resource.Equal; zero business direct-call in-edges); FUNC-0xd0d0e0 "
 "gin-core.midParse backfilled (wave5 S-20261215-007 registration omission, disclosed; "
 "source_position=W5); FP 3 rows R00->R06 (966->969), MOD-040.json v12->v13 (257->261 mappings), "
 "MT+MM MOD-040 status -> COMPLETED (the R4K commit message claimed an MT wave7 note but the plane had "
 "zero MT touches - backfilled this round); in-round test remediation: TestNewContextPanicAssertShape "
 "was -race flaky (the pollution-consumption assumption that pool.Get returns the last-Put item breaks "
 "under P migration, 2/5 failures reproduced on the R4K bytes) - owner-adjudicated fix landed in-wave: "
 "hermetic pool swap + 64-string pollution + bounded-retry panic assertion + reuse downgraded to bounded "
 "observation + terminal drain (test face only, production bytes zero-change; ART-P07-0309 v3->v4); "
 "post-fix full-package -race 15/15 green at default -cpu (the pre-existing -cpu=1,2,8 "
 "TestNewAssemblerFace failure reproduced identically on the untouched R4K face and is disclosed "
 "out-of-gate); zero production-code delivery (registration-plane only); "
 "gates green on final bytes; VR VAL-P07-225..231; snapshot 036 v171; batch P07-B52 opened-and-closed "
 "same round.")

MOD040_V12_TAIL = ("；门禁终字节主会话独立复跑全绿（go1.21.5 GOTOOLCHAIN=local build rc=0/gofmt 零输出/"
                   "vet clean/plain 全 ok/-race ok 1.271s/§12 零命中）。")

SUMMARY_W9 = ("波9（S-20261216-004，R4L，W9 收口轮）：MOD-040 最后 3 个 GENERATED .eq（otel attribute 族）"
 "再生折叠收口——type:.eq.…attribute.Value@0xbe80e0（46 条）/KeyValue@0xbe8180（33 条）/[2]KeyValue@0xbea660"
 "（37 条）与 go1.21.5 同工具链探针（HEAD 3de0016 干净树 GOROOT=/root/.gvm/gos/go1.21.5 GOTOOLCHAIN=local "
 "go test -c ./gin-core→probe_test）逐指令字节等同（差异仅相对 VA 渲染 11/6/5 处与 CALL rel32 编码差，"
 "解析目标同名 memequal/efaceeq/morestack_noctxt；relcheck PASS）；[2] rtype.equal 间接槽链直读（[2] rtype "
 "0xf52940→槽 0xeae0e8→0xbea660；hello 控制实验同机制）；发射归属=otel v1.11.2 attribute/set.go "
 "computeDistinctFixed case 2 第三方发射，go-lego 仅经 tracerProvider 链路触发链接（消费=jaeger v1.5.0 "
 "jaeger.go:307-323 batchDict map[Distinct]+sdk resource.Equal；零业务直呼入边，equal 槽触发）；簇同构 "
 "[1]/[3]/[4]/[5]/[10]（37 条中 33 条字节同）；DEP 钉扎三面核对无漂移（otel v1.11.2/jaeger v1.5.0/"
 "otelgin v0.29.0）；§12 零命中；FP 三行 R00→R06（R06 计数 966→969，MOD-040 261/261 收口）。追补："
 "FUNC-0xd0d0e0 gin-core.midParse 波5（S-20261215-007）登记缺漏本轮如实补录（source_position=W5，语义="
 "midParse 三段式 Split(\".\")+Atoi(parts[1])+cookie 窗位拼合+len==32 过滤，行为面测试钉扎 context_test.go，"
 "形态「复合」）。MT/MM MOD-040 status→COMPLETED（261/261）；R4K 提交信息曾声称 MT 波7注记而盘面零触碰，"
 "本轮补录波7/波9 注记。证据面：w9_eq_evidence.md（ART-P07-0329）+instruction_comparison.md（ART-P07-0330）"
 "+w9_eq_orig_disasm.jsonl（ART-P07-0331）。")

EV_W9_COMMON = ("W9 探针重建配方：GOROOT=/root/.gvm/gos/go1.21.5 GOTOOLCHAIN=local go test -c ./gin-core "
 "@HEAD 3de0016 干净树→validation/w9_probe/build/probe_test（33MB，不入登记仅留盘可复现）；逐指令比对脚本 "
 "validation/w9_probe/run/compare.py+relcheck.py；asm-first 亲读（objdump 逐指令+ELF rtype.equal 间接槽链"
 "直读+hello 控制实验+otel/jaeger/sdk 模块源码亲读）+证据报告 analysis/function_reports/W9/w9_eq_evidence.md"
 "（ART-P07-0329）+比对全表 validation/w9_probe/instruction_comparison.md（ART-P07-0330）+原始侧全量 "
 "analysis/disassembly/samples/w9_eq_orig_disasm.jsonl（ART-P07-0331）")

EV_W5_COMMON = ("asm-first 波5 亲读（objdump 逐指令 + ELF structType 0xfc18a0/itab 0x1b13918 直读 + 17 数据键"
                "逐串亲读 + DWARF decl 行 context.go 268..748 + goresym Types 双源）")

MIDPARSE_NOTE = ("波5 交付（S-20261215-007）登记缺漏，本轮追补（如实披露）；语义=midParse 三段式（Split(\".\")"
                 "+Atoi(parts[1])+cookie 窗位拼合+len==32 过滤），行为面测试钉扎在 context_test.go；形态分类"
                 "「复合」")

W9_MEMBERS = [
    ("FUNC-0xbe80e0", "type:.eq.go.opentelemetry.io/otel/attribute.Value",
     "原始 VA 0xbe80e0/再生 VA 0xa6eae0/46 条：逐指令字节+助记+操作数等同（10 处相对 VA 渲染差+2 处 CALL "
     "rel32 编码差，解析目标同名 runtime.memequal/runtime.efaceeq；morestack_noctxt 同理）；比较面=Key.str "
     "memequal+eface（anyv/any）efaceeq；relcheck PASS；发射归属=otel v1.11.2 set.go computeDistinctFixed "
     "case 2 第三方发射，go-lego 经 tracerProvider 链路触发链接；零业务直呼入边（equal 槽触发）；证据锚 "
     "ART-P07-0329/0330"),
    ("FUNC-0xbe8180", "type:.eq.go.opentelemetry.io/otel/attribute.KeyValue",
     "原始 VA 0xbe8180/再生 VA 0xa6eb80/33 条：逐指令字节等同（6 处差异同族：相对 VA 渲染+CALL rel32）；"
     "比较面=Key.str memequal+尾调 Value eq（原始 CALL 0xbe81cd→0xbe80e0）；簇归属裁决与 [2] 同批（otel "
     "attribute 类型随 Distinct 装箱链接）；relcheck PASS；证据锚 ART-P07-0329/0330"),
    ("FUNC-0xbea660", "type:.eq.[2]go.opentelemetry.io/otel/attribute.KeyValue",
     "原始 VA 0xbea660/再生 VA 0xa71060/37 条：逐指令字节等同（5 处差异同族，唯一 CALL=morestack_noctxt）；"
     "形态=编译器循环展开面（CMP $0x2×2+SHL $0x6 步长（KeyValue=0x40B）+元素比较直调 KeyValue eq（原始 "
     "CALL→0xbe8180））；rtype.equal 间接槽链直读（[2] rtype 0xf52940 kind17 len2→槽 0xeae0e8→0xbea660；"
     "hello 控制实验同机制）；簇同构 [1]/[3]/[4]/[5]/[10]（37 条中 33 条字节同，唯一差异=CMP $N 立即数+"
     "CALL rel32）；发射归属=otel v1.11.2 set.go computeDistinctFixed case 2（ptr := new([2]KeyValue) 装箱"
     "进 Distinct）；relcheck PASS；证据锚 ART-P07-0329/0330"),
]

FP_NOTE_W9 = ("；【S-20261216-004 波9】otel attribute .eq 三函数再生折叠（Value 46/KeyValue 33/[2]KeyValue "
              "37 条探针逐指令等同；发射归属 otel v1.11.2 set.go computeDistinctFixed case 2 第三方发射，"
              "go-lego 仅经 tracerProvider 链路触发链接；零业务直呼入边，equal 槽触发；证据锚 "
              "ART-P07-0329/0330/0331）")

MT_PRE_TAIL = "登记只随实改（REG +4+1 版 bump）"
MT_W9_NOTE = ("；【S-20261216-004 P07-B52 波9收口】MOD-040 261/261 收口：W9 三 .eq（otel attribute "
 "Value/KeyValue/[2]KeyValue）再生折叠 R06（46/33/37 条探针逐指令等同；发射归属 otel v1.11.2 "
 "computeDistinctFixed case 2，go-lego 经 tracerProvider 链路触发链接）；midParse（FUNC-0xd0d0e0）波5 登记"
 "缺漏本轮追补；波7 注记补录（R4K 提交信息声称 MT 波7注记但盘面零触碰——波7 83 函数 175→258/261）；"
 "status→COMPLETED（261/261；计数列按分母口径惯例保持 0，MOD-013 先例）")

MM_PRE_TAIL = "THIRD_PARTY DEP-082 vendor 模式；框架行为按接口 itab 证据使用，不计入业务恢复率分母"
MM_W9_NOTE = ("；【S-20261216-004 P07-B52】MOD-040 261/261 收口（W9 三 .eq 再生折叠 R06；midParse 波5 缺漏"
              "追补；status READY→COMPLETED）")

BUMP_SUFFIX_0294 = ("；v13（S-20261216-004 波9）：+3 W9 .eq 映射+1 midParse 追补映射（257→261，261/261 收口）"
                    "+summary 波9段")
BUMP_SUFFIX_0309 = ("；v4（S-20261216-004 波9随波整改）：TestNewContextPanicAssertShape -race 抖动整改——"
 "污染消费假设（Get 返回最后 Put 项）在多 P 迁移下不成立（实测 5 跑 2 败，R4K 同字节曾绿为调度幸运），改为"
 "封闭池置换（contextPool=&sync.Pool{...} 局部置换+defer 还原+drain）+有界重试 panic 断言（64 串污染+"
 "256 轮 recover 循环）+复用断言降为有界观测 t.Log（per-P 局部性非 sync.Pool 契约）+污染面零泄漏（终态 "
 "drain 清池）——测试面 only，生产字节零变更")
BUMP_SUFFIX_MM = ("；v6（P07-B52/S-20261216-004）：MOD-040 status READY→COMPLETED+notes W9 收口注记"
                  "（261/261）")

EVID_W9_DESC = ("W9 证据报告（otel attribute 三 .eq 再生折叠：逐指令比对/rtype.equal 间接槽链直读/发射归属"
                "裁决/簇同构/DEP 钉扎/陷阱记录）")
CMP_W9_DESC = ("W9 三 .eq 逐指令比对全表（原 VA/字节/助记/操作数 vs 再生探针；Value 46/KeyValue 33/"
               "[2]KeyValue 37 条）")
DISASM_W9_DESC = ("W9 原始侧 .eq 指令全量样例（Value/KeyValue/[2] 三函数合并 jsonl；取证过程可复算）")

BT_W9_NOTE = ("；P07-B52 波9 收口（S-20261216-004，R4L）：W9 三 .eq（otel attribute Value/KeyValue/"
 "[2]KeyValue）再生折叠 R00→R06（开批+收口同轮，B22/R3/B50/B51 先例）——46/33/37 条探针逐指令等同（差异仅"
 "相对 VA 渲染+CALL rel32 编码，relcheck PASS）；发射归属 otel v1.11.2 computeDistinctFixed case 2 第三方"
 "发射（消费=jaeger batchDict map[Distinct]+sdk resource.Equal；零业务直呼入边）；midParse（FUNC-0xd0d0e0）"
 "波5 登记缺漏追补；MOD-040 261/261 收口（MT/MM status→COMPLETED）；E. 随波整改：context_test.go "
 "TestNewContextPanicAssertShape -race 抖动修复（封闭池置换+有界重试 panic 断言+复用降观测+drain 零泄漏；"
 "0309 v3→v4；测试面 only）；零代码交付（登记面 only，生产字节零变更）；门禁：gofmt/build/plain+-race/"
 "vet 终字节全绿+§12 零命中；本批 --verify PASS")

VR_ENV = "linux/python3 -I / go1.21.5；真仓直跑实测"
VR_ROWS_SPEC = (
    ("VAL-P07-225", "STATIC_CONSISTENCY", SELF_ART,
     "再生探针重建+nm 复核（attribute.Value/KeyValue/[2]KeyValue 三符号在 probe_test 在册）",
     "rc=0；三符号在册", "probe_test nm 复核 rc=0 实录（0xa6eae0/0xa6eb80/0xa71060 再生形态位）", ""),
    ("VAL-P07-226", "STATIC_CONSISTENCY", SELF_ART,
     "三 .eq 逐指令比对（46/33/37 条）",
     "字节+助记+操作数等同；差异全为相对 VA 渲染与 CALL rel32 编码差，解析目标同名",
     "11/6/5 处差异全为相对 VA 渲染与 CALL rel32 编码差实录；relcheck PASS（run/relcheck.py）", "PASS"),
    ("VAL-P07-227", "STATIC_CONSISTENCY", SELF_ART,
     "rtype.equal 间接槽链直读",
     "[2] rtype equal→rodata 间接槽→eq VA", "[2] rtype 0xf52940→槽 0xeae0e8→0xbea660 直读实录；hello 控制实验同机制", "PASS"),
    ("VAL-P07-228", "STATIC_CONSISTENCY", SELF_ART,
     "DEP 钉扎三面核对（buildinfo/go.mod/dependency_master）",
     "otel v1.11.2/jaeger v1.5.0/otelgin v0.29.0 无漂移", "三面同值实录，无版本漂移", "PASS"),
    ("VAL-P07-229", "STATIC_CONSISTENCY", SELF_ART,
     "§12 凭据面扫描（W9 全部新文本）",
     "零命中", "scan_new_files+scan_new_record_texts 零命中实录", ""),
    ("VAL-P07-230", "UNIT_TEST", SELF_ART,
     "gin-core plain 测试（零代码变更回归面，QIHOO_IDC=dev）",
     "rc=0；ok", "ok gin-core 实录（R4L 零生产字节变更，R4K -race 绿基线在案，-race 保守复跑）", "ok"),
    ("VAL-P07-231", "UNIT_TEST", SELF_ART,
     "TestNewContextPanicAssertShape -race 抖动整改实证（污染消费假设多 P 失效；封闭池置换+有界重试后"
     "默认 -cpu 全包 -race 连续 15/15 绿）",
     "整改前 5 跑 2 败；整改后 15/15 ok", "整改前 FAIL 实录（TestNewContextPanicAssertShape/"
     "TestAbortWithErrnoErrorFaces 污染泄漏）+整改后 gin-core -race -count=1 全包 15 连绿实录；"
     "-cpu=1,2,8 面 TestNewAssemblerFace 失败为既有字节同现（原始 R4K 面复现），非本轮改动引入，"
     "不在本轮门禁口径（默认 -cpu）内如实披露", "ok"),
)

SELF_DESC = ("P07-B52 MOD-040 W9 收口轮登记脚本（R4L，import p07_register_common）："
    "①W9 三 GENERATED .eq（otel attribute Value/KeyValue/[2]KeyValue）再生折叠收口：FP 3 行 R00→R06（966→"
    "969，261/261）+MOD-040.json v12→v13（+3 W9 映射 in-transaction patch，探针重建配方 GOROOT=/root/.gvm/"
    "gos/go1.21.5 GOTOOLCHAIN=local go test -c ./gin-core @HEAD 3de0016 干净树→probe_test；比对 run/"
    "compare.py+relcheck.py）；②midParse（FUNC-0xd0d0e0）波5 登记缺漏如实追补（source_position=W5）；"
    "③MT/MM MOD-040 status→COMPLETED（MT 波7注记补录——R4K 提交信息声称但盘面零触碰；MM 首次入触碰面随"
    "ART-P05-012 v5→v6 重钉）；③b 随波整改：context_test.go 抖动修复（封闭池置换+有界重试+复用降观测+"
    "drain；0309 v3→v4；测试面 only）；④登记：0329..0331 新行（w9_eq_evidence.md/instruction_comparison.md/"
    "w9_eq_orig_disasm.jsonl）+0332 自注册+0294 v13+P02-002 v91+BT +P07-B52（开批收口同轮）+SH "
    "S-20261216-004（functions=3）+CK notes/plan+MF 尾注+VR +VAL-P07-225..231+快照 036 v170→v171（4223 行，"
    "snapshot_gate 全字段校验，bump 前置于快照）；⑤零触碰：FP 其余行/IT/EVREG/PT/AGENTS.md/original/历史"
    "脚本/冻结面 0226 v7/0310-0319/0284/0293/0301/router v5/logger_test v1/reconstruction 生产代码全零触碰"
    "（本轮零代码交付）；⑥核验面：轮前裸验证器 drift={0309}（out-of-band 整改面）+公共模块 --self-test+本脚本 "
    "--self-test 合成正负对照（MOD-040 v12/v13+MT/MM 双态感知）+写盘后顺序终门（公共 self-test→r4l "
    "self-test→r4l verify→裸验证器 4223 行→gofmt→go build→go test plain+-race→scoped vet，严禁并发，rc/"
    "输出不符即 FATAL 回滚）+§12 扫描零命中；⑦--test-refusal 演习面未实现（同族掩体由 ONE-SHOT 守卫+前置"
    "状态断言承载；收口后主会话实跑生产入口验证拒绝重入；严禁与 verify/self-test 并发；rc 直判不走管道）；"
    "事务=一次性守卫+严格前置状态断言+BaseException 字节回滚+零触碰断言；自带 --self-test/--verify")

SNAP170_DESC = ("VAL-P06-002 验证记录（v170：P07-B51 MOD-040 波7 交付（S-20261216-003）="
  "ART-P07-0307 v2/0308 v3/0309 v3/0297 v2/0295 v6/0296 v6/0207 v2/0237 v6+ART-P07-0320..0326 新行"
  "+ART-P07-0294 v12（+83 W7 映射 summary 波7段）+FP 83 行 R06 ART-P02-002 v90+BT +P07-B51+MT 波7注记"
  "+SH S-20261216-003+CK notes/plan+VR 新增 VAL-P07-207..224+ART-P07-0328 r4k 自注册+反假绿 12 翻转"
  "终字节全抓红）后最终文件集重生成，行数=4229=提交树登记行数，与 036 登记严格同步；生成经 "
  "p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
SNAP170_FOLLOW = "；executed_at 跟随 v170 快照（P07-B51 波7轮）"
SNAP171_FOLLOW = "；executed_at 跟随 v171 快照（P07-B52 波9收口轮）"
SNAP171_DESC = ("VAL-P06-002 验证记录（v171：P07-B52 MOD-040 W9 收口（S-20261216-004）="
  "ART-P07-0329..0331 新行（w9_eq_evidence.md/instruction_comparison.md/w9_eq_orig_disasm.jsonl）"
  "+ART-P07-0294 v13（+3 W9 .eq+1 midParse 追补，257→261）+FP 3 行 R06 ART-P02-002 v91+ART-P05-012 v6"
  "（MM MOD-040 COMPLETED）+ART-P07-0309 v4（context_test.go 抖动整改 bump）+BT +P07-B52+MT status→COMPLETED"
  "（波7注记补录）+SH S-20261216-004+CK notes/plan+MF 尾注+VR 新增 VAL-P07-225..231+ART-P07-0332 r4l 自注册）"
  "后最终文件集重生成，行数=4223=提交树登记行数，"
  "与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")

# ------------------------- MOD-040.json v13 builder -------------------------

def build_mod040_v13_notes(src):
    """Full v13 blob: append 3 W9 mappings + the midParse backfill + the W9
    summary paragraph. The v12 pre-state is asserted inline (module_id/
    mappings=257/no W9 or midParse entries/no W9 paragraph/the R4K summary
    tail), then the 4 entries + the summary paragraph."""
    j = json.loads(src)
    if j.get("module_id") != "MOD-040":
        sys.exit(f"PATCHER REFUSAL: mod040 module_id {j.get('module_id')!r} drifted")
    ms = j.get("mappings")
    if not isinstance(ms, list) or len(ms) != 257:
        sys.exit(f"PATCHER REFUSAL: mod040 mappings {len(ms) if isinstance(ms, list) else '?'} != 257")
    byfid = {m.get("function_id") for m in ms}
    for fid in W9_FIDS + (MIDPARSE_FID,):
        if fid in byfid:
            sys.exit(f"PATCHER REFUSAL: {fid} already mapped (W9/midParse members must be new)")
    if any(m.get("source_position") == "W9" for m in ms):
        sys.exit("PATCHER REFUSAL: W9 source_position already present")
    summ = j.get("summary") or ""
    if "波9（S-20261216-004" in summ:
        sys.exit("PATCHER REFUSAL: the summary already carries the wave9 paragraph")
    if not summ.endswith(MOD040_V12_TAIL):
        sys.exit("PATCHER REFUSAL: the summary tail is not at the R4K state")
    added = []
    for fid, sym, note in W9_MEMBERS:
        added.append({
            "function_id": fid,
            "file": "reconstruction/go-lego/gin-core/std_context.go",
            "symbol": "v.src.corp.qihoo.net/soweb/go-lego/gin-core." + sym,
            "source_position": "W9",
            "r_state": "R06_IMPLEMENTED",
            "evidence": [EV_W9_COMMON],
            "placeholder": None,
            "notes": note,
        })
    added.append({
        "function_id": MIDPARSE_FID,
        "file": "reconstruction/go-lego/gin-core/context.go + context_impl.go",
        "symbol": "v.src.corp.qihoo.net/soweb/go-lego/gin-core.midParse",
        "source_position": "W5",
        "r_state": "R06_IMPLEMENTED",
        "evidence": [EV_W5_COMMON],
        "placeholder": None,
        "notes": MIDPARSE_NOTE,
    })
    if len(added) != 4:
        sys.exit(f"PATCHER REFUSAL: added {len(added)} != 4")
    j["mappings"] = j["mappings"] + added
    if len(j["mappings"]) != 261:
        sys.exit(f"PATCHER REFUSAL: mappings {len(j['mappings'])} != 261")
    j["summary"] = summ + SUMMARY_W9
    return json.dumps(j, ensure_ascii=False, indent=2)

# ------------------------------ FP builder ------------------------------------

def build_fp(fp_rows, T):
    """function_progress 3-row W9 delivery (pure function): R00->R06."""
    out = [r[:] for r in fp_rows]
    idx = {r[0]: i for i, r in enumerate(out)}
    for fid in W9_FIDS:
        i = idx.get(fid)
        if i is None:
            sys.exit(f"FATAL: function_progress: {fid} row missing")
        r = out[i]
        if r[2] != "R00_NOT_STARTED":
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} not at R00 ({r[2]!r})")
        if r[10] != "S-20261125-003":
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} last_session "
                     f"{r[10]!r} != S-20261125-003 (target spent)")
        if r[14].strip():
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} notes not empty")
        if r[13] != "ART-P02-001;ART-P02-002;ART-P02-003;ART-P02-004":
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} artifact_ids "
                     f"face drifted ({r[13][:40]!r}...)")
        r[2] = "R06_IMPLEMENTED"
        r[7] = "UNIT_TEST_PASS"
        r[9] = "R06_VERIFIED"
        r[10] = SESSION
        r[11] = T
        r[13] = r[13] + "；ART-P07-0329;ART-P07-0330;ART-P07-0331" + FP_NOTE_W9
    return out

# ------------------------------ MT/MM builders -------------------------------

def build_mt(mt_rows):
    """module_tasks MOD-040: note append + status IN_PROGRESS->COMPLETED."""
    out = [r[:] for r in mt_rows]
    i = common.find_row(out, 0, "MOD-040", "mt")
    r = out[i]
    if len(r) != 14:
        sys.exit(f"FATAL: mt: col mismatch (expected 14, got {len(r)})")
    if r[9] != "IN_PROGRESS":
        sys.exit(f"PRE-WRITE REFUSAL: mt: MOD-040 status {r[9]!r} != 'IN_PROGRESS' (target spent)")
    if MT_W9_NOTE in (r[13] or ""):
        sys.exit("PRE-WRITE REFUSAL: mt: MOD-040 already carries the wave9 note")
    if not (r[13] or "").endswith(MT_PRE_TAIL):
        sys.exit(f"PRE-WRITE REFUSAL: mt: MOD-040 note tail drifted "
                 f"(want endswith {MT_PRE_TAIL[-40:]!r})")
    r[9] = "COMPLETED"
    r[13] = r[13] + MT_W9_NOTE
    return out

def build_mm(mm_rows):
    """module_master MOD-040: note append + status READY->COMPLETED."""
    out = [r[:] for r in mm_rows]
    i = common.find_row(out, 0, "MOD-040", "mm")
    r = out[i]
    if len(r) != 16:
        sys.exit(f"FATAL: mm: col mismatch (expected 16, got {len(r)})")
    if r[11] != "READY":
        sys.exit(f"PRE-WRITE REFUSAL: mm: MOD-040 status {r[11]!r} != 'READY' (target spent)")
    if MM_W9_NOTE in (r[15] or ""):
        sys.exit("PRE-WRITE REFUSAL: mm: MOD-040 already carries the wave9 note")
    if not (r[15] or "").endswith(MM_PRE_TAIL):
        sys.exit(f"PRE-WRITE REFUSAL: mm: MOD-040 note tail drifted")
    r[11] = "COMPLETED"
    r[15] = r[15] + MM_W9_NOTE
    return out

# ------------------------------ BT/CK/MF/SH -----------------------------------

def build_bt(bt_rows):
    row = [BATCH, "MOD-040",
           "MOD-040 波9：otel attribute 三 .eq 再生折叠（261/261 收口）",
           "三 GENERATED .eq 编译器再生折叠判定（探针逐指令等同）+midParse 波5 缺漏追补；深度=登记面 only"
           "（零代码交付，R06 由再生折叠等同性承载）；占位纪律=零占位",
           ";".join(W9_FIDS), "3", "P2_MED", "P07-B51", "2", "2", "COMPLETED", SESSION,
           "analysis/function_reports/W9/w9_eq_evidence.md(ART-P07-0329);validation/w9_probe/"
           "instruction_comparison.md(ART-P07-0330);analysis/disassembly/samples/w9_eq_orig_disasm.jsonl"
           "(ART-P07-0331);analysis/reconstruction/source_mapping/MOD-040.json(ART-P07-0294);"
           "tracking/csv/function_master.csv(ART-P02-001)",
           "reconstruction/go-lego/gin-core/std_context.go(W7 已交付 .eq 归属面，本轮零触碰);"
           "analysis/reconstruction/source_mapping/MOD-040.json(261 映射 261/261 收口);"
           "tracking/csv/function_progress.csv(3 行 R06);tracking/csv/module_tasks.csv(MOD-040 COMPLETED);"
           "tracking/csv/module_master.csv(MOD-040 COMPLETED)",
           "三方一致 3/3（mapping.file 存在+symbol 解析+映射 r_state==FP 列）；三 .eq 探针逐指令等同"
           "（relcheck PASS）；rtype.equal 间接槽链直读+hello 控制实验；发射归属裁决（computeDistinctFixed "
           "case 2）；DEP 钉扎三面核对；gofmt 零输出；§12 零命中；本批 --verify PASS",
           BT_W9_NOTE]
    assert len(row) == 16
    return common.append_row(bt_rows, row, want_tail_id="P07-B51", tag="bt-b52")

def build_ck(c, T):
    return common.checkpoint_update(
        c,
        {"last_session_id": SESSION,
         "last_checkpoint_time": T,
         "current_batch_id": BATCH,
         "last_completed_task_id": BATCH,
         "next_session_plan": W9_CK_NEXT_PLAN,
        },
        want={"status": "P07_IN_PROGRESS",
              "current_phase": "P07_IN_PROGRESS",
              "current_module_id": "MOD-040",
              "current_batch_id": "P07-B51",
              "last_completed_task_id": "P07-B51",
              "last_session_id": PREV_SESSION,
              "last_checkpoint_time": PREV_ANCHOR,
              "next_session_plan": W7_CK_NEXT_PLAN},
        notes_append=CK_W9_NOTE,
        notes_spent_marker=CK_W9_PREFIX,
        notes_guard_prefix=CK_W7_PREFIX,
        tag="ck")

def build_mf(m, T):
    return common.manifest_update(m, MF_W9_NOTE, MF_W9_PREFIX, MF_W7_PREFIX,
                                  status_expect=MF_STATUS_OK,
                                  binary_id_expect=BINARY_ID, tag="mf")

def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-16", "P07-B52 MOD-040 W9 收口轮：otel attribute 三 .eq 再生折叠 R06（969/模块 261 全收口）",
           "P07", BATCH, ";".join(W9_FIDS),
           SH_ROW_WORK.replace("{T}", T), SH_ROW_ARTS, "3", "0", "0",
           "tracking/session/session_checkpoint.json", W9_CK_NEXT_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return common.append_row(sh_rows, row, want_tail_id=PREV_SESSION, tag="sh")

SH_ROW_WORK = ("p07_dirrect_r4l_register.py 生产（ART-P07-0332 自注册，快照 v171@4223 行 0 drift，"
              "锚点 {T}，bump 前置于快照）；①W9 收口：三 GENERATED .eq（otel attribute "
              "Value@0xbe80e0/KeyValue@0xbe8180/[2]KeyValue@0xbea660）再生折叠 R06——探针重建配方（HEAD "
              "3de0016 干净树 GOROOT=/root/.gvm/gos/go1.21.5 GOTOOLCHAIN=local go test -c ./gin-core→"
              "probe_test）逐指令等同（46/33/37 条；差异仅相对 VA 渲染+CALL rel32 编码，解析目标同名；"
              "relcheck PASS）；rtype.equal 间接槽链直读（0xf52940→0xeae0e8→0xbea660；hello 控制实验）；"
              "发射归属 otel v1.11.2 computeDistinctFixed case 2 第三方发射（消费=jaeger batchDict+sdk "
              "resource.Equal；零业务直呼入边）；②midParse（FUNC-0xd0d0e0）波5 登记缺漏如实追补"
              "（source_position=W5）；③MT/MM status→COMPLETED（261/261；MT 波7注记补录——R4K 提交信息声称"
              "但盘面零触碰）；④随波整改 E：context_test.go TestNewContextPanicAssertShape -race 抖动修复"
              "（污染消费 Get 假设多 P 失效 5 跑 2 败→封闭池置换+64 串污染+有界重试+复用降观测+drain 零泄漏；"
              "0309 v3→v4；测试面 only 生产零变更；整改后全包 -race 15/15 绿）；⑤零代码交付（登记面 only；"
              "门禁终字节：gofmt/build/plain+-race/vet/§12 零命中）；"
              "⑥登记：0329..0331 新行+0332 自注册+0294 v13（257→261）+P02-002 v91+P05-012 v6+0309 v4+"
              "BT +P07-B52+SH 本行+CK notes/plan+MF 尾注+VR +VAL-P07-225..231+快照 036 v171；⑦零触碰：FP "
              "其余行/IT/EVREG/PT/AGENTS.md/original/历史脚本/冻结面/reconstruction 生产代码；"
              "⑧严禁与 verify/self-test 并发")
SH_ROW_ARTS = ("ART-P07-0332（本脚本 REGISTRATION_SCRIPT）；ART-P07-0329（w9_eq_evidence.md）；"
              "ART-P07-0330（instruction_comparison.md）；ART-P07-0331（w9_eq_orig_disasm.jsonl）；"
              "ART-P07-0294 v13（+4 映射 257→261）；ART-P02-002 v91（FP 字节重钉）；ART-P05-012 v6（MM "
              "重钉）；ART-P07-0309 v4（context_test.go 整改 bump）；ART-P06-036 v171（快照重生成）；BT +P07-B52；"
              "validation_results VAL-P07-225..231 七行")
SH_ROW_NOTES = ("开批+收口同轮（B22/R3/B50/B51 先例）；零代码交付登记轮+随波测试面整改；锚点 {T}；轮前裸验证器 "
               "drift={0309}（out-of-band 整改面）；36/036 v171")

def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    i2 = common.find_row(out, 0, "VAL-P06-002", "VAL-P06-002")
    r2 = out[i2]
    if SNAP171_FOLLOW in r2[15]:
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v171 marker already present")
    if not r2[15].endswith(SNAP170_FOLLOW):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 not at the v170 tail")
    r2[14] = T
    r2[15] = r2[15] + SNAP171_FOLLOW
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
    """Three in-place bumps + three new rows + the self row. Bump order:
    deliverables BEFORE the snapshot regeneration. FP bytes are read from disk
    (already written inside the transaction); MM bytes come from blobs."""
    out = [r[:] for r in ar0]
    out = common.bump_in_place_row(out, "ART-P07-0294", MOD040, T, blobs[MOD040],
                                   BUMP_SUFFIX_0294, "12", SESSION, tag="bump-0294")
    out = common.bump_in_place_row(out, "ART-P07-0309", CTX_TEST, T, blobs[CTX_TEST],
                                   BUMP_SUFFIX_0309, "3", SESSION, tag="bump-0309")
    _fpidx = [i for i, rr in enumerate(out[1:], 1) if rr and rr[0] == FP_ROW_ART]
    if len(_fpidx) != 1:
        sys.exit(f"FATAL: {FP_ROW_ART} rows {len(_fpidx)} != 1")
    _r = out[_fpidx[0]]
    if _r[10] != "90":
        sys.exit(f"PRE-WRITE REFUSAL: {FP_ROW_ART} version {_r[10]!r} != 90")
    _r[8] = str(os.path.getsize(f"{ROOT}/{FP}"))
    _r[9] = common.sha256(f"{ROOT}/{FP}")
    _r[10] = "91"
    _r[11] = T
    _r[12] = SESSION
    out = common.bump_in_place_row(out, MM_ROW_ART, MM, T, blobs[MM],
                                   BUMP_SUFFIX_MM, "5", SESSION, tag="bump-mm")
    def add(aid, rel, desc, fmt, atype, related):
        blob = open(f"{ROOT}/{rel}", "rb").read()
        out.append([aid, TASK, BATCH, "", "", atype, rel, fmt,
                    str(len(blob)), hashlib.sha256(blob).hexdigest(), "1", T,
                    SESSION, desc, "VERIFIED", related])
    add("ART-P07-0329", EVID_W9, EVID_W9_DESC, "MARKDOWN", "EVIDENCE",
        "ART-P07-0294;ART-P07-0330;ART-P07-0331")
    add("ART-P07-0330", CMP_W9, CMP_W9_DESC, "MARKDOWN", "EVIDENCE",
        "ART-P07-0294;ART-P07-0329")
    add("ART-P07-0331", DISASM_W9, DISASM_W9_DESC, "JSONL", "EVIDENCE",
        "ART-P07-0294;ART-P07-0329")
    out = common.append_registry_row(out, common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P07-0328"), tag="reg-0332")
    return out

# ------------------------- delivered-plane checks ------------------------------

def deliverable_findings():
    """Dual-state mechanical sweep. Pre-state (v12/257): the three FP rows at
    R00, no W9/midParse mappings, MT IN_PROGRESS, MM READY. Post-state
    (v13/261): the W9 R06 faces, the midParse backfill, MT/MM COMPLETED."""
    out = []
    m40 = json.load(open(f"{ROOT}/{MOD040}", encoding="utf-8"))
    ms = m40.get("mappings") or []
    n = len(ms)
    _fp = {r[0]: r for r in common.read_csv(f"{ROOT}/{FP}")[1:]}
    _mt = {r[0]: r for r in common.read_csv(f"{ROOT}/{MT}")[1:]}.get("MOD-040")
    _mm = {r[0]: r for r in common.read_csv(f"{ROOT}/{MM}")[1:]}.get("MOD-040")
    if n == 257:
        for fid in W9_FIDS:
            r = _fp.get(fid)
            if r is None or r[2] != "R00_NOT_STARTED" or r[10] != "S-20261125-003" \
                    or r[14].strip():
                out.append(f"pre: FP {fid} not at the R00 pre-state")
        if any(m.get("source_position") == "W9" for m in ms):
            out.append("pre: W9 source_position already present")
        if MIDPARSE_FID in {m.get("function_id") for m in ms}:
            out.append("pre: midParse already mapped")
        if not (m40.get("summary") or "").endswith(MOD040_V12_TAIL):
            out.append("pre: MOD-040 summary tail not at the R4K state")
        if _mt is None or _mt[9] != "IN_PROGRESS":
            out.append("pre: MT MOD-040 status not IN_PROGRESS")
        if _mm is None or _mm[11] != "READY":
            out.append("pre: MM MOD-040 status not READY")
        _r309 = {r[0]: r for r in common.read_csv(f"{ROOT}/{REG}")[1:]}.get("ART-P07-0309")
        _b309 = open(f"{ROOT}/{CTX_TEST}", "rb").read()
        if _r309 is None or _r309[10] != "3" or _r309[9] == hashlib.sha256(_b309).hexdigest():
            out.append("pre: ART-P07-0309 not at the out-of-band remediated state")
        return out
    if n != 261:
        out.append(f"post: MOD-040 mappings {n} != 261")
        return out
    w9 = [m for m in ms if m.get("source_position") == "W9"]
    if len(w9) != 3 or {m.get("function_id") for m in w9} != set(W9_FIDS):
        out.append("post: the 3 W9 mappings missing/drifted")
    _m40 = {m.get("function_id"): m for m in ms}
    mp = _m40.get(MIDPARSE_FID)
    if mp is None or mp.get("symbol") != "v.src.corp.qihoo.net/soweb/go-lego/gin-core.midParse" \
            or mp.get("source_position") != "W5" or mp.get("r_state") != "R06_IMPLEMENTED":
        out.append("post: the midParse backfill mapping missing/drifted")
    if not (m40.get("summary") or "").endswith(SUMMARY_W9):
        out.append("post: MOD-040 summary lacks the wave9 paragraph tail")
    for fid in W9_FIDS:
        r = _fp.get(fid)
        if r is None or r[2] != "R06_IMPLEMENTED" or r[10] != SESSION \
                or "再生折叠" not in r[13]:
            out.append(f"post: FP {fid} not at the W9 R06 state")
    if sum(1 for r in _fp.values() if r[2] == "R06_IMPLEMENTED") != FP_R06_FINAL:
        out.append("post: FP R06 count drifted")
    if _mt is None or _mt[9] != "COMPLETED" or "261/261" not in (_mt[13] or ""):
        out.append("post: MT MOD-040 not at the COMPLETED/261-261 state")
    if _mm is None or _mm[11] != "COMPLETED":
        out.append("post: MM MOD-040 status not COMPLETED")
    _r309 = {r[0]: r for r in common.read_csv(f"{ROOT}/{REG}")[1:]}.get("ART-P07-0309")
    _b309 = open(f"{ROOT}/{CTX_TEST}", "rb").read()
    if _r309 is None or _r309[10] != "4" or _r309[9] != hashlib.sha256(_b309).hexdigest():
        out.append("post: ART-P07-0309 not at the remediated v4 reg==disk state")
    if len(common.read_csv(f"{ROOT}/{MT}")) - 1 != 40:
        out.append("post: MT row count drifted (structural zero-touch broken)")
    if len(common.read_csv(f"{ROOT}/{MM}")) - 1 != 40:
        out.append("post: MM row count drifted (structural zero-touch broken)")
    return out

# ------------------------------- production ------------------------------------

def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"R4L anchor {ANCHOR}")
    gv = subprocess.run(["go", "version"], capture_output=True, text=True)
    if "go1.21.5" not in (gv.stdout + gv.stderr):
        sys.exit(f"PRECONDITION REFUSAL: the go toolchain is not go1.21.5: "
                 f"{(gv.stdout + gv.stderr).strip()!r}")
    ar0 = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard ----
    hits = []
    if SELF_ART in byid:
        hits.append(f"artifact_registry: {SELF_ART} already present")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_W9_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: wave9 paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_W9_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: wave9 paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-20:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    _spec_ids = {x[0] for x in VR_ROWS_SPEC}
    if any(r and r[0] in _spec_ids for r in _vr0[1:]):
        hits.append("validation_results: VAL-P07-225..231 rows already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP171_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v171 marker already present")
    _sh0 = common.read_csv(f"{ROOT}/{SH}")
    if len(_sh0[0]) != 14:
        sys.exit("FATAL: session_history(pre): header drifted")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        hits.append(f"session_history: {SESSION} row already present")
    _bt0g = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(_bt0g, 16, "batch_tasks(guard)")
    if any(r and r[0] == BATCH for r in _bt0g[1:]):
        hits.append("batch_tasks: P07-B52 row already present")
    for aid, want_v in ((FP_ROW_ART, "91"), (MM_ROW_ART, "6"),
                        ("ART-P07-0294", "13"), (SNAP_ROW, "171")):
        r = byid.get(aid)
        if r is not None and r[10] == want_v:
            hits.append(f"artifact_registry: {aid} already at v{want_v}")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != "P07-B51" \
            or _ck0.get("current_module_id") != "MOD-040" \
            or _ck0.get("last_completed_task_id") != "P07-B51" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R4K state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R4K base")
    if _ck0.get("next_session_plan") != W7_CK_NEXT_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if CK_W9_PREFIX in _ck0.get("notes", "") \
            or CK_W7_PREFIX not in _ck0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if MF_W9_PREFIX in _mf0.get("notes", "") \
            or MF_W7_PREFIX not in _mf0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={(ar0[-1][0] if ar0 and ar0[-1] else None)!r})")
    # zero-touch faces: reg==disk (earlier faces untouched this round)
    for aid, rel, want_v in (
            ("ART-P07-0310", "reconstruction/go-lego/pkg/logger/logger_test.go", "1"),
            ("ART-P07-0311", "automation/scripts/p07_dirrect_r4e_register.py", "1"),
            ("ART-P07-0312", "reconstruction/go-lego/gin-core/router.go", "5"),
            ("ART-P07-0313", "reconstruction/go-lego/gin-core/router_test.go", "5"),
            ("ART-P07-0314", "analysis/disassembly/samples/w6_router_asm.jsonl", "1"),
            ("ART-P07-0315", "automation/scripts/p07_dirrect_r4f_register.py", "1"),
            ("ART-P07-0316", "automation/scripts/p07_dirrect_r4g_register.py", "1"),
            ("ART-P07-0317", "automation/scripts/p07_dirrect_r4h_register.py", "1"),
            ("ART-P07-0318", "automation/scripts/p07_dirrect_r4i_register.py", "1"),
            ("ART-P07-0319", "automation/scripts/p07_dirrect_r4j_register.py", "1"),
            ("ART-P07-0284", "reconstruction/go-lego/prometheus/middlewares/middlewares.go", "1"),
            ("ART-P07-0293", "reconstruction/go-lego/prometheus/middlewares/middlewares_test.go", "1"),
            ("ART-P07-0301", "reconstruction/go-lego/prometheus/prometheus.go", "1"),
            ("ART-P07-0226", FROZEN_TEST, "7")):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(bb).hexdigest() \
                or r[8] != str(len(bb)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    # in-transaction bump targets at their pre-round reg==disk pins
    for aid, rel, want_v in ((FP_ROW_ART, FP, "90"), (MM_ROW_ART, MM, "5"),
                             ("ART-P07-0294", MOD040, "12")):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(bb).hexdigest() \
                or r[8] != str(len(bb)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk pre-round pin")
    # new deliverable faces: the main-session-verified terminal bytes
    for rel, want_sha in ((EVID_W9, SHA_EVID_W9), (CMP_W9, SHA_CMP_W9)):
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if hashlib.sha256(bb).hexdigest() != want_sha:
            sys.exit(f"PRECONDITION REFUSAL: {rel} disk bytes are not the "
                     "main-session-verified terminal bytes")
    # 0331: the merged disasm sample is prepared by the main session before the
    # run; sha is computed from disk at registration time (no pin here)
    if not os.path.isfile(f"{ROOT}/{DISASM_W9}") \
            or os.path.getsize(f"{ROOT}/{DISASM_W9}") == 0:
        sys.exit(f"PRECONDITION REFUSAL: {DISASM_W9} missing/empty (the main "
                 "session must prepare the merged sample before the run)")
    _dis_funcs = set()
    for line in open(f"{ROOT}/{DISASM_W9}", encoding="utf-8"):
        line = line.strip()
        if line:
            _dis_funcs.add(json.loads(line).get("func"))
    if not set(W9_VA_SET) <= _dis_funcs:
        sys.exit(f"PRECONDITION REFUSAL: {DISASM_W9} lacks the three target "
                 f"function faces (got {sorted(_dis_funcs)})")
    # the out-of-band remediated face: 0309 row still at v3 pin, disk bytes are
    # the remediated terminal bytes (the -race flake hardening) -> drift
    _r309 = byid.get("ART-P07-0309")
    _b309 = open(f"{ROOT}/{CTX_TEST}", "rb").read()
    if _r309 is None or _r309[10] != "3" or _r309[6] != CTX_TEST:
        sys.exit("PRECONDITION REFUSAL: ART-P07-0309 not at the pre-round v3 row state")
    if hashlib.sha256(_b309).hexdigest() == _r309[9]:
        sys.exit("PRECONDITION REFUSAL: ART-P07-0309 row pins the DISK bytes — "
                 "the out-of-band remediation state is missing")
    if "sawPanic" not in _b309.decode("utf-8", "replace") \
            or "sync.Pool" not in _b309.decode("utf-8", "replace"):
        sys.exit("PRECONDITION REFUSAL: context_test.go lacks the remediated "
                 "hermetic-pool/panic-retry faces")
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != "170" \
            or not (_r036[13] or "").endswith(SNAP170_DESC):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v170 pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] or _r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(SNAP170_FOLLOW):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v170 tail state")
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
            or _bt0g[-1][0] != "P07-B51" or _bt0g[-1][10] != "COMPLETED":
        sys.exit("PRECONDITION REFUSAL: batch_tasks tail drifted")
    if len(_sh0) - 1 != SH_ROWS_PRE or not _sh0 or not _sh0[-1] \
            or _sh0[-1][0] != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: session_history rows/tail drifted")
    _fp0 = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(_fp0, 15, "function_progress(pre)")
    if sum(1 for x in _fp0[1:] if x[2] == "R06_IMPLEMENTED") != FP_R06_PRE:
        sys.exit("PRECONDITION REFUSAL: function_progress R06 count drifted")
    _mt0 = common.read_csv(f"{ROOT}/{MT}")
    common.assert_cols(_mt0, 14, "module_tasks(pre)")
    _mm0 = common.read_csv(f"{ROOT}/{MM}")
    common.assert_cols(_mm0, 16, "module_master(pre)")
    f = deliverable_findings()
    if f:
        sys.exit("PRECONDITION REFUSAL: deliverable findings:\n"
                 + "\n".join(f"  {x}" for x in f[:20]))
    # the pre-round bare validator: drift = exactly {ART-P07-0309} (the out-of-band remediated face)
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
    _want_drift = {"ART-P07-0309"}
    _got_drift = {d.get("artifact_id") for d in (_vres.get("drift") or [])}
    if _got_drift != _want_drift or _vres.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: pre-R4L bare validator drift "
                 f"{sorted(_got_drift)!r} != the out-of-band remediated face "
                 f"{sorted(_want_drift)!r} / missing {_vres.get('missing')!r}")
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/go-lego"],
                       capture_output=True, text=True)
    if r.returncode != 0 or r.stdout.strip():
        sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean: {r.stdout.strip()[:200]}")

    # ---- dry-run ----
    m40_new = build_mod040_v13_notes(open(f"{ROOT}/{MOD040}", encoding="utf-8").read())
    new_fp = build_fp(_fp0, T)
    new_mt = build_mt(_mt0)
    new_mm = build_mm(_mm0)
    new_bt = build_bt(_bt0g)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)
    blobs = {MOD040: m40_new,
             CTX_TEST: open(f"{ROOT}/{CTX_TEST}", encoding="utf-8").read(),
             MM: common.rows_to_bytes(new_mm).decode("utf-8")}
    new_ar = build_registry(ar0, T, blobs)
    final_rows = len(new_ar) - 1
    if final_rows != FINAL_ROWS:
        sys.exit(f"DRY-RUN FAIL: final rows {final_rows} != {FINAL_ROWS}")
    common.scan_new_files("production", [os.path.abspath(__file__),
                                         f"{ROOT}/{EVID_W9}", f"{ROOT}/{CMP_W9}",
                                         f"{ROOT}/{DISASM_W9}", f"{ROOT}/{MOD040}"],
                          extra_exclude=(BINARY_ID.split(":")[1],))
    common.scan_new_record_texts(
        CK_W9_NOTE, MF_W9_NOTE, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES.replace("{T}", T), SH_ROW_ARTS, W9_CK_NEXT_PLAN,
        SNAP171_FOLLOW, SNAP171_DESC, SELF_DESC, BT_W9_NOTE, MT_W9_NOTE,
        MM_W9_NOTE, BUMP_SUFFIX_0294, BUMP_SUFFIX_MM, BUMP_SUFFIX_0309,
        FP_NOTE_W9, SUMMARY_W9,
        EV_W9_COMMON, MIDPARSE_NOTE,
        *(note for _, _, note in W9_MEMBERS),
        *(x[4] + x[5] + x[6] for x in VR_ROWS_SPEC),
        *(d for d in (EVID_W9_DESC, CMP_W9_DESC, DISASM_W9_DESC)))

    # ============ Transaction ============
    plane = [REG, SNAP, VR, IT, SH, CK, MF, BT, PT, FP, MT, MM,
             "AGENTS.md", EVREG, MOD040, EVID_W9, CMP_W9, DISASM_W9,
             FROZEN_TEST,
             "reconstruction/go-lego/gin-core/router.go",
             "reconstruction/go-lego/gin-core/router_test.go",
             "reconstruction/go-lego/pkg/logger/logger_test.go",
             "reconstruction/go-lego/prometheus/middlewares/middlewares.go",
             "reconstruction/go-lego/prometheus/middlewares/middlewares_test.go",
             "reconstruction/go-lego/prometheus/prometheus.go",
             "automation/scripts/p07_dirrect_r4e_register.py",
             "automation/scripts/p07_dirrect_r4f_register.py",
             "automation/scripts/p07_dirrect_r4g_register.py",
             "automation/scripts/p07_dirrect_r4h_register.py",
             "automation/scripts/p07_dirrect_r4i_register.py",
             "automation/scripts/p07_dirrect_r4j_register.py",
             "automation/scripts/p07_dirrect_r4k_register.py",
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
        common.atomic_write(f"{ROOT}/{MT}", common.rows_to_bytes(new_mt))
        common.assert_cols(common.read_csv(f"{ROOT}/{MT}"), 14, "module_tasks(final)")
        common.atomic_write(f"{ROOT}/{MM}", blobs[MM].encode("utf-8"))
        common.assert_cols(common.read_csv(f"{ROOT}/{MM}"), 16, "module_master(final)")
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
        assert r36[10] == "170", r36[10]
        r36[8] = str(os.path.getsize(f"{ROOT}/{SNAP}"))
        r36[9] = common.sha256(f"{ROOT}/{SNAP}")
        r36[10] = "171"
        r36[11] = T
        r36[12] = SESSION
        r36[13] = r36[13] + SNAP171_DESC
        r36[14] = "VERIFIED"
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")

        # ---- 盘面重算 ----
        _arf = common.read_csv(f"{ROOT}/{REG}")
        _b = {x[0]: x for x in _arf[1:]}
        for aid, rel in ((SELF_ART, SCRIPT_REL), ("ART-P07-0294", MOD040),
                         (FP_ROW_ART, FP), (MM_ROW_ART, MM), (SNAP_ROW, SNAP),
                         ("ART-P07-0309", CTX_TEST),
                         ("ART-P07-0329", EVID_W9), ("ART-P07-0330", CMP_W9),
                         ("ART-P07-0331", DISASM_W9)):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: the bumped {aid} pin does not match the "
                         "on-disk bytes (盘面重算 mismatch)")
        for aid, rel in (("ART-P07-0310", "reconstruction/go-lego/pkg/logger/logger_test.go"),
                         ("ART-P07-0311", "automation/scripts/p07_dirrect_r4e_register.py"),
                         ("ART-P07-0312", "reconstruction/go-lego/gin-core/router.go"),
                         ("ART-P07-0313", "reconstruction/go-lego/gin-core/router_test.go"),
                         ("ART-P07-0314", "analysis/disassembly/samples/w6_router_asm.jsonl"),
                         ("ART-P07-0315", "automation/scripts/p07_dirrect_r4f_register.py"),
                         ("ART-P07-0316", "automation/scripts/p07_dirrect_r4g_register.py"),
                         ("ART-P07-0317", "automation/scripts/p07_dirrect_r4h_register.py"),
                         ("ART-P07-0318", "automation/scripts/p07_dirrect_r4i_register.py"),
                         ("ART-P07-0319", "automation/scripts/p07_dirrect_r4j_register.py"),
                         ("ART-P07-0284", "reconstruction/go-lego/prometheus/middlewares/middlewares.go"),
                         ("ART-P07-0293", "reconstruction/go-lego/prometheus/middlewares/middlewares_test.go"),
                         ("ART-P07-0301", "reconstruction/go-lego/prometheus/prometheus.go"),
                         ("ART-P07-0226", FROZEN_TEST)):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}"):
                sys.exit(f"FATAL: the zero-touch face {aid} drifted")

        # ---- zero-touch integrity ----
        common.assert_zero_touch(states, [
            f"{ROOT}/{x}" for x in
            ("AGENTS.md", EVREG, IT, PT,
             FROZEN_TEST,
             EVID_W9, CMP_W9, DISASM_W9,
             "reconstruction/go-lego/gin-core/router.go",
             "reconstruction/go-lego/gin-core/router_test.go",
             "reconstruction/go-lego/pkg/logger/logger_test.go",
             "reconstruction/go-lego/prometheus/middlewares/middlewares.go",
             "reconstruction/go-lego/prometheus/middlewares/middlewares_test.go",
             "reconstruction/go-lego/prometheus/prometheus.go",
             "automation/scripts/p07_dirrect_r4e_register.py",
             "automation/scripts/p07_dirrect_r4f_register.py",
             "automation/scripts/p07_dirrect_r4g_register.py",
             "automation/scripts/p07_dirrect_r4h_register.py",
             "automation/scripts/p07_dirrect_r4i_register.py",
             "automation/scripts/p07_dirrect_r4j_register.py",
             "automation/scripts/p07_dirrect_r4k_register.py",
             "automation/scripts/p07_register_common.py")])
        if common.read_csv(f"{ROOT}/{IT}") != [r[:] for r in _it0]:
            sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker rows modified")
        if common.read_csv(f"{ROOT}/{EVREG}") != [r[:] for r in _ev0]:
            sys.exit("FATAL: ZERO-TOUCH violated: evidence_registry rows modified")
        if common.read_csv(f"{ROOT}/{PT}") != [r[:] for r in _pt0]:
            sys.exit("FATAL: ZERO-TOUCH violated: project_tasks rows modified")
        if common.read_csv(f"{ROOT}/{BT}")[:BT_ROWS_PRE + 1] != [r[:] for r in _bt0g]:
            sys.exit("FATAL: ZERO-TOMUCH violated: batch_tasks pre-round rows modified")
        if not common.snapshot_prefix(states, f"{ROOT}/{SH}"):
            sys.exit("FATAL: ZERO-TOUCH violated: session_history pre-round rows modified")
        _vr_now = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr_now) != len(_vr0) + len(VR_ROWS_SPEC):
            sys.exit("FATAL: validation_results row count drifted")
        _i_v2e = common.find_row(_vr0, 0, "VAL-P06-002", "zt-vr")
        for _j, (_a, _b2) in enumerate(zip(_vr0, _vr_now)):
            if _j == _i_v2e:
                if _b2[:14] != _a[:14] or _b2[14] != T \
                        or _b2[15] != _a[15] + SNAP171_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v170 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        _fp_now = common.read_csv(f"{ROOT}/{FP}")
        if len(_fp_now) != len(_fp0):
            sys.exit("FATAL: function_progress row count drifted")
        _fp_w9 = set(W9_FIDS)
        for i, (a, b2) in enumerate(zip(_fp0, _fp_now)):
            if i == 0:
                continue
            if a[0] in _fp_w9:
                if b2[2] != "R06_IMPLEMENTED" or b2[10] != SESSION or b2[11] != T \
                        or not b2[13].startswith(a[13]):
                    sys.exit("FATAL: ZERO-TOUCH violated: function_progress W9 "
                             f"row {a[0]} moved beyond the delivery shape")
                continue
            if a != b2:
                sys.exit("FATAL: ZERO-TOUCH violated: function_progress "
                         f"non-W9 row {a[0]} modified")
        # MT/MM: only the MOD-040 row moves, all other rows byte-identical
        _mt_now = common.read_csv(f"{ROOT}/{MT}")
        _mm_now = common.read_csv(f"{ROOT}/{MM}")
        if len(_mt_now) != len(_mt0) or len(_mm_now) != len(_mm0):
            sys.exit("FATAL: MT/MM row count drifted")
        _i_mt = common.find_row(_mt0, 0, "MOD-040", "zt-mt")
        _i_mm = common.find_row(_mm0, 0, "MOD-040", "zt-mm")
        for _j, (_a, _b2) in enumerate(zip(_mt0, _mt_now)):
            if _j == _i_mt:
                if _b2[:9] != _a[:9] or _b2[10:13] != _a[10:13] \
                        or _b2[9] != "COMPLETED" \
                        or _b2[13] != _a[13] + MT_W9_NOTE:
                    sys.exit("FATAL: ZERO-TOUCH violated: MT MOD-040 moved beyond "
                             "the wave9 shape")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: module_tasks pre-round "
                         f"row {_a[0]} modified")
        for _j, (_a, _b2) in enumerate(zip(_mm0, _mm_now)):
            if _j == _i_mm:
                if _b2[:11] != _a[:11] or _b2[12:15] != _a[12:15] \
                        or _b2[11] != "COMPLETED" \
                        or _b2[15] != _a[15] + MM_W9_NOTE:
                    sys.exit("FATAL: ZERO-TOUCH violated: MM MOD-040 moved beyond "
                             "the wave9 shape")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: module_master pre-round "
                         f"row {_a[0]} modified")
        f = deliverable_findings()
        if f:
            sys.exit("FATAL: deliverable findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))

        # ---- POST-WRITE TERMINAL GATE: strictly sequential ----
        for path, args, marker in (
                (f"{ROOT}/automation/scripts/p07_register_common.py",
                 ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS"),
                (os.path.abspath(__file__), ("--verify",), "R4L VERIFY PASS")):
            v = subprocess.run([sys.executable, "-I", path] + list(args),
                               capture_output=True, text=True, timeout=3600)
            _vout = v.stdout + v.stderr
            if v.returncode != 0 or marker not in _vout:
                sys.exit(f"FATAL: terminal gate failed at {os.path.basename(path)} "
                         f"{' '.join(args)} (rc={v.returncode}); "
                         f"rolling back all files\n{_vout[-1200:]}")
        g = subprocess.run([sys.executable, "-I",
                            f"{ROOT}/automation/validators/p06_validate_registry.py"],
                           capture_output=True, text=True, timeout=3600)
        if g.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (bare validator rc="
                     f"{g.returncode}); rolling back all files\n"
                     f"gave: {g.stdout[-400:]}")
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/go-lego"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"FATAL: terminal gate failed (gofmt -l not clean, VR row "
                     f"VAL-P07-225 lineage); rolling back all files\n{r.stdout.strip()[:200]}")
        b2 = subprocess.run(["go", "build", "./..."], capture_output=True, text=True,
                            cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600)
        if b2.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (go build rc={b2.returncode}); "
                     f"rolling back all files\n{(b2.stdout + b2.stderr)[-800:]}")
        _env = dict(os.environ, QIHOO_IDC="dev")
        for extra in ([], ["-race", "-count=1"]):
            t = subprocess.run(["go", "test"] + extra +
                               ["./gin-core/", "./prometheus/", "./prometheus/middlewares/"],
                               capture_output=True, text=True,
                               cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600,
                               env=_env)
            if t.returncode != 0 or "ok  " not in t.stdout:
                sys.exit(f"FATAL: terminal gate failed (go test {' '.join(extra)} "
                         f"rc={t.returncode}, VR row VAL-P07-230); rolling "
                         f"back all files\n{(t.stdout + t.stderr)[-800:]}")
        v = subprocess.run(["go", "vet", "./gin-core", "./prometheus/..."],
                           capture_output=True, text=True,
                           cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600)
        if v.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (go vet rc={v.returncode}); "
                     f"rolling back all files\n{(v.stdout + v.stderr)[-800:]}")
    except BaseException:
        common.rollback(states)
        raise

    print("OK P07-B52 wave9 written with anchor " + T)
    print("  the W9 closing round: 3 GENERATED .eq functions R06 (966->969; "
          "MOD-040 closes at 261/261); the midParse wave5 backfill; MT/MM "
          "COMPLETED (the R4K MT-note claim drift backfilled); zero "
          "production-code delivery; REG 4219->4223, 0329..0331 new rows, "
          "0294 v13 (+4 mappings), FP 3 rows + ART-P02-002 v91, MM "
          "ART-P05-012 v6, 0309 v4 (the -race flake hardening), "
          "ART-P05-012 v6, BT +P07-B52, SH S-20261216-004, CK/MF synced, VR "
          "VAL-P07-225..231, snapshot 036 v171 (4223 rows PASS 0 drift, "
          "bump-before-snapshot); zero-touch holds; terminal gate ran "
          "sequentially INSIDE the envelope")

# ------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the R4L terminal state "
                 f"(rows={len(ar) - 1}, tail={(ar[-1][0] if ar and ar[-1] else None)!r})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    _sv_ok = (self_row is not None and self_row[12] == SESSION
              and self_row[6] == SCRIPT_REL
              and self_row[9] == hashlib.sha256(blob).hexdigest()
              and self_row[8] == str(len(blob))
              and self_row[10].isdigit())
    if not _sv_ok:
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} reg==disk state")
    for aid, rel, want_v, suffix in (
            ("ART-P07-0294", MOD040, "13", BUMP_SUFFIX_0294),
            ("ART-P07-0309", CTX_TEST, "4", BUMP_SUFFIX_0309),
            ("ART-P05-012", MM, "6", BUMP_SUFFIX_MM)):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[12] != SESSION or r[6] != rel \
                or r[9] != hashlib.sha256(bb).hexdigest() \
                or r[8] != str(len(bb)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {SESSION} "
                     "reg==disk state")
        if not (r[13] or "").endswith(suffix):
            sys.exit(f"VERIFY FAIL: {aid} lacks the wave9 suffix")
    for aid, rel, want_v in (("ART-P07-0310", "reconstruction/go-lego/pkg/logger/logger_test.go", "1"),
                             ("ART-P07-0311", "automation/scripts/p07_dirrect_r4e_register.py", "1"),
                             ("ART-P07-0312", "reconstruction/go-lego/gin-core/router.go", "5"),
                             ("ART-P07-0313", "reconstruction/go-lego/gin-core/router_test.go", "5"),
                             ("ART-P07-0314", "analysis/disassembly/samples/w6_router_asm.jsonl", "1"),
                             ("ART-P07-0315", "automation/scripts/p07_dirrect_r4f_register.py", "1"),
                             ("ART-P07-0316", "automation/scripts/p07_dirrect_r4g_register.py", "1"),
                             ("ART-P07-0317", "automation/scripts/p07_dirrect_r4h_register.py", "1"),
                             ("ART-P07-0318", "automation/scripts/p07_dirrect_r4i_register.py", "1"),
                             ("ART-P07-0319", "automation/scripts/p07_dirrect_r4j_register.py", "1"),
                             ("ART-P07-0226", FROZEN_TEST, "7")):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(bb).hexdigest() \
                or r[8] != str(len(bb)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk state (zero-touch)")
    for aid, rel in (("ART-P07-0329", EVID_W9), ("ART-P07-0330", CMP_W9),
                     ("ART-P07-0331", DISASM_W9)):
        r = byid.get(aid)
        bb = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != "1" or r[12] != SESSION or r[6] != rel \
                or r[9] != hashlib.sha256(bb).hexdigest() \
                or r[8] != str(len(bb)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v1 {SESSION} reg==disk state")
    rfp = byid.get(FP_ROW_ART)
    if rfp is None or rfp[10] != "91" or rfp[12] != SESSION \
            or rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v91 pin")
    f = deliverable_findings()
    if f:
        sys.exit("VERIFY FAIL: deliverable findings:\n" + "\n".join(f"  {x}" for x in f[:20]))
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != "171" or not r36[13].endswith(SNAP171_DESC):
        sys.exit("VERIFY FAIL: 036 not at v171")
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
    if ck.get("next_session_plan") != W9_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("current_batch_id") != BATCH \
            or ck.get("last_completed_task_id") != BATCH \
            or ck.get("current_module_id") != "MOD-040":
        sys.exit("VERIFY FAIL: checkpoint batch/completed/module pointers must "
                 f"HOLD at {BATCH}/MOD-040")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    if CK_W9_PREFIX not in ck.get("notes", "") \
            or CK_W7_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    s12 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s12) != 1 or s12[0][4] != BATCH or s12[0][3] != "P07" \
            or s12[0][8] != "3":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_OK or MF_W9_PREFIX not in mf.get("notes", "") \
            or MF_W7_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/wave9 paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP171_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v171 follow state")
    _spec = [x[0] for x in VR_ROWS_SPEC]
    _v9 = [x for x in vr[1:] if x and x[0] in set(_spec)]
    if [x[0] for x in _v9] != _spec \
            or any(x[10] != "PASS" or x[14] != r36[11] for x in _v9):
        sys.exit("VERIFY FAIL: the VAL-P07-225..231 rows missing/not-PASS/drifted")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P07-010" or it[-1][8] != "OPEN":
        sys.exit("VERIFY FAIL: issue_tracker drifted (zero-touch)")
    bt = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(bt, 16, "batch_tasks(verify)")
    if len(bt) - 1 != BT_ROWS_PRE + 1 or not bt or not bt[-1] \
            or bt[-1][0] != BATCH or bt[-1][10] != "COMPLETED":
        sys.exit("VERIFY FAIL: batch_tasks tail drifted")
    fp = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(fp, 15, "function_progress(verify)")
    n06 = sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED")
    if n06 != FP_R06_FINAL:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != {FP_R06_FINAL}")
    _fidx = {x[0]: x for x in fp[1:]}
    for m in W9_FIDS:
        r = _fidx.get(m)
        if r is None or r[2] != "R06_IMPLEMENTED" or r[10] != SESSION:
            sys.exit(f"VERIFY FAIL: function_progress {m} not at the W9 state")
    mt = common.read_csv(f"{ROOT}/{MT}")
    common.assert_cols(mt, 14, "module_tasks(verify)")
    if len(mt) - 1 != 40:
        sys.exit("VERIFY FAIL: module_tasks row count drifted")
    _mt = {x[0]: x for x in mt[1:]}
    if _mt["MOD-040"][9] != "COMPLETED" or "261/261" not in _mt["MOD-040"][13]:
        sys.exit("VERIFY FAIL: MT MOD-040 not at the COMPLETED state")
    mm = common.read_csv(f"{ROOT}/{MM}")
    common.assert_cols(mm, 16, "module_master(verify)")
    if len(mm) - 1 != 40:
        sys.exit("VERIFY FAIL: module_master row count drifted")
    _mm = {x[0]: x for x in mm[1:]}
    if _mm["MOD-040"][11] != "COMPLETED":
        sys.exit("VERIFY FAIL: MM MOD-040 status not COMPLETED")
    m40 = json.load(open(f"{ROOT}/{MOD040}", encoding="utf-8"))
    w9m = [x for x in m40["mappings"] if x.get("source_position") == "W9"]
    if len(w9m) != 3:
        sys.exit(f"VERIFY FAIL: MOD-040 W9 mappings {len(w9m)} != 3")
    _m40 = {x["function_id"]: x for x in m40["mappings"]}
    for fid in W9_FIDS + (MIDPARSE_FID,):
        mm2 = _m40.get(fid)
        if mm2 is None or mm2.get("r_state") != "R06_IMPLEMENTED":
            sys.exit(f"VERIFY FAIL: mapping {fid} not at the W9/midParse R06 state")
        rr = _fidx.get(fid)
        if fid in W9_FIDS and (rr is None or rr[2] != "R06_IMPLEMENTED"):
            sys.exit(f"VERIFY FAIL: three-way consistency broken at {fid}")
    if SUMMARY_W9 not in m40["summary"]:
        sys.exit("VERIFY FAIL: MOD-040 summary lacks the wave9 paragraph")
    b2 = open(f"{ROOT}/{MOD040}", "rb").read()
    j = json.loads(b2.decode("utf-8"))
    if json.dumps(j, ensure_ascii=False, indent=2) != b2.rstrip(b"\n").decode("utf-8"):
        sys.exit("VERIFY FAIL: MOD-040 serialization caliber drifted")
    print("R4L VERIFY PASS: registry 4223 rows at the wave9 terminal state; "
          "2 bumped rows + 3 new rows + the self row reg==disk; FP 3 rows at "
          "R06 with the session mark (966->969); MOD-040 v13 (261 mappings, "
          "W9=3, midParse backfill, summary wave9 paragraph, serialization "
          "caliber); MT/MM MOD-040 COMPLETED; snapshot 036 v171 pins the "
          "on-disk PASS record; CK/BT/SH/MF/VR/IT all at the R4L state; "
          "zero-touch faces intact; deliverable sweep clean")


# --------------------------------- self-test ----------------------------------

def run_self_test():
    T = ANCHOR
    # the 0294 builder on the live MOD-040.json (v12 pre-state; post-write the
    # plane is at v13 and the synthetic pre-state is built from the on-disk
    # JSON minus the W9/midParse entries — the spent-refusal face still runs)
    _m40_raw = open(f"{ROOT}/{MOD040}", encoding="utf-8").read()
    _m40_now = json.loads(_m40_raw)
    if len(_m40_now["mappings"]) == 257:
        m40_new = build_mod040_v13_notes(_m40_raw)
    elif len(_m40_now["mappings"]) == 261:
        _pre = {"module_id": _m40_now["module_id"], "summary":
                _m40_now["summary"][:-len(SUMMARY_W9)], "mappings":
                [x for x in _m40_now["mappings"]
                 if x.get("source_position") != "W9"
                 and x.get("function_id") != MIDPARSE_FID]}
        m40_new = build_mod040_v13_notes(json.dumps(_pre, ensure_ascii=False, indent=2))
    else:
        sys.exit("SELF-TEST FAIL: MOD-040 at an unknown state")
    _j = json.loads(m40_new)
    assert len(_j["mappings"]) == 261
    assert len([x for x in _j["mappings"] if x.get("source_position") == "W9"]) == 3
    assert MIDPARSE_FID in {x["function_id"] for x in _j["mappings"]}
    assert _j["summary"].endswith(SUMMARY_W9)
    try:
        build_mod040_v13_notes(m40_new)
        sys.exit("SELF-TEST FAIL: the spent MOD-040 build accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    # FP builder on synthetic rows (positive + spent negative)
    _fp = [["h"] * 15]
    _base_ids = "ART-P02-001;ART-P02-002;ART-P02-003;ART-P02-004"
    for fid in W9_FIDS:
        _fp.append([fid, "F01_DISCOVERED", "R00_NOT_STARTED", "", "", "", "", "", "", "",
                    "S-20261125-003", "2026-11-25T09:27:22Z", "", _base_ids, ""])
    _fp2 = build_fp(_fp, T)
    assert sum(1 for x in _fp2[1:] if x[2] == "R06_IMPLEMENTED") == 3
    try:
        build_fp(_fp2, T)
        sys.exit("SELF-TEST FAIL: the spent FP build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = [r[:] for r in _fp]
    _bad[1][2] = "R06_IMPLEMENTED"
    try:
        build_fp(_bad, T)
        sys.exit("SELF-TEST FAIL: the drifted FP build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # MT/MM builders on synthetic rows (positive + spent negatives)
    _mt = [["h"] * 14, ["MOD-OTHER"] + ["x"] * 13,
           ["MOD-040"] + ["y"] * 8 + ["IN_PROGRESS"] + ["z"] * 3
           + ["base" + MT_PRE_TAIL]]
    _mt2 = build_mt(_mt)
    assert _mt2[2][9] == "COMPLETED" and _mt2[2][13].endswith(MT_W9_NOTE)
    try:
        build_mt(_mt2)
        sys.exit("SELF-TEST FAIL: the spent MT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = [r[:] for r in _mt]
    _bad[2][9] = "COMPLETED"
    try:
        build_mt(_bad)
        sys.exit("SELF-TEST FAIL: the drifted MT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _mm = [["h"] * 16, ["MOD-OTHER"] + ["x"] * 15,
           ["MOD-040"] + ["y"] * 10 + ["READY"] + ["z"] * 3
           + ["base" + MM_PRE_TAIL]]
    _mm2 = build_mm(_mm)
    assert _mm2[2][11] == "COMPLETED" and _mm2[2][15].endswith(MM_W9_NOTE)
    try:
        build_mm(_mm2)
        sys.exit("SELF-TEST FAIL: the spent MM build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = [r[:] for r in _mm]
    _bad[2][11] = "COMPLETED"
    try:
        build_mm(_bad)
        sys.exit("SELF-TEST FAIL: the drifted MM build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # BT builder on synthetic rows (positive + duplicate negative)
    _bt = [["h"] * 16, ["P07-B51", "MOD-040", "n", "s", "f", "83", "c", "d",
                        "16", "16", "COMPLETED", PREV_SESSION, "i", "o", "a", "notes"]]
    _bt2 = build_bt(_bt)
    assert _bt2[2][0] == BATCH and _bt2[2][4] == ";".join(W9_FIDS)
    try:
        build_bt(_bt2)
        sys.exit("SELF-TEST FAIL: the duplicate BT row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ck builder on synthetic rows (positive + drifted/batch-move negatives)
    _ck = {"notes": "前文" + CK_W7_PREFIX,
           "last_session_id": PREV_SESSION, "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": "P07-B51",
           "current_module_id": "MOD-040", "last_completed_task_id": "P07-B51",
           "last_checkpoint_time": PREV_ANCHOR,
           "next_session_plan": W7_CK_NEXT_PLAN, "open_issue_ids": ["ISSUE-P06-050"]}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), T)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["current_batch_id"] == BATCH
    assert _ck2["last_completed_task_id"] == BATCH
    assert _ck2["next_session_plan"] == W9_CK_NEXT_PLAN
    assert CK_W7_PREFIX in _ck2["notes"] and _ck2["notes"].startswith("前文")
    _bad = json.loads(json.dumps(_ck))
    _bad["next_session_plan"] = "drifted"
    try:
        build_ck(_bad, T)
        sys.exit("SELF-TEST FAIL: the drifted ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_ck))
    _bad["current_batch_id"] = "P07-B99"
    try:
        build_ck(_bad, T)
        sys.exit("SELF-TEST FAIL: the moved-batch ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # mf builder on synthetic rows (positive + spent negative)
    _mf = {"status": MF_STATUS_OK, "notes": "lead" + MF_W7_PREFIX,
           "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), T)
    assert _mf2["status"] == MF_STATUS_OK
    assert _mf2["notes"].endswith(MF_W9_NOTE)
    try:
        build_mf(_mf2, T)
        sys.exit("SELF-TEST FAIL: the duplicate wave9 paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # sh builder on synthetic rows
    _sh2 = build_sh([["h"] * 14, [PREV_SESSION] + ["y"] * 13], T)
    assert len(_sh2) == 3 and _sh2[2][0] == SESSION and _sh2[2][4] == BATCH \
        and _sh2[2][8] == "3" and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, T)
        sys.exit("SELF-TEST FAIL: the duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # vr builder on synthetic rows
    _vr = [["h"] * 16,
           ["VAL-P06-002"] + ["x"] * 13
           + [PREV_ANCHOR, "tail" + SNAP170_FOLLOW],
           [VR_TAIL_PREV] + ["x"] * 15]
    _vr2 = build_vr(_vr, T)
    assert _vr2[1][14] == T and _vr2[1][15].endswith(SNAP171_FOLLOW)
    assert [x[0] for x in _vr2[3:]] == [x[0] for x in VR_ROWS_SPEC]
    try:
        build_vr(_vr2, T)
        sys.exit("SELF-TEST FAIL: the duplicate VR rows accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # the deliverable sweep on the LIVE bytes (dual-state, pre/post)
    assert deliverable_findings() == []
    # live byte-round-trip guards
    for p in (MF, CK):
        b = open(f"{ROOT}/{p}", "rb").read()
        obj = json.loads(b.decode("utf-8"))
        assert common.dump_json_nl(obj) == b, \
            f"SELF-TEST FAIL: {p} does not byte-round-trip"
    for p in (BT, PT, VR, IT, SH, FP, MT, MM, REG):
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
    print("SELF-TEST PASS: the R4L face — the MOD-040 v13 builder appends exactly "
          "3 W9 mappings + the midParse backfill (257->261, zero overlap with "
          "the live plane) and the wave9 summary paragraph, refusing spent/"
          "overlap states (v12/v13 dual-state aware); the FP/BT/ck/mf/sh/vr/"
          "mt/mm builders pass the synthetic positives and refuse spent/"
          "drifted states (the ck builder flips batch/completed to P07-B52; "
          "mt/mm flip MOD-040 to COMPLETED); the deliverable sweep passes on "
          "the live bytes at either plane state; CK/MF/BT/PT/VR/IT/SH/FP/MT/"
          "MM/REG live byte-round-trips; the MOD-040.json serialization "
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
    run_production(T)


if __name__ == "__main__":
    main()
