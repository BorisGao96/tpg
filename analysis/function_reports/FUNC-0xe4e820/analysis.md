// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::func1
// function_id: FUNC-0xe4e820
# FUNC-0xe4e820 — `middleware.(*middleware).FreqLimitForImagesIDPicture.func1`（证件照限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 B6） |
| 源位 | middle_freq_limit.go:833（DWARF） |
| 指令数 | 384（entry 0xe4e820，body_end(excl) 0xe4f06b，body 2123B；master pclntab 槽位 2144B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | wrapper FUNC-0xe4e7a0；调用目标 checkApikeyLimitForImages（FUNC-0xe49ac0 @0xe4ee60 直呼） |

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
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{Error:{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」})
        return
    }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    samples := 1                                                                    // 0xe4ee2b `MOV qword [RSP+0x60],0x1`（栈局部）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, &samples)
                                                                    // 0xe4ee3c RDI=[reply]/0xe4ee3f RSI=[+0x8]（Model 串）/0xe4ee5b LEA R8,[RSP+0x60]（&samples——型有 Samples(@0x28) 字段但 asm 零解引用，恒 &1）；CALL 0xe49ac0 @0xe4ee60
    if httpCode == 200 { return }                                 // 0xe4ee65 `CMP RAX,0xc8`+0xe4ee6b JZ 0xe4f044
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason})
}
```
- ImagesIDPictureParam（0x109dba0 运行时解码 12 字段）：Model(@0x0)/InitImage(@0x10)/ImageFormat(@0x20)/SafetyCheckScene(@0x68)/SrcS3(@0x70)/SrcS3OriginalName(@0x78)（6×*string）/Samples(@0x28 *int)/BgColor(@0x30 *[3]int)/GradientColor(@0x48 *bool)/Size(@0x50 *[2]int)/SafetyChecker(@0x60 *bool)/MMApiBaseParam(@0x80)。
- 无默认值块/Marshal 回填（与 Generations 对照，asm 缺省核对）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 型 0xf15ca0 @0xe4ea2a；参数对象 newobject 0x109dba0 @0xe4ea07 |
| samples 计额 | 0xe4ee2b `MOV qword [RSP+0x60],0x1`（常量初始化；型有 Samples(@0x28) 字段但 asm 零解引用——恒 &1，v2 逐指令核实） |
| 限流调用 | 0xe4ee3c RDI=[reply]/0xe4ee3f RSI=[+0x8]（Model 串）/0xe4ee5b LEA R8,[RSP+0x60]（&samples——型有 Samples(@0x28) 字段但 asm 零解引用，恒 &1）；CALL 0xe49ac0 @0xe4ee60 |
| 放行 | 0xe4ee65 `CMP RAX,0xc8`+0xe4ee6b JZ 0xe4f044 |

## 未决问题（置信声明；v2（P06-B8-R2）：CALL 坐标修正——v1 误用 CMP 地址；samples 计额逐函数核实，复审 P06-B8 指正）
1. samples 计额恒为栈局部 &1（0xe4ee2b 常量初始化；型有 Samples(@0x28) 字段但整函数对该偏移零解引用——逐指令核实，v2）。
2. 家族注记（v2 修正）：本批 9 函数中仅 FUNC-0xe4f100（AdsPicture）存在 samples 条件覆盖块（默认 1、reply.Samples 非空取请求值）——v1 的全称结论“限流计数与业务字段分离”被该反例证伪并撤回（复审 P06-B8 指正）。

## 证据分级
E1 类型（ImagesIDPictureParam 12 字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
