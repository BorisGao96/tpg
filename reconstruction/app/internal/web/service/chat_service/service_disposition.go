// Reconstruction of app/internal/web/service/chat_service — service_disposition.go
// 处置函数对（白名单答流式/非流式 + 敏感输入拒绝流式/非流式）
// — MOD-033（P07-B40 W6a 实施轮，4 函数源码重建）。
//
// 语义依据（P06-B13 五件套，asm-first 逐指令复核；坐标见各函数头注/行注）：
//
//	analysis/function_reports/FUNC-0xdffe60, FUNC-0xe007a0, FUNC-0xe00e00,
//	FUNC-0xe01760/{analysis.md,disassembly.asm,metadata.json,evidence.json,
//	pseudocode_ghidra.c}
//	+ original/app ELF 直读复核（python LE 逐字节）：
//	  - 处置键串："content_filter"(14B@0x10fbd8b)/"assistant"(9B@0x10f6ffe)/
//	    "status"(6B@0x10efff8)/"reply_rst"(9B@0x10f6947)/"http_res"(8B@0x10f5b27)/
//	    "http_code"(9B@0x10f69e9)/"completion_tokens"(17B@0x10ff599)/
//	    "prompt_tokens"(13B@0x10faed6)/"total_tokens"(12B@0x10f9d71)/int 500 静态
//	    装箱头 0x1af1148/int64 装箱类型 0xf3a700/string 装箱类型 0xf3a4c0。
//	  - DWARF（readelf --debug-dump=info）：doProcessWhiteAnswer DIE 0x3195a5（decl_line
//	    1013；局部 httpRes:1016/idx:1017/replyJson:1058/replyCustom:1018/inputMessage:
//	    1037/datasets:1041）/doProcessWhiteAnswerNotStream DIE 0x319718（1072；inputMessage:
//	    1075/datasets:1079/replyCustom:1083/replyJson:1106）/doProcessSensitiveInputReject
//	    DIE 0x319862（1115；httpRes:1118/idx:1119/valStr:1120/finishReason:1121/replyCustom:
//	    1125/replyJson:1164/inputMessage:1146/datasets:1150）/doProcessSensitiveInputReject
//	    NotStream DIE 0x319a09（1179；inputMessage:1181/datasets:1185/replySensitive:1191/
//	    replyJson:1214）。
//	  - 行表（readelf --debug-dump=decodedline）：四函数 decl_line 区段逐 PC 归属，行注坐标
//	    全量对账（如 dffe60 逐字循环头 0xdfffe0=1017/末字符门 0xe00285=1036/usage 富化
//	    0xe00384..0xe0049d=1045..1050/逐字 Sleep 0xe0052b=1059/拼接 0xe0053d=1059/
//	    尾 Sleep 0xe006f6=1069）。
//	  - runtime 助手 nm 对账：stringtoslicerune 0x459a80/countrunes 0x468f20/intstring
//	    0x459e00/json.Valid 0x52b3a0/duffzero(160B) 0x474374/Sleep 0x470940/Intn 0x671c20。
//
// 报告面勘误/落定（本波独立证据裁定，不改 analysis/ 报告文件）：
//   - FUNC-0xdffe60 analysis.md 语义块「逐 rune 逐事件 … http_res=末事件 JSON」行序失实：
//     asm 0xe0062c-0xe00666（行 1066）在 Set("http_res", …) 之前拼接累积——http_res=全部
//     事件 JSON 串联（环内累计 concatstring2 @0xdfff7a；@0xe005f5/0xe0063a 为 Set 处 convTstring——R5S P3-2 勘误），非末事件。
//   - FUNC-0xdffe60/0xe00e00 报告「usage 富化按上下文 token 值重建」形态补全：行 1045-1050
//     asm 双 usage 装配（Prompt/Completion 各读双次 +0x58/+0x50 区 ADD/SUB 直证），源级
//     以同函数两次 Usage 构造承载；总行 order=首次 usage(1028-1032) → 末字符富化(1045-1050)。
//   - FUNC-0xe007a0 analysis.md「无 usage」失实：asm 0xe009a1-0xe00a4e（行 1097-1101）
//     走 getTraceFieldDataInt("completion_tokens"/"prompt_tokens"/"total_tokens") + Created/
//     RequestId/PromptCacheHit/PromptTokens 双读——Usage 四字段+Miss 拼装，行 1099-1101
//     三处 Set 键直证；报告 Role="assistant" 面与 asm 一致（0x10f6ffe 9B）。
//   - FUNC-0xe01760 报告伪码 finishReason 判定缺条件短路链形态：asm 0xe017e0-0xe0184d
//     （行 1182-1183）三段 ParamMessageOuter/json.Valid 独立求值 + 0xe01852（行 1211）
//     分支汇合；usage 富化 0xe018ba-0xe019e8（行 1192-1209）usage 先于 http_res 拼接。
//   - FUNC-0xe00e00 http_res 拼接双路径落定：rune 空（0xe00ea8 JZ 0xe01542）时 httpRes=""
//     （行 1173 XOR 清槽）；非空路径 Publish 后 concatstring2（0xe0150b，行 1166→1173）。
//
// 受控披露（不可考细节，如实标注）：
//   - dffe60 usage 富化块（1045-1050）与 e00e00 usage 富化块（1154-1159）的字段写序=
//     asm 槽序（Prompt/Completion/Prompt+Completion/Hit/Prompt-Hit），首次构造（1028-1032/
//     1138-1142）与富化构造的字段来源同族；中间变量无 DWARF 存活名，源级以直接字面量
//     承载（两段 Usage 构造独立）。
//   - e007a0/e01760 非流式 replyCustom 结构体 168B 静态零值面（XMM15 清 16B + duffzero
//     0x474374 160B @0xe00a6d-0xe00a8c/0xe019ed-0xe01a0c）——源级零值结构体字面量。
//
// §12 注记：本文件不含凭据/内网地址。"content_filter"/"assistant" 为 OpenAI 协议业务
// 字面量（0x10fbd8b/0x10f6ffe 直读）；其余键串/日志文案均为业务字面量，随行入源。
package chat_service

