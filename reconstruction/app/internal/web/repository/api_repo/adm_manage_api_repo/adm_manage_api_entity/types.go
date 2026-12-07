// Reconstruction of app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
// — MOD-014 实体增量（P07-B34 实施轮）：api_repo/adm_manage_api_repo 13 业务函数 DWARF 原型直接
// 触及的请求/响应实体类型（MOD-015 result.go 已交付的 KeyInfoData/KeyInfoRateLimit 之外的全部
// 签名面类型），零占位全字段重建。
//
// 依据与口径：
//   - 字段表/JSON tag：goresym Types Reconstructed 全量直证（runtime 类型描述符记录，非推断）；
//     字段偏移与 DWARF structure_type member 表逐一交叉核对（readelf debug_info 直读）：
//     KeyInfoResponse{Errno@0,Message@8,Data@32,AuditMsg@128}/136B、ModelConfigData{Model@0,
//     InnerModel@16,Stop@32,StreamJson@56,Pot@57,B10Param@58,SuperParams@64(240B),
//     TokenType@304}/320B、PromptTemplateData{Prompt@0,Message@16,ModelType@40,Params@56(80B),
//     VarParamsFormat@136(48B),Ver@184,DatasetsParams@200(56B),Tools@256}/280B、
//     AgentBehaviorResponse{StatusCode@0,Messages@8,Data@32(168B),AuditMsg@200}/208B 等。
//   - 文件命名：Go DWARF structure_type 不携带 decl_file（abbrev 39 属性表直证：仅
//     name/byte_size/DW_AT_go_kind/DW_AT_go_ptr——readelf abbrev dump 核对），原 decl_file
//     不可恢复；本文件名为受控重建命名（沿 configs.GetConfig TODO_RECONSTRUCTION 先例），
//     若 P08/P09 给出原文件名则更名迁移，仅动文件名不改语义。
//   - R-state：R06（类型面；消费方 13 函数见 repo_result.go）。
//
// §12 注记：本文件不含凭据/内网地址。
package adm_manage_api_entity

import (
	"encoding/json"

	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
)

// KeyInfoResponse — 136B（DWARF @0x16ee86 + goresym VA 0x1042620 双证；GetKeyInfo/ContextKeyInfo
// 消费方，GetKeyInfo 成功路径 c.Set("key_info") 值类型）。
type KeyInfoResponse struct {
	Errno    int         `json:"statusCode"` // +0x00（adm 域响应码字段名 statusCode，非 errno——goresym tag 直证）
	Message  []string    `json:"messages"`   // +0x08
	Data     KeyInfoData `json:"data"`       // +0x20（96B，result.go 已交付）
	AuditMsg *string     `json:"auditMsg"`   // +0x80
}

// PreReportUseData — 8B（goresym VA 0xfc7820；PreReportUseResponse.Data 元素）。
type PreReportUseData struct {
	Pid int `json:"pid"` // +0x00
}

// PreReportUseResponse — 32B（goresym VA 0x100f760；PreReportUse 返回类型）。
type PreReportUseResponse struct {
	Errno   int              `json:"errno"`   // +0x00
	Message string           `json:"message"` // +0x08
	Data    PreReportUseData `json:"data"`    // +0x18
}

// PreReportUseParam — 144B（goresym VA 0x109dd20；PreReportUse 入参，json.Marshal 值装箱
// convT 直证）。omitempty 面为 goresym tag 记载原样。
type PreReportUseParam struct {
	KeyVal       string `json:"key_val"`                  // +0x00
	Model        string `json:"model"`                    // +0x10
	UseTokensReq int    `json:"use_tokens_req,omitempty"` // +0x20
	UseTokensRep int    `json:"use_tokens_rep,omitempty"` // +0x28
	Images       int    `json:"images,omitempty"`         // +0x30
	ImgW         int    `json:"img_w,omitempty"`          // +0x38
	ImgH         int    `json:"img_h,omitempty"`          // +0x40
	ReqId        string `json:"req_id"`                   // +0x48
	UserId       string `json:"user_id"`                  // +0x58
	Action       string `json:"action"`                   // +0x68
	Quality      string `json:"quality"`                  // +0x78
	OrgId        int    `json:"org_id"`                   // +0x88
}

// ReportUseData — 0B 空结构（goresym VA 0xf9d540：字段表空；ReportUseResponse.Data）。
type ReportUseData struct{}

// ReportUseResponse — 32B（goresym VA 0x100f9a0；ReportUse 返回类型）。
type ReportUseResponse struct {
	Errno   int           `json:"errno"`   // +0x00
	Message string        `json:"message"` // +0x08
	Data    ReportUseData `json:"data"`    // +0x18
}

