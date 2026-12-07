// Reconstruction of original/app (binary_id sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd).
// Go toolchain: go1.21.5 (P01 BuildInfo). Dependency versions from dependency_master
// (P03 buildinfo registry, confidence B); go.sum is generated at P09 compile time.
module app

go 1.21.5

require (
	github.com/fsnotify/fsnotify v1.7.0 // DEP-008
	github.com/gin-gonic/gin v1.10.0 // DEP-013
	github.com/go-redis/redis/v8 v8.11.5 // DEP-023
	github.com/go-playground/validator/v10 v10.20.0 // DEP-022
	github.com/pkg/errors v0.9.1 // DEP-039
	github.com/segmentio/kafka-go v0.4.47 // DEP-046 v0.4.47
	github.com/spf13/viper v1.18.2 // DEP-053
	go.uber.org/zap v1.24.0 // DEP-068
	v.src.corp.qihoo.net/soweb/go-lego v1.12.38 // DEP-082 (vendor framework)
)
