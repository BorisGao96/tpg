// Reconstruction of app/internal/web/repository/api_repo/so_model_tokenize_repo — B40 前置接口面
// （P07-B40 实施轮；受控前置面——实现体属后续批次）。
//
// 本文件只交付 Repo 接口 + repo 载体 + New 构造器。getDomain/getTimeout/GetResult/
// GetResultTokenize360 方法本体不在本面（FUNC-0xd549a0..0xd563a0 属后续批次）。
//
// 证据面（P07-B40 实施轮独立取证）：
//   - Repo 接口：goresym Types VA 0xfc7f20 Interface Reconstructed 全量直证
//     （GetResult/GetResultTokenize360 双业务方法 + i()，字母序 = itab 0x1afe940
//     fun[0..2] 逐项；inter=0xfc7f20/type=0xfc8020 ELF 直读）。
//     GetResult 返回 int（chat_service.getCompletionTokens tokenize 兜底消费直证）。
//   - repo 载体：goresym Types VA 0xfc7fa0 Struct（单字段 admManageApi adm_manage_api_repo.Repo，
//     无 cache 字段）；chat_service.New 内联副本 FUNC-0xdf4ca0 asm 0xdf4edf-0xdf4f1b：
//     adm itab 0x1b05848@0x00 + admRepo.data@0x08。
//   - New 构造器：DWARF abstract DIE 0x31669c（DW_AT_inline=1，decl_line 19，形参
//     admManageApi 单参），内联展开于 chat_service.New call_line 68。
//
// §12 注记：本文件不含凭据/内网地址。
package so_model_tokenize_repo

import (
	"encoding/json"

	"app/internal/web/repository/api_repo/adm_manage_api_repo"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// Repo — so 模型 tokenize 仓储接口（goresym Types VA 0xfc7f20 Interface 全量直证；
// 双方法字母序 GetResult/GetResultTokenize360 = itab fun[0..1] 逐项）。
type Repo interface {
	GetResult(c gin_core.Context, modelType string, messages string) (int, error, int)
	GetResultTokenize360(c gin_core.Context, modelType string, messages json.RawMessage) (int, error, int)
	i()
}

// repo — Repo 唯一实现载体（goresym Types VA 0xfc7fa0：单字段 admManageApi）。
type repo struct {
	admManageApi adm_manage_api_repo.Repo
}

// i() — 接口密封标记（与 B34/B35/B37/B39 先例同形）。
func (r *repo) i() {}

// GetResult — 受控占位方法体（实现体 = FUNC-0xd54ae0 属后续批次；调用即 panic 露桩）。
func (r *repo) GetResult(c gin_core.Context, modelType string, messages string) (int, error, int) {
	panic("so_model_tokenize_repo.GetResult: implementation belongs to a later batch (FUNC-0xd54ae0)")
}

// GetResultTokenize360 — 受控占位方法体（实现体 = FUNC-0xd556e0 属后续批次；调用即 panic 露桩）。
func (r *repo) GetResultTokenize360(c gin_core.Context, modelType string, messages json.RawMessage) (int, error, int) {
	panic("so_model_tokenize_repo.GetResultTokenize360: implementation belongs to a later batch (FUNC-0xd556e0)")
}

// repo_result.go:19 — Repo 装配构造器（DWARF 0x31669c 直证；内联展开于 chat_service.New
// call_line 68；admManageApi 复用装配表单实例 implements-itab 0x1b05848）。
func New(admManageApi adm_manage_api_repo.Repo) Repo {
	return &repo{admManageApi: admManageApi}
}
