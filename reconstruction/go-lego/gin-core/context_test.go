package gincore

import (
	stdctx "context"
	"html/template"
	"net/http/httptest"
	"strings"
	"sync"
	"testing"
	"unsafe"

	"github.com/gin-gonic/gin"
	"go.uber.org/zap"

	"v.src.corp.qihoo.net/soweb/go-lego/pkg/errno"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/trace"
	ent "v.src.corp.qihoo.net/soweb/go-lego/quc/entity"
)

func ginCtx(body string) (*gin.Context, *httptest.ResponseRecorder) {
	gin.SetMode(gin.TestMode)
	w := httptest.NewRecorder()
	c, _ := gin.CreateTestContext(w)
	if body != "" {
		c.Request = httptest.NewRequest("POST", "/x?kv=1%20b", strings.NewReader(body))
		c.Request.Header.Set("Content-Type", "application/json")
	} else {
		c.Request = httptest.NewRequest("GET", "/x", nil)
	}
	return c, w
}

// 存取键行为面（asm 键值亲读的行为化）：init/RawData 往返 + Payload/
// GraphPayload + RequestID/SetRequestID + UserID/UserName + Alias +
// IsInner/setIsInner + setClientIP/ClientIP + setDebugVal/IsDebug/DebugVal +
// setLogger/Logger + setTrace/Trace/disableTrace。
func TestContextStoreRoundTrips(t *testing.T) {
	c, _ := ginCtx(`{"a":1}`)
	cc := newContext(c).(*context)
	defer releaseContext(cc)

	cc.init()
	raw := cc.RawData()
	if string(raw) != `{"a":1}` {
		t.Fatalf("RawData = %q", raw)
	}
	if _, ok := c.Get("_body_"); !ok {
		t.Fatal("_body_ key face wrong")
	}
}

