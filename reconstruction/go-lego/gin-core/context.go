// Package gincore — MOD-040 波5（S-20261215-007）asm-first 重建第一部分：
// context 族 75 函数（60 Context 接口方法 + 9 未导出 + newContext/
// releaseContext + midParse + 2 SetLogger*.Fields.func1 闭包）。包名 gincore
// = 受控命名（目录 gin-core 非合法标识符；消费面锚点=已冻结 app 117 处
// gin_core import）。context 结构 = ELF desc 0xfc18a0 直读（单字段
// ctx *gin.Context @0x0，size 8——方法经 c.ctx.<gin method> 直呼，gin
// v1.10.0 DEP-013 上游模块提供底层）；Context 接口 = itab 0x1b13918 fun 序
// 60 导出方法字典序亲读。数据键 15 个全串亲读：_body_/_trace_/_alias_/
// _payload_/_graph_payload_/_user_id_/_user_name_/_request_id_/_logger_/
// _inner_ip_/_debug_val/_debug_info/_client_ip_/_abort_error_/__md（midParse
// cookie 键 __guid=Guid 直读、QiHooGUID=cookie 名）。contextPool = sync.Pool
// 全局 0x2241818。受控命名披露：QihooUser 返回型（quc/entity.UserInfo 值
// 拷贝——asm duffcopy 0x100 字节亲读）、DebugOutput/GetDebugOutput 载荷
// （[][]interface{} desc 0xf28b20 亲读）、Fields.func1 闭包（zap 构造器
// 内联展开形态）。
package gincore

import (
	stdctx "context"
	"mime/multipart"
	"net/http"
	"net/url"
	"sync"

	"github.com/gin-gonic/gin"
	"go.uber.org/zap"

	"v.src.corp.qihoo.net/soweb/go-lego/pkg/trace"
	ent "v.src.corp.qihoo.net/soweb/go-lego/quc/entity"
)

// context — ELF structType 0xfc18a0 直读：单字段 ctx *gin.Context @0x0。
type context struct {
	ctx *gin.Context
}

// contextPool — 全局 0x2241818（newContext/releaseContext 消费；Get 后
// 类型断言 *context 精确匹配——panicdottypeE 形态亲读）。
var contextPool sync.Pool

// Context — 接口 = itab 0x1b13918 fun[0..59] 60 导出方法字典序亲读。
type Context interface {
	AbortWithError(code int, obj any, err error) bool
	AbortWithStatus(code int)
	AbortWithStatusJSON(code int, obj any)
	Alias() string
	AsciiJSON(code int, obj any)
	ClientIP() string
	Cookie(name string) (string, error)
	Copy() Context
	Data(code int, contentType string, data []byte)
	DisableTrace()
	TraceDisabled() bool
	DebugOutput(a, b string)
	DebugVal() string
	FormFile(name string) (*multipart.FileHeader, error)
	Get(key string) (any, bool)
	GetDebugOutput() [][]any
	GetHeader(key string) string
	GetQihooQid() string
	GetQihooUser() ent.UserInfo
	Guid() string
	HTML(code int, name string, obj any)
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
	PostForm(key string) (string, bool)
	PureJSON(code int, obj any)
	QiHooGUID() string
	RawData() ([]byte, bool)
	Redirect(code int, location string)
	Request() *http.Request
	RequestContext() stdctx.Context
	RequestID() string
	RequestInputParams() url.Values
	RequestPostFormParams() url.Values
	ResponseWriter() http.ResponseWriter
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
	String(code int, format string, values ...any)
	Trace() trace.T
	URI() string
	UserID() int64
	UserName() string
}
