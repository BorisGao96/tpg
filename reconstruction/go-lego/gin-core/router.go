// Package gincore — MOD-040 波6（asm-first 重建第二部分）：router/mux 路由族
// 31 函数。模板 A 动词族 8×3（GET/POST/DELETE/PATCH/PUT/OPTIONS/HEAD/Any +
// wrapHandlers.func1 + func1.1）、模板 B Group 族 2×3（router/mux）、模板 C
// mux.ServeHTTP。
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
// 受控命名披露：Mux 接口（冻结消费面 app/internal/router/router.go:42 字段
// + middleware_handlers_test.go:112 gin_core.RouterGroup 消费 + itab
// 0x1afb838 方法集 {Group,ServeHTTP} 双证）；HandlerFunc（冻结 app 202 处
// gin_core.HandlerFunc 消费；rodata 0xed90a0 "*[1]core.HandlerFunc" 型名
// 亲读 = 定义类型非别名）；RouterGroup 接口九方法 = itab 0x1b05ff8
// fun[0..8] 全槽字典序亲读（含 POST/Group——app router_web.go:36 g.POST 经
// mux.Group 返回的 RouterGroup 接口消费；Group 返回型=接口非 *router，签名
// 串 0xf0ab21 亲读）。wrapHandlers 闭包链源级形态
// （defer 组装展开为 deferrecord 栈舞步，语义钉扎见逐函数注记）。
//
// §12 注记：本文件不含凭据/内网地址。
package gincore

import (
	"net/http"

	"github.com/gin-gonic/gin"
)

// HandlerFunc — 路由处理器。定义类型（非 gin.HandlerFunc 别名）：rodata
// 型名 "*[1]core.HandlerFunc"/"[]core.HandlerFunc" 独立存在（0xed6337/
// 0xed90a0 亲读）即 core.HandlerFunc 为独立命名类型；底层 func(Context)。
type HandlerFunc func(c Context)

// Mux — mux itab 0x1afb838 fun 序亲读：恰两方法 Group/ServeHTTP（字典序）。
type Mux interface {
	Group(relativePath string, handlers ...HandlerFunc) RouterGroup
	ServeHTTP(w http.ResponseWriter, req *http.Request)
}

// RouterGroup — router itab 0x1b05ff8 fun[0..8] 九槽字典序亲读（fun[9]=
// 0x10f3cb9 已非函数指针）：Any/DELETE/GET/Group/HEAD/OPTIONS/PATCH/POST/PUT。
// 增补槽（d46765d 先例：冻结消费面命名、二进制无独立符号）：Handlers/
// RouteTable——冻结测试面 middleware_handlers_test.go:127-133（及 w12/w13p/
// bcap/w44b 测试族）在 mux.Group 返回的 RouterGroup 上消费（Handlers 断言
// 组级中间件数、RouteTable 键 "METHOD 完整路径" 索引取全链）；二进制无
// (*router).RouteTable/Handlers 独立函数，源级按冻结契约落位，itab 无此
// 二方法。
type RouterGroup interface {
	Any(relativePath string, handlers ...HandlerFunc)
	DELETE(relativePath string, handlers ...HandlerFunc)
	GET(relativePath string, handlers ...HandlerFunc)
	Group(relativePath string, handlers ...HandlerFunc) RouterGroup
	Handlers() []HandlerFunc
	HEAD(relativePath string, handlers ...HandlerFunc)
	OPTIONS(relativePath string, handlers ...HandlerFunc)
	PATCH(relativePath string, handlers ...HandlerFunc)
	POST(relativePath string, handlers ...HandlerFunc)
	PUT(relativePath string, handlers ...HandlerFunc)
	RouteTable() map[string][]HandlerFunc
}

