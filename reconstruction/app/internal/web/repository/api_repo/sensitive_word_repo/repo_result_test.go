// P07-B35 交付轮测试面（repo_result.go 19 业务函数语义测试，同包白盒 + sensitive_word_entity
// JSON 往返）。语义依据：analysis/function_reports/FUNC-0xd47520..FUNC-0xd4f1a0 五件套
// （E2/E5 坐标逐断言落点见用例注释）+ repo_result.go 函数头注。
//
// 运行性披露（沿 b34 repo_result_test.go 先例）：本包 import DEP-082 gin-core（类型面）、
// go-lego pkg/env（harness 桩补齐，见 repo_result.go 头注判 6a）——在仓库现行树内不可编译
// （登记轮处置）；本文件经隔离 harness（依赖补齐副本 /tmp/b35harness）真实运行，交付字节
// sha256 对账（见实施报告）。断言不依赖 harness 桩的任何非二进制行为，唯二例外：
//  1. env.ActiveOverride——go-lego env 访问器在二进制中被全量内联，测试无法经真实注入点
//     选择环境名，harness 桩提供注入面（仅影响 env.Active() 返回值，不影响被测代码路径）；
//  2. TestMain 注入 beego 全局默认 setting.Proxy = http.ProxyFromEnvironment 与
//     HTTP_PROXY 环境变量——getApiResult（http.DefaultTransport→ProxyFromEnvironment）
//     与 GetAiCloudImageResult（beego buildTrans 透传 setting.Proxy）的上游端点为二进制
//     硬编码（10.x 内网 IP / ai.zyun.360.cn），测试经其生产代理链路（两种 transport 均按
//     二进制形态构造）落到本地打桩代理；其余五方法的 SetTransport(http.DefaultTransport)
//     为二进制直证，不打桩替换。
//
// 测试纪律：
//   - mockContext 嵌入 gin_core.Context 仅覆写被测路径触达的方法（Get/Set/Request/ClientIP）；
//     util.ContextIsNil 对本类型走 reflect 链（无 "ctx" 指针字段 → false）。
//   - intid 键读取器契约（intid.go 交付面）：is_private 缺省 true（私有语义）、
//     is_open_location_suffix 缺省 false、api-key/aisg-api-key/app/location/request_id/
//     external_app/app_name 为 string 断言键。
//   - HTTP 面以 httptest.Server 打桩（域名经 configs.GetConfig().ConfigExt.CnfFile 注入
//     dependency_adr_idc 读取链真跑）；getApiResult/GetAiCloudImageResult 走 TestMain 代理链。
//   - 各子测试独立端点与互不相同的配置键；不并行（configs/beego 全局写）。
//   - 覆盖主路径+错误分支+超时+认证链（md5/sha1 RFC 向量与全链标准库复算）+Check 全链路
//     +JSON 往返；GetAiCloudImageResult 的 PASS/REVIEW/hit/Errcode≠0 分派经代理桩覆盖。
//     buildUniSensitiveForm/ImageForm 的 Marshal 错误分支为不可达路径（[]string 与
//     map[string]结构体 的 Marshal 无失败面），仅主路径覆盖，如实声明。
//
// §12 注记：本文件不含真实凭据/内网地址字面量；断言使用 repo_result.go 的等长脱敏占位常量。
package sensitive_word_repo

import (
	"crypto/hmac"
	"crypto/md5"
	"crypto/sha1"
	"encoding/base64"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"net/http"
	"net/http/httptest"
	"net/url"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"testing"
	"time"

	"github.com/beego/beego/v2/client/httplib"

	"app/configs"
	"app/internal/web/repository/api_repo/sensitive_word_repo/sensitive_word_entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/env"
	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"
)

// proxyHub — 本地打桩代理（TestMain 启动，HTTP_PROXY 注入）：捕获最近请求并按用例回放响应。
type proxyHub struct {
	mu         sync.Mutex
	srv        *httptest.Server
	respBody   []byte
	respStatus int
	abort      bool // hijack 后断连（传输层错误路径）
	lastHost   string
	lastPath   string
	lastQuery  url.Values
	lastHeader http.Header
	lastBody   []byte
}

var proxy *proxyHub

func newProxyHub() *proxyHub {
	h := &proxyHub{respStatus: http.StatusOK, respBody: []byte("{}")}
	h.srv = httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		h.mu.Lock()
		h.lastHost = r.Host
		h.lastPath = r.URL.Path
		h.lastQuery = r.URL.Query()
		h.lastHeader = r.Header.Clone()
		h.lastBody, _ = readAllBody(r)
		abort, body, status := h.abort, h.respBody, h.respStatus
		h.mu.Unlock()
		if abort {
			if hj, ok := w.(http.Hijacker); ok {
				conn, _, _ := hj.Hijack()
				conn.Close()
			}
			return
		}
		w.WriteHeader(status)
		w.Write(body)
	}))
	return h
}

func readAllBody(r *http.Request) ([]byte, error) {
	buf := make([]byte, 0, 4096)
	tmp := make([]byte, 2048)
	for {
		n, err := r.Body.Read(tmp)
		buf = append(buf, tmp[:n]...)
		if err != nil {
			break
		}
	}
	return buf, nil
}

func (h *proxyHub) respond(status int, body []byte) {
	h.mu.Lock()
	h.respStatus, h.respBody, h.abort = status, body, false
	h.mu.Unlock()
}

func (h *proxyHub) abortNext() {
	h.mu.Lock()
	h.abort = true
	h.mu.Unlock()
}

func (h *proxyHub) snapshot() (host, path string, query url.Values, header http.Header, body []byte) {
	h.mu.Lock()
	defer h.mu.Unlock()
	return h.lastHost, h.lastPath, h.lastQuery, h.lastHeader, h.lastBody
}

func TestMain(m *testing.M) {
	prometheus.Init("p09b1-sensitive-word-test", "dev", nil, []float64{1, 10, 100, 1000})
	proxy = newProxyHub()
	os.Setenv("HTTP_PROXY", proxy.srv.URL)
	os.Setenv("HTTPS_PROXY", proxy.srv.URL)
	// beego 默认 setting 透传 Proxy（GetAiCloudImageResult 无 SetTransport——二进制事实），
	// 其余字段保持 beego v2.1.6 默认值不动。
	ds := httplib.GetDefaultSetting()
	ds.Proxy = http.ProxyFromEnvironment
	httplib.SetDefaultSetting(ds)
	code := m.Run()
	proxy.srv.Close()
	os.Exit(code)
}

// mockContext — 测试用 gin_core.Context 桩（嵌入接口仅覆写被触达方法，b34 先例）。
type mockContext struct {
	gin_core.Context
	store map[string]any
	exist map[string]bool
}

