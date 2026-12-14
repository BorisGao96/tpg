// Reconstruction of app/internal/router/middleware — ProcessBrowser 链（P07-B44 W12
// 波2a browser 族：FUNC-0xe87300/0xe87380/0xe876e0/0xe87f00/0xe890e0/0xe89140/
// 0xe892c0/0xe89320/0xea1620，asm-first R06，零占位零 Mock）。
//
// 形态注记：
//   - FUNC-0xe87380（func1 闭包体）整体内联在 ProcessBrowser 返回闭包中（asm 无
//     do 层以外中间函数；与 ModelRedirectForEvaluate 同族内联形态）。
//   - FUNC-0xe890e0（func2）为 `go func(idx,url){...}(i,v)` 的编译期 trampoline
//     （newproc funcval），源级无独立符号——与 FUNC-0xe89140（func1）合并为一个
//     匿名 goroutine；FUNC-0xe892c0（func1.2 wg.Done）/0xea1620（func1.1 recover）
//     对应闭包内两条 defer（注册序 :118 recover 先、:123 Done 后 → LIFO 出口
//     Done 先行，panic 不卡 wg.Wait——0xe8924b/0xe8925a 触发序直证）。
//
// 报告面不一致（asm 为准）：
//  1. S1 扫描字段：报告记 ToolStruct.Name，asm 比较元素+0x00（ToolStruct.Type，
//     len7 "browser" 三段立即数 0xe88012/0xe8801b/0xe88024）→ 落 Type。
//  2. S3a 预算字段：报告记 cfg.?（未决），asm 0xe88256 读 ModelConfigData+0xe0
//     = SuperParams.To.PromptTokens（duffcopy 链 0x6e0→0x5a0 实锚）。
//  3. doProcessBrowser 回写：报告记 reply.Model=replyNew.Model+伴生字段，asm
//     0xe87cf7 写屏障门 + 0xe87d02 typedmemmove(0x10c59e0) 为全 344B 结构体赋值
//     → 落 *reply = replyNew。
//  4. 报告记 getUrlContent `result, err := Crawl`；datasets Repo Crawl 返回三元
//     (string,error,int)，asm 第三返回值（errno）无消费 → `result, err, _ :=`。
//
// 安全注记（报告既有）：getUrlContent 经 m.datasets.Crawl 外呼用户 URL，本层无
// 白名单/协议校验（SSRF/内容注入面属源级原样重建）；§12：本文件不含凭据。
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
	"app/internal/web/code"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/service/chat_service"

	"go.uber.org/zap"
	"runtime/debug"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// browserProcessFormat — 85B 注入格式串（0x1137bd3 原图解码，0xe88b4a/0xe88dce 双 LEA 实锚）。
const browserProcessFormat = "现在是%s。用户问题里的网址经过解析后提取出来的文本如下：%s"

// ProcessBrowser — FUNC-0xe87300（26 指令 wrapper）：闭包型 0xfd86e0 newobject，
// func1=0xe87380 装配 rel32 自证（LEA RCX,[0xe87380] @entry+0x1f，disp32=0x5a），
// m 捕获 [fv+0x8]（gcWriteBarrier1 0x473ca0）。
func (m *middleware) ProcessBrowser() gin_core.HandlerFunc {
	return func(c gin_core.Context) { // FUNC-0xe87380（153 指令；middle_process_browser.go:28）
		t0 := time.Now()                                   // 0xe873b6 time.Now(0x4d8300)
		httpCode, errCode, reason := m.doProcessBrowser(c) // 0xe873e5 CALL
		ms := time.Since(t0).Milliseconds()                // 0xe87418 Sub→魔数 0x431bde82d7b634db/SAR18 除 1e6
		c.Set("process_browser_cost", ms)                  // 键 20B@0x1103548（0xe87455 LEA）；convT64+fun[43]@+0x170
		if httpCode != 200 {                               // 0xe87480 CMP RAX,0xc8；JZ 成功返回
			writeJSONContentType(c)                                          // fun[42]@+0x168 ResponseWriter + fun[2] Header + Canonical 12B@0x10f9b9d + 值 31B@0x111230e（0xe8749b-0xe8755f）
			errRes := notStreamErrRes(errCode, reason)                       // 0xfc75a0 信封：Code=FormatInt(errCode,10)（0xe8756c）、Message=reason（无 codeText 前缀拼接——与 rejectWithEnvelope 差异点，asm 无 concatstring）
			logger := log.NewLogger(c)                                       // 0xd1b960 @0xe875c0
			trace := getCompletionTraceLogData(c, httpCode, errCode, errRes) // 0xe592a0 @0xe87607
			logger.Info(trace)                                               // zap.SugaredLogger.log 0xad58c0 @0xe87660（convTstring）
			c.AbortWithStatusJSON(httpCode, errRes)                          // convT @0xe87674 + fun[2]@+0x28 @0xe876a0
			return
		}
	}
}

