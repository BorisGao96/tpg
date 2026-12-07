// Reconstruction of app/pkg/r3labs/sse — MOD-038 stream.go 子族（P07-B30 交付轮，8 函数全量 +
// Stream 类型重建，零占位零偏差）。
// 语义依据（P06-B16 五件套，逐函数坐标见函数头注释；报告面冻结于 R01，R02+ 状态推进由登记轮执行）：
//
//	analysis/function_reports/FUNC-0xd313e0, FUNC-0xd317a0, FUNC-0xd31460, FUNC-0xd31e20,
//	    FUNC-0xd314c0, FUNC-0xd31520, FUNC-0xd31560, FUNC-0xd31740/
//	    {analysis.md,disassembly.asm,metadata.json,evidence.json,pseudocode_ghidra.c}
//
// 函数映射（DWARF id → 源码折叠关系；func1/func2/func1.1 为 go 语句编译器形态，折叠为闭包字面量，
// 不设顶层函数）：
//
//	(*Stream).run              stream.go:50 （FUNC-0xd313e0，29 指令/128B 槽位）— 泵启动器
//	(*Stream).run.func1        stream.go:51 （FUNC-0xd317a0，351 指令/1664B）— 泵主体 select 四路分发，
//	                            折叠为 go 闭包字面量（静态 funcval 0x19bfcc8 无捕获，ELF .rodata 直读自证）
//	(*Stream).run.func2        stream.go:51 （FUNC-0xd31460，23 指令/96B）— go 语句蹦床（编译器生成：
//	                            newproc 需无参 funcval 而闭包需接收者，{F;X0;X1} 包装桥接；g._panic.argp
//	                            跨 go 边界重定位为 recover 支持惯例，动因推断 B 级）——go 源级语义天然涵盖
//	(*Stream).run.func1.1      stream.go:69 （FUNC-0xd31e20，25 指令/96B）— OnUnsubscribe go 蹦床，
//	                            折叠为 go str.OnUnsubscribe(str.ID, subscriber)
//	(*Stream).close            stream.go:91 （FUNC-0xd314c0，23 指令/96B）— sync.Once 幂等关闭闸
//	(*Stream).close.func1      stream.go:92 （FUNC-0xd31520，13 指令/64B）— Once 回调 close(quit)
//	(*Stream).addSubscriber    stream.go:107（FUNC-0xd31560，103 指令/480B）— 订阅注册
//	(*Stream).addSubscriber.func1 stream.go:123（FUNC-0xd31740，25 指令/96B）— OnSubscribe go 蹦床
//
// 类型重建（本批核心新面）：Stream —— DWARF 结构 <17364b> byte_size=136 全表直证 + asm 偏移
// 逐字段吻合（无凭记忆补全）；字段序交叉核对上游仅作旁证，一切以 ELF/DWARF 为准（逐字段证据
// 坐标见类型注释段）。并发模型：subscribers 切片与 Eventlog 归泵 goroutine（run.func1）单线程
// 所有，跨 goroutine 交接全经 register/deregister/event/quit 四 channel（confinement 代替互斥）；
// subscriberCount 为共享原子计数（HTTP goroutine +1 @0xd31586 / 泵 −1 @0xd31ad0、清零 @0xd31a79，
// 全部 LOCK 前缀指令，无数据竞争；计数与注册非事务性——+1 先于泵 append、deregister 未命中不
// 回退——登记为语义时序观察项）。
//
// 已知语义观察项（asm 直证，批次 P10 候选评审）：① deregister case 对未在册订阅者（idx=-1）
// 仍触发 OnUnsubscribe（@0xd31ac0 JZ 直达 @0xd31cac）；② 对订阅者 connection/removed 的
// chansend1 为裸阻塞发送，慢订阅者消费停滞时阻塞泵整条流水线；③ AutoReplay 开且流长期存活时
// 事件日志单调增长（Clear 零调用方）。
//
// 依赖：纯标准库 net/url/sync/sync/atomic；reconstruction/go.mod 零改动。
//
// §12 注记：本文件不含任何真实凭据/内网地址；零敏感面。
package sse

import (
	"net/url"
	"sync"
	"sync/atomic"
)

