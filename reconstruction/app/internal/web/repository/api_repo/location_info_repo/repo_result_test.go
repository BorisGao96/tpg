// P07-B41 交付轮测试面（location_info_repo 全函数同包白盒）。语义依据：FUNC-0xe438c0/
// 0xe438e0/0xe43a00 五件套（E2 坐标逐断言落点见用例注释）。
//
// 出站纪律（ISSUE-P06-060）：全部经 http.DefaultTransport 替换面（0xe43b48 SetTransport
// 显式注入 http.DefaultTransport 的二进制事实）驱动至本地 httptest 环回，零真实外联；
// 生产代码路径零改动。DefaultTransport 换出为测试期临时替换，defer 恢复原值。
//
// 覆盖口径与如实披露：getDomain 恒空 / getTimeout 缺省 500ms（测试环境 GetCnf 必败——
// ConfigExt.CnfFile 为空，os.ReadFile("") 错误路径即 asm err 分支 0xe43979）/
// GetResult 成功路径（省+市拼接 0xe4406e 语义）+ 请求 URL/QueryEscape 断言 + 错误路径
// 10121（无 host URL 在 beego 下必败——与二进制同口径，FUNC-0xe43a00 报告未决 1）。
// Unmarshal 错误路径 10122 经 rt 返回非法 JSON 驱动。
//
// §12 注记：本文件不含凭据/内网地址。
package location_info_repo

import (
	"context"
	"io"
	"net/http"
	"net/http/httptest"
	"net/url"
	"strings"
	"testing"
	"time"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

type fakeCtx struct {
	vals map[string]interface{}
}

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

func newFakeCtx() *fakeCtx { return &fakeCtx{vals: map[string]interface{}{}} }

// rtSwap — DefaultTransport 换出/恢复（location/llm/so_model_tokenize 三包 SetTransport
// (http.DefaultTransport) 注入面即拦截面）。
func rtSwap(t *testing.T, rt http.RoundTripper) {
	t.Helper()
	old := http.DefaultTransport
	http.DefaultTransport = rt
	t.Cleanup(func() { http.DefaultTransport = old })
}

type rtFunc func(*http.Request) (*http.Response, error)

func (f rtFunc) RoundTrip(r *http.Request) (*http.Response, error) { return f(r) }

func jsonResp(body string) *http.Response {
	return &http.Response{StatusCode: 200, Body: io.NopCloser(strings.NewReader(body)), Header: make(http.Header)}
}

// TestGetDomainEmpty — FUNC-0xe438c0 3 指令全量语义：恒返回零值 string（0xe438c0/c2 双 XOR）。
func TestGetDomainEmpty(t *testing.T) {
	if got := getDomain(); got != "" {
		t.Fatalf("getDomain = %q, want \"\"", got)
	}
}

// TestGetTimeoutDefault — FUNC-0xe438e0：测试环境 GetCnf 必败（CnfFile 空）→ err 分支
// 0xe4397e MOV ESI,0x1f4 → 500ms。
func TestGetTimeoutDefault(t *testing.T) {
	if got := getTimeout("location_info"); got != 500*time.Millisecond {
		t.Fatalf("getTimeout = %v, want 500ms", got)
	}
}

// TestGetResultSuccess — FUNC-0xe43a00 成功路径：URL 组装（"/ipquery/?source=default" 24B
// @0x110902c + "&ip=" + QueryEscape）→ Data.Province+Data.City concatstring2 拼接返回
// （0xe4406e）、错误码 0。
func TestGetResultSuccess(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if r.URL.Path != "/ipquery/" || r.URL.RawQuery == "" {
			t.Errorf("request path = %q query = %q", r.URL.Path, r.URL.RawQuery)
		}
		if ip := r.URL.Query().Get("ip"); ip != "1.2.3.4" {
			t.Errorf("ip query = %q, want 1.2.3.4", ip)
		}
		if r.Method != "GET" {
			t.Errorf("method = %q, want GET", r.Method)
		}
		_, _ = io.WriteString(w, `{"errno":0,"data":{"province":"北京","city":"海淀区"}}`)
	}))
	defer srv.Close()
	rtSwap(t, rtFunc(func(r *http.Request) (*http.Response, error) {
		r2 := r.Clone(context.Background())
		r2.URL = mustParse(srv.URL + r.URL.RequestURI())
		return srv.Client().Do(r2)
	}))
	got, err, code := New(nil).GetResult(newFakeCtx(), "1.2.3.4")
	if code != 0 || err != nil {
		t.Fatalf("GetResult = (%v,%v,%d), want (str,nil,0)", err, code, code)
	}
	if got != "北京海淀区" {
		t.Fatalf("GetResult = %q, want 省+市拼接 %q", got, "北京海淀区")
	}
}

func mustParse(raw string) *url.URL {
	u, err := url.Parse(raw)
	if err != nil {
		panic(err)
	}
	return u
}

// TestGetResultUnmarshalErr — Unmarshal 错误路径：非法 JSON → 10122（0x278a @0xe4400a）。
func TestGetResultUnmarshalErr(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, _ *http.Request) {
		_, _ = io.WriteString(w, "not-json")
	}))
	defer srv.Close()
	rtSwap(t, rtFunc(func(r *http.Request) (*http.Response, error) {
		r2 := r.Clone(context.Background())
		r2.URL = mustParse(srv.URL + r.URL.RequestURI())
		return srv.Client().Do(r2)
	}))
	got, err, code := New(nil).GetResult(newFakeCtx(), "1.2.3.4")
	if code != 10122 || err == nil || got != "" {
		t.Fatalf("GetResult = (%q,%v,%d), want (\"\",wrap err,10122)", got, err, code)
	}
	if !strings.Contains(err.Error(), "unmarshal location result response err") {
		t.Fatalf("err = %v, want Wrap msg", err)
	}
}

// TestGetResultNoHostURLAPIErr — 错误路径 10121（0x2789 @0xe43e36）：getDomain 恒空且本包
// 无 fallback → 无 host URL 在 beego 下必败（报告未决 1 二进制同口径）。
func TestGetResultNoHostURLAPIErr(t *testing.T) {
	got, err, code := New(nil).GetResult(newFakeCtx(), "1.2.3.4")
	if code != 10121 || err == nil || got != "" {
		t.Fatalf("GetResult = (%q,%v,%d), want (\"\",wrap err,10121)", got, err, code)
	}
	if !strings.Contains(err.Error(), "get location result api err") {
		t.Fatalf("err = %v, want Wrap msg", err)
	}
}
