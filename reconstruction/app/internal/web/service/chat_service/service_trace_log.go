// Reconstruction of app/internal/web/service/chat_service — service_trace_log.go
// 完成链路 trace 日志全景组装（巨核父函数 + 异步 safe-review 闭包族）
// — MOD-033（P07-B40 W3 实施轮，4 函数源码重建）。
//
// 语义依据（P06-B13 五件套，asm-first 逐指令复核；坐标见各函数头注/行注）：
//
//	analysis/function_reports/FUNC-0xe19380, FUNC-0xe1cf60, FUNC-0xe1cf00,
//	FUNC-0xe29840/{analysis.md,disassembly.asm,metadata.json,evidence.json,
//	pseudocode_ghidra.c}
//	+ original/app ELF 直读复核：
//	  - DWARF（readelf --debug-dump=info）：
//	    FUNC-0xe19380 DIE 0x31ecbe（decl_line 3363）——原型形参 s/c/~r0，~r0 类型
//	    0x77985=string（DIE 0x77985 str/len 16B 直证）→ 签名裁定 (s,c) 单返回 string；
//	    局部名全量（apiKeyPart:3364/qid:3368/apiKeyPartArr:3369/systemPromptTplParam:3373/
//	    userPromptTplParam:3374/promptTplParamMap:3377/promptTplParamJson:3390/promptId:3392/
//	    hostname:3397/errCode:3398/reqHeader:3399/dstIp,dstPort:3400/srcIp,srcPort:3401/
//	    ipArr:3402/contentSecurityRiskLevel:3406/traceSensitiveInput:3407/contentSecurity:3411/
//	    behaviorPreTool:3431/behaviorPostTool:3437/behaviorSecurity:3443/security:3450/
//	    traceData:3451/rst,&err:3560/apiKey:3587/cfgContent:3589/jianguanApikeyMap:3590/
//	    pingceApikeyMap:3591/safeReviewMap:3592/isJianguan:3598/isPingce:3599/name:3600/
//	    &labelType:3601/&sendGroup:3602）；func1 DIE 0x31f869（decl_line 3621，形参 val:
//	    string；局部 safeReviewContent:3630/tmpContent:3633/tmpMsg:3634/
//	    safeReviewContentJson:3641 + util.String 内联 call_line 3637/
//	    http.(*Request).Context 内联 DIE 0x44b26b call_line 3642/strings.Contains 内联
//	    DIE 0x28960f call_line 3643）；func2 DIE 0x31f803（DW_AT_trampoline=1——编译器
//	    生成 go-statement trampoline，无源级函数体）；func1.1 DIE 0x321cf7（decl_line
//	    3622，err:3623 局部 + gorecover 0x811527?→logger.S 内联 DIE 0x811527 call_line
//	    3624 + zap.(*SugaredLogger).Error 内联 DIE 0x81990c call_line 3624）；
//	  - 字符串/常量逐字节（python LE 直读）："fk"(0x6b66)/"."(0x1aeda20)/","(0x1aed9f8)/
//	    "status"/"X-Forwarded-For"/"content_security_risk_level"/"PASS"(0x53534150)/
//	    "behavior_pre_tool"/"behavior_post_tool"/21 相位与 usage 全部上下文键/
//	    "prompt_tokens"/"prompt_cache_hit_tokens"/"completion_tokens"/"total_tokens"/
//	    "messages"/"trace_id"/"user"/"2006-01-02 15:04:05"(0x1101b39)/"original_params"/
//	    "params"/"reasoning_content"/"reply"/"reply_rst"/"sensitive_*"/"current_rpm"/
//	    "current_tpm"/"freq_limit_rule*"/"infer_pod_ip"/"HOST_IP"/"Content-Type"/
//	    "interface_cost"(0x10fc23f)/"chat_completion"(0x10fce4c)/":8001"(0x10eb0d3)/
//	    "api监管"(0x10f7019)/"api评测"(0x10f7022)/"api安全审核"(0x10fd365)/
//	    "7652738368430902"(0x10fe7a8)/"7652738368454370"(0x10fe7b8)/"question"/"answer"/
//	    "Sensitive Check"/"Sensitive Reject"/"Completion Code"(0x10fce5b)/
//	    "Completion First Latency"(0x110887c)/"Completion Empty"(0x10fe198)/
//	    "context canceled"(0x10fde88)/"send robot message failed:"(0x110b9cf)/
//	    "marshal trace log data err:"(0x110c7a1)/"chat completion service trace log:"(0x1116c90)/
//	    "panic recover. err:"(0x1101ff9)/time 魔除 1e6（0x431bde82d7b634db SAR 18）/
//	    token 千分魔除（0x4189374bc6a7ef9e SAR 8）+ nm 对账（os.hostname/os.Getenv/
//	    strconv.Atoi/strconv.FormatInt/time.Now/time.Time.Sub/time.Time.Format/
//	    net.SplitHostPort/runtime.newproc/runtime.panicdivide/go-lego env.active 全局/
//	    code.codeText 全局/prometheus.Wrapper 全局）。
//
// 签名裁定（本波第一优先级，W1 前向声明 vs P06 报告主干流程冲突）：
//   - DWARF ~r0 形参（DIE 0x31ed3f，类型 0x77985=string）+ 既有消费点
//     streamInitFail 0xe06e35 call→0xe06e68 Info 消费返回串双证：原型为
//     func (s *service) getCompletionTraceLogData(c gin_core.Context) string。
//     W1 前向声明签名正确；P06 analysis.md「签名 void」表述失实，按 W2 先例在此记勘误
//     （不改 analysis/ 报告文件）。
//
// 报告面勘误/落定（本批独立证据裁定，不改 analysis/ 报告文件）：
//   - analysis.md 主干流程 void 签名（见上）。
//   - evidence entry2「api_key = …取首段」失实：asm 0xe1b052 ApiKey 字段 ← [0x6f0]/[0x2f8]
//     （截 16+剥 fk 后、点分段前值）；点分段首段写入 Qid 字段（0xe1b212 ← [0x2b0]/[0x680]）。
//   - func1 报告「form := c.RequestPostFormParams()（fun[41]）+0xe8 any 字段」误读：
//     DWARF 内联 DIE 0x44b26b（http.(*Request).Context，call_line 3642）+ asm [req+0xe8]
//     nil→(0x1b007b0,zerobase) 直证——实为 c.Request().Context()（(*Request).Context 内联：
//     r.ctx==nil → context.Background()）。SendMessage 首参 context.Context 与 robot_repo
//     Repo 接口签名逐字吻合。未决 3 随轮落定。
//   - func1.1 报告「zap.S()+s.log(Error,"",[]interface{}{stack},nil)」补全：fmtArgs 实为
//     3 元 ["panic recover. err:"(19B@0x1101ff9), recover 值, string(debug.Stack())]——
//     asm 0xe2989e-0xe298f9 装配直证；logger.S 为 go-lego pkg/logger 全局访问器（内联
//     zap.S）。
//   - prom 打点块实为 7×QpsCountLog + 1×LatencyLog（报告「×4 块」仅计 sensitive 段）：
//     0xe1bb6b/0xe1bc80/0xe1bd60/0xe1be74（sensitive 4 块）+0xe1bfa1（Completion Code）+
//     0xe1c200/0xe1c30d（Completion Empty ×2）；LatencyLog@0xe1c0cb。
//   - R5O 勘误：报告 analysis.md:11「55 直呼入边…17 个函数」实为 22 个（15 组名展开），
//     位点区间延至 0xe14d4f（归属仍全 chat_service）——交付面按精确口径「55 全 chat_service
//     内部」引用，本条补录勘误清单；21 相位块内 InterfaceCost/ModelCost 两行注坐标互换
//     已随轮对调（DB callsite 0xe1a840/0xe1a820，字段落位正确无行为影响）。
//   - R5L 规则执行记录：traceData 静态模板 0x1b16208（1336B=167 qword）python LE 全量
//     直读——非零仅 3 槽：+0x00/+0x08 LogScene="chat_completion"（{0x10fce4c,15}）、
//     +0x1b8 Sid={ptr 0x1af0e48,len 0}（空串 rodata 指针形态，语义 ""）；prom 模板
//     0x1b01868（Times=1.0/Module="Completion Code"）与 0x1b018a8（Times=1.0/
//     Module="Completion Empty"）同步直读。据此源级字面量仅 LogScene 一项非零缺省。
//
// 受控披露（不可考细节，如实标注）：
//   - 0xe19a7e 敏感 suggest 门临时：asm 先读 sensitive_suggest 与 "PASS" 比较（len4+
//     memequal）、再读 sensitive_input——门变量无 DWARF 存活名，落码以局部变量保序。
//   - isJianguan/isPingce 旗标：asm 以栈槽 OR 累计（0xe1c685/0xe1c815）——源级等价
//     `flag = flag || hit` 单调用共享形态（Index 一次求值双消费）。
//   - func1 内 ParamMessageString 双调用（0xe1d140/0xe1d180）：回退值与 Unmarshal 入参
//     各读一次——asm 双 CALL 直证，源级照录两次表达式。
//   - 二次 json.Marshal(traceData)（0xe1cda0）：两次 Marshal 之间 traceData 无任何写入
//     （0xe1ba09-0xe1cd7e 逐段复核），产物字节恒同——asm 如此，源级照录。
//   - ISSUE-P06-052（goroutine 出参竞争嫌疑）仍 OPEN：safeReview 循环 newproc 派发后，
//     主干 isJianguan||isPingce 分支无同步读 *sendGroup（0xe1cbca）与 *labelType
//     （0xe1cd59），goroutine 内 func1 对同一 *string 写（0xe1d034/0xe1d062）——按 asm
//     语义落码，不加 asm 不存在的锁/同步；测试以轮询+超时等待并披露该设计。
//   - func2（FUNC-0xe1cf00）无源级函数体：编译器生成的 go-statement trampoline
//     （DWARF DW_AT_trampoline=1；funcval 0x1003380={F;X0 func(string);X1 string}，
//     newproc@0xe1cb29 实启动 func2→转发 func1(string)）——源级由本文件 go 语句承载，
//     登记映射注记照此句式。
//
// §12 注记：本文件不含凭据/内网地址。"7652738368430902"/"7652738368454370"（16B 数字串）
// 为 ELF 直读的评测机器人 sendGroup 业务路由标识（0x10fe7a8/0x10fe7b8，评测推送面板
// 群组号）；"HOST_IP"/":8001" 为环境变量名与本机服务端口拼接字面量；其余键串/日志文案
// 均为业务字面量，随行入源。
package chat_service

