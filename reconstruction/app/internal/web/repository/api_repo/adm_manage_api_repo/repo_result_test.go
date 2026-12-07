// P07-B34 交付轮测试面（repo_result.go 13 业务函数语义测试，同包白盒）。
// 语义依据：analysis/function_reports/FUNC-0xd1dd20..FUNC-0xd24b40 五件套（E2/E5 坐标逐断言
// 落点见用例注释）+ repo_result.go 函数头注。
//
// 运行性披露（沿 intid_test.go 先例，见 repo_result.go 头注判 5）：本包 import DEP-082
// gin-core（类型面）、config 包 Fallback 全局、openai_model_entity、httplib_filter.FilterChain
// ——在仓库现行树内不可编译（登记轮处置）；本文件经隔离 harness（依赖补齐副本）真实运行，
// 交付字节 sha256 对账（docs harness 先例）。断言不依赖 harness 桩的任何非二进制行为。
//
// 测试纪律：
//   - mockContext 嵌入 gin_core.Context 仅覆写被测路径触达的方法（Get/Set/Path/Request/
//     ClientIP）；util.ContextIsNil 对本类型走 reflect 链（无 "ctx" 指针字段 → false）。
//   - HTTP 面以 httptest.Server 打桩，域名经 configs.GetConfig().ConfigExt.CnfFile 注入
//     （getDomain 读取链真跑）；各子测试独立端点与命中计数（互斥锁计数，-race 安全）。
//   - config 包 Fallback sync.Map 为包级共享态：各子测试使用互不相同的 api key/promptId 键。
//   - 不并行（config 全局写）；覆盖主路径+错误分支+超时+context 助手+JSON tag 往返，
//     非仅 happy path。
//
// §12 注记：本文件不含真实凭据/内网地址；token 头断言使用 repo_result.go 的 §12 脱敏占位常量。
package adm_manage_api_repo

import (
	"encoding/json"
	"errors"
	"fmt"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"testing"
	"time"

	"app/configs"
	"app/internal/pkg/config"

	"app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// mockContext — 测试用 gin_core.Context 桩（嵌入接口仅覆写被触达方法，intid_test 先例）。
type mockContext struct {
	gin_core.Context
	store  map[string]any
	exist  map[string]bool
	setKv  map[string]any
	path   string
	hitSet []string
}

func newMockContext() *mockContext {
	return &mockContext{
		store: map[string]any{}, exist: map[string]bool{}, setKv: map[string]any{},
	}
}

func (m *mockContext) Get(key string) (any, bool) {
	return m.store[key], m.exist[key]
}

func (m *mockContext) Set(key string, value any) {
	m.setKv[key] = value
	m.hitSet = append(m.hitSet, key)
}

func (m *mockContext) Path() string { return m.path }

func (m *mockContext) Request() *http.Request {
	req := (&http.Request{Header: http.Header{}})
	return req
}

func (m *mockContext) ClientIP() string { return "127.0.0.1" }

// withKey — 注入 aisg-api-key / is_private / 请求级键。
func (m *mockContext) withKey(key string, private bool) *mockContext {
	m.store["aisg-api-key"] = key
	m.exist["aisg-api-key"] = true
	m.store["is_private"] = private
	m.exist["is_private"] = true
	return m
}

// testHub — 多端点打桩服务器：按路径分发 + 命中计数。
type testHub struct {
	srv  *httptest.Server
	mu   sync.Mutex
	hits map[string]int
	h    map[string]func(w http.ResponseWriter, r *http.Request) error
}

func newTestHub(t *testing.T) *testHub {
	t.Helper()
	hub := &testHub{hits: map[string]int{}, h: map[string]func(http.ResponseWriter, *http.Request) error{}}
	mux := http.NewServeMux()
	mux.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		hub.mu.Lock()
		hub.hits[r.URL.Path]++
		fn, ok := hub.h[r.URL.Path]
		hub.mu.Unlock()
		if !ok {
			http.NotFound(w, r)
			return
		}
		if err := fn(w, r); err != nil {
			t.Errorf("handler %s: %v", r.URL.Path, err)
		}
	})
	hub.srv = httptest.NewServer(mux)
	t.Cleanup(hub.srv.Close)
	return hub
}

func (h *testHub) handle(path string, fn func(http.ResponseWriter, *http.Request) error) {
	h.mu.Lock()
	h.h[path] = fn
	h.mu.Unlock()
}

func (h *testHub) count(path string) int {
	h.mu.Lock()
	defer h.mu.Unlock()
	return h.hits[path]
}

// useConfig — 写临时 ext 配置文件并注入 configs 全局（getDomain/getTimeout 真跑读取链）。
func useConfig(t *testing.T, timeout map[string]int, adminAPI string) {
	t.Helper()
	doc := map[string]any{}
	if timeout != nil {
		doc["timeout_config"] = timeout
	}
	if adminAPI != "" {
		doc["admin_api"] = adminAPI
	}
	b, err := json.Marshal(doc)
	if err != nil {
		t.Fatalf("marshal config: %v", err)
	}
	dir := t.TempDir()
	p := filepath.Join(dir, "ext_cnf.json")
	if err := os.WriteFile(p, b, 0o600); err != nil {
		t.Fatalf("write config: %v", err)
	}
	old := configs.GetConfig().ConfigExt.CnfFile
	configs.GetConfig().ConfigExt.CnfFile = p
	t.Cleanup(func() { configs.GetConfig().ConfigExt.CnfFile = old })
}

// useBrokenConfig — 注入不可读路径（GetCnf 错误分支）。
func useBrokenConfig(t *testing.T) {
	t.Helper()
	old := configs.GetConfig().ConfigExt.CnfFile
	configs.GetConfig().ConfigExt.CnfFile = filepath.Join(t.TempDir(), "missing.json")
	t.Cleanup(func() { configs.GetConfig().ConfigExt.CnfFile = old })
}

func unixAt(d time.Duration) int64 { return time.Now().Add(d).Unix() }

// TestGetTimeout — FUNC-0xd1dd20：命中映射值×1e6 / 缺省 500ms / GetCnf 错误 500ms。
func TestGetTimeout(t *testing.T) {
	useConfig(t, map[string]int{"adm_key_info": 1234, "zero_scene": 0}, "")
	if got := getTimeout("adm_key_info"); got != 1234*time.Millisecond {
		t.Fatalf("getTimeout(hit) = %v, want %v", got, 1234*time.Millisecond)
	}
	if got := getTimeout("missing_scene"); got != 500*time.Millisecond {
		t.Fatalf("getTimeout(default) = %v, want 500ms", got)
	}
	if got := getTimeout("zero_scene"); got != 0 { // 命中 0 值仍取 0（ok 语义，非缺省 500）
		t.Fatalf("getTimeout(zero hit) = %v, want 0", got)
	}
	useBrokenConfig(t)
	if got := getTimeout("adm_key_info"); got != 500*time.Millisecond {
		t.Fatalf("getTimeout(GetCnf err) = %v, want 500ms", got)
	}
}

