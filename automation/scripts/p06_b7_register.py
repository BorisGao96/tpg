#!/usr/bin/env python3
"""P06-B7 registration: MOD-011 audio-speech pair/core + moderations chain (7 fns).

Batch scope (AGENTS §8 adaptive mini-batch; checkpoint plan "P06-B6+", review
pre-authorized continuation after P06-B6-R1): the FreqLimitForAudioSpeech
wrapper/func1 pair (e57a20/e57aa0) + its core checkApikeyLimitForAudioSpeech
(e4ab00, 692 instrs), and the complete FreqLimitForModerations chain
(e53400/e53480/e53760) + core checkApikeyLimitForModerations (e53860, 596
instrs, self-contained body/bind). 7/7 decompiled OK (E5 three-way).
Family contrasts recorded honestly: GetKeyInfo error continues-with-defaults
(audio: 1000/12000000) vs aborts-500 (moderations); token-over-limit paths
(audio: TokenLimit/ReqLimit prom + GetImageType reuse traces + Sprintf log;
moderations: direct return, no log); both cores carry the empty-string guard
and slot-mapped min() pairs (B5-R2/R3/R4 discipline).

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
SESSION = "S-20261126-037"
BATCH = "P06-B7"
TASK = "P06-B7"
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
    ("FUNC-0xe57a20", "app/internal/router/middleware.(*middleware).FreqLimitForAudioSpeech",
     "0xe57a20", "0xe57a81", 26, "middle_freq_limit.go:1485", True,
     "语音合成限流闭包工厂（同族 0xfd86e0 形态，func1=0xe57aa0）"),
    ("FUNC-0xe57aa0", "app/internal/router/middleware.(*middleware).FreqLimitForAudioSpeech.func1",
     "0xe57aa0", "0xe582e0", 381, "middle_freq_limit.go:1486", True,
     "语音合成限流闭包（B6 图片骨架+AudioSpeechParam 绑定+checkApikeyLimitForAudioSpeech(Model,Input) 双串调用）"),
    ("FUNC-0xe4ab00", "app/internal/router/middleware.(*middleware).checkApikeyLimitForAudioSpeech",
     "0xe4ab00", "0xe4bb3a", 692, "middle_freq_limit.go:562", True,
     "语音合成限流核心（countrunes(input)→prompt_tokens；GetKeyInfo 错误不中止携默认 1000/12000000；"
     "白名单步长 0x20；status 空串守卫 miss 跳过解析折算；TokenLimit/ReqLimit 前缀打点+GetImageType 复用痕迹）"),
    ("FUNC-0xe53400", "app/internal/router/middleware.(*middleware).FreqLimitForModerations",
     "0xe53400", "0xe53461", 26, "middle_freq_limit.go:1167", True,
     "内容审核限流闭包工厂（同族形态，func1=0xe53480）"),
    ("FUNC-0xe53480", "app/internal/router/middleware.(*middleware).FreqLimitForModerations.func1",
     "0xe53480", "0xe53753", 129, "middle_freq_limit.go:1168", True,
     "内容审核限流闭包（Proxy 形态：defer 延时打点+checkApikeyLimitForModerations+同族信封）"),
    ("FUNC-0xe53760", "app/internal/router/middleware.(*middleware).FreqLimitForModerations.func1.1",
     "0xe53760", "0xe53851", 43, "middle_freq_limit.go:1170", True,
     "defer 延时打点闭包（LatencyLog(d, FreqLimit, moderations_api)——本链即 moderations，标签合法）"),
    ("FUNC-0xe53860", "app/internal/router/middleware.(*middleware).checkApikeyLimitForModerations",
     "0xe53860", "0xe544c7", 596, "middle_freq_limit.go:1192", True,
     "内容审核限流核心（自含 body/bind+Model 默认 360gpt-turbo-riskdetection+Input []string 拼接 countrunes；"
     "GetKeyInfo 错误中止 (500,errCode,codeText)——与 audio 对照；默认 100/120000；token 超限直返无日志）"),
]
NEW_DIRS = [f"analysis/function_reports/{f[0]}" for f in FUNCS]
NEW_FILES = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
             for n in ("analysis.md", "metadata.json", "evidence.json")]
ART_TYPES = [("disassembly.asm", "DISASSEMBLY", "ASM", "Ghidra 12.2 listing 导出（E2）"),
             ("pseudocode_ghidra.c", "PSEUDOCODE", "C", "Ghidra 12.2 反编译输出（E2，非源码真相）"),
             ("analysis.md", "FUNCTION_ANALYSIS", "MD", "P06-B7 语义分析报告"),
             ("metadata.json", "FUNCTION_REPORT_METADATA", "JSON", "函数报告元数据（边界/来源/输入钉扎/文件哈希）"),
             ("evidence.json", "FUNCTION_EVIDENCE", "JSON", "函数级证据登记")]
ART_BASE = 233
EV_IDS = [f"EV-P06-{42+i:03d}" for i in range(7)]  # zero-padded (convention)
SCRIPT_REL = "automation/scripts/p06_b7_register.py"
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "1e76148ed59405d87edca84ec3500bc76513a002"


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

_A_57A20 = """# FUNC-0xe57a20 — `middleware.(*middleware).FreqLimitForAudioSpeech`（语音合成限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForAudioSpeech() core.HandlerFunc` |
| 源位 | __SRC__（DWARF） |
| 指令数 | 26（entry 0xe57a20，body_end(excl) 0xe57a81，97B） |
| 调用方 | DB 直接调用边 0 条——wrapper 以 HandlerFunc 接口值参与中间件装配（B6 同族实证形态） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) FreqLimitForAudioSpeech() core.HandlerFunc {{
    return func(c core.Context) {{ … }}     // func1 = FUNC-0xe57aa0
}}
```
- 0xe57a33 `LEA RAX,[0xfd86e0]`（同族闭包型）+newobject；0xe57a3f `LEA RCX,[0xe57aa0]` 写 [RAX]；
  m 捕获 [RAX+0x8]（写屏障同族）。与 B6 四 wrapper 逐字节同构（仅 func1 地址不同）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| func1 装配 | 0xe57a3f `LEA RCX,[0xe57aa0]`→`MOV [RAX],RCX` |
| 闭包类型 | 0xe57a33 `LEA RAX,[0xfd86e0]` |

## 未决问题（置信声明）
1. 同 B6 wrapper 未决 1（装配点属余批，0 直接边实证）。

## 证据分级
E1 闭包型；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
"""

_A_57AA0 = """# FUNC-0xe57aa0 — `middleware.(*middleware).FreqLimitForAudioSpeech.func1`（语音合成限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 B6 图片 func1） |
| 源位 | __SRC__（DWARF） |
| 指令数 | 381（entry 0xe57aa0，body_end(excl) 0xe582e0，2112B） |
| 调用方 | wrapper FUNC-0xe57a20；调用目标 checkApikeyLimitForAudioSpeech（FUNC-0xe4ab00 @0xe580c6 直呼） |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架=FUNC-0xe49280，差异=①AudioSpeechParam②无默认值块③核心调用带 (Model, Input) 双串）
```go
func(c core.Context) {{
    req := c.Request(); var bodyBytes []byte
    if req.Body != nil {{ bodyBytes, _ = io.ReadAll(io.Reader(req.Body)) }}       // 同族坐标形态
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))            // WriterTo 双分支同构
    reply := &audio_service_entity.AudioSpeechParam{{}}                             // newobject 0x1088f80（9 字段已解码）
    if err := c.ShouldBindJSON(reply); err != nil {{
        log.Error(c, err.Error(), c.Mid())
        h := c.ResponseWriter().Header()
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{{"application/json; charset=utf-8"}}
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{{Error:{{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」}}}})
        return
    }}
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    httpCode, errCode, reason := m.checkApikeyLimitForAudioSpeech(c, *reply.Model, *reply.Input)
                                                                    // 0xe5809f-0xe580ae：RDI=[reply]/RSI=[+0x8]（Model 串）；
                                                                    // R8=[+0x10]/R9=[+0x18]（Input 串）@0xe580c6
    if httpCode == 200 {{ return }}                                 // 同族 CMP 0xc8
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{{"application/json; charset=utf-8"}}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{{Error:{{FormatInt(errCode), codeText[errCode]+":"+reason}}}})
}}
```
- AudioSpeechParam（0x1088f80 运行时解码 9 字段）：Model(@0x0)/Input(@0x10)（2×*string）/Gender(@0x20 *string)/
  Voice(@0x30 *int)/SampleRate(@0x38 *int)/Volume(@0x40 *f64)/Speed(@0x48 *f64)/SafetyChecker(@0x50 *bool)/
  ResponseFormat(@0x58 *string)。无默认值块/Marshal 回填（与 Generations 对照，asm 缺省核对）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 同族形态（型 0xf15720 @0xe57caa） |
| 核心调用 | 0xe5809f `MOV RDI,[reply]`/`RSI=[+0x8]`/`R8=[+0x10]`/`R9=[+0x18]`；0xe580c6 `CALL 0xe4ab00` |
| 放行 | 同族 `CMP RAX,0xc8` |

## 未决问题（置信声明）
1. 双串传参 (Model, Input) 与核心签名 (m, c, string, string) 逐寄存器一致（DWARF 原型互证，置信 A）。
2. 无默认值块/Marshal 回填（asm 缺省核对，置信 A）。

## 证据分级
E1 类型（AudioSpeechParam 9 字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

_A_4AB00 = """# FUNC-0xe4ab00 — `middleware.(*middleware).checkApikeyLimitForAudioSpeech`（语音合成限流核心）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkApikeyLimitForAudioSpeech(c core.Context, model string, input string) (httpCode int, errCode int, reason string)`（DWARF 原型） |
| 源位 | __SRC__（DWARF） |
| 指令数 | 692（entry 0xe4ab00，body_end(excl) 0xe4bb3a，4154B） |
| 调用方 | FUNC-0xe57aa0 @0xe580c6 |