// Stream —— SSE 事件流（类型重建，本批核心新面）。
//
// 字段表（逐字段证据坐标，全部 ELF/DWARF 直证；DWARF 结构 DIE <17364b> byte_size=136，
// rtype 0x1f64c0；asm 偏移见 run.func1/addSubscriber/close 各坐标注）：
//
//	ID              string                    @+0x00（run.func1 OnSubscribe/OnUnsubscribe 装配 [str+0]/[str+8] @0xd316e9/0xd31d56）
//	event           chan *Event               @+0x10（select scase 装载 [str+0x10] @0xd317e5）
//	quit            chan struct{}             @+0x18（scase @0xd317f5；close.func1 [str+0x18] @0xd31532；DWARF 类型 0x8c882=chan struct{}）
//	quitOnce        sync.Once                 @+0x20（16B：close 快路径 done 读 [str+0x20] @0xd314e7）
//	register        chan *Subscriber          @+0x30（scase @0xd317c5；addSubscriber chansend1 [str+0x30] @0xd3163e）
//	deregister      chan *Subscriber          @+0x38（scase @0xd317d5；addSubscriber 装配 sub.quit=str.deregister [str+0x38] @0xd315bb）
//	subscribers     []*Subscriber             @+0x40（24B；泵 append/删除/广播；DWARF []*Subscriber 匿名 slice <17376f>）
//	Eventlog        EventLog                  @+0x58（24B；Add/Replay 以 &str.Eventlog=LEA [str+0x58] @0xd318bb/0xd319ae）
//	subscriberCount int32                     @+0x70（三处访问全原子指令：XADD @0xd31586/0xd31ad0、XCHG @0xd31a79；DWARF <0x77d3f>=int32）
//	AutoReplay      bool                      @+0x74（Add/Replay 双门控 @0xd318b5/0xd319a4）
//	isAutoStream    bool                      @+0x75（addSubscriber removed 门控 @0xd315fe）
//	OnSubscribe     func(string, *Subscriber) @+0x78（@0xd31651；DWARF <0x1735b4> func(string,*Subscriber)）
//	OnUnsubscribe   func(string, *Subscriber) @+0x80（@0xd31cac）
//
// 0x76-0x77 为对齐填充；总 136B=0x88（DWARF byte_size 直证）。
type Stream struct {
	ID              string                    // +0x00
	event           chan *Event               // +0x10
	quit            chan struct{}             // +0x18
	quitOnce        sync.Once                 // +0x20
	register        chan *Subscriber          // +0x30
	deregister      chan *Subscriber          // +0x38
	subscribers     []*Subscriber             // +0x40
	Eventlog        EventLog                  // +0x58
	subscriberCount int32                     // +0x70 原子维护（跨 goroutine）
	AutoReplay      bool                      // +0x74
	isAutoStream    bool                      // +0x75
	OnSubscribe     func(string, *Subscriber) // +0x78
	OnUnsubscribe   func(string, *Subscriber) // +0x80
}

// Subscriber —— SSE 订阅者（类型重建，本批核心新面之一）。
//
// 字段表（DWARF 结构 DIE <173377> byte_size=40 全表直证，rtype 0x1a7f60；asm 偏移见
// addSubscriber/Replay/func1 各坐标注）：
//
//	quit       chan *Subscriber @+0x00（DWARF typedef 0x17340b=chan *Subscriber；addSubscriber 装配
//	                             为 str.deregister @0xd315bb/0xd315ee——func1 的 sub.quit<-sub 断开
//	                             信号由此路由到泵 deregister case，跨函数语义要点）
//	connection chan *Event      @+0x08（64 缓冲；Replay/泵广播的投递目标、ServeHTTP 主循环的消费源）
//	removed    chan struct{}    @+0x10（isAutoStream 门控创建，缓冲 1；func1 等待移除确认）
//	eventid    int              @+0x18（Last-Event-ID 解析结果，Replay 补投比较基准 [s+0x18] @0xd2f903）
//	URL        *net/url.URL     @+0x20（订阅来源 URL，ServeHTTP 传入 r.URL @0xd2fee4）
//
// 落位披露：DWARF 类型 DIE 不携带 decl_file 属性（readelf 直证，同 Event/Server），落 stream.go
// 依据=订阅者生命周期与 Stream 绑定（addSubscriber 创建、泵持有）+上游同名包交叉核对（旁证级）。
type Subscriber struct {
	quit       chan *Subscriber // +0x00
	connection chan *Event      // +0x08
	removed    chan struct{}    // +0x10
	eventid    int              // +0x18
	URL        *url.URL         // +0x20
}

