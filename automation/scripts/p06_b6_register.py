#!/usr/bin/env python3
"""P06-B6 registration: MOD-011 image-closure family first tranche (10 fns).

Batch scope (AGENTS §8 adaptive mini-batch; checkpoint plan "P06-B5+", review
passed on P06-B5-R4): three wrapper/func1 pairs of the middle_freq_limit.go
image closure family — FreqLimitForImages (e49200/e49280),
FreqLimitForOpenaiImagesGenerations (e486c0/e48740), FreqLimitForImagesStyle-
Transfer (e4bb40/e4bbc0) — plus the complete proxy chain FreqLimitForProxy
(e52ec0/e52f40/e53220) + checkApikeyLimitForProxies (e53320). 10/10 decompiled
OK (E5 three-way). The func1 closures call the B5 core checkApikeyLimitForImages
(FUNC-0xe49ac0, registered contract: (m, c, model string, samples *int)).

Discipline (P06-B2-R1/R2/R3 + P06-B3/B4/B5 lineage, unchanged): pre-write
refusal for any generated report file; ONE-SHOT four-record-class guard; one
transactional envelope (final gate INSIDE the envelope; BaseException rollback
restores pre-run bytes and removes only files this run created); --test-rollback
(isolated tree = git archive HEAD 662064f0… + version-pinned overlay 035/046/
THIS script + export inputs overlay + injected run then clean retry + changeset
equality vs the production tree, ART-P06-036 size/sha exempted); --test-refusal;
all record timestamps == the pinned commit anchor (argv[1]).

ONE-SHOT: four-record-class pre-flight before any write.
Usage: p06_b6_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --test-no-post-envelope-exit | --test-rollback |
            --test-refusal | --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261126-035"
BATCH = "P06-B6"
TASK = "P06-B6"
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
FUNCS = [
    ("FUNC-0xe49200", "app/internal/router/middleware.(*middleware).FreqLimitForImages",
     "0xe49200", "0xe49261", 26, "middle_freq_limit.go:445", True,
     "图片通用端点限流闭包工厂（newobject 0xfd86e0 {fn=0xe49280, m} 返回 core.HandlerFunc）"),
    ("FUNC-0xe49280", "app/internal/router/middleware.(*middleware).FreqLimitForImages.func1",
     "0xe49280", "0xe49aa4", 379, "middle_freq_limit.go:446", True,
     "图片通用端点限流闭包（body 保回填+ImagesText2ImgParam 绑定+checkApikeyLimitForImages(Model,Samples)"
     "+OpenaiNotStreamErrorResponse 429/1001 信封）"),
    ("FUNC-0xe486c0", "app/internal/router/middleware.(*middleware).FreqLimitForOpenaiImagesGenerations",
     "0xe486c0", "0xe48721", 26, "middle_freq_limit.go:379", True,
     "OpenAI 图片生成限流闭包工厂（同 0xfd86e0 形态，func1=0xe48740）"),
    ("FUNC-0xe48740", "app/internal/router/middleware.(*middleware).FreqLimitForOpenaiImagesGenerations.func1",
     "0xe48740", "0xe491e5", 511, "middle_freq_limit.go:380", True,
     "OpenAI 图片生成限流闭包（骨架同 Images+参数默认值块 dall-e-3/N=1/standard/1024x1024/url/vivid/"
     "空 User+默认后 json.Marshal 回填 body+checkApikeyLimitForImages(Model,N)）"),
    ("FUNC-0xe4bb40", "app/internal/router/middleware.(*middleware).FreqLimitForImagesStyleTransfer",
     "0xe4bb40", "0xe4bba1", 26, "middle_freq_limit.go:647", True,
     "图生图风格迁移限流闭包工厂（同 0xfd86e0 形态，func1=0xe4bbc0）"),
    ("FUNC-0xe4bbc0", "app/internal/router/middleware.(*middleware).FreqLimitForImagesStyleTransfer.func1",
     "0xe4bbc0", "0xe4c40a", 384, "middle_freq_limit.go:648", True,
     "图生图风格迁移限流闭包（骨架同 Images；ImagesStyleTransferParam 无默认值块；Samples 硬编码栈局部 1 传 &1）"),
    ("FUNC-0xe52ec0", "app/internal/router/middleware.(*middleware).FreqLimitForProxy",
     "0xe52ec0", "0xe52f21", 26, "middle_freq_limit.go:1131", True,
     "代理端点限流闭包工厂（同 0xfd86e0 形态，func1=0xe52f40）"),
    ("FUNC-0xe52f40", "app/internal/router/middleware.(*middleware).FreqLimitForProxy.func1",
     "0xe52f40", "0xe53213", 129, "middle_freq_limit.go:1132", True,
     "代理端点限流闭包（无 body/绑定；open-coded defer func1.1 延时打点+checkApikeyLimitForProxies+"
     "同族 429 信封）"),
    ("FUNC-0xe53220", "app/internal/router/middleware.(*middleware).FreqLimitForProxy.func1.1",
     "0xe53220", "0xe53304", 43, "middle_freq_limit.go:1134", True,
     "defer 延时打点闭包（time.Since(t)→prometheus.(*prom).LatencyLog(d, FreqLimit, moderations_api)；"
     "prom 包级实例 @0x22623b0）"),
    ("FUNC-0xe53320", "app/internal/router/middleware.(*middleware).checkApikeyLimitForProxies",
     "0xe53320", "0xe533f8", 51, "middle_freq_limit.go:1156", True,
     "代理限流核心（URL.Query().Get(ref_prom)→回退 GetHeader(Ref-Prom)→非空 c.Set(model)→恒返 (200,0,\"\")）"),
]
NEW_DIRS = [f"analysis/function_reports/{f[0]}" for f in FUNCS]
NEW_FILES = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
             for n in ("analysis.md", "metadata.json", "evidence.json")]
ART_TYPES = [("disassembly.asm", "DISASSEMBLY", "ASM", "Ghidra 12.2 listing 导出（E2）"),
             ("pseudocode_ghidra.c", "PSEUDOCODE", "C", "Ghidra 12.2 反编译输出（E2，非源码真相）"),
             ("analysis.md", "FUNCTION_ANALYSIS", "MD", "P06-B6 语义分析报告"),
             ("metadata.json", "FUNCTION_REPORT_METADATA", "JSON", "函数报告元数据（边界/来源/输入钉扎/文件哈希）"),
             ("evidence.json", "FUNCTION_EVIDENCE", "JSON", "函数级证据登记")]
ART_BASE = 181
EV_IDS = [f"EV-P06-{32+i:03d}" for i in range(10)]  # zero-padded (convention)
SCRIPT_REL = "automation/scripts/p06_b6_register.py"
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "662064f0f182408cf538b2271ba2e5e5da46eca4"


def sha256(path):
    return hashlib.sha256(open(path, "rb").read()).hexdigest()


def sha_bytes(b):
    return hashlib.sha256(b).hexdigest()


def read_csv(p):
    return list(csv.reader(open(p, newline="", encoding="utf-8")))


def assert_cols(rows, n, name):
    bad = [i for i, r in enumerate(rows) if len(r) != n]
    if bad:
        sys.exit(f"FATAL: {name} col mismatch: {bad[:5]}")


# ============================ analysis.md content ============================
# NOTE: Go-shaped code blocks use doubled braces (rendered single after the
# __SRC__ substitution); coordinates were read line-by-line from the exported
# disassembly.asm files (E2) and cross-checked against the decompiler output
# and ELF runtime metadata decodes (E1; Context slot table ART-P06-094).
_HEADER = """// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::{name}
// function_id: {fid}
"""

_A_49200 = """# FUNC-0xe49200 — `middleware.(*middleware).FreqLimitForImages`（图片通用端点限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForImages() core.HandlerFunc`（DWARF 原型：返回闭包指针） |
| 源位 | __SRC__（DWARF） |
| 指令数 | 26（entry 0xe49200，body_end(excl) 0xe49261，97B） |
| 调用方 | DB 直接调用边 0 条——wrapper 以 HandlerFunc 接口值参与中间件装配（闭包指针作数据引用，调用为间接）；装配方属 MOD-011 余批 |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) FreqLimitForImages() core.HandlerFunc {{
    return func(c core.Context) {{          // func1 = FUNC-0xe49280
        …
    }}
}}
```
- 0xe49213 `LEA RAX,[0xfd86e0]`（闭包类型 `*struct {{F uintptr; X0 *middleware.middleware}}`，kind Ptr，"
  已解码）+0xe491a newobject（0x412380）；0xe491f `LEA RCX,[0xe49280]` 写 [RAX]（fun 槽）；"
  0xe49246 `MOV [RAX+0x8],RCX`（m 捕获，经 0x22995e0 写屏障旗标→0x473ca0 gcWriteBarrier2）；RET。
- 0xe49250-0xe49260：栈检查失败路径 morestack（0x471de0）后跳回入口（标准 Go 序言）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 闭包类型 | 0xe49213 `LEA RAX,[0xfd86e0]`——运行时解码 name=`*struct {{ F uintptr; X0 *middleware.middleware }}` |
| func1 装配 | 0xe491f `LEA RCX,[0xe49280]`→`MOV [RAX],RCX`；m 捕获 0xe49246 `[RAX+0x8]` |
| 写屏障 | 0xe49229 `CMP [0x22995e0],0`/JNZ→0xe49239 `CALL 0x473ca0`（gcWriteBarrier2）+`MOV [R11],RCX` |

## 未决问题（置信声明）
1. wrapper 装配点（哪个路由注册函数引用本 HandlerFunc）属 MOD-011 余批（DB 无直接调用边，间接引用不落边，置信 A——"0 条边"为实证）。
2. 四个 wrapper（e49200/e486c0/e4bb40/e52ec0）形态逐字节同构（仅 func1 地址不同），逐个 asm 核对（置信 A）。

## 证据分级
E1 运行时类型（闭包 struct 0xfd86e0）；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
"""

_A_49280 = """# FUNC-0xe49280 — `middleware.(*middleware).FreqLimitForImages.func1`（图片通用端点限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包：RAX=c.itab，RBX=c.data，RDX=closure.ctx；m=[ctx+0x8]） |
| 源位 | __SRC__（DWARF） |
| 指令数 | 379（entry 0xe49280，body_end(excl) 0xe49aa4，2112B） |
| 调用方 | wrapper FUNC-0xe49200（闭包指针数据装配，DB 无直接边）；调用目标 checkApikeyLimitForImages（FUNC-0xe49ac0 @0xe498a2 直呼，B5 契约 (m,c,Model,Samples) 落地） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func(c core.Context) {{
    req := c.Request()                                            // slot37 @+0x140（0xe492c3/0xe492eb/0xe49340 三次）
    var bodyBytes []byte
    if req.Body != nil {{                                          // 0xe492c5 `CMP [RAX+0x40],0`（http.Request.Body 字段）
        bodyBytes, _ = io.ReadAll(io.Reader(req.Body))             // convI2I 0x40fe80（0xfa5aa0=io.Reader）+0x481b20 ReadAll
    }}
    req = c.Request()                                             // 0xe49340
    buf := bytes.NewBuffer(bodyBytes)                              // newobject([]byte 头 0x100a7e0)→bytes.Buffer 填充
    if _, ok := io.WriterTo 断言(buf); ok {{                        // 0xe493ac assertI2I2（0xfa5fa0=io.WriterTo）
        req.Body = io.NopCloserWriterTo(buf)                       // itab 0x1afb398/装箱型 0x1009ee0 @0xe493b6-0xe493f2
    }} else {{
        req.Body = io.NopCloser(buf)                               // itab 0x1afb3c0/装箱型 0xffca80 @0xe493fb-0xe49437
    }}                                                             // →[req+0x40]/[req+0x48]（0xe49446/0xe49463 写屏障）
    reply := &images_service_entity.ImagesText2ImgParam{{}}         // 0xe49467 newobject 0x10aa2c0（15 字段已解码）
    if err := c.ShouldBindJSON(reply); err != nil {{               // slot50 @+0x1a8（0xe494a0；型 0xf15f60）
        log.Error(c, err.Error(), c.Mid())                          // 0xe494b2 err.Error（err itab fun@+0x18）；0xe494d8 Mid（slot27 @+0xf0）；
                                                                    // 0xe49599 log.Error（0xd1bea0，[2]interface{}）
        h := c.ResponseWriter().Header()                            // slot42 ResponseWriter @+0x168（0xe495b5）→RW slot2 Header @+0x28（0xe495c0）
        h[textproto.CanonicalMIMEHeaderKey("Content-Type")] =       // 0xe495d7（12B@0x10f9b9d；0x741300）
            []string{{"application/json; charset=utf-8"}}            // 31B@0x111230e；0xe4962b mapassign_faststr（[1]string）
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{{    // slot2 @+0x28（0xe49745；0x190=400；型 0xfc75a0）
            Error: {{Code: strconv.FormatInt(1001, 10),             // 0xe49677（0x3e9=1001；0x48d160）
                     Msg: codeText[1001] + ":" + "请检查参数类型和必传参数"}},   // mapaccess1_fast64（0x2262398）+concatstring3
        }})                                                         // （":"1B@0x1aedc30、24B@0x11199dc）
        return
    }}
    req = c.Request()                                             // 0xe49767（第三次）
    req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))             // 0xe49771-0xe49873（同 WriterTo 分支形态重回填）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, reply.Model, reply.Samples)
                                                                    // 0xe498a2（RDI=[reply+0x0] Model.ptr/RSI=len/R8=[reply+0x60] Samples *int）
    if httpCode == 200 {{ return }}                                 // 0xe498a7 `CMP RAX,0xc8`/JZ 0xe49a7c（放行）
    h := c.ResponseWriter().Header()                                // 0xe498d2-0xe498ea（同上）
    h[CanonicalMIMEHeaderKey("Content-Type")] = []string{{"application/json; charset=utf-8"}}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{{   // 0xe49a71
        Error: {{Code: strconv.FormatInt(errCode, 10),              // 0xe4999f（errCode=[RSP+0x58]）
                 Msg: codeText[errCode] + ":" + reason}},           // reason=[RSP+0xa0]/[RSP+0x48]（核心返回 RCX/RDI）
    }})
}}
```
- ImagesText2ImgParam（0x10aa2c0 运行时解码 15 字段）：Model/Style/Prompt/NegativePrompt/InitImage(5×string @0x0-0x40)/
  Width/Height/Samples/NumInferenceSteps/Seed(5×*int @0x50-0x70)/GuidanceScale(*f64)/SafetyChecker/EnhancePrompt(2×*bool)/
  Strength(*f64)/MMApiBaseParam(@0x98)。