## 语义（伪源码重建；反编译可用，三方一致 E5；与 B3 ForEvaluate/v1 图片同族但有三点独有差异）
```go
func (m *middleware) checkApikeyLimitForAudioSpeech(c core.Context, model, input string) (int, int, string) {{
    apiKey := intid.ApiKeyString(c)
    promptTokens := runtime.countrunes(input)                       // 输入文本 rune 数（0xe4ac?? countrunes）
    c.Set("prompt_tokens", promptTokens)                            // slot43 @+0x170（0xe4ab9f）
    keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey)   // itab fun[0]@+0x18（0xe4abfb 装载）
    rpm, tpm := 1000, 12000000                                      // 默认双阈值（错误/无匹配均落此）
    if err == nil {{
        for _, am := range keyInfo.模型白名单 {{                      // 白名单扫描 0xe4ba10-0xe4bad7：步长 0x20
            if am.Name == model {{ rpm, tpm = am.RPM, am.TPM; break }}   // （0xe4ba48 ADD RDX,0x20；memequal 0x407780@0xe4ba94）
        }}                                                           // 出口 JMP 0xe4aee6（0xe4bad7/0xe4bae6）
    }} else {{
        prometheus.QpsCountLog(prometheus.Wrapper)                  // ★ GetKeyInfo 错误不中止：打点
        b, _ := json.Marshal(keyInfo)                                // Marshal(KeyInfoResponse 型 0x1af1990)
        log.NewLogger(c).log("admManageApi_GetKeyInfo_response", "model", model, "err", err…, "errCode", errCode)
        rpm, tpm = 1000, 12000000                                    // 0xe4aedc EAX=0x3e8/0xe4aee1 ECX=0xb71b00
    }}                                                               // →落入 0xe4aee6 主路径（与 Moderations 的中止策略对照）
    admQid := strconv.FormatInt(intid.AdmQidInt(c), 10)
    now := 时间取整（time.Now wall 符号分支+0xdd7b17f80；unix=now-0x5e4dfc14c2e60000 取整）
    statusKey := model + "_" + admQid + "_status"                    // concatstring4（"_status" 7B@0x10f3cd5）
    v, _ := m.cache.Get(statusKey)                                   // fun[6]@+0x48（0xe4b000）
    adjRpm, adjTpm := rpm, tpm
    if len(v) != 0 {{                                                // ★ 空串守卫：0xe4b003 TEST RBX,RBX+0xe4b006 JNZ 0xe4b02c
        parts := strings.Split(v, "_")                               // 0xe4b042 genSplit（panicIndex JBE 0xe4ba3e）
        rpm0, tpm0, ts0 = ParseInt(parts[0/1/2])                     // 0xe4b074/0xe4b0ad/0xe4b0ec
        elapsed := (now - ts0) + 0xa1b203eb3d1a0000                  // 浮点折算（÷1e9 float 形态）
        adjRpm = min(rpm, rpm0 + rpm·elapsed); adjTpm = min(tpm, tpm0 + tpm·elapsed)
    }} else {{
        rpm0, tpm0, ts0 = 0, 0, 0                                    // 0xe4b008-0xe4b027：寄存器清零+取预存配置
        adjRpm, adjTpm = rpm, tpm                                    // RSI=[RSP+0xe0]/R9=[RSP+0xc8]→JMP 0xe4b1bb 汇合
    }}                                                               // （miss 跳过解析与折算——B5-R3 同族控制流）
    // 汇合后 min 收尾：0xe4b1ad CMOVG RSI,RDI（adjRpm）/0xe4b1b1-b7 CMP R9,RDX+CMOVG R9,RDX（adjTpm）
    if adjRpm > 0 {{                                                 // 0xe4b1eb TEST RSI,RSI+0xe4b1ee JLE 0xe4b6c7（≤0→次数路径）
        if promptTokens <= adjTpm {{                                  // 0xe4b1f4 RDX=[RSP+0xd0]+0xe4b200 CMP RDX,R9
                                                                     // +0xe4b203 JLE 0xe4b564（≤→放行块）
            status 回写：FormatInt(adjRpm-1)/FormatInt(adjTpm-promptTokens)/FormatInt(ts)（concatstring5 三段）
            m.cache.Set(statusKey, newStatus, 60000000000)           // TTL 0xdf8475800 @0xe4b693（60s）
            return 200, 0, ""
        }}
        if adjRpm > 0 {{                                              // 0xe4b209 TEST RSI+0xe4b20c JLE 0xe4b6c7（内层复检）
            prometheus.QpsCountLog(1.0, "TokenLimit"+intid.ApiKeyNameString(c))   // 前缀 10B@0x10f7c64
            logger := log.NewLogger(c)
            imgType := images_service.GetImageType(c)                // ★ 音频核心复用 images_service（复用痕迹如实记录）
            logger.log(imgType, fmt.Sprintf(" audio hit minute token limit reqCountLeft:%d,…(7 参)", …))   // 133B 格式串
            return 429, 1005, "api-key请求token数超出分钟限制"        // 39B@0x111e218
        }}
    }}
    prometheus.QpsCountLog(1.0, "ReqLimit"+intid.ApiKeyNameString(c))   // 前缀 8B@0x10f5667
    logger := log.NewLogger(c); imgType := images_service.GetImageType(c)
    logger.log(imgType, fmt.Sprintf(…))
    return 429, 1005, "api-key请求次数超出分钟限制"                  // 37B@0x111b260
}}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| token 判据 | countrunes(input)（伪代码+convT64 装箱）→ c.Set("prompt_tokens")（0xe4ab9f，slot43） |
| GetKeyInfo 错误策略 | 错误块 0xe4ae5c-0xe4aedc（Marshal+zap log@0xad58c0+默认 0xe4aedc/0xe4aee1）落入 0xe4aee6——不中止 |
| 白名单 | 0xe4ba48 `ADD RDX,0x20`；0xe4ba94 memequal（0x407780）；出口 0xe4bad7/0xe4bae6 |
| 空串守卫 | 0xe4b003 `TEST RBX,RBX`+0xe4b006 `JNZ 0xe4b02c`；miss 0xe4b008-0xe4b027 清零取配置→`JMP 0xe4b1bb` |
| 判定链 | 0xe4b1eb/JLE 0xe4b6c7（次数）；0xe4b200 `CMP RDX,R9`+JLE 0xe4b564（放行）；0xe4b20c（内层复检） |
| 超限文案 | token 39B@0x111e218；次数 37B@0x111b260；TTL 0xdf8475800@0xe4b693 |
| 打点前缀 | "TokenLimit" 10B@0x10f7c64；"ReqLimit" 8B@0x10f5667（+ApiKeyNameString） |

## 未决问题（置信声明）
1. GetKeyInfo 错误不中止策略为 asm 实证（错误块尾直落主路径、无 500 返回——全函数仅 3 个返回点：200/429/429，置信 A）。
2. GetImageType 复用痕迹（音频核心引用 images_service，伪代码+符号互证，置信 A；业务意图未追认）。
3. 白名单条目布局 {{name string, rpm int, tpm int}} 步长 0x20（与 B3 e46ea0 同构；字段命名由扫描/取值用法互证，置信 B）。

## 证据分级
E1 类型/接口（slot43/43、白名单布局）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

_A_53400 = """# FUNC-0xe53400 — `middleware.(*middleware).FreqLimitForModerations`（内容审核限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForModerations() core.HandlerFunc` |
| 源位 | __SRC__（DWARF） |
| 指令数 | 26（entry 0xe53400，body_end(excl) 0xe53461，97B） |
| 调用方 | 同 B6 wrapper（0 直接边，间接装配） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) FreqLimitForModerations() core.HandlerFunc {{
    return func(c core.Context) {{ … }}     // func1 = FUNC-0xe53480
}}
```
- 0xe53413 `LEA RAX,[0xfd86e0]`+newobject；0xe5341f `LEA RCX,[0xe53480]` 写 [RAX]；m 捕获。
  与 B6 四 wrapper 逐字节同构（仅 func1 地址不同）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| func1 装配 | 0xe5341f `LEA RCX,[0xe53480]`→`MOV [RAX],RCX` |
| 闭包类型 | 0xe53413 `LEA RAX,[0xfd86e0]` |

## 未决问题（置信声明）
1. 同 B6 wrapper 未决 1。

## 证据分级
E1 闭包型；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
"""

_A_53480 = """# FUNC-0xe53480 — `middleware.(*middleware).FreqLimitForModerations.func1`（内容审核限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 B6） |
| 源位 | __SRC__（DWARF） |
| 指令数 | 129（entry 0xe53480，body_end(excl) 0xe53753，736B） |
| 调用方 | wrapper FUNC-0xe53400；调用目标 checkApikeyLimitForModerations（FUNC-0xe53860 @0xe5352a 直呼）与 func1.1（defer） |

## 语义（伪源码重建；反编译可用，三方一致 E5；形态=Proxy func1（无 body/绑定；open-coded defer 延时打点）——审核核心自带绑定）
```go
func(c core.Context) {{
    t := time.Now()                                                  // 同 e52f40（0x4d8300）
    defer func() {{ prom.LatencyLog(time.Since(t), "FreqLimit", "moderations_api") }}()   // func1.1=0xe53760
    if code, errCode, reason := m.checkApikeyLimitForModerations(c); code != 200 {{
                                                                    // 0xe5352a `CALL 0xe53860`（RAX=m/RBX=c.itab/RCX=c.data）
        h := c.ResponseWriter().Header()
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{{"application/json; charset=utf-8"}}
        c.AbortWithStatusJSON(code, OpenaiNotStreamErrorResponse{{Error:{{FormatInt(errCode), codeText[errCode]+":"+reason}}}})
    }}                                                               // 双出口均运行 defer（同 e52f40 形态）
}}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| defer 闭包 | 同 e52f40 形态（{fn=0xe53760, t 捕获}；[RSP+0x3f] 旗标） |
| 核心调用 | 0xe5352a `CALL 0xe53860`；同族 `CMP RAX,0xc8` |
| 信封 | 同族 Content-Type+AbortWithStatusJSON（型 0xfc75a0 @0xe536e9） |

