# FUNC-0xd19b60 — `ModelIntervalCostInt`（gin.Context 取值器，intid 统一家族）

## 身份
| 项 | 值 |
|---|---|
| 签名 | func ModelIntervalCostInt(c gin-core.Context) int（DWARF 原型：void app/internal/pkg/intid.ModelIntervalCostInt(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0)） |
| 源位 | intid.go:634（DWARF；模块 MOD-006 = app/internal/pkg/intid） |
| 指令数 | 47（entry 0xd19b60，排他端 0xd19c05，body 165B；排他端=asm 末条指令地址+长度实测） |
| 槽位口径 | function_master.function_size=192 = pclntab 槽位（entry..next entry，含对齐填充 27B），与 body 口径并存；asm 头部标签 body_end(excl)=0xd19c04 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1 |
| 入边 | DB 冻结调用图 2 条全 CALL_DIRECT（chat_service 1 + middleware 1）：chat_service.(*service).getCompletionTraceLogData(FUNC-0xe19380) @0xe1a800；middleware.getCompletionTraceLogData(FUNC-0xe592a0) @0xe5a500 |
| 出边 | 4 条：CALL 0xd174c0（rel32 直呼 util.ContextIsNil）／CALL RDX（itab fun[12]=Get 间接）／CALL 0x40f940（rel32 直呼 runtime.panicdottypeE）／CALL 0x471de0（rel32 直呼 runtime.morestack_noctxt.abi0） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读一致，E5）
```go
func ModelIntervalCostInt(c gin-core.Context) int {   // intid.go:634（DWARF）；c=iface{itab,data} 经 RAX/RBX 传入
    if util.ContextIsNil(c) {              // CALL app/internal/pkg/util.ContextIsNil @0xd19b80（symtab: 0xd174c0）；TEST AL,AL
        return 0                          // 零值块 @0xd19bcb（TEST AL,AL JNZ @0xd19b87）
    }
    v, ok := c.Get("model_interval_cost")                  // itab fun[12]@+0x78：MOV RDX,[RSP+0x28] @0xd19b89 → MOV RDX,[RDX+0x78] @0xd19b8e；
                                           // LEA RBX,[0x…key] @0xd19b97；MOV ECX,0x13 @0xd19b9e；CALL RDX @0xd19ba3
    if !ok || v == nil {                   // TEST CL,CL @0xd19ba5 JZ @0xd19ba7；TEST RAX,RAX @0xd19ba9 JZ @0xd19ba7
        return 0                          // 零值块 @0xd19bc3
    }
    return int(v.(int64))   // LEA RDX,[0xf3a700] @0xd19bae；CMP RAX,RDX @0xd19bb5；失配 JNZ @0xd19bb8 → panicdottypeE @0xd19be0（iface 类型 0xf74b20 @0xd19bd6）；断言 0xf3a700(int64)；DWARF 返回 int，amd64 上 int64→int 转换零指令
}
```
- 栈增长再入路径：CMP RSP,[R14+0x10] @entry、JBE @0xd19b64（栈增长分支）→ 存 RAX/RBX → CALL 0x471de0 @0xd19bf0 → 恢复后 JMP entry @0xd19c00（family 统一骨架）。
- `MOV RDX,[RDX+0x78]` = gin-core.Context itab fun[12]=Get（73 方法表 ART-P06-094 解码，itab 偏移 0x78 逐项吻合）。

## 家族实例化
| 项 | 值 |
|---|---|
| key 常量 | "model_interval_cost"：LEA RBX,[0x1102765] @0xd19b97，MOV ECX,0x13 @0xd19b9e；ELF .rodata 直读（VA−0xeab000+File off 0xaab000）读 19B 与语义一致 |
| 断言目标 | int64 描述符 0xf3a700（ELF 直读 size=8/kind=6(Int64)，ptrToThis→0xf10460 elem 回指；Ghidra int64___Int64_type）；DWARF 返回类型 int |
| 零值返回 | 缺键(!ok)或 v==nil 共用块 @0xd19bc3；ContextIsNil 真块 @0xd19bcb；两路均返回 0 |
| panic 路径 | 断言失配 → MOV RBX,RDX；LEA RCX,[0xf74b20] @0xd19bd6（interface{}，ELF 直读 size=16/kind=20）；CALL runtime.panicdottypeE @0xd19be0 |

## 未决项
无。
