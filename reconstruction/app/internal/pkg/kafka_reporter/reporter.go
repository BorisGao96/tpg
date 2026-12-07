// Reconstruction of app/internal/pkg/kafka_reporter — MOD-007（P07-B28 交付轮，5 函数全量，零占位零偏差）。
// 语义依据（P06-B18 五件套，逐函数坐标见函数头注释；报告面冻结于 R01；函数头 R-state 随登记态推进至 R06（R4S 同类勘误轮统一））：
//
//	analysis/function_reports/FUNC-0xdf16c0, FUNC-0xdf1b20, FUNC-0xdf1720, FUNC-0xdf17c0,
//	FUNC-0xdf1a40/{analysis.md,disassembly.asm,metadata.json,evidence.json,pseudocode_ghidra.c}
//
// 函数映射（DWARF id → 源码折叠关系；func1/func1.1 为内联闭包，不设顶层函数）：
//
//	getWriter        reporter.go:18（FUNC-0xdf16c0，19 指令/96B 槽位）— sync.Once 惰性单例
//	getWriter.func1  reporter.go:19（FUNC-0xdf1b20，46 指令/224B）— Once 初始化体，折叠为
//	                 once.Do 内联闭包（无捕获静态 funcval 0x19c1280 形态保持）
//	ReportAgentTools reporter.go:29（FUNC-0xdf1720，36 指令/160B）— fire-and-forget 异步上报入口
//	ReportAgentTools.func1   reporter.go:30（FUNC-0xdf17c0，119 指令/640B）— goroutine 体，
//	                 折叠为 go func(){}() 字面量（按值捕获 msg 切片头，闭包 ctx 布局同 asm）
//	ReportAgentTools.func1.1 reporter.go:31（FUNC-0xdf1a40，48 指令/224B）— recover 兜底闭包，
//	                 折叠为 goroutine 体首行 defer func(){}() 字面量
//
// 行为偏差：无（零偏差忠实重建；defer 注册顺序、常量、字段值、格式串全部以 asm 坐标与 ELF 直读
// 为准——Infof/Errorf 格式串、成功串、panic 前缀、network/broker/topic 七常量已对 ELF 逐字复核）。
// 编译器样板（morestack_noctxt 0x471de0/0x471d40 栈扩分支、写屏障检查 CMP [0x22995e0] 双路、
// 闭包 g._panic 栈修正）由 Go 源级 defer/goroutine/写屏障语义天然涵盖，不逐条复刻（沿 MOD-008
// func4 先例）。
// 唯一源码级折叠：kafka-go 未导出 makeNetAddr("tcp",…)（CALL 0xde1e40 @0xdf1b66）以公开 API
// kafka.TCP("localhost:9092") 表达（AGENTS.md §1 不复制第三方源码，沿 MOD-008 Option 闭包
// 折叠先例；TCP 即 makeNetAddr 固定 network="tcp" 的导出形态，语义恒等）。
//
// 依赖（版本以 reconstruction/go.mod 登记为准）：github.com/segmentio/kafka-go v0.4.47（DEP-046）、
// go.uber.org/zap v1.24.0（DEP-068）；标准库 context/sync/time/runtime/debug。
//
// §12 注记：localhost:9092 为 ELF 直读编译期常量（0x10fc6e5,14B，getWriter.func1 asm 直读，
// 非凭据/内网域名，报告未决 1 已注明无配置读取路径）；本文件不含任何真实凭据/内网地址。
package kafka_reporter

import (
	"context"
	"runtime/debug"
	"sync"
	"time"

	"github.com/segmentio/kafka-go" // DEP-046 v0.4.47
	"go.uber.org/zap"               // DEP-068 v1.24.0
)

var (
	once             sync.Once     // kafka_reporter.once @0x22994c0（symtab B；BSS 零初始化，fast 路径直读 done 首字段）
	agentToolsWriter *kafka.Writer // kafka_reporter.agentToolsWriter @0x2262b48（BSS；296B 结构指针，DWARF DIE 0x19f944）
)