## 未决问题（置信声明）
1. 与 Proxy func1 逐字节同构差异仅核心目标与 defer 闭包地址（asm 核对，置信 A）。

## 证据分级
E1 闭包/defer 形态；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

_A_53760 = """# FUNC-0xe53760 — `middleware.(*middleware).FreqLimitForModerations.func1.1`（defer 延时打点闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func()`（闭包：捕获 t 3 词） |
| 源位 | __SRC__（DWARF） |
| 指令数 | 43（entry 0xe53760，body_end(excl) 0xe53851，241B） |
| 调用方 | FUNC-0xe53480（defer 内联调用） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func() {{
    d := time.Since(t)                                   // Now（0x4d8300）+Sub（0x4d7c40）同 e53220
    prom.LatencyLog(d, "FreqLimit", "moderations_api")    // CALL 0xcf9c60；本链即 moderations——标签合法
}}                                                        // 标签 "FreqLimit" 9B@0x10f693e（0xe537da）/
                                                          // "moderations_api" 15B@0x10fce10（0xe537ef）
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 打点调用 | 0xe537da/0xe537ef 标签；CALL 0xcf9c60（prometheus.(*prom).LatencyLog）；prom 实例 @0x22623b0（同 e53220） |

## 未决问题（置信声明）
1. 与 Proxy func1.1 同构（标签串相同——本链即 moderations，非复用痕迹；置信 A）。
2. prom 全局 @0x22623b0 变量名不落（同 e53220 未决 1）。

## 证据分级
E1 闭包捕获；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

_A_53860 = """# FUNC-0xe53860 — `middleware.(*middleware).checkApikeyLimitForModerations`（内容审核限流核心：自含绑定）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkApikeyLimitForModerations(c core.Context) (httpCode int, errCode int, reason string)`（func1 仅传 c——绑定在核心内部完成，与 audio 双串形态对照） |
| 源位 | __SRC__（DWARF） |
| 指令数 | 596（entry 0xe53860，body_end(excl) 0xe544c7，3191B） |
| 调用方 | FUNC-0xe53480 @0xe5352a |

