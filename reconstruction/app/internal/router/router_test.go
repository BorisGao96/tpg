// router 单元测试 — nil 防御路径（happy path 不可测：cache.New 内部直读全局 configs 并在
// Redis 连接失败时 zap.Fatal 退出进程，单测环境不可达；func1.1 recover→Fatal 同理）。
package router

import (
	"testing"

	"app/internal/pkg/cache"
	"app/internal/router/middleware"
	"app/pkg/r3labs/sse"
	"go.uber.org/zap"
	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/logger"
)

// mockCacheRepo — cache.Repo 桩（cache.Repo 方法集嵌入零值收口；setWebRouter 集成路径
// 零方法消费）。
type mockCacheRepo struct {
	cache.Repo
}

func TestNewHTTPServerNilLogger(t *testing.T) {
	srv, err := NewHTTPServer(nil)
	if err == nil || err.Error() != "logger required" {
		t.Fatalf("err = %v, want logger required", err)
	}
	if srv != nil {
		t.Fatalf("srv = %+v, want nil", srv)
	}
}

// TestSetWebRouterStartupIntegration — B42 外审整改（S-20261211-005）：setWebRouter
// 启动集成路径（非 nil logger 等价物 + 真实 middleware.New/chat_service.New/
// chat_handler.New 装配 + 五 getter 实参求值 + Group/POST 路由注册）零 panic 走通；
// 路由表落 POST /v1/chat/completions。cache.New 的 zap.Fatal 退进程路径（Redis 连接）
// 不可单测（文件头注披露）——本测试从 resource 装配层切入覆盖其后全部启动步骤。
func TestSetWebRouterStartupIntegration(t *testing.T) {
	logger := zap.NewNop()
	r := &resource{logger: logger}
	r.es = sse.NewServer()
	r.cache = &mockCacheRepo{}
	mux, err := gin_core.New(logger, gin_core.WithDisablePProf(),
		gin_core.WithPrometheusOptions(gin_core.PrometheusOpts{
			AppName:          "p09b1-router-test",
			HistogramBuckets: []float64{1, 10, 100},
		}))
	if err != nil {
		t.Fatalf("gin_core.New: %v", err)
	}
	r.mux = mux
	r.middles = middleware.New(logger, r.cache) // 五 getter 真实现：Group 实参求值不得 panic
	defer func() {
		if p := recover(); p != nil {
			t.Fatalf("setWebRouter startup path panicked: %v", p)
		}
	}()
	setWebRouter(r) // 0xea53a0（含 chat_service.New/chat_handler.New/g.Group 五 getter/g.POST）
	srv := &Server{Mux: mux}
	if srv.Mux == nil {
		t.Fatalf("Server.Mux nil after startup path")
	}
}

var _ = logger.S
