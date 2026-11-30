# FUNC-0xd17a20 — `intid.AppString`（MOD-006 intid 键读取器家族：应用标识键读取器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func AppString(c gin_core.Context) string`（DWARF 原型：void app/internal/pkg/intid.AppString(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string ~r0)；~r0 为寄存器 ABI 具名返回槽） |
| 源位 | intid.go:61（DWARF，pseudocode_ghidra.c 头） |
| 指令数 | 48（entry 0xd17a20，body 169B=末条 JMP@0xd17ac4(5B) 排他端 0xd17ac9；asm 头部标签 0xd17ac8 实为含端末字节地址（导出器 getMaxAddress，P06-CAL 定性）；master pclntab 槽位 192B=entry..next entry 含对齐填充，口径并存已声明） |
| 调用方 | DB DETERMINED 入边 8 条 / 唯一调用方 6 个；代表：FUNC-0xd24b40（app/internal/web/repository/api_repo/adm_manage_api_repo）、FUNC-0xd49800（app/internal/web/repository/api_repo/sensitive_word_repo）、FUNC-0xd4aac0（app/internal/web/repository/api_repo/sensitive_word_repo）、FUNC-0xe19380（app/internal/web/service/chat_service）、FUNC-0xe1ffe0（app/internal/web/service/chat_service） |
| 出边 | 4 条：3 rel32 直呼 + 1 间接（CALL RDX=gin-core.Context itab+0x78 Get 槽，B1 批 itab 解码） |

## 语义伪源码（Go 形态；asm+反编译+ELF 直读一致，E5）

```go
func AppString(c gin_core.Context) string {    // entry 0xd17a20
    if util.ContextIsNil(c) {                                        // CALL 0xd174c0 @0xd17a40；TEST AL @0xd17a45；真→零值 @0xd17a91
        return ""
    }
    if v, exist := c.Get("app"); exist && v != nil {            // itab Get 槽 MOV RDX,[itab+0x78] @0xd17a4e；LEA RBX,[0x10e9940] @0xd17a57；MOV ECX,0x3 @0xd17a5e；CALL RDX @0xd17a63；TEST CL @0xd17a65；TEST RAX @0xd17a69
        s, ok := v.(string)                                     // LEA 0xf3a4c0 @0xd17a6e；CMP @0xd17a75；失配 JNZ @0xd17a78
        _ = ok // 单值断言形态：失配 → panicdottypeE
        return s                                                    // ptr=[RBX] @0xd17a7a；len=[RBX+8] @0xd17a7d
    }
    return ""                                        // 零值路径 @0xd17a87
}
// 栈增长序：CMP RSP,[R14+0x10] @entry；JBE @0xd17a24；存参→CALL morestack_noctxt(0x471de0) @0xd17ab5；JMP entry @0xd17ac4
// panic 序：MOV RBX,RDX @0xd17a9b；LEA RCX,[0xf74b20] @0xd17a9e；CALL panicdottypeE(0x40f940) @0xd17aa5
```

## 家族实例化（本函数差异点）
- key 常量：`"app"`（VA 0x10e9940，len 3，0x3；asm `LEA RBX,[0x10e9940]` @0xd17a57 + `MOV ECX,0x3` @0xd17a5e；ELF .rodata（Addr 0xeab000/File off 0xaab000，off=VA−0x400000）直读字节串 = `app`，与函数语义一致）
- 类型断言目标：string 类型描述符（伪代码渲染 string___String_type），描述符 VA 0xf3a4c0（asm `LEA RDX,[0xf3a4c0]` @0xd17a6e+`CMP RAX,RDX` @0xd17a75）；与 DWARF 返回类型 `string` 互证；panic 侧空接口类型字 0xf74b20（`LEA RCX,[0xf74b20]` @0xd17a9e）
- 零值返回：`exist==false`/`v==nil` → @0xd17a87（`XOR EAX,EAX`+`XOR EBX,EBX`（空串））；`ContextIsNil==true` → @0xd17a91
- panic 路径：断言失配（`CMP` 非 ZF）→ JNZ @0xd17a78 → 装参 @0xd17a9b（RBX=实际 _type，RCX=0xf74b20）→ `CALL 0x40f940` @0xd17aa5（runtime.panicdottypeE，不返回）

## 出边清单
| 目标 | 类型 | 坐标 |
|---|---|---|
| 0xd174c0 `util.ContextIsNil` | rel32 直呼 | CALL @0xd17a40 |
| 0x40f940 `runtime.panicdottypeE` | rel32 直呼 | CALL @0xd17aa5 |
| 0x471de0 `runtime.morestack_noctxt` | rel32 直呼 | CALL @0xd17ab5 |
| gin-core.Context.Get（itab+0x78 fun 槽） | 间接 CALL RDX/RSI | CALL @0xd17a63 |

## 未决项

1. 无

## 证据分级
E1 ELF 符号/DWARF（intid.go 源位、~r0 返回类型）；E2 asm/伪代码逐坐标；E3 DB 调用边（call_graph_determined v1.2）；E5 键常量 ELF 直读 + 类型描述符 + DWARF 互证（三方独立）。
