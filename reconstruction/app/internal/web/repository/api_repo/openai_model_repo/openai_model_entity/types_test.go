// P07-B36 交付轮测试面（types.go 19 类型字段表，同包白盒）。
// 断言基准：P06 报告 DWARF DIE 偏移/尺寸表（FUNC-0xd36e80/FUNC-0xd340c0/FUNC-0xd361e0/
// FUNC-0xd376c0 四报告，出处见 types.go 头注与各类型注释）+ goresym runtime 类型描述符。
// unsafe.Sizeof/Offsetof 对齐 DWARF 表（json.RawMessage=24B 勘误口径同步锁定，防回退为
// interface{} 错读）；JSON 往返锁定 goresym tag 集合。零依赖 stdlib，仓库树内可直接运行。
//
// §12 注记：本文件不含凭据/内网地址。
package openai_model_entity

import (
	"encoding/json"
	"testing"
	"unsafe"
)

func sizeof[T any](t *testing.T, want uintptr, name string) {
	t.Helper()
	if got := unsafe.Sizeof(*new(T)); got != want {
		t.Fatalf("%s: sizeof=%d want %d", name, got, want)
	}
}

func offsetof[T any](t *testing.T, off uintptr, want uintptr, name string) {
	t.Helper()
	if off != want {
		t.Fatalf("%s: offsetof=%d want %d", name, off, want)
	}
}

// TestTypeSizes — 全集尺寸（DWARF/asm 双证值：264/168/144/160/96/32/112/40/48/56/24/136/8/120）。
func TestTypeSizes(t *testing.T) {
	sizeof[OpenaiModelParams](t, 264, "OpenaiModelParams")
	sizeof[OpenaiNotStreamResponse](t, 168, "OpenaiNotStreamResponse")
	sizeof[OpenaiNotStreamResponseChoices](t, 144, "OpenaiNotStreamResponseChoices")
	sizeof[OpenaiResponse](t, 160, "OpenaiResponse")
	sizeof[OpenaiMessage](t, 96, "OpenaiMessage")
	sizeof[OpenaiNotStreamError](t, 32, "OpenaiNotStreamError")
	sizeof[OpenaiNotStreamErrorResponse](t, 32, "OpenaiNotStreamErrorResponse")
	sizeof[OpenaiNotStreamResponseUsage](t, 40, "OpenaiNotStreamResponseUsage")
	sizeof[OpenaiResponseChoices](t, 120, "OpenaiResponseChoices")
	sizeof[ApiKeyBaseUrl](t, 112, "ApiKeyBaseUrl")
	sizeof[Message](t, 112, "Message")
	sizeof[FunctionStruct](t, 56, "FunctionStruct")
	sizeof[ToolStruct](t, 48, "ToolStruct")
	sizeof[WebSearchStruct](t, 48, "WebSearchStruct")
	sizeof[WebSearchSettingStruct](t, 8, "WebSearchSettingStruct")
	sizeof[RetrievalStruct](t, 136, "RetrievalStruct")
	sizeof[RetrievalSettingStruct](t, 40, "RetrievalSettingStruct")
	sizeof[BrowserStruct](t, 24, "BrowserStruct")
	sizeof[BrowserOpenUrlStruct](t, 24, "BrowserOpenUrlStruct")
}