func newMockContext() *mockContext {
	return &mockContext{store: map[string]any{}, exist: map[string]bool{}}
}

func (m *mockContext) Get(key string) (any, bool) { return m.store[key], m.exist[key] }

func (m *mockContext) Set(key string, value any) {}

func (m *mockContext) Request() *http.Request { return &http.Request{Header: http.Header{}} }

func (m *mockContext) ClientIP() string { return "127.0.0.1" }

// withPrivate — 注入 is_private（intid 缺省 true，显式覆盖公共渠道用例）。
func (m *mockContext) withPrivate(private bool) *mockContext {
	m.store["is_private"] = private
	m.exist["is_private"] = true
	return m
}

// withKey — 注入 aisg-api-key / api-key / request_id / app / location 等请求级键。
func (m *mockContext) withKey(key string) *mockContext {
	m.store["aisg-api-key"] = key
	m.exist["aisg-api-key"] = true
	m.store["api-key"] = key
	m.exist["api-key"] = true
	return m
}

func (m *mockContext) withString(key, val string) *mockContext {
	m.store[key] = val
	m.exist[key] = true
	return m
}

func (m *mockContext) withBool(key string, val bool) *mockContext {
	m.store[key] = val
	m.exist[key] = true
	return m
}

// useConfig — 写临时 ext 配置文件并注入 configs 全局（getTimeout/getUniSensitiveDomain/
// UniSensitive 缺省字段读取链真跑）。
func useConfig(t *testing.T, doc map[string]any) {
	t.Helper()
	b, err := json.Marshal(doc)
	if err != nil {
		t.Fatalf("marshal config: %v", err)
	}
	p := filepath.Join(t.TempDir(), "ext_cnf.json")
	if err := os.WriteFile(p, b, 0o600); err != nil {
		t.Fatalf("write config: %v", err)
	}
	old := configs.GetConfig().ConfigExt.CnfFile
	configs.GetConfig().ConfigExt.CnfFile = p
	t.Cleanup(func() { configs.GetConfig().ConfigExt.CnfFile = old })
}

func useBrokenConfig(t *testing.T) {
	t.Helper()
	old := configs.GetConfig().ConfigExt.CnfFile
	configs.GetConfig().ConfigExt.CnfFile = filepath.Join(t.TempDir(), "missing.json")
	t.Cleanup(func() { configs.GetConfig().ConfigExt.CnfFile = old })
}

// useEnv — 注入 env.ActiveOverride（harness 桩注入面，披露见文件头）。
func useEnv(t *testing.T, envName string) {
	t.Helper()
	old := env.ActiveOverride
	env.ActiveOverride = envName
	t.Cleanup(func() { env.ActiveOverride = old })
}

// abortHandler — 独立打桩服务器：hijack 后断连（传输层错误路径）。
func abortServer(t *testing.T) *httptest.Server {
	t.Helper()
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if hj, ok := w.(http.Hijacker); ok {
			conn, _, _ := hj.Hijack()
			conn.Close()
		}
	}))
	t.Cleanup(srv.Close)
	return srv
}

func parseFormBody(t *testing.T, body []byte) url.Values {
	t.Helper()
	v, err := url.ParseQuery(string(body))
	if err != nil {
		t.Fatalf("parse form body %q: %v", body, err)
	}
	return v
}

// TestRiskTypeMapInit — FUNC-0xd4f1a0：init 装载三枚举（键值 ELF 直读 0x31/0x32/0x33）。
func TestRiskTypeMapInit(t *testing.T) {
	want := map[string]string{"POLITICS": "1", "PORN": "2", "VIOLENCE": "3"}
	if len(RiskTypeMap) != 3 {
		t.Fatalf("RiskTypeMap len = %d, want 3", len(RiskTypeMap))
	}
	for k, v := range want {
		if RiskTypeMap[k] != v {
			t.Fatalf("RiskTypeMap[%q] = %q, want %q", k, RiskTypeMap[k], v)
		}
	}
}

// TestRedactionShapes — §12 等长脱敏占位与兜底文案字节长度钉扎（53B/32B/141B）。
func TestRedactionShapes(t *testing.T) {
	for name, s := range map[string]string{
		"checkKeyVal": checkKeyVal,
		"legacyKey1":  legacyAPIKey1,
		"legacyKey2":  legacyAPIKey2,
		"legacyKey3":  legacyAPIKey3,
		"legacyKey4":  legacyAPIKey4,
	} {
		if len(s) != 53 {
			t.Fatalf("%s len = %d, want 53", name, len(s))
		}
	}
	if len(aiCloudAK) != 32 || len(aiCloudSK) != 32 {
		t.Fatalf("aiCloudAK/SK len = %d/%d, want 32/32", len(aiCloudAK), len(aiCloudSK))
	}
	if n := len(defaultSensitiveReply); n != 141 { // 0x113a986 len 0x8d（E5）
		t.Fatalf("defaultSensitiveReply bytes = %d, want 141", n)
	}
}

// TestGetTimeout — FUNC-0xd47520：命中映射值×1e6 / 缺省 500ms / 0 值命中仍取 0 / GetCnf 错误。
func TestGetTimeout(t *testing.T) {
	useConfig(t, map[string]any{"timeout_config": map[string]int{
		"sensitive_result": 1234, "zero_scene": 0,
	}})
	if got := getTimeout("sensitive_result"); got != 1234*time.Millisecond {
		t.Fatalf("getTimeout(hit) = %v, want 1234ms", got)
	}
	if got := getTimeout("missing_scene"); got != 500*time.Millisecond {
		t.Fatalf("getTimeout(default) = %v, want 500ms", got)
	}
	if got := getTimeout("zero_scene"); got != 0 { // ok 语义：命中 0 取 0（CMOVNZ 钉扎）
		t.Fatalf("getTimeout(zero hit) = %v, want 0", got)
	}
	useBrokenConfig(t)
	if got := getTimeout("sensitive_result"); got != 500*time.Millisecond {
		t.Fatalf("getTimeout(GetCnf err) = %v, want 500ms", got)
	}
}

// TestGetRandomSensitiveAnswerReply — FUNC-0xd47640：err/空切片默认文案、命中随机抽取。
func TestGetRandomSensitiveAnswerReply(t *testing.T) {
	useBrokenConfig(t)
	if got := GetRandomSensitiveAnswerReply(); got != defaultSensitiveReply {
		t.Fatalf("GetRandom(err) = %q, want default", got)
	}
	useConfig(t, map[string]any{"sensitive_random_reply": []string{}})
	if got := GetRandomSensitiveAnswerReply(); got != defaultSensitiveReply {
		t.Fatalf("GetRandom(empty) = %q, want default", got)
	}
	set := map[string]struct{}{"回复一": {}, "回复二": {}, "回复三": {}}
	useConfig(t, map[string]any{"sensitive_random_reply": []string{"回复一", "回复二", "回复三"}})
	for i := 0; i < 30; i++ {
		got := GetRandomSensitiveAnswerReply()
		if _, ok := set[got]; !ok {
			t.Fatalf("GetRandom = %q, not in configured set", got)
		}
	}
}

