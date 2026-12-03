// Reconstruction of app/internal/pkg/intid — MOD-006（P07-B22 首批 3 + P07-B23 首批 9，12/88 部分交付）。
// 模块共 88 函数（P06-B15 全量 F06 语义分析交付）；已重建 intid 键读取器家族 string 族 11 个
// 成员 + bool 族谓词 IsFlagInnerBool，后续批次沿类型分族续建。文件头随批标注。
// 语义依据（P06-B15 五件套，逐函数坐标见函数头注释）：
//
//	B22 首批：FUNC-0xd17720, FUNC-0xd1afa0, FUNC-0xd1b120
//	B23 首批：FUNC-0xd1ab20, FUNC-0xd17960, FUNC-0xd1abe0, FUNC-0xd1ad60, FUNC-0xd17ec0,
//	FUNC-0xd17de0, FUNC-0xd1a220, FUNC-0xd17a20, FUNC-0xd17c60（各含 analysis.md 等
//	五件套 {analysis.md,disassembly.asm,metadata.json,evidence.json,pseudocode_ghidra.c}）
//
// 家族统一骨架（P06-B15 定性）：util.ContextIsNil 前置闸 → itab fun[12]@+0x78 Get 槽
// → panicdottypeE @0x40f940 失配 → 零值回退 → morestack @0x471de0。12 函数零占位；
// 分化实例（逐函数头注明）：ApiKeyShortString 断言后 len=min(len,16) 前缀视图截断（不拷贝）；
// ParamMessageOuterString 双键路由（IsFlagInnerBool 谓词 → CMOVNZ 无分支选键）。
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
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd17775；失配 JNZ @0xd17778 → panicdottypeE（0x40f940）@0xd177a5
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

// Reconstruction of FUNC-0xd1ab20 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:1011。API 键读取器（48 指令，55 入边/51 调用方，组内入边最热）：与 ApiKeyNameString 同族
// 骨架，差异仅键常量 "api-key"（0x10f3ce3 len 0x7 @0xd1ab57/0xd1ab5e，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd1ab78 → panicdottypeE @0xd1aba5。
func ApiKeyString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1ab40；TEST AL,AL @0xd1ab45
		return "" // 独立零值块 @0xd1ab47 → XOR EAX,EAX @0xd1ab91；XOR EBX,EBX @0xd1ab93
	}
	apiKey, exist := c.Get("api-key") // 键 0x10f3ce3(7B) @0xd1ab57/0xd1ab5e；CALL RDX @0xd1ab63
	if !exist || apiKey == nil {      // TEST CL,CL @0xd1ab65；TEST RAX,RAX @0xd1ab69
		return "" // XOR EAX,EAX @0xd1ab87；XOR EBX,EBX @0xd1ab89
	}
	return apiKey.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd1ab75；失配 JNZ @0xd1ab78 → panicdottypeE @0xd1aba5；取值 [RBX]/[RBX+8] @0xd1ab7a/0xd1ab7d
}

// Reconstruction of FUNC-0xd17960 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:48。请求模型名键读取器（48 指令，27 入边/20 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "request_model"（0x10faefd len 0xd @0xd17997/0xd1799e，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd179b8 → panicdottypeE @0xd179e5。
func RequestModelString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd17980；TEST AL @0xd17985
		return "" // 零值路径 @0xd179d1
	}
	if v, exist := c.Get("request_model"); exist && v != nil { // 键 0x10faefd(13B) @0xd17997/0xd1799e；CALL RDX @0xd179a3
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd179b5；失配 JNZ @0xd179b8 → panicdottypeE @0xd179e5；取值 [RBX]/[RBX+8] @0xd179ba/0xd179bd
	}
	return "" // 零值路径 @0xd179c7（!exist ‖ eface==nil：TEST CL/TEST RAX @0xd179a5/0xd179a9）
}

