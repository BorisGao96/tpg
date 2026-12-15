package prometheus

import (
	"net"
	"net/http"
	"os"
	"os/exec"
	"strconv"
	"strings"
	"testing"
	"time"

	client "github.com/prometheus/client_golang/prometheus"
	"github.com/prometheus/client_golang/prometheus/testutil"
)

// freshRegistry — 测试面编排（上游 DefaultRegisterer 为可赋值变量）：为
// 每次 Init 提供空注册域，规避 MustRegister 重名 panic（原始语义：同名
// Collector 重复注册即 panic——生产单次启动初始化，测试进程多 Init 面向
// 独立注册域重放）。
func freshRegistry(t *testing.T) {
	old := client.DefaultRegisterer
	client.DefaultRegisterer = client.NewRegistry()
	t.Cleanup(func() { client.DefaultRegisterer = old })
}

// MetricsServerStart 集成面（0xcf9740/func1）：本机环回真 HTTP——指端经
// net.Listen(:0) 预取空闲端口后释放再复用（测试内自建自连，无外部副作用）；
// /metrics 面 = DefaultServeMux + promhttp（默认注册域含 Init 指标）。
// 隔离化整改（外审点名：服务 goroutine/listener 原实现未关停，跨用例泄漏）：
// 主体移入子进程（M040_METRICS_REPLAY=1）——进程退出即回收 listener 与
// goroutine，父进程零残留；原始生产面零改动（服务无停机句柄，真实语义）。
func TestMetricsServerStartServes(t *testing.T) {
	if os.Getenv("M040_METRICS_REPLAY") != "1" {
		cmd := exec.Command(os.Args[0], "-test.run", "^TestMetricsServerStartServes$")
		cmd.Env = append(os.Environ(), "M040_METRICS_REPLAY=1")
		if out, err := cmd.CombinedOutput(); err != nil {
			t.Fatalf("metrics replay failed:\n%s", out)
		}
		return
	}
	defer func(w *prom) { Wrapper = w }(Wrapper)
	Init("app3", "idc3", nil, []float64{1})
	// CounterVec/HistogramVec 无子序列不出现在 /metrics 面——先打一点。
	if n, err := Wrapper.QpsCountLog(QPSRecord{Api: "/probe"}); n != 1 || err != nil {
		t.Fatalf("probe qps: (%d, %v)", n, err)
	}
	l, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		t.Fatalf("probe listen: %v", err)
	}
	port := l.Addr().(*net.TCPAddr).Port
	l.Close()
	MetricsServerStart("/w3metrics", port)
	deadline := time.Now().Add(5 * time.Second)
	var body string
	for {
		resp, e := http.Get("http://127.0.0.1:" + strconv.Itoa(port) + "/w3metrics")
		if e == nil {
			buf := make([]byte, 1<<16)
			nr, _ := resp.Body.Read(buf)
			resp.Body.Close()
			body = string(buf[:nr])
			break
		}
		if time.Now().After(deadline) {
			t.Fatalf("metrics server did not come up: %v", e)
		}
		time.Sleep(20 * time.Millisecond)
	}
	if !strings.Contains(body, "module_responses") {
		t.Fatal("metrics body must expose module_responses (Init registered to default registry)")
	}
	// 未注册路径 404（DefaultServeMux 面）
	resp, e := http.Get("http://127.0.0.1:" + strconv.Itoa(port) + "/other")
	if e != nil {
		t.Fatalf("other path: %v", e)
	}
	resp.Body.Close()
	if resp.StatusCode != http.StatusNotFound {
		t.Fatalf("unregistered path = %d, want 404", resp.StatusCode)
	}
}

