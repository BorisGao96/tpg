// Reconstruction of app/internal/web/repository/api_repo/browser_result_repo/browser_result_entity
// — P07-B41 实施轮（B41 repos 残量收尾批）。
//
// 类型族（4 类型），字段面 goresym 直证零推断（json tag 为 goresym Reconstructed 记载；
// 字段偏移注释 = ELF runtime type descriptor 直读复核，FUNC-0xe42180/FUNC-0xe42b60 报告
// 字段表直证：BrowserResponse 40B（Data@0 32B + Status int@32）、BrowserTrimHtmlResponse
// 16B（Values@0））：
//
//	BrowserResponse          goresym Types VA 0xfeeec0 邻域（*BrowserResponse 0xf1dda0）
//	BrowserResultData        32B 双 string
//	BrowserTrimHtmlResponse  16B（*指针 0xf1de20）
//	BrowserTrimHtmlValues    单 string
//
// 语义依据：analysis/disassembly/goresym_app_full.json Types 面 +
// browser_result_repo.Repo 接口签名引用。
//
// §12 注记：本文件不含凭据/内网地址。
package browser_result_entity

// BrowserResponse — 浏览器结果响应（goresym Types 直证 40B：Data@0/Status@32）。
type BrowserResponse struct {
	Data   BrowserResultData `json:"data"`   // +0x00（32B）
	Status int               `json:"status"` // +0x20
}

// BrowserResultData — 浏览器结果数据（32B 双 string）。
type BrowserResultData struct {
	Html string `json:"html"` // +0x00
	Url  string `json:"url"`  // +0x10
}

// BrowserTrimHtmlResponse — 主块提取响应（16B）。
type BrowserTrimHtmlResponse struct {
	Values BrowserTrimHtmlValues `json:"values"` // +0x00
}

// BrowserTrimHtmlValues — 主块载荷（单 string，base64+zlib 双重编码）。
type BrowserTrimHtmlValues struct {
	Mainblock string `json:"mainblock"` // +0x00
}