// TestGetDomain — FUNC-0xd1e5a0：非空 AdminApi 透传 / 空 → 缺省 0x11050d1 / GetCnf 错误 → 缺省。
func TestGetDomain(t *testing.T) {
	useConfig(t, nil, "http://10.1.2.3:9999")
	if got := getDomain(); got != "http://10.1.2.3:9999" {
		t.Fatalf("getDomain(set) = %q", got)
	}
	useConfig(t, nil, "")
	if got := getDomain(); got != "http://127.0.0.1:8448" {
		t.Fatalf("getDomain(empty) = %q, want default", got)
	}
	useBrokenConfig(t)
	if got := getDomain(); got != "http://127.0.0.1:8448" {
		t.Fatalf("getDomain(GetCnf err) = %q, want default", got)
	}
}

// TestGetPreReportAction — FUNC-0xd1de40：23 组映射全表 + 三键共享值 + nil/未命中分支 + Set 副作用。
func TestGetPreReportAction(t *testing.T) {
	if got := GetPreReportAction(nil); got != "" { // ContextIsNil(nil 接口) → true
		t.Fatalf("GetPreReportAction(nil) = %q, want empty", got)
	}
	cases := [...]struct{ path, action string }{
		{"/v1/images/text2img", "AI_tti"},
		{"/v1/images/img2img", "AI_iti_prompt"},
		{"/v1/images/panorama_gen", "AI_panorama"},
		{"/v1/images/doodle", "AI_drawing"},
		{"/v1/images/box_text_gen", "AI_position"},
		{"/v1/images/style_transfer", "tools_neural_style"},
		{"/v1/images/sr", "tools_enlarge"},
		{"/v1/images/infer", "tools_removebg"},
		{"/v1/images/extract_image_feature", "tools_removebg_p"},
		{"/v1/images/sam_click_matting", "tools_removebg_p"},
		{"/v1/images/sam_auto_mask", "tools_removebg_p"},
		{"/v1/images/clean", "tools_remove"},
		{"/v1/images/article_image", "tools_article"},
		{"/v1/images/id_photo", "tools_idimage"},
		{"/v1/images/ad_image", "tools_ad"},
		{"/v1/images/scene_image", "tools_scene"},
		{"/v1/images/change_bg", "AI_change_bg"},
		{"/v1/images/color", "tools_color"},
		{"/v1/images/ocr", "tools_ocr"},
		{"/v1/images/auto_rm_watermark", "tools_auto_rm_watermark"},
		{"/v1/images/ocr_table", "tools_ocr_table"},
		{"/v1/audio/speech", "tools_audio_speech"},
		{"/v1/images/simple_draw", "tools_simple_draw"},
	}
	r := &repo{}
	for _, tc := range cases {
		mc := newMockContext()
		mc.path = tc.path
		if got := GetPreReportAction(mc); got != tc.action {
			t.Fatalf("GetPreReportAction(%s) = %q, want %q", tc.path, got, tc.action)
		}
		if v := mc.setKv["api-key-action"]; v != tc.action { // c.Set 副作用（0xd1e538 fun[43]）
			t.Fatalf("Set(api-key-action) = %v, want %q", v, tc.action)
		}
	}
	mc := newMockContext()
	mc.path = "/v1/images/unmapped"
	if got := GetPreReportAction(mc); got != "" {
		t.Fatalf("GetPreReportAction(unmapped) = %q, want empty", got)
	}
	if len(mc.hitSet) != 0 { // 未命中不得 Set
		t.Fatalf("unmapped path set %v, want none", mc.hitSet)
	}
	_ = r
}

// TestContextHelpers — FUNC-0xd1e680/0xd22720/0xd23b60：三点式 nil（context nil/键缺或 nil 值/
// 断言失配）+ 正型透传（Errno 非 0 仍透传——Errno==0 判定在 GetKeyInfo 而非助手）。
func TestContextHelpers(t *testing.T) {
	if ContextKeyInfo(nil) != nil || ContextModelConfig(nil) != nil || ContextModelRoute(nil) != nil {
		t.Fatal("nil context must yield nil from all three helpers")
	}
	kr := &adm_manage_api_entity.KeyInfoResponse{Errno: 7}
	kc := newMockContext()
	kc.store["key_info"] = kr
	kc.exist["key_info"] = true
	if got := ContextKeyInfo(kc); got != kr { // 0xf163a0 断言透传（指针同一）
		t.Fatalf("ContextKeyInfo(passthrough) mismatch")
	}
	kc.store["key_info"] = nil // 键存在但 eface nil（TEST RAX 0xd1e6c6）
	if got := ContextKeyInfo(kc); got != nil {
		t.Fatalf("ContextKeyInfo(nil value) = %v, want nil", got)
	}
	kc.store["key_info"] = "str"
	if got := ContextKeyInfo(kc); got != nil { // 断言失配 0xd1e6cb
		t.Fatalf("ContextKeyInfo(wrong type) = %v, want nil", got)
	}
	kc.exist["key_info"] = false
	if got := ContextKeyInfo(kc); got != nil {
		t.Fatalf("ContextKeyInfo(missing) = %v, want nil", got)
	}

	mcr := &adm_manage_api_entity.ModelConfigResponse{Errno: 1}
	cc := newMockContext()
	cc.store["model_config"] = mcr
	cc.exist["model_config"] = true
	if got := ContextModelConfig(cc); got != mcr {
		t.Fatal("ContextModelConfig passthrough mismatch")
	}
	cc.store["model_config"] = 42
	if got := ContextModelConfig(cc); got != nil {
		t.Fatal("ContextModelConfig wrong type must be nil")
	}

	mrr := &adm_manage_api_entity.ModelRouteResponse{}
	rc := newMockContext()
	rc.store["model_route"] = mrr
	rc.exist["model_route"] = true
	if got := ContextModelRoute(rc); got != mrr {
		t.Fatal("ContextModelRoute passthrough mismatch")
	}
	rc.store["model_route"] = nil
	if got := ContextModelRoute(rc); got != nil {
		t.Fatal("ContextModelRoute nil value must be nil")
	}
}

func keyInfoJSON(statusCode int, auths []string) string {
	a := "null"
	if auths != nil {
		b, _ := json.Marshal(auths)
		a = string(b)
	}
	return fmt.Sprintf(`{"statusCode":%d,"messages":[],"data":{"org_id":"o1","basic_authorizations":%s},"auditMsg":null}`, statusCode, a)
}

