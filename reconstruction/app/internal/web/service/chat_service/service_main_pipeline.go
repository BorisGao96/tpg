// Reconstruction of app/internal/web/service/chat_service — service_main_pipeline.go
// 流式/非流式消费-改发双巨核 + SSE 缓冲巨核（MOD-033 P07-B40 W6b 实施轮，3 函数源码重建
// + 1 包级变量 + 1 未导出类型面）。
//
// 语义依据（P06-B13 五件套，asm-first 逐段复核；每段 VA 锚点见函数体内行注）：
//
//	analysis/function_reports/FUNC-0xe07040, FUNC-0xe0d540, FUNC-0xe25f60/
//	{analysis.md,disassembly.asm,metadata.json,evidence.json,pseudocode_ghidra.c}
//	+ original/app ELF 直读复核（python LE 逐字节）：
//	  - 常量串："assistant"(9B@0x10f6ffe)/"PRE_TOOL"(8B@0x10f5b3f)/"behavior_pre_tool"
//	    (16B@0x10ff588)/"Completion First Res"(20B@0x1103cc8)/"content_filter"(14B 内嵌)/
//	    "解题过程出现错误，请重新生成。"(45B@0x1125680；流式兜底 S8e 与 NotStream pot 错误
//	    路径共用，pot 错误 LEA 0x1af3fd0=hdr[2] 同串去重——NotStream 报告面「141B@0xe0ff2c」
//	    勘误见头注)/"completions response: tool_call blocked by agent behavior moderation"
//	    (68B hdr[0]@0x1af3fb0)/"completions response:"(21B hdr[1]@0x1af3fc0)/141B 兜底
//	    (hdr[3]@0x1af3fe0，NotStream 敏感命中 Content 与终 log 复用)/500(int@0x1af1148)/
//	    "[DONE]"(0x5b 44 4f 4e 45 5d newobject 逐字节赋值，非串引用)。
//	  - defaultBehaviorAuditAbility 包级变量 @0x2246980：切片头 {0x224c080,3,3}，背底
//	    3×串头 LE 直读 = ["ABS-01"(6B@0x10f293e),"ABS-LLM-01"(10B@0x10f8240),
//	    "ABS-LLM-02"(10B@0x10f824a)]。
//	  - toolCallAccum 结构（goresym Types VA 0x10424a0）：{id,tcType,funcName string;
//	    argsBuf strings.Builder}——S3 增量累积载体。
//	  - tool_calls 类型面：openai_model_entity.OpenaiMessageToolCalls（0x10420e0）/
//	    OpenaiMessageFunctionCall（0xfee420）——本批前置追加 types_tool_calls.go（新文件，
//	    既有实体文件零字节改动）。
//	  - OpenaiMessageFunctionCall 报告面无字段表：goresym Reconstructed 直证 Name/Arguments
//	    双 string（json tag name,omitempty/arguments,omitempty）。
//
// 报告面勘误/落定（本波独立证据裁定，不改 analysis/ 报告文件）：
//   - FUNC-0xe07040 analysis.md S7e「reply_rst(=getErrorEventDataFromErrCode)」失实：被调
//     清单（含 DB 440 CALL 全列）零 0xe18fe0 出边；asm Set 值槽 = replyRst 变量（f48/b70
//     家族）——reply_rst = 现值直 Set，errCode 仅入 status。
//   - FUNC-0xe07040 analysis.md S10「Unmarshal bufferData[len-1]@0xe077c6」「bufferData
//     弹出末事件」失实：asm 0xe077aa MOV R8,[RDX] 取 ptr[0]（首元素；JBE 守卫 len==0）、
//     发布尾 ptr+8/len-1/cap-1 = 前向切片 bufferData[1:]——首元素消费+前向弹出。
//   - FUNC-0xe07040 analysis.md 未决 3（S12 空 Choices 终响应触发字段）落定：asm 0xe0971a
//     读 params 栈槽 [RSP+0x12a8] = 入参区基 0x11d8+0xD0 = params.StreamOptions，随后
//     CMP byte [RCX],0 判 IncludeUsage——`params.StreamOptions != nil &&
//     params.StreamOptions.IncludeUsage`（OpenAI include_usage 终帧协议；「第 2 个 bool
//     指针=ContentFilterAzure」猜测不成立）。
//   - FUNC-0xe0d540 analysis.md S2「pot 错误应答 Content=兜底 141B@0xe0ff2c」失实：
//     0xe0ff2c LEA 0x1af3fd0 = hdr[2] = 45B 流式兜底串（141B=hdr[3]@0x1af3fe0 属敏感命中
//     路径 0xe0ecac）——hex/十进制换算缺陷族同源，本文件按 asm。
//   - FUNC-0xe0d540 analysis.md S6「return (nil,err,errCode)」失实：asm 审计 err 出口
//     0xe0f0e1 第二次 CALL getErrorEventDataFromErrCode 后以 RAX=返回串直接 RET——返回值
//     = getErrorEventDataFromErrCode(errCode)（RawMessage），非 nil。
//   - FUNC-0xe25f60 analysis.md 未决 2（0xe26cb0 间接调用槽位）落定：CALL RDX =
//     potApi.GetResult（itab fun[0]@+0x18），入参 (c, codeParam)，codeParam =
//     content[idxStart+2:idxEnd]（asm 0xe26c5a-0xe26c82 边界+指针算术直证）——完整
//     "<<var_...>>" 块触发 pot 引擎取数，成功路径返回 events[:len-1]（刚追加事件被丢弃，
//     asm 0xe26cbf DEC RCX+len 比较直证）、错误路径返回 (events, err)。
//   - FUNC-0xe25f60 analysis.md「追加语义=尾槽写 ev（append 单事件）」限定于 Pot=false
//     快路径；Pot=true 增量路径恒 append 新组事件（Event 字段取 ev.Event 或末缓冲事件
//     .Event，见 needConcat 分支），与报告面一致面合并为完整双路径。
//   - pseudocode_ghidra.c 两处渲染 artifact 勘误：S11/S12 Usage TotalTokens「-0x14」
//     为 Ghidra 渲染伪影（asm 0xe09900/0xe098f8 均 ADD RCX,RDX 纯加法；0x14 实为
//     LatencyLog Module 串长常量邻位串扰）；FUNC-0xe0d540 pot 错误应答 FinishReason
//     缺省（Choices[0] 仅 Role+Content，0xe0ff0f-0xe0ff33 模板槽直证）——报告面一致，
//     随轮确认。
//
// 受控披露（不可考细节，如实标注）：
//   - replySig（DWARF 第 3 参，asm RDI）全函数零消费（P06 未决 1 维持 OPEN，asm A 意图 B，
//     签名对称占位；源级形参照录不落码）。
//   - getCompletionTokens 各调用点的 message 实参：asm 传 [0x678]/[0x2b0]（S7s）与
//     [0x680]/[0x2b8]（S8e）槽族——S2 收敛旋转寄存器组别名，槽级不可分辨 reply/
//     replyAndReasoningContent；按语义角色（token 结算输入=模型输出全文）取
//     replyAndReasoningContent（值族 A、变量同一性 B——如为 reply 单变量，行为差异仅在
//     reasoning_content 非空且 content 为空的场景）。
//   - S7m 掩码重排 content 分支的 3 次独立 util.String 展平（预判 1+定长 1+回读推进 1）
//     与 ReasoningContent 分支的赋值后回读推进——asm 双读直证，源级照录（W5 独立求值
//     先例同形）。
//   - appendBufferData 字符类扫描链每比较独立展平（len 门 1 + [a-z] 2 + [A-Z] 2 + [0-9]
//     2 + '_' 1 = 8 次/迭代；util.String 含 mapiterinit 不透明调用，编译器不可 CSE）——
//     asm 8 LAB（00e27015/00e270c2/00e27b2f/00e27bcf/00e27c6f/00e27d0f/00e27daf/00e27e4c）
//     直证，源级照录。
//   - NotStream pot 块 []any 分支独立展平死表达（asm 0xe0d8xx 第三展平，仅 []any 内容
//     触达，结果零消费）与 S3 第二累加槽死存储（[0xcc0/0xb08] 全函数零读）——ISSUE-P06-051
//     同族，照录不修正。
//   - S10 首字 wait 环/S5/S7s/S11/S12 wait 环源级 5 处内联副本（asm 5 循环体，无 helper
//     CALL 直证），本文件照录 5 处；StreamExists 内联展开形态（CALL getStream 0xd31100
//     +TEST）= 源级 s.es.StreamExists(streamId)（20 指令叶函数中栈内联，sse 包交付面）。
//   - S5/S7s 尾部 httpRes+=string(replyJson) 死拼接（asm concatstring2 结果零装载直落
//     RET/Sleep）与 S12 [DONE] 前死拼接——ISSUE-P06-051 同族，以 _ = 赋值承载（保持
//     表达式副作用面为零，与 asm 一致）。
//   - LatencyLog 打点 Api 字段 = 零值（asm 0xe07d1c-0xe07d50 XMM15 清零后仅 Time/Module/
//     Method 三槽写入直证；W3 LatencyLog 的 Api=AdmQid 形态不适用于本函数）。
//   - 三函数体内零 goroutine/锁/channel 原语（DB 出边全列核对；appendBufferData 缓冲
//     所有权=processMain 单 goroutine 串行，唯一业务入边）——并发红线无 !race 分面需求。
//
// §12 注记：本文件不含凭据/内网地址。"ABS-01"/"ABS-LLM-01"/"ABS-LLM-02" 为行为审计
// 缺省能力词业务字面量（0x10f293e/0x10f8240/0x10f824a 直读）；"PRE_TOOL" 为行为审计
// 请求类型字面量；其余键串/日志文案均为业务字面量，随行入源。
package chat_service

