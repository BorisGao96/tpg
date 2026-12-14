// Reconstruction of app/internal/router/middleware — middle_param_validate.go 装配面
// （P07-B44 param_validate 第一波：73 函数 R06 落码 = 36 wrapper + 36 func1 + 1 func1.1，
// asm-first 逐语义恢复；check 核心 35 件为第二波范围，见 middle_param_validate_cores_w2.go
// 受控占位）。
//
// 范围（按原文件 DWARF 行序）：NoFilter(58)/Evaluate(75)/OpenaiImagesGenerations(347)/
// Images(876)/Files(893)/StyleTransfer(1043)/图片风格族(1167..1355)/AudioSpeech(2819)/
// Moderations(3204)/ChangeBg..SimpleDraw(3311..3396)/Assistant-Thread-Run 族(3413..4044)/
// ProxyModelPermission(4101)。
//
// 族模板（33 件标准 func1 逐指令同构，差异=check 目标 VA；E2 坐标逐件落注）：
//
//	check 核心（(int,int,string) 三元组）→ 放行门 CMP httpCode==0xc8 → 拒绝段
//	writeJSONContentType（itab fun[45]@+0x168→ResponseWriter、fun[5]@+0x28→Header、
//	CanonicalMIMEHeaderKey 内联 map 直写）→ notStreamErrRes（FormatInt(errCode,10)+
//	codeText mapaccess1_fast64@0x2262398 + concatstring3 ":"）→ AbortWithStatusJSON(httpCode)。
//
// 例外三件：
//
//	Evaluate.func1（544B）：放行门取 errCode==0（TEST RBX）；httpCode 恒 200 包裹
//	OpenaiForEvaluateResponse{Status:"failed"@0x10f2500, Reason: code.Text+":"+reason}
//	（duffzero 88B，型 0x1056140；与波4 freqLimitForEvaluateBody 同构）。
//	Moderations.func1（736B）：标准模板 + time.Now/open-coded defer func1.1
//	（FUNC-0xe7c4a0：LatencyLog{Time:Since, Api:"ParamValidate" 13B@0x10faf4b,
//	Module:"moderations_api" 15B@0x10fce10}——与波4 FreqLimitForModerations 同形）。
//	Files.func1（32B）：纯 RET 空实现（路由占位语义=恒放行）。
//
// 结构面双源核对（ModerationsParam 教训吸取）：
//
//	信封型 0xfc75a0=OpenaiNotStreamErrorResponse（GoReSym Types VA 0xfc75a0 Struct 直证 +
//	Ghidra DWARF 型名；字段 Error{Code,Message} 已外审冻结面，本轮零改动）；
//	信封型 0x1056140=OpenaiForEvaluateResponse（Ghidra DWARF 型名直证 + 波4 外审已冻结面
//	88B 布局 Status@+0x38/Reason@+0x48 与本族 func1 asm 槽位一致）。本轮零 JSON tag 新定。
//
// ISSUE-P07-010 保持 OPEN：本轮零生产同步机制新增。
//
// §12 注记：本文件不含凭据/内网地址；全部文案/键名 ELF 直读或已冻结面复用。
package middleware

import (
	"time"

	"app/internal/web/code"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"

	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// ParamValidateForNoFilter — FUNC-0xe5f0a0（128B；middle_param_validate.go:58；闭包工厂：型 0xfd86e0
// newobject + func1=0xe5f120 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForNoFilter() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForNoFilterBody(c) }
}

// ParamValidateForEvaluate — FUNC-0xe5f360（128B；middle_param_validate.go:75；闭包工厂：型 0xfd86e0
// newobject + func1=0xe5f3e0 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForEvaluate() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForEvaluateBody(c) }
}

// ParamValidateForOpenaiImagesGenerations — FUNC-0xe62600（128B；middle_param_validate.go:347；闭包工厂：型 0xfd86e0
// newobject + func1=0xe62680 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForOpenaiImagesGenerations() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForOpenaiImagesGenerationsBody(c) }
}

// ParamValidateForImages — FUNC-0xe65ea0（128B；middle_param_validate.go:876；闭包工厂：型 0xfd86e0
// newobject + func1=0xe65f20 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForImages() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForImagesBody(c) }
}

