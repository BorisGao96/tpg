// P07-B41 交付轮测试面（push_to_pingce_repo 全函数同包白盒）。语义依据：FUNC-0xd42520/
// 0xd42540/0xd42660 五件套（E2 坐标逐断言落点见用例注释）。
//
// 出站纪律（ISSUE-P06-060）：PushToPingCe 驱动仅走 getDomain 恒空 → 无 host 相对 URL
// （"/v1/openapi-pingce/third-pingce-data-add" 40B @0x1120267）在 beego 下立即报错路径，
// 零网络拨号、零真实外联。PingceOpenapiToken §12 脱敏常量保形钉扎（17B=0x11 @0xd43116）。
//
// 覆盖口径与如实披露：getDomain 恒空（带 c 形参常量函数，0xd42520 3 指令）/ getTimeout
// 缺省 500ms / 请求失败路径返回**零值 response + err 恒 nil + 码恒 0**（0xd43421-2a err
// iface 清零 + [RSP+0x48]=0 逐坐标——本函数最反直觉的返回面，真实行为断言）。上游成功/
// Errno!=0 分支需真实 HTTP 端点（beego 缺省 buildTrans 无拦截面），留 P10 动态验证。
//
// §12 注记：本文件不含真实凭据/内网地址。
package push_to_pingce_repo

import (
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

// TestGetDomainEmpty — FUNC-0xd42520 3 指令全量语义（入参 c 被忽略）。
func TestGetDomainEmpty(t *testing.T) {
	if got := getDomain(&fakeCtx{vals: map[string]interface{}{}}); got != "" {
		t.Fatalf("getDomain = %q, want \"\"", got)
	}
}

// TestGetTimeoutDefault — FUNC-0xd42540：缺省 500ms（0xd425de）。
func TestGetTimeoutDefault(t *testing.T) {
	if got := getTimeout("push_to_pingce"); got != 500*time.Millisecond {
		t.Fatalf("getTimeout = %v, want 500ms", got)
	}
}

// TestPingceTokenShape — §12 脱敏常量保形钉扎：17B（len 0x11 @0xd43116 直证）。
func TestPingceTokenShape(t *testing.T) {
	if len(pingceOpenapiToken) != 17 {
		t.Fatalf("pingceOpenapiToken len = %d, want 17", len(pingceOpenapiToken))
	}
	if !strings.HasPrefix(pingceOpenapiToken, "REDACTED_") {
		t.Fatalf("pingceOpenapiToken = %q, want REDACTED 前缀", pingceOpenapiToken)
	}
}

// TestPushToPingCeAPIErrNilSemantics — 请求失败路径（判 2 四路径之一）：Bytes err →
// log.Error + cancel + **返回零值 response/err 恒 nil/码恒 0**（0xd43421-2a 逐坐标）。
func TestPushToPingCeAPIErrNilSemantics(t *testing.T) {
	got, err, code := New(nil).PushToPingCe(&fakeCtx{vals: map[string]interface{}{}}, "s2")
	if err != nil || code != 0 {
		t.Fatalf("PushToPingCe = (%v,%d), want (nil,0)——err 恒 nil/码恒 0（asm 四路径直证）", err, code)
	}
	if got.Errno != 0 || got.Message != "" {
		t.Fatalf("response = %+v, want 零值", got)
	}
}
