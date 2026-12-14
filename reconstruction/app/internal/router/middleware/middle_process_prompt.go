// Reconstruction of app/internal/router/middleware — Prompt 链（P07-B44 W12 波2a：
// FUNC-0xe89560/0xe895e0/0xe89980/0xe8a2c0/0xe8e1e0/0xe8e6c0，asm-first，全部错误码/
// 键串/哨兵字面量/分支极性均经 objdump 原文窗口亲证，坐标随行标注）。
//
// 与 P06-B12 报告面差异（交付面以 asm 为准）：
//  1. FUNC-0xe895e0 信封 Message = codeText[errCode] + ":" + reason（concatstring3
//     0xe8984a，中段 1B ":" @拼接实参 2），Code = strconv.FormatInt(errCode)——
//     报告面记 "FormatInt+codeText+reason" 三段序不准（实际 text:reason 两段+冒号）。
//  2. FUNC-0xe8a2c0 在 system/user 模板分支还把 modelTypeTpl/paramTpl 缺省合并进
//     param（Model 空则取 modelTypeTpl；Temperature/TopP/MaxTokens/RepetitionPenalty/
//     NumBeams 为 nil 则取 paramTpl 对应指针）——报告面分段表未列（asm 0xe8b20c-0xe8b2d9
//     /0xe8b9df-0xe8ba91 两实例同构）。
//  3. PromptJsonStruct 为 middleware 包本地同名异型（goresym 0xfe6ea0，Ghidra
//     conflict1 后缀直证）：PromptTemplateParams 是 RawMessage 切片形态，非
//     chat_service.PromptJsonStruct（0xfee600）的 PromptTemplateParam 壳。json tag
//     受控披露：字段名/字段序 DWARF+asm 直证，tag 字面量按 Unmarshal 消费形态推定。
//
// 结构披露：内容分型扁平化（string 直取 / []interface{} 串接 string 与
// map[string]interface{} 的 string 值）在 asm 中 6+ 处全量内联展开，交付面收拢为
// flattenMessageContent 单一 helper（语义等价，内联与否属编译器自由度）。
//
// §12 注记：本文件不含凭据/内网地址（retrieval rag_endpoint 等端点字段仅透传，不落字面量）。
package middleware

