// Reconstruction of app/internal/router/middleware — InitProxyParam 代理端点参数初始化
// （P07-B44 W12 波1：FUNC-0xe5b7e0/0xe5b8a0，asm-first；与 B42 交付的 initParamHandler
// 同文件族但独立函数——func1 捕获 pathModels map，闭包型 0xfd85e0=struct{F;X0 map}，
// 无 m 捕获 0xe5b83d LEA 直证）。
//
// getter（38 指令）：makemap_small 0x412de0@0xe5b7f2 + mapassign_faststr 0x417e60@
// 0xe5b812（键 "/v2/datasets/search" 19B@0x1101ec9 / 值 "360knowledge-search" 19B@
// 0x1101edc ELF 实读）+ newobject 闭包 + func1 地址 0xe5b849 LEA rel32 自证→写 [fv+0x8]。
//
// §12 注记：本文件不含凭据/内网地址。
package middleware

import (
	"strings"

	"github.com/google/uuid"
	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// InitProxyParam — FUNC-0xe5b7e0（middle_init_param.go:289；itab slot28，不在 chat 五链）。
func (m *middleware) InitProxyParam() gin_core.HandlerFunc {
	pathModels := map[string]string{ // 捕获 X0（闭包 [fv+0x8] 写直证）
		"/v2/datasets/search": "360knowledge-search",
	}
	return func(c gin_core.Context) { // func1=FUNC-0xe5b8a0
		initProxyParamBody(c, pathModels)
	}
}

// initProxyParamBody — FUNC-0xe5b8a0 体（middle_init_param.go:297；346 指令）。
// 恒放行初始化器（无 abort/无响应——单返回块全路径实证）。
func initProxyParamBody(c gin_core.Context, pathModels map[string]string) {
	h := c.Header()                    // slot19@+0xb0（0xe5b8cd）
	requestId := h.Get("X-Request-ID") // 12B@0x10f9d7d
	if requestId == "" {
		requestId = h.Get("TRACE-ID") // 8B@0x10f5697
		if requestId == "" {
			u, _ := uuid.NewUUID() // 0xdf2a40@0xe5b92e + encodeHex 0xdf2700（36 字符 hex 串形态）
			requestId = u.String()
		}
	}
	clientIp := c.ClientIP() // slot5@+0x40（0xe5b9a8）
	realIp := h.Get("X-Real-IP")
	reqH := c.Request().Header // slot37@+0x140（0xe5ba02）
	ip := realIp
	if ip == "" {
		ip = clientIp
	}
	reqH.Set("X-Real-IP", ip)
	reqH.Set("X-Request-ID", requestId)
	apiKey := h.Get("Authorization")                 // 13B@0x10fabe4
	if len(apiKey) >= 7 && apiKey[:7] == "Bearer " { // memequal "Bearer "（0xe5bc29 段）
		apiKey = apiKey[7:]
	}
	c.Set("api-key", apiKey) // slot43@+0x170（键 7B@0x10f3ce3）
	path := c.Request().URL.Path
	if strings.HasSuffix(path, "/") { // 尾斜杠归一
		path = path[:len(path)-1]
	}
	model, ok := pathModels[path] // mapaccess2_faststr（捕获 map）
	if !ok {
		model = c.Request().URL.Query().Get("ref_prom") // 8B@0x10f5677
		if model == "" {
			model = reqH.Get("Ref-Prom") // 8B@0x10f567f 头回退
		}
	}
	if path == "/v1/allsearch" { // 13B 逐字比较（0x736c6c612f31762f/0x63726165/'h'，0xe5bdab 实锚）
		model = c.Request().URL.Query().Get("plan") // 4B；覆盖前值
	}
	if model != "" {
		c.Set("model", model)       // 与 B6 checkApikeyLimitForProxies 同键上下游闭环
		reqH.Set("Ref-Prom", model) // 回写请求头供代理透传（0xe5be83 段 mapassign）
	}
}