// TestDWARFVerifiedOffsets — DWARF 报告表逐偏移锁定。
func TestDWARFVerifiedOffsets(t *testing.T) {
	// ApiKeyBaseUrl（FUNC-0xd36e80 八字段表）。
	offsetof[ApiKeyBaseUrl](t, unsafe.Offsetof(ApiKeyBaseUrl{}.Channel), 0, "ApiKeyBaseUrl.Channel")
	offsetof[ApiKeyBaseUrl](t, unsafe.Offsetof(ApiKeyBaseUrl{}.ApiBase), 16, "ApiKeyBaseUrl.ApiBase")
	offsetof[ApiKeyBaseUrl](t, unsafe.Offsetof(ApiKeyBaseUrl{}.ApiKey), 32, "ApiKeyBaseUrl.ApiKey")
	offsetof[ApiKeyBaseUrl](t, unsafe.Offsetof(ApiKeyBaseUrl{}.Quota), 56, "ApiKeyBaseUrl.Quota")
	offsetof[ApiKeyBaseUrl](t, unsafe.Offsetof(ApiKeyBaseUrl{}.ContentFilter), 64, "ApiKeyBaseUrl.ContentFilter")
	offsetof[ApiKeyBaseUrl](t, unsafe.Offsetof(ApiKeyBaseUrl{}.Tpm), 80, "ApiKeyBaseUrl.Tpm")
	offsetof[ApiKeyBaseUrl](t, unsafe.Offsetof(ApiKeyBaseUrl{}.Rpm), 88, "ApiKeyBaseUrl.Rpm")
	offsetof[ApiKeyBaseUrl](t, unsafe.Offsetof(ApiKeyBaseUrl{}.OrganizationId), 96, "ApiKeyBaseUrl.OrganizationId")

	// OpenaiModelParams（FUNC-0xd376c0 21 字段表；22 为 P3 勘误前笔误）。
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.Model), 0, "OpenaiModelParams.Model")
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.Messages), 16, "OpenaiModelParams.Messages")
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.Functions), 40, "OpenaiModelParams.Functions")
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.FunctionCall), 64, "OpenaiModelParams.FunctionCall")
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.Tools), 80, "OpenaiModelParams.Tools")
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.ToolChoice), 104, "OpenaiModelParams.ToolChoice")
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.MaxTokens), 120, "OpenaiModelParams.MaxTokens")
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.Temperature), 128, "OpenaiModelParams.Temperature")
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.TopP), 136, "OpenaiModelParams.TopP")
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.TopK), 144, "OpenaiModelParams.TopK")
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.FrequencyPenalty), 152, "OpenaiModelParams.FrequencyPenalty")
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.PresencePenalty), 160, "OpenaiModelParams.PresencePenalty")
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.Stream), 168, "OpenaiModelParams.Stream")
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.Stop), 176, "OpenaiModelParams.Stop")
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.N), 192, "OpenaiModelParams.N")
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.Logprobs), 200, "OpenaiModelParams.Logprobs")
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.TopLogprobs), 208, "OpenaiModelParams.TopLogprobs")
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.Seed), 216, "OpenaiModelParams.Seed")
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.ExtraBody), 224, "OpenaiModelParams.ExtraBody")
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.ChatTemplateKwargs), 232, "OpenaiModelParams.ChatTemplateKwargs")
	offsetof[OpenaiModelParams](t, unsafe.Offsetof(OpenaiModelParams{}.User), 248, "OpenaiModelParams.User")

	// OpenaiNotStreamResponse（FUNC-0xd376c0 布局表；Usage 值结构 40B @80）。
	offsetof[OpenaiNotStreamResponse](t, unsafe.Offsetof(OpenaiNotStreamResponse{}.Choices), 0, "OpenaiNotStreamResponse.Choices")
	offsetof[OpenaiNotStreamResponse](t, unsafe.Offsetof(OpenaiNotStreamResponse{}.Created), 24, "OpenaiNotStreamResponse.Created")
	offsetof[OpenaiNotStreamResponse](t, unsafe.Offsetof(OpenaiNotStreamResponse{}.Id), 32, "OpenaiNotStreamResponse.Id")
	offsetof[OpenaiNotStreamResponse](t, unsafe.Offsetof(OpenaiNotStreamResponse{}.Model), 48, "OpenaiNotStreamResponse.Model")
	offsetof[OpenaiNotStreamResponse](t, unsafe.Offsetof(OpenaiNotStreamResponse{}.Object), 64, "OpenaiNotStreamResponse.Object")
	offsetof[OpenaiNotStreamResponse](t, unsafe.Offsetof(OpenaiNotStreamResponse{}.Usage), 80, "OpenaiNotStreamResponse.Usage")
	offsetof[OpenaiNotStreamResponse](t, unsafe.Offsetof(OpenaiNotStreamResponse{}.Messages), 120, "OpenaiNotStreamResponse.Messages")
	offsetof[OpenaiNotStreamResponse](t, unsafe.Offsetof(OpenaiNotStreamResponse{}.Context), 144, "OpenaiNotStreamResponse.Context")

	// OpenaiMessage（DIE 0x1756f0；FunctionCall/ToolCalls 24B RawMessage 勘误口径）。
	offsetof[OpenaiMessage](t, unsafe.Offsetof(OpenaiMessage{}.Role), 0, "OpenaiMessage.Role")
	offsetof[OpenaiMessage](t, unsafe.Offsetof(OpenaiMessage{}.Content), 16, "OpenaiMessage.Content")
	offsetof[OpenaiMessage](t, unsafe.Offsetof(OpenaiMessage{}.ReasoningContent), 32, "OpenaiMessage.ReasoningContent")
	offsetof[OpenaiMessage](t, unsafe.Offsetof(OpenaiMessage{}.FunctionCall), 48, "OpenaiMessage.FunctionCall")
	offsetof[OpenaiMessage](t, unsafe.Offsetof(OpenaiMessage{}.ToolCalls), 72, "OpenaiMessage.ToolCalls")

	// OpenaiNotStreamResponseChoices（DIE 0x1766dd；asm elem 144B/duffcopy 交叉）。
	offsetof[OpenaiNotStreamResponseChoices](t, unsafe.Offsetof(OpenaiNotStreamResponseChoices{}.Message), 0, "OpenaiNotStreamResponseChoices.Message")
	offsetof[OpenaiNotStreamResponseChoices](t, unsafe.Offsetof(OpenaiNotStreamResponseChoices{}.FinishReason), 96, "OpenaiNotStreamResponseChoices.FinishReason")
	offsetof[OpenaiNotStreamResponseChoices](t, unsafe.Offsetof(OpenaiNotStreamResponseChoices{}.Index), 112, "OpenaiNotStreamResponseChoices.Index")
	offsetof[OpenaiNotStreamResponseChoices](t, unsafe.Offsetof(OpenaiNotStreamResponseChoices{}.Logprobs), 120, "OpenaiNotStreamResponseChoices.Logprobs")

	// OpenaiNotStreamResponseUsage（asm +0x50/+0x58/+0x60 = Usage@80+0/8/16）。
	offsetof[OpenaiNotStreamResponseUsage](t, unsafe.Offsetof(OpenaiNotStreamResponseUsage{}.CompletionTokens), 0, "Usage.CompletionTokens")
	offsetof[OpenaiNotStreamResponseUsage](t, unsafe.Offsetof(OpenaiNotStreamResponseUsage{}.PromptTokens), 8, "Usage.PromptTokens")
	offsetof[OpenaiNotStreamResponseUsage](t, unsafe.Offsetof(OpenaiNotStreamResponseUsage{}.TotalTokens), 16, "Usage.TotalTokens")
	offsetof[OpenaiNotStreamResponseUsage](t, unsafe.Offsetof(OpenaiNotStreamResponseUsage{}.PromptCacheHitTokens), 24, "Usage.PromptCacheHitTokens")
	offsetof[OpenaiNotStreamResponseUsage](t, unsafe.Offsetof(OpenaiNotStreamResponseUsage{}.PromptCacheMissTokens), 32, "Usage.PromptCacheMissTokens")

	// OpenaiResponse（FUNC-0xd361e0：Usage 指针 @+0x50 判空分支；Choices[0].FinishReason +0x60/+0x68）。
	offsetof[OpenaiResponse](t, unsafe.Offsetof(OpenaiResponse{}.Choices), 0, "OpenaiResponse.Choices")
	offsetof[OpenaiResponse](t, unsafe.Offsetof(OpenaiResponse{}.Usage), 80, "OpenaiResponse.Usage")

	// OpenaiNotStreamError（asm [err+8]/[err+0x18] len 判定）。
	offsetof[OpenaiNotStreamError](t, unsafe.Offsetof(OpenaiNotStreamError{}.Code), 0, "OpenaiNotStreamError.Code")
	offsetof[OpenaiNotStreamError](t, unsafe.Offsetof(OpenaiNotStreamError{}.Message), 16, "OpenaiNotStreamError.Message")
	offsetof[OpenaiNotStreamErrorResponse](t, unsafe.Offsetof(OpenaiNotStreamErrorResponse{}.Error), 0, "OpenaiNotStreamErrorResponse.Error")
}

