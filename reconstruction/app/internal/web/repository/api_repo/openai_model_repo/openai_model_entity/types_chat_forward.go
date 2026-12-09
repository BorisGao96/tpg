// Reconstruction of app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
// — B40 前置追加（MOD-037 增量面，新文件追加，既有 types.go/types_test.go 零字节改动）。
//
// B36 交付轮披露的「7 范围外类型（chat_service 消费）留消费批」中本批消费的两型落码：
// CompletionsParam.StreamOptions / CompletionsEvaluateParam.Messages（chat_service.Service
// 接口签名面）触达。DWARF typedef 全路径直证，非推断：
//
//	MessageForEvaluate  32B  goresym Types VA 0xfee2e0（DWARF 0xfee2e0 同一描述符；
//	                          2 字段 SenderType/Text，json tag goresym 直证）
//	StreamOptions        1B  goresym Types VA 0xfc7620（1 字段 IncludeUsage，
//	                          json tag + enums/default 注记串 goresym 直证）
//
// 余下 5 范围外类型（OpenaiForEvalResponse/OpenaiMessageFunctionCall/OpenaiMessageToolCalls
// 等）仍留各消费批，不在本面。
//
// §12 注记：本文件不含凭据/内网地址。
package openai_model_entity

// MessageForEvaluate — 评测消息对（goresym Types VA 0xfee2e0；32B，双 string 字段）。
// CompletionsEvaluateParam.Messages 元素类型（chat_service.Service 接口签名消费）。
type MessageForEvaluate struct {
	SenderType string `json:"sender_type" binding:"required"` // +0x00
	Text       string `json:"text" binding:"required"`        // +0x10
}

// StreamOptions — 流式选项（goresym Types VA 0xfc7620；1B 单 bool 字段）。
// CompletionsParam.StreamOptions 元素类型（chat_service.Service 接口签名消费）。
type StreamOptions struct {
	IncludeUsage bool `json:"include_usage" enums:"false,true" default:"false"` // +0x00
}
