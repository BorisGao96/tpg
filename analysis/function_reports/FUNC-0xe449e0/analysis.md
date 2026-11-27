// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::trimMessagesImgBase64
// function_id: FUNC-0xe449e0
# FUNC-0xe449e0 — `middleware.trimMessagesImgBase64`（多模态图片 base64 载荷裁剪）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func trimMessagesImgBase64(messages []Message) []Message`（就地修改并返回） |
| 源位 | middle_freq_limit.go:63（DWARF） |
| 指令数 | 495（entry 0xe449e0，body_end(excl) 0xe45319，body 2361B；master pclntab 槽位 2368B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | checkApikeyLimit @0xe45420（P06-B3：http_req Set 前裁剪，防日志/上下文携带完整 base64） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func trimMessagesImgBase64(messages []Message) []Message {
    for i := range messages {
        content := messages[i].Content.([]any)          // 强断言，失败 panicdottypeE（0xe452e8）
        for j := range content {
            m := content[j].(map[string]any)             // 强断言
            if m["type"] == "image_url" {               // efaceeq 0xe44bf7；键 "type" 4B@0x10ea543
                if imageUrl := m["image_url"].(map[string]any); ok {   // 键 "image_url" 9B@0x10f692c
                    u := flattenString(imageUrl["url"])  // 键 "url" 3B@0x10e98fe；string 或 []any(string/map) 递归拼接
                    if strings.Index(u, "data:image/") >= 0 {              // 0xe44cfa；常量 11B@0x10f8cea
                        u2 := flattenString(imageUrl["url"])
                        parts := strings.Split(u2, ";base64,")               // 0xe44dc3 genSplit；8B@0x10f5637
                        if len(parts) == 2 {
                            imageUrl["url"] = parts[0] + ";base64,"          // 0xe44de7 concatstring2 + 0xe44e14 mapassign——丢弃 base64 载荷
                            m["image_url"] = imageUrl
                        }
                    }
                }
            }
            content[j] = m
        }
        messages[i].Content = content             // convTslice 0xe44ae4 重装箱
    }
    return messages
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Content 强断言 | 0xe44bd1 mapaccess("type")+0xe44bf7 efaceeq；panicdottypeE 0xe452e8 |
| url 平铺 | 伪代码 url 平铺循环区段（string 直接拼/[]any 元素 string 拼/map 值 string 拼——三型 hash 分派 0x778cdb8(*string)/0xd99de76([]any)/0x38a195a4(map)） |
| base64 检测 | 0xe44cfa strings.Index("data:image/" 11B@0x10f8cea) |
| 载荷截断 | 0xe44dc3 genSplit(";base64," 8B@0x10f5637)；len==2 判；0xe44de7 concatstring2(parts[0]+";base64,")；0xe44e14 mapassign_faststr 回写 url/image_url |
| 重装箱 | 0xe44ae4 convTslice；Content 回写 messages[i] |

## 未决问题（置信声明）
1. Message 结构（0x1068120，0x70B）：Role string@0x0 / Content any@0x10 / Name string@0x20 / FunctionCall slice@0x30 / ToolCalls slice@0x48 / ToolCallId string@0x60（本批 rtype 解码，置信 A）。
2. flattenString 的精确 Go 形态（strings.Builder vs concat 循环）未命名；行为（三型拼接）已证。

## 证据分级
E1 类型/接口（Message 6 字段、map/slice hash 分派）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
