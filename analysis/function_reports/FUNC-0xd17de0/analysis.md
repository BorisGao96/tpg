# FUNC-0xd17de0 — `intid.ParamMessageOuterString`（MOD-006 intid 键读取器家族：消息体内外键路由读取器（家族偏差实例））

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func ParamMessageOuterString(c gin_core.Context) string`（DWARF 原型：void app/internal/pkg/intid.ParamMessageOuterString(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string ~r0)；~r0 为寄存器 ABI 具名返回槽） |
| 源位 | intid.go:126（DWARF，pseudocode_ghidra.c 头） |
| 指令数 | 60（entry 0xd17de0，body 217B=末条 JMP@0xd17eb4(5B) 排他端 0xd17eb9；asm 头部标签 0xd17eb8 实为含端末字节地址（导出器 getMaxAddress，P06-CAL 定性）；master pclntab 槽位 224B=entry..next entry 含对齐填充，口径并存已声明） |
| 调用方 | DB DETERMINED 入边 42 条 / 唯一调用方 8 个；代表：FUNC-0xd376c0（app/internal/web/repository/api_repo/openai_model_repo）、FUNC-0xd51d00（app/internal/web/repository/api_repo/so_model_repo）、FUNC-0xdffe60（app/internal/web/service/chat_service）、FUNC-0xe007a0（app/internal/web/service/chat_service）、FUNC-0xe00e00（app/internal/web/service/chat_service） |
| 出边 | 5 条：4 rel32 直呼 + 1 间接（CALL RDX=gin-core.Context itab+0x78 Get 槽，B1 批 itab 解码） |

## 语义伪源码（Go 形态；asm+反编译+ELF 直读一致，E5）

```go
func ParamMessageOuterString(c gin_core.Context) string {    // entry 0xd17de0
    if util.ContextIsNil(c) {                                        // CALL 0xd174c0 @0xd17e00；TEST AL @0xd17e05；真→零值 @0xd17e81
        return ""
    }
    key := "messages_outer"                                     // 基态：LEA RBX,[0x10fbddf] @0xd17e35；MOV EDX,0xe @0xd17e27
    if IsFlagInnerBool(c) {                                     // CALL 0xd1a220 @0xd17e13；MOVZX/TEST @0xd17e21/0xd17e24
        key = "messages"                                     // CMOVNZ：len @0xd17e31、ptr @0xd17e43（LEA RSI,[0x10f568f] @0xd17e3c）
    }
    if v, exist := c.Get(key); exist && v != nil {             // itab Get 槽 @0xd17e1d；CALL RSI @0xd17e52；TEST CL @0xd17e54；TEST RAX @0xd17e58
        s, ok := v.(string)                                     // LEA 0xf3a4c0 @0xd17e5d；CMP @0xd17e64；失配 JNZ @0xd17e67
        _ = ok // 单值断言形态：失配 → panicdottypeE
        return s                                                    // ptr=[RBX] @0xd17e69；len=[RBX+8] @0xd17e6c
    }
    return ""                                        // 零值路径 @0xd17e76
}
// 栈增长序：CMP RSP,[R14+0x10] @entry；JBE @0xd17de4；存参→CALL morestack_noctxt(0x471de0) @0xd17ea5；JMP entry @0xd17eb4
// panic 序：MOV RBX,RDX @0xd17e8b；LEA RCX,[0xf74b20] @0xd17e8e；CALL panicdottypeE(0x40f940) @0xd17e95
```

## 家族实例化（本函数差异点）
- 双键常量：假值分支 `messages_outer`（VA 0x10fbddf，len 0xe=14，基态 `LEA RBX,[0x10fbddf]` @0xd17e35+`MOV EDX,0xe` @0xd17e27）；真值分支 `messages`（VA 0x10f568f，len 8，`LEA RSI,[0x10f568f]` @0xd17e3c+`MOV ESI,0x8` @0xd17e2c）；`CMOVNZ` @0xd17e31/0xd17e43 按 IsFlagInnerBool 返回值定向；ELF .rodata 直读：0x10fbddf+14=`messages_outer`，0x10f568f+8=`messages`（后者与 ParamMessageString 键同 VA 同串）
- 类型断言目标：string 类型描述符（伪代码渲染 string___String_type），描述符 VA 0xf3a4c0（asm `LEA RDX,[0xf3a4c0]` @0xd17e5d+`CMP RAX,RDX` @0xd17e64）；与 DWARF 返回类型 `string` 互证；panic 侧空接口类型字 0xf74b20（`LEA RCX,[0xf74b20]` @0xd17e8e）
- 零值返回：`exist==false`/`v==nil` → @0xd17e76（`XOR EAX,EAX`+`XOR EBX,EBX`（空串））；`ContextIsNil==true` → @0xd17e81
- panic 路径：断言失配（`CMP` 非 ZF）→ JNZ @0xd17e67 → 装参 @0xd17e8b（RBX=实际 _type，RCX=0xf74b20）→ `CALL 0x40f940` @0xd17e95（runtime.panicdottypeE，不返回）
- 键路由谓词：`CALL 0xd1a220` @0xd17e13 = `intid.IsFlagInnerBool`（function_master v1.2 核名；Ghidra 伪代码同名渲染），返回 AL 经 `MOVZX EDX,AL` @0xd17e21+`TEST RDX,RDX` @0xd17e24 后由双 `CMOVNZ` 无分支选择键对（真→"messages"，假→"messages_outer"）

## 出边清单
| 目标 | 类型 | 坐标 |
|---|---|---|
| 0xd174c0 `util.ContextIsNil` | rel32 直呼 | CALL @0xd17e00 |
| 0xd1a220 `intid.IsFlagInnerBool` | rel32 直呼 | CALL @0xd17e13 |
| 0x40f940 `runtime.panicdottypeE` | rel32 直呼 | CALL @0xd17e95 |
| 0x471de0 `runtime.morestack_noctxt` | rel32 直呼 | CALL @0xd17ea5 |
| gin-core.Context.Get（itab+0x78 fun 槽） | 间接 CALL RDX/RSI | CALL @0xd17e52 |

## 未决项

1. IsFlagInnerBool（FUNC-0xd1a220）的内部判定语义属另一函数分析范围（本批 b/c/d 组），本报告只记录调用契约（AL=bool 谓词）；其真值→"messages"（8B）、假值→"messages_outer"（14B）的选择极性已由 CMOVNZ 定向+E5 证实。

## 证据分级
E1 ELF 符号/DWARF（intid.go 源位、~r0 返回类型）；E2 asm/伪代码逐坐标；E3 DB 调用边（call_graph_determined v1.2）；E5 键常量 ELF 直读 + 类型描述符 + DWARF 互证（三方独立）。