// TestGetUniSensitiveDomain — FUNC-0xd47760：公网空串 / GetCnf 错误空串 / dependency 未命中
// 空串 / 内层键未命中零串 / 命中透传（env.Active 注入面）。
func TestGetUniSensitiveDomain(t *testing.T) {
	useEnv(t, "shbt")
	if got := getUniSensitiveDomain(newMockContext().withPrivate(false), "uni_sensitive_result"); got != "" {
		t.Fatalf("public domain = %q, want empty", got)
	}
	useBrokenConfig(t)
	if got := getUniSensitiveDomain(newMockContext().withPrivate(true), "uni_sensitive_result"); got != "" {
		t.Fatalf("GetCnf err domain = %q, want empty", got)
	}
	useConfig(t, map[string]any{"dependency_adr_idc": map[string]any{
		"uni_sensitive_result": map[string]string{"shbt": "http://stub:1"},
	}})
	if got := getUniSensitiveDomain(newMockContext().withPrivate(true), "missing_scene"); got != "" {
		t.Fatalf("dependency miss = %q, want empty", got)
	}
	useEnv(t, "zzzz") // 内层键未命中 → mapaccess1 零值串
	if got := getUniSensitiveDomain(newMockContext().withPrivate(true), "uni_sensitive_result"); got != "" {
		t.Fatalf("inner miss = %q, want empty", got)
	}
	useEnv(t, "shbt")
	if got := getUniSensitiveDomain(newMockContext().withPrivate(true), "uni_sensitive_result"); got != "http://stub:1" {
		t.Fatalf("hit = %q, want http://stub:1", got)
	}
}

// TestGetSoSensitiveDomain — FUNC-0xd478e0：四环境命中与未知环境缺省 shbt。
func TestGetSoSensitiveDomain(t *testing.T) {
	useEnv(t, "shbt")
	if got := getSoSensitiveDomain(); got != "http://10.202.5.65:9601" {
		t.Fatalf("shbt = %q", got)
	}
	useEnv(t, "zzzc")
	if got := getSoSensitiveDomain(); got != "http://10.172.95.211:9601" {
		t.Fatalf("zzzc = %q", got)
	}
	useEnv(t, "no-such-env")
	if got := getSoSensitiveDomain(); got != "http://10.202.5.65:9601" { // 缺省（CMOVZ 0xd47a94）
		t.Fatalf("unknown env = %q, want shbt default", got)
	}
}

// TestBuildPassthrough — FUNC-0xd48960：双空短路 / 单键 / 双键 JSON 形态。
func TestBuildPassthrough(t *testing.T) {
	if got := buildPassthrough("", ""); got != "" {
		t.Fatalf("both empty = %q, want empty", got)
	}
	if got := buildPassthrough("e1", ""); got != `{"externalId":"e1"}` {
		t.Fatalf("externalId only = %q", got)
	}
	got := buildPassthrough("e1", "n1")
	m := map[string]string{}
	if err := json.Unmarshal([]byte(got), &m); err != nil {
		t.Fatalf("unmarshal %q: %v", got, err)
	}
	if m["externalId"] != "e1" || m["appName"] != "n1" || len(m) != 2 {
		t.Fatalf("both keys JSON = %q", got)
	}
}

// TestBuildUniSensitiveForms — FUNC-0xd48ac0/0xd49160：七键形态（ability_list vs ability_stage、
// l3_labels/hit_words 恒 true、passthrough 条件附传）。
func TestBuildUniSensitiveForms(t *testing.T) {
	qs, err := buildUniSensitiveForm("appx", "locx", "contentx", []string{"a1", "a2"}, "pt1")
	if err != nil {
		t.Fatalf("buildUniSensitiveForm: %v", err)
	}
	if v := qs.Get("app"); v != "appx" {
		t.Fatalf("app = %q", v)
	}
	if v := qs.Get("location"); v != "locx" {
		t.Fatalf("location = %q", v)
	}
	if v := qs.Get("content"); v != "contentx" {
		t.Fatalf("content = %q", v)
	}
	if v := qs.Get("ability_list"); v != `["a1","a2"]` {
		t.Fatalf("ability_list = %q", v)
	}
	if qs.Get("l3_labels") != "true" || qs.Get("hit_words") != "true" {
		t.Fatalf("l3_labels/hit_words = %q/%q, want true/true", qs.Get("l3_labels"), qs.Get("hit_words"))
	}
	if v := qs.Get("passthrough"); v != "pt1" {
		t.Fatalf("passthrough = %q", v)
	}
	qs2, err := buildUniSensitiveForm("appx", "locx", "contentx", []string{"a1"}, "")
	if err != nil {
		t.Fatalf("buildUniSensitiveForm(empty pt): %v", err)
	}
	if _, ok := qs2["passthrough"]; ok { // 空串不附传（len!=0 判定）
		t.Fatalf("empty passthrough must be omitted")
	}
	stage := map[string]UniSensitiveAbilityStage{"s1": {AbilityList: []string{"x"}}}
	qi, err := buildUniSensitiveImageForm("appy", "locy", "http://img", stage, "pt2")
	if err != nil {
		t.Fatalf("buildUniSensitiveImageForm: %v", err)
	}
	if v := qi.Get("ability_stage"); v != `{"s1":{"ability_list":["x"]}}` {
		t.Fatalf("ability_stage = %q", v)
	}
	if v := qi.Get("content"); v != "http://img" {
		t.Fatalf("image content = %q", v)
	}
	if qi.Get("l3_labels") != "true" || qi.Get("hit_words") != "true" || qi.Get("passthrough") != "pt2" {
		t.Fatalf("image form flags = %q/%q/%q", qi.Get("l3_labels"), qi.Get("hit_words"), qi.Get("passthrough"))
	}
}

