// Reconstruction of app/internal/web/repository/api_repo/sensitive_word_repo — B40 前置追加
// （MOD-018 增量面，新文件追加，既有 repo_result.go/repo_result_test.go/sensitive_word_entity
// 零字节改动）。
//
// New — 包级构造器（P07-B40 实施轮独立取证补全；chat_service.New FUNC-0xdf4ca0 装配点
// 消费）：
//
//   - DWARF abstract DIE 0x316571：sensitive_word_repo.New，DW_AT_inline=1，decl_line 23
//     （repo_result.go:23），形参 cache，单返回 ~r0；
//   - 全量内联形态：无独立函数符号（装配点内联展开+死码消除，abstract DIE 保留）；
//   - 内联副本机器形态（FUNC-0xdf4ca0 asm 0xdf4dfc-0xdf4e3f）：newobject(0xfcc920=
//     *sensitive_word_repo.repo) + [RAX]=cache.tab/[RAX+0x8]=cache.data —— 即
//     `&repo{cache: cache}`（repo 单字段载体）。
//
// 语义依据：analysis/function_reports/FUNC-0xdf4ca0/{analysis.md,disassembly.asm}（E1/E2）
// + analysis/disassembly/goresym_app_full.json Types/Interfaces 面。
//
// §12 注记：本文件不含凭据/内网地址。
package sensitive_word_repo

import "app/internal/pkg/cache"

// repo_result.go:23 — Repo 装配构造器（内联展开于 chat_service.New call_line 63，
// DWARF 0x316571 直证）。
func New(cache cache.Repo) Repo {
	return &repo{cache: cache}
}
