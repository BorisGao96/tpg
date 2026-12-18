// P07-B44 波4 交付测试（middle_freq_limit.go 57 函数族）。
// 族模板公共行为断言：图片闭包族 20 对 wrapper 表驱动（pass/bind-fail/v1 拒绝信封）；
// 族特有行为逐件：AdsPicture Samples 覆盖块 vs 模板常量 1 对照、Generations 默认值块+
// Marshal 回填、AudioSpeech 双串计额、Moderations 空默认+自含绑定+RateLimit 覆盖折算、
// Evaluate SetNX 拒绝策略+status 三段回写+200 包裹信封、Proxy ref_prom 透传+头回退。
// 复用 B42/W12 同包测试面（testCache/withCnf/w12Chain/w12Headers/w12FreshFallback）。
package middleware

import (
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"reflect"
	"strconv"
	"strings"
	"testing"
	"time"

	"app/internal/web/code"
	"app/internal/web/service/moderations_service"

	"github.com/go-playground/validator/v10"
	"github.com/go-redis/redis/v8"
	"go.uber.org/zap"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// w46Cache — testCache 增补 Set/SetNX 承载（status 回写/flag 装配观测面；
// SetNX 语义：键存在→(false,nil)，否则写 nx 标记+值→(true,nil)）。
type w46Cache struct {
	*testCache
}

func newW46Cache() *w46Cache { return &w46Cache{testCache: newTestCache()} }

func (c *w46Cache) Set(key string, value string, _ time.Duration) error {
	c.m[key] = value
	return nil
}

func (c *w46Cache) SetNX(key string, value string, _ time.Duration) (bool, error) {
	if _, ok := c.m["nx:"+key]; ok {
		return false, nil
	}
	c.m["nx:"+key] = value
	c.m[key] = value
	return true, nil
}

// Client — V2 对（ChangeBg/SimpleDraw）核心经 cache.Client() 建 SlidingWindowLimiter；
// 拒连客户端驱动 err2→Type/Del 自愈→allowed=false 放行（W12 V2 测试同形）。
func (c *w46Cache) Client() *redis.Client {
	return redis.NewClient(&redis.Options{Addr: "127.0.0.1:1", DialTimeout: 100 * time.Millisecond})
}

// w46FutureTs — status 第 3 段实验锚（now+60s 未来锚：elapsed∈[-60s,0) → refill∈[-rate,0]，
// 判定门取 [seed-rate, seed] 全区间单值，插桩间隙免疫）。
func w46FutureTs() string { return strconv.FormatInt(nowUnixNano()+60*1e9, 10) }

// w46FreshFallback — GetKeyInfo 回落装载（aisg key → statusCode 0 + RateLimit 覆盖表）。
func w46FreshFallback(t *testing.T, payload string) {
	t.Helper()
	w12FreshFallback(t, "aisg-key-w12", payload)
}

// w46Qid — qid 预置动作（AdmQidInt 消费键；V2 测试同形先例）。
func w46Qid(c gin_core.Context) { c.Set("qid", 777) }

// w46Status — v1 三段 status 键名（model_admQid_status；qid=777）。
func w46Status(model string) string { return model + "_777_status" }

const w46KeyInfoPlain = `{"statusCode":0,"messages":[],"data":{"org_id":"org-42","basic_authorizations":["test-model"],"model_mapping":{}}}`

// TestW46ImagesPairsTemplate — 图片闭包族 20 对公共行为：miss 放行 / bind 失败 400 信封 /
// v1 次数拒绝信封（V2 对拒绝路需 Lua Scripter 注入，边界如实披露不构造）。
func TestW46ImagesPairsTemplate(t *testing.T) {
	logger := zap.NewNop()
	type pairCase struct {
		name   string
		getter func(*middleware) gin_core.HandlerFunc
		body   string
		v2     bool
	}
	pairs := []pairCase{
		{"text2img", func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImages() }, `{"model":"m","style":"cartoon","prompt":"p"}`, false},
		{"styleTransfer", func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesStyleTransfer() }, `{"model":"m","style":"realistic","init_image":"u"}`, false},
		{"doodle", func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesDoodle() }, `{"model":"m","prompt":"p","init_image":"u"}`, false},
		{"panoramaGen", func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesPanoramaGen() }, `{"model":"m","prompt":"p","width":1024}`, false},
		{"boxTextGen", func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesBoxTextGen() }, `{"model":"m","prompt":"p","boxes":[[0,0,1,1]],"phrases":["p"]}`, false},
		{"document", func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesDocument() }, `{"model":"m","sector":"s","keyword":"k","content":"c"}`, false},
		{"idPicture", func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesIDPicture() }, `{"model":"m","init_image":"u","bg_color":[255,255,255],"gradient_color":true,"size":[295,413]}`, false},
		{"adsPicture", func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesAdsPicture() }, `{"model":"m","kw":"k","src":"s"}`, false},
		{"sr", func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesSR() }, `{"model":"m","init_image":"u"}`, false},
		{"inPaint", func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesInPaint() }, `{"model":"m","init_image":"i","mask_image":"m"}`, false},
		{"infer", func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesInfer() }, `{"model":"m","init_image":"u"}`, false},
		{"extractImageFeature", func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesExtractImageFeature() }, `{"model":"m","imgid":"t1","init_image":"u"}`, false},
		{"samClickMatting", func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesSamClickMatting() }, `{"model":"m","imgid":"t1","sam_step":"s","init_image":"u","point_coords":[[1,1]],"point_labels":[1],"boxes":[0,0,1,1],"orig_im_size":[800,800]}`, false},
		{"samAutoMask", func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesSamAutoMask() }, `{"model":"m","imgid":"t1","sam_step":"s","init_image":"u"}`, false},
		{"changeBg", func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesChangeBg() }, `{"model":"m","init_image":"i","init_mask":"m","size":5}`, true},
		{"color", func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesColor() }, `{"model":"m","init_image":"u"}`, false},
		{"ocr", func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesOcr() }, `{"model":"m","init_image":"u"}`, false},
		{"autoRmWatermark", func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesAutoRmWatermark() }, `{"model":"m","init_image":"u"}`, false},
		{"ocrTable", func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesOcrTable() }, `{"model":"m","init_image":"u"}`, false},
		{"simpleDraw", func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesSimpleDraw() }, `{"model":"m","apply_type":"image"}`, true},
	}
	for _, pc := range pairs {
		t.Run(pc.name+"/pass", func(t *testing.T) {
			tc := newW46Cache()
			m := New(logger, tc).(*middleware)
			w := w12Chain(t, logger, tc.testCache, []gin_core.HandlerFunc{w46Qid, m.InitParam(), pc.getter(m)}, "/w12/echo", pc.body, w12Headers())
			if w.Code != http.StatusOK {
				t.Fatalf("pass code = %d body %s", w.Code, w.Body.String())
			}
			if strings.Contains(w.Body.String(), "1005") {
				t.Fatalf("pass path rejected: %s", w.Body.String())
			}
		})
		t.Run(pc.name+"/bind-fail", func(t *testing.T) {
			tc := newW46Cache()
			m := New(logger, tc).(*middleware)
			w := w12Chain(t, logger, tc.testCache, []gin_core.HandlerFunc{w46Qid, m.InitParam(), pc.getter(m)}, "/w12/echo", `{bad`, w12Headers())
			if w.Code != http.StatusBadRequest {
				t.Fatalf("bind-fail code = %d", w.Code)
			}
			if !strings.Contains(w.Body.String(), "1001") || !strings.Contains(w.Body.String(), "请检查参数类型和必传参数") {
				t.Fatalf("bind-fail body: %s", w.Body.String())
			}
		})
		if pc.v2 {
			continue // V2 拒绝路边界：Lua true 语义已由 TestW12SlidingWindowLimiter 钉扎
		}
		t.Run(pc.name+"/reject", func(t *testing.T) {
			tc := newW46Cache()
			tc.m[w46Status("m")] = "0_0_" + w46FutureTs() // rpm0=0/img0=0 → adjRpm∈[-1e4,0]≤0 恒次数拒绝
			m := New(logger, tc).(*middleware)
			w := w12Chain(t, logger, tc.testCache, []gin_core.HandlerFunc{w46Qid, m.InitParam(), pc.getter(m)}, "/w12/echo", pc.body, w12Headers())
			if w.Code != http.StatusTooManyRequests {
				t.Fatalf("reject code = %d body %s", w.Code, w.Body.String())
			}
			if !strings.Contains(w.Body.String(), "api-key请求次数超出分钟限制") {
				t.Fatalf("reject body: %s", w.Body.String())
			}
		})
	}
}

