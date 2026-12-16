// Package gincore — MOD-040 波5（S-20261215-007）asm-first 重建第一部分：
// context 族 79 函数（73 Context 接口方法 + 4 死方法 panic 桩 + newContext/
// releaseContext + midParse + 2 SetLogger*.Fields.func1 闭包）。包名 gincore
// = 受控命名（目录 gin-core 非合法标识符；消费面锚点=已冻结 app 117 处
// gin_core import）。context 结构 = ELF desc 0xfc18a0 直读（单字段
// ctx *gin.Context @0x0，size 8——方法经 c.ctx.<gin method> 直呼，gin
// v1.10.0 DEP-013 上游模块提供底层）；Context 接口 = itab 0x1b13918 fun
// [0..72] 73 方法字典序亲读（60 导出 + 13 未导出；f64/f69/f71/f72 =
// runtime.unreachableMethod 死槽，setAlias/setQihooUser/setUserID/
// setUserName）。W7 签名回正（goresym Interfaces 0x10bd740 全文 + 逐函数
// asm 亲读，9 处）：AbortWithError 单参 errno.Error 无返回、Copy *context、
// DebugOutput 变参、HTML 无 code、PostForm 单返回、RawData 单返回、String
// 单 any 非变参、ResponseWriter gin.ResponseWriter、接口补 13 未导出方法
// （Copy *context + 未导出方法声明 = 外部包不可实现该接口，二进制事实如实
// 保留）；RequestContext StdContext W7-B 已正；DisableTrace/TraceDisabled
// = w12 增补槽（二进制无此二槽，冻结消费面契约，受控偏差在册）。数据键 15 个全串亲读：_body_/_trace_/_alias_/
// _payload_/_graph_payload_/_user_id_/_user_name_/_request_id_/_logger_/
// _inner_ip_/_debug_val/_debug_info/_client_ip_/_abort_error_/__md（midParse
// cookie 键 __guid=Guid 直读、QiHooGUID=cookie 名）。contextPool = *sync.Pool
// 全局 0x2241818（.data 字面量 0x2249d40，New@+0x20=&funcval{0xd0b3c0}
// glob..func1 = func() any { return &context{} }；W7 证据更正）。受控命名披露：QihooUser 返回型（quc/entity.UserInfo 值
// 拷贝——asm duffcopy 0x100 字节亲读）、DebugOutput/GetDebugOutput 载荷
// （[][]interface{} desc 0xf28b20 亲读）、Fields.func1 闭包（zap 构造器
// 内联展开形态）。
package gincore

import (
	"mime/multipart"
	"net/http"
	"net/url"
	"sync"

	"github.com/gin-gonic/gin"
	"go.uber.org/zap"

	"v.src.corp.qihoo.net/soweb/go-lego/pkg/errno"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/trace"
	ent "v.src.corp.qihoo.net/soweb/go-lego/quc/entity"
)

// context — ELF structType 0xfc18a0 直读：单字段 ctx *gin.Context @0x0。
type context struct {
	ctx *gin.Context
}

// contextPool — 全局 0x2241818 = *sync.Pool 指针（.data 字面量 0x2249d40；
// New@+0x20=&funcval{0xd0b3c0} glob..func1 = func() any { return &context{} }；
// newContext/releaseContext 消费；Get 后类型断言 *context 精确匹配——
// panicdottypeE 形态亲读）。
var contextPool = &sync.Pool{New: func() any { return &context{} }}

// Context — 接口 = itab 0x1b13918 fun[0..72] 73 方法字典序亲读（60 导出 +
// 13 未导出；f64/f69/f71/f72 = runtime.unreachableMethod 死槽）。签名 =
// goresym Interfaces 0x10bd740 全文亲读 + 逐函数 asm 复核（W7 回正）。
type Context interface {
	AbortWithError(e errno.Error)
	AbortWithStatus(code int)
	AbortWithStatusJSON(code int, obj any)
	Alias() string
	AsciiJSON(code int, obj any)
	ClientIP() string
	Cookie(name string) (string, error)
	Copy() *context
	Data(code int, contentType string, data []byte)
	DisableTrace()
	TraceDisabled() bool
	DebugOutput(a string, args ...any)
	DebugVal() string
	FormFile(name string) (*multipart.FileHeader, error)
	Get(key string) (any, bool)
	GetDebugOutput() [][]any
	GetHeader(key string) string
	GetQihooQid() string
	GetQihooUser() ent.UserInfo
	Guid() string
	HTML(name string, obj any)
	Header() http.Header
	Host() string
	IsDebug() bool
	IsInner() bool
	JSON(code int, obj any)
	JSONP(code int, obj any)
	Logger() *zap.Logger
	Method() string
	Mid() string
	Next()
	Param(key string) string
	Path() string
	Payload(value any)
	PostForm(key string) string
	PureJSON(code int, obj any)
	QiHooGUID() string
	RawData() []byte
	Redirect(code int, location string)
	Request() *http.Request
	RequestContext() StdContext
	RequestID() string
	RequestInputParams() url.Values
	RequestPostFormParams() url.Values
	ResponseWriter() gin.ResponseWriter
	Set(key string, value any)
	SetCookie(name, value string, maxAge int, path, domain string, secure, httpOnly bool)
	SetHeader(key, value string)
	SetLoggerRequestID(requestID string)
	SetLoggerTraceID(traceID string)
	SetRequestID(requestID string)
	ShouldBindForm(obj any) error
	ShouldBindJSON(obj any) error
	ShouldBindPostForm(obj any) error
	ShouldBindQuery(obj any) error
	ShouldBindURI(obj any) error
	Status(code int)
	String(code int, format string, value any)
	Trace() trace.T
	URI() string
	UserID() int64
	UserName() string
	abortError() errno.Error
	disableTrace()
	getPayload() any
	init()
	setAlias(alias string)
	setClientIP(ip string)
	setDebugVal(s string)
	setIsInner(b bool)
	setLogger(l *zap.Logger)
	setQihooUser(u ent.UserInfo)
	setTrace(t trace.T)
	setUserID(id int64)
	setUserName(name string)
}
