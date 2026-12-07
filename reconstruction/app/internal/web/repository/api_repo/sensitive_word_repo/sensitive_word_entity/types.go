// Reconstruction of app/internal/web/repository/api_repo/sensitive_word_repo/sensitive_word_entity
// — MOD-028 实体面（P07-B35 实施轮）：sensitive_word_repo 19 业务函数签名/行为直接触及的
// 请求/响应实体类型（getApiResult 的 []SensitiveWordResponse 与 GetAiCloudImageResult 的
// RespImageFormat 及其传递字段链），零占位全字段重建。
//
// 依据与口径：
//   - 字段表/JSON tag：goresym Types Reconstructed 全量直证（runtime 类型描述符记载，非推断）：
//     SensitiveWordResponse @0x105af20 / RespImageFormat @0x1018ca0(232B) /
//     ImageVerifyResponse @0x1046b20(208B) / ImageVerifyResponseBody @0x109a420(176B) /
//     ImageVerifyModelResponse @0x108ab00；包路径以 DWARF 类型名全路径
//     app/internal/web/repository/api_repo/sensitive_word_repo/sensitive_word_entity.*（readelf
//     debug_info 直读）与 nm type:.eq 符号路径双证。
//   - 尺寸交叉核对：RespImageFormat 232B = 8+16+208（duffzero 272B 栈桶 + newobject 232B E5
//     实测，FUNC-0xd4dd20）；字段偏移 Image(+0x20)/SuggestSummary(+0x30)/SuggestSuggestModelDesc(+0x60)——DWARF 复核勘误（原注 48/64/112 系陈旧错位）
//     与 GetAiCloudImageResult asm 字段取值链吻合。
//   - 文件命名：DWARF structure_type 不携带 decl_file（abbrev 直证，B34 types.go 同口径），
//     本文件名为受控重建命名，若 P08/P09 给出原文件名则更名迁移，仅动文件名不改语义。
//   - GENERATED type:.eq.sensitive_word_entity.ImageVerifyModelResponse（@0xd45840，nm 直证）
//     沿先例不入业务分母、不落源码；其存在佐证该结构为可比较类型（interface{} 字段在
//     runtime 等值比较语义内）。
//   - R-state：R06（类型面；消费方 getApiResult/GetAiCloudImageResult 见 ../repo_result.go）。
//
// §12 注记：本文件不含凭据/内网地址。
package sensitive_word_entity

// SensitiveWordResponse — SO 敏感词 Match 接口数组元素（goresym VA 0x105af20；getApiResult
// json.Unmarshal 目标元素，Action/HitWord 为分派消费字段）。
type SensitiveWordResponse struct {
	Query         string `json:"query"`           // +0x00
	Action        int    `json:"action"`          // +0x10（getApiResult 分派：0/100/1/其余）
	HitWord       string `json:"hit_word"`        // +0x18
	AiBlackStatus int    `json:"ai_black_status"` // +0x28
	SoBlackList   []int  `json:"so_black_list"`   // +0x30
}

// ImageVerifyModelResponse — AI 云图片校验单项模型结果（goresym VA 0x108ab00；
// type:.eq 0xd45840 佐证可比较）。
type ImageVerifyModelResponse struct {
	Errno         int         `json:"errno"`          // +0x00
	Errmsg        string      `json:"errmsg"`         // +0x08
	BusinessModel string      `json:"business_model"` // +0x18
	Suggest       string      `json:"suggest"`        // +0x28
	SuggestDesc   string      `json:"suggest_desc"`   // +0x38
	Score         float64     `json:"score"`          // +0x48
	Label         string      `json:"label"`          // +0x50
	LabelDesc     string      `json:"label_desc"`     // +0x60
	SecondLabels  interface{} `json:"second_labels"`  // +0x70
}

// ImageVerifyResponseBody — AI 云图片校验 body（goresym VA 0x109a420/176B；GetAiCloudImageResult
// 消费 SuggestSummary/Image/SuggestSuggestModelDesc 三字段）。
type ImageVerifyResponseBody struct {
	SID                     string                     `json:"sid"`                         // +0x00
	ImageID                 string                     `json:"image_id"`                    // +0x10
	Image                   string                     `json:"image"`                       // +0x20
	SuggestSummary          string                     `json:"suggest_summary"`             // +0x30
	SuggestSummaryDesc      string                     `json:"suggest_summary_desc"`        // +0x40
	SuggestSuggestModel     string                     `json:"suggest_business_model"`      // +0x50
	SuggestSuggestModelDesc string                     `json:"suggest_business_model_desc"` // +0x60
	SuccModelNum            int                        `json:"-"`                           // +0x70（tag "-" goresym 直证）
	Items                   []ImageVerifyModelResponse `json:"items"`                       // +0x78
	MatchedItem             string                     `json:"matched_item"`                // +0x90
	MatchedList             string                     `json:"matched_list"`                // +0xa0
}

// ImageVerifyResponse — AI 云图片校验响应外层（goresym VA 0x1046b20/208B）。
type ImageVerifyResponse struct {
	TaskID      string                  `json:"taskid"`       // +0x00
	RequestTime int64                   `json:"request_time"` // +0x10
	Cost        float64                 `json:"cost"`         // +0x18
	Body        ImageVerifyResponseBody `json:"body"`         // +0x20
}

// RespImageFormat — GetAiCloudImageResult json.Unmarshal 目标（goresym VA 0x1018ca0/232B，
// newobject 0xe4xx E5 实测；Errcode 为 Errcode!=0 分派字段）。
type RespImageFormat struct {
	Errcode int                 `json:"errcode"` // +0x00
	Errmsg  string              `json:"errmsg"`  // +0x08
	Data    ImageVerifyResponse `json:"data"`    // +0x18
}