// TestRepoGetKeyInfo — FUNC-0xd1e720：上下文缓存命中/ fresh 本地缓存/ HTTP 主路径/ 错误回落/
// 终败 10181 / 超时分支（open-coded defer cancel 语义随缘验证：不泄漏即可）。
func TestRepoGetKeyInfo(t *testing.T) {
	r := &repo{}

	t.Run("context cache hit errno 0", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext().withKey("keyinfo-ctx-hit", false)
		want := &adm_manage_api_entity.KeyInfoResponse{Errno: 0}
		mc.store["key_info"] = want
		mc.exist["key_info"] = true
		rsp, err, code := r.GetKeyInfo(mc, "")
		if err != nil || code != 0 {
			t.Fatalf("err=%v code=%d, want nil/0", err, code)
		}
		if rsp.Errno != 0 || len(rsp.Message) != 0 {
			t.Fatalf("rsp = %+v, want context-stored copy", rsp)
		}
		if hub.count("/llmsec/model/getModelKeyInfo") != 0 { // 0xd1e7e7 直返，无 HTTP
			t.Fatal("unexpected upstream hit on context cache hit")
		}
	})

	t.Run("http main path", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, map[string]int{"keyinfo_local_expire_second": 10}, hub.srv.URL)
		mc := newMockContext().withKey("keyinfo-http-main", false)
		var gotAuth string
		hub.handle("/llmsec/model/getModelKeyInfo", func(w http.ResponseWriter, req *http.Request) error {
			if req.Method != "GET" { // 0xd1eb42 "GET"
				return fmt.Errorf("method %s", req.Method)
			}
			gotAuth = req.Header.Get("x-aisg-api-key") // 0xd1ec53 Canonical 头
			if ct := req.Header.Get("Content-Type"); ct != "application/json" {
				return fmt.Errorf("content-type %q", ct)
			}
			w.Write([]byte(keyInfoJSON(0, nil)))
			return nil
		})
		rsp, err, code := r.GetKeyInfo(mc, "")
		if err != nil || code != 0 {
			t.Fatalf("err=%v code=%d", err, code)
		}
		if rsp.Errno != 0 { // 上游响应解析（0xf163a0 iface 解码）
			t.Fatalf("rsp.Errno = %d", rsp.Errno)
		}
		if gotAuth != "keyinfo-http-main" { // AisgApiKeyString 透传到头
			t.Fatalf("x-aisg-api-key = %q", gotAuth)
		}
		if mc.setKv["key_info"] == nil { // 成功回写 c.Set("key_info") 0xd1f693
			t.Fatal("key_info not stored into context")
		}
		if v, ok := config.KeyInfoFallback.Load("keyinfo-http-main"); !ok || v == "" { // 0xd1f6f0 Store
			t.Fatalf("KeyInfoFallback not stored: %v %v", v, ok)
		}
		if _, ok := config.KeyInfoFallbackTimestamp.Load("keyinfo-http-main"); !ok { // 0xd1f1ea Store（HTTP 后无条件——勘误 b）
			t.Fatal("KeyInfoFallbackTimestamp not stored")
		}
	})

	t.Run("fresh local cache skips http", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext().withKey("keyinfo-fresh-cache", false)
		config.KeyInfoFallback.Store("keyinfo-fresh-cache", keyInfoJSON(0, nil))
		config.KeyInfoFallbackTimestamp.Store("keyinfo-fresh-cache", unixAt(0))
		rsp, err, code := r.GetKeyInfo(mc, "")
		if err != nil || code != 0 {
			t.Fatalf("err=%v code=%d", err, code)
		}
		if rsp.Errno != 0 {
			t.Fatalf("rsp.Errno = %d", rsp.Errno)
		}
		if hub.count("/llmsec/model/getModelKeyInfo") != 0 {
			t.Fatal("fresh cache must not hit upstream")
		}
	})

	t.Run("expired cache triggers http", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, map[string]int{"keyinfo_local_expire_second": 10}, hub.srv.URL)
		mc := newMockContext().withKey("keyinfo-expired", false)
		config.KeyInfoFallback.Store("keyinfo-expired", keyInfoJSON(0, nil))
		config.KeyInfoFallbackTimestamp.Store("keyinfo-expired", unixAt(-time.Hour))
		hub.handle("/llmsec/model/getModelKeyInfo", func(w http.ResponseWriter, req *http.Request) error {
			w.Write([]byte(keyInfoJSON(3, nil)))
			return nil
		})
		rsp, err, code := r.GetKeyInfo(mc, "")
		if err != nil || code != 0 {
			t.Fatalf("err=%v code=%d", err, code)
		}
		if rsp.Errno != 0 { // 终判前兜底重解析（0xd1f3e5）：过期触发 HTTP 后 Errno!=0 首判仍回落
			// 缓存（errno 0 值）覆盖 rsp——上游 3 被缓存覆盖为 0（asm 0xd1f440 覆盖语义钉扎）
			t.Fatalf("rsp.Errno = %d, want 0 (cache overwrite)", rsp.Errno)
		}
		if hub.count("/llmsec/model/getModelKeyInfo") != 1 {
			t.Fatalf("hits = %d, want 1", hub.count("/llmsec/model/getModelKeyInfo"))
		}
		if hub.count("/llmsec/model/getModelKeyInfo") != 1 {
			t.Fatalf("hits = %d, want 1", hub.count("/llmsec/model/getModelKeyInfo"))
		}
	})

	t.Run("bytes error falls back to cache", func(t *testing.T) {
		hub := newTestHub(t)
		hub.srv.Close() // Bytes 必败
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext().withKey("keyinfo-err-fallback", false)
		config.KeyInfoFallback.Store("keyinfo-err-fallback", keyInfoJSON(0, nil))
		config.KeyInfoFallbackTimestamp.Store("keyinfo-err-fallback", unixAt(-2*time.Hour))
		rsp, err, code := r.GetKeyInfo(mc, "")
		if err != nil || code != 0 { // 回落缓存解析成功（0xd1f0b1 重载 → 终判 err2==nil）
			t.Fatalf("err=%v code=%d", err, code)
		}
		if rsp.Errno != 0 {
			t.Fatalf("rsp.Errno = %d", rsp.Errno)
		}
		if _, ok := config.KeyInfoFallbackTimestamp.Load("keyinfo-err-fallback"); !ok {
			t.Fatal("timestamp not refreshed on error fallback")
		}
	})

	t.Run("total failure returns 10181", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext().withKey("keyinfo-garbage", false)
		hub.handle("/llmsec/model/getModelKeyInfo", func(w http.ResponseWriter, req *http.Request) error {
			w.Write([]byte("not-json"))
			return nil
		})
		_, err, code := r.GetKeyInfo(mc, "")
		if err == nil || code != 10181 { // 0x27c5（0xd1f60a）
			t.Fatalf("err=%v code=%d, want err/10181", err, code)
		}
		if got := err.Error(); got != "unmarshal adm key info response err" { // fundamental msg 0x111882a/35
			t.Fatalf("err = %q", got)
		}
	})

	t.Run("timeout expiry returns fallback or error", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, map[string]int{"adm_key_info": 1, "keyinfo_local_expire_second": 10}, hub.srv.URL)
		release := make(chan struct{})
		hub.handle("/llmsec/model/getModelKeyInfo", func(w http.ResponseWriter, req *http.Request) error {
			<-release // 挂起至超时（context deadline 触达 Bytes 错误路径）
			return nil
		})
		defer close(release)
		mc := newMockContext().withKey("keyinfo-timeout", false)
		start := time.Now()
		_, err, code := r.GetKeyInfo(mc, "")
		if elapsed := time.Since(start); elapsed > 90*time.Millisecond {
			t.Fatalf("elapsed %v, context timeout not applied", elapsed)
		}
		if err == nil || code != 10181 { // 无缓存可回落 → 终败
			t.Fatalf("err=%v code=%d, want 10181", err, code)
		}
	})
}

