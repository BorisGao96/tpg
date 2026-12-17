// P07-B44 param_validate 第二波 B 批行为测试（4 核心：OpenaiImagesGenerations/
// Moderations/AudioSpeech/Evaluate + 6 range 助手落码后的真实请求经 mux 三分支断言；
// Evaluate/Moderations 信封断言=第一波遗留补齐——Evaluate func1 errCode 门+200 包裹
// failed 信封、Moderations 标准 400/500 信封+defer 打点双路无 panic；Files func1 纯 RET
// 恒放行无信封面（w47 已断言透传，无新增面如实披露））。
//
// 离线边界（asm-anchored 披露）：PreReportUse 私有渠道缺省早退（repo IsPrivateBool
// 缺省 true）→401 族（30104/30103→401/1004/1006）与 PreReportUse err 路离线不可达，
// asm 坐标已钉随 P10；GetKeyInfo err 路经 invalid fallback+新时间戳跳 HTTP 离线闭合。
// AudioSpeech GetKeyInfo err 为落穿语义（log 后直落 Range，本文件以 invalid fallback
// 放行直证）；Evaluate GetKeyInfo err 为 500 止（经 func1 转 200 包裹 failed 信封）。
package middleware

import (
	"encoding/json"
	"fmt"
	"io"
	"net/http"
	"strings"
	"testing"

	"go.uber.org/zap"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// w49Fallback — RateLimit 覆盖表装载（model 在册）。
func w49Fallback(t *testing.T, models ...string) {
	t.Helper()
	rows := make([]string, 0, len(models))
	for _, m := range models {
		rows = append(rows, fmt.Sprintf(`{"model":"%s","rpm":10,"tpm":100}`, m))
	}
	payload := `{"statusCode":0,"messages":[],"data":{"org_id":"org-42","model_mapping":{},"rate_limit":[` +
		strings.Join(rows, ",") + `]}}`
	w12FreshFallback(t, "aisg-key-w12", payload)
}

// w49Pid — 断言 Context 携带 adm_pre_report_use_pid 键（PreReportUse 私有早退 resp.Data.Pid=0）。
func w49Pid(t *testing.T, key string) {
	t.Helper()
	c, ok := w12Captured.(gin_core.Context)
	if !ok {
		t.Fatal("captured context not available")
	}
	if _, exist := c.Get(key); !exist {
		t.Fatalf("context key %q missing", key)
	}
}

func w48RunHold(t *testing.T, m *middleware, tc *testCache, h gin_core.HandlerFunc, target string, body string) (int, *w48ErrRes, string) {
	t.Helper()
	gate := newW12HoldGate(t)
	mux, err := gin_core.New(zap.NewNop(), gin_core.WithDisablePrometheus())
	if err != nil {
		t.Fatalf("gin_core.New: %v", err)
	}
	g := mux.Group("/w12", w46Qid, m.InitParam(), h)
	g.POST("/echo", func(c gin_core.Context) {
		w12Captured = c
		b, _ := io.ReadAll(c.Request().Body)
		c.JSON(http.StatusOK, map[string]string{"body": string(b)})
		gate.park(c)
	})
	req, err := http.NewRequest(http.MethodPost, target, strings.NewReader(body))
	if err != nil {
		t.Fatalf("new request: %v", err)
	}
	for k, v := range w12Headers() {
		req.Header.Set(k, v)
	}
	w := gate.serve(t, mux, req)
	er := &w48ErrRes{}
	_ = json.Unmarshal(w.Body.Bytes(), er)
	var outer struct {
		Body string `json:"body"`
	}
	if err := json.Unmarshal(w.Body.Bytes(), &outer); err == nil && outer.Body != "" {
		body = outer.Body
	} else {
		body = w.Body.String()
	}
	return w.Code, er, body
}

// ---------------------------------------------------------------------------
// OpenaiImagesGenerations — FUNC-0xe628c0（*Model/*Size 零守卫解引用原行为同构）
// ---------------------------------------------------------------------------

func TestW49OpenaiImagesGenerations(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForOpenaiImagesGenerations() }
	body := `{"prompt":"p","model":"m1","n":1,"size":"1024x1024","quality":"hd"}`
	t.Run("pass", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, _ := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, er.Error.Message)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-whitelist", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"prompt":"p","model":"nope","n":1,"size":"1024x1024","quality":"hd"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "model参数对应模型未授权") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("error-envelope-getkeyinfo", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusInternalServerError || er.Error.Code != "10181" || !strings.Contains(er.Error.Message, "服务异常") {
			t.Fatalf("error envelope = %d %s", code, raw)
		}
	})
	t.Run("panic-size-without-x", func(t *testing.T) {
		// *Size 无 "x" 段=Split[1] 越界 panic（原码零守卫直索引同形保留，B2 勘误①；
		// 报告「len<2 拒收路」证伪）——recover 断言 panic 面为行为忠实性证据。
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		panicked := func() (msg string) {
			defer func() { msg = fmt.Sprint(recover()) }()
			w48Run(t, m, tc, h(m), "/w12/echo", `{"prompt":"p","model":"m1","n":1,"size":"1024","quality":"hd"}`)
			return ""
		}()
		if panicked == "" {
			t.Fatal("size without x did not panic (zero-guard original behavior)")
		}
	})
}

