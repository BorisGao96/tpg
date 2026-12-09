// Reconstruction of app/internal/web/service/chat_service — service.go 包骨架+装配构造器
// — MOD-033（P07-B40 实施轮，94 函数波次第一波：包骨架 + FUNC-0xdf4ca0）。
//
// 语义依据（P06-B13 五件套）：
//
//	analysis/function_reports/FUNC-0xdf4ca0/{analysis.md,disassembly.asm,metadata.json,
//	evidence.json,pseudocode_ghidra.c}
//	+ analysis/disassembly/goresym_app_full.json（Types 0x10afc40/0xfd4560/0x10c59e0/
//	0x10564c0/0x10b6720；Interfaces 面 15 仓库 Repo VA）
//	+ DWARF（chat_service.New DIE 0x317077：decl_file service.go、decl_line 56）。
//
// 本文件面（源位 = DWARF decl_line）：
//
//	Service 接口            （itab 0x1b00c48 fun[0..3] 字母序 Completions/CompletionsEval/
//	                         CompletionsEvaluate + i() 密封；方法实现属后续波次）
//	CompletionsParam        goresym Types VA 0x10c59e0（DWARF 344B struct DIE 0x1a2123；
//	                         原始 decl file 不可考——DWARF 类型 DIE 无 decl_file 属性，
//	                         本文件按接口签名前置面落位）
//	CompletionsEvalParam    VA 0x10564c0
//	CompletionsEvaluateParam VA 0x10b6720
//	service 结构体          VA 0x10afc40（DWARF 264B struct DIE 0x1a17de；17 字段名/序
//	                         goresym Reconstructed 直证，与 New asm 装配 offset 逐槽互证）
//	New service.go:56       FUNC-0xdf4ca0（388 指令；14 仓库 New 构造器内联副本 DWARF
//	                         call_line 57/61-66/68/70-75 + 装配表 15×newobject + 静态
//	                         zerobase 单例 1 字段）
//
// 装配表勘误（本批独立证据裁定，不改 analysis/ 报告文件）：
//   - FUNC-0xdf4ca0 报告伪代码将 14 个仓库装配记为包内直接结构体字面量
//     `&xxx_repo.repo{...}`——DWARF 直证真实源码形态为各仓库包级 New(...) 构造器调用
//     （14 个 DW_TAG_inlined_subroutine，abstract origin 0x316422..0x316833 = pot_api/
//     adm_manage_api/so_model/openai_model/sensitive_word/robot/search_result/vector/
//     so_model_tokenize/gpu_usage/push_to_pingce/datasets/llm_model/freq_limit_info 的
//     New，call_line 57/61-66/68/70-75，各构造器 decl_line 17-27 在其本包源文件）；
//     asm 中的 newobject+字段写入是内联展开后的构造器体。报告未决 2（robotRepo 无 cache
//     注入）随轮落定：robot_repo.repo 无 cache 字段（goresym 0xfcc820 单字段 apiAddr），
//     构造实参 ""（内联副本形参空=常量折叠）。
//   - openaiTokenize 字段（报告 E2 `openaiTokenize: openai_tokenize_repo.repo{}`）：
//     asm 0xdf529e-0xdf52b3 为 itab 0x1afb6d0 + runtime.zerobase 双静态 LEA，全域无
//     openai_tokenize_repo.New 符号/DIE——原始构造表达式不可考（受控前置面 shim
//     openai_tokenize_repo.New() 产同值，见其 repo_stub.go 头注披露）。
//
// R-state：R06（New 函数面 + Service 接口声明面 + service 载体 + 3 参数前置类型面）。
//
// 行为偏差：无。编译器样板（newobject 0x412380、gcWriteBarrier 0x473ca0/0x473cc0、
// morestack_noctxt 0x471de0）由 Go 源级语义天然涵盖。
//
// §12 注记：本文件不含凭据/内网地址。
package chat_service