## 语义（伪源码重建；反编译可用，三方一致 E5；=audio 核心骨架+自含 body/bind+三处策略差异）
```go
func (m *middleware) checkApikeyLimitForModerations(c core.Context) (int, int, string) {{
    req := c.Request(); var bodyBytes []byte
    if req.Body != nil {{ bodyBytes, _ = io.ReadAll(io.Reader(req.Body)) }}        // 核心**自含** body 保回填
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))             // WriterTo 双分支同构
    reply := &moderations_service.ModerationsParam{{}}                              // newobject；6 字段已解码
    if err := c.ShouldBindJSON(reply); err != nil {{                                // slot50 @+0x1a8（0xe53a66；型 0xf15fe0 @0xe53a6d）
        log.Error(c, err.Error(), c.Mid())
        return 400, 1001, "请检查参数类型和必传参数"                                 // 24B@0x11199dc
    }}
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))             // 二次回填
    if reply.Model == "" {{ reply.Model = "360gpt-turbo-riskdetection" }}           // 默认 26B@0x110b161
    c.Set("model", reply.Model)                                                     // 0xe53d2d（"model" 5B@0x10eeec2）
    keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, intid.ApiKeyString(c))
    if err != nil {{                                                                 // ★ 与 audio 对照：中止
        return 500, errCode, codeText[errCode]                                      // mapaccess1_fast64（0x2262398）
    }}
    rpm, tpm := 100, 120000                                                         // 白名单无匹配默认：0xe53f1d EAX=0x64/0xe53f22 ECX=0x1d4c0
    for _, am := range keyInfo.模型白名单 {{ if am.Name == reply.Model {{ rpm, tpm = am.RPM, am.TPM; break }} }}   // memequal 0x407780@0xe53ee0
    promptTokens := runtime.countrunes(strings.Join(reply.Input, ""))               // Input []string 拼接后 rune 数
    c.Set("prompt_tokens", promptTokens)                                            // slot43
    now := 时间取整（同族）；statusKey := reply.Model + "_" + admQid + "_status"      // concatstring4
    v, _ := m.cache.Get(statusKey)
    adjRpm, adjTpm := rpm, tpm
    if len(v) != 0 {{                                                                // ★ 空串守卫：0xe54116 TEST RBX+0xe54119 JNZ 0xe54130
        parts := strings.Split(v, "_")                                               // 0xe54146（panicIndex 0xe54493/0xe54486/0xe54479）
        rpm0, tpm0, ts0 = ParseInt(parts[0/1/2])                                     // 0xe54178/0xe541b1/0xe541ec
        elapsed := now - ts0                                                         // 0xe541f9 SUB
        adjRpm = min(rpm, rpm0 + rpm·elapsed/1e9); adjTpm = min(tpm, tpm0 + tpm·elapsed/1e9)   // 浮点折算 0xe5420c-0xe54296
    }} else {{                                                                        // miss：0xe5411b-0xe5412b 取预存配置→JMP 0xe542b2
        adjRpm, adjTpm = rpm, tpm                                                     // （跳过解析与折算——B5-R3 同族控制流）
    }}                                                                                // min 收尾 CMOVG 0xe542a4-0xe542ae
    if adjRpm > 0 {{                                                                 // 0xe542b2 TEST RCX+0xe542b5 JLE 0xe5445a（次数）
        if promptTokens <= adjTpm {{                                                  // 0xe542c3 CMP RDX,RSI+0xe542c6 JLE 0xe542f0（放行）
            status 回写：FormatInt(adjRpm-1)/FormatInt(adjTpm-promptTokens)/FormatInt(ts)（concatstring5）
            m.cache.Set(statusKey, newStatus, 60000000000)                            // TTL 0xdf8475800 @0xe54426（fun[12]@+0x78）
            return 200, 0, ""
        }}
        if adjRpm > 0 {{ return 429, 1005, "api-key请求token数超出分钟限制" }}        // 0xe542c8 内层复检；token 超限**直接返回**
    }}                                                                                // （39B@0x111e218 @0xe542d1——无日志/打点，与 audio 对照）
    return 429, 1005, "api-key请求次数超出分钟限制"                                  // 0xe5445a（37B@0x111b260）
}}
```
- ModerationsParam（struct@0x1068320 运行时解码 6 字段）：Model(@0x0 *string)/Input(@0x10 *[]string)/
  User(@0x28 *string)/Scene(@0x38 *string)/SecurityLevel(@0x48 *int)/SafetyScope(@0x50 *[]int)。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 0xe53a66 `[c.itab+0x1a8]`（slot50）；型 0xf15fe0 @0xe53a6d |
