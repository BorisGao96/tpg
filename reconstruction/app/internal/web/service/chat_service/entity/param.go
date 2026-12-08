// Reconstruction of app/internal/web/service/chat_service/entity
// — MOD-034（P07-B38 实施轮，param.go 3 业务函数全量 + 包类型面 6 类型重建）。
// 深度 R02..R06：真实源码实现（5 个 DWARF 内联助手按源级结构落码）+ 同包白盒测试（param_test.go）。
//
// 语义依据（P06-B20 五件套，逐函数坐标见各函数头注释）：
//
//	analysis/function_reports/FUNC-0xd31fa0, FUNC-0xd321c0, FUNC-0xd323a0/
//	    {analysis.md, disassembly.asm, metadata.json, evidence.json, pseudocode_ghidra.c}
//
// 函数序（DWARF decl 行号序，原 param.go 布局；pclntab 仅 3 业务成函数符号，5 助手被整体内联
// 无独立符号/槽位——DWARF DW_AT_inline=1 直证；function_master 7 行（3 业务+4 GENERATED
// type:.eq）与本文件 8 函数面的差集即内联助手与编译器生成面）：
//
//	BuildSecurityTrace:182 / selectSecurityAction:197 / securityAction:209 /
//	securityActionBehaviorItem:216 / securityRiskLevel:232 / securityRiskLevelBehaviorItem:239 /
//	minSecurityRiskLevel:255 / normalizeSecurityAction:268
//
// 内联折叠判定（DWARF inlined_subroutine call_line 逐条，本批结构裁定依据）：
//
//	securityAction                → BuildSecurityTrace @184（call_line 直证）
//	securityActionBehaviorItem    → BuildSecurityTrace @185/@186（pre bool 分派 PreTool/PostTool）
//	securityRiskLevel             → BuildSecurityTrace @193
//	securityRiskLevelBehaviorItem → BuildSecurityTrace @193×2（pre true/false 双内联副本）
//	minSecurityRiskLevel          → BuildSecurityTrace @193（minLevel/level 局部名 DWARF 直证）
//
//	本文件按 DWARF 源级结构落码（调用点形态）；三份报告的伪代码为内联展开后的单一函数形态，
//	行为逐坐标等价（0xd31fb2..0xd32182 asm 与本文件语义一一对应，见各函数注释）。原文件 183 行
//	无调用/代码证据（可恢复面仅 call_line 184/185/186/193），重建取 var sens, pre, post string
//	声明形态填充行距，行为等价、如实披露。
//
// 报告面勘误（本批独立证据裁定，不改 analysis/ 报告文件）：
//   - FUNC-0xd321c0 报告伪代码将 6 元素白名单记为包级 var candidates——asm 0xd32213-0xd32298
//     为每次调用无条件栈上物化 [6]string（0xd322a0 LEA RSP+0x48 起遍历、0xd322b3 CMP RDX,6），
//     且本包 DWARF CU 无 init 子程序、function_master 7 行无 init——candidates 必为函数局部
//     数组字面量，本文件按局部数组落码。
//
// 类型面（6 类型 = DWARF runtime CU typedef 全路径 app/internal/web/service/chat_service/entity.*
// 穷举全集，无遗漏；goresym Types Reconstructed 与 DWARF 字段名/顺序逐型全量比对一致）：
//
//	SecurityTraceStruct             24B  BuildSecurityTrace 返回（newobject rtype 0xfee7e0 asm 直证）
//	ContentSecurityTraceStruct     120B  函数触及（SensitiveSuggest@0x20 / RiskLevel@0x30 asm 消费）
//	BehaviorSecurityTraceStruct     16B  函数触及（PreTool@0x0 / PostTool@0x8 asm 消费）
//	BehaviorSecurityItemTraceStruct 88B  函数触及（Action@0x0 / RiskLevel@0x38 asm 消费）
//	CompletionTraceStruct         1336B  非 3 函数触及——包定义类型，GENERATED type:.eq 行
//	                                     （FUNC-0xd325e0 5280B 槽位）佐证包内定义+可比较，
//	                                     按包类型面全量交付（109 字段 goresym tag/DWARF 偏移
//	                                     双源逐项核对）
//	ReplyResponse                   24B  同上（type:.eq FUNC-0xd33a80 96B 槽位佐证），非函数触及
//
//	命名澄清（任务简报面 vs 二进制事实）：二进制无 "CompletionsReplyRst" 符号；5280B 等式包装
//	实为 type:.eq.app/internal/web/service/chat_service/entity.CompletionTraceStruct；"ReplyRst"
//	是 CompletionTraceStruct 的字段名（json:"reply_rst"）；ReplyResponse{Code,Message} 是另一
//	独立类型。Payload 字段类型 []openai_model_entity.Message（DWARF 全路径
//	app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message 直证），
//	本文件跨包 import——非 stdlib-only，依赖面如实披露（in-module 编译）。
//
// 白名单 6 串 ELF .rodata 直读（本批逐串读回验证，含前后边界字节）：REJECT@0x10f298c(6B)/
// BLOCK@0x10ef2d7(5B)/REVIEW@0x10f2992(6B)/DATAMASK@0x10f5b6f(8B)/OBSERVE@0x10f4262(7B)/
// PASS@0x10ea9fb(4B)。
//
// R-state：R06（函数面+类型面；唯一消费方 chat_service（FUNC-0xe19380 入边 @0xe19fe0）与
// router/middleware（FUNC-0xe592a0 入边 @0xe59d8e）属各自模块未来交付批）。
//
// 行为偏差：无。编译器样板（morestack_noctxt 0x471de0、memequal 0x407780、newobject 0x412380、
// duffzero 0x47438b、gcWriteBarrier1 0x473ca0、strings.TrimSpace 0x514780、strings.ToUpper
// 0x512c80）由 Go 源级语义天然涵盖，不逐条复刻（沿 MOD-038/MOD-015 先例）。
//
// §12 注记：本文件不含凭据/内网地址；6 白名单串为业务安全动作字面量，无敏感面。
package entity

