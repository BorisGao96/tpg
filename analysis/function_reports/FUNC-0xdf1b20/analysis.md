# FUNC-0xdf1b20 — `kafka_reporter.getWriter.func1`（sync.Once 初始化体：Kafka Writer 构造）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getWriter.func1()`（闭包无捕获 `func(){ agentToolsWriter = &kafka.Writer{...} }`；DWARF：closure func(.context)） |
| 源位 | /go/src/app/internal/pkg/kafka_reporter/reporter.go:19（DWARF） |
| 指令数 | 46（entry 0xdf1b20，排他端 0xdf1bfe，body 222B；function_master.function_size=224（=0xE0，pclntab 槽位口径 entry..next entry，含对齐填充），两口径并存） |
| 入边 | DB 入边 0 条——经 sync.Once.doSlow 的 funcval 0x19c1280（.rodata→0xdf1b20 直读自证，getWriter @0xdf16e0 加载）调用 |
| 出边 | 5 条全 CALL_DIRECT：kafka-go.makeNetAddr(0xde1e40)@0xdf1b66、runtime.newobject(0x412380)@0xdf1b80、runtime.gcWriteBarrier1(0x473ca0)@0xdf1ba0、runtime.gcWriteBarrier2(0x473cc0)@0xdf1bd4、morestack_noctxt@0xdf1bf4 |

## 语义（伪源码重建；反汇编+DWARF+ELF 直读三方一致，E5）
```go
// reporter.go:19：agentToolsWriter = &kafka.Writer{ Addr: kafka.TCP("localhost:9092"), Topic: "llmsec_agent_tools", AllowAutoTopicCreation: true }
func getWriter.func1() {
    addr := kafka.makeNetAddr("tcp", []string{"localhost:9092"})
        // network="tcp"（0x10e937c,3B）；addresses=[1]string{0x10fc6e5,0xe}（ELF 直读 "localhost:9092" 14B）@0xdf1b32-0xdf1b48
        // CALL makeNetAddr @0xdf1b66 → net.Addr iface {tab,data} → [0x30]/[0x28]
    w := new(kafka.Writer)                              // newobject(296B 类型 0x10c23e0) @0xdf1b80
    w.Addr = addr                                       // [RAX]/[RAX+8] 存 iface @0xdf1b85-0xdf1bad（写屏障）
    w.Topic = "llmsec_agent_tools"                      // ptr 0x1101629 len 0x12（ELF 直读 18B 逐字）→ [RAX+0x10]/[RAX+0x18] @0xdf1bb9-0xdf1bc0
    w.AllowAutoTopicCreation = true                     // MOV byte [RAX+0xc0],0x1 @0xdf1bc4
    agentToolsWriter = w                                // 全局 0x2262b48 存储带 gcWriteBarrier2 @0xdf1bd4-0xdf1be7
}
```
- **kafka.Writer 字段偏移双证**：DWARF DIE 0x19f944（296B）：Addr@0、Topic@16、AllowAutoTopicCreation@192(0xc0)——与三处存储偏移逐一吻合。
- makeNetAddr 归一化 `tcp://localhost:9092` 为 net.Addr；AllowAutoTopicCreation=true 表示 broker 侧自动建 topic（llmsec_agent_tools 不存在时创建）。
- Writer 其余字段（Balancer/BatchSize/BatchTimeout/RequiredAcks/Async 等）全部零值默认——同步写、库默认均衡与批处理。

## Go 专项（§4.2）
- 无捕获闭包 → 8B 静态 funcval{code} @0x19c1280；仅Once初始化期单线程执行（doSlow 持锁内）。
- 两处写屏障（iface 字段 + 全局指针发布）。

## 并发面
- 执行期由 Once 串行化，单写者；发布后 agentToolsWriter 由 getWriter 经 Once happens-before 对所有调用方可见——无竞争。
- 无 P10 候选。

## 未决问题
1. broker 硬编码 `localhost:9092`（无配置来源/环境变量路径）——部署拓扑与配置恢复（P08）需注记：该地址为编译期常量，非 viper 配置消费点。
2. kafka-go 版本归 dependencies 表；Message.WriterData 字段佐证 v0.4.x 形态。
3. Async=false（默认）语义下 WriteMessages 同步等待 broker ack——与 5s ctx 超时共同决定上报延迟上界（推断级）。

## 证据分级
E1 ELF 直读（"tcp"/"localhost:9092"/"llmsec_agent_tools"、funcval 0x19c1280）+ DWARF（Writer 296B 字段表）+ symtab（agentToolsWriter 0x2262b48）；E2 asm 逐坐标；E3 DB 出边 5 条全 DETERMINED；E5 三方交叉。
