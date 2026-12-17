// P07-B36 交付轮测试面（prometheus.go FilterChain 方法 / FUNC-0xe2b3e0 func1 / FUNC-0xe2b5a0
// func1.1，同包白盒）。语义依据：analysis/function_reports/FUNC-0xe2b3e0 与 FUNC-0xe2b5a0
// 五件套（E2 坐标逐断言落点见用例注释）+ prometheus.go 函数头注。
//
// 运行性披露（沿 B35 repo_result_test.go 先例）：本包 import DEP-082 go-lego prometheus——
// 经 harness replace 真模块解析（go-lego prometheus/prometheus.go 真生产面）；TestMain
// prometheus.Init 装配真 Wrapper（生产由 gin_core.New 装配，测试进程缺装配点——此处补齐
// 生产等价装配，仅 Init 不触 MetricsServerStart），打点副作用真跑可观测
// （module_responses 落 DefaultGatherer，逐用例断言）。
//
// 上游打桩纪律（ISSUE-P06-060 动态验证禁令）：测试经生产过滤器链形态打桩——next 为
// httplib.Filter 桩（func1 的透传对象 0xe2b454 CALL RSI 的打桩面），不经 doRequestFilter
// 触达任何真实上游；beego httplib.FilterChain 方法值形状以包级编译期断言锁定（-fm 包装
// FUNC-0xd257c0 GENERATED 的使用面）。
//
// 覆盖口径与如实披露：func1 主路径（透传恒等+计时序）+ 错误分支（err 恒等透传，resp=nil 时
// goroutine 打点走 report 的 status=-1 哨兵路径）+ func1.1 嵌套闭包体=report 单次转发，经同包
// 直呼 builder.report 覆盖（生产函数本体，真 Wrapper 真打点）。goroutine 派发为编译级语义
// （go 语句 / asm newproc @0xe2b541），其打点副作用经 module_responses 样本断言观测
// （全用例共享 metric 面为注册表全局，断言以样本存在性/标签形态为准，不依赖先序计数）。
//
// §12 注记：本文件不含凭据/内网地址。
package httplib_filter

import (
	"context"
	"errors"
	"net/http"
	"runtime"
	"testing"
	"time"

	"github.com/beego/beego/v2/client/httplib"
	client "github.com/prometheus/client_golang/prometheus"
)

// qpsSampleOf — DefaultGatherer 里 module_responses 中匹配标签组的样本值（无则 false）。
// 打点为进程级注册表全局（Init 一次装配），断言只看样本存在与标签形态。
func qpsSampleOf(t *testing.T, api, module, method, code string) (float64, bool) {
	t.Helper()
	mfs, err := client.DefaultGatherer.Gather()
	if err != nil {
		t.Fatalf("gather: %v", err)
	}
	for _, mf := range mfs {
		if mf.GetName() != "module_responses" {
			continue
		}
		for _, m := range mf.GetMetric() {
			labels := map[string]string{}
			for _, lp := range m.GetLabel() {
				labels[lp.GetName()] = lp.GetValue()
			}
			if labels["api"] == api && labels["module"] == module && labels["method"] == method && labels["code"] == code {
				return m.GetCounter().GetValue(), true
			}
		}
	}
	return 0, false
}

func latencySampleCount(t *testing.T) int {
	t.Helper()
	mfs, err := client.DefaultGatherer.Gather()
	if err != nil {
		t.Fatalf("gather: %v", err)
	}
	n := 0
	for _, mf := range mfs {
		if mf.GetName() != "response_duration_milliseconds" {
			continue
		}
		n += len(mf.GetMetric())
	}
	return n
}

// TestFilterChainShape — 方法值形状 = beego httplib.FilterChain（func(next Filter) Filter，
// client/httplib/filter.go:24 v2.1.6）；func1 闭包签名（E1 DWARF）的类型面锁定。绑定方法值
// （非方法表达式——后者带 receiver 形参，类型面不同）。
func TestFilterChainShape(t *testing.T) {
	var fc httplib.FilterChain = newTestBuilder().FilterChain
	_ = fc // 仅编译期赋值可赋性断言，不调用
}

func newTestBuilder() *PrometheusBuilder {
	return &PrometheusBuilder{Api: "b36-filterchain-test-api", Module: "b36-filterchain-test-module"}
}

func newTestRequest(ctx context.Context) *httplib.BeegoHTTPRequest {
	return httplib.NewBeegoRequestWithCtx(ctx, "http://127.0.0.1:1/b36-filterchain-test", "POST")
}

// waitReportGoroutine — 让 func1 派发的打点 goroutine（newproc @0xe2b541）在测试退出前完成。
func waitReportGoroutine() {
	runtime.Gosched()
	time.Sleep(50 * time.Millisecond)
}

