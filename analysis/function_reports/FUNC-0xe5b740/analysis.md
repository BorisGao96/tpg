// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::getTraceFieldDataInt
// function_id: FUNC-0xe5b740
# FUNC-0xe5b740 — `middleware.getTraceFieldDataInt`（trace 字段提取 helper：int 断言）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getTraceFieldDataInt(c core.Context, field string) int` |
| 源位 | middle_init_param.go:277 |
| 指令数 | 39（entry 0xe5b740，排他端 0xe5b7c5，body 133B；master 槽位 160B 含对齐填充，两口径并存） |
| 调用方 | DB 6 条入边，全部来自 FUNC-0xe592a0（getCompletionTraceLogData @0xe597f6/0xe59ed3/0xe59f00/0xe59f29/0xe5a7c0/0xe5a7e9） |

## 语义（伪源码重建；反编译一致 E5）
```go
func getTraceFieldDataInt(c core.Context, field string) int {
    fieldRet, isExist := c.Get(field)        // slot12@+0x78（0xe5b75d 实锚）
    if !isExist { return 0 }                 // 0xe5b76c TEST CL,CL / JZ
    rst, ok := fieldRet.(int)                // 0xe5b770 CMP RAX,0xf3a640（int 类型字）
    if !ok { return 0 }
    return rst
}
```

## 字段提取表
| 项 | 值 |
|---|---|
| 上下文读取 | c.Get（fun[12]@+0x78）；bool 在 CL |
| 类型断言 | eface.type==int 类型字 0xf3a640；未命中→0 |
| 同族差分 | 与 FUNC-0xe5b6a0 仅断言类型字/返回类型不同（39 vs 41 指令） |

## 未决问题
1. 六个调用点的 field 名与 int 键枚举属 getCompletionTraceLogData 域（B12-B）。

## 证据分级
E1 槽位/类型字；E2 asm；E3 DB 边（6 入/2 出==asm）；E5 反编译一致。
