# FUNC-0xe447c0 — `middleware.(*middleware).FreqLimitForEvaluate.func1`（evaluate 路径限流闭包，200 包裹变体）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func1(gin-core.Context c)`；捕获 `m *middleware`；ABI 同 FreqLimit.func1 |
| 源位 | middle_freq_limit.go:49 |
| 指令数 | 104（entry 0xe447c0，body_end(excl) 0xe449c5，body 517B；master pclntab 槽位 544B=entry..next entry 含对齐填充，两口径并存） |

## 源码级语义重建
```go
httpCode, errCode, reason := m.checkApikeyLimitForEvaluate()   // → 0xe46ea0（B3, 6176B）
if errCode == 0 { return }                                     // 放行判定取 errCode（与 FreqLimit 的 httpCode 判定不同位）
h := c.ResponseWriter()                                        // fun[42]@+0x168
hdr := h.Header()                                              // 返回接口 fun[2]@+0x28 = Header
hdr["Content-Type"] = "application/json; charset=utf-8"        // 同族常量/流程
statusText := codeText[errCode]                                // mapaccess1_fast64(code_codeText @0x226238)
errRes := OpenaiForEvaluateResponse{}                          // duffzero 88B；类型 @0x1056140（与 B1 同址）
errRes.Status = "failed"                                       // rodata @0x10f2500(6B)——B1 证据同址
errRes.Reason = statusText + ":" + reason                      // concatstring3（":" len1）
c.AbortWithStatusJSON(200, errRes)                             // fun[2]@+0x28 @0xe4498f，EBX=0xc8 硬编码；
                                                               // convT 装箱 0xe44967
```
- 与 B1 `CompletionsEvaluate.func1` 的响应约定**精确互证**：B1 已恢复该端点"HTTP 200 包裹
  OpenaiForEvaluateResponse{{Status:'failed', Reason:...}}"失败信封（88B/5 字段：Content@0/Reply@16/Choices@32/**Status@56/Reason@72**）；
  本闭包错误路径只写 Status/Reason 两字段、其余零值——与 B1 的字段偏移逐项吻合。
- 无耗时打点、无日志链（104 指令 vs FreqLimit.func1 166）。

## 跨批依赖
五个跨批依赖（复杂核心 4960–9216B，显式记录留 P06-B3 独立子批，AGENTS §8）：
`(*middleware).checkApikeyLimit`（FUNC-0xe45320, 4960B）、`checkApikeyLimitForEvaluate`（FUNC-0xe46ea0, 6176B）、
`(*middleware).checkParam`（FUNC-0xe5f600, 5600B）、`(*middleware).checkParamForNoFilter`（FUNC-0xe60be0, 6688B）、
`getCompletionTraceLogData`（FUNC-0xe592a0, 9216B）——统一返回 `(httpCode int, errCode int, reason string)`
约定（errCode 为 `app/internal/web/code` 错误码，见 EV-P06-016 的 codeText 互证）。

## 未决问题
1. `checkApikeyLimitForEvaluate` 内部逻辑 → B3。
2. evaluate 端点注册 URL（MOD-010 批次，B1 未决延续）。

## 证据分级
E1 类型元数据（OpenaiForEvaluateResponse @0x1056140 与 B1 同址互证）；E2 asm/反编译；E5 三方一致。
