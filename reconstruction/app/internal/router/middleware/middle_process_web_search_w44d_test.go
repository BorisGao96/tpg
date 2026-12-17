// P07-B44 W12 波3 残量交付测试（ProcessWebSearch 编排链 + RAG/LLM 意图·技能分类族）：
// doProcessWebSearch 三路（bind 失败/无工具透传/命中改写）、GSCWRM 竞速两路、
// GSCBRM 参数与解析三路、GIRBM 阈值判定表。桩面沿 w44b/w44c（datasets/search/llm/location
// 接口嵌入桩收口）；生产字节零同步改动。
package middleware

import (
	"encoding/json"
	"io"
	"net/http"
	"reflect"
	"strings"
	"testing"

	"app/internal/web/repository/api_repo/datasets_repo/datasets_entity"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/repository/api_repo/search_result_repo/search_result_entity"
	"app/internal/web/service/chat_service"

	"go.uber.org/zap"
	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// w44dRagResp — 组装单条 Records（Segment.Answer 承载 JSON 文本）的 SearchResponse。
func w44dRagResp(answer string) datasets_entity.SearchResponse {
	return datasets_entity.SearchResponse{Records: []datasets_entity.SearchResponseRecords{w44bRecord("", answer)}}
}

// w44dCheckRetrievalModel — GIRBM/GSCBRM 共用 SearchParam 检索模型断言基线（固定写死四件套）。
func w44dCheckRetrievalModel(t *testing.T, p datasets_entity.SearchParam) {
	t.Helper()
	rm := p.RetrievalModel
	if rm.SearchMethod != "hybrid_search" || !rm.RerankingEnable ||
		rm.RerankingModel.RerankingProviderName != "qiyuan" ||
		rm.RerankingModel.RerankingModelName != "bge-reranker-base" ||
		rm.TopK != 1 || !rm.ScoreThresholdEnable || rm.ScoreThreshold != 0.95 {
		t.Fatalf("retrieval_model mismatch: %+v", rm)
	}
}

func readAllBody(c gin_core.Context) (string, error) {
	b, err := io.ReadAll(c.Request().Body)
	return string(b), err
}

// TestW44dDoProcessWebSearchBindFail — bind 失败路：400/1001/固定文案（asm 0xe9312c-0xe93136）。
func TestW44dDoProcessWebSearchBindFail(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{")
	httpCode, errCode, reason := m.doProcessWebSearch(c)
	if httpCode != 400 || errCode != 1001 || reason != "请检查参数类型和必传参数" {
		t.Fatalf("got %d/%d/%q", httpCode, errCode, reason)
	}
}

// TestW44dDoProcessWebSearchPassthrough — 无 web_search 工具透传：200/0/"" 且 body 原样
// （updateParamByWebSearch 早退；reset③ 落 Marshal 后字节）。
func TestW44dDoProcessWebSearchPassthrough(t *testing.T) {
	body := `{"model":"m1","messages":[{"role":"user","content":"q"}]}`
	c, m := w44bCaptureCtx(t, body)
	httpCode, errCode, reason := m.doProcessWebSearch(c)
	if httpCode != 200 || errCode != 0 || reason != "" {
		t.Fatalf("got %d/%d/%q", httpCode, errCode, reason)
	}
	b, err := readAllBody(c)
	if err != nil {
		t.Fatalf("read body: %v", err)
	}
	var want, got map[string]any
	if err := json.Unmarshal([]byte(body), &want); err != nil {
		t.Fatalf("want unmarshal: %v", err)
	}
	if err := json.Unmarshal([]byte(b), &got); err != nil {
		t.Fatalf("got unmarshal: %v (body=%s)", err, b)
	}
	mm, _ := got["messages"]
	md, _ := got["model"]
	if !reflect.DeepEqual(want["messages"], mm) || md != "m1" {
		t.Fatalf("body core changed: want %v got messages %v model %v", want, mm, md)
	}
}

// TestW44dDoProcessWebSearchRewriteE2E — 命中路：search_mode=always + system {{#context#}}
// 占位 → 200 且 reset③ body 含检索结果（*reply=replyNew 整体拷回勘误②的行为面断言）。
func TestW44dDoProcessWebSearchRewriteE2E(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	adm := &w44bAdmStub{promptTokens: 14} // 360GPT 路 func4 锚：release 链有序化 *rstLen 写
	rel := make(chan struct{})
	gate := make(chan struct{})
	loc := &w44cLocationStub{gate: gate} // func3 停泊：消息读完成后才放行，主流程改写无重叠
	m.searchApi = &w44bSearchStub{resp: []search_result_entity.SearchResultRst{{Content: "命中内容XYZ"}}, release: rel, releaseAdm: adm}
	adm.waitRelease = rel
	m.admManageApi = adm
	m.locationApi = loc
	m.llmModelApi = &w44cLlmStub{resp: w44cChoicesResp(`{"need_search":true,"search_query":["kw"]}`)}
	body := `{"model":"360GPT-v4","messages":[{"role":"system","content":"sys {{#context#}}"},{"role":"user","content":"q"}],"tools":[{"type":"web_search","web_search":{"search_query":"问题","search_mode":"always"}}]}`
	c.Request().Body = io.NopCloser(strings.NewReader(body)) // w44bCaptureCtx 消费了原体；do 层重新 ReadAll
	httpCode, errCode, reason := m.doProcessWebSearch(c)
	if httpCode != 200 || errCode != 0 || reason != "" {
		t.Fatalf("got %d/%d/%q", httpCode, errCode, reason)
	}
	b, _ := readAllBody(c)
	if !strings.Contains(b, "命中内容XYZ") {
		t.Fatalf("rewritten body lacks search result: %s", b)
	}
	if strings.Contains(b, "{{#context#}}") {
		t.Fatalf("placeholder not replaced: %s", b)
	}
	close(gate)                                              // 主流程已过全部写点→放行 func3 完成写+Set（w44cWSRHitChain 同构）
	w44cAwaitKey(t, c, "process_web_search_split_word_cost") // func3 全完成的排空观测
	if v, ok := c.Get("web_search_search_keywords"); !ok || v != "kw" {
		t.Fatalf("keywords Set = %v %v", v, ok)
	}
}

// TestW44dSkillCategoryRagDirect — GSCBRM 直透路：固定 datasetId/scene/检索模型捕获断言 +
// {"类别"} 直解返回（无阈值无 Set）。
func TestW44dSkillCategoryRagDirect(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	stub := &w44bDatasetsStub{resp: w44dRagResp(`{"类别":"编程"}`)}
	m.datasets = stub
	param := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{{Role: "user", Content: "怎么部署"}}}
	got := m.GetSkillCategoryByRagModeration(c, param)
	if got != "编程" {
		t.Fatalf("got %q", got)
	}
	if stub.calls != 1 || stub.gotScene != "intent_rag_moderation" {
		t.Fatalf("calls=%d scene=%q", stub.calls, stub.gotScene)
	}
	p := stub.gotParams
	if p.Query != "怎么部署" {
		t.Fatalf("query=%q", p.Query)
	}
	if len(p.DatasetIds) != 1 || p.DatasetIds[0] != "7683fa07-b35e-454a-909a-3cee97257931" {
		t.Fatalf("datasetIds=%v", p.DatasetIds)
	}
	w44dCheckRetrievalModel(t, p)
}

// TestW44dSkillCategoryRagEmptyAndErr — 空 Records→""；Answer 非 JSON→""（log.Error 路）。
func TestW44dSkillCategoryRagEmptyAndErr(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	param := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{{Role: "user", Content: "q"}}}
	m.datasets = &w44bDatasetsStub{resp: datasets_entity.SearchResponse{}}
	if got := m.GetSkillCategoryByRagModeration(c, param); got != "" {
		t.Fatalf("empty records got %q", got)
	}
	m.datasets = &w44bDatasetsStub{resp: w44dRagResp("not-json")}
	if got := m.GetSkillCategoryByRagModeration(c, param); got != "" {
		t.Fatalf("bad json got %q", got)
	}
}

