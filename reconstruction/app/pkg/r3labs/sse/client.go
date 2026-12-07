// Reconstruction of app/pkg/r3labs/sse — client.go 子族（P07-B31 交付轮，11 函数全量 +
// Client/ConnCallback/ResponseValidator 类型重建，零占位零偏差）。
// 语义依据（P06-B16 五件套，逐函数坐标见函数头注释；报告面冻结于 R01，R02+ 状态推进由登记轮执行）：
//
//	analysis/function_reports/FUNC-0xd2cfa0, FUNC-0xd2d140, FUNC-0xd2d240, FUNC-0xd2d8c0,
//	    FUNC-0xd2d920, FUNC-0xd2d980, FUNC-0xd2da80, FUNC-0xd2dae0, FUNC-0xd2ddc0,
//	    FUNC-0xd2e5a0, FUNC-0xd31f80/
//	    {analysis.md,disassembly.asm,metadata.json,evidence.json,pseudocode_ghidra.c}
//
// 函数映射（DWARF id → 源码折叠关系；func1.1/func1.2 为 defer resp.Body.Close 闭包、
// startReadLoop.func1 为 go 语句闭包、processEvent.func1 为 FieldsFunc 谓词闭包、
// SubscribeWithContext.func1 为 RetryNotify operation 闭包——全部折叠为字面量，不设顶层函数）：
//
//	NewClient                       client.go:82 （FUNC-0xd2cfa0，90 指令/416B 槽位）— 客户端构造器
//	(*Client).SubscribeWithContext  client.go:105（FUNC-0xd2d140，54 指令/256B）— backoff 重试包装入口
//	SubscribeWithContext.func1      client.go:106（FUNC-0xd2d240，288 指令/1664B）— 单轮连接+事件分发闭包
//	SubscribeWithContext.func1.1    client.go:121（FUNC-0xd2d920，22 指令/96B）— defer Body.Close（非 200 分支）
//	SubscribeWithContext.func1.2    client.go:128（FUNC-0xd2d8c0，22 指令/96B）— defer Body.Close（成功路径）
//	(*Client).startReadLoop         client.go:234（FUNC-0xd2d980，53 指令/256B）— 读循环 goroutine 派生器
//	startReadLoop.func1             client.go:237（FUNC-0xd2da80，24 指令/96B）— 读循环 goroutine 根蹦床
//	(*Client).readLoop              client.go:241（FUNC-0xd2dae0，159 指令/736B）— 事件读循环主体
//	(*Client).request               client.go:320（FUNC-0xd2ddc0，394 指令/2016B）— HTTP 请求构造与执行
//	(*Client).processEvent          client.go:351（FUNC-0xd2e5a0，686 指令/3168B）— SSE 事件块解析（本批最大）
//	processEvent.func1              client.go:360（FUNC-0xd31f80，8 指令/32B）— FieldsFunc 谓词（LF/CR）
//
// 类型重建（本批核心新面）：Client —— DWARF 结构 DIE <172b8b> byte_size=176 全表直证 + NewClient/
// readLoop/request/processEvent 的 asm 偏移逐字段双验（无凭记忆补全）；附属类型 ConnCallback
// （DWARF <172d36> typedef→func(*Client) 8B）、ResponseValidator（DWARF <172ed0> typedef）。
// ResponseValidator 形参面裁定（解 FUNC-0xd2d240 报告未决 1 的「机器契约与 DWARF 契约不完全对齐」）：
// go1.21.5 本地探针实证 `func(*C,*R) error` 与 `func(*C,*R,*error)` 的 DWARF subroutine_type 完全
// 同形（error 返回值被渲染为 *error 形参、无 variable_parameter 标记，二者不可区分）；消歧以 asm
// 调用点为准——func1 @0xd2d551-0xd2d563 仅装配 RAX=c/RBX=resp 两实参且调用后 TEST RAX 判错误
// itab ⇒ 源级=func(*Client, *http.Response) error（第三形参即返回值渲染，非真 *error 实参）。
//
// 溯源披露（E4 旁证级）：包路径保留上游 github.com/r3labs/sse 命名（vendored-fork，MOD-038 在案）；
// 结构形状（subscribed map、maxBufferSize=1GiB 默认、EncodingBase64/Connected/Method、
// ReconnectStrategy/ReconnectNotify 用 cenkalti/backoff.v1=DEP-076 v1.1.0）与上游 v2 系列特征一致；
// 本地差异：新增首字段 Retry time.Time、回调为非导出 disconnectcb/connectedcb（上游对应导出命名，
// 推断 B）、infer_pod_ip 响应头写 Event.Comment（上游无）、EOF 发 nil error（上游发 io.EOF，推断 B）、
// 空消息错误串 "event message was empty"（上游 "Event message was nil"，E4 fork 差异）、
// 默认策略不写回 c.ReconnectStrategy（上游持久写回，asm 0xd2d1cc-0xd2d1e9 无 [c+0x18] 存储直证）。
// DEP-076 API-shape 交叉核对（B31 轮，护栏 2）：BackOff=NextBackOff()+Reset() 双方法 iface、
// Notify=func(error, time.Duration)、Operation=func() error、PermanentError{Err error} 16B、
// NewExponentialBackOff() 零参、RetryNotify(operation,BackOff,Notify) 三实参、ctx 仅经 operation
// 闭包捕获（v1 API 无 ctx 直收形——asm 实参装配逐项吻合），与已下载 v1.1.0 上游源码逐面核对通过。
//
// payload 助手披露：processEvent 各 case 的行载荷提取在本构建无独立 pclntab 符号（编译器全量内联），
// 按上游 v2 同名助手形状重建为顶层函数（小函数必内联，与符号缺席自洽）；剥离逻辑逐坐标 asm 直证
// （见该函数注记）。headerID/headerData/headerEvent/headerRetry 为包级 []byte 变量（ELF .data
// 切片头 0x2245d40/60/80/a0 直证，ptr 指向 .rodata 字面量 "id:"/"data:"/"event:"/"retry:" 逐字
// 直读 @0x21fa14e/0x21fa290/0x21fa388/0x21fa390）。
//
// 依赖：标准库 bytes/context/encoding/base64/errors/fmt/net/http/strings/sync/sync/atomic/time +
// gopkg.in/cenkalti/backoff.v1 v1.1.0（DEP-076，B31 轮 go.mod 增补经主会话批准；golang.org/x/net
// v0.28.0=DEP-070 为其 context.go 图外导入，MVS 需显式钉版，版本取本二进制 buildinfo 证据值）。
//
// §12 注记：本文件字符串常量（"GET"/SSE 头三键值/"stream"/"Last-Event-ID"/"context canceled"/
// "could not connect to stream: %s %s"/"nil context"/"infer_pod_ip"/"event message was empty"/
// "failed to decode event message: %s" 及四头部字面量）全部为 SSE wire 协议/HTTP 语义文本，ELF
// 直读逐字核对（坐标随行钉扎），不含任何真实凭据/内网地址。
package sse

