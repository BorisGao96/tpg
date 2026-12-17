// P07-B44 巨核轮交付测试（FUNC-0xe968e0 GetIntentResult / FUNC-0xe97cc0 GetSkillCategoryResult /
// FUNC-0xe9a2c0 GetIntentResultNew + func1 样本回流 goroutine 真实现落位）。
// 桩面：llm_model_repo / datasets_repo 接口嵌入桩（w44c/w44b 同构收口）；BatchInsert 桩捕获
// datasetId/documentId/segments/scene。历史构建三副本共享（intentBuildHistory）直测 + 三核心
// 分支语义（marshal err / llm err 静默 / unmarshal err / choice empty / map err / Set 契约 /
// {搜索} qword 命中 / RAG: 剥尾+ParseFloat+0.6 门 / func1 分库 UUID）逐 asm 锚点断言。
package middleware

import (
	"encoding/json"
	"errors"
	"strings"
	"sync"
	"testing"
	"time"

	"app/internal/web/repository/api_repo/datasets_repo"
	"app/internal/web/repository/api_repo/datasets_repo/datasets_entity"
	"app/internal/web/repository/api_repo/llm_model_repo"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/service/chat_service"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// w45LlmStub — llm_model_repo.Repo 桩（w44cLlmStub 同构）。外审缺口整改（波5 外审非阻断
// 缺口②）：捕获实际发出的 paramJson/useUserToken，使请求参数正确性由测试保障（断言面见
// w45b 文件：prompt_id/model/max_tokens/键集结构/边界 Set 时序）。GSCWRM 路在 goroutine 内
// 调用，捕获面以 mu 承载。
type w45LlmStub struct {
	llm_model_repo.Repo
	resp      string
	err       error
	calls     int
	mu        sync.Mutex
	gotParams []json.RawMessage
	gotFlags  []bool
	park      chan struct{}
}

func (s *w45LlmStub) GetResult(c gin_core.Context, paramJson json.RawMessage, useUserToken bool) (json.RawMessage, error, int) {
	s.mu.Lock()
	s.calls++
	s.gotParams = append(s.gotParams, append(json.RawMessage(nil), paramJson...))
	s.gotFlags = append(s.gotFlags, useUserToken)
	s.mu.Unlock()
	if s.park != nil {
		<-s.park
	}
	if s.err != nil {
		return nil, s.err, 0
	}
	return json.RawMessage(s.resp), nil, 0
}

func (s *w45LlmStub) i() {}

func (s *w45LlmStub) snapshot() (int, []json.RawMessage, []bool) {
	s.mu.Lock()
	defer s.mu.Unlock()
	return s.calls, s.gotParams, s.gotFlags
}

// w45BatchStub — datasets_repo.Repo 桩：BatchInsert 参数捕获 + enter 同步（goroutine 完成
// 观测；stub 内 mutex 提供 HB，生产语义零同步改动——ISSUE-P07-010 同族声明）。
type w45BatchStub struct {
	datasets_repo.Repo
	mu         sync.Mutex
	datasetId  string
	documentId string
	params     datasets_entity.BatchInsertParam
	scene      string
	entered    chan struct{}
	once       sync.Once
}

func (s *w45BatchStub) BatchInsert(c gin_core.Context, datasetId string, documentId string, params datasets_entity.BatchInsertParam, scene string) (datasets_entity.BatchInsertResponse, error, int) {
	s.mu.Lock()
	s.datasetId, s.documentId, s.params, s.scene = datasetId, documentId, params, scene
	s.mu.Unlock()
	s.once.Do(func() { close(s.entered) })
	return datasets_entity.BatchInsertResponse{}, nil, 0
}

func w45Choices(content any) string {
	b, _ := json.Marshal(map[string]any{
		"choices": []map[string]any{{"message": map[string]any{"role": "assistant", "content": content}}},
	})
	return string(b)
}

func w45UserParam(content string) chat_service.CompletionsParam {
	return chat_service.CompletionsParam{Messages: []openai_model_entity.Message{{Role: "user", Content: content}}}
}

func w45AwaitBatch(t *testing.T, s *w45BatchStub) {
	t.Helper()
	select {
	case <-s.entered:
	case <-time.After(2 * time.Second):
		t.Fatal("BatchInsert not called within deadline")
	}
}

// TestW45IntentBuildHistory — 共享历史构建直测：user/assistant 段拼装、pending 尾收口、
// system 跳过、7000 rune 尾剥（保持 ≥1 元素）。
func TestW45IntentBuildHistory(t *testing.T) {
	param := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{
		{Role: "system", Content: "sys"},
		{Role: "user", Content: "q1"},
		{Role: "assistant", Content: "a1"},
		{Role: "user", Content: "q2"},
	}}
	history, elems := intentBuildHistory(param)
	want := "human:q1" + "\nsystem:" + "a1" + "\n" + "human:q2"
	if history != want {
		t.Fatalf("history=%q want %q", history, want)
	}
	if len(elems) != 2 {
		t.Fatalf("elems len=%d", len(elems))
	}
	// 尾收口：user 段无 assistant 跟随时直追加。
	_, elems2 := intentBuildHistory(w45UserParam("only"))
	if len(elems2) != 1 || elems2[0] != "human:only" {
		t.Fatalf("elems2=%v", elems2)
	}
}

