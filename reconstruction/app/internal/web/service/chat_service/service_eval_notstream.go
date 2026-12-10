// Reconstruction of app/internal/web/service/chat_service — service_eval_notstream.go
// 非流式评测编排核族（MOD-033 P07-B40 W8B 实施轮，2 函数源码重建：
// doProcessQuestionNotStreamForEvaluate / doProcessQuestionNotStreamForEval）。
//
// 语义依据（P06-B13 组 C 五件套，asm-first 逐段复核；段锚点见函数体内行注）：
//
//	analysis/function_reports/FUNC-0xe12300, FUNC-0xe13ac0/
//	{analysis.md,disassembly.asm,metadata.json,evidence.json,pseudocode_ghidra.c}
//	+ original/app ELF 直读复核（python LE 逐字节）：
//	  - Set 键串："status" 6B@0x10efff8/"http_code" 9B@0x10f69e9/"reply_rst" 9B@0x10f6947/
//	    "reply" 5B@0x10eeed1（analysis.md S10 写 "reply_rst" 为误传——0xe131cc/0xe131d3
//	    LEA 0x10eeed1+ECX=5 直证）；
//	  - 拒绝应答静态串：0x113a986 len 0x8d=141B（"作为一个人工智能语言模型，您这个问题
//	    我暂时无法回答，但您可以问一些其他问题，我会努力帮您解决。"）；串头箱 0x1af3fe0；
//	  - 汇总日志文案头箱："completions evaluate response:"（0x1af3e40→0x11114e7，30B）/
//	    "completions eval response:"（0x1af3e50→0x110b9b5，26B）；"success" 7B@0x10f3d22；
//	  - sendTypeMap 值串："user" 4B@0x10ea553/"system" 6B@0x10f2512（NotStreamForEvaluate
//	    键 "USER" 4B@0x10ea54f/"BOT" 3B@0x10e994c；NotStreamForEval 键 "user"/"model"
//	    5B@0x10eeec2——analysis.md NotStreamForEval S4「键值解码留 P07」随轮落定）；
//	  - 模型分发前缀串："gpt" 3B@0x10e9943/"360GPT" 6B@0x10f2506/"360gpt" 6B@0x10f250c；
//	  - 重定向模型名 "360gpt-turbo-32k-responsibility" 31B@0x1112a14（safe_model 路）；
//	  - http_code 500 静态 int 装箱 0x1af1148（W7 streamInitFail 同箱）。
//
// 报告面勘误/落定（本波独立证据裁定，不改 analysis/ 报告文件）：
//   - FUNC-0xe12300 analysis.md S4「BOT→"bot"」勘误：值串 6B@0x10f2512 ELF 直读 = "system"
//     （与 getModelParamForEvaluate 同款 sendTypeMap{"USER":"user","BOT":"system"}，见
//     service_param.go 0xe15285 注记）。
//   - FUNC-0xe12300 analysis.md S10「Set(status,"0")/Set(reply_rst)」勘误：第二 Set 键为
//     "reply"（5B@0x10eeed1 @0xe131cc），reply_rst 落于 S12 尾段（0xe132d7）。
//   - FUNC-0xe12300 analysis.md S7/S11 信封字段落定：两处命中应答均写入 Reply 字段
//     （+0x10；0xe128da/0xe134dd 存槽直证），Content 恒空——报告面「{静态串,"success"}」
//     字段指认随轮钉扎。
//   - R5U P1-1 分型勘误：ForEval 侧全部响应构造/Marshal 类型 = 0x1042020
//     OpenaiForEvalResponse（72B，无 Reply 字段：Content@0/Choices@0x10/Status@0x28/
//     Reason@0x38）——reject 命中 0xe140dd、终帧 0xe149ed、审核命中 0xe14b4c 三 LEA 直证；
//     ForEvaluate 侧 0x1056140（88B 含 Reply）无误。两变体信封分型不同源。
//   - R5U 联动落定（P1-1b 逐槽追踪）：审核命中帧 Content = 静态 141B（0xe14a51 写入
//     [0x218]/[0x220] = 结构基 0x218+0 = Content 槽，0xe14b4c Marshal 直证）——非
//     getErrorEventDataFromErrCode 返回（0xe14681 结果为报告块③信封寄存器返回值，
//     0xe146a7 起 [0x98]/[0x118] 为 inputStr 内容槽，与命中块无交集）；终帧 Content =
//     inputStr（0xe149ed 区 Content 槽 [0x1d0]/[0x1d8] ← [0x118]/[0x98] 0xe1499e-0xe149b6
//     直证）。reject 帧 Content = 静态 141B（0xe14093 基 0x260+0 存槽）。
//   - FUNC-0xe13ac0 analysis.md「报告块 ×4」随轮钉扎：getModelParamForEval 错误
//     （0xe13cad 区）/ soModel GetResultNotStream 错误（0xe14370 区）/ processSensitiveQuestion
//     New 错误（0xe14520 区）/ processSensitiveAnswerNewForNotStream 错误（0xe14c41 区）；
//     ForEvaluate 变体多一块 = openaiModel 分支错误块（0xe12ad2 区，0x1b06ae8 fun[4] itab
//     间接 0xe12c47）。NotStreamForEval 无 gpt 分支（asm 0xe1416b-0xe141cd 仅 360 门直证）。
//
// 受控披露（不可考细节，如实标注）：
//   - processSensitiveAnswerNewForNotStream 返回的 isHit2/bool2/replySensitive 三值在命中
//     支路全部弃用（asm 0xe13285-0xe13290 仅消费 AL/err/code，RawMessage 槽零引用）——
//     命中应答 Reply 取静态 141B 串而非敏感流 reply。
//   - success 打点段 getCompletionTokens 的返回值弃用（asm 0xe13224 RAX 零消费）。
//   - *params.ContentFilter 直接解引（asm 0xe12389 MOVZX byte [RDX] 无 nil 守卫）——
//     ContentFilter 为 nil 指针时 panic，装配忠实面照录。
package chat_service