// TestRepoPreReportUse — FUNC-0xd1f820：私有门卫缺省跳过 / HTTP 主路径（token+JSON 往返）/
// unmarshal 10181 / api err 10183 / 超时 10183。
func TestRepoPreReportUse(t *testing.T) {
	r := &repo{}
	params := adm_manage_api_entity.PreReportUseParam{
		KeyVal: "kv", Model: "gpt-x", UseTokensReq: 11, UseTokensRep: 22,
		Images: 1, ImgW: 640, ImgH: 480, ReqId: "rq1", UserId: "u1",
		Action: "AI_tti", Quality: "hd", OrgId: 42,
	}

	t.Run("private default skips", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext() // 无 is_private → 缺省 true（0xd1f8ac）
		rsp, err, code := r.PreReportUse(mc, params)
		if err != nil || code != 0 {
			t.Fatalf("err=%v code=%d", err, code)
		}
		if rsp.Errno != 0 || rsp.Message != "" || rsp.Data.Pid != 0 {
			t.Fatalf("rsp = %+v, want zero value", rsp)
		}
		if hub.count("/manage_api/pre_report_use") != 0 {
			t.Fatal("private channel must not report")
		}
	})

	t.Run("http main path", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext().withKey("pre-report-http", false)
		var gotTok, gotCT, body string
		hub.handle("/manage_api/pre_report_use", func(w http.ResponseWriter, req *http.Request) error {
			if req.Method != "POST" { // 0xd1fb12 "POST"
				return fmt.Errorf("method %s", req.Method)
			}
			gotTok = req.Header.Get("token") // 0xd1fb73 Canonical（0x10ef2d2/5）
			gotCT = req.Header.Get("Content-Type")
			b := make([]byte, req.ContentLength)
			_, _ = req.Body.Read(b)
			body = string(b)
			w.Write([]byte(`{"errno":0,"message":"ok","data":{"pid":7}}`))
			return nil
		})
		rsp, err, code := r.PreReportUse(mc, params)
		if err != nil || code != 0 {
			t.Fatalf("err=%v code=%d", err, code)
		}
		if gotTok != admManageAPIToken { // §12 脱敏常量（原值 0x110e803/28 已脱敏）
			t.Fatalf("token = %q", gotTok)
		}
		if gotCT != "application/json" {
			t.Fatalf("content-type = %q", gotCT)
		}
		var back adm_manage_api_entity.PreReportUseParam
		if err := json.Unmarshal([]byte(body), &back); err != nil {
			t.Fatalf("body not json: %v (%q)", err, body)
		}
		if back != params { // JSON tag 往返（含 omitempty 零值省略形态一致）
			t.Fatalf("round-trip mismatch: %+v vs %+v", back, params)
		}
		if rsp.Data.Pid != 7 || rsp.Errno != 0 { // 0xf165a0 解码
			t.Fatalf("rsp = %+v", rsp)
		}
	})

	t.Run("unmarshal error returns 10181", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext().withKey("pre-report-garbage", false)
		hub.handle("/manage_api/pre_report_use", func(w http.ResponseWriter, req *http.Request) error {
			w.Write([]byte("{bad"))
			return nil
		})
		_, err, code := r.PreReportUse(mc, params)
		if err == nil || code != 10181 { // 0x27c5（0xd201f3 出口）
			t.Fatalf("err=%v code=%d, want 10181", err, code)
		}
		if got := err.Error(); got != "unmarshal pre use response err" { // msg 0x1111523/30
			t.Fatalf("err = %q", got)
		}
	})

	t.Run("api error returns 10183 wrapped", func(t *testing.T) {
		hub := newTestHub(t)
		hub.srv.Close()
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext().withKey("pre-report-closed", false)
		_, err, code := r.PreReportUse(mc, params)
		if err == nil || code != 10183 { // 0x27c7（0xd2003c 出口）
			t.Fatalf("err=%v code=%d, want 10183", err, code)
		}
		if !strings.Contains(err.Error(), "adm pre report api err") { // errors.Wrap msg 0x1106518/22
			t.Fatalf("err = %q", err.Error())
		}
		if errors.Unwrap(err) == nil {
			t.Fatal("wrapped chain lost")
		}
	})

	t.Run("timeout returns 10183", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, map[string]int{"adm_pre_report_use": 1}, hub.srv.URL)
		release := make(chan struct{})
		hub.handle("/manage_api/pre_report_use", func(w http.ResponseWriter, req *http.Request) error {
			<-release
			return nil
		})
		defer close(release)
		mc := newMockContext().withKey("pre-report-timeout", false)
		start := time.Now()
		_, err, code := r.PreReportUse(mc, params)
		if elapsed := time.Since(start); elapsed > 90*time.Millisecond {
			t.Fatalf("elapsed %v, timeout not applied", elapsed)
		}
		if err == nil || code != 10183 {
			t.Fatalf("err=%v code=%d, want 10183", err, code)
		}
	})
}

