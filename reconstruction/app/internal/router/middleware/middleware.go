// Reconstruction of app/internal/router/middleware — 中间件管理器载体+五 getter 真实现
// （B42 二次外审整改轮 w42c：getter 闭包构造形态不变；func1 中间件体真实现自
// middleware_handlers.go 承载——FUNC-0xea1740/0xe9e800/0xe443a0/0xe5d2e0/0xe5ed00
// 逐函数 asm-first，直呼依赖同包落码，受控披露清单见该文件头注）。
//
// 范围声明：MOD-011 其余 275 函数不在 B42 范围。Middleware 接口 0x10c0660 全方法集
// 不可考（goresym 无字段还原），仅落 B42 引用面五 getter。
//
// §12 注记：本文件不含凭据/内网地址。
package middleware

import (
	"app/internal/pkg/cache"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/browser_result_repo"
	"app/internal/web/repository/api_repo/datasets_repo"
	"app/internal/web/repository/api_repo/freq_limit_info_repo"
	"app/internal/web/repository/api_repo/gpu_usage_api_repo"
	"app/internal/web/repository/api_repo/llm_model_repo"
	"app/internal/web/repository/api_repo/location_info_repo"
	"app/internal/web/repository/api_repo/openai_tokenize_repo"
	"app/internal/web/repository/api_repo/search_result_repo"
	"app/internal/web/repository/api_repo/so_model_repo"
	"app/internal/web/repository/api_repo/so_model_tokenize_repo"

	"go.uber.org/zap"
	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// Middleware — 中间件管理接口（goresym Interface VA 0x10c0660；方法集以 B42 引用面为准）。
type Middleware interface {
	InitParam() gin_core.HandlerFunc
	Whitelist() gin_core.HandlerFunc
	FreqLimit() gin_core.HandlerFunc
	ModelRedirect() gin_core.HandlerFunc
	ParamValidate() gin_core.HandlerFunc
}

// middleware — 管理器载体（0x10a6620，struct 0xd8=216B；14 字段偏移表=New 装配 asm
// 逐槽直证，FUNC-0xea02e0 报告）。
type middleware struct {
	logger           *zap.Logger                 // +0x00
	cache            cache.Repo                  // +0x08/+0x10
	admManageApi     adm_manage_api_repo.Repo    // +0x18/+0x20（itab 0x1b05848；fun[0]=GetKeyInfo）
	soModelTokenize  so_model_tokenize_repo.Repo // +0x28/+0x30（itab 0x1afe940）
	openaiTokenize   openai_tokenize_repo.Repo   // +0x38/+0x40（zerobase 空实例；itab 0x1afb6d0）
	gpuUsage         gpu_usage_api_repo.Repo     // +0x48/+0x50（itab 0x1afb6f8）
	promptTemplate   adm_manage_api_repo.Repo    // +0x58/+0x60（admRepo3；复用 0x1b05848）
	soModel          so_model_repo.Repo          // +0x68/+0x70（itab 0x1b00a50）
	datasets         datasets_repo.Repo          // +0x78/+0x80（itab 0x1b00a88）
	searchApi        search_result_repo.Repo     // +0x88/+0x90（itab 0x1afb720）
	llmModelApi      llm_model_repo.Repo         // +0x98/+0xa0（itab 0x1afb748）
	locationApi      location_info_repo.Repo     // +0xa8/+0xb0（itab 0x1afb770）
	browserApi       browser_result_repo.Repo    // +0xb8/+0xc0（itab 0x1afb798）
	freqLimitInfoApi freq_limit_info_repo.Repo   // +0xc8/+0xd0（itab 0x1afe970）
}

// New — FUNC-0xea02e0（336 指令；setWebRouter 0xea5319 直呼）。12 仓库实例装配
// （admRepo1/admRepo2/promptTpl 三独立实例——0xea0310/0xea0350/0xea0440 newobject 直证；
// openaiTokenize=空结构体单例 data=&runtime.zerobase@0x2298dc0）。
func New(logger *zap.Logger, cache cache.Repo) Middleware {
	admRepo1 := adm_manage_api_repo.New(cache)     // 0xfc7720@0xea0310
	admRepo2 := adm_manage_api_repo.New(cache)     // 0xea0350（独立第二实例）
	soTok := so_model_tokenize_repo.New(admRepo1)  // 0xfc7fa0@0xea0390
	gpu := gpu_usage_api_repo.New(cache, admRepo1) // 0xfeef60@0xea03cc
	promptTpl := adm_manage_api_repo.New(cache)    // 0xea0440（第三实例）
	soModel := so_model_repo.New(cache, admRepo1)  // 0xfee920@0xea047b
	datasets := datasets_repo.New(cache)           // 0xfc7ba0@0xea04e7
	searchApi := search_result_repo.New(cache)     // 0xfc7ea0@0xea0527
	llmModel := llm_model_repo.New(cache)          // 0xfc7da0@0xea0567
	location := location_info_repo.New(cache)      // 0xfc7e20@0xea05a7
	browser := browser_result_repo.New(cache)      // 0xfc7c20@0xea05e7
	freqInfo := freq_limit_info_repo.New(cache)    // 0xfc7d20@0xea0627
	return &middleware{                            // newobject 0x10a6620@0xea066e
		logger: logger, cache: cache,
		admManageApi: admRepo2, soModelTokenize: soTok,
		openaiTokenize: openai_tokenize_repo.New(), // zerobase 空实例
		gpuUsage:       gpu, promptTemplate: promptTpl, soModel: soModel,
		datasets: datasets, searchApi: searchApi, llmModelApi: llmModel,
		locationApi: location, browserApi: browser, freqLimitInfoApi: freqInfo,
	}
}

// InitParam — FUNC-0xe59280（32B）：返回静态 funcval（无捕获）——asm 0xe59280
// LEA RAX,[0x19bfc78]+RET，ELF 0x19bfc78={0xea1740}=InitParam.func1 直证；itab slot27/+0xf0。
// 源级形态=包级函数转 HandlerFunc（编译器静态 funcval 等价）；func1 体=FUNC-0xea1740
// （2560B）W12+ 占位。
func (m *middleware) InitParam() gin_core.HandlerFunc {
	return initParamHandler // 静态 funcval（asm 无捕获直证）
}

// Whitelist — FUNC-0xe9e780（128B）：构造闭包 struct{F; m *middleware}（型 0xfd86e0，
// newobject 0x412380 @0xe9e79a；funcval=0xe9e800 @0xe9e79f rel32 自证；m 写 [fv+0x8]
// gcWriteBarrier @0xe9e7c6）——itab slot75/+0x270；func1 体=FUNC-0xe9e800 真实现
// （middleware_handlers.go whitelistBody）。
func (m *middleware) Whitelist() gin_core.HandlerFunc {
	return func(c gin_core.Context) { // 捕获 m（asm [fv+0x8] 直证）
		m.whitelistBody(c)
	}
}

// FreqLimit — FUNC-0xe44320（128B）：同 Whitelist 闭包形态（外层方法值包装器，
// 报告裁定）；func1=FUNC-0xe443a0 真实现——itab slot1/+0x20。
func (m *middleware) FreqLimit() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		m.freqLimitBody(c)
	}
}

// ModelRedirect — FUNC-0xe5d260（128B）：显式 newobject 闭包（型 0xfd86e0；fv.fn=
// 0xe5d2e0 @0xe5d27f；fv.m=m 写屏障）——itab slot30/+0x108；func1 体=FUNC-0xe5d2e0
// 真实现。
func (m *middleware) ModelRedirect() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		m.modelRedirectBody(c)
	}
}

// ParamValidate — FUNC-0xe5ec80（128B）：同族闭包形态；func1=FUNC-0xe5ed00 真实现
// ——itab slot32/+0x118。
func (m *middleware) ParamValidate() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		m.paramValidateBody(c)
	}
}
