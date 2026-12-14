// Reconstruction of app/internal/router/middleware — param_validate 第二波 A1 批：
// 4 个 checkParamRange 助手 + Proxy 模型权限核 R06 落码（asm-first 逐语义恢复）。
//
// 范围（5 函数，DWARF 源行序=VA 升序；analysis/function_reports 五件套为依据面，
// disassembly.asm 为唯一裁决面）：
//
//	checkParamRangeForCreateAssistant     FUNC-0xe7efe0（槽位 2944B/474 指令；middle_param_validate.go:3473）
//	checkParamRangeForModifyAssistant     FUNC-0xe81480（1696B/325；3647）
//	checkParamRangeForCreateRun           FUNC-0xe84940（1408B/251；3926）
//	checkParamRangeForCreateThreadAndRun  FUNC-0xe85d00（896B/218；4016）
//	checkProxyModelPermission             FUNC-0xe86e80（1152B/217；4118）
//
// 边界判据/常量/分支方向逐指令复核（Jcc 条件码、IEEE754 rodata 字节、字面量长度 ELF
// 直读复算：0x1af0e78=1.0/0x1af0f00=0.5/0x1af0f10=0.9/0x1af0f20=2.0，"360GPT"/"360gpt"
// 6B@0x10f2506/0x10f250c，"Ref-Prom"/"ref_prom" 8B@0x10f567f/0x10f5677，"请求模型未授权"
// 21B@0x1104a95，role 立即数 0x72657375/0x6e61747369737361+'t'）；报告-vs-asm 勘误随语句落注。
//
// 报告勘误（asm 直证）：
//
//	e85d00 报告「Thread.Messages 元素为 *CreateMessageParam 指针（8B 步长）」——asm 循环步长
//	0x20 且 Role 直接读 elem+0/+8（0xe85d9d/0xe85db0/0xe85db4），为 32B 值元素切片，与
//	GoReSym Slice 0xf2cec0 `[]entity.CreateMessageParam` 及 entity 交付面一致。
//	e84940 报告「72B param 栈回传、bool@+0x48..」——asm 实证 72B 恰占满 9 整型寄存器
//	（RAX..R11，0xe84a66-0xe84a8e），bool/reason/err/errCode 走调用方栈区
//	（[RSP+0xc0..0xe8]，0xe84a93-0xe84abf）；源级返回形态不受影响。
//
// 参数实体由主会话双源交付（app/internal/web/service/assistants_service/entity，GoReSym
// Types VA 直证 + DWARF 型名），本文件零类型新定、零 JSON tag 决策。
//
// 落码后集成依赖：middle_param_validate_cores_w2.go:223 的 checkProxyModelPermission
// 同名受控占位须随本轮摘除（占位摘除统一由主会话执行），否则包级重复声明；w47
// TestW47WrapperWiring 的 ProxyModelPermission 用例断言占位 panic 串，随摘除同步失效。
//
// ISSUE-P07-010 保持 OPEN。§12 注记：本文件不含凭据/内网地址。
package middleware

