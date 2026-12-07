// P07-B31 交付轮测试面（client.go 重建件语义测试，同包白盒以直达未导出字段/方法）。
// 依据 P06-B16 冻结报告：FUNC-0xd2cfa0（构造器默认面+option 应用）、FUNC-0xd2d240（单轮连接+
// 事件分发：Body 装配/context canceled→PermanentError/validator 或 200 校验/infer_pod_ip→
// Comment/双通道 select）、FUNC-0xd2d980+0xd2da80（读循环派生）、FUNC-0xd2dae0（LastEventID
// 存取回填/全空事件丢弃/EOF→nil error/disconnectcb）、FUNC-0xd2ddc0（请求装配：三 SSE 头/
// Last-Event-ID/自定义 Headers/stream 查询参数/Body 请求体）、FUNC-0xd2e5a0+0xd31f80（字段拆分/
// 裸 data 行/空消息错误/base64 吞错）、FUNC-0xd2d140（backoff 双分支/永久错误停止）。
//
// 运行性披露：B31 轮实际执行（`go test ./app/pkg/r3labs/sse/ -v`，2026-12-07）。网络面以
// httptest.NewServer 真实 HTTP 链路驱动（SubscribeWithContext/request）；readLoop 以注入式
// Reader（strings.Reader/固定错误 Reader）驱动，不依赖外部网络；无限重试风险以「干净 EOF 终局
// （ReadEvent 将 context.Canceled 归一化为 io.EOF→nil error→RetryNotify 成功返回）」与「预先
// 取消 ctx→context canceled 子串→PermanentError 停止」两条确定性出口规避。
//
// 测试全部限 stdlib + gopkg.in/cenkalti/backoff.v1（被测 API 面）；不含凭据/内网地址（§12，
// example.test/10.0.0.7 均为测试假值）。
package sse

import (
	"bytes"
	"context"
	"errors"
	"fmt"
	"io"
	"net/http"
	"net/http/httptest"
	"strings"
	"sync/atomic"
	"testing"
	"time"

	backoff "gopkg.in/cenkalti/backoff.v1"
)

// NewClient 默认面与 option 应用（FUNC-0xd2cfa0）：URL/两空表/默认 *http.Client/1GiB/GET，
// option 列表同步执行且可改字段（调用方 opts 形态：POST method/header 注入）。
func TestNewClientDefaultsAndOptions(t *testing.T) {
	var viaOpt *Client
	c := NewClient("http://example.test/sse",
		func(x *Client) {
			x.Method = "POST"
			x.EncodingBase64 = true
			viaOpt = x
		},
		func(x *Client) { x.Headers["X-A"] = "b" },
	)
	if c != viaOpt {
		t.Fatal("option functions must receive the constructed client synchronously")
	}
	if c.URL != "http://example.test/sse" {
		t.Fatalf("URL = %q", c.URL)
	}
	if c.Method != "POST" {
		t.Fatalf("Method = %q, want POST (option applied over GET default)", c.Method)
	}
	if !c.EncodingBase64 || c.Headers["X-A"] != "b" {
		t.Fatalf("option side effects missing: EncodingBase64=%v Headers=%v", c.EncodingBase64, c.Headers)
	}
	if c.maxBufferSize != 1<<30 {
		t.Fatalf("maxBufferSize = %#x, want 0x40000000 (1GiB)", c.maxBufferSize)
	}
	if c.Headers == nil || c.subscribed == nil || c.Connection == nil {
		t.Fatal("Headers/subscribed maps and default *http.Client must be initialized")
	}
	if c.ReconnectStrategy != nil || c.ReconnectNotify != nil {
		t.Fatal("ReconnectStrategy/ReconnectNotify must default to nil")
	}
	if m := NewClient("u").Method; m != "GET" {
		t.Fatalf("default Method = %q, want GET", m)
	}
}