import (
	"encoding/json"
	"strconv"
	"strings"
	"time"
	"unicode/utf8"

	"app/internal/pkg/config"
	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/pkg/util"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/repository/api_repo/sensitive_word_repo"
	"app/internal/web/service/chat_service/entity"

	"app/pkg/r3labs/sse"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"
)

// defaultBehaviorAuditAbility — 行为审计缺省能力表（ELF 0x2246980 切片头直读：
// {ptr 0x224c080, len 3, cap 3}，背底三串头 LE 直读 ["ABS-01","ABS-LLM-01","ABS-LLM-02"]；
// asm 0xe0c1a6-0xe0c1cb 全局三字装载直证）。cfg.BehaviorAuditAbility 缺省/GetCnf err 兜底。
var defaultBehaviorAuditAbility = []string{"ABS-01", "ABS-LLM-01", "ABS-LLM-02"}

// toolCallAccum — 流式 tool_calls 分片累积载体（goresym Types VA 0x10424a0；四字段名/序
// Reconstructed 直证）。processMain S3 按tc.Index mapaccess2/mapassign_fast64 维护，
// FinishReason=="tool_calls" 时按 key 升序 drain 回装 []OpenaiMessageToolCalls。
type toolCallAccum struct {
	id       string
	tcType   string
	funcName string
	argsBuf  strings.Builder
}