- OpenaiNotStreamErrorResponse（0xfc75a0）：单字段 Error（openai_model_entity.OpenaiNotStreamError，{{Code string; Msg string}}）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| body 读取 | 0xe492c5 Body nil 判；0xe492fd convI2I+0xe49311 ReadAll（0x481b20）；错误返回忽略 |
| NopCloser 双分支 | 0xe493ac assertI2I2（WriterTo）JZ→0xe493fb；itab 0x1afb398/0x1afb3c0→[req+0x40]/[+0x48] |
| 绑定 | 0xe4947b `MOV RDX,[m+…]`—c.itab+0x1a8；0xe4948a 型 0xf15f60；0xe494a2 TEST RAX/JZ 0xe49750（err==nil 跳成功路径） |
| 绑定错误信封 | 0xe494b2 err.Error；0xe494d8 Mid；0xe49599 log.Error；0xe49677 FormatInt(0x3e9)；0xe496a0 codeText[1001]；0xe496f6 concatstring3；0xe49745 AbortWithStatusJSON(0x190) |
| 限流调用 | 0xe4987d `MOV RDI,[reply]`/`RSI=[reply+8]`/`R8=[reply+0x60]`；0xe498a2 `CALL 0xe49ac0`（RAX=m/RBX=c.itab/RCX=c.data） |
| 放行 | 0xe498a7 `CMP RAX,0xc8`+0xe498ad JZ 0xe49a7c |
| 超限信封 | 0xe4999f FormatInt(errCode)；0xe499cc codeText[errCode]；0xe49a22 concatstring3；0xe49a71 AbortWithStatusJSON |

## 未决问题（置信声明）
1. Context 槽位名（slot2 AbortWithStatusJSON/slot27 Mid/slot37 Request/slot42 ResponseWriter/slot43 Set/slot50 ShouldBindJSON）出自登记解码表 ART-P06-094（置信 A）；RW slot2 Header 同表（置信 A）。
2. http.Request.Body 偏移 +0x40/+0x48 与 URL +0x10 为 net/http 结构布局（伪代码互证，置信 A）。
3. 同族 func1（e48740/e4bbc0）与本函数骨架一致、差异逐条列于各自报告（置信 A，asm 逐行核对）。

## 证据分级
E1 运行时类型（ImagesText2ImgParam/OpenaiNotStreamErrorResponse/io itab/闭包型）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

_A_486C0 = """# FUNC-0xe486c0 — `middleware.(*middleware).FreqLimitForOpenaiImagesGenerations`（OpenAI 图片生成限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForOpenaiImagesGenerations() core.HandlerFunc` |
| 源位 | __SRC__（DWARF） |
| 指令数 | 26（entry 0xe486c0，body_end(excl) 0xe48721，97B） |
| 调用方 | 同 e49200（0 直接边，间接装配） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) FreqLimitForOpenaiImagesGenerations() core.HandlerFunc {{
    return func(c core.Context) {{ … }}     // func1 = FUNC-0xe48740
}}
```
- 0xe486d3 `LEA RAX,[0xfd86e0]`（同一闭包型）+newobject；0xe486df `LEA RCX,[0xe48740]` 写 [RAX]；
  0xe48706 m 捕获 `[RAX+0x8]`（写屏障同族）。与 e49200 逐字节同构（仅 func1 地址不同）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| func1 装配 | 0xe486df `LEA RCX,[0xe48740]`→`MOV [RAX],RCX`；m 捕获 0xe48706 |
| 闭包类型 | 0xe486d3 `LEA RAX,[0xfd86e0]` |

## 未决问题（置信声明）
1. 同 e49200 未决 1（装配点属余批，0 直接边实证）。

## 证据分级
E1 闭包型；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
"""