import (
	"encoding/json"
	"net"
	"os"
	"runtime/debug"
	"strconv"
	"strings"
	"time"

	"app/internal/pkg/config"
	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/pkg/util"
	"app/internal/web/code"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/service/chat_service/entity"

	"v.src.corp.qihoo.net/soweb/go-lego/pkg/env"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/logger"
	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// isNeedSafeReview — 受控前置声明（FUNC-0xe1d740，2084B，decl_line 3670；后续波次重建）。
// func1 异步 safe-review 唯一消费点 @0xe1d027（真值门）。签名 = DWARF 原型
// (s, c, replyRst string) bool 直证；本面零值 false 收口编译面（真实判定规则属后续批，
// 副作用面：false 时 func1 仅提前返回，不出参/不外呼——与零值语义一致）。
func (s *service) isNeedSafeReview(c gin_core.Context, replyRst string) bool {
	_ = c
	_ = replyRst
	return false // TODO(P07-B4x)：以 FUNC-0xe1d740 报告全量重建替换本零值前向声明
}

// Reconstruction of FUNC-0xe19380 (P06-B13) — evidence: analysis.md (E2/E3, PARTIAL 区
// B 级按 asm 逐段落码); R-state: R06。service_completions.go:3363。巨核父函数
// （2453 指令/15232B；decompile FAILED asm-first；DB 直接入边 55 全部 chat_service 内部）。
// 全景：apiKey 三级归一化→模板参数双 map 合并→耗时打点/主机名/status 解析→网络五元组
// →内容/行为安全审计装配→CompletionTraceStruct 109 字段全景提取→双 Marshal+zap 落盘
// →双 prom 打点面→配置 apikey 三 map 匹配（评测/监管旗标）+safe-review 异步派发
// →SendMessage/PushToPingCe→终 Marshal+前缀拼接返回。
func (s *service) getCompletionTraceLogData(c gin_core.Context) string {
	apiKeyPart := intid.ApiKeyString(c) // 3364（0xe193cb CALL 0xd1ab20）
	if len(apiKeyPart) > 16 {           // 0xe193d0 CMP 0x10 / JL / MOV EBX,0x10（截断保 ptr）
		apiKeyPart = apiKeyPart[:16]
	}
	apiKeyPart = strings.TrimPrefix(apiKeyPart, "fk") // 0xe193e0-0xe19434（CMP word [RAX],0x6b66 + ptr+=2/len-=2 内联形态）
	qid := apiKeyPart                                 // 3368（0xe1942c/0xe19434 预拆分值暂存 [0x250]/[0x610]）
	apiKeyPartArr := strings.Split(apiKeyPart, ".")   // 3369（genSplit sep="." 1B@0x1aeda20 n=-1 @0xe19458 CALL 0x511740）
	if len(apiKeyPartArr) > 0 {                       // 0xe19460 TEST RBX（Split 恒非空——防御门照录）
		qid = apiKeyPartArr[0] // 0xe19465-0xe1946c
	}
	systemPromptTplParam := intid.ParamSystemPromptTplParamString(c) // 3373（0xe194a0 CALL 0xd181c0）
	userPromptTplParam := intid.ParamUserPromptTplParamString(c)     // 3374（0xe194c5 CALL 0xd18280）
	var systemPromptTplParamMap map[string]string                    // 3375（&systemPromptTplParamMap 逃逸盒 0xe194e1 newobject(0xf8c260)）
	var userPromptTplParamMap map[string]string                      // 3376（0xe19527）
	promptTplParamMap := map[string]string{}                         // 3377（0xe19566 makemap_small 0x412de0）
	if systemPromptTplParam != "" {                                  // 0xe19580 TEST RCX（len 门）
		json.Unmarshal([]byte(systemPromptTplParam), &systemPromptTplParamMap) // 0xe19593-0xe195a7（stringtoslicebyte 0x4599c0 + Unmarshal 0x51b400 *map 装箱 0xf26420）
		for key, val := range systemPromptTplParamMap {                        // 3380（0xe195e5 mapiterinit 0x4141c0）
			promptTplParamMap[key] = val // 3380（0xe19640 mapassign_faststr 0x417e60 + 写屏障）
		}
	}
	if userPromptTplParam != "" { // 0xe19698
		json.Unmarshal([]byte(userPromptTplParam), &userPromptTplParamMap) // 0xe196a8-0xe196c0（二次独立 Unmarshal）
		for key, val := range userPromptTplParamMap {                      // 3386（0xe19702）
			promptTplParamMap[key] = val // 0xe19760
		}
	}
	promptTplParamJson, _ := json.Marshal(promptTplParamMap) // 3390（0xe197b7 Marshal 0x521c60；err 弃——asm 无判定直证）
	promptId := intid.ParamSystemPromptIdString(c)           // 3392（0xe197e0 CALL 0xd17f80）
	if promptId == "" {                                      // 0xe197e5 TEST RBX
		promptId = intid.ParamUserPromptIdString(c) // 0xe197fa CALL 0xd18040（空回退）
	}
	c.Set("interface_cost", time.Since(intid.InitTime(c)).Milliseconds()) // 0xe1980f-0xe198c1（time.Now 0x4d8300+InitTime 0xd18a20+Sub 0x4d7c40=Since；魔除 1e6 SAR 18；convT64 0x40fca0+int64 装箱 0xf3a700；Set fun[43]@0x170；键 14B@0x10fc23f）
	hostname, _ := os.Hostname()                                          // 3397（0xe198c4 CALL 0x4facc0；err 弃）
	errCode, _ := strconv.Atoi(getTraceFieldData(c, "status"))            // 3398（0xe198f5 助手 0xe19080 + 0xe198fa Atoi 0x488980；err 弃）
	reqHeader, _ := json.Marshal(c.Request().Header)                      // 3399（0xe19920 Request fun[37]@0x140 + 0xe1992d Marshal；Header@req+0x38 rtype 0x1085600；err 弃）
	dstIp, dstPort := ParseEndpoint(intid.DstUrlString(c))                // 3400（0xe19952 DstUrl 0xd19da0 + 0xe19957 ParseEndpoint 0xe191c0）
	srcIp, srcPort, _ := net.SplitHostPort(c.Request().RemoteAddr)        // 3401（0xe19993 二次 Request + 0xe199a6 SplitHostPort 0x571620；RemoteAddr@req+0xb0）
	ipArr := strings.Split(getTraceFieldData(c, "X-Forwarded-For"), ",")  // 3402（0xe199e7 + 0xe19a01 sep "," 1B@0x1aed9f8）
	if len(ipArr) > 0 {                                                   // 0xe19a06 TEST RBX
		srcIp = ipArr[0] // 0xe19a0b（首段覆写——asm 0xe19a2c 回写 [0x658]/[0x298] 即 srcIp 槽）
	}
	contentSecurityRiskLevel := getTraceFieldDataInt(c, "content_security_risk_level") // 3406（0xe19a50 助手 0xe19120；键 27B@0x110c7bc）
	// 敏感输入 PASS 清洗门（asm 0xe19a7e 先读 suggest→0xe19aaa 读 input→0xe19aaf 覆写；
	// 门临时无 DWARF 存活名——受控披露，落码以局部变量保序）
	sensitiveSuggest := getTraceFieldData(c, "sensitive_suggest")  // 0xe19a7e（键 17B@0x10ff577）
	traceSensitiveInput := getTraceFieldData(c, "sensitive_input") // 3407（0xe19aaa；键 15B@0x10fce2e）
	if sensitiveSuggest == "PASS" {                                // 0xe19aaf-0xe19acd（CMP len,4 + CMP dword 0x53534150）
		traceSensitiveInput = ""
	}
	var contentSecurity *entity.ContentSecurityTraceStruct // 3411（装配 0xe19c38-0xe19ee0）
	if getTraceFieldData(c, "sensitive_pos") != "" ||      // 0xe19ae1-0xe19b0d（7 字段 OR 门 + 风险级门，短路链 0xe19ae1-0xe19c32）
		getTraceFieldData(c, "sensitive_word") != "" || // 0xe19b11-0xe19b3c（14B@0x10fbd7d）
		getTraceFieldData(c, "sensitive_suggest") != "" || // 0xe19b3e-0xe19b65
		getTraceFieldData(c, "sensitive_input") != "" || // 0xe19b70-0xe19bc4
		getTraceFieldData(c, "sensitive_input_mask") != "" || // 0xe19b9d-0xe19bc1（20B@0x11034f8）
		getTraceFieldData(c, "sensitive_strategy") != "" || // 0xe19bcf-0xe19bf9（18B@0x1100a23）
		getTraceFieldData(c, "sensitive_label") != "" || // 0xe19bfc-0xe19c20（15B@0x10fce3d）
		contentSecurityRiskLevel != 0 { // 0xe19c27 TEST [0x2f0]
		contentSecurity = &entity.ContentSecurityTraceStruct{ // 0xe19d65 newobject(0x107ef20)
			SensitivePos:       getTraceFieldData(c, "sensitive_pos"),        // 0xe19c48（门后逐键重读——asm 直证）
			SensitiveWord:      getTraceFieldData(c, "sensitive_word"),       // 0xe19c69
			SensitiveSuggest:   getTraceFieldData(c, "sensitive_suggest"),    // 0xe19c9a
			RiskLevel:          contentSecurityRiskLevel,                     // +0x30 [0x2f0] @0xe19e07
			SensitiveInput:     traceSensitiveInput,                          // +0x38 [0x608]（PASS 清洗值）@0xe19e42
			SensitiveInputMask: getTraceFieldData(c, "sensitive_input_mask"), // 0xe19ccb
			SensitiveStrategy:  getTraceFieldData(c, "sensitive_strategy"),   // 0xe19cfc
			SensitiveLabel:     getTraceFieldData(c, "sensitive_label"),      // 0xe19d2d
		}
	}
	var behaviorPreTool *entity.BehaviorSecurityItemTraceStruct // 3431
	if v, ok := c.Get("behavior_pre_tool"); ok {                // 0xe19ef4（Get fun[12]@0x78 内联；键 17B@0x10ff588）
		if t, ok2 := v.(*entity.BehaviorSecurityItemTraceStruct); ok2 { // 0xe19f12（判型 0xf160e0）
			behaviorPreTool = t
		}
	}
	var behaviorPostTool *entity.BehaviorSecurityItemTraceStruct // 3437
	if v, ok := c.Get("behavior_post_tool"); ok {                // 0xe19f2c（键 18B@0x1100a35）
		if t, ok2 := v.(*entity.BehaviorSecurityItemTraceStruct); ok2 { // 0xe19f52
			behaviorPostTool = t
		}
	}
	var behaviorSecurity *entity.BehaviorSecurityTraceStruct // 3443
	if behaviorPreTool != nil || behaviorPostTool != nil {   // 0xe19f6c-0xe19f7c（双 nil 门）
		behaviorSecurity = &entity.BehaviorSecurityTraceStruct{PreTool: behaviorPreTool, PostTool: behaviorPostTool} // 0xe19f85 newobject(0xfee740)
	}
	security := entity.BuildSecurityTrace(contentSecurity, behaviorSecurity) // 3450（0xe19fe0 CALL 0xd31fa0；W2 交付面）
	traceData := entity.CompletionTraceStruct{                               // 3451（0xe1aebc 静态模板 duffcopy 1336B@0x1b16208——R5L 全量直读：非零仅 LogScene 槽，见头注；字段写序=实体偏移序 0xe1aee2-0xe1b996）
		LogScene:                         "chat_completion",                                                                             // 模板 +0x00（{0x10fce4c,15}）
		OriginalParams:                   getTraceFieldData(c, "original_params"),                                                       // 0xe1a009
		Params:                           getTraceFieldData(c, "params"),                                                                // 0xe1a03a
		ReasoningContent:                 getTraceFieldData(c, "reasoning_content"),                                                     // 0xe1a06b
		Reply:                            getTraceFieldData(c, "reply"),                                                                 // 0xe1a0a0
		ReplyRst:                         getTraceFieldData(c, "reply_rst"),                                                             // 0xe1a0d1
		Status:                           getTraceFieldData(c, "status"),                                                                // 0xe1a102
		SensitivePos:                     getTraceFieldData(c, "sensitive_pos"),                                                         // 0xe1a133
		SensitiveWord:                    getTraceFieldData(c, "sensitive_word"),                                                        // 0xe1a164
		SensitiveSuggest:                 getTraceFieldData(c, "sensitive_suggest"),                                                     // 0xe1a195
		PromptTokens:                     getTraceFieldDataInt(c, "prompt_tokens"),                                                      // 0xe1a1c6
		PromptCacheHitTokens:             getTraceFieldDataInt(c, "prompt_cache_hit_tokens"),                                            // 0xe1a1ef
		PromptPrefixTokens:               intid.PromptPrefixTokensInt(c),                                                                // 0xe1a20c CALL 0xd1a6a0
		CompletionTokens:                 getTraceFieldDataInt(c, "completion_tokens"),                                                  // 0xe1a235
		TotalTokens:                      getTraceFieldDataInt(c, "total_tokens"),                                                       // 0xe1a260
		ApiKey:                           apiKeyPart,                                                                                    // +0xc8 ←[0x6f0]/[0x2f8]（截 16+剥 fk 后、点分段前值——evidence entry2 勘误见头注）
		RealModel:                        intid.RealModelString(c),                                                                      // 0xe1a280
		Path:                             intid.PathString(c),                                                                           // 0xe1a2a5
		Model:                            intid.ModelString(c),                                                                          // 0xe1a2ca
		Messages:                         getTraceFieldData(c, "messages"),                                                              // 0xe1a300
		RequestId:                        intid.RequestIdString(c),                                                                      // 0xe1a325
		TraceId:                          getTraceFieldData(c, "trace_id"),                                                              // 0xe1a356
		Ip:                               intid.IpString(c),                                                                             // 0xe1a380
		Time:                             time.Unix(int64(intid.CreatedInt(c)), 0).Format("2006-01-02 15:04:05"),                        // 0xe1a3a5-0xe1a3ce（unixToInternal 0xe7791f700 内联+Format 0x4ce960，布局 19B@0x1101b39，loc=time.Local@0x2241800）
		User:                             getTraceFieldData(c, "user"),                                                                  // 0xe1a400
		App:                              intid.AppString(c),                                                                            // 0xe1a425
		ExternalApp:                      intid.ExternalAppString(c),                                                                    // 0xe1a44a
		AppName:                          intid.AppNameString(c),                                                                        // 0xe1a46f
		Location:                         intid.LocationString(c),                                                                       // 0xe1a494
		Qid:                              qid,                                                                                           // +0x1a8 ←[0x680]/[0x2b0]（点分段首段）
		RequestModel:                     intid.RequestModelString(c),                                                                   // 0xe1a4b9
		PromptId:                         promptId,                                                                                      // +0x1d8 [0x698]/[0x2c0]
		PromptTemplateParams:             string(promptTplParamJson),                                                                    // 0xe1b272-0xe1b284（slicebytetostring 0x459800）
		OrgId:                            intid.OrgId(c),                                                                                // 0xe1a4e0 CALL 0xd1ae20
		PromptIdVersion:                  intid.ParamUserPromptIdVersionString(c),                                                       // 0xe1a505 CALL 0xd18100
		SensitiveInput:                   traceSensitiveInput,                                                                           // +0x228 [0x608]（PASS 清洗值）
		SensitiveInputMask:               getTraceFieldData(c, "sensitive_input_mask"),                                                  // 0xe1a536
		SensitiveStrategy:                getTraceFieldData(c, "sensitive_strategy"),                                                    // 0xe1a54b
		SensitiveLabel:                   getTraceFieldData(c, "sensitive_label"),                                                       // 0xe1a57c
		ContentSecurity:                  contentSecurity,                                                                               // +0x268 [0x6d0]
		BehaviorSecurity:                 behaviorSecurity,                                                                              // +0x270 [0x6d8]
		Security:                         security,                                                                                      // +0x278 [0x660]
		InterfaceFirstWordCost:           intid.InterfaceFirstWordCostInt(c),                                                            // 0xe1a5c0（21 相位 Cost 块 0xe1a5c0-0xe1a845）
		WhitelistCost:                    intid.WhitelistCostInt(c),                                                                     // 0xe1a5e0
		ProcessPromptCost:                intid.ProcessPromptCostInt(c),                                                                 // 0xe1a600
		ProcessWebSearchCost:             intid.ProcessWebSearchCostInt(c),                                                              // 0xe1a620
		ProcessWebSearchIntentCost:       intid.ProcessWebSearchIntentCostInt(c),                                                        // 0xe1a640
		ProcessWebSearchSplitWordCost:    intid.ProcessWebSearchSplitWordCostInt(c),                                                     // 0xe1a660
		ProcessWebSearchSearchCost:       intid.ProcessWebSearchSearchCostInt(c),                                                        // 0xe1a680
		ProcessRetrievalCost:             intid.ProcessRetrievalCostInt(c),                                                              // 0xe1a6a0
		ProcessWebSearchAndRetrievalCost: intid.ProcessWebSearchAndRetrievalCostInt(c),                                                  // 0xe1a6c0
		FreqLimitCost:                    intid.FreqLimitCostInt(c),                                                                     // 0xe1a6e0
		ModelRedirectCost:                intid.ModelRedirectCostInt(c),                                                                 // 0xe1a700
		ParamValidateCost:                intid.ParamValidateCostInt(c),                                                                 // 0xe1a720
		ModelDispatchCost:                intid.ModelDispatchCostInt(c),                                                                 // 0xe1a740
		PreReportCost:                    intid.PreReportCostInt(c),                                                                     // 0xe1a760
		ReportCost:                       intid.ReportCostInt(c),                                                                        // 0xe1a780
		VectorCost:                       intid.VectorCostInt(c),                                                                        // 0xe1a7a0
		SensitiveInputCost:               intid.SensitiveInputCostInt(c),                                                                // 0xe1a7c0
		ModelFirstWordCost:               intid.ModelFirstWordCostInt(c),                                                                // 0xe1a7e0
		ModelWordMaxIntervalCost:         intid.ModelIntervalCostInt(c),                                                                 // 0xe1a800
		InterfaceCost:                    intid.InterfaceCostInt(c),                                                                     // 0xe1a840（R5O 勘误：ModelCost 先求值致两行注坐标互换——DB callsite 0xe1a840=InterfaceCostInt 0xd18ba0）
		ModelCost:                        intid.ModelCostInt(c),                                                                         // 0xe1a820（DB callsite 0xe1a820=ModelCostInt 0xd19aa0）
		WebSearchAutoIntent:              getTraceFieldData(c, "web_search_auto_intent"),                                                // 0xe1a869（22B@0x1105c80）
		WebSearchAutoIntentCategory:      getTraceFieldData(c, "web_search_auto_intent_category"),                                       // 0xe1a89a（31B@0x111232d）
		WebSearchSearchKeywords:          getTraceFieldData(c, "web_search_search_keywords"),                                            // 0xe1a8cb（26B@0x110b17b）
		InterfaceModelFirstWordCostDiff:  intid.InterfaceFirstWordCostInt(c) - intid.ModelFirstWordCostInt(c),                           // 第二结构 4 Cost 复读差值 0xe1a8f0/0xe1a90d+0xe1a9bb SUB
		InterfaceModelCostDiff:           intid.InterfaceCostInt(c) - intid.ModelCostInt(c),                                             // 0xe1a92a/0xe1a947+0xe1a9e6 SUB
		ReplyRstSource:                   intid.CompletionReplyRstSourceString(c),                                                       // 0xe1a964 CALL 0xd185a0
		HostName:                         hostname,                                                                                      // +0x378 [0x6b0]/[0x2d0]
		ProxyModel:                       intid.ProxyModelString(c),                                                                     // 0xe1a989 CALL 0xd1b2a0
		DemoteLevel:                      intid.DemoteLevelInt(c),                                                                       // 0xe1a9ae CALL 0xd18660
		IDC:                              env.Active(),                                                                                  // 0xe1a9f1（env.active 全局 0x2263160 itab fun[2]=Value +0x28 间接 CALL）
		ModelUsage:                       intid.ModelUsageFloat(c),                                                                      // 0xe1aa28 CALL 0xd18720
		Stream:                           intid.IsStreamBool(c),                                                                         // 0xe1aa62（byte [0x206]）
		ContentFilter:                    intid.IsContentFilterBool(c),                                                                  // 0xe1aa46（byte [0x207]）
		HttpCode:                         intid.HttpCodeInt(c),                                                                          // 0xe1aa80（第 1 读）
		GetModelParamCost:                intid.GetModelParamCostInt(c),                                                                 // 0xe1aaa0
		OutputDelayCost:                  intid.OutputDelayCostInt(c),                                                                   // 0xe1aac0
		ErrMsg:                           code.Text(errCode),                                                                            // 0xe1aacd-0xe1aae3（codeText 全局 0x2262398 mapaccess1_fast64 0x416540，键=errCode）
		ModelFirstWordCostPerKToken:      intid.ModelFirstWordCostInt(c) / (intid.PromptTokensInt(c)/1000 + 1),                          // 0xe1ab0f/0xe1ab2c：千分魔除 0x4189374bc6a7ef9e SAR 8 + 除数 +1 防 0 + INT_MIN/-1 panicdivide 门 0xe1ceb9
		ModelCostPerToken:                (intid.ModelCostInt(c) - intid.ModelFirstWordCostInt(c)) / (intid.CompletionTokensInt(c) + 1), // 0xe1ab49-0xe1ab88+0xe1b6a4-0xe1b6e2（同族防 0 门 0xe1ceb4）
		InferPodIp:                       getTraceFieldData(c, "infer_pod_ip"),                                                          // 0xe1abac（12B@0x10f9dd1）
		ThirdRisk:                        intid.IsThirdRiskBool(c),                                                                      // 0xe1abd1（byte [0x205]）
		Id:                               intid.RequestIdString(c),                                                                      // 0xe1abed（第 2 读）
		OccurTime:                        intid.CreatedInt(c),                                                                           // 0xe1ac12（第 2 读；int 直存）
		HttpUrlPath:                      os.Getenv("HOST_IP") + ":8001" + intid.PathString(c),                                          // 0xe1ac2b Getenv 7B@0x10f423f + 0xe1ac50 Path 2 读 + concatstring3 0x459520 ":8001" 5B@0x10eb0d3
		HttpRes:                          intid.HttpResString(c),                                                                        // 0xe1ac75
		HttpReqHeader:                    string(reqHeader),                                                                             // 0xe1b7ac-0xe1b7c0（slicebytetostring）
		HttpReq:                          intid.HttpReqString(c),                                                                        // 0xe1ac9a
		HttpStatus:                       intid.HttpCodeInt(c),                                                                          // 0xe1acc0（第 2 读）
		HttpContentType:                  c.Request().Header.Get("Content-Type"),                                                        // 0xe1ad0f-0xe1ad21（MIMEHeader.Get 0x73ebc0；键 12B@0x10f9b9d）
		HttpMethod:                       c.Request().Method,                                                                            // 0xe1ad4d（req+0x00）
		DstAddress:                       dstIp,                                                                                         // +0x490 [0x6c8]/[0x2e8]
		DstPort:                          dstPort,                                                                                       // +0x4a0 [0x6c0]/[0x2e0]
		SrcAddress:                       srcIp,                                                                                         // +0x4b0 [0x658]/[0x298]（XFF 覆写后值）
		SrcPort:                          srcPort,                                                                                       // +0x4c0 [0x650]/[0x290]
		DomainName:                       c.Request().Host,                                                                              // 0xe1ad6e（req+0x80）
		FlowReqSize:                      int(c.Request().ContentLength),                                                                // 0xe1ad8f（req+0x58）
		FlowResSize:                      len(intid.HttpResString(c)),                                                                   // 0xe1ada9（第 2 读取 len）
		CurrentRpm:                       getTraceFieldDataInt(c, "current_rpm"),                                                        // 0xe1add2（11B@0x10f8cf5）
		CurrentTpm:                       getTraceFieldDataInt(c, "current_tpm"),                                                        // 0xe1ae00（11B@0x10f8d00）
		FreqLimitRule:                    getTraceFieldData(c, "freq_limit_rule"),                                                       // 0xe1ae29（15B@0x10fcdf2）
		FreqLimitRuleId:                  getTraceFieldData(c, "freq_limit_rule_id"),                                                    // 0xe1ae5a（18B@0x1100a11）
		FreqLimitHitMetrics:              getTraceFieldData(c, "freq_limit_hit_metrics"),                                                // 0xe1ae6f（22B@0x1105c6a）
		SafetyModelPromptOversized:       intid.IsSafetyModelPromptOversizedBool(c),                                                     // 0xe1aeb0（byte [0x204]）
	}
	rst, err := json.Marshal(traceData) // 3560（0xe1b99d-0xe1b9cf：*error 盒 0xfa6920 + convT 0x40fac0 + Marshal；err 盒 [0x8c8] 全程复用）
	if err != nil {                     // 0xe1ba00 TEST [err盒]
		log.Error(c, "marshal trace log data err:", err.Error()) // 0xe1c5a5-0xe1c647（2 元 args；文案头 0x1af1a00 27B）
		return ""                                                // 0xe1c64c-0xe1c658（AX/BX 全零）
	}
	log.New("chat_completion").Info(string(rst)) // 0xe1ba25-0xe1ba60（log.New 0xd1c0c0 15B@0x10fce4c + zap.(*Logger).Info 0xad2120）
	// —— 双 prom 打点面（7×QpsCountLog + 1×LatencyLog；Times 恒 1.0=0x1af0e78）——
	if contentAuditEnabledForContext(c, intid.IsContentFilterBool(c)) { // 0xe1ba75-0xe1ba93（W1 交付面 FUNC-0xdf5440）
		prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{Times: 1.0, Api: "question", Module: "Sensitive Check", Method: intid.ApiKeyShortString(c)}) // 0xe1baa9-0xe1bb6b（XMM0=1.0 + Api "question" + Module 15B@0x10fd356 + Method=ApiKeyShort）
		if getTraceFieldData(c, "sensitive_pos") == "question" {                                                                                         // 0xe1bb80-0xe1bba8（len8+立即数 0x6e6f697473657571）
			prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{Times: 1.0, Api: "question", Module: "Sensitive Reject", Method: intid.ApiKeyShortString(c)}) // 0xe1bbc0-0xe1bc80（16B@0x10fe798）
		} else { // 0xe1bc8a
			prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{Times: 1.0, Api: "answer", Module: "Sensitive Check", Method: intid.ApiKeyShortString(c)}) // 0xe1bc9a-0xe1bd60（Api "answer" 6B@0x10f2962）
			if getTraceFieldData(c, "sensitive_pos") == "answer" {                                                                                         // 0xe1bd65-0xe1bda2（len6+0x77736e61/0x7265）
				prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{Times: 1.0, Api: "answer", Module: "Sensitive Reject", Method: intid.ApiKeyShortString(c)}) // 0xe1bdb8-0xe1be74
			}
		}
	}
	prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{Times: 1.0, Api: strconv.Itoa(intid.AdmQidInt(c)), Module: "Completion Code", Method: strconv.Itoa(intid.DemoteLevelInt(c)), Code: intid.HttpCodeInt(c)})                              // 0xe1be89-0xe1bfa1（模板 0x1b01868 直读覆盖：Api/Method=FormatInt(·,10) 0x48d160 + Code）
	prometheus.Wrapper.LatencyLog(prometheus.LatencyRecord{Time: time.Duration(intid.InterfaceFirstWordCostInt(c)), Api: strconv.Itoa(intid.AdmQidInt(c)), Module: "Completion First Latency", Method: strconv.Itoa(intid.DemoteLevelInt(c))}) // 0xe1bfa6-0xe1c0cb（InterfaceFirstWordCost 第 3 读入 Duration 槽；模板 0x110887c 24B）
	if getTraceFieldData(c, "reply_rst") == "" {                                                                                                                                                                                               // 0xe1c0d0-0xe1c0f4（len 门）
		prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{Times: 1.0, Api: strconv.Itoa(intid.AdmQidInt(c)), Module: "Completion Empty", Method: strconv.Itoa(intid.DemoteLevelInt(c)), Code: 1}) // 0xe1c10a-0xe1c200（模板 0x1b018a8 直读覆盖 + Code=1）
	} else {
		prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{Times: 1.0, Api: strconv.Itoa(intid.AdmQidInt(c)), Module: "Completion Empty", Method: strconv.Itoa(intid.DemoteLevelInt(c))}) // 0xe1c20a-0xe1c30d（Code 零值）
	}
	apiKey := intid.ApiKeyString(c)          // 3587（0xe1c322 第 3 读——map 匹配输入）
	jianguanApikeyMap := map[string]string{} // 3590（0xe1c40b-0xe1c4c8 三 makemap_small 内联 fastrand 0x45a600）
	pingceApikeyMap := map[string]string{}   // 3591
	safeReviewMap := map[string]string{}     // 3592
	cfgContent, err := config.GetCnf()       // 3589（0xe1c353 CALL 0xd17160；err 槽复用 0xe1c3a1——asm 如此）
	if err == nil {                          // 0xe1c4d7 TEST [err盒]
		jianguanApikeyMap = cfgContent.JianguanApikey // 0xe1c4f7（cfg+0x78）
		pingceApikeyMap = cfgContent.PingceApikey     // 0xe1c4ff（cfg+0x80）
		safeReviewMap = cfgContent.SafeReviewApikey   // 0xe1c507（cfg+0x88）
	}
	isJianguan := false                       // 3598（旗标 [0x203]）
	isPingce := false                         // 3599（旗标 [0x202]）
	name := ""                                // 3600（[0x2c8]/[0x6a8]）
	var labelType string                      // 3601（逃逸盒 0xe1c52e——func1 捕获 &labelType）
	var sendGroup string                      // 3602（逃逸盒 0xe1c549）
	for key, val := range jianguanApikeyMap { // 3603（0xe1c593 mapiterinit）
		hit := strings.Index(apiKey, key) >= 0 // 0xe1c705（Index 0x515200；单求值双消费）
		isJianguan = isJianguan || hit         // 0xe1c669 SETGE + 0xe1c685 栈旗标 OR 累计
		if hit {                               // 0xe1c70a JL 跳过体
			name = val                     // 0xe1c659（[0x2c8]=ptr/[0x6a8]=len）
			labelType = "api监管"            // 0xe1c733（9B@0x10f7019）
			sendGroup = "7652738368430902" // 0xe1c76b（16B@0x10fe7a8）
		}
	}
	for key, val := range pingceApikeyMap { // 3611（0xe1c7d5）
		hit := strings.Index(apiKey, key) >= 0 // 0xe1c895
		isPingce = isPingce || hit             // 0xe1c7fe/0xe1c815
		if hit {
			name = val                     // 0xe1c7ee
			labelType = "api评测"            // 0xe1c8c8（9B@0x10f7022）
			sendGroup = "7652738368454370" // 0xe1c8fe（16B@0x10fe7b8）
		}
	}
	for key, val := range safeReviewMap { // 3619（0xe1c96a）
		// safe-review 异步派发门：apikey 子串命中 且 sensitive_pos 为空（asm 0xe1c9c5
		// Index + 0xe1c9eb len 门）。func2（FUNC-0xe1cf00）= 编译器生成的 go-statement
		// trampoline（DW_AT_trampoline=1；newproc@0xe1cb29 实启动 func2→转发 func1）——
		// 源级由本 go 语句承载，无独立源体（映射注记照此句式）。funcval 0x1061200 捕获
		// {s, c, &labelType, &sendGroup, &err}，待传串=val（装配 0xe1ca05-0xe1cb25）。
		// ISSUE-P06-052：主干对 *sendGroup/*labelType 的后续读取（0xe1cbca/0xe1cd59）
		// 与 func1 写（0xe1d034/0xe1d062）无同步——按 asm 语义落码，不加锁（披露）。
		if strings.Index(apiKey, key) >= 0 && getTraceFieldData(c, "sensitive_pos") == "" { // 0xe1c9c5+0xe1c9eb
			go func(val string) { // 3621（func1@0xe1cf60；形参名 val=DWARF 直证）
				defer func() { // 3622（func1.1@0xe29840 静态 funcval 0x19c0a30；open-coded defer [0x4f] 旗标）
					if err := recover(); err != nil { // 3623（gorecover 0x43d300 @0xe29862）
						logger.S().Error("panic recover. err:", err, string(debug.Stack())) // 3624（logger.S 内联 zap.S 0xad1580 + debug.Stack 0xab4100 + Sugared.log EBX=2 @0xe2992b；fmtArgs 3 元装配 0xe2989e-0xe298f9）
					}
				}()
				rst := getTraceFieldData(c, "reply_rst") // 0xe1d007（9B@0x10f6947）
				if !s.isNeedSafeReview(c, rst) {         // 0xe1d027 CALL 0xe1d740（前置声明面）TEST AL → JZ 0xe1d247
					return
				}
				labelType = "api安全审核"                   // 0xe1d034-0xe1d060（15B@0x10fd365 写屏障）
				sendGroup = val                         // 0xe1d062-0xe1d0a0（入口串双字写）
				safeReviewContent := map[string]string{ // 3630（0xe1d0a3 makemap_small）
					"request_id": intid.RequestIdString(c), // 0xe1d0c0 CALL 0xd17720（键 10B@0x10f7ce6）
				}
				tmpContent := intid.ParamMessageString(c)                    // 3633（0xe1d140 读#1——空回退值）
				var tmpMsg []openai_model_entity.Message                     // 3634（0xe1d159 newobject([]Message 0xf286a0)+zerobase 空切片头）
				json.Unmarshal([]byte(intid.ParamMessageString(c)), &tmpMsg) // 0xe1d180/0xe1d18d/0xe1d1a1（读#2——asm 双 CALL 直证，披露见头注；*[]Message 装箱 0xf28660）
				if len(tmpMsg) > 0 {                                         // 0xe1d1ae
					// util.String 内联（DIE 0x826c42 call_line 3637；W2 交付面）：string 直通 /
					// []interface{} 连接（含 map[string]interface{} 值迭代 0xe1d5ec mapiterinit）/
					// 其余 "" 三分支——0xe1d1d1-0xe1d6f9 逐指令与 W2 三副本互证。
					tmpContent = util.String(tmpMsg[len(tmpMsg)-1].Content) // 0xe1d1be IMUL 0x70 末元素 + eface 判型
				}
				safeReviewContent["messages"] = tmpContent                                                         // 0xe1d267（键 8B@0x10f568f）
				safeReviewContent["reply"] = intid.CompletionReplyRstString(c)                                     // 0xe1d2ca CALL 0xd184e0（键 5B@0x10eeed1）
				safeReviewContentJson, _ := json.Marshal(safeReviewContent)                                        // 3641（0xe1d349；err 弃）
				err = s.robotRepo.SendMessage(c.Request().Context(), "", string(safeReviewContentJson), sendGroup) // 3642（0xe1d35b Request + http.(*Request).Context 内联 DIE 0x44b26b；0xe1d3f5 fun[0]+0x18 间接；DI=0/SI=0=空 userType；R8:R9=body、R10:R11=*sendGroup——写共享 err 盒，ISSUE-P06-052 面）
				if err != nil && !strings.Contains(err.Error(), "context canceled") {                              // 3643（0xe1d434 Index 16B@0x10fde88；Contains 内联 DIE 0x28960f）
					log.Error(c, "send robot message failed:", err.Error()) // 0xe1d473-0xe1d4f9（2 元 args；文案头 0x1af4010 26B）
				}
			}(val)
		}
	}
	if isJianguan || isPingce { // 0xe1cb33-0xe1cb49（双旗标门）
		err = s.robotRepo.SendMessage(c.Request().Context(), name, string(rst), sendGroup) // 0xe1cb4f-0xe1cc01（Context 内联 + fun[0]+0x18 间接；userType=name、message=string(rst)、groupID=*sendGroup——无同步读，ISSUE-P06-052 面）
		if err != nil && !strings.Contains(err.Error(), "context canceled") {              // 0xe1cc2f-0xe1cc74
			log.Error(c, "send robot message failed:", err.Error()) // 0xe1cc74-0xe1cd22（文案头 0x1af4010）
		}
		if isJianguan { // 0xe1cd39 JZ 0xe1cd7e
			s.pushToPingCe.PushToPingCe(c, labelType) // 0xe1cd3b-0xe1cd74（pushToPingCe fun[0]+0x18 间接；返回三元弃——asm 无接收直证；*labelType 无同步读）
		}
	}
	rst, err = json.Marshal(traceData) // 0xe1cd7e-0xe1cda0（二次 Marshal——traceData 装配后无再写、产物同字节，asm 如此照录；err 槽复用）
	if err != nil {                    // 0xe1cdd3
		log.Error(c, "marshal trace log data err:", err.Error()) // 0xe1cde0-0xe1ce80
		return ""                                                // 0xe1ce85-0xe1ce91
	}
	return "chat completion service trace log:" + string(rst) // 0xe1ce92-0xe1cea6（concatstring2 0x459480；前缀 34B@0x1116c90）
}
