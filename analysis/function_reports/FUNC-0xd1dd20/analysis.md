# FUNC-0xd1dd20 — `app/internal/web/repository/api_repo/adm_manage_api_repo.getTimeout`（场景超时查询助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getTimeout(scene string) time.Duration`（DWARF 原型：void ...getTimeout(string scene, time.Duration ~r0)；Golang stacktrace: func ...(struct? {8, 8}) ???；Golang info @0x21c5fa8 "Flags: []"。包内小写未导出助手） |
| 源位 | /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:66（DWARF decl 与伪代码头 Golang source 行一致，无双口径分歧） |
| 指令数 | 52（entry 0xd1dd20，排他端 0xd1de29，body 265B=0x109；asm 头部标签 body_end(excl)=0xd1de28 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=288（=0x120，pclntab 槽位口径 entry..next entry 0xd1de40，含对齐填充 23B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 7 条全 DETERMINED（7 个去重调用方，1 个包 = 本包 adm_manage_api_repo）：GetKeyInfo @0xd1eafa、PreReportUse @0xd1fad0、ReportUse @0xd20680、GetPromptTemplate @0xd2108c、GetModelConfig @0xd22b5a、GetModelRoute @0xd23f5a、ReportAgentBehavior @0xd24f81（包外无入边——小写未导出） |
| 出边 | 直呼 6 条：duffzero 入口 0x4742f8（512B）@0xd1dd6a / config.GetCnf(0xd17160) @0xd1dd73 / duffcopy 入口 0x474580（512B）@0xd1dd8d、@0xd1ddb0 / runtime.mapaccess2_faststr(0x417a80) @0xd1dde4 / runtime.morestack_noctxt.abi0(0x471de0) @0xd1de15；间接 0 条。全部目标经 symtab 解析（见语义段） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:66
func getTimeout(scene string) time.Duration {
    cfg, err := config.GetCnf()                    // 0xd1dd4d LEA RDI,[RSP+0x400] 清零本帧 512B 副本槽 → 0xd1dd6a CALL duffzero(0x4742f8)
                                                   // 0xd1dd73 CALL config.GetCnf（512B 结构结果写回调用帧结果区 [RSP..+0x200)，err 表/数据字在 RAX/RBX）
                                                   // 0xd1dd78+0xd1dd8d duffcopy 512B：结果区 → [RSP+0x400]（E5：duffcopy 入口 0x474580 逐指令实测 512B）
                                                   // 0xd1dd96+0xd1ddb0 duffcopy 512B：[RSP+0x400] → [RSP+0x200]（与上文同构，第二副本）
    if err != nil {                                // 0xd1ddb9 TEST RAX,RAX（err.tab）；0xd1ddbc JZ
        return 500 * time.Millisecond              // err!=nil：0xd1ddbe MOV ESI,0x1f4（500）
    }
    v, ok := cfg.<field@192>[scene]                // 0xd1ddc5 MOV RBX,[RSP+0x2c0]（副本内偏移 0xC0=192 的 map 指针字段）
                                                   // 0xd1ddcd LEA RAX,[0xf8c440]（map[string]int 类型描述符，ELF 直读 name="map[string]int"，E5）
                                                   // key=scene{[RSP+0x610]/[RSP+0x618]（0xd1dd3d/0xd1dd45 入参溢出）}；0xd1dde4 CALL mapaccess2_faststr(0x417a80)
    ms := 500                                      // 0xd1ddf2 MOV ESI,0x1f4 缺省 500
    if ok { ms = v }                               // 0xd1ddec MOVZX ESI,BL；0xd1ddef TEST；0xd1ddf7 CMOVNZ RSI,RDX（命中取映射值 [RAX]）
    return time.Duration(ms) * time.Millisecond    // 0xd1ddfb IMUL RAX,RSI,0xf4240（1,000,000：毫秒→纳秒）
}
```
- 返回值语义：以 `scene` 为键查 ext 配置（config.GetCnf 每次读盘解析的 ConfigExtCnfFile）中偏移 192（0xC0）的 `map[string]int` 字段，命中返回 `值×1e6` 纳秒（time.Duration），未命中或 GetCnf 出错返回 500ms。map 值类型 int（E5：0xf8c440 rtype 直读 elem=*int size=8）。
- 入参 `scene` 于入口 0xd1dd3d/0xd1dd45 溢出至 [RSP+0x610]/[RSP+0x618]（调用方帧参数区），mapaccess2 直读溢出槽（0xd1ddd4/0xd1dddc）。
- 无错误对象产生：GetCnf 错误仅作分支，不包装不落日志；DW 名 `timeout`（伪代码 Unresolved local var: int timeout）对应返回寄存器链。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 512B 副本槽清零 | 0xd1dd4d `LEA RDI,[RSP+0x400]` → 0xd1dd6a CALL 0x4742f8（duffzero base 0x474240/RET 0x4743b0，入口 0x4742f8 逐指令解码实测清零恰 512B，E5） |
| GetCnf 调用 | 0xd1dd73 CALL 0xd17160 |
| 结果两段 duffcopy 512B ×2 | 0xd1dd78+0xd1dd8d；0xd1dd96+0xd1ddb0（入口 0x474580 实测 512B，E5） |
| err 分支 | 0xd1ddb9 `TEST RAX,RAX`；0xd1ddbc `JZ 0xd1ddc5`；0xd1ddbe `MOV ESI,0x1f4` |
| map 字段读（偏移 192） | 0xd1ddc5 `MOV RBX,[RSP+0x2c0]`（0x2c0−0x200=0xC0=192） |
| mapaccess2_faststr + map 类型 | 0xd1ddcd `LEA RAX,[0xf8c440]`（E5 直读 Kind=0x35 name=map[string]int，key=*string 0xf3a4c0/elem=*int 0xf3a640）；0xd1dde4 CALL 0x417a80 |
| ok 条件与缺省 | 0xd1ddec `MOVZX ESI,BL`；0xd1ddf2 `MOV ESI,0x1f4`；0xd1ddf7 `CMOVNZ RSI,RDX` |
| 毫秒→纳秒 | 0xd1ddfb `IMUL RAX,RSI,0xf4240` |
| 栈扩容检查 | 0xd1dd20-0xd1dd2c morestack 前导；0xd1de0b-0xd1de24 慢路径（CALL 0x471de0 + JMP 回入口） |

## 并发面（Go 专项）
- 无。函数内无锁/原子/sync 调用、无 goroutine/channel/defer/panic 构造（52 指令逐查，仅 morestack）。所读 map 为本次调用 GetCnf 新分配结构（0xd1dd73 调用链），无跨调用共享状态，map 无锁读不构成共享竞态。

## 未决问题
1. ConfigExtCnfFile 偏移 192 的 map[string]int 字段名（44 字段 DWARF 布局归 B14 MOD-001 报告 @0x16b93f，本报告按偏移引用不重复登记）。

## 证据分级
E1 symtab/段表（调用目标名）；E2 asm/伪代码逐坐标；E3 DB 调用边（7 全 DETERMINED）；E5 ELF 数据直读（map[string]int 类型描述符 0xf8c440、duffzero/duffcopy 字节流逐指令实测）。