// Reconstruction of FUNC-0xd1abe0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:1024。AISG API 键读取器（48 指令，31 入边/12 调用方，adm_manage_api_repo 主用
// 22/31 入边）：与 ApiKeyNameString 同族骨架，差异仅键常量 "aisg-api-key"（0x10f9dc5 len 0xc
// @0xd1ac17/0xd1ac1e，ELF 直读逐字一致）；断言失配 JNZ @0xd1ac38 → panicdottypeE @0xd1ac65。
func AisgApiKeyString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1ac00；TEST AL,AL @0xd1ac05
		return "" // 独立零值块 @0xd1ac07 → XOR EAX,EAX @0xd1ac51；XOR EBX,EBX @0xd1ac53
	}
	apiKey, exist := c.Get("aisg-api-key") // 键 0x10f9dc5(12B) @0xd1ac17/0xd1ac1e；CALL RDX @0xd1ac23
	if !exist || apiKey == nil {           // TEST CL,CL @0xd1ac25；TEST RAX,RAX @0xd1ac29
		return "" // XOR EAX,EAX @0xd1ac47；XOR EBX,EBX @0xd1ac49
	}
	return apiKey.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd1ac35；失配 JNZ @0xd1ac38 → panicdottypeE @0xd1ac65；取值 [RBX]/[RBX+8] @0xd1ac3a/0xd1ac3d
}

// Reconstruction of FUNC-0xd1ad60 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:1050。API 键短视图读取器（53 指令，16 入边/11 调用方，组内唯一截断变体）：与 ApiKeyString
// 同键 "api-key"（0x10f3ce3 len 0x7 @0xd1ad97/0xd1ad9e）；断言后 len=min(len,0x10) 截断为前缀视图
// （不拷贝）：CMP RCX,0x10 @0xd1adc0 → MOV ECX,0x10 @0xd1adc6，返回 (ptr,[RBX],min(len,16))；
// 断言失配 JNZ @0xd1adb8 → panicdottypeE @0xd1adf5。
func ApiKeyShortString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1ad80；TEST AL,AL @0xd1ad85
		return "" // 独立零值块 @0xd1ad87 → XOR EAX,EAX @0xd1ade1；XOR EBX,EBX @0xd1ade3
	}
	apiKey, exist := c.Get("api-key") // 键 0x10f3ce3(7B) @0xd1ad97/0xd1ad9e；CALL RDX @0xd1ada3
	if !exist || apiKey == nil {      // TEST CL,CL @0xd1ada5；TEST RAX,RAX @0xd1ada9
		return "" // XOR EAX,EAX @0xd1add7；XOR EBX,EBX @0xd1add9
	}
	apikeyStr := apiKey.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd1adb5；失配 JNZ @0xd1adb8 → panicdottypeE @0xd1adf5
	if len(apikeyStr) > 16 {     // MOV RCX,[RBX+8] @0xd1adba；CMP RCX,0x10 @0xd1adc0
		apikeyStr = apikeyStr[:16] // 截断为前缀视图（不拷贝）：MOV ECX,0x10 @0xd1adc6；RAX=[RBX] @0xd1adcb；RBX=RCX @0xd1adce
	}
	return apikeyStr
}

// Reconstruction of FUNC-0xd17ec0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:144。数据集信息键读取器（48 指令，28 入边/8 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "datasets"（0x10f56af len 0x8 @0xd17ef7/0xd17efe，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd17f18 → panicdottypeE @0xd17f45。
func ResponseDatasetsInfoString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd17ee0；TEST AL @0xd17ee5
		return "" // 零值路径 @0xd17f31
	}
	if v, exist := c.Get("datasets"); exist && v != nil { // 键 0x10f56af(8B) @0xd17ef7/0xd17efe；CALL RDX @0xd17f03
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd17f15；失配 JNZ @0xd17f18 → panicdottypeE @0xd17f45；取值 [RBX]/[RBX+8] @0xd17f1a/0xd17f1d
	}
	return "" // 零值路径 @0xd17f27（!exist ‖ eface==nil：TEST CL/TEST RAX @0xd17f05/0xd17f09）
}