// TestW44dIntentRagThresholds — GIRBM 判定表：≥0.5→search、<0.5→llm、Parse 失败/无分隔/
// 空意图/尾 } 剥除各形态。
func TestW44dIntentRagThresholds(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	ids := []string{"ds1"}
	docIds := []string{"doc1"}
	cases := []struct {
		answer string
		want   string
	}{
		{`{"意图识别":"search RAG:0.8"}`, "search"},
		{`{"意图识别":"RAG:0.3"}`, "llm"},
		{`{"意图识别":"RAG:0.500000}"}`, "search"}, // 尾 } 剥除后恰 0.5
		{`{"意图识别":"RAG:abc"}`, ""},
		{`{"意图识别":"norag"}`, ""},
		{`{"意图识别":""}`, ""},
		{`{"其他":"x"}`, ""},
	}
	for _, tc := range cases {
		stub := &w44bDatasetsStub{resp: w44dRagResp(tc.answer)}
		m.datasets = stub
		param := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{{Role: "user", Content: "q"}}}
		if got := m.GetIntentResultByRagModeration(c, param, ids, docIds); got != tc.want {
			t.Fatalf("answer %s: got %q want %q", tc.answer, got, tc.want)
		}
		p := stub.gotParams
		if len(p.DatasetIds) != 1 || p.DatasetIds[0] != "ds1" || len(p.DocIds) != 1 || p.DocIds[0] != "doc1" {
			t.Fatalf("ids not propagated: %+v", p)
		}
	}
	// 尾消息非 user / 空 Messages / 空 query → 全 ""（不触 Search）
	m.datasets = &w44bDatasetsStub{}
	nonUser := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{{Role: "assistant", Content: "a"}}}
	if got := m.GetIntentResultByRagModeration(c, nonUser, ids, docIds); got != "" {
		t.Fatalf("non-user got %q", got)
	}
	if got := m.GetIntentResultByRagModeration(c, chat_service.CompletionsParam{}, ids, docIds); got != "" {
		t.Fatalf("empty messages got %q", got)
	}
	if stub := m.datasets.(*w44bDatasetsStub); stub.calls != 0 {
		t.Fatalf("unexpected Search calls=%d", stub.calls)
	}
}

