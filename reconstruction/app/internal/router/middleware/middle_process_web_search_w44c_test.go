// P07-B44 W12 波4 交付测试（FUNC-0xe9ba60 GetSearchKeywordsResult 真实现落位）。
// 桩面：location_info_repo / llm_model_repo 接口嵌入桩（w44bSearchStub 同构收口）。
// 并发语义声明（ISSUE-P07-010 同族）：hit-path 组合链中主流程读 *searchKeywords 与
// func3 写无同步边（原图语义），经 location 桩 gate 在主流程读之后放行 func3（write-after-read
// + release 信道 HB）保 -race 绿；gotKw 值面观测归 TestW44cKeywordsWiring 直测（GSKR 真实
// 返回值入 getWebSearchResult → searchApi.GetResult 实参断言）。生产字节零同步改动。
package middleware

import (
	"encoding/json"
	"errors"
	"strings"
	"sync"
	"testing"
	"time"

	"app/internal/web/repository/api_repo/llm_model_repo"
	"app/internal/web/repository/api_repo/location_info_repo"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/repository/api_repo/search_result_repo/search_result_entity"
	"app/internal/web/service/chat_service"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// w44cLocationStub — location_info_repo.Repo 桩：捕获 ip，返回固定归属地；gate 非空时
// 阻塞直至关闭（hit-path 时序整形锚点，见文件头注）。entered 非空时在入口关闭（func3 已
// 完成 param 拷贝的可观测点——供主流程写 param 头部前等待，如 hit-path head-insert append）。
type w44cLocationStub struct {
	location_info_repo.Repo
	ip       string
	calls    int
	mu       sync.Mutex
	gate     chan struct{}
	entered  chan struct{}
	enterOne sync.Once
}

func (s *w44cLocationStub) GetResult(c gin_core.Context, ip string) (string, error, int) {
	s.mu.Lock()
	s.ip = ip
	s.calls++
	s.mu.Unlock()
	if s.entered != nil {
		s.enterOne.Do(func() { close(s.entered) })
	}
	if s.gate != nil {
		<-s.gate
	}
	return "北京市", nil, 0
}

func (s *w44cLocationStub) i() {}

func (s *w44cLocationStub) snapshot() (string, int) {
	s.mu.Lock()
	defer s.mu.Unlock()
	return s.ip, s.calls
}

// w44cSearchHook — search 桩入口钩子：等待 func3 过 param 拷贝点（location 桩 entered）
// 后再放行主流程（head-insert append 写 param 头部前的 HB 边）。
type w44cSearchHook struct {
	w44bSearchStub
	entered chan struct{}
}

func (s *w44cSearchHook) GetResult(c gin_core.Context, word string, searchKeywords []string) ([]search_result_entity.SearchResultRst, error, int) {
	if s.entered != nil {
		<-s.entered
	}
	return s.w44bSearchStub.GetResult(c, word, searchKeywords)
}

// w44cLlmStub — llm_model_repo.Repo 桩：捕获 paramJson（含 useUserToken），按 resp/err 回放。
type w44cLlmStub struct {
	llm_model_repo.Repo
	resp      string
	err       error
	calls     int
	mu        sync.Mutex
	gotParams []json.RawMessage
	gotFlags  []bool
}

func (s *w44cLlmStub) GetResult(c gin_core.Context, paramJson json.RawMessage, useUserToken bool) (json.RawMessage, error, int) {
	s.mu.Lock()
	s.calls++
	s.gotParams = append(s.gotParams, append(json.RawMessage(nil), paramJson...))
	s.gotFlags = append(s.gotFlags, useUserToken)
	s.mu.Unlock()
	if s.err != nil {
		return nil, s.err, 0
	}
	return json.RawMessage(s.resp), nil, 0
}

func (s *w44cLlmStub) i() {}

func (s *w44cLlmStub) snapshot() (int, []json.RawMessage, []bool) {
	s.mu.Lock()
	defer s.mu.Unlock()
	return s.calls, s.gotParams, s.gotFlags
}

// w44cChoicesResp — 组装 OpenaiNotStreamResponse 形态的 LLM 回放体（content 为 Choices[0]
// 的 Message.Content 原样 JSON 值，可为 string/数组/对象）。
func w44cChoicesResp(content any) string {
	b, err := json.Marshal(map[string]any{
		"choices": []map[string]any{{"message": map[string]any{"role": "assistant", "content": content}, "finish_reason": "stop"}},
	})
	if err != nil {
		panic(err)
	}
	return string(b)
}

// w44cAwaitKey — 轮询 ctx 键直至出现（func3 完成观测；stub ctx store RWMutex 提供 HB）。
func w44cAwaitKey(t *testing.T, c gin_core.Context, key string) any {
	t.Helper()
	deadline := time.Now().Add(2 * time.Second)
	for time.Now().Before(deadline) {
		if v, ok := c.Get(key); ok {
			return v
		}
		time.Sleep(2 * time.Millisecond)
	}
	t.Fatalf("key %q not set within deadline", key)
	return nil
}

// w44cAwaitKeywords — 轮询直至 keywords Set 值为 want（func3 全完成的观测点：Set 位于
// *searchKeywords 写之后；多轮复用同 ctx 时以值变化区分轮次）。
func w44cAwaitKeywords(t *testing.T, c gin_core.Context, want string) {
	t.Helper()
	deadline := time.Now().Add(2 * time.Second)
	for time.Now().Before(deadline) {
		if v, ok := c.Get("web_search_search_keywords"); ok {
			if s, _ := v.(string); s == want {
				return
			}
		}
		time.Sleep(2 * time.Millisecond)
	}
	t.Fatalf("keywords Set != %q within deadline", want)
}

// TestW44cGSKRDirectHit — 直测命中路：XFF 解析、归属地、prompt 结构（prompt_id/time/
// question/location/history）、双消息模型参数、keywords 返回与 Set 值（"|" join）。
func TestW44cGSKRDirectHit(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	c.Request().Header.Set("X-Forwarded-For", "1.2.3.4, proxy1")
	loc := &w44cLocationStub{}
	llm := &w44cLlmStub{resp: w44cChoicesResp(`{"need_search":true,"search_query":["kw1","kw2"]}`)}
	m.locationApi = loc
	m.llmModelApi = llm
	param := chat_service.CompletionsParam{
		Model: "m1",
		Messages: []openai_model_entity.Message{
			{Role: "user", Content: "q1"},
			{Role: "assistant", Content: "a1"},
			{Role: "user", Content: []any{"q2-", map[string]any{"k": "tail"}}},
			{Role: "assistant", Content: []any{"a2"}},
			{Role: "user", Content: "孤尾不拼接"}, // 无后续 assistant → 不入 history（0xe9bdcf 形态）
			{Role: "system", Content: "sys"},
		},
	}
	got := m.GetSearchKeywordsResult(c, "sq", param)
	if len(got) != 2 || got[0] != "kw1" || got[1] != "kw2" {
		t.Fatalf("keywords = %v", got)
	}
	if v, ok := c.Get("web_search_search_keywords"); !ok || v != "kw1|kw2" {
		t.Fatalf("Set value = %v %v", v, ok)
	}
	if ip, calls := loc.snapshot(); calls != 1 || ip != "1.2.3.4" {
		t.Fatalf("location calls/ip = %d %q", calls, ip)
	}
	calls, params, flags := llm.snapshot()
	if calls != 1 || len(params) != 1 {
		t.Fatalf("llm calls = %d", calls)
	}
	if flags[0] {
		t.Fatal("useUserToken must be false")
	}
	var req struct {
		Model    string `json:"model"`
		Messages []struct {
			Role    string `json:"role"`
			Content string `json:"content"`
		} `json:"messages"`
	}
	if err := json.Unmarshal(params[0], &req); err != nil {
		t.Fatalf("paramJson: %v — %s", err, params[0])
	}
	if req.Model != "360gpt-turbo-query-rewrite" {
		t.Fatalf("model = %q", req.Model)
	}
	if len(req.Messages) != 2 || req.Messages[0].Role != "system" || req.Messages[1].Role != "user" {
		t.Fatalf("messages = %+v", req.Messages)
	}
	if req.Messages[0].Content != req.Messages[1].Content {
		t.Fatal("两消息 promptContent 恒等（同 eface Marshal）")
	}
	var prompt struct {
		PromptId string `json:"prompt_id"`
		Params   struct {
			Time     string `json:"time"`
			Question string `json:"question"`
			Location string `json:"location"`
			History  string `json:"history"`
		} `json:"prompt_template_params"`
	}
	if err := json.Unmarshal([]byte(req.Messages[0].Content), &prompt); err != nil {
		t.Fatalf("prompt content: %v — %s", err, req.Messages[0].Content)
	}
	if prompt.PromptId != "a581812506905804800" {
		t.Fatalf("prompt_id = %q", prompt.PromptId)
	}
	if prompt.Params.Question != "sq" || prompt.Params.Location != "北京市" {
		t.Fatalf("question/location = %q %q", prompt.Params.Question, prompt.Params.Location)
	}
	if !strings.Contains(prompt.Params.Time, "星期") {
		t.Fatalf("time = %q（须含 2006-01-02 15:04:05 + 星期上下文）", prompt.Params.Time)
	}
	want := `User:"q1"` + "\n" + `Assistant:"a1"`
	if !strings.Contains(prompt.Params.History, want) ||
		!strings.Contains(prompt.Params.History, `User:"q2-tail"`+"\n"+`Assistant:"a2"`) ||
		strings.Contains(prompt.Params.History, "孤尾不拼接") {
		t.Fatalf("history = %q", prompt.Params.History)
	}
}

// TestW44cGSKRErrorBranches — 五 log.Error 契约分支值面：llm 静默错、resp 非法、
// choices 空、content 非法、search_query 空（打日志不返回 + Set 空串落盘）。
func TestW44cGSKRErrorBranches(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	c.Request().Header.Set("X-Forwarded-For", "9.9.9.9")
	m.locationApi = &w44cLocationStub{}
	param := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{{Role: "user", Content: "q"}}}

	m.llmModelApi = &w44cLlmStub{err: errors.New("boom")}
	if got := m.GetSearchKeywordsResult(c, "sq", param); got != nil {
		t.Fatalf("llm err → %v（须静默 nil）", got)
	}

	m.llmModelApi = &w44cLlmStub{resp: "not-json"}
	if got := m.GetSearchKeywordsResult(c, "sq", param); got != nil {
		t.Fatalf("resp 非法 → %v", got)
	}

	m.llmModelApi = &w44cLlmStub{resp: `{"choices":[]}`}
	if got := m.GetSearchKeywordsResult(c, "sq", param); got != nil {
		t.Fatalf("choices 空 → %v", got)
	}

	m.llmModelApi = &w44cLlmStub{resp: w44cChoicesResp("not-json-content")}
	if got := m.GetSearchKeywordsResult(c, "sq", param); got != nil {
		t.Fatalf("content 非法 → %v", got)
	}

	// search_query 空：返回空切片、Set("web_search_search_keywords", "") 仍落盘（0xe9c659 落穿）
	m.llmModelApi = &w44cLlmStub{resp: w44cChoicesResp(`{"need_search":false,"search_query":[]}`)}
	got := m.GetSearchKeywordsResult(c, "sq", param)
	if got == nil || len(got) != 0 {
		t.Fatalf("empty search_query → %v", got)
	}
	if v, ok := c.Get("web_search_search_keywords"); !ok || v != "" {
		t.Fatalf("empty Set = %v %v", v, ok)
	}

	// Content 顶层 map：asm 类型三岔仅 string/[]interface{}（0xe9c3c0-0xe9c8d1），顶层
	// map → "" → Unmarshal err 路 → nil（与 flatContent 第 7 同构例一致）；[]any 内嵌
	// string/map 两型已在 DirectHit user 消息扁平化覆盖，此处补 content []any 路。
	m.llmModelApi = &w44cLlmStub{resp: w44cChoicesResp([]any{`{"search_query":["arr"]}`})}
	if got := m.GetSearchKeywordsResult(c, "sq", param); len(got) != 1 || got[0] != "arr" {
		t.Fatalf("content []any → %v", got)
	}
	m.llmModelApi = &w44cLlmStub{resp: w44cChoicesResp(map[string]any{"t": `{"search_query":["map"]}`})}
	if got := m.GetSearchKeywordsResult(c, "sq", param); got != nil {
		t.Fatalf("content 顶层 map → %v（asm 无顶层 map 分支，须 nil）", got)
	}
}

