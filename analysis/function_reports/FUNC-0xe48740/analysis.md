// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::func1
// function_id: FUNC-0xe48740
# FUNC-0xe48740 — `middleware.(*middleware).FreqLimitForOpenaiImagesGenerations.func1`（OpenAI 图片生成限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 e49280） |
| 源位 | middle_freq_limit.go:380（DWARF） |
| 指令数 | 511（entry 0xe48740，body_end(excl) 0xe491e6，body 2726B；master pclntab 槽位 2752B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | wrapper FUNC-0xe486c0；调用目标 checkApikeyLimitForImages（FUNC-0xe49ac0 @0xe48d38 直呼） |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架=FUNC-0xe49280，差异为①参数型与默认值块②默认后 Marshal 回填）
```go
func(c core.Context) {
    req := c.Request(); var bodyBytes []byte
    if req.Body != nil { bodyBytes, _ = io.ReadAll(io.Reader(req.Body)) }      // 同 e49280 坐标形态
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))           // WriterTo 双分支同构
    reply := &images_service_entity.OpenaiImagesGenerationsParam{}              // newobject 0x107ee00（8 字段已解码）
    if err := c.ShouldBindJSON(reply); err != nil {
        log.Error(c, err.Error(), c.Mid())                                        // 同族
        h := c.ResponseWriter().Header()
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{Error:{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」}})
        return
    }
    // —— 默认值块（0xe4896b-0xe48bb8；逐字段 nil 判 + newobject + 写屏障回存）——
    if reply.Model == nil { reply.Model = ptr("dall-e-3") }                       // +0x10：0xe48973 CMP/0xe4898e 8B@0x10f564f
    if reply.N == nil { reply.N = ptr(1) }                                       // +0x18：0xe489c8/0xe489db int=1
    if reply.Quality == nil { reply.Quality = ptr("standard") }                   // +0x20：0xe48a11/0xe48a2d 8B@0x10f5657
    if reply.Size == nil { reply.Size = ptr("1024x1024") }                        // +0x30：0xe48a68/0xe48a83 9B@0x10f6935
    if reply.ResponseFormat == nil { reply.ResponseFormat = ptr("url") }          // +0x28：0xe48abe/0xe48ad9 3B@0x10e98fe
    if reply.Style == nil { reply.Style = ptr("vivid") }                          // +0x38：0xe48b12/0xe48b2d 5B@0x10eeecc
    if reply.User == nil { reply.User = ptr("") }                                 // +0x40：0xe48b68/0xe48b7b 空串
    b, _ := json.Marshal(*reply)                                                    // 0xe48bc0 convT(0x107ee00)+0xe48bc7 Marshal(0x521c60)
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(b))                     // 0xe48bf5 起同族双分支回填（默认参数回写 body）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, *reply.N)
                                                                    // 0xe48d11 `MOV R9,[reply+0x10]`/RDI=[R9]/RSI=[R9+8]（Model）/
                                                                    // R8=[reply+0x18]（N *int）@0xe48d38
    if httpCode == 200 { return }                                 // 0xe48d40 `CMP RAX,0xc8`
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason}})
}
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
