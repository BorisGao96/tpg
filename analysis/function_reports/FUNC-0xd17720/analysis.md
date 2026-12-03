# FUNC-0xd17720 — `intid.RequestIdString`（MOD-006 intid 键读取器家族：请求 ID 键读取器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func RequestIdString(c gin_core.Context) string`（DWARF 原型：void app/internal/pkg/intid.RequestIdString(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string ~r0)；~r0 为寄存器 ABI 具名返回槽） |
| 源位 | intid.go:11（DWARF，pseudocode_ghidra.c 头） |
| 指令数 | 48（entry 0xd17720，body 169B=末条 JMP@0xd177c4(5B) 排他端 0xd177c9；asm 头部标签 0xd177c8 实为含端末字节地址（导出器 getMaxAddress，P06-CAL 定性）；master pclntab 槽位 192B=entry..next entry 含对齐填充，口径并存已声明） |
| 调用方 | DB DETERMINED 入边 38 条 / 唯一调用方 31 个；代表：FUNC-0xd1b960（app/internal/pkg/log）、FUNC-0xd24b40（app/internal/web/repository/api_repo/adm_manage_api_repo）、FUNC-0xd26100（app/internal/web/repository/api_repo/datasets_repo）、FUNC-0xd340c0（app/internal/web/repository/api_repo/openai_model_repo）、FUNC-0xd361e0（app/internal/web/repository/api_repo/openai_model_repo） |
| 出边 | 4 条：3 rel32 直呼 + 1 间接（CALL RDX=gin-core.Context itab+0x78 Get 槽，B1 批 itab 解码） |

## 语义伪源码（Go 形态；asm+反编译+ELF 直读一致，E5）

```go
func RequestIdString(c gin_core.Context) string {    // entry 0xd17720
    if util.ContextIsNil(c) {                                        // CALL 0xd174c0 @0xd17740；TEST AL @0xd17745；真→零值 @0xd17791
        return ""
    }
    if v, exist := c.Get("request_id"); exist && v != nil {            // itab Get 槽 MOV RDX,[itab+0x78] @0xd1774e；LEA RBX,[0x10f7ce6] @0xd17757；MOV ECX,0xa @0xd1775e；CALL RDX @0xd17763；TEST CL @0xd17765；TEST RAX @0xd17769
        s := v.(string)                                     // 单值断言（失配 → panicdottypeE）：LEA 0xf3a4c0 @0xd1776e；CMP @0xd17775；失配 JNZ @0xd17778
        return s                                                    // ptr=[RBX] @0xd1777a；len=[RBX+8] @0xd1777d
    }
    return ""                                        // 零值路径 @0xd17787
}
// 栈增长序：CMP RSP,[R14+0x10] @entry；JBE @0xd17724；存参→CALL morestack_noctxt(0x471de0) @0xd177b5；JMP entry @0xd177c4
// panic 序：MOV RBX,RDX @0xd1779b；LEA RCX,[0xf74b20] @0xd1779e；CALL panicdottypeE(0x40f940) @0xd177a5
```

## 家族实例化（本函数差异点）
- key 常量：`"request_id"`（VA 0x10f7ce6，len 10，0xa；asm `LEA RBX,[0x10f7ce6]` @0xd17757 + `MOV ECX,0xa` @0xd1775e；ELF .rodata（Addr 0xeab000/File off 0xaab000，off=VA−0x400000）直读字节串 = `request_id`，与函数语义一致）
- 类型断言目标：string 类型描述符（伪代码渲染 string___String_type），描述符 VA 0xf3a4c0（asm `LEA RDX,[0xf3a4c0]` @0xd1776e+`CMP RAX,RDX` @0xd17775）；与 DWARF 返回类型 `string` 互证；panic 侧空接口类型字 0xf74b20（`LEA RCX,[0xf74b20]` @0xd1779e）
- 零值返回：`exist==false`/`v==nil` → @0xd17787（`XOR EAX,EAX`+`XOR EBX,EBX`（空串））；`ContextIsNil==true` → @0xd17791
- panic 路径：断言失配（`CMP` 非 ZF）→ JNZ @0xd17778 → 装参 @0xd1779b（RBX=实际 _type，RCX=0xf74b20）→ `CALL 0x40f940` @0xd177a5（runtime.panicdottypeE，不返回）


## 勘误（GitHub 外审 2026-12-03，P07-B22-R5）
初版伪源码以 comma-ok 形态渲染断言行（`s, ok := v.(string)` + `_ = ok`），与 asm 证据
（@0xd17775 CMP / @0xd17778 JNZ → panicdottypeE @0xd177a5，单值断言失配必 panic）及本报告
"家族实例化"结论矛盾；已修正为单值断言形态。语义结论（E5 证据链）自始未变，仅渲染勘误。

## 出边清单
| 目标 | 类型 | 坐标 |
|---|---|---|
| 0xd174c0 `util.ContextIsNil` | rel32 直呼 | CALL @0xd17740 |
| 0x40f940 `runtime.panicdottypeE` | rel32 直呼 | CALL @0xd177a5 |
| 0x471de0 `runtime.morestack_noctxt` | rel32 直呼 | CALL @0xd177b5 |
| gin-core.Context.Get（itab+0x78 fun 槽） | 间接 CALL RDX/RSI | CALL @0xd17763 |

## 未决项

1. 无

## 证据分级
E1 ELF 符号/DWARF（intid.go 源位、~r0 返回类型）；E2 asm/伪代码逐坐标；E3 DB 调用边（call_graph_determined v1.2）；E5 键常量 ELF 直读 + 类型描述符 + DWARF 互证（三方独立）。