// TestW44cGSKRHistoryTrim — 历史超限尾剥：rune 预算 7000、len>1 守卫、最早对先剥、
// 悬挂 user 不入列。
func TestW44cGSKRHistoryTrim(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	m.locationApi = &w44cLocationStub{}
	llm := &w44cLlmStub{resp: w44cChoicesResp(`{"search_query":["k"]}`)}
	m.llmModelApi = llm
	long := strings.Repeat("x", 2000) // 每对拼后 ~2030 rune，4 对 ~8100 → 剥至 ≤7000
	param := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{
		{Role: "user", Content: "first"}, {Role: "assistant", Content: long},
		{Role: "user", Content: "second"}, {Role: "assistant", Content: long},
		{Role: "user", Content: "third"}, {Role: "assistant", Content: long},
		{Role: "user", Content: "fourth"}, {Role: "assistant", Content: long},
		{Role: "user", Content: "悬挂尾"},
	}}
	if got := m.GetSearchKeywordsResult(c, "sq", param); len(got) != 1 || got[0] != "k" {
		t.Fatalf("keywords = %v", got)
	}
	_, params, _ := llm.snapshot()
	var req struct {
		Messages []struct {
			Content string `json:"content"`
		} `json:"messages"`
	}
	if err := json.Unmarshal(params[0], &req); err != nil {
		t.Fatal(err)
	}
	var prompt struct {
		Params struct {
			History string `json:"history"`
		} `json:"prompt_template_params"`
	}
	if err := json.Unmarshal([]byte(req.Messages[0].Content), &prompt); err != nil {
		t.Fatal(err)
	}
	h := prompt.Params.History
	if n := len([]rune(h)); n > 7000 {
		t.Fatalf("history runes = %d", n)
	}
	// asm 尾剥语义：elems[:len-1] 丢末对、保最早（0xe9be1f-0xe9be44 array 指针不前移直证）
	if strings.Contains(h, `"fourth"`) {
		t.Fatal("末对未被尾剥")
	}
	if !strings.Contains(h, `"first"`) || !strings.Contains(h, `"third"`) {
		t.Fatal("早期对被误剥")
	}
	if strings.Contains(h, "悬挂尾") {
		t.Fatal("悬挂 user 入 history")
	}
}