// TestW46AdsPictureSamplesOverride — AdsPicture 覆盖块：samples:3 使 adjImg<3 判图片拒绝；
// 缺省 samples=1 → 放行（对照：text2img 模板恒 1，samples:3 不影响判定）。
func TestW46AdsPictureSamplesOverride(t *testing.T) {
	logger := zap.NewNop()
	run := func(getter func(*middleware) gin_core.HandlerFunc, body string, seed string) *httptest.ResponseRecorder {
		tc := newW46Cache()
		tc.m[w46Status("m")] = seed
		m := New(logger, tc).(*middleware)
		return w12Chain(t, logger, tc.testCache, []gin_core.HandlerFunc{w46Qid, m.InitParam(), getter(m)}, "/w12/echo", body, w12Headers())
	}
	w := run(func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesAdsPicture() }, `{"model":"m","kw":"k","src":"s","samples":3}`, "10001_0_"+w46FutureTs())
	if w.Code != http.StatusTooManyRequests || !strings.Contains(w.Body.String(), "api-key请求图片数超出分钟限制") {
		t.Fatalf("samples=3 expect image-limit reject, got %d %s", w.Code, w.Body.String())
	}
	w = run(func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImagesAdsPicture() }, `{"model":"m","kw":"k","src":"s"}`, "10001_10001_"+w46FutureTs())
	if w.Code != http.StatusOK || strings.Contains(w.Body.String(), "1005") {
		t.Fatalf("no-samples expect pass, got %d %s", w.Code, w.Body.String())
	}
	w = run(func(m *middleware) gin_core.HandlerFunc { return m.FreqLimitForImages() }, `{"model":"m","style":"cartoon","prompt":"p","samples":3}`, "10001_10001_"+w46FutureTs())
	if w.Code != http.StatusOK || strings.Contains(w.Body.String(), "1005") {
		t.Fatalf("text2img samples must be ignored (constant 1), got %d %s", w.Code, w.Body.String())
	}
}

