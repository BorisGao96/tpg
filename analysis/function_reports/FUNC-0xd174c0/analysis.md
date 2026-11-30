# FUNC-0xd174c0 — `app/internal/pkg/util.ContextIsNil`（gin-core.Context 两级 nil 判定，B15 intid 88 族外部依赖）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func ContextIsNil(ctx v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context) bool`（DWARF 原型：void app/internal/pkg/util.ContextIsNil(...gin-core.Context ctx, bool ~r0)；Golang stacktrace: func app/internal/pkg/util.ContextIsNil(struct? {8, 8}) ???；Golang info @0x21c3418 "Flags: []"） |
| 源位 | /go/src/app/internal/pkg/util/common.go:10（DWARF） |
| 指令数 | 93（entry 0xd174c0，排他端 0xd175ec，body 300B=0x12C；asm 头部标签 body_end(excl)=0xd175eb 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=320（=0x140，pclntab 槽位口径 entry..next entry 0xd17600，含对齐填充 20B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 **174 条全 DETERMINED**（133 个去重调用方，8 个包）：**app/internal/pkg/intid 88（88 方，与 B15 intid 族 88 函数计数一致）**、chat_service 59（23 方）、middleware 16（11 方）、adm_manage_api_repo 4、chat_handler 3、so_model_repo 2、pkg/log 1（FUNC-0xd1b960 @0xd1b9c0）、images_service/entity 1；样例：intid FUNC-0xd17720 @0xd17740、chat_service FUNC-0xdf5d00 @0xdf5e4e、middleware FUNC-0xe8f760 @0xe90720 |
| 出边 | 直呼 3 条全 symtab 解析：reflect.Value.Elem（0x4a8920 @0xd17552）/ reflect.Value.FieldByName（0x4a9120 @0xd17580）/ runtime.morestack_noctxt.abi0（0x471de0 @0xd175d8）；间接 0 条。reflect 两调用为真函数调用（非内联） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读+上游 go1.21.5 reflect 源码对照四方一致，E5）
```go
// common.go:10
func ContextIsNil(ctx gin_core.Context) bool {       // ctx=iface{itab,data} 经 RAX/RBX 传入，spill @+0x48/+0x50
    if ctx == nil {                                  // 0xd174e0 TEST RAX,RAX（仅查 itab==nil，与 data 无关）
        return true                                  // 0xd175c3 MOV EAX,1；RET —— 接口级 nil → true
    }
    rv := reflect.ValueOf(ctx)                       // 0xd174eb t=itab._type（[RAX+8]）；unpackEface 内联：
                                                     //   0xd174f2 t==nil → 零值 Value（0xd17536 R10/RDX/R11 清零）
                                                     //   0xd17508 Kind_=[t+0x17]；0xd1751c/0xd17522 KindDirectIface(0x20) 测试
                                                     //   非直接接口类型（IfaceIndir）→ flag|=flagIndir(0x80)（BTS/CMOVZ 0xd17517-0xd17526）
    if rv.Kind() == reflect.Ptr {                    // 0xd17546 CMP kind&0x1f,0x16
        rv = rv.Elem()                               // 0xd17552 CALL reflect.Value.Elem；nil 指针数据 → 上游 Elem 返回零值 Value
    }
    if rv.Kind() != reflect.Struct {                 // 0xd17565 CMP kind&0x1f,0x19
        return false                                 // 0xd175bb/0xd175b3 XOR EAX,EAX —— 非 Struct → false
    }
    f := rv.FieldByName("ctx")                       // 0xd17571 LEA RDI,[0x10e9ab7]+MOV ESI,3（"ctx" 3B ELF 直读）；0xd17580 CALL reflect.Value.FieldByName
    if f.Kind() != reflect.Ptr {                     // 0xd17588/0xd1758c CMP f.flag&0x1f,0x16
        return false                                 // 0xd175b3 —— 字段缺失（FieldByName 零值）或非指针 → false
    }
    return f.IsNil()                                 // 内联（0xd17592-0xd175ad）：
                                                     //   BT flag,9（flagMethod=1<<9，go1.21.5）→ true 则 false（0xd17598）
                                                     //   BT flag,7（flagIndir=1<<7）→ 置位则 ptr=*ptr（0xd175a2）
                                                     //   TEST ptr,ptr; SETZ（0xd175a5-0xd175ab）→ 返回指针字==nil（bool 在 AL/EAX）
}
```
- **两级 nil 语义**（Go 专项 interface 分析）：(1) 接口级 nil（itab==0，data 任意）→ `true`；(2) 类型化 nil（动态类型为指针的 nil 值，itab≠0/data==0）→ 走 reflect 链，Elem 对 nil 指针返回零值 Value（上游 go1.21.5 `Value.Elem`：`if ptr == nil { return Value{} }`），Kind=Invalid≠Struct → `false`。即**只有接口本身未初始化才报 nil；拿到具体类型实例后查其 `ctx` 指针字段**。
- `FieldByName("ctx")` 对无该字段的具体类型返回零值 Value（Kind=Invalid≠Pointer）→ false——判定成功要求动态类型是含名为 `ctx` 的指针字段的结构体（go-lego gin-core.Context 的实现类型，fork 结构布局属第三方分析范围）。
- 内联 IsNil 与上游 go1.21.5 `reflect.Value.IsNil` 逐行吻合（flagMethod 提前 false → flagIndir 解引用 → ptr==nil）；unpackEface/Elem 与上游源码亦逐行吻合（E4，目标二进制 Go 1.21.5，本地仓库 Go 工具链为 1.24.9，故上游对照以 go1.21.5 tag 源码为准，非本地 GOROOT）。
- Kind 偏移 0x17 与 Go 1.21 abi.Type 布局（Size0/PtrBytes8/Hash16/TFlag20/Align21/FieldAlign22/Kind_23）一致，与 P01 Go 1.21.5 结论互证（Go 1.22+ 引入 ExtraStar 会移到 0x18）。
- 0xd174e9 为不可达冗余 `JZ`（与 0xd174e3 同条件、0xd174eb 加载前未再改标志），推断为编译器布局残留；0xd174fe-0xd17506 对 t 的第二次 nil 测试同理。
- 无 goroutine/channel/defer/panic；93 条指令逐查无 gopanic/goexit/chan 调用点。

