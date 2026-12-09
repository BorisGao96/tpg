// Reconstruction of app/internal/web/service/chat_service — service_pre_report.go 计费预报告
// — MOD-033（P07-B40 W2 实施轮，1 函数源码重建）。
//
// 语义依据（P06-B13 五件套，asm-first 逐指令复核）：
//
//	analysis/function_reports/FUNC-0xdff2e0/{analysis.md,disassembly.asm,metadata.json,
//	evidence.json,pseudocode_ghidra.c}
//	+ original/app ELF 直读（日志/键串 9 处逐字节：0x1af1a60/0x1af1a70/0x1af1a80/0x1af1a90/
//	0x1af1aa0/0x1af3e60/0x1af3e70/0x1af3e80/0x1af3e90 + "adm_pre_report_use_pid" 22B@0x1105cac
//	+ "360GPT"/"360gpt" 6B@0x10f2506/0x10f250c）+ DWARF 局部名（readelf debug_info DIE
//	0x319197：apiKey:954/length:955/n:956/userId:957/defaultMaxTokens:958/preReportParam:959/
//	errCode+err:967/tmpPreReportParamJson:970+1001）+ nm 对账（7 intid 取值器、
//	sync.(*Map).Swap 0x47dde0、log.Error 0xd1bea0、mapaccess1_fast64 0x416540、convT64/convT、
//	gin fun[43]=Set itab+0x170 @0xdffa5d）。
//
// 报告面勘误（本批独立证据裁定，不改 analysis/ 报告文件）：
//   - **未知 errno 缺省分支含 360 模型特判与 (500,1003) 出口**：asm 0xdff780-0xdffa24 与
//     Ghidra 伪代码一致——log.Error("pre report error unknown ",errno) 后
//     HasPrefix("360GPT")||Contains("360gpt") 不满足 → Swap("1-0") + return (500, 1003,
//     codeText[1003])（0x3eb @0xdffa01/0xdffa17）；360 族 → marshal+fallback 日志 +
//     Swap("1-1") + (200,0,"")。analysis.md 伪码「default→(200,0,"") 不阻断」漏掉该分叉，
//     evidence.json entry4 同源失真。
//   - analysis.md 伪码 switch 顺序 30104/30103/30102/30101 与 asm 比较链
//     0x7598→0x7597→0x7595→0x7596（30104/30103/30101/30102）不符，本文件按 asm 序
//     （0xdff740-0xdff772 + TEST RAX,RAX @0xdff780 case 0 / default）。
//   - analysis.md「Set 键 22B@0xf3a4c0」地址误：0xf3a4c0 是 string rtype（Swap 键 eface 的
//     tab 槽同址 @0xdffa68），Set 键串数据 @0x1105cac（len 0x16 @0xdffa58）。
//   - 接口返回寄存器映射（evidence 留 P07 项随轮落定）：PreReportUseResponse 32B=4 词
//     Errno@RAX/Message@RBX:RCX/Pid@RDI + err@RSI:R8 + code@R9——与实体面
//     PreReportUseResponse{Errno;Message;Data.Pid} 布局逐槽吻合（Set 的 convT64 实参 RDI
//     @0xdffa25-0xdffa28 直证 pid 槽；codeText[errCode] 实参 [RSP+0xe0]←R9 @0xdff511）。
//
// §12 注记：本文件不含凭据/内网地址；"1-1"/"1-0" 为 sync.Map 状态键（0x1af3e80/0x1af3e90
// 直读）；PreReportUse 硬编码上游令牌属 adm_manage_api_repo 交付面（repo_result.go §12 注记），
// 本文件零复现。
package chat_service

