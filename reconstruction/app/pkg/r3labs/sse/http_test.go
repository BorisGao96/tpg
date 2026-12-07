// P07-B30 交付轮测试面（http.go 重建件语义测试，同包白盒）；P07-B31 轮改写：
// ① server.go 三占位已由 B31 整体替换为真实实现，原「运行性披露」两层声明作废——B31 轮起单包
//
//	   测试实证可运行（go.sum 未生成 + DEP-082 私有源对全模块构建的阻塞不变，但 sse 包
//	   stdlib-only，单包 `go test` 不触依赖解析），本轮实际运行记录：
//
//		go test ./app/pkg/r3labs/sse/ -v          （B31 交付轮，2026-12-07）
//
// ② 占位期构造缺口修正（外审明令占位替换后复跑诊断）：
//   - TestServeHTTPSetsSSEHeadersAndRequiresStreamParam 原在缺参错误路径断言
//     Content-Type=text/event-stream；真实现下该路径先写三头（asm @0xd2f9fb-0xd2fc28）再走
//     http.Error，net/http 以 text/plain 覆写 Content-Type——原断言与真实现行为不符，拆分为
//     错误路径（只断言状态+错误体）与存活流路径（TestServeHTTPSetsSSEHeadersOnLiveStream）；
//   - TestServeHTTPRejectsNonNumericLastEventID 原用零值 Server 走 AutoStream→CreateStream，
//     注册表 nil map panic（原二进制同型：streams 为非导出字段且本模块无构造器，mapassign
//     nil map 在原实现同样 panic）——同包白盒预置注册表修正构造。
//
// 测试全部限 stdlib（httptest 属 net/http/httptest）；不含凭据/内网地址（§12）。
package sse

import (
	"bytes"
	"context"
	"net/http"
	"net/http/httptest"
	"strings"
	"sync"
	"sync/atomic"
	"testing"
	"time"
)

// nonFlusherRecorder —— 不实现 http.Flusher 的最小 ResponseWriter（驱动 assertI2I2 失败路径，
// FUNC-0xd2f980 @0xd2f9cc-0xd2fcaa）。
type nonFlusherRecorder struct {
	header http.Header
	body   strings.Builder
	code   int
}

func (w *nonFlusherRecorder) Header() http.Header {
	if w.header == nil {
		w.header = make(http.Header)
	}
	return w.header
}

func (w *nonFlusherRecorder) Write(p []byte) (int, error) {
	return w.body.Write(p)
}

func (w *nonFlusherRecorder) WriteHeader(code int) {
	w.code = code
}

// syncedRecorder —— 并发安全 ResponseWriter（handler goroutine 写、测试 goroutine 读）。
// B31 改：header 持有单一 map（原实现每次 Header() 返回新 map，存活流路径的断言读不到 handler
// 写入的头——见 TestServeHTTPSetsSSEHeadersOnLiveStream；EventLoop 两例不读头，行为不变）。
type syncedRecorder struct {
	mu     sync.Mutex
	header http.Header
	buf    bytes.Buffer
	code   int
}

func (w *syncedRecorder) Header() http.Header {
	w.mu.Lock()
	defer w.mu.Unlock()
	if w.header == nil {
		w.header = make(http.Header)
	}
	return w.header
}

func (w *syncedRecorder) Write(p []byte) (int, error) {
	w.mu.Lock()
	defer w.mu.Unlock()
	return w.buf.Write(p)
}

func (w *syncedRecorder) WriteHeader(code int) {
	w.mu.Lock()
	defer w.mu.Unlock()
	w.code = code
}

// Flush —— http.Flusher 实现（ServeHTTP 首句 w.(http.Flusher) 断言的前置条件，asm
// assertI2I2 @0xd2f9cc；B31 补：无缓冲 recorder 下 flush 即时生效，no-op 语义。首次实际
// 运行暴露的 B30 构造缺口：缺 Flush 使推流用例全部走 "Streaming unsupported!" 早退）。
func (w *syncedRecorder) Flush() {}

