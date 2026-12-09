// Reconstruction of app/internal/web/repository/api_repo/robot_repo — B40 前置接口面
// （P07-B40 实施轮；受控前置面——实现体属后续批次）。
//
// 本文件只交付 Repo 接口 + repo 载体 + New 构造器（chat_service.New/middleware.New 装配面
// 所需的最小可编译集）。零业务逻辑、零 Mock、零伪造实现；SendMessage 等方法本体不在本面。
//
// 证据面（P07-B40 实施轮独立取证）：
//   - Repo 接口：goresym Types VA 0xfbc3e0 Interface Reconstructed 全量直证
//     （1 业务方法 + 未导出 i() 标记方法）；签名 = SendMessage(context.Context, string,
//     string, string) error——首参为标准库 context.Context（与 gin-core.Context 分叉，
//     接口签名原文直证）；itab 0x1afc3c8（inter=0xfbc3e0/type=0xfae4a0）ELF 直读。
//   - repo 载体：goresym Types VA 0xfcc820 Struct（单字段 apiAddr string）；
//     chat_service.New 内联副本 FUNC-0xdf4ca0 asm 0xdf4e3f-0xdf4e57 对载体唯一写入为
//     MOV [RAX],0x0（apiAddr=""）——robotRepo 无 cache 字段为结构本然。
//   - New 构造器：DWARF abstract DIE 0x3165bf（DW_AT_inline=1，decl_line 17，
//     形参 addr string，单返回 ~r0），内联展开于 chat_service.New call_line 64；
//     内联副本形参为空=实参 "" 常量折叠。全量内联形态（无独立符号，DIE 保留）。
//
// 未决：SendMessage 实现体属 robot_repo 后续批次（FUNC-0xd438a0），本面不落。
//
// §12 注记：本文件不含凭据/内网地址；apiAddr 经配置链注入，零硬编码。
package robot_repo

import "context"

// Repo — 机器人消息推送仓储接口（goresym Types VA 0xfbc3e0 Interface 全量直证；
// SendMessage 首参 context.Context 为 stdlib 面，接口签名原文；形参名 = DWARF
// FUNC-0xd438a0 原型直证 ctx/userType/message/groupID）。
type Repo interface {
	SendMessage(ctx context.Context, userType string, message string, groupID string) error
	i()
}

// repo — Repo 唯一实现载体（goresym Types VA 0xfcc820：单字段 apiAddr string）。
// 构造点：chat_service.New 装配表 robotRepo := robot_repo.New("")（内联副本 asm 直证）。
type repo struct {
	apiAddr string
}

// i() — 接口密封标记（与 B34/B35/B37/B39 先例同形；方法集未实现期暂以 i() 收口，
// 实现批补 SendMessage 后随批补 var _ Repo 断言）。
func (r *repo) i() {}

// SendMessage — 受控占位方法体（实现体 = FUNC-0xd438a0 属后续批次；本面仅收口编译面，
// 调用即 panic 露桩，不伪造行为）。
func (r *repo) SendMessage(ctx context.Context, userType string, message string, groupID string) error {
	panic("robot_repo.SendMessage: implementation belongs to a later batch (FUNC-0xd438a0)")
}

// repo_result.go:17 — Repo 装配构造器（DWARF 0x3165bf 直证；内联展开于 chat_service.New
// call_line 64，实参 ""——apiAddr 由路由注册链后续注入）。
func New(addr string) Repo {
	return &repo{apiAddr: addr}
}
