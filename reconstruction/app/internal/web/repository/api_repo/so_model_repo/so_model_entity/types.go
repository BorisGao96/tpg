// Reconstruction of app/internal/web/repository/api_repo/so_model_repo/so_model_entity
// — MOD-029 实体面（P07-B39 依赖前置批，零函数）：so_model_repo 13 业务函数报告直接触及的
// 请求/响应实体类型（3 类型），零占位全字段重建。so_model_repo 全模块面与 Repo 接口/repo
// 载体包骨架随本批 ../repo_result.go 交付。
//
// 依据与口径（沿 B36 openai_model_entity/B37 bert_model_entity 先例）：
//   - so_model_entity 在 DWARF 无 CU（B37 bert_model_entity 同形先例：按 goresym runtime
//     描述符为权威、ELF rtype 直读复核）。字段表/JSON tag：goresym Types Reconstructed 全量
//     直证（runtime 类型描述符记载，非推断；analysis/disassembly/goresym_app_full.json，
//     类型 VA 见各类型注释）。
//   - 尺寸/偏移独立复核（本批实施轮 ELF rtype 直读工具，非转抄报告）：runtime.structType
//     布局（rtype 48B + pkgPath 8B + fields []structField @+56，structField{name,type,offset}
//     24B）逐字段解析——SoModelParams 152B/11 字段（VA 0x1099520，kind 0x19）、
//     SoModel10BParams 176B/16 字段（VA 0x10adec0）、SoModelNotStreamResponse 96B/6 字段
//     （VA 0x106a120）；偏移/tag/typesize 与 goresym Reconstructed 全表逐项一致（本类型面
//     零勘误，无 B36 轮 RawMessage/float64 类勘误情形）。
//   - asm 取用坐标互证：SoModelNotStreamResponse 消费偏移 FUNC-0xd51d00——InputTokenNum@0x30/
//     OutputTokenNum@0x38（0xd52b6c 区 CMP +0x58/+0x30 对）、RealPrefixCacheLength@0x58
//     （0xd52b20 CMP [RDX+0x58]）、Output@0x00（0xd52c06 MOV R11,[RDX] 切片头）——与 rtype
//     偏移表逐一吻合；OpenaiResponse 消费（FUNC-0xd50ba0 func1：InputTokenNum@0x88/
//     RealPrefixCacheLength@0x98/Usage 指针@0x50）与 openai_model_entity 既有面一致。
//   - 引用的 openai_model_entity 类型（Message/FunctionStruct/ToolStruct/
//     OpenaiNotStreamResponseChoices）为 B36 已交付面
//     （../../openai_model_repo/openai_model_entity/types.go）。
//   - 包内类型全集=3（goresym 穷举：so_model_entity.* 无其他类型），本批交付即全量；
//     包路径 app/internal/web/repository/api_repo/so_model_repo/so_model_entity
//     （goresym 类型名全路径 + ELF rtype 字段名直证双源）。
//   - 文件命名：受控重建命名（B36/B35 types.go 同口径），若 P08/P09 给出原文件名则更名迁移，
//     仅动文件名不改语义。
//   - R-state：R06（类型面；消费方 GetResult/GetResultNotStream/GetModerationResult，
//     见 ../repo_result.go 本批交付）。
//
// §12 注记：本文件不含凭据/内网地址。
package so_model_entity

import (
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
)