## 与 B15 契约的交叉验证（E5）
- B15 intid 族记录的契约：**「返回 AL=bool，真→零值返回」**。本函数直接验证：真路径 `MOV EAX,1`（0xd175c3）、假路径 `SETZ CL; MOV EAX,ECX`（0xd175a8/0xd175ab）——bool 恒在 AL/EAX ✓。
- 调用方侧模式（B15 报告样例）：`CALL 0xd174c0; TEST AL,AL; JNZ 零值块`（如 FUNC-0xd19920 SensitiveInputCostInt @0xd19940/@0xd19947、FUNC-0xd17ae0 ExternalAppString @0xd17b00/@0xd17b51）与"真→零值返回"一致 ✓。
- 入边分布中 intid 包恰好 88 条（88 个去重调用方），与 B15 批次记录的 intid 88 族函数数一致 ✓。
- 结论：**B15 契约记录与本体语义完全一致，交叉验证通过**；且 B15 各调用方在真分支只做了"返回零值"这一安全行为，语义依赖面已封闭。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 接口级 nil → true | 0xd174e0 `TEST RAX,RAX`；0xd174e3 `JZ 0xd175c3`；0xd175c3 `MOV EAX,0x1` |
| t=itab._type 与零值 Value 分支 | 0xd174eb `MOV RAX,[RAX+8]`；0xd174f2 `JZ 0xd17536`（清零路径 0xd17536-0xd1753b） |
| unpackEface flagIndir 内联 | 0xd17508 `MOVZX R8D,byte[RDX+0x17]`；0xd17522 `TEST R9B,0x20`；0xd17526 `CMOVZ R10,R8`（BTS 0x80） |
| Ptr→Elem / 非 Struct→false | 0xd17546 `CMP R10,0x16`；0xd17552 CALL 0x4a8920；0xd17565 `CMP R8,0x19` |
| FieldByName("ctx") | 0xd17571 `LEA RDI,[0x10e9ab7]`；0xd17578 `MOV ESI,3`；0xd17580 CALL 0x4a9120 |
| 内联 IsNil | 0xd17592 `BT EDX,0x9`；0xd1759c `BT EDX,0x7`；0xd175a2 `MOV RBX,[RBX]`；0xd175a8 `SETZ CL` |

## 并发面（Go 专项）
- 非候选：纯函数，无共享可变状态读写（reflect 消费的类型元数据为只读 rodata）；无锁需求、无 goroutine/channel/defer/panic。不列 P10。

## 未决问题
1. 动态类型含 `ctx` 指针字段的具体实现类型（go-lego gin-core fork 的 Context 结构布局）未分析——属第三方 fork 专项（P03/P07 范畴）；不影响本函数语义结论。
2. typed-nil → false 的行为是否被 88+ 调用方正确预期（调用方按契约仅在 true 时短路，false 时继续走 Get 反射链），逐调用方核验不在本批范围。

## 证据分级
E1 DWARF 签名/symtab 调用目标；E2 asm/伪代码逐坐标；E3 DB 调用边（174 全 DETERMINED）；E4 上游 go1.21.5 reflect/value.go（IsNil/Elem/unpackEface 逐行特征匹配）+ abi.Type 布局；E5 ELF 数据直读（"ctx" 串）+ B15 双向契约互证。
