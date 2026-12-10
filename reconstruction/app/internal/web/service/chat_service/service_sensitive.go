// Reconstruction of app/internal/web/service/chat_service — service_sensitive.go 敏感链服务侧
// helpers（LLM 安全复审门/多模态文本·图片提取/图片 base64 瘦身/消息脱敏/问题切分/SSE 拼接门）
// — MOD-033（P07-B40 W4 实施轮，7 函数源码重建 + 3 类型面）。
//
// 语义依据（P06-B13 五件套，asm-first 逐指令复核；坐标见各函数头注/行注）：
//
//	analysis/function_reports/FUNC-0xe1d740, FUNC-0xe1df80, FUNC-0xe1e5e0,
//	FUNC-0xe1e9a0, FUNC-0xe1f340, FUNC-0xe1f940, FUNC-0xe259c0/{analysis.md,
//	disassembly.asm,metadata.json,evidence.json,pseudocode_ghidra.c}
//	+ original/app ELF 直读复核（python LE 逐字节）：
//	  - isNeedSafeReview："a616649719694753792"(19B@0x110279e len 0x13)/"user"(4B@0x10ea553)/
//	    "user_"(5B@0x10ef2b4)/RequestModelParam 静态模板 0x1b03f58..0x1b03f98 72B 直读
//	    （Model="360gpt-pro" 10B@模板 +0x00、ContentFilter=false 模板+0x28、MaxTokens=512
//	    模板+0x30、Messages 零头 +0x10 被动态覆写）/log 文案头 "is need safe review marshal
//	    param err"(0x1af4020)/"unmarshal llm model response err res:"(0x1af1b90)/
//	    "unmarshal llm model response map err res:"(0x1af1ba0)/判等词对 "Sensitive"/
//	    "Dangerous"（0x76697469736e6553+'e'/0x756f7265676e6144+'s' 立即数内联，无 rodata VA）。
//	  - getMultiModalText/getImgUrl/trimMessagesImgBase64：键 "type"(4B@0x10ea543)/
//	    "text"(4B@0x10ea55f)/"image_url"(9B@0x10f692c)/"url"(3B@0x10e98fe)+判等静态串头
//	    "text"(0x1af1ae0)/"image_url"(0x1af1920)/"data:image/"(11B@0x10f8cea)/
//	    ";base64,"(8B@0x10f5637)。
//	  - needConcat：8 前缀 "<"(1B@0x1aedc70)/"<<"(2B@0x10e910c)/"<<var"(5B@0x10ef2be)/
//	    "<<var_"(6B@0x10f2974)/"v"(1B@0x1aedb30)/"va"(2B@0x10e9164)/"var"(3B@0x10e9a45)/
//	    "var_"(4B@0x10ea9f3)/"__goto__串">>"(2B@0x10e910e)/正则 "^.*var_[a-zA-Z0-9_]{1,50}$"
//	    (26B@0x110b9e9)/空串静态头 0x1af1490{0,0}。
//	  - DWARF（readelf --debug-dump=info）：DIE 0x31fa58/0x31fc0d/0x31fd5b/0x31fe72/
//	    0x32006e/0x3201fb/0x321597；局部名全量见各函数头注；inline：strconv.Itoa@3707
//	    (0x21b7cf)/util.String@3729(0x826c42)/util.String@3765、3729、3826、3827、3856、4468。
//	  - goresym Types：PromptJsonStruct 0xfee600/PromptTemplateParam 0xfc76a0/
//	    RequestModelParam 0x10565a0（字段序/tag 原文直证）；[]Message 0xf286a0/
//	    [1]Message 0xf52160/OpenaiNotStreamResponse 0x107e860/*·0xf15620/judge 匿名结构体
//	    0x10031a0（*·0xf2cbc0）/OpenaiResponse 0x10978a0/*·0xf156a0/[]any 0xf29fe0/
//	    map[string]any 0xf8c800/hash 0x778cdb8(string)/0xd99de76([]any)/0x38a195a4(map)。
//
// 签名裁定（DWARF 原型）：
//   - isNeedSafeReview (s, c, replyRst string) bool——W3 前向声明签名正确，本波以实体替换
//     （service_trace_log.go 前置声明块已随本波摘除，func1 调用点注记同步改写）。
//   - getMultiModalText/getImgUrl/getSplitMessages (messages []Message) ([]string, int)；
//     trimMessagesImgBase64 (messages) []Message；messagesDataMask (messages, input,
//     mask string) []Message；needConcat (bufferData []*sse.Event) bool。
//
// 报告面勘误/落定（本波独立证据裁定，不改 analysis/ 报告文件）：
//   - FUNC-0xe1d740 analysis.md:33 判等词对第二串 "Dangers" 失实：0x756f7265676e6144
//     LE 直读 = "Dangerou"+'s' = "Dangerous"（9B），asm 0xe1dc82-0xe1dc95 双段比对直证
//     ——hex/十进制换算缺陷族（P06 报告面既知），本文件按 asm。
//   - FUNC-0xe1d740 analysis.md:20/25/31 log 键下划线拼写失实：ELF 直读三文案均含空格
//     （"is need safe review marshal param err"/"unmarshal llm model response err res:"/
//     "unmarshal llm model response map err res:"），非 "is_need_safe_review_*"。
//   - FUNC-0xe1d740 analysis.md 未决 1（replyRst 未被引用）落定：asm 0xe1d7c6-0xe1d7de
//     将形参 replyRst（[RSP+0x1c8/0x1d0]）写入 PromptJsonStruct.PromptTemplateParams.Text
//     槽（[RSP+0xe8/0xf0]）——判别对象即 replyRst 本体，经 "prompt_id" 固定 prompt +
//     360gpt-pro 判别调用闭环。
//   - FUNC-0xe1f940 analysis.md 伪码「if idx == splitIdx { splitIdx = len(out) }」单变量
//     形态失实：DWARF 双变量直证 splitIdx:3871（返回值，初值 0）/splitIdxInner:3872
//     （getMultiModalText 第二返回值）；asm 0xe1fa12 恒与 splitIdxInner 比对（[RSP+0x60]
//     只读）、写 R9=splitIdx 槽（0xe1fa1f CMOVZ）——重映射不回写比对基准。
//   - FUNC-0xe1f940 analysis.md 伪码「cut := -1 … if cut >= 0」运行期判定形态失实：asm
//     0xe1ff91 命中路径直跳切分（无 endIdx 读）、0xe1fc6c 扫描耗尽路径恒切 300（无任何
//     条件加载）——源级以 labeled continue 承载双切分路径，endIdx 见受控披露。
//
// 受控披露（不可考细节，如实标注）：
//   - getSplitMessages endIdx（DWARF 3868）：全函数无 asm 活性迹（无独立栈槽/寄存器读）。
//     本文件按「命中分支写 endIdx=i+1（其后读恒同槽折叠，DCE 等价）+ labeled continue」
//     形态落码——Go 局部变量必须被使用，该写形态是唯一同时满足（a）DWARF 保留名、
//     （b）asm 无 endIdx 运行期判定、（c）双切分路径直跳结构的最小源级承载；原用途不可考。
//   - isNeedSafeReview rstMap 为匿名结构体（goresym 0x10031a0 无类型名），tag
//     type/safety/topic 由类型描述符直证；第三字段 Topic 参与解析不参与判定（asm 恒读
//     前 2 字段 0xe1dc50-0xe1dc95）。
//   - messagesDataMask []any 分支的死存储：asm 0xe1f6f2 Replace 后仅 convTstring
//     （0xe1f6f7）即弃（0xe1f700 回迭代），全函数 0 处 mapassign（grep 直证）——源级以
//     「val3 = strings.Replace(...)（range 变量重赋值，装箱后无后续读）」承载；行为事实
//     = 多分片消息 "text" 值实际不被脱敏，仅 string 型 content 生效。ISSUE-P06-051 保持
//     OPEN，不修正。
//   - needConcat json.Unmarshal err 丢弃（asm 0xe25a40 后无 TEST 直证）——照录。
//
// §12 注记：本文件不含凭据/内网地址。"a616649719694753792"（19B 数字串）为 ELF 直读的
// 判别 prompt 业务路由标识（0x110279e）；"360gpt-pro" 为判别模型名业务字面量（模板
// 0x1b03f58 直读）；其余键串/正则/断点字符均为业务字面量，随行入源。
package chat_service