import (
	"encoding/json"
	"strconv"
	"strings"

	"app/internal/pkg/log"
	"app/internal/pkg/util"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// 汇总日志文案（0x1af3e40→0x11114e7 30B / 0x1af3e50→0x110b9b5 26B，ELF 直读）。
const (
	logPrefixEvaluate = "completions evaluate response:"
	logPrefixEval     = "completions eval response:"
)

// rejectReplyStatic — 拒绝/答案审核命中应答静态串（0x113a986 len 141；0x1af3fe0 头箱）。
const rejectReplyStatic = "作为一个人工智能语言模型，您这个问题我暂时无法回答，但您可以问一些其他问题，我会努力帮您解决。"

// mergeEvalDeltaContent — Delta.Content 三岔展平（string 直取 / []interface{} 连接，元素
// string 直连或 map[string]interface{} 值迭代连接 / 其余 ""）。asm 于每个消费点全量内联
// 展开（hash 0x778cdb8/0xd99de76/0x38a195a4 + itab 0xf3a4c0/0xf8c800 直证），源级按
// flattenLastMessageContent 先例独立落函数（受控披露见文件头注）。
func mergeEvalDeltaContent(content interface{}) string {
	switch val := content.(type) { // hash 0x778cdb8 string / 0xd99de76 []any 直证
	case string:
		return val
	case []interface{}:
		inputStr := ""
		for _, val2 := range val {
			switch v2 := val2.(type) {
			case string:
				inputStr += v2 // concatstring2 0x459480
			case map[string]interface{}:
				for _, mv := range v2 { // mapiterinit 0x4141c0 + mapiternext 0x414460（键弃值连）
					if ms, ok := mv.(string); ok {
						inputStr += ms
					}
				}
			}
		}
		return inputStr
	}
	return ""
}

// reportErrEnvelope — 五报告块统一封套（asm 5 个逐指令同构 out-of-line 块：
// 0xe124fd-0xe12674 / 0xe12ad2-0xe12c46 / 0xe12dd7-0xe12f86 / 0xe12f87-0xe13134 /
// 0xe136ad-0xe1385d——源级折叠为单助手，行为逐坐标等价；ErrBlock 形态披露见各调用点）。
// 守门 ContextIsNil(原始 c) → status=FormatInt(errCode)/http_code=500/reply_rst=
// string(getErrorEventDataFromErrCode(errCode)) + NewLogger+Info(traceLog)；信封 =
// (getErrorEventDataFromErrCode(errCode), err, errCode)（第二次独立调用直证）。
func (s *service) reportErrEnvelope(c gin_core.Context, err error, errCode int) (json.RawMessage, error, int) {
	if !util.ContextIsNil(c) { // 0xe124f0 等五处（0xd174c0）
		c.Set("status", strconv.FormatInt(int64(errCode), 10))            // FormatInt 0x48d160（键 6B@0x10efff8）
		c.Set("http_code", 500)                                           // int eface{0xf3a640, 0x1af1148}
		c.Set("reply_rst", string(getErrorEventDataFromErrCode(errCode))) // 0xe18fe0 + slicebytetostring 0x459800（键 9B@0x10f6947）
		log.NewLogger(c).Info(s.getCompletionTraceLogData(c))             // 0xd1b960 + 0xe19380 + Info 0xad4940
	}
	return getErrorEventDataFromErrCode(errCode), err, errCode // 0xe1264f/0xe12c19/0xe12f59/0xe13107/0xe13830 第二次调用
}

// Reconstruction of FUNC-0xe12300 (P06-B13 组 C) — evidence: analysis.md (E2/E3, 勘误见
// 文件头注); R-state: R06。service_completions.go:2570。非流式评测编排核（1044 指令/6058B
// body；DB 直呼 116 条==冻结集合精确相等；DWARF 原型 (s,c,params)→(RawMessage,error,int)）。
// 骨架 S1-S12 段锚点见行注；错误报告块 ×5 经 reportErrEnvelope 折叠（头注）。
func (s *service) doProcessQuestionNotStreamForEvaluate(c gin_core.Context, params CompletionsEvaluateParam) (json.RawMessage, error, int) {
	// —— S1/S2 参数栈副本 + 模型参获取（0xe1234a duffcopy 0x47468a 208B + 0xe12353 CALL 0xe15000）——
	modelParams, err, errCode := s.getModelParamForEvaluate(c, params) // 0xe12353（TEST RDI err 门 0xe12360）
	if err != nil {                                                    // 0xe12360 JNZ 0xe124c8 → 报告块①
		return s.reportErrEnvelope(c, err, errCode)
	}
	// —— S3 内容审核门（0xe123a0 CALL 0xdf5440；*params.ContentFilter 解引 0xe12389）——
	if contentAuditEnabledForContext(c, *params.ContentFilter) {
		// —— S4 发送方映射表（0xe123ad-0xe1249d mapassign_faststr 0x417e60 ×2）——
		sendTypeMap := map[string]string{"USER": "user", "BOT": "system"} // 键 0x10ea54f/0x10e994c 值 0x10ea553/0x10f2512（勘误见头注）
		// —— S5 消息改写循环（0xe124ad-0xe1284b：mapaccess1_faststr 0x4176c0 + convTstring
		// 0x40fd20 Text 装箱 + growslice 0x4556e0 + 112B duffcopy 0x4746de）——
		messsages := make([]openai_model_entity.Message, 0, len(params.Messages)) // 初始 ptr/len 零 + cap=len(Messages)（0xe124a5 R9=[0x580] 直证）
		for _, msg := range params.Messages {                                     // 循环头 0xe126c0
			messsages = append(messsages, openai_model_entity.Message{Role: sendTypeMap[msg.SenderType], Content: msg.Text}) // 缺键静默置空 0xe12745
		}
		// —— S6 敏感问题核（0xe1286b CALL 0xe1ffe0；(isHit,s2,err,code)——s2 弃用）——
		isHit, _, errQ, errCodeQ := s.processSensitiveQuestionNew(c, messsages)
		if errQ != nil { // 0xe12870 TEST RSI → 报告块③（0xe12f87 区）
			return s.reportErrEnvelope(c, errQ, errCodeQ)
		}
		// —— S7 命中分发：reject（0xe12880 len6+0x656a6572/0x7463）/ safe_model
		// （0xe12955 len10+0x646f6d5f65666173/0x6c65）——
		if isHit == "reject" {
			// 命中应答：Reply=静态 141B（0xe128d3/0xe128da 存槽 +0x10）、Status/Reason="success"
			// （0x10f3d22 7B）；Marshal（0xe12940 CALL 0x521c60）→ (json,nil,0) 信封直返，
			// 无 Set/日志（asm 0xe128a6-0xe12954 无 0xd174c0/Set 直证）。
			replyJson, _ := json.Marshal(openai_model_entity.OpenaiForEvaluateResponse{
				Reply:  rejectReplyStatic,
				Status: "success",
				Reason: "success",
			})
			return replyJson, nil, 0
		}
		if isHit == "safe_model" {
			redirect, _, _ := s.getModelRedirect(c, "360gpt-turbo-32k-responsibility") // 0xe12996（31B@0x1112a14；err/code 弃用）
			params.Model = redirect                                                    // 0xe1299b-0xe129a3 写回栈参 [0x568]/[0x570]
		}
	}
	// —— S8 模型分发（0xe129ab-0xe12c9f）：gpt → openaiModel.GetResultNotStream（0x1b06ae8
	// fun[4] 间接 0xe12c47）；360GPT 前缀（0xe129db len6+memequal 0x407780）或含 "360gpt"
	// （0xe12a1b Index 0x515200 SETGE）→ soModel.GetResultNotStream（0x1b00a50 fun[2] 间接
	// 0xe12a91）；否则 content=nil 不发模型请求（0xe12a36-0xe12a40 三零写）——
	var content json.RawMessage
	if strings.HasPrefix(params.Model, "gpt") { // len3 门 0xe129ab + memequal 0xe129ce（"gpt" 0x10e9943）
		var errM error
		var codeM int
		content, errM, codeM = s.openaiModel.GetResultNotStream(c, params.Model, modelParams) // R8/R9/R10=modelParam {0x1a8/0x108/0x110}
		if errM != nil {                                                                      // 0xe142?? TEST RDI → 报告块②（0xe12ad2 区）
			return s.reportErrEnvelope(c, errM, codeM)
		}
	} else if strings.HasPrefix(params.Model, "360GPT") || strings.Index(params.Model, "360gpt") >= 0 { // 0xe129db-0xe12a32
		var errM error
		var codeM int
		content, errM, codeM = s.soModel.GetResultNotStream(c, params.Model, modelParams) // 0xe12a45 itab fun[2]
		if errM != nil {                                                                  // 0xe12c96 TEST RDI → 报告块④（0xe12dd7 区）
			return s.reportErrEnvelope(c, errM, codeM)
		}
	}
	// —— S9 响应解析（0xe12cb7-0xe13134）：newobject(0x107e860) + Unmarshal 0x51b400（err 丢弃
	// 0xe12cef）；Choices[0].Message.Content 判型（0xe12d03-0xe12d4b：len==0→跳过；string 型
	// efaceeq 0x4088c0 对 "" 0x1af1490 → 空串跳过）；非空 → string 直取 / []interface{}
	// 连接（0xe13870 区，同 mergeEvalDeltaContent）——
	response := new(openai_model_entity.OpenaiNotStreamResponse)
	_ = json.Unmarshal(content, response) // 0xe12cef（err 弃用直证）
	inputStr := ""
	if len(response.Choices) != 0 && response.Choices[0].Message.Content != "" { // 0xe12cfc-0xe12d4b（efaceeq 0x1af1490）
		inputStr = mergeEvalDeltaContent(response.Choices[0].Message.Content) // 0xe12d66-0xe13020 三岔
	}
	// —— S10 成功打点（0xe13135-0xe13229：ContextIsNil 门 0xe13155 → status="0"/reply=inputStr/
	// getCompletionTokens(c, params.Model, inputStr) 0xe13224）——
	if !util.ContextIsNil(c) { // 0xe13155
		c.Set("status", strconv.Itoa(0))                     // FormatInt(0,10) 0xe1316f（键 6B）
		c.Set("reply", inputStr)                             // 0xe131b8 convTstring + Set（键 5B@0x10eeed1，勘误见头注）
		_ = s.getCompletionTokens(c, params.Model, inputStr) // 0xe13224（RDI/RSI=params.Model 0x568/0x570；返回值弃用）
	}
	// —— S11 答案审核（0xe13229-0xe1385d：审核门 0xe13244 → processSensitiveAnswerNewFor
	// NotStream 0xe13280（0xe23680；RawMessage 入参=模型返回 bytes 0xf8/0x100/0x1a0）——
	if contentAuditEnabledForContext(c, *params.ContentFilter) { // 0xe13244
		isHit2, _, _, errA, errCodeA := s.processSensitiveAnswerNewForNotStream(c, content) // 命中面三值弃用（头注披露）
		if errA != nil {                                                                    // 0xe13285 TEST R8 → 报告块⑤（0xe136ad 区）
			return s.reportErrEnvelope(c, errA, errCodeA)
		}
		if isHit2 { // 0xe13290 TEST AL → 命中信封（0xe134b5 区）
			// 命中应答：Reply=静态 141B（0xe134dd）、Status/Reason="success"（0xe134f8 区）；
			// Set("reply_rst", 静态串)/Info(trace) 无 ContextIsNil 门（0xe13551/0xe1356b 直呼，
			// 头注披露）；Info("completions evaluate response:", 静态串)（0xe13624 区，箱 0x1af3fe0）。
			replyJson, _ := json.Marshal(openai_model_entity.OpenaiForEvaluateResponse{
				Reply:  rejectReplyStatic,
				Status: "success",
				Reason: "success",
			})
			c.Set("reply_rst", rejectReplyStatic)                                      // 0xe13551（无守门照录）
			log.NewLogger(c).Info(s.getCompletionTraceLogData(c))                      // 0xe1356b-0xe135d4
			log.NewLogger(c).Info("completions evaluate response:", rejectReplyStatic) // 0xe13624-0xe13680（0x1af3e40+0x1af3fe0 双箱）
			return replyJson, nil, 0                                                   // 0xe135fc-0xe136ac（Marshal 0xe135e8 存槽回读）
		}
	}
	// —— S12 终帧（0xe13296-0xe134b4）：守门 Set(reply_rst, inputStr) + Info(trace)；无守门
	// Info("completions evaluate response:", inputStr)；{Reply: inputStr, Status/Reason:
	// "success"} Marshal → (json,nil,0) ——
	if !util.ContextIsNil(c) { // 0xe132a6
		c.Set("reply_rst", inputStr)                          // 0xe132d7（键 9B@0x10f6947）
		log.NewLogger(c).Info(s.getCompletionTraceLogData(c)) // 0xe13307-0xe1336e
	}
	log.NewLogger(c).Info("completions evaluate response:", inputStr)           // 0xe13383-0xe13404（无守门直证）
	replyJson, _ := json.Marshal(openai_model_entity.OpenaiForEvaluateResponse{ // 0xe13482-0xe134a0
		Reply:  inputStr,
		Status: "success",
		Reason: "success",
	})
	return replyJson, nil, 0 // 0xe134a5-0xe134b4（err/code 全零）
}

// Reconstruction of FUNC-0xe13ac0 (P06-B13 组 C) — evidence: analysis.md (E2/E3, 勘误见
// 文件头注); R-state: R06。service_completions.go:2689。非流式评测编排核·Eval 变体（937
// 指令/5433B body；DB 直呼 100 条==冻结集合精确相等）。与 NotStreamForEvaluate 12 段一一
// 对应，差集：getModelParamForEval（0xe13b28）/ sendTypeMap{"user":"user","model":"system"}
// （键 0x10ea553/0x10eeec2 值 0x10ea553/0x10f2512——头注勘误落定）/ 无 gpt 分支（soModel
// 唯一分发 0xe14216）/ 汇总日志 "completions eval response:"（0x1af3e50）/ 报告块 ×4。
func (s *service) doProcessQuestionNotStreamForEval(c gin_core.Context, params CompletionsEvalParam) (json.RawMessage, error, int) {
	// —— S2 模型参获取（0xe13b28 CALL 0xe156c0；TEST RDI 0xe13b2d）——
	modelParams, err, errCode := s.getModelParamForEval(c, params)
	if err != nil { // → 报告块①（0xe13c85 区）
		return s.reportErrEnvelope(c, err, errCode)
	}
	// —— S3 内容审核门（0xe13b6d 区 *params.ContentFilter 解引）——
	if contentAuditEnabledForContext(c, *params.ContentFilter) {
		// —— S4 发送方映射表（0xe13bde-0xe13c5a：键 "user" 4B→"user" 4B 同串；"model" 5B→
		// "system" 6B——analysis.md 未决随轮落定，头注）——
		sendTypeMap := map[string]string{"user": "user", "model": "system"}
		// —— S5 消息改写循环（0xe13c5d-0xe14020：112B 全元素 duffcopy 0x4746de 入栈临时 +
		// Role mapaccess1_faststr 0x4176c0 覆写 + 112B typedmemmove 0x418b20 回装——
		// 仅 Role 重映射，其余字段全量透传）——
		messsages := make([]openai_model_entity.Message, 0, len(params.Dialogue))
		for _, msg := range params.Dialogue {
			m := msg
			m.Role = sendTypeMap[msg.Role] // 缺键静默置空（0xe13f20）
			messsages = append(messsages, m)
		}
		// —— S6 敏感问题核（0xe14028 CALL 0xe1ffe0）——
		isHit, _, errQ, errCodeQ := s.processSensitiveQuestionNew(c, messsages)
		if errQ != nil { // 0xe1402d TEST RSI → 报告块③（0xe14520 区）
			return s.reportErrEnvelope(c, errQ, errCodeQ)
		}
		// —— S7 命中分发（0xe1404a reject / 0xe1411b safe_model → 0xe14156 redirect）——
		if isHit == "reject" { // 0xe1404a len6+0x656a6572/0x7463；应答 0xe14093-0xe140c9（Content@0=静态 141B，R5U 复检整改：141B 落 Content 槽 [0x260] 基 0xe14093 直证）
			replyJson, _ := json.Marshal(openai_model_entity.OpenaiForEvalResponse{
				Content: rejectReplyStatic,
				Status:  "success",
				Reason:  "success",
			})
			return replyJson, nil, 0
		}
		if isHit == "safe_model" { // 0xe1411b len10+0x646f6d5f65666173/0x6c65
			redirect, _, _ := s.getModelRedirect(c, "360gpt-turbo-32k-responsibility") // 0xe14156
			params.Model = redirect                                                    // 0xe1415b-0xe14163 写回 [0x508]/[0x510]
		}
	}
	// —— S8 模型分发（0xe1416b-0xe14228）：仅 360 门（len6+memequal "360GPT" 0x10f2506 /
	// Index "360gpt" 0x10f250c）→ soModel.GetResultNotStream（0x1b00a50 fun[2] 间接 0xe14216）；
	// 否则 content=nil（0xe141c5-0xe141cb 三零写）；无 gpt/openaiModel 分支（头注勘误落定）——
	var content json.RawMessage
	if strings.HasPrefix(params.Model, "360GPT") || strings.Index(params.Model, "360gpt") >= 0 { // 0xe1416b-0xe141c1
		var errM error
		var codeM int
		content, errM, codeM = s.soModel.GetResultNotStream(c, params.Model, modelParams) // R8/R9/R10=modelParam {0x108/0x78/0x80}
		if errM != nil {                                                                  // 0xe14220 TEST RDI → 报告块②（0xe14370 区）
			return s.reportErrEnvelope(c, errM, codeM)
		}
	}
	// —— S9 响应解析（0xe1423b 区：newobject(0x107e860)+Unmarshal；Content 三岔同上核）——
	response := new(openai_model_entity.OpenaiNotStreamResponse)
	_ = json.Unmarshal(content, response)
	inputStr := ""
	if len(response.Choices) != 0 && response.Choices[0].Message.Content != "" {
		inputStr = mergeEvalDeltaContent(response.Choices[0].Message.Content)
	}
	// —— S10 成功打点（0xe146c7 区守门：status="0"/reply=inputStr/getCompletionTokens 0xe14795）——
	if !util.ContextIsNil(c) {
		c.Set("status", strconv.Itoa(0))
		c.Set("reply", inputStr)                             // 0xe1473d（键 5B@0x10eeed1）
		_ = s.getCompletionTokens(c, params.Model, inputStr) // 0xe14795（勘误：两核均有 token 打点，analysis.md 已自勘）
	}
	// —— S11 答案审核（0xe147e8 CALL 0xe23680）——
	if contentAuditEnabledForContext(c, *params.ContentFilter) {
		isHit2, _, _, errA, errCodeA := s.processSensitiveAnswerNewForNotStream(c, content)
		if errA != nil { // 0xe147ed TEST R8 → 报告块④（0xe14c41 区）
			return s.reportErrEnvelope(c, errA, errCodeA)
		}
		if isHit2 { // 0xe147f5 TEST AL → 命中信封（0xe14919/0xe14a51 区；日志箱 0x1af3e50/0x1af3fe0；R5U 复检整改：141B 落 Content 槽 [0x218] 基 0xe14a51 直证）
			replyJson, _ := json.Marshal(openai_model_entity.OpenaiForEvalResponse{
				Content: rejectReplyStatic,
				Status:  "success",
				Reason:  "success",
			})
			c.Set("reply_rst", rejectReplyStatic)                                      // 0xe14ac5 区（无守门照录）
			log.NewLogger(c).Info(s.getCompletionTraceLogData(c))                      // 0xe14a7b 区
			log.NewLogger(c).Info("completions evaluate response:", rejectReplyStatic) // 0xe14bbc-0xe14bd3（文案 "completions eval response:" 0x1af3e50）
			return replyJson, nil, 0
		}
	}
	// —— S12 终帧（0xe147fe-0xe14a23；文案箱 0x1af3e50）——
	if !util.ContextIsNil(c) {
		c.Set("reply_rst", inputStr)                          // 0xe1481b-0xe1485d（值 convTstring [0x118]/[0x98]）
		log.NewLogger(c).Info(s.getCompletionTraceLogData(c)) // 0xe1486f-0xe148d6
	}
	log.NewLogger(c).Info(logPrefixEval, inputStr) // 0xe148db-0xe1496c（无守门直证）
	// 分型勘误（R5U P1-1）：0xe149ed LEA 0x1042020 = OpenaiForEvalResponse；Content@0 =
	// inputStr（0xe1499e-0xe149b6 [0x1d0]/[0x1d8] ← [0x118]/[0x98] 直证）。
	replyJson, _ := json.Marshal(openai_model_entity.OpenaiForEvalResponse{
		Content: inputStr,
		Status:  "success",
		Reason:  "success",
	})
	return replyJson, nil, 0 // 0xe14a00-0xe14a23
}
