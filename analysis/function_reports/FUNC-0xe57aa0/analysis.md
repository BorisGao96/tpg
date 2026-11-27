// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::func1
// function_id: FUNC-0xe57aa0
# FUNC-0xe57aa0 — `middleware.(*middleware).FreqLimitForAudioSpeech.func1`（语音合成限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 B6 图片 func1） |
| 源位 | middle_freq_limit.go:1486（DWARF） |
| 指令数 | 381（entry 0xe57aa0，body_end(excl) 0xe582cb，body 2091B；master pclntab 槽位 2112B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | wrapper FUNC-0xe57a20；调用目标 checkApikeyLimitForAudioSpeech（FUNC-0xe4ab00 @0xe580c6 直呼） |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架=FUNC-0xe49280，差异=①AudioSpeechParam②无默认值块③核心调用带 (Model, Input) 双串）
```go
func(c core.Context) {
    req := c.Request(); var bodyBytes []byte
    if req.Body != nil { bodyBytes, _ = io.ReadAll(io.Reader(req.Body)) }       // 同族坐标形态
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))            // WriterTo 双分支同构
    reply := &audio_service_entity.AudioSpeechParam{}                             // newobject 0x1088f80（9 字段已解码）
    if err := c.ShouldBindJSON(reply); err != nil {
        log.Error(c, err.Error(), c.Mid())
        h := c.ResponseWriter().Header()
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{Error:{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」}})
        return
    }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    httpCode, errCode, reason := m.checkApikeyLimitForAudioSpeech(c, *reply.Model, *reply.Input)
                                                                    // 0xe5809f-0xe580ae：RDI=[reply]/RSI=[+0x8]（Model 串）；
                                                                    // R8=[+0x10]/R9=[+0x18]（Input 串）@0xe580c6
    if httpCode == 200 { return }                                 // 同族 CMP 0xc8
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason}})
}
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
