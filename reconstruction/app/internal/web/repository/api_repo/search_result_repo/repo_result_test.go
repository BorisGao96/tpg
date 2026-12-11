// Behavior tests for search_result_repo (P07-B41 batch, 5/5 functions).
// 语义依据（五件套）：analysis/function_reports/FUNC-0xd44540, FUNC-0xd44660,
// FUNC-0xd44680, FUNC-0xd448c0, FUNC-0xd456c0/analysis.md。
//
// 断言语义（E5 asm 证据）：
//   - getTimeout：缺省 500ms 三路；getDomain 恒空串。
//   - generateAuthorizationHeader：签名算法独立复算对拍（测试内以 crypto/hmac+sha256+
//     base64 重建期望串——非转抄被测实现），模板形态 headers="request-line date" 断言。
//   - trimHtml：与 datasets 包同构 5 正则管道正向断言。
//   - GetResult HTTP 链路目标为外网 aisearcher 服务（domain 恒空 → 相对 URL → 确定性
//     unsupported protocol scheme 失败）→ Bytes 错误路径 10121 + Wrap 文案真跑断言；
//     Onebox 判定/30 条上限需 HTTP 成功响应，不在离线测试面（如实披露）。
//
// §12 注记：本文件不含凭据/内网地址；ak/sk 仅断言占位串保形（20B/40B）。
package search_result_repo

import (
	"crypto/hmac"
	"crypto/sha256"
	"encoding/base64"
	"encoding/json"
	"fmt"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"

	"app/configs"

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
	useConfig(t, map[string]any{"timeout_config": map[string]int{"search_result": 64}})
	if got := getTimeout("search_result"); got != 64*time.Millisecond {
		t.Fatalf("getTimeout(hit) = %v, want 64ms", got)
	}
	if got := getTimeout("nope"); got != 500*time.Millisecond {
		t.Fatalf("getTimeout(miss) = %v, want 500ms", got)
	}
	old := configs.GetConfig().ConfigExt.CnfFile
	configs.GetConfig().ConfigExt.CnfFile = filepath.Join(t.TempDir(), "missing.json")
	if got := getTimeout("search_result"); got != 500*time.Millisecond {
		t.Fatalf("getTimeout(err) = %v, want 500ms", got)
	}
	configs.GetConfig().ConfigExt.CnfFile = old
}

// TestGetDomainEmpty — 恒空串存根（FUNC-0xd44660）。
func TestGetDomainEmpty(t *testing.T) {
	if got := getDomain(); got != "" {
		t.Fatalf("getDomain() = %q, want empty", got)
	}
}

// TestGenerateAuthorizationHeader — 独立复算对拍 + 模板形态 + 占位保形。
func TestGenerateAuthorizationHeader(t *testing.T) {
	requestLine := fmt.Sprintf("GET %s HTTP/1.1\ndate: %s", "/apis/qss/l1eng/aisearcher", "Mon, 02 Jan 2006 15:04:05 GMT")
	mac := hmac.New(sha256.New, []byte("sk-test"))
	mac.Write([]byte(requestLine))
	want := fmt.Sprintf(`hmac username="%s", algorithm="hmac-sha256", headers="request-line date", signature="%s"`,
		"ak-test", base64.StdEncoding.EncodeToString(mac.Sum(nil)))
	got := generateAuthorizationHeader("ak-test", "sk-test", "Mon, 02 Jan 2006 15:04:05 GMT", "/apis/qss/l1eng/aisearcher")
	if got != want {
		t.Fatalf("auth header = %q, want %q", got, want)
	}
	if len(searchAccessKey) != 20 || len(searchSecretKey) != 40 {
		t.Fatalf("占位保形 ak=%d sk=%d, want 20/40（§12）", len(searchAccessKey), len(searchSecretKey))
	}
}

// TestTrimHtmlPipeline — 5 正则管道（与 datasets 同构独立登记）。
func TestTrimHtmlPipeline(t *testing.T) {
	got := trimHtml(" <Style>s</Style> <b>Tag</b> A\n\n B ")
	if got != "Tag A B" {
		t.Fatalf("trimHtml = %q, want %q（标签标记小写+删块+标签→空格+折叠）", got, "Tag A B")
	}
}

// TestGetResultRelPathError — 相对 URL 确定性失败 → (非 nil 空, wrapped, 10121)。
func TestGetResultRelPathError(t *testing.T) {
	r := &repo{}
	req := httptest.NewRequest("GET", "/", nil)
	c := mockCtx{req: req}
	rst, err, code := r.GetResult(c, "kW", nil)
	if code != 10121 || err == nil || !strings.Contains(err.Error(), "get search result api err") {
		t.Fatalf("GetResult rel-path = %v/%d, want wrapped+10121", err, code)
	}
	if rst == nil || len(rst) != 0 {
		t.Fatalf("GetResult rel-path rst = %v, want 非 nil 空切片（&zerobase 形态）", rst)
	}
}

// mockCtx — Request() 返回注入请求（X-Forwarded-For 提取链），其余嵌入承接。
type mockCtx struct {
	gin_core.Context
	req *http.Request
}

func (m mockCtx) Request() *http.Request { return m.req }

func (m mockCtx) Get(key string) (any, bool) { // request_id 缺键（sid 分支不进）
	return nil, false
}

func (mockCtx) ClientIP() string { return "" } // log.NewLogger realIp 链（log.go:80）
