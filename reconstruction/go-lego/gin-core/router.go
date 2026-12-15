// Package gincore — MOD-040 波6（asm-first 重建第二部分）：router/mux 路由族
// 31 函数。模板 A 动词族 8×3（GET/POST/DELETE/PATCH/PUT/OPTIONS/HEAD 七动词 +
// Any；各含 wrapHandlers.func1 + func1.1 回调闭包）、模板 B Group 族 2×3
// （router/mux 的 Group）、模板 C mux.ServeHTTP。
//
// 类型 ELF 直读（goresym Types + structType 亲读）：router = 单字段 group
// *gin.RouterGroup @0x0（desc 0xfc19a0，fields 0xfc1a00：name 0xeacb1c "group"、
// type 0x10a8220 ptr→gin.RouterGroup struct 56B 0x1042fe0 四字段
// Handlers/basePath/engine/root 亲读）；mux = 单字段 engine *gin.Engine @0x0
// （*mux desc 0xfc1920，fields 0xfc1980：name 0xeae0c8 "engine"、type
// 0x10c7560 ptr→gin.Engine struct 408B 0x10c26e0 28 字段亲读）。
// itab 双源：0x1b05ff8 go:itab.*router→RouterGroup（fun[0..8]=Any/DELETE/
// GET/Group/HEAD/OPTIONS/PATCH/POST/PUT 九槽字典序亲读，fun[9]=0x10f3cb9
// 已非函数指针——方法集恰 9）；0x1afb838 go:itab.*mux→Mux（fun[0]=Group
// 0xd0f7c0、fun[1]=ServeHTTP 0xd0f760 两方法亲读）。
//
// 装配面（0xd0e6c0 GET 锚，objdump 实操作数亲读）：make([]gin.HandlerFunc,
// len(handlers), len(handlers))——elem type 0xf6fec0=gin.HandlerFunc，0xd0e6f8
// mov rbx,rsi / 0xd0e6fb mov rcx,rbx ⇒ len=cap=len(handlers)（无 +1 元素）
// → 逐元素 i<len(handlers)（0xd0e721 循环界=[rsp+0x88]=handlers.len）：
// newobject funcval（0xd0e744 型 0xfd89e0）→ [0]=func1 0xd0e750、[8]=
// handlers[i] 捕获（0xd0e70e）→ out[i]=funcval（0xd0e712）→ 方法串（"GET"
// 0x10e9364 len 3 亲读）→ CALL gin (*RouterGroup).handle 0xba0840（0xd0e7c3；
// 接收者=group 字段 0xd0e7a1 直载）。
//
// 包装闭包（wrapHandlers.func1，每个 core HandlerFunc 各一枚：GET 锚 0xd0e820，
// 33 指令亲读）：gin 以 *gin.Context 实参调用（rax 直落）→ 0xd0e83e 取捕获
// handler → 0xd0e847 CALL newContext 0xd0b400（恰一次）→ 以返回的 Context
// （rax/rbx = itab/data）调用户 handler（0xd0e888 call rcx）→ 返回后
// deferrecord 回放 func1.1（0xd0e8c0 族；0xd0e897 直调出口）：0xd0e8d7/
// 0xd0e8db 取捕获 Context itab/data → 0xd0e8e0 CALL releaseContext 0xd0b4a0。
// ⇒ 每 handler 每次执行恰一对 newContext/releaseContext（per-handler 包装，
// 非整链共享一个 Context）。
//
// 受控命名披露：Mux 接口（冻结消费面 app/internal/router/router.go:42 字段 +
// middleware_handlers_test.go:112 gin_core.RouterGroup 消费 + itab 0x1afb838
// 方法集 {Group,ServeHTTP} 双证）；HandlerFunc（冻结 app 202 处 gin_core.
// HandlerFunc 消费；rodata 0xed90a0 "*[1]core.HandlerFunc" 型名亲读 = 定义
// 类型非别名）；RouterGroup 九方法 = itab 0x1b05ff8 fun[0..8] 全槽字典序亲读
// （含 POST/Group——app router_web.go:36 g.POST 经 mux.Group 返回的
// RouterGroup 接口消费；Group 返回型=接口非 *router，签名串 0xf0ab21 亲读）。
//
// 增补槽（d46765d 先例：冻结测试面契约，二进制无独立函数/接口）：
// RouterGroupExt 内嵌九方法 RouterGroup 并独立承载 Handlers()/RouteTable()
// 两增补槽（middleware_handlers_test.go:127-133、w12:57 消费）；Mux.Group
// 声明返回型取 RouterGroupExt（承载该消费面；二进制方法型串 0xf0ab21 为
// core.RouterGroup——受控偏差）；*router 同时实现两接口；router 结构增
// routes 承载字段（RouteTable 注册期链记录）。冻结测试
// middleware_handlers_test.go:112 的 `*gin_core.RouterGroup`（stub 时代指针
// 形态，接口类型不可解引用）同轮改为 `gin_core.RouterGroupExt`
// （S-20261215-010 披露，业主裁决）。
//
// §12 注记：本文件不含凭据/内网地址。
package gincore

