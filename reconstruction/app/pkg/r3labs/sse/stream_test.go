// P07-B30 交付轮测试面（stream.go 重建件语义测试，同包白盒以直达未导出字段）。
// 依据 P06-B16 冻结报告：FUNC-0xd313e0/0xd317a0（泵 select 四路分发/quit 清算/广播/deregister
// 删除/register+AutoReplay）、FUNC-0xd31560（订阅装配/原子计数/register 移交）、FUNC-0xd314c0/
// 0xd31520（Once 幂等关闭）。泵 goroutine 生命周期测试以无缓冲 register/deregister 交接 +
// 探针广播实现确定性时序（handoff 返回=泵已接收；探针收到=register case 体内 append 已完成），
// 杜绝轮询与 select 乱序竞态。
// 运行性披露：B30 轮声明未运行（P09 go.sum/DEP-082 阻塞口径）；B31 轮起单包测试实证可运行并
// 实际执行（`go test ./app/pkg/r3labs/sse/ -v`，2026-12-07）。首次实际运行暴露一处 B30 测试构造
// 缺陷并已修：TestStreamRunNoReplayWhenDisabled 误断言 len==1（未计入 awaitProbe 已消费探针，
// 正确期望 0）——实现零改动，见该例注记。
// 测试全部限 stdlib；不含凭据/内网地址（§12）。
package sse

import (
	"net/url"
	"sync"
	"sync/atomic"
	"testing"
	"time"
)

// newTestStream —— 构造装配完毕、泵未启动的 Stream。register/deregister 无缓冲：交接返回即泵已
// 接收（泵测试的同步原语）；event 缓冲 1 供探针；connection 缓冲大于广播数。
func newTestStream() *Stream {
	return &Stream{
		ID:         "test-stream",
		event:      make(chan *Event, 1),
		quit:       make(chan struct{}),
		register:   make(chan *Subscriber),
		deregister: make(chan *Subscriber),
	}
}

// awaitProbe —— 广播探针：发送 probe 并等待其出现在 sub.connection，证明泵已完成上一 case 体内
// 全部语句并再次进入广播（register→event 的跨 case 先后由此钉死）。
func awaitProbe(t *testing.T, str *Stream, sub *Subscriber) {
	t.Helper()
	probe := &Event{Comment: []byte("probe")}
	str.event <- probe
	select {
	case got := <-sub.connection:
		if got != probe {
			t.Fatal("probe delivered a different event")
		}
	case <-time.After(2 * time.Second):
		t.Fatal("probe not received in time")
	}
}

// addSubscriber 装配面（FUNC-0xd31560）：计数原子 +1、四字段装配、quit=deregister（func1 断开
// 信号路由前提）、isAutoStream 门控 removed、register 移交。
func TestAddSubscriberAssembly(t *testing.T) {
	str := &Stream{ // 本测试无泵，register 需带缓冲容纳 chansend1
		ID:         "test-stream",
		register:   make(chan *Subscriber, 8),
		deregister: make(chan *Subscriber, 8),
	}
	u, err := url.Parse("http://example.test/sse")
	if err != nil {
		t.Fatalf("url.Parse: %v", err)
	}
	sub := str.addSubscriber(7, u)
	if got := atomic.LoadInt32(&str.subscriberCount); got != 1 {
		t.Fatalf("subscriberCount = %d, want 1", got)
	}
	if sub.eventid != 7 {
		t.Fatalf("eventid = %d, want 7", sub.eventid)
	}
	if sub.quit != str.deregister {
		t.Fatal("sub.quit must alias str.deregister")
	}
	if cap(sub.connection) != 64 {
		t.Fatalf("connection buffer = %d, want 64", cap(sub.connection))
	}
	if sub.URL != u {
		t.Fatal("URL not carried")
	}
	if sub.removed != nil {
		t.Fatal("removed must be nil when isAutoStream is false")
	}
	select {
	case got := <-str.register:
		if got != sub {
			t.Fatal("register received a different subscriber")
		}
	default:
		t.Fatal("subscriber not handed to register channel")
	}

	str.isAutoStream = true
	sub2 := str.addSubscriber(0, nil)
	if sub2.removed == nil || cap(sub2.removed) != 1 {
		t.Fatalf("removed = %v (cap %d), want buffered chan struct{} cap 1", sub2.removed, cap(sub2.removed))
	}
}

