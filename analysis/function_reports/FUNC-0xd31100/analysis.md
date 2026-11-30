# FUNC-0xd31100 — `sse.(*Server).getStream`（读锁保护的流查询，内部共享方法）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (s *Server) getStream(id string) *Stream`（DWARF：(s, string id, Stream *~r0)；RTTI：func (*Server) getStream(string) *sse.Stream） |
| 源位 | server.go:145（DWARF） |
| 指令数 | 57（entry 0xd31100，排他端 0xd31207=末条 0xd31202 JMP rel32 +5B，body 263B；pclntab 槽位 288B） |
| 入边 | 冻结 DB 入边=9（5 个调用方）：sse.(*Server).ServeHTTP@0xd2f980（0xd2fe64）、StreamExists@0xd30e80（0xd30e93）、Publish@0xd30ee0（0xd30f14）、TryPublish@0xd31040（0xd31060）、chat_service.processMain@0xe07040（×5：0xe08860/0xe09bda/0xe09c48/0xe0ab60/0xe0ce61） |
| 出边 | 直呼 3 目标：sync.runtime_SemacquireRWMutexR@0x46f9a0（0xd31156，写者等待时）、runtime.mapaccess1_faststr@0x4176c0（0xd311a8）、runtime.morestack_noctxt.abi0@0x471de0（0xd311ee）；间接 1 条：CALL RSI@0xd311c2（defer funcval 运行）。另有**内联的 RLock 原子段**：LOCK XADD dword ptr [RAX+0x48],1 @0xd31131（muStreams.readerCount=s+0x38+0x10，go1.21 sync.RWMutex 布局） |

## 语义（伪源码重建；asm+Ghidra 伪代码+DWARF 字段偏移一致，E5）
```go
func (s *Server) getStream(id string) *Stream {   // server.go:145
    s.mu.RLock()                                   // 内联：LOCK XADD readerCount(s+0x48),+1 @0xd31131
                                                   // 若负（有写者等待）→ SemacquireRWMutexR(readerSem=s+0x44) @0xd3114b-0xd31156
    defer s.mu.RUnlock()                           // 闭包 getStream.func1 FUNC-0xd31220 @0xd31170-0xd3118f
    str := s.streams[id]                           // mapaccess1_faststr（map 类型 0xf8c6e0）@0xd311a8；取值 @0xd311ad
    return str                                     // 返回槽 [RSP+0x28]
}
```
- 与写者函数对照：Close/CreateStream/RemoveStream 用写锁（CALL Lock@0x480280），本函数读锁被编译器内联展开——readerCount@+0x48、readerSem@+0x44 与 DWARF RWMutex 布局（w@0/writerSem@8/readerSem@C/readerCount@10/readerWait@14，muStreams 基址 s+0x38）逐字段吻合。

## 协议语义
服务器内部共享的流查找器：Publish/TryPublish/StreamExists/ServeHTTP 与 chat_service.processMain 都经它取流。读锁语义允许多读者并发查询，只在有写者排队时挂起——广播热路径的主要读侧。

## 并发面
- 读锁/写锁配对完整（defer RUnlock）；map 读在读锁内，与三个写者互斥——**streams map 无无锁访问，正面结论**。
- chat_service.processMain 直接调用 getStream（绕过 Publish 的 nil 错误分支），取流后自行使用——锁仅在 getStream 内部，返回后 Stream 状态由通道/once 保护（设计观察）。

## 未决项
无