// TestW46GenerationsDefaults — 默认值块 + Marshal 回填：缺 model 请求以 dall-e-3 进核心
// （拒绝路 statusKey 命中即证），终端读到默认化 body。
func TestW46GenerationsDefaults(t *testing.T) {
	logger := zap.NewNop()
	tc := newW46Cache()
	m := New(logger, tc).(*middleware)
	w := w12Chain(t, logger, tc.testCache, []gin_core.HandlerFunc{w46Qid, m.InitParam(), m.FreqLimitForOpenaiImagesGenerations()}, "/w12/echo", `{"prompt":"p"}`, w12Headers())
	if w.Code != http.StatusOK {
		t.Fatalf("pass code = %d body %s", w.Code, w.Body.String())
	}
	if !strings.Contains(w.Body.String(), "dall-e-3") {
		t.Fatalf("defaulted body not rewritten: %s", w.Body.String())
	}
	// 默认模型进核心：dall-e-3_777_status 预置拒绝 → 429 次数（证明默认值流转）。
	tc2 := newW46Cache()
	tc2.m[w46Status("dall-e-3")] = "0_0_" + w46FutureTs()
	m2 := New(logger, tc2).(*middleware)
	w = w12Chain(t, logger, tc2.testCache, []gin_core.HandlerFunc{w46Qid, m2.InitParam(), m2.FreqLimitForOpenaiImagesGenerations()}, "/w12/echo", `{"prompt":"p"}`, w12Headers())
	if w.Code != http.StatusTooManyRequests || !strings.Contains(w.Body.String(), "api-key请求次数超出分钟限制") {
		t.Fatalf("defaulted-model reject: %d %s", w.Code, w.Body.String())
	}
}

