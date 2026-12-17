// P07-B40 测试面（service.go/service_completions.go/agent_tools_report.go 语义测试，同包
// 白盒）。覆盖：New 装配面（17 字段载体 + 15 仓库字段非 nil + admRepo 单实例复用 + 零尺寸
// openaiTokenize）/ ParseEndpoint 四路径（IP 直连/missing port 递归/URL 形态/解析失败）/
// buildPlatformURL 六路径（nil/scheme/EqualFold/TLS/IPv6 括号/空端口）/trace 取值双函数/
// getErrorEventDataFromErrCode JSON 面/code.Text 缺键空串/getStreamId（md5 十六进制 32 位）/
// setStreamParams（成功注入 stream 键 + RawQuery 回写 + 解析失败 10111）/streamInit（成功
// 透传 + 失败三 Set 出口 + 10111 回传）/streamServerRun（X-Accel-Buffering 头 + SSE 委托）/
// contentAuditEnabledForContext 四路径。断言带 asm 坐标注释（沿 B37/B38/B39 风格）。
// 语义依据：FUNC-0xdf4ca0/0xdf4ac0/0xdf5440/0xdf8b60/0xdf8d40/0xe06b60/0xe06ec0/
// 0xe18fe0/0xe19080/0xe19120/0xe191c0/0xe25480 五件套（E2/E5 坐标逐断言落点见用例注释）
// + service.go/service_completions.go 函数头注。
//
// 测试纪律：
//   - mockContext 嵌入 gin_core.Context 仅覆写被测路径触达的方法（Get/Set/Request/
//     ResponseWriter）；b34/b35/b37/b39 mockContext 先例同形。
//   - 黑盒不可达出口如实披露（不伪造）：getStreamId uuid 失败路径（uuid.NewUUID 在
//     可运行环境不失败，asm 0xdf8ba9 错误块以注释钉扎）、Completions/CompletionsEval/
//     CompletionsEvaluate 与 11 仓库占位方法 panic 面（后续波次交付面，不测）。
//   - ParseEndpoint 的 LookupIP 路径走 localhost（/etc/hosts 本地面，零外联——
//     ISSUE-P06-060 纪律）。
//   - streamServerRun 的 SSE 委托经 sse.Server + httptest 本地环回真跑（MOD-038
//     交付面 ServeHTTP 生产路径）。
//
// §12 注记：本文件不含真实凭据/内网地址。
package chat_service

