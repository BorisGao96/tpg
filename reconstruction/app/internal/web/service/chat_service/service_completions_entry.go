// Reconstruction of app/internal/web/service/chat_service — service_completions_entry.go
// — MOD-033（P07-B40 W8A：chat_service 入口与评测分发族 11 函数）。
//
// 本文件面（源位 = DWARF decl_line，原文件均属 service_completions.go）：
//
//	Completions            FUNC-0xdf5580 :176  325 指令
//	reportToolCallMessages FUNC-0xdf5d00 :236  205 指令
//	  .func1               FUNC-0xdf6140 :258   78 指令（goroutine 上报体）
//	  .func1.1             FUNC-0xe2ab60 :259   53 指令（recover defer）
//	GetChatPrompt          FUNC-0xdf62a0 :274  242 指令
//	CompletionsEvaluate    FUNC-0xdf6760 :427  447 指令
//	  .func1               FUNC-0xdf7140 :468  379 指令
//	  .func1.1             FUNC-0xe2aa40 :469   53 指令
//	CompletionsEval        FUNC-0xdf7a00 :529  407 指令
//	  .func1               FUNC-0xdf82c0 :560  385 指令
//	  .func1.1             FUNC-0xe2a920 :561   53 指令
//
// 语义依据：analysis/function_reports/FUNC-0x*/五件套 + ELF 常量直读（本批逐字面复核，
// VA→文件偏移映射见各函数行注）。报告面勘误（本批以 asm 裁定，不改报告文件）：
//
//  1. FUNC-0xdf6140 报告伪代码将 ReportAgentBehavior 记为 5 实参
//     (c, payload, abilityList, "POST_TOOL", postTool)——asm 0xdf61ab-0xdf61c9 实参面为
//     寄存器 (c,RDI/RSI/R8=payload,"POST_TOOL"@0x10f6ff5/9)+栈 3 字（abilityList）共
//     4 实参，postTool（闭包 +0x50）仅在返回后回填（0xdf61e5-0xdf6269），未进调用。
//  2. FUNC-0xdf6760 报告伪代码在 envErr 错误信封外套 `if !util.ContextIsNil(c)` 门——
//     本函数全文 0 次调用 0xd174c0（grep 直证）；仅 func1 错误路径有门（0xdf786b）。
//  3. FUNC-0xdf82c0 报告语义第 3 条「safe_model 同 getModelRedirect(c,"zhinao")」——
//     Eval 侧常量为 0x1112a14/31B "360gpt-turbo-32k-responsibility"（0xdf8965/0xdf896c
//     ESI=0x1f，ELF 逐字直读），非 Evaluate 侧 "zhinao"（0x10f2950/6B）。
//  4. FUNC-0xdf7140 报告未决 2 落定：param+0xc0 = CompletionsEvaluateParam.ContentFilter
//     （缺省补齐写槽 0xdf687f 与 func1 审计门 0xdf71ce 同偏移互证）。
//
// §12 注记：本文件不含凭据/内网地址。
package chat_service

