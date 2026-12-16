// Reconstruction of v.src.corp.qihoo.net/soweb/go-lego v1.12.38 (DEP-082,
// vendor framework of original/app binary_id
// sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd).
// P07-MOD-040 first wave (S-20261215-003): leaf packages errno/md5/color/
// browser/time_parse/env/shutdown/ip-tools/prometheus-middlewares, asm-first
// per AGENTS.md. Whole-module app wiring stays P09 per the DEP-082 boundary
// caliber (R07/B44 precedent).
module v.src.corp.qihoo.net/soweb/go-lego

go 1.21.5

require (
	github.com/TheZeroSlave/zapsentry v1.8.1 // DEP-002（logger sentry 核：NewCore(Configuration,Factory) 签名+Configuration 字段亲读）
	github.com/getsentry/sentry-go v0.11.0 // DEP-010（NewSentryClientFromDSN 闭包 sentry.NewClient(ClientOptions{Dsn})）
	github.com/gin-contrib/pprof v1.3.0 // DEP-014（gin-core New pprof 装配 0xbd7220 RouteRegister：rg+空 prefix+空变参锚亲读；v1.3.0 签名 RouteRegister(rg, prefixOptions ...string)）
	github.com/gin-gonic/gin v1.10.0 // DEP-013（gin-core context 底层：c.ctx.* 直呼 + binding.JSON/Query/Form/FormPost + render）
	github.com/pkg/errors v0.9.1 // DEP-039（errno.WithErr errors.WithStack 内联展开实证：callers+newobject(withStack{error,stack *stack})）
	github.com/prometheus/client_golang v1.18.0 // DEP-040（prom.counter/histogram 字段类型 desc name 亲读 + V2 构造器/UnconstrainedLabels/MustRegister 调用面）
	github.com/rs/cors v1.8.0 // DEP-045（gin-core New cors 装配 0xbdab00 = rs/cors/wrapper/gin.New：AllowedOrigins/Methods/Headers 亲读）
	github.com/sirupsen/logrus v1.9.3 // DEP-054（PrometheusAccessLogger.func7.1：WithFields/Debug/Warn 四键+双串亲读）
	github.com/swaggo/files/v2 v2.0.0 // indirect; DEP-058（http-swagger/v2 依赖树钉版）
	github.com/swaggo/http-swagger/v2 v2.0.2 // DEP-059（gin-core New swagger 装配 0xba8c80 Handler+Layout/DefaultModelsExpandDepth 闭包对；Config.Layout@0x88/DefaultModelsExpandDepth@0x98 与上游 v2.0.2 源码逐字段吻合）
	github.com/swaggo/swag v1.16.3 // indirect; DEP-057（http-swagger 依赖）
	go.opentelemetry.io/contrib/instrumentation/github.com/gin-gonic/gin/otelgin v0.29.0 // DEP-063（gin-core New otelgin.Middleware 0xc39a20：ServiceName 单串+空 opts 锚亲读）
	go.opentelemetry.io/otel v1.11.2 // DEP-064（otel global SetTracerProvider/SetTextMapPropagator 0xbf3940/0xbf3be0 亲读）
	go.opentelemetry.io/otel/exporters/jaeger v1.5.0 // DEP-065（tracerProvider jaeger 分支：WithAgentEndpoint.func1 envOr 双串+New(endpointOption) 单参 0xc32bc0 亲读；v1.5.0 jaeger.go:46 New 非 variadic）
	go.opentelemetry.io/otel/exporters/stdout/stdouttrace v1.11.2 // DEP-066（tracerProvider stdout 分支：WithPrettyPrint itab 0x1af77e0+New 0xc38e60 亲读）
	go.opentelemetry.io/otel/sdk v1.11.2 // DEP-067（tracerProvider：TraceIDRatioBased 1e-4/ParentBased/AlwaysSample.Description 禁令/WithBatcher/WithResource/WithSampler/NewTracerProvider 0xc22d00 亲读；sdk provider.go:305-349 With* 闭包体逐行同形）
	go.uber.org/multierr v1.6.0 // DEP-069（func2.1 errors 聚合 Append 0xa9b980 ×2 亲读）
	go.uber.org/zap v1.24.0 // DEP-068（logger/EncoderConfig 键序+三 encoder funcval 亲读）
	google.golang.org/grpc v1.65.0 // DEP-074（trace.Grpc Meta 字段 metadata.MD；map[string][]string 形态 ELF desc 0x1088bc0+map desc key/elem kind 亲读）
	gopkg.in/natefinch/lumberjack.v2 v2.0.0 // DEP-078（WithFileRotationPConfig 96B 按值传参+Filename Dir MkdirAll）
)

require go.opentelemetry.io/otel/trace v1.11.2

require (
	github.com/KyleBanks/depth v1.2.1 // indirect
	github.com/beorn7/perks v1.0.1 // indirect
	github.com/bytedance/sonic v1.11.6 // indirect
	github.com/bytedance/sonic/loader v0.1.1 // indirect
	github.com/cespare/xxhash/v2 v2.3.0 // indirect
	github.com/cloudwego/base64x v0.1.4 // indirect
	github.com/cloudwego/iasm v0.2.0 // indirect
	github.com/davecgh/go-spew v1.1.1 // indirect
	github.com/gabriel-vasile/mimetype v1.4.3 // indirect
	github.com/gin-contrib/sse v0.1.0 // indirect
	github.com/go-logr/logr v1.2.3 // indirect
	github.com/go-logr/stdr v1.2.2 // indirect
	github.com/go-openapi/jsonpointer v0.19.5 // indirect
	github.com/go-openapi/jsonreference v0.20.0 // indirect
	github.com/go-openapi/spec v0.20.6 // indirect
	github.com/go-openapi/swag v0.19.15 // indirect
	github.com/go-playground/locales v0.14.1 // indirect
	github.com/go-playground/universal-translator v0.18.1 // indirect
	github.com/go-playground/validator/v10 v10.20.0 // indirect
	github.com/goccy/go-json v0.10.2 // indirect
	github.com/josharian/intern v1.0.0 // indirect
	github.com/json-iterator/go v1.1.12 // indirect
	github.com/klauspost/cpuid/v2 v2.2.7 // indirect
	github.com/leodido/go-urn v1.4.0 // indirect
	github.com/mailru/easyjson v0.7.6 // indirect
	github.com/mattn/go-isatty v0.0.20 // indirect
	github.com/matttproud/golang_protobuf_extensions/v2 v2.0.0 // indirect
	github.com/modern-go/concurrent v0.0.0-20180306012644-bacd9c7ef1dd // indirect
	github.com/modern-go/reflect2 v1.0.2 // indirect
	github.com/pelletier/go-toml/v2 v2.2.2 // indirect
	github.com/prometheus/client_model v0.5.0 // indirect
	github.com/prometheus/common v0.45.0 // indirect
	github.com/prometheus/procfs v0.12.0 // indirect
	github.com/twitchyliquid64/golang-asm v0.15.1 // indirect
	github.com/ugorji/go/codec v1.2.12 // indirect
	go.uber.org/atomic v1.7.0 // indirect
	golang.org/x/arch v0.8.0 // indirect
	golang.org/x/crypto v0.23.0 // indirect
	golang.org/x/net v0.25.0 // indirect
	golang.org/x/sys v0.20.0 // indirect
	golang.org/x/text v0.15.0 // indirect
	golang.org/x/tools v0.7.0 // indirect
	google.golang.org/protobuf v1.34.1 // indirect
	gopkg.in/yaml.v2 v2.4.0 // indirect
	gopkg.in/yaml.v3 v3.0.1 // indirect
)