import (
	"net/http"
	"path"

	"github.com/gin-gonic/gin"
)

// HandlerFunc — 路由处理器。定义类型（非 gin.HandlerFunc 别名）：rodata
// 型名 "*[1]core.HandlerFunc"/"[]core.HandlerFunc" 独立存在（0xed6337/
// 0xed90a0 亲读）即 core.HandlerFunc 为独立命名类型；底层 func(Context)。
type HandlerFunc func(c Context)

// Mux — mux itab 0x1afb838 fun 序亲读：恰两方法 Group/ServeHTTP（字典序）。
// Group 的声明返回型取 RouterGroupExt（增补接口，见 RouterGroupExt 注记）。
type Mux interface {
	Group(relativePath string, handlers ...HandlerFunc) RouterGroupExt
	ServeHTTP(w http.ResponseWriter, req *http.Request)
}

// RouterGroup — 原始接口面（router itab 0x1b05ff8 fun[0..8] 九槽字典序亲读，
// fun[9]=0x10f3cb9 已非函数指针）：Any/DELETE/GET/Group/HEAD/OPTIONS/PATCH/
// POST/PUT。严格九方法，不含任何增补槽。
type RouterGroup interface {
	Any(relativePath string, handlers ...HandlerFunc)
	DELETE(relativePath string, handlers ...HandlerFunc)
	GET(relativePath string, handlers ...HandlerFunc)
	Group(relativePath string, handlers ...HandlerFunc) RouterGroup
	HEAD(relativePath string, handlers ...HandlerFunc)
	OPTIONS(relativePath string, handlers ...HandlerFunc)
	PATCH(relativePath string, handlers ...HandlerFunc)
	POST(relativePath string, handlers ...HandlerFunc)
	PUT(relativePath string, handlers ...HandlerFunc)
}

// RouterGroupExt — 冻结测试消费面扩展接口（d46765d 先例：二进制无此接口，
// 九方法 itab 不因此变化）：内嵌九方法 RouterGroup + 两增补槽。
type RouterGroupExt interface {
	RouterGroup
	Handlers() []HandlerFunc
	RouteTable() map[string][]HandlerFunc
}

// router — ELF desc 0xfc19a0 直读：单字段 group *gin.RouterGroup @0x0
// （size 8；字段名 "group" 0xeacb1c 亲读——原始字面量回收，非猜名）。
// routes 为增补承载字段（d46765d 先例：RouteTable 注册期全链记录；二进制无
// 此字段）。
type router struct {
	group  *gin.RouterGroup
	routes map[string][]HandlerFunc
}

// mux — *mux desc 0xfc1920 直读：单字段 engine *gin.Engine @0x0（size 8；
// 字段名 "engine" 0xeae0c8 亲读——与 gin.RouterGroup.engine 名串共享去重表）。
type mux struct {
	engine *gin.Engine
}

