// analysis.md — P06-B12 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe8e6c0 — `middleware.(*middleware).getToolsQueryValue`（query 字段映射/模板渲染）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (m *middleware) getToolsQueryValue(c gin-core.Context, query string, promptParamsMap map[string]string, messageTpl []PromptTemplateMessage) string` |
| 源位 | middle_process_prompt.go:342（DWARF） |
| 指令数 | 245（entry 0xe8e6c0，body_end(excl) 0xe8eb85，body 1221B；master 槽位 1248B，两口径并存） |
| 调用方 | replaceToolsQueryValue（间接 funcval ×2）；无下游业务调用（strings.Replace/concatstring3 纯库） |

## 语义（伪源码重建；asm+伪代码一致；query 为**哨兵字面量**而非真实查询）
```go
func (m *middleware) getToolsQueryValue(c core.Context, query string, m2 map[string]string, tpl []PromptTemplateMessage) string {
    switch query {
    case "user（prompt）":                       // 16B 立即数：0x7088bcef72657375 "user\xef\xbc\x88p" + 0x89ef… "rompt\xef\xbc\x89"（全角括号）@0xe8e6f7/0xe8e70a
        n := len(tpl)
        if n > 0 && tpl[n-1].Role == "user" {    // len4/0x72657375 @0xe8e740/0xe8e746
            content := tpl[n-1].Content.(string)
            for k, v := range m2 {               // mapiterinit(0xf8c260 map 型)@0xe8e899
                content = strings.Replace(content, "{{"+k+"}}", v, -1)   // "{{"/"}}" 2B+2B，concatstring3+strings.Replace 0x514980
            }
            content = strings.Replace(content, "{{#context#}}", "", -1)  // 13B 标记剥除
            return content
        }
        return ""
    case "system（prompt）":                     // 18B @0x1100a7d @0xe8e815（memequal 0x407780，len 门 0x12 @0xe8e7e0）
        if len(tpl) > 0 && tpl[0].Role == "system" {  // len6/0x74737973/0x6d65 @0xe8e847-0xe8e863
            content := tpl[0].Content.(string)
            // 同上 {{k}}→v 全替换 + 剥 {{#context#}}
            return content
        }
        return ""
    }
    return ""
}
```

## query 哨兵→模板字段映射矩阵（任务指定产出）
| query 哨兵 | 字节数/判定坐标 | 模板源 | 渲染规则 |
|---|---|---|---|
| `user（prompt）` | 16B @0xe8e6f7-0xe8e718 | messageTpl 尾元素（Role==user） | {{k}}→promptParamsMap[k] 全替换（迭代序随机）→剥 {{#context#}} |
| `system（prompt）` | 18B @0xe8e7e0-0xe8e828（0x1100a7d） | messageTpl 首元素（Role==system） | 同上 |
| 其他 | — | — | 空串（上游 10112） |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 16B 哨兵 | 0xe8e6ed CMP RSI,0x10；0xe8e6f7/0xe8e70a 双 MOV 立即数；0xe8e701/0xe8e714 CMP |
| 18B 哨兵 | 0xe8e7e0 CMP RSI,0x12；0xe8e815 LEA 0x1100a7d；0xe8e821 memequal |
| 渲染 | 0xe8e899 mapiterinit；strings.Replace 序列；"{{#context#}}" 13B 剥除（尾段） |

## 未决问题
1. map 迭代序随机→多变量替换相互嵌入时的非确定性（{{a}} 值含 {{b}} 时结果依赖迭代序）→ 行为级开放问题，P10 合成用例（asm A）。

## 证据分级
E1 哨兵字面量原图解码；E2 asm/伪代码逐坐标；E3 funcval 间接边（CALL_COMPUTED 候选）；E5 一致。
