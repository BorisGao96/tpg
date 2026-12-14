// P07-B44 param_validate 第二波 A 批行为测试（14 函数：10 核心+4 range 助手落码后
// 的真实请求经 mux 行为断言）。逐路由三面：放行（200+规范化回写体）、拒绝（400 信封
// code=1001+动态 reason）、错误信封（500 经 GetKeyInfo err——invalid fallback+新时间戳
// 跳过 HTTP 段，repo_result.go:247/0xd1e933 直证）。第一波遗留的信封/放行门断言中
// ProxyModelPermission 路由随本批核心落码一并补齐；Evaluate/Moderations/Files 三件随
// B 批核心落码补齐（核心占位 panic 先于信封段，本轮不可达——如实披露）。
//
// 360GPT 远程配置分支（e7efe0/e81480 助手 getModelRedirect+GetModelConfig）离线无 stub
// 面，行为断言随 P10 集成验证（asm 坐标已钉）；非 360 静态边界+默认回填本文件直测。
package middleware

import (
	"encoding/json"
	"net/http"
	"strings"
	"testing"

	"go.uber.org/zap"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// w48ErrRes — 拒绝/错误信封解析面（OpenaiNotStreamErrorResponse 顶层 Error{Code,Message}）。
type w48ErrRes struct {
	Error struct {
		Code    string `json:"code"`
		Message string `json:"message"`
	} `json:"error"`
}

// w48Run — 装配 + dispatch（InitParam 链位+w46Qid 预置，同 w46 链形），返回
// （HTTP 码, 信封解析, 内层响应体——终站回显 {"body":…} 外层解包后）。
func w48Run(t *testing.T, m *middleware, tc *testCache, h gin_core.HandlerFunc, target string, body string) (int, *w48ErrRes, string) {
	t.Helper()
	w := w12Chain(t, zap.NewNop(), tc, []gin_core.HandlerFunc{w46Qid, m.InitParam(), h}, target, body, w12Headers())
	er := &w48ErrRes{}
	_ = json.Unmarshal(w.Body.Bytes(), er)
	var outer struct {
		Body string `json:"body"`
	}
	if err := json.Unmarshal(w.Body.Bytes(), &outer); err == nil && outer.Body != "" {
		body = outer.Body // 回显包裹解包：断言面取规范化回写体内层
	} else {
		body = w.Body.String()
	}
	return w.Code, er, body
}

// w48KeyInfoM1 — RateLimit 白名单覆盖表（m1 在册；assistant 族四核白名单数据源）。
const w48KeyInfoM1 = `{"statusCode":0,"messages":[],"data":{"org_id":"org-42","model_mapping":{},"rate_limit":[{"model":"m1","rpm":10,"tpm":100}]}}`

// w48InvalidFallback — invalid JSON fallback+新时间戳：GetKeyInfo 跳过 HTTP 段
// （res!=nil 且 expire(10) >= now-ts(0)）→ unmarshal err → fallback 重载仍 err →
// (rsp, err, 10181)——错误信封路径离线闭合（repo_result.go 0xd1e933/0xd1ea26 段直证）。
func w48InvalidFallback(t *testing.T) {
	t.Helper()
	w12FreshFallback(t, "aisg-key-w12", `{invalid`)
}

// ---------------------------------------------------------------------------
// CreateMessage — FUNC-0xe82820（bind+单条 role 枚举）
// ---------------------------------------------------------------------------

func TestW48CreateMessage(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForCreateMessage() }
	t.Run("pass", func(t *testing.T) {
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"role":"user","content":"hello"}`)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, body)
		}
		if !strings.Contains(body, `"role":"user"`) || !strings.Contains(body, `"content":"hello"`) {
			t.Fatalf("rewritten body not normalized marshal: %s", body)
		}
	})
	t.Run("reject-role", func(t *testing.T) {
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"role":"system","content":"x"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" {
			t.Fatalf("reject = %d %s", code, body)
		}
		if !strings.Contains(er.Error.Message, "role参数取值应为user或assistant") {
			t.Fatalf("reject message = %q", er.Error.Message)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, body)
		}
	})
}

// ---------------------------------------------------------------------------
// CreateThread — FUNC-0xe81de0（循环 role 枚举+Content 非空；空数组放行边界）
// ---------------------------------------------------------------------------

func TestW48CreateThread(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForCreateThread() }
	t.Run("pass", func(t *testing.T) {
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, _, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"messages":[{"role":"assistant","content":"hi"}]}`)
		if code != http.StatusOK || !strings.Contains(body, `"role":"assistant"`) {
			t.Fatalf("pass = %d %s", code, body)
		}
	})
	t.Run("pass-empty-messages", func(t *testing.T) {
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"messages":[]}`)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("empty-messages pass = %d %s", code, body)
		}
	})
	t.Run("reject-role", func(t *testing.T) {
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"messages":[{"role":"tool","content":"x"}]}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "role参数取值应为user或assistant") {
			t.Fatalf("reject = %d %s", code, body)
		}
	})
	t.Run("reject-empty-content", func(t *testing.T) {
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"messages":[{"role":"user","content":""}]}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "content参数不能为空") {
			t.Fatalf("reject = %d %s", code, body)
		}
	})
}

// ---------------------------------------------------------------------------
// List 族 — FUNC-0xe7fe20/e86340/e831e0（ShouldBindQuery+limit/order 双门）
// ---------------------------------------------------------------------------

func TestW48ListAssistants(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForListAssistants() }
	t.Run("pass-defaults", func(t *testing.T) {
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", "")
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, body)
		}
		if !strings.Contains(body, `"limit":20`) || !strings.Contains(body, `"order":"desc"`) {
			t.Fatalf("defaults rewrite = %s", body)
		}
	})
	t.Run("pass-explicit", func(t *testing.T) {
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo?limit=100&order=asc", "")
		if code != http.StatusOK || er.Error.Code != "" || !strings.Contains(body, `"limit":100`) || !strings.Contains(body, `"order":"asc"`) {
			t.Fatalf("explicit pass = %d %s", code, body)
		}
	})
	t.Run("reject-limit-boundary", func(t *testing.T) {
		for _, q := range []string{"?limit=101", "?limit=-5"} {
			tc := newTestCache()
			m := New(logger, tc).(*middleware)
			code, er, body := w48Run(t, m, tc, h(m), "/w12/echo"+q, "")
			if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "limit参数应大于等于1，小于等于100") {
				t.Fatalf("limit %s reject = %d %s", q, code, body)
			}
		}
	})
	t.Run("reject-order", func(t *testing.T) {
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo?order=ascx", "")
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "order参数应取值asc或者desc") {
			t.Fatalf("reject = %d %s", code, body)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo?limit=abc", "")
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, body)
		}
	})
}

func TestW48ListRuns(t *testing.T) {
	logger := zap.NewNop()
	t.Run("pass", func(t *testing.T) {
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, m.ParamValidateForListRuns(), "/w12/echo?order=asc", "")
		if code != http.StatusOK || er.Error.Code != "" || !strings.Contains(body, `"order":"asc"`) {
			t.Fatalf("pass = %d %s", code, body)
		}
	})
	t.Run("reject-limit", func(t *testing.T) {
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, m.ParamValidateForListRuns(), "/w12/echo?limit=101", "")
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "limit参数应大于等于1") {
			t.Fatalf("reject = %d %s", code, body)
		}
	})
}

func TestW48ListMessages(t *testing.T) {
	logger := zap.NewNop()
	t.Run("pass-runid-passthrough", func(t *testing.T) {
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, m.ParamValidateForListMessages(), "/w12/echo?run_id=r9&order=asc", "")
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, body)
		}
		if !strings.Contains(body, `"run_id":"r9"`) || !strings.Contains(body, `"limit":20`) {
			t.Fatalf("rewrite = %s", body)
		}
	})
	t.Run("reject-order", func(t *testing.T) {
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, m.ParamValidateForListMessages(), "/w12/echo?order=descx", "")
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "order参数应取值asc或者desc") {
			t.Fatalf("reject = %d %s", code, body)
		}
	})
}

// ---------------------------------------------------------------------------
// CreateAssistant — FUNC-0xe7e4e0（白名单+range 回写默认；非 360 静态边界）
// ---------------------------------------------------------------------------

func TestW48CreateAssistant(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForCreateAssistant() }
	t.Run("pass-defaults-backfill", func(t *testing.T) {
		w12FreshFallback(t, "aisg-key-w12", w48KeyInfoM1)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","name":"n"}`)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, body)
		}
		if !strings.Contains(body, `"temperature":1`) || !strings.Contains(body, `"top_p":1`) {
			t.Fatalf("defaults not backfilled: %s", body)
		}
	})
	t.Run("reject-whitelist", func(t *testing.T) {
		w12FreshFallback(t, "aisg-key-w12", w48KeyInfoM1)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"nope"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "model参数对应模型未授权") {
			t.Fatalf("reject = %d %s", code, body)
		}
	})
	t.Run("reject-range-temperature", func(t *testing.T) {
		w12FreshFallback(t, "aisg-key-w12", w48KeyInfoM1)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","temperature":2.5}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "temperature参数应>=0，<=2") {
			t.Fatalf("reject = %d %s", code, body)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w12FreshFallback(t, "aisg-key-w12", w48KeyInfoM1)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, body)
		}
	})
	t.Run("error-envelope-getkeyinfo", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1"}`)
		if code != http.StatusInternalServerError || er.Error.Code != "10181" {
			t.Fatalf("error envelope = %d %s", code, body)
		}
		if !strings.Contains(er.Error.Message, "服务异常") {
			t.Fatalf("error message = %q", er.Error.Message)
		}
	})
}