// 存取键行为面（asm 键值亲读的行为化）：Payload 族 + RequestID/UserID/
// UserName/Alias/IsInner/ClientIP/DebugVal/Logger/Trace + abortError。
func TestContextStoreKeysRoundTrip(t *testing.T) {
	c, _ := ginCtx("")
	cc := newContext(c).(*context)
	defer releaseContext(cc)

	cc.Payload("pv")
	if v, ok := c.Get("_payload_"); !ok || v != "pv" {
		t.Fatalf("Payload face wrong: %v %v", v, ok)
	}
	cc.GraphPayload("gv")
	if v, ok := c.Get("_graph_payload_"); !ok || v != "gv" {
		t.Fatalf("GraphPayload face wrong: %v %v", v, ok)
	}
	cc.SetRequestID("rid-1")
	if cc.RequestID() != "rid-1" {
		t.Fatalf("RequestID = %q", cc.RequestID())
	}
	c.Set("_user_id_", int64(9))
	if cc.UserID() != 9 {
		t.Fatal("UserID face wrong")
	}
	c.Set("_user_name_", "u")
	if cc.UserName() != "u" {
		t.Fatal("UserName face wrong")
	}
	c.Set("_alias_", "al")
	if cc.Alias() != "al" {
		t.Fatal("Alias face wrong")
	}
	cc.setIsInner(true)
	if !cc.IsInner() {
		t.Fatal("IsInner face wrong")
	}
	cc.setClientIP("192.0.2.7")
	if cc.ClientIP() != "192.0.2.7" {
		t.Fatal("ClientIP face wrong")
	}
	cc.setDebugVal("dbg")
	if !cc.IsDebug() || cc.DebugVal() != "dbg" {
		t.Fatal("debug faces wrong")
	}
	l := zap.NewNop()
	cc.setLogger(l)
	if cc.Logger() != l {
		t.Fatal("Logger face wrong")
	}
	cc.SetLoggerRequestID("r1")
	cc.SetLoggerTraceID("t1")
	// _logger_ 未命中：零 Logger 直入 zap clone（0xd0bfef 无 nil 早退——
	// zap 内部解引用 panic = 原始收敛路径）。需独立 gin ctx（本 cc 已 setLogger）。
	{
		c2, _ := ginCtx("")
		cc2 := newContext(c2).(*context)
		defer releaseContext(cc2)
		func() {
			defer func() {
				if r := recover(); r == nil {
					t.Fatal("SetLoggerRequestID with no _logger_ must panic via nil logger (0xd0bfef no-early-return)")
				}
			}()
			cc2.SetLoggerRequestID("no-logger")
		}()
	}
	// _logger_ 存错误类型：断言失配 panic（0xd0c0f2 panicdottypeE）。
	c.Set("_logger_", "not-a-logger")
	func() {
		defer func() {
			if r := recover(); r == nil {
				t.Fatal("SetLoggerRequestID on wrong-typed _logger_ must panic (0xd0c0f2)")
			}
		}()
		cc.SetLoggerRequestID("wrong-type")
	}()
	c.Set("_logger_", 42)
	func() {
		defer func() {
			if r := recover(); r == nil {
				t.Fatal("SetLoggerTraceID on wrong-typed _logger_ must panic (0xd0c312)")
			}
		}()
		cc.SetLoggerTraceID("wrong-type")
	}()

	tr := &fakeTraceT{}
	cc.setTrace(tr)
	if cc.Trace() != tr {
		t.Fatal("Trace face wrong")
	}
	cc.disableTrace()
	if cc.Trace() != nil {
		t.Fatal("disableTrace must nil the trace")
	}

	if got := cc.abortError(); got != nil {
		t.Fatal("abortError must start nil")
	}
	cc.AbortWithError(fakeErrno{http: 400})
	if !c.IsAborted() {
		t.Fatal("AbortWithError must abort")
	}
	if _, ok := c.Get("_abort_error_"); !ok {
		t.Fatal("_abort_error_ key face wrong")
	}
	// abortError 取回面 = assertE2I(errno.Error)（0xd0d339 亲读）：
	// AbortWithError 存整个 errno.Error 接口值，取回即原值。
	if got := cc.abortError(); got == nil || got.GetHttpCode() != 400 {
		t.Fatalf("abortError = %v, want http 400", got)
	}
	// 非 errno.Error 型存储（仅 error 接口）：assertE2I 失配 panic（原始
	// 无防御——errFace 不满足 errno.Error 六方法）。
	c.Set("_abort_error_", errFace{})
	func() {
		defer func() {
			if r := recover(); r == nil {
				t.Fatal("abortError on non-errno.Error stored value must panic (assertE2I)")
			}
		}()
		_ = cc.abortError()
	}()
}

type errFace struct{}

func (errFace) Error() string { return "face-err" }

type fakeErrno struct {
	http int
	biz  int
	msg  string
}

func (f fakeErrno) GetHttpCode() int     { return f.http }
func (f fakeErrno) GetBusinessCode() int { return f.biz }
func (f fakeErrno) GetMsg() string       { return f.msg }
func (f fakeErrno) GetErr() error        { return nil }
func (f fakeErrno) ToString() string     { return f.msg }
func (f fakeErrno) WithErr(err error) errno.Error {
	return f
}

type fakeTraceT struct{ trace.T }

// GetQihooUser/GetQihooQid：_qihoo_user_info_ 键 + *UserInfo 断言 + 值拷贝。
func TestGetQihooUserFaces(t *testing.T) {
	c, _ := ginCtx("")
	cc := newContext(c).(*context)
	defer releaseContext(cc)
	if cc.GetQihooUser() != (ent.UserInfo{}) {
		t.Fatal("GetQihooUser default must be zero")
	}
	if cc.GetQihooQid() != "" {
		t.Fatal("GetQihooQid default empty")
	}
	u := &ent.UserInfo{Qid: "q9", Username: "u9"}
	c.Set("_qihoo_user_info_", u)
	got := cc.GetQihooUser()
	if got.Qid != "q9" || got.Username != "u9" {
		t.Fatalf("GetQihooUser = %+v", got)
	}
	u.Qid = "changed" // 值拷贝 = 每次调用时从活指针拷贝——后续修改可见
	if got := cc.GetQihooUser(); got.Qid != "changed" {
		t.Fatalf("GetQihooUser must copy live value: %q", got.Qid)
	}
	if cc.GetQihooQid() != "changed" {
		t.Fatal("GetQihooQid reads live pointer (asm 直接解引用形态)")
	}
}