// TestGetShortAnswer — FUNC-0xd4cda0：短词原样 / 句读切点 / len-30 下限钳制 / 无分隔符。
func TestGetShortAnswer(t *testing.T) {
	if got := getShortAnswer("短词"); got != "短词" {
		t.Fatalf("short = %q, want passthrough", got)
	}
	// 50B 词，"。"在字节 24（> len-30=20）→ maxIdx=24 → word[24:]
	long := strings.Repeat("a", 24) + "。" + strings.Repeat("b", 24) // 24+3+24=51? 修正：按字节计
	long = strings.Repeat("a", 24) + "。" + strings.Repeat("b", 23)  // 24+3+23=50B
	if got := getShortAnswer(long); got != long[24:] {
		t.Fatalf("separator cut = %q, want %q", got, long[24:])
	}
	// 无分隔符（word[:len-15] 内）→ maxIdx=0 → 钳制 len-30
	noSep := strings.Repeat("x", 40)
	if got := getShortAnswer(noSep); got != noSep[10:] {
		t.Fatalf("clamp cut = %q, want %q", got, noSep[10:])
	}
	// 分隔符跨出窗口界（"。"占 word[30..32]，窗 word[:32] 含不全）→ 不命中 → 钳制生效
	long2 := strings.Repeat("y", 30) + "。" + strings.Repeat("z", 14) // 47B；窗 word[:32]
	if got := getShortAnswer(long2); got != long2[17:] {
		t.Fatalf("out-of-window separator = %q, want %q", got, long2[17:])
	}
	// 分隔符在窗内且 ≥ len-30 → 取分隔符位（勘误 j：maxIdx 初值 0）
	long3 := strings.Repeat("c", 12) + "、" + strings.Repeat("d", 25) // 40B；窗 word[:25] 含 "、"@12 ≥ len-30=10
	if got := getShortAnswer(long3); got != long3[12:] {
		t.Fatalf("in-window separator = %q, want %q", got, long3[12:])
	}
	// 分隔符在窗内但 < len-30 → 仍被钳制覆盖（下限优先）
	long4 := strings.Repeat("e", 5) + "、" + strings.Repeat("f", 30) // 38B；窗 word[:23] 含 "、"@5 < len-30=8
	if got := getShortAnswer(long4); got != long4[8:] {
		t.Fatalf("below-clamp separator = %q, want %q", got, long4[8:])
	}
}

// TestMd5Encode — FUNC-0xd4f040：RFC 1321 向量。
func TestMd5Encode(t *testing.T) {
	if got := md5Encode("abc"); got != "900150983cd24fb0d6963f7d28e17f72" {
		t.Fatalf("md5Encode(abc) = %q", got)
	}
	sum := md5.Sum([]byte(""))
	if got := md5Encode(""); got != hex.EncodeToString(sum[:]) {
		t.Fatalf("md5Encode(empty) = %q, want %x", got, sum)
	}
}

// TestHashMacSha1 — FUNC-0xd4f0e0：HMAC-SHA1 公开向量。
func TestHashMacSha1(t *testing.T) {
	got := hashMacSha1([]byte("The quick brown fox jumps over the lazy dog"), []byte("key"))
	want := "de7c9b85b8b78aa6bc8a7a36f70a90701c9db4d9"
	if hex.EncodeToString(got) != want {
		t.Fatalf("hashMacSha1 = %x, want %s", got, want)
	}
	if len(got) != 20 {
		t.Fatalf("digest len = %d, want 20", len(got))
	}
}

// TestGetAuthHeader — FUNC-0xd4e880：四头结构 + 全链标准库复算（排序参数串→双 MD5+盐→
// HMAC-SHA1→base64→ak: 前缀）。
func TestGetAuthHeader(t *testing.T) {
	h := getAuthHeader(map[string]string{"b": "2", "a": "1"}, "ak-test", "sk-test")
	if len(h) != 4 {
		t.Fatalf("header keys = %d, want 4", len(h))
	}
	if h["Auth-Ver"] != "1.0" { // 0x10e9352/3
		t.Fatalf("Auth-Ver = %q, want 1.0", h["Auth-Ver"])
	}
	nowTime, randNum := h["Auth-Time"], h["Rand-Num"]
	if n, ok := bigIntFromString(nowTime); !ok || n <= 0 {
		t.Fatalf("Auth-Time = %q, want decimal timestamp", nowTime)
	}
	if len(randNum) != 4 || randNum < "1000" || randNum > "9999" {
		t.Fatalf("Rand-Num = %q, want 4-digit 1000..9999", randNum)
	}
	// 复算（标准库）：排序参数串（a=1b=2）→ md5 → +randNum → md5 → splice → hmac-sha1(sk) → b64
	strParams := "a=1b=2" // Sprintf("%s%s=%s") 顺序拼接，无分隔符
	first := md5.Sum([]byte(strParams))
	second := md5.Sum([]byte(hex.EncodeToString(first[:]) + randNum))
	splice := "ak-test\n" + nowTime + "\n" + randNum + "\n" + hex.EncodeToString(second[:])
	mac := hmac.New(sha1.New, []byte("sk-test"))
	mac.Write([]byte(splice))
	want := "ak-test:" + base64.StdEncoding.EncodeToString(mac.Sum(nil))
	if h["Authorization"] != want {
		t.Fatalf("Authorization = %q, want %q", h["Authorization"], want)
	}
}

func bigIntFromString(s string) (int64, bool) {
	var v int64
	if s == "" {
		return 0, false
	}
	for i := 0; i < len(s); i++ {
		if s[i] < '0' || s[i] > '9' {
			return 0, false
		}
		v = v*10 + int64(s[i]-'0')
	}
	return v, true
}