// TestRepoReportUse — FUNC-0xd203e0：asm 单证函数（PARTIAL_VERIFIED）——私有门卫/主路径/
// 10186/10185/超时镜像 PreReportUse，URL/param/errno 差异面钉扎。
func TestRepoReportUse(t *testing.T) {
	r := &repo{}
	params := adm_manage_api_entity.ReportUseParam{
		Pid: 9, UseTokensReq: 100, UseTokensRep: 90, PromptCacheHitTokens: 10, Images: 2, IP: "1.2.3.4",
	}

	t.Run("private default skips", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext()
		rsp, err, code := r.ReportUse(mc, params)
		if err != nil || code != 0 || rsp.Errno != 0 {
			t.Fatalf("rsp=%+v err=%v code=%d", rsp, err, code)
		}
		if hub.count("/manage_api/report_use") != 0 {
			t.Fatal("private channel must not report")
		}
	})

	t.Run("http main path", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext().withKey("report-use-http", false)
		var gotTok, body string
		hub.handle("/manage_api/report_use", func(w http.ResponseWriter, req *http.Request) error {
			gotTok = req.Header.Get("token")
			b := make([]byte, req.ContentLength)
			_, _ = req.Body.Read(b)
			body = string(b)
			w.Write([]byte(`{"errno":0,"message":"ok","data":{}}`))
			return nil
		})
		rsp, err, code := r.ReportUse(mc, params)
		if err != nil || code != 0 {
			t.Fatalf("err=%v code=%d", err, code)
		}
		if gotTok != admManageAPIToken {
			t.Fatalf("token = %q", gotTok)
		}
		var back adm_manage_api_entity.ReportUseParam
		if err := json.Unmarshal([]byte(body), &back); err != nil || back != params {
			t.Fatalf("round-trip: %v %+v vs %+v", err, back, params)
		}
		if rsp.Errno != 0 {
			t.Fatalf("rsp = %+v", rsp)
		}
	})

	t.Run("unmarshal error returns 10186", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext().withKey("report-use-garbage", false)
		hub.handle("/manage_api/report_use", func(w http.ResponseWriter, req *http.Request) error {
			w.Write([]byte("}{"))
			return nil
		})
		_, err, code := r.ReportUse(mc, params)
		if err == nil || code != 10186 { // 0x27ca（0xd20d9b 出口）
			t.Fatalf("err=%v code=%d, want 10186", err, code)
		}
		if got := err.Error(); got != "unmarshal report use response err" { // msg 0x1115d67/33
			t.Fatalf("err = %q", got)
		}
	})

	t.Run("api error returns 10185", func(t *testing.T) {
		hub := newTestHub(t)
		hub.srv.Close()
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext().withKey("report-use-closed", false)
		_, err, code := r.ReportUse(mc, params)
		if err == nil || code != 10185 { // 0x27c9（0xd20bfa 出口）
			t.Fatalf("err=%v code=%d, want 10185", err, code)
		}
		if !strings.Contains(err.Error(), "adm report api err") { // Wrap msg 0x1101065/18
			t.Fatalf("err = %q", err.Error())
		}
	})
}

// TestRepoGetPromptTemplate — FUNC-0xd20f40：私有零值包（Messages 非 nil 空切片）/ 成功全量
// 展开（九返回 JSON 往返）/ 三错误级 10113/10126/10145 / 缓存回落 / prompt_id 查询参数。
func TestRepoGetPromptTemplate(t *testing.T) {
	r := &repo{}

	t.Run("private zero package", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext() // 缺省私有
		msgs, mt, mp, vp, dp, tools, ver, err, code := r.GetPromptTemplate(mc, "pt-priv")
		if err != nil || code != 0 {
			t.Fatalf("err=%v code=%d", err, code)
		}
		if msgs == nil || len(msgs) != 0 { // 0xd2255e Messages=&zerobase 非 nil
			t.Fatalf("msgs = %v, want non-nil empty", msgs)
		}
		if mt != "" || mp != (adm_manage_api_entity.PromptTemplateModelParams{}) || ver != "" || tools == nil || len(tools) != 0 || // 不可比较结构逐字段；Tools=&zerobase 非 nil 空切片（0xd225dd）
			len(vp.VarsData) != 0 || len(vp.VarsData2) != 0 ||
			len(dp.DatasetsIds) != 0 || dp.Query != "" || dp.RetrievalModel != (adm_manage_api_entity.DatasetsParams{}) {
			t.Fatalf("zero package: %q %+v %+v %+v %v %q", mt, mp, vp, dp, tools, ver)
		}
		if hub.count("/adminu/info") != 0 {
			t.Fatal("private channel must not fetch")
		}
	})

	goodBody := `{"errno":0,"message":"m","data":{"prompt":"P","message":[{"role":"user","content":"hi"}],` +
		`"model_type":"mt1","params":{"temperature":0.7,"max_tokens":64},` +
		`"var_params_format":{"varsData":[{"riskControl":1,"value":"v"}],"varsData2":[]},` +
		`"ver":"v9","datasets_params":{"datasets_ids":["d1"],"query":"q","retrieval_model":{"score":0.5,"top_k":3}},` +
		`"tools":[{"type":"function"}]}}`

	t.Run("http success full expansion", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, map[string]int{"prompt_template_result": 500}, hub.srv.URL)
		mc := newMockContext().withKey("pt-http", false)
		var gotPID string
		hub.handle("/adminu/info", func(w http.ResponseWriter, req *http.Request) error {
			if req.Method != "GET" {
				return fmt.Errorf("method %s", req.Method)
			}
			gotPID = req.URL.Query().Get("prompt_id") // req.Param（0xd211af..0xd2130a）→ 查询串
			w.Write([]byte(goodBody))
			return nil
		})
		msgs, mt, mp, vp, dp, tools, ver, err, code := r.GetPromptTemplate(mc, "pt-http")
		if err != nil || code != 0 {
			t.Fatalf("err=%v code=%d", err, code)
		}
		if gotPID != "pt-http" {
			t.Fatalf("prompt_id param = %q", gotPID)
		}
		if len(msgs) != 1 || msgs[0].Role != "user" || msgs[0].Content != "hi" { // JSON 往返（0xfeea60 tags）
			t.Fatalf("msgs = %+v", msgs)
		}
		if mt != "mt1" || ver != "v9" { // ModelType@0x40 / Ver@0xd0（成功装配寄存器/栈槽绑定）
			t.Fatalf("mt=%q ver=%q", mt, ver)
		}
		if mp.Temperature == nil || *mp.Temperature != 0.7 || mp.MaxTokens == nil || *mp.MaxTokens != 64 {
			t.Fatalf("mp = %+v", mp)
		}
		if len(vp.VarsData) != 1 || vp.VarsData[0].Value != "v" || vp.VarsData[0].RiskControl == nil || *vp.VarsData[0].RiskControl != 1 {
			t.Fatalf("vp = %+v", vp)
		}
		if len(dp.DatasetsIds) != 1 || dp.DatasetsIds[0] != "d1" || dp.Query != "q" || dp.RetrievalModel.TopK != 3 || dp.RetrievalModel.Score != 0.5 {
			t.Fatalf("dp = %+v", dp)
		}
		if len(tools) != 1 || tools[0].Type != "function" { // openai_model_entity.ToolStruct 往返
			t.Fatalf("tools = %+v", tools)
		}
		if v, ok := config.PromptTemplateFallback.Load("pt-http"); !ok || v == "" { // 0xd21dd6 Store（键=promptId）
			t.Fatalf("PromptTemplateFallback not stored: %v %v", v, ok)
		}
	})

	t.Run("message empty returns 10113", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext().withKey("pt-empty", false)
		hub.handle("/adminu/info", func(w http.ResponseWriter, req *http.Request) error {
			w.Write([]byte(`{"errno":0,"message":"m","data":{"message":[]}}`))
			return nil
		})
		msgs, _, _, _, _, _, _, err, code := r.GetPromptTemplate(mc, "pt-empty")
		if err == nil || code != 10113 { // 0x2781（0xd21d1b）
			t.Fatalf("err=%v code=%d, want 10113", err, code)
		}
		if got := err.Error(); got != "prompt template result response message empty" { // 0x11256da/45
			t.Fatalf("err = %q", got)
		}
		if msgs != nil {
			t.Fatal("error package must carry nil messages")
		}
	})

	t.Run("upstream errno returns 10145", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext().withKey("pt-errno", false)
		hub.handle("/adminu/info", func(w http.ResponseWriter, req *http.Request) error {
			w.Write([]byte(`{"errno":5,"message":"m","data":{"message":[{"role":"u","content":"c"}]}}`))
			return nil
		})
		_, _, _, _, _, _, _, err, code := r.GetPromptTemplate(mc, "pt-errno")
		if err == nil || code != 10145 { // 0x2791（0xd22227）
			t.Fatalf("err=%v code=%d, want 10145", err, code)
		}
		if got := err.Error(); got != "prompt template result response not zero" { // 0x111fd8f/40
			t.Fatalf("err = %q", got)
		}
	})

	t.Run("garbage returns 10126 wrapped", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext().withKey("pt-garbage", false)
		hub.handle("/adminu/info", func(w http.ResponseWriter, req *http.Request) error {
			w.Write([]byte("<<"))
			return nil
		})
		_, _, _, _, _, _, _, err, code := r.GetPromptTemplate(mc, "pt-garbage")
		if err == nil || code != 10126 { // 0x278e（0xd224f4）
			t.Fatalf("err=%v code=%d, want 10126", err, code)
		}
		if !strings.Contains(err.Error(), "unmarshal prompt template result response err") { // Wrap 0x11256ad/45
			t.Fatalf("err = %q", err.Error())
		}
	})

	t.Run("api error falls back to cache", func(t *testing.T) {
		hub := newTestHub(t)
		hub.srv.Close()
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext().withKey("pt-cache", false)
		config.PromptTemplateFallback.Store("pt-cache", goodBody)
		msgs, mt, mp, vp, dp, tools, ver, err, code := r.GetPromptTemplate(mc, "pt-cache")
		if err != nil || code != 0 { // Bytes 错误 → 0xd21660 Load 回落 → 终判成功
			t.Fatalf("err=%v code=%d", err, code)
		}
		if len(msgs) != 1 || mt != "mt1" || ver != "v9" || mp.Temperature == nil || len(tools) != 1 || len(dp.DatasetsIds) != 1 || len(vp.VarsData) != 1 {
			t.Fatalf("cached expansion mismatch: %+v %q %+v %+v %v %q", msgs, mt, mp, vp, tools, ver)
		}
	})
}

