// Reconstruction of app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
// — MOD-022 实体面（P07-B36 依赖补齐批，零函数）：openai_model_repo 37 业务函数报告直接触及的
// 请求/响应实体类型及其传递字段链闭包（19 类型），零占位全字段重建。
//
// 依据与口径：
//   - 字段表/JSON tag：goresym Types Reconstructed 全量直证（runtime 类型描述符记载，非推断；
//     analysis/disassembly/goresym_app_full.json，类型 VA 见各类型注释）。包路径以 DWARF 类型名
//     全路径 app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.* 与
//     nm type:.eq 符号路径双证（type:.eq 9 符号 @0xd1c6e0..0xd1cc00）。
//   - 尺寸/偏移交叉核对（P06 DWARF DIE 偏移 + asm 取用坐标，报告出处见类型注释）：
//     OpenaiModelParams 264B（DIE 0x1750b2，FUNC-0xd376c0 S4 newobject 0x10b8300 @0xd37ae0，
//     21 字段偏移表报告全量核对（P3 勘误：22 为复核裁定的笔误））；OpenaiNotStreamResponse 168B（DIE 0x176c0d，newobject
//     @0xd38fb7，Usage@0x50 与 asm +0x50/+0x58/+0x60 读吻合）；OpenaiNotStreamResponseChoices
//     144B（DIE 0x1766dd，growslice elem 144B @0xd3a452）；OpenaiMessage 96B（DIE 0x1756f0，
//     Content@0x10 类型三岔 hash 0x778cdb8/0xd99de76 @0xd3a25a-0xd3a2e5）；
//     OpenaiNotStreamErrorResponse 32B（DIE 0x16d77a）/OpenaiNotStreamError 32B（DIE 0x16d617，
//     Code.len@+8 @0xd3927c、Message.len@+0x18 @0xd394be）；OpenaiResponse 160B（FUNC-0xd361e0
//     newobject 0x10978a0 @0xd3634e，Usage 指针 @+0x50、Choices[0].FinishReason +0x60/+0x68）；
//     ApiKeyBaseUrl 112B（DWARF @0x175a43，FUNC-0xd36e80 八字段偏移表全量核对）。
//   - 勘误（DWARF 偏移为准、类型标签存疑处按 goresym runtime 描述符）：FUNC-0xd376c0 报告类型表
//     将 OpenaiMessage.FunctionCall/ToolCalls 记 "interface{}"@48/@72——16B iface 布局下 ToolCalls
//     必落 @64，与 DWARF 偏移 @48/@72 自相矛盾；goresym 记 json.RawMessage（24B）与偏移吻合，
//     本文件按 RawMessage。同表 TopP/FrequencyPenalty/PresencePenalty 记 "uint"，goresym 记
//     float64（8B 布局两读等价，JSON 语义 float），本文件按 goresym float64。两处勘误如实披露。
//   - 范围：本批类型全集=MOD-022 37 报告 openai_model_entity.* 直引 + DWARF 类型表 + 字段链闭包。
//     二进制中同包另存 7 类型（goresym 全字段直证、无 MOD-022 报告证据、消费方在 chat_service 等
//     其他服务）：MessageForEvaluate@0xfee2e0/OpenaiForEvalResponse@0x1042020/
//     OpenaiForEvaluateResponse@0x1056140/OpenaiForEvaluateResponseChoices@0xfee380/
//     OpenaiMessageFunctionCall@0xfee420/OpenaiMessageToolCalls@0x10420e0/StreamOptions@0xfc7620
//     ——不入本文件，留后续消费批增量（如实披露，不编造范围外字段链入本包分母）。
//   - 文件命名：受控重建命名（B35 types.go 同口径），若 P08/P09 给出原文件名则更名迁移，
//     仅动文件名不改语义。
//   - R-state：R06（类型面；消费方 getFreeEndpoint/GetResult/GetResult.func1/GetResultNotStream
//     见 ../ 未来交付批，B36 为其依赖前置）。
//
// §12 注记：本文件不含凭据/内网地址。
package openai_model_entity

import "encoding/json"

