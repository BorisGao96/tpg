# FUNC-0xd19f20 — `IsSafetyModelPromptOversizedBool`（gin.Context 取值器，intid 统一家族）

## 身份
| 项 | 值 |
|---|---|
| 签名 | func IsSafetyModelPromptOversizedBool(c gin-core.Context) bool（DWARF 原型：void app/internal/pkg/intid.IsSafetyModelPromptOversizedBool(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, bool ~r0)） |
| 源位 | intid.go:751（DWARF；模块 MOD-006 = app/internal/pkg/intid） |
| 指令数 | 47（entry 0xd19f20，排他端 0xd19fc5，body 165B；排他端=asm 末条指令地址+长度实测） |
| 槽位口径 | function_master.function_size=192 = pclntab 槽位（entry..next entry，含对齐填充 27B），与 body 口径并存；asm 头部标签 body_end(excl)=0xd19fc4 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1 |
| 入边 | DB 冻结调用图 1 条全 CALL_DIRECT（chat_service 1）：chat_service.(*service).getCompletionTraceLogData(FUNC-0xe19380) @0xe1aeb0 |
| 出边 | 4 条：CALL 0xd174c0（rel32 直呼 util.ContextIsNil）／CALL RDX（itab fun[12]=Get 间接）／CALL 0x40f940（rel32 直呼 runtime.panicdottypeE）／CALL 0x471de0（rel32 直呼 runtime.morestack_noctxt.abi0） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读一致，E5）
```go
func IsSafetyModelPromptOversizedBool(c gin-core.Context) bool {   // intid.go:751（DWARF）；c=iface{itab,data} 经 RAX/RBX 传入
    if util.ContextIsNil(c) {              // CALL app/internal/pkg/util.ContextIsNil @0xd19f40（symtab: 0xd174c0）；TEST AL,AL
        return false                          // 零值块 @0xd19f8b（TEST AL,AL JNZ @0xd19f47）
    }
    v, ok := c.Get("is_safety_model_prompt_oversized")                  // itab fun[12]@+0x78：MOV RDX,[RSP+0x28] @0xd19f49 → MOV RDX,[RDX+0x78] @0xd19f4e；
                                           // LEA RBX,[0x…key] @0xd19f57；MOV ECX,0x20 @0xd19f5e；CALL RDX @0xd19f63
    if !ok || v == nil {                   // TEST CL,CL @0xd19f65 JZ @0xd19f67；TEST RAX,RAX @0xd19f69 JZ @0xd19f67
        return false                          // 零值块 @0xd19f83
    }
    return v.(bool)   // LEA RDX,[0xf3a500] @0xd19f6e；CMP RAX,RDX @0xd19f75；失配 JNZ @0xd19f78 → panicdottypeE @0xd19fa0（iface 类型 0xf74b20 @0xd19f96）
}
```
- 栈增长再入路径：CMP RSP,[R14+0x10] @entry、JBE @0xd19f24（栈增长分支）→ 存 RAX/RBX → CALL 0x471de0 @0xd19fb0 → 恢复后 JMP entry @0xd19fc0（family 统一骨架）。
- `MOV RDX,[RDX+0x78]` = gin-core.Context itab fun[12]=Get（73 方法表 ART-P06-094 解码，itab 偏移 0x78 逐项吻合）。

## 家族实例化
| 项 | 值 |
|---|---|
| key 常量 | "is_safety_model_prompt_oversized"：LEA RBX,[0x1114005] @0xd19f57，MOV ECX,0x20 @0xd19f5e；ELF .rodata 直读（VA−0xeab000+File off 0xaab000）读 32B 与语义一致 |
| 断言目标 | bool 描述符 0xf3a500（ELF 直读 size=1/kind=1(Bool)，ptrToThis→0xf10260 指针描述符 elem 回指 0xf3a500；Ghidra bool___Bool_type）；DWARF 返回类型 bool |
| 零值返回 | 缺键(!ok)或 v==nil 共用块 @0xd19f83；ContextIsNil 真块 @0xd19f8b；两路均返回 false（XOR EAX,EAX） |
| panic 路径 | 断言失配 → MOV RBX,RDX；LEA RCX,[0xf74b20] @0xd19f96（interface{}，ELF 直读 size=16/kind=20）；CALL runtime.panicdottypeE @0xd19fa0 |

## 未决项
无。