// DebugOutput 三重门（IsDebug + _inner_ip_ true + [][]any 断言）+ 追加面。
func TestDebugOutputGates(t *testing.T) {
	c, _ := ginCtx("")
	cc := newContext(c).(*context)
	defer releaseContext(cc)
	cc.DebugOutput("n", "v") // 全门关闭——无 panic 无效果
	if len(cc.GetDebugOutput()) != 0 {
		t.Fatal("closed gates must not append")
	}
	c.Set("_debug_info", [][]any{})
	cc.setDebugVal("on")
	cc.DebugOutput("n1", "v1") // _inner_ip_ 缺失仍早退
	if len(cc.GetDebugOutput()) != 0 {
		t.Fatal("missing _inner_ip_ must not append")
	}
	cc.setIsInner(true)
	cc.DebugOutput("n2", "v2")
	entries := cc.GetDebugOutput()
	if len(entries) != 1 || entries[0][0] != "n2" || entries[0][1] != "v2" {
		t.Fatalf("entries = %v", entries)
	}
	// _debug_info 存错误类型：[][]any 断言失配 panic（0xd0de29 panicdottypeE，
	// 原始无防御语义——非空切片吞断言）。
	c.Set("_debug_info", "wrong-type")
	func() {
		defer func() {
			if r := recover(); r == nil {
				t.Fatal("DebugOutput on wrong-typed _debug_info must panic (0xd0de29)")
			}
		}()
		cc.DebugOutput("n3", "v3")
	}()
	// _inner_ip_ 存错误类型：bool 断言失配 panic（0xd0de38 panicdottypeE）。
	c.Set("_debug_info", [][]any{})
	c.Set("_inner_ip_", "yes")
	func() {
		defer func() {
			if r := recover(); r == nil {
				t.Fatal("DebugOutput on wrong-typed _inner_ip_ must panic (0xd0de38)")
			}
		}()
		cc.DebugOutput("n4", "v4")
	}()
}

// DebugOutput 变参展开面：entry = append([]any{a}, args...)（0xd0dca0
// newobject([1]any) + growslice/typedslicecopy 亲读）——零参单元素、
// 多参扁平展开、全部落同一 entry。
func TestDebugOutputVariadicEntryFace(t *testing.T) {
	c, _ := ginCtx("")
	cc := newContext(c).(*context)
	defer releaseContext(cc)
	cc.setDebugVal("on")
	cc.setIsInner(true)
	cc.DebugOutput("only-name")
	cc.DebugOutput("k", "v1", "v2", 3)
	entries := cc.GetDebugOutput()
	if len(entries) != 2 {
		t.Fatalf("entries len = %d, want 2", len(entries))
	}
	if len(entries[0]) != 1 || entries[0][0] != "only-name" {
		t.Fatalf("zero-arg entry = %v, want [only-name]", entries[0])
	}
	if len(entries[1]) != 4 || entries[1][0] != "k" || entries[1][1] != "v1" || entries[1][2] != "v2" || entries[1][3] != 3 {
		t.Fatalf("variadic entry = %v, want [k v1 v2 3]", entries[1])
	}
}

// midParse 全路（0xd0d0e0）：分段/数字/窗长面。
func TestMidParse(t *testing.T) {
	if mid, ok := midParse(""); mid != "" || ok {
		t.Fatal("empty cookie must fail")
	}
	if _, ok := midParse("nodot"); ok {
		t.Fatal("single segment must fail")
	}
	if _, ok := midParse("a.bx.c"); ok {
		t.Fatal("bad n must fail")
	}
	// start=n+2；mid = cookie[2:start] + cookie[start+15:]，len==32。
	long := "ab.0." + strings.Repeat("x", 44) // len=49, parts[1]="0" → start=2
	mid, ok := midParse(long)
	if !ok || len(mid) != 32 {
		t.Fatalf("midParse(49-char, n=0) = (%q, %v), want 32-char success", mid, ok)
	}
	if _, ok := midParse(long + "x"); ok {
		t.Fatal("len 50 must fail")
	}
}

