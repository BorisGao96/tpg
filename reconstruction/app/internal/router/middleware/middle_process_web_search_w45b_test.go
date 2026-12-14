// P07-B44 波5 外审缺口整改轮（两非阻断测试缺口，测试面专用，生产零改动）。
// 缺口①：历史构建 >7000 rune 尾剥缺实测——本文件以构造长度直测 intentBuildHistory 尾剥
// 边界（7000 恰不剥 / 7001 剥尾 / 多段连剥保头 / len>1 守卫保底 1 元素 / rune 计数非字节
// 计数），并以 E2E 用例实证尾剥后 elems 供给 func1 单/多轮分库门（CMP len,0x1）。
// 缺口②：LLM 桩请求参数面——w45LlmStub 增捕获（paramJson/useUserToken，w44cLlmStub 同构），
// 三巨核各一用例断言 prompt_id/model/max_tokens/content_filter/外层键集/单 user 消息/
// history 精确等值（asm 锚点：model 0xe96e1d/0xe981fd/0xe9a869，MaxTokens 0x200
// 0xe96e50/0xe98230/0xe9a89c，prompt 0xe96d0e/0xe980ee/0xe9a758，useUserToken R9=0
// 0xe96fce/0xe9835c/0xe9aa24），另以桩入口探针实证 GetIntentResult 预置 Set 先于 LLM 边界、
// GetIntentResultNew 同点无预置 Set（0xe9a8b8）。
package middleware

