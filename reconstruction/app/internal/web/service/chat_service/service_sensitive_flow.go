// Reconstruction of app/internal/web/service/chat_service — service_sensitive_flow.go
// 敏感链问答双侧主流程（问题侧聚合核+逐片协程 / 答案侧非流式检测+公共核+流式委托）
// — MOD-033（P07-B40 W5 实施轮，10 函数源码重建 + 2 类型面）。
//
// 语义依据（P06-B13 五件套，asm-first 逐指令复核；坐标见各函数头注/行注）：
//
//	analysis/function_reports/FUNC-0xe1ffe0, FUNC-0xe21a20, FUNC-0xe219c0,
//	FUNC-0xe23560, FUNC-0xe23680, FUNC-0xe24260, FUNC-0xe24200, FUNC-0xe24820,
//	FUNC-0xe24940, FUNC-0xe25400/{analysis.md,disassembly.asm,metadata.json,
//	evidence.json,pseudocode_ghidra.c}
//	+ original/app ELF 直读复核（python LE 逐字节）：
//	  - 策略串/常量："normal_model"(12B@0x10fa3a1)/"question"(8B@0x10f5b47，静态头
//	    0x1af4030)/"answer"(6B@0x10f2962，静态头 0x1af4040)/"none"(4B@0x10ea65f)/
//	    "reject"(6B@0x10f2968)/"observe"(7B@0x10f4246)/48B 历史固定答 "历史上下文存在违规，
//	    请新开会话。"(48B@0x1128185)/能力词 "SW-01"(5B@0x10ef2af)/"LLM-01"(6B@0x10f2944)/
//	    "IMG-01"(6B@0x10f294a)/能力键 "image"(5B@0x10eee77)/"ocr"(3B@0x10e9aba)/
//	    "input"(5B@0x10ef2b9)/"input_image"(11B@0x10f930f)/"output"(6B@0x10f296e)/
//	    "zhinao"(6B@0x10f2950)/通道 "tpg_api_1"(9B@0x10f702b)/"tpg_api_2"(9B@0x10f703d)/
//	    分隔 "|"(@0x1aede20 1B)/超限键 "is_safety_model_prompt_oversized"(32B@0x1114005)/
//	    敏感六键 sensitive_pos/input/input_mask/label/word/suggest/content_security_risk_level
//	    （0x10faef0/0x10fce2e/0x11034f8/0x10fce3d/0x10fbd7d/0x10ff577/0x110c7bc）/
//	    With 键静态头 0x1af4050..0x1af40b0（messages/reply_rst/sensitive_pos/sensitive_word/
//	    sensitive_input/sensitive_strategy/sensitive_label 逐头直读）+ Info 文案头
//	    0x1af40c0={0x10fe7c8,16}="sensitive reject"（空格 16B——报告面 "sensitive_reject"
//	    拼写勘误见头注）/panic 文案头 0x1af1c60={0x1101ff9,19}="panic recover. err:"。
//	  - HitStrategy 静态模板 0x1b0b820/8d0/980/a30/ae0（各 0xb0=176B）LE 全量直读：非零仅
//	    Action 槽（+0x08/+0x10）reject/safe_model/none/data_mask/observe；reject 模板
//	    Reply 槽 {0,0}，其余四模板 Reply={0x1af0e48,0}（空串 rodata 指针形态）——模板差异
//	    源级以 reject 字面量不写 Reply（调用结果后填）、其余字面量显式 Reply: "" 承载。
//	  - DWARF（readelf --debug-dump=info）：SensitiveRst DIE 0x1a455a（176B 12 字段名/偏移
//	    逐项）/SensitiveAnswerRst DIE 0x1a4c1c（32B 4 字段）/func1.1 inline frame 0x27ef31=
//	    sync.(*WaitGroup).Done（源级 Done 形态直证）/func1 局部名全量（textAbilityList:3943/
//	    imageAbilityStage:3944/cfgContent:3949/admKeyInfo:3956/err2:3956/dependency:3963/
//	    err3:3963/isHistory:3971/textNum/splitIdx/splitIdxImg/result:3985/err:3986/errCode:
//	    3987）+ 答侧（&messages:4245/questionAll:4247/&msgContent:4248/reasoningContentAll:
//	    4249/&reasoningContent:4250/msg:4251/sensitiveRstAll:4263/&j:4264/&questionAllRune:
//	    4265/&wg:4269/num:4270/sensitiveRst:4274/i:4276/endIdx:4285/hit/mask/inputMask/err/
//	    errCode:4289/answerNew:4339/answerTmp,err:4340/row:4344）+ 父函数（questionAllArr,
//	    splitIdx:3909/num:3910/textNum:3911/imgUrlArr,splitIdxImg:3912/&wg:3914/sensitiveRst:
//	    3930/&safetyReplyMode:3931/&isSafetyReplyModelAdrNull:3932/&safeReplyEnabled:3933/
//	    i:3934/errIdx:4107/rejectIdx:4108/whiteAnswerIdx:4109/safeModelIdx:4110/dataMaskIdx:
//	    4111/observeIdx:4112/noneIdx:4113/rejectLabels:4114/idx,val:4115/finalIdx:4133）+
//	    AnswerCommon（abilityList:4381/cfgContent,err:4383/result,err,errCode:4388）。
//
// 签名裁定（DWARF 原型）：processSensitiveQuestionNew (s,c,messages)→(string,string,error,int)
// （hitAction,rstContent）；processSensitiveAnswerNewForNotStream/ForStream/Common
// (s,c,…word/answer)→(bool,bool,json.RawMessage/string,error,int)（isHit,isMask,reply）。
//
// 报告面勘误/落定（本波独立证据裁定，不改 analysis/ 报告文件）：
//   - FUNC-0xe1ffe0 analysis.md「策略优先级 err>white_answer>reject>safe_model>…」次序失实：
//     asm 优先级链 0xe2078d-0xe207e6 逐级 CMP 顺序 errIdx→R15(rejectIdx)→R12(whiteAnswerIdx)
//     →R10(safeModelIdx)→R9(dataMaskIdx)→R8(observeIdx)→RDI(noneIdx)——reject 先于
//     white_answer（R15 仅 reject 分支写 @0xe2064e、R12 仅 white_answer 分支写 @0xe2068a，
//     写点/链序双证）。本文件按 asm。
//   - FUNC-0xe1ffe0 analysis.md reject 归并分支 `strings.Split(rst.SensitiveInput,"|")`
//     失实：asm 0xe2050a-0xe20512 读元素 +0x60/+0x68 = SensitiveLabel（同函数 6 键落盘面
//     0xe208e4→键 "sensitive_label" 同源同槽直证）——Split 对象是 SensitiveLabel，产物入
//     GetRandomRejectLibraryParam.LabelList（DWARF rejectLabels 直证，非报告面 hitQ）。
//   - FUNC-0xe1ffe0 analysis.md「6+1 键落盘含 sensitive_pos + 同键复写」失实：asm 首块恰
//     6 键（0xe20866-0xe20a12：input/input_mask/label/word/suggest/risk_level）；sensitive_pos
//     全函数仅一处写（0xe20afc 区 Set fun[43]），门 = Action∈{safe_model,reject,data_mask,
//     observe}（0xe20a44-0xe20afa 单读四比较）+ 二次 ContextIsNil（0xe20b0c）。
//   - FUNC-0xe24940 analysis.md Info("sensitive_reject") 拼写失实：ELF 直读 0x1af40c0 头
//     16B = "sensitive reject"（空格）——hex/十进制换算缺陷族同源，本文件按 ELF。
//   - FUNC-0xe23680 analysis.md 伪码 `if err := json.Unmarshal(answer,&resp)` 失实：asm
//     0xe2370f CALL 后直落 newobject（0xe23714），无 err 判定——err 丢弃照录（fail-open）。
//   - FUNC-0xe23680 analysis.md 归并「ErrCode→IsHit→IsMask 首中即返 / (true,false,…,0)」
//     失实：asm 首判 Err.tab（TEST [elem+0x8] @0xe23cfa；ErrCode 无独立首判），且 IsHit/
//     IsMask/ErrCode 三路全部透传（0xe23d5e-0xe23d87 返回寄存器装配逐字直证）——
//     `return true, rst.IsMask, answerTmp, nil, rst.ErrCode` 形态，本文件按 asm。
//   - FUNC-0xe23560/0xe24820 analysis.md「wg.Add(-1)」表述：DWARB inline frame 0x27ef31
//     直证源级为 sync.(*WaitGroup).Done（内联展开即 CALL 0x480560 RBX=-1 同形），源级按 Done。
//   - SensitiveRst/SensitiveAnswerRst 字段全名落定（analysis.md 未决 2 自认全名置信 C）：DWARF
//     DIE 0x1a455a/0x1a4c1c 逐字段直证 Action/SensitiveLabel/SensitiveWord/SensitiveSuggest/
//     SensitiveRiskLevel/SensitiveInputMask/SensitiveEvidences——报告面 HitAction/Label/Word/
//     Suggest/RiskLevel/InputMask/Evidences 均缩写形，本文件按 DWARF。
//
// 受控披露（不可考细节，如实标注）：
//   - 父函数归并寄存器角色勘误（对初版 W5 解码的自行更正）：asm XOR ESI(0) @0xe203ca 为
//     循环计数器轮转槽、RDI(-1) @0xe203cc 才是 noneIdx——noneIdx 与其余六跟踪者同为 -1 初值；
//     若按 0 初值直译，无命中归并将错误返回 0 号元素而非 "none"（W5 测试面逐态复算直证）。
//   - 答案侧 round0 的 []rune(msgContent) 死转换（asm 0xe239e0 转换、0xe23a42 即被
//     []rune(reasoningContent) 覆写）——ISSUE-P06-051 同族死存储，照录不修正。
//   - FUNC-0xe24940 私有化缺省死分支：asm 0xe24ab1-0xe24ae9 的 ["SW-01","LLM-01"] [2]string
//     装配恒不可达（0xe24ab6 ECX 自比 "outp" 恒等、JNZ 恒不跳）——源级以 sceneKey 自比
//     if/else-if/else 形态承载，else 分支照录（编译期常量折叠除外）。
//   - answer 侧 answerNew（DWARF 0x320d81 decl_line 4339，位置=answer 形参寄存器
//     RDI:RSI:R8 三字直证）：Marshal err 回退别名，answerTmp=answerNew 形态照录。
//   - func2（0xe219c0/0xe24200）无源级函数体：编译器生成的 go-statement trampoline（孪生
//     69B/23 指令逐条对位，仅地址差；funcval {F;X0=func1 闭包值;X1=i}，newproc 实启动
//     func2→转发 func1(i)）——源级由本文件 go 语句承载，登记映射注记照此句式。
//   - func1.1（0xe23560/0xe24820）孪生 58 指令对位：defer 闭包（wg.Done 先于 recover、
//     zap.S().log(Error,"panic recover. err:",r,string(debug.Stack())) 3 元 args）——源级
//     由 defer func(){}() 承载。
//   - func1 逐片协程共享面（ISSUE-P06-052 同族）：问题侧 func1 对 *safetyReplyMode/
//     *safeReplyEnabled/*isSafetyReplyModelAdrNull 的多协程无同步写（0xe2321a/0xe23348/
//     0xe23434）与父核 wg.Wait 后无同步读（0xe20ba6-0xe20bbc）；答案侧 func1 对共享串
//     *reasoningContent/*msgContent 的 strings.Replace 无同步写（0xe24545/0xe2460c）——
//     按 asm 语义落码不加锁；测试以 !race 文件隔离并发写面 + 轮询超时等待并披露。
//   - issue 面无前置声明缺口：本波 10 函数的被调全部为已交付面（getSplitMessages/
//     getImgUrl/util.String/getTraceFieldData/GetRandomSensitiveAnswerReply/UniSensitive/
//     UniSensitiveImage/GetKeyInfo/GetModelRoute/GetRandomRejectLibrary/intid 族/env.Active），
//     零 increment-face。
//
// §12 注记：本文件不含凭据/内网地址。"tpg_api_1"/"tpg_api_2" 为敏感库业务通道字面量
// （0x10f702b/0x10f703d 直读）；"SW-01"/"LLM-01"/"IMG-01" 为能力词业务字面量；
// "zhinao"/"input"/"input_image"/"output" 为配置键业务字面量；其余键串/日志文案均为
// 业务字面量，随行入源。
package chat_service

