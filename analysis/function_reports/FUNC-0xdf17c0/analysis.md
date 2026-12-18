# FUNC-0xdf17c0 — `kafka_reporter.ReportAgentTools.func1`（上报 goroutine 体：5s 超时写 Kafka）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func ReportAgentTools.func1()`（闭包 `func(msg []byte)`；DWARF：closure func(.context)，捕获 X0 []uint8） |
| 源位 | /go/src/app/internal/pkg/kafka_reporter/reporter.go:30（DWARF） |
| 指令数 | 119（entry 0xdf17c0，排他端 0xdf1a2a，body 618B；function_master.function_size=640（=0x280，pclntab 槽位口径 entry..next entry，含对齐填充），两口径并存） |
| 入边 | DB 入边 0 条——经 ReportAgentTools 的 newproc funcval（0xdf1750 写入闭包 F 字段）启动 |
| 出边 | 15 条 / 12 个被调方全 CALL_DIRECT：runtime.slicebytetostring/convTstring、context.WithTimeout(0x53ea60)、zap.S×3、zap.(*SugaredLogger).Infof(0xad4ce0)/Info(0xad4940)/Errorf(0xad4e20)、getWriter(0xdf16c0)、kafka-go.(*Writer).WriteMessages(0xdec880)、ReportAgentTools.func1.1(0xdf1a40)×2（两出口 defer 执行点）、runtime.duffzero_00474379、morestack |

## 语义（伪源码重建；反汇编+DWARF+ELF 直读三方一致，E5）
```go
func ReportAgentTools.func1() {  // 捕获 msg（闭包 ctx：[RDX+8]=array、[RDX+0x10]=len、[RDX+0x18]=cap → [0x58]/[0x38]/[0x40] @0xdf17eb-0xdf1801）
    defer func1_1()              // funcval 0x19c1278（.rodata→0xdf1a40，直读自证）入栈 [0x128] @0xdf180d；deferBits [0x37] bit0=1 @0xdf1815
    zap.S().Infof("kafka write agent_tools, topic=llmsec_agent_tools, msg=%s", string(msg))
        // slicebytetostring @0xdf1836 → convTstring @0xdf1840；格式串 0x112f172 len0x39（ELF 直读 57B 逐字）；CALL Infof @0xdf1877
    ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
        // parent = {itab 0x1b007b0(go:itab.context.backgroundCtx,context.Context), data 0x2298dc0(zerobase)} @0xdf187c/0xdf1883；5e9 ns @0xdf188a；CALL @0xdf1894（S-20261218-004/P09-B61 勘误：v1 两址互换标注（误书 itab 0x2298dc0/zerobase 0x1b007b0）；nm symtab 独立复核 0x1b007b0=go:itab.context.backgroundCtx,context.Context、0x2298dc0=runtime.zerobase 8B，asm LEA RAX←0x1b007b0（itab 槽 @0xdf187c）/LEA RBX←0x2298dc0（数据槽 @0xdf1883）同向；ISSUE-P06-062）
        // 结果：ctx={tab, data} → [0x70]/[0x68]；cancel funcval → [0x120] @0xdf18a3；deferBits [0x37]=3 @0xdf18ab（两 defer 均激活，LIFO：cancel 先跑）
    defer cancel()               // 开放式 defer：出口 CALL R9 经 [0x120] @0xdf1996/0xdf19f6；deferBits 回写 @0xdf1986/0xdf19e6
    w := getWriter()             // CALL 0xdf16c0 @0xdf18b0 → *kafka.Writer
    m := kafka.Message{Value: msg}
        // Message 152B @栈 [0x88..0x120)：头部 16B 清零 MOVUPS [0x88] @0xdf18b5 + duffzero [0x90,0x120) @0xdf18d4（entry 0x474379 = 跳过前 48B 的 duffzero 入口，实测 [RDI+0x30,RDI+0xC0)）；随后 Value{array,len,cap}=msg 存 [0xc8]/[0xd0]/[0xd8] @0xdf18f7/0xdf18dd/0xdf18ea（= Message+0x40 Value 字段，DWARF DIE 0x19cc10：Topic@0/Partition@16/Offset@24/HighWaterMark@32/Key@40/Value@64/Headers@88/WriterData@112/Time@128）
    err := w.WriteMessages(ctx, m)   // RDI=&m（LEA [0x88]）len/cap=1 @0xdf190e-0xdf191b；CALL 0xdec880 @0xdf1920
    if err != nil {                  // TEST RAX @0xdf1925
        zap.S().Errorf("kafka write agent_tools failed, err=%v", err)   // 格式串 0x111d94c len0x26（ELF 直读 38B）；err iface→any @0xdf1943-0xdf1956；CALL Errorf @0xdf1981
    } else {
        zap.S().Info("kafka write agent_tools success")                 // gostr 0x1af5a40（ELF 直读 31B）；CALL Info @0xdf19e1
    }
    // 两出口：defer cancel() → defer func1_1()（CALL 0xdf1a40 @0xdf19a0/0xdf1a00），ADD RSP,0x130; RET
}
```
- **Broker/Topic 语义**：写入 `localhost:9092` 的 topic `llmsec_agent_tools`（常量由 getWriter.func1 设置，见 FUNC-0xdf1b20）；Message 仅设 Value（payload=原始 msg []byte），Topic 留空走 Writer 默认 topic，Key 空（无分区键）。
- **Infof 的 msg=%s 为明文记录**：消息全文进日志（若 msg 含敏感内容存在日志泄露面，风险注记）。

## Go 专项（§4.2）
- **defer（开放式）**：两个 defer 以 deferBits 栈字节 [0x37]（0→1→3→…→0）管理，LIFO 执行：cancel → recover 闭包；两出口（err/成功）各自内联执行序列（0xdf1986-0xdf19a0 / 0xdf19e6-0xdf1a00）。
- **context**：WithTimeout(context.Background(), 5s)——goroutine 泄漏上界 5 秒；cancel funcval 存 [0x120]，恰好位于 duffzero 区 [0x90,0x120) 开区间端点之外（存活正确性由坐标直接证明）。
- 无 channel/panic（panic 由 func1.1 recover）。

## 并发面
- Writer 共享并发：多 goroutine 同时 WriteMessages 由 kafka-go Writer 内部锁串行化（推断级，库设计）。
- 每消息独立 ctx/Message/goroutine——无跨消息共享可变栈数据。
- 无 P10 竞争候选（库内并发安全性依赖）。

## 未决问题
1. WriteMessages 内部（0xdec880）超时/重试/batch 语义归 kafka-go 库层（THIRD_PARTY），不展开。
2. msg 明文入日志的合规性（是否需脱敏）待业务侧确认。
3. WriteTimeout/RequiredAcks 等 Writer 字段全部零值默认，行为基线待动态验证（隔离环境）。

## 证据分级
E1 ELF 直读（格式串 57B/38B、success 串 31B、funcval 0x19c1278）+ DWARF（Message 152B 字段表、backgroundCtx）；E2 asm 逐坐标（含 duffzero 入口算术实测）；E3 DB 出边 15 条全 DETERMINED；E5 DWARF×ELF×asm 三方交叉。
