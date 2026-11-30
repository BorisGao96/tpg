# FUNC-0xd31560 — `sse.(*Stream).addSubscriber`（订阅注册：原子计数 + channel 移交 + 回调 goroutine）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (str *Stream) addSubscriber(eventid int, url *url.URL) *Subscriber`（DWARF 原型：void addSubscriber(Stream * str, int eventid, net/url.URL * url, Subscriber * ~r0)） |
| 源位 | /go/src/app/pkg/r3labs/sse/stream.go:107 |
| 指令数 | 103（entry 0xd31560，排他端 0xd31729，body 457B；asm 头部 body_end(excl) 0xd31728=含端口径；pclntab 槽位 480B 含填充） |
| 入边 | 1：(*Server).ServeHTTP @0xd2f980（DB CALL_DIRECT） |
| 出边 | 11 条全 CALL_DIRECT：runtime.makechan ×2（0xd31597/0xd31610）、runtime.newobject ×2（0xd315a8/0xd31685）、runtime.gcWriteBarrier3/2/1（0xd315d4/0xd31625/0xd316a4/0xd316d3）、runtime.chansend1 @0xd31647、runtime.newproc @0xd316f1、runtime.morestack_noctxt @0xd31710 |

## 语义（伪源码重建；Subscriber/Stream 布局 DWARF E1 + asm E2 交叉，E5）
```go
func (str *Stream) addSubscriber(eventid int, url *url.URL) *Subscriber {
    atomic.AddInt32(&str.subscriberCount, 1)   // 0xd31581 EDX=1；0xd31586 LOCK XADD [str+0x70],EDX（subscriberCount @112，int32，DWARF 证实；旧值弃用）
    connection := make(chan *Event, 64)        // 0xd3158b 类型 @0xf3f040（chan *Event rtype：kind=50，ELF 直读）；0xd31592 缓冲=0x40；makechan @0xd31597
    sub := &Subscriber{}                       // newobject(Subscriber 类型 @0x1052f60, size 40) @0xd315a1-0xd315a8
    sub.eventid = eventid                      // [sub+0x18] @0xd315b2（DWARF：eventid @24）
    sub.quit = str.deregister                  // [str+0x38]→[sub+0x00] @0xd315bb/0xd315ee（DWARF：quit @0 = chan *Subscriber；deregister @56）
    sub.connection = connection                // [sub+0x08] @0xd315f1
    sub.URL = url                              // [sub+0x20] @0xd315f5（DWARF：URL @32，*url.URL）
    if str.isAutoStream {                      // 0xd315fe CMP byte [str+0x75],0（DWARF：isAutoStream @117）
        sub.removed = make(chan struct{}, 1)   // 0xd31604 类型 @0xf3d400（chan struct{} rtype）；缓冲=1 @0xd3160b；makechan @0xd31610；[sub+0x10] @0xd31635
    }
    str.register <- sub                        // 0xd3163e chan=[str+0x30]（register @48，chan *Subscriber）；0xd31647 CALL chansend1
    if str.OnSubscribe != nil {                // 0xd31651 [str+0x78]（OnSubscribe @120，func(string, *Subscriber)，DWARF 证实）
        go str.OnSubscribe(str.ID, sub)
        // 0xd3167e newobject(包装类型 @0x1026ec0, size 40)；F=addSubscriber.func1 @0xd3168a-0xd31691
        // X0=OnSubscribe funcval @0xd316b1；X1=ID string（[str+0x00]/[str+0x08]）@0xd316e9；X2=sub @0xd316ed
        // 0xd316f1 CALL newproc
    }
    return sub                                 // 0xd316f6-0xd31700
}
```

## 协议语义
SSE 服务端订阅入口（ServeHTTP 在解析 Last-Event-ID→eventid、校验 URL 后调用）：构造 Subscriber（含 last-seen eventid 供 Replay 补投比较）、连接事件 channel（64 缓冲），经 `str.register` 把订阅**移交泵 goroutine**（channel 通信即内存发布点：sub 各字段的写入先于泵的接收可见）。`isAutoStream` 门控的 `removed` 信号 channel（缓冲 1）供上游自动流（HTTP handler 侧 select 监听）感知退订。OnSubscribe 存在时以独立 goroutine 异步通知业务层（签名 func(streamID string, sub *Subscriber)，DWARF <0x1735b4>）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 原子计数 +1 | 0xd31586 `XADD.LOCK dword ptr [RAX+0x70],EDX` |
| 64 缓冲 chan *Event | 0xd31592 `MOV EBX,0x40`；0xd31597 CALL makechan |
| sub 四字段装配 | 0xd315b2（eventid）/0xd315ee（quit）/0xd315f1（connection）/0xd315f5（URL） |
| isAutoStream→removed | 0xd315fe CMP [RCX+0x75]；0xd3160b `MOV EBX,0x1` |
| register 移交 | 0xd3163e `MOV RAX,[RCX+0x30]`；0xd31647 CALL chansend1 |
| OnSubscribe goroutine 包装 | 0xd31685 newobject；0xd3168a `LEA RCX,[0xd31740]`；0xd316f1 CALL newproc |

## 并发面
- 跨 goroutine 字段：subscriberCount（HTTP goroutine +1 / 泵 −1、清零——全部原子指令）；本函数其余 Stream 字段只读。
- 与泵的所有交接经 register channel（hchan 锁内），无数据竞争。
- 注意时序：计数先于 register 入队，泵尚未 append 时计数已含该订阅者；紧随的 deregister 若先于 append 到达，查找失配（见 FUNC-0xd317a0 deregister case）→ 不回退计数且仍触发 OnUnsubscribe——**计数与注册非事务性**，属语义观察（非内存竞争），登记为 P10 候选评审项（与批次 ISSUE-P06-050/051/052 同类静态语义注记）。
- OnSubscribe 回调在独立 goroutine 执行，业务回调无 Stream 锁上下文（由回调实现方自担）。

## 未决项
无。
