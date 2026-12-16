// MOD-040 波2（S-20261215-004）asm-first 重建；DWARF decl 行：New@60 /
// ID@75 / WithRequest@80 / WithResponse@86 / AppendDialog@92（func1@98）/
// AppendDebug@105（func1@111）/ AppendSQL@118（func1@124）/ AppendRedis@131
// （func1@137）/ AppendGRPC@144（func1@150）（trace.go）。类型面 = ELF
// structType 直读 + goresym Types 双源逐字段互证：Trace 0x1097420（0xb0
// 十一字段）、Request 0x1055a40（0x50）、Response 0x1073d60（0x58）、
// Debug 0x100eda0（0x28）、SQL 0x1055c00（0x40）、Redis 0x1067f20（0x50）、
// Grpc 0x1088bc0（0x70）、T 接口 0x1005f40（8 方法：七导出字典序+未导出
// i()；itab 0x1b057f0 fun[7]=0x4101a0 runtime.unreachableMethod——W7 证据
// 更正）；json tag 含
// omitempty 逐串 ELF 亲读。共享 hexTable 0x10fe098 与 pkg/md5 同串（链接器
// 合并恒等串）——源级各包自持恒等常量。类型声明文件无 DWARF 函数证据，
// 记录型归 trace.go / Dialog 归 dialog.go = 受控布局披露。
package trace

import (
	"crypto/rand"
	"io"
	"sync"

	"google.golang.org/grpc/metadata"
)

// hexTable — New 随机 ID hex 循环查表串（0x10fe098 "0123456789abcdef" 亲读；
// encode/hex.Encode go1.21 不可内联而原始循环在 New 体内 → 源级手写）。
const hexTable = "0123456789abcdef"

// T — trace.T 接口（goresym Types 0x1005f40 直读；mlen=8 = 七导出字典序 +
// 未导出 i()；*Trace itab 0x1b057f0 fun[7]=0x4101a0 runtime.unreachableMethod
// ——源级 i() 函数体被链接器死码剪除，交付面 panic 露桩镜像）。
type T interface {
	AppendDialog(*Dialog) *Trace
	AppendGRPC(*Grpc) *Trace
	AppendRedis(*Redis) *Trace
	AppendSQL(*SQL) *Trace
	ID() string
	WithRequest(*Request) *Trace
	WithResponse(*Response) *Trace
	i()
}

// Request — ELF structType 0x1055a40 直读（0x50 五字段）。
type Request struct {
	TTL        string      `json:"ttl"`
	Method     string      `json:"method"`
	DecodedURL string      `json:"decoded_url"`
	Header     interface{} `json:"header"`
	Body       interface{} `json:"body"`
}

// Response — ELF structType 0x1073d60 直读（0x58 七字段；business_code/
// business_code_msg 带 omitempty）。
type Response struct {
	Header          interface{} `json:"header"`
	Body            interface{} `json:"body"`
	BusinessCode    int         `json:"business_code,omitempty"`
	BusinessCodeMsg string      `json:"business_code_msg,omitempty"`
	HttpCode        int         `json:"http_code"`
	HttpCodeMsg     string      `json:"http_code_msg"`
	CostSeconds     float64     `json:"cost_seconds"`
}

// Debug — ELF structType 0x100eda0 直读（0x28 三字段）。
type Debug struct {
	Key         string      `json:"key"`
	Value       interface{} `json:"value"`
	CostSeconds float64     `json:"cost_seconds"`
}

// SQL — ELF structType 0x1055c00 直读（0x40 五字段；rows_affected tag）。
type SQL struct {
	Timestamp   string  `json:"timestamp"`
	Stack       string  `json:"stack"`
	SQL         string  `json:"sql"`
	Rows        int64   `json:"rows_affected"`
	CostSeconds float64 `json:"cost_seconds"`
}

// Redis — ELF structType 0x1067f20 直读（0x50 六字段；Value/TTL 带
// omitempty；CostSeconds@0x48=72 与已冻结 cache/redis.go 布局注记一致）。
type Redis struct {
	Timestamp   string  `json:"timestamp"`
	Handle      string  `json:"handle"`
	Key         string  `json:"key"`
	Value       string  `json:"value,omitempty"`
	TTL         float64 `json:"ttl,omitempty"`
	CostSeconds float64 `json:"cost_seconds"`
}

