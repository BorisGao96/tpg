// Reconstruction of app/internal/router/middleware — param_validate 第二波 B1 批：
// 6 个 checkParamRange 助手 R06 落码（asm-first 逐语义恢复）。
//
// 范围（6 函数，字节升序；analysis/function_reports 五件套为依据面，disassembly.asm 为
// 唯一裁决面）：
//
//	checkParamRangeForImagesSR         FUNC-0xe7b5a0（槽位 576B/113 指令；middle_param_validate.go:2995）
//	checkParamRangeForImagesSimpleDraw FUNC-0xe7bae0（槽位 672B/137；3126）
//	checkParamRangeForImages           FUNC-0xe67060（槽位 704B/177；1005）
//	checkParamRangeForImagesInfer      FUNC-0xe7b7e0（槽位 768B/141；3032）
//	checkParamRangeForAudioSpeech      FUNC-0xe7bd80（槽位 960B/196；3160）
//	checkParamRangeForEvaluate         FUNC-0xe659e0（槽位 1216B/273；826）
//
// 签名裁决（asm+调用方六方互锁；勘误两条）：
//   - 任务面假设「*middleware 方法、返回五元组」被 asm 否证：六符号均为包级函数（asm 头
//     符号无 (*middleware) 接收者形态、帧内零 m 读取），返回 (bool, string)——EAX=bool、
//     RBX:RCX=reason；六调用方 CALL 后紧邻 TEST AL,AL+JNZ（0xe709a0/0xe79f40/0xe66a40/
//     0xe72680/0xe7afe0/0xe63ba0），六条 rel32 自算全过（0xe7099c+0xac04=0xe7b5a0 等）。
//   - 报告「DWARF 原型」（e7b5a0 三指针/e7bae0 四参/e7b7e0 三指针/e7bd80 七参展开）同被
//     asm 否证：真签名为按值收 param 实体——调用方整结构搬到出参区且零寄存器装配
//     （0xe70979-0xe70997 RDI=RSP+duffcopy 0x4746c2、0xe669f9-0xe66a33 word0 手搬+duffcopy
//     0x474698），被调方槽位=字段偏移恒等（>9 整型字实体全栈展开；harness go1.24 对 12 字
//     实体 -S 复现同形 duffcopy-出参区+零寄存器装配）；实体偏移以已交付 entity 头注逐项
//     对位（e67060 十项、e659e0 十项全中，其余三/四/七项全中，见各函数头注）。
//
// 报告-vs-asm 勘误（asm 直证）：
//   - e7bae0 报告伪源码含 initText/initImage nil 分支——asm 直解引用无 nil 检查
//     （0xe7bbd2→len [RDX+8] 0xe7bbda、0xe7bc3a→CMP [RDX+8],0 0xe7bc42），nil 指针原码即
//     panic（Go 源直写 len(*p.InitText) 同形）；报告「nil 通过」语义不成立。
//   - 浮点界 NaN 方向两形并存，源形按 asm Jcc 直证落码：JC 违例/JNC 放行形（NaN 拒收）
//     ⟺ !(v>=lo&&v<=hi)——e67060 guidance_scale/strength、e659e0 全部浮点界；JA 违例/JBE
//     放行形（NaN 通过）⟺ v<lo||v>hi——e7b5a0 factor、e7bd80 volume/speed。报告以
//     v<lo||v>hi 直写 JC 形者（e67060/e659e0）NaN 方向与 asm 不符；NaN 经 JSON 绑定
//     不可达（encoding/json 无 NaN 字面量），仍按 asm 落源形（原源码字面形不可证，置信 B；
//     区间端点行为两形一致均直证，置信 A）。
//
// 整数界全为无符号融合单比较（v-lo ≤ hi-lo unsigned ⟺ lo≤v≤hi，负值按无符号巨数拒收，
// 与违例文案 >=lo<=hi 一致）：width/height [8,2048]、samples [1,4]、num_inference_steps
// [20,50]、seed >0、voice [0,282]、sample_rate [0,24000]、max_tokens(360) [1,2048]、
// top_k [0,1024]、beam/num_beams [1,5]。
//
// 白名单 map 全部调用点现建（无缓存）；除 e7bae0 apply_type（值串无 nil 态、函数顶建）外
// 均 nil-跳过。ELF 字面量/常量 58 串+9 常量逐一按 program header VA→file offset 直读复核：
// 0x1af0e78=1.0/0x1af0f20=2.0/0x1af0f28=3.0/0x1af0f30=4.0/0x1af0f38=7.5/0x1af0f40=15.0/
// 0x1af0f50=-2.0（0x1af0f00=0.5/0x1af0f10=0.9 为 A 批边界复核附带）；白名单键/gpt 表四键/
// 全部违例串见各函数行注；callee 符号 readelf 直证（memequal 0x407780/mapaccess2_faststr
// 0x417a80/mapaccess1_faststr 0x4176c0/mapassign_faststr 0x417e60/countrunes 0x468f20/
// fastrand 0x45a600/strings.Index 0x515200/strconv.FormatInt 0x48d160/concatstring2 0x459480）。
//
// 落码后集成依赖：六助手在 cores_w2.go 无同名占位（占位面仅覆盖 checkParamFor* 核心），
// 本文件直加即可编译；调用方核心（FUNC-0xe70180/0xe79700/0xe66200/0xe71e60/0xe7a7c0/
// 0xe63400）属 B2/C 批后续子波，落码时按本签名按值收参。
//
// ISSUE-P07-010 保持 OPEN。§12 注记：本文件不含凭据/内网地址。
package middleware

