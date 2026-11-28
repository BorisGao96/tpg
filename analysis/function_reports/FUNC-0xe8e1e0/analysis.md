// analysis.md — P06-B12 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe8e1e0 — `middleware.(*middleware).replaceToolsQueryValue`（工具 query 改写）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (m *middleware) replaceToolsQueryValue(c gin-core.Context, tools []ToolStruct, promptParamsMap map[string]string, messageTpl []PromptTemplateMessage) ([]ToolStruct, int)` |
| 源位 | middle_process_prompt.go:317（DWARF） |
| 指令数 | 234（entry 0xe8e1e0，body_end(excl) 0xe8e6af，body 1231B；master 槽位 1248B，两口径并存） |
| 调用方 | updateParamByPrompt @0xe8b333（system 分支）/@0xe8baf3（user 分支），rel32 自证 ✓；下游 getToolsQueryValue（间接 funcval，DB CALL_COMPUTED 候选×2） |

## 语义（伪源码重建；asm+伪代码一致）
```go
func (m *middleware) replaceToolsQueryValue(c core.Context, tools []ToolStruct, promptParamsMap map[string]string, messageTpl []PromptTemplateMessage) ([]ToolStruct, int) {
    for i := range tools {                                   // 元素 48B（6 qword）
        t := tools[i]
        if t.Name == "web_search" {                          // len10：0x726165735f626577 "web_sear"+0x6863 "ch"
            if t.<cfgPtr@(元素+3 qword)> != 0 {
                q := m.getToolsQueryValue(c, <query 字段@cfg+0x10>, promptParamsMap, messageTpl)
                if q == "" {
                    log.Error(c, ["prompt_template_params_miss_tool", <串@cfg+0x10>, promptParamsMap])
                    return tools, 10112                      // 0x2780
                }
                *(string*)(cfg+0x10) = q                     // 改写 web_search 查询字段
            }
        } else if t.Name == "retrieval" {                    // len9：0x6176656972746572 "retrieva"+'l'
            if t.<cfgPtr@(元素+4 qword)> != 0 {
                q := m.getToolsQueryValue(...)
                if q == "" { log.Error(...); return tools, 10112 }
                *(string*)(cfg+0x20) = q                     // 改写 retrieval 查询字段（+0x20，与 web_search 的 +0x10 区分）
            }
        }
    }
    return tools, 0
}
```

## 工具字段映射矩阵（任务指定产出）
| 工具名 | 判定字节 | Config 指针槽位 | 被改写字段偏移 | 失败码 |
|---|---|---|---|---|
| web_search | len10 0x726165735f626577+0x6863 | 元素第 4 qword（puVar4[3]） | cfg+0x10 | 10112 |
| retrieval | len9 0x6176656972746572+'l' | 元素第 5 qword（puVar4[4]） | cfg+0x20 | 10112 |
| 其他 | — | 跳过（不改写） | — | — |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 名比较 | web_search/retrieval 立即数 CMP（asm 头部） |
| 改写 | *(cfg+0x10)=q / *(cfg+0x20)=q（MOV [reg+0x10/0x20] 双字 store，伪代码 iStack_20+0x10/local_18+0x20 锚定） |
| 失败 | log.Error(c,[miss_tool 串, val, map]) + ECX=0x2780 |

## 未决问题
1. ToolStruct/cfg 元素结构命名 → E1 专项（偏移/步长 A）。

## 证据分级
E1 立即数解码；E2 asm/伪代码逐坐标；E3 DB 边（←0xe8a2c0 DIRECT ×2）；E5 一致。
