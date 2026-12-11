// Reconstruction of app/internal/web/repository/api_repo/openai_tokenize_repo/openai_tokenize_entity
// （P07-B41 实施轮：类型面 2 类型，goresym Types 全量直证——字段序/json tag 同源）。
//
// §12 注记：本文件不含凭据/内网地址。
package openai_tokenize_entity

import "encoding/json"

// OpenaiTokenizeParams — token 计数请求体（goresym Types：Messages RawMessage/Text/Mode/
// TokenModel 四字段 tag 同源直证；GetResult 按 source=="messages" 分支填 Messages 或 Text，
// modelType 落 TokenModel——FUNC-0xd40c00 convT 0xd40f60 装箱面）。
type OpenaiTokenizeParams struct {
	Messages   json.RawMessage `json:"messages"`
	Text       string          `json:"text"`
	Mode       string          `json:"mode"`
	TokenModel string          `json:"token_model"`
}

// OpenaiTokenizeResponse — token 计数响应（goresym Types；GetResult 取 TokenNum 返回）。
type OpenaiTokenizeResponse struct {
	TokenModel string `json:"token_model"`
	TokenNum   int    `json:"token_num"`
}
