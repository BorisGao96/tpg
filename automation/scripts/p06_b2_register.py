#!/usr/bin/env python3
"""P06-B2 registration: MOD-011 middleware prefix-family batch (8 functions).

Batch scope (AGENTS §8 adaptive mini-batch, prefix-family strategy):
FreqLimit + FreqLimitForEvaluate + ParamValidate + ParamValidateForNoFilter,
each as its wrapper+closure pair — the two priority prefixes' core chains
plus one representative variant each. The five complex-core check/trace
dependencies (4960-9216B) are explicitly deferred to P06-B3 (recorded in
EV-P06-015 and the batch notes).

Discipline (post-R16 standards):
- every CSV write column-asserted; artifact rows carry on-disk sha256/size;
- evidence rows reference artifact ids computed in this run;
- one transactional envelope: report files + tracking CSVs + snapshot +
  snapshot gate + final gate; BaseException rollback restores all pre-run
  files byte-identically AND removes files newly created by this run;
- all record timestamps == the pinned commit anchor (argv[1]).

v2 per audit P06-B2-R1 (ISSUE-P06-034/035):
- refuses to run when any generated report file already exists — byte-level
  rollback cannot restore files that are not pre-run state (P2-3);
- drops the module_master.csv rewrite and the ART-P05-012 re-registration:
  module_master.csv has NO analyzed_function_count column (the v1 run only
  normalized line terminators CRLF->LF with no semantic change; the 8/269
  analyzed count lives in module_tasks.csv) (P2-2).
The v1 production run already executed (S-20261126-022) and is refused by
the one-shot guard; v2 is the corrected form of record.
"""
import csv, hashlib, json, os, subprocess, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or os.getcwd()
SESSION = "S-20261126-022"
BATCH = "P06-B2"
TASK = "P06-B2"
MODULE = "MOD-011"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
TOUCHED = [REG, SNAP,
           "tracking/csv/evidence_registry.csv",
           "tracking/csv/function_progress.csv",
           "tracking/csv/module_tasks.csv",
           "tracking/csv/batch_tasks.csv",
           "tracking/csv/project_tasks.csv",
           "tracking/csv/session_history.csv",
           "tracking/csv/validation_results.csv",
           "tracking/session/session_checkpoint.json",
           "config/project_manifest.json"]
NEW_DIRS = [f"analysis/function_reports/FUNC-0x{a:x}" for a in
            (0xe44320, 0xe443a0, 0xe44740, 0xe447c0, 0xe5ec80, 0xe5ed00, 0xe5f0a0, 0xe5f120)]

FUNCS = [
    ("FUNC-0xe44320", "app/internal/router/middleware.(*middleware).FreqLimit", "0xe44320", "0xe44381", 26, "middle_freq_limit.go:28"),
    ("FUNC-0xe443a0", "app/internal/router/middleware.(*middleware).FreqLimit.func1", "0xe443a0", "0xe4473e", 166, "middle_freq_limit.go:29"),
    ("FUNC-0xe44740", "app/internal/router/middleware.(*middleware).FreqLimitForEvaluate", "0xe44740", "0xe447a1", 26, "middle_freq_limit.go:48"),
    ("FUNC-0xe447c0", "app/internal/router/middleware.(*middleware).FreqLimitForEvaluate.func1", "0xe447c0", "0xe449c4", 104, "middle_freq_limit.go:49"),
    ("FUNC-0xe5ec80", "app/internal/router/middleware.(*middleware).ParamValidate", "0xe5ec80", "0xe5ece1", 26, "middle_param_validate.go:38"),
    ("FUNC-0xe5ed00", "app/internal/router/middleware.(*middleware).ParamValidate.func1", "0xe5ed00", "0xe5f09e", 166, "middle_param_validate.go:39"),
    ("FUNC-0xe5f0a0", "app/internal/router/middleware.(*middleware).ParamValidateForNoFilter", "0xe5f0a0", "0xe5f101", 26, "middle_param_validate.go:58"),
    ("FUNC-0xe5f120", "app/internal/router/middleware.(*middleware).ParamValidateForNoFilter.func1", "0xe5f120", "0xe5f344", 109, "middle_param_validate.go:59"),
]
ROLE = {"FUNC-0xe44320": "方法值包装器（注册期）", "FUNC-0xe443a0": "请求期中间件闭包（耗时打点+日志+中止全链）",
        "FUNC-0xe44740": "方法值包装器（注册期）", "FUNC-0xe447c0": "请求期中间件闭包（HTTP 200 包裹失败信封变体）",
        "FUNC-0xe5ec80": "方法值包装器（注册期）", "FUNC-0xe5ed00": "请求期中间件闭包（耗时打点+日志+中止全链）",
        "FUNC-0xe5f0a0": "方法值包装器（注册期）", "FUNC-0xe5f120": "请求期中间件闭包（轻量中止变体）"}
ART_TYPES = [("disassembly.asm", "DISASSEMBLY", "ASM", "Ghidra 12.2 listing 导出（E2）"),
             ("pseudocode_ghidra.c", "PSEUDOCODE", "C", "Ghidra 12.2 反编译输出（E2，非源码真相）"),
             ("analysis.md", "FUNCTION_ANALYSIS", "MD", "P06-B2 语义分析报告"),
             ("metadata.json", "FUNCTION_REPORT_METADATA", "JSON", "函数报告元数据（边界/来源/输入钉扎/文件哈希）"),
             ("evidence.json", "FUNCTION_EVIDENCE", "JSON", "函数级证据登记")]

# ============================ analysis.md content ============================
_HEADER = """// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::{name}
// function_id: {fid}
"""

_COMMON_DEPS = """五个跨批依赖（复杂核心 4960–9216B，显式记录留 P06-B3 独立子批，AGENTS §8）：
`(*middleware).checkApikeyLimit`（FUNC-0xe45320, 4960B）、`checkApikeyLimitForEvaluate`（FUNC-0xe46ea0, 6176B）、
`(*middleware).checkParam`（FUNC-0xe5f600, 5600B）、`(*middleware).checkParamForNoFilter`（FUNC-0xe60be0, 6688B）、
`getCompletionTraceLogData`（FUNC-0xe592a0, 9216B）——统一返回 `(httpCode int, errCode int, reason string)`
约定（errCode 为 `app/internal/web/code` 错误码，见 EV-P06-016 的 codeText 互证）。"""

