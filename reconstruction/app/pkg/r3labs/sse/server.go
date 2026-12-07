// Reconstruction of app/pkg/r3labs/sse — server.go 子族（P07-B31 交付轮，12 函数全量收官，
// 整体替换 B30 三受控占位）。
// 语义依据（P06-B16 五件套，逐函数坐标见函数头注释；报告面冻结于 R01，R02+ 状态推进由登记轮执行）：
//
//	analysis/function_reports/FUNC-0xd30760, FUNC-0xd308c0, FUNC-0xd30920, FUNC-0xd30c80,
//	    FUNC-0xd30ce0, FUNC-0xd30e20, FUNC-0xd30e80, FUNC-0xd30ee0, FUNC-0xd31040,
//	    FUNC-0xd31100, FUNC-0xd31220, FUNC-0xd31280/
//	    {analysis.md,disassembly.asm,metadata.json,evidence.json,pseudocode_ghidra.c}
//
// 函数映射（DWARF id → 源码行；四个 func1 均为 defer 解锁包装器闭包，折叠为 defer 语句字面量，
// 不设顶层函数——B31 亲核推翻简报「getStream.func1 大概率 singleflight 形态」猜测：其出边为
// RUnlock@0x4801c0 而非 map 操作，即 defer s.mu.RUnlock() 包装器，与同组三 Unlock 包装器逐指令
// 同构，差异仅目标符号）：
//
//	(*Server).Close           server.go:67 （FUNC-0xd30760，68 指令/352B 槽位）— 全流关闭+注册表清空
//	(*Server).Close.func1     server.go:69 （FUNC-0xd308c0，21 指令/96B）— defer Unlock 包装器
//	(*Server).CreateStream    server.go:78 （FUNC-0xd30920，166 指令/864B）— 流注册（幂等）+泵启动
//	(*Server).CreateStream.func1 server.go:80（FUNC-0xd30c80，21 指令/96B）— defer Unlock 包装器
//	(*Server).RemoveStream    server.go:95 （FUNC-0xd30ce0，62 指令/320B）— 单流注销
//	(*Server).RemoveStream.func1 server.go:97（FUNC-0xd30e20，21 指令/96B）— defer Unlock 包装器
//	(*Server).StreamExists    server.go:106（FUNC-0xd30e80，20 指令/96B）— 存在性谓词
//	(*Server).Publish         server.go:114（FUNC-0xd30ee0，66 指令/352B）— 阻塞广播
//	(*Server).TryPublish      server.go:131（FUNC-0xd31040，46 指令/192B）— 非阻塞广播
//	(*Server).getStream       server.go:145（FUNC-0xd31100，57 指令/288B）— 读锁流查询
//	(*Server).getStream.func1 server.go:147（FUNC-0xd31220，21 指令/96B）— defer RUnlock 包装器
//	(*Server).process         server.go:151（FUNC-0xd31280，78 指令/352B）— 事件预处理（可选 base64）
//
// Publish 签名裁定（与 FUNC-0xd30ee0 报告未决 1 的处置分歧，一切以 ELF/DWARF 为准）：本文件按
// DWARF 原型 void 落签名（pseudocode 头「DWARF original prototype: void Publish(Server * s,
// string id, Event * event)」直证 + RTTI「func (*Server) Publish(string, *sse.Event)」无返回双证），
// 不采报告面「建议按 error 处理」——asm 铁证在 void 侧：selectgo CALL 0x450080 @0xd30f8e 后无任何
// 返回值装载直落 RET @0xd30f9b（error 签名的 return nil 必产生 XOR RAX 清零，quit 分支 chosen=1
// 时无消除路径）；nil 流分支 Errorf CALL @0xd30fe1 后同样直落 RET @0xd30fee，返回寄存器恰为其
// 丢弃结果（20 处 chat_service 调用站全部 CALL 后立即弃值，E3 抽证 processMain@0xe07e87 XOR EAX,
// EAX）⇒ 源级形态=签名改 void 时遗留的死 Errorf 表达式语句（上游 v2 的 return fmt.Errorf 改造残迹，
// 推断 B）。goroutine 语言面：_publish 并发安全（流注册表全程锁内、投递走通道），死调用无副作用。
//
// 锁序列总览（外审重点 1，逐函数坐标见函数头注）：Close/CreateStream/RemoveStream 为写锁
// （sync.(*RWMutex).Lock CALL 0x480280 @0xd307a0/0xd30978/0xd30d20）+ defer Unlock（funcval
// 0xd308c0/0xd30c80/0xd30e20，open-defer 标志位 [RSP+0x27] 0→1→0 三态）；getStream 为读锁且被
// 编译器内联展开（LOCK XADD readerCount [s+0x48],1 @0xd31131；负值慢路径 SemacquireRWMutexR
// (readerSem=s+0x44) CALL 0x46f9a0 @0xd31156）+ defer RUnlock（funcval 0xd31220 @0xd31170）；
// StreamExists 无自身锁，完全委托 getStream（CALL 0xd31100 @0xd30e93）。Publish/TryPublish/process
// 不取锁：查表经 getStream 读锁、投递走通道（锁在查表后即释，逐 asm 序直证）。
//
// 自动流回收链一致性（外审重点 3）：ServeHTTP.func1（http.go，AutoStream&&!AutoReplay&&count==0 门
// @0xd3070a-0xd3071e）→ RemoveStream @0xd30730 → 本体写锁 → getStream 存在判（CMP [RAX],0
// @0xd30d6f）→ (*Stream).close @0xd30d97（quitOnce 幂等闸 FUNC-0xd314c0）→ mapdelete_faststr
// @0xd30db6。RemoveStream 不存在时静默直落 defer 运行点 @0xd30dbb——与 Close 的「遍历全关+删除」
// 共用 close() 闸，三蹦床（Close.func1/CreateStream.func1/RemoveStream.func1）归属各自宿主 defer
// 语句（装配坐标见各函数头注）。
//
// 依赖：纯标准库 encoding/base64/fmt/sync/time；reconstruction/go.mod 零改动。
//
// §12 注记：本文件 1 个字符串常量（"stream nil,id: %s"@0x10ff5ee/17）为 SSE 错误消息文本，ELF
// 直读逐字核对（坐标见 Publish 函数头注），不含任何真实凭据/内网地址。
package sse

