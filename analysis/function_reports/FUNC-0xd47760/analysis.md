# FUNC-0xd47760 — `app/internal/web/repository/api_repo/sensitive_word_repo.getUniSensitiveDomain`（通用敏感词域名解析·内网分支）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getUniSensitiveDomain(c gin_core.Context, scene string) string`（DWARF 原型：void ...(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string scene, string ~r0)；Golang stacktrace: func ...(struct? {8, 8}, struct? {8, 8}) ???。包内小写未导出） |
| 源位 | /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:179（导出日志 Golang source 行与组表一致；DWARF per_function_map 无本函数 decl 条目） |
| 指令数 | 75（entry 0xd47760，排他端 0xd478d1，body 369B=0x171；asm 头部标签 body_end(excl)=0xd478d0 为含端值（P06-CAL 定性），排他端=标签+1，与组表 end_excl 一致） |
| 槽位口径 | function_master.function_size=384（=0x180，pclntab 槽位口径 entry..next entry 0xd478e0，含对齐填充 15B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 4 条全 DETERMINED（4 个去重调用方，全在本包 sensitive_word_repo）：(*repo).Check @0xd480a6、(*repo).UniSensitive @0xd49f3a、(*repo).UniSensitiveImage @0xd4b1e8、(*repo).InterventionAnswer @0xd4c045（包外无入边——小写未导出） |
| 出边 | 直呼 7 条：intid.IsPrivateBool(0xd1a0a0) @0xd477a0 / duffzero 入口 0x4742f8（512B）@0xd477ca / config.GetCnf(0xd17160) @0xd477d3 / duffcopy 入口 0x474580（512B）@0xd477ed、@0xd47810 / runtime.mapaccess2_faststr(0x417a80) @0xd47840 / runtime.mapaccess1_faststr(0x4176c0) @0xd4788a / runtime.morestack_noctxt.abi0(0x471de0) @0xd478b3；**间接 1 条**：0xd47873 `CALL RDX`——全局变量 `v.src.corp.qihoo.net/soweb/go-lego/pkg/env.active`（nm B 符号 @0x2263160）加载双字 [0x2263160]/[0x2263168]（接口/函数值），经 [RCX+0x28] 槽位调用（Ghidra 记 `env_active.tab[1]._type(...data)`）；env 包方法槽语义归 go-lego 包批次，此处只登记调用机制。另有内部 JMP @0xd478cc→入口（morestack 回环） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:179
func getUniSensitiveDomain(c gin_core.Context, scene string) string {
    if !intid.IsPrivateBool(c) {                   // 0xd477a0 CALL intid.IsPrivateBool(0xd1a0a0)（c{RAX=tab,RBX=data}）；0xd477a5 TEST AL；0xd477a7 JZ 0xd47849
        return ""                                  // 0xd47849 XOR EAX,EAX；0xd4784b XOR EBX,EBX：零串返回
    }
    cfg, err := config.GetCnf()                    // 0xd477ad LEA RDI,[RSP+0x408] 清零 512B 副本槽 → 0xd477ca CALL duffzero(0x4742f8)
                                                   // 0xd477d3 CALL config.GetCnf；0xd477d8+0xd477ed duffcopy 512B：结果区 → [RSP+0x408]
                                                   // 0xd477f6+0xd47810 duffcopy 512B：[RSP+0x408] → [RSP+0x208]（与上文同构，第二副本）
    if err != nil {                                // 0xd47819 TEST RAX,RAX；0xd4781c JNZ 0xd47849（出错同样空串）
        return ""
    }
    dep := cfg.<field@264>                         // 0xd4781e MOV RBX,[RSP+0x310]（副本 0x208 基址+0x108=264 的 map 指针字段，DW 名 dependency）
                                                   // 0xd47826 LEA RAX,[0xf8c5c0]（map[string]map[string]string 类型描述符，E5 直读）
    val, ok := dep[scene]                          // key=scene{0xd4777d/0xd47785 溢出至 [RSP+0x628]/[RSP+0x630]，0xd4782d/0xd47835 读回}
                                                   // 0xd47840 CALL mapaccess2_faststr；0xd47845 TEST BL；0xd47847 JNZ 0xd47856，未命中→空串
    env := env.active()                            // 0xd47856 MOV RCX,[RAX]（内层 map 指针→[RSP+0x200]）
                                                   // 0xd47861/0xd47868 读全局 0x2263160/0x2263168 双字；0xd4786f MOV RDX,[RDX+0x28]；0xd47873 CALL RDX（间接，env.active）
    return val[env]                                // 0xd47875/0xd47878 {RAX→RCX, RBX→RDI} 作 key；0xd4787b LEA RAX,[0xf8c260]（map[string]string，E5）
                                                   // 0xd47882 RBX=内层 map；0xd4788a CALL mapaccess1_faststr；0xd4788f/0xd47893 取 {ptr,len} 返回
}
```
- 返回值语义：仅内网（IsPrivateBool(c)=true）且 GetCnf 成功且 `dependency[scene]`（map[string]map[string]string，副本偏移 264=0x108）命中时，返回该 map 以 `env.active()` 返回值（环境名）为键的条目；其余路径一律返回空串。未命中内层键时 mapaccess1 返回零值串（空串），无显式缺省。
- 类型描述符 E5：0xf8c5c0 size=8 kind=0x35 name=map[string]map[string]string（key=*string elem=*map[string]string）；0xf8c260 name=map[string]string。
- 入参溢出：c.tab→[RSP+0x618]、c.data→[RSP+0x620]、scene.ptr→[RSP+0x628]、scene.len→[RSP+0x630]（0xd4777d-0xd47795，IsPrivateBool 直用寄存器，dependency 查询读回溢出槽）。
- 帧大小 0x608；0xd477b5-0xd477be NOP 对齐；RBP 栈对象指针惯例同前。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| IsPrivateBool 门控 | 0xd477a0 CALL 0xd1a0a0；0xd477a5 `TEST AL,AL`；0xd477a7 `JZ 0xd47849` |
| 512B 副本槽清零 | 0xd477ad `LEA RDI,[RSP+0x408]` → 0xd477ca CALL 0x4742f8（实测 512B，E5） |
| GetCnf + 两段 duffcopy 512B | 0xd477d3；0xd477d8+0xd477ed；0xd477f6+0xd47810 |
| err 分支 | 0xd47819 `TEST RAX,RAX`；0xd4781c `JNZ 0xd47849` |
| dependency 字段读（偏移 264） | 0xd4781e `MOV RBX,[RSP+0x310]`（0x310−0x208=0x108=264）；0xd47826 `LEA RAX,[0xf8c5c0]` |
| dependency[scene] | 0xd47840 CALL 0x417a80；0xd47845 `TEST BL,BL`；0xd47847 `JNZ 0xd47856` |
| env.active 间接调用 | 0xd47861 `MOV RDX,[0x2263160]`；0xd47868 `MOV RAX,[0x2263168]`；0xd4786f `MOV RDX,[RDX+0x28]`；0xd47873 `CALL RDX`（全局符号 env.active@0x2263160，nm B，E1+E2） |
| 内层 map[env] | 0xd4787b `LEA RAX,[0xf8c260]`；0xd4788a CALL 0x4176c0；0xd4788f/0xd47893 返回值装配 |
| 空串返回 | 0xd47849 `XOR EAX,EAX`；0xd4784b `XOR EBX,EBX` |
| 栈扩容检查 | 0xd47760-0xd4776c 前导；0xd478b3 CALL 0x471de0 + 0xd478cc JMP 回入口 |

## 并发面（Go 专项）
- 无显式并发构造（75 指令逐查：无锁/原子/sync、goroutine/channel/defer/panic）。两级 map 均为本次 GetCnf 调用新分配副本，无跨调用共享；env.active 全局变量读取无锁，其自身并发安全归 go-lego 包分析。

## 未决问题
1. ConfigExtCnfFile 偏移 264 的 map[string]map[string]string 字段名 `dependency` 来自 DWARF 未解析局部名，字段级布局归 MOD-001。
2. env.active 的具体接口/函数值结构与 [itab+0x28] 槽位对应的方法名（Ghidra 记 tab[1]）归 go-lego 包批次；本函数只登记调用机制与全局符号坐标。
3. intid.IsPrivateBool 的判定语义归 intid 包批次（MOD 侧），本函数只登记调用关系。

## 证据分级
E1 symtab/段表（调用目标名、env.active B 符号）；E2 asm/伪代码逐坐标；E3 DB 调用边（4 全 DETERMINED）；E5 ELF 数据直读（两级 map 类型描述符 0xf8c5c0/0xf8c260、间接调用目标双字）。
