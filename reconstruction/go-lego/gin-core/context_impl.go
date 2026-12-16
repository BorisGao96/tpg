// MOD-040 波5（S-20261215-007）asm-first 重建：context 方法实现（1/2）。
// 全部方法 = c.ctx.<gin method> 直呼或数据键存取；逐函数 asm 形态见注记。
// 数据键常量 ELF 亲读（0x10f2560/0x10f3cff/0x10f3d06/0x10f69c5/0x10fce79/
// 0x10f69ce/0x10f8d4d/0x10f9ddd/0x10f56c7/0x10f7d0e/0x10f7d18/0x10f8d42/
// 0x10f8d58/0x10faf8c/0x10ff5ff/0x10f69d7/0x10f2566）。
package gincore

import (
	"bytes"
	stdctx "context"
	"io"
	"mime/multipart"
	"net/http"
	"net/url"
	"strconv"
	"strings"

	"github.com/gin-gonic/gin"
	"github.com/gin-gonic/gin/binding"
	"github.com/gin-gonic/gin/render"
	"go.uber.org/zap"

	"v.src.corp.qihoo.net/soweb/go-lego/pkg/errno"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/trace"
	ent "v.src.corp.qihoo.net/soweb/go-lego/quc/entity"
)

// 数据键（ELF 逐串亲读；受控命名=原始字面量回收）。
const (
	keyBody      = "_body_"            // 0x10f2560 6B（init 存 []byte / RawData 取）
	keyTrace     = "_trace_"           // 0x10f3cff 7B（trace.T / nil=禁用哨兵）
	keyAlias     = "_alias_"           // 0x10f3d06 7B
	keyPayload   = "_payload_"         // 0x10f69c5 9B
	keyGraph     = "_graph_payload_"   // 0x10fce79 15B
	keyUserID    = "_user_id_"         // 0x10f69ce 9B
	keyUserName  = "_user_name_"       // 0x10f8d4d 11B
	keyRequestID = "_request_id_"      // 0x10f9ddd 12B
	keyLogger    = "_logger_"          // 0x10f56c7 8B
	keyInnerIP   = "_inner_ip_"        // 0x10f7d0e 10B
	keyDebugVal  = "_debug_val"        // 0x10f7d18 10B
	keyDebugInfo = "_debug_info"       // 0x10f8d42 11B
	keyClientIP  = "_client_ip_"       // 0x10f8d58 11B
	keyAbortErr  = "_abort_error_"     // 0x10faf8c 13B
	keyQihooUser = "_qihoo_user_info_" // 0x10ff5ff 17B
	cookieGUID   = "QiHooGUID"         // 0x10f69d7 9B（cookie 名）
	cookieGUID2  = "__guid"            // 0x10f2566 6B
	cookieMD     = "__md"              // midParse 输入（Mid）
)

// newContext — 0xd0b400：contextPool.Get → 类型断言 *context（panicdottypeE
// 形态）→ c.ctx = c（gin.Context 实参直落）→ itab *context→Context 返回。
func newContext(c *gin.Context) Context {
	ctx := contextPool.Get().(*context)
	ctx.ctx = c
	return ctx
}

// releaseContext — 0xd0b4a0：接口断言回 *context（panicdottypeI 形态）→
// c.ctx = nil → contextPool.Put。
func releaseContext(c Context) {
	ctx := c.(*context)
	ctx.ctx = nil
	contextPool.Put(ctx)
}

// init — 0xd0b540：body = GetRawData()（err→gopanic）→ Set("_body_", body)
// → bytes.Buffer 装配（io.Reader 断言：*bytes.Buffer → nopCloserWriterTo /
// 否则 nopCloser——io.NopCloser 内联双形态）→ c.ctx.Request.Body = ...
// → Set("_debug_info", [][]any(nil))（zerobase 空切片）。
func (c *context) init() {
	body, err := c.ctx.GetRawData()
	if err != nil {
		panic(err)
	}
	c.ctx.Set(keyBody, body)
	var reader io.Reader = bytes.NewBuffer(body)
	var rc io.ReadCloser
	if _, ok := reader.(io.WriterTo); ok {
		rc = io.NopCloser(reader.(io.Reader)) // nopCloserWriterTo 形态（io.NopCloser 泛化）
	} else {
		rc = io.NopCloser(reader)
	}
	c.ctx.Request.Body = rc
	c.ctx.Set(keyDebugInfo, [][]any(nil))
}