import (
	"encoding/base64"
	"fmt"
	"sync"
	"time"
)

// Server —— SSE 服务端配置与流注册表（类型重建，P07-B30 批落位；本批字段表零改动）。
//
// 字段表（逐字段证据坐标，全部 ELF/DWARF 直证；DWARF 结构 DIE <17346a> byte_size=80，
// rtype 0x10957a0（size=80/kind=25/ptrdata=56，ExtraStar 名称串 '*sse.Server'——B30 面原引
// 0x1ea7a0 为坏坐标，R4L 复核轮独立直读纠正）；asm 偏移见 ServeHTTP/func1/本批 12 函数各坐标注）：
//
//	Headers       map[string]string         @+0x00（DWARF 类型 0x966e7=map[string]string——非
//	                                         http.Header；mapiterinit 形态直证 @0xd2fc73/0xd2fc82、
//	                                         Close/CreateStream/RemoveStream 注册表访问走 +0x30）
//	EventTTL      time.Duration             @+0x08（DWARF 0x9135a；过滤比较 [s+0x8] @0xd300f6/0xd3013a）
//	BufferSize    int                       @+0x10（DWARF 0x7777c=int；CreateStream 读 [s+0x10]
//	                                         @0xd309ee 为 event 通道缓冲——B30 预注「消费方属 server
//	                                         子族」本批兑现）
//	EncodeBase64  bool                      @+0x18（process 读 [s+0x18] @0xd31292——B31 兑现）
//	SplitData     bool                      @+0x19（写出拆分门控 [s+0x19] @0xd30195）
//	AutoStream    bool                      @+0x1a（建流门控 [s+0x1a] @0xd2fe76、func1 回收门 @0xd3070a、
//	                                         CreateStream 拷贝读 [s+0x1a] @0xd30a00）
//	AutoReplay    bool                      @+0x1b（func1 回收门 [s+0x1b] @0xd30710、CreateStream
//	                                         拷贝读 [s+0x1b] @0xd309f7）
//	OnSubscribe   func(string, *Subscriber) @+0x20（DWARF <0x1735b4>；CreateStream 拷贝读 [s+0x20]
//	                                         @0xd30a09 → str+0x78）
//	OnUnsubscribe func(string, *Subscriber) @+0x28（CreateStream 拷贝读 [s+0x28] @0xd30a12 → str+0x80；
//	                                         泵读的是 Stream.OnUnsubscribe，两字段经 CreateStream 赋值衔接）
//	streams       map[string]*Stream        @+0x30（DWARF 0x1735e6；本批四读写函数全在 muStreams
//	                                         锁内触达——Close 遍历/删除 @0xd307db、CreateStream 查/写
//	                                         @0xd309d1/0xd30b8e、RemoveStream 查/删 @0xd30d6a/0xd30db6、
//	                                         getStream 读 @0xd311a8）
//	muStreams     sync.RWMutex              @+0x38（24B → 0x38+0x18=0x50 收尾；锁布局经 getStream
//	                                             内联读锁直证：readerCount=[s+0x48] @0xd31131、
//	                                             readerSem=[s+0x44] @0xd3114b——DWARF RWMutex
//	                                             w@0/writerSem@8/readerSem@0xc/readerCount@0x10/
//	                                             readerWait@0x14 逐字段吻合）
//
// 总 80B=0x50（DWARF byte_size 直证）。
type Server struct {
	Headers       map[string]string         // +0x00
	EventTTL      time.Duration             // +0x08
	BufferSize    int                       // +0x10
	EncodeBase64  bool                      // +0x18
	SplitData     bool                      // +0x19
	AutoStream    bool                      // +0x1a
	AutoReplay    bool                      // +0x1b
	OnSubscribe   func(string, *Subscriber) // +0x20
	OnUnsubscribe func(string, *Subscriber) // +0x28
	streams       map[string]*Stream        // +0x30（锁内读写）
	muStreams     sync.RWMutex              // +0x38（24B，末字段）
}

