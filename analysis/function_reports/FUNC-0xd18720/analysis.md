# FUNC-0xd18720 — `intid.ModelUsageFloat`（MOD-006 intid 键读取器家族：模型用量键读取器（float64 断言实例））

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func ModelUsageFloat(c gin_core.Context) float64`（DWARF 原型：void app/internal/pkg/intid.ModelUsageFloat(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, float64 ~r0)；~r0 为寄存器 ABI 具名返回槽） |
| 源位 | intid.go:285（DWARF，pseudocode_ghidra.c 头） |
| 指令数 | 46（entry 0xd18720，body 165B=末条 JMP@0xd187c0(5B) 排他端 0xd187c5；asm 头部标签 0xd187c4 实为含端末字节地址（导出器 getMaxAddress，P06-CAL 定性）；master pclntab 槽位 192B=entry..next entry 含对齐填充，口径并存已声明） |
| 调用方 | DB DETERMINED 入边 2 条 / 唯一调用方 2 个；代表：FUNC-0xe19380（app/internal/web/service/chat_service）、FUNC-0xe592a0（app/internal/router/middleware） |
| 出边 | 4 条：3 rel32 直呼 + 1 间接（CALL RDX=gin-core.Context itab+0x78 Get 槽，B1 批 itab 解码） |

## 语义伪源码（Go 形态；asm+反编译+ELF 直读一致，E5）

```go
func ModelUsageFloat(c gin_core.Context) float64 {    // entry 0xd18720
    if util.ContextIsNil(c) {                                        // CALL 0xd174c0 @0xd18740；TEST AL @0xd18745；真→零值 @0xd1878d
        return 0.0
    }
    if v, exist := c.Get("model_usage"); exist && v != nil {            // itab Get 槽 MOV RDX,[itab+0x78] @0xd1874e；LEA RBX,[0x10f92c2] @0xd18757；MOV ECX,0xb @0xd1875e；CALL RDX @0xd18763；TEST CL @0xd18765；TEST RAX @0xd18769
        s, ok := v.(float64)                                     // LEA 0xf3a600 @0xd1876e；CMP @0xd18775；失配 JNZ @0xd18778
        _ = ok // 单值断言形态：失配 → panicdottypeE
        return s                                                    // float64 MOVSD XMM0,[RBX] @0xd1877a
    }
    return 0.0                                        // 零值路径 @0xd18784
}
// 栈增长序：CMP RSP,[R14+0x10] @entry；JBE @0xd18724；存参→CALL morestack_noctxt(0x471de0) @0xd187b0；JMP entry @0xd187c0
// panic 序：MOV RBX,RDX @0xd18796；LEA RCX,[0xf74b20] @0xd18799；CALL panicdottypeE(0x40f940) @0xd187a0
```

## 家族实例化（本函数差异点）
- key 常量：`"model_usage"`（VA 0x10f92c2，len 11，0xb；asm `LEA RBX,[0x10f92c2]` @0xd18757 + `MOV ECX,0xb` @0xd1875e；ELF .rodata（Addr 0xeab000/File off 0xaab000，off=VA−0x400000）直读字节串 = `model_usage`，与函数语义一致）
- 类型断言目标：float64 类型描述符（伪代码渲染 float64___Float64_type），描述符 VA 0xf3a600（asm `LEA RDX,[0xf3a600]` @0xd1876e+`CMP RAX,RDX` @0xd18775）；与 DWARF 返回类型 `float64` 互证；panic 侧空接口类型字 0xf74b20（`LEA RCX,[0xf74b20]` @0xd18799）
- 零值返回：`exist==false`/`v==nil` → @0xd18784（`XORPS XMM0,XMM0`（0.0））；`ContextIsNil==true` → @0xd1878d
- panic 路径：断言失配（`CMP` 非 ZF）→ JNZ @0xd18778 → 装参 @0xd18796（RBX=实际 _type，RCX=0xf74b20）→ `CALL 0x40f940` @0xd187a0（runtime.panicdottypeE，不返回）

## 出边清单
| 目标 | 类型 | 坐标 |
|---|---|---|
| 0xd174c0 `util.ContextIsNil` | rel32 直呼 | CALL @0xd18740 |
| 0x40f940 `runtime.panicdottypeE` | rel32 直呼 | CALL @0xd187a0 |
| 0x471de0 `runtime.morestack_noctxt` | rel32 直呼 | CALL @0xd187b0 |
| gin-core.Context.Get（itab+0x78 fun 槽） | 间接 CALL RDX/RSI | CALL @0xd18763 |

## 未决项

1. 无

## 证据分级
E1 ELF 符号/DWARF（intid.go 源位、~r0 返回类型）；E2 asm/伪代码逐坐标；E3 DB 调用边（call_graph_determined v1.2）；E5 键常量 ELF 直读 + 类型描述符 + DWARF 互证（三方独立）。
