# FUNC-0xd18a20 — `intid.InitTime`（上下文键 "init_time" 读取器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func InitTime(c gin-core.Context) time.Time`（DWARF 原型：`void app/internal/pkg/intid.InitTime(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, time.Time ~r0)`；~r0 DW_AT_type <0x913df>） |
| 源位 | intid.go:337（DWARF decl_line） |
| 边界 | entry 0xd18a20，排他端 0xd18ad4（asm 末条指令 JMP@0xd18acf 长 5B 之排他端=TSV end+1；asm 头部 body_end(excl) 标签 0xd18ad3 实为 getBody().getMaxAddress() 末字节地址，比排他端小 1，P06-CAL（S-20261127-003）已定性该标签误导），49 条指令，body 180B（=排他端−entry，含体内 0xd18ab3 1 字节 0x90 NOP；=DWARF DW_AT_high_pc−entry，两源一致）；function_master.function_size=192 为 pclntab 槽位口径（entry..next entry 含对齐填充），三口径并存已声明 |
| 入边 | 8 条 CALL_DIRECT（3 个调用方函数）；代表：chat_service.(*service).doProcessQuestionStream.func4（FUNC-0xe05ea0，调用位 0xe05fe1）；chat_service.(*service).processMain（FUNC-0xe07040，调用位 0xe07bb5,0xe07cd8,0xe09040,0xe09164,0xe09300,0xe09424，×6）；chat_service.(*service).getCompletionTraceLogData（FUNC-0xe19380，调用位 0xe19840） |
| 出边 | 6 个调用位：CALL 0xd174c0（util.ContextIsNil，rel32）@0xd18a40、CALL RDX（gin-core.Context itab fun[12]@itab+0x78 方法，间接；方法名 Get 为 B1 批 itab 解码，跨批次引用）@0xd18a63、CALL 0x4d8300（time.Now，rel32）×2 @0xd18a8e/0xd18a99、CALL 0x40f940（runtime.panicdottypeE，rel32）@0xd18aae、CALL 0x471de0（runtime.morestack_noctxt.abi0，rel32）@0xd18ac0 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读/DWARF 交叉一致，E5）
```go
func InitTime(c gin-core.Context) time.Time {
    if util.ContextIsNil(c) {                  // CALL 0xd174c0 @0xd18a40; TEST AL,AL @0xd18a45; JNZ @0xd18a47
        return time.Now()                       // CALL 0x4d8300 @0xd18a99（time.Now，symtab 实证）
    }
    initTime, exist := c.Get("init_time")          // itab 槽 [c+0x78]→RDX @0xd18a4e；LEA RBX,[0x10f69aa] @0xd18a57；MOV ECX,0x9 @0xd18a5e；CALL RDX @0xd18a63
    if !exist || initTime == nil {              // TEST CL,CL @0xd18a65; JZ @0xd18a67; TEST RAX,RAX @0xd18a69; JZ @0xd18a6c
        return time.Now()                       // CALL 0x4d8300 @0xd18a8e
    }
    return initTime.(time.Time)                 // LEA RDX,[0x10c7ca0] @0xd18a6e; CMP RAX,RDX @0xd18a75; JNZ→panic @0xd18a78；
                                                //   data 24B 拷入 RAX/RBX/RCX @0xd18a7a-0xd18a85（wall/ext/loc 三字）
}
```
- 家族偏差（组内唯一）：三条失败路径均回退 `time.Now()`（0x4d8300，symtab 实证 110B）而非零值 time.Time；返回值 24B（wall uint64/ext int64/loc *Location）经 RAX/RBX/RCX 三寄存器返回（@0xd18a7a-0xd18a85 `MOV RAX,[RBX]`/`MOV RDX,[RBX+8]`/`MOV RCX,[RBX+0x10]`/`MOV RBX,RDX`）。
- gin-core.Context itab fun[12]（itab+0x78）方法名 Get(string) (interface{}, bool) 为 B1 批方法表解码结论（跨批次引用）；本批实证槽偏移与调用约定。调用约定实测：入参 RAX=itab/RBX=data（prologue 溢栈 [RSP+0x28]/[RSP+0x30]），调用时 RAX=data、RBX=key 指针、ECX=key 长度；返回 RAX=eface _type、RBX=data 指针、CL=bool。
- 栈增长 prologue：`CMP RSP,[R14+0x10]` @0xd18a20；`JBE` @0xd18a24 → morestack 路径 `CALL 0x471de0` @0xd18ac0 → `JMP` 回 entry @0xd18acf。

## 家族实例化
- 键常量：`"init_time"` VA 0x10f69aa len 9 —— ELF .rodata 直读 9 字节 = `"init_time"`（逐字节吻合）。
- 类型断言目标：0x10c7ca0 —— ELF 直读 size=24、kind=reflect.Struct（time.Time 结构类型（24B = wall/ext/loc））+ Ghidra 符号化 `time_Time___Struct_type`（pseudocode_ghidra.c）+ DWARF 返回类型互证。
- panic 面板：interface{} 空接口类型描述符 0xf74b20（ELF kind=20/size=16）；断言失配 → `MOV RBX,RDX`（目标描述符）+ `LEA RCX,[0xf74b20]` + `CALL runtime.panicdottypeE` → panic "interface conversion: interface {} is <have>, not time.Time"。
- 零值路径：ctx nil @0xd18a99、exist=false/接口 nil @0xd18a8e —— 均 `CALL time.Now`（非零值）。

## DWARF 局部变量（E1）
initTime（interface{}，DW_AT_type <0x79224>→runtime.eface，decl_line 341）、exist（bool，<0x77025>，decl_line 342）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| ContextIsNil 调用+判空 | 0xd18a40/0xd18a45/0xd18a47 |
| c.Get（itab+0x78 间接调用） | 0xd18a4e/0xd18a57/0xd18a5e/0xd18a63 |
| exist/nil 闸 | 0xd18a65/0xd18a67/0xd18a69/0xd18a6c |
| 类型断言 | 0x10c7ca0 @0xd18a6e/0xd18a75/0xd18a78 |
| panicdottypeE | 0xd18aa4/0xd18aa7/0xd18aae（0x40f940 symtab 实证） |
| time.Now 回退 ×2 | 0xd18a8e/0xd18a99（0x4d8300 symtab 实证 110B） |
| 24B 返回拷贝 | 0xd18a7a-0xd18a85 |

## 未决项
无