import (
	"strings"

	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
)

// SecurityTraceStruct — 安全审计轨迹终值（goresym VA 0xfee7e0，与 BuildSecurityTrace 内
// newobject rtype LEA [0xfee7e0] @0xd32148 asm 直证互为同一描述符；DWARF typedef DIE
// 0x173dcd/struct 0x173d57，24B）。BuildSecurityTrace 唯一返回载体；JSON tag goresym 直证
// （DWARF 不携带 tag）。
type SecurityTraceStruct struct {
	FinalAction    string `json:"final_action"`     // +0x00（16B string 头；写屏障 @0xd3215d-0xd3217a）
	FinalRiskLevel int    `json:"final_risk_level"` // +0x10
}

// ContentSecurityTraceStruct — 内容安全审计结果（goresym VA 0x107ef20；DWARF struct
// 0x173e6a，120B）。BuildSecurityTrace 的 content 参数面：SensitiveSuggest @+0x20/+0x28
// （0xd31fb7/0xd31fbb）、RiskLevel @+0x30（0xd32085）为 asm 消费坐标；其余 5 串字段为
// DWARF/goresym 双源直证全字段（非函数触及部分）。
type ContentSecurityTraceStruct struct {
	SensitivePos       string `json:"sensitive_pos"`        // +0x00
	SensitiveWord      string `json:"sensitive_word"`       // +0x10
	SensitiveSuggest   string `json:"sensitive_suggest"`    // +0x20
	RiskLevel          int    `json:"risk_level"`           // +0x30
	SensitiveInput     string `json:"sensitive_input"`      // +0x38
	SensitiveInputMask string `json:"sensitive_input_mask"` // +0x48
	SensitiveStrategy  string `json:"sensitive_strategy"`   // +0x58
	SensitiveLabel     string `json:"sensitive_label"`      // +0x68
}

