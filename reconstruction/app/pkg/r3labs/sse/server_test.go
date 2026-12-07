// P07-B31 交付轮测试面（server.go 12 函数收官重建件语义测试，同包白盒）。
// 依据 P06-B16 冻结报告：FUNC-0xd30760/0xd308c0（Close+defer 包装器）、FUNC-0xd30920/0xd30c80
// （CreateStream 幂等注册+配置拷贝+泵启动+defer 包装器）、FUNC-0xd30ce0/0xd30e20（RemoveStream
// 存在才关+删）、FUNC-0xd30e80（StreamExists 委托）、FUNC-0xd30ee0（Publish 阻塞双 select、void
// 签名裁定见 server.go 文件头）、FUNC-0xd31040（TryPublish selectnbsend 特化）、FUNC-0xd31100/
// 0xd31220（getStream 内联读锁+defer RUnlock）、FUNC-0xd31280（process 就地 base64）。
//
// 运行性披露：B31 轮起单包测试实证可运行（主会话亲测先行；go.sum 未生成 + DEP-082 私有源对
// 全模块构建的阻塞不变；注：包测试实际解析 backoff.v1+x/net 两依赖——server/client 侧类型与
// client.go 的依赖面即其来由，并非不触依赖解析）。本轮实际运行记录：
//
//	go test ./app/pkg/r3labs/sse/ -v          （B31 交付轮，2026-12-07）
//	go test ./app/pkg/r3labs/sse/ -race -v    （并发冒烟例启用竞态检测，gcc 可用已实证）
//
// 通过/失败计数以交付报告登记面为准（impl 代理随运行输出回填）。
//
// 测试全部限 stdlib；不含凭据/内网地址（§12）。
package sse

import (
	"encoding/base64"
	"fmt"
	"net/url"
	"sync"
	"sync/atomic"
	"testing"
	"time"
)

// newTestServer —— 预初始化注册表的零值 Server（DWARF：streams 为非导出字段且本模块无构造器，
// 零值 Server 走 CreateStream 会在 mapassign 上 nil map panic——与原二进制行为一致，mapassign
// nil map 在原实现同样 panic；测试属同包白盒，可预置注册表）。
func newTestServer() *Server {
	return &Server{streams: map[string]*Stream{}}
}

// CreateStream：注册表登记 + 服务器配置拷贝（BufferSize→event 缓冲、AutoReplay/AutoStream/
// OnSubscribe/OnUnsubscribe，asm @0xd309ee-0xd30ac5）+ 泵 goroutine 启动（BufferSize=0 下
// TryPublish 需泵在 select 中就绪接收，泵未运行则恒 false——活性探针）。
func TestCreateStreamRegistersCopiesConfigAndRunsPump(t *testing.T) {
	srv := newTestServer()
	srv.BufferSize = 0 // 无缓冲 event 通道：泵活性由 TryPublish 成败直接反映
	srv.AutoReplay = true
	srv.AutoStream = true
	srv.OnSubscribe = func(string, *Subscriber) {}
	srv.OnUnsubscribe = func(string, *Subscriber) {}
	str := srv.CreateStream("cfg")
	if str.ID != "cfg" {
		t.Fatalf("ID = %q, want %q", str.ID, "cfg")
	}
	if cap(str.event) != 0 {
		t.Fatalf("event buffer cap = %d, want 0 (BufferSize)", cap(str.event))
	}
	if !str.AutoReplay || !str.isAutoStream {
		t.Fatalf("AutoReplay/isAutoStream not copied: %v/%v", str.AutoReplay, str.isAutoStream)
	}
	if str.OnSubscribe == nil || str.OnUnsubscribe == nil {
		t.Fatal("OnSubscribe/OnUnsubscribe not copied")
	}
	if str.register == nil || str.deregister == nil || str.quit == nil {
		t.Fatal("channels not created")
	}
	deadline := time.Now().Add(2 * time.Second)
	for {
		if srv.TryPublish("cfg", &Event{Data: []byte("probe")}) {
			break // 泵在 select 中消费成功=泵 goroutine 存活
		}
		if time.Now().After(deadline) {
			t.Fatal("pump not consuming events (TryPublish never succeeded)")
		}
		time.Sleep(time.Millisecond)
	}
	if got := srv.getStream("cfg"); got != str {
		t.Fatalf("registry lookup = %p, want %p", got, str)
	}
}

// CreateStream 幂等：同名流已存在直接返回现存流（asm 已存在路径 @0xd30be1-0xd30c09 重查表返回，
// 不重建不重启泵）。
func TestCreateStreamIsIdempotent(t *testing.T) {
	srv := newTestServer()
	first := srv.CreateStream("dup")
	second := srv.CreateStream("dup")
	if first != second {
		t.Fatalf("CreateStream must return the existing stream: first=%p second=%p", first, second)
	}
	if len(srv.streams) != 1 {
		t.Fatalf("registry size = %d, want 1", len(srv.streams))
	}
}