import (
	"strconv"
	"strings"
	"unicode/utf8"

	audio_entity "app/internal/web/service/audio_service/entity"
	"app/internal/web/service/chat_service"
	images_entity "app/internal/web/service/images_service/entity"
)

// checkParamRangeForImagesSR — FUNC-0xe7b5a0（middle_param_validate.go:2995；body 570B
// 0xe7b5a0..0xe7b7da excl/槽位 576B；113 指令；帧 0x1b0、argbase=RSP+0x1c0）。调用方
// checkParamForImagesSR FUNC-0xe70180 @0xe70997（0xe7099c+0xac04 自证）。SR 端点三可选字段
// 门：factor ∈[1,4]（NaN 过——JA/JBE 形）、apply_type∈{"noface"}、src_s3∈{"aimember",
// "zhitu"}；三段 nil-跳过。param 实读槽位 Factor@0x28/ApplyType@0x38/SrcS3@0x48 与
// images_entity.ImagesSRParam 交付偏移逐项对位。
func checkParamRangeForImagesSR(param images_entity.ImagesSRParam) (bool, string) {
	if param.Factor != nil && (*param.Factor < 1.0 || *param.Factor > 4.0) { // [param+0x28] TEST 0xe7b5bd→JZ 0xe7b604；MOVSD [RDX] 0xe7b5ca；1.0（[0x1af0e78]）UCOMISD XMM1,XMM0 JA 违例 0xe7b5d6/0xe7b5da（NaN 不跳）；4.0（[0x1af0f30]）UCOMISD XMM0,XMM1 JBE 放行 0xe7b5e4/0xe7b5e8（NaN 取→过）
		return true, "factor参数应>=1且<=4" // 24B@0x11088ac（0xe7b5ef/0xe7b5f6 len 0x18）
	}
	if param.ApplyType != nil { // [param+0x38] CMP 0xe7b604→JZ 0xe7b6b1
		m := map[string]bool{"noface": true}   // 现建 0xe7b613-0xe7b686（duffzero 0x474379@0xe7b64a、fastrand 0x45a600@0xe7b660、mapassign_faststr 0x417e60@0xe7b681 键 6B@0x10f252a）
		if _, ok := m[*param.ApplyType]; !ok { // mapaccess2_faststr 0x417a80@0xe7b6a4；TEST BL 0xe7b6a9 JZ→违例
			return true, "非法参数apply_type" // 22B@0x1105d30（0xe7b7bb/0xe7b7c2 len 0x16）
		}
	}
	if param.SrcS3 != nil { // [param+0x48] CMP 0xe7b6b1→JZ 0xe7b78d 放行
		m := map[string]bool{"aimember": true, "zhitu": true} // 键 8B@0x10f569f/5B@0x10eeee0（assign 0xe7b741/0xe7b761）
		if _, ok := m[*param.SrcS3]; !ok {                    // access 0x417a80@0xe7b784；TEST BL 0xe7b789 JZ→违例
			return true, "非法参数src_s3" // 18B@0x1100a59（0xe7b7a1/0xe7b7a8 len 0x12）
		}
	}
	return false, "" // 放行 0xe7b78d XOR EAX/EBX/ECX；morestack 存根 0xe7b7d0
}

