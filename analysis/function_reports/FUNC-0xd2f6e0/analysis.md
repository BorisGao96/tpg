# FUNC-0xd2f6e0 — `sse.(*EventLog).Add`（事件日志追加：ID 分配 + 时间戳 + append）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (e *EventLog) Add(ev *Event)`（DWARF 原型同形；RTTI 方法表 @*sse.EventLog） |
| 源位 | /go/src/app/pkg/r3labs/sse/event_log.go:16 |
| 指令数 | 86（entry 0xd2f6e0，排他端 0xd2f836，body 342B；asm 头部 body_end(excl) 0xd2f835=含端口径；pclntab 槽位 352B 含填充） |
| 入边 | 1：(*Stream).run.func1 @0xd317a0（0xd318c2，事件 case，AutoReplay 门控） |
| 出边 | 9 条全 CALL_DIRECT：strconv.FormatInt @0xd2f728、runtime.stringtoslicebyte @0xd2f735、runtime.gcWriteBarrier2 ×4（0xd2f750/0xd2f780/0xd2f7cf/0xd2f7f6）、time.Now @0xd2f764、runtime.growslice @0xd2f7b8、runtime.morestack_noctxt @0xd2f822 |

## 语义（伪源码重建；结构布局 DWARF E1 + asm E2 交叉，E5）
```go
func (e *EventLog) Add(ev *Event) {
    if ev.ID == "" && len(ev.Data) == 0 && ev.Event == "" && ev.Retry == "" {
        return                                            // 空事件门 @0xd2f6f7-0xd2f711：CMP qword [ev+0x20]/[ev+0x38]/[ev+0x50]/[ev+0x68],0 全零→0xd2f812 直返（Comment@0x80 不参与判定）
    }
    ev.ID = []byte(strconv.Itoa(len(e.events)))
    // len(e.events)=[e+0x8] @0xd2f71c；FormatInt(v,10)（base=10 @0xd2f720 EBX=10）@0xd2f728
    // stringtoslicebyte(nil, s) @0xd2f735 → ev.ID={ptr@[ev+0x18], len@[ev+0x20], cap@[ev+0x28]} @0xd2f73f-0xd2f760
    ev.timestamp = time.Now()                             // @0xd2f764 → ev={wall@[ev+0], ext@[ev+8], loc@[ev+0x10]} @0xd2f76e-0xd2f790（loc 写屏障）
    e.events = append(e.events, ev)
    // newLen=len+1 @0xd2f7a1；cap 不足→growslice(oldPtr,newLen,cap,1,*Event elem 类型 @0xf815e0) @0xd2f7b8
    // e.events={ptr@[e+0], len@[e+8], cap@[e+0x10]} 更新 @0xd2f7c2-0xd2f807；events[len-1]=ev @0xd2f807
}
```

## 协议语义
事件日志服务于 SSE `Last-Event-ID` 重连重放（配合 FUNC-0xd2f8a0 Replay）：每条非空事件入队时被分配**单调递增的十进制字符串 ID**（即 SSE wire 协议中 `id:` 行的载荷，值=当时队列长度下标），并盖 `time.Now` 时间戳。Event 结构 DWARF 实证（144B）：timestamp time.Time@0、ID/Data/Event/Retry/Comment **均为 []byte**@24/48/72/96/120——注意 ID 在本派生版中是 []byte 而非 string（stringtoslicebyte+三字组存储直证，且 DWARF 类型 <0x779ae>=[]uint8）。空事件（四个文本字段全空）不入日志。EventLog 本体为裸 slice 头（DWARF 24B，无 mutex 字段）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 四字段空值门 | 0xd2f6f7/0xd2f6fe/0xd2f705/0xd2f70c（len 域 +0x8 偏移：0x20/0x38/0x50/0x68）；全空直返 0xd2f812 |
| ID=itoa(队列长度) | 0xd2f71c `[e+0x8]`→0xd2f725 base10→0xd2f728 FormatInt→0xd2f735 stringtoslicebyte |
| ID 存储三字组 | [ev+0x18]/[ev+0x20]/[ev+0x28] @0xd2f760/0xd2f73f/0xd2f743 |
| 时间戳 | 0xd2f764 CALL time.Now；wall/ext/loc @0xd2f76e/0xd2f771/0xd2f790 |
| growslice 类型字 | 0xd2f7b1 `LEA RSI,[0xf815e0]`（*Event rtype：kind=54 Ptr, size=8，ELF 直读） |
| append 尾写 | 0xd2f7fe/0xd2f807 `[RAX+RBX*8-0x8]=ev` |

## 并发面
无锁。EventLog 仅被 pump goroutine（run.func1）经 Add/Replay 触达，所有权单一（ confinement 代替互斥）；Clear（FUNC-0xd2f840）零调用方。addSubscriber（ServeHTTP goroutine）不直接触达 EventLog，Replay 亦经 pump 的 register case 执行——无跨 goroutine 共享写。无 P10 候选。

## 未决项
无。
