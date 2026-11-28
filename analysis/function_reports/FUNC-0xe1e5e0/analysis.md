# FUNC-0xe1e5e0 — `getImgUrl`

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getImgUrl(messages []Message) ([]string, int)` |
| 源位 | service_completions.go:3773 |
| 指令数 | 199（entry 0xe1e5e0，body_end(excl) 0xe1e98f，body 943B；槽位 960B） |
| 调用方 | processSensitiveQuestionNew @DB 唯一直呼（0xe1ffe0，D 组） |

## 语义（伪源码 E2）
```go
func getImgUrl(messages []Message) ([]string, int) {
    imageUrlArr := []string{}
    splitIdx := 0
    for idx, val := range messages {
        if parts, ok := val.Content.([]any); ok {          // 仅 []any（string hash 显式排除）
            for _, part := range parts {
                m := part.(map[string]any)                  // 硬断言
                if m["type"] == "image_url" {
                    if iu := m["image_url"]; iu != nil {
                        if mm, ok2 := iu.(map[string]any); ok2 {     // 断言失败→nil 跳过
                            if url := mm["url"]; url != nil {
                                imageUrlArr = append(imageUrlArr, url.(string))   // 硬断言
                            }
                        }
                    }
                }
            }
        }
        if idx == len(messages)-1 { splitIdx = len(imageUrlArr) }
    }
    return imageUrlArr, splitIdx
}
```
- 键常量 "type"(4)/"image_url"(9)/"url"(3)（asm LEA E1）；OpenAI 多模态 `{"type":"image_url","image_url":{"url":...}}` 结构直读。

## 证据分级
直接证据：asm 199 条、键常量、两层 nil 容错 + 两处硬断言形态。

## 未决问题
无。
