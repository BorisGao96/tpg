# FUNC-0xd18340 — `intid.PotVarString`（MOD-006 intid 键读取器家族：POT 变量拼接键读取器（家族偏差实例））

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func PotVarString(c gin_core.Context, potVal string) string`（DWARF 原型：void app/internal/pkg/intid.PotVarString(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string potVal, string ~r0)；~r0 为寄存器 ABI 具名返回槽） |
| 源位 | intid.go:222（DWARF，pseudocode_ghidra.c 头） |
| 指令数 | 60（entry 0xd18340，body 222B=末条 JMP@0xd18419(5B) 排他端 0xd1841e；asm 头部标签 0xd1841d 实为含端末字节地址（导出器 getMaxAddress，P06-CAL 定性）；master pclntab 槽位 224B=entry..next entry 含对齐填充，口径并存已声明） |
| 调用方 | DB DETERMINED 入边 2 条 / 唯一调用方 2 个；代表：FUNC-0xe0d540（app/internal/web/service/chat_service）、FUNC-0xe25f60（app/internal/web/service/chat_service） |
| 出边 | 5 条：4 rel32 直呼 + 1 间接（CALL RDX=gin-core.Context itab+0x78 Get 槽，B1 批 itab 解码） |

## 语义伪源码（Go 形态；asm+反编译+ELF 直读一致，E5）

```go
func PotVarString(c gin_core.Context, potVal string) string {    // entry 0xd18340
    if util.ContextIsNil(c) {                                        // CALL 0xd174c0 @0xd18366；TEST AL @0xd1836b；真→零值 @0xd183ce
        return ""
    }
    key := "pot_" + potVal                                        // buf=nil(XOR EAX) @0xd1836f；前缀 LEA RBX,[0x10ea9eb] @0xd18371；MOV ECX,0x4 @0xd18378；potVal.ptr/len 装入 RDI/SI @0xd1837d/0xd18382；CALL runtime.concatstring2(0x459480) @0xd18387
    if v, exist := c.Get(key); exist && v != nil {             // itab Get 槽 MOV RDX,[itab+0x78] @0xd18391；CALL RDX @0xd183a0；TEST CL @0xd183a2；TEST RAX @0xd183a6
        s, ok := v.(string)                                     // LEA 0xf3a4c0 @0xd183ab；CMP @0xd183b2；失配 JNZ @0xd183b5
        _ = ok // 单值断言形态：失配 → panicdottypeE
        return s                                                    // ptr=[RBX] @0xd183b7；len=[RBX+8] @0xd183ba
    }
    return ""                                        // 零值路径 @0xd183c4
}
// 栈增长序：CMP RSP,[R14+0x10] @entry；JBE @0xd18344；存参→CALL morestack_noctxt(0x471de0) @0xd18400；JMP entry @0xd18419
// panic 序：MOV RBX,RDX @0xd183d8；LEA RCX,[0xf74b20] @0xd183db；CALL panicdottypeE(0x40f940) @0xd183e2
```

## 家族实例化（本函数差异点）
- 键拼接：前缀常量 `"pot_"`（VA 0x10ea9eb，len 4，`LEA RBX,[0x10ea9eb]` @0xd18371+`MOV ECX,4` @0xd18378）；potVal.ptr/len 自入口 RCX/RDI 落栈 [RSP+0x48]/[RSP+0x50] 后回装 RDI/RSI @0xd1837d/0xd18382；`CALL runtime.concatstring2(0x459480)` @0xd18387（buf=nil：入口 `XOR EAX,EAX` @0xd1836f），返回串（RAX=ptr,RBX=len）直接作 Get 键 @0xd18398/0xd18395；ELF .rodata 直读：0x10ea9eb+4=`pot_`
- 类型断言目标：string 类型描述符（伪代码渲染 string___String_type），描述符 VA 0xf3a4c0（asm `LEA RDX,[0xf3a4c0]` @0xd183ab+`CMP RAX,RDX` @0xd183b2）；与 DWARF 返回类型 `string` 互证；panic 侧空接口类型字 0xf74b20（`LEA RCX,[0xf74b20]` @0xd183db）
- 零值返回：`exist==false`/`v==nil` → @0xd183c4（`XOR EAX,EAX`+`XOR EBX,EBX`（空串））；`ContextIsNil==true` → @0xd183ce
- panic 路径：断言失配（`CMP` 非 ZF）→ JNZ @0xd183b5 → 装参 @0xd183d8（RBX=实际 _type，RCX=0xf74b20）→ `CALL 0x40f940` @0xd183e2（runtime.panicdottypeE，不返回）
- 帧骨架偏差：本函数 4 参寄存器入口（RAX=c.tab/RBX=c.data/RCX=potVal.ptr/RDI=potVal.len 全落栈 0x38/0x40/0x48/0x50），为家族中唯一带业务实参的实例

## 出边清单
| 目标 | 类型 | 坐标 |
|---|---|---|
| 0xd174c0 `util.ContextIsNil` | rel32 直呼 | CALL @0xd18366 |
| 0x459480 `runtime.concatstring2` | rel32 直呼 | CALL @0xd18387 |
| 0x40f940 `runtime.panicdottypeE` | rel32 直呼 | CALL @0xd183e2 |
| 0x471de0 `runtime.morestack_noctxt` | rel32 直呼 | CALL @0xd18400 |
| gin-core.Context.Get（itab+0x78 fun 槽） | 间接 CALL RDX/RSI | CALL @0xd183a0 |

## 未决项

1. potVal 实参全集（仅 2 个调用方：chat_service FUNC-0xe0d540/FUNC-0xe25f60）属调用方语义，本函数只证键拼接契约；pot_ 变量命名约定的完整枚举留待调用方批次（P08 素材）。

## 证据分级
E1 ELF 符号/DWARF（intid.go 源位、~r0 返回类型）；E2 asm/伪代码逐坐标；E3 DB 调用边（call_graph_determined v1.2）；E5 键常量 ELF 直读 + 类型描述符 + DWARF 互证（三方独立）。
