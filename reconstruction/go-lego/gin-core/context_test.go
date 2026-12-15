package gincore

import (
	"html/template"
	"net/http/httptest"
	"strings"
	"testing"

	"github.com/gin-gonic/gin"
	"go.uber.org/zap"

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
	raw, ok := cc.RawData()
	if !ok || string(raw) != `{"a":1}` {
		t.Fatalf("RawData = (%q, %v)", raw, ok)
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

	if err := cc.abortError(); err != nil {
		t.Fatal("abortError must start nil")
	}
	cc.AbortWithError(400, nil, errFace{})
	if !c.IsAborted() {
		t.Fatal("AbortWithError must abort")
	}
	if _, ok := c.Get("_abort_error_"); !ok {
		t.Fatal("_abort_error_ key face wrong")
	}
	// abortError 取回面 = error 断言（assertE2I 形态）：AbortWithError 存的
	// 是 err.Error() string——取回即 panic（原始真实语义，无防御分支）。
	func() {
		defer func() {
			if r := recover(); r == nil {
				t.Fatal("abortError on string-stored value must panic (original semantics)")
			}
		}()
		_ = cc.abortError()
	}()
	// error 型存储（非 AbortWithError 路径）取回正常。
	c.Set("_abort_error_", errFace{})
	if got := cc.abortError(); got == nil || got.Error() != "face-err" {
		t.Fatalf("abortError = %v", got)
	}
}

type errFace struct{}

func (errFace) Error() string { return "face-err" }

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
	// _debug_info 存错误类型：[][]any 断言失配 panic（0xd0de38 panicdottypeE，
	// 原始无防御语义——非空切片吞断言）。
	c.Set("_debug_info", "wrong-type")
	func() {
		defer func() {
			if r := recover(); r == nil {
				t.Fatal("DebugOutput on wrong-typed _debug_info must panic (0xd0de38)")
			}
		}()
		cc.DebugOutput("n3", "v3")
	}()
	// _inner_ip_ 存错误类型：bool 断言失配 panic（0xd0de29 panicdottypeE）。
	c.Set("_debug_info", [][]any{})
	c.Set("_inner_ip_", "yes")
	func() {
		defer func() {
			if r := recover(); r == nil {
				t.Fatal("DebugOutput on wrong-typed _inner_ip_ must panic (0xd0de29)")
			}
		}()
		cc.DebugOutput("n4", "v4")
	}()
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
// HTML code 强制 200/ShouldBindJSON/ShouldBindQuery/RequestInputParams/URI。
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
	// HTML code 强制 200（asm 0xc8 常量）——gin 测试面需模板；用空模板集。
	r := gin.New()
	r.SetHTMLTemplate(template.Must(template.New("t.html").Parse("T")))
	r.GET("/h", func(gc *gin.Context) { newContext(gc).HTML(500, "t", nil) })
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
