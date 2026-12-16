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
// middleware_handlers_test.go:112 gin_core.Mux 消费（:122 mux.Group 返回
// RouterGroup 静态型）+ itab 0x1afb838 方法集 {Group,ServeHTTP} 双证）；HandlerFunc（冻结 app 202 处 gin_core.
// HandlerFunc 消费；rodata 0xed90a0 "*[1]core.HandlerFunc" 型名亲读 = 定义
// 类型非别名）；RouterGroup 九方法 = itab 0x1b05ff8 fun[0..8] 全槽字典序亲读
// （含 POST/Group——app router_web.go:36 g.POST 经 mux.Group 返回的
// RouterGroup 接口消费；Group 返回型=接口非 *router，签名串 0xf0ab21 亲读）。
//
// 增补槽（d46765d 先例：冻结测试面契约，二进制无独立函数/接口）：
// RouterGroupExt 为独立扩展接口（内嵌九方法 RouterGroup + Handlers/RouteTable
// 两增补槽；不入 itab——0x1b05ff8 九槽不因此变化）。Mux.Group 声明返回型=
// RouterGroup（与二进制方法型串 0xf0ab21 core.RouterGroup 精确一致——受控
// 偏差撤销，S-20261215-011 外审 R4H 第 1 项）；router 结构恢复 ELF desc
// 0xfc19a0 单字段形态（size 8B、group @0x0——R4H 第 2 项），注册期路由记录
// 移辅助存储 routeRecords（包级 sync.Map，键=*gin.RouterGroup 与本 router
// 1:1、SetFinalizer 随 *router 不可达删除条目、内层 mu 并发锁）。嵌套 Group
// 的扩展能力传递不改原始 Group 签名（仍返回 RouterGroup 静态型）——扩展槽
// 经 AsExt 适配器取回（R4H 第 3 项）；冻结测试消费点经 gin_core.AsExt 显式
// 断言（middleware_handlers_test.go:122-139 与 middleware_w12_test.go:51-61
// 消费点适配，0226 v7/0237 v5）。
//
// §12 注记：本文件不含凭据/内网地址。
package gincore

import (
	"net/http"
	"path"
	"runtime"
	"sync"

	"github.com/gin-gonic/gin"
)

// HandlerFunc — 路由处理器。定义类型（非 gin.HandlerFunc 别名）：rodata
// 型名 "*[1]core.HandlerFunc"/"[]core.HandlerFunc" 独立存在（0xed6337/
// 0xed90a0 亲读）即 core.HandlerFunc 为独立命名类型；底层 func(Context)。
type HandlerFunc func(c Context)

