# FUNC-0xe5ed00 — `middleware.(*middleware).ParamValidate.func1`（chat 路径参数校验闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func1(gin-core.Context c)`；捕获 `m *middleware`；ABI 同 FreqLimit.func1 |
| 源位 | middle_param_validate.go:39 |
| 指令数 | 166（entry 0xe5ed00，body_end(excl) 0xe5f09f，body 927B；master pclntab 槽位 928B=entry..next entry 含对齐填充，两口径并存） |

## 源码级语义重建
与 `FreqLimit.func1` **完全同构**（166 指令逐块对应），仅两处差异：
1. 检查依赖：`m.checkParam()` → 0xe5f600（asm @0xe5ed68；B3, 5600B）。
2. 打点键：`c.Set("param_validate_cost", ms)`（fun[43]@+0x170 @0xe5edfb；常量 @0x1101f15(19B)；其余流程同）。
响应信封同 OpenaiNotStreamErrorResponse（@0xfc75a0）、日志链同（NewLogger 0xd1b960 + getCompletionTraceLogData
0xe592a0 + zap 0xad58c0）、中止同 AbortWithStatusJSON(httpCode, errRes)（fun[2]@+0x28）。

## 语义含义
ParamValidate 为 chat 链最后一个中间件（FreqLimit→ModelRedirect→**ParamValidate**→handler）；本闭包证明其请求期
成本仅=checkParam 校验 + Set 打点 +（失败时）信封/日志/中止——实际参数 schema 校验逻辑全在 checkParam（B3）。

## 跨批依赖
五个跨批依赖（复杂核心 4960–9216B，显式记录留 P06-B3 独立子批，AGENTS §8）：
`(*middleware).checkApikeyLimit`（FUNC-0xe45320, 4960B）、`checkApikeyLimitForEvaluate`（FUNC-0xe46ea0, 6176B）、
`(*middleware).checkParam`（FUNC-0xe5f600, 5600B）、`(*middleware).checkParamForNoFilter`（FUNC-0xe60be0, 6688B）、
`getCompletionTraceLogData`（FUNC-0xe592a0, 9216B）——统一返回 `(httpCode int, errCode int, reason string)`
约定（errCode 为 `app/internal/web/code` 错误码，见 EV-P06-016 的 codeText 互证）。

## 未决问题
1. `checkParam` 内部（校验哪些请求字段/schema）→ B3。
2. zap level/format 参数（同 FreqLimit.func1）。

## 证据分级
E1/E2/E3/E5 同 FreqLimit.func1（同构互证）。
