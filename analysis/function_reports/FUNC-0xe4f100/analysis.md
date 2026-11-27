// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::func1
// function_id: FUNC-0xe4f100
# FUNC-0xe4f100 — `middleware.(*middleware).FreqLimitForImagesAdsPicture.func1`（广告图生成限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 B6） |
| 源位 | middle_freq_limit.go:870（DWARF） |
| 指令数 | 389（entry 0xe4f100，body_end(excl) 0xe4f965，body 2149B；master pclntab 槽位 2176B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | wrapper FUNC-0xe4f080；调用目标 checkApikeyLimitForImages（FUNC-0xe49ac0 @0xe4f751 直呼） |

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
    samples := 1                                                                    // 0xe4f70b `MOV qword [RSP+0x60],0x1`（默认 1）
    if reply.Samples != nil { samples = *reply.Samples }                            // 0xe4f714-0xe4f728：MOV R9,[RDX+0x28]/TEST R9/`JZ 0xe4f72d`/MOV R9,[R9]/MOV [RSP+0x60],R9（0x28=Samples *int；v2 补录）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, &samples)
                                                                    // 0xe4f72d RDI=[reply]/0xe4f730 RSI=[+0x8]（Model 串）/0xe4f74c LEA R8,[RSP+0x60]（&samples——覆盖后值，见下方覆盖块）；CALL 0xe49ac0 @0xe4f751
    if httpCode == 200 { return }                                 // 0xe4f760 `CMP RAX,0xc8`+0xe4f766 JZ 0xe4f93c
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason})
}
```
- ImagesAdsPictureParam（0x1073fa0 运行时解码 7 字段）：Model(@0x0)/Kw(@0x10)/Src(@0x30)（3×*string）/Whratio(@0x20 *int)/Samples(@0x28 *int)/SafetyChecker(@0x40 *bool)/MMApiBaseParam(@0x48)。
- 无默认值块/Marshal 回填（与 Generations 对照，asm 缺省核对）。
   （389 指令（+5 恰为 samples 条件覆盖块 5 条——v2 修正归因：v1 误作编排差异，复审指正））

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 型 0xf15aa0 @0xe4f30a；参数对象 newobject 0x1073fa0 @0xe4f2e7 |
| samples 默认 | 0xe4f70b `MOV qword [RSP+0x60],0x1` |
| 限流调用 | 0xe4f72d RDI=[reply]/0xe4f730 RSI=[+0x8]（Model 串）/0xe4f74c LEA R8,[RSP+0x60]（&samples——覆盖后值，见下方覆盖块）；CALL 0xe49ac0 @0xe4f751 |
| **samples 默认** | 0xe4f70b `MOV qword [RSP+0x60],0x1` |
| **Samples 条件覆盖（v2 补录）** | 0xe4f714 `MOV R9,[RDX+0x28]`（reply.Samples @0x28）+0xe4f720 `TEST R9,R9`+0xe4f723 `JZ 0xe4f72d`+0xe4f725 `MOV R9,[R9]`+0xe4f728 `MOV [RSP+0x60],R9`——非空取 *reply.Samples（复审指正，v1 漏记） |
| 放行 | 0xe4f760 `CMP RAX,0xc8`+0xe4f766 JZ 0xe4f93c |

## 未决问题（置信声明；v2（P06-B8-R2）：CALL 坐标修正——v1 误用 CMP 地址；samples 计额逐函数核实，复审 P06-B8 指正）
1. samples 计额：默认 1（0xe4f70b），reply.Samples(@0x28) 非空时取 *reply.Samples（0xe4f714-0xe4f728 条件覆盖块逐指令实证——v2 补录，复审指正；v1 漏记该块且误称与业务字段分离）。
2. 家族注记（v2 修正）：本批 9 函数中仅 FUNC-0xe4f100（AdsPicture）存在 samples 条件覆盖块（默认 1、reply.Samples 非空取请求值）——v1 的全称结论“限流计数与业务字段分离”被该反例证伪并撤回（复审 P06-B8 指正）。

## 证据分级
E1 类型（ImagesAdsPictureParam 7 字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