// checkParamRangeForImagesSimpleDraw — FUNC-0xe7bae0（middle_param_validate.go:3126；body 666B
// 0xe7bae0..0xe7bd7a excl/槽位 672B；137 指令；帧 0x1b0、argbase=RSP+0x1c0）。调用方
// checkParamForImagesSimpleDraw FUNC-0xe79700 @0xe79f33。apply_type 值串白名单（函数顶建、
// 值串无 nil 态）+ 互斥二选一子检查：text→InitText 非空且 ≤50 rune；image→InitImage 非空
// 串（两解引用均无 nil 门，asm 直证）；src_s3 白名单 nil-跳过。param 实读槽位
// InitImage@0x10/InitText@0x20/ApplyType@0x28..0x30/SrcS3@0x48 与
// images_entity.ImagesSimpleDrawParam 交付偏移对位。
func checkParamRangeForImagesSimpleDraw(param images_entity.ImagesSimpleDrawParam) (bool, string) {
	m := map[string]bool{"image": true, "text": true} // 函数顶建 0xe7bafd-0xe7bb8a（键 5B@0x10eee77/4B@0x10ea55f，assign 0xe7bb65/0xe7bb85）
	if _, ok := m[param.ApplyType]; !ok {             // 值串直查 RCX=[param+0x28]/RDI=[param+0x30] 0xe7bb8d-0xe7bba9；TEST BL 0xe7bbae JZ→违例
		return true, "非法参数apply_type" // 22B@0x1105d30（0xe7bd5b/0xe7bd62 len 0x16）
	}
	if param.ApplyType == "text" { // len==4 0xe7bbb6 + dword 0x74786574 @0xe7bbca（内联立即数）
		if len(*param.InitText) == 0 || utf8.RuneCountInString(*param.InitText) > 50 { // *InitText@param+0x20 直解引用无 nil 门 0xe7bbd2→len [RDX+8] 0xe7bbda（报告 nil 分支勘误见头注）；len==0→CL=1 0xe7bbe0-0xe7bbea；countrunes 0x468f20@0xe7bbef；CMP 0x32 SETG CL 0xe7bbf4/0xe7bbf8
			return true, "init_text中每个字符串长度应>0，<=50" // 45B@0x1125248（0xe7bc04/0xe7bc0b len 0x2d）
		}
	}
	if param.ApplyType == "image" { // len==5 0xe7bc19 + dword 0x67616d69 @0xe7bc2c + byte 'e' 0xe7bc34
		if len(*param.InitImage) == 0 { // *InitImage@param+0x10 直解引用无 nil 门 0xe7bc3a→CMP [RDX+8],0 JNZ 放行 0xe7bc42
			return true, "init_image中每个字符串长度应>0" // 39B@0x111e28d（0xe7bc4e/0xe7bc55 len 0x27）
		}
	}
	if param.SrcS3 != nil { // [param+0x48] CMP 0xe7bc63→JZ 0xe7bd2d 放行
		m := map[string]bool{"aimember": true, "zhitu": true} // 键同 SR 助手（assign 0xe7bce1/0xe7bd01）
		if _, ok := m[*param.SrcS3]; !ok {                    // access 0x417a80@0xe7bd24
			return true, "非法参数src_s3" // 18B@0x1100a59（0xe7bd41/0xe7bd48 len 0x12）
		}
	}
	return false, "" // 放行 0xe7bd2d；morestack 存根 0xe7bd70
}