// TestCheck — FUNC-0xd47ac0 全链路：表单字段/头/命中判定/两错误分支/answer 截短/question 分支。
func TestCheck(t *testing.T) {
	r := &repo{}
	// 成功·未命中（suggest=pass → ToUpper=="PASS" → isHit=false）
	var gotHeader http.Header
	var gotForm url.Values
	var gotPath string
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		gotPath = req.URL.Path
		gotHeader = req.Header.Clone()
		req.ParseForm()
		gotForm = req.PostForm
		w.Write([]byte(`{"errno":0,"errmsg":"","result":{"suggest":"pass","top_level":2}}`))
	}))
	defer srv.Close()
	useEnv(t, "shbt")
	useConfig(t, map[string]any{
		"dependency_adr_idc": map[string]any{"sensitive_result": map[string]string{"shbt": srv.URL}},
		"timeout_config":     map[string]int{"sensitive_result": 3000},
	})
	c := newMockContext().withPrivate(true).withKey("k1").withString("request_id", "rid-1")
	isHit, wordBack, err, code := r.Check(c, "hello world", "question")
	if err != nil || code != 0 || isHit || wordBack != "" {
		t.Fatalf("Check(pass) = %v,%q,%v,%d; want false,\"\",nil,0", isHit, wordBack, err, code)
	}
	if gotPath != "/v1/moderations/text" {
		t.Fatalf("path = %q", gotPath)
	}
	if v := gotHeader.Get("Key-Val"); v != checkKeyVal {
		t.Fatalf("Key-Val = %q, want §12 placeholder", v)
	}
	if v := gotHeader.Get("Content-Type"); v != "application/x-www-form-urlencoded" {
		t.Fatalf("Content-Type = %q", v)
	}
	if gotForm.Get("src") != "tpg_api" || gotForm.Get("stg") != "1,2,3,5,6,7" {
		t.Fatalf("src/stg = %q/%q", gotForm.Get("src"), gotForm.Get("stg"))
	}
	if gotForm.Get("src_j") != "tpg_api_1" { // question 源
		t.Fatalf("src_j(question) = %q", gotForm.Get("src_j"))
	}
	if gotForm.Get("trace_id") != "rid-1" {
		t.Fatalf("trace_id = %q", gotForm.Get("trace_id"))
	}
	// 命中（suggest 非 pass）
	srv2 := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		req.ParseForm()
		gotForm = req.PostForm
		w.Write([]byte(`{"errno":0,"result":{"suggest":"block"}}`))
	}))
	defer srv2.Close()
	useConfig(t, map[string]any{
		"dependency_adr_idc": map[string]any{"sensitive_result": map[string]string{"shbt": srv2.URL}},
		"timeout_config":     map[string]int{"sensitive_result": 3000},
	})
	if isHit, _, err, code := r.Check(newMockContext().withPrivate(true), "w", "other"); !isHit || err != nil || code != 0 {
		t.Fatalf("Check(hit) = %v,%v,%d", isHit, err, code)
	}
	if gotForm.Get("src_j") != "tpg_api_2" { // 非 question 源
		t.Fatalf("src_j(other) = %q", gotForm.Get("src_j"))
	}
	// answer 源截短：41B 词、"。"@13（≥ len-30=11 → 切点生效）→ content=word[13:]
	srv3 := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		req.ParseForm()
		gotForm = req.PostForm
		w.Write([]byte(`{"errno":0,"result":{"suggest":"pass"}}`))
	}))
	defer srv3.Close()
	useConfig(t, map[string]any{
		"dependency_adr_idc": map[string]any{"sensitive_result": map[string]string{"shbt": srv3.URL}},
		"timeout_config":     map[string]int{"sensitive_result": 3000},
	})
	long := strings.Repeat("a", 13) + "。" + strings.Repeat("b", 25) // 41B
	if _, _, err, _ := r.Check(newMockContext().withPrivate(true), long, "answer"); err != nil {
		t.Fatalf("Check(answer) err: %v", err)
	}
	if got := gotForm.Get("content"); got != long[13:] {
		t.Fatalf("content(answer) = %q, want %q", got, long[13:])
	}
	// HTTP 传输错误 → 10160
	useConfig(t, map[string]any{
		"dependency_adr_idc": map[string]any{"sensitive_result": map[string]string{"shbt": abortServer(t).URL}},
		"timeout_config":     map[string]int{"sensitive_result": 3000},
	})
	if _, _, err, code := r.Check(newMockContext().withPrivate(true), "w", "q"); err == nil || code != 10160 {
		t.Fatalf("Check(http err) = %v,%d; want err,10160", err, code)
	}
	// Unmarshal 失败 → 10161
	srv4 := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		w.Write([]byte("not-json"))
	}))
	defer srv4.Close()
	useConfig(t, map[string]any{
		"dependency_adr_idc": map[string]any{"sensitive_result": map[string]string{"shbt": srv4.URL}},
		"timeout_config":     map[string]int{"sensitive_result": 3000},
	})
	if _, _, err, code := r.Check(newMockContext().withPrivate(true), "w", "q"); err == nil || code != 10161 {
		t.Fatalf("Check(unmarshal err) = %v,%d; want err,10161", err, code)
	}
}

// TestUniSensitive — FUNC-0xd49800：公网 10160 / 内网全链（表单+头+JSON 往返+缺省字段+
// location 后缀）/ HTTP 10160 / Unmarshal 10161。
func TestUniSensitive(t *testing.T) {
	r := &repo{}
	// 公网：domain="" + path → 无 Host 请求 → 传输错误 10160
	if res, err, code := r.UniSensitive(newMockContext().withPrivate(false), "w", nil, ""); err == nil || code != 10160 || res.Code != 0 {
		t.Fatalf("UniSensitive(public) = %v,%d; want err,10160", err, code)
	}
	var gotHeader http.Header
	var gotForm url.Values
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		gotHeader = req.Header.Clone()
		req.ParseForm()
		gotForm = req.PostForm
		w.Write([]byte(`{"errno":0,"errmsg":"","model":"m1","request_id":"srv-rid","input":"w","result":{"suggest":"pass","labels":["l"],"hit_words":["h"],"evidences":[1]}}`))
	}))
	defer srv.Close()
	useEnv(t, "shbt")
	useConfig(t, map[string]any{
		"dependency_adr_idc":      map[string]any{"uni_sensitive_result": map[string]string{"shbt": srv.URL}},
		"timeout_config":          map[string]int{"uni_sensitive_result": 3000},
		"saas_apikey":             "sk-test-123",
		"safety_default_app":      "app-default",
		"safety_default_location": "loc-default",
	})
	c := newMockContext().withPrivate(true).withKey("aisg-k").withString("request_id", "rid-2").
		withBool("is_open_location_suffix", true)
	res, err, code := r.UniSensitive(c, "hello", []string{"ab"}, "tpg_ipa_1")
	if err != nil || code != 0 {
		t.Fatalf("UniSensitive(ok) err=%v code=%d", err, code)
	}
	if res.Code != 0 || res.Result.Suggest != "pass" || res.Model != "m1" || res.RequestId != "srv-rid" {
		t.Fatalf("UniResult round-trip = %+v", res)
	}
	if len(res.Result.Labels) != 1 || res.Result.Labels[0] != "l" || len(res.Result.HitWords) != 1 {
		t.Fatalf("UniResult slices = %+v", res.Result)
	}
	if string(res.Result.Evidences) != "[1]" {
		t.Fatalf("Evidences = %s", res.Result.Evidences)
	}
	if v := gotHeader.Get("Authorization"); v != "Bearer sk-test-123" { // 勘误 a：Bearer=cfg.SaasApikey
		t.Fatalf("Authorization = %q, want Bearer sk-test-123", v)
	}
	if v := gotHeader.Get("X-Aisg-Api-Key"); v != "aisg-k" {
		t.Fatalf("X-Aisg-Api-Key = %q", v)
	}
	if gotForm.Get("app") != "app-default" || gotForm.Get("location") != "loc-default_1" { // 空缺省+后缀
		t.Fatalf("app/location = %q/%q", gotForm.Get("app"), gotForm.Get("location"))
	}
	if gotForm.Get("trace_id") != "rid-2" {
		t.Fatalf("trace_id = %q", gotForm.Get("trace_id"))
	}
	if _, ok := gotForm["passthrough"]; ok { // external_app/app_name 未注入 → buildPassthrough("") == "" → 键不出现
		t.Fatalf("passthrough must be absent when both external ids empty")
	}
	if gotForm.Get("ability_list") != `["ab"]` {
		t.Fatalf("ability_list = %q", gotForm.Get("ability_list"))
	}
	if gotForm.Get("l3_labels") != "true" || gotForm.Get("hit_words") != "true" {
		t.Fatalf("flags = %q/%q", gotForm.Get("l3_labels"), gotForm.Get("hit_words"))
	}
	// HTTP 传输错误 → 10160
	useConfig(t, map[string]any{
		"dependency_adr_idc": map[string]any{"uni_sensitive_result": map[string]string{"shbt": abortServer(t).URL}},
		"timeout_config":     map[string]int{"uni_sensitive_result": 3000},
	})
	if _, err, code := r.UniSensitive(newMockContext().withPrivate(true), "w", nil, ""); err == nil || code != 10160 {
		t.Fatalf("UniSensitive(http err) = %v,%d", err, code)
	}
	// Unmarshal 失败 → 10161
	srv2 := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		w.Write([]byte("nope"))
	}))
	defer srv2.Close()
	useConfig(t, map[string]any{
		"dependency_adr_idc": map[string]any{"uni_sensitive_result": map[string]string{"shbt": srv2.URL}},
		"timeout_config":     map[string]int{"uni_sensitive_result": 3000},
	})
	if _, err, code := r.UniSensitive(newMockContext().withPrivate(true), "w", nil, ""); err == nil || code != 10161 {
		t.Fatalf("UniSensitive(unmarshal err) = %v,%d", err, code)
	}
}

