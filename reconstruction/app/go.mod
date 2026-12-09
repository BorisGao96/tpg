// Reconstruction of original/app (binary_id sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd).
// Go toolchain: go1.21.5 (P01 BuildInfo). Dependency versions from dependency_master
// (P03 buildinfo registry, confidence B); go.sum is generated at P09 compile time.
module app

go 1.21.5

require (
	github.com/beego/beego/v2 v2.1.6 // DEP-003（B32 轮 httplib_filter/prometheus.go 落码增补；API-shape 亲读核对：BeegoHTTPRequest url@0/req@16 布局与二进制 DWARF 逐字段吻合）
	github.com/google/uuid v1.6.0 // DEP-026（B40 轮落码增补：chat_service.getStreamId NewUUID/encodeHex 消费；版本=buildinfo registry DEP-026 证据值 v1.6.0）
	github.com/fsnotify/fsnotify v1.7.0 // DEP-008
	github.com/gin-gonic/gin v1.10.0 // DEP-013
	github.com/go-redis/redis/v8 v8.11.5 // DEP-023
	github.com/go-playground/validator/v10 v10.20.0 // DEP-022
	github.com/pkg/errors v0.9.1 // DEP-039
	github.com/segmentio/kafka-go v0.4.47 // DEP-046 v0.4.47
	github.com/spf13/viper v1.18.2 // DEP-053
	github.com/swaggo/swag v1.16.3 // DEP-057（B32 轮 docs.go 落码增补；API-shape 亲读核对：Spec 十字段/InstanceName 无分支 getter/Register 签名与二进制 DWARF/asm 逐一吻合）
	go.uber.org/zap v1.24.0 // DEP-068
	v.src.corp.qihoo.net/soweb/go-lego v1.12.38 // DEP-082 (vendor framework)

	gopkg.in/cenkalti/backoff.v1 v1.1.0 // DEP-076（B31 轮 client.go 落码增补，主会话批准；API-shape 核对通过）
	golang.org/x/net v0.28.0 // indirect; DEP-070（backoff.v1 context.go 图外导入——其 go.mod 无 require 面，MVS 需显式钉版；版本取本二进制 buildinfo 证据值，非 @latest）

	// B32 轮增补（indirect）：swag v1.16.3 依赖树按本二进制 buildinfo 证据钉版（P03 registry 口径，
	// 非 @latest）。注：证据版本树仍含 unpruned 旧 go 指令模块（easyjson v0.7.7=go1.12/testify
	// v1.8.0=go1.13/yaml.v3 v3.0.1=无 go 指令），编译面全图遍历会连带主模块 require 面中的
	// go-lego（不可达）——单包 docs 的模块内编译/测试/vet 阻塞机制已登记（B32 报告）；docs
	// 交付字节经隔离模块副本真实测试（2/2 PASS 含 -race，sha256 对账）。
	github.com/KyleBanks/depth v1.2.1 // indirect; buildinfo
	github.com/go-openapi/jsonpointer v0.21.0 // indirect; buildinfo
	github.com/go-openapi/jsonreference v0.21.0 // indirect; buildinfo
	github.com/go-openapi/spec v0.21.0 // indirect; buildinfo
	github.com/go-openapi/swag v0.23.0 // indirect; buildinfo
	github.com/mailru/easyjson v0.7.7 // indirect; buildinfo
	golang.org/x/tools v0.24.0 // indirect; buildinfo
	gopkg.in/yaml.v3 v3.0.1 // indirect; buildinfo
)