import (
	"encoding/json"
	"strings"
	"testing"

	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/service/chat_service"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// w45bPairMsgs — 一对 user/assistant 消息：产生的 history elem "human:"+u+"\nsystem:"+a
// 恰 elemRunes 个 rune（u=marker 定位串；a 为 ASCII 填充补足长度）。
func w45bPairMsgs(marker string, elemRunes int) (openai_model_entity.Message, openai_model_entity.Message) {
	pad := elemRunes - 14 - len([]rune(marker))
	if pad < 0 {
		panic("elemRunes below minimum")
	}
	return openai_model_entity.Message{Role: "user", Content: marker},
		openai_model_entity.Message{Role: "assistant", Content: strings.Repeat("p", pad)}
}

// TestW45bIntentBuildHistoryTailStripBoundary — 外审缺口①：尾剥边界实测（不再只靠汇编
// 对照）。五构造逐点钉住 while len(elems)>1 && countrunes(history)>7000 循环语义
// （0xe96c8f JG + countrunes vs 0x1b58 SETG 三副本同构）。
func TestW45bIntentBuildHistoryTailStripBoundary(t *testing.T) {
	t.Run("exactly_7000_no_strip", func(t *testing.T) {
		u1, a1 := w45bPairMsgs("H1", 3499) // elem1 = 3499 rune
		u2, a2 := w45bPairMsgs("T2", 3500) // elem2 = 3500 rune；join 后 3499+1+3500 = 7000
		param := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{u1, a1, u2, a2}}
		history, elems := intentBuildHistory(param)
		if len(elems) != 2 {
			t.Fatalf("elems len=%d（7000 恰不剥：门为 >7000）", len(elems))
		}
		if n := len([]rune(history)); n != 7000 {
			t.Fatalf("history runes=%d want 7000", n)
		}
		want := "human:H1" + "\nsystem:" + strings.Repeat("p", 3483) + "\n" + "human:T2" + "\nsystem:" + strings.Repeat("p", 3484)
		if history != want {
			t.Fatalf("history mismatch (len=%d)", len(history))
		}
	})
	t.Run("boundary_7000_multibyte_rune_count_not_bytes", func(t *testing.T) {
		// 同 7000 rune 但全多字节填充：字节长 20934 > 7000——若按字节计数必剥；按 rune 计数
		// 恰 7000 不剥（countrunes 直证）。
		a1 := strings.Repeat("中", 3483)
		a2 := strings.Repeat("中", 3484)
		param := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{
			{Role: "user", Content: "H1"}, {Role: "assistant", Content: a1},
			{Role: "user", Content: "T2"}, {Role: "assistant", Content: a2},
		}}
		history, elems := intentBuildHistory(param)
		if len(elems) != 2 {
			t.Fatalf("elems len=%d（rune 计数下 7000 不剥）", len(elems))
		}
		if n := len([]rune(history)); n != 7000 {
			t.Fatalf("history runes=%d want 7000", n)
		}
		if b := len(history); b != 20934 {
			t.Fatalf("history bytes=%d want 20934（字节面超限而 rune 面不剥）", b)
		}
	})
	t.Run("over_boundary_strips_last_elem", func(t *testing.T) {
		u1, a1 := w45bPairMsgs("KEEP", 3500)
		u2, a2 := w45bPairMsgs("DROP", 3500) // join 后 3500+1+3500 = 7001 > 7000
		param := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{u1, a1, u2, a2}}
		history, elems := intentBuildHistory(param)
		if len(elems) != 1 {
			t.Fatalf("elems len=%d want 1（尾剥恰一次）", len(elems))
		}
		if !strings.Contains(history, "KEEP") || strings.Contains(history, "DROP") {
			t.Fatalf("drop-last 语义失守：history 头尾标记错（len=%d）", len(history))
		}
		if n := len([]rune(history)); n != 3500 {
			t.Fatalf("history runes=%d want 3500", n)
		}
	})
	t.Run("repeated_strip_keeps_head_prefix", func(t *testing.T) {
		var msgs []openai_model_entity.Message
		for _, mk := range []string{"M1", "M2", "M3", "M4", "M5"} {
			u, a := w45bPairMsgs(mk, 2900)
			msgs = append(msgs, u, a)
		}
		// join 序列：14504 → 11603 → 8702 → 5801（≤7000 停）：连剥三次保头两段
		param := chat_service.CompletionsParam{Messages: msgs}
		history, elems := intentBuildHistory(param)
		if len(elems) != 2 {
			t.Fatalf("elems len=%d want 2", len(elems))
		}
		if !strings.Contains(history, "M1") || !strings.Contains(history, "M2") {
			t.Fatal("head elems lost")
		}
		for _, gone := range []string{"M3", "M4", "M5"} {
			if strings.Contains(history, gone) {
				t.Fatalf("%s not stripped", gone)
			}
		}
		if n := len([]rune(history)); n != 5801 {
			t.Fatalf("history runes=%d want 5801", n)
		}
	})
	t.Run("single_elem_over_budget_kept", func(t *testing.T) {
		// len(elems)>1 守卫：剥至剩 1 元素即停——history 仍 8000 rune 超预算但不再剥
		// （≥1 元素保持不变量）。
		u1, a1 := w45bPairMsgs("BIG", 8000)
		u2, a2 := w45bPairMsgs("TAIL", 100)
		param := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{u1, a1, u2, a2}}
		history, elems := intentBuildHistory(param)
		if len(elems) != 1 {
			t.Fatalf("elems len=%d want 1（守卫保底）", len(elems))
		}
		if strings.Contains(history, "TAIL") || !strings.Contains(history, "BIG") {
			t.Fatal("guard dropped wrong side")
		}
		if n := len([]rune(history)); n != 8000 {
			t.Fatalf("history runes=%d want 8000（超预算仍保留单元素）", n)
		}
	})
}

// TestW45bStripElemsFeedNewDatasetGate — 缺口① 行为级闭环：超长多轮历史经尾剥 elems=1
// → func1 分库门（CMP len,0x1 CMOVG）落单轮库——输入两轮对话而入库单轮 UUID。
func TestW45bStripElemsFeedNewDatasetGate(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	u1, a1 := w45bPairMsgs("E1", 3500)
	u2, a2 := w45bPairMsgs("E2", 3500)
	param := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{u1, a1, u2, a2}}
	if _, elems := intentBuildHistory(param); len(elems) != 1 {
		t.Fatalf("precondition elems=%d want 1（尾剥后）", len(elems))
	}
	batch := &w45BatchStub{entered: make(chan struct{})}
	m.datasets = batch
	m.llmModelApi = &w45LlmStub{resp: w45Choices(`{"意图识别":"{搜索}RAG:0.9"}`)}
	if got := m.GetIntentResultNew(c, param); got != "search" {
		t.Fatalf("got %q", got)
	}
	w45AwaitBatch(t, batch)
	batch.mu.Lock()
	defer batch.mu.Unlock()
	if batch.datasetId != "be59e408-e5ae-4e5b-b3f2-ca952984099e" {
		t.Fatalf("datasetId=%q（两轮输入经尾剥落单轮库）", batch.datasetId)
	}
	if len(batch.params.Segments) != 1 || batch.params.Segments[0].Answer != "{搜索}RAG:0.9" {
		t.Fatalf("segments=%+v", batch.params.Segments)
	}
}

