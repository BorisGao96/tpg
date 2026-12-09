// Reconstruction of app/internal/web/repository/api_repo/datasets_repo/datasets_entity
// — B40 前置类型面（P07-B40 实施轮；仅 Repo 接口签名所需类型族，受控前置面）。
//
// 本包实现体属后续批次；本文件只交付 datasets_repo.Repo 接口（goresym VA 0xfd4660）
// 签名触达的类型族（11 类型），字段面 goresym 直证零推断（json tag 为 goresym
// Reconstructed 记载；字段偏移注释=ELF runtime type descriptor 直读复核
// （structType.fields offset 逐字段，R5J 复核轮勘误修正——初版按 Go 对齐规则推排
// 嵌套结构尺寸低估致 3 处算术错，见各字段勘误随行注记）：
//
//	BatchInsertParam               VA 0xfc7920    BatchInsertResponse        VA 0xfc79a0
//	BatchInsertParamSegments       VA 0x100fb20   BatchInsertResponseSegments VA 0x100fbe0
//	SearchParam                    VA 0x1042c20   SearchResponse             VA 0xfc7aa0
//	SearchParamRetrievalModel      VA 0x1068a20   SearchResponseRecords      VA 0x100fd60
//	RetrievalModelReranking        VA 0xfeee20
//	SearchRecordsSegment           VA 0x1056bc0   SearchRecordsSegmentDocument VA 0xfc7a20
//
// §12 注记：本文件不含凭据/内网地址。
package datasets_entity

// BatchInsertParam — 批量插入入参（VA 0xfc7920）。
type BatchInsertParam struct {
	Segments []BatchInsertParamSegments `json:"segments"` // +0x00
}

// BatchInsertParamSegments — 插入分片（VA 0x100fb20）。
type BatchInsertParamSegments struct {
	Content string `json:"content"` // +0x00
	Answer  string `json:"answer"`  // +0x10
	Expires string `json:"expires"` // +0x20
}

// BatchInsertResponse — 批量插入响应（VA 0xfc79a0）。
type BatchInsertResponse struct {
	Segments []BatchInsertResponseSegments `json:"segments"` // +0x00
}

// BatchInsertResponseSegments — 插入响应分片（VA 0x100fbe0）。
type BatchInsertResponseSegments struct {
	Content   string `json:"content"`    // +0x00
	Answer    string `json:"answer"`     // +0x10
	SegmentId string `json:"segment_id"` // +0x20
}

// SearchParam — 检索入参（VA 0x1042c20；runtime type 直读 size=144）。
type SearchParam struct {
	Query          string                    `json:"query"`           // +0x00
	DatasetIds     []string                  `json:"dataset_ids"`     // +0x10
	DocIds         []string                  `json:"doc_ids"`         // +0x28（初版 +0x30 系 RetrievalModel 尺寸低估连带——勘误）
	RetrievalModel SearchParamRetrievalModel `json:"retrieval_model"` // +0x40（size=80；初版 +0x50 勘误）
}

// SearchParamRetrievalModel — 检索模型参数（VA 0x1068a20；runtime type 直读 size=80）。
type SearchParamRetrievalModel struct {
	SearchMethod         string                  `json:"search_method"`          // +0x00
	RerankingEnable      bool                    `json:"reranking_enable"`       // +0x10
	RerankingModel       RetrievalModelReranking `json:"reranking_model"`        // +0x18（size=32；初版按 16B 低估——勘误根因）
	TopK                 int                     `json:"top_k"`                  // +0x38（初版 +0x28 勘误）
	ScoreThresholdEnable bool                    `json:"score_threshold_enable"` // +0x40（初版 +0x30 勘误）
	ScoreThreshold       float64                 `json:"score_threshold"`        // +0x48（初版 +0x38 勘误）
}

// RetrievalModelReranking — 重排模型（VA 0xfeee20；runtime type 直读 size=32）。
type RetrievalModelReranking struct {
	RerankingProviderName string `json:"reranking_provider_name"` // +0x00
	RerankingModelName    string `json:"reranking_model_name"`    // +0x10
}

// SearchResponse — 检索响应（VA 0xfc7aa0）。
type SearchResponse struct {
	Records []SearchResponseRecords `json:"records"` // +0x00
}

// SearchResponseRecords — 检索记录（VA 0x100fd60；runtime type 直读 size=104）。
type SearchResponseRecords struct {
	Segment    SearchRecordsSegment `json:"segment"`     // +0x00（size=80）
	Score      float64              `json:"score"`       // +0x50（初版 +0x90 勘误）
	ActionType string               `json:"action_type"` // +0x58（初版 +0x98 勘误）
}

// SearchRecordsSegment — 检索分片（VA 0x1056bc0）。
type SearchRecordsSegment struct {
	Content    string                       `json:"content"`     // +0x00
	Answer     string                       `json:"answer"`      // +0x10
	DatasetId  string                       `json:"dataset_id"`  // +0x20
	DocumentId string                       `json:"document_id"` // +0x30
	Document   SearchRecordsSegmentDocument `json:"document"`    // +0x40
}

// SearchRecordsSegmentDocument — 分片所属文档（VA 0xfc7a20）。
type SearchRecordsSegmentDocument struct {
	Name string `json:"name"` // +0x00
}