// ---------------------------------------------------------------------------
// ModifyAssistant — FUNC-0xe80960（Model 空串门跳过白名单/GetKeyInfo 整段）
// ---------------------------------------------------------------------------

func TestW48ModifyAssistant(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForModifyAssistant() }
	t.Run("pass-whitelist-hit", func(t *testing.T) {
		w12FreshFallback(t, "aisg-key-w12", w48KeyInfoM1)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","description":"d"}`)
		if code != http.StatusOK || er.Error.Code != "" || !strings.Contains(body, `"top_p":1`) {
			t.Fatalf("pass = %d %s", code, body)
		}
	})
	t.Run("pass-empty-model-skips-keyinfo", func(t *testing.T) {
		// Model=="" 门直跳 Range 调用：白名单+GetKeyInfo 整段不可达（invalid fallback 亦放行）。
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"temperature":1.5}`)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("empty-model pass = %d %s", code, body)
		}
	})
	t.Run("reject-whitelist", func(t *testing.T) {
		w12FreshFallback(t, "aisg-key-w12", w48KeyInfoM1)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"nope"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "model参数对应模型未授权") {
			t.Fatalf("reject = %d %s", code, body)
		}
	})
	t.Run("error-envelope-getkeyinfo", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1"}`)
		if code != http.StatusInternalServerError || er.Error.Code != "10181" {
			t.Fatalf("error envelope = %d %s", code, body)
		}
	})
}