import (
	"encoding/json"
	"errors"
	"fmt"
	"runtime/debug"
	"strconv"
	"strings"

	"app/internal/pkg/config"
	"app/internal/pkg/intid"
	"app/internal/pkg/kafka_reporter"
	"app/internal/pkg/log"
	"app/internal/pkg/util"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/repository/api_repo/sensitive_word_repo"
	"app/internal/web/service/chat_service/entity"

	"app/pkg/r3labs/sse"
	"go.uber.org/zap"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// agentToolsReportPayload — tools kafka 上报载荷（goresym Types VA 0xfee6a0 Struct，
// Reconstructed 全量直证：字段名/json tag/字段序；指针形态 0xf159e0 *chat_service.
// agentToolsReportPayload）。消费点：Completions @0xdf579a convT(0xfee6a0) Marshal 装箱 +
// FUNC-0xdf4ac0 buildPlatformURL（agent_tools_report.go 头注）。
type agentToolsReportPayload struct {
	Tools       interface{} `json:"tools"`
	PlatformURL string      `json:"platform_url"`
}

// evalRecover — func1.1 recover defer 共享体（FUNC-0xe2ab60/0xe2aa40/0xe2a920 三份
// 53 指令体逐指令同构：gorecover→zap.S→debug.Stack→SugaredLogger.log EBX=2(Error 级别)
// + fmtArgs 3 元 ["panic recover. err:"（0x1af1c60 箱→0x1101ff9/19B，R5U P1 整改：首元
// 为变参首实参非模板串——两实参形态系把级别参数误读为实参）, recover 值, string(stack)]；
// asm 三体仅 morestack/槽位差——源码级折叠为包级闭包，三 goroutine defer 各自实例化，
// 行为逐坐标等价）。调用方 func1 出口直呼形态 = Go open-coded defer 返回点内联
// （0xdf6272/0xdf77c6/0xdf84c0 族）。
func evalRecover() {
	if err := recover(); err != nil { // TEST tab @0xe2ab8a
		zap.S().Error("panic recover. err:", err, string(debug.Stack())) // zap.S 0xad1580 + Stack 0xab4100 + log 3 元 args @0xe2abfa-0xe2ac3d
	}
}

// Reconstruction of FUNC-0xdf5580 (P06-B13) — evidence: analysis.md (E1/E2/E5); R-state: R06
// service_completions.go:176。MOD-033 对话入口（325 指令；itab 0x1b00c48 fun[0]，B1 控制器
// 0xea3c0d 接口分派）。缺省指针填充 4×newobject（bool×3 @0xdf55c9/0xdf5600/0xdf563a +
// float64 @0xdf5674，FallbackThreshold 常量 1.0 @0x1af0e78 ELF 直读）→ content_filter_azure
// 入上下文（键 20B @0x110350c）→ tools kafka 上报（len 门 @0xdf56xx→c.Request fun[37]→
// buildPlatformURL→agentToolsReportPayload 装箱→Marshal→err 门→ReportAgentTools 0xdf1720）
// → reportToolCallMessages → 参数深拷贝 + trimMessagesImgBase64 → 日志/上下文注入（原始
// 未 trim paramJson 入 Info；params/messages/messages_outer 同值双键 6B/8B/14B @0x10f251e/
// 0x10f568f/0x10fbddf；user/trace_id 4B/8B；is_content_filter 17B/is_stream 9B @0x10ffbd7/
// 0x10f6fda）→ 344B duffcopy 0x47461a 后按 *Stream 分派 NotStream(0xe108e0)/Stream(0xe048e0)。
func (s *service) Completions(c gin_core.Context, param CompletionsParam) (json.RawMessage, error, int) {
	if param.Stream == nil {
		param.Stream = new(bool) // 0xdf55c9；缺省 false
	}
	if param.ContentFilter == nil {
		v := true
		param.ContentFilter = &v // 0xdf5600；缺省 true（0xdf56xx 静态装箱）
	}
	if param.ContentFilterAzure == nil {
		v := true
		param.ContentFilterAzure = &v // 0xdf563a；缺省 true
	}
	if param.FallbackThreshold == nil {
		v := 1.0
		param.FallbackThreshold = &v // 0xdf5674；1.0 @0x1af0e78
	}
	if param.ContentFilterAzure != nil { // 0xdf56ad TEST RDX 门
		c.Set("content_filter_azure", *param.ContentFilterAzure) // 0xdf56e0；bool eface 0xf3a500
	}
	if len(param.Tools) != 0 { // 0xdf56xx len 门
		req := c.Request() // fun[37]@0x140 @0xdf5714
		url := buildPlatformURL(req)
		payload := agentToolsReportPayload{Tools: param.Tools, PlatformURL: url} // convTslice 0x40fdc0 @0xdf574c + convT @0xdf57a9
		if b, err := json.Marshal(payload); err == nil {                         // 0xdf57b8；err RDI 门 @0xdf57c0
			kafka_reporter.ReportAgentTools(b) // 0xdf57c5
		}
	}
	s.reportToolCallMessages(c, param.Messages) // 0xdf57fa

	paramJson, _ := json.Marshal(param) // 0xdf5820（原始，未 trim）
	tmpParam := new(CompletionsParam)   // 0xdf5844
	_ = json.Unmarshal(paramJson, tmpParam)
	tmpParam.Messages = trimMessagesImgBase64(tmpParam.Messages) // 0xe1e9a0 @0xdf588c
	paramTmpJson, _ := json.Marshal(tmpParam)                    // 0xdf58d7
	messagesTmpJson, _ := json.Marshal(tmpParam.Messages)        // 0xf286a0 @0xdf5915

	var userVal string
	if param.User != nil { // 0xdf5932 TEST RCX
		userVal = *param.User
	}
	log.NewLogger(c).Info("completions request params:", string(paramJson)) // 头 0x1af3df0→27B @0x110d011；两实参 EDI=2 @0xdf59ee
	c.Set("params", string(paramTmpJson))                                   // 0xdf5a3c
	c.Set("messages", string(messagesTmpJson))                              // 0xdf5a87
	c.Set("messages_outer", string(messagesTmpJson))                        // 0xdf5ad7（同值双键）
	c.Set("user", userVal)                                                  // 0xdf5b1b
	c.Set("trace_id", param.TraceId)                                        // 0xdf5b60
	if param.ContentFilter != nil {
		c.Set("is_content_filter", *param.ContentFilter) // 0xdf5ba8
	}
	if param.Stream != nil {
		c.Set("is_stream", *param.Stream) // 0xdf5bf0
	}

	if !*param.Stream { // 0xdf5c8a TEST
		return s.doProcessQuestionNotStream(c, param) // 0xdf5cab
	}
	return s.doProcessQuestionStream(c, param) // 0xdf5c4b（344B duffcopy 0x47461a 按值传）
}

// Reconstruction of FUNC-0xdf5d00 (P06-B13) — evidence: analysis.md (E2/E5); R-state: R06
// service_completions.go:236。tools 上报装配（205 指令；Completions 0xdf57fa 唯一入边）：
// 倒序扫 messages[+0x00/+0x08]=Role（len==4 + dword 0x6c6f6f74 "tool" @0xdf5d58），取末个
// tool 下标；<1 直接返回（0xdf5d6e TEST/JLE）；否则 payload=messages[lastToolIdx-1:
// lastToolIdx+1:len]（len2/cap=len-idx+1 直证 0xdf5dd2-0xdf5df8；panicSliceAcap/B 守卫
// 0xdf60e2/0xdf60ed）；ContextIsNil 门内 Set("behavior_post_tool", postTool)（键 18B
// @0x1100a35，值型 0xf160e0=*TraceStruct，fun[43] @0xdf5e89）；能力表 = 包级缺省
// 0x2246980/88/90 三字（=defaultBehaviorAuditAbility），IsPrivateBool(0xd1a0a0) 真时
// GetCnf(0xd17160) + cfg.BehaviorAuditAbility len 门（0xdf5f78-0xdf5f97 槽位 0x3b0/0x3b8/
// 0x3c0，len==0 回缺省）→ go func1（funcval 0x10614a0 闭包 {s,c,payload,abilityList,
// postTool} @0xdf5fc4-0xdf60c7，newproc 0x448540 @0xdf60cb）。
func (s *service) reportToolCallMessages(c gin_core.Context, messages []openai_model_entity.Message) {
	lastToolIdx := -1 // 0xdf5d64 缺省 -1
	for i := len(messages) - 1; i >= 0; i-- {
		if messages[i].Role == "tool" { // len 4 + 0x6c6f6f74 @0xdf5d52-0xdf5d58
			lastToolIdx = i
			break // 0xdf5d62
		}
	}
	if lastToolIdx < 1 { // 0xdf5d6b TEST/JLE：需存在 tool 前一条消息
		return
	}
	payload := messages[lastToolIdx-1 : lastToolIdx+1 : len(messages)] // len2 @0xdf5dd2 / cap=len-idx+1 @0xdf5df0
	postTool := &entity.BehaviorSecurityItemTraceStruct{               // newobject(0x1056920) @0xdf5dcd
		Payload: payload, // +0x40 三字
	}
	if !util.ContextIsNil(c) { // 0xd174c0 @0xdf5e4e
		c.Set("behavior_post_tool", postTool) // fun[43] @0xdf5e89；键 18B @0x1100a35
	}
	abilityList := defaultBehaviorAuditAbility // 0x2246980 三字 @0xdf5e8c-0xdf5eb1
	if intid.IsPrivateBool(c) {                // 0xd1a0a0 @0xdf5ec9
		if cfg, err := config.GetCnf(); err == nil { // 0xd17160 @0xdf5f13；err 门 0xdf5f59
			if len(cfg.BehaviorAuditAbility) != 0 { // len 槽 0x3b8 TEST @0xdf5f80
				abilityList = cfg.BehaviorAuditAbility // 0x3b0/0x3b8/0x3c0 三字
			}
		}
	}
	go func() { // 闭包 {F=0xdf6140; s,c,payload,abilityList,postTool} @0xdf5fc4-0xdf60c7；newproc @0xdf60cb
		defer evalRecover() // func1.1 FUNC-0xe2ab60（出口直呼 0xdf6272）

		behaviorResp, behaviorErr := s.admManageApi.ReportAgentBehavior(c, payload, "POST_TOOL", abilityList) // fun[5] [tab+0x40] @0xdf61a7；"POST_TOOL" 9B @0x10f6ff5；abilityList 栈传 @0xdf61ab-0xdf61b4
		if behaviorErr == nil && behaviorResp != nil {                                                        // 双门 0xdf61cb/0xdf61d4
			postTool.Action = behaviorResp.Data.Action           // [Data+0x28/0x20]→[postTool+0x00]
			postTool.HitInfo = behaviorResp.Data.Reason          // [Data+0x48/0x40]→[postTool+0x10]
			postTool.RiskType = behaviorResp.Data.RiskType       // [Data+0x58 三字]→[postTool+0x20]
			postTool.RiskLevel = behaviorResp.Data.RiskLevelCode // [Data+0x78]→[postTool+0x38]
		}
	}()
}

// Reconstruction of FUNC-0xdf62a0 (P06-B13) — evidence: analysis.md (E1/E2/E5); R-state: R06
// service_completions.go:274。搜索结果拼 prompt（242 指令；导出方法，接口/方法值分派）：
// searchRepo.GetResult(c, query, []string{})（fun[0] [tab+0x18] @0xdf62eb；第三实参静态
// zerobase 0x2298dc0 空 []string 头 0xdf62de）→ err 门返回透传；空结果 → errors.New(
// "reply search result empty" 25B @0x110a431) + 0x278b=10123（0xdf6376）；逐条
// fmt.Sprintf("[%d] \"%s\"\nURL: %s\n\n"(19B @0x110278b), i+1, Content(+0x10), Url(+0x00))
// ——i+1 由循环计数先 INC 直证（0xdf642b-0xdf6433 convT64）；Join(sep="") 装箱 "%s"
// Sprintf（2B @0x10e9058），len>3000（0xbb8）丢尾重拼（0xdf65d9 JG）；单条仍超 3000 时
// searchRst[0].Content 截断 content[:len-(len(rst)-3000)]（panicSliceAlen 0x4740a0
// @0xdf671a）以索引常量 1（@0x1aed8b8 ELF 直读 =1）重拼，外层 "%s" Sprintf 再包一层
// （死包装照录 0xdf66c0）。
func (s *service) GetChatPrompt(c gin_core.Context, query string) (string, error, int) {
	searchRst, err, errCode := s.searchRepo.GetResult(c, query, []string{}) // 0xdf62eb（[]string{} → zerobase 0x2298dc0）
	if err != nil {                                                         // 0xdf62ed TEST
		return "", err, errCode // 0xdf6386-0xdf639b
	}
	if len(searchRst) == 0 { // 0xdf62f6 TEST RBX
		return "", errors.New("reply search result empty"), 10123 // 0xdf6318-0xdf637b；0x278b=10123
	}
	joinRst := []string{}
	for i, r := range searchRst {
		joinRst = append(joinRst, fmt.Sprintf("[%d] \"%s\"\nURL: %s\n\n", i+1, r.Content, r.Url)) // 0x110278b 19B；i+1 @0xdf642b；Content +0x10 / Url +0x00
	}
	rst := ""
	for len(joinRst) > 0 {
		rst = fmt.Sprintf("%s", strings.Join(joinRst, "")) // Join 0x511f40 sep="" @0xdf6587；"%s" 2B @0x10e9058
		if len(rst) <= 3000 {                              // 0xbb8 @0xdf65d2/JG 0xdf65d9
			break
		}
		joinRst = joinRst[:len(joinRst)-1] // 0xdf6550 丢尾重拼
	}
	if len(rst) > 3000 { // 0xdf65ea/JLE 0xdf65f0
		content := searchRst[0].Content
		cut := content[:len(content)-(len(rst)-3000)]                                              // 0xdf65fa-0xdf6607；panicSliceAlen 0x4740a0 @0xdf671a
		rst = fmt.Sprintf("%s", fmt.Sprintf("[%d] \"%s\"\nURL: %s\n\n", 1, cut, searchRst[0].Url)) // 索引常量 1 @0x1aed8b8；外层 "%s" 死包装 0xdf66c0
	}
	return rst, nil, 0 // 0xdf66ff-0xdf6713
}

// streamEnvFail — CompletionsEvaluate/CompletionsEval 入口双失败块共享出口（asm 两镜像块
// 逐指令同构：Evaluate 0xdf6dac-0xdf6e96 起 / Eval 0xdf7f5c-0xdf80b4 与 0xdf80e6-0xdf8186
// 起——与 streamInitFail（FUNC-0xe06ec0 折叠先例）同键同值：status=FormatInt(errCode)、
// http_code=500（静态装箱 @0x1af1148 ELF 直读 {0x1f4,0x1ad}）、reply_rst=
// string(getErrorEventDataFromErrCode(errCode))（0xe18fe0）+ Info(getCompletionTraceLogData)；
// 无 ContextIsNil 门（0xd174c0 全文 0 次——报告面 envErr 门为勘误 2）。源码级折叠为单函数，
// 行为逐坐标等价。
func (s *service) streamEnvFail(c gin_core.Context, errCode int, err error) {
	c.Set("status", strconv.FormatInt(int64(errCode), 10))            // FormatInt 0x48d160 @0xdf6dcc
	c.Set("http_code", 500)                                           // int eface {0xf3a640, 0x1af1148} @0xdf6e23-0xdf6e31
	c.Set("reply_rst", string(getErrorEventDataFromErrCode(errCode))) // 0xe18fe0 @0xdf6e40 + slicebytetostring @0xdf6e4d
	log.NewLogger(c).Info(s.getCompletionTraceLogData(c))             // NewLogger 0xd1b960 @0xdf6e96；getCompletionTraceLogData 0xe19380
}

// Reconstruction of FUNC-0xdf6760 (P06-B13) — evidence: analysis.md (E1/E2/E5); R-state: R06
// service_completions.go:427。Evaluate 分发入口（447 指令；itab fun[2]，控制器 0xea4200
// 接口分派）。p=new(param)+duffcopy 0x47468a → 三缺省补齐（Stream@+0x68 缺省 false /
// ContentFilter@+0xc0 true / ContentFilterAzure@+0xc8 true，0xdf67fa-0xdf68d0）→
// Set("content_filter_azure") → Marshal(*p)/Marshal(p.Messages)（0x10b6720/0xf2ca80）→
// Info("completions evaluate request params:" 36B @0x1af3e00→0x111a2dc) → Set params/
// messages → p.Model="360GPT_S2_V9"（12B @0x10f9d89，无条件覆写 0xdf6adc-0xdf6aff，在
// Set 之后=日志与 params 键保持请求原值）→ !*Stream 直通 doProcessQuestionNotStreamForEvaluate
// （0xe12300 @0xdf70eb）→ 流式：getStreamId(0xdf8b60)/setStreamParams(0xdf8d40) 双失败门
// → go func1（funcval 0x104e8c0 {c,param,s,streamId} @0xdf6b71-0xdf6c19）→ w=ResponseWriter
// （fun[42] 两次调用 0xdf6c3c/0xdf6d19——源码双表达式直证）→ Header().Set(
// "X-Accel-Buffering" 17B @0x10ffc2c,"no" 2B @0x10e9162) → es.ServeHTTP（0xd2f980）→
// 恒 (nil,nil,0)（0xdf6d94-0xdf6da0 全零）。
func (s *service) CompletionsEvaluate(c gin_core.Context, param CompletionsEvaluateParam) (json.RawMessage, error, int) {
	p := new(CompletionsEvaluateParam) // 0xdf67a0；*p=param duffcopy 0x47468a @0xdf67ea
	*p = param
	if p.Stream == nil {
		p.Stream = new(bool) // 0xdf6801；缺省 false（+0x68 @0xdf6831）
	}
	if p.ContentFilter == nil {
		v := true
		p.ContentFilter = &v // 0xdf6849；缺省 true（+0xc0 @0xdf687f）
	}
	if p.ContentFilterAzure == nil {
		v := true
		p.ContentFilterAzure = &v // 0xdf689a；缺省 true（+0xc8 @0xdf68d0）
	}
	c.Set("content_filter_azure", *p.ContentFilterAzure)                             // fun[43] @0xdf6920
	paramJson, _ := json.Marshal(*p)                                                 // 0xdf6944
	messageJson, _ := json.Marshal(p.Messages)                                       // []MessageForEvaluate 0xf2ca80 @0xdf6985
	log.NewLogger(c).Info("completions evaluate request params:", string(paramJson)) // 头 0x1af3e00→36B；EDI=2 @0xdf6a34
	c.Set("params", string(paramJson))                                               // 0xdf6a82
	c.Set("messages", string(messageJson))                                           // 0xdf6ad2
	p.Model = "360GPT_S2_V9"                                                         // 12B @0x10f9d89 @0xdf6adc-0xdf6aff（Set 后覆写）

	if !*p.Stream {
		return s.doProcessQuestionNotStreamForEvaluate(c, *p) // 0xe12300 @0xdf70eb（rel32 自证）
	}
	streamId, err, errCode := s.getStreamId(c) // 0xdf8b60 @0xdf6b27；err 门 0xdf6b2c
	if err != nil {
		s.streamEnvFail(c, errCode, err)
		return nil, err, errCode
	}
	if _, err, errCode = s.setStreamParams(c, streamId); err != nil { // 0xdf8d40 @0xdf6b63；string 返回弃
		s.streamEnvFail(c, errCode, err)
		return nil, err, errCode
	}
	go func() { // 闭包 {F=0xdf7140; c,param,s,streamId} @0xdf6b71-0xdf6c19；newproc @0xdf6c20
		defer evalRecover() // func1.1 FUNC-0xe2aa40（出口直呼 0xdf77c6/0xdf736d/0xdf79c3）

		audit := contentAuditEnabledForContext(c, *p.ContentFilter) // 0xdf5440 @0xdf71d9；*ptr@[param+0xc0] 0xdf71ce
		if audit {
			sendTypeMap := map[string]string{"USER": "user", "BOT": "system"}        // 键 4B@0x10ea54f/3B@0x10e994c，值 4B@0x10ea553/6B@0x10f2512（0xdf726a/0xdf72b2）
			messsages := make([]openai_model_entity.Message, 0, len(param.Messages)) // elem 0x1068120
			for _, m := range param.Messages {
				messsages = append(messsages, openai_model_entity.Message{ // MessageForEvaluate→Message 换型
					Role:    sendTypeMap[m.SenderType], // mapaccess1 缺键 ""
					Content: m.Text,
				})
			}
			hitAction, _, err, errCode := s.processSensitiveQuestionNew(c, messsages) // 0xe1ffe0 @0xdf756e
			if err != nil {
				if !util.ContextIsNil(c) { // 0xd174c0 @0xdf786b（唯一门——入口 envErr 无门，勘误 2）
					c.Set("status", strconv.Itoa(errCode))                            // FormatInt 0x48d160 @0xdf7885
					c.Set("http_code", 500)                                           // 静态装箱 @0x1af1148
					c.Set("reply_rst", string(getErrorEventDataFromErrCode(errCode))) // 0xe18fe0
					log.NewLogger(c).Info(s.getCompletionTraceLogData(c))             // 0xe19380
				}
				return // SSE 无事件
			}
			if hitAction == "reject" { // 6B
				created := intid.CreatedInt(c)                               // 0xd187e0 @0xdf75b6 → 存 [RSP+0x160]
				reqId := intid.RequestIdString(c)                            // 0xd17720 @0xdf75d3 → 存 [RSP+0x1b8]/[0x158]
				reply := sensitive_word_repo.GetRandomSensitiveAnswerReply() // 0xd47640 @0xdf75e8
				resp := openai_model_entity.OpenaiResponse{                  // 栈 160B @0xdf7613 duffzero；Created/Id/Model 槽位 0xdf763b-0xdf7663
					Choices: []openai_model_entity.OpenaiResponseChoices{{
						Delta:        openai_model_entity.OpenaiMessage{Content: reply}, // newobject 0xf5c020 @0xdf7672
						FinishReason: "content_filter",                                  // 14B @0x10fbd8b @0xdf76e1
					}},
					Created: created,
					Id:      reqId,
					Model:   p.Model,
				}
				respJson, _ := json.Marshal(resp)                  // 0x10978a0 @0xdf772f
				s.es.Publish(streamId, &sse.Event{Data: respJson}) // 0xd30ee0 @0xdf77b9
				return                                             // 短路：不落模型管线
			}
			if hitAction == "safe_model" { // 10B
				p.Model, _, _ = s.getModelRedirect(c, "zhinao") // 0xe16060 @0xdf7815；"zhinao" 6B @0x10f2950；err/code 弃（0xdf782f 直写 p.Model）
			}
		}
		s.doProcessQuestionForEvaluate(c, streamId, *p) // 0xdf9040 @0xdf7360 唯一调用点（R5U 裁定：报告 0xdf7951 落 log.NewLogger 指令中段非指令边界——勘误）
	}()
	w := c.ResponseWriter()                         // fun[42] @0xdf6c3c
	w.Header().Set("X-Accel-Buffering", "no")       // Canonical 0x741300 @0xdf6c60；"no" 2B @0x10e9162
	s.es.ServeHTTP(c.ResponseWriter(), c.Request()) // convI2I 0x40fe80 @0xdf6d6f；ServeHTTP 0xd2f980 @0xdf6d8f
	return nil, nil, 0                              // 恒 200 信封：HTTP 体交 SSE 0xdf6d94-0xdf6da0
}

// Reconstruction of FUNC-0xdf7140 (P06-B13) — evidence: analysis.md (E1/E2/E5); R-state: R06
// 见 CompletionsEvaluate 内联闭包（deferBits@[RSP+0xff] 入口置 1 0xdf71c6；defer func1.1
// 三出口直呼 0xdf736d/0xdf77c6/0xdf79c3）。审计门第二参 *param.ContentFilter（+0xc0，
// 0xdf71ce——勘误 4 落定）。

// Reconstruction of FUNC-0xdf7a00 (P06-B13) — evidence: analysis.md (E1/E2/E5); R-state: R06
// service_completions.go:529。Eval 分发入口（407 指令；itab fun[1]，控制器 0xea4780/0xea4800
// 接口分派）。与 CompletionsEvaluate 同构，差异逐条（asm 对位）：参数 CompletionsEvalParam
// （两缺省补齐 Stream@+0x28/ContentFilter@+0x38，0xdf7ab6/0xdf7af1）；无 Model 覆写（asm
// 无 0x10f9d89 引用）；无 content_filter_azure Set；Info 消息 "completions eval request
// params:"（32B 头 0x1af3e10→0x1114045）；messages Marshal 目标 p.Dialogue（[]Message）；
// 非流式直通 doProcessQuestionNotStreamForEval（0xe13ac0 @0xdf8288）；流式闭包 F=0xdf82c0
// （funcval 0x104e7e0 @0xdf7d36-0xdf7de4）；错误信封两镜像块走 streamEnvFail。
func (s *service) CompletionsEval(c gin_core.Context, param CompletionsEvalParam) (json.RawMessage, error, int) {
	p := new(CompletionsEvalParam) // 0xdf7a44；duffcopy
	*p = param
	if p.Stream == nil {
		p.Stream = new(bool) // 0xdf7ab6；缺省 false
	}
	if p.ContentFilter == nil {
		v := true
		p.ContentFilter = &v // 0xdf7af1；缺省 true
	}
	paramJson, _ := json.Marshal(*p)                                             // 0xdf7b40
	messageJson, _ := json.Marshal(p.Dialogue)                                   // []Message @0xdf7b80
	log.NewLogger(c).Info("completions eval request params:", string(paramJson)) // 头 0x1af3e10→32B；EDI=2 @0xdf7c27
	c.Set("params", string(paramJson))                                           // 0xdf7c77
	c.Set("messages", string(messageJson))                                       // 0xdf7cc0

	if !*p.Stream {
		return s.doProcessQuestionNotStreamForEval(c, *p) // 0xe13ac0 @0xdf8288（rel32 自证）
	}
	streamId, err, errCode := s.getStreamId(c) // 0xdf8b60 @0xdf7cef
	if err != nil {
		s.streamEnvFail(c, errCode, err)
		return nil, err, errCode
	}
	if _, err, errCode = s.setStreamParams(c, streamId); err != nil { // 0xdf8d40 @0xdf7d28
		s.streamEnvFail(c, errCode, err)
		return nil, err, errCode
	}
	go func() { // 闭包 {F=0xdf82c0; c,param,s,streamId} @0xdf7d36-0xdf7de4；newproc @0xdf7de4
		defer evalRecover() // func1.1 FUNC-0xe2a920（出口直呼 0xdf84c0/0xdf8920/0xdf8b20）

		audit := contentAuditEnabledForContext(c, *p.ContentFilter) // 0xdf8345 MOV R9,[RSI+0x38]；CALL 0xdf5440 @0xdf834d
		if audit {
			sendTypeMap := map[string]string{"user": "user", "model": "system"} // 键 "user" 4B@0x10ea553/"model" 5B@0x10eeec2，值 "user"/"system"（0xdf83cb/0xdf8412）——与 Evaluate 族键词表差集
			messsages := make([]openai_model_entity.Message, 0, len(p.Dialogue))
			for _, m := range p.Dialogue {
				messsages = append(messsages, openai_model_entity.Message{ // 元素本为 Message（112B stride 直证）
					Role:    sendTypeMap[m.Role],
					Content: m.Content,
				})
			}
			hitAction, _, err, errCode := s.processSensitiveQuestionNew(c, messsages) // 0xe1ffe0 @0xdf86c8
			if err != nil {
				if !util.ContextIsNil(c) { // 0xd174c0 @0xdf89ca
					c.Set("status", strconv.Itoa(errCode))
					c.Set("http_code", 500)
					c.Set("reply_rst", string(getErrorEventDataFromErrCode(errCode)))
					log.NewLogger(c).Info(s.getCompletionTraceLogData(c))
				}
				return
			}
			if hitAction == "reject" {
				created := intid.CreatedInt(c)                               // 0xd187e0 @0xdf8716 → 存 [RSP+0x160]
				reqId := intid.RequestIdString(c)                            // 0xd17720 @0xdf8733 → 存 [RSP+0x1b8]/[0x158]
				reply := sensitive_word_repo.GetRandomSensitiveAnswerReply() // 0xd47640 @0xdf8748
				resp := openai_model_entity.OpenaiResponse{
					Choices: []openai_model_entity.OpenaiResponseChoices{{
						Delta:        openai_model_entity.OpenaiMessage{Content: reply}, // newobject 0xf5c020 @0xdf87cb
						FinishReason: "content_filter",                                  // @0x10fbd8b @0xdf8841
					}},
					Created: created,
					Id:      reqId,
					Model:   p.Model,
				}
				respJson, _ := json.Marshal(resp)                  // 0x10978a0 @0xdf888f
				s.es.Publish(streamId, &sse.Event{Data: respJson}) // 0xd30ee0 @0xdf8913
				return
			}
			if hitAction == "safe_model" {
				p.Model, _, _ = s.getModelRedirect(c, "360gpt-turbo-32k-responsibility") // 31B @0x1112a14 @0xdf8965-0xdf8971（勘误 3：报告记 "zhinao" 为 Evaluate 侧常量串扰）
			}
		}
		s.doProcessQuestionForEval(c, streamId, *p) // 0xdfc300 @0xdf84b4
	}()
	w := c.ResponseWriter()                         // fun[42] @0xdf7e00
	w.Header().Set("X-Accel-Buffering", "no")       // @0x10ffc2c/"no" @0x10e9162 @0xdf7e19-0xdf7e77
	s.es.ServeHTTP(c.ResponseWriter(), c.Request()) // convI2I @0xdf7f2f；ServeHTTP 0xd2f980 @0xdf7f4f
	return nil, nil, 0                              // 恒 200 信封
}

// Reconstruction of FUNC-0xdf82c0 (P06-B13) — evidence: analysis.md (E1/E2/E5); R-state: R06
// 见 CompletionsEval 内联闭包（deferBits@[RSP+0x6f] 0xdf8340；defer func1.1 三出口
// 0xdf84c0/0xdf8920/0xdf8b20）。键词表 {"user":"user","model":"system"}；审计门第二参
// *param.ContentFilter（+0x38）；safe_model 常量 "360gpt-turbo-32k-responsibility"（勘误 3）。