// doProcessBrowser — FUNC-0xe876e0（372 指令；middle_process_browser.go:46）。
// 与 checkParam 族 do 层骨架同源：Body 三次回卷（bytes.Buffer + WriterTo 断言由
// io.NopCloser/stdlib 承载）、ShouldBindJSON 错误 400/1001/36B 文案@0x11199dc、
// errno==10108 特判 400、其余 500，成功 marshal 重写请求体。
func (m *middleware) doProcessBrowser(c gin_core.Context) (int, int, string) {
	var bodyBytes []byte
	if c.Request().Body != nil { // fun[37] Request→Body +0x40/+0x48；convI2I io.Reader（0xe87720 段）
		bodyBytes, _ = io.ReadAll(c.Request().Body) // 0xe87746；err 丢弃
	}
	c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①0xe877ac-0xe87841（Buffer 0x100a7e0；assertI2I2 WriterTo→nopCloserWriterTo/nopCloser）
	reply := new(chat_service.CompletionsParam)                 // newobject 0x10c59e0（344B）@0xe878d1
	if err := c.ShouldBindJSON(reply); err != nil {             // 0xe87902
		log.Error(c, err.Error(), c.Mid()) // error itab+0x18 + Mid fun[27]@+0xf0（0xe87914/0xe8793d）+ log.Error 0xd1bea0 @0xe87a07
		return 400, 1001, "请检查参数类型和必传参数"   // 0xe87a16（0x11199dc/36B）
	}
	c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷②0xe87a42-0xe87ad8
	replyNew, err, errNo := m.updateParamByBrowser(c, *reply)   // 0xe87beb CALL（param 344B duffcopy 0x47461a 栈传 @0xe87bca/0xe87c2a/0xe87c6a）
	if err != nil {
		if errNo == 10108 { // 0xe87c80 CMP RCX,0x277c
			return 400, 1001, code.Text(10108) // mapaccess1_fast64(codeText 0x2262398) @0xe87ca0；EAX=0x190/EBX=0x3e9
		}
		return 500, errNo, code.Text(errNo) // 0xe87cbf→0xe87d02；EAX=0x1f4
	}
	*reply = replyNew                                   // 0xe87cf7 写屏障门 + 0xe87d02 typedmemmove(0x10c59e0) 全结构体赋值
	b, _ := json.Marshal(*reply)                        // convT(0x10c59e0) @0xe87d54 + Marshal 0x521c60 @0xe87d6f；err 丢弃
	c.Request().Body = io.NopCloser(bytes.NewBuffer(b)) // 回卷③0xe87dad-0xe87e39（重写请求体）
	return 200, 0, ""                                   // EAX=0xc8 @0xe87e4d
}

