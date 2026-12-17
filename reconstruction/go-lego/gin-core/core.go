package gincore

import (
	"encoding/json"
	"fmt"
	"net/http"
	"net/url"
	"os"
	"runtime/debug"
	"text/template"
	"time"

	"github.com/gin-contrib/pprof"
	"github.com/gin-gonic/gin"
	"github.com/pkg/errors"
	"github.com/rs/cors"
	corsgin "github.com/rs/cors/wrapper/gin"
	"github.com/swaggo/http-swagger/v2"
	otelgin "go.opentelemetry.io/contrib/instrumentation/github.com/gin-gonic/gin/otelgin"
	"go.opentelemetry.io/otel"
	"go.opentelemetry.io/otel/attribute"
	"go.opentelemetry.io/otel/exporters/jaeger"
	"go.opentelemetry.io/otel/exporters/stdout/stdouttrace"
	"go.opentelemetry.io/otel/propagation"
	"go.opentelemetry.io/otel/sdk/resource"
	sdktrace "go.opentelemetry.io/otel/sdk/trace"
	"go.uber.org/multierr"
	"go.uber.org/zap"

	ip "v.src.corp.qihoo.net/soweb/go-lego/ip-tools"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/browser"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/env"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/errno"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/trace"
	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"
	middlewares "v.src.corp.qihoo.net/soweb/go-lego/prometheus/middlewares"
)

type Option func(*option)

type option struct {
	disablePProf        bool
	disableTraceInfo    bool
	disableTraceBigInfo bool
	disableSwagger      bool
	disablePrometheus   bool
	prometheusOpts      PrometheusOpts
	panicNotify         OnPanicNotify
	enableCors          bool
	enableOpenBrowser   string
	debugQueryArg       string
	enableLogRequestID  bool
	withoutTraceID      bool
	payloadField        PayloadField
	staticFileSystem    StaticFileSystem
	otelOpts            OpenTelemetryOpts
}

type OnPanicNotify func(c Context, value any, stack string)

type PrometheusOpts struct {
	AppName          string
	WatchPath        []string
	HistogramBuckets []float64
	MetricsPath      string
	MetricsPort      int
}

type OpenTelemetryOpts struct {
	ServiceName string
	StdoutTrace bool
	Endpoint    jaeger.EndpointOption
	Sampler     sdktrace.Sampler
}

type StaticFileSystem struct {
	AssertRelativePath    string
	AssetFileDirectory    string
	HtmlTemplateDirectory string
	HtmlTemplateFuncMap   template.FuncMap
}

type PayloadField struct {
	Errno   string
	Message string
	Data    string
}

func WithDisablePProf() Option {
	return func(o *option) {
		o.disablePProf = true
	}
}

// WithDisablePrometheus — 增补槽（业主 2026-12-17 裁决；disablePrometheus
// 字段 ELF 在证——option 15 字段 312B 全表，二进制仅 WithDisablePProf/
// WithPrometheusOptions 两个导出构造器，本 setter 属上游内联剪除形态，
// 受控偏差在册）。
func WithDisablePrometheus() Option {
	return func(o *option) {
		o.disablePrometheus = true
	}
}

func WithPrometheusOptions(opts PrometheusOpts) Option {
	return func(o *option) {
		o.prometheusOpts = opts
	}
}

