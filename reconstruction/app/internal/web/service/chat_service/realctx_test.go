package chat_service

import (
	"net/http/httptest"
	"os"
	"sync"
	"testing"

	"go.uber.org/zap"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

var (
	realCtxOnce sync.Once
	realMux     gin_core.Mux
	realMuxErr  error
	baseRealCtx gin_core.Context
	ctxCapture  = make(chan gin_core.Context, 8)
)

func TestMain(m *testing.M) {
	realCtxOnce.Do(func() {
		realMux, realMuxErr = gin_core.New(zap.NewNop(),
			gin_core.WithDisablePProf(),
			gin_core.WithPrometheusOptions(gin_core.PrometheusOpts{AppName: "p09b1-chat-service-test", HistogramBuckets: []float64{1, 10, 100, 1000}}))
		if realMuxErr == nil {
			realMux.Group("/t").GET("/ctx", func(c gin_core.Context) { ctxCapture <- c.Copy() })
		}
	})
	if realMuxErr != nil {
		panic(realMuxErr)
	}
	realMux.ServeHTTP(httptest.NewRecorder(), httptest.NewRequest("GET", "/t/ctx", nil))
	baseRealCtx = <-ctxCapture
	os.Exit(m.Run())
}

// newRealCtx — 每测独立真上下文：baseRealCtx 深拷贝（键面独立；不再走 mux 二次请求——
// PrometheusAccessLogger 的异步 report goroutine 读池化 gin context，二次请求 -race 必撞）。
func newRealCtx(t *testing.T) gin_core.Context {
	t.Helper()
	return baseRealCtx.Copy()
}