import (
	"encoding/json"
	"regexp"
	"strconv"
	"strings"

	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/pkg/util"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"

	"app/pkg/r3labs/sse"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// PromptJsonStruct — LLM 判别 prompt 载荷（goresym Types VA 0xfee600/32B；字段序/tag 原文
// 直证）。asm 0xe1d7ab-0xe1d7de 栈装配：+0x00 PromptId="a616649719694753792"（19B
// @0x110279e）、+0x10 PromptTemplateParams.Text=replyRst 形参直写。
type PromptJsonStruct struct {
	PromptId             string              `json:"prompt_id"`
	PromptTemplateParams PromptTemplateParam `json:"prompt_template_params"`
}

// PromptTemplateParam — prompt 模板参数壳（goresym Types VA 0xfc76a0/16B；单字段 Text）。
type PromptTemplateParam struct {
	Text string `json:"text"`
}

// RequestModelParam — llm_model_repo.GetResult 请求参数（goresym Types VA 0x10565a0/72B；
// 字段序/tag 原文直证）。asm 0xe1d8d8-0xe1d985 静态模板 0x1b03f58 72B 装配 + Messages
// 槽（+0x10 RawMessage）覆写 messagesJson、User 槽（+0x38）覆写 "user_"+itoa(qid)；
// ContentFilter 模板零值（+0x28 字节 0 直读）。
type RequestModelParam struct {
	Model         string          `json:"model"`
	Messages      json.RawMessage `json:"messages"`
	ContentFilter bool            `json:"content_filter"`
	MaxTokens     int             `json:"max_tokens"`
	User          string          `json:"user"`
}

// Reconstruction of FUNC-0xe1d740 (P06-B13) — evidence: analysis.md (E1/E2, 勘误见文件头注);
// R-state: R06。service_completions.go:3670。LLM 安全复审判定（418 指令/2085B body/2112B
// 槽位；DB 唯一入边 getCompletionTraceLogData.func1 @0xe1d027）。固定 prompt（prompt_id
// =a616649719694753792）+ replyRst 作判别载荷 → 360gpt-pro 判别 → 应答 content 扁平化后
// 解析 {"type","safety","topic"} → Type=="Sensitive" && Safety=="Dangerous"。一切错误
// fail-open 返 false（Marshal/GetResult/Unmarshal/Choices 空/解析失败五路，前两类+解析
// 类打 log.Error，GetResult 错误静默——asm 0xe1da91 JNZ 0xe1dc14 无 log 直证）。
// DWARF 局部名：&response:3671/promptContent:3679/promptContentJson:3685/messagesJson:
// 3701/params:3702/paramJson+err:3709/res:3714/&rstMap:3724（lexical block）。
func (s *service) isNeedSafeReview(c gin_core.Context, replyRst string) bool {
	response := openai_model_entity.OpenaiNotStreamResponse{} // 3671（0xe1d785 newobject 0x107e860；&response DWARF 直证）
	promptContent := PromptJsonStruct{                        // 3679（0xe1d7ab-0xe1d7de 栈装配）
		PromptId:             "a616649719694753792",               // 19B@0x110279e len 0x13
		PromptTemplateParams: PromptTemplateParam{Text: replyRst}, // +0x10 ← [RSP+0x1c8/0x1d0] 形参（0xe1d7c6-0xe1d7de 直写——未决 1 落定）
	}
	promptContentJson, _ := json.Marshal(promptContent) // 3685（0xe1d7fa convT 0xfee600 + 0xe1d804 Marshal；err 弃——asm 无判定直证）
	// messages 变量无 DWARF DIE（编译器折叠进 Marshal 实参——[1]Message 0xf52160 newobject
	// 0xe1d816 + convTslice 0x40fdc0 0xe1d893 形态直证），源级以内联字面量承载。
	messagesJson, _ := json.Marshal([]openai_model_entity.Message{{ // 3701（0xe1d8a2 Marshal []Message 0xf286a0；err 弃）
		Role:    "user",                    // 4B@0x10ea553（0xe1d82d-0xe1d83c）
		Content: string(promptContentJson), // 0xe1d84e slicebytetostring + 0xe1d853 convTstring → eface{0xf3a4c0}
	}})
	params := RequestModelParam{ // 3702（0xe1d8d8-0xe1d91b 模板 0x1b03f58 72B + 0xe1d923-0xe1d96e 双槽覆写）
		Model:    "360gpt-pro", // 模板 +0x00 10B 直读
		Messages: messagesJson, // +0x10 RawMessage ← json2（0xe1d92b-0xe1d945 三字覆写）
		// ContentFilter 模板零值不写（+0x28 字节 0——asm 静态模板直读）
		MaxTokens: 512,                                        // 模板 +0x30 = 0x200 直读
		User:      "user_" + strconv.Itoa(intid.AdmQidInt(c)), // 3707（0xe1d95a-0xe1d961 concatstring2 0x459480 "user_" 5B@0x10ef2b4 + FormatInt(·,10) 0x48d160；AdmQidInt 0xd1aa60 @0xe1d8c9；strconv.Itoa 内联 DIE 0x21b7cf call_line 3707）
	}
	paramJson, err := json.Marshal(params) // 3709（0xe1d985 convT 0x10565a0 + 0xe1d994 Marshal）
	if err != nil {                        // 0xe1d9a0 TEST RDI
		log.Error(c, "is need safe review marshal param err", err.Error()) // 0xe1d9bf-0xe1da45（[2]iface 0xf4c320；err.Error() fun[0] 间接 0xe1d9b0；文案头 0x1af4020）
		return false                                                       // 0xe1da4a XOR EAX
	}
	res, err, _ := s.llmModelApi.GetResult(c, paramJson, false) // 3714（0xe1da55-0xe1da8e：s+0xe8 itab fun[0]+0x18 间接；R9D=0=useUserToken；res=json.RawMessage DWARF 0x95dcf；第三返回 DX 弃）
	if err != nil {                                             // 0xe1da91 TEST RDI → 静默 fail-open（无 log——asm 直证）
		return false // 0xe1dc14
	}
	err = json.Unmarshal(res, &response) // 0xe1dab3 CALL 0x51b400（v.tab 0xf15620）
	if err != nil {                      // 0xe1dac0 TEST RAX
		log.Error(c, "unmarshal llm model response err res:", string(res)) // 0xe1db7a-0xe1dc09（string(res) = slicebytetostring([RSP+0x78]/[0x38]）；文案头 0x1af1b90）
		return false
	}
	if len(response.Choices) > 0 { // 0xe1dac9-0xe1dad6（CMP [resp+0x8],0 JZ → false；Choices@+0x00）
		// rstMap 判别结果匿名结构体（goresym 0x10031a0；tag 由类型描述符原文直证）。
		rstMap := struct {
			Type   string `json:"type"`
			Safety string `json:"safety"`
			Topic  string `json:"topic"`
		}{} // 3724（0xe1dadc newobject 0x10031a0；lexical block DWARF 直证）
		// util.String 内联（DIE 0x826c42 call_line 3729；W2 交付面）：string 直通/[]any
		// 连接（map[string]interface{} 值迭代 0xe1dd48-0xe1def0，mapiterinit 0x4141c0 +
		// mapiternext 0x414460）/其余 ""——逐指令与 W2 三副本互证。
		err = json.Unmarshal([]byte(util.String(response.Choices[0].Message.Content)), &rstMap) // 3729（0xe1dc2a stringtoslicebyte 0x4599c0 + 0xe1dc46 Unmarshal v.tab 0xf2cbc0；Choices[0].Message@elem+0x00、Content@+0x10）
		if err != nil {                                                                         // 0xe1dc4b TEST RAX
			log.Error(c, "unmarshal llm model response map err res:", string(res)) // 0xe1dca5-0xe1dd40（文案头 0x1af1ba0）
			return false
		}
		// 判等词对立即数内联：Type len==9 + 0x76697469736e6553+"e"（0xe1dc5f-0xe1dc75）、
		// Safety len==9 + 0x756f7265676e6144+"s"（0xe1dc7e-0xe1dc95）——报告面 "Dangers"
		// 拼写勘误见头注。Topic 不参与判定。
		return rstMap.Type == "Sensitive" && rstMap.Safety == "Dangerous" // 0xe1dc97 MOV EAX,0x1 / 其余 0xe1dc1f XOR EAX
	}
	return false // 0xe1dad6 JZ 0xe1dc1f
}

// Reconstruction of FUNC-0xe1df80 (P06-B13) — evidence: analysis.md (E2); R-state: R06
// service_completions.go:3751。多模态消息文本提取（334 指令/1605B body/1632B 槽位；DB 唯一
// 入边 getSplitMessages @0xe1f965）。string content 直取；[]any content 逐元素硬断言
// map[string]interface{}（非 map 即 panic——语言级断言，非受控占位），m["type"]=="text"
// 命中取 util.String(m["text"]) 追加；splitIdx = 末消息处理前 textArr 长度（末消息首片在
// 输出数组前的存量下标，供 getSplitMessages 重映射）。DWARF 局部名：textArr:3752/
// splitIdx:3753/idx,val:3754/val2:3762。
func getMultiModalText(messages []openai_model_entity.Message) ([]string, int) {
	textArr := []string{}            // 3752（zerobase 空切片 0x2298dc0 @0xe1dfb3）
	splitIdx := 0                    // 3753（XOR R8D @0xe1e61a 同族）
	for idx, val := range messages { // 3754（0xe1dfcc 循环头 CMP RBX,RCX；+0x70 步进 Message 112B；duffcopy 0x4746de 栈副本 @0xe1dff0）
		if idx == len(messages)-1 { // 0xe1dff9 LEA R11,[RBX-0x1] + 0xe1e005-0xe1e008 CMOVZ R8,R10——末消息处理前置位（asm 序直证）
			splitIdx = len(textArr)
		}
		switch v := val.Content.(type) { // 0xe1e040 hash 0x778cdb8 / 0xe1e100 hash 0xd99de76（Content@副本+0x10）
		case string:
			textArr = append(textArr, v) // 0xe1e05d INC R10 + 0xe1e088 growslice 0x4556e0 + 0xe1e0cc-0xe1e0ea 写屏障存 [len-1]
		case []interface{}:
			for _, val2 := range v { // 3762（0xe1e1ad 内层循环）
				// 硬断言（0xe1e1c4 失配 → panicdottype 0x40f940 @0xe1e585——语言级 panic，
				// 非占位；asm 恒无 ok 形态旁路直证）。
				m := val2.(map[string]interface{})
				if m["type"] == "text" { // 0xe1e1fc mapaccess1_faststr 0x4176c0 键 4B@0x10ea543 + 0xe1e241 efaceeq 0x4088c0 vs "text"（静态串头 0x1af1ae0）
					textArr = append(textArr, util.String(m["text"])) // 3765（0xe1e283 mapaccess 键 4B@0x10ea55f + util.String 内联 call_line 3765——string/[]any 扁平/其余 "" 三岔 0xe1e2a0-0xe1e4c0）+ append 0xe1e349
				}
			}
		}
	}
	return textArr, splitIdx // 0xe1e14b（RAX:RBX:RCX=textArr、RDI=splitIdx）
}

// Reconstruction of FUNC-0xe1e5e0 (P06-B13) — evidence: analysis.md (E2); R-state: R06
// service_completions.go:3773。多模态消息图片 URL 提取（199 指令/943B body/960B 槽位；DB
// 唯一入边 processSensitiveQuestionNew @0xe1ffe0，D 组）。仅 []any content 参与处理；元素
// 硬断言 map；m["type"]=="image_url" 且 m["image_url"] 为 map（软断言，失配 nil 跳过——
// nil map 读安全语义面）且 imageUrl["url"] 非空且为 string（硬断言，非 string 即 panic）
// 时追加。splitIdx 同 getMultiModalText 口径。DWARF 局部名：imageUrlArr:3774/splitIdx:
// 3775/idx,val:3776/imageContent:3780/val2:3782/imageUrl:3786。
func getImgUrl(messages []openai_model_entity.Message) ([]string, int) {
	imageUrlArr := []string{}        // 3774
	splitIdx := 0                    // 3775
	for idx, val := range messages { // 3776（0xe1e62c 循环头；duffcopy 0x4746de @0xe1e64c）
		if idx == len(messages)-1 { // 0xe1e655-0xe1e65c CMOVZ R8,RDX——末消息处理前置位
			splitIdx = len(imageUrlArr)
		}
		// 软断言（0xe1e667 tab==0xf29fe0 判定，失配跳过——string content 显式排除面）。
		imageContent, ok := val.Content.([]interface{})
		if ok {
			for _, val2 := range imageContent { // 3782（0xe1e702 内层循环）
				m := val2.(map[string]interface{}) // 0xe1e719 失配 → panicdottype 0x40f940 @0xe1e954（硬断言）
				if m["type"] == "image_url" {      // 0xe1e756 mapaccess 键 4B@0x10ea543 + 0xe1e796 efaceeq vs "image_url"（静态串头 0x1af1920）
					// 软断言（0xe1e82c tab==0xf8c800；失配 → nil——0xe1e837 XOR ESI——
					// 下游 nil map 读返回零值槽，tab==0 跳过，语义等价 ok 形态）。
					imageUrl, ok2 := m["image_url"].(map[string]interface{})
					if ok2 {
						if url := imageUrl["url"]; url != nil { // 0xe1e853 mapaccess 键 3B@0x10e98fe + 0xe1e858 tab 判空（eface nil ⇔ tab==0 单字判定）
							imageUrlArr = append(imageUrlArr, url.(string)) // 0xe1e8a6 硬断言 string（失配 → panicdottype @0xe1e945）+ 0xe1e8f6 growslice + 写屏障
						}
					}
				}
			}
		}
	}
	return imageUrlArr, splitIdx // 0xe1e6ad
}

// Reconstruction of FUNC-0xe1e9a0 (P06-B13) — evidence: analysis.md (E2); R-state: R06
// service_completions.go:3813。图片 base64 载荷瘦身（516 指令/2457B body/2464B 槽位；DB
// 唯一入边 Completions @0xdf588c，作用于深拷贝 tmpParam.Messages）。原地改写并返回 messages：
// []any content 的 image_url 分片若 url 含 "data:image/" 且按 ";base64," 恰好两段，则剥除
// base64 载荷保留头。url 扁平化两次独立求值（asm 0xe1ec83 与 0xe1ed48 双 mapaccess+双
// util.String 直证，照录）；每个分片元素无条件写回 imageContent[key2]（0xe1ee59 路径汇合
// 直证），整片处理后 messages[key].Content 回写。DWARF 局部名：key,val:3814/imageContent:
// 3819/key2,val2:3821/imageContentDetail:3822/imageContentUrl:3824/urlArr:3827。
func trimMessagesImgBase64(messages []openai_model_entity.Message) []openai_model_entity.Message {
	for key, val := range messages { // 3814（0xe1e9e4 循环头；duffcopy 0x4746de @0xe1ea0a）
		// 软断言（0xe1ea20 tab 判空 + 0xe1ea2d string 排除 + 0xe1ea4e []any 判定）。
		imageContent, ok := val.Content.([]interface{}) // 3819（Content@副本+0x10 → data 槽 [RSP+0x138] 三字展开 0xe1ea72-0xe1ea92）
		if ok {
			for key2, val2 := range imageContent { // 3821（0xe1eb21 内层循环）
				imageContentDetail := val2.(map[string]interface{}) // 3822（0xe1eb37 失配 → panicdottype @0xe1f2fb 硬断言）
				if imageContentDetail["type"] == "image_url" {      // 0xe1eb59 mapaccess 键 4B@0x10ea543 + 0xe1eb8b efaceeq vs "image_url"（0x1af1920）
					// 软断言（0xe1ebcc tab==0xf8c800；失配 EDX=0 跳过 url 逻辑——写回仍达）。
					imageContentUrl, ok2 := imageContentDetail["image_url"].(map[string]interface{}) // 3824（0xe1ebc0 mapaccess 键 9B@0x10f692c）
					if ok2 {
						// 两次独立 flatten+取值（asm 双 mapaccess 双 util.String 直证，照录）：
						// 第一次仅作 "data:image/" 存在性门，第二次供 Split。
						if strings.Contains(util.String(imageContentUrl["url"]), "data:image/") { // 3826（0xe1ec89 util.String 内联 call_line 3826 + 0xe1ec95 Index 0x515200 键 11B@0x10f8cea；Contains 内联形态）
							urlArr := strings.Split(util.String(imageContentUrl["url"]), ";base64,") // 3827（0xe1ed48 二次 util.String + 0xe1ed63 genSplit 0x511740 n=-1 sepSave=0 键 8B@0x10f5637）
							if len(urlArr) == 2 {                                                    // 0xe1ed68 CMP RBX,0x2
								imageContentUrl["url"] = urlArr[0] + ";base64,"   // 0xe1ed72-0xe1edf1（concatstring2 0x459480 + convTstring + mapassign_faststr 0x417e60 键 3B@0x10e98fe 写屏障）
								imageContentDetail["image_url"] = imageContentUrl // 0xe1edf2-0xe1ee47（mapassign 键 9B@0x10f692c）
							}
						}
					}
				}
				imageContent[key2] = imageContentDetail // 0xe1ee59-0xe1eea8 无条件写回（mapassign 键即下标寻址 [RSP+0x90]+key2*16）
			}
			messages[key].Content = imageContent // 0xe1eead-0xe1eef3（convTslice 0x40fdc0 装箱 + 写屏障 [messages+key*0x70+0x10/0x18]）
		}
	}
	return messages // 0xe1eac5（RAX=原 ptr、len/cap 原样——原地语义）
}

// Reconstruction of FUNC-0xe1f340 (P06-B13) — evidence: analysis.md (E2/E3, ISSUE-P06-051);
// R-state: R06。service_completions.go:3845。消息脱敏（315 指令/1533B body/1536B 槽位；DB
// 唯一入边 processSensitiveInput @0xe02ae0，C 组）。string content 整体 Replace 后回写
// messages[idx].Content；[]any content 的 map 分片按 key3=="text" 取 val3 扁平化后 Replace，
// 结果装箱即弃——死存储（ISSUE-P06-051，asm 0xe1f6f7 convTstring 后 0xe1f700 回迭代、全函数
// 0 mapassign 直证），多分片消息 text 值实际不被脱敏。保持 OPEN 不修正。DWARF 局部名：
// idx,val:3846/val2:3851/key3,val3:3854。
func messagesDataMask(messages []openai_model_entity.Message, input string, mask string) []openai_model_entity.Message {
	for idx, val := range messages { // 3846（0xe1f3aa 循环头；duffcopy 0x4746de @0xe1f3ce）
		switch content := val.Content.(type) { // 0xe1f402 hash 0x778cdb8 string / 0xe1f4e5 hash 0xd99de76 []any
		case string:
			messages[idx].Content = strings.Replace(content, input, mask, -1) // 3849（0xe1f442 Replace 0x514980 R9=-1 + 0xe1f447 convTstring + 0xe1f460-0xe1f485 写屏障回写 [messages+idx*0x70+0x10/0x18]）
		case []interface{}:
			for _, val2 := range content { // 3851（0xe1f540 内层循环）
				if m, ok := val2.(map[string]interface{}); ok { // 0xe1f552 hash 0x38a195a4 软断言（失配跳过——本函数无 panicdottype 直证）
					for key3, val3 := range m { // 3854（0xe1f5a2 mapiterinit 0x4141c0 + 0xe1f5c0 mapiternext 0x414460）
						if key3 == "text" { // 0xe1f5d6 len==4 + 0xe1f5e0 dword 0x74786574（"text" 立即数）
							// ISSUE-P06-051 死存储：Replace 结果装箱进 val3（range 变量重赋值）
							// 后无任何读——asm 0xe1f6f7 convTstring 后 0xe1f700 直回迭代、
							// 0 mapassign。按 asm 语义照录，不加 map 写回（受控占位规则
							// 禁止静默修正）。
							val3 = strings.Replace(util.String(val3), input, mask, -1) // 3856（0xe1f6c5 Replace + util.String 内联 call_line 3856；string 直通/[]any 0xe1f70c 扁平/其余 ""）
						}
					}
				}
			}
		}
	}
	return messages // 0xe1f526（原地返回）
}

// Reconstruction of FUNC-0xe1f940 (P06-B13) — evidence: analysis.md (E2, 勘误见文件头注);
// R-state: R06。service_completions.go:3867。问题切分（361 指令/1691B body/1696B 槽位；DB
// 唯一入边 processSensitiveQuestionNew @0xe1ffe0，D 组）。先经 getMultiModalText 取全量
// 文本片与末消息片起点，逐片按 ≤300 rune 重切：≥301 rune 的片在 [250,299] 逆向找首个断点
// 字符（'。'(e3 80 82)/'，'(ef bc 8c)/','(0x2c)/'.'(0x2e)——asm 0xe1fecf-0xe1ff88 四次独立
// intstring 0x459e00 转换 + 立即数比对直证），命中切 [:i+1] 并以余段续切；扫描耗尽恒切
// [:300]/[300:]（asm 0xe1fc6c-0xe1fc7f 无条件路径直证）；余段尾追加。splitIdx 重映射：idx
// ==splitIdxInner 时记 len(questionSplitArr)（输出数组中末消息片起点下标；asm 0xe1fa1f
// CMOVZ 直证，比对基准恒为 splitIdxInner、不回写——头注勘误）。
// DWARF 局部名：endIdx:3868/questionSplitArr:3870/splitIdx:3871/questionAllArr:
// 3872/splitIdxInner:3872/idx,val:3873/valRune:3877/i:3882；endIdx 受控披露见文件头注。
func getSplitMessages(messages []openai_model_entity.Message) ([]string, int) {
	endIdx := 0                                                  // 3868（DWARF 直证；asm 无活性迹——受控披露：命中分支死写承载，见头注）
	questionSplitArr := []string{}                               // 3870（zerobase 空切片 @0xe1f97d）
	splitIdx := 0                                                // 3871（返回值槽 R9/[RSP+0x68]——XOR R9D @0xe1f984）
	questionAllArr, splitIdxInner := getMultiModalText(messages) // 3872（0xe1f965 CALL 0xe1df80；RDI=splitIdxInner → [RSP+0x60]）
	for idx, val := range questionAllArr {                       // 3873（0xe1f9c0 循环头）
		if idx == splitIdxInner { // 0xe1fa05-0xe1fa23（CMP [RSP+0x60],idx + CMOVZ RDI,R8——比对基准只读）
			splitIdx = len(questionSplitArr)
		}
		valRune := []rune(val)  // 3877（0xe1fa00 stringtoslicerune 0x459a80）
		if len(valRune) < 301 { // 0xe1fa28 CMP RBX,0x12c JLE
			questionSplitArr = append(questionSplitArr, string(valRune)) // 0xe1fa45-0xe1fadd（slicerunetostring 0x459c20 + growslice 0x4556e0 + 写屏障）
		} else {
		splitLoop:
			for len(valRune) >= 301 { // 0xe1fb0c CMP RBX,0x12c JLE → 尾段（0xe1fdc5）
				for i := 299; i >= 250; i-- { // 3882（0xe1fb2b MOV R11D,0x12b 起扫 + 0xe1fea6 CMP 0xfa 下限）
					// 四次独立 string(valRune[i]) 转换（asm 0xe1fecf/0xe1ff00/0xe1ff40/
					// 0xe1ff72 四处 intstring 0x459e00 直证——源级无临时变量）。
					if string(valRune[i]) == "，" || string(valRune[i]) == "。" || string(valRune[i]) == "," || string(valRune[i]) == "." { // 源序=asm 求值序 0xe1fed4→0xe1ff05→0xe1ff45→0xe1ff7d（R5Q P3-2 同轮整改；'，' ef bc 8c/'。' e3 80 82/0x2c/0x2e——intstring 0x459e00 四处直证）
						endIdx = i + 1                                                        // 命中位死写（asm 无读——受控披露，见文件头注）
						questionSplitArr = append(questionSplitArr, string(valRune[:endIdx])) // 0xe1fb36-0xe1fbd1（slicerunetostring [0,i+1) + growslice + 写屏障）
						valRune = valRune[endIdx:]                                            // 0xe1fbde-0xe1fc40（重切 ptr/len 算术 + 边界掩码）
						continue splitLoop                                                    // 0xe1fc44-0xe1fc6c（JGE 0xe1fafa 直跳外层条件——双切分路径结构，勘误见头注）
					}
				}
				questionSplitArr = append(questionSplitArr, string(valRune[:300])) // 0xe1fc7f-0xe1fd50（扫描耗尽恒切 300——CMP 0x12c 边界 + slicerunetostring）
				valRune = valRune[300:]                                            // 0xe1fd6d-0xe1fdbe（-0x12c 算术 + 0x4b0 掩码）
			}
			questionSplitArr = append(questionSplitArr, string(valRune)) // 0xe1fdc5-0xe1fe59（余段尾追加）
		}
	}
	return questionSplitArr, splitIdx // 0xe1fae5（RAX:RBX:RCX=questionSplitArr、RDI=splitIdx）
}

// Reconstruction of FUNC-0xe259c0 (P06-B13) — evidence: analysis.md (E2); R-state: R06
// service_completions.go:4457。SSE 尾块拼接判定（312 指令/1413B body/1440B 槽位；DB 唯一
// 入边 appendBufferData @0xe25f60，A 组——流式缓冲粘包门控）。取尾事件 Data 解析为
// OpenaiResponse（err 丢弃），Choices[0].Delta.Content 为空串（接口判等，efaceeq vs 静态
// "" 头 0x1af1490）返 false；否则扁平化为 lastElemContent，命中八前缀任一（HasPrefix
// memequal 0x407780）、或 "<<var_" 未闭合（LastIndex 0x510ea0 对：idxStart>=0 且
// idxEnd<idxStart）、或以 var_ 变量名片段结尾（regexp.MatchString 0x61c200）时返 true。
// DWARF 局部名：lastElem:4461/&response:4462/lastElemContent:4468/prefixArr:4469/val:
// 4470/idxStart:4475/idxEnd:4476/isMatch:4480。
func needConcat(bufferData []*sse.Event) bool {
	if len(bufferData) == 0 { // 0xe259e5 TEST RBX
		return false // 0xe25b05
	}
	lastElem := bufferData[len(bufferData)-1].Data      // 4461（0xe259ee [RAX+RBX*8-0x8] 尾元素 + Event.Data@+0x30 三字展开）
	response := new(openai_model_entity.OpenaiResponse) // 4462（0xe25a0e newobject 0x10978a0）
	json.Unmarshal(lastElem, response)                  // 0xe25a40 CALL 0x51b400（v.tab 0xf156a0；err 丢弃——asm 无判定直证，受控披露）
	if len(response.Choices) == 0 {                     // 0xe25a4d CMP [resp+0x8],0
		return false // 0xe25afa
	}
	// 接口判等（efaceeq 0x4088c0：tab==0xf3a4c0 string 判型 + vs 静态 "" 串头 0x1af1490
	// {0,0} ELF 直读）——Content 原始 eface 面比较，先于扁平化（asm 双读直证，照录）。
	if response.Choices[0].Delta.Content == "" { // 0xe25a5b-0xe25a90（Delta@Choices[elem]+0x00、Content@+0x10）
		return false
	}
	lastElemContent := util.String(response.Choices[0].Delta.Content) // 4468（0xe25a9d-0xe25af8 二次读 + util.String 内联 call_line 4468；string 直通/[]any 扁平 0xe25d60/其余 ""）
	prefixArr := []string{                                            // 4469（0xe25b35-0xe25c0d 8 串头栈装配直证）
		"<",      // 1B@0x1aedc70
		"<<",     // 2B@0x10e910c
		"<<var",  // 5B@0x10ef2be
		"<<var_", // 6B@0x10f2974
		"v",      // 1B@0x1aedb30
		"va",     // 2B@0x10e9164
		"var",    // 3B@0x10e9a45
		"var_",   // 4B@0x10ea9f3
	}
	for _, val := range prefixArr { // 4470（0xe25c23 循环头 CMP RAX,0x8）
		if strings.HasPrefix(lastElemContent, val) { // 0xe25c2d-0xe25ca2（len 门 JL + memequal 0x407780；Contains/HasPrefix 内联形态）
			return true // 0xe25cb5
		}
	}
	idxStart := strings.LastIndex(lastElemContent, "<<var_") // 4475（0xe25cc3 CALL 0x510ea0 键 6B@0x10f2974）
	idxEnd := strings.LastIndex(lastElemContent, ">>")       // 4476（0xe25cd8 CALL 0x510ea0 键 2B@0x10e910e）
	if idxStart >= 0 && idxEnd < idxStart {                  // 0xe25cf3-0xe25d03（TEST idxStart JL + CMP RAX,RDX JGE）
		return true // 0xe25d05（未闭合变量占位符 → 等下一块拼接）
	}
	isMatch, _ := regexp.MatchString("^.*var_[a-zA-Z0-9_]{1,50}$", lastElemContent) // 4480（0xe25d13 CALL 0x61c200 正则 26B@0x110b9e9；err 弃）
	return isMatch                                                                  // 0xe25d2e TEST AL
}
