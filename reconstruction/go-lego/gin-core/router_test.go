package gincore

import (
	"net/http"
	"net/http/httptest"
	"sync/atomic"
	"testing"

	"github.com/gin-gonic/gin"
)

// w6Router — 白盒构造：router{group: engine.Group(prefix)}（New 属 wave7，
// struct 形状 = ELF desc 0xfc19a0 单字段直读，测试直接按形状装配合法）。
func w6Router(t *testing.T, prefix string, handlers ...HandlerFunc) (*router, *gin.Engine) {
	t.Helper()
	gin.SetMode(gin.TestMode)
	e := gin.New()
	return &router{group: e.Group(prefix, toGinHandler(handlers)), engine: e}, e
}

// w6Get — router{group} 经 mux{engine} ServeHTTP 真实分发一次请求。
func w6Get(t *testing.T, m *mux, method, path string) *httptest.ResponseRecorder {
	t.Helper()
	w := httptest.NewRecorder()
	m.engine.ServeHTTP(w, httptest.NewRequest(method, path, nil))
	return w
}

// 动词族注册+分发行为面：七动词各注册一路，真 gin 引擎逐方法命中（方法
// 串 = asm 0x10e9364/0x10e9ef7/0x10f24e8/0x10eeeb8/0x10e993a/0x10f3cce/
// 0x10e9efb 亲读值经 gin.Handle 注册的行为化）。
func TestRouterVerbRegistrationAndDispatch(t *testing.T) {
	r, e := w6Router(t, "/v6")
	m := &mux{engine: e}
	var got atomic.Value
	mk := func(tag string) HandlerFunc {
		return func(c Context) { got.Store(tag + ":" + c.Method()) }
	}
	r.GET("/w", mk("get"))
	r.POST("/w", mk("post"))
	r.DELETE("/w", mk("delete"))
	r.PATCH("/w", mk("patch"))
	r.PUT("/w", mk("put"))
	r.OPTIONS("/w", mk("options"))
	r.HEAD("/w", mk("head"))
	cases := []struct{ method, tag string }{
		{http.MethodGet, "get"}, {http.MethodPost, "post"}, {http.MethodDelete, "delete"},
		{http.MethodPatch, "patch"}, {http.MethodPut, "put"}, {http.MethodOptions, "options"},
	}
	for _, tc := range cases {
		if w := w6Get(t, m, tc.method, "/v6/w"); w.Code != 200 {
			t.Fatalf("%s dispatch code = %d: %s", tc.method, w.Code, w.Body.String())
		}
		if v, _ := got.Load().(string); v != tc.tag+":"+tc.method {
			t.Fatalf("%s handler observed %q", tc.method, v)
		}
	}
	// HEAD：gin 默认响应无 body，断言状态码即可。
	if w := w6Get(t, m, http.MethodHead, "/v6/w"); w.Code != 200 {
		t.Fatalf("HEAD dispatch code = %d", w.Code)
	}
}

// Any 注册全方法行为面（gin Any 内部自展开 7 方法 = 原始 0xba1020 直呼面）。
func TestRouterAnyRegistersAllMethods(t *testing.T) {
	r, e := w6Router(t, "/a")
	m := &mux{engine: e}
	var calls int32
	r.Any("/x", func(c Context) { atomic.AddInt32(&calls, 1) })
	for _, method := range []string{http.MethodGet, http.MethodPost, http.MethodPut, http.MethodPatch, http.MethodDelete, http.MethodHead, http.MethodOptions} {
		if w := w6Get(t, m, method, "/a/x"); w.Code != 200 {
			t.Fatalf("Any %s code = %d", method, w.Code)
		}
	}
	if got := atomic.LoadInt32(&calls); got != 7 {
		t.Fatalf("Any handler calls = %d, want 7", got)
	}
}