// ---------------------------------------------------------------------------
// CreateThreadAndRun — FUNC-0xe85180（Model 门+content_filter；role 枚举在 range 助手）
// ---------------------------------------------------------------------------

func TestW48CreateThreadAndRun(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForCreateThreadAndRun() }
	t.Run("pass", func(t *testing.T) {
		w12FreshFallback(t, "aisg-key-w12", w48KeyInfoM1)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"assistant_id":"a1","model":"m1","thread":{"messages":[{"role":"user","content":"c1"}]}}`)
		if code != http.StatusOK || er.Error.Code != "" || !strings.Contains(body, `"assistant_id":"a1"`) {
			t.Fatalf("pass = %d %s", code, body)
		}
	})
	t.Run("reject-thread-role", func(t *testing.T) {
		w12FreshFallback(t, "aisg-key-w12", w48KeyInfoM1)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"assistant_id":"a1","model":"m1","thread":{"messages":[{"role":"tool","content":"c"}]}}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "role参数取值应为user或assistant") {
			t.Fatalf("reject = %d %s", code, body)
		}
	})
	t.Run("reject-content-filter", func(t *testing.T) {
		w12FreshFallback(t, "aisg-key-w12", w48KeyInfoM1)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"assistant_id":"a1","model":"m1","content_filter":false}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "非法参数content_filter") {
			t.Fatalf("reject = %d %s", code, body)
		}
	})
	t.Run("pass-empty-model-skips-keyinfo", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"assistant_id":"a1"}`)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("empty-model pass = %d %s", code, body)
		}
	})
	t.Run("error-envelope-getkeyinfo", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"assistant_id":"a1","model":"m1"}`)
		if code != http.StatusInternalServerError || er.Error.Code != "10181" {
			t.Fatalf("error envelope = %d %s", code, body)
		}
	})
}

// ---------------------------------------------------------------------------
// CreateRun — FUNC-0xe83d80（Model 门+content_filter+72B range 委托）
// ---------------------------------------------------------------------------

func TestW48CreateRun(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForCreateRun() }
	t.Run("pass", func(t *testing.T) {
		w12FreshFallback(t, "aisg-key-w12", w48KeyInfoM1)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"assistant_id":"a1","model":"m1"}`)
		if code != http.StatusOK || er.Error.Code != "" || !strings.Contains(body, `"assistant_id":"a1"`) {
			t.Fatalf("pass = %d %s", code, body)
		}
	})
	t.Run("reject-content-filter", func(t *testing.T) {
		w12FreshFallback(t, "aisg-key-w12", w48KeyInfoM1)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"assistant_id":"a1","model":"m1","content_filter":false}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "非法参数content_filter") {
			t.Fatalf("reject = %d %s", code, body)
		}
	})
	t.Run("reject-range-instructions", func(t *testing.T) {
		w12FreshFallback(t, "aisg-key-w12", w48KeyInfoM1)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		long := strings.Repeat("字", 256001) // >256000 runes
		body := `{"assistant_id":"a1","model":"m1","instructions":"` + long + `"}`
		code, er, respBody := w48Run(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "instructions参数最多256000个字符") {
			t.Fatalf("reject = %d %s", code, respBody)
		}
	})
	t.Run("error-envelope-getkeyinfo", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", `{"assistant_id":"a1","model":"m1"}`)
		if code != http.StatusInternalServerError || er.Error.Code != "10181" {
			t.Fatalf("error envelope = %d %s", code, body)
		}
	})
}

