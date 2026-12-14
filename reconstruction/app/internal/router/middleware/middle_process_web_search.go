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
// 仍为 R01_SOURCE_IDENTIFIED、不在本轮整改范围——按 B42/B44 受控前置面先例保留露桩占位
// （func3 QuerySplit 非 false 路直呼；panic 由 func3.1 共享 recover 模板兜底，chSplit 不发送，
// 主流程 case0 将阻塞——露桩代价与已删除 forward shim 同族，交付报告披露）。波3 余量批
// 交付该函数时以真实现替换本占位（勿双声明）。
//
// §12 注记：本文件不含凭据/内网地址；两段注入模板为 ELF 原文逐字节转录
// （0x1140c28/894B、0x113bc5e/192B，无凭据面）。
package middleware

import (
	"errors"
	"fmt"
	"strconv"
	"strings"
	"time"

	"app/internal/pkg/config"
	"app/internal/pkg/util"
	"app/internal/web/code"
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
			*searchKeywords = m.GetSearchKeywordsResult(c, query, paramCopy) // 0xe9ba60（波3 余量露桩）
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

// GetSearchKeywordsResult — FUNC-0xe9ba60 受控前置占位（波3 余量；R01_SOURCE_IDENTIFIED，
// 1092 指令）。func3 QuerySplit 非 false 路直呼本方法——露桩不伪造行为，panic 本体即生产
// 形态占位；func3.1 共享 recover 兜底（chSplit 不发送，主流程 case0 阻塞——头注披露）。
func (m *middleware) GetSearchKeywordsResult(c gin_core.Context, query string, param chat_service.CompletionsParam) []string {
	panic("not implemented: FUNC-0xe9ba60 GetSearchKeywordsResult (wave3 residual)")
}