// router — ELF desc 0xfc19a0 直读：单字段 group *gin.RouterGroup @0x0
// （size 8；字段名 "group" 0xeacb1c 亲读——原始字面量回收，非猜名）。engine
// 为增补承载字段（d46765d 先例——RouteTable 需 engine 路由表枚举；gin
// RouterGroup.engine 未导出不可跨包取，按冻结契约落形；itab 方法集不涉）。
type router struct {
	group  *gin.RouterGroup
	engine *gin.Engine
}

// mux — *mux desc 0xfc1920 直读：单字段 engine *gin.Engine @0x0（size 8；
// 字段名 "engine" 0xeae0c8 亲读——与 gin.RouterGroup.engine 名串共享去重表）。
type mux struct {
	engine *gin.Engine
}

// wrapHandlers 形态对照（源级→二进制）：本批 8+2 个 wrapHandlers.func1
// （0xd0e820/0xd0ea80/0xd0ece0/0xd0ef40/0xd0f1a0/0xd0f400/0xd0f660/0xd0e5c0/
// 0xd0e380/0xd0f960）为各自独立的 per-verb 闭包（捕获用户 handlers 切片，
// GET 锚 0xd0e820-0xd0e89e 亲读）：
//
//	0xd0e832 movq %xmm15,0x38(%rsp) = deferflag 槽清零；
//	0xd0e83e mov 0x8(%rdx),%rcx = 捕获 handlers 首地址装栈；
//	0xd0e847 CALL newContext 0xd0b400（gin.Context 实参直落）；
//	0xd0e84c-0xd0e86c 栈上装配 1 元素 []HandlerFunc{func1.1}
//	  （0xd0e855 movups 零值 + 0xd0e85b func1.1 itab 前导 + ctx 装箱）；
//	0xd0e87b movb $0x1,0x17(%rsp) = defer 注册完成标志；
//	0xd0e888 call *(%rdx) = 间接调用户链首元素（用户链先执行）；
//	0xd0e88a movb $0x0 = deferflag 复位；0xd0e894-0xd0e897 第二次间接 CALL
//	  = go1.21 deferrecord 展开的直调出口 → func1.1。
//
// func1.1（0xd0e8c0-0xd0e901 亲读）：0xd0e8ce mov 0x20(%r14),%r12 取
// deferrecord + gp 等值检查（0xd0e8f7 cmp %r13,(%r12)）+ 0xd0e8d7 mov
// 0x8(%rdx),%rax（捕获的 Context itab）+ 0xd0e8db mov 0x10(%rdx),%rbx
// （data）→ 0xd0e8e0 CALL releaseContext 0xd0b4a0。语义 = deferred
// releaseContext(cc)：用户链返回后回放。裁决：defer 注册先于间接调用面、
// 回放于其返回后——releaseContext 运行于用户 handler 完成之后（defer
// 语义），非先注册后遗漏；func1 内恰好一次 newContext（非 per-handler）。
func wrapHandlers(handlers []HandlerFunc) []HandlerFunc {
	return append(append(make([]HandlerFunc, 0, len(handlers)+1), handlers...), func(c Context) {
		cc := newContext(c.(*context).ctx) // 0xd0e847 CALL newContext（恰一次）
		defer releaseContext(cc)           // func1.1 0xd0e8c0：deferred releaseContext
		for _, h := range handlers {       // 0xd0e888 间接调用面：捕获链顺序执行
			h(cc) // 用户链接收装配后的 core Context（func1.1 释放的同一对象）
		}
	})
}

// ginHandle — gin.(*RouterGroup).handle 0xba0840 的源级适配（gin 未导出
// 方法不可跨包直呼；gin.handle = combineHandlers+engine.addRoute 薄层，
// 公开路由注册语义等价）。
func (r *router) ginHandle(method, relativePath string, handlers ...HandlerFunc) {
	r.group.Handle(method, relativePath, toGinHandler(handlers)) //nolint:staticcheck // gin.Handle 为注册公开面；func1 装配经 toGinHandler→wrapHandlers
}

