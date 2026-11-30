# FUNC-0xd1a760 — `HttpCodeInt`（gin.Context 取值器，intid 统一家族）

## 身份
| 项 | 值 |
|---|---|
| 签名 | func HttpCodeInt(c gin-core.Context) int（DWARF 原型：void app/internal/pkg/intid.HttpCodeInt(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0)） |
| 源位 | intid.go:946（DWARF；模块 MOD-006 = app/internal/pkg/intid） |
| 指令数 | 45（entry 0xd1a760，排他端 0xd1a807，body 167B；排他端=asm 末条指令地址+长度实测） |
| 槽位口径 | function_master.function_size=192 = pclntab 槽位（entry..next entry，含对齐填充 25B），与 body 口径并存；asm 头部标签 body_end(excl)=0xd1a806 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1 |
| 入边 | DB 冻结调用图 3 条全 CALL_DIRECT（chat_service 3）：chat_service.(*service).getCompletionTraceLogData(FUNC-0xe19380) @0xe1aa80/0xe1acc0/0xe1bee7 |
| 出边 | 4 条：CALL 0xd174c0（rel32 直呼 util.ContextIsNil）／CALL RDX（itab fun[12]=Get 间接）／CALL 0x40f940（rel32 直呼 runtime.panicdottypeE）／CALL 0x471de0（rel32 直呼 runtime.morestack_noctxt.abi0） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读一致，E5）
```go
func HttpCodeInt(c gin-core.Context) int {   // intid.go:946（DWARF）；c=iface{itab,data} 经 RAX/RBX 传入
    if util.ContextIsNil(c) {              // CALL app/internal/pkg/util.ContextIsNil @0xd1a780（symtab: 0xd174c0）；TEST AL,AL
        return 200                          // 零值块 @0xd1a7ce（TEST AL,AL JNZ @0xd1a787）
    }
    v, ok := c.Get("http_code")                  // itab fun[12]@+0x78：MOV RDX,[RSP+0x28] @0xd1a789 → MOV RDX,[RDX+0x78] @0xd1a78e；
                                           // LEA RBX,[0x…key] @0xd1a797；MOV ECX,0x9 @0xd1a79e；CALL RDX @0xd1a7a3
    if !ok || v == nil {                   // TEST CL,CL @0xd1a7a5 JZ @0xd1a7a7；TEST RAX,RAX @0xd1a7a9 JZ @0xd1a7a7
        return 200                          // 零值块 @0xd1a7c3
    }
    return v.(int)   // LEA RDX,[0xf3a640] @0xd1a7ae；CMP RAX,RDX @0xd1a7b5；失配 JNZ @0xd1a7b8 → panicdottypeE @0xd1a7e3（iface 类型 0xf74b20 @0xd1a7dc）
}
```
- 栈增长再入路径：CMP RSP,[R14+0x10] @entry、JBE @0xd1a764（栈增长分支）→ 存 RAX/RBX → CALL 0x471de0 @0xd1a7f3 → 恢复后 JMP entry @0xd1a802（family 统一骨架）。
- `MOV RDX,[RDX+0x78]` = gin-core.Context itab fun[12]=Get（73 方法表 ART-P06-094 解码，itab 偏移 0x78 逐项吻合）。

## 家族实例化
| 项 | 值 |
|---|---|
| key 常量 | "http_code"：LEA RBX,[0x10f69e9] @0xd1a797，MOV ECX,0x9 @0xd1a79e；ELF .rodata 直读（VA−0xeab000+File off 0xaab000）读 9B 与语义一致 |
| 断言目标 | int 描述符 0xf3a640（ELF 直读 size=8/kind=2(Int)，ptrToThis→0xf10360 指针描述符 elem 回指 0xf3a640；Ghidra int___Int_type）；DWARF 返回类型 int |
| 零值返回 | 缺键(!ok)或 v==nil 共用块 @0xd1a7c3；ContextIsNil 真块 @0xd1a7ce；两路均返回 200（MOV EAX,0xc8） |
| panic 路径 | 断言失配 → MOV RBX,RDX；LEA RCX,[0xf74b20] @0xd1a7dc（interface{}，ELF 直读 size=16/kind=20）；CALL runtime.panicdottypeE @0xd1a7e3 |

## 特有发现
- 特有偏差：缺键/nil 与 ContextIsNil 两路零值返回 200（MOV EAX,0xc8，HTTP OK 缺省）而非 0

## 未决项
无。