import (
	"encoding/json"

	"app/internal/pkg/cache"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/datasets_repo"
	"app/internal/web/repository/api_repo/freq_limit_info_repo"
	"app/internal/web/repository/api_repo/gpu_usage_api_repo"
	"app/internal/web/repository/api_repo/llm_model_repo"
	"app/internal/web/repository/api_repo/openai_model_repo"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/repository/api_repo/openai_tokenize_repo"
	"app/internal/web/repository/api_repo/pot_api_repo"
	"app/internal/web/repository/api_repo/push_to_pingce_repo"
	"app/internal/web/repository/api_repo/robot_repo"
	"app/internal/web/repository/api_repo/search_result_repo"
	"app/internal/web/repository/api_repo/sensitive_word_repo"
	"app/internal/web/repository/api_repo/so_model_repo"
	"app/internal/web/repository/api_repo/so_model_tokenize_repo"
	"app/internal/web/repository/api_repo/vector_model_repo"

	"app/pkg/r3labs/sse"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// CompletionsParam — 对话请求参数（goresym Types VA 0x10c59e0；DWARF struct DIE 0x1a2123
// byte_size 344；31 字段全量 goresym Reconstructed 直证，json tag 原文照录）。
// Service.Completions 入参；本波仅声明面（方法实现属后续波次）。
type CompletionsParam struct {
	Model              string                               `json:"model" example:"360gpt-pro"`
	Messages           []openai_model_entity.Message        `json:"messages" binding:"required"`
	Functions          []openai_model_entity.FunctionStruct `json:"functions,omitempty"`
	FunctionCall       interface{}                          `json:"function_call,omitempty"`
	Tools              []openai_model_entity.ToolStruct     `json:"tools,omitempty"`
	ToolChoice         interface{}                          `json:"tool_choice,omitempty"`
	Temperature        *float64                             `json:"temperature"`
	TopP               *float64                             `json:"top_p"`
	N                  *int                                 `json:"n"`
	Stream             *bool                                `json:"stream" enums:"false,true" default:"false"`
	Stop               *interface{}                         `json:"stop"`
	MaxTokens          *int                                 `json:"max_tokens"`
	PresencePenalty    *float64                             `json:"presence_penalty"`
	FrequencyPenalty   *float64                             `json:"frequency_penalty"`
	LogitBias          *map[int]int                         `json:"logit_bias"`
	Logprobs           *bool                                `json:"logprobs"`
	TopLogprobs        *int                                 `json:"top_logprobs"`
	StreamOptions      *openai_model_entity.StreamOptions   `json:"stream_options"`
	Seed               *int                                 `json:"seed"`
	User               *string                              `json:"user"`
	TraceId            string                               `json:"trace_id"`
	RepetitionPenalty  *float64                             `json:"repetition_penalty"`
	TopK               *int                                 `json:"top_k"`
	Beam               *int                                 `json:"beam"`
	NumBeams           *int                                 `json:"num_beams"`
	ContentFilter      *bool                                `json:"content_filter"`
	ContentFilterAzure *bool                                `json:"content_filter_azure"`
	FallbackThreshold  *float64                             `json:"fallback_threshold"`
	ExtraBody          map[string]interface{}               `json:"extra_body"`
	App                string                               `json:"app"`
	Location           string                               `json:"location"`
}

// CompletionsEvalParam — 评测对话参数（goresym Types VA 0x10564c0；5 字段全量直证）。
type CompletionsEvalParam struct {
	Model         string                        `json:"model"`
	Dialogue      []openai_model_entity.Message `json:"dialogue" binding:"required"`
	Stream        *bool                         `json:"stream"`
	MaxTokens     *int                          `json:"max_tokens"`
	ContentFilter *bool                         `json:"content_filter"`
}

// CompletionsEvaluateParam — Evaluate 对话参数（goresym Types VA 0x10b6720；20 字段全量
// 直证；Messages 元素为 MessageForEvaluate——types_chat_forward.go 随批交付）。
type CompletionsEvaluateParam struct {
	Model              string                                   `json:"model"`
	Messages           []openai_model_entity.MessageForEvaluate `json:"messages"`
	Functions          []openai_model_entity.FunctionStruct     `json:"functions,omitempty"`
	FunctionCall       interface{}                              `json:"function_call,omitempty"`
	Temperature        *float64                                 `json:"temperature"`
	TopP               *float64                                 `json:"top_p"`
	N                  *int                                     `json:"n"`
	Stream             *bool                                    `json:"stream"`
	Stop               *interface{}                             `json:"stop"`
	MaxTokens          *int                                     `json:"max_tokens"`
	PresencePenalty    *float64                                 `json:"presence_penalty"`
	FrequencyPenalty   *float64                                 `json:"frequency_penalty"`
	LogitBias          *map[int]int                             `json:"logit_bias"`
	User               *string                                  `json:"user"`
	RepetitionPenalty  *float64                                 `json:"repetition_penalty"`
	TopK               *int                                     `json:"top_k"`
	Beam               *int                                     `json:"beam"`
	NumBeams           *int                                     `json:"num_beams"`
	ContentFilter      *bool                                    `json:"content_filter"`
	ContentFilterAzure *bool                                    `json:"content_filter_azure"`
}

// Service — chat 服务接口（goresym Types VA 0xfd4560 Interface Reconstructed 全量直证；
// 3 业务方法 + 未导出 i() 密封标记，字母序 = itab 0x1b00c48 fun[0..3] 逐项：
// fun[0]=Completions 0xdf5580 / fun[1]=CompletionsEval 0xdf7a00 / fun[2]=
// CompletionsEvaluate 0xdf6760 / fun[3]=runtime.unreachableMethod 0x4101a0）。
// 方法实现属后续波次（37 函数主体面），本波接口声明完整即编译。
type Service interface {
	Completions(c gin_core.Context, param CompletionsParam) (json.RawMessage, error, int)
	CompletionsEval(c gin_core.Context, param CompletionsEvalParam) (json.RawMessage, error, int)
	CompletionsEvaluate(c gin_core.Context, param CompletionsEvaluateParam) (json.RawMessage, error, int)
	i()
}

// service — Service 唯一实现载体（goresym Types VA 0x10afc40；DWARF 264B struct DIE
// 0x1a17de）。17 字段名/序 goresym Reconstructed 直证，与 New asm 装配 offset 逐槽互证
// （0x00 cache / 0x10 es / 0x18..0xf8 十五接口槽，各自 implements-itab ELF 直读坐标见
// New 内联注记）。构造点：setWebRouter FUNC-0xea55c0（MOD-010 路由注册，DB 唯一入边）。
type service struct {
	cache               cache.Repo                  // +0x00
	es                  *sse.Server                 // +0x10
	soModel             so_model_repo.Repo          // +0x18（itab 0x1b00a50）
	openaiModel         openai_model_repo.Repo      // +0x28（itab 0x1b06ae8）
	sensitiveWord       sensitive_word_repo.Repo    // +0x38（itab 0x1b03f10）
	robotRepo           robot_repo.Repo             // +0x48（itab 0x1afc3c8）
	searchRepo          search_result_repo.Repo     // +0x58（itab 0x1afb720）
	vectorRepo          vector_model_repo.Repo      // +0x68（itab 0x1afc3f0）
	admManageApi        adm_manage_api_repo.Repo    // +0x78（itab 0x1b05848）
	soModelTokenize     so_model_tokenize_repo.Repo // +0x88（itab 0x1afe940）
	openaiTokenize      openai_tokenize_repo.Repo   // +0x98（itab 0x1afb6d0；data=&runtime.zerobase 零尺寸单例）
	gpuUsage            gpu_usage_api_repo.Repo     // +0xa8（itab 0x1afb6f8）
	pushToPingCe        push_to_pingce_repo.Repo    // +0xb8（itab 0x1afc418）
	potApi              pot_api_repo.Repo           // +0xc8（itab 0x1afc440）
	datasets            datasets_repo.Repo          // +0xd8（itab 0x1b00a88）
	llmModelApi         llm_model_repo.Repo         // +0xe8（itab 0x1afb748）
	randomRejectLibrary freq_limit_info_repo.Repo   // +0xf8（itab 0x1afe970）
}

// i() — Service 接口密封标记（itab fun[3]=runtime.unreachableMethod 0x4101a0：空方法
// 从未被调用，链接器置换直证；与 B34/B35/B37/B39 先例同形）。
func (s *service) i() {}

// Completions — 受控占位方法体（实现体 = FUNC-0xdf5580 itab fun[0] 属后续波次；
// 本面仅收口 New 返回编译面，调用即 panic 露桩，不伪造行为）。
func (s *service) Completions(c gin_core.Context, param CompletionsParam) (json.RawMessage, error, int) {
	panic("chat_service.Completions: implementation belongs to a later wave (FUNC-0xdf5580)")
}

// CompletionsEval — 受控占位方法体（实现体 = FUNC-0xdf7a00 itab fun[1] 属后续波次）。
func (s *service) CompletionsEval(c gin_core.Context, param CompletionsEvalParam) (json.RawMessage, error, int) {
	panic("chat_service.CompletionsEval: implementation belongs to a later wave (FUNC-0xdf7a00)")
}

// CompletionsEvaluate — 受控占位方法体（实现体 = FUNC-0xdf6760 itab fun[2] 属后续波次）。
func (s *service) CompletionsEvaluate(c gin_core.Context, param CompletionsEvaluateParam) (json.RawMessage, error, int) {
	panic("chat_service.CompletionsEvaluate: implementation belongs to a later wave (FUNC-0xdf6760)")
}

// Reconstruction of FUNC-0xdf4ca0 (P06-B13) — evidence: analysis.md (E1/E2); R-state: R06
// service.go:56。服务装配构造器（388 指令/1925B body/1952B 槽位；DB 唯一入边
// 0xea55c0 setWebRouter）。装配序（DWARF call_line + asm newobject 序一致）：
// admRepo(57) → soModel(61) → openaiModel(62) → sensitiveWord(63) → robotRepo(64，实参 "") →
// searchRepo(65) → vectorRepo(66) → soModelTokenize(68) → gpuUsage(70) → pushToPingCe(71) →
// potApi(72) → datasets(73) → llmModelApi(74) → randomRejectLibrary(75) → service 字面量
// （openaiTokenize 为静态 zerobase 单例 0xdf529e-0xdf52b3，见头注勘误）→ 返回 Service
// implements-itab 0x1b00c48。
//
// 各仓库构造器 = 各包 New(...)（DWARF 14 abstract DIE 0x316422..0x316833 直证；装配表
// 报告伪代码的直接字面量形态为内联展开视图，头注勘误段）。admRepo 单实例被 5 仓库
// + service 复用（asm 装配点 itab 0x1b05848 五处直证）；openaiTokenize 零尺寸单例。
func New(cache cache.Repo, es *sse.Server) Service {
	admManageApi := adm_manage_api_repo.New(cache)              // 0xdf4cdb-0xdf4d1e（call_line 57；局部名 admManageApi DWARF 0x3170e6 直证）
	soModel := so_model_repo.New(cache, admManageApi)           // 0xdf4d1e-0xdf4d8d（call_line 61）
	openaiModel := openai_model_repo.New(cache, admManageApi)   // 0xdf4d8d-0xdf4dfc（call_line 62）
	sensitiveWord := sensitive_word_repo.New(cache)             // 0xdf4dfc-0xdf4e3f（call_line 63）
	robotRepo := robot_repo.New("")                             // 0xdf4e3f-0xdf4e57（call_line 64；apiAddr=""——内联副本形参空=常量折叠，asm MOV [RAX],0x0 直证）
	searchRepo := search_result_repo.New(cache)                 // 0xdf4e57-0xdf4e9c（call_line 65）
	vectorRepo := vector_model_repo.New(cache)                  // 0xdf4e9c-0xdf4edf（call_line 66）
	soModelTokenize := so_model_tokenize_repo.New(admManageApi) // 0xdf4edf-0xdf4f1b（call_line 68）
	gpuUsage := gpu_usage_api_repo.New(cache, admManageApi)     // 0xdf4f1b-0xdf4f8a（call_line 70）
	pushToPingCe := push_to_pingce_repo.New(cache)              // 0xdf4f8a-0xdf4fcd（call_line 71）
	potApi := pot_api_repo.New(cache)                           // （call_line 72；内联副本 DW_AT_ranges 调度）
	datasets := datasets_repo.New(cache)                        // 0xdf5010-0xdf5053（call_line 73）
	llmModelApi := llm_model_repo.New(cache)                    // 0xdf5053-0xdf5099（call_line 74）
	randomRejectLibrary := freq_limit_info_repo.New(cache)      // 0xdf5099-0xdf50dc（call_line 75）
	s := &service{                                              // newobject(0x10afc40) @0xdf50e3；17 字段逐槽装配 0xdf50f0-0xdf53e3
		cache:               cache,
		es:                  es,
		soModel:             soModel,
		openaiModel:         openaiModel,
		sensitiveWord:       sensitiveWord,
		robotRepo:           robotRepo,
		searchRepo:          searchRepo,
		vectorRepo:          vectorRepo,
		admManageApi:        admManageApi,
		soModelTokenize:     soModelTokenize,
		openaiTokenize:      openai_tokenize_repo.New(), // 静态 zerobase 单例（asm 0xdf529e-0xdf52b3；构造表达式未决披露见 openai_tokenize_repo/repo_stub.go 头注）
		gpuUsage:            gpuUsage,
		pushToPingCe:        pushToPingCe,
		potApi:              potApi,
		datasets:            datasets,
		llmModelApi:         llmModelApi,
		randomRejectLibrary: randomRejectLibrary,
	}
	return s // 返回 implements-itab 0x1b00c48（inter=0xfd4560/type=0x10bfdc0 ELF 直读）
}
