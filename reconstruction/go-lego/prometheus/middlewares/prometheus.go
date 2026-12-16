package middlewares

import (
	"time"

	"github.com/gin-gonic/gin"
	"github.com/sirupsen/logrus"

	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"
)

func PrometheusAccessLogger() gin.HandlerFunc {
	return func(c *gin.Context) {
		start := time.Now()
		c.Next()
		go func() {
			if prometheus.GetWrapper() == nil {
				logrus.Warn("need to init prometheus!!!")
				return
			}
			method := c.Request.Method
			path := c.Request.URL.Path
			status := c.Writer.Status()
			if !inArray(path, prometheus.GetWrapper().WatchPath) {
				return
			}
			prometheus.GetWrapper().QpsCountLog(prometheus.QPSRecord{Api: path, Method: method, Code: status})
			cost := time.Since(start)
			prometheus.GetWrapper().LatencyLog(prometheus.LatencyRecord{Time: cost, Api: path, Method: method})
			logrus.WithFields(logrus.Fields{
				"method":  method,
				"path":    path,
				"status":  status,
				"latency": cost,
			}).Debug("[app level]prometheus access logger")
		}()
	}
}
