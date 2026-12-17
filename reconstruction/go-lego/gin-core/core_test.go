package gincore

import (
	"encoding/json"
	"io"
	"net/http"
	"net/http/httptest"
	"os"
	"os/exec"
	"runtime"
	"strings"
	"sync"
	"testing"
	"time"

	"github.com/gin-gonic/gin"
	"github.com/pkg/errors"
	sdktrace "go.opentelemetry.io/otel/sdk/trace"
	"go.uber.org/zap"

	"v.src.corp.qihoo.net/soweb/go-lego/pkg/env"
	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"
)

var w7Shared struct {
	once sync.Once
	m    Mux
	err  error
}

type w7Notify struct {
	value  any
	stack  string
	hasCtx bool
}

var w7Notifies struct {
	mu      sync.Mutex
	entries []w7Notify
}

func w7Mux(t *testing.T) Mux {
	t.Helper()
	w7Shared.once.Do(func() {
		opt := Option(func(o *option) {
			o.enableLogRequestID = true
			o.debugQueryArg = "w7dbg"
			o.panicNotify = func(c Context, v any, stack string) {
				w7Notifies.mu.Lock()
				defer w7Notifies.mu.Unlock()
				w7Notifies.entries = append(w7Notifies.entries, w7Notify{value: v, stack: stack, hasCtx: c != nil})
			}
		})
		m, err := New(zap.NewNop(), opt, WithPrometheusOptions(PrometheusOpts{
			AppName:          "w7core",
			WatchPath:        []string{"/w7p/x"},
			HistogramBuckets: []float64{10, 100, 1000},
			MetricsPort:      18127,
		}))
		w7Shared.m, w7Shared.err = m, err
	})
	if w7Shared.err != nil {
		t.Fatalf("shared New: %v", w7Shared.err)
	}
	return w7Shared.m
}

func w7Get(t *testing.T, m Mux, method, path string, header map[string]string) *httptest.ResponseRecorder {
	t.Helper()
	w := httptest.NewRecorder()
	req := httptest.NewRequest(method, path, nil)
	for k, v := range header {
		req.Header.Set(k, v)
	}
	m.ServeHTTP(w, req)
	time.Sleep(20 * time.Millisecond)
	runtime.GC()
	runtime.GC()
	return w
}

func TestNewNilLoggerError(t *testing.T) {
	m, err := New(nil)
	if m != nil {
		t.Fatal("New(nil) must return nil mux")
	}
	if errors.Cause(err) == nil || errors.Cause(err).Error() != "logger required" {
		t.Fatalf("err = %v, want logger required", err)
	}
}

func TestNewAssemblerFace(t *testing.T) {
	m := w7Mux(t)
	if m == nil {
		t.Fatal("mux nil")
	}
	if gin.Mode() != gin.ReleaseMode {
		t.Fatalf("gin.Mode = %s, want release (New forces release)", gin.Mode())
	}
	w := w7Get(t, m, "GET", "/system/health", nil)
	if w.Code != 200 {
		t.Fatalf("health code = %d: %s", w.Code, w.Body.String())
	}
	var body map[string]any
	if err := json.Unmarshal(w.Body.Bytes(), &body); err != nil {
		t.Fatalf("health body: %v (%s)", err, w.Body.String())
	}
	if v, _ := body["errno"].(float64); int(v) != 0 {
		t.Fatalf("health errno = %v, want 0", body["errno"])
	}
	data, _ := body["data"].(map[string]any)
	if data == nil {
		t.Fatalf("health data = %v", body["data"])
	}
	if data["status"] != "ok" {
		t.Fatalf("status = %v, want ok", data["status"])
	}
	if data["environment"] != env.Value() {
		t.Fatalf("environment = %v, want %q", data["environment"], env.Value())
	}
	if _, ok := data["host"]; !ok {
		t.Fatal("health body missing host key")
	}
	if _, ok := data["timestamp"]; !ok {
		t.Fatal("health body missing timestamp key")
	}
}