// TestW44cUpdateParamByWebSearchQuerySplitModes — func3 QuerySplit 三态：nil/true → 直呼
// GSKR（location/llm 各 1 次 + Set 双键落盘）；false → 不触拆词。SearchMode "auto"（白名单
// 模型）→ 主流程 S6 门早退、不读 *searchKeywords/*rstLen → 全链 -race 无竞争（读侧未发生）。
func TestW44cUpdateParamByWebSearchQuerySplitModes(t *testing.T) {
	for _, mode := range []string{"nil", "true", "false"} {
		c, m := w44bCaptureCtx(t, "{}")
		m.searchApi = &w44bSearchStub{}
		adm := &w44bAdmStub{hdrSignal: make(chan struct{})}
		m.admManageApi = adm
		// 波4 GSKR 整形：gate 停 func3 于 param 元素读前（location 桩首调点），主流程 func1
		// 剥占位写（返回时）经 close HB 有序——ISSUE-P07-010 同族，生产字节零改动。
		gate := make(chan struct{})
		loc := &w44cLocationStub{gate: gate}
		llm := &w44cLlmStub{resp: w44cChoicesResp(`{"search_query":["k1","k2"]}`)}
		m.locationApi = loc
		m.llmModelApi = llm
		p := w44bWebSearchParam(func(w *openai_model_entity.WebSearchStruct) {
			w.SearchMode = "auto"
			w.SearchQuery = "sq"
			if mode == "true" {
				v := true
				w.QuerySplit = &v
			} else if mode == "false" {
				v := false
				w.QuerySplit = &v
			}
		})
		if _, err, errno := m.updateParamByWebSearch(c, p); err != nil || errno != 0 {
			t.Fatalf("%s: update = %v %d", mode, err, errno)
		}
		close(gate)
		<-adm.hdrSignal // func4 的 getModelRedirect Header 读完成（GetKeyInfo 入口 HB）——
		// 本桩无 release 链，func4 的 cc.ctx 读侧须用例内显式排空，先于 cleanup releaseContext。
		deadline := time.Now().Add(2 * time.Second)
		var lcalls int
		var lkcalls int
		var params []json.RawMessage
		for time.Now().Before(deadline) {
			_, lcalls = loc.snapshot()
			lkcalls, params, _ = llm.snapshot()
			if lcalls == 1 && lkcalls == 1 {
				break
			}
			time.Sleep(2 * time.Millisecond)
		}
		if mode == "false" {
			if lcalls != 0 || len(params) != 0 {
				t.Fatalf("%s: 拆词被触发 loc=%d llm=%d", mode, lcalls, len(params))
			}
			if v := w44cAwaitKey(t, c, "process_web_search_split_word_cost"); v == nil {
				t.Fatalf("%s: cost 键缺失", mode)
			}
			if _, ok := c.Get("web_search_search_keywords"); ok {
				t.Fatalf("%s: keywords 键误落盘", mode)
			}
			continue
		}
		if lcalls != 1 || len(params) != 1 {
			t.Fatalf("%s: loc=%d llm=%d", mode, lcalls, len(params))
		}
		var req struct {
			Model    string `json:"model"`
			Messages []struct {
				Content string `json:"content"`
			} `json:"messages"`
		}
		if err := json.Unmarshal(params[0], &req); err != nil {
			t.Fatal(err)
		}
		if req.Model != "360gpt-turbo-query-rewrite" {
			t.Fatalf("%s: model = %q", mode, req.Model)
		}
		// cost 键为 func3 尾段 Set（keywords 键之后）——双键齐备即 func3 正常完成
		w44cAwaitKey(t, c, "process_web_search_split_word_cost")
		if v, ok := c.Get("web_search_search_keywords"); !ok || v != "k1|k2" {
			t.Fatalf("%s: keywords Set = %v %v", mode, v, ok)
		}
	}
}