// wrapHandlers — core HandlerFunc → gin.HandlerFunc 逐元素适配（0xd0e6c0
// 装配面亲读：out 长 = len(handlers)，每元素为 func1 闭包、捕获该 handler）。
// func1 每次调用：cc := newContext(gc)（0xd0e847 恰一次）→ h(cc)（0xd0e888）
// → defer releaseContext(cc)（func1.1 0xd0e8e0）。源级函数名由闭包符号
// (*router).<VERB>.wrapHandlers.func1 反推（wrapHandlers 内联进各动词）。
func wrapHandlers(handlers []HandlerFunc) []gin.HandlerFunc {
	wrapped := make([]gin.HandlerFunc, len(handlers))
	for i, h := range handlers {
		h := h
		wrapped[i] = func(gc *gin.Context) {
			cc := newContext(gc)
			defer releaseContext(cc)
			h(cc)
		}
	}
	return wrapped
}

// anyMethods — gin v1.10.0 RouterGroup.Any 展开法集（routergroup.go anyMethods
// 同序 9 方法：GET/POST/PUT/PATCH/HEAD/OPTIONS/DELETE/CONNECT/TRACE；gin.Any
// 0xba1020 内部循环注册——增补槽 RouteTable 记录用）。
var anyMethods = []string{
	http.MethodGet, http.MethodPost, http.MethodPut, http.MethodPatch,
	http.MethodHead, http.MethodOptions, http.MethodDelete, http.MethodConnect,
	http.MethodTrace,
}

// record — 增补槽承载（d46765d 先例；二进制无此步）：注册期记录
// method+" "+绝对路径 → 全链（组级链适配 + 本路由 handlers）。
func (r *router) record(method, relativePath string, handlers []HandlerFunc) {
	if r.routes == nil {
		r.routes = map[string][]HandlerFunc{}
	}
	full := make([]HandlerFunc, 0, len(r.group.Handlers)+len(handlers))
	full = append(full, r.Handlers()...)
	full = append(full, handlers...)
	r.routes[method+" "+joinPaths(r.group.BasePath(), relativePath)] = full
}

// joinPaths — gin v1.10.0 utils.go joinPaths 同形（RouteTable 绝对路径键）。
func joinPaths(absolutePath, relativePath string) string {
	if relativePath == "" {
		return absolutePath
	}
	finalPath := path.Join(absolutePath, relativePath)
	if relativePath[len(relativePath)-1] == '/' && finalPath[len(finalPath)-1] != '/' {
		return finalPath + "/"
	}
	return finalPath
}

// GET — 0xd0e6c0：逐 handler 装配 wrapHandlers（0xd0e6f1-0xd0e712）→ 方法串
// "GET"（0x10e9364 len 3 亲读）→ CALL gin (*RouterGroup).handle 0xba0840
// （0xd0e7c3；group 字段 0xd0e7a1 直载）。
func (r *router) GET(relativePath string, handlers ...HandlerFunc) {
	r.record("GET", relativePath, handlers)
	r.group.Handle("GET", relativePath, wrapHandlers(handlers)...)
}

// POST — 0xd0e920：同模板；"POST"（0x10e9ef7 len 4 亲读）。
func (r *router) POST(relativePath string, handlers ...HandlerFunc) {
	r.record("POST", relativePath, handlers)
	r.group.Handle("POST", relativePath, wrapHandlers(handlers)...)
}

// DELETE — 0xd0eb80：同模板；"DELETE"（0x10f24e8 len 6 亲读）。
func (r *router) DELETE(relativePath string, handlers ...HandlerFunc) {
	r.record("DELETE", relativePath, handlers)
	r.group.Handle("DELETE", relativePath, wrapHandlers(handlers)...)
}

// PATCH — 0xd0ede0：同模板；"PATCH"（0x10eeeb8 len 5 亲读）。
func (r *router) PATCH(relativePath string, handlers ...HandlerFunc) {
	r.record("PATCH", relativePath, handlers)
	r.group.Handle("PATCH", relativePath, wrapHandlers(handlers)...)
}

