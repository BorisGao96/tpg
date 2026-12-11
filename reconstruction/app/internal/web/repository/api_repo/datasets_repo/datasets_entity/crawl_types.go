// Reconstruction of app/internal/web/repository/api_repo/datasets_repo/datasets_entity
// Crawl 类型族增补 — P07-B41 实施轮（新文件；B40 前置面 types.go 零字节改动纪律下，
// Crawl 链路类型独立落档）。
//
// 字段面 goresym 直证零推断（json tag 为 goresym Reconstructed 记载；字段偏移注释 =
// FUNC-0xd27d80 报告 ELF 字段表直证：CrawlParam 40B（Url@0/Timeout@16/Source@24）、
// CrawlResponse 32B（Name@0/Content@16））：
//
//	CrawlParam     goresym Types VA 0x100fca0
//	CrawlResponse  goresym Types VA 0xfeed80
//
// §12 注记：本文件不含凭据/内网地址。
package datasets_entity

// CrawlParam — 网页抓取入参（VA 0x100fca0；40B）。Timeout 常量 0x278d00=2591488 由
// Crawl 调用点装配（FUNC-0xd27d80 @0xd27e0a），单位语义二进制不可判（报告未决）。
type CrawlParam struct {
	Url     string `json:"url"`     // +0x00
	Timeout int    `json:"timeout"` // +0x10
	Source  string `json:"source"`  // +0x18
}

// CrawlResponse — 网页抓取响应（VA 0xfeed80；32B）。
type CrawlResponse struct {
	Name    string `json:"name"`    // +0x00（解析后未消费——asm 仅读 Content）
	Content string `json:"content"` // +0x10
}
