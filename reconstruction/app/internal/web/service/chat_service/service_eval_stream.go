// Reconstruction of app/internal/web/service/chat_service — service_eval_stream.go
// 流式评测编排核族（MOD-033 P07-B40 W8B 实施轮，6 函数源码重建：两巨核 + 两模型发起闭包 +
// 两 panic-recover defer 模板）。
//
// 语义依据（P06-B13 组 C 五件套，asm-first 逐段复核；段锚点见函数体内行注）：
//
//	analysis/function_reports/FUNC-0xdf9040, FUNC-0xdfbbe0, FUNC-0xe2a800,
//	FUNC-0xdfc300, FUNC-0xdfee60, FUNC-0xe2a6e0/
//	{analysis.md,disassembly.asm,metadata.json,evidence.json,pseudocode_ghidra.c}
//	+ original/app ELF 直读复核（python LE 逐字节）：
//	  - 通道类型：chan *sse.Event 0xf3f040（buf 0x1000=4096）/ chan struct{} 0xf3d400（buf 0）；
//	  - sse.Event 字段偏移：Data@+0x30/Event@+0x48（0xdf934c 区 [RDX+0x50]==7 + "message"
//	    0x7373656d/0x6761/'e' 与 [RDX+0x50]==3 + "end" 0x6e65/'d' 直证）；
//	  - FinishReason 常量："content_filter" 14B（0xdf9d?? len 0xe 直证）/"stop" 4B@0x10ea9ef
//	    （末帧覆写 0xdfac9c LEA+R8D=4 直证）；
//	  - Usage 装配：newobject(0x10563e0) @0xdfabed；+0x0=CompletionTokensInt 0xd1a8e0、
//	    +0x8=PromptTokensInt 0xd1a520、+0x10=Prompt#2+Completion#2（ADD 0xdfac20）、
//	    +0x18=PromptCacheHitTokensInt 0xd1a5e0、+0x20=Prompt#3-CacheHit#2（SUB 0xdfac43）；
//	    intid 七连调 0xdfab20-0xdfabe0 直证（Prompt×3/Completion×2/CacheHit×2）；
//	  - 汇总日志文案："completions evaluate response:"（0x1af3e40，本文件复用
//	    service_eval_notstream.go logPrefixEvaluate）/"completions eval response:"（0x1af3e50）；
//	  - 缓冲回放阈值：CMP RBX,0x5 JG（0xdf966a/0xdfc90a）；回放队首 deque 再切片直证
//	    （0xdf9685 [0x208]=队首指针 + 发布后 len-1/ptr+8 0xdf9958 区）；
//	  - audit 分频门：TEST R8,0x3（0xdf9560 count&3）+ 事件名分支（0xdf9533-0xdf9555）。
//
// 报告面勘误/落定（本波独立证据裁定，不改 analysis/ 报告文件）：
//   - FUNC-0xdf9040 analysis.md S1「5 通道」与 select 对应表随轮落定：func1 捕获
//     X3=makechan#3（sig）/X4=makechan#1（chan）；selectgo scase0=makechan#4/scase1=
//     makechan#3；case0 命中才改用 makechan#2——该 case 无任何生产者/关闭者（0xdf9156
//     makechan 结果无引用者），实际恒经 scase1（func1 流结束信号）推进。
//   - FUNC-0xdfc300 ForEval 变体 makechan×5 中首例（0xdfc359）结果寄存器即被 0xdfc35e
//     LEA 覆写、全文零引用——死 makechan 照录（ISSUE-P06-051 先例；Go 编译器禁未使用
//     局部变量，源级以 `_ =` 承载，形态披露见头注）。
//   - Delta.Content 双取直证：len 判定与拼接各展开一次（0xdf947f 区判长 + 0xdfb6f2 区
//     再取拼接；同构 8 处）——源级两调用形态照录，非死存储省略。
//   - 回放/出队块 Choices[0] 直索引无 len 前置守卫（0xdfacb4 JBE panicIndex 0x474060）：
//     choices 空的消息事件入队后于出队/回放处 panic——装配忠实面照录（主核无 recover）。
//
// 受控披露（不可考细节，如实标注）：
//   - 通道/计数变量名（replyChanOpenai/replySigOpenai 等）取自 Ghidra unresolved DWARF
//     变量名表；select case 归属按 scase 槽位钉扎。
//   - mergeEvalDeltaContent 三岔展平以包级助手承载（asm 逐消费点内联展开；先例
//     flattenLastMessageContent，见 service_eval_notstream.go 头注）。
//   - func1 错误报告块 ×3（ForEvaluate）/×2（ForEval）为同构块（0xdfbdc9-0xdfbf60/
//     0xdfbfaa-0xdfd160/0xdfc167-0xdfd290 区；Eval 0xdfee60 前两块）——源级折叠为
//     reportStreamErrBlock 助手，行为逐坐标等价。
//   - processSensitiveAnswerNewForStream 返回的 bool2/string 两值弃用（0xdf9591 区仅消费
//     AL/err/code）。
//   - R5U P1-1 分型勘误：ForEval 段三处帧 Marshal 类型 = 0x1042020 OpenaiForEvalResponse
//     （0xdfcc7d/0xdfcfee/0xdfe0ea 三 LEA 直证，见 publishEvalFrameEval 注），非
//     0x1056140——初版误用 OpenaiForEvaluateResponse，随 R5U 整改纠正。
//   - end 回放末帧 usage 死存储照录（ISSUE-P06-051 先例）：intid 七连调结果写入
//     response.Usage（0xdfac78 [RDX+0x50] 存槽直证），但发布帧为 OpenaiForEvaluateResponse
//     （无 usage 字段）——计算结果不进任何发布/日志面。
//   - end 分支 Set("reply_rst",·) 时点在回放累加之前（0xdfa134 先于 0xdfaa?? 累加段）——
//     Set 值只含已出队部分，回放累加终值仅进汇总日志 Info 实参（行为面非笔误）。
package chat_service