// Reconstruction of FUNC-0xd313e0 (P06-B16) — evidence: analysis.md (E2/E5); R-state: R06
// stream.go:50。泵 goroutine 启动器（29 指令；唯一入边 (*Server).CreateStream @0xd30920）：
// go 语句编译为两级包装——newobject(funcval 包装 {F;X0;X1} 类型 0x1002480,size 24 ELF 直读)
// CALL 0x412380 @0xd313fa；F=run.func2 蹦床 0xd31460 @0xd313ff-0xd31406；X0=静态 funcval
// 0x19bfcc8（.rodata 直读 8B 内容=0xd317a0=run.func1 泵闭包，无捕获自证）@0xd31409-0xd31410
// （wb1 CALL 0x473ca0 @0xd31424）；X1=接收者 str @0xd31431；newproc CALL 0x448540 @0xd31435。
// run.func2（FUNC-0xd31460）在调侧完成 g._panic.argp 跨 go 边界重定位（0xd3146e-0xd3149f）后经
// X0 funcval 间接 CALL RBX @0xd31485 进入泵闭包。源码形态铁证：funcval 为无捕获静态（.rodata 直读
// 仅 8B 代码指针）⇒ 泵闭包必为带参字面量 go func(str *Stream){...}(str)——捕获形（go func(){...}）
// 会生成 2 字堆 funcval{F,str} 直接 newproc、无蹦床，与二进制不符（go1.24.9 本地编译双形实验互证，
// 二进制为 go1.21.5 同构形态：go1.21.5 命名 run.func2 / go1.24.9 命名 gowrap1）；DWARF 原型
// run.func1(Stream * str) 的 str 参数亦直证参数形。
func (str *Stream) run() {
	go func(str *Stream) { // FUNC-0xd317a0（stream.go:51，泵主体，str 为形参非捕获）；蹦床 run.func2=FUNC-0xd31460
		// Reconstruction of FUNC-0xd317a0 (P06-B16) — evidence: analysis.md (E2/E3/E5); R-state: R06
		// stream.go:51。泵主体（351 指令/1664B）：select 四路 quit/event/deregister/register 分发；静态
		// funcval 0x19bfcc8 无捕获（ELF .rodata 直读自证）⇒ go 语句参数形折叠。配套蹦床 run.func2 =
		// Reconstruction of FUNC-0xd31460 (P06-B16) — evidence: analysis.md (E2/E3); R-state: R06
		// （编译器 newproc 桥接形态，逐坐标见 run() 函数头注 0xd3146e-0xd3149f）。
		for { // 循环尾 JMP 0xd317c5（每轮重装 scase 四通道 + 接收 elem 槽清零 @0xd317c9-0xd317e9）
			select { // 4 scase @RSP+0xd0..0x100，order @RSP+0x70：quit=[str+0x18] @0xd317f5、event=[str+0x10] @0xd317e5、deregister=[str+0x38] @0xd317d5、register=[str+0x30] @0xd317c5；selectgo CALL 0x450080 @0xd31889（ESI=4/R8D=1 @0xd31876/0xd3187b）
			case <-str.quit: // case 0 分派 TEST RAX/JZ @0xd3188e-0xd31891
				for i := 0; i < len(str.subscribers); i++ { // 条件 len 每轮重读 [str+0x48] @0xd319e0（体内 closechan/chansend1 调用后编译器重钉）
					close(str.subscribers[i].connection)   // conn=[sub+0x8] @0xd319f7；closechan CALL 0x40ada0 @0xd31a00
					if str.subscribers[i].removed != nil { // removed=[sub+0x10] @0xd31a23；TEST/JZ @0xd31a27/0xd31a2a；边界重钉 panicIndex CALL 0x474060 @0xd31a98（CMP/JNC @0xd31a16/0xd31a19）
						str.subscribers[i].removed <- struct{}{} // 发送哑元槽 &[RSP+0x40] @0xd31a2f；chansend1 CALL 0x40a4e0 @0xd31a34（边界重钉 @0xd31a4d→panicIndex CALL @0xd31a90）
						close(str.subscribers[i].removed)        // [sub+0x10] 重载 @0xd31a57；closechan CALL 0x40ada0 @0xd31a60
					}
				}
				atomic.StoreInt32(&str.subscriberCount, 0) // XCHG dword [str+0x70],EAX（EAX=0）@0xd31a79
				str.subscribers = str.subscribers[:0]      // 仅 len 清零 [str+0x48]=0 @0xd31a7c，ptr/cap 保留——源码为 [:0] 复位而非 nil（asm 直证；RET @0xd31a8c）
				return
			case event := <-str.event: // case 1 分派 CMP 1/JNZ @0xd31897-0xd3189b；elem=[RSP+0xb8]→暂存 [RSP+0x90] @0xd3189d-0xd318a5
				if str.AutoReplay { // CMP byte [str+0x74],0 @0xd318b5；JZ @0xd318b9
					str.Eventlog.Add(event) // &str.Eventlog=LEA RCX,[RAX+0x58] @0xd318bb；CALL 0xd2f6e0 @0xd318c2
				}
				for i := 0; i < len(str.subscribers); i++ { // 循环条件 len 装载一次暂存 [RSP+0x68] @0xd318cf-0xd318d3（编译器形态注记：与 quit case 的每轮重读不对称；chansend1 不改 subscribers，两形态在合法程序下观测等价）；索引边界用现读 len 重钉 @0xd31de9-0xd31df0（越界 panicIndex CALL 0x474060 @0xd31df8）
					str.subscribers[i].connection <- event // conn=[sub+0x8] @0xd31db2；发送值=&event LEA RBX,[RSP+0x90] @0xd31db6；chansend1 CALL 0x40a4e0 @0xd31dc1（裸阻塞——慢订阅者停滞时阻塞泵，观察项 ②）
				}
			case subscriber := <-str.deregister: // case 2 分派 CMP 2/JNZ @0xd318e0-0xd318e4；elem=[RSP+0xc0] @0xd318e6
				idx := -1                           // 未命中置 -1 MOV RAX,-1 @0xd31ab0
				for i, s := range str.subscribers { // 查找：subs ptr/len 装载一次 @0xd318f6-0xd318fa（体内无调用，快照即现值）；逐项 CMP [subs+i*8],sub @0xd31aa9
					if s == subscriber {
						idx = i
						break
					}
				}
				if idx >= 0 { // CMP RAX,-1 @0xd31ac0；JZ 直达 OnUnsubscribe @0xd31ac4（未在册退订不回退计数——观察项 ①前置）
					atomic.AddInt32(&str.subscriberCount, -1) // EBX=-1 @0xd31acb；LOCK XADD dword [str+0x70],EBX @0xd31ad0
					close(str.subscribers[idx].connection)    // conn=[sub+0x8] @0xd31af6；closechan CALL 0x40ada0 @0xd31b00（越界 panicIndex CALL 0x474060 @0xd31d98，CMP/JNC @0xd31b16/0xd31b19）
					if str.subscribers[idx].removed != nil {  // removed=[sub+0x10] @0xd31b27；TEST/JZ @0xd31b2b/0xd31b2e
						str.subscribers[idx].removed <- struct{}{} // 发送哑元 &[RSP+0x40] @0xd31b33；chansend1 CALL 0x40a4e0 @0xd31b38（边界 @0xd31b51→panicIndex CALL @0xd31d90）
						close(str.subscribers[idx].removed)        // [sub+0x10] 重载 @0xd31b5f；closechan CALL 0x40ada0 @0xd31b66
					}
					str.subscribers = append(str.subscribers[:idx], str.subscribers[idx+1:]...) // 删除=切片拼接：[:idx] 上界越界 panicSliceAcap CALL 0x4740e0 @0xd31d88（CMP/JA @0xd31b80/0xd31b83）；[idx+1:] 下界 panicSliceB CALL 0x474120 @0xd31d80（CMP/JC @0xd31b91/0xd31b94）；cap 不足→growslice(elem=*Subscriber 0xf816a0 rtype.size=8 @0xd31bee) CALL 0x4556e0 @0xd31bf5；typedslicecopy CALL 0x418c60 @0xd31c53（类型字 LEA RAX,[0xf816a0] @0xd31c49）；len/cap/ptr 回写 [str+0x48]/[str+0x50]/[str+0x40] @0xd31c65/0xd31c6e/0xd31c9d（wb2 CALL 0x473cc0 @0xd31c85）
				}
				if str.OnUnsubscribe != nil { // [str+0x80] @0xd31cac；TEST/JZ @0xd31cb3/0xd31cb6——idx=-1 亦执行（未在册退订仍通知业务层，asm 直证观察项 ①）
					go str.OnUnsubscribe(str.ID, subscriber) // newobject(包装 {F;X0;X1 string;X2} 0x1026ec0,size 40) CALL 0x412380 @0xd31ce0；F=run.func1.1(FUNC-0xd31e20) LEA RCX,[0xd31e20] @0xd31ce5；X0=OnUnsubscribe funcval @0xd31d12（wb1 @0xd31d02）；X1=ID string [str+0]/[str+8] @0xd31d56/0xd31d1b（wb2 @0xd31d3a）；X2=sub [RSP+0x80] @0xd31d5a；newproc CALL 0x448540 @0xd31d60
					// Reconstruction of FUNC-0xd31e20 (P06-B16) — evidence: analysis.md (E2/E3); R-state: R06
					// stream.go:69。OnUnsubscribe go 蹦床（25 指令/96B，编译器形态）——下行 go 语句的 newproc
					// 桥接（go 源级语义天然涵盖，逐坐标见行内钉）。
				}
			case subscriber := <-str.register: // case 3 兜底分派（CMP 1/2 均未中）@0xd31905；elem=[RSP+0xc8] @0xd31918
				str.subscribers = append(str.subscribers, subscriber) // len+1 @0xd3190d-0xd31915；cap 不足→growslice(elem=*Subscriber 0xf816a0 @0xd31939) CALL 0x4556e0 @0xd31940；cap/ptr/len 回写 [str+0x50]/[str+0x40]/[str+0x48] @0xd3194d/0xd3196a/0xd31981（wb2 @0xd3195a/0xd3198e）；尾写 [R9+RBX*8-8]=sub @0xd3199f
				if str.AutoReplay {                                   // CMP byte [str+0x74],0 @0xd319a4；JZ 直回循环头 @0xd319a8
					str.Eventlog.Replay(subscriber) // &str.Eventlog=LEA RCX,[RAX+0x58] @0xd319ae；RBX=sub @0xd319b2；CALL 0xd2f8a0 @0xd319b8
				}
			}
		}
	}(str) // FUNC-0xd31e20（stream.go:69）为 OnUnsubscribe go 蹦床的编译器形态（与 addSubscriber.func1 同构，逐指令同型）：argp 重定位 g._panic=[R14+0x20] @0xd31e2e、CMP/重定位 @0xd31e61/0xd31e67、X0 funcval 解引用后 CALL RDI @0xd31e4d——go 源级语义涵盖
}