// getStream 读锁查询 / StreamExists 委托 / RemoveStream 存在才关+删、不存在静默。
func TestGetStreamStreamExistsAndRemoveStream(t *testing.T) {
	srv := newTestServer()
	if srv.getStream("nope") != nil {
		t.Fatal("getStream on empty registry must return nil")
	}
	if srv.StreamExists("nope") {
		t.Fatal("StreamExists on empty registry must be false")
	}
	str := srv.CreateStream("live")
	if got := srv.getStream("live"); got != str {
		t.Fatalf("getStream = %p, want %p", got, str)
	}
	if !srv.StreamExists("live") {
		t.Fatal("StreamExists(live) = false, want true")
	}
	srv.RemoveStream("ghost") // 不存在：静默返回（asm @0xd30d6f JZ 直落 defer 运行点）
	if got := srv.getStream("ghost"); got != nil {
		t.Fatalf("RemoveStream(ghost) must be a no-op, got %p", got)
	}
	srv.RemoveStream("live")
	if srv.getStream("live") != nil {
		t.Fatal("RemoveStream must delete the registry entry")
	}
	select {
	case <-str.quit:
	default:
		t.Fatal("RemoveStream must close the stream quit channel")
	}
}

// Stream.close 的 quitOnce 幂等闸：重复 close 不二次 close channel（否则 panic）。
func TestStreamCloseIsIdempotentViaQuitOnce(t *testing.T) {
	srv := newTestServer()
	str := srv.CreateStream("once")
	str.close()
	str.close() // 第二次经 quitOnce 快路径直返（asm @0xd314e7 done 读）
	select {
	case <-str.quit:
	default:
		t.Fatal("quit must be closed after first close()")
	}
}

// Publish：事件对象原指针投递（process 返回同一 *Event，泵广播同一指针——channel 交接所有权）。
func TestPublishDeliversEventToSubscriber(t *testing.T) {
	srv := newTestServer()
	srv.BufferSize = 8
	str := srv.CreateStream("pub")
	sub := str.addSubscriber(0, &url.URL{Path: "/pub"})
	got := make(chan *Event, 1)
	go func() {
		ev, ok := <-sub.connection
		if ok {
			got <- ev
		}
	}()
	sent := &Event{Data: []byte("payload")}
	deadline := time.Now().Add(2 * time.Second)
	for {
		srv.Publish("pub", sent) // pump 未及时 append 订阅者时事件被丢弃——重投自愈
		select {
		case ev := <-got:
			if ev != sent {
				t.Fatalf("delivered pointer %p, want same object %p", ev, sent)
			}
			if string(ev.Data) != "payload" {
				t.Fatalf("Data = %q, want %q", ev.Data, "payload")
			}
			return
		default:
		}
		if time.Now().After(deadline) {
			t.Fatal("event not delivered in time")
		}
		time.Sleep(time.Millisecond)
	}
}

// Publish：EncodeBase64 开启时 process 就地编码后投递（订阅者收到 base64 文本）。
func TestPublishAppliesBase64WhenEnabled(t *testing.T) {
	srv := newTestServer()
	srv.BufferSize = 8
	srv.EncodeBase64 = true
	str := srv.CreateStream("b64")
	sub := str.addSubscriber(0, &url.URL{Path: "/b64"})
	got := make(chan *Event, 1)
	go func() {
		ev, ok := <-sub.connection
		if ok {
			got <- ev
		}
	}()
	want := []byte(base64.StdEncoding.EncodeToString([]byte("hi")))
	deadline := time.Now().Add(2 * time.Second)
	for {
		srv.Publish("b64", &Event{Data: []byte("hi")})
		select {
		case ev := <-got:
			if string(ev.Data) != string(want) {
				t.Fatalf("Data = %q, want base64 %q", ev.Data, want)
			}
			return
		default:
		}
		if time.Now().After(deadline) {
			t.Fatal("event not delivered in time")
		}
		time.Sleep(time.Millisecond)
	}
}

// Publish：流不存在为无副作用 no-op（void 签名裁定下的死 Errorf 分支——不投递、不动注册表、
// 不 panic；返回值被本构建全部调用方弃置）。
func TestPublishUnknownStreamIsNoop(t *testing.T) {
	srv := newTestServer()
	srv.Publish("ghost", &Event{Data: []byte("x")})
	if len(srv.streams) != 0 {
		t.Fatalf("registry size = %d, want 0", len(srv.streams))
	}
}

// Publish：流已关（quit closed）时 select quit 分支解除阻塞放弃投递——不挂死（背压逃逸口）。
func TestPublishUnblocksWhenStreamClosed(t *testing.T) {
	srv := newTestServer()
	str := srv.CreateStream("dead")
	str.close()
	done := make(chan struct{})
	go func() {
		srv.Publish("dead", &Event{Data: []byte("x")})
		close(done)
	}()
	select {
	case <-done:
	case <-time.After(2 * time.Second):
		t.Fatal("Publish blocked on closed stream (quit branch not taken)")
	}
}