func TestNewFunc2RequestFace(t *testing.T) {
	m := w7Mux(t)
	var gotTraceID, gotDebugVal string
	var traceSeen bool
	g := m.Group("/w7f2")
	g.GET("/trace", func(c Context) {
		tr := c.Trace()
		traceSeen = tr != nil
		if tr != nil {
			gotTraceID = tr.ID()
		}
		gotDebugVal = c.DebugVal()
	})
	w := w7Get(t, m, "GET", "/w7f2/trace?w7dbg=abc", map[string]string{"TRACE-ID": "trace-xyz"})
	if w.Code != 200 {
		t.Fatalf("code = %d: %s", w.Code, w.Body.String())
	}
	if !traceSeen || gotTraceID != "trace-xyz" {
		t.Fatalf("trace face: seen=%v id=%q", traceSeen, gotTraceID)
	}
	if gotDebugVal != "abc" {
		t.Fatalf("debugQueryArg face: DebugVal = %q, want abc", gotDebugVal)
	}
	rid := w.Header().Get("X-REQUEST-ID")
	if !strings.HasPrefix(rid, "REQ_") {
		t.Fatalf("X-REQUEST-ID = %q, want REQ_ prefixed generated id", rid)
	}
	wEcho := w7Get(t, m, "GET", "/w7f2/trace", map[string]string{"X-REQUEST-ID": "my-rid"})
	if got := wEcho.Header().Get("X-REQUEST-ID"); got != "my-rid" {
		t.Fatalf("X-REQUEST-ID echo = %q, want my-rid", got)
	}
	wWl := w7Get(t, m, "GET", "/system/health", map[string]string{"TRACE-ID": "wl-trace"})
	if got := wWl.Header().Get("X-REQUEST-ID"); got != "" {
		t.Fatalf("whitelisted path must skip trace/request-id block, got X-REQUEST-ID %q", got)
	}
}

func TestNewFunc21Panic(t *testing.T) {
	m := w7Mux(t)
	w7Notifies.mu.Lock()
	before := len(w7Notifies.entries)
	w7Notifies.mu.Unlock()
	g := m.Group("/w7boom")
	g.GET("/x", func(c Context) { panic("boom-w7") })
	w := w7Get(t, m, "GET", "/w7boom/x", nil)
	if w.Code != 500 {
		t.Fatalf("panic code = %d, want 500", w.Code)
	}
	var body map[string]any
	if err := json.Unmarshal(w.Body.Bytes(), &body); err != nil {
		t.Fatalf("panic body: %v (%s)", err, w.Body.String())
	}
	if v, _ := body["errno"].(float64); int(v) != 10564 {
		t.Fatalf("errno = %v, want 10564", body["errno"])
	}
	if body["message"] != "Internal Server Error" {
		t.Fatalf("message = %v, want Internal Server Error", body["message"])
	}
	if _, ok := body["_dbg"]; !ok {
		t.Fatal("panic JSONP missing _dbg key")
	}
	w7Notifies.mu.Lock()
	defer w7Notifies.mu.Unlock()
	if len(w7Notifies.entries) != before+1 {
		t.Fatalf("panicNotify entries = %d, want %d", len(w7Notifies.entries), before+1)
	}
	e := w7Notifies.entries[len(w7Notifies.entries)-1]
	if e.value != "boom-w7" {
		t.Fatalf("panicNotify value = %v, want boom-w7", e.value)
	}
	if e.stack == "" {
		t.Fatal("panicNotify stack empty")
	}
	if !e.hasCtx {
		t.Fatal("panicNotify ctx nil")
	}
}

func TestNewFunc21Success(t *testing.T) {
	m := w7Mux(t)
	g := m.Group("/w7ok")
	g.GET("/pay", func(c Context) {
		c.Payload(map[string]any{"k": "v"})
	})
	w := w7Get(t, m, "GET", "/w7ok/pay", nil)
	if w.Code != 200 {
		t.Fatalf("payload code = %d: %s", w.Code, w.Body.String())
	}
	var body map[string]any
	if err := json.Unmarshal(w.Body.Bytes(), &body); err != nil {
		t.Fatalf("payload body: %v (%s)", err, w.Body.String())
	}
	if v, _ := body["errno"].(float64); int(v) != 0 {
		t.Fatalf("errno = %v, want 0", body["errno"])
	}
	if body["message"] != "success" {
		t.Fatalf("message = %v, want success", body["message"])
	}
	data, _ := body["data"].(map[string]any)
	if data == nil || data["k"] != "v" {
		t.Fatalf("data = %v, want k=v", body["data"])
	}
	if _, ok := body["_dbg"]; !ok {
		t.Fatal("payload JSONP missing _dbg key")
	}
}

func TestNewNoRouteChain(t *testing.T) {
	m := w7Mux(t)
	w := w7Get(t, m, "GET", "/w7/definitely-missing", nil)
	if w.Code != 404 {
		t.Fatalf("404 dispatch code = %d", w.Code)
	}
	e := gin.New()
	var seen *gin.Context
	e.Use(func(gc *gin.Context) {
		seen = gc
		gc.Next()
	})
	e.NoRoute(wrapHandlers([]HandlerFunc{DisableTrace})...)
	w2 := httptest.NewRecorder()
	e.ServeHTTP(w2, httptest.NewRequest("GET", "/missing", nil))
	if w2.Code != 404 {
		t.Fatalf("white-box 404 code = %d", w2.Code)
	}
	if seen == nil {
		t.Fatal("observer middleware did not run in noRoute chain")
	}
	v, ok := seen.Get(keyTrace)
	if !ok || v != nil {
		t.Fatalf("noRoute DisableTrace sentinel face: ok=%v v=%v", ok, v)
	}
}