// Next — 0xd0e120：gin 链推进（index@0x68 递增 + handlers@0x50 间呼循环）。
func (c *context) Next() { c.ctx.Next() }

// Param — 0xd0b720：gin.Params（0x38/0x40）手动遍历（len+memequal）。
func (c *context) Param(key string) string {
	for _, p := range c.ctx.Params {
		if p.Key == key {
			return p.Value
		}
	}
	return ""
}

// ShouldBind* — 0xd0b800/0xd0b880/0xd0b900/0xd0b980/0xd0ba20：ShouldBindWith
// (binding.Query/FormPost/Form/JSON/URI) 直呼形态（convI2I 亲读）。
func (c *context) ShouldBindQuery(obj any) error { return c.ctx.ShouldBindWith(obj, binding.Query) }
func (c *context) ShouldBindPostForm(obj any) error {
	return c.ctx.ShouldBindWith(obj, binding.FormPost)
}
func (c *context) ShouldBindForm(obj any) error { return c.ctx.ShouldBindWith(obj, binding.Form) }
func (c *context) ShouldBindJSON(obj any) error { return c.ctx.ShouldBindWith(obj, binding.JSON) }
func (c *context) ShouldBindURI(obj any) error  { return c.ctx.ShouldBindUri(obj) }

// PostForm — 0xd0ba80：GetPostForm 直转（ok 位丢弃，单 string 返回——
// 返回面寄存器 rcx 弃置亲读）。
func (c *context) PostForm(key string) string {
	v, _ := c.ctx.GetPostForm(key)
	return v
}

// FormFile — 0xd0bae0：FormFile 直呼。
func (c *context) FormFile(name string) (*multipart.FileHeader, error) {
	return c.ctx.FormFile(name)
}

// Get/Set — 0xd0bc80/0xd0bc00：gin Get/Set 直呼。
func (c *context) Get(key string) (any, bool) { return c.ctx.Get(key) }
func (c *context) Set(key string, value any)  { c.ctx.Set(key, value) }

// Trace — 0xd0bce0：Get("_trace_") 非 nil → assertE2I trace.T 返回；否则 nil。
func (c *context) Trace() trace.T {
	v, ok := c.ctx.Get(keyTrace)
	if !ok || v == nil {
		return nil
	}
	return v.(trace.T)
}

// setTrace — 0xd0bd60：入参 nil 早退；否则 o.file（trace 指针装载）→
// Set("_trace_", t)。
func (c *context) setTrace(t trace.T) {
	if t == nil {
		return
	}
	c.ctx.Set(keyTrace, t)
}

// DisableTrace — 冻结 app 面消费名（middle_disablelog 0xea2163 slot61 间接
// 调用，d46765d 增补槽批注）：disableTrace 的导出别名（接口含此槽——itab
// fun[61] 无此导出名，源级经导出名表达，受控披露）。
func (c *context) DisableTrace() { c.disableTrace() }

// TraceDisabled — 冻结 app 测试面断言槽（middleware_w12_test 接口断言消费）：
// _trace_ 键存在且值为 nil 哨兵（disableTrace 已调用）。
func (c *context) TraceDisabled() bool {
	v, ok := c.ctx.Get(keyTrace)
	return ok && v == nil
}

// disableTrace — 0xd0bee0：Set("_trace_", nil)（禁用哨兵）。
func (c *context) disableTrace() { c.ctx.Set(keyTrace, nil) }

// RequestID — 0xd0bde0：Get("_request_id_") 非 nil → string 断言返回。
func (c *context) RequestID() string {
	if v, ok := c.ctx.Get(keyRequestID); ok && v != nil {
		return v.(string)
	}
	return ""
}

// SetRequestID — 0xd0be60：convTstring 装箱 → Set("_request_id_", id)。
func (c *context) SetRequestID(id string) { c.ctx.Set(keyRequestID, id) }

// Logger — 0xd0bf20：Get("_logger_") 类型断言 *zap.Logger 返回（失配
// panicdottypeE；未命中 nil）。
func (c *context) Logger() *zap.Logger {
	v, ok := c.ctx.Get(keyLogger)
	if !ok {
		return nil
	}
	return v.(*zap.Logger)
}