import (
	"net/textproto"
	"strconv"
	"strings"
	"unicode/utf8"

	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/web/code"
	"app/internal/web/service/assistants_service/entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// checkParamRangeForCreateAssistant — FUNC-0xe7efe0（middle_param_validate.go:3473；body 2918B
// 0xe7efe0..0xe7fb46 excl/槽位 2944B；474 指令）。调用方 checkParamForCreateAssistant
// FUNC-0xe7e4e0 @0xe7ebcb。六 range 助手中唯一带远程配置分支：360GPT 走
// getModelRedirect→GetModelConfig，边界取 SuperParams.From/To、默认取 Default；非 360GPT
// 静态 [0,2]/(0,1]、默认恒 1.0。56B param 值拷贝入参、7 寄存器回传（RAX..R9），
// R10=hitRange、R11=errCode、栈区 reason{ptr,len}+err（与调用方 0xe7e4e0 读法互锁）。
func (m *middleware) checkParamRangeForCreateAssistant(c gin_core.Context, param entity.CreateAssistantParam) (entity.CreateAssistantParam, bool, string, error, int) {
	if param.Name != nil && utf8.RuneCountInString(*param.Name) > 256 { // [param+0x10] 0xe7f039；countrunes 0xe7f04d；CMP 0x100 JG 0xe7f058
		return param, true, "name参数最多256个字符", nil, 0 // 28B@0x110e05b（冷路 0xe7fae8/0xe7faf5 len 0x1c）
	}
	if param.Description != nil && utf8.RuneCountInString(*param.Description) > 512 { // [param+0x18] 0xe7f076；0xe7f08c；CMP 0x200 JG 0xe7f097
		return param, true, "description参数最多512个字符", nil, 0 // 35B@0x11181e0（0xe7f9c2/0xe7fa49 len 0x23）
	}
	if param.Instructions != nil && utf8.RuneCountInString(*param.Instructions) > 256000 { // [param+0x20] 0xe7f0b5；0xe7f0cc；CMP 0x3e800 JG 0xe7f0d7
		return param, true, "instructions参数最多256000个字符", nil, 0 // 39B@0x111e2b4（0xe7f914/0xe7f99b len 0x27）
	}
	is360 := strings.HasPrefix(param.Model, "360GPT") || strings.Contains(param.Model, "360gpt") // [param+0x00] len≥6 门 0xe7f0f5 + memequal 0xe7f116（"360GPT" 6B@0x10f2506）/ Index 0xe7f142 SETGE（"360gpt" 6B@0x10f250c）
	if is360 {                                                                                   // 0xe7f14d JNZ 0xe7f36d
		redirected, _, _ := m.getModelRedirect(c, param.Model)            // CALL 0xe5e960 @0xe7f395；err/errCode 两丢弃位（RDI/RSI 直取 RAX/RBX 0xe7f3d1，RCX 重载 c data 0xe7f3c9——asm 无判空，置信 A）
		cfg, err, errCode := m.admManageApi.GetModelConfig(c, redirected) // admManageApi fun[1]（R8=[itab+0x20] 0xe7f3c5→CALL R8 0xe7f3e2）；ModelConfigData 320B 栈回传（duffcopy 0xe7f40a/0xe7f42d）
		if err != nil {                                                   // TEST RAX 0xe7f436
			return param, false, "", err, errCode // 0xe7f86b 段：R10=0、R11=RCX(errCode)、reason 空串（XMM15 0xe7f8e3）、err 原样（0xe7f8ec/0xe7f8f4）——报告未决 3（置信 B）现钉 E2
		}
		sp := cfg.SuperParams                                                                                                 // cfg 栈基座 [RSP+0x250]：Default@0x290/From@0x2e0/To@0x330（ModelConfigData+0x40/+0x90/+0xe0）
		defaultDetail := sp.Default                                                                                           // newobject(SuperParamsDataDetail 0x1090d00) 0xe7f4a0 + duffcopy 0xe7f4ca——&Temperature/+0x28、&TopP/+0x38 取址逃生
		if param.Temperature != nil && (*param.Temperature < sp.From.Temperature || sp.To.Temperature < *param.Temperature) { // [param+0x28] 0xe7f4d3；min=From.Temperature(+0x28) [RSP+0x1e8] 0xe7f4ed、max=To.Temperature [RSP+0x198] 0xe7f4fc；双 JC 闭区间 0xe7f4fa/0xe7f509
			return param, true, "temperature参数应>=" + strconv.FormatFloat(sp.From.Temperature, 'f', -1, 64) + "，<=" + strconv.FormatFloat(sp.To.Temperature, 'f', -1, 64), nil, 0 // FormatFloat('f'=0x66/-1/64) 0x489a40 @0xe7f52a/0xe7f559；concatstring4 0x4595e0（前缀 22B@0x1105cc2 + "，<=" 5B@0x10eeedb，0xe7f5c8/0xe7f5b3）
		}
		if param.Temperature == nil { // TEST 0xe7f4e0→0xe7f646
			param.Temperature = &defaultDetail.Temperature // LEA [RAX+0x28] 0xe7f646
		}
		if param.TopP != nil && (*param.TopP < sp.From.TopP || sp.To.TopP < *param.TopP) { // [param+0x30] 0xe7f652；min=From.TopP(+0x38) [RSP+0x1f8] 0xe7f66d、max=To.TopP [RSP+0x1a8] 0xe7f67c；双 JC 0xe7f67a/0xe7f689
			return param, true, "top_p参数应>=" + strconv.FormatFloat(sp.From.TopP, 'f', -1, 64) + "，<=" + strconv.FormatFloat(sp.To.TopP, 'f', -1, 64), nil, 0 // 前缀 "top_p参数应>=" 16B@0x10fe1a8（0xe7f748）
		}
		if param.TopP == nil { // 0xe7f660→0xe7f7c6
			param.TopP = &defaultDetail.TopP // LEA [RAX+0x38] 0xe7f7c6
		}
		return param, false, "", nil, 0 // 放行 0xe7f7d2 段（R10=0/R11=0/XMM15 零化 reason/err）
	}
	if param.Temperature != nil && (*param.Temperature < 0 || *param.Temperature > 2) { // 0xe7f155；UCOMISD 0 JC 0xe7f174 / 2.0（[0x1af0f20]）0xe7f17e JC 0xe7f182
		return param, true, "temperature参数应>=0，<=2", nil, 0 // 29B@0x110f63b（0xe7f212/0xe7f221 len 0x1d）
	}
	if param.Temperature == nil { // 0xe7f163→0xe7f248
		v := 1.0 // newobject(float64 0xf3a600)←[0x1af0e78]=1.0 0xe7f248-0xe7f25c
		param.Temperature = &v
	}
	if param.TopP != nil && (*param.TopP <= 0 || *param.TopP > 1) { // 0xe7f268；UCOMISD JBE ≤0 违例 0xe7f284（左开）；1.0 JC 0xe7f28a
		return param, true, "top_p参数应>0，<=1", nil, 0 // 22B@0x1105cd8（0xe7f312/0xe7f321 len 0x16）
	}
	if param.TopP == nil { // 0xe7f273→0xe7f348
		v := 1.0 // newobject←[0x1af0e78] 0xe7f348-0xe7f35c
		param.TopP = &v
	}
	return param, false, "", nil, 0 // 放行尾 0xe7f7d2（与非 360 前段共用）
}

// checkParamRangeForModifyAssistant — FUNC-0xe81480（middle_param_validate.go:3647；body 1669B
// 0xe81480..0xe81b05 excl/槽位 1696B；325 指令）。调用方 checkParamForModifyAssistant
// FUNC-0xe80960 @0xe8106e。同三长度门（Instructions 违例文案原源码即误植 "name"，同构保留）；
// 360GPT 分支不走远程配置，静态 [0,1] 边界 + 差异化默认 0.9/0.5；非 360GPT [0,2]/(0,1] +
// 默认 1.0/1.0。返回 ABI 同 e7efe0（R10=hitRange/R11=errCode，栈区 reason/err）。
func (m *middleware) checkParamRangeForModifyAssistant(c gin_core.Context, param entity.ModifyAssistantParam) (entity.ModifyAssistantParam, bool, string, error, int) {
	if param.Name != nil && utf8.RuneCountInString(*param.Name) > 256 { // [param+0x10] 0xe814aa；countrunes 0xe814c0；CMP 0x100 JG 0xe814cb
		return param, true, "name参数最多256个字符", nil, 0 // 28B@0x110e05b（冷路 0xe81a76/0xe81ac7 len 0x1c）
	}
	if param.Description != nil && utf8.RuneCountInString(*param.Description) > 512 { // [param+0x18] 0xe814d1；0xe814e5；CMP 0x200 JG 0xe814f0
		return param, true, "description参数最多512个字符", nil, 0 // 35B@0x11181e0（0xe819f2/0xe81a43 len 0x23）
	}
	if param.Instructions != nil && utf8.RuneCountInString(*param.Instructions) > 256000 { // [param+0x20] 0xe814f6；0xe8150c；CMP 0x3e800 JG 0xe81517
		return param, true, "name参数最多256000个字符", nil, 0 // ★检查对象是 Instructions，文案首词原文案即 "name"（31B@0x111236b，0xe819bf/0xe819ce len 0x1f）——原源码复制粘贴痕迹同构保留
	}
	is360 := strings.HasPrefix(param.Model, "360GPT") || strings.Contains(param.Model, "360gpt") // [param+0x00] len≥6 门 0xe8151d + memequal 0xe81536 / Index 0xe81560 SETGE 0xe81568
	if is360 {                                                                                   // 0xe8156d JZ 反向→非 360 0xe8173e
		if param.Temperature != nil && (*param.Temperature < 0 || *param.Temperature > 1) { // [param+0x28] 0xe81573；UCOMISD 0 JC 0xe81594 / 1.0（[0x1af0e78]）0xe8159e JC 0xe815a2
			return param, true, "temperature参数应>=0，<=1", nil, 0 // 29B@0x110f658（0xe81603/0xe81612 len 0x1d）
		}
		if param.Temperature == nil { // 0xe81580/0xe815a4→0xe81636
			v := 0.9 // newobject(float64 0xf3a600)←[0x1af0f10]=0.9（0xe81640/0xe81645 ELF f64 直读）
			param.Temperature = &v
		}
		if param.TopP != nil && (*param.TopP < 0 || *param.TopP > 1) { // [param+0x30] 0xe81659；UCOMISD 0 JC 0xe81675 / 1.0 JC 0xe81683（下界闭）
			return param, true, "top_p参数应>=0，<=1", nil, 0 // 23B@0x11072a4（0xe816e4/0xe816f3 len 0x17）
		}
		if param.TopP == nil { // 0xe81664/0xe81688→0xe81717
			v := 0.5 // newobject←[0x1af0f00]=0.5（0xe81720/0xe81725）
			param.TopP = &v
		}
		return param, false, "", nil, 0 // 放行 0xe818ff 段（R10=0/R11=0）
	}
	if param.Temperature != nil && (*param.Temperature < 0 || *param.Temperature > 2) { // [param+0x28] 0xe8173e；UCOMISD 0 JC 0xe8175a / 2.0（[0x1af0f20]）0xe81764 JC 0xe81768
		return param, true, "temperature参数应>=0，<=2", nil, 0 // 29B@0x110f63b（0xe817d6/0xe817e5 len 0x1d）
	}
	if param.Temperature == nil { // 0xe81749/0xe8176d→0xe81809
		v := 1.0 // newobject←[0x1af0e78]=1.0（0xe81810/0xe81815；XMM0 复用为 TopP 上界比较数 0xe81773）
		param.Temperature = &v
	}
	if param.TopP != nil && (*param.TopP <= 0 || *param.TopP > 1) { // [param+0x30] 0xe81829；UCOMISD JBE ≤0 违例 0xe81845（左开）；1.0 JC 0xe8184b
		return param, true, "top_p参数应>0，<=1", nil, 0 // 22B@0x1105cd8（0xe818ac/0xe818bb len 0x16）
	}
	if param.TopP == nil { // 0xe81834/0xe8184d→0xe818df
		v := 1.0 // newobject←[0x1af0e78]（0xe818e6/0xe818eb）
		param.TopP = &v
	}
	return param, false, "", nil, 0 // 放行 0xe818ff 段
}

// checkParamRangeForCreateRun — FUNC-0xe84940（middle_param_validate.go:3926；body 1401B
// 0xe84940..0xe84eb9 excl/槽位 1408B；251 指令）。调用方 checkParamForCreateRun
// FUNC-0xe83d80 @0xe84514。最薄全静态分支：单 Instructions 长度门 + 双分支静态边界，
// 零默认回填（nil 透传）、零远程调用。72B param 恰占满 9 整型寄存器回传（RAX..R11，
// 0xe84a66-0xe84a8e），bool/reason/err/errCode 走调用方栈区 [RSP+0xc0..0xe8]
// （0xe84a93-0xe84abf）——报告「param 栈回传 bool@+0x48」勘误，源级形态不受影响。
func (m *middleware) checkParamRangeForCreateRun(c gin_core.Context, param entity.CreateRunParam) (entity.CreateRunParam, bool, string, error, int) {
	if param.Instructions != nil && utf8.RuneCountInString(*param.Instructions) > 256000 { // [param+0x20] 0xe84970；countrunes 0xe84984；CMP 0x3e800 JG 0xe8498f
		return param, true, "instructions参数最多256000个字符", nil, 0 // 39B@0x111e2b4（0xe84e79/0xe84e88 len 0x27）
	}
	is360 := strings.HasPrefix(param.Model, "360GPT") || strings.Contains(param.Model, "360gpt") // [param+0x10] len≥6 门 0xe84995 + memequal 0xe849b6 / Index 0xe849e2 SETGE 0xe849ea
	if is360 {                                                                                   // 0xe849ef JZ→非 360 0xe84baf
		if param.Temperature != nil && (*param.Temperature < 0 || *param.Temperature > 1) { // [param+0x28] 0xe849f5；UCOMISD 0 JC 0xe84a14 / 1.0（[0x1af0e78]）0xe84a1e JNC 放行
			return param, true, "temperature参数应>=0，<=1", nil, 0 // 29B@0x110f658（0xe84a9b/0xe84aaa len 0x1d）
		}
		if param.TopP != nil && (*param.TopP < 0 || *param.TopP > 1) { // [param+0x30] 0xe84adc；UCOMISD 0 JC 0xe84af5 / 1.0 JNC 放行（下界闭）
			return param, true, "top_p参数应>=0，<=1", nil, 0 // 23B@0x11072a4（0xe84b79/0xe84b88 len 0x17）
		}
		return param, false, "", nil, 0 // 放行 0xe84d6f 段（bool=0/reason 空 XMM15/errCode=0 @0xe84dda-0xe84df4）
	}
	if param.Temperature != nil && (*param.Temperature < 0 || *param.Temperature > 2) { // [param+0x28] 0xe84baf；UCOMISD 0 JC 0xe84bd4 / 2.0（[0x1af0f20]）0xe84bde JNC 放行
		return param, true, "temperature参数应>=0，<=2", nil, 0 // 29B@0x110f63b（0xe84c5b/0xe84c6a len 0x1d）
	}
	if param.TopP != nil && (*param.TopP <= 0 || *param.TopP > 1) { // [param+0x30] 0xe84c94；UCOMISD JBE ≤0 违例 0xe84cb1（左开）；1.0 JC 0xe84cc0
		return param, true, "top_p参数应>0，<=1", nil, 0 // 22B@0x1105cd8（0xe84d39/0xe84d48 len 0x16）
	}
	return param, false, "", nil, 0 // 放行 0xe84d6f 段
}

// checkParamRangeForCreateThreadAndRun — FUNC-0xe85d00（middle_param_validate.go:4016；body 882B
// 0xe85d00..0xe86072 excl/槽位 896B；218 指令）。调用方 checkParamForCreateThreadAndRun
// FUNC-0xe85180 @0xe8592b。唯一承担嵌套实体字段级枚举校验的助手：Thread.Messages[].Role
// ∈{user,assistant}（编译器内联短串立即数比较，无 memequal）；Content 不校验（对照
// e81de0 CreateThread 助手）。无默认回填。96B param 无法进寄存器：返回区 duffcopy 全栈
// 回传（0xe85d5f/0xe85d76 [RSP+0x90]←[RSP+0x30]），寄存器仅附加值 RAX=bool、
// RBX/RCX=reason、RDI/RSI=err、R8=errCode（与调用方读法互锁）。
func (m *middleware) checkParamRangeForCreateThreadAndRun(c gin_core.Context, param entity.CreateThreadAndRunParam) (entity.CreateThreadAndRunParam, bool, string, error, int) {
	if param.Instructions != nil && utf8.RuneCountInString(*param.Instructions) > 256000 { // [param+0x38] 0xe85d33；countrunes 0xe85d44；CMP 0x3e800 JG 0xe85d4f
		return param, true, "instructions参数最多256000个字符", nil, 0 // 39B@0x111e2b4（0xe85d84/0xe85d8b len 0x27）
	}
	for _, msg := range param.Thread.Messages { // 切片 [param+0x10] ptr/len（0xe85d51/0xe85d56）；元素 32B 值拷贝（步长 LEA [R10+0x20] 0xe85d9d）——报告「*CreateMessageParam 指针 8B 步长」勘误
		if msg.Role != "user" && msg.Role != "assistant" { // Role@elem+0：len==4 dword 0x72657375 "user"（0xe85dbd）/ len==9 qword 0x6e61747369737361 "assistan"+byte 't'（0xe85dcb/0xe85dda）；违例 0xe85e13
			return param, true, "role参数取值应为user或assistant", nil, 0 // 38B@0x111c944（0xe85e18/0xe85e1f len 0x26）
		}
	}
	is360 := strings.HasPrefix(param.Model, "360GPT") || strings.Contains(param.Model, "360gpt") // [param+0x28] len≥6 门 0xe85e31 + memequal 0xe85e4a / Index 0xe85e70 SETGE 0xe85e78
	if is360 {                                                                                   // 0xe85e82 JZ→非 360 0xe85f5c
		if param.Temperature != nil && (*param.Temperature < 0 || *param.Temperature > 1) { // [param+0x40] 0xe85e88；UCOMISD 0 JC 0xe85e9d / 1.0（[0x1af0e78]）0xe85ea7 JNC 放行
			return param, true, "temperature参数应>=0，<=1", nil, 0 // 29B@0x110f658（0xe85ed8/0xe85edf len 0x1d）
		}
		if param.TopP != nil && (*param.TopP < 0 || *param.TopP > 1) { // [param+0x48] 0xe85efc；UCOMISD 0 JC 0xe85f12 / 1.0 JNC 放行（下界闭）
			return param, true, "top_p参数应>=0，<=1", nil, 0 // 23B@0x11072a4（0xe85f43/0xe85f4a len 0x17）
		}
		return param, false, "", nil, 0 // 放行 0xe86034 段（duffcopy 后 RAX..R8 全零化 0xe86054-0xe8605f）
	}
	if param.Temperature != nil && (*param.Temperature < 0 || *param.Temperature > 2) { // [param+0x40] 0xe85f5c；UCOMISD 0 JC 0xe85f71 / 2.0（[0x1af0f20]）0xe85f7b JNC 放行
		return param, true, "temperature参数应>=0，<=2", nil, 0 // 29B@0x110f63b（0xe85fb8/0xe85fbf len 0x1d）
	}
	if param.TopP != nil && (*param.TopP <= 0 || *param.TopP > 1) { // [param+0x48] 0xe85fd4；UCOMISD JBE ≤0 违例 0xe85fe6（左开）；1.0（[0x1af0e78]）0xe85ff0 JNC 放行
		return param, true, "top_p参数应>0，<=1", nil, 0 // 22B@0x1105cd8（0xe8601b/0xe86022 len 0x16）
	}
	return param, false, "", nil, 0 // 放行 0xe86034 段
}

// checkProxyModelPermission — FUNC-0xe86e80（middle_param_validate.go:4118；body 1134B
// 0xe86e80..0xe872ee excl/槽位 1152B；217 指令）。调用方 wrapper 闭包 FUNC-0xe86c40
// @0xe86c77。Proxy 核：Ref-Prom 取值序 Header 先行（TrimSpace）+ 查询串回退（与 B6 层
// checkApikeyLimitForProxies 镜像；查询命中时回写 req.Header，全函数唯一副作用）→
// 两源皆空放行 → GetKeyInfo → RateLimit 模型白名单 → 拒绝路 log.Error+400/1001。
// c.Set 全函数零命中（与 B6 层 c.Set("model") 形成代理链分工）。
func (m *middleware) checkProxyModelPermission(c gin_core.Context) (int, int, string) {
	req := c.Request()                                        // fun[37]@itab+0x140（0xe86eb5→CALL 0xe86ec0）
	reqModel := strings.TrimSpace(req.Header.Get("Ref-Prom")) // req.Header@+0x38（0xe86eca）；MIMEHeader.Get 0x73ebc0（键 "Ref-Prom" 8B@0x10f567f 0xe86ece）+ TrimSpace 0x514780（0xe86ef5）
	if reqModel == "" {                                       // TEST RBX 0xe86efa→JZ 0xe86f14 查询串回退
		if v := req.URL.Query().Get("ref_prom"); v != "" { // req.URL@+0x10（0xe86f1c）Query 0x58f400；Values.Get 0x58dc00（键 "ref_prom" 8B@0x10f5677 0xe86f25）
			req.Header[textproto.CanonicalMIMEHeaderKey("Ref-Prom")] = []string{v} // CanonicalMIMEHeaderKey 0x741300（0xe86f70）+ newobject([1]string 0xf4d800) 0xe86f8c + mapassign_faststr（MIMEHeader 型 0x1038960）0xe86fea——写回副作用仅查询串命中时发生
			reqModel = v
		}
	}
	if reqModel == "" { // 0xe87040 TEST→JZ 0xe87194
		return 200, 0, "" // 0xc8/0/0（0xe87194-0xe8719d，RDI 串长零化）——两源皆空整段权限校验跳过
	}
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe87069；B10 钉扎坐标一致）
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // admManageApi fun[0]@itab+0x18（0xe870a3→CALL 0xe870c0）；KeyInfoResponse 栈回传 duffcopy 0xe870ea/0xe8712a，err=RAX/RBX、errCode=RCX
	if err != nil {                                                  // TEST RAX 0xe87133
		return 500, errCode, code.Text(errCode) // EAX=0x1f4（0xe8717e）；codeText mapaccess 全局 [0x2262398]（0xe87164）+ 型 0xf8f2c0（0xe8716b）
	}
	for _, mm := range admKeyInfo.Data.RateLimit { // KeyInfoResponse+0x30=Data(+0x20)+RateLimit(+0x10)（[RSP+0x148/0x150] 0xe87138/0xe87140）；元素 32B（ADD RDX,0x20 0xe871a9），Model 首字段 len 门+memequal（0xe871b5/0xe871d6）
		if mm.Model == reqModel { // memequal 0x407780 @0xe871d6 + TEST AL 0xe871db
			return 200, 0, "" // 命中放行（0xe87202-0xe87216）
		}
	}
	log.Error(c, "check param model not allow:", reqModel) // [2]interface{} newobject 0xf4c320（0xe87220）；静态串 {0x110df7b,28} 经串头 0x1af1a30（0xe87237）+ convTstring 0x40fd20（0xe87252）；log.Error 0xd1bea0（0xe872a2，EDI=2）
	return 400, 1001, "请求模型未授权"                            // 0x190/0x3e9（0xe872a7/0xe872ac）+ 21B@0x1104a95（0xe872b1/0xe872b8）
}
