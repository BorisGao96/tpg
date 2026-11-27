# FUNC-0xe5f120 — `middleware.(*middleware).ParamValidateForNoFilter.func1`（轻量中止变体）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func1(gin-core.Context c)`；捕获 `m *middleware`；ABI 同族 |
| 源位 | middle_param_validate.go:59 |
| 指令数 | 109（entry 0xe5f120，body_end(excl) 0xe5f345，body 549B；master pclntab 槽位 576B=entry..next entry 含对齐填充，两口径并存） |

## 源码级语义重建
```go
httpCode, errCode, reason := m.checkParamForNoFilter()   // → 0xe60be0（B3, 6688B）
if httpCode == 200 { return }                            // 放行
h := c.ResponseWriter(); hdr := h.Header()               // fun[42]@+0x168 → fun[2]@+0x28
hdr["Content-Type"] = "application/json; charset=utf-8"
codeStr := strconv.FormatInt(int64(errCode), 10)
msg := codeText[errCode] + ":" + reason                  // code_codeText @0x226238
errRes := OpenaiNotStreamErrorResponse{Error:{{Code: codeStr, Message: msg}}}  // @0xfc75a0
c.AbortWithStatusJSON(httpCode, errRes)                  // fun[2]@+0x28；HTTP 码=检查器返回
```
- **轻量变体**：无耗时打点、无 NewLogger、无 getCompletionTraceLogData（asm 中 0xe592a0/0xd1b960 零命中）——
  109 指令 vs 全链版 166。信封/中止/放行语义与全链版一致。

## 跨批依赖
五个跨批依赖（复杂核心 4960–9216B，显式记录留 P06-B3 独立子批，AGENTS §8）：
`(*middleware).checkApikeyLimit`（FUNC-0xe45320, 4960B）、`checkApikeyLimitForEvaluate`（FUNC-0xe46ea0, 6176B）、
`(*middleware).checkParam`（FUNC-0xe5f600, 5600B）、`(*middleware).checkParamForNoFilter`（FUNC-0xe60be0, 6688B）、
`getCompletionTraceLogData`（FUNC-0xe592a0, 9216B）——统一返回 `(httpCode int, errCode int, reason string)`
约定（errCode 为 `app/internal/web/code` 错误码，见 EV-P06-016 的 codeText 互证）。

## 未决问题
1. `checkParamForNoFilter` 内部（"NoFilter" 语义=跳过何种过滤，需 B3 反证）。
2. 注册 URL（MOD-010）。

## 证据分级
E1/E2/E5 同族互证。
