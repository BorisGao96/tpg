// Reconstruction of app/internal/web/service/assistants_service/entity — param.go 类型面
// （P07-B44 param_validate 第二波随批：assistant/thread/run 族 9 参数结构体，check 核心
// 绑定目标。本包原文件无独立业务函数符号（仅 entity.init），函数分母不含本包；类型面随
// 中间件第二波核心落码交付。
//
// 双源结构核对（ModerationsParam 教训路线，零 JSON tag 新定）：
//
//	① GoReSym Types VA 直证（analysis/disassembly/goresym_app_full.json，Reconstructed
//	   字段级记录含 json/binding tag，逐字段逐 tag 原样转录）：
//	   CreateAssistantParam 0x1068620 / CreateMessageParam 0xfeec40 / CreateRunParam
//	   0x1074420 / CreateThreadAndRunParam 0x107f280 / CreateThreadParam 0xfc78a0 /
//	   ListAssistantsParam 0x1042860 / ListMessagesParam 0x1056a00 / ListRunsParam
//	   0x1042920 / ModifyAssistantParam 0x1068720。
//	② Ghidra DWARF 型名直证（各核心 function_reports pseudocode_ghidra.c 变量声明段，
//	   完整路径 app/internal/web/service/assistants_service/entity.XxxParam）。
//
// 字段尺寸与核心 asm 槽位互证（newobject/duffcopy/duffzero 排布，见各核心头注）：
//
//	CreateAssistantParam 56B / CreateMessageParam 32B / CreateRunParam 72B /
//	CreateThreadAndRunParam 96B / CreateThreadParam 24B / ListAssistantsParam 56B /
//	ListMessagesParam 72B / ListRunsParam 56B / ModifyAssistantParam 56B。
//
// CreateThreadParam.Messages 为值元素切片 []CreateMessageParam（GoReSym Slice 0xf2cec0
// `[]entity.CreateMessageParam` 直证；B10 报告 FUNC-0xe81de0 的 `[]*CreateMessageParam`
// 记法与 Types 记录冲突，以 Types + 核心循环步长 asm 复核为准——元素 16B 值拷贝）。
//
// §12 注记：本文件不含凭据/内网地址。
package entity

// CreateMessageParam — 0xfeec40（32B；Role/Content 双 string，绑定层双 required）。
type CreateMessageParam struct {
	Role    string `json:"role" binding:"required"`    // +0x00
	Content string `json:"content" binding:"required"` // +0x10
}

// CreateThreadParam — 0xfc78a0（24B；单字段 Messages 值元素切片）。
type CreateThreadParam struct {
	Messages []CreateMessageParam `json:"messages"` // +0x00（Slice 0xf2cec0）
}

// CreateAssistantParam — 0x1068620（56B；Model 绑定 required + 五可选指针字段）。
type CreateAssistantParam struct {
	Model        string   `json:"model" binding:"required"` // +0x00
	Name         *string  `json:"name"`                     // +0x10
	Description  *string  `json:"description"`              // +0x18
	Instructions *string  `json:"instructions"`             // +0x20
	Temperature  *float64 `json:"temperature"`              // +0x28
	TopP         *float64 `json:"top_p"`                    // +0x30
}

// ModifyAssistantParam — 0x1068720（56B；与 CreateAssistantParam 同排布，Model 无 required）。
type ModifyAssistantParam struct {
	Model        string   `json:"model"`        // +0x00
	Name         *string  `json:"name"`         // +0x10
	Description  *string  `json:"description"`  // +0x18
	Instructions *string  `json:"instructions"` // +0x20
	Temperature  *float64 `json:"temperature"`  // +0x28
	TopP         *float64 `json:"top_p"`        // +0x30
}

// CreateRunParam — 0x1074420（72B；AssistantId 绑定 required + Model/五可选指针；
// asm 入参占 72B 栈、9 寄存器值回传双证 @FUNC-0xe84940）。
type CreateRunParam struct {
	AssistantId   string   `json:"assistant_id" binding:"required"` // +0x00
	Model         string   `json:"model"`                           // +0x10
	Instructions  *string  `json:"instructions"`                    // +0x20
	Temperature   *float64 `json:"temperature"`                     // +0x28
	TopP          *float64 `json:"top_p"`                           // +0x30
	ContentFilter *bool    `json:"content_filter"`                  // +0x38
	Stream        *bool    `json:"stream"`                          // +0x40
}

// CreateThreadAndRunParam — 0x107f280（96B；CreateRunParam + Thread 内嵌值字段）。
type CreateThreadAndRunParam struct {
	AssistantId   string            `json:"assistant_id" binding:"required"` // +0x00
	Thread        CreateThreadParam `json:"thread"`                          // +0x10
	Model         string            `json:"model"`                           // +0x28
	Instructions  *string           `json:"instructions"`                    // +0x38
	Temperature   *float64          `json:"temperature"`                     // +0x40
	TopP          *float64          `json:"top_p"`                           // +0x48
	ContentFilter *bool             `json:"content_filter"`                  // +0x50
	Stream        *bool             `json:"stream"`                          // +0x58
}

// ListAssistantsParam — 0x1042860（56B；limit/order/after/before，GET 查询 form 双 tag）。
type ListAssistantsParam struct {
	Limit  int    `form:"limit" json:"limit"`   // +0x00
	Order  string `form:"order" json:"order"`   // +0x08
	After  string `form:"after" json:"after"`   // +0x18
	Before string `form:"before" json:"before"` // +0x28
}

// ListRunsParam — 0x1042920（56B；与 ListAssistantsParam 同排布）。
type ListRunsParam struct {
	Limit  int    `form:"limit" json:"limit"`   // +0x00
	Order  string `form:"order" json:"order"`   // +0x08
	After  string `form:"after" json:"after"`   // +0x18
	Before string `form:"before" json:"before"` // +0x28
}

// ListMessagesParam — 0x1056a00（72B；List 族 + RunId 第五字段）。
type ListMessagesParam struct {
	Limit  int    `form:"limit" json:"limit"`   // +0x00
	Order  string `form:"order" json:"order"`   // +0x08
	After  string `form:"after" json:"after"`   // +0x18
	Before string `form:"before" json:"before"` // +0x28
	RunId  string `form:"run_id" json:"run_id"` // +0x38
}
