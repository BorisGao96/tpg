// Reconstruction of app/internal/pkg/intid — MOD-006（P07-B22 首批 3 + P07-B23 首批 9 +
// P07-B24 string 族放量 25 + P07-B25 int 族 9，累计 46/88 部分交付）。
// 模块共 88 函数（P06-B15 全量 F06 语义分析交付）；string 断言描述符 0xf3a4c0 全模块 36 例
// 已全量重建（已映射 11 + B24 批 25），bool 族谓词 IsFlagInnerBool 已重建；int 断言描述符
// 0xf3a640 自 B25 起 9 例（size=8/kind=2 ELF 直读），后续批次沿类型分族（int64/float64/
// time.Time）续建。文件头随批标注。
// 语义依据（P06-B15 五件套，逐函数坐标见函数头注释）：
//
//	B22 首批：FUNC-0xd17720, FUNC-0xd1afa0, FUNC-0xd1b120
//	B23 首批：FUNC-0xd1ab20, FUNC-0xd17960, FUNC-0xd1abe0, FUNC-0xd1ad60, FUNC-0xd17ec0,
//	FUNC-0xd17de0, FUNC-0xd1a220, FUNC-0xd17a20, FUNC-0xd17c60（各含 analysis.md 等
//	五件套 {analysis.md,disassembly.asm,metadata.json,evidence.json,pseudocode_ghidra.c}）
//	B24 放量批（§8 同族同构放量）：FUNC-0xd177e0, FUNC-0xd178a0, FUNC-0xd17ae0, FUNC-0xd17ba0,
//	FUNC-0xd17d20, FUNC-0xd17f80, FUNC-0xd18040, FUNC-0xd18100, FUNC-0xd181c0, FUNC-0xd18280,
//	FUNC-0xd18340, FUNC-0xd18420, FUNC-0xd184e0, FUNC-0xd185a0, FUNC-0xd19c20, FUNC-0xd19ce0,
//	FUNC-0xd19da0, FUNC-0xd1aca0, FUNC-0xd1ae20, FUNC-0xd1b060, FUNC-0xd1b1e0, FUNC-0xd1b2a0,
//	FUNC-0xd1b360, FUNC-0xd1b420, FUNC-0xd1b4e0（同上五件套口径）
//	B25 int 族批：FUNC-0xd18660, FUNC-0xd187e0, FUNC-0xd1a520, FUNC-0xd1a5e0, FUNC-0xd1a760,
//	FUNC-0xd1a820, FUNC-0xd1a8e0, FUNC-0xd1aa60, FUNC-0xd1aee0（同上五件套口径）
//
// 家族统一骨架（P06-B15 定性）：util.ContextIsNil 前置闸 → itab fun[12]@+0x78 Get 槽
// → panicdottypeE @0x40f940 失配 → 零值回退 → morestack @0x471de0。46 函数零占位；
// 分化实例（逐函数头注明）：ApiKeyShortString 断言后 len=min(len,16) 前缀视图截断（不拷贝）；
// ParamMessageOuterString 双键路由（IsFlagInnerBool 谓词 → CMOVNZ 无分支选键）；
// PotVarString 键拼接（"pot_"+potVal 经 runtime.concatstring2，家族唯一带业务实参）；
// HttpCodeInt 缺键/nil 与 ContextIsNil 双路缺省返回 200（MOV EAX,0xc8，HTTP OK 缺省，int 族唯一）。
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

// Reconstruction of FUNC-0xd177e0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:23。客户端 IP 键读取器（48 指令，3 入边/3 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "ip"（0x10e8e64 len 0x2 @0xd17817/0xd1781e，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd17838 → panicdottypeE @0xd17865。
func IpString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd17800；TEST AL @0xd17805
		return "" // 零值路径 @0xd17851
	}
	if v, exist := c.Get("ip"); exist && v != nil { // 键 0x10e8e64(2B) @0xd17817/0xd1781e；CALL RDX @0xd17823
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd17835；失配 JNZ @0xd17838 → panicdottypeE（0x40f940）@0xd17865；取值 [RBX]/[RBX+8] @0xd1783a/0xd1783d
	}
	return "" // 零值路径 @0xd17847（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd178a0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:35。请求路径键读取器（48 指令，4 入边/2 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "path"（0x10e9f1f len 0x4 @0xd178d7/0xd178de，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd178f8 → panicdottypeE @0xd17925。
