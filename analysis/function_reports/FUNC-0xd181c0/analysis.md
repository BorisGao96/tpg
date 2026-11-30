# FUNC-0xd181c0 — `intid.ParamSystemPromptTplParamString`（MOD-006 intid 键读取器家族：系统提示词模板参数键读取器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func ParamSystemPromptTplParamString(c gin_core.Context) string`（DWARF 原型：void app/internal/pkg/intid.ParamSystemPromptTplParamString(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string ~r0)；~r0 为寄存器 ABI 具名返回槽） |
| 源位 | intid.go:196（DWARF，pseudocode_ghidra.c 头） |
| 指令数 | 48（entry 0xd181c0，body 169B=末条 JMP@0xd18264(5B) 排他端 0xd18269；asm 头部标签 0xd18268 实为含端末字节地址（导出器 getMaxAddress，P06-CAL 定性）；master pclntab 槽位 192B=entry..next entry 含对齐填充，口径并存已声明） |
| 调用方 | DB DETERMINED 入边 3 条 / 唯一调用方 2 个；代表：FUNC-0xe01da0（app/internal/web/service/chat_service）、FUNC-0xe19380（app/internal/web/service/chat_service） |
| 出边 | 4 条：3 rel32 直呼 + 1 间接（CALL RDX=gin-core.Context itab+0x78 Get 槽，B1 批 itab 解码） |

## 语义伪源码（Go 形态；asm+反编译+ELF 直读一致，E5）

```go
func ParamSystemPromptTplParamString(c gin_core.Context) string {    // entry 0xd181c0
    if util.ContextIsNil(c) {                                        // CALL 0xd174c0 @0xd181e0；TEST AL @0xd181e5；真→零值 @0xd18231
        return ""
    }
    if v, exist := c.Get("system_prompt_tpl_param"); exist && v != nil {            // itab Get 槽 MOV RDX,[itab+0x78] @0xd181ee；LEA RBX,[0x11072e9] @0xd181f7；MOV ECX,0x17 @0xd181fe；CALL RDX @0xd18203；TEST CL @0xd18205；TEST RAX @0xd18209
        s, ok := v.(string)                                     // LEA 0xf3a4c0 @0xd1820e；CMP @0xd18215；失配 JNZ @0xd18218
        _ = ok // 单值断言形态：失配 → panicdottypeE
        return s                                                    // ptr=[RBX] @0xd1821a；len=[RBX+8] @0xd1821d
    }
    return ""                                        // 零值路径 @0xd18227
}
// 栈增长序：CMP RSP,[R14+0x10] @entry；JBE @0xd181c4；存参→CALL morestack_noctxt(0x471de0) @0xd18255；JMP entry @0xd18264
// panic 序：MOV RBX,RDX @0xd1823b；LEA RCX,[0xf74b20] @0xd1823e；CALL panicdottypeE(0x40f940) @0xd18245
```

## 家族实例化（本函数差异点）
- key 常量：`"system_prompt_tpl_param"`（VA 0x11072e9，len 23，0x17；asm `LEA RBX,[0x11072e9]` @0xd181f7 + `MOV ECX,0x17` @0xd181fe；ELF .rodata（Addr 0xeab000/File off 0xaab000，off=VA−0x400000）直读字节串 = `system_prompt_tpl_param`，与函数语义一致）
- 类型断言目标：string 类型描述符（伪代码渲染 string___String_type），描述符 VA 0xf3a4c0（asm `LEA RDX,[0xf3a4c0]` @0xd1820e+`CMP RAX,RDX` @0xd18215）；与 DWARF 返回类型 `string` 互证；panic 侧空接口类型字 0xf74b20（`LEA RCX,[0xf74b20]` @0xd1823e）
- 零值返回：`exist==false`/`v==nil` → @0xd18227（`XOR EAX,EAX`+`XOR EBX,EBX`（空串））；`ContextIsNil==true` → @0xd18231
- panic 路径：断言失配（`CMP` 非 ZF）→ JNZ @0xd18218 → 装参 @0xd1823b（RBX=实际 _type，RCX=0xf74b20）→ `CALL 0x40f940` @0xd18245（runtime.panicdottypeE，不返回）

## 出边清单
| 目标 | 类型 | 坐标 |
|---|---|---|
| 0xd174c0 `util.ContextIsNil` | rel32 直呼 | CALL @0xd181e0 |
| 0x40f940 `runtime.panicdottypeE` | rel32 直呼 | CALL @0xd18245 |
| 0x471de0 `runtime.morestack_noctxt` | rel32 直呼 | CALL @0xd18255 |
| gin-core.Context.Get（itab+0x78 fun 槽） | 间接 CALL RDX/RSI | CALL @0xd18203 |

## 未决项

1. 无

## 证据分级
E1 ELF 符号/DWARF（intid.go 源位、~r0 返回类型）；E2 asm/伪代码逐坐标；E3 DB 调用边（call_graph_determined v1.2）；E5 键常量 ELF 直读 + 类型描述符 + DWARF 互证（三方独立）。
