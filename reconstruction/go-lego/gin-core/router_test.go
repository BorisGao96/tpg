package gincore

import (
	"fmt"
	"net/http"
	"net/http/httptest"
	"runtime"
	"sync"
	"sync/atomic"
	"testing"
	"time"
	"unsafe"

	"github.com/gin-gonic/gin"
)

// w6Router — 白盒构造：router{group: e.Group(prefix, wrapHandlers(handlers)...)}
// （New 属 wave7；struct 形状 = ELF desc 0xfc19a0 单字段 group 亲读，测试按
// 形状装配合法；路由记录入 routeRecords 辅助存储，不入结构体）。组级 handler
// 逐元素经 wrapHandlers 装配（per-handler 包装 = 0xd0e6f8/0xd0e6fb cap=len
// 装配面）。
func w6Router(t *testing.T, prefix string, handlers ...HandlerFunc) (*router, *gin.Engine) {
	t.Helper()
	gin.SetMode(gin.TestMode)
	e := gin.New()
	return &router{group: e.Group(prefix, wrapHandlers(handlers)...)}, e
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
	var rgIf RouterGroup = sub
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
	// 子组：前缀累积 + 父链继承（combineHandlers 语义）；Group 原始签名返回
	// RouterGroup 静态型，扩展槽经 AsExt 适配层取回（外审 R4H 第 3 项面）。
	sub := ext.Group("/sub", func(c Context) {})
	subExt, ok := AsExt(sub)
	if !ok {
		t.Fatal("nested Group must carry RouterGroupExt via AsExt adapter")
	}
	subExt.POST("/deep", func(c Context) {})
	if got, ok := subExt.RouteTable()["POST /aug/sub/deep"]; !ok || len(got) != 4 {
		t.Fatalf("sub-group POST /aug/sub/deep chain = %d, want 4 (parent 2 + mw 1 + terminal 1)", len(got))
	}
	// mux.Group 返回值同样经 AsExt 消费增补槽（冻结 w12/handlers 测试入口形态）。
	m := &mux{engine: e}
	g2 := m.Group("/aug2")
	g2.POST("/echo", func(c Context) {})
	g2ext, ok := AsExt(g2)
	if !ok {
		t.Fatal("mux.Group must carry RouterGroupExt via AsExt adapter")
	}
	r2 := g2ext.RouteTable()
	if _, ok := r2["POST /aug2/echo"]; !ok {
		t.Fatalf("mux-group RouteTable missing POST /aug2/echo: %v", r2)
	}
	if len(post) != 3 {
		t.Fatalf("chain len mutated? %d, want 3", len(post))
	}
	// 裸组 Handlers==0（无 handler 即无包装闭包；路由注册不改 group.Handlers
	// ——gin combineHandlers 只在注册树面合并）。
	if len(g2ext.Handlers()) != 0 {
		t.Fatalf("bare group Handlers = %d, want 0", len(g2ext.Handlers()))
	}
}

// 结构布局面（外审 R4H 第 2 项）：router 恢复 ELF desc 0xfc19a0 单字段形态
// ——size 8B、group @0x0；mux 同面（desc 0xfc1920 单字段 engine）。增补记录
// 不入结构体（routeRecords 辅助存储承载）。
func TestRouterStructLayoutFace(t *testing.T) {
	if unsafe.Sizeof(router{}) != 8 {
		t.Fatalf("router size = %d, want 8 (ELF desc 0xfc19a0 single field)", unsafe.Sizeof(router{}))
	}
	var r router
	if unsafe.Offsetof(r.group) != 0 {
		t.Fatalf("router.group offset = %d, want 0", unsafe.Offsetof(r.group))
	}
	if unsafe.Sizeof(mux{}) != 8 {
		t.Fatalf("mux size = %d, want 8 (ELF desc 0xfc1920 single field)", unsafe.Sizeof(mux{}))
	}
	var mx mux
	if unsafe.Offsetof(mx.engine) != 0 {
		t.Fatalf("mux.engine offset = %d, want 0", unsafe.Offsetof(mx.engine))
	}
}

