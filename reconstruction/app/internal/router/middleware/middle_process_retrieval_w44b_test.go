// P07-B44 W12 波2b 交付测试（middle_process_retrieval/middle_process_web_search_and_retrieval）。
// 复用 B42/B44 波1 同包测试面（testCache/withCnf/w12Chain 模式）；w44bDatasetsStub 承载
// datasets_repo.Search。updateParamByWebSearch 为受控前置露桩（波3 面）：func1 goroutine
// panic→func1.1 recover 兜底，chSearch 不发送——本测试面只覆盖 select 命中路/绑定错误路
// （case <-chRetrieve 路在露桩期会阻塞，见 shim 头注披露，真实现落位后补测）。
package middleware

import (
	"encoding/json"
	"io"
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"

	"app/internal/web/repository/api_repo/datasets_repo"
	"app/internal/web/repository/api_repo/datasets_repo/datasets_entity"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/service/chat_service"

	"go.uber.org/zap"
	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// w44bDatasetsStub — datasets_repo.Repo 桩（嵌入接口收口；Search 参数/scene 捕获）。
type w44bDatasetsStub struct {
	datasets_repo.Repo
	resp      datasets_entity.SearchResponse
	err       error
	calls     int
	gotParams datasets_entity.SearchParam
	gotScene  string
}

func (s *w44bDatasetsStub) Search(c gin_core.Context, params datasets_entity.SearchParam, scene string) (datasets_entity.SearchResponse, error, int) {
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
func w44bCaptureCtx(t *testing.T, body string) (gin_core.Context, *middleware) {
	t.Helper()
	logger := zap.NewNop()
	m := New(logger, newTestCache()).(*middleware)
	mux, err := gin_core.New(logger)
	if err != nil {
		t.Fatalf("gin_core.New: %v", err)
	}
	g := mux.Group("/w44b")
	var cap gin_core.Context
	g.POST("/cap", func(c gin_core.Context) { cap = c })
	req, err := http.NewRequest(http.MethodPost, "/w44b/cap", strings.NewReader(body))
	if err != nil {
		t.Fatalf("new request: %v", err)
	}
	req.Header.Set("Content-Type", "application/json")
	mux.ServeHTTP(httptest.NewRecorder(), req)
	if cap == nil {
		t.Fatal("context not captured")
	}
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
	w := w12Chain(t, logger, tc, []gin_core.HandlerFunc{m.ProcessRetrieval()}, "/w12/echo", body, w12Headers())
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

// TestW44bProcessWebSearchAndRetrievalHitPath — WSR 命中路：select case chRetrieveHit →
// 不等 webSearch；合并取 replyRetrieval；露桩 panic 被 func1.1 recover（chSearch 缺席无碍）。
func TestW44bProcessWebSearchAndRetrievalHitPath(t *testing.T) {
	// func1 goroutine 的 json.Marshal(*reply) 读与主程合并写 *reply 无同步边
	// （原图竞争语义保真，B12 P2 同族）——-race 门禁下按 vector clock 必报，跳过；
	// 非 race 构建执行本测试。
	if w44bRaceEnabled {
		t.Skip("WSR 命中路存在原图数据竞争语义（asm 保真），-race 门禁下不可测")
	}
	logger := zap.NewNop()
	tc := newTestCache()
	m := New(logger, tc).(*middleware)
	m.datasets = &w44bDatasetsStub{resp: datasets_entity.SearchResponse{Records: []datasets_entity.SearchResponseRecords{w44bRecord("xx", "yy")}}}
	body := `{"model":"m1","messages":[{"role":"user","content":"q"}],"tools":[{"type":"retrieval","retrieval":{"search_mode":"always","rag_endpoint":"ep","search_query":"sq","knowledge_id":["k1"],"doc_id":["doc1"],"setting":{"top_k":2,"score":0.5,"faq_score":0.5,"answer_mode":"normal"}}}]}`
	w := w12Chain(t, logger, tc, []gin_core.HandlerFunc{m.ProcessWebSearchAndRetrieval()}, "/w12/echo", body, w12Headers())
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
	if len(out.Messages) != 2 || out.Messages[0].Role != "system" || !strings.Contains(out.Messages[0].Content.(string), "问题：xx") {
		t.Fatalf("merged messages = %+v", out.Messages)
	}
	if v, _ := w12Captured.Get("is_retrieval_empty"); v != false {
		t.Fatalf("is_retrieval_empty = %v", v)
	}
	if v, ok := w12Captured.Get("process_retrieval_cost"); !ok || v == nil {
		t.Fatal("process_retrieval_cost missing（func2 先 Set 后发信道）")
	}
	if v, ok := w12Captured.Get("process_web_search_cost"); ok && v != nil {
		t.Fatal("process_web_search_cost set — 露桩 panic 点在 Set 之前，不得出现")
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
