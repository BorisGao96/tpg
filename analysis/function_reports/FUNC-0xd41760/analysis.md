# FUNC-0xd41760 — `app/internal/web/repository/api_repo/pot_api_repo.getDomain`（pot 私有域解析助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getDomain(c gin-core.Context, scene string) string`（DWARF 原型：void ...getDomain(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string scene, string ~r0)；包内小写未导出助手） |
| 源位 | /go/src/app/internal/web/repository/api_repo/pot_api_repo/repo_result.go:22（DWARF decl 与伪代码头 Golang source 行一致，无双口径分歧） |
| 指令数 | 75（entry 0xd41760，排他端 0xd418d1，body 369B=0x171；asm 头部标签 body_end(excl)=0xd418d0 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=384（=0x180，pclntab 槽位口径 entry..next entry 0xd418e0，含对齐填充 15B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条全 DETERMINED（1 个调用方，包内）：(*repo).GetResult @0xd41ad3（0xd41a00）；包外零入边（小写未导出） |
| 出边 | 直呼 8 条：intid.IsPrivateBool(0xd1a0a0) @0xd417a0 / duffzero 入口 0x4742f8（512B）@0xd417ca / config.GetCnf(0xd17160) @0xd417d3 / duffcopy 入口 0x474580（512B）@0xd417ed、@0xd41810 / runtime.mapaccess2_faststr(0x417a80) @0xd41840 / runtime.mapaccess1_faststr(0x4176c0) @0xd4188a / runtime.morestack_noctxt.abi0(0x471de0) @0xd418b3；间接 1 条：CALL RDX @0xd41873（go-lego pkg env 包级接口变量 active，方法 itab+0x28，变量实体在 bss 静态不可读）。全部直呼目标经 symtab 解析 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:22
func getDomain(c Context, scene string) string {
    if !intid.IsPrivateBool(c) {                  // 0xd417a0 CALL intid.IsPrivateBool；0xd417a5 TEST AL,AL；0xd417a7 JZ 返回空串
        return ""                                 // 0xd41849 XOR EAX,EAX；0xd4184b XOR EBX,EBX（string 零值）
    }
    cfg, err := config.GetCnf()                   // 0xd417ad LEA RDI,[RSP+0x408] 清零本帧 512B 副本槽 → 0xd417ca CALL duffzero(0x4742f8)
                                                  // 0xd417d3 CALL config.GetCnf（512B ConfigExtCnfFile 结果写回调用帧结果区 [RSP..+0x200)）
                                                  // 0xd417ed duffcopy 512B：结果区 → [RSP+0x408]；0xd41810 duffcopy 512B：→ 工作副本 [RSP+0x208]
    if err != nil {                               // 0xd41819 TEST RAX,RAX（err.tab）；0xd4181c JNZ 返回空串
        return ""
    }
    dep, ok := cfg.<field@264>[scene]             // 0xd4181e MOV RBX,[RSP+0x310]（副本内偏移 0x310−0x208=0x108=264 的 map 指针字段）
                                                  // 0xd41826 LEA RAX,[0xf8c5c0]（map[string]map[string]string 类型描述符，E5 直读 key=string/elem=map[string]string）
                                                  // key=scene{[RSP+0x628]/[RSP+0x630]（0xd41795/0xd4178d 入参溢出）}；0xd41840 CALL mapaccess2_faststr
    if !ok {                                      // 0xd41845 TEST BL,BL；0xd41847 JNZ 命中继续；未命中落 0xd41849 返回空串
        return ""
    }
    env := env.Active()                           // 0xd41861/0xd41868 读包级接口变量 active{tab=0x2263160,data=0x2263168}；0xd4186f MOV RDX,[RDX+0x28]；0xd41873 CALL RDX（间接）
    return dep[env]                               // 0xd4187b LEA RAX,[0xf8c260]（map[string]string，E5）；0xd4188a CALL mapaccess1_faststr（缺键得零值）
                                                  // 0xd4188f MOV RBX,[RAX+8]；0xd41893 MOV RAX,[RAX]（返回 *string 解引用）
}
```
- 返回值语义：仅私有环境（intid.IsPrivateBool 为真）时，查 ext 配置（config.GetCnf 每次读盘解析的 ConfigExtCnfFile）偏移 264（0x108）的 `map[string]map[string]string` 字段（DWARF 局部名 `dependency`），以 `scene` 为外键、`env.Active()` 运行时环境名为内键取域名；私有判断为假、GetCnf 出错、外键未命中三者均返回空串；内键未命中经 mapaccess1 得零值亦为空串。
- 入参 `scene` 于入口 0xd4178d/0xd41795 溢出至 [RSP+0x628]/[RSP+0x630]（调用方帧参数区），mapaccess2 直读溢出槽（0xd4182d/0xd41835）。
- 无错误对象产生、无日志；`c` 参数仅流入 IsPrivateBool，函数本体不用其字段。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 私有环境门卫 | 0xd417a0 CALL 0xd1a0a0（symtab intid.IsPrivateBool）；0xd417a5 `TEST AL,AL`；0xd417a7 `JZ 0xd41849` |
| 512B 副本槽清零 | 0xd417ad `LEA RDI,[RSP+0x408]` → 0xd417ca CALL 0x4742f8（duffzero 入口，B19 实测 512B） |
| GetCnf 调用 | 0xd417d3 CALL 0xd17160 |
| 两段 duffcopy 512B | 0xd417ed（结果区→0x408）；0xd41810（0x408→0x208 工作副本） |
| err 分支 | 0xd41819 `TEST RAX,RAX`；0xd4181c `JNZ 0xd41849`（与 getTimeout 相反：出错返空串） |
| dependency map 字段读（偏移 264） | 0xd4181e `MOV RBX,[RSP+0x310]`（0x310−0x208=0x108=264） |
| mapaccess2 + 双层 map 类型 | 0xd41826 `LEA RAX,[0xf8c5c0]`（E5：size=8 kind=53&0x1f=21 Map，key=string rtype 0xf3a4c0/elem=map[string]string rtype 0xf8c260）；0xd41840 CALL 0x417a80 |
| ok 分支 | 0xd41845 `TEST BL,BL`；0xd41847 `JNZ 0xd41856` |
| env.Active 间接调用 | 0xd41861/0xd41868 `MOV RDX/RAX,[0x2263160/0x2263168]`；0xd4186f `MOV RDX,[RDX+0x28]`；0xd41873 `CALL RDX` |
| mapaccess1 + 返回解引用 | 0xd4187b `LEA RAX,[0xf8c260]`；0xd4188a CALL 0x4176c0；0xd4188f/0xd41893 取 {ptr,len} |
| 栈扩容检查 | 0xd41760-0xd4176c 前导（LEA R12/CMP/JBE 0xd4189f）；0xd4189f-0xd418cc 慢路径（CALL 0x471de0 + JMP 回入口） |

## 并发面（Go 专项）
- 无。函数内无锁/原子/sync 调用、无 goroutine/channel/defer/panic 构造（75 指令逐查，仅 morestack 与 mapaccess）。所读配置 map 为本次调用 GetCnf 新分配副本，无跨调用共享状态；间接调用 env.Active 为包级环境查询（Ghidra 归 pkg env.active），本函数未持其内部锁面。

## 未决问题
1. ConfigExtCnfFile 偏移 264（0x108）的 map[string]map[string]string 字段名（DWARF 局部名 `dependency`；字段位布局归 B14 MOD-001 报告，本报告按偏移引用不重复登记）。
2. env 包级接口变量 active（bss 0x2263160/0x2263168，静态不可读）的 itab+0x28 方法名依 Ghidra `pkg_env_active` 命名推断，运行时身份待 B 阶段 dyn 验证或不验（静态以坐标+形状记录）。

## 证据分级
E1 symtab/段表（调用目标名）；E2 asm/伪代码逐坐标；E3 DB 调用边（1 条 DETERMINED）；E5 ELF 数据直读（0xf8c5c0/0xf8c260 map 类型描述符 key/elem 结构验证）。§12 凭据自查：本函数导出件无线索命中（无 ak_/sk_/token/secret 形体、无 ≥24 高熵串；0x2263160 bss 变量静态不可读不计）。
