# FUNC-0xd19020 — `intid.ProcessWebSearchIntentCostInt`（上下文键 "process_web_search_intent_cost" 读取器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func ProcessWebSearchIntentCostInt(c gin-core.Context) int`（DWARF 原型：`void app/internal/pkg/intid.ProcessWebSearchIntentCostInt(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0)`；~r0 DW_AT_type <0x7777c>） |
| 源位 | intid.go:440（DWARF decl_line） |
| 边界 | entry 0xd19020，排他端 0xd190c5（asm 末条指令 JMP@0xd190c0 长 5B 之排他端=TSV end+1；asm 头部 body_end(excl) 标签 0xd190c4 实为 getBody().getMaxAddress() 末字节地址，比排他端小 1，P06-CAL（S-20261127-003）已定性该标签误导），47 条指令，body 165B（=排他端−entry，含体内 0xd190a5 1 字节 0x90 NOP；=DWARF DW_AT_high_pc−entry，两源一致）；function_master.function_size=192 为 pclntab 槽位口径（entry..next entry 含对齐填充），三口径并存已声明 |
| 入边 | 2 条 CALL_DIRECT（2 个调用方函数）；代表：chat_service.(*service).getCompletionTraceLogData（FUNC-0xe19380，调用位 0xe1a640）；router/middleware.getCompletionTraceLogData（FUNC-0xe592a0，调用位 0xe5a360） |
| 出边 | 4 个调用位：CALL 0xd174c0（util.ContextIsNil，rel32）@0xd19040、CALL RDX（gin-core.Context itab fun[12]@itab+0x78 方法，间接；方法名 Get 为 B1 批 itab 解码，跨批次引用）@0xd19063、CALL 0x40f940（runtime.panicdottypeE，rel32）@0xd190a0、CALL 0x471de0（runtime.morestack_noctxt.abi0，rel32）@0xd190b0 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读/DWARF 交叉一致，E5）
```go
func ProcessWebSearchIntentCostInt(c gin-core.Context) int {
    if util.ContextIsNil(c) {                 // CALL 0xd174c0 @0xd19040; TEST AL,AL @0xd19045; JNZ @0xd19047
        return 0                               // XOR EAX,EAX @0xd1908b
    }
    initTime, exist := c.Get("process_web_search_intent_cost")// itab 槽 [c+0x78]→RDX @0xd1904e；LEA RBX,[0x111148d] @0xd19057；MOV ECX,0x1e @0xd1905e；CALL RDX @0xd19063
    if !exist || initTime == nil {                                   // TEST CL,CL @0xd19065; JZ @0xd19067; TEST RAX,RAX @0xd19069; JZ @0xd1906c
        return 0                               // XOR EAX,EAX @0xd19083
    }
    return initTime.(int64)                                           // LEA RDX,[0xf3a700] @0xd1906e; CMP RAX,RDX @0xd19075; JNZ→panic @0xd19078; MOV RAX,[RBX] @0xd1907a（eface data 字）（断言 int64 后同宽转 int，转换无指令）
}
```
- 类型口径特记：DWARF 声明返回类型 int（~r0 <0x7777c>），断言目标描述符为 int64（0xf3a700）——源码形态推断为 `int(initTime.(int64))`；int64→int 同宽恒等转换无机器指令（推断，源文本不可得；两个支撑事实均为直接证据）。
- gin-core.Context itab fun[12]（itab+0x78）方法名 Get(string) (interface{}, bool) 为 B1 批方法表解码结论（跨批次引用）；本批实证槽偏移与调用约定。调用约定实测：入参 RAX=itab/RBX=data（prologue 溢栈 [RSP+0x28]/[RSP+0x30]），调用时 RAX=data、RBX=key 指针、ECX=key 长度；返回 RAX=eface _type、RBX=data 指针、CL=bool。
- 栈增长 prologue：`CMP RSP,[R14+0x10]` @0xd19020；`JBE` @0xd19024 → morestack 路径 `CALL 0x471de0` @0xd190b0 → `JMP` 回 entry @0xd190c0。

## 家族实例化
- 键常量：`"process_web_search_intent_cost"` VA 0x111148d len 30 —— ELF .rodata 直读 30 字节 = `"process_web_search_intent_cost"`（逐字节吻合）。
- 类型断言目标：0xf3a700 —— ELF 直读 size=8、kind=reflect.Int64（int64）+ Ghidra 符号化 `int64___Int64_type`（pseudocode_ghidra.c）+ DWARF 返回类型互证。
- panic 面板：interface{} 空接口类型描述符 0xf74b20（ELF kind=20/size=16）；断言失配 → `MOV RBX,RDX`（目标描述符）+ `LEA RCX,[0xf74b20]` + `CALL runtime.panicdottypeE` → panic "interface conversion: interface {} is <have>, not int64"。
- 零值路径：ctx nil @0xd1908b、exist=false/接口 nil @0xd19083（`XOR EAX,EAX`）。

## DWARF 局部变量（E1）
initTime（interface{}，DW_AT_type <0x79224>→runtime.eface，decl_line 444）、exist（bool，<0x77025>，decl_line 445）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| ContextIsNil 调用+判空 | 0xd19040/0xd19045/0xd19047 |
| c.Get（itab+0x78 间接调用） | 0xd1904e/0xd19057/0xd1905e/0xd19063 |
| exist/nil 闸 | 0xd19065/0xd19067/0xd19069/0xd1906c |
| 类型断言 | 0xf3a700 @0xd1906e/0xd19075/0xd19078 |
| panicdottypeE | 0xd19093/0xd19096/0xd190a0（0x40f940 symtab 实证） |
| 返回值装载 | 0xd1907a `MOV RAX,[RBX]` |

## 未决项
无