func PathString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd178c0；TEST AL @0xd178c5
		return "" // 零值路径 @0xd17911
	}
	if v, exist := c.Get("path"); exist && v != nil { // 键 0x10e9f1f(4B) @0xd178d7/0xd178de；CALL RDX @0xd178e3
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd178f5；失配 JNZ @0xd178f8 → panicdottypeE（0x40f940）@0xd17925；取值 [RBX]/[RBX+8] @0xd178fa/0xd178fd
	}
	return "" // 零值路径 @0xd17907（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd17ae0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:74。外部应用键读取器（48 指令，4 入边/4 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "external_app"（0x10f9d59 len 0xc @0xd17b17/0xd17b1e，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd17b38 → panicdottypeE @0xd17b65。
func ExternalAppString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd17b00；TEST AL @0xd17b05
		return "" // 零值路径 @0xd17b51
	}
	if v, exist := c.Get("external_app"); exist && v != nil { // 键 0x10f9d59(12B) @0xd17b17/0xd17b1e；CALL RDX @0xd17b23
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd17b35；失配 JNZ @0xd17b38 → panicdottypeE（0x40f940）@0xd17b65；取值 [RBX]/[RBX+8] @0xd17b3a/0xd17b3d
	}
	return "" // 零值路径 @0xd17b47（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd17ba0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:87。应用名键读取器（48 指令，4 入边/4 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "app_name"（0x10f5647 len 0x8 @0xd17bd7/0xd17bde，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd17bf8 → panicdottypeE @0xd17c25。
func AppNameString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd17bc0；TEST AL @0xd17bc5
		return "" // 零值路径 @0xd17c11
	}
	if v, exist := c.Get("app_name"); exist && v != nil { // 键 0x10f5647(8B) @0xd17bd7/0xd17bde；CALL RDX @0xd17be3
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd17bf5；失配 JNZ @0xd17bf8 → panicdottypeE（0x40f940）@0xd17c25；取值 [RBX]/[RBX+8] @0xd17bfa/0xd17bfd
	}
	return "" // 零值路径 @0xd17c07（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd17d20 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:113。消息体键读取器（48 指令，4 入边/3 调用方）：与 RequestIdString 同族骨架，差异仅键 "messages"（0x10f568f len 0x8 @0xd17d57/0xd17d5e，与 ParamMessageOuterString 真值键同 VA 同串，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd17d78 → panicdottypeE @0xd17da5。
func ParamMessageString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd17d40；TEST AL @0xd17d45
		return "" // 零值路径 @0xd17d91
	}
	if v, exist := c.Get("messages"); exist && v != nil { // 键 0x10f568f(8B) @0xd17d57/0xd17d5e；CALL RDX @0xd17d63
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd17d75；失配 JNZ @0xd17d78 → panicdottypeE（0x40f940）@0xd17da5；取值 [RBX]/[RBX+8] @0xd17d7a/0xd17d7d
	}
	return "" // 零值路径 @0xd17d87（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd17f80 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:157。系统提示词 ID 键读取器（48 指令，1 入边/1 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "system_prompt_id"（0x10fe1d8 len 0x10 @0xd17fb7/0xd17fbe，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd17fd8 → panicdottypeE @0xd18005。
func ParamSystemPromptIdString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd17fa0；TEST AL @0xd17fa5
		return "" // 零值路径 @0xd17ff1
	}
	if v, exist := c.Get("system_prompt_id"); exist && v != nil { // 键 0x10fe1d8(16B) @0xd17fb7/0xd17fbe；CALL RDX @0xd17fc3
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd17fd5；失配 JNZ @0xd17fd8 → panicdottypeE（0x40f940）@0xd18005；取值 [RBX]/[RBX+8] @0xd17fda/0xd17fdd
	}
	return "" // 零值路径 @0xd17fe7（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd18040 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:170。用户提示词 ID 键读取器（48 指令，2 入边/2 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "user_prompt_id"（0x10fbded len 0xe @0xd18077/0xd1807e，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd18098 → panicdottypeE @0xd180c5。
func ParamUserPromptIdString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd18060；TEST AL @0xd18065
		return "" // 零值路径 @0xd180b1
	}
	if v, exist := c.Get("user_prompt_id"); exist && v != nil { // 键 0x10fbded(14B) @0xd18077/0xd1807e；CALL RDX @0xd18083
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd18095；失配 JNZ @0xd18098 → panicdottypeE（0x40f940）@0xd180c5；取值 [RBX]/[RBX+8] @0xd1809a/0xd1809d
	}
	return "" // 零值路径 @0xd180a7（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd18100 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:183。用户提示词版本键读取器（48 指令，2 入边/2 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "user_prompt_id_version"（0x1105d46 len 0x16 @0xd18137/0xd1813e，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd18158 → panicdottypeE @0xd18185。