// TestW46AudioSpeechChain — 双串计额：prompt_tokens=rune 数落 context；次数拒绝信封。
func TestW46AudioSpeechChain(t *testing.T) {
	logger := zap.NewNop()
	tc := newW46Cache()
	m := New(logger, tc).(*middleware)
	w := w12ChainHold(t, logger, tc.testCache, []gin_core.HandlerFunc{w46Qid, m.InitParam(), m.FreqLimitForAudioSpeech()}, "/w12/echo", `{"model":"m","input":"你好世界"}`, w12Headers())
	if w.Code != http.StatusOK || strings.Contains(w.Body.String(), "1005") {
		t.Fatalf("pass = %d %s", w.Code, w.Body.String())
	}
	if v, _ := w12Captured.Get("prompt_tokens"); v != 4 {
		t.Fatalf("prompt_tokens = %v (want 4)", v)
	}
	tc2 := newW46Cache()
	tc2.m[w46Status("m")] = "0_0_" + w46FutureTs()
	m2 := New(logger, tc2).(*middleware)
	w = w12Chain(t, logger, tc2.testCache, []gin_core.HandlerFunc{w46Qid, m2.InitParam(), m2.FreqLimitForAudioSpeech()}, "/w12/echo", `{"model":"m","input":"hi"}`, w12Headers())
	if w.Code != http.StatusTooManyRequests || !strings.Contains(w.Body.String(), "api-key请求次数超出分钟限制") {
		t.Fatalf("reject = %d %s", w.Code, w.Body.String())
	}
}

// TestW46ModerationsChain — 空默认模型 + prompt_tokens（Join rune 数）+ token 直返拒绝 +
// RateLimit 覆盖折算（rpm=2/tpm=100 覆盖表：60s 前写 status 0_0 → refill=2/100 → 放行且回写
// rpm 段=1，证明覆盖表进折算）。
func TestW46ModerationsChain(t *testing.T) {
	logger := zap.NewNop()
	// 空默认模型 + Join 计额。
	w46FreshFallback(t, w46KeyInfoPlain)
	tc := newW46Cache()
	m := New(logger, tc).(*middleware)
	w := w12ChainHold(t, logger, tc.testCache, []gin_core.HandlerFunc{w46Qid, m.InitParam(), m.FreqLimitForModerations()}, "/w12/echo", `{"input":["a","bb"]}`, w12Headers())
	if w.Code != http.StatusOK || strings.Contains(w.Body.String(), "1005") {
		t.Fatalf("pass = %d %s", w.Code, w.Body.String())
	}
	if v, _ := w12Captured.Get("model"); v != "360gpt-turbo-riskdetection" {
		t.Fatalf("default model = %v", v)
	}
	if v, _ := w12Captured.Get("prompt_tokens"); v != 3 {
		t.Fatalf("prompt_tokens = %v (want 3)", v)
	}
	// token 直返（adjTpm∈[-1.2e5,0] < promptTokens=3；无日志直返语义）。
	w46FreshFallback(t, w46KeyInfoPlain)
	tc2 := newW46Cache()
	tc2.m[w46Status("mm")] = "9999_0_" + w46FutureTs()
	m2 := New(logger, tc2).(*middleware)
	w = w12Chain(t, logger, tc2.testCache, []gin_core.HandlerFunc{w46Qid, m2.InitParam(), m2.FreqLimitForModerations()}, "/w12/echo", `{"model":"mm","input":["a","bb"]}`, w12Headers())
	if w.Code != http.StatusTooManyRequests || !strings.Contains(w.Body.String(), "api-key请求token数超出分钟限制") {
		t.Fatalf("token reject = %d %s", w.Code, w.Body.String())
	}
	// RateLimit 覆盖折算：60s 前置 status（ts 取 now-60s），覆盖 rpm=2/tpm=100 → 放行且回写 rpm 段=1。
	tc3 := newW46Cache()
	w46FreshFallback(t, `{"statusCode":0,"messages":[],"data":{"org_id":"org-42","basic_authorizations":["test-model"],"model_mapping":{},"rate_limit":[{"model":"mm","rpm":2,"tpm":100}]}}`)
	tc3.m[w46Status("mm")] = "0_0_" + itoaNowMinus60()
	m3 := New(logger, tc3).(*middleware)
	w = w12Chain(t, logger, tc3.testCache, []gin_core.HandlerFunc{w46Qid, m3.InitParam(), m3.FreqLimitForModerations()}, "/w12/echo", `{"model":"mm","input":["a"]}`, w12Headers())
	if w.Code != http.StatusOK || strings.Contains(w.Body.String(), "1005") {
		t.Fatalf("covered pass = %d %s", w.Code, w.Body.String())
	}
	st := tc3.m[w46Status("mm")]
	if !strings.HasPrefix(st, "1_") {
		t.Fatalf("covered status rewrite rpm segment = %q (want prefix 1_, refill from covered rpm=2)", st)
	}
}

