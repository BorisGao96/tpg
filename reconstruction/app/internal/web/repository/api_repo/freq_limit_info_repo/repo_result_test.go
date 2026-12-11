// Behavior tests for freq_limit_info_repo (P07-B41 batch, 4/4 functions).
// 语义依据（五件套）：analysis/function_reports/FUNC-0xd287a0, FUNC-0xd288c0,
// FUNC-0xd289a0, FUNC-0xd296a0/analysis.md。
//
// 断言语义（E5 asm 证据）：
//   - getTimeout：缺省 500ms 三路（0xd2883e/0xd28872）。
//   - getDomain：AdminApi 命中返回字段值；err/空串缺省回环域 http://127.0.0.1:8448
//     （0x11050d1/21B，内部配置信息非凭据，报告原样口径）。
//   - GetFreqInfo/GetRandomRejectLibrary 缓存命中路径：cache.Get 命中 + Unmarshal 成功 →
//     (*response, nil, 0) 直返（无 cancel——头注判 3 行为观察，本测试以注入缓存正向覆盖）。
//   - 缓存未命中的 HTTP 链路目标为 getDomain 回环/内网服务，离线测试面不触达（如实披露）；
//     回环 127.0.0.1:8448 无监听时连接拒绝为确定性失败，Bytes 错误路径以 10187/10189
//   - fundamental 文案断言（真生产 HTTP 客户端链路真跑）。
//
// fakeCache — cache.Repo 全方法桩（仅 Get/Set 有载荷，其余零值），注入 r.cache（asm itab
// +0x48/+0x78 槽接口调用的等价形态）。
//
// §12 注记：本文件不含凭据/内网地址。
package freq_limit_info_repo

import (
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"

	"app/configs"
	"github.com/go-redis/redis/v8"

	"app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity"

	"app/internal/pkg/cache"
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
	useConfig(t, map[string]any{"timeout_config": map[string]int{"freq_limit_info": 321}})
	if got := getTimeout("freq_limit_info"); got != 321*time.Millisecond {
		t.Fatalf("getTimeout(hit) = %v, want 321ms", got)
	}
	if got := getTimeout("nope"); got != 500*time.Millisecond {
		t.Fatalf("getTimeout(miss) = %v, want 500ms（0x1f4）", got)
	}
	old := configs.GetConfig().ConfigExt.CnfFile
	configs.GetConfig().ConfigExt.CnfFile = filepath.Join(t.TempDir(), "missing.json")
	if got := getTimeout("freq_limit_info"); got != 500*time.Millisecond {
		t.Fatalf("getTimeout(err) = %v, want 500ms", got)
	}
	configs.GetConfig().ConfigExt.CnfFile = old
}

// TestGetDomain — AdminApi 命中 / 缺省回环域。
func TestGetDomain(t *testing.T) {
	r := &repo{}
	useConfig(t, map[string]any{"admin_api": "http://admin-gateway:9000"})
	if got := r.getDomain(nil, "freq_limit_info"); got != "http://admin-gateway:9000" {
		t.Fatalf("getDomain(hit) = %q", got)
	}
	useConfig(t, map[string]any{})
	if got := r.getDomain(nil, "freq_limit_info"); got != "http://127.0.0.1:8448" {
		t.Fatalf("getDomain(default) = %q, want 回环缺省（0x11050d1/21B）", got)
	}
}

// fakeCache — cache.Repo 全方法桩。
type fakeCache struct{ store map[string]string }

func (f *fakeCache) Client() *redis.Client                               { return nil }
func (f *fakeCache) Close() error                                        { return nil }
func (f *fakeCache) Del(key string, o ...cache.Option) bool              { delete(f.store, key); return true }
func (f *fakeCache) Exists(keys ...string) bool                          { return false }
func (f *fakeCache) Expire(key string, ttl time.Duration) bool           { return true }
func (f *fakeCache) ExpireAt(key string, ttl time.Time) bool             { return true }
func (f *fakeCache) Get(key string) (string, error)                      { return f.store[key], nil }
func (f *fakeCache) HGet(key, field string) string                       { return "" }
func (f *fakeCache) HGetAll(key string) map[string]string                { return nil }
func (f *fakeCache) HSet(key string, v ...any) int64                     { return 0 }
func (f *fakeCache) Incr(key string, o ...cache.Option) int64            { return 0 }
func (f *fakeCache) IncrBy(key string, v int64, o ...cache.Option) int64 { return 0 }
func (f *fakeCache) Set(key, value string, ttl time.Duration) error {
	if f.store == nil {
		f.store = map[string]string{}
	}
	f.store[key] = value
	return nil
}
func (f *fakeCache) SetNX(key, value string, ttl time.Duration) (bool, error)        { return true, nil }
func (f *fakeCache) TTL(key string) (time.Duration, error)                           { return 0, nil }
func (f *fakeCache) ZAdd(key string, m []*redis.Z) error                             { return nil }
func (f *fakeCache) ZCard(key string) (int64, error)                                 { return 0, nil }
func (f *fakeCache) ZIncrBy(key string, inc float64, member string) (float64, error) { return 0, nil }
func (f *fakeCache) ZRangeWithScores(key string, start, stop int64) ([]redis.Z, error) {
	return nil, nil
}
func (f *fakeCache) ZRem(key string, m ...any) error                     { return nil }
func (f *fakeCache) ZRemRangeByRank(key string, start, stop int64) error { return nil }
func (f *fakeCache) ZScore(key, member string) (float64, error)          { return 0, nil }