// 生命周期：newContext/releaseContext 池化往返 + itab 装配。
func TestPoolLifecycle(t *testing.T) {
	c, _ := ginCtx("")
	ctxIface := newContext(c)
	cc := ctxIface.(*context)
	if cc.ctx != c {
		t.Fatal("newContext must wire gin ctx")
	}
	releaseContext(ctxIface)
	if cc.ctx != nil {
		t.Fatal("releaseContext must nil the gin ctx")
	}
	cc2 := newContext(c).(*context)
	if cc2 != cc {
		// sync.Pool 允许 GC 丢弃池项（Get 可能新建）——仅钉"release 后 Get
		// 不 panic 且对象可用"契约，不钉必复用（时序不可依赖）。
		t.Log("pool dropped the item (allowed by sync.Pool contract)")
	}
	releaseContext(cc2)
}

// HTTP 方法面：Method/Host/Path/GetHeader/SetHeader/Status/JSON/String/
// HTML 恒 200/ShouldBindJSON/ShouldBindQuery/RequestInputParams/URI。
func TestHTTPMethodFaces(t *testing.T) {
	c, w := ginCtx(`{"k":1}`)
	c.Request.Host = "h1.example"
	c.Request.Header.Set("X-Probe", "pv")
	cc := newContext(c).(*context)
	defer releaseContext(cc)

	if cc.Method() != "POST" || cc.Host() != "h1.example" || cc.Path() != "/x" {
		t.Fatalf("method/host/path = %q/%q/%q", cc.Method(), cc.Host(), cc.Path())
	}
	if cc.GetHeader("X-Probe") != "pv" {
		t.Fatal("GetHeader face wrong")
	}
	cc.SetHeader("X-Set", "sv")
	if w.Header().Get("X-Set") != "sv" {
		t.Fatalf("SetHeader face wrong (response header): %q", w.Header().Get("X-Set"))
	}
	var bind map[string]int
	if err := cc.ShouldBindJSON(&bind); err != nil || bind["k"] != 1 {
		t.Fatalf("ShouldBindJSON = %v %v", err, bind)
	}
	var qb struct {
		KV string `form:"kv"`
	}
	if err := cc.ShouldBindQuery(&qb); err != nil || qb.KV != "1 b" {
		t.Fatalf("ShouldBindQuery = %v %+v", err, qb)
	}
	if cc.RequestInputParams().Get("kv") != "1 b" { // POST + query 面同源（ParseForm 合并）
		t.Fatalf("RequestInputParams = %v", cc.RequestInputParams())
	}
	cc.JSON(201, map[string]int{"z": 1})
	if w.Code != 201 || !strings.Contains(w.Body.String(), `"z":1`) {
		t.Fatalf("JSON = %d %s", w.Code, w.Body.String())
	}
	w.Body.Reset()
	// HTML 无 code 参数恒 200（asm 0xc8 常量内嵌、name+".html" concat
	// 亲读）——gin 测试面需模板；用空模板集。
	r := gin.New()
	r.SetHTMLTemplate(template.Must(template.New("t.html").Parse("T")))
	r.GET("/h", func(gc *gin.Context) { newContext(gc).HTML("t", nil) })
	w2 := httptest.NewRecorder()
	r.ServeHTTP(w2, httptest.NewRequest("GET", "/h", nil))
	if w2.Code != 200 {
		t.Fatalf("HTML code = %d, want forced 200", w2.Code)
	}
	w.Body.Reset()
	cc.String(200, "s-%d", 3)
	if !strings.Contains(w.Body.String(), "s-3") {
		t.Fatalf("String = %s", w.Body.String())
	}
	// Status 面：直呼等价（recorder 首写语义下与 gin.Status 行为一致——
	// 两者都落 WriteHeader(404)，断言 Written 位而非 Code，因为 recorder
	// 在 WriteHeader 前已初始化 Code=200 语义随 gin responseWriter 懒写）。
	w3 := httptest.NewRecorder()
	gc2, _ := gin.CreateTestContext(w3)
	gc2.Request = httptest.NewRequest("GET", "/", nil)
	ccs := newContext(gc2).(*context)
	ccs.Status(404)
	if ccs.ctx.Writer.Status() != 404 {
		t.Fatalf("Status stored = %d, want 404 (gin responseWriter lazy-flush semantics)", ccs.ctx.Writer.Status())
	}
	uri := cc.URI()
	if !strings.Contains(uri, "kv=1 b") || strings.Contains(uri, "%20") {
		t.Fatalf("URI = %q (QueryUnescape face)", uri)
	}
}

