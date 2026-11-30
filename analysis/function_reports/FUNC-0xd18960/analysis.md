# FUNC-0xd18960 — `intid.CompletionsDefaultMaxTokens`（上下文键 "default_max_tokens" 读取器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func CompletionsDefaultMaxTokens(c gin-core.Context) int`（DWARF 原型：`void app/internal/pkg/intid.CompletionsDefaultMaxTokens(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0)`；~r0 DW_AT_type <0x7777c>） |
| 源位 | intid.go:324（DWARF decl_line） |
| 边界 | entry 0xd18960，排他端 0xd18a05（asm 末条指令 JMP@0xd18a00 长 5B 之排他端=TSV end+1；asm 头部 body_end(excl) 标签 0xd18a04 实为 getBody().getMaxAddress() 末字节地址，比排他端小 1，P06-CAL（S-20261127-003）已定性该标签误导），47 条指令，body 165B（=排他端−entry，含体内 0xd189e5 1 字节 0x90 NOP；=DWARF DW_AT_high_pc−entry，两源一致）；function_master.function_size=192 为 pclntab 槽位口径（entry..next entry 含对齐填充），三口径并存已声明 |
| 入边 | 1 条 CALL_DIRECT（1 个调用方函数）；代表：chat_service.(*service).preReportUse（FUNC-0xdff2e0，调用位 0xdff3a7） |
| 出边 | 4 个调用位：CALL 0xd174c0（util.ContextIsNil，rel32）@0xd18980、CALL RDX（gin-core.Context itab fun[12]@itab+0x78 方法，间接；方法名 Get 为 B1 批 itab 解码，跨批次引用）@0xd189a3、CALL 0x40f940（runtime.panicdottypeE，rel32）@0xd189e0、CALL 0x471de0（runtime.morestack_noctxt.abi0，rel32）@0xd189f0 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读/DWARF 交叉一致，E5）
```go
func CompletionsDefaultMaxTokens(c gin-core.Context) int {
    if util.ContextIsNil(c) {                 // CALL 0xd174c0 @0xd18980; TEST AL,AL @0xd18985; JNZ @0xd18987
        return 0                               // XOR EAX,EAX @0xd189cb
    }
    tokens, exist := c.Get("default_max_tokens")// itab 槽 [c+0x78]→RDX @0xd1898e；LEA RBX,[0x1100a47] @0xd18997；MOV ECX,0x12 @0xd1899e；CALL RDX @0xd189a3
    if !exist || tokens == nil {                                   // TEST CL,CL @0xd189a5; JZ @0xd189a7; TEST RAX,RAX @0xd189a9; JZ @0xd189ac
        return 0                               // XOR EAX,EAX @0xd189c3
    }
    return tokens.(int)                                           // LEA RDX,[0xf3a640] @0xd189ae; CMP RAX,RDX @0xd189b5; JNZ→panic @0xd189b8; MOV RAX,[RBX] @0xd189ba（eface data 字）
}
```
- gin-core.Context itab fun[12]（itab+0x78）方法名 Get(string) (interface{}, bool) 为 B1 批方法表解码结论（跨批次引用）；本批实证槽偏移与调用约定。调用约定实测：入参 RAX=itab/RBX=data（prologue 溢栈 [RSP+0x28]/[RSP+0x30]），调用时 RAX=data、RBX=key 指针、ECX=key 长度；返回 RAX=eface _type、RBX=data 指针、CL=bool。
- 栈增长 prologue：`CMP RSP,[R14+0x10]` @0xd18960；`JBE` @0xd18964 → morestack 路径 `CALL 0x471de0` @0xd189f0 → `JMP` 回 entry @0xd18a00。

## 家族实例化
- 键常量：`"default_max_tokens"` VA 0x1100a47 len 18 —— ELF .rodata 直读 18 字节 = `"default_max_tokens"`（逐字节吻合）。
- 类型断言目标：0xf3a640 —— ELF 直读 size=8、kind=reflect.Int（int）+ Ghidra 符号化 `int___Int_type`（pseudocode_ghidra.c）+ DWARF 返回类型互证。
- panic 面板：interface{} 空接口类型描述符 0xf74b20（ELF kind=20/size=16）；断言失配 → `MOV RBX,RDX`（目标描述符）+ `LEA RCX,[0xf74b20]` + `CALL runtime.panicdottypeE` → panic "interface conversion: interface {} is <have>, not int"。
- 零值路径：ctx nil @0xd189cb、exist=false/接口 nil @0xd189c3（`XOR EAX,EAX`）。

## DWARF 局部变量（E1）
tokens（interface{}，DW_AT_type <0x79224>→runtime.eface，decl_line 328）、exist（bool，<0x77025>，decl_line 329）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| ContextIsNil 调用+判空 | 0xd18980/0xd18985/0xd18987 |
| c.Get（itab+0x78 间接调用） | 0xd1898e/0xd18997/0xd1899e/0xd189a3 |
| exist/nil 闸 | 0xd189a5/0xd189a7/0xd189a9/0xd189ac |
| 类型断言 | 0xf3a640 @0xd189ae/0xd189b5/0xd189b8 |
| panicdottypeE | 0xd189d3/0xd189d6/0xd189e0（0x40f940 symtab 实证） |
| 返回值装载 | 0xd189ba `MOV RAX,[RBX]` |

## 未决项
无