func (w *syncedRecorder) bodyString() string {
	w.mu.Lock()
	defer w.mu.Unlock()
	return w.buf.String()
}

func (w *syncedRecorder) statusCode() int {
	w.mu.Lock()
	defer w.mu.Unlock()
	return w.code
}

// Flusher 断言失败 → 500 "Streaming unsupported!"（@0xd2f9d4 JZ → 0xd2fcaa http.Error）。
func TestServeHTTPRejectsNonFlusherWriter(t *testing.T) {
	srv := &Server{}
	w := &nonFlusherRecorder{}
	req := httptest.NewRequest(http.MethodGet, "/sse", nil)
	srv.ServeHTTP(w, req)
	if w.code != http.StatusInternalServerError {
		t.Fatalf("status = %d, want 500", w.code)
	}
	if got := w.body.String(); got != "Streaming unsupported!\n" {
		t.Fatalf("body = %q, want %q", got, "Streaming unsupported!\n")
	}
}

// 头写序与 stream 参数校验：三必需头 + 服务器级 Headers 先写（@0xd2f9fb-0xd2fdb0），缺 ?stream=
// → 500 "Please specify a stream!"（@0xd2fe43 → 0xd3008f）。错误路径的 Content-Type 会被
// http.Error 以 text/plain 覆写（net/http 语义，asm 头写在检查之前的时序直证）——SSE 头在存活
// 流上的落位断言见 TestServeHTTPSetsSSEHeadersOnLiveStream（B31 拆分，原断言与真实现不符）。
func TestServeHTTPSetsSSEHeadersAndRequiresStreamParam(t *testing.T) {
	srv := &Server{Headers: map[string]string{"X-Custom": "v"}}
	rec := httptest.NewRecorder()
	req := httptest.NewRequest(http.MethodGet, "/sse", nil)
	srv.ServeHTTP(rec, req)
	if rec.Code != http.StatusInternalServerError {
		t.Fatalf("status = %d, want 500", rec.Code)
	}
	if got := rec.Body.String(); got != "Please specify a stream!\n" {
		t.Fatalf("body = %q, want %q", got, "Please specify a stream!\n")
	}
}

// B31 新增：存活流路径的 SSE 头断言（三必需头 + 服务器级 Headers 逐条 Set，asm
// @0xd2f9fb-0xd2fdb0 在主循环写出前完成——哨兵事件终止 handler 后头集合保持可断言）。
func TestServeHTTPSetsSSEHeadersOnLiveStream(t *testing.T) {
	srv := &Server{AutoStream: true, Headers: map[string]string{"X-Custom": "v"}, streams: map[string]*Stream{}}
	rec := &syncedRecorder{}
	done := make(chan struct{})
	go func() {
		defer close(done)
		req := httptest.NewRequest(http.MethodGet, "/sse?stream=hdr", nil)
		srv.ServeHTTP(rec, req)
	}()
	str := waitForStream(t, srv, "hdr")
	select {
	case str.event <- &Event{timestamp: time.Now()}: // Data/Comment 双空哨兵 → handler 返回
	case <-time.After(2 * time.Second):
		t.Fatal("sentinel feed blocked")
	}
	select {
	case <-done:
	case <-time.After(2 * time.Second):
		t.Fatal("handler did not exit on empty sentinel")
	}
	if code := rec.statusCode(); code != http.StatusOK {
		t.Fatalf("status = %d, want 200", code)
	}
	h := rec.Header()
	if got := h.Get("Content-Type"); got != "text/event-stream" {
		t.Fatalf("Content-Type = %q, want %q", got, "text/event-stream")
	}
	if got := h.Get("Cache-Control"); got != "no-cache" {
		t.Fatalf("Cache-Control = %q, want %q", got, "no-cache")
	}
	if got := h.Get("Connection"); got != "keep-alive" {
		t.Fatalf("Connection = %q, want %q", got, "keep-alive")
	}
	if got := h.Get("X-Custom"); got != "v" {
		t.Fatalf("X-Custom = %q, want %q", got, "v")
	}
}

