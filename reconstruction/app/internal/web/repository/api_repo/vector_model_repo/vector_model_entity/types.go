// Reconstruction of app/internal/web/repository/api_repo/vector_model_repo/vector_model_entity
// — B40 前置类型面（P07-B40 实施轮；仅 Repo 接口签名所需类型，受控前置面）。
//
// 本包实现体属后续批次；本文件只交付接口签名触达的类型族（5 类型），字段面 goresym 直证
// 零推断（json tag 为 goresym Reconstructed 记载、非推断；字段偏移注释按 Go 对齐规则
// 推排，非 goresym 直接记载——实现批以 DWARF offset 复核）：
//
//	VectorModelResponse         goresym Types VA 0xfcffa0
//	VectorModelResult           VA 0x10776c0
//	VectorModelMetaData         VA 0xfcff20
//	VectorModelResultAction     VA 0x106ae20
//	VectorModelResultEvidence   VA 0x10921a0
//
// 语义依据：analysis/disassembly/goresym_app_full.json Types 面 +
// vector_model_repo.Repo 接口（VA 0xfbc460）签名引用。
//
// §12 注记：本文件不含凭据/内网地址。
package vector_model_entity

// VectorModelResponse — 向量检索响应（goresym Types VA 0xfcffa0；Result 单切片字段）。
type VectorModelResponse struct {
	Result []VectorModelResult `json:"result"` // +0x00
}

// VectorModelResult — 单条检索结果（VA 0x10776c0）。
type VectorModelResult struct {
	Content  string                    `json:"content"`   // +0x00
	Score    float64                   `json:"score"`     // +0x10
	Title    string                    `json:"title"`     // +0x18
	Url      string                    `json:"url"`       // +0x28
	MetaData VectorModelMetaData       `json:"meta_data"` // +0x38
	Action   VectorModelResultAction   `json:"action"`    // +0x48
	Evidence VectorModelResultEvidence `json:"evidence"`  // +0xa0
}

// VectorModelMetaData — 元数据（VA 0xfcff20；单 Skill 字段）。
type VectorModelMetaData struct {
	Skill string `json:"skill"` // +0x00
}

// VectorModelResultAction — 动作（VA 0x106ae20）。
type VectorModelResultAction struct {
	ActionType       string `json:"action_type"`        // +0x00
	Level            int    `json:"level"`              // +0x10
	AnswerContent    string `json:"answer_content"`     // +0x18
	Content          string `json:"content"`            // +0x28
	TplSystemContent string `json:"tpl_system_content"` // +0x38
	TplUserContent   string `json:"tpl_user_content"`   // +0x48
}

// VectorModelResultEvidence — 证据（VA 0x10921a0）。
type VectorModelResultEvidence struct {
	Content  string                 `json:"content"`   // +0x00
	Id       string                 `json:"id"`        // +0x10
	IndexId  string                 `json:"index_id"`  // +0x20
	MetaData map[string]interface{} `json:"meta_data"` // +0x30
	Score    float64                `json:"score"`     // +0x38
	SoftDel  bool                   `json:"soft_del"`  // +0x40
	Source   string                 `json:"source"`    // +0x48
	TagList  []string               `json:"tag_list"`  // +0x58
	Title    string                 `json:"title"`     // +0x70
	Url      string                 `json:"url"`       // +0x80
}