// BehaviorSecurityTraceStruct — 行为安全审计结果（goresym VA 0xfee740（Types 表同 VA 重复
// 收录 2 条，单描述符；复核 P2-1 勘误：初版记 0xfee730 双条目并存——该值全表零命中、ELF 直读
// 为 0xfee740 前零填充）；DWARF struct 0x174014，16B）。BuildSecurityTrace 的 behavior
// 参数面：PreTool @+0x0（[RBX] @0xd31fcb）、PostTool @+0x8（[RBX+0x8] @0xd3200c）；两指针
// omitempty tag goresym 直证。
type BehaviorSecurityTraceStruct struct {
	PreTool  *BehaviorSecurityItemTraceStruct `json:"pre_tool,omitempty"`  // +0x00
	PostTool *BehaviorSecurityItemTraceStruct `json:"post_tool,omitempty"` // +0x08
}

// BehaviorSecurityItemTraceStruct — 行为安全单条审计项（goresym VA 0x1056920（Types 表同 VA
// 重复收录 3 条，单描述符；复核 P2-1 勘误：初版记 0x1059ae0 双条目并存——该值全表零命中、
// 非合法 rtype 头）；DWARF struct 0x174132，88B）。PreTool/PostTool 元素类型；Action @+0x0/+0x8
// （0xd31fd3/0xd31fd6）、RiskLevel @+0x38（0xd320b0/0xd320d3）为 asm 消费坐标；Payload 引用
// openai_model_entity.Message（DWARF 全路径直证，跨包 import）。
type BehaviorSecurityItemTraceStruct struct {
	Action    string                        `json:"action"`     // +0x00
	HitInfo   string                        `json:"hit_info"`   // +0x10
	RiskType  []string                      `json:"risk_type"`  // +0x20（24B 切片头）
	RiskLevel int                           `json:"risk_level"` // +0x38
	Payload   []openai_model_entity.Message `json:"payload"`    // +0x40（24B 切片头）
}

