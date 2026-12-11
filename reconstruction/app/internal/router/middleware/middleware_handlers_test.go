// middleware_handlers 集成测试 — B42 二次整改轮（w42c）：五链 func1 真实现经 gin_core
// stub mux 走真实 HTTP 请求全链（InitParam→Whitelist→FreqLimit→ModelRedirect→
// ParamValidate→terminal handler），断言路由注册面（method/path）+ 请求不因占位崩溃 +
// 处理结果面（context 键矩阵 / 拒绝信封）。
//
// 配置注入面：withCnf 改写 configs 全局 CnfFile（W2 withTraceCnf 先例同形）。
// 白名单远端不可达（getDomain 内网地址）——经 config.KeyInfoFallback 本地回落装载
// （adm repo GetKeyInfo 既有回落语义，repo_result.go:247/0xd1f0b1 直证），离线闭合。
package middleware

import (
	"encoding/json"
	"fmt"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"strconv"
	"strings"
	"testing"
	"time"

	"app/configs"
	"app/internal/pkg/cache"
	"app/internal/pkg/config"
	"app/internal/web/code"

	"go.uber.org/zap"
	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// testCache — cache.Repo 桩（嵌入接口收口，mockCache 先例）；map 承载 Get/Set/ZIncrBy/
// TTL/Expire 五个被测方法。
type testCache struct {
	cache.Repo
	m map[string]string
}

func newTestCache() *testCache { return &testCache{m: map[string]string{}} }

func (t *testCache) Get(key string) (string, error) { return t.m[key], nil }

// ZIncrBy/TTL/Expire — freqLimitFunc 分钟窗三方法（map 计数/恒 -1 TTL 触发 60s Expire 路径）。
func (t *testCache) ZIncrBy(key string, increment float64, member string) (float64, error) {
	mk := key + "|" + member
	prev := 0.0
	if v, ok := t.m["z:"+mk]; ok {
		fmt.Sscanf(v, "%g", &prev)
	}
	prev += increment
	t.m["z:"+mk] = strconv.FormatFloat(prev, 'f', -1, 64)
	return prev, nil
}

func (t *testCache) TTL(key string) (time.Duration, error) {
	if _, ok := t.m["z:"+key+"|"]; !ok {
		return -1, nil // 键不存在 → 驱动 Expire 60s 分支
	}
	return 30 * time.Second, nil
}

func (t *testCache) Expire(key string, _ time.Duration) bool {
	t.m["expire:"+key] = "1"
	return true
}

// testContext — gin_core.Context 测试替身（stub 签名面全实现；ShouldBindJSON=gin JSON
// 绑定语义：整读 Body 解码）。
type testContext struct {
	req     *http.Request
	w       *httptest.ResponseRecorder
	store   map[string]any
	aborted bool
	ip      string
}

func newTestContext(t *testing.T, method, target, body string, headers map[string]string) *testContext {
	t.Helper()
	req, err := http.NewRequest(method, target, strings.NewReader(body))
	if err != nil {
		t.Fatalf("new request: %v", err)
	}
	for k, v := range headers {
		req.Header.Set(k, v)
	}
	return &testContext{req: req, w: httptest.NewRecorder(), store: map[string]any{}, ip: "9.9.9.9"}
}

func (c *testContext) ClientIP() string                    { return c.ip }
func (c *testContext) Copy() gin_core.Context              { return c }
func (c *testContext) Get(key string) (any, bool)          { v, ok := c.store[key]; return v, ok }
func (c *testContext) Header() http.Header                 { return c.req.Header }
func (c *testContext) Path() string                        { return c.req.URL.Path }
func (c *testContext) Request() *http.Request              { return c.req }
func (c *testContext) ResponseWriter() http.ResponseWriter { return c.w }
func (c *testContext) Set(key string, value any)           { c.store[key] = value }
func (c *testContext) Mid() string                         { return "" }
func (c *testContext) JSON(code int, obj any)              { writeJSON(c.w, code, obj) }
func (c *testContext) AbortWithStatusJSON(code int, obj any) {
	c.aborted = true
	writeJSON(c.w, code, obj)
}

func (c *testContext) ShouldBindJSON(obj any) error {
	return json.NewDecoder(c.req.Body).Decode(obj)
}

func writeJSON(w *httptest.ResponseRecorder, code int, obj any) {
	b, _ := json.Marshal(obj)
	w.Header().Set("Content-Type", "application/json; charset=utf-8")
	w.WriteHeader(code)
	w.Write(b)
}

// runChain — gin 顺序链语义：顺序执行，abort 即停（P05 wrapHandlers 语义）。
func runChain(handlers []gin_core.HandlerFunc, c *testContext) {
	for _, h := range handlers {
		h(c)
		if c.aborted {
			return
		}
	}
}

// withCnf — 改写 configs 全局 CnfFile 指向测试配置（GetCnf 每调用重读盘）。
func withCnf(t *testing.T, cnf map[string]any) {
	t.Helper()
	path := filepath.Join(t.TempDir(), "w42c-cnf.json")
	b, err := json.Marshal(cnf)
	if err != nil {
		t.Fatalf("marshal cnf: %v", err)
	}
	if err := os.WriteFile(path, b, 0o600); err != nil {
		t.Fatalf("write cnf: %v", err)
	}
	configs.GetConfig().ConfigExt.CnfFile = path
	t.Cleanup(func() { configs.GetConfig().ConfigExt.CnfFile = "/nonexistent-w42c" })
}

// withKeyInfoFallback — 装载 KeyInfoFallback 回落（aisg key → {"statusCode":0,...}）。
func withKeyInfoFallback(t *testing.T, aisgKey string, payload string) {
	t.Helper()
	config.KeyInfoFallback.Store(aisgKey, payload)
	t.Cleanup(func() { config.KeyInfoFallback.Delete(aisgKey) })
}

// chatHeaders — chat 链请求头（InitParam 消费面 + 白名单 aisg 键）。
func chatHeaders() map[string]string {
	return map[string]string{
		"Authorization":       "Bearer testkey123",
		"X-Aisg-Api-Key":      "aisg-key-42",
		"X-Real-IP":           "1.2.3.4",
		"X-Forwarded-For":     "5.6.7.8",
		"360GPT-Organization": "777",
	}
}

const keyInfoJSON = `{"statusCode":0,"messages":[],"data":{"org_id":"org-42","basic_authorizations":["test-model"],"model_mapping":{}}}`

// newTestChain — 真实 middleware.New 装配 + 五 getter 注册于 stub mux RouterGroup；
// 返回（组, 全链 handlers, testCache）。
func newTestChain(t *testing.T) (*gin_core.RouterGroup, []gin_core.HandlerFunc, *testCache) {
	t.Helper()
	logger := zap.NewNop()
	tc := newTestCache()
	tc.m["license_status"] = "1"
	m := New(logger, tc)
	mux, err := gin_core.New(logger)
	if err != nil {
		t.Fatalf("gin_core.New: %v", err)
	}
	g := mux.Group("/v1/chat", m.InitParam(), m.Whitelist(), m.FreqLimit(), m.ModelRedirect(), m.ParamValidate())
	g.POST("/completions", func(c gin_core.Context) { // terminal handler
		c.JSON(http.StatusOK, map[string]string{"ok": "true", "request_id": c.Request().Header.Get("X-Request-ID")})
	})
	routes := g.RouteTable()
	terminal, ok := routes["POST /completions"]
	if !ok || len(terminal) != 1 {
		t.Fatalf("route table = %v", routes)
	}
	// gin wrapHandlers 语义：组级中间件在前、路由 handler 在后（P05 EV-P05-002）。
	if len(g.Handlers()) != 5 {
		t.Fatalf("group handlers = %d, want 5", len(g.Handlers()))
	}
	handlers := append(append([]gin_core.HandlerFunc{}, g.Handlers()...), terminal...)
	return g, handlers, tc
}

// TestChatChainHappyPath — 放行主路径：五中间件全过 + terminal 200 + context 键矩阵。
func TestChatChainHappyPath(t *testing.T) {
	withCnf(t, map[string]any{
		"jianguan_apikey":     map[string]string{"abc": "监管名"},
		"openai_model_config": map[string]map[string]int{"total_tokens": {"test-model": 100}, "prompt_tokens": {"test-model": 50}},
		"model_alias":         map[string]string{"test-model": "test-model-alias"},
	})
	withKeyInfoFallback(t, "aisg-key-42", keyInfoJSON)
	_, handlers, _ := newTestChain(t)
	body := `{"model":"test-model","messages":[{"role":"user","content":"hi"}]}`
	c := newTestContext(t, http.MethodPost, "/v1/chat/completions", body, chatHeaders())
	runChain(handlers, c)

	if c.aborted {
		t.Fatalf("chain aborted: %d %s", c.w.Code, c.w.Body.String())
	}
	if c.w.Code != 200 {
		t.Fatalf("code = %d, want 200", c.w.Code)
	}
	// InitParam 键矩阵（asm 10 键）
	for _, k := range []string{"ip", "request_id", "created", "init_time", "path", "api-key", "aisg-api-key", "org", "is_jianguan", "is_private"} {
		if _, ok := c.store[k]; !ok {
			t.Errorf("context key %q missing", k)
		}
	}
	if c.store["ip"] != "1.2.3.4" { // X-Real-IP 优先
		t.Errorf("ip = %v, want 1.2.3.4", c.store["ip"])
	}
	if c.store["api-key"] != "testkey123" { // Bearer 剥离
		t.Errorf("api-key = %v", c.store["api-key"])
	}
	if c.store["org"] != 777 { // 360GPT-Organization Atoi
		t.Errorf("org = %v", c.store["org"])
	}
	if v, _ := c.store["is_private"].(bool); !v {
		t.Errorf("is_private = %v, want true", c.store["is_private"])
	}
	if c.req.Header.Get("X-Request-ID") == "" || c.req.Header.Get("X-Real-IP") != "1.2.3.4" {
		t.Errorf("request headers not normalized: %v", c.req.Header)
	}
	// Whitelist 键
	if c.store["org_id"] != "org-42" {
		t.Errorf("org_id = %v", c.store["org_id"])
	}
	if v, _ := c.store["is_open_location_suffix"].(bool); v {
		t.Errorf("is_open_location_suffix = %v, want false", c.store["is_open_location_suffix"])
	}
	// 三 cost 打点 + checkApikeyLimit 打点
	for _, k := range []string{"whitelist_cost", "freq_limit_cost", "model_redirect_cost", "param_validate_cost", "http_req", "model", "app", "location", "current_rpm", "current_tpm", "prompt_tokens", "total_tokens", "default_max_tokens", "completions_param_n"} {
		if _, ok := c.store[k]; !ok {
			t.Errorf("context key %q missing", k)
		}
	}
	if c.store["request_model"] != "test-model" { // doModelRedirect 快照写点
		t.Errorf("request_model = %v", c.store["request_model"])
	}
	// 终态 Body 规范化回写（checkParam Marshal 回写）
	var final map[string]any
	if err := json.NewDecoder(c.req.Body).Decode(&final); err != nil {
		t.Fatalf("final body decode: %v", err)
	}
}

// TestChatChainModelAliasRedirect — 配置级别名重定向（doModelRedirect 改写②）。
func TestChatChainModelAliasRedirect(t *testing.T) {
	withCnf(t, map[string]any{
		"openai_model_config": map[string]map[string]int{"total_tokens": {"alias-target": 100}, "prompt_tokens": {"alias-target": 50}},
		"model_alias":         map[string]string{"test-model": "alias-target"},
	})
	withKeyInfoFallback(t, "aisg-key-42", keyInfoJSON)
	_, handlers, _ := newTestChain(t)
	body := `{"model":"test-model","messages":[{"role":"user","content":"hi"}]}`
	c := newTestContext(t, http.MethodPost, "/v1/chat/completions", body, chatHeaders())
	runChain(handlers, c)
	if c.aborted {
		t.Fatalf("chain aborted: %d %s", c.w.Code, c.w.Body.String())
	}
	if c.store["request_model"] != "test-model" {
		t.Fatalf("request_model = %v", c.store["request_model"])
	}
	// 改写随 Body 复位③传递：终态请求体（ParamValidate 规范化回写）模型名=alias
	var final map[string]any
	if err := json.NewDecoder(c.req.Body).Decode(&final); err != nil {
		t.Fatalf("final body decode: %v", err)
	}
	if final["model"] != "alias-target" {
		t.Errorf("final model = %v, want alias-target", final["model"])
	}
}

// TestChatChainBindReject — 非法 JSON → ModelRedirect bind 失败 → 400 信封中止。
func TestChatChainBindReject(t *testing.T) {
	withCnf(t, map[string]any{})
	withKeyInfoFallback(t, "aisg-key-42", keyInfoJSON)
	_, handlers, _ := newTestChain(t)
	c := newTestContext(t, http.MethodPost, "/v1/chat/completions", `{bad json`, chatHeaders())
	runChain(handlers, c)
	if !c.aborted {
		t.Fatal("chain not aborted on bind failure")
	}
	if c.w.Code != 400 {
		t.Fatalf("code = %d, want 400", c.w.Code)
	}
	var envBody struct {
		Error struct {
			Code    string `json:"code"`
			Message string `json:"message"`
		} `json:"error"`
	}
	if err := json.Unmarshal(c.w.Body.Bytes(), &envBody); err != nil {
		t.Fatalf("envelope decode: %v (%s)", err, c.w.Body.String())
	}
	if envBody.Error.Code != "1001" {
		t.Errorf("code = %q, want 1001", envBody.Error.Code)
	}
	if !strings.HasPrefix(envBody.Error.Message, code.Text(1001)+":") {
		t.Errorf("message = %q, want prefix %q", envBody.Error.Message, code.Text(1001)+":")
	}
}

// TestChatChainModelNotAuthorized — 模型不在授权清单 → checkParam 400 "model参数对应模型未授权"。
func TestChatChainModelNotAuthorized(t *testing.T) {
	withCnf(t, map[string]any{})
	withKeyInfoFallback(t, "aisg-key-42", keyInfoJSON)
	_, handlers, _ := newTestChain(t)
	body := `{"model":"other-model","messages":[{"role":"user","content":"hi"}]}`
	c := newTestContext(t, http.MethodPost, "/v1/chat/completions", body, chatHeaders())
	runChain(handlers, c)
	if !c.aborted || c.w.Code != 400 {
		t.Fatalf("aborted=%v code=%d", c.aborted, c.w.Code)
	}
	if !strings.Contains(c.w.Body.String(), "model参数对应模型未授权") {
		t.Errorf("body = %s", c.w.Body.String())
	}
}

// TestRouteRegistration — 路由表注册面断言（method/path）。
func TestRouteRegistration(t *testing.T) {
	withCnf(t, map[string]any{})
	withKeyInfoFallback(t, "aisg-key-42", keyInfoJSON)
	g, _, _ := newTestChain(t)
	routes := g.RouteTable()
	if _, ok := routes["POST /completions"]; !ok {
		t.Fatalf("POST /completions not registered; routes=%v", routes)
	}
	if _, ok := routes["GET /completions"]; ok {
		t.Fatal("GET /completions should not be registered")
	}
}