// TestGetFreqInfoCacheHit — 缓存命中 + Unmarshal 成功 → (*rsp, nil, 0)（0xd295a2 块，
// 无 cancel 行为观察）。
func TestGetFreqInfoCacheHit(t *testing.T) {
	r := &repo{}
	param := freq_limit_info_entity.GetFreqInfoParam{Model: "m1"}
	pj, _ := json.Marshal(param)
	r.cache = &fakeCache{store: map[string]string{
		// 键=生产拼接串 "freq_limit_info_"+string(paramJson)（0xd28a6e）
		"freq_limit_info_" + string(pj): `{"statusCode":0,"messages":[],"data":{"id":"f1","rpm":10,"tpm":1000}}`,
	}}
	rsp, err, code := r.GetFreqInfo(mockCtx{}, param)
	if code != 0 || err != nil || rsp.StatusCode != 0 || rsp.Data == nil || rsp.Data.RPM != 10 {
		t.Fatalf("GetFreqInfo cache hit = %v/%v/%+v, want 0/nil/RPM=10", err, code, rsp.Data)
	}
}

// TestGetRandomRejectLibraryCacheHit — 同构命中路径。
func TestGetRandomRejectLibraryCacheHit(t *testing.T) {
	r := &repo{}
	param := freq_limit_info_entity.GetRandomRejectLibraryParam{App: "a"}
	pj, _ := json.Marshal(param)
	r.cache = &fakeCache{store: map[string]string{
		"random_reject_library_" + string(pj): `{"statusCode":0,"messages":[],"data":"reject-item"}`,
	}}
	rsp, err, code := r.GetRandomRejectLibrary(mockCtx{}, param)
	if code != 0 || err != nil || rsp.StatusCode != 0 || rsp.Data != "reject-item" {
		t.Fatalf("GetRandomRejectLibrary cache hit = %v/%v/%+v, want 0/nil/reject-item", err, code, rsp)
	}
}

// TestGetFreqInfoBytesError — 回环无监听 → Bytes 确定性失败 → fundamental "unmarshal freq
// limit info response err" + 10187（真生产 HTTP 链路）。
func TestGetFreqInfoBytesError(t *testing.T) {
	r := &repo{}
	r.cache = &fakeCache{}
	useConfig(t, map[string]any{"admin_api": "http://127.0.0.1:1"})
	_, err, code := r.GetFreqInfo(mockCtx{}, freq_limit_info_entity.GetFreqInfoParam{Model: "m"})
	if code != 10187 || err == nil || !strings.Contains(err.Error(), "unmarshal freq limit info response err") {
		t.Fatalf("GetFreqInfo bytes err = %v/%d, want fundamental+10187", err, code)
	}
	_, err, code = r.GetRandomRejectLibrary(mockCtx{}, freq_limit_info_entity.GetRandomRejectLibraryParam{})
	if code != 10189 || err == nil || !strings.Contains(err.Error(), "unmarshal random reject library response err") {
		t.Fatalf("GetRandomRejectLibrary bytes err = %v/%d, want fundamental+10189", err, code)
	}
}

// mockCtx — 嵌入接口仅覆写 Get（b22 先例）。
type mockCtx struct{ gin_core.Context }

func (m mockCtx) Get(key string) (any, bool) { return nil, false }

// ClientIP/Request 覆写嵌入 nil 接口：GetFreqInfo 成功路径 log.NewLogger(c) 触达两方法
// （log.go:78 realIp 链）。
func (mockCtx) ClientIP() string       { return "" }
func (mockCtx) Request() *http.Request { return httptest.NewRequest("GET", "/", nil) }