// processEvent 字段拆分（FUNC-0xd2e5a0/0xd31f80）：id:/event:/retry:/多 data 行 '\n' 连接尾裁、
// 单前导空格剥离、':' 注释行丢弃、CR 兼容。
func TestProcessEventParsesFields(t *testing.T) {
	c := NewClient("http://example.test/sse")
	ev, err := c.processEvent([]byte("id: 7\nevent: tick\nretry: 3000\ndata: hello\ndata: world\n: keepalive\r\n"))
	if err != nil {
		t.Fatalf("processEvent: %v", err)
	}
	if string(ev.ID) != "7" || string(ev.Event) != "tick" || string(ev.Retry) != "3000" {
		t.Fatalf("fields = id:%q event:%q retry:%q", ev.ID, ev.Event, ev.Retry)
	}
	if string(ev.Data) != "hello\nworld" {
		t.Fatalf("Data = %q, want %q (per-line \\n joined, trailing trimmed)", ev.Data, "hello\nworld")
	}
	if len(ev.Comment) != 0 {
		t.Fatalf("comment line must be dropped (no case matches ':' prefix), got %q", ev.Comment)
	}
	// 无空格与双空格变体（payload 只剥一个前导空格——asm @0xd2ee80 单次剥离）。
	ev2, _ := c.processEvent([]byte("id:9\ndata:  two-spaces"))
	if string(ev2.ID) != "9" {
		t.Fatalf("ID without space = %q, want 9", ev2.ID)
	}
	if string(ev2.Data) != " two-spaces" {
		t.Fatalf("Data with double space = %q, want %q (only one space stripped)", ev2.Data, " two-spaces")
	}
}

// processEvent 边界（FUNC-0xd2e5a0）：空消息错误串（fork 差异面）、裸 "data" 行、base64 解码
// 开启与解码失败吞错（asm @0xd2f13a 死存储——除空消息外恒 nil error）。
func TestProcessEventBoundaries(t *testing.T) {
	c := NewClient("http://example.test/sse")
	ev, err := c.processEvent(nil)
	if ev != nil || err == nil || err.Error() != "event message was empty" {
		t.Fatalf("empty msg = (%v, %v), want (nil, %q)", ev, err, "event message was empty")
	}
	bare, err := c.processEvent([]byte("data"))
	if err != nil {
		t.Fatalf("bare data line: %v", err)
	}
	if len(bare.Data) != 0 {
		t.Fatalf("bare data line Data = %q, want empty (appended \\n trimmed at tail)", bare.Data)
	}
	c.EncodingBase64 = true
	dec, err := c.processEvent([]byte("data: aGVsbG8=")) // base64("hello")
	if err != nil {
		t.Fatalf("base64 decode path must not return error: %v", err)
	}
	if string(dec.Data) != "hello" {
		t.Fatalf("decoded Data = %q, want hello", dec.Data)
	}
	bad, err := c.processEvent([]byte("data: !!!")) // 解码失败
	if err != nil {
		t.Fatalf("decode error must be swallowed (asm @0xd2f13a dead store), got %v", err)
	}
	if len(bad.Data) != 0 {
		t.Fatalf("failed-decode Data = %q, want empty (n=0)", bad.Data)
	}
}

