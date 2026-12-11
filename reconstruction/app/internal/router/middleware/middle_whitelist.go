// Reconstruction of app/internal/router/middleware — WhitelistForEvaluate 白名单核验
// （P07-B44 W12 波1：FUNC-0xe9f7a0/0xe9f820，asm-first；与 B42 whitelistBody 同构，
// 五处差异逐条 asm 实锚——见 middle_whitelist.go 报告差分表）。
//
// getter（26 指令）：闭包型 0xfd86e0 struct{F; m *middleware}，newobject@0xe9f7ba、
// func1 0xe9f7bf LEA rel32 自证、m 写 [fv+0x8]@0xe9f7e6（与 Whitelist getter 同构）。
//
// §12 注记：本文件不含凭据/内网地址。
package middleware

import (
	"strings"

	"app/internal/pkg/log"
	"app/internal/web/code"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// WhitelistForEvaluate — FUNC-0xe9f7a0（middle_whitelist.go:91；itab slot76）。
func (m *middleware) WhitelistForEvaluate() gin_core.HandlerFunc {
	return func(c gin_core.Context) { // 捕获 m（asm [fv+0x8] 直证）
		m.whitelistForEvaluateBody(c)
	}
}

// whitelistForEvaluateBody — FUNC-0xe9f820 体（middle_whitelist.go:92；492 指令）。
// evaluate 形态语义：核验不通过也不改 HTTP 状态码（恒 200 + 业务错误体）。
func (m *middleware) whitelistForEvaluateBody(c gin_core.Context) {
	auth := c.Header().Get("Authorization") // 13B@0x10fabe4（0xe9f871）
	if strings.HasPrefix(auth, "Bearer ") { // memequal 7B（0xe9f8a0）
		auth = auth[7:] // len-7 + ptr+7（0xe9f8c4-0xe9f8db）
	}
	c.Set("api-key", auth)                                // slot43@+0x170（0xe9f920）
	_, err, errCode := m.admManageApi.GetKeyInfo(c, auth) // fun[0]@+0x18（0xe9f95b）；keyInfo 成功路径不消费（裸 RET）
	if err != nil {                                       // JNZ 0xea0111
		writeJSONContentType(c)
		errRes := notStreamErrRes(errCode, code.Text(errCode))
		c.AbortWithStatusJSON(200, errRes) // 恒 200（0xc8 实锚）
		return
	}
	if errCode == 0 { // 裸 RET 放行——不落 org_id（与 Whitelist.func1 差异 #4）
		return
	}
	log.Error(c, "invalid api-key request", errCode) // 0xd1bea0@0xe9fa91（无 XFF 取证、无 trace 打点）
	bizCode := 1002                                  // default 0x3ea
	switch errCode {                                 // 0xe9faa0 起（cmp 0x7595/0x7597/0x7598=30101/30103/30104；0x7595 空支与 default 同落 0x3ea）
	case 30103:
		bizCode = 1006 // 0x3ee（0xe9fed0）
	case 30104:
		bizCode = 1004 // 0x3ec（0xe9fbb0）
	}
	writeJSONContentType(c)
	errRes := notStreamErrRes(bizCode, code.Text(bizCode))
	c.AbortWithStatusJSON(200, errRes) // 恒 200（0xe9fc3e/0xe9fdc6/0xe9ff5e/0xea00e6/0xea0281 五处实锚）
}