// SoModelParams — so 模型（原 5B/13B 段）对话请求参数（goresym VA 0x1099520/152B，ELF rtype
// 11 字段偏移表本批直读复核）。GetResult/GetResultNotStream responsibility 改写面的 so 侧
// 对应物（openai_model_entity.OpenaiModelParams 同族小集形态；本包 13 函数 asm 未触及
// Unmarshal 目标为该类型——函数面 Unmarshal 对象为 OpenaiModelParams/OpenaiResponse，
// 本类型为 chat_service 装配面请求体类型，goresym 字段链直证全集重建）。
type SoModelParams struct {
	Message           []openai_model_entity.Message        `json:"message,omitempty"`       // +0x00
	MaxTokens         int                                  `json:"max_tokens"`              // +0x18
	Temperature       float64                              `json:"temperature"`             // +0x20
	TopP              float64                              `json:"top_p"`                   // +0x28
	TopK              int                                  `json:"top_k"`                   // +0x30
	RepetitionPenalty float64                              `json:"repetition_penalty"`      // +0x38
	NumBeams          int                                  `json:"num_beams"`               // +0x40
	Functions         []openai_model_entity.FunctionStruct `json:"functions,omitempty"`     // +0x48
	FunctionCall      interface{}                          `json:"function_call,omitempty"` // +0x60
	Tools             []openai_model_entity.ToolStruct     `json:"tools,omitempty"`         // +0x70
	ToolChoice        interface{}                          `json:"tool_choice,omitempty"`   // +0x88
}

// SoModel10BParams — so 10B 段模型对话请求参数（goresym VA 0x10adec0/176B，ELF rtype 16 字段
// 偏移表本批直读复核）。与 SoModelParams 的差异面为源码事实：N/BestOf/UseBeamSearch/Stream/
// Stop/PresencePenalty/FrequencyPenalty/PrefixCacheLength 八字段增补、NumBeams/Functions/
// FunctionCall 缺席；Stop/ToolChoice 无 omitempty（goresym tag 逐字直证）。
type SoModel10BParams struct {
	Message           []openai_model_entity.Message    `json:"message,omitempty"`     // +0x00
	N                 int                              `json:"n"`                     // +0x18
	BestOf            int                              `json:"best_of"`               // +0x20
	UseBeamSearch     bool                             `json:"use_beam_search"`       // +0x28
	Temperature       float64                          `json:"temperature"`           // +0x30
	TopP              float64                          `json:"top_p"`                 // +0x38
	TopK              int                              `json:"top_k"`                 // +0x40
	MaxTokens         int                              `json:"max_tokens"`            // +0x48
	Stream            bool                             `json:"stream"`                // +0x50
	Stop              interface{}                      `json:"stop"`                  // +0x58
	PresencePenalty   float64                          `json:"presence_penalty"`      // +0x68
	FrequencyPenalty  float64                          `json:"frequency_penalty"`     // +0x70
	Tools             []openai_model_entity.ToolStruct `json:"tools,omitempty"`       // +0x78
	ToolChoice        interface{}                      `json:"tool_choice,omitempty"` // +0x90
	RepetitionPenalty float64                          `json:"repetition_penalty"`    // +0xa0
	PrefixCacheLength int                              `json:"prefix_cache_length"`   // +0xa8
}

// SoModelNotStreamResponse — so 非流式响应解析目标（goresym VA 0x106a120/96B，ELF rtype 6 字段
// 偏移表本批直读复核）。GetResultNotStream（FUNC-0xd51d00）Unmarshal 目标（newobject
// 0x106a120 @0xd52acf asm 直证）：Output→choices 规整循环（Role="assistant" @0xd52e9f）、
// InputTokenNum/OutputTokenNum→Usage 五值与 token 四键、RealPrefixCacheLength→
// InputTokenNum 钳制（0xd52b20）+ prompt_cache_hit_tokens 键 + Usage 两 cache 对字段；
// Text 字段解析可入、零消费（asm 全文零读取，如实保留字段）；Choices 字段 agent 表分支
// 整表替换（@0xd532f3 [RDX+0x40/0x48/0x50] 切片头读取，OpenaiNotStreamResponseChoices 144B
// 同 elem 尺寸）。
type SoModelNotStreamResponse struct {
	Output                []string                                             `json:"output"`                   // +0x00
	Text                  []string                                             `json:"text"`                     // +0x18
	InputTokenNum         int                                                  `json:"input_token_num"`          // +0x30
	OutputTokenNum        int                                                  `json:"output_token_num"`         // +0x38
	Choices               []openai_model_entity.OpenaiNotStreamResponseChoices `json:"choices"`                  // +0x40
	RealPrefixCacheLength int                                                  `json:"real_prefix_cache_length"` // +0x58
}
