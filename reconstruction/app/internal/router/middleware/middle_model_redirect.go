// Reconstruction of app/internal/router/middleware — ModelRedirectForEvaluate 变体
// （P07-B44 W12 波1：FUNC-0xe5df60/0xe5dfe0/0xe5e2c0，asm-first；B9 getModelRedirect
// 已于 B42 落码，本组直接复用）。
//
// getter（26 指令）：闭包型 0xfd86e0；newobject；func1 0xe5df7f LEA rel32 自证；
// m 写屏障 [fv+0x8]——与 ModelDispatch getter 同构（itab slot31）。
//
// §12 注记：本文件不含凭据/内网地址。
package middleware

import (
	"bytes"
	"encoding/json"
	"io"
	"time"

	"app/internal/pkg/config"
	"app/internal/pkg/log"
	"app/internal/web/code"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/service/chat_service"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// ModelRedirectForEvaluate — FUNC-0xe5df60（middle_model_redirect.go:93）。
func (m *middleware) ModelRedirectForEvaluate() gin_core.HandlerFunc {
	return func(c gin_core.Context) { // 捕获 m（asm [fv+0x8] 直证）
		m.modelRedirectForEvaluateBody(c)
	}
}

// modelRedirectForEvaluateBody — FUNC-0xe5dfe0 体（middle_model_redirect.go:94；135 指令）。
// 与 e5c020/e5d2e0 同构骨架，差异：恒 200 中止 + OpenaiForEvaluateResponse +
// Error.Code="failed"（6B@0x10f2500，0xe5e1f3 LEA 实锚——errCode 不经 FormatInt）+
// 无 zap/trace 段（调用集差集实证）。
func (m *middleware) modelRedirectForEvaluateBody(c gin_core.Context) {
	t0 := time.Now()                                             // 0xe5e013
	httpCode, errCode, reason := m.doModelRedirectForEvaluate(c) // 0xe5e040 CALL
	ms := time.Since(t0).Milliseconds()                          // Sub 0x4d7c40 + 魔数除 1e6
	c.Set("model_redirect_cost", ms)                             // 同键 0x1101f02（0xe5e0cb）
	if httpCode == 200 {                                         // CMP 0xc8（0xe5e0d2 实锚）
		return
	}
	writeJSONContentType(c)                  // fun[42]/fun[2] 段 0xe5e0f5-0xe5e0f7
	msg := code.Text(errCode) + ":" + reason // mapaccess1 + concatstring3（0xe5e1ba/0xe5e226）
	// 报告面勘误：FUNC-0xe5dfe0 报告曾记 errRes={Error:{Code:"failed",Message}}；
	// 交付面 0x1056140（88B）实体无 Error 字段——"failed"（0x10f2500）落 Status、
	// 拼接串落 Reason（func_completions.go 同族信封 0xea4435 段先例同形）。
	errRes := openai_model_entity.OpenaiForEvaluateResponse{
		Status: "failed", // 常量串（0xe5e1f3 LEA + 6B@0x10f2500）
		Reason: msg,
	}
	c.AbortWithStatusJSON(200, errRes) // MOV EBX,0xc8@0xe5e25b（型 0x1056140@0xe5e260）
}

// doModelRedirectForEvaluate — FUNC-0xe5e2c0 体（middle_model_redirect.go:109；313 指令）。
// 与 doModelRedirect 差异：参数型 CompletionsEvalParam（0x10564c0/*0xf157a0）、不读请求
// Model（bind 后恒置 "360gpt-pro"，0xe5e4f5 len 0xa + 0xe5e511 LEA 0x10f7c50 实锚）、
// 无工具/ToolChoice 分支、Body 复位仅两次（读后/marshal 后——bind 消耗后无原文复位）。
func (m *middleware) doModelRedirectForEvaluate(c gin_core.Context) (int, int, string) {
	var bodyBytes []byte
	if c.Request().Body != nil { // fun[37]@+0x140（0xe5e300）
		bodyBytes, _ = io.ReadAll(c.Request().Body) // 0xe5e3ef；err 丢弃
	}
	c.Request().Body = io.NopCloser(bytes.NewReader(bodyBytes)) // ★ 复位①0xe5e393 段
	reply := new(chat_service.CompletionsEvalParam)             // newobject(0x10564c0) 0xe5e428
	if err := c.ShouldBindJSON(reply); err != nil {             // fun[50]@+0x1a8（0xe5e382）
		log.Error(c, err.Error(), c.Mid()) // 0xe5e4e2 后 err/Mid 段；log.Error 0xe5e8f6
		return 400, 1001, "请检查参数类型和必传参数"   // 串 36B@0x11199dc（0xe5e905 LEA 实锚）
	}
	reply.Model = "360gpt-pro"                                     // ★ 强制改写①：请求 Model 丢弃（0xe5e511 LEA 0x10f7c50）
	redirected, err, errCode := m.getModelRedirect(c, reply.Model) // 0xe5e538 CALL（实参即常量串）
	if err != nil {                                                // 0xe5e560 TEST
		return 500, errCode, code.Text(errCode) // 改写①不回滚（决策表 #3）
	}
	reply.Model = redirected
	cfg, err2 := config.GetCnf() // 0xe5e593；512B 栈结果
	if err2 == nil {             // TEST RAX 同族门
		if val, ok := cfg.ModelAlias[reply.Model]; ok { // aliasMap@+0x58=offset 88（map[string]string 0xf8c260）
			reply.Model = val // ★ 改写②：配置别名
		}
	}
	replyJson, _ := json.Marshal(reply)                         // 0xe5e660 段
	c.Request().Body = io.NopCloser(bytes.NewReader(replyJson)) // ★ 复位②（含强制 Model 的整个 Eval 参数重落盘）
	return 200, 0, ""
}
