# FUNC-0xe1df80 — `getMultiModalText`（服务侧多模态文本提取）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getMultiModalText(messages []Message) ([]string, int)`（DWARF 原型双返回） |
| 源位 | service_completions.go:3751 |
| 指令数 | 334（entry 0xe1df80，body_end(excl) 0xe1e5c5，body 1605B；槽位 1632B） |
| 调用方 | getSplitMessages @0xe1f965（唯一 DB 入边） |

## 语义（伪源码 E2）
```go
func getMultiModalText(messages []Message) ([]string, int) {
    textArr := []string{}
    splitIdx := 0
    for idx, val := range messages {
        switch content := val.Content.(type) {           // Message 112B（0x70），Content any @+0x10（与 B4/B5 解码一致）
        case string:                                     // hash 0x778cdb8
            textArr = append(textArr, content)
        case []any:                                      // hash 0xd99de76
            for _, part := range content {
                m := part.(map[string]any)               // 硬断言（panicdottypeE）
                if m["type"] == "text" {                  // mapaccess1_faststr + efaceeq vs "text"
                    textArr = append(textArr, flattenText(m["text"]))   // 见下
                }
            }
        }
        if idx == len(messages)-1 { splitIdx = len(textArr) }   // 末消息处理前置位（=末消息之前累计数）
    }
    return textArr, splitIdx
}
// flattenText(v)：string→原样；[]any→逐片 string 拼接 / map[string]any→迭代其 value，string 值拼接
```
特征差异（相对 B5 middleware 版）：text 值支持**嵌套扁平化**（string | []any | map 值），且多返回 splitIdx 供 getSplitMessages 定位末消息片段起点。

## 同名撞车区分表（强制项）
| 维度 | 本函数（chat_service，0xe1df80） | middleware.getMultiModalText（0xe646c0，P06-B5） |
|---|---|---|
| 源位 | service_completions.go:3751 | middle_param_validate.go:643 |
| 签名 | (messages) ([]string, int) 双返回 | (messages) []string 单返回 |
| text 值处理 | string / []any / map 值 三层扁平化 | 仅 string 直取（t!="text" 或非 string 跳过） |
| splitIdx | 有 | 无 |
| 调用方 | getSplitMessages（MOD-033） | getPromptTokens（MOD-011，rune 计数） |
身份：binary_id+entry_address 唯一；两函数无调用关系、无共享代码（仅语义同族）。

## 证据分级
直接证据：asm 334 条、类型 hash 0x778cdb8(string)/0xd99de76([]any)/0x38a195a4(map[string]any)、"type"/"text" 键常量。

## 未决问题
无。