// Next 链推进 + Copy + RequestContext。
func TestChainFaces(t *testing.T) {
	order := []string{}
	r := gin.New()
	r.GET("/chain", func(gc *gin.Context) { order = append(order, "h1"); gc.Next() },
		func(gc *gin.Context) { order = append(order, "h2") })
	w2 := httptest.NewRecorder()
	req2 := httptest.NewRequest("GET", "/chain", nil)
	r.ServeHTTP(w2, req2)
	if len(order) != 2 || order[0] != "h1" || order[1] != "h2" {
		t.Fatalf("Next chain = %v", order)
	}
	// gin-core Next 直呼形态：真 gin ctx + engine 上下文中独立调用
	gc, _ := gin.CreateTestContext(httptest.NewRecorder())
	gc.Request = httptest.NewRequest("GET", "/", nil)
	cc := newContext(gc).(*context)
	defer releaseContext(cc)
	cc.Next() // 空 handler 链 = no-op（index 推进无越界）
	if cp := cc.Copy(); cp == nil {
		t.Fatal("Copy must return non-nil")
	}
	_ = cc.RequestContext()
}

func TestStdContextEmbeddedMethodSets(t *testing.T) {
	tr := trace.New("tid-methodset")
	lg := zap.NewNop()
	s := StdContext{Context: stdctx.Background(), Trace: tr, Logger: lg}
	var _ stdctx.Context = s
	var _ stdctx.Context = &s
	var _ trace.T = s
	var _ trace.T = &s
	if unsafe.Sizeof(s) != 40 {
		t.Fatalf("StdContext size = %d, want 40", unsafe.Sizeof(s))
	}
	if unsafe.Offsetof(s.Context) != 0 || unsafe.Offsetof(s.Trace) != 16 || unsafe.Offsetof(s.Logger) != 32 {
		t.Fatalf("StdContext offsets = %d/%d/%d, want 0/16/32",
			unsafe.Offsetof(s.Context), unsafe.Offsetof(s.Trace), unsafe.Offsetof(s.Logger))
	}
	if dl, ok := s.Deadline(); ok || !dl.IsZero() {
		t.Fatalf("Deadline = (%v, %v), want zero-time false", dl, ok)
	}
	if s.Done() != nil || s.Err() != nil || s.Value("k") != nil {
		t.Fatal("Context promotion face wrong")
	}
	if (&s).Err() != nil || (&s).Value("k") != nil {
		t.Fatal("pointer-form Context promotion face wrong")
	}
	if s.ID() != "tid-methodset" || (&s).ID() != "tid-methodset" {
		t.Fatal("Trace ID promotion wrong")
	}
	req := &trace.Request{Method: "GET", DecodedURL: "/p"}
	if got := s.WithRequest(req); got != tr {
		t.Fatal("WithRequest promotion must return underlying *trace.Trace")
	}
	if got := (&s).AppendSQL(&trace.SQL{SQL: "SELECT 1"}); got != tr {
		t.Fatal("AppendSQL promotion must return underlying *trace.Trace")
	}
	if got := s.WithResponse(&trace.Response{HttpCode: 200}); got != tr {
		t.Fatal("WithResponse promotion must return underlying *trace.Trace")
	}
	if tr.Request != req || len(tr.SQLs) != 1 || tr.Response == nil {
		t.Fatal("promoted trace methods must mutate the underlying *trace.Trace")
	}
	s.Debug("d")
	s.Warn("w")
	(&s).Info("i")
	if (&s).Level() != lg.Level() {
		t.Fatalf("Level = %v, want logger Level %v", (&s).Level(), lg.Level())
	}
	if (&s).Core() == nil {
		t.Fatal("Core promotion nil")
	}
	if err := (&s).Sync(); err != nil {
		t.Fatalf("Sync promotion = %v", err)
	}
	if s.Sugar() == nil {
		t.Fatal("Sugar promotion nil")
	}
	if (&s).Sugar() == nil {
		t.Fatal("pointer-form Sugar promotion nil")
	}
	if s.Named("n") == nil || (&s).Named("n") == nil {
		t.Fatal("Named promotion nil")
	}
	if s.WithOptions() == nil || (&s).WithOptions() == nil {
		t.Fatal("WithOptions promotion nil")
	}
	if s.With(zap.String("k", "v")) == nil {
		t.Fatal("With promotion nil")
	}
}