// ---------------------------------------------------------------------------
// ProxyModelPermission — FUNC-0xe86e80（Ref-Prom 头先行+query 回退；两源皆空放行）
// ---------------------------------------------------------------------------

func TestW48ProxyModelPermission(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForProxyModelPermission() }
	t.Run("pass-empty-sources-skips-keyinfo", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, body := w48Run(t, m, tc, h(m), "/w12/echo", "")
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("empty pass = %d %s", code, body)
		}
	})
	t.Run("pass-header-hit", func(t *testing.T) {
		w12FreshFallback(t, "aisg-key-w12", w48KeyInfoM1)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		w := w12Chain(t, logger, tc, []gin_core.HandlerFunc{w46Qid, m.InitParam(), h(m)}, "/w12/echo", "", map[string]string{
			"Authorization": "Bearer testkey123", "X-Aisg-Api-Key": "aisg-key-w12", "Ref-Prom": "m1",
		})
		if w.Code != http.StatusOK || strings.Contains(w.Body.String(), `"code"`) {
			t.Fatalf("header hit = %d %s", w.Code, w.Body.String())
		}
	})
	t.Run("reject-header-unauthorized", func(t *testing.T) {
		w12FreshFallback(t, "aisg-key-w12", w48KeyInfoM1)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		w := w12Chain(t, logger, tc, []gin_core.HandlerFunc{w46Qid, m.InitParam(), h(m)}, "/w12/echo", "", map[string]string{
			"Authorization": "Bearer testkey123", "X-Aisg-Api-Key": "aisg-key-w12", "Ref-Prom": "nope",
		})
		er := &w48ErrRes{}
		_ = json.Unmarshal(w.Body.Bytes(), er)
		if w.Code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请求模型未授权") {
			t.Fatalf("reject = %d %s", w.Code, w.Body.String())
		}
	})
	t.Run("pass-query-fallback", func(t *testing.T) {
		w12FreshFallback(t, "aisg-key-w12", w48KeyInfoM1)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		w := w12Chain(t, logger, tc, []gin_core.HandlerFunc{w46Qid, m.InitParam(), h(m)}, "/w12/echo?ref_prom=m1", "", map[string]string{
			"Authorization": "Bearer testkey123", "X-Aisg-Api-Key": "aisg-key-w12",
		})
		if w.Code != http.StatusOK || strings.Contains(w.Body.String(), `"code"`) {
			t.Fatalf("query fallback = %d %s", w.Code, w.Body.String())
		}
	})
	t.Run("error-envelope-getkeyinfo", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		w := w12Chain(t, logger, tc, []gin_core.HandlerFunc{w46Qid, m.InitParam(), h(m)}, "/w12/echo", "", map[string]string{
			"Authorization": "Bearer testkey123", "X-Aisg-Api-Key": "aisg-key-w12", "Ref-Prom": "m1",
		})
		er := &w48ErrRes{}
		_ = json.Unmarshal(w.Body.Bytes(), er)
		if w.Code != http.StatusInternalServerError || er.Error.Code != "10181" {
			t.Fatalf("error envelope = %d %s", w.Code, w.Body.String())
		}
	})
}
