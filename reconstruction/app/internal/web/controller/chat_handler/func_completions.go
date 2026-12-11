// Reconstruction of app/internal/web/controller/chat_handler — func_completions.go
// （MOD-013，P07-B42 实施轮，6 函数：3 方法值包装器 + 3 请求期闭包）。
//
// 本文件面（源位 = DWARF decl_line，原文件均属 func_completions.go）：
//
//	(*handler).Completions         FUNC-0xea3880 :29   26 指令（方法值包装器）
//	  .func1                       FUNC-0xea3900 :30  381 指令（POST /v1/chat/completions 请求期）
//	(*handler).CompletionsEvaluate FUNC-0xea4180 :110  26 指令
//	  .func1                       FUNC-0xea4200 :111 237 指令
//	(*handler).CompletionsEval     FUNC-0xea4780 :156  26 指令
//	  .func1                       FUNC-0xea4800 :157 237 指令
//
// 语义依据：analysis/function_reports/FUNC-0x{ea3880,ea3900,ea4180,ea4200,ea4780,ea4800}/
// 五件套。载体面：handler 结构体（goresym Types VA 0x10099a0，40B；字段偏移由 setWebRouter
// 内联装配 asm 逐槽直证 0xea5642/0xea564a/0xea566d/0xea5679/0xea56a8：logger@0x00、
// cache@0x08/0x10、chatService@0x18/0x20——三包装器共享闭包类型 {F;X0 *handler} 0xfd8a60）。
//
// 范围披露：构造器 New 在原 asm 中为 setWebRouter 内联展开且无独立 DIE/DWARF abstract
// origin——New 为受控前置面形态（机器行为等价：同载体同字段装配）。logger/cache 字段在
// 本组三闭包内无消费（仅装配写入，按 asm 落形保留）。
//
// 报告面勘误（本批以 asm/已交付 QPSRecord 布局裁定，不改报告文件）：
// 三 func1 报告将 QpsCountLog 实参字段记作 Count/Model/Route/ApiKey/Status——实参类型为
// go-lego prometheus.QPSRecord（64B{Times,Api,Module,Method,Code}，两调用点同 CALL
// 0xcf9940 与 log.Error 打点同型，本仓库已交付 prometheus.QPSRecord 布局互证）：报告
// Model→Api 槽（[base+8] 覆写）、Route→Module 槽（常量块 "Completions"/"CompletionsEvaluate"/
// "CompletionsEval"）、ApiKey→Method 槽（[base+0x28] 覆写）、Count→Times、Status→Code=200。
// 常量块 VA 0x1b01968/0x1b019a8/0x1b019e8/0x1b01a28/0x1b01a68/0x1b01aa8 不变。
//
// §12 注记：本文件不含凭据/内网地址。
package chat_handler

import (
	"encoding/json"
	"strconv"

	"app/internal/pkg/cache"
	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/pkg/util"
	"app/internal/web/code"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/service/chat_service"

	"go.uber.org/zap"
	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
	prometheus "v.src.corp.qihoo.net/soweb/go-lego/prometheus"
)

// handler — 控制器载体（goresym Types VA 0x10099a0；字段偏移见头注）。
type handler struct {
	logger      *zap.Logger          // +0x00（setWebRouter 装配 [h]=r.logger @0xea5642）
	cache       cache.Repo           // +0x08/0x10（@0xea564a/0xea566d）
	chatService chat_service.Service // +0x18/0x20（@0xea5679/0xea56a8；func1 服务调用 [h+0x18]/[h+0x20] 直证）
}

// 受控前置面构造器（setWebRouter 0xea5619-0xea56a8 内联展开的源级形态，见头注）。
func New(logger *zap.Logger, cache cache.Repo, chatService chat_service.Service) *handler {
	return &handler{
		logger:      logger,
		cache:       cache,
		chatService: chatService,
	}
}

// api key 短视图：ApiKeyString 结果截前 6 字节（0xea3b56/0xea4a4e `CMP RBX,6; JL` 三闭包同构）。
func (h *handler) apiKeyPart(c gin_core.Context) string {
	part := intid.ApiKeyString(c) // CALL 0xd1ab20（0xea3b51/0xea4451/0xea4a43）
	if len(part) >= 6 {
		part = part[:6]
	}
	return part
}