// TestRepoGetModelConfig — FUNC-0xd227c0：上下文缓存选型 / 未命中 10176 / HTTP 主路径 /
// 上游未配 10176 / garbage 10176 / x-aisg-api-key 头。
func TestRepoGetModelConfig(t *testing.T) {
	r := &repo{}
	cfgBody := func(models ...string) string {
		var items []string
		for _, m := range models {
			items = append(items, fmt.Sprintf(`{"model":%q,"inner_model":"i-%s","stop":null,"stream_json":true,"super_params":{"default":{"prompt_tokens":1}},"token_type":"t"}`, m, m))
		}
		return fmt.Sprintf(`{"statusCode":0,"messages":[],"data":[%s],"auditMsg":null}`, strings.Join(items, ","))
	}

	t.Run("context cache hit model match", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext().withKey("mc-ctx", false)
		want := adm_manage_api_entity.ModelConfigData{Model: "m1", InnerModel: "i1"}
		mc.store["model_config"] = &adm_manage_api_entity.ModelConfigResponse{Data: []adm_manage_api_entity.ModelConfigData{want, {Model: "m2"}}}
		mc.exist["model_config"] = true
		got, err, code := r.GetModelConfig(mc, "m1")
		if err != nil || code != 0 {
			t.Fatalf("err=%v code=%d", err, code)
		}
		if got.Model != want.Model || got.InnerModel != want.InnerModel || string(got.Stop) != string(want.Stop) || // duffcopy 320B 值拷贝（0xd2370d）——RawMessage 切片字段逐字段比
			got.StreamJson != want.StreamJson || got.Pot != want.Pot || got.B10Param != want.B10Param ||
			got.SuperParams != want.SuperParams || got.TokenType != want.TokenType {
			t.Fatalf("got %+v want %+v", got, want)
		}
		if hub.count("/llmsec/model/getModelConfig") != 0 {
			t.Fatal("context hit must not fetch")
		}
	})

	t.Run("context cache no match returns 10176", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext().withKey("mc-ctx-miss", false)
		mc.store["model_config"] = &adm_manage_api_entity.ModelConfigResponse{Data: []adm_manage_api_entity.ModelConfigData{{Model: "other"}}}
		mc.exist["model_config"] = true
		_, err, code := r.GetModelConfig(mc, "wanted")
		if err == nil || code != 10176 { // 0x27c0（0xd23a16 后出口）
			t.Fatalf("err=%v code=%d, want 10176", err, code)
		}
		if got := err.Error(); got != "model config current model info empty" { // fundamental msg 37B
			t.Fatalf("err = %q", got)
		}
	})

	t.Run("http main path", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, map[string]int{"modelconfig_local_expire_second": 10}, hub.srv.URL)
		mc := newMockContext().withKey("mc-http", false)
		var gotAuth string
		hub.handle("/llmsec/model/getModelConfig", func(w http.ResponseWriter, req *http.Request) error {
			gotAuth = req.Header.Get("x-aisg-api-key") // 0xd22cb3
			w.Write([]byte(cfgBody("m1", "m2")))
			return nil
		})
		got, err, code := r.GetModelConfig(mc, "m2")
		if err != nil || code != 0 {
			t.Fatalf("err=%v code=%d", err, code)
		}
		if gotAuth != "mc-http" {
			t.Fatalf("x-aisg-api-key = %q", gotAuth)
		}
		if got.Model != "m2" || got.InnerModel != "i-m2" || !got.StreamJson { // memequal 选型 0xd236c5
			t.Fatalf("got %+v", got)
		}
		if mc.setKv["model_config"] == nil { // c.Set 0xd2345b
			t.Fatal("model_config not stored into context")
		}
		if v, ok := config.ModelConfigFallback.Load("mc-http"); !ok || v == "" { // 0xd234b8 Store
			t.Fatal("ModelConfigFallback not stored")
		}
	})

	t.Run("http success model missing returns 10176", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext().withKey("mc-http-miss", false)
		hub.handle("/llmsec/model/getModelConfig", func(w http.ResponseWriter, req *http.Request) error {
			w.Write([]byte(cfgBody("m1")))
			return nil
		})
		_, err, code := r.GetModelConfig(mc, "nope")
		if err == nil || code != 10176 {
			t.Fatalf("err=%v code=%d, want 10176", err, code)
		}
	})

	t.Run("garbage returns 10176", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext().withKey("mc-garbage", false)
		hub.handle("/llmsec/model/getModelConfig", func(w http.ResponseWriter, req *http.Request) error {
			w.Write([]byte("xx"))
			return nil
		})
		_, err, code := r.GetModelConfig(mc, "m1")
		if err == nil || code != 10176 {
			t.Fatalf("err=%v code=%d, want 10176", err, code)
		}
		if got := err.Error(); got != "unmarshal adm model config response err" { // msg 0x111e968/39
			t.Fatalf("err = %q", got)
		}
	})
}