// 未知流且 AutoStream 关闭 → 500 "Stream not found!"（@0xd2fe76-0xd2fe80 → 0xd30060）。
// getStream 对 nil map 读取返回零值（不 panic），无需预置注册表。B31 起真实实现运行通过。
func TestServeHTTPStreamNotFoundForUnknownStreamWithoutAutoStream(t *testing.T) {
	srv := &Server{}
	rec := httptest.NewRecorder()
	req := httptest.NewRequest(http.MethodGet, "/sse?stream=abc", nil)
	srv.ServeHTTP(rec, req)
	if rec.Code != http.StatusInternalServerError {
		t.Fatalf("status = %d, want 500", rec.Code)
	}
	if got := rec.Body.String(); got != "Stream not found!\n" {
		t.Fatalf("body = %q, want %q", got, "Stream not found!\n")
	}
}

// Last-Event-ID 非数字 → 400 "Last-Event-ID must be a number!"（@0xd2fed3-0xd2fed6 → 0xd3002f，
// ESI=0x190=400）；合法数值直通 addSubscriber 实参（@0xd2fee8）。校验发生在 addSubscriber 之前，
// handler 随 400 返回（无挂起点）。B31 修测构造：AutoStream→CreateStream 需非 nil 注册表
// （streams 非导出且无构造器，零值 Server 在原二进制同样 panic——见文件头 ②）。
func TestServeHTTPRejectsNonNumericLastEventID(t *testing.T) {
	srv := &Server{AutoStream: true, streams: map[string]*Stream{}}
	rec := httptest.NewRecorder()
	req := httptest.NewRequest(http.MethodGet, "/sse?stream=abc", nil)
	req.Header.Set("Last-Event-ID", "not-a-number")
	srv.ServeHTTP(rec, req)
	if rec.Code != http.StatusBadRequest {
		t.Fatalf("status = %d, want 400", rec.Code)
	}
	if got := rec.Body.String(); got != "Last-Event-ID must be a number!\n" {
		t.Fatalf("body = %q, want %q", got, "Last-Event-ID must be a number!\n")
	}
}

// B31 新增：自动流回收链（外审重点 3 跨函数一致性）——客户端断开（ctx cancel）→ func1
// （http.go:61）sub.quit<-sub → 泵 deregister（计数-1、关 connection/removed、回调
// OnUnsubscribe）→ func1 等 removed 后 AutoStream&&!AutoReplay&&count==0 门（@0xd3070a-0xd3071e）
// → RemoveStream（写锁→存在判→quitOnce close→注册表删除）。OnUnsubscribe 由泵 deregister case
// 触发（非 RemoveStream 本体——quit case 全清算路径不回调，asm @0xd31cac 直证）。
func TestServeHTTPAutoStreamRecycleChainOnDisconnect(t *testing.T) {
	unsubC := make(chan string, 4)
	srv := &Server{
		AutoStream:    true, // AutoReplay 保持 false——回收门三条件之二
		OnUnsubscribe: func(id string, _ *Subscriber) { unsubC <- id },
		streams:       map[string]*Stream{},
	}
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	req := httptest.NewRequest(http.MethodGet, "/sse?stream=auto", nil).WithContext(ctx)
	rec := &syncedRecorder{}
	handlerDone := make(chan struct{})
	go func() {
		defer close(handlerDone)
		srv.ServeHTTP(rec, req)
	}()
	str := waitForStream(t, srv, "auto")
	if !str.isAutoStream {
		t.Fatal("isAutoStream must be copied to stream (removed channel precondition)")
	}
	deadline := time.Now().Add(2 * time.Second)
	for atomic.LoadInt32(&str.subscriberCount) != 1 {
		if time.Now().After(deadline) {
			t.Fatal("subscriber not counted in time")
		}
		time.Sleep(time.Millisecond)
	}
	cancel() // 断开信号：func1 的 <-done 解除阻塞，触发整条回收链
	waitDeadline := time.Now().Add(2 * time.Second)
	for srv.getStream("auto") != nil {
		if time.Now().After(waitDeadline) {
			t.Fatal("stream not recycled after disconnect (func1→RemoveStream chain broken)")
		}
		time.Sleep(time.Millisecond)
	}
	select {
	case <-handlerDone:
	case <-time.After(2 * time.Second):
		t.Fatal("handler did not exit after pump closed connection")
	}
	if code := rec.statusCode(); code != http.StatusOK {
		t.Fatalf("status = %d, want 200", code)
	}
	select {
	case got := <-unsubC:
		if got != "auto" {
			t.Fatalf("OnUnsubscribe id = %q, want %q", got, "auto")
		}
	case <-time.After(2 * time.Second):
		t.Fatal("OnUnsubscribe not invoked by pump deregister case")
	}
}

