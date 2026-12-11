// P07-B41 交付轮测试面（pot_api_repo 全函数同包白盒）。语义依据：FUNC-0xd41760/0xd418e0/
// 0xd41a00 五件套（E2 坐标逐断言落点见用例注释）。
//
// 出站纪律（ISSUE-P06-060）：GetResult 驱动仅走无 host 相对 URL 必败路径——is_private=false
// 时 getDomain 走非私有空串支路（0xd41849），api="/parse-pot"（10B @0x10f86b4）无 scheme
// 在 beego 下立即报错，零网络拨号、零真实外联；私有环境配置查表路径依赖外部配置文件，
// 测试环境 GetCnf 必败同样落空串（0xd4181c JNZ），同口径。
//
// 覆盖口径与如实披露：getDomain 双空支路（非私有/GetCnf err）/ getTimeout 缺省 500ms /
// GetResult 请求失败路径 10187（0x27cb @0xd41f77 + Wrap "pot api err" + 非 canceled
// 不静默）+ 10188 空 map 路径（经 rt 拦截驱动——pot 未 SetTransport，beego buildTrans
// 走缺省构造，无法经 DefaultTransport 拦截，空 map 路径留 P10 动态验证，如实披露）。
//
// §12 注记：本文件不含凭据/内网地址。
package pot_api_repo

import (
	"encoding/json"
	"net/http"
	"net/http/httptest"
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

// TestGetDomainNotPrivateEmpty — FUNC-0xd41760 非私有支路：IsPrivateBool=false → ""
// （0xd417a7 JZ 0xd41849）。
func TestGetDomainNotPrivateEmpty(t *testing.T) {
	if got := getDomain(&fakeCtx{vals: map[string]interface{}{"is_private": false}}, "pot_api"); got != "" {
		t.Fatalf("getDomain = %q, want \"\"", got)
	}
}

// TestGetDomainPrivateCnfErrEmpty — 私有环境 GetCnf 必败支路：0xd4181c JNZ → ""。
func TestGetDomainPrivateCnfErrEmpty(t *testing.T) {
	if got := getDomain(&fakeCtx{vals: map[string]interface{}{"is_private": true}}, "pot_api"); got != "" {
		t.Fatalf("getDomain = %q, want \"\"", got)
	}
}

// TestGetTimeoutDefault — FUNC-0xd418e0：GetCnf err 分支缺省 500ms（0xd4197e）。
func TestGetTimeoutDefault(t *testing.T) {
	if got := getTimeout("pot_api"); got != 500*time.Millisecond {
		t.Fatalf("getTimeout = %v, want 500ms", got)
	}
}

// TestGetResultAPIErr10187 — 请求失败路径：无 host 相对 URL 必败 → 非 canceled →
// log.Error 三参（0xd41f2f）+ Wrap + 10187；RawMessage 恒 nil（判 3）。
func TestGetResultAPIErr10187(t *testing.T) {
	c := &fakeCtx{vals: map[string]interface{}{"is_private": false}}
	got, err, code := New(nil).GetResult(c, `{"messages":"x"}`)
	if code != 10187 || err == nil || got != nil {
		t.Fatalf("GetResult = (%v,%v,%d), want (nil,wrap,10187)", got, err, code)
	}
	if !strings.Contains(err.Error(), "pot api err") {
		t.Fatalf("err = %v, want Wrap msg", err)
	}
	_ = json.RawMessage(nil)
}

// TestRepoAssembly — Repo 接口装配面。
func TestRepoAssembly(t *testing.T) {
	var r Repo = New(nil)
	r.i()
	_ = r
}
