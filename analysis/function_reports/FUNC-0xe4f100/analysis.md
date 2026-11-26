// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::func1
// function_id: FUNC-0xe4f100
# FUNC-0xe4f100 — `middleware.(*middleware).FreqLimitForImagesAdsPicture.func1`（广告图生成限流闭包）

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
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{Error:{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」})
        return
    }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    samples := 1                                                                    // 0xe4f70b `MOV qword [RSP+0x60],0x1`（栈局部）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, &samples)
                                                                    // 0xe4f72d RDI=[reply]/0xe4f730 RSI=[+0x8]（Model 串）/0xe4f74c LEA R8,[RSP+0x60]（&samples——型含 Samples 字段仍传栈局部 &1）；CALL 0xe49ac0 @0xe4f760
    if httpCode == 200 { return }                                 // 0xe4f760 `CMP RAX,0xc8`+0xe4f766 JZ 0xe4f93c
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason})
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