func TestRequestContextAssemblesStdContext(t *testing.T) {
	c, _ := ginCtx("")
	cc := newContext(c).(*context)
	defer releaseContext(cc)
	tr := trace.New("tid-rc")
	lg := zap.NewNop()
	c.Set("_trace_", tr)
	c.Set("_logger_", lg)
	s := cc.RequestContext()
	if s.Context != stdctx.Background() {
		t.Fatal("RequestContext Context field must be context.Background()")
	}
	if s.Trace != trace.T(tr) {
		t.Fatal("RequestContext Trace field must equal preset trace")
	}
	if s.Logger != lg {
		t.Fatal("RequestContext Logger field must equal preset logger")
	}
	if s.ID() != "tid-rc" {
		t.Fatal("promoted trace ID through StdContext wrong")
	}

	c2, _ := ginCtx("")
	cc2 := newContext(c2).(*context)
	defer releaseContext(cc2)
	s2 := cc2.RequestContext()
	if s2.Context != stdctx.Background() {
		t.Fatal("missing-key RequestContext must still carry background context")
	}
	if s2.Trace != nil || s2.Logger != nil {
		t.Fatalf("missing keys must leave Trace/Logger nil, got %v/%v", s2.Trace, s2.Logger)
	}
	cc2.disableTrace()
	s3 := cc2.RequestContext()
	if s3.Trace != nil {
		t.Fatal("nil trace sentinel must leave Trace nil")
	}
	if s3.Logger != nil {
		t.Fatal("missing logger must stay nil")
	}
	c2.Set("_logger_", "not-a-logger")
	func() {
		defer func() {
			if r := recover(); r == nil {
				t.Fatal("wrong-typed _logger_ must panic (panic-form assertion)")
			}
		}()
		_ = cc2.RequestContext()
	}()
}

type foreignContext struct{ Context }

func TestDisableTracePackageFunc(t *testing.T) {
	c, _ := ginCtx("")
	cc := newContext(c).(*context)
	defer releaseContext(cc)
	c.Set("_trace_", trace.New("tid-dt"))
	if cc.TraceDisabled() {
		t.Fatal("fresh trace must not be disabled")
	}
	var ctx Context = cc
	DisableTrace(ctx)
	if !cc.TraceDisabled() {
		t.Fatal("DisableTrace must install the nil trace sentinel")
	}
	if cc.Trace() != nil {
		t.Fatal("DisableTrace must clear trace")
	}
	func() {
		defer func() {
			if r := recover(); r == nil {
				t.Fatal("DisableTrace on non-*context dynamic type must panic (assertion path)")
			}
		}()
		DisableTrace(foreignContext{})
	}()
}

