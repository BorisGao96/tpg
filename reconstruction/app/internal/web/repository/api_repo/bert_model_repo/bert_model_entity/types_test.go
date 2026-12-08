// P07-B37 第四波交付轮测试面（types.go 4 类型字段表，同包白盒）。
// 断言基准：本批实施轮 debug/dwarf 对 original/app DIE 树独立提取（尺寸/偏移）+
// goresym runtime 类型描述符（JSON tag 集），出处见 types.go 头注与各类型注释。
// unsafe.Sizeof/Offsetof 对齐 DWARF 表；JSON 往返锁定 goresym tag 集合。
// 零依赖 stdlib，仓库树内可直接运行。
//
// §12 注记：本文件不含凭据/内网地址。
package bert_model_entity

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

// TestTypeSizes — 全集尺寸（DWARF/goresym 双证值：32/72/48/16）。
func TestTypeSizes(t *testing.T) {
	sizeof[EmbeddingsBertParam](t, 32, "EmbeddingsBertParam")
	sizeof[OpenaiEmbeddingsResponse](t, 72, "OpenaiEmbeddingsResponse")
	sizeof[OpenaiEmbeddingsData](t, 48, "OpenaiEmbeddingsData")
	sizeof[OpenaiEmbeddingsUsage](t, 16, "OpenaiEmbeddingsUsage")
}

// TestDWARFVerifiedOffsets — DWARF DIE 直读偏移逐项锁定（本批实施轮独立提取）。
func TestDWARFVerifiedOffsets(t *testing.T) {
	// EmbeddingsBertParam（goresym VA 0xff5900）。
	offsetof[EmbeddingsBertParam](t, unsafe.Offsetof(EmbeddingsBertParam{}.Model), 0, "EmbeddingsBertParam.Model")
	offsetof[EmbeddingsBertParam](t, unsafe.Offsetof(EmbeddingsBertParam{}.Input), 16, "EmbeddingsBertParam.Input")
	// OpenaiEmbeddingsResponse（goresym VA 0x1046a60）。
	offsetof[OpenaiEmbeddingsResponse](t, unsafe.Offsetof(OpenaiEmbeddingsResponse{}.Data), 0, "OpenaiEmbeddingsResponse.Data")
	offsetof[OpenaiEmbeddingsResponse](t, unsafe.Offsetof(OpenaiEmbeddingsResponse{}.Model), 24, "OpenaiEmbeddingsResponse.Model")
	offsetof[OpenaiEmbeddingsResponse](t, unsafe.Offsetof(OpenaiEmbeddingsResponse{}.Object), 40, "OpenaiEmbeddingsResponse.Object")
	offsetof[OpenaiEmbeddingsResponse](t, unsafe.Offsetof(OpenaiEmbeddingsResponse{}.Usage), 56, "OpenaiEmbeddingsResponse.Usage")
	// OpenaiEmbeddingsData（goresym VA 0x1018be0）。
	offsetof[OpenaiEmbeddingsData](t, unsafe.Offsetof(OpenaiEmbeddingsData{}.Embedding), 0, "OpenaiEmbeddingsData.Embedding")
	offsetof[OpenaiEmbeddingsData](t, unsafe.Offsetof(OpenaiEmbeddingsData{}.Index), 24, "OpenaiEmbeddingsData.Index")
	offsetof[OpenaiEmbeddingsData](t, unsafe.Offsetof(OpenaiEmbeddingsData{}.Object), 32, "OpenaiEmbeddingsData.Object")
	// OpenaiEmbeddingsUsage（goresym VA 0xff59a0）。
	offsetof[OpenaiEmbeddingsUsage](t, unsafe.Offsetof(OpenaiEmbeddingsUsage{}.PromptTokens), 0, "OpenaiEmbeddingsUsage.PromptTokens")
	offsetof[OpenaiEmbeddingsUsage](t, unsafe.Offsetof(OpenaiEmbeddingsUsage{}.TotalTokens), 8, "OpenaiEmbeddingsUsage.TotalTokens")
}

// TestEmbeddingsRoundTrip — JSON tag 集合锁定（goresym runtime 描述符直证：全小写 snake），
// 请求 Marshal（GetEmbeddingResult @0xdafb6 形态）与响应 Unmarshal（@0xd3b8d7 形态）双向。
func TestEmbeddingsRoundTrip(t *testing.T) {
	// 请求体：Marshal(EmbeddingsBertParam) tag 面钉扎。
	param := EmbeddingsBertParam{Model: "bert-base", Input: []string{"hello", "world"}}
	b, err := json.Marshal(param)
	if err != nil {
		t.Fatalf("marshal: %v", err)
	}
	if string(b) != `{"model":"bert-base","input":["hello","world"]}` {
		t.Fatalf("param json = %s, want model/input tag 形态", b)
	}
	// 响应体：Unmarshal 到 OpenaiEmbeddingsResponse tag 面钉扎（data/model/object/usage/
	// embedding/index/prompt_tokens/total_tokens）。
	in := `{"data":[{"embedding":[0.5,0.25],"index":3,"object":"embedding"}],"model":"bert-base","object":"list","usage":{"prompt_tokens":2,"total_tokens":2}}`
	var out OpenaiEmbeddingsResponse
	if err := json.Unmarshal([]byte(in), &out); err != nil {
		t.Fatalf("unmarshal: %v", err)
	}
	if out.Model != "bert-base" || out.Object != "list" {
		t.Fatalf("model/object = %q/%q, want bert-base/list", out.Model, out.Object)
	}
	if len(out.Data) != 1 {
		t.Fatalf("Data len = %d, want 1", len(out.Data))
	}
	d := out.Data[0]
	if d.Index != 3 || d.Object != "embedding" || len(d.Embedding) != 2 || d.Embedding[0] != 0.5 || d.Embedding[1] != 0.25 {
		t.Fatalf("Data[0] = %+v, want embedding/index/object 直读", d)
	}
	if out.Usage.PromptTokens != 2 || out.Usage.TotalTokens != 2 {
		t.Fatalf("Usage = %+v, want 2/2（prompt_tokens/total_tokens tag）", out.Usage)
	}
}