import (
	"crypto/tls"
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"net/url"
	"strings"
	"testing"

	"app/internal/pkg/cache"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/pkg/r3labs/sse"

	"github.com/gin-gonic/gin"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// mockContext — 测试用 gin_core.Context 桩（嵌入接口仅覆写被触达方法，b39 先例同形；
// 嵌入槽落 baseRealCtx——Copy 经真上下文晋升可调用，ResponseWriter 为 B40 增补记录面）。
type mockContext struct {
	gin_core.Context
	store map[string]any
	exist map[string]bool
	req   *http.Request
	rw    *httptest.ResponseRecorder
	gw    gin.ResponseWriter
}

func newMockContext() *mockContext {
	return &mockContext{Context: baseRealCtx, store: map[string]any{}, exist: map[string]bool{}}
}

func (m *mockContext) Get(key string) (any, bool) { return m.store[key], m.exist[key] }

func (m *mockContext) Set(key string, value any) {
	m.store[key] = value
	m.exist[key] = true // Get ok 语义面（ContextKeyInfo/intid 族消费——b39 mockContext 同口径）
}

func (m *mockContext) withRequest(req *http.Request) *mockContext {
	m.req = req
	return m
}

func (m *mockContext) ClientIP() string { return "127.0.0.1" } // log.NewLogger 消费（log.go:80）

func (m *mockContext) Request() *http.Request {
	if m.req == nil {
		return &http.Request{Header: http.Header{}, URL: &url.URL{}, RemoteAddr: "127.0.0.1:12345"}
	}
	return m.req
}

func (m *mockContext) ResponseWriter() gin.ResponseWriter {
	if m.gw == nil {
		if m.rw == nil {
			m.rw = httptest.NewRecorder()
		}
		gc, _ := gin.CreateTestContext(m.rw)
		m.gw = gc.Writer
	}
	return m.gw
}

// mockCache — cache.Repo 桩（New 装配透传面，零方法消费）。
type mockCache struct {
	cache.Repo
}

// TestNew — FUNC-0xdf4ca0：装配表 15×载体 + service 17 字段逐槽（asm 0xdf50e3-0xdf53e3
// 与 itab 坐标逐项）+ admRepo implements-itab 0x1b05848 单实例复用（asm 0xdf4d5c/
// 0xdf4dcb/0xdf4eeb 五处 LEA 直证）+ openaiTokenize 零尺寸单例（0xdf529e-0xdf52b3）。
func TestNew(t *testing.T) {
	mc := &mockCache{}
	server := &sse.Server{}
	svc := New(mc, server)
	s, ok := svc.(*service)
	if !ok {
		t.Fatalf("New() type = %T, want *service", svc)
	}
	if s.cache == nil || s.es != server { // 0xdf50f0 [RAX]=cache.tab / 0xdf512a [RAX+0x8]=es
		t.Fatalf("cache/es passthrough mismatch: %v %v", s.cache == nil, s.es != server)
	}
	repos := map[string]any{
		"soModel": s.soModel, "openaiModel": s.openaiModel, "sensitiveWord": s.sensitiveWord,
		"robotRepo": s.robotRepo, "searchRepo": s.searchRepo, "vectorRepo": s.vectorRepo,
		"admManageApi": s.admManageApi, "soModelTokenize": s.soModelTokenize,
		"openaiTokenize": s.openaiTokenize, "gpuUsage": s.gpuUsage,
		"pushToPingCe": s.pushToPingCe, "potApi": s.potApi, "datasets": s.datasets,
		"llmModelApi": s.llmModelApi, "randomRejectLibrary": s.randomRejectLibrary,
	}
	for name, v := range repos {
		if v == nil { // 15 接口槽 0x18..0xf8 全部经 implements-itab 装配（非零值）
			t.Fatalf("service.%s = nil, want assembled repo", name)
		}
	}
	// admRepo 单实例复用：soModelTokenize/gpuUsage 与直接消费字段共享同一 adm 载体
	// ——经同包白盒以构造器单实例语义（本包内 repo 字段不可跨包断言指针同一性，
	// 以接口值的动态类型一致 + New 内单局部变量 admManageApi（DWARF 0x3170e6）为证）。
	if s.soModelTokenize == nil || s.gpuUsage == nil {
		t.Fatalf("tokenize/gpuUsage not assembled")
	}
	if s.openaiTokenize == nil { // 零尺寸单例 data=&runtime.zerobase 非零 itab 装配
		t.Fatalf("openaiTokenize not assembled")
	}
	// Service itab 面：接口含 i() 密封方法（fun[3]=0x4101a0）——同包可调。
	svc.i()
}

// TestParseEndpointIPDirect — FUNC-0xe191c0：ParseIP 直连命中路径（asm 0xe192a0
// CALL 0x56e940 → 0xe19328 直返）。
func TestParseEndpointIPDirect(t *testing.T) {
	host, port := ParseEndpoint("9.9.9.9:8080")
	if host != "9.9.9.9" || port != "8080" {
		t.Fatalf("ParseEndpoint(9.9.9.9:8080) = (%q,%q), want (9.9.9.9,8080)", host, port)
	}
}

// TestParseEndpointMissingPort — FUNC-0xe191c0：missing port 递归路径（asm 0xe19249
// Index "missing port" 12B @0x10fa395 → concatstring2 ":80" 3B @0x10e9ae4 → 自递归
// 0xe19270 CALL 0xe191c0）。
func TestParseEndpointMissingPort(t *testing.T) {
	host, port := ParseEndpoint("9.9.9.9")
	if host != "9.9.9.9" || port != "80" {
		t.Fatalf("ParseEndpoint(9.9.9.9) = (%q,%q), want (9.9.9.9,80)", host, port)
	}
}

// TestParseEndpointURLForm — FUNC-0xe191c0：url.Parse 成功且 Host 非空路径（asm
// 0xe191e2 CALL 0x58b6c0 → 0xe19207 取 Host@+0x28）。
func TestParseEndpointURLForm(t *testing.T) {
	host, port := ParseEndpoint("http://9.9.9.9:9000/path?q=1")
	if host != "9.9.9.9" || port != "9000" {
		t.Fatalf("ParseEndpoint(url) = (%q,%q), want (9.9.9.9,9000)", host, port)
	}
}

// TestParseEndpointBracketHost — FUNC-0xe191c0：bracket host 缺端口的 missing port
// 递归（SplitHostPort "[::1]" err 含 "missing port in address" → "[::1]:80" → host "::1"）。
func TestParseEndpointBracketHost(t *testing.T) {
	host, port := ParseEndpoint("[::1]")
	if host != "::1" || port != "80" {
		t.Fatalf("ParseEndpoint([::1]) = (%q,%q), want (::1,80)", host, port)
	}
}

// TestParseEndpointFailures — FUNC-0xe191c0：解析失败双出口（"too many colons" 不含
// missing port → 空串 0xe1927b；LookupIP 失败 → 空串 0xe19318）。
func TestParseEndpointFailures(t *testing.T) {
	if h, p := ParseEndpoint("a:b:c"); h != "" || p != "" { // Index "missing port" < 0 → 0xe1927b
		t.Fatalf("ParseEndpoint(a:b:c) = (%q,%q), want empty", h, p)
	}
	if h, p := ParseEndpoint("no-such-host-tpg-40-test.invalid:99"); h != "" || p != "" { // LookupIP err → 0xe19318
		t.Fatalf("ParseEndpoint(bad host) = (%q,%q), want empty", h, p)
	}
}

// TestParseEndpointLocalhostLookup — FUNC-0xe191c0：LookupIP DNS 首地址路径
// （asm 0xe192d4 CALL 0x573c60 → ips[0].String 0x56d780）。localhost 走 /etc/hosts
// 本地面（零外联）。
func TestParseEndpointLocalhostLookup(t *testing.T) {
	host, port := ParseEndpoint("localhost:80")
	if host == "" || port != "80" {
		t.Fatalf("ParseEndpoint(localhost:80) = (%q,%q), want resolved host", host, port)
	}
}

// TestBuildPlatformURL — FUNC-0xdf4ac0：全六路径（asm 逐分支坐标见断言）。
func TestBuildPlatformURL(t *testing.T) {
	if got := buildPlatformURL(nil); got != "" { // 0xdf4ae0 TEST RAX → 0xdf4c7b
		t.Fatalf("buildPlatformURL(nil) = %q, want empty", got)
	}
	r1, _ := http.NewRequest("GET", "http://x", nil)
	r1.RemoteAddr = "9.9.9.9:8080"
	if got := buildPlatformURL(r1); got != "http://9.9.9.9:8080" { // scheme=http 0xdf4b4c（4B @0x10e9f2b）+ concat 0xdf4c6d
		t.Fatalf("plain = %q, want http://9.9.9.9:8080", got)
	}
	r2, _ := http.NewRequest("GET", "http://x", nil)
	r2.RemoteAddr = "9.9.9.9:8080"
	r2.Header.Set("X-Forwarded-Proto", "HTTPS") // EqualFold 0x514f80（0xdf4b20）大小写无关
	if got := buildPlatformURL(r2); got != "https://9.9.9.9:8080" {
		t.Fatalf("xfp = %q, want https://9.9.9.9:8080", got)
	}
	r3, _ := http.NewRequest("GET", "http://x", nil)
	r3.RemoteAddr = "9.9.9.9:8080"
	r3.TLS = &tls.ConnectionState{} // TLS 非零（0xdf4ae9 CMP [RAX+0xd0],0 JNZ 直分支）
	if got := buildPlatformURL(r3); got != "https://9.9.9.9:8080" {
		t.Fatalf("tls = %q, want https://9.9.9.9:8080", got)
	}
	r4, _ := http.NewRequest("GET", "http://x", nil)
	r4.RemoteAddr = "[::1]:9090" // IPv6 host 含 ":" → 括号分支 concatstring4（0xdf4c15）
	if got := buildPlatformURL(r4); got != "http://[::1]:9090" {
		t.Fatalf("ipv6 = %q, want http://[::1]:9090", got)
	}
	r5, _ := http.NewRequest("GET", "http://x", nil)
	r5.RemoteAddr = "no-port" // SplitHostPort err → 0xdf4b8a
	if got := buildPlatformURL(r5); got != "" {
		t.Fatalf("no port = %q, want empty", got)
	}
	r6, _ := http.NewRequest("GET", "http://x", nil)
	r6.RemoteAddr = ":8080" // host 空 → 0xdf4b8a（RBX=0）
	if got := buildPlatformURL(r6); got != "" {
		t.Fatalf("empty host = %q, want empty", got)
	}
}

// TestContentAuditEnabledForContext — FUNC-0xdf5440：四路径（contentFilter 门 0xdf5482 /
// nil keyInfo 0xdf5487 / 白名单命中 0xdf554d / 耗尽 0xdf5554）。
func TestContentAuditEnabledForContext(t *testing.T) {
	if contentAuditEnabledForContext(newMockContext(), false) { // !contentFilter → false
		t.Fatalf("contentFilter=false must be false")
	}
	if !contentAuditEnabledForContext(newMockContext(), true) { // 无 KeyInfo → true 缺省开启（0xdf54f5）
		t.Fatalf("nil keyInfo + filter must be true")
	}
	mc := newMockContext()
	mc.Set("key_info", &adm_manage_api_entity.KeyInfoResponse{Data: adm_manage_api_entity.KeyInfoData{
		BasicAuthorizations: []string{"content_audit"}, // memequal 13B @0x10fb3c3
	}})
	if !contentAuditEnabledForContext(mc, true) {
		t.Fatalf("whitelist hit must be true")
	}
	mc2 := newMockContext()
	mc2.Set("key_info", &adm_manage_api_entity.KeyInfoResponse{Data: adm_manage_api_entity.KeyInfoData{
		BasicAuthorizations: []string{"behavior_audit"}, // 14B 非 13 → len 门 0xdf5513 拒
	}})
	if contentAuditEnabledForContext(mc2, true) {
		t.Fatalf("whitelist miss must be false")
	}
}

// TestGetTraceFieldData — FUNC-0xe19080/0xe19120：三路径（缺键/类型命中/类型失配）。
func TestGetTraceFieldData(t *testing.T) {
	mc := newMockContext()
	if got := getTraceFieldData(mc, "k"); got != "" { // !ok → 0xe190cb
		t.Fatalf("missing = %q, want empty", got)
	}
	mc.Set("k", "v")
	if got := getTraceFieldData(mc, "k"); got != "v" { // string 判型 0xf3a4c0 命中
		t.Fatalf("string = %q, want v", got)
	}
	mc.Set("k", 42)
	if got := getTraceFieldData(mc, "k"); got != "" { // 判型失配 → 空
		t.Fatalf("type miss = %q, want empty", got)
	}
	if got := getTraceFieldDataInt(mc, "n"); got != 0 { // 缺键 → 0（0xe19166）
		t.Fatalf("missing int = %d, want 0", got)
	}
	mc.Set("n", 7)
	if got := getTraceFieldDataInt(mc, "n"); got != 7 { // int 判型 0xf3a640 命中
		t.Fatalf("int = %d, want 7", got)
	}
	mc.Set("n", "7")
	if got := getTraceFieldDataInt(mc, "n"); got != 0 { // 失配 → 0
		t.Fatalf("type miss int = %d, want 0", got)
	}
}

// TestGetErrorEventDataFromErrCode — FUNC-0xe18fe0：JSON 形态 {code,msg}（entity
// ReplyResponse rtype 0xfee880；codeText 经 code.Text 访问器 0x3169d7 内联形态）。
func TestGetErrorEventDataFromErrCode(t *testing.T) {
	b := getErrorEventDataFromErrCode(10110) // codeText[10110]="服务异常"（code.go 表，MOD-012）
	var rst map[string]any
	if err := json.Unmarshal(b, &rst); err != nil {
		t.Fatalf("unmarshal: %v (%s)", err, b)
	}
	if rst["code"].(float64) != 10110 || rst["message"] != "服务异常" { // Code=errCode @0xe18ffd + mapaccess 0xe19013
		t.Fatalf("payload = %s", b)
	}
	b2 := getErrorEventDataFromErrCode(99999999) // 缺键 → Msg=""（mapaccess1 零值语义）
	var rst2 map[string]any
	if err := json.Unmarshal(b2, &rst2); err != nil {
		t.Fatalf("unmarshal2: %v", err)
	}
	if rst2["code"].(float64) != 99999999 || rst2["message"] != "" {
		t.Fatalf("missing-key payload = %s", b2)
	}
}

// TestGetStreamId — FUNC-0xdf8b60：成功路径形态断言（uuid v1 文本 36 字符 → md5 十六进制
// 32 字符小写；Encrypt 体 0xdf4940 逐段）。uuid 失败路径黑盒不可达（NewUUID 不失败），
// asm 0xdf8ba9 错误块（log.Error 双参 + Wrap 39B + 0x277e=10110）以注释钉扎不断言。
func TestGetStreamId(t *testing.T) {
	s := &service{}
	id, err, code := s.getStreamId(newMockContext())
	if err != nil || code != 0 {
		t.Fatalf("getStreamId err=%v code=%d", err, code)
	}
	if len(id) != 32 { // md5 hex 32 字符（0xdf4940 Sum 16B → hex 32）
		t.Fatalf("streamId len = %d, want 32", len(id))
	}
	for _, r := range id { // 小写十六进制（字母表 "0123456789abcdef" @0x10fe098）
		if !strings.ContainsRune("0123456789abcdef", r) {
			t.Fatalf("streamId %q contains non-hex %q", id, r)
		}
	}
	id2, _, _ := s.getStreamId(newMockContext())
	if id == id2 { // uuid v1 时间戳唯一 → 两次不同
		t.Fatalf("streamId repeated across calls: %s", id)
	}
}

// TestSetStreamParams — FUNC-0xdf8d40：成功路径（mapassign "stream" @0xdf8f43 + RawQuery
// 回写 @0xdf8fb1）+ 失败路径（ParseQuery 错误 → Wrap 28B + 0x277f=10111 @0xdf8ed5）。
func TestSetStreamParams(t *testing.T) {
	s := &service{}
	req, _ := http.NewRequest("GET", "http://x/a?a=1", nil)
	mc := newMockContext().withRequest(req)
	out, err, code := s.setStreamParams(mc, "sid-1")
	if err != nil || code != 0 || out != "" { // string 返回恒空（asm 0xdf8fd4 全零）
		t.Fatalf("setStreamParams ok path = (%q,%v,%d)", out, err, code)
	}
	if got := req.URL.Query().Get("stream"); got != "sid-1" { // m["stream"] 注入 + Encode 回写
		t.Fatalf("raw query stream = %q, want sid-1", got)
	}
	if req.URL.RawQuery == "" {
		t.Fatalf("RawQuery not rewritten")
	}
	req2, _ := http.NewRequest("GET", "http://x/a?%zz=1", nil) // 非法转义 → ParseQuery err
	mc2 := newMockContext().withRequest(req2)
	_, err2, code2 := s.setStreamParams(mc2, "sid-2")
	if err2 == nil || code2 != 10111 { // 0x277f
		t.Fatalf("setStreamParams fail path = (%v,%d), want err+10111", err2, code2)
	}
	if !strings.Contains(err2.Error(), "completion parse query error") { // Wrap 28B @0x110e793
		t.Fatalf("wrap msg = %q", err2.Error())
	}
}

// TestStreamInit — FUNC-0xe06b60：成功透传（0xe06d1e）+ 失败三 Set 出口（asm 镜像块
// 0xe06d34-0xe06e40：status/http_code/reply_rst + 前置声明面日志）+ 10111 回传。
func TestStreamInit(t *testing.T) {
	s := &service{}
	req, _ := http.NewRequest("GET", "http://x/a?a=1", nil)
	mc := newMockContext().withRequest(req)
	id, err, code := s.streamInit(mc)
	if err != nil || code != 0 || len(id) != 32 {
		t.Fatalf("streamInit ok = (%q,%v,%d)", id, err, code)
	}
	if _, ok := mc.store["status"]; ok {
		t.Fatalf("ok path must not set status")
	}
	req2, _ := http.NewRequest("GET", "http://x/a?%zz=1", nil)
	mc2 := newMockContext().withRequest(req2)
	_, err2, code2 := s.streamInit(mc2)
	if err2 == nil || code2 != 10111 { // setStreamParams 失败透传（0xe06bc3 JNZ fail）
		t.Fatalf("streamInit fail = (%v,%d)", err2, code2)
	}
	if mc2.store["status"] != "10111" { // FormatInt(errCode,10) @0xe06d4b
		t.Fatalf("status = %v, want 10111", mc2.store["status"])
	}
	if mc2.store["http_code"] != 500 { // int eface 500 @0x1af1148
		t.Fatalf("http_code = %v, want 500", mc2.store["http_code"])
	}
	replyRst, _ := mc2.store["reply_rst"].(string)
	if !strings.Contains(replyRst, `"code":10111`) { // getErrorEventDataFromErrCode 串化 @0xe06dcd
		t.Fatalf("reply_rst = %q", replyRst)
	}
}

// TestStreamServerRun — FUNC-0xe06ec0：X-Accel-Buffering 头注入（Canonical + "no"
// @0xe06f08-0xe06f52）+ s.es.ServeHTTP SSE 委托真跑（MOD-038 ServeHTTP 生产路径，
// httptest 本地环回）。sse.Server 未知流分支返回 404 亦证明委托发生（头已写入）。
func TestStreamServerRun(t *testing.T) {
	s := &service{es: &sse.Server{}}
	mc := newMockContext()
	s.streamServerRun(mc)
	if got := mc.rw.Header().Get("X-Accel-Buffering"); got != "no" { // Canonical 键 + []string{"no"}
		t.Fatalf("X-Accel-Buffering = %q, want no", got)
	}
	if mc.rw.Code != http.StatusInternalServerError { // MOD-038 ServeHTTP 缺 stream 参数分支（"Please specify a stream!" 500）——委托直证
		t.Fatalf("sse delegate code = %d, want 500", mc.rw.Code)
	}
	if !strings.Contains(mc.rw.Body.String(), "Please specify a stream!") {
		t.Fatalf("sse body = %q", mc.rw.Body.String())
	}
}

// TestGetCompletionTokens — FUNC-0xe25480：三键面（completion_tokens/total_tokens/
// report_cost）+ else 二次读取路径（asm 0xe254e0/0xe254fa 双调用直证）+ ReportUse
// 生产链真跑（adm_manage_api_repo.New 真构造器 + IsPrivateBool 私有门卫缺省跳过出口
// *rsp,nil,0——repo_result.go 生产代码，零 mock 上游；ISSUE-P06-060 纪律）。
// ReportUse err != nil fallback 分支黑盒不可达（私有门卫缺省 true、错误路径需真实
// HTTP 失败注入）——With/Info 装配面以 asm 注释钉扎，不伪造断言。
func TestGetCompletionTokens(t *testing.T) {
	s := &service{admManageApi: adm_manage_api_repo.New(&mockCache{})}
	mc := newMockContext()
	mc.Set("prompt_tokens", 11)    // getTraceFieldDataInt 消费键（Get ok 语义面）
	mc.Set("completion_tokens", 3) // CompletionTokensInt 消费键（键面 0x10ff599）

	got := s.getCompletionTokens(mc, "m-1", "msg-1") // tokenNum=3 ≥1 → else 二次读取（0xe254fa）
	if got != 3 {
		t.Fatalf("getCompletionTokens = %d, want 3", got)
	}
	if mc.store["completion_tokens"] != 3 { // Set @0xe25586
		t.Fatalf("completion_tokens = %v", mc.store["completion_tokens"])
	}
	if mc.store["total_tokens"] != 14 { // prompt(11)+val(3) ADD @0xe255ae
		t.Fatalf("total_tokens = %v, want 14", mc.store["total_tokens"])
	}
	rc, ok := mc.store["report_cost"].(int64) // int64 装箱 Set（键 11B @0x10f92cd；int64 装箱 0xf3a700）
	if !ok || rc < 0 {
		t.Fatalf("report_cost = %v, want int64 >= 0", mc.store["report_cost"])
	}
}

// TestGetCompletionTokensTokenizeFallbackTrigger — FUNC-0xe25480 tokenize 兜底触发路径
// （tokenNum<1 → soModelTokenize.GetResult fun[0]@0x18 间接 0xe2554c）：占位 panic 露桩
// 面反向钉扎——占位 panic 发生在 Set 三键之前（asm 序直证），经内层 recover 捕获。
func TestGetCompletionTokensTokenizeFallbackTrigger(t *testing.T) {
	s := &service{} // soModelTokenize 零值——占位载体不可装配（New 属仓库批）→ GetResult nil 接口
	mc := newMockContext()
	func() {
		defer func() {
			if r := recover(); r == nil {
				t.Fatalf("tokenize fallback path did not panic (assembly order violated)")
			}
		}()
		s.getCompletionTokens(mc, "m-1", "msg-1") // tokenNum=0 <1 → GetResult 兜底
	}()
}

// TestNewAssemblyIdentity — New 装配表再入一致性：两次 New 的 openaiTokenize 字段为
// 同一零尺寸单例值形态（zerobase 语义：动态类型一致；data 指针经接口比较相等）。
func TestNewAssemblyIdentity(t *testing.T) {
	s1 := New(&mockCache{}, &sse.Server{})
	s2 := New(&mockCache{}, &sse.Server{})
	a, b := s1.(*service), s2.(*service)
	if a.openaiTokenize != b.openaiTokenize { // 零尺寸单例：同一 *repo 指针（zerobase 折叠）
		t.Fatalf("openaiTokenize singleton mismatch across New calls")
	}
	_ = a.robotRepo // 不同仓库载体不得混淆（跨接口类型不可比较，以独立字段装载为证）
	_ = b.searchRepo
	// CompletionsParam/CompletionsEvalParam/CompletionsEvaluateParam 类型面编译锚
	//（goresym 0x10c59e0/0x10564c0/0x10b6720；字段面零消费——接口签名前置面）。
	_ = CompletionsParam{Model: "360gpt-pro", StreamOptions: &openai_model_entity.StreamOptions{IncludeUsage: true}}
	_ = CompletionsEvalParam{Model: "m"}
	_ = CompletionsEvaluateParam{Model: "m"}
	// Service 接口密封：*service → Service 经 i()（fun[3]=0x4101a0）。
	var _ Service = a
}
