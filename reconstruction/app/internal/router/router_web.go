// Reconstruction of app/internal/router — router_web.go（MOD-010，P07-B42 实施轮）。
//
// 本文件面（源位 = DWARF decl_line）：
//
//	setWebRouter   FUNC-0xea55c0   router_web.go:7   153 指令
//
// 语义依据：analysis/function_reports/FUNC-0xea55c0/五件套 + P05
// route_registration_evidence.json 逐地址互证。全量路由注册 = 恰 1 条显式注册：
// POST /v1/chat/completions（报告第 13 段指令级全覆盖实证：153/153 指令归属完毕，
// 无其他路由/Handle 注册调用）。
//
// 形态披露：chat_handler 构造（newobject 0x10099a0 + 三字段写入 0xea5620-0xea56a8）
// 在 asm 中为内联展开且无独立 DIE/DWARF abstract origin——重建取 chat_handler.New(...)
// 受控前置面形态（机器行为等价：同载体同字段装配），见 chat_handler 包头注。
//
// §12 注记：本文件不含凭据/内网地址。
package router

import (
	"app/internal/web/controller/chat_handler"
	"app/internal/web/service/chat_service"
)

// Reconstruction of FUNC-0xea55c0 — evidence: analysis.md (E2/E5); R-state: R06
// router_web.go:7。
func setWebRouter(r *resource) {
	svc := chat_service.New(r.cache, r.es)        // 0xea5604 CALL 0xdf4ca0（B13 装配面；DB 唯一入边）
	h := chat_handler.New(r.logger, r.cache, svc) // 0xea5619-0xea56a8 内联构造（受控前置面，见头注）
	g := r.mux.Group("v1",                        // 0xea57f1 CALL R9；"v1" ptr 0x10e8dff len 2
		r.middles.InitParam(),     // itab slot27 +0xf0 @0xea56c6
		r.middles.Whitelist(),     // itab slot75 +0x270 @0xea56e7
		r.middles.FreqLimit(),     // itab slot1 +0x20 @0xea5705
		r.middles.ModelRedirect(), // itab slot30 +0x108 @0xea5726
		r.middles.ParamValidate(), // itab slot32 +0x118 @0xea5747
	)
	g.POST("/chat/completions", h.Completions()) // 0xea5861 CALL RDX；path ptr 0x10ff27a len 17；0xea5806→FUNC-0xea3880 方法值包装
}
