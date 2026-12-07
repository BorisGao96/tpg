// Reconstruction of app/pkg/r3labs/sse — MOD-038 http.go 子族（P07-B30 交付轮，2 函数全量，
// 零占位零偏差）。
// 语义依据（P06-B16 五件套，逐函数坐标见函数头注释；报告面冻结于 R01，R02+ 状态推进由登记轮执行）：
//
//	analysis/function_reports/FUNC-0xd2f980, FUNC-0xd30660/
//	    {analysis.md,disassembly.asm,metadata.json,evidence.json,pseudocode_ghidra.c}
//
// 函数映射（DWARF id → 源码折叠关系；func1 为 go 语句闭包，折叠为字面量，不设顶层函数）：
//
//	(*Server).ServeHTTP        http.go:16（FUNC-0xd2f980，587 指令/3296B 槽位，本批最大）— SSE
//	                            服务端 HTTP 入口（http.Handler 实现）
//	(*Server).ServeHTTP.func1  http.go:61（FUNC-0xd30660，59 指令/256B）— 断开监听 goroutine，
//	                            折叠为 go func 字面量（funcval 包装 {F;X0 r;X1 sub;X2 s;X3 stream;
//	                            X4 streamID} 类型 0x1060cc0,size 56 ELF 直读）
//
// 与报告面的两处 asm 级修正（一切以 ELF/asm 为准，报告只是证据面）：
// ① 哨兵判定实为 [ev+0x38]==0 && [ev+0x80]==0（Data.len 与 Comment.len；asm @0xd300ce/0xd300d5
//
//	直读）——报告面「[ev+0x78]」为 Comment.ptr 之误；② Event/Retry 写出嵌在 Data 非空分支内
//	（Data 为空时 JZ 0xd3018f→0xd3030b 直达 Comment 检查，Event/Retry 检查被跳过；报告面伪源码
//	将两者置于顶层与 asm 控制流不符）。哨兵疑点亲证结论（简报点名核对项）：func1 实际发送的是
//	sub 本身，通道是 sub.quit（chan *Subscriber，DWARF <0x17340c>）——类型自洽，报告面「*Subscriber
//	塞入 chan *Event」措辞有误；该信号经泵 deregister case 关闭 connection，主循环以 ok=false
//	退出（无 stdout 输出）；「ev data empty」路径仅对应主循环收到 Data/Comment 双空的空事件
//	（由发布侧投递的哨兵 *Event，本包内无发送方，发布面属 server 子族后续批）。
//
// 编译依赖注记：ServeHTTP/func1 调用 (*Server).getStream/CreateStream/RemoveStream（FUNC-0xd31100/
// 0xd30920/0xd30ce0，server 子族 12 函数留后续批）——三方法现以受控占位形式落于 server.go（显式
// panic，签名按调用点实参装配核对），server 子族批次交付时整体替换。
//
// 依赖：纯标准库 bytes/fmt/net/http/os/strconv/time；reconstruction/go.mod 零改动。
//
// §12 注记：本文件 18 个字符串常量（3 头键+3 头值 + 4 错误 + 5 格式 + "stream"/"Last-Event-ID" +
// "ev data empty"）全部为 SSE wire 协议/HTTP 语义文本，ELF 直读逐字核对（坐标见函数头注释），
// 不含任何真实凭据/内网地址。
package sse

import (
	"bytes"
	"fmt"
	"net/http"
	"os"
	"strconv"
	"time"
)