// Mux — mux itab 0x1afb838 fun 序亲读：恰两方法 Group/ServeHTTP（字典序）。
// Group 声明返回型=RouterGroup（签名串 0xf0ab21 core.RouterGroup 亲读精确
// 一致，见文件头注）。
type Mux interface {
	Group(relativePath string, handlers ...HandlerFunc) RouterGroup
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
// 不入 itab——0x1b05ff8 九槽不因此变化）：内嵌九方法 RouterGroup + 两增补槽。
type RouterGroupExt interface {
	RouterGroup
	Handlers() []HandlerFunc
	RouteTable() map[string][]HandlerFunc
}

// AsExt — 增补适配器（d46765d 先例；二进制无此函数）：RouterGroup 接口值 →
// RouterGroupExt 扩展承载。九方法 Group 原始签名不变的扩展能力传递面——
// 嵌套 Group 返回 RouterGroup 静态型，扩展槽经本适配层取回（外审 R4H 第 3 项）。
func AsExt(g RouterGroup) (RouterGroupExt, bool) {
	e, ok := g.(RouterGroupExt)
	return e, ok
}

// router — ELF desc 0xfc19a0 直读：单字段 group *gin.RouterGroup @0x0
// （size 8；字段名 "group" 0xeacb1c 亲读——原始字面量回收，非猜名）。恢复
// 单字段形态（R4H 第 2 项）；路由记录不入结构体，由 routeRecords 辅助存储
// 承载（见下注）。
type router struct {
	group *gin.RouterGroup
}

// routeRecords — 增补承载存储（d46765d 先例；二进制无此存储）：键=
// *gin.RouterGroup（与本 router 1:1——每 router 的 group 由 gin Group() 新建
// 不共享），值=注册期路由记录。外层 sync.Map 并发安全，内层 mu 保护写读。
// 生命周期：SetFinalizer 随 *router 不可达删除条目——键不持 *router（持 gin
// group），router 可达性不被记录延长，辅助记录不泄漏（外审 R4H 第 2 项）。
var routeRecords sync.Map // map[*gin.RouterGroup]*routerRoutes

type routerRoutes struct {
	mu     sync.Mutex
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
// method+" "+绝对路径 → 全链（组级链适配 + 本路由 handlers），入辅助存储
// routeRecords（键=r.group；首记时挂 SetFinalizer 生命周期，见存储注）。
func (r *router) record(method, relativePath string, handlers []HandlerFunc) {
	v, loaded := routeRecords.LoadOrStore(r.group, &routerRoutes{routes: map[string][]HandlerFunc{}})
	rec := v.(*routerRoutes)
	if !loaded {
		runtime.SetFinalizer(r, func(rr *router) { routeRecords.Delete(rr.group) })
	}
	rec.mu.Lock()
	defer rec.mu.Unlock()
	full := make([]HandlerFunc, 0, len(r.group.Handlers)+len(handlers))
	full = append(full, r.Handlers()...)
	full = append(full, handlers...)
	rec.routes[method+" "+joinPaths(r.group.BasePath(), relativePath)] = full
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
	r.group.Handle("GET", relativePath, wrapHandlers(handlers)...)
	r.record("GET", relativePath, handlers)
}

// POST — 0xd0e920：同模板；"POST"（0x10e9ef7 len 4 亲读）。
func (r *router) POST(relativePath string, handlers ...HandlerFunc) {
	r.group.Handle("POST", relativePath, wrapHandlers(handlers)...)
	r.record("POST", relativePath, handlers)
}

// DELETE — 0xd0eb80：同模板；"DELETE"（0x10f24e8 len 6 亲读）。
func (r *router) DELETE(relativePath string, handlers ...HandlerFunc) {
	r.group.Handle("DELETE", relativePath, wrapHandlers(handlers)...)
	r.record("DELETE", relativePath, handlers)
}

// PATCH — 0xd0ede0：同模板；"PATCH"（0x10eeeb8 len 5 亲读）。
func (r *router) PATCH(relativePath string, handlers ...HandlerFunc) {
	r.group.Handle("PATCH", relativePath, wrapHandlers(handlers)...)
	r.record("PATCH", relativePath, handlers)
}

// PUT — 0xd0f040：同模板；"PUT"（0x10e993a len 3 亲读）。
func (r *router) PUT(relativePath string, handlers ...HandlerFunc) {
	r.group.Handle("PUT", relativePath, wrapHandlers(handlers)...)
	r.record("PUT", relativePath, handlers)
}

// OPTIONS — 0xd0f2a0：同模板；"OPTIONS"（0x10f3cce len 7 亲读）。
func (r *router) OPTIONS(relativePath string, handlers ...HandlerFunc) {
	r.group.Handle("OPTIONS", relativePath, wrapHandlers(handlers)...)
	r.record("OPTIONS", relativePath, handlers)
}

// HEAD — 0xd0f500：同模板；"HEAD"（0x10e9efb len 4 亲读）。
func (r *router) HEAD(relativePath string, handlers ...HandlerFunc) {
	r.group.Handle("HEAD", relativePath, wrapHandlers(handlers)...)
	r.record("HEAD", relativePath, handlers)
}

// Any — 0xd0e480：同族逐 handler 装配。受控偏差（S-20261216-002）：gin.Any
// 0xba1020 调用展开为 anyMethods 同序逐方法 Handle 0xba0840 + record——gin
// v1.10.0 routergroup.go Any 即该循环（行为等价；部分失败时 RouteTable 与
// gin 树逐方法一致）。
func (r *router) Any(relativePath string, handlers ...HandlerFunc) {
	wrapped := wrapHandlers(handlers)
	for _, m := range anyMethods {
		r.group.Handle(m, relativePath, wrapped...)
		r.record(m, relativePath, handlers)
	}
}

// Group — 0xd0e200：逐 handler 装配 → CALL gin (*RouterGroup).Group 0xba0620
// （0xd0e2f3；group 字段直载）→ newobject router desc 0xfc19a0（0xd0e304）→
// *gin.RouterGroup 装入 router.group（0xd0e319/0xd0e326）→ itab 0x1b05ff8
// 返回 RouterGroup 接口。
func (r *router) Group(relativePath string, handlers ...HandlerFunc) RouterGroup {
	g := r.group.Group(relativePath, wrapHandlers(handlers)...)
	return &router{group: g}
}

// ServeHTTP — 0xd0f760：engine 字段直载（0xd0f778 mov (%rax),%rax）→ CALL
// gin (*Engine).ServeHTTP 0xb9e3a0。
func (m *mux) ServeHTTP(w http.ResponseWriter, req *http.Request) {
	m.engine.ServeHTTP(w, req)
}

// Group — 0xd0f7c0：engine 字段直载 → 逐 handler 装配 → CALL gin Group
// 0xba0620 → newobject *router desc 0xfc19a0 → itab 0x1b05ff8 返回
// RouterGroup 接口（签名串 0xf0ab21 精确一致，见文件头注）。
func (m *mux) Group(relativePath string, handlers ...HandlerFunc) RouterGroup {
	g := m.engine.Group(relativePath, wrapHandlers(handlers)...)
	return &router{group: g}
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
// （键=method+" "+绝对路径，值=全链；浅拷贝；读辅助存储 routeRecords——
// 无记录时返回非 nil 空表，与 v2 结构体字段形态观测一致）。
func (r *router) RouteTable() map[string][]HandlerFunc {
	out := make(map[string][]HandlerFunc)
	if v, ok := routeRecords.Load(r.group); ok {
		rec := v.(*routerRoutes)
		rec.mu.Lock()
		for k, chain := range rec.routes {
			out[k] = append([]HandlerFunc(nil), chain...)
		}
		rec.mu.Unlock()
	}
	return out
}