// TestW45IntentResultSearchHit — 旧版：{搜索} qword 命中 → ("search", Category) + 双 Set
// （预置"语言模型" + 改写"搜索" + category）。
func TestW45IntentResultSearchHit(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	m.llmModelApi = &w45LlmStub{resp: w45Choices(`{"意图识别":"{搜索}","类别":"运维"}`)}
	act, cat := m.GetIntentResult(c, w45UserParam("q"))
	if act != "search" || cat != "运维" {
		t.Fatalf("got (%q,%q)", act, cat)
	}
	if v, _ := c.Get("web_search_auto_intent"); v != "搜索" { // 预置被命中改写
		t.Fatalf("auto_intent=%v", v)
	}
	if v, _ := c.Get("web_search_auto_intent_category"); v != "运维" {
		t.Fatalf("category=%v", v)
	}
}

// TestW45IntentResultLlmMiss — 非命中 → ("llm", Category)，auto_intent 保持预置"语言模型"。
func TestW45IntentResultLlmMiss(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	m.llmModelApi = &w45LlmStub{resp: w45Choices(`{"意图识别":"{闲聊}","类别":"聊天"}`)}
	act, cat := m.GetIntentResult(c, w45UserParam("q"))
	if act != "llm" || cat != "聊天" {
		t.Fatalf("got (%q,%q)", act, cat)
	}
	if v, _ := c.Get("web_search_auto_intent"); v != "语言模型" {
		t.Fatalf("auto_intent=%v", v)
	}
}

// TestW45IntentResultErrorFamily — marshal err / llm err（静默）/ unmarshal err / choice
// empty / map err 五路 fallback ("llm","")。
func TestW45IntentResultErrorFamily(t *testing.T) {
	// marshal err：Category!="" 且 auto_intent 预置已执行（Set 在 LLM 调用前）——本路在
	// 预置 Set 之前 return，两者皆无。
	c1, m1 := w44bCaptureCtx(t, "{}")
	// marshal err 不可经桩注入（构造体字段均可 Marshal），以 llm err/parse err 覆盖主 fallback 面。
	m1.llmModelApi = &w45LlmStub{err: errors.New("boom")}
	if act, cat := m1.GetIntentResult(c1, w45UserParam("q")); act != "llm" || cat != "" {
		t.Fatalf("llm-err got (%q,%q)", act, cat)
	}
	if _, ok := c1.Get("web_search_auto_intent"); !ok {
		t.Fatal("preset Set missing before LLM call")
	}
	c2, m2 := w44bCaptureCtx(t, "{}")
	m2.llmModelApi = &w45LlmStub{resp: "not-json"}
	if act, cat := m2.GetIntentResult(c2, w45UserParam("q")); act != "llm" || cat != "" {
		t.Fatalf("unmarshal-err got (%q,%q)", act, cat)
	}
	c3, m3 := w44bCaptureCtx(t, "{}")
	m3.llmModelApi = &w45LlmStub{resp: `{"choices":[]}`}
	if act, _ := m3.GetIntentResult(c3, w45UserParam("q")); act != "llm" {
		t.Fatalf("choice-empty got %q", act)
	}
	c4, m4 := w44bCaptureCtx(t, "{}")
	m4.llmModelApi = &w45LlmStub{resp: w45Choices("not-map")}
	if act, cat := m4.GetIntentResult(c4, w45UserParam("q")); act != "llm" || cat != "" {
		t.Fatalf("map-err got (%q,%q)", act, cat)
	}
}