// Init 校验面（0xcf9160 三 panic 串亲读）：空 appname/idc/buckets 精确 panic。
func TestInitValidationPanics(t *testing.T) {
	cases := []struct {
		name    string
		appname string
		idc     string
		buckets []float64
		want    string
	}{
		{"empty appname", "  ", "idc", []float64{1}, "Prometheus Opts.AppName Can't Be Empty"},
		{"empty idc", "app", "", []float64{1}, "Prometheus Opts.Idc Can't Be Empty"},
		{"empty buckets", "app", "idc", nil, "Prometheus Opts.HistogramBucket Can't Be Empty"},
	}
	for _, c := range cases {
		func() {
			defer func() {
				r := recover()
				if r == nil {
					t.Fatalf("%s: Init must panic", c.name)
				}
				if s, ok := r.(string); !ok || s != c.want {
					t.Fatalf("%s: panic = %v, want %q", c.name, r, c.want)
				}
			}()
			Init(c.appname, c.idc, nil, c.buckets)
		}()
	}
}

// Init 正向：Wrapper 落位 + 字段面（Appname/Idc 落原始未 Trim 值——Trim 仅
// 校验不回写）+ counter/histogram 非 nil + GetWrapper 回链。
func TestInitSuccess(t *testing.T) {
	freshRegistry(t)
	defer func(w *prom) { Wrapper = w }(Wrapper)
	Init(" test-app ", "idc-x", []string{"/a"}, []float64{0.1, 1, 10})
	if Wrapper == nil || Wrapper.Appname != " test-app " || Wrapper.Idc != "idc-x" {
		t.Fatalf("Wrapper face wrong: %+v", Wrapper)
	}
	if len(Wrapper.WatchPath) != 1 || Wrapper.WatchPath[0] != "/a" {
		t.Fatal("WatchPath face wrong")
	}
	if Wrapper.counter == nil || Wrapper.histogram == nil {
		t.Fatal("counter/histogram must be built")
	}
	if GetWrapper() != Wrapper {
		t.Fatal("GetWrapper must return the global")
	}
}

// QpsCountLog 行为面（0xcf9940）：打点值/默认链/错误串，经 testutil 读回。
func TestQpsCountLogBehavior(t *testing.T) {
	freshRegistry(t)
	defer func(w *prom) { Wrapper = w }(Wrapper)
	Init("app1", "idc1", nil, []float64{1})
	p := Wrapper
	n, err := p.QpsCountLog(QPSRecord{Times: 2.5, Api: "/a", Module: "m1", Method: "POST", Code: 500})
	if n != 1 || err != nil {
		t.Fatalf("ret = (%d, %v)", n, err)
	}
	v := testutil.ToFloat64(p.counter.WithLabelValues("app1", "m1", "/a", "POST", "500", "idc1"))
	if v != 2.5 {
		t.Fatalf("counter = %v, want 2.5", v)
	}
	// times<=0 默认 1
	p.QpsCountLog(QPSRecord{Times: 0, Api: "/b", Module: "m1", Method: "GET", Code: 200})
	if v := testutil.ToFloat64(p.counter.WithLabelValues("app1", "m1", "/b", "GET", "200", "idc1")); v != 1 {
		t.Fatalf("times default = %v, want 1", v)
	}
	// code==0 → 200 标签；module/method 空默认 self/GET
	p.QpsCountLog(QPSRecord{Api: "/c"})
	if v := testutil.ToFloat64(p.counter.WithLabelValues("app1", "self", "/c", "GET", "200", "idc1")); v != 1 {
		t.Fatalf("defaults chain wrong: %v", v)
	}
	// api 空（TrimSpace 后）→ (0, 精确错误)
	n, err = p.QpsCountLog(QPSRecord{Api: "  "})
	if n != 0 || err == nil || err.Error() != "QPSRecord.Api Can't Be Empty" {
		t.Fatalf("api empty: (%d, %v)", n, err)
	}
	// 同一 api 两次累计（QpsCountLog 计数语义）
	p.QpsCountLog(QPSRecord{Api: "/b", Module: "m1", Method: "GET", Code: 200})
	if v := testutil.ToFloat64(p.counter.WithLabelValues("app1", "m1", "/b", "GET", "200", "idc1")); v != 2 {
		t.Fatalf("cumulative = %v, want 2", v)
	}
}

