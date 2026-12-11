// P07-B41 交付轮测试面（llm_model_repo 全函数同包白盒）。语义依据：FUNC-0xd2b8a0/0xd2b9c0
// 五件套（E2 坐标逐断言落点见用例注释）。
//
// 出站纪律（ISSUE-P06-060）：GetResult 成功路径经 http.DefaultTransport 换出面（0xd2bce0
// SetTransport(http.DefaultTransport) 二进制事实）驱动至本地 httptest 环回，零真实外联；
// DefaultTransport 测试期临时替换 defer 恢复。
//
// 覆盖口径与如实披露：getTimeout 缺省 500000ms（0x7a120，本包独立缺省）；脱敏常量保形钉扎
// （53B 长度+REDACTED 前缀，§12——真实值 @0x112bfe8 不落盘）；GetResult 成功路径
// （Authorization="Bearer "+token 拼接序 0xd2bbd5 / Content-Type / Body 透传 / RawMessage
// 返回码 0）+ 空 URL 必败路径 10144（0x27a0 @0xd2bf81——asm 空 URL 直证的二进制同口径行为，
// beego unsupported protocol scheme 即原程序形态）。
//
// §12 注记：本文件不含真实凭据/内网地址。
package llm_model_repo

import (
	"context"
	"encoding/json"
	"io"
	"net/http"
	"net/http/httptest"
	"net/url"
	"strings"
	"testing"
	"time"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

type fakeCtx struct{ vals map[string]interface{} }

func (f *fakeCtx) Get(k string) (interface{}, bool) { v, ok := f.vals[k]; return v, ok }
func (f *fakeCtx) Set(k string, v interface{})      { f.vals[k] = v }
func (f *fakeCtx) ClientIP() string                 { return "" }

func (f *fakeCtx) Copy() gin_core.Context { return f }

func (f *fakeCtx) ResponseWriter() http.ResponseWriter { return httptest.NewRecorder() }
func (f *fakeCtx) Request() *http.Request              { return &http.Request{Header: http.Header{}} }
func (f *fakeCtx) Path() string                        { return "" }
func (f *fakeCtx) GetHeader(string) string             { return "" }
func (f *fakeCtx) SetHeader(string, string)            {}
func (f *fakeCtx) Header() http.Header                 { return nil }

type rtFunc func(*http.Request) (*http.Response, error)

func (f rtFunc) RoundTrip(r *http.Request) (*http.Response, error) { return f(r) }

func rtSwap(t *testing.T, rt http.RoundTripper) {
	t.Helper()
	old := http.DefaultTransport
	http.DefaultTransport = rt
	t.Cleanup(func() { http.DefaultTransport = old })
}

func mustURL(raw string) *url.URL {
	u, err := url.Parse(raw)
	if err != nil {
		panic(err)
	}
	return u
}

// TestGetTimeoutDefault500s — FUNC-0xd2b8a0：GetCnf err 分支缺省 0x7a120=500000ms（0xd2b93e）。
func TestGetTimeoutDefault500s(t *testing.T) {
	if got := getTimeout("llm_model_api"); got != 500000*time.Millisecond {
		t.Fatalf("getTimeout = %v, want 500000ms", got)
	}
}

// TestStaticTokenShape — §12 脱敏常量保形钉扎：53B（=0x35 @0x112bfe8 长度直证）+ REDACTED
// 前缀（值不可还原）。
func TestStaticTokenShape(t *testing.T) {
	if len(staticServiceToken) != 53 {
		t.Fatalf("staticServiceToken len = %d, want 53", len(staticServiceToken))
	}
	if !strings.HasPrefix(staticServiceToken, "REDACTED_TOKEN_S12_") {
		t.Fatalf("staticServiceToken = %q, want REDACTED 前缀", staticServiceToken)
	}
}

// TestGetResultSuccessHeaders — 成功路径：Authorization="Bearer "+token（0xd2bbd5 拼接序）/
// Content-Type application/json（0xd2bb20-0xd2bb74）/Body 原样透传（0xd2baf7）/
// 返回 (RawMessage,nil,0)。
func TestGetResultSuccessHeaders(t *testing.T) {
	var gotAuth, gotCT, gotBody string
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		gotAuth = r.Header.Get("Authorization")
		gotCT = r.Header.Get("Content-Type")
		b, _ := io.ReadAll(r.Body)
		gotBody = string(b)
		_, _ = io.WriteString(w, `{"ok":true}`)
	}))
	defer srv.Close()
	rtSwap(t, rtFunc(func(r *http.Request) (*http.Response, error) {
		r2 := r.Clone(context.Background())
		r2.URL = mustURL(srv.URL)
		return srv.Client().Do(r2)
	}))
	got, err, code := New(nil).GetResult(&fakeCtx{vals: map[string]interface{}{}}, json.RawMessage(`{"q":1}`), false)
	if code != 0 || err != nil {
		t.Fatalf("GetResult = (%v,%d), want (nil,0)", err, code)
	}
	if string(got) != `{"ok":true}` {
		t.Fatalf("RawMessage = %q", got)
	}
	if gotAuth != "Bearer "+staticServiceToken {
		t.Fatalf("Authorization = %q, want Bearer+脱敏常量", gotAuth)
	}
	if gotCT != "application/json" {
		t.Fatalf("Content-Type = %q", gotCT)
	}
	if gotBody != `{"q":1}` {
		t.Fatalf("body = %q, want paramJson 透传", gotBody)
	}
}

// TestGetResultEmptyURLFails10144 — 空 URL 必败路径（asm 0xd2baa8 XOR 直证）：DefaultTransport
// 原样（beego 对空 URL 报 unsupported protocol scheme，二进制同口径）→ 10144（0x27a0
// @0xd2bf81）且仍回传原始字节。
func TestGetResultEmptyURLFails10144(t *testing.T) {
	rtSwap(t, http.DefaultTransport)
	got, err, code := New(nil).GetResult(&fakeCtx{vals: map[string]interface{}{}}, json.RawMessage(`{"q":1}`), false)
	if code != 10144 || err == nil {
		t.Fatalf("GetResult = (%v,%d), want (err,10144)", err, code)
	}
	_ = got // Bytes err 时 res 为 nil 字节——RawMessage(res) 空透传（asm 回传 rst 寄存器组事实）
	if !strings.Contains(err.Error(), "llm model api err") {
		t.Fatalf("err = %v, want Wrap msg", err)
	}
}
