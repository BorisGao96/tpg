// Reconstruction of app/internal/router/middleware — ModelDispatch 分发改写链
// （P07-B44 W12 波1：FUNC-0xe5bfa0/0xe5c020/0xe5c3c0/0xe5cba0，asm-first）。
//
// getter（26 指令）：闭包型 0xfd86e0；func1 0xe5bfbf LEA rel32 自证；m 写屏障
// [fv+0x8]——itab slot29。
//
// §12 注记：本文件不含凭据/内网地址。
package middleware

import (
	"bytes"
	"encoding/json"
	"io"
	"strconv"
	"strings"
	"time"

	"app/internal/pkg/config"
	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/web/code"
	"app/internal/web/service/chat_service"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// ModelDispatch — FUNC-0xe5bfa0（middle_model_dispatch.go:21）。
func (m *middleware) ModelDispatch() gin_core.HandlerFunc {
	return func(c gin_core.Context) { // 捕获 m（asm [fv+0x8] 直证）
		m.modelDispatchBody(c)
	}
}

// modelDispatchBody — FUNC-0xe5c020 体（middle_model_dispatch.go:22；166 指令）。
// 与 ModelRedirect.func1 逐指令同构，差异仅 do 核心（0xe5c3c0）与 cost 键
// "model_dispatch_cost"（19B@0x1101eef，0xe5c0fd LEA 实锚）。
func (m *middleware) modelDispatchBody(c gin_core.Context) {
	t0 := time.Now()                                  // 0xe5c056
	httpCode, errCode, reason := m.doModelDispatch(c) // 0xe5c088 CALL
	ms := time.Since(t0).Milliseconds()               // Sub 0x4d7c40 + 魔数除 1e6
	c.Set("model_dispatch_cost", ms)                  // fun[43]@+0x170（0xe5c11b）
	if httpCode == 200 {                              // CMP 0xc8（0xe5c122）→ 0xe5c397 RET
		return
	}
	writeJSONContentType(c)                                           // fun[42]/fun[2] 0xe5c145-0xe5c1c0
	errRes := notStreamErrRes(errCode, code.Text(errCode)+":"+reason) // FormatInt 0xe5c20c + mapaccess1 + concatstring3 0xe5c28a
	logger := log.NewLogger(c)                                        // 0xe5c2af
	trace := getCompletionTraceLogData(c, httpCode, errCode, errRes)  // 0xe5c2f6（B9 契约）
	logger.Info(trace)                                                // zap 0xe5c34d（convTstring 0xe5c304）
	c.AbortWithStatusJSON(httpCode, errRes)                           // fun[2]@+0x28（0xe5c38c）
}

// doModelDispatch — FUNC-0xe5c3c0 体（middle_model_dispatch.go:40；355 指令）。
// 三段 Body 重绑（原 bytes/原 bytes/marshal(改写后 param)）；无 c.Set——参数改写经
// 返回值栈区传回后重 marshaled 写回 Body 传下游。
func (m *middleware) doModelDispatch(c gin_core.Context) (int, int, string) {
	var body []byte
	if c.Request().Body != nil { // fun[37]@+0x140（0xe5c400）；Body=http.Request+0x40
		body, _ = io.ReadAll(c.Request().Body) // 0xe5c44e；err 丢弃（asm RDI/RSI 未落存储）
	}
	c.Request().Body = io.NopCloser(bytes.NewReader(body)) // ★ 复位①0xe5c48c 段
	reply := new(chat_service.CompletionsParam)            // newobject(0x10c59e0) 0xe5c5aa
	if err := c.ShouldBindJSON(reply); err != nil {        // fun[50]@+0x1a8（0xe5c5e2）
		log.Error(c, err.Error(), c.Mid()) // 0xe5c6e7
		return 400, 1001, "请检查参数类型和必传参数"   // 0x190/0x3e9/串 36B@0x11199dc（0xe5c6f6 LEA）
	}
	c.Request().Body = io.NopCloser(bytes.NewReader(body))             // ★ 复位②0xe5c70b 段（bind 后下游可复读原文）
	param2, errObj, errCode := m.updateParamByModelDispatch(c, *reply) // 0xe5c8cb CALL（param 344B 栈值拷）
	if errObj != nil {                                                 // 0xe5c953 TEST RAX
		return 500, errCode, code.Text(errCode) // 0x1f4/0xe5cb30 段（updateParam 四出口恒零——500 口当前不可达）
	}
	*reply = param2                                     // wbMove(0x10c59e0) 0xe5c980 + duffcopy
	b, _ := json.Marshal(*reply)                        // 0xe5c9d1
	c.Request().Body = io.NopCloser(bytes.NewReader(b)) // ★ 复位③0xe5c9ee 段
	return 200, 0, ""                                   // 0xe5cb1b
}

// updateParamByModelDispatch — FUNC-0xe5cba0 体（middle_model_dispatch.go:62；318 指令）。
// 四出口全零：error 恒 nil、errCode 恒 0（0xe5cd13/0xe5cd57/0xe5cff3/0xe5d035/0xe5d077
// XOR 自证）。唯一参数写点=param.Model（决策表 #8）。
func (m *middleware) updateParamByModelDispatch(c gin_core.Context, param chat_service.CompletionsParam) (chat_service.CompletionsParam, error, int) {
	cfg, err := config.GetCnf() // 0xe5cc18；err 门 0xe5cd22（err→跳过白名单，flag=false）
	switch param.Model {        // 三常量内联比较（0x702d747067303633/0x742d747067303633/
	case "360gpt-pro", "360gpt-turbo", "360gpt2-pro": // 0x2d32747067303633 逐字节实锚 0xe5cc6e..0xe5ccd1）
	default:
		return param, nil, 0
	}
	flag := false // 载体 [0x207]
	if err == nil {
		if _, ok := cfg.ModelDispatch[param.Model]; ok { // +0xb8=offset 184（map[string][]string 0xf8c560，0xe5cd27 段）
			short := intid.ApiKeyShortString(c) // 0xe5d1b5（循环内逐元素取用）
			for _, v := range cfg.ModelDispatch[param.Model] {
				if v == short { // memequal 0xe5d1e2
					flag = true
				}
			}
		}
		qid := strconv.Itoa(intid.AdmQidInt(c))      // 0xe5d110/0xe5d11a
		for _, v := range cfg.ModelDispatchDisable { // +0xd0=offset 208 []string 第二循环（0xe5d086-0xe5d145）
			if v == qid {
				// asm 死值循环：比较结果未落任何存储（0xe5d140 CALL 后直 JMP 0xe5d0a9，
				// EAX 循环头重载 [0x207]）——如实落档，对 flag 无贡献
			}
		}
	}
	if !flag { // 0xe5cd60 TEST AL → 0xe5d044 原样返回
		return param, nil, 0
	}
	if strings.HasPrefix(param.Model, "360GPT") || strings.Contains(param.Model, "360gpt") { // 0xe5cd87/0xe5cdb3 SETGE
		tokens := m.getPromptTokens(c, param.Model, param.Messages, param.Functions) // 0xe64460@0xe5ce2e（B4 契约）
		redirected, _, _ := m.getModelRedirect(c, param.Model)                       // 0xe5e960@0xe5ce63；err 不上抛
		mc, err2, _ := m.admManageApi.GetModelConfig(c, redirected)                  // fun[1]@+0x20（0xe5cec0）
		if err2 != nil {                                                             // 0xe5cf16→0xe5d002 静默原样返回
			return param, nil, 0
		}
		// +0xe0/+0xe8/+0xf0 = ModelConfigData.SuperParams.To.PromptTokens/TotalTokens/MaxTokens
		//（SuperParams@+0x40、To@+0xa0、Detail 80B×3 布局互证；0xe5cf60 JL/0xe5cf6a-0xe5cf88
		// nil 门/0xe5cf8f ADD+JGE）
		if mc.SuperParams.To.PromptTokens < tokens ||
			(param.MaxTokens != nil && mc.SuperParams.To.MaxTokens < *param.MaxTokens) ||
			(param.MaxTokens != nil && mc.SuperParams.To.TotalTokens < tokens+*param.MaxTokens) {
			param.Model = "360gpt-pro-32k-240530" // ★ 唯一改写点（0xe5cf9c LEA 0x1104a56 + len 0x15@0xe5cfab）
		}
	}
	return param, nil, 0
}
