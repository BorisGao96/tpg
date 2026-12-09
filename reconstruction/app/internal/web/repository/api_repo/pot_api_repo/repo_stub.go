// Reconstruction of app/internal/web/repository/api_repo/pot_api_repo — B40 前置接口面
// （P07-B40 实施轮；受控前置面——实现体属后续批次）。
//
// 本文件只交付 Repo 接口 + repo 载体 + New 构造器。getTimeout/getDomain/GetResult
// 方法本体不在本面（FUNC-0xd41760..0xd424c0 属后续批次）。
//
// 证据面（P07-B40 实施轮独立取证）：
//   - Repo 接口：goresym Types VA 0xfbc2e0 Interface Reconstructed 全量直证
//     （GetResult + i()）；返回 json.RawMessage（stdlib 面）；itab 0x1afc440
//     （inter=0xfbc2e0/type=0xfae3a0）ELF 直读。
//   - repo 载体：goresym Types VA 0xfcc720 Struct（单字段 cache cache.Repo）；
//     chat_service.New 内联副本（FUNC-0xdf4ca0，DW_AT_ranges 0xaf3e0——内联副本被编译器
//     调度至非连续区间）：cache@0x00。
//   - New 构造器：DWARF abstract DIE 0x316422（DW_AT_inline=1，decl_line 19，形参 cache，
//     单返回 ~r0），内联展开于 chat_service.New call_line 72（形参 cache 位置列表直证）。
//
// §12 注记：本文件不含凭据/内网地址。
package pot_api_repo

import (
	"encoding/json"

	"app/internal/pkg/cache"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// Repo — pot 上游仓储接口（goresym Types VA 0xfbc2e0 Interface 全量直证）。
type Repo interface {
	GetResult(c gin_core.Context, prams string) (json.RawMessage, error, int)
	i()
}

// repo — Repo 唯一实现载体（goresym Types VA 0xfcc720：单字段 cache cache.Repo）。
type repo struct {
	cache cache.Repo
}

// i() — 接口密封标记（与 B34/B35/B37/B39 先例同形）。
func (r *repo) i() {}

// GetResult — 受控占位方法体（实现体 = FUNC-0xd41a00 属后续批次；调用即 panic 露桩）。
func (r *repo) GetResult(c gin_core.Context, prams string) (json.RawMessage, error, int) {
	panic("pot_api_repo.GetResult: implementation belongs to a later batch (FUNC-0xd41a00)")
}

// repo_result.go:19 — Repo 装配构造器（DWARF 0x316422 直证；内联展开于 chat_service.New
// call_line 72）。
func New(cache cache.Repo) Repo {
	return &repo{cache: cache}
}
