// Reconstruction of app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
// — B40 W8 增量面（新文件追加，既有 types.go/types_chat_forward.go/types_test.go 零字节改动）。
//
// B36 交付轮披露的「7 范围外类型（chat_service 消费）留消费批」中 W8 消费的三型落码
// （B40 首波已消费 MessageForEvaluate/StreamOptions，见 types_chat_forward.go）：
//
//	OpenaiForEvaluateResponse        88B  goresym Types VA 0x1056140；DWARF struct DIE 0x1a2c7a
//	                                      byte_size 88，Content@0/Reply@16/Choices@32/
//	                                      Status@56/Reason@72 逐项直证
//	OpenaiForEvaluateResponseChoices 32B  goresym Types VA 0xfee380（Types 表同 VA 重复收录
//	                                      多行、单描述符）；DWARF struct DIE 0x16c763
//	                                      byte_size 32，Delta@0/FinishReason@16
//	OpenaiForEvalResponse            72B  goresym Types VA 0x1042020；DWARF struct DIE 0x1a3083
//	                                      byte_size 72，Content@0/Choices@16/Status@40/
//	                                      Reason@56（无 Reply 字段——与 Evaluate 变体差集）
//
// 字段名/JSON tag：goresym Reconstructed 全量直证（runtime 类型描述符）；尺寸/偏移：DWARF
// 结构 DIE 直读，二者互证一致。消费面：chat_service 评测分发族（W8：评测编排核构造/
// Marshal/Unmarshal 目标）。
//
// §12 注记：本文件不含凭据/内网地址。
package openai_model_entity

// OpenaiForEvaluateResponse — 评测响应信封（goresym VA 0x1056140；DWARF 0x1a2c7a，88B）。
type OpenaiForEvaluateResponse struct {
	Content string                             `json:"content"` // +0x00
	Reply   string                             `json:"reply"`   // +0x10
	Choices []OpenaiForEvaluateResponseChoices `json:"choices"` // +0x20
	Status  string                             `json:"status"`  // +0x38
	Reason  string                             `json:"reason"`  // +0x48
}

// OpenaiForEvaluateResponseChoices — 评测响应选项（goresym VA 0xfee380；DWARF 0x16c763，32B）。
type OpenaiForEvaluateResponseChoices struct {
	Delta        string `json:"delta"`         // +0x00
	FinishReason string `json:"finish_reason"` // +0x10
}

// OpenaiForEvalResponse — Eval 变体响应信封（goresym VA 0x1042020；DWARF 0x1a3083，72B；
// 与 OpenaiForEvaluateResponse 差集 = 无 Reply 字段）。
type OpenaiForEvalResponse struct {
	Content string                             `json:"content"` // +0x00
	Choices []OpenaiForEvaluateResponseChoices `json:"choices"` // +0x10
	Status  string                             `json:"status"`  // +0x28
	Reason  string                             `json:"reason"`  // +0x38
}