func ParamUserPromptIdVersionString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd18120；TEST AL @0xd18125
		return "" // 零值路径 @0xd18171
	}
	if v, exist := c.Get("user_prompt_id_version"); exist && v != nil { // 键 0x1105d46(22B) @0xd18137/0xd1813e；CALL RDX @0xd18143
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd18155；失配 JNZ @0xd18158 → panicdottypeE（0x40f940）@0xd18185；取值 [RBX]/[RBX+8] @0xd1815a/0xd1815d
	}
	return "" // 零值路径 @0xd18167（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd181c0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:196。系统提示词模板参数键读取器（48 指令，3 入边/2 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "system_prompt_tpl_param"（0x11072e9 len 0x17 @0xd181f7/0xd181fe，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd18218 → panicdottypeE @0xd18245。
func ParamSystemPromptTplParamString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd181e0；TEST AL @0xd181e5
		return "" // 零值路径 @0xd18231
	}
	if v, exist := c.Get("system_prompt_tpl_param"); exist && v != nil { // 键 0x11072e9(23B) @0xd181f7/0xd181fe；CALL RDX @0xd18203
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd18215；失配 JNZ @0xd18218 → panicdottypeE（0x40f940）@0xd18245；取值 [RBX]/[RBX+8] @0xd1821a/0xd1821d
	}
	return "" // 零值路径 @0xd18227（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd18280 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:209。用户提示词模板参数键读取器（48 指令，4 入边/3 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "user_prompt_tpl_param"（0x1104abf len 0x15 @0xd182b7/0xd182be，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd182d8 → panicdottypeE @0xd18305。
func ParamUserPromptTplParamString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd182a0；TEST AL @0xd182a5
		return "" // 零值路径 @0xd182f1
	}
	if v, exist := c.Get("user_prompt_tpl_param"); exist && v != nil { // 键 0x1104abf(21B) @0xd182b7/0xd182be；CALL RDX @0xd182c3
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd182d5；失配 JNZ @0xd182d8 → panicdottypeE（0x40f940）@0xd18305；取值 [RBX]/[RBX+8] @0xd182da/0xd182dd
	}
	return "" // 零值路径 @0xd182e7（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd18340 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:222。POT 变量拼接键读取器（家族偏差实例）（60 指令，2 入边/2 调用方，家族唯一带业务实参）：键拼接——
// 前缀常量 "pot_"（0x10ea9eb len 0x4 @0xd18371/0xd18378，ELF 直读逐字一致）与实参 potVal 经
// runtime.concatstring2（0x459480 @0xd18387，buf=nil 入口 XOR EAX @0xd1836f）拼接后作 Get 键；
// 断言失配 JNZ @0xd183b5 → panicdottypeE @0xd183e2。
func PotVarString(c gin_core.Context, potVal string) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd18366；TEST AL @0xd1836b
		return "" // 零值路径 @0xd183ce
	}
	key := "pot_" + potVal                         // 拼接：buf=nil XOR EAX,EAX @0xd1836f；前缀 @0xd18371/0xd18378；potVal 装参 @0xd1837d/0xd18382；CALL 0x459480 @0xd18387
	if v, exist := c.Get(key); exist && v != nil { // itab Get 槽 @0xd18391；CALL RDX @0xd183a0
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd183b2；失配 JNZ @0xd183b5 → panicdottypeE（0x40f940）@0xd183e2；取值 [RBX]/[RBX+8] @0xd183b7/0xd183ba
	}
	return "" // 零值路径 @0xd183c4（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd18420 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:234。用户键读取器（48 指令，2 入边/2 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "user"（0x10ea553 len 0x4 @0xd18457/0xd1845e，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd18478 → panicdottypeE @0xd184a5。
func ParamUserString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd18440；TEST AL @0xd18445
		return "" // 零值路径 @0xd18491
	}
	if v, exist := c.Get("user"); exist && v != nil { // 键 0x10ea553(4B) @0xd18457/0xd1845e；CALL RDX @0xd18463
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd18475；失配 JNZ @0xd18478 → panicdottypeE（0x40f940）@0xd184a5；取值 [RBX]/[RBX+8] @0xd1847a/0xd1847d
	}
	return "" // 零值路径 @0xd18487（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd184e0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:246。补全结果键读取器（48 指令，4 入边/4 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "reply_rst"（0x10f6947 len 0x9 @0xd18517/0xd1851e，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd18538 → panicdottypeE @0xd18565。
