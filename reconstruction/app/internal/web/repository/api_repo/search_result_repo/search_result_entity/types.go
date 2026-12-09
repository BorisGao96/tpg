// Reconstruction of app/internal/web/repository/api_repo/search_result_repo/search_result_entity
// — B40 前置类型面（P07-B40 实施轮；仅 Repo 接口签名所需类型，受控前置面）。
//
// 本包实现体属后续批次；本文件只交付接口签名触达的类型，字段面 goresym 直证零推断：
//
//	SearchResultRst  32B  goresym Types VA 0xff39c0（2 字段 Url/Content，
//	                      json tag goresym Reconstructed 直证）
//
// 语义依据：analysis/disassembly/goresym_app_full.json Types 面 +
// search_result_repo.Repo 接口（VA 0xfbb060）签名引用。
//
// §12 注记：本文件不含凭据/内网地址。
package search_result_entity

// SearchResultRst — 搜索结果条目（goresym Types VA 0xff39c0；32B 双 string）。
type SearchResultRst struct {
	Url     string `json:"url"`     // +0x00
	Content string `json:"content"` // +0x10
}
