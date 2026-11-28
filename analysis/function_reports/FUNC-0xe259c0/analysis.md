# FUNC-0xe259c0 — `needConcat`（SSE 尾块拼接判定）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func needConcat(bufferData []sse.Event) bool` |
| 源位 | service_completions.go:4457 |
| 指令数 | 312（entry 0xe259c0，body_end(excl) 0xe25f45，body 1413B；槽位 1440B） |
| 调用方 | appendBufferData @DB 唯一直呼（0xe25f60，A 组）——流式缓冲拼接门控 |

## 语义（伪源码 E2）
```go
func needConcat(bufferData []sse.Event) bool {
    if len(bufferData) == 0 { return false }
    response := new(OpenaiResponse)
    json.Unmarshal(bufferData[len(bufferData)-1].Data, response)   // 尾事件 JSON（err 忽略）
    if len(response.Choices) == 0 { return false }
    content := response.Choices[0].Delta.Content
    if content == "" { return false }                               // efaceeq vs 静态空串头 @0x1af1490（16B 零，E1）
    s := flattenContent(content)                                     // string 直取 | []any 片拼接 | map 值拼接
    for _, p := range [...]string{"<", "<<", "<<var", "<<var_", "v", "va", "var", "var_"} {   // 8 前缀表（asm 常量块直读；"<<var"(5)@0x10ef2be、"v"(1)@0x1aedb30 为去重产物）
        if strings.HasPrefix(s, p) { return true }                   // memequal 前缀
    }
    if i := strings.LastIndex(s, "<<var_"); i >= 0 && strings.LastIndex(s, ">>") < i {
        return true                                                   // 未闭合变量占位符 → 需要继续拼接
    }
    matched, _ := regexp.MatchString("^.*var_[a-zA-Z0-9_]{1,50}$", s)
    return matched
}
```
- 业务含义：检测当前 SSE 增量块是否以"变量占位符"语法（`<<var_…>>`）的不完整片段结尾——是则等待下一块拼接后再处理（appendBufferData 的粘包逻辑）。

## 证据分级
直接证据：asm 312 条、8 前缀常量块、正则串(26B)^.*var_[a-zA-Z0-9_]{1,50}$、"<<"">>"/"<<var_" LastIndex 对、空串 eface 直读。

## 未决问题
无。