// ApiKeyBaseUrl — 上游 oneapi 配置源条目（goresym VA 0x107e740/112B，DWARF @0x175a43）。
// getFreeEndpoint JSON 往返目标（GetCnf().OpenaiResource → Unmarshal），逐字段偏移
// FUNC-0xd36e80 报告八字段表全量核对；configs.OpenaiResourceCfg（112B）与其逐字段同布局。
type ApiKeyBaseUrl struct {
	Channel        string   `json:"channel"`         // +0x00
	ApiBase        string   `json:"api_base"`        // +0x10
	ApiKey         []string `json:"api_key"`         // +0x20
	Quota          int      `json:"quota"`           // +0x38
	ContentFilter  string   `json:"content_filter"`  // +0x40
	Tpm            int      `json:"tpm"`             // +0x50
	Rpm            int      `json:"rpm"`             // +0x58
	OrganizationId string   `json:"organization_id"` // +0x60
}

// Message — Openai 对话消息请求元素（goresym VA 0x1068120/112B）。OpenaiModelParams.Messages
// 元素（DWARF []Message DIE 0x170212）；FunctionCall/ToolCalls 为 RawMessage（goresym 直证）。
type Message struct {
	Role         string          `json:"role" binding:"required" enums:"user,assistant,system"` // +0x00
	Content      interface{}     `json:"content"`                                               // +0x10
	Name         string          `json:"name,omitempty"`                                        // +0x20
	FunctionCall json.RawMessage `json:"function_call,omitempty" swaggertype:"array,object"`    // +0x30
	ToolCalls    json.RawMessage `json:"tool_calls,omitempty" swaggertype:"array,object"`       // +0x48
	ToolCallId   string          `json:"tool_call_id,omitempty"`                                // +0x60
}

// FunctionStruct — 工具函数定义（goresym VA 0x100f3a0/56B）。OpenaiModelParams.Functions 元素
// 与 ToolStruct.Function 指向目标。
type FunctionStruct struct {
	Name        string          `json:"name"`                                  // +0x00
	Description string          `json:"description"`                           // +0x10
	Parameters  json.RawMessage `json:"parameters" swaggertype:"array,object"` // +0x20
}

// WebSearchSettingStruct — web_search 工具设置（goresym VA 0xfc7520/8B）。
type WebSearchSettingStruct struct {
	TopK int `json:"top_k"` // +0x00
}

// WebSearchStruct — web_search 工具体（goresym VA 0x10421a0/48B；type:.eq @0xd1c9c0 佐证可比较）。
type WebSearchStruct struct {
	SearchMode  string                 `json:"search_mode" enums:"none,auto,always" default:"always"` // +0x00
	SearchQuery string                 `json:"search_query"`                                          // +0x10
	Setting     WebSearchSettingStruct `json:"setting"`                                               // +0x20
	QuerySplit  *bool                  `json:"query_split" enums:"false,true" default:"true"`         // +0x28
}

// RetrievalSettingStruct — retrieval 工具设置（goresym VA 0x1042260/40B；type:.eq @0xd1ca60）。
type RetrievalSettingStruct struct {
	TopK       int     `json:"top_k"`       // +0x00
	Score      float64 `json:"score"`       // +0x08
	FaqScore   float64 `json:"faq_score"`   // +0x10
	AnswerMode string  `json:"answer_mode"` // +0x18
}

// RetrievalStruct — retrieval 工具体（goresym VA 0x1068220/136B）。
type RetrievalStruct struct {
	SearchMode  string                 `json:"search_mode" enums:"none,always" default:"always"` // +0x00
	RagEndpoint string                 `json:"rag_endpoint"`                                     // +0x10
	SearchQuery string                 `json:"search_query"`                                     // +0x20
	Setting     RetrievalSettingStruct `json:"setting"`                                          // +0x30
	KnowledgeId []string               `json:"knowledge_id"`                                     // +0x58
	DocId       []string               `json:"doc_id"`                                           // +0x70
}

// BrowserOpenUrlStruct — open_url 工具体（goresym VA 0xfc7420/24B）。
type BrowserOpenUrlStruct struct {
	Url []string `json:"url"` // +0x00
}

// BrowserStruct — browser 工具体（goresym VA 0xfc74a0/24B）。
type BrowserStruct struct {
	OpenUrl BrowserOpenUrlStruct `json:"open_url"` // +0x00
}

// ToolStruct — 工具定义四选一（goresym VA 0x1056300/48B；type:.eq @0xd1cae0）。
// OpenaiModelParams.Tools 元素（DWARF []ToolStruct DIE 0x16f26b）。
type ToolStruct struct {
	Type      string           `json:"type" enums:"function,web_search,retrieval,open_url"` // +0x00
	Function  *FunctionStruct  `json:"function,omitempty"`                                  // +0x10
	WebSearch *WebSearchStruct `json:"web_search,omitempty"`                                // +0x18
	Retrieval *RetrievalStruct `json:"retrieval,omitempty"`                                 // +0x20
	Browser   *BrowserStruct   `json:"browser,omitempty"`                                   // +0x28
}

