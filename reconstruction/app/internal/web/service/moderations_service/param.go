// Reconstruction of app/internal/web/service/moderations_service — 审核参数类型面
// （P07-B44 波4 freq_limit 族随批：FUNC-0xe53860 checkApikeyLimitForModerations 的
// ShouldBindJSON 绑定型消费面；本包业务函数仅 2 个 httplib_filter 装配 wrapper
// （MOD-037，非本轮范围），本文件仅承载 middleware 依赖的类型面。）
//
// §12 注记：本文件不含凭据/内网地址。
package moderations_service

// ModerationsParam — 内容审核参数（FUNC-0xe53860 报告字段表；offset 表为准：
// Model string@0x00-0x10 / Input []string@0x10-0x28 / User string@0x28-0x38 /
// Scene string@0x38-0x48 / SecurityLevel *int@0x48 / SafetyScope *[]int@0x50，
// 偏移链排除指针形态——asm 0xe53ce0 空默认块 `CMP [RCX+8],0` 直改串头 len/ptr
// （值串实证），Input 以值切片 24B 恰落 0x10..0x28）。
// JSON tag 为编码/json 字段名匹配约定（报告面无 tag 证据，置信 B——bind 语义不受影响）。
type ModerationsParam struct {
	Model         string   `json:"model"`          // +0x00（空默认 360gpt-turbo-riskdetection 26B@0x110b161）
	Input         []string `json:"input"`          // +0x10（Join 计 rune 数消费）
	User          string   `json:"user"`           // +0x28
	Scene         string   `json:"scene"`          // +0x38
	SecurityLevel *int     `json:"security_level"` // +0x48
	SafetyScope   *[]int   `json:"safety_scope"`   // +0x50
}