// Reconstruction of FUNC-0xd314c0 (P06-B16) — evidence: analysis.md (E2/E5); R-state: R06
// stream.go:91。幂等关闭闸（23 指令；入边 ×2：(*Server).Close @0xd30760、(*Server).RemoveStream
// @0xd30ce0）：sync.Once.Do 内联快路径——receiver nil 防护 TEST byte [RAX],AL @0xd314ce；done
// 快路径读 [str+0x20] @0xd314e7（quitOnce @+0x20 DWARF 证实，done 为 Once 首字段 uint32）非零
// 直返 @0xd314ec；慢路径 doSlow CALL 0x47f080 @0xd314f7（o=ADD RAX,0x20 @0xd314ee；f=栈上 funcval
// {F=close.func1 @0xd314d6, 捕获 str @0xd314e2} @0xd314f2）。Once 保证多 goroutine 并发 close
// 只 close(str.quit) 一次——重复 close channel 会 panic，Once 是唯一防线。
func (str *Stream) close() {
	str.quitOnce.Do(func() { // FUNC-0xd31520（stream.go:92，Once 回调，栈上 funcval 经 doSlow 指针调用）
		// Reconstruction of FUNC-0xd31520 (P06-B16) — evidence: analysis.md (E2/E3); R-state: R06
		// stream.go:92。Once 回调（13 指令/64B）：捕获 str 的栈上 funcval 经 doSlow 指针调用，
		// close(str.quit) 触发泵 quit case 全订阅者清算。
		close(str.quit) // 捕获解引用 [RDX+0x8] @0xd3152e；quit=[str+0x18]（chan struct{}）@0xd31532；closechan CALL 0x40ada0 @0xd31536——close 使泵 select 的 <-str.quit case 就绪，触发全订阅者清理与泵退出
	})
}

