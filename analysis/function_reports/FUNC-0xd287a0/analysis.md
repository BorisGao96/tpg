# FUNC-0xd287a0 — `app/internal/web/repository/api_repo/freq_limit_info_repo.getTimeout`（场景超时查询助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getTimeout(scene string) time.Duration`（DWARF 原型：void ...getTimeout(string scene, time.Duration ~r0)；Golang stacktrace: func ...(struct? {8, 8}) ???；Golang info @0x21c6928 "Flags: []"。包内小写未导出助手） |
| 源位 | /go/src/app/internal/web/repository/api_repo/freq_limit_info_repo/repo_result.go:24（DWARF decl 与伪代码头 Golang source 行一致，无双口径分歧） |
| 指令数 | 52（entry 0xd287a0，排他端 0xd288a9，body 265B=0x109；asm 头部标签 body_end(excl)=0xd288a8 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=288（=0x120，pclntab 槽位口径 entry..next entry 0xd288c0，含对齐填充 23B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 2 条全 DETERMINED（2 个调用方，均本包 freq_limit_info_repo）：(*repo).GetFreqInfo @0xd28b24、(*repo).GetRandomRejectLibrary @0xd29824（包外无入边——小写未导出） |
| 出边 | 直呼 6 条：duffzero 入口 0x4742f8（512B）@0xd287ea / config.GetCnf(0xd17160) @0xd287f3 / duffcopy 入口 0x474580（512B）@0xd2880d、@0xd28830 / runtime.mapaccess2_faststr(0x417a80) @0xd28864 / runtime.morestack_noctxt.abi0(0x471de0) @0xd28895；间接 0 条。全部目标经 symtab 解析（见语义段） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:24
func getTimeout(scene string) time.Duration {
    cfg, err := config.GetCnf()                    // 0xd287cd LEA RDI,[RSP+0x400] 清零本帧 512B 副本槽 → 0xd287ea CALL duffzero(0x4742f8)
                                                   // 0xd287f3 CALL config.GetCnf（512B 结构结果写回调用帧结果区 [RSP..+0x200)，err 表/数据字在 RAX/RBX）
                                                   // 0xd287f8+0xd2880d duffcopy 512B：结果区 → [RSP+0x400]（E5：duffcopy 入口 0x474580 逐指令实测 512B）
                                                   // 0xd28816+0xd28830 duffcopy 512B：[RSP+0x400] → [RSP+0x200]（第二副本）
    if err != nil {                                // 0xd28839 TEST RAX,RAX（err.tab）；0xd2883c JZ
        return 500 * time.Millisecond              // err!=nil：0xd2883e MOV ESI,0x1f4（500）
    }
    v, ok := cfg.<field@192>[scene]                // 0xd28845 MOV RBX,[RSP+0x2c0]（副本内偏移 0xC0=192 的 map 指针字段）
                                                   // 0xd2884d LEA RAX,[0xf8c440]（map[string]int 类型描述符，ELF 直读 name="map[string]int"，E5）
                                                   // key=scene{[RSP+0x610]/[RSP+0x618]（0xd287bd/0xd287c5 入参溢出）}；0xd28864 CALL mapaccess2_faststr
    ms := 500                                      // 0xd28872 MOV ESI,0x1f4 缺省 500
    if ok { ms = v }                               // 0xd2886c MOVZX ESI,BL；0xd2886f TEST；0xd28877 CMOVNZ RSI,RDX（命中取映射值 [RAX]）
    return time.Duration(ms) * time.Millisecond    // 0xd2887b IMUL RAX,RSI,0xf4240（1,000,000：毫秒→纳秒）
}
```
- 返回值语义：以 `scene` 为键查 ext 配置（config.GetCnf 每次读盘解析的 ConfigExtCnfFile）中偏移 192（0xC0）的 `map[string]int` 字段，命中返回 `值×1e6` 纳秒（time.Duration），未命中或 GetCnf 出错返回 500ms。map 值类型 int（E5：0xf8c440 rtype 直读 elem=*int 0xf3a640）。
- DWARF 局部变量名（Ghidra 解析）：`timeout`（返回值）、`err`、`cfgContent`（app/configs.ConfigExtCnfFile 副本）、`timeoutCfg`（map[string]int，偏移 192 字段在源码中的局部拷贝）、`val`、`ok`。
- 入参 `scene` 于入口 0xd287bd/0xd287c5 溢出至 [RSP+0x610]/[RSP+0x618]（调用方帧参数区），mapaccess2 直读溢出槽（0xd28854/0xd2885c）。
- 无错误对象产生：GetCnf 错误仅作分支，不包装不落日志。
- 本组两个调用方（GetFreqInfo@0xd28b24、GetRandomRejectLibrary@0xd29824）均以字面量 `freq_limit_info`（0x10fd40a/0xf，ELF 直读核对）作 scene 实参。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 512B 副本槽清零 | 0xd287cd `LEA RDI,[RSP+0x400]` → 0xd287ea CALL 0x4742f8（duffzero base 0x474240/RET 0x4743b0，入口 0x4742f8 逐指令解码实测清零恰 512B，E5，同 FUNC-0xd1dd20 B19 口径） |
| GetCnf 调用 | 0xd287f3 CALL 0xd17160 |
| 结果两段 duffcopy 512B ×2 | 0xd287f8+0xd2880d；0xd28816+0xd28830（入口 0x474580 实测 512B，E5） |
| err 分支 | 0xd28839 `TEST RAX,RAX`；0xd2883c `JZ 0xd28845`；0xd2883e `MOV ESI,0x1f4` |
| map 字段读（偏移 192） | 0xd28845 `MOV RBX,[RSP+0x2c0]`（0x2c0−0x200=0xC0=192） |
| mapaccess2_faststr + map 类型 | 0xd2884d `LEA RAX,[0xf8c440]`（E5 直读 Kind=0x35 name=map[string]int，key=*string 0xf3a4c0/elem=*int 0xf3a640）；0xd28864 CALL 0x417a80 |
| ok 条件与缺省 | 0xd2886c `MOVZX ESI,BL`；0xd28872 `MOV ESI,0x1f4`；0xd28877 `CMOVNZ RSI,RDX` |
| 毫秒→纳秒 | 0xd2887b `IMUL RAX,RSI,0xf4240` |
| 栈扩容检查 | 0xd287a0-0xd287ac morestack 前导；0xd2888b-0xd288a8 慢路径（CALL 0x471de0 + JMP 回入口） |

## 并发面（Go 专项）
- 无。函数内无锁/原子/sync 调用、无 goroutine/channel/defer/panic 构造（52 指令逐查，仅 morestack）。所读 map 为本次调用 GetCnf 新分配结构（0xd287f3 调用链），无跨调用共享状态，map 无锁读不构成共享竞态。

## 未决问题
1. ConfigExtCnfFile 偏移 192 的 map[string]int 字段名（44 字段 DWARF 布局归 B14 MOD-001 报告，本报告按偏移引用不重复登记；Ghidra 局部名 `timeoutCfg` 提示源码变量名）。

## 证据分级
E1 symtab/段表（调用目标名）；E2 asm/伪代码逐坐标；E3 DB 调用边（2 全 DETERMINED）；E5 ELF 数据直读（map[string]int 类型描述符 0xf8c440、duffzero/duffcopy 字节流逐指令实测）。