import (
	"encoding/json"
	"runtime/debug"
	"strconv"
	"strings"
	"time"

	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/pkg/util"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/repository/api_repo/sensitive_word_repo"

	"app/pkg/r3labs/sse"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/logger"
)

// reportStreamErrBlock — func1 错误报告块统一形态（asm 同构块折叠，头注披露）：
// ContextIsNil 门 → status/http_code/reply_rst 三 Set + NewLogger+Info(traceLog)。
func (s *service) reportStreamErrBlock(c gin_core.Context, errCode int) {
	if !util.ContextIsNil(c) { // 0xdfbdc9 区（0xd174c0）
		c.Set("status", strconv.FormatInt(int64(errCode), 10))            // 0xdfbe20（键 6B@0x10efff8）
		c.Set("http_code", 500)                                           // 0xdfbe59-0xdfbe73（箱 0x1af1148）
		c.Set("reply_rst", string(getErrorEventDataFromErrCode(errCode))) // 0xdfbea6 区（0xe18fe0+0x459800）
		log.NewLogger(c).Info(s.getCompletionTraceLogData(c))             // 0xdfbed6-0xdfbf60
	}
}

// publishEvalFrameEval — SSE Eval 变体评测帧装配发布（R5U P1-1 分型勘误：ForEval 侧
// Marshal/convT 类型 LEA = 0x1042020 OpenaiForEvalResponse（72B，无 Reply），asm 三处
// 0xdfcc7d（敏感命中帧，Publish 0xdfcd22）/0xdfcfee（回放出队帧，Publish 0xdfd08d）/
// 0xdfe0ea（end 回放帧，Publish 0xdfdb8b）直证；ForEvaluate 侧 0x1056140（88B 含 Reply）
// 无误——两变体信封分型不同源，故独立助手承载）。
func (s *service) publishEvalFrameEval(streamId string, frame openai_model_entity.OpenaiForEvalResponse) {
	replyJson, _ := json.Marshal(frame)                 // Marshal 0x521c60（convT 0x40fac0, rtype 0x1042020）
	s.es.Publish(streamId, &sse.Event{Data: replyJson}) // newobject(0xf4bd20)+Publish 0xd30ee0
}

