# FUNC-0xd1a220 — `IsFlagInnerBool`（gin.Context 取值器，intid 统一家族）

## 身份
| 项 | 值 |
|---|---|
| 签名 | func IsFlagInnerBool(c gin-core.Context) bool（DWARF 原型：void app/internal/pkg/intid.IsFlagInnerBool(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, bool ~r0)） |
| 源位 | intid.go:803（DWARF；模块 MOD-006 = app/internal/pkg/intid） |
| 指令数 | 47（entry 0xd1a220，排他端 0xd1a2c5，body 165B；排他端=asm 末条指令地址+长度实测） |
| 槽位口径 | function_master.function_size=192 = pclntab 槽位（entry..next entry，含对齐填充 27B），与 body 口径并存；asm 头部标签 body_end(excl)=0xd1a2c4 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1 |
| 入边 | DB 冻结调用图 1 条全 CALL_DIRECT（intid 同包 1）：intid.ParamMessageOuterString(FUNC-0xd17de0) @0xd17e13 |
| 出边 | 4 条：CALL 0xd174c0（rel32 直呼 util.ContextIsNil）／CALL RDX（itab fun[12]=Get 间接）／CALL 0x40f940（rel32 直呼 runtime.panicdottypeE）／CALL 0x471de0（rel32 直呼 runtime.morestack_noctxt.abi0） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读一致，E5）
```go
func IsFlagInnerBool(c gin-core.Context) bool {   // intid.go:803（DWARF）；c=iface{itab,data} 经 RAX/RBX 传入
    if util.ContextIsNil(c) {              // CALL app/internal/pkg/util.ContextIsNil @0xd1a240（symtab: 0xd174c0）；TEST AL,AL
        return false                          // 零值块 @0xd1a28b（TEST AL,AL JNZ @0xd1a247）
    }
    v, ok := c.Get("is_flag_inner")                  // itab fun[12]@+0x78：MOV RDX,[RSP+0x28] @0xd1a249 → MOV RDX,[RDX+0x78] @0xd1a24e；
                                           // LEA RBX,[0x…key] @0xd1a257；MOV ECX,0xd @0xd1a25e；CALL RDX @0xd1a263
    if !ok || v == nil {                   // TEST CL,CL @0xd1a265 JZ @0xd1a267；TEST RAX,RAX @0xd1a269 JZ @0xd1a267
        return false                          // 零值块 @0xd1a283
    }
    return v.(bool)   // LEA RDX,[0xf3a500] @0xd1a26e；CMP RAX,RDX @0xd1a275；失配 JNZ @0xd1a278 → panicdottypeE @0xd1a2a0（iface 类型 0xf74b20 @0xd1a296）
}
```
- 栈增长再入路径：CMP RSP,[R14+0x10] @entry、JBE @0xd1a224（栈增长分支）→ 存 RAX/RBX → CALL 0x471de0 @0xd1a2b0 → 恢复后 JMP entry @0xd1a2c0（family 统一骨架）。
- `MOV RDX,[RDX+0x78]` = gin-core.Context itab fun[12]=Get（73 方法表 ART-P06-094 解码，itab 偏移 0x78 逐项吻合）。

## 家族实例化
| 项 | 值 |
|---|---|
| key 常量 | "is_flag_inner"：LEA RBX,[0x10fb3b6] @0xd1a257，MOV ECX,0xd @0xd1a25e；ELF .rodata 直读（VA−0xeab000+File off 0xaab000）读 13B 与语义一致 |
| 断言目标 | bool 描述符 0xf3a500（ELF 直读 size=1/kind=1(Bool)，ptrToThis→0xf10260 elem 回指；Ghidra bool___Bool_type）；DWARF 返回类型 bool |
| 零值返回 | 缺键(!ok)或 v==nil 共用块 @0xd1a283；ContextIsNil 真块 @0xd1a28b；两路均返回 false（XOR EAX,EAX） |
| panic 路径 | 断言失配 → MOV RBX,RDX；LEA RCX,[0xf74b20] @0xd1a296（interface{}，ELF 直读 size=16/kind=20）；CALL runtime.panicdottypeE @0xd1a2a0 |

## 特有发现
- 特有结构：唯一直接调用方为同包 ParamMessageOuterString（intid 包内组合使用，非外部消费）

## 未决项
无。