// Reconstruction of FUNC-0xd30760 (P06-B16) — evidence: analysis.md (E2/E5); R-state: R06
// server.go:67。订阅流全量关闭（68 指令；DB 冻结入边=0——业务路径未见调用，库 API 保留）：
// 写锁覆盖遍历-关闭-删除全程，逐流经 quitOnce 幂等闸关 quit（泵 goroutine 随 select quit case
// 清算退出），注册表就地清空（range 中 delete 为 Go 合法形态，mapiternext 续行）。
func (s *Server) Close() {
	s.muStreams.Lock()          // receiver nil 防护 TEST byte [RAX],AL @0xd30791；&s.muStreams=LEA RCX,[RAX+0x38] @0xd30793（暂存 [RSP+0x38] @0xd30797）；CALL sync.(*RWMutex).Lock 0x480280 @0xd307a0
	defer s.muStreams.Unlock()  // FUNC-0xd308c0（server.go:69，defer Unlock 包装器，open-defer 栈上 funcval）：LEA RCX,[0xd308c0] @0xd307ab 入槽 [RSP+0x40]；捕获 mu=[RSP+0x38] @0xd307b7-0xd307bc；deferPtr [RSP+0xb0] @0xd307c1-0xd307c6；标志位 [RSP+0x27]=1 @0xd307ce（出口清零 @0xd30879 后 CALL RAX 运行 @0xd30889；包装器体内 Unlock CALL 0x4803e0 @0xd308e0——逐指令同构于 CreateStream.func1，差异仅捕获值）
	for id := range s.streams { // map=[s+0x30] @0xd307db；hiter 栈清零 duffzero(入口 0x47438b) CALL @0xd307f2；mapiterinit(map[string]*Stream 0xf8c6e0) CALL 0x4141c0 @0xd30807；循环头 TEST key @0xd30874/JNZ @0xd30877
		s.streams[id].close() // mapaccess1_faststr CALL 0x4176c0 @0xd30832；*Stream 解引用 MOV RAX,[RAX] @0xd30837；CALL (*Stream).close 0xd314c0 @0xd3083a（quitOnce 一次关闭）
		delete(s.streams, id) // map 再载 [s+0x30] @0xd30847；mapdelete_faststr CALL 0x418280 @0xd30860；mapiternext CALL 0x414460 @0xd3086a
	}
}

