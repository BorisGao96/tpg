// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::func1
// function_id: FUNC-0xe4cd80
# FUNC-0xe4cd80 — `middleware.(*middleware).FreqLimitForImagesPanoramaGen.func1`（全景图生成限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 B6） |
| 源位 | middle_freq_limit.go:722（DWARF） |
| 指令数 | 384（entry 0xe4cd80，body_end(excl) 0xe4d5cb，body 2123B；master pclntab 槽位 2144B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | wrapper FUNC-0xe4cd00；调用目标 checkApikeyLimitForImages（FUNC-0xe49ac0 @0xe4d3c0 直呼） |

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
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{Error:{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」})
        return
    }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    samples := 1                                                                    // 0xe4d38b `MOV qword [RSP+0x60],0x1`（栈局部）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, &samples)
                                                                    // 0xe4d39c RDI=[reply]/0xe4d39f RSI=[+0x8]（Model 串）/0xe4d3bb LEA R8,[RSP+0x60]（&samples）；CALL 0xe49ac0 @0xe4d3c0
    if httpCode == 200 { return }                                 // 0xe4d3c5 `CMP RAX,0xc8`+0xe4d3cb JZ 0xe4d5a4
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason})
}
```
- ImagesPanoramaGenParam（0x1056680 运行时解码 5 字段）：Model(@0x0)/Prompt(@0x10)（2×*string）/Width(@0x20 *int)/SafetyChecker(@0x28 *bool)/MMApiBaseParam(@0x30)。
- 无默认值块/Marshal 回填（与 Generations 对照，asm 缺省核对）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 型 0xf15de0 @0xe4cf8a；参数对象 newobject 0x1056680 @0xe4cf67 |
| samples 计额 | 0xe4d38b `MOV qword [RSP+0x60],0x1`（常量初始化；类型无 Samples 字段——恒 &1，v2 逐指令核实） |
| 限流调用 | 0xe4d39c RDI=[reply]/0xe4d39f RSI=[+0x8]（Model 串）/0xe4d3bb LEA R8,[RSP+0x60]（&samples）；CALL 0xe49ac0 @0xe4d3c0 |
| 放行 | 0xe4d3c5 `CMP RAX,0xc8`+0xe4d3cb JZ 0xe4d5a4 |

## 未决问题（置信声明；v2（P06-B8-R2）：CALL 坐标修正——v1 误用 CMP 地址；samples 计额逐函数核实，复审 P06-B8 指正）
1. samples 计额恒为栈局部 &1（0xe4d38b 常量初始化；类型无 Samples 字段——0xe4d38b→LEA R8 间无字段解引用，逐指令核实，v2）。
2. 家族注记（v2 修正）：本批 9 函数中仅 FUNC-0xe4f100（AdsPicture）存在 samples 条件覆盖块（默认 1、reply.Samples 非空取请求值）——v1 的全称结论“限流计数与业务字段分离”被该反例证伪并撤回（复审 P06-B8 指正）。

## 证据分级
E1 类型（ImagesPanoramaGenParam 5 字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
