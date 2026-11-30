# FUNC-0xd18660 — `intid.DemoteLevelInt`（MOD-006 intid 键读取器家族：降级等级键读取器（int 断言实例））

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func DemoteLevelInt(c gin_core.Context) int`（DWARF 原型：void app/internal/pkg/intid.DemoteLevelInt(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0)；~r0 为寄存器 ABI 具名返回槽） |
| 源位 | intid.go:272（DWARF，pseudocode_ghidra.c 头） |
| 指令数 | 47（entry 0xd18660，body 165B=末条 JMP@0xd18700(5B) 排他端 0xd18705；asm 头部标签 0xd18704 实为含端末字节地址（导出器 getMaxAddress，P06-CAL 定性）；master pclntab 槽位 192B=entry..next entry 含对齐填充，口径并存已声明） |
| 调用方 | DB DETERMINED 入边 10 条 / 唯一调用方 2 个；代表：FUNC-0xe19380（app/internal/web/service/chat_service）、FUNC-0xe592a0（app/internal/router/middleware） |
| 出边 | 4 条：3 rel32 直呼 + 1 间接（CALL RDX=gin-core.Context itab+0x78 Get 槽，B1 批 itab 解码） |

## 语义伪源码（Go 形态；asm+反编译+ELF 直读一致，E5）

```go
func DemoteLevelInt(c gin_core.Context) int {    // entry 0xd18660
    if util.ContextIsNil(c) {                                        // CALL 0xd174c0 @0xd18680；TEST AL @0xd18685；真→零值 @0xd186cb
        return 0
    }
    if v, exist := c.Get("demote_level"); exist && v != nil {            // itab Get 槽 MOV RDX,[itab+0x78] @0xd1868e；LEA RBX,[0x10fa335] @0xd18697；MOV ECX,0xc @0xd1869e；CALL RDX @0xd186a3；TEST CL @0xd186a5；TEST RAX @0xd186a9
        s, ok := v.(int)                                     // LEA 0xf3a640 @0xd186ae；CMP @0xd186b5；失配 JNZ @0xd186b8
        _ = ok // 单值断言形态：失配 → panicdottypeE
        return s                                                    // int=[RBX] @0xd186ba
    }
    return 0                                        // 零值路径 @0xd186c3
}
// 栈增长序：CMP RSP,[R14+0x10] @entry；JBE @0xd18664；存参→CALL morestack_noctxt(0x471de0) @0xd186f0；JMP entry @0xd18700
// panic 序：MOV RBX,RDX @0xd186d3；LEA RCX,[0xf74b20] @0xd186d6；CALL panicdottypeE(0x40f940) @0xd186e0
```

## 家族实例化（本函数差异点）
- key 常量：`"demote_level"`（VA 0x10fa335，len 12，0xc；asm `LEA RBX,[0x10fa335]` @0xd18697 + `MOV ECX,0xc` @0xd1869e；ELF .rodata（Addr 0xeab000/File off 0xaab000，off=VA−0x400000）直读字节串 = `demote_level`，与函数语义一致）
- 类型断言目标：int 类型描述符（伪代码渲染 int___Int_type），描述符 VA 0xf3a640（asm `LEA RDX,[0xf3a640]` @0xd186ae+`CMP RAX,RDX` @0xd186b5）；与 DWARF 返回类型 `int` 互证；panic 侧空接口类型字 0xf74b20（`LEA RCX,[0xf74b20]` @0xd186d6）
- 零值返回：`exist==false`/`v==nil` → @0xd186c3（`XOR EAX,EAX`（0））；`ContextIsNil==true` → @0xd186cb
- panic 路径：断言失配（`CMP` 非 ZF）→ JNZ @0xd186b8 → 装参 @0xd186d3（RBX=实际 _type，RCX=0xf74b20）→ `CALL 0x40f940` @0xd186e0（runtime.panicdottypeE，不返回）

## 出边清单
| 目标 | 类型 | 坐标 |
|---|---|---|
| 0xd174c0 `util.ContextIsNil` | rel32 直呼 | CALL @0xd18680 |
| 0x40f940 `runtime.panicdottypeE` | rel32 直呼 | CALL @0xd186e0 |
| 0x471de0 `runtime.morestack_noctxt` | rel32 直呼 | CALL @0xd186f0 |
| gin-core.Context.Get（itab+0x78 fun 槽） | 间接 CALL RDX/RSI | CALL @0xd186a3 |

## 未决项

1. demote_level 的 int 值域/降级档位语义由调用方（chat_service/middleware）解释，不在本函数范围。

## 证据分级
E1 ELF 符号/DWARF（intid.go 源位、~r0 返回类型）；E2 asm/伪代码逐坐标；E3 DB 调用边（call_graph_determined v1.2）；E5 键常量 ELF 直读 + 类型描述符 + DWARF 互证（三方独立）。