// TestW46EvaluateChain — SetNX 拒绝策略（第二次同键请求 429→200 包裹 failed 信封）+
// status 三段回写 + SetNX err → (500,1003) 信封 + needed 判定（token 数超限信封）。
func TestW46EvaluateChain(t *testing.T) {
	logger := zap.NewNop()
	body := `{"dialogue":[{"role":"USER","content":"hi"},{"role":"BOT","content":"hello"}]}`
	// 首请求：SetNX 新键 → status 流 → 放行。
	w46FreshFallback(t, w46KeyInfoPlain)
	tc := newW46Cache()
	m := New(logger, tc).(*middleware)
	w := w12Chain(t, logger, tc.testCache, []gin_core.HandlerFunc{w46Qid, m.InitParam(), m.FreqLimitForEvaluate()}, "/w12/echo", body, w12Headers())
	if w.Code != http.StatusOK || strings.Contains(w.Body.String(), "failed") {
		t.Fatalf("first pass = %d %s", w.Code, w.Body.String())
	}
	if _, ok := tc.m["nx:360gpt-pro_777_flag"]; !ok {
		t.Fatalf("flag key missing: %v", tc.m)
	}
	st, ok := tc.m[w46Status("360gpt-pro")]
	if !ok || len(strings.Split(st, "_")) != 3 {
		t.Fatalf("status write = %q", st)
	}
	// 第二请求：flag 已存在 → SetNX false → 429/1005 → HTTP 200 + failed 信封（evaluate 家族语义）。
	w = w12Chain(t, logger, tc.testCache, []gin_core.HandlerFunc{w46Qid, m.InitParam(), m.FreqLimitForEvaluate()}, "/w12/echo", body, w12Headers())
	if w.Code != http.StatusOK || !strings.Contains(w.Body.String(), "failed") || !strings.Contains(w.Body.String(), "api-key请求次数超出分钟限制") {
		t.Fatalf("setnx-reject = %d %s", w.Code, w.Body.String())
	}
	// SetNX err → (500,1003) → 200 包裹 failed + codeText[1003] 文案。
	w46FreshFallback(t, w46KeyInfoPlain)
	tec := &w46ErrNXCache{w46Cache: newW46Cache()}
	me := New(logger, tec).(*middleware)
	w = w12Chain(t, logger, tec.testCache, []gin_core.HandlerFunc{w46Qid, me.InitParam(), me.FreqLimitForEvaluate()}, "/w12/echo", body, w12Headers())
	if w.Code != http.StatusOK || !strings.Contains(w.Body.String(), "failed") {
		t.Fatalf("setnx-err = %d %s", w.Code, w.Body.String())
	}
	if !strings.Contains(w.Body.String(), codeText1003()) {
		t.Fatalf("setnx-err body missing codeText[1003]: %s", w.Body.String())
	}
	// needed 判定：flag 放行后 status 预置低 tpm → token 拒绝信封（200 包裹）。
	w46FreshFallback(t, w46KeyInfoPlain)
	tc4 := newW46Cache()
	// SetNX 新键（放行本请求）；status 预置 rpm=10001/低 tpm → adjTpm∈[-119999,1] < needed(≥1024)、adjRpm 封顶 100>0 → token 拒绝信封。
	tc4.m[w46Status("360gpt-pro")] = "10001_1_" + w46FutureTs()
	m4 := New(logger, tc4).(*middleware)
	w = w12Chain(t, logger, tc4.testCache, []gin_core.HandlerFunc{w46Qid, m4.InitParam(), m4.FreqLimitForEvaluate()}, "/w12/echo", body, w12Headers())
	if w.Code != http.StatusOK || !strings.Contains(w.Body.String(), "api-key请求token数超出分钟限制") {
		t.Fatalf("token reject = %d %s", w.Code, w.Body.String())
	}
}

// w46ErrNXCache — SetNX 恒 err（evaluate 错误信封路径承载）。
type w46ErrNXCache struct {
	*w46Cache
}

func (c *w46ErrNXCache) SetNX(string, string, time.Duration) (bool, error) {
	return false, strconv.ErrSyntax // 恒 err（承载 evaluate SetNX 错误信封路径）
}