_WRAP_TMPL = """# {fid} — `{pkg}`（{role}）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF/RTTI) | `func (m *middleware) {m}() v.src.corp.qihoo.net/soweb/go-lego/gin-core.HandlerFunc` |
| 源位 | {dwarf} |
| 指令数 | {n}（entry {entry}，body_end(excl) {end}） |
| 调用方 | MOD-010 路由注册函数（注册期方法值调用；P05 路由证据锚定 FreqLimit/ParamValidate 位于 chat 链 InitParam→Whitelist→FreqLimit→ModelRedirect→ParamValidate，`analysis/modules/route_registration_evidence.json`） |

## 语义（源码形态 `func (m *middleware) {m}() core.HandlerFunc {{ return func(c core.Context) {{ ... }} }}` 的外层方法值包装器）
1. 栈扩容序（morestack loop）。
2. `runtime.newobject(funcval 类型 @0xfd86e0 = *struct {{ F uintptr; X0 *middleware.middleware }})`（16B）。
3. `F = {f1}`（请求期闭包代码指针）；`X0 = m`（接收者捕获）。
4. 以 (itab, data) 接口对返回 `gin-core.HandlerFunc`。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| funcval 类型 | {entry2} `LEA RAX,[0xfd86e0]`；类型名由 rtype.str 解码（E1，nameOff 基址 0xeab001） |
| 闭包分配 | `CALL runtime.newobject`（0x412380） |
| F 槽 | 伪代码 `psVar1->F = {f1}` |
| X0 槽 | `X0 = self`（接收者） |
| RTTI 方法签名 | Ghidra DWARF 注释 `func (*middleware) {m}() core.HandlerFunc`，middleware 类型 @0x10d6da0 |

## 未决问题
- 具体 URL 由 MOD-010 注册批次提供；本包装器语义不依赖 URL。
- 中间件 `middleware` 结构体字段全表（类型 @0x10d6da0）留 B3（闭包未直接解引用字段，全部经 checkXxx 依赖访问）。
"""

_CLOSION_FREQ = """# FUNC-0xe443a0 — `middleware.(*middleware).FreqLimit.func1`（chat 路径限流中间件闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func1(gin-core.Context c)`；闭包捕获 `m *middleware`（funcval X0；入口 `MOV RCX,[RDX+8]` @0xe443ca） |
| ABI | RAX=c.itab, RBX=c.data, RDX=funcval（与 B1 控制器闭包同约定） |
| 源位 | middle_freq_limit.go:29 |
| 指令数 | 166（entry 0xe443a0，body_end(excl) 0xe4473e） |

## 源码级语义重建（伪代码，坐标逐条）
```go
t0 := time.Now()                                            // 0xe443d6 time.Now(0x4d8300)
httpCode, errCode, reason := m.checkApikeyLimit()           // 0xe44408 → 0xe45320（B3，(int,int,string)）
ms := time.Since(t0).Milliseconds()                         // 0xe44424 Now + 0xe44440 Sub(0x4d7c40)；/1e6
c.Set("freq_limit_cost", ms)                                // itab fun[43]@+0x170 调用 @0xe4449b；
                                                            //   常量 @0x10fcdd4(15B)；convT64 装箱 int64
if httpCode == 200 { return }                               // 0xe444a2 CMP 0xc8 / 0xe444a8 JZ → 放行：
                                                            //   gin 外层 index 驱动链继续（无显式 Next）
h := c.ResponseWriter()                                     // itab fun[42]@+0x168 @0xe444c5
hdr := h.Header()                                           // 返回接口 itab fun[2]@+0x28 @0xe444ce
key := net_textproto.CanonicalMIMEHeaderKey("Content-Type") // 0xe444e5(0x741300)，常量 @0x10f9b9d(12B)
hdr[key] = []string{"application/json; charset=utf-8"}      // newobject *[1]string(0xf4d800) + mapassign_faststr
codeStr := strconv.FormatInt(int64(errCode), 10)            // 0xe44540(0x48d160)
msg := codeText[errCode] + ":" + reason                     // mapaccess1_fast64(code_codeText @0x226238,
                                                            //   map[int]string 类型 @0xf8f2c0) @0xe445b4；
                                                            //   concatstring3 @0xe4460a(0x459520)
logger := log.NewLogger(c)                                  // @0xe4462f → 0xd1b960（app_internal_pkg_log）
errRes := OpenaiNotStreamErrorResponse{                     // 类型 @0xfc75a0（B1 schema 32B 嵌套 Error{Code,Message}）
  Error: {Code: codeStr, Message: msg}}
trace := getCompletionTraceLogData(c, httpCode, errCode, errRes)  // @0xe44676 → 0xe592a0（B3）
logger.log(trace)                                           // zap (*SugaredLogger).log @0xe446cd(0xad58c0)；
                                                            //   trace 经 convTstring 装箱 @0xe44684(0x40fd20)
c.AbortWithStatusJSON(httpCode, errRes)                     // itab fun[2]@+0x28 @0xe4470c；errRes 经
                                                            //   runtime.convT 装箱 @0xe446e1(0x40fac0)
```

## 家族对比（本批 4 闭包）
| 维度 | FreqLimit.func1(本函数) | FreqLimitForEvaluate.func1 | ParamValidate.func1 | ParamValidateForNoFilter.func1 |
|---|---|---|---|---|
| 检查依赖 | checkApikeyLimit | checkApikeyLimitForEvaluate | checkParam | checkParamForNoFilter |
| 放行判定 | httpCode==200 | errCode==0 | httpCode==200 | httpCode==200 |
| 耗时打点 | Set("freq_limit_cost") | 无 | Set("param_validate_cost") | 无 |
| 响应信封 | OpenaiNotStreamErrorResponse(32B) | OpenaiForEvaluateResponse(88B) | OpenaiNotStreamErrorResponse(32B) | OpenaiNotStreamErrorResponse(32B) |
| HTTP 码 | 检查器返回 | 硬编码 200 | 检查器返回 | 检查器返回 |
| Header | Content-Type: application/json; charset=utf-8 | 同 | 同 | 同 |
| 日志链 | NewLogger+trace+zap | 无 | 同本函数 | 无 |
| 中止 | AbortWithStatusJSON(fun[2]) | 同 | 同 | 同 |

## 跨批依赖
{deps}

## 未决问题
1. zap `(*SugaredLogger).log` 直调（0xad58c0）的 level/format 实参 Ghidra 渲染不全——语义=记录 trace 字符串（置信 B）。
2. `middleware` 结构体字段全表、`checkApikeyLimit` 内部限流算法（QPS/窗口）→ B3。
3. `codeText` 全表内容 = MOD-012 code 包（B1 未决项延续）。
4. FreqLimit 具体注册 URL（MOD-010 批次补证；P05 路由证据已锚定链序）。

## 证据分级
E1 运行时类型/接口元数据（Context 73 方法全表、5 个类型名解码）；E2 asm/反编译逐坐标；E3 DB 调用边
（checkApikeyLimit/getCompletionTraceLogData/NewLogger）；E5 asm+反编译+元数据三方一致。
"""

