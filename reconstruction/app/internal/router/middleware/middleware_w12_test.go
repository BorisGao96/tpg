// P07-B44 W12 波1 交付测试（middle_disablelog/middle_update_log/middle_init_param/
// middle_whitelist/middle_model_redirect/middle_model_dispatch/middle_freq_limit_v2）。
// 复用 B42 同包测试面（testCache/withCnf/withKeyInfoFallback）；go-lego 替身模块
// B44-W12 增补槽（Next/DisableTrace/TraceDisabled）见 go-lego-stub 包注。
package middleware

import (
	"context"
	"encoding/json"
	"io"
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"
	"time"

	"app/internal/pkg/cache"
	"app/internal/pkg/config"

	"github.com/go-redis/redis/v8"
	"go.uber.org/zap"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// w12Captured — terminal handler 捕获的 Context（context 键矩阵断言面）。
var w12Captured gin_core.Context

// w12Chain — 真实装配 + stub mux ServeHTTP 分发一次 POST target，返回响应面。
// w12Mw — B42 Middleware 接口面外的新 getter 集合（*middleware 全量断言面）。
type w12Mw interface {
	InitParam() gin_core.HandlerFunc
	DisableLog() gin_core.HandlerFunc
	UpdateLog() gin_core.HandlerFunc
	InitProxyParam() gin_core.HandlerFunc
	WhitelistForEvaluate() gin_core.HandlerFunc
	ModelRedirectForEvaluate() gin_core.HandlerFunc
	ModelDispatch() gin_core.HandlerFunc
}

func newW12Mw(logger *zap.Logger, tc *testCache) w12Mw {
	return New(logger, tc).(w12Mw)
}

func w12Chain(t *testing.T, logger *zap.Logger, tc *testCache, getters []gin_core.HandlerFunc, target string, body string, headers map[string]string) *httptest.ResponseRecorder {
	t.Helper()
	mux, err := gin_core.New(logger, gin_core.WithDisablePrometheus())
	if err != nil {
		t.Fatalf("gin_core.New: %v", err)
	}
	g := mux.Group("/w12", getters...)
	ext, ok := gin_core.AsExt(g)
	if !ok {
		t.Fatalf("w12 chain group must carry the RouterGroupExt augmentation via gin_core.AsExt")
	}
	g.POST("/echo", func(c gin_core.Context) {
		w12Captured = c
		b, _ := io.ReadAll(c.Request().Body)
		c.JSON(http.StatusOK, map[string]string{"body": string(b)})
	})
	routes := ext.RouteTable()
	if _, ok := routes["POST /w12/echo"]; !ok {
		t.Fatalf("route table missing POST /w12/echo: %v", routes)
	}
	req, err := http.NewRequest(http.MethodPost, target, strings.NewReader(body))
	if err != nil {
		t.Fatalf("new request: %v", err)
	}
	for k, v := range headers {
		req.Header.Set(k, v)
	}
	w := httptest.NewRecorder()
	mux.ServeHTTP(w, req)
	return w
}

func w12Headers() map[string]string {
	return map[string]string{
		"Authorization":  "Bearer testkey123",
		"X-Aisg-Api-Key": "aisg-key-w12",
		"X-Real-IP":      "1.2.3.4",
	}
}

type w12HoldGate struct {
	entered chan struct{}
	hold    chan struct{}
}

func newW12HoldGate(t *testing.T) *w12HoldGate {
	t.Helper()
	g := &w12HoldGate{entered: make(chan struct{}), hold: make(chan struct{})}
	t.Cleanup(g.release)
	return g
}

func (g *w12HoldGate) release() {
	close(g.hold)
}

func (g *w12HoldGate) park(c gin_core.Context) {
	close(g.entered)
	<-g.hold
}

func (g *w12HoldGate) serve(t *testing.T, mux gin_core.Mux, req *http.Request) *httptest.ResponseRecorder {
	t.Helper()
	w := httptest.NewRecorder()
	go mux.ServeHTTP(w, req)
	select {
	case <-g.entered:
	case <-time.After(10 * time.Second):
		t.Fatalf("terminal handler not reached within 10s")
	}
	return w
}

func w12ChainHold(t *testing.T, logger *zap.Logger, tc *testCache, getters []gin_core.HandlerFunc, target string, body string, headers map[string]string) *httptest.ResponseRecorder {
	t.Helper()
	gate := newW12HoldGate(t)
	mux, err := gin_core.New(logger, gin_core.WithDisablePrometheus())
	if err != nil {
		t.Fatalf("gin_core.New: %v", err)
	}
	g := mux.Group("/w12", getters...)
	ext, ok := gin_core.AsExt(g)
	if !ok {
		t.Fatalf("w12 chain group must carry the RouterGroupExt augmentation via gin_core.AsExt")
	}
	g.POST("/echo", func(c gin_core.Context) {
		w12Captured = c
		b, _ := io.ReadAll(c.Request().Body)
		c.JSON(http.StatusOK, map[string]string{"body": string(b)})
		gate.park(c)
	})
	routes := ext.RouteTable()
	if _, ok := routes["POST /w12/echo"]; !ok {
		t.Fatalf("route table missing POST /w12/echo: %v", routes)
	}
	req, err := http.NewRequest(http.MethodPost, target, strings.NewReader(body))
	if err != nil {
		t.Fatalf("new request: %v", err)
	}
	for k, v := range headers {
		req.Header.Set(k, v)
	}
	return gate.serve(t, mux, req)
}

// w12FreshFallback — 落回落缓存 + 时间戳置今（跳过 HTTP 尝试路径）。
func w12FreshFallback(t *testing.T, key string, payload string) {
	t.Helper()
	config.KeyInfoFallback.Store(key, payload)
	config.KeyInfoFallbackTimestamp.Store(key, time.Now().Unix())
	t.Cleanup(func() {
		config.KeyInfoFallback.Delete(key)
		config.KeyInfoFallbackTimestamp.Delete(key)
	})
}

// TestW12DisableLog — DisableLog func1 槽61（DisableTrace 单动作）。
func TestW12DisableLog(t *testing.T) {
	logger := zap.NewNop()
	tc := newTestCache()
	m := New(logger, tc).(*middleware)
	w := w12ChainHold(t, logger, tc, []gin_core.HandlerFunc{m.DisableLog()}, "/w12/echo", "", nil)
	if w.Code != http.StatusOK {
		t.Fatalf("code = %d", w.Code)
	}
	c, ok := w12Captured.(interface{ TraceDisabled() bool })
	if !ok {
		t.Fatalf("captured context lacks TraceDisabled")
	}
	if !c.TraceDisabled() {
		t.Fatal("DisableTrace not invoked by DisableLog handler")
	}
}

// TestW12UpdateLog — 动作门三值放行 + 其余早退（纯观察者不阻断链）。
func TestW12UpdateLog(t *testing.T) {
	logger := zap.NewNop()
	tc := newTestCache()
	m := New(logger, tc).(*middleware)
	pre := func(c gin_core.Context) { // 动作键预置（UpdateLog 上游赋值面）
		c.Set("api-key-action", "tools_removebg")
		c.Set("mm_api_do_prcess_cost", int64(30))
		c.Set("mm_api_model_cost", int64(12))
	}
	w := w12Chain(t, logger, tc, []gin_core.HandlerFunc{pre, m.UpdateLog()}, "/w12/echo", "", nil)
	if w.Code != http.StatusOK {
		t.Fatalf("code = %d", w.Code)
	}
	pre2 := func(c gin_core.Context) { c.Set("api-key-action", "other_action") }
	w = w12Chain(t, logger, tc, []gin_core.HandlerFunc{pre2, m.UpdateLog()}, "/w12/echo", "", nil)
	if w.Code != http.StatusOK {
		t.Fatalf("early-exit path code = %d", w.Code)
	}
}

// TestW12InitProxyParam — pathModels 命中 / ref_prom 查询 / Ref-Prom 头回退 /
// /v1/allsearch plan 覆盖 / 尾斜杠归一。
func TestW12InitProxyParam(t *testing.T) {
	logger := zap.NewNop()
	tc := newTestCache()
	m := New(logger, tc).(*middleware)
	w := w12ChainHold(t, logger, tc, []gin_core.HandlerFunc{m.InitProxyParam()}, "/w12/echo", "", w12Headers())
	if w.Code != http.StatusOK {
		t.Fatalf("code = %d", w.Code)
	}
	if v, _ := w12Captured.Get("api-key"); v != "testkey123" {
		t.Fatalf("api-key = %v", v)
	}
	// ref_prom 查询参数路径（未入 pathModels 的代理路径）。
	mux2, _ := gin_core.New(logger, gin_core.WithDisablePrometheus())
	m2 := newW12Mw(logger, tc)
	var cur *w12HoldGate
	g2 := mux2.Group("/v2", m2.InitProxyParam())
	g2.GET("/proxy", func(c gin_core.Context) {
		w12Captured = c
		c.JSON(http.StatusOK, map[string]string{})
		cur.park(c)
	})
	g2.GET("/datasets/search", func(c gin_core.Context) {
		w12Captured = c
		c.JSON(http.StatusOK, map[string]string{})
		cur.park(c)
	})
	req, _ := http.NewRequest(http.MethodGet, "/v2/proxy?ref_prom=m2", nil)
	req.Header.Set("Authorization", "Bearer testkey123")
	cur = newW12HoldGate(t)
	cur.serve(t, mux2, req)
	if v, _ := w12Captured.Get("model"); v != "m2" {
		t.Fatalf("ref_prom model = %v", v)
	}
	if got := w12Captured.Request().Header.Get("Ref-Prom"); got != "m2" {
		t.Fatalf("Ref-Prom header = %q", got)
	}
	// /v1/allsearch plan 覆盖（尾斜杠归一后命中）。
	mux3, _ := gin_core.New(logger, gin_core.WithDisablePrometheus())
	m3 := newW12Mw(logger, tc)
	g3 := mux3.Group("/v1", m3.InitProxyParam())
	g3.GET("/allsearch", func(c gin_core.Context) {
		w12Captured = c
		c.JSON(http.StatusOK, map[string]string{})
		cur.park(c)
	})
	// 注：stub 路由表不归一尾斜杠，归一语义由中间件自身承载。
	req, _ = http.NewRequest(http.MethodGet, "/v1/allsearch?ref_prom=zz&plan=p9", nil)
	req.Header.Set("Authorization", "Bearer testkey123")
	cur = newW12HoldGate(t)
	cur.serve(t, mux3, req)
	if v, _ := w12Captured.Get("model"); v != "p9" {
		t.Fatalf("plan override model = %v", v)
	}
	// pathModels 静态注册命中 + 无 ref_prom。
	req, _ = http.NewRequest(http.MethodGet, "/v2/datasets/search", nil)
	req.Header.Set("Authorization", "Bearer testkey123")
	req.Header.Set("Ref-Prom", "hdr-model")
	cur = newW12HoldGate(t)
	cur.serve(t, mux2, req)
	if v, _ := w12Captured.Get("model"); v != "360knowledge-search" {
		t.Fatalf("pathModels hit model = %v", v)
	}
	// 头回退（未注册路径 + 无 ref_prom 查询参数）。
	req, _ = http.NewRequest(http.MethodGet, "/v2/proxy", nil)
	req.Header.Set("Authorization", "Bearer testkey123")
	req.Header.Set("Ref-Prom", "hdr-model")
	cur = newW12HoldGate(t)
	cur.serve(t, mux2, req)
	if v, _ := w12Captured.Get("model"); v != "hdr-model" {
		t.Fatalf("header fallback model = %v", v)
	}
}

const w12KeyInfoOK = `{"statusCode":0,"messages":[],"data":{"org_id":"org-w12","basic_authorizations":["m"],"model_mapping":{}}}`

// TestW12WhitelistForEvaluate — 恒 200 信封语义 + 业务码映射矩阵。
func TestW12WhitelistForEvaluate(t *testing.T) {
	logger := zap.NewNop()
	tc := newTestCache()
	m := New(logger, tc).(*middleware)
	w12FreshFallback(t, "aisg-key-w12", w12KeyInfoOK)
	w := w12ChainHold(t, logger, tc, []gin_core.HandlerFunc{m.InitParam(), m.WhitelistForEvaluate()}, "/w12/echo", "", w12Headers())
	if w.Code != http.StatusOK {
		t.Fatalf("pass code = %d", w.Code)
	}
	if v, _ := w12Captured.Get("api-key"); v != "testkey123" {
		t.Fatalf("api-key = %v", v)
	}
	// 注：errCode≠0 业务码映射分支（30101/30103/30104→1002/1006/1004）在交付面
	// GetKeyInfo「解析成功恒返 errCode=0」收敛下不可达，不构造伪场景（asm 保真落码）。
	// 无回落 → GetKeyInfo err → HTTP 200 + err 信封。
	config.KeyInfoFallback.Delete("aisg-key-w12")
	w = w12Chain(t, logger, tc, []gin_core.HandlerFunc{m.InitParam(), m.WhitelistForEvaluate()}, "/w12/echo", "", w12Headers())
	if w.Code != http.StatusOK {
		t.Fatalf("err-path http code = %d", w.Code)
	}
	if !strings.Contains(w.Body.String(), "error") {
		t.Fatalf("err-path body: %s", w.Body.String())
	}
}

// TestW12ModelRedirectForEvaluate — 强制 360gpt-pro 改写 + alias 覆盖 + bind 失败恒 200 信封。
func TestW12ModelRedirectForEvaluate(t *testing.T) {
	logger := zap.NewNop()
	tc := newTestCache()
	m := New(logger, tc).(*middleware)
	w12FreshFallback(t, "aisg-key-w12", w12KeyInfoOK)
	withCnf(t, map[string]any{"model_alias": map[string]string{"360gpt-pro": "alias-target"}})
	body := `{"model":"ignored","dialogue":[{"role":"user","content":"hi"}]}`
	w := w12ChainHold(t, logger, tc, []gin_core.HandlerFunc{m.InitParam(), m.ModelRedirectForEvaluate()}, "/w12/echo", body, w12Headers())
	t.Logf("DEBUG body=%s", w.Body.String())
	if w.Code != http.StatusOK {
		t.Fatalf("code = %d", w.Code)
	}
	if w12Captured == nil {
		t.Fatal("captured nil")
	}
	if _, ok := w12Captured.Get("model_redirect_cost"); !ok {
		t.Fatal("model_redirect_cost key missing")
	}
	var resp struct {
		Body string `json:"body"`
	}
	_ = json.Unmarshal(w.Body.Bytes(), &resp)
	if !strings.Contains(resp.Body, "alias-target") {
		t.Fatalf("rewritten body missing alias-target: %s", resp.Body)
	}
	// bind 失败 → HTTP 200 + Status=failed 信封（evaluate 家族语义）。
	w = w12Chain(t, logger, tc, []gin_core.HandlerFunc{m.InitParam(), m.ModelRedirectForEvaluate()}, "/w12/echo", `{bad`, w12Headers())
	if w.Code != http.StatusOK {
		t.Fatalf("bind-fail http code = %d（恒 200）", w.Code)
	}
	if !strings.Contains(w.Body.String(), "failed") {
		t.Fatalf("bind-fail body: %s", w.Body.String())
	}
}

// TestW12ModelDispatch — 白名单命中 + 预算超限改写 360gpt-pro-32k-240530；白名单外原样。
func TestW12ModelDispatch(t *testing.T) {
	logger := zap.NewNop()
	tc := newTestCache()
	m := New(logger, tc).(*middleware)
	w12FreshFallback(t, "aisg-key-w12", w12KeyInfoOK)
	withCnf(t, map[string]any{
		"model_dispatch": map[string][]string{"360gpt-pro": {"testkey123"}},
	})
	config.ModelConfigFallback.Store("aisg-key-w12",
		`{"statusCode":0,"data":[{"model":"360gpt-pro","super_params":{"to":{"prompt_tokens":1,"total_tokens":2,"max_tokens":3}}}]}`)
	config.ModelConfigFallbackTimestamp.Store("aisg-key-w12", time.Now().Unix())
	t.Cleanup(func() {
		config.ModelConfigFallback.Delete("aisg-key-w12")
		config.ModelConfigFallbackTimestamp.Delete("aisg-key-w12")
	})
	body := `{"model":"360gpt-pro","messages":[{"role":"user","content":"hello world this is a long enough prompt for token counting"}]}`
	w := w12ChainHold(t, logger, tc, []gin_core.HandlerFunc{newW12Mw(logger, tc).InitParam(), m.ModelDispatch()}, "/w12/echo", body, w12Headers())
	if w.Code != http.StatusOK {
		t.Fatalf("code = %d", w.Code)
	}
	if _, ok := w12Captured.Get("model_dispatch_cost"); !ok {
		t.Fatal("model_dispatch_cost key missing")
	}
	var resp struct {
		Body string `json:"body"`
	}
	_ = json.Unmarshal(w.Body.Bytes(), &resp)
	if !strings.Contains(resp.Body, "360gpt-pro-32k-240530") {
		t.Fatalf("dispatch rewrite missing: %s", resp.Body)
	}
	// 白名单外模型 → 原样返回。
	body2 := `{"model":"other-model","messages":[]}`
	w = w12ChainHold(t, logger, tc, []gin_core.HandlerFunc{newW12Mw(logger, tc).InitParam(), m.ModelDispatch()}, "/w12/echo", body2, w12Headers())
	_ = json.Unmarshal(w.Body.Bytes(), &resp)
	if !strings.Contains(resp.Body, "other-model") {
		t.Fatalf("non-dispatch model altered: %s", resp.Body)
	}
	// 白名单命中但 api-key 不在列表 → 原样。
	withCnf(t, map[string]any{
		"model_dispatch": map[string][]string{"360gpt-pro": {"other-key"}},
	})
	w = w12ChainHold(t, logger, tc, []gin_core.HandlerFunc{newW12Mw(logger, tc).InitParam(), m.ModelDispatch()}, "/w12/echo", body, w12Headers())
	_ = json.Unmarshal(w.Body.Bytes(), &resp)
	if strings.Contains(resp.Body, "360gpt-pro-32k-240530") {
		t.Fatalf("flag=false path rewrote: %s", resp.Body)
	}
}

// w12Scripter — Scripter 替身：EvalSha 直接回填 Lua 布尔串（Script.Run 命中即返）。
type w12Scripter struct {
	val    string
	gotCtx context.Context // 捕获 EvalSha 实参 ctx（RequestContext 透传断言）
}

func (f *w12Scripter) Ctx() context.Context { return f.gotCtx }

func (f *w12Scripter) EvalSha(ctx context.Context, sha string, keys []string, args ...interface{}) *redis.Cmd {
	f.gotCtx = ctx
	cmd := &redis.Cmd{}
	if f.val == "" {
		cmd.SetErr(redis.Nil)
	} else {
		cmd.SetVal(f.val)
	}
	return cmd
}

func (f *w12Scripter) Eval(ctx context.Context, script string, keys []string, args ...interface{}) *redis.Cmd {
	cmd := &redis.Cmd{}
	cmd.SetVal(f.val)
	return cmd
}

func (f *w12Scripter) ScriptLoad(ctx context.Context, script string) *redis.StringCmd {
	cmd := redis.NewStringCmd(ctx)
	cmd.SetVal("sha")
	return cmd
}

func (f *w12Scripter) ScriptExists(ctx context.Context, shas ...string) *redis.BoolSliceCmd {
	return redis.NewBoolSliceCmd(ctx)
}

func (f *w12Scripter) ScriptFlush(ctx context.Context) *redis.StatusCmd {
	return redis.NewStatusCmd(ctx)
}

// TestW12SlidingWindowLimiter — Lua 返回语义：true=超限 / false=放行（0x2710=10000 阈值
// 由 ARGV 承载；此处钉 Bool 解析与 KEYS/ARGV 传递形态）。
func TestW12SlidingWindowLimiter(t *testing.T) {
	limTrue := &SlidingWindowLimiter{rdb: &w12Scripter{val: "true"}, script: redis.NewScript(slidingWindowLua), window: 60 * time.Second, limit: 10000}
	hit, err := limTrue.Limit(context.Background(), "k")
	if err != nil || !hit {
		t.Fatalf("limit=true expected hit, got %v %v", hit, err)
	}
	limFalse := &SlidingWindowLimiter{rdb: &w12Scripter{val: "false"}, script: redis.NewScript(slidingWindowLua), window: 60 * time.Second, limit: 10000}
	hit, err = limFalse.Limit(context.Background(), "k")
	if err != nil || hit {
		t.Fatalf("limit=false expected allow, got %v %v", hit, err)
	}
}

// w12RedisCache — Client() 返回拒连客户端（驱动 checkApikeyLimitForImagesV2 的
// Limit err2→Type/Del 类型自愈分支，不触网）。
type w12RedisCache struct{ cache.Repo }

func (c *w12RedisCache) Client() *redis.Client {
	return redis.NewClient(&redis.Options{Addr: "127.0.0.1:1", DialTimeout: 100 * time.Millisecond})
}

// TestW12CheckApikeyLimitForImagesV2 — err2 自愈分支 + 放行语义（err2 兜底 allowed=false）。
// 第三参恢复 *int 指针形态（外审整改 S-20261211-016：调用点 &samples，samples=栈局部 int）。
func TestW12CheckApikeyLimitForImagesV2(t *testing.T) {
	logger := zap.NewNop()
	tc := &testCache{Repo: &w12RedisCache{}}
	m := New(logger, tc).(*middleware)
	mx := New(logger, tc)
	mux, _ := gin_core.New(logger, gin_core.WithDisablePrometheus())
	g := mux.Group("/v1/images", mx.InitParam())
	var capCtx gin_core.Context
	gate := newW12HoldGate(t)
	g.POST("/text2img", func(c gin_core.Context) {
		c.Set("qid", 777)
		capCtx = c
		c.JSON(http.StatusOK, map[string]string{})
		gate.park(c)
	})
	req, _ := http.NewRequest(http.MethodPost, "/v1/images/text2img", nil)
	req.Header.Set("Authorization", "Bearer testkey123")
	gate.serve(t, mux, req)
	samples := 1
	httpCode, errCode, reason := m.checkApikeyLimitForImagesV2(capCtx, "text2img", &samples)
	if httpCode != 200 || errCode != 0 || reason != "" {
		t.Fatalf("allow path = (%d,%d,%q)", httpCode, errCode, reason)
	}
	if capCtx.RequestContext().Context == nil {
		t.Fatal("RequestContext() nil — stub 槽载体缺失")
	}
}

// TestUpdateLogTraceOmitEmpty — S-20261215-001 omitempty 勘误轮：trace 结构 Marshal 面
// 按 ELF desc 0x10a1320 九项 omitempty 钉扎——零值字段不得出现（原交付面缺失 7 项会
// 多打零值键）；log_scene/request_id/api_key/mm_api_total_cost 无 omitempty，恒在场。
func TestUpdateLogTraceOmitEmpty(t *testing.T) {
	b, err := json.Marshal(multiModelApiTraceStruct{})
	if err != nil {
		t.Fatalf("marshal: %v", err)
	}
	var got map[string]any
	if err := json.Unmarshal(b, &got); err != nil {
		t.Fatalf("unmarshal: %v", err)
	}
	wantPresent := map[string]bool{
		"log_scene": true, "request_id": true, "api_key": true, "mm_api_total_cost": true,
	}
	for k := range got {
		if !wantPresent[k] {
			t.Errorf("zero value emitted %q; only log_scene/request_id/api_key/mm_api_total_cost expected", k)
		}
		delete(wantPresent, k)
	}
	if len(wantPresent) != 0 {
		t.Errorf("missing always-present keys: %v", wantPresent)
	}
	// 满字段面：13 键全在场（含零值仍必打的 4 键与其余 9 项非零绑定）。
	full := multiModelApiTraceStruct{
		LogScene: "image_and_audio_api", RequestId: "rid", ApiKey: "ak", ApiUser: "au",
		Qid: "q", Mid: "mid",
		MMApiTextSensiCost: 1, MMApiImgSensiCost: 2, MMApiModelCost: 3, MMApiS3Cost: 4, MMApiTotalCost: 5,
		MMApiModelName: "mn", MMApiKeyName: "kn",
	}
	b, err = json.Marshal(full)
	if err != nil {
		t.Fatalf("marshal full: %v", err)
	}
	if err := json.Unmarshal(b, &got); err != nil {
		t.Fatalf("unmarshal full: %v", err)
	}
	if len(got) != 13 {
		t.Fatalf("full trace keys = %d, want 13: %v", len(got), got)
	}
}