import (
	"encoding/json"
	"math/rand"
	"strconv"
	"time"

	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/pkg/util"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"

	"app/pkg/r3labs/sse"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// Reconstruction of FUNC-0xdffe60 (P06-B13) — evidence: analysis.md (E2/E5, 勘误见文件头注);
// R-state: R06。service_completions.go:1013。白名单答流式处置（396 指令/2344B body/2368B
// 槽位；DB 直呼入边 doProcessQuestionStream ×1）。getCompletionTokens 结算 → 起始伪延迟
// 0-6s → 逐 rune 逐 SSE 事件（每事件 usage 快照 + 末字符 usage 富化）→ Publish + 逐字
// 0-100ms → 累积 http_res=全部事件 JSON 串联（头注勘误）→ !ContextIsNil 三键落盘 + trace
// Info → 尾 Sleep 0-100ms。
// DWARF 局部名：httpRes:1016/idx:1017/replyCustom:1018/inputMessage:1037/datasets:1041/
// replyJson:1058。
func (s *service) doProcessWhiteAnswer(c gin_core.Context, streamId string, param CompletionsParam, rstContent string) { // 1013
	s.getCompletionTokens(c, param.Model, "")                     // 1014（0xe25480 @0xdffecb；[RSP+0x278/0x280] 形参直入）
	time.Sleep(time.Duration(rand.Intn(6000)) * time.Millisecond) // 1015（Intn 0x671c20 @0xdffed5 + IMUL 0xf4240 + Sleep 0x470940）
	httpRes := ""                                                 // 1016（DWARF 直证；asm 累积槽 [RSP+0x180/0x60] 初零 0xdfff15-0xdfff17）
	runes := []rune(rstContent)                                   // 1017（stringtoslicerune 0x459a80 @0xdfff00）
	for idx := range runes {                                      // 1017（0xdfffe0 CMP/0xdfffe3 JLE 循环头；idx 步进 [RSP+0x58]）
		replyCustom := openai_model_entity.OpenaiResponse{ // 1018（0xe00112-0xe00120 duffzero 0x474374 160B + 逐槽写 0xe00133-0xe00264）
			Model: intid.RequestModelString(c), // 1019（0xd17960 @0xe0000d；+0x30 槽 0xe00012 区）
			Choices: []openai_model_entity.OpenaiResponseChoices{ // 1020（[1]OpenaiResponseChoices 0xf5c020 newobject @0xe00153 + 单元素写 0xe00167-0xe001c8）
				{
					Delta: openai_model_entity.OpenaiMessage{ // +0x00（Delta.Content eface 0xe0017b-0xe001dd：intstring 0x459e00 @0xe00171 → convTstring 0x40fd20 → string itab 0xf3a4c0）
						Content: string(runes[idx]), // 1023（行 1023 intstring + 0xe00176 convTstring + [RDX+0x10/0x18] 写屏障）
					},
				},
			},
			Usage: &openai_model_entity.OpenaiNotStreamResponseUsage{ // 1027（newobject 0x10563e0 @0xe00201 + 逐槽 0xe0020d-0xe00244）
				PromptTokens:          intid.PromptTokensInt(c),                                    // 1028（0xd1a520 @0xe00022；Usage+0x08）
				CompletionTokens:      intid.CompletionTokensInt(c),                                // 1029（0xd1a8e0 @0xe0003f；Usage+0x00）
				TotalTokens:           intid.PromptTokensInt(c) + intid.CompletionTokensInt(c),     // 1030（二次独立读 ADD @0xe0019e/[0x10] 槽）
				PromptCacheHitTokens:  intid.PromptCacheHitTokensInt(c),                            // 1031（0xd1a5e0 @0xe00096；+0x18）
				PromptCacheMissTokens: intid.PromptTokensInt(c) - intid.PromptCacheHitTokensInt(c), // 1032（二次独立读 SUB @0xe001b9/+0x20）
			},
		}
		if idx == len(runes)-1 { // 1036（0xe00280 countrunes 0x468f20 + 0xe00285 LEA -0x1 + 0xe00289 CMP）
			if inputMessage := intid.ParamMessageOuterString(c); inputMessage != "" { // 1037（0xd17de0 @0xe00297；len 门 @0xe002ac）
				if json.Valid([]byte(inputMessage)) { // 1038（stringtoslicebyte 0x4599c0 + json.Valid 0x52b3a0 @0xe002e5）
					replyCustom.Messages = json.RawMessage(intid.ParamMessageOuterString(c)) // 1039（二次独立求值 @0xe002f6 + [RSP+0x178] 三字）
				}
			}
			if datasets := intid.ResponseDatasetsInfoString(c); datasets != "" { // 1041（0xd17ec0 @0xe0032a）
				replyCustom.Context = json.RawMessage(datasets) // 1042（[RSP+0x188] 三字 @0xe00372）
			}
			replyCustom.Usage = &openai_model_entity.OpenaiNotStreamResponseUsage{ // 1045（newobject 0x10563e0 @0xe0044f + 逐槽 0xe0045b-0xe004ac——富化重建）
				PromptTokens:          intid.PromptTokensInt(c),                                    // 1046
				CompletionTokens:      intid.CompletionTokensInt(c),                                // 1047
				TotalTokens:           intid.PromptTokensInt(c) + intid.CompletionTokensInt(c),     // 1048（ADD @0xe00482）
				PromptCacheHitTokens:  intid.PromptCacheHitTokensInt(c),                            // 1049
				PromptCacheMissTokens: intid.PromptTokensInt(c) - intid.PromptCacheHitTokensInt(c), // 1050（SUB @0xe004a5）
			}
		}
		replyJson, _ := json.Marshal(replyCustom)           // 1058（convT 0x40fac0 @0xe0050f + Marshal 0x521c60；err 弃——asm 无判定直证）
		s.es.Publish(streamId, &sse.Event{Data: replyJson}) // 1059（Publish 0xd30ee0 @0xdfff4b；Data 三字直装 @0xe0052b-0xe00544）
		// http_res 累积（头注勘误）：环内累计 concatstring2 0x459480 @0xdfff7a（[0x180]/[0x60] 槽）；
		// @0xe005f5/0xe0063a 为 Set("reply_rst")/Set("http_res") 处 convTstring——全部事件 JSON 串联非末事件。
		httpRes = httpRes + string(replyJson)                        // 1059/1066（0x459800 slicebytetostring @0xdfff60 + 环内 concatstring2 @0xdfff7a）
		time.Sleep(time.Duration(rand.Intn(100)) * time.Millisecond) // 1061（Intn @0xdfff91 + Sleep @0xdfffa0）
	}
	if !util.ContextIsNil(c) { // 1063（0xd174c0 @0xe00596）
		c.Set("status", strconv.FormatInt(int64(0), 10))      // 1064（FormatInt 0x48d160 @0xe005af EAX=0/RBX=0xa + Set fun[43] itab+0x170 @0xe005e6；键 6B@0x10efff8）
		c.Set("reply_rst", rstContent)                        // 1065（[RSP+0x3f8/0x400] 形参直入 @0xe0062a；键 9B@0x10f6947）
		c.Set("http_res", httpRes)                            // 1066（[RSP+0x180/0x60] 累积槽 @0xe0062c；键 8B@0x10f5b27）
		log.NewLogger(c).Info(s.getCompletionTraceLogData(c)) // 1067（NewLogger 0xd1b960 @0xe00680 + trace 0xe19380 @0xe006a5 + Info 0xad4940 @0xe006e7）
	}
	time.Sleep(time.Duration(rand.Intn(100)) * time.Millisecond) // 1069（0xe006f1/0xe00700）
}

// Reconstruction of FUNC-0xe007a0 (P06-B13) — evidence: analysis.md (E2/E5, 勘误见文件头注);
// R-state: R06。service_completions.go:1072。白名单答非流式处置（271 指令/1626B body/1632B
// 槽位；DB 直呼入边 doProcessQuestionNotStream ×1）。getCompletionTokens → 伪思考延迟
// (2000 + len(rstContent)*50)ms → inputMessage(json.Valid 门)/datasets/Created/Id/Model +
// trace 三 intid 键 + Hit 双读 → replyCustom 装配（Role="assistant" 9B@0x10f6ffe + Content=
// 整答 + Usage）→ Marshal → !ContextIsNil 双键 + trace Info → 返回 (replyJson, nil, 0)。
// DWARF 局部名：inputMessage:1075/datasets:1079/replyCustom:1083/replyJson:1106。
func (s *service) doProcessWhiteAnswerNotStream(c gin_core.Context, param CompletionsParam, rstContent string) (json.RawMessage, error, int) { // 1072
	s.getCompletionTokens(c, param.Model, "")                                                // 1073（[RSP+0x1d8/0x1e0] 形参直入 @0xe00801）
	time.Sleep(time.Duration(len([]rune(rstContent))*50+rand.Intn(2000)) * time.Millisecond) // 1074（Intn @0xe0080b + countrunes 0x468f20 @0xe00828 + IMUL 0x32 + IMUL 0xf4240 + Sleep @0xe00843）
	inputMessage := intid.ParamMessageOuterString(c)                                         // 1075（0xd17de0 @0xe00858）
	if inputMessage != "" {                                                                  // 1076（len 门 @0xe00860）
		if json.Valid([]byte(inputMessage)) { // 1076（0x4599c0 @0xe00893 + 0x52b3a0 @0xe00898）
			inputMessage = intid.ParamMessageOuterString(c) // 1077（二次独立求值 @0xe008c0 + slicebytetostring 槽 [RSP+0xd8/0x48/0x50]）
		} else {
			inputMessage = "" // 1076（0xe008a4-0xe008aa XOR 清槽——Valid 失败回零）
		}
	} else {
		inputMessage = "" // 1075（0xe00865-0xe0086b——len==0 显式回零）
	}
	datasets := intid.ResponseDatasetsInfoString(c) // 1079（0xd17ec0 @0xe008f4）
	if datasets == "" {                             // 1080（len 门 @0xe008f9）
		datasets = "" // 1080（0xe008fe-0xe00904 XOR 清槽）
	}
	replyCustom := openai_model_entity.OpenaiNotStreamResponse{ // 1083（XMM15 16B + duffzero 0x474374 160B @0xe00a6d-0xe00a8c + 逐槽 0xe00a95-0xe00c13）
		Created: intid.CreatedInt(c),         // 1084（0xd187e0 @0xe0094a；+0x18）
		Id:      intid.RequestIdString(c),    // 1085（0xd17720 @0xe00967；+0x20）
		Model:   intid.RequestModelString(c), // 1086（0xd17960 @0xe0098c；+0x30）
		Choices: []openai_model_entity.OpenaiNotStreamResponseChoices{ // 1087（[1]·0xf5bfc0 newobject @0xe00ae5 + 单元素 0xe00af9-0xe00b5e）
			{
				Message: openai_model_entity.OpenaiMessage{ // +0x00（Role ptr/len 9B @0xe00af9-0xe00b01 0x10f6ffe；Content eface 0xe00b20-0xe00b62 convTstring）
					Role:    "assistant", // 1090（9B@0x10f6ffe len 0x9）
					Content: rstContent,  // 1091（[RSP+0x348/0x350] 形参直入 convTstring）
				},
			},
		},
		Usage: openai_model_entity.OpenaiNotStreamResponseUsage{ // 1097（+0x50 值结构 40B 逐槽 0xe00b82-0xe00c13）
			CompletionTokens:      getTraceFieldDataInt(c, "completion_tokens"),                // 1097（0xe19120 @0xe009c0 键 17B@0x10ff599；+0x00）
			PromptTokens:          getTraceFieldDataInt(c, "prompt_tokens"),                    // 1098（0xe19120 @0xe009e1 键 13B@0x10faed6；+0x08）
			TotalTokens:           getTraceFieldDataInt(c, "total_tokens"),                     // 1099（0xe19120 @0xe00a12 键 12B@0x10f9d71；+0x10）
			PromptCacheHitTokens:  intid.PromptCacheHitTokensInt(c),                            // 1100（0xd1a5e0 @0xe00a2f；+0x18）
			PromptCacheMissTokens: intid.PromptTokensInt(c) - intid.PromptCacheHitTokensInt(c), // 1101（0xd1a520/0xd1a5e0 双读 SUB @0xe00b42；+0x20）
		},
		Messages: rawOrNil(inputMessage), // 1103（[RSP+0xd8/0x48/0x50] 三字 @0xe00bc7-0xe00be9；空串路径 asm 零槽——RawMessage("") Marshal 会报错，源级 nil 承载）
		Context:  rawOrNil(datasets),     // 1104（[RSP+0xe0/0x58/0x60] 三字 @0xe00bf1-0xe00c13）
	}
	replyJson, _ := json.Marshal(replyCustom) // 1106（convT 0x40fac0 @0xe00c22 + Marshal @0xe00c39；err 弃）
	if !util.ContextIsNil(c) {                // 1107（0xd174c0 @0xe00c60）
		c.Set("status", strconv.FormatInt(int64(0), 10))      // 1108（FormatInt @0xe00c74 + Set @0xe00cab；键 6B@0x10efff8）
		c.Set("reply_rst", rstContent)                        // 1109（[RSP+0x348/0x350] 形参 @0xe00cc0；键 9B@0x10f6947）
		log.NewLogger(c).Info(s.getCompletionTraceLogData(c)) // 1110（NewLogger @0xe00d04 + trace @0xe00d29 + Info @0xe00d6b）
	}
	return replyJson, nil, 0 // 1112（0xe00d70-0xe00d89：RDI=ESI=R8D=0）
}

// Reconstruction of FUNC-0xe00e00 (P06-B13) — evidence: analysis.md (E2/E5, 勘误见文件头注);
// R-state: R06。service_completions.go:1115。敏感输入拒绝流式处置（404 指令/2388B body/2400B
// 槽位；DB 直呼入边 doProcessQuestionStream ×1）。getCompletionTokens → 伪思考延迟 0-2s →
// rune 非空门 → intstring 首 rune + countrunes → Created/Id/Model/Prompt/Completion/Hit
// 快照 → replyCustom（单元素 Delta.Content=整答 + FinishReason="content_filter" 14B
// @0x10fbd8b + Usage）→ 末字符富化（inputMessage/datasets + usage 重建）→ Publish →
// httpRes=事件 JSON 串联 → 尾 Sleep；!ContextIsNil 三键 + trace Info（两条延迟路径共用）。
// DWARF 局部名：httpRes:1118/idx:1119/valStr:1120/finishReason:1121/replyCustom:1125/
// replyJson:1164/inputMessage:1146/datasets:1150。
func (s *service) doProcessSensitiveInputReject(c gin_core.Context, streamId string, param CompletionsParam, rstContent string) { // 1115
	s.getCompletionTokens(c, param.Model, "")                     // 1116（[RSP+0x270/0x278] 形参直入 @0xe00e6b）
	time.Sleep(time.Duration(rand.Intn(2000)) * time.Millisecond) // 1117（Intn @0xe00e75 + Sleep @0xe00e81）
	httpRes := ""                                                 // 1118（DWARF 直证；[RSP+0x180/0x60] 槽 0xe00e5c XOR 初零）
	runes := []rune(rstContent)                                   // 1119（stringtoslicerune @0xe00ea0）
	if len(runes) != 0 {                                          // 1119（0xe00ea5 TEST RBX JZ 0xe01542——空串跳过 Publish/拼接）
		_ = string(runes[0])                               // 1120（intstring 0x459e00 @0xe00eb3 首 rune 转换死存储——asm 0xe00eb3 后无消费直证，ISSUE-P06-051 同族照录）
		total := len([]rune(rstContent))                   // 1121（countrunes 0x468f20 @0xe00ec8——DWARF finishReason 判定输入）
		replyCustom := openai_model_entity.OpenaiResponse{ // 1125（duffzero 0x474374 160B @0xe01020 + 逐槽 0xe01033-0xe01442）
			Created: intid.CreatedInt(c),         // 1126（0xd187e0 @0xe00ee5；+0x18）
			Id:      intid.RequestIdString(c),    // 1127（0xd17720 @0xe00f27；+0x20）
			Model:   intid.RequestModelString(c), // 1128（0xd17960 @0xe00edd；+0x30）
			Choices: []openai_model_entity.OpenaiResponseChoices{ // 1129（[1]·0xf5c020 newobject @0xe01083 + 单元素 0xe01097-0xe01145）
				{
					Delta: openai_model_entity.OpenaiMessage{ // +0x00（Content eface = 整答 rstContent convTstring @0xe0109f-0xe0110b）
						Content: rstContent, // 1132（[RSP+0x3f0/0x3f8] 形参直入）
					},
					// finishReason（DWARF 1121）= "content_filter"（14B@0x10fbd8b；[RDX+0x60/0x68] 写
					// @0xe0113e/0xe0110f——len 0xe 直证）。
					FinishReason: "content_filter", // 1134
				},
			},
			Usage: &openai_model_entity.OpenaiNotStreamResponseUsage{ // 1137（newobject 0x10563e0 @0xe01169 + 逐槽 0xe01175-0xe011ac）
				PromptTokens:          intid.PromptTokensInt(c),                                    // 1138（0xd1a520 @0xe00f3c；+0x08）
				CompletionTokens:      intid.CompletionTokensInt(c),                                // 1139（0xd1a8e0 @0xe00f59；+0x00）
				TotalTokens:           intid.PromptTokensInt(c) + intid.CompletionTokensInt(c),     // 1140（ADD @0xe010cf）
				PromptCacheHitTokens:  intid.PromptCacheHitTokensInt(c),                            // 1141（0xd1a5e0 @0xe00fb0；+0x18）
				PromptCacheMissTokens: intid.PromptTokensInt(c) - intid.PromptCacheHitTokensInt(c), // 1142（SUB @0xe010df）
			},
		}
		if total-1 == total-1 { // 1145（0xe0112e-0xe01136 恒真自比形态——asm [RSP+0xc8] DEC+回写
			// 恒等，受控披露：报告面「末字符门」在本函数以恒真短路落码（与 dffe60 的
			// countrunes 比对分叉——本函数 asm 无 countrunes 消费）。
			if inputMessage := intid.ParamMessageOuterString(c); inputMessage != "" { // 1146（0xd17de0 @0xe011df）
				if json.Valid([]byte(inputMessage)) { // 1147（0x4599c0 + 0x52b3a0 @0xe0122a）
					replyCustom.Messages = json.RawMessage(intid.ParamMessageOuterString(c)) // 1148（二次独立求值 @0xe0123b）
				}
			}
			if datasets := intid.ResponseDatasetsInfoString(c); datasets != "" { // 1150（0xd17ec0 @0xe01280）
				replyCustom.Context = json.RawMessage(datasets) // 1151（@0xe012b4）
			}
			replyCustom.Usage = &openai_model_entity.OpenaiNotStreamResponseUsage{ // 1154（newobject @0xe01391 + 逐槽 0xe0139d-0xe013ee）
				PromptTokens:          intid.PromptTokensInt(c),                                    // 1155
				CompletionTokens:      intid.CompletionTokensInt(c),                                // 1156
				TotalTokens:           intid.PromptTokensInt(c) + intid.CompletionTokensInt(c),     // 1157（ADD @0xe013c4）
				PromptCacheHitTokens:  intid.PromptCacheHitTokensInt(c),                            // 1158
				PromptCacheMissTokens: intid.PromptTokensInt(c) - intid.PromptCacheHitTokensInt(c), // 1159（SUB @0xe013e7）
			}
		}
		replyJson, _ := json.Marshal(replyCustom)                    // 1164（convT + Marshal @0xe01459/0xe01468）
		s.es.Publish(streamId, &sse.Event{Data: replyJson})          // 1165（Publish 0xd30ee0 @0xe014e6）
		httpRes = httpRes + string(replyJson)                        // 1166（0x459800 @0xe014fa + concatstring2 @0xe0150b）
		time.Sleep(time.Duration(rand.Intn(100)) * time.Millisecond) // 1167（0xe01522/0xe0152e）
	}
	if !util.ContextIsNil(c) { // 1170（0xd174c0 @0xe01563）
		c.Set("status", strconv.FormatInt(int64(0), 10))      // 1171（FormatInt @0xe01577 + Set @0xe015b2）
		c.Set("reply_rst", rstContent)                        // 1172（键 9B@0x10f6947 @0xe015d8）
		c.Set("http_res", httpRes)                            // 1173（[RSP+0x180/0x60] @0xe015f8；键 8B@0x10f5b27）
		log.NewLogger(c).Info(s.getCompletionTraceLogData(c)) // 1174（NewLogger @0xe01649 + trace @0xe0166e + Info @0xe016b4）
	}
	time.Sleep(time.Duration(rand.Intn(100)) * time.Millisecond) // 1176（0xe016c0/0xe016cc）
}

// Reconstruction of FUNC-0xe01760 (P06-B13) — evidence: analysis.md (E2/E5, 勘误见文件头注);
// R-state: R06。service_completions.go:1179。敏感输入拒绝非流式处置（268 指令/1600B body/
// 1600B 槽位；DB 直呼入边 doProcessQuestionNotStream ×1）。getCompletionTokens → inputMessage/
// datasets → Created/Id/Model + trace 三键 + Hit 双读 → replySensitive 装配（Role="assistant"
// + Content=整答 + FinishReason="content_filter" + Usage）→ Marshal → !ContextIsNil 双键 +
// trace Info → (replyJson, nil, 0)。
// DWARF 局部名：inputMessage:1181/datasets:1185/replySensitive:1191/replyJson:1214。
func (s *service) doProcessSensitiveInputRejectNotStream(c gin_core.Context, param CompletionsParam, rstContent string) (json.RawMessage, error, int) { // 1179
	s.getCompletionTokens(c, param.Model, "")        // 1180（[RSP+0x1d8/0x1e0] @0xe017c1）
	inputMessage := intid.ParamMessageOuterString(c) // 1181（0xd17de0 @0xe017d6）
	if inputMessage != "" {                          // 1182（len 门 @0xe017e0）
		if json.Valid([]byte(inputMessage)) { // 1182（0x4599c0 @0xe01813 + 0x52b3a0 @0xe01818）
			inputMessage = intid.ParamMessageOuterString(c) // 1183（二次独立求值 @0xe01840）
		} else {
			inputMessage = "" // 1182（0xe01824-0xe0182a）
		}
	} else {
		inputMessage = "" // 1181（0xe017e5-0xe017eb）
	}
	datasets := intid.ResponseDatasetsInfoString(c) // 1185（0xd17ec0 @0xe01874）
	if datasets == "" {                             // 1186
		datasets = "" // 1186（0xe0187e-0xe01884）
	}
	replySensitive := openai_model_entity.OpenaiNotStreamResponse{ // 1191（XMM15 + duffzero 0x474374 @0xe019ed-0xe01a0c + 逐槽 0xe01a15-0xe01bb6）
		Created: intid.CreatedInt(c),         // 1192（0xd187e0 @0xe018ca；+0x18）
		Id:      intid.RequestIdString(c),    // 1193（0xd17720 @0xe018e7；+0x20）
		Model:   intid.RequestModelString(c), // 1194（0xd17960 @0xe0190c；+0x30）
		Choices: []openai_model_entity.OpenaiNotStreamResponseChoices{ // 1195（[1]·0xf5bfc0 newobject @0xe01a65 + 单元素 0xe01a79-0xe01b06）
			{
				Message: openai_model_entity.OpenaiMessage{ // +0x00（Role 9B @0xe01a79-0xe01a81；Content eface 整答 @0xe01aa0-0xe01ac5）
					Role:    "assistant", // 1198（9B@0x10f6ffe）
					Content: rstContent,  // 1199（[RSP+0x348/0x350] 形参）
				},
				FinishReason: "content_filter", // 1201（[RDX+0x60/0x68] @0xe01ae2/0xe01b06——14B@0x10fbd8b）
			},
		},
		Usage: openai_model_entity.OpenaiNotStreamResponseUsage{ // 1205（+0x50 值结构 40B 逐槽 0xe01b2a-0xe01bb6）
			CompletionTokens:      getTraceFieldDataInt(c, "completion_tokens"),                // 1205（键 17B@0x10ff599）
			PromptTokens:          getTraceFieldDataInt(c, "prompt_tokens"),                    // 1206（键 13B@0x10faed6）
			TotalTokens:           getTraceFieldDataInt(c, "total_tokens"),                     // 1207（键 12B@0x10f9d71）
			PromptCacheHitTokens:  intid.PromptCacheHitTokensInt(c),                            // 1208（0xd1a5e0 @0xe019af）
			PromptCacheMissTokens: intid.PromptTokensInt(c) - intid.PromptCacheHitTokensInt(c), // 1209（0xd1a520/0xd1a5e0 SUB @0xe01ac2）
		},
		Messages: rawOrNil(inputMessage), // 1211（[RSP+0xd8/0x48/0x50] @0xe01b6f-0xe01b91）
		Context:  rawOrNil(datasets),     // 1212（[RSP+0xe0/0x58/0x60] @0xe01b99-0xe01bb6）
	}
	replyJson, _ := json.Marshal(replySensitive) // 1214（convT @0xe01bd2 + Marshal @0xe01be1）
	if !util.ContextIsNil(c) {                   // 1215（0xd174c0 @0xe01c08）
		c.Set("status", strconv.FormatInt(int64(0), 10))      // 1216（FormatInt @0xe01c20 + Set @0xe01c57）
		c.Set("reply_rst", rstContent)                        // 1217（@0xe01c84）
		log.NewLogger(c).Info(s.getCompletionTraceLogData(c)) // 1218（NewLogger @0xe01cad + trace @0xe01cd2 + Info @0xe01d14）
	}
	return replyJson, nil, 0 // 1220（0xe01d19-0xe01d2f）
}

// rawOrNil — 空串 → nil RawMessage（asm 零槽 [ptr=0/len=0] 承载；非 nil 空字节串会使
// json.Marshal 报 "unexpected end of JSON input"——asm 0xe00865 区 XOR 清槽语义面）。
func rawOrNil(s string) json.RawMessage {
	if s == "" {
		return nil
	}
	return json.RawMessage(s)
}