// Mux.Group 声明返回型面（外审 R4H 第 1 项）：编译期钉 Mux.Group 返回
// RouterGroup（签名串 0xf0ab21 core.RouterGroup 精确一致）与九方法 Group
// 签名。返回 RouterGroupExt 或任何其他型在两行钉上编译失败。
func TestMuxGroupReturnSignatureFace(t *testing.T) {
	m := Mux(&mux{engine: gin.New()})
	var rg RouterGroup = m.Group("/sig")
	if rg == nil {
		t.Fatal("Mux.Group must return a RouterGroup interface value")
	}
	var _ func(RouterGroup, string, ...HandlerFunc) RouterGroup = RouterGroup.Group
	var _ interface {
		Group(relativePath string, handlers ...HandlerFunc) RouterGroup
		ServeHTTP(w http.ResponseWriter, req *http.Request)
	} = (*mux)(nil)
	var _ interface {
		Group(relativePath string, handlers ...HandlerFunc) RouterGroup
		ServeHTTP(w http.ResponseWriter, req *http.Request)
	} = Mux((*mux)(nil))
}

// 嵌套 Group 扩展能力传递面（外审 R4H 第 3 项）：mux.Group → AsExt → 子组
// （ext.Group 静态返回 RouterGroup，原始签名不变）→ 再 AsExt → 扩展槽可用
// （RouteTable 前缀累积/链继承/Handlers）。经具体类型断言绕过的形态在此
// 无效（断言目标=扩展接口非 *router）。
func TestNestedGroupExtAdapterFace(t *testing.T) {
	_, e := w6Router(t, "")
	m := &mux{engine: e}
	top, ok := AsExt(m.Group("/v1", func(c Context) {}))
	if !ok {
		t.Fatal("top-level Group must carry RouterGroupExt")
	}
	sub := top.Group("/chat", func(c Context) {}) // 静态 RouterGroup（九方法 Group 原始签名）
	subExt, ok := AsExt(sub)
	if !ok {
		t.Fatal("nested Group must carry RouterGroupExt via AsExt adapter")
	}
	subExt.POST("/deep", func(c Context) {})
	got, ok := subExt.RouteTable()["POST /v1/chat/deep"]
	if !ok || len(got) != 3 {
		t.Fatalf("nested RouteTable chain = %d, want 3 (top 1 + sub mw 1 + terminal 1)", len(got))
	}
	if h := top.Handlers(); len(h) != 1 {
		t.Fatalf("top Handlers = %d, want 1", len(h))
	}
}

// 记录隔离面：两 router 各自记录互不污染；裸组 RouteTable 返回非 nil 空表
// （与 v2 结构体字段形态观测一致）；记录随 router 不泄漏由 routeRecords 键
// 设计承载（*gin.RouterGroup 键 + SetFinalizer，见 router.go 注）。
func TestRouteTableRecordIsolation(t *testing.T) {
	_, e := w6Router(t, "")
	m := &mux{engine: e}
	a, _ := AsExt(m.Group("/a"))
	b, _ := AsExt(m.Group("/b"))
	a.POST("/reg", func(c Context) {})
	if _, ok := b.RouteTable()["POST /a/reg"]; ok {
		t.Fatal("router b must not see router a's record")
	}
	if got := b.RouteTable(); got == nil || len(got) != 0 {
		t.Fatalf("fresh router RouteTable = %v, want non-nil empty", got)
	}
}

