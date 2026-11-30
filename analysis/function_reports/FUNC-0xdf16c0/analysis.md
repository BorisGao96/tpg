# FUNC-0xdf16c0 — `kafka_reporter.getWriter`（Kafka Writer 单例获取，sync.Once）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getWriter() *kafka.Writer`（DWARF：app/internal/pkg/kafka_reporter.getWriter() → *github.com/segmentio/kafka-go.Writer） |
| 源位 | /go/src/app/internal/pkg/kafka_reporter/reporter.go:18（DWARF） |
| 指令数 | 19（entry 0xdf16c0，排他端 0xdf1702，body 66B；function_master.function_size=96（=0x60，pclntab 槽位口径 entry..next entry，含对齐填充），两口径并存） |
| 入边 | DB 入边 1 条 / 1 个直接调用方：0xdf17c0 kafka_reporter.ReportAgentTools.func1（上报 goroutine 体 @0xdf18b0） |
| 出边 | 2 条全 CALL_DIRECT：sync.(*Once).doSlow(0x47f080)@0xdf16e7、morestack_noctxt@0xdf16f9 |

## 包级全局（symtab E1）
| 符号 | 地址 | 形状 |
|---|---|---|
| `kafka_reporter.once` | 0x22994c0（B） | `sync.Once`（fast 路径读 done 字 @0xdf16cf） |
| `kafka_reporter.agentToolsWriter` | 0x2262b48（B） | `*kafka.Writer`（296B 结构指针，DWARF DIE 0x19f944） |

## 语义（伪源码重建；反汇编直读，E2）
```go
func getWriter() *kafka.Writer {
    if once.done == 0 {                                   // MOV ECX,[0x22994c0]（done 为 Once 首字段 uint32）@0xdf16cf；!=0 → 0xdf16ec
        once.doSlow(&once, getWriter.func1)               // funcval 0x19c1280（.rodata→0xdf1b20，直读自证）LEA RBX @0xdf16e0；CALL doSlow @0xdf16e7
    }
    return agentToolsWriter                               // MOV RAX,[0x2262b48] @0xdf16ec
}
```
- 标准懒初始化单例：fast 路径原子性由 sync.Once 语义保证（done 读+doSlow 内 mutex/atomic），首次调用完成 Writer 构造（getWriter.func1：Addr="tcp"/"localhost:9092"、Topic="llmsec_agent_tools"、AllowAutoTopicCreation=true）。
- Writer 296B（DWARF）：Addr@0(net.Addr)、Topic@16、AllowAutoTopicCreation@192——与 func1 的存储偏移逐一吻合。

## Go 专项（§4.2）
- sync.Once 的 funcval 间接调用形态：静态闭包（无捕获）@0x19c1280。
- 返回的 *kafka.Writer 为全局共享，后续 WriteMessages 并发安全性由库内锁保证（kafka-go v0.4.x Writer 设计，推断级；Message 含 WriterData 字段佐证 v0.4 形态）。

## 并发面
- 无竞争嫌疑：Once 串行化初始化；agentToolsWriter 读发生在 Once done 之后（happens-before 由 Once 内部 mutex/atomic 建立）。
- 无 P10 候选。

## 未决问题
1. kafka-go 具体版本号归 dependencies 表（DEP 登记）；本报告仅按 DWARF 结构（Writer 296B/Message 152B 含 WriterData）佐证 v0.4.x 形态。
2. Writer 的 Balancer/Transport 等其余字段为零值默认（func1 未设置），分区策略为库默认（RoundRobin 推断级）。

## 证据分级
E1 symtab（once/agentToolsWriter）+ ELF .rodata funcval 直读；E2 asm 逐坐标；E3 DB 入边 1（唯一调用方 func1）；E5 DWARF Writer 字段表 × func1 存储偏移交叉。
