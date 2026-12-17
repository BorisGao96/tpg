// P07-B44 W12 波2b 交付测试（middle_process_retrieval/middle_process_web_search_and_retrieval）。
// 复用 B42/B44 波1 同包测试面（testCache/withCnf/w12Chain 模式）；w44bDatasetsStub 承载
// datasets_repo.Search。波3 起 updateParamByWebSearch 为真实现（middle_process_web_search.go）：
// WSR 三类分支（检索空/命中/错误）在本文件全量覆盖；命中路的原图跨程竞争（ISSUE-P07-010
// 族，生产字节零同步改动）经测试桩时序整形（w44bDatasetsStub waitKeys 轮询缝等替身方法内
// 阻塞点）建立 happens-before 后在 -race 下真实执行。
package middleware

import (
	"encoding/json"
	"errors"
	"io"
	"net/http"
	"net/http/httptest"
	"strings"
	"sync"
	"testing"
	"time"

	"app/internal/web/code"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"
	"app/internal/web/repository/api_repo/datasets_repo"
	"app/internal/web/repository/api_repo/datasets_repo/datasets_entity"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/repository/api_repo/search_result_repo"
	"app/internal/web/repository/api_repo/search_result_repo/search_result_entity"
	"app/internal/web/service/chat_service"

	"go.uber.org/zap"
	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// w44bDatasetsStub — datasets_repo.Repo 桩（嵌入接口收口；Search 参数/scene 捕获）；
// waitKeys 非空时 Search 入口轮询等全部 ctx 键落盘、gate 非空时等待其关闭（WSR 命中路
// 时序缝，见 TestW44bProcessWebSearchAndRetrievalHitPath 头注）。
type w44bDatasetsStub struct {
	datasets_repo.Repo
	resp      datasets_entity.SearchResponse
	err       error
	calls     int
	gotParams datasets_entity.SearchParam
	gotScene  string
	waitKeys  []string
	gate      <-chan struct{}
}

func (s *w44bDatasetsStub) Search(c gin_core.Context, params datasets_entity.SearchParam, scene string) (datasets_entity.SearchResponse, error, int) {
	if len(s.waitKeys) > 0 {
		deadline := time.Now().Add(2 * time.Second)
		for time.Now().Before(deadline) {
			pending := 0
			for _, k := range s.waitKeys {
				if _, ok := c.Get(k); !ok {
					pending++
				}
			}
			if pending == 0 {
				break
			}
			time.Sleep(2 * time.Millisecond)
		}
	}
	if s.gate != nil {
		<-s.gate
	}
	s.calls++
	s.gotParams = params
	s.gotScene = scene
	return s.resp, s.err, 0
}

func w44bRecord(content, answer string) datasets_entity.SearchResponseRecords {
	return datasets_entity.SearchResponseRecords{
		Segment: datasets_entity.SearchRecordsSegment{
			Content: content, Answer: answer,
			DatasetId: "d1", DocumentId: "doc1",
			Document: datasets_entity.SearchRecordsSegmentDocument{Name: "n1"},
		},
		Score: 0.9,
	}
}

// w44bRetrievalParam — 单 retrieval 工具参数构造器（mut 供分支变异）。
func w44bRetrievalParam(mut func(*openai_model_entity.RetrievalStruct)) chat_service.CompletionsParam {
	cfg := &openai_model_entity.RetrievalStruct{
		SearchMode: "always", RagEndpoint: "ep", SearchQuery: "sq",
		KnowledgeId: []string{"k1"}, DocId: []string{"doc1"},
		Setting: openai_model_entity.RetrievalSettingStruct{
			TopK: 2, Score: 0.5, FaqScore: 0.5, AnswerMode: "normal",
		},
	}
	if mut != nil {
		mut(cfg)
	}
	p := chat_service.CompletionsParam{
		Model: "m1",
		Messages: []openai_model_entity.Message{
			{Role: "user", Content: "q"},
		},
		Tools: []openai_model_entity.ToolStruct{{Type: "retrieval", Retrieval: cfg}},
	}
	return p
}

// w44bCaptureCtx — 无中间件链捕获原始 Context（终端不读体，供 do 层直呼复用）。
// 终端持锁不返回（hold-open）：releaseContext 的 cc.ctx=nil 写被拦在 t.Cleanup close(hold)
// 之后——直呼层 goroutine 若在用例返回后仍持有 c（ISSUE-P07-010 族），cleanup 前的最后一个
// HB 边只有用例内自己建立的信道边；各用例须在其返回前用桩信号排空全部 spawn goroutine。
func w44bCaptureCtx(t *testing.T, body string) (gin_core.Context, *middleware) {
	t.Helper()
	logger := zap.NewNop()
	m := New(logger, newTestCache()).(*middleware)
	mux, err := gin_core.New(logger, gin_core.WithDisablePrometheus())
	if err != nil {
		t.Fatalf("gin_core.New: %v", err)
	}
	g := mux.Group("/w44b")
	var cap gin_core.Context
	captured := make(chan struct{})
	hold := make(chan struct{})
	g.POST("/cap", func(c gin_core.Context) {
		cap = c
		close(captured)
		<-hold
	})
	req, err := http.NewRequest(http.MethodPost, "/w44b/cap", strings.NewReader(body))
	if err != nil {
		t.Fatalf("new request: %v", err)
	}
	req.Header.Set("Content-Type", "application/json")
	go mux.ServeHTTP(httptest.NewRecorder(), req)
	<-captured
	t.Cleanup(func() { close(hold) })
	return cap, m
}

// TestW44bProcessRetrievalEndToEnd — 200 路：检索命中→模板前插→Body 重写；Search 入参/
// scene/状态键/datasets 落盘全链断言。
func TestW44bProcessRetrievalEndToEnd(t *testing.T) {
	logger := zap.NewNop()
	tc := newTestCache()
	m := New(logger, tc).(*middleware)
	stub := &w44bDatasetsStub{resp: datasets_entity.SearchResponse{Records: []datasets_entity.SearchResponseRecords{w44bRecord("xx", "yy")}}}
	m.datasets = stub
	body := `{"model":"m1","messages":[{"role":"user","content":"q"}],"tools":[{"type":"retrieval","retrieval":{"search_mode":"always","rag_endpoint":"ep","search_query":"sq","knowledge_id":["k1"],"doc_id":["doc1"],"setting":{"top_k":2,"score":0.5,"faq_score":0.5,"answer_mode":"normal"}}}]}`
	w := w12ChainHold(t, logger, tc, []gin_core.HandlerFunc{m.ProcessRetrieval()}, "/w12/echo", body, w12Headers())
	if w.Code != http.StatusOK {
		t.Fatalf("status = %d body=%s", w.Code, w.Body.String())
	}
	if stub.calls != 1 {
		t.Fatalf("Search calls = %d", stub.calls)
	}
	p := stub.gotParams
	if p.Query != "sq" || p.DatasetIds[0] != "k1" || p.DocIds[0] != "doc1" {
		t.Fatalf("SearchParam query/dataset/doc = %q/%v/%v", p.Query, p.DatasetIds, p.DocIds)
	}
	rm := p.RetrievalModel
	if !rm.RerankingEnable || rm.SearchMethod != "hybrid_search" || rm.TopK != 2 ||
		!rm.ScoreThresholdEnable || rm.ScoreThreshold != 0.5 ||
		rm.RerankingModel.RerankingProviderName != "qiyuan" ||
		rm.RerankingModel.RerankingModelName != "bge-reranker-v2-m3" {
		t.Fatalf("RetrievalModel = %+v", rm)
	}
	if stub.gotScene != "ep" {
		t.Fatalf("scene = %q", stub.gotScene)
	}
	var env struct {
		Body string `json:"body"`
	}
	if err := json.Unmarshal(w.Body.Bytes(), &env); err != nil {
		t.Fatalf("terminal envelope: %v — %s", err, w.Body.String())
	}
	var out chat_service.CompletionsParam
	if err := json.Unmarshal([]byte(env.Body), &out); err != nil {
		t.Fatalf("rewritten body: %v — %s", err, env.Body)
	}
	if len(out.Messages) != 2 || out.Messages[0].Role != "system" {
		t.Fatalf("messages = %+v", out.Messages)
	}
	sys := out.Messages[0].Content.(string)
	if !strings.Contains(sys, "问题：xx\n答案：yy") || !strings.Contains(sys, "【检索结果】") || !strings.Contains(sys, "【问题】：") {
		t.Fatalf("system content missing template parts: %q", sys)
	}
	if v, ok := w12Captured.Get("is_retrieval_empty"); !ok || v != false {
		t.Fatalf("is_retrieval_empty = %v %v", v, ok)
	}
	dj, _ := w12Captured.Get("datasets")
	dds, _ := dj.(string)
	if !strings.Contains(dds, `"dataset_id":"d1"`) || !strings.Contains(dds, `"name":"n1"`) {
		t.Fatalf("datasets json = %s", dds)
	}
}

// TestW44bUpdateParamByRetrievalBranches — 七项校验/透传/计数/默认值分支全表。
func TestW44bUpdateParamByRetrievalBranches(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	stub := &w44bDatasetsStub{}
	m.datasets = stub

	// 零工具/双工具/none/未知模式/knowledge_id/数值域
	p := chat_service.CompletionsParam{Model: "m1", Messages: []openai_model_entity.Message{{Role: "user", Content: "q"}}}
	if _, err, errno := m.updateParamByRetrieval(c, p); err != nil || errno != 0 {
		t.Fatalf("no tools = %v %d", err, errno)
	}
	two := w44bRetrievalParam(nil)
	two.Tools = append(two.Tools, openai_model_entity.ToolStruct{Type: "retrieval", Retrieval: &openai_model_entity.RetrievalStruct{SearchMode: "always"}})
	if _, err, errno := m.updateParamByRetrieval(c, two); err == nil || errno != 10118 {
		t.Fatalf("two tools = %v %d", err, errno)
	}
	if _, err, errno := m.updateParamByRetrieval(c, w44bRetrievalParam(func(r *openai_model_entity.RetrievalStruct) { r.SearchMode = "none" })); err != nil || errno != 0 {
		t.Fatalf("none = %v %d", err, errno)
	}
	if _, err, errno := m.updateParamByRetrieval(c, w44bRetrievalParam(func(r *openai_model_entity.RetrievalStruct) { r.SearchMode = "bogus" })); err == nil || errno != 10117 {
		t.Fatalf("bogus mode = %v %d", err, errno)
	}
	if _, err, errno := m.updateParamByRetrieval(c, w44bRetrievalParam(func(r *openai_model_entity.RetrievalStruct) { r.KnowledgeId = nil })); err == nil || errno != 10105 {
		t.Fatalf("no knowledge = %v %d", err, errno)
	}
	if _, err, errno := m.updateParamByRetrieval(c, w44bRetrievalParam(func(r *openai_model_entity.RetrievalStruct) { r.Setting.TopK = 25 })); err == nil || errno != 10119 {
		t.Fatalf("top_k 25 = %v %d", err, errno)
	}
	if _, err, errno := m.updateParamByRetrieval(c, w44bRetrievalParam(func(r *openai_model_entity.RetrievalStruct) { r.Setting.TopK = -3 })); err == nil || errno != 10119 {
		t.Fatalf("top_k -3 = %v %d", err, errno)
	}
	if _, err, errno := m.updateParamByRetrieval(c, w44bRetrievalParam(func(r *openai_model_entity.RetrievalStruct) { r.Setting.Score = 1.5 })); err == nil || errno != 10104 {
		t.Fatalf("score 1.5 = %v %d", err, errno)
	}
	if _, err, errno := m.updateParamByRetrieval(c, w44bRetrievalParam(func(r *openai_model_entity.RetrievalStruct) { r.Setting.Score = -0.5 })); err == nil || errno != 10104 {
		t.Fatalf("score -0.5 = %v %d", err, errno)
	}
	if _, err, errno := m.updateParamByRetrieval(c, w44bRetrievalParam(func(r *openai_model_entity.RetrievalStruct) { r.Setting.FaqScore = 2 })); err == nil || errno != 10153 {
		t.Fatalf("faq_score 2 = %v %d", err, errno)
	}
	if _, err, errno := m.updateParamByRetrieval(c, w44bRetrievalParam(func(r *openai_model_entity.RetrievalStruct) { r.Setting.AnswerMode = "weird" })); err == nil || errno != 10154 {
		t.Fatalf("answer_mode weird = %v %d", err, errno)
	}

	// top_k==0 → 默认 3 写入（存活性：命中路透传至返回值）
	out, err, errno := m.updateParamByRetrieval(c, w44bRetrievalParam(func(r *openai_model_entity.RetrievalStruct) { r.Setting.TopK = 0 }))
	if err != nil || errno != 0 {
		t.Fatalf("top_k 0 = %v %d", err, errno)
	}
	if out.Tools[0].Retrieval.Setting.TopK != 3 {
		t.Fatalf("top_k default = %d", out.Tools[0].Retrieval.Setting.TopK)
	}

	// query 兜底：SearchQuery 空 → 尾 user 消息扁平化
	if _, err, errno := m.updateParamByRetrieval(c, w44bRetrievalParam(func(r *openai_model_entity.RetrievalStruct) { r.SearchQuery = "" })); err != nil || errno != 0 {
		t.Fatalf("query fallback = %v %d", err, errno)
	}
	if stub.calls != 2 || stub.gotParams.Query != "q" {
		t.Fatalf("fallback query = %d %q", stub.calls, stub.gotParams.Query)
	}

	// query 仍空（无 user 消息）→ 透传且不触 Search
	np := w44bRetrievalParam(func(r *openai_model_entity.RetrievalStruct) { r.SearchQuery = "" })
	np.Messages = nil
	if _, err, errno := m.updateParamByRetrieval(c, np); err != nil || errno != 0 {
		t.Fatalf("no query = %v %d", err, errno)
	}
	if stub.calls != 2 {
		t.Fatalf("unexpected Search on empty query: %d", stub.calls)
	}
}

// TestW44bWhiteAnswerShortCircuit — intervene 白答案写入 + 白名单短路 + defer 剥占位符。
func TestW44bWhiteAnswerShortCircuit(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	stub := &w44bDatasetsStub{resp: datasets_entity.SearchResponse{Records: []datasets_entity.SearchResponseRecords{
		w44bRecord("a", "ans1"), w44bRecord("b", "ans2"),
	}}}
	m.datasets = stub
	p := w44bRetrievalParam(func(r *openai_model_entity.RetrievalStruct) {
		r.Setting.AnswerMode = "intervene"
	})
	// 尾 user 消息含占位符：短路出口触发 defer 剥除（经消息共享底层数组对返回值可见）
	p.Messages[0].Content = "q{{#context#}}"
	out, err, errno := m.updateParamByRetrieval(c, p)
	if err != nil || errno != 0 {
		t.Fatalf("short circuit = %v %d", err, errno)
	}
	if v, ok := c.Get("retrieval_white_answer"); !ok || v.(string) != "ans1" {
		t.Fatalf("white answer = %v %v", v, ok)
	}
	last := out.Messages[len(out.Messages)-1].Content.(string)
	if last != "q" {
		t.Fatalf("defer strip = %q", last)
	}
	if len(out.Messages) != 1 {
		t.Fatalf("messages len = %d（短路路不得注入）", len(out.Messages))
	}
}

// TestW44bGetRetrievalResultFormat — 拼接格式/rune 预算/断环/尾剥除/首条白答案直测。
func TestW44bGetRetrievalResultFormat(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	cfg := &openai_model_entity.RetrievalStruct{RagEndpoint: "ep"}
	stub := &w44bDatasetsStub{resp: datasets_entity.SearchResponse{Records: []datasets_entity.SearchResponseRecords{
		w44bRecord("hello世界xy", "a1"),
	}}}
	m.datasets = stub
	res := m.getRetrievalResult(c, "qq", cfg, 5)
	// 有答案记录：s = "问题："+Content+"\n答案："+Answer（concatstring4 b=RDI/RSI=content
	// 直证；报告面 query 误标勘误）——预算 5 截断至前 5 rune
	if res != "问题：he\n" {
		t.Fatalf("budget res = %q", res)
	}
	if stub.gotScene != "ep" {
		t.Fatalf("scene = %q", stub.gotScene)
	}
	// 双记录 + 预算耗尽 → i>0 断环（outers 仅首条）
	stub2 := &w44bDatasetsStub{resp: datasets_entity.SearchResponse{Records: []datasets_entity.SearchResponseRecords{
		w44bRecord("hello世界xy", "a1"), w44bRecord("second", "a2"),
	}}}
	m.datasets = stub2
	res = m.getRetrievalResult(c, "qq", cfg, 5)
	if res != "问题：he\n" {
		t.Fatalf("break res = %q", res)
	}
	dj, _ := c.Get("datasets")
	var outer datasets_entity.SearchResponseOuter
	if err := json.Unmarshal([]byte(dj.(string)), &outer); err != nil {
		t.Fatalf("datasets json: %v", err)
	}
	if len(outer.Records) != 1 || outer.Records[0].DatasetId != "d1" || outer.Records[0].Score != 0.9 || outer.Records[0].Content != "hello世界xy" {
		t.Fatalf("outer = %+v", outer.Records)
	}
	// 无答案记录 → 纯 Content 拼接；多记录全命中拼接
	stub3 := &w44bDatasetsStub{resp: datasets_entity.SearchResponse{Records: []datasets_entity.SearchResponseRecords{
		w44bRecord("r1", ""), w44bRecord("r2", ""),
	}}}
	m.datasets = stub3
	res = m.getRetrievalResult(c, "qq", cfg, 500)
	if res != "r1\n###\nr2\n" {
		t.Fatalf("no-answer res = %q", res)
	}
}

// TestW44bFlatContent — 三型扁平化（string/[]any/map 值 string 拼；嵌套 []any 跳过）。
func TestW44bFlatContent(t *testing.T) {
	if flatContent("s") != "s" {
		t.Fatal("string case")
	}
	got := flatContent([]any{"a", map[string]any{"k": "b", "n": 123}, 7, []any{"nested"}})
	if got != "ab" { // 123/7/嵌套 slice 均跳过（asm 三型直证）
		t.Fatalf("mixed = %q", got)
	}
	if flatContent(nil) != "" || flatContent(3.14) != "" {
		t.Fatal("skip cases")
	}
}

// TestW44bDoProcessRetrievalToolsInjection — cfg.Tools 注入段：请求无工具时 reply.Tools 取配置。
func TestW44bDoProcessRetrievalToolsInjection(t *testing.T) {
	withCnf(t, map[string]any{"tools": []map[string]any{{"type": "web_search"}}})
	body := `{"model":"m1","messages":[{"role":"user","content":"q"}]}` // 无 tools
	c, m := w44bCaptureCtx(t, body)
	m.datasets = &w44bDatasetsStub{}
	httpCode, errCode, _ := m.doProcessRetrieval(c)
	if httpCode != 200 || errCode != 0 {
		t.Fatalf("do = (%d,%d)", httpCode, errCode)
	}
	b, _ := io.ReadAll(c.Request().Body)
	var out map[string]any
	if err := json.Unmarshal(b, &out); err != nil {
		t.Fatalf("rewritten body: %v — %s", err, b)
	}
	tools, _ := out["tools"].([]any)
	if len(tools) != 1 || tools[0].(map[string]any)["type"] != "web_search" {
		t.Fatalf("injected tools = %v", out["tools"])
	}
}

// w44bSearchStub — search_result_repo.Repo 桩（嵌入接口收口；GetResult 实参捕获 + 可选
// func4 释放点：release 非空时阻塞直至 func4 的 GetModelConfig 桩接收——在主流程读
// *rstLen 之后、func4 写之前建立 happens-before，消解原图 func4 写侧竞争（波3 头注口径，
// 生产字节零同步改动）。360GPT 族才需要 release；非 360GPT 模型留 nil）。
type w44bSearchStub struct {
	search_result_repo.Repo
	resp       []search_result_entity.SearchResultRst
	err        error
	calls      int
	gotWord    string
	gotKw      []string
	release    chan struct{}
	releaseAdm *w44bAdmStub
}

func (s *w44bSearchStub) GetResult(c gin_core.Context, word string, searchKeywords []string) ([]search_result_entity.SearchResultRst, error, int) {
	s.calls++
	s.gotWord = word
	s.gotKw = searchKeywords
	if s.release != nil && s.releaseAdm != nil {
		s.release <- struct{}{} // func4 桩接收后返回，func4 才写 *rstLen（有序化）
	}
	return s.resp, s.err, 0
}

func (s *w44bSearchStub) i() {}

// w44bAdmStub — adm_manage_api_repo.Repo 桩：GetKeyInfo 报错（getModelRedirect 原样透传
// 模型名，B11 契约错误路）；GetModelConfig 先阻塞（func4 写 *rstLen 前的时序锚点）再返回
// SuperParams.To.PromptTokens=promptTokens。hdrSignal 非空时在 GetKeyInfo 入口关闭一次：
// 该桩调用发生在 func4 的 Header 读之后，close 即 func4 首个 ctx 读的完成点——消费侧在
// 用例内 receive 后再返回，spawn goroutine 对 cc.ctx 的全部访问先于 cleanup releaseContext
// 写（ISSUE-P07-010 同族时序缝）。
type w44bAdmStub struct {
	adm_manage_api_repo.Repo
	waitRelease  <-chan struct{}
	promptTokens int
	mu           sync.Mutex // gotModel 双 goroutine 写面（WSR 两 goroutine 360GPT 路共用本桩）
	gotModel     string
	cfgCalls     int
	cfgSignalAt  int
	cfgSignal    chan struct{}
	hdrSignal    chan struct{} // GetKeyInfo 入口关闭——func4 的 Header 读完成点；cfgSignal 非跨程语义，此缝须独立信道
	hdrOnce      sync.Once
}

func (s *w44bAdmStub) GetKeyInfo(c gin_core.Context, apiKey string) (adm_manage_api_entity.KeyInfoResponse, error, int) {
	if s.hdrSignal != nil {
		s.hdrOnce.Do(func() { close(s.hdrSignal) })
	}
	return adm_manage_api_entity.KeyInfoResponse{}, errors.New("stub passthrough"), 0
}

func (s *w44bAdmStub) GetModelConfig(c gin_core.Context, modelType string) (adm_manage_api_entity.ModelConfigData, error, int) {
	s.mu.Lock()
	s.gotModel = modelType
	s.cfgCalls++
	fire := s.cfgSignal != nil && s.cfgCalls == s.cfgSignalAt
	s.mu.Unlock()
	if fire {
		close(s.cfgSignal)
	}
	if s.waitRelease != nil {
		<-s.waitRelease
	}
	mc := adm_manage_api_entity.ModelConfigData{}
	mc.SuperParams.To.PromptTokens = s.promptTokens
	return mc, nil, 0
}

func (s *w44bAdmStub) i() {}

// w44bWebSearchParam — 单 web_search 工具参数构造器（searchApi/adm 桩装配见各用例）。
func w44bWebSearchParam(mut func(*openai_model_entity.WebSearchStruct)) chat_service.CompletionsParam {
	cfg := &openai_model_entity.WebSearchStruct{SearchMode: "always"}
	if mut != nil {
		mut(cfg)
	}
	return chat_service.CompletionsParam{
		Model:    "360gpt-emu",
		Messages: []openai_model_entity.Message{{Role: "user", Content: "q"}},
		Tools:    []openai_model_entity.ToolStruct{{Type: "web_search", WebSearch: cfg}},
	}
}

// TestW44bUpdateParamByWebSearchErrorBranches — S1-S3 校验/透传分支全表（错误分支主面）。
func TestW44bUpdateParamByWebSearchErrorBranches(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	m.searchApi = &w44bSearchStub{}
	m.admManageApi = &w44bAdmStub{}

	// 零工具/无 web_search 工具 → 透传
	p := chat_service.CompletionsParam{Model: "m1", Messages: []openai_model_entity.Message{{Role: "user", Content: "q"}}}
	if _, err, errno := m.updateParamByWebSearch(c, p); err != nil || errno != 0 {
		t.Fatalf("no tools = %v %d", err, errno)
	}
	p.Tools = []openai_model_entity.ToolStruct{{Type: "retrieval"}}
	if _, err, errno := m.updateParamByWebSearch(c, p); err != nil || errno != 0 {
		t.Fatalf("no web_search = %v %d", err, errno)
	}
	// 双 web_search 工具 → 10116
	two := w44bWebSearchParam(nil)
	two.Tools = append(two.Tools, openai_model_entity.ToolStruct{Type: "web_search", WebSearch: &openai_model_entity.WebSearchStruct{}})
	_, err, errno := m.updateParamByWebSearch(c, two)
	if err == nil || errno != 10116 {
		t.Fatalf("two web_search = %v %d", err, errno)
	}
	if err.Error() != code.Text(10116) {
		t.Fatalf("err text = %q want %q", err.Error(), code.Text(10116))
	}
	// SearchQuery 空 + 无 user 消息 → query 空 → 透传（不触 searchApi）
	np := w44bWebSearchParam(func(w *openai_model_entity.WebSearchStruct) { w.SearchQuery = "" })
	np.Messages = nil
	if _, err, errno := m.updateParamByWebSearch(c, np); err != nil || errno != 0 {
		t.Fatalf("no query = %v %d", err, errno)
	}
	if m.searchApi.(*w44bSearchStub).calls != 0 {
		t.Fatalf("unexpected search on empty query: %d", m.searchApi.(*w44bSearchStub).calls)
	}
	// SearchMode "none" → 透传
	if _, err, errno := m.updateParamByWebSearch(c, w44bWebSearchParam(func(w *openai_model_entity.WebSearchStruct) { w.SearchMode = "none" })); err != nil || errno != 0 {
		t.Fatalf("none = %v %d", err, errno)
	}
	// original_search_prioritize + 白名单外模型 → 透传且不改写 SearchMode
	op := w44bWebSearchParam(func(w *openai_model_entity.WebSearchStruct) { w.SearchMode = "original_search_prioritize" })
	op.Model = "m1"
	out, err, errno := m.updateParamByWebSearch(c, op)
	if err != nil || errno != 0 {
		t.Fatalf("prioritize reject = %v %d", err, errno)
	}
	if out.Tools[0].WebSearch.SearchMode != "original_search_prioritize" {
		t.Fatalf("mode rewritten on reject = %q", out.Tools[0].WebSearch.SearchMode)
	}
	// original_search_prioritize + deepseek-chat → 改写 "auto"（func2 else 路 action="" → S6 门早退）
	// 波4 整形（GSKR 真实现落位后 func3 到达 GSKR 体）：location/llm 桩化（真 repo 的 beego
	// 全局过滤链并发写不在本组语义面）+ gate 停 func3 于 param 元素读前，主流程 func1 剥占位
	// 写（返回时）经 close(gate) HB 有序——ISSUE-P07-010 同族，生产字节零改动。
	// 波4（B44-freq_limit 轮）补：func4 非 360GPT 路触 config.GetCnf，其返回值被
	// 后续用例 withCnf 改写 CnfFile 的写面构成跨用例 race（-race 复现实证
	// TestW44bBudgetFromConfig 对）——model 改 360gpt-emu 走 adm 桩路（B11 契约错误
	// 透传同语义），与 TestW44bProcessWebSearchAndRetrievalHitPath 波4 收口先例同形；
	// 断言面不涉 model/rstLen，语义等价。
	wsGate := make(chan struct{})
	hdrSig := make(chan struct{})
	m.locationApi = &w44cLocationStub{gate: wsGate}
	m.llmModelApi = &w44cLlmStub{resp: `{"choices":[]}`}
	m.admManageApi = &w44bAdmStub{hdrSignal: hdrSig}
	op2 := w44bWebSearchParam(func(w *openai_model_entity.WebSearchStruct) { w.SearchMode = "original_search_prioritize" })
	op2.Model = "360gpt-emu"
	out2, err, errno := m.updateParamByWebSearch(c, op2)
	close(wsGate)
	<-hdrSig                                                 // func4 的 getModelRedirect Header 读完成（GetKeyInfo 入口 HB），其 ctx 访问先于 cleanup releaseContext
	w44cAwaitKey(t, c, "process_web_search_split_word_cost") // func3 全完成（Set 是末写）再出用例——
	// 替身 ctx 跨用例复用面等 func3 goroutine 落账收敛（排空观测不涉语义，生产零改动）。
	// func4 排空：func4 的 GetCnf 读侧经上一用例序（本用例内该 goroutine 于
	// GetModelConfig 后才触 GetCnf——360GPT 路改写后 func4 不再触 GetCnf，
	// 原跨用例竞争对在本场景不落地，零生产字节改动）。
	if err != nil || errno != 0 {
		t.Fatalf("prioritize accept = %v %d", err, errno)
	}
	if out2.Tools[0].WebSearch.SearchMode != "auto" {
		t.Fatalf("mode not rewritten = %q", out2.Tools[0].WebSearch.SearchMode)
	}
	if m.searchApi.(*w44bSearchStub).calls != 0 {
		t.Fatalf("unexpected search on auto mode: %d", m.searchApi.(*w44bSearchStub).calls)
	}
}

// TestW44bUpdateParamByWebSearchEmptyBranch — 检索空分支：searchApi err/空记录 → 透传
// 无注入，cost 键已打点（空结果前），QuerySplit=false 时 func3 不触拆词（keywords 零值）。
func TestW44bUpdateParamByWebSearchEmptyBranch(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	adm := &w44bAdmStub{promptTokens: 14, hdrSignal: make(chan struct{})}
	rel := make(chan struct{})
	search := &w44bSearchStub{err: errors.New("boom"), release: rel, releaseAdm: adm}
	adm.waitRelease = rel
	m.searchApi = search
	m.admManageApi = adm
	p := w44bWebSearchParam(func(w *openai_model_entity.WebSearchStruct) {
		w.SearchQuery = "sq"
		qs := false
		w.QuerySplit = &qs
	})
	out, err, errno := m.updateParamByWebSearch(c, p)
	if err != nil || errno != 0 {
		t.Fatalf("empty branch = %v %d", err, errno)
	}
	if search.calls != 1 || search.gotWord != "sq" || search.gotKw != nil {
		t.Fatalf("search calls/word/kw = %d %q %v", search.calls, search.gotWord, search.gotKw)
	}
	if _, ok := c.Get("process_web_search_search_cost"); !ok {
		t.Fatal("cost key missing（空结果前打点）")
	}
	if len(out.Messages) != 1 || out.Messages[0].Role != "user" {
		t.Fatalf("messages injected on empty = %+v", out.Messages)
	}
	<-adm.hdrSignal // 轮1 func4 的 getModelRedirect Header 读完成（GetKeyInfo 入口 HB）。
	// 空记录等价面（err nil、records 空）：QuerySplit=false 时 func3 不触 location/llm 桩，
	// 无桩停泊点，其尾段 ContextIsNil/Set 只能靠 awaitKey 键观测收口——键已在轮1 末落盘，
	// 轮2 若复用同一 c，await 立即满足而 func3(2) 未收口（-race 实证），故轮1 await 在此
	// 先行（轮1 键首现无歧义），轮2 换独立 c2。
	w44cAwaitKey(t, c, "process_web_search_split_word_cost")
	// 轮2 独立捕获 ctx：func3(2)/func4(2) 的 cc 归 c2，releaseContext 链各自闭合。
	c2, _ := w44bCaptureCtx(t, "{}")
	adm2 := &w44bAdmStub{promptTokens: 14, waitRelease: rel, hdrSignal: make(chan struct{})}
	search2 := &w44bSearchStub{release: rel, releaseAdm: adm}
	m.searchApi = search2
	m.admManageApi = adm2
	if _, err, errno := m.updateParamByWebSearch(c2, p); err != nil || errno != 0 {
		t.Fatalf("empty records = %v %d", err, errno)
	}
	<-adm2.hdrSignal                                          // 轮2 func4 Header 读完成（同轮1）
	w44cAwaitKey(t, c2, "process_web_search_split_word_cost") // func3 尾 Set（QuerySplit=false 仍走
	// cost 打点+Set 路）完成后再出用例——c2 全新键空间，await 无跨轮歧义。
	if search2.calls != 1 {
		t.Fatalf("empty records calls = %d", search2.calls)
	}
}

// TestW44bUpdateParamByWebSearchHitBranch — 命中分支：占位替换（system/尾 user 双路）、
// 头部插入（894B 模板含 searchRst+时间/星期上下文）、system 追加（192B 模板）、
// rune 预算 rstLen=SuperParams.To.PromptTokens/2、1 基编号拼接格式。
func TestW44bUpdateParamByWebSearchHitBranch(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	adm := &w44bAdmStub{promptTokens: 14} // rstLen=7
	rel := make(chan struct{})
	recs := []search_result_entity.SearchResultRst{
		{Url: "u1", Content: "abcdefg"},
		{Url: "u2", Content: "hijklmn"},
	}
	search := &w44bSearchStub{resp: recs, release: rel, releaseAdm: adm}
	adm.waitRelease = rel
	m.searchApi = search
	m.admManageApi = adm
	// 双占位路：首 system + 尾 user 均含 {{#context#}}
	// 波4 GSKR 整形（三连调用逐次 gate——func3 停于 param 元素读前，主流程 func1 剥占位写
	// 返回后 close HB 放行；llm 桩回放 choices 空——ISSUE-P07-010 同族，生产字节零改动）：
	wsGate1 := make(chan struct{})
	llm1 := &w44cLlmStub{resp: w44cChoicesResp(`{"search_query":["r1"]}`)}
	loc1 := &w44cLocationStub{gate: wsGate1}
	m.locationApi = loc1
	m.llmModelApi = llm1
	p := w44bWebSearchParam(func(w *openai_model_entity.WebSearchStruct) { w.SearchQuery = "sq" })
	p.Messages = []openai_model_entity.Message{
		{Role: "system", Content: "sys {{#context#}} end"},
		{Role: "user", Content: "q {{#context#}}"},
	}
	out, err, errno := m.updateParamByWebSearch(c, p)
	close(wsGate1)
	w44cAwaitKeywords(t, c, "r1") // func3(1) 全完成（Set 在桩字段读后）才能重装配桩面
	if err != nil || errno != 0 {
		t.Fatalf("hit branch = %v %d", err, errno)
	}
	if len(out.Messages) != 2 {
		t.Fatalf("messages len = %d（占位路不得新增）", len(out.Messages))
	}
	sys := out.Messages[0].Content.(string)
	usr := out.Messages[1].Content.(string)
	// rstLen 读侧经桩链有序化在读到 func4 预置 500（func4 写在读之后落地）——两条预算均足
	if sys != "sys [1]\"abcdefg\"\n[2]\"hijklmn\"\n end" {
		t.Fatalf("system replace = %q", sys)
	}
	if usr != "q [1]\"abcdefg\"\n[2]\"hijklmn\"\n" {
		t.Fatalf("user replace = %q", usr)
	}
	if v, ok := c.Get("process_web_search_search_cost"); !ok || v == nil {
		t.Fatal("cost key missing")
	}
	// 头部插入路：无 system 消息、无占位（波4 GSKR 整形逐次 gate 同上；head-insert append
	// 写 param 头部须先于 func3 拷贝完成——search 桩入口等 location entered HB 边）
	wsGate2 := make(chan struct{})
	llm2 := &w44cLlmStub{resp: w44cChoicesResp(`{"search_query":["r2"]}`)}
	loc2 := &w44cLocationStub{gate: wsGate2, entered: make(chan struct{})}
	m.locationApi = loc2
	m.llmModelApi = llm2
	m.searchApi = &w44cSearchHook{w44bSearchStub: w44bSearchStub{resp: recs, release: rel, releaseAdm: adm}, entered: loc2.entered}
	p2 := w44bWebSearchParam(func(w *openai_model_entity.WebSearchStruct) { w.SearchQuery = "sq" })
	out2, _, _ := m.updateParamByWebSearch(c, p2)
	close(wsGate2)
	w44cAwaitKeywords(t, c, "r2")
	if len(out2.Messages) != 2 || out2.Messages[0].Role != "system" {
		t.Fatalf("head insert = %+v", out2.Messages)
	}
	head := out2.Messages[0].Content.(string)
	if !strings.Contains(head, `[1]"abcdefg"`) || !strings.Contains(head, `[2]"hijklmn"`) || !strings.Contains(head, "给定搜索结果") ||
		!strings.Contains(head, "当前时间是") || !strings.Contains(head, "星期") {
		t.Fatalf("head content = %q", head)
	}
	// system 追加路：首 system 无占位（波4 GSKR 整形逐次 gate 同上）
	wsGate3 := make(chan struct{})
	m.locationApi = &w44cLocationStub{gate: wsGate3}
	m.llmModelApi = &w44cLlmStub{resp: w44cChoicesResp(`{"search_query":[]}`)}
	p3 := w44bWebSearchParam(func(w *openai_model_entity.WebSearchStruct) { w.SearchQuery = "sq" })
	p3.Messages = []openai_model_entity.Message{{Role: "system", Content: "base"}}
	out3, _, _ := m.updateParamByWebSearch(c, p3)
	close(wsGate3)
	w44cAwaitKeywords(t, c, "") // choices 空 → SearchQuery 空 → Set("") 落盘即 func3 全完成
	if len(out3.Messages) != 1 {
		t.Fatalf("append path len = %d", len(out3.Messages))
	}
	app := out3.Messages[0].Content.(string)
	if !strings.HasPrefix(app, "base\n\n\n酌情参考") || !strings.Contains(app, `[2]"hijklmn"`) { // 模板原文首两换行 + concat "\n"
		t.Fatalf("append content = %q", app)
	}
	// defer 剥占位：短路注入未发生时（system 含占位但 searchRst 空）出口剥除已在空分支覆盖；
	// 此处补：注入后无残留
	if strings.Contains(head, "{{#context#}}") || strings.Contains(app, "{{#context#}}") {
		t.Fatal("placeholder residue after inject")
	}
}

// TestW44bGetWebSearchResultFormat — getWebSearchResult 直测：err→""；1 基编号+引号换行
// 格式；首条截断（panicSliceAcap 守卫路）；i>0 断环。
func TestW44bGetWebSearchResultFormat(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	errStub := &w44bSearchStub{err: errors.New("x")}
	m.searchApi = errStub
	if got := m.getWebSearchResult(c, "q", nil, 500); got != "" {
		t.Fatalf("err res = %q", got)
	}
	longStub := &w44bSearchStub{resp: []search_result_entity.SearchResultRst{
		{Url: "u", Content: "hello世界xy"}, // 9 rune
		{Url: "u", Content: "second"},
	}}
	m.searchApi = longStub
	// 预算 5：首条截至 5 rune，断环
	if got := m.getWebSearchResult(c, "q", nil, 5); got != "[1]\"hello\"\n" {
		t.Fatalf("budget res = %q", got)
	}
	// 预算充足：双条全拼，1 基编号
	got := m.getWebSearchResult(c, "q", nil, 500)
	if got != "[1]\"hello世界xy\"\n[2]\"second\"\n" {
		t.Fatalf("full res = %q", got)
	}
}

// TestW44bWSRRetrievalEmptyPath — WSR 检索空分支（波2 外审 FAIL 闭环面）：检索空
// （IsRetrievalEmptyBool 缺省 true）→ select case <-chRetrieve → 再收 chSearch。
// 波2 shim 期该路永久阻塞；真实现落位后 g1（无 web_search 工具→早退）完成 chSearch
// 发送，信道边天然给出全部跨程 happens-before——-race 直接真实执行，无跳过无整形。
func TestW44bWSRRetrievalEmptyPath(t *testing.T) {
	logger := zap.NewNop()
	tc := newTestCache()
	m := New(logger, tc).(*middleware)
	m.datasets = &w44bDatasetsStub{} // 空记录 → 检索空
	body := `{"model":"m1","messages":[{"role":"user","content":"q"}],"tools":[{"type":"retrieval","retrieval":{"search_mode":"always","rag_endpoint":"ep","search_query":"sq","knowledge_id":["k1"],"doc_id":["doc1"],"setting":{"top_k":2,"score":0.5,"faq_score":0.5,"answer_mode":"normal"}}}]}`
	w := w12ChainHold(t, logger, tc, []gin_core.HandlerFunc{m.ProcessWebSearchAndRetrieval()}, "/w12/echo", body, w12Headers())
	if w.Code != http.StatusOK {
		t.Fatalf("status = %d body=%s", w.Code, w.Body.String())
	}
	var env struct {
		Body string `json:"body"`
	}
	if err := json.Unmarshal(w.Body.Bytes(), &env); err != nil {
		t.Fatalf("terminal envelope: %v — %s", err, w.Body.String())
	}
	var out chat_service.CompletionsParam
	if err := json.Unmarshal([]byte(env.Body), &out); err != nil {
		t.Fatalf("rewritten body: %v — %s", err, env.Body)
	}
	// 检索空 → 合并 webSearch 侧（透传原参）
	if len(out.Messages) != 1 || out.Messages[0].Role != "user" || out.Messages[0].Content != "q" {
		t.Fatalf("merged messages = %+v", out.Messages)
	}
	if v, _ := w12Captured.Get("process_web_search_cost"); v == nil {
		t.Fatal("process_web_search_cost missing（g1 已完成——shim 阻塞面闭环）")
	}
	if _, ok := w12Captured.Get("is_retrieval_empty"); ok {
		t.Fatal("is_retrieval_empty set on empty retrieval")
	}
}

// TestW44bProcessWebSearchAndRetrievalHitPath — WSR 命中路（波3 起取消 -race 跳过）：
// body 带 web_search 工具（query_split=false → func3 无 searchKeywords 写侧；model
// 360gpt-emu 走 adm 桩路不触 config.GetCnf → func4 无 *rstLen 写侧——原图竞争对的写侧
// 在本场景不落地，零生产字节改动）。剩余跨程对（g1 Marshal 读 *reply vs 主程合并写；
// g1 *errWebSearch 写 vs 主程命中路读）与真 core 新增面（func3/func4 尾部 ctx 访问 vs
// 主程 releaseContext 置 nil）经替身方法内时序缝整形：g2 的 datasets 桩在 Search 入口
// 轮询等 "process_web_search_cost"+"process_web_search_split_word_cost" 双键（g1 与
// func3 全部写侧完成后的首个可观测点）并等 adm 桩第二次 GetModelConfig 关闭 func4Done
// （func4 尾部 ctx 读完成点）；g2 驻留期主程停在 select、替身 ctx 不释放——g1/func3/
// func4 全部 ctx 与 *reply 访问先于主程合并写与 release；ctx store 并发 Set/Get 以
// gin Context 内建 RWMutex 承载。
func TestW44bProcessWebSearchAndRetrievalHitPath(t *testing.T) {
	logger := zap.NewNop()
	tc := newTestCache()
	m := New(logger, tc).(*middleware)
	func4Done := make(chan struct{})
	m.datasets = &w44bDatasetsStub{
		resp:     datasets_entity.SearchResponse{Records: []datasets_entity.SearchResponseRecords{w44bRecord("xx", "yy")}},
		waitKeys: []string{"process_web_search_cost", "process_web_search_split_word_cost"},
		gate:     func4Done,
	}
	m.searchApi = &w44bSearchStub{resp: []search_result_entity.SearchResultRst{{Url: "u", Content: "zz"}}}
	// 波4 竞争面收口：model 改 360gpt-emu（webSearch func4 与 retrieval rstLen 同走 adm 桩路，
	// 不再触 config.GetCnf——与后续用例 withCnf 写存在的跨用例潜在竞争原样消除；断言面
	// 不涉 model/rstLen，语义等价）。
	m.admManageApi = &w44bAdmStub{cfgSignalAt: 2, cfgSignal: func4Done}
	body := `{"model":"360gpt-emu","messages":[{"role":"user","content":"q"}],"tools":[` +
		`{"type":"retrieval","retrieval":{"search_mode":"always","rag_endpoint":"ep","search_query":"sq","knowledge_id":["k1"],"doc_id":["doc1"],"setting":{"top_k":2,"score":0.5,"faq_score":0.5,"answer_mode":"normal"}}},` +
		`{"type":"web_search","web_search":{"search_mode":"always","search_query":"wsq","query_split":false}}]}`
	mux, err := gin_core.New(logger, gin_core.WithDisablePrometheus())
	if err != nil {
		t.Fatalf("gin_core.New: %v", err)
	}
	g := mux.Group("/w12", m.ProcessWebSearchAndRetrieval())
	snap := map[string]any{}
	g.POST("/echo", func(c gin_core.Context) {
		snap["is_retrieval_empty"], _ = c.Get("is_retrieval_empty")
		snap["process_retrieval_cost"], _ = c.Get("process_retrieval_cost")
		snap["process_web_search_cost"], _ = c.Get("process_web_search_cost")
		b, _ := io.ReadAll(c.Request().Body)
		c.JSON(http.StatusOK, map[string]string{"body": string(b)})
	})
	req, err := http.NewRequest(http.MethodPost, "/w12/echo", strings.NewReader(body))
	if err != nil {
		t.Fatalf("new request: %v", err)
	}
	for k, v := range w12Headers() {
		req.Header.Set(k, v)
	}
	w := httptest.NewRecorder()
	mux.ServeHTTP(w, req)
	if w.Code != http.StatusOK {
		t.Fatalf("status = %d body=%s", w.Code, w.Body.String())
	}
	var env struct {
		Body string `json:"body"`
	}
	if err := json.Unmarshal(w.Body.Bytes(), &env); err != nil {
		t.Fatalf("terminal envelope: %v — %s", err, w.Body.String())
	}
	var out chat_service.CompletionsParam
	if err := json.Unmarshal([]byte(env.Body), &out); err != nil {
		t.Fatalf("rewritten body: %v — %s", err, env.Body)
	}
	// 命中路合并取 retrieval 侧
	if len(out.Messages) != 2 || out.Messages[0].Role != "system" || !strings.Contains(out.Messages[0].Content.(string), "问题：xx") {
		t.Fatalf("merged messages = %+v", out.Messages)
	}
	if v := snap["is_retrieval_empty"]; v != false {
		t.Fatalf("is_retrieval_empty = %v", v)
	}
	if snap["process_retrieval_cost"] == nil {
		t.Fatal("process_retrieval_cost missing（func2 先 Set 后发信道）")
	}
	if snap["process_web_search_cost"] == nil {
		t.Fatal("process_web_search_cost missing（真实现完成全链）")
	}
}

// TestW44bWSRBindError — 绑定失败 400 信封（goroutine 尚未启动，露桩无涉）。
func TestW44bWSRBindError(t *testing.T) {
	logger := zap.NewNop()
	tc := newTestCache()
	m := New(logger, tc).(*middleware)
	w := w12Chain(t, logger, tc, []gin_core.HandlerFunc{m.ProcessWebSearchAndRetrieval()}, "/w12/echo", "not-json", w12Headers())
	if w.Code != http.StatusBadRequest {
		t.Fatalf("status = %d", w.Code)
	}
	var env openai_model_entity.OpenaiNotStreamErrorResponse
	if err := json.Unmarshal(w.Body.Bytes(), &env); err != nil {
		t.Fatalf("envelope: %v — %s", err, w.Body.String())
	}
	if env.Error.Code != "1001" || env.Error.Message != "请检查参数类型和必传参数" {
		t.Fatalf("envelope = %+v", env.Error)
	}
	if ct := w.Header().Get("Content-Type"); ct != "application/json; charset=utf-8" {
		t.Fatalf("content-type = %q", ct)
	}
}

// TestW44bBudgetFromConfig — 非 360GPT 路 rstLen 取 cfg.OpenaiModelConfig["prompt_tokens"][model]/2。
func TestW44bBudgetFromConfig(t *testing.T) {
	withCnf(t, map[string]any{"openai_model_config": map[string]any{"prompt_tokens": map[string]any{"m1": 12}}})
	c, m := w44bCaptureCtx(t, "{}")
	stub := &w44bDatasetsStub{resp: datasets_entity.SearchResponse{Records: []datasets_entity.SearchResponseRecords{w44bRecord("xx", "yy")}}}
	m.datasets = stub
	// searchRst 11 rune；rstLen=6 → 截断 "问题：xx"，模板注入后含 "问题：xx\n【问题】："
	out, err, errno := m.updateParamByRetrieval(c, w44bRetrievalParam(nil))
	if err != nil || errno != 0 {
		t.Fatalf("budget = %v %d", err, errno)
	}
	sys := out.Messages[0].Content.(string)
	if !strings.Contains(sys, "问题：xx\n\n【问题】：") || strings.Contains(sys, "答案：") { // 模板正文含「获取答案」，以带冒号段首为界
		t.Fatalf("budget content = %q", sys)
	}
}
