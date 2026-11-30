# FUNC-0xd18040 — `intid.ParamUserPromptIdString`（MOD-006 intid 键读取器家族：用户提示词 ID 键读取器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func ParamUserPromptIdString(c gin_core.Context) string`（DWARF 原型：void app/internal/pkg/intid.ParamUserPromptIdString(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string ~r0)；~r0 为寄存器 ABI 具名返回槽） |
| 源位 | intid.go:170（DWARF，pseudocode_ghidra.c 头） |
| 指令数 | 48（entry 0xd18040，body 169B=末条 JMP@0xd180e4(5B) 排他端 0xd180e9；asm 头部标签 0xd180e8 实为含端末字节地址（导出器 getMaxAddress，P06-CAL 定性）；master pclntab 槽位 192B=entry..next entry 含对齐填充，口径并存已声明） |
| 调用方 | DB DETERMINED 入边 2 条 / 唯一调用方 2 个；代表：FUNC-0xe19380（app/internal/web/service/chat_service）、FUNC-0xe592a0（app/internal/router/middleware） |
| 出边 | 4 条：3 rel32 直呼 + 1 间接（CALL RDX=gin-core.Context itab+0x78 Get 槽，B1 批 itab 解码） |

## 语义伪源码（Go 形态；asm+反编译+ELF 直读一致，E5）

```go
func ParamUserPromptIdString(c gin_core.Context) string {    // entry 0xd18040
    if util.ContextIsNil(c) {                                        // CALL 0xd174c0 @0xd18060；TEST AL @0xd18065；真→零值 @0xd180b1
        return ""
    }
    if v, exist := c.Get("user_prompt_id"); exist && v != nil {            // itab Get 槽 MOV RDX,[itab+0x78] @0xd1806e；LEA RBX,[0x10fbded] @0xd18077；MOV ECX,0xe @0xd1807e；CALL RDX @0xd18083；TEST CL @0xd18085；TEST RAX @0xd18089
        s, ok := v.(string)                                     // LEA 0xf3a4c0 @0xd1808e；CMP @0xd18095；失配 JNZ @0xd18098
        _ = ok // 单值断言形态：失配 → panicdottypeE
        return s                                                    // ptr=[RBX] @0xd1809a；len=[RBX+8] @0xd1809d
    }
    return ""                                        // 零值路径 @0xd180a7
}
// 栈增长序：CMP RSP,[R14+0x10] @entry；JBE @0xd18044；存参→CALL morestack_noctxt(0x471de0) @0xd180d5；JMP entry @0xd180e4
// panic 序：MOV RBX,RDX @0xd180bb；LEA RCX,[0xf74b20] @0xd180be；CALL panicdottypeE(0x40f940) @0xd180c5
```

## 家族实例化（本函数差异点）
- key 常量：`"user_prompt_id"`（VA 0x10fbded，len 14，0xe；asm `LEA RBX,[0x10fbded]` @0xd18077 + `MOV ECX,0xe` @0xd1807e；ELF .rodata（Addr 0xeab000/File off 0xaab000，off=VA−0x400000）直读字节串 = `user_prompt_id`，与函数语义一致）
- 类型断言目标：string 类型描述符（伪代码渲染 string___String_type），描述符 VA 0xf3a4c0（asm `LEA RDX,[0xf3a4c0]` @0xd1808e+`CMP RAX,RDX` @0xd18095）；与 DWARF 返回类型 `string` 互证；panic 侧空接口类型字 0xf74b20（`LEA RCX,[0xf74b20]` @0xd180be）
- 零值返回：`exist==false`/`v==nil` → @0xd180a7（`XOR EAX,EAX`+`XOR EBX,EBX`（空串））；`ContextIsNil==true` → @0xd180b1
- panic 路径：断言失配（`CMP` 非 ZF）→ JNZ @0xd18098 → 装参 @0xd180bb（RBX=实际 _type，RCX=0xf74b20）→ `CALL 0x40f940` @0xd180c5（runtime.panicdottypeE，不返回）

## 出边清单
| 目标 | 类型 | 坐标 |
|---|---|---|
| 0xd174c0 `util.ContextIsNil` | rel32 直呼 | CALL @0xd18060 |
| 0x40f940 `runtime.panicdottypeE` | rel32 直呼 | CALL @0xd180c5 |
| 0x471de0 `runtime.morestack_noctxt` | rel32 直呼 | CALL @0xd180d5 |
| gin-core.Context.Get（itab+0x78 fun 槽） | 间接 CALL RDX/RSI | CALL @0xd18083 |

## 未决项

1. 无

## 证据分级
E1 ELF 符号/DWARF（intid.go 源位、~r0 返回类型）；E2 asm/伪代码逐坐标；E3 DB 调用边（call_graph_determined v1.2）；E5 键常量 ELF 直读 + 类型描述符 + DWARF 互证（三方独立）。