// TestW45SkillCategoryResult — 技能分类核心：成功路 Set(category)+返回类别；错误族一律 ""。
func TestW45SkillCategoryResult(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	m.llmModelApi = &w45LlmStub{resp: w45Choices(`{"类别":"数据库"}`)}
	if got := m.GetSkillCategoryResult(c, w45UserParam("q")); got != "数据库" {
		t.Fatalf("got %q", got)
	}
	if v, _ := c.Get("web_search_auto_intent_category"); v != "数据库" {
		t.Fatalf("Set=%v", v)
	}
	// 空类别：无 Set。
	c2, m2 := w44bCaptureCtx(t, "{}")
	m2.llmModelApi = &w45LlmStub{resp: w45Choices(`{"类别":""}`)}
	if got := m2.GetSkillCategoryResult(c2, w45UserParam("q")); got != "" {
		t.Fatalf("empty got %q", got)
	}
	if _, ok := c2.Get("web_search_auto_intent_category"); ok {
		t.Fatal("unexpected Set on empty category")
	}
	// 错误族三路。
	for name, st := range map[string]*w45LlmStub{
		"llm-err":    {err: errors.New("boom")},
		"bad-json":   {resp: "not-json"},
		"choice-emp": {resp: `{"choices":[]}`},
		"map-err":    {resp: w45Choices("nope")},
	} {
		cx, mx := w44bCaptureCtx(t, "{}")
		mx.llmModelApi = st
		if got := mx.GetSkillCategoryResult(cx, w45UserParam("q")); got != "" {
			t.Fatalf("%s got %q", name, got)
		}
	}
}

// TestW45IntentResultNewSearch — 新版：conf≥0.6 → "search" + Set(auto_intent,"搜索")；
// func1 goroutine 样本回流（单轮库 UUID + documentId + scene）。
func TestW45IntentResultNewSearch(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	batch := &w45BatchStub{entered: make(chan struct{})}
	m.datasets = batch
	m.llmModelApi = &w45LlmStub{resp: w45Choices(`{"意图识别":"{搜索}RAG:0.9"}`)}
	if got := m.GetIntentResultNew(c, w45UserParam("q")); got != "search" {
		t.Fatalf("got %q", got)
	}
	if v, _ := c.Get("web_search_auto_intent"); v != "搜索" {
		t.Fatalf("Set=%v", v)
	}
	w45AwaitBatch(t, batch)
	batch.mu.Lock()
	defer batch.mu.Unlock()
	if batch.datasetId != "be59e408-e5ae-4e5b-b3f2-ca952984099e" { // 单轮库
		t.Fatalf("datasetId=%q", batch.datasetId)
	}
	if batch.documentId != "640cb3fd-f29c-459f-8d98-a3aad72c85fa" {
		t.Fatalf("documentId=%q", batch.documentId)
	}
	if batch.scene != "intent_rag_moderation" {
		t.Fatalf("scene=%q", batch.scene)
	}
	if len(batch.params.Segments) != 1 || batch.params.Segments[0].Content != "human:q" ||
		batch.params.Segments[0].Answer != "{搜索}RAG:0.9" {
		t.Fatalf("segments=%+v", batch.params.Segments)
	}
	if _, err := time.Parse("2006-01-02T15:04:05", batch.params.Segments[0].Expires); err != nil {
		t.Fatalf("expires format: %v", err)
	}
}

// TestW45IntentResultNewMultiTurnDataset — 多轮（elems>1）→ 多轮库 UUID。
func TestW45IntentResultNewMultiTurnDataset(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	batch := &w45BatchStub{entered: make(chan struct{})}
	m.datasets = batch
	m.llmModelApi = &w45LlmStub{resp: w45Choices(`{"意图识别":"{搜索}RAG:0.99"}`)}
	param := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{
		{Role: "user", Content: "q1"},
		{Role: "assistant", Content: "a1"},
		{Role: "user", Content: "q2"},
	}}
	if got := m.GetIntentResultNew(c, param); got != "search" {
		t.Fatalf("got %q", got)
	}
	w45AwaitBatch(t, batch)
	batch.mu.Lock()
	defer batch.mu.Unlock()
	if batch.datasetId != "952aa6a8-b24d-48c8-b35f-423a60111131" {
		t.Fatalf("datasetId=%q", batch.datasetId)
	}
	if batch.params.Segments[0].Answer != "{搜索}RAG:0.99" {
		t.Fatalf("answer=%q", batch.params.Segments[0].Answer)
	}
}