// CompletionTraceStruct — 完成链路审计大实体（goresym VA 0x10d7800（单条目；复核 P2-1 勘误：
// 初版记 0x10da600 双条目并存——该值全表零命中、非合法 rtype 头）；
// DWARF struct 0x17427c，1336B，109 字段，末字段 @0x530 + 尾填充至 0x538）。非本批 3 函数
// 触及面——由 GENERATED type:.eq（FUNC-0xd325e0，5280B 槽位）佐证包内定义且在二进制内被
// 值比较（比较方在消费包，非本包）；本批按包类型面全量交付。109 字段表 goresym tag 与
// DWARF 偏移/尺寸逐项双源核对一致（名称+顺序全等），ContentSecurity/BehaviorSecurity/
// Security 三指针回指本包轨迹类型（@0x268/@0x270/@0x278）。
type CompletionTraceStruct struct {
	LogScene                         string                       `json:"log_scene"`                             // +0x00
	OriginalParams                   string                       `json:"original_params"`                       // +0x10
	Params                           string                       `json:"params"`                                // +0x20
	ReasoningContent                 string                       `json:"reasoning_content"`                     // +0x30
	Reply                            string                       `json:"reply"`                                 // +0x40
	ReplyRst                         string                       `json:"reply_rst"`                             // +0x50
	Status                           string                       `json:"status"`                                // +0x60
	SensitivePos                     string                       `json:"sensitive_pos"`                         // +0x70
	SensitiveWord                    string                       `json:"sensitive_word"`                        // +0x80
	SensitiveSuggest                 string                       `json:"sensitive_suggest"`                     // +0x90
	PromptTokens                     int                          `json:"prompt_tokens"`                         // +0xa0
	PromptCacheHitTokens             int                          `json:"prompt_cache_hit_tokens"`               // +0xa8
	PromptPrefixTokens               int                          `json:"prompt_prefix_tokens"`                  // +0xb0
	CompletionTokens                 int                          `json:"completion_tokens"`                     // +0xb8
	TotalTokens                      int                          `json:"total_tokens"`                          // +0xc0
	ApiKey                           string                       `json:"api_key"`                               // +0xc8
	RealModel                        string                       `json:"real_model"`                            // +0xd8
	Path                             string                       `json:"path"`                                  // +0xe8
	Model                            string                       `json:"model"`                                 // +0xf8
	Messages                         string                       `json:"messages"`                              // +0x108
	RequestId                        string                       `json:"request_id"`                            // +0x118
	TraceId                          string                       `json:"trace_id"`                              // +0x128
	Ip                               string                       `json:"ip"`                                    // +0x138
	Time                             string                       `json:"time"`                                  // +0x148
	User                             string                       `json:"user"`                                  // +0x158
	App                              string                       `json:"app"`                                   // +0x168
	ExternalApp                      string                       `json:"external_app"`                          // +0x178
	AppName                          string                       `json:"app_name"`                              // +0x188
	Location                         string                       `json:"location"`                              // +0x198
	Qid                              string                       `json:"qid"`                                   // +0x1a8
	Sid                              string                       `json:"sid"`                                   // +0x1b8
	RequestModel                     string                       `json:"request_model"`                         // +0x1c8
	PromptId                         string                       `json:"prompt_id"`                             // +0x1d8
	PromptTemplateParams             string                       `json:"prompt_template_params"`                // +0x1e8
	Org                              int                          `json:"org"`                                   // +0x1f8
	RealOrg                          int                          `json:"real_org"`                              // +0x200
	OrgId                            string                       `json:"org_id"`                                // +0x208
	PromptIdVersion                  string                       `json:"prompt_id_version"`                     // +0x218
	SensitiveInput                   string                       `json:"sensitive_input"`                       // +0x228
	SensitiveInputMask               string                       `json:"sensitive_input_mask"`                  // +0x238
	SensitiveStrategy                string                       `json:"sensitive_strategy"`                    // +0x248
	SensitiveLabel                   string                       `json:"sensitive_label"`                       // +0x258
	ContentSecurity                  *ContentSecurityTraceStruct  `json:"content_security,omitempty"`            // +0x268
	BehaviorSecurity                 *BehaviorSecurityTraceStruct `json:"behavior_security,omitempty"`           // +0x270
	Security                         *SecurityTraceStruct         `json:"security,omitempty"`                    // +0x278
	InterfaceFirstWordCost           int                          `json:"interface_first_word_cost"`             // +0x280
	WhitelistCost                    int                          `json:"whitelist_cost"`                        // +0x288
	ProcessPromptCost                int                          `json:"process_prompt_cost"`                   // +0x290
	ProcessWebSearchCost             int                          `json:"process_web_search_cost"`               // +0x298
	ProcessWebSearchIntentCost       int                          `json:"process_web_search_intent_cost"`        // +0x2a0
	ProcessWebSearchSplitWordCost    int                          `json:"process_web_search_split_word_cost"`    // +0x2a8
	ProcessWebSearchSearchCost       int                          `json:"process_web_search_search_cost"`        // +0x2b0
	ProcessRetrievalCost             int                          `json:"process_retrieval_cost"`                // +0x2b8
	ProcessWebSearchAndRetrievalCost int                          `json:"process_web_search_and_retrieval_cost"` // +0x2c0
	FreqLimitCost                    int                          `json:"freq_limit_cost"`                       // +0x2c8
	ModelRedirectCost                int                          `json:"model_redirect_cost"`                   // +0x2d0
	ParamValidateCost                int                          `json:"param_validate_cost"`                   // +0x2d8
	ModelDispatchCost                int                          `json:"model_dispatch_cost"`                   // +0x2e0
	PreReportCost                    int                          `json:"pre_report_cost"`                       // +0x2e8
	ReportCost                       int                          `json:"report_cost"`                           // +0x2f0
	VectorCost                       int                          `json:"vector_cost"`                           // +0x2f8
	SensitiveInputCost               int                          `json:"sensitive_input_cost"`                  // +0x300
	ModelFirstWordCost               int                          `json:"model_first_word_cost"`                 // +0x308
	ModelWordMaxIntervalCost         int                          `json:"model_word_max_interval_cost"`          // +0x310
	InterfaceCost                    int                          `json:"interface_cost"`                        // +0x318
	ModelCost                        int                          `json:"model_cost"`                            // +0x320
	WebSearchAutoIntent              string                       `json:"web_search_auto_intent"`                // +0x328
	WebSearchAutoIntentCategory      string                       `json:"web_search_auto_intent_category"`       // +0x338
	WebSearchSearchKeywords          string                       `json:"web_search_search_keywords"`            // +0x348
	InterfaceModelFirstWordCostDiff  int                          `json:"interface_model_first_word_cost_diff"`  // +0x358
	InterfaceModelCostDiff           int                          `json:"interface_model_cost_diff"`             // +0x360
	ReplyRstSource                   string                       `json:"reply_rst_source"`                      // +0x368
	HostName                         string                       `json:"host_name"`                             // +0x378
	ProxyModel                       string                       `json:"proxy_model"`                           // +0x388
	DemoteLevel                      int                          `json:"demote_level"`                          // +0x398
	IDC                              string                       `json:"idc"`                                   // +0x3a0
	ModelUsage                       float64                      `json:"model_usage"`                           // +0x3b0
	Stream                           bool                         `json:"stream"`                                // +0x3b8
	ContentFilter                    bool                         `json:"content_filter"`                        // +0x3b9
	HttpCode                         int                          `json:"http_code"`                             // +0x3c0
	GetModelParamCost                int                          `json:"get_model_param_cost"`                  // +0x3c8
	OutputDelayCost                  int                          `json:"output_delay_cost"`                     // +0x3d0
	ErrMsg                           string                       `json:"err_msg"`                               // +0x3d8
	ModelFirstWordCostPerKToken      int                          `json:"model_first_word_cost_per_k_token"`     // +0x3e8
	ModelCostPerToken                int                          `json:"model_cost_per_token"`                  // +0x3f0
	InferPodIp                       string                       `json:"infer_pod_ip"`                          // +0x3f8
	ThirdRisk                        bool                         `json:"third_risk"`                            // +0x408
	Id                               string                       `json:"id"`                                    // +0x410
	OccurTime                        int                          `json:"occur_time"`                            // +0x420
	HttpUrlPath                      string                       `json:"http_url_path"`                         // +0x428
	HttpRes                          string                       `json:"http_res"`                              // +0x438
	HttpReqHeader                    string                       `json:"http_req_header"`                       // +0x448
	HttpReq                          string                       `json:"http_req"`                              // +0x458
	HttpStatus                       int                          `json:"http_status"`                           // +0x468
	HttpContentType                  string                       `json:"http_content_type"`                     // +0x470
	HttpMethod                       string                       `json:"http_method"`                           // +0x480
	DstAddress                       string                       `json:"dst_address"`                           // +0x490
	DstPort                          string                       `json:"dst_port"`                              // +0x4a0
	SrcAddress                       string                       `json:"src_address"`                           // +0x4b0
	SrcPort                          string                       `json:"src_port"`                              // +0x4c0
	DomainName                       string                       `json:"domain_name"`                           // +0x4d0
	FlowReqSize                      int                          `json:"flow_req_size"`                         // +0x4e0
	FlowResSize                      int                          `json:"flow_res_size"`                         // +0x4e8
	CurrentRpm                       int                          `json:"current_rpm"`                           // +0x4f0
	CurrentTpm                       int                          `json:"current_tpm"`                           // +0x4f8
	FreqLimitRule                    string                       `json:"freq_limit_rule"`                       // +0x500
	FreqLimitRuleId                  string                       `json:"freq_limit_rule_id"`                    // +0x510
	FreqLimitHitMetrics              string                       `json:"freq_limit_hit_metrics"`                // +0x520
	SafetyModelPromptOversized       bool                         `json:"safety_model_prompt_oversized"`         // +0x530
}

