# FUNC-0xd187e0 — `intid.CreatedInt`（上下文键 "created" 读取器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func CreatedInt(c gin-core.Context) int`（DWARF 原型：`void app/internal/pkg/intid.CreatedInt(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0)`；~r0 DW_AT_type <0x7777c>） |
| 源位 | intid.go:298（DWARF decl_line） |
| 边界 | entry 0xd187e0，排他端 0xd18885（asm 末条指令 JMP@0xd18880 长 5B 之排他端=TSV end+1；asm 头部 body_end(excl) 标签 0xd18884 实为 getBody().getMaxAddress() 末字节地址，比排他端小 1，P06-CAL（S-20261127-003）已定性该标签误导），47 条指令，body 165B（=排他端−entry，含体内 0xd18865 1 字节 0x90 NOP；=DWARF DW_AT_high_pc−entry，两源一致）；function_master.function_size=192 为 pclntab 槽位口径（entry..next entry 含对齐填充），三口径并存已声明 |
| 入边 | 15 条 CALL_DIRECT（11 个调用方函数）；代表：so_model_repo.(*repo).GetResult（FUNC-0xd4f680，调用位 0xd4fff5）；so_model_repo.(*repo).GetResultNotStream（FUNC-0xd51d00，调用位 0xd5244a）；chat_service.(*service).CompletionsEvaluate.func1（FUNC-0xdf7140，调用位 0xdf75b6）；chat_service.(*service).CompletionsEval.func1（FUNC-0xdf82c0，调用位 0xdf8716）；chat_service.(*service).doProcessWhiteAnswerNotStream（FUNC-0xe007a0，调用位 0xe0094a）；另有 chat_service.(*service).doProcessSensitiveInputReject（FUNC-0xe00e00）、chat_service.(*service).doProcessSensitiveInputRejectNotStream（FUNC-0xe01760）、chat_service.(*service).processMain（FUNC-0xe07040）、chat_service.(*service).processMainNotStream（FUNC-0xe0d540）、chat_service.(*service).getCompletionTraceLogData（FUNC-0xe19380）、router/middleware.getCompletionTraceLogData（FUNC-0xe592a0） |
| 出边 | 4 个调用位：CALL 0xd174c0（util.ContextIsNil，rel32）@0xd18800、CALL RDX（gin-core.Context itab fun[12]@itab+0x78 方法，间接；方法名 Get 为 B1 批 itab 解码，跨批次引用）@0xd18823、CALL 0x40f940（runtime.panicdottypeE，rel32）@0xd18860、CALL 0x471de0（runtime.morestack_noctxt.abi0，rel32）@0xd18870 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读/DWARF 交叉一致，E5）
```go
func CreatedInt(c gin-core.Context) int {
    if util.ContextIsNil(c) {                 // CALL 0xd174c0 @0xd18800; TEST AL,AL @0xd18805; JNZ @0xd18807
        return 0                               // XOR EAX,EAX @0xd1884b
    }
    created, exist := c.Get("created")     // itab 槽 [c+0x78]→RDX @0xd1880e；LEA RBX,[0x10f3cea] @0xd18817；MOV ECX,0x7 @0xd1881e；CALL RDX @0xd18823
    if !exist || created == nil {                                   // TEST CL,CL @0xd18825; JZ @0xd18827; TEST RAX,RAX @0xd18829; JZ @0xd1882c
        return 0                               // XOR EAX,EAX @0xd18843
    }
    return created.(int)                                           // LEA RDX,[0xf3a640] @0xd1882e; CMP RAX,RDX @0xd18835; JNZ→panic @0xd18838; MOV RAX,[RBX] @0xd1883a（eface data 字）
}
```
- gin-core.Context itab fun[12]（itab+0x78）方法名 Get(string) (interface{}, bool) 为 B1 批方法表解码结论（跨批次引用）；本批实证槽偏移与调用约定。调用约定实测：入参 RAX=itab/RBX=data（prologue 溢栈 [RSP+0x28]/[RSP+0x30]），调用时 RAX=data、RBX=key 指针、ECX=key 长度；返回 RAX=eface _type、RBX=data 指针、CL=bool。
- 栈增长 prologue：`CMP RSP,[R14+0x10]` @0xd187e0；`JBE` @0xd187e4 → morestack 路径 `CALL 0x471de0` @0xd18870 → `JMP` 回 entry @0xd18880。

## 家族实例化
- 键常量：`"created"` VA 0x10f3cea len 7 —— ELF .rodata 直读 7 字节 = `"created"`（逐字节吻合）。
- 类型断言目标：0xf3a640 —— ELF 直读 size=8、kind=reflect.Int（int）+ Ghidra 符号化 `int___Int_type`（pseudocode_ghidra.c）+ DWARF 返回类型互证。
- panic 面板：interface{} 空接口类型描述符 0xf74b20（ELF kind=20/size=16）；断言失配 → `MOV RBX,RDX`（目标描述符）+ `LEA RCX,[0xf74b20]` + `CALL runtime.panicdottypeE` → panic "interface conversion: interface {} is <have>, not int"。
- 零值路径：ctx nil @0xd1884b、exist=false/接口 nil @0xd18843（`XOR EAX,EAX`）。

## DWARF 局部变量（E1）
created（interface{}，DW_AT_type <0x79224>→runtime.eface，decl_line 302）、exist（bool，<0x77025>，decl_line 303）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| ContextIsNil 调用+判空 | 0xd18800/0xd18805/0xd18807 |
| c.Get（itab+0x78 间接调用） | 0xd1880e/0xd18817/0xd1881e/0xd18823 |
| exist/nil 闸 | 0xd18825/0xd18827/0xd18829/0xd1882c |
| 类型断言 | 0xf3a640 @0xd1882e/0xd18835/0xd18838 |
| panicdottypeE | 0xd18853/0xd18856/0xd18860（0x40f940 symtab 实证） |
| 返回值装载 | 0xd1883a `MOV RAX,[RBX]` |

## 未决项
无
