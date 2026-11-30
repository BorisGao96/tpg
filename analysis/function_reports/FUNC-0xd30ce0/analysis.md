# FUNC-0xd30ce0 — `sse.(*Server).RemoveStream`（订阅流注销）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (s *Server) RemoveStream(id string)`（DWARF：void RemoveStream(Server * s, string id)，无返回；RTTI：func (*Server) RemoveStream(string)） |
| 源位 | server.go:95（DWARF） |
| 指令数 | 62（entry 0xd30ce0，排他端 0xd30e05=末条 0xd30e00 JMP rel32 +5B，body 293B；pclntab 槽位 320B） |
| 入边 | 冻结 DB 入边=1：sse.(*Server).ServeHTTP.func1 @0xd30730（FUNC-0xd30660，http.go:61，DELETE 处置路径，组 a） |
| 出边 | 直呼 6 目标：sync.(*RWMutex).Lock@0x480280（0xd30d20）、runtime.mapaccess1_faststr@0x4176c0（0xd30d6a/0xd30d8f）、sse.(*Stream).close@0xd314c0（0xd30d97）、runtime.mapdelete_faststr@0x418280（0xd30db6）、runtime.morestack_noctxt.abi0@0x471de0（0xd30dea）；间接 1 条：CALL RAX@0xd30dc8（defer funcval 运行） |

## 语义（伪源码重建；asm+Ghidra 伪代码+DWARF 偏移一致，E5）
```go
func (s *Server) RemoveStream(id string) {        // server.go:95
    s.mu.Lock()                                    // &s.muStreams=s+0x38 @0xd30d0f-0xd30d20
    defer s.mu.Unlock()                            // 闭包 RemoveStream.func1 FUNC-0xd30e20 @0xd30d2b-0xd30d4b
    if s.streams[id] != nil {                      // mapaccess1_faststr @0xd30d6a；CMP [RAX],0 @0xd30d6f；JZ 跳过 @0xd30d73
        s.streams[id].close()                      // mapaccess1 @0xd30d8f → (*Stream).close @0xd30d97（quitOnce 一次关闭 quit）
        delete(s.streams, id)                      // mapdelete_faststr @0xd30db6
    }
    // 0xd30dc0-0xd30dc8 运行 defer → mu.Unlock()
}
```

## 协议语义
单流注销：存在才关闭+移除（不存在静默返回）。close(quit) 经 quitOnce 幂等；移除后该流 ID 可被 CreateStream 重建。由 HTTP DELETE 处置（ServeHTTP.func1，http.go:61）调用——订阅生命周期与 HTTP 请求挂钩。

## 并发面
写锁全程持有；与 Publish/TryPublish 的 getStream 读锁互斥——删除期间到达的 Publish 将得到 nil（返回错误分支）。无静态数据竞争嫌疑。

## 未决项
无
