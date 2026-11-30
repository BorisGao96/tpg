# FUNC-0xd317a0 — `sse.(*Stream).run.func1`（事件泵主循环：select 四路分发）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func1(str *Stream)`（DWARF 原型：void run.func1(Stream * str)；闭包形态，无捕获变量——static funcval 0x19bfcc8 仅含代码指针，ELF 直读自证） |
| 源位 | /go/src/app/pkg/r3labs/sse/stream.go:51 |
| 指令数 | 351（entry 0xd317a0，排他端 0xd31e12，body 1650B；asm 头部 body_end(excl) 0xd31e11=含端口径；pclntab 槽位 1664B 含填充；本组最大函数） |
| 入边 | 0 条 CALL_DIRECT——经 run.func2 蹦床 CALL_INDIRECT @0xd31485 进入（goroutine 主体） |
| 出边 | 29 条全 CALL_DIRECT：runtime.selectgo @0xd31889、EventLog.Add @0xd318c2、runtime.growslice ×2（0xd31940/0xd31bf5）、runtime.gcWriteBarrier2 ×4 + gcWriteBarrier1 ×1、EventLog.Replay @0xd319b8、runtime.closechan ×5（0xd31a00/0xd31a60/0xd31b00/0xd31b66）、runtime.chansend1 ×7（0xd31a34/0xd31b38/0xd31d90/0xd31d98/0xd31da0/0xd31dc1/0xd31df8）、runtime.panicIndex ×2（0xd31a90/0xd31a98）、runtime.typedslicecopy @0xd31c53、runtime.newobject @0xd31ce0、runtime.newproc @0xd31d60、runtime.panicSliceB @0xd31d80、runtime.panicSliceAcap @0xd31d88、runtime.morestack_noctxt @0xd31e03 |

## 语义（伪源码重建；Stream 136B 布局 DWARF E1 + select/原子/切片运算 asm E2 三方交叉，E5）
```go
func (str *Stream) runLoop() {  // 即 run.func1，由 run() 的 go 语句启动
    for {                                                // 循环尾 JMP 0xd317c5
        select {                                         // 4 个 scase @RSP+0xd0..0x110，order @RSP+0x70
        case <-str.quit:                                 // case 0：chan 加载 [str+0x18] @0xd317f5
            for i := 0; i < len(str.subscribers); i++ {  // len @0xd319e0 [str+0x48]
                close(str.subscribers[i].connection)     // 0xd319f7 [sub+0x8]→0xd31a00 closechan
                if str.subscribers[i].removed != nil {   // 0xd31a23 [sub+0x10]；TEST
                    str.subscribers[i].removed <- struct{}{}  // 0xd31a2f-0xd31a34 chansend1（elem 指针为哑元，chan struct{}）
                    close(str.subscribers[i].removed)         // 0xd31a60 closechan
                }
            }
            atomic.StoreInt32(&str.subscriberCount, 0)   // 0xd31a79 `XCHG dword [str+0x70],EAX`（EAX=0）
            str.subscribers = nil                        // 0xd31a7c `MOV qword [str+0x48],0`（len 清零）
            return                                       // 0xd31a8c RET
        case event := <-str.event:                       // case 1：chan 加载 [str+0x10] @0xd317e5；elem @RSP+0xb8
            if str.AutoReplay {                          // 0xd318b5 CMP byte [str+0x74],0（DWARF：AutoReplay @116）
                str.Eventlog.Add(event)                  // 0xd318bb LEA RCX,[str+0x58]（Eventlog @88）；0xd318c2 CALL
            }
            for i := 0; i < len(str.subscribers); i++ {  // @0xd31de0 循环
                str.subscribers[i].connection <- event   // 0xd31db2-0xd31dc1 chansend1（[sub+0x8]，&event）
            }
        case subscriber := <-str.deregister:             // case 2：chan 加载 [str+0x38] @0xd317d5；elem @RSP+0xc0
            idx := -1                                    // 0xd31ab0 未命中置 -1
            for i, s := range str.subscribers {          // 查找 @0xd31aa0-0xd31aac（CMP [subs+i*8],sub）
                if s == subscriber { idx = i; break }
            }
            if idx >= 0 {                                // 0xd31ac0 CMP RAX,-1；JZ 跳到 OnUnsubscribe
                atomic.AddInt32(&str.subscriberCount, -1)     // 0xd31ad0 `XADD.LOCK dword [str+0x70],EBX`（EBX=-1）
                close(str.subscribers[idx].connection)        // 0xd31b00 closechan
                if str.subscribers[idx].removed != nil {      // 0xd31b2b-0xd31b2e
                    str.subscribers[idx].removed <- struct{}{}  // 0xd31b38 chansend1
                    close(str.subscribers[idx].removed)         // 0xd31b66 closechan
                }
                str.subscribers = append(str.subscribers[:idx], str.subscribers[idx+1:]...)
                // 删除=切片拼接：growslice @0xd31bf5（*Subscriber elem 类型 @0xf816a0）+ typedslicecopy @0xd31c53；len/cap/ptr 回写 @0xd31c65-0xd31c9d
            }
            if str.OnUnsubscribe != nil {                // 0xd31cac [str+0x80]（OnUnsubscribe @128，DWARF 字段名实证）——idx=-1 亦执行！
                go str.OnUnsubscribe(str.ID, subscriber) // 0xd31ce0 newobject(包装类型 @0x1026ec0)；F=run.func1.1 @0xd31ce5；newproc @0xd31d60
            }
        case subscriber := <-str.register:               // case 3：chan 加载 [str+0x30] @0xd317c5；elem @RSP+0xc8
            str.subscribers = append(str.subscribers, subscriber)
            // 0xd31915 len+1；不足→growslice @0xd31940；append 尾写 @0xd3199f；len/ptr 回写 @0xd31981/0xd3196a
            if str.AutoReplay {                          // 0xd319a4 CMP byte [str+0x74],0
                str.Eventlog.Replay(subscriber)          // 0xd319ae-0xd319b8 CALL
            }
        }
    }
}
```

