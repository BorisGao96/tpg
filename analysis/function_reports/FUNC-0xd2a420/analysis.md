# FUNC-0xd2a420 — `app/internal/web/repository/api_repo/gpu_usage_api_repo.getTimeout`（GPU 用量 repo 超时查表器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getTimeout(scene string) time.Duration`（DWARF 原型：void ...getTimeout(string scene, time.Duration ~r0)；Golang stacktrace: func ...gpu_usage_api_repo.getTimeout(struct? {8, 8}) ???） |
| 源位 | /go/src/app/internal/web/repository/api_repo/gpu_usage_api_repo/repo_result.go:55（DWARF decl 与 pclntab pcfile 双口径一致，行号均 55，无分歧） |
| 指令数 | 52（entry 0xd2a420，排他端 0xd2a529=组表 end_excl，body 265B=0x109；asm 末条 JMP@0xd2a524 长 5B 实算收口于 0xd2a529；asm 头部标签 body_end(excl)=0xd2a528 为 getMaxAddress 含端值恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=288（=0x120，pclntab 槽位口径 entry..next entry 0xd2a540（GetGpuUsage），含对齐填充 23B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED：GetGpuUsage.func1 FUNC-0xd2ab80 @0xd2af1a（本包内）；无跨包直呼调用方 |
| 出边 | 直呼 6 条：duffzero 0x4742f8 @0xd2a46a（B18 实测入口=512B 清零）/ config.GetCnf 0xd17160 @0xd2a473 / duffcopy 0x474580 @0xd2a48d、0xd2a4b0（B18 实测入口=512B 拷贝）/ runtime.mapaccess2_faststr 0x417a80 @0xd2a4e4（nm 符号）/ runtime.morestack_noctxt.abi0 0x471de0 @0xd2a515。间接 0 条 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:55
func getTimeout(scene string) time.Duration {                    // RAX=scene.ptr, RBX=scene.len（0xd2a43d/0xd2a445 溢出至 [RSP+0x610]/[RSP+0x618]）
    cfgContent, err := config.GetCnf()                           // 0xd2a44d LEA RDI,[RSP+0x400] → 0xd2a46a CALL duffzero(0x4742f8) 512B
                                                                 // 0xd2a473 CALL config.GetCnf（FUNC-0xd17160）；512B 内存结果落于调用方帧 [RSP+0..0x200)（0xd2a48d duffcopy 源端 RSI=RSP 反推）
                                                                 // 0xd2a48d duffcopy 512B：[RSP+0..0x200)→[RSP+0x400)；0xd2a4b0 duffcopy 512B：[RSP+0x400)→[RSP+0x200)（使用区）
    var timeout = 500                                            // 0xd2a4be / 0xd2a4f2 MOV ESI,0x1f4
    if err == nil {                                              // 0xd2a4b9 TEST RAX,RAX；0xd2a4bc JZ
        if v, ok := cfgContent.TimeoutConfig[scene]; ok {        // 0xd2a4c5 MOV RBX,[RSP+0x2c0]（使用区+偏移 192 的 TimeoutConfig map 指针）
                                                                 // 0xd2a4cd LEA RAX,[0xf8c440]（map[string]int 类型描述符）→ 0xd2a4e4 CALL runtime.mapaccess2_faststr
                                                                 // 0xd2a4e9 MOV RDX,[RAX]；0xd2a4ec MOVZX ESI,BL
        }
    }
    if ok { timeout = v }                                        // 0xd2a4f7 CMOVNZ RSI,RDX
    return time.Duration(timeout) * time.Millisecond             // 0xd2a4fb IMUL RAX,RSI,0xf4240（1e6 ns）→ RET
}
```
- 与 datasets_repo.getTimeout（FUNC-0xd25fe0）指令级同构（52 条指令一一对应，仅坐标平移）：同一 GetCnf、同一 map[string]int 类型描述符 @0xf8c440（ELF 直读：Kind 低 5 位=21 Map、key string 16B @0xf3a4c0、elem int 8B @0xf3a640）、同一 ConfigExtCnfFile.TimeoutConfig 字段偏移 192（@0x10ccee0 字段表第 18 项，B19-c FUNC-0xd25fe0 报告内已逐字段直读核证，本函数使用同一描述符坐标，不重复登记字段表）、同一默认 500ms 与毫秒乘法。本报告按逐函数纪律独立登记本函数坐标，不引用家族结论。
- 默认 500：err!=nil（0xd2a4be）或 map 未命中（0xd2a4f2）均置 ESI=0x1f4；命中则 CMOVNZ 取值（0xd2a4f7）。
- 无缓存：每调重跑 GetCnf。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| prologue | 0xd2a420 LEA R12,[RSP-0x588]；0xd2a42c JBE 0xd2a50b（morestack 尾 0xd2a515 CALL 0x471de0 → 0xd2a524 JMP 回入口） |
| duffzero/duffcopy | 0xd2a46a / 0xd2a48d / 0xd2a4b0（512B×3，B18 实测口径） |
| GetCnf | 0xd2a473 CALL 0xd17160 |
| TimeoutConfig 载入 | 0xd2a4c5 MOV RBX,[RSP+0x2c0]（偏移 192） |
| mapaccess2_faststr | 0xd2a4cd LEA 0xf8c440；0xd2a4e4 CALL 0x417a80 |
| 默认+选择+乘法 | 0xd2a4be/0xd2a4f2 MOV ESI,0x1f4；0xd2a4f7 CMOVNZ；0xd2a4fb IMUL 0xf4240 |

## 并发面（Go 专项）
- 无。52 条指令逐查：无锁/goroutine/channel/defer/panic 构造；仅 mapaccess2_faststr 读本次 GetCnf 返回的临时对象，无共享态写。

## 未决问题
1.（非阻塞）除 func1 外若存在其他调用方，只能经包内接口间接路径（DB 直呼图未含），如实声明。

## 证据分级
E1 nm symtab（mapaccess2_faststr/morestack）；E2 asm/伪代码逐坐标；E3 DB 冻结调用图（1 条 DETERMINED 入边）；E5 ELF 数据直读（map 类型描述符 @0xf8c440 结构互证；duff 512B 口径沿 B18）。