// request 请求装配（FUNC-0xd2ddc0）：GET+URL+Body 请求体（stream 名经请求体）+ stream 查询参数
// 分支（直调非 func1 时激活）+ 三 SSE 必需头 + Last-Event-ID 续传头 + 自定义 Headers 规范化。
func TestRequestAssemblesHeadersBodyAndStreamQuery(t *testing.T) {
	var gotQuery, gotBody, gotMethod string
	var gotHeader http.Header
	done := make(chan struct{})
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		b, _ := io.ReadAll(r.Body)
		gotQuery, gotBody, gotMethod = r.URL.RawQuery, string(b), r.Method
		gotHeader = r.Header
		w.WriteHeader(http.StatusOK)
		close(done)
	}))
	defer srv.Close()

	c := NewClient(srv.URL)
	c.Body = bytes.NewBuffer([]byte("request-body")) // request 的调用方契约：Body 由 func1 每轮装配（request 本体不填充——asm 无 nil 防护直传 NewRequestWithContext），白盒直调预置实体；stream 名入请求体的 func1 行为已由端到端例断言
	c.Headers = map[string]string{"X-Token": "abc", "x-lower": "1"}
	c.LastEventID.Store([]byte("42"))
	resp, err := c.request(context.Background(), "stream-name")
	if err != nil {
		t.Fatalf("request: %v", err)
	}
	select {
	case <-done:
	case <-time.After(2 * time.Second):
		t.Fatal("server handler not reached in time")
	}
	if resp.StatusCode != http.StatusOK {
		t.Fatalf("status = %d", resp.StatusCode)
	}
	if gotMethod != http.MethodGet {
		t.Fatalf("method = %s, want GET", gotMethod)
	}
	if gotBody != "request-body" {
		t.Fatalf("body = %q, want prefilled c.Body bytes", gotBody)
	}
	if gotQuery == "" || !strings.Contains(gotQuery, "stream=stream-name") {
		t.Fatalf("query = %q, want stream=stream-name (non-empty stream branch)", gotQuery)
	}
	for k, want := range map[string]string{
		"Cache-Control": "no-cache",
		"Accept":        "text/event-stream",
		"Connection":    "keep-alive",
		"Last-Event-ID": "42",
		"X-Token":       "abc",
		"X-Lower":       "1", // CanonicalMIMEHeaderKey 规范化
	} {
		if got := gotHeader.Get(k); got != want {
			t.Fatalf("header %s = %q, want %q", k, got, want)
		}
	}
}

// readLoop 事件交付与 LastEventID 维护（FUNC-0xd2dae0，注入式 Reader 驱动）：首块触发
// connectedcb、有 id 存入 atomic.Value、EOF→nil error 干净终局。
func TestReadLoopDeliversEventsAndMaintainsLastEventID(t *testing.T) {
	c := NewClient("http://example.test/sse")
	var connected int32
	c.connectedcb = func(*Client) { atomic.AddInt32(&connected, 1) }
	reader := NewEventStreamReader(strings.NewReader("id: 5\ndata: x\n\n"), 1<<20)
	outCh, erChan := c.startReadLoop(reader)

	select {
	case ev := <-outCh:
		if string(ev.ID) != "5" || string(ev.Data) != "x" {
			t.Fatalf("event = id:%q data:%q", ev.ID, ev.Data)
		}
	case <-time.After(2 * time.Second):
		t.Fatal("event not delivered in time")
	}
	if atomic.LoadInt32(&connected) != 1 {
		t.Fatalf("connectedcb fired %d times, want 1", atomic.LoadInt32(&connected))
	}
	if got, ok := c.LastEventID.Load().([]uint8); !ok || string(got) != "5" {
		t.Fatalf("LastEventID = %v (ok=%v), want []byte{5}", c.LastEventID.Load(), ok)
	}
	select {
	case err := <-erChan:
		if err != nil {
			t.Fatalf("EOF must be reported as nil error (fork semantics), got %v", err)
		}
	case <-time.After(2 * time.Second):
		t.Fatal("EOF end not signaled in time")
	}
}