import (
	"encoding/json"
	"strings"
	"sync"

	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/web/code"
	"app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// Reconstruction of FUNC-0xdff2e0 (P06-B13) — evidence: analysis.md (E2/E3/E5); R-state: R06
// service_completions.go:953。计费预报告（519 指令；DB 直接入边 2：
// doProcessQuestionStream@0xe04b40、doProcessQuestionNotStream@0xe10af6）。
// 返回 (httpCode, errCode, text)；dispatchMap（调用方 *sync.Map）7 处 Swap 状态标记：
// 成功/未知 errno-360 族/err-360 族 = "1-1"，4 错误 errno + 非 360 失败 = "1-0"
// （键 3B@0x1af3e80/0x1af3e90，值 staticbool true 0x2212ac8；Swap 0x47dde0 返回值弃）。
func (s *service) preReportUse(c gin_core.Context, dispatchMap *sync.Map) (int, int, string) {
	apiKey := intid.ApiKeyString(c)                          // 954（0xd1ab20 @0xdff323）
	length := intid.PromptTokensInt(c)                       // 955（0xd1a520 @0xdff348；DWARF 名 length）
	n := intid.CompletionsParamNInt(c)                       // 956（0xd188a0 @0xdff365）
	userId := intid.ParamUserString(c)                       // 957（0xd18420 @0xdff382）
	defaultMaxTokens := intid.CompletionsDefaultMaxTokens(c) // 958（0xd18960 @0xdff3a7）
	// PreReportUseParam 144B/12 字段（rtype 0x109dd20）：duffzero 0x474379 @0xdff42a +
	// 逐槽写 0xdff433-0xdff4b3；Images/ImgW/ImgH/Action/Quality/OrgId 零值不写（asm 零写直证）
	preReportParam := adm_manage_api_entity.PreReportUseParam{ // 959
		KeyVal:       apiKey,                      // +0x00 [0x190/0x198] @0xdff433-0xdff44b
		Model:        intid.RequestModelString(c), // +0x10（0xd17960 @0xdff3c4；[0x1a0/0x1a8] @0xdff453-0xdff46b）
		UseTokensReq: length,                      // +0x20 [0x1b0] @0xdff473-0xdff47b
		UseTokensRep: n * defaultMaxTokens,        // +0x28 IMUL @0xdff3fe（[0x1b8] @0xdff483）
		ReqId:        intid.RequestIdString(c),    // +0x48（0xd17720 @0xdff3e9；[0x1d8/0x1e0] @0xdff48b-0xdff493）
		UserId:       userId,                      // +0x58（[0x1e8/0x1f0] @0xdff49b-0xdff4b3）
	}
	// itab fun[4]+0x38 @0xdff4ce（B11 中间件侧同槽互证）；144B 值传栈 [RSP+0x00..0x90]
	//（duffcopy 0x4746c2 @0xdff4ea + RDI=RSP @0xdff4d2）；返回 32B=4 词 rsp +
	// err@RSI:R8 + code@R9（寄存器映射勘误见头注）
	rsp, err, errCode := s.admManageApi.PreReportUse(c, preReportParam) // 967（CALL RDX @0xdff506；TEST RSI @0xdff508）
	if err != nil {                                                     // 0xdff511-0xdff6d4（errCode R9→[0xe0] @0xdff511）
		if !strings.HasPrefix(preReportParam.Model, "360GPT") && !strings.Contains(preReportParam.Model, "360gpt") { // 0xdff519-0xdff575（[0x1a0/0x1a8]=param.Model；"360GPT" 6B memequal + "360gpt" Index 0x515200）
			dispatchMap.Swap("1-0", true)           // 0xdff6d5-0xdff6f9
			return 500, errCode, code.Text(errCode) // 0xdff6fe-0xdff735（mapaccess1_fast64 hmap 0x2262398 rtype 0xf8f2c0；EAX=0x1f4）
		}
		tmpPreReportParamJson, _ := json.Marshal(preReportParam)                                    // 970（convT rtype 0x109dd20 @0xdff58a + Marshal 0x521c60 @0xdff599）
		log.NewLogger(c).With("request_param", tmpPreReportParamJson).Info("PreReportUse fallback") // 0xdff5c6-0xdff690（NewLogger 0xd1b960；With 0xad47c0 双参 [2]iface newobject——"request_param" 13B@0x1af3e60 + convTslice []byte 0xf293e0 @0xdff620-0xdff634；Info 0xad4940 单参——"PreReportUse fallback" 21B@0x1af3e70）
		dispatchMap.Swap("1-1", true)                                                               // 0xdff696-0xdff6ba
		return 200, 0, ""                                                                           // 0xdff6bf-0xdff6d3（EAX=0xc8）
	}
	switch rsp.Errno { // 0xdff740-0xdff783（CMP 0x7598/0x7597/0x7595/0x7596 + TEST；顺序勘误见头注）
	case 30104: // 0x7598 → 0xdffd41
		log.Error(c, "pre report apikey not enough ", rsp.Errno) // 2 元 args（newobject [2]iface 0xf4c320 @0xdffd48；文案 29B@0x1af1a60 含尾空格；convT64 @0xdffd6f；log.Error 0xd1bea0 @0xdffdc0）
		dispatchMap.Swap("1-0", true)                            // 0xdffdce-0xdffdea
		return 401, 1004, code.Text(1004)                        // 0xdffdef-0xdffe20（0x3ec；EAX=0x191）
	case 30103: // 0x7597 → 0xdffc61
		log.Error(c, "pre report apikey day limit ", rsp.Errno) // 文案 28B@0x1af1a70（0xdffc7f-0xdffcce）
		dispatchMap.Swap("1-0", true)                           // 0xdffc06-0xdffc2a
		return 401, 1006, code.Text(1006)                       // 0x3ee（0xdffd0f-0xdffd38）
	case 30101: // 0x7595 → 0xdffb81
		log.Error(c, "pre report apikey not exist ", rsp.Errno) // 文案 28B@0x1af1a80（0xdffb9f-0xdffbee）
		dispatchMap.Swap("1-0", true)                           // 0xdffbb6-0xdffbda
		return 401, 1007, code.Text(1007)                       // 0x3ef（0xdffbf4-0xdffc1d）
	case 30102: // 0x7596 → 0xdffa9e
		log.Error(c, "pre report apikey expire ", rsp.Errno) // 文案 25B@0x1af1a90（0xdffabc-0xdffb0b）
		dispatchMap.Swap("1-0", true)                        // 0xdffcb6-0xdffb4a
		return 401, 1008, code.Text(1008)                    // 0x3f0（0xdffb4f-0xdffb78）
	case 0: // TEST RAX,RAX @0xdff780 → 0xdffa25
		c.Set("adm_pre_report_use_pid", rsp.Data.Pid) // 0xdffa25-0xdffa5d（convT64 0x40fca0 @0xdffa28；键 22B@0x1105cac len 0x16；fun[43] itab+0x170 @0xdffa35-0xdffa5d）
		dispatchMap.Swap("1-1", true)                 // 0xdffa60-0xdffa84
		return 200, 0, ""                             // 0xdffa89-0xdffa9d
	default: // 0xdff789-0xdffa24（未知 errno；报告面漏分叉勘误见头注）
		log.Error(c, "pre report error unknown ", rsp.Errno)                                                         // 0xdff789-0xdff812（文案 25B@0x1af1aa0；errno 经 [0xf8] 暂存 convT64 @0xdff7ba-0xdff7c2）
		if !strings.HasPrefix(preReportParam.Model, "360GPT") && !strings.Contains(preReportParam.Model, "360gpt") { // 0xdff817-0xdff868
			dispatchMap.Swap("1-0", true)     // 0xdff9ca-0xdff9ee
			return 500, 1003, code.Text(1003) // 0xdff9f3-0xdffa24（0x3eb 立即数；EAX=0x1f4）
		}
		tmpPreReportParamJson, _ := json.Marshal(preReportParam)                                    // 1001（第二副本 @0xdff880-0xdff88f）
		log.NewLogger(c).With("request_param", tmpPreReportParamJson).Info("PreReportUse fallback") // 0xdff8ac-0xdff985
		dispatchMap.Swap("1-1", true)                                                               // 0xdff98b-0xdff9af
		return 200, 0, ""                                                                           // 0xdff9b4-0xdff9c8
	}
}
