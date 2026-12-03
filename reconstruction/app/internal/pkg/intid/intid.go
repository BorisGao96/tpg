// Reconstruction of app/internal/pkg/intid — MOD-006 首批（P07-B22，3/88 部分交付）。
// 模块共 88 函数（P06-B15 全量 F06 语义分析交付）；本批仅重建 intid 键读取器家族
// 的 3 个 string 族成员，后续批次（B23+ 规划）沿类型分族续建。文件头待续批标注。
// 语义依据（P06-B15 五件套，逐函数坐标见函数头注释）：
//
//	analysis/function_reports/FUNC-0xd17720, FUNC-0xd1afa0, FUNC-0xd1b120/{analysis.md,disassembly.asm,metadata.json,evidence.json,pseudocode_ghidra.c}
//
// 家族统一骨架（P06-B15 定性）：util.ContextIsNil 前置闸 → itab fun[12]@+0x78 Get 槽
// → panicdottypeE @0x40f940 失配 → 零值回退 → morestack @0x471de0。本批三函数零占位、
// 零偏离（各有 elf/asm/反编译三方一致 E5 证据）。
//
// 依赖：v.src.corp.qihoo.net/soweb/go-lego v1.12.38（DEP-082，gin-core）；app/internal/pkg/util
// （MOD-009 ContextIsNil，B21 已重建）。不拷贝任何第三方上游源码（AGENTS §5.6）。
package intid

import (
	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core" // DEP-082 v1.12.38（包名含连字符，别名引用沿 MOD-009 映射 notes 先例）

	"app/internal/pkg/util"
)

// Reconstruction of FUNC-0xd17720 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:11。请求 ID 键读取器（48 指令，38 入边/31 调用方）：util.ContextIsNil 前置闸
// （CALL 0xd174c0 @0xd17740，真→零值 @0xd17791）→ c.Get("request_id")（itab+0x78 槽
// @0xd1774e；键 0x10f7ce6 len 0xa ELF 直读；CALL RDX @0xd17763）→ exist==false/
// v==nil → 空串（TEST CL @0xd17765/TEST RAX @0xd17769 → XOR EAX,EAX+XOR EBX,EBX
// @0xd17787）→ string 单值断言（0xf3a4c0 @0xd1776e，失配 → panicdottypeE @0xd177a5，
// 非 comma-ok）→ 返回（ptr=[RBX]/len=[RBX+8]）。panic 侧空接口类型字 0xf74b20。
func RequestIdString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd17740；TEST AL @0xd17745
		return "" // 零值路径 @0xd17791
	}
	if v, exist := c.Get("request_id"); exist && v != nil { // 键 0x10f7ce6(10B) @0xd17757/0xd1775e；CALL RDX @0xd17763
		s, _ := v.(string) // 单值断言形态：失配 → panicdottypeE（0x40f940）@0xd177a5
		return s           // ptr=[RBX] @0xd1777a；len=[RBX+8] @0xd1777d
	}
	return "" // 零值路径 @0xd17787（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd1afa0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:1093。API 键名键读取器（48 指令，7 入边/5 调用方）：与 RequestIdString 同族
// 骨架，差异仅键常量与取值顺序（prologue 后 spill RBX 先于 RAX，Int 族相反，纯调度
// 差异）：util.ContextIsNil 闸（CALL 0xd174c0 @0xd1afc0）→ c.Get("api-key-name")
// （键 0x10fa34d len 0xc @0xd1afd7/0xd1afde）→ !exist ‖ eface==nil → 空串
// （TEST CL @0xd1afe5/TEST RAX @0xd1afe9）→ string 单值断言（CMP RAX,0xf3a4c0
// @0xd1aff5，失配 → panicdottypeE @0xd1b025）。
func ApiKeyNameString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1afc0；TEST AL,AL @0xd1afc5
		return "" // 独立零值块 @0xd1afc7 → XOR EAX/EAX+XOR EBX/EBX
	}
	apiKeyName, exist := c.Get("api-key-name") // 键 0x10fa34d(12B) @0xd1afd7/0xd1afde；CALL RDX @0xd1afe3
	if !exist || apiKeyName == nil {           // TEST CL,CL @0xd1afe5；TEST RAX,RAX @0xd1afe9
		return "" // XOR EAX,EAX @0xd1b007；XOR EBX,EBX @0xd1b009
	}
	return apiKeyName.(string) // CMP RAX,0xf3a4c0 @0xd1aff5；失配 → panicdottypeE @0xd1b025
}

// Reconstruction of FUNC-0xd1b120 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:1119。模型名键读取器（48 指令，7 入边/7 调用方，log.NewLogger/log.Error 均
// 经由本函数取 Method 维度）：与 ApiKeyNameString 同构，差异仅键常量 "model"
// （0x10eeec2 len 0x5 @0xd1b157/0xd1b15e）；断言失配 → panicdottypeE @0xd1b1a5。
func ModelString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1b140；TEST AL,AL @0xd1b145
		return "" // 独立零值块 @0xd1b147 → XOR EAX/EAX+XOR EBX/EBX
	}
	model, exist := c.Get("model") // 键 0x10eeec2(5B) @0xd1b157/0xd1b15e；CALL RDX @0xd1b163
	if !exist || model == nil {    // TEST CL,CL @0xd1b165；TEST RAX,RAX @0xd1b169
		return "" // XOR EAX,EAX @0xd1b187；XOR EBX,EBX @0xd1b189
	}
	return model.(string) // CMP RAX,0xf3a4c0 @0xd1b175；失配 → panicdottypeE @0xd1b1a5
}
