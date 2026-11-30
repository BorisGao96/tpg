# FUNC-0xd1a820 — `PromptOrgTokensInt`（gin.Context 取值器，intid 统一家族）

## 身份
| 项 | 值 |
|---|---|
| 签名 | func PromptOrgTokensInt(c gin-core.Context) int（DWARF 原型：void app/internal/pkg/intid.PromptOrgTokensInt(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0)） |
| 源位 | intid.go:959（DWARF；模块 MOD-006 = app/internal/pkg/intid） |
| 指令数 | 47（entry 0xd1a820，排他端 0xd1a8c5，body 165B；排他端=asm 末条指令地址+长度实测） |
| 槽位口径 | function_master.function_size=192 = pclntab 槽位（entry..next entry，含对齐填充 27B），与 body 口径并存；asm 头部标签 body_end(excl)=0xd1a8c4 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1 |
| 入边 | DB 冻结调用图 8 条全 CALL_DIRECT（middleware 8）：middleware.(*middleware).checkParam(FUNC-0xe5f600) @0xe60451/0xe60496/0xe60600/0xe60656；middleware.(*middleware).checkParamForNoFilter(FUNC-0xe60be0) @0xe6194f/0xe61996/0xe61a8e/0xe61ae0 |
| 出边 | 4 条：CALL 0xd174c0（rel32 直呼 util.ContextIsNil）／CALL RDX（itab fun[12]=Get 间接）／CALL 0x40f940（rel32 直呼 runtime.panicdottypeE）／CALL 0x471de0（rel32 直呼 runtime.morestack_noctxt.abi0） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读一致，E5）
```go
func PromptOrgTokensInt(c gin-core.Context) int {   // intid.go:959（DWARF）；c=iface{itab,data} 经 RAX/RBX 传入
    if util.ContextIsNil(c) {              // CALL app/internal/pkg/util.ContextIsNil @0xd1a840（symtab: 0xd174c0）；TEST AL,AL
        return 0                          // 零值块 @0xd1a88b（TEST AL,AL JNZ @0xd1a847）
    }
    v, ok := c.Get("prompt_org_tokens")                  // itab fun[12]@+0x78：MOV RDX,[RSP+0x28] @0xd1a849 → MOV RDX,[RDX+0x78] @0xd1a84e；
                                           // LEA RBX,[0x…key] @0xd1a857；MOV ECX,0x11 @0xd1a85e；CALL RDX @0xd1a863
    if !ok || v == nil {                   // TEST CL,CL @0xd1a865 JZ @0xd1a867；TEST RAX,RAX @0xd1a869 JZ @0xd1a867
        return 0                          // 零值块 @0xd1a883
    }
    return v.(int)   // LEA RDX,[0xf3a640] @0xd1a86e；CMP RAX,RDX @0xd1a875；失配 JNZ @0xd1a878 → panicdottypeE @0xd1a8a0（iface 类型 0xf74b20 @0xd1a896）
}
```
- 栈增长再入路径：CMP RSP,[R14+0x10] @entry、JBE @0xd1a824（栈增长分支）→ 存 RAX/RBX → CALL 0x471de0 @0xd1a8b0 → 恢复后 JMP entry @0xd1a8c0（family 统一骨架）。
- `MOV RDX,[RDX+0x78]` = gin-core.Context itab fun[12]=Get（73 方法表 ART-P06-094 解码，itab 偏移 0x78 逐项吻合）。

## 家族实例化
| 项 | 值 |
|---|---|
| key 常量 | "prompt_org_tokens"：LEA RBX,[0x10ffbe8] @0xd1a857，MOV ECX,0x11 @0xd1a85e；ELF .rodata 直读（VA−0xeab000+File off 0xaab000）读 17B 与语义一致 |
| 断言目标 | int 描述符 0xf3a640（ELF 直读 size=8/kind=2(Int)，ptrToThis→0xf10360 elem 回指；Ghidra int___Int_type）；DWARF 返回类型 int |
| 零值返回 | 缺键(!ok)或 v==nil 共用块 @0xd1a883；ContextIsNil 真块 @0xd1a88b；两路均返回 0（XOR EAX,EAX） |
| panic 路径 | 断言失配 → MOV RBX,RDX；LEA RCX,[0xf74b20] @0xd1a896（interface{}，ELF 直读 size=16/kind=20）；CALL runtime.panicdottypeE @0xd1a8a0 |

## 未决项
无。