import (
	"bytes"
	"context"
	"encoding/base64"
	"errors"
	"fmt"
	"io"
	"net/http"
	"strings"
	"sync"
	"sync/atomic"
	"time"

	backoff "gopkg.in/cenkalti/backoff.v1"
)

// SSE 事件块字段头部（包级变量，ELF .data 切片头直证：0x2245d40/60/80/a0，ptr→.rodata
// "id:"@0x21fa14e/"data:"@0x21fa290/"event:"@0x21fa388/"retry:"@0x21fa390，len 3/5/6/6 逐字直读）。
var (
	headerID    = []byte("id:")
	headerData  = []byte("data:")
	headerEvent = []byte("event:")
	headerRetry = []byte("retry:")
)

// ConnCallback —— 连接状态回调（DWARF <172d36> typedef→subroutine <172d05> func(*Client) 8B；
// asm 调用点 RAX=c 单实参、返回弃置 @0xd2db63/0xd2dd46）。
type ConnCallback func(*Client)

// ResponseValidator —— 响应校验器（DWARF <172ed0> typedef→subroutine <172e90> 三形参直证）。
// 形参面裁定见文件头注：第三 DWARF 形参（*error）经 go1.21.5 探针实证为 error 返回值的渲染形态
// （func(*C,*R) error 与 func(*C,*R,*error) DWARF 同形），asm 调用点两实参+RAX 错误返回消歧。
// 本构建内无写入者（openai/so 两调用方全函数扫描无 [c+0x50] 指针写入，报告未决 1 在案）——
// validator 分支为运行期死分支，按保留 API 原样落码。
type ResponseValidator func(c *Client, resp *http.Response) error