// ParamValidateForFiles — FUNC-0xe66160（128B；middle_param_validate.go:893；闭包工厂：型 0xfd86e0
// newobject + func1=0xe661e0 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForFiles() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForFilesBody(c) }
}

// ParamValidateForImagesStyleTransfer — FUNC-0xe67320（128B；middle_param_validate.go:1043；闭包工厂：型 0xfd86e0
// newobject + func1=0xe673a0 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForImagesStyleTransfer() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForImagesStyleTransferBody(c) }
}

// ParamValidateForImagesDoodle — FUNC-0xe68680（128B；middle_param_validate.go:1167；闭包工厂：型 0xfd86e0
// newobject + func1=0xe68700 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForImagesDoodle() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForImagesDoodleBody(c) }
}

// ParamValidateForImagesPanoramaGen — FUNC-0xe68940（128B；middle_param_validate.go:1184；闭包工厂：型 0xfd86e0
// newobject + func1=0xe689c0 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForImagesPanoramaGen() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForImagesPanoramaGenBody(c) }
}

// ParamValidateForImagesBoxTextGen — FUNC-0xe68c00（128B；middle_param_validate.go:1201；闭包工厂：型 0xfd86e0
// newobject + func1=0xe68c80 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForImagesBoxTextGen() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForImagesBoxTextGenBody(c) }
}

// ParamValidateForImagesDocument — FUNC-0xe68ec0（128B；middle_param_validate.go:1218；闭包工厂：型 0xfd86e0
// newobject + func1=0xe68f40 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForImagesDocument() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForImagesDocumentBody(c) }
}

// ParamValidateForImagesIDPicture — FUNC-0xe69180（128B；middle_param_validate.go:1235；闭包工厂：型 0xfd86e0
// newobject + func1=0xe69200 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForImagesIDPicture() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForImagesIDPictureBody(c) }
}

// ParamValidateForImagesAdsPicture — FUNC-0xe69440（128B；middle_param_validate.go:1252；闭包工厂：型 0xfd86e0
// newobject + func1=0xe694c0 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForImagesAdsPicture() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForImagesAdsPictureBody(c) }
}

// ParamValidateForImagesSR — FUNC-0xe69700（128B；middle_param_validate.go:1269；闭包工厂：型 0xfd86e0
// newobject + func1=0xe69780 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForImagesSR() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForImagesSRBody(c) }
}

// ParamValidateForImagesInPaint — FUNC-0xe699c0（128B；middle_param_validate.go:1286；闭包工厂：型 0xfd86e0
// newobject + func1=0xe69a40 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForImagesInPaint() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForImagesInPaintBody(c) }
}

// ParamValidateForImagesInfer — FUNC-0xe69c80（128B；middle_param_validate.go:1303；闭包工厂：型 0xfd86e0
// newobject + func1=0xe69d00 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForImagesInfer() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForImagesInferBody(c) }
}

// ParamValidateForImagesExtractImageFeature — FUNC-0xe69f40（128B；middle_param_validate.go:1320；闭包工厂：型 0xfd86e0
// newobject + func1=0xe69fc0 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForImagesExtractImageFeature() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForImagesExtractImageFeatureBody(c) }
}

// ParamValidateForImagesSamClickMatting — FUNC-0xe6a200（128B；middle_param_validate.go:1337；闭包工厂：型 0xfd86e0
// newobject + func1=0xe6a280 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForImagesSamClickMatting() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForImagesSamClickMattingBody(c) }
}

// ParamValidateForImagesSamAutoMask — FUNC-0xe6a4c0（128B；middle_param_validate.go:1354；闭包工厂：型 0xfd86e0
// newobject + func1=0xe6a540 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForImagesSamAutoMask() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForImagesSamAutoMaskBody(c) }
}

// ParamValidateForAudioSpeech — FUNC-0xe7a500（128B；middle_param_validate.go:2819；闭包工厂：型 0xfd86e0
// newobject + func1=0xe7a580 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForAudioSpeech() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForAudioSpeechBody(c) }
}

// ParamValidateForModerations — FUNC-0xe7c140（128B；middle_param_validate.go:3204；闭包工厂：型 0xfd86e0
// newobject + func1=0xe7c1c0 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForModerations() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForModerationsBody(c) }
}

