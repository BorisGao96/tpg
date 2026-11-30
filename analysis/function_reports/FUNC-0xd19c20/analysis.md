# FUNC-0xd19c20 — `HttpResString`（gin.Context 取值器，intid 统一家族）

## 身份
| 项 | 值 |
|---|---|
| 签名 | func HttpResString(c gin-core.Context) string（DWARF 原型：void app/internal/pkg/intid.HttpResString(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string ~r0)） |
| 源位 | intid.go:660（DWARF；模块 MOD-006 = app/internal/pkg/intid） |
| 指令数 | 48（entry 0xd19c20，排他端 0xd19cc9，body 169B；排他端=asm 末条指令地址+长度实测） |
| 槽位口径 | function_master.function_size=192 = pclntab 槽位（entry..next entry，含对齐填充 23B），与 body 口径并存；asm 头部标签 body_end(excl)=0xd19cc8 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1 |
| 入边 | DB 冻结调用图 2 条全 CALL_DIRECT（chat_service 2）：chat_service.(*service).getCompletionTraceLogData(FUNC-0xe19380) @0xe1ac75/0xe1ada9 |
| 出边 | 4 条：CALL 0xd174c0（rel32 直呼 util.ContextIsNil）／CALL RDX（itab fun[12]=Get 间接）／CALL 0x40f940（rel32 直呼 runtime.panicdottypeE）／CALL 0x471de0（rel32 直呼 runtime.morestack_noctxt.abi0） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读一致，E5）
```go
func HttpResString(c gin-core.Context) string {   // intid.go:660（DWARF）；c=iface{itab,data} 经 RAX/RBX 传入
    if util.ContextIsNil(c) {              // CALL app/internal/pkg/util.ContextIsNil @0xd19c40（symtab: 0xd174c0）；TEST AL,AL
        return ""                          // 零值块 @0xd19c91（TEST AL,AL JNZ @0xd19c47）
    }
    v, ok := c.Get("http_res")                  // itab fun[12]@+0x78：MOV RDX,[RSP+0x28] @0xd19c49 → MOV RDX,[RDX+0x78] @0xd19c4e；
                                           // LEA RBX,[0x…key] @0xd19c57；MOV ECX,0x8 @0xd19c5e；CALL RDX @0xd19c63
    if !ok || v == nil {                   // TEST CL,CL @0xd19c65 JZ @0xd19c67；TEST RAX,RAX @0xd19c69 JZ @0xd19c67
        return ""                          // 零值块 @0xd19c87
    }
    return v.(string)   // LEA RDX,[0xf3a4c0] @0xd19c6e；CMP RAX,RDX @0xd19c75；失配 JNZ @0xd19c78 → panicdottypeE @0xd19ca5（iface 类型 0xf74b20 @0xd19c9e）；RAX=[RBX]=ptr @0xd19c7a，RBX=[RBX+8]=len @0xd19c7d
}
```
- 栈增长再入路径：CMP RSP,[R14+0x10] @entry、JBE @0xd19c24（栈增长分支）→ 存 RAX/RBX → CALL 0x471de0 @0xd19cb5 → 恢复后 JMP entry @0xd19cc4（family 统一骨架）。
- `MOV RDX,[RDX+0x78]` = gin-core.Context itab fun[12]=Get（73 方法表 ART-P06-094 解码，itab 偏移 0x78 逐项吻合）。

## 家族实例化
| 项 | 值 |
|---|---|
| key 常量 | "http_res"：LEA RBX,[0x10f5b27] @0xd19c57，MOV ECX,0x8 @0xd19c5e；ELF .rodata 直读（VA−0xeab000+File off 0xaab000）读 8B 与语义一致 |
| 断言目标 | string 描述符 0xf3a4c0（ELF 直读 size=16/kind=24(String)，ptrToThis→0xf101e0 指针描述符 elem 回指 0xf3a4c0；Ghidra string___String_type）；DWARF 返回类型 string |
| 零值返回 | 缺键(!ok)或 v==nil 共用块 @0xd19c87；ContextIsNil 真块 @0xd19c91；两路均返回 ""（XOR EAX+EAX + XOR EBX,EBX 双字） |
| panic 路径 | 断言失配 → MOV RBX,RDX；LEA RCX,[0xf74b20] @0xd19c9e（interface{}，ELF 直读 size=16/kind=20）；CALL runtime.panicdottypeE @0xd19ca5 |

## 未决项
无。
