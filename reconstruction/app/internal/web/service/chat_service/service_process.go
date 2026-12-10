// Reconstruction of app/internal/web/service/chat_service — service_process.go
// 过程中间层（向量分派/输入侧敏感调度/模型调度流式对）
// — MOD-033（P07-B40 W6a 实施轮，4 函数源码重建）。
//
// 语义依据（P06-B13 五件套，asm-first 逐指令复核；坐标见各函数头注/行注）：
//
//	analysis/function_reports/FUNC-0xe01da0, FUNC-0xe02ae0, FUNC-0xe034e0,
//	FUNC-0xe03ee0/{analysis.md,disassembly.asm,metadata.json,evidence.json,
//	pseudocode_ghidra.c}
//	+ original/app ELF 直读复核（python LE 逐字节）：
//	  - dispatchMap 阶段键（sync.Map.Swap 值恒静态 bool true 0x2212ac8）："2-1"(3B
//	    @0x10e9ac3 头 0x1af3ea0)/"2-2"(0x10e9ac6 头 0x1af3eb0)/"3-0"(0x10e9acc 头
//	    0x1af3ed0)/"3-1"(0x10e9acf 头 0x1af3ef0)/"3-2"(0x10e9ad2 头 0x1af3f00)/
//	    "3-3"(0x10e9ac9 头 0x1af3ec0)/"3-4"(0x10e9ad5 头 0x1af3ee0)/"4-0"(0x10e9ad8 头
//	    0x1af3f10)/"4-1"(0x10e9adb 头 0x1af3f20)——报告面 gostr_2_1 下划线为符号净化
//	    （analysis.md 已自证，键实为连字符）。
//	  - 模型名："360gpt-turbo-32k-responsibility"(31B@0x1112a14)/
//	    "360zhinao-turbo-safetyguard-bf16-16k-250807"(43B@0x1123560)/"zhinao"(6B 立即数
//	    0x6f61686e697a)/"get_model_param_cost"(20B@0x1103c8c)/int 500@0x1af1148/429@0x1af1150。
//	  - DWARF（readelf --debug-dump=info）：processVector DIE 0x319b63（1223；局部
//	    vectorEnable:1229/err:1230/vectorContent:1248/cfgContent:1230/vectorResult:1268/
//	    vectorEnableApikey:1232/tmp:1233+&tmp:1250/val:1254/&tmp:1259/val:1263）/
//	    processSensitiveInput DIE 0x319e87（1277；errCode/hitAction/rstContent/err:1282/
//	    &modelConfig:1307/&tmp:1316/key/val:1318）/processModelGenerate DIE 0x31a14f
//	    （1328；errCode:1330/useSaasSafetyReplyModel:1348/useAscendSafetyReplyModel:1349/
//	    newModel/modelParams/err:1330/cfgContent:1413 系 NotStream 对——流式对
//	    cfgContent 经 GetCnf 512B duffcopy@0xe038ad/0xe038d0）/processModelGenerateNotStream
//	    DIE 0x31a432（1390；errCode:1393/useSaas:1411/useAscend:1412/reply:1391/
//	    newModel/modelParams/err:1393/cfgContent:1413）。
//	  - 行表（decodedline）：processVector 1224-1274 全量对账（白答短路 0xe01e13-0xe01e1e=
//	    1224/Swap "2-1"@0xe01ec5=1225 行/返回 0xe01eef-0xe01f05=1226/VectorEnableApikey
//	    扫描 0xe01f47-0xe01fc7=1233-1234/len(param.Messages)==0 门 0xe01fe3=1240/
//	    image_url 扫描 0xe0200c-0xe029f1=1241-1245/末消息扁平化 0xe02108-0xe0292f=1248-
//	    1249（util.String 内联 3799-3804 行归因——call_line 1242）/system tpl 0xe023a5-
//	    0xe02390=1250-1263/user tpl 0xe023a5-0xe02714=1250-1263（DWARF tmp:1233 系统/
//	    tmp:1250+1259 双副本）/InterventionAnswer 0xe024a0=1268/Swap 0xe02548=1269/
//	    成功 0xe02553=1270/返回 0xe0257d=1271/失败 0xe025d2=1273/Swap 0xe025fc=1274）。
//	  - 接口槽位（asm 间接 CALL）：sensitiveWord.InterventionAnswer fun[2]（槽 +0x28）
//	    @0xe024cd（goresym itab fun 表 +0x38 段）；admManageApi.GetModelConfig fun[1]+0x20
//	    @0xe02e8d（GetModelConfig fun[1]+0x20）；soModel.GetResult fun[1]+0x20 @0xe0399a/GetResultNotStream fun[2]+0x28
//	    @0xe04385；openaiModel.GetResult fun[3]+0x30 @0xe03c13/GetResultNotStream
//	    fun[4]+0x38 @0xe04600。
//
// 报告面勘误/落定（本波独立证据裁定，不改 analysis/ 报告文件）：
//   - FUNC-0xe02ae0 analysis.md「AbortWithStatus fun[1]」失实：asm 0xe02e8d CALL RDX 的
//     RDX=[s+0x78]+0x20=admManageApi itab fun[1]+0x20（GetModelConfig）——无任何 Abort
//     调用（全函数 0 个 itab fun[1] Context 槽间接 CALL）；安全模型分支为 GetModelConfig
//     采样参数指针换绑（行 1307-1311）。
//   - FUNC-0xe02ae0 报告「safe_model 改写 param.SuperParams.Default.*」失实：CompletionsParam
//     无 SuperParams 字段（goresym 0x10c59e0 全量字段直证）；asm 0xe02f1e-0xe02f4e 四槽
//     LEA（+0x68/+0x78/+0x70/+0x50）指向 &modelConfig.SuperParams.Default.{Temperature,
//     TopP,TopK,MaxTokens}（行 1308-1311）——指针仅落栈暂存，本函数域内无回写（与
//     行 1313 分支汇合直接 Swap("3-2") 返回），受控披露。
//   - FUNC-0xe01da0 analysis.md「未决 1 前五 qword 字段名未落盘」随轮落定：InterventionAnswer
//     Result 56B = Code@0/ErrMsg@8/Input@24/Result@40{Answer string}（repo_result.go DWARF
//     @0x17a9b0 直证，B20 交付面）——末 16B=Result.Answer（asm [RSP+0x2b0/0x2b8] 读=q5/q6）。
//   - FUNC-0xe034e0/0xe03ee0 报告「错误路径 return (err, errCode)」形态补全（NotStream 对）：
//     asm 0xe0424d/0xe04585/0xe04865 三处 return 前 CALL getErrorEventDataFromErrCode
//     （行 1405/1431/1446）——reply=getErrorEventDataFromErrCode(errCode)（报告未决 2 随轮
//     落定，与 analysis.md 分段表一致）。
//
// 受控披露（不可考细节，如实标注）：
//   - processVector image_url 扫描块（行 1241-1245，asm 0xe02088-0xe029f1）：行表归因混入
//     util.String 内联行（3799-3804），本函数无该调用（全函数 CALL 表直证）——按 asm 指令
//     序落码（消息循环 → []interface{} 软断言 → 元素 map 硬断言 panicdottypeE @0xe02a6f →
//     m["type"]=="image_url" efaceeq → Swap("2-2") 返回）。
//   - processModelGenerate 双 GetResult 入参五元组的 R13 暂存槽（0xe0395e/0xe03bd7
//     [RSP+0x260]）：源级以 replyChan 形参直传承载（寄存器别名，无行为面）。
//   - e00e00 恒真短路（行 1145）与 dffe60 countrunes 比对门分叉——见 service_disposition.go
//     头注受控披露。
//
// §12 注记：本文件不含凭据/内网地址。"360gpt-turbo-32k-responsibility"/
// "360zhinao-turbo-safetyguard-bf16-16k-250807" 为模型路由业务字面量（0x1112a14/0x1123560
// 直读）；"2-1"/"2-2"/"3-0".."3-4"/"4-0"/"4-1" 为 sync.Map 调度阶段键（0x1af3ea0..0x1af3f20
// 头直读）；其余键串均为业务字面量，随行入源。
package chat_service

