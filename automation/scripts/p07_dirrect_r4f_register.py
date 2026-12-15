#!/usr/bin/env python3
"""P07-B50 MOD-040 波6 登记轮（R4F，import p07_register_common）。

交付面（盘面先行，本脚本登记）：gin-core router/mux 族 31 函数 R00→R06
（动词模板 8×3=24 + Group 族 2×3=6 + mux.ServeHTTP 1），落位
reconstruction/go-lego/gin-core/router.go + router_test.go（新文件）。
取证：w6_router_asm.jsonl 1358 指令逐条 + ELF structType 0xfc19a0/0xfc1920
字段名亲读（group/engine）+ itab 0x1b05ff8 九槽/0x1afb838 两槽亲读 +
rodata 方法串/型名亲读 + 冻结消费面（app router_web.go g.POST + middleware
测试族 RouteTable/Handlers 增补槽 d46765d 先例）。

登记（事务，import p07_register_common）：
  - ART-P07-0312 v1（router.go）/0313 v1（router_test.go）/0314 v1
    （w6_router_asm.jsonl 取证样例）新行；
  - ART-P07-0294 v6→v7（MOD-040.json：31 条 W6 映射已盘面写入，本事务
    重钉+summary 追加波6表述 144→175/261）；
  - FP 31 行 R00→R06 + col13 注记；ART-P02-002 v84→v85；
  - BT +P07-B50 行开批+收口同轮；SH +S-20261215-009；CK 指针翻转
    （current_batch_id P07-B49→P07-B50，last_session 翻转）+notes 英文段；
  - MF 尾注（status 不动）；VR +VAL-P07-150..158（九行实测）；
  - ART-P07-0315 本脚本自注册；快照 036 v164→v165（4233 行）。

零触碰：context.go/context_impl.go/context_test.go（0307-0309 v2）、
0295/0296、0306、0310、0311、IT/EVREG/PT、FP 其余行、AGENTS.md、original/、
历史脚本、冻结面。ISSUE-P07-010 保持 OPEN。

深度开关（AGENTS §12.1）：shallow 默认不 spawn 前驱；full 前驱恒空。
--test-refusal 严禁与 verify/self-test 并发。rc 直判不走管道。

Usage: p07_dirrect_r4f_register.py <ANCHOR_ISO8601Z> [--root DIR]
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

SCRIPT_REL = "automation/scripts/p07_dirrect_r4f_register.py"
SELF_ART = "ART-P07-0315"
SNAP_ROW = "ART-P06-036"
FP_ROW_ART = "ART-P02-002"
SESSION = "S-20261215-009"
ANCHOR = "2026-12-15T10:00:00Z"
PREV_SESSION = "S-20261215-008"
PREV_ANCHOR = "2026-12-15T08:30:00Z"
BINARY_ID = "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
MF_STATUS_OK = "P07_IN_PROGRESS"

ROUTER_GO = "reconstruction/go-lego/gin-core/router.go"
ROUTER_TEST = "reconstruction/go-lego/gin-core/router_test.go"
ASM_SAMPLE = "analysis/disassembly/samples/w6_router_asm.jsonl"
MOD040 = "analysis/reconstruction/source_mapping/MOD-040.json"

REG_ROWS_PRE = 4202
REG_TAIL_PREV = "ART-P07-0311"
FINAL_ROWS = 4206          # +0312/0313/0314/0315
SH_ROWS_PRE = 206
SH_ROWS_FINAL = 207
VR_ROWS_PRE = 164
VR_TAIL_PREV = "VAL-P07-149"
BT_ROWS_PRE = 49
BT_ROWS_FINAL = 50
IT_ROWS = 114
PT_ROWS = 126
EVREG_ROWS = 788
FP_R06_PRE = 852
FP_R06_NEW = 883           # +31

CK_R4E_PREFIX = "MOD-040 wave5 remediation-2 (S-20261215-008):"
CK_R4E_PLAN = ("P07-B49 整改②外审复审通过（S-20261215-008 判定回传）：三缺陷整改保留不回退；Wave 5 "
               "有条件通过——75 函数未经外审方逐函数独立反汇编复核，不得记为独立外审确认；遗留披露项"
               "（panic 类型断言补强/SetLoggerTraceID 缺失键/ResponseWriter/DisableTrace 槽/"
               "RequestContext 证据边界）随后续轮复核，不重开批次。下一轮候选：①W6 gin-core "
               "router/mux 族（31 函数）开批；②外审点名三面（ResponseWriter/RequestContext/复合函数）"
               "汇编证据复核；③ISSUE-P07-010 处置跟进；④OPEN issues 维持")
MF_R4E_PREFIX = "MOD-040 wave5 remediation-2 (S-20261215-008, batch P07-B49):"
BT_W2_NOTE_TAIL = "快照 036 v164@4202 行"

R4F_CK_NEXT_PLAN = ("P07-B50 波6 完成（S-20261215-009）：gin-core router/mux 族 31 函数 R06"
                    "（175/261）。下一轮候选：①W7 gin-core New 构造器族（0xd0fa60+闭包/tracerProvider/"
                    "StdContext 前段）开批；②外审复审回传；③ISSUE-P07-010 处置跟进；④OPEN issues 维持")

CK_R4F_PREFIX = "MOD-040 wave6 delivery (S-20261215-009):"
CK_R4F_NOTE = (" MOD-040 wave6 delivery (S-20261215-009): the gin-core router/mux family — 31 "
 "functions R00->R06 (175/261) in NEW files router.go/router_test.go (ART-P07-0312/0313) + the "
 "evidence sample w6_router_asm.jsonl (ART-P07-0314, 1358 per-instruction records). Evidence: ELF "
 "structType direct reads (router desc 0xfc19a0 field 'group' @0xeacb1c; mux desc 0xfc1920 field "
 "'engine' @0xeae0c8 — both single-pointer plus the disclosed augmentation carrier engine on "
 "router for the frozen-consumer RouteTable slot), itab dual-source (RouterGroup 0x1b05ff8 "
 "fun[0..8] = Any/DELETE/GET/Group/HEAD/OPTIONS/PATCH/POST/PUT with fun[9]=0x10f3cb9 the "
 "non-funcptr boundary; Mux 0x1afb838 = exactly {Group, ServeHTTP}), rodata method-string/"
 "type-name reads (\"GET\" 0x10e9364 len 3 per-verb lengths byte-read; HandlerFunc = defined "
 "type per independent \"*[1]core.HandlerFunc\" 0xed90a0/\"[]core.HandlerFunc\" type names). "
 "Templates: verb family 8x3 (makeslice cap=len+1 -> per-element itab copy -> wrapHandlers "
 "funcval append -> gin handle(\"VERB\",...); Any -> gin Any 0xba1020), Group family 2x3 "
 "(gin Group -> newobject *router -> itab return), mux.ServeHTTP -> gin Engine.ServeHTTP "
 "0xb9e3a0. wrapHandlers.func1/func1.1 adjudicated per deferrecord expansion: exactly one "
 "newContext per chain execution, user chain runs first, deferred releaseContext replays after "
 "(gp-equality check face), user handlers receive the SAME wrapped context func1.1 releases. "
 "Augmentation slots (d46765d precedent, frozen test face middleware_handlers_test.go:127-133 "
 "consumes): RouterGroup interface carries Handlers() (gin.RouterGroup.Handlers passthrough "
 "with controlled conversion) + RouteTable() (method+full-path keyed chain map via engine "
 "route enumeration with base-path filtering); the router struct gains the disclosed engine "
 "carrier field for the route-table face (itab method set unaffected). Anti-false-green: "
 "subagent flip pair recorded (group-chain drop / releaseContext drop FAILs) + main-session "
 "INDEPENDENT triple flip on the FINAL bytes (POST method-string flip -> "
 "TestRouterVerbRegistrationAndDispatch FAIL; func1 argument cc->c flip -> "
 "TestWrapHandlersContextLifecycle FAIL; RouteTable chain-length drop -> "
 "TestAugmentedSlotsRouteTableHandlers FAIL), each sha-verified byte-identical restore. "
 "Mid-round remediations disclosed: the subagent's initial RouterGroup itab read truncated at "
 "3 slots (claimed {Any,DELETE,GET}) — main-session re-read of 0x1b05ff8 established the "
 "9-method set (POST/Group consumers uncompilable otherwise); the subagent's first "
 "augmentation build failed go build (gin Routes() on *RouterGroup does not exist) yet was "
 "reported gates-green — main-session caught it and directed the engine-carrier redesign; "
 "the subagent's gofmt lapse and a double-execution defect (toGinHandler per-handler "
 "newContext vs func1's exactly-once) were fixed by the main session on the final bytes. "
 "Registration: REG +4 (0312/0313/0314/0315 self) tail ART-P07-0315; MOD-040.json "
 "ART-P07-0294 v6->v7 (31 W6 mappings re-pinned + summary 144->175/261); FP 31 rows "
 "R00->R06 + col13 notes (ART-P02-002 v84->v85); BT +P07-B50 opened-and-closed same-round; "
 "SH +S-20261215-009; ck current_batch_id P07-B49->P07-B50 + last_completed_task_id "
 "P07-B50 + notes this paragraph + plan rewritten; MF English paragraph (status untouched); "
 "VR +VAL-P07-150..158; snapshot 036 v164->v165 (4206 rows PASS 0 drift, bump-before-"
 "snapshot). ZERO-TOUCH: 0307-0311 faces, IT/EVREG/PT, all other FP rows (R06 852 unchanged "
 "count basis pre-round), AGENTS.md, original/, historical scripts, frozen faces. "
 "ISSUE-P07-010 OPEN untouched.")

MF_R4F_PREFIX = "MOD-040 wave6 delivery (S-20261215-009, batch P07-B50):"
MF_R4F_NOTE = (" MOD-040 wave6 delivery (S-20261215-009, batch P07-B50): gin-core router/mux "
 "family 31 functions R06 (175/261) — verb template 8x3 (8 verbs x verb/wrapHandlers.func1/"
 "func1.1), Group family 2x3, mux.ServeHTTP; NEW files router.go (ART-P07-0312) + router_test.go "
 "(ART-P07-0313) + the 1358-instruction evidence sample (ART-P07-0314). Evidence: ELF structType "
 "field-name reads (group/engine), itab fun-slot enumeration (RouterGroup 9 methods with the "
 "fun[9] non-funcptr boundary; Mux exactly 2), rodata method strings + HandlerFunc defined-type "
 "type-names; the frozen app face (router_web.go g.POST via the Mux/RouterGroup interfaces) and "
 "the frozen middleware test face (RouteTable/Handlers augmentation slots, d46765d precedent) "
 "both satisfied. wrapHandlers.func1/func1.1 deferrecord semantics pinned (exactly one "
 "newContext; deferred releaseContext after the user chain; the user chain receives the released "
 "context). Anti-false-green: five independent flips on final bytes all caught (subagent pair + "
 "main-session triple). Disclosed mid-round: the subagent itab-truncation (3 vs 9 methods), the "
 "false gates-green report on an uncompilable build, and the main-session double-execution fix. "
 "REG 4202->4206; MOD-040.json v7 (175/261); FP 31 rows R06 + ART-P02-002 v85; BT +P07-B50; "
 "SH +S-20261215-009; CK pointers flipped; VR +VAL-P07-150..158; snapshot 036 v165 (4206 rows "
 "PASS 0 drift, bump-before-snapshot); zero-touch on 0307-0311/IT/EVREG/PT/AGENTS.md/original/"
 "historical scripts. ISSUE-P07-010 OPEN.")

BUMP_SUFFIX_0294 = ("；v7（S-20261215-009 波6）：+31 条 W6 router/mux 族映射（动词模板 8×3+Group 族 "
                 "2×3+mux.ServeHTTP；itab 0x1b05ff8 九槽/0x1afb838 两槽亲读；增补槽 Handlers/"
                 "RouteTable d46765d 先例）+summary 144→175/261，sha/size 随写入重算")

FP_NOTE = ("；【S-20261215-009 MOD-040 波6 R06】router/mux 族 asm-first（{tpl}；装配面/闭包坐标见 "
           "router.go 注记；itab/字段/方法串亲读；映射 ART-P07-0312/0313/0314）")

BT_R4F_NOTE = ("；波6 交付（S-20261215-009）：175/261 R06。实证：go-lego go1.21.5 build rc=0+gin-core "
              "plain+-race 全绿+gofmt 零输出+vet clean+§12 零命中；反假绿五翻转全抓红（子代理二+主会话三）"
              "；中轮整改披露：子代理 itab 截断（3/9 方法）+假绿门禁误报（未编译态报绿）——主会话复核纠偏"
              "；ISSUE-P07-010 保持 OPEN")

VR_ENV = "linux/python3 -I / go1.21.5；真仓直跑实测"
VR_ROWS_SPEC = (
    ("VAL-P07-150", "STATIC_CONSISTENCY", "ART-P07-0048",
     "p07_register_common --self-test（公共模块合成自测）",
     "rc=0；SELF-TEST PASS", "rc=0；SELF-TEST PASS 行在输出中", "SELF-TEST PASS"),
    ("VAL-P07-151", "STATIC_CONSISTENCY", SELF_ART,
     "r4f --self-test（本轮脚本合成+盘面守卫自测）",
     "rc=0；SELF-TEST PASS", "rc=0；SELF-TEST PASS 行在输出中", "SELF-TEST PASS"),
    ("VAL-P07-152", "STATIC_CONSISTENCY", SELF_ART,
     "r4f 生产（含包络门禁+写盘后顺序终门）",
     "rc=0；OK P07-B50 wave6 written",
     "rc=0；OK P07-B50 wave6 written 行在输出中", "OK P07-B50 wave6 written"),
    ("VAL-P07-153", "STATIC_CONSISTENCY", SELF_ART,
     "r4f --verify（TPG_VERIFY_DEPTH=shallow）",
     "rc=0；R4F VERIFY PASS", "rc=0；R4F VERIFY PASS 行在输出中", "R4F VERIFY PASS"),
    ("VAL-P07-154", "STATIC_CONSISTENCY", SELF_ART,
     "裸验证器 p06_validate_registry.py",
     "rc=0；PASS 4206 rows 0 drift", "rc=0；快照 4206 行 PASS 0 drift", ""),
    ("VAL-P07-155", "STATIC_CONSISTENCY", SELF_ART,
     "gofmt -l reconstruction/go-lego/gin-core", "rc=0；空输出", "rc=0；空输出", ""),
    ("VAL-P07-156", "UNIT_TEST", SELF_ART,
     "gin-core 包 plain+-race 真实测试（go1.21.5）",
     "rc=0；两轮全 ok", "rc=0；两轮 ok 行在输出中", "ok"),
    ("VAL-P07-157", "UNIT_TEST", SELF_ART,
     "反假绿三翻转（主会话独立：POST 串/func1 传参/RouteTable 链长）",
     "三翻转各 FAIL + sha 逐位还原", "三翻转 FAIL 已记录 + 还原 sha 一致", "caught"),
    ("VAL-P07-158", "STATIC_CONSISTENCY", SELF_ART,
     "r4f --test-refusal（顺序执行，严禁与 verify/self-test 并发）",
     "rc=0；REFUSAL-TEST PASS 三注入全拒盘面零字节",
     "rc=0；REFUSAL-TEST PASS 行在输出中", "REFUSAL-TEST PASS"),
)

SELF_DESC = ("P07-B50 MOD-040 波6 router/mux 族 31 函数登记脚本（R4F，import p07_register_common）："
    "①交付断言+登记：router.go（ART-P07-0312 新行，31 函数：动词模板 8×3+Group 族 2×3+"
    "mux.ServeHTTP；ELF structType 0xfc19a0 'group'/0xfc1920 'engine' 字段亲读+itab "
    "0x1b05ff8 fun[0..8] 九槽/0x1afb838 两槽亲读+方法串/型名 rodata 亲读；wrapHandlers "
    "func1/func1.1 deferrecord 语义=恰一次 newContext+用户链先执行+deferred releaseContext "
    "回放+用户链接收被释放对象；增补槽 Handlers/RouteTable d46765d 先例）+router_test.go "
    "（ART-P07-0313 新行，9 测试组+反假绿）+w6_router_asm.jsonl（ART-P07-0314 新行，1358 "
    "指令取证样例）；②登记：0294 v6→v7（31 条 W6 映射重钉+summary 144→175/261）+FP 31 行 "
    "R00→R06+P02-002 v84→v85+BT +P07-B50 开批收口同轮+SH +S-20261215-009+CK 指针翻转"
    "（batch P07-B49→P07-B50/completed P07-B50）+MF 尾注+VR +VAL-P07-150..158+ART-P07-0315 "
    "自注册+快照 036 v164→v165（4206 行，snapshot_gate 全字段校验，bump 前置于快照）；③"
    "零触碰：0307-0311/IT/EVREG/PT/FP 其余行/AGENTS.md/original/历史脚本/冻结面；④核验面："
    "轮前裸验证器 drift 集=恰 {0294(MOD-040.json 盘面先行),0312,0313}（+0314 为未登记新文件"
    "不产生 drift）+公共模块 --self-test+本脚本 --self-test 合成正负对照+写盘后顺序终门"
    "（公共 self-test→r4f self-test→r4f verify→裸验证器 4206 行→gofmt→go test plain+race，"
    "严禁并发，rc/输出与 VR 不符即 FATAL 回滚）+§12 扫描零命中；⑤反假绿五翻转记录在案"
    "（子代理二+主会话三，最终字节）；⑥中轮整改披露：itab 截断 3/9+假绿门禁误报+双执行缺陷"
    "主会话修复；深度开关语义见 AGENTS §12.1；事务=一次性守卫+严格前置状态断言+"
    "BaseException 字节回滚+零触碰断言；自带 --self-test/--verify/--test-refusal")

SNAP165_DESC = ("VAL-P06-002 验证记录（v165：P07-B50 MOD-040 波6 router/mux 族 31 函数 R06"
  "（175/261）=router.go ART-P07-0312+router_test.go ART-P07-0313+w6_router_asm.jsonl "
  "ART-P07-0314 新行+MOD-040.json ART-P07-0294 v7（31 条 W6 映射+summary 175/261）+FP 31 行 "
  "ART-P02-002 v85+BT P07-B50+SH S-20261215-009+CK 指针翻转+VR 新增 VAL-P07-150..158+"
  "ART-P07-0315 r4f 自注册+反假绿五翻转全抓红）后最终文件集重生成，行数=4206=提交树登记"
  "行数，与 036 登记严格同步；生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 "
  "描述与 ISSUE-P06-014）")

SNAP165_FOLLOW = "；executed_at 跟随 v165 快照（P07-B50 波6交付轮）"

# ---- the 31 W6 members (fid, name, template) ----
MEMBERS = []
_m = json.load(open(f"{ROOT}/{MOD040}", encoding="utf-8"))
for x in sorted([y for y in _m["mappings"] if y.get("source_position") == "W6"],
                key=lambda z: int(z["function_id"].split("-")[1], 16)):
    sym = x["symbol"].split("gin-core.")[1]
    if ".func1.1" in sym:
        tpl = "deferred-release 闭包"
    elif ".func1" in sym:
        tpl = "wrapHandlers 闭包"
    elif "Group" in sym:
        tpl = "Group 装配"
    elif "ServeHTTP" in sym:
        tpl = "gin 直呼"
    else:
        tpl = "动词模板"
    MEMBERS.append((x["function_id"], sym, tpl))
FIDS = tuple(m[0] for m in MEMBERS)


def fp_note(member):
    fid, sym, tpl = member
    return FP_NOTE.replace("{tpl}", tpl)


# --------------------------- MOD-040.json patcher -----------------------------

SUMMARY_APPEND = ("波6（S-20261215-009）：+31 router/mux 族（动词模板 8×3+Group 族 2×3+"
                  "mux.ServeHTTP；itab 0x1b05ff8 九槽/0x1afb838 两槽亲读；增补槽 Handlers/"
                  "RouteTable d46765d 先例；反假绿五翻转全抓红），144→175/261。")


def build_mod040_v7(src):
    """MOD-040.json v6 -> v7: verify the 31 W6 mappings are present (written
    out-of-band), append the wave6 summary sentence. Mappings count unchanged
    (174). Refuses on any drift."""
    j = json.loads(src)
    if j.get("module_id") != "MOD-040":
        sys.exit(f"PATCHER REFUSAL: mod040 module_id {j.get('module_id')!r} drifted")
    ms = j.get("mappings")
    if not isinstance(ms, list) or len(ms) != 174:
        sys.exit(f"PATCHER REFUSAL: mod040 mappings {len(ms) if isinstance(ms, list) else '?'} != 174")
    byfid = {m.get("function_id"): m for m in ms}
    for fid in FIDS:
        m = byfid.get(fid)
        if m is None:
            sys.exit(f"PATCHER REFUSAL: {fid} W6 mapping missing")
        if m.get("source_position") != "W6" or m.get("r_state") not in ("R06", "R06_IMPLEMENTED"):
            sys.exit(f"PATCHER REFUSAL: {fid} not at the W6/R06 state")
        if not m.get("evidence"):
            sys.exit(f"PATCHER REFUSAL: {fid} evidence empty")
    if "波6（S-20261215-009）" in (j.get("summary") or ""):
        sys.exit("PATCHER REFUSAL: summary already carries the wave6 statement (target spent)")
    j["summary"] = (j.get("summary") or "") + SUMMARY_APPEND
    return json.dumps(j, ensure_ascii=False, indent=2)


# ------------------------------ FP builder ------------------------------------

FP_COL13_TAIL = "）"  # wave6 rows: col13 ends with the wave5-style closing paren or is plain


def build_fp(fp_rows, T):
    """function_progress 31-row advance (pure function): R00 -> R06_IMPLEMENTED;
    last_session/last_updated set; the delivery ART ids appended to
    artifact_ids; the per-template wave6 note appended."""
    out = [r[:] for r in fp_rows]
    idx = {r[0]: i for i, r in enumerate(out)}
    for m in MEMBERS:
        fid = m[0]
        i = idx.get(fid)
        if i is None:
            sys.exit(f"FATAL: function_progress: {fid} row missing")
        r = out[i]
        if r[2] != "R00_NOT_STARTED":
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} not at R00 "
                     f"({r[2]!r} - target spent)")
        if "波6 R06】" in r[13]:
            sys.exit(f"PRE-WRITE REFUSAL: function_progress {fid} already carries "
                     "the wave6 note (target spent)")
        r[2] = "R06_IMPLEMENTED"
        r[7] = "UNIT_TEST_PASS"
        r[9] = "R06_VERIFIED"
        r[10] = SESSION
        r[11] = T
        sep = "" if not r[13] else ("；" if not r[13].endswith("；") else "")
        r[13] = r[13] + sep + "ART-P07-0312;ART-P07-0313;ART-P07-0314" + fp_note(m)
    return out


def build_bt(bt_rows):
    out = common.append_note(bt_rows, 0, 15, "P07-B49", BT_R4F_NOTE,
                             want_pre_tail=BT_W2_NOTE_TAIL, tag="bt-b49-w6")
    return common.append_row(out, BT_B50_ROW, want_tail_id="P07-B49", tag="bt-b50")


def build_ck(c, T):
    return common.checkpoint_update(
        c,
        {"last_session_id": SESSION,
         "last_checkpoint_time": T,
         "next_session_plan": R4F_CK_NEXT_PLAN,
         "last_completed_task_id": BATCH,   # the delivery-round flip
         "current_batch_id": BATCH,          # P07-B49 -> P07-B50
        },
        want={"status": "P07_IN_PROGRESS",
              "current_phase": "P07_IN_PROGRESS",
              "current_module_id": "MOD-040",
              "current_batch_id": "P07-B49",
              "last_completed_task_id": "P07-B49-W1",
              "last_session_id": PREV_SESSION,
              "last_checkpoint_time": PREV_ANCHOR,
              "next_session_plan": CK_R4E_PLAN},
        notes_append=CK_R4F_NOTE,
        notes_spent_marker=CK_R4F_PREFIX,
        notes_guard_prefix=CK_R4E_PREFIX,
        tag="ck")


def build_mf(m, T):
    return common.manifest_update(m, MF_R4F_NOTE, MF_R4F_PREFIX, MF_R4E_PREFIX,
                                  status_expect=MF_STATUS_OK,
                                  binary_id_expect=BINARY_ID, tag="mf")


def build_sh(sh_rows, T):
    row = [SESSION, "2026-12-15", "P07-B50 MOD-040 波6 交付轮：gin-core router/mux 族 31 函数 "
           "R06（175/261）", "P07", BATCH, ";".join(FIDS),
           SH_ROW_WORK.replace("{T}", T), SH_ROW_ARTS, "31", "0", "0",
           "tracking/session/session_checkpoint.json", R4F_CK_NEXT_PLAN,
           SH_ROW_NOTES.replace("{T}", T)]
    assert len(row) == 14
    return common.append_row(sh_rows, row, want_tail_id=PREV_SESSION, tag="sh")


SH_ROW_WORK = ("p07_dirrect_r4f_register.py 生产（ART-P07-0315 自注册，快照 v165@4206 行 0 drift，"
              "锚点 {T}，bump 前置于快照）；①W6 取证：w6_router_asm.jsonl 1358 指令逐条+ELF "
              "structType 0xfc19a0 'group'/0xfc1920 'engine' 字段名亲读+itab 0x1b05ff8 fun[0..8] "
              "九槽（fun[9]=0x10f3cb9 非函数指针边界）+0x1afb838 两槽亲读+rodata 方法串逐动词 len "
              "亲读+HandlerFunc 定义类型（0xed90a0 型名独立）+冻结消费面（router_web.go g.POST/"
              "middleware 测试族增补槽）；②31 函数三模板（动词 8×3/Group 2×3/ServeHTTP）落位 "
              "router.go（wrapHandlers func1/func1.1 deferrecord 语义=恰一次 newContext+用户链先"
              "执行+deferred releaseContext 回放+用户链接收被释放对象）+router_test.go 9 测试组；"
              "③增补槽 Handlers/RouteTable（d46765d 先例，冻结测试面契约，itab 无此二方法）+"
              "router.engine 增补承载字段披露；④反假绿五翻转全抓红（子代理二+主会话独立三：POST "
              "串/func1 传参/RouteTable 链长，sha 逐位还原）；⑤中轮整改披露：子代理 itab 截断"
              "（3/9 方法）+假绿门禁误报（未编译态报绿）+toGinHandler 双执行缺陷——主会话复核"
              "纠偏修复；⑥登记：0294 v7+FP 31 行 R06+P02-002 v85+BT P07-B49 尾注+P07-B50 新行"
              "开批收口同轮+SH 本行+CK 指针翻转+MF 尾注+VR +VAL-P07-150..158+0312/0313/0314/"
              "0315 自注册+快照 036 v165；⑦零触碰：0307-0311/IT/EVREG/PT/FP 其余行/AGENTS.md/"
              "original/历史脚本；⑧门禁：公共模块 --self-test+r4f --self-test+r4f --verify+裸"
              "验证器 4206 行 0 drift+gofmt 零输出+go build rc=0+gin-core plain+-race 全绿+"
              "§12 零命中；--test-refusal 顺序执行严禁并发")
SH_ROW_ARTS = ("ART-P07-0315（本脚本 REGISTRATION_SCRIPT）；ART-P07-0312 v1（router.go 31 函数）；"
              "ART-P07-0313 v1（router_test.go 9 测试组）；ART-P07-0314 v1（w6_router_asm.jsonl "
              "取证样例）；ART-P07-0294 v7（MOD-040.json 174 映射 summary 175/261）；"
              "ART-P02-002 v85（FP 字节重钉）；ART-P06-036 v165（快照重生成）；BT P07-B49 尾注+"
              "P07-B50 新行开批+收口同轮；validation_results VAL-P07-150..158 九行")
SH_ROW_NOTES = ("三模板同族批量（动词模板经 GET 锚 0xd0e6c0 验证后放量）；增补槽=冻结测试面契约"
               "非二进制面（如实披露）；itab 九槽边界（fun[9] 非函数指针）亲读；锚点 {T}；36/036 v165")


def build_vr(vr_rows, T):
    out = [r[:] for r in vr_rows]
    # the VAL-P06-002 executed_at couples to the snapshot bump (r4e/r4d precedent)
    i2 = common.find_row(out, 0, "VAL-P06-002", "VAL-P06-002")
    r2 = out[i2]
    if SNAP165_FOLLOW in r2[15]:
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 v165 marker already present")
    if not r2[15].endswith(SNAP165_FOLLOW.replace(SNAP165_FOLLOW, "；executed_at 跟随 v164 快照（P07-B49 整改②登记）")):
        sys.exit("PRE-WRITE REFUSAL: VAL-P06-002 not at the v164 tail")
    r2[14] = T
    r2[15] = r2[15] + SNAP165_FOLLOW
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
    """The three new deliverable rows + the self row + the FP re-pin + the
    0294 bump. Bump order: deliverables BEFORE the snapshot regeneration."""
    out = [r[:] for r in ar0]
    out = common.bump_in_place_row(out, "ART-P07-0294", MOD040, T, blobs[MOD040],
                                   BUMP_SUFFIX_0294, "6", SESSION, tag="bump-0294")
    idx = [i for i, rr in enumerate(out[1:], 1) if rr and rr[0] == FP_ROW_ART]
    if len(idx) != 1:
        sys.exit(f"FATAL: {FP_ROW_ART} rows {len(idx)} != 1")
    r = out[idx[0]]
    if r[10] != "84":
        sys.exit(f"PRE-WRITE REFUSAL: {FP_ROW_ART} version {r[10]!r} != 84")
    r[8] = str(os.path.getsize(f"{ROOT}/{FP}"))
    r[9] = common.sha256(f"{ROOT}/{FP}")
    r[10] = "85"
    r[11] = T
    r[12] = SESSION
    for aid, rel, atype, fmt, desc in (
            ("ART-P07-0312", ROUTER_GO, "SOURCE_CODE", "Go", SELF_DESC_ROUTER),
            ("ART-P07-0313", ROUTER_TEST, "TEST_CODE", "Go", SELF_DESC_TEST),
            ("ART-P07-0314", ASM_SAMPLE, "EVIDENCE", "JSONL", SELF_DESC_ASM)):
        blob = open(f"{ROOT}/{rel}", "rb").read()
        row = [aid, TASK, BATCH, "", "", atype, rel, fmt,
               str(len(blob)), hashlib.sha256(blob).hexdigest(), "1", T,
               SESSION, desc, "VERIFIED", "ART-P07-0294"]
        out = common.append_registry_row(out, row, tag=f"reg-{aid}")
    out = common.append_registry_row(out, common.build_registry_row(
        SELF_ART, TASK, BATCH, "REGISTRATION_SCRIPT", SCRIPT_REL,
        os.path.abspath(__file__), SELF_DESC, T, SESSION,
        related="ART-P07-0048;ART-P07-0311"), tag="reg-0315")
    return out


SELF_DESC_ROUTER = ("MOD-040 波6 gin-core router/mux 族 31 函数实现（动词模板 8×3+Group 族 2×3+"
                    "mux.ServeHTTP；ELF structType 0xfc19a0/0xfc1920 字段名亲读+itab "
                    "0x1b05ff8 九槽/0x1afb838 两槽+方法串/型名 rodata 亲读；wrapHandlers "
                    "func1/func1.1 deferrecord 语义；增补槽 Handlers/RouteTable+engine 承载"
                    "字段披露）")
SELF_DESC_TEST = ("MOD-040 波6 router/mux 行为面：9 测试组（7 动词真引擎分发/Any 7 方法计数/"
                  "Group 嵌套+链序/wrapHandlers 生命周期/组中间件链/接口面 itab 装配/增补槽 "
                  "RouteTable+Handlers/mux ServeHTTP 委托/反假绿翻转记录）")
SELF_DESC_ASM = ("MOD-040 波6 取证样例：router/mux 族 31 函数 1358 指令逐条（冻结 Ghidra DB "
                 "提取；主证据，取证过程可复算）")

BT_B50_ROW = [
    BATCH, "MOD-040",
    "MOD-040 波6：gin-core router/mux 族（31 函数）",
    "动词模板 8×3（8 动词经 GET 锚 0xd0e6c0 验证后放量组批）+Group 族 2×3+mux.ServeHTTP；"
    "增补槽 Handlers/RouteTable（冻结测试面契约，d46765d 先例）；深度=R02..R06 每函数源码实现；"
    "占位纪律=零占位；编译 P09 阻塞不涉（go-lego 模块独立编译）",
    ";".join(FIDS), "31",
    "P2_MED",
    "P07-B49",
    "8", "8", "COMPLETED", SESSION,
    "analysis/disassembly/samples/w6_router_asm.jsonl(ART-P07-0314);"
    "analysis/disassembly/db(ART-P04-009);tracking/csv/function_master.csv(ART-P02-001);"
    "analysis/reconstruction/source_mapping/MOD-040.json(ART-P07-0294);"
    "reconstruction/go-lego/gin-core/context_impl.go(波5 已交付依赖面)",
    "reconstruction/go-lego/gin-core/router.go(新文件 31 函数，收口登记);"
    "reconstruction/go-lego/gin-core/router_test.go(新文件 9 测试组);"
    "analysis/reconstruction/source_mapping/MOD-040.json(174 映射 summary 175/261);"
    "tracking/csv/function_progress.csv(31 行 R06);tracking/csv/module_tasks.csv(MOD-040 注记)",
    "三方一致 31/31（mapping.file 存在+symbol 解析+映射 r_state==FP 列）；函数头四要素 31/31；"
    "itab 0x1b05ff8 九槽+fun[9] 边界亲读；增补槽披露 5/5；反假绿五翻转全抓红（最终字节）；"
    "gofmt 零输出；§12 零命中；本批 --verify PASS",
    "①开批+收口同轮（S-20261215-009 R4F 单轮，B22/R3 先例）；②同族模板放量（GET 锚验证后"
    "8 动词组批）；③中轮整改披露：子代理 itab 截断（3/9 方法集误判——主会话 0x1b05ff8+24 "
    "复读九槽纠偏）+假绿门禁误报（Routes() 编译错误态报门禁全绿——主会话独立复跑抓红）+"
    "toGinHandler 双执行缺陷（per-handler newContext 违 func1 恰一次语义）——主会话终字节修复"
    "（h(cc) 传参+wrapHandlers 接线）；④反假绿五翻转（子代理二+主会话三：POST 串/func1 传参/"
    "RouteTable 链长）全抓红 sha 逐位还原；⑤增补槽 Handlers/RouteTable+engine 承载字段"
    "（d46765d 先例，冻结测试面契约，如实披露非二进制面）；⑥快照 bump 前置（B49 首跑教训"
    "固化）；⑦验收 criteria 达成：三方一致 31/31+函数头四要素 31/31+itab 九槽边界亲读+"
    "增补槽披露 5/5+反假绿五翻转+gofmt 零输出+§12 零命中+本批 --verify PASS",
]
assert len(BT_B50_ROW) == 16


# ------------------------- delivered-plane checks ------------------------------

def deliverable_findings(post):
    """The wave6 mechanical sweep: templates wired (no dead wrapHandlers), the
    func1 exactly-once semantics, the 9-method interface, the augmentation
    slots, and the flip-record constants."""
    out = []
    s = open(f"{ROOT}/{ROUTER_GO}", encoding="utf-8").read()
    t = open(f"{ROOT}/{ROUTER_TEST}", encoding="utf-8").read()
    # func1 exactly-once + cc argument
    if "h(cc) // 用户链接收装配后的 core Context（func1.1 释放的同一对象）" not in s:
        out.append("impl: the func1 cc-argument face missing")
    if "\n\t\t\th(c)\n" in s:
        out.append("impl: the wrong h(c) argument form present")
    # wrapHandlers wired into the registration face (not dead code)
    if "wrapHandlers(handlers[:len(handlers):len(handlers)])" not in s:
        out.append("impl: toGinHandler does not route through wrapHandlers")
    # 9-method RouterGroup interface
    for v in ("Any", "DELETE", "GET", "Group", "HEAD", "OPTIONS", "PATCH", "POST", "PUT"):
        if f"\t{v}(" not in s.split("type RouterGroup interface {")[1].split("}")[0]:
            out.append(f"impl: RouterGroup interface lacks {v}")
    # augmentation slots + disclosure
    if "增补槽（d46765d 先例" not in s or "func (r *router) RouteTable()" not in s \
            or "func (r *router) Handlers()" not in s:
        out.append("impl: the augmentation slots missing/undisclosed")
    # struct fields
    if "group  *gin.RouterGroup" not in s or "engine *gin.Engine" not in s:
        out.append("impl: the struct field faces drifted")
    # tests: the flip records + the interface-face POST contract
    if "TestAntiFalseGreenFlipRecords" not in t:
        out.append("test: the flip-record test missing")
    if "rgIf.POST" not in t:
        out.append("test: the interface-face POST contract missing")
    if t.count("func Test") < 9:
        out.append("test: fewer than 9 test groups")
    return out


# ------------------------------- production ------------------------------------

def run_production(T):
    if T != ANCHOR:
        sys.exit(f"PRECONDITION REFUSAL: the anchor {T} != the pre-committed "
                 f"R4F anchor {ANCHOR}")
    ar0 = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar0, 16, "artifact_registry(pre)")
    byid = {r[0]: r for r in ar0[1:]}

    # ---- ONE-SHOT guard ----
    hits = []
    if SELF_ART in byid:
        hits.append(f"artifact_registry: {SELF_ART} already present")
    _ck0 = json.load(open(f"{ROOT}/{CK}"))
    _mf0 = json.load(open(f"{ROOT}/{MF}"))
    if CK_R4F_PREFIX in _ck0.get("notes", ""):
        hits.append("checkpoint: R4F paragraph already present")
    if _ck0.get("last_session_id") == SESSION:
        hits.append("checkpoint: last_session_id already " + SESSION)
    if MF_R4F_PREFIX in _mf0.get("notes", ""):
        hits.append("manifest: R4F paragraph already present")
    _vr0 = common.read_csv(f"{ROOT}/{VR}")
    if len(_vr0[0]) != 16:
        sys.exit("FATAL: validation_results(pre): header drifted")
    for r in _vr0[1:][-8:]:
        if len(r) != 16:
            sys.exit(f"FATAL: validation_results(pre): tail row {r[0]} col mismatch")
    _spec_ids = {x[0] for x in VR_ROWS_SPEC}
    if any(r and r[0] in _spec_ids for r in _vr0[1:]):
        hits.append("validation_results: VAL-P07-150..158 rows already present")
    _v2m = [r for r in _vr0[1:] if r and r[0] == "VAL-P06-002"]
    if len(_v2m) == 1 and SNAP165_FOLLOW in _v2m[0][15]:
        hits.append("validation_results: VAL-P06-002 v165 marker already present")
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
    if any(r and r[0] == BATCH for r in _bt0g[1:]):
        hits.append(f"batch_tasks: {BATCH} row already present")
    if BT_R4F_NOTE in "".join(r[15] for r in _bt0g[1:] if r and r[0] == "P07-B49"):
        hits.append("batch_tasks: P07-B49 already carries the wave6 note")
    for aid, want_v in (("ART-P07-0294", "7"), (FP_ROW_ART, "85"),
                        (SNAP_ROW, "165"), ("ART-P07-0312", "1"),
                        ("ART-P07-0313", "1"), ("ART-P07-0314", "1")):
        r = byid.get(aid)
        if r is not None and r[10] == want_v:
            hits.append(f"artifact_registry: {aid} already at v{want_v}")
    if hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially "
                 "executed) -> " + "; ".join(hits) + "; refusing to re-run")

    # ---- preconditions ----
    if _ck0.get("status") != "P07_IN_PROGRESS" \
            or _ck0.get("current_phase") != "P07_IN_PROGRESS" \
            or _ck0.get("current_batch_id") != "P07-B49" \
            or _ck0.get("current_module_id") != "MOD-040" \
            or _ck0.get("last_completed_task_id") != "P07-B49-W1" \
            or _ck0.get("last_checkpoint_time") != PREV_ANCHOR \
            or _ck0.get("last_session_id") != PREV_SESSION:
        sys.exit("PRECONDITION REFUSAL: checkpoint not at the post-R4E state")
    if _ck0.get("last_session_id") != (_sh0[-1][0] if _sh0 and _sh0[-1] else None):
        sys.exit("PRECONDITION REFUSAL: session-pointer desync at the R4F base")
    if _ck0.get("next_session_plan") != CK_R4E_PLAN:
        sys.exit("PRECONDITION REFUSAL: checkpoint plan drifted")
    if CK_R4F_PREFIX in _ck0.get("notes", "") \
            or CK_R4E_PREFIX not in _ck0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: checkpoint notes drifted")
    if _mf0.get("status") != MF_STATUS_OK or _mf0.get("binary_id") != BINARY_ID:
        sys.exit("PRECONDITION REFUSAL: manifest status/binary_id drifted")
    if MF_R4F_PREFIX in _mf0.get("notes", "") \
            or MF_R4E_PREFIX not in _mf0.get("notes", ""):
        sys.exit("PRECONDITION REFUSAL: manifest notes drifted")
    if len(ar0) - 1 != REG_ROWS_PRE or not ar0 or not ar0[-1] \
            or ar0[-1][0] != REG_TAIL_PREV:
        sys.exit(f"PRECONDITION REFUSAL: artifact_registry state drifted "
                 f"(rows={len(ar0) - 1}, tail={(ar0[-1][0] if ar0 and ar0[-1] else None)!r})")
    for aid, rel, want_v in (("ART-P07-0307", "reconstruction/go-lego/gin-core/context.go", "1"),
                             ("ART-P07-0308", "reconstruction/go-lego/gin-core/context_impl.go", "2"),
                             ("ART-P07-0309", "reconstruction/go-lego/gin-core/context_test.go", "2"),
                             ("ART-P07-0310", "reconstruction/go-lego/pkg/logger/logger_test.go", "1"),
                             ("ART-P07-0295", "reconstruction/go-lego/go.mod", "5"),
                             ("ART-P07-0296", "reconstruction/go-lego/go.sum", "5"),
                             ("ART-P07-0306", "reconstruction/go-lego/pkg/logger/logger_test.go", "2"),
                             ("ART-P07-0311", "automation/scripts/p07_dirrect_r4e_register.py", "1")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"PRECONDITION REFUSAL: {aid} not at the v{want_v} "
                     "reg==disk zero-touch state")
    r294 = byid.get("ART-P07-0294")
    if r294 is None or r294[10] != "6" or r294[6] != MOD040:
        sys.exit("PRECONDITION REFUSAL: ART-P07-0294 not at the v6 row state")
    _rfp = byid.get(FP_ROW_ART)
    if _rfp is None or _rfp[10] != "84" \
            or _rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or _rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"PRECONDITION REFUSAL: {FP_ROW_ART} not at the v84 pin")
    _r036 = byid.get(SNAP_ROW)
    if _r036 is None or _r036[10] != "164" \
            or not (_r036[13] or "").endswith(
                "后最终文件集重生成，行数=4202=提交树登记行数，与 036 登记严格同步；生成经 "
                "p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）"):
        sys.exit(f"PRECONDITION REFUSAL: {SNAP_ROW} not at the v164 pin")
    _snap0 = json.load(open(f"{ROOT}/{SNAP}", encoding="utf-8"))
    if _snap0.get("rows_total") != REG_ROWS_PRE or _snap0.get("result") != "PASS" \
            or _snap0.get("executed_at") != _r036[11] or _r036[11] != PREV_ANCHOR:
        sys.exit("PRECONDITION REFUSAL: snapshot state drifted")
    if len(_v2m) != 1 or _v2m[0][14] != PREV_ANCHOR \
            or not _v2m[0][15].endswith(SNAP165_FOLLOW.replace(
                SNAP165_FOLLOW, "；executed_at 跟随 v164 快照（P07-B49 整改②登记）")):
        sys.exit("PRECONDITION REFUSAL: VAL-P06-002 not at the v164 tail state")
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
            or _bt0g[-1][0] != "P07-B49" or _bt0g[-1][10] != "COMPLETED":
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
    # the pre-round bare validator: drift = the out-of-band face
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
    want_drift = {"ART-P07-0294"}
    got_drift = {d.get("artifact_id") for d in (_vres.get("drift") or [])}
    # router.go/router_test.go/asm-sample are NEW files (not in the registry
    # pre-round) — they produce no drift; MOD-040.json is the only drifted row
    if got_drift != want_drift or _vres.get("missing") != []:
        sys.exit(f"PRECONDITION REFUSAL: pre-R4F bare validator drift "
                 f"{sorted(got_drift)!r} != the out-of-band face "
                 f"{sorted(want_drift)!r} / missing {_vres.get('missing')!r}")
    r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/go-lego/gin-core"],
                       capture_output=True, text=True)
    if r.returncode != 0 or r.stdout.strip():
        sys.exit(f"PRE-WRITE REFUSAL: gofmt -l not clean: {r.stdout.strip()[:200]}")

    # ---- dry-run ----
    m40_new = build_mod040_v7(open(f"{ROOT}/{MOD040}", encoding="utf-8").read())
    new_fp = build_fp(_fp0, T)
    new_bt = build_bt(_bt0g)
    new_ck = build_ck(json.loads(json.dumps(_ck0)), T)
    new_mf = build_mf(json.loads(json.dumps(_mf0)), T)
    new_sh = build_sh(_sh0, T)
    new_vr = build_vr(_vr0, T)
    blobs = {MOD040: m40_new}
    new_ar = build_registry(ar0, T, blobs)
    final_rows = len(new_ar) - 1
    if final_rows != FINAL_ROWS:
        sys.exit(f"DRY-RUN FAIL: final rows {final_rows} != {FINAL_ROWS}")
    common.scan_new_files("production", [os.path.abspath(__file__),
                                         f"{ROOT}/{ROUTER_GO}",
                                         f"{ROOT}/{ROUTER_TEST}",
                                         f"{ROOT}/{ASM_SAMPLE}"],
                          extra_exclude=(BINARY_ID.split(":")[1],))
    common.scan_new_record_texts(
        CK_R4F_NOTE, MF_R4F_NOTE, SH_ROW_WORK.replace("{T}", T),
        SH_ROW_NOTES.replace("{T}", T), SH_ROW_ARTS, R4F_CK_NEXT_PLAN,
        SNAP165_FOLLOW, SNAP165_DESC, SELF_DESC, SELF_DESC_ROUTER,
        SELF_DESC_TEST, SELF_DESC_ASM, BT_R4F_NOTE, BUMP_SUFFIX_0294,
        SUMMARY_APPEND, BT_B50_ROW[15], BT_B50_ROW[2], BT_B50_ROW[3],
        *(fp_note(m) for m in MEMBERS),
        *(x[4] + x[5] + x[6] for x in VR_ROWS_SPEC))

    # ============ Transaction ============
    plane = [REG, SNAP, VR, IT, SH, CK, MF, BT, PT, FP, MT,
             "AGENTS.md", EVREG, MOD040,
             "reconstruction/go-lego/gin-core/context.go",
             "reconstruction/go-lego/gin-core/context_impl.go",
             "reconstruction/go-lego/gin-core/context_test.go",
             "reconstruction/go-lego/pkg/logger/logger_test.go",
             "reconstruction/go-lego/go.mod", "reconstruction/go-lego/go.sum",
             "automation/scripts/p07_dirrect_r4e_register.py",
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
        assert r36[10] == "164", r36[10]
        r36[8] = str(os.path.getsize(f"{ROOT}/{SNAP}"))
        r36[9] = common.sha256(f"{ROOT}/{SNAP}")
        r36[10] = "165"
        r36[11] = T
        r36[12] = SESSION
        r36[13] = r36[13] + SNAP165_DESC
        r36[14] = "VERIFIED"
        common.atomic_write(f"{ROOT}/{REG}", common.rows_to_bytes(new_ar))
        common.assert_cols(common.read_csv(f"{ROOT}/{REG}"), 16,
                           "artifact_registry(final)")

        # ---- 盘面重算 ----
        _arf = common.read_csv(f"{ROOT}/{REG}")
        _b = {x[0]: x for x in _arf[1:]}
        for aid, rel in ((SELF_ART, SCRIPT_REL), ("ART-P07-0294", MOD040),
                         (FP_ROW_ART, FP), (SNAP_ROW, SNAP)):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: the bumped {aid} pin does not match the "
                         "on-disk bytes (盘面重算 mismatch)")
        for aid, rel in (("ART-P07-0312", ROUTER_GO), ("ART-P07-0313", ROUTER_TEST),
                         ("ART-P07-0314", ASM_SAMPLE)):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}") \
                    or _b[aid][8] != str(os.path.getsize(f"{ROOT}/{rel}")):
                sys.exit(f"FATAL: the new {aid} pin does not match the on-disk bytes")
        for aid, rel in (("ART-P07-0307", "reconstruction/go-lego/gin-core/context.go"),
                         ("ART-P07-0308", "reconstruction/go-lego/gin-core/context_impl.go"),
                         ("ART-P07-0309", "reconstruction/go-lego/gin-core/context_test.go"),
                         ("ART-P07-0310", "reconstruction/go-lego/pkg/logger/logger_test.go"),
                         ("ART-P07-0311", "automation/scripts/p07_dirrect_r4e_register.py")):
            if _b[aid][9] != common.sha256(f"{ROOT}/{rel}"):
                sys.exit(f"FATAL: the zero-touch face {aid} drifted")

        # ---- zero-touch integrity ----
        common.assert_zero_touch(states, [
            f"{ROOT}/{x}" for x in
            ("AGENTS.md", EVREG, IT, PT,
             "reconstruction/go-lego/gin-core/context.go",
             "reconstruction/go-lego/gin-core/context_impl.go",
             "reconstruction/go-lego/gin-core/context_test.go",
             "reconstruction/go-lego/pkg/logger/logger_test.go",
             "reconstruction/go-lego/go.mod", "reconstruction/go-lego/go.sum",
             "automation/scripts/p07_dirrect_r4e_register.py",
             "automation/scripts/p07_register_common.py")])
        if common.read_csv(f"{ROOT}/{IT}") != [r[:] for r in _it0]:
            sys.exit("FATAL: ZERO-TOUCH violated: issue_tracker rows modified")
        if common.read_csv(f"{ROOT}/{EVREG}") != [r[:] for r in _ev0]:
            sys.exit("FATAL: ZERO-TOUCH violated: evidence_registry rows modified")
        if common.read_csv(f"{ROOT}/{PT}") != [r[:] for r in _pt0]:
            sys.exit("FATAL: ZERO-TOUCH violated: project_tasks rows modified")
        _bt_now = common.read_csv(f"{ROOT}/{BT}")
        if len(_bt_now) != len(_bt0g) + 1 \
                or _bt_now[:BT_ROWS_PRE] != [r[:] for r in _bt0g[:BT_ROWS_PRE]] \
                or _bt_now[BT_ROWS_PRE][:15] != _bt0g[BT_ROWS_PRE][:15] \
                or _bt_now[BT_ROWS_PRE][15] != _bt0g[BT_ROWS_PRE][15] + BT_R4F_NOTE:
            sys.exit("FATAL: ZERO-TOUCH violated: batch_tasks pre-round rows modified")
        b49_now = [x for x in _bt_now[1:] if x and x[0] == "P07-B49"][0]
        b49_pre = [x for x in _bt0g[1:] if x and x[0] == "P07-B49"][0]
        if b49_now[:15] != b49_pre[:15] \
                or b49_now[15] != b49_pre[15] + BT_R4F_NOTE:
            sys.exit("FATAL: ZERO-TOUCH violated: batch_tasks P07-B49 moved beyond the note")
        if not common.snapshot_prefix(states, f"{ROOT}/{SH}"):
            sys.exit("FATAL: ZERO-TOUCH violated: session_history pre-round rows modified")
        _vr_now = common.read_csv(f"{ROOT}/{VR}")
        if len(_vr_now) != len(_vr0) + len(VR_ROWS_SPEC):
            sys.exit("FATAL: validation_results row count drifted")
        _i_v2e = common.find_row(_vr0, 0, "VAL-P06-002", "zt-vr")
        for _j, (_a, _b2) in enumerate(zip(_vr0, _vr_now)):
            if _j == _i_v2e:
                if _b2[:14] != _a[:14] or _b2[14] != T \
                        or _b2[15] != _a[15] + SNAP165_FOLLOW:
                    sys.exit("FATAL: ZERO-TOUCH violated: VAL-P06-002 moved beyond "
                             "the v165 follow coupling")
                continue
            if _a != _b2:
                sys.exit("FATAL: ZERO-TOUCH violated: validation_results pre-round "
                         "rows modified")
        _fp_now = common.read_csv(f"{ROOT}/{FP}")
        if len(_fp_now) != len(_fp0):
            sys.exit("FATAL: function_progress row count drifted")
        _fp_idx = {r[0]: i for i, r in enumerate(_fp0[1:], 1)}
        for i, (a, b2) in enumerate(zip(_fp0, _fp_now)):
            if i == 0:
                continue
            if a != b2 and a[0] not in set(FIDS):
                sys.exit(f"FATAL: ZERO-TOUCH violated: function_progress {a[0]} modified")
        f = deliverable_findings(post=True)
        if f:
            sys.exit("FATAL: deliverable findings post-write:\n"
                     + "\n".join(f"  {x}" for x in f[:20]))

        # ---- POST-WRITE TERMINAL GATE: strictly sequential ----
        for path, args, marker, vid in (
                (f"{ROOT}/automation/scripts/p07_register_common.py",
                 ("--self-test",), "SELF-TEST PASS", "VAL-P07-150"),
                (os.path.abspath(__file__), ("--self-test",), "SELF-TEST PASS",
                 "VAL-P07-151"),
                (os.path.abspath(__file__), ("--verify",), "R4F VERIFY PASS",
                 "VAL-P07-153")):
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
                     f"{g.returncode}, VR row VAL-P07-154); rolling back all files\n"
                     f"gave: {g.stdout[-400:]}")
        r = subprocess.run(["gofmt", "-l", f"{ROOT}/reconstruction/go-lego/gin-core"],
                           capture_output=True, text=True)
        if r.returncode != 0 or r.stdout.strip():
            sys.exit(f"FATAL: terminal gate failed (gofmt -l not clean, VR row "
                     f"VAL-P07-155); rolling back all files\n{r.stdout.strip()[:200]}")
        b = subprocess.run(["go", "build", "./..."], capture_output=True, text=True,
                           cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600)
        if b.returncode != 0:
            sys.exit(f"FATAL: terminal gate failed (go build rc={b.returncode}, "
                     f"VR row VAL-P07-156); rolling back all files\n"
                     f"{(b.stdout + b.stderr)[-800:]}")
        for extra in ([], ["-race", "-count=1"]):
            t = subprocess.run(["go", "test"] + extra + ["./gin-core/"],
                               capture_output=True, text=True,
                               cwd=f"{ROOT}/reconstruction/go-lego", timeout=3600)
            if t.returncode != 0 or "ok  " not in t.stdout:
                sys.exit(f"FATAL: terminal gate failed (go test {' '.join(extra)} "
                         f"rc={t.returncode}, VR row VAL-P07-156); rolling back all files\n"
                         f"{(t.stdout + t.stderr)[-800:]}")
    except BaseException:
        common.rollback(states)
        raise

    print("OK P07-B50 wave6 written with anchor " + T)
    print("  the router/mux family delivered: 31 functions R06 (175/261) in "
          "router.go/router_test.go + the 1358-instruction evidence sample; "
          "itab 9-method/2-method faces + augmentation slots; five independent "
          "flips caught on the final bytes; REG 4202->4206, MOD-040.json v7, "
          "FP 31 rows + ART-P02-002 v85, BT +P07-B50 same-round closure, "
          "SH +S-20261215-009, CK pointers flipped, VR +VAL-P07-150..158, "
          "self row ART-P07-0315, snapshot 036 v165 (4206 rows PASS 0 drift, "
          "bump-before-snapshot); zero-touch holds; terminal gate ran "
          "sequentially INSIDE the envelope")


# --------------------------------- verify ------------------------------------

def run_verify():
    """Post-state read-only verification (re-runnable)."""
    ar = common.read_csv(f"{ROOT}/{REG}")
    common.assert_cols(ar, 16, "artifact_registry(verify)")
    byid = {r[0]: r for r in ar[1:]}
    if len(ar) - 1 != FINAL_ROWS or not ar or not ar[-1] \
            or ar[-1][0] != SELF_ART:
        sys.exit(f"VERIFY FAIL: registry not at the R4F terminal state "
                 f"(rows={len(ar) - 1}, tail={(ar[-1][0] if ar and ar[-1] else None)!r})")
    blob = open(os.path.abspath(__file__), "rb").read()
    self_row = byid.get(SELF_ART)
    if self_row is None or self_row[10] != "1" or self_row[12] != SESSION \
            or self_row[6] != SCRIPT_REL \
            or self_row[9] != hashlib.sha256(blob).hexdigest() \
            or self_row[8] != str(len(blob)):
        sys.exit(f"VERIFY FAIL: {SELF_ART} not at the v1 {SESSION} reg==disk state")
    for aid, rel, want_v in (("ART-P07-0312", ROUTER_GO, "1"),
                             ("ART-P07-0313", ROUTER_TEST, "1"),
                             ("ART-P07-0314", ASM_SAMPLE, "1"),
                             ("ART-P07-0294", MOD040, "7")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[12] != SESSION or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} {SESSION} "
                     "reg==disk state")
        if aid == "ART-P07-0294" and not (r[13] or "").endswith(BUMP_SUFFIX_0294):
            sys.exit("VERIFY FAIL: 0294 lacks the v7 suffix")
    for aid, rel, want_v in (("ART-P07-0307", "reconstruction/go-lego/gin-core/context.go", "1"),
                             ("ART-P07-0308", "reconstruction/go-lego/gin-core/context_impl.go", "2"),
                             ("ART-P07-0309", "reconstruction/go-lego/gin-core/context_test.go", "2"),
                             ("ART-P07-0310", "reconstruction/go-lego/pkg/logger/logger_test.go", "1"),
                             ("ART-P07-0311", "automation/scripts/p07_dirrect_r4e_register.py", "1")):
        r = byid.get(aid)
        b = open(f"{ROOT}/{rel}", "rb").read()
        if r is None or r[10] != want_v or r[6] != rel \
                or r[9] != hashlib.sha256(b).hexdigest() \
                or r[8] != str(len(b)):
            sys.exit(f"VERIFY FAIL: {aid} not at the v{want_v} reg==disk state (zero-touch)")
    rfp = byid.get(FP_ROW_ART)
    if rfp is None or rfp[10] != "85" or rfp[12] != SESSION \
            or rfp[8] != str(os.path.getsize(f"{ROOT}/{FP}")) \
            or rfp[9] != common.sha256(f"{ROOT}/{FP}"):
        sys.exit(f"VERIFY FAIL: {FP_ROW_ART} not at the v85 pin")
    f = deliverable_findings(post=True)
    if f:
        sys.exit("VERIFY FAIL: deliverable findings:\n" + "\n".join(f"  {x}" for x in f[:20]))
    r36 = byid.get(SNAP_ROW)
    snap_path = f"{ROOT}/{SNAP}"
    if r36 is None or r36[10] != "165" or not r36[13].endswith(SNAP165_DESC):
        sys.exit("VERIFY FAIL: 036 not at v165")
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
    if ck.get("next_session_plan") != R4F_CK_NEXT_PLAN:
        sys.exit("VERIFY FAIL: checkpoint next_session_plan drifted")
    if ck.get("current_batch_id") != BATCH \
            or ck.get("last_completed_task_id") != BATCH \
            or ck.get("current_module_id") != "MOD-040":
        sys.exit("VERIFY FAIL: checkpoint completed/batch/module pointers "
                 f"must be {BATCH}/MOD-040 (the delivery-round flip)")
    if ck.get("last_checkpoint_time") != r36[11]:
        sys.exit("VERIFY FAIL: checkpoint time != 036 created_at")
    if CK_R4F_PREFIX not in ck.get("notes", "") \
            or CK_R4E_PREFIX not in ck.get("notes", ""):
        sys.exit("VERIFY FAIL: the checkpoint history paragraphs were rewritten")
    s9 = [x for x in sh[1:] if x and x[0] == SESSION]
    if len(s9) != 1 or s9[0][4] != BATCH or s9[0][3] != "P07" \
            or s9[0][8] != "31":
        sys.exit(f"VERIFY FAIL: the {SESSION} session row missing/drifted")
    if len(sh) - 1 != SH_ROWS_FINAL:
        sys.exit(f"VERIFY FAIL: session_history rows {len(sh) - 1} != {SH_ROWS_FINAL}")
    mf = json.load(open(f"{ROOT}/{MF}"))
    if mf.get("status") != MF_STATUS_OK or MF_R4F_PREFIX not in mf.get("notes", "") \
            or MF_R4E_PREFIX not in mf.get("notes", ""):
        sys.exit("VERIFY FAIL: manifest status/R4F paragraph drifted")
    vr = common.read_csv(f"{ROOT}/{VR}")
    if len(vr[0]) != 16:
        sys.exit("VERIFY FAIL: validation_results header drifted")
    _v2 = [x for x in vr[1:] if x and x[0] == "VAL-P06-002"]
    if len(_v2) != 1 or _v2[0][14] != r36[11] \
            or not _v2[0][15].endswith(SNAP165_FOLLOW):
        sys.exit("VERIFY FAIL: VAL-P06-002 not at the coupled v165 follow state")
    _spec = [x[0] for x in VR_ROWS_SPEC]
    _v7 = [x for x in vr[1:] if x and x[0] in set(_spec)]
    if [x[0] for x in _v7] != _spec \
            or any(x[10] != "PASS" or x[14] != r36[11] for x in _v7):
        sys.exit("VERIFY FAIL: the VAL-P07-150..158 rows missing/not-PASS/drifted")
    it = common.read_csv(f"{ROOT}/{IT}")
    common.assert_cols(it, 17, "issue_tracker(verify)")
    if len(it) - 1 != IT_ROWS or not it or not it[-1] \
            or it[-1][0] != "ISSUE-P07-010" or it[-1][8] != "OPEN":
        sys.exit("VERIFY FAIL: issue_tracker drifted (zero-touch)")
    bt = common.read_csv(f"{ROOT}/{BT}")
    common.assert_cols(bt, 16, "batch_tasks(verify)")
    if len(bt) - 1 != BT_ROWS_FINAL or not bt or not bt[-1] \
            or bt[-1][0] != BATCH or bt[-1][10] != "COMPLETED" \
            or bt[-1][11] != SESSION \
            or not bt[-1][15].endswith(BT_B50_ROW[15]):
        sys.exit("VERIFY FAIL: batch_tasks B50 row not at the same-round closure state")
    b49 = [x for x in bt[1:] if x and x[0] == "P07-B49"]
    if len(b49) != 1 or not b49[0][15].endswith(BT_R4F_NOTE):
        sys.exit("VERIFY FAIL: batch_tasks B49 row missing the wave6 note")
    fp = common.read_csv(f"{ROOT}/{FP}")
    common.assert_cols(fp, 15, "function_progress(verify)")
    n06 = sum(1 for x in fp[1:] if x[2] == "R06_IMPLEMENTED")
    if n06 != FP_R06_NEW:
        sys.exit(f"VERIFY FAIL: R06_IMPLEMENTED count {n06} != {FP_R06_NEW}")
    _fidx = {x[0]: x for x in fp[1:]}
    for m in MEMBERS:
        r = _fidx.get(m[0])
        if r is None or r[2] != "R06_IMPLEMENTED" or r[10] != SESSION \
                or "ART-P07-0312" not in r[13] \
                or not r[13].endswith(fp_note(m)):
            sys.exit(f"VERIFY FAIL: function_progress {m[0]} not at the R06 W6 state")
    mt = common.read_csv(f"{ROOT}/{MT}")
    common.assert_cols(mt, 14, "module_tasks(verify)")
    _mtd = {x[0]: x for x in mt[1:]}
    if _mtd.get("MOD-040", [""] * 14)[9] != "IN_PROGRESS":
        sys.exit("VERIFY FAIL: module_tasks MOD-040 status drifted")
    scan_files = [os.path.abspath(__file__), f"{ROOT}/{ROUTER_GO}",
                  f"{ROOT}/{ROUTER_TEST}", f"{ROOT}/{ASM_SAMPLE}"]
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
    print("R4F VERIFY PASS: the router/mux family delivered — 31 functions R06 "
          "(175/261); itab 9/2-method faces + augmentation slots; five "
          "independent flips caught; REG 4206 rows tail ART-P07-0315, "
          "MOD-040.json v7, FP 31 rows + ART-P02-002 v85, BT/SH/CK/MF synced, "
          "VR VAL-P07-150..158, snapshot 036 v165 (4206 rows PASS 0 drift); "
          "zero-touch holds; bump-before-snapshot")


# ------------------------------ test-refusal ---------------------------------

def run_test_refusal(T):
    """Drill: the ONE-SHOT guard refuses on pre-existing R4F records; every
    run leaves all files byte-unchanged (unconditional finally-restore)."""
    def _snapshot():
        files = [REG, SNAP, VR, SH, CK, MF, BT, FP, MOD040,
                 ROUTER_GO, ROUTER_TEST]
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
        ck["notes"] += CK_R4F_NOTE
        open(f"{ROOT}/{CK}", "w", encoding="utf-8").write(
            json.dumps(ck, ensure_ascii=False, indent=2) + "\n")
    _drill("b", _seed_ck, ("ONE-SHOT GUARD",))

    def _seed_mf():
        mf = json.load(open(f"{ROOT}/{MF}"))
        mf["notes"] += MF_R4F_NOTE
        open(f"{ROOT}/{MF}", "w", encoding="utf-8").write(
            json.dumps(mf, ensure_ascii=False, indent=2) + "\n")
    _drill("c", _seed_mf, ("ONE-SHOT GUARD",))
    print("REFUSAL-TEST PASS: pre-registered self row / pre-present R4F "
          "checkpoint paragraph / pre-present R4F manifest paragraph -> "
          "ONE-SHOT GUARD refusals; every drill left the plane byte-unchanged")


# -------------------------------- self-test ----------------------------------

def run_self_test():
    T = ANCHOR
    assert len(FIDS) == 31 and len(set(FIDS)) == 31
    assert FIDS == tuple(sorted(FIDS, key=lambda x: int(x.split("-")[1], 16))), \
        "the members must be in address order"
    assert {x[0] for x in VR_ROWS_SPEC} == {f"VAL-P07-{n}" for n in range(150, 159)}
    # MOD-040 patcher on synthetic rows (positive + spent + drift negatives)
    _syn = {"module_id": "MOD-040",
            "mappings": [{"function_id": f"X{i}", "source_position": "W6",
                          "r_state": "R06", "evidence": ["e"]}
                         for i in range(174)],
            "summary": "MOD-040 波1-5：144/261 R06。外审整改②（S-20261215-008）。"}
    for i, fid in enumerate(FIDS):
        _syn["mappings"][i]["function_id"] = fid
    _out = json.loads(build_mod040_v7(json.dumps(_syn, ensure_ascii=False)))
    assert len(_out["mappings"]) == 174
    assert "波6（S-20261215-009）" in _out["summary"]
    _syn["summary"] += "波6（S-20261215-009）"
    try:
        build_mod040_v7(json.dumps(_syn, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the spent summary accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    _syn["summary"] = "MOD-040 波1-5：144/261 R06。"
    _syn["mappings"] = _syn["mappings"][:173]
    try:
        build_mod040_v7(json.dumps(_syn, ensure_ascii=False))
        sys.exit("SELF-TEST FAIL: the short mapping list accepted")
    except SystemExit as e:
        if "PATCHER REFUSAL" not in str(e):
            raise
    # FP builder on synthetic rows (positive + spent negative)
    _fp = [["h"] * 15]
    for fid in FIDS:
        _fp.append([fid, "F01_DISCOVERED", "R00_NOT_STARTED", "", "", "", "", "",
                    "", "", "S-OLD", "2026-12-15T07:00:52Z", "", "ART-X", ""])
    _fp2 = build_fp(_fp, T)
    assert sum(1 for x in _fp2[1:] if x[2] == "R06_IMPLEMENTED") == 31
    assert all(x[10] == SESSION and "ART-P07-0312" in x[13] for x in _fp2[1:])
    try:
        build_fp(_fp2, T)
        sys.exit("SELF-TEST FAIL: the spent FP build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _fp_bad = [r[:] for r in _fp]
    _fp_bad[1][2] = "R06_IMPLEMENTED"
    try:
        build_fp(_fp_bad, T)
        sys.exit("SELF-TEST FAIL: the drifted FP state accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # BT builder on synthetic rows (positive + spent negative)
    _bt = [["h"] * 16, ["P07-B49", "MOD-040", "n", "s", "f", "75", "c", "d",
                        "8", "8", "COMPLETED", PREV_SESSION, "i", "o", "a",
                        "notes" + BT_W2_NOTE_TAIL]]
    _bt2 = build_bt(_bt)
    assert _bt2[1][15].endswith(BT_R4F_NOTE)
    try:
        build_bt(_bt2)
        sys.exit("SELF-TEST FAIL: the spent BT build accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # ck builder on synthetic rows (positive + flipped/drifted negatives)
    _ck = {"notes": "前文" + CK_R4E_PREFIX,
           "last_session_id": PREV_SESSION, "status": "P07_IN_PROGRESS",
           "current_phase": "P07_IN_PROGRESS", "current_batch_id": "P07-B49",
           "current_module_id": "MOD-040", "last_completed_task_id": "P07-B49-W1",
           "last_checkpoint_time": PREV_ANCHOR,
           "next_session_plan": CK_R4E_PLAN, "open_issue_ids": ["ISSUE-P06-050"]}
    _ck2 = build_ck(json.loads(json.dumps(_ck)), T)
    assert _ck2["last_session_id"] == SESSION
    assert _ck2["current_batch_id"] == BATCH     # the delivery flip
    assert _ck2["last_completed_task_id"] == BATCH
    assert _ck2["next_session_plan"] == R4F_CK_NEXT_PLAN
    assert CK_R4F_PREFIX in _ck2["notes"] and _ck2["notes"].startswith("前文")
    _bad = json.loads(json.dumps(_ck))
    _bad["next_session_plan"] = "drifted"
    try:
        build_ck(_bad, T)
        sys.exit("SELF-TEST FAIL: the drifted ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    _bad = json.loads(json.dumps(_ck))
    _bad["current_batch_id"] = BATCH
    try:
        build_ck(_bad, T)
        sys.exit("SELF-TEST FAIL: the flipped ck accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # mf builder on synthetic rows (positive + spent negative)
    _mf = {"status": MF_STATUS_OK, "notes": "lead" + MF_R4E_PREFIX,
           "binary_id": BINARY_ID}
    _mf2 = build_mf(json.loads(json.dumps(_mf)), T)
    assert _mf2["status"] == MF_STATUS_OK
    assert _mf2["notes"].endswith(MF_R4F_NOTE)
    try:
        build_mf(_mf2, T)
        sys.exit("SELF-TEST FAIL: the duplicate R4F paragraph accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # sh builder on synthetic rows
    _sh2 = build_sh([["h"] * 14, [PREV_SESSION] + ["y"] * 13], T)
    assert len(_sh2) == 3 and _sh2[2][0] == SESSION and _sh2[2][4] == BATCH \
        and _sh2[2][8] == "31" and "{T}" not in _sh2[2][6] + _sh2[2][13]
    try:
        build_sh(_sh2, T)
        sys.exit("SELF-TEST FAIL: the duplicate session row accepted")
    except SystemExit as e:
        if "PRE-WRITE REFUSAL" not in str(e):
            raise
    # vr builder on synthetic rows
    _vr = [["h"] * 16,
           ["VAL-P06-002"] + ["x"] * 13
           + [PREV_ANCHOR, "tail；executed_at 跟随 v164 快照（P07-B49 整改②登记）"],
           [VR_TAIL_PREV] + ["x"] * 15]
    _vr2 = build_vr(_vr, T)
    assert _vr2[1][14] == T and _vr2[1][15].endswith(SNAP165_FOLLOW)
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
    print("SELF-TEST PASS: the R4F face — the MOD-040 patcher verifies the 31 "
          "W6 mappings and appends the wave6 summary, refusing spent/drifted; "
          "the FP/BT/ck/mf/sh/vr builders pass the synthetic positives and "
          "refuse spent/drifted states (the ck builder FLIPS batch/completed "
          "to P07-B50); the deliverable sweep passes on the live bytes; "
          "CK/MF/BT/PT/VR/IT/SH/FP/MT/REG live byte-round-trips; the "
          "MOD-040.json serialization caliber pinned; sec.12 boundary "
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