// waitForStream —— 轮询 handler goroutine 内 CreateStream 产物流的注册（真实实现下
// getStream 返回已注册流）。
func waitForStream(t *testing.T, srv *Server, id string) *Stream {
	t.Helper()
	deadline := time.Now().Add(2 * time.Second)
	for time.Now().Before(deadline) {
		if str := srv.getStream(id); str != nil {
			return str
		}
		time.Sleep(time.Millisecond)
	}
	t.Fatal("stream not created in time")
	return nil
}

// feedUntil —— 自愈式投递：向 str.event 投递 ev 并轮询 rec 正文出现 want；若泵在订阅者 append
// 前完成广播（事件丢失），重投。want 出现即钉死该事件已被 handler 消费，后续事件有序。
func feedUntil(t *testing.T, str *Stream, rec *syncedRecorder, ev *Event, want string) {
	t.Helper()
	const attempts = 8
	for i := 0; i < attempts; i++ {
		select {
		case str.event <- ev:
		case <-time.After(2 * time.Second):
			t.Fatal("event feed blocked in time")
		}
		deadline := time.Now().Add(2 * time.Second)
		for time.Now().Before(deadline) {
			if strings.Contains(rec.bodyString(), want) {
				return
			}
			time.Sleep(time.Millisecond)
		}
	}
	t.Fatalf("event output %q not observed after %d attempts; body so far:\n%s", want, attempts, rec.bodyString())
}

