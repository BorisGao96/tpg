// Reconstruction of app/internal/web/repository/api_repo/gpu_usage_api_repo — B40 前置接口面
// （P07-B40 实施轮；受控前置面——实现体属后续批次）。
//
// 本文件只交付 Repo 接口 + repo 载体 + New 构造器。getDomain/getTimeout/GetGpuUsage
// 方法本体不在本面（FUNC-0xd2a400..0xd2b800 属后续批次）。
//
// 证据面（P07-B40 实施轮独立取证）：
//   - Repo 接口：goresym Types VA 0xfbae60 Interface Reconstructed 全量直证
//     （GetGpuUsage + i()）；返回类型 gpu_usage_api_entity.GpuUsageResponse（VA 0xff37e0，
//     前置类型面随批交付）；itab 0x1afb6f8（inter=0xfbae60/type=0xfaa1a0）ELF 直读。
//   - repo 载体：goresym Types VA 0xfeef60 Struct（cache cache.Repo @0x00 +
//     admManageApi adm_manage_api_repo.Repo @0x10）；chat_service.New 内联副本
//     FUNC-0xdf4ca0 asm 0xdf4f1b-0xdf4f8a：cache@0x00 + adm itab 0x1b05848@0x10 +
//     admRepo.data@0x18。
//   - New 构造器：DWARF abstract DIE 0x3166f4（DW_AT_inline=1，decl_line 21，形参
//     cache/admManageApi 双参），内联展开于 chat_service.New call_line 70。
//
// §12 注记：本文件不含凭据/内网地址。
package gpu_usage_api_repo

import (
	"app/internal/pkg/cache"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/gpu_usage_api_repo/gpu_usage_api_entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// Repo — GPU 用量仓储接口（goresym Types VA 0xfbae60 Interface 全量直证）。
type Repo interface {
	GetGpuUsage(c gin_core.Context, modelType string) (gpu_usage_api_entity.GpuUsageResponse, error, int)
	i()
}

// repo — Repo 唯一实现载体（goresym Types VA 0xfeef60：cache + admManageApi 双字段）。
type repo struct {
	cache        cache.Repo
	admManageApi adm_manage_api_repo.Repo
}

// i() — 接口密封标记（与 B34/B35/B37/B39 先例同形）。
func (r *repo) i() {}

// GetGpuUsage — 受控占位方法体（实现体 = FUNC-0xd2a540 属后续批次；调用即 panic 露桩）。
func (r *repo) GetGpuUsage(c gin_core.Context, modelType string) (gpu_usage_api_entity.GpuUsageResponse, error, int) {
	panic("gpu_usage_api_repo.GetGpuUsage: implementation belongs to a later batch (FUNC-0xd2a540)")
}

// repo_result.go:21 — Repo 装配构造器（DWARF 0x3166f4 直证；内联展开于 chat_service.New
// call_line 70；admManageApi 复用装配表单实例 implements-itab 0x1b05848）。
func New(cache cache.Repo, admManageApi adm_manage_api_repo.Repo) Repo {
	return &repo{cache: cache, admManageApi: admManageApi}
}