func CompletionReplyRstString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd18500；TEST AL @0xd18505
		return "" // 零值路径 @0xd18551
	}
	if v, exist := c.Get("reply_rst"); exist && v != nil { // 键 0x10f6947(9B) @0xd18517/0xd1851e；CALL RDX @0xd18523
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd18535；失配 JNZ @0xd18538 → panicdottypeE（0x40f940）@0xd18565；取值 [RBX]/[RBX+8] @0xd1853a/0xd1853d
	}
	return "" // 零值路径 @0xd18547（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd185a0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:259。补全结果来源键读取器（48 指令，2 入边/2 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "reply_rst_source"（0x10fe758 len 0x10 @0xd185d7/0xd185de，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd185f8 → panicdottypeE @0xd18625。
func CompletionReplyRstSourceString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd185c0；TEST AL @0xd185c5
		return "" // 零值路径 @0xd18611
	}
	if v, exist := c.Get("reply_rst_source"); exist && v != nil { // 键 0x10fe758(16B) @0xd185d7/0xd185de；CALL RDX @0xd185e3
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd185f5；失配 JNZ @0xd185f8 → panicdottypeE（0x40f940）@0xd18625；取值 [RBX]/[RBX+8] @0xd185fa/0xd185fd
	}
	return "" // 零值路径 @0xd18607（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd19c20 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:660。HTTP 响应键读取器（48 指令，2 入边/1 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "http_res"（0x10f5b27 len 0x8 @0xd19c57/0xd19c5e，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd19c78 → panicdottypeE @0xd19ca5。
func HttpResString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd19c40；TEST AL @0xd19c45
		return "" // 零值路径 @0xd19c91
	}
	if v, exist := c.Get("http_res"); exist && v != nil { // 键 0x10f5b27(8B) @0xd19c57/0xd19c5e；CALL RDX @0xd19c63
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd19c75；失配 JNZ @0xd19c78 → panicdottypeE（0x40f940）@0xd19ca5；取值 [RBX]/[RBX+8] @0xd19c7a/0xd19c7d
	}
	return "" // 零值路径 @0xd19c87（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd19ce0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:673。HTTP 请求键读取器（48 指令，1 入边/1 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "http_req"（0x10f563f len 0x8 @0xd19d17/0xd19d1e，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd19d38 → panicdottypeE @0xd19d65。
func HttpReqString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd19d00；TEST AL @0xd19d05
		return "" // 零值路径 @0xd19d51
	}
	if v, exist := c.Get("http_req"); exist && v != nil { // 键 0x10f563f(8B) @0xd19d17/0xd19d1e；CALL RDX @0xd19d23
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd19d35；失配 JNZ @0xd19d38 → panicdottypeE（0x40f940）@0xd19d65；取值 [RBX]/[RBX+8] @0xd19d3a/0xd19d3d
	}
	return "" // 零值路径 @0xd19d47（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd19da0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:686。目标 URL 键读取器（48 指令，1 入边/1 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "dst_url"（0x10f4231 len 0x7 @0xd19dd7/0xd19dde，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd19df8 → panicdottypeE @0xd19e25。
func DstUrlString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd19dc0；TEST AL @0xd19dc5
		return "" // 零值路径 @0xd19e11
	}
	if v, exist := c.Get("dst_url"); exist && v != nil { // 键 0x10f4231(7B) @0xd19dd7/0xd19dde；CALL RDX @0xd19de3
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd19df5；失配 JNZ @0xd19df8 → panicdottypeE（0x40f940）@0xd19e25；取值 [RBX]/[RBX+8] @0xd19dfa/0xd19dfd
	}
	return "" // 零值路径 @0xd19e07（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd1aca0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:1037。检索白名单答案键读取器（48 指令，3 入边/2 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "retrieval_white_answer"（0x1105d72 len 0x16 @0xd1acd7/0xd1acde，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd1acf8 → panicdottypeE @0xd1ad25。
func RetrievalWhiteAnswer(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1acc0；TEST AL @0xd1acc5
		return "" // 零值路径 @0xd1ad11
	}
	if v, exist := c.Get("retrieval_white_answer"); exist && v != nil { // 键 0x1105d72(22B) @0xd1acd7/0xd1acde；CALL RDX @0xd1ace3
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd1acf5；失配 JNZ @0xd1acf8 → panicdottypeE（0x40f940）@0xd1ad25；取值 [RBX]/[RBX+8] @0xd1acfa/0xd1acfd
	}
	return "" // 零值路径 @0xd1ad07（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd1ae20 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:1067。组织 ID 键读取器（48 指令，3 入边/3 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "org_id"（0x10f2554 len 0x6 @0xd1ae57/0xd1ae5e，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd1ae78 → panicdottypeE @0xd1aea5。