// ParamValidateForImagesChangeBg — FUNC-0xe7d1a0（128B；middle_param_validate.go:3311；闭包工厂：型 0xfd86e0
// newobject + func1=0xe7d220 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForImagesChangeBg() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForImagesChangeBgBody(c) }
}

// ParamValidateForImagesColor — FUNC-0xe7d460（128B；middle_param_validate.go:3328；闭包工厂：型 0xfd86e0
// newobject + func1=0xe7d4e0 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForImagesColor() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForImagesColorBody(c) }
}

// ParamValidateForImagesOcr — FUNC-0xe7d720（128B；middle_param_validate.go:3345；闭包工厂：型 0xfd86e0
// newobject + func1=0xe7d7a0 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForImagesOcr() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForImagesOcrBody(c) }
}

// ParamValidateForImagesAutoRmWatermark — FUNC-0xe7d9e0（128B；middle_param_validate.go:3362；闭包工厂：型 0xfd86e0
// newobject + func1=0xe7da60 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForImagesAutoRmWatermark() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForImagesAutoRmWatermarkBody(c) }
}

// ParamValidateForImagesOcrTable — FUNC-0xe7dca0（128B；middle_param_validate.go:3379；闭包工厂：型 0xfd86e0
// newobject + func1=0xe7dd20 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForImagesOcrTable() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForImagesOcrTableBody(c) }
}

// ParamValidateForImagesSimpleDraw — FUNC-0xe7df60（128B；middle_param_validate.go:3396；闭包工厂：型 0xfd86e0
// newobject + func1=0xe7dfe0 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForImagesSimpleDraw() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForImagesSimpleDrawBody(c) }
}

// ParamValidateForCreateAssistant — FUNC-0xe7e220（128B；middle_param_validate.go:3413；闭包工厂：型 0xfd86e0
// newobject + func1=0xe7e2a0 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForCreateAssistant() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForCreateAssistantBody(c) }
}

// ParamValidateForListAssistants — FUNC-0xe7fb60（128B；middle_param_validate.go:3529；闭包工厂：型 0xfd86e0
// newobject + func1=0xe7fbe0 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForListAssistants() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForListAssistantsBody(c) }
}

// ParamValidateForModifyAssistant — FUNC-0xe806a0（128B；middle_param_validate.go:3586；闭包工厂：型 0xfd86e0
// newobject + func1=0xe80720 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForModifyAssistant() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForModifyAssistantBody(c) }
}

// ParamValidateForCreateThread — FUNC-0xe81b20（128B；middle_param_validate.go:3697；闭包工厂：型 0xfd86e0
// newobject + func1=0xe81ba0 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForCreateThread() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForCreateThreadBody(c) }
}

// ParamValidateForCreateMessage — FUNC-0xe82560（128B；middle_param_validate.go:3754；闭包工厂：型 0xfd86e0
// newobject + func1=0xe825e0 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForCreateMessage() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForCreateMessageBody(c) }
}

// ParamValidateForListMessages — FUNC-0xe82f20（128B；middle_param_validate.go:3803；闭包工厂：型 0xfd86e0
// newobject + func1=0xe82fa0 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForListMessages() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForListMessagesBody(c) }
}

// ParamValidateForCreateRun — FUNC-0xe83ac0（128B；middle_param_validate.go:3860；闭包工厂：型 0xfd86e0
// newobject + func1=0xe83b40 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForCreateRun() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForCreateRunBody(c) }
}

// ParamValidateForCreateThreadAndRun — FUNC-0xe84ec0（128B；middle_param_validate.go:3950；闭包工厂：型 0xfd86e0
// newobject + func1=0xe84f40 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForCreateThreadAndRun() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForCreateThreadAndRunBody(c) }
}

// ParamValidateForListRuns — FUNC-0xe86080（128B；middle_param_validate.go:4044；闭包工厂：型 0xfd86e0
// newobject + func1=0xe86100 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForListRuns() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForListRunsBody(c) }
}

// ParamValidateForProxyModelPermission — FUNC-0xe86bc0（128B；middle_param_validate.go:4101；闭包工厂：型 0xfd86e0
// newobject + func1=0xe86c40 槽 + m 捕获写屏障——36 件逐指令同构仅 func1 地址不同）。
func (m *middleware) ParamValidateForProxyModelPermission() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.paramValidateForProxyModelPermissionBody(c) }
}

