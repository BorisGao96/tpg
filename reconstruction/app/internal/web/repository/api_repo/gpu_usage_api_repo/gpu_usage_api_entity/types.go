// Reconstruction of app/internal/web/repository/api_repo/gpu_usage_api_repo/gpu_usage_api_entity
// — B40 前置类型面（P07-B40 实施轮；仅 Repo 接口签名所需类型，受控前置面）。
//
// 本包实现体属后续批次；本文件只交付接口签名触达的类型，字段面 goresym 直证零推断：
//
//	GpuUsageResponse  24B  goresym Types VA 0xff37e0（2 字段 Model/Usage，
//	                       json tag goresym Reconstructed 直证）
//
// 语义依据：analysis/disassembly/goresym_app_full.json Types 面 +
// gpu_usage_api_repo.Repo 接口（VA 0xfbae60）签名引用。
//
// §12 注记：本文件不含凭据/内网地址。
package gpu_usage_api_entity

// GpuUsageResponse — GPU 用量响应（goresym Types VA 0xff37e0；string+float64）。
type GpuUsageResponse struct {
	Model string  `json:"model"` // +0x00
	Usage float64 `json:"usage"` // +0x10
}
