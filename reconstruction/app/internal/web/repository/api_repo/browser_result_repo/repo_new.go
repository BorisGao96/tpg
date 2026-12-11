// Reconstruction of app/internal/web/repository/api_repo/browser_result_repo — repo_new.go
// B42 二次整改轮（w42c）装配构造点补全：middleware.New（FUNC-0xea02e0 @0xea05e7）装配
// browserApi 字段的构造表达式原为编译器整体内联（pclntab 无独立符号——B40 adm_manage_api_repo
// repo_forward.go 先例同判）。构造点缺口补全为 New(cache) 字面量装配（repo 单字段 cache，
// repo_result.go:82 直证）。
package browser_result_repo

import "app/internal/pkg/cache"

func New(cache cache.Repo) Repo {
	return &repo{cache: cache}
}
