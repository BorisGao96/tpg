// Reconstruction of app/internal/web/repository/api_repo/push_to_pingce_repo/push_to_pingce_entity
// — B40 前置类型面（P07-B40 实施轮；仅 Repo 接口签名所需类型，受控前置面）。
//
// 本包实现体属后续批次；本文件只交付接口签名触达的类型，字段面 goresym 直证零推断：
//
//	PushToPingCeResponse  24B  goresym Types VA 0xff5a40（2 字段 Errno/Message，
//	                           json tag goresym Reconstructed 直证）
//
// 语义依据：analysis/disassembly/goresym_app_full.json Types 面 +
// push_to_pingce_repo.Repo 接口（VA 0xfbc360）签名引用。
//
// §12 注记：本文件不含凭据/内网地址。
package push_to_pingce_entity

// PushToPingCeResponse — 评测推送响应（goresym Types VA 0xff5a40；int+string）。
type PushToPingCeResponse struct {
	Errno   int    `json:"errno"`   // +0x00
	Message string `json:"message"` // +0x08
}
