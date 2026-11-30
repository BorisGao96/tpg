# FUNC-0xd30920 — `sse.(*Server).CreateStream`（订阅流注册，组内最大函数）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (s *Server) CreateStream(id string) *Stream`（DWARF：(s, string id, Stream *~r0)；RTTI：func (*Server) CreateStream(string) *sse.Stream） |
| 源位 | server.go:78（DWARF） |
| 指令数 | 166（entry 0xd30920，排他端 0xd30c6c=末条 0xd30c67 JMP rel32 +5B，body 844B；pclntab 槽位 864B 含对齐填充） |
| 入边 | 冻结 DB 入边=1：sse.(*Server).ServeHTTP @0xd2fe93（FUNC-0xd2f980，http.go:16，server.go 组 a） |
| 出边 | 直呼 14 目标：sync.(*RWMutex).Lock@0x480280（0xd30978）、runtime.mapaccess1_faststr@0x4176c0（0xd309d1/0xd30bf4 两处）、runtime.makechan@0x40a300 ×4（0xd30a24/0xd30a37/0xd30a4d/0xd30a60）、runtime.newobject@0x412380（0xd30a71）、runtime.gcWriteBarrier1@0x473ca0（0xd30a95）、gcWriteBarrier4@0x473d00（0xd30ae8）、gcWriteBarrier2@0x473cc0（0xd30b40/0xd30ba5）、sse.(*Stream).run@0xd313e0（0xd30b66）、runtime.mapassign_faststr@0x417e60（0xd30b8e）、runtime.morestack_noctxt.abi0@0x471de0（0xd30c53）；间接 2 条：CALL RAX@0xd30bd1 / CALL RSI@0xd30c21（两路径的 defer funcval 运行） |

## 语义（伪源码重建；asm+Ghidra 伪代码+DWARF 结构+ELF 符号四方一致，E5）
```go
func (s *Server) CreateStream(id string) *Stream {   // server.go:78
    s.mu.Lock()                                       // &s.muStreams=s+0x38 @0xd3096c-0xd30978
    defer s.mu.Unlock()                               // 闭包 CreateStream.func1 FUNC-0xd30c80 @0xd30983-0xd309a9
    if s.streams[id] != nil {                         // mapaccess1_faststr @0xd309d1（map 类型 0xf8c6e0）；CMP [RAX],0 @0xd309d6
        return s.streams[id]                          // 已存在路径 0xd30be1-0xd30c09：再取值，跑 defer 后返回现存 *Stream（0xd30c21 CALL RSI）
    }
    str := new(Stream)                                // newobject(Stream 类型描述符 0x10a14c0) @0xd30a71
    str.ID = id                                       // +0x0=id.ptr（写屏障 0xd30a82-0xd30aa5）、+0x8=id.len @0xd30a7e
    str.event = make(chan *Event, s.BufferSize)       // s.BufferSize=[s+0x10] @0xd309ee；makechan(0xf3f040, buf) @0xd30a4d → +0x10
    str.quit = make(chan struct{})                    // makechan(0xf3d400, 0) @0xd30a60 → +0x18
    str.register = make(chan *Subscriber)             // makechan(0xf3f080, 0) @0xd30a24 → +0x30
    str.deregister = make(chan *Subscriber)           // makechan(0xf3f080, 0) @0xd30a37 → +0x38
    str.subscribers = 空 slice（array=&runtime.zerobase@0x2298dc0 @0xd30abc，len=cap=0 @0xd30ab0）    // +0x40/0x48/0x50
    str.Eventlog = 空 slice（@0xd30b20/0xd30b25）     // +0x58/0x60/0x68
    str.AutoReplay = s.AutoReplay                     // [s+0x1b] @0xd309f7 → [str+0x74] @0xd30aa8
    str.isAutoStream = s.AutoStream                   // [s+0x1a] @0xd30a00 → [str+0x75] @0xd30ac0
    str.OnSubscribe = s.OnSubscribe                   // [s+0x20] @0xd30a09 → [str+0x78] @0xd30b5b（写屏障）
    str.OnUnsubscribe = s.OnUnsubscribe               // [s+0x28] @0xd30a12 → [str+0x80] @0xd30b5f
    str.run()                                         // 0xd30b66 直接 CALL（无 newproc 于本函数；run 内部 go run.func1，见交叉参照）
    s.streams[id] = str                               // mapassign_faststr @0xd30b8e；写屏障存 *Stream @0xd30bb9
    return str                                        // 返回槽 [RSP+0x30] @0xd30bbc
}
```
- writeBarrier 全局开关 @0x22995e0（runtime.writeBarrier），三处写屏障分支模式一致。
- 通道类型名（Ghidra RTTI 命名）：chan__sse_Event___Chan_type=chan *Event、chan__sse_Subscriber___Chan_type=chan *Subscriber、chan_struct______Chan_type=chan struct{}——尾缀 `___` 即指针标记（与 map_string__sse_Stream___=map[string]*Stream 同规律）。

## 协议语义（SSE 服务端生命周期角色）
订阅流注册入口：**幂等**——同名流已存在直接返回（不重建、不重启）。新建时把服务器级配置（BufferSize/AutoReplay/AutoStream/OnSubscribe/OnUnsubscribe）拷贝进 Stream，装配 4 通道（事件缓冲 chan 大小=BufferSize）、空订阅者表/事件日志，调用 run() 启动该流的 loop goroutine（run 为启动器：newobject(funcval)+newproc，见 FUNC-0xd313e0，注册进 streams 注册表。写锁全程持有。

## 并发面
- 写锁（muStreams）覆盖构造+run+注册全过程；defer Unlock 保证异常路径释放。
- run() 在写锁持有期间被同步调用；run 只装配 funcval 并 newproc 后立即返回（FUNC-0xd313e0 实测：29 指令，末 CALL runtime.newproc@0x448540），锁内滞留时间短（观察，非风险定性）。
- run.func1 goroutine 与 Close/Publish 的通道握手：close(quit) 由 quitOnce 保证一次（Stream.close 交叉参照）。
- 无静态数据竞争嫌疑：streams map 读写全在锁内；新 Stream 未发布前不逃逸至他 goroutine（run 内部 goroutine 经 chan 通信——group c 域）。
- P10 候选（静态嫌疑，本函数间接涉及）：str.run() 于锁内同步调用，若 run.func1 回调链在同 goroutine 前再取 muStreams 读锁需 group c 证实/证伪；本组未见直接证据，仅登记观察线索。

## 未决项
1. 上游 github.com/r3labs/sse v2 的 CreateStream 是否同样在锁内同步调用 run()、是否有 AutoStream 条件分支——本地派生码无 AutoStream 判断（无 AutoStream 相关 branch 于 0xd30b5b-0xd30b66），与上游形态核对为 E4 任务（标 B）。
