// MOD-040 波3（S-20261215-005）asm-first 重建；DWARF decl 行：Init@?/
// MetricsServerStart/GetWrapper/QpsCountLog/LatencyLog（prometheus 包）。
// 类型面 = ELF structType 直读 + goresym Types 双源：QPSRecord 0x1056760
// （0x40 五字段无 tag：Times float64@0/Api@8/Module@0x18/Method@0x28/
// Code int@0x38）、prom 0x1056840（0x48：Appname@0/Idc@0x10/WatchPath@0x20/
// counter@0x38/histogram@0x40，counter/histogram = *prometheus.CounterVec/
// *prometheus.HistogramVec desc name 亲读）。Init 调用 client_golang v1.18.0
// 实验性 v2 构造器（prometheus.V2.NewCounterVec/NewHistogramVec，值接收者
// 方法 pclntab 符号 prometheus.v2.*——非独立包）；六个计数标签 [app,module,
// api,method,code,idc] / 五个直方图标签 [app,module,api,method,idc] 逐串
// 亲读；指标名 module_responses/response_duration_milliseconds 与 help 串
// 亲读。原始构造 opts 域 duffzero 布局与上游 CounterVecOpts/HistogramVecOpts
// 结构逐域对应（UnconstrainedLabels itab 直读），上游 API 形态等价交付。
package prometheus

import (
	"fmt"
	"net/http"
	"os"
	"strconv"
	"strings"
	"time"

	"github.com/pkg/errors"
	client "github.com/prometheus/client_golang/prometheus"
	"github.com/prometheus/client_golang/prometheus/promhttp"
)

// QPSRecord — ELF structType 0x1056760 直读（0x40，无 json tag；与已冻结
// app 面 64B 布局注记互证）。
type QPSRecord struct {
	Times  float64
	Api    string
	Module string
	Method string
	Code   int
}

// LatencyRecord — 消费面载荷（0xcf9c60 寄存器布局裁决：Time time.Duration
// @rbx + Api/Module/Method 三串；B42 已冻结 app 面同形）。
type LatencyRecord struct {
	Time   time.Duration
	Api    string
	Module string
	Method string
}

// prom — ELF structType 0x1056840 直读（0x48 五字段自然序）。
type prom struct {
	Appname   string
	Idc       string
	WatchPath []string
	counter   *client.CounterVec
	histogram *client.HistogramVec
}

// Wrapper — 二进制接口全局 0x22623b0（Init 落位；原始无包级 init——启动前
// 为 nil，QpsCountLog/LatencyLog 在全部校验后解引用 p.counter/p.histogram，
// nil Wrapper + 非空入参即 panic（原始真实语义，无防御分支））。
var Wrapper *prom

// GetWrapper — 0xcf9920：全局单寄存器直读返回。
func GetWrapper() *prom { return Wrapper }

// Init — 0xcf9160：appname/idc TrimSpace 空判 → panic（串 0x1af40f0/
// 0x1af4100 亲读）；buckets len==0 → panic（0x1af4110）；V2 构造 counter
// （module_responses/六标签）与 histogram（response_duration_milliseconds/
// 五标签/buckets）；DefaultRegisterer.MustRegister 两 Collector（itab
// *CounterVec/*HistogramVec→Collector + fun[0] 变参直证）；装配 prom
// （Appname/Idc 落原始未 Trim 值——Trim 仅校验不回写，asm 直证）落 Wrapper
// 全局；无返回值（gin-core 调用点 0xd10998 不消费 rax）。
func Init(appname, idc string, watchPath []string, buckets []float64) {
	if strings.TrimSpace(appname) == "" {
		panic("Prometheus Opts.AppName Can't Be Empty")
	}
	if strings.TrimSpace(idc) == "" {
		panic("Prometheus Opts.Idc Can't Be Empty")
	}
	if len(buckets) == 0 {
		panic("Prometheus Opts.HistogramBucket Can't Be Empty")
	}
	counter := client.V2.NewCounterVec(client.CounterVecOpts{
		CounterOpts: client.CounterOpts{
			Name: "module_responses",
			Help: "used to calculate qps, failure ratio",
		},
		VariableLabels: client.UnconstrainedLabels([]string{"app", "module", "api", "method", "code", "idc"}),
	})
	histogram := client.V2.NewHistogramVec(client.HistogramVecOpts{
		HistogramOpts: client.HistogramOpts{
			Name:    "response_duration_milliseconds",
			Help:    "HTTP latency distributions",
			Buckets: buckets,
		},
		VariableLabels: client.UnconstrainedLabels([]string{"app", "module", "api", "method", "idc"}),
	})
	p := &prom{
		Appname:   appname,
		Idc:       idc,
		WatchPath: watchPath,
		counter:   counter,
		histogram: histogram,
	}
	// 两次独立 MustRegister（asm 两 itab 包装+两次 fun[0] 间接调用，非单次变参）
	client.DefaultRegisterer.MustRegister(counter)
	client.DefaultRegisterer.MustRegister(histogram)
	Wrapper = p
}