// setLogger — 0xd0c3e0：Set("_logger_", l)（desc *zap.Logger 装配）。
func (c *context) setLogger(l *zap.Logger) { c.ctx.Set(keyLogger, l) }

// SetLoggerRequestID — 0xd0bfa0：Get("_logger_") 断言 *zap.Logger（失配
// panicdottypeE；未命中→零 Logger 路径，两路汇合 0xd0bfef 无 nil 早退）→
// zap.String("request_id",id)（Type=15 StringType 亲读）→ WithOptions
// （func1=core.With 闭包形态；nil 接收方在 zap clone 解引用 panic——原始
// 收敛路径）→ Set("_logger_", 更新后 logger)。
func (c *context) SetLoggerRequestID(requestID string) {
	log, ok := c.ctx.Get(keyLogger)
	var l *zap.Logger
	if ok {
		l = log.(*zap.Logger)
	}
	l = l.With(zap.String("request_id", requestID))
	c.ctx.Set(keyLogger, l)
}

// SetLoggerTraceID — 0xd0c1c0：同族（键 "trace_id" 0x10f5687 8B 亲读）。
func (c *context) SetLoggerTraceID(traceID string) {
	log, ok := c.ctx.Get(keyLogger)
	var l *zap.Logger
	if ok {
		l = log.(*zap.Logger)
	}
	l = l.With(zap.String("trace_id", traceID))
	c.ctx.Set(keyLogger, l)
}

// getPayload — 0xd0c440：Get("_payload_") 命中即返回（ok 位丢弃形态）。
// 无参数（rax 外无实参寄存器亲读）。
func (c *context) getPayload() any {
	v, ok := c.ctx.Get(keyPayload)
	if !ok {
		return nil
	}
	return v
}

// Payload — 0xd0c4a0：Set("_payload_", value)（单值实参 rbx/rcx 直证）。
func (c *context) Payload(value any) { c.ctx.Set(keyPayload, value) }

// GraphPayload — 0xd0c500：Set("_graph_payload_", value)。
func (c *context) GraphPayload(value any) { c.ctx.Set(keyGraph, value) }

// String — 0xd0c560：newobject([1]interface{} 0xf4c840 亲读) 装 value 单元素
// → render.String{Format, Data:[]{ptr,1,1}}（栈值 convT 0x10220c0 亲读）→
// gin Render（code 实参直传）。单 any 非变参（goresym Interfaces
// `String(int, string, interface {})` + 寄存器面亲读裁决）。
func (c *context) String(code int, format string, value any) {
	c.ctx.Render(code, render.String{Format: format, Data: []any{value}})
}

// Data — 0xd0c6a0：render.Data 装配 → Render。
func (c *context) Data(code int, contentType string, data []byte) {
	c.ctx.Data(code, contentType, data)
}

// HTML — 0xd0c780：concatstring2(name, ".html" 0x10eef08 5B 亲读) →
// gin HTML（code 恒 200=0xc8 常量内嵌亲读；无 code 参数——rdi/rsi 为 obj
// itab/data、rbx/rcx 为 name 的寄存器面亲读）。
func (c *context) HTML(name string, obj any) {
	c.ctx.HTML(http.StatusOK, name+".html", obj)
}

// JSONP — 0xd0c820：gin JSONP 直呼（同签名 (code, obj)）。
func (c *context) JSONP(code int, obj any) { c.ctx.JSONP(code, obj) }

// JSON/PureJSON/AsciiJSON — 0xd0c880/0xd0c920/0xd0c9c0：render 装配直呼。
func (c *context) JSON(code int, obj any)     { c.ctx.JSON(code, obj) }
func (c *context) PureJSON(code int, obj any) { c.ctx.PureJSON(code, obj) }
func (c *context) AsciiJSON(code int, obj any) {
	c.ctx.Render(code, render.AsciiJSON{Data: obj})
}

// Status — 0xd0ca60：c.ctx.Writer（0x28/0x30）itab fun 槽 WriteHeader 直呼。
func (c *context) Status(code int) { c.ctx.Status(code) }

// AbortWithStatus — 0xd0cac0：gin AbortWithStatus 直呼。
func (c *context) AbortWithStatus(code int) { c.ctx.AbortWithStatus(code) }