// Reconstruction of FUNC-0xdf16c0 (P06-B18) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// reporter.go:18。kafka.Writer 惰性单例（19 指令）：sync.Once fast 路径读 done（MOV ECX,
// [0x22994c0] @0xdf16cf，TEST/JNZ @0xdf16d5-0xdf16d7）→ 零时经静态 funcval 0x19c1280 进
// doSlow（LEA RBX,[0x19c1280] @0xdf16e0；CALL sync.(*Once).doSlow 0x47f080 @0xdf16e7；
// funcval ELF 直读内容=0xdf1b20 自证，即下方 once.Do 闭包）→ 返回全局 agentToolsWriter
// （MOV RAX,[0x2262b48] @0xdf16ec）。happens-before 由 Once 内部 mutex/atomic 建立，无竞争
// 嫌疑；唯一调用方 ReportAgentTools.func1（DB 入边 1）。
func getWriter() *kafka.Writer {
	once.Do(func() { // fast 路径 done 读 @0xdf16cf；慢路径 doSlow CALL @0xdf16e7
		// Reconstruction of FUNC-0xdf1b20 (P06-B18) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
		// reporter.go:19（Once 初始化体，46 指令）：makeNetAddr("tcp",["localhost:9092"])
		// （network 0x10e937c,3B @0xdf1b4d/0xdf1b54；地址 0x10fc6e5,0xe @0xdf1b41/0xdf1b48；
		// CALL 0xde1e40 @0xdf1b66——未导出，公开 API 形态 kafka.TCP）→ newobject(Writer 296B
		// 类型 0x10c23e0) @0xdf1b80 → Addr 存 [RAX]/[RAX+8]（iface 写入 @0xdf1b85/0xdf1b8a +
		// gcWriteBarrier1 CALL @0xdf1ba0，数据字 @0xdf1bad）
		// → Topic 存 [RAX+0x10]/[RAX+0x18]（ptr 0x1101629 len 0x12，ELF 18B 逐字；len 先于
		// ptr 为调度序）@0xdf1bb1-0xdf1bc0 → AllowAutoTopicCreation 存 [RAX+0xc0]=1 @0xdf1bc4
		// → 发布全局 [0x2262b48]（gcWriteBarrier2 @0xdf1bd4）@0xdf1be7。字段偏移与 DWARF
		// DIE 0x19f944（Addr@0/Topic@16/AllowAutoTopicCreation@192）逐一吻合；其余 Writer
		// 字段（Balancer/BatchSize/RequiredAcks/Async 等）零值默认（DWARF 全表比对）。
		agentToolsWriter = &kafka.Writer{
			Addr:                   kafka.TCP("localhost:9092"), // makeNetAddr("tcp",…) CALL @0xdf1b66；Addr@+0
			Topic:                  "llmsec_agent_tools",        // 0x1101629(18B) @0xdf1bb1-0xdf1bc0；Topic@+16
			AllowAutoTopicCreation: true,                        // MOV byte [RAX+0xc0],1 @0xdf1bc4；+192
		}
	})
	return agentToolsWriter // @0xdf16ec
}