// ReportUseParam — 56B（goresym VA 0x1068520；ReportUse 入参，json.Marshal 值装箱 convT 直证）。
type ReportUseParam struct {
	Pid                  int    `json:"pid"`                     // +0x00
	UseTokensReq         int    `json:"use_tokens_req"`          // +0x08
	UseTokensRep         int    `json:"use_tokens_rep"`          // +0x10
	PromptCacheHitTokens int    `json:"prompt_cache_hit_tokens"` // +0x18
	Images               int    `json:"images,omitempty"`        // +0x20
	IP                   string `json:"ip"`                      // +0x28
}

// PromptTemplateMessage — 32B（goresym VA 0xfeea60；PromptTemplateData.Message 元素与
// GetPromptTemplate 首返回元素）。
type PromptTemplateMessage struct {
	Role    string `json:"role"`    // +0x00
	Content string `json:"content"` // +0x10
}

// PromptTemplateModelParams — 80B（goresym VA 0x1090e60；10 指针字段 ×8B；GetPromptTemplate
// 第三返回与 PromptTemplateData.Params；asm duffcopy 80B 0x4746fa 实测互证）。
type PromptTemplateModelParams struct {
	NumBeams          *int     `json:"num_beams"`                   // +0x00
	Beam              *int     `json:"beam"`                        // +0x08
	MaxTokens         *int     `json:"max_tokens"`                  // +0x10
	RepetitionPenalty *float64 `json:"repetition_penalty"`          // +0x18
	Temperature       *float64 `json:"temperature"`                 // +0x20
	TopK              *int     `json:"top_k"`                       // +0x28
	TopP              *float64 `json:"top_p"`                       // +0x30
	FrequencyPenalty  *float64 `json:"frequency_penalty,omitempty"` // +0x38
	PresencePenalty   *float64 `json:"presence_penalty,omitempty"`  // +0x40
	Stream            *bool    `json:"stream"`                      // +0x48
}

// VarsDataStruct — 24B（goresym VA 0xfeeb00；PromptTemplateVarParams 元素）。
type VarsDataStruct struct {
	RiskControl *int   `json:"riskControl"` // +0x00
	Value       string `json:"value"`       // +0x08
}

// PromptTemplateVarParams — 48B（goresym VA 0xfeeba0；GetPromptTemplate 第四返回与
// PromptTemplateData.VarParamsFormat）。
type PromptTemplateVarParams struct {
	VarsData  []VarsDataStruct `json:"varsData"`  // +0x00
	VarsData2 []VarsDataStruct `json:"varsData2"` // +0x18
}

// DatasetsParams — 16B（goresym VA 0xfee9c0；PromptTemplateDatasetsParams.RetrievalModel）。
type DatasetsParams struct {
	Score float64 `json:"score"` // +0x00
	TopK  int     `json:"top_k"` // +0x08
}

// PromptTemplateDatasetsParams — 56B（goresym VA 0x100f820；GetPromptTemplate 第五返回与
// PromptTemplateData.DatasetsParams）。
type PromptTemplateDatasetsParams struct {
	DatasetsIds    []string       `json:"datasets_ids"`    // +0x00
	Query          string         `json:"query"`           // +0x18
	RetrievalModel DatasetsParams `json:"retrieval_model"` // +0x28
}

// PromptTemplateData — 280B（goresym VA 0x107f160；PromptTemplateResponse.Data；GetPromptTemplate
// 成功路径全量展开源，asm 字段偏移 0xd21d84..0xd21f8e 逐一吻合）。
type PromptTemplateData struct {
	Prompt          string                           `json:"prompt"`            // +0x00
	Message         []PromptTemplateMessage          `json:"message"`           // +0x10（asm CMP [rsp+0x30] len 判空直证）
	ModelType       string                           `json:"model_type"`        // +0x28
	Params          PromptTemplateModelParams        `json:"params"`            // +0x38
	VarParamsFormat PromptTemplateVarParams          `json:"var_params_format"` // +0x88
	Ver             string                           `json:"ver"`               // +0xb8
	DatasetsParams  PromptTemplateDatasetsParams     `json:"datasets_params"`   // +0xc8
	Tools           []openai_model_entity.ToolStruct `json:"tools"`             // +0x100
}

// PromptTemplateResponse — 304B（goresym VA 0x100f8e0；GetPromptTemplate 解码目标，asm iface
// 类型 0xf16760 直证）。
type PromptTemplateResponse struct {
	Errno   int                `json:"errno"`   // +0x00
	Message string             `json:"message"` // +0x08
	Data    PromptTemplateData `json:"data"`    // +0x18
}