// ---------------------------------------------------------------------------
// Moderations — FUNC-0xe7c5a0（Model 空默认/内联 Range 三段/defer 打点）
// ---------------------------------------------------------------------------

func TestW49Moderations(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForModerations() }
	t.Run("pass-default-model", func(t *testing.T) {
		w49Fallback(t, "360gpt-turbo-riskdetection") // 空默认模型在册
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", `{"input":["a"]}`)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-input-count", func(t *testing.T) {
		for _, b := range []string{`{"input":[]}`, `{"input":["a","b"]}`} {
			w49Fallback(t, "360gpt-turbo-riskdetection")
			tc := newTestCache()
			m := New(logger, tc).(*middleware)
			code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", b)
			if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "input元素数应>0，<=1") {
				t.Fatalf("input %s reject = %d %s", b, code, raw)
			}
		}
	})
	t.Run("reject-element-length", func(t *testing.T) {
		w49Fallback(t, "360gpt-turbo-riskdetection")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"input":[""]}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "input中每个字符串长度应>0，<=1000") {
			t.Fatalf("reject = %d %s", code, raw)
		}
		long := strings.Repeat("字", 1001) // >1000 runes
		tc2 := newTestCache()
		m2 := New(logger, tc2).(*middleware)
		code, er, raw = w48Run(t, m2, tc2, h(m2), "/w12/echo", `{"input":["`+long+`"]}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "input中每个字符串长度应>0，<=1000") {
			t.Fatalf("long reject = %d %s", code, raw)
		}
	})
	t.Run("reject-security-level", func(t *testing.T) {
		w49Fallback(t, "360gpt-turbo-riskdetection")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"input":["a"],"security_level":3}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "security_level取值应>=0,<=2") {
			t.Fatalf("reject = %d %s", code, raw)
		}
		tc2 := newTestCache()
		m2 := New(logger, tc2).(*middleware)
		code, er, raw = w48Run(t, m2, tc2, h(m2), "/w12/echo", `{"input":["a"],"security_level":2}`)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("level=2 pass = %d %s", code, raw)
		}
	})
	t.Run("reject-whitelist", func(t *testing.T) {
		w49Fallback(t, "360gpt-turbo-riskdetection")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"input":["a"],"model":"nope"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "model参数对应模型未授权") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "360gpt-turbo-riskdetection")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("error-envelope-getkeyinfo", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"input":["a"]}`)
		if code != http.StatusInternalServerError || er.Error.Code != "10181" || !strings.Contains(er.Error.Message, "服务异常") {
			t.Fatalf("error envelope = %d %s", code, raw)
		}
	})
	// LatencyLog defer（func1.1）双出口无 panic（标签值 stub 无观测面，w46 先例同形）。
	t.Run("defer-latency-no-panic", func(t *testing.T) {
		w49Fallback(t, "360gpt-turbo-riskdetection")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, _, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"input":["a"]}`)
		if code != http.StatusOK {
			t.Fatalf("defer path = %d %s", code, raw)
		}
	})
}

// ---------------------------------------------------------------------------
// AudioSpeech — FUNC-0xe7a7c0（GetKeyInfo err 落穿+safety_checker 禁用）
// ---------------------------------------------------------------------------

func TestW49AudioSpeech(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForAudioSpeech() }
	t.Run("pass", func(t *testing.T) {
		w49Fallback(t, "tts-1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", `{"model":"tts-1","input":"hello","gender":"female","voice":1,"sample_rate":16000,"response_format":"mp3"}`)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-safety-checker", func(t *testing.T) {
		w49Fallback(t, "tts-1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"tts-1","input":"hi","gender":"female","safetyChecker":true}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "非法参数safety_checker") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("reject-whitelist", func(t *testing.T) {
		w49Fallback(t, "tts-1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"nope","input":"hi","gender":"female"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "model参数对应模型未授权") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("reject-range-voice", func(t *testing.T) {
		w49Fallback(t, "tts-1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"tts-1","input":"hi","gender":"female","voice":300}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "voice参数应>=0且<=282") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("reject-range-input-length", func(t *testing.T) {
		w49Fallback(t, "tts-1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		long := strings.Repeat("字", 10001) // >10000 runes
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"tts-1","input":"`+long+`","gender":"female"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "input中每个字符串长度应>0，<=10000") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "tts-1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-fallthrough", func(t *testing.T) {
		// GetKeyInfo err 落穿（log 后直落 Range，safety/白名单跳过；B3 asm 直证）——
		// invalid fallback + 合法 body 仍 200 放行（与 Moderations 500 止策略对照直证）。
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"tts-1","input":"hello","gender":"female"}`)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fallthrough pass = %d %s", code, raw)
		}
	})
}

