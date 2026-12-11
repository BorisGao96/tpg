// Reconstruction of app/internal/web/repository/api_repo/search_result_repo/search_result_entity
// 响应类型族增补 — P07-B41 实施轮（新文件；B40 前置面 types.go 零字节改动纪律下独立落档）。
//
// 字段面 goresym 直证零推断（json tag 为 goresym Reconstructed 记载；SearchResultOutput
// 112B 7×string = FUNC-0xd448c0 报告 duffcopy 0x4746de 逐指令实测）：
//
//	SearchResultResponse  goresym Types VA 0xfcd220
//	SearchResultData      （Data 字段类型）
//	SearchResultOutput    112B（Url@0/Title@0x10/Summary@0x20/SummaryLarge@0x30/
//	                      Content@0x40/From@0x50/Type@0x60）
//
// §12 注记：本文件不含凭据/内网地址。
package search_result_entity

// SearchResultResponse — 搜索响应载体（VA 0xfcd220）。
type SearchResultResponse struct {
	Data SearchResultData `json:"data"` // +0x00
}

// SearchResultData — 搜索数据（双结果集）。
type SearchResultData struct {
	OutputResults []SearchResultOutput `json:"output_results"` // +0x00
	OneboxResults []SearchResultOutput `json:"onebox_results"` // +0x18（Onebox 覆盖判定集）
}

// SearchResultOutput — 单条搜索结果（112B 7×string；Type 为 Onebox 判定键）。
type SearchResultOutput struct {
	Url          string `json:"url"`           // +0x00
	Title        string `json:"title"`         // +0x10
	Summary      string `json:"summary"`       // +0x20
	SummaryLarge string `json:"summary_large"` // +0x30
	Content      string `json:"content"`       // +0x40
	From         string `json:"from"`          // +0x50
	Type         string `json:"type"`          // +0x60
}