// SuperParamsDataDetail — 80B（goresym VA 0x1090d00；10 字段 8B×10；DWARF SuperParams@64
// 240B=3×80 互证）。
type SuperParamsDataDetail struct {
	PromptTokens      int     `json:"prompt_tokens"`      // +0x00
	TotalTokens       int     `json:"total_tokens"`       // +0x08
	MaxTokens         int     `json:"max_tokens"`         // +0x10
	NumBeams          int     `json:"num_beams"`          // +0x18
	RepetitionPenalty float64 `json:"repetition_penalty"` // +0x20
	Temperature       float64 `json:"temperature"`        // +0x28
	TopK              int     `json:"top_k"`              // +0x30
	TopP              float64 `json:"top_p"`              // +0x38
	PresencePenalty   float64 `json:"presence_penalty"`   // +0x40
	FrequencyPenalty  float64 `json:"frequency_penalty"`  // +0x48
}

// SuperParamsData — 240B（goresym VA 0x100f6a0；ModelConfigData.SuperParams）。
type SuperParamsData struct {
	Default SuperParamsDataDetail `json:"default"` // +0x00
	From    SuperParamsDataDetail `json:"from"`    // +0x50
	To      SuperParamsDataDetail `json:"to"`      // +0xa0
}

// ModelConfigData — 320B（DWARF @0x16fc24 + goresym VA 0x107f040 双证；GetModelConfig 返回
// 类型与 Data 元素；Stop 为 json.RawMessage——goresym 直证，asm 无 []string 解码痕迹）。
type ModelConfigData struct {
	Model       string          `json:"model"`        // +0x00（memequal 选型比较对象）
	InnerModel  string          `json:"inner_model"`  // +0x10
	Stop        json.RawMessage `json:"stop"`         // +0x20
	StreamJson  bool            `json:"stream_json"`  // +0x38
	Pot         bool            `json:"pot"`          // +0x39
	B10Param    bool            `json:"b10_param"`    // +0x3a
	SuperParams SuperParamsData `json:"super_params"` // +0x40
	TokenType   string          `json:"token_type"`   // +0x130
}

// ModelConfigResponse — 64B（goresym VA 0x10426e0；GetModelConfig 解码目标，asm iface
// 类型 0xf164a0 直证）。
type ModelConfigResponse struct {
	Errno    int               `json:"statusCode"` // +0x00
	Message  []string          `json:"messages"`   // +0x08
	Data     []ModelConfigData `json:"data"`       // +0x20
	AuditMsg *string           `json:"auditMsg"`   // +0x38
}

// ModelRouteResponse — 48B（goresym VA 0x10427a0；GetModelRoute 解码目标，asm iface
// 类型 0xf164e0 直证；Data 即返回 map）。
type ModelRouteResponse struct {
	Errno    int                          `json:"statusCode"` // +0x00
	Message  []string                     `json:"messages"`   // +0x08
	Data     map[string]map[string]string `json:"data"`       // +0x20
	AuditMsg *string                      `json:"auditMsg"`   // +0x28
}

// AgentBehaviorData — 168B（goresym VA 0x1097ea0；AgentBehaviorResponse.Data）。
type AgentBehaviorData struct {
	Action          string      `json:"action"`          // +0x00
	ActionMsg       string      `json:"actionMsg"`       // +0x10
	Reason          string      `json:"reason"`          // +0x20
	RiskType        []string    `json:"riskType"`        // +0x30
	RiskLevel       string      `json:"riskLevel"`       // +0x48
	RiskLevelCode   int         `json:"riskLevelCode"`   // +0x58
	RequestId       string      `json:"requestId"`       // +0x60
	TraceId         string      `json:"traceId"`         // +0x70
	Type            string      `json:"type"`            // +0x80
	FinalActionCode int         `json:"finalActionCode"` // +0x90
	DatamaskContent interface{} `json:"datamaskContent"` // +0x98
}

// AgentBehaviorResponse — 208B（goresym VA 0x1042560；ReportAgentBehavior 解码目标，asm iface
// 类型 0xf162e0 直证）。
type AgentBehaviorResponse struct {
	StatusCode int               `json:"statusCode"` // +0x00
	Messages   []string          `json:"messages"`   // +0x08
	Data       AgentBehaviorData `json:"data"`       // +0x20
	AuditMsg   *string           `json:"auditMsg"`   // +0xc8
}