// readLoop 无 id 回填（FUNC-0xd2dae0 @0xd2dc41/@0xd2dcb3）与投递门序（B31 首轮运行修正的
// 测试预期）：回填发生在四 len 联判之前（asm @0xd2dbca 回填分支先于 @0xd2dcb3 联判）——
// LastEventID 已存时无 id 的注释心跳块被回填旧 id 后照常投递（ID 非空命中门），Data 为空。
// 仅注释块的丢弃语义只在无 LastEventID 的全新客户端成立（第二例）。
func TestReadLoopBackfillsLastEventID(t *testing.T) {
	c := NewClient("http://example.test/sse")
	c.LastEventID.Store([]byte("99"))
	reader := NewEventStreamReader(strings.NewReader("data: y\n\n: heartbeat\n\n"), 1<<20)
	outCh, erChan := c.startReadLoop(reader)

	select {
	case ev := <-outCh:
		if string(ev.ID) != "99" {
			t.Fatalf("backfilled ID = %q, want 99", ev.ID)
		}
		if string(ev.Data) != "y" {
			t.Fatalf("Data = %q, want y", ev.Data)
		}
	case <-time.After(2 * time.Second):
		t.Fatal("event not delivered in time")
	}
	select {
	case ev := <-outCh: // 心跳块：回填 ID 后经四 len 联判投递（asm 门序直证行为）
		if string(ev.ID) != "99" || len(ev.Data) != 0 {
			t.Fatalf("heartbeat event = id:%q data:%q, want id:99 data empty", ev.ID, ev.Data)
		}
	case <-time.After(2 * time.Second):
		t.Fatal("heartbeat event not delivered in time")
	}
	select {
	case err := <-erChan:
		if err != nil {
			t.Fatalf("EOF end = %v, want nil", err)
		}
	case <-time.After(2 * time.Second):
		t.Fatal("EOF end not signaled in time")
	}
}

// readLoop 全空事件丢弃（FUNC-0xd2dae0 @0xd2dcb3 四 len 联判负路径）：无 LastEventID 的全新
// 客户端下，仅注释的心跳块（回填不命中）四字段全空 → 不投递直达 EOF。
func TestReadLoopDropsEmptyEventsWithoutLastEventID(t *testing.T) {
	c := NewClient("http://example.test/sse")
	reader := NewEventStreamReader(strings.NewReader(": heartbeat\n\n"), 1<<20)
	outCh, erChan := c.startReadLoop(reader)

	select {
	case err := <-erChan:
		if err != nil {
			t.Fatalf("EOF end = %v, want nil", err)
		}
	case <-time.After(2 * time.Second):
		t.Fatal("EOF end not signaled in time")
	}
	select {
	case ev := <-outCh:
		t.Fatalf("comment-only block must be dropped without LastEventID, got id:%q data:%q", ev.ID, ev.Data)
	default:
	}
}

// readLoop 异常断开路径（FUNC-0xd2dae0）：非 EOF 错误原样上抛 + Connected=false + disconnectcb
// 触发（funcval 判空 @0xd2dd31）。
func TestReadLoopReportsNonEOFErrorViaDisconnectCallback(t *testing.T) {
	c := NewClient("http://example.test/sse")
	c.Connected = true
	var disconnected int32
	c.disconnectcb = func(*Client) { atomic.AddInt32(&disconnected, 1) }
	reader := NewEventStreamReader(&failReader{}, 1<<20)
	_, erChan := c.startReadLoop(reader)

	select {
	case err := <-erChan:
		if err == nil || err.Error() != "boom" {
			t.Fatalf("error = %v, want original boom (no EOF normalization)", err)
		}
	case <-time.After(2 * time.Second):
		t.Fatal("error not reported in time")
	}
	if c.Connected {
		t.Fatal("Connected must be cleared on disconnect")
	}
	if atomic.LoadInt32(&disconnected) != 1 {
		t.Fatalf("disconnectcb fired %d times, want 1", atomic.LoadInt32(&disconnected))
	}
}

// failReader —— 固定错误 Reader（注入式错误源，funcval 直读面见 FUNC-0xd2dae0 报告）。
type failReader struct{}

func (r *failReader) Read([]byte) (int, error) { return 0, errors.New("boom") }

