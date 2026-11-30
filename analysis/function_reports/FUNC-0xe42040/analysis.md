# FUNC-0xe42040 — `app/internal/web/repository/api_repo/browser_result_repo.getTimeout`（浏览器结果 repo 超时查表器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getTimeout(scene string) time.Duration`（DWARF 原型：void ...getTimeout(string scene, time.Duration ~r0)；Golang stacktrace: func ...browser_result_repo.getTimeout(struct? {8, 8}) ???） |
| 源位 | /go/src/app/internal/web/repository/api_repo/browser_result_repo/repo_result.go:27（DWARF decl 与 pclntab pcfile 双口径一致，行号均 27，无分歧） |
| 指令数 | 52（entry 0xe42040，排他端 0xe42149=组表 end_excl，body 265B=0x109；asm 末条 JMP@0xe42144 长 5B 实算收口于 0xe42149；asm 头部标签 body_end(excl)=0xe42148 为 getMaxAddress 含端值恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=288（=0x120，pclntab 槽位口径 entry..next entry 0xe42160（getDomain），含对齐填充 23B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 2 条全 DETERMINED：GetResult FUNC-0xe42180 @0xe42400、trimHtml FUNC-0xe42b60 @0xe42c65（本包内） |
| 出边 | 直呼 6 条：duffzero 0x4742f8 @0xe4208a（512B）/ config.GetCnf 0xd17160 @0xe42093 / duffcopy 0x474580 @0xe420ad、0xe420d0（512B×2）/ runtime.mapaccess2_faststr 0x417a80 @0xe42104 / runtime.morestack_noctxt.abi0 0x471de0 @0xe42135。间接 0 条 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:27
func getTimeout(scene string) time.Duration {                    // RAX=scene.ptr, RBX=scene.len（0xe4205d/0xe42065 溢出 [RSP+0x610]/[RSP+0x618]）
    cfgContent, err := config.GetCnf()                           // 0xe4206d LEA RDI,[RSP+0x400] → 0xe4208a duffzero 512B；0xe42093 CALL GetCnf（512B 结果落于 [RSP+0..0x200)，duffcopy 源端反推）；0xe420ad/0xe420d0 duffcopy 512B×2 转置至 [RSP+0x200) 使用区
    var timeout = 1000                                           // 0xe420de / 0xe42112 MOV ESI,0x3e8（默认 1000——与 datasets/gpu 两 repo 的 500 不同）
    if err == nil {                                              // 0xe420d9 TEST RAX,RAX；0xe420dc JZ
        if v, ok := cfgContent.TimeoutConfig[scene]; ok {        // 0xe420e5 MOV RBX,[RSP+0x2c0]（偏移 192）；0xe420ed LEA RAX,[0xf8c440]；0xe42104 CALL mapaccess2_faststr；0xe42109/0xe4210c 取值/ok
        }
    }
    if ok { timeout = v }                                        // 0xe42117 CMOVNZ RSI,RDX
    return time.Duration(timeout) * time.Millisecond             // 0xe4211b IMUL RAX,RSI,0xf4240 → RET
}
```
- 与 datasets_repo.getTimeout（FUNC-0xd25fe0）/gpu_usage_api_repo.getTimeout（FUNC-0xd2a420）指令级同构（52 条一一对应坐标平移），唯一实测差异：默认超时 0x3e8=1000（另两者为 0x1f4=500）。同一 GetCnf、同一 map[string]int 类型描述符 @0xf8c440（ELF 直读 Kind=21/key string/elem int）、同一 TimeoutConfig 字段偏移 192。本报告按逐函数纪律独立登记本函数坐标。
- 无缓存：每调重跑 GetCnf。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| prologue | 0xe42040-0xe4204c（morestack 尾 0xe42135 CALL 0x471de0 → 0xe42144 JMP 回入口） |
| duffzero/duffcopy | 0xe4208a / 0xe420ad / 0xe420d0（512B×3，B18 实测口径） |
| GetCnf | 0xe42093 CALL 0xd17160 |
| TimeoutConfig 载入 | 0xe420e5 MOV RBX,[RSP+0x2c0]（偏移 192） |
| mapaccess2_faststr | 0xe420ed LEA 0xf8c440；0xe42104 CALL 0x417a80 |
| 默认 1000 + 选择 + 乘法 | 0xe420de/0xe42112 MOV ESI,0x3e8；0xe42117 CMOVNZ；0xe4211b IMUL 0xf4240 |

## 并发面（Go 专项）
- 无。52 条指令逐查：无锁/goroutine/channel/defer/panic/共享态写（仅 mapaccess2_faststr 读临时对象）。

## 未决问题
1.（非阻塞）默认 1000ms 与另两 repo 的 500ms 差异为二进制事实（0x3e8 vs 0x1f4）；源级意图不可判定，不外推。

## 证据分级
E1 nm symtab（mapaccess2_faststr/morestack）；E2 asm/伪代码逐坐标；E3 DB 冻结调用图（2 条 DETERMINED 入边）；E5 ELF 数据直读（map 类型描述符 @0xf8c440 互证；duff 512B 口径沿 B18）。