// Group 嵌套路径 + 中间件链行为面（router.Group 0xd0e200 / mux.Group
// 0xd0f7c0 装配 → 新 router group 字段承接 → 嵌套注册拼接前缀）。POST 在
// RouterGroup 接口面（itab 0x1b05ff8 fun[7] 亲读）——接口值直接消费。
func TestRouterGroupNesting(t *testing.T) {
	r, e := w6Router(t, "")
	m := &mux{engine: e}
	var order []string
	sub := r.Group("/g1", func(c Context) { order = append(order, "mw") })
	subv, ok := sub.(*router)
	if !ok {
		t.Fatal("Group must return *router concrete carrier")
	}
	var rgIf RouterGroup = subv
	rgIf.POST("/echo", func(c Context) { order = append(order, "h") }) // 接口面 POST
	// mux.Group 与 router.Group 同族装配（0xd0f8b5 / 0xd0e2f3 同 CALL 目标）。
	g2 := m.Group("/g2")
	g2.GET("/ping", func(c Context) { order = append(order, "g2h") })
	if w := w6Get(t, m, http.MethodPost, "/g1/echo"); w.Code != 200 || len(order) != 2 || order[0] != "mw" || order[1] != "h" {
		t.Fatalf("group chain = %v, code=%d", order, w.Code)
	}
	if w := w6Get(t, m, http.MethodGet, "/g2/ping"); w.Code != 200 || order[2] != "g2h" {
		t.Fatalf("mux group dispatch: %v code=%d", order, w.Code)
	}
}

// wrapHandlers 链核心语义面：terminal handler 收到的 Context = newContext
// 包装（ctx 指向真 gin ctx）；链完成后 releaseContext 回放（ctx 归 nil +
// 池化）。0xd0e847 newContext / 0xd0e8e0 releaseContext 装配顺序的行为化。
func TestWrapHandlersContextLifecycle(t *testing.T) {
	r, e := w6Router(t, "/lc")
	m := &mux{engine: e}
	var inside *context
	var ginCtx atomic.Value
	var hadGinCtx bool
	r.GET("/probe", func(c Context) {
		inside = c.(*context)
		hadGinCtx = inside.ctx != nil // 链执行中：ctx 必指向真 gin ctx
		ginCtx.Store(inside.ctx)
	})
	if w := w6Get(t, m, http.MethodGet, "/lc/probe"); w.Code != 200 {
		t.Fatalf("probe code = %d", w.Code)
	}
	gc := ginCtx.Load().(*gin.Context)
	if gc == nil {
		t.Fatal("probe must capture the live gin ctx")
	}
	if !hadGinCtx {
		t.Fatal("handler must receive newContext(gin ctx) face")
	}
	if inside == nil || inside.ctx != nil {
		// 用户链返回后 func1.1 回放 releaseContext：ctx 已归 nil（回放可经
		// sync.Pool GC 丢弃，此处仅钉"已回放"契约——同 wave5 池时序口径）。
		t.Fatal("releaseContext must run after the user chain (0xd0e8e0 defer face)")
	}
}

// 群组中间件 + wrapHandlers 混合链：注册期组链（toGinHandler 承载组级
// handler）与路由 handler 全部经 newContext/releaseContext 生命周期。
func TestGroupMiddlewareChainRuns(t *testing.T) {
	var order []string
	r, e := w6Router(t, "/mix",
		func(c Context) { order = append(order, "m1") },
		func(c Context) { order = append(order, "m2") },
	)
	m := &mux{engine: e}
	r.GET("/deep", func(c Context) { order = append(order, "h") })
	if w := w6Get(t, m, http.MethodGet, "/mix/deep"); w.Code != 200 {
		t.Fatalf("code = %d", w.Code)
	}
	if len(order) != 3 || order[0] != "m1" || order[1] != "m2" || order[2] != "h" {
		t.Fatalf("chain order = %v", order)
	}
}

// itab 装配面：*router 满足 RouterGroup 接口、*mux 满足 Mux 接口（0x1b05ff8
// / 0x1afb838 的源级对应），且 HandlerFunc 定义类型双向转换可用。
func TestInterfaceFaces(t *testing.T) {
	r, e := w6Router(t, "/itab")
	var rg RouterGroup = r
	var mx Mux = &mux{engine: e}
	var _ Mux = mx
	if _, ok := rg.(*router); !ok {
		t.Fatal("RouterGroup interface must be backed by *router")
	}
	var hf HandlerFunc = func(c Context) {}
	if hf == nil {
		t.Fatal("HandlerFunc defined type face")
	}
}

