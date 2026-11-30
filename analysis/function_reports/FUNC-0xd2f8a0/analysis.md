# FUNC-0xd2f8a0 — `sse.(*EventLog).Replay`（Last-Event-ID 重放投递）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (e *EventLog) Replay(s *Subscriber)`（DWARF 原型同形；RTTI 方法表 @*sse.EventLog） |
| 源位 | /go/src/app/pkg/r3labs/sse/event_log.go:32 |
| 指令数 | 52（entry 0xd2f8a0，排他端 0xd2f965，body 197B；asm 头部 body_end(excl) 0xd2f964=含端口径；pclntab 槽位 224B 含填充） |
| 入边 | 1：(*Stream).run.func1 @0xd317a0（0xd319b8，register case，AutoReplay 门控） |
| 出边 | 5 条全 CALL_DIRECT：runtime.slicebytetostring @0xd2f8f4、strconv.Atoi @0xd2f8f9、runtime.chansend1 @0xd2f92a、runtime.panicIndex @0xd2f940、runtime.morestack_noctxt @0xd2f950 |

## 语义（伪源码重建；Subscriber 布局 DWARF E1 + asm E2 交叉，E5）
```go
func (e *EventLog) Replay(s *Subscriber) {
    for i := 0; i < len(e.events); i++ {                  // 循环头 @0xd2f8d2 CMP [e+8],RCX；0xd2f8d6 JLE 出口 0xd2f936
        id, _ := strconv.Atoi(string(e.events[i].ID))
        // 0xd2f8e0 events[i]；ID={ptr@[ev+0x18] @0xd2f8e4, len@[ev+0x20] @0xd2f8e8}
        // slicebytetostring(栈 tmpBuf @RSP+0x20, ptr, len) @0xd2f8f4；Atoi @0xd2f8f9；**err 返回值被忽略**（Atoi 后直接用 RAX，无检查）
        if s.eventid <= id {                              // 0xd2f903 CMP [s+0x18],RAX；0xd2f907 JG 跳过
            s.connection <- e.events[i]                   // 0xd2f91c chan=[s+0x8]；0xd2f920 elem=&events[i]；0xd2f92a CALL chansend1
        }
    }
}
```

## 协议语义
SSE 断线重连的**补投通道**：订阅者携带其最后收到的事件 ID（HTTP 请求侧由 Last-Event-ID 头解析而来，见 Server.ServeHTTP/addSubscriber），Replay 遍历日志把 `ID > subscriber.eventid` 的事件按序重新投递到 `subscriber.connection`（chan *Event，64 缓冲），此后 pump 主循环接管增量广播。与 Add 的配合构成 `id:` 字段闭环：Add 以入队序号给事件写 `id:`，Replay 以同一数值序比较——**十进制字符串↔int 的往返解析**（FormatInt→Atoi）。Atoi 失败（err 忽略）时 id=0，行为=全量重放（eventid ≤ 0 恒成立，仅当 eventid<0 才跳过——eventid 由调用方钳制，本函数不设防）。切片索引二次检查（0xd2f917 CMP RAX,RCX → 0xd2f940 panicIndex）为发送前的边界防御。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 循环边界 = len(events) | 0xd2f8d2 `CMP qword [RAX+0x8],RCX` |
| ID 字符串化 | 0xd2f8e4/0xd2f8e8 加载 ID ptr/len；0xd2f8ec `LEA RAX,[RSP+0x20]`（tmpBuf）；0xd2f8f4 CALL slicebytetostring |
| Atoi 及错误忽略 | 0xd2f8f9 CALL；返回后无 RBX/RCX（err）检查，0xd2f903 直接用 RAX |
| eventid 比较 | 0xd2f903 `CMP qword [RDX+0x18],RAX`（Subscriber.eventid @+0x18，DWARF 证实） |
| 连接 channel 投递 | 0xd2f91c `[RDX+0x8]`（Subscriber.connection @+0x8，chan *Event）；0xd2f923 `LEA RBX,[RDI+RAX*8]`；0xd2f92a CALL chansend1 |
| 边界 panic 防御 | 0xd2f917-0xd2f91a → 0xd2f940 CALL panicIndex |

## 并发面
无锁；调用点唯一且在 pump goroutine（register case），与 Add 天然串行。对 `s.connection` 的 chansend1 阻塞语义：64 缓冲满且订阅者消费停滞时，Replay 会阻塞 pump 主循环（连同 register/deregister/quit 全部事件处理）——这是无界订阅者消费停滞下的**整流阻塞点**（单点放大），语义实证（chansend1 无 select 包裹，0xd2f92a 裸调用）。登记为观察项；是否升级 P10 候选交批次汇总裁量（与上游 r3labs 同构行为，非本派生引入）。

## 未决项
无。
