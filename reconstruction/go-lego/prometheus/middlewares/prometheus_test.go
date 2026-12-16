package middlewares

import (
	"io"
	"net/http/httptest"
	"testing"

	"github.com/gin-gonic/gin"
	"github.com/sirupsen/logrus"

	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"
)

func TestPrometheusAccessLoggerNilWrapperWarn(t *testing.T) {
	if prometheus.GetWrapper() != nil {
		t.Skip("Wrapper initialized in this process; nil face unreachable")
	}
	out := logrus.StandardLogger().Out
	logrus.SetOutput(io.Discard)
	defer logrus.SetOutput(out)
	e := gin.New()
	e.Use(PrometheusAccessLogger())
	e.GET("/x", func(c *gin.Context) { c.Status(200) })
	w := httptest.NewRecorder()
	e.ServeHTTP(w, httptest.NewRequest("GET", "/x", nil))
	if w.Code != 200 {
		t.Fatalf("code = %d", w.Code)
	}
}