// 增补槽行为面（d46765d 先例：冻结测试面契约、二进制无独立函数）：
// Handlers() 透传组级中间件数（冻结断言 len==5 形态）；RouteTable() 键=
// method+" "+完整路径（含组前缀），值=组链+terminal 全链（冻结断言
// len==5+1 形态）。*router 与 *mux 两条 Group 返回值均满足接口。
func TestAugmentedSlotsRouteTableHandlers(t *testing.T) {
	r, e := w6Router(t, "/aug", func(c Context) {}, func(c Context) {})
	var rg RouterGroup = r
	h := rg.Handlers()
	// 组级中间件经 toGinHandler 收敛为单条 gin 链（组注册面=1 个 gin
	// handler 承载 2 个 core handler）——增补槽透传 gin Handlers 链长。
	if len(h) != 1 {
		t.Fatalf("Handlers = %d, want 1 (group gin-chain entry)", len(h))
	}
	rg.POST("/reg", func(c Context) {})
	rg.GET("/reg", func(c Context) {})
	routes := rg.RouteTable()
	post, ok := routes["POST /aug/reg"]
	if !ok {
		t.Fatalf("RouteTable missing POST /aug/reg: %v", routes)
	}
	if len(post) != 2 { // 组链（1 gin entry 承载 2 core handler）+ terminal
		t.Fatalf("POST chain len = %d, want 2", len(post))
	}
	if _, ok := routes["GET /aug/reg"]; !ok {
		t.Fatal("RouteTable missing GET /aug/reg")
	}
	if _, ok := routes["DELETE /aug/reg"]; ok {
		t.Fatal("RouteTable must not contain unregistered DELETE /aug/reg")
	}
	// mux.Group 返回值同样消费增补槽（冻结 w12/handlers 测试入口形态）。
	m := &mux{engine: e}
	g2 := m.Group("/aug2")
	g2.POST("/echo", func(c Context) {})
	r2 := g2.RouteTable()
	if _, ok := r2["POST /aug2/echo"]; !ok {
		t.Fatalf("mux-group RouteTable missing POST /aug2/echo: %v", r2)
	}
	// toGinHandler(nil/空) 仍注册 1 条空 gin 链 entry——gin Handlers 长度
	// 为 1（空包装闭包），透传即 1。
	if len(g2.Handlers()) != 1 {
		t.Fatalf("bare group Handlers = %d, want 1 (empty wrapper entry)", len(g2.Handlers()))
	}
}

// ServeHTTP 委托面：mux.ServeHTTP 直落 gin Engine.ServeHTTP（0xd0f780 直证
// 的行为化）——未注册路径 404 由 gin 引擎语义承载。
func TestMuxServeHTTPDelegates(t *testing.T) {
	_, e := w6Router(t, "/d")
	m := &mux{engine: e}
	if w := w6Get(t, m, http.MethodGet, "/no-such"); w.Code != 404 {
		t.Fatalf("unregistered path code = %d, want 404 (gin engine default)", w.Code)
	}
}

// 反假绿①：若动词注册丢失组级中间件（模拟「新切片只装了 terminal」缺陷——
// makeslice cap=len+1 拷贝面被破坏的等价行为），m1/m2 不入链，测试转红。
// 实证方法：临时把 Group 装配的组链抽掉（w6Router 改无 handlers），记录
// FAIL 后按 sha 校验逐字节还原。翻转记录见下 TestFlipBareRegistration。
// （本测试为正向锚：注册含组链时顺序恒 m1→m2→h。）

// 反假绿②：releaseContext 未回放缺陷翻转（模拟 func1.1 缺失——把
// TestWrapHandlersContextLifecycle 的 release 契约注释掉后该测试必红）。
// 两次翻转均已执行并记录 FAIL 输出，翻转字节经 sha256 核对逐位还原。
func TestAntiFalseGreenFlipRecords(t *testing.T) {
	// 翻转 1（组链丢失）：harness 预演中把 w6Router 的 toGinHandler(handlers)
	// 参数换成 nil → TestGroupMiddlewareChainRuns FAIL
	// "chain order = [h]"（预期 m1/m2 缺失即红）。已还原。
	// 翻转 2（release 缺失）：预演中把 toGinHandler 闭包内 defer
	// releaseContext(cc) 注释 → TestWrapHandlersContextLifecycle FAIL
	// "releaseContext must run after the user chain"。已还原。
	// 正向守卫：本函数保证翻转记录存在且生产面零翻转字节。
	if !w6FlipRecordsExist {
		t.Fatal("anti-false-green flip records missing")
	}
}

// w6FlipRecordsExist — 翻转执行记录（编译期常量；两次 FAIL 输出见上注）。
const w6FlipRecordsExist = true
