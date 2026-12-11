// Reconstruction of app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity
// （P07-B41 实施轮：类型面 4 类型，goresym Types 全量直证——字段序/json tag 同源；报告
// 伪码 "Input/TokenType" 系 DWARF 局部名简写，运行时类型表字段名 Text/Model/Message 为
// 权威（so_model B36 goresym-authoritative 先例），偏移逐槽吻合：Params 32B 双 string、
// 360Params 40B=RawMessage24+string16、Response TokenNum @+0x28、360Response 16B 双 int）。
//
// §12 注记：本文件不含凭据/内网地址。
package so_model_tokenize_entity

import "encoding/json"

// SoModelTokenizeParams — so_model 分词计数请求体（goresym Types；GetResult 填 Text=input/
// Model=tokenType，FUNC-0xd54ae0 溢出槽 0x260/0x270 双 string 布局吻合）。
type SoModelTokenizeParams struct {
	Text  string `json:"text"`
	Model string `json:"model"`
}

// SoModelTokenizeResponse — so_model 分词计数响应（goresym Types；TokenNum @+0x28 与
// FUNC-0xd54ae0 0xd555c9 MOV RAX,[RAX+0x28] 提取点吻合）。
type SoModelTokenizeResponse struct {
	Msg      string `json:"msg"`
	TokenIds []int  `json:"token_ids"`
	TokenNum int    `json:"token_num"`
}

// SoModelTokenize360Params — 360 通道分词计数请求体（goresym Types；GetResultTokenize360
// 填 Message=text（RawMessage 原样）/Model=tokenType，40B=24+16 布局吻合）。
type SoModelTokenize360Params struct {
	Message json.RawMessage `json:"message,omitempty"`
	Model   string          `json:"model"`
}

// SoModelTokenize360Response — 360 通道分词计数响应（goresym Types；InputTokenNum @+0/
// InputTokenNumOrg @+8 与 FUNC-0xd556e0 0xd5624c/0xd56209 提取点吻合）。
type SoModelTokenize360Response struct {
	InputTokenNum    int `json:"input_token_num"`
	InputTokenNumOrg int `json:"input_token_num_org"`
}