_CLOSION_EVAL = """# FUNC-0xe447c0 — `middleware.(*middleware).FreqLimitForEvaluate.func1`（evaluate 路径限流闭包，200 包裹变体）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func1(gin-core.Context c)`；捕获 `m *middleware`；ABI 同 FreqLimit.func1 |
| 源位 | middle_freq_limit.go:49 |
| 指令数 | 104（entry 0xe447c0，body_end(excl) 0xe449c4） |

## 源码级语义重建
```go
httpCode, errCode, reason := m.checkApikeyLimitForEvaluate()   // → 0xe46ea0（B3, 6176B）
if errCode == 0 { return }                                     // 放行判定取 errCode（与 FreqLimit 的 httpCode 判定不同位）
h := c.ResponseWriter()                                        // fun[42]@+0x168
hdr := h.Header()                                              // 返回接口 fun[2]@+0x28 = Header
hdr["Content-Type"] = "application/json; charset=utf-8"        // 同族常量/流程
statusText := codeText[errCode]                                // mapaccess1_fast64(code_codeText @0x226238)
errRes := OpenaiForEvaluateResponse{}                          // duffzero 88B；类型 @0x1056140（与 B1 同址）
errRes.Status = "failed"                                       // rodata @0x10f2500(6B)——B1 证据同址
errRes.Reason = statusText + ":" + reason                      // concatstring3（":" len1）
c.AbortWithStatusJSON(200, errRes)                             // fun[2]@+0x28 @0xe4498f，EBX=0xc8 硬编码；
                                                               // convT 装箱 0xe44967
```
- 与 B1 `CompletionsEvaluate.func1` 的响应约定**精确互证**：B1 已恢复该端点"HTTP 200 包裹
  OpenaiForEvaluateResponse{{Status:'failed', Reason:...}}"失败信封（88B/5 字段：Content@0/Reply@16/Choices@32/**Status@56/Reason@72**）；
  本闭包错误路径只写 Status/Reason 两字段、其余零值——与 B1 的字段偏移逐项吻合。
- 无耗时打点、无日志链（104 指令 vs FreqLimit.func1 166）。

## 跨批依赖
{deps}

## 未决问题
1. `checkApikeyLimitForEvaluate` 内部逻辑 → B3。
2. evaluate 端点注册 URL（MOD-010 批次，B1 未决延续）。

## 证据分级
E1 类型元数据（OpenaiForEvaluateResponse @0x1056140 与 B1 同址互证）；E2 asm/反编译；E5 三方一致。
"""

_CLOSION_PARAM = """# FUNC-0xe5ed00 — `middleware.(*middleware).ParamValidate.func1`（chat 路径参数校验闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func1(gin-core.Context c)`；捕获 `m *middleware`；ABI 同 FreqLimit.func1 |
| 源位 | middle_param_validate.go:39 |
| 指令数 | 166（entry 0xe5ed00，body_end(excl) 0xe5f09e） |

## 源码级语义重建
与 `FreqLimit.func1` **完全同构**（166 指令逐块对应），仅两处差异：
1. 检查依赖：`m.checkParam()` → 0xe5f600（asm @0xe5ed68；B3, 5600B）。
2. 打点键：`c.Set("param_validate_cost", ms)`（fun[43]@+0x170 @0xe5edfb；常量 @0x1101f15(19B)；其余流程同）。
响应信封同 OpenaiNotStreamErrorResponse（@0xfc75a0）、日志链同（NewLogger 0xd1b960 + getCompletionTraceLogData
0xe592a0 + zap 0xad58c0）、中止同 AbortWithStatusJSON(httpCode, errRes)（fun[2]@+0x28）。

## 语义含义
ParamValidate 为 chat 链最后一个中间件（FreqLimit→ModelRedirect→**ParamValidate**→handler）；本闭包证明其请求期
成本仅=checkParam 校验 + Set 打点 +（失败时）信封/日志/中止——实际参数 schema 校验逻辑全在 checkParam（B3）。

## 跨批依赖
{deps}

## 未决问题
1. `checkParam` 内部（校验哪些请求字段/schema）→ B3。
2. zap level/format 参数（同 FreqLimit.func1）。

## 证据分级
E1/E2/E3/E5 同 FreqLimit.func1（同构互证）。
"""

_CLOSION_NOF = """# FUNC-0xe5f120 — `middleware.(*middleware).ParamValidateForNoFilter.func1`（轻量中止变体）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func1(gin-core.Context c)`；捕获 `m *middleware`；ABI 同族 |
| 源位 | middle_param_validate.go:59 |
| 指令数 | 109（entry 0xe5f120，body_end(excl) 0xe5f344） |

## 源码级语义重建
```go
httpCode, errCode, reason := m.checkParamForNoFilter()   // → 0xe60be0（B3, 6688B）
if httpCode == 200 { return }                            // 放行
h := c.ResponseWriter(); hdr := h.Header()               // fun[42]@+0x168 → fun[2]@+0x28
hdr["Content-Type"] = "application/json; charset=utf-8"
codeStr := strconv.FormatInt(int64(errCode), 10)
msg := codeText[errCode] + ":" + reason                  // code_codeText @0x226238
errRes := OpenaiNotStreamErrorResponse{Error:{{Code: codeStr, Message: msg}}}  // @0xfc75a0
c.AbortWithStatusJSON(httpCode, errRes)                  // fun[2]@+0x28；HTTP 码=检查器返回
```
- **轻量变体**：无耗时打点、无 NewLogger、无 getCompletionTraceLogData（asm 中 0xe592a0/0xd1b960 零命中）——
  109 指令 vs 全链版 166。信封/中止/放行语义与全链版一致。

## 跨批依赖
{deps}

## 未决问题
1. `checkParamForNoFilter` 内部（"NoFilter" 语义=跳过何种过滤，需 B3 反证）。
2. 注册 URL（MOD-010）。

## 证据分级
E1/E2/E5 同族互证。
"""

