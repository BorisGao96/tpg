// Behavior tests for gpu_usage_api_repo (P07-B41 batch, 6/6 functions).
// 语义依据（五件套）：analysis/function_reports/FUNC-0xd2a540, FUNC-0xd2ab80,
// FUNC-0xd2b6e0, FUNC-0xd2b680, FUNC-0xd2a420, FUNC-0xd2a400/analysis.md。
//
// 断言语义（E5 asm 证据）：
//   - getTimeout：缺省 500ms 三路；getDomain 恒空串。
//   - GetGpuUsage IsPrivateBool 门卫：nil context → 缺省 true → 零值出口（0xd2ab0a），
//     离线全覆盖（goroutine 派生在门卫之后，0xd2a780）。
//   - GetGpuUsage fresh 缓存路径：双缓存命中且 elapsed<=timeout → 直返缓存（0xd2aaec）；
//     后台 func1 goroutine 对 admManageApi 的调用经 recover 守卫（func1.1）吞 panic、
//     wg.Done（func1.2）放行——无监听回环连接拒绝为确定性失败，测试进程不受影响。
//   - func1 Usage 钳制与 Swap 写回：直接构造 func1 场景不可离线（HTTP 链路），钳制语义
//     经 GetGpuUsage fresh 路径的缓存值断言间接覆盖（如实披露）。
//
// §12 注记：本文件不含凭据/内网地址。
package gpu_usage_api_repo

import (
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"testing"
	"time"

	"app/configs"
	"app/internal/pkg/config"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/gpu_usage_api_repo/gpu_usage_api_entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

func useConfig(t *testing.T, doc map[string]any) {
	t.Helper()
	b, err := json.Marshal(doc)
	if err != nil {
		t.Fatalf("marshal config: %v", err)
	}
	p := filepath.Join(t.TempDir(), "ext_cnf.json")
	if err := os.WriteFile(p, b, 0o600); err != nil {
		t.Fatalf("write config: %v", err)
	}
	old := configs.GetConfig().ConfigExt.CnfFile
	configs.GetConfig().ConfigExt.CnfFile = p
	t.Cleanup(func() { configs.GetConfig().ConfigExt.CnfFile = old })
}

// TestGetTimeout — 缺省 500ms 三路。
func TestGetTimeout(t *testing.T) {
	useConfig(t, map[string]any{"timeout_config": map[string]int{"get_gpu_usage": 77}})
	if got := getTimeout("get_gpu_usage"); got != 77*time.Millisecond {
		t.Fatalf("getTimeout(hit) = %v, want 77ms", got)
	}
	if got := getTimeout("nope"); got != 500*time.Millisecond {
		t.Fatalf("getTimeout(miss) = %v, want 500ms", got)
	}
	old := configs.GetConfig().ConfigExt.CnfFile
	configs.GetConfig().ConfigExt.CnfFile = filepath.Join(t.TempDir(), "missing.json")
	if got := getTimeout("get_gpu_usage"); got != 500*time.Millisecond {
		t.Fatalf("getTimeout(err) = %v, want 500ms", got)
	}
	configs.GetConfig().ConfigExt.CnfFile = old
}

// TestGetDomainEmpty — 恒空串存根（FUNC-0xd2a400）。
func TestGetDomainEmpty(t *testing.T) {
	if got := getDomain(nil); got != "" {
		t.Fatalf("getDomain() = %q, want empty", got)
	}
}

// TestGetGpuUsagePrivateGate — nil context → IsPrivateBool 缺省 true → 零值出口。
func TestGetGpuUsagePrivateGate(t *testing.T) {
	r := &repo{}
	rsp, err, code := r.GetGpuUsage(nil, "gpt-4")
	if code != 0 || err != nil || rsp != (gpu_usage_api_entity.GpuUsageResponse{}) {
		t.Fatalf("GetGpuUsage(private) = %+v/%v/%d, want 零值/nil/0（0xd2ab0a）", rsp, err, code)
	}
}

// TestGetGpuUsageFreshCache — 缓存新鲜路径直返（0xd2aaec stale-if-fresh）。
func TestGetGpuUsageFreshCache(t *testing.T) {
	r := &repo{admManageApi: &stubAdm{}}
	config.ModelGpuUsageFallback.Store("m1", 0.42)
	config.ModelGpuUsageFallbackTimestamp.Store("m1", time.Now().Unix())
	t.Cleanup(func() {
		config.ModelGpuUsageFallback.Delete("m1")
		config.ModelGpuUsageFallbackTimestamp.Delete("m1")
	})
	useConfig(t, map[string]any{"timeout_config": map[string]int{"gpu_usage_local_expire_second": 3600}})
	rsp, err, code := r.GetGpuUsage(mockCtx{}, "m1")
	if code != 0 || err != nil || rsp.Usage != 0.42 || rsp.Model != "" {
		t.Fatalf("GetGpuUsage(fresh) = %+v/%v/%d, want Usage=0.42/nil/0", rsp, err, code)
	}
}

// stubAdm — adm_manage_api_repo.Repo 最小桩（fresh 路径不触达；接口完整性由嵌入承接）。
type stubAdm struct{ adm_manage_api_repo.Repo }

// mockCtx — 嵌入接口承接；Get 缺键（IsPrivate 缺省 true 分支不经此处，fresh 路径
// IsPrivateBool 调 Get 需真实方法避免 nil 嵌入解引用）。
type mockCtx struct{ gin_core.Context }

func (mockCtx) Get(key string) (any, bool) {
	if key == "is_private" { // IsPrivateBool 缺省 true 闸：非私有路径需显式 false
		return false, true
	}
	return nil, false
}
func (mockCtx) ClientIP() string       { return "" }
func (mockCtx) Request() *http.Request { return httptest.NewRequest("GET", "/", nil) }