func OrgId(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1ae40；TEST AL @0xd1ae45
		return "" // 零值路径 @0xd1ae91
	}
	if v, exist := c.Get("org_id"); exist && v != nil { // 键 0x10f2554(6B) @0xd1ae57/0xd1ae5e；CALL RDX @0xd1ae63
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd1ae75；失配 JNZ @0xd1ae78 → panicdottypeE（0x40f940）@0xd1aea5；取值 [RBX]/[RBX+8] @0xd1ae7a/0xd1ae7d
	}
	return "" // 零值路径 @0xd1ae87（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd1b060 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:1106。API 键动作键读取器（48 指令，1 入边/1 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "api-key-action"（0x10fc24d len 0xe @0xd1b097/0xd1b09e，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd1b0b8 → panicdottypeE @0xd1b0e5。
func ApiKeyActionString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1b080；TEST AL @0xd1b085
		return "" // 零值路径 @0xd1b0d1
	}
	if v, exist := c.Get("api-key-action"); exist && v != nil { // 键 0x10fc24d(14B) @0xd1b097/0xd1b09e；CALL RDX @0xd1b0a3
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd1b0b5；失配 JNZ @0xd1b0b8 → panicdottypeE（0x40f940）@0xd1b0e5；取值 [RBX]/[RBX+8] @0xd1b0ba/0xd1b0bd
	}
	return "" // 零值路径 @0xd1b0c7（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd1b1e0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:1132。实际模型名键读取器（48 指令，4 入边/4 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "real_model"（0x10f8222 len 0xa @0xd1b217/0xd1b21e，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd1b238 → panicdottypeE @0xd1b265。
func RealModelString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1b200；TEST AL @0xd1b205
		return "" // 零值路径 @0xd1b251
	}
	if v, exist := c.Get("real_model"); exist && v != nil { // 键 0x10f8222(10B) @0xd1b217/0xd1b21e；CALL RDX @0xd1b223
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd1b235；失配 JNZ @0xd1b238 → panicdottypeE（0x40f940）@0xd1b265；取值 [RBX]/[RBX+8] @0xd1b23a/0xd1b23d
	}
	return "" // 零值路径 @0xd1b247（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd1b2a0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:1145。代理模型名键读取器（48 指令，2 入边/2 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "proxy_model"（0x10f92ee len 0xb @0xd1b2d7/0xd1b2de，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd1b2f8 → panicdottypeE @0xd1b325。
func ProxyModelString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1b2c0；TEST AL @0xd1b2c5
		return "" // 零值路径 @0xd1b311
	}
	if v, exist := c.Get("proxy_model"); exist && v != nil { // 键 0x10f92ee(11B) @0xd1b2d7/0xd1b2de；CALL RDX @0xd1b2e3
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd1b2f5；失配 JNZ @0xd1b2f8 → panicdottypeE（0x40f940）@0xd1b325；取值 [RBX]/[RBX+8] @0xd1b2fa/0xd1b2fd
	}
	return "" // 零值路径 @0xd1b307（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd1b360 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:1184。MM API 用户键读取器（48 指令，1 入边/1 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "mm_api_user"（0x10f92f9 len 0xb @0xd1b397/0xd1b39e，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd1b3b8 → panicdottypeE @0xd1b3e5。
func MMApiUserString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1b380；TEST AL @0xd1b385
		return "" // 零值路径 @0xd1b3d1
	}
	if v, exist := c.Get("mm_api_user"); exist && v != nil { // 键 0x10f92f9(11B) @0xd1b397/0xd1b39e；CALL RDX @0xd1b3a3
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd1b3b5；失配 JNZ @0xd1b3b8 → panicdottypeE（0x40f940）@0xd1b3e5；取值 [RBX]/[RBX+8] @0xd1b3ba/0xd1b3bd
	}
	return "" // 零值路径 @0xd1b3c7（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd1b420 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:1197。MM API 请求 ID 键读取器（48 指令，1 入边/1 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "mm_api_qid"（0x10f822c len 0xa @0xd1b457/0xd1b45e，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd1b478 → panicdottypeE @0xd1b4a5。