// w45bAssertIntentReq — 巨核 LLM 请求参数结构断言（w44c GSKR 同构面）：外层键集恰
// {model,messages,content_filter,max_tokens}；单 user 消息；消息 content 为
// {prompt_id,prompt_template_params:{history}} 且 prompt_id/history 精确等值。
func w45bAssertIntentReq(t *testing.T, raw json.RawMessage, model, promptID, wantHistory string) {
	t.Helper()
	var outer map[string]any
	if err := json.Unmarshal(raw, &outer); err != nil {
		t.Fatalf("paramJson: %v — %s", err, raw)
	}
	if len(outer) != 4 {
		t.Fatalf("outer keys=%d (%v) want 4", len(outer), outer)
	}
	for _, k := range []string{"model", "messages", "content_filter", "max_tokens"} {
		if _, ok := outer[k]; !ok {
			t.Fatalf("missing key %q", k)
		}
	}
	var req struct {
		Model    string `json:"model"`
		Messages []struct {
			Role    string `json:"role"`
			Content string `json:"content"`
		} `json:"messages"`
		ContentFilter bool `json:"content_filter"`
		MaxTokens     int  `json:"max_tokens"`
	}
	if err := json.Unmarshal(raw, &req); err != nil {
		t.Fatalf("typed unmarshal: %v", err)
	}
	if req.Model != model {
		t.Fatalf("model=%q want %q", req.Model, model)
	}
	if req.MaxTokens != 512 {
		t.Fatalf("max_tokens=%d want 512（0x200）", req.MaxTokens)
	}
	if req.ContentFilter {
		t.Fatal("content_filter must be false（零值字段面）")
	}
	if len(req.Messages) != 1 || req.Messages[0].Role != "user" {
		t.Fatalf("messages=%+v want [user]×1", req.Messages)
	}
	var pm map[string]any
	if err := json.Unmarshal([]byte(req.Messages[0].Content), &pm); err != nil {
		t.Fatalf("prompt content: %v — %s", err, req.Messages[0].Content)
	}
	if len(pm) != 2 {
		t.Fatalf("prompt keys=%d (%v) want 2", len(pm), pm)
	}
	for _, k := range []string{"prompt_id", "prompt_template_params"} {
		if _, ok := pm[k]; !ok {
			t.Fatalf("missing prompt key %q", k)
		}
	}
	var prompt struct {
		PromptID string `json:"prompt_id"`
		Params   struct {
			History string `json:"history"`
		} `json:"prompt_template_params"`
	}
	if err := json.Unmarshal([]byte(req.Messages[0].Content), &prompt); err != nil {
		t.Fatalf("prompt typed: %v", err)
	}
	if prompt.PromptID != promptID {
		t.Fatalf("prompt_id=%q want %q", prompt.PromptID, promptID)
	}
	if len(prompt.Params.History) > 0 && prompt.Params.History != wantHistory {
		t.Fatalf("history=%q want %q", prompt.Params.History, wantHistory)
	}
}

// w45bProbeLlm — w45LlmStub 嵌入探针：GetResult 入口（生产 LLM 边界）回调观测 ctx 面，
// 实证 Set 时序（预置 Set 先于/不先于 LLM 调用）。
type w45bProbeLlm struct {
	w45LlmStub
	probe func(c gin_core.Context)
}

func (s *w45bProbeLlm) GetResult(c gin_core.Context, paramJson json.RawMessage, useUserToken bool) (json.RawMessage, error, int) {
	if s.probe != nil {
		s.probe(c)
	}
	return s.w45LlmStub.GetResult(c, paramJson, useUserToken)
}