// ---------------------------------------------------------------------------
// Evaluate — FUNC-0xe63400（Model 强制覆盖/双 ContentFilter/token 双检）
// func1 信封断言=第一波遗留补齐：errCode==0 放行、≠0 时 200 包裹 failed 信封。
// ---------------------------------------------------------------------------

func w49EvalRun(t *testing.T, m *middleware, tc *testCache, body string) (int, string, string, string) {
	t.Helper()
	w := w12Chain(t, zap.NewNop(), tc, []gin_core.HandlerFunc{w46Qid, m.InitParam(), m.ParamValidateForEvaluate()}, "/w12/echo", body, w12Headers())
	var env struct {
		Status string `json:"status"`
		Reason string `json:"reason"`
	}
	_ = json.Unmarshal(w.Body.Bytes(), &env)
	var outer struct {
		Body string `json:"body"`
	}
	inner := w.Body.String()
	if err := json.Unmarshal(w.Body.Bytes(), &outer); err == nil && outer.Body != "" {
		inner = outer.Body
	}
	return w.Code, env.Status, env.Reason, inner
}

func TestW49Evaluate(t *testing.T) {
	logger := zap.NewNop()
	t.Run("pass-errcode-zero-gate", func(t *testing.T) {
		w49Fallback(t, "360GPT_S2_V9") // 强制覆盖模型在册
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, status, reason, raw := w49EvalRun(t, m, tc, `{"messages":[{"role":"user","content":"hi"}]}`)
		if code != http.StatusOK || status != "" || reason != "" || strings.Contains(raw, "failed") {
			t.Fatalf("pass = %d %q %q %s", code, status, reason, raw)
		}
	})
	t.Run("reject-content-filter-200-wrapped", func(t *testing.T) {
		// ContentFilter 非 nil 即拒 → func1 errCode≠0 → HTTP 200 包裹 {status:"failed",
		// reason:codeText+":非法参数content_filter"}（第一波遗留信封断言补齐）。
		w49Fallback(t, "360GPT_S2_V9")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, status, reason, _ := w49EvalRun(t, m, tc, `{"messages":[{"role":"user","content":"hi"}],"content_filter":true}`)
		if code != http.StatusOK || status != "failed" {
			t.Fatalf("envelope = %d %q", code, status)
		}
		if !strings.Contains(reason, "非法参数content_filter") {
			t.Fatalf("reason = %q", reason)
		}
	})
	t.Run("reject-content-filter-azure", func(t *testing.T) {
		w49Fallback(t, "360GPT_S2_V9")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, status, reason, _ := w49EvalRun(t, m, tc, `{"messages":[{"role":"user","content":"hi"}],"content_filter_azure":false}`)
		if code != http.StatusOK || status != "failed" || !strings.Contains(reason, "非法参数content_filter_azure") {
			t.Fatalf("envelope = %d %q %q", code, status, reason)
		}
	})
	t.Run("reject-range-max-tokens", func(t *testing.T) {
		// 强制模型含 360GPT → B1 Evaluate 助手固定七段：max_tokens∈[1,2048]。
		w49Fallback(t, "360GPT_S2_V9")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, status, reason, _ := w49EvalRun(t, m, tc, `{"messages":[{"role":"user","content":"hi"}],"max_tokens":3000}`)
		if code != http.StatusOK || status != "failed" || !strings.Contains(reason, "max_tokens参数应>0，<=2048") {
			t.Fatalf("envelope = %d %q %q", code, status, reason)
		}
	})
	t.Run("reject-token-budget-base-gate", func(t *testing.T) {
		// prompt_tokens 上下文预置 3000 > 档位 base 2048 → 400/1001「需低于2048」
		// →func1 200 包裹 failed（S2_V9 缺省档 2048/4096，勘误②直证：门限=档位 base）。
		w49Fallback(t, "360GPT_S2_V9")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		pre := func(c gin_core.Context) { c.Set("prompt_tokens", 3000) }
		w := w12Chain(t, zap.NewNop(), tc, []gin_core.HandlerFunc{w46Qid, pre, m.InitParam(), m.ParamValidateForEvaluate()}, "/w12/echo", `{"messages":[{"role":"user","content":"hi"}]}`, w12Headers())
		var env struct {
			Status string `json:"status"`
			Reason string `json:"reason"`
		}
		_ = json.Unmarshal(w.Body.Bytes(), &env)
		if w.Code != http.StatusOK || env.Status != "failed" || !strings.Contains(env.Reason, "消耗token长度需低于2048") {
			t.Fatalf("base gate = %d %q %q", w.Code, env.Status, env.Reason)
		}
	})
	t.Run("reject-whitelist-envelope", func(t *testing.T) {
		// 强制模型不在册 → 400 核内拒 → func1 200 包裹 failed（信封 reason=codeText+":"+reason）。
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, status, reason, _ := w49EvalRun(t, m, tc, `{"messages":[{"role":"user","content":"hi"}]}`)
		if code != http.StatusOK || status != "failed" || !strings.Contains(reason, "model参数对应模型未授权") {
			t.Fatalf("envelope = %d %q %q", code, status, reason)
		}
	})
	t.Run("bind-fail-envelope", func(t *testing.T) {
		w49Fallback(t, "360GPT_S2_V9")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, status, reason, _ := w49EvalRun(t, m, tc, `{bad`)
		if code != http.StatusOK || status != "failed" || !strings.Contains(reason, "请检查参数类型和必传参数") {
			t.Fatalf("envelope = %d %q %q", code, status, reason)
		}
	})
	t.Run("error-getkeyinfo-200-wrapped", func(t *testing.T) {
		// GetKeyInfo err=500 止 → func1 errCode≠0 → 200 包裹 failed（codeText[10181]=服务异常）。
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, status, reason, _ := w49EvalRun(t, m, tc, `{"messages":[{"role":"user","content":"hi"}]}`)
		if code != http.StatusOK || status != "failed" || !strings.Contains(reason, "服务异常") {
			t.Fatalf("envelope = %d %q %q", code, status, reason)
		}
	})
}

// TestW49FilesEnvelope — Files func1 纯 RET 恒放行（32B asm 直证）：无信封面，
// w47 透传断言已覆盖；本件复核 200+透传+零 envelope 键（第一波遗留申报件收口披露）。
func TestW49FilesEnvelope(t *testing.T) {
	logger := zap.NewNop()
	tc := newTestCache()
	m := New(logger, tc).(*middleware)
	w := w12Chain(t, logger, tc, []gin_core.HandlerFunc{w46Qid, m.InitParam(), m.ParamValidateForFiles()}, "/w12/echo", `{"any":"body"}`, w12Headers())
	var outer struct {
		Body string `json:"body"`
	}
	_ = json.Unmarshal(w.Body.Bytes(), &outer)
	if w.Code != http.StatusOK || !strings.Contains(outer.Body, `"any":"body"`) {
		t.Fatalf("files passthrough = %d %s", w.Code, w.Body.String())
	}
	var er w48ErrRes
	_ = json.Unmarshal(w.Body.Bytes(), &er)
	if er.Error.Code != "" {
		t.Fatalf("files unexpectedly enveloped: %s", w.Body.String())
	}
}