// Reconstruction of FUNC-0xd30920 (P06-B16) — evidence: analysis.md (E2/E5); R-state: R06
// server.go:78。流注册（166 指令；唯一入边 (*Server).ServeHTTP @0xd2fe93）：写锁内幂等查表——
// 已存在直接返回现存流（再取值路径 @0xd30be1-0xd30c09）；新建走字面量装配（四个 makechan 先于
// newobject @0xd30a24-0xd30a71 的求值序为字面量形态铁证：字面量操作数先全部求值入暂存再分配；
// 编译器把 s 侧五字段读提前 @0xd309ee-0xd30a16），run() 锁内同步启动泵（唯一入边 @0xd30b66），
// 注册进 streams 后跑 defer 返回。AutoStream 分支不存在（0xd30b5b-0xd30b66 无 s+0x1a 判，报告
// 未决 1 的本地派生特征如实保留）。
func (s *Server) CreateStream(id string) *Stream {
	s.muStreams.Lock()         // receiver nil 防护 TEST byte [RAX],AL @0xd3096a；&s.muStreams=LEA RDX,[RAX+0x38] @0xd3096c（暂存 [RSP+0x70] @0xd30970）；CALL Lock 0x480280 @0xd30978
	defer s.muStreams.Unlock() // FUNC-0xd30c80（server.go:80，defer Unlock 包装器）：LEA RCX,[0xd30c80] @0xd30983 入槽 [RSP+0x78]；捕获 mu=[RSP+0x70] @0xd3098f-0xd30994；deferPtr [RSP+0x88] @0xd3099c-0xd309a1；标志位 [RSP+0x27]=1 @0xd309a9（出口清零 @0xd30bc1 后 CALL RAX @0xd30bd1；包装器 Unlock CALL 0x4803e0 @0xd30ca0）
	if s.streams[id] != nil {  // map=[s+0x30] @0xd309b6；mapaccess1_faststr(map[string]*Stream 0xf8c6e0) CALL 0x4176c0 @0xd309d1；CMP qword [RAX],0 @0xd309d6；JNZ 已存在路径 @0xd309e0
		return s.streams[id] // 再取值 mapaccess1 CALL 0x4176c0 @0xd30bf4（asm 重查表=两次独立 mapaccess 直证）；跑 defer 后返回 [RSP+0x30] @0xd30bd3
	}
	str := &Stream{ // newobject(Stream 类型 0x10a14c0,size 136) CALL 0x412380 @0xd30a71；以下装配序按 asm 暂存/回写坐标钉扎（字面量求值序：s 侧五字段读 @0xd309ee-0xd30a16 → 四 makechan @0xd30a24-0xd30a60 → 分配 @0xd30a71 → 回写）
		ID:            id,                              // len=[RAX+0x8] @0xd30a7e；ptr=[RAX] 经写屏障 @0xd30a82-0xd30aa5（wb1 CALL 0x473ca0 @0xd30a95）
		event:         make(chan *Event, s.BufferSize), // buf=[s+0x10] @0xd309ee（暂存 [RSP+0x28] @0xd309f2）；makechan(chan *Event 0xf3f040) CALL 0x40a300 @0xd30a4d → [RAX+0x10] @0xd30b18
		quit:          make(chan struct{}),             // makechan(chan struct{} 0xf3d400,0) CALL @0xd30a60 → [RAX+0x18] @0xd30b1c
		register:      make(chan *Subscriber),          // makechan(chan *Subscriber 0xf3f080,0) CALL @0xd30a24 → [RAX+0x30] @0xd30b10
		deregister:    make(chan *Subscriber),          // makechan CALL @0xd30a37 → [RAX+0x38] @0xd30b14（四 chan 经 gcWriteBarrier4 CALL 0x473d00 @0xd30ae8 批量屏障）
		subscribers:   []*Subscriber{},                 // ptr=&runtime.zerobase LEA RBX,[0x2298dc0] @0xd30ab5 → [RAX+0x40] @0xd30abc；len/cap 联合清零 MOVUPS [RAX+0x48],XMM15 @0xd30ab0（空 slice 字面量形态）
		Eventlog:      EventLog{},                      // ptr=zerobase 复用 RBX @0xd30b25 → [RAX+0x58]；len/cap 清零 MOVUPS [RAX+0x60],XMM15 @0xd30b20
		AutoReplay:    s.AutoReplay,                    // [s+0x1b] MOVZX @0xd309f7（暂存 [RSP+0x25]）→ [RAX+0x74] @0xd30aa8-0xd30aad
		isAutoStream:  s.AutoStream,                    // [s+0x1a] MOVZX @0xd30a00（暂存 [RSP+0x26]）→ [RAX+0x75] @0xd30ac0-0xd30ac5
		OnSubscribe:   s.OnSubscribe,                   // [s+0x20] @0xd30a09 → [RAX+0x78] @0xd30b5b（wb2 CALL 0x473cc0 @0xd30b40）
		OnUnsubscribe: s.OnUnsubscribe,                 // [s+0x28] @0xd30a12 → [RAX+0x80] @0xd30b5f
	}
	str.run()           // CALL 0xd313e0 @0xd30b66（receiver RAX=str 隐式在位）——run 唯一入边，泵 goroutine 在锁内同步派生（run 仅装配 funcval+newproc 即返，见 FUNC-0xd313e0 报告）
	s.streams[id] = str // mapassign_faststr CALL 0x417e60 @0xd30b8e；*Stream 存储经写屏障 @0xd30b95-0xd30bb9（wb2 CALL @0xd30ba5）；暂存 [RSP+0x38]/[RSP+0x30] @0xd30b56/0xd30bbc
	return str          // @0xd30bd3
}

