# FUNC-0xe1e9a0 — `trimMessagesImgBase64`

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func trimMessagesImgBase64(messages []Message) []Message`（原地改写并返回） |
| 源位 | service_completions.go:3813 |
| 指令数 | 516（entry 0xe1e9a0，body_end(excl) 0xe1f339，body 2457B；槽位 2464B 含对齐填充） |
| 调用方 | Completions @0xdf588c（唯一 DB 入边，作用于深拷贝 tmpParam.Messages） |

## 语义（伪源码 E2）
```go
func trimMessagesImgBase64(messages []Message) []Message {
    for key, val := range messages {
        if imageContent, ok := val.Content.([]any); ok {     // string hash 显式排除
            for key2, val2 := range imageContent {
                m := val2.(map[string]any)                    // 硬断言
                if m["type"] == "image_url" {
                    if iu, ok2 := m["image_url"].(map[string]any); ok2 {
                        urlStr := flatten(iu["url"])           // string | []any | map 值 扁平化
                        if strings.Contains(urlStr, "data:image/") {      // "data:image/"(11) Index>=0
                            s := flatten(iu["url"])            // 二次扁平化（同一值）
                            parts := strings.Split(s, ";base64,")
                            if len(parts) == 2 {
                                iu["url"] = parts[0] + ";base64,"        // 剥除 base64 载荷，保留头
                                m["image_url"] = iu
                            }
                        }
                    }
                }
                imageContent[key2] = m                        // 写回分片
            }
            messages[key].Content = imageContent              // 写回消息（写屏障 gcWriteBarrier2）
        }
    }
    return messages
}
```
- 作用：Completions 记日志/上下文前把内联 base64 图片瘦身——`data:image/png;base64,<payload>` → `data:image/png;base64,`，大幅降低 paramTmpJson/messagesTmpJson 体积。
- 扁平化子程序与 getMultiModalText/getImgUrl 同族（string 直取/[]any 逐片拼接/map 值拼接三层）。

## 证据分级
直接证据：asm 516 条、"data:image/"(11)/";base64,"(8) 常量、Split==2 判定、两处 mapassign 写回。

## 未决问题
无。