_A_48740 = """# FUNC-0xe48740 — `middleware.(*middleware).FreqLimitForOpenaiImagesGenerations.func1`（OpenAI 图片生成限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 e49280） |
| 源位 | __SRC__（DWARF） |
| 指令数 | 511（entry 0xe48740，body_end(excl) 0xe491e5，2752B） |
| 调用方 | wrapper FUNC-0xe486c0；调用目标 checkApikeyLimitForImages（FUNC-0xe49ac0 @0xe48d38 直呼） |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架=FUNC-0xe49280，差异为①参数型与默认值块②默认后 Marshal 回填）
```go
func(c core.Context) {{
    req := c.Request(); var bodyBytes []byte
    if req.Body != nil {{ bodyBytes, _ = io.ReadAll(io.Reader(req.Body)) }}      // 同 e49280 坐标形态
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))           // WriterTo 双分支同构
    reply := &images_service_entity.OpenaiImagesGenerationsParam{{}}              // newobject 0x107ee00（8 字段已解码）
    if err := c.ShouldBindJSON(reply); err != nil {{
        log.Error(c, err.Error(), c.Mid())                                        // 同族
        h := c.ResponseWriter().Header()
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{{"application/json; charset=utf-8"}}
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{{Error:{{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」}}}})
        return
    }}
    // —— 默认值块（0xe4896b-0xe48bb8；逐字段 nil 判 + newobject + 写屏障回存）——
    if reply.Model == nil {{ reply.Model = ptr("dall-e-3") }}                       // +0x10：0xe48973 CMP/0xe4898e 8B@0x10f564f
    if reply.N == nil {{ reply.N = ptr(1) }}                                       // +0x18：0xe489c8/0xe489db int=1
    if reply.Quality == nil {{ reply.Quality = ptr("standard") }}                   // +0x20：0xe48a11/0xe48a2d 8B@0x10f5657
    if reply.Size == nil {{ reply.Size = ptr("1024x1024") }}                        // +0x30：0xe48a68/0xe48a83 9B@0x10f6935
    if reply.ResponseFormat == nil {{ reply.ResponseFormat = ptr("url") }}          // +0x28：0xe48abe/0xe48ad9 3B@0x10e98fe
    if reply.Style == nil {{ reply.Style = ptr("vivid") }}                          // +0x38：0xe48b12/0xe48b2d 5B@0x10eeecc
    if reply.User == nil {{ reply.User = ptr("") }}                                 // +0x40：0xe48b68/0xe48b7b 空串
    b, _ := json.Marshal(*reply)                                                    // 0xe48bc0 convT(0x107ee00)+0xe48bc7 Marshal(0x521c60)
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(b))                     // 0xe48bf5 起同族双分支回填（默认参数回写 body）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, *reply.N)
                                                                    // 0xe48d11 `MOV R9,[reply+0x10]`/RDI=[R9]/RSI=[R9+8]（Model）/
                                                                    // R8=[reply+0x18]（N *int）@0xe48d38
    if httpCode == 200 {{ return }}                                 // 0xe48d40 `CMP RAX,0xc8`
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{{"application/json; charset=utf-8"}}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{{Error:{{FormatInt(errCode), codeText[errCode]+":"+reason}}}})
}}
```
- OpenaiImagesGenerationsParam（0x107ee00 运行时解码 8 字段）：Prompt(@0x0)/Model(@0x10)/N(@0x18 *int)/
  Quality(@0x20)/ResponseFormat(@0x28)/Size(@0x30)/Style(@0x38)/User(@0x40)（均指针型）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 默认值块 | Model 0xe48973-0xe489c4；N 0xe489c8-0xe48a0d；Quality 0xe48a11-0xe48a64；Size 0xe48a68-0xe48abe；ResponseFormat 0xe48abe-0xe48b0e；Style 0xe48b12-0xe48b62；User 0xe48b68-0xe48bb1 |
| 默认串 | "dall-e-3" 8B@0x10f564f；"standard" 8B@0x10f5657；"1024x1024" 9B@0x10f6935；"url" 3B@0x10e98fe；"vivid" 5B@0x10eeecc（cstr 解码实证） |
| Marshal 回填 | 0xe48bb1 convT(0x107ee00)；0xe48bc7 `CALL 0x521c60`（json.Marshal）；0xe48bf5 起与 e49280 同构 NopCloser 回填 |
| 限流调用 | 0xe48d11-0xe48d20 参数装填（Model 串+N 指针）；0xe48d38 `CALL 0xe49ac0` |
| 放行 | 0xe48d40 `CMP RAX,0xc8` |

## 未决问题（置信声明）
1. 默认值仅对 nil 指针字段生效（逐字段 CMP qword 0 → newobject 赋值；置信 A）；默认后 body 以 Marshal 结果整体替换（下游 handler 读到默认化参数，置信 A）。
2. Marshal 错误返回忽略（RBX 弃）——与 e49280 的 ReadAll 错误忽略同风格（置信 A）。

## 证据分级
E1 类型（OpenaiImagesGenerationsParam 8 字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

_A_4BB40 = """# FUNC-0xe4bb40 — `middleware.(*middleware).FreqLimitForImagesStyleTransfer`（风格迁移限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForImagesStyleTransfer() core.HandlerFunc` |
| 源位 | __SRC__（DWARF） |
| 指令数 | 26（entry 0xe4bb40，body_end(excl) 0xe4bba1，97B） |
| 调用方 | 同 e49200（0 直接边，间接装配） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) FreqLimitForImagesStyleTransfer() core.HandlerFunc {{
    return func(c core.Context) {{ … }}     // func1 = FUNC-0xe4bbc0
}}
```
- 0xe4bb53 `LEA RAX,[0xfd86e0]`+newobject；0xe4bb5f `LEA RCX,[0xe4bbc0]` 写 [RAX]；0xe4bb86 m 捕获。
  与 e49200 逐字节同构（仅 func1 地址不同）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| func1 装配 | 0xe4bb5f `LEA RCX,[0xe4bbc0]`→`MOV [RAX],RCX`；m 捕获 0xe4bb86 |
| 闭包类型 | 0xe4bb53 `LEA RAX,[0xfd86e0]` |

## 未决问题（置信声明）
1. 同 e49200 未决 1。

## 证据分级
E1 闭包型；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
"""

_A_4BBC0 = """# FUNC-0xe4bbc0 — `middleware.(*middleware).FreqLimitForImagesStyleTransfer.func1`（风格迁移限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 e49280） |
| 源位 | __SRC__（DWARF） |
| 指令数 | 384（entry 0xe4bbc0，body_end(excl) 0xe4c40a，2144B） |
| 调用方 | wrapper FUNC-0xe4bb40；调用目标 checkApikeyLimitForImages（FUNC-0xe49ac0 @0xe4c200 直呼） |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架=FUNC-0xe49280，差异=①ImagesStyleTransferParam②无默认值块③Samples 传栈局部 &1）
```go
func(c core.Context) {{
    req := c.Request(); var bodyBytes []byte
    if req.Body != nil {{ bodyBytes, _ = io.ReadAll(io.Reader(req.Body)) }}
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))            // WriterTo 双分支同构
    reply := &images_service_entity.ImagesStyleTransferParam{{}}                    // newobject 0x1074300（7 字段已解码）
    if err := c.ShouldBindJSON(reply); err != nil {{
        log.Error(c, err.Error(), c.Mid())
        h := c.ResponseWriter().Header()
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{{"application/json; charset=utf-8"}}
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{{Error:{{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」}}}})
        return
    }}
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    samples := 1                                                                    // 0xe4c1cb `MOV qword [RSP+0x60],0x1`（栈局部）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, &samples)
                                                                    // 0xe4c1dc RDI=[reply+0x0]/RSI=[+0x8]（Model）；
                                                                    // 0xe4c1fb `LEA R8,[RSP+0x60]`（&samples）@0xe4c200
    if httpCode == 200 {{ return }}                                 // 0xe4c205 `CMP RAX,0xc8`/JZ 0xe4c3e4
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{{"application/json; charset=utf-8"}}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{{Error:{{FormatInt(errCode), codeText[errCode]+":"+reason}}}})
}}
```
- ImagesStyleTransferParam（0x1074300 运行时解码 7 字段）：Model(@0x0)/Style(@0x10)/InitImage(@0x20)/
  ImageFormat(@0x30)（4×*string）/SafetyChecker(@0x38 *bool)/Ratio(@0x40 *int)/MMApiBaseParam(@0x48)。
  无 Samples 字段——计数以栈局部常量 1 传指针（该端点单次生成 1 图，语义解读置信 A）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 同族坐标形态（0xe4bd?? 区段；型 0x1074300） |
| 栈局部 Samples | 0xe4c1cb `MOV qword [RSP+0x60],0x1`；0xe4c1fb `LEA R8,[RSP+0x60]` |
| 限流调用 | 0xe4c1dc-0xe4c1f3 参数装填（Model 串+&samples）；0xe4c200 `CALL 0xe49ac0` |
| 放行 | 0xe4c205 `CMP RAX,0xc8`+JZ 0xe4c3e4 |

## 未决问题（置信声明）
1. &samples（常量 1）解读为"该端点每次请求按 1 张图计额"（置信 A——asm 实证传参形态；业务意图未从源码命名直接可得）。
2. 无默认值块/Marshal 回填（与 Generations 差异，逐行核对缺省，置信 A）。

## 证据分级
E1 类型（ImagesStyleTransferParam 7 字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

_A_52EC0 = """# FUNC-0xe52ec0 — `middleware.(*middleware).FreqLimitForProxy`（代理端点限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForProxy() core.HandlerFunc` |
| 源位 | __SRC__（DWARF） |
| 指令数 | 26（entry 0xe52ec0，body_end(excl) 0xe52f21，97B） |
| 调用方 | 同 e49200（0 直接边，间接装配） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) FreqLimitForProxy() core.HandlerFunc {{
    return func(c core.Context) {{ … }}     // func1 = FUNC-0xe52f40
}}
```
- 0xe52ed3 `LEA RAX,[0xfd86e0]`+newobject；0xe52edf `LEA RCX,[0xe52f40]` 写 [RAX]；0xe52f06 m 捕获。
  与 e49200 逐字节同构（仅 func1 地址不同）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| func1 装配 | 0xe52edf `LEA RCX,[0xe52f40]`→`MOV [RAX],RCX`；m 捕获 0xe52f06 |
| 闭包类型 | 0xe52ed3 `LEA RAX,[0xfd86e0]` |

## 未决问题（置信声明）
1. 同 e49200 未决 1。

## 证据分级
E1 闭包型；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
"""

_A_52F40 = """# FUNC-0xe52f40 — `middleware.(*middleware).FreqLimitForProxy.func1`（代理端点限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 e49280） |
| 源位 | __SRC__（DWARF） |
| 指令数 | 129（entry 0xe52f40，body_end(excl) 0xe53213，736B） |
| 调用方 | wrapper FUNC-0xe52ec0；调用目标 checkApikeyLimitForProxies（FUNC-0xe53320 @0xe52fea 直呼，DB 边 1 条）与 func1.1（FUNC-0xe53220，defer 间接，DB 边 1 条） |

## 语义（伪源码重建；反编译可用，三方一致 E5；与图片 func1 差异=无 body/绑定，多 open-coded defer）
```go
func(c core.Context) {{
    t := time.Now()                                                 // 0xe52f82 `CALL 0x4d8300`（time.Now，3 词返回）
    defer func() {{                                                  // func1.1=FUNC-0xe53220；闭包 {fn=0xe53220, t}：
        prom.LatencyLog(time.Since(t), "FreqLimit", "moderations_api")   // 0xe52f99 `LEA RDX,[0xe53220]`+
    }}(t)                                                                // [RSP+0xb8]=fn/[RSP+0xc0..0xd0]=t（3 词捕获）；
                                                                         // 0xe52fc8 [RSP+0xd8]=&closure；0xe52fd0 [RSP+0x3f]=1（defer 旗标）
    if code, errCode, reason := m.checkApikeyLimitForProxies(c); code != 200 {{
                                                                    // 0xe52fd5-0xe52fea（RAX=m/RBX=c.itab/RCX=c.data）；
                                                                    // 0xe52fef `CMP RAX,0xc8`/JZ 0xe531cd（200→运行 defer 后返回）
        h := c.ResponseWriter().Header()                             // 0xe53017-0xe5302f（slot42→RW Header 同族）
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{{"application/json; charset=utf-8"}}
        c.AbortWithStatusJSON(code, OpenaiNotStreamErrorResponse{{    // 0xe531b0（code=[RSP+0x50]）
            Error: {{Code: strconv.FormatInt(errCode, 10),           // 0xe530e7（errCode=[RSP+0x58]）
                     Msg: codeText[errCode] + ":" + reason}},         // 0xe53111 codeText；0xe53161 concatstring3
        }})
    }}
    // 两出口均执行 defer：0xe531b2-0xe531c2（超限）/0xe531cd-0xe531dd（放行）；[RSP+0x3f] 旗标清零
}}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| time.Now | 0xe52f82 `CALL 0x4d8300`（符号解析实证） |
| defer 闭包装配 | 0xe52f99 `LEA RDX,[0xe53220]`→[RSP+0xb8]；t 捕获 [RSP+0xc0]/[+0xc8]/[+0xd0]；0xe52fc8 &[RSP+0xb8]→[RSP+0xd8]；0xe52f74/0xe52fd0/0xe531b2/0xe531cd [RSP+0x3f] 旗标 |
| 限流调用 | 0xe52fd5-0xe52fea 参数装填；0xe52fea `CALL 0xe53320`；0xe52fef `CMP RAX,0xc8` |
| 双出口 defer | 0xe531b7/0xe531d2 `MOV RDX,[RSP+0xd8]`→`CALL [RDX]`/`CALL [RDX]` |
| 超限信封 | 0xe530e7 FormatInt；0xe53111 codeText[errCode]；0xe53161 concatstring3；0xe531b0 AbortWithStatusJSON |