func MMApiQidString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1b440；TEST AL @0xd1b445
		return "" // 零值路径 @0xd1b491
	}
	if v, exist := c.Get("mm_api_qid"); exist && v != nil { // 键 0x10f822c(10B) @0xd1b457/0xd1b45e；CALL RDX @0xd1b463
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd1b475；失配 JNZ @0xd1b478 → panicdottypeE（0x40f940）@0xd1b4a5；取值 [RBX]/[RBX+8] @0xd1b47a/0xd1b47d
	}
	return "" // 零值路径 @0xd1b487（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd1b4e0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:1210。MM API 消息 ID 键读取器（48 指令，1 入边/1 调用方）：与 RequestIdString 同族骨架，
// 差异仅键常量 "mm_api_mid"（0x10f8236 len 0xa @0xd1b517/0xd1b51e，ELF 直读逐字一致）；
// 断言失配 JNZ @0xd1b538 → panicdottypeE @0xd1b565。
func MMApiMidString(c gin_core.Context) string {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1b500；TEST AL @0xd1b505
		return "" // 零值路径 @0xd1b551
	}
	if v, exist := c.Get("mm_api_mid"); exist && v != nil { // 键 0x10f8236(10B) @0xd1b517/0xd1b51e；CALL RDX @0xd1b523
		return v.(string) // 单值断言：CMP RAX,0xf3a4c0 @0xd1b535；失配 JNZ @0xd1b538 → panicdottypeE（0x40f940）@0xd1b565；取值 [RBX]/[RBX+8] @0xd1b53a/0xd1b53d
	}
	return "" // 零值路径 @0xd1b547（!exist ‖ eface==nil：TEST CL/TEST RAX JZ）
}

// Reconstruction of FUNC-0xd18660 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:272。降级等级键读取器（47 指令，10 入边/2 调用方，B25 int 断言族首例：描述符 0xf3a640
// size=8/kind=2 ELF 直读）：与 ApiKeyNameString 同族骨架，差异仅键常量 "demote_level"
// （0x10fa335 len 0xc @0xd18697/0xd1869e，ELF 直读逐字一致）；断言失配 JNZ @0xd186b8 →
// panicdottypeE @0xd186e0（0xf74b20 @0xd186d6）。
func DemoteLevelInt(c gin_core.Context) int {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd18680；TEST AL,AL @0xd18685
		return 0 // 零值块 @0xd186cb（XOR EAX,EAX）
	}
	v, exist := c.Get("demote_level") // 键 0x10fa335(12B) @0xd18697/0xd1869e；CALL RDX @0xd186a3
	if !exist || v == nil {           // TEST CL,CL @0xd186a5；TEST RAX,RAX @0xd186a9
		return 0 // XOR EAX,EAX @0xd186c3
	}
	return v.(int) // 单值断言：CMP RAX,0xf3a640 @0xd186b5；失配 JNZ @0xd186b8 → panicdottypeE（0x40f940）@0xd186e0；取值 [RBX] @0xd186ba
}

// Reconstruction of FUNC-0xd187e0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:298。创建时间键读取器（47 指令，15 入边/11 调用方，so_model_repo GetResult/GetResultNotStream
// 与 chat_service 双域）：与 DemoteLevelInt 同族骨架，差异仅键常量 "created"（0x10f3cea len 0x7
// @0xd18817/0xd1881e，ELF 直读逐字一致）；断言失配 JNZ @0xd18838 → panicdottypeE @0xd18860
// （0xf74b20 @0xd18856）。
func CreatedInt(c gin_core.Context) int {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd18800；TEST AL,AL @0xd18805
		return 0 // 零值块 @0xd1884b（XOR EAX,EAX）
	}
	v, exist := c.Get("created") // 键 0x10f3cea(7B) @0xd18817/0xd1881e；CALL RDX @0xd18823
	if !exist || v == nil {      // TEST CL,CL @0xd18825；TEST RAX,RAX @0xd18829
		return 0 // XOR EAX,EAX @0xd18843
	}
	return v.(int) // 单值断言：CMP RAX,0xf3a640 @0xd18835；失配 JNZ @0xd18838 → panicdottypeE（0x40f940）@0xd18860；取值 [RBX] @0xd1883a
}