// checkParamRangeForImages — FUNC-0xe67060（middle_param_validate.go:1005；body 683B
// 0xe67060..0xe6730b excl/槽位 704B；177 指令；帧 0x10、argbase=RSP+0x20）。调用方
// checkParamForImages FUNC-0xe66200 @0xe66a33。Text2Img 十段顺序守卫链：Style 五枚举
// 立即数 switch（非 map，"" 不匹配任何枚举→违例）+ 双 countrunes ≤1000 + 六整数界
// 无符号融合 + 双浮点界 NaN 拒收形。param 实读槽位 Style@0x10/Prompt@0x20/
// NegativePrompt@0x30/Width@0x50/Height@0x58/Samples@0x60/NumInferenceSteps@0x68/
// Seed@0x70/GuidanceScale@0x78/Strength@0x90 与 images_entity.ImagesText2ImgParam
// 交付偏移十项全中。
func checkParamRangeForImages(param images_entity.ImagesText2ImgParam) (bool, string) {
	switch param.Style { // [param+0x10/0x18] 0xe67072/0xe67077；立即数枚举链（非白名单 map）
	case "papercut": // len==8 qword 0x7475637265706170 @0xe67080-0xe67093
	case "realistic": // len==9 qword 0x697473696c616572+byte 0x63 @0xe67095-0xe670ae
	case "cartoon": // len==7 dword 0x74726163+word 0x6f6f+byte 0x6e @0xe670b0-0xe670ca
	case "CG": // len==2 word 0x4743 @0xe670cc-0xe670d7
	case "realistic3": // len==10 qword+word 0x3363 @0xe670d9-0xe670f4
	default:
		return true, "style参数指定的风格不支持" // 35B@0x111819a（0xe670fb/0xe67102 len 0x23）
	}
	if utf8.RuneCountInString(param.Prompt) > 1000 { // [param+0x20/0x28] countrunes 0x468f20@0xe67117；CMP 0x3e8 JG 0xe67120→违例
		return true, "prompt参数最多1000个字符" // 31B@0x111234c（0xe672ef/0xe672f6 len 0x1f）
	}
	if utf8.RuneCountInString(param.NegativePrompt) > 1000 { // [param+0x30/0x38] 0xe6712c-0xe67136；JG 0xe67140→违例
		return true, "negative_prompt参数最多1000个字符" // 40B@0x111f777（0xe672d8/0xe672df len 0x28）
	}
	if param.Width != nil && (*param.Width < 8 || *param.Width > 2048) { // [param+0x50] TEST/JZ 0xe6714c-0xe67154；解引用 ADD -8 CMP 0x7f8(2040) JBE 放行 0xe67159-0xe67167（无符号融合 [8,2048]）
		return true, "width参数应>=8，<=2048" // 26B@0x110b1fd（0xe6716e/0xe67175 len 0x1a）
	}
	if param.Height != nil && (*param.Height < 8 || *param.Height > 2048) { // [param+0x58] 0xe67181-0xe67189；同形 0xe6718b-0xe67199
		return true, "height参数应>=8，<=2048" // 27B@0x110c7f2（0xe671a0/0xe671a7 len 0x1b）
	}
	if param.Samples != nil && (*param.Samples < 1 || *param.Samples > 4) { // [param+0x60] DEC CMP 3 JBE 放行 0xe671bf-0xe671c9（[1,4]）
		return true, "samples参数应>=1，<=4" // 25B@0x1109cac（0xe671d0/0xe671d7 len 0x19）
	}
	if param.NumInferenceSteps != nil && (*param.NumInferenceSteps < 20 || *param.NumInferenceSteps > 50) { // [param+0x68] ADD -0x14 CMP 0x1e JBE 放行 0xe671ef-0xe671fa（[20,50]）
		return true, "num_inference_steps参数应>=20，<=50" // 39B@0x111e266（0xe67201/0xe67208 len 0x27）
	}
	if param.Seed != nil && *param.Seed <= 0 { // [param+0x70] CMP [RDX],0 JG 放行 0xe67225/0xe67229——要求 >0
		return true, "seed参数应>0" // 15B@0x10fce6a（0xe67230/0xe67237 len 0xf）
	}
	if param.GuidanceScale != nil && !(*param.GuidanceScale >= 7.5 && *param.GuidanceScale <= 15.0) { // [param+0x78]；7.5（[0x1af0f38]）UCOMISD XMM0,XMM1 JC 违例 0xe6725b/0xe67260（NaN→CF=1→拒）；15.0（[0x1af0f40]）UCOMISD XMM1,XMM0 JNC 放行 0xe6726a/0xe6726e（NaN 拒收=负形源，报告直写形勘误见头注）
		return true, "guidance_scale参数应>=7.5，<=15" // 35B@0x11181bd（0xe67275/0xe6727c len 0x23）
	}
	if param.Strength != nil && !(*param.Strength >= 0 && *param.Strength <= 1) { // [param+0x90]；XORPS 0.0 UCOMISD XMM0,XMM1 JC 违例 0xe6729b/0xe672a0；1.0（[0x1af0e78]）UCOMISD XMM1,XMM0 JNC 放行 0xe672aa/0xe672ae（NaN 拒收形）
		return true, "strength参数应>=0，<=1" // 26B@0x110b217（0xe672b5/0xe672bc len 0x1a）
	}
	return false, "" // 放行 0xe672c7 三寄存器清零；morestack 存根 0xe67301
}

