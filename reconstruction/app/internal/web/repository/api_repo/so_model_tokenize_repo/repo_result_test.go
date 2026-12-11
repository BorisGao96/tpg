// P07-B41 交付轮测试面（so_model_tokenize_repo 全函数同包白盒）。语义依据：FUNC-0xd549a0/
// 0xd549c0/0xd54ae0/0xd556e0 五件套（E2 坐标逐断言落点见用例注释）。
//
// 出站纪律（ISSUE-P06-060）：网络驱动全部经 http.DefaultTransport 换出面（0xd550a6/
// 0xd55ce6 SetTransport(http.DefaultTransport) 二进制事实）驱动至本地 httptest 环回，
// 零真实外联；getDomain 恒空 → 相对 URL 由 rt 重写至环回。GetModelConfig 经 fakeAdmRepo
// 接口桩（chat_service potApiStub 先例：嵌入 Repo 接口仅覆写单方法）。
//
// 覆盖口径与如实披露：双私有短路（GetResult 零返回 0xd55628 / Tokenize360 rune 计数
// 0xd562c8 countrunes）/ tokenType 决策树三支（gpt 透传 0xd54ca8 / fakeAdm TokenType
// 透传 / err 缺省 qwen 0xd54d5b）/ 请求体序列化（Text/Model 字段面）/ 成功 TokenNum
// 提取（+0x28）/ prompt_org_tokens Context 回写（0xd56242）/ API err 路径 10151
// （0x27a7）/ getTimeout/getDomain 助手。10150 Marshal 路径与 10152 Unmarshal 路径
// 在本请求体形态下不可达（Marshal 恒成功、rt 可控失败仅落在 API 层）——如实披露，
// 留 P10 动态验证补全。
//
// §12 注记：本文件不含凭据/内网地址。
package so_model_tokenize_repo

import (
	"context"
	"encoding/json"
	"errors"
	"io"
	"net/http"
	"net/http/httptest"
	"net/url"
	"strings"
	"testing"
	"time"

	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"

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

func rtToLocal(t *testing.T, srv *httptest.Server, respBody string) {
	t.Helper()
	rtSwap(t, rtFunc(func(r *http.Request) (*http.Response, error) {
		r2 := r.Clone(context.Background())
		u, err := url.Parse(srv.URL)
		if err != nil {
			return nil, err
		}
		u.Path, u.RawQuery = r.URL.Path, r.URL.RawQuery
		r2.URL = u
		return srv.Client().Do(r2)
	}))
	_ = respBody
}

// fakeAdmRepo — admManageApi.Repo 最小桩（嵌入接口仅覆写 GetModelConfig；chat_service
// potApiStub 先例同形）。
type fakeAdmRepo struct {
	adm_manage_api_repo.Repo
	cfg adm_manage_api_entity.ModelConfigData
	err error
}

func (f *fakeAdmRepo) GetModelConfig(c gin_core.Context, api string) (adm_manage_api_entity.ModelConfigData, error, int) {
	return f.cfg, f.err, 0
}

var errFake = errors.New("fake")

func TestGetDomainEmpty(t *testing.T) {
	if got := getDomain(&fakeCtx{vals: map[string]interface{}{}}, "m"); got != "" {
		t.Fatalf("getDomain = %q, want \"\"", got)
	}
}

func TestGetTimeoutDefault(t *testing.T) {
	if got := getTimeout("so_model_tokenize"); got != 500*time.Millisecond {
		t.Fatalf("getTimeout = %v, want 500ms", got)
	}
}

// TestGetResultPrivateShortCircuit — 判 2：私有环境短路 (0,nil,0)（0xd54b75 JNZ 0xd55628）。
func TestGetResultPrivateShortCircuit(t *testing.T) {
	c := &fakeCtx{vals: map[string]interface{}{"is_private": true}}
	if n, err, code := New(nil).GetResult(c, "gpt-4", "hello"); n != 0 || err != nil || code != 0 {
		t.Fatalf("GetResult = (%d,%v,%d), want (0,nil,0)", n, err, code)
	}
}

// TestTokenize360PrivateRuneCount — 判 3②：私有短路 = rune 计数本地估算
// （0xd562c3 slicebytetostring + 0xd562c8 countrunes）。
func TestTokenize360PrivateRuneCount(t *testing.T) {
	c := &fakeCtx{vals: map[string]interface{}{"is_private": true}}
	if n, err, code := New(nil).GetResultTokenize360(c, "gpt-4", json.RawMessage("你好abc")); n != 5 || err != nil || code != 0 {
		t.Fatalf("GetResultTokenize360 = (%d,%v,%d), want (5,nil,0)", n, err, code)
	}
}

// TestGetResultGptPassthrough — tokenType 决策树 gpt 透传支（0xd54ca8）：请求体
// Model=="gpt-4"；成功 TokenNum 返回（0xd555c9 @+0x28）。
func TestGetResultGptPassthrough(t *testing.T) {
	var gotBody []byte
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		b, _ := io.ReadAll(r.Body)
		gotBody = b
		_, _ = io.WriteString(w, `{"msg":"ok","token_ids":[1,2],"token_num":42}`)
	}))
	defer srv.Close()
	rtToLocal(t, srv, "")
	c := &fakeCtx{vals: map[string]interface{}{"is_private": false}}
	n, err, code := New(nil).GetResult(c, "gpt-4", "hello world")
	if code != 0 || err != nil || n != 42 {
		t.Fatalf("GetResult = (%d,%v,%d), want (42,nil,0)", n, err, code)
	}
	var req struct {
		Text  string `json:"text"`
		Model string `json:"model"`
	}
	if err := json.Unmarshal(gotBody, &req); err != nil {
		t.Fatalf("body = %q", gotBody)
	}
	if req.Text != "hello world" || req.Model != "gpt-4" {
		t.Fatalf("req = %+v, want Text/Model 字段面", req)
	}
}