// TestFilterChainPassthroughNormalPath — func1 正常路径：next 透传恒等（ctx/req 原样、单次调用，
// @0xe2b434-0xe2b454 CALL RSI + 三参透传 @0xe2b43c-0xe2b44c）、resp/err 原样返回（@0xe2b546-0xe2b55a
// 恢复返回）、计时序 startTime<endTime（0xe2b420/0xe2b465 两 CALL time.Now）。
func TestFilterChainPassthroughNormalPath(t *testing.T) {
	builder := newTestBuilder()
	sentinel := &http.Response{StatusCode: 200}
	ctx := context.Background()
	req := newTestRequest(ctx)

	var gotCtx context.Context
	var gotReq *httplib.BeegoHTTPRequest
	calls := 0
	next := func(c context.Context, r *httplib.BeegoHTTPRequest) (*http.Response, error) {
		calls++
		gotCtx, gotReq = c, r
		return sentinel, nil
	}

	start := time.Now()
	resp, err := builder.FilterChain(next)(ctx, req)
	end := time.Now()
	if resp != sentinel {
		t.Fatalf("resp not passed through identically: %p != %p", resp, sentinel)
	}
	if err != nil {
		t.Fatalf("unexpected err on normal path: %v", err)
	}
	if calls != 1 {
		t.Fatalf("next called %d times, want 1", calls)
	}
	if gotCtx != ctx {
		t.Fatalf("ctx not passed through identically")
	}
	if gotReq != req {
		t.Fatalf("req not passed through identically")
	}
	if !start.Before(end) {
		t.Fatalf("timing inverted: start=%v end=%v", start, end)
	}

	// func1.1 体同包直呼（生产函数 builder.report 单次转发，FUNC-0xe2b5a0 语义）：
	// 真 Wrapper 真打点，resp!=nil 走 StatusCode 分支（status=200）——QPS/latency
	// 样本须双双落表。
	builder.report(start, end, req, resp)
	waitReportGoroutine()
	if v, ok := qpsSampleOf(t, "b36-filterchain-test-api", "b36-filterchain-test-module", "POST", "200"); !ok || v < 1 {
		t.Fatalf("report(normal) QPS sample missing: v=%v ok=%v", v, ok)
	}
	if latencySampleCount(t) == 0 {
		t.Fatalf("report(normal) latency samples missing")
	}
}

// TestFilterChainErrorPassthrough — func1 错误分支：next 返回 (nil, err) 恒等透传（错误返回值
// 恢复 @0xe2b546-0xe2b55a）；派发 goroutine 在 resp=nil 下走 report status=-1 哨兵路径
// （report B14 面 TEST R11 @0xd1d8b1），仍不得影响主链路返回。
func TestFilterChainErrorPassthrough(t *testing.T) {
	builder := newTestBuilder()
	sentinelErr := errors.New("b36-filterchain-next-error")
	ctx := context.Background()
	req := newTestRequest(ctx)

	next := func(c context.Context, r *httplib.BeegoHTTPRequest) (*http.Response, error) {
		return nil, sentinelErr
	}

	resp, err := builder.FilterChain(next)(ctx, req)
	if err != sentinelErr {
		t.Fatalf("err not passed through identically: %v", err)
	}
	if resp != nil {
		t.Fatalf("resp want nil on error path, got %p", resp)
	}

	// func1.1 体直呼：resp=nil（status=-1 哨兵）+ err 分支打点参数形态（err 经 RSP 溢出槽传递）。
	// 真 Wrapper 真打点：code=-1 标签样本落表（哨兵值原样进标签）。
	builder.report(time.Now(), time.Now(), req, nil)
	waitReportGoroutine()
	if _, ok := qpsSampleOf(t, "b36-filterchain-test-api", "b36-filterchain-test-module", "POST", "-1"); !ok {
		t.Fatalf("report(nil resp) QPS sample with code=-1 missing")
	}
}

// TestFilterChainAsyncDispatchDoesNotBlockReturn — func1 派发面：过滤调用立即返回（next 返回后
// 无同步打点等待——goroutine 派发 @0xe2b541 在返回路径 0xe2b546 之前）；打点 goroutine 完成后
// 退出测试，派发完成经 code=201 样本落表可观测。
func TestFilterChainAsyncDispatchDoesNotBlockReturn(t *testing.T) {
	builder := newTestBuilder()
	sentinel := &http.Response{StatusCode: 201}
	ctx := context.Background()
	req := newTestRequest(ctx)

	next := func(c context.Context, r *httplib.BeegoHTTPRequest) (*http.Response, error) {
		return sentinel, nil
	}

	done := make(chan struct{})
	go func() {
		defer close(done)
		resp, err := builder.FilterChain(next)(ctx, req)
		if resp != sentinel || err != nil {
			t.Errorf("passthrough broken: resp=%p err=%v", resp, err)
		}
	}()
	select {
	case <-done:
	case <-time.After(2 * time.Second):
		t.Fatal("filter call did not return (sync report would block)")
	}
	waitReportGoroutine()
	if _, ok := qpsSampleOf(t, "b36-filterchain-test-api", "b36-filterchain-test-module", "POST", "201"); !ok {
		t.Fatalf("async report QPS sample with code=201 missing")
	}
}
