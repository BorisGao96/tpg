package adm_manage_api_repo

import (
	"os"
	"testing"

	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"
)

func TestMain(m *testing.M) {
	prometheus.Init("p09b1-adm-manage-api-test", "dev", nil, []float64{1, 10, 100, 1000})
	os.Exit(m.Run())
}