import (
	"bytes"
	"encoding/json"
	"io"
	"strconv"
	"strings"
	"time"

	"github.com/pkg/errors"

	"app/internal/pkg/log"
	"app/internal/web/code"
	"app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/service/chat_service"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// PromptJsonStruct — middleware 包本地型（goresym 0xfe6ea0；asm newobject
// 0xe8a500/0xe8a8f8/0xe8aeb5/0xe8b684 直证；PromptId@+0x00 / PromptTemplateParams
// RawMessage@+0x10，Unmarshal 0xe8a546 直收 + slicebytetostring 0xe8b00a 直证切片形态）。
type PromptJsonStruct struct {
	PromptId             string          `json:"prompt_id"` // tag 受控披露（推定，见头注 3）
	PromptTemplateParams json.RawMessage `json:"prompt_template_params"`
}

// flattenMessageContent — 消息 Content 分型扁平化（asm 全量内联 ×6+，例证 0xe8a453 段）：
// string 直取；[]interface{} 串接（string 元素直拼；map[string]interface{} 元素迭代取
// string 值拼接；nil/其他型跳过）；nil Content→空串。
func flattenMessageContent(content interface{}) string {
	switch v := content.(type) {
	case string:
		return v
	case []interface{}:
		result := ""
		for _, elem := range v {
			switch e := elem.(type) {
			case string:
				result += e // concatstring2 0xe8a485 段
			case map[string]interface{}:
				for _, mv := range e { // mapiterinit 0xe8a4e8 段
					if s, ok := mv.(string); ok { // hash 0x778cdb8 分型直证
						result += s
					}
				}
			}
		}
		return result
	}
	return ""
}

// ---------------------------------------------------------------------------
// ProcessPrompt — FUNC-0xe89560 wrapper（middle_process_prompt.go:27；闭包型
// 0xfd86e0，func1 装配 LEA rel32 @0xe8957f，m 捕获 [fv+0x8] @0xe8958c 段）。
// ---------------------------------------------------------------------------

// ProcessPrompt — FUNC-0xe89560（26 指令，与 browser/retrieval wrapper 逐指令同构）。
func (m *middleware) ProcessPrompt() gin_core.HandlerFunc {
	return func(c gin_core.Context) { // func1 = FUNC-0xe895e0（middle_process_prompt.go:28）
		start := time.Now()                                            // 0xe89616
		httpCode, errCode, reason := m.doProcessPrompt(c)              // 0xe89648 CALL rel32 自证
		c.Set("process_prompt_cost", time.Since(start).Milliseconds()) // 键 19B@0x1101f61 @0xe896bd；÷1e6 convT64 fun[43]@+0x170
		if httpCode == 200 {                                           // CMP 0xc8（0xe89700 段）
			return
		}
		writeJSONContentType(c)                                     // fun[42]/fun[2] 段 0xe89725-0xe89780（同 browser）
		codeStr := strconv.FormatInt(int64(errCode), 10)            // 0xe897cc
		msg := code.Text(errCode) + ":" + reason                    // mapaccess1_fast64 0xe897f4 + concatstring3 0xe8984a（中段 ":" 1B）
		errRes := openai_model_entity.OpenaiNotStreamErrorResponse{ // [0xd8]=Code=[0xe8]=Message 槽（0xfc75a0 型）
			Error: openai_model_entity.OpenaiNotStreamError{Code: codeStr, Message: msg},
		}
		logLine := getCompletionTraceLogData(c, httpCode, errCode, errRes) // 0xe898b6
		log.NewLogger(c).Info(logLine)                                     // 0xe8986f/0xe8990d（convTstring + SugaredLogger）
		c.AbortWithStatusJSON(httpCode, errRes)                            // convT 0xe89921 + fun[2]@+0x28 0xe8994c
	}
}

// ---------------------------------------------------------------------------
// doProcessPrompt — FUNC-0xe89980（middle_process_prompt.go:46；429 指令）
// ---------------------------------------------------------------------------

// doProcessPrompt — FUNC-0xe89980 体（骨架同 browser do 层：读体→回卷①→bind→回卷②→
// updateParamByPrompt→错误码特判→Set×3→marshal→回卷③）。
func (m *middleware) doProcessPrompt(c gin_core.Context) (int, int, string) {
	var bodyBytes []byte
	if req := c.Request(); req != nil && req.Body != nil { // 0xe8999e 段 len 判空
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I 0xe8999a + ReadAll；err 丢弃
	}
	c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // ★ 回卷①（二态 nopCloser 0xe899d1 段）

	reply := new(chat_service.CompletionsParam) // 0x10c59e0 型 @0xe899e4 段
	if err := c.ShouldBindJSON(reply); err != nil {
		log.Error(c, []interface{}{err.Error(), c.Mid()}) // convTstring×2 + fun[7]（0xe89a4e 段）
		return 400, 1001, "请检查参数类型和必传参数"                  // 36B@0x11199dc（EAX=0x190 EBX=0x3e9）
	}
	c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // ★ 回卷②0xe89a83 段

	paramJson, _ := json.Marshal(*reply)                                 // convT + Marshal 0xe89ae0 段
	c.Set("original_params", string(paramJson))                          // 键 15B @0xe89b1a 段
	replyNew, errObj, errCode := m.updateParamByPrompt(c, *reply, false) // 0xe89eed CALL（XOR EDI,EDI @0xe89edb isDispatch=false）
	if errObj != nil {
		if errCode == 10128 || errCode == 10112 || errCode == 10113 { // 0xe89f80/0xe89f89/0xe89f92（0x2790/0x2780/0x2781）
			return 400, 1001, code.Text(errCode) // EAX=0x190 EBX=0x3e9 @0xe89fb5/0xe89fba + mapaccess1 0xe89fa9
		}
		return 500, errCode, code.Text(errCode) // EAX=0x1f4 @0xe89fec（EBX=errno 0xe89ff1）
	}
	*reply = replyNew // Model 单写 + 其余 duffcopy 0xe8a027 段（asm 形态：Model.str 直写 @0xe8a018 + 0x47461a）

	c.Set("request_model", reply.Model)                         // 键 13B @0xe8a0b9 段
	messagesOuterJson, _ := json.Marshal(reply.Messages)        // []Message slice Marshal @0xe8a0d0 段
	c.Set("messages_outer", string(messagesOuterJson))          // 键 14B@0x10fbddf @0xe8a0e6
	replyJson, _ := json.Marshal(*reply)                        // convT + Marshal 0xe8a160 段
	c.Request().Body = io.NopCloser(bytes.NewBuffer(replyJson)) // ★ 回卷③0xe8a1b0 段
	return 200, 0, ""
}

// ---------------------------------------------------------------------------
// updateParamByPrompt — FUNC-0xe8a2c0（middle_process_prompt.go:78；3213 指令，
// 全模块最大单函数。分段锚点见各段行内坐标）
// ---------------------------------------------------------------------------

// renderTemplateContent — {{var}} 渲染核（system @0xe8b3c3 段 / user @0xe8bb9a 段双实例
// 同构收拢；asm 内联展开×2）：
//
//	tplArr  = Split(content, "{{")（2B@0x10e8dfb）——tplArr[0] 即 promptPrefix 前缀源；
//	tplArr2 = Split(content, "}}")（2B@0x10e8dfd）逐段重组；
//	段内再 Split "{{" 得 2 段时：key 记入 inTplMap；key=="#context#"（9B，
//	0x747865746e6f6323+'#' @0xe8c246 段）→ 改写 "{{#context#}}"（13B@0x10faf58）；
//	否则 mapaccess2(promptParamsMapAll,key) 缺失 → log.Error(["prompt template params miss",
//	content]) + errors.New("prompt template params miss")（27B 数据本体@0x1127261（头表槽 0x1af1b40——P3-2 勘误 R5AA））→ 上抛 10112。
func (m *middleware) renderTemplateContent(content string, promptParamsMapAll map[string]string, inTplMap map[string]bool, c gin_core.Context) (string, error) {
	_ = strings.Split(content, "{{") // genSplit① 0xe8b3e0（结果仅存 tplArr，前缀取 [0] 由调用方另拆）
	tplArr2 := strings.Split(content, "}}")
	result := ""
	for idx, seg := range tplArr2 {
		if idx == len(tplArr2)-1 {
			result += seg // 末段直拼（concatstring2）
			continue
		}
		startArr := strings.Split(seg, "{{")
		if len(startArr) == 2 {
			inTplMap[startArr[1]] = true // mapassign_faststr（sys→InSystemTpl/user→InTpl 双实例）
			if len(startArr[1]) == 9 && startArr[1][:8] == "#context" && startArr[1][8] == '#' {
				startArr[1] = "{{#context#}}" // 13B@0x10faf58（len 置 0xd @0xe8c25b）
			} else if realVal, ok := promptParamsMapAll[startArr[1]]; !ok {
				log.Error(c, []interface{}{"prompt_template_params_miss", content}) // 0xe8b453 段
				return "", errors.New("prompt template params miss")                // 27B 数据本体@0x1127261（头表槽 0x1af1b40——P3-2 勘误 R5AA） + callers（10112 上抛见调用方）
			} else {
				startArr[1] = realVal
			}
			result += strings.Join(startArr, "")
		}
	}
	return result, nil
}

// mergeTemplateDefaults — GetPromptTemplate 返回模板缺省合并进 param（asm
// 0xe8b20c-0xe8b2d9 / 0xe8b9df-0xe8ba91 双实例：param 槽 0x958+off 零值判空后回填）。
func mergeTemplateDefaults(param *chat_service.CompletionsParam, modelTypeTpl string, paramTpl adm_manage_api_entity.PromptTemplateModelParams) {
	if param.Model == "" {
		param.Model = modelTypeTpl // rdi/rsi 返回寄存器 → 0x958/0x960 回填
	}
	if param.Temperature == nil {
		param.Temperature = paramTpl.Temperature // 0x9d0←paramTpl+0x20
	}
	if param.TopP == nil {
		param.TopP = paramTpl.TopP // 0x9d8←paramTpl+0x30
	}
	if param.MaxTokens == nil {
		param.MaxTokens = paramTpl.MaxTokens // 0x9f8←paramTpl+0x10
	}
	if param.RepetitionPenalty == nil {
		param.RepetitionPenalty = paramTpl.RepetitionPenalty // 0xa50←paramTpl+0x18
	}
	if param.NumBeams == nil {
		param.NumBeams = paramTpl.NumBeams // 0xa68←paramTpl+0x00
	}
}

// updateParamByPrompt — FUNC-0xe8a2c0 体。
func (m *middleware) updateParamByPrompt(c gin_core.Context, param chat_service.CompletionsParam, isDispatch bool) (chat_service.CompletionsParam, error, int) {
	promptParamsMapAll := map[string]string{}       // makemap_small @0xe8a340 段
	promptParamsMapInTpl := map[string]bool{}       // user 模板 vars（duffzero 块1 0xe8a393 段）
	promptParamsMapInSystemTpl := map[string]bool{} // system 模板 vars（duffzero 块2 0xe8a3d3 段）
	promptPrefixFlag := ""                          // S3：6B "system"@0x10f2512 / 4B "user"@0x10ea553
	promptPrefixSystem := ""                        // system tplArr[0]
	promptPrefixUser := ""                          // user tplArr[0]

	// S1 system 参数解析（0xe8a4e8 段）：messages[0].Role=="system"（len6/0x74737973/0x6d65
	// @0xe8a426-0xe8a44d）→ 扁平化 → json.Valid → PromptJsonStruct Unmarshal →
	// PromptTemplateParams Unmarshal(map[string]string) → 逐键并入 promptParamsMapAll。
	if len(param.Messages) > 0 && param.Messages[0].Role == "system" {
		inputStr := flattenMessageContent(param.Messages[0].Content)
		if json.Valid([]byte(inputStr)) {
			promptJson := new(PromptJsonStruct) // newobject 0xe8a500
			promptParamsMap := map[string]string{}
			if err := json.Unmarshal([]byte(inputStr), promptJson); err == nil &&
				promptJson.PromptId != "" && promptJson.PromptTemplateParams != nil {
				if err := json.Unmarshal(promptJson.PromptTemplateParams, &promptParamsMap); err != nil {
					log.Error(c, []interface{}{"unmarshal prompt template params err", err.Error(), string(promptJson.PromptTemplateParams)}) // 36B 数据本体@0x110c80d（头表槽 0x1af1b30——P3-2 勘误 R5AA） + err + params
					return param, err, 10128                                                                                                  // 0xe8a803 MOV ECX,0x2790
				}
				for key, val := range promptParamsMap { // mapiterinit 0xe8a667 段
					promptParamsMapAll[key] = val
				}
			}
		}
	}

	// S2 user 参数解析（0xe8a811 段）：messages[len-1].Role=="user"（len4/0x72657375），
	// 同构第二实例；err→return 10128 @0xe8ac02。
	if len(param.Messages) > 0 && param.Messages[len(param.Messages)-1].Role == "user" {
		inputStr := flattenMessageContent(param.Messages[len(param.Messages)-1].Content)
		if json.Valid([]byte(inputStr)) {
			promptJson := new(PromptJsonStruct) // newobject 0xe8a8f8
			promptParamsMap := map[string]string{}
			if err := json.Unmarshal([]byte(inputStr), promptJson); err == nil &&
				promptJson.PromptId != "" && promptJson.PromptTemplateParams != nil {
				if err := json.Unmarshal(promptJson.PromptTemplateParams, &promptParamsMap); err != nil {
					log.Error(c, []interface{}{"unmarshal prompt template params err", err.Error(), string(promptJson.PromptTemplateParams)})
					return param, err, 10128 // 0xe8ac02 MOV ECX,0x2790
				}
				for key, val := range promptParamsMap {
					promptParamsMapAll[key] = val
				}
			}
		}
	}

	// S3 前缀角色判定（0xe8acd6 段）：system 消息再扁平化+json.Valid → "system"；
	// 否则尾 user 消息 valid → "user"；均否 → ""。
	if len(param.Messages) > 0 && param.Messages[0].Role == "system" {
		if json.Valid([]byte(flattenMessageContent(param.Messages[0].Content))) {
			promptPrefixFlag = "system" // 6B@0x10f2512（len6/立即数 0xe8b389 同型）
		}
	} else if len(param.Messages) > 0 && param.Messages[len(param.Messages)-1].Role == "user" {
		if json.Valid([]byte(flattenMessageContent(param.Messages[len(param.Messages)-1].Content))) {
			promptPrefixFlag = "user" // 4B@0x10ea553
		}
	}

	// S4-S6 system 模板分支（0xe8ae8a-0xe8cbd9 段）：再解析 system PromptJsonStruct →
	// Set×2 → GetPromptTemplate #1（0xe8b0b9）→ 缺省合并 → replaceToolsQueryValue #1
	// （0xe8b333）→ 渲染 → messages[0].Content 写回 + 空渲染弹出尾消息（0xe8ca20 efaceeq）→
	// version/风险收尾 Set。
	if len(param.Messages) > 0 && param.Messages[0].Role == "system" {
		inputStr := flattenMessageContent(param.Messages[0].Content)
		if json.Valid([]byte(inputStr)) {
			promptJson := new(PromptJsonStruct) // newobject 0xe8aeb5
			if err := json.Unmarshal([]byte(inputStr), promptJson); err == nil &&
				promptJson.PromptId != "" && promptJson.PromptTemplateParams != nil {
				if !isDispatch {
					c.Set("system_prompt_id", promptJson.PromptId)                            // 键 16B@0x10fe1d8 @0xe8afd5
					c.Set("system_prompt_tpl_param", string(promptJson.PromptTemplateParams)) // 键 23B@0x11072e9 @0xe8b023
				}
				messageTpl, modelTypeTpl, paramTpl, varParamTpl, _, toolsParamTpl, version, errObj, errCode :=
					m.promptTemplate.GetPromptTemplate(c, promptJson.PromptId) // fun[3]@+0x30 @0xe8b09e；CALL 0xe8b0b9
				if errObj != nil {
					return param, errObj, errCode // 0xe8b52b 段（rdx/r12 直透）
				}
				mergeTemplateDefaults(&param, modelTypeTpl, paramTpl)
				if param.Tools == nil { // cmpq $0,0x9a8 @0xe8b2e9（param+0x50 Tools.ptr）
					tools, errCode2 := m.replaceToolsQueryValue(c, toolsParamTpl, promptParamsMapAll, messageTpl)
					if errCode2 != 0 {
						return param, errors.New("prompt template params miss tools search query "), 10112 // 47B 数据本体@0x1119a48（头表槽 0x1af1b50——P3-2 勘误 R5AA） + 0x2780 @0xe8b516
					}
					param.Tools = tools // 结果回填 0x9a8/0x9b0/0x9b8 @0xe8b338-0xe8b348
				}
				if len(messageTpl) > 0 && messageTpl[0].Role == "system" { // len>0 @0xe8b371 + len6 @0xe8b37a + "syst"/"em" @0xe8b389
					promptPrefixSystem = strings.Split(messageTpl[0].Content, "{{")[0] // tplArr[0]（Ghidra local_7d8/5f0 首元素解引用）
					rendered, err := m.renderTemplateContent(messageTpl[0].Content, promptParamsMapAll, promptParamsMapInSystemTpl, c)
					if err != nil {
						return param, err, 10112 // 0x2780 @0xe8bcf6（fundamental itab 0x1af6520）
					}
					param.Messages[0].Content = rendered            // eface type 0xf3a4c0 @0xe8afe0 邻段
					if rendered == "" && len(param.Messages) >= 1 { // efaceeq ""（0x1af1490 @0xe8ca18）+ cmp $1 @0xe8ca31
						param.Messages = param.Messages[:len(param.Messages)-1] // 弹出尾消息（cap 调整 0x70 步长 @0xe8ca53）
					}
					if !isDispatch {
						c.Set("user_prompt_id_version", version) // 键 22B@0x1105d46 @0xe8cabd（system 分支亦落 user_ 键，asm 直证）
						for _, varsData := range varParamTpl.VarsData {
							if varsData.RiskControl != nil && *varsData.RiskControl == 0 {
								c.Set("is_system_risk_control_pre_"+varsData.Value, false) // 前缀 27B@0x110c828 @0xe8bf6b；false=staticuint64s 0x2212ac0 @0xe8bec5
							}
						}
					}
				}
			}
		}
	}

	// S7-S8 user 模板分支（0xe8b656-0xe8c436 段）：尾 user 消息同构处理，渲染写回
	// messages[len-1].Content；Set user_prompt_id/user_prompt_tpl_param；风险前缀 20B。
	if len(param.Messages) > 0 && param.Messages[len(param.Messages)-1].Role == "user" {
		inputStr := flattenMessageContent(param.Messages[len(param.Messages)-1].Content)
		if json.Valid([]byte(inputStr)) {
			promptJson := new(PromptJsonStruct) // newobject 0xe8b684
			if err := json.Unmarshal([]byte(inputStr), promptJson); err == nil &&
				promptJson.PromptId != "" && promptJson.PromptTemplateParams != nil {
				if !isDispatch {
					c.Set("user_prompt_id", promptJson.PromptId)                            // 键 14B@0x10fbded @0xe8b7a2
					c.Set("user_prompt_tpl_param", string(promptJson.PromptTemplateParams)) // 键 21B@0x1104abf @0xe8b7f4
				}
				messageTpl, modelTypeTpl, paramTpl, varParamTpl, _, toolsParamTpl, version, errObj, errCode :=
					m.promptTemplate.GetPromptTemplate(c, promptJson.PromptId) // CALL 0xe8b881
				if errObj != nil {
					return param, errObj, errCode
				}
				mergeTemplateDefaults(&param, modelTypeTpl, paramTpl)
				if param.Tools == nil { // @0xe8baa9
					tools, errCode2 := m.replaceToolsQueryValue(c, toolsParamTpl, promptParamsMapAll, messageTpl)
					if errCode2 != 0 {
						return param, errors.New("prompt template params miss tools search query "), 10112 // 0x2780 @0xe8c436
					}
					param.Tools = tools
				}
				if len(messageTpl) > 0 && messageTpl[len(messageTpl)-1].Role == "user" { // Role.len==4 @0xe8baa9 邻段 + "user" 立即数
					tplArr2Len := len(strings.Split(messageTpl[len(messageTpl)-1].Content, "}}")) // genSplit②（写回门 len!=0）
					promptPrefixUser = strings.Split(messageTpl[len(messageTpl)-1].Content, "{{")[0]
					rendered, err := m.renderTemplateContent(messageTpl[len(messageTpl)-1].Content, promptParamsMapAll, promptParamsMapInTpl, c)
					if err != nil {
						return param, err, 10112 // 0x2780 @0xe8ced6
					}
					if tplArr2Len != 0 {
						param.Messages[len(param.Messages)-1].Content = rendered // 写回 @0xe8ce0c/0xe8ce29（type 0xf3a4c0/data）
					}
				}
				if !isDispatch {
					c.Set("user_prompt_id_version", version) // @0xe8c037 段
					for _, varsData := range varParamTpl.VarsData {
						if varsData.RiskControl != nil && *varsData.RiskControl == 0 {
							c.Set("is_risk_control_pre_"+varsData.Value, false) // 前缀 20B@0x110355c @0xe8c0b1
						}
					}
				}
			}
		}
	}

	// S9 前缀 token 计数（0xe8bd80 汇合段）：flag=="system" → promptPrefixSystem；
	// =="user" → promptPrefixUser；否则 ""。countrunes 0x468f20 @0xe8bdc0 → Set 键 20B@0x1103570 @0xe8bdd9。
	promptPrefix := ""
	if promptPrefixFlag == "system" {
		promptPrefix = promptPrefixSystem
	} else if promptPrefixFlag == "user" {
		promptPrefix = promptPrefixUser
	}
	c.Set("prompt_prefix_tokens", len([]rune(promptPrefix))) // countrunes + convT64 @0xe8bdc0-0xe8bdc5

	// S10 风险标记收尾（0xe8be18-0xe8cb31 段双迭代）：promptParamsMapAll 键不在
	// InTpl → is_risk_control_pre_*；不在 InSystemTpl → is_system_risk_control_pre_*。
	for key := range promptParamsMapAll {
		if _, ok := promptParamsMapInTpl[key]; !ok {
			c.Set("is_risk_control_pre_"+key, false) // mapaccess2 0xe8be80
		}
	}
	for key := range promptParamsMapAll {
		if _, ok := promptParamsMapInSystemTpl[key]; !ok {
			c.Set("is_system_risk_control_pre_"+key, false) // @0xe8cb31
		}
	}

	// S11 返回（0xe8e1c0 汇合）：param 原样回传，err=nil，errCode=0。
	return param, nil, 0
}

// ---------------------------------------------------------------------------
// replaceToolsQueryValue — FUNC-0xe8e1e0（middle_process_prompt.go:317；234 指令）
// ---------------------------------------------------------------------------

// replaceToolsQueryValue — 工具 query 改写（字段映射矩阵：web_search→WebSearch
// 指针槽/cfg+0x10 SearchQuery；retrieval→Retrieval 指针槽/cfg+0x20 SearchQuery；
// 型判定 Type 字段 len10 0x726165735f626577+0x6863 / len9 0x6176656972746572+'l'；
// 空渲染 → log.Error(["prompt_template_params_miss_tool", query, map]) + 10112）。
func (m *middleware) replaceToolsQueryValue(c gin_core.Context, tools []openai_model_entity.ToolStruct, promptParamsMap map[string]string, messageTpl []adm_manage_api_entity.PromptTemplateMessage) ([]openai_model_entity.ToolStruct, int) {
	for i := range tools {
		val := tools[i] // 48B 元素拷贝 @0xe8e208 段（6 qword）
		if val.Type == "web_search" {
			if val.WebSearch != nil { // 元素第 4 qword @0xe8e230 段
				q := m.getToolsQueryValue(c, val.WebSearch.SearchQuery, promptParamsMap, messageTpl) // 间接 funcval（CALL_COMPUTED）
				if q == "" {
					log.Error(c, []interface{}{"prompt_template_params_miss_tool", val.WebSearch.SearchQuery, promptParamsMap}) // 3 参 @0xe8e3f0 段
					return tools, 10112                                                                                         // ECX=0x2780 @0xe8e3f8 段
				}
				val.WebSearch.SearchQuery = q // *(cfg+0x10)=q（MOV [reg+0x10] 双字 store）
			}
		} else if val.Type == "retrieval" {
			if val.Retrieval != nil { // 元素第 5 qword
				q := m.getToolsQueryValue(c, val.Retrieval.SearchQuery, promptParamsMap, messageTpl)
				if q == "" {
					log.Error(c, []interface{}{"prompt_template_params_miss_tool", val.Retrieval.SearchQuery, promptParamsMap})
					return tools, 10112
				}
				val.Retrieval.SearchQuery = q // *(cfg+0x20)=q
			}
		}
	}
	return tools, 0
}

// ---------------------------------------------------------------------------
// getToolsQueryValue — FUNC-0xe8e6c0（middle_process_prompt.go:342；245 指令）
// ---------------------------------------------------------------------------

// getToolsQueryValue — query 哨兵渲染（哨兵矩阵：16B "user（prompt）"（全角括号
// 0x7088bcef72657375+0xe8e6f7/0xe8e70a 双立即数）→ messageTpl 尾元素 Role=="user"；
// 18B "system（prompt）"（len 门 0x12 @0xe8e7e0 + memequal 0x1100a7d @0xe8e815）→
// 首元素 Role=="system"；渲染 {{k}}→promptParamsMap[k] 全替换（mapiterinit
// 0xe8e899 + strings.Replace 0x514980）→ 剥 "{{#context#}}" 13B；其他 query →
// mapaccess2(promptParamsMap,query) 命中取值 / 未命中空串（0xe8eb30 段））。
func (m *middleware) getToolsQueryValue(c gin_core.Context, query string, promptParamsMap map[string]string, messageTpl []adm_manage_api_entity.PromptTemplateMessage) string {
	_ = c
	render := func(content string) string {
		for key, val := range promptParamsMap {
			content = strings.Replace(content, "{{"+key+"}}", val, -1) // concatstring3 + Replace
		}
		return strings.Replace(content, "{{#context#}}", "", -1) // 13B 标记剥除
	}
	if len(query) == 0x10 && query == "user（prompt）" {
		if len(messageTpl) == 0 {
			return ""
		}
		last := messageTpl[len(messageTpl)-1]
		if last.Role == "user" { // len4/0x72657375 @0xe8e740/0xe8e746
			return render(last.Content)
		}
		return ""
	}
	if len(query) == 0x12 && query == "system（prompt）" {
		if len(messageTpl) == 0 {
			return ""
		}
		first := messageTpl[0]
		if first.Role == "system" { // len6/0x74737973/0x6d65 @0xe8e847-0xe8e863
			return render(first.Content)
		}
		return ""
	}
	if val, ok := promptParamsMap[query]; ok { // mapaccess2_faststr 回退 @0xe8eb30 段
		return val
	}
	return ""
}