| Model 默认+Set | "360gpt-turbo-riskdetection" 26B@0x110b161；0xe53d2d Set（"model" 5B@0x10eeec2） |
| GetKeyInfo 中止 | err→(500, errCode, codeText[errCode])（伪代码+mapaccess1_fast64）——与 audio 不中止对照 |
| 白名单默认 | 0xe53f1d `MOV EAX,0x64`/0xe53f22 `MOV ECX,0x1d4c0`；memequal 0x407780@0xe53ee0 |
| 空串守卫 | 0xe54116 `TEST RBX,RBX`+0xe54119 `JNZ 0xe54130`；miss 0xe5411b-0xe5412b→`JMP 0xe542b2` |
| 判定链 | 0xe542b2/JLE 0xe5445a（次数）；0xe542c3 `CMP RDX,RSI`+JLE 0xe542f0（放行）；0xe542c8 内层；token 超限直返 0xe542d1 |
| 放行回写 | 0xe542f8 FormatInt(adjRpm-1)；TTL 0xdf8475800 @0xe54426；返回 0xe54445 |

## 未决问题（置信声明）
1. GetKeyInfo 中止 vs audio 不中止：两核心策略并存（各自 asm 实证，置信 A）。
2. token 超限直返无日志（0xe542d1-0xe542ef 无 QpsCountLog/NewLogger——与 audio 的打点+Sprintf 对照；asm 缺省核对，置信 A）。
3. 白名单条目布局同 audio（{{name,rpm,tpm}}；置信 B 同 audio 未决 3）。

