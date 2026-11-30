# FUNC-0xdf1a40 — `kafka_reporter.ReportAgentTools.func1.1`（上报 goroutine 的 recover 兜底闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func ReportAgentTools.func1.1()`（闭包 `func(){ if err := recover(); ... }`；DWARF：closure，无参） |
| 源位 | /go/src/app/internal/pkg/kafka_reporter/reporter.go:31（DWARF） |
| 指令数 | 48（entry 0xdf1a40，排他端 0xdf1b15，body 213B；function_master.function_size=224（=0xE0，pclntab 槽位口径 entry..next entry，含对齐填充），两口径并存） |
| 入边 | DB 入边 2 条 / 1 个调用方：0xdf17c0 ReportAgentTools.func1 的两个出口 defer 执行点（0xdf19a0 错误路径 / 0xdf1a00 成功路径）；funcval 0x19c1278（.rodata→0xdf1a40 直读自证） |
| 出边 | 7 条全 CALL_DIRECT：runtime.gorecover(0x43d300)@0xdf1a57、zap.S(0xad1580)@0xdf1a73、runtime/debug.Stack(0xab4100)@0xdf1a80、runtime.slicebytetostring(0x459800)@0xdf1ad1、runtime.convTstring(0x40fd20)@0xdf1ad6、zap.(*SugaredLogger).Error(0xad4a40)@0xdf1b00、morestack_noctxt@0xdf1b0b |

## 语义（伪源码重建；反汇编直读，E2）
```go
// reporter.go:31：defer func() { if err := recover(); err != nil { zap.S().Error("panic recover. err:", err, string(debug.Stack())) } }()
func ReportAgentTools.func1_1() {
    err := recover()                                     // LEA RAX,[RSP+0x78]（deferred-call frame argp）@0xdf1a52；CALL gorecover @0xdf1a57
    if err != nil {                                      // TEST RAX（iface tab）@0xdf1a60；nil → 0xdf1b05 直返
        l := zap.S()                                     // @0xdf1a73
        stack := string(debug.Stack())                   // CALL debug.Stack @0xdf1a80 → slicebytetostring @0xdf1ad1 → convTstring @0xdf1ad6
        l.Error("panic recover. err:", err, stack)       // args: [0x38]=string 类型+gostr 0x1af1c60("panic recover. err:" 19B, ELF 直读)；[0x48]/[0x50]=err iface(tab/data)；[0x58]/[0x60]=stack 串；ECX=RDI=3 @0xdf1af6；CALL Error @0xdf1b00
    }
}
```
- 三实参逐字核对：`"panic recover. err:"`（0x1101ff9,19B）、recovered 值（interface{} 原样透传）、panic 时栈回溯字符串。
- gorecover 的 argp 取 RSP+0x78——与 func1 的 defer 调用帧对齐（recover 匹配正确性的直接坐标证据）。

## Go 专项（§4.2）
- **panic/recover**：本函数是 goroutine 级 panic 防线——func1 内任何 panic（含 kafka-go 库内 panic）被吞掉转为错误日志，goroutine 不会把 panic 传成进程崩溃。
- **defer**：作为 func1 的最后一个 defer（LIFO 最先执行——在 cancel 之后）。
- 无 goroutine/channel/interface 方法调用（iface 仅值透传）。

## 并发面
- 每个上报 goroutine 持有同一静态闭包（无捕获），recover 操作仅作用于当前 goroutine 的 g._panic，无共享状态；无竞争，无 P10 候选。

## 未决问题
1. panic 被吞后消息即丢失（无重试/死信）——可靠性策略同 ReportAgentTools 未决 3。
2. debug.Stack() 每次panic时分配完整回溯——仅异常路径，无性能影响。

## 证据分级
E1 ELF 直读（"panic recover. err:" 19B、funcval 0x19c1278）+ DWARF 源位；E2 asm 逐坐标（gorecover argp、Error 三实参布局）；E3 DB 入边 2 条（双出口 defer）全 DETERMINED。
