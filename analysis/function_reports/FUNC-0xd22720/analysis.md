# FUNC-0xd22720 — `app/internal/web/repository/api_repo/adm_manage_api_repo.ContextModelConfig`（上下文 model_config 取值助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func ContextModelConfig(c gin_core.Context) *adm_manage_api_entity.ModelConfigResponse`（DWARF 原型：void ...ContextModelConfig(...gin-core.Context c, *...ModelConfigResponse ~r0)；Golang stacktrace: func ...(struct? {8, 8}) ???） |
| 源位 | /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:382（DWARF decl 与伪代码头 Golang source 行一致，无双口径分歧） |
| 指令数 | 48（entry 0xd22720，排他端 0xd227b7，body 151B=0x97；asm 头部标签 body_end(excl)=0xd227b6 实为含端值（导出器 getMaxAddress），排他端=标签+1） |
| 槽位口径 | function_master.function_size=160（=0xA0，pclntab 槽位口径 entry..next entry 0xd227c0，含对齐填充 9B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED：本包 GetModelConfig @0xd22887（包外无入边） |
| 出边 | 直呼 2 条：util.ContextIsNil(0xd174c0) @0xd22738 / morestack_noctxt.abi0(0x471de0) @0xd227a3；间接 1 条：CALL RDX @0xd22760（Context itab fun[12]=itab+0x78，经 go:itab.*gin-core.context,gin-core.Context @0x1b13918 解析 = (*context).Get @0xd0bc80，与 FUNC-0xd1e680 同一方法槽） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:382
func ContextModelConfig(c gin_core.Context) *adm_manage_api_entity.ModelConfigResponse {
    if util.ContextIsNil(c) { return nil }         // 0xd22738 CALL 0xd174c0；0xd22740 TEST AL；0xd22742 JNZ 0xd22791
    v, ok := c.Get("model_config")                 // 0xd22749 MOV RDX,[RDX+0x78]（fun[12]）；0xd22752 LEA RBX,[0x10fa341]；0xd22759 MOV ECX,0xc
                                                   // ELF 直读 0x10fa341 12B = "model_config"（E5）；0xd22760 CALL RDX
    if !ok || v.tab == nil { return nil }          // 0xd22762 TEST CL,CL；0xd22766 TEST RAX,RAX
    if t, _ := v.(*ModelConfigResponse); t {       // 0xd2276b LEA RCX,[0xf164a0]；0xd22772 CMP RAX,RCX；0xd22775 JNZ 0xd22781
        return v.data                              // 0xd22777 MOV RAX,RBX
    }
    return nil
}
```
- 与 FUNC-0xd1e680（ContextKeyInfo）逐指令同构（单组内事实：同 48 指令、同 itab 槽 fun[12]、同一 ContextIsNil 入口 0xd174c0），差异仅键串与断言类型：键 "model_config"（12B @0x10fa341，E5 直读），断言 `*adm_manage_api_entity.ModelConfigResponse`（E5：0xf164a0 rtype 直读 name="*adm_manage_api_entity.ModelConfigResponse"）。写入方为 GetModelConfig 成功路径 c.Set("model_config", rsp)（见 FUNC-0xd227c0）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| ContextIsNil | 0xd22738 CALL 0xd174c0；0xd22740 `TEST AL,AL` |
| itab 方法槽 | 0xd22749 `MOV RDX,[RDX+0x78]`（fun[12]） |
| 键串（E5 直读） | 0xd22752 `LEA RBX,[0x10fa341]`；0xd22759 `MOV ECX,0xc`；ELF off=0xCFA341 12B="model_config" |
| 间接调用 | 0xd22760 `CALL RDX`（=(*context).Get @0xd0bc80，E1/E5） |
| 类型断言 | 0xd2276b `LEA RCX,[0xf164a0]`；0xd22772 `CMP RAX,RCX`；0xd22777 `MOV RAX,RBX` |

## 并发面（Go 专项）
- 同 FUNC-0xd1e680：本函数无锁/sync/goroutine/channel/defer/panic；间接依赖 gin.(*Context).Get 的 RWMutex 读锁（lock xadd @0xb93bd3，E2）。写入方 GetModelConfig 的 c.Set 走同一锁路径（属该函数并发面记录）。

## 未决问题
1. ModelConfigResponse/ModelConfigData 结构明细归 FUNC-0xd227c0 分析；本函数只做透传断言。

## 证据分级
E1 symtab；E2 asm/伪代码逐坐标；E3 DB 调用边（1 DETERMINED）；E5 ELF 数据直读（键串 0x10fa341、类型描述符 0xf164a0、itab fun 表）。