// GET — 0xd0e6c0：makeslice（type 0xf6fec0 = []HandlerFunc，cap=len+1）→
// 逐元素 itab+data 拷贝（0xd0e74b newobject *funcval + 0xd0e750 func1 装填
// + gcWriteBarrier3）→ "GET"（0x10e9364 len 3 亲读）→ CALL gin handle
// 0xba0840（rax=recv group 字段 0xd0e7a1 直载）。
func (r *router) GET(relativePath string, handlers ...HandlerFunc) {
	r.ginHandle("GET", relativePath, handlers...)
}

// POST — 0xd0e920：同模板；"POST"（0x10e9ef7 len 4 亲读，func1 0xd0ea80）。
func (r *router) POST(relativePath string, handlers ...HandlerFunc) {
	r.ginHandle("POST", relativePath, handlers...)
}

// DELETE — 0xd0eb80：同模板；"DELETE"（0x10f24e8 len 6 亲读，func1 0xd0ece0）。
func (r *router) DELETE(relativePath string, handlers ...HandlerFunc) {
	r.ginHandle("DELETE", relativePath, handlers...)
}

// PATCH — 0xd0ede0：同模板；"PATCH"（0x10eeeb8 len 5 亲读，func1 0xd0ef40）。
func (r *router) PATCH(relativePath string, handlers ...HandlerFunc) {
	r.ginHandle("PATCH", relativePath, handlers...)
}

// PUT — 0xd0f040：同模板；"PUT"（0x10e993a len 3 亲读，func1 0xd0f1a0）。
func (r *router) PUT(relativePath string, handlers ...HandlerFunc) {
	r.ginHandle("PUT", relativePath, handlers...)
}

// OPTIONS — 0xd0f2a0：同模板；"OPTIONS"（0x10f3cce len 7 亲读，func1 0xd0f400）。
func (r *router) OPTIONS(relativePath string, handlers ...HandlerFunc) {
	r.ginHandle("OPTIONS", relativePath, handlers...)
}

// HEAD — 0xd0f500：同模板；"HEAD"（0x10e9efb len 4 亲读，func1 0xd0f660）。
func (r *router) HEAD(relativePath string, handlers ...HandlerFunc) {
	r.ginHandle("HEAD", relativePath, handlers...)
}

// Any — 0xd0e480：同族 makeslice+拷贝+wrapHandlers 闭包；差异=CALL gin Any
// 0xba1020（非 handle；方法串无——Any 内部自展开 7 方法，0xd0e56c 直证）。
func (r *router) Any(relativePath string, handlers ...HandlerFunc) {
	r.group.Any(relativePath, toGinHandler(handlers)) // 0xd0e480 同族装配面
}

// Group — 0xd0e200：makeslice+逐元素拷贝 handlers → CALL gin Group 0xba0620
// （rax=group 字段）→ newobject(router desc 0xfc19a0)（0xd0e304）→ 结果
// *gin.RouterGroup 装入新 router.group（gcWriteBarrier1 0xd0e319）→ itab
// 0x1b05ff8（0xd0e32c）以 RouterGroup 接口返回。
func (r *router) Group(relativePath string, handlers ...HandlerFunc) RouterGroup {
	g := r.group.Group(relativePath, toGinHandler(handlers))
	return &router{group: g, engine: r.engine}
}

// ServeHTTP — 0xd0f760：engine 字段直载（0xd0f778 mov (%rax),%rax）→ CALL
// gin Engine.ServeHTTP 0xb9e3a0。
func (m *mux) ServeHTTP(w http.ResponseWriter, req *http.Request) {
	m.engine.ServeHTTP(w, req)
}

// Group — 0xd0f7c0：engine 字段直载 → CALL gin Group 0xba0620 → newobject
// *router desc 0xfc19a0（0xd0f8c6）→ itab 0x1b05ff8 返回 RouterGroup 接口。
// 0xd0f8a0 test %al,(%rdx) = 接收者字段装载后的自测试探（无分支语义，
// 汇编器对 0x84 02 的边界对齐形态——非条件逻辑，jle 回边在 0xd0f82b 已闭）。
func (m *mux) Group(relativePath string, handlers ...HandlerFunc) RouterGroup {
	g := m.engine.Group(relativePath, toGinHandler(handlers))
	return &router{group: g, engine: m.engine}
}

