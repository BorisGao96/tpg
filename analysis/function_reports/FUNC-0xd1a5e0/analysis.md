# FUNC-0xd1a5e0 — `PromptCacheHitTokensInt`（gin.Context 取值器，intid 统一家族）

## 身份
| 项 | 值 |
|---|---|
| 签名 | func PromptCacheHitTokensInt(c gin-core.Context) int（DWARF 原型：void app/internal/pkg/intid.PromptCacheHitTokensInt(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0)） |
| 源位 | intid.go:920（DWARF；模块 MOD-006 = app/internal/pkg/intid） |
| 指令数 | 47（entry 0xd1a5e0，排他端 0xd1a685，body 165B；排他端=asm 末条指令地址+长度实测） |
| 槽位口径 | function_master.function_size=192 = pclntab 槽位（entry..next entry，含对齐填充 27B），与 body 口径并存；asm 头部标签 body_end(excl)=0xd1a684 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1 |
| 入边 | DB 冻结调用图 35 条全 CALL_DIRECT（chat_service 35）：chat_service.(*service).doProcessQuestionForEvaluate(FUNC-0xdf9040) @0xdfaba0/0xdfabe0；chat_service(FUNC-0xdfc300) @0xdfde40/0xdfde80；chat_service(FUNC-0xdffe60) @0xe000a6（+30 条，全部 chat_service） |
| 出边 | 4 条：CALL 0xd174c0（rel32 直呼 util.ContextIsNil）／CALL RDX（itab fun[12]=Get 间接）／CALL 0x40f940（rel32 直呼 runtime.panicdottypeE）／CALL 0x471de0（rel32 直呼 runtime.morestack_noctxt.abi0） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读一致，E5）
```go
func PromptCacheHitTokensInt(c gin-core.Context) int {   // intid.go:920（DWARF）；c=iface{itab,data} 经 RAX/RBX 传入
    if util.ContextIsNil(c) {              // CALL app/internal/pkg/util.ContextIsNil @0xd1a600（symtab: 0xd174c0）；TEST AL,AL
        return 0                          // 零值块 @0xd1a64b（TEST AL,AL JNZ @0xd1a607）
    }
    v, ok := c.Get("prompt_cache_hit_tokens")                  // itab fun[12]@+0x78：MOV RDX,[RSP+0x28] @0xd1a609 → MOV RDX,[RDX+0x78] @0xd1a60e；
                                           // LEA RBX,[0x…key] @0xd1a617；MOV ECX,0x17 @0xd1a61e；CALL RDX @0xd1a623
    if !ok || v == nil {                   // TEST CL,CL @0xd1a625 JZ @0xd1a627；TEST RAX,RAX @0xd1a629 JZ @0xd1a627
        return 0                          // 零值块 @0xd1a643
    }
    return v.(int)   // LEA RDX,[0xf3a640] @0xd1a62e；CMP RAX,RDX @0xd1a635；失配 JNZ @0xd1a638 → panicdottypeE @0xd1a660（iface 类型 0xf74b20 @0xd1a656）
}
```
- 栈增长再入路径：CMP RSP,[R14+0x10] @entry、JBE @0xd1a5e4（栈增长分支）→ 存 RAX/RBX → CALL 0x471de0 @0xd1a670 → 恢复后 JMP entry @0xd1a680（family 统一骨架）。
- `MOV RDX,[RDX+0x78]` = gin-core.Context itab fun[12]=Get（73 方法表 ART-P06-094 解码，itab 偏移 0x78 逐项吻合）。

## 家族实例化
| 项 | 值 |
|---|---|
| key 常量 | "prompt_cache_hit_tokens"：LEA RBX,[0x1107aa3] @0xd1a617，MOV ECX,0x17 @0xd1a61e；ELF .rodata 直读（VA−0xeab000+File off 0xaab000）读 23B 与语义一致 |
| 断言目标 | int 描述符 0xf3a640（ELF 直读 size=8/kind=2(Int)，ptrToThis→0xf10360 elem 回指；Ghidra int___Int_type）；DWARF 返回类型 int |
| 零值返回 | 缺键(!ok)或 v==nil 共用块 @0xd1a643；ContextIsNil 真块 @0xd1a64b；两路均返回 0（XOR EAX,EAX） |
| panic 路径 | 断言失配 → MOV RBX,RDX；LEA RCX,[0xf74b20] @0xd1a656（interface{}，ELF 直读 size=16/kind=20）；CALL runtime.panicdottypeE @0xd1a660 |

## 未决项
无。