// paramValidateForNoFilterBody — FUNC-0xe5f120 体（middle_param_validate.go:59；576B；check 核心=0xe60be0 checkParamForNoFilter）。
func (m *middleware) paramValidateForNoFilterBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForNoFilter(c); httpCode != 200 { // 0xe60be0 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForEvaluateBody — FUNC-0xe5f3e0 体（middle_param_validate.go:76；544B；check 核心=0xe63400 checkParamForEvaluate）。
func (m *middleware) paramValidateForEvaluateBody(c gin_core.Context) {
	_, errCode, reason := m.checkParamForEvaluate(c) // 0xe63400；放行门取 errCode==0（TEST RBX，httpCode 位不用）
	if errCode == 0 {
		return
	}
	writeJSONContentType(c)
	errRes := openai_model_entity.OpenaiForEvaluateResponse{ // duffzero 88B；型 0x1056140
		Status: "failed",                          // 6B@0x10f2500
		Reason: code.Text(errCode) + ":" + reason, // mapaccess1_fast64 + concatstring3
	}
	c.AbortWithStatusJSON(200, errRes) // EBX=0xc8 硬编码
}

// paramValidateForOpenaiImagesGenerationsBody — FUNC-0xe62680 体（middle_param_validate.go:348；576B；check 核心=0xe628c0 checkParamForOpenaiImagesGenerations）。
func (m *middleware) paramValidateForOpenaiImagesGenerationsBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForOpenaiImagesGenerations(c); httpCode != 200 { // 0xe628c0 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForImagesBody — FUNC-0xe65f20 体（middle_param_validate.go:877；576B；check 核心=0xe66200 checkParamForImages）。
func (m *middleware) paramValidateForImagesBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForImages(c); httpCode != 200 { // 0xe66200 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForFilesBody — FUNC-0xe661e0 体（middle_param_validate.go:907；32B 纯 RET 空实现
// asm 直证：路由占位语义=恒放行零校验；闭包捕获 m 以 asm newobject+写屏障为证）。
func (m *middleware) paramValidateForFilesBody(c gin_core.Context) {
	_ = m // 捕获直证
}

// paramValidateForImagesStyleTransferBody — FUNC-0xe673a0 体（middle_param_validate.go:1044；576B；check 核心=0xe675e0 checkParamForImagesStyleTransfer）。
func (m *middleware) paramValidateForImagesStyleTransferBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForImagesStyleTransfer(c); httpCode != 200 { // 0xe675e0 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForImagesDoodleBody — FUNC-0xe68700 体（middle_param_validate.go:1168；576B；check 核心=0xe6a780 checkParamForImagesDoodle）。
func (m *middleware) paramValidateForImagesDoodleBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForImagesDoodle(c); httpCode != 200 { // 0xe6a780 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForImagesPanoramaGenBody — FUNC-0xe689c0 体（middle_param_validate.go:1185；576B；check 核心=0xe6b7a0 checkParamForImagesPanoramaGen）。
func (m *middleware) paramValidateForImagesPanoramaGenBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForImagesPanoramaGen(c); httpCode != 200 { // 0xe6b7a0 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForImagesBoxTextGenBody — FUNC-0xe68c80 体（middle_param_validate.go:1202；576B；check 核心=0xe6c680 checkParamForImagesBoxTextGen）。
func (m *middleware) paramValidateForImagesBoxTextGenBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForImagesBoxTextGen(c); httpCode != 200 { // 0xe6c680 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForImagesDocumentBody — FUNC-0xe68f40 体（middle_param_validate.go:1219；576B；check 核心=0xe6d620 checkParamForImagesDocument）。
func (m *middleware) paramValidateForImagesDocumentBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForImagesDocument(c); httpCode != 200 { // 0xe6d620 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForImagesIDPictureBody — FUNC-0xe69200 体（middle_param_validate.go:1236；576B；check 核心=0xe6e440 checkParamForImagesIDPicture）。
func (m *middleware) paramValidateForImagesIDPictureBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForImagesIDPicture(c); httpCode != 200 { // 0xe6e440 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForImagesAdsPictureBody — FUNC-0xe694c0 体（middle_param_validate.go:1253；576B；check 核心=0xe6f240 checkParamForImagesAdsPicture）。
func (m *middleware) paramValidateForImagesAdsPictureBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForImagesAdsPicture(c); httpCode != 200 { // 0xe6f240 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForImagesSRBody — FUNC-0xe69780 体（middle_param_validate.go:1270；576B；check 核心=0xe70180 checkParamForImagesSR）。
func (m *middleware) paramValidateForImagesSRBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForImagesSR(c); httpCode != 200 { // 0xe70180 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForImagesInPaintBody — FUNC-0xe69a40 体（middle_param_validate.go:1287；576B；check 核心=0xe70f60 checkParamForImagesInPaint）。
func (m *middleware) paramValidateForImagesInPaintBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForImagesInPaint(c); httpCode != 200 { // 0xe70f60 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForImagesInferBody — FUNC-0xe69d00 体（middle_param_validate.go:1304；576B；check 核心=0xe71e60 checkParamForImagesInfer）。
func (m *middleware) paramValidateForImagesInferBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForImagesInfer(c); httpCode != 200 { // 0xe71e60 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForImagesExtractImageFeatureBody — FUNC-0xe69fc0 体（middle_param_validate.go:1321；576B；check 核心=0xe72c40 checkParamForImagesExtractImageFeature）。
func (m *middleware) paramValidateForImagesExtractImageFeatureBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForImagesExtractImageFeature(c); httpCode != 200 { // 0xe72c40 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForImagesSamClickMattingBody — FUNC-0xe6a280 体（middle_param_validate.go:1338；576B；check 核心=0xe735a0 checkParamForImagesSamClickMatting）。
func (m *middleware) paramValidateForImagesSamClickMattingBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForImagesSamClickMatting(c); httpCode != 200 { // 0xe735a0 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForImagesSamAutoMaskBody — FUNC-0xe6a540 体（middle_param_validate.go:1355；576B；check 核心=0xe744a0 checkParamForImagesSamAutoMask）。
func (m *middleware) paramValidateForImagesSamAutoMaskBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForImagesSamAutoMask(c); httpCode != 200 { // 0xe744a0 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForAudioSpeechBody — FUNC-0xe7a580 体（middle_param_validate.go:2820；576B；check 核心=0xe7a7c0 checkParamForAudioSpeech）。
func (m *middleware) paramValidateForAudioSpeechBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForAudioSpeech(c); httpCode != 200 { // 0xe7a7c0 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForModerationsBody — FUNC-0xe7c1c0 体（middle_param_validate.go:3205；736B；check 核心=0xe7c5a0 checkParamForModerations）。
func (m *middleware) paramValidateForModerationsBody(c gin_core.Context) {
	t := time.Now()
	defer func() { // func1.1=FUNC-0xe7c4a0（open-coded defer；捕获 t）
		prometheus.Wrapper.LatencyLog(prometheus.LatencyRecord{ // CALL 0xcf9c60
			Time:   time.Since(t),
			Api:    "ParamValidate",   // 13B@0x10faf4b
			Module: "moderations_api", // 15B@0x10fce10（与波4 FreqLimitForModerations 同标签）
		})
	}()
	if httpCode, errCode, reason := m.checkParamForModerations(c); httpCode != 200 { // 0xe7c5a0 CALL + CMP 0xc8；defer 两路均打点
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason))
	}
}

// paramValidateForImagesChangeBgBody — FUNC-0xe7d220 体（middle_param_validate.go:3312；576B；check 核心=0xe74f60 checkParamForImagesChangeBg）。
func (m *middleware) paramValidateForImagesChangeBgBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForImagesChangeBg(c); httpCode != 200 { // 0xe74f60 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForImagesColorBody — FUNC-0xe7d4e0 体（middle_param_validate.go:3329；576B；check 核心=0xe75d80 checkParamForImagesColor）。
func (m *middleware) paramValidateForImagesColorBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForImagesColor(c); httpCode != 200 { // 0xe75d80 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForImagesOcrBody — FUNC-0xe7d7a0 体（middle_param_validate.go:3346；576B；check 核心=0xe76dc0 checkParamForImagesOcr）。
func (m *middleware) paramValidateForImagesOcrBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForImagesOcr(c); httpCode != 200 { // 0xe76dc0 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForImagesAutoRmWatermarkBody — FUNC-0xe7da60 体（middle_param_validate.go:3363；576B；check 核心=0xe77b00 checkParamForImagesAutoRmWatermark）。
func (m *middleware) paramValidateForImagesAutoRmWatermarkBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForImagesAutoRmWatermark(c); httpCode != 200 { // 0xe77b00 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForImagesOcrTableBody — FUNC-0xe7dd20 体（middle_param_validate.go:3380；576B；check 核心=0xe78840 checkParamForImagesOcrTable）。
func (m *middleware) paramValidateForImagesOcrTableBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForImagesOcrTable(c); httpCode != 200 { // 0xe78840 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForImagesSimpleDrawBody — FUNC-0xe7dfe0 体（middle_param_validate.go:3397；576B；check 核心=0xe79700 checkParamForImagesSimpleDraw）。
func (m *middleware) paramValidateForImagesSimpleDrawBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForImagesSimpleDraw(c); httpCode != 200 { // 0xe79700 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForCreateAssistantBody — FUNC-0xe7e2a0 体（middle_param_validate.go:3414；576B；check 核心=0xe7e4e0 checkParamForCreateAssistant）。
func (m *middleware) paramValidateForCreateAssistantBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForCreateAssistant(c); httpCode != 200 { // 0xe7e4e0 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForListAssistantsBody — FUNC-0xe7fbe0 体（middle_param_validate.go:3530；576B；check 核心=0xe7fe20 checkParamForListAssistants）。
func (m *middleware) paramValidateForListAssistantsBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForListAssistants(c); httpCode != 200 { // 0xe7fe20 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForModifyAssistantBody — FUNC-0xe80720 体（middle_param_validate.go:3587；576B；check 核心=0xe80960 checkParamForModifyAssistant）。
func (m *middleware) paramValidateForModifyAssistantBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForModifyAssistant(c); httpCode != 200 { // 0xe80960 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForCreateThreadBody — FUNC-0xe81ba0 体（middle_param_validate.go:3698；576B；check 核心=0xe81de0 checkParamForCreateThread）。
func (m *middleware) paramValidateForCreateThreadBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForCreateThread(c); httpCode != 200 { // 0xe81de0 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForCreateMessageBody — FUNC-0xe825e0 体（middle_param_validate.go:3755；576B；check 核心=0xe82820 checkParamForCreateMessage）。
func (m *middleware) paramValidateForCreateMessageBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForCreateMessage(c); httpCode != 200 { // 0xe82820 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForListMessagesBody — FUNC-0xe82fa0 体（middle_param_validate.go:3804；576B；check 核心=0xe831e0 checkParamForListMessages）。
func (m *middleware) paramValidateForListMessagesBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForListMessages(c); httpCode != 200 { // 0xe831e0 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForCreateRunBody — FUNC-0xe83b40 体（middle_param_validate.go:3861；576B；check 核心=0xe83d80 checkParamForCreateRun）。
func (m *middleware) paramValidateForCreateRunBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForCreateRun(c); httpCode != 200 { // 0xe83d80 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForCreateThreadAndRunBody — FUNC-0xe84f40 体（middle_param_validate.go:3951；576B；check 核心=0xe85180 checkParamForCreateThreadAndRun）。
func (m *middleware) paramValidateForCreateThreadAndRunBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForCreateThreadAndRun(c); httpCode != 200 { // 0xe85180 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForListRunsBody — FUNC-0xe86100 体（middle_param_validate.go:4045；576B；check 核心=0xe86340 checkParamForListRuns）。
func (m *middleware) paramValidateForListRunsBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkParamForListRuns(c); httpCode != 200 { // 0xe86340 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}

// paramValidateForProxyModelPermissionBody — FUNC-0xe86c40 体（middle_param_validate.go:4102；576B；check 核心=0xe86e80 checkProxyModelPermission）。
func (m *middleware) paramValidateForProxyModelPermissionBody(c gin_core.Context) {
	if httpCode, errCode, reason := m.checkProxyModelPermission(c); httpCode != 200 { // 0xe86e80 CALL + CMP 0xc8
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // FormatInt+codeText+concatstring3
	}
}
