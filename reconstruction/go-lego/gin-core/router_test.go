package gincore

import (
	"net/http"
	"net/http/httptest"
	"sync/atomic"
	"testing"

	"github.com/gin-gonic/gin"
)

// w6Router — 白盒构造：router{group: e.Group(prefix, wrapHandlers(handlers)...),
// routes: map{}}（New 属 wave7；struct 形状 = ELF desc 0xfc19a0 group 字段 +
// routes 增补承载字段亲读，测试按形状装配合法）。组级 handler 逐元素经
// wrapHandlers 装配（per-handler 包装 = 0xd0e6f8/0xd0e6fb cap=len 装配面）。
func w6Router(t *testing.T, prefix string, handlers ...HandlerFunc) (*router, *gin.Engine) {
	t.Helper()
	gin.SetMode(gin.TestMode)
	e := gin.New()
	return &router{group: e.Group(prefix, wrapHandlers(handlers)...), routes: map[string][]HandlerFunc{}}, e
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

// Any 注册全方法行为面（gin Any 0xba1020 内部按 anyMethods 9 方法展开）：
// 分发命中 + RouteTable 记录面逐键核对（增补槽 anyMethods 同序展开）。
func TestRouterAnyRegistersAllMethods(t *testing.T) {
	r, e := w6Router(t, "/a")
	m := &mux{engine: e}
	var calls int32
	r.Any("/x", func(c Context) { atomic.AddInt32(&calls, 1) })
	routes := r.RouteTable()
	for _, method := range []string{
		http.MethodGet, http.MethodPost, http.MethodPut, http.MethodPatch,
		http.MethodHead, http.MethodOptions, http.MethodDelete,
		http.MethodConnect, http.MethodTrace,
	} {
		if _, ok := routes[method+" /a/x"]; !ok {
			t.Fatalf("Any RouteTable missing %s /a/x", method)
		}
		if w := w6Get(t, m, method, "/a/x"); w.Code != 200 {
			t.Fatalf("Any %s code = %d", method, w.Code)
		}
	}
	if got := atomic.LoadInt32(&calls); got != 9 {
		t.Fatalf("Any handler calls = %d, want 9", got)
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

// wrapHandlers 逐元素生命周期计数面（外审整改第 1/4 项行为化）：N 个 core
// handler → 恰 N 个包装闭包（len==N 钉 per-handler 装配 0xd0e6f8；整链收敛
// 单闭包的形状在此直接转红）。逐元素同步调用控制元素边界：每元素执行恰一
// 对 newContext（0xd0e847）→ 用户 handler（0xd0e888，收到 itab/data 指向
// 同一 *gin.Context）→ releaseContext 回放（func1.1 0xd0e8e0）。池复用使
// 各元素指针可重合（sync.Pool 同 P LIFO），故以单指针 nil→gc→nil 状态迁移
// 计数：创建 N 次（每次执行时 ctx=gc）+ 释放 N 次（每次返回后 ctx=nil）。
func TestWrapHandlersPerElementLifecycleCounts(t *testing.T) {
	gc, _ := gin.CreateTestContext(httptest.NewRecorder())
	type probe struct {
		p      *context
		gcSeen *gin.Context
	}
	probes := make([]probe, 3)
	h := func(i int) HandlerFunc {
		return func(c Context) {
			pc := c.(*context)
			probes[i].p = pc
			probes[i].gcSeen = pc.ctx
		}
	}
	wf := wrapHandlers([]HandlerFunc{h(0), h(1), h(2)})
	if len(wf) != 3 {
		t.Fatalf("wrapHandlers returned %d closures, want 3 (per-element assembly, cap=len @0xd0e6fb)", len(wf))
	}
	for i := range wf {
		wf[i](gc)
		p := probes[i].p
		if p == nil {
			t.Fatalf("element %d: handler did not receive a core Context", i)
		}
		if probes[i].gcSeen != gc {
			t.Fatalf("element %d: context.ctx = %v, want the gin ctx it was created from (0xd0e847 face)", i, probes[i].gcSeen)
		}
		if p.ctx != nil {
			t.Fatalf("element %d: releaseContext must replay before the wrapper returns (defer face @0xd0e8e0)", i)
		}
	}
}

// 注册面链内一致性（外审整改第 1 项的行为化）：分发一次全链每位置收到
// 指向同一 *gin.Context 的 core Context；逐元素装配结构由
// TestWrapHandlersPerElementLifecycleCounts（len(wf)==N）与增补槽 Handlers()
// 1:1（gin 子组 combineHandlers 承载，TestAugmentedSlotsRouteTableHandlers）
// 钉死——顶层组的注册树链不回写 group.Handlers（gin v1.10.0 combineHandlers
// 形态），故此处无链长断言。
func TestVerbRegistrationPerElementWrapCounts(t *testing.T) {
	r, e := w6Router(t, "/cnt")
	m := &mux{engine: e}
	type snap struct {
		p      *context
		gcSeen *gin.Context
	}
	var snaps []snap
	mk := func() HandlerFunc {
		return func(c Context) {
			pc := c.(*context)
			snaps = append(snaps, snap{p: pc, gcSeen: pc.ctx})
		}
	}
	r.POST("/reg", mk(), mk(), mk())
	if w := w6Get(t, m, http.MethodPost, "/cnt/reg"); w.Code != 200 {
		t.Fatalf("dispatch code = %d", w.Code)
	}
	if len(snaps) != 3 {
		t.Fatalf("chain executions = %d, want 3", len(snaps))
	}
	first := snaps[0].gcSeen
	for i, s := range snaps {
		if s.gcSeen == nil {
			t.Fatalf("position %d: context.ctx nil during execution", i)
		}
		if s.gcSeen != first {
			t.Fatalf("position %d: context.ctx %p differs across the chain, want %p (one gin ctx per request)", i, s.gcSeen, first)
		}
	}
	// per-handler 释放时序：指针分叉时，前位 Context 在后位执行前必已释放
	//（前位 release 在前位 wrapper 返回时回放）；指针重合（池复用）时该
	// 指针的逐元素 nil→gc→nil 计数由 TestWrapHandlersPerElementLifecycleCounts
	// 以同步边界钉死，此处不重复。
	if snaps[0].p != snaps[1].p && snaps[0].p.ctx != nil {
		t.Fatal("position 0 context must be released before position 1 runs")
	}
	if snaps[2].p.ctx != nil {
		t.Fatal("terminal context must be released after the chain (defer face)")
	}
}

// wrapHandlers 链核心语义面（引擎级）：terminal handler 收到的 Context =
// newContext 包装（ctx 指向真 gin ctx）；链完成后 releaseContext 回放
// （ctx 归 nil）。0xd0e847 / 0xd0e8e0 装配顺序的引擎级行为化。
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

// 群组中间件 + wrapHandlers 混合链：组级 handler 逐元素包装（w6Router →
// e.Group(prefix, wrapHandlers(...)...)）与路由 handler 同一生命周期。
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

// itab 装配面：*router 同体满足 RouterGroup 与 RouterGroupExt 两接口
// （0x1b05ff8 九槽 = 后者内嵌前者 + 两增补槽的源级对应）、*mux 满足 Mux
// 接口，且 HandlerFunc 定义类型双向转换可用。
func TestInterfaceFaces(t *testing.T) {
	r, e := w6Router(t, "/itab")
	var rg RouterGroup = r
	var ext RouterGroupExt = r
	var mx Mux = &mux{engine: e}
	if _, ok := rg.(*router); !ok {
		t.Fatal("RouterGroup interface must be backed by *router")
	}
	if _, ok := ext.(*router); !ok {
		t.Fatal("RouterGroupExt interface must be backed by *router")
	}
	if _, ok := mx.(*mux); !ok {
		t.Fatal("Mux interface must be backed by *mux")
	}
	var hf HandlerFunc = func(c Context) {}
	if hf == nil {
		t.Fatal("HandlerFunc defined type face")
	}
}

// 增补槽行为面（d46765d 先例：冻结测试面契约、二进制无独立函数）：
// Handlers() 1:1 适配组级 gin 链——per-handler 包装下每 core handler 独立
// 一条，len==len(group.Handlers)（冻结断言 5 getter 组==5 的同公式形态）；
// RouteTable() 键=method+" "+joinPaths 绝对路径（含组前缀累积），值=组链 +
// terminal 全链（冻结断言 5+1==6 同公式形态）；返回浅拷贝。子组经 gin
// combineHandlers 继承父链（Handlers 语义与 gin 同源）。
func TestAugmentedSlotsRouteTableHandlers(t *testing.T) {
	r, e := w6Router(t, "/aug", func(c Context) {}, func(c Context) {})
	var ext RouterGroupExt = r
	if h := ext.Handlers(); len(h) != 2 {
		t.Fatalf("Handlers = %d, want 2 (1:1 per-element adaptation)", len(h))
	}
	ext.POST("/reg", func(c Context) {})
	ext.GET("/reg", func(c Context) {})
	routes := ext.RouteTable()
	post, ok := routes["POST /aug/reg"]
	if !ok {
		t.Fatalf("RouteTable missing POST /aug/reg: %v", routes)
	}
	if len(post) != 3 { // 组链 2 + terminal 1（全链记录，冻结 5+1 同公式）
		t.Fatalf("POST chain len = %d, want 3", len(post))
	}
	if _, ok := routes["GET /aug/reg"]; !ok {
		t.Fatal("RouteTable missing GET /aug/reg")
	}
	if _, ok := routes["DELETE /aug/reg"]; ok {
		t.Fatal("RouteTable must not contain unregistered DELETE /aug/reg")
	}
	// 浅拷贝面：改写返回表不触内部记录。
	routes["POST /aug/reg"] = nil
	if again := ext.RouteTable(); len(again["POST /aug/reg"]) != 3 {
		t.Fatal("RouteTable must return a copy, not the live map")
	}
	// 子组：前缀累积 + 父链继承（combineHandlers 语义）。
	sub := ext.Group("/sub", func(c Context) {})
	subv, ok := sub.(*router)
	if !ok {
		t.Fatal("Group must return *router concrete carrier")
	}
	subv.POST("/deep", func(c Context) {})
	if got, ok := subv.RouteTable()["POST /aug/sub/deep"]; !ok || len(got) != 4 {
		t.Fatalf("sub-group POST /aug/sub/deep chain = %d, want 4 (parent 2 + mw 1 + terminal 1)", len(got))
	}
	// mux.Group 返回值同样消费增补槽（冻结 w12/handlers 测试入口形态）。
	m := &mux{engine: e}
	g2 := m.Group("/aug2")
	g2.POST("/echo", func(c Context) {})
	r2 := g2.RouteTable()
	if _, ok := r2["POST /aug2/echo"]; !ok {
		t.Fatalf("mux-group RouteTable missing POST /aug2/echo: %v", r2)
	}
	if len(post) != 3 {
		t.Fatalf("chain len mutated? %d, want 3", len(post))
	}
	// 裸组 Handlers==0（无 handler 即无包装闭包；路由注册不改 group.Handlers
	// ——gin combineHandlers 只在注册树面合并）。
	if len(g2.Handlers()) != 0 {
		t.Fatalf("bare group Handlers = %d, want 0", len(g2.Handlers()))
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

// 反假绿翻转（外审整改第 5 项）：恒真常量守卫已删除；翻转证据改为在最终
// 字节上真实执行并登记（drop releaseContext / 整链收敛单闭包 / 方法串翻转
// / record 丢组链），FAIL 输出与 sha256 逐字节还原核对入 VR 登记面。