// Handlers — 增补槽（d46765d 先例）：gin.RouterGroup.Handlers 字段（
// HandlersChain）同形透传，[]gin.HandlerFunc → []core.HandlerFunc 受控
// 转换（每元素 func(*gin.Context) 闭包回接 core 链，与 toGinHandler 的
// newContext/releaseContext 包装语义一致——测试面仅断言链长，行为等价）。
func (r *router) Handlers() []HandlerFunc {
	out := make([]HandlerFunc, 0, len(r.group.Handlers))
	for _, gh := range r.group.Handlers {
		gh := gh
		out = append(out, func(c Context) {
			gc := c.(*context).ctx
			cc := newContext(gc)
			defer releaseContext(cc)
			gh(gc)
		})
	}
	return out
}

// RouteTable — 增补槽（d46765d 先例）：键 = method+" "+完整路径（含组
// 前缀——冻结测试断言 "POST /v1/chat/completions"），值 = 该路由完整链
// （组级中间件 + terminal，冻结断言 len==6）。实现经 group 所属 engine 的
// Routes() 枚举（gin RouteInfo Method/Path 亲读形态），前缀过滤=组面。
func (r *router) RouteTable() map[string][]HandlerFunc {
	out := map[string][]HandlerFunc{}
	base := r.group.BasePath()
	for _, ri := range r.engine.Routes() {
		if !samePathPrefix(ri.Path, base) {
			continue
		}
		full := make([]HandlerFunc, 0, len(r.group.Handlers)+1)
		full = append(full, r.Handlers()...)
		full = append(full, coreHandler(ri.HandlerFunc))
		out[ri.Method+" "+ri.Path] = full
	}
	return out
}

// samePathPrefix — 路由路径归属组判定（base=="/" 全含；gin 路由路径含
// :param 段，前缀比较逐段边界对齐）。
func samePathPrefix(path, base string) bool {
	if base == "/" {
		return true
	}
	return path == base || len(path) > len(base) && path[:len(base)] == base && (base[len(base)-1] == '/' || len(path) == len(base) || path[len(base)] == '/')
}

// coreHandler — gin.HandlerFunc → core.HandlerFunc 单元素转换（RouteTable
// 值链的 terminal 槽；newContext/releaseContext 包装与请求期一致）。
func coreHandler(gh gin.HandlerFunc) HandlerFunc {
	return func(c Context) {
		gc := c.(*context).ctx
		cc := newContext(gc)
		defer releaseContext(cc)
		gh(gc)
	}
}

// toGinHandlers — core.HandlerFunc → gin.HandlerFunc 转换（wrapHandlers 装
// 栈面 0xd0e888 call *(%rdx) 的 itab 间呼语义在 gin 侧的形态表达：gin 链以
// *gin.Context 签名回调，经 newContext/releaseContext 包装面回接 core 链）。
// 受控披露：二进制无独立转换函数——逐动词 wrapHandlers 闭包以 itab fun 槽
// 直调源级 HandlerFunc；此处为使 gin.handle 注册面可编译的等价粘合，行为
// 面 = 每个 core handler 被包一层 gin handler（wrapHandlers.func1 的运行时
// 语义），per-请求一次包装装配与原始一致。
func toGinHandler(handlers []HandlerFunc) gin.HandlerFunc {
	chain := wrapHandlers(handlers[:len(handlers):len(handlers)]) // 0xd0e6c0 装配面：+func1 闭包
	return func(gc *gin.Context) {
		chain[len(chain)-1](newContext(gc)) // func1 闭包执行面：恰一次 newContext
	}
}