// TestJSONRoundtripTags — goresym tag 集合的 JSON 行为锁定（键名映射 + 关键分派字段）。
func TestJSONRoundtripTags(t *testing.T) {
	const notStream = `{"choices":[{"message":{"role":"assistant","content":"hi"},"finish_reason":"content_filter","index":0,"logprobs":null}],"created":1700000000,"id":"x1","model":"m1","object":"chat.completion","usage":{"completion_tokens":3,"prompt_tokens":7,"total_tokens":10,"prompt_cache_hit_tokens":1,"prompt_cache_miss_tokens":6},"messages":[1,2],"context":{"k":"v"}}`
	var resp OpenaiNotStreamResponse
	if err := json.Unmarshal([]byte(notStream), &resp); err != nil {
		t.Fatalf("OpenaiNotStreamResponse unmarshal: %v", err)
	}
	if len(resp.Choices) != 1 {
		t.Fatalf("choices len=%d want 1", len(resp.Choices))
	}
	ch := resp.Choices[0]
	if ch.Message.Role != "assistant" || ch.Message.Content != "hi" || ch.FinishReason != "content_filter" || ch.Index != 0 {
		t.Fatalf("choices[0] fields misdeserialized: %+v", ch)
	}
	if len(ch.Logprobs) != 4 || string(ch.Logprobs) != "null" {
		t.Fatalf("logprobs raw=%s", ch.Logprobs)
	}
	if resp.Created != 1700000000 || resp.Id != "x1" || resp.Model != "m1" || resp.Object != "chat.completion" {
		t.Fatalf("top-level fields misdeserialized: %+v", resp)
	}
	if resp.Usage.CompletionTokens != 3 || resp.Usage.PromptTokens != 7 || resp.Usage.TotalTokens != 10 ||
		resp.Usage.PromptCacheHitTokens != 1 || resp.Usage.PromptCacheMissTokens != 6 {
		t.Fatalf("usage misdeserialized: %+v", resp.Usage)
	}
	if string(resp.Messages) != "[1,2]" {
		t.Fatalf("messages raw=%s", resp.Messages)
	}
	var ctxRaw map[string]string
	if err := json.Unmarshal(resp.Context, &ctxRaw); err != nil || ctxRaw["k"] != "v" {
		t.Fatalf("context raw=%s err=%v", resp.Context, err)
	}

	const errBody = `{"error":{"code":"429","message":"gpu busy"}}`
	var er OpenaiNotStreamErrorResponse
	if err := json.Unmarshal([]byte(errBody), &er); err != nil {
		t.Fatalf("OpenaiNotStreamErrorResponse unmarshal: %v", err)
	}
	if er.Error.Code != "429" || er.Error.Message != "gpu busy" {
		t.Fatalf("error fields misdeserialized: %+v", er.Error)
	}

	p := OpenaiModelParams{
		Model:    "gpt-x",
		Messages: []Message{{Role: "user", Content: "q"}},
		Stream:   true,
		TopP:     0.5,
	}
	b, err := json.Marshal(p)
	if err != nil {
		t.Fatalf("OpenaiModelParams marshal: %v", err)
	}
	var back OpenaiModelParams
	if err := json.Unmarshal(b, &back); err != nil {
		t.Fatalf("OpenaiModelParams roundtrip: %v", err)
	}
	if back.Model != "gpt-x" || len(back.Messages) != 1 || back.Messages[0].Role != "user" ||
		back.Stream != true || back.TopP != 0.5 {
		t.Fatalf("OpenaiModelParams roundtrip mismatch: %+v", back)
	}
	// tag 面锁定：messages/stream 无 omitempty（goresym 直证），零值产出 null/false；
	// 其余可选面 omitempty 不泄漏零值。
	p2 := OpenaiModelParams{Model: "m", Stream: false}
	b2, _ := json.Marshal(p2)
	if string(b2) != `{"model":"m","messages":null,"stream":false}` {
		t.Fatalf("marshal tag face mismatch: %s", b2)
	}
	for _, k := range []string{`"top_p"`, `"max_tokens"`, `"functions"`, `"tools"`, `"user"`} {
		if containsBytes(b2, k) {
			t.Fatalf("omitempty field %s leaked into marshal: %s", k, b2)
		}
	}
	if !containsBytes(b2, `"model":"m"`) {
		t.Fatalf("model key missing: %s", b2)
	}
}