// MetricsServerStart — 0xcf9740：闭包（ctx+8=path 串/+0x10=len/+0x18=port）
// go func：DefaultServeMux.Handle(path, promhttp.Handler())（http.Handle
// 内联形态）→ &http.Server{Addr: Sprintf(":%d",port)}.ListenAndServe()（返回
// 无检查）→ Fprintf(os.Stdout, "Prometheus start with path '/metrics' and
// port on %d\n", port)（串 53B 0x112bf7e 亲读，无条件执行）。
func MetricsServerStart(metricsPath string, metricsPort int) {
	go func() {
		http.Handle(metricsPath, promhttp.Handler())
		server := &http.Server{Addr: fmt.Sprintf(":%d", metricsPort)}
		_ = server.ListenAndServe()
		fmt.Fprintf(os.Stdout, "Prometheus start with path '/metrics' and port on %d\n", metricsPort)
	}()
}

// QpsCountLog — 0xcf9940（QPSRecord 单值实参按寄存器展开：Times→xmm0/
// Api→rbx,rcx/Module→rdi,rsi/Method→r8,r9/Code→r10）：api TrimSpace 空判
// 先于一切（0x110e7cb 28B 错误串亲读，pkg/errors.fundamental+callers 形态
// = errors.New）；times<=0 默认 1（0x3ff0000000000000 直读）；module 空
// 默认 "self"（0x10ea5ab）、method 空 "GET"（0x10e9364）；code==0 默认 200
// （0xc8）→ FormatInt 基 10；GetMetricWithLabelValues(Appname,module,api,
// method,codeStr,Idc) 六标签位序=计数标签名序；metric 获取错误 → gopanic
// （iface→eface itab._type 转换形态，非 error 返回）；Counter fun[0]=Add
// （字典序首槽）xmm0 落值；成功恒 (1, nil)。
func (p *prom) QpsCountLog(rec QPSRecord) (int, error) {
	api := strings.TrimSpace(rec.Api)
	if api == "" {
		return 0, errors.New("QPSRecord.Api Can't Be Empty")
	}
	times := rec.Times
	if times <= 0 {
		times = 1
	}
	module := strings.TrimSpace(rec.Module)
	if module == "" {
		module = "self"
	}
	method := strings.TrimSpace(rec.Method)
	if method == "" {
		method = "GET"
	}
	if rec.Code == 0 {
		rec.Code = 200
	}
	c, err := p.counter.GetMetricWithLabelValues(p.Appname, module, api, method,
		strconv.FormatInt(int64(rec.Code), 10), p.Idc)
	if err != nil {
		panic(err)
	}
	c.Add(times)
	return 1, nil
}

// LatencyLog — 0xcf9c60（LatencyRecord 单值实参：Time→rbx/Api→rcx,rdi/
// Module→rsi,r8/Method→r9,r10）：Time<=0 空判先于一切（0x111d1e0 38B 错误串
// 亲读）；module 空 "self"/method 空 "GET"（与 QpsCountLog 同默认串）；api
// 不 Trim 不默认（asm 无此段——与 QpsCountLog 不对称，逐函数如实区分）；
// GetMetricWithLabelValues(Appname,module,api,method,Idc) 五标签；metric
// 获取错误 → gopanic（同上形态）；Observer fun[0]=Observe（单方法接口）
// 落 float64(Time/1e6)——魔法数 0x431bde82d7b634db+sar 0x12 = 有符号除 1e6
// （毫秒，与指标名 _milliseconds 互证）；成功恒 (1, nil)。
func (p *prom) LatencyLog(rec LatencyRecord) (int, error) {
	if rec.Time <= 0 {
		return 0, errors.New("LatencyRecord.Time Must Greater Than 0")
	}
	module := strings.TrimSpace(rec.Module)
	if module == "" {
		module = "self"
	}
	method := strings.TrimSpace(rec.Method)
	if method == "" {
		method = "GET"
	}
	o, err := p.histogram.GetMetricWithLabelValues(p.Appname, module, rec.Api, method, p.Idc)
	if err != nil {
		panic(err)
	}
	o.Observe(float64(rec.Time / 1e6))
	return 1, nil
}
