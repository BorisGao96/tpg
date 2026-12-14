// Reconstruction of app/internal/router/middleware — WebSearch 参数改写链
// （P07-B44 W12 波3：FUNC-0xe93500 本体 + func1/func2/func3/func4 + func2.1/func3.1/func4.1
// 共享 recover 模板 + getWebSearchResult，asm-first）。
//
// 波2b 的受控前置 shim（middle_process_web_search_forward.go）随本轮删除——波2 外审
// FAIL 项：shim panic 使 WSR 检索空分支等待 chSearch 永久阻塞，本轮以真实现落位闭环。
//
// 并发语义保真声明（ISSUE-P07-010 同族，不添加任何同步机制）：func2 立即发送
// chIntentSearch 时主流程 select case1 放行，*rstLen（func4 写）/ *searchKeywords（func3 写）
// 与主流程 S6 读侧无同步边——asm 原样保真；func1 goroutine 的 Marshal 读 *reply 与
// WSR 主程合并写同族。测试面时序整形仅经测试桩（admManageApi/searchApi stub 与替身面
// Context.Set 观测钩子）建立 happens-before，生产字节零同步改动。
//
// GetSearchKeywordsResult（FUNC-0xe9ba60，middle_process_web_search.go:756，1092 指令）
// 波4 以真实现落位（见函数体注记）；func3 QuerySplit 非 false 路直呼。
//
// 波3 残量（前轮）：ProcessWebSearch 编排链（0xe92b00/0xe92b80/0xe92e00，do 层两处
// 报告面勘误随轮披露）+ RAG/LLM 意图·技能分类族（0xe98f80/0xe99300/0xe99460/0xe99ca0/
// 0xe994c0）。
//
// 巨核轮（本轮）：GetSkillCategoryResult（0xe97cc0，955 指令）真实现落位替换波3受控
// 零值前向声明；GetIntentResult（0xe968e0，1009 指令）/GetIntentResultNew（0xe9a2c0，
// 1060 指令 + func1 0xe9b840 样本回流 goroutine + func1.1 0xea1080 recover）同轮交付；
// 三巨核历史构建 asm 三副本同构，落共享 intentHistory。报告面勘误一处随轮披露：New 版
// map-err 日志键实为无尾空格（箱 0x1af1ba0 ELF 直读 "unmarshal llm model response map
// err res:"；报告"带尾空格"系与 GSKR 键盒 0x1af1c20 混同）。
//
// §12 注记：本文件不含凭据/内网地址；两段注入模板为 ELF 原文逐字节转录
// （0x1140c28/894B、0x113bc5e/192B，无凭据面）。
package middleware