import (
	"encoding/json"
	"runtime/debug"
	"strings"
	"sync"
	"time"

	"app/internal/pkg/config"
	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/pkg/util"
	"app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/repository/api_repo/sensitive_word_repo"

	"v.src.corp.qihoo.net/soweb/go-lego/pkg/env"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/logger"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// SensitiveRst — 问题侧逐片检测结果行（DWARF DIE 0x1a455a/176B，字段名/偏移逐项直证）。
// func1 唯一写入方（HitStrategy 静态模板 0x1b0b820/8d0/980/a30/ae0 + 字段补写）；父函数
// 归并消费（Action/Reply/Err/ErrCode/SensitiveEvidences 上抛，其余六键落盘）。
type SensitiveRst struct {
	IsHistory          bool            // +0x00
	Action             string          // +0x08（策略词 reject/white_answer/safe_model/data_mask/observe/none）
	Reply              string          // +0x18
	Err                error           // +0x28
	ErrCode            int             // +0x38
	SensitiveInput     string          // +0x40（UniResult.Input）
	SensitiveInputMask string          // +0x50（UniResult.Result.InputDatamask）
	SensitiveLabel     string          // +0x60（Join(Labels,"|")）
	SensitiveWord      string          // +0x70（Join(HitWords,"|")）
	SensitiveSuggest   string          // +0x80（UniResult.Result.Suggest）
	SensitiveRiskLevel int             // +0x90（UniResult.Result.TopLevel）
	SensitiveEvidences json.RawMessage // +0x98（UniResult.Result.Evidences）
}

// SensitiveAnswerRst — 答案侧逐片检测结果行（DWARF DIE 0x1a4c1c/32B；32B 步进 0xe23cfa 区直证）。
type SensitiveAnswerRst struct {
	IsHit   bool  // +0x00
	IsMask  bool  // +0x01
	Err     error // +0x08
	ErrCode int   // +0x18
}

// Reconstruction of FUNC-0xe1ffe0 (P06-B13) — evidence: analysis.md (E2/E5, 勘误见文件头注);
// R-state: R06。service_completions.go:3900。问题侧敏感检测聚合核（1195 指令/6609B body/
// 6624B 槽位；DB 直呼入边 CompletionsEvaluate.func1/CompletionsEval.func1/processSensitiveInput/
// doProcessQuestionNotStreamForEvaluate/doProcessQuestionNotStreamForEval ×1）。
// getSplitMessages/getImgUrl 分片 → 逐片 go func1（错峰 i*20ms；UniSensitive("tpg_api_1")/
// UniSensitiveImage）→ wg.Wait → 策略归并（优先级 err>reject>white_answer>safe_model>
// data_mask>observe>none，头注勘误）→ 6 键落盘 + sensitive_pos 四动作门 → safe_model 三态
// 改写 + 多模态 image_url 升级 reject → data_mask 掩写映射聚合 → reject 拒答库 + IsHistory
// GetKeyInfo 改写 → (Action, Reply, Err, ErrCode)。
// DWARF 局部名：questionAllArr,splitIdx:3909/num:3910/textNum:3911/imgUrlArr,splitIdxImg:
// 3912/sensitiveRst:3930/safetyReplyMode:3931/isSafetyReplyModelAdrNull:3932/safeReplyEnabled:
// 3933/i:3934/errIdx:4107/rejectIdx:4108/whiteAnswerIdx:4109/safeModelIdx:4110/dataMaskIdx:
// 4111/observeIdx:4112/noneIdx:4113/rejectLabels:4114/idx,val:4115/finalIdx:4133。
func (s *service) processSensitiveQuestionNew(c gin_core.Context, messages []openai_model_entity.Message) (string, string, error, int) {
	questionAllArr, splitIdx := getSplitMessages(messages) // 3909（0xe20040 CALL 0xe1f940，W4 交付面）
	num := 0                                               // 3910（asm 与 textNum+len(imgUrlArr) 合流 0xe200ad LEA）
	textNum := len(questionAllArr)                         // 3911（[RSP+0x110] getSplitMessages 返回 len）
	imgUrlArr, splitIdxImg := getImgUrl(messages)          // 3912（0xe20080 CALL 0xe1e5e0；splitIdxImg=[RSP+0xc0]）
	num = textNum + len(imgUrlArr)                         // 0xe200ad LEA RSI,[RBX+RDX]
	wg := new(sync.WaitGroup)                              // 3914（newobject 0x1009b20 @0xe200b9）
	wg.Add(num)                                            // 0xe200d5 CALL 0x480560（RBX=num）
	sensitiveRst := make([]SensitiveRst, num)              // 3930（makeslice 0x109da20 @0xe200ec）
	safetyReplyMode := "normal_model"                      // 3931（newobject(string)+{0x10fa3a1,12} @0xe200f9-0xe2011c）
	isSafetyReplyModelAdrNull := false                     // 3932（newobject(bool) 无字节写 @0xe2011f）
	safeReplyEnabled := true                               // 3933（newobject(bool)+byte=1 @0xe20133-0xe20147）
	for i := 0; i < num; i++ {                             // 3934（0xe2014a 循环头 CMP RCX,total）
		// func2（FUNC-0xe219c0）= 编译器生成的 go-statement trampoline（孪生 23 指令；funcval
		// 0x10032e0={F;X0=func1 闭包值;X1=i}，newproc@0xe20160 实启动 func2→转发 func1(i)）——
		// 源级由本 go 语句承载，登记映射注记照此句式。func1 闭包捕获序 = 函数体首引用序：
		// wg/c/safetyReplyMode/s/safeReplyEnabled/isSafetyReplyModelAdrNull/textNum/splitIdx/
		// splitIdxImg/questionAllArr/imgUrlArr/sensitiveRst（DWARF 闭包类型 DIE 0x1a4201 直证）。
		// ISSUE-P06-052 同族：func1 对 *safetyReplyMode/*safeReplyEnabled/*isSafetyReplyModelAdrNull
		// 多协程无同步写（0xe2321a/0xe23348/0xe23434），父核 wg.Wait 后直读（0xe20ba6-0xe20bbc）——
		// 按 asm 语义落码不加锁（披露）。
		go func(i int) { // 3935（func1 @0xe21a20，1173 指令）
			defer func() { // 3936（func1.1 @0xe23560 孪生 58 指令；DWARF inline Done 0x27ef31 直证源级 Done 形态）
				wg.Done()                         // 0xe23586 CALL 0x480560（RBX=-1=Done 内联展开；先于 recover 无条件记账）
				if err := recover(); err != nil { // 3938（0xe23593 CALL 0x43d300 gorecover）
					logger.S().Error("panic recover. err:", err, string(debug.Stack())) // 0xe235b3 zap.S + 0xe235c0 debug.Stack + 0xe23666 log EBX=2（文案头 0x1af1c60）
				}
			}()
			time.Sleep(time.Duration(i) * 20 * time.Millisecond)                          // 0xe21b57 CALL 0x470940（IMUL RBX,RAX,0x1312d00=20ms）
			textAbilityList := []string{"SW-01", "LLM-01"}                                // 3943（[2]string 0xf4d860 装配 @0xe21b5c-0xe21b7f）
			imageAbilityStage := map[string]sensitive_word_repo.UniSensitiveAbilityStage{ // 3944（makemap_small 0xf939a0 @0xe21b95）
				"image": {AbilityList: []string{"IMG-01"}}, // 6B@0x10f294a（0xe21ba2-0xe21bc5 mapassign）
				"ocr":   {AbilityList: []string{"SW-01"}},  // 5B@0x10ef2af（0xe21c26-0xe21c49）
			}
			if intid.IsPrivateBool(c) { // 0xe21cb9 CALL 0xd1a0a0（键 "is_private"；缺省 true）
				cfgContent, err := config.GetCnf() // 3949（0xe21d13 CALL 0xd17160；512B duffcopy 双副本）
				if err == nil {                    // 0xe21d60 TEST RAX（err 槽）
					if lst, ok := cfgContent.UniSensitiveAbility["input"]; ok && len(lst) > 0 { // 0xe21d71 mapaccess2 键 5B@0x10ef2b9
						textAbilityList = lst // 0xe21dde 命中覆写（缺省 [2]string 装配 0xe21da2）
					}
					if stgMap, ok := cfgContent.UniSensitiveImageAbilityStage["input_image"]; ok && stgMap != nil && len(stgMap) > 0 { // 0xe21dfe mapaccess2 键 11B@0x10f930f
						rst := make(map[string]sensitive_word_repo.UniSensitiveAbilityStage, len(stgMap)) // 0xe21e58 makemap 带提示 0x412e60
						for name, stage := range stgMap {                                                 // 0xe21eaa mapiterinit 0x4141c0（类型转换字段拷贝 {ptr,len,cap} 三字）
							rst[name] = sensitive_word_repo.UniSensitiveAbilityStage(stage)
						}
						imageAbilityStage = rst // 0xe23205 [RSP+0x2a8] 覆写
					}
					if cfgContent.SafeReplyMode != "" { // 0xe2320d（cfg+0x190 字段）
						safetyReplyMode = cfgContent.SafeReplyMode // 0xe2321a 写共享盒（ISSUE-P06-052 面，披露）
					}
					admKeyInfo, err2, _ := s.admManageApi.GetKeyInfo(c, intid.AisgApiKeyString(c)) // 3956（0xe23259 AisgApiKey 内联入参 0xe232c3 CALL fun[0]）
					if err2 == nil {                                                               // 0xe23333 TEST RAX
						safeReplyEnabled = admKeyInfo.Data.SafeReplyEnabled // 0xe23338（Data+0x40 byte）
						if admKeyInfo.Data.SafeReplyMode != "" {            // 0xe2334a（Data+0x30 串）
							safetyReplyMode = admKeyInfo.Data.SafeReplyMode // 0xe23357 写共享盒（披露）
						}
					}
					dependency, err3, _ := s.admManageApi.GetModelRoute(c) // 3963（0xe233ad CALL fun[2] itab+0x28——R5R P3-2 勘误：itab+0x28=fun[2] 槽）
					if err3 == nil {                                       // 0xe233af TEST RBX
						if dependency["zhinao"][env.Active()] == "" { // 0xe233e4 键 6B@0x10f2950 + 0xe23420 env.active fun[2]
							isSafetyReplyModelAdrNull = true // 0xe2342c-0xe23434 写共享盒（披露）
						}
					}
				}
			}
			isHistory := false                       // 3971（asm [RSP+0x206] 双分支 SETL/SETG 0xe22005-0xe22031）
			var result sensitive_word_repo.UniResult // 3985
			var err error                            // 3986
			var errCode int                          // 3987
			if i < textNum {                         // 0xe22073 JGE 分度（[RSP+0x208] textNum）
				isHistory = i < splitIdx                                                                                // 0xe2200d SETL（[RSP+0x228]）
				result, err, errCode = s.sensitiveWord.UniSensitive(c, questionAllArr[i], textAbilityList, "tpg_api_1") // 3989（0xe22124 CALL fun[3] itab+0x30；通道 9B@0x10f702b 栈传）
			} else {
				isHistory = splitIdxImg > i-textNum                                                                               // 0xe2202a SETG（[RSP+0x220]）
				result, err, errCode = s.sensitiveWord.UniSensitiveImage(c, imgUrlArr[i-textNum], imageAbilityStage, "tpg_api_1") // 3991（0xe22236 CALL fun[4] itab+0x38）
			}
			if err != nil { // 0xe222cb TEST RAX
				sensitiveRst[i] = SensitiveRst{Err: err, ErrCode: errCode} // 3994（0xe22358 duffzero 尾域 + 0xe22373 写 Err/ErrCode）
				return
			}
			// HitStrategy 矩阵（Level=result.Result.Suggest 立即数比对；模板 0xb0 duffcopy+补写）。
			switch result.Result.Suggest { // 0xe223bb（[0x970/0x978]=UniResult+0x68）
			case "REJECT": // 0xe223d5（len6+0x454a4552/0x5443）
				sensitiveRst[i] = SensitiveRst{ // 模板 0x1b0b820（0xe22485 duffcopy；Reply 槽 {0,0} 直读——调用结果后填）
					IsHistory:          isHistory,                                           // 0xe224bb
					Action:             "reject",                                            // 模板 +0x08（0x10f2968 6B）
					Reply:              sensitive_word_repo.GetRandomSensitiveAnswerReply(), // 0xe223f8 CALL 0xd47640（B20 交付面）→ 0xe224ca 补写
					SensitiveInput:     result.Input,                                        // 0xe224eb（UniResult+0x38）
					SensitiveLabel:     strings.Join(result.Result.Labels, "|"),             // 0xe2243a Join→0xe2250b（sep "|" @0x1aede20）
					SensitiveWord:      strings.Join(result.Result.HitWords, "|"),           // 0xe22480 Join→0xe2252b
					SensitiveSuggest:   result.Result.Suggest,                               // 0xe2253b（+0x68）
					SensitiveRiskLevel: result.Result.TopLevel,                              // 0xe2255b（+0x78）
					SensitiveEvidences: result.Result.Evidences,                             // 0xe2256b（+0xc0）
				}
			case "REVIEW": // 0xe2263b（len6+0x49564552/0x5745）
				if intid.PromptTokensInt(c) > 30999 { // 0xe22665 CALL 0xd1a520 + 0xe2266a CMP 0x7918 JGE
					c.Set("is_safety_model_prompt_oversized", true) // 0xe22871（键 32B@0x1114005；值 bool true 0x2212ac8）
					sensitiveRst[i] = SensitiveRst{                 // 模板 0x1b0b980（0xe2290c duffcopy；Action="none"）
						IsHistory:          isHistory,
						Action:             "none",
						Reply:              "",
						SensitiveInput:     result.Input,
						SensitiveLabel:     strings.Join(result.Result.Labels, "|"),
						SensitiveWord:      strings.Join(result.Result.HitWords, "|"),
						SensitiveSuggest:   result.Result.Suggest,
						SensitiveRiskLevel: result.Result.TopLevel,
						SensitiveEvidences: result.Result.Evidences,
					}
				} else {
					sensitiveRst[i] = SensitiveRst{ // 模板 0x1b0b8d0（0xe226de duffcopy；Action="safe_model"）
						IsHistory:          isHistory,
						Action:             "safe_model",
						Reply:              "",
						SensitiveInput:     result.Input,
						SensitiveLabel:     strings.Join(result.Result.Labels, "|"),
						SensitiveWord:      strings.Join(result.Result.HitWords, "|"),
						SensitiveSuggest:   result.Result.Suggest,
						SensitiveRiskLevel: result.Result.TopLevel,
						SensitiveEvidences: result.Result.Evidences,
					}
				}
			case "DATAMASK": // 0xe22a9b（len8+0x4b53414d41544144）
				sensitiveRst[i] = SensitiveRst{ // 模板 0x1b0ba30（0xe22b16 duffcopy）
					IsHistory:          isHistory,
					Action:             "data_mask",
					Reply:              "",
					SensitiveInput:     result.Input,                // 0xe22b50
					SensitiveInputMask: result.Result.InputDatamask, // 0xe22b70（+0xb0）
					SensitiveLabel:     strings.Join(result.Result.Labels, "|"),
					SensitiveWord:      strings.Join(result.Result.HitWords, "|"),
					SensitiveSuggest:   result.Result.Suggest,
					SensitiveRiskLevel: result.Result.TopLevel,
					SensitiveEvidences: result.Result.Evidences,
				}
			case "OBSERVE": // 0xe22cbf（len7+0x4553424f/0x5652/'E'）
				sensitiveRst[i] = SensitiveRst{ // 模板 0x1b0bae0（0xe22d4e duffcopy）
					IsHistory:          isHistory,
					Action:             "observe",
					Reply:              "",
					SensitiveInput:     result.Input,
					SensitiveLabel:     strings.Join(result.Result.Labels, "|"),
					SensitiveWord:      strings.Join(result.Result.HitWords, "|"),
					SensitiveSuggest:   result.Result.Suggest,
					SensitiveRiskLevel: result.Result.TopLevel,
					SensitiveEvidences: result.Result.Evidences,
				}
			case "PASS": // 0xe22edb（len4+0x53534150）
				sensitiveRst[i] = SensitiveRst{ // 模板 0x1b0b980（0xe22f50 duffcopy；Action="none"）
					IsHistory:          isHistory,
					Action:             "none",
					Reply:              "",
					SensitiveInput:     result.Input,
					SensitiveLabel:     strings.Join(result.Result.Labels, "|"),
					SensitiveWord:      strings.Join(result.Result.HitWords, "|"),
					SensitiveSuggest:   result.Result.Suggest,
					SensitiveRiskLevel: result.Result.TopLevel,
					SensitiveEvidences: result.Result.Evidences,
				}
			default: // 0xe230d1（duffzero 尾域 + Err=nil/ErrCode——Action 恒 ""）
				sensitiveRst[i] = SensitiveRst{ErrCode: errCode} // 0xe23173（Err 恒 nil——0xe23198 双零写直证）
			}
		}(i)
	}
	wg.Wait()                            // 0xe203b0 CALL 0x4806a0
	errIdx := -1                         // 4107（[RSP+0x148] MOV -1 @0xe20408）
	rejectIdx := -1                      // 4108（R15）
	whiteAnswerIdx := -1                 // 4109（R12）
	safeModelIdx := -1                   // 4110（R10）
	dataMaskIdx := -1                    // 4111（R9）
	observeIdx := -1                     // 4112（R8）
	noneIdx := -1                        // 4113（asm RDI=-1 @0xe203cc/0xe20401；XOR ESI=0 为循环计数器轮转槽——终链无匹配回落 "none" 直证）
	rejectLabels := []string{}           // 4114（R13/R11=[0x1a0]/[0xf8] 拒答库标签；DWARF rejectLabels——报告面 hitQ 勘误）
	for idx, val := range sensitiveRst { // 4115（0xe20432 循环头；duffcopy 0xb0 @0xe2046a）
		if val.Err != nil { // 0xe20473（[copy+0x28]）
			errIdx = idx // 0xe20491 [RSP+0x148]=idx
			continue
		}
		switch val.Action { // 0xe2049e（len+立即数比对链）
		case "reject": // 0xe204b2（len6+0x656a6572/0x7463）——头注勘误：Split 对象是 SensitiveLabel（+0x60）
			rejectLabels = append(rejectLabels, strings.Split(val.SensitiveLabel, "|")...) // 0xe2052f genSplit + 0xe20580 growslice（sep "|" @0x1aede20）
			rejectIdx = idx                                                                // 0xe2064e（分支尾 R15=idx——R15 仅此处写，优先级链第二位直证）
		case "white_answer": // 0xe20656（len12+0x6e615f6574696877/0x72657773）
			whiteAnswerIdx = idx // 0xe2068a
		case "safe_model": // 0xe206a1（len10+0x646f6d5f65666173/0x6c65）
			safeModelIdx = idx // 0xe206d1
		case "data_mask": // 0xe206eb（len9+0x73616d5f61746164/0x6b）
			dataMaskIdx = idx // 0xe2071e
		case "observe": // 0xe20735（len7+0x6573626f/0x7672/'e'）
			observeIdx = idx // 0xe2075c
		case "none": // 0xe20762（len4+0x656e6f6e）
			noneIdx = idx // 0xe20770
		}
	}
	// 优先级链（头注勘误：asm 链序 reject 先于 white_answer）。
	finalIdx := errIdx  // 4133（0xe2078d 起 if 瀑布）
	if finalIdx == -1 { // 0xe20795
		finalIdx = rejectIdx // R15 @0xe207a2
	}
	if finalIdx == -1 {
		finalIdx = whiteAnswerIdx // R12 @0xe207ad
	}
	if finalIdx == -1 {
		finalIdx = safeModelIdx // R10 @0xe207b8
	}
	if finalIdx == -1 {
		finalIdx = dataMaskIdx // R9 @0xe207c3
	}
	if finalIdx == -1 {
		finalIdx = observeIdx // R8 @0xe207ce
	}
	if finalIdx == -1 {
		finalIdx = noneIdx // RDI 轮转值 @0xe207d9
	}
	if finalIdx == -1 { // 0xe207e6
		return "none", "", nil, 0 // 0xe20d3a（RAX=0x10ea65f 4B）
	}
	if !util.ContextIsNil(c) { // 0xe207f8 CALL 0xd174c0
		c.Set("sensitive_input", sensitiveRst[finalIdx].SensitiveInput)                 // 0xe20866 键 15B@0x10fce2e（Set fun[43] itab+0x170）
		c.Set("sensitive_input_mask", sensitiveRst[finalIdx].SensitiveInputMask)        // 0xe208b4 键 20B@0x11034f8
		c.Set("sensitive_label", sensitiveRst[finalIdx].SensitiveLabel)                 // 0xe20902 键 15B@0x10fce3d
		c.Set("sensitive_word", sensitiveRst[finalIdx].SensitiveWord)                   // 0xe20954 键 14B@0x10fbd7d
		c.Set("sensitive_suggest", sensitiveRst[finalIdx].SensitiveSuggest)             // 0xe209a8 键 17B@0x10ff577
		c.Set("content_security_risk_level", sensitiveRst[finalIdx].SensitiveRiskLevel) // 0xe209f4 键 27B@0x110c7bc（convT64 + int 装箱 0xf3a640）
	}
	switch sensitiveRst[finalIdx].Action { // 0xe20a44 单读四比较（头注勘误：sensitive_pos 全函数唯一写点在此门内）
	case "safe_model", "reject", "data_mask", "observe":
		if !util.ContextIsNil(c) { // 0xe20b0c 二次 ContextIsNil
			c.Set("sensitive_pos", "question") // 0xe20b2c（值静态串头 0x1af4030="question" 8B）
		}
	}
	if sensitiveRst[finalIdx].Action == "safe_model" { // 0xe20b80（len10+R13 立即数）
		if isSafetyReplyModelAdrNull || !safeReplyEnabled { // 0xe20ba6/0xe20bb4（共享盒读，ISSUE-P06-052 面）
			switch safetyReplyMode { // 0xe20bc6（[RSP+0x1f8] 共享盒读）
			case "reject": // 0xe20bdf（len6）
				sensitiveRst[finalIdx].Action = "reject"                                           // 0xe20bf9（0x10f2968）
				sensitiveRst[finalIdx].Reply = sensitive_word_repo.GetRandomSensitiveAnswerReply() // 0xe20c24 CALL 0xd47640
			case "normal_model": // 0xe20c8b（len12+0x6d5f6c616d726f6e/0x6c65646f）
				sensitiveRst[finalIdx].Action = "none" // 0xe20ca4（0x10ea65f 4B）
			case "observe": // 0xe20cd6（len7）
				sensitiveRst[finalIdx].Action = "observe" // 0xe20cf5（0x10f4246 7B）
			}
		}
		// 多模态 image_url 升级扫描（asm 0xe21700-0xe21945：外层 []interface{} 软断言、元素
		// map 硬断言 panicdottypeE @0xe2194a、"type"=="image_url" efaceeq 软判；首中即
		// 升级+随机答并跳 0xe21812 退出双循环）。
	imageScan:
		for _, msg := range messages { // 0xe21700（duffcopy 0x70 @0xe2172a）
			if arr, ok := msg.Content.([]interface{}); ok { // 0xe21740（tab==0xf29fe0；失配零值跳过）
				for _, it := range arr {
					m := it.(map[string]interface{}) // 硬断言（0xe218a0 失配 → panicdottypeE 0x40f940 @0xe2194a）
					if m["type"] == "image_url" {    // 0xe218cc 键 4B@0x10ea543 + 0xe218f7 efaceeq vs "image_url"（静态头 0x1af1920；非串值软跳）
						sensitiveRst[finalIdx].Action = "reject"                                           // 0xe2178c
						sensitiveRst[finalIdx].Reply = sensitive_word_repo.GetRandomSensitiveAnswerReply() // 0xe217b7 CALL 0xd47640
						break imageScan
					}
				}
			}
		}
	}
	if sensitiveRst[finalIdx].Action == "safe_model" && sensitiveRst[finalIdx].IsHistory { // 0xe20d65-0xe20d8f（IsHistory 元素 +0x00）
		admKeyInfo, err2, _ := s.admManageApi.GetKeyInfo(c, intid.AisgApiKeyString(c)) // 0xe20d95/0xe20e03 CALL fun[0]（AisgApiKey 内联入参）
		if err2 == nil && admKeyInfo.Data.HistorySafety {                              // 0xe20e73 TEST RAX + 0xe20e8d byte Data+0x41
			sensitiveRst[finalIdx].Action = "reject"          // 0xe20e97（0x10f2968）
			sensitiveRst[finalIdx].Reply = "历史上下文存在违规，请新开会话。" // 0xe20ed5（48B@0x1128185）
		}
	}
	if sensitiveRst[finalIdx].Action == "data_mask" { // 0xe20f27（len9）
		m := map[string]string{}           // 0xe20f45 makemap_small
		for _, val := range sensitiveRst { // 0xe21562（duffcopy 0xb0 @0xe2158a）
			if val.Action == "data_mask" { // 0xe21593
				m[val.SensitiveInput] = val.SensitiveInputMask // 0xe21607 mapassign（键 +0x40 值 +0x50）
			}
		}
		b, _ := json.Marshal(m)                  // 0xe216a0 CALL 0x521c60（err 弃——asm 无判定直证）
		sensitiveRst[finalIdx].Reply = string(b) // 0xe216ad slicebytetostring → +0x18/+0x20
	}
	if sensitiveRst[finalIdx].Action == "reject" { // 0xe20f80（len6）
		app := intid.AppString(c)                    // 0xe20fa6 CALL 0xd17a20
		loc := intid.LocationString(c)               // 0xe20fe0 CALL 0xd17c60
		seen := map[string]struct{}{}                // 0xe21033（栈上 hmap + fastrand——非逃逸）
		uniq := make([]string, 0, len(rejectLabels)) // 0xe21056 makeslice（len=0 cap=len(rejectLabels)）
		for _, q := range rejectLabels {             // 0xe210c7（元素步进 0x10）
			if _, ok := seen[q]; !ok { // 0xe21117 mapaccess2
				seen[q] = struct{}{}   // 0xe2116e mapassign（零尺寸值写）
				uniq = append(uniq, q) // 0xe211ab growslice
			}
		}
		resp, errRrl, _ := s.randomRejectLibrary.GetRandomRejectLibrary(c, freq_limit_info_entity.GetRandomRejectLibraryParam{ // 0xe21303 CALL fun[1] itab+0x20（param 96B 栈传；TenantId 零值不写——asm 0x20 槽无写直证）
			App:       app,
			Location:  loc,
			LabelList: uniq,                                      // 0xe2125e（[0x2d0/0x2d8/0x2e0]）
			Evidences: sensitiveRst[finalIdx].SensitiveEvidences, // 0xe21286（元素 +0x98 三字）
		})
		if errRrl == nil && resp.StatusCode == 0 && resp.Data != "" { // 0xe21366 TEST R9（err.tab）+ 0xe2136b CMP [0x210],0 + 0xe21380 TEST RDX（Data.len）
			sensitiveRst[finalIdx].Reply = resp.Data // 0xe2139d（[0x230]/[0x238]=Data.ptr/len）
		}
		if sensitiveRst[finalIdx].IsHistory { // 0xe213d9 MOVZX 元素 +0x00
			admKeyInfo, err2, _ := s.admManageApi.GetKeyInfo(c, intid.AisgApiKeyString(c)) // 0xe213f8/0xe21463（同 3956 形态）
			if err2 == nil && admKeyInfo.Data.HistorySafety {                              // 0xe214d3 + 0xe214ea byte [0x3d1]
				sensitiveRst[finalIdx].Reply = "历史上下文存在违规，请新开会话。" // 0xe21504（48B@0x1128185；Action 已是 reject 不改写——asm 无 Action 写直证）
			}
		}
	}
	rst := sensitiveRst[finalIdx]                      // 0xe2107b 区（元素五域装载）
	return rst.Action, rst.Reply, rst.Err, rst.ErrCode // 0xe2109e RET（RAX:RBX/RCX:RDI/RSI:R8/R9）
}

// Reconstruction of FUNC-0xe23680 (P06-B13) — evidence: analysis.md (E2/E5, 勘误见文件头注);
// R-state: R06。service_completions.go:4244。答案侧非流式检测（606 指令/2923B body/2944B 槽位；
// DB 直呼入边 processMainNotStream/doProcessQuestionNotStreamForEvaluate/
// doProcessQuestionNotStreamForEval ×1）。Unmarshal OpenaiNotStreamResponse（err 丢弃——头注
// 勘误）→ Content 平铺(util.String 内联三岔)/ReasoningContent 直拼 → 双 round 分片
// （round0=reasoning、round1=content；round0 的 []rune(msgContent) 为死转换——受控披露）
// go func1 错峰 (i/300)*20ms → wg.Wait → 掩写后回填 Choices[0] → Marshal（err 回退原 answer）
// → 行归并首中即返（err>hit>mask，IsHit/IsMask/ErrCode 透传——头注勘误）。
// DWARF 局部名：&messages:4245/questionAll:4247/&msgContent:4248/reasoningContentAll:4249/
// &reasoningContent:4250/msg:4251/sensitiveRstAll:4263/&j:4264/&questionAllRune:4265/&wg:
// 4269/num:4270/sensitiveRst:4274/i:4276/answerNew:4339/answerTmp,err:4340/row:4344。
func (s *service) processSensitiveAnswerNewForNotStream(c gin_core.Context, answer json.RawMessage) (bool, bool, json.RawMessage, error, int) {
	var messages openai_model_entity.OpenaiNotStreamResponse // 4245（newobject 0x107e860 @0xe236d5）
	json.Unmarshal(answer, &messages)                        // 0xe2370f CALL 0x51b400（err 丢弃——asm 无判定直证，受控披露）
	msgContent := ""                                         // 4248（newobject(string) [0xf0] @0xe23720；func1 经引用共享）
	reasoningContent := ""                                   // 4250（[0xe0] @0xe23740）
	for _, msg := range messages.Choices {                   // 4251（0xe237e0 循环头；元素步进 0x90）
		// util.String 内联（W2 交付面三岔：string 直通 / []any 串元素连接+map 值迭代 /
		// 其余 ""——hash 0x778cdb8/0xd99de76/0x38a195a4 @0xe23836-0xe24031 与 W2 三副本互证）。
		inputStr := util.String(msg.Message.Content)
		msgContent += inputStr                           // 0xe238c0 concatstring2
		reasoningContent += msg.Message.ReasoningContent // 0xe238f1 concatstring2（+0x20 直拼串）
	}
	sensitiveRstAll := make([][]SensitiveAnswerRst, 0, 2) // 4263（栈桶 48B @0xe23965-0xe23980）
	for j := 0; j < 2; j++ {                              // 4264（[0x100] 计数盒 @0xe23987）
		questionAllRune := []rune(msgContent) // 4265（0xe239e0 stringtoslicerune——round0 即弃死转换，受控披露）
		if j == 0 {
			questionAllRune = []rune(reasoningContent) // 0xe23a51（CMP [j],0 JNZ 直证 round0 覆写、round1 保留 msgContent）
		}
		wg := new(sync.WaitGroup)          // 4269（0xe23a81 newobject 0x1009b20）
		num := len(questionAllRune) / 300  // 4270（0xe23aa1 魔除 0x6d3a06d3a06d3a07）
		if len(questionAllRune)%300 != 0 { // 0xe23ac0 CMP len,floor*300
			num++ // 0xe23ac3 CMOVNZ +1（ceil 分块）
		}
		sensitiveRst := make([]SensitiveAnswerRst, num)  // 4274（makeslice 0x10423e0 @0xe23acc）
		wg.Add(num)                                      // 0xe23af3 CALL 0x480560
		for i := 0; i < len(questionAllRune); i += 300 { // 4276（0xe23dae ADD 0x12c）
			// func2（FUNC-0xe24200）= 编译器生成的 go-statement trampoline（与 0xe219c0 孪生
			// 69B/23 指令逐条对位仅地址差；funcval 0x10032e0={F;X0=func1 闭包值;X1=i}，newproc@
			// 0xe23da9 实启动 func2→转发 func1(i)）——源级由本 go 语句承载，登记映射注记照此句式。
			// 闭包捕获序（DWARF 0x1a4cda）：wg/questionAllRune/s/c/sensitiveRst/j/reasoningContent/
			// msgContent。ISSUE-P06-052 同族：func1 对共享串 *reasoningContent/*msgContent 的
			// strings.Replace 无同步写（0xe24545/0xe2460c）——按 asm 语义落码不加锁（披露）。
			go func(i int) { // 4277（func1 @0xe24260，290 指令）
				defer func() { // 4278（func1.1 @0xe24820 孪生；wg.Done 先于 recover）
					wg.Done()
					if err := recover(); err != nil {
						logger.S().Error("panic recover. err:", err, string(debug.Stack()))
					}
				}()
				time.Sleep(time.Duration(i/300) * 20 * time.Millisecond) // 0xe2429b 魔除 /300 + 0xe2436f CALL 0x470940（IMUL 0x1312d00）
				endIdx := i + 300                                        // 4285（0xe242c1 ADD 0x12c）
				if len(questionAllRune) < endIdx {                       // 0xe24389 CMOVL
					endIdx = len(questionAllRune)
				}
				// Common 调用与 Replace 的 old 串各独立求值一次（asm 0xe243e0/0xe24519/0xe245e0
				// 三处 slicerunetostring 直证——无 chunk 局部，报告面伪码 chunk 变量失实）。
				hit, mask, inputMask, err, errCode := s.processSensitiveAnswerCommon(c, string(questionAllRune[i:endIdx])) // 4289（0xe24400 CALL 0xe24940）
				if err != nil {                                                                                            // 0xe24405 TEST RSI
					sensitiveRst[i/300] = SensitiveAnswerRst{Err: err, ErrCode: errCode} // 0xe24435（+0x00/+0x01 零写 + Err/ErrCode）
					return
				}
				if inputMask != "" { // 0xe24482 TEST RDI
					if j == 0 { // 0xe244a8（[RSP+0x110]=&j round 分支标记）
						reasoningContent = strings.Replace(reasoningContent, string(questionAllRune[i:endIdx]), inputMask, -1) // 0xe24545（共享串原位替换——ISSUE-P06-052 面）
					} else {
						msgContent = strings.Replace(msgContent, string(questionAllRune[i:endIdx]), inputMask, -1) // 0xe2460c
					}
				}
				if hit { // 0xe24642 TEST AL
					sensitiveRst[i/300] = SensitiveAnswerRst{IsHit: true} // 0xe24668
					return
				}
				if mask { // 0xe246c0 TEST BL
					sensitiveRst[i/300] = SensitiveAnswerRst{IsMask: true} // 0xe246ea
					return
				}
				sensitiveRst[i/300] = SensitiveAnswerRst{} // 0xe24759（四域零写直证）
			}(i)
		}
		wg.Wait()                                               // 0xe23aff CALL 0x4806a0
		sensitiveRstAll = append(sensitiveRstAll, sensitiveRst) // 0xe23b40 growslice（行={ptr,num,num}——0xe23b4e 双写直证）
	}
	if len(messages.Choices) > 0 { // 0xe23b95
		messages.Choices[0].Message.Content = msgContent                // 0xe23bb5 convTstring 回填（Choices[0].Message.Content@+0x10）
		messages.Choices[0].Message.ReasoningContent = reasoningContent // 0xe23c35（+0x20 直拼串回填）
	}
	answerNew := answer                      // 4339（DWARF 直证；位置=answer 形参寄存器——Marshal err 回退别名，受控披露）
	answerTmp, err := json.Marshal(messages) // 4340（0xe23c55 Marshal；err 判 0xe23c62 TEST RDI）
	if err != nil {
		answerTmp = answerNew // 0xe23c6d CMOVNZ 三字回退原 answer
	}
	for _, row := range sensitiveRstAll { // 4344（0xe23c99 外层；元素步进 0x18）
		for i := 0; i < len(row); i++ { // 0xe23cd8 内层（元素步进 0x20）
			if row[i].Err != nil { // 0xe23cfa TEST [elem+0x8]（头注勘误：非 ErrCode 首判）
				return row[i].IsHit, row[i].IsMask, answerTmp, row[i].Err, row[i].ErrCode // 0xe23d5e（透传形态）
			}
			if row[i].IsHit { // 0xe23d00
				return true, row[i].IsMask, answerTmp, nil, row[i].ErrCode // 0xe23d34（IsMask/ErrCode 透传——头注勘误）
			}
			if row[i].IsMask { // 0xe23d05
				return false, true, answerTmp, nil, row[i].ErrCode // 0xe23d34 区（同装配块）
			}
		}
	}
	return false, false, answerTmp, nil, 0 // 0xe23cad/0xe23ccb（全空归并）
}

// Reconstruction of FUNC-0xe24940 (P06-B13) — evidence: analysis.md (E2/E5, 勘误见文件头注);
// R-state: R06。service_completions.go:4380。答案侧单段检测公共核（479 指令/2736B body/2752B
// 槽位；DB 直呼入边 processSensitiveAnswerNewForNotStream.func1/processSensitiveAnswerNewForStream
// ×1）。私有化配置能力表（缺省 ["SW-01"]，cfg.UniSensitiveAbility["output"] 命中且非空覆写；
// 死分支见受控披露）→ UniSensitive(c,word,abilityList,"tpg_api_2") → err 直返 → 命中
// Level(REJECT/REVIEW/DATAMASK/OBSERVE) 六键落盘 + 7×With + Info("sensitive reject")（ELF
// 空格拼写——头注勘误）→ REJECT/REVIEW 返 (true,false)、DATAMASK 返掩写串、其余 (false,false)。
// DWARF 局部名：abilityList:4381/cfgContent,err:4383/result,err,errCode:4388。
func (s *service) processSensitiveAnswerCommon(c gin_core.Context, word string) (bool, bool, string, error, int) {
	textAbilityList := []string{"SW-01"} // 4381（[1]string 0xf4d800 装配 @0xe24985）
	if intid.IsPrivateBool(c) {          // 0xe249c0 CALL 0xd1a0a0
		cfgContent, err := config.GetCnf() // 4383（0xe24a13 CALL 0xd17160）
		if err == nil {                    // 0xe24a59 TEST RAX
			sceneKey := "output"                                                         // asm 0xe24ab1-0xe24ab6 ECX="outp" 自比形态（键 6B@0x10f296e）
			if lst, ok := cfgContent.UniSensitiveAbility[sceneKey]; ok && len(lst) > 0 { // 0xe24a91 mapaccess2
				textAbilityList = lst // 0xe24aa5 命中覆写
			} else if sceneKey == "output" { // 0xe24ab6 自比恒等（源级承载死分支判定）
				textAbilityList = []string{"SW-01"} // 0xe24abe（缺省二次 [1]string 装配）
			} else {
				// 死分支（asm 0xe24ae9 恒不可达——ECX 自比恒等 JNZ 恒不跳，受控披露照录）。
				textAbilityList = []string{"SW-01", "LLM-01"} // 0xe24ae9（[2]string 0xf4d860 装配）
			}
		}
	}
	result, err, errCode := s.sensitiveWord.UniSensitive(c, word, textAbilityList, "tpg_api_2") // 4388（0xe24ba7 CALL fun[3] itab+0x30；通道 9B@0x10f703d 栈传）
	if err != nil {                                                                             // 0xe24c13 TEST RAX
		return false, false, "", err, errCode // 0xe2539a
	}
	switch result.Result.Suggest { // 0xe24c1c（[0x368/0x370]=UniResult+0x68）
	case "REJECT", "REVIEW", "DATAMASK", "OBSERVE": // 0xe24c32-0xe24ca7 四级比对
		if !util.ContextIsNil(c) { // 0xe24cc2 CALL 0xd174c0
			c.Set("sensitive_pos", "answer")                                   // 0xe24ce6 键 13B@0x10faef0（值静态头 0x1af4040="answer" 6B）
			c.Set("sensitive_word", strings.Join(result.Result.HitWords, "|")) // 0xe24d27 Join HitWords + 0xe24d40 Set 键 14B@0x10fbd7d
			c.Set("sensitive_input", word)                                     // 0xe24d87 键 15B@0x10fce2e（convTstring 形参直入）
			c.Set("sensitive_input_mask", result.Result.InputDatamask)         // 0xe24dcc 键 20B@0x11034f8（+0xb0）
			c.Set("sensitive_label", strings.Join(result.Result.Labels, "|"))  // 0xe24e11 Join Labels + 0xe24e2a Set 键 15B@0x10fce3d
			c.Set("sensitive_suggest", result.Result.Suggest)                  // 0xe24e74 键 17B@0x10ff577（+0x68）
		}
		// 打点链（asm 0xe24e95-0xe252e0：NewLogger + With×7 + Info，键序=静态头序）。
		log.NewLogger(c).
			With("messages", intid.ParamMessageString(c)).                          // 0xe24ec2 CALL 0xd17d20（With 键静态头 0x1af4050）
			With("reply_rst", intid.CompletionReplyRstString(c)).                   // 0xe24f48 CALL 0xd184e0（0x1af4060）
			With("sensitive_pos", getTraceFieldData(c, "sensitive_pos")).           // 0xe24fe0 CALL 0xe19080（0x1af4070）
			With("sensitive_word", getTraceFieldData(c, "sensitive_word")).         // 0xe25072（0x1af4080）
			With("sensitive_input", getTraceFieldData(c, "sensitive_input")).       // 0xe25109（0x1af4090）
			With("sensitive_strategy", getTraceFieldData(c, "sensitive_strategy")). // 0xe251a0（0x1af40a0）
			With("sensitive_label", getTraceFieldData(c, "sensitive_label")).       // 0xe25232（0x1af40b0）
			Info("sensitive reject")                                                // 0xe252e0 CALL 0xad4940（文案头 0x1af40c0={0x1101f48,16} 空格 16B——头注勘误）
		switch result.Result.Suggest { // 0xe252e5
		case "REJECT", "REVIEW": // 0xe252fb-0xe2531f
			return true, false, "", nil, 0 // 0xe25327
		case "DATAMASK": // 0xe25343（len8+0x4b53414d41544144）
			return false, true, result.Result.InputDatamask, nil, 0 // 0xe25358（RCX/RDI=+0xb0 掩写串）
		}
	}
	return false, false, "", nil, 0 // 0xe25381（PASS/none/未知 Level）
}

// Reconstruction of FUNC-0xe25400 (P06-B13) — evidence: analysis.md (E2); R-state: R06
// service_completions.go:4419。流式答案检测（25 指令/100B body/128B 槽位；DB 直呼入边
// doProcessQuestionForEvaluate/doProcessQuestionForEval/processMain ×1）：纯委托尾跳
// processSensitiveAnswerCommon（asm 0xe25420 单 CALL 0xe24940，参数寄存器直通）。
func (s *service) processSensitiveAnswerNewForStream(c gin_core.Context, word string) (bool, bool, string, error, int) {
	return s.processSensitiveAnswerCommon(c, word) // 0xe25420
}
