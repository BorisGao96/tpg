// Reconstruction of app/internal/web/service/chat_service — service_main_pipeline_notstream.go
// 非流式消费-改发主核（MOD-033 P07-B40 W6b 实施轮，1 函数源码重建；processMain 同轮姊妹文件，
// 文件级头注/勘误/披露段见 service_main_pipeline.go）。
//
// 语义依据：analysis/function_reports/FUNC-0xe0d540 五件套 + ELF 直读（勘误/披露清单见
// service_main_pipeline.go 文件头注——本函数专属勘误：pot 错误应答 Content=45B 流式兜底串
// 非 141B（0xe0ff2c LEA 0x1af3fd0 直证）、审计 err 出口返回 getErrorEventDataFromErrCode
// 非 nil（0xe0f0e1 装配直证）、pot 错误应答无 FinishReason（0xe0ff0f-0xe0ff33 模板槽直证））。
package chat_service

import (
	"encoding/json"
	"strconv"
	"strings"

	"app/internal/pkg/config"
	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/pkg/util"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/service/chat_service/entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// Reconstruction of FUNC-0xe0d540 (P06-B13) — evidence: analysis.md (E2/E3/E5, 勘误见
// service_main_pipeline.go 文件头注); R-state: R06。service_completions.go:2215。非流式
// 消费-改发主核（2401 指令/13210B body/13216B 槽位；decompile OK；DB 直呼 200 CALL/47
// 唯一目标 + Context.Set×16 + GetModelConfig×1 + potApi.GetResult×1 + ReportAgentBehavior
// ×1；DB 确定入边 doProcessQuestionNotStream @0xe114b3/@0xe11672 ×2，C 组并行范围）。
// 错误经返回值 (RawMessage, error, int) 上抛（与流式 void 相反）；零 sse 出边（无 Publish/
// getStream/wait 环/[DONE]）。
//
// 分段表（P06 段锚点法；asm 复核见行注 VA）：
//
//	S0  0xe0d540  序言+解析：Unmarshal reply→OpenaiNotStreamResponse（0xe0d5c3）、RealModelString
//	S1  0xe0d628  GetModelConfig(realModel)（CALL R8 @0xe0d628）；err→return (nil,err,errCode)
//	S2  0xe0d72a  usePot（cfg.Pot byte @0xe0d67f）且 Choices[0].Message.Content 展平含 "<<"（0xe10407
//	              strings_Index）且含 ">>"（0xe10647）：展平（独立求值）→potApi.GetResult
//	              （CALL R11 @0xe0fba0）→err→错误应答{Role:assistant,Content:45B 兜底,Usage:
//	              getTraceFieldDataInt 三元+intid,PotVar("reply_rst" 空)}→Set reply_rst/http_res→
//	              双 log→return (json,nil,0)；ok→PotVarString("all_outputs") 非空→覆写
//	              Choices[0].Message.Content（0xe0fbc8）
//	S3  0xe0d920  多 Choice 聚合：reply 按 "|" join（idx>0 前缀）；Content 为 string 且
//	              efaceeq 空串（0x1af1490）→跳过；[]any 展平累加（第二累加槽死存储——披露）；
//	              reasoningContent 累加
//	S4  0xe0dc17  trace 基线：ContextIsNil?→Set status/reply/reasoning_content（0xe0dc17/
//	              0xe0dc5b/0xe0dca0）+getCompletionTokens（0xe0dcf7）
//	S5  0xe0ddd5  ToolCalls 审计：GetCnf→abilityList（defaultBehaviorAuditAbility 兜底）→
//	              assistantMsg{Role,ToolCalls}→ReportAgentBehavior（CALL R11 @0xe0df5b，reqType
//	              "PRE_TOOL"）→c.Set("behavior_pre_tool")（0xe0e12c）；BLOCK→阻断应答（无
//	              inputMessage/datasets 组装——模板槽零写直证）→Set reply_rst/http_res→Marshal→
//	              双 log→return (json,nil,0)
//	S6  0xe0e80d  敏感审计：contentAuditEnabledForContext→processSensitiveAnswerNewForNotStream
//	              （0xe0e860）；err→ContextIsNil?→Set status/http_code(500)/reply_rst
//	              (getErrorEventDataFromErrCode)→log→return (getErrorEventDataFromErrCode
//	              (errCode),err,errCode)（头注勘误：非 nil）；isHit→content_filter 应答
//	              （141B 兜底）→双 log→return (json,nil,0)；isMask→reply=replyNew
//	S7  0xe0e991  终态 trace：!ContextIsNil→Unmarshal(reply)→tmpReplyRst 展平→Set reply_rst/
//	              reasoning_content/http_res→log；Info("completions response:",reply)（
//	              ContextIsNil 亦达）→return (reply,nil,0)
func (s *service) processMainNotStream(c gin_core.Context, params CompletionsParam, reply json.RawMessage) (json.RawMessage, error, int) {
	response := new(openai_model_entity.OpenaiNotStreamResponse)                   // S0（0xe0d58d newobject(0x107e860)）
	json.Unmarshal(reply, response)                                                // 0xe0d5c3 CALL 0x51b400（err 丢弃）
	realModel := intid.RealModelString(c)                                          // 0xe0d5d8 CALL 0xd1b1e0
	modelConfig, cfgErr, cfgErrCode := s.admManageApi.GetModelConfig(c, realModel) // S1（0xe0d628 CALL R8，itab fun[1]@+0x20；第二参=realModel——0xe0d5f8 装配序直证）
	if cfgErr != nil {                                                             // 0xe0d676 TEST RAX
		return nil, cfgErr, cfgErrCode // 0xe0d73b RET（RAX/RBX 零 + err/errCode 回传）
	}
	usePot := modelConfig.Pot // byte @0xe0d67f（ModelConfigData +0x39——asm 栈槽直证）
	if usePot {
		if len(response.Choices) != 0 {
			// 首次展平（独立求值——"<<" Index 实参）
			if strings.Index(util.String(response.Choices[0].Message.Content), "<<") >= 0 { // 0xe0d72a LAB + Index（0xe10407 Site）
				// 二次展平（独立求值——">>" Index 实参；asm 0xe0faca LAB）
				if strings.Index(util.String(response.Choices[0].Message.Content), ">>") >= 0 { // 0xe10647 Site
					// 三次展平（[]any 分支独立死表达——受控披露；asm 0xe0d8xx 第三展平直证）
					_ = util.String(response.Choices[0].Message.Content)
					_, potErr, _ := s.potApi.GetResult(c, util.String(response.Choices[0].Message.Content)) // 0xe0fba0 CALL R11（itab fun[0]@+0x18；内嵌串=展平 Content——asm 入参槽直证）
					if potErr != nil {                                                                      // —— pot 错误应答（0xe0ff0f-0xe1018x）——
						var inputMessage json.RawMessage // ParamMessageOuter 三读+Valid 门
						if pm := intid.ParamMessageOuterString(c); len(pm) != 0 {
							if json.Valid([]byte(pm)) {
								inputMessage = json.RawMessage(pm)
							}
						}
						var datasets json.RawMessage
						if ds := intid.ResponseDatasetsInfoString(c); len(ds) != 0 {
							datasets = json.RawMessage(ds)
						}
						created := intid.CreatedInt(c)                     // 0xe0fd?? 区
						id := intid.RequestIdString(c)                     // RequestId
						model := intid.RequestModelString(c)               // RequestModel
						ct := getTraceFieldDataInt(c, "completion_tokens") // 17B 内嵌串
						pt := getTraceFieldDataInt(c, "prompt_tokens")     // 13B
						tt := getTraceFieldDataInt(c, "total_tokens")      // 12B
						ph := intid.PromptCacheHitTokensInt(c)             // PH
						pt3 := intid.PromptTokensInt(c)                    // Miss 被减数
						ph2 := intid.PromptCacheHitTokensInt(c)            // Miss 减数
						replyPotErr := openai_model_entity.OpenaiNotStreamResponse{
							Choices: []openai_model_entity.OpenaiNotStreamResponseChoices{{
								Message: openai_model_entity.OpenaiMessage{ // 无 FinishReason（模板槽直证——披露）
									Role:    "assistant",       // 9B@0x10f6ffe
									Content: "解题过程出现错误，请重新生成。", // 45B@0x1af3fd0=hdr[2]（头注勘误：非 141B）
								},
							}},
							Created: created, // +0x18
							Id:      id,      // +0x20
							Model:   model,   // +0x30
							Usage: openai_model_entity.OpenaiNotStreamResponseUsage{ // 值结构 +0x50
								CompletionTokens:      ct,
								PromptTokens:          pt,
								TotalTokens:           tt,
								PromptCacheHitTokens:  ph,
								PromptCacheMissTokens: pt3 - ph2,
							},
							Messages: inputMessage, // +0x78
							Context:  datasets,     // +0x90
						}
						if !util.ContextIsNil(c) {
							c.Set("reply_rst", "") // 0xe100?? 区 Set reply_rst（asm 值=静态空串头 0x1af0e48 直证——pot 错误不携兜底文本）
							c.Set("http_res", string(func() []byte { b, _ := json.Marshal(replyPotErr); return b }()))
							log.NewLogger(c).Info(s.getCompletionTraceLogData(c)) // 1 参 log #1
							log.NewLogger(c).Info("completions response:", "")    // hdr[1]+双参 log #2
						}
						b, _ := json.Marshal(replyPotErr)
						return b, nil, 0 // 0xe101xx RET（json,nil,0）
					}
					if potVal := intid.PotVarString(c, "all_outputs"); potVal != "" { // 0xe0fbc8（11B 内嵌串）
						response.Choices[0].Message.Content = potVal // 覆写 Content（0xe0f??? convTstring）
					}
				}
			}
		}
	}
	tmp, _ := json.Marshal(response) // S2 后整对象 Marshal（0xe0d754-0xe0d777 区；产物 [0x4d8] 槽仅作 S6/S7 源串，不参与 S3 聚合）
	_ = tmp
	replyRst := ""                           // S3 聚合基串（asm 0xe0d7b2-0xe0d7b8 R12/R13/R15 全零初值直证）
	reasoningContent := ""                   // 累加槽（0xe0d9xx 区）
	for idx, val := range response.Choices { // S3 多 Choice 聚合（0xe0d86b duffcopy 144B）
		rst := replyRst
		if idx != 0 {
			rst += "|" // sep 1B（0xe0d88d 区）
		}
		// 空串 efaceeq 判定（0x1af1490）→ 仅跳过本 choice 累加（asm 0xe0d920 JZ 直跳循环尾）。
		skip := false
		if s, ok := val.Message.Content.(string); ok && s == "" {
			skip = true
		}
		if !skip {
			rst += util.String(val.Message.Content) // 展平累加（[]any 独立展平死存储——披露）
		}
		reasoningContent += val.Message.ReasoningContent        // reasoning 累加在 skip 判定后同支（asm 0xe0d9bd LAB 顺序直证——skip 支不达）
		_ = reasoningContent + util.String(val.Message.Content) // 第二累加槽死存储（[0xcc0/0xb08] 全函数零读——ISSUE-P06-051 同族披露）
		replyRst = rst
	}
	if !util.ContextIsNil(c) { // S4 trace 基线（0xe0dc17-0xe0dca0）
		c.Set("status", strconv.FormatInt(0, 10)) // "0"
		c.Set("reply", replyRst)
		c.Set("reasoning_content", reasoningContent)
		s.getCompletionTokens(c, params.Model, replyRst) // 0xe0dcf7（message 实参=replyRst 累加值——[0x3f8]/[0x240] 槽回写直证）
	}
	if len(response.Choices) != 0 && len(response.Choices[0].Message.ToolCalls) != 0 { // S5 门（0xe0dd04-0xe0dd0f）
		assistantMsg := openai_model_entity.Message{ // 模板（Role+ToolCalls 槽直证）
			Role:      "assistant",
			ToolCalls: response.Choices[0].Message.ToolCalls, // RawMessage 原样三字
		}
		behaviorAbilityList := defaultBehaviorAuditAbility // 全局三字（W6b 同批交付）
		cfgContent, cfgErr := config.GetCnf()              // 0xe0ddd5
		if cfgErr == nil && cfgContent.BehaviorAuditAbility != nil {
			behaviorAbilityList = cfgContent.BehaviorAuditAbility
		}
		behaviorResp, behaviorErr := s.admManageApi.ReportAgentBehavior(c, []openai_model_entity.Message{assistantMsg}, "PRE_TOOL", behaviorAbilityList) // CALL R11 @0xe0df5b
		preTool := &entity.BehaviorSecurityItemTraceStruct{
			Payload: []openai_model_entity.Message{assistantMsg},
		}
		if behaviorErr == nil && behaviorResp != nil {
			preTool.Action = behaviorResp.Data.Action
			preTool.HitInfo = behaviorResp.Data.Reason
			preTool.RiskType = behaviorResp.Data.RiskType
			preTool.RiskLevel = behaviorResp.Data.RiskLevelCode
		}
		if !util.ContextIsNil(c) {
			c.Set("behavior_pre_tool", preTool) // 0xe0e12c
		}
		if behaviorErr == nil && behaviorResp != nil && behaviorResp.Data.Action == "BLOCK" { // len5+0x434f4c42+'K'
			blockMsg := behaviorResp.Data.Reason
			if len(behaviorResp.Data.ActionMsg) != 0 {
				blockMsg = behaviorResp.Data.ActionMsg
			}
			// 阻断应答（0xe0e2xx-0xe0e7xx 区；无 inputMessage/datasets 组装——模板槽零写直证）
			ct := getTraceFieldDataInt(c, "completion_tokens")
			pt := getTraceFieldDataInt(c, "prompt_tokens")
			tt := getTraceFieldDataInt(c, "total_tokens")
			ph := intid.PromptCacheHitTokensInt(c)
			pt3 := intid.PromptTokensInt(c)
			ph2 := intid.PromptCacheHitTokensInt(c)
			replyBlock := openai_model_entity.OpenaiNotStreamResponse{
				Choices: []openai_model_entity.OpenaiNotStreamResponseChoices{{
					Message: openai_model_entity.OpenaiMessage{
						Role:    "assistant",
						Content: blockMsg,
					},
					FinishReason: "content_filter", // 14B（0xe0e?? 模板槽）
				}},
				Usage: openai_model_entity.OpenaiNotStreamResponseUsage{
					CompletionTokens:      ct,
					PromptTokens:          pt,
					TotalTokens:           tt,
					PromptCacheHitTokens:  ph,
					PromptCacheMissTokens: pt3 - ph2,
				},
			}
			if !util.ContextIsNil(c) {
				c.Set("reply_rst", blockMsg)                                                                  // 0xe0e672
				c.Set("http_res", string(func() []byte { b, _ := json.Marshal(replyBlock); return b }()))     // 0xe0e6f7
				log.NewLogger(c).Info(s.getCompletionTraceLogData(c))                                         // 1 参
				log.NewLogger(c).Info("completions response: tool_call blocked by agent behavior moderation") // hdr[0] 1 参（0xe0e7a6）
			}
			b, _ := json.Marshal(replyBlock)
			return b, nil, 0
		}
	}
	if contentAuditEnabledForContext(c, *params.ContentFilter) { // S6 门（0xe0e80d）
		isHit, isMask, replyNewRaw, auditErr, errCode := s.processSensitiveAnswerNewForNotStream(c, reply) // 0xe0e860 CALL 0xe23680（W5 交付面 (bool,bool,RawMessage,error,int)）
		_ = replyNewRaw
		if auditErr != nil { // 0xe0e865 TEST R8
			errEventData := getErrorEventDataFromErrCode(errCode) // 0xe0f017（Set 值）
			if !util.ContextIsNil(c) {
				c.Set("status", strconv.FormatInt(int64(errCode), 10))
				c.Set("http_code", 500)
				c.Set("reply_rst", string(errEventData))
				log.NewLogger(c).Info(s.getCompletionTraceLogData(c))
			}
			return getErrorEventDataFromErrCode(errCode), auditErr, errCode // 0xe0f0e1 二次 CALL 直接 RET（头注勘误：非 nil）
		}
		if isHit { // 0xe0e870 TEST AL → 0xe0e9b2
			// 敏感命中应答（141B 兜底 0xe0ecac LEA 0x1af3fe0=hdr[3]）
			var inputMessage json.RawMessage
			if pm := intid.ParamMessageOuterString(c); len(pm) != 0 {
				if json.Valid([]byte(pm)) {
					inputMessage = json.RawMessage(pm)
				}
			}
			var datasets json.RawMessage
			if ds := intid.ResponseDatasetsInfoString(c); len(ds) != 0 {
				datasets = json.RawMessage(ds)
			}
			created := intid.CreatedInt(c)
			id := intid.RequestIdString(c)
			model := intid.RequestModelString(c)
			ct := getTraceFieldDataInt(c, "completion_tokens")
			pt := getTraceFieldDataInt(c, "prompt_tokens")
			tt := getTraceFieldDataInt(c, "total_tokens")
			ph := intid.PromptCacheHitTokensInt(c)
			pt3 := intid.PromptTokensInt(c)
			ph2 := intid.PromptCacheHitTokensInt(c)
			replySensitive := openai_model_entity.OpenaiNotStreamResponse{
				Choices: []openai_model_entity.OpenaiNotStreamResponseChoices{{
					Message: openai_model_entity.OpenaiMessage{
						Role:    "assistant",
						Content: "作为一个人工智能语言模型，您这个问题我暂时无法回答，但您可以问一些其他问题，我会努力帮您解决。", // 141B@0x1af3fe0
					},
					FinishReason: "content_filter",
				}},
				Created: created,
				Id:      id,
				Model:   model,
				Usage: openai_model_entity.OpenaiNotStreamResponseUsage{
					CompletionTokens:      ct,
					PromptTokens:          pt,
					TotalTokens:           tt,
					PromptCacheHitTokens:  ph,
					PromptCacheMissTokens: pt3 - ph2,
				},
				Messages: inputMessage,
				Context:  datasets,
			}
			if !util.ContextIsNil(c) {
				c.Set("reply_rst", "") // asm Set reply_rst（值槽直读=静态空串头；敏感路径不携文本——0xe0edb8 区直证）
				c.Set("http_res", string(func() []byte { b, _ := json.Marshal(replySensitive); return b }()))
				log.NewLogger(c).Info(s.getCompletionTraceLogData(c))
				log.NewLogger(c).Info("completions response:", "") // 双参（0xe0eefd/0xe0ef14）
			}
			b, _ := json.Marshal(replySensitive)
			return b, nil, 0
		}
		if isMask { // 0xe0e865 后 BL 门（0xe0f2xx 替换）
			reply = replyNewRaw // reply=[replyNew]（local_a70/ba8 替换——asm 直证）
		}
	}
	if !util.ContextIsNil(c) { // S7 终态 trace（0xe0e991 LAB）
		tmpReplyRst := new(openai_model_entity.OpenaiNotStreamResponse) // Unmarshal(reply 或 replyNew)（0xe0e90f）
		json.Unmarshal(reply, tmpReplyRst)
		tmpContent := ""
		tmpReasoning := ""
		if len(tmpReplyRst.Choices) != 0 {
			tmpContent = util.String(tmpReplyRst.Choices[0].Message.Content) // 展平（0xe0e991 LAB）
			tmpReasoning = tmpReplyRst.Choices[0].Message.ReasoningContent   // +0x20
		}
		c.Set("reply_rst", tmpContent)                        // 0xe0ee46
		c.Set("reasoning_content", tmpReasoning)              // 0xe0efda
		c.Set("http_res", string(reply))                      // 0xe0f00d（RawMessage→string 直转）
		log.NewLogger(c).Info(s.getCompletionTraceLogData(c)) // 1 参
	}
	log.NewLogger(c).Info("completions response:", string(reply)) // 0xe0f107 LAB（ContextIsNil 亦达——asm 直证）
	return reply, nil, 0                                          // 正常返回（唯一正常出口）
}