// Reconstruction of FUNC-0xd30ce0 (P06-B16) — evidence: analysis.md (E2/E5); R-state: R06
// server.go:95。单流注销（62 指令；入边 ×2：ServeHTTP.func1 @0xd30730 自动回收链、DB 直证见
// FUNC-0xd314c0 报告）：写锁内存在才关+删（不存在静默返回——CMP [RAX],0 @0xd30d6f JZ 直落 defer
// 运行点 @0xd30d73/0xd30dbb）；close 经 quitOnce 幂等，删后该 ID 可被 CreateStream 重建。
func (s *Server) RemoveStream(id string) {
	s.muStreams.Lock()         // receiver nil 防护 TEST byte [RAX],AL @0xd30d0d；&s.muStreams=LEA RDX,[RAX+0x38] @0xd30d0f（暂存 [RSP+0x28] @0xd30d13）；CALL Lock 0x480280 @0xd30d20
	defer s.muStreams.Unlock() // FUNC-0xd30e20（server.go:97，defer Unlock 包装器）：LEA RCX,[0xd30e20] @0xd30d2b 入槽 [RSP+0x30]；捕获 mu=[RSP+0x28] @0xd30d37-0xd30d3c；deferPtr [RSP+0x40] @0xd30d41-0xd30d46；标志位 [RSP+0x27]=1 @0xd30d4b（出口清零 @0xd30dbb 后 CALL RAX @0xd30dc8；包装器 Unlock CALL 0x4803e0 @0xd30e40）
	if s.streams[id] != nil {  // map=[s+0x30] @0xd30d55；mapaccess1_faststr CALL 0x4176c0 @0xd30d6a；CMP qword [RAX],0 @0xd30d6f；JZ 跳过 @0xd30d73
		s.streams[id].close() // 再取值 mapaccess1 CALL @0xd30d8f；*Stream 解引用 @0xd30d94；CALL (*Stream).close 0xd314c0 @0xd30d97（quitOnce 幂等闸——重复移除与 Close 并发关流不二次 close quit）
		delete(s.streams, id) // mapdelete_faststr CALL 0x418280 @0xd30db6
	}
}

// Reconstruction of FUNC-0xd30e80 (P06-B16) — evidence: analysis.md (E2); R-state: R06
// server.go:106。存在性谓词（20 指令；DB 入边=0，库 API 完整性保留）：归一化 getStream 结果为
// bool；锁语义完全委托 getStream（读锁进+defer 读锁出），本体无锁操作。
func (s *Server) StreamExists(id string) bool {
	return s.getStream(id) != nil // CALL 0xd31100 @0xd30e93（RAX=s/RBX=id.ptr/RCX=id.len 原样传递）；TEST RAX,RAX @0xd30e98；SETNZ AL @0xd30e9b
}

