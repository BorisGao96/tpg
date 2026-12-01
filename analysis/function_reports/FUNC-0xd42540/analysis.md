# FUNC-0xd42540 — `app/internal/web/repository/api_repo/push_to_pingce_repo.getTimeout`（pingce 场景超时查询助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getTimeout(scene string) time.Duration`（DWARF 原型：void ...getTimeout(string scene, time.Duration ~r0)；Golang info @0x21c9290。包内小写未导出助手） |
| 源位 | /go/src/app/internal/web/repository/api_repo/push_to_pingce_repo/repo_result.go:41（DWARF decl 与伪代码头 Golang source 行一致，无双口径分歧） |
| 指令数 | 52（entry 0xd42540，排他端 0xd42649，body 265B=0x109；asm 头部标签 body_end(excl)=0xd42648 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=288（=0x120，pclntab 槽位口径 entry..next entry 0xd42660，含对齐填充 23B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条全 DETERMINED（1 个调用方，包内）：(*repo).PushToPingCe @0xd42f8a（0xd42660）；包外零入边（小写未导出） |
| 出边 | 直呼 6 条：duffzero 入口 0x4742f8（512B）@0xd4258a / config.GetCnf(0xd17160) @0xd42593 / duffcopy 入口 0x474580（512B）@0xd425ad、@0xd425d0 / runtime.mapaccess2_faststr(0x417a80) @0xd42604 / runtime.morestack_noctxt.abi0(0x471de0) @0xd42635；间接 0 条。全部目标经 symtab 解析 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:41
func getTimeout(scene string) time.Duration {
    cfg, err := config.GetCnf()                    // 0xd4256d LEA RDI,[RSP+0x400] 清零本帧 512B 副本槽 → 0xd4258a CALL duffzero(0x4742f8)
                                                   // 0xd42593 CALL config.GetCnf（512B 结构结果写回调用帧结果区 [RSP..+0x200)）
                                                   // 0xd425ad duffcopy 512B：结果区 → [RSP+0x400]；0xd425d0 duffcopy 512B：→ [RSP+0x200] 工作副本
    if err != nil {                                // 0xd425d9 TEST RAX,RAX（err.tab）；0xd425dc JZ
        return 500 * time.Millisecond              // err!=nil：0xd425de MOV ESI,0x1f4（500）
    }
    v, ok := cfg.<field@192>[scene]                // 0xd425e5 MOV RBX,[RSP+0x2c0]（副本内偏移 0xC0=192 的 map 指针字段，DWARF 局部名 timeoutCfg）
                                                   // 0xd425ed LEA RAX,[0xf8c440]（map[string]int 类型描述符，E5 直读 key=string rtype 0xf3a4c0/elem=int rtype 0xf3a640）
                                                   // key=scene{[RSP+0x610]/[RSP+0x618]（0xd4255d/0xd42565 入参溢出）}；0xd42604 CALL mapaccess2_faststr
    ms := 500                                      // 0xd42612 MOV ESI,0x1f4 缺省 500
    if ok { ms = v }                               // 0xd4260c MOVZX ESI,BL；0xd4260f TEST；0xd42617 CMOVNZ RSI,RDX（命中取映射值 [RAX]）
    return time.Duration(ms) * time.Millisecond    // 0xd4261b IMUL RAX,RSI,0xf4240（1,000,000：毫秒→纳秒）
}
```
- 返回值语义：以 `scene` 为键查 ext 配置（ConfigExtCnfFile）中偏移 192（0xC0）的 `map[string]int` 字段（DWARF 局部名 `timeoutCfg`），命中返回 `值×1e6` 纳秒（time.Duration），未命中或 GetCnf 出错返回 500ms。map 值类型 int（E5：0xf8c440 elem=int rtype 0xf3a640）。
- 入参 `scene` 于入口 0xd4255d/0xd42565 溢出至 [RSP+0x610]/[RSP+0x618]，mapaccess2 直读溢出槽（0xd425f4/0xd425fc）。
- 无错误对象产生：GetCnf 错误仅作分支，不包装不落日志；调用方 PushToPingCe 以场景 `"push_to_pingce"`（0x10fc6ad，14B）调用。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 512B 副本槽清零 | 0xd4256d `LEA RDI,[RSP+0x400]` → 0xd4258a CALL 0x4742f8 |
| GetCnf 调用 | 0xd42593 CALL 0xd17160 |
| 结果两段 duffcopy 512B ×2 | 0xd425ad；0xd425d0 |
| err 分支 | 0xd425d9 `TEST RAX,RAX`；0xd425dc `JZ 0xd425e5`；0xd425de `MOV ESI,0x1f4` |
| map 字段读（偏移 192） | 0xd425e5 `MOV RBX,[RSP+0x2c0]`（0x2c0−0x200=0xC0=192） |
| mapaccess2_faststr + map 类型 | 0xd425ed `LEA RAX,[0xf8c440]`（E5 直读 key=string 0xf3a4c0/elem=int 0xf3a640）；0xd42604 CALL 0x417a80 |
| ok 条件与缺省 | 0xd4260c `MOVZX ESI,BL`；0xd42612 `MOV ESI,0x1f4`；0xd42617 `CMOVNZ RSI,RDX` |
| 毫秒→纳秒 | 0xd4261b `IMUL RAX,RSI,0xf4240` |
| 栈扩容检查 | 0xd42540-0xd4254c 前导；0xd4262b-0xd42644 慢路径（CALL 0x471de0 + JMP 回入口） |

## 并发面（Go 专项）
- 无。函数内无锁/原子/sync 调用、无 goroutine/channel/defer/panic 构造（52 指令逐查，仅 morestack）。所读 map 为本次调用 GetCnf 新分配结构，无跨调用共享状态。

## 未决问题
1. ConfigExtCnfFile 偏移 192 的 map[string]int 字段名（DWARF 局部名 `timeoutCfg`；字段位布局归 B14 MOD-001 报告，本报告按偏移引用不重复登记）。

## 证据分级
E1 symtab/段表（调用目标名）；E2 asm/伪代码逐坐标；E3 DB 调用边（1 条 DETERMINED）；E5 ELF 数据直读（map[string]int 类型描述符 0xf8c440 key/elem 结构验证）。§12 凭据自查：本函数导出件无线索命中（无凭据前缀形体、无 ≥24 高熵串）。