// AbortWithStatusJSON — 0xd0cb00：gin AbortWithStatusJSON 直呼。
func (c *context) AbortWithStatusJSON(code int, obj any) {
	c.ctx.AbortWithStatusJSON(code, obj)
}

// Header — 0xd0cba0：Request.Header 拷贝→新 map 返回（makemap+mapiter
// 逐项拷贝形态；无参数——返回全量 header 副本 map）。
func (c *context) Header() http.Header {
	src := c.ctx.Request.Header
	out := make(http.Header, len(src))
	for k, v := range src {
		out[k] = v
	}
	return out
}

// GetHeader — 0xd0cd00：textproto.MIMEHeader.Get 直呼。
func (c *context) GetHeader(key string) string { return c.ctx.GetHeader(key) }

// SetHeader — 0xd0cd60：gin Header 直呼。
func (c *context) SetHeader(key, value string) { c.ctx.Header(key, value) }

// UserID — 0xd0cde0：Get("_user_id_") → int64 断言（desc 0xf3a700 亲读）。
func (c *context) UserID() int64 {
	if v, ok := c.ctx.Get(keyUserID); ok {
		return v.(int64)
	}
	return 0
}

// UserName — 0xd0ce60：Get("_user_name_") → string 断言。
func (c *context) UserName() string {
	if v, ok := c.ctx.Get(keyUserName); ok {
		return v.(string)
	}
	return ""
}

// Cookie — 0xd0cee0：gin Cookie 直呼。
func (c *context) Cookie(name string) (string, error) { return c.ctx.Cookie(name) }

// SetCookie — 0xd0cf40：gin SetCookie 直呼（栈实参展开亲读）。
func (c *context) SetCookie(name, value string, maxAge int, path, domain string, secure, httpOnly bool) {
	c.ctx.SetCookie(name, value, maxAge, path, domain, secure, httpOnly)
}

// QiHooGUID — 0xd0d000：Cookie("QiHooGUID") 直呼。
func (c *context) QiHooGUID() string {
	v, _ := c.ctx.Cookie(cookieGUID)
	return v
}

// Guid — 0xd0d040：Cookie("__guid") 直呼。
func (c *context) Guid() string {
	v, _ := c.ctx.Cookie(cookieGUID2)
	return v
}

// Mid — 0xd0d080：Cookie("__md") → midParse。
func (c *context) Mid() string {
	v, _ := c.ctx.Cookie(cookieMD)
	mid, _ := midParse(v)
	return mid
}

// midParse — 0xd0d0e0：parts = strings.Split(cookie, ".")（sep "." 0x1aeda20
// 亲读）；len<2 → ("",false)；n,err = Atoi(parts[1])；err → ("",false)；
// start = n+2；cookie[2:start] 切片（start<2 → panicSliceB(2)、start>len →
// panicSliceAlen——panic 面原始语义不设防）；cookie[start+15:] 开口切片；
// concat 两段 → len==32（0x20）→ (mid,true) / 否则 ("",false)。
func midParse(cookie string) (string, bool) {
	parts := strings.Split(cookie, ".")
	if len(parts) < 2 {
		return "", false
	}
	n, err := strconv.Atoi(parts[1])
	if err != nil {
		return "", false
	}
	start := n + 2
	a := cookie[2:start]   // panic 面：start<2 / start>len
	b := cookie[start+15:] // 开口切片
	mid := a + b
	if len(mid) == 32 {
		return mid, true
	}
	return "", false
}

// AbortWithError — 0xd0d240：单参 errno.Error、无返回（goresym Interfaces
// + 寄存器面亲读）。nil 早退（test rbx itab je ret——无 Set 无 Abort）→
// itab fun[2]@0x28 = GetHttpCode（errno.Error 六方法序亲读）→ 0 时 500
// 默认（cmove $0x1f4）→ AbortWithStatus → Set(keyAbortErr, e)（iface→any
// 转换存 itab._type+data 亲读——存整个 errno.Error 接口值，非 err.Error()
// 串；波5 该结论已随 3 参签名一并作废）。
func (c *context) AbortWithError(e errno.Error) {
	if e == nil {
		return
	}
	code := e.GetHttpCode()
	if code == 0 {
		code = 500
	}
	c.ctx.AbortWithStatus(code)
	c.ctx.Set(keyAbortErr, e)
}