// Reconstruction of FUNC-0xd30ee0 (P06-B16) — evidence: analysis.md (E2/E3/E5); R-state: R06
// server.go:114。阻塞广播（66 指令；入边=20 全部 chat_service 7 调用方）。签名 void 裁定与死
// Errorf 语义见文件头注「Publish 签名裁定」段（DWARF/RTTI 双 void + selectgo/Errorf 后零装载
// 直落 RET 三方一致；报告面「按 error 处理」建议不采）。nil 流分支的错误对象构造后即弃（本构建
// 全部调用方不消费），语义=流不存在时不投递；quit 已关时 select 解除阻塞放弃投递（go1.21
// selectgo chosen/recvOK 寄存器残留为 ABI 巧合，无源级消费）。
func (s *Server) Publish(id string, event *Event) {
	stream := s.getStream(id) // CALL 0xd31100 @0xd30f14；TEST RAX @0xd30f19；JNZ 继续 @0xd30f1c
	if stream == nil {        // nil 流分支 @0xd30f9c-0xd30fee
		_ = fmt.Errorf("stream nil,id: %s", id) // 死调用（DWARF void 签名下的遗留表达式语句，见文件头注；asm 返回值无装载直落 RET，blank 赋值经 SSA 死存储消除后与之逐字节同形）：convTstring(id) CALL 0x40fd20 @0xd30fb2；any{type=string 0xf3a4c0 @0xd30fb7,heap} 装配 @0xd30fbe-0xd30fc8；"stream nil,id: %s"@0x10ff5ee/17 @0xd30fc8-0xd30fcf（EBX=0x11）；fmt.Errorf CALL 0x4fd300 @0xd30fe1——返回值无消费直落 RET @0xd30fee
		return
	}
	ev := s.process(event) // CALL 0xd31280 @0xd30f3a（EncodeBase64 开启时就地 base64 编码 Data，见 process）
	select {               // scases 16B×2 @RSP+0x70..0x90 清零 MOVUPS XMM15 @0xd30f44/0xd30f4a；quit=[str+0x18] @0xd30f53→[RSP+0x80]、event=[str+0x10] @0xd30f60→[RSP+0x70]、elem=&ev LEA RCX,[RSP+0x38] @0xd30f6a→[RSP+0x78]；order @RSP+0x30；selectgo(&scases,&order,nil,1,1,1) CALL 0x450080 @0xd30f8e（实参 EDI/ESI/R8D=1 @0xd30f80-0xd30f88；nsend/nrecv/blocks 形参名为 go1.21 ABI 推断，报告未决 3）
	case stream.event <- ev: // case 0：发送成功 chosen=0
	case <-stream.quit: // case 1：流已关（close(quit) 解除阻塞），放弃投递
	}
}

// Reconstruction of FUNC-0xd31040 (P06-B16) — evidence: analysis.md (E2/E5); R-state: R06
// server.go:131。非阻塞广播（46 指令；DB 入边=0，库 API 保留）：selectnbsend 编译器特化
// （select{case send: return true; default: return false} 的单发送+default 形态，CALL 0x40bb20
// @0xd31094 符号表直证）；流不存在或通道满立即 false，零阻塞零副作用。
func (s *Server) TryPublish(id string, event *Event) bool {
	stream := s.getStream(id) // CALL 0xd31100 @0xd31060；TEST/JZ @0xd31065-0xd31068
	if stream == nil {
		return false // @0xd310b0 XOR EAX,EAX
	}
	ev := s.process(event) // CALL 0xd31280 @0xd31080
	select {               // selectnbsend(event=[str+0x10] @0xd3106a/0xd3108a, &ev LEA RBX,[RSP+0x8] @0xd3108f) CALL 0x40bb20 @0xd31094——编译器对单发送+default select 的特化
	case stream.event <- ev: // AL!=0 → MOV EAX,1 @0xd3109d
		return true
	default:
		return false // 通道满（或 quit 已关）→ @0xd310a8
	}
}

