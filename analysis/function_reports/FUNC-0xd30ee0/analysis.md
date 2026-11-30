# FUNC-0xd30ee0 — `sse.(*Server).Publish`（阻塞广播）

## 身份
| 项 | 值 |
|---|---|
| 签名 | DWARF：(s, string id, Event * event) **无 ~r0**；RTTI：func (*Server) Publish(string, *sse.Event)；但 nil-流分支返回 fmt.Errorf 构造的 error（RAX/RBX 双字）——签名口径矛盾见未决项 |
| 源位 | server.go:114（DWARF） |
| 指令数 | 66（entry 0xd30ee0，排他端 0xd31025=末条 0xd31020 JMP rel32 +5B，body 325B；pclntab 槽位 352B） |
| 入边 | 冻结 DB 入边=20，全部来自 chat_service（7 个调用方）：processMain@0xe07040（×10：0xe07e87/0xe0848f/0xe0874c/0xe08b00/0xe099da/0xe09ac0/0xe0a976/0xe0aa02/0xe0ccda/0xe0cd64）、doProcessQuestionForEvaluate@0xdf9040（×3）、doProcessQuestionForEval@0xdfc300（×3）、CompletionsEvaluate.func1@0xdf7140、CompletionsEval.func1@0xdf82c0、doProcessWhiteAnswer@0xdffe60、doProcessSensitiveInputReject@0xe00e00 |
| 出边 | 直呼 6 目标：sse.(*Server).getStream@0xd31100（0xd30f14）、sse.(*Server).process@0xd31280（0xd30f3a）、runtime.convTstring@0x40fd20（0xd30fb2）、fmt.Errorf@0x4fd300（0xd30fe1）、runtime.selectgo@0x450080（0xd30f8e）、runtime.morestack_noctxt.abi0@0x471de0（0xd31003）；无间接出边 |

## 语义（伪源码重建；asm+Ghidra 伪代码+ELF 直读一致，E5）
```go
func (s *Server) Publish(id string, event *Event) error {   // server.go:114（返回类型口径见未决项 1）
    stream := s.getStream(id)                                 // 0xd30f14（读锁内查表）
    if stream == nil {                                        // TEST/JZ @0xd30f19-0xd30f1c
        return fmt.Errorf("stream nil,id: %s", id)            // convTstring(id)@0xd30fb2 + any{type=string@0xf3a4c0,heap} 装配 @0xd30f9c-0xd30fc8
                                                              // Errorf(格式串 VA 0x10ff5ee, len 17, args)@0xd30fe1；ELF rodata 直读="stream nil,id: %s" ✓
    }
    ev := s.process(event)                                    // 0xd30f3a（EncodeBase64 开启时就地 base64 编码 Data）
    select {                                                  // selectgo(&scases,&order,nil,1,1,1) @0xd30f8e（0x450080）
    case stream.event <- ev:                                  // scase[0] @0xd30f60-0xd30f6f：.c=[str+0x10] event 通道，.elem=&ev @0xd30f6a
    case <-stream.quit:                                       // scase[1] @0xd30f53：.c=[str+0x18] quit（elem=0）
    }
    // selectgo 返回后直接 RET：RAX/RBX=(chosen,recvOK) 原样成为函数返回寄存器（无分支处理，E2 直证）
}
```
- scase 结构 16B×2 @RSP+0x70..0x90（先 XMM15 清零 @0xd30f44/0xd30f4a）；order 缓冲 @RSP+0x30。
- 20 处调用方站点中抽查 processMain@0xe07e87：CALL 后立即 `XOR EAX,EAX` 丢弃返回值（E3）——所有 chat_service 调用方不消费 Publish 返回值。

## 协议语义（SSE 服务端生命周期角色）
业务侧事件广播主入口（P0 链路 chat_service 的 SSE 推送）：查流 → 事件预处理（可 base64）→ 阻塞式投递到流的事件通道；若流已关闭（quit 被 close），select 的 `<-quit` 分支解除阻塞，广播放弃。流不存在时报错返回。事件通道缓冲=s.BufferSize（CreateStream 装配），满时 Publish 阻塞——背压传递到 chat_service 调用方。

## 并发面
- 阻塞 select 是双通道竞争点：event（投递）vs quit（关闭信号）——Go select 语义保证原子选择，无丢失唤醒。
- `ev` 为 process 返回的同一 *Event 指针（process 就地变异 Data）；**若调用方对同一 *Event 复用/并发 Publish，process 的就地改写构成数据竞争**（静态嫌疑，依赖调用方用法——chat_service 侧待查）→ P10 候选（ISSE-P06 候选，建议 P10 动态验证阶段核对 processMain 是否复用事件对象）。
- getStream 读锁仅覆盖查表；投递阶段无锁（通道自身同步）。
- DWARF/RTTI 均无返回类型 vs fmt.Errorf 必须有返回目标 + selectgo 结果寄存器直接透传——见未决项。

## 未决项
1. **返回值签名矛盾（重建阻断点）**：DWARF 原型无返回、RTTI 无返回，但 nil-流分支返回 error（RAX/RBX），select 成功分支把 selectgo 的 (chosen,recvOK) 原样留作返回寄存器且无后续指令（chosen=0 即发送成功时恰为 {0,0}=nil error 的 ABI 巧合）。重建建议按 `func Publish(id string, event *Event) error` 处理并在 R03 标 R_NEEDS_REVIEW；源级真实签名待 E4 上游核对。
2. 事件对象复用/并发 Publish 的 process 就地变异竞争（P10 候选）。
3. selectgo 第 4-6 实参 (1,1,1) 的形参名（nsend/nrecv/blocks 语义）为 go1.21.5 ABI 推断（标 B；selectgo 序言 RSI+RDI 合计与 R8b 存栈直证于 0x45009f-0x4500f5）。
