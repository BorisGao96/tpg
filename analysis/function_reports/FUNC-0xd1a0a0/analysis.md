# FUNC-0xd1a0a0 — `IsPrivateBool`（gin.Context 取值器，intid 统一家族）

## 身份
| 项 | 值 |
|---|---|
| 签名 | func IsPrivateBool(c gin-core.Context) bool（DWARF 原型：void app/internal/pkg/intid.IsPrivateBool(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, bool ~r0)） |
| 源位 | intid.go:777（DWARF；模块 MOD-006 = app/internal/pkg/intid） |
| 指令数 | 45（entry 0xd1a0a0，排他端 0xd1a147，body 167B；排他端=asm 末条指令地址+长度实测） |
| 槽位口径 | function_master.function_size=192 = pclntab 槽位（entry..next entry，含对齐填充 25B），与 body 口径并存；asm 头部标签 body_end(excl)=0xd1a146 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1 |
| 入边 | DB 冻结调用图 17 条全 CALL_DIRECT（adm_manage_api_repo 3 + gpu_usage_api_repo 1 + openai_model_repo 1 + pot_api_repo 1 + sensitive_word_repo 4 + so_model_repo 1 + so_model_tokenize_repo 2 + chat_service 3 + middleware 1）：adm_manage_api_repo(FUNC-0xd1f820) @0xd1f8ac；adm_manage_api_repo(FUNC-0xd203e0) @0xd2046f；adm_manage_api_repo(FUNC-0xd20f40) @0xd21048；gpu_usage_api_repo(FUNC-0xd2a540) @0xd2a593；openai_model_repo(FUNC-0xd33f40) @0xd33f71（+12 条） |
| 出边 | 4 条：CALL 0xd174c0（rel32 直呼 util.ContextIsNil）／CALL RDX（itab fun[12]=Get 间接）／CALL 0x40f940（rel32 直呼 runtime.panicdottypeE）／CALL 0x471de0（rel32 直呼 runtime.morestack_noctxt.abi0） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读一致，E5）
```go
func IsPrivateBool(c gin-core.Context) bool {   // intid.go:777（DWARF）；c=iface{itab,data} 经 RAX/RBX 传入
    if util.ContextIsNil(c) {              // CALL app/internal/pkg/util.ContextIsNil @0xd1a0c0（symtab: 0xd174c0）；TEST AL,AL
        return true                          // 零值块 @0xd1a10e（TEST AL,AL JNZ @0xd1a0c7）
    }
    v, ok := c.Get("is_private")                  // itab fun[12]@+0x78：MOV RDX,[RSP+0x28] @0xd1a0c9 → MOV RDX,[RDX+0x78] @0xd1a0ce；
                                           // LEA RBX,[0x…key] @0xd1a0d7；MOV ECX,0xa @0xd1a0de；CALL RDX @0xd1a0e3
    if !ok || v == nil {                   // TEST CL,CL @0xd1a0e5 JZ @0xd1a0e7；TEST RAX,RAX @0xd1a0e9 JZ @0xd1a0e7
        return true                          // 零值块 @0xd1a103
    }
    return v.(bool)   // LEA RDX,[0xf3a500] @0xd1a0ee；CMP RAX,RDX @0xd1a0f5；失配 JNZ @0xd1a0f8 → panicdottypeE @0xd1a123（iface 类型 0xf74b20 @0xd1a11c）
}
```
- 栈增长再入路径：CMP RSP,[R14+0x10] @entry、JBE @0xd1a0a4（栈增长分支）→ 存 RAX/RBX → CALL 0x471de0 @0xd1a133 → 恢复后 JMP entry @0xd1a142（family 统一骨架）。
- `MOV RDX,[RDX+0x78]` = gin-core.Context itab fun[12]=Get（73 方法表 ART-P06-094 解码，itab 偏移 0x78 逐项吻合）。

## 家族实例化
| 项 | 值 |
|---|---|
| key 常量 | "is_private"：LEA RBX,[0x10f7cf0] @0xd1a0d7，MOV ECX,0xa @0xd1a0de；ELF .rodata 直读（VA−0xeab000+File off 0xaab000）读 10B 与语义一致 |
| 断言目标 | bool 描述符 0xf3a500（ELF 直读 size=1/kind=1(Bool)，ptrToThis→0xf10260 elem 回指；Ghidra bool___Bool_type）；DWARF 返回类型 bool |
| 零值返回 | 缺键(!ok)或 v==nil 共用块 @0xd1a103；ContextIsNil 真块 @0xd1a10e；两路均返回 true（MOV EAX,0x1） |
| panic 路径 | 断言失配 → MOV RBX,RDX；LEA RCX,[0xf74b20] @0xd1a11c（interface{}，ELF 直读 size=16/kind=20）；CALL runtime.panicdottypeE @0xd1a123 |

## 特有发现
- 特有偏差：缺键/nil 与 ContextIsNil 两路零值返回 true（MOV EAX,0x1）而非 false；本组最高扇入之一（17 入边/9 包）

## 未决项
无。
