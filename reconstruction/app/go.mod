// Reconstruction of original/app (binary_id sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd).
// Go toolchain: go1.21.5 (P01 BuildInfo). Dependency versions from dependency_master
// (P03 buildinfo registry, confidence B); go.sum is generated at P09 compile time.
module app

go 1.21.5

require (
	github.com/beego/beego/v2 v2.1.6 // DEP-003（B32 轮 httplib_filter/prometheus.go 落码增补；API-shape 亲读核对：BeegoHTTPRequest url@0/req@16 布局与二进制 DWARF 逐字段吻合）
	github.com/fsnotify/fsnotify v1.7.0 // DEP-008
	github.com/go-playground/validator/v10 v10.20.0 // DEP-022
	github.com/go-redis/redis/v8 v8.11.5 // DEP-023
	github.com/google/uuid v1.6.0 // DEP-026（B40 轮落码增补：chat_service.getStreamId NewUUID/encodeHex 消费；版本=buildinfo registry DEP-026 证据值 v1.6.0）
	github.com/pkg/errors v0.9.1 // DEP-039
	github.com/segmentio/kafka-go v0.4.47 // DEP-046 v0.4.47
	github.com/spf13/viper v1.18.2 // DEP-053
	github.com/swaggo/swag v1.16.3 // DEP-057（B32 轮 docs.go 落码增补；API-shape 亲读核对：Spec 十字段/InstanceName 无分支 getter/Register 签名与二进制 DWARF/asm 逐一吻合）
	go.uber.org/zap v1.24.0 // DEP-068
	gopkg.in/cenkalti/backoff.v1 v1.1.0 // DEP-076（B31 轮 client.go 落码增补，主会话批准；API-shape 核对通过）
	gopkg.in/natefinch/lumberjack.v2 v2.0.0
	v.src.corp.qihoo.net/soweb/go-lego v1.12.38 // DEP-082 (vendor framework)
)

