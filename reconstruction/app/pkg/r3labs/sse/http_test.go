// P07-B30 交付轮测试面（http.go 重建件语义测试，同包白盒）。
// 依据 P06-B16 冻结报告：FUNC-0xd2f980（Flusher 断言/三必需头+自定义 Headers/stream 查询参数/
// Last-Event-ID 数值校验/EventTTL 过滤/SplitData 拆分/':' 注释透传/Event/Retry 嵌套/Data.Comment
// 双空哨兵退出）、FUNC-0xd30660（断开监听 goroutine）。
//
// 运行性披露（两层，均如实声明）：
// ① 按 AGENTS/P09 现状不执行（go.sum 未生成 + DEP-082 私有源阻塞，隔离动态验证属 P09）；
// ② TestServeHTTPStreamNotFound/RejectsNonNumericLastEventID/EventLoopWriteout/SplitData 四例
//
//	依赖 (*Server).getStream/CreateStream/RemoveStream 的真实实现——server 子族交付前它们是
//	server.go 中的显式 panic 受控占位（P07-B30 server.go 头注），这些用例运行会以 panic 失败
//	属预期信号；server 子族批次落地后即可运行（主循环两例以真实 CreateStream 建流 + str.event
//	投递驱动，自愈式投递容忍 register/broadcast 乱序，见 feedUntil）。
//
// 测试全部限 stdlib（httptest 属 net/http/httptest）；不含凭据/内网地址（§12）。
package sse

import (
	"bytes"
	"net/http"
	"net/http/httptest"
	"strings"
	"sync"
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
type syncedRecorder struct {
	mu   sync.Mutex
	buf  bytes.Buffer
	code int
}

func (w *syncedRecorder) Header() http.Header { return make(http.Header) }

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

// 头写与 stream 参数校验（均在 stream 定位之前，不触碰 getStream 占位）：三必需头 + 服务器级
// Headers 逐条 Set（@0xd2f9fb-0xd2fdb0），缺 ?stream= → 500 "Please specify a stream!"
// （@0xd2fe43 → 0xd3008f）。
func TestServeHTTPSetsSSEHeadersAndRequiresStreamParam(t *testing.T) {
	srv := &Server{Headers: map[string]string{"X-Custom": "v"}}
	rec := httptest.NewRecorder()
	req := httptest.NewRequest(http.MethodGet, "/sse", nil)
	srv.ServeHTTP(rec, req)
	if rec.Code != http.StatusInternalServerError {
		t.Fatalf("status = %d, want 500", rec.Code)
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
	if got := rec.Body.String(); got != "Please specify a stream!\n" {
		t.Fatalf("body = %q, want %q", got, "Please specify a stream!\n")
	}
}

// 未知流且 AutoStream 关闭 → 500 "Stream not found!"（@0xd2fe76-0xd2fe80 → 0xd30060）。
// 依赖 server 子族真实 getStream（当前占位 panic）——见文件头运行性披露 ②。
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
// ESI=0x190=400）；合法数值直通 addSubscriber 实参（@0xd2fee8）。
// 依赖 server 子族真实 getStream/CreateStream（当前占位 panic）——见文件头运行性披露 ②。
func TestServeHTTPRejectsNonNumericLastEventID(t *testing.T) {
	srv := &Server{AutoStream: true}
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
// 依赖 server 子族真实实现（当前占位 panic）——见文件头运行性披露 ②。
func TestServeHTTPEventLoopWriteout(t *testing.T) {
	srv := &Server{AutoStream: true, EventTTL: 100 * time.Millisecond}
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
// 依赖 server 子族真实实现（当前占位 panic）——见文件头运行性披露 ②。
func TestServeHTTPEventLoopSplitData(t *testing.T) {
	srv := &Server{AutoStream: true, SplitData: true}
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
