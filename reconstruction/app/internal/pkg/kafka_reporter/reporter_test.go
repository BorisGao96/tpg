// Behavior tests for the kafka_reporter package（P07-B28 交付轮，MOD-007 5 函数全量覆盖）。
// 语义依据（P06-B18 五件套）：
//
//	analysis/function_reports/FUNC-0xdf16c0（getWriter）、FUNC-0xdf1b20（getWriter.func1）、
//	FUNC-0xdf1720（ReportAgentTools）、FUNC-0xdf17c0（ReportAgentTools.func1）、
//	FUNC-0xdf1a40（ReportAgentTools.func1.1）/analysis.md
//
// 断言语义（asm/ELF 证据）：
//   - getWriter 单例（FUNC-0xdf16c0）：sync.Once 惰性初始化（fast 路径 done 读 @0xdf16cf）——
//     多次调用返回同一 *kafka.Writer 指针；Writer 字段 Topic="llmsec_agent_tools"
//     （0x1101629,18B ELF 逐字）、AllowAutoTopicCreation=true（[RAX+0xc0]=1 @0xdf1bc4）、
//     Addr 经 kafka.TCP（makeNetAddr("tcp",…) CALL 0xde1e40 @0xdf1b66）→ Network()=="tcp"
//     （0x10e937c,3B）且地址串含 "localhost:9092"（0x10fc6e5,14B ELF 逐字）；其余字段零值
//     默认（报告 E1 DWARF 全表比对：Async=false、MaxAttempts=0 等；E1 原列 Brokers 非
//     v0.4.47 Writer 字段，勘误随 ISSUE-P07-007，版本证据缺口另见 ISSUE-P07-002）。
//   - ReportAgentTools fire-and-forget（FUNC-0xdf1720）：newproc @0xdf1786 派生后立即 RET
//     @0xdf1790——调用即返回，上报在后台 goroutine；无 broker 环境下 WriteMessages 报错走
//     Errorf 路径（@0xdf1981），recover 兜底（func1.1）保证进程不因上报路径 panic 崩溃。
//   - func1.1 recover 分支（FUNC-0xdf1a40）：闭包已折叠进 goroutine 字面量，无独立入口，
//     且 panic→Error 转换需向 kafka-go 内部注入故障才能触发——全分支覆盖留 P10 隔离动态
//     验证；本测试以"调用返回+进程存活+writer 就绪"间接覆盖常态路径（gorecover 返回 nil
//     → TEST RAX JZ 直返 @0xdf1a60-0xdf1a63/0xdf1b05）与 goroutine 派生链完整性
//     （getWriter 在 goroutine 内被首次调用后 Once 完成初始化）。
//
// 运行环境注记：测试不要求 localhost:9092 存在 broker——无 broker 时走 Errorf 路径，
// 有 broker 时走 Info 路径（@0xdf19e1），两路均被 recover 语义覆盖，断言对两态均成立。
//
// §12 注记：本文件不含任何真实凭据/内网地址（localhost:9092 为 ELF 直读编译期常量）。
//
// 编译/运行验证：R4S（S-20261207-054）起经 b35harness 全依赖闭包副本真实运行（build/vet/
// test/-race 四跑全绿=本包交付以来首次编译与测试运行，ISSUE-P07-007 修复轮）；
// 仓库树内编译仍属 P09（go.sum 未生成+DEP-082 内网模块，既有 BLOCK 口径不变）。
package kafka_reporter

import (
	"strings"
	"testing"
	"time"
)

