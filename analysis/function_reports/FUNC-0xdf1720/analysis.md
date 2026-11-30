# FUNC-0xdf1720 — `kafka_reporter.ReportAgentTools`（agent_tools Kafka 异步上报入口）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func ReportAgentTools(msg []byte)`（DWARF：app/internal/pkg/kafka_reporter.ReportAgentTools([]uint8 msg)，void） |
| 源位 | /go/src/app/internal/pkg/kafka_reporter/reporter.go:29（DWARF） |
| 指令数 | 36（entry 0xdf1720，排他端 0xdf17b9，body 153B；function_master.function_size=160（=0xA0，pclntab 槽位口径 entry..next entry，含对齐填充），两口径并存） |
| 入边 | DB 入边 1 条 / 1 个直接调用方：0xdf5580 chat_service.(*service).Completions——补全主链路完成后异步上报 agent tools 使用记录 |
| 出边 | 4 条全 CALL_DIRECT：runtime.newobject(0x412380)@0xdf1744、runtime.newproc(0x448540)@0xdf1786、runtime.gcWriteBarrier1(0x473ca0)@0xdf1775、morestack_noctxt@0xdf17a0 |

## 语义（伪源码重建；反汇编直读，E2）
```go
func ReportAgentTools(msg []byte) {
    fn := struct{ F uintptr; X0 []byte }{F: ReportAgentTools.func1, X0: msg}
    // newobject(24B 闭包类型) @0xdf173d（类型描述符 0xfd7960）；fn.F=0xdf17c0 @0xdf1750；
    // fn.X0 = {array, len, cap} = msg @0xdf1782/0xdf1758/0xdf1761（含写屏障）
    go fn.X0 启动                                    // runtime.newproc(fn) @0xdf1786 —— go func1(msg)
}
```
- **fire-and-forget**：调用方（Completions 补全链路）仅派生 goroutine 后立即返回；上报结果不回传、无完成通知、无背压。
- 闭包按值捕获 msg 切片头（array/len/cap 三字），goroutine 与调用方共享底层数组——调用方此后若复用/修改该 []byte 底层数组将与 goroutine 竞争（本调用点 Completions 侧为构造后上送，推断级无写回）。
- goroutine 体（func1，reporter.go:30）执行：Infof 记录消息 → context.WithTimeout(Background, 5s) → getWriter().WriteMessages(ctx, Message{Value: msg}) → 成功 Info / 失败 Errorf，全程 defer recover 兜底——详见 FUNC-0xdf17c0。

## Go 专项（§4.2）
- **goroutine**：`go func(){...}(msg)` 编译为 newobject(闭包) + newproc；24B 闭包结构 {F uintptr; X0 []uint8}（DWARF 同形 noalg.struct 可参照，类型 0xfd7960）。
- 无 channel/defer/interface（本函数层）。

## 并发面
- **无界 goroutine 创建**：每调用一个 goroutine，无并发上限/队列/丢弃计数——高 QPS 补全流量下 goroutine 数量随并发线性增长；5s 超时+recover 仅兜单次上报错误。风险注记（吞吐/资源，非数据竞争）。
- 闭包共享 msg 底层数组的潜在竞争取决于调用方后续行为（未决 2），本函数自身无 P10 竞争候选。

## 未决问题
1. Completions 调用点传入的 msg 内容（JSON 形状：agent tools 使用记录）与其序列化函数不在本组，待 chat_service 批次登记。
2. 调用方是否在上送后复用 msg 底层数组（决定是否存在 slice 共享竞争）待 chat_service 侧核对。
3. 上报失败仅日志、无重试/死信——是否满足业务可靠性要求待业务侧确认。

## 证据分级
E1 DWARF 签名/源位；E2 asm 逐坐标（闭包构造/写屏障/newproc）；E3 DB 入边 1 条（Completions）+ 出边 4 条全 DETERMINED。