// Client —— SSE 客户端（类型重建，本批核心新面）。
//
// 字段表（逐字段证据坐标，全部 ELF/DWARF 直证，DWARF 结构 DIE <172b8b> byte_size=176；
// asm 偏移见 NewClient/readLoop/request/processEvent 各坐标注）：
//
//	Retry             time.Time                     @+0x00（本批 11 函数未触达）
//	ReconnectStrategy backoff.BackOff               @+0x18（iface 16B，DWARF 0x79ee3；判空 tab 读
//	                                                [c+0x18] @0xd2d1a8；读 [c+0x20] data @0xd2d1af）
//	disconnectcb      ConnCallback                  @+0x28（funcval 判空 @0xd2dd31、调用 @0xd2dd46）
//	connectedcb       ConnCallback                  @+0x30（funcval 判空 @0xd2db3c、调用 @0xd2db63）
//	subscribed        map[chan *Event]chan struct{} @+0x38（DWARF <172d5b>；NewClient 构造
//	                                                makemap_small @0xd2cfd0→[c+0x38] @0xd2d07f；
//	                                                本批 11 函数无其他触达）
//	Headers           map[string]string             @+0x40（NewClient makemap_small @0xd2cfc6→
//	                                                [c+0x40] @0xd2d07b；request mapiter 遍历 @0xd2e3d5）
//	ReconnectNotify   backoff.Notify                @+0x48（funcval 8B，DWARF 0x17299c；双分支
//	                                                RetryNotify 第三实参 @0xd2d1b3/0xd2d1d6）
//	ResponseValidator ResponseValidator             @+0x50（funcval 8B；func1 判空 @0xd2d37b）
//	Connection        *net/http.Client              @+0x58（NewClient newobject(0x103e120,48B)
//	                                                @0xd2d020→[c+0x58] @0xd2d077；request .Do @0xd2e536）
//	URL               string                        @+0x60（NewClient [c+0x60]/[c+0x68] @0xd2d000/0xd2cfeb）
//	LastEventID       sync/atomic.Value             @+0x70（16B iface 槽；readLoop Store @0xd2dc93/
//	                                                Load @0xd2dbe5，request Load @0xd2e263——跨 goroutine
//	                                                原子访问，[]uint8 rtype 0xf293e0 断言）
//	maxBufferSize     int                           @+0x80（NewClient 0x40000000=1GiB @0xd2d083；
//	                                                func1 NewEventStreamReader 实参 [c+0x80] @0xd2d5f7）
//	mu                sync.Mutex                    @+0x88（8B；本批 11 函数未触达）
//	EncodingBase64    bool                          @+0x90（processEvent 读 [c+0x90] @0xd2f056）
//	Connected         bool                          @+0x91（readLoop 读写 @0xd2db33/0xd2db52/0xd2dd38）
//	Body              *bytes.Buffer                 @+0x98（func1 每轮重试重写 newobject(bytes.Buffer
//	                                                0x100a7e0) @0xd2d2c9→[c+0x98]；request io.Reader
//	                                                实参 [c+0x98] itab 0x1af6aa0）
//	Method            string                        @+0xa0（NewClient "GET"@0x10e9364/3 @0xd2d0b1；
//	                                                request [c+0xa0]/[c+0xa8] @0xd2de48 实参）
//
// 0x92-0x97 为对齐填充；总 176B=0xb0（DWARF byte_size 直证）。
type Client struct {
	Retry             time.Time                     // +0x00
	ReconnectStrategy backoff.BackOff               // +0x18
	disconnectcb      ConnCallback                  // +0x28
	connectedcb       ConnCallback                  // +0x30
	subscribed        map[chan *Event]chan struct{} // +0x38
	Headers           map[string]string             // +0x40
	ReconnectNotify   backoff.Notify                // +0x48
	ResponseValidator ResponseValidator             // +0x50
	Connection        *http.Client                  // +0x58
	URL               string                        // +0x60
	LastEventID       atomic.Value                  // +0x70 原子维护（跨 goroutine）
	maxBufferSize     int                           // +0x80
	mu                sync.Mutex                    // +0x88
	EncodingBase64    bool                          // +0x90
	Connected         bool                          // +0x91
	Body              *bytes.Buffer                 // +0x98
	Method            string                        // +0xa0
}

// Reconstruction of FUNC-0xd2cfa0 (P06-B16) — evidence: analysis.md (E2/E5); R-state: R06
// client.go:82。客户端构造器（90 指令；入边 ×2：openai_model_repo/so_model_repo @0xd34797/
// 0xd4ff60）：空 Headers/subscribed 两表 + 默认 *http.Client + maxBufferSize=1GiB + Method="GET"
// 装配后，同步应用调用方 option 函数列表（间接 CALL RSI @0xd2d0d7——函数值动态调用）。不发起
// 网络请求、无锁无 goroutine（mu 未触碰）；连接由 SubscribeWithContext.func1→request 执行。
func NewClient(url string, opts ...func(*Client)) *Client {
	headers := make(map[string]string)                // makemap_small CALL @0xd2cfc6（map[string]string）
	subscribed := make(map[chan *Event]chan struct{}) // makemap_small CALL @0xd2cfd0（map[chan *Event]chan struct{}，DWARF <172d5b>）
	c := new(Client)                                  // newobject(Client 0x10af440,176B) CALL 0x412380 @0xd2cfe1
	c.URL = url                                       // ptr=[c+0x60] 经写屏障 @0xd2d000（wb1 CALL 0x473ca0）；len=[c+0x68] @0xd2cfeb
	c.Connection = new(http.Client)                   // newobject(http.Client 0x103e120,48B) CALL @0xd2d020（六指针写屏障 wb4+wb2 @0xd2d040 经 gcWriteBarrier6）→ [c+0x58] @0xd2d077
	c.Headers = headers                               // [c+0x40] @0xd2d07b
	c.subscribed = subscribed                         // [c+0x38] @0xd2d07f
	c.maxBufferSize = 0x40000000                      // [c+0x80] @0xd2d083（1<<30=1073741824，默认缓冲上限 1GiB）
	c.Method = "GET"                                  // ptr="GET"@0x10e9364 经写屏障 @0xd2d0a9（wb1）、len=3 [c+0xa8] @0xd2d0b1-0xd2d08e
	for _, opt := range opts {                        // 循环头 @0xd2d0e6（RDI=opts.len 上界，RAX 计数 @0xd2d0de）
		opt(c) // funcval 解引用：opt 元素 [RAX*8] @0xd2d0cd→codeptr @0xd2d0d1；CALL RSI @0xd2d0d7
	}
	return c // RAX=RCX @0xd2d0f0
}