// TestW45IntentResultNewThresholds — RAG: 解析面：无 "}" 尾直 Split、剥尾单层、conf<0.6 →
// "llm"、Split 段数≠2 / ParseFloat 失败 → "llm"（goroutine 不触发——解析失败不入库）。
func TestW45IntentResultNewThresholds(t *testing.T) {
	cases := []struct {
		intent string
		want   string
		batch  bool // 是否期待样本回流
	}{
		{"{搜索}RAG:0.6", "search", true},      // 边界=门限（UCOMISD JNC 含等号）
		{"{搜索}RAG:0.59", "llm", true},        // 低置信仍入库（newproc 在 conf 判定前）
		{"{搜索}RAG:0.9", "search", true},      // 无 '}' 尾（Split 直解）
		{"{搜索}RAG:abc", "llm", false},        // ParseFloat 失败
		{"{搜索}RAG:0.5RAG:0.7", "llm", false}, // 3 段
		{"{搜索}", "llm", false},               // 无 RAG: 分隔
		{"", "llm", false},                   // 空 Intent
	}
	for _, tc := range cases {
		c, m := w44bCaptureCtx(t, "{}")
		batch := &w45BatchStub{entered: make(chan struct{})}
		m.datasets = batch
		m.llmModelApi = &w45LlmStub{resp: w45Choices(`{"意图识别":"` + tc.intent + `"}`)}
		if got := m.GetIntentResultNew(c, w45UserParam("q")); got != tc.want {
			t.Fatalf("intent=%q got %q want %q", tc.intent, got, tc.want)
		}
		if tc.batch {
			w45AwaitBatch(t, batch)
		} else {
			select {
			case <-batch.entered:
				t.Fatalf("intent=%q unexpected sample insert", tc.intent)
			case <-time.After(50 * time.Millisecond):
			}
		}
	}
}

// TestW45IntentResultNewErrorFamily — 新版错误族 fallback "llm"；无预置 Set（LLM 调用前
// 无 Set 段——New-vs-Old 对照差异面）。
func TestW45IntentResultNewErrorFamily(t *testing.T) {
	c1, m1 := w44bCaptureCtx(t, "{}")
	m1.llmModelApi = &w45LlmStub{err: errors.New("boom")}
	if got := m1.GetIntentResultNew(c1, w45UserParam("q")); got != "llm" {
		t.Fatalf("llm-err got %q", got)
	}
	if _, ok := c1.Get("web_search_auto_intent"); ok {
		t.Fatal("unexpected preset Set in New version")
	}
	for name, st := range map[string]*w45LlmStub{
		"bad-json":   {resp: "not-json"},
		"choice-emp": {resp: `{"choices":[]}`},
		"map-err":    {resp: w45Choices("nope")},
	} {
		cx, mx := w44bCaptureCtx(t, "{}")
		mx.llmModelApi = st
		if got := mx.GetIntentResultNew(cx, w45UserParam("q")); got != "llm" {
			t.Fatalf("%s got %q", name, got)
		}
	}
}

// TestW45GSCWRMRealLlmPath — GSCWRM rag 空→wg.Wait 等 LLM 路：前向声明桩已替换为真实现，
// rag 空 + LLM 命中 "数据库" → 整体 "数据库" + Set；rag 空且 LLM 类别空 → 整体 ""。
func TestW45GSCWRMRealLlmPath(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	m.datasets = &w44bDatasetsStub{} // Search 空响应 → rag ""
	m.llmModelApi = &w45LlmStub{resp: w45Choices(`{"类别":"数据库"}`)}
	param := w45UserParam("q")
	if got := m.GetSkillCategoryWithRagModeration(c, param); got != "数据库" {
		t.Fatalf("got %q", got)
	}
	if v, _ := c.Get("web_search_auto_intent_category"); v != "数据库" {
		t.Fatalf("Set=%v", v)
	}
	c2, m2 := w44bCaptureCtx(t, "{}")
	m2.datasets = &w44bDatasetsStub{}
	m2.llmModelApi = &w45LlmStub{resp: w45Choices(`{"类别":""}`)}
	if got := m2.GetSkillCategoryWithRagModeration(c2, param); got != "" {
		t.Fatalf("empty got %q", got)
	}
	if _, ok := c2.Get("web_search_auto_intent_category"); ok {
		t.Fatal("unexpected Set on empty path")
	}
}

// TestW45GIRBMUnaffected — 残量回归：RAG 审核路两函数不触碰 LLM 面（已通过外审实现面
// 不改动声明的行为锚点）。
func TestW45GIRBMUnaffected(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	m.datasets = &w44bDatasetsStub{resp: w44dRagResp(`{"意图识别":"{搜索}RAG:0.9"}`)}
	if got := m.GetIntentResultByRagModeration(c, w45UserParam("q"), []string{"d1"}, []string{"p1"}); got != "search" {
		t.Fatalf("got %q", got)
	}
	if !strings.Contains(w44dRagResp("{}").Records[0].Segment.Answer, "{}") {
		t.Fatal("helper sanity")
	}
}