import (
	"encoding/json"
	"strconv"
	"strings"
	"sync"
	"time"

	"app/internal/pkg/config"
	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/pkg/util"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"

	"app/pkg/r3labs/sse"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// Reconstruction of FUNC-0xe01da0 (P06-B13) — evidence: analysis.md (E2/E5, 勘误见文件头注);
// R-state: R06。service_completions.go:1223。向量分派决策（672 指令/3370B body/3392B 槽位；
// DB 直呼入边 doProcessQuestionStream.func1/doProcessQuestionNotStream.func1）。检索白答案
// 短路 → cfg.VectorEnableApikey 前缀匹配 + len(param.Messages)>0 门 → image_url 扫描拒绝 →
// 末消息扁平化（string 直取/[]any 串元素与嵌套 map 值拼接——util.String 内联形态）→
// system/user 模板参数 map 值拼接 → InterventionAnswer 检索 → Answer 空走 "2-2"/非空走
// "2-1"。返回 (param, vectorContent, nil, 0)。
// DWARF 局部名：vectorEnable:1229/err:1230/vectorContent:1248/cfgContent:1230/
// vectorResult:1268/vectorEnableApikey:1232/tmp:1233。
func (s *service) processVector(c gin_core.Context, dispatchMap *sync.Map, param CompletionsParam) (CompletionsParam, string, error, int) { // 1223
	if white := intid.RetrievalWhiteAnswer(c); white != "" { // 1224（0xd1aca0 @0xe01e19 + TEST RBX JNZ）
		dispatchMap.Swap("2-1", true) // 1225（Swap 0x47dde0 @0xe01eea；键头 0x1af3ea0）
		return param, white, nil, 0   // 1226（0xe01eef-0xe01f46：RDI:RSI=white、DX=R8=0）
	}
	cfgContent, err := config.GetCnf() // 1230（0xd17160 @0xe01e53；512B duffcopy 0x474580 @0xe01e6d/0xe01e90）
	vectorEnable := false              // 1229（DWARF 直证；[RSP+0x200] 计数槽承载）
	if err == nil {                    // 1231（TEST RAX @0xe01e99）
		for _, k := range cfgContent.VectorEnableApikey { // 1232（+0x20 [0x448/0x450] @0xe01ea5/0xe01ead）
			if strings.HasPrefix(intid.ApiKeyString(c), k) { // 1234（0xd1ab20 @0xe01fa2 + memequal 0x407780 @0xe01fc0）
				vectorEnable = true // 1234（0xe01fcd SETL 命中形态——asm 0xe01fe0 CMP+0xe01fe3 SETL）
				break
			}
		}
	}
	if len(param.Messages) == 0 || !vectorEnable { // 1240（0xe01fe3 [RSP+0x850] TEST + 0xe01ff2 TEST DL）
		dispatchMap.Swap("2-2", true) // 1241（键头 0x1af3eb0 @0xe02031）
		return param, "", nil, 0      // 1242（0xe02036-0xe02087）
	}
	for _, msg := range param.Messages { // 1240（0xe0208f CMP 循环头；0x70 步进 Message 112B）
		if imageContent, ok := msg.Content.([]interface{}); ok { // 1243（0xf29fe0 软断言 @0xe020c0-0xe020e1）
			for _, val2 := range imageContent { // 1244（0xe02980 循环头 CMP RCX,R10 → JGE 0xe02088）
				m := val2.(map[string]interface{}) // 1244（硬断言：0xe02996 失配 → panicdottypeE 0x40f940 @0xe02a6f）
				if m["type"] == "image_url" {      // 1245（mapaccess1_faststr 0x4176c0 键 4B@0x10ea543 @0xe029c2 + efaceeq 0x4088c0 vs 静态头 0x1af1920 @0xe029e8）
					dispatchMap.Swap("2-2", true) // 1245（0xe029fd-0xe02a22）
					return param, "", nil, 0      // 1246（0xe02a27-0xe02a6e）
				}
			}
		}
	}
	// 末消息 content 扁平化（行 1248-1249，asm 0xe02108-0xe0292f；util.String 内联形态
	// 3799-3804 行归因——call_line 1242，受控披露）：string 直取/[]any 串元素连接 +
	// map[string]any 值迭代拼接 string 值/其余 ""（末消息下标越界 panicIndex 0xe02108 区）。
	inputStr := flattenLastMessageContent(param.Messages)                     // 1248（0xe0211d-0xe02121 末元素 +0x70 步进 + 0xe02133-0xe0292f util.String 内联展开）
	if last := param.Messages[len(param.Messages)-1]; last.Role == "system" { // 1249（0xe0219a-0xe021c3：len 6 + 0x74737973/0x6d65 立即数比对）
		if tpl := intid.ParamSystemPromptTplParamString(c); tpl != "" { // 1250（0xd181c0 @0xe02201/0xe02400 双读——门与取值各一次）
			tmp := map[string]string{}        // 1250（newobject 0xf8c260 @0xe022b1 + makemap_small 0x412de0 @0xe022bd）
			json.Unmarshal([]byte(tpl), &tmp) // 1251（0x4599c0 @0xe0240d + Unmarshal 0x51b400 @0xe02421 *map 装箱 0xf26420）
			for _, val := range tmp {         // 1254（mapiterinit 0x4141c0 @0xe02382 + mapiternext 0x414460 @0xe02680）
				inputStr = inputStr + val // 1254（concatstring2 0x459480 @0xe02660）
			}
		}
	} else if last.Role == "user" { // 1258（0xe02233-0xe0225a：len 4 + 0x72657375）
		if tpl := intid.ParamUserPromptTplParamString(c); tpl != "" { // 1259（0xd18280 @0xe02283/0xe0230a）
			tmp := map[string]string{}        // 1259（newobject @0xe023a5 + makemap_small @0xe023b9）
			json.Unmarshal([]byte(tpl), &tmp) // 1260（0x4599c0 @0xe02317 + Unmarshal @0xe0232b）
			for _, val := range tmp {         // 1263（0xe02351 mapiterinit + 0xe026c2 mapiternext 循环）
				inputStr = inputStr + val // 1263（concatstring2 @0xe026d9）
			}
		}
	}
	// InterventionAnswer（fun[2] 槽 +0x28 @0xe024cd）：result 56B=Code/ErrMsg/Input/Result{Answer}；
	// 末 16B=Result.Answer（[RSP+0x2b0/0x2b8]=q5/q6，B20 repo_result.go DWARF @0x17a9b0 直证
	// ——报告面未决 1 随轮落定）。
	vectorResult, _, _ := s.sensitiveWord.InterventionAnswer(c, inputStr) // 1268（err/code 双弃——asm RSI/R8 无消费直证）
	if vectorResult.Result.Answer == "" {                                 // 1269（0xe02548 CMP [RSP+0x2b8],0 JZ）
		dispatchMap.Swap("2-2", true) // 1273（0xe025d2-0xe025f7）
		return param, "", nil, 0      // 1274（0xe025fc-0xe02647）
	}
	dispatchMap.Swap("2-1", true)                    // 1269（0xe02553-0xe02578）
	return param, vectorResult.Result.Answer, nil, 0 // 1271（0xe0257d-0xe025d1）
}

// flattenLastMessageContent — 末消息 content 扁平化（processVector 行 1248-1249 的 asm
// util.String 内联展开承载；与 util.String 三岔语义逐指令同构，独立落函数避免与 util 包
// 内联行归因冲突——受控披露见文件头注）。
func flattenLastMessageContent(messages []openai_model_entity.Message) string {
	last := messages[len(messages)-1] // 0xe0211d-0xe02121（len 越界 → panicIndex 0x474060 @0xe02935/0xe02725）
	switch v := last.Content.(type) { // 0xe02140-0xe0218e（hash 0x778cdb8 string / 0xd99de76 []any）
	case string:
		return v // 0xe02185-0xe02189（ptr/len 直取）
	case []interface{}:
		inputStr := ""           // 0xe0215e XOR 清槽
		for _, val2 := range v { // 0xe02740 循环头
			if s, ok2 := val2.(string); ok2 { // 0xe0276d hash 0x778cdb8 + itab 0xf3a4c0
				inputStr = inputStr + s // 0xe0278e concatstring2
				continue                // 0xe027b8 回迭代
			}
			if m, ok3 := val2.(map[string]interface{}); ok3 { // 0xe027c9 hash 0x38a195a4 + itab 0xf8c800
				for _, mv := range m { // 0xe02826 mapiterinit（map[string]any 值迭代）
					if ms, ok4 := mv.(string); ok4 { // 0xe028b2 hash + itab 0xf3a4c0
						inputStr = inputStr + ms // 0xe028e0 concatstring2
					}
				}
			}
		}
		return inputStr // 0xe0285c 汇合
	}
	return "" // 0xe0218e-0xe02198（其余类型/nil）
}

// Reconstruction of FUNC-0xe02ae0 (P06-B13) — evidence: analysis.md (E2/E5, 勘误见文件头注);
// R-state: R06。service_completions.go:1277。输入侧敏感检测调度（453 指令/2551B body/2560B
// 槽位；DB 直呼入边 doProcessQuestionStream.func2/doProcessQuestionNotStream.func2）。审计
// 门 → processSensitiveQuestionNew → err 落三键 + Swap("3-0") 上抛 → hitAction 分派矩阵
// （reject→"3-4"/white_answer→"3-1"/safe_model→GetModelRedirect+GetModelConfig 采样指针
// 暂存+"3-2"/data_mask→掩写映射回灌 messagesDataMask+"3-3"/default→"3-3"）。
// DWARF 局部名：errCode/hitAction/rstContent/err:1282/&modelConfig:1307/&tmp:1316/key/val:1318。
func (s *service) processSensitiveInput(c gin_core.Context, dispatchMap *sync.Map, param CompletionsParam) (CompletionsParam, string, error, int) { // 1277
	if !contentAuditEnabledForContext(c, *param.ContentFilter) { // 1278（0xdf5440 @0xe02b66；ContentFilter 指针解引 [RSP+0x5c8] MOVZX @0xe02b53-0xe02b64）
		dispatchMap.Swap("3-3", true) // 1279（键头 0x1af3ec0 @0xe03360）
		return param, "", nil, 0      // 1280（0xe03365-0xe033ac）
	}
	hitAction, rstContent, err, errCode := s.processSensitiveQuestionNew(c, param.Messages) // 1282（0xe1ffe0 @0xe02ba3；五返回 RAX:RBX/RCX:RDI/RSI:R8/R9）
	if err != nil {                                                                         // 1283（0xe02ba8 TEST RSI JNZ）
		if !util.ContextIsNil(c) { // 1284（0xd174c0 @0xe03150）
			c.Set("status", strconv.FormatInt(int64(errCode), 10))            // 1285（FormatInt 0x48d160 @0xe0316a + Set @0xe031a1）
			c.Set("http_code", 500)                                           // 1286（int 装箱 0xf3a640 + 静态头 0x1af1148 @0xe031c1-0xe031cf；键 9B@0x10f69e9）
			c.Set("reply_rst", string(getErrorEventDataFromErrCode(errCode))) // 1287（0xe18fe0 @0xe031e0 + slicebytetostring 0x459800 @0xe031ed + Set @0xe03224）
			log.NewLogger(c).Info(s.getCompletionTraceLogData(c))             // 1288（NewLogger 0xd1b960 @0xe03236 + trace 0xe19380 @0xe03260 + Info 0xad4940 @0xe032a2）
		}
		dispatchMap.Swap("3-0", true)  // 1290（键头 0x1af3ed0 @0xe032cc）
		return param, "", err, errCode // 1291（0xe032d1-0xe03337：RCX/RDI=0、RSI:RDI=err、R9=errCode）
	}
	switch hitAction { // 1293（0xe02bc1 立即数比对链）
	case "reject": // 1293（len 6 + 0x656a6572/0x7463 @0xe02bc7-0xe02bcf）
		dispatchMap.Swap("3-4", true)    // 1296（键头 0x1af3ee0 @0xe02c57）
		return param, rstContent, nil, 0 // 1297（0xe02c5c-0xe02cb1：rstContent 经 [RSP+0x180/0x168]）
	case "white_answer": // 1299（len 0xc + 0x6e615f6574696877/0x72657773 @0xe02bea-0xe02bfd）
		dispatchMap.Swap("3-1", true)    // 1300（键头 0x1af3ef0 @0xe02d01）
		return param, rstContent, nil, 0 // 1301（0xe02d06-0xe02d57）
	case "safe_model": // 1303（len 0xa + 0x646f6d5f65666173/0x6c65 @0xe02d6a-0xe02d7d）
		redirected, _, _ := s.getModelRedirect(c, "360gpt-turbo-32k-responsibility")               // 1304（0xe16060 @0xe02dad；err/code 双弃——asm RSI/R8 无消费直证；31B@0x1112a14）
		if redirected == "360zhinao-turbo-safetyguard-bf16-16k-250807" || redirected == "zhinao" { // 1305-1306（len 0x2b memequal @0xe02dd8 + len 6 0x6e69687a/0x6f61 @0xe02dfb-0xe02e0d；43B@0x1123560）
			modelConfig, _, _ := s.admManageApi.GetModelConfig(c, redirected) // 1307（fun[1]+0x20 @0xe02e8d；err/code 双弃——头注勘误：非 Abort；320B duffzero 0x47433d @0xe02e4a）
			// 采样参数指针换绑（行 1308-1311）：asm 0xe02f1e-0xe02f4e 四槽 LEA 直证——
			// &modelConfig.SuperParams.Default.{Temperature(+0x68)/TopP(+0x78)/
			// TopK(+0x70)/MaxTokens(+0x50)}。本函数域内无回写（受控披露，头注勘误 2）。
			_, _, _, _ = &modelConfig.SuperParams.Default.Temperature, &modelConfig.SuperParams.Default.TopP, &modelConfig.SuperParams.Default.TopK, &modelConfig.SuperParams.Default.MaxTokens
		}
		param.Model = redirected      // 1312（[RSP+0x4b0/0x4b8] redirected 槽 @0xe02f85 区回写）
		dispatchMap.Swap("3-2", true) // 1313（键头 0x1af3f00 @0xe02f80）
		return param, "", nil, 0      // 1314（0xe02f85-0xe02fcc）
	case "data_mask": // 1315（len 9 + 0x73616d5f61746164/0x6b @0xe02fd7-0xe02fea）
		tmp := map[string]string{}               // 1316（newobject 0xf8c260 @0xe03000 + makemap_small @0xe0300d）
		json.Unmarshal([]byte(rstContent), &tmp) // 1317（0x4599c0 @0xe03051 + Unmarshal @0xe03065；err 弃——asm 无判定直证）
		for key, val := range tmp {              // 1318（mapiterinit 0x4141c0 @0xe030a3 + mapiternext 0x414460 @0xe03405）
			param.Messages = messagesDataMask(param.Messages, key, val) // 1319（0xe1f340 @0xe033e0；三返回回灌 [RSP+0x4c0/0x4c8/0x4d0]）
		}
		dispatchMap.Swap("3-3", true) // 1321（键头 0x1af3ec0 @0xe03440——data_mask 与 default 共键，头注注记）
		return param, "", nil, 0      // 1322（0xe03445-0xe0348c）
	}
	dispatchMap.Swap("3-3", true) // 1324（default 行 0xe030d2）
	return param, "", nil, 0      // 1325（0xe030d7-0xe03127）
}

// Reconstruction of FUNC-0xe034e0 (P06-B13) — evidence: analysis.md (E2/E5, 勘误见文件头注);
// R-state: R06。service_completions.go:1328。流式模型调度（432 指令/2544B body/2560B 槽位；
// DB 直呼入边 doProcessQuestionStream.func8/doProcessQuestionStream.func3）。getModelParam
// → 耗时打点 → err 落四键 + Swap("4-0") 上抛 → cfg 双布尔 + 特例三条件（!saas && !ascend &&
// newModel=="360gpt-turbo-32k-responsibility"）→ soModel.GetResult（含 replySig/replyChan）
// 或 openaiModel.GetResult → err 落四键 + Swap("4-0")；成功 Swap("4-1") → (nil, 0)。
// DWARF 局部名：errCode:1330/useSaasSafetyReplyModel:1348/useAscendSafetyReplyModel:1349/
// newModel/modelParams/err:1330。
func (s *service) processModelGenerate(c gin_core.Context, dispatchMap *sync.Map, params CompletionsParam, replySig chan struct{}, replyChan chan *sse.Event) (error, int) { // 1328
	start := time.Now()                                               // 1329（time.Now 0x4d8300 @0xe0352d）
	newModel, modelParams, err, errCode := s.getModelParam(c, params) // 1330（0xe16380 @0xe0358e；四返回 RAX:RBX/RSI:RDI/R8:R9/R10）
	if !util.ContextIsNil(c) {                                        // 1331（0xd174c0 @0xe035e3）
		c.Set("get_model_param_cost", int64(time.Since(start).Milliseconds())) // 1333（time.Now 二次 @0xe035ec + Sub 0x4d7c40 @0xe03609 + 魔除 1e6 SAR 18 + convT64 0x40fca0 @0xe03632；int64 装箱 0xf3a700；键 20B@0x1103c8c）
	}
	if err != nil { // 1335（0xe0366e TEST RCX JZ→S3）
		if !util.ContextIsNil(c) { // 1336（0xd174c0 @0xe03687）
			c.Set("status", strconv.FormatInt(int64(errCode), 10)) // 1337（FormatInt @0xe036a1 + Set @0xe036d8）
			c.Set("http_code", 500)                                // 1338（int 装箱 + 静态头 0x1af1148 @0xe036f1-0xe036ff；键 9B@0x10f69e9）
			if errCode == 10146 {                                  // 1339（0xe03715 CMP 0x27a2 JNZ）
				c.Set("http_code", 429) // 1340（静态头 0x1af1150 @0xe03747）
			}
			c.Set("reply_rst", string(getErrorEventDataFromErrCode(errCode))) // 1342（0xe18fe0 @0xe03759 + 0x459800 @0xe03766 + Set @0xe0379d）
			log.NewLogger(c).Info(s.getCompletionTraceLogData(c))             // 1343（NewLogger @0xe037af + trace @0xe037d4 + Info @0xe03816）
		}
		dispatchMap.Swap("4-0", true) // 1345（键头 0x1af3f10 @0xe03832）
		return err, errCode           // 1346（0xe03845-0xe03865）
	}
	cfgContent, err2 := config.GetCnf() // 1350（0xd17160 @0xe03893；512B duffcopy @0xe038ad/0xe038d0）
	useSaasSafetyReplyModel := false    // 1348（[RSP+0x430] 初零 @0xe038de）
	useAscendSafetyReplyModel := false  // 1349（[RSP+0x431] 初零 @0xe038e0）
	_ = err2                            // 1351（TEST RAX @0xe038d9——err 弃，旗标零值直入）
	if err2 == nil {                    // 1351
		useSaasSafetyReplyModel = cfgContent.UseSaasSafetyReplyModel     // 1352（byte [RSP+0x430] @0xe038e5）
		useAscendSafetyReplyModel = cfgContent.UseAscendSafetyReplyModel // 1353（byte [RSP+0x431] @0xe038ed）
	}
	if !useSaasSafetyReplyModel && !useAscendSafetyReplyModel && newModel == "360gpt-turbo-32k-responsibility" { // 1355（TEST DL/R12B @0xe038f6-0xe03903 + memequal 0x407780 31B @0xe0392c）
		err, errCode = s.soModel.GetResult(c, newModel, modelParams, replySig, replyChan) // 1356（fun[1] 槽 +0x20 @0xe0399a；五参 c/newModel/modelParams/replySig/replyChan）
		if err != nil {                                                                   // 1357（0xe039a3 TEST RAX JZ→Swap("4-1")）
			if !util.ContextIsNil(c) { // 1358（0xd174c0 @0xe039d1）
				c.Set("status", strconv.FormatInt(int64(errCode), 10)) // 1359（FormatInt @0xe039eb + Set @0xe03a22）
				c.Set("http_code", 500)                                // 1360（@0xe03a3b-0xe03a4f）
				if errCode == 10143 {                                  // 1361（0xe03a60 CMP 0x279f）
					c.Set("http_code", 429) // 1362（0x1af1150 @0xe03a92）
				}
				c.Set("reply_rst", string(getErrorEventDataFromErrCode(errCode))) // 1364（@0xe03aa4 区）
				log.NewLogger(c).Info(s.getCompletionTraceLogData(c))             // 1365（@0xe03afa 区）
			}
			dispatchMap.Swap("4-0", true) // 1367（0xe03b68-0xe03b8c）
			return err, errCode           // 1368（0xe03b91-0xe03bb1）
		}
	} else {
		err, errCode = s.openaiModel.GetResult(c, newModel, modelParams, replySig, replyChan) // 1371（fun[3] 槽 +0x30 @0xe03c13）
		if err != nil {                                                                       // 1372（0xe03c19 TEST RAX JZ→Swap("4-1")）
			if !util.ContextIsNil(c) { // 1373（0xd174c0 @0xe03c80）
				c.Set("status", strconv.FormatInt(int64(errCode), 10)) // 1374（@0xe03c9a 区）
				c.Set("http_code", 500)                                // 1375（@0xe03ceb 区）
				if errCode == 10133 {                                  // 1376（0xe03d0f CMP 0x2795）
					c.Set("http_code", 429) // 1377（0x1af1150 @0xe03d41）
				}
				c.Set("reply_rst", string(getErrorEventDataFromErrCode(errCode))) // 1379（@0xe03d53 区）
				log.NewLogger(c).Info(s.getCompletionTraceLogData(c))             // 1380（@0xe03da9 区）
			}
			dispatchMap.Swap("4-0", true) // 1382（0xe03e1a-0xe03e40）
			return err, errCode           // 1383（0xe03e45-0xe03e65）
		}
	}
	dispatchMap.Swap("4-1", true) // 1386（键头 0x1af3f20 @0xe03c2b）
	return nil, 0                 // 1387（0xe03c45-0xe03c53）
}

// Reconstruction of FUNC-0xe03ee0 (P06-B13) — evidence: analysis.md (E2/E5, 勘误见文件头注);
// R-state: R06。service_completions.go:1390。非流式模型调度（440 指令/2557B body/2560B 槽位；
// DB 直呼入边 doProcessQuestionNotStream/doProcessQuestionNotStream.func3）。与流式对同构三
// 步状态机，差异：模型方法 GetResultNotStream（无 chan 入参，reply 一次性返回）+ 错误路径
// reply=getErrorEventDataFromErrCode(errCode)（报告未决 2 随轮落定，asm 0xe0424d/0xe04585/
// 0xe04865 三处直证）。
// DWARF 局部名：errCode:1393/useSaasSafetyReplyModel:1411/useAscendSafetyReplyModel:1412/
// reply:1391/newModel/modelParams/err:1393/cfgContent:1413。
func (s *service) processModelGenerateNotStream(c gin_core.Context, dispatchMap *sync.Map, params CompletionsParam) (json.RawMessage, error, int) { // 1390
	reply := json.RawMessage(nil)                                     // 1391（DWARF 直证；asm 回退槽 [RSP+0x210/0x218] 初零）
	start := time.Now()                                               // 1392（time.Now @0xe03f20）
	newModel, modelParams, err, errCode := s.getModelParam(c, params) // 1393（0xe16380 @0xe03f8b）
	if !util.ContextIsNil(c) {                                        // 1395（0xd174c0 @0xe03fe0）
		c.Set("get_model_param_cost", int64(time.Since(start).Milliseconds())) // 1396（Sub @0xe04006 + convT64 @0xe0402f；键 20B@0x1103c8c）
	}
	if err != nil { // 1398（0xe0406e TEST RCX JZ→S3）
		if !util.ContextIsNil(c) { // 1399（0xd174c0 @0xe04084）
			c.Set("status", strconv.FormatInt(int64(errCode), 10)) // 1400（@0xe040a0 区）
			c.Set("http_code", 500)                                // 1401（@0xe040f0 区）
			if errCode == 10146 {                                  // 1402（0xe04114 CMP 0x27a2）
				c.Set("http_code", 429) // 1403（0x1af1150 @0xe04146）
			}
			c.Set("reply_rst", string(getErrorEventDataFromErrCode(errCode))) // 1405（@0xe04158 区）
			log.NewLogger(c).Info(s.getCompletionTraceLogData(c))             // 1406（@0xe041d3 区）
		}
		dispatchMap.Swap("4-0", true)                              // 1408（0xe0421b-0xe04240）
		return getErrorEventDataFromErrCode(errCode), err, errCode // 1409（0xe04245-0xe04272：0xe18fe0 @0xe0424d——错误事件 JSON 作 reply）
	}
	cfgContent, err2 := config.GetCnf() // 1413（0xd17160 @0xe04293；512B duffcopy @0xe042ad/0xe042d0）
	useSaasSafetyReplyModel := false    // 1411（[RSP+0x438] @0xe042de）
	useAscendSafetyReplyModel := false  // 1412（[RSP+0x439] @0xe042e0）
	_ = err2                            // 1414（TEST RAX @0xe042d9——err 弃）
	if err2 == nil {                    // 1414
		useSaasSafetyReplyModel = cfgContent.UseSaasSafetyReplyModel     // 1415（byte @0xe042e5）
		useAscendSafetyReplyModel = cfgContent.UseAscendSafetyReplyModel // 1416（byte @0xe042ed）
	}
	if !useSaasSafetyReplyModel && !useAscendSafetyReplyModel && newModel == "360gpt-turbo-32k-responsibility" { // 1418（TEST DL/R11B @0xe042f6-0xe04307 + memequal 31B @0xe0432c）
		var replyTmp json.RawMessage                                                    // 1420（[RSP+0x248/0x210/0x218] 接收槽）
		replyTmp, err, errCode = s.soModel.GetResultNotStream(c, newModel, modelParams) // 1420（fun[2] 槽 +0x28 @0xe04385）
		if err != nil {                                                                 // 1421（0xe0438b TEST RDI JZ→成功）
			if !util.ContextIsNil(c) { // 1422（0xd174c0 @0xe043c0）
				c.Set("status", strconv.FormatInt(int64(errCode), 10)) // 1423（@0xe043d5 区）
				c.Set("http_code", 500)                                // 1424（@0xe04433 区）
				if errCode == 10143 {                                  // 1425（0xe0444a CMP 0x279f）
					c.Set("http_code", 429) // 1427（0x1af1150 @0xe0447c）
				}
				c.Set("reply_rst", string(getErrorEventDataFromErrCode(errCode))) // 1428（@0xe04486 区）
				log.NewLogger(c).Info(s.getCompletionTraceLogData(c))             // 1429（@0xe04506 区）
			}
			dispatchMap.Swap("4-0", true)                              // 1430（0xe0455a-0xe04580）
			return getErrorEventDataFromErrCode(errCode), err, errCode // 1431（0xe04585-0xe045b2：0xe18fe0 @0xe0458d）
		}
		reply = replyTmp // 1434（0xe045b3 区回灌 [RSP+0x248/0x210/0x218]）
	} else {
		var replyTmp json.RawMessage                                                        // 1434（[RSP+0x248] 第二接收槽）
		replyTmp, err, errCode = s.openaiModel.GetResultNotStream(c, newModel, modelParams) // 1434（fun[4] 槽 +0x38 @0xe04600）
		if err != nil {                                                                     // 1435（0xe04606 TEST RDI JNZ）
			if !util.ContextIsNil(c) { // 1436（0xd174c0 @0xe046a0）
				c.Set("status", strconv.FormatInt(int64(errCode), 10)) // 1437（@0xe046b5 区）
				c.Set("http_code", 500)                                // 1438（@0xe04713 区）
				if errCode == 10133 {                                  // 1439（0xe0472a CMP 0x2795）
					c.Set("http_code", 429) // 1440（0x1af1150 @0xe0475c）
				}
				c.Set("reply_rst", string(getErrorEventDataFromErrCode(errCode))) // 1442（@0xe0476e 区）
				log.NewLogger(c).Info(s.getCompletionTraceLogData(c))             // 1443（@0xe047c9 区）
			}
			dispatchMap.Swap("4-0", true)                              // 1445（0xe0483a-0xe04860）
			return getErrorEventDataFromErrCode(errCode), err, errCode // 1446（0xe04865-0xe04892：0xe18fe0 @0xe0486d）
		}
		reply = replyTmp // 1449（0xe04620 区回灌）
	}
	dispatchMap.Swap("4-1", true) // 1450（键头 0x1af3f20 @0xe0463e/0xe04645 区——成功汇合单点 0xe04608 区）
	return reply, nil, 0          // 1450（0xe0464a-0xe04671：RDI=ESI=R8D=0）
}
