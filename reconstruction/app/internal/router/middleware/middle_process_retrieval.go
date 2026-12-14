// Reconstruction of app/internal/router/middleware — Retrieval 链（P07-B44 W12 波2b：
// FUNC-0xe8eba0/0xe8ec20/0xe8eea0/0xe8f760/0xe91fc0/0xe92200，asm-first）。
//
// getter（26 指令）：闭包型 0xfd86e0；func1 0xe8ebbf LEA rel32 自证；m 捕获 [fv+0x8]
// 写屏障——与 ProcessWebSearchAndRetrieval getter 同构。
//
// 同步检索：无 newproc（与 browser 扇出相反，asm 全函零命中）；白名单答短路经
// intid.RetrievalWhiteAnswer（键 retrieval_white_answer 由 getRetrievalResult 写入）；
// 空检索状态经 intid.IsRetrievalEmptyBool（键 is_retrieval_empty 仅在有结果时写 false）。
//
// §12 注记：本文件不含凭据/内网地址。
package middleware

import (
	"bytes"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"strings"
	"time"

	"app/internal/pkg/config"
	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/pkg/util"
	"app/internal/web/code"
	"app/internal/web/repository/api_repo/datasets_repo/datasets_entity"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/service/chat_service"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// defaultRetrievalPromptTpl — S11/S12 检索模板兜底（931B@0x1140fa6，len 0x3a3；
// 0xe90b2b MOV R10D,0x3a3 + 0xe90b32 LEA 实锚；err 路径 0xe90b25 同对）。
const defaultRetrievalPromptTpl = `你的任务是做一名问答助手，根据给定的【检索结果】来回答最后的【问题】。在回答问题时，你需要注意以下几点：
1.【检索结果】有多条，每条【检索结果】之间由###分隔。
2.如果某条【检索结果】与【问题】无关，就不要参考这条【检索结果】。
3.如果用户的问题能直接从【搜索结果】获取答案，就直接回答问题，不要强调客服的职责，同时避免出现无关话术，如"根据【检索结果】..."等。

4.当你不确定用户的问题时，可以询问用户要求澄清，以获取更多信息决定是否能回答。

5.当用户的问题无法从搜索结果获取答案时，一定要拒绝回答而非给出模糊答案。

6.当用户问的问题与检索结果不一致时，应当指出用户的问题里面的错误信息，并且修改正确后再返回。
【检索结果】

%s【问题】：`

// ProcessRetrieval — FUNC-0xe8eba0（middle_process_retrieval.go:30）。
func (m *middleware) ProcessRetrieval() gin_core.HandlerFunc {
	return func(c gin_core.Context) { // 捕获 m（asm [fv+0x8] 直证）
		m.processRetrievalBody(c)
	}
}

// processRetrievalBody — FUNC-0xe8ec20 体（middle_process_retrieval.go:31；122 指令）。
// 与 ModelDispatch.func1 同构骨架，差异：do 核心（0xe8eea0）与 cost 键
// "process_retrieval_cost"（22B@0x1105d5c，0xe8eced LEA 实锚）；无 zap/trace 段。
func (m *middleware) processRetrievalBody(c gin_core.Context) {
	t0 := time.Now()                                     // 0xe8ec53
	httpCode, errCode, reason := m.doProcessRetrieval(c) // 0xe8ec80 CALL
	ms := time.Since(t0).Milliseconds()                  // Sub 0x4d7c40 + 魔数除 1e6（0xe8ecbf）
	c.Set("process_retrieval_cost", ms)                  // fun[43]@+0x170（0xe8ed0b）；200 前打点
	if httpCode == 200 {                                 // CMP 0xc8（0xe8ed12）→ RET
		return
	}
	writeJSONContentType(c)                    // fun[42]@+0x168/fun[2]@+0x28（0xe8ed26-0xe8ed40）
	errRes := notStreamErrRes(errCode, reason) // FormatInt 0x48d160（0xe8edea）+ 直拼（无 code.Text 前缀）
	c.AbortWithStatusJSON(httpCode, errRes)    // fun[2]@+0x28（0xe8ee65）
}

// doProcessRetrieval — FUNC-0xe8eea0 体（middle_process_retrieval.go:48；406 指令）。
// 与 doModelDispatch 同构骨架；差异：无 bind 后原文复位（仅读后/重marshal 两处）；
// cfg.Tools→[]ToolStruct 注入段（0xe8f269-0xe8f339）；特判集七值→(400,1001,codeText)。
func (m *middleware) doProcessRetrieval(c gin_core.Context) (int, int, string) {
	var bodyBytes []byte
	if c.Request().Body != nil { // fun[37]@+0x140（0xe8eed5）；Body=http.Request+0x40
		bodyBytes, _ = io.ReadAll(c.Request().Body) // 0x40fe80/0x481b20 对（0xe8ef21/0xe8ef2e）；err 丢弃
	}
	c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // ★ 复位①0xe8ef6c 段（bytes.Buffer 型 0x100a7e0 直证）
	reply := new(chat_service.CompletionsParam)                 // newobject(0x10c59e0) 0xe8f08a
	if err := c.ShouldBindJSON(reply); err != nil {             // fun[50]@+0x1a8（0xe8f0a6）
		log.Error(c, err.Error(), c.Mid()) // [2]any convTstring + log.Error 0xd1bea0（0xe8f10f-0xe8f1c7）
		return 400, 1001, "请检查参数类型和必传参数"   // 0x190/0x3e9/36B@0x11199dc（0xe8f1d6 LEA）
	}
	cfg, err := config.GetCnf() // 0xd17160@0xe8f213（512B 栈结果；asm 0xe8f200 duffzero）
	if err != nil {
		log.Error(c, "tools config read fail:") // 1 参（静态串箱 0x1af1b60 → 23B@0x1107300 含尾冒号）
	} else if cfg.Tools != nil { // array 指针判（0xe8f269 TEST RDX；非 len 判，报告披露）
		tmpTools := []openai_model_entity.ToolStruct{} // newobject(0xf28760)+zerobase 0x2298dc0 直证（0xe8f2ad-0xe8f2c8）
		json.Unmarshal(cfg.Tools, &tmpTools)           // 0x51b400@0xe8f2ed；err 丢弃
		if len(tmpTools) != 0 {                        // TEST [hdr+8]（0xe8f2fa）
			reply.Tools = tmpTools // param.Tools@+0x50（0xe8f314-0xe8f335 写屏障段）
		}
	}
	replyNew, errObj, errno := m.updateParamByRetrieval(c, *reply) // 0xe8f760@0xe8f40b（param 344B 栈值拷）
	if errObj != nil {                                             // TEST RAX（0xe8f493）
		switch errno { // CMP RCX 七常量（0xe8f4a0-0xe8f4e0：0x2786/85/87/78/a9/aa/79）
		case 10118, 10117, 10119, 10104, 10153, 10154, 10105:
			return 400, 1001, code.Text(errno) // 0x190/0x3e9 + mapaccess1_fast64 直读 codeText（0xe8f4e9）
		default:
			return 500, errno, code.Text(errno) // 0x1f4（0xe8f516-0xe8f53d）
		}
	}
	*reply = replyNew                                   // typedmemmove(0x10c59e0) 0xe8f557-0xe8f5af 段
	b, _ := json.Marshal(*reply)                        // convT+Marshal 0x521c60（0xe8f5c9）
	c.Request().Body = io.NopCloser(bytes.NewBuffer(b)) // ★ 复位②0xe8f607 段（改写后参数重落盘）
	return 200, 0, ""                                   // 0xe8f716
}

// updateParamByRetrieval — FUNC-0xe8f760 体（middle_process_retrieval.go:93；1962 指令）。
// 分段（analysis.md S1-S12 锚点法）：工具唯一性→SearchMode/KnowledgeId/TopK/Score/FaqScore/
// AnswerMode 七项校验→query 兜底→rstLen 预算双路（360GPT 门）→同步检索→状态打点→白名单
// 短路→{{#context#}} 注入（system/尾 user 双路）→模板兜底注入。
//
// defer func1（0xe91fc0，注册 0xe8f7f1）：所有出口触发；剥 system+尾 user 消息 string 内容
// 残余 "{{#context#}}"——经捕获 &param 的消息共享底层数组对返回值可见（返回值拷贝先于 defer）。
func (m *middleware) updateParamByRetrieval(c gin_core.Context, param chat_service.CompletionsParam) (chat_service.CompletionsParam, error, int) {
	defer func() { // FUNC-0xe91fc0（源行 94；53→121 指令；Replace("",-1) 直证）
		if len(param.Messages) > 0 && param.Messages[0].Role == "system" { // len6 0x74737973+0x6d65
			if s, ok := param.Messages[0].Content.(string); ok { // hash 0x778cdb8 型判（0xe91ff8-0xe92005）
				param.Messages[0].Content = strings.Replace(s, "{{#context#}}", "", -1)
			}
		}
		if n := len(param.Messages); n > 0 && param.Messages[n-1].Role == "user" { // len4 0x72657375
			if s, ok := param.Messages[n-1].Content.(string); ok {
				param.Messages[n-1].Content = strings.Replace(s, "{{#context#}}", "", -1)
			}
		}
	}()
	if len(param.Tools) == 0 { // 0xe8f828 TEST Tools.len
		return param, nil, 0 // 0xe8f84d 段透传（result 拷贝+defer+RET）
	}
	retrievalCnt, retrievalIndex := 0, 0
	for i, val := range param.Tools { // 0xe8f8ec 循环（48B 元素步进 0xe8f8de）
		if val.Type == "retrieval" { // len9 0x6176656972746572+'l'（0xe8f91b-0xe8f93d）
			retrievalCnt++     // INC RSI（0xe8f944）
			retrievalIndex = i // MOV RDI,RDX（0xe8f947）
		}
	}
	if retrievalCnt == 0 { // 0xe8f980 TEST RSI
		return param, nil, 0
	}
	if retrievalCnt > 1 { // 0xe8f989 JG
		return param, errors.New(code.Text(10118)), 10118 // errorString 0xfc1a20+itab 0x1af6540（0xe90265 段）
	}
	retrievalCfg := param.Tools[retrievalIndex].Retrieval // +0x20（0xe8f9b9）；越界 panicIndex（0xe91f38）
	sm := retrievalCfg.SearchMode
	if sm != "always" && sm != "" { // len6 0x61776c61+0x7379 / len0（0xe8f9c5-0xe8f9e3）
		if sm == "none" { // len4 0x656e6f6e（0xe900cc 段）
			return param, nil, 0
		}
		return param, errors.New(code.Text(10117)), 10117 // 0x2785@0xe9016c
	}
	if len(retrievalCfg.KnowledgeId) == 0 { // +0x60（0xe8f9e9）
		return param, errors.New(code.Text(10105)), 10105 // 0x2779@0xe8ffda
	}
	if retrievalCfg.Setting.TopK == 0 { // +0x30（0xe8f9f4）
		retrievalCfg.Setting.TopK = 3 // ★ 唯一默认写点（0xe8f9fb MOV [R8+0x30],3）
	}
	if retrievalCfg.Setting.TopK > 20 || retrievalCfg.Setting.TopK < 0 { // CMP 0x14 JA 无符号折叠（0xe8fa03）
		return param, errors.New(code.Text(10119)), 10119 // 0x2787@0xe8feda
	}
	if retrievalCfg.Setting.Score < 0 || retrievalCfg.Setting.Score > 1 { // UCOMISD 0.0/1.0@0x1af0e78（0xe8fa0e-0xe8fa32）
		return param, errors.New(code.Text(10104)), 10104 // 0x2778@0xe8fdda
	}
	if retrievalCfg.Setting.FaqScore < 0 || retrievalCfg.Setting.FaqScore > 1 { // +0x40（0xe8fa38-0xe8fa4c）
		return param, errors.New(code.Text(10153)), 10153 // 0x27a9@0xe8fcdc
	}
	if am := retrievalCfg.Setting.AnswerMode; am != "" && am != "normal" && am != "intervene" { // 0xe8fa52-0xe8faa0
		return param, errors.New(code.Text(10154)), 10154 // 0x27aa@0xe8fab4
	}
	query := retrievalCfg.SearchQuery // +0x20/+0x28（0xe8fbcc TEST/0xe8fcc5 LEA）
	if query == "" {                  // JZ 0xe8fbd9 兜底路
		if n := len(param.Messages); n > 0 && param.Messages[n-1].Role == "user" { // 0xe8fbd9-0xe8fc18
			query = flatContent(param.Messages[n-1].Content) // 尾 user 消息扁平化（string/[]any/map 三型，0xe91cc5 尾块）
		}
	}
	if query == "" { // 0xe903e0 TEST R9 → 0xe90963 透传
		return param, nil, 0
	}
	rstLen := 500                                                                            // 0x1f4 兜底（0xe90557/0xe9067f）
	if strings.HasPrefix(param.Model, "360GPT") || strings.Contains(param.Model, "360gpt") { // memequal 0x407780+Index 0x515200（0xe903f9-0xe9044c）
		redirected, _, _ := m.getModelRedirect(c, param.Model)   // 0xe5e960@0xe90482（B9 契约）；err 不上抛
		mc, _, _ := m.admManageApi.GetModelConfig(c, redirected) // fun[1]@+0x20（0xe904e0）；err 不检——零值结构走兜底
		if mc.SuperParams.To.PromptTokens > 0 {                  // +0xe0（0xe90536 TEST/JLE）
			rstLen = mc.SuperParams.To.PromptTokens / 2 // 有符号除 2 折叠（0xe90548-0xe9054f）
		}
	} else {
		cfgContent, err2 := config.GetCnf() // 0xd17160@0xe905d6
		var openaiModelConfig map[string]int
		if err2 == nil {
			openaiModelConfig = cfgContent.OpenaiModelConfig["prompt_tokens"] // +0x98=152；键 13B@0x10faed6（0xe9063e）
		}
		if openaiModelConfig[param.Model] > 0 { // mapaccess1_faststr 0xf8c440（0xe9065a-0xe90679）；nil map 读零值
			rstLen = openaiModelConfig[param.Model] / 2 // 0xe906ad-0xe906b7
		}
	}
	searchRst := m.getRetrievalResult(c, query, retrievalCfg, rstLen) // 0xe92200@0xe906ed（同步单点）
	if searchRst == "" {                                              // 0xe906f2 TEST RBX
		return param, nil, 0 // 0xe908e3 透传（无注入无 Set——键缺席=空语义由读取方缺省 true 承接）
	}
	if !util.ContextIsNil(c) { // 0xd174c0@0xe90720
		c.Set("is_retrieval_empty", false) // fun[43]@+0x170；bool 型 0xf3a500，值静态 false（0x2212ac0，0xe90753）
	}
	if intid.RetrievalWhiteAnswer(c) != "" { // 0xd1aca0@0xe9076d
		return param, nil, 0 // 0xe90865 白名单答短路（应答由下游经同键消费）
	}
	isHasContext := false
	if len(param.Messages) > 0 && param.Messages[0].Role == "system" { // 0xe9077b-0xe907b4
		if strings.Index(flatContent(param.Messages[0].Content), "{{#context#}}") >= 0 { // 13B 常量（0xe90845 段）
			// asm 二次扁平化直证（s_03 判定/s_02 替换源各一次，0xe90836/0xe91809 尾块）
			param.Messages[0].Content = strings.Replace(flatContent(param.Messages[0].Content), "{{#context#}}", searchRst, -1) // 0x514980@0xe91832 段
			isHasContext = true
		}
	}
	if n := len(param.Messages); n > 0 && param.Messages[n-1].Role == "user" { // 0xe90aaa 段（isHasContext 不设防——双路独立）
		if strings.Index(flatContent(param.Messages[n-1].Content), "{{#context#}}") >= 0 {
			param.Messages[n-1].Content = strings.Replace(flatContent(param.Messages[n-1].Content), "{{#context#}}", searchRst, -1)
			isHasContext = true
		}
	}
	retrievalPromptTpl := defaultRetrievalPromptTpl                                  // 0x3a3/0x1140fa6 默认（0xe90b2b-0xe90b32）
	if cfg3, err3 := config.GetCnf(); err3 == nil && cfg3.RetrievalPromptTpl != "" { // +0x150=336（0xe90b34-0xe90b58 CMOVNZ）
		retrievalPromptTpl = cfg3.RetrievalPromptTpl
	}
	if isHasContext { // byte [RSP+0x206] TEST（0xe90b5c-0xe90b68）→ 0xe90df5 返回
		return param, nil, 0
	}
	if len(param.Messages) == 0 || param.Messages[0].Role != "system" { // 0xe90b7e-0xe90bb9
		tmp := fmt.Sprintf(retrievalPromptTpl, searchRst) // 0x5001c0（0xe90c80）
		// makeslice(1)+growslice+typedslicecopy 前插形态（0xe90cf5-0xe90df5）＝append 单元素+展开
		param.Messages = append([]openai_model_entity.Message{{Role: "system", Content: tmp}}, param.Messages...) // Role 6B@0x10f2512
		return param, nil, 0
	}
	// system 无标记路：原内容扁平串 + "\n" + 模板格式化（concatstring3 0x4595f0，0xe90df5 段）
	param.Messages[0].Content = flatContent(param.Messages[0].Content) + "\n" + fmt.Sprintf(retrievalPromptTpl, searchRst)
	return param, nil, 0
}

// flatContent — updateParamByRetrieval 内联扁平化的共享落码（S5/S10/S11 六副本同构：
// string 直取；[]any 逐元素 string 拼/map[string]any 值 string 拼；其余跳过——
// 与 flattenString（FUNC-0xe449e0 递归形态）不同：本族 elem 层无 []any 递归分支，
// 二级形态按 FUNC-0xe8f760 asm 0xe8fc8f-0xe8fcbe/0xe91cc5 尾块直证）。
func flatContent(v any) string {
	switch t := v.(type) {
	case string: // hash 0x778cdb8
		return t
	case []any: // hash 0xd99de76
		var b strings.Builder
		for _, e := range t {
			switch te := e.(type) {
			case string:
				b.WriteString(te)
			case map[string]any: // hash 0x38a195a4：mapiterinit+值 string 拼（0xe91d62 段）
				for _, mv := range te {
					if s, ok := mv.(string); ok {
						b.WriteString(s)
					}
				}
			}
		}
		return b.String()
	}
	return ""
}

// getRetrievalResult — FUNC-0xe92200 体（middle_process_retrieval.go:223；403 指令）。
// m.datasets.Search（fun[2]@+0x28，scene=retrievalCfg.RagEndpoint 0xe92359/0xe9237f 直证）→
// "问题："+Content+"\n答案："+Answer 逐条拼接+rune 预算→白答案 Set→datasets 落盘→尾剥除。
func (m *middleware) getRetrievalResult(c gin_core.Context, query string, retrievalCfg *openai_model_entity.RetrievalStruct, rstLen int) string {
	params := datasets_entity.SearchParam{
		Query:      query,                    // +0x00（0xe92273）
		DatasetIds: retrievalCfg.KnowledgeId, // +0x58→+0x10（0xe92283）
		DocIds:     retrievalCfg.DocId,       // +0x70→+0x28（0xe922a7）
		RetrievalModel: datasets_entity.SearchParamRetrievalModel{
			SearchMethod:    "hybrid_search", // 13B@0x10faf65（0xe922ce）
			RerankingEnable: true,            // 0xe922e9 byte=1
			RerankingModel: datasets_entity.RetrievalModelReranking{
				RerankingProviderName: "qiyuan",             // 6B@0x10f2536（0xe922f1）
				RerankingModelName:    "bge-reranker-v2-m3", // 18B@0x1100aa1（0xe9230c）
			},
			TopK:                 retrievalCfg.Setting.TopK,  // +0x30→+0x78（0xe92327）
			ScoreThresholdEnable: true,                       // 0xe92333 byte=1
			ScoreThreshold:       retrievalCfg.Setting.Score, // +0x38 XMM0→+0x88（0xe9233b）
		},
	}
	resp, err, _ := m.datasets.Search(c, params, retrievalCfg.RagEndpoint) // fun[2]@+0x28（0xe92355/0xe92385）；scene=+0x10
	if err != nil {                                                        // TEST RDI（0xe92387）
		return ""
	}
	res := ""
	budget := rstLen
	var outers []datasets_entity.SearchResponseRecordsOuter
	var retrievalAnswer string
	for i, rec := range resp.Records { // 0xe92475 循环（104B 元素）
		s := rec.Segment.Content
		if rec.Segment.Answer != "" { // TEST [seg+0x18]（0xe924f0）；空答案跳过拼接
			s = "问题：" + rec.Segment.Content + "\n答案：" + rec.Segment.Answer // concatstring4 0x4595e0（0xe92560）
		}
		r := []rune(s) // stringtoslicerune（0xe924eb/0xe92573 双路径）
		n := len(r)
		if budget < n { // 0xe92626 CMP
			if i > 0 { // 0xe92633 TEST/0xe92636 JG → 0xe928a5 断环
				break
			}
			n = budget // 首条截断（panicSliceAcap 守卫 0xe9263c 段）
		}
		budget -= n
		res += string(r[:n]) + "\n###\n" // slicerunetostring+concatstring3（0xe92657-0xe9269e）
		outers = append(outers, datasets_entity.SearchResponseRecordsOuter{
			DatasetId:  rec.Segment.DatasetId, // 段拷区 +0x28（0xe9269e 段 duffcopy 0x4746fa）
			DocumentId: rec.Segment.DocumentId,
			Content:    rec.Segment.Content,
			Answer:     rec.Segment.Answer,
			Score:      rec.Score, // 段拷区 +0x58（96B 拷贝含 Score/ActionType 溢出直证）
			Name:       rec.Segment.Document.Name,
		})
		if retrievalCfg.Setting.AnswerMode == "intervene" && retrievalAnswer == "" && rec.Segment.Answer != "" {
			// 0xe92578-0xe925a2：len9 0x6e65767265746e69+'e' + 白答案空 + 本条有答案（0xe925af 装载）
			retrievalAnswer = rec.Segment.Answer
		}
	}
	if retrievalAnswer != "" && !util.ContextIsNil(c) {
		c.Set("retrieval_white_answer", retrievalAnswer) // 键 22B@0x1105d72（0xe9292d LEA+0xe92946 len 直证）
	}
	b, _ := json.Marshal(datasets_entity.SearchResponseOuter{Records: outers}) // 0x521c60（0xe9299a）；Marshal 无条件
	if !util.ContextIsNil(c) {
		c.Set("datasets", string(b)) // 键 8B@0x10f56af（0xe929f9 LEA+0xe92a00 len 直证）
	}
	if strings.HasSuffix(res, "###\n") { // 4B@0x10ea57b（0xe92a3b LEA/memequal 段）
		res = res[:len(res)-4] // panicSliceAlen 守卫（0xe92a54）
	}
	return res
}