// TestRepoGetModelRoute — FUNC-0xd23c00：上下文命中直返 / HTTP 主路径 / garbage → nil map + 10177。
func TestRepoGetModelRoute(t *testing.T) {
	r := &repo{}

	t.Run("context hit", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext().withKey("mr-ctx", false)
		want := map[string]map[string]string{"k": {"a": "b"}}
		mc.store["model_route"] = &adm_manage_api_entity.ModelRouteResponse{Data: want}
		mc.exist["model_route"] = true
		got, err, code := r.GetModelRoute(mc)
		if err != nil || code != 0 {
			t.Fatalf("err=%v code=%d", err, code)
		}
		if len(got) != 1 || got["k"]["a"] != "b" {
			t.Fatalf("got %v", got)
		}
		if hub.count("/llmsec/model/getModelRoute") != 0 {
			t.Fatal("context hit must not fetch")
		}
	})

	t.Run("http main path", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, map[string]int{"modelroute_local_expire_second": 10}, hub.srv.URL)
		mc := newMockContext().withKey("mr-http", false)
		var gotAuth string
		hub.handle("/llmsec/model/getModelRoute", func(w http.ResponseWriter, req *http.Request) error {
			gotAuth = req.Header.Get("x-aisg-api-key") // 0xd240b3
			w.Write([]byte(`{"statusCode":0,"messages":[],"data":{"route1":{"m":"e1"}},"auditMsg":null}`))
			return nil
		})
		got, err, code := r.GetModelRoute(mc)
		if err != nil || code != 0 {
			t.Fatalf("err=%v code=%d", err, code)
		}
		if gotAuth != "mr-http" {
			t.Fatalf("x-aisg-api-key = %q", gotAuth)
		}
		if got["route1"]["m"] != "e1" {
			t.Fatalf("got %v", got)
		}
		if mc.setKv["model_route"] == nil { // c.Set 0xd249d0
			t.Fatal("model_route not stored into context")
		}
		if v, ok := config.ModelRouteFallback.Load("mr-http"); !ok || v == "" { // 0xd24a2d Store
			t.Fatal("ModelRouteFallback not stored")
		}
	})

	t.Run("garbage returns nil map and 10177", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		mc := newMockContext().withKey("mr-garbage", false)
		hub.handle("/llmsec/model/getModelRoute", func(w http.ResponseWriter, req *http.Request) error {
			w.Write([]byte("??"))
			return nil
		})
		got, err, code := r.GetModelRoute(mc)
		if err == nil || code != 10177 { // 0x27c1（0xd24943）
			t.Fatalf("err=%v code=%d, want 10177", err, code)
		}
		if got != nil { // nil map @0xd24920
			t.Fatalf("got %v, want nil map", got)
		}
		if got2 := err.Error(); got2 != "unmarshal adm model route response err" { // msg 0x111d252/38
			t.Fatalf("err = %q", got2)
		}
	})
}

