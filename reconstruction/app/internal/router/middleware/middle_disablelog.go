// Reconstruction of app/internal/router/middleware — DisableLog 装饰型中间件
// （P07-B44 W12 波1：FUNC-0xe44300/0xea2140，asm-first）。
//
// FUNC-0xe44300 getter（8B）：LEA RAX,[0x19bfc60]+RET（0xe44300/0xe44307）；ELF 实读
// 0x19bfc60={0xea2140}=func1 地址——静态 funcval 无捕获，源级以包级函数转 HandlerFunc
// 表达（middleware.go InitParam 先例同形）。
//
// FUNC-0xea2140 func1（20 指令）：单接口调用 Context itab slot61@+0x200（0xea2158
// MOV RCX,[RAX+0x200]/0xea2160 MOV RAX,RBX/0xea2163 CALL RCX 实锚；ART-P06-094 记
// slot61=disableTrace，源内非导出名——源级经导出名 DisableTrace 表达，chat_service
// 「zap.log→Info」先例同形；go-lego 替身模块增补槽声明见该包 context.go 注记）。
//
// §12 注记：本文件不含凭据/内网地址。
package middleware

import (
	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// disableLogHandler — FUNC-0xea2140 体（middle_disablelog.go:6）：为所在路由组声明性
// 关闭链路追踪。无 c.Set/无 abort（副作用矩阵全路径实证）。
func disableLogHandler(c gin_core.Context) {
	c.DisableTrace() // slot61 间接调用（0xea2163）
}

// DisableLog — FUNC-0xe44300（middle_disablelog.go:5；itab slot0，不在 chat 五链）。
func (m *middleware) DisableLog() gin_core.HandlerFunc {
	return disableLogHandler // 静态 funcval（asm 无捕获直证）
}