import (
	"bytes"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"strconv"
	"strings"
	"sync"
	"time"

	"app/internal/pkg/config"
	"app/internal/pkg/log"
	"app/internal/pkg/util"
	"app/internal/web/code"
	"app/internal/web/repository/api_repo/datasets_repo/datasets_entity"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/service/chat_service"

	"go.uber.org/zap"
	"runtime/debug"
	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// webSearchPromptTpl — S8 头部插入模板（894B@0x1140c28，len 0x37e 直证；Sprintf 实参序
// (searchRst, tmp)——"给定搜索结果：%s" 与 "当前时间是%s" 两占位）。
const webSearchPromptTpl = `你的任务是基于给定搜索结果、聊天历史来回答用户的最新问题。
搜索结果说明:
1. 每条搜索结果包含两部分，编号，内容。
2. 搜索结果存在跟用户的最新问题无关或主体近似实际不相关的情况或时间不满足的情况，无关搜索结果不进行引用。
3. 搜索结果与问题不直接相关时，可以参考部分。
4.请直接回答问题，简洁明了，不用强调根据了搜索内容作答，回答不需要加：\"根据【检索/文档结果】...\"等这样的前缀说明。


给定搜索结果：
---------

%s
---------

1,充分理解搜索结果，严格参考给定的搜索结果回答
2,给定搜索结果内容的时间与用户问题的时间要求不一致时，不能引用和参考
3,输出按照 markdown 格式，注意段落层次感
当前时间是%s，请据此回答用户的如下问题：`

// webSearchReferenceTpl — S8 system 追加模板（192B@0x113bc5e，len 0xc0 直证；首两字节
// 为换行——ELF 原文如此）。
const webSearchReferenceTpl = `

酌情参考以下知识回答问题，如果以下知识无法回答，基于你自身的逻辑给出合理回复！！！
给定知识如下：

---------

%s

---------

当前时间是%s`

// recoverLog — func2.1/func3.1/func4.1 共享 panic-recover 模板（七实例归一化，53 指令：
// gorecover→zap.S→debug.Stack→S.log(2)；前缀串 19B@"panic recover. err:"）。 goroutine
// panic 不外泄（原图形态），改记 Error 级日志。落共享闭包仅为本文件三 goroutine 复用同一
// 源码形态，不改变逐 defer 独立注册的语义。
func recoverLog() {
	if r := recover(); r != nil {
		zap.S().Error("panic recover. err:", r, string(debug.Stack()))
	}
}

// updateParamByWebSearch — FUNC-0xe93500 体（middle_process_web_search.go:99；1899 指令）。
// 分段（analysis.md S0-S9 锚点法）：Tools[web_search] 唯一性→query 提取→SearchMode 三态门
// （original_search_prioritize 白名单 + "auto" 改写 / none 早退）→4 chan 扇出 func2/func3/func4
// →selectgo→action 门→getWebSearchResult→cost 打点→{{#context#}} 占位替换/拼接注入
// （system/user 双路）→未注入时模板注入（头部插入 / system 追加）。open-coded defer func1
// 全出口剥离残留占位。
func (m *middleware) updateParamByWebSearch(c gin_core.Context, param chat_service.CompletionsParam) (chat_service.CompletionsParam, error, int) {
	defer func() { // FUNC-0xe96200 func1（源行 100；121 指令；仅 string 分支，无扁平化）
		if len(param.Messages) > 0 && param.Messages[0].Role == "system" { // len6 0x74737973+0x6d65
			if s, ok := param.Messages[0].Content.(string); ok { // hash 0x778cdb8 型判
				param.Messages[0].Content = strings.Replace(s, "{{#context#}}", "", -1)
			}
		}
		if n := len(param.Messages); n > 0 && param.Messages[n-1].Role == "user" { // len4 0x72657375
			if s, ok := param.Messages[n-1].Content.(string); ok {
				param.Messages[n-1].Content = strings.Replace(s, "{{#context#}}", "", -1)
			}
		}
	}()
	if len(param.Tools) == 0 { // S1 0xe93628 TEST Tools.len
		return param, nil, 0
	}
	webSearchCnt, webSearchIndex := 0, 0
	for i, val := range param.Tools { // 0x30 步长 ToolStruct 循环（0xe937?）
		if val.Type == "web_search" { // len10 0x726165735f626577+0x6863（0xe938? 立即数）
			webSearchCnt++
			webSearchIndex = i
		}
	}
	if webSearchCnt == 0 { // 0xe93855 段
		return param, nil, 0
	}
	if webSearchCnt > 1 { // 0xe9385c JG
		return param, errors.New(code.Text(10116)), 10116 // 0x2784 mapaccess1_fast64 codeText
	}
	webSearchCfg := param.Tools[webSearchIndex].WebSearch // +0x18；越界 panicIndex（0xe93862 段）
	query := webSearchCfg.SearchQuery                     // S2 +0x10（0xe93856 段）
	if query == "" {                                      // len==0 → 尾 user 消息扁平化
		if n := len(param.Messages); n > 0 && param.Messages[n-1].Role == "user" {
			query = flatContent(param.Messages[n-1].Content) // string/[]any/map 三型（0xe93856-0xe93a1f）
		}
	}
	if query == "" { // 0xe93a1f 段 → 透传
		return param, nil, 0
	}
	if webSearchCfg.SearchMode == "original_search_prioritize" { // S3 len26@0x110b27f（0xe93a0b）
		if param.Model != "deepseek-chat" && param.Model != "gpt-4o" && param.Model != "SenseChat-5" &&
			!strings.HasPrefix(param.Model, "360GPT") && !strings.Contains(param.Model, "360gpt") {
			// 白名单四族（0xe93a47/0xe93a75/0xe93a95/0xe93ad8/0xe93b0f 直证常量）；不满足→透传
			return param, nil, 0
		}
		webSearchCfg.SearchMode = "auto" // 4B@0x10ea563 写回（func2 读侧跨程——原图语义保真）
	}
	if webSearchCfg.SearchMode == "none" { // len4 0x656e6f6e（0xe93b6b）
		return param, nil, 0
	}
	chConfig := make(chan bool, 1)       // S4 0xe93c80 起 4×makechan(chan bool 0xf3cf00/elem bool,1)
	chIntent := make(chan bool, 1)       // make 序（0xe93f9f 前）：chConfig→chIntent→chIntentSearch→chSplit
	chIntentSearch := make(chan bool, 1) //
	chSplit := make(chan bool, 1)        //
	action := new(string)                // new(string)（0xe93dc4 前）
	searchKeywords := new([]string)      // new([]string)
	rstLen := new(int)                   // new(int)=500 预置（仅 func4 成功路覆盖）
	*rstLen = 500
	go func() { // FUNC-0xe960c0 func2（源行 158；69 指令；action 解析 goroutine）
		defer recoverLog()                                                        // func2.1 0xea12c0
		if webSearchCfg.SearchMode == "always" || webSearchCfg.SearchMode == "" { // 0x61776c61+0x7379 / len0
			*action = "search"
		} else if webSearchCfg.SearchMode == "none" { // 0x656e6f6e
			*action = "llm"
		}
		// auto/prioritize（S3 已改写 auto）等其余值域：action 保持零值 ""→走 chIntentSearch
		// 放行、S6 门早退（报告置信 B 冷路，asm else 分支直证）。
		if *action == "llm" {
			chIntent <- true // chansend1（0xe961a0）；elem 静态 true 0x1aed8b8（P3-4 同口径）
		} else {
			chIntentSearch <- true // 0xe961b1
		}
	}()
	go func() { // FUNC-0xe95e60 func3（源行 176；105 指令；检索词 goroutine）
		defer recoverLog() // func3.1 0xea13e0
		t0 := time.Now()
		if webSearchCfg.QuerySplit == nil || *webSearchCfg.QuerySplit != false { // bool 指针解引用（0xe95e60 段）
			paramCopy := param                                               // CompletionsParam 336B 全字段值拷（duffcopy 直证）
			*searchKeywords = m.GetSearchKeywordsResult(c, query, paramCopy) // 0xe9ba60（波4 真实现）
		}
		if !util.ContextIsNil(c) {
			c.Set("process_web_search_split_word_cost", time.Since(t0).Milliseconds()) // 键 34B@0x1116cb2
		}
		chSplit <- true // chansend1（0xe96077）
	}()
	go func() { // FUNC-0xe95ac0 func4（源行 191；169 指令；rstLen goroutine）
		defer recoverLog() // func4.1 0xea1500
		if strings.HasPrefix(param.Model, "360GPT") || strings.Contains(param.Model, "360gpt") {
			redirected, _, _ := m.getModelRedirect(c, param.Model)   // 0xe5e960 跨批（B11 契约）；err 不上抛
			mc, _, _ := m.admManageApi.GetModelConfig(c, redirected) // itab+0x20 槽1；err 不检——零值走兜底
			if mc.SuperParams.To.PromptTokens > 0 {                  // +0xe0（0xe95c80 TEST/JLE，与 retrieval 同偏移）
				*rstLen = mc.SuperParams.To.PromptTokens / 2 // 有符号除 2 折叠（0xe95c93 SAR）
			}
		} else {
			cfgContent, err := config.GetCnf() // 0xd17160
			var promptTokens map[string]int
			if err == nil {
				promptTokens = cfgContent.OpenaiModelConfig["prompt_tokens"] // 键 13B@0x10faed6（0xe95d88 段）
			}
			if promptTokens[param.Model] > 0 { // mapaccess1_faststr 0xf8c440（0xe95dc2 段）；nil map 读零值
				*rstLen = promptTokens[param.Model] / 2 // 0xe95dfd 段
			}
		}
		chConfig <- true // chansend1（0xe95e24）
	}()
	select { // S5 selectgo 0x450080 2 cases block（0xe93fa6-0xe93fff）
	case <-chIntent: // func2 "llm" → 等 func4(chConfig)+func3(chSplit) 全齐
		<-chConfig
		<-chSplit
	case <-chIntentSearch: // func2 其余 → 立即放行（*rstLen/*searchKeywords 读侧原图竞争）
	}
	if *action != "search" { // S6 len6 0x72616573+0x6863（0xe94003）；""/"llm" 早退
		return param, nil, 0
	}
	t0 := time.Now()                                                      // 0xe94090 段
	searchRst := m.getWebSearchResult(c, query, *searchKeywords, *rstLen) // 0xe96440@0xe94096（读侧原图竞争见头注）
	if !util.ContextIsNil(c) {                                            // 0xd174c0（0xe94142）
		c.Set("process_web_search_search_cost", time.Since(t0).Milliseconds()) // 键 30B@0x1110e75（0xe9411e）；空结果前打点
	}
	if searchRst == "" { // 0xe9414a TEST → 透传（defer 剥占位）
		return param, nil, 0
	}
	weekdays := [7]string{"星期日", "星期一", "星期二", "星期三", "星期四", "星期五", "星期六"} // 静态表 0x1b06d10（duffcopy 0xe9416a）
	dayOfWeek := int(time.Now().Weekday())                                 // 日历算术内联形态（0xe94173-0xe941d5）；≤7 守卫
	currentTime := time.Now().Format("2006年1月2日 15:04")                    // 布局 21B@0x1104aaa（0xe941e0-0xe941f1）
	tmp := currentTime + "，" + weekdays[dayOfWeek]                         // concatstring3（"，" 3B@0x10e9961）
	isHasContext := false
	if len(param.Messages) > 0 && param.Messages[0].Role == "system" { // S7（0xe94247-0xe944?）
		if strings.Index(flatContent(param.Messages[0].Content), "{{#context#}}") >= 0 { // 13B 常量
			// asm 二次扁平化直证（判定/替换源各一次，同 retrieval 族）
			param.Messages[0].Content = strings.Replace(flatContent(param.Messages[0].Content), "{{#context#}}", searchRst, -1) // 0xe952c9 段
			isHasContext = true
		}
	}
	if n := len(param.Messages); n > 0 && param.Messages[n-1].Role == "user" { // 尾 user 路（0xe94581 段）
		if strings.Index(flatContent(param.Messages[n-1].Content), "{{#context#}}") >= 0 {
			param.Messages[n-1].Content = strings.Replace(flatContent(param.Messages[n-1].Content), "{{#context#}}", searchRst, -1) // -0x60/-0x58 写回
			isHasContext = true
		}
	}
	if isHasContext { // 0xe94843 LAB 出口
		return param, nil, 0
	}
	if len(param.Messages) == 0 || param.Messages[0].Role != "system" { // S8 头部插入路（0xe9484?-0xe94d?）
		inject := fmt.Sprintf(webSearchPromptTpl, searchRst, tmp) // 894B 模板，实参序 (searchRst, tmp)
		// makeslice(1)+growslice+typedslicecopy 前插形态（0xe94d54 段）＝append 单元素+展开
		param.Messages = append([]openai_model_entity.Message{{Role: "system", Content: inject}}, param.Messages...) // Role 6B@0x10f2512
		return param, nil, 0
	}
	// system 无标记路：原内容扁平串 + "\n" + 192B 模板格式化（concatstring3，0xe946ef 段）
	param.Messages[0].Content = flatContent(param.Messages[0].Content) + "\n" + fmt.Sprintf(webSearchReferenceTpl, searchRst, tmp)
	return param, nil, 0
}

// getWebSearchResult — FUNC-0xe96440 体（middle_process_web_search.go:275；236 指令）。
// m.searchApi.GetResult（接口槽0，itab+0x18；err 非空→空串）→Content/Url 双路追加
// （resultUrl 构建后未消费——asm 原样保真）→rune 预算拼接："["+Itoa(i+1)+"]"（1 基，
// concatstring4 直证）+ Sprintf("\"%s\"\n", 首 5B 格式@0x10eeef9)；预算按 rstLen 计，
// 首条截断、i>0 断环（0xe96817 JG / panicSliceAcap 守卫）。
func (m *middleware) getWebSearchResult(c gin_core.Context, query string, searchKeywords []string, rstLen int) string {
	result, err, _ := m.searchApi.GetResult(c, query, searchKeywords) // fun[0]@+0x18；rstLen 不入 API 实参
	if err != nil {                                                   // 0xe964? iface itab 判
		return ""
	}
	joinRst, resultUrl := []string{}, []string{}
	for _, r := range result { // 0xe964c8 循环（32B elem growslice×2）
		joinRst = append(joinRst, r.Content) // +0x18 Content（trimHtml 已在 repo 层落）
		resultUrl = append(resultUrl, r.Url) // +0x00 Url
	}
	res := ""
	budget := rstLen
	for i := range joinRst { // 0xe967b6 循环头
		r := []rune(joinRst[i]) // stringtoslicerune（0xe967f0）
		n := len(r)
		if budget < n { // 0xe96807 CMP
			if i > 0 { // 0xe96817 TEST/JG → 断环返回已拼 res
				break
			}
			n = budget // 首条截断（panicSliceAcap 守卫 0xe96820 段）
		}
		budget -= n
		res += "[" + strconv.Itoa(i+1) + "]" + fmt.Sprintf("\"%s\"\n", string(r[:n])) // 0xe966ce-0xe96782 段
	}
	return res
}

// SearchQueryStu — LLM 拆词响应解析目标（goresym 0xfe7260；NeedSearch bool@+0x00 /
// SearchQuery []string@+0x08——asm 0xe9c5b9 len 读 @+0x10 直证）。
type SearchQueryStu struct {
	NeedSearch  bool     `json:"need_search"`
	SearchQuery []string `json:"search_query"`
}

// searchKeywordPromptParam — PromptJsonStruct.12（goresym 0xfe6f40；PromptId string@+0x00 +
// PromptTemplateParams@+0x10）。middleware 包本地同名异型（与 middle_process_prompt.go
// 0xfe6ea0 RawMessage 壳不同：本型内嵌 4 string 版 PromptTemplateParam，字段写序
// 0xe9bff6-0xe9c076 直证 time/question/location/history——goresym 0x103e4e0 布局）。
type searchKeywordPromptParam struct {
	PromptId             string                           `json:"prompt_id"`
	PromptTemplateParams searchKeywordPromptTemplateParam `json:"prompt_template_params"`
}

// searchKeywordPromptTemplateParam — PromptTemplateParam 同名异型（goresym 0x103e4e0）。
type searchKeywordPromptTemplateParam struct {
	Time     string `json:"time"`
	Question string `json:"question"`
	Location string `json:"location"`
	History  string `json:"history"`
}

// searchKeywordRequestModelParam — RequestModelParam.13（goresym 0xfe71c0；Model@+0x00 +
// Messages RawMessage@+0x10，0xe9c1d8-0xe9c203 五字写直证；同名异型与 0x103e5a0
// 四字段版分叉）。
type searchKeywordRequestModelParam struct {
	Model    string          `json:"model"`
	Messages json.RawMessage `json:"messages"`
}

// GetSearchKeywordsResult — FUNC-0xe9ba60 体（middle_process_web_search.go:756；1092 指令，
// 波4 真实现落位）。检索词改写链：X-Forwarded-For→ip→locationApi.GetResult（槽0@+0x18）+
// 星期/时间上下文→PromptJsonStruct.12→[system,user] 双消息→RequestModelParam.13
// {360gpt-turbo-query-rewrite}→llmModelApi.GetResult（槽0，useUserToken=false）→
// OpenaiNotStreamResponse 解析→Choices[0].Content 扁平化→SearchQueryStu Unmarshal→
// c.Set("web_search_search_keywords", Join "|")→返回 SearchQuery。5 处 log.Error 契约
// （0xe9c2e0/0xe9c4b5/0xe9c560/0xe9c659/0xe9c780）；llm 调用错误静默返回（0xe9c57a 原图
// 无日志）；SearchQuery 空打日志不返回（0xe9c659 落穿）。
func (m *middleware) GetSearchKeywordsResult(c gin_core.Context, query string, param chat_service.CompletionsParam) []string {
	response := new(openai_model_entity.OpenaiNotStreamResponse)           // newobject 0x107e860 @0xe9baa5（编译器前置提升）
	rstMap := new(SearchQueryStu)                                          // newobject 0xfe7260 @0xe9c386（前置提升）
	weekdays := [7]string{"星期日", "星期一", "星期二", "星期三", "星期四", "星期五", "星期六"} // 静态表 0x1b06d10（duffcopy 0xe9bad2）
	forwardFor := c.Request().Header.Get("X-Forwarded-For")                // itab+0x140 Request 槽 0xe9bae3；15B 键 0x10fcde3
	ip := ""
	if ipArr := strings.Split(forwardFor, ","); len(ipArr) > 0 { // genSplit "," @0xe9bb20；len 守卫 0xe9bb25
		ip = ipArr[0]
	}
	location, _, _ := m.locationApi.GetResult(c, ip) // fun[0]@+0x18 0xe9bb68；err/int 返回丢弃（原图）
	historyElems := []string{}
	pending := ""                        // user 待拼段（寄存器跨迭代保活，assistant 拼接后清零——0xe9bdcf/0xe9ca78 直证）
	for _, val := range param.Messages { // 0xe9bbb0 循环（0x70 步长 Message）
		if val.Role == "system" { // len6 0x74737973+0x6d65 0xe9bc09-0xe9bc19 → 跳过
			continue
		}
		if val.Role == "user" { // len4 0x72657375 0xe9bc40-0xe9bc50
			pending = "User:\"" + flatContent(val.Content) + "\"" // 6B "User:\"" 0x10f254e / 1B "\"" 0x1aedc40
		} else if val.Role == "assistant" { // len9 0x6e61747369737361+0x74 0xe9bcff-0xe9bd16
			historyElems = append(historyElems, pending+"\nAssistant:\""+flatContent(val.Content)+"\"") // concatstring4 0xe9c9c8-0xe9c9ef
			pending = ""
		}
	}
	history := strings.Join(historyElems, "\n")                // 0x511f40 @0xe9be00
	for len(historyElems) > 1 && len([]rune(history)) > 7000 { // 0xe9be98 JG + countrunes 0x468f20 vs 0x1b58 SETG
		historyElems = historyElems[:len(historyElems)-1] // 尾剥 0xe9be1f-0xe9be44（panicSliceB 守卫 0xe9c9bc）
		history = strings.Join(historyElems, "\n")        // 0xe9be60 重拼
	}
	dayOfWeek := int(time.Now().Weekday())                                              // 日历算术内联 0xe9bf14-0xe9bf71；≤7 守卫 0xe9bfa0
	currentTime := time.Now().Format("2006-01-02 15:04:05") + " " + weekdays[dayOfWeek] // 两次 Now 0xe9bf0f/0xe9bf79；布局 19B@0x1101b39；" "@0x1af0e58
	promptContent := searchKeywordPromptParam{
		PromptId: "a581812506905804800", // 19B @0x1101fd3（prompt_id 业务字面量，非凭据面）
		PromptTemplateParams: searchKeywordPromptTemplateParam{
			Time:     currentTime, // 0xe9c011/0xe9c019 写序
			Question: query,       // 0xe9c021/0xe9c029
			Location: location,    // 0xe9c041/0xe9c049
			History:  history,     // 0xe9c05e/0xe9c066
		},
	}
	promptBytes, _ := json.Marshal(promptContent)  // Marshal 0x521c60@0xe9c0a0；err 未检（原图）
	promptBytes2, _ := json.Marshal(promptContent) // 二次 Marshal 直证 0xe9c158（同 eface 重调，原图形态；输出确定性恒等）
	messages := []openai_model_entity.Message{
		{Role: "system", Content: string(promptBytes)}, // Role 6B@0x10f2512；convTstring 0xe9c0ec
		{Role: "user", Content: string(promptBytes2)},  // Role 4B@0x10ea553；0xe9c160
	}
	messagesJson, _ := json.Marshal(messages) // convTslice eface Marshal 0xe9c1a9-0xe9c1b8；err 未检
	paramJson, err := json.Marshal(searchKeywordRequestModelParam{
		Model:    "360gpt-turbo-query-rewrite",  // 26B@0x110b2b3 0xe9c1d8
		Messages: json.RawMessage(messagesJson), // +0x10 三字写 0xe9c1f3-0xe9c203
	})
	if err != nil { // 0xe9c22e TEST RDI
		log.Error(c, "post generate search keyword completions marshal param err", err.Error()) // 键盒 0x1af1c00；log.Error 0xd1bea0@0xe9c2e0
		return nil
	}
	res, err, _ := m.llmModelApi.GetResult(c, paramJson, false) // fun[0]@+0x18 0xe9c333；R9=0 useUserToken=false 0xe9c31d
	if err != nil {                                             // 0xe9c336
		return nil // 0xe9c57a 静默返回（原图无日志直证）
	}
	if err := json.Unmarshal(res, response); err != nil { // Unmarshal 0x51b400@0xe9c360
		log.Error(c, "unmarshal llm model response err res : ", string(res)) // 键盒 0x1af1c10@0xe9c560
		return nil
	}
	if len(response.Choices) == 0 { // 0xe9c376 Choices.len@+0x08
		log.Error(c, "unmarshal search keywords llm model response choice empty ", string(res)) // 键盒 0x1af1c40@0xe9c4b5
		return nil
	}
	if err := json.Unmarshal([]byte(flatContent(response.Choices[0].Message.Content)), rstMap); err != nil { // Content 类型三岔 0xe9c3c0-0xe9c8d1（同 flatContent 六副本同构第 7 例）
		log.Error(c, "unmarshal llm model response map err res : ", string(res)) // 键盒 0x1af1c20@0xe9c780
		return nil
	}
	if len(rstMap.SearchQuery) == 0 { // 0xe9c5c1 len@+0x10
		log.Error(c, "unmarshal llm model response search keywords empty ", string(res)) // 键盒 0x1af1c30@0xe9c659；不返回（落穿 0xe9c65e）
	}
	if !util.ContextIsNil(c) { // 0xd174c0@0xe9c66e；TEST AL 0xe9c673
		c.Set("web_search_search_keywords", strings.Join(rstMap.SearchQuery, "|")) // 键 26B@0x110b17b；sep "|" 0x1aede20；Set 槽 +0x170 0xe9c6d2
	}
	return rstMap.SearchQuery
}

// ---------------------------------------------------------------------------
// ProcessWebSearch 编排链 + RAG/LLM 意图·技能分类族（波3 残量，asm-first）
// FUNC-0xe92b00/0xe92b80/0xe92e00 + 0xe98f80/0xe99300/0xe99460/0xe99ca0/0xe994c0
// ---------------------------------------------------------------------------

// ProcessWebSearch — FUNC-0xe92b00（middle_process_web_search.go:53；26 指令，与
// ProcessRetrieval/ProcessPrompt wrapper 逐指令同构；无 CALL 入边——返回值经路由表
// 间接消费）。
func (m *middleware) ProcessWebSearch() gin_core.HandlerFunc {
	return func(c gin_core.Context) { // func1 = FUNC-0xe92b80（源行 54；122 指令）
		start := time.Now()                                                // 0xe92b?? Now×2+Sub+÷1e6 convT64
		httpCode, errCode, reason := m.doProcessWebSearch(c)               // rel32 自证 @0xe92be0
		c.Set("process_web_search_cost", time.Since(start).Milliseconds()) // 键 23B@0x1107317（ELF 直读）；200 前打点
		if httpCode == 200 {                                               // CMP 0xc8（0xe92c72）
			return
		}
		writeJSONContentType(c)                    // fun[42]@+0x168 + fun[2] Header mapassign + CanonicalMIMEHeaderKey + []string newobject（0xe92c?? 段，同族形态）
		errRes := notStreamErrRes(errCode, reason) // convT 0xfc75a0 32B 双 string（0xe92d4a FormatInt 直证）
		c.AbortWithStatusJSON(httpCode, errRes)    // fun[2]@+0x28（同 retrieval/prompt 槽位族）
	}
}

// doProcessWebSearch — FUNC-0xe92e00 体（middle_process_web_search.go:71；324 指令）。
// 骨架勘误两处（asm 直证，与 P06 报告面出入，随轮登记）：
// ①重置仅两次——ReadAll 后 reset①（0xe92ec4-0xe92fc9，原文）与成功路 Marshal 后 reset③
//
//	（0xe933ad-0xe934b5，改写后 body）；bind 与 updateParamByWebSearch 之间无 reset②
//	（报告 role 行"重置原始 body"为误）；
//
// ②成功路 `*reply = replyNew` 整体拷回（Model 单写 0xe9332e + duffcopy reply+8→
//
//	0xe93341，同 doProcessPrompt/Retrieval 形态），报告"仅 Model"为误。
func (m *middleware) doProcessWebSearch(c gin_core.Context) (int, int, string) {
	var bodyBytes []byte
	if c.Request().Body != nil { // Body=nil → bodyBytes 零值直落 buffer（0xe92e42 分支）
		bodyBytes, _ = io.ReadAll(c.Request().Body) // convI2I+ReadAll（0xe92e7a-0xe92e8e）；err 丢弃
	}
	c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // ★ reset①（nopCloserWriterTo 二态 0x1afb398/0x1afb3c0）
	reply := new(chat_service.CompletionsParam)                 // 0x10c59e0（0xe92fea）
	if err := c.ShouldBindJSON(reply); err != nil {             // fun[50]@+0x1a8（0xe93022）
		log.Error(c, err.Error(), c.Mid()) // fun[27]@+0xf0（0xe9305d）；[2]any
		return 400, 1001, "请检查参数类型和必传参数"   // 36B@0x11199dc（0xe93136）
	}
	replyNew, errObj, errno := m.updateParamByWebSearch(c, *reply) // 0xe93500@0xe931cb（336B 栈值拷 0xe9314b-0xe931aa）
	if errObj != nil {                                             // TEST RAX（0xe93253）
		switch errno { // 五值 CMP 链 0xe93260-0xe93290：0x2784/85/87/2778/2779
		case 10116, 10117, 10119, 10104, 10105:
			return 400, 1001, code.Text(errno) // 400 路固定回 1001（0xe932ac-0xe932b1）
		default:
			return 500, errno, code.Text(errno) // 0x1f4（0xe932e1）
		}
	}
	*reply = replyNew                                   // Model 单写 + 其余 duffcopy（0xe9331e-0xe93350；勘误②）
	b, _ := json.Marshal(*reply)                        // convT 0x10c59e0 + Marshal（0xe93360-0xe9336f）
	c.Request().Body = io.NopCloser(bytes.NewBuffer(b)) // ★ reset③（下游读改写后 body）
	return 200, 0, ""                                   // 0xc8/0/0（0xe934b9-0xe934c0）
}

// intentHistoryElem — 巨核历史构建共享片段常量（三函数 ELF 同源直证）。
const (
	intentHumanPrefix     = "human:"    // 6B@0x10f2548
	intentAssistantPrefix = "\nsystem:" // 8B@0x10f56b7（GetSkillCategoryResult/GetIntentResult/GetIntentResultNew 三副本同址——assistant 段前缀）
	intentJoinSep         = "\n"        // 1B（strings.Join sep）
	intentRuneBudget      = 7000        // countrunes 门（0x1b58，0xe96cb0/0xe98090/0xe9a6e7）
)

// intentBuildHistory — 巨核共享历史构建（0xe968e0/0xe97cc0/0xe9a2c0 三副本 asm 同构；
// 三函数 call-site 无直接 CALL 互证独立内联——落共享闭包仅为同源单点维护，不改变语义）。
// 遍历消息：system 跳过；user→"human:"+content 进 pending；assistant→pending+
// "\nsystem:"+content 追加后 pending 清零（0x459520 concatstring3 + 尾收口 0xe97645/0xe9890f/
// 0xe9b525）；Join("\n") 后 while len(elems)>1 && countrunes(history)>7000 尾剥重拼
// （duffcopy 循环体，尾剥 panicSliceB 守卫）。返回 (history, 尾剥后 elems)——elems.len 为
// GetIntentResultNew.func1 单/多轮分库门（CMP len,0x1）。
func intentBuildHistory(param chat_service.CompletionsParam) (string, []string) {
	historyElems := []string{}
	pending := "" // user 待拼段（跨迭代保活，assistant 拼接后清零）
	for _, val := range param.Messages {
		if val.Role == "system" { // len6 0x74737973+0x6d65 → 跳过
			continue
		}
		if val.Role == "user" { // len4 0x72657375
			pending = intentHumanPrefix + flatContent(val.Content)
		} else if val.Role == "assistant" { // len9 0x6e61747369737361+0x74
			historyElems = append(historyElems, pending+intentAssistantPrefix+flatContent(val.Content)) // concatstring3
			pending = ""
		}
	}
	if pending != "" { // 尾收口：残留 user 段直追加（0xe97645 段 TEST len）
		historyElems = append(historyElems, pending)
	}
	history := strings.Join(historyElems, intentJoinSep)
	for len(historyElems) > 1 && len([]rune(history)) > intentRuneBudget { // 0xe96c8f JG + countrunes vs 0x1b58 SETG
		historyElems = historyElems[:len(historyElems)-1] // 尾剥（panicSliceB 守卫）
		history = strings.Join(historyElems, intentJoinSep)
	}
	return history, historyElems
}

// intentPromptParam — PromptJsonStruct 巨核族本地同名异型（goresym 0xfe6fe0/0xfe7080/
// 0xfe7120 三副本同构：PromptId string@+0x00 + PromptTemplateParams@+0x10 单 string 壳
// PromptTemplateParam{History}——goresym Types Reconstruction 直证）。
type intentPromptParam struct {
	PromptId             string               `json:"prompt_id"`
	PromptTemplateParams intentPromptTplParam `json:"prompt_template_params"`
}

// intentPromptTplParam — PromptTemplateParam 巨核族本地型（goresym Types VA 16520736 区
// Reconstruction：单 History 字段）。
type intentPromptTplParam struct {
	History string `json:"history"`
}

// intentRequestModelParam — RequestModelParam 巨核族本地同名异型（goresym 0x103e660/
// 0x103e720/0x103e5a0 同构四字段版：Model/Messages/ContentFilter/MaxTokens；asm 结构写
// Model@+0x00/Messages@+0x10/MaxTokens=0x200 直证，ContentFilter 零值）。
type intentRequestModelParam struct {
	Model         string          `json:"model"`
	Messages      json.RawMessage `json:"messages"`
	ContentFilter bool            `json:"content_filter"`
	MaxTokens     int             `json:"max_tokens"`
}

// intentRstMap 派生型：Intent/Category 中文 tag 响应结构按 asm newobject 类型直读落码
// （GetIntentResult 0xfd8660 {意图识别,类别} / GetIntentResultNew 0xfb61e0 {意图识别} /
// GetSkillCategoryResult 0xfb6160 {类别}）——匿名结构就地构造，不落共享命名型。

// GetIntentResult — FUNC-0xe968e0 体（middle_process_web_search.go:302；1009 指令，
// 意图分类核心·旧版，波次巨核轮真实现落位）。历史构建（intentBuildHistory，仅 user
// "human:"+content / assistant "\nsystem:"+content 段 + 7000 rune 尾剥）→ PromptJsonStruct
// {a556529166598537216@0x1101f74/19B, history}→Marshal→[user] 单消息→Marshal→
// RequestModelParam{360gpt-turbo-intent@0x1101f87/19B, messagesJson, MaxTokens:512(0x200)}→
// Marshal（err→log.Error "post intent completions marshal param err"@箱0x1af1b80→("llm","")）→
// 预置 Set("web_search_auto_intent"@0x1105c80/22B, "语言模型"@箱0x1af1b70)（ContextIsNil 守卫，
// LLM 调用前）→llmModelApi.GetResult（槽0@+0x18，useUserToken=false）→err 静默 ("llm","")→
// OpenaiNotStreamResponse Unmarshal err→log.Error "unmarshal llm model response err res:"→
// ("llm","")；Choices==0→log.Error "unmarshal llm model response choice empty "（尾空格）→
// ("llm","")；Content 扁平化→Unmarshal {意图识别,类别}（0xfd8660）err→log.Error "unmarshal llm
// model response map err res:"→("llm","")；成功序：Category!=""→Set("web_search_auto_intent_
// category"@0x111232d/31B, Category)（ContextIsNil 守卫@0xe97324）；Intent len≥8 且首 qword
// ==0x7da2b4e79c90e67b（"{搜索}" 8B 整体比较@0xe973a0）→Set(auto_intent,"搜索"@箱0x1af1bb0)
// +return ("search",Category)；否则 ("llm",Category)。
func (m *middleware) GetIntentResult(c gin_core.Context, param chat_service.CompletionsParam) (string, string) {
	response := new(openai_model_entity.OpenaiNotStreamResponse) // newobject 0x107e860（0xe96920 前置提升）
	history, _ := intentBuildHistory(param)
	promptContent := intentPromptParam{
		PromptId:             "a556529166598537216", // 19B@0x1101f74（0xe96d0e 直证）
		PromptTemplateParams: intentPromptTplParam{History: history},
	}
	promptBytes, _ := json.Marshal(promptContent) // Marshal 0x521c60（0xe96d57）；err 未检（原图）
	messages := []openai_model_entity.Message{
		{Role: "user", Content: string(promptBytes)}, // [1]Message newobject 0xf52160；Role 4B@0x10ea553（0xe96d85）
	}
	messagesJson, _ := json.Marshal(messages) // convTslice Marshal（0xe96dda-0xe96de5）；err 未检
	paramJson, err := json.Marshal(intentRequestModelParam{
		Model:     "360gpt-turbo-intent", // 19B@0x1101f87（0xe96e1d）
		Messages:  json.RawMessage(messagesJson),
		MaxTokens: 512, // 0x200（0xe96e50）
	})
	if err != nil { // 0xe96ecc TEST RDI
		log.Error(c, "post intent completions marshal param err", err.Error()) // 键盒 0x1af1b80（0xe96f0c）
		return "llm", ""
	}
	if !util.ContextIsNil(c) { // 0xd174c0（0xe96e6c）——LLM 调用前预置（Set 时序 asm 直证）
		c.Set("web_search_auto_intent", "语言模型") // 键 22B@0x1105c80；值箱 0x1af1b70（0xe96e8c-0xe96ea6）
	}
	res, err, _ := m.llmModelApi.GetResult(c, paramJson, false) // fun[0]@+0x18（0xe96fce）；R9=0
	if err != nil {                                             // 0xe96fd1 TEST RDI
		return "llm", "" // 0xe9721e 静默（原图无日志）
	}
	if err := json.Unmarshal(res, response); err != nil { // Unmarshal 0x51b400@0xe96ff6
		log.Error(c, "unmarshal llm model response err res:", string(res)) // 键盒 0x1af1b90（0xe97191）
		return "llm", ""
	}
	if len(response.Choices) == 0 { // 0xe97011 Choices.len@+0x08
		log.Error(c, "unmarshal llm model response choice empty ", string(res)) // 键盒 0x1af1bc0（0xe970e3）
		return "llm", ""
	}
	rstMap := new(struct { // 0xfd8660（0xe9701c newobject；双零写 0xe97028/0xe9702f）
		Intent   string `json:"意图识别"`
		Category string `json:"类别"`
	})
	if err := json.Unmarshal([]byte(flatContent(response.Choices[0].Message.Content)), rstMap); err != nil { // Content 三岔 0xe9705e-0xe97240（同族形态）+stringtoslicebyte 0x4599c0（0xe97240）
		log.Error(c, "unmarshal llm model response map err res:", string(res)) // 键盒 0x1af1ba0（0xe97287）
		return "llm", ""
	}
	if !util.ContextIsNil(c) { // 0xd174c0（0xe97324）
		if rstMap.Category != "" { // +0x18 len TEST（0xe9733f）
			c.Set("web_search_auto_intent_category", rstMap.Category) // 键 31B@0x111232d（0xe97360）
		}
	}
	if len(rstMap.Intent) >= 8 && // len 门（0xe97397 CMP RSI,0x8 JL）
		rstMap.Intent[:8] == "{搜索}" { // 首 qword 0x7da2b4e79c90e67b 整体比较（0xe9739d-0xe973b5）
		if !util.ContextIsNil(c) { // 0xd174c0（0xe973ca）
			c.Set("web_search_auto_intent", "搜索") // 值箱 0x1af1bb0（0xe973ea-0xe97404）
		}
		return "search", rstMap.Category // 6B@0x10f253c（0xe97416）
	}
	return "llm", rstMap.Category // 3B@0x10e9964（0xe97433）
}

// GetSkillCategoryResult — FUNC-0xe97cc0 体（middle_process_web_search.go:407；955 指令，
// 技能分类核心，巨核轮真实现落位替换波3受控零值前向声明）。历史构建同 intentBuildHistory→
// PromptJsonStruct{a610797392333111296@0x1101f9a/19B}→[user]→RequestModelParam
// {360gpt-turbo-intent-240823@0x110b299/26B, MaxTokens:512}（0x103e720 四字段版）→Marshal
// err→log.Error "post skill category completions marshal param err"@箱0x1af1bd0→""→
// llmModelApi.GetResult→err 静默 ""（0xe98360 TEST 直证）→Unmarshal err→log.Error
// "unmarshal llm model response err res:"（0x1af1b90）→""；Choices==0→log.Error
// "unmarshal llm model response choice empty "（0x1af1bc0）→""；Content 扁平化→Unmarshal
// {类别}（0xfb6160/0xf287a0）err→log.Error "unmarshal llm model response map err res:"
// （0x1af1ba0）→""；成功：Category!=""且!ContextIsNil→Set("web_search_auto_intent_category",
// Category)（0xe98678-0xe986d7）；return Category（0xe986e1 直读 +0x00/+0x08）。
func (m *middleware) GetSkillCategoryResult(c gin_core.Context, param chat_service.CompletionsParam) string {
	response := new(openai_model_entity.OpenaiNotStreamResponse) // newobject 0x107e860（0xe97d00）
	history, _ := intentBuildHistory(param)
	promptContent := intentPromptParam{
		PromptId:             "a610797392333111296", // 19B@0x1101f9a（0xe980ee）
		PromptTemplateParams: intentPromptTplParam{History: history},
	}
	promptBytes, _ := json.Marshal(promptContent) // Marshal（0xe98137）；err 未检
	messages := []openai_model_entity.Message{
		{Role: "user", Content: string(promptBytes)}, // [1]Message（0xe98149-0xe9816c）
	}
	messagesJson, _ := json.Marshal(messages) // convTslice Marshal（0xe981c5-0xe981d4）；err 未检
	paramJson, err := json.Marshal(intentRequestModelParam{
		Model:     "360gpt-turbo-intent-240823", // 26B@0x110b299（0xe981fd）
		Messages:  json.RawMessage(messagesJson),
		MaxTokens: 512, // 0x200（0xe98230）
	})
	if err != nil { // 0xe98260 TEST RDI
		log.Error(c, "post skill category completions marshal param err", err.Error()) // 键盒 0x1af1bd0（0xe982a0）
		return ""
	}
	res, err, _ := m.llmModelApi.GetResult(c, paramJson, false) // fun[0]@+0x18（0xe9835c）；R9=0
	if err != nil {                                             // 0xe98360 TEST RDI
		return "" // 0xe98587 静默（原图无日志直证）
	}
	if err := json.Unmarshal(res, response); err != nil { // Unmarshal 0x51b400@0xe98385
		log.Error(c, "unmarshal llm model response err res:", string(res)) // 键盒 0x1af1b90（0xe98505）
		return ""
	}
	if len(response.Choices) == 0 { // 0xe9839b Choices.len@+0x08
		log.Error(c, "unmarshal llm model response choice empty ", string(res)) // 键盒 0x1af1bc0（0xe98464）
		return ""
	}
	rstMap := new(struct { // 0xfb6160（0xe983a6 newobject；零写 0xe983b2）
		Category string `json:"类别"`
	})
	if err := json.Unmarshal([]byte(flatContent(response.Choices[0].Message.Content)), rstMap); err != nil { // Content 三岔 0xe983e0-0xe985a0（同族形态）
		log.Error(c, "unmarshal llm model response map err res:", string(res)) // 键盒 0x1af1ba0（0xe985e7）
		return ""
	}
	if !util.ContextIsNil(c) { // 0xd174c0（0xe98678）
		if rstMap.Category != "" { // +0x08 len TEST（0xe98696）
			c.Set("web_search_auto_intent_category", rstMap.Category) // 键 31B@0x111232d（0xe986b6）
		}
	}
	return rstMap.Category // 0xe986e1 直读（无阈值/无 Split——asm 直证）
}

// GetIntentResultNew — FUNC-0xe9a2c0 体（middle_process_web_search.go:624；1060 指令，
// 意图分类核心·新版，巨核轮真实现落位）。差异面 vs 旧版（New-vs-Old 对照表 asm 实证）：
// 模型 360gpt-turbo-intent-240823、prompt a610797043991969792@0x1101fad、无预置 Set（LLM
// 调用前无 ContextIsNil/Set 段——0xe9a8b8 仅成功路命中判定前调用）、响应 {意图识别}
// （0xfb61e0/0xf287e0）单字段、命中判定 val 剥尾 '}'（memequal 1B@0x1aedd90，0xe9acd1-0xe9acf9）
// →Split("RAG:") 恰 2 段→ParseFloat→conf≥0.6（f64@0x1af0f08 UCOMISD JNC@0xe9ae73）→
// Set(auto_intent,"搜索"@箱0x1af1bb0)→"search"；否则 "llm"。样本回流：拆分+解析成功即
// go func1（0xe9ae60 newproc，conf 判定之前——低置信样本也入库）。map err 键勘误：ELF
// 箱 0x1af1ba0 直读无尾空格（报告"res : "系 GSKR 键盒混同，随轮披露）。
func (m *middleware) GetIntentResultNew(c gin_core.Context, param chat_service.CompletionsParam) string {
	response := new(openai_model_entity.OpenaiNotStreamResponse) // newobject 0x107e860（0xe9a300）
	history, elems := intentBuildHistory(param)
	promptContent := intentPromptParam{
		PromptId:             "a610797043991969792", // 19B@0x1101fad（0xe9a758）
		PromptTemplateParams: intentPromptTplParam{History: history},
	}
	promptBytes, _ := json.Marshal(promptContent) // Marshal 0xfe7120（0xe9a792-0xe9a7a1）；err 未检
	messages := []openai_model_entity.Message{
		{Role: "user", Content: string(promptBytes)}, // [1]Message（0xe9a7b3-0xe9a7d6）
	}
	messagesJson, _ := json.Marshal(messages) // convTslice Marshal（0xe9a82d-0xe9a840）；err 未检
	paramJson, err := json.Marshal(intentRequestModelParam{
		Model:     "360gpt-turbo-intent-240823", // 26B@0x110b299（0xe9a869）
		Messages:  json.RawMessage(messagesJson),
		MaxTokens: 512, // 0x200（0xe9a89c）
	})
	if err != nil { // 0xe9a920 TEST RDI
		log.Error(c, "post intent completions marshal param err", err.Error()) // 键盒 0x1af1b80（0xe9a960）
		return "llm"
	}
	res, err, _ := m.llmModelApi.GetResult(c, paramJson, false) // fun[0]@+0x18（0xe9aa24）；R9=0
	if err != nil {                                             // 0xe9aa27 TEST RDI
		return "llm" // 0xe9ac61 静默（原图无日志）
	}
	if err := json.Unmarshal(res, response); err != nil { // Unmarshal 0x51b400@0xe9aa4c
		log.Error(c, "unmarshal llm model response err res:", string(res)) // 键盒 0x1af1b90（0xe9abd8）
		return "llm"
	}
	if len(response.Choices) == 0 { // 0xe9aa62 Choices.len@+0x08
		log.Error(c, "unmarshal llm model response choice empty ", string(res)) // 键盒 0x1af1bc0（0xe9ab2e）
		return "llm"
	}
	rstMap := new(struct { // 0xfb61e0（0xe9aa6d newobject；零写 0xe9aa79）
		Intent string `json:"意图识别"`
	})
	if err := json.Unmarshal([]byte(flatContent(response.Choices[0].Message.Content)), rstMap); err != nil { // Content 三岔 0xe9aa9e-0xe9ac80（同族形态）
		log.Error(c, "unmarshal llm model response map err res:", string(res)) // 键盒 0x1af1ba0（0xe9af0f）
		return "llm"
	}
	val := rstMap.Intent
	if val == "" { // len 门（0xe9acb5 TEST RSI）
		return "llm"
	}
	if val[len(val)-1] == '}' { // memequal 1B@0x1aedd90（0xe9acd1-0xe9ace5）→手工剥尾
		val = val[:len(val)-1] // DEC len（0xe9acee-0xe9acf6）
	}
	valArr := strings.Split(val, "RAG:") // 4B@0x10ea57f genSplit n=-1（0xe9ad09-0xe9ad29）
	if len(valArr) != 2 {                // CMP RBX,0x2（0xe9ad2e）
		return "llm" // 0xe9ae79 汇流
	}
	conf, err := strconv.ParseFloat(valArr[1], 64) // 0x487600（0xe9ad48）
	if err != nil {
		return "llm" // 0xe9ad50 JNZ 汇流
	}
	go func() { // func1 0xe9b840（源行 717；94 指令；newproc@0xe9ae60 在 conf 判定之前——
		// 解析+拆分成功即采集，低置信样本也入库；funcval 七字 fn/history/val/elems/m/c）
		defer recoverLog()                                  // func1.1 0xea1080（288B 模板实例，静态 funcval 0x19bfc68）
		datasetId := "be59e408-e5ae-4e5b-b3f2-ca952984099e" // 36B@0x1119ab4（默认=单轮库；0xe9b8b9）
		if len(elems) > 1 {                                 // CMP [RDX+0x30],0x1 CMOVG（0xe9b8b4）→多轮库（闭包捕获尾剥后 elems）
			datasetId = "952aa6a8-b24d-48c8-b35f-423a60111131" // 36B@0x1119ad8
		}
		documentId := "640cb3fd-f29c-459f-8d98-a3aad72c85fa"                    // 36B@0x1119a90（0xe9b9f8 写死）
		expire := time.Now().Add(0x9356907420000).Format("2006-01-02T15:04:05") // 0x4d7ac0 Add + 19B 布局@0x1101fc0（0xe9b8ec-0xe9b907）≈30.4 天
		params := datasets_entity.BatchInsertParam{                             // [1]Segments newobject 0xf52220（0xe9b91c；字段写序 Content@+0x00/Answer@+0x10/Expires@+0x20——
			// asm 0xe9b928-0xe9b9b6 三对写直证；受控命名=datasets_entity 已登记字段名 Answer/Expires）
			Segments: []datasets_entity.BatchInsertParamSegments{{
				Content: history, // +0x00（0xe9b954/0xe9b95c）
				Answer:  val,     // +0x10（0xe9b983/0xe9b98f）
				Expires: expire,  // +0x20（0xe9b9b6/0xe9b9ba）
			}},
		}
		m.datasets.BatchInsert(c, datasetId, documentId, params, "intent_rag_moderation") // fun[0]@+0x18（0xe9b9c2-0xe9ba1c）；R10=21B@0x1104ad4 scene；结果忽略（原图多值不消费）
	}()
	if conf >= 0.6 { // UCOMISD vs f64 0.6@0x1af0f08（0xe9ae65-0xe9ae77）JNC→search
		if !util.ContextIsNil(c) { // 0xd174c0（0xe9aea0）
			c.Set("web_search_auto_intent", "搜索") // 键 22B@0x1105c80；值箱 0x1af1bb0（0xe9aec0-0xe9aeda）
		}
		return "search" // 6B@0x10f253c（0xe9aedc）
	}
	return "llm" // 3B@0x10e9964（0xe9ae79 汇流）
}

// GetSkillCategoryWithRagModeration — FUNC-0xe98f80 体（middle_process_web_search.go:498；
// 158 指令）。RAG 同步优先竞速：rag 命中即用（LLM goroutine 不等待——func1 继续跑完写
// *category，原图无同步边保真）；rag 空→wg.Wait 等 LLM 路。
func (m *middleware) GetSkillCategoryWithRagModeration(c gin_core.Context, param chat_service.CompletionsParam) string {
	paramCopy := param        // 336B 堆拷（newobject 0xe98fc4 + typedmemmove/duffcopy）
	category := new(string)   // 0xf3a4c0 + 零写（0xe99047）
	wg := new(sync.WaitGroup) // 0x1009b20
	wg.Add(1)                 // 0x480560 delta=1（0xe99062-0xe99067）
	go func() {               // func1 0xe99300（源行 502；59 指令；funcval 七字 fn/wg/category/m/c/param）
		defer recoverLog() // func1.1 0xea11a0（288B 模板第 4 实例，静态 funcval 0x19bfc70 直证）
		defer wg.Done()    // func1.2 0xe99460（open-coded defer；LIFO：Done 先于 recover）
		*category = m.GetSkillCategoryResult(c, paramCopy)
	}()
	rag := m.GetSkillCategoryByRagModeration(c, paramCopy) // 0xe99ca0@0xe99172 直呼 rel32
	if rag != "" {                                         // TEST RBX len（0xe99180）
		if !util.ContextIsNil(c) { // 0xd174c0（0xe991a9）
			c.Set("web_search_auto_intent_category", rag) // 键 31B@0x111232d；convTstring+Set（0xe991c7-0xe991f7）
		}
		return rag // rag 命中→不等待 func1（0xe991f9 RET）
	}
	wg.Wait() // 0x4806a0（0xe9921a）
	if *category != "" {
		if !util.ContextIsNil(c) {
			c.Set("web_search_auto_intent_category", *category) // 第二 Set 实例（0xe99249-0xe9928d）
		}
		return *category
	}
	return "" // 0xe992a7
}

// GetSkillCategoryByRagModeration — FUNC-0xe99ca0 体（middle_process_web_search.go:585；
// 305 指令）。技能分类 RAG 路：尾 user 消息扁平化→datasets.Search（固定 datasetId 写死、
// scene="intent_rag_moderation"）→Records[0].Segment.Answer 直解 {"类别":...}——无阈值/
// 无 Split/无 Set，err 直透类别。
func (m *middleware) GetSkillCategoryByRagModeration(c gin_core.Context, param chat_service.CompletionsParam) string {
	if len(param.Messages) == 0 { // 0xe99cd5 TEST len（0x218 栈参）
		return ""
	}
	last := param.Messages[len(param.Messages)-1] // 尾元素 0x70 步长（0xe99cf1 IMUL）
	if last.Role != "user" {                      // len4==0x72657375（0xe99d00-0xe99d11）
		return ""
	}
	query := flatContent(last.Content) // string 0x778cdb8 / []interface 0xd99de76（map 值串 concat，0xe99d20-0xe99d8e）→默认 ""
	if query == "" {                   // TEST RDX（0xe99da0）
		return ""
	}
	params := datasets_entity.SearchParam{
		Query:      query,                                            // +0x00（0xe99dd3-0xe99ddb）
		DatasetIds: []string{"7683fa07-b35e-454a-909a-3cee97257931"}, // 36B@0x1119a6c（0xe99df7）；无入参→写死
		RetrievalModel: datasets_entity.SearchParamRetrievalModel{
			SearchMethod:    "hybrid_search", // 13B@0x10faf65（0xe99e21）
			RerankingEnable: true,            // 0xe99e3c
			RerankingModel: datasets_entity.RetrievalModelReranking{
				RerankingProviderName: "qiyuan",            // 6B@0x10f2536（0xe99e44）
				RerankingModelName:    "bge-reranker-base", // 17B@0x10ff5bb（0xe99e5f）
			},
			TopK:                 1,    // 0xe99e7a
			ScoreThresholdEnable: true, // 0xe99e86
			ScoreThreshold:       0.95, // f64 0x3fee666666666666@0x1af0f18（ELF 直读，0xe99e8e）
		},
	}
	resp, _, _ := m.datasets.Search(c, params, "intent_rag_moderation") // fun[2]@+0x28（0xe99eb2-0xe99ef3）；RDI/ESI=21B@0x1104ad4；err/code 不检（asm 无 TEST）
	if len(resp.Records) == 0 {                                         // TEST RBX=Records.len（0xe99ef5）
		return ""
	}
	rstMap := new(struct { // 0xfb6160 单 string 匿名结构
		Category string `json:"类别"`
	})
	if err := json.Unmarshal([]byte(resp.Records[0].Segment.Answer), rstMap); err != nil { // stringtoslicebyte（0xe99f36）+Unmarshal（0xe99f4a）
		log.Error(c, "unmarshal skill category rag moderation map err res:", resp.Records[0].Segment.Answer) // 键盒 0x1af1bf0；convTstring（0xe99f?? 段）
		return ""
	}
	return rstMap.Category // err==nil→直透（0xe99ffa 对侧 RET；无阈值/无 Set——asm 直证）
}

// GetIntentResultByRagModeration — FUNC-0xe994c0 体（middle_process_web_search.go:530；
// 370 指令）。意图 RAG 审核路：同 GSCBRM 骨架但 datasetIds/docIds 经入参传入；Answer 解
// {"意图识别":...}→尾 "}" 剥除（memequal 手工语义）→Split("RAG:") 恰 2 段→ParseFloat→
// conf<0.5→"llm"、≥0.5→"search"；其余全 ""（无 Set/无打点）。
func (m *middleware) GetIntentResultByRagModeration(c gin_core.Context, param chat_service.CompletionsParam, datasetIds []string, docIds []string) string {
	if len(param.Messages) == 0 {
		return ""
	}
	last := param.Messages[len(param.Messages)-1]
	if last.Role != "user" {
		return ""
	}
	query := flatContent(last.Content) // 同 GSCBRM 三型抽取（0xe99620 段）
	if query == "" {
		return ""
	}
	params := datasets_entity.SearchParam{
		Query:      query,      // +0x00（local_98/90）
		DatasetIds: datasetIds, // 入参（local_88/80/78）
		DocIds:     docIds,     // 入参（local_70/68/60）
		RetrievalModel: datasets_entity.SearchParamRetrievalModel{
			SearchMethod:    "hybrid_search",
			RerankingEnable: true,
			RerankingModel: datasets_entity.RetrievalModelReranking{
				RerankingProviderName: "qiyuan",
				RerankingModelName:    "bge-reranker-base",
			},
			TopK:                 1,
			ScoreThresholdEnable: true,
			ScoreThreshold:       0.95, // 0x1af0f18（0xe99700 MOVSD 同源）
		},
	}
	resp, _, _ := m.datasets.Search(c, params, "intent_rag_moderation") // scene RDI/ESI@0xe9973e
	if len(resp.Records) == 0 {
		return ""
	}
	rstMap := new(struct {
		Intent string `json:"意图识别"`
	})
	if err := json.Unmarshal([]byte(resp.Records[0].Segment.Answer), rstMap); err != nil {
		log.Error(c, "unmarshal intent rag moderation map err res:", resp.Records[0].Segment.Answer) // 键盒 0x1af1be0（0xe998b7）
		return ""
	}
	val := rstMap.Intent
	if val == "" { // len 门（0xe997?? TEST）
		return ""
	}
	if val[len(val)-1] == '}' { // memequal 1B@0x1aedd90（0xe997e4-0xe997f5）→ 手工剥尾
		val = val[:len(val)-1] // DEC len（0xe99801）
	}
	valArr := strings.Split(val, "RAG:") // 4B@0x10ea57f genSplit n=-1（0xe9981a-0xe9982f）
	if len(valArr) != 2 {                // CMP RBX,0x2（0xe99834）
		return ""
	}
	conf, err := strconv.ParseFloat(valArr[1], 64) // 0x487600（0xe9984a）
	if err != nil {
		return ""
	}
	if conf < 0.5 { // UCOMISD vs f64 0.5@0x1af0f00（0xe99861-0xe9986d）；JC→3B "llm"@0x10e9964
		return "llm"
	}
	return "search" // 6B@0x10f253c（0xe9986f）
}
