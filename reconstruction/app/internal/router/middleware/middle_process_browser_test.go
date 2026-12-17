// P07-B44 W12 波2a browser 族交付测试（middle_process_browser.go 九函数）。
// 复用同包 B42/W12 测试面（testCache/w12RedisCache/w12Chain/w12Headers/w12Captured）；
// datasets.Crawl 外呼目标为内网 rag 域——沙盒内连接必败，getUrlContent 按生产 err 门
// 返回空串（无真实外呼成功路径，离线闭合）。
package middleware

import (
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"

	"app/internal/web/code"
	"app/internal/web/service/chat_service"

	"go.uber.org/zap"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// browserGetter / browserCore — ProcessBrowser getter 与直呼核断言面（B42 Middleware
// 接口之外的新方法；直呼面用真实捕获 Context，不造 Context 假体）。
type browserGetter interface {
	ProcessBrowser() gin_core.HandlerFunc
}

type browserCore interface {
	doProcessBrowser(c gin_core.Context) (int, int, string)
	updateParamByBrowser(c gin_core.Context, param chat_service.CompletionsParam) (chat_service.CompletionsParam, error, int)
	getUrlContent(c gin_core.Context, url string, rstLen int) string
}

// runBrowserChain — 真实装配 + w12Chain 单请求分发，返回响应面。
func runBrowserChain(t *testing.T, body string) *httptest.ResponseRecorder {
	t.Helper()
	tc := &testCache{Repo: &w12RedisCache{}}
	logger := zap.NewNop()
	mw := New(logger, tc)
	bg, ok := mw.(browserGetter)
	if !ok {
		t.Fatalf("New result lacks ProcessBrowser")
	}
	return w12Chain(t, logger, tc, []gin_core.HandlerFunc{bg.ProcessBrowser()}, "/w12/echo", body, w12Headers())
}

func runBrowserChainHold(t *testing.T, body string) *httptest.ResponseRecorder {
	t.Helper()
	tc := &testCache{Repo: &w12RedisCache{}}
	logger := zap.NewNop()
	mw := New(logger, tc)
	bg, ok := mw.(browserGetter)
	if !ok {
		t.Fatalf("New result lacks ProcessBrowser")
	}
	return w12ChainHold(t, logger, tc, []gin_core.HandlerFunc{bg.ProcessBrowser()}, "/w12/echo", body, w12Headers())
}

// browserBody / browserTools — 请求体装配工具。
func browserBody(tools string, messages string) string {
	return `{"model":"test-model","messages":` + messages + `,"tools":` + tools + `}`
}

// browserTool — 单个 browser 工具（多 URL 同一 open_url，对应 asm n=len(Url) 语义）。
func browserTool(urls ...string) string {
	q := make([]string, len(urls))
	for i, u := range urls {
		q[i] = `"` + u + `"`
	}
	return `[{"type":"browser","browser":{"open_url":{"url":[` + strings.Join(q, ",") + `]}}}]`
}

// browserSystemContent — 提取 terminal 回显 body 中重写后 messages[0].Content 字符串。
func browserSystemContent(t *testing.T, w *httptest.ResponseRecorder) string {
	t.Helper()
	var resp struct {
		Body string `json:"body"`
	}
	if err := json.Unmarshal(w.Body.Bytes(), &resp); err != nil {
		t.Fatalf("unmarshal echo: %v", err)
	}
	var param struct {
		Messages []struct {
			Role    string `json:"role"`
			Content any    `json:"content"`
		} `json:"messages"`
	}
	if err := json.Unmarshal([]byte(resp.Body), &param); err != nil {
		t.Fatalf("unmarshal param: %v", err)
	}
	if len(param.Messages) == 0 {
		t.Fatalf("no messages")
	}
	sys, ok := param.Messages[0].Content.(string)
	if !ok {
		t.Fatalf("system content not string: %T %+v", param.Messages[0].Content, param.Messages[0])
	}
	return sys
}

// TestW12ProcessBrowserNoTool — 无 browser 工具：S1 cnt==0 透传出口；terminal 收到
// 与请求原文一致的 body（do 层三次回卷 + 全结构体透传 marshal）。
func TestW12ProcessBrowserNoTool(t *testing.T) {
	body := browserBody("[]", `[{"role":"user","content":"hi"}]`)
	w := runBrowserChainHold(t, body)
	if w.Code != 200 {
		t.Fatalf("code=%d body=%s", w.Code, w.Body.String())
	}
	var resp struct {
		Body string `json:"body"`
	}
	if err := json.Unmarshal(w.Body.Bytes(), &resp); err != nil {
		t.Fatalf("unmarshal: %v", err)
	}
	// do 层回卷③=全结构体 marshal（字段补 null 归一化），按语义字段比对而非字节比对。
	var gotParam, wantParam map[string]any
	if err := json.Unmarshal([]byte(resp.Body), &gotParam); err != nil {
		t.Fatalf("unmarshal got: %v", err)
	}
	if err := json.Unmarshal([]byte(body), &wantParam); err != nil {
		t.Fatalf("unmarshal want: %v", err)
	}
	for _, k := range []string{"model", "messages"} {
		gk, _ := json.Marshal(gotParam[k])
		wk, _ := json.Marshal(wantParam[k])
		if string(gk) != string(wk) {
			t.Fatalf("field %q: got %s want %s", k, gk, wk)
		}
	}
	if _, ok := w12Captured.Get("process_browser_cost"); !ok { // 键 20B@0x1103548
		t.Fatalf("process_browser_cost key missing")
	}
}

// TestW12ProcessBrowserDuplicateTools — 双 browser 工具：S1 cnt>1 → errno 10108
// （0xe88490 MOV ECX,0x277c）→ do 层特判 400/1001（0xe87c80）→ func1 信封
// Error.Code="10108"（FormatInt 0xe8756c）、Content-Type application/json; charset=utf-8。
func TestW12ProcessBrowserDuplicateTools(t *testing.T) {
	twoTools := `[{"type":"browser","browser":{"open_url":{"url":["http://127.0.0.1:1/a"]}}},` +
		`{"type":"browser","browser":{"open_url":{"url":["http://127.0.0.1:1/b"]}}}]`
	w := runBrowserChain(t, browserBody(twoTools, `[{"role":"user","content":"hi"}]`))
	if w.Code != 400 {
		t.Fatalf("code=%d body=%s", w.Code, w.Body.String())
	}
	var env struct {
		Error struct {
			Code    string `json:"code"`
			Message string `json:"message"`
		} `json:"error"`
	}
	if err := json.Unmarshal(w.Body.Bytes(), &env); err != nil {
		t.Fatalf("unmarshal: %v", err)
	}
	if env.Error.Code != "1001" { // do 特判固定 errCode=1001（0xe87cb1 EBX=0x3e9）
		t.Fatalf("code=%q body=%s", env.Error.Code, w.Body.String())
	}
	if env.Error.Message != code.Text(10108) {
		t.Fatalf("message=%q want codeText[10108]=%q", env.Error.Message, code.Text(10108))
	}
	if ct := w.Header().Get("Content-Type"); ct != "application/json; charset=utf-8" {
		t.Fatalf("content-type=%q", ct)
	}
}

// TestW12ProcessBrowserSingleBrowserOffline — 单 browser 单 URL：S4 扇出（wg+goroutine）
// → Crawl 离线失败 → 内容空串 → S5 拼接 "[1](url:..)\n" 非空 → S7a 前置 system 消息
// （85B 格式串 0x1137bd3）。多 URL 并发会触发 beego httplib 共享 defaultSetting.
// FilterChains（cap4）append 原地写的依赖级 race（B41 既有面，asm 与源级同构，非本
// 文件引入），-race 面以单 URL 规避；见报告披露。
func TestW12ProcessBrowserSingleBrowserOffline(t *testing.T) {
	w := runBrowserChain(t, browserBody(browserTool("http://127.0.0.1:1/a"),
		`[{"role":"user","content":"hi"}]`))
	if w.Code != 200 {
		t.Fatalf("code=%d body=%s", w.Code, w.Body.String())
	}
	var resp struct {
		Body string `json:"body"`
	}
	if err := json.Unmarshal(w.Body.Bytes(), &resp); err != nil {
		t.Fatalf("unmarshal echo: %v", err)
	}
	var param struct {
		Messages []struct {
			Role    string `json:"role"`
			Content any    `json:"content"`
		} `json:"messages"`
	}
	if err := json.Unmarshal([]byte(resp.Body), &param); err != nil {
		t.Fatalf("unmarshal param: %v", err)
	}
	if len(param.Messages) != 2 || param.Messages[0].Role != "system" {
		t.Fatalf("messages=%+v", param.Messages)
	}
	sys, ok := param.Messages[0].Content.(string)
	if !ok {
		t.Fatalf("system content not string: %T", param.Messages[0].Content)
	}
	if !strings.HasPrefix(sys, "现在是") || !strings.Contains(sys, "文本如下：") {
		t.Fatalf("format head missing: %q", sys)
	}
	for _, tag := range []string{"[1](url:http://127.0.0.1:1/a)\n"} {
		if !strings.Contains(sys, tag) {
			t.Fatalf("missing %q in %q", tag, sys)
		}
	}
	if param.Messages[1].Role != "user" || param.Messages[1].Content != "hi" {
		t.Fatalf("original message displaced: %+v", param.Messages[1])
	}
}

// TestW12ProcessBrowserSystemStringMerge — S7b：system Content 为 string →
// newContent=inputStr+"\n"+sTmp（concatstring3）。
func TestW12ProcessBrowserSystemStringMerge(t *testing.T) {
	w := runBrowserChain(t, browserBody(browserTool("http://127.0.0.1:1/a"),
		`[{"role":"system","content":"base"},{"role":"user","content":"hi"}]`))
	if w.Code != 200 {
		t.Fatalf("code=%d body=%s", w.Code, w.Body.String())
	}
	if sys := browserSystemContent(t, w); !strings.HasPrefix(sys, "base\n现在是") {
		t.Fatalf("merged content=%q", sys)
	}
}

// TestW12ProcessBrowserSystemArrayMerge — S7b 三型分派：[]any{"x",{"k":"v"}} →
// string 元素直拼 + map[string]any 值 string 拼（hash 0x778cdb8/0xd99de76/0x38a195a4）。
func TestW12ProcessBrowserSystemArrayMerge(t *testing.T) {
	body := `{"model":"test-model","messages":[{"role":"system","content":["x",{"k":"v"}]},` +
		`{"role":"user","content":"hi"}],"tools":` + browserTool("http://127.0.0.1:1/a") + `}`
	w := runBrowserChain(t, body)
	if w.Code != 200 {
		t.Fatalf("code=%d body=%s", w.Code, w.Body.String())
	}
	if sys := browserSystemContent(t, w); !strings.HasPrefix(sys, "xv\n现在是") {
		t.Fatalf("merged content=%q", sys)
	}
}

// TestW12ProcessBrowserDirectCore — doProcessBrowser/updateParamByBrowser/getUrlContent
// 直呼（真实捕获 Context）：无工具透传 / 双工具 10108 / 空 Url S2 透传 / Crawl err 空串。
func TestW12ProcessBrowserDirectCore(t *testing.T) {
	c := browserCtx(t)
	m := New(zap.NewNop(), &testCache{Repo: &w12RedisCache{}}).(browserCore)

	// 无工具 → 原样透传（param,nil,0）。
	p1 := browserParam(`[]`)
	out, err, errno := m.updateParamByBrowser(c, p1)
	if err != nil || errno != 0 || len(out.Messages) != 1 {
		t.Fatalf("no-tool passthrough: err=%v errno=%d out=%+v", err, errno, out)
	}

	// 双工具 → errno 10108 + errors.New(codeText[10108])（0xe884b1 errorString newobject）。
	p2 := browserParam(`[{"type":"browser","browser":{"open_url":{"url":["u1"]}}},{"type":"browser","browser":{"open_url":{"url":["u2"]}}}]`)
	if _, err, errno := m.updateParamByBrowser(c, p2); err == nil || errno != 10108 {
		t.Fatalf("dup tools: err=%v errno=%d", err, errno)
	}

	// 单工具 Url 空 → S2 透传（0xe880a8 JZ）。
	p3 := browserParam(`[{"type":"browser","browser":{"open_url":{"url":[]}}}]`)
	if _, err, errno := m.updateParamByBrowser(c, p3); err != nil || errno != 0 {
		t.Fatalf("empty url: err=%v errno=%d", err, errno)
	}

	// getUrlContent err 门（0xe8936e TEST RCX）：连接必败 URL → 空串。
	if got := m.getUrlContent(c, "http://127.0.0.1:1/nope", 100); got != "" {
		t.Fatalf("want empty on crawl err, got %q", got)
	}
}

// TestW12ProcessBrowserFanoutWait — S4/S5 真实 wg.Wait 全链（预算除法 *rstLen/urlCnt
// @0xe891d8；wg.Done 先于 recover 的 LIFO 出口序不卡 Wait）。单 URL：并发 Crawl 的
// beego defaultSetting.FilterChains 依赖级 race 见 SingleBrowserOffline 注。
func TestW12ProcessBrowserFanoutWait(t *testing.T) {
	c := browserCtx(t)
	m := New(zap.NewNop(), &testCache{Repo: &w12RedisCache{}}).(browserCore)
	out, err, errno := m.updateParamByBrowser(c, browserParam(browserTool("http://127.0.0.1:1/a")))
	if err != nil || errno != 0 {
		t.Fatalf("fanout: err=%v errno=%d", err, errno)
	}
	if len(out.Messages) != 2 || out.Messages[0].Role != "system" {
		t.Fatalf("messages=%+v", out.Messages)
	}
}

// --- 直呼支撑工具 ---

// browserCtx — 直呼核用 stub Context（mux 装配一次简单路由并捕获）。
func browserCtx(t *testing.T) gin_core.Context {
	t.Helper()
	mux, err := gin_core.New(zap.NewNop(), gin_core.WithDisablePrometheus())
	if err != nil {
		t.Fatalf("gin_core.New: %v", err)
	}
	var captured gin_core.Context
	g := mux.Group("/bcap")
	g.POST("/cap", func(c gin_core.Context) {
		captured = c
		c.JSON(200, map[string]string{})
	})
	req, err := http.NewRequest(http.MethodPost, "/bcap/cap", strings.NewReader("{}"))
	if err != nil {
		t.Fatalf("new request: %v", err)
	}
	mux.ServeHTTP(httptest.NewRecorder(), req)
	if captured == nil {
		t.Fatalf("ctx not captured")
	}
	return captured
}

// browserParam — CompletionsParam 构造（tools JSON 直给）。
func browserParam(tools string) chat_service.CompletionsParam {
	var p chat_service.CompletionsParam
	raw := browserBody(tools, `[{"role":"user","content":"hi"}]`)
	if err := json.Unmarshal([]byte(raw), &p); err != nil {
		panic(err)
	}
	return p
}
