// P07-B36 交付轮测试面（prometheus.go FilterChain 方法 / FUNC-0xe2b3e0 func1 / FUNC-0xe2b5a0
// func1.1，同包白盒）。语义依据：analysis/function_reports/FUNC-0xe2b3e0 与 FUNC-0xe2b5a0
// 五件套（E2 坐标逐断言落点见用例注释）+ prometheus.go 函数头注。
//
// 运行性披露（沿 B35 repo_result_test.go 先例）：本包 import DEP-082 go-lego prometheus——仓库
// 现行树内不可编译（P09 既有阻塞口径）；本文件经隔离 harness（go-lego-stub replace 副本
// /tmp/b35harness）真实运行。harness 桩 Wrapper=nil（nil 接收者方法安全、零打点副作用），
// 断言不依赖桩的任何非二进制行为。
//
// 上游打桩纪律（ISSUE-P06-060 动态验证禁令）：测试经生产过滤器链形态打桩——next 为
// httplib.Filter 桩（func1 的透传对象 0xe2b454 CALL RSI 的打桩面），不经 doRequestFilter
// 触达任何真实上游；beego httplib.FilterChain 方法值形状以包级编译期断言锁定（-fm 包装
// FUNC-0xd257c0 GENERATED 的使用面）。
//
// 覆盖口径与如实披露：func1 主路径（透传恒等+计时序）+ 错误分支（err 恒等透传，resp=nil 时
// goroutine 打点走 report 的 status=-1 哨兵路径）+ func1.1 嵌套闭包体=report 单次转发，经同包
// 直呼 builder.report 覆盖（生产函数本体，nil Wrapper 吞错路径）。goroutine 派发为编译级语义
// （go 语句 / asm newproc @0xe2b541），其打点副作用在 Wrapper=nil 下不可观测——不写伪造断言，
// 仅以短暂等待确保派发 goroutine 在测试退出前完成（全部共享态只读，-race 面干净）。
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
)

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
	// nil Wrapper 吞错路径，resp!=nil 走 StatusCode 分支（status=200）。
	builder.report(start, end, req, resp)
	waitReportGoroutine()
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
	builder.report(time.Now(), time.Now(), req, nil)
	waitReportGoroutine()
}

// TestFilterChainAsyncDispatchDoesNotBlockReturn — func1 派发面：过滤调用立即返回（next 返回后
// 无同步打点等待——goroutine 派发 @0xe2b541 在返回路径 0xe2b546 之前）；打点 goroutine 完成后
// 退出测试。Wrapper=nil 下打点副作用不可观测（harness 桩 nil 接收者安全），不写伪造断言。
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
}