// 推流主循环（SplitData 关闭）：data 行、':' 前缀整行透传、event:/retry: 行、注释行、事件终止
// 空行、EventTTL 过期丢弃、Data 空时 Event/Retry 被跳过（asm @0xd3018f JZ 0xd3030b 直证的嵌套
// 语义）、Data/Comment 双空哨兵 → break + handler 返回（WriteHeader 200）。
// B31 修测构造：AutoStream→CreateStream 需非 nil 注册表（零值 Server 在原二进制同样 panic，
// 见文件头 ②）。
func TestServeHTTPEventLoopWriteout(t *testing.T) {
	srv := &Server{AutoStream: true, EventTTL: 100 * time.Millisecond, streams: map[string]*Stream{}}
	rec := &syncedRecorder{}
	done := make(chan struct{})
	go func() {
		defer close(done)
		req := httptest.NewRequest(http.MethodGet, "/sse?stream=abc", nil)
		srv.ServeHTTP(rec, req)
	}()
	str := waitForStream(t, srv, "abc")

	// 常规 data 行（自动盖新鲜时间戳，避开 EventTTL 过滤）。
	feedUntil(t, str, rec, &Event{timestamp: time.Now(), Data: []byte("hello")}, "data: hello\n")
	// ':' 前缀 → "%s\n" 整行透传（memequal @0xd301c4）。
	feedUntil(t, str, rec, &Event{timestamp: time.Now(), Data: []byte(":note")}, ":note\n")
	// data/event/retry 同投（asm 写出序 data→event→retry @0xd304f8-0xd305f5）。
	feedUntil(t, str, rec, &Event{timestamp: time.Now(), Data: []byte("x"), Event: []byte("tick"), Retry: []byte("3000")}, "event: tick\n")
	for _, want := range []string{"data: x\n", "retry: 3000\n"} {
		if !strings.Contains(rec.bodyString(), want) {
			t.Fatalf("missing %q in body:\n%s", want, rec.bodyString())
		}
	}
	// 嵌套语义直证：Data 空 → 仅 Comment 写出，Event 行不得出现（报告面置顶层有误的 asm 修正）。
	feedUntil(t, str, rec, &Event{timestamp: time.Now(), Event: []byte("oops"), Comment: []byte("c")}, ": c\n")
	if strings.Contains(rec.bodyString(), "event: oops") {
		t.Fatalf("event line must be skipped when Data is empty; body:\n%s", rec.bodyString())
	}
	// EventTTL 过期：时间戳早于 TTL 窗口 → continue 丢弃（Now.After(t.Add(TTL)) @0xd3016d）。
	expired := &Event{timestamp: time.Now().Add(-1 * time.Second), Data: []byte("expired-payload")}
	select {
	case str.event <- expired:
	case <-time.After(2 * time.Second):
		t.Fatal("expired event feed blocked")
	}
	feedUntil(t, str, rec, &Event{timestamp: time.Now(), Data: []byte("fresh")}, "data: fresh\n")
	if strings.Contains(rec.bodyString(), "expired-payload") {
		t.Fatalf("expired event must be filtered; body:\n%s", rec.bodyString())
	}
	// Data/Comment 双空哨兵 → break → Fprintln(os.Stdout,"ev data empty") → handler 返回。
	select {
	case str.event <- &Event{timestamp: time.Now()}:
	case <-time.After(2 * time.Second):
		t.Fatal("sentinel feed blocked")
	}
	select {
	case <-done:
	case <-time.After(2 * time.Second):
		t.Fatal("handler did not exit on empty sentinel")
	}
	if code := rec.statusCode(); code != http.StatusOK {
		t.Fatalf("status = %d, want 200", code)
	}
	if !strings.Contains(rec.bodyString(), "\n\n") {
		t.Fatalf("event-terminating blank line missing; body:\n%s", rec.bodyString())
	}
}

// 推流主循环（SplitData 开启）：Data 按 \n 拆分逐行写 data（genSplit @0xd302f2）。
// B31 起真实实现运行通过。
func TestServeHTTPEventLoopSplitData(t *testing.T) {
	srv := &Server{AutoStream: true, SplitData: true, streams: map[string]*Stream{}}
	rec := &syncedRecorder{}
	done := make(chan struct{})
	go func() {
		defer close(done)
		req := httptest.NewRequest(http.MethodGet, "/sse?stream=split", nil)
		srv.ServeHTTP(rec, req)
	}()
	str := waitForStream(t, srv, "split")

	feedUntil(t, str, rec, &Event{timestamp: time.Now(), Data: []byte("l1\nl2")}, "data: l1\n")
	if !strings.Contains(rec.bodyString(), "data: l2\n") {
		t.Fatalf("split second line missing; body:\n%s", rec.bodyString())
	}
	// ':' 前缀检查仅在 SplitData 关闭分支（asm @0xd30195 JNZ 0xd302ca 直达 genSplit）：
	// 拆分模式下 ":x" 仍按 data 行写出。
	feedUntil(t, str, rec, &Event{timestamp: time.Now(), Data: []byte(":x")}, "data: :x\n")

	select {
	case str.event <- &Event{timestamp: time.Now()}:
	case <-time.After(2 * time.Second):
		t.Fatal("sentinel feed blocked")
	}
	select {
	case <-done:
	case <-time.After(2 * time.Second):
		t.Fatal("handler did not exit on empty sentinel")
	}
}