// Reconstruction of FUNC-0xe07040 (P06-B13) — evidence: analysis.md (E2/E3/E5, 勘误见
// 文件头注); R-state: R06。service_completions.go:1738。流式消费-改发主核（4712 指令/
// 25829B body/25856B 槽位；decompile OK；DB 直呼 440 CALL/69 唯一目标 + Context.Set×33 +
// ReportAgentBehavior×1；DB 确定入边 doProcessQuestionStream @0xe0564a/@0xe0592a ×2，
// C 组并行范围）。goroutine 体（void，全部出口 Publish/[DONE]/return）。
//
// 分段表（P06 段锚点法；每段 asm 复核见行注 VA）：
//
//	S0  0xe07040  序言：ApiKeyShortString、isFirst/modelFirstWordFlag=1、inToolCallMode=0、
//	              count=0、accumMap nil 初始化、fatrand 种子槽
//	S1  0xe07267  chanrecv2 主循环（通道关闭→直接 return 无副作用）；isFirst→记
//	              modelFirstWordTime（time.Now @0xe072b7）
//	S2  0xe07359  "message" 事件：Unmarshal ev.Data→OpenaiResponse；Content 展平（util.String
//	              内联三岔）→reply+=、ReasoningContent 累加、replyAndReasoningContent=
//	              reasoning+reply；Choices.len==0 跳过全部累加
//	S3  0xe07df1  ToolCalls 增量：Unmarshal []OpenaiMessageToolCalls→逐 tc Index 查 accumMap
//	              （miss→newobject+mapassign；hit→mapaccess1）→argsBuf.WriteString（Builder
//	              误用 gopanic @0xe0d1b6 形态=WriteString 内联展开）→inToolCallMode=1
//	S4  0xe0be80  FinishReason=="tool_calls"：按 key 升序 drain→Marshal→GetCnf 取
//	              BehaviorAuditAbility（nil/err→defaultBehaviorAuditAbility）→assistantMsg
//	              {Role:"assistant",ToolCalls:json}→ReportAgentBehavior(c,payload,"PRE_TOOL",
//	              abilityList)（CALL R11 @0xe0c366）→trace 装配→c.Set("behavior_pre_tool")
//	              @0xe0c537
//	S5  0xe0c599  Action=="BLOCK"：blockMsg=ActionMsg?:Reason→Set status/reply/reply_rst/
//	              reasoning_content/(tokens)/http_res→输入面组装→OpenaiResponse{content_filter}
//	              →Marshal→[首字 wait 环 300×10ms]→Publish→[DONE]→Sleep(100ms)→Info→return
//	S6  0xe0757b  审计门：contentAuditEnabledForContext(c,*params.ContentFilter)（0xe0758e；
//	              直接解引用无 nil 守卫——asm 直证）&& len(replyAndReasoning)!=0 &&
//	              (事件非 "message" ‖ count&3==0)
//	S7  0xe09fd5  逐缓冲事件 Unmarshal→countrunes(RC+Content)→bufferDataLenArr；tmpAnswer
//	              concat3(RC,Content)→processSensitiveAnswerNewForStream（0xe0a019）
//	S7e 0xe0a0c6  err 出口：Set status(=errCode)/http_code(500)/reply/reply_rst(=现值)/
//	              reasoning_content/http_res→log→return（无 [DONE]）
//	S7s 0xe0a04e  敏感命中：GetRandomSensitiveAnswerReply→Set 五连+tokens→replyRst+=随机答→
//	              content_filter 应答 Marshal→[首字 wait 环]→Publish→[DONE]→Sleep→
//	              Info("completions response:",replyRst)→return
//	S7m 0xe0ac07  掩码重排：maskData rune 数==ΣlenArr 时 []rune 按事件 rune 边界回填
//	              （ReasoningContent 空→替 Content，否则替 RC）→Marshal 原地写回 bufferData[k].Data
//	S8  0xe07696  appendBufferData（0xe25f60 同批交付）→(新缓冲, err)
//	S8e 0xe07f21  缓冲错误：双 ContextIsNil 门 tokens×2→输入面→OpenaiResponse{45B 兜底,
//	              Created/Id/Model/Usage/Messages/Context}（无 FinishReason）→Marshal→
//	              Publish→httpRes+=→Set 五连→[DONE]→Sleep→Info→return
//	S9  0xe07700  冲刷门：!inToolCallMode && len(bufferData)>20 ‖ (!*ContentFilter && len>1)
//	              →S10；否则仅累积
//	S10 0xe0777d  逐段发布：Unmarshal bufferData[0]→replyRst+=Content；首字（modelFirstWordFlag）
//	              ：Usage{CompletionTokens=1,Total=PT+1}+Messages/Context+首字三指标+
//	              wait 环→Marshal→Publish→flag=false→bufferData=bufferData[1:]（头注勘误）
//	S11 0xe08b5f  "end" 事件：ContextIsNil?no→tokens；逐 bufferData 回放（replyRst+=Content；
//	              末事件‖首字→Usage/Messages/Context 补齐；首字→两 Set+LatencyLog+wait 环）
//	              →Marshal→Publish→httpRes+=→flag=false
//	S12 0xe092c8  正常收尾：首字残留→三指标；Set 五连+log；首字残留→wait 环；
//	              params.StreamOptions!=nil&&IncludeUsage→空 Choices 终响应{Id,Model,Created,
//	              Usage}→Publish→httpRes+=；[DONE]→Sleep→Info("completions response:",replyRst)
//	              →return
func (s *service) processMain(c gin_core.Context, params CompletionsParam, replySig chan struct{}, replyChan chan *sse.Event, streamId string) {
	apikeyShort := intid.ApiKeyShortString(c) // S0（0xe070a0 CALL 0xd1ad60）
	isFirst := true                           // 0xe07135 R10D=1 → [0x205]；S1 首事件消费后置 false（0xe07290 读门）——终态仅写
	_ = isFirst
	modelFirstWordFlag := true           // 0xe0711b EAX=1 → [0x206]
	inToolCallMode := false              // 0xe07153 byte [0x207]=0
	count := 0                           // 0xe0717a [0x420]=0
	accumMap := map[int]*toolCallAccum{} // S0（hmap 槽族 [0x950]——nil map 语义）
	var modelFirstWordTime time.Time     // S1 首事件写（[0x6a0] 族）
	var reply string                     // Set "reply" 值（[0x660]/[0x288] 族）
	var replyRst string                  // Set "reply_rst" 值（[0x688]/[0x2c0] 族）
	var reasoningContent string          // Set "reasoning_content" 值（[0x718]/[0x3c0] 族）
	var replyAndReasoningContent string  // S2 合流串（[0x758]/[0x430] 族）
	var bufferData []*sse.Event          // 缓冲（appendBufferData 回传面）
	var httpRes string                   // Set "http_res" 值（[0x650]/[0x250] 族）
	_ = apikeyShort                      // LatencyLog Method 实参（S10/S11/S12 首字三指标）
	for ev := range replyChan {          // S1（0xe07267 chanrecv2；ok=false→return）
		if string(ev.Event) == "message" { // S2 判别（0xe075b0-0xe075d2 len7+0x7373656d/0x6761/'e'）
			response := new(openai_model_entity.OpenaiResponse) // 0xe07359 newobject(0x10978a0)
			json.Unmarshal(ev.Data, response)                   // 0xe0738d CALL 0x51b400（err 丢弃）
			if len(response.Choices) != 0 {                     // Choices.len 门（len==0→仅跳过累加）
				inputStr := util.String(response.Choices[0].Delta.Content)     // util.String 内联三岔（hash 0x778cdb8/0xd99de76）
				reply += inputStr                                              // 0xe07ec0 区 concatstring2
				reasoningContent += response.Choices[0].Delta.ReasoningContent // 0xe083d2 区
				replyAndReasoningContent = reasoningContent + reply            // 0xe084c3 区 concatstring2（reasoning 在前——asm 0xe087xx 装配序直证）
				if len(response.Choices[0].Delta.ToolCalls) != 0 {             // S3 门（0xe07df1 区）
					var tc []openai_model_entity.OpenaiMessageToolCalls      // 0xe07df1 newobject([]OpenaiMessageToolCalls 0x10d7f60)
					json.Unmarshal(response.Choices[0].Delta.ToolCalls, &tc) // RawMessage→切片（0xe07e28 CALL）
					for _, t := range tc {                                   // 逐分片
						if _, ok := accumMap[t.Index]; !ok { // mapaccess2_fast64 @0xe0cf?? 族
							accumMap[t.Index] = &toolCallAccum{ // newobject(0x10424a0)@0xe0cfe1+mapassign
								id:       t.Id,
								tcType:   t.Type,
								funcName: t.Function.Name,
							}
						}
						acc := accumMap[t.Index]                      // mapaccess1_fast64（0xe0d031 族）
						acc.argsBuf.WriteString(t.Function.Arguments) // Builder.Write 内联展开（addr 检查+growslice+memmove；gopanic "strings: illegal use of non-zero Builder copied by value" @0xe0d1b6 为其误用分支）
						inToolCallMode = true                         // cVar53='\x01'（0xe07d41 区）
					}
				}
			}
			if inToolCallMode && len(response.Choices) != 0 && response.Choices[0].FinishReason == "tool_calls" { // S4（len10+0x6c61635f6c6f6f74/0x736c）
				toolCallsList := make([]openai_model_entity.OpenaiMessageToolCalls, 0, len(accumMap)) // 0xe0be80 makeslice
				for i := 0; i < len(accumMap); i++ {                                                  // 按 key 升序 drain（0xe0bf40 mapaccess2 循环）
					if acc, ok := accumMap[i]; ok {
						toolCallsList = append(toolCallsList, openai_model_entity.OpenaiMessageToolCalls{ // growslice 0xe0c033+逐槽回写
							Function: openai_model_entity.OpenaiMessageFunctionCall{
								Name:      acc.funcName,         // acc+0x20
								Arguments: acc.argsBuf.String(), // argsBuf.buf→string（panicunsafestring 守卫族=string([]byte) 转换内联）
							},
							Id:    acc.id,     // acc+0x00
							Index: i,          // 循环键
							Type:  acc.tcType, // acc+0x10
						})
					}
				}
				toolCallsJson, _ := json.Marshal(toolCallsList) // 0xe0c140 CALL 0x521c60（err 弃）
				assistantMsg := openai_model_entity.Message{    // [1]Message 模板（0xe0c173 LEA 0x10f6ffe + ToolCalls 槽 +0x48 = toolCallsJson 三字 @0xe0c18e-0xe0c19e）
					Role:      "assistant",
					ToolCalls: toolCallsJson,
				}
				behaviorAbilityList := defaultBehaviorAuditAbility           // 0xe0c1a6 全局三字装载
				cfgContent, cfgErr := config.GetCnf()                        // 0xe0c1f3 CALL 0xd17160
				if cfgErr == nil && cfgContent.BehaviorAuditAbility != nil { // err==nil 且 cfg 字段非 nil（0xe0c239/0xe0c260 双判）
					behaviorAbilityList = cfgContent.BehaviorAuditAbility // 0xe0c265+ 命中覆写
				}
				behaviorResp, behaviorErr := s.admManageApi.ReportAgentBehavior(c, []openai_model_entity.Message{assistantMsg}, "PRE_TOOL", behaviorAbilityList) // CALL R11 @0xe0c366（"PRE_TOOL" LEA 0x10f5b3f len8 @0xe0c356；abilityList 96B 栈传 @0xe0c31d-0xe0c336）
				preTool := &entity.BehaviorSecurityItemTraceStruct{                                                                                              // 0xe0c380 newobject(0x1056920)
					Payload: []openai_model_entity.Message{assistantMsg}, // Payload 单元素（0xe0c3xx newobject([1]Message)+duffcopy）
				}
				if behaviorErr == nil && behaviorResp != nil { // 双 nil 门（0xe0c3xx-0xe0c4xx）
					preTool.Action = behaviorResp.Data.Action           // +0x00
					preTool.HitInfo = behaviorResp.Data.Reason          // HitInfo←Reason
					preTool.RiskType = behaviorResp.Data.RiskType       // []string 切片三字
					preTool.RiskLevel = behaviorResp.Data.RiskLevelCode // +0x38
				}
				if !util.ContextIsNil(c) { // 0xe0c4xx CALL 0xd174c0
					c.Set("behavior_pre_tool", preTool) // fun[43]@0x170（0xe0c537；键 16B@0x10ff588）
				}
				if behaviorErr == nil && behaviorResp != nil && behaviorResp.Data.Action == "BLOCK" { // len5+0x434f4c42+'K'（0xe0c5xx 区）
					blockMsg := behaviorResp.Data.Reason // 缺省 Reason（0xe0c5xx 读 [Reason]/[ActionMsg] 双串）
					if len(behaviorResp.Data.ActionMsg) != 0 {
						blockMsg = behaviorResp.Data.ActionMsg // 非空覆写（asm 0xe0c5xx TEST len 直证）
					}
					if !util.ContextIsNil(c) { // Set 块门（五连+tokens，无 http_code——asm 0xe0c64c-0xe0c79b 直证）
						c.Set("status", strconv.FormatInt(0, 10)) // "0"
						c.Set("reply", reply)
						c.Set("reply_rst", blockMsg)
						c.Set("reasoning_content", reasoningContent)
						s.getCompletionTokens(c, params.Model, replyAndReasoningContent) // 0xe0c754（message 实参槽族披露见头注）
						c.Set("http_res", httpRes)
						log.NewLogger(c).Info(s.getCompletionTraceLogData(c)) // 0xe0c7ad/0xe0c7d2+Info
					}
					var inputMessage json.RawMessage // ParamMessageOuter 三读+Valid 门（0xe0c8xx-0xe0caxx；stringtoslicebyte 栈副本→Valid→命中重转换）
					if pm := intid.ParamMessageOuterString(c); len(pm) != 0 {
						if json.Valid([]byte(pm)) {
							inputMessage = json.RawMessage(pm)
						}
					}
					var datasets json.RawMessage // ResponseDatasetsInfo len 门（0xe0cbxx）
					if ds := intid.ResponseDatasetsInfoString(c); len(ds) != 0 {
						datasets = json.RawMessage(ds)
					}
					pt1 := intid.PromptTokensInt(c)         // Usage 五元第一读
					ct1 := intid.CompletionTokensInt(c)     // 第二读
					pt2 := intid.PromptTokensInt(c)         // TotalTokens 加数
					ct2 := intid.CompletionTokensInt(c)     // TotalTokens 加数
					ph1 := intid.PromptCacheHitTokensInt(c) // PH
					pt3 := intid.PromptTokensInt(c)         // Miss 被减数
					ph2 := intid.PromptCacheHitTokensInt(c) // Miss 减数
					replyBlock := openai_model_entity.OpenaiResponse{
						Choices: []openai_model_entity.OpenaiResponseChoices{{
							Delta:        openai_model_entity.OpenaiMessage{Content: blockMsg}, // 无 Role（S5 模板槽直证）
							FinishReason: "content_filter",                                     // 14B 内嵌
						}},
						Model: intid.RequestModelString(c), // 模板 +0x30（0xe0caxx RequestModel 读直证）
						Usage: &openai_model_entity.OpenaiNotStreamResponseUsage{
							PromptTokens:          pt1,
							CompletionTokens:      ct1,
							TotalTokens:           pt2 + ct2,
							PromptCacheHitTokens:  ph1,
							PromptCacheMissTokens: pt3 - ph2,
						},
						Messages: inputMessage, // +0x58
						Context:  datasets,     // +0x70
					}
					replyJson, _ := json.Marshal(replyBlock) // 0xe0cbf9（err 弃）
					if modelFirstWordFlag {                  // fd0._6_1_ 门（0xe0cc0x TEST）——true 才等流
						for i := 0; i < 300; i++ { // 首字 wait 环（0xe0ce24 LAB；CMP 0x12c+Sleep 0x989680+StreamExists 内联）
							time.Sleep(10 * time.Millisecond)
							if s.es.StreamExists(streamId) {
								break
							}
						}
					}
					s.es.Publish(streamId, &sse.Event{Data: replyJson})                                           // 0xe0ccda CALL 0xd30ee0
					_ = httpRes + string(replyJson)                                                               // 死拼接（asm concatstring2 结果零装载直落 RET——ISSUE-P06-051 同族，头注披露）
					s.es.Publish(streamId, &sse.Event{Data: []byte("[DONE]")})                                    // 0xe0cd64（[DONE] newobject 6B 逐字节 0x5b 44 4f 4e 45 5d）
					time.Sleep(100 * time.Millisecond)                                                            // 0xe0cd6e（EAX=0x5f5e100）
					log.NewLogger(c).Info("completions response: tool_call blocked by agent behavior moderation") // 0xe0cdd4/0xe0cdf3（hdr[0] 68B 单参）
					return
				}
				inToolCallMode = false // 非 BLOCK 复位（0xe0c5xx 后 cVar53=0→[0x207]）
			}
			count++ // 0xe0756b 区（message 事件独占 ++；S6 门读 count&3 为后值）
		}
		// —— S6 审计门（0xe0757b-0xe07642；对全部事件类型生效）——
		if contentAuditEnabledForContext(c, *params.ContentFilter) && // 0xe0757b MOVZX [RDX] 直接解引用（nil 时运行期 panic——asm 无守卫直证）+0xe0758e CALL 0xdf5440
			len(replyAndReasoningContent) != 0 && // 0xe0759b/0xe075a3 len 门
			(string(ev.Event) != "message" || count&3 == 0) { // 0xe075b0-0xe075e7（TEST count,0x3）
			// —— S7 缓冲长度统计+敏感审计（0xe09fd5 LAB）——
			bufferDataLenArr := make([]int, len(bufferData)) // 0xe09f?? makeslice(int)
			tmpAnswer := ""
			for k, v := range bufferData {
				responseTmp := new(openai_model_entity.OpenaiResponse)
				json.Unmarshal(v.Data, responseTmp) // err 丢弃（asm 无判定）
				if len(responseTmp.Choices) != 0 {
					inputStr := util.String(responseTmp.Choices[0].Delta.Content)                                                  // 展平 #1
					bufferDataLenArr[k] = utf8.RuneCountInString(responseTmp.Choices[0].Delta.ReasoningContent + inputStr)         // countrunes（0xe0abd2 族）
					tmpAnswer += responseTmp.Choices[0].Delta.ReasoningContent + util.String(responseTmp.Choices[0].Delta.Content) // concat3（0xe0b0xx；RC 在前+展平 #2 独立求值——asm 双读直证）
				}
			}
			isSensitive, isMask, maskData, auditErr, errCode := s.processSensitiveAnswerNewForStream(c, tmpAnswer) // 0xe0a019 CALL 0xe25400（W5 委托面 (bool,bool,string,error,int)；TEST RSI=err / TEST AL=isSensitive / TEST BL=isMask 三寄存器直证）
			_ = isMask                                                                                             // isMask 命中由掩码重排支路经 maskData 非 0 判承载（S7m 面单独入支，asm 0xe0a02f TEST BL 直落 0xe0ab87 零值支）
			if auditErr != nil {                                                                                   // —— S7e 审计错误出口（0xe0a0c6；直接 return 无 [DONE]）——
				if !util.ContextIsNil(c) {
					c.Set("status", strconv.FormatInt(int64(errCode), 10))
					c.Set("http_code", 500) // int eface 静态装箱 @0x1af1148
					c.Set("reply", reply)
					c.Set("reply_rst", replyRst) // 现值直 Set（头注勘误：非 getErrorEventDataFromErrCode）
					c.Set("reasoning_content", reasoningContent)
					c.Set("http_res", httpRes)
					log.NewLogger(c).Info(s.getCompletionTraceLogData(c)) // 0xe0a240/0xe0a2a7
				}
				return
			}
			if isSensitive { // —— S7s 敏感命中出口（0xe0a04e GetRandomSensitiveAnswerReply CALL 0xd47640）——
				randomReply := sensitive_word_repo.GetRandomSensitiveAnswerReply()
				if !util.ContextIsNil(c) {
					c.Set("status", strconv.FormatInt(0, 10)) // "0"
					c.Set("reply", reply)
					replyRst = replyRst + randomReply // 变量更新先于 Set（asm 0xe0a2xx concat→f48/b70 直证）
					c.Set("reply_rst", replyRst)
					c.Set("reasoning_content", reasoningContent)
					s.getCompletionTokens(c, params.Model, replyAndReasoningContent) // 0xe0a1e3
					c.Set("http_res", httpRes)
					log.NewLogger(c).Info(s.getCompletionTraceLogData(c))
				}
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
				pt1 := intid.PromptTokensInt(c)
				ct1 := intid.CompletionTokensInt(c)
				pt2 := intid.PromptTokensInt(c)
				ct2 := intid.CompletionTokensInt(c)
				ph1 := intid.PromptCacheHitTokensInt(c)
				pt3 := intid.PromptTokensInt(c)
				ph2 := intid.PromptCacheHitTokensInt(c)
				replySensitive := openai_model_entity.OpenaiResponse{
					Choices: []openai_model_entity.OpenaiResponseChoices{{
						Delta:        openai_model_entity.OpenaiMessage{Content: randomReply},
						FinishReason: "content_filter",
					}},
					Model: intid.RequestModelString(c),
					Usage: &openai_model_entity.OpenaiNotStreamResponseUsage{
						PromptTokens:          pt1,
						CompletionTokens:      ct1,
						TotalTokens:           pt2 + ct2,
						PromptCacheHitTokens:  ph1,
						PromptCacheMissTokens: pt3 - ph2,
					},
					Messages: inputMessage,
					Context:  datasets,
				}
				replyJson, _ := json.Marshal(replySensitive) // 0xe0a699
				if modelFirstWordFlag {
					for i := 0; i < 300; i++ { // 首字 wait 环（0xe0ab20 LAB）
						time.Sleep(10 * time.Millisecond)
						if s.es.StreamExists(streamId) {
							break
						}
					}
				}
				s.es.Publish(streamId, &sse.Event{Data: replyJson}) // 0xe0a907 LAB Publish
				_ = httpRes + string(replyJson)                     // 死拼接（0xe0a9xx 零装载——披露）
				s.es.Publish(streamId, &sse.Event{Data: []byte("[DONE]")})
				time.Sleep(100 * time.Millisecond)
				log.NewLogger(c).Info("completions response:", replyRst) // hdr[1]+随机答合流值 双参
				return
			}
			if len(maskData) != 0 { // —— S7m 掩码重排（0xe0ac07 stringtoslicerune 区）——
				tmpSum := 0
				for _, n := range bufferDataLenArr {
					tmpSum += n
				}
				if utf8.RuneCountInString(maskData) == tmpSum { // rune 总数严格相等才重排（0xe0ae1a/0xe0afa5/0xe0b0cd countrunes 门）
					tmpArr := []rune(maskData)
					startIdx := 0
					for k := 0; k < len(bufferData); k++ {
						responseTmp := new(openai_model_entity.OpenaiResponse)
						json.Unmarshal(bufferData[k].Data, responseTmp)
						inRange := false
						if len(responseTmp.Choices) != 0 { // 预判展平 #1（0xe0ad56 LAB）
							if startIdx+utf8.RuneCountInString(responseTmp.Choices[0].Delta.ReasoningContent+util.String(responseTmp.Choices[0].Delta.Content)) <= len(tmpArr) {
								inRange = true
							}
						}
						if inRange {
							if responseTmp.Choices[0].Delta.ReasoningContent == "" { // Content 分支（展平 #2 定长 0xe0ae0a + 赋值后回读 #3 0xe0b0c3——独立求值照录）
								n := utf8.RuneCountInString(util.String(responseTmp.Choices[0].Delta.Content))
								responseTmp.Choices[0].Delta.Content = string(tmpArr[startIdx : startIdx+n])          // slicerunetostring 0xe0ae74
								startIdx += utf8.RuneCountInString(util.String(responseTmp.Choices[0].Delta.Content)) // 回读推进（asm 直证）
							} else { // ReasoningContent 分支（0xe0ae74/0xe0b000 slicerunetostring）
								n := utf8.RuneCountInString(responseTmp.Choices[0].Delta.ReasoningContent)
								responseTmp.Choices[0].Delta.ReasoningContent = string(tmpArr[startIdx : startIdx+n])
								startIdx += utf8.RuneCountInString(responseTmp.Choices[0].Delta.ReasoningContent) // 回读推进
							}
						}
						tmpData, errTmp := json.Marshal(responseTmp) // 0xe0af05——bVar32 无关恒 Marshal
						if errTmp == nil {                           // err==nil 才写回（0xe0afxx TEST）
							bufferData[k].Data = tmpData // 原地写回（后续 S8-S10 通道原样发布）
						}
					}
				}
			}
		}
		if string(ev.Event) == "end" { // S11 判别（0xe08b5f LAB；len3+0x6e65/'d'）
			// —— S11 "end" 回放收尾 ——
			if !util.ContextIsNil(c) {
				s.getCompletionTokens(c, params.Model, replyAndReasoningContent) // 0xe08b?? 区首个 tokens 调用
			}
			for idx := 0; idx < len(bufferData); idx++ { // 回放循环（0xe08be8 Unmarshal）
				response := new(openai_model_entity.OpenaiResponse)
				json.Unmarshal(bufferData[idx].Data, response)
				if len(response.Choices) != 0 {
					replyRst += util.String(response.Choices[0].Delta.Content) // 0xe08c8a LAB 展平
				}
				if idx == len(bufferData)-1 || modelFirstWordFlag { // 末事件或首字（0xe08d?? CMP idx,len-1 + [0x206] 门）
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
					pt1 := intid.PromptTokensInt(c) // 7 读（0xe09800-0xe098c5：PT/CT/PT/CT/PH/PT/PH）
					ct1 := intid.CompletionTokensInt(c)
					pt2 := intid.PromptTokensInt(c)
					ct2 := intid.CompletionTokensInt(c)
					ph1 := intid.PromptCacheHitTokensInt(c)
					pt3 := intid.PromptTokensInt(c)
					ph2 := intid.PromptCacheHitTokensInt(c)
					response.Usage = &openai_model_entity.OpenaiNotStreamResponseUsage{
						PromptTokens:          pt1,
						CompletionTokens:      ct1,
						TotalTokens:           pt2 + ct2, // asm 0xe09900 ADD（pseudocode -0x14 渲染伪影——头注勘误）
						PromptCacheHitTokens:  ph1,
						PromptCacheMissTokens: pt3 - ph2,
					}
					response.Messages = inputMessage // 0xe08dxx 模板 +0x58
					response.Context = datasets      // +0x70
				}
				tmp, _ := json.Marshal(response) // 0xe08fe3/0xe09950 双 Marshal 站点（编译器重排）
				if modelFirstWordFlag {          // 首字三指标+wait 环（0xe090bb/0xe09135 Set + 0xe09244 LatencyLog + 0xe09ba0/0xe09c0d 环）
					c.Set("interface_first_word_cost", time.Since(intid.InitTime(c)).Milliseconds())                                                                  // int64 装箱 0xf3a700；键 25B
					c.Set("output_delay_cost", time.Since(modelFirstWordTime).Milliseconds())                                                                         // modelFirstWordTime→now
					prometheus.Wrapper.LatencyLog(prometheus.LatencyRecord{Time: time.Since(intid.InitTime(c)), Module: "Completion First Res", Method: apikeyShort}) // 0xe09244（Api 零值——披露）
					for i := 0; i < 300; i++ {
						time.Sleep(10 * time.Millisecond)
						if s.es.StreamExists(streamId) {
							break
						}
					}
				}
				s.es.Publish(streamId, &sse.Event{Data: tmp}) // 0xe099da
				httpRes += string(tmp)                        // 真拼接（0xe099f1/0xe09a0e→sVar61 携带）
				modelFirstWordFlag = false                    // 0xe09?? 首字只记一次
			}
			// —— S12 正常收尾（0xe092c8 LAB）——
			if modelFirstWordFlag { // 首字残留（缓冲空路径；0xe092d0-0xe09244 三指标同形）
				c.Set("interface_first_word_cost", time.Since(intid.InitTime(c)).Milliseconds())
				c.Set("output_delay_cost", time.Since(modelFirstWordTime).Milliseconds())
				prometheus.Wrapper.LatencyLog(prometheus.LatencyRecord{Time: time.Since(intid.InitTime(c)), Module: "Completion First Res", Method: apikeyShort})
			}
			if !util.ContextIsNil(c) { // Set 五连+log（0xe0950x-0xe096c0：status/reply/reply_rst/reasoning_content/http_res）
				c.Set("status", strconv.FormatInt(0, 10))
				c.Set("reply", reply)
				c.Set("reply_rst", replyRst)
				c.Set("reasoning_content", reasoningContent)
				c.Set("http_res", httpRes)
				log.NewLogger(c).Info(s.getCompletionTraceLogData(c))
			}
			if modelFirstWordFlag { // 首字残留 wait 环（0xe09707-0xe09715 TEST [0x206]→0xe09ba0）
				for i := 0; i < 300; i++ {
					time.Sleep(10 * time.Millisecond)
					if s.es.StreamExists(streamId) {
						break
					}
				}
			}
			if params.StreamOptions != nil && params.StreamOptions.IncludeUsage { // 0xe0971a/0xe0972b（params+0xD0 双判——头注未决 3 落定）
				response := openai_model_entity.OpenaiResponse{
					Choices: []openai_model_entity.OpenaiResponseChoices{}, // 空切片字面量=zerobase（0xe09773 LEA 0x2298dc0）
					Id:      intid.RequestIdString(c),                      // 0xe09792 CALL 0xd17720
					Model:   intid.RequestModelString(c),                   // 0xe097b7 CALL 0xd17960
					Created: intid.CreatedInt(c),                           // 0xe097e0 CALL 0xd187e0
				}
				pt1 := intid.PromptTokensInt(c) // 7 读同 S11 形态
				ct1 := intid.CompletionTokensInt(c)
				pt2 := intid.PromptTokensInt(c)
				ct2 := intid.CompletionTokensInt(c)
				ph1 := intid.PromptCacheHitTokensInt(c)
				pt3 := intid.PromptTokensInt(c)
				ph2 := intid.PromptCacheHitTokensInt(c)
				response.Usage = &openai_model_entity.OpenaiNotStreamResponseUsage{
					PromptTokens:          pt1,
					CompletionTokens:      ct1,
					TotalTokens:           pt2 + ct2, // asm ADD（勘误见头注）
					PromptCacheHitTokens:  ph1,
					PromptCacheMissTokens: pt3 - ph2,
				}
				tmp, _ := json.Marshal(response) // 0xe096?? 区 Marshal
				s.es.Publish(streamId, &sse.Event{Data: tmp})
				httpRes += string(tmp) // 真拼接（0xe099f6 区）
			}
			s.es.Publish(streamId, &sse.Event{Data: []byte("[DONE]")}) // 0xe09a35-0xe09ac0
			_ = httpRes + "[DONE]"                                     // 死拼接（0xe09ae3 concatstring2 结果零装载——披露）
			time.Sleep(100 * time.Millisecond)                         // 0xe09aed
			log.NewLogger(c).Info("completions response:", replyRst)   // hdr[1] 双参（0xe09b02/0xe09b30）
			return
		}
		// —— S8 非 message 事件缓冲（0xe07696 CALL 0xe25f60）——
		newBufferData, appendErr := s.appendBufferData(c, ev, bufferData)
		bufferData = newBufferData
		if appendErr != nil { // —— S8e 缓冲错误出口（0xe07f21 区）——
			if !util.ContextIsNil(c) { // 0xe07f21 ContextIsNil→0xe07f62 tokens #1
				s.getCompletionTokens(c, params.Model, replyAndReasoningContent)
			}
			var inputMessage json.RawMessage // ParamMessageOuter 三读+Valid 门（0xe07f96-0xe08072；双读直证）
			if pm := intid.ParamMessageOuterString(c); len(pm) != 0 {
				if json.Valid([]byte(pm)) {
					inputMessage = json.RawMessage(pm)
				}
			}
			if !util.ContextIsNil(c) { // 0xe07fa6 二次 ContextIsNil→0xe07fe7 tokens #2（asm 双 CALL 直证）
				s.getCompletionTokens(c, params.Model, replyAndReasoningContent)
			}
			var datasets json.RawMessage
			if ds := intid.ResponseDatasetsInfoString(c); len(ds) != 0 {
				datasets = json.RawMessage(ds)
			}
			created := intid.CreatedInt(c)       // 0xe080fa
			id := intid.RequestIdString(c)       // 0xe08117
			model := intid.RequestModelString(c) // 0xe08140
			pt1 := intid.PromptTokensInt(c)      // 0xe08165-0xe08220 五元七读
			ct1 := intid.CompletionTokensInt(c)
			pt2 := intid.PromptTokensInt(c)
			ct2 := intid.CompletionTokensInt(c)
			ph1 := intid.PromptCacheHitTokensInt(c)
			pt3 := intid.PromptTokensInt(c)
			ph2 := intid.PromptCacheHitTokensInt(c)
			response := openai_model_entity.OpenaiResponse{
				Choices: []openai_model_entity.OpenaiResponseChoices{{
					Delta: openai_model_entity.OpenaiMessage{Content: "解题过程出现错误，请重新生成。"}, // 45B@0x1125680（0xe082da LEA 0x1af3fd0；无 FinishReason——模板槽直证）
				}},
				Created: created,
				Id:      id,
				Model:   model,
				Usage: &openai_model_entity.OpenaiNotStreamResponseUsage{
					PromptTokens:          pt1,
					CompletionTokens:      ct1,
					TotalTokens:           pt2 + ct2,
					PromptCacheHitTokens:  ph1,
					PromptCacheMissTokens: pt3 - ph2,
				},
				Messages: inputMessage,
				Context:  datasets,
			}
			replyRst += "解题过程出现错误，请重新生成。"                 // 0xe083xx concat→f48/b70
			tmp, _ := json.Marshal(response)              // 0xe08405
			s.es.Publish(streamId, &sse.Event{Data: tmp}) // 0xe0848f
			httpRes += string(tmp)                        // 真拼接（0xe084xx→e10/ab8）
			if !util.ContextIsNil(c) {
				c.Set("status", strconv.FormatInt(0, 10))
				c.Set("reply", reply)
				c.Set("reply_rst", replyRst)
				c.Set("reasoning_content", reasoningContent)
				c.Set("http_res", httpRes)
				log.NewLogger(c).Info(s.getCompletionTraceLogData(c)) // 0xe085xx-0xe08648
			}
			s.es.Publish(streamId, &sse.Event{Data: []byte("[DONE]")}) // 0xe0874c
			time.Sleep(100 * time.Millisecond)                         // 0xe08756
			log.NewLogger(c).Info("completions response:", replyRst)   // hdr[1] 双参（0xe08799 区）
			return
		}
		// —— S9 冲刷门（0xe07700-0xe07729；inToolCallMode==true 整段跳过）——
		if !inToolCallMode {
			if len(bufferData) <= 20 && (*params.ContentFilter || len(bufferData) <= 1) { // CMP 0x14 JG 发布 / CMP byte [0x12f0] / CMP 1 JG 发布
				// 仅累积不发布（含 len==0 短路——asm 0xe07719 TEST RBX JZ 直通）
			} else if len(bufferData) > 0 { // —— S10 逐段发布（0xe0777d LAB）——
				response := new(openai_model_entity.OpenaiResponse)
				json.Unmarshal(bufferData[0].Data, response)               // 0xe077aa MOV R8,[RDX] 首元素（头注勘误：非 [len-1]）
				replyRst += util.String(response.Choices[0].Delta.Content) // 0xe07861 LAB 展平（Choices[0] 边界=JBE panicIndex 守卫面）
				if modelFirstWordFlag {
					var inputMessage json.RawMessage // 0xe078e0-0xe080cd 输入面组装（三读+Valid 门）
					if pm := intid.ParamMessageOuterString(c); len(pm) != 0 {
						if json.Valid([]byte(pm)) {
							inputMessage = json.RawMessage(pm)
						}
					}
					var datasets json.RawMessage
					if ds := intid.ResponseDatasetsInfoString(c); len(ds) != 0 {
						datasets = json.RawMessage(ds)
					}
					pt1 := intid.PromptTokensInt(c) // 5 读（0xe079xx-0xe07axx：PT/PT/PH/PT/PH）
					pt2 := intid.PromptTokensInt(c)
					ph1 := intid.PromptCacheHitTokensInt(c)
					pt3 := intid.PromptTokensInt(c)
					ph2 := intid.PromptCacheHitTokensInt(c)
					response.Usage = &openai_model_entity.OpenaiNotStreamResponseUsage{ // 0xe07a2d-0xe07a7a（CompletionTokens 槽常量 1）
						PromptTokens:          pt1,
						CompletionTokens:      1,       // MOV [RAX],0x1
						TotalTokens:           pt2 + 1, // INC RCX
						PromptCacheHitTokens:  ph1,
						PromptCacheMissTokens: pt3 - ph2,
					}
					response.Messages = inputMessage                                                                                                                  // +0x58
					response.Context = datasets                                                                                                                       // +0x70
					c.Set("interface_first_word_cost", time.Since(intid.InitTime(c)).Milliseconds())                                                                  // 0xe07b?? 区（convT64 0xe07c03）
					c.Set("output_delay_cost", time.Since(modelFirstWordTime).Milliseconds())                                                                         // 0xe07c54
					prometheus.Wrapper.LatencyLog(prometheus.LatencyRecord{Time: time.Since(intid.InitTime(c)), Module: "Completion First Res", Method: apikeyShort}) // 0xe07dba（20B 名@0x1103cc8；Api 零值）
					for i := 0; i < 300; i++ {                                                                                                                        // 首字 wait 环（0xe087fa-0xe08868）
						time.Sleep(10 * time.Millisecond)
						if s.es.StreamExists(streamId) {
							break
						}
					}
				}
				tmp, _ := json.Marshal(response)              // 0xe07b54
				s.es.Publish(streamId, &sse.Event{Data: tmp}) // 0xe07c?? 区 Publish
				_ = httpRes + string(tmp)                     // 死拼接（S10 尾 concatstring2 零装载——披露）
				modelFirstWordFlag = false                    // fd0._6_1_=0
				bufferData = bufferData[1:]                   // 前向弹出（ptr+8/len-1/cap-1——头注勘误）
			}
		}
	}
}