// checkParamRangeForImagesInfer — FUNC-0xe7b7e0（middle_param_validate.go:3032；body 756B
// 0xe7b7e0..0xe7bad4 excl/槽位 768B；141 指令；帧 0x278、argbase=RSP+0x288）。调用方
// checkParamForImagesInfer FUNC-0xe71e60 @0xe72677。Infer 端点三可选字段白名单门（与 SR
// 助手骨架逐指令同构，差异=键集/违例串/槽位）：apply_type∈{"human","object"}、
// select_output∈{"matting_only"}（Infer 端点专属值，与 SelectOutput enums:"url,base64"
// tag 不同族——asm 键串实读）、src_s3 同族。param 实读槽位 ApplyType@0x28/SelectOutput@0x48/
// SrcS3@0x50 与 images_entity.ImagesInferParam 交付偏移对位。
func checkParamRangeForImagesInfer(param images_entity.ImagesInferParam) (bool, string) {
	if param.ApplyType != nil { // [param+0x28] CMP 0xe7b7fd→JZ 0xe7b8e8
		m := map[string]bool{"human": true, "object": true} // 现建 0xe7b80c-0xe7b8b2（键 5B@0x10eeeef/6B@0x10f0064，assign 0xe7b88a/0xe7b8ad）
		if _, ok := m[*param.ApplyType]; !ok {              // 解引用 [RAX]/[RAX+8] 0xe7b8bd-0xe7b8c4；access 0x417a80@0xe7b8d3；TEST BL 0xe7b8e0 JZ→违例
			return true, "非法参数apply_type" // 22B@0x1105d30（0xe7bab5/0xe7babc len 0x16）
		}
	}
	if param.SelectOutput != nil { // [param+0x48] CMP 0xe7b8e8→JZ 0xe7b991
		m := map[string]bool{"matting_only": true} // 现建 0xe7b8f7-0xe7b966（键 12B@0x10f9da1 len 0xc，assign 0xe7b961）
		if _, ok := m[*param.SelectOutput]; !ok {  // access 0x417a80@0xe7b984
			return true, "非法参数select_output" // 25B@0x1109cde（0xe7ba9b/0xe7baa2 len 0x19）
		}
	}
	if param.SrcS3 != nil { // [param+0x50] CMP 0xe7b991→JZ 0xe7ba6d 放行
		m := map[string]bool{"aimember": true, "zhitu": true} // 键同 SR 助手（assign 0xe7ba21/0xe7ba41）
		if _, ok := m[*param.SrcS3]; !ok {                    // access 0x417a80@0xe7ba64
			return true, "非法参数src_s3" // 18B@0x1100a59（0xe7ba81/0xe7ba88 len 0x12）
		}
	}
	return false, "" // 放行 0xe7ba6d；morestack 存根 0xe7baca
}