// ReplyResponse — 应答响应（goresym VA 0xfee880；DWARF struct 0x174c8e，24B）。非本批 3 函数
// 触及面——由 GENERATED type:.eq（FUNC-0xd33a80，96B 槽位）佐证包内定义且被值比较；按包类型
// 面全量交付。
type ReplyResponse struct {
	Code    int    `json:"code"`    // +0x00
	Message string `json:"message"` // +0x08
}

// Reconstruction of FUNC-0xd31fa0 (P06-B20) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// param.go:182。安全审计轨迹构建（143 指令/522B body/544B 槽位；入边 chat_service @0xe19fe0 +
// router/middleware @0xe59d8e，DB 冻结调用图 DETERMINED）。源级结构 = 5 内联助手 4 调用点
// （call_line 184/185/186/193，DWARF 直证，见头注）；finalAction 为 DWARF 唯一存活局部名。
// 空 finalAction 早退返回 nil（0xd3206e TEST RBX,RBX → JZ 0xd32102 XOR EAX → RET 0xd32109）；
// FinalRiskLevel = 三级非零最小（minSecurityRiskLevel 内联 0xd3210a-0xd32137）。
func BuildSecurityTrace(content *ContentSecurityTraceStruct, behavior *BehaviorSecurityTraceStruct) *SecurityTraceStruct {
	var sens, pre, post string
	sens = securityAction(content)                                 // 内联 @call_line 184：TEST RAX,RAX @0xd31fb2；SensitiveSuggest +0x20/+0x28 @0xd31fb7/0xd31fbb
	pre = securityActionBehaviorItem(behavior, true)               // 内联 @call_line 185：[RBX]=PreTool @0xd31fcb；Action +0x0/+0x8 @0xd31fd3/0xd31fd6
	post = securityActionBehaviorItem(behavior, false)             // 内联 @call_line 186：[RBX+0x8]=PostTool @0xd3200c；0xd32015/0xd32018
	finalAction := selectSecurityAction([]string{sens, pre, post}) // [3]string 栈数组 @0xd3202c-0xd3205c；CALL 0xd321c0 @0xd32069
	if finalAction == "" {
		return nil // @0xd3206e TEST RBX（len）；JZ @0xd32071 → 0xd32102 XOR EAX；RET @0xd32109
	}
	t := new(SecurityTraceStruct)                                                                                                                                             // rtype 0xfee7e0 LEA @0xd32148 → newobject 0x412380 @0xd3214f
	t.FinalAction = finalAction                                                                                                                                               // +0x0/+0x8 写屏障 @0xd32154-0xd3217a
	t.FinalRiskLevel = minSecurityRiskLevel([]int{securityRiskLevel(content), securityRiskLevelBehaviorItem(behavior, true), securityRiskLevelBehaviorItem(behavior, false)}) // 内联 @call_line 193：levels[3] 栈数组 @0xd320eb-0xd320f5；content+0x30 @0xd32085；PreTool+0x38 @0xd320b0；PostTool+0x38 @0xd320d3；min 循环 0xd3210a-0xd32137
	return t                                                                                                                                                                  // +0x10 写 @0xd32182
}