// TestW44dGSCWRMRagHit — RAG 命中路：直透类别 + Set 键值；LLM goroutine 不阻塞主返回。
// w45 巨核轮后 GSCWRM.func1 走真实现面：llm 桩 + gate 门——rag 命中即刻返回，func1 的
// beego defaultSetting AddFilters 写（beego v2.1.6 全局共享 setting，非本函数缺陷）在
// 主测试退出后仍可能与其余用例的 withCnf 写构成跨测试 race；stub resp="" 时 GetResult
// 仍触达 AddFilters，故以永久 gate 停驻 func1 于 LLM 调用前（write-after-read 时序整形，
// 生产字节零同步改动，ISSUE-P07-010 同族声明）。
func TestW44dGSCWRMRagHit(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	m.datasets = &w44bDatasetsStub{resp: w44dRagResp(`{"类别":"运维"}`)}
	m.llmModelApi = &w45LlmStub{resp: w45Choices(`{"类别":"漏网"}`), park: make(chan struct{})} // rag 命中应直透，不消费；func1 永久停驻于 LLM 调用内（免释放后写，见头注）
	param := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{{Role: "user", Content: "q"}}}
	if got := m.GetSkillCategoryWithRagModeration(c, param); got != "运维" {
		t.Fatalf("got %q", got)
	}
	if v, ok := c.Get("web_search_auto_intent_category"); !ok || v != "运维" {
		t.Fatalf("Set value=%v ok=%v", v, ok)
	}
}

// TestW44dGSCWRMRagEmpty — RAG 空→wg.Wait 等 LLM 路：真实现 LLM 类别空→整体 "" 且无 Set。
func TestW44dGSCWRMRagEmpty(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	m.datasets = &w44bDatasetsStub{}
	m.llmModelApi = &w45LlmStub{resp: w45Choices(`{"类别":""}`)}
	param := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{{Role: "user", Content: "q"}}}
	if got := m.GetSkillCategoryWithRagModeration(c, param); got != "" {
		t.Fatalf("got %q", got)
	}
	if _, ok := c.Get("web_search_auto_intent_category"); ok {
		t.Fatal("unexpected Set on empty path")
	}
}

// TestW44dProcessWebSearchHandler — 路由包装器链路：bind 失败→400 + JSON 信封 +
// Content-Type 头（writeJSONContentType 面）。
func TestW44dProcessWebSearchHandler(t *testing.T) {
	logger := zap.NewNop()
	m := New(logger, newTestCache()).(*middleware)
	w := w12Chain(t, logger, newTestCache(), []gin_core.HandlerFunc{m.ProcessWebSearch()}, "/w12/echo", "{", w12Headers())
	if w.Code != http.StatusBadRequest {
		t.Fatalf("status=%d body=%s", w.Code, w.Body.String())
	}
	if ct := w.Header().Get("Content-Type"); ct != "application/json; charset=utf-8" {
		t.Fatalf("content-type=%q", ct)
	}
	var env struct {
		Error struct {
			Code    string `json:"code"`
			Message string `json:"message"`
		} `json:"error"`
	}
	if err := json.Unmarshal(w.Body.Bytes(), &env); err != nil {
		t.Fatalf("envelope: %v body=%s", err, w.Body.String())
	}
	if env.Error.Code != "1001" || env.Error.Message != "请检查参数类型和必传参数" {
		t.Fatalf("envelope=%+v", env.Error)
	}
}