func TestNewContextPanicAssertShape(t *testing.T) {
	realPool := contextPool
	contextPool = &sync.Pool{New: func() any { return &context{} }}
	defer func() { contextPool = realPool }()
	drain := func() {
		for i := 0; i < 512; i++ {
			if contextPool.Get() == nil {
				break
			}
		}
	}
	defer drain()
	c, _ := ginCtx("")
	cc := newContext(c).(*context)
	if cc.ctx != c {
		t.Fatal("newContext must wire gin ctx")
	}
	releaseContext(cc)
	if cc.ctx != nil {
		t.Fatal("releaseContext must nil gin ctx before pool Put")
	}
	c2, _ := ginCtx("")
	var cc2 *context
	sawReuse := false
	for i := 0; i < 256 && !sawReuse; i++ {
		cc2 = newContext(c2).(*context)
		releaseContext(cc2)
		sawReuse = cc2 == cc
	}
	cc2 = newContext(c2).(*context)
	if !sawReuse {
		t.Log("pool reuse not observed within 256 rounds (per-P locality is not a sync.Pool contract)")
	}
	if cc2.ctx != c2 {
		t.Fatal("reused context must rewire gin ctx")
	}
	const polluteN = 64
	for i := 0; i < polluteN; i++ {
		contextPool.Put("not-a-context")
	}
	sawPanic := false
	for i := 0; i < 256 && !sawPanic; i++ {
		func() {
			defer func() {
				if r := recover(); r != nil {
					sawPanic = true
				}
			}()
			_ = newContext(c2)
		}()
	}
	if !sawPanic {
		t.Fatal("newContext with non-*context pool item must panic (panicdottypeE shape)")
	}
	var cc3 *context
	sawLive := false
	releaseContext(cc2)
	for i := 0; i < 256 && !sawLive; i++ {
		func() {
			defer func() { recover() }()
			cc3 = newContext(c2).(*context)
			sawLive = true
		}()
	}
	if !sawLive || cc3 == nil {
		t.Fatal("pool must hand out a usable *context after the polluted items were consumed")
	}
	if cc3.ctx != c2 {
		t.Fatal("post-pollution context must wire gin ctx")
	}
	releaseContext(cc3)
	releaseContext(cc2)
}

func TestStdContextEqRegenerated(t *testing.T) {
	bg := stdctx.Background()
	tr := trace.New("tid-eq")
	lg := zap.NewNop()
	s := StdContext{Context: bg, Trace: tr, Logger: lg}
	if s != s {
		t.Fatal("StdContext must equal itself")
	}
	m := map[StdContext]int{s: 1}
	if m[StdContext{Context: bg, Trace: tr, Logger: lg}] != 1 {
		t.Fatal("equal-content StdContext map key must hit")
	}
	if s == (StdContext{Context: stdctx.TODO(), Trace: tr, Logger: lg}) {
		t.Fatal("different Context dynamic type must break equality")
	}
	if s == (StdContext{Context: bg, Trace: trace.New("tid-eq"), Logger: lg}) {
		t.Fatal("different Trace pointer must break equality")
	}
	if s == (StdContext{Context: bg, Trace: tr, Logger: zap.NewNop()}) {
		t.Fatal("different Logger pointer must break equality")
	}
	if s == (StdContext{Context: bg, Trace: tr}) {
		t.Fatal("nil Logger must differ from non-nil")
	}
	if s == (StdContext{Context: bg, Logger: lg}) {
		t.Fatal("nil Trace must differ from non-nil")
	}
}

// 接口 75 槽形状钉（goresym Interfaces 0x10bd740 + itab 0x1b13918 fun[0..72]
// + w12 二增补槽）：*context 实现 Context + 九处回正签名的编译期方法值钉 +
// 13 未导出方法签名钉。
func TestContextInterfaceFaceMatchesBinary(t *testing.T) {
	var _ Context = (*context)(nil)
	var _ func(errno.Error) = (*context)(nil).AbortWithError
	var _ func() *context = (*context)(nil).Copy
	var _ func(string, ...any) = (*context)(nil).DebugOutput
	var _ func(string, any) = (*context)(nil).HTML
	var _ func(string) string = (*context)(nil).PostForm
	var _ func() []byte = (*context)(nil).RawData
	var _ func(int, string, any) = (*context)(nil).String
	var _ func() gin.ResponseWriter = (*context)(nil).ResponseWriter
	var _ func() StdContext = (*context)(nil).RequestContext
	var _ func() errno.Error = (*context)(nil).abortError
	var _ func() = (*context)(nil).disableTrace
	var _ func() any = (*context)(nil).getPayload
	var _ func() = (*context)(nil).init
	var _ func(string) = (*context)(nil).setClientIP
	var _ func(string) = (*context)(nil).setDebugVal
	var _ func(bool) = (*context)(nil).setIsInner
	var _ func(*zap.Logger) = (*context)(nil).setLogger
	var _ func(trace.T) = (*context)(nil).setTrace
	var _ func(string) = (*context)(nil).setAlias
	var _ func(ent.UserInfo) = (*context)(nil).setQihooUser
	var _ func(int64) = (*context)(nil).setUserID
	var _ func(string) = (*context)(nil).setUserName
}