require (

	// B32 轮增补（indirect）：swag v1.16.3 依赖树按本二进制 buildinfo 证据钉版（P03 registry 口径，
	// 非 @latest）。注：证据版本树仍含 unpruned 旧 go 指令模块（easyjson v0.7.7=go1.12/testify
	// v1.8.0=go1.13/yaml.v3 v3.0.1=无 go 指令），编译面全图遍历会连带主模块 require 面中的
	// go-lego（不可达）——单包 docs 的模块内编译/测试/vet 阻塞机制已登记（B32 报告）；docs
	// 交付字节经隔离模块副本真实测试（2/2 PASS 含 -race，sha256 对账）。
	github.com/KyleBanks/depth v1.2.1 // indirect; buildinfo
	github.com/TheZeroSlave/zapsentry v1.8.1 // indirect
	github.com/beorn7/perks v1.0.1 // indirect
	github.com/bytedance/sonic v1.11.6 // indirect
	github.com/bytedance/sonic/loader v0.1.1 // indirect
	github.com/cespare/xxhash/v2 v2.3.0 // indirect
	github.com/cloudwego/base64x v0.1.4 // indirect
	github.com/cloudwego/iasm v0.2.0 // indirect
	github.com/dgryski/go-rendezvous v0.0.0-20200823014737-9f7001d12a5f // indirect
	github.com/gabriel-vasile/mimetype v1.4.3 // indirect
	github.com/getsentry/sentry-go v0.11.0 // indirect
	github.com/gin-contrib/pprof v1.3.0 // indirect
	github.com/gin-contrib/sse v0.1.0 // indirect
	github.com/gin-gonic/gin v1.10.0 // indirect; DEP-013
	github.com/go-logr/logr v1.2.3 // indirect
	github.com/go-logr/stdr v1.2.2 // indirect
	github.com/go-openapi/jsonpointer v0.21.0 // indirect; buildinfo
	github.com/go-openapi/jsonreference v0.21.0 // indirect; buildinfo
	github.com/go-openapi/spec v0.21.0 // indirect; buildinfo
	github.com/go-openapi/swag v0.23.0 // indirect; buildinfo
	github.com/go-playground/locales v0.14.1 // indirect
	github.com/go-playground/universal-translator v0.18.1 // indirect
	github.com/goccy/go-json v0.10.2 // indirect
	github.com/hashicorp/hcl v1.0.0 // indirect
	github.com/josharian/intern v1.0.0 // indirect
	github.com/json-iterator/go v1.1.12 // indirect
	github.com/klauspost/compress v1.17.0 // indirect
	github.com/klauspost/cpuid/v2 v2.2.7 // indirect
	github.com/leodido/go-urn v1.4.0 // indirect
	github.com/magiconair/properties v1.8.7 // indirect
	github.com/mailru/easyjson v0.7.7 // indirect; buildinfo
	github.com/mattn/go-isatty v0.0.20 // indirect
	github.com/matttproud/golang_protobuf_extensions/v2 v2.0.0 // indirect
	github.com/mitchellh/mapstructure v1.5.0 // indirect
	github.com/modern-go/concurrent v0.0.0-20180306012644-bacd9c7ef1dd // indirect
	github.com/modern-go/reflect2 v1.0.2 // indirect
	github.com/pelletier/go-toml/v2 v2.2.2 // indirect
	github.com/pierrec/lz4/v4 v4.1.15 // indirect
	github.com/prometheus/client_golang v1.18.0 // indirect
	github.com/prometheus/client_model v0.5.0 // indirect
	github.com/prometheus/common v0.45.0 // indirect
	github.com/prometheus/procfs v0.12.0 // indirect
	github.com/rs/cors v1.8.0 // indirect
	github.com/sagikazarmark/locafero v0.4.0 // indirect
	github.com/sagikazarmark/slog-shim v0.1.0 // indirect
	github.com/shiena/ansicolor v0.0.0-20200904210342-c7312218db18 // indirect
	github.com/sirupsen/logrus v1.9.3 // indirect
	github.com/sourcegraph/conc v0.3.0 // indirect
	github.com/spf13/afero v1.11.0 // indirect
	github.com/spf13/cast v1.6.0 // indirect
	github.com/spf13/pflag v1.0.5 // indirect
	github.com/subosito/gotenv v1.6.0 // indirect
	github.com/swaggo/files/v2 v2.0.0 // indirect
	github.com/swaggo/http-swagger/v2 v2.0.2 // indirect
	github.com/twitchyliquid64/golang-asm v0.15.1 // indirect
	github.com/ugorji/go/codec v1.2.12 // indirect
	go.opentelemetry.io/contrib/instrumentation/github.com/gin-gonic/gin/otelgin v0.29.0 // indirect
	go.opentelemetry.io/otel v1.11.2 // indirect
	go.opentelemetry.io/otel/exporters/jaeger v1.5.0 // indirect
	go.opentelemetry.io/otel/exporters/stdout/stdouttrace v1.11.2 // indirect
	go.opentelemetry.io/otel/sdk v1.11.2 // indirect
	go.opentelemetry.io/otel/trace v1.11.2 // indirect
	go.uber.org/atomic v1.9.0 // indirect
	go.uber.org/multierr v1.9.0 // indirect
	golang.org/x/arch v0.8.0 // indirect
	golang.org/x/crypto v0.26.0 // indirect
	golang.org/x/exp v0.0.0-20230905200255-921286631fa9 // indirect
	golang.org/x/net v0.28.0 // indirect; DEP-070（backoff.v1 context.go 图外导入——其 go.mod 无 require 面，MVS 需显式钉版；版本取本二进制 buildinfo 证据值，非 @latest）
	golang.org/x/sys v0.23.0 // indirect
	golang.org/x/text v0.17.0 // indirect
	golang.org/x/tools v0.24.0 // indirect; buildinfo
	google.golang.org/grpc v1.65.0 // indirect
	google.golang.org/protobuf v1.34.1 // indirect
	gopkg.in/ini.v1 v1.67.0 // indirect
	gopkg.in/yaml.v3 v3.0.1 // indirect; buildinfo
)

replace v.src.corp.qihoo.net/soweb/go-lego => ../go-lego