// TestUniSensitiveImage — FUNC-0xd4aac0：内网全链（ability_stage 表单）+ 两错误分支。
func TestUniSensitiveImage(t *testing.T) {
	r := &repo{}
	if _, err, code := r.UniSensitiveImage(newMockContext().withPrivate(false), "http://i", nil, ""); err == nil || code != 10160 {
		t.Fatalf("UniSensitiveImage(public) = %v,%d", err, code)
	}
	var gotForm url.Values
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		req.ParseForm()
		gotForm = req.PostForm
		w.Write([]byte(`{"errno":0,"result":{"suggest":"REVIEW"}}`))
	}))
	defer srv.Close()
	useEnv(t, "shbt")
	useConfig(t, map[string]any{
		"dependency_adr_idc": map[string]any{"uni_sensitive_result": map[string]string{"shbt": srv.URL}},
		"timeout_config":     map[string]int{"uni_sensitive_result": 3000},
	})
	stage := map[string]UniSensitiveAbilityStage{"st": {AbilityList: []string{"a"}}}
	res, err, code := r.UniSensitiveImage(newMockContext().withPrivate(true), "http://img.png", stage, "")
	if err != nil || code != 0 || res.Result.Suggest != "REVIEW" {
		t.Fatalf("UniSensitiveImage(ok) = %+v,%v,%d", res, err, code)
	}
	if gotForm.Get("ability_stage") != `{"st":{"ability_list":["a"]}}` {
		t.Fatalf("ability_stage = %q", gotForm.Get("ability_stage"))
	}
	useConfig(t, map[string]any{
		"dependency_adr_idc": map[string]any{"uni_sensitive_result": map[string]string{"shbt": abortServer(t).URL}},
		"timeout_config":     map[string]int{"uni_sensitive_result": 3000},
	})
	if _, err, code := r.UniSensitiveImage(newMockContext().withPrivate(true), "u", nil, ""); err == nil || code != 10160 {
		t.Fatalf("UniSensitiveImage(http err) = %v,%d", err, code)
	}
	srv2 := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		w.Write([]byte("bad"))
	}))
	defer srv2.Close()
	useConfig(t, map[string]any{
		"dependency_adr_idc": map[string]any{"uni_sensitive_result": map[string]string{"shbt": srv2.URL}},
		"timeout_config":     map[string]int{"uni_sensitive_result": 3000},
	})
	if _, err, code := r.UniSensitiveImage(newMockContext().withPrivate(true), "u", nil, ""); err == nil || code != 10161 {
		t.Fatalf("UniSensitiveImage(unmarshal err) = %v,%d", err, code)
	}
}

// TestInterventionAnswer — FUNC-0xd4bd80：全链（Key-Val 头/query 表单/整值往返）+ 10166/10167。
func TestInterventionAnswer(t *testing.T) {
	r := &repo{}
	var gotHeader http.Header
	var gotForm url.Values
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		gotHeader = req.Header.Clone()
		req.ParseForm()
		gotForm = req.PostForm
		w.Write([]byte(`{"errno":0,"errmsg":"","input":"q1","result":{"answer":"a1"}}`))
	}))
	defer srv.Close()
	useEnv(t, "shbt")
	useConfig(t, map[string]any{
		"dependency_adr_idc": map[string]any{"intervention_answer_result": map[string]string{"shbt": srv.URL}},
		"timeout_config":     map[string]int{"uni_sensitive_result": 3000}, // 场景复用事实（0x110436c）
	})
	res, err, code := r.InterventionAnswer(newMockContext().withPrivate(true).withKey("ak").withString("request_id", "r9"), "q1")
	if err != nil || code != 0 {
		t.Fatalf("InterventionAnswer(ok) err=%v code=%d", err, code)
	}
	if res.Code != 0 || res.Input != "q1" || res.Result.Answer != "a1" {
		t.Fatalf("result round-trip = %+v", res)
	}
	if v := gotHeader.Get("Key-Val"); v != checkKeyVal {
		t.Fatalf("Key-Val = %q", v)
	}
	if gotForm.Get("query") != "q1" || gotForm.Get("trace_id") != "r9" {
		t.Fatalf("form = %v", gotForm)
	}
	useConfig(t, map[string]any{
		"dependency_adr_idc": map[string]any{"intervention_answer_result": map[string]string{"shbt": abortServer(t).URL}},
		"timeout_config":     map[string]int{"uni_sensitive_result": 3000},
	})
	if _, err, code := r.InterventionAnswer(newMockContext().withPrivate(true), "q"); err == nil || code != 10166 {
		t.Fatalf("InterventionAnswer(http err) = %v,%d", err, code)
	}
	srv2 := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		w.Write([]byte("xx"))
	}))
	defer srv2.Close()
	useConfig(t, map[string]any{
		"dependency_adr_idc": map[string]any{"intervention_answer_result": map[string]string{"shbt": srv2.URL}},
		"timeout_config":     map[string]int{"uni_sensitive_result": 3000},
	})
	if _, err, code := r.InterventionAnswer(newMockContext().withPrivate(true), "q"); err == nil || code != 10167 {
		t.Fatalf("InterventionAnswer(unmarshal err) = %v,%d", err, code)
	}
}