// Reconstruction of FUNC-0xd2d140 (P06-B16) — evidence: analysis.md (E2/E5); R-state: R06
// client.go:105。订阅入口（54 指令；入边 ×2：openai_model_repo/so_model_repo @0xd3540b/0xd503b3）：
// 把「单轮连接+事件分发」包成 operation 闭包（FUNC-0xd2d240，栈上 funcval 56B：+0x08 c
// @0xd2d188、+0x10/+0x18 stream @0xd2d192/0xd2d18d、+0x20/+0x28 ctx @0xd2d19c/0xd2d1a1、
// +0x30 handler @0xd2d1a1），交 backoff.v1 RetryNotify 无限重试驱动；ReconnectStrategy 判空选
// 默认指数退避（NewExponentialBackOff 零参 CALL @0xd2d1cc，itab ExponentialBackOff→BackOff
// 0x1afb7c0 静态装配 @0xd2d1da）或用户策略（iface{tab,data}=[c+0x18]/[c+0x20] @0xd2d1a6/0xd2d1af）。
// 默认策略仅局部直传不写回字段（asm 0xd2d1cc-0xd2d1e9 无 [c+0x18] 存储直证——上游 v2 写回，fork 差异）。
// ctx 处理形态：RetryNotify 无 ctx 实参（DEP-076 v1 API-shape 核对在案），取消语义经闭包捕获的
// ctx 进入 func1→request 与 backoff 内部 ensureContext 双路。
func (c *Client) SubscribeWithContext(ctx context.Context, stream string, handler func(*Event)) error {
	operation := func() error { // FUNC-0xd2d240（client.go:106，单轮连接+事件分发闭包，288 指令/1664B，捕获 c/ctx/stream/handler 四值）
		// Reconstruction of FUNC-0xd2d240 (P06-B16) — evidence: analysis.md (E2/E5); R-state: R06
		// client.go:106。闭包捕获布局：+0x08 c、+0x10/+0x18 stream.ptr/len、+0x20/+0x28 ctx iface、
		// +0x30 handler（RDX 入口取捕获，funcval 56B 装配坐标见 SubscribeWithContext 头注）。
		c.Body = bytes.NewBuffer([]byte(stream)) // stream stringtoslicebyte CALL 0x4599c0 @0xd2d2ab；newobject(bytes.Buffer 0x100a7e0) CALL @0xd2d2c9；buf 三字装配 @0xd2d2ce-0xd2d2dc；存 [c+0x98]——stream 名经请求体进 request（非 URL 查询参数，fork 特有）
		resp, err := c.request(ctx, "")          // CALL 0xd2ddc0 @0xd2d350（stream="" 实参 @0xd2d343 起——request 内 stream 查询参数分支由本调用点不可达）
		if err != nil {                          // TEST RBX（err.tab）@0xd2d365
			if strings.Index(err.Error(), "context canceled") == -1 { // err.Error() itab.fun[0] CALL @0xd2d692；"context canceled"@0x10fde88/16 Index CALL @0xd2d6a0；==-1 → 原样上抛继续重试 @0xd2d715
				return err
			}
			return &backoff.PermanentError{Err: err} // newobject(backoff.PermanentError 0xfc8120,16B) CALL @0xd2d6aa 起——ctx 取消=永久错误，RetryNotify 经 *PermanentError 断言停止重试（DEP-076 API-shape 核对在案）
		}
		if c.ResponseValidator != nil { // funcval 判空 [c+0x50] @0xd2d37b-0xd2d383；本构建无写入者，运行期死分支（见类型注记）
			if err := c.ResponseValidator(c, resp); err != nil { // CALL RSI @0xd2d55a（RAX=c @0xd2d557、RBX=resp @0xd2d554、codeptr=[RDX] 解引用 @0xd2d551）；TEST RAX（err.tab）@0xd2d560 → 非零 return err @0xd2d65d
				return err
			}
		} else if resp.StatusCode != 200 { // [resp+0x10] CMP 0xc8 @0xd2d389；200 → 0xd2d56e 直入成功路径
			defer resp.Body.Close()            // FUNC-0xd2d920（client.go:121，defer Body.Close 闭包·非 200 分支）：LEA RSI,[0xd2d920] @0xd2d3b6 入 open-defer 槽 [RSP+0x108]，捕获 Body iface [resp+0x40]/[resp+0x48] @0xd2d397-0xd2d3cd；defer 标志位 [RSP+0x37]=1（出口点 @0xd2d451/0xd2d536 清零后手动 CALL 运行——闭包体内 Body.Close itab CALL @0xd2d943）
			body, err := io.ReadAll(resp.Body) // convI2I(io.Reader 0xfa5aa0) CALL @0xd2d3d5；ReadAll CALL @0xd2d417（注：io.ReadAll——go1.21 stdlib，asm CALL 目标 0x481b20=ioutil.ReadAll 同实现别名面，以 E2 汇编目标为准）
			if err != nil {                    // TEST RDI @0xd2d42c → 先跑 defer @0xd2d441-0xd2d451
				return err
			}
			return fmt.Errorf("could not connect to stream: %s %s", http.StatusText(resp.StatusCode), string(body)) // StatusText CALL @0xd2d482；slicebytetostring CALL @0xd2d4c4；格式串 0x1116cd4/0x22 @0xd2d4e5-0xd2d501；Errorf CALL @0xd2d4fe——出口先跑 defer @0xd2d536
		}
		defer resp.Body.Close()                                         // FUNC-0xd2d8c0（client.go:128，defer Body.Close 闭包·成功路径）：LEA RSI,[0xd2d8c0] @0xd2d58d 入槽 [RSP+0xf0]，捕获 Body @0xd2d56e-0xd2d5a4；defer 标志位 [RSP+0x37]=2（唯一出口=select 错误通道分支 @0xd2d86d CALL RAX）
		eventStream := NewEventStreamReader(resp.Body, c.maxBufferSize) // convI2I @0xd2d5d8；CALL 0xd2f200 @0xd2d5f7（maxBufferSize=[c+0x80] @0xd2d5ef）
		eventChan, errorChan := c.startReadLoop(eventStream)            // CALL 0xd2d980 @0xd2d607（返回 RAX=eventChan/RBX=errorChan）
		podIp := []byte(resp.Header.Get("infer_pod_ip"))                // MIMEHeader.Get(resp.Header@0x38,"infer_pod_ip"@0x10f9dd1/12) CALL @0xd2d634；stringtoslicebyte CALL @0xd2d641（fork 特有：Pod IP 经响应头随每事件下发）
		for {                                                           // 循环头 @0xd2d754
			select { // selectgo CALL 0x450080 @0xd2d7d7（2 recv case：scase[0]=eventChan elem=&[RSP+0xc8]、scase[1]=errorChan elem=&err@[RSP+0xe0]；block=true）
			case err := <-errorChan: // chosen!=0 → @0xd2d83d
				return err // 出口先跑 defer func1.2 @0xd2d86d（CALL RAX）——连接断开/读错误触发重连循环收尾
			case msg := <-eventChan: // chosen==0 → @0xd2d7e5，msg=[RSP+0xc8]
				msg.Comment = podIp // Event.Comment 三字组 [msg+0x78]/[msg+0x80]/[msg+0x88] @0xd2d7f3-0xd2d835（fork 特有）
				handler(msg)        // CALL RCX @0xd2d752（handler=捕获 +0x30；同步调用——handler 阻塞即阻塞整个重试循环）
			}
		}
	}
	if c.ReconnectStrategy == nil { // iface tab 判空 [c+0x18] @0xd2d1a8-0xd2d1ad
		eb := backoff.NewExponentialBackOff()                        // CALL 0xd2c300 @0xd2d1cc（零参）；ExponentialBackOff→BackOff itab 0x1afb7c0 静态装配 @0xd2d1da
		return backoff.RetryNotify(operation, eb, c.ReconnectNotify) // CALL 0xd2c960 @0xd2d1e9（notify=[c+0x48] @0xd2d1d6；默认策略不写回字段，fork 差异见头注）
	}
	return backoff.RetryNotify(operation, c.ReconnectStrategy, c.ReconnectNotify) // CALL 0xd2c960 @0xd2d1c0（iface tab/data=[c+0x18]/[c+0x20] @0xd2d1a6/0xd2d1af；notify=[c+0x48] @0xd2d1b3）
}