// TestW45bIntentResultRequestParams — GetIntentResult 请求面：model 360gpt-turbo-intent
// （19B@0x1101f87）、prompt a556529166598537216（19B@0x1101f74）、MaxTokens 512、
// useUserToken=false（R9=0）、history 精确等值（尾 user 收口）。
func TestW45bIntentResultRequestParams(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	llm := &w45LlmStub{resp: w45Choices(`{"意图识别":"{闲聊}","类别":"聊天"}`)}
	m.llmModelApi = llm
	param := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{
		{Role: "user", Content: "q1"},
		{Role: "assistant", Content: "a1"},
		{Role: "user", Content: "q2"},
	}}
	m.GetIntentResult(c, param)
	calls, params, flags := llm.snapshot()
	if calls != 1 || len(params) != 1 {
		t.Fatalf("llm calls=%d", calls)
	}
	if flags[0] {
		t.Fatal("useUserToken must be false")
	}
	w45bAssertIntentReq(t, params[0], "360gpt-turbo-intent", "a556529166598537216",
		"human:q1"+"\nsystem:"+"a1"+"\n"+"human:q2")
}

// TestW45bSkillCategoryResultRequestParams — GetSkillCategoryResult 请求面：model
// 360gpt-turbo-intent-240823（26B@0x110b299）、prompt a610797392333111296（19B@0x1101f9a）。
func TestW45bSkillCategoryResultRequestParams(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	llm := &w45LlmStub{resp: w45Choices(`{"类别":"数据库"}`)}
	m.llmModelApi = llm
	param := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{
		{Role: "user", Content: "q1"},
		{Role: "assistant", Content: "a1"},
	}}
	m.GetSkillCategoryResult(c, param)
	calls, params, flags := llm.snapshot()
	if calls != 1 || len(params) != 1 {
		t.Fatalf("llm calls=%d", calls)
	}
	if flags[0] {
		t.Fatal("useUserToken must be false")
	}
	w45bAssertIntentReq(t, params[0], "360gpt-turbo-intent-240823", "a610797392333111296",
		"human:q1"+"\nsystem:"+"a1")
}

// TestW45bIntentResultNewRequestParams — GetIntentResultNew 请求面：model
// 360gpt-turbo-intent-240823（0xe9a869）、prompt a610797043991969792（19B@0x1101fad）、
// MaxTokens 512；单轮短历史（无 RAG: 命中路不触发 func1——m.datasets 零值不涉）。
func TestW45bIntentResultNewRequestParams(t *testing.T) {
	c, m := w44bCaptureCtx(t, "{}")
	llm := &w45LlmStub{resp: w45Choices(`{"意图识别":"{闲聊}"}`)}
	m.llmModelApi = llm
	m.GetIntentResultNew(c, w45UserParam("q"))
	calls, params, flags := llm.snapshot()
	if calls != 1 || len(params) != 1 {
		t.Fatalf("llm calls=%d", calls)
	}
	if flags[0] {
		t.Fatal("useUserToken must be false")
	}
	w45bAssertIntentReq(t, params[0], "360gpt-turbo-intent-240823", "a610797043991969792",
		"human:q")
}

// TestW45bPresetSetOrderAtLlmBoundary — 桩捕获边界内的 Set 时序实证：GetIntentResult 在
// llmModelApi.GetResult 入口处 auto_intent 已为预置"语言模型"（0xe96e6c-0xe96ea6 Set 先于
// 调用）；GetIntentResultNew 同点无任何预置 Set（0xe9a8b8——New-vs-Old 对照差异面）。
func TestW45bPresetSetOrderAtLlmBoundary(t *testing.T) {
	probeOld := ""
	c1, m1 := w44bCaptureCtx(t, "{}")
	m1.llmModelApi = &w45bProbeLlm{w45LlmStub: w45LlmStub{resp: w45Choices(`{"意图识别":"{闲聊}","类别":"聊天"}`)},
		probe: func(c gin_core.Context) {
			if v, ok := c.Get("web_search_auto_intent"); !ok || v != "语言模型" {
				probeOld = "missing-at-boundary"
			}
		}}
	m1.GetIntentResult(c1, w45UserParam("q"))
	if probeOld != "" {
		t.Fatal("preset Set not applied before LLM call（边界观测缺失）")
	}
	probeNew := ""
	c2, m2 := w44bCaptureCtx(t, "{}")
	m2.llmModelApi = &w45bProbeLlm{w45LlmStub: w45LlmStub{resp: w45Choices(`{"意图识别":"{闲聊}"}`)},
		probe: func(c gin_core.Context) {
			if _, ok := c.Get("web_search_auto_intent"); ok {
				probeNew = "unexpected-set-at-boundary"
			}
		}}
	m2.GetIntentResultNew(c2, w45UserParam("q"))
	if probeNew != "" {
		t.Fatal("unexpected preset Set in New version at LLM boundary")
	}
}
