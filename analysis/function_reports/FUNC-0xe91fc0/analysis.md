// analysis.md — P06-B12 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe91fc0 — `middleware.(*middleware).updateParamByRetrieval.func1`（defer：占位符清理）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func1()`（defer 闭包，捕获 &param） |
| 源位 | middle_process_retrieval.go:94（DWARF） |
| 指令数 | 121（entry 0xe91fc0，body_end(excl) 0xe921f0，body 560B；master 槽位 576B，两口径并存） |
| 调用方 | updateParamByRetrieval 各出口 open-coded defer（funcval@0xe8f7f1 注册；12 条 CALL_COMPUTED 候选边=各出口触发点） |

## 语义（伪源码重建；asm+伪代码一致）
```go
defer func() {   // 注册于主核入口（0xe8f7f1），所有出口（含错误路）执行
    if len(param.Messages)>0 && param.Messages[0].Role=="system" && Content 为 string {
        param.Messages[0].Content = strings.Replace(content, "{{#context#}}", "", -1)   // 13B 标记剥除
    }
    if len(param.Messages)>0 && param.Messages[len-1].Role=="user" && Content 为 string {
        param.Messages[len-1].Content = strings.Replace(content, "{{#context#}}", "", -1)
    }
}()
```
- 设计语义：主核仅在 system 含标记时替换注入；user 消息与任何残余标记由本 defer 兜底剥除，保证下游 LLM 不见到裸占位符。
- 元素步长 0x70（112B/Message）在尾消息寻址（iVar7=idx*0x70）实证。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| system 分支 | Role len6/0x74737973/0x6d65 判定 + Content type hash 0x778cdb8(string) 门 |
| user 分支 | 0x72657375 len4 判定；0x70 步长寻址 |
| Replace | "{{#context#}}" 13B → 空串 ×2 |

## 未决问题
1. []interface{} 型 Content 的残余标记不剥除（仅 string 分支）→ asm 事实 A；是否覆盖全部注入路径→P10。

## 证据分级
E2 asm/伪代码逐坐标；E3 defer funcval 边（CALL_COMPUTED 候选 ×12）；E5 一致。