// Reconstruction of FUNC-0xd321c0 (P06-B20) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// param.go:197。安全动作白名单匹配（99 指令/477B body/480B 槽位；入边 BuildSecurityTrace
// @0xd32069）。候选序=优先级序（外层候选循环先于内层 actions 循环，0xd322b3 CMP RDX,6 /
// 0xd32320 CMP RBX,R9）；归一后 memequal 判等（0xd32339 CALL normalize → 0xd32343 len CMP →
// 0xd32350 CALL memequal 0x407780）；六候选全不命中返回 ""（0xd322dc XOR EAX/EAX EBX）。
// 候选数组为函数局部字面量（勘误见头注；asm 每调用栈上物化 0xd32213-0xd32298）。
func selectSecurityAction(actions []string) string {
	candidates := [...]string{"REJECT", "BLOCK", "REVIEW", "DATAMASK", "OBSERVE", "PASS"} // ELF 直读 0x10f298c/0x10ef2d7/0x10f2992/0x10f5b6f/0x10f4262/0x10ea9fb
	for _, candidate := range candidates {                                                // 候选基 [RSP+0x48] @0xd322a0；步进 0x10 @0xd322a9；界 6 @0xd322b3；耗尽→"" @0xd322dc
		for _, action := range actions { // 步进 0x10 @0xd322e9；界 len(actions) @0xd32320 CMP RBX,R9
			if normalizeSecurityAction(action) == candidate { // CALL 0xd323a0 @0xd32339；len 等 @0xd32343；memequal @0xd32350
				return candidate // @0xd32362-0xd32374（命中返回候选原样大写形态）
			}
		}
	}
	return "" // @0xd322dc-0xd322e8
}