func containsBytes(b []byte, s string) bool {
	return len(s) > 0 && len(b) >= len(s) && indexOf(b, s) >= 0
}

func indexOf(b []byte, s string) int {
	for i := 0; i+len(s) <= len(b); i++ {
		if string(b[i:i+len(s)]) == s {
			return i
		}
	}
	return -1
}

// TestApiKeyBaseUrlConstruct — 构造+字段值断言（oneapi 配置源往返，getFreeEndpoint 消费形态）。
func TestApiKeyBaseUrlConstruct(t *testing.T) {
	in := `[{"channel":"oneapi","api_base":"https://example.invalid","api_key":["k1","k2"],"quota":100,"content_filter":"on","tpm":60,"rpm":5,"organization_id":"org1"}]`
	var out []ApiKeyBaseUrl
	if err := json.Unmarshal([]byte(in), &out); err != nil {
		t.Fatalf("unmarshal: %v", err)
	}
	if len(out) != 1 {
		t.Fatalf("len=%d want 1", len(out))
	}
	got := out[0]
	want := ApiKeyBaseUrl{
		Channel:        "oneapi",
		ApiBase:        "https://example.invalid",
		ApiKey:         []string{"k1", "k2"},
		Quota:          100,
		ContentFilter:  "on",
		Tpm:            60,
		Rpm:            5,
		OrganizationId: "org1",
	}
	if got.Channel != want.Channel || got.ApiBase != want.ApiBase || got.Quota != want.Quota ||
		got.ContentFilter != want.ContentFilter || got.Tpm != want.Tpm || got.Rpm != want.Rpm ||
		got.OrganizationId != want.OrganizationId ||
		len(got.ApiKey) != 2 || got.ApiKey[0] != "k1" || got.ApiKey[1] != "k2" {
		t.Fatalf("roundtrip mismatch:\n got %+v\nwant %+v", got, want)
	}
}
