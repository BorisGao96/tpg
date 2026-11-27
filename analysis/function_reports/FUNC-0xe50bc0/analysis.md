// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::func1
// function_id: FUNC-0xe50bc0
# FUNC-0xe50bc0 — `middleware.(*middleware).FreqLimitForImagesInfer.func1`（通用推理限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 B6） |
| 源位 | middle_freq_limit.go:984（DWARF） |
| 指令数 | 384（entry 0xe50bc0，body_end(excl) 0xe5140b，body 2123B；master pclntab 槽位 2144B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | wrapper FUNC-0xe50b40；调用目标 checkApikeyLimitForImages（FUNC-0xe49ac0 @0xe51200 直呼） |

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
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{Error:{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」})
        return
    }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    samples := 1                                                                    // 0xe511cb `MOV qword [RSP+0x60],0x1`（栈局部）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, &samples)
                                                                    // 0xe511dc RDI=[reply]/0xe511df RSI=[+0x8]（Model 串）/0xe511fb LEA R8,[RSP+0x60]（&samples）；CALL 0xe49ac0 @0xe51200
    if httpCode == 200 { return }                                 // 0xe51205 `CMP RAX,0xc8`+0xe5120b JZ 0xe513e4
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason})
}
```
- ImagesInferParam（0x10a2500 运行时解码 13 字段）：Model(@0x0)/InitImage(@0x10)/ImageFormat(@0x20)/ApplyType(@0x28)/SafetyCheckScene(@0x38)/ImageOutputFormat(@0x40)/SelectOutput(@0x48)/SrcS3(@0x50)/SrcS3OriginalName(@0x58)/ReqModelProtocol(@0x68)（10×*string）/SafetyChecker(@0x30 *bool)/SkipCache(@0x60 *bool)/MMApiBaseParam(@0x70)。
- 无默认值块/Marshal 回填（与 Generations 对照，asm 缺省核对）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 型 0xf15d20 @0xe50dca；参数对象 newobject 0x10a2500 @0xe50da7 |
| samples 计额 | 0xe511cb `MOV qword [RSP+0x60],0x1`（常量初始化；类型无 Samples 字段——恒 &1，v2 逐指令核实） |
| 限流调用 | 0xe511dc RDI=[reply]/0xe511df RSI=[+0x8]（Model 串）/0xe511fb LEA R8,[RSP+0x60]（&samples）；CALL 0xe49ac0 @0xe51200 |
| 放行 | 0xe51205 `CMP RAX,0xc8`+0xe5120b JZ 0xe513e4 |

## 未决问题（置信声明；v2（P06-B8-R2）：CALL 坐标修正——v1 误用 CMP 地址；samples 计额逐函数核实，复审 P06-B8 指正）
1. samples 计额恒为栈局部 &1（0xe511cb 常量初始化；类型无 Samples 字段——0xe511cb→LEA R8 间无字段解引用，逐指令核实，v2）。
2. 家族注记（v2 修正）：本批 9 函数中仅 FUNC-0xe4f100（AdsPicture）存在 samples 条件覆盖块（默认 1、reply.Samples 非空取请求值）——v1 的全称结论“限流计数与业务字段分离”被该反例证伪并撤回（复审 P06-B8 指正）。

## 证据分级
E1 类型（ImagesInferParam 13 字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
