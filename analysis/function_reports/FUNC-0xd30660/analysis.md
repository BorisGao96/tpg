# FUNC-0xd30660 — `(*Server).ServeHTTP.func1`（断开监听与流自动清理 goroutine）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(r *http.Request, sub *Subscriber, s *Server, stream *Stream, streamID string)`（闭包五捕获；Ghidra 结构名 `struct{F,X0 http.Request,X1 sse.Subscriber,X2 sse.Server,X3 sse.Stream,X4 string}`） |
| 源位 | http.go:61（funcs_full.tsv DWARF decl_line） |
| 指令数 | 59（entry 0xd30660，排他端 0xd3074a=末条 JMP 0xd30745(5B) 推导，body 234B；asm 头部标签 0xd30749 含端口径偏小 1；pclntab 槽位 256B 含对齐填充，三口径并存） |
| 入边 | 0 条 CALL_DIRECT（ServeHTTP @0xd2ff97 LEA 装入 funcval +0 槽，newproc @0xd2ffb6 派生 goroutine） |
| 出边 | CALL_DIRECT：runtime.chanrecv1 ×2（0xd306d1/0xd30700→0x40b200）、runtime.chansend1（0xd306e8→0x40a4e0）、RemoveStream（0xd30730→0xd30ce0，grp_b）、morestack（0xd30740）；间接边 1 条：CALL RBX @0xd306cd（r.Context() itab.fun[1]@0x20=Done()——context.Context 方法表 Deadline/Done/Err/Value 序） |

## 语义（伪源码重建；asm+伪代码+DWARF 结构一致，E5）
```go
go func(r *http.Request, sub *Subscriber, s *Server, stream *Stream, streamID string) {
    done := r.Context().Done()                // [r+0xe8/0xf0]=r.ctx iface；tab nil 时回退 backgroundCtx itab 0x1b007b0+&zerobase 0x2298dc0（与 request 同款常量内联）@0xd30676-0xd306b6；CALL itab.fun[1]=Done @0xd306cd
    <-done                                    // chanrecv1(done, nil) @0xd306d1 —— 阻塞至客户端断开
    sub.quit <- sub                           // chansend1(sub.quit@Subscriber+0（chan *Subscriber 类型，DWARF @0x17340c）, &sub) @0xd306e8 —— 通知订阅者退出
    if sub.removed != nil {                   // [sub+0x10] @0xd306f6
        <-sub.removed                         // chanrecv1(removed, nil) @0xd30700 —— 等待移除确认
    }
    if s.AutoStream && !s.AutoReplay && stream.subscriberCount == 0 {   // [s+0x1a] @0xd3070a、[s+0x1b] @0xd30710、[stream+0x70] int32 @0xd3071b（Stream.subscriberCount，DWARF @112）
        s.RemoveStream(streamID)              // @0xd30730（grp_b FUNC-0xd30ce0；实参 RAX=s, RBX/RCX=streamID string）
    }
}
```
- Subscriber 结构（DWARF @0x173378，40B）：quit chan *Subscriber@0、connection chan@8、removed chan@0x10、eventid@0x18、URL@0x20——quit 的发送值 sub 类型正确（chan *Subscriber）。
- 主推流循环（ServeHTTP）收到该信号的方式：quit 通道的消费方（grp_b 订阅管理）关闭/接管后推流循环因 connection 关闭或空事件哨兵退出（联动细节属 grp_b 报告范围）。

## 协议语义（SSE 生命周期角色）
订阅者断开监听与流自动回收（server 侧生命周期收尾）：每个 SSE 连接派发一个本 goroutine，r.Context().Done() 触发（客户端断开/请求取消）→ 投 quit 信号给订阅者管理 → 等 removed 确认 → 若 AutoStream 开启且 AutoReplay 关闭且该流已无订阅者（subscriberCount==0）则自动 RemoveStream(streamID)（空流回收，防止 AutoStream 建的流泄漏）。

## 并发面
- goroutine 本体（ServeHTTP newproc 派生）；与推流 handler goroutine、订阅管理经 quit/removed/connection 三通道协同，无共享内存写。
- 读 s.AutoStream/AutoReplay（配置期布尔）与 stream.subscriberCount（grp_b 内部维护，推测有锁/原子，属 grp_b 报告范围）——本函数侧无锁读；subscriberCount 的跨 goroutine 一致性依赖 grp_b 的维护方式（若为普通 int 无锁读写则存在理论竞争窗口，待 grp_b 核实后定 P10，本函数侧仅作登记线索）。
- context 回退常量（backgroundCtx itab 0x1b007b0 + zerobase 0x2298dc0）与 request（FUNC-0xd2ddc0）一致——r.ctx 恒非 nil 的 net/http 约定下回退分支不可达。

## 未决项
1. subscriberCount 的并发维护方式（锁/原子/裸写）与 quit/removed 通道的消费方在 grp_b（removeSubscriber/Stream 管理族）；若裸 int 跨 goroutine 读写成立，候选 P10 由 grp_b 报告登记。
2. RemoveStream 的语义（是否广播 quit 给剩余订阅者）属 grp_b。
