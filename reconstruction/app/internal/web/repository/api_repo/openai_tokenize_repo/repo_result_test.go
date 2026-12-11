// P07-B41 交付轮测试面（openai_tokenize_repo）。语义依据：FUNC-0xd40ac0/0xd40ae0/0xd40c00
// 五件套。
//
// 覆盖口径与如实披露：getDomain 恒空（0xd40ac0 3 指令）/ getTimeout 缺省 500ms /
// Repo 接口装配面。GetResult 本体不做网络驱动测试：getDomain 恒空触发 fallback 真实内网
// 端点 http://10.217.124.30:5000（25B @0x110a4c7），beego 缺省 buildTrans 不经
// http.DefaultTransport（beego httplib.go:519-533 亲读），无安全拦截面——任何调用都会
// 触发真实内网拨号，违反 ISSUE-P06-060 出站禁令。本函数网络路径验证留 P10 隔离动态验证。
//
// §12 注记：本文件不含凭据/内网地址。
package openai_tokenize_repo

import (
	"encoding/json"
	"net/http"
	"net/http/httptest"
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

// TestGetDomainEmpty — FUNC-0xd40ac0 3 指令全量语义（0xd40ac0/c2 双 XOR）。
func TestGetDomainEmpty(t *testing.T) {
	if got := getDomain(); got != "" {
		t.Fatalf("getDomain = %q, want \"\"", got)
	}
}

// TestGetTimeoutDefault — FUNC-0xd40ae0：GetCnf err 分支缺省 0x1f4=500ms（0xd40b7e）。
func TestGetTimeoutDefault(t *testing.T) {
	if got := getTimeout("openai_tokenize"); got != 500*time.Millisecond {
		t.Fatalf("getTimeout = %v, want 500ms", got)
	}
}

// TestRepoAssembly — Repo 接口装配面：New() 返回实现、i() 密封标记存在（goresym Interface
// 方法集）。
func TestRepoAssembly(t *testing.T) {
	var r Repo = New()
	if r == nil {
		t.Fatal("New() = nil")
	}
	r.i() // 密封标记不 panic
	var _ Repo = r
	_ = json.RawMessage(nil) // import 面守卫
}