// TryPublish：编译器特化 selectnbsend 的源级形态——空缓冲入队 true、满且无接收者 false、
// 流不存在 false。用未 run 泵的字面量 Stream 钉死确定性行为（不受泵消费时序干扰）。
func TestTryPublishDeterministic(t *testing.T) {
	srv := newTestServer()
	str := &Stream{event: make(chan *Event, 1), quit: make(chan struct{})}
	srv.streams["t"] = str
	if !srv.TryPublish("t", &Event{Data: []byte("a")}) {
		t.Fatal("first TryPublish into empty buffer must return true")
	}
	if srv.TryPublish("t", &Event{Data: []byte("b")}) {
		t.Fatal("TryPublish into full buffer with no receiver must return false")
	}
	if srv.TryPublish("missing", &Event{Data: []byte("c")}) {
		t.Fatal("TryPublish on unknown stream must return false")
	}
}

// process：EncodeBase64 关闭直通原对象；开启就地编码并返回同一 *Event 指针（订阅者与调用方
// 共享同一对象——并发复用同一 *Event 的竞争面为 FUNC-0xd30ee0 报告未决 2，P10 候选）。
func TestProcessEncodesDataInPlaceAndReturnsSameEvent(t *testing.T) {
	plain := &Server{}
	ev := &Event{Data: []byte("raw")}
	if got := plain.process(ev); got != ev {
		t.Fatalf("process must return the same event: got %p want %p", got, ev)
	}
	if string(ev.Data) != "raw" {
		t.Fatalf("Data mutated with EncodeBase64 off: %q", ev.Data)
	}
	b64 := &Server{EncodeBase64: true}
	ev2 := &Event{Data: []byte("raw")}
	got := b64.process(ev2)
	if got != ev2 {
		t.Fatalf("process must return the same event: got %p want %p", got, ev2)
	}
	if want := base64.StdEncoding.EncodeToString([]byte("raw")); string(ev2.Data) != want {
		t.Fatalf("Data = %q, want %q", ev2.Data, want)
	}
}

// Close：全流关闭 + 注册表清空 + 重复 Close 静默（注册表已空，遍历零次）。
func TestCloseClearsRegistryAndClosesEveryStream(t *testing.T) {
	srv := newTestServer()
	s1 := srv.CreateStream("c1")
	s2 := srv.CreateStream("c2")
	srv.Close()
	if len(srv.streams) != 0 {
		t.Fatalf("registry size after Close = %d, want 0", len(srv.streams))
	}
	for i, str := range []*Stream{s1, s2} {
		select {
		case <-str.quit:
		default:
			t.Fatalf("stream %d quit not closed by Close()", i)
		}
	}
	srv.Close() // 二次 Close：注册表已空，静默无 panic
}

// 锁并发冒烟：写者（CreateStream/RemoveStream/Close 语义路径）与读者（getStream/StreamExists）
// 及广播（Publish/TryPublish）并发交错，注册表全程锁内、投递走通道——配合 -race 运行验证
// （asm 锁序列：写锁 CALL @0xd307a0/0xd30978/0xd30d20，读锁内联 @0xd31131）。
func TestServerRegistryConcurrentSmoke(t *testing.T) {
	srv := newTestServer()
	srv.BufferSize = 8
	const workers = 8
	const ids = 16
	for i := 0; i < ids; i++ {
		srv.CreateStream(fmt.Sprintf("s%d", i))
	}
	var ops, creates, removes int64
	var wg sync.WaitGroup
	for w := 0; w < workers; w++ {
		wg.Add(1)
		go func(w int) {
			defer wg.Done()
			for i := 0; i < 200; i++ {
				id := fmt.Sprintf("s%d", (w+i)%ids)
				switch i % 5 {
				case 0:
					// 并发 RemoveStream 合法——查询结果可能为 nil（读到已删流），只验证
					// 锁下无 panic/一致性（nil 之外的命中必带正确 ID）。
					if got := srv.getStream(id); got != nil && got.ID != id {
						t.Errorf("getStream(%s) returned stream with ID %q", id, got.ID)
					}
				case 1:
					if srv.CreateStream(id) == nil {
						t.Errorf("CreateStream(%s) = nil", id)
					}
					atomic.AddInt64(&creates, 1)
				case 2:
					_ = srv.StreamExists(id) // 并发删除下 true/false 均合法，锁下无 panic 即达标
				case 3:
					srv.Publish(id, &Event{Data: []byte("x")})
				case 4:
					if i%10 == 4 {
						srv.RemoveStream(id)
						atomic.AddInt64(&removes, 1)
					} else {
						srv.TryPublish(id, &Event{Data: []byte("y")})
					}
				}
				atomic.AddInt64(&ops, 1)
			}
		}(w)
	}
	done := make(chan struct{})
	go func() {
		wg.Wait()
		close(done)
	}()
	select {
	case <-done:
	case <-time.After(15 * time.Second):
		t.Fatal("concurrent smoke deadlocked")
	}
	if got := atomic.LoadInt64(&ops); got != workers*200 {
		t.Fatalf("ops = %d, want %d", got, workers*200)
	}
}