// TestGetResultRouting — FUNC-0xd4cb40：遗留 key → Check（dependency 服务命中）；
// 其余 key → getApiResult（SO 代理命中）；第二 bool 丢弃（isHit=第一 bool）。
func TestGetResultRouting(t *testing.T) {
	r := &repo{}
	checkHits := 0
	useEnv(t, "shbt")
	proxy.respond(http.StatusOK, []byte(`[{"query":"w","action":1,"hit_word":"hw"}]`))
	srvCheck := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		checkHits++
		w.Write([]byte(`{"errno":0,"result":{"suggest":"block"}}`))
	}))
	defer srvCheck.Close()
	useConfig(t, map[string]any{
		"dependency_adr_idc": map[string]any{"sensitive_result": map[string]string{"shbt": srvCheck.URL}},
		"timeout_config":     map[string]int{"sensitive_result": 3000, "api_sensitive_result": 3000},
	})
	if isHit, word, err, code := r.GetResult(newMockContext().withPrivate(true).withKey(legacyAPIKey1), "w", "q"); err != nil || code != 0 || !isHit || word != "" {
		t.Fatalf("GetResult(legacy) = %v,%q,%v,%d（Check 返回 word 位恒空串）", isHit, word, err, code)
	}
	if checkHits != 1 {
		t.Fatalf("checkHits = %d, want 1（遗留 key 路由到 Check）", checkHits)
	}
	// 非遗留 key → getApiResult（SO 代理）：Action=1 → 第一 bool=true、hitWord 透传
	proxy.respond(http.StatusOK, []byte(`[{"query":"w","action":1,"hit_word":"hw"}]`))
	isHit, word, err, code := r.GetResult(newMockContext().withPrivate(true).withKey("other-key"), "w", "q")
	if err != nil || code != 0 || !isHit || word != "hw" {
		t.Fatalf("GetResult(so) = %v,%q,%v,%d", isHit, word, err, code)
	}
	// 第二 bool 丢弃验证：Action=100（第二 bool=true、第一=false）→ GetResult isHit=false
	proxy.respond(http.StatusOK, []byte(`[{"query":"w","action":100,"hit_word":"hw"}]`))
	if isHit, _, err, _ := r.GetResult(newMockContext().withPrivate(true).withKey("other-key"), "w", "q"); isHit || err != nil {
		t.Fatalf("GetResult(action=100) isHit=%v err=%v（第二 bool 丢弃）", isHit, err)
	}
}

// TestGetApiResult — FUNC-0xd4cf60（经 TestMain 代理链）：五路 Action 分派/空响应/坏 JSON/
// 传输错误/1024 截取/空词短路。errCode 10160/10161（勘误 c）。
func TestGetApiResult(t *testing.T) {
	r := &repo{}
	useConfig(t, map[string]any{"timeout_config": map[string]int{"api_sensitive_result": 3000}})
	c := newMockContext().withPrivate(true)

	// 空词/纯换行短路：零请求（proxy 快照不变）
	host0, _, _, _, _ := proxy.snapshot()
	if b1, b2, hw, err, code := r.getApiResult(c, ""); b1 || b2 || hw != "" || err != nil || code != 0 {
		t.Fatalf("empty word = %v,%v,%q,%v,%d", b1, b2, hw, err, code)
	}
	if b1, b2, hw, err, code := r.getApiResult(c, "\n"); b1 || b2 || hw != "" || err != nil || code != 0 {
		t.Fatalf("newline word = %v,%v,%q,%v,%d", b1, b2, hw, err, code)
	}
	host1, _, _, _, _ := proxy.snapshot()
	if host0 != host1 {
		t.Fatalf("short-circuit issued request to %q", host1)
	}

	// Action 分派四路
	cases := []struct {
		body   string
		b1, b2 bool
		hw     string
	}{
		{`[{"query":"w","action":0,"hit_word":"hw0"}]`, false, false, "hw0"},
		{`[{"query":"w","action":100,"hit_word":"hw100"}]`, false, true, "hw100"},
		{`[{"query":"w","action":1,"hit_word":"hw1"}]`, true, false, "hw1"},
		{`[{"query":"w","action":7,"hit_word":"ignored"}]`, true, false, ""},
	}
	for i, tc := range cases {
		proxy.respond(http.StatusOK, []byte(tc.body))
		b1, b2, hw, err, code := r.getApiResult(c, "w")
		if b1 != tc.b1 || b2 != tc.b2 || hw != tc.hw || err != nil || code != 0 {
			t.Fatalf("case %d: got %v,%v,%q,%v,%d; want %v,%v,%q,nil,0", i, b1, b2, hw, err, code, tc.b1, tc.b2, tc.hw)
		}
	}
	// 请求形态：SO 域名 Host + 97B 路径 + text/plain
	host, path, _, header, _ := proxy.snapshot()
	if host != "10.202.5.65:9601" || path != "/mod_sensitiveword/Match/" {
		t.Fatalf("req target = %q%q", host, path)
	}
	if q := proxy.lastQuery.Encode(); q != "aiso_dbg_json=1&b=1&client=gpt&is_one=1&pd=1&pid=18&product=inner_check" {
		t.Fatalf("query = %q", q)
	}
	if v := header.Get("Content-Type"); v != "text/plain" {
		t.Fatalf("Content-Type = %q", v)
	}
	// 尾 1024B 截取（len>1024）
	long := strings.Repeat("p", 2000) + "TAIL"
	proxy.respond(http.StatusOK, []byte(`[{"action":0,"hit_word":"x"}]`))
	if _, _, _, _, _ = r.getApiResult(c, long); string(proxy.lastBody) != long[len(long)-1024:] {
		t.Fatalf("body tail len = %d, want 1024 tail", len(proxy.lastBody))
	}
	// 空响应数组 → 10161 fundamental
	proxy.respond(http.StatusOK, []byte(`[]`))
	if b1, b2, hw, err, code := r.getApiResult(c, "w"); b1 || b2 || hw != "" || err == nil || code != 10161 || err.Error() != "unmarshal sensitive word response err" {
		t.Fatalf("empty resp = %v,%v,%q,%v,%d", b1, b2, hw, err, code)
	}
	// 坏 JSON → 10161
	proxy.respond(http.StatusOK, []byte("garbage"))
	if b1, b2, hw, err, code := r.getApiResult(c, "w"); b1 || b2 || hw != "" || err == nil || code != 10161 {
		t.Fatalf("bad json = %v,%v,%q,%v,%d", b1, b2, hw, err, code)
	}
	// 传输错误（代理断连）→ errors.Wrap → 10160
	proxy.abortNext()
	if b1, b2, hw, err, code := r.getApiResult(c, "w"); b1 || b2 || hw != "" || err == nil || code != 10160 {
		t.Fatalf("transport err = %v,%v,%q,%v,%d", b1, b2, hw, err, code)
	}
}