// Grpc — ELF structType 0x1088bc0 直读（0x70 九字段；Meta = map[string][]
// string 即 metadata.MD（map desc key kind=24/size0x10、elem kind=23/size
// 0x18 亲读）；err_code/err_message 带 omitempty）。
type Grpc struct {
	Timestamp   string         `json:"timestamp"`
	Addr        string         `json:"addr"`
	Method      string         `json:"method"`
	Meta        metadata.MD    `json:"meta"`
	Request     map[string]any `json:"request"`
	Response    map[string]any `json:"response"`
	CostSeconds float64        `json:"cost_seconds"`
	Code        string         `json:"err_code,omitempty"`
	Message     string         `json:"err_message,omitempty"`
}

// Trace — ELF structType 0x1097420 直读（0xb0 十一字段自然序逐槽吻合）。
type Trace struct {
	mux                sync.Mutex
	Identifier         string    `json:"trace_id"`
	Request            *Request  `json:"request"`
	Response           *Response `json:"response"`
	ThirdPartyRequests []*Dialog `json:"third_party_requests"`
	Debugs             []*Debug  `json:"debugs"`
	SQLs               []*SQL    `json:"sqls"`
	Redis              []*Redis  `json:"redis"`
	GRPCs              []*Grpc   `json:"grpc"`
	Success            bool      `json:"success"`
	CostSeconds        float64   `json:"cost_seconds"`
}

// New — 0xa5cb60：identifier 空串（len==0）时 crypto/rand.Reader 经
// io.ReadFull 10B → 手写 hex 双 nibble 循环（makeslice 20+panicIndex 界检）
// 合成 20 位小写十六进制 ID；双路收敛单对象装配（obj+8/0x10 = Identifier）。
// ReadFull/ReadAtLeast(min=len) 两形态寄存器级联不可二值定谳，取 ReadFull
// 如实披露。
func New(identifier string) *Trace {
	if identifier == "" {
		b := make([]byte, 10)
		_, _ = io.ReadFull(rand.Reader, b)
		buf := make([]byte, 20)
		for i, v := range b {
			buf[i*2] = hexTable[v>>4]
			buf[i*2+1] = hexTable[v&0x0f]
		}
		identifier = string(buf)
	}
	return &Trace{Identifier: identifier}
}

func (t *Trace) i() { panic("unreachable method called. linker pruned?") }

// ID — 0xa5ccc0：Identifier 串头双寄存器直读返回。
func (t *Trace) ID() string { return t.Identifier }

// WithRequest — 0xa5cce0：无锁单字段落 Request@0x18，回链接收者。
func (t *Trace) WithRequest(req *Request) *Trace {
	t.Request = req
	return t
}

// WithResponse — 0xa5cd40：无锁单字段落 Response@0x20，回链接收者。
func (t *Trace) WithResponse(resp *Response) *Trace {
	t.Response = resp
	return t
}

// AppendDialog — 0xa5cda0：nil 入参先于锁早退（原始真实调用语义：零值
// 入参不触发 Lock/defer）；Lock→defer Unlock（func1 闭包）→ append
// ThirdPartyRequests（growslice elem *Dialog 0xfa9920）→回链。
func (t *Trace) AppendDialog(d *Dialog) *Trace {
	if d == nil {
		return t
	}
	t.mux.Lock()
	defer t.mux.Unlock()
	t.ThirdPartyRequests = append(t.ThirdPartyRequests, d)
	return t
}

// AppendDebug — 0xa5cf80：同族形态（Debugs@0x40；elem *Debug 0xf14520）。
func (t *Trace) AppendDebug(d *Debug) *Trace {
	if d == nil {
		return t
	}
	t.mux.Lock()
	defer t.mux.Unlock()
	t.Debugs = append(t.Debugs, d)
	return t
}

// AppendSQL — 0xa5d160：同族形态（SQLs@0x58；elem *SQL 0xf14620）。
func (t *Trace) AppendSQL(s *SQL) *Trace {
	if s == nil {
		return t
	}
	t.mux.Lock()
	defer t.mux.Unlock()
	t.SQLs = append(t.SQLs, s)
	return t
}

// AppendRedis — 0xa5d340：同族形态（Redis@0x70；elem *Redis 0xf145e0）。
// 消费锚点 = cache Del/Incr/IncrBy 延迟闭包（0xa5f120/0xa5f4a0/0xa5f840）。
func (t *Trace) AppendRedis(r *Redis) *Trace {
	if r == nil {
		return t
	}
	t.mux.Lock()
	defer t.mux.Unlock()
	t.Redis = append(t.Redis, r)
	return t
}

// AppendGRPC — 0xa5d520：同族形态（GRPCs@0x88；elem *Grpc 0xf145a0）。
func (t *Trace) AppendGRPC(g *Grpc) *Trace {
	if g == nil {
		return t
	}
	t.mux.Lock()
	defer t.mux.Unlock()
	t.GRPCs = append(t.GRPCs, g)
	return t
}