// OpenaiModelParams — 发往上游 chat/completions 请求体（goresym VA 0x10b8300/264B，DIE 0x1750b2）。
// GetResult/GetResultNotStream json.Unmarshal(modelParam) 目标；责任模型改写仅 p.Model
// （FUNC-0xd376c0 S4 @0xd37b38，err 双忽略直证）。21 字段偏移与 FUNC-0xd376c0 DWARF 表逐项吻合（P3 勘误）；
// TopP/FrequencyPenalty/PresencePenalty 类型勘误见头注（goresym float64 为准）。
type OpenaiModelParams struct {
	Model              string                 `json:"model"`                          // +0x00
	Messages           []Message              `json:"messages"`                       // +0x10
	Functions          []FunctionStruct       `json:"functions,omitempty"`            // +0x28
	FunctionCall       interface{}            `json:"function_call,omitempty"`        // +0x40
	Tools              []ToolStruct           `json:"tools,omitempty"`                // +0x50
	ToolChoice         interface{}            `json:"tool_choice,omitempty"`          // +0x68
	MaxTokens          int                    `json:"max_tokens,omitempty"`           // +0x78
	Temperature        *float64               `json:"temperature,omitempty"`          // +0x80
	TopP               float64                `json:"top_p,omitempty"`                // +0x88
	TopK               int                    `json:"top_k,omitempty"`                // +0x90
	FrequencyPenalty   float64                `json:"frequency_penalty,omitempty"`    // +0x98
	PresencePenalty    float64                `json:"presence_penalty,omitempty"`     // +0xa0
	Stream             bool                   `json:"stream"`                         // +0xa8
	Stop               interface{}            `json:"stop,omitempty"`                 // +0xb0
	N                  int                    `json:"n,omitempty"`                    // +0xc0
	Logprobs           bool                   `json:"logprobs,omitempty"`             // +0xc8
	TopLogprobs        int                    `json:"top_logprobs,omitempty"`         // +0xd0
	Seed               int                    `json:"seed,omitempty"`                 // +0xd8
	ExtraBody          map[string]interface{} `json:"extra_body,omitempty"`           // +0xe0
	ChatTemplateKwargs interface{}            `json:"chat_template_kwargs,omitempty"` // +0xe8
	User               string                 `json:"user,omitempty"`                 // +0xf8
}

// OpenaiNotStreamResponseUsage — token 用量（goresym VA 0x10563e0/40B，DIE 0x175882 区）。
// asm 取用 +0x50/+0x58/+0x60 = Usage@80+0/8/16（FUNC-0xd376c0 S14；FUNC-0xd361e0 指针链同构）。
type OpenaiNotStreamResponseUsage struct {
	CompletionTokens      int `json:"completion_tokens"`        // +0x00
	PromptTokens          int `json:"prompt_tokens"`            // +0x08
	TotalTokens           int `json:"total_tokens"`             // +0x10
	PromptCacheHitTokens  int `json:"prompt_cache_hit_tokens"`  // +0x18
	PromptCacheMissTokens int `json:"prompt_cache_miss_tokens"` // +0x20
}

// OpenaiMessage — Openai 响应消息（goresym VA 0x1056220/96B，DIE 0x1756f0）。
// Content@0x10 interface{} 为 GetResultNotStream 类型三岔处（string/[]interface{} 双 hash 直证
// @0xd3a25a-0xd3a2e5）；FunctionCall/ToolCalls RawMessage 勘误见头注。
type OpenaiMessage struct {
	Role             string          `json:"role,omitempty"`                                     // +0x00
	Content          interface{}     `json:"content,omitempty"`                                  // +0x10
	ReasoningContent string          `json:"reasoning_content,omitempty"`                        // +0x20
	FunctionCall     json.RawMessage `json:"function_call,omitempty" swaggertype:"array,object"` // +0x30
	ToolCalls        json.RawMessage `json:"tool_calls,omitempty" swaggertype:"array,object"`    // +0x48
}