// 四死方法（itab fun[64/69/71/72] = runtime.unreachableMethod 死槽）调用即
// panic，消息镜像 runtime 露桩串。
func TestDeadUnexportedMethodsPanic(t *testing.T) {
	c, _ := ginCtx("")
	cc := newContext(c).(*context)
	defer releaseContext(cc)
	for name, call := range map[string]func(){
		"setAlias":     func() { cc.setAlias("a") },
		"setQihooUser": func() { cc.setQihooUser(ent.UserInfo{}) },
		"setUserID":    func() { cc.setUserID(1) },
		"setUserName":  func() { cc.setUserName("u") },
	} {
		func() {
			defer func() {
				r := recover()
				if r == nil {
					t.Fatalf("%s must panic (itab fun slot = runtime.unreachableMethod)", name)
				}
				if r != "unreachable method called. linker pruned?" {
					t.Fatalf("%s panic = %v", name, r)
				}
			}()
			call()
		}()
	}
}

// AbortWithError(errno.Error) 行为面（0xd0d240 真形）：GetHttpCode 直取
// abort 码、0→500 默认（cmove 0x1f4）、nil 全静默（0xd0d260 test rbx je ret）、
// Set 存整个接口值 + abortError assertE2I 原值取回。
func TestAbortWithErrnoErrorFaces(t *testing.T) {
	c, w := ginCtx("")
	cc := newContext(c).(*context)
	defer releaseContext(cc)
	cc.AbortWithError(fakeErrno{http: 418, biz: 7, msg: "m"})
	if !c.IsAborted() || w.Code != 418 {
		t.Fatalf("abort = (%d, %v), want (418, true)", w.Code, c.IsAborted())
	}
	if v, ok := c.Get("_abort_error_"); !ok {
		t.Fatal("_abort_error_ must be stored")
	} else if fe, isErrno := v.(errno.Error); !isErrno || fe.GetBusinessCode() != 7 || fe.GetMsg() != "m" {
		t.Fatalf("stored value = %v, want whole errno.Error interface", v)
	}
	if got := cc.abortError(); got == nil || got.GetHttpCode() != 418 {
		t.Fatalf("abortError = %v, want 418 roundtrip", got)
	}

	c2, w2 := ginCtx("")
	cc2 := newContext(c2).(*context)
	defer releaseContext(cc2)
	cc2.AbortWithError(fakeErrno{})
	if !c2.IsAborted() || w2.Code != 500 {
		t.Fatalf("zero-http abort = (%d, %v), want (500, true)", w2.Code, c2.IsAborted())
	}

	c3, w3 := ginCtx("")
	cc3 := newContext(c3).(*context)
	defer releaseContext(cc3)
	var nilErrno errno.Error
	cc3.AbortWithError(nilErrno)
	if c3.IsAborted() || w3.Code != 200 {
		t.Fatalf("nil errno must not abort, got (%d, %v)", w3.Code, c3.IsAborted())
	}
	if _, ok := c3.Get("_abort_error_"); ok {
		t.Fatal("nil errno must not store")
	}
	if got := cc3.abortError(); got != nil {
		t.Fatalf("abortError = %v, want nil", got)
	}
}

// PostForm 单返回行为面（0xd0ba80 GetPostForm 直转、ok 位弃置）。
func TestPostFormSingleReturnFace(t *testing.T) {
	w := httptest.NewRecorder()
	gin.SetMode(gin.TestMode)
	gc, _ := gin.CreateTestContext(w)
	gc.Request = httptest.NewRequest("POST", "/x", strings.NewReader("k=v1&k=v2&other=o"))
	gc.Request.Header.Set("Content-Type", "application/x-www-form-urlencoded")
	cc := newContext(gc).(*context)
	defer releaseContext(cc)
	if got := cc.PostForm("k"); got != "v1" {
		t.Fatalf("PostForm(k) = %q, want v1", got)
	}
	if got := cc.PostForm("missing"); got != "" {
		t.Fatalf("PostForm(missing) = %q, want empty", got)
	}
}