// publishEvalFrame — SSE 评测帧装配发布（asm 三处 Publish 同构：Marshal → newobject
// sse.Event → Data 装载 → s.es.Publish(streamId, event)；0xdf9a78/0xdf9df6/0xdfa8eb）。
func (s *service) publishEvalFrame(streamId string, frame openai_model_entity.OpenaiForEvaluateResponse) {
	replyJson, _ := json.Marshal(frame)                 // Marshal 0x521c60
	s.es.Publish(streamId, &sse.Event{Data: replyJson}) // newobject(0xf4bd20)+Publish 0xd30ee0
}

// Reconstruction of FUNC-0xdf9040 (P06-B13 组 C) — evidence: analysis.md (E2/E3, 勘误见
// 文件头注); R-state: R06。service_completions.go:645。流式评测编排核心（2134 指令/11167B
// body；DB 直呼 148 条==冻结集合精确相等；无返回值；确定入边 CompletionsEvaluate W8 未交付）。
func (s *service) doProcessQuestionForEvaluate(c gin_core.Context, streamId string, params CompletionsEvaluateParam) {
	// —— S1 参数堆副本（0xdf9094 newobject + 0xdf90ea duffcopy 0x47468a 208B——func1
	// 引用捕获 208B>128B 阈值走指针形态）+ 通道创建（0xdf9100-0xdf9156 makechan×5）——
	paramsCopy := params                            // 堆副本（func1 捕获）
	_ = make(chan *sse.Event, 4096)                 // 0xdf9100（makechan 结果即被 0xdf9105 LEA 覆写零引用——死存储照录，与 ForEval 0xdfc359 同形）
	replyChanOpenai := make(chan *sse.Event, 4096)  // 0xdf9111 → [0x170]（func1 捕获 X4）
	replyChanSoModel := make(chan *sse.Event, 4096) // 0xdf912a → [0x218]（scase0 命中切换目标）
	replySigOpenai := make(chan struct{})           // 0xdf9140 → [0x158]（func1 捕获 X3；scase1=实际推进路）
	replySigSoModel := make(chan struct{})          // 0xdf9156 → [0x150]（scase0——无生产者，头注勘误）
	// —— S2 派生模型流 goroutine（0xdf916a funcval 装配 + 0xdf9220 newproc）——
	go func() { // FUNC-0xdfbbe0 doProcessQuestionForEvaluate.func1（317 指令；捕获 {s,c,paramsCopy,replySigOpenai,replyChanOpenai}）
		defer func() { // func1.1（0xe2a800，53 指令模板，静态 funcval 0x19c09c8）
			if r := recover(); r != nil {
				logger.S().Error("panic recover. err:", r, string(debug.Stack()))
			}
		}()
		modelParams, err, errCode := s.getModelParamForEvaluate(c, paramsCopy) // 0xdfbc93 CALL 0xe15000
		if err != nil {                                                        // 0xdfbc98 TEST RDI → 报告块①（0xdfbdc9 区）
			s.reportStreamErrBlock(c, errCode)
			return
		}
		if strings.HasPrefix(paramsCopy.Model, "gpt") { // 0xdfbcb0 区 len3+memequal（"gpt" 0x10e9943）
			errR, codeR := s.openaiModel.GetResult(c, paramsCopy.Model, modelParams, replySigOpenai, replyChanOpenai) // 0xdfbdc9 itab 0x1b06ae8 fun[4] 间接
			if errR != nil {                                                                                          // → 报告块②（0xdfbfaa 区）
				s.reportStreamErrBlock(c, codeR)
				return
			}
		} else if strings.HasPrefix(paramsCopy.Model, "360GPT") || strings.Contains(paramsCopy.Model, "360gpt") { // 0xdfbd20 区
			errR, codeR := s.soModel.GetResult(c, paramsCopy.Model, modelParams, replySigOpenai, replyChanOpenai) // 0xdfbfaa itab 0x1b00a50 fun[2] 间接
			if errR != nil {                                                                                      // → 报告块③（0xdfc167 区）
				s.reportStreamErrBlock(c, codeR)
				return
			}
		}
	}()
	// —— S3 信号 select（0xdf9276 selectgo 0x450080；scase0=replySigSoModel 0xdf9140/
	// scase1=replySigOpenai 0xdf912a；case0 → 改用 replyChanSoModel——无生产者，头注勘误）——
	replyChan := replyChanOpenai
	select {
	case <-replySigSoModel: // 0xdf9276 区 case0
		replyChan = replyChanSoModel // 0xdf932c 区 CMOVZ 直证
	case <-replySigOpenai: // case1（func1 流结束信号，实际推进路）
	}
	// —— S3b 共享状态初始化（0xdf951d 区：count/reply/replyRst/bufferData 槽清零）——
	count := 0                  // [0xe0]
	reply := ""                 // [0x178]/[0x78]
	replyRst := ""              // [0x160]/[0x60]
	var bufferData []*sse.Event // [0x1d8]/[0xe8]/[0xf0]
	for {                       // —— S3c 事件消费主循环（0xdf92be 循环头；chanrecv2 0xdf932c）——
		event, ok := <-replyChan
		if !ok { // 0xdf9333 TEST → 通道关闭静默返回（0xdf93?? 无副作用直证）
			return
		}
		if string(event.Event) == "message" { // 0xdf934c 区 len7+"message" 三段比对
			// —— S4 事件解析（0xdf9358 newobject(0x10978a0) + 0xdf93e1 Unmarshal err 丢弃）——
			response := new(openai_model_entity.OpenaiResponse)
			_ = json.Unmarshal(event.Data, response)
			if len(response.Choices) != 0 {
				// —— S4b Delta.Content 双取（0xdf947f 区判长 + 0xdfb6f2 区再取拼接，头注勘误）——
				if mergeEvalDeltaContent(response.Choices[0].Delta.Content) != "" {
					reply += mergeEvalDeltaContent(response.Choices[0].Delta.Content) // 0xdfa1?? concatstring2 0x459480
					count++                                                           // 0xdf9557 区 [0xe0]++
				}
			}
		}
		// —— S5 内容审核门（0xdf9510 CALL 0xdf5440；*paramsCopy.ContentFilter 解引；门 =
		// 启用 && reply 非空 &&（非 message 事件 || count%4==0）0xdf9522-0xdf9567）——
		if contentAuditEnabledForContext(c, *paramsCopy.ContentFilter) && reply != "" &&
			(string(event.Event) != "message" || count%4 == 0) {
			// 0xdf9589 CALL 0xe25400（word=reply 0x178/0x78；bool2/string 弃用，头注披露）
			isSensitive, _, _, errA, errCodeA := s.processSensitiveAnswerNewForStream(c, reply)
			if errA != nil { // 0xdf958e TEST RSI → 审计错误出口（0xdf9eae 区）
				if !util.ContextIsNil(c) { // 0xdf9ec6
					c.Set("status", strconv.FormatInt(int64(errCodeA), 10)) // 0xdf9f17（键 6B）
					c.Set("http_code", 500)                                 // 0xdf9f4a（箱 0x1af1148）
					c.Set("reply", reply)                                   // 0xdf9f8b（键 5B@0x10eeed1）
					c.Set("reply_rst", replyRst)                            // 0xdf9fcc（键 9B@0x10f6947）
					log.NewLogger(c).Info(s.getCompletionTraceLogData(c))   // 0xdf9fe0-0xdfa044
				}
				return // 0xdfa04c
			}
			if isSensitive { // 0xdf9599 TEST AL → 敏感命中出口（0xdf9ac7 区）
				if !util.ContextIsNil(c) { // 0xdf9ad7
					c.Set("status", strconv.Itoa(0))                      // 0xdf9aef（FormatInt(0,10)）
					c.Set("reply", reply)                                 // 0xdf9b67
					c.Set("reply_rst", replyRst)                          // 0xdf9ba8
					_ = s.getCompletionTokens(c, paramsCopy.Model, reply) // 0xdf9be0（0xe25480；message=reply）
					log.NewLogger(c).Info(s.getCompletionTraceLogData(c)) // 0xdfa1a5-0xdfa1e7 区
				}
				randomReply := sensitive_word_repo.GetRandomSensitiveAnswerReply()          // 0xdf9c65（0xd47640）
				s.publishEvalFrame(streamId, openai_model_entity.OpenaiForEvaluateResponse{ // 0xdf9cb3-0xdf9df6
					Choices: []openai_model_entity.OpenaiForEvaluateResponseChoices{{Delta: randomReply, FinishReason: "content_filter"}}, // len 14 直证
					Status:  "success",
					Reason:  "success",
				})
				log.NewLogger(c).Info(logPrefixEvaluate, replyRst+randomReply) // 0xdf9c40 区 concat + Info（0x1af3e40）
				return                                                         // 0xdf9d?? 命中即整流终止
			}
		}
		if string(event.Event) == "end" { // 0xdf95dd 区 len3+"end"（0x6e65/'d'）→ 终态回放
			if !util.ContextIsNil(c) { // 0xdfa065
				c.Set("status", strconv.Itoa(0))                      // 0xdfa094
				c.Set("reply", reply)                                 // 0xdfa0ee
				c.Set("reply_rst", replyRst)                          // 0xdfa134
				_ = s.getCompletionTokens(c, paramsCopy.Model, reply) // 0xdfa16a
				log.NewLogger(c).Info(s.getCompletionTraceLogData(c)) // 0xdfa180-0xdfa1e7
			}
			// —— S10 缓冲回放循环（0xdfa908 LAB 头；bufferData 不含 end 事件——end 分支先于
			// 入队 break 0xdfa055）——
			for idx := 0; idx < len(bufferData); idx++ {
				response := new(openai_model_entity.OpenaiResponse) // 0xdfa941 区 newobject + Unmarshal（err 丢弃）
				_ = json.Unmarshal(bufferData[idx].Data, response)
				if len(response.Choices) != 0 && mergeEvalDeltaContent(response.Choices[0].Delta.Content) != "" {
					replyRst += mergeEvalDeltaContent(response.Choices[0].Delta.Content) // 0xdfaa?? 区（第二次取拼接）
				}
				finishReason := response.Choices[0].FinishReason // 0xdfaaf3 区（+0x60/+0x68 直索引；空 choices → panicIndex，头注照录）
				if idx == len(bufferData)-1 {                    // 0xdfab03 CMP idx,len-1 → 末帧 token 记账（S12）
					// —— S12 token 记账（0xdfab20-0xdfabe0 intid 七连调；0xdfabed newobject Usage）——
					prompt := intid.PromptTokensInt(c)                                  // 0xdfab20（0xd1a520）
					completion := intid.CompletionTokensInt(c)                          // 0xdfab40（0xd1a8e0）
					prompt2 := intid.PromptTokensInt(c)                                 // 0xdfab60（二次独立调用直证）
					completion2 := intid.CompletionTokensInt(c)                         // 0xdfab80
					cacheHit := intid.PromptCacheHitTokensInt(c)                        // 0xdfaba0（0xd1a5e0）
					prompt3 := intid.PromptTokensInt(c)                                 // 0xdfabc0（第三次）
					cacheHit2 := intid.PromptCacheHitTokensInt(c)                       // 0xdfabe0（第二次）
					response.Usage = &openai_model_entity.OpenaiNotStreamResponseUsage{ // 0xdfac78 [RDX+0x50] 写槽
						CompletionTokens:      completion,            // +0x0 0xdfac0d
						PromptTokens:          prompt,                // +0x8 0xdfac01
						TotalTokens:           prompt2 + completion2, // +0x10 ADD 0xdfac20
						PromptCacheHitTokens:  cacheHit,              // +0x18 0xdfac2f
						PromptCacheMissTokens: prompt3 - cacheHit2,   // +0x20 SUB 0xdfac43
					}
					finishReason = "stop" // 0xdfac9c（4B@0x10ea9ef 直证）
				}
				// —— S13 终帧发布（0xdfad49 区第三次取 Delta.Content + 0xdfae73 Marshal +
				// 0xdfa8eb Publish；FinishReason=原值或 "stop"）——
				s.publishEvalFrame(streamId, openai_model_entity.OpenaiForEvaluateResponse{
					Choices: []openai_model_entity.OpenaiForEvaluateResponseChoices{{Delta: mergeEvalDeltaContent(response.Choices[0].Delta.Content), FinishReason: finishReason}},
					Status:  "success",
					Reason:  "success",
				})
			}
			// —— S13b 收尾（0xdfa908 LAB：回放毕 → Sleep 1e8=100ms 0xdfaeda + 汇总日志）——
			time.Sleep(100 * time.Millisecond)                 // 0xdfaeda CALL 0x470940
			log.NewLogger(c).Info(logPrefixEvaluate, replyRst) // 0xdfa8eb 区 Info（0x1af3e40）
			return
		}
		// —— S6 入队（0xdf95fb-0xdf9665：growslice 0x4556e0 + 写屏障 0x473cc0；end 事件不入队）——
		bufferData = append(bufferData, event)
		// —— S6b 出队发布（0xdf966a CMP len,5 JG → 队首 0xdf9685 区：Unmarshal bufferData[0]
		// → replyRst 累加 + 回放帧发布 + bufferData=bufferData[1:] 再切片 0xdf9958 区）——
		if len(bufferData) > 5 {
			response := new(openai_model_entity.OpenaiResponse)
			_ = json.Unmarshal(bufferData[0].Data, response) // 0xdf96a4/0xdf96e0（队首直证）
			if len(response.Choices) != 0 && mergeEvalDeltaContent(response.Choices[0].Delta.Content) != "" {
				replyRst += mergeEvalDeltaContent(response.Choices[0].Delta.Content) // 0xdf98?? 区
			}
			s.publishEvalFrame(streamId, openai_model_entity.OpenaiForEvaluateResponse{ // 0xdf9940 区 + 0xdf9a78 Publish
				Choices: []openai_model_entity.OpenaiForEvaluateResponseChoices{{Delta: mergeEvalDeltaContent(response.Choices[0].Delta.Content), FinishReason: response.Choices[0].FinishReason}},
				Status:  "success",
				Reason:  "success",
			})
			bufferData = bufferData[1:] // 队首出队（len-1/ptr+8 直证）
		}
	}
}