// Reconstruction of FUNC-0xd2f980 (P06-B16) — evidence: analysis.md (E2/E5); R-state: R06
// http.go:16。SSE 服务端 HTTP 入口（587 指令；入边 ×3 为 chat_service 业务端点 @0xdf6d8f/
// 0xdf7f4f/0xe06ff7，经 http.Handler itab 分发）。推流循环与事件写出控制流见体内逐行坐标注；
// 14 个字符串常量 ELF 直读坐标全部随行钉扎（零偏差）。
func (s *Server) ServeHTTP(w http.ResponseWriter, r *http.Request) {
	flusher, ok := w.(http.Flusher) // assertI2I2(Flusher 0xfa44a0 iface rtype.size=16) CALL 0x40ff80 @0xd2f9cc；失败 → http.Error CALL 0x7ad6a0 @0xd2fcaa（"Streaming unsupported!"@0x1105d88/22 @0xd2fc99-0xd2fca0，ESI=0x1f4=500）→RET @0xd2fcb7
	if !ok {
		http.Error(w, "Streaming unsupported!", http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "text/event-stream") // Header()=itab.fun[0] CALL RDX @0xd2f9fb；Set 内联：CanonicalMIMEHeaderKey("Content-Type"@0x10f9b9d/12) CALL 0x741300 @0xd2fa12；newobject([1]string 0xf4d800,size 16) @0xd2fa2e；值 "text/event-stream"@0x10ff5cc/17 @0xd2fa3b-0xd2fa4a；mapassign_faststr CALL 0x417e60 @0xd2fa6c；len/cap=1 @0xd2fa71/0xd2fa79（wb2 CALL 0x473cc0 @0xd2fa94）
	w.Header().Set("Cache-Control", "no-cache")         // Header() @0xd2fac2；"Cache-Control"@0x10facc1/13 CALL 0x741300 @0xd2fad9；"no-cache"@0x10f54a7/8 @0xd2fb02-0xd2fb11；mapassign CALL @0xd2fb33（wb2 @0xd2fb60）
	w.Header().Set("Connection", "keep-alive")          // Header() @0xd2fb8e；"Connection"@0x10f7a3e/10 CALL @0xd2fba4；"keep-alive"@0x10f7ade/10 @0xd2fbcd-0xd2fbdc；mapassign CALL @0xd2fc00（wb2 @0xd2fc28）
	for k, v := range s.Headers {                       // mapiterinit(map[string]string 0xf8c260) CALL 0x4141c0 @0xd2fc82（hiter 栈清零 duffzero CALL 0x47438b @0xd2fc6a；key 空判 TEST/JZ @0xd2fcd0/0xd2fcd3）；mapiternext CALL 0x414460 @0xd2fcc3
		w.Header().Set(k, v) // Header() itab CALL R8 @0xd2fd20；CanonicalMIMEHeaderKey(k) CALL @0xd2fd39；mapassign CALL @0xd2fdb0（wb2 @0xd2fd76/0xd2fde0）
	}
	streamID := r.URL.Query().Get("stream") // r.URL=[r+0x10] @0xd2fe04；Query CALL 0x58f400 @0xd2fe08；Get 内联：mapaccess1_faststr(url.Values 0x104a9c0,"stream"@0x10efff2/6) CALL 0x4176c0 @0xd2fe23，vs 空→零串 @0xd2fe2d-0xd2fe32，非空取 vs[0] @0xd2fe36-0xd2fe3d
	if len(streamID) == 0 {                 // TEST R8,R8 @0xd2fe40；JZ @0xd2fe43
		http.Error(w, "Please specify a stream!", http.StatusInternalServerError) // "Please specify a stream!"@0x11088dc/24 @0xd3007e-0xd30085；CALL 0x7ad6a0 @0xd3008f →RET @0xd3009c
		return
	}
	stream := s.getStream(streamID) // RAX=s/RBX=streamID.ptr/RCX=streamID.len @0xd2fe56-0xd2fe61；CALL 0xd31100 @0xd2fe64
	if stream == nil {              // TEST RAX @0xd2fe69；JNZ @0xd2fe6c
		if !s.AutoStream { // CMP byte [s+0x1a],0 @0xd2fe76（Server.AutoStream @+0x1a）；JZ @0xd2fe80
			http.Error(w, "Stream not found!", http.StatusInternalServerError) // "Stream not found!"@0x10ff5dd/17 @0xd3004d-0xd30054；CALL @0xd30060 →RET @0xd3006d
			return
		}
		stream = s.CreateStream(streamID) // 实参 [RSP+0x98]/[RSP+0x50] @0xd2fe86-0xd2fe8e；CALL 0xd30920 @0xd2fe93
	}
	lastID := r.Header.Get("Last-Event-ID") // r.Header=[r+0x38] @0xd2fea8；MIMEHeader.Get("Last-Event-ID"@0x10faf72/13) CALL 0x73ebc0 @0xd2fec0
	eventid := 0
	if len(lastID) != 0 { // TEST RBX（串 len）@0xd2fec5；空 → eventid=0 XOR EAX,EAX @0xd2feca
		var err error
		if eventid, err = strconv.Atoi(lastID); err != nil { // Atoi CALL 0x488980 @0xd2fece；err=RBX TEST/JNZ @0xd2fed3/0xd2fed6；int 结果直通 addSubscriber 实参
			http.Error(w, "Last-Event-ID must be a number!", http.StatusBadRequest) // "Last-Event-ID must be a number!"@0x111238a/31 @0xd3001e-0xd30025；ESI=0x190=400 @0xd3002a；CALL @0xd3002f →RET @0xd3003c
			return
		}
	}
	sub := stream.addSubscriber(eventid, r.URL)                                             // RAX=stream @0xd2feeb/RBX=eventid @0xd2fee8/RCX=r.URL=[r+0x10] @0xd2fee4；CALL 0xd31560 @0xd2fef3
	go func(r *http.Request, sub *Subscriber, s *Server, stream *Stream, streamID string) { // FUNC-0xd30660（http.go:61，断开监听）；funcval 包装 newobject(0x1060cc0,size 56) CALL @0xd2ff07、F=0xd30660 @0xd2ff0c-0xd2ff13（wb4 CALL 0x473d00 @0xd2ff42）、X0..X4 装配 @0xd2ff76-0xd2ffb2（X4.ptr 存储写屏障 wb1 CALL 0x473ca0 @0xd2ffa2）、newproc CALL 0x448540 @0xd2ffb6
		// Reconstruction of FUNC-0xd30660 (P06-B16) — evidence: analysis.md (E2/E3/E5); R-state: R06
		// http.go:61。断开监听 goroutine（59 指令/256B，funcval 包装 {F;X0 r;X1 sub;X2 s;X3 stream;
		// X4 streamID} 类型 0x1060cc0,size 56 ELF 直读）：断开→sub.quit<-sub→等 removed→
		// AutoStream&&!AutoReplay&&count==0 才 RemoveStream。
		done := r.Context().Done() // r.ctx=[r+0xe8]/[r+0xf0] @0xd30676/0xd306a6；tab nil 回退 backgroundCtx itab 0x1b007b0+zerobase 0x2298dc0 @0xd306af-0xd306b6（net/http r.ctx 恒非 nil 约定下不可达，与 request 同款常量内联）；Done()=itab.fun[1] CALL RBX @0xd306cd
		<-done                     // chanrecv1(done,nil) CALL 0x40b200 @0xd306d1——阻塞至客户端断开/请求取消
		sub.quit <- sub            // quit=[sub+0x00]（chan *Subscriber，类型自洽——简报疑点亲证结论见文件头注）@0xd306e0；发送值=&sub [RSP+0x40] @0xd306e3；chansend1 CALL 0x40a4e0 @0xd306e8；消费方=泵 deregister case（addSubscriber 装配 sub.quit=str.deregister @0xd315bb）→泵关 connection→主循环 ok=false 退出
		if sub.removed != nil {    // [sub+0x10] @0xd306f2；TEST/JZ @0xd306f6/0xd306f9
			<-sub.removed // chanrecv1 CALL 0x40b200 @0xd30700——等待移除确认
		}
		if s.AutoStream && !s.AutoReplay && stream.subscriberCount == 0 { // [s+0x1a] @0xd3070a；[s+0x1b] 非零跳过 @0xd30710/0xd30714；subscriberCount=[stream+0x70] int32 裸读 MOVSXD @0xd3071b-0xd3071e（非原子读——func1 报告未决 1，登记观察项）
			s.RemoveStream(streamID) // CALL 0xd30ce0 @0xd30730（RBX/RCX=streamID @0xd30726/0xd3072b）——空流自动回收
		}
	}(r, sub, s, stream, streamID)
	w.WriteHeader(http.StatusOK) // itab.fun[2] CALL RDX @0xd2ffd4（EBX=0xc8=200 @0xd2ffcf）
	flusher.Flush()              // itab.fun[0] CALL RDX @0xd2ffe7（flusher={tab [RSP+0x70],data [RSP+0xe0]} @0xd2f9da/0xd2f9e2）
	for {                        // 循环头 @0xd3009d/0xd300a5
		ev, ok := <-sub.connection // connection=[sub+0x8] @0xd2fff1；chanrecv2(elem=[RSP+0xf0]) CALL 0x40b220 @0xd300ad；!ok（TEST AL/JZ @0xd300b2/0xd300b4）→RET @0xd30459——通道关闭=订阅终止（func1→泵 deregister→close(connection) 链路），无 stdout 输出
		if !ok {
			return
		}
		if len(ev.Data) == 0 && len(ev.Comment) == 0 { // 哨兵判定：CMP [ev+0x38],0 @0xd300ce（Data.len）；CMP [ev+0x80],0 @0xd300d5（Comment.len@0x80——报告面 0x78 为 Comment.ptr 措辞不精确，asm 直证）；双零→JZ 0xd30407
			break
		}
		if s.EventTTL != 0 { // CMP qword [s+0x8],0 @0xd300f6（Server.EventTTL @+0x8）；零→跳过过滤 @0xd300fd
			if time.Now().After(ev.timestamp.Add(s.EventTTL)) { // Now CALL 0x4d8300 @0xd30105；ev.timestamp wall/ext/loc [ev]/[ev+8]/[ev+0x10] @0xd30127-0xd3012e；TTL 装载 [s+0x8] @0xd3013a；Add CALL 0x4d7ac0 @0xd3014a；After CALL 0x4d64c0 @0xd3016d
				continue // 过期事件丢弃 TEST AL/JNZ @0xd30182/0xd30184 → 循环头
			}
		}
		if len(ev.Data) != 0 { // CMP [ev+0x38],0 @0xd3018a；JZ 0xd3030b 直达 Comment 检查 @0xd3018f——Data 为空时 Event/Retry 写出被整体跳过（asm 控制流直证，报告面伪源码置顶层有误，见文件头注 ②）
			if !s.SplitData { // CMP byte [s+0x19],0 @0xd30195（Server.SplitData @+0x19）；非零→拆分分支 @0xd301a0
				if bytes.HasPrefix(ev.Data, []byte(":")) { // ':'=0x3a 栈字节 [RSP+0x46] @0xd301a6（编译器小字面量免分配）；len 守卫 @0xd301ab-0xd301b0；memequal(ptr,':',1) CALL 0x407780 @0xd301c4；TEST/JZ @0xd301d9/0xd301db
					fmt.Fprintf(w, "%s\n", ev.Data) // convTslice CALL 0x40fdc0 @0xd301f2；convI2I(io.Writer 0xfa59a0) CALL 0x40fe80 @0xd30220；"%s\n"@0x10e996a/3 @0xd3022d-0xd30234；Fprintf CALL 0x5000a0 @0xd3024a → 0xd304f8
				} else {
					fmt.Fprintf(w, "data: %s\n", ev.Data) // convTslice @0xd30269；convI2I @0xd30294；"data: %s\n"@0x10f69bc/9 @0xd302a1-0xd302a8；Fprintf CALL @0xd302c0 → 0xd304f8
				}
			} else {
				for _, sd := range bytes.Split(ev.Data, []byte("\n")) { // sep 0x0a 栈字节 [RSP+0x47] @0xd302ca；genSplit(s,sep,sepSave=0,n=-1) CALL 0x517e20 @0xd302f2；循环 0xd3045a-0xd304f2（边界 CMP/JG @0xd304ef/0xd304f2）
					fmt.Fprintf(w, "data: %s\n", sd) // convTslice @0xd30480；convI2I @0xd304ab；"data: %s\n"@0x10f69bc/9 @0xd304b8-0xd304bf；Fprintf CALL @0xd304d5
				}
			}
			if len(ev.Event) != 0 { // CMP [ev+0x50],0 @0xd30500（Event.len）；JZ @0xd30505
				fmt.Fprintf(w, "event: %s\n", ev.Event) // convTslice @0xd30520；convI2I @0xd3054b；"event: %s\n"@0x10f7cfa/10 @0xd30558-0xd3055f；Fprintf CALL @0xd30575
			}
			if len(ev.Retry) != 0 { // CMP [ev+0x68],0 @0xd30582（Retry.len）；JZ @0xd30587
				fmt.Fprintf(w, "retry: %s\n", ev.Retry) // convTslice @0xd305a0；convI2I @0xd305cb；"retry: %s\n"@0x10f7d04/10 @0xd305d8-0xd305df；Fprintf CALL @0xd305f5
			}
		}
		if len(ev.Comment) != 0 { // CMP [ev+0x80],0 @0xd3030b（Comment.len）；JZ @0xd30313
			fmt.Fprintf(w, ": %s\n", ev.Comment) // convTslice @0xd30330；convI2I @0xd30360；": %s\n"@0x10eef03/5 @0xd3036d-0xd30374；Fprintf CALL @0xd3038a
		}
		fmt.Fprint(w, "\n") // 事件终止空行：gostr 头 0x1af1840→{0x1aed8f8,1}='\n' @0xd303a7-0xd303ae；convI2I @0xd303c5；Fprint CALL 0x500420 @0xd303e2
		flusher.Flush()     // itab CALL RDX @0xd303f8 → 循环头 @0xd30402
	}
	fmt.Fprintln(os.Stdout, "ev data empty") // os.Stdout 全局 0x2261b70 @0xd3042e（symtab 直证 B os.Stdout）；*File io.Writer itab 0x1af65e0 @0xd30435；gostr 头 0x1af1cc0→{0x10faf7f,13} @0xd3041f-0xd30426；Fprintln CALL 0x5006e0 @0xd3044c → RET @0xd30459
}
