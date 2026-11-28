# FUNC-0xe1f340 — `messagesDataMask`

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func messagesDataMask(messages []Message, input string, mask string) []Message` |
| 源位 | service_completions.go:3845 |
| 指令数 | 315（entry 0xe1f340，body_end(excl) 0xe1f93d，body 1533B；槽位 1536B 含对齐填充） |
| 调用方 | processSensitiveInput @DB 唯一直呼（0xe02ae0，C 组） |

## 语义（伪源码 E2 + 死存储实证）
```go
func messagesDataMask(messages []Message, input string, mask string) []Message {
    for idx, val := range messages {
        switch content := val.Content.(type) {
        case string:
            messages[idx].Content = strings.Replace(content, input, mask, -1)   // 0x514980；写回（convTstring+写屏障）
        case []any:
            for _, val2 := range content {
                if m, ok := val2.(map[string]any); ok {          // hash 0x38a195a4 判型
                    for key3, val3 := range m {
                        if key3 == "text" {                       // len4 + "text" 直比
                            s := flattenText(val3)                 // string | []any | map 值 扁平化
                            s = strings.Replace(s, input, mask, -1)
                            _ = s                                  // ⚠ 无 mapassign：替换结果丢弃（死存储）
                        }
                    }
                }
            }
        }
    }
    return messages
}
```
**死存储实证（E2/E3）**：[]any 分支的 Replace 后仅有 convTstring（0xe1f6f7）与 concatstring2（0xe1f760），全函数 0 处 mapassign（asm grep 计数=0）——多分片消息的 "text" 值实际**不会被脱敏**，仅 string 型 content 生效。P07 重建应如实复刻或登记差异（受控占位规则禁止静默修正）。

## 证据分级
直接证据：asm 315 条、strings.Replace(-1) 两处、键 "text" 判定、mapassign 缺席（grep=0）。

## 未决问题
1. 死存储是否上游源码缺陷：无法从二进制判定源码意图（可能上游即如此）；登记为行为事实 + ISSUE 建议（由 registrar 评估是否开 ISSUE-P06-B13-*）。
