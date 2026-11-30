# FUNC-0xd2f840 — `sse.(*EventLog).Clear`（事件日志清空；本构建无静态调用方）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (e *EventLog) Clear()`（DWARF 原型：void Clear(EventLog * e)；RTTI 方法表 @*sse.EventLog） |
| 源位 | /go/src/app/pkg/r3labs/sse/event_log.go:27 |
| 指令数 | 18（entry 0xd2f840，排他端 0xd2f882，body 66B；asm 头部 body_end(excl) 0xd2f881=含端口径；pclntab 槽位 96B 含填充） |
| 入边 | **0**（DB CALL_DIRECT=0；EventLog 为具体类型无接口分发路径，亦无 funcval 引用——在本构建中为不可达保留方法） |
| 出边 | 2 条全 CALL_DIRECT：runtime.gcWriteBarrier1 @0xd2f860、runtime.morestack_noctxt @0xd2f876 |

## 语义（伪源码重建；E2）
```go
func (e *EventLog) Clear() {
    e.events = nil    // MOVUPS [e+0x8],XMM15 @0xd2f84a（len@[e+8] 与 cap@[e+0x10] 一起清零）
                      // MOV qword [e],0 @0xd2f868（ptr@[e] 清零，带写屏障分支 0xd2f84f-0xd2f865）
}
```
仅 3 条有效写：slice 头三字清零（先 len/cap 后 ptr，旧 ptr 经写屏障通知 GC）。无缩容、无逐元素释放——语义为整表弃用（原 events 切片与其中 *Event 一并交由 GC）。

## 协议语义
事件日志（Last-Event-ID 重放缓冲）的清空入口。在本构建中无任何静态调用方（0 入边），属保留 API/上游形态维护位：EventLog 生命周期完全由 pump goroutine 的 Add/Replay 驱动，从无清空路径，即事件日志随 Stream 存活单调增长（上限由上游/部署层语义决定，二进制内未见裁剪）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| len/cap 清零 | 0xd2f84a `MOVUPS xmmword [RAX+0x8],XMM15` |
| ptr 清零（写屏障守卫） | 0xd2f84f CMP [0x22995e0],0 → 0xd2f858 加载旧值 → 0xd2f868 `MOV qword [RAX],0` |

## 并发面
无锁。因零调用方，无实际并发暴露；若未来被非 pump goroutine 调用将与 Add/Replay 构成数据竞争（EventLog 无互斥字段，DWARF 24B 布局直证）——登记为使用约束而非现症。无 P10 候选。

## 未决项
无。
