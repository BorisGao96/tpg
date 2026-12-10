// Reconstruction of app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
// — B40 W6 前置追加（MOD-033 巨核批增量面，新文件追加，既有 types.go/types_chat_forward.go/
// types_test.go 零字节改动）。
//
// types_chat_forward.go 头注披露的「余下 5 范围外类型」中本批（chat_service W6b
// processMain/processMainNotStream tool_calls 审计面）消费的两型落码。goresym Types
// 表 Reconstructed 全量直证（runtime 类型描述符记载，非推断），json tag 原文照录：
//
//	OpenaiMessageFunctionCall 0xfee420（32B 双 string）
//	OpenaiMessageToolCalls    0x10420e0（Function 32B + Id 16B + Index 8B + Type 16B = 72B；
//	                          字段序 = goresym 内存序 = 声明序）
//
// 消费坐标（P06-B13 FUNC-0xe07040 asm）：
//   - 流式增量累积：Choices[0].Delta.ToolCalls（Message.ToolCalls json.RawMessage @+0x48）
//     json.Unmarshal 进 []OpenaiMessageToolCalls（newobject 切片型 @0xe07df1+Unmarshal
//     @0xe07e28），逐 tc.Index mapaccess2/mapassign_fast64 累积 chat_service.toolCallAccum；
//   - 终态 drain：按 key 升序（for i:=0;i<len(accumMap);i++）回装 []OpenaiMessageToolCalls
//     （makeslice @0xe0be80+growslice @0xe0c033+字段逐槽回写 0xe0c0xx）后 json.Marshal。
//   - 非流式整体审计：Choices[0].Message.ToolCalls（RawMessage）原样入 assistantMsg.ToolCalls
//     （FUNC-0xe0d540 @0xe0dxxx 模板槽 +0x48）。
//
// R-state：R06（类型面；消费方 processMain/processMainNotStream 见 chat_service W6b）。
//
// §12 注记：本文件不含凭据/内网地址。
package openai_model_entity

// OpenaiMessageFunctionCall — 工具调用函数名/增量参数（goresym Types VA 0xfee420/32B；
// 字段序/tag 原文直证）。OpenaiMessageToolCalls.Function 元素类型。
type OpenaiMessageFunctionCall struct {
	Name      string `json:"name,omitempty"`      // +0x00
	Arguments string `json:"arguments,omitempty"` // +0x10（流式分片逐步 WriteString 累积）
}

// OpenaiMessageToolCalls — 工具调用单项（goresym Types VA 0x10420e0/72B；字段序/tag 原文
// 直证）。流式侧 OpenaiMessage.ToolCalls 分片 Unmarshal 目标与非流式侧整体审计载荷元素。
type OpenaiMessageToolCalls struct {
	Function OpenaiMessageFunctionCall `json:"function"` // +0x00（32B 值结构）
	Id       string                    `json:"id"`       // +0x20
	Index    int                       `json:"index"`    // +0x30（accumMap 键）
	Type     string                    `json:"type"`     // +0x38
}