ANALYSES = {
    "FUNC-0xe44320": _WRAP_TMPL.format(fid="FUNC-0xe44320", pkg="middleware.(*middleware).FreqLimit", m="FreqLimit", role="方法值包装器（注册期）",
                                       dwarf="middle_freq_limit.go:28", n=26, entry="0xe44320", end="0xe44381",
                                       f1="0xe443a0", entry2="0xe44333"),
    "FUNC-0xe44740": _WRAP_TMPL.format(fid="FUNC-0xe44740", pkg="middleware.(*middleware).FreqLimitForEvaluate", m="FreqLimitForEvaluate",
                                       role="方法值包装器（注册期）", dwarf="middle_freq_limit.go:48", n=26,
                                       entry="0xe44740", end="0xe447a1", f1="0xe447c0", entry2="0xe44753"),
    "FUNC-0xe5ec80": _WRAP_TMPL.format(fid="FUNC-0xe5ec80", pkg="middleware.(*middleware).ParamValidate", m="ParamValidate",
                                       role="方法值包装器（注册期）", dwarf="middle_param_validate.go:38", n=26,
                                       entry="0xe5ec80", end="0xe5ece1", f1="0xe5ed00", entry2="0xe5ec93"),
    "FUNC-0xe5f0a0": _WRAP_TMPL.format(fid="FUNC-0xe5f0a0", pkg="middleware.(*middleware).ParamValidateForNoFilter", m="ParamValidateForNoFilter",
                                       role="方法值包装器（注册期）", dwarf="middle_param_validate.go:58", n=26,
                                       entry="0xe5f0a0", end="0xe5f101", f1="0xe5f120", entry2="0xe5f0b3"),
    "FUNC-0xe443a0": _CLOSION_FREQ, "FUNC-0xe447c0": _CLOSION_EVAL,
    "FUNC-0xe5ed00": _CLOSION_PARAM, "FUNC-0xe5f120": _CLOSION_NOF,
}
_DEPS = _COMMON_DEPS
for k in ("FUNC-0xe443a0", "FUNC-0xe447c0", "FUNC-0xe5ed00", "FUNC-0xe5f120"):
    ANALYSES[k] = ANALYSES[k].replace("{deps}", _DEPS)

# ============================ helpers ============================
def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()

def read_csv(path):
    with open(path, newline="", encoding="utf-8") as f:
        return list(csv.reader(f))

def assert_cols(rows, n, name):
    bad = [i for i, r in enumerate(rows) if len(r) != n]
    if bad:
        sys.exit(f"FATAL: {name} rows with wrong column count {n}: {bad[:5]}")

