#!/usr/bin/env python3
"""P06-B8 registration: MOD-011 image-closure family second tranche (9 pairs, 18 fns).

Batch scope (AGENTS §8 adaptive mini-batch; checkpoint plan "P06-B7+", review
passed on P06-B7): the next 9 image-closure wrapper/func1 pairs — Doodle,
PanoramaGen, BoxTextGen, Document, IDPicture, AdsPicture, SR, InPaint, Infer —
18 functions, all StyleTransfer-shaped (no defaults/marshal; core call
(Model, &stack-local 1)). 18/18 decompiled OK (E5 three-way). Notable: four
param types carry a Samples field (BoxTextGen/Document/IDPicture/AdsPicture)
yet the rate-limit call still passes the stack-local &1 — limiter counting is
decoupled from the business field (asm-pinned per function).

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
SESSION = "S-20261126-038"
BATCH = "P06-B8"
TASK = "P06-B8"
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
    ("FUNC-0xe4c420", "app/internal/router/middleware.(*middleware).FreqLimitForImagesDoodle",
     "0xe4c420", "0xe4c481", 26, "middle_freq_limit.go:684", True,
     "图片涂鸦限流闭包工厂（同族 0xfd86e0 形态，func1=0xe4c4a0）"),
    ("FUNC-0xe4c4a0", "app/internal/router/middleware.(*middleware).FreqLimitForImagesDoodle.func1",
     "0xe4c4a0", "0xe4ccea", 384, "middle_freq_limit.go:685", True,
     "图片涂鸦限流闭包（B6 StyleTransfer 骨架；ImagesDoodleParam 8 字段；核心调用 (Model,&栈局部1)——"
     "限流计数与业务 Samples 字段分离）"),
    ("FUNC-0xe4cd00", "app/internal/router/middleware.(*middleware).FreqLimitForImagesPanoramaGen",
     "0xe4cd00", "0xe4cd61", 26, "middle_freq_limit.go:721", True,
     "全景图生成限流闭包工厂（同族 0xfd86e0 形态，func1=0xe4cd80）"),
    ("FUNC-0xe4cd80", "app/internal/router/middleware.(*middleware).FreqLimitForImagesPanoramaGen.func1",
     "0xe4cd80", "0xe4d5ca", 384, "middle_freq_limit.go:722", True,
     "全景图生成限流闭包（B6 StyleTransfer 骨架；ImagesPanoramaGenParam 5 字段；核心调用 (Model,&栈局部1)——"
     "限流计数与业务 Samples 字段分离）"),
    ("FUNC-0xe4d5e0", "app/internal/router/middleware.(*middleware).FreqLimitForImagesBoxTextGen",
     "0xe4d5e0", "0xe4d641", 26, "middle_freq_limit.go:758", True,
     "文字框图生成限流闭包工厂（同族 0xfd86e0 形态，func1=0xe4d660）"),
    ("FUNC-0xe4d660", "app/internal/router/middleware.(*middleware).FreqLimitForImagesBoxTextGen.func1",
     "0xe4d660", "0xe4deaa", 384, "middle_freq_limit.go:759", True,
     "文字框图生成限流闭包（B6 StyleTransfer 骨架；ImagesBoxTextGenParam 8 字段；核心调用 (Model,&栈局部1)——"
     "限流计数与业务 Samples 字段分离）"),
    ("FUNC-0xe4dec0", "app/internal/router/middleware.(*middleware).FreqLimitForImagesDocument",
     "0xe4dec0", "0xe4df21", 26, "middle_freq_limit.go:795", True,
     "文档理解限流闭包工厂（同族 0xfd86e0 形态，func1=0xe4df40）"),
    ("FUNC-0xe4df40", "app/internal/router/middleware.(*middleware).FreqLimitForImagesDocument.func1",
     "0xe4df40", "0xe4e78a", 384, "middle_freq_limit.go:796", True,
     "文档理解限流闭包（B6 StyleTransfer 骨架；ImagesDocumentParam 10 字段；核心调用 (Model,&栈局部1)——"
     "限流计数与业务 Samples 字段分离）"),
    ("FUNC-0xe4e7a0", "app/internal/router/middleware.(*middleware).FreqLimitForImagesIDPicture",
     "0xe4e7a0", "0xe4e801", 26, "middle_freq_limit.go:832", True,
     "证件照限流闭包工厂（同族 0xfd86e0 形态，func1=0xe4e820）"),
    ("FUNC-0xe4e820", "app/internal/router/middleware.(*middleware).FreqLimitForImagesIDPicture.func1",
     "0xe4e820", "0xe4f06a", 384, "middle_freq_limit.go:833", True,
     "证件照限流闭包（B6 StyleTransfer 骨架；ImagesIDPictureParam 12 字段；核心调用 (Model,&栈局部1)——"
     "限流计数与业务 Samples 字段分离）"),
    ("FUNC-0xe4f080", "app/internal/router/middleware.(*middleware).FreqLimitForImagesAdsPicture",
     "0xe4f080", "0xe4f0e1", 26, "middle_freq_limit.go:869", True,
     "广告图生成限流闭包工厂（同族 0xfd86e0 形态，func1=0xe4f100）"),
    ("FUNC-0xe4f100", "app/internal/router/middleware.(*middleware).FreqLimitForImagesAdsPicture.func1",
     "0xe4f100", "0xe4f964", 389, "middle_freq_limit.go:870", True,
     "广告图生成限流闭包（B6 StyleTransfer 骨架；ImagesAdsPictureParam 7 字段；核心调用 (Model,&栈局部1)——"
     "限流计数与业务 Samples 字段分离）"),
    ("FUNC-0xe4f980", "app/internal/router/middleware.(*middleware).FreqLimitForImagesSR",
     "0xe4f980", "0xe4f9e1", 26, "middle_freq_limit.go:909", True,
     "超分辨率限流闭包工厂（同族 0xfd86e0 形态，func1=0xe4fa00）"),
    ("FUNC-0xe4fa00", "app/internal/router/middleware.(*middleware).FreqLimitForImagesSR.func1",
     "0xe4fa00", "0xe5024a", 384, "middle_freq_limit.go:910", True,
     "超分辨率限流闭包（B6 StyleTransfer 骨架；ImagesSRParam 11 字段；核心调用 (Model,&栈局部1)——"
     "限流计数与业务 Samples 字段分离）"),
    ("FUNC-0xe50260", "app/internal/router/middleware.(*middleware).FreqLimitForImagesInPaint",
     "0xe50260", "0xe502c1", 26, "middle_freq_limit.go:946", True,
     "图像修补限流闭包工厂（同族 0xfd86e0 形态，func1=0xe502e0）"),
    ("FUNC-0xe502e0", "app/internal/router/middleware.(*middleware).FreqLimitForImagesInPaint.func1",
     "0xe502e0", "0xe50b2a", 384, "middle_freq_limit.go:947", True,
     "图像修补限流闭包（B6 StyleTransfer 骨架；ImagesInPaintParam 9 字段；核心调用 (Model,&栈局部1)——"
     "限流计数与业务 Samples 字段分离）"),
    ("FUNC-0xe50b40", "app/internal/router/middleware.(*middleware).FreqLimitForImagesInfer",
     "0xe50b40", "0xe50ba1", 26, "middle_freq_limit.go:983", True,
     "通用推理限流闭包工厂（同族 0xfd86e0 形态，func1=0xe50bc0）"),
    ("FUNC-0xe50bc0", "app/internal/router/middleware.(*middleware).FreqLimitForImagesInfer.func1",
     "0xe50bc0", "0xe5140a", 384, "middle_freq_limit.go:984", True,
     "通用推理限流闭包（B6 StyleTransfer 骨架；ImagesInferParam 13 字段；核心调用 (Model,&栈局部1)——"
     "限流计数与业务 Samples 字段分离）"),
]
NEW_DIRS = [f"analysis/function_reports/{f[0]}" for f in FUNCS]
NEW_FILES = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
             for n in ("analysis.md", "metadata.json", "evidence.json")]
ART_TYPES = [("disassembly.asm", "DISASSEMBLY", "ASM", "Ghidra 12.2 listing 导出（E2）"),
             ("pseudocode_ghidra.c", "PSEUDOCODE", "C", "Ghidra 12.2 反编译输出（E2，非源码真相）"),
             ("analysis.md", "FUNCTION_ANALYSIS", "MD", "P06-B8 语义分析报告"),
             ("metadata.json", "FUNCTION_REPORT_METADATA", "JSON", "函数报告元数据（边界/来源/输入钉扎/文件哈希）"),
             ("evidence.json", "FUNCTION_EVIDENCE", "JSON", "函数级证据登记")]
ART_BASE = 269
EV_IDS = [f"EV-P06-{49+i:03d}" for i in range(18)]  # 18 functions -> EV-P06-049..066  # zero-padded (convention)
SCRIPT_REL = "automation/scripts/p06_b8_register.py"
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "b77dddef530260e62392b82a4795287e514a17d6"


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

_A_C420 = """# FUNC-0xe4c420 — `middleware.(*middleware).FreqLimitForImagesDoodle`（图片涂鸦限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForImagesDoodle() core.HandlerFunc` |
| 源位 | middle_freq_limit.go:684（DWARF） |
| 指令数 | 26（entry 0xe4c420，body_end(excl) 0xe4c481，97B） |
| 调用方 | 同 B6 wrapper（0 直接边，间接装配） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) FreqLimitForImagesDoodle() core.HandlerFunc {
    return func(c core.Context) { … }     // func1 = FUNC-0xe4c4a0
}
```
- 0xe4c433 `LEA RAX,[0xfd86e0]`+newobject；0xe4c43f `LEA RCX,[0xe4c4a0]` 写 [RAX]；m 捕获。
  与 B6 四 wrapper 逐字节同构（仅 func1 地址不同）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| func1 装配 | 0xe4c43f `LEA RCX,[0xe4c4a0]`→`MOV [RAX],RCX` |
| 闭包类型 | 0xe4c433 `LEA RAX,[0xfd86e0]` |

## 未决问题（置信声明）
1. 同 B6 wrapper 未决 1。

## 证据分级
E1 闭包型；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
"""

_A_C4A0 = """# FUNC-0xe4c4a0 — `middleware.(*middleware).FreqLimitForImagesDoodle.func1`（图片涂鸦限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 B6） |
| 源位 | middle_freq_limit.go:685（DWARF） |
| 指令数 | 384（entry 0xe4c4a0，body_end(excl) 0xe4ccea） |
| 调用方 | wrapper FUNC-0xe4c420；调用目标 checkApikeyLimitForImages（FUNC-0xe49ac0 @0xe4cae5 直呼） |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架=FUNC-0xe4bbc0 同族，差异仅参数型/常量地址——关键坐标逐函数钉扎如下）
```go
func(c core.Context) {
    req := c.Request(); var bodyBytes []byte
    if req.Body != nil { bodyBytes, _ = io.ReadAll(io.Reader(req.Body)) }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))            // WriterTo 双分支同构
    reply := &images_service_entity.ImagesDoodleParam{}                                // newobject 0x107ebc0 @0xe4c687（8 字段已解码）
    if err := c.ShouldBindJSON(reply); err != nil {                                // 型 0xf15c20 @0xe4c6aa（slot50 @+0x1a8）
        log.Error(c, err.Error(), c.Mid())
        h := c.ResponseWriter().Header()
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{Error:{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」}})
        return
    }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    samples := 1                                                                    // 0xe4caab `MOV qword [RSP+0x60],0x1`（栈局部）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, &samples)
                                                                    // 0xe4cabc RDI=[reply]/0xe4cabf RSI=[+0x8]（Model 串）/0xe4cadb LEA R8,[RSP+0x60]（&samples）；CALL 0xe49ac0 @0xe4cae5
    if httpCode == 200 { return }                                 // 0xe4cae5 `CMP RAX,0xc8`+0xe4caeb JZ 0xe4ccc4
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason}})
}
```
- ImagesDoodleParam（0x107ebc0 运行时解码 8 字段）：Model(@0x0)/Prompt(@0x10)/InitImage(@0x20)/ImageFormat(@0x30)（4×*string）/SafetyChecker(@0x38 *bool)/Style(@0x40 *string)/Ratio(@0x48 *int)/MMApiBaseParam(@0x50)。
- 无默认值块/Marshal 回填（与 Generations 对照，asm 缺省核对）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 型 0xf15c20 @0xe4c6aa；参数对象 newobject 0x107ebc0 @0xe4c687 |
| 栈局部 Samples | 0xe4caab `MOV qword [RSP+0x60],0x1` |
| 限流调用 | 0xe4cabc RDI=[reply]/0xe4cabf RSI=[+0x8]（Model 串）/0xe4cadb LEA R8,[RSP+0x60]（&samples）；CALL 0xe49ac0 @0xe4cae5 |
| 放行 | 0xe4cae5 `CMP RAX,0xc8`+0xe4caeb JZ 0xe4ccc4 |

## 未决问题（置信声明）
1. &samples（常量 1）解读同 B6 StyleTransfer（该端点按 1 张图计额；asm 传参形态实证，置信 A）。
2. 型含 Samples 字段者（BoxTextGen/Document/IDPicture/AdsPicture）限流仍按栈局部 &1 计额——限流计数与业务字段分离（asm 实证，置信 A）。

## 证据分级
E1 类型（ImagesDoodleParam 8 字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

_A_CD00 = """# FUNC-0xe4cd00 — `middleware.(*middleware).FreqLimitForImagesPanoramaGen`（全景图生成限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForImagesPanoramaGen() core.HandlerFunc` |
| 源位 | middle_freq_limit.go:721（DWARF） |
| 指令数 | 26（entry 0xe4cd00，body_end(excl) 0xe4cd61，97B） |
| 调用方 | 同 B6 wrapper（0 直接边，间接装配） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) FreqLimitForImagesPanoramaGen() core.HandlerFunc {
    return func(c core.Context) { … }     // func1 = FUNC-0xe4cd80
}
```
- 0xe4cd13 `LEA RAX,[0xfd86e0]`+newobject；0xe4cd1f `LEA RCX,[0xe4cd80]` 写 [RAX]；m 捕获。
  与 B6 四 wrapper 逐字节同构（仅 func1 地址不同）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| func1 装配 | 0xe4cd1f `LEA RCX,[0xe4cd80]`→`MOV [RAX],RCX` |
| 闭包类型 | 0xe4cd13 `LEA RAX,[0xfd86e0]` |

## 未决问题（置信声明）
1. 同 B6 wrapper 未决 1。

## 证据分级
E1 闭包型；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
"""

_A_CD80 = """# FUNC-0xe4cd80 — `middleware.(*middleware).FreqLimitForImagesPanoramaGen.func1`（全景图生成限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 B6） |
| 源位 | middle_freq_limit.go:722（DWARF） |
| 指令数 | 384（entry 0xe4cd80，body_end(excl) 0xe4d5ca） |
| 调用方 | wrapper FUNC-0xe4cd00；调用目标 checkApikeyLimitForImages（FUNC-0xe49ac0 @0xe4d3c5 直呼） |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架=FUNC-0xe4bbc0 同族，差异仅参数型/常量地址——关键坐标逐函数钉扎如下）
```go
func(c core.Context) {
    req := c.Request(); var bodyBytes []byte
    if req.Body != nil { bodyBytes, _ = io.ReadAll(io.Reader(req.Body)) }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))            // WriterTo 双分支同构
    reply := &images_service_entity.ImagesPanoramaGenParam{}                                // newobject 0x1056680 @0xe4cf67（5 字段已解码）
    if err := c.ShouldBindJSON(reply); err != nil {                                // 型 0xf15de0 @0xe4cf8a（slot50 @+0x1a8）
        log.Error(c, err.Error(), c.Mid())
        h := c.ResponseWriter().Header()
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{Error:{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」}})
        return
    }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    samples := 1                                                                    // 0xe4d38b `MOV qword [RSP+0x60],0x1`（栈局部）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, &samples)
                                                                    // 0xe4d39c RDI=[reply]/0xe4d39f RSI=[+0x8]（Model 串）/0xe4d3bb LEA R8,[RSP+0x60]（&samples）；CALL 0xe49ac0 @0xe4d3c5
    if httpCode == 200 { return }                                 // 0xe4d3c5 `CMP RAX,0xc8`+0xe4d3cb JZ 0xe4d5a4
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason}})
}
```
- ImagesPanoramaGenParam（0x1056680 运行时解码 5 字段）：Model(@0x0)/Prompt(@0x10)（2×*string）/Width(@0x20 *int)/SafetyChecker(@0x28 *bool)/MMApiBaseParam(@0x30)。
- 无默认值块/Marshal 回填（与 Generations 对照，asm 缺省核对）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 型 0xf15de0 @0xe4cf8a；参数对象 newobject 0x1056680 @0xe4cf67 |
| 栈局部 Samples | 0xe4d38b `MOV qword [RSP+0x60],0x1` |
| 限流调用 | 0xe4d39c RDI=[reply]/0xe4d39f RSI=[+0x8]（Model 串）/0xe4d3bb LEA R8,[RSP+0x60]（&samples）；CALL 0xe49ac0 @0xe4d3c5 |
| 放行 | 0xe4d3c5 `CMP RAX,0xc8`+0xe4d3cb JZ 0xe4d5a4 |

## 未决问题（置信声明）
1. &samples（常量 1）解读同 B6 StyleTransfer（该端点按 1 张图计额；asm 传参形态实证，置信 A）。
2. 型含 Samples 字段者（BoxTextGen/Document/IDPicture/AdsPicture）限流仍按栈局部 &1 计额——限流计数与业务字段分离（asm 实证，置信 A）。

## 证据分级
E1 类型（ImagesPanoramaGenParam 5 字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

_A_D5E0 = """# FUNC-0xe4d5e0 — `middleware.(*middleware).FreqLimitForImagesBoxTextGen`（文字框图生成限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForImagesBoxTextGen() core.HandlerFunc` |
| 源位 | middle_freq_limit.go:758（DWARF） |
| 指令数 | 26（entry 0xe4d5e0，body_end(excl) 0xe4d641，97B） |
| 调用方 | 同 B6 wrapper（0 直接边，间接装配） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) FreqLimitForImagesBoxTextGen() core.HandlerFunc {
    return func(c core.Context) { … }     // func1 = FUNC-0xe4d660
}
```
- 0xe4d5f3 `LEA RAX,[0xfd86e0]`+newobject；0xe4d5ff `LEA RCX,[0xe4d660]` 写 [RAX]；m 捕获。
  与 B6 四 wrapper 逐字节同构（仅 func1 地址不同）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| func1 装配 | 0xe4d5ff `LEA RCX,[0xe4d660]`→`MOV [RAX],RCX` |
| 闭包类型 | 0xe4d5f3 `LEA RAX,[0xfd86e0]` |

## 未决问题（置信声明）
1. 同 B6 wrapper 未决 1。

## 证据分级
E1 闭包型；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
"""

_A_D660 = """# FUNC-0xe4d660 — `middleware.(*middleware).FreqLimitForImagesBoxTextGen.func1`（文字框图生成限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 B6） |
| 源位 | middle_freq_limit.go:759（DWARF） |
| 指令数 | 384（entry 0xe4d660，body_end(excl) 0xe4deaa） |
| 调用方 | wrapper FUNC-0xe4d5e0；调用目标 checkApikeyLimitForImages（FUNC-0xe49ac0 @0xe4dca5 直呼） |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架=FUNC-0xe4bbc0 同族，差异仅参数型/常量地址——关键坐标逐函数钉扎如下）
```go
func(c core.Context) {
    req := c.Request(); var bodyBytes []byte
    if req.Body != nil { bodyBytes, _ = io.ReadAll(io.Reader(req.Body)) }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))            // WriterTo 双分支同构
    reply := &images_service_entity.ImagesBoxTextGenParam{}                                // newobject 0x107eaa0 @0xe4d847（8 字段已解码）
    if err := c.ShouldBindJSON(reply); err != nil {                                // 型 0xf15b20 @0xe4d86a（slot50 @+0x1a8）
        log.Error(c, err.Error(), c.Mid())
        h := c.ResponseWriter().Header()
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{Error:{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」}})
        return
    }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    samples := 1                                                                    // 0xe4dc6b `MOV qword [RSP+0x60],0x1`（栈局部）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, &samples)
                                                                    // 0xe4dc7c RDI=[reply]/0xe4dc7f RSI=[+0x8]（Model 串）/0xe4dc9b LEA R8,[RSP+0x60]（&samples——型含 Samples 字段仍传栈局部 &1）；CALL 0xe49ac0 @0xe4dca5
    if httpCode == 200 { return }                                 // 0xe4dca5 `CMP RAX,0xc8`+0xe4dcab JZ 0xe4de84
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason}})
}
```
- ImagesBoxTextGenParam（0x107eaa0 运行时解码 8 字段）：Model(@0x0)/Prompt(@0x10)（2×*string）/Boxes(@0x20 *[][]float64)/Phrases(@0x38 *[]string)/Samples(@0x50 *int)/AlphaType(@0x58 *[3]float64)/SafetyChecker(@0x60 *bool)/MMApiBaseParam(@0x68)。
- 无默认值块/Marshal 回填（与 Generations 对照，asm 缺省核对）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 型 0xf15b20 @0xe4d86a；参数对象 newobject 0x107eaa0 @0xe4d847 |
| 栈局部 Samples | 0xe4dc6b `MOV qword [RSP+0x60],0x1` |
| 限流调用 | 0xe4dc7c RDI=[reply]/0xe4dc7f RSI=[+0x8]（Model 串）/0xe4dc9b LEA R8,[RSP+0x60]（&samples——型含 Samples 字段仍传栈局部 &1）；CALL 0xe49ac0 @0xe4dca5 |
| 放行 | 0xe4dca5 `CMP RAX,0xc8`+0xe4dcab JZ 0xe4de84 |

## 未决问题（置信声明）
1. &samples（常量 1）解读同 B6 StyleTransfer（该端点按 1 张图计额；asm 传参形态实证，置信 A）。
2. 型含 Samples 字段者（BoxTextGen/Document/IDPicture/AdsPicture）限流仍按栈局部 &1 计额——限流计数与业务字段分离（asm 实证，置信 A）。

## 证据分级
E1 类型（ImagesBoxTextGenParam 8 字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

_A_DEC0 = """# FUNC-0xe4dec0 — `middleware.(*middleware).FreqLimitForImagesDocument`（文档理解限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForImagesDocument() core.HandlerFunc` |
| 源位 | middle_freq_limit.go:795（DWARF） |
| 指令数 | 26（entry 0xe4dec0，body_end(excl) 0xe4df21，97B） |
| 调用方 | 同 B6 wrapper（0 直接边，间接装配） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) FreqLimitForImagesDocument() core.HandlerFunc {
    return func(c core.Context) { … }     // func1 = FUNC-0xe4df40
}
```
- 0xe4ded3 `LEA RAX,[0xfd86e0]`+newobject；0xe4dedf `LEA RCX,[0xe4df40]` 写 [RAX]；m 捕获。
  与 B6 四 wrapper 逐字节同构（仅 func1 地址不同）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| func1 装配 | 0xe4dedf `LEA RCX,[0xe4df40]`→`MOV [RAX],RCX` |
| 闭包类型 | 0xe4ded3 `LEA RAX,[0xfd86e0]` |

## 未决问题（置信声明）
1. 同 B6 wrapper 未决 1。

## 证据分级
E1 闭包型；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
"""

_A_DF40 = """# FUNC-0xe4df40 — `middleware.(*middleware).FreqLimitForImagesDocument.func1`（文档理解限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 B6） |
| 源位 | middle_freq_limit.go:796（DWARF） |
| 指令数 | 384（entry 0xe4df40，body_end(excl) 0xe4e78a） |
| 调用方 | wrapper FUNC-0xe4dec0；调用目标 checkApikeyLimitForImages（FUNC-0xe49ac0 @0xe4e585 直呼） |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架=FUNC-0xe4bbc0 同族，差异仅参数型/常量地址——关键坐标逐函数钉扎如下）
```go
func(c core.Context) {
    req := c.Request(); var bodyBytes []byte
    if req.Body != nil { bodyBytes, _ = io.ReadAll(io.Reader(req.Body)) }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))            // WriterTo 双分支同构
    reply := &images_service_entity.ImagesDocumentParam{}                                // newobject 0x10908e0 @0xe4e127（10 字段已解码）
    if err := c.ShouldBindJSON(reply); err != nil {                                // 型 0xf15be0 @0xe4e14a（slot50 @+0x1a8）
        log.Error(c, err.Error(), c.Mid())
        h := c.ResponseWriter().Header()
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{Error:{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」}})
        return
    }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    samples := 1                                                                    // 0xe4e54b `MOV qword [RSP+0x60],0x1`（栈局部）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, &samples)
                                                                    // 0xe4e55c RDI=[reply]/0xe4e55f RSI=[+0x8]（Model 串）/0xe4e57b LEA R8,[RSP+0x60]（&samples——型含 Samples 字段仍传栈局部 &1）；CALL 0xe49ac0 @0xe4e585
    if httpCode == 200 { return }                                 // 0xe4e585 `CMP RAX,0xc8`+0xe4e58b JZ 0xe4e764
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason}})
}
```
- ImagesDocumentParam（0x10908e0 运行时解码 10 字段）：Model(@0x0)/Sector(@0x10)/Keyword(@0x20)/Content(@0x30)/Src(@0x50)/DocNum(@0x58)/DocKeypoint(@0x60)（7×*string）/SafetyChecker(@0x40 *bool)/Samples(@0x48 *int)/MMApiBaseParam(@0x68)。
- 无默认值块/Marshal 回填（与 Generations 对照，asm 缺省核对）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 型 0xf15be0 @0xe4e14a；参数对象 newobject 0x10908e0 @0xe4e127 |
| 栈局部 Samples | 0xe4e54b `MOV qword [RSP+0x60],0x1` |
| 限流调用 | 0xe4e55c RDI=[reply]/0xe4e55f RSI=[+0x8]（Model 串）/0xe4e57b LEA R8,[RSP+0x60]（&samples——型含 Samples 字段仍传栈局部 &1）；CALL 0xe49ac0 @0xe4e585 |
| 放行 | 0xe4e585 `CMP RAX,0xc8`+0xe4e58b JZ 0xe4e764 |

## 未决问题（置信声明）
1. &samples（常量 1）解读同 B6 StyleTransfer（该端点按 1 张图计额；asm 传参形态实证，置信 A）。
2. 型含 Samples 字段者（BoxTextGen/Document/IDPicture/AdsPicture）限流仍按栈局部 &1 计额——限流计数与业务字段分离（asm 实证，置信 A）。

## 证据分级
E1 类型（ImagesDocumentParam 10 字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

_A_E7A0 = """# FUNC-0xe4e7a0 — `middleware.(*middleware).FreqLimitForImagesIDPicture`（证件照限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForImagesIDPicture() core.HandlerFunc` |
| 源位 | middle_freq_limit.go:832（DWARF） |
| 指令数 | 26（entry 0xe4e7a0，body_end(excl) 0xe4e801，97B） |
| 调用方 | 同 B6 wrapper（0 直接边，间接装配） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) FreqLimitForImagesIDPicture() core.HandlerFunc {
    return func(c core.Context) { … }     // func1 = FUNC-0xe4e820
}
```
- 0xe4e7b3 `LEA RAX,[0xfd86e0]`+newobject；0xe4e7bf `LEA RCX,[0xe4e820]` 写 [RAX]；m 捕获。
  与 B6 四 wrapper 逐字节同构（仅 func1 地址不同）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| func1 装配 | 0xe4e7bf `LEA RCX,[0xe4e820]`→`MOV [RAX],RCX` |
| 闭包类型 | 0xe4e7b3 `LEA RAX,[0xfd86e0]` |

## 未决问题（置信声明）
1. 同 B6 wrapper 未决 1。

## 证据分级
E1 闭包型；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
"""

_A_E820 = """# FUNC-0xe4e820 — `middleware.(*middleware).FreqLimitForImagesIDPicture.func1`（证件照限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 B6） |
| 源位 | middle_freq_limit.go:833（DWARF） |
| 指令数 | 384（entry 0xe4e820，body_end(excl) 0xe4f06a） |
| 调用方 | wrapper FUNC-0xe4e7a0；调用目标 checkApikeyLimitForImages（FUNC-0xe49ac0 @0xe4ee65 直呼） |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架=FUNC-0xe4bbc0 同族，差异仅参数型/常量地址——关键坐标逐函数钉扎如下）
```go
func(c core.Context) {
    req := c.Request(); var bodyBytes []byte
    if req.Body != nil { bodyBytes, _ = io.ReadAll(io.Reader(req.Body)) }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))            // WriterTo 双分支同构
    reply := &images_service_entity.ImagesIDPictureParam{}                                // newobject 0x109dba0 @0xe4ea07（12 字段已解码）
    if err := c.ShouldBindJSON(reply); err != nil {                                // 型 0xf15ca0 @0xe4ea2a（slot50 @+0x1a8）
        log.Error(c, err.Error(), c.Mid())
        h := c.ResponseWriter().Header()
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{Error:{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」}})
        return
    }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    samples := 1                                                                    // 0xe4ee2b `MOV qword [RSP+0x60],0x1`（栈局部）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, &samples)
                                                                    // 0xe4ee3c RDI=[reply]/0xe4ee3f RSI=[+0x8]（Model 串）/0xe4ee5b LEA R8,[RSP+0x60]（&samples——型含 Samples 字段仍传栈局部 &1）；CALL 0xe49ac0 @0xe4ee65
    if httpCode == 200 { return }                                 // 0xe4ee65 `CMP RAX,0xc8`+0xe4ee6b JZ 0xe4f044
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason}})
}
```
- ImagesIDPictureParam（0x109dba0 运行时解码 12 字段）：Model(@0x0)/InitImage(@0x10)/ImageFormat(@0x20)/SafetyCheckScene(@0x68)/SrcS3(@0x70)/SrcS3OriginalName(@0x78)（6×*string）/Samples(@0x28 *int)/BgColor(@0x30 *[3]int)/GradientColor(@0x48 *bool)/Size(@0x50 *[2]int)/SafetyChecker(@0x60 *bool)/MMApiBaseParam(@0x80)。
- 无默认值块/Marshal 回填（与 Generations 对照，asm 缺省核对）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 型 0xf15ca0 @0xe4ea2a；参数对象 newobject 0x109dba0 @0xe4ea07 |
| 栈局部 Samples | 0xe4ee2b `MOV qword [RSP+0x60],0x1` |
| 限流调用 | 0xe4ee3c RDI=[reply]/0xe4ee3f RSI=[+0x8]（Model 串）/0xe4ee5b LEA R8,[RSP+0x60]（&samples——型含 Samples 字段仍传栈局部 &1）；CALL 0xe49ac0 @0xe4ee65 |
| 放行 | 0xe4ee65 `CMP RAX,0xc8`+0xe4ee6b JZ 0xe4f044 |

## 未决问题（置信声明）
1. &samples（常量 1）解读同 B6 StyleTransfer（该端点按 1 张图计额；asm 传参形态实证，置信 A）。
2. 型含 Samples 字段者（BoxTextGen/Document/IDPicture/AdsPicture）限流仍按栈局部 &1 计额——限流计数与业务字段分离（asm 实证，置信 A）。

## 证据分级
E1 类型（ImagesIDPictureParam 12 字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

_A_F080 = """# FUNC-0xe4f080 — `middleware.(*middleware).FreqLimitForImagesAdsPicture`（广告图生成限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForImagesAdsPicture() core.HandlerFunc` |
| 源位 | middle_freq_limit.go:869（DWARF） |
| 指令数 | 26（entry 0xe4f080，body_end(excl) 0xe4f0e1，97B） |
| 调用方 | 同 B6 wrapper（0 直接边，间接装配） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) FreqLimitForImagesAdsPicture() core.HandlerFunc {
    return func(c core.Context) { … }     // func1 = FUNC-0xe4f100
}
```
- 0xe4f093 `LEA RAX,[0xfd86e0]`+newobject；0xe4f09f `LEA RCX,[0xe4f100]` 写 [RAX]；m 捕获。
  与 B6 四 wrapper 逐字节同构（仅 func1 地址不同）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| func1 装配 | 0xe4f09f `LEA RCX,[0xe4f100]`→`MOV [RAX],RCX` |
| 闭包类型 | 0xe4f093 `LEA RAX,[0xfd86e0]` |

## 未决问题（置信声明）
1. 同 B6 wrapper 未决 1。

## 证据分级
E1 闭包型；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
"""

_A_F100 = """# FUNC-0xe4f100 — `middleware.(*middleware).FreqLimitForImagesAdsPicture.func1`（广告图生成限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 B6） |
| 源位 | middle_freq_limit.go:870（DWARF） |
| 指令数 | 389（entry 0xe4f100，body_end(excl) 0xe4f964） |
| 调用方 | wrapper FUNC-0xe4f080；调用目标 checkApikeyLimitForImages（FUNC-0xe49ac0 @0xe4f760 直呼） |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架=FUNC-0xe4bbc0 同族，差异仅参数型/常量地址——关键坐标逐函数钉扎如下）
```go
func(c core.Context) {
    req := c.Request(); var bodyBytes []byte
    if req.Body != nil { bodyBytes, _ = io.ReadAll(io.Reader(req.Body)) }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))            // WriterTo 双分支同构
    reply := &images_service_entity.ImagesAdsPictureParam{}                                // newobject 0x1073fa0 @0xe4f2e7（7 字段已解码）
    if err := c.ShouldBindJSON(reply); err != nil {                                // 型 0xf15aa0 @0xe4f30a（slot50 @+0x1a8）
        log.Error(c, err.Error(), c.Mid())
        h := c.ResponseWriter().Header()
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{Error:{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」}})
        return
    }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    samples := 1                                                                    // 0xe4f70b `MOV qword [RSP+0x60],0x1`（栈局部）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, &samples)
                                                                    // 0xe4f72d RDI=[reply]/0xe4f730 RSI=[+0x8]（Model 串）/0xe4f74c LEA R8,[RSP+0x60]（&samples——型含 Samples 字段仍传栈局部 &1）；CALL 0xe49ac0 @0xe4f760
    if httpCode == 200 { return }                                 // 0xe4f760 `CMP RAX,0xc8`+0xe4f766 JZ 0xe4f93c
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason}})
}
```
- ImagesAdsPictureParam（0x1073fa0 运行时解码 7 字段）：Model(@0x0)/Kw(@0x10)/Src(@0x30)（3×*string）/Whratio(@0x20 *int)/Samples(@0x28 *int)/SafetyChecker(@0x40 *bool)/MMApiBaseParam(@0x48)。
- 无默认值块/Marshal 回填（与 Generations 对照，asm 缺省核对）。
   （389 指令（较同族 +5：非调用编排差异——独有 CALL 集为空，diff 实证））

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 型 0xf15aa0 @0xe4f30a；参数对象 newobject 0x1073fa0 @0xe4f2e7 |
| 栈局部 Samples | 0xe4f70b `MOV qword [RSP+0x60],0x1` |
| 限流调用 | 0xe4f72d RDI=[reply]/0xe4f730 RSI=[+0x8]（Model 串）/0xe4f74c LEA R8,[RSP+0x60]（&samples——型含 Samples 字段仍传栈局部 &1）；CALL 0xe49ac0 @0xe4f760 |
| 放行 | 0xe4f760 `CMP RAX,0xc8`+0xe4f766 JZ 0xe4f93c |

## 未决问题（置信声明）
1. &samples（常量 1）解读同 B6 StyleTransfer（该端点按 1 张图计额；asm 传参形态实证，置信 A）。
2. 型含 Samples 字段者（BoxTextGen/Document/IDPicture/AdsPicture）限流仍按栈局部 &1 计额——限流计数与业务字段分离（asm 实证，置信 A）。

## 证据分级
E1 类型（ImagesAdsPictureParam 7 字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

_A_F980 = """# FUNC-0xe4f980 — `middleware.(*middleware).FreqLimitForImagesSR`（超分辨率限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForImagesSR() core.HandlerFunc` |
| 源位 | middle_freq_limit.go:909（DWARF） |
| 指令数 | 26（entry 0xe4f980，body_end(excl) 0xe4f9e1，97B） |
| 调用方 | 同 B6 wrapper（0 直接边，间接装配） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) FreqLimitForImagesSR() core.HandlerFunc {
    return func(c core.Context) { … }     // func1 = FUNC-0xe4fa00
}
```
- 0xe4f993 `LEA RAX,[0xfd86e0]`+newobject；0xe4f99f `LEA RCX,[0xe4fa00]` 写 [RAX]；m 捕获。
  与 B6 四 wrapper 逐字节同构（仅 func1 地址不同）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| func1 装配 | 0xe4f99f `LEA RCX,[0xe4fa00]`→`MOV [RAX],RCX` |
| 闭包类型 | 0xe4f993 `LEA RAX,[0xfd86e0]` |

## 未决问题（置信声明）
1. 同 B6 wrapper 未决 1。

## 证据分级
E1 闭包型；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
"""

_A_FA00 = """# FUNC-0xe4fa00 — `middleware.(*middleware).FreqLimitForImagesSR.func1`（超分辨率限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 B6） |
| 源位 | middle_freq_limit.go:910（DWARF） |
| 指令数 | 384（entry 0xe4fa00，body_end(excl) 0xe5024a） |
| 调用方 | wrapper FUNC-0xe4f980；调用目标 checkApikeyLimitForImages（FUNC-0xe49ac0 @0xe50045 直呼） |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架=FUNC-0xe4bbc0 同族，差异仅参数型/常量地址——关键坐标逐函数钉扎如下）
```go
func(c core.Context) {
    req := c.Request(); var bodyBytes []byte
    if req.Body != nil { bodyBytes, _ = io.ReadAll(io.Reader(req.Body)) }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))            // WriterTo 双分支同构
    reply := &images_service_entity.ImagesSRParam{}                                // newobject 0x1097ba0 @0xe4fbe7（11 字段已解码）
    if err := c.ShouldBindJSON(reply); err != nil {                                // 型 0xf15e20 @0xe4fc0a（slot50 @+0x1a8）
        log.Error(c, err.Error(), c.Mid())
        h := c.ResponseWriter().Header()
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{Error:{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」}})
        return
    }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    samples := 1                                                                    // 0xe5000b `MOV qword [RSP+0x60],0x1`（栈局部）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, &samples)
                                                                    // 0xe5001c RDI=[reply]/0xe5001f RSI=[+0x8]（Model 串）/0xe5003b LEA R8,[RSP+0x60]（&samples）；CALL 0xe49ac0 @0xe50045
    if httpCode == 200 { return }                                 // 0xe50045 `CMP RAX,0xc8`+0xe5004b JZ 0xe50224
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason}})
}
```
- ImagesSRParam（0x1097ba0 运行时解码 11 字段）：Model(@0x0)/InitImage(@0x10)/ImageFormat(@0x20)/ApplyType(@0x38)/SafetyCheckScene(@0x40)/SrcS3(@0x48)/SrcS3OriginalName(@0x50)（7×*string）/Factor(@0x28 *float64)/SafetyChecker(@0x30 *bool)/SkipCache(@0x58 *bool)/MMApiBaseParam(@0x60)。
- 无默认值块/Marshal 回填（与 Generations 对照，asm 缺省核对）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 型 0xf15e20 @0xe4fc0a；参数对象 newobject 0x1097ba0 @0xe4fbe7 |
| 栈局部 Samples | 0xe5000b `MOV qword [RSP+0x60],0x1` |
| 限流调用 | 0xe5001c RDI=[reply]/0xe5001f RSI=[+0x8]（Model 串）/0xe5003b LEA R8,[RSP+0x60]（&samples）；CALL 0xe49ac0 @0xe50045 |
| 放行 | 0xe50045 `CMP RAX,0xc8`+0xe5004b JZ 0xe50224 |

## 未决问题（置信声明）
1. &samples（常量 1）解读同 B6 StyleTransfer（该端点按 1 张图计额；asm 传参形态实证，置信 A）。
2. 型含 Samples 字段者（BoxTextGen/Document/IDPicture/AdsPicture）限流仍按栈局部 &1 计额——限流计数与业务字段分离（asm 实证，置信 A）。

## 证据分级
E1 类型（ImagesSRParam 11 字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

_A_0260 = """# FUNC-0xe50260 — `middleware.(*middleware).FreqLimitForImagesInPaint`（图像修补限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForImagesInPaint() core.HandlerFunc` |
| 源位 | middle_freq_limit.go:946（DWARF） |
| 指令数 | 26（entry 0xe50260，body_end(excl) 0xe502c1，97B） |
| 调用方 | 同 B6 wrapper（0 直接边，间接装配） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) FreqLimitForImagesInPaint() core.HandlerFunc {
    return func(c core.Context) { … }     // func1 = FUNC-0xe502e0
}
```
- 0xe50273 `LEA RAX,[0xfd86e0]`+newobject；0xe5027f `LEA RCX,[0xe502e0]` 写 [RAX]；m 捕获。
  与 B6 四 wrapper 逐字节同构（仅 func1 地址不同）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| func1 装配 | 0xe5027f `LEA RCX,[0xe502e0]`→`MOV [RAX],RCX` |
| 闭包类型 | 0xe50273 `LEA RAX,[0xfd86e0]` |

## 未决问题（置信声明）
1. 同 B6 wrapper 未决 1。

## 证据分级
E1 闭包型；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
"""

_A_02E0 = """# FUNC-0xe502e0 — `middleware.(*middleware).FreqLimitForImagesInPaint.func1`（图像修补限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 B6） |
| 源位 | middle_freq_limit.go:947（DWARF） |
| 指令数 | 384（entry 0xe502e0，body_end(excl) 0xe50b2a） |
| 调用方 | wrapper FUNC-0xe50260；调用目标 checkApikeyLimitForImages（FUNC-0xe49ac0 @0xe50925 直呼） |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架=FUNC-0xe4bbc0 同族，差异仅参数型/常量地址——关键坐标逐函数钉扎如下）
```go
func(c core.Context) {
    req := c.Request(); var bodyBytes []byte
    if req.Body != nil { bodyBytes, _ = io.ReadAll(io.Reader(req.Body)) }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))            // WriterTo 双分支同构
    reply := &images_service_entity.ImagesInPaintParam{}                                // newobject 0x10890c0 @0xe504c7（9 字段已解码）
    if err := c.ShouldBindJSON(reply); err != nil {                                // 型 0xf15ce0 @0xe504ea（slot50 @+0x1a8）
        log.Error(c, err.Error(), c.Mid())
        h := c.ResponseWriter().Header()
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{Error:{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」}})
        return
    }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    samples := 1                                                                    // 0xe508eb `MOV qword [RSP+0x60],0x1`（栈局部）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, &samples)
                                                                    // 0xe508fc RDI=[reply]/0xe508ff RSI=[+0x8]（Model 串）/0xe5091b LEA R8,[RSP+0x60]（&samples）；CALL 0xe49ac0 @0xe50925
    if httpCode == 200 { return }                                 // 0xe50925 `CMP RAX,0xc8`+0xe5092b JZ 0xe50b04
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason}})
}
```
- ImagesInPaintParam（0x10890c0 运行时解码 9 字段）：Model(@0x0)/InitImage(@0x10)/MaskImage(@0x20)/ImageFormat(@0x30)/SafetyCheckScene(@0x40)/SrcS3(@0x48)/SrcS3OriginalName(@0x50)（7×*string）/SafetyChecker(@0x38 *bool)/MMApiBaseParam(@0x58)。
- 无默认值块/Marshal 回填（与 Generations 对照，asm 缺省核对）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 型 0xf15ce0 @0xe504ea；参数对象 newobject 0x10890c0 @0xe504c7 |
| 栈局部 Samples | 0xe508eb `MOV qword [RSP+0x60],0x1` |
| 限流调用 | 0xe508fc RDI=[reply]/0xe508ff RSI=[+0x8]（Model 串）/0xe5091b LEA R8,[RSP+0x60]（&samples）；CALL 0xe49ac0 @0xe50925 |
| 放行 | 0xe50925 `CMP RAX,0xc8`+0xe5092b JZ 0xe50b04 |

## 未决问题（置信声明）
1. &samples（常量 1）解读同 B6 StyleTransfer（该端点按 1 张图计额；asm 传参形态实证，置信 A）。
2. 型含 Samples 字段者（BoxTextGen/Document/IDPicture/AdsPicture）限流仍按栈局部 &1 计额——限流计数与业务字段分离（asm 实证，置信 A）。

## 证据分级
E1 类型（ImagesInPaintParam 9 字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

_A_0B40 = """# FUNC-0xe50b40 — `middleware.(*middleware).FreqLimitForImagesInfer`（通用推理限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForImagesInfer() core.HandlerFunc` |
| 源位 | middle_freq_limit.go:983（DWARF） |
| 指令数 | 26（entry 0xe50b40，body_end(excl) 0xe50ba1，97B） |
| 调用方 | 同 B6 wrapper（0 直接边，间接装配） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) FreqLimitForImagesInfer() core.HandlerFunc {
    return func(c core.Context) { … }     // func1 = FUNC-0xe50bc0
}
```
- 0xe50b53 `LEA RAX,[0xfd86e0]`+newobject；0xe50b5f `LEA RCX,[0xe50bc0]` 写 [RAX]；m 捕获。
  与 B6 四 wrapper 逐字节同构（仅 func1 地址不同）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| func1 装配 | 0xe50b5f `LEA RCX,[0xe50bc0]`→`MOV [RAX],RCX` |
| 闭包类型 | 0xe50b53 `LEA RAX,[0xfd86e0]` |

## 未决问题（置信声明）
1. 同 B6 wrapper 未决 1。

## 证据分级
E1 闭包型；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
"""

_A_0BC0 = """# FUNC-0xe50bc0 — `middleware.(*middleware).FreqLimitForImagesInfer.func1`（通用推理限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 B6） |
| 源位 | middle_freq_limit.go:984（DWARF） |
| 指令数 | 384（entry 0xe50bc0，body_end(excl) 0xe5140a） |
| 调用方 | wrapper FUNC-0xe50b40；调用目标 checkApikeyLimitForImages（FUNC-0xe49ac0 @0xe51205 直呼） |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架=FUNC-0xe4bbc0 同族，差异仅参数型/常量地址——关键坐标逐函数钉扎如下）
```go
func(c core.Context) {
    req := c.Request(); var bodyBytes []byte
    if req.Body != nil { bodyBytes, _ = io.ReadAll(io.Reader(req.Body)) }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))            // WriterTo 双分支同构
    reply := &images_service_entity.ImagesInferParam{}                                // newobject 0x10a2500 @0xe50da7（13 字段已解码）
    if err := c.ShouldBindJSON(reply); err != nil {                                // 型 0xf15d20 @0xe50dca（slot50 @+0x1a8）
        log.Error(c, err.Error(), c.Mid())
        h := c.ResponseWriter().Header()
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{Error:{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」}})
        return
    }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    samples := 1                                                                    // 0xe511cb `MOV qword [RSP+0x60],0x1`（栈局部）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, &samples)
                                                                    // 0xe511dc RDI=[reply]/0xe511df RSI=[+0x8]（Model 串）/0xe511fb LEA R8,[RSP+0x60]（&samples）；CALL 0xe49ac0 @0xe51205
    if httpCode == 200 { return }                                 // 0xe51205 `CMP RAX,0xc8`+0xe5120b JZ 0xe513e4
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason}})
}
```
- ImagesInferParam（0x10a2500 运行时解码 13 字段）：Model(@0x0)/InitImage(@0x10)/ImageFormat(@0x20)/ApplyType(@0x28)/SafetyCheckScene(@0x38)/ImageOutputFormat(@0x40)/SelectOutput(@0x48)/SrcS3(@0x50)/SrcS3OriginalName(@0x58)/ReqModelProtocol(@0x68)（10×*string）/SafetyChecker(@0x30 *bool)/SkipCache(@0x60 *bool)/MMApiBaseParam(@0x70)。
- 无默认值块/Marshal 回填（与 Generations 对照，asm 缺省核对）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 型 0xf15d20 @0xe50dca；参数对象 newobject 0x10a2500 @0xe50da7 |
| 栈局部 Samples | 0xe511cb `MOV qword [RSP+0x60],0x1` |
| 限流调用 | 0xe511dc RDI=[reply]/0xe511df RSI=[+0x8]（Model 串）/0xe511fb LEA R8,[RSP+0x60]（&samples）；CALL 0xe49ac0 @0xe51205 |
| 放行 | 0xe51205 `CMP RAX,0xc8`+0xe5120b JZ 0xe513e4 |

## 未决问题（置信声明）
1. &samples（常量 1）解读同 B6 StyleTransfer（该端点按 1 张图计额；asm 传参形态实证，置信 A）。
2. 型含 Samples 字段者（BoxTextGen/Document/IDPicture/AdsPicture）限流仍按栈局部 &1 计额——限流计数与业务字段分离（asm 实证，置信 A）。

## 证据分级
E1 类型（ImagesInferParam 13 字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

def build_analysis(fid):
    m = {f[0]: f for f in FUNCS}
    bodies = {
        "FUNC-0xe4c420": _A_C420, "FUNC-0xe4c4a0": _A_C4A0,
        "FUNC-0xe4cd00": _A_CD00, "FUNC-0xe4cd80": _A_CD80,
        "FUNC-0xe4d5e0": _A_D5E0, "FUNC-0xe4d660": _A_D660,
        "FUNC-0xe4dec0": _A_DEC0, "FUNC-0xe4df40": _A_DF40,
        "FUNC-0xe4e7a0": _A_E7A0, "FUNC-0xe4e820": _A_E820,
        "FUNC-0xe4f080": _A_F080, "FUNC-0xe4f100": _A_F100,
        "FUNC-0xe4f980": _A_F980, "FUNC-0xe4fa00": _A_FA00,
        "FUNC-0xe50260": _A_0260, "FUNC-0xe502e0": _A_02E0,
        "FUNC-0xe50b40": _A_0B40, "FUNC-0xe50bc0": _A_0BC0,
    }
    return (bodies[fid].replace("__SRC__", m[fid][5])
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
            "export_log": "ghidra_proj/export_p06_b8.log",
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
                      "（Context 槽位表 ART-P06-094 沿革）；与 B5 已记录调用契约（checkApikeyLimitForImages "
                      "(m,c,Model,&samples)）逐寄存器复核一致——本批 9 func1 全部传栈局部 &1",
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
                 "P06-B8 登记脚本（MOD-011 图片闭包族第二批 9 对 18 函数：Doodle/PanoramaGen/BoxTextGen/"
                 "Document/IDPicture/AdsPicture/SR/InPaint/Infer——全部 StyleTransfer 形态（无默认值块/"
                 "Marshal 回填；核心调用 (Model,&栈局部 1)）；9 参数类型全字段解码（5-13 字段）；四处型含 "
                 "Samples 字段仍传栈局部 &1——限流计数与业务字段分离实证；AdsPicture func1 389 指令（+5 非"
                 "调用编排差异如实记录）；程序化锚点提取+逐函数坐标钉扎；7/7→18/18 反编译成功 E5；登记纪律="
                 "写入前拒绝+回滚验证+拒绝负测；生产事务载体：最终门禁在包络内+包络外零验证器；自带双形状"
                 "自测/结构自检/四类预检守卫）"))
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
    td = tempfile.mkdtemp(prefix="p06b8refusal-")
    try:
        subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                       stdout=open(os.path.join(td, "base.tar"), "wb"))
        subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
        _overlay_test_tree(td)
        sentinel_path = os.path.join(td, "analysis/function_reports/FUNC-0xe4c420/analysis.md")
        os.makedirs(os.path.dirname(sentinel_path), exist_ok=True)
        sentinel = b"P06-B8 REFUSAL-TEST SENTINEL - must remain byte-identical\n"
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
    td = tempfile.mkdtemp(prefix="p06b8rollback-")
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
        sys.exit("usage: p06_b8_register.py <ANCHOR_ISO8601Z>")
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
    final_rows = len(ar) - 1 + 91  # 90 report artifacts + script row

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
        "FUNC-0xe4c420": ("CALL_GRAPH", "E5", "original/app",
          "图片涂鸦限流闭包工厂：同族 0xfd86e0 形态，func1=0xe4c4a0",
          "与 B6 wrapper 逐字节同构（仅 func1 地址）；0 直接边=接口值装配实证"),
        "FUNC-0xe4c4a0": ("DATA_FLOW", "E5", "original/app",
          "图片涂鸦限流闭包：B6 StyleTransfer 骨架；ImagesDoodleParam 8 字段解码；核心调用 (Model,&栈局部1)",
          "栈局部 0xe4caab MOV 1+LEA R8——限流计数与业务 Samples 字段分离（型含 Samples 字段者亦然）；"
          "CALL 0xe49ac0 @0xe4cae5；无默认值块/Marshal 回填"),
        "FUNC-0xe4cd00": ("CALL_GRAPH", "E5", "original/app",
          "全景图生成限流闭包工厂：同族 0xfd86e0 形态，func1=0xe4cd80",
          "与 B6 wrapper 逐字节同构（仅 func1 地址）；0 直接边=接口值装配实证"),
        "FUNC-0xe4cd80": ("DATA_FLOW", "E5", "original/app",
          "全景图生成限流闭包：B6 StyleTransfer 骨架；ImagesPanoramaGenParam 5 字段解码；核心调用 (Model,&栈局部1)",
          "栈局部 0xe4d38b MOV 1+LEA R8——限流计数与业务 Samples 字段分离（型含 Samples 字段者亦然）；"
          "CALL 0xe49ac0 @0xe4d3c5；无默认值块/Marshal 回填"),
        "FUNC-0xe4d5e0": ("CALL_GRAPH", "E5", "original/app",
          "文字框图生成限流闭包工厂：同族 0xfd86e0 形态，func1=0xe4d660",
          "与 B6 wrapper 逐字节同构（仅 func1 地址）；0 直接边=接口值装配实证"),
        "FUNC-0xe4d660": ("DATA_FLOW", "E5", "original/app",
          "文字框图生成限流闭包：B6 StyleTransfer 骨架；ImagesBoxTextGenParam 8 字段解码；核心调用 (Model,&栈局部1)",
          "栈局部 0xe4dc6b MOV 1+LEA R8——限流计数与业务 Samples 字段分离（型含 Samples 字段者亦然）；"
          "CALL 0xe49ac0 @0xe4dca5；无默认值块/Marshal 回填"),
        "FUNC-0xe4dec0": ("CALL_GRAPH", "E5", "original/app",
          "文档理解限流闭包工厂：同族 0xfd86e0 形态，func1=0xe4df40",
          "与 B6 wrapper 逐字节同构（仅 func1 地址）；0 直接边=接口值装配实证"),
        "FUNC-0xe4df40": ("DATA_FLOW", "E5", "original/app",
          "文档理解限流闭包：B6 StyleTransfer 骨架；ImagesDocumentParam 10 字段解码；核心调用 (Model,&栈局部1)",
          "栈局部 0xe4e54b MOV 1+LEA R8——限流计数与业务 Samples 字段分离（型含 Samples 字段者亦然）；"
          "CALL 0xe49ac0 @0xe4e585；无默认值块/Marshal 回填"),
        "FUNC-0xe4e7a0": ("CALL_GRAPH", "E5", "original/app",
          "证件照限流闭包工厂：同族 0xfd86e0 形态，func1=0xe4e820",
          "与 B6 wrapper 逐字节同构（仅 func1 地址）；0 直接边=接口值装配实证"),
        "FUNC-0xe4e820": ("DATA_FLOW", "E5", "original/app",
          "证件照限流闭包：B6 StyleTransfer 骨架；ImagesIDPictureParam 12 字段解码；核心调用 (Model,&栈局部1)",
          "栈局部 0xe4ee2b MOV 1+LEA R8——限流计数与业务 Samples 字段分离（型含 Samples 字段者亦然）；"
          "CALL 0xe49ac0 @0xe4ee65；无默认值块/Marshal 回填"),
        "FUNC-0xe4f080": ("CALL_GRAPH", "E5", "original/app",
          "广告图生成限流闭包工厂：同族 0xfd86e0 形态，func1=0xe4f100",
          "与 B6 wrapper 逐字节同构（仅 func1 地址）；0 直接边=接口值装配实证"),
        "FUNC-0xe4f100": ("DATA_FLOW", "E5", "original/app",
          "广告图生成限流闭包：B6 StyleTransfer 骨架；ImagesAdsPictureParam 7 字段解码；核心调用 (Model,&栈局部1)",
          "栈局部 0xe4f70b MOV 1+LEA R8——限流计数与业务 Samples 字段分离（型含 Samples 字段者亦然）；"
          "CALL 0xe49ac0 @0xe4f760；无默认值块/Marshal 回填"),
        "FUNC-0xe4f980": ("CALL_GRAPH", "E5", "original/app",
          "超分辨率限流闭包工厂：同族 0xfd86e0 形态，func1=0xe4fa00",
          "与 B6 wrapper 逐字节同构（仅 func1 地址）；0 直接边=接口值装配实证"),
        "FUNC-0xe4fa00": ("DATA_FLOW", "E5", "original/app",
          "超分辨率限流闭包：B6 StyleTransfer 骨架；ImagesSRParam 11 字段解码；核心调用 (Model,&栈局部1)",
          "栈局部 0xe5000b MOV 1+LEA R8——限流计数与业务 Samples 字段分离（型含 Samples 字段者亦然）；"
          "CALL 0xe49ac0 @0xe50045；无默认值块/Marshal 回填"),
        "FUNC-0xe50260": ("CALL_GRAPH", "E5", "original/app",
          "图像修补限流闭包工厂：同族 0xfd86e0 形态，func1=0xe502e0",
          "与 B6 wrapper 逐字节同构（仅 func1 地址）；0 直接边=接口值装配实证"),
        "FUNC-0xe502e0": ("DATA_FLOW", "E5", "original/app",
          "图像修补限流闭包：B6 StyleTransfer 骨架；ImagesInPaintParam 9 字段解码；核心调用 (Model,&栈局部1)",
          "栈局部 0xe508eb MOV 1+LEA R8——限流计数与业务 Samples 字段分离（型含 Samples 字段者亦然）；"
          "CALL 0xe49ac0 @0xe50925；无默认值块/Marshal 回填"),
        "FUNC-0xe50b40": ("CALL_GRAPH", "E5", "original/app",
          "通用推理限流闭包工厂：同族 0xfd86e0 形态，func1=0xe50bc0",
          "与 B6 wrapper 逐字节同构（仅 func1 地址）；0 直接边=接口值装配实证"),
        "FUNC-0xe50bc0": ("DATA_FLOW", "E5", "original/app",
          "通用推理限流闭包：B6 StyleTransfer 骨架；ImagesInferParam 13 字段解码；核心调用 (Model,&栈局部1)",
          "栈局部 0xe511cb MOV 1+LEA R8——限流计数与业务 Samples 字段分离（型含 Samples 字段者亦然）；"
          "CALL 0xe49ac0 @0xe51205；无默认值块/Marshal 回填"),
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
        r[14] = ("P06-B8：asm+伪代码（18/18 反编译成功）+类型/接口/常量 ELF 解码一致（E5）；"
                 "9 参数类型全字段解码；限流计数与业务 Samples 字段分离实证；R02+ 留 P07")
    assert_cols(new_fp, 15, "function_progress(new)")

    # ---- module_tasks MOD-011 ----
    mti = [i for i, r in enumerate(new_mt) if r and r[0] == MODULE]
    assert len(mti) == 1
    i = mti[0]
    assert new_mt[i][5] == "40", new_mt[i][5]
    new_mt[i][5] = "58"
    new_mt[i][13] = ("P06-B8/S-20261126-038：58/269 函数 F06_SEMANTIC_ANALYZED（B2 前缀族 8+五复杂核心 5+"
                     "已识别依赖 5+依赖闭合与限流核心 5+图片闭包族首批 10+语音/审核链 7+图片闭包族第二批 18："
                     "Doodle/PanoramaGen/BoxTextGen/Document/IDPicture/AdsPicture/SR/InPaint/Infer 九对）；"
                     "middle_freq_limit.go 图片闭包族余量 18 函数（9 对）与 ParamValidate 前缀族留后续子批；"
                     "P07 重建未开始故 IN_PROGRESS")
    assert_cols(new_mt, 14, "module_tasks(new)")

    # ---- batch_tasks P06-B8 ----
    new_bt.append([BATCH, MODULE, "MOD-011 图片闭包族第二批（9 对 wrapper/func1）",
                   "adaptive_mini_batch_image_closure_family_2",
                   ";".join(fids), 18, "SMALL(26-389 指令；18/18 反编译成功)",
                   "P06-B7", "1", "1", "COMPLETED", SESSION,
                   "analysis/disassembly/db v1.2(ART-P04-007..017);analysis/metadata/gin_core_interface_methods.json(ART-P06-094);tracking/csv/function_master.csv(ART-P02-001);ghidra_proj/tpg_app.gpr",
                   f"analysis/function_reports/FUNC-0xe4c420..FUNC-0xe50bc0(ART-P06-{ART_BASE}..ART-P06-{ART_BASE + 89});tracking/csv/function_progress.csv",
                   "18/18 asm+反编译三方一致；9 参数类型全字段解码（5-13 字段）；限流计数与业务 Samples 字段"
                   "分离实证（四处型含 Samples 仍传栈局部 &1）；程序化锚点提取+逐函数坐标钉扎；双轨状态 F06+R01 落表",
                   "checkpoint 计划『P06-B7+』（复审通过后启动）；图片闭包族余 9 对+ParamValidate 前缀族留后续子批"])
    assert_cols(new_bt, 16, "batch_tasks(new)")

    # ---- project_tasks P06-B8 ----
    new_pt.append([TASK, "P06", "P06-B8 MOD-011 图片闭包族第二批语义分析（9 对 18 函数）",
                   "P06-B7 复审通过后按 checkpoint 计划启动：Doodle/PanoramaGen/BoxTextGen/Document/IDPicture/"
                   "AdsPicture/SR/InPaint/Infer 九对 wrapper/func1；18/18 反编译成功 E5；9 参数类型全字段解码",
                   "P06-B7", "", "COMPLETED", "AI", "",
                   "automation/scripts/p06_b8_register.py;ghidra_proj/export_p06_b8.log",
                   "automation/scripts/p06_b8_register.py;automation/validators/p06_registry_validation.json;analysis/function_reports/FUNC-0xe4c420..FUNC-0xe50bc0;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "18/18 asm+反编译三方一致；限流计数与业务 Samples 分离实证；036 v30 快照与本批提交树同步；"
                   "记录时间==定点提交时间",
                   T, T,
                   f"ART-P06-{ART_BASE}..{ART_BASE + 89} 新登记；{ART_BASE + 90} 登记脚本；EV-P06-049..057；"
                   "function_progress 18 行 F06+R01；ART-P02-002 v11 重登记；module_tasks 58/269；ISSUE 零新增"])
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- session_history S-20261126-035 ----
    new_sh.append([SESSION, "2026-11-26",
                   "P06-B8 图片闭包族第二批语义分析（9 对 18 函数）",
                   "P06", BATCH, ";".join(fids),
                   "P06-B7 复审通过后按 checkpoint 计划启动：9 对 wrapper/func1（26/384-389 指令；18/18 反编译"
                   "成功）程序化锚点提取+逐函数坐标钉扎。语义结论：wrapper 与 B6 逐字节同构；九个 func1 全部 "
                   "StyleTransfer 形态（body 保回填+ShouldBindJSON+绑定错误信封+核心调用 (Model,&栈局部 1)+"
                   "200 放行/超限 codeText 信封；无默认值块/Marshal 回填）；9 参数类型全字段解码："
                   "ImagesDoodleParam 8/ImagesPanoramaGenParam 5/ImagesBoxTextGenParam 8/ImagesDocumentParam 10/"
                   "ImagesIDPictureParam 12/ImagesAdsPictureParam 7/ImagesSRParam 11/ImagesInPaintParam 9/"
                   "ImagesInferParam 13——其中 BoxTextGen/Document/IDPicture/AdsPicture 型含 Samples 字段但限流"
                   "仍传栈局部 &1（限流计数与业务字段分离实证）；AdsPicture func1 389 指令（+5 非调用编排差异"
                   "如实记录）。036 v30 快照在本批最终文件集重生成",
                   "automation/scripts/p06_b8_register.py;ghidra_proj/export_p06_b8.log;analysis/function_reports/FUNC-0xe4c420..FUNC-0xe50bc0;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "0", "0", "ISSUE-P02-001(OPEN);ISSUE-P06-001..044(CLOSED)",
                   f"{ROOT}/tracking/session/session_checkpoint.json",
                   "P06-B8+：MOD-011 图片闭包族余量（9 对：ExtractImageFeature/SamClickMatting/SamAutoMask/"
                   "ChangeBg/Color/Ocr/AutoRmWatermark/OcrTable/SimpleDraw）（AGENTS §8 自适应子批；纪律沿用）；"
                   "ParamValidate 前缀族；P05-005 行表回填并行",
                   "复现命令：python3 automation/scripts/p06_b8_register.py --self-test 与 "
                   "--test-no-post-envelope-exit（应 PASS）；--test-refusal 与 --test-rollback（主检出，依赖 "
                   "git 历史，应 PASS）；git archive HEAD 干净副本运行验证器应 PASS；Ghidra 导出命令与日志见 "
                   "ghidra_proj/export_p06_b8.log；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"])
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
    new_c["next_session_plan"] = ("P06-B8+：MOD-011 图片闭包族余量（9 对：ExtractImageFeature/SamClickMatting/"
     "SamAutoMask/ChangeBg/Color/Ocr/AutoRmWatermark/OcrTable/SimpleDraw）（AGENTS §8 自适应子批推进；"
     "登记脚本沿用写入前拒绝+回滚验证+拒绝负测纪律；EV 编号零填充惯例延续）；ParamValidate 前缀族；"
     "P05-005 行表回填并行")
    new_c["notes"] = (c.get("notes", "") +
     f" P06-B8（{SESSION}，2026-11-26）：图片闭包族第二批 9 对 18 函数完成（18/18 反编译成功 E5）——9 参数"
     f"类型全字段解码；限流计数与业务 Samples 字段分离实证（四处型含 Samples 仍传栈局部 &1）。036 v30 快照同步。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B8 ({SESSION}): image-closure family second tranche — 9 pairs / 18 functions (18/18 decompiled "
     f"OK, E5). All func1 closures are StyleTransfer-shaped with (Model, &stack-local 1) core calls; nine "
     f"param types decoded in full (5-13 fields); four types carry a Samples field yet limiting still uses "
     f"the stack-local &1 — limiter counting decoupled from the business field (asm-pinned). 036 snapshot v30.")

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
        assert r[10] == "29", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "30"
        r[11] = T
        r[12] = SESSION
        r[13] = ("VAL-P06-002 验证记录（v30：P06-B8 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        fp_row = new_ar[byid2["ART-P02-002"]]
        assert fp_row[10] == "10", fp_row[10]
        fp_row[8] = str(os.path.getsize(fp_path))
        fp_row[9] = sha256(fp_path)
        fp_row[10] = "11"
        fp_row[11] = T
        fp_row[12] = SESSION
        fp_row[13] = ("28214 行 F01_DISCOVERED / R00_NOT_STARTED 起表；v11（P06-B8/S-20261126-038）："
                      "18 行图片闭包族第二批（Doodle/PanoramaGen/BoxTextGen/Document/IDPicture/AdsPicture/SR/"
                      "InPaint/Infer 九对 wrapper/func1）升至 F06_SEMANTIC_ANALYZED/R01_SOURCE_IDENTIFIED"
                      "（MOD-011 累计 58 行 F06），sha/size 随写入重算")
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
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b8gate-"), "gate.json")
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
    print("OK P06-B8 records written with anchor", T)


if __name__ == "__main__":
    main()
