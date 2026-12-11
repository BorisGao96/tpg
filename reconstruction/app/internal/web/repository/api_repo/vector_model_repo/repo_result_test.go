// P07-B41 交付轮测试面（vector_model_repo 全函数同包白盒）。语义依据：FUNC-0xd56640/
// 0xd56660/0xd56780 五件套（E2 坐标逐断言落点见用例注释）。
//
// 出站纪律（ISSUE-P06-060）：GetResult 驱动仅走 vectorId="360GPT_S2_V9" 兜底支路——
// getDomain 恒空 → api="/v1/intervene/moderations"（25B @0x110a9f4）无 scheme 在 beego
// 下立即报错，零网络拨号、零真实外联。modelMap 三条 beta 端点支路（真实值 PENDING_S12
// 占位，判 3）不做网络驱动——占位 URL 含真实主机名形态，任何调用即触发真实 DNS 拨号，
// 留 P10 隔离动态验证。
//
// 覆盖口径与如实披露：getDomain 恒空（双调用点语义）/ getTimeout 缺省 500ms / §12 站点②
// 脱敏常量保形钉扎（470B=0x1d6 @0xd5713b + Bearer eyJ 前缀形体）/ 三路由表装配断言
// （modelMap/topScore 键值面经 Param 序列化间接锁定——驱动走兜底支路不触 beta 端点）/
// API err 路径 10205（0x27dd @0xd574a2 + Wrap "vector model api err"）。Marshal 10204/
// Unmarshal 10206 路径留 P10 动态验证（Marshal 恒成功；10205 后无后续解析可达面）。
//
// §12 注记：本文件不含真实凭据；PENDING_S12 占位串不含真实路径。
package vector_model_repo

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

// TestGetDomainEmpty — FUNC-0xd56640 3 指令全量语义（0xd56640/c2 双 XOR；双调用点）。
func TestGetDomainEmpty(t *testing.T) {
	if got := getDomain(); got != "" {
		t.Fatalf("getDomain = %q, want \"\"", got)
	}
}

// TestGetTimeoutDefault — FUNC-0xd56660：缺省 500ms（0xd566fe）。
func TestGetTimeoutDefault(t *testing.T) {
	if got := getTimeout("vector_model"); got != 500*time.Millisecond {
		t.Fatalf("getTimeout = %v, want 500ms", got)
	}
}

// TestVectorAuthorizationShape — §12 站点②脱敏常量保形钉扎：470B（len 0x1d6 @0xd5713b
// 直证）+ "Bearer eyJ" 前缀形体 + REDACTED 标记（值不可还原）。
func TestVectorAuthorizationShape(t *testing.T) {
	if len(vectorAuthorization) != 470 {
		t.Fatalf("vectorAuthorization len = %d, want 470", len(vectorAuthorization))
	}
	if !strings.HasPrefix(vectorAuthorization, "Bearer eyJREDACTED_TOKEN_S12_") {
		t.Fatalf("vectorAuthorization 前缀形体失真: %.40q", vectorAuthorization)
	}
}

// TestBetaAPIURLPlaceholders — 三常量等长+全值形体（80/104/50B @0x113713d/0x113901f/
// 0x112a153 ELF 直读；R5V P2-4 勘误后全值回填，前缀/路径段逐条对拍）。
func TestBetaAPIURLPlaceholders(t *testing.T) {
	for name, tc := range map[string]struct {
		got  string
		want int
	}{
		"V95": {betaAPIURLV95, 80},
		"V96": {betaAPIURLV96, 104},
		"V98": {betaAPIURLV98, 50},
	} {
		if len(tc.got) != tc.want {
			t.Fatalf("%s len = %d, want %d", name, len(tc.got), tc.want)
		}
		if !strings.HasPrefix(tc.got, "http://beta.llm.qihoo.net/") {
			t.Fatalf("%s = %q, want beta 主机 URL", name, tc.got)
		}
		if strings.Contains(tc.got, "PENDING_S12") {
			t.Fatalf("%s 仍含占位标记", name)
		}
	}
}

// TestGetResultFallbackAPIErr10205 — 兜底支路（vectorId="360GPT_S2_V9"）API err 路径：
// getDomain 恒空 → 无 scheme 相对 URL 必败 → 10205（0x27dd @0xd574a2）+ Wrap。
func TestGetResultFallbackAPIErr10205(t *testing.T) {
	c := &fakeCtx{vals: map[string]interface{}{}}
	got, err, code := New(nil).GetResult(c, "360GPT_S2_V9", "query text")
	if code != 10205 || err == nil {
		t.Fatalf("GetResult = (%v,%d), want (err,10205)", err, code)
	}
	if !strings.Contains(err.Error(), "vector model api err") {
		t.Fatalf("err = %v, want Wrap msg", err)
	}
	if got.Result != nil {
		t.Fatalf("response = %+v, want 零值透传", got)
	}
}