// Reconstruction of FUNC-0xd1a520 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:907。提示词 token 计量键读取器（47 指令，53 入边全 CALL_DIRECT：chat_service 44 +
// middleware 5 + openai_model_repo 2 + so_model_repo 2，全库 token 计量主读取器/组内最高扇入）：
// 与 DemoteLevelInt 同族骨架，差异仅键常量 "prompt_tokens"（0x10faed6 len 0xd @0xd1a557/0xd1a55e，
// ELF 直读逐字一致）；断言失配 JNZ @0xd1a578 → panicdottypeE @0xd1a5a0（0xf74b20 @0xd1a596）。
func PromptTokensInt(c gin_core.Context) int {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1a540；TEST AL,AL @0xd1a545
		return 0 // 零值块 @0xd1a58b（XOR EAX,EAX）
	}
	v, exist := c.Get("prompt_tokens") // 键 0x10faed6(13B) @0xd1a557/0xd1a55e；CALL RDX @0xd1a563
	if !exist || v == nil {            // TEST CL,CL @0xd1a565；TEST RAX,RAX @0xd1a569
		return 0 // XOR EAX,EAX @0xd1a583
	}
	return v.(int) // 单值断言：CMP RAX,0xf3a640 @0xd1a575；失配 JNZ @0xd1a578 → panicdottypeE（0x40f940）@0xd1a5a0；取值 [RBX] @0xd1a57a
}

// Reconstruction of FUNC-0xd1a5e0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:920。提示词缓存命中 token 键读取器（47 指令，35 入边全 CALL_DIRECT 全部 chat_service）：
// 与 PromptTokensInt 同族骨架，差异仅键常量 "prompt_cache_hit_tokens"（0x1107aa3 len 0x17
// @0xd1a617/0xd1a61e，ELF 直读逐字一致）；断言失配 JNZ @0xd1a638 → panicdottypeE @0xd1a660
// （0xf74b20 @0xd1a656）。
func PromptCacheHitTokensInt(c gin_core.Context) int {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1a600；TEST AL,AL @0xd1a605
		return 0 // 零值块 @0xd1a64b（XOR EAX,EAX）
	}
	v, exist := c.Get("prompt_cache_hit_tokens") // 键 0x1107aa3(23B) @0xd1a617/0xd1a61e；CALL RDX @0xd1a623
	if !exist || v == nil {                      // TEST CL,CL @0xd1a625；TEST RAX,RAX @0xd1a629
		return 0 // XOR EAX,EAX @0xd1a643
	}
	return v.(int) // 单值断言：CMP RAX,0xf3a640 @0xd1a635；失配 JNZ @0xd1a638 → panicdottypeE（0x40f940）@0xd1a660；取值 [RBX] @0xd1a63a
}

// Reconstruction of FUNC-0xd1a760 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:946。HTTP 状态码键读取器（45 指令，3 入边/1 调用方 getCompletionTraceLogData，int 族
// 分化实例）：骨架同族（键 "http_code" 0x10f69e9 len 0x9 @0xd1a797/0xd1a79e，ELF 直读逐字一致），
// 分化点：缺键/nil 与 ContextIsNil 双路缺省返回 200 而非 0（MOV EAX,0xc8：@0xd1a7c3 缺键/nil
// 共用块、@0xd1a7ce ContextIsNil 块，HTTP OK 缺省）；断言仍单值失配 panic：JNZ @0xd1a7b8 →
// panicdottypeE @0xd1a7e3（0xf74b20 @0xd1a7dc）。
func HttpCodeInt(c gin_core.Context) int {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1a780；TEST AL,AL @0xd1a785
		return 200 // 缺省块 @0xd1a7ce（MOV EAX,0xc8，HTTP OK 缺省——家族唯一非零缺省）
	}
	v, exist := c.Get("http_code") // 键 0x10f69e9(9B) @0xd1a797/0xd1a79e；CALL RDX @0xd1a7a3
	if !exist || v == nil {        // TEST CL,CL @0xd1a7a5；TEST RAX,RAX @0xd1a7a9
		return 200 // 缺省块 @0xd1a7c3（MOV EAX,0xc8）
	}
	return v.(int) // 单值断言：CMP RAX,0xf3a640 @0xd1a7b5；失配 JNZ @0xd1a7b8 → panicdottypeE（0x40f940）@0xd1a7e3；取值 [RBX] @0xd1a7ba
}

// Reconstruction of FUNC-0xd1a820 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:959。组织维度提示词 token 键读取器（47 指令，8 入边/2 调用方 checkParam/
// checkParamForNoFilter）：与 PromptTokensInt 同族骨架，差异仅键常量 "prompt_org_tokens"
// （0x10ffbe8 len 0x11 @0xd1a857/0xd1a85e，ELF 直读逐字一致）；断言失配 JNZ @0xd1a878 →
// panicdottypeE @0xd1a8a0（0xf74b20 @0xd1a896）。
func PromptOrgTokensInt(c gin_core.Context) int {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1a840；TEST AL,AL @0xd1a845
		return 0 // 零值块 @0xd1a88b（XOR EAX,EAX）
	}
	v, exist := c.Get("prompt_org_tokens") // 键 0x10ffbe8(17B) @0xd1a857/0xd1a85e；CALL RDX @0xd1a863
	if !exist || v == nil {                // TEST CL,CL @0xd1a865；TEST RAX,RAX @0xd1a869
		return 0 // XOR EAX,EAX @0xd1a883
	}
	return v.(int) // 单值断言：CMP RAX,0xf3a640 @0xd1a875；失配 JNZ @0xd1a878 → panicdottypeE（0x40f940）@0xd1a8a0；取值 [RBX] @0xd1a87a
}