// 订阅计数原子性（简报点名覆盖点）：并发 addSubscriber 的 +1 全为原子指令（@0xd31586 LOCK XADD），
// 32 goroutine 后计数恰为 32 且 register 队列含全部订阅者。
func TestAddSubscriberCountAtomic(t *testing.T) {
	str := &Stream{
		ID:         "test-stream",
		register:   make(chan *Subscriber, 32),
		deregister: make(chan *Subscriber, 32),
	}
	var wg sync.WaitGroup
	for i := 0; i < 32; i++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			str.addSubscriber(0, nil)
		}()
	}
	wg.Wait()
	if got := atomic.LoadInt32(&str.subscriberCount); got != 32 {
		t.Fatalf("subscriberCount = %d, want 32", got)
	}
	if n := len(str.register); n != 32 {
		t.Fatalf("queued registrations = %d, want 32", n)
	}
}

// 泵广播与 quit 清算（FUNC-0xd317a0 case1/case0）：register→append、event→全订阅者广播、
// close(quit)→逐订阅者关 connection+removed 信号→计数清零→subscribers 复位 [:0]→泵退出。
func TestStreamRunBroadcastAndQuitCleanup(t *testing.T) {
	str := newTestStream()
	str.run()
	sub := &Subscriber{connection: make(chan *Event, 8), removed: make(chan struct{}, 1)}
	str.register <- sub // 无缓冲交接：返回即泵已接收（append 进行中/即将完成）
	atomic.StoreInt32(&str.subscriberCount, 1)
	awaitProbe(t, str, sub) // 探针确认 append 已完成、广播通路就绪

	ev := &Event{Data: []byte("m")}
	str.event <- ev
	select {
	case got := <-sub.connection:
		if got != ev {
			t.Fatal("broadcast delivered a different event")
		}
	case <-time.After(2 * time.Second):
		t.Fatal("broadcast not received in time")
	}

	str.close() // FUNC-0xd314c0：Once 幂等；quit case 清算后泵退出
	select {
	case _, ok := <-sub.connection:
		if ok {
			t.Fatal("connection should be closed, not drained")
		}
	case <-time.After(2 * time.Second):
		t.Fatal("connection not closed in time")
	}
	select {
	case _, ok := <-sub.removed:
		if !ok {
			t.Fatal("removed should deliver buffered signal first")
		}
	case <-time.After(2 * time.Second):
		t.Fatal("removed signal not delivered in time")
	}
	if _, ok := <-sub.removed; ok {
		t.Fatal("removed should be closed after signal")
	}
	if got := atomic.LoadInt32(&str.subscriberCount); got != 0 {
		t.Fatalf("subscriberCount after quit = %d, want 0", got)
	}
	// Once 幂等：二次 close 不 panic（重复 close channel 的唯一防线）。
	str.close()
}