// Reconstruction of FUNC-0xd2d980 (P06-B16) — evidence: analysis.md (E2/E5); R-state: R06
// client.go:234。读循环派生器（53 指令；唯一入边 SubscribeWithContext.func1 @0xd2d607）：两条
// 无缓冲通道（makechan ×2 @0xd2d9a5/0xd2d9b8）+ go 语句派生读循环 goroutine（newobject(funcval
// 包装 {F;c;reader;outCh;erChan} 0x104e2a0,40B) CALL @0xd2d9c9、F=0xd2da80 @0xd2d9ce-0xd2d9d5、
// 四捕获 @0xd2da20-0xd2da2c 经 gcWriteBarrier4 @0xd2d9f8、newproc CALL 0x448540 @0xd2da30），
// 通道返回给 func1 供 select 消费。断线后 func1 返回错误交上层 backoff 重连，重连时再次进入
// 本函数创建全新通道与 goroutine。
func (c *Client) startReadLoop(reader *EventStreamReader) (<-chan *Event, <-chan error) {
	outCh := make(chan *Event) // makechan(chan *Event 0xf3f040,buf=0) CALL 0x40a300 @0xd2d9a5
	erChan := make(chan error) // makechan(chan error 0xf3e140,buf=0) CALL @0xd2d9b8——两通道均无缓冲（同步会合）
	go func() {                // FUNC-0xd2da80（client.go:237，读循环 goroutine 根蹦床；funcval 包装 40B 堆分配=newobject @0xd2d9c9，捕获形折叠）
		// Reconstruction of FUNC-0xd2da80 (P06-B16) — evidence: analysis.md (E2/E3); R-state: R06
		// client.go:237。goroutine 根（24 指令）：解包 funcval 四捕获 @0xd2da97-0xd2daa3 后
		// CALL readLoop 0xd2dae0 @0xd2daa7（RAX..RDI 四参直传）；返回值（无）弃置——readLoop
		// 的错误只经 erChan 通知。panic.argp 守卫 @0xd2dab9-0xd2dac6 为编译器 goroutine 体惯例。
		c.readLoop(reader, outCh, erChan) // 唯一语句：goroutine 生命期=readLoop 生命期
	}()
	return outCh, erChan // RAX=[RSP+0x10],RBX=[RSP+0x18] @0xd2da35-0xd2da3a
}

