// Reconstruction of app/internal/web/service/chat_service — service_param.go 参数组装族
// — MOD-033（P07-B40 W2 实施轮，4 函数源码重建）。
//
// 语义依据（P06-B13 五件套，asm-first 逐指令复核；坐标见各函数头注）：
//
//	analysis/function_reports/FUNC-0xe15000, FUNC-0xe156c0, FUNC-0xe16060,
//	FUNC-0xe16380/{analysis.md,disassembly.asm,metadata.json,evidence.json,
//	pseudocode_ghidra.c}
//	+ original/app 直读复核：DWARF 原型（readelf debug_info，五函数形参名/decl_line 全量）、
//	字符串/浮点常量逐字节、nm 运行时符号对账（fastrand=makemap_small hash0、efaceeq、
//	concatstring2/3、errors.callers、growslice/makeslice/typedmemmove 族）。
//
// 函数序（DWARF decl_line 序）：getModelParamForEvaluate:2796 / getModelParamForEval:2852 /
// getModelRedirect:2930 / getModelParam:2947。
//
// 报告面勘误（本批独立证据裁定，不改 analysis/ 报告文件）：
//
//   - 三变体实参形态：DWARF 原型直证为**单结构体形参 params**（CompletionsEvaluateParam
//     DIE 0x1a2751 / CompletionsEvalParam DIE 0x1a297a / CompletionsParam DIE 0x1a2387，
//     均栈传），报告面逐指针形参（model/messages/temp/topP/…）为 ABI 投影视图。
//
//   - FUNC-0xe156c0 特型三模型匹配 = **strings.HasPrefix 前缀匹配**（DWARF HasPrefix 内联
//     call_line 2877/2878/2879 + asm JGE len 门 0xe159a7/0xe159e2/0xe15a15），报告面
//     「全名精确匹配」不成立。
//
//   - FUNC-0xe156c0 特型路径 MaxTokens/Stream 赋值**无 [1,2048] 门**（asm 0xe15ab1-0xe15ae0
//     纯 nil 判+解引用）；[1,2048] 门（v-1≤0x7ff 无符号技巧）在常规路径 0xe15ea5-0xe15eb5
//     与 FUNC-0xe15000 0xe15437-0xe15449。报告面两处门位均误。
//
//   - FUNC-0xe15000 报告面漏计 MaxTokens 门（asm 0xe1542a-0xe15449，位于 Temperature 门
//     之前）；报告面「0 < *temp < 1.0」实为**闭区间 [0,1.0]**（UCOMISD CF 判 0xe1545e-0xe1546f，
//     NaN 归跳过）；TopK 门为 [0,1024]（无 v-1 技巧，0 可赋值，0xe154b2-0xe154bc）。
//
//   - FUNC-0xe16060 Errno 门勘误：asm 0xe161f8 的 [RSP+0x130] 是 KeyInfoResponse.Errno
//     （结构 +0x00）非 ModelMapping 非空判——Errno==0 才应用 Data.ModelMapping 重定向。
//     Bearer 剥离源形态为 strings.TrimPrefix（DWARF 内联 DIE 0x44ba89 call_line 2932），
//     Authorization 读取为 http.Header.Get 内联（DIE 0x44b17b call_line 2931）。
//
//   - FUNC-0xe16380 GPU 超限错误对象 = **errors.New(codeText[10146])**（errors.New 内联
//     DIE 0x7fbaa5 call_line 3026 + errors.callers 0xa58220 @0xe16c28）；返回 itab
//     go:itab.*errors.fundamental,error @0x1af6520（报告面「静态空值 0x1af6520」为 itab
//     误读）。本二进制 fundamental 字段序 {msg; *stack}（asm 0xe16c88-0xe16c8b）与上游
//     v0.9.1 {*stack; msg} 相反——重建按 go.mod DEP-039 v0.9.1 编译，布局随依赖，语义
//     （Error()=msg）不变，如实披露。
//
//   - FUNC-0xe16380 报告面「N 分支循环」（PARTIAL 区 3）实为 existToolsFunction 工具扫描：
//     "360gpt-pro-2k"（13B 立即数拼串 0xe16a86-0xe16ac0）特判内 GetResultTokenize360
//     返回值与 2048（0x800 @0xe18ea9 JLE）比较 + params.Tools Type=="function" 扫描
//     （0xe18e40-0xe18eb5），命中任一 → 模型回退 "360GPT_S2_V10.1_AGENT"（0x1104a6b）。
//     报告面「"function" 串长 ≤0x800」误读（0x800 比较对象是 tokenize 返回值）。
//
//   - FUNC-0xe16380 PARTIAL 区 1/2 随轮落码：zhinao 系统提示合并分隔 "。"（3B@0x10e9ae1，
//     concatstring3 0x459520 @0xe17d59）；末条 user 消息追加 " /no_think"（10B@0x10f8254）；
//     非 user 末消息时 param.ChatTemplateKwargs = map[string]bool{"enable_thinking": false}
//     （makemap_small 0x412de0 + mapassign 0xf8c4a0 + 字节零写 @0xe17a5c-0xe17aa2）；
//     特型区消息 Content = strings.ReplaceAll(util.String(·), "谢邀", "谢邀请")
//     （ReplaceAll 内联 DIE 0x28911f call_line 3059 → Replace 0x514980 n=-1 @0xe18bab；
//     "谢邀"6B@0x10f295c/"谢邀请"9B@0x10f7010；util.String 内联 DIE 0x826c42——
//     string 直通 / []interface{} 连接（含 map[string]interface{} 值迭代）/ 其余 "" 三分支
//     在 0xe1713e-0xe171e5、0xe179fe-0xe17c60、0xe18b05-0xe18d51 三副本逐指令互证）。
//
//   - GetCnf 双调用（0xe163d3/0xe16fb3）：第二次在 zhinao 段重取 cfgContent（asm 0xe16fb3
//     duffcopy 复用 [0xc68]/[0xa68] 同槽——同名变量重赋值，DWARF 单 decl 2958 互证）。
//
//   - FunctionCall/ToolChoice 空串门 = runtime.efaceeq（0x4088c0）+ 静态 "" eface 头
//     （0x1af1490 len0/ptr0 ELF 直读），源形态 `x != ""`（0xe173ad-0xe173db/0xe1743c-0xe17462/
//     0xe1826d-0xe1829b）。
//
//   - SoModelParams/SoModel10BParams 静态模板缺省（R5L 勘误，四站点 0xe153aa/0xe15e72/
//     0xe1594a/0xe1802e）：模板非全零——SoModelParams（0x1b0a350，144B=+8..152 段）
//     MaxTokens=2048/Temperature=0.9/TopP=0.5/RepetitionPenalty=1.05/NumBeams=1；
//     SoModel10BParams（0x1b0b770，176B 全量）N=1/BestOf=1/Temperature=0.9/TopP=0.5/
//     TopK=-1/MaxTokens=2048/PresencePenalty=0.05/FrequencyPenalty=0.05/
//     RepetitionPenalty=1.0（模板字节 python LE+objdump -s 双重直读）。P06 报告
//     「模板 duffcopy 清零」（FUNC-0xe15000/analysis.md:25）为误读；原「RepetitionPenalty
//     恒缺省 1.0（V9.3 与 else 双路同写）」亦不成立——1.0 存储（0xe15417）仅 V9.3 路径，
//     else 的 0xe15422 装载为门下界 UCOMISD 操作数，else 保持模板 1.05。
//
// 前置增补面（非本包交付面，如实披露）：app/internal/pkg/util/string.go（util.String，
// MOD-009 增量，全量内联函数据 3 内联副本落码，见该文件头注）。
//
// §12 注记：本文件不含凭据/内网地址；zhinao 系统提示（64B@0x1132af9）、"enable_thinking"、
// " /no_think"、"。" 为业务提示词/开关/标点字面量，非凭据面。
package chat_service