// TestGetAiCloudImageResult — FUNC-0xd4dd20（经 TestMain 代理链）：认证链标准库复算/
// PASS·REVIEW 未命中/hit/Errcode≠0（Wrap(nil)=nil 勘误 g 钉扎）/10450/10451。
func TestGetAiCloudImageResult(t *testing.T) {
	r := &repo{}
	c := newMockContext().withPrivate(true)

	build := func(suggest string, errcode int) []byte {
		return []byte(fmt.Sprintf(`{"errcode":%d,"errmsg":"","data":{"taskid":"t1","request_time":1,"cost":0.5,"body":{"sid":"s","image_id":"i","image":"img","suggest_summary":%q,"suggest_business_model_desc":"dsc","items":[]}}}`, errcode, suggest))
	}
	// PASS → false,nil,0 + 认证链复算
	proxy.respond(http.StatusOK, build("PASS", 0))
	b1, err, code := r.GetAiCloudImageResult(c, "imgdata", "jpg")
	if b1 || err != nil || code != 0 {
		t.Fatalf("PASS = %v,%v,%d", b1, err, code)
	}
	host, path, _, header, body := proxy.snapshot()
	if host != "ai.zyun.360.cn" || path != "/v1/verify/image" {
		t.Fatalf("req target = %q%q", host, path)
	}
	form := parseFormBody(t, body)
	if form.Get("template_id") != "168388621735273762992439" || form.Get("image") != "imgdata" || form.Get("image_type") != "JPG" {
		t.Fatalf("form = %v", form)
	}
	if v := header.Get("Auth-Ver"); v != "1.0" {
		t.Fatalf("Auth-Ver = %q", v)
	}
	// 全链复算：排序参数 image/image_type/template_id → 双 MD5+盐 → HMAC-SHA1 → base64
	nowTime, randNum := header.Get("Auth-Time"), header.Get("Rand-Num")
	strParams := "image=imgdata" + "image_type=JPG" + "template_id=168388621735273762992439"
	first := md5.Sum([]byte(strParams))
	second := md5.Sum([]byte(hex.EncodeToString(first[:]) + randNum))
	splice := aiCloudAK + "\n" + nowTime + "\n" + randNum + "\n" + hex.EncodeToString(second[:])
	mac := hmac.New(sha1.New, []byte(aiCloudSK))
	mac.Write([]byte(splice))
	wantAuth := aiCloudAK + ":" + base64.StdEncoding.EncodeToString(mac.Sum(nil))
	if got := header.Get("Authorization"); got != wantAuth {
		t.Fatalf("Authorization = %q, want %q", got, wantAuth)
	}
	// REVIEW → false,nil,0
	proxy.respond(http.StatusOK, build("REVIEW", 0))
	if b1, err, code := r.GetAiCloudImageResult(c, "i2", "png"); b1 || err != nil || code != 0 {
		t.Fatalf("REVIEW = %v,%v,%d", b1, err, code)
	}
	// 命中（非 PASS/REVIEW）→ true,nil,0
	proxy.respond(http.StatusOK, build("BLOCK", 0))
	if b1, err, code := r.GetAiCloudImageResult(c, "i3", "webp"); !b1 || err != nil || code != 0 {
		t.Fatalf("hit = %v,%v,%d", b1, err, code)
	}
	// Errcode≠0 → Wrap(nil)=nil → (false, nil, 10450)（勘误 g 钉扎）
	proxy.respond(http.StatusOK, build("PASS", 500))
	b1, err, code = r.GetAiCloudImageResult(c, "i4", "jpg")
	if b1 || err != nil || code != 10450 {
		t.Fatalf("Errcode≠0 = %v,%v,%d; want false,nil,10450（pkg/errors.Wrap(nil,msg)=nil）", b1, err, code)
	}
	// 坏 JSON → fundamental → 10451
	proxy.respond(http.StatusOK, []byte("<html>"))
	if b1, err, code := r.GetAiCloudImageResult(c, "i5", "jpg"); b1 || err == nil || code != 10451 || err.Error() != "unmarshal aicloud image sensitive response err" {
		t.Fatalf("bad json = %v,%v,%d", b1, err, code)
	}
	// 传输错误 → Wrap → 10450
	proxy.abortNext()
	if b1, err, code := r.GetAiCloudImageResult(c, "i6", "jpg"); b1 || err == nil || code != 10450 {
		t.Fatalf("transport err = %v,%v,%d", b1, err, code)
	}
}

// TestEntityJSONRoundTrip — sensitive_word_entity 类型 tag 往返（getApiResult/GetAiCloud
// Unmarshal 契约面）。
func TestEntityJSONRoundTrip(t *testing.T) {
	var swrs []sensitive_word_entity.SensitiveWordResponse
	in := `[{"query":"q","action":100,"hit_word":"hw","ai_black_status":1,"so_black_list":[3,5]}]`
	if err := json.Unmarshal([]byte(in), &swrs); err != nil {
		t.Fatalf("SensitiveWordResponse unmarshal: %v", err)
	}
	if swrs[0].Action != 100 || swrs[0].HitWord != "hw" || swrs[0].AiBlackStatus != 1 || len(swrs[0].SoBlackList) != 2 {
		t.Fatalf("round-trip = %+v", swrs[0])
	}
	var rif sensitive_word_entity.RespImageFormat
	in2 := `{"errcode":7,"errmsg":"em","data":{"taskid":"t","request_time":9,"cost":1.5,"body":{"sid":"s","image":"im","suggest_summary":"BLOCK","suggest_business_model":"bm","suggest_business_model_desc":"dd","items":[{"errno":1,"errmsg":"x","business_model":"bm2","score":0.9,"label":"lb","second_labels":{"k":1}}],"matched_item":"mi","matched_list":"ml"}}}`
	if err := json.Unmarshal([]byte(in2), &rif); err != nil {
		t.Fatalf("RespImageFormat unmarshal: %v", err)
	}
	b := rif.Data.Body
	if rif.Errcode != 7 || b.SuggestSummary != "BLOCK" || b.SuggestSuggestModel != "bm" || b.SuggestSuggestModelDesc != "dd" || len(b.Items) != 1 || b.Items[0].Score != 0.9 || b.Items[0].SecondLabels == nil {
		t.Fatalf("round-trip = %+v", rif)
	}
}
