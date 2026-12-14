// Reconstruction of app/internal/web/service/moderations_service — 审核参数类型面
// （P07-B44 波4 freq_limit 族随批：FUNC-0xe53860 checkApikeyLimitForModerations 的
// ShouldBindJSON 绑定型消费面；本包业务函数仅 2 个 httplib_filter 装配 wrapper
// （MOD-037，非本轮范围），本文件仅承载 middleware 依赖的类型面。）
//
// 字段表证据（外审整改轮复核定谳）：GoReSym Types[88722] VA 0x1068320（17204000）
// Reconstructed 逐字段记载 + FUNC-0xe7c5a0 E1 schema 互证 + 偏移表一致
// （Model 0x00-0x10 / Input 0x10-0x28 / User 0x28-0x38 / Scene 0x38-0x48 /
// SecurityLevel *int 0x48 / SafetyScope []int 0x50-0x68，总 104B）。
// 首版 JSON tag（safety_scope）系外审定谳偏差——原 tag 为 safety_response_scope
// （本文件首版「tag 置信 B」披露被证伪，勘误随登记轮落注）。
//
// §12 注记：本文件不含凭据/内网地址。
package moderations_service

// ModerationsParam — 内容审核参数。
type ModerationsParam struct {
	Model         string   `json:"model"`                    // +0x00（值串：空默认 360gpt-turbo-riskdetection 26B@0x110b161，asm 0xe53ce0 值串默认块）
	Input         []string `json:"input" binding:"required"` // +0x10（Join 计 rune 数消费；required=原结构必填，GoReSym/e7c5a0 双源）
	User          string   `json:"user"`                     // +0x28
	Scene         string   `json:"scene"`                    // +0x38
	SecurityLevel *int     `json:"security_level"`           // +0x48
	SafetyScope   []int    `json:"safety_response_scope"`    // +0x50（值切片 24B 落总长 104B；原 tag safety_response_scope）
}