// LatencyLog 行为面（0xcf9c60）：Time<=0 错误串/Observe 落直方图/series 计数。
func TestLatencyLogBehavior(t *testing.T) {
	freshRegistry(t)
	defer func(w *prom) { Wrapper = w }(Wrapper)
	Init("app2", "idc2", nil, []float64{1, 10})
	p := Wrapper
	n, err := p.LatencyLog(LatencyRecord{Time: 5 * time.Millisecond, Api: "/a", Module: "m1", Method: "GET"})
	if n != 1 || err != nil {
		t.Fatalf("ret = (%d, %v)", n, err)
	}
	if cnt := testutil.CollectAndCount(p.histogram, "response_duration_milliseconds"); cnt != 1 {
		t.Fatalf("series count = %d, want 1", cnt)
	}
	// api 不 Trim 不默认（0xcf9c60 无此段——原始入标签即原样）
	p.LatencyLog(LatencyRecord{Time: 1500 * time.Microsecond, Api: " raw ", Module: "  ", Method: ""})
	if cnt := testutil.CollectAndCount(p.histogram, "response_duration_milliseconds"); cnt != 2 {
		t.Fatalf("series count after second = %d, want 2", cnt)
	}
	// Time<=0 → (0, 精确错误)
	n, err = p.LatencyLog(LatencyRecord{Time: 0, Api: "/a"})
	if n != 0 || err == nil || err.Error() != "LatencyRecord.Time Must Greater Than 0" {
		t.Fatalf("time<=0: (%d, %v)", n, err)
	}
}

// nil-Wrapper 语义钉扎（0x22623b0 原始无包级 init + 两方法校验后才解引用）：
// api 空/Time<=0 的校验先于 counter/histogram 解引用——nil Wrapper 下仍走
// 校验错误路不 panic；校验通过后解引用 nil prom 即 panic（原始真实语义）。
func TestNilWrapperSemantics(t *testing.T) {
	defer func(w *prom) { Wrapper = w }(Wrapper)
	Wrapper = nil
	n, err := Wrapper.QpsCountLog(QPSRecord{Api: ""})
	if n != 0 || err == nil {
		t.Fatal("nil Wrapper + empty api must return validation error (no panic)")
	}
	func() {
		defer func() {
			if r := recover(); r == nil {
				t.Fatal("nil Wrapper + non-empty api must panic (unguarded deref, original semantics)")
			}
		}()
		Wrapper.QpsCountLog(QPSRecord{Api: "/a"})
	}()
	n, err = Wrapper.LatencyLog(LatencyRecord{Time: 0, Api: "/a"})
	if n != 0 || err == nil {
		t.Fatal("nil Wrapper + Time<=0 must return validation error (no panic)")
	}
	func() {
		defer func() {
			if r := recover(); r == nil {
				t.Fatal("nil Wrapper + Time>0 must panic (unguarded deref, original semantics)")
			}
		}()
		Wrapper.LatencyLog(LatencyRecord{Time: time.Millisecond, Api: "/a"})
	}()
}

// GENERATED type:.eq.prometheus.QPSRecord（0xcf9f00）再生锚：值相等 +
// map 键往返（Times float64 位比较/三串 memequal/int 直比）。
func TestEqQPSRecord(t *testing.T) {
	if (QPSRecord{Times: 1.5, Api: "/a", Module: "m", Method: "GET", Code: 200}) !=
		(QPSRecord{Times: 1.5, Api: "/a", Module: "m", Method: "GET", Code: 200}) {
		t.Fatal("equal-content QPSRecord values must be ==")
	}
	mutations := []func(*QPSRecord){
		func(v *QPSRecord) { v.Times = 2 },
		func(v *QPSRecord) { v.Api = "/b" },
		func(v *QPSRecord) { v.Module = "m2" },
		func(v *QPSRecord) { v.Method = "POST" },
		func(v *QPSRecord) { v.Code = 404 },
	}
	base := QPSRecord{Times: 1.5, Api: "/a", Module: "m", Method: "GET", Code: 200}
	for i, mut := range mutations {
		c := base
		mut(&c)
		if base == c {
			t.Fatalf("mutation %d must break value equality", i)
		}
	}
	m := map[QPSRecord]int{base: 1}
	if m[base] != 1 {
		t.Fatal("map key must hit")
	}
}
