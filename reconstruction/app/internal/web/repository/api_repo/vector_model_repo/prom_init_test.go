package vector_model_repo

import (
	"os"
	"testing"

	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"
)

func TestMain(m *testing.M) {
	prometheus.Init("p09b1-vector_model_repo-test", "dev", nil, []float64{1, 10, 100, 1000})
	os.Exit(m.Run())
}