// checkParamRangeForAudioSpeech — FUNC-0xe7bd80（middle_param_validate.go:3160；body 954B
// 0xe7bd80..0xe7c13a excl/槽位 960B；196 指令；帧 0x1b0、argbase=RSP+0x1c0）。调用方
// checkParamForAudioSpeech FUNC-0xe7a7c0 @0xe7afd7。AudioSpeech 七段顺序门：input 值串
// 非空且 ≤10000 rune、gender 值串白名单（必查）、voice/sample_rate 整数界无符号融合
// [0,282]/[0,24000]（负值按无符号巨数拒收，文案 >=0 一致）、volume/speed 浮点界
// [0,3.0]（NaN 过——JA/JBE 形，0.0/3.0 常量两路汇入复用 0xe7bf34/0xe7bf37）、
// response_format 七值白名单。param 实读槽位 Input@0x10/Gender@0x20/Voice@0x30/
// SampleRate@0x38/Volume@0x40/Speed@0x48/ResponseFormat@0x58（0x50=SafetyChecker 跳过）
// 与 audio_entity.AudioSpeechParam 交付偏移对位。
func checkParamRangeForAudioSpeech(param audio_entity.AudioSpeechParam) (bool, string) {
	if param.Input == "" || utf8.RuneCountInString(param.Input) > 10000 { // len [param+0x18] TEST RBX 0xe7bd9d JZ 违例；ptr [param+0x10] countrunes 0x468f20@0xe7bdb2；CMP 0x2710(10000) JLE 放行 0xe7bdb7/0xe7bdbd
		return true, "input中每个字符串长度应>0，<=10000" // 44B@0x1123efc（0xe7bdc4/0xe7bdcb len 0x2c）
	}
	m := map[string]bool{"female": true, "male": true} // 现建 0xe7bdd9-0xe7be66（键 6B@0x10f2530/4B@0x10ea56b，assign 0xe7be41/0xe7be61）
	if _, ok := m[param.Gender]; !ok {                 // 值串直查 RCX=[param+0x20]/RDI=[param+0x28] 0xe7be69-0xe7be85；TEST BL 0xe7be8a JZ→违例
		return true, "非法参数gender" // 18B@0x1100a6b（0xe7c11b/0xe7c122 len 0x12）
	}
	if param.Voice != nil && (*param.Voice < 0 || *param.Voice > 282) { // [param+0x30] TEST/JZ 0xe7be92-0xe7be9d；CMP [RDX],0x11a(282) JBE 放行 0xe7be9f/0xe7bea6（无符号融合 [0,282]）
		return true, "voice参数应>=0且<=282" // 25B@0x1109cf7（0xe7bead/0xe7beb4 len 0x19）
	}
	if param.SampleRate != nil && (*param.SampleRate < 0 || *param.SampleRate > 24000) { // [param+0x38] TEST/JZ 0xe7bec2-0xe7becd；CMP [RDX],0x5dc0(24000) JBE 放行 0xe7becf/0xe7bed6（[0,24000]）
		return true, "sample_rate参数应>=0且<=24000" // 33B@0x1115461（0xe7bedd/0xe7bee4 len 0x21）
	}
	if param.Volume != nil { // [param+0x40] TEST/JZ→常量汇入 0xe7bef2-0xe7befd
		v := *param.Volume // MOVSD 0xe7beff；0.0 XORPS UCOMISD XMM1,XMM0 JA 违例 0xe7bf03-0xe7bf0a（NaN 不跳）；3.0（[0x1af0f28]）XMM2 UCOMISD XMM0,XMM2 JBE 放行 0xe7bf0c-0xe7bf18（NaN 取→过）
		if v < 0 || v > 3.0 {
			return true, "volume参数应>=0且<=3.0" // 26B@0x110b265（0xe7bf1f/0xe7bf26 len 0x1a）
		}
	}
	if param.Speed != nil { // [param+0x48] TEST/JZ 0xe7bf3f-0xe7bf4a；0.0/3.0 寄存器值自 volume 块两路汇入复用（nil 路 0xe7bf34 XORPS/0xe7bf37 MOVSD 重载）
		s := *param.Speed // MOVSD 0xe7bf4c；UCOMISD XMM1,XMM0 JA 违例 0xe7bf50/0xe7bf54；UCOMISD XMM0,XMM2 JBE 放行 0xe7bf56/0xe7bf5a（NaN 过）
		if s < 0 || s > 3.0 {
			return true, "speed参数应>=0且<=3.0" // 25B@0x1109d10（0xe7bf61/0xe7bf68 len 0x19）
		}
	}
	if param.ResponseFormat != nil { // [param+0x58] CMP 0xe7bf76→JZ 0xe7c0ed 放行
		m := map[string]bool{"base64": true, "mp3": true, "opus": true, "aac": true, "flac": true, "wav": true, "pcm": true} // 现建 0xe7bf86-0xe7c0c6（七键按字面序 assign 0xe7c001-0xe7c0c1：6B@0x10f2476/3B@0x10e9955/4B@0x10ea56f/3B@0x10e9958/4B@0x10ea573/3B@0x10e995b/3B@0x10e995e）
		if _, ok := m[*param.ResponseFormat]; !ok {                                                                          // access 0x417a80@0xe7c0e4
			return true, "非法参数response_format，仅支持base64, mp3, opus, aac, flac, wav, pcm" // 77B@0x11367bb（0xe7c101/0xe7c108 len 0x4d）
		}
	}
	return false, "" // 放行 0xe7c0ed；morestack 存根 0xe7c130
}