## 未决问题（置信声明）
1. open-coded defer（[RSP+0x3f] 旗标+两出口内联调用）为 Go 1.14+ 标准形态（置信 A）；defer 在两出口均执行（超限信封后与放行返回前）。
2. LatencyLog 第三参字面量为 "moderations_api"（15B@0x10fce10）——Proxy 路径打 moderations_api 标签系源码级复用痕迹（如实记录，业务意图未追认，置信 A：串坐标实证）。

## 证据分级
E1 闭包/defer 形态；E2 asm/伪代码逐坐标；E3 DB 调用边（2 条）；E5 三方一致。
"""

_A_53220 = """# FUNC-0xe53220 — `middleware.(*middleware).FreqLimitForProxy.func1.1`（defer 延时打点闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func()`（闭包：RDX=ctx；捕获 t=[ctx+0x8..0x18] 3 词 time.Time） |
| 源位 | __SRC__（DWARF） |
| 指令数 | 43（entry 0xe53220，body_end(excl) 0xe53304，228B） |
| 调用方 | FUNC-0xe52f40（defer 内联调用，DB 边 1 条） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func() {{
    t1 := t（捕获）                                     // 0xe5323a-0xe53250（[ctx+8/+0x10/+0x18]→[RSP+0x48/0x40/0x58]）
    prom := <包级实例>                                   // 0xe53255 `MOV RBX,[0x22623b0]`（prometheus 包级 prom 实例，紧邻 codeText@0x2262398）
    t2 := time.Now()                                     // 0xe53261 `CALL 0x4d8300`
    d := t2.Sub(t1)                                      // 0xe53275 `CALL 0x4d7c40`（time.Time.Sub：RAX/RCX/RBX=t2，RDI/RSI/R8=t1）
    prom.LatencyLog(d, "FreqLimit", "moderations_api")    // 0xe532ec `CALL 0xcf9c60`（RAX=prom 实例；RBX=d；RCX/RDI="FreqLimit" 9B@0x10f693e；
                                                          // RSI/R8="moderations_api" 15B@0x10fce10；R9/R10=空变参）
}}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 捕获装载 | 0xe5323a/0xe53243/0xe5324c（t 3 词） |
| time.Since | 0xe53261 Now+0xe53275 Sub（符号解析实证 0x4d8300/0x4d7c40） |
| 打点调用 | 0xe532a1 "FreqLimit" 9B@0x10f693e；0xe532af "moderations_api" 15B@0x10fce10；0xe532ec `CALL 0xcf9c60`（prometheus.(*prom).LatencyLog） |
| prom 实例 | 0xe53255 `MOV RBX,[0x22623b0]`（全局；接收器类型由方法符号 prom.(*prom) 实证） |

## 未决问题（置信声明）
1. 全局 @0x22623b0 的源码变量名未追认（其类型/用途由 LatencyLog 方法接收器实证为 prometheus prom 实例，置信 A；命名不落）。
2. 标签 "moderations_api" 用于 Proxy 路径（同 e52f40 未决 2，坐标实证）。

## 证据分级
E1 闭包捕获/时间布局；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