## 协议语义
MOD-038 服务端 SSE 的**核心调度中枢**：每 Stream 一条 goroutine，以 select 轮询四 channel，实现事件广播（case 1：`event` channel 收到的 *Event 原样投递到全部订阅者 connection，事件文本含 `data:`/`id:`/`event:`/`retry:` 行由客户端侧 processEvent 解析）、订阅注册+Last-Event-ID 补投（case 3：AutoReplay 门控 EventLog.Replay）、退订清理（case 2：关连接 channel、信号 removed、切片删除、异步 OnUnsubscribe 通知）、关停清算（case 0：全部关停、计数清零、退出）。AutoReplay（0x74）同时门控 Add 与 Replay——与字段名语义一致（DWARF），isAutoStream（0x75）仅由 addSubscriber 用于 removed channel 创建。

### 派生语义要点（相对上游 r3labs 同名循环的差异面，按二进制实证陈述）
1. **OnUnsubscribe 无条件触发**：deregister case 中即使订阅者未在册（idx=-1，0xd31ac0 JZ 直达 0xd31cac），仍执行 `go OnUnsubscribe(ID, sub)`——重复退订/未注册退订也会通知业务层（E2 直证；是否符合预期语义待业务确认）。
2. **select case 源序**：quit(0)/event(1)/deregister(2)/register(3)（scase 数组序=selectgo 返回索引语义，E2）。
3. 计数维护：+1 在 addSubscriber（另一 goroutine），−1/清零在本循环，全部原子指令（XADD/XCHG，0xd31ad0/0xd31a79）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| selectgo 调用 | 0xd31881 `LEA RAX,[RSP+0xd0]`（scase0）；0xd31876 ESI=4（ncases）；0xd3187b R8D=1（block）；0xd31889 CALL |
| scase 数组装配 | quit:[str+0x18]@0xd317f5→[RSP+0xd0]；event:[str+0x10]@0xd317e5→[RSP+0xe0]；deregister:[str+0x38]@0xd317d5→[RSP+0xf0]；register:[str+0x30]@0xd317c5→[RSP+0x100] |
| case 分派 | 0xd31891 JZ（case0）/0xd3189b CMP 1/0xd318e4 CMP 2/0xd31905（case3 兜底） |
| AutoReplay 门 ×2 | 0xd318b5（Add 前）/0xd319a4（Replay 前） |
| 原子指令 | 0xd31a79 XCHG（清零）/0xd31ad0 LOCK XADD（-1）；addSubscriber 侧 +1 为 LOCK XADD @0xd31586 |
| 切片删除 | growslice 0xd31bf5；typedslicecopy 0xd31c53（类型 @0xf816a0）；边界 panic 0xd31d80/0xd31d88 |
| OnUnsubscribe 启动 | 0xd31cac 加载 [str+0x80]→0xd31ce0 newobject→0xd31ce5 F=0xd31e20→0xd31d60 newproc |

## 并发面（Go 专项集中审查点）
- **所有权模型**：subscribers 切片与 Eventlog 仅在本 goroutine 读写（Add/Replay/删除全在 pump），跨 goroutine 只经 register/deregister/event/quit 四 channel 交接——confinement 代替互斥，二进制内无 mutex 触达（与 EventLog 无锁布局一致）。
- subscriberCount 为共享计数，三处访问全为原子指令（XADD ×2 / XCHG ×1）——无数据竞争；但"+1（addSubscriber）→入队（register channel）→append（本循环）"与"−1 仅在命中删除时"的组合意味着计数瞬时可偏离 len(subscribers)（见 FUNC-0xd31560 未决注记），非内存安全问题是语义时序观察。
- chansend1 于订阅者 connection（64 缓冲）为裸阻塞发送（case 1 广播 @0xd31dc1-0xd31df8、case 2/0 的 removed 信号 @0xd31a34/0xd31b38）——慢订阅者消费停滞时阻塞泵整条流水线（含 quit 处理）；removed 缓冲 1 仅缓解单次信号。与上游 r3labs 同构（E4 存证），登记为 P10 候选评审项（批次汇总裁定）。
- 事件日志在 AutoReplay 开启且 Stream 长期存活时单调增长（Clear 无调用方）——内存上限语义无在库裁剪逻辑，登记为同批观察项。

## 未决项
1. OnUnsubscribe 对未在册订阅者仍触发（语义要点 1）：二进制实证，业务预期未随仓库提供，登记待语义确认。
2. 上游 r3labs/sse 对应 run 循环的逐行对照未做（上游源码未随仓库提供）；本报告仅记录二进制行为与 DWARF 字段名（Eventlog/AutoReplay/register/deregister 等）与上游命名的同源性线索（E4 线索级）。