// Reconstruction of FUNC-0xd2dae0 (P06-B16) — evidence: analysis.md (E2/E3/E5); R-state: R06
// client.go:241。事件读循环主体（159 指令；唯一入边 startReadLoop.func1 @0xd2daa7，常驻读
// goroutine）：逐块 ReadEvent→processEvent 解析→LastEventID 维护→outCh 投递；EOF 发 nil error
// （干净关闭=正常终局，fork 差异——上游发 io.EOF 本身）；异常断开走 disconnectcb+原错误上抛。
func (c *Client) readLoop(reader *EventStreamReader, outCh chan *Event, erChan chan error) {
	for { // 循环头 @0xd2db0b
		line, err := reader.ReadEvent() // CALL 0xd2f5a0 @0xd2db13（RAX=line.ptr/RBX=len/RCX=cap/RDI=err.tab/RSI=err.data）
		if err != nil {                 // TEST RDI @0xd2db22 → 0xd2dd05
			if err == io.EOF { // err.tab 快比较 [io.EOF 全局 0x2242e10].tab @0xd2dd05；ifaceeq 全等 CALL 0x408980 @0xd2dd20（io.EOF=errorString{s:"EOF"} itab 0x1af6540）
				erChan <- nil // 静态全零 16B @0x1af1490 装载 @0xd2dd5d；chansend1 CALL @0xd2dd69——发送 nil error（E2 直证；func1 select 收到后以 nil 返回 RetryNotify=「成功」终局，fork 差异见文件头）
				return        // @0xd2dd6e
			}
			if c.disconnectcb != nil { // funcval 判空 [c+0x28] @0xd2dd31
				c.Connected = false // [c+0x91]=0 @0xd2dd38
				c.disconnectcb(c)   // funcval 解引用 CALL @0xd2dd46（RAX=c）
			}
			erChan <- err // chansend1(erChan,&err@[RSP+0x68]) CALL @0xd2dd52；return——异常断开上抛触发上层重连
			return
		}
		if !c.Connected && c.connectedcb != nil { // Connected=[c+0x91] @0xd2db33；connectedcb=[c+0x30] @0xd2db3c
			c.Connected = true // [c+0x91]=1 @0xd2db52
			c.connectedcb(c)   // funcval 解引用 CALL @0xd2db63（RAX=c；event/err 三暂存 @0xd2db43-0xd2db74）——首次成功读取触发连接建立通知
		}
		event, err := c.processEvent(line) // CALL 0xd2e5a0 @0xd2db91（RAX=c,RBX/RCX/RDI=line 三字）
		if err == nil {                    // TEST RBX（err.tab）@0xd2dba5；非 nil 错误静默丢弃该块（processEvent 除空消息外恒 nil，见该函数）
			if len(event.ID) == 0 { // [event+0x20]（ID len 槽）@0xd2dbca-0xd2dbd1
				if v, ok := c.LastEventID.Load().([]uint8); ok { // Load 内联：[c+0x70] tab @0xd2dbe5；nil/firstStoreInProgress 哨兵 0x2298dce @0xd2dbee-0xd2dc11；[]uint8 rtype 0xf293e0 断言 @0xd2dc20 → {ptr,len,cap} 解出
					event.ID = v // [event+0x18]/[+0x20]/[+0x28] @0xd2dc41-0xd2dc67（gcWriteBarrier2 CALL @0xd2dc57）——无 id 块回填上次 id（重连续传定位）
				}
			} else {
				c.LastEventID.Store(event.ID) // convTslice(event.ID 三字) CALL @0xd2dc75；Value.Store(&c.LastEventID,iface{0xf293e0,ptr}) CALL @0xd2dc93——跨 goroutine 原子写
			}
			if len(event.ID) != 0 || len(event.Data) != 0 || len(event.Event) != 0 || len(event.Retry) != 0 { // 四 len 槽联判 [event+0x20]/[+0x38]/[+0x50]/[+0x68] @0xd2dcb3-0xd2dcce
				outCh <- event // chansend1(outCh,&event) CALL @0xd2dce0——全空事件（仅注释/心跳）丢弃不投递；无缓冲通道背压读循环
			}
		}
	}
}