// Reconstruction of FUNC-0xdf1720 (P06-B18) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// reporter.go:29。agent_tools 异步上报入口（36 指令，唯一调用方 chat_service.(*service).
// Completions @0xdf5580，补全主链路完成后上报）：newobject(24B 闭包 0xfd7960) @0xdf1744
// → F=0xdf17c0 @0xdf1750、X0={array,len,cap}=msg（+0x8/+0x10/+0x18 @0xdf1782/0xdf1758/
// 0xdf1761，含 gcWriteBarrier1 @0xdf1775）→ runtime.newproc @0xdf1786——源码级为 go 字面量
// 按值捕获 msg（goroutine 与调用方共享底层数组，调用方复用与否待 chat_service 批次核对，
// 报告未决 2）。fire-and-forget：调用即返回（ADD RSP/RET @0xdf178b-0xdf1790），无完成回传/
// 背压/重试，每调用一个 goroutine 无界创建（吞吐/资源风险注记，报告并发面）。
func ReportAgentTools(msg []byte) {
	go func() { // 闭包 24B {F=0xdf17c0; X0=msg} @0xdf173d-0xdf1782；newproc @0xdf1786
		// Reconstruction of FUNC-0xdf17c0 (P06-B18) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
		// reporter.go:30（goroutine 体，119 指令；捕获 msg 经闭包 ctx [RDX+8/0x10/0x18] →
		// 栈 [0x58]/[0x38]/[0x40] @0xdf17eb-0xdf1801）。defer 注册顺序=源码顺序：recover
		// 闭包先（funcval 0x19c1278 @0xdf180d、deferBits=1 @0xdf1815）、cancel 后
		// （deferBits=3 @0xdf18ab）——双出口 LIFO：cancel（CALL R9 经 [0x120]
		// @0xdf1996/0xdf19f6）先于 recover（CALL 0xdf1a40 @0xdf19a0/0xdf1a00）。
		//
		// Reconstruction of FUNC-0xdf1a40 (P06-B18) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
		// reporter.go:31（recover 兜底，48 指令）：gorecover（argp LEA [RSP+0x78]
		// @0xdf1a52-0xdf1a57）→ iface tab 为 0 直返 @0xdf1a60-0xdf1a63；非空时 zap.S()
		// （CALL 0xad1580 @0xdf1a73）后三实参 Error @0xdf1b00：前缀 gostr 0x1af1c60
		// （0x1101ff9,19B ELF 逐字）、recovered 值 iface 原样透传、string(debug.Stack())
		// （debug.Stack CALL 0xab4100 @0xdf1a80 + slicebytetostring/convTstring
		// @0xdf1ad1/0xdf1ad6）——goroutine 级 panic 防线，吞掉后消息丢失（无重试/死信，
		// 与入口未决 3 同源）。
		defer func() {
			if err := recover(); err != nil { // TEST RAX @0xdf1a60；gorecover @0xdf1a57
				zap.S().Error("panic recover. err:", err, string(debug.Stack())) // 3 实参 CALL 0xad4a40 @0xdf1b00；前缀 0x1101ff9(19B)
			}
		}()
		zap.S().Infof("kafka write agent_tools, topic=llmsec_agent_tools, msg=%s", string(msg)) // zap.S CALL @0xdf181a；格式串 0x112f172,0x39(57B) ELF 逐字；string(msg)=slicebytetostring @0xdf1836+convTstring @0xdf1840；CALL Infof 0xad4ce0 @0xdf1877（msg 明文入日志，报告风险注记）
		ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)                 // backgroundCtx itab 0x1b007b0/zerobase 0x2298dc0 @0xdf187c-0xdf1883；0x12a05f200=5e9ns @0xdf188a；CALL 0x53ea60 @0xdf1894
		defer cancel()                                                                          // deferBits 1→3 @0xdf18ab；出口经 cancel funcval [0x120] @0xdf1996/0xdf19f6
		w := getWriter()                                                                        // CALL 0xdf16c0 @0xdf18b0
		if err := w.WriteMessages(ctx, kafka.Message{Value: msg}); err != nil {                 // 单个栈上 Message（152B 头清零 @0xdf18b5+duffzero 0x474379 @0xdf18d4）仅设 Value@+0x40（[0xc8]/[0xd0]/[0xd8]=msg @0xdf18f7/0xdf18dd/0xdf18ea，DWARF DIE 0x19cc10）；变长槽 RDI=&Message(0x88rsp @0xdf190e)+len/cap=1（$0x1 @0xdf1916/0xdf191b）；CALL 0xdec880 @0xdf1920；TEST RAX/JZ @0xdf1925-0xdf1928——R4S 勘误：B28 误作 []kafka.Message{…} 切面字面量（变长 ...Message 单实参形态编译不过，ISSUE-P07-007）
			zap.S().Errorf("kafka write agent_tools failed, err=%v", err) // zap.S CALL @0xdf1938；格式串 0x111d94c,0x26(38B) ELF 逐字；err iface→any @0xdf1943-0xdf1956；CALL 0xad4e20 @0xdf1981
		} else {
			zap.S().Info("kafka write agent_tools success") // zap.S CALL @0xdf19ae；gostr 0x1af5a40(31B) ELF 逐字；CALL 0xad4940 @0xdf19e1
		}
	}()
}