// Reconstruction of FUNC-0xea3880 — evidence: analysis.md (E2); R-state: R06
// func_completions.go:29。注册期方法值包装器：newobject{F;X0 *handler}（0xfd8a60，三包装器
// 共享类型），F=0xea3900、X0=h，返回 funcval 作 gin_core.HandlerFunc。
func (h *handler) Completions() gin_core.HandlerFunc {
	return func(c gin_core.Context) { // FUNC-0xea3900（func_completions.go:30）
		param := &chat_service.CompletionsParam{}       // newobject 0x10c59e0（344B/31 字段）
		if err := c.ShouldBindJSON(param); err != nil { // itab fun[50] @0xea3955
			log.Error(c, err.Error(), c.Mid())                                           // fun[0] Error / fun[27] Mid；0xea3a76 → 0xd1bea0
			c.AbortWithStatusJSON(400, openai_model_entity.OpenaiNotStreamErrorResponse{ // 0xea3b35 fun[2]
				Error: openai_model_entity.OpenaiNotStreamError{
					Code:    strconv.FormatInt(1001, 10), // 0xea3a85
					Message: code.Text(1001),             // mapaccess1_fast64 0xea3ab0
				},
			})
			return
		}
		apiKeyPart := h.apiKeyPart(c)
		prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // 常量块 @0x1b01968（字段映射见头注勘误）
			Times:  1.0,
			Api:    param.Model, // [base+8] 覆写 @0xea3b56 后段
			Module: "Completions",
			Method: apiKeyPart, // [base+0x28] 覆写
			Code:   200,
		})
		raw, err, codeNo := h.chatService.Completions(c, *param) // itab fun[0] @0xea3c20；param 栈上按值（duffcopy 0x47461a）
		if err != nil {
			prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // 常量块 @0x1b019a8
				Times:  1.0,
				Api:    strconv.Itoa(codeNo), // Model 槽覆写 strconv.Itoa
				Module: "Completions",
				Method: "", // 空串 ptr 0x1af0e48 len 0
				Code:   200,
			})
			switch codeNo { // cmp 链 0xea3dc6-0xea3f47：业务码→HTTP 状态映射
			case 10101, 10111, 10114: // 0x2795/0x279f/0x27a2
				c.AbortWithStatusJSON(429, openai_model_entity.OpenaiNotStreamErrorResponse{ // 0x1ad
					Error: openai_model_entity.OpenaiNotStreamError{Code: strconv.Itoa(codeNo), Message: err.Error()},
				})
			case 10104, 10105: // 0x2798/0x2799
				c.AbortWithStatusJSON(400, openai_model_entity.OpenaiNotStreamErrorResponse{ // 0x190
					Error: openai_model_entity.OpenaiNotStreamError{Code: strconv.Itoa(codeNo), Message: err.Error()},
				})
			case 10100, 10102, 10103, 10109, 10110: // 0x2794/0x2796/0x2797/0x279e/0x279d
				c.AbortWithStatusJSON(500, openai_model_entity.OpenaiNotStreamErrorResponse{ // 0x1f4
					Error: openai_model_entity.OpenaiNotStreamError{Code: strconv.Itoa(codeNo), Message: err.Error()},
				})
			case 1004, 1006, 1007, 1008: // 0x3ec/0x3ee/0x3ef/0x3f0（鉴权组：不调 err.Error()，Message=codeText）
				c.AbortWithStatusJSON(401, openai_model_entity.OpenaiNotStreamErrorResponse{ // 0x191
					Error: openai_model_entity.OpenaiNotStreamError{Code: strconv.Itoa(codeNo), Message: code.Text(codeNo)},
				})
			default: // 默认组同鉴权组形态
				c.AbortWithStatusJSON(500, openai_model_entity.OpenaiNotStreamErrorResponse{ // 0x1f4
					Error: openai_model_entity.OpenaiNotStreamError{Code: strconv.Itoa(codeNo), Message: code.Text(codeNo)},
				})
			}
			return
		}
		// 成功路径守卫（0xea40d4/0xea40e2）：非流式才写响应——流式响应由 chat_service 经 Context 流式写出
		if !util.ContextIsNil(c) && (param.Stream == nil || !*param.Stream) {
			c.JSON(200, json.RawMessage(raw)) // convTslice + fun[23] @0xea410e
		}
	}
}