// Reconstruction of FUNC-0xdfc300 (P06-B13 组 C) — evidence: analysis.md (E2/E3, 勘误见
// 文件头注); R-state: R06。service_completions.go:805。流式评测编排核心·Eval 变体（2123
// 指令/11077B body；DB 直呼 143 条==冻结集合精确相等）。13 段与 ForEvaluate 一一对应，差集：
// func1→getModelParamForEval（0xdfef01，仅 360 门分发，报告块 ×2）/ makechan×5 先行
// （0xdfc359-0xdfc3af，首例死通道照录）/ 汇总日志 "completions eval response:"（0x1af3e50）。
func (s *service) doProcessQuestionForEval(c gin_core.Context, streamId string, params CompletionsEvalParam) {
	// —— S1 通道创建先行（0xdfc359-0xdfc3af makechan×5；首例死通道照录——头注勘误）——
	_ = make(chan *sse.Event, 4096)                 // 0xdfc359（结果寄存器 0xdfc35e 即被覆写，全文零引用）
	replyChanOpenai := make(chan *sse.Event, 4096)  // 0xdfc36a（func1 消费 X4=[0x170]）
	replyChanSoModel := make(chan *sse.Event, 4096) // 0xdfc383
	replySigOpenai := make(chan struct{})           // 0xdfc399（func1 捕获 X3=[0x158]）
	replySigSoModel := make(chan struct{})          // 0xdfc3af（select scase0）
	// —— S2 参数内联捕获（64B≤128B 阈值 funcval 内嵌 typedmemmove 0x418b20 0xdfc461）+
	// 派生模型流 goroutine（0xdfc4c2 newproc）——
	go func() { // FUNC-0xdfee60 doProcessQuestionForEval.func1（215 指令；捕获 {s,c,params 值内嵌,replySigOpenai,replyChanOpenai}）
		defer func() { // func1.1（0xe2a6e0，53 指令模板，静态 funcval 0x19c09c0）
			if r := recover(); r != nil {
				logger.S().Error("panic recover. err:", r, string(debug.Stack()))
			}
		}()
		modelParams, err, errCode := s.getModelParamForEval(c, params) // 0xdfef01 CALL 0xe156c0
		if err != nil {                                                // 0xdfef06 TEST RDI → 报告块①
			s.reportStreamErrBlock(c, errCode)
			return
		}
		// 360 门唯一分发（0xdfef20 区：len6+memequal "360GPT"/Index "360gpt"；无 gpt 分支）——
		if strings.HasPrefix(params.Model, "360GPT") || strings.Contains(params.Model, "360gpt") {
			errR, codeR := s.soModel.GetResult(c, params.Model, modelParams, replySigOpenai, replyChanOpenai) // itab 0x1b00a50 fun[2] 间接
			if errR != nil {                                                                                  // → 报告块②
				s.reportStreamErrBlock(c, codeR)
				return
			}
		}
	}()
	// —— S3 信号 select（0xdfc518 selectgo；scase0=replySigSoModel → replyChan=replyChanSoModel；
	// scase1=replySigOpenai → 保持 replyChanOpenai——同 ForEvaluate，case0 无生产者）——
	replyChan := replyChanOpenai
	select {
	case <-replySigSoModel: // 0xdfc518 区 case0（CMOVZ 0xdfc53c 直证）
		replyChan = replyChanSoModel
	case <-replySigOpenai:
	}
	count := 0
	reply := ""
	replyRst := ""
	var bufferData []*sse.Event
	for {
		event, ok := <-replyChan
		if !ok {
			return
		}
		if string(event.Event) == "message" { // 0xdfc5f9 区
			response := new(openai_model_entity.OpenaiResponse)
			_ = json.Unmarshal(event.Data, response)
			if len(response.Choices) != 0 {
				if mergeEvalDeltaContent(response.Choices[0].Delta.Content) != "" {
					reply += mergeEvalDeltaContent(response.Choices[0].Delta.Content)
					count++
				}
			}
		}
		if contentAuditEnabledForContext(c, *params.ContentFilter) && reply != "" &&
			(string(event.Event) != "message" || count%4 == 0) { // 0xdfc7a9/0xdfc800 区
			isSensitive, _, _, errA, errCodeA := s.processSensitiveAnswerNewForStream(c, reply) // 0xdfc829 CALL 0xe25400
			if errA != nil {
				if !util.ContextIsNil(c) {
					c.Set("status", strconv.FormatInt(int64(errCodeA), 10))
					c.Set("http_code", 500)
					c.Set("reply", reply)
					c.Set("reply_rst", replyRst)
					log.NewLogger(c).Info(s.getCompletionTraceLogData(c))
				}
				return
			}
			if isSensitive {
				if !util.ContextIsNil(c) {
					c.Set("status", strconv.Itoa(0))
					c.Set("reply", reply)
					c.Set("reply_rst", replyRst)
					_ = s.getCompletionTokens(c, params.Model, reply) // 0xdfce8a
					log.NewLogger(c).Info(s.getCompletionTraceLogData(c))
				}
				randomReply := sensitive_word_repo.GetRandomSensitiveAnswerReply()          // 0xdfcf0c
				s.publishEvalFrameEval(streamId, openai_model_entity.OpenaiForEvalResponse{ // 0xdfcc7d（R5U P1-1 分型勘误）
					Choices: []openai_model_entity.OpenaiForEvaluateResponseChoices{{Delta: randomReply, FinishReason: "content_filter"}},
					Status:  "success",
					Reason:  "success",
				})
				log.NewLogger(c).Info(logPrefixEval, replyRst+randomReply) // 0x1af3e50
				return
			}
		}
		if string(event.Event) == "end" { // 0xdfc87d 区
			if !util.ContextIsNil(c) {
				c.Set("status", strconv.Itoa(0))
				c.Set("reply", reply)
				c.Set("reply_rst", replyRst)
				_ = s.getCompletionTokens(c, params.Model, reply) // 0xdfd409
				log.NewLogger(c).Info(s.getCompletionTraceLogData(c))
			}
			for idx := 0; idx < len(bufferData); idx++ {
				response := new(openai_model_entity.OpenaiResponse)
				_ = json.Unmarshal(bufferData[idx].Data, response)
				if len(response.Choices) != 0 && mergeEvalDeltaContent(response.Choices[0].Delta.Content) != "" {
					replyRst += mergeEvalDeltaContent(response.Choices[0].Delta.Content)
				}
				finishReason := response.Choices[0].FinishReason
				if idx == len(bufferData)-1 { // 0xdfddc0-0xdfde80 intid 七连调（同 ForEvaluate）
					prompt := intid.PromptTokensInt(c)            // 0xdfddc0
					completion := intid.CompletionTokensInt(c)    // 0xdfdde0
					prompt2 := intid.PromptTokensInt(c)           // 0xdfde00
					completion2 := intid.CompletionTokensInt(c)   // 0xdfde20
					cacheHit := intid.PromptCacheHitTokensInt(c)  // 0xdfde40
					prompt3 := intid.PromptTokensInt(c)           // 0xdfde60
					cacheHit2 := intid.PromptCacheHitTokensInt(c) // 0xdfde80
					response.Usage = &openai_model_entity.OpenaiNotStreamResponseUsage{
						CompletionTokens:      completion,
						PromptTokens:          prompt,
						TotalTokens:           prompt2 + completion2,
						PromptCacheHitTokens:  cacheHit,
						PromptCacheMissTokens: prompt3 - cacheHit2,
					}
					finishReason = "stop" // 0xdfdf3c（0x10ea9ef）
				}
				s.publishEvalFrameEval(streamId, openai_model_entity.OpenaiForEvalResponse{ // 0xdfe0ea（R5U P1-1 分型勘误）
					Choices: []openai_model_entity.OpenaiForEvaluateResponseChoices{{Delta: mergeEvalDeltaContent(response.Choices[0].Delta.Content), FinishReason: finishReason}},
					Status:  "success",
					Reason:  "success",
				})
			}
			time.Sleep(100 * time.Millisecond)             // 0xdfe16d
			log.NewLogger(c).Info(logPrefixEval, replyRst) // 0x1af3e50
			return
		}
		bufferData = append(bufferData, event)
		if len(bufferData) > 5 { // 0xdfc90a CMP len,5
			response := new(openai_model_entity.OpenaiResponse)
			_ = json.Unmarshal(bufferData[0].Data, response)
			if len(response.Choices) != 0 && mergeEvalDeltaContent(response.Choices[0].Delta.Content) != "" {
				replyRst += mergeEvalDeltaContent(response.Choices[0].Delta.Content)
			}
			s.publishEvalFrameEval(streamId, openai_model_entity.OpenaiForEvalResponse{ // 0xdfcfee（R5U P1-1 分型勘误）
				Choices: []openai_model_entity.OpenaiForEvaluateResponseChoices{{Delta: mergeEvalDeltaContent(response.Choices[0].Delta.Content), FinishReason: response.Choices[0].FinishReason}},
				Status:  "success",
				Reason:  "success",
			})
			bufferData = bufferData[1:]
		}
	}
}