// TestW44cKeywordsWiring — 外审要求 4 值面：GSKR 真实返回值作为 searchKeywords 实参
// 进入 searchApi.GetResult（getWebSearchResult 直链断言；并发路值观测见 TestW44cWSRHitChain）。
func TestW44cKeywordsWiring(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	m.locationApi = &w44cLocationStub{}
	m.llmModelApi = &w44cLlmStub{resp: w44cChoicesResp(`{"search_query":["kw1","kw2"]}`)}
	search := &w44bSearchStub{resp: []search_result_entity.SearchResultRst(nil)}
	m.searchApi = search
	kw := m.GetSearchKeywordsResult(c, "sq", chat_service.CompletionsParam{Messages: []openai_model_entity.Message{{Role: "user", Content: "q"}}})
	if len(kw) != 2 {
		t.Fatalf("kw = %v", kw)
	}
	m.getWebSearchResult(c, "sq", kw, 500)
	if search.gotWord != "sq" || len(search.gotKw) != 2 || search.gotKw[0] != "kw1" || search.gotKw[1] != "kw2" {
		t.Fatalf("GetResult word/kw = %q %v", search.gotWord, search.gotKw)
	}
}

// TestW44cWSRHitChain — 命中链 E2E（SearchMode "always"）：主流程读 *searchKeywords 与
// func3 写无同步边（ISSUE-P07-010 原图语义）→ location 桩 gate 在主流程完成
// *searchKeywords/*rstLen 读（即 searchApi.GetResult 进入）后放行 func3（write-after-read
// + release 信道 HB；func4 rstLen 整形链沿用波3 release/waitRelease）→ 生产字节零同步改动。
// 断言：链路完成（search 1 次）+ func3 正常完成（双键落盘 + GSKR 桩链真实执行）；gotKw
// 在 shaped 时间线上为主流程读点零值（nil，非语义断言）——keywords 值面归
// TestW44cKeywordsWiring/QuerySplitModes。
func TestW44cWSRHitChain(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	adm := &w44bAdmStub{promptTokens: 14}
	rel := make(chan struct{})
	gate := make(chan struct{})
	loc := &w44cLocationStub{gate: gate}
	llm := &w44cLlmStub{resp: w44cChoicesResp(`{"search_query":["k1","k2"]}`)}
	search := &w44bSearchStub{resp: []search_result_entity.SearchResultRst{{Url: "u1", Content: "abcdefg"}}, release: rel, releaseAdm: adm}
	adm.waitRelease = rel
	m.searchApi = search
	m.admManageApi = adm
	m.locationApi = loc
	m.llmModelApi = llm
	p := w44bWebSearchParam(func(w *openai_model_entity.WebSearchStruct) { w.SearchQuery = "sq" })
	p.Messages = []openai_model_entity.Message{{Role: "user", Content: "q {{#context#}}"}}
	done := make(chan chat_service.CompletionsParam, 1)
	go func() {
		out, _, _ := m.updateParamByWebSearch(c, p)
		done <- out
	}()
	out := <-done
	close(gate) // 主流程已过读点（search 桩被调用）→ 放行 func3 完成写+Set
	// func3 正常完成观测：keywords/cost 双键落盘（stub ctx store RWMutex HB）
	w44cAwaitKey(t, c, "process_web_search_split_word_cost")
	if v, ok := c.Get("web_search_search_keywords"); !ok || v != "k1|k2" {
		t.Fatalf("keywords Set = %v %v", v, ok)
	}
	if _, calls := loc.snapshot(); calls != 1 {
		t.Fatalf("location calls = %d", calls)
	}
	if search.calls != 1 || search.gotWord != "sq" {
		t.Fatalf("search calls/word = %d %q", search.calls, search.gotWord)
	}
	_ = out // 注入面由 TestW44bUpdateParamByWebSearchHitBranch 覆盖
}