// DWARF 源级助手（本包 5 函数 DW_AT_inline=1、无 pclntab 符号/槽位——被
// BuildSecurityTrace/selectSecurityAction 调用点整体内联；abstract DIE 无 DW_AT_decl_file
// 属性，param.go 归属由内联副本 DW_AT_call_file=2（=param.go）间接支撑（复核 P3-2 口径）；
// 原行号 DWARF decl_line 直证，按源级结构落码、原行距不复原（复核 P3-1 口径——类型面占前部，
// 行号本不可复原；183 行无证据已见头注披露）。

// securityAction — param.go:209。内容安全动作读取：nil → ""；SensitiveSuggest @+0x20。
// 内联展开（call_line 184）：TEST RAX,RAX @0xd31fb2；MOV [RAX+0x20]/[RAX+0x28] @0xd31fb7/0xd31fbb。
func securityAction(content *ContentSecurityTraceStruct) string {
	if content == nil {
		return ""
	}
	return content.SensitiveSuggest
}

// securityActionBehaviorItem — param.go:216。行为安全动作读取：pre 分派 PreTool/PostTool。
// 内联展开（call_line 185/186）：pre 真 [RBX] @0xd31fcb、TEST RDI @0xd31fce、Action @0xd31fd3/0xd31fd6；
// pre 假 [RBX+0x8] @0xd3200c、TEST R9 @0xd32010、Action @0xd32015/0xd32018。
func securityActionBehaviorItem(behavior *BehaviorSecurityTraceStruct, pre bool) string {
	if behavior == nil {
		return ""
	}
	if pre {
		if behavior.PreTool == nil {
			return ""
		}
		return behavior.PreTool.Action
	}
	if behavior.PostTool == nil {
		return ""
	}
	return behavior.PostTool.Action
}

// securityRiskLevel — param.go:232。内容安全风险级读取：nil → 0；RiskLevel @+0x30。
// 内联展开（call_line 193）：TEST RCX,RCX @0xd32080；MOV [RCX+0x30] @0xd32085。
func securityRiskLevel(content *ContentSecurityTraceStruct) int {
	if content == nil {
		return 0
	}
	return content.RiskLevel
}

// securityRiskLevelBehaviorItem — param.go:239。行为安全风险级读取：pre 分派 PreTool/PostTool。
// 内联展开（call_line 193×2）：TEST RDX/TEST RDX @0xd320a6/0xd320c8；RiskLevel +0x38
// @0xd320b0（pre 真）/ @0xd320d3（pre 假）。
func securityRiskLevelBehaviorItem(behavior *BehaviorSecurityTraceStruct, pre bool) int {
	if behavior == nil {
		return 0
	}
	if pre {
		if behavior.PreTool == nil {
			return 0
		}
		return behavior.PreTool.RiskLevel
	}
	if behavior.PostTool == nil {
		return 0
	}
	return behavior.PostTool.RiskLevel
}

// minSecurityRiskLevel — param.go:255。非零最小值：0 值不参与（TEST RSI @0xd32120 → JNZ
// 0xd32123）；min==0 直取（TEST RDX @0xd3212a → JZ 0xd3212d）；min>level 取 level
// （CMP RDX,RSI @0xd3212f → JG 0xd32132）；全零得 0。minLevel/level 局部名 DWARF 直证。
func minSecurityRiskLevel(levels []int) int {
	minLevel := 0
	for _, level := range levels { // 界 3 @0xd32110 CMP RCX,3；元素 [RSP+RCX*8+0x28] @0xd32116
		if level == 0 {
			continue // @0xd32120 TEST RSI；JNZ @0xd32123
		}
		if minLevel == 0 || level < minLevel {
			minLevel = level // JZ @0xd3212d（min==0）或 JG @0xd32132（min>level）→ 环首 0xd3210d MOV RDX,RSI
		}
	}
	return minLevel
}

// Reconstruction of FUNC-0xd323a0 (P06-B20) — evidence: analysis.md (E1/E2/E3); R-state: R06
// param.go:268。动作串归一（17 指令/62B body/64B 槽位；入边 selectSecurityAction @0xd32339）。
// TrimSpace 先于 ToUpper（CALL 0x514780 @0xd323b3 → CALL 0x512c80 @0xd323b8，内层实参先求值
// 的调用序直证）。
func normalizeSecurityAction(action string) string {
	return strings.ToUpper(strings.TrimSpace(action))
}
