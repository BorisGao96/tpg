// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::func1
// function_id: FUNC-0xe4bbc0
# FUNC-0xe4bbc0 — `middleware.(*middleware).FreqLimitForImagesStyleTransfer.func1`（风格迁移限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 e49280） |
| 源位 | middle_freq_limit.go:648（DWARF） |
| 指令数 | 384（entry 0xe4bbc0，body_end(excl) 0xe4c40b，body 2123B；master pclntab 槽位 2144B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | wrapper FUNC-0xe4bb40；调用目标 checkApikeyLimitForImages（FUNC-0xe49ac0 @0xe4c200 直呼） |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架=FUNC-0xe49280，差异=①ImagesStyleTransferParam②无默认值块③Samples 传栈局部 &1）
```go
func(c core.Context) {
    req := c.Request(); var bodyBytes []byte
    if req.Body != nil { bodyBytes, _ = io.ReadAll(io.Reader(req.Body)) }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))            // WriterTo 双分支同构
    reply := &images_service_entity.ImagesStyleTransferParam{}                    // newobject 0x1074300（7 字段已解码）
    if err := c.ShouldBindJSON(reply); err != nil {
        log.Error(c, err.Error(), c.Mid())
        h := c.ResponseWriter().Header()
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{Error:{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」}})
        return
    }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    samples := 1                                                                    // 0xe4c1cb `MOV qword [RSP+0x60],0x1`（栈局部）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, &samples)
                                                                    // 0xe4c1dc RDI=[reply+0x0]/RSI=[+0x8]（Model）；
                                                                    // 0xe4c1fb `LEA R8,[RSP+0x60]`（&samples）@0xe4c200
    if httpCode == 200 { return }                                 // 0xe4c205 `CMP RAX,0xc8`/JZ 0xe4c3e4
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason}})
}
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