// updateParamByBrowser — FUNC-0xe87f00（859 指令巨核；middle_process_browser.go:71）。
// 分段锚点：S1 0xe87fc2 工具扫描 / S2 0xe88098 配置解引用 / S3 0xe880d6 预算 /
// S3a 0xe88115 360GPT 门 / S3b 0xe88292 配置文件路 / S4 0xe88440 扇出 /
// S5 0xe88870 汇聚 / S6 0xe88958 时间星期 / S7 0xe889d8 注入。
func (m *middleware) updateParamByBrowser(c gin_core.Context, param chat_service.CompletionsParam) (chat_service.CompletionsParam, error, int) {
	// S1：遍历 Tools（元素 48B），Type=="browser" 计数并记末次下标
	// （len==7 门 0xe87fff；"brow"/"se"/'r' 三段立即数 0xe88012/0xe8801b/0xe88024）。
	browserCnt := 0
	browserIndex := -1                // asm 初值 0xffffffffffffffff（伪代码 uVar23）；越界由 0xe88430 panicIndex 门兜底
	for i, val := range param.Tools { // 0xe87fc2 循环头
		if val.Type == "browser" {
			browserCnt++
			browserIndex = i
		}
	}
	if browserCnt == 0 { // 0xe8843e 透传出口
		return param, nil, 0
	}
	if browserCnt > 1 { // 0xe88445；errno=0x277c（0xe88490）+ errors.errorString newobject（0xfc1a20）@0xe884b1
		return param, errors.New(code.Text(10108)), 10108
	}
	// S2：browserCfg=Tools[browserIndex].Browser（元素+0x28，0xe88098）；
	// len(cfg.OpenUrl.Url)==0 → 透传（0xe880a8 JZ 0xe8843e）。
	browserCfg := param.Tools[browserIndex].Browser
	urls := browserCfg.OpenUrl.Url
	urlCnt := len(urls) // wg.Add 实参（0xe880ed）与 goroutine 预算除数（func1 X5）
	if urlCnt == 0 {
		return param, nil, 0
	}
	// S3：预算双路（缺省 500=0x1f4 @0xe8810e；360GPT 门 0xe88115 len>=6+memequal("360GPT") ||
	// strings.Index("360gpt")>=0 @0xe88162）。
	rstLen := 500 // asm newobject(int)+MOV qword 0x1f4（0xe88101/0xe8810e；闭包按指针捕获 X4）
	if len(param.Model) >= 6 && param.Model[:6] == "360GPT" || strings.Index(param.Model, "360gpt") >= 0 {
		// S3a：getModelRedirect 0xe5e960 @0xe881a0（err 丢弃）→ admManageApi.GetModelConfig
		// fun[1]@+0x20 @0xe88200（err/errno 丢弃）；cfg.SuperParams.To.PromptTokens（+0xe0）
		// >0 → rstLen=v/2（0xe88260 TEST/SAR）。
		realModel, _, _ := m.getModelRedirect(c, param.Model)
		modelConfig, _, _ := m.admManageApi.GetModelConfig(c, realModel)
		if modelConfig.SuperParams.To.PromptTokens > 0 {
			rstLen = modelConfig.SuperParams.To.PromptTokens / 2
		}
	} else {
		// S3b：config.GetCnf 0xd17160 @0xe88313 → OpenaiModelConfig["prompt_tokens"]
		// （13B@0x10faed6——P3-1 勘误 R5AA：0x1101f2b 为 "pletions_para" 前缀）→ [param.Model] >0 → rstLen=v/2；GetCnf err 非零时用零 map
		// （asm duffzero 后 mapaccess1 零值语义）。
		var promptMap map[string]int
		cnf, cnfErr := config.GetCnf()
		if cnfErr == nil {
			promptMap = cnf.OpenaiModelConfig["prompt_tokens"]
		}
		if v := promptMap[param.Model]; v > 0 {
			rstLen = v / 2
		}
	}
	// S4：makeslice([]string,n) 预分配 + 每 URL 一 goroutine（newproc funcval 扇出，
	// 闭包 {F=func2, X0=func1闭包, idx, val}；源级合并为一个 go 语句）。
	var wg sync.WaitGroup // newobject(0x1009b20) @0xe880d6
	wg.Add(urlCnt)        // sync.(*WaitGroup).Add 0x480560 @0xe880f5
	urlContent := make([]string, urlCnt)
	for i, val := range urls { // S4 循环：closure{F,X0=wg,X1=urlContent,X2=m,X3=c,X4=rstLen,X5=urlCnt}
		go func(idx int, url string) { // FUNC-0xe89140 func1（:117）+func2 trampoline（0xe890e0）
			defer func() { // :118 FUNC-0xea1620 func1.1（注册在先→出口后行）
				if err := recover(); err != nil {
					zap.S().Error(string(debug.Stack())) // gorecover 0x43d300 + debug.Stack→slicebytetostring→convTstring→SugaredLogger.log
				}
			}()
			defer wg.Done()                                   // :123 FUNC-0xe892c0 func1.2（出口先行 0xe8924b，不卡 wg.Wait）
			budget := rstLen / urlCnt                         // *rstLen IDIV @0xe891d8-0xe891ef；urlCnt==0 panicdivide 0x43b6a0 守卫 0xe891c0
			urlContent[idx] = m.getUrlContent(c, url, budget) // 0xe89207 CALL 0xe89320；写 [RCX+RDX] 0xe89224/0xe89242
		}(i, val)
	}
	wg.Wait() // 0xe884xx 汇聚
	// S5：拼接 "[i+1]"+urlContent[i]+"(url:"+urls[i]+")\n"（8 参 concatstrings；
	// "(url:" 5B@0x10eeef4、")\n" 2B；0xe88870 段）。
	searchRst := ""
	for i := 0; i < len(urlContent); i++ {
		searchRst += "[" + strconv.Itoa(i+1) + "]" + urlContent[i] + "(url:" + urls[i] + ")\n"
	}
	if searchRst == "" { // 透传出口
		return param, nil, 0
	}
	// S6：星期表 0x1b06d10（星期日..星期六 7×16B，duffcopy 0x4746de @0xe88971）+
	// 双 time.Now（0xe8897a/0xe889f2）→ Weekday 内联模算术 + Format 0x4ce960
	//（"2006年1月2日 15:04" 0x15B@0x1104aaa）；dateLine=currentTime+"，"+weekdays[dow]
	//（全角逗号 3B@0x10e9961，concatstring3 @0xe88a35；dow>6 panicIndex 0xe889xx）。
	weekdays := [7]string{"星期日", "星期一", "星期二", "星期三", "星期四", "星期五", "星期六"}
	dayOfWeek := time.Now().Weekday()
	currentTime := time.Now().Format("2006年1月2日 15:04")
	dateLine := currentTime + "，" + weekdays[int(dayOfWeek)]
	// S7a：messages[0] 非 system（含空 messages）→ 前置插入新 system 消息
	//（85B 格式串 Sprintf；growslice+typedslicecopy 0xe88b 段；汇合 LAB 0xe88d22）。
	if len(param.Messages) == 0 || param.Messages[0].Role != "system" { // len6/0x74737973/0x6d65 门 @0xe889xx
		tmp := fmt.Sprintf(browserProcessFormat, dateLine, searchRst)
		messageTmp := []openai_model_entity.Message{{Role: "system", Content: tmp}} // "system" 6B@0x10f2512
		param.Messages = append(messageTmp, param.Messages...)
		return param, nil, 0
	}
	// S7b：已有 system → Content 三型分派（string 直取 / []any 元素 string 拼 /
	// map[string]any 值 string 拼——hash 0x778cdb8/0xd99de76/0x38a195a4，mapiterinit
	// 形态）；newContent=inputStr+"\n"+Sprintf(85B)（concatstring3 @0xe88dxx）回写。
	inputStr := ""
	switch content := param.Messages[0].Content.(type) {
	case string:
		inputStr = content
	case []interface{}:
		for _, val := range content {
			switch val2 := val.(type) {
			case string:
				inputStr += val2
			case map[string]interface{}:
				for _, v := range val2 {
					if s, ok := v.(string); ok {
						inputStr += s
					}
				}
			}
		}
	}
	sTmp := fmt.Sprintf(browserProcessFormat, dateLine, searchRst)
	param.Messages[0].Content = inputStr + "\n" + sTmp
	return param, nil, 0
}