// Reconstruction of FUNC-0xea4180 — evidence: analysis.md (E2); R-state: R06
// func_completions.go:110。方法值包装器（与 Completions 同构，F=0xea4200）。
func (h *handler) CompletionsEvaluate() gin_core.HandlerFunc {
	return func(c gin_core.Context) { // FUNC-0xea4200（func_completions.go:111）
		param := &chat_service.CompletionsEvaluateParam{} // 0x10b6720（208B/20 字段）
		if err := c.ShouldBindJSON(param); err != nil {   // itab fun[50] @0xea4255
			log.Error(c, err.Error(), c.Mid())                                        // 0xea4343 后段
			c.AbortWithStatusJSON(200, openai_model_entity.OpenaiForEvaluateResponse{ // 0xea4435 fun[2]；EBX=0xc8——评估接口错误一律 200 包裹
				Status: "failed",        // 常量串 @0x10f2500
				Reason: code.Text(1001), // 0xea438e 无 FormatInt
			})
			return
		}
		apiKeyPart := h.apiKeyPart(c)
		prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // 常量块 @0x1b019e8
			Times:  1.0,
			Api:    param.Model,
			Module: "CompletionsEvaluate",
			Method: apiKeyPart,
			Code:   200,
		})
		raw, err, codeNo := h.chatService.CompletionsEvaluate(c, *param) // itab fun[2] @0xea4515 [tab+0x28]
		if err != nil {
			prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // 常量块 @0x1b01a28
				Times:  1.0,
				Api:    strconv.Itoa(codeNo),
				Module: "CompletionsEvaluate",
				Method: "",
				Code:   200,
			})
			c.AbortWithStatusJSON(200, openai_model_entity.OpenaiForEvaluateResponse{ // 0xea4739；不调 err.Error()
				Status: "failed",
				Reason: code.Text(codeNo), // 0xea46a0
			})
			return
		}
		if !util.ContextIsNil(c) { // 0xea4576（评估接口非流式，无 Stream 分支）
			c.JSON(200, json.RawMessage(raw)) // fun[23] @0xea45c2
		}
	}
}

// Reconstruction of FUNC-0xea4780 — evidence: analysis.md (E2); R-state: R06
// func_completions.go:156。方法值包装器（同构，F=0xea4800）。
func (h *handler) CompletionsEval() gin_core.HandlerFunc {
	return func(c gin_core.Context) { // FUNC-0xea4800（func_completions.go:157）
		param := &chat_service.CompletionsEvalParam{}   // 0x10564c0（64B 子集；newobject @0xea4840）
		if err := c.ShouldBindJSON(param); err != nil { // itab fun[50] @0xea4871
			log.Error(c, err.Error(), c.Mid())                                    // 0xea4971
			c.AbortWithStatusJSON(200, openai_model_entity.OpenaiForEvalResponse{ // 0xea4a28；EBX=0xc8
				Status: "failed",        // @0x10f2500
				Reason: code.Text(1001), // 0xea4989 ECX=0x3e9 无 FormatInt
			})
			return
		}
		apiKeyPart := h.apiKeyPart(c)
		prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // 常量块 @0x1b01a68（"CompletionsEval" 0x10fce88/0xf）
			Times:  1.0,
			Api:    param.Model,
			Module: "CompletionsEval",
			Method: apiKeyPart,
			Code:   200,
		})
		raw, err, codeNo := h.chatService.CompletionsEval(c, *param) // itab fun[1] @0xea4b12 [tab+0x20]
		if err != nil {
			prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // 常量块 @0x1b01aa8
				Times:  1.0,
				Api:    strconv.Itoa(codeNo),
				Module: "CompletionsEval",
				Method: "",
				Code:   200,
			})
			c.AbortWithStatusJSON(200, openai_model_entity.OpenaiForEvalResponse{ // 0xea4d2b；不调 err.Error()
				Status: "failed",
				Reason: code.Text(codeNo), // 0xea4c88
			})
			return
		}
		if !util.ContextIsNil(c) { // 0xea4b6f
			c.JSON(200, json.RawMessage(raw)) // fun[23] @0xea4bb5
		}
	}
}
