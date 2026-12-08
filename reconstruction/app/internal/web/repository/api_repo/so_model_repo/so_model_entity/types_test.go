// P07-B39 交付轮测试面（types.go 3 类型字段表，同包白盒）。
// 断言基准：本批实施轮 ELF rtype 直读（runtime.structType 布局解析，so_model_entity 在
// DWARF 无 CU——goresym 描述符为权威）+ goresym Types Reconstructed（JSON tag 集），出处见
// types.go 头注与各类型注释。unsafe.Sizeof/Offsetof 对齐 ELF rtype 表；JSON 往返锁定
// goresym tag 集合。
// 零依赖 stdlib，仓库树内可直接运行。
//
// §12 注记：本文件不含凭据/内网地址。
package so_model_entity

import (
	"encoding/json"
	"testing"
	"unsafe"

	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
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

// TestTypeSizes — 全集尺寸（ELF rtype 直读值：152/176/96）。
func TestTypeSizes(t *testing.T) {
	sizeof[SoModelParams](t, 152, "SoModelParams")
	sizeof[SoModel10BParams](t, 176, "SoModel10BParams")
	sizeof[SoModelNotStreamResponse](t, 96, "SoModelNotStreamResponse")
}

// TestELFVerifiedOffsets — ELF rtype 直读偏移逐项锁定（本批实施轮独立提取；
// SoModelNotStreamResponse 偏移另有 FUNC-0xd51d00 asm 取用坐标互证：+0x30/+0x38/+0x58/+0x00）。
func TestELFVerifiedOffsets(t *testing.T) {
	// SoModelParams（goresym VA 0x1099520，152B/11 字段）。
	offsetof[SoModelParams](t, unsafe.Offsetof(SoModelParams{}.Message), 0x00, "SoModelParams.Message")
	offsetof[SoModelParams](t, unsafe.Offsetof(SoModelParams{}.MaxTokens), 0x18, "SoModelParams.MaxTokens")
	offsetof[SoModelParams](t, unsafe.Offsetof(SoModelParams{}.Temperature), 0x20, "SoModelParams.Temperature")
	offsetof[SoModelParams](t, unsafe.Offsetof(SoModelParams{}.TopP), 0x28, "SoModelParams.TopP")
	offsetof[SoModelParams](t, unsafe.Offsetof(SoModelParams{}.TopK), 0x30, "SoModelParams.TopK")
	offsetof[SoModelParams](t, unsafe.Offsetof(SoModelParams{}.RepetitionPenalty), 0x38, "SoModelParams.RepetitionPenalty")
	offsetof[SoModelParams](t, unsafe.Offsetof(SoModelParams{}.NumBeams), 0x40, "SoModelParams.NumBeams")
	offsetof[SoModelParams](t, unsafe.Offsetof(SoModelParams{}.Functions), 0x48, "SoModelParams.Functions")
	offsetof[SoModelParams](t, unsafe.Offsetof(SoModelParams{}.FunctionCall), 0x60, "SoModelParams.FunctionCall")
	offsetof[SoModelParams](t, unsafe.Offsetof(SoModelParams{}.Tools), 0x70, "SoModelParams.Tools")
	offsetof[SoModelParams](t, unsafe.Offsetof(SoModelParams{}.ToolChoice), 0x88, "SoModelParams.ToolChoice")
	// SoModel10BParams（goresym VA 0x10adec0，176B/16 字段）。
	offsetof[SoModel10BParams](t, unsafe.Offsetof(SoModel10BParams{}.Message), 0x00, "SoModel10BParams.Message")
	offsetof[SoModel10BParams](t, unsafe.Offsetof(SoModel10BParams{}.N), 0x18, "SoModel10BParams.N")
	offsetof[SoModel10BParams](t, unsafe.Offsetof(SoModel10BParams{}.BestOf), 0x20, "SoModel10BParams.BestOf")
	offsetof[SoModel10BParams](t, unsafe.Offsetof(SoModel10BParams{}.UseBeamSearch), 0x28, "SoModel10BParams.UseBeamSearch")
	offsetof[SoModel10BParams](t, unsafe.Offsetof(SoModel10BParams{}.Temperature), 0x30, "SoModel10BParams.Temperature")
	offsetof[SoModel10BParams](t, unsafe.Offsetof(SoModel10BParams{}.TopP), 0x38, "SoModel10BParams.TopP")
	offsetof[SoModel10BParams](t, unsafe.Offsetof(SoModel10BParams{}.TopK), 0x40, "SoModel10BParams.TopK")
	offsetof[SoModel10BParams](t, unsafe.Offsetof(SoModel10BParams{}.MaxTokens), 0x48, "SoModel10BParams.MaxTokens")
	offsetof[SoModel10BParams](t, unsafe.Offsetof(SoModel10BParams{}.Stream), 0x50, "SoModel10BParams.Stream")
	offsetof[SoModel10BParams](t, unsafe.Offsetof(SoModel10BParams{}.Stop), 0x58, "SoModel10BParams.Stop")
	offsetof[SoModel10BParams](t, unsafe.Offsetof(SoModel10BParams{}.PresencePenalty), 0x68, "SoModel10BParams.PresencePenalty")
	offsetof[SoModel10BParams](t, unsafe.Offsetof(SoModel10BParams{}.FrequencyPenalty), 0x70, "SoModel10BParams.FrequencyPenalty")
	offsetof[SoModel10BParams](t, unsafe.Offsetof(SoModel10BParams{}.Tools), 0x78, "SoModel10BParams.Tools")
	offsetof[SoModel10BParams](t, unsafe.Offsetof(SoModel10BParams{}.ToolChoice), 0x90, "SoModel10BParams.ToolChoice")
	offsetof[SoModel10BParams](t, unsafe.Offsetof(SoModel10BParams{}.RepetitionPenalty), 0xa0, "SoModel10BParams.RepetitionPenalty")
	offsetof[SoModel10BParams](t, unsafe.Offsetof(SoModel10BParams{}.PrefixCacheLength), 0xa8, "SoModel10BParams.PrefixCacheLength")
	// SoModelNotStreamResponse（goresym VA 0x106a120，96B/6 字段）。
	offsetof[SoModelNotStreamResponse](t, unsafe.Offsetof(SoModelNotStreamResponse{}.Output), 0x00, "SoModelNotStreamResponse.Output")
	offsetof[SoModelNotStreamResponse](t, unsafe.Offsetof(SoModelNotStreamResponse{}.Text), 0x18, "SoModelNotStreamResponse.Text")
	offsetof[SoModelNotStreamResponse](t, unsafe.Offsetof(SoModelNotStreamResponse{}.InputTokenNum), 0x30, "SoModelNotStreamResponse.InputTokenNum")
	offsetof[SoModelNotStreamResponse](t, unsafe.Offsetof(SoModelNotStreamResponse{}.OutputTokenNum), 0x38, "SoModelNotStreamResponse.OutputTokenNum")
	offsetof[SoModelNotStreamResponse](t, unsafe.Offsetof(SoModelNotStreamResponse{}.Choices), 0x40, "SoModelNotStreamResponse.Choices")
	offsetof[SoModelNotStreamResponse](t, unsafe.Offsetof(SoModelNotStreamResponse{}.RealPrefixCacheLength), 0x58, "SoModelNotStreamResponse.RealPrefixCacheLength")
}

// TestSoModelParamsRoundTrip — SoModelParams JSON tag 集合锁定（goresym runtime 描述符直证：
// message omitempty / 其余全非 omitempty；ToolChoice omitempty）。
func TestSoModelParamsRoundTrip(t *testing.T) {
	in := SoModelParams{
		Message:           []openai_model_entity.Message{{Role: "user", Content: "hi"}},
		MaxTokens:         128,
		Temperature:       0.7,
		TopP:              0.9,
		TopK:              4,
		RepetitionPenalty: 1.05,
		NumBeams:          1,
	}
	b, err := json.Marshal(in)
	if err != nil {
		t.Fatalf("marshal: %v", err)
	}
	// omitempty 面：空 Functions/FunctionCall/Tools/ToolChoice 不出现；非空键全量出现。
	want := `{"message":[{"role":"user","content":"hi"}],"max_tokens":128,"temperature":0.7,"top_p":0.9,"top_k":4,"repetition_penalty":1.05,"num_beams":1}`
	if string(b) != want {
		t.Fatalf("SoModelParams json = %s, want %s", b, want)
	}
	var out SoModelParams
	if err := json.Unmarshal(b, &out); err != nil {
		t.Fatalf("unmarshal: %v", err)
	}
	if out.MaxTokens != 128 || out.NumBeams != 1 {
		t.Fatalf("roundtrip = %+v", out)
	}
}

// TestSoModel10BParamsRoundTrip — SoModel10BParams JSON tag 集合锁定（Stop 无 omitempty——
// nil interface{} 仍编码为 "stop":null，goresym tag 直证面；PresencePenalty/FrequencyPenalty/
// PrefixCacheLength 恒出现）。
func TestSoModel10BParamsRoundTrip(t *testing.T) {
	in := SoModel10BParams{
		Message:           []openai_model_entity.Message{{Role: "assistant", Content: "ok"}},
		N:                 2,
		BestOf:            1,
		UseBeamSearch:     true,
		Temperature:       0.5,
		Stream:            true,
		PresencePenalty:   0.1,
		FrequencyPenalty:  0.2,
		RepetitionPenalty: 1.1,
		PrefixCacheLength: 7,
	}
	b, err := json.Marshal(in)
	if err != nil {
		t.Fatalf("marshal: %v", err)
	}
	want := `{"message":[{"role":"assistant","content":"ok"}],"n":2,"best_of":1,"use_beam_search":true,"temperature":0.5,"top_p":0,"top_k":0,"max_tokens":0,"stream":true,"stop":null,"presence_penalty":0.1,"frequency_penalty":0.2,"repetition_penalty":1.1,"prefix_cache_length":7}`
	if string(b) != want {
		t.Fatalf("SoModel10BParams json = %s, want %s", b, want)
	}
	var out SoModel10BParams
	if err := json.Unmarshal(b, &out); err != nil {
		t.Fatalf("unmarshal: %v", err)
	}
	if !out.UseBeamSearch || !out.Stream || out.PrefixCacheLength != 7 {
		t.Fatalf("roundtrip = %+v", out)
	}
}

// TestSoModelNotStreamResponseRoundTrip — SoModelNotStreamResponse tag 集合锁定 +
// FUNC-0xd51d00 消费面（Output 钳制/Usage 五值源字段）形态钉扎。
func TestSoModelNotStreamResponseRoundTrip(t *testing.T) {
	in := `{"output":["hello","world"],"text":["t"],"input_token_num":5,"output_token_num":7,"real_prefix_cache_length":3}`
	var out SoModelNotStreamResponse
	if err := json.Unmarshal([]byte(in), &out); err != nil {
		t.Fatalf("unmarshal: %v", err)
	}
	if len(out.Output) != 2 || out.Output[0] != "hello" {
		t.Fatalf("Output = %+v, want [hello world]（+0x00 切片头，0xd52c06 直证）", out.Output)
	}
	if out.Text[0] != "t" {
		t.Fatalf("Text = %+v", out.Text)
	}
	if out.InputTokenNum != 5 || out.OutputTokenNum != 7 {
		t.Fatalf("token 对 = %d/%d, want 5/7（+0x30/+0x38，0xd52b6c 区直证）", out.InputTokenNum, out.OutputTokenNum)
	}
	if out.RealPrefixCacheLength != 3 {
		t.Fatalf("RealPrefixCacheLength = %d, want 3（+0x58，0xd52b20 直证）", out.RealPrefixCacheLength)
	}
	// 钳制语义（0xd52b1a-0xd52b26）：In < Real → Real=In。
	if out.InputTokenNum < out.RealPrefixCacheLength {
		out.RealPrefixCacheLength = out.InputTokenNum
	}
	if out.RealPrefixCacheLength != 3 {
		t.Fatalf("钳制后 RealPrefixCacheLength = %d, want 3（5>3 不钳）", out.RealPrefixCacheLength)
	}
	// agent 表分支消费面：Choices 元素类型=OpenaiNotStreamResponseChoices（144B 同 elem）。
	out.Choices = []openai_model_entity.OpenaiNotStreamResponseChoices{
		{Message: openai_model_entity.OpenaiMessage{Role: "a", Content: "x"}, FinishReason: "stop"},
	}
	b, err := json.Marshal(out)
	if err != nil {
		t.Fatalf("marshal: %v", err)
	}
	if !contains(string(b), `"choices":[{"message"`) {
		t.Fatalf("choices tag 面缺失: %s", b)
	}
}

func contains(s, sub string) bool {
	for i := 0; i+len(sub) <= len(s); i++ {
		if s[i:i+len(sub)] == sub {
			return true
		}
	}
	return false
}
