// Reconstruction of app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity
// — B40 前置类型面（P07-B40 实施轮；仅 Repo 接口签名所需类型族，受控前置面）。
//
// 本包实现体属后续批次；本文件只交付 freq_limit_info_repo.Repo 接口（goresym VA 0xfc7ca0）
// 签名触达的类型族（5 类型），字段面 goresym 直证零推断（json tag 为 goresym Reconstructed
// 记载；字段偏移注释按 Go 对齐规则推排，实现批以 DWARF offset 复核）：
//
//	GetFreqInfoParam                VA 0x1041ea0
//	GetFreqInfoResponse             VA 0x1041f60
//	FrequencyData                   VA 0x1055f80
//	GetRandomRejectLibraryParam     VA 0x1056060
//	GetRandomRejectLibraryResponse  VA 0x100f2e0
//
// §12 注记：本文件不含凭据/内网地址。
package freq_limit_info_entity

import "encoding/json"

// GetFreqInfoParam — 频率查询入参（VA 0x1041ea0）。
type GetFreqInfoParam struct {
	Model  string `json:"model"`   // +0x00
	SrcIp  string `json:"src_ip"`  // +0x10
	User   string `json:"user"`    // +0x20
	ApiKey string `json:"api_key"` // +0x30
}

// GetFreqInfoResponse — 频率查询响应（VA 0x1041f60；形态与 adm KeyInfoResponse 同族）。
type GetFreqInfoResponse struct {
	StatusCode int            `json:"statusCode"`         // +0x00
	Messages   []string       `json:"messages"`           // +0x08
	Data       *FrequencyData `json:"data,omitempty"`     // +0x20
	AuditMsg   *string        `json:"auditMsg,omitempty"` // +0x28
}

// FrequencyData — 频率配置（VA 0x1055f80）。
type FrequencyData struct {
	ID            string `json:"id"`             // +0x00
	RPM           int    `json:"rpm"`            // +0x10
	TPM           int    `json:"tpm"`            // +0x18
	ResponseStr   string `json:"responseStr"`    // +0x20
	FrequencyName string `json:"frequency_name"` // +0x30
}

// GetRandomRejectLibraryParam — 随机拒答库查询入参（VA 0x1056060）。
type GetRandomRejectLibraryParam struct {
	App       string          `json:"app"`       // +0x00
	Location  string          `json:"location"`  // +0x10
	TenantId  string          `json:"tenantId"`  // +0x20
	LabelList []string        `json:"labelList"` // +0x30
	Evidences json.RawMessage `json:"evidences"` // +0x48
}

// GetRandomRejectLibraryResponse — 随机拒答库查询响应（VA 0x100f2e0）。
type GetRandomRejectLibraryResponse struct {
	StatusCode int      `json:"statusCode"` // +0x00
	Messages   []string `json:"messages"`   // +0x08
	Data       string   `json:"data"`       // +0x20
}