func TestRouteTableSurvivesFailedRegistration(t *testing.T) {
	r, e := w6Router(t, "/dup")
	m := &mux{engine: e}
	var hit string
	first := func(c Context) { hit = "first" }
	second := func(c Context) { hit = "second" }
	r.POST("/x", first)
	func() {
		defer func() {
			if recover() == nil {
				t.Fatal("duplicate POST registration must panic (gin face)")
			}
		}()
		r.POST("/x", second)
	}()
	rt := r.RouteTable()
	if got, ok := rt["POST /dup/x"]; !ok || len(got) != 1 {
		t.Fatalf("POST /dup/x record = %v, want exactly the first registration", rt)
	}
	hit = ""
	rt["POST /dup/x"][0](nil)
	if hit != "first" {
		t.Fatalf("recorded POST /dup/x handler ran as %q, want first (failed duplicate must not overwrite)", hit)
	}
	if w := w6Get(t, m, http.MethodPost, "/dup/x"); w.Code != 200 || hit != "first" {
		t.Fatalf("dispatch code=%d hit=%q, want 200 first (record must be the first successful registration)", w.Code, hit)
	}
	third := func(c Context) { hit = "third" }
	r.Any("/y", second)
	func() {
		defer func() {
			if recover() == nil {
				t.Fatal("duplicate Any registration must panic (gin face)")
			}
		}()
		r.Any("/y", third)
	}()
	rt = r.RouteTable()
	for _, method := range []string{
		http.MethodGet, http.MethodPost, http.MethodPut, http.MethodPatch,
		http.MethodHead, http.MethodOptions, http.MethodDelete,
		http.MethodConnect, http.MethodTrace,
	} {
		got, ok := rt[method+" /dup/y"]
		if !ok || len(got) != 1 {
			t.Fatalf("Any %s /dup/y record = %v, want exactly 1 (first Any only)", method, got)
		}
		hit = ""
		got[0](nil)
		if hit != "second" {
			t.Fatalf("recorded Any %s /dup/y handler ran as %q, want second (failed duplicate must not overwrite)", method, hit)
		}
	}
	if len(rt) != 10 {
		t.Fatalf("RouteTable keys = %d, want 10 (POST /dup/x + Any nine)", len(rt))
	}
}

func TestAnyPartialRegistrationConsistency(t *testing.T) {
	r, e := w6Router(t, "/part")
	m := &mux{engine: e}
	var hit string
	first := func(c Context) { hit = "first" }
	anyH := func(c Context) { hit = "any" }
	r.POST("/x", first)
	func() {
		defer func() {
			if recover() == nil {
				t.Fatal("Any over an existing POST must panic (gin anyMethods order face)")
			}
		}()
		r.Any("/x", anyH)
	}()
	rt := r.RouteTable()
	if len(rt) != 2 {
		t.Fatalf("RouteTable keys = %d, want 2 (first POST + the partial GET)", len(rt))
	}
	post, ok := rt["POST /part/x"]
	if !ok || len(post) != 1 {
		t.Fatalf("POST /part/x record = %v, want exactly the first registration", post)
	}
	hit = ""
	post[0](nil)
	if hit != "first" {
		t.Fatalf("recorded POST /part/x handler ran as %q, want first", hit)
	}
	get, ok := rt["GET /part/x"]
	if !ok || len(get) != 1 {
		t.Fatalf("partial Any must record the registered GET prefix, table = %v", rt)
	}
	hit = ""
	get[0](nil)
	if hit != "any" {
		t.Fatalf("recorded GET /part/x handler ran as %q, want any", hit)
	}
	if w := w6Get(t, m, http.MethodGet, "/part/x"); w.Code != 200 || hit != "any" {
		t.Fatalf("partial GET dispatch code=%d hit=%q, want 200 any", w.Code, hit)
	}
	if w := w6Get(t, m, http.MethodPost, "/part/x"); w.Code != 200 || hit != "first" {
		t.Fatalf("POST dispatch code=%d hit=%q, want 200 first (gin keeps the first registration)", w.Code, hit)
	}
	r2, _ := w6Router(t, "/part2")
	r2.GET("/z", first)
	func() {
		defer func() {
			if recover() == nil {
				t.Fatal("Any over an existing GET must panic at the first method")
			}
		}()
		r2.Any("/z", anyH)
	}()
	rt2 := r2.RouteTable()
	if len(rt2) != 1 {
		t.Fatalf("RouteTable keys = %d, want 1 (no registration before the first-method conflict)", len(rt2))
	}
	g2, ok := rt2["GET /part2/z"]
	if !ok || len(g2) != 1 {
		t.Fatalf("GET /part2/z record = %v, want exactly the first registration", g2)
	}
	hit = ""
	g2[0](nil)
	if hit != "first" {
		t.Fatalf("recorded GET /part2/z handler ran as %q, want first", hit)
	}
}