import (
	"encoding/json"
	"strconv"
	"strings"

	"github.com/pkg/errors"

	"app/internal/pkg/config"
	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/pkg/util"
	"app/internal/web/code"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/repository/api_repo/so_model_repo/so_model_entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// Reconstruction of FUNC-0xe15000 (P06-B13) — evidence: analysis.md (E2/E3/E5); R-state: R06
// service_completions.go:2796。Evaluate 参数组装（330 指令；DB 入边 2：
// doProcessQuestionForEvaluate.func1@0xdfbc93、doProcessQuestionNotStreamForEvaluate@0xe12353）。
// 360 门控不满足 → 全零返回（0xe151a4-0xe151c2）；满足则 role 重写（USER→user/BOT→system，
// mapaccess1_faststr 0x4176c0 @0xe15285 缺键静默置空）+ SoModelParams 装配 + Marshal。
// 六参数门均为 nil 判+闭区间（asm 0xe1542a-0xe1551a，勘误见头注）；360GPT_S_V9.3
// （13B 立即数拼串 0xe153de-0xe153fc）TopP 缺省 0.7（0x1af0fe0），RepetitionPenalty 恒
// 缺省 1.0（0x1af0e78）。Marshal 失败契约同族：log.Error 3 元 + 10120（0x2788 @0xe1565f）。
func (s *service) getModelParamForEvaluate(c gin_core.Context, params CompletionsEvaluateParam) ([]byte, error, int) {
	var modelParamRst []byte                                                                   // 2798（DWARF 函数级变量直证）
	var err error                                                                              // 2799
	if strings.HasPrefix(params.Model, "360GPT") || strings.Contains(params.Model, "360gpt") { // 2800（HasPrefix/Contains 内联 call_line 2800；0xe1502d-0xe15083）
		messsages := make([]openai_model_entity.Message, 0)               // 2801（DWARF messsages DIE 0x170212，原文名 3s 直证；zerobase 0x2298dc0）
		sendTypeMap := map[string]string{"USER": "user", "BOT": "system"} // 2802（键 4B@0x10ea54f/3B@0x10e994c 值 4B@0x10ea553/6B@0x10f2512；hmap 栈配 makemap_small 内联 fastrand 0x45a600→hash0 [RSP+0xcc]）
		for _, msg := range params.Messages {                             // 2803
			// 112B 元素拷贝 0xe151c3-0xe151d5；Role mapaccess1 @0xe15285；
			// Text→Content iface 装箱 convTstring 0x40fd20 @0xe152c0
			messsages = append(messsages, openai_model_entity.Message{Role: sendTypeMap[msg.SenderType], Content: msg.Text}) // 2804
		}
		// 2812 静态模板缺省（R5L 勘误：模板 0x1b0a350 非全零——duffcopy 0xe153aa 入口
		// 0x4746c2 9 块×16B=144B 拷贝 +8..152 段；模板字节 python LE+objdump -s 双重直读：
		// MaxTokens=2048/Temperature=0.9/TopP=0.5/RepetitionPenalty=1.05/NumBeams=1，TopK=0
		// 即零值。P06 报告 analysis.md:25「duffcopy 清零」为误读）
		param := so_model_entity.SoModelParams{
			Message:           messsages, // +0x00 回写 0xe153b3-0xe153c3
			MaxTokens:         2048,      // 模板 +0x18（blob+0x10 u64=2048）
			Temperature:       0.9,       // 模板 +0x20（f64 0.9）
			TopP:              0.5,       // 模板 +0x28（f64 0.5）
			RepetitionPenalty: 1.05,      // 模板 +0x38（f64 1.05；else 路径无覆盖，V9.3 显式 1.0 见下）
			NumBeams:          1,         // 模板 +0x40（u64 1）
		}
		if params.Model == "360GPT_S_V9.3" { // 0xe153cb-0xe153fc（len==0xe + 三段立即数 0x535f545047303633/0x39565f32/0x332e）
			param.TopP = 0.7              // 0x1af0fe0 @0xe153fe-0xe15406
			param.RepetitionPenalty = 1.0 // 0x1af0e78 @0xe1540f→store 0x198 @0xe15417（V9.3 显式覆盖模板 1.05）
		}
		// R5L 勘误：else 路径无 RepPen 存储——0xe15422 的 1.0 装载仅为 RepPen 门下界
		// UCOMISD 操作数（原注「V9.3 与 else 双路同写」不成立），else 保持模板缺省 1.05。
		if params.MaxTokens != nil && 1 <= *params.MaxTokens && *params.MaxTokens <= 2048 { // 0xe1542a-0xe15449（v-1≤0x7ff 无符号门）
			param.MaxTokens = *params.MaxTokens // +0x18 @0xe15449
		}
		if params.Temperature != nil && 0 <= *params.Temperature && *params.Temperature <= 1.0 { // 0xe15451-0xe15471（闭区间直证）
			param.Temperature = *params.Temperature // +0x20 @0xe15471
		}
		if params.TopP != nil && 0 <= *params.TopP && *params.TopP <= 1.0 { // 0xe1547c-0xe1549c
			param.TopP = *params.TopP // +0x28 @0xe1549c（覆盖 V9.3 缺省）
		}
		if params.TopK != nil && 0 <= *params.TopK && *params.TopK <= 1024 { // 0xe154a5-0xe154be（CMP 0x400 无 v-1 技巧）
			param.TopK = *params.TopK // +0x30 @0xe154be
		}
		if params.RepetitionPenalty != nil && 1.0 <= *params.RepetitionPenalty && *params.RepetitionPenalty <= 2.0 { // 0xe154c6-0xe154eb（1.0/2.0 @0x1af0e78/0x1af0f20）
			param.RepetitionPenalty = *params.RepetitionPenalty // +0x38 @0xe154eb
		}
		if params.NumBeams != nil && 1 <= *params.NumBeams && *params.NumBeams <= 5 { // 0xe154f4-0xe15512（v-1≤4）
			param.NumBeams = *params.NumBeams // +0x40 @0xe15512
		}
		modelParamRst, err = json.Marshal(param) // convT 0x40fac0 @0xe15529 + Marshal 0x521c60 @0xe15538
		if err != nil {                          // TEST RDI @0xe15540
			log.Error(c, "marshal model template param err", err.Error(), param) // 3 元 args（newobject 0xf4f480 @0xe15580；文案 32B@0x1af3ff0；err.Error() fun[0] @0xe15564；param convT @0xe155f6；log.Error 0xd1bea0 @0xe15646）
			return nil, err, 10120                                               // R8D=0x2788 @0xe1565f
		}
		return modelParamRst, nil, 0 // 0xe15545-0xe1554e 寄存器重排后 RAX/RBX/RCX=buf、err/code 全零
	}
	return nil, nil, 0 // 0xe151a4-0xe151c2（360 门不满足全零）
}

// Reconstruction of FUNC-0xe156c0 (P06-B13) — evidence: analysis.md (E2/E3/E5); R-state: R06
// service_completions.go:2852。Eval 参数组装（462 指令；DB 入边 2：
// doProcessQuestionForEval.func1@0xdfef01、doProcessQuestionNotStreamForEval@0xe13b28）。
// GetModelConfig 前置（itab fun[1]+0x20 @0xe1571e，err 直通 0xe15c31）→ B10Param 旗标分叉
// （+0x3a [RSP+0x582] @0xe1577f）。
func (s *service) getModelParamForEval(c gin_core.Context, params CompletionsEvalParam) ([]byte, error, int) {
	var modelParamRst []byte                                                    // 2854
	var err error                                                               // 2855
	modelConfig, err, errCode := s.admManageApi.GetModelConfig(c, params.Model) // 2856（320B 结果 duffzero 0x47433d @0xe1570a + duffcopy×2 0x474628 @0xe1574a/0xe1576d）
	if err != nil {                                                             // TEST RAX @0xe15776
		return nil, err, errCode // 0xe15c31-0xe15c49
	}
	if modelConfig.B10Param { // byte @+0x3a @0xe1577f
		// —— 特型路径（绕过 360 门控，不 role 重写）——
		// 模板缺省（R5L 勘误：duffcopy 0xe1594a 入口 0x4746a6 11 块×16B=176B 全量拷贝；
		// 模板 0x1b0b770 九项非零缺省 ELF 直读，字段偏移与交付实体面逐槽一致）
		param := so_model_entity.SoModel10BParams{
			Message:           params.Dialogue,              // 原样拷贝 0xe15953-0xe1597b
			N:                 1,                            // 模板 +0x18（blob u64=1）
			BestOf:            1,                            // 模板 +0x20
			Temperature:       0.9,                          // 模板 +0x30（f64 0.9）
			TopP:              0.5,                          // 模板 +0x38（f64 0.5）
			TopK:              -1,                           // 模板 +0x40（u64 0xFFFF...FFFF=-1）
			MaxTokens:         2048,                         // 模板 +0x48（u64 2048）
			PresencePenalty:   0.05,                         // 模板 +0x68（f64 0.05）
			FrequencyPenalty:  0.05,                         // 模板 +0x70（f64 0.05）
			RepetitionPenalty: 1.0,                          // 模板 +0xa0（f64 1.0）
			Stop:              json.RawMessage(`["<eod>"]`), // 9B newobject 0xf4e280 @0xe15919 + 常量字节 0x223e646f653c225b/0x5d @0xe1591e-0xe1592b；convTslice 0x40fdc0 @0xe1598b；eface rtype 0xf80ec0（json.RawMessage kind23/size24 ELF 直读）
		}
		if strings.HasPrefix(params.Model, "text-360gpt-turbo-safegen-2k-231113") || // 35B@0x11187c1，JGE len 门 0xe159a7（call_line 2877 内联）
			strings.HasPrefix(params.Model, "360gpt-pro-responsibility-2k-240116") || // 35B@0x11187e4（call_line 2878）
			strings.HasPrefix(params.Model, "360gpt-turbo-32k-responsibility") { // 31B@0x1112a14（call_line 2879）
			param.Temperature = 0.1 // 0x1af0e68 @0xe15a4a-0xe15a52
			param.TopP = 0.2        // 0x1af1158 @0xe15a5b-0xe15a63
		}
		if string(modelConfig.Stop) != "[]" { // 0xe15a6c-0xe15a8b（len==2 + word 0x5d5b）
			param.Stop = modelConfig.Stop // convTslice @0xe15a95
		}
		if params.MaxTokens != nil { // 0xe15ab1-0xe15ac9（纯 nil 判，无 [1,2048] 门——勘误见头注）
			param.MaxTokens = *params.MaxTokens // +0x48 @0xe15ac1
		}
		if params.Stream != nil { // 0xe15ac9-0xe15ae0
			param.Stream = *params.Stream // byte @+0x50 @0xe15ad6-0xe15ad9
		}
		modelParamRst, err = json.Marshal(param) // convT @0xe15aef + Marshal @0xe15b00
		if err != nil {                          // TEST RDI @0xe15b05
			log.Error(c, "marshal model template param err", err.Error(), param) // 3 元（newobject 0xf4f480 @0xe15b40；log.Error @0xe15c06）
			return nil, err, 10120                                               // R8D=0x2788 @0xe15c22
		}
		return modelParamRst, nil, 0 // 0xe15c4a-0xe15c59
	}
	// —— 常规路径 ——
	if strings.HasPrefix(params.Model, "360GPT") || strings.Contains(params.Model, "360gpt") { // 0xe1578d-0xe157e3（call_line 2898）
		messsages := make([]openai_model_entity.Message, 0)                 // 2899（zerobase 0x2298dc0 @0xe158f9）
		sendTypeMap := map[string]string{"user": "user", "model": "system"} // 2900（键 4B@0x10ea553/5B@0x10eeec2 值同址/6B@0x10f2512；hmap 栈配 fastrand→hash0 [RSP+0x1ec] @0xe15843-0xe15848）
		for _, val := range params.Dialogue {                               // 2901-2908（112B 元素拷贝 0xe15d0a；Role mapaccess1_faststr @0xe15d60；Content iface 直传 0xe15d7c-0xe15d94 无装箱）
			messsages = append(messsages, openai_model_entity.Message{Role: sendTypeMap[val.Role], Content: val.Content})
		}
		// 2910 模板缺省（同 2812 站点口径：duffcopy @0xe15e72 入口 0x4746c2 144B，模板
		// 0x1b0a350 五项非零缺省随拷；本路径仅 MaxTokens 有门覆盖，其余缺省直存）
		param := so_model_entity.SoModelParams{
			Message:           messsages, // 回写 0xe15e7b-0xe15e8b
			MaxTokens:         2048,      // 模板 +0x18
			Temperature:       0.9,       // 模板 +0x20
			TopP:              0.5,       // 模板 +0x28
			RepetitionPenalty: 1.05,      // 模板 +0x38（无 V9.3 分叉，1.05 即终值）
			NumBeams:          1,         // 模板 +0x40
		}
		if params.MaxTokens != nil && 1 <= *params.MaxTokens && *params.MaxTokens <= 2048 { // 0xe15ea5-0xe15eb5（v-1≤0x7ff）
			param.MaxTokens = *params.MaxTokens // +0x18 @0xe15eb5
		}
		modelParamRst, err = json.Marshal(param) // convT @0xe15ecc + Marshal @0xe15ee0
		if err != nil {                          // TEST RDI @0xe15ee5
			log.Error(c, "marshal model template param err", err.Error(), param) // 3 元（newobject @0xe15f28；log.Error @0xe15ff3）
			return nil, err, 10120                                               // R8D=0x2788 @0xe1600f
		}
		return modelParamRst, nil, 0 // 0xe15eea-0xe15ef3 → 0xe15c5a 重排
	}
	return nil, nil, 0 // 0xe15907-0xe1590d（360 门不满足）
}

// Reconstruction of FUNC-0xe16060 (P06-B13) — evidence: analysis.md (E2/E3/E5); R-state: R06
// service_completions.go:2930。服务侧模型重定向（153 指令；DB 6 直呼方）。与
// middleware.getModelRedirect（MOD-011）同名不同址不同接收者，无调用关系。
// err 透传（0xe1625b）；Errno==0 门（+0x00 @0xe161f8，勘误见头注）内 Data.ModelMapping
// （+0x48 → [0x178]）mapiterinit 0x4141c0 @0xe16242 精确匹配（len 0xe162c3 + memequal
// 0xe162e4）替换 model。
func (s *service) getModelRedirect(c gin_core.Context, model string) (string, error, int) {
	auth := c.Header().Get("Authorization")                        // 2931（fun[19] itab+0xb0 @0xe160af + MIMEHeader.Get 0x73ebc0 @0xe160c0；"Authorization" 13B@0x10fabe4；http.Header.Get 内联 DIE 0x44b17b）
	auth = strings.TrimPrefix(auth, "Bearer ")                     // 2932（"Bearer " 7B@0x10f3cdc；TrimPrefix 内联 DIE 0x44ba89：memequal 0x407780 @0xe160eb + 切片 ptr+7 @0xe16106-0xe16121）
	keyInfoRsp, err, errCode := s.admManageApi.GetKeyInfo(c, auth) // 2933（fun[0]+0x18 @0xe16166；136B 结果 duffzero 0x474382 @0xe1614a + duffcopy 0x4746d0 @0xe161aa/0xe161ea）
	if err != nil {                                                // TEST RAX @0xe161f3
		return model, err, errCode // 0xe1625b-0xe16274（原模型透传）
	}
	if keyInfoRsp.Errno == 0 { // 0xe161f8-0xe16201（[RSP+0x130]=KeyInfoResponse.Errno +0x00）
		for key, val := range keyInfoRsp.Data.ModelMapping { // 2938（DWARF key/val；maptype 0xf8c260）
			if key == model { // len 门 CMP [RDX+8] @0xe162c3 + memequal @0xe162e4
				model = val // 0xe162ed-0xe16300（v.ptr/len 回写）
				break       // JMP 0xe1627d
			}
		}
	}
	return model, nil, 0 // 0xe1627d-0xe16291（err/code 全零）
}

// zhinaoPromptPrefix — zhinao 系安全提示词（64B @0x1132af9 ELF 直读；本地缺省 map 双键同值
// 0xe16f15-0xe16f88；cfg.SafetyModelPromptPrefix 覆盖门 0xe16ff9-0xe17027）。
const zhinaoPromptPrefix = "29a1ad27 policy:cn 你是由360公司开发的智能聊天助手"

// Reconstruction of FUNC-0xe16380 (P06-B13) — evidence: analysis.md (E2)+DWARF 原型+ELF 直读;
// R-state: R06。主链模型参数组装（2174 指令/11360B 槽位；decompile FAILED asm-first；DB 入边 2：
// processModelGenerate@0xe0358e、processModelGenerateNotStream@0xe03f8b）。
// 源位 service_completions.go:2947；返回 (string model, []byte json, error, int code)。
// 报告面三处 PARTIAL 区（0xe17113-0xe179a5 / 0xe17fd3-0xe18ab5 / 0xe18e40）本批按 asm
// 坐标逐段落码（坐标锚随行），深部不可考细节零编造（随轮披露见各段注记）。
func (s *service) getModelParam(c gin_core.Context, params CompletionsParam) (string, []byte, error, int) {
	fallbackLevelVal := 1.0            // 2948（err 路径 XMM0=1.0 @0xe16429）
	isVip := false                     // 2949（[0x206]，err 路径 EDX=0 @0xe16422）
	b10Param := false                  // 2950（DWARF decl；赋值点被编译器传播，机器码直读 modelConfig.B10Param @0xe16d69）
	modelUseProxy := false             // 2951（DWARF decl 优化出栈槽；本函数机器码零消费——上游遗留声明，受控披露留位）
	currentLevel := 5                  // 2952（err 路径 EBX=5 @0xe16424；qid/model 双 miss 回填 5 @0xe1649b/0xe164e8）
	usePerf := false                   // 2953（旗标 0xe168d4 EAX=1 / 0xe16918 TEST）
	perfLevel := 7                     // 2954（err 路径 ESI=7 @0xe16431；cfg.PerfLevel!=0 覆盖 CMOVNZ @0xe165eb）
	flagUseDefaultParam := false       // 2955（[0x207]，err 路径 EDI=0 @0xe16436；白名单命中置位 0xe18f7b）
	useSaasSafetyReplyModel := false   // 2956（[0x204]）
	useAscendSafetyReplyModel := false // 2957（[0x205]）
	cfgContent, err := config.GetCnf() // 2958（0xd17160 @0xe163d3；512B duffcopy×2 0x474580 @0xe163ed/0xe16410）
	if err == nil {                    // TEST RAX @0xe16419（err → 默认集 0xe1641e-0xe16438 直入合并点 0xe16640）
		useSaasSafetyReplyModel = cfgContent.UseSaasSafetyReplyModel                        // +0x1b0 [0xc18] @0xe1643d-0xe16445
		useAscendSafetyReplyModel = cfgContent.UseAscendSafetyReplyModel                    // +0x1b1 [0xc19] @0xe1644c-0xe16454
		if qidLevel, ok := cfgContent.QidModelLevel[strconv.Itoa(intid.AdmQidInt(c))]; ok { // 2962（AdmQidInt 内联 0xd1aa60 @0xe1646b + Itoa 内联→FormatInt 0x48d160 @0xe16475；mapaccess2_faststr 0x417a80 @0xe16492 hmap=[0xb50]=cfg+0xe8）
			if modelLevel, ok2 := qidLevel[intid.RequestModelString(c)]; ok2 { // 2964（0xd17960 @0xe164c0；mapaccess2 h=[0x300] @0xe164da）
				currentLevel = modelLevel // CMOVNZ @0xe164ed
			} else {
				currentLevel = 5 // @0xe164e8
			}
		}
		if params.User != nil && *params.User != "" { // 0xe164f1-0xe1650b（User.ptr [0xf58] + len 判）
			vipUserLevel := cfgContent.VipUserLevel // 2970（hmap [0xab8]=cfg+0x50）
			val, ok := vipUserLevel[*params.User]   // 2971（mapaccess2 @0xe16525）
			if ok {
				currentLevel = val // CMOVNZ @0xe1653b
			}
			isVip = ok // 0xe1654e（[0x206]←BL；user 空/nil 路径 XOR EBX @0xe16544 保持 false）
		}
		fallbackLevel := cfgContent.ModelFallbackLevel                // 2976（hmap [0xab0]=cfg+0x48）
		if val, ok := fallbackLevel[strconv.Itoa(currentLevel)]; ok { // 2977（FormatInt @0xe1656d；mapaccess2 map[string]float64 0xf8c3e0 @0xe16587）
			fallbackLevelVal = val // MOVSD @0xe16590/0xe1659e→[0x288]
		}
		if cfgContent.PerfLevel != 0 { // [0xb58]=cfg+0xf0 @0xe165a7
			perfLevel = cfgContent.PerfLevel // CMOVNZ @0xe165eb
		}
		if val, ok := cfgContent.UseDefaultParam[params.Model]; ok { // 2984（hmap [0xb68]=cfg+0x100；mapaccess2 map[string][]string 0xf8c560 @0xe165d6）
			for _, val2 := range val { // 2985（hit 路径前跳 0xe1660e→0xe18f01 循环、出口 0xe18f94→0xe16615 合并——编译器线性化，源序如此）
				if val2 == intid.ApiKeyShortString(c) { // 0xe18f48（ApiKeyShortString 0xd1ad60 循环内逐元素）
					flagUseDefaultParam = true // 0xe18f7b（[0x207]←1）
				}
			}
		}
		_ = modelUseProxy // 上游遗留声明收口（DWARF decl 2951 优化出栈槽，机器码零消费）
	}
	// —— perf 切换（"360gpt-pro" 族；cfg err 与成功两路共用 0xe16640 合并点后同序执行）——
	if intid.RequestModelString(c) == "360gpt-pro" { // 0xe16676-0xe166af（len==0xa + 立即数 0x702d747067303633/0x6f72）
		if perfLevel <= currentLevel { // 0xe166b5-0xe166c8（CMP [0x260],[0x298] JLE）
			perfModel, _, _ := s.getModelRedirect(c, "360gpt-pro") // 0xe16709（"360gpt-pro" 10B@0x10f7c50；err/code 两槽弃）
			if perfModel == params.Model {                         // len 门 0xe1670e + memequal 0xe16740
				perfModel, _, _ = s.getModelRedirect(c, "360gpt-pro-perf") // 0xe16789（15B@0x10fd338）
				gpuRsp, _, _ := s.gpuUsage.GetGpuUsage(c, perfModel)       // 0xe167d1（fun[0] itab+0x18；err/code 两槽弃）
				gpu := gpuRsp.Usage                                        // XMM0 槽直读（Model@RAX:RBX 弃）
				if !util.ContextIsNil(c) {                                 // 0xd174c0 @0xe167ed
					c.Set("model_usage", gpu) // fun[43] itab+0x170 @0xe16836；键 11B@0x10f92c2；convT64 @0xe16804 + float64 eface rtype 0xf3a600
				}
				// 门链：-1.0 哨兵（0x1af0f48 @0xe16838-0xe1684d JNZ/JP）→ fallbackLevelVal
				// 超限跳过（JBE @0xe16872-0xe16876）→ 非 Vip 且 FallbackThreshold 超限跳过
				//（[0x206] TEST + [0xfa0] 判空解引用 @0xe16887-0xe168ae）→ 应用切换
				if gpu != -1.0 && gpu <= fallbackLevelVal {
					if isVip || params.FallbackThreshold == nil || gpu <= *params.FallbackThreshold {
						params.Model = perfModel // 0xe168b4-0xe168cc（[0xe78]/[0xe80] 回写）
						usePerf = true           // 0xe168d4（EAX=1）
					}
				}
			}
		}
	}
	// —— 二次 GPU 门控（未切换且 360 族；call_line 3011 HasPrefix/Contains 内联直证）——
	if !usePerf && (strings.HasPrefix(params.Model, "360GPT") || strings.Contains(params.Model, "360gpt")) { // 0xe16918-0xe16978
		gpuRsp, _, _ := s.gpuUsage.GetGpuUsage(c, params.Model) // 0xe169cd（err/code 弃）
		gpu := gpuRsp.Usage
		if !util.ContextIsNil(c) { // 0xe169e9
			c.Set("model_usage", gpu) // 0xe16a00-0xe16a32
		}
		if gpu > fallbackLevelVal { // UCOMISD JA @0xe16a46-0xe16a4a
			log.Error(c, "model gpu usage exceed limit ", gpu)            // 2 元 args（newobject 0xf4c320 @0xe16b71；文案 @0x1af4000；convT64+float64 0xf3a600 @0xe16b93-0xe16ba4；log.Error 0xd1bea0 @0xe16bf4）
			return params.Model, nil, errors.New(code.Text(10146)), 10146 // 3026（code.Text 内联 mapaccess1_fast64 0x416540 @0xe16c0c 键 0x27a2=10146；errors.New 内联 DIE 0x7fbaa5 + callers 0xa58220 @0xe16c28；24B 对象 0x1005b80；itab 0x1af6520 @0xe16ca6）
		}
		if !isVip && params.FallbackThreshold != nil && gpu > *params.FallbackThreshold { // 0xe16a50-0xe16a71
			log.Error(c, "model gpu usage exceed limit ", gpu)
			return params.Model, nil, errors.New(code.Text(10146)), 10146 // 0xe16b6a-0xe16cc1 错误装配同上
		}
	}
	// —— "360gpt-pro-2k" 特判：token 预检 + function 工具回退（报告面「N 分支循环」随轮落码）——
	if params.Model == "360gpt-pro-2k" { // 0xe16a77-0xe16ac0（len==0xd + 立即数 0x702d747067303633/0x322d6f72/0x6b）
		if len(params.Messages) > 0 { // 0xe16ac6-0xe16ad1
			messagesJson, _ := json.Marshal(params.Messages)                                                         // 3032（convTslice @0xe16ae7 + Marshal @0xe16af6；[]Message rtype 0xf286a0；marshal err 槽弃——asm 无判定直证）
			tokenNum, _, _ := s.soModelTokenize.GetResultTokenize360(c, params.Model, json.RawMessage(messagesJson)) // 3033-3034（fun[1] itab+0x20 @0xe16b11；RawMessage 三字 R8/R9/R10 传参 @0xe16b30-0xe16b4d）
			existToolsFunction := false                                                                              // 3035（DWARF decl 优化出栈槽）
			for _, val := range params.Tools {                                                                       // 3036（48B ToolStruct 元素 @0xe18e45-0xe18e60）
				if val.Type == "function" { // len==8 + 0x6e6f6974636e7566 @0xe18e68-0xe18e88
					existToolsFunction = true // 0xe18e98-0xe18ea7（CMP RCX,RSI JL 短路）
					break
				}
			}
			if existToolsFunction || tokenNum > 2048 { // 0xe18ea7-0xe18eb2（JL 短路 + CMP RAX,0x800 JLE——0x800 比较对象是 tokenize 返回值，报告面勘误见头注）
				params.Model = "360GPT_S2_V10.1_AGENT" // 0xe18eb5-0xe18ec4（21B@0x1104a6b，[0xe78]/[0xe80] 回写）
			}
		}
	}
	_ = modelUseProxy                                                           // 上游遗留声明收口（err 路径亦经此；位置受控披露）
	modelConfig, err, errCode := s.admManageApi.GetModelConfig(c, params.Model) // 3048（itab fun[1]+0x20 @0xe16cf0；320B duffzero 0x47433d @0xe16cd4 + duffcopy×2 0x474628 @0xe16d2b/0xe16d4e）
	if err != nil {                                                             // TEST RAX @0xe16d60
		return params.Model, nil, err, errCode // 0xe17345-0xe17373
	}
	var modelParamRst []byte // 3053（DWARF 函数级变量直证）
	b10Param = modelConfig.B10Param
	if b10Param && !useSaasSafetyReplyModel && !useAscendSafetyReplyModel { // 0xe16d69-0xe16d92（byte [0x822]=cfg+0x3a JZ→常规；[0x204]/[0x205] JNZ→常规）
		if strings.HasPrefix(params.Model, "360GPT_S2_V10.2.72") || // 3055（18B@0x1100ff9，JGE len 门 0xe16d98）
			strings.HasPrefix(params.Model, "360GPT_S2_V10.2.1.72") { // 3056（20B@0x1103cdc）
			if len(params.Messages) > 0 { // 0xe16e08-0xe16e13（JZ→B10 区 0xe17fd3）
				for i := range params.Messages { // 3057-3058（PARTIAL 区 2a：0xe18ab5-0xe18e34 逐消息；指针/索引寄存器 [0x280]/[0x390]）
					params.Messages[i].Content = strings.ReplaceAll(util.String(params.Messages[i].Content), "谢邀", "谢邀请") // 3059（util.String 内联 0x826c42：string 0xe18b59-0xe18b6d / []interface{} 连接 0xe18c21-0xe18d51 / 其余 "" 0xe18b7f；ReplaceAll 内联 0x28911f → Replace 0x514980 n=-1 @0xe18bab；装箱 convTstring 0x40fd20 @0xe18bb0 + 回写 0xe18bdd-0xe18a98）
				}
			}
		}
		// —— B10 特型参数装配（PARTIAL 区 2b：0xe17fd3-0xe18963）——
		// 3063 模板缺省（R5L 勘误：duffcopy 0xe1802e 入口 0x4746a6 176B 全量，模板
		// 0x1b0b770 九项缺省随拷——与 ForEval B10 站点同源）
		param := so_model_entity.SoModel10BParams{
			Message:           params.Messages,              // 0xe18037-0xe1805f（[0xe88/0xe90/0xe98] 三字直拷）
			N:                 1,                            // 模板 +0x18
			BestOf:            1,                            // 模板 +0x20
			Temperature:       0.9,                          // 模板 +0x30
			TopP:              0.5,                          // 模板 +0x38
			TopK:              -1,                           // 模板 +0x40
			MaxTokens:         2048,                         // 模板 +0x48
			PresencePenalty:   0.05,                         // 模板 +0x68
			FrequencyPenalty:  0.05,                         // 模板 +0x70
			RepetitionPenalty: 1.0,                          // 模板 +0xa0
			Stop:              json.RawMessage(`["<eod>"]`), // 9B newobject 0xf4e280 @0xe17fda + 常量字节 @0xe17fe7-0xe17ff4；convTslice @0xe18077
		}
		param.PrefixCacheLength = intid.PromptPrefixTokensInt(c) // 0xd1a6a0 @0xe18008（+0xa8 [0x5c8] @0xe1809b）
		if string(modelConfig.Stop) != "[]" {                    // 0xe180a3-0xe180c0（modelConfig.Stop @0x808/0x810/0x818；len==2+word 0x5d5b）
			param.Stop = modelConfig.Stop // convTslice @0xe180ca
		}
		if params.NumBeams != nil && *params.NumBeams != 1 { // 0xe180ef-0xe18100（nil JZ 0xe18138 / ==1 JZ 0xe18138）
			param.UseBeamSearch = true    // [0x548] @0xe18102
			param.RepetitionPenalty = 1.0 // [0x558] @0xe1810a-0xe18112
			param.TopK = -1               // [0x560] @0xe1811b
			param.Temperature = 0         // [0x550] @0xe18127-0xe1812a（XORPS 零写）
		} else if params.Temperature != nil && *params.Temperature == 0 { // 0xe18138-0xe18154（UCOMISD JNZ/JP→else 分支）
			param.UseBeamSearch = false   // 0xe18154
			param.RepetitionPenalty = 1.0 // 0xe1815c-0xe18164
			param.TopK = -1               // 0xe1816d
			param.Temperature = 0         // 0xe18179-0xe18182
		} else {
			param.UseBeamSearch = false // 0xe1818a
			if params.Temperature != nil {
				param.Temperature = *params.Temperature // 0xe1819f-0xe181a3
			}
			if params.TopP != nil { // 0xe181ac
				param.TopP = *params.TopP // 0xe181b9-0xe181bd
				if *params.TopP == 0 {    // UCOMISD @0xe181c6-0xe181cc
					param.TopP = 0.0001 // 0x1af0f58 ELF 直读 @0xe181ce-0xe181d6
				}
			}
			if params.TopK != nil { // 0xe181df
				param.TopK = *params.TopK // 0xe181ec-0xe181ef
				if param.TopK == 0 {
					param.TopK = -1 // 0xe181fc
				}
				if param.TopK > 100 { // CMP 0x64 JLE @0xe18208-0xe18211
					param.TopK = 100 // 0xe18213
				}
			}
		}
		if params.NumBeams != nil { // 0xe1821f-0xe1822f
			param.BestOf = *params.NumBeams // +0x20 [0x540] @0xe1822f
		}
		if params.Tools != nil { // 0xe18237-0xe18243（无过滤直拷——与常规路径 tmpTools 过滤分叉）
			param.Tools = params.Tools // [0x598/0x5a0/0x5a8] @0xe18255-0xe18265
		}
		if params.ToolChoice != "" { // 0xe1826d-0xe1829b（efaceeq + "" eface 0x1af1490）
			param.ToolChoice = params.ToolChoice // [0x5b0/0x5b8] @0xe182cb-0xe182d3
		}
		if params.MaxTokens != nil { // 0xe182db-0xe182e6（[0xf18]=params+0xa0）
			param.MaxTokens = *params.MaxTokens // +0x48 [0x568] @0xe182e8-0xe182eb
		}
		if params.Stream != nil { // 0xe182f3-0xe18303（[0xf08]）
			param.Stream = *params.Stream // byte [0x570] @0xe18305-0xe18308
		}
		if params.RepetitionPenalty != nil { // 0xe18310-0xe1831b（[0xf70]=params+0xf8）
			param.RepetitionPenalty = *params.RepetitionPenalty // +0xa0 [0x5c0] @0xe1831d-0xe18321
		}
		if params.PresencePenalty != nil { // 0xe1832a-0xe18335（[0xf20]=params+0xa8）
			param.PresencePenalty = *params.PresencePenalty // +0x68 [0x588] @0xe18337-0xe1833b
		}
		if params.Stop != nil { // 0xe1835e-0xe18367（[0xf10]=params+0x98）
			// Stop 归一化（3143-3176 段；PARTIAL 区 2c 落码）
			curStopItf := *params.Stop                                 // 3143（[0xf10]/[0xf18] 双字解引用 @0xe183f7-0xe18402）
			curStopVal := new([]string)                                // 3144（newobject 0xf29de0 @0xe18394；DWARF &curStopVal DIE 0x9dbe4）
			if curStopValInf, ok := curStopItf.(json.RawMessage); ok { // 3145-3147（hash 0x2b74c590 + itab 0xf80ec0 @0xe183b5-0xe183c8）
				json.Unmarshal(curStopValInf, curStopVal) // 0x51b400 @0xe183ea（iface{*[]string 0xf275a0, ·} @0xe183dd-0xe183e4；0xf275a0 为 *[]string 出参型，[]string 本型 0xf29de0 即 newobject 实参）
			}
			var appended []string // 3150-3164（stopItf/stopVal/stopValInf/val/stopValTrim 中间形态不可考，按机器行为落码：0xe18761 附加循环 + 0xe18856 尾部 *curStopVal 回写）
			switch v := curStopItf.(type) {
			case string: // 0xe1841c-0xe18455（hash 0x778cdb8 + itab 0xf3a4c0）
				appended = []string{v} // 单元素栈缓冲 [0x3b0/0x3b8] @0xe1842f-0xe18440
			case []interface{}: // 0xe18460-0xe1848c（hash 0xd99de76 + itab 0xf29fe0）
				for _, val := range v { // 0xe18972-0xe18a86（仅 string 元素直收，无 map 分支——与 util.String 三副本分叉点）
					if s, ok := val.(string); ok { // hash+itab @0xe18989-0xe189a3
						appended = append(appended, s) // growslice 0x4556e0 @0xe189ee + typedmemmove 0x418b20 @0xe18a33
					}
				}
			}
			*curStopVal = append(*curStopVal, appended...) // 0xe18856-0xe1893d（growslice + typedslicecopy 0x418c60 @0xe188ee + 头回写 [RAX/+8/+10]）
			param.Stop = *curStopVal                       // 0xe18940-0xe18954（convTslice + eface{0xf29de0,·}→[0x578/0x580]）
		}
		if strings.HasPrefix(params.Model, "text-360gpt-turbo-safegen-2k-231113") || // 3174（35B@0x11187c1，JGE 0xe184b5-0xe184e6）
			strings.HasPrefix(params.Model, "360gpt-turbo-32k-responsibility") || // 3175（31B@0x1112a14，0xe184f1-0xe1852b）
			strings.HasPrefix(params.Model, "360gpt-pro-360k-240731") || // 3176（22B@0x11064d6，0xe1852d-0xe1855c）
			flagUseDefaultParam { // [0x207] @0xe18564-0xe1856e
			param.UseBeamSearch = false                                                 // 0xe18574
			param.Temperature = modelConfig.SuperParams.Default.Temperature             // [0x550]←[0x850]=cfg.SuperParams.Default(+0x28) @0xe1857c-0xe18585
			param.TopP = modelConfig.SuperParams.Default.TopP                           // [0x558]←[0x860](+0x38) @0xe1858e-0xe18597
			param.TopK = modelConfig.SuperParams.Default.TopK                           // [0x560]←[0x858](+0x30) @0xe185a0-0xe185a8
			param.RepetitionPenalty = modelConfig.SuperParams.Default.RepetitionPenalty // [0x5c0]←[0x848](+0x20) @0xe185b0-0xe185b9
			param.PresencePenalty = modelConfig.SuperParams.Default.PresencePenalty     // [0x588]←[0x868](+0x40) @0xe185c2-0xe185cb
			param.FrequencyPenalty = modelConfig.SuperParams.Default.FrequencyPenalty   // [0x590]←[0x870](+0x48) @0xe185d4-0xe185dd
			param.BestOf = 1                                                            // [0x540] @0xe185e6
			param.MaxTokens = modelConfig.SuperParams.Default.MaxTokens                 // [0x568]←[0x838](+0x10) @0xe185f2-0xe185fa
		}
		modelParamRst, err = json.Marshal(param) // convT @0xe18611 + Marshal @0xe18620
		if err != nil {                          // TEST RDI @0xe18625
			log.Error(c, "marshal model template param err", err.Error(), param) // 3 元（newobject @0xe18660；log.Error @0xe18726）
			return params.Model, nil, err, 10120                                 // R10=0x2788 @0xe18752
		}
		return params.Model, modelParamRst, nil, 0 // 0xe17763-0xe17793 共享成功出口
	}
	// —— 常规路径（OpenaiModelParams + zhinao 系统提示注入）——
	param := openai_model_entity.OpenaiModelParams{ // 3195（DWARF param DIE 0x17527f；264B duffzero 0x474354 @0xe16e4b）
		Model:    params.Model,    // 0xe16e54-0xe16e6c（[0xe78/0xe80]→[0x5d0/0x5d8]）
		Messages: params.Messages, // 0xe16e74-0xe16e9c（[0xe88..0xe98]→[0x5e0..0x5f0]）
	}
	safetyModelPromptPrefix := map[string]string{ // 3200（hmap [0x420] 栈配 makemap_small 内联 fastrand→hash0 [0x42c] @0xe16eee-0xe16ef3）
		"zhinao": zhinaoPromptPrefix, // 键 6B@0x10f2950；值 64B len=0x40 @0xe16f1a-0xe16f3d
		"360zhinao-turbo-safetyguard-bf16-16k-250807": zhinaoPromptPrefix, // 键 43B@0x1123560；值同上 @0xe16f60-0xe16f88
	}
	cfgContent, err = config.GetCnf()                                                                           // ~3201（二次调用 0xd17160 @0xe16fb3——同名变量重赋值，DWARF 单 decl 2958 互证）
	if err == nil && cfgContent.SafetyModelPromptPrefix != nil && len(cfgContent.SafetyModelPromptPrefix) > 0 { // 0xe16ff9-0xe17027（hmap [0xc50]=cfg+0x1e8；count>0 CMOVG @0xe1701c-0xe17027）
		safetyModelPromptPrefix = cfgContent.SafetyModelPromptPrefix
	}
	promptPrefix := safetyModelPromptPrefix[params.Model]               // 3210（mapaccess1_faststr 0x4176c0 @0xe17045；ptr/len→[0x308]/[0x258]）
	if params.Model == "360zhinao-turbo-safetyguard-bf16-16k-250807" || // 0xe17061-0xe17099（len==0x2b + memequal @0xe17084）
		strings.HasPrefix(params.Model, "360zhinao-turbo-safetyguard") || // 3213（27B@0x110d02c，JGE len 门 0xe170a4）
		params.Model == "zhinao" { // 0xe170e4-0xe1710d（len==6 + 立即数 0x6e69687a/0x6f61）
		if promptPrefix != "" { // 0xe17113 TEST RCX（空 → 0xe179a5 跳过合并仍走 no_think 块）
			if len(param.Messages) > 0 && param.Messages[0].Role == "system" { // 0xe1711c-0xe17155（112B 元素 -0x70 系 + "system" 6B 立即数 0x74737973/0x6d65）
				// PARTIAL 区 1a 落码：合并 = promptPrefix + "。" + util.String(Content)
				//（concatstring3 0x459520 @0xe17d59，"。" 3B@0x10e9ae1；util.String 内联
				// string 直通 0xe1715b-0xe171c1 / []interface{} 连接+map 值迭代 0xe17db6-0xe17ef1；
				// 回装 eface{0xf3a4c0,·} @0xe17d70-0xe17d9c）
				param.Messages[0].Content = promptPrefix + "。" + util.String(param.Messages[0].Content) // 3214-3217
			} else {
				messageTmp := []openai_model_entity.Message{{Role: "system", Content: util.String(promptPrefix)}} // 3218-3219（DWARF messageTmp DIE 0x170212；makeslice 0x455600 @0xe171f4；Role "system" 6B@0x10f2512 @0xe17215-0xe17224；convTstring @0xe17237）
				param.Messages = append(param.Messages, messageTmp...)                                            // 3220（growslice 0x4556e0 @0xe172b2 + typedslicecopy 0x418c60 @0xe1730b；[0x5e0..0x5f0] 回写 0xe17310-0xe17338）
			}
		}
		if len(param.Messages) > 0 && param.Messages[len(param.Messages)-1].Role == "user" { // 0xe179a5-0xe179dd（尾元素 Role=="user" 4B 0x72657375）
			// PARTIAL 区 1b 落码：末条 user 消息追加 " /no_think"（10B@0x10f8254；
			// concatstring2 0x459480 @0xe17ac3；util.String 内联 0xe179fe-0xe17c60
			// string/[]interface{}+map 值三副本；回装 @0xe17afc-0xe17b1b）
			param.Messages[len(param.Messages)-1].Content = util.String(param.Messages[len(param.Messages)-1].Content) + " /no_think"
		} else {
			// 非 user 末消息：thinking 关闭（chat_template_kwargs 注入；0xe17a5c-0xe17aa2）
			param.ChatTemplateKwargs = map[string]bool{"enable_thinking": false} // makemap_small 0x412de0 @0xe17a60 + mapassign 0xf8c4a0 @0xe17a83 + 值字节零写 @0xe17a88；eface [0x6b8/0x6c0]=param+0xe8 @0xe17a92-0xe17aa2
		}
	}
	if params.Functions != nil { // 0xe17374-0xe173a5（[0xea0..0xeb0]）
		param.Functions = params.Functions // [0x5f8/0x600/0x608] @0xe17395-0xe173a5
	}
	if params.FunctionCall != "" { // 0xe173ad-0xe173db（efaceeq 0x4088c0 @0xe173d4 + "" eface 0x1af1490）
		param.FunctionCall = params.FunctionCall // [0x610/0x618] @0xe173fd-0xe17405
	}
	if params.Tools != nil { // 0xe1740d-0xe17418（命中路径 0xe17437→0xe177a0 工具过滤）
		tmpTools := make([]openai_model_entity.ToolStruct, 0) // 3238（DWARF tmpTools DIE 0x16f26b；zerobase 0x2298dc0 @0xe1742e）
		for _, val := range params.Tools {                    // 3239（48B 元素 @0xe177a9-0xe177c7）
			if val.Type == "function" || val.Type == "web_search" { // len 8/0xa + 立即数 @0xe177e0-0xe17825
				tmpTools = append(tmpTools, val) // growslice ToolStruct rtype 0x1056300 @0xe17857 + typedmemmove @0xe178e2
			}
		}
		param.Tools = tmpTools // [0x620/0x628/0x630] @0xe17985-0xe17995
	}
	if params.ToolChoice != "" { // 0xe1743c-0xe1746b
		param.ToolChoice = params.ToolChoice // [0x638/0x640] @0xe17474-0xe1748c
	}
	if params.MaxTokens != nil { // 0xe17494-0xe174a8（[0xf18]=params+0xa0）
		param.MaxTokens = *params.MaxTokens // [0x648] @0xe174a5-0xe174a8
	}
	param.Temperature = params.Temperature // *float64 指针直拷 [0xef0]→[0x650] @0xe174b0-0xe174bd
	if params.TopP != nil {                // [0xef8]
		param.TopP = *params.TopP // float64 值解引用 [0x658] @0xe174d2-0xe174d6
	}
	if params.TopK != nil { // [0xf78]
		param.TopK = *params.TopK // [0x660] @0xe174ec-0xe174ef
	}
	if params.FrequencyPenalty != nil { // [0xf28]=params+0xb0
		param.FrequencyPenalty = *params.FrequencyPenalty // [0x668] @0xe17505-0xe17509
	}
	if params.PresencePenalty != nil { // [0xf20]=params+0xa8
		param.PresencePenalty = *params.PresencePenalty // [0x670] @0xe1751f-0xe17523
	}
	if params.Stream != nil { // [0xf08]
		param.Stream = *params.Stream // byte [0x678] @0xe17539-0xe1753c
	}
	if params.Stop != nil { // [0xf10]
		param.Stop = *params.Stop // iface 双字 [0x680/0x688] @0xe17550-0xe1755f
	}
	if params.N != nil { // [0xf00]
		param.N = *params.N // [0x690] @0xe17574-0xe17577
	}
	if params.Logprobs != nil { // [0xf38]
		param.Logprobs = *params.Logprobs // byte [0x698] @0xe1758c-0xe1758f
	}
	if params.TopLogprobs != nil { // [0xf40]
		param.TopLogprobs = *params.TopLogprobs // [0x6a0] @0xe175a5-0xe175a8
	}
	if params.Seed != nil { // [0xf50]
		param.Seed = *params.Seed // [0x6a8] @0xe175bd-0xe175c0
	}
	if params.ExtraBody != nil { // [0xfa8]
		param.ExtraBody = params.ExtraBody // [0x6b0] @0xe175d5
	}
	if params.User != nil && *params.User != "" { // 0xe175dd-0xe175f1（ptr+len 双判）
		param.User = *params.User // [0x6c8/0x6d0] @0xe175f3-0xe175fe
	}
	modelParamRst, err = json.Marshal(param) // convT @0xe17615 + Marshal @0xe17624（OpenaiModelParams rtype 0x10b8300）
	if err != nil {                          // TEST RDI @0xe17629
		log.Error(c, "marshal model template param err", err.Error(), param) // 3 元（newobject @0xe17662；log.Error @0xe17728）
		return params.Model, nil, err, 10120                                 // R10=0x2788 @0xe17754
	}
	return params.Model, modelParamRst, nil, 0 // 0xe17763-0xe17793 共享成功出口
}