// abortError — 0xd0d300：Get("_abort_error_")（ok 位弃）→ 类型字 nil 检查
// → assertE2I(errno.Error 0xffde80 亲读) 返回。非 errno.Error 型存储失配
// 即 panic（原始无防御）；与 AbortWithError 的 Set 存储面配对（同存同取）。
func (c *context) abortError() errno.Error {
	v, _ := c.ctx.Get(keyAbortErr)
	if v == nil {
		return nil
	}
	return v.(errno.Error)
}

// Alias — 0xd0d380：Get("_alias_") → string 断言（panicdottypeE 形态）。
func (c *context) Alias() string {
	if v, ok := c.ctx.Get(keyAlias); ok {
		return v.(string)
	}
	return ""
}

// RawData — 0xd0d4e0：Get("_body_") → ok 判（test cl）→ []byte 断言
// （0xf293e0 cmp + panicdottypeE 形态亲读）单返回（!ok → nil）。
func (c *context) RawData() []byte {
	v, ok := c.ctx.Get(keyBody)
	if !ok {
		return nil
	}
	return v.([]byte)
}

// RequestInputParams — 0xd0d400：Request.ParseForm()（err 丢弃）→
// Request.Form@0x90 直读返回。
func (c *context) RequestInputParams() url.Values {
	_ = c.ctx.Request.ParseForm()
	return c.ctx.Request.Form
}

// RequestPostFormParams — 0xd0d460：同族 → Request.PostForm 直读。
func (c *context) RequestPostFormParams() url.Values {
	_ = c.ctx.Request.ParseForm()
	return c.ctx.Request.PostForm
}

// Request — 0xd0d4c0：gin.Context.Request@0x20 直读。
func (c *context) Request() *http.Request { return c.ctx.Request }

// Method — 0xd0d560：Request.Method 直读。
func (c *context) Method() string { return c.ctx.Request.Method }

// Host — 0xd0d580：Request.Host@0x80 直读。
func (c *context) Host() string { return c.ctx.Request.Host }

// Path — 0xd0d5a0：Request.URL@0x10 → Path@0x38 直读。
func (c *context) Path() string { return c.ctx.Request.URL.Path }

// URI — 0xd0d5c0：RequestURI() → url.QueryUnescape（unescape mode 6
// 亲读 = encodeQueryComponent）。
func (c *context) URI() string {
	u, _ := url.QueryUnescape(c.ctx.Request.URL.RequestURI())
	return u
}

// RequestContext — 0xd0d600：Get("_trace_")→trace.T 断言（ok 形断言+nil
// 检查）+ Get("_logger_")→*zap.Logger 断言（panicdottypeE 形态）→ 装配
// StdContext{Context: context.Background(), Trace, Logger} 按值返回
// （backgroundCtx itab 0x1b007b0+zerobase 直返；W7 证据更正：原「装配
// 栈字在返回面无消费」失真，装配字即 StdContext 字段）。
func (c *context) RequestContext() StdContext {
	var s StdContext
	if v, ok := c.ctx.Get(keyTrace); ok && v != nil {
		s.Trace = v.(trace.T)
	}
	if v, ok := c.ctx.Get(keyLogger); ok {
		s.Logger = v.(*zap.Logger)
	}
	s.Context = stdctx.Background()
	return s
}

// ResponseWriter — 0xd0d740：gin.Context.Writer@0x28 双字直读返回
// （32B 叶函数、无栈查亲读；返回 gin.ResponseWriter 接口）。
func (c *context) ResponseWriter() gin.ResponseWriter { return c.ctx.Writer }

// ClientIP — 0xd0d760：Get("_client_ip_") → string 断言（panicdottypeE）。
func (c *context) ClientIP() string {
	if v, ok := c.ctx.Get(keyClientIP); ok {
		return v.(string)
	}
	return ""
}

// setClientIP — 0xd0d7e0：convTstring → Set("_client_ip_", ip)。
func (c *context) setClientIP(ip string) { c.ctx.Set(keyClientIP, ip) }

// IsInner — 0xd0d860：Get("_inner_ip_") → bool 断言（desc 0xf3a500 亲读）。
func (c *context) IsInner() bool {
	if v, ok := c.ctx.Get(keyInnerIP); ok {
		return v.(bool)
	}
	return false
}

// setIsInner — 0xd0d8e0：staticuint64s 装箱 → Set("_inner_ip_", b)。
func (c *context) setIsInner(b bool) { c.ctx.Set(keyInnerIP, b) }

