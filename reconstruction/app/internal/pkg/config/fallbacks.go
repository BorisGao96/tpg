// Reconstruction of app/internal/pkg/config Fallback 全局面 — MOD-004 增量（P07-B36 落地，零函数）。
// nm B 符号 ELF 直证（original/app，9 全局，0x2265be0..0x2265ce0，步距 0x20 连续）：
//
//	KeyInfoFallback @0x2265be0 / KeyInfoFallbackTimestamp @0x2265c00 /
//	ModelConfigFallback @0x2265c20 / ModelConfigFallbackTimestamp @0x2265c40 /
//	ModelRouteFallback @0x2265c60 / ModelRouteFallbackTimestamp @0x2265c80 /
//	PromptTemplateFallback @0x2265ca0 / ModelGpuUsageFallback @0x2265cc0 /
//	ModelGpuUsageFallbackTimestamp @0x2265ce0
//
// 口径勘误：B34 harness 桩（harness_fallbacks.go，非交付面）按 0x2265be0..0x2265ca0 枚举 7 个，
// 漏计同段 ModelGpuUsageFallback/ModelGpuUsageFallbackTimestamp 两全局（nm 复核直证）；本文件按
// nm 全集 9 个落地，B36 批定义的"7 个"以本勘误为准（消费方零影响——两全局现行树无引用方）。
// 消费方：adm_manage_api_repo（B34 已引用 config.KeyInfoFallback/KeyInfoFallbackTimestamp/
// PromptTemplateFallback/ModelConfigFallback/ModelConfigFallbackTimestamp/ModelRouteFallback（+ModelRouteFallbackTimestamp repo_result.go:633——复核 P3 补列；ModelRouteFallbackTimestamp 与其余六全局均有引用方）、
// MOD-022 openai_model_repo（B36 前置）、gpu_usage_api_repo（ModelGpuUsage 两全局，MOD-019 待交付）。
// sync.Map 零值即可用（二进制无 init 写入——B 符号段为 .bss 非数据节，逐地址直证零初始化）。
// 文件命名：受控重建命名（DWARF 变量 DIE decl_file 未复核，若 P08/P09 给出原文件名则更名迁移，
// 仅动文件名不改语义）。
//
// §12 注记：本文件不含凭据/内网地址。
package config

import "sync"

var (
	KeyInfoFallback                sync.Map // @0x2265be0
	KeyInfoFallbackTimestamp       sync.Map // @0x2265c00
	ModelConfigFallback            sync.Map // @0x2265c20
	ModelConfigFallbackTimestamp   sync.Map // @0x2265c40
	ModelRouteFallback             sync.Map // @0x2265c60
	ModelRouteFallbackTimestamp    sync.Map // @0x2265c80
	PromptTemplateFallback         sync.Map // @0x2265ca0
	ModelGpuUsageFallback          sync.Map // @0x2265cc0（nm 直证；B34 桩漏计，勘误见头注）
	ModelGpuUsageFallbackTimestamp sync.Map // @0x2265ce0（nm 直证；B34 桩漏计，勘误见头注）
)