## 证据分级
E1 类型（ModerationsParam 6 字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

def build_analysis(fid):
    m = {f[0]: f for f in FUNCS}
    body = {"FUNC-0xe57a20": _A_57A20, "FUNC-0xe57aa0": _A_57AA0,
            "FUNC-0xe4ab00": _A_4AB00, "FUNC-0xe53400": _A_53400,
            "FUNC-0xe53480": _A_53480, "FUNC-0xe53760": _A_53760,
            "FUNC-0xe53860": _A_53860}[fid]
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
            "export_log": "ghidra_proj/export_p06_b7.log",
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
                 "P06-B7 登记脚本（MOD-011 语音合成对/核心+审核链 7 函数：FreqLimitForAudioSpeech 对+核心 692 指令"
                 "（countrunes(input) 判据/GetKeyInfo 错误不中止携默认 1000/12000000/空串守卫 miss 跳过解析折算/"
                 "TokenLimit-ReqLimit 打点+GetImageType 复用痕迹）+FreqLimitForModerations 链全 4 件（func1 Proxy "
                 "形态 defer 打点/func1.1 标签合法/核心自含 body/bind+Model 默认 360gpt-turbo-riskdetection+"
                 "Input []string 拼接 countrunes/GetKeyInfo 中止 500 与 audio 对照/token 超限直返与 audio 对照）；"
                 "7/7 反编译成功 E5；两核心判定链/空串守卫/槽位映射按 B5-R2/R3/R4 纪律逐一 asm 钉扎；登记纪律="
                 "写入前拒绝+回滚验证+拒绝负测；生产事务载体：最终门禁在包络内+包络外零验证器；自带双形状自测/"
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
    td = tempfile.mkdtemp(prefix="p06b7refusal-")
    try:
        subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                       stdout=open(os.path.join(td, "base.tar"), "wb"))
        subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
        _overlay_test_tree(td)
        sentinel_path = os.path.join(td, "analysis/function_reports/FUNC-0xe57a20/analysis.md")
        os.makedirs(os.path.dirname(sentinel_path), exist_ok=True)
        sentinel = b"P06-B7 REFUSAL-TEST SENTINEL - must remain byte-identical\n"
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
    td = tempfile.mkdtemp(prefix="p06b7rollback-")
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
        sys.exit("usage: p06_b7_register.py <ANCHOR_ISO8601Z>")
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
    final_rows = len(ar) - 1 + 36  # 35 report artifacts + script row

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
        "FUNC-0xe57a20": ("CALL_GRAPH", "E5", "original/app",
          "语音合成限流闭包工厂：同族 0xfd86e0 形态，func1=0xe57aa0",
          "与 B6 wrapper 逐字节同构（仅 func1 地址）；0 直接边=接口值装配实证"),
        "FUNC-0xe57aa0": ("DATA_FLOW", "E5", "original/app",
          "语音合成限流闭包：B6 图片骨架+AudioSpeechParam 绑定+核心双串调用",
          "body 保回填/WriterTo 双分支/绑定错误信封同族；CALL 0xe4ab00（RDI/RSI=Model，R8/R9=Input）——"
          "AudioSpeechParam 9 字段解码；无默认值块/Marshal 回填"),
        "FUNC-0xe4ab00": ("DATA_FLOW", "E5", "original/app",
          "语音合成限流核心：countrunes(input)=token 判据+白名单步长 0x20+status 分钟折算",
          "c.Set(prompt_tokens)；GetKeyInfo 错误不中止——打点(Marshal+zap)后携默认 1000/12000000 落主路径"
          "（0xe4aedc/0xe4aee1，仅 3 个返回点实证）；空串守卫 0xe4b003/JNZ（miss 跳过解析折算 JMP 0xe4b1bb）；"
          "判定链 0xe4b1eb/JLE 次数+0xe4b200 CMP needed,adjTpm/JLE 放行+0xe4b20c 内层；"
          "TokenLimit 10B@0x10f7c64/ReqLimit 8B@0x10f5667 前缀打点+GetImageType 复用痕迹；TTL 0xdf8475800"),
        "FUNC-0xe53400": ("CALL_GRAPH", "E5", "original/app",
          "内容审核限流闭包工厂：同族形态，func1=0xe53480",
          "与 B6 wrapper 逐字节同构（仅 func1 地址）；0 直接边=接口值装配实证"),
        "FUNC-0xe53480": ("DATA_FLOW", "E5", "original/app",
          "内容审核限流闭包：Proxy 形态（defer 延时打点+核心+信封）——审核核心自带绑定",
          "CALL 0xe53860 仅传 (m,c)；同族 CMP 0xc8/信封；defer func1.1 双出口内联"),
        "FUNC-0xe53760": ("DATA_FLOW", "E5", "original/app",
          "defer 延时打点闭包：LatencyLog(d, FreqLimit, moderations_api)——本链即 moderations，标签合法",
          "标签 9B@0x10f693e/15B@0x10fce10（0xe537da/0xe537ef）；prom 实例 @0x22623b0（变量名不落）"),
        "FUNC-0xe53860": ("DATA_FLOW", "E5", "original/app",
          "内容审核限流核心：自含 body/bind+Model 默认 360gpt-turbo-riskdetection+Input []string 拼接 countrunes",
          "ShouldBindJSON（slot50，型 0xf15fe0）错误→(400,1001)；GetKeyInfo 错误中止 (500,errCode,codeText)"
          "（与 audio 不中止对照）；白名单默认 100/120000（0xe53f1d/0xe53f22）；空串守卫 0xe54116/JNZ"
          "（miss JMP 0xe542b2）；判定链 0xe542b2/JLE+0xe542c3 CMP/JLE 0xe542f0 放行+0xe542c8 内层；"
          "token 超限直返无日志（0xe542d1——与 audio 打点对照）；TTL 0xdf8475800；ModerationsParam 6 字段解码"),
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
        r[14] = ("P06-B7：asm+伪代码（7/7 反编译成功）+类型/接口/常量 ELF 解码一致（E5）；"
                 "audio/moderations 两核心策略差异实证（错误不中止 vs 中止/token 直返 vs 打点）；R02+ 留 P07")
    assert_cols(new_fp, 15, "function_progress(new)")

    # ---- module_tasks MOD-011 ----
    mti = [i for i, r in enumerate(new_mt) if r and r[0] == MODULE]
    assert len(mti) == 1
    i = mti[0]
    assert new_mt[i][5] == "33", new_mt[i][5]
    new_mt[i][5] = "40"
    new_mt[i][13] = ("P06-B7/S-20261126-037：40/269 函数 F06_SEMANTIC_ANALYZED（B2 前缀族 8+五复杂核心 5+"
                     "已识别依赖 5+依赖闭合与限流核心 5+图片闭包族首批 10+语音合成对/核心与审核链 7："
                     "FreqLimitForAudioSpeech 对+核心/FreqLimitForModerations 链全 4 件）；"
                     "middle_freq_limit.go 图片闭包族余量 36 函数（约 18 对）与 ParamValidate 前缀族留后续子批；"
                     "P07 重建未开始故 IN_PROGRESS")
    assert_cols(new_mt, 14, "module_tasks(new)")

    # ---- batch_tasks P06-B7 ----
    new_bt.append([BATCH, MODULE, "MOD-011 语音合成对/核心+审核链（B6+ 预授权首批）",
                   "adaptive_mini_batch_audio_moderations_chains",
                   ";".join(fids), 7, "MEDIUM(26-692 指令；7/7 反编译成功)",
                   "P06-B6-R1", "1", "1", "COMPLETED", SESSION,
                   "analysis/disassembly/db v1.2(ART-P04-007..017);analysis/metadata/gin_core_interface_methods.json(ART-P06-094);tracking/csv/function_master.csv(ART-P02-001);ghidra_proj/tpg_app.gpr",
                   f"analysis/function_reports/FUNC-0xe4ab00..FUNC-0xe57aa0(ART-P06-{ART_BASE}..ART-P06-{ART_BASE + 34});tracking/csv/function_progress.csv",
                   "7/7 asm+反编译三方一致；两核心三处策略对照实证（GetKeyInfo 错误不中止 vs 中止/token 直返 vs "
                   "打点/默认 1000-12000000 vs 100-120000）；空串守卫与判定链逐一 asm 钉扎；双轨状态 F06+R01 落表",
                   "checkpoint 计划『P06-B6+』（R1 复审预授权后启动）；图片闭包族余量留后续子批"])
    assert_cols(new_bt, 16, "batch_tasks(new)")

    # ---- project_tasks P06-B7 ----
    new_pt.append([TASK, "P06", "P06-B7 MOD-011 语音合成对/核心+审核链语义分析",
                   "P06-B6-R1 复审预授权后按 checkpoint 计划启动：FreqLimitForAudioSpeech 对+核心 692 指令+"
                   "FreqLimitForModerations 链全 4 件；7/7 反编译成功 E5；两核心三处策略对照实证",
                   "P06-B6", "", "COMPLETED", "AI", "",
                   "automation/scripts/p06_b7_register.py;ghidra_proj/export_p06_b7.log",
                   "automation/scripts/p06_b7_register.py;automation/validators/p06_registry_validation.json;analysis/function_reports/FUNC-0xe4ab00..FUNC-0xe57aa0;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "7/7 asm+反编译三方一致；两核心策略对照实证；036 v29 快照与本批提交树同步；记录时间==定点提交时间",
                   T, T,
                   f"ART-P06-{ART_BASE}..{ART_BASE + 34} 新登记；{ART_BASE + 35} 登记脚本；EV-P06-042..048；"
                   "function_progress 7 行 F06+R01；ART-P02-002 v10 重登记；module_tasks 40/269；ISSUE 零新增"])
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- session_history S-20261126-035 ----
    new_sh.append([SESSION, "2026-11-26",
                   "P06-B7 语音合成对/核心+审核链语义分析",
                   "P06", BATCH, ";".join(fids),
                   "P06-B6-R1 复审预授权后按 checkpoint 计划启动：7 函数（26-692 指令；7/7 反编译成功）逐函数 "
                   "asm+伪代码精读。语义结论：FreqLimitForAudioSpeech.func1=B6 图片骨架（AudioSpeechParam 9 字段；"
                   "核心调用 (Model,Input) 双串）；checkApikeyLimitForAudioSpeech=countrunes(input)→c.Set("
                   "prompt_tokens)+GetKeyInfo 错误不中止（打点 Marshal+zap 后携默认 1000/12000000 落主路径，仅 3 "
                   "返回点实证）+白名单步长 0x20+status 空串守卫（miss 跳过解析折算 JMP 0xe4b1bb）+判定链（TEST/"
                   "CMP/JLE 逐一钉扎）+TokenLimit/ReqLimit 前缀打点+GetImageType 复用痕迹（如实记录）+TTL 60s；"
                   "FreqLimitForModerations 链=Proxy 形态 func1（defer 打点，func1.1 标签 moderations_api 本链合法）"
                   "+核心自含 body/bind（ShouldBindJSON 型 0xf15fe0）+Model 默认 360gpt-turbo-riskdetection 26B+"
                   "Input []string 拼接 countrunes+GetKeyInfo 错误中止 (500,errCode,codeText)（与 audio 对照）+"
                   "默认 100/120000（0xe53f1d/0xe53f22）+空串守卫 0xe54116/JNZ+判定链钉扎+token 超限直返无日志"
                   "（与 audio 对照）。类型解码：AudioSpeechParam 9 字段/ModerationsParam 6 字段。036 v29 快照在本批"
                   "最终文件集重生成",
                   "automation/scripts/p06_b7_register.py;ghidra_proj/export_p06_b7.log;analysis/function_reports/FUNC-0xe4ab00..FUNC-0xe57aa0;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "0", "0", "ISSUE-P02-001(OPEN);ISSUE-P06-001..044(CLOSED)",
                   f"{ROOT}/tracking/session/session_checkpoint.json",
                   "P06-B7+：MOD-011 图片闭包族余量（36 函数，约 18 对）（AGENTS §8 自适应子批；纪律沿用）；"
                   "ParamValidate 前缀族；P05-005 行表回填并行",
                   "复现命令：python3 automation/scripts/p06_b7_register.py --self-test 与 "
                   "--test-no-post-envelope-exit（应 PASS）；--test-refusal 与 --test-rollback（主检出，依赖 "
                   "git 历史，应 PASS）；git archive HEAD 干净副本运行验证器应 PASS；Ghidra 导出命令与日志见 "
                   "ghidra_proj/export_p06_b7.log；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"])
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
    new_c["next_session_plan"] = ("P06-B7+：MOD-011 图片闭包族余量（36 函数，约 18 对）（AGENTS §8 自适应子批推进；"
     "登记脚本沿用写入前拒绝+回滚验证+拒绝负测纪律；EV 编号零填充惯例延续）；ParamValidate 前缀族；"
     "P05-005 行表回填并行")
    new_c["notes"] = (c.get("notes", "") +
     f" P06-B7（{SESSION}，2026-11-26）：语音合成对/核心+审核链 7 函数完成（7/7 反编译成功 E5）——"
     f"两核心三处策略对照实证（GetKeyInfo 错误不中止 vs 中止/token 直返 vs 打点/默认 1000-12000000 vs "
     f"100-120000）；空串守卫与判定链逐一 asm 钉扎。036 v29 快照同步。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B7 ({SESSION}): audio-speech pair/core + moderations chain, 7 functions (7/7 decompiled OK, E5). "
     f"Two cores, three contrasted policies verified in asm: GetKeyInfo error continues-with-defaults (audio "
     f"1000/12000000) vs aborts-500 (moderations); token-over-limit returns directly without logging "
     f"(moderations) vs TokenLimit/ReqLimit prom + GetImageType reuse traces + Sprintf log (audio); defaults "
     f"1000/12000000 vs 100/120000. Empty-string guards and branch chains pinned per the B5-R2/R3/R4 "
     f"discipline. 036 snapshot v29.")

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
        assert r[10] == "28", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "29"
        r[11] = T
        r[12] = SESSION
        r[13] = ("VAL-P06-002 验证记录（v29：P06-B7 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        fp_row = new_ar[byid2["ART-P02-002"]]
        assert fp_row[10] == "9", fp_row[10]
        fp_row[8] = str(os.path.getsize(fp_path))
        fp_row[9] = sha256(fp_path)
        fp_row[10] = "10"
        fp_row[11] = T
        fp_row[12] = SESSION
        fp_row[13] = ("28214 行 F01_DISCOVERED / R00_NOT_STARTED 起表；v10（P06-B7/S-20261126-037）："
                      "7 行语音合成对/核心与审核链（FreqLimitForAudioSpeech 对+核心/FreqLimitForModerations 链"
                      "全 4 件）升至 F06_SEMANTIC_ANALYZED/R01_SOURCE_IDENTIFIED（MOD-011 累计 40 行 F06），"
                      "sha/size 随写入重算")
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
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b7gate-"), "gate.json")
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
    print("OK P06-B7 records written with anchor", T)


if __name__ == "__main__":
    main()