// Reconstruction of FUNC-0xd31560 (P06-B16) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// stream.go:107。订阅注册（103 指令；唯一入边 (*Server).ServeHTTP @0xd2fef3）：原子计数+1 →
// Subscriber 装配（quit=deregister——ServeHTTP.func1 的 sub.quit<-sub 断开信号由此路由到泵
// deregister case，跨函数语义要点）→ isAutoStream 门控 removed 信号通道（缓冲 1，上游自动流
// 感知退订用）→ register channel 移交泵（channel 通信即内存发布点）→ OnSubscribe 不为 nil 时
// 独立 goroutine 异步通知业务层。计数时序观察项：+1 先于泵 append；紧随的 deregister 若先于
// append 到达则查找失配（不回退计数且仍触发 OnUnsubscribe）——计数与注册非事务性（语义时序，
// 非内存竞争；批次 P10 候选）。
func (str *Stream) addSubscriber(eventid int, url *url.URL) *Subscriber {
	atomic.AddInt32(&str.subscriberCount, 1) // EDX=1 @0xd31581；LOCK XADD dword [str+0x70],EDX @0xd31586（旧值弃用）
	connection := make(chan *Event, 64)      // chan *Event 类型 0xf3f040 rtype.size=8 @0xd3158b；缓冲 0x40 @0xd31592；makechan CALL 0x40a300 @0xd31597
	sub := &Subscriber{                      // newobject(Subscriber 0x1052f60,rtype.size=40 ELF 直读) CALL 0x412380 @0xd315a8
		eventid:    eventid,        // [sub+0x18] @0xd315b2（DWARF eventid @24）
		quit:       str.deregister, // [str+0x38] @0xd315bb → [sub+0x00] @0xd315ee（wb3 CALL 0x473ce0 @0xd315d4）
		connection: connection,     // [sub+0x08] @0xd315f1
		URL:        url,            // [sub+0x20] @0xd315f5（DWARF URL @32，*net/url.URL）
	}
	if str.isAutoStream { // CMP byte [str+0x75],0 @0xd315fe；JZ 跳过 @0xd31602
		sub.removed = make(chan struct{}, 1) // chan struct{} 类型 0xf3d400 @0xd31604；缓冲 1 @0xd3160b；makechan CALL 0x40a300 @0xd31610；[sub+0x10] @0xd31635（receiver nil 防护 TEST @0xd3161a；wb2 CALL 0x473cc0 @0xd31625）
	}
	str.register <- sub         // chan=[str+0x30] @0xd3163e；发送值=&sub LEA RBX,[RSP+0x18] @0xd31642；chansend1 CALL 0x40a4e0 @0xd31647
	if str.OnSubscribe != nil { // [str+0x78] @0xd31651；TEST/JZ @0xd31655/0xd31658
		go str.OnSubscribe(str.ID, sub) // newobject(包装 {F;X0;X1 string;X2} 0x1026ec0,size 40) CALL 0x412380 @0xd31685；F=addSubscriber.func1(FUNC-0xd31740) LEA RCX,[0xd31740] @0xd3168a；X0=OnSubscribe funcval @0xd316b1（wb1 CALL @0xd316a4）；X1=ID string [str+0]/[str+8] @0xd316e9/0xd316ba（wb2 CALL @0xd316d3）；X2=sub @0xd316ed；newproc CALL 0x448540 @0xd316f1（蹦床体内：argp @0xd3174e/0xd31787、CALL RDI @0xd3176d）
		// Reconstruction of FUNC-0xd31740 (P06-B16) — evidence: analysis.md (E2/E3); R-state: R06
		// stream.go:123。OnSubscribe go 蹦床（25 指令/96B，编译器形态）——下行 go 语句的 newproc
		// 桥接（go 源级语义天然涵盖，逐坐标见行内钉）。
	}
	return sub // @0xd316f6-0xd31700
}
