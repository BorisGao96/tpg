// middleware_handlers 集成测试 — B42 二次整改轮（w42c）；w42d 三次整改改走真实分发：
// 五链 func1 真实现经 stub mux ServeHTTP 真实 HTTP 请求全链（InitParam→Whitelist→
// FreqLimit→ModelRedirect→ParamValidate→terminal handler），断言路由注册面（method/全路径）
// + 处理结果面（context 键矩阵 / 拒绝信封）。w42d 增补两件 P1 回归：freq_limit_new
// 开关直通分支 + keyInfo.Data.RateLimit 模型覆盖表（rpm/tpm 覆盖）。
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
	"reflect"
	"strconv"
	"strings"
	"testing"
	"time"

	"app/configs"
	"app/internal/pkg/cache"
	"app/internal/pkg/config"
	"app/internal/web/code"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/service/chat_service"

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

// withCnf — 改写 configs 全局 CnfFile 指向测试配置（GetCnf 每调用重读盘）。
func withCnf(t *testing.T, cnf map[string]any) {
	t.Helper()
	path := filepath.Join(t.TempDir(), "w42d-cnf.json")
	b, err := json.Marshal(cnf)
	if err != nil {
		t.Fatalf("marshal cnf: %v", err)
	}
	if err := os.WriteFile(path, b, 0o600); err != nil {
		t.Fatalf("write cnf: %v", err)
	}
	configs.GetConfig().ConfigExt.CnfFile = path
	t.Cleanup(func() { configs.GetConfig().ConfigExt.CnfFile = "/nonexistent-w42d" })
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

// keyInfoJSON — 白名单数据源重锚（S-20261214-009 erratum 修复配套）：test-model 仅在
// rate_limit 在册（rpm/tpm=freq 缺省 30/32 不改频率链行为），basic_authorizations 仅存
// audit-only-model 负用例锚。原载荷 test-model 在 basic_authorizations 与旧实现同错互证
// （假绿）：旧实现下本载荷 HappyPath 将拒绝、新实现放行=修复方向正向直证。
const keyInfoJSON = `{"statusCode":0,"messages":[],"data":{"org_id":"org-42","basic_authorizations":["audit-only-model"],"model_mapping":{},"rate_limit":[{"model":"test-model","rpm":30,"tpm":32}]}}`

// newTestChain — 真实 middleware.New 装配 + 五 getter 注册于真核心 mux RouterGroup；
// 返回（mux 分发面, 组, testCache）。terminal handler 把进入时的 gin_core.Context
// 记入 captured 后按 chatChainGate 挂起（gate 置位时），供 context 键矩阵断言。
func newTestChain(t *testing.T) (gin_core.Mux, gin_core.RouterGroupExt, *testCache) {
	t.Helper()
	logger := zap.NewNop()
	tc := newTestCache()
	tc.m["license_status"] = "1"
	m := New(logger, tc)
	mux, err := gin_core.New(logger, gin_core.WithDisablePrometheus())
	if err != nil {
		t.Fatalf("gin_core.New: %v", err)
	}
	g := mux.Group("/v1/chat", m.InitParam(), m.Whitelist(), m.FreqLimit(), m.ModelRedirect(), m.ParamValidate())
	ext, ok := gin_core.AsExt(g)
	if !ok {
		t.Fatalf("mux.Group must carry the RouterGroupExt augmentation via gin_core.AsExt")
	}
	g.POST("/completions", func(c gin_core.Context) { // terminal handler
		chatChainCaptured = c
		c.JSON(http.StatusOK, map[string]string{"ok": "true", "request_id": c.Request().Header.Get("X-Request-ID")})
		if chatChainGate != nil {
			chatChainGate.park(c)
		}
	})
	routes := ext.RouteTable()
	terminal, ok := routes["POST /v1/chat/completions"]
	if !ok || len(terminal) != 8 { // 引擎级 func1(recover)+func2 + 五组级中间件 + terminal（真核心 gin 组合链，7 同码适配 + 1）
		t.Fatalf("route table = %v", routes)
	}
	for i := 1; i < 7; i++ {
		if reflect.ValueOf(terminal[i]).Pointer() != reflect.ValueOf(terminal[0]).Pointer() {
			t.Fatalf("chain element %d diverges from the group adapter pointer", i)
		}
	}
	if reflect.ValueOf(terminal[7]).Pointer() == reflect.ValueOf(terminal[0]).Pointer() {
		t.Fatalf("terminal handler shares the group adapter pointer")
	}
	if len(ext.Handlers()) != 7 {
		t.Fatalf("group handlers = %d, want 7", len(ext.Handlers()))
	}
	return mux, ext, tc
}

// chatChainCaptured — ServeHTTP 分发链中 terminal handler 捕获的 Context（键矩阵断言面）。
var chatChainCaptured gin_core.Context

var chatChainGate *w12HoldGate

// postChain — 经真核心 mux ServeHTTP 真实分发一次 POST /v1/chat/completions。
func postChain(t *testing.T, mux gin_core.Mux, body string) *httptest.ResponseRecorder {
	t.Helper()
	req, err := http.NewRequest(http.MethodPost, "/v1/chat/completions", strings.NewReader(body))
	if err != nil {
		t.Fatalf("new request: %v", err)
	}
	for k, v := range chatHeaders() {
		req.Header.Set(k, v)
	}
	w := httptest.NewRecorder()
	mux.ServeHTTP(w, req)
	return w
}

func withChatChainHold(t *testing.T) *w12HoldGate {
	t.Helper()
	gate := newW12HoldGate(t)
	chatChainGate = gate
	t.Cleanup(func() { chatChainGate = nil })
	return gate
}

func postChainHold(t *testing.T, gate *w12HoldGate, mux gin_core.Mux, body string) *httptest.ResponseRecorder {
	t.Helper()
	req, err := http.NewRequest(http.MethodPost, "/v1/chat/completions", strings.NewReader(body))
	if err != nil {
		t.Fatalf("new request: %v", err)
	}
	for k, v := range chatHeaders() {
		req.Header.Set(k, v)
	}
	return gate.serve(t, mux, req)
}

// TestChatChainHappyPath — 放行主路径：五中间件全过 + terminal 200 + context 键矩阵。
func TestChatChainHappyPath(t *testing.T) {
	withCnf(t, map[string]any{
		"jianguan_apikey":     map[string]string{"abc": "监管名"},
		"openai_model_config": map[string]map[string]int{"total_tokens": {"test-model": 100}, "prompt_tokens": {"test-model": 50}},
		"model_alias":         map[string]string{"test-model": "test-model-alias"},
	})
	withKeyInfoFallback(t, "aisg-key-42", keyInfoJSON)
	gate := withChatChainHold(t)
	mux, _, _ := newTestChain(t)
	body := `{"model":"test-model","messages":[{"role":"user","content":"hi"}]}`
	w := postChainHold(t, gate, mux, body)

	if w.Code != 200 {
		t.Fatalf("code = %d, want 200: %s", w.Code, w.Body.String())
	}
	var okBody map[string]string
	if err := json.Unmarshal(w.Body.Bytes(), &okBody); err != nil || okBody["ok"] != "true" {
		t.Fatalf("terminal body = %s (%v)", w.Body.String(), err)
	}
	c := chatChainCaptured
	if c == nil {
		t.Fatal("terminal handler not reached")
	}
	// InitParam 键矩阵（asm 10 键）
	for _, k := range []string{"ip", "request_id", "created", "init_time", "path", "api-key", "aisg-api-key", "org", "is_jianguan", "is_private"} {
		if _, ok := c.Get(k); !ok {
			t.Errorf("context key %q missing", k)
		}
	}
	if v, _ := c.Get("ip"); v != "1.2.3.4" { // X-Real-IP 优先
		t.Errorf("ip = %v, want 1.2.3.4", v)
	}
	if v, _ := c.Get("api-key"); v != "testkey123" { // Bearer 剥离
		t.Errorf("api-key = %v", v)
	}
	if v, _ := c.Get("org"); v != 777 { // 360GPT-Organization Atoi
		t.Errorf("org = %v", v)
	}
	if v, ok := c.Get("is_private"); !ok || v != true {
		t.Errorf("is_private = %v, want true", v)
	}
	if c.Request().Header.Get("X-Request-ID") == "" || c.Request().Header.Get("X-Real-IP") != "1.2.3.4" {
		t.Errorf("request headers not normalized: %v", c.Request().Header)
	}
	// Whitelist 键
	if v, _ := c.Get("org_id"); v != "org-42" {
		t.Errorf("org_id = %v", v)
	}
	if v, ok := c.Get("is_open_location_suffix"); ok && v == true {
		t.Errorf("is_open_location_suffix = %v, want false", v)
	}
	// 三 cost 打点 + checkApikeyLimit 打点（freq_limit_new 缺省 false → freqLimitFunc 已走）
	for _, k := range []string{"whitelist_cost", "freq_limit_cost", "model_redirect_cost", "param_validate_cost", "http_req", "model", "app", "location", "current_rpm", "current_tpm", "prompt_tokens", "total_tokens", "default_max_tokens", "completions_param_n"} {
		if _, ok := c.Get(k); !ok {
			t.Errorf("context key %q missing", k)
		}
	}
	if v, _ := c.Get("request_model"); v != "test-model" { // doModelRedirect 快照写点
		t.Errorf("request_model = %v", v)
	}
	// 终态 Body 规范化回写（checkParam Marshal 回写）
	var final map[string]any
	if err := json.NewDecoder(c.Request().Body).Decode(&final); err != nil {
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
	gate := withChatChainHold(t)
	mux, _, _ := newTestChain(t)
	body := `{"model":"test-model","messages":[{"role":"user","content":"hi"}]}`
	w := postChainHold(t, gate, mux, body)
	if w.Code != 200 {
		t.Fatalf("code = %d: %s", w.Code, w.Body.String())
	}
	if v, _ := chatChainCaptured.Get("request_model"); v != "test-model" {
		t.Fatalf("request_model = %v", v)
	}
	// 改写随 Body 复位③传递：终态请求体（ParamValidate 规范化回写）模型名=alias
	var final map[string]any
	if err := json.NewDecoder(chatChainCaptured.Request().Body).Decode(&final); err != nil {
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
	mux, _, _ := newTestChain(t)
	w := postChain(t, mux, `{bad json`)
	if w.Code != 400 {
		t.Fatalf("code = %d, want 400", w.Code)
	}
	var envBody struct {
		Error struct {
			Code    string `json:"code"`
			Message string `json:"message"`
		} `json:"error"`
	}
	if err := json.Unmarshal(w.Body.Bytes(), &envBody); err != nil {
		t.Fatalf("envelope decode: %v (%s)", err, w.Body.String())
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
	mux, _, _ := newTestChain(t)
	w := postChain(t, mux, `{"model":"other-model","messages":[{"role":"user","content":"hi"}]}`)
	if w.Code != 400 {
		t.Fatalf("code = %d, want 400", w.Code)
	}
	if !strings.Contains(w.Body.String(), "model参数对应模型未授权") {
		t.Errorf("body = %s", w.Body.String())
	}
}

// TestChatChainWhitelistSourceRateLimit — 白名单源清单 erratum 修复负用例
// （S-20261214-009）：audit-only-model 仅在 basic_authorizations 在册、rate_limit 缺席
// ——asm 裁决的 Data.RateLimit 白名单下必须拒绝；旧 BasicAuthorizations 实现下本用例
// 假放行（同错互证面），本用例=修复方向反向直证，防假绿回潮。
func TestChatChainWhitelistSourceRateLimit(t *testing.T) {
	withCnf(t, map[string]any{})
	withKeyInfoFallback(t, "aisg-key-42", keyInfoJSON)
	mux, _, _ := newTestChain(t)
	w := postChain(t, mux, `{"model":"audit-only-model","messages":[{"role":"user","content":"hi"}]}`)
	if w.Code != 400 {
		t.Fatalf("code = %d, want 400 (whitelist source = rate_limit only): %s", w.Code, w.Body.String())
	}
	if !strings.Contains(w.Body.String(), "model参数对应模型未授权") {
		t.Errorf("body = %s", w.Body.String())
	}
}

// TestChatChainRateLimitOverride — w42d P1 回归：keyInfo.Data.RateLimit 模型覆盖表——
// rpm=1（tpm 放宽避免 token 预算先触顶）覆盖缺省 (100,120000)：第 1 请求过（rpm 计数=1
// 不越限），第 2 请求 429（计数=2 > rpm=1，0xe46680 段回滚分支）。
func TestChatChainRateLimitOverride(t *testing.T) {
	withCnf(t, map[string]any{})
	withKeyInfoFallback(t, "aisg-key-42", `{"statusCode":0,"messages":[],"data":{"org_id":"org-42","basic_authorizations":["test-model"],"model_mapping":{},"rate_limit":[{"model":"test-model","rpm":1,"tpm":120000}]}}`)
	mux, _, _ := newTestChain(t)
	body := `{"model":"test-model","messages":[{"role":"user","content":"hi"}]}`
	if w := postChain(t, mux, body); w.Code != 200 {
		t.Fatalf("first request code = %d, want 200: %s", w.Code, w.Body.String())
	}
	w := postChain(t, mux, body)
	if w.Code != 429 {
		t.Fatalf("second request code = %d, want 429: %s", w.Code, w.Body.String())
	}
	if !strings.Contains(w.Body.String(), "请求次数超出分钟限制") {
		t.Errorf("body = %s", w.Body.String())
	}
}

// TestChatChainFreqNewSwitch — w42d P1 回归：module_skip_config.freq_limit_new=true →
// checkApikeyLimit 直通分支（0xe4659b 返回 0xc8/0/0）——freqLimitFunc 不执行，
// current_rpm/current_tpm 打点缺席。
func TestChatChainFreqNewSwitch(t *testing.T) {
	withCnf(t, map[string]any{"module_skip_config": map[string]bool{"freq_limit_new": true}})
	withKeyInfoFallback(t, "aisg-key-42", keyInfoJSON)
	gate := withChatChainHold(t)
	mux, _, _ := newTestChain(t)
	body := `{"model":"test-model","messages":[{"role":"user","content":"hi"}]}`
	w := postChainHold(t, gate, mux, body)
	if w.Code != 200 {
		t.Fatalf("code = %d, want 200: %s", w.Code, w.Body.String())
	}
	c := chatChainCaptured
	if _, ok := c.Get("current_rpm"); ok {
		t.Error("current_rpm set, freq_limit_new direct path should skip freqLimitFunc")
	}
	if _, ok := c.Get("current_tpm"); ok {
		t.Error("current_tpm set, freq_limit_new direct path should skip freqLimitFunc")
	}
}

// TestRouteRegistration — 路由表注册面断言（method/全路径，w42d 起键=METHOD+prefix+path）。
func TestRouteRegistration(t *testing.T) {
	withCnf(t, map[string]any{})
	withKeyInfoFallback(t, "aisg-key-42", keyInfoJSON)
	_, g, _ := newTestChain(t)
	routes := g.RouteTable()
	if _, ok := routes["POST /v1/chat/completions"]; !ok {
		t.Fatalf("POST /v1/chat/completions not registered; routes=%v", routes)
	}
	if _, ok := routes["GET /v1/chat/completions"]; ok {
		t.Fatal("GET /v1/chat/completions should not be registered")
	}
}

// TestServeHTTPNotFound — w42d 分发面：未注册路径 404。
func TestServeHTTPNotFound(t *testing.T) {
	withCnf(t, map[string]any{})
	withKeyInfoFallback(t, "aisg-key-42", keyInfoJSON)
	mux, _, _ := newTestChain(t)
	req, err := http.NewRequest(http.MethodPost, "/v1/chat/other", strings.NewReader("{}"))
	if err != nil {
		t.Fatalf("new request: %v", err)
	}
	w := httptest.NewRecorder()
	mux.ServeHTTP(w, req)
	if w.Code != http.StatusNotFound {
		t.Fatalf("code = %d, want 404", w.Code)
	}
}

// TestResolveAppMetadataTagBinding — S-20261215-001 tag 勘误轮：appInfo json tag 必须绑定
// 原始 ELF 键名 appId/externalId/appName（structType desc 0x10096a0 直读）。正向=三字段
// 全绑定（AppId 覆盖 rawApp）；负向=旧错误键名 app_id 族必须不绑定（app 回退 rawApp、
// 外键/应用名落空）——旧实现与旧 tag 互证时负向本会假绿，翻正后即为判别用例。
func TestResolveAppMetadataTagBinding(t *testing.T) {
	tc := newTestCache()
	tc.m["llmsec.cache.app_info:app-pos"] = `{"appId":"appA","externalId":"ext1","appName":"名称A"}`
	app, ext, name := resolveAppMetadata(tc, "app-pos")
	if app != "appA" || ext != "ext1" || name != "名称A" {
		t.Fatalf("positive binding: got (%q,%q,%q), want (appA,ext1,名称A)", app, ext, name)
	}
	// 部分键：AppId 缺席 → rawApp 回退，其余键仍绑定。
	tc.m["llmsec.cache.app_info:app-partial"] = `{"externalId":"ext2","appName":"名称B"}`
	app, ext, name = resolveAppMetadata(tc, "app-partial")
	if app != "app-partial" || ext != "ext2" || name != "名称B" {
		t.Fatalf("partial binding: got (%q,%q,%q), want (app-partial,ext2,名称B)", app, ext, name)
	}
	// 负向：错误键名（旧交付面 app_id 族）不得绑定。
	tc.m["llmsec.cache.app_info:app-neg"] = `{"app_id":"wrong","external_id":"wrong","app_name":"wrong"}`
	app, ext, name = resolveAppMetadata(tc, "app-neg")
	if app != "app-neg" || ext != "" || name != "" {
		t.Fatalf("negative binding: got (%q,%q,%q), want (app-neg,,)", app, ext, name)
	}
	// 空缓存回退五路之一：键缺失 → (rawApp,"","")。
	app, ext, name = resolveAppMetadata(tc, "app-missing")
	if app != "app-missing" || ext != "" || name != "" {
		t.Fatalf("missing-key fallback: got (%q,%q,%q)", app, ext, name)
	}
}

// TestCheckFunctionParamExistNilFunctionPanics — 业主裁决轮（S-20261215-002）：t.Function
// 防御守卫摘除，原始 asm 0xe6595d 语义还原——Tools 元素 Type=="function" 且 Function==nil
// 时解引用 panic，不保留防御分支。正向对照：同名命中 true / 同型异名 false（防仅测
// panic 路径的假覆盖）；防假绿：harness 内临时加回守卫本测试变红（recover()==nil 分支）。
func TestCheckFunctionParamExistNilFunctionPanics(t *testing.T) {
	match := chat_service.CompletionsParam{
		ToolChoice: map[string]any{"type": "function", "function": map[string]any{"name": "n"}},
		Tools:      []openai_model_entity.ToolStruct{{Type: "function", Function: &openai_model_entity.FunctionStruct{Name: "n"}}},
	}
	if !checkFunctionParamExist(match) {
		t.Fatal("same-name function tool must match")
	}
	miss := chat_service.CompletionsParam{
		ToolChoice: map[string]any{"type": "function", "function": map[string]any{"name": "n"}},
		Tools:      []openai_model_entity.ToolStruct{{Type: "function", Function: &openai_model_entity.FunctionStruct{Name: "other"}}},
	}
	if checkFunctionParamExist(miss) {
		t.Fatal("different-name function tool must not match")
	}
	nilFn := chat_service.CompletionsParam{
		ToolChoice: map[string]any{"type": "function", "function": map[string]any{"name": "n"}},
		Tools:      []openai_model_entity.ToolStruct{{Type: "function"}}, // Function nil——原始 0xe6595d 直接解引用
	}
	func() {
		defer func() {
			if recover() == nil {
				t.Fatal("type=function with nil Function must panic (original asm 0xe6595d deref semantics, owner-adjudicated)")
			}
		}()
		checkFunctionParamExist(nilFn)
	}()
}
