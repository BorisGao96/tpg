# FUNC-0xd30760 — `sse.(*Server).Close`（订阅流全量关闭）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (s *Server) Close()`（DWARF：void Close(Server * s)，无返回；RTTI：func (*Server) Close()） |
| 源位 | server.go:67（DWARF） |
| 指令数 | 68（entry 0xd30760，排他端 0xd308b6=末条 0xd308b1 JMP rel32 +5B，body 342B；pclntab 槽位 352B 含对齐填充，三口径并存） |
| 入边 | 冻结 DB 入边=0（无直接调用方；indirect_call_inventory 亦无间接入边登记——业务路径未见调用，推测未启用，标 B） |
| 出边 | 全 rel32 直呼 8 个目标：sync.(*RWMutex).Lock@0x480280（0xd307a0）、runtime.duffzero 内部入口@0x47438b（0xd307f2）、runtime.mapiterinit@0x4141c0（0xd30807）、runtime.mapaccess1_faststr@0x4176c0（0xd30832）、sse.(*Stream).close@0xd314c0（0xd3083a）、runtime.mapdelete_faststr@0x418280（0xd30860）、runtime.mapiternext@0x414460（0xd3086a）、runtime.morestack_noctxt.abi0@0x471de0（0xd308a7）；间接 1 条：CALL RAX@0xd30889（defer funcval 运行） |

## 语义（伪源码重建；asm+Ghidra 伪代码+ELF 符号三方一致，E5）
```go
func (s *Server) Close() {
    s.mu.Lock()                                  // &s.muStreams=s+0x38 @0xd30793-0xd307a0
    defer s.mu.Unlock()                          // 闭包 Close.func1 FUNC-0xd308c0，defer 记录装配 @0xd307ab-0xd307ce（fn=0xd308c0, arg=mu）
    for id := range s.streams {                  // s.streams=s+0x30 @0xd307db；mapiterinit @0xd30807（map 类型描述符 0xf8c6e0 = map[string]*sse.Stream）
        s.streams[id].close()                    // mapaccess1_faststr @0xd30832 → *Stream 指针 @0xd30837 → (*Stream).close @0xd3083a
        delete(s.streams, id)                    // mapdelete_faststr @0xd30860
    }
    // 0xd3087e-0xd30889 运行 defer → mu.Unlock()；0xd308a2 栈扩容路径 morestack_noctxt
}
```
- 0xd30791 `TEST byte ptr [RAX],AL` 为编译器 nil 守卫（首字段探测读）。
- Server 字段偏移与 DWARF 结构（80B，DIE @0x17346a）逐项吻合：+0x30 streams(map[string]*Stream)、+0x38 muStreams(sync.RWMutex)。

## 协议语义（SSE 服务端生命周期角色）
服务端整体关闭入口：对 streams 注册表中**每一个** Stream 执行 `close()`（经 quitOnce 同步一次的关闭，见 FUNC-0xd314c0：sync.(*Once).doSlow@0x47f080 交叉参照），使各 Stream 的 run 循环 goroutine 退出、Publish 的 `<-quit` 分支解除阻塞；随后清空注册表。全程持 muStreams 写锁，保证与 CreateStream/RemoveStream/getStream 的互斥。

## 并发面
- 写锁（sync.(*RWMutex).Lock）覆盖整个遍历-关闭-删除过程；defer Unlock 经闭包 FUNC-0xd308c0（0xd308e0 CALL sync.(*RWMutex).Unlock@0x4803e0）。
- 闭包/defer 包装器含编译器标准 panic.argp 帧调整前置码（Ghidra 伪代码直证：`CURRENT_G._panic != nil && _panic.argp == &local → 改写`）。
- 无 goroutine/channel 直接创建；无静态数据竞争嫌疑（map 访问全程持写锁）。

## 未决项
1. 冻结 DB 无任何调用方（直接/间接均无登记）：Close 在业务路径中疑似未被调用（服务退出清理缺失），R07 集成期需确认是否补接线（标 B）。
