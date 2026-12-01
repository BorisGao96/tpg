# FUNC-0xd4f1a0 — `app/internal/web/repository/api_repo/sensitive_word_repo.init`（包级 RiskTypeMap 初始化）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func init()`（DWARF 原型：void ...init(void)；Golang stacktrace: func ...init() ???。Go 包初始化函数，由 runtime init-task 调度，非普通调用） |
| 源位 | /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:80（导出日志 Golang source 行与组表一致；DWARF per_function_map 无本函数 decl 条目） |
| 指令数 | 58（entry 0xd4f1a0，排他端 0xd4f2b5，body 277B=0x115；asm 头部标签 body_end(excl)=0xd4f2b4 为含端值（P06-CAL 定性），排他端=标签+1，与组表 end_excl 一致） |
| 槽位口径 | function_master.function_size=288（=0x120，pclntab 槽位口径 entry..next entry 0xd4f2c0，含对齐填充 11B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED——包 init 函数由 Go runtime 初始化机制（init task 表）调度，不经常规 CALL 边，静态调用图不收录；非缺失 |
| 出边 | 直呼 6 条：runtime.makemap_small(0x412de0) @0xd4f1b2 / runtime.mapassign_faststr(0x417e60) @0xd4f1d2、@0xd4f215、@0xd4f258 / runtime.gcWriteBarrier1(0x473ca0) @0xd4f1eb、@0xd4f22e / runtime.gcWriteBarrier3(0x473ce0) @0xd4f278 / runtime.morestack_noctxt.abi0(0x471de0) @0xd4f2ab；间接 0 条。内部 JMP 0xd4f1e6/0xd4f229→快路、0xd4f273→0xd4f294（全局写汇合）；morestack 回环 0xd4f2b0→入口。全部目标经 symtab 解析 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:80
func init() {
    m := make(map[string]string)                   // 0xd4f1b2 CALL makemap_small(0x412de0)；0xd4f1b7 存 [RSP+0x20]
    m["POLITICS"] = "1"                            // 0xd4f1bf LEA RCX,[0x10f606f] len8（E5 直读 "POLITICS"）；0xd4f1cb LEA RAX,[0xf8c260]
                                                   // 0xd4f1d2 CALL mapassign_faststr；0xd4f1d7 len=1；0xd4f1f3 LEA RDX,[0x1aedeb8]（E5 直读 0x31="1"）
    m["PORN"] = "2"                                // 0xd4f209 LEA RCX,[0x10eab8b] len4（"PORN"）；0xd4f215 mapassign；0xd4f21a len=1
                                                   // 0xd4f236 LEA RDX,[0x1aeddb0]（E5 直读 0x32="2"）
    m["VIOLENCE"] = "3"                            // 0xd4f24c LEA RCX,[0x10f6077] len8（"VIOLENCE"）；0xd4f258 mapassign；0xd4f25d len=1
                                                   // 0xd4f294 LEA RDX,[0x1aee568]（E5 直读 0x33="3"）
    RiskTypeMap = m                                // 0xd4f29e MOV [0x2262b40],RCX（包级全局，nm B 符号 sensitive_word_repo.RiskTypeMap）
                                                   // 写屏障：0xd4f265 CMP runtime.writeBarrier(0x22995e0)；慢路 0xd4f275-0xd4f290（gcWriteBarrier3 记录旧值 0xd4f289 读 [0x2262b40]）
}
```
- 初始化语义：包加载时构建 `RiskTypeMap map[string]string = {"POLITICS":"1", "PORN":"2", "VIOLENCE":"3"}`（三个 1 字节串值，E5 字节级直读 0x31/0x32/0x33），存入包级全局 0x2262b40。该映射为风险类型枚举的字符串编码表，供包内敏感词检查流程引用（引用方归调用方报告）。
- 每条赋值经 mapassign_faststr + 写屏障门控（0xd4f1df/0xd4f222/0xd4f265 CMP [0x22995e0]，编译器惯例）；全局写入为第 3 号写屏障（旧值 + 新值双字记录）。
- 帧大小 0x28。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 建 map | 0xd4f1b2 CALL 0x412de0 |
| POLITICS→"1" | 0xd4f1bf（key 0x10f606f len8）/0xd4f1d2 CALL 0x417e60/0xd4f1d7 len1/0xd4f1f3 val 0x1aedeb8（0x31，E5） |
| PORN→"2" | 0xd4f209（key 0x10eab8b len4）/0xd4f215 CALL/0xd4f21a len1/0xd4f236 val 0x1aeddb0（0x32，E5） |
| VIOLENCE→"3" | 0xd4f24c（key 0x10f6077 len8）/0xd4f258 CALL/0xd4f25d len1/0xd4f294 val 0x1aee568（0x33，E5） |
| 全局 RiskTypeMap 写入 | 0xd4f29e `MOV qword [0x2262b40],RCX`（nm B 符号，写屏障慢路 0xd4f275-0xd4f290 gcWriteBarrier3） |
| 栈扩容检查 | 0xd4f1a0-0xd4f1a4 前导；0xd4f2ab CALL 0x471de0 + 0xd4f2b0 JMP 回入口 |

## 并发面（Go 专项）
- 无。init 单次执行（runtime 保证 init 串行），无锁/原子/sync、goroutine/channel/defer/panic 构造（58 指令逐查）。全局 RiskTypeMap 初始化完成后被多协程并发读——map 运行期只读（仅 init 写一次），Go 并发读只读 map 安全；若运行期存在写入则归引用方分析（本包内未见写点）。

## 未决问题
1. RiskTypeMap 的消费点（哪些检查流程读它）归引用方函数报告，本报告不设跨函数调用面概括。

## 证据分级
E1 symtab/段表（调用目标名、RiskTypeMap B 符号 0x2262b40、runtime.writeBarrier）；E2 asm/伪代码逐坐标；E3 DB 调用边（0 静态入边——init 调度形态说明）；E5 ELF 数据直读（三键字面量、三值字节 0x31/0x32/0x33）。