// PUT — 0xd0f040：同模板；"PUT"（0x10e993a len 3 亲读）。
func (r *router) PUT(relativePath string, handlers ...HandlerFunc) {
	r.record("PUT", relativePath, handlers)
	r.group.Handle("PUT", relativePath, wrapHandlers(handlers)...)
}

// OPTIONS — 0xd0f2a0：同模板；"OPTIONS"（0x10f3cce len 7 亲读）。
func (r *router) OPTIONS(relativePath string, handlers ...HandlerFunc) {
	r.record("OPTIONS", relativePath, handlers)
	r.group.Handle("OPTIONS", relativePath, wrapHandlers(handlers)...)
}

// HEAD — 0xd0f500：同模板；"HEAD"（0x10e9efb len 4 亲读）。
func (r *router) HEAD(relativePath string, handlers ...HandlerFunc) {
	r.record("HEAD", relativePath, handlers)
	r.group.Handle("HEAD", relativePath, wrapHandlers(handlers)...)
}

// Any — 0xd0e480：同族逐 handler 装配；差异=CALL gin (*RouterGroup).Any
// 0xba1020（非 handle；Any 内部按 anyMethods 9 方法展开——0xd0e56c 直证）。
func (r *router) Any(relativePath string, handlers ...HandlerFunc) {
	for _, m := range anyMethods {
		r.record(m, relativePath, handlers)
	}
	r.group.Any(relativePath, wrapHandlers(handlers)...)
}

// Group — 0xd0e200：逐 handler 装配 → CALL gin (*RouterGroup).Group 0xba0620
// （0xd0e2f3；group 字段直载）→ newobject router desc 0xfc19a0（0xd0e304）→
// *gin.RouterGroup 装入 router.group（0xd0e319/0xd0e326）→ itab 0x1b05ff8
// 返回 RouterGroup 接口。
func (r *router) Group(relativePath string, handlers ...HandlerFunc) RouterGroup {
	g := r.group.Group(relativePath, wrapHandlers(handlers)...)
	return &router{group: g, routes: map[string][]HandlerFunc{}}
}

// ServeHTTP — 0xd0f760：engine 字段直载（0xd0f778 mov (%rax),%rax）→ CALL
// gin (*Engine).ServeHTTP 0xb9e3a0。
func (m *mux) ServeHTTP(w http.ResponseWriter, req *http.Request) {
	m.engine.ServeHTTP(w, req)
}

// Group — 0xd0f7c0：engine 字段直载 → 逐 handler 装配 → CALL gin Group
// 0xba0620 → newobject *router desc 0xfc19a0 → itab 0x1b05ff8 返回
// RouterGroupExt 接口（增补声明，见文件头注）。
func (m *mux) Group(relativePath string, handlers ...HandlerFunc) RouterGroupExt {
	g := m.engine.Group(relativePath, wrapHandlers(handlers)...)
	return &router{group: g, routes: map[string][]HandlerFunc{}}
}

// Handlers — 增补槽（d46765d 先例）：本组 gin 级链（core handler 1:1 适配）
// 转回 []HandlerFunc；长度=len(r.group.Handlers)（冻结断言五 getter 组==5）。
func (r *router) Handlers() []HandlerFunc {
	out := make([]HandlerFunc, 0, len(r.group.Handlers))
	for _, gh := range r.group.Handlers {
		gh := gh
		out = append(out, func(c Context) { gh(c.(*context).ctx) })
	}
	return out
}

// RouteTable — 增补槽（d46765d 先例）：返回本 router 注册期记录的路由表
// （键=method+" "+绝对路径，值=全链；浅拷贝）。
func (r *router) RouteTable() map[string][]HandlerFunc {
	out := make(map[string][]HandlerFunc, len(r.routes))
	for k, v := range r.routes {
		out[k] = append([]HandlerFunc(nil), v...)
	}
	return out
}
