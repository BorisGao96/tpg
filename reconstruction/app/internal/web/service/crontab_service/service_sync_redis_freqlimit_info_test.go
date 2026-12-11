// Behavior tests for crontab_service (P07-B42 batch, 2/2 business functions).
// 语义依据（五件套）：analysis/function_reports/FUNC-0xea2da0, FUNC-0xea2ce0/analysis.md。
//
// 断言语义（E2/E5 asm 证据）：
//   - checkLicense CA 缺失 fail-closed（0xea2e79 JNZ 0xea36f3 → false）。
//   - 判定语义 Code==0 且 Timestamp 回显逐字相等（0xea3471/0xea3483/0xea3498）：
//     code!=0 / 回显不一致 / 非 JSON 各出口 false。
//   - LicenseApi 空（配置无 license_api，err→空串 @0xea2e3e）→ 请求失败 false。
//   - SyncRedisLicenseInfo：死循环 + time.Sleep(10s) 无出口（0xea2cf7 JMP 回头），
//     不可离线终止性测试——Set 组合语义经 checkLicense 全路径覆盖 + cache.Repo
//     Set 契约（cache 包测试面）间接覆盖，如实披露。
//
// 路径说明：checkLicense 硬编码容器内路径 /go/src/certs/ca.crt（0x1103584 E5 直读）。
// 测试在该路径可创建时（特权环境）写临时 CA 并经 httptest 明文端点走全链路
// （InsecureSkipVerify=true @0xea3381 → 链校验被跳过，明文 HTTP 与 TLS 端点行为一致）；
// 不可创建时只覆盖 fail-closed 路。结束时清理自建文件，不触碰既有文件。
//
// §12 注记：本文件不含凭据/内网地址（端点为 httptest 回环）。
package crontab_service

import (
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"testing"

	"app/configs"
)

const caPath = "/go/src/certs/ca.crt"

func useConfig(t *testing.T, licenseAPI string) {
	t.Helper()
	b, err := json.Marshal(map[string]any{"license_api": licenseAPI})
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

// ensureCA — 特权环境下创建临时 CA 文件供全链路测试；不可创建则跳过。
// 已存在则跳过自建（不触碰部署面文件）。
func ensureCA(t *testing.T) {
	t.Helper()
	if _, err := os.Stat(caPath); err == nil {
		t.Skipf("%s already exists (deployed environment); full-path variant skipped", caPath)
	}
	if err := os.MkdirAll(filepath.Dir(caPath), 0o755); err != nil {
		t.Skipf("cannot create %s: %v; only fail-closed variant runs", filepath.Dir(caPath), err)
	}
	if err := os.WriteFile(caPath, []byte("test-ca"), 0o644); err != nil {
		t.Skipf("cannot write %s: %v; only fail-closed variant runs", caPath, err)
	}
	t.Cleanup(func() { _ = os.Remove(caPath) })
}

// newLicenseSrv — 回环许可端点，校验请求形态并返回给定响应体。
func newLicenseSrv(t *testing.T, body string) *httptest.Server {
	t.Helper()
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if got := r.URL.Query().Get("timestamp"); got == "" {
			t.Errorf("request missing timestamp param (0xea2ff7)")
		}
		if got := r.URL.Query().Get("server_name"); got != "gateway" {
			t.Errorf(`server_name param = %q, want "gateway" (0x10f3cf1)`, got)
		}
		_, _ = w.Write([]byte(body))
	}))
	t.Cleanup(srv.Close)
	return srv
}

// TestCheckLicense_MissingCAFailClosed — CA 读取失败 → false（0xea2e79 fail-closed）。
func TestCheckLicense_MissingCAFailClosed(t *testing.T) {
	if _, err := os.Stat(caPath); err == nil {
		t.Skipf("%s exists; fail-closed variant not observable", caPath)
	}
	useConfig(t, "http://127.0.0.1:1/license")
	s := New(nil)
	if s.checkLicense() {
		t.Fatal("checkLicense with missing CA = true, want false (fail-closed)")
	}
}

// TestCheckLicense_Verdict — 判定语义五路（httptest 回环端点）。
func TestCheckLicense_Verdict(t *testing.T) {
	ensureCA(t)
	s := New(nil)

	// code==0 且回显一致 → true。
	srv := newLicenseSrv(t, `{"code":0,"timestamp":"1700000000","msg":"x"}`)
	useConfig(t, srv.URL)
	if !s.checkLicense() {
		t.Fatal("checkLicense(code=0, timestamp echo) = false, want true")
	}

	// code!=0 → false。
	srv = newLicenseSrv(t, `{"code":7,"timestamp":"1700000000","msg":"x"}`)
	useConfig(t, srv.URL)
	if s.checkLicense() {
		t.Fatal("checkLicense(code=7) = true, want false (0xea3471)")
	}

	// 回显 timestamp 不一致（防重放）→ false。
	srv = newLicenseSrv(t, `{"code":0,"timestamp":"1699999999","msg":"x"}`)
	useConfig(t, srv.URL)
	if s.checkLicense() {
		t.Fatal("checkLicense(timestamp mismatch) = true, want false (0xea3483/0xea3498)")
	}

	// 非 JSON 响应 → false（0xea3457 Unmarshal 失败出口）。
	srv = newLicenseSrv(t, "not-json")
	useConfig(t, srv.URL)
	if s.checkLicense() {
		t.Fatal("checkLicense(non-json) = true, want false")
	}

	// LicenseApi 空（配置无 license_api，err→空串 @0xea2e3e）→ 请求失败 false。
	useConfig(t, "")
	if s.checkLicense() {
		t.Fatal("checkLicense(empty api) = true, want false")
	}
}