// getUrlContent — FUNC-0xe89320（123 指令；middle_process_browser.go:159）。
// m.datasets=m+0x78/+0x80，Crawl=itab fun[1]@+0x20 @0xe8936c；err 门 TEST RCX
// @0xe8936e → 空串；rune 截断（stringtoslicerune/slicerunetostring 对，rstLen 为
// rune 预算非字节数——0xe893d3 实锚）；`"%s"\n` 5B@0x10eeef9（Sprintf 0x5001c0 +
// concatstring2 0x459480 累加形态，单元素字面量 slice 定长循环编译展开）。
func (m *middleware) getUrlContent(c gin_core.Context, url string, rstLen int) string {
	result, err, _ := m.datasets.Crawl(c, url) // errno（第三返回值）无消费
	if err != nil {
		return "" // 0xe893e5 XOR EAX/EBX
	}
	joinRst := []string{result}
	s := ""
	for _, val := range joinRst { // 字面量 len1，编译期定长循环
		tmp := []rune(val)
		n := rstLen // min(rstLen, len(tmp))；越界 panicSliceAcap 守卫 0x4740e0（0xe894fa）
		if n > len(tmp) {
			n = len(tmp)
		}
		s += fmt.Sprintf("\"%s\"\n", string(tmp[:n]))
	}
	return s
}