func New(logger *zap.Logger, opts ...Option) (Mux, error) {
	if logger == nil {
		return nil, errors.New("logger required")
	}
	gin.SetMode(gin.ReleaseMode)
	engine := gin.New()
	m := &mux{engine: engine}
	fmt.Fprintln(os.Stdout, fmt.Sprintf("\x1b[32m%s\x1b[0m", fmt.Sprintf("* [register env %s]", env.Value())))
	whitelist := map[string]bool{
		"/gometrics":                true,
		"/debug/pprof/":             true,
		"/debug/pprof/cmdline":      true,
		"/debug/pprof/profile":      true,
		"/debug/pprof/symbol":       true,
		"/debug/pprof/trace":        true,
		"/debug/pprof/allocs":       true,
		"/debug/pprof/block":        true,
		"/debug/pprof/goroutine":    true,
		"/debug/pprof/heap":         true,
		"/debug/pprof/mutex":        true,
		"/debug/pprof/threadcreate": true,
		"/favicon.ico":              true,
		"/system/health":            true,
	}
	options := &option{}
	for i := range opts {
		opts[i](options)
	}
	sf := options.staticFileSystem
	if sf.AssertRelativePath != "" && sf.AssetFileDirectory != "" {
		engine.StaticFS(sf.AssertRelativePath, http.Dir(sf.AssetFileDirectory))
	}
	if sf.HtmlTemplateDirectory != "" && sf.HtmlTemplateFuncMap != nil {
		engine.LoadHTMLGlob(sf.HtmlTemplateDirectory)
	}
	if !options.disablePProf && !env.IsDev() {
		pprof.RouteRegister(&engine.RouterGroup, "")
		fmt.Fprintln(os.Stdout, fmt.Sprintf("\x1b[32m%s\x1b[0m", "* [register pprof]"))
	}
	if !options.disableSwagger && os.Getenv("API_DOC") != "" {
		engine.GET("/docs/*any", gin.WrapH(httpSwagger.Handler(httpSwagger.Layout("BaseLayout"), httpSwagger.DefaultModelsExpandDepth(-1))))
		fmt.Fprintln(os.Stdout, fmt.Sprintf("\x1b[32m%s\x1b[0m", "* [register swagger]"))
	}
	if options.enableCors {
		engine.Use(corsgin.New(cors.Options{
			AllowedOrigins: []string{"*"},
			AllowedMethods: []string{"HEAD", "GET", "POST", "PUT", "PATCH", "DELETE"},
			AllowedHeaders: []string{"*"},
		}))
	}
	if options.enableOpenBrowser != "" {
		_ = browser.Open(options.enableOpenBrowser)
		fmt.Fprintln(os.Stdout, fmt.Sprintf("\x1b[32m%s\x1b[0m", "* [register open browser '"+options.enableOpenBrowser+"'"))
	}
	engine.Use(func(gc *gin.Context) {
		defer func(l *zap.Logger) {
			if r := recover(); r != nil {
				l.Error("got panic",
					zap.String("panic", fmt.Sprintf("%+v", r)),
					zap.String("stack", string(debug.Stack())))
			}
		}(logger)
		gc.Next()
	})
	if options.otelOpts.ServiceName != "" {
		tp, tpErr := tracerProvider(options.otelOpts)
		if tpErr != nil {
			return m, nil
		}
		otel.SetTracerProvider(tp)
		otel.SetTextMapPropagator(propagation.NewCompositeTextMapPropagator(propagation.TraceContext{}, propagation.Baggage{}))
		engine.Use(otelgin.Middleware(options.otelOpts.ServiceName))
	}
	if !options.disablePrometheus {
		po := options.prometheusOpts
		prometheus.Init(po.AppName, env.Value(), po.WatchPath, po.HistogramBuckets)
		metricsPath := po.MetricsPath
		if metricsPath == "" {
			metricsPath = "/gometrics"
		}
		metricsPort := po.MetricsPort
		if metricsPort == 0 {
			metricsPort = 18081
		}
		prometheus.MetricsServerStart(metricsPath, metricsPort)
		engine.Use(middlewares.PrometheusAccessLogger())
	}
	engine.Use(func(gc *gin.Context) {
		startTime := time.Now()
		cc := contextPool.Get().(*context)
		cc.ctx = gc
		defer releaseContext(cc)
		cc.init()
		cc.setLogger(logger)
		ipAddr := ip.GetClientIP(cc.Request())
		inner := ip.IsInnerIP(ipAddr)
		cc.setClientIP(ipAddr)
		cc.setIsInner(inner)
		if options.debugQueryArg != "" {
			cc.setDebugVal(gc.Query(options.debugQueryArg))
		}
		if !whitelist[gc.Request.URL.Path] {
			if v := cc.GetHeader("TRACE-ID"); v != "" {
				cc.setTrace(trace.New(v))
			} else {
				cc.setTrace(trace.New(""))
			}
			if !options.withoutTraceID {
				cc.SetLoggerTraceID(cc.Trace().ID())
			}
			if options.enableLogRequestID && !whitelist[gc.Request.URL.Path] {
				rid := cc.GetHeader("X-REQUEST-ID")
				if rid != "" {
					cc.Set(keyRequestID, rid)
				} else {
					t := trace.New("")
					rid = fmt.Sprintf("%s%s", "REQ_", t.Identifier)
					cc.Set(keyRequestID, rid)
				}
				cc.SetHeader("X-REQUEST-ID", rid)
				cc.SetLoggerRequestID(rid)
			}
		}
		defer func() {
			if r := recover(); r != nil {
				stack := string(debug.Stack())
				logger.Error("got panic",
					zap.String("panic", fmt.Sprintf("%+v", r)),
					zap.String("stack", stack))
				cc.AbortWithError(&internalErrno{HttpCode: 500, BusinessCode: 10564, Message: "Internal Server Error"})
				if options.panicNotify != nil {
					options.panicNotify(cc, r, stack)
				}
			}
			if gc.Writer.Status() == 404 {
				return
			}
			dbg := cc.GetDebugOutput()
			var chainErr error
			var businessCode int
			var businessCodeMsg string
			var payload any
			if gc.IsAborted() {
				for i := range gc.Errors {
					chainErr = multierr.Append(chainErr, gc.Errors[i])
				}
				if ae := cc.abortError(); ae != nil {
					if e := ae.GetErr(); e != nil {
						chainErr = multierr.Append(chainErr, e)
					}
					businessCode = ae.GetBusinessCode()
					businessCodeMsg = ae.GetMsg()
					if t := cc.Trace(); t != nil {
						cc.SetHeader("TRACE-ID", t.ID())
					}
					gc.JSONP(200, map[string]any{
						payloadFieldKey(options, true):  int64(businessCode),
						payloadFieldKey(options, false): businessCodeMsg,
						"_dbg":                          dbg,
					})
				}
			} else {
				payload = cc.getPayload()
				if payload != nil {
					if t := cc.Trace(); t != nil {
						cc.SetHeader("TRACE-ID", t.ID())
					}
					gc.JSONP(200, map[string]any{
						payloadFieldKey(options, true):  int64(0),
						payloadFieldKey(options, false): "success",
						"data":                          payload,
						"_dbg":                          dbg,
					})
				}
			}
			t := cc.Trace()
			if t == nil {
				return
			}
			tt := t.(*trace.Trace)
			uri, _ := url.QueryUnescape(gc.Request.URL.RequestURI())
			body := string(cc.RawData())
			if options.disableTraceBigInfo {
				if len(body) > 1000 {
					body = ""
				}
				if len(uri) > 1000 {
					uri = ""
				}
			}
			tt.Request = &trace.Request{
				TTL:        "un-limit",
				Method:     gc.Request.Method,
				DecodedURL: uri,
				Header:     gc.Request.Header,
				Body:       body,
			}
			respBody := payload
			if payload != nil && options.disableTraceBigInfo {
				if b, e := json.Marshal(payload); e != nil || len(b) > 1000 {
					respBody = ""
				}
			}
			tt.Response = &trace.Response{
				Header:          gc.Writer.Header(),
				Body:            respBody,
				BusinessCode:    businessCode,
				BusinessCodeMsg: businessCodeMsg,
				HttpCode:        gc.Writer.Status(),
				HttpCodeMsg:     http.StatusText(gc.Writer.Status()),
				CostSeconds:     time.Since(startTime).Seconds(),
			}
			tt.Success = !gc.IsAborted() && gc.Writer.Status() == 200
			tt.CostSeconds = time.Since(startTime).Seconds()
			traceInfo := zap.Any("trace_info", tt)
			if options.disableTraceInfo {
				traceInfo = zap.Any("trace_info", "")
			}
			fields := []zap.Field{
				traceInfo,
				zap.Any("method", gc.Request.Method),
				zap.Any("path", uri),
				zap.Any("http_code", int64(gc.Writer.Status())),
				zap.Any("business_code", int64(businessCode)),
				zap.Any("success", tt.Success),
				zap.Any("cost_seconds", tt.CostSeconds),
				zap.Any("trace_id", tt.Identifier),
			}
			if chainErr != nil {
				fields = append(fields, zap.Error(chainErr))
			} else {
				fields = append(fields, zap.Skip())
			}
			logger.Info("core-interceptor", fields...)
		}()
		gc.Next()
	})
	engine.NoMethod(wrapHandlers([]HandlerFunc{DisableTrace})...)
	engine.NoRoute(wrapHandlers([]HandlerFunc{DisableTrace})...)
	root := m.Group("/system")
	root.GET("/health", func(c Context) {
		c.Payload(struct {
			Timestamp   time.Time `json:"timestamp"`
			Environment string    `json:"environment"`
			Host        string    `json:"host"`
			Status      string    `json:"status"`
		}{time.Now(), env.Value(), c.Host(), "ok"})
	})
	return m, nil
}

