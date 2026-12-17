package so_model_tokenize_repo

import (
	"os"
	"testing"

	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"
)

func TestMain(m *testing.M) {
	prometheus.Init("p09b1-so_model_tokenize_repo-test", "dev", nil, []float64{1, 10, 100, 1000})
	os.Exit(m.Run())
}
