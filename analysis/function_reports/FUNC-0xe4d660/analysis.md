// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::func1
// function_id: FUNC-0xe4d660
# FUNC-0xe4d660 — `middleware.(*middleware).FreqLimitForImagesBoxTextGen.func1`（文字框图生成限流闭包）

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
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{Error:{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」})
        return
    }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    samples := 1                                                                    // 0xe4dc6b `MOV qword [RSP+0x60],0x1`（栈局部）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, &samples)
                                                                    // 0xe4dc7c RDI=[reply]/0xe4dc7f RSI=[+0x8]（Model 串）/0xe4dc9b LEA R8,[RSP+0x60]（&samples——型含 Samples 字段仍传栈局部 &1）；CALL 0xe49ac0 @0xe4dca5
    if httpCode == 200 { return }                                 // 0xe4dca5 `CMP RAX,0xc8`+0xe4dcab JZ 0xe4de84
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason})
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
