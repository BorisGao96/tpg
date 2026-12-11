// router 单元测试 — nil 防御路径（happy path 不可测：cache.New 内部直读全局 configs 并在
// Redis 连接失败时 zap.Fatal 退出进程，单测环境不可达；func1.1 recover→Fatal 同理）。
package router

import (
	"testing"
)

func TestNewHTTPServerNilLogger(t *testing.T) {
	srv, err := NewHTTPServer(nil)
	if err == nil || err.Error() != "logger required" {
		t.Fatalf("err = %v, want logger required", err)
	}
	if srv != nil {
		t.Fatalf("srv = %+v, want nil", srv)
	}
}
