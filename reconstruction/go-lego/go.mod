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
	github.com/pkg/errors v0.9.1 // DEP-039（errno.WithErr errors.WithStack 内联展开实证：callers+newobject(withStack{error,stack *stack})）
	github.com/prometheus/client_golang v1.18.0 // DEP-040（prom.counter/histogram 字段类型 desc name 亲读 + V2 构造器/UnconstrainedLabels/MustRegister 调用面）
	go.uber.org/zap v1.24.0 // DEP-068（logger/EncoderConfig 键序+三 encoder funcval 亲读）
	google.golang.org/grpc v1.65.0 // DEP-074（trace.Grpc Meta 字段 metadata.MD；map[string][]string 形态 ELF desc 0x1088bc0+map desc key/elem kind 亲读）
	gopkg.in/natefinch/lumberjack.v2 v2.0.0 // DEP-078（WithFileRotationPConfig 96B 按值传参+Filename Dir MkdirAll）
)

require (
	github.com/beorn7/perks v1.0.1 // indirect
	github.com/cespare/xxhash/v2 v2.3.0 // indirect
	github.com/davecgh/go-spew v1.1.1 // indirect
	github.com/matttproud/golang_protobuf_extensions/v2 v2.0.0 // indirect
	github.com/prometheus/client_model v0.5.0 // indirect
	github.com/prometheus/common v0.45.0 // indirect
	github.com/prometheus/procfs v0.12.0 // indirect
	go.uber.org/atomic v1.7.0 // indirect
	go.uber.org/multierr v1.6.0 // indirect
	golang.org/x/sys v0.20.0 // indirect
	google.golang.org/protobuf v1.34.1 // indirect
)