func TestTooManyHandlersPanic(t *testing.T) {
	nop := func(c *gin.Context) { c.Next() }
	e := gin.New()
	for i := 0; i < 62; i++ {
		e.Use(nop)
	}
	func() {
		defer func() {
			if r := recover(); r == nil {
				t.Fatal("63-entry chain must panic")
			} else if r != "too many handlers" {
				t.Fatalf("panic = %v, want too many handlers", r)
			}
		}()
		e.NoRoute(wrapHandlers([]HandlerFunc{DisableTrace})...)
	}()
	e2 := gin.New()
	for i := 0; i < 61; i++ {
		e2.Use(nop)
	}
	e2.NoRoute(wrapHandlers([]HandlerFunc{DisableTrace})...)
}

func TestTracerProviderAlwaysSamplePanic(t *testing.T) {
	defer func() {
		if r := recover(); r == nil {
			t.Fatal("AlwaysSample must panic")
		} else if r != "`AlwaysSample` is forbidden due to the storage pressure" {
			t.Fatalf("panic = %v, want the AlwaysSample forbidden string", r)
		}
	}()
	_, _ = New(zap.NewNop(), Option(func(o *option) {
		o.otelOpts = OpenTelemetryOpts{ServiceName: "w7sam", Sampler: sdktrace.AlwaysSample()}
	}), WithDisablePProf())
	t.Fatal("New must not return past the AlwaysSample panic")
}

func TestNewTracerProviderErrorSwallow(t *testing.T) {
	t.Setenv("OTEL_EXPORTER_JAEGER_AGENT_PORT", "9:99")
	m, err := New(zap.NewNop(), Option(func(o *option) {
		o.otelOpts = OpenTelemetryOpts{ServiceName: "w7swallow"}
	}), WithDisablePProf())
	if err != nil {
		t.Fatalf("exporter failure must be swallowed, got err %v", err)
	}
	if m == nil {
		t.Fatal("swallow path must return non-nil empty mux")
	}
	w := w7Get(t, m, "GET", "/system/health", nil)
	if w.Code != 404 {
		t.Fatalf("swallow path skips health assembly, got code %d", w.Code)
	}
}

func TestNewPrometheusAccessLoggerFace(t *testing.T) {
	m := w7Mux(t)
	g := m.Group("/w7p")
	g.GET("/x", func(c Context) {})
	w := w7Get(t, m, "GET", "/w7p/x", nil)
	if w.Code != 200 {
		t.Fatalf("code = %d", w.Code)
	}
	deadline := time.Now().Add(3 * time.Second)
	for {
		resp, err := http.Get("http://127.0.0.1:18127/gometrics")
		if err == nil {
			b, _ := io.ReadAll(resp.Body)
			resp.Body.Close()
			if strings.Contains(string(b), `api="/w7p/x"`) {
				return
			}
		}
		if time.Now().After(deadline) {
			t.Fatal("prometheus access logger goroutine did not record /w7p/x within 3s")
		}
		time.Sleep(50 * time.Millisecond)
	}
}

func TestWithDisablePrometheus(t *testing.T) {
	if os.Getenv("TPG_W12B1_DISABLE_PROM") == "1" {
		w12b1DisablePromChild(t)
		return
	}
	cmd := exec.Command(os.Args[0], "-test.run=TestWithDisablePrometheus$", "-test.timeout=60s")
	cmd.Env = append(os.Environ(), "TPG_W12B1_DISABLE_PROM=1")
	if out, err := cmd.CombinedOutput(); err != nil {
		t.Fatalf("disable-prometheus subprocess: %v\n%s", err, out)
	}
}

func w12b1DisablePromChild(t *testing.T) {
	if got := prometheus.GetWrapper(); got != nil {
		t.Fatalf("precondition: GetWrapper = %v in fresh process, want nil", got)
	}
	m1, err := New(zap.NewNop(), WithDisablePrometheus())
	if err != nil || m1 == nil {
		t.Fatalf("New #1 = %v, %v", m1, err)
	}
	if got := prometheus.GetWrapper(); got != nil {
		t.Fatalf("GetWrapper after New #1 = %v, want nil", got)
	}
	w := httptest.NewRecorder()
	m1.ServeHTTP(w, httptest.NewRequest("GET", "/system/health", nil))
	if w.Code != 200 {
		t.Fatalf("health after disable = %d: %s", w.Code, w.Body.String())
	}
	m2, err := New(zap.NewNop(), WithDisablePrometheus())
	if err != nil || m2 == nil {
		t.Fatalf("New #2 = %v, %v", m2, err)
	}
	if got := prometheus.GetWrapper(); got != nil {
		t.Fatalf("GetWrapper after New #2 = %v, want nil", got)
	}
}
