// Reconstruction of app/internal/web/repository/api_repo/llm_model_repo — B40 前置接口面
// （P07-B40 实施轮；受控前置面——实现体属后续批次）。
//
// 本文件只交付 Repo 接口 + repo 载体 + New 构造器。getTimeout/GetResult 方法本体不在本面
// （FUNC-0xd2b8a0..0xd2c0e0 属后续批次）。
//
// 证据面（P07-B40 实施轮独立取证）：
//   - Repo 接口：goresym Types VA 0xfbaee0 Interface Reconstructed 全量直证
//     （GetResult + i()）；签名 GetResult(gin_core.Context, json.RawMessage, bool)
//     (json.RawMessage, error, int)；itab 0x1afb748（inter=0xfbaee0/type=0xfaa220）
//     ELF 直读。
//   - repo 载体：goresym Types VA 0xfc7da0 Struct（单字段 cache cache.Repo）；
//     chat_service.New 内联副本 FUNC-0xdf4ca0 asm 0xdf5053-0xdf5099：cache@0x00。
//   - New 构造器：DWARF abstract DIE 0x3167ea（DW_AT_inline=1，decl_line 19，形参 cache，
//     单返回 ~r0），内联展开于 chat_service.New call_line 74。
//
// §12 注记：本文件不含凭据/内网地址。
package llm_model_repo

import (
	"encoding/json"

	"app/internal/pkg/cache"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// Repo — llm 模型仓储接口（goresym Types VA 0xfbaee0 Interface 全量直证）。
type Repo interface {
	GetResult(c gin_core.Context, paramJson json.RawMessage, useUserToken bool) (json.RawMessage, error, int)
	i()
}

// repo — Repo 唯一实现载体（goresym Types VA 0xfc7da0：单字段 cache cache.Repo）。
type repo struct {
	cache cache.Repo
}

// i() — 接口密封标记（与 B34/B35/B37/B39 先例同形）。
func (r *repo) i() {}

// GetResult — 受控占位方法体（实现体 = FUNC-0xd2b9c0 属后续批次；调用即 panic 露桩）。
func (r *repo) GetResult(c gin_core.Context, paramJson json.RawMessage, useUserToken bool) (json.RawMessage, error, int) {
	panic("llm_model_repo.GetResult: implementation belongs to a later batch (FUNC-0xd2b9c0)")
}

// repo_result.go:19 — Repo 装配构造器（DWARF 0x3167ea 直证；内联展开于 chat_service.New
// call_line 74）。
func New(cache cache.Repo) Repo {
	return &repo{cache: cache}
}