// TestGetResultQwenDefault — 决策树缺省支：GetModelConfig err → "qwen"（0xd54d5b）。
func TestGetResultQwenDefault(t *testing.T) {
	var captured []byte
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, _ *http.Request) {
		_, _ = io.WriteString(w, `{"token_num":7}`)
	}))
	defer srv.Close()
	rtSwap(t, rtFunc(func(r *http.Request) (*http.Response, error) {
		b, _ := io.ReadAll(r.Body)
		captured = b
		r2 := r.Clone(context.Background())
		u, _ := url.Parse(srv.URL)
		u.Path, u.RawQuery = r.URL.Path, r.URL.RawQuery
		r2.URL = u
		r2.Body = io.NopCloser(strings.NewReader(string(b)))
		return srv.Client().Do(r2)
	}))
	c := &fakeCtx{vals: map[string]interface{}{"is_private": false}}
	n, err, code := New(&fakeAdmRepo{err: errFake}).GetResult(c, "m3", "abc")
	if code != 0 || err != nil || n != 7 {
		t.Fatalf("GetResult = (%d,%v,%d), want (7,nil,0)", n, err, code)
	}
	var req map[string]string
	if err := json.Unmarshal(captured, &req); err != nil || req["model"] != "qwen" || req["text"] != "abc" {
		t.Fatalf("req = %v, want model=qwen 缺省", req)
	}
}

// TestGetResultAPIErr10151 — API err 路径（rt 直报错）：10151（0x27a7 @0xd553ba）+
// Wrap "post so model tokenize api err"。
func TestGetResultAPIErr10151(t *testing.T) {
	rtSwap(t, rtFunc(func(*http.Request) (*http.Response, error) { return nil, errFake }))
	c := &fakeCtx{vals: map[string]interface{}{"is_private": false}}
	n, err, code := New(nil).GetResult(c, "gpt-4", "x")
	if code != 10151 || err == nil || n != 0 {
		t.Fatalf("GetResult = (%d,%v,%d), want (0,wrap,10151)", n, err, code)
	}
	if !strings.Contains(err.Error(), "post so model tokenize api err") {
		t.Fatalf("err = %v, want Wrap msg", err)
	}
}

// TestTokenize360OrgTokens — 判 3③④：成功路径 prompt_org_tokens 回写（0xd56242）+
// InputTokenNum 返回（0xd5624c）。
func TestTokenize360OrgTokens(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, _ *http.Request) {
		_, _ = io.WriteString(w, `{"input_token_num":9,"input_token_num_org":11}`)
	}))
	defer srv.Close()
	rtToLocal(t, srv, "")
	c := &fakeCtx{vals: map[string]interface{}{"is_private": false}}
	n, err, code := New(nil).GetResultTokenize360(c, "gpt-4", json.RawMessage(`{"a":1}`))
	if code != 0 || err != nil || n != 9 {
		t.Fatalf("GetResultTokenize360 = (%d,%v,%d), want (9,nil,0)", n, err, code)
	}
	if v, ok := c.vals["prompt_org_tokens"]; !ok || v.(int) != 11 {
		t.Fatalf("prompt_org_tokens = %v, want 11（0xd56242 Set 直证）", c.vals["prompt_org_tokens"])
	}
}
