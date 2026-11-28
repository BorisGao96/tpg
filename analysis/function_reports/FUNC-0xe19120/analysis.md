# FUNC-0xe19120 — `getTraceFieldDataInt`

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getTraceFieldDataInt(c core.Context, field string) int` |
| 源位 | service_completions.go:3321 |
| 指令数 | 39（entry 0xe19120，body_end(excl) 0xe191a5，body 133B；master pclntab 槽位 160B 含对齐填充，两口径并存） |
| 调用方 | DB 5 直呼 24 调用点：processMainNotStream ×9、getCompletionTraceLogData ×7、doProcessWhiteAnswerNotStream ×3、doProcessSensitiveInputRejectNotStream ×3、getCompletionTokens ×2 |

## 语义（伪源码 E2）
```go
func getTraceFieldDataInt(c core.Context, field string) int {
    v, ok := c.Get(field)                     // fun[12]=Get（ART-P06-094）
    if !ok { return 0 }
    if i, ok := v.(int); ok { return i }      // int type @0xf3a640（size8/ptr0，E1 实读）
    return 0
}
```
getCompletionTokens 以本函数读 "prompt_tokens" 后 Set "total_tokens"（prompt+completion），构成 token 结算链。

## 证据分级
直接证据：asm 39 条、fun[12] 槽位、int 类型描述符。

## 未决问题
无。