// Reconstruction of FUNC-0xd2ddc0 (P06-B16) — evidence: analysis.md (E2/E3/E5); R-state: R06
// client.go:320。HTTP 请求构造与执行（394 指令；唯一入边 func1 @0xd2d350，实参恒 stream=""）：
// Background 起底→WithContext 覆盖（内联展开，nil ctx panic 串与 stdlib 同源）→流名查询参数分支
// （本调用点不可达，asm 原样保留）→三 SSE 必需头→Last-Event-ID 续传头→用户自定义 Headers→
// Connection.Do 执行。
func (c *Client) request(ctx context.Context, stream string) (*http.Response, error) {
	req, err := http.NewRequestWithContext(context.Background(), c.Method, c.URL, c.Body) // NewRequestWithContext CALL 0x7a0980 @0xd2de48；context.Background() 内联常量（itab 0x1b007b0 backgroundCtx+zerobase 0x2298dc0）@0xd2de2a-0xd2de38；c.Method=[c+0xa0]/[c+0xa8]、c.URL=[c+0x60]/[c+0x68]、c.Body=[c+0x98]（bytes.Buffer→io.Reader itab 0x1af6aa0）逐项装配
	if err != nil {                                                                       // TEST RBX @0xd2de4d → 0xd2e40e（resp=nil）
		return nil, err
	}
	r2 := req.WithContext(ctx) // (*Request).WithContext 全量内联：ctx.tab 判空 → gopanic("nil context"@0x10f8bcc/11) CALL @0xd2e544-0xd2e552（stdlib 同源 panic 文本）；newobject(http.Request 0x10b9180) CALL @0xd2de6e；Method.ptr 手工拷 @0xd2deaf-0xd2deb2；余量 wbMove CALL @0xd2dea0+duffcopy @0xd2deca；r2.ctx=[r2+0xe8]/[+0xf0]=ctx @0xd2dedb/0xd2df10
	if stream != "" {          // [RSP+0x180] @0xd2df20（func1 恒传 ""，分支运行期不可达——asm 原样保留）
		q := r2.URL.Query()                       // CALL 0x58f400 @0xd2df30（r2.URL=[r2+0x10]）
		q["stream"] = append(q["stream"], stream) // mapassign_faststr("stream"@0x10efff2/6) CALL @0xd2df51；growslice CALL @0xd2df80
		r2.URL.RawQuery = q.Encode()              // Encode CALL @0xd2e003 → RawQuery=[r2.URL+0x60]/[+0x68] @0xd2e011/0xd2e030
	}
	r2.Header.Set("Cache-Control", "no-cache")                   // CanonicalMIMEHeaderKey("Cache-Control"@0x10facc1/13) CALL @0xd2e050；[1]string{"no-cache"@0x10f54a7/8} @0xd2e076；mapassign CALL @0xd2e0a4
	r2.Header.Set("Accept", "text/event-stream")                 // ("Accept"@0x10f255a/6；"text/event-stream"@0x10ff5cc/17) @0xd2e104-0xd2e160
	r2.Header.Set("Connection", "keep-alive")                    // ("Connection"@0x10f7a3e/10；"keep-alive"@0x10f7ade/10) @0xd2e1c0-0xd2e214
	if v, ok := c.LastEventID.Load().([]uint8); ok && v != nil { // Load 内联 @0xd2e263-0xd2e2b3（哨兵/rtype 断言同 readLoop）；v.ptr!=nil @0xd2e2e0——空 id 不发续传头
		r2.Header.Set("Last-Event-ID", string(v)) // slicebytetostring CALL @0xd2e302；("Last-Event-ID"@0x10faf72/13) @0xd2e320；mapassign CALL @0xd2e38b
	}
	for k, v := range c.Headers { // mapiterinit(c.Headers@c+0x40) CALL @0xd2e3d5；hiter 96B duffzero @0xd2e3ef；mapiternext @0xd2e424
		r2.Header.Set(k, v) // CanonicalMIMEHeaderKey(k) CALL @0xd2e46c；newobject([1]string) + mapassign CALL @0xd2e4d7——规范化键名后逐一 Set
	}
	return c.Connection.Do(r2) // [c+0x58] 解引用 → (*http.Client).Do CALL 0x761960 @0xd2e536
}

// payload —— SSE 行字段载荷提取（processEvent 各 case 内联复用；本构建无独立 pclntab 符号=
// 编译器全量内联自证，按上游 v2 同名助手形状重建）。语义逐坐标 asm 直证（ID 分支 0xd2ee49-0xd2ef70，
// 其余三分支同构）：行短于 header（或 nil）→ 行原样；否则剥 header 前缀 → 可选剥一个前导空格
// （CMP 0x20 @0xd2ee80）→ 可选剥一个尾 '\n'（CMP 0xa @0xd2eea5）→ make(len)+memmove 精确拷贝
// 返回（cap==len，CALL 0x4556e0/0x474a60 @0xd2eee0/0xd2ef20）；空载荷返回 nil（XOR 三清零
// @0xd2eeb8-0xd2eebc）。
func payload(line, header []byte) []byte {
	var b []byte
	if line != nil && len(line) >= len(header) {
		b = line[len(header):]
		if len(b) > 0 && b[0] == ' ' { // 单个前导空格
			b = b[1:]
		}
		if len(b) > 0 && b[len(b)-1] == '\n' { // 单个尾 '\n'
			b = b[:len(b)-1]
		}
	} else {
		b = line
	}
	if len(b) == 0 {
		return nil
	}
	out := make([]byte, len(b))
	copy(out, b)
	return out
}