// TestW46ProxyChain — ref_prom 查询透传 / Ref-Prom 头回退 / 双空不置键；LatencyLog
// defer（Wrapper 桩 nil 安全）双出口无 panic。
func TestW46ProxyChain(t *testing.T) {
	logger := zap.NewNop()
	tc := newW46Cache()
	m := New(logger, tc).(*middleware)
	w := w12ChainHold(t, logger, tc.testCache, []gin_core.HandlerFunc{w46Qid, m.InitParam(), m.FreqLimitForProxy()}, "/w12/echo?ref_prom=q9", "", w12Headers())
	if w.Code != http.StatusOK {
		t.Fatalf("code = %d", w.Code)
	}
	if v, _ := w12Captured.Get("model"); v != "q9" {
		t.Fatalf("ref_prom model = %v", v)
	}
	req, _ := http.NewRequest(http.MethodPost, "/w12/echo", nil)
	req.Header.Set("Authorization", "Bearer testkey123")
	req.Header.Set("Ref-Prom", "hdr-m")
	mux2, _ := gin_core.New(logger, gin_core.WithDisablePrometheus())
	var cur *w12HoldGate
	g := mux2.Group("/w12", m.FreqLimitForProxy())
	g.POST("/echo", func(c gin_core.Context) {
		w12Captured = c
		c.JSON(http.StatusOK, map[string]string{})
		cur.park(c)
	})
	cur = newW12HoldGate(t)
	cur.serve(t, mux2, req)
	if v, _ := w12Captured.Get("model"); v != "hdr-m" {
		t.Fatalf("header fallback model = %v", v)
	}
}

// itoaNowMinus60 — 分钟折算实验锚（now-60s 的 unixNano 十进制）。
func itoaNowMinus60() string {
	return strconv.FormatInt(nowUnixNano()-60*1e9, 10)
}

// codeText1003 — code.Text(1003) 观测面。
func codeText1003() string { return code.Text(1003) }

// TestW46ModerationsParamSchema — 外审整改（ModerationsParam schema 忠实恢复）三断言：
// ①原字段名（safety_response_scope）能绑定；②错误字段名（safety_scope）不替代原字段名；
// ③缺失 input 时 binding:"required" 绑定失败（validator.v10 binding tag=gin ShouldBindJSON
// 校验语义；stub mux ShouldBindJSON 为纯解码不含校验器，required 断言在 validator 层落）。
// 依据：GoReSym Types[88722] VA 0x1068320 Reconstructed + FUNC-0xe7c5a0 E1 schema 互证。
func TestW46ModerationsParamSchema(t *testing.T) {
	// ① 原字段名绑定（含 SafetyScope 原名）。
	var p moderations_service.ModerationsParam
	body := `{"model":"mm","input":["x"],"user":"u","scene":"s","security_level":1,"safety_response_scope":[1,2]}`
	if err := json.Unmarshal([]byte(body), &p); err != nil {
		t.Fatalf("bind: %v", err)
	}
	if p.Model != "mm" || len(p.Input) != 1 || p.Input[0] != "x" || p.User != "u" || p.Scene != "s" || p.SecurityLevel == nil || *p.SecurityLevel != 1 {
		t.Fatalf("bind result = %+v", p)
	}
	if !reflect.DeepEqual(p.SafetyScope, []int{1, 2}) {
		t.Fatalf("safety_response_scope = %v (want [1 2])", p.SafetyScope)
	}
	// ② 错误字段名（safety_scope）不替代原字段名绑定。
	var p2 moderations_service.ModerationsParam
	_ = json.Unmarshal([]byte(`{"safety_scope":[9]}`), &p2)
	if p2.SafetyScope != nil {
		t.Fatalf("wrong tag safety_scope bound: %v", p2.SafetyScope)
	}
	// ③ 缺失 input → binding:"required" 绑定失败；在位则通过。
	v := validator.New()
	v.SetTagName("binding")
	var p3 moderations_service.ModerationsParam
	_ = json.Unmarshal([]byte(`{"model":"mm"}`), &p3)
	if err := v.Struct(p3); err == nil {
		t.Fatal("missing input must fail binding:required")
	}
	var p4 moderations_service.ModerationsParam
	_ = json.Unmarshal([]byte(`{"input":["x"]}`), &p4)
	if err := v.Struct(p4); err != nil {
		t.Fatalf("present input must pass binding: %v", err)
	}
}