_A_53320 = """# FUNC-0xe53320 — `middleware.(*middleware).checkApikeyLimitForProxies`（代理限流核心：ref_prom 透传）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkApikeyLimitForProxies(c core.Context) (httpCode int, errCode int, reason string)`（B3/B5 契约同族返回；实测恒返 (200,0,"")） |
| 源位 | __SRC__（DWARF） |
| 指令数 | 51（entry 0xe53320，body_end(excl) 0xe533f8，216B） |
| 调用方 | FUNC-0xe52f40 @0xe52fea（DB 边 1 条） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) checkApikeyLimitForProxies(c core.Context) (int, int, string) {{
    req := c.Request()                                      // slot37 @+0x140（0xe53346）
    q := req.URL.Query()                                     // 0xe53348 `MOV RAX,[RAX+0x10]`（URL 字段）+0xe5334c（0x58f400 url.URL.Query）
    refProm := q.Get("ref_prom")                             // 0xe53351-0xe53360（"ref_prom" 8B@0x10f5677；0x58dc00 Values.Get）
    if refProm == "" {{                                       // 0xe53365 `TEST RBX,RBX`（串长）/JNZ 0xe53389
        refProm = c.GetHeader("Ref-Prom")                     // 0xe5336f-0xe53387（slot14 GetHeader @+0x88；"Ref-Prom" 8B@0x10f567f）
    }}
    if refProm != "" {{                                       // 0xe53389 TEST RBX/JZ 0xe533bf
        c.Set("model", refProm)                               // 0xe533bd（slot43 @+0x170；键 "model" 5B@0x10eeec2；值 convTstring 0xe5338e）
    }}
    return 200, 0, ""                                        // 0xe533bf-0xe533c8（EAX=0xc8/EBX=0/ECX=0/RDI=0）
}}
```
- 本核心无阈值/无 Redis 调用：将 ref_prom 查询参数（或 Ref-Prom 头回退）透传至 context 键 "model"，恒放行——
  代理端点的实际限额判定不在本函数（与 B5 v1/v2 图片核心形成对照）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| URL 查询 | 0xe53348 `[req+0x10]`；0xe5334c `CALL 0x58f400`（Query）；0xe53360 `CALL 0x58dc00`（Values.Get，键 "ref_prom"） |
| 空串门控 | 0xe53365 `TEST RBX,RBX`+JNZ（len≠0 跳过回退）；0xe53389 `TEST RBX,RBX`+JZ（len==0 跳过 Set） |
| 头回退 | 0xe5336f `MOV RSI,[c.itab+0x88]`（slot14 GetHeader）+0xe53387 `CALL RSI`（"Ref-Prom"） |
| Set | 0xe53393 `[c.itab+0x170]`（slot43）；0xe5338e convTstring；0xe533bd `CALL RDX`（键 "model" 5B@0x10eeec2） |
| 恒 200 | 0xe533bf `MOV EAX,0xc8`+0xe533c4-0xe533c8 零返回 |

## 未决问题（置信声明）
1. "恒返 200"为全路径实证（唯一返回块，置信 A）；ref_prom→context "model" 键的下游消费者属其余中间件（B2/B3 已登记 ParamValidate/Whitelist 族按 context "model" 取值，联动解读置信 B）。
2. Ref-Prom 头名的业务语义未追认（串坐标实证，命名不落）。

## 证据分级
E1 接口槽位（slot14/37/43）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""


def build_analysis(fid):
    m = {f[0]: f for f in FUNCS}
    body = {"FUNC-0xe49200": _A_49200, "FUNC-0xe49280": _A_49280,
            "FUNC-0xe486c0": _A_486C0, "FUNC-0xe48740": _A_48740,
            "FUNC-0xe4bb40": _A_4BB40, "FUNC-0xe4bbc0": _A_4BBC0,
            "FUNC-0xe52ec0": _A_52EC0, "FUNC-0xe52f40": _A_52F40,
            "FUNC-0xe53220": _A_53220, "FUNC-0xe53320": _A_53320}[fid]
    return (body.replace("__SRC__", m[fid][5])
                .replace("{{", "{").replace("}}", "}"))


def build_metadata(fid, T, art_ids, analysis_bytes):
    m = {f[0]: f for f in FUNCS}
    f = m[fid]
    d = f"analysis/function_reports/{fid}"
    files = {}
    for n in ("disassembly.asm", "pseudocode_ghidra.c"):
        p = f"{ROOT}/{d}/{n}"
        files[n] = {"size": os.path.getsize(p), "sha256": sha256(p)}
    files["analysis.md"] = {"size": len(analysis_bytes), "sha256": sha_bytes(analysis_bytes)}
    md = {
        "function_id": fid,
        "binary_id": "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd",
        "function_name": f[1],
        "entry_va": f[2],
        "end_va_exclusive": f[3],
        "instruction_count": f[4],
        "address_space": "VA, non-PIE imageBase 0x400000",
        "dwarf_source": f[5],
        "module_id": MODULE,
        "batch_id": BATCH,
        "session_id": SESSION,
        "role": f[7],
        "decompile_status": "OK (Ghidra 12.2)",
        "analysis_status": "F06_SEMANTIC_ANALYZED",
        "reconstruction_status": "R01_SOURCE_IDENTIFIED",
        "artifact_ids": art_ids,
        "inputs": {
            "disassembly_db": "v1.2 (frozen P05 input baseline; identity-pinned Ghidra project tpg_app.gpr)",
            "export_tool": "Ghidra 12.2 PUBLIC headless -process app -noanalysis -readOnly, script automation/exporters/ghidra_scripts/P06FunctionExport.java",
            "export_log": "ghidra_proj/export_p06_b6.log",
        },
        "files": files,
        "created_at": T,
    }
    return (json.dumps(md, ensure_ascii=False, indent=2) + "\n").encode("utf-8")


def build_evidence(fid, T, art_ids, ev_id):
    ev = {
        "function_id": fid,
        "session_id": SESSION,
        "batch_id": BATCH,
        "registered_evidence_ids": [ev_id, "EV-P06-016", "EV-P06-009"],
        "artifact_ids": art_ids,
        "entries": [
            {"claim": "asm/decompile 导出与 DB v1.2 边界一致（entry/end/instruction_count）；"
                      "反编译失败的函数（如有）如实登记（导出器标记文件）",
             "level": "E2", "source": "analysis/disassembly/db + Ghidra 12.2 read-only export",
             "confidence": "A", "verification_status": "VERIFIED"},
            {"claim": "语义结论见 analysis.md（证据坐标逐条给出）；接口/结构体/常量由 ELF 运行时元数据解码互证"
                      "（Context 槽位表 ART-P06-094 沿革）；与 P06-B5 已记录调用契约（checkApikeyLimitForImages "
                      "(m,c,Model,Samples/N/&1)）逐寄存器复核一致",
             "level": "E5", "source": "asm + decompiler + runtime type/interface metadata + DB call_edges + gopclntab",
             "confidence": "A", "verification_status": "VERIFIED"},
        ],
        "created_at": T,
    }
    return (json.dumps(ev, ensure_ascii=False, indent=2) + "\n").encode("utf-8")


def art_id(fi, i):
    return f"ART-P06-{ART_BASE + fi * 5 + i}"


def build_art_rows(T):
    rows = []
    for fi, (fid, name, entry, end, ninstr, src, dcok, role) in enumerate(FUNCS):
        d = f"analysis/function_reports/{fid}"
        descs = {t[0]: t[3] for t in ART_TYPES}
        for i, (n, typ, fmt, _d) in enumerate(ART_TYPES):
            rows.append((art_id(fi, i), fid, d + "/" + n, typ, fmt, descs[n]))
    rows.append((art_id(len(FUNCS), 0), "", SCRIPT_REL, "REGISTRATION_SCRIPT", "PYTHON",
                 "P06-B6 登记脚本（MOD-011 图片闭包族首批 10 函数：FreqLimitForImages/Generations/"
                 "StyleTransfer 三对 wrapper/func1+Proxy 链全 4 件（func1/func1.1 defer 延时打点/"
                 "checkApikeyLimitForProxies ref_prom 透传恒 200）；三 func1 与 B5 核心 "
                 "checkApikeyLimitForImages 调用契约逐寄存器落地（Model+Samples/Model+N/Model+&1）；"
                 "Generations 参数默认值块 7 项逐一坐标化；10/10 反编译成功 E5；登记纪律=写入前拒绝+"
                 "回滚验证+拒绝负测；生产事务载体：最终门禁在包络内+包络外零验证器；自带双形状自测/"
                 "结构自检/四类预检守卫）"))
    return rows


def append_art_rows(new_ar, T):
    for aid, fid, path, typ, fmt, desc in build_art_rows(T):
        p = f"{ROOT}/{path}"
        new_ar.append([aid, TASK, BATCH, fid, MODULE, typ, path, fmt,
                       str(os.path.getsize(p)), sha256(p),
                       "1", T, SESSION, desc, "VERIFIED",
                       "ART-P06-035;ART-P06-046" if fid == "" else ""])


def iso_ok(t):
    return t.endswith("Z") and len(t) == 20


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p06b6refusal-")
    try:
        subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                       stdout=open(os.path.join(td, "base.tar"), "wb"))
        subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
        _overlay_test_tree(td)
        sentinel_path = os.path.join(td, "analysis/function_reports/FUNC-0xe49200/analysis.md")
        os.makedirs(os.path.dirname(sentinel_path), exist_ok=True)
        sentinel = b"P06-B6 REFUSAL-TEST SENTINEL - must remain byte-identical\n"
        open(sentinel_path, "wb").write(sentinel)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-TEST FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRE-WRITE REFUSAL" in r.stderr, \
            f"REFUSAL-TEST FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        assert open(sentinel_path, "rb").read() == sentinel, "REFUSAL-TEST FAIL: sentinel bytes changed"
        for x in TOUCHED:
            assert open(os.path.join(td, x), "rb").read() == pre[x], \
                f"REFUSAL-TEST FAIL: TOUCHED file modified: {x}"
        print("REFUSAL-TEST PASS: pre-existing report target -> refused (non-zero exit, "
              "refusal message), sentinel bytes unchanged, all TOUCHED files untouched")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def run_test_rollback(T):
    td = tempfile.mkdtemp(prefix="p06b6rollback-")
    try:
        subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                       stdout=open(os.path.join(td, "base.tar"), "wb"))
        subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        base_counts = {x: len(base[x].splitlines()) for x in
                       ("tracking/csv/artifact_registry.csv",
                        "tracking/csv/evidence_registry.csv",
                        "tracking/csv/function_progress.csv",
                        "tracking/csv/batch_tasks.csv",
                        "tracking/csv/project_tasks.csv",
                        "tracking/csv/session_history.csv")}
        r1 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td, "--inject-final-gate"],
                            capture_output=True, text=True, cwd=td)
        assert r1.returncode != 0, "ROLLBACK-TEST FAIL: injected run exited 0"
        for x in TOUCHED:
            now = open(os.path.join(td, x), "rb").read()
            assert now == base[x], f"ROLLBACK-TEST FAIL: {x} not restored byte-identically"
        for rel in NEW_FILES:
            assert not os.path.exists(os.path.join(td, rel)), \
                f"ROLLBACK-TEST FAIL: generated file not removed: {rel}"
        for x, n in base_counts.items():
            assert len(open(os.path.join(td, x), "rb").read().splitlines()) == n, \
                f"ROLLBACK-TEST FAIL: row count changed: {x}"
        r2 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td], capture_output=True, text=True, cwd=td)
        assert r2.returncode == 0, f"ROLLBACK-TEST FAIL: retry failed: {r2.stderr[-600:]}"
        for rel in NEW_FILES + _export_inputs() + TOUCHED:
            prod = open(os.path.join(ROOT, rel), "rb").read()
            test = open(os.path.join(td, rel), "rb").read()
            if SNAP in rel:
                pj = json.loads(prod)
                tj = json.loads(test)
                pj.pop("root_used", None)
                tj.pop("root_used", None)
                assert pj == tj, f"ROLLBACK-TEST FAIL: snapshot diff: {rel}"
                continue
            if rel == REG:
                ra = list(csv.reader(test.replace(td.encode(), ROOT.encode()).decode().splitlines()))
                rb = list(csv.reader(prod.decode().splitlines()))
                assert len(ra) == len(rb), f"ROLLBACK-TEST FAIL: registry row count: {rel}"
                for i, (xa, xb) in enumerate(zip(ra, rb)):
                    if xa == xb:
                        continue
                    assert xa[0] == "ART-P06-036" and xb[0] == "ART-P06-036", \
                        f"ROLLBACK-TEST FAIL: registry row {i} differs (id={xa[0]})"
                    assert len(xa) == len(xb) == 16
                    for j in range(16):
                        if j in (8, 9):
                            continue
                        assert xa[j] == xb[j], \
                            f"ROLLBACK-TEST FAIL: registry 036 row col{j}: {xa[j]!r} vs {xb[j]!r}"
                continue
            if test != prod:
                test2 = test.replace(td.encode(), ROOT.encode())
                assert test2 == prod, \
                    f"ROLLBACK-TEST FAIL: changeset differs from production: {rel}"
        print("ROLLBACK-TEST PASS: injected final-gate failure rolled back every TOUCHED "
              "file byte-identically, removed generated files, preserved row counts; clean "
              "retry succeeded; changeset byte-equal to the production tree "
              "(root_used/path normalization only)")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def _overlay_test_tree(td):
    live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
    for rel, aid in OVERLAY_PINNED:
        row = live[aid]
        blob = open(os.path.join(ROOT, rel), "rb").read()
        if hashlib.sha256(blob).hexdigest() != row[9] or str(len(blob)) != row[8]:
            sys.exit(f"ROLLBACK-TEST FAIL: version pinning: {rel} does not match "
                     f"registry row {aid} (sha256/size)")
        dst = os.path.join(td, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        open(dst, "wb").write(blob)
    dst = os.path.join(td, SCRIPT_REL)
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    blob = open(os.path.abspath(__file__), "rb").read()
    row = live[art_id(len(FUNCS), 0)]
    if hashlib.sha256(blob).hexdigest() != row[9] or str(len(blob)) != row[8]:
        sys.exit(f"ROLLBACK-TEST FAIL: script overlay does not match its registry row "
                 f"{art_id(len(FUNCS), 0)} (sha256/size) — the executed bytes and the "
                 f"registered bytes must be identical (R16)")
    open(dst, "wb").write(blob)
    for fi, (fid, *_rest) in enumerate(FUNCS):
        for n in ("disassembly.asm", "pseudocode_ghidra.c"):
            rel = f"analysis/function_reports/{fid}/{n}"
            dst = os.path.join(td, rel)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            open(dst, "wb").write(open(os.path.join(ROOT, rel), "rb").read())


def _export_inputs():
    return [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
            for n in ("disassembly.asm", "pseudocode_ghidra.c")]


def main():
    global ROOT
    args = sys.argv[1:]
    if "--self-test" in args:
        _bad9 = ["ISSUE-X", "T", "t", "d", "P1", "LOW", "s", "r", "a"]
        try:
            assert_cols([["h"] * 17, _bad9], 17, "selftest-negative-9col-issue")
            sys.exit("SELF-TEST FAIL: 9-column issue row accepted")
        except SystemExit as e:
            if "col mismatch" not in str(e):
                raise
        _bad13 = ["S-X", "2026-01-01", "g", "P06", "b", "f", "w", "a", "0", "0", "i", "c", "n"]
        try:
            assert_cols([["h"] * 14, _bad13], 14, "selftest-negative-13col-session")
            sys.exit("SELF-TEST FAIL: 13-column session row accepted")
        except SystemExit as e:
            if "col mismatch" not in str(e):
                raise
        try:
            assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-positive-16col")
            assert_cols([["h"] * 14, ["ok"] * 14], 14, "selftest-positive-14col")
        except SystemExit as e:
            sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
        print("SELF-TEST PASS: production assert_cols rejects 9-col issue and "
              "13-col session rows, accepts well-formed rows")
        return
    if "--test-no-post-envelope-exit" in args:
        src = open(os.path.abspath(__file__), encoding="utf-8").read()
        tail = src.rsplit("# POST-ENVELOPE", 1)[1]
        if "subprocess.run" in tail:
            sys.exit("NO-POST-ENVELOPE-EXIT FAIL: a validator invocation exists after the transaction envelope")
        print("NO-POST-ENVELOPE-EXIT PASS: no validator invocation exists after the transaction envelope")
        return

    if "--root" in args:
        ROOT = args[args.index("--root") + 1]
        args = [a for i, a in enumerate(args)
                if a != "--root" and (i == 0 or args[i - 1] != "--root")]
    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit("usage: p06_b6_register.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert iso_ok(T), T
    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    if "--test-rollback" in args:
        run_test_rollback(T)
        return
    inject_gate = "--inject-final-gate" in args

    # ---- ONE-SHOT pre-flight: FOUR record classes, BEFORE any write ----
    _hits = []
    _bt0 = read_csv(f"{ROOT}/tracking/csv/batch_tasks.csv")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        _hits.append(f"batch_tasks: {BATCH}")
    _ar0 = read_csv(f"{ROOT}/{REG}")
    if any(r and r[0] == art_id(len(FUNCS), 0) for r in _ar0[1:]):
        _hits.append(f"artifact_registry: {art_id(len(FUNCS), 0)}")
    _pt0 = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    if any(r and r[0] == TASK for r in _pt0[1:]):
        _hits.append(f"project_tasks: {TASK}")
    _sh0 = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        _hits.append(f"session_history: {SESSION}")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")
    # ---- pre-write refusal ----
    _existing = [p for p in NEW_FILES if os.path.exists(f"{ROOT}/{p}")]
    if _existing:
        sys.exit("PRE-WRITE REFUSAL: generated report file(s) already exist (rollback can "
                 "only remove files this run created): " + "; ".join(_existing))

    # ================= Phase 1: read-only build =================
    for d in NEW_DIRS:
        os.makedirs(f"{ROOT}/{d}", exist_ok=True)  # dirs only; files refused above

    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry")
    final_rows = len(ar) - 1 + 51  # 50 report artifacts + script row

    it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    assert_cols(it, 17, "issue_tracker(pre)")  # zero new issues this batch

    ev = read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv")
    assert_cols(ev, 13, "evidence_registry(pre)")
    new_ev = [row[:] for row in ev]

    fp = read_csv(f"{ROOT}/tracking/csv/function_progress.csv")
    assert_cols(fp, 15, "function_progress(pre)")
    new_fp = [row[:] for row in fp]

    mt = read_csv(f"{ROOT}/tracking/csv/module_tasks.csv")
    assert_cols(mt, 14, "module_tasks(pre)")
    new_mt = [row[:] for row in mt]

    bt = read_csv(f"{ROOT}/tracking/csv/batch_tasks.csv")
    assert_cols(bt, 16, "batch_tasks(pre)")
    new_bt = [row[:] for row in bt]

    pt = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    assert_cols(pt, 15, "project_tasks(pre)")
    new_pt = [row[:] for row in pt]

    sh = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    assert_cols(sh, 14, "session_history(pre)")
    new_sh = [row[:] for row in sh]

    vr = read_csv(f"{ROOT}/tracking/csv/validation_results.csv")
    assert_cols(vr, 16, "validation_results(pre)")
    new_vr = [row[:] for row in vr]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == "VAL-P06-002"]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024）

    c = json.load(open(f"{ROOT}/tracking/session/session_checkpoint.json"))
    new_c = json.loads(json.dumps(c))
    new_m = json.loads(json.dumps(json.load(open(f"{ROOT}/config/project_manifest.json"))))

    # ---- report file contents (built read-only; writes in Phase 2) ----
    report_blobs = {}
    fids = [f[0] for f in FUNCS]
    for fi, fid in enumerate(fids):
        d = f"analysis/function_reports/{fid}"
        art_ids = {n: art_id(fi, i) for i, n in
                   enumerate(("disassembly.asm", "pseudocode_ghidra.c",
                              "analysis.md", "metadata.json", "evidence.json"))}
        analysis_bytes = (_HEADER.format(
            name=[x[1] for x in FUNCS if x[0] == fid][0].split(".")[-1],
            fid=fid).encode("utf-8") + build_analysis(fid).encode("utf-8"))
        for n in ("disassembly.asm", "pseudocode_ghidra.c"):
            report_blobs[f"{d}/{n}"] = open(f"{ROOT}/{d}/{n}", "rb").read()
        report_blobs[f"{d}/analysis.md"] = analysis_bytes
        report_blobs[f"{d}/metadata.json"] = build_metadata(fid, T, art_ids, analysis_bytes)
        report_blobs[f"{d}/evidence.json"] = build_evidence(fid, T, art_ids, EV_IDS[fi])

    # ---- evidence registry rows (this batch; zero-padded) ----
    ev_claims = {
        "FUNC-0xe49200": ("CALL_GRAPH", "E5", "original/app",
          "图片通用端点限流闭包工厂：newobject 0xfd86e0 {fn=0xe49280, m} 返回 HandlerFunc",
          "闭包型运行时解码 *struct{F uintptr; X0 *middleware.middleware}；func1 地址 0xe49280 写 [RAX]；"
          "m 捕获写屏障（0x22995e0 旗标→gcWriteBarrier2）；DB 直接调用边 0 条=接口值装配实证"),
        "FUNC-0xe49280": ("DATA_FLOW", "E5", "original/app",
          "图片通用端点限流闭包：body 保回填+ImagesText2ImgParam 绑定+B5 核心 checkApikeyLimitForImages(Model,Samples)",
          "三段 Request；ReadAll 错误忽略；NopCloserWriterTo/NopCloser 双分支（assertI2I2 io.WriterTo）；"
          "绑定错误→log.Error(err.Error, Mid)+Content-Type+AbortWithStatusJSON(400, "
          "OpenaiNotStreamErrorResponse{FormatInt(1001), codeText[1001]+:+请检查参数类型和必传参数 24B@0x11199dc})；"
          "成功→body 回填→CALL 0xe49ac0（RDI/RSI=Model，R8=[reply+0x60] Samples *int）→200 放行/"
          "否则 codeText[errCode]+:+reason 信封；ImagesText2ImgParam 15 字段解码"),
        "FUNC-0xe486c0": ("CALL_GRAPH", "E5", "original/app",
          "OpenAI 图片生成限流闭包工厂：同 0xfd86e0 形态，func1=0xe48740",
          "与 e49200 逐字节同构（仅 func1 地址）；0 直接边=接口值装配实证"),
        "FUNC-0xe48740": ("DATA_FLOW", "E5", "original/app",
          "OpenAI 图片生成限流闭包：骨架同 Images+参数默认值块 7 项+默认后 Marshal 回填 body",
          "默认值（nil 判+newobject+写屏障）：Model=dall-e-3 8B@0x10f564f/N=1/Quality=standard 8B@0x10f5657/"
          "Size=1024x1024 9B@0x10f6935/ResponseFormat=url 3B@0x10e98fe/Style=vivid 5B@0x10eeecc/User=空串"
          "（0xe4896b-0xe48bb1）；json.Marshal（0x521c60）结果整体回写 req.Body；"
          "CALL 0xe49ac0（Model 串+&N——R8=[reply+0x18]）；OpenaiImagesGenerationsParam 8 字段解码"),
        "FUNC-0xe4bb40": ("CALL_GRAPH", "E5", "original/app",
          "风格迁移限流闭包工厂：同 0xfd86e0 形态，func1=0xe4bbc0",
          "与 e49200 逐字节同构（仅 func1 地址）；0 直接边=接口值装配实证"),
        "FUNC-0xe4bbc0": ("DATA_FLOW", "E5", "original/app",
          "风格迁移限流闭包：骨架同 Images；无默认值块；Samples 传栈局部常量 &1",
          "ImagesStyleTransferParam 7 字段解码（无 Samples 字段）；0xe4c1cb `MOV [RSP+0x60],1`+0xe4c1fb "
          "`LEA R8,[RSP+0x60]`——单图计数传参；CALL 0xe49ac0（Model+&1）→同族 429 信封"),
        "FUNC-0xe52ec0": ("CALL_GRAPH", "E5", "original/app",
          "代理端点限流闭包工厂：同 0xfd86e0 形态，func1=0xe52f40",
          "与 e49200 逐字节同构（仅 func1 地址）；0 直接边=接口值装配实证"),
        "FUNC-0xe52f40": ("DATA_FLOW", "E5", "original/app",
          "代理端点限流闭包：open-coded defer 延时打点+checkApikeyLimitForProxies+同族信封",
          "time.Now（0x4d8300）捕获 3 词入 defer 闭包 {fn=0xe53220, t}；[RSP+0x3f] defer 旗标；"
          "CALL 0xe53320→CMP 0xc8 放行/否则 Content-Type+AbortWithStatusJSON(code, codeText[errCode]+:+reason)；"
          "双出口均内联运行 func1.1"),
        "FUNC-0xe53220": ("DATA_FLOW", "E5", "original/app",
          "defer 延时打点闭包：prom.LatencyLog(time.Since(t), FreqLimit, moderations_api)",
          "捕获 t；Now/Sub（0x4d8300/0x4d7c40 符号实证）；CALL 0xcf9c60（prometheus.(*prom).LatencyLog）——"
          "接收器=包级实例 @0x22623b0（紧邻 codeText@0x2262398，变量名不落）；标签串 9B@0x10f693e/"
          "15B@0x10fce10——Proxy 路径打 moderations_api 标签系源码复用痕迹（如实记录）"),
        "FUNC-0xe53320": ("DATA_FLOW", "E5", "original/app",
          "代理限流核心：ref_prom 透传 context，恒返 (200,0,\"\")",
          "URL.Query().Get(\"ref_prom\" 8B@0x10f5677)→空则 GetHeader(\"Ref-Prom\" 8B@0x10f567f)（slot14 @+0x88）"
          "→非空 c.Set(\"model\" 5B@0x10eeec2)（slot43 @+0x170，convTstring）；唯一返回块 (0xc8,0,\"\")——"
          "无阈值/无 Redis（与 v1/v2 图片核心对照）"),
    }
    for fi, fid in enumerate(fids):
        typ, lvl, srcf, claim, detail = ev_claims[fid]
        new_ev.append([EV_IDS[fi], fid, MODULE, typ, lvl, srcf,
                       f"analysis/function_reports/{fid}/ (asm 逐坐标+analysis.md)",
                       ";".join(art_id(fi, i) for i in range(5)),
                       f"{claim}：{detail}", "A", "VERIFIED", T,
                       "B5 核心契约落地（FUNC-0xe49ac0 (m,c,Model,Samples)——三 func1 调用形态逐寄存器复核）；"
                       "EV 编号沿用零填充惯例"])
    assert_cols(new_ev, 13, "evidence_registry(new)")

    # ---- function_progress rows ----
    fpid = {r[0]: i for i, r in enumerate(new_fp)}
    for fi, fid in enumerate(fids):
        i = fpid[fid]
        r = new_fp[i]
        assert r[1] == "F01_DISCOVERED" and r[2] == "R00_NOT_STARTED", (fid, r[1], r[2])
        r[1] = "F06_SEMANTIC_ANALYZED"
        r[2] = "R01_SOURCE_IDENTIFIED"
        r[9] = "ANALYSIS_VERIFIED"
        r[10] = SESSION
        r[11] = T
        r[13] = ";".join(art_id(fi, k) for k in range(5))
        r[14] = ("P06-B6：asm+伪代码（10/10 反编译成功）+类型/接口/常量 ELF 解码一致（E5）；"
                 "B5 核心 checkApikeyLimitForImages 调用契约三形态落地；R02+ 留 P07")
    assert_cols(new_fp, 15, "function_progress(new)")

    # ---- module_tasks MOD-011 ----
    mti = [i for i, r in enumerate(new_mt) if r and r[0] == MODULE]
    assert len(mti) == 1
    i = mti[0]
    assert new_mt[i][5] == "23", new_mt[i][5]
    new_mt[i][5] = "33"
    new_mt[i][13] = ("P06-B6/S-20261126-035：33/269 函数 F06_SEMANTIC_ANALYZED（B2 前缀族 8+五复杂核心 5+"
                     "已识别依赖 5+依赖闭合与限流核心 5+图片闭包族首批 10：FreqLimitForImages/Generations/"
                     "StyleTransfer 三对 wrapper/func1+Proxy 链 4 件）；middle_freq_limit.go 图片闭包族余量"
                     "（约 17 对+Moderations 链+AudioSpeech/Moderations 核心）与 ParamValidate 前缀族留后续"
                     "子批；P07 重建未开始故 IN_PROGRESS")
    assert_cols(new_mt, 14, "module_tasks(new)")

    # ---- batch_tasks P06-B6 ----
    new_bt.append([BATCH, MODULE, "MOD-011 图片闭包族首批（三对 wrapper/func1+Proxy 链）",
                   "adaptive_mini_batch_image_closure_family",
                   ";".join(fids), 10, "SMALL(26-511 指令；10/10 反编译成功)",
                   "P06-B5-R4", "1", "1", "COMPLETED", SESSION,
                   "analysis/disassembly/db v1.2(ART-P04-007..017);analysis/metadata/gin_core_interface_methods.json(ART-P06-094);tracking/csv/function_master.csv(ART-P02-001);ghidra_proj/tpg_app.gpr",
                   f"analysis/function_reports/FUNC-0xe486c0..FUNC-0xe53320(ART-P06-{ART_BASE}..ART-P06-{ART_BASE + 49});tracking/csv/function_progress.csv",
                   "10/10 asm+反编译三方一致；B5 核心 (m,c,Model,Samples/N/&1) 三形态逐寄存器落地；"
                   "Generations 默认值块 7 项坐标化；Proxy 链 defer 打点与 ref_prom 透传恒 200 实证；"
                   "双轨状态 F06+R01 落表",
                   "checkpoint 计划『P06-B5+』（R4 复审通过后启动）；图片闭包族余量与 Moderations/AudioSpeech "
                   "核心留后续子批"])
    assert_cols(new_bt, 16, "batch_tasks(new)")

    # ---- project_tasks P06-B6 ----
    new_pt.append([TASK, "P06", "P06-B6 MOD-011 图片闭包族首批语义分析（三对闭包+Proxy 链）",
                   "P06-B5-R4 复审通过后按 checkpoint 计划启动：FreqLimitForImages/Generations/StyleTransfer "
                   "三对 wrapper/func1+FreqLimitForProxy 链（func1/func1.1/checkApikeyLimitForProxies）；"
                   "10/10 反编译成功 E5",
                   "P06-B5", "", "COMPLETED", "AI", "",
                   "automation/scripts/p06_b6_register.py;ghidra_proj/export_p06_b6.log",
                   "automation/scripts/p06_b6_register.py;automation/validators/p06_registry_validation.json;analysis/function_reports/FUNC-0xe486c0..FUNC-0xe53320;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "10/10 asm+反编译三方一致；B5 核心契约三形态落地；Generations 默认值块坐标化；"
                   "036 v27 快照与本批提交树同步；记录时间==定点提交时间",
                   T, T,
                   f"ART-P06-{ART_BASE}..{ART_BASE + 49} 新登记；{ART_BASE + 50} 登记脚本；EV-P06-032..041；"
                   "function_progress 10 行 F06+R01；ART-P02-002 v9 重登记；module_tasks 33/269；ISSUE 零新增"])
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- session_history S-20261126-035 ----
    new_sh.append([SESSION, "2026-11-26",
                   "P06-B6 图片闭包族首批语义分析（三对闭包+Proxy 链）",
                   "P06", BATCH, ";".join(fids),
                   "P06-B5-R4 复审通过后按 checkpoint 计划启动：10 函数（26-511 指令；10/10 反编译成功）逐函数 "
                   "asm+伪代码精读。语义结论：四 wrapper 逐字节同构（newobject 0xfd86e0 {fn, m} 返回 HandlerFunc；"
                   "0 直接调用边=接口值装配实证）；三图片 func1 共享骨架（body 保回填 ReadAll/NopCloser WriterTo "
                   "双分支+ShouldBindJSON+log.Error(err.Error,Mid)+Content-Type+AbortWithStatusJSON(400,1001) "
                   "绑定错误信封+checkApikeyLimitForImages 调用+200 放行/超限 codeText 信封）——差异：Images 传 "
                   "(Model,Samples)、Generations 传 (Model,N) 且前置 7 项默认值块（dall-e-3/1/standard/"
                   "1024x1024/url/vivid/空 User）+默认后 json.Marshal 回填 body、StyleTransfer 传 (Model,&栈局部1)"
                   "无默认值块；Proxy func1 无 body/绑定、open-coded defer 延时打点（func1.1：prom.LatencyLog("
                   "time.Since(t), FreqLimit, moderations_api)——Proxy 路径打 moderations_api 标签系源码复用痕迹"
                   "如实记录）；checkApikeyLimitForProxies=URL.Query().Get(ref_prom)→GetHeader(Ref-Prom) 回退→"
                   "c.Set(model)→恒返 (200,0,\"\")（无阈值无 Redis）。类型解码：ImagesText2ImgParam 15 字段/"
                   "OpenaiImagesGenerationsParam 8 字段/ImagesStyleTransferParam 7 字段/OpenaiNotStreamError"
                   "Response 单 Error 字段/闭包型 0xfd86e0/middleware 14 字段全表。036 v27 快照在本批最终文件集"
                   "重生成",
                   "automation/scripts/p06_b6_register.py;ghidra_proj/export_p06_b6.log;analysis/function_reports/FUNC-0xe486c0..FUNC-0xe53320;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "0", "0", "ISSUE-P02-001(OPEN);ISSUE-P06-001..043(CLOSED)",
                   f"{ROOT}/tracking/session/session_checkpoint.json",
                   "P06-B6+：MOD-011 图片闭包族余量（约 17 对）+Moderations 链+AudioSpeech/Moderations 核心"
                   "（AGENTS §8 自适应子批；纪律沿用）；ParamValidate 前缀族与 P05-005 并行",
                   "复现命令：python3 automation/scripts/p06_b6_register.py --self-test 与 "
                   "--test-no-post-envelope-exit（应 PASS）；--test-refusal 与 --test-rollback（主检出，依赖 "
                   "git 历史，应 PASS）；git archive HEAD 干净副本运行验证器应 PASS；Ghidra 导出命令与日志见 "
                   "ghidra_proj/export_p06_b6.log；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"])
    assert_cols(new_sh, 14, "session_history(new)")

    # ---- checkpoint / manifest ----
    new_c["status"] = "P06_IN_PROGRESS"
    new_c["current_phase"] = "P06_IN_PROGRESS"
    new_c["last_session_id"] = SESSION
    new_c["last_completed_task_id"] = TASK
    new_c["current_batch_id"] = BATCH
    new_c["current_module_id"] = MODULE
    new_c["pending_task_ids"] = ["P05-005"]
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = ("P06-B6+：MOD-011 图片闭包族余量（约 17 对）+Moderations 链+AudioSpeech/"
     "Moderations 核心（AGENTS §8 自适应子批推进；登记脚本沿用写入前拒绝+回滚验证+拒绝负测纪律；"
     "EV 编号零填充惯例延续）；ParamValidate 前缀族；P05-005 行表回填并行")
    new_c["notes"] = (c.get("notes", "") +
     f" P06-B6（{SESSION}，2026-11-26）：图片闭包族首批 10 函数完成（10/10 反编译成功 E5）——三图片 func1 "
     f"骨架+差异（默认值块/Marshal 回填/栈局部 Samples）、Proxy 链 defer 打点与 ref_prom 透传恒 200 实证；"
     f"5 个类型全字段解码。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B6 ({SESSION}): image-closure family first tranche, 10 functions (10/10 decompiled OK, E5). "
     f"Three image func1 closures share one skeleton with per-endpoint differences (Generations defaults "
     f"7 fields then json.Marshal-rewrites the body; StyleTransfer passes a stack-local samples=&1); the "
     f"proxy chain adds an open-coded defer latency log (prom.LatencyLog(time.Since(t), FreqLimit, "
     f"moderations_api)) and checkApikeyLimitForProxies transparently forwards ref_prom into c.Set(\"model\") "
     f"and always returns 200. Five runtime types decoded in full.")

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    created = []
    try:
        # ---- Phase 2: write report files + registry + gate ----
        for rel, blob in report_blobs.items():
            p = f"{ROOT}/{rel}"
            if not os.path.exists(p):
                created.append(p)
            p06_txn.atomic_write(p, blob)
        new_ar = [row[:] for row in ar]
        append_art_rows(new_ar, T)  # sizes/sha computed post-write
        assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: commit remaining tracking files ----
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/evidence_registry.csv", p06_txn.rows_to_bytes(new_ev))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv"), 13, "evidence_registry(final)")
        fp_path = f"{ROOT}/tracking/csv/function_progress.csv"
        p06_txn.atomic_write(fp_path, p06_txn.rows_to_bytes(new_fp))
        assert_cols(read_csv(fp_path), 15, "function_progress(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/module_tasks.csv", p06_txn.rows_to_bytes(new_mt))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/module_tasks.csv"), 14, "module_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/batch_tasks.csv", p06_txn.rows_to_bytes(new_bt))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/batch_tasks.csv"), 16, "batch_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/project_tasks.csv", p06_txn.rows_to_bytes(new_pt))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/project_tasks.csv"), 15, "project_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/session_history.csv", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/session_history.csv"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/validation_results.csv", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/validation_results.csv"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/session/session_checkpoint.json",
                             json.dumps(new_c, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/config/project_manifest.json",
                             json.dumps(new_m, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")

        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r = new_ar[byid2["ART-P06-036"]]
        assert r[10] == "26", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "27"
        r[11] = T
        r[12] = SESSION
        r[13] = ("VAL-P06-002 验证记录（v27：P06-B6 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        fp_row = new_ar[byid2["ART-P02-002"]]
        assert fp_row[10] == "8", fp_row[10]
        fp_row[8] = str(os.path.getsize(fp_path))
        fp_row[9] = sha256(fp_path)
        fp_row[10] = "9"
        fp_row[11] = T
        fp_row[12] = SESSION
        fp_row[13] = ("28214 行 F01_DISCOVERED / R00_NOT_STARTED 起表；v9（P06-B6/S-20261126-035）："
                      "10 行图片闭包族首批（FreqLimitForImages/Generations/StyleTransfer 三对 wrapper/func1+"
                      "Proxy 链 func1/func1.1/checkApikeyLimitForProxies）升至 F06_SEMANTIC_ANALYZED/"
                      "R01_SOURCE_IDENTIFIED（MOD-011 累计 33 行 F06），sha/size 随写入重算")
        fp_row[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate_rc = 1  # test-only injection (R15 discipline: identical production code
        if not inject_gate:  # path; failure injected after all real-shaped writes)
            gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                                  capture_output=True, text=True)
            gate_rc = gate.returncode
            if gate_rc != 0:
                import tempfile
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b6gate-"), "gate.json")
                subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                                "--json-out", _dbg], capture_output=True, text=True)
                _det = ""
                try:
                    _j = json.load(open(_dbg, encoding="utf-8"))
                    _det = "\ndrift detail: " + json.dumps(_j.get("drift"))[:1600]
                except Exception:
                    pass
                sys.exit(f"FATAL: final gate failed (rc={gate_rc}); rolling back all files\n"
                         f"gate stdout: {gate.stdout[-400:]}{_det}\ngate stderr: {gate.stderr[-400:]}")
        if inject_gate:
            sys.exit("FATAL: final gate failure injected by --inject-final-gate (test mode); "
                     "rolling back all files")
    except BaseException:
        p06_txn.rollback(states)
        for p in created:  # only files this run created (R1-P2-3 / ISSUE-P06-036 lineage)
            try:
                os.unlink(p)
            except FileNotFoundError:
                pass
            d = os.path.dirname(p)
            if os.path.isdir(d) and not os.listdir(d):
                os.rmdir(d)
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY (no validator invocation allowed
    # here — structurally asserted by --test-no-post-envelope-exit)
    print("OK P06-B6 records written with anchor", T)


if __name__ == "__main__":
    main()
