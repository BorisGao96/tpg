// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::getTraceFieldData
// function_id: FUNC-0xe5b6a0
# FUNC-0xe5b6a0 — `middleware.getTraceFieldData`（trace 字段提取 helper：string 断言）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getTraceFieldData(c core.Context, field string) string` |
| 源位 | middle_init_param.go:265 |
| 指令数 | 41（entry 0xe5b6a0，排他端 0xe5b72d，body 141B；master 槽位 160B 含对齐填充，两口径并存） |
| 调用方 | DB 34 条入边，全部来自 FUNC-0xe592a0（getCompletionTraceLogData）——trace 打点构造器专用提取器 |

## 语义（伪源码重建；反编译一致 E5）
```go
func getTraceFieldData(c core.Context, field string) string {
    fieldRet, isExist := c.Get(field)        // Get=slot12@+0x78（0xe5b6bd 实锚）
    if !isExist { return "" }                // 0xe5b6cc TEST CL,CL / JZ 0xe5b6eb
    rst, ok := fieldRet.(string)             // 0xe5b6d0 CMP RAX,0xf3a4c0（string 类型字）...
    if !ok { return "" }                     // 0xe5b6da JNZ（非 string → ""）
    return rst
}
```

## 字段提取表
| 项 | 值 |
|---|---|
| 上下文读取 | c.Get（Context itab fun[12]@+0x78；返回 (interface{},bool)：CL=bool） |
| 类型断言 | eface.type==string 类型字 0xf3a4c0；命中→(ptr,len)；未命中→零串 |
| 唯一直呼 | morestack 0x471de0@0xe5b70f（DB 2 边：直呼 1+morestack 1，==asm E8 清单） |

## 未决问题
1. 调用方传入的具体 field 名枚举属 getCompletionTraceLogData（FUNC-0xe592a0，B12-B 批次域）。

## 证据分级
E1 Context itab 槽位/类型字（ART-P06-094 基线）；E2 asm；E3 DB 边（34 入/2 出）；E5 反编译一致。
