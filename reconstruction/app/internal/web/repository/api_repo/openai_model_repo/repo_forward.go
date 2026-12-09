// Reconstruction of app/internal/web/repository/api_repo/openai_model_repo — B40 前置追加
// （MOD-022 增量面，新文件追加，既有 repo_result.go/repo_result_test.go/openai_model_entity
// 零字节改动）。
//
// New — 包级构造器（P07-B40 实施轮独立取证补全；chat_service.New FUNC-0xdf4ca0 装配点
// 消费）：
//
//   - DWARF abstract DIE 0x316512：openai_model_repo.New，DW_AT_inline=1，decl_line 32
//     （repo_result.go:32），形参 cache/admManageApi 双参，单返回 ~r0；
//   - 全量内联形态：无独立函数符号（装配点内联展开+死码消除，abstract DIE 保留）；
//   - 内联副本机器形态（FUNC-0xdf4ca0 asm 0xdf4d8d-0xdf4dfc）：newobject(0xff2f20=
//     *openai_model_repo.repo) + cache@0x00 + adm itab 0x1b05848@0x10 + admRepo.data@0x18
//     —— 即 `&repo{cache: cache, admManageApi: admManageApi}`（repo 双字段载体与
//     so_model_repo 同形）。
//
// 语义依据：analysis/function_reports/FUNC-0xdf4ca0/{analysis.md,disassembly.asm}（E1/E2）
// + analysis/disassembly/goresym_app_full.json Types/Interfaces 面。
//
// §12 注记：本文件不含凭据/内网地址。
package openai_model_repo

import (
	"app/internal/pkg/cache"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
)

// repo_result.go:32 — Repo 装配构造器（内联展开于 chat_service.New call_line 62，
// DWARF 0x316512 直证）。
func New(cache cache.Repo, admManageApi adm_manage_api_repo.Repo) Repo {
	return &repo{cache: cache, admManageApi: admManageApi}
}