// SubscribeWithContext 端到端（FUNC-0xd2d140/0xd2d240 全链）：真实 HTTP 链路（httptest），
// Body 请求体携 stream 名、事件经读循环→handler 同步回调、infer_pod_ip 写入 Comment、
// cancel 断开→context.Canceled 归一化 io.EOF→nil error→RetryNotify 成功返回（干净终局出口）。
func TestSubscribeWithContextEndToEnd(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		body, _ := io.ReadAll(r.Body)
		if string(body) != "mystream" {
			t.Errorf("request body = %q, want stream name", body)
		}
		w.Header().Set("Content-Type", "text/event-stream")
		w.Header().Set("infer_pod_ip", "10.0.0.7")
		w.WriteHeader(http.StatusOK)
		flusher := w.(http.Flusher)
		_, _ = fmt.Fprintf(w, "data: hello\n\n")
		flusher.Flush()
		<-r.Context().Done() // 挂住直至客户端断开
	}))
	defer srv.Close()

	c := NewClient(srv.URL)
	got := make(chan *Event, 4)
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	err := c.SubscribeWithContext(ctx, "mystream", func(ev *Event) {
		got <- ev
		cancel() // 断开触发干净结束（回退 nil error，无限重试风险出口一）
	})
	if err != nil {
		t.Fatalf("SubscribeWithContext = %v, want nil (clean EOF end)", err)
	}
	select {
	case ev := <-got:
		if string(ev.Data) != "hello" {
			t.Fatalf("Data = %q, want hello", ev.Data)
		}
		if string(ev.Comment) != "10.0.0.7" {
			t.Fatalf("Comment = %q, want infer_pod_ip 10.0.0.7 (fork-specific header)", ev.Comment)
		}
	case <-time.After(2 * time.Second):
		t.Fatal("event not delivered in time")
	}
}

// SubscribeWithContext 永久错误路径（FUNC-0xd2d240 @0xd2d6aa）：预先取消的 ctx → request 失败
// 错误含 "context canceled" 子串 → func1 包成 *backoff.PermanentError → RetryNotify 判定
// *PermanentError 后**解包返回原始错误**（backoff.v1 retry.go：「the wrapped error is returned」
// —— B31 首轮运行实证，调用方可观测面是原始 url.Error，重试停止语义以「立即返回+服务端零触达」
// 表现）。
func TestSubscribeWithContextStopsOnContextCanceled(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		t.Error("server must not be reached with pre-canceled context")
	}))
	defer srv.Close()

	c := NewClient(srv.URL)
	ctx, cancel := context.WithCancel(context.Background())
	cancel() // 预先取消
	err := c.SubscribeWithContext(ctx, "s", func(*Event) {})
	if err == nil || !strings.Contains(err.Error(), "context canceled") {
		t.Fatalf("err = %v, want original context-canceled error (PermanentError unwrapped by RetryNotify)", err)
	}
}

// SubscribeWithContext 非 200 校验路径（FUNC-0xd2d240 @0xd2d389-0xd2d536）：Body.Close defer、
// 错误格式串 http.StatusText+body。StopBackOff 单轮即停——默认指数退避对持续 403 会无限重试。
func TestSubscribeWithContextRejectsNon200(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		http.Error(w, "nope", http.StatusForbidden)
	}))
	defer srv.Close()

	c := NewClient(srv.URL)
	c.ReconnectStrategy = &backoff.StopBackOff{}
	err := c.SubscribeWithContext(context.Background(), "s", func(*Event) {})
	if err == nil || !strings.Contains(err.Error(), "could not connect to stream: Forbidden nope") { // StatusText(403)+" "+string(body)="nope\n"——实测消息面
		t.Fatalf("err = %v, want could-not-connect message with status text and body", err)
	}
}

// SubscribeWithContext ReconnectStrategy 分支（FUNC-0xd2d140 @0xd2d1c0）：用户策略存在时直传
// RetryNotify（nil 策略走 NewExponentialBackOff 默认分支——两例合计覆盖双分支）。
func TestSubscribeWithContextUsesReconnectStrategy(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		http.Error(w, "down", http.StatusServiceUnavailable)
	}))
	defer srv.Close()

	c := NewClient(srv.URL)
	c.ReconnectStrategy = &backoff.StopBackOff{} // NextBackOff 恒 Stop——首轮失败即停，确定性返回
	c.ReconnectNotify = func(err error, d time.Duration) {}
	err := c.SubscribeWithContext(context.Background(), "s", func(*Event) {})
	if err == nil || !strings.Contains(err.Error(), "could not connect to stream") {
		t.Fatalf("err = %v, want could-not-connect error returned by explicit strategy retry", err)
	}
}