// GetQihooUser — 0xd0d940：Get("_qihoo_user_info_") → *ent.UserInfo 断言
// （desc 0x10b0240 亲读，panicdottypeE）→ 0x100 值拷贝返回（duffcopy）；
// 未命中 → 零值。
func (c *context) GetQihooUser() ent.UserInfo {
	if v, ok := c.ctx.Get(keyQihooUser); ok {
		return *v.(*ent.UserInfo)
	}
	return ent.UserInfo{}
}

// GetQihooQid — 0xd0da60：同键（17B）→ *ent.UserInfo → .Qid@0x0 返回。
func (c *context) GetQihooQid() string {
	if v, ok := c.ctx.Get(keyQihooUser); ok {
		return v.(*ent.UserInfo).Qid
	}
	return ""
}

// DebugOutput — 0xd0dbc0：变参 (a string, args ...any)（rbx/rcx=a、
// rdi/rsi/r8=args 切片亲读）。IsDebug() 门（false 早退）→ Get("_inner_ip_")
// ok 早退/bool 断言（0xd0de38 panicdottypeE——失配即 panic，非早退）/值
// false 早退 → Get("_debug_info")（!ok→空切片；[][]any 断言 0xd0de29
// panicdottypeE 失配即 panic）→ append([]any{a}, args...)（newobject
// [1]interface{} 0xf4c840 + growslice/typedslicecopy 亲读）→ append →
// Set（convTslice 装箱亲读）。波5 断言/panic 语义保留，签名与 entry 展开
// 按变参回正。
func (c *context) DebugOutput(a string, args ...any) {
	if !c.IsDebug() {
		return
	}
	v, ok := c.ctx.Get(keyInnerIP)
	if !ok || !v.(bool) {
		return
	}
	entries := [][]any{}
	if info, ok := c.ctx.Get(keyDebugInfo); ok {
		entries = info.([][]any)
	}
	entry := append([]any{a}, args...)
	entries = append(entries, entry)
	c.ctx.Set(keyDebugInfo, entries)
}

// DebugVal — 0xd0dfa0：Get("_debug_val") → string 断言。
func (c *context) DebugVal() string {
	if v, ok := c.ctx.Get(keyDebugVal); ok {
		return v.(string)
	}
	return ""
}

// setDebugVal — 0xd0df20：convTstring → Set("_debug_val", s)。
func (c *context) setDebugVal(s string) { c.ctx.Set(keyDebugVal, s) }

// GetDebugOutput — 0xd0dea0：Get("_debug_info") → [][]any 断言。
func (c *context) GetDebugOutput() [][]any {
	if v, ok := c.ctx.Get(keyDebugInfo); ok {
		return v.([][]any)
	}
	return nil
}

// IsDebug — 0xd0e020：Get("_debug_val") → string 非 nil 即 true
// （len 判断 setne 形态亲读）。
func (c *context) IsDebug() bool {
	v, ok := c.ctx.Get(keyDebugVal)
	if !ok {
		return false
	}
	s, isStr := v.(string)
	return isStr && len(s) != 0
}

// Copy — 0xd0e0a0：newobject(context 0xfc18a0) → gin Copy → ctx 装配
// （writeBarrier 亲读）→ 裸 *context 返回（rax 无 itab 装箱亲读）。
func (c *context) Copy() *context {
	cc := &context{ctx: c.ctx.Copy()}
	return cc
}

// Redirect — 0xd0bb40：render.Redirect 装配（Request@0x20 入 struct）→
// gin Render。
func (c *context) Redirect(code int, location string) {
	c.ctx.Redirect(code, location)
}

// SetLogger* 闭包（zap Fields 内联展开形态——func1=core.With）。
func (c *context) SetLoggerRequestIDFields(requestID string) zap.Option {
	return zap.Fields(zap.String("request_id", requestID))
}

func (c *context) setAlias(alias string) {
	panic("unreachable method called. linker pruned?")
}

func (c *context) setQihooUser(u ent.UserInfo) {
	panic("unreachable method called. linker pruned?")
}

func (c *context) setUserID(id int64) {
	panic("unreachable method called. linker pruned?")
}

func (c *context) setUserName(name string) {
	panic("unreachable method called. linker pruned?")
}