func payloadFieldKey(o *option, errnoKey bool) string {
	if errnoKey {
		if o.payloadField.Errno != "" {
			return o.payloadField.Errno
		}
		return "errno"
	}
	if o.payloadField.Message != "" {
		return o.payloadField.Message
	}
	return "message"
}

type internalErrno struct {
	HttpCode     int
	BusinessCode int
	Message      string
}

func (e *internalErrno) GetBusinessCode() int { return e.BusinessCode }
func (e *internalErrno) GetErr() error        { return nil }
func (e *internalErrno) GetHttpCode() int     { return e.HttpCode }
func (e *internalErrno) GetMsg() string       { return e.Message }
func (e *internalErrno) ToString() string     { return e.Message }
func (e *internalErrno) WithErr(err error) errno.Error {
	return e
}

func tracerProvider(o OpenTelemetryOpts) (*sdktrace.TracerProvider, error) {
	var exporter sdktrace.SpanExporter
	var err error
	if o.StdoutTrace && env.IsDev() {
		exporter, err = stdouttrace.New(stdouttrace.WithPrettyPrint())
	} else {
		e := o.Endpoint
		if e == nil {
			e = jaeger.WithAgentEndpoint()
		}
		exporter, err = jaeger.New(e)
	}
	if err != nil {
		return nil, err
	}
	sampler := o.Sampler
	if sampler == nil {
		sampler = sdktrace.ParentBased(sdktrace.TraceIDRatioBased(1e-4))
	}
	if sampler.Description() == sdktrace.AlwaysSample().Description() {
		panic("`AlwaysSample` is forbidden due to the storage pressure")
	}
	res := resource.NewWithAttributes(
		"https://opentelemetry.io/schemas/1.4.0",
		attribute.String("service.name", o.ServiceName),
		attribute.String("idc", env.Value()),
	)
	tp := sdktrace.NewTracerProvider(
		sdktrace.WithBatcher(exporter),
		sdktrace.WithResource(res),
		sdktrace.WithSampler(sampler),
	)
	return tp, nil
}