// TestGetWriterLazySingleton：sync.Once 惰性单例与 Writer 字段值（FUNC-0xdf16c0/FUNC-0xdf1b20）。
func TestGetWriterLazySingleton(t *testing.T) {
	w1 := getWriter()
	if w1 == nil {
		t.Fatal("getWriter() = nil, want a *kafka.Writer")
	}
	if w2 := getWriter(); w2 != w1 { // fast 路径第二次调用（done 已置位）返回同一实例
		t.Fatalf("getWriter() returned different pointers across calls: %p vs %p", w1, w2)
	}
	if got := w1.Topic; got != "llmsec_agent_tools" { // 0x1101629(18B) @0xdf1bb1-0xdf1bc0
		t.Fatalf("Writer.Topic = %q, want %q", got, "llmsec_agent_tools")
	}
	if !w1.AllowAutoTopicCreation { // MOV byte [RAX+0xc0],1 @0xdf1bc4
		t.Fatal("Writer.AllowAutoTopicCreation = false, want true")
	}
	if w1.Addr == nil { // makeNetAddr("tcp",…) CALL @0xdf1b66
		t.Fatal("Writer.Addr = nil, want a tcp net.Addr for localhost:9092")
	}
	if got := w1.Addr.Network(); got != "tcp" { // network "tcp" 0x10e937c(3B) @0xdf1b4d/0xdf1b54
		t.Fatalf("Writer.Addr.Network() = %q, want %q", got, "tcp")
	}
	if got := w1.Addr.String(); !strings.Contains(got, "localhost:9092") { // 地址 0x10fc6e5(14B)
		t.Fatalf("Writer.Addr.String() = %q, want it to contain %q", got, "localhost:9092")
	}
	// 其余字段零值默认（报告 E1：func1 未设置 Balancer/BatchSize/RequiredAcks/Async 等——
	// 全部为 DEP-046 v0.4.47 Writer 既有字段，writer.go 字段表逐项核对；E1 原列 Brokers
	// 非 v0.4.47 Writer 字段，勘误随 ISSUE-P07-007 登记，版本证据缺口另见 ISSUE-P07-002）
	if w1.Async {
		t.Fatal("Writer.Async = true, want zero value false (sync write, DWARF 全表比对)")
	}
	if w1.MaxAttempts != 0 {
		t.Fatalf("Writer.MaxAttempts = %d, want zero (asm 无写入，零值默认)", w1.MaxAttempts)
	}
}

// TestReportAgentToolsFireAndForget：异步派生语义（FUNC-0xdf1720）——调用即返回（fire-and-forget），
// 上报在后台 goroutine；无 broker 环境走 Errorf 路径、有 broker 走 Info 路径，两态均不得 panic
// 传出（func1.1 兜底）；goroutine 内首次 getWriter 后 Once 初始化完成。
func TestReportAgentToolsFireAndForget(t *testing.T) {
	done := make(chan struct{})
	go func() {
		ReportAgentTools([]byte(`{"tool":"demo"}`)) // 派生 goroutine 后立即返回，无完成信号
		close(done)
	}()
	select {
	case <-done:
	case <-time.After(5 * time.Second):
		t.Fatal("ReportAgentTools blocked; want fire-and-forget immediate return")
	}
	// 上报 goroutine 时序不受本测试控制（无完成回传）；给上界等待后测试进程仍存活，
	// 即证明后台 goroutine 未把 panic 传出进程（recover 兜底语义的间接断言）。
	time.Sleep(200 * time.Millisecond)
	if w := getWriter(); w == nil {
		t.Fatal("getWriter() = nil after ReportAgentTools, want the Once-initialized writer")
	}
}

// TestReportAgentToolsEmptyMessage：空/nil 消息边界——string(nil)==""（Infof %s 接空串）、
// Message{Value:nil}，仍 fire-and-forget 返回且不崩溃（FUNC-0xdf17c0 边界路径）。
func TestReportAgentToolsEmptyMessage(t *testing.T) {
	done := make(chan struct{})
	go func() {
		ReportAgentTools(nil)
		close(done)
	}()
	select {
	case <-done:
	case <-time.After(5 * time.Second):
		t.Fatal("ReportAgentTools(nil) blocked; want fire-and-forget immediate return")
	}
	time.Sleep(200 * time.Millisecond)
}

// TestReportAgentToolsConcurrent：并发派生冒烟——多 goroutine 同时进入 getWriter fast/slow
// 路径（sync.Once 串行化初始化，报告并发面「无竞争嫌疑」），所有观察者见同一 writer 指针。
func TestReportAgentToolsConcurrent(t *testing.T) {
	const n = 16
	done := make(chan struct{})
	for i := 0; i < n; i++ {
		go func() {
			ReportAgentTools([]byte(`{"tool":"conc"}`))
			done <- struct{}{}
		}()
	}
	for i := 0; i < n; i++ {
		select {
		case <-done:
		case <-time.After(5 * time.Second):
			t.Fatalf("ReportAgentTools call %d/%d blocked", i+1, n)
		}
	}
	time.Sleep(200 * time.Millisecond) // 等后台上报 goroutine 进入终态路径
	w1 := getWriter()
	for i := 0; i < n; i++ {
		if w := getWriter(); w != w1 {
			t.Fatalf("concurrent getWriter() observer %d saw a different pointer: %p vs %p", i, w, w1)
		}
	}
}