// checkParamRangeForEvaluate — FUNC-0xe659e0（middle_param_validate.go:826；body 1205B
// 0xe659e0..0xe65e95 excl/槽位 1216B；273 指令；帧 0x128、argbase=RSP+0x138）。调用方
// checkParamForEvaluate FUNC-0xe63400 @0xe63b93（整参 duffcopy 0x47468a 展开）。Evaluate
// 端点模型三路分派：gpt→栈上 map[string]int 动态 max_tokens 上限表（四键，mapaccess1_
// faststr 键=Model 实参精确匹配）+ 软限五段；360GPT/360gpt 子串→固定七段；其余模型全跳
// 直通。零默认回填、零 adm 远程调用（与 chat 族 checkParamRange 五元组+GetModelConfig
// 分工对照）。param 实读槽位 Model@0x00/Temperature@0x50/TopP@0x58/MaxTokens@0x78/
// PresencePenalty@0x80/FrequencyPenalty@0x88/RepetitionPenalty@0xa0/TopK@0xa8/Beam@0xb0/
// NumBeams@0xb8 与 chat_service.CompletionsEvaluateParam 交付偏移十项全中。
func checkParamRangeForEvaluate(param chat_service.CompletionsEvaluateParam) (bool, string) {
	if param.Model == "gpt" { // [param+0x00/0x08] len CMP 3 JGE 0xe65a0c + memequal 0x407780（"gpt" 3B@0x10e9943）@0xe65a20；TEST AL 0xe65a25 JNZ→gpt 分支 0xe65c26
		limit := map[string]int{ // 栈上现建 0xe65c26-0xe65cf2（duffzero 0x474362@0xe65c4b、fastrand 0x45a600@0xe65c60、mapassign_faststr 0x417e60 ×4 按字面序）
			"gpt-3.5-turbo-16k": 16384, // 17B@0x10ff5aa→0x4000 @0xe65c75-0xe65c86
			"gpt-3.5-turbo":     4096,  // 13B@0x10faf0a→0x1000 @0xe65c99-0xe65caa
			"gpt-4":             8192,  // 5B@0x10eeed6→0x2000 @0xe65cbd-0xe65cce
			"gpt-4-32k":         32768, // 9B@0x10f6959→0x8000 @0xe65ce1-0xe65cf2
		}[param.Model] // mapaccess1_faststr 0x4176c0@0xe65d15（键=Model 实参精确匹配；非 gpt 四型号 limit=0，配合下界 <=0 同拒）
		if param.MaxTokens != nil && (*param.MaxTokens <= 0 || *param.MaxTokens > limit) { // [param+0x78] TEST RCX 0xe65d1a JZ→0xe65d72；v=[RCX] 0xe65d27 TEST RDX JLE 违例（v<=0）0xe65d2d/0xe65d30；CMP v,limit JLE 放行 0xe65d32/0xe65d35
			return true, "max_tokens参数应>0，<=" + strconv.FormatInt(int64(limit), 10) // FormatInt 0x48d160（RAX=limit、RBX=10）@0xe65d40 + concatstring2 0x459480@0xe65d59（前缀 26B@0x110b1af len 0x1a，0xe65d45/0xe65d52）
		}
		if param.Temperature != nil && !(*param.Temperature >= 0 && *param.Temperature <= 2) { // [param+0x50] TEST/JZ 0xe65d72-0xe65d7d；0.0 XORPS UCOMISD XMM0,XMM1 JC 违例 0xe65d86/0xe65d8a（NaN 拒）；2.0（[0x1af0f20]）UCOMISD XMM2,XMM0 JNC 放行 0xe65d94/0xe65d98（NaN 拒收形，报告直写形勘误见头注）
			return true, "temperature参数应>=0，<=2" // 29B@0x110f63b（0xe65d9f/0xe65da6 len 0x1d）
		}
		if param.TopP != nil && !(*param.TopP > 0 && *param.TopP <= 1) { // [param+0x58] UCOMISD XMM0,XMM1(0.0) JBE 违例（v<=0 左开 + NaN 拒）0xe65dd0/0xe65dd4；1.0（[0x1af0e78]）UCOMISD XMM1,XMM0 JNC 放行 0xe65dde/0xe65de2
			return true, "top_p参数应>0，<=1" // 22B@0x1105cd8（0xe65de9/0xe65df0 len 0x16）
		}
		if param.FrequencyPenalty != nil && !(*param.FrequencyPenalty >= -2 && *param.FrequencyPenalty <= 2) { // [param+0x88] TEST/JZ 0xe65dfe-0xe65e09；-2.0（[0x1af0f50]）UCOMISD XMM0,XMM1 JC 违例 0xe65e17/0xe65e1b；2.0（XMM2 复用）UCOMISD XMM2,XMM0 JNC 放行 0xe65e1d/0xe65e21
			return true, "frequency_penalty参数应>=-2，<=2" // 36B@0x1119a00（0xe65e28/0xe65e2f len 0x24）
		}
		if param.PresencePenalty != nil && !(*param.PresencePenalty >= -2 && *param.PresencePenalty <= 2) { // [param+0x80] TEST/JZ→放行 0xe65e45-0xe65e50；同形复用 XMM1(-2.0)/XMM2(2.0) 0xe65e56-0xe65e60
			return true, "presence_penalty参数应>=-2，<=2" // 35B@0x1118177（0xe65e67/0xe65e6e len 0x23）
		}
		return false, "" // gpt 分支放行→共用尾 0xe65e7c
	}
	if strings.HasPrefix(param.Model, "360GPT") || strings.Contains(param.Model, "360gpt") { // len≥6 门 CMP 6 JGE 0xe65a2d + memequal 0x407780（"360GPT" 6B@0x10f2506）@0xe65a4c；strings.Index 0x515200（"360gpt" 6B@0x10f250c）@0xe65a78 + TEST RAX SETGE DL 0xe65a7d/0xe65a80
		if param.MaxTokens != nil && (*param.MaxTokens < 1 || *param.MaxTokens > 2048) { // [param+0x78] TEST/JZ 0xe65a8b-0xe65a96；DEC CMP 0x7ff(2047) JBE 放行 0xe65a98-0xe65aa7（无符号融合 [1,2048]）
			return true, "max_tokens参数应>0，<=2048" // 30B@0x1110dfd（0xe65aae/0xe65ab5 len 0x1e）
		}
		if param.Temperature != nil && !(*param.Temperature >= 0 && *param.Temperature <= 1) { // [param+0x50] 0.0 XORPS UCOMISD XMM0,XMM1 JC 违例 0xe65ad7/0xe65adb（NaN 拒）；1.0（[0x1af0e78]）UCOMISD XMM2,XMM0 JNC 放行 0xe65ae5/0xe65ae9
			return true, "temperature参数应>=0，<=1" // 29B@0x110f658（0xe65af0/0xe65af7 len 0x1d）
		}
		if param.TopP != nil && !(*param.TopP >= 0 && *param.TopP <= 1) { // [param+0x58] UCOMISD XMM0,XMM1(0.0) JC 违例 0xe65b21/0xe65b25；UCOMISD XMM2(1.0),XMM0 JNC 放行 0xe65b27/0xe65b2b（双闭 [0,1]，NaN 拒）
			return true, "top_p参数应>=0，<=1" // 23B@0x11072a4（0xe65b32/0xe65b39 len 0x17）
		}
		if param.TopK != nil && (*param.TopK < 0 || *param.TopK > 1024) { // [param+0xa8] TEST/JZ 0xe65b47-0xe65b52；CMP [RDX],0x400(1024) JBE 放行 0xe65b54/0xe65b5b（无符号融合 [0,1024]，负值拒）
			return true, "top_k参数应>=0，<=1024" // 26B@0x110b1c9（0xe65b62/0xe65b69 len 0x1a）
		}
		if param.RepetitionPenalty != nil && !(*param.RepetitionPenalty >= 1 && *param.RepetitionPenalty <= 2) { // [param+0xa0] UCOMISD XMM0,XMM2(1.0 复用) JC 违例 0xe65b89/0xe65b8d；2.0（[0x1af0f20]）UCOMISD XMM1,XMM0 JNC 放行 0xe65b97/0xe65b9b
			return true, "repetition_penalty参数应>=1，<=2" // 36B@0x1119a24（0xe65ba2/0xe65ba9 len 0x24）
		}
		if param.Beam != nil && (*param.Beam < 1 || *param.Beam > 5) { // [param+0xb0] DEC CMP 4 JBE 放行 0xe65bc5-0xe65bcf（[1,5]）
			return true, "beam参数应>=1，<=5" // 22B@0x1105cee（0xe65bd6/0xe65bdd len 0x16）
		}
		if param.NumBeams != nil && (*param.NumBeams < 1 || *param.NumBeams > 5) { // [param+0xb8] DEC CMP 4 JBE→共用放行尾 0xe65bfc-0xe65c06（JZ/JBE 均跳 0xe65e7c）
			return true, "num_beams参数应>=1，<=5" // 27B@0x110c7d7（0xe65c11/0xe65c18 len 0x1b）
		}
		return false, "" // 360 分支放行→共用尾 0xe65e7c
	}
	return false, "" // 未知模型全跳直通 0xe65a83 TEST DL JZ 0xe65a85→0xe65e7c；morestack 存根 0xe65e8b
}
