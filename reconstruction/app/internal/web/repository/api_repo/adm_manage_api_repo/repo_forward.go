// Reconstruction of app/internal/web/repository/api_repo/adm_manage_api_repo — B40 前置追加
// （MOD-015 增量面，新文件追加，既有 repo_result.go/repo_result_test.go 零字节改动）。
//
// New — 包级构造器（P07-B40 实施轮独立取证补全；chat_service.New FUNC-0xdf4ca0 装配点
// 消费，middleware.New FUNC-0xea02e0 同消费面）：
//
//   - DWARF abstract DIE 0x316469：adm_manage_api_repo.New，DW_AT_inline=1，decl_line 27
//     （repo_result.go:27），形参 cache（cache.Repo），单返回 ~r0；
//   - 全量内联形态：无独立函数符号（两处装配点全部内联展开，独立体死码消除——
//     DWARF abstract DIE 保留于 chat_service CU、符号消失，同 code.Text 先例）；
//   - 内联副本机器形态（FUNC-0xdf4ca0 asm 0xdf4cdb-0xdf4d1e）：newobject(0xfc7720=
//     *adm_manage_api_repo.repo) + [RAX]=cache.tab / [RAX+0x8]=cache.data —— 即
//     `&repo{cache: cache}`（repo 单字段载体，goresym Types VA 0x16545568）。
//
// 语义依据：analysis/function_reports/FUNC-0xdf4ca0/{analysis.md,disassembly.asm}（E1/E2）
// + analysis/disassembly/goresym_app_full.json Types/Interfaces 面。
//
// §12 注记：本文件不含凭据/内网地址。
package adm_manage_api_repo

import "app/internal/pkg/cache"

// repo_result.go:27 — Repo 装配构造器（内联展开于 chat_service.New call_line 57 /
// middleware.New，DWARF 0x316469 直证）。
func New(cache cache.Repo) Repo {
	return &repo{cache: cache}
}