// Reconstruction of FUNC-0xd31100 (P06-B16) — evidence: analysis.md (E2/E5); R-state: R06
// server.go:145。读锁流查询（57 指令；入边=9：ServeHTTP @0xd2fe64/StreamExists @0xd30e93/Publish
// @0xd30f14/TryPublish @0xd31060/chat_service.processMain ×5 @0xe08860 等）。读锁被编译器内联
// 展开（快路径单条 LOCK XADD；写者等待时慢路径信号量挂起）——与三个写锁 CALL 形态对照即
// sync 包 fast-path 内联惯例，非源级差异。streams map 读全程在读锁内，与三个写者互斥——注册表
// 无无锁访问（外审重点 2 正面结论）。
func (s *Server) getStream(id string) *Stream {
	s.muStreams.RLock()         // 内联 RLock：LOCK XADD dword [RAX+0x48],1（readerCount=s+0x38+0x10）@0xd31131；INC/TEST @0xd31136-0xd31138；JGE 快路径 @0xd3113a；慢路径 LEA RDX,[RAX+0x44]（readerSem）@0xd3114b-0xd31153 → CALL runtime_SemacquireRWMutexR 0x46f9a0 @0xd31156
	defer s.muStreams.RUnlock() // FUNC-0xd31220（server.go:147，defer RUnlock 包装器，本批亲核=singleflight 猜测证伪）：LEA RDX,[0xd31220] @0xd31170 入槽 [RSP+0x30]；捕获 mu=LEA RDX,[RAX+0x38] @0xd3117c-0xd31180；deferPtr [RSP+0x40] @0xd31185-0xd3118a；标志位 [RSP+0x27]=1 @0xd3118f（出口清零 @0xd311b5 后 CALL RSI 经 funcval @0xd311bf-0xd311c2；包装器 RUnlock CALL 0x4801c0 @0xd31240）
	return s.streams[id]        // map=[RAX+0x30] @0xd31194；mapaccess1_faststr CALL 0x4176c0 @0xd311a8；*Stream 解引用 @0xd311ad → 返回槽 [RSP+0x28] @0xd311b0
}

// Reconstruction of FUNC-0xd31280 (P06-B16) — evidence: analysis.md (E2/E5); R-state: R06
// server.go:151。事件预处理（78 指令；入边 ×2：Publish @0xd30f3a/TryPublish @0xd31080）：
// EncodeBase64 开启时把 Data 就地 base64 编码（StdEncoding 全局 0x2261cc8，带 '=' 填充），返回
// 同一 *Event 指针——订阅者收到的就是调用方传入对象（就地变异，锁外执行；并发复用同一 *Event
// 的竞争面为 FUNC-0xd30ee0 报告未决 2，P10 候选）。EncodedLen 双分支（padChar@+0x140==-1 判
// @0xd312ac）为 StdEncoding 带填充取 (n+2)/3*4 形态，无填充分支为编译器常量传播同源展开。
func (s *Server) process(event *Event) *Event {
	if s.EncodeBase64 { // CMP byte [s+0x18],0 @0xd31292；关闭直通 @0xd3139b（MOV RAX,RBX 返回原指针）
		m := base64.StdEncoding.EncodedLen(len(event.Data)) // n=[event+0x38] @0xd312a8；StdEncoding=[0x2261cc8]（symtab OBJECT 直证）；padChar 判 @0xd312ac；magic 0xAAAA...（除 3 魔数）乘移链 @0xd312c0-0xd31308（SHL ×4=带填充 (n+2)/3*4）
		output := make([]byte, m)                           // makeslice(uint8 0xf3a800) CALL 0x455600 @0xd31320
		base64.StdEncoding.Encode(output, event.Data)       // CALL (*Encoding).Encode 0x4bb7e0 @0xd31356（dst/output 三字与 src=event.Data 三字寄存器逐项对位）
		event.Data = output                                 // 就地回写：ptr=[event+0x30]（wb2 CALL 0x473cc0 @0xd31380）、len=[event+0x38] @0xd3135b-0xd31369、cap=[event+0x40]
	}
	return event // @0xd3139b
}