# ============================ main ============================
def main():
    args = sys.argv[1:]
    positional = [a for a in args if not a.startswith("--")]
    if len(positional) != 1:
        sys.exit("usage: p06_b2_register.py <ANCHOR_ISO8601Z>  (records must equal the pinned commit time)")
    T = positional[0]
    assert T.endswith("Z") and len(T) == 20, T

    # ---- ONE-SHOT pre-flight: FOUR record classes, BEFORE any write ----
    _hits = []
    bt0 = read_csv(f"{ROOT}/tracking/csv/batch_tasks.csv")
    if any(r and r[0] == BATCH for r in bt0[1:]):
        _hits.append(f"batch_tasks: {BATCH}")
    ar0 = read_csv(f"{ROOT}/{REG}")
    if any(r and r[0] == "ART-P06-093" for r in ar0[1:]):
        _hits.append("artifact_registry: ART-P06-093")
    pt0 = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    if any(r and r[0] == TASK for r in pt0[1:]):
        _hits.append(f"project_tasks: {TASK}")
    sh0 = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    if any(r and r[0] == SESSION for r in sh0[1:]):
        _hits.append(f"session_history: {SESSION}")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")

    # v2 (audit P06-B2-R1/P2-3): refuse to overwrite pre-existing generated
    # report files — rollback cannot restore files absent from the pre-run state
    for fid, *_ in FUNCS:
        for fn in ("analysis.md", "metadata.json", "evidence.json"):
            if os.path.exists(f"{ROOT}/analysis/function_reports/{fid}/{fn}"):
                sys.exit(f"ONE-SHOT GUARD: generated report file already exists: {fid}/{fn} "
                         "(v2 refuses to overwrite files outside the byte-level rollback "
                         "surface); remove it or use the remediation script")

    # exported inputs must exist (asm/pseudo written by the Ghidra exporter)
    for fid, *_ in FUNCS:
        for fn in ("disassembly.asm", "pseudocode_ghidra.c"):
            if not os.path.exists(f"{ROOT}/analysis/function_reports/{fid}/{fn}"):
                sys.exit(f"FATAL: missing exported file {fid}/{fn} (run the exporter first)")

    # prefix counts computed from function_master (no hand-typed counts)
    fm = read_csv(f"{ROOT}/tracking/csv/function_master.csv")
    assert_cols(fm, 24, "function_master")
    n_freq = sum(1 for r in fm[1:] if r[2].startswith("app/internal/router/middleware.(*middleware).FreqLimit"))
    n_param = sum(1 for r in fm[1:] if r[2].startswith("app/internal/router/middleware.(*middleware).ParamValidate"))

    # registered tracking CSVs touched by this batch (re-registered in Phase 3)
    rP02 = [r for r in ar0[1:] if r[0] == "ART-P02-002"]
    assert len(rP02) == 1, "ART-P02-002 row must exist exactly once"

    # ---- artifact id assignment ----
    FUNC_ART = {}
    aid = 53
    for fid, *_ in FUNCS:
        FUNC_ART[fid] = [f"ART-P06-{aid + k:03d}" for k in range(5)]
        aid += 5
    REGISTER_SCRIPT_ART = f"ART-P06-{aid:03d}"

    fa = FUNC_ART

    # ---- evidence_registry rows (13 cols) ----
    def ev(eid, fid, etype, level, src, loc, arts, claim, conf, notes):
        return [eid, fid, MODULE, etype, level, src, loc, ";".join(arts), claim, conf,
                "VERIFIED", T, notes]

    EVIDENCE = [
        ev("EV-P06-008", "FUNC-0xe443a0", "DISASSEMBLY_DECOMPILATION", "E5",
           "analysis/function_reports/FUNC-0xe443a0/", "disassembly.asm 166 instr + pseudocode + itab 偏移 0x170/0x168/0x28",
           [fa["FUNC-0xe443a0"][0], fa["FUNC-0xe443a0"][1], fa["FUNC-0xe443a0"][2]],
           "FreqLimit.func1 请求期链路：checkApikeyLimit→Set(freq_limit_cost,ms)→非 200 时 Header(Content-Type)→"
           "codeText[errCode]+':'+reason→NewLogger+getCompletionTraceLogData+zap→AbortWithStatusJSON(httpCode,"
           "OpenaiNotStreamErrorResponse)；200 放行（gin 外层 index 驱动）", "A",
           "asm 逐坐标+反编译+接口元数据三方一致（E5）；放行/中止分支 CMP 0xc8@0xe444a2"),
        ev("EV-P06-009", "FUNC-0xe443a0", "BINARY_TYPE_METADATA", "E1",
           "original/app", "interfacetype core.Context @0x10bd740 methods slice @0x10bd7a0 (mcount=73)",
           [fa["FUNC-0xe443a0"][3]],
           "gin-core.Context 接口 73 方法全表解码（字典序）：fun[42]=ResponseWriter、fun[43]=Set——本批闭包用到的"
           "两个新槽位与 B1 已解码四槽位（fun[2]=AbortWithStatusJSON/fun[23]=JSON/fun[27]=Mid/fun[50]=ShouldBindJSON）"
           "交叉吻合（itab 偏移公式 fun[N]@0x18+8N：+0xa8/+0x168/+0x170）", "A",
           "Go 新版 interfacetype 布局（methods 为 slice）；nameOff 基址 0xeab001、typelink 基址 0xeab000"),
        ev("EV-P06-010", "FUNC-0xe447c0", "DISASSEMBLY_DECOMPILATION", "E5",
           "analysis/function_reports/FUNC-0xe447c0/", "disassembly.asm 104 instr + rodata @0x10f2500 + 类型 @0x1056140",
           [fa["FUNC-0xe447c0"][0], fa["FUNC-0xe447c0"][1], fa["FUNC-0xe447c0"][2]],
           "FreqLimitForEvaluate.func1：errCode==0 放行；失败恒 HTTP 200 包裹 OpenaiForEvaluateResponse"
           "{Status:'failed'(0x10f2500), Reason:codeText[code]+':'+reason}（只写 Status@56/Reason@72）——"
           "与 B1 CompletionsEvaluate.func1 的失败信封约定逐字段互证（类型同址 0x1056140）", "A",
           "duffzero 88B 信封 + 两字段写入的 asm 坐标齐备"),
        ev("EV-P06-011", "FUNC-0xe447c0", "BINARY_TYPE_METADATA", "E1",
           "original/app", "interfacetype gin.ResponseWriter @0x1042f20 methods @0x1042f80 (mcount=12)",
           [fa["FUNC-0xe447c0"][3]],
           "c.ResponseWriter() 返回接口的 fun[2]=Header（12 方法字典序：CloseNotify/Flush/Header/Hijack/Pusher/"
           "Size/Status/Write/WriteHeader/WriteHeaderNow/Written/WriteString）——返回 *hmap 与 asm [ret+0x28] "
           "调用返回 map 一致", "A",
           "Content-Type 值经 *[1]string @0xf4d800 + CanonicalMIMEHeaderKey(0x741300) 写入"),
        ev("EV-P06-012", "FUNC-0xe5ed00", "DISASSEMBLY_DECOMPILATION", "E5",
           "analysis/function_reports/FUNC-0xe5ed00/", "disassembly.asm 166 instr 与 FUNC-0xe443a0 逐块同构",
           [fa["FUNC-0xe5ed00"][0], fa["FUNC-0xe5ed00"][1], fa["FUNC-0xe5ed00"][2]],
           "ParamValidate.func1 与 FreqLimit.func1 完全同构（166 指令），差异仅 checkParam(0xe5f600) 与打点键"
           "param_validate_cost(@0x1101f15,19B)；响应/日志/中止流程逐块一致", "A",
           "Set 槽位 +0x170@0xe5edd6、ResponseWriter +0x168@0xe5ee16、Abort +0x28 同族"),
        ev("EV-P06-013", "FUNC-0xe5f120", "DISASSEMBLY_DECOMPILATION", "E5",
           "analysis/function_reports/FUNC-0xe5f120/", "disassembly.asm 109 instr + 依赖符号零命中验证",
           [fa["FUNC-0xe5f120"][0], fa["FUNC-0xe5f120"][1], fa["FUNC-0xe5f120"][2]],
           "ParamValidateForNoFilter.func1 轻量变体：无打点/无日志链（0xe592a0/0xd1b960 零命中），保留 "
           "Header+信封+AbortWithStatusJSON(httpCode)；放行判定 httpCode==200", "A",
           "轻量化维度有 asm 逐条负证据"),
        ev("EV-P06-014", "FUNC-0xe44320", "DISASSEMBLY_DECOMPILATION", "E5",
           "analysis/function_reports/", "4 包装器 26 指令逐条读；funcval 类型 @0xfd86e0",
           [fa["FUNC-0xe44320"][0], fa["FUNC-0xe44320"][2], fa["FUNC-0xe5ec80"][2]],
           "FreqLimit/FreqLimitForEvaluate/ParamValidate/ParamValidateForNoFilter 四包装器完全同构："
           "newobject(funcval {F uintptr; X0 *middleware.middleware} @0xfd86e0) 捕获接收者并以 HandlerFunc "
           "接口返回——方法值模式，与 B1 chat_handler 三包装器（类型 @0xfd8a60）同构异型", "A",
           "RTTI 签名 func (*middleware) X() core.HandlerFunc（DWARF 注释）"),
        ev("EV-P06-015", "FUNC-0xe44320", "CALL_GRAPH", "E3",
           "original/app", "gopclntab 符号解析：0xe45320/0xe46ea0/0xe5f600/0xe60be0/0xe592a0",
           [fa["FUNC-0xe443a0"][2], fa["FUNC-0xe447c0"][2], fa["FUNC-0xe5ed00"][2], fa["FUNC-0xe5f120"][2]],
           "跨批依赖显式记录：checkApikeyLimit(FUNC-0xe45320,4960B)/checkApikeyLimitForEvaluate(FUNC-0xe46ea0,6176B)/"
           "checkParam(FUNC-0xe5f600,5600B)/checkParamForNoFilter(FUNC-0xe60be0,6688B)/getCompletionTraceLogData"
           "(FUNC-0xe592a0,9216B)——五函数均复杂核心，按 AGENTS §8 留 P06-B3 独立子批；"
           "调用约定 (httpCode,errCode,reason) 由四处闭包使用方式一致确立", "A",
           "gopclntab funcoff→funcname 解析（magic 0xfffffff1, nfunc=28214）"),
        ev("EV-P06-016", "FUNC-0xe443a0", "DATA_FLOW", "E2",
           "original/app", "code_codeText 全局 @0x226238；rodata 常量 0x10fcdd4/0x1101f15/0x10f9b9d/0x10f2500",
           [fa["FUNC-0xe443a0"][1], fa["FUNC-0xe5ed00"][1]],
           "错误文案数据流：errCode → codeText[errCode]（map[int]string，全局 @0x226238，map 类型 @0xf8f2c0）"
           "+\":\"+reason 作为 Message；Code=FormatInt(errCode)；常量直读验证 freq_limit_cost/param_validate_cost/"
           "Content-Type/failed 四字符串", "B",
           "codeText 全表内容属 MOD-012 code 包（B1 未决延续）；本条按全局地址+访问序列记录数据流"),
    ]

    er = read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv")
    assert_cols(er, 13, "evidence_registry(pre)")
    er = er + EVIDENCE

    # ---- tracking rows in memory (artifact rows are built inside the
    # envelope AFTER the generated files exist, so hashes are computable) ----
    fp = read_csv(f"{ROOT}/tracking/csv/function_progress.csv")
    assert_cols(fp, 15, "function_progress")
    fmap = {r[0]: i for i, r in enumerate(fp)}
    new_fp = [row[:] for row in fp]
    for fid, *_ in FUNCS:
        i = fmap[fid]
        r = new_fp[i]
        if r[0] != fid:
            sys.exit(f"FATAL: function_progress row mismatch at {fid}")
        r[1] = "F06_SEMANTIC_ANALYZED"
        r[2] = "R01_SOURCE_IDENTIFIED"
        r[9] = "ANALYSIS_VERIFIED"
        r[10] = SESSION
        r[11] = T
        r[13] = ";".join(FUNC_ART[fid])
        r[14] = ("P06-B2：asm+伪代码+类型/接口元数据三方一致（E5）；F04/F05 由 DB v1.2 与 Ghidra 反编译达成；"
                 "F07 升级与 R02+ 留 P07；跨批依赖五函数留 B3（EV-P06-015）")
    new_fp = new_fp

    mt = read_csv(f"{ROOT}/tracking/csv/module_tasks.csv")
    assert_cols(mt, 14, "module_tasks")
    mh = {n: i for i, n in enumerate(mt[0])}
    new_mt = [row[:] for row in mt]
    for r in new_mt[1:]:
        if r[0] == MODULE:
            r[mh["analyzed_function_count"]] = "8"
            r[mh["status"]] = "IN_PROGRESS"
            r[mh["notes"]] = (f"{BATCH}/{SESSION}：8/269 函数 F06_SEMANTIC_ANALYZED（FreqLimit/ParamValidate 前缀族核心"
                              "+代表变体；function_master 前缀计数 FreqLimit*={nf}/ParamValidate*={np}）；"
                              "五复杂核心依赖留 B3；P07 重建未开始故 IN_PROGRESS").format(nf=n_freq, np=n_param)

    # (v2: module_master.csv is NOT touched — it has no analyzed_function_count
    # column; the analyzed count is maintained in module_tasks.csv only)

    fids = ";".join(f[0] for f in FUNCS)
    bt = read_csv(f"{ROOT}/tracking/csv/batch_tasks.csv")
    assert_cols(bt, 16, "batch_tasks")
    bt.append([BATCH, MODULE, "MOD-011 middleware FreqLimit/ParamValidate 前缀族核心+代表变体",
               "adaptive_mini_batch_prefix_family", fids, "8",
               "MIXED(4 包装器简单+2 全链闭包 166 指令+2 变体闭包 104/109 指令)", "P06-B1",
               "2", "2", "COMPLETED", SESSION,
               "analysis/disassembly/db v1.2(ART-P04-007..017);analysis/modules/route_registration_evidence.json;tracking/csv/function_master.csv(ART-P02-001);ghidra_proj/tpg_app.gpr",
               f"analysis/function_reports/FUNC-0xe44320..FUNC-0xe5f120({{A0}}..{{A1}});tracking/csv/function_progress.csv".format(A0=fa["FUNC-0xe44320"][0], A1=fa["FUNC-0xe5f120"][4]),
               "8/8 函数产出 asm+伪代码+analysis.md+metadata+evidence 并三方一致；接口方法表 Context 73+ResponseWriter 12 全量解码并与 B1 四槽位交叉吻合；双轨状态 F06+R01 落表",
               "MOD-011 首批（前缀族策略）；五复杂核心 check/trace 依赖显式留 B3；B1 未决项 codeText/URL 延续"])
    bt = bt

    pt = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    assert_cols(pt, 15, "project_tasks")
    pt.append([TASK, "P06", "P06-B2 MOD-011 middleware 前缀族语义分析（FreqLimit/ParamValidate, 8 函数）",
               "P06-B2 首子批：两优先前缀核心链+代表变体。产出 8 份函数报告；Context/ResponseWriter 接口方法表全量解码；"
               "跨批依赖五复杂核心显式登记（EV-P06-015）",
               "P06-B1-R16", "P0_CRITICAL", "COMPLETED", "AI", BATCH,
               "DB v1.2;route_registration_evidence.json;function_master.csv",
               "analysis/function_reports/FUNC-0xe44320..FUNC-0xe5f120;function_progress.csv;module_tasks.csv;batch_tasks.csv;artifact_registry.csv;evidence_registry.csv",
               "8/8 F06_SEMANTIC_ANALYZED 且证据登记完整；批次验收=三方一致无未解释指令块",
               T, T,
               f"新解码：Context fun[42]=ResponseWriter/fun[43]=Set（73 方法全表）；ResponseWriter fun[2]=Header（12 方法）；"
               f"FreqLimit*/ParamValidate* 前缀计数 {n_freq}/{n_param}；未决延续：codeText 全表、注册 URL、zap level 参数、checkXxx 五依赖（B3）"])

    sh = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    assert_cols(sh, 14, "session_history")
    sh.append([SESSION, "2026-11-26",
         "P06-B2 MOD-011 middleware 前缀族语义分析（FreqLimit/ParamValidate 优先, 8 函数）",
         "P06", "P06-B2", ";".join(f[0] for f in FUNCS),
         "R15/R16 复审后启动 P06-B2 首子批：FreqLimit/FreqLimitForEvaluate/ParamValidate/ParamValidateForNoFilter "
         "四包装器+四闭包（adaptive_mini_batch_prefix_family）。关键产出："
         "①gin-core.Context 接口 73 方法全表解码（fun[42]=ResponseWriter/fun[43]=Set，与 B1 四槽位交叉吻合）；"
         "②gin.ResponseWriter 12 方法表（fun[2]=Header）；③限流/校验闭包全链语义（Set 耗时打点→200 放行/信封+日志+Abort 中止）；"
         "④Evaluate 变体 200 包裹 OpenaiForEvaluateResponse 与 B1 字段级互证（Status='failed'@0x10f2500 同址）；"
         "⑤codeText 错误文案数据流（全局 @0x226238）；⑥五复杂核心依赖显式留 B3（EV-P06-015）。"
         f"function_master 前缀计数 FreqLimit*={n_freq}/ParamValidate*={n_param}。技术分析零返工",
         "analysis/function_reports/FUNC-0xe44320..FUNC-0xe5f120;automation/scripts/p06_b2_register.py;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
         8, 0, "ISSUE-P02-001(OPEN);ISSUE-P06-001..032(CLOSED)",
         f"{ROOT}/tracking/session/session_checkpoint.json",
         "P06-B3：五复杂核心（checkApikeyLimit/checkApikeyLimitForEvaluate/checkParam/checkParamForNoFilter/getCompletionTraceLogData）独立子批；P05-005 行表回填并行",
         f"复现命令：tools/ghidra_12.2_PUBLIC/support/analyzeHeadless ghidra_proj tpg_app -process app -noanalysis "
         f"-readOnly -scriptPath automation/exporters/ghidra_scripts -postScript P06FunctionExport.java "
         f"analysis/function_reports 0xe44320 0xe443a0 0xe44740 0xe447c0 0xe5ec80 0xe5ed00 0xe5f0a0 0xe5f120"
         f"（导出日志 ghidra_proj/export_p06_b2.log，8/8 EXPORT-OK）；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"])

    vr = read_csv(f"{ROOT}/tracking/csv/validation_results.csv")
    assert_cols(vr, 16, "validation_results")
    new_vr = [row[:] for row in vr]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == "VAL-P06-002"]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024）

    c = json.load(open(f"{ROOT}/tracking/session/session_checkpoint.json"))
    new_c = json.loads(json.dumps(c))
    new_m = json.loads(json.dumps(json.load(open(f"{ROOT}/config/project_manifest.json"))))
    new_c["status"] = "P06_IN_PROGRESS"
    new_c["current_phase"] = "P06_IN_PROGRESS"
    new_c["last_session_id"] = SESSION
    new_c["last_completed_task_id"] = TASK
    new_c["current_batch_id"] = "P06-B2"
    new_c["current_module_id"] = MODULE
    new_c["pending_task_ids"] = ["P05-005"]
    new_c["last_checkpoint_time"] = T
    new_c["notes"] = (c.get("notes", "") +
     f" P06-B2（{SESSION}，2026-11-26）：R16 复审通过后启动。首子批 MOD-011 FreqLimit/ParamValidate 前缀族 8 函数"
     f"（4 包装器+4 闭包）F06_SEMANTIC_ANALYZED；Context 73 方法/ResponseWriter 12 方法全表解码；"
     f"五复杂核心依赖留 B3。前缀计数 FreqLimit*={n_freq}/ParamValidate*={n_param}。P05-005 并行待办。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B2 ({SESSION}): first MOD-011 middleware sub-batch - the FreqLimit/ParamValidate prefix families' "
     f"core chains plus one variant each (4 wrappers + 4 closures, 8 functions) analyzed to F06_SEMANTIC_ANALYZED; "
     f"gin-core.Context 73-method and gin.ResponseWriter 12-method tables fully decoded (Set/ResponseWriter/Header slots "
     f"resolved); five complex-core check/trace dependencies explicitly deferred to P06-B3 (EV-P06-015).")

    # ---- file writes inside the envelope (report files + CSVs + snapshot) ----
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    pre_files = set()
    for d in NEW_DIRS:
        if os.path.isdir(f"{ROOT}/{d}"):
            for fn in os.listdir(f"{ROOT}/{d}"):
                pre_files.add(f"{d}/{fn}")

    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    try:
        # ---- Phase 2a: write the three generated files per function ----
        for fid, name, entry, end, n_instr, dwarf in FUNCS:
            d = os.path.join(ROOT, "analysis/function_reports", fid)
            os.makedirs(d, exist_ok=True)
            with open(os.path.join(d, "analysis.md"), "w", encoding="utf-8") as f:
                f.write(ANALYSES[fid])
        # metadata.json needs the analysis.md hashes; artifact rows need metadata.json hashes.
        # B1 order: hash analysis files → write metadata → (registry rows reference metadata).
        META_FILES = {}
        for fid, *_ in FUNCS:
            d = os.path.join(ROOT, "analysis/function_reports", fid)
            META_FILES[fid] = {fn: {"size": os.path.getsize(os.path.join(d, fn)),
                                    "sha256": sha256(os.path.join(d, fn))}
                               for fn in ("disassembly.asm", "pseudocode_ghidra.c", "analysis.md")}
        for fid, name, entry, end, n_instr, dwarf in FUNCS:
            meta = {
                "function_id": fid,
                "binary_id": "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd",
                "function_name": name,
                "entry_va": entry,
                "end_va_exclusive": end,
                "instruction_count": n_instr,
                "address_space": "VA, non-PIE imageBase 0x400000",
                "dwarf_source": dwarf,
                "module_id": MODULE,
                "batch_id": BATCH,
                "session_id": SESSION,
                "role": ROLE[fid],
                "analysis_status": "F06_SEMANTIC_ANALYZED",
                "reconstruction_status": "R01_SOURCE_IDENTIFIED",
                "artifact_ids": {t[0]: i for t, i in zip(ART_TYPES, FUNC_ART[fid])},
                "inputs": {
                    "disassembly_db": "v1.2 (frozen P05 input baseline; identity-pinned Ghidra project tpg_app.gpr)",
                    "export_tool": "Ghidra 12.2 PUBLIC headless -process app -noanalysis -readOnly, script automation/exporters/ghidra_scripts/P06FunctionExport.java",
                    "export_log": "ghidra_proj/export_p06_b2.log",
                },
                "files": META_FILES[fid],
                "created_at": T,
            }
            with open(os.path.join(ROOT, "analysis/function_reports", fid, "metadata.json"), "w", encoding="utf-8") as f:
                json.dump(meta, f, ensure_ascii=False, indent=1)
                f.write("\n")
        for fid, *_ in FUNCS:
            evjson = {
                "function_id": fid,
                "session_id": SESSION,
                "batch_id": BATCH,
                "registered_evidence_ids": [r[0] for r in EVIDENCE if r[1] == fid],
                "artifact_ids": {t[0]: i for t, i in zip(ART_TYPES, FUNC_ART[fid])},
                "entries": [
                    {"claim": "asm/decompile 导出与 DB v1.2 边界一致（entry/end/instruction_count）",
                     "level": "E2", "source": "analysis/disassembly/db + Ghidra 12.2 read-only export",
                     "confidence": "A", "verification_status": "VERIFIED"},
                    {"claim": "语义结论见 analysis.md（证据坐标逐条给出）；跨批依赖与未决问题显式记录",
                     "level": "E5", "source": "asm + decompiler + runtime type/interface metadata + DB call_edges + gopclntab",
                     "confidence": "A", "verification_status": "VERIFIED"},
                ],
                "created_at": T,
            }
            with open(os.path.join(ROOT, "analysis/function_reports", fid, "evidence.json"), "w", encoding="utf-8") as f:
                json.dump(evjson, f, ensure_ascii=False, indent=1)
                f.write("\n")

        # ---- Phase 2b: tentative registry + snapshot + gate ----
        def art(aid_, path, atype, fmt, desc, fid=""):
            p = f"{ROOT}/{path}"
            return [aid_, TASK, BATCH, fid, MODULE if fid else "", atype, path, fmt,
                    str(os.path.getsize(p)), sha256(p), "1", T, SESSION, desc, "VERIFIED", ""]

        ART_ROWS = []
        for fid, name, entry, end, n_instr, dwarf in FUNCS:
            for (fn, atype, fmt, desc), aid_ in zip(ART_TYPES, FUNC_ART[fid]):
                ART_ROWS.append(art(aid_, f"analysis/function_reports/{fid}/{fn}", atype, fmt, desc, fid))
        ART_ROWS.append(art(REGISTER_SCRIPT_ART, "automation/scripts/p06_b2_register.py", "REGISTRATION_SCRIPT", "PYTHON",
            "P06-B2 登记/报告生成脚本（事务式：文件写入+追踪表+快照+双门禁同包络，BaseException 回滚含新文件清理）"))
        final_rows = len(ar0) - 1 + len(ART_ROWS)
        new_ar = ar0 + ART_ROWS
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: commit (tracking CSVs first, then the registry so the
        # re-registered rows for the two registered CSVs hash the new content) ----
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/evidence_registry.csv", p06_txn.rows_to_bytes(er))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv"), 13, "evidence_registry(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/function_progress.csv", p06_txn.rows_to_bytes(new_fp))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/function_progress.csv"), 15, "function_progress(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/module_tasks.csv", p06_txn.rows_to_bytes(new_mt))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/module_tasks.csv"), 14, "module_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/batch_tasks.csv", p06_txn.rows_to_bytes(bt))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/batch_tasks.csv"), 16, "batch_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/project_tasks.csv", p06_txn.rows_to_bytes(pt))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/project_tasks.csv"), 15, "project_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/session_history.csv", p06_txn.rows_to_bytes(sh))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/session_history.csv"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/validation_results.csv", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/validation_results.csv"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/session/session_checkpoint.json",
                             json.dumps(new_c, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/config/project_manifest.json",
                             json.dumps(new_m, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")

        new_ar2 = [row[:] for row in new_ar]
        r36 = [r for r in new_ar2[1:] if r[0] == "ART-P06-036"][0]
        idx = new_ar2.index(r36)
        r36[8] = str(os.path.getsize(snap_path))
        r36[9] = sha256(snap_path)
        r36[10] = "15"
        r36[11] = T
        r36[12] = SESSION
        r36[13] = ("VAL-P06-002 验证记录（v15：P06-B2 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                   "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r36[14] = "VERIFIED"
        new_ar2[idx] = r36
        # re-register the two REGISTERED tracking CSVs this batch modified
        # (R2 audit discipline: file change -> re-register sha/size/version)
        for aid_, path, ver, add in (
            ("ART-P02-002", "tracking/csv/function_progress.csv", int(rP02[0][10]),
             f"；v{int(rP02[0][10]) + 1}（P06-B2/{SESSION}）：8 行 MOD-011 前缀族函数升至 "
             f"F06_SEMANTIC_ANALYZED/R01_SOURCE_IDENTIFIED，sha/size 随写入重算"),
        ):
            rr = [r for r in new_ar2[1:] if r[0] == aid_][0]
            i2 = new_ar2.index(rr)
            pp = f"{ROOT}/{path}"
            rr[8] = str(os.path.getsize(pp))
            rr[9] = sha256(pp)
            rr[10] = str(ver + 1)
            rr[11] = T
            rr[12] = SESSION
            rr[13] = rr[13] + add
            new_ar2[i2] = rr
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar2))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                              capture_output=True, text=True)
        if gate.returncode != 0:
            import tempfile
            _dbg = os.path.join(tempfile.mkdtemp(prefix="b2gate-"), "gate.json")
            subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                            "--json-out", _dbg], capture_output=True, text=True)
            _det = ""
            try:
                _j = json.load(open(_dbg, encoding="utf-8"))
                _det = "\ndrift detail: " + json.dumps(_j.get("drift"))[:1600]
            except Exception:
                pass
            sys.exit(f"FATAL: final gate failed (rc={gate.returncode}); rolling back all files\n"
                     f"gate stdout: {gate.stdout[-400:]}{_det}\ngate stderr: {gate.stderr[-400:]}")
    except BaseException:
        p06_txn.rollback(states)
        # remove files newly created by this run (rollback cannot restore files
        # that did not exist pre-run); pre-existing files are already restored
        for d in NEW_DIRS:
            p = f"{ROOT}/{d}"
            if os.path.isdir(p):
                for fn in list(os.listdir(p)):
                    rel = f"{d}/{fn}"
                    if rel not in pre_files:
                        os.unlink(os.path.join(p, fn))
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY (no validator invocation allowed
    # here — structurally asserted by --test-no-post-envelope-exit)
    print("OK P06-B2 records written with anchor", T)
    for fid, ids in FUNC_ART.items():
        print(fid, ids)

if __name__ == "__main__":
    main()
