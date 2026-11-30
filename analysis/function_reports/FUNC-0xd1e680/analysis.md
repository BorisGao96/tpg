# FUNC-0xd1e680 — `app/internal/web/repository/api_repo/adm_manage_api_repo.ContextKeyInfo`（上下文 key_info 取值助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func ContextKeyInfo(c gin_core.Context) *adm_manage_api_entity.KeyInfoResponse`（DWARF 原型：void ...ContextKeyInfo(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, *...KeyInfoResponse ~r0)；Golang stacktrace: func ...(struct? {8, 8}) ???） |
| 源位 | /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:126（DWARF decl 与伪代码头 Golang source 行一致，无双口径分歧） |
| 指令数 | 48（entry 0xd1e680，排他端 0xd1e717，body 151B=0x97；asm 头部标签 body_end(excl)=0xd1e716 实为含端值（导出器 getMaxAddress），排他端=标签+1） |
| 槽位口径 | function_master.function_size=160（=0xA0，pclntab 槽位口径 entry..next entry 0xd1e720，含对齐填充 9B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 2 条全 DETERMINED（2 个去重调用方，2 包）：本包 GetKeyInfo @0xd1e7e7；app/internal/web/service/chat_service FUNC-0xdf5440 @0xdf5471（包外 1 条，ContextKeyInfo 大写导出） |
| 出边 | 直呼 2 条：util.ContextIsNil(0xd174c0) @0xd1e698 / runtime.morestack_noctxt.abi0(0x471de0) @0xd1e703；间接 1 条：CALL RDX @0xd1e6c0（gin_core.Context itab fun[12]（itab+0x78），经 ELF itab 0x1b13918 解析 = v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*context).Get @0xd0bc80，其内部直转 gin.(*Context).Get @0xb93ba0） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:126
func ContextKeyInfo(c gin_core.Context) *adm_manage_api_entity.KeyInfoResponse {
    if util.ContextIsNil(c) {                      // 0xd1e693/0xd1e698 CALL 0xd174c0（RAX=tab,RBX=data 传入）；0xd1e6a0 TEST AL
        return nil                                 // 0xd1e6a2 JNZ 0xd1e6f1 → 0xd1e6f1 XOR EAX,EAX; RET
    }
    v, ok := c.Get("key_info")                     // 0xd1e6a4 RDX=c.tab；0xd1e6a9 MOV RDX,[RDX+0x78]（itab fun[12]）
                                                   // 0xd1e6b2 LEA RBX,[0x10f5b1f]；0xd1e6b9 MOV ECX,0x8（key 串 8B）
                                                   // ELF 直读 0x10f5b1f 8B = "key_info"（E5）
                                                   // 0xd1e6c0 CALL RDX → (RAX=v.tab, RBX=v.data, CL=ok)
    if !ok || v.tab == nil {                       // 0xd1e6c2 TEST CL,CL JZ；0xd1e6c6 TEST RAX,RAX JZ → nil
        return nil
    }
    if t, _ := v.(*KeyInfoResponse); t {           // 0xd1e6cb LEA RCX,[0xf163a0]；0xd1e6d2 CMP RAX,RCX
        return v.data                              // 0xd1e6d5 JNZ 0xd1e6e1→nil；0xd1e6d7 MOV RAX,RBX（返回 data 字）
    }
    return nil
}
```
- 类型断言目标 `*adm_manage_api_entity.KeyInfoResponse`（E5：0xf163a0 rtype 直读 size=8 Kind=0x36 name="*adm_manage_api_entity.KeyInfoResponse"）。
- itab fun[12] 名由 ELF go:itab.*gin-core.context,gin-core.Context @0x1b13918 fun[12]=0xd0bc80 symtab 解析（E5），键串 "key_info" 与 GetKeyInfo 成功路径的 c.Set("key_info", …) 键一致（见 FUNC-0xd1e720 分析）。
- 返回值三点式 nil：Context nil / 键不存在 / 断言类型不符（48 指令逐查，无 panic——断言用 eface tab 比较实现而非 runtime.assertI2I）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| ContextIsNil 判空 | 0xd1e698 CALL 0xd174c0；0xd1e6a0 `TEST AL,AL`；0xd1e6a2 `JNZ 0xd1e6f1` |
| itab 方法槽 | 0xd1e6a9 `MOV RDX,[RDX+0x78]`（fun[12]） |
| 键串（E5 直读） | 0xd1e6b2 `LEA RBX,[0x10f5b1f]`；0xd1e6b9 `MOV ECX,0x8`；ELF off=0xCF5B1F 8B="key_info" |
| 间接调用 | 0xd1e6c0 `CALL RDX`（目标经 0x1b13918 fun[12]=0xd0bc80=(*context).Get symtab 解析，E1/E5） |
| 类型断言 | 0xd1e6cb `LEA RCX,[0xf163a0]`；0xd1e6d2 `CMP RAX,RCX`；0xd1e6d7 `MOV RAX,RBX` |
| itab 锚 | go:itab.*gin-core.context,gin-core.Context @0x1b13918（nm 解析，inter 0x10bd740） |

## 并发面（Go 专项）
- 间接依赖被调方的锁：(*context).Get 直转 gin.(*Context).Get（0xb93ba0），其入口 `lock xadd [RAX+0xa8]` + sync.runtime_SemacquireRWMutexR（0xb93bfe）为 gin.Context 内置 RWMutex 读锁路径（E2 实测）；本函数自身无锁/sync/goroutine/channel/defer/panic 构造。ContextIsNil 与 Get 之间 c 仍由调用方持有，本函数不构成额外窗口。

## 未决问题
1. chat_service FUNC-0xdf5440 以何种 Context 实参调用本函数（属 chat_service 分析范围）。
2. KeyInfoResponse 语义结构见 FUNC-0xd1e720 分析（本函数只做透传断言）。

## 证据分级
E1 symtab（itab fun[12] 目标名）；E2 asm/伪代码逐坐标；E3 DB 调用边（2 全 DETERMINED）；E5 ELF 数据直读（键串 0x10f5b1f、类型描述符 0xf163a0、itab 0x1b13918 fun 表读取）。