func w6RecordedRouterKey(t *testing.T, e *gin.Engine, prefix, rel string) *gin.RouterGroup {
	t.Helper()
	r := &router{group: e.Group(prefix)}
	r.POST(rel, func(c Context) {})
	return r.group
}

func waitForRecordRemoval(t *testing.T, key *gin.RouterGroup, within time.Duration) {
	t.Helper()
	deadline := time.Now().Add(within)
	for {
		runtime.GC()
		if _, ok := routeRecords.Load(key); !ok {
			return
		}
		if time.Now().After(deadline) {
			t.Fatal("routeRecords entry for unreachable router was not reclaimed (SetFinalizer face)")
		}
		time.Sleep(2 * time.Millisecond)
	}
}

func TestRouteRecordsFinalizerLifecycle(t *testing.T) {
	gin.SetMode(gin.TestMode)
	e := gin.New()
	keyA := w6RecordedRouterKey(t, e, "/fin/a", "/reg")
	rb := &router{group: e.Group("/fin/b")}
	rb.POST("/reg", func(c Context) {})
	keyB := rb.group
	if _, ok := routeRecords.Load(keyA); !ok {
		t.Fatal("router A record must exist right after construction")
	}
	if _, ok := routeRecords.Load(keyB); !ok {
		t.Fatal("router B record must exist while reachable")
	}
	waitForRecordRemoval(t, keyA, 10*time.Second)
	if _, ok := routeRecords.Load(keyB); !ok {
		t.Fatal("reclaiming unreachable router A must not delete live router B's record")
	}
	runtime.KeepAlive(rb)
	rb = nil
	waitForRecordRemoval(t, keyB, 10*time.Second)
}

func TestRouteRecordsConcurrentConsistency(t *testing.T) {
	gin.SetMode(gin.TestMode)
	writers := make([]*router, 6)
	for i := 0; i < 6; i++ {
		writers[i] = &router{group: gin.New().Group(fmt.Sprintf("/cc%d", i))}
	}
	stop := make(chan struct{})
	var rwg sync.WaitGroup
	rwg.Add(1)
	go func() {
		defer rwg.Done()
		for {
			select {
			case <-stop:
				return
			default:
				for _, w := range writers {
					_ = w.RouteTable()
				}
			}
		}
	}()
	var wwg sync.WaitGroup
	for i := 1; i < 6; i++ {
		i := i
		wwg.Add(1)
		go func() {
			defer wwg.Done()
			for j := 0; j < 20; j++ {
				writers[i].POST(fmt.Sprintf("/r%d", j), func(c Context) {})
			}
		}()
	}
	wwg.Wait()
	close(stop)
	rwg.Wait()
	for i := 1; i < 6; i++ {
		rt := writers[i].RouteTable()
		if len(rt) != 20 {
			t.Fatalf("writer %d RouteTable len = %d, want 20", i, len(rt))
		}
		for j := 0; j < 20; j++ {
			key := fmt.Sprintf("POST /cc%d/r%d", i, j)
			got, ok := rt[key]
			if !ok || len(got) != 1 {
				t.Fatalf("writer %d key %q chain = %d, want 1", i, key, len(got))
			}
		}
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