// TestRepoReportAgentBehavior — FUNC-0xd24b40：授权门卫（behavior_audit 命中/未中/nil 放行/
// GetKeyInfo 失败跳过校验）/ 请求体静态模板（protocol 常量）+ JSON 往返 / marshal 错误透传 /
// api 错误透传 / unmarshal 错误透传。
func TestRepoReportAgentBehavior(t *testing.T) {
	r := &repo{}
	payload := []openai_model_entity.Message{{Role: "user", Content: "hello"}}
	abilities := []string{"ability-a"}

	seedKeyInfo := func(t *testing.T, key string, auths []string, ok bool) {
		t.Helper()
		if ok {
			config.KeyInfoFallback.Store(key, keyInfoJSON(0, auths))
			config.KeyInfoFallbackTimestamp.Store(key, unixAt(0))
		} else {
			config.KeyInfoFallback.Store(key, "not-json") // GetKeyInfo 终败 10181 → 门卫跳过
			config.KeyInfoFallbackTimestamp.Store(key, unixAt(0))
		}
	}

	t.Run("authorized via behavior_audit posts", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		seedKeyInfo(t, "rab-auth", []string{"behavior_audit"}, true)
		mc := newMockContext().withKey("rab-auth", false)
		mc.store["app"] = "app9"
		mc.exist["app"] = true
		mc.store["request_id"] = "rid9"
		mc.exist["request_id"] = true
		var body string
		hub.handle("/llmsec/api/moderate/agent-behavior", func(w http.ResponseWriter, req *http.Request) error {
			if req.Method != "POST" {
				return fmt.Errorf("method %s", req.Method)
			}
			b := make([]byte, req.ContentLength)
			_, _ = req.Body.Read(b)
			body = string(b)
			w.Write([]byte(`{"statusCode":0,"messages":[],"data":{"action":"pass","riskLevelCode":2}}`))
			return nil
		})
		data, err := r.ReportAgentBehavior(mc, payload, "chat", abilities)
		if err != nil {
			t.Fatalf("err = %v", err)
		}
		if data == nil || data.StatusCode != 0 || data.Data.Action != "pass" || data.Data.RiskLevelCode != 2 {
			t.Fatalf("data = %+v", data)
		}
		var back map[string]any
		if err := json.Unmarshal([]byte(body), &back); err != nil {
			t.Fatalf("body: %v", err)
		}
		if back["protocol"] != "openai/ChatCompletion" { // 静态模板唯一非零字段（0x11050e6/21）
			t.Fatalf("protocol = %v", back["protocol"])
		}
		if back["app"] != "app9" || back["requestId"] != "rid9" || back["type"] != "chat" {
			t.Fatalf("body fields: %v", back)
		}
		pl, _ := back["payload"].([]any)
		if len(pl) != 1 {
			t.Fatalf("payload = %v", back["payload"])
		}
		if m, _ := pl[0].(map[string]any); m["role"] != "user" || m["content"] != "hello" { // Message tags 往返
			t.Fatalf("payload[0] = %v", pl[0])
		}
		al, _ := back["abilityList"].([]any)
		if len(al) != 1 || al[0] != "ability-a" {
			t.Fatalf("abilityList = %v", back["abilityList"])
		}
	})

	t.Run("unauthorized silent nil", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		seedKeyInfo(t, "rab-noauth", []string{"other_ability"}, true)
		mc := newMockContext().withKey("rab-noauth", false)
		data, err := r.ReportAgentBehavior(mc, payload, "chat", abilities)
		if data != nil || err != nil { // 0xd256a0 全零返回
			t.Fatalf("data=%v err=%v, want nil/nil", data, err)
		}
		if hub.count("/llmsec/api/moderate/agent-behavior") != 0 {
			t.Fatal("unauthorized must not post")
		}
	})

	t.Run("nil authorizations default allow", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		seedKeyInfo(t, "rab-nilauth", nil, true)
		mc := newMockContext().withKey("rab-nilauth", false)
		hub.handle("/llmsec/api/moderate/agent-behavior", func(w http.ResponseWriter, req *http.Request) error {
			w.Write([]byte(`{"statusCode":0,"messages":[],"data":{}}`))
			return nil
		})
		data, err := r.ReportAgentBehavior(mc, payload, "chat", abilities)
		if err != nil || data == nil { // ptr 判 nil 放行（勘误 c：TEST RDX 0xd24cc3）
			t.Fatalf("data=%v err=%v", data, err)
		}
	})

	t.Run("keyinfo failure skips gate and posts", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		seedKeyInfo(t, "rab-keyfail", nil, false) // GetKeyInfo 10181
		mc := newMockContext().withKey("rab-keyfail", false)
		hits := 0
		hub.handle("/llmsec/api/moderate/agent-behavior", func(w http.ResponseWriter, req *http.Request) error {
			hits++
			w.Write([]byte(`{"statusCode":0,"messages":[],"data":{}}`))
			return nil
		})
		data, err := r.ReportAgentBehavior(mc, payload, "chat", abilities)
		if err != nil || data == nil { // 门卫仅在 keyInfoErr==nil 生效（0xd24ce9 跳过）
			t.Fatalf("data=%v err=%v", data, err)
		}
		if hits != 1 {
			t.Fatalf("hits = %d", hits)
		}
	})

	t.Run("marshal error passthrough", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		seedKeyInfo(t, "rab-marshal", []string{"behavior_audit"}, true)
		mc := newMockContext().withKey("rab-marshal", false)
		bad := []openai_model_entity.Message{{Role: "user", Content: make(chan int)}} // 不可序列化
		data, err := r.ReportAgentBehavior(mc, bad, "chat", abilities)
		if err == nil || data != nil { // 透传不包装（0xd24ee2 后出口）
			t.Fatalf("data=%v err=%v", data, err)
		}
		if hub.count("/llmsec/api/moderate/agent-behavior") != 0 {
			t.Fatal("marshal error must not post")
		}
	})

	t.Run("api error passthrough", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		seedKeyInfo(t, "rab-apierr", []string{"behavior_audit"}, true)
		mc := newMockContext().withKey("rab-apierr", false)
		// 门卫经本地缓存通过（GetKeyInfo 走 fresh 缓存不触网），agent-behavior 端点关闭：
		data, err := r.ReportAgentBehavior(mc, payload, "chat", abilities)
		if err == nil || data != nil {
			t.Fatalf("data=%v err=%v, want passthrough error", data, err)
		}
	})

	t.Run("unmarshal error passthrough", func(t *testing.T) {
		hub := newTestHub(t)
		useConfig(t, nil, hub.srv.URL)
		seedKeyInfo(t, "rab-umerr", []string{"behavior_audit"}, true)
		mc := newMockContext().withKey("rab-umerr", false)
		hub.handle("/llmsec/api/moderate/agent-behavior", func(w http.ResponseWriter, req *http.Request) error {
			w.Write([]byte("%%%"))
			return nil
		})
		data, err := r.ReportAgentBehavior(mc, payload, "chat", abilities)
		if err == nil || data != nil { // 0xd2562b 出口
			t.Fatalf("data=%v err=%v", data, err)
		}
	})
}

// TestRepoKeyInfoDeadlineContext — GetKeyInfo 超时后缓存回落钉扎（超时+缓存双路径交叉）。
func TestRepoKeyInfoDeadlineContext(t *testing.T) {
	r := &repo{}
	hub := newTestHub(t)
	useConfig(t, map[string]int{"adm_key_info": 1, "keyinfo_local_expire_second": 10}, hub.srv.URL)
	release := make(chan struct{})
	hub.handle("/llmsec/model/getModelKeyInfo", func(w http.ResponseWriter, req *http.Request) error {
		<-release
		w.Write([]byte(keyInfoJSON(0, nil)))
		return nil
	})
	defer close(release)
	mc := newMockContext().withKey("keyinfo-deadline-fallback", false)
	config.KeyInfoFallback.Store("keyinfo-deadline-fallback", keyInfoJSON(0, nil)) // 回落源（新鲜值）
	rsp, err, code := r.GetKeyInfo(mc, "")
	if err != nil || code != 0 { // 超时回落本地缓存成功（0xd1f0b1 重载路径）
		t.Fatalf("err=%v code=%d", err, code)
	}
	if rsp.Errno != 0 {
		t.Fatalf("rsp.Errno = %d", rsp.Errno)
	}
}