// Reconstruction of FUNC-0xd17de0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:126。消息体内外键路由读取器（60 指令，42 入边/8 调用方，家族偏差实例）：双键路由——
// 基态键 "messages_outer"（0x10fbddf len 0xe @0xd17e35/0xd17e27），IsFlagInnerBool(c) 真
// （CALL 0xd1a220 @0xd17e13；MOVZX/TEST @0xd17e21/0xd17e24）经双 CMOVNZ @0xd17e31/0xd17e43
// 无分支改选 "messages"（0x10f568f len 0x8 @0xd17e3c/0xd17e2c，与 ParamMessageString 键同 VA 同串）；
// 断言失配 JNZ @0xd17e67 → panicdottypeE @0xd17e95。
func ParamMessageOuterString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd17e00；TEST AL @0xd17e05
		return "" // 零值路径 @0xd17e81
	}
	key := "messages_outer" // 基态键 0x10fbddf(14B)：MOV EDX,0xe @0xd17e27；LEA RBX @0xd17e35
	if IsFlagInnerBool(c) { // CALL 0xd1a220 @0xd17e13；MOVZX EDX,AL @0xd17e21；TEST RDX,RDX @0xd17e24
		key = "messages" // CMOVNZ 选键 @0xd17e31/0xd17e43：真值键 0x10f568f(8B) LEA RSI @0xd17e3c；MOV ESI,0x8 @0xd17e2c
	}
	if v, exist := c.Get(key); exist && v != nil { // itab Get 槽 @0xd17e1d；CALL RSI @0xd17e52
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd17e64；失配 JNZ @0xd17e67 → panicdottypeE @0xd17e95；取值 [RBX]/[RBX+8] @0xd17e69/0xd17e6c
	}
	return "" // 零值路径 @0xd17e76（!exist ‖ eface==nil：TEST CL/TEST RAX @0xd17e54/0xd17e58）
}

// Reconstruction of FUNC-0xd1a220 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:803。内部分发标志谓词（47 指令，1 入边=ParamMessageOuterString 包内组合，Bool 族）：
// 骨架同族，键常量 "is_flag_inner"（0x10fb3b6 len 0xd @0xd1a257/0xd1a25e，ELF 直读逐字一致）；
// bool 描述符 0xf3a500（ELF 直读 size=1/kind=1）单值断言：CMP @0xd1a275；失配 JNZ @0xd1a278 →
// panicdottypeE @0xd1a2a0（0xf74b20 @0xd1a296）。零值/缺省分化：缺键/nil（零值块 @0xd1a283）与
// ContextIsNil 真（@0xd1a28b）均返回 false——非 P06-B15 注记的"三 bool 缺省 true"例外成员。
func IsFlagInnerBool(c gin_core.Context) bool {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1a240；TEST AL,AL JNZ @0xd1a247
		return false // 零值块 @0xd1a28b（XOR EAX,EAX）
	}
	v, exist := c.Get("is_flag_inner") // 键 0x10fb3b6(13B) @0xd1a257/0xd1a25e；CALL RDX @0xd1a263
	if !exist || v == nil {            // TEST CL,CL JZ @0xd1a267；TEST RAX,RAX JZ @0xd1a267
		return false // 零值块 @0xd1a283（XOR EAX,EAX）
	}
	return v.(bool) // 单值断言：CMP RAX,0xf3a500 @0xd1a275；失配 JNZ @0xd1a278 → panicdottypeE @0xd1a2a0
}

// Reconstruction of FUNC-0xd17a20 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:61。应用标识键读取器（48 指令，8 入边/6 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "app"（0x10e9940 len 0x3 @0xd17a57/0xd17a5e，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd17a78 → panicdottypeE @0xd17aa5。
func AppString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd17a40；TEST AL @0xd17a45
		return "" // 零值路径 @0xd17a91
	}
	if v, exist := c.Get("app"); exist && v != nil { // 键 0x10e9940(3B) @0xd17a57/0xd17a5e；CALL RDX @0xd17a63
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd17a75；失配 JNZ @0xd17a78 → panicdottypeE @0xd17aa5；取值 [RBX]/[RBX+8] @0xd17a7a/0xd17a7d
	}
	return "" // 零值路径 @0xd17a87（!exist ‖ eface==nil：TEST CL/TEST RAX @0xd17a65/0xd17a69）
}

// Reconstruction of FUNC-0xd17c60 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:100。位置键读取器（48 指令，7 入边/5 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "location"（0x10f545f len 0x8 @0xd17c97/0xd17c9e，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd17cb8 → panicdottypeE @0xd17ce5。
func LocationString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd17c80；TEST AL @0xd17c85
		return "" // 零值路径 @0xd17cd1
	}
	if v, exist := c.Get("location"); exist && v != nil { // 键 0x10f545f(8B) @0xd17c97/0xd17c9e；CALL RDX @0xd17ca3
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd17cb5；失配 JNZ @0xd17cb8 → panicdottypeE @0xd17ce5；取值 [RBX]/[RBX+8] @0xd17cba/0xd17cbd
	}
	return "" // 零值路径 @0xd17cc7（!exist ‖ eface==nil：TEST CL/TEST RAX @0xd17ca5/0xd17ca9）
}