// Reconstruction of FUNC-0xd1a8e0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:972。补全 token 计量键读取器（47 指令，25 入边/7 调用方，processMain 10 调用位主用）：
// 与 PromptTokensInt 同族骨架，差异仅键常量 "completion_tokens"（0x10ff599 len 0x11 @0xd1a917/
// 0xd1a91e，ELF 直读逐字一致）；断言失配 JNZ @0xd1a938 → panicdottypeE @0xd1a960（0xf74b20
// @0xd1a956）。
func CompletionTokensInt(c gin_core.Context) int {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1a900；TEST AL,AL @0xd1a905
		return 0 // 零值块 @0xd1a94b（XOR EAX,EAX）
	}
	v, exist := c.Get("completion_tokens") // 键 0x10ff599(17B) @0xd1a917/0xd1a91e；CALL RDX @0xd1a923
	if !exist || v == nil {                // TEST CL,CL @0xd1a925；TEST RAX,RAX @0xd1a929
		return 0 // XOR EAX,EAX @0xd1a943
	}
	return v.(int) // 单值断言：CMP RAX,0xf3a640 @0xd1a935；失配 JNZ @0xd1a938 → panicdottypeE（0x40f940）@0xd1a960；取值 [RBX] @0xd1a93a
}

// Reconstruction of FUNC-0xd1aa60 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:998。管理端请求 ID 键读取器（47 指令，19 入边/12 调用方，跨 router/middleware、
// datasets_repo、chat_service、middleware 四域）：与 PromptTokensInt 同族骨架，差异仅键常量
// "qid"（0x10e9ab4 len 0x3 @0xd1aa97/0xd1aa9e，ELF 直读逐字一致）；断言失配 JNZ @0xd1aab8 →
// panicdottypeE @0xd1aae0（0xf74b20 @0xd1aad6）。
func AdmQidInt(c gin_core.Context) int {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1aa80；TEST AL,AL @0xd1aa85
		return 0 // 零值块 @0xd1aacb（XOR EAX,EAX）
	}
	v, exist := c.Get("qid") // 键 0x10e9ab4(3B) @0xd1aa97/0xd1aa9e；CALL RDX @0xd1aaa3
	if !exist || v == nil {  // TEST CL,CL @0xd1aaa5；TEST RAX,RAX @0xd1aaa9
		return 0 // XOR EAX,EAX @0xd1aac3
	}
	return v.(int) // 单值断言：CMP RAX,0xf3a640 @0xd1aab5；失配 JNZ @0xd1aab8 → panicdottypeE（0x40f940）@0xd1aae0；取值 [RBX] @0xd1aaba
}

// Reconstruction of FUNC-0xd1aee0 (P06-B15) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// intid.go:1080。实际组织 ID 键读取器（47 指令，7 入边/5 调用方）：与 PromptTokensInt 同族骨架，
// 差异仅键常量 "real_org"（0x10f5b2f len 0x8 @0xd1af17/0xd1af1e，ELF 直读逐字一致；键名为
// real_org 非 real_org_id，ELF 直读自证）；断言失配 JNZ @0xd1af38 → panicdottypeE @0xd1af60
// （0xf74b20 @0xd1af56）。
func RealOrgIdInt(c gin_core.Context) int {
	if util.ContextIsNil(c) { // CALL 0xd174c0 @0xd1af00；TEST AL,AL @0xd1af05
		return 0 // 零值块 @0xd1af4b（XOR EAX,EAX）
	}
	v, exist := c.Get("real_org") // 键 0x10f5b2f(8B) @0xd1af17/0xd1af1e；CALL RDX @0xd1af23
	if !exist || v == nil {       // TEST CL,CL @0xd1af25；TEST RAX,RAX @0xd1af29
		return 0 // XOR EAX,EAX @0xd1af43
	}
	return v.(int) // 单值断言：CMP RAX,0xf3a640 @0xd1af35；失配 JNZ @0xd1af38 → panicdottypeE（0x40f940）@0xd1af60；取值 [RBX] @0xd1af3a
}
