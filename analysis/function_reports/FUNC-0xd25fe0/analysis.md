# FUNC-0xd25fe0 — `app/internal/web/repository/api_repo/datasets_repo.getTimeout`（数据集 repo 超时查表器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getTimeout(scene string) time.Duration`（DWARF 原型：void app/internal/web/repository/api_repo/datasets_repo.getTimeout(string scene, time.Duration ~r0)；Golang stacktrace: func ...datasets_repo.getTimeout(struct? {8, 8}) ???） |
| 源位 | /go/src/app/internal/web/repository/api_repo/datasets_repo/repo_result.go:49（DWARF decl 与 pclntab pcfile 双口径一致，行号均 49，无分歧） |
| 指令数 | 52（entry 0xd25fe0，排他端 0xd260e9=组表 end_excl，body 265B=0x109；asm 末条 JMP@0xd260e4 长 5B 实算收口于 0xd260e9；asm 头部标签 body_end(excl)=0xd260e8 实为 getMaxAddress 含端值恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=288（=0x120，pclntab 槽位口径 entry..next entry 0xd26100，含对齐填充 23B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 3 条全 DETERMINED，全部来自本包 datasets_repo：Search FUNC-0xd26100 @0xd264d4、BatchInsert FUNC-0xd27080 @0xd27493、Crawl FUNC-0xd27d80 @0xd27f0e；无跨包直呼调用方（接口路径的间接调用方不在此图内，如实声明） |
| 出边 | 直呼 6 条：duffzero 0x4742f8 @0xd2602a（B18 实测入口=512B 清零）/ config.GetCnf 0xd17160 @0xd26033 / duffcopy 0x474580 @0xd2604d、@0xd26070（B18 实测入口=512B 拷贝）/ runtime.mapaccess2_faststr 0x417a80 @0xd260a4（nm 符号）/ runtime.morestack_noctxt.abi0 0x471de0 @0xd260d5（nm 符号）。间接 0 条（全函数唯一非直呼控制流为 prologue JBE/RET，无 CALL 寄存器） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:49
func getTimeout(scene string) time.Duration {                    // RAX=scene.ptr, RBX=scene.len 入参（0xd25ffd/0xd26005 溢出至 [RSP+0x610]/[RSP+0x618]）
    cfgContent, err := config.GetCnf()                           // 0xd2600d LEA RDI,[RSP+0x400] → 0xd2602a CALL duffzero(0x4742f8) 512B 清零暂存区
                                                                 // 0xd26033 CALL config.GetCnf（FUNC-0xd17160）；512B 内存结果落于调用方帧 [RSP+0..0x200)（由 0xd2604d duffcopy 源端 RSI=RSP 反推）；err iface 在 RAX/RBX
                                                                 // 0xd2604d duffcopy 512B：[RSP+0..0x200) → [RSP+0x400)；0xd26070 duffcopy 512B：[RSP+0x400) → [RSP+0x200)（cfgContent 使用区）
    var timeout = 500                                            // 0xd2607e / 0xd260b2 两处 MOV ESI,0x1f4（默认 500）
    if err == nil {                                              // 0xd26079 TEST RAX,RAX（err.tab）→ 0xd2607c JZ 0xd26085；err!=nil 时 0xd2607e 直接置 500 并跳 0xd260bb
        if v, ok := cfgContent.TimeoutConfig[scene]; ok {        // 0xd26085 MOV RBX,[RSP+0x2c0]（cfgContent 使用区 [RSP+0x200) + 0xC0=偏移 192 的 TimeoutConfig map 指针）
                                                                 // 0xd2608d LEA RAX,[0xf8c440]（map 类型描述符）→ 0xd260a4 CALL runtime.mapaccess2_faststr（RCX/RDI=scene.ptr/len）
                                                                 // 0xd260a9 MOV RDX,[RAX]（*v int 值）；0xd260ac MOVZX ESI,BL（ok）
        }
    }
    if ok { timeout = v }                                        // 0xd260b7 CMOVNZ RSI,RDX（ok 非零取 v，否则保持 500）
    return time.Duration(timeout) * time.Millisecond             // 0xd260bb IMUL RAX,RSI,0xf4240（1e6 ns=1ms）→ RET
}
```
- mapaccess2_faststr 类型描述符 @0xf8c440 ELF 直读：Kind 低 5 位=21（Map）、Size=8（hmap 指针）、key 类型 @0xf3a4c0（Size=16，Kind=24 String，名 `string`）、elem 类型 @0xf3a640（Size=8，Kind=2 Int，名 `int`）、bucket @0x1022cc0（名 `map.bucket[string]int`，Size=208）——map[string]int 结构互证（E5）。
- TimeoutConfig 字段定位：ConfigExtCnfFile 使用区基址 [RSP+0x200)+0xC0 → 字段偏移 192；ConfigExtCnfFile 类型描述符 @0x10ccee0（名 `configs.ConfigExtCnfFile`，Size=512，Kind=25 Struct，44 字段）ELF 直读字段表第 18 项：offset=192、名 `TimeoutConfig`、类型 map[string]int、tag `json:"timeout_config"`（E5）。
- 默认 500：两条失败路径（GetCnf 出错、map 未命中/err 短路）均置 ESI=0x1f4（500），命中则 CMOVNZ 取 map 值；返回值恒为 `int64(timeout)*1e6` 纳秒（time.Duration）。map 值为 int，语义单位毫秒（伪源码 IMUL 1e6 直证）。
- getTimeout 无缓存：每次调用重跑 GetCnf（读盘+Unmarshal，见 FUNC-0xd17160 报告）；本函数为纯查表+默认值兜底。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| prologue 栈检查 | 0xd25fe0 LEA R12,[RSP-0x588]；0xd25fe8 CMP R12,[R14+0x10]；0xd25fec JBE 0xd260cb（morestack 尾：0xd260d5 CALL 0x471de0 → 0xd260e4 JMP 回入口） |
| duffzero 512B 清零 | 0xd2600d LEA RDI,[RSP+0x400] → 0xd2602a CALL 0x4742f8 |
| config.GetCnf 调用 | 0xd26033 CALL 0xd17160 |
| 两级 duffcopy 512B×2 | 0xd2604d（RDI=[RSP+0x400], RSI=RSP）；0xd26070（RDI=[RSP+0x200], RSI=[RSP+0x400]） |
| err 检查 | 0xd26079 TEST RAX,RAX；0xd2607c JZ |
| TimeoutConfig 载入 | 0xd26085 MOV RBX,[RSP+0x2c0]（偏移 192） |
| mapaccess2_faststr | 0xd2608d LEA RAX,[0xf8c440]；0xd260a4 CALL 0x417a80 |
| 默认 500 + 选择 | 0xd2607e/0xd260b2 MOV ESI,0x1f4；0xd260b7 CMOVNZ RSI,RDX |
| 毫秒乘法 | 0xd260bb IMUL RAX,RSI,0xf4240 |

## 并发面（Go 专项）
- 无。全函数 52 条指令逐查：无锁（无 runtime.mutex/sync 调用点）、无 goroutine（无 newproc）、无 channel、无 defer/panic 构造（无 gopanic；错误经返回值上抛由调用方决策）、无 map 写（仅 mapaccess2_faststr 读，作用于本次 GetCnf 返回的临时对象，无跨调用共享态）。

## 未决问题
1.（非阻塞）Search/BatchInsert/Crawl 之外的调用方若存在，只能经 `repo` 接口间接调用 getTimeout（小写包内函数），DB 冻结调用图未含此类边；本报告如实记录 DB 内 3 条 DETERMINED 入边。

## 证据分级
E1 nm symtab（mapaccess2_faststr/morestack_noctxt.abi0 直呼目标）；E2 asm/伪代码逐坐标；E3 DB 冻结调用图（3 条 DETERMINED 入边）；E5 ELF 数据直读（map 类型描述符 @0xf8c440 结构互证 + ConfigExtCnfFile @0x10ccee0 字段表第 18 项名/tag/偏移；duffzero/duffcopy 512B 口径沿 B18 逐指令实测）。