// deregister 清算（FUNC-0xd317a0 case2 命中路径）：计数 −1、关 connection、removed 信号+关闭、
// 切片删除、OnUnsubscribe 异步通知（带 ID 与 sub 实参）。
func TestStreamRunDeregisterRemovesAndNotifies(t *testing.T) {
	str := newTestStream()
	notify := make(chan string, 1)
	str.OnUnsubscribe = func(id string, s *Subscriber) {
		if s != nil {
			notify <- id
		}
	}
	str.run()
	sub := &Subscriber{connection: make(chan *Event, 8), removed: make(chan struct{}, 1)}
	str.register <- sub
	atomic.StoreInt32(&str.subscriberCount, 1)
	awaitProbe(t, str, sub) // 确认在册后再退订

	str.deregister <- sub
	select {
	case id := <-notify:
		if id != "test-stream" {
			t.Fatalf("OnUnsubscribe id = %q, want %q", id, "test-stream")
		}
	case <-time.After(2 * time.Second):
		t.Fatal("OnUnsubscribe not fired in time")
	}
	select {
	case _, ok := <-sub.connection:
		if ok {
			t.Fatal("connection should be closed")
		}
	case <-time.After(2 * time.Second):
		t.Fatal("connection not closed in time")
	}
	if _, ok := <-sub.removed; !ok {
		t.Fatal("removed signal missing")
	}
	if _, ok := <-sub.removed; ok {
		t.Fatal("removed should be closed after signal")
	}
	if got := atomic.LoadInt32(&str.subscriberCount); got != 0 {
		t.Fatalf("subscriberCount = %d, want 0", got)
	}
}

// 未在册退订仍触发 OnUnsubscribe（asm 直证观察项 ①：idx=-1 @0xd31ac0 JZ 直达 @0xd31cac）：
// 陌生订阅者的 deregister 不回退计数，但通知照发。
func TestStreamRunDeregisterUnknownStillNotifies(t *testing.T) {
	str := newTestStream()
	notify := make(chan *Subscriber, 1)
	str.OnUnsubscribe = func(id string, s *Subscriber) { notify <- s }
	str.run()

	stranger := &Subscriber{connection: make(chan *Event, 4)}
	str.deregister <- stranger
	select {
	case got := <-notify:
		if got != stranger {
			t.Fatal("OnUnsubscribe received a different subscriber")
		}
	case <-time.After(2 * time.Second):
		t.Fatal("OnUnsubscribe not fired for unknown subscriber")
	}
	if got := atomic.LoadInt32(&str.subscriberCount); got != 0 {
		t.Fatalf("subscriberCount must stay 0, got %d", got)
	}
}

// register + AutoReplay 补投（FUNC-0xd317a0 case3）：AutoReplay 门控 Eventlog.Replay @0xd319a4-0xd319b8。
func TestStreamRunAutoReplayOnRegister(t *testing.T) {
	str := newTestStream()
	str.AutoReplay = true
	str.Eventlog = EventLog{
		{ID: []byte("0"), Data: []byte("a")},
		{ID: []byte("1"), Data: []byte("b")},
	}
	str.run()
	sub := &Subscriber{eventid: 1, connection: make(chan *Event, 8)}
	str.register <- sub // 返回即泵已接收，Replay 在 case 体内同步执行
	select {
	case ev := <-sub.connection:
		if string(ev.ID) != "1" {
			t.Fatalf("replayed ID = %q, want %q", ev.ID, "1")
		}
	case <-time.After(2 * time.Second):
		t.Fatal("replay not delivered in time")
	}
	awaitProbe(t, str, sub) // Replay 已结束且仅投一条（eventid=1 只补 ID>=1 的事件）
}

// AutoReplay 关闭时 register 不补投（门控负路径 @0xd319a8 JZ 直回循环头）：
// 探针经 awaitProbe 钉死 register case 完成（探针本身已被消费），此后 connection 必须为空——
// 任何剩余事件即计划外重放。（B31 修测构造：B30 版误断言 len==1，未计入 awaitProbe 已消费探针，
// 首次实际运行即暴露——历史语境见文件头。）
func TestStreamRunNoReplayWhenDisabled(t *testing.T) {
	str := newTestStream()
	str.AutoReplay = false
	str.Eventlog = EventLog{{ID: []byte("0"), Data: []byte("a")}}
	str.run()
	sub := &Subscriber{eventid: 0, connection: make(chan *Event, 8)}
	str.register <- sub
	awaitProbe(t, str, sub)
	if n := len(sub.connection); n != 0 {
		t.Fatalf("events in connection = %d, want 0 (probe consumed by awaitProbe; extra event = unwanted replay)", n)
	}
}
