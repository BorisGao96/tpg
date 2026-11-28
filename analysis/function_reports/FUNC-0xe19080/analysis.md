# FUNC-0xe19080 — `getTraceFieldData`

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getTraceFieldData(c core.Context, field string) string` |
| 源位 | service_completions.go:3309 |
| 指令数 | 41（entry 0xe19080，body_end(excl) 0xe1910d，body 141B；master pclntab 槽位 160B 含对齐填充，两口径并存） |
| 调用方 | DB 3 直呼 49 调用点：getCompletionTraceLogData ×43、processSensitiveAnswerCommon ×5、func1 ×1 |

## 语义（伪源码 E2）
```go
func getTraceFieldData(c core.Context, field string) string {
    v, ok := c.Get(field)                     // itab fun[12]@0x78（ART-P06-094 slot12=Get）
    if !ok { return "" }
    if s, ok := v.(string); ok { return s }   // string type @0xf3a4c0 判型
    return ""
}
```
与 B12 组 middleware.getTraceFieldData（0xe5b6a0，41 指令）**同构镜像**（B12-a 导出日志同指令数；包属不同：middleware vs chat_service），行为一致、地址不同、互不引用。

## 证据分级
直接证据：asm 41 条、fun[12] 槽位（ART-P06-094）。

## 未决问题
无。