// OpenaiResponseChoices — 流式（GetResult SSE）响应选项元素（goresym VA 0x100f460/120B）。
// Delta 为值结构 96B；FinishReason@0x60 与 FUNC-0xd361e0 asm +0x60/+0x68（content_filter 比较）吻合。
type OpenaiResponseChoices struct {
	Delta        OpenaiMessage `json:"delta"`         // +0x00
	FinishReason string        `json:"finish_reason"` // +0x60
	Index        int           `json:"index"`         // +0x70
}

// OpenaiResponse — 流式逐片响应解析目标（goresym VA 0x10978a0/160B；FUNC-0xd361e0 newobject
// @0xd3634e 直证）。Usage 为指针（+0x50 判空分支 @0xd36388-0xd36394）；GetResult.func1 逐片解析
// 并重组（Choices/Created 保留、Id 改写 requestId|resp.Id、Model 取请求模型）。
type OpenaiResponse struct {
	Choices               []OpenaiResponseChoices       `json:"choices"`                             // +0x00
	Created               int                           `json:"created"`                             // +0x18
	Id                    string                        `json:"id"`                                  // +0x20
	Model                 string                        `json:"model"`                               // +0x30
	Object                string                        `json:"object"`                              // +0x40
	Usage                 *OpenaiNotStreamResponseUsage `json:"usage"`                               // +0x50
	Messages              json.RawMessage               `json:"messages" swaggertype:"array,object"` // +0x58
	Context               json.RawMessage               `json:"context" swaggertype:"array,object"`  // +0x70
	InputTokenNum         int                           `json:"input_token_num,omitempty"`           // +0x88
	OutputTokenNum        int                           `json:"output_token_num,omitempty"`          // +0x90
	RealPrefixCacheLength int                           `json:"real_prefix_cache_length"`            // +0x98
}

// OpenaiNotStreamResponseChoices — 非流式响应选项元素（goresym VA 0x1042320/144B，DIE 0x1766dd）。
// GetResultNotStream S13 清洗循环元素（growslice elem 144B 直证）；ch.Message.Content 类型三岔 +
// removeImageMarkdown 回装 + FinishReason=="content_filter" third_risk 标记（@0xd3a513）。
type OpenaiNotStreamResponseChoices struct {
	Message      OpenaiMessage   `json:"message"`                                       // +0x00
	FinishReason string          `json:"finish_reason"`                                 // +0x60
	Index        int             `json:"index"`                                         // +0x70
	Logprobs     json.RawMessage `json:"logprobs,omitempty" swaggertype:"array,object"` // +0x78
}

// OpenaiNotStreamResponse — 非流式响应解析目标（goresym VA 0x107e860/168B，DIE 0x176c0d；
// newobject @0xd38fb7 直证）。Usage 为值结构（+0x50 起 40B，asm 三 token 数读吻合）；
// Object 字段解析可入、重组不回填（FUNC-0xd376c0 S14）。
type OpenaiNotStreamResponse struct {
	Choices  []OpenaiNotStreamResponseChoices `json:"choices"`                                      // +0x00
	Created  int                              `json:"created"`                                      // +0x18
	Id       string                           `json:"id"`                                           // +0x20
	Model    string                           `json:"model"`                                        // +0x30
	Object   string                           `json:"object"`                                       // +0x40
	Usage    OpenaiNotStreamResponseUsage     `json:"usage"`                                        // +0x50
	Messages json.RawMessage                  `json:"messages" swaggertype:"array,object"`          // +0x78
	Context  json.RawMessage                  `json:"context,omitempty" swaggertype:"array,object"` // +0x90
}

// OpenaiNotStreamError — 非流式错误体（goresym VA 0xfee4c0/32B，DIE 0x16d617；type:.eq @0xd1cb60）。
// Code 与 "429"/"content_filter" 字符串比较（FormatInt(0x1ad,10) + memequal @0xd3926f-0xd39291）。
type OpenaiNotStreamError struct {
	Code    string `json:"code"`    // +0x00
	Message string `json:"message"` // +0x10
}

// OpenaiNotStreamErrorResponse — 非流式错误响应外层（goresym VA 0xfc75a0/32B，DIE 0x16d77a；
// type:.eq @0xd1cc00）。Choices 空时的错误分类 Unmarshal 目标（FUNC-0xd376c0 S12 四岔；
// FUNC-0xd340c0 同构消费）。
type OpenaiNotStreamErrorResponse struct {
	Error OpenaiNotStreamError `json:"error"` // +0x00
}