// Reconstruction of FUNC-0xd2e5a0 (P06-B16) — evidence: analysis.md (E2/E5); R-state: R06
// client.go:351。SSE 事件块解析（686 指令，本批最大；唯一入边 readLoop @0xd2db91）：按 CR/LF
// 切行（FieldsFunc 谓词=processEvent.func1，FUNC-0xd31f80）后按 SSE 字段装配 Event（五字段全
// []uint8）；可选 EncodingBase64 解码 Data（解码错误被吞——Errorf 结果从未返回，asm @0xd2f13a
// 用 n 覆盖，唯一 RET 路径 err=nil）；':' 开头注释行无分支匹配自然丢弃；空消息返回
// (nil,"event message was empty")（fork 差异——上游 "Event message was nil"）。
func (c *Client) processEvent(msg []byte) (*Event, error) {
	e := new(Event)    // newobject(Event 144B) CALL @0xd2e5dd-0xd2e5e4
	if len(msg) == 0 { // TEST RBX @0xd2e5f1
		return nil, errors.New("event message was empty") // newobject(errorString 0xfc1a20) CALL @0xd2e626 起；串 "event message was empty"@0x110735c/0x17 @0xd2e63a-0xd2e658；itab 0x1af6540
	}
	for _, line := range bytes.FieldsFunc(msg, func(r rune) bool { // FieldsFunc CALL 0x5180e0 @0xd2e615；字段 24B 步进 @0xd2e659
		// Reconstruction of FUNC-0xd31f80 (P06-B16) — evidence: analysis.md (E2); R-state: R06
		// client.go:360。FieldsFunc 谓词（8 指令/32B，静态 funcval 0x19bfcc0 无捕获=.rodata 直读
		// 8B 仅代码指针自证；叶函数无栈检查）：按 LF/CR 切行（兼容 \r\n）。上游 v2 同位置按 NUL 切，
		// fork 改真实换行（E4 推断 B）。
		return r == '\n' || r == '\r' // CMP EAX,0xa @0xd31f80；CMP EAX,0xd + SETZ @0xd31f8c-0xd31f8f
	}) {
		switch {
		case bytes.HasPrefix(line, headerID): // "id:"——memequal CALL @0xd2e6b9（len 闸 @0xd2e6a3）；ID 分支 @0xd2ee49 起
			e.ID = payload(line, headerID) // payload 内联体 @0xd2ee49-0xd2ef70：headerID.len=[0x2245d48] @0xd2ee4e；growslice CALL @0xd2eee0+memmove CALL @0xd2ef20；e.ID 三字组 [e+0x18]/[+0x20]/[+0x28] @0xd2ef70/0xd2ef35/0xd2ef41（wb2 @0xd2ef58）
		case bytes.HasPrefix(line, headerData): // "data:"——memequal CALL @0xd2e716
			e.Data = append(e.Data, payload(line, headerData)...) // Data 分支 @0xd2ec4f 起：growslice CALL @0xd2ed0e/0xd2ed88+memmove @0xd2edd0——逐 data 行以 '\n' 连接
			e.Data = append(e.Data, '\n')                         // 尾插 '\n' @0xd2e868-0xd2e8b4 同型 growslice @0xd2e89a
		case headerData[len(headerData)-1] == ':' && bytes.Equal(line, headerData[:len(headerData)-1]): // 裸 "data" 行（无值）：':' 闸 @0xd2e755（byte 0x3a 入栈）；尾字符 memequal @0xd2e7b2；整行等长 memequal @0xd2e823
			e.Data = append(e.Data, '\n') // 无值 data 行=空数据行 @0xd2e868-0xd2e8b4
		case bytes.HasPrefix(line, headerEvent): // "event:"——memequal CALL @0xd2e916/0xd2e976
			e.Event = payload(line, headerEvent) // Event 分支 @0xd2ea51 起：growslice @0xd2ea51+memmove @0xd2ea8d → e.Event [e+0x48]/[+0x50]/[+0x58] @0xd2ec26
		case bytes.HasPrefix(line, headerRetry): // "retry:"——memequal CALL @0xd2eb 前段
			e.Retry = payload(line, headerRetry) // Retry 分支 @0xd2eb9a 起：growslice @0xd2eb9a+memmove @0xd2ebd6 → e.Retry [e+0x60]/[+0x68]/[+0x70] @0xd2eadd
		}
	}
	if n := len(e.Data); n > 0 && e.Data[n-1] == '\n' { // 尾部 '\n' 裁剪：memequal(&0x0a) @0xd2efef
		e.Data = e.Data[:n-1] // len 收缩 @0xd2f029-0xd2f04a
	}
	if c.EncodingBase64 { // [c+0x90] @0xd2f056
		buf := make([]byte, base64.StdEncoding.DecodedLen(len(e.Data))) // StdEncoding=[0x2261cc8]；DecodedLen 双分支（padChar@+0x140==-1）@0xd2f06d-0xd2f096；makeslice(uint8 0xf3a800) CALL @0xd2f0ac
		n, err := base64.StdEncoding.Decode(buf, e.Data)                // CALL 0x4bc140 @0xd2f0e8
		if err != nil {
			_ = fmt.Errorf("failed to decode event message: %s", err) // 死调用：格式串@0x1116cf6/0x22 @0xd2f119-0xd2f135；CALL 0x4fd300 @0xd2f135——返回值被 n 覆盖 @0xd2f13a（E2 直证；除空消息外恒返回 nil error）
		}
		e.Data = buf[:n] // e.Data 三字组 [e+0x30]/[+0x38]/[+0x40] @0xd2f154-0xd2f187
	}
	return e, nil // RAX=e,RBX/RCX=0 @0xd2f190-0xd2f1a0
}
