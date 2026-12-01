// Reconstruction of app/internal/web/service/audio_service/entity (MOD-032, P06-B20).
// Functions registered (2 rows):
//   - FUNC-0xd1cca0 entity.init                  → param.go:13（R06_IMPLEMENTED：audioTypeMap 包级初始化）
//   - FUNC-0xd1cd40 type:.eq.AudioSpeechParam    → R00_NOT_STARTED（GENERATED 编译器产物，不入源码，
//                                                  MOD-022 先例；Equal funcval @0xeaf288 接线自证）
// Evidence: analysis/function_reports/FUNC-0xd1cca0/analysis.md (E2/E5)，
// FUNC-0xd1cd40/analysis.md (E1/E2/E5)。decl_file=DWARF param.go:13（非 entity.go，据实落位）。
// R-state: R06（d1cca0）/ R00+GENERATED note（d1cd40）

package entity

// param.go:13 — 包级全局 audioTypeMap（符号槽 [0x22623a0]），按端点查音频类型名；
// 本包 init 生产，entity 其余函数消费（MOD-032 模块内后续补全）。
var audioTypeMap = map[string]string{}

// Reconstruction of FUNC-0xd1cca0 (P06-B20) — evidence: analysis.md (E2/E5); R-state: R06
// param.go:13。runtime inittask 链调度（入边 0 为 init 引用形态，非缺口）。
func init() {
	m := make(map[string]string)     // 0xd1ccae makemap_small
	m["/v1/audio/speech"] = "speech" // 键 16B @0x10fe788；值 6B @0x10f2938（E5 直读逐字核对）
	audioTypeMap = m                 // 0xd1cd14 全局槽写入（写屏障 0xd1ccdb/0xd1ccee）
}

// AudioSpeechParam — 96B 结构（FUNC-0xd1cd40 报告 _type @0x1088f80 字段表 ELF 直读）：
// Model string@0 / Input string@16 / Gender string@32 / Voice *int@48 / SampleRate *int@56 /
// Volume *float64@64 / Speed *float64@72 / SafetyChecker *bool@80 / ResponseFormat *string@88。
type AudioSpeechParam struct {
	Model          string   // offset 0
	Input          string   // offset 16
	Gender         string   // offset 32
	Voice          *int     // offset 48
	SampleRate     *int     // offset 56
	Volume         *float64 // offset 64
	Speed          *float64 // offset 72
	SafetyChecker  *bool    // offset 80
	ResponseFormat *string  // offset 88
}
