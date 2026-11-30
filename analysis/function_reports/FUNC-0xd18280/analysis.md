# FUNC-0xd18280 — `intid.ParamUserPromptTplParamString`（MOD-006 intid 键读取器家族：用户提示词模板参数键读取器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func ParamUserPromptTplParamString(c gin_core.Context) string`（DWARF 原型：void app/internal/pkg/intid.ParamUserPromptTplParamString(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string ~r0)；~r0 为寄存器 ABI 具名返回槽） |
| 源位 | intid.go:209（DWARF，pseudocode_ghidra.c 头） |
| 指令数 | 48（entry 0xd18280，body 169B=末条 JMP@0xd18324(5B) 排他端 0xd18329；asm 头部标签 0xd18328 实为含端末字节地址（导出器 getMaxAddress，P06-CAL 定性）；master pclntab 槽位 192B=entry..next entry 含对齐填充，口径并存已声明） |
| 调用方 | DB DETERMINED 入边 4 条 / 唯一调用方 3 个；代表：FUNC-0xe01da0（app/internal/web/service/chat_service）、FUNC-0xe19380（app/internal/web/service/chat_service）、FUNC-0xe592a0（app/internal/router/middleware） |
| 出边 | 4 条：3 rel32 直呼 + 1 间接（CALL RDX=gin-core.Context itab+0x78 Get 槽，B1 批 itab 解码） |

## 语义伪源码（Go 形态；asm+反编译+ELF 直读一致，E5）

```go
func ParamUserPromptTplParamString(c gin_core.Context) string {    // entry 0xd18280
    if util.ContextIsNil(c) {                                        // CALL 0xd174c0 @0xd182a0；TEST AL @0xd182a5；真→零值 @0xd182f1
        return ""
    }
    if v, exist := c.Get("user_prompt_tpl_param"); exist && v != nil {            // itab Get 槽 MOV RDX,[itab+0x78] @0xd182ae；LEA RBX,[0x1104abf] @0xd182b7；MOV ECX,0x15 @0xd182be；CALL RDX @0xd182c3；TEST CL @0xd182c5；TEST RAX @0xd182c9
        s, ok := v.(string)                                     // LEA 0xf3a4c0 @0xd182ce；CMP @0xd182d5；失配 JNZ @0xd182d8
        _ = ok // 单值断言形态：失配 → panicdottypeE
        return s                                                    // ptr=[RBX] @0xd182da；len=[RBX+8] @0xd182dd
    }
    return ""                                        // 零值路径 @0xd182e7
}
// 栈增长序：CMP RSP,[R14+0x10] @entry；JBE @0xd18284；存参→CALL morestack_noctxt(0x471de0) @0xd18315；JMP entry @0xd18324
// panic 序：MOV RBX,RDX @0xd182fb；LEA RCX,[0xf74b20] @0xd182fe；CALL panicdottypeE(0x40f940) @0xd18305
```

## 家族实例化（本函数差异点）
- key 常量：`"user_prompt_tpl_param"`（VA 0x1104abf，len 21，0x15；asm `LEA RBX,[0x1104abf]` @0xd182b7 + `MOV ECX,0x15` @0xd182be；ELF .rodata（Addr 0xeab000/File off 0xaab000，off=VA−0x400000）直读字节串 = `user_prompt_tpl_param`，与函数语义一致）
- 类型断言目标：string 类型描述符（伪代码渲染 string___String_type），描述符 VA 0xf3a4c0（asm `LEA RDX,[0xf3a4c0]` @0xd182ce+`CMP RAX,RDX` @0xd182d5）；与 DWARF 返回类型 `string` 互证；panic 侧空接口类型字 0xf74b20（`LEA RCX,[0xf74b20]` @0xd182fe）
- 零值返回：`exist==false`/`v==nil` → @0xd182e7（`XOR EAX,EAX`+`XOR EBX,EBX`（空串））；`ContextIsNil==true` → @0xd182f1
- panic 路径：断言失配（`CMP` 非 ZF）→ JNZ @0xd182d8 → 装参 @0xd182fb（RBX=实际 _type，RCX=0xf74b20）→ `CALL 0x40f940` @0xd18305（runtime.panicdottypeE，不返回）

## 出边清单
| 目标 | 类型 | 坐标 |
|---|---|---|
| 0xd174c0 `util.ContextIsNil` | rel32 直呼 | CALL @0xd182a0 |
| 0x40f940 `runtime.panicdottypeE` | rel32 直呼 | CALL @0xd18305 |
| 0x471de0 `runtime.morestack_noctxt` | rel32 直呼 | CALL @0xd18315 |
| gin-core.Context.Get（itab+0x78 fun 槽） | 间接 CALL RDX/RSI | CALL @0xd182c3 |

## 未决项

1. 无

## 证据分级
E1 ELF 符号/DWARF（intid.go 源位、~r0 返回类型）；E2 asm/伪代码逐坐标；E3 DB 调用边（call_graph_determined v1.2）；E5 键常量 ELF 直读 + 类型描述符 + DWARF 互证（三方独立）。
