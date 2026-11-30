# FUNC-0xd2dae0 — `(*Client).readLoop`（事件读循环主体，goroutine 内）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *Client) readLoop(reader *EventStreamReader, outCh chan *Event, erChan chan error)`（DWARF 原型四参；Golang stacktrace `func (*Client) readLoop(8, 8, 8, 8)`） |
| 源位 | client.go:241（DWARF decl_line 241） |
| 指令数 | 159（entry 0xd2dae0，排他端 0xd2dda6=末条 JMP 0xd2dda1(5B) 推导，body 710B；asm 头部标签 0xd2dda5 含端口径偏小 1；pclntab 槽位 736B 含对齐填充，三口径并存） |
| 入边 | 1 条 CALL_DIRECT：FUNC-0xd2da80（startReadLoop.func1，读循环 goroutine 根）@0xd2daa7 |
| 出边 | CALL_DIRECT：(*EventStreamReader).ReadEvent（0xd2db13→0xd2f5a0）、processEvent（0xd2db91→0xd2e5a0）、runtime.convTslice（0xd2dc75→0x40fdc0）、sync/atomic.(*Value).Store（0xd2dc93→0x477d00）、runtime.chansend1 ×3（0xd2dce0 发 outCh/0xd2dd52 发 err/0xd2dd69 发 EOF 静态值→0x40a4e0）、runtime.ifaceeq（0xd2dd20→0x408980）、gcWriteBarrier2（0xd2dc57）、morestack_noctxt（0xd2dd88）；间接边 2 条：CALL RCX @0xd2db63（connectedcb funcval）/@0xd2dd46（disconnectcb funcval） |

## 语义（伪源码重建；asm+伪代码+ELF 直读三方一致，E5）
```go
func (c *Client) readLoop(reader *EventStreamReader, outCh chan *Event, erChan chan error) {
    for {                                                            // 0xd2db0b
        line, err := reader.ReadEvent()                              // 0xd2db13；ReadEvent 返回 ([]uint8, error)（DWARF @0x82283a：~r0 []uint8, ~r1 error）——RAX=line.ptr/RBX=len/RCX=cap/RDI=err.tab/RSI=err.data
        if err != nil {                                              // TEST RDI @0xd2db22 → 0xd2dd05
            if err == io.EOF {                                       // tab 快比较 [io.EOF 全局 0x2242e10].tab==err.tab @0xd2dd05；ifaceeq 全等 @0xd2dd20（io.EOF=symtab OBJECT @0x2242e10，itab *errors.errorString,error @0x1af6540，errorString{s="EOF"}@0x2242eb0）
                erChan <- <静态 nil error>                           // 0xd2dd5d-0xd2dd69：chansend1(erChan, &0x1af1490)；该 16B 静态在 ELF 直读=全零 {nil,nil} —— 发送 nil error（见语义注记）
                return                                               // 0xd2dd6e
            }
            if c.disconnectcb != nil {                               // [c+0x28] funcval 判空 @0xd2dd31
                c.Connected = false                                  // [c+0x91]=0 @0xd2dd38
                c.disconnectcb(c)                                    // CALL [funcval] @0xd2dd46（RAX=c）
            }
            erChan <- err                                            // chansend1(erChan,&err) @0xd2dd52
            return
        }
        if !c.Connected && c.connectedcb != nil {                    // [c+0x91]==0 @0xd2db33 && [c+0x30]!=0 @0xd2db3c
            c.Connected = true                                       // [c+0x91]=1 @0xd2db52
            c.connectedcb(c)                                         // CALL [funcval] @0xd2db63（RAX=c；event/err 三暂存 @0xd2db43-0xd2db74）
        }
        event, err := c.processEvent(line)                           // 0xd2db91：RAX=c, RBX/RCX/RDI=line.ptr/len/cap → 返回 RAX=*Event/RBX/RCX=err
        if err == nil {                                              // TEST RBX @0xd2dba5
            if len(event.ID) == 0 {                                  // [event+0x20]（ID@0x18 的 len 槽）==0 @0xd2dbca-0xd2dbd1
                if v, ok := c.LastEventID.Load().([]uint8); ok {     // Load：[c+0x70] tab@0xd2dbe5；nil 或 ==&sync/atomic.firstStoreInProgress(0x2298dce) → 零值 @0xd2dbee-0xd2dc11；类型字==[]uint8 rtype(0xf293e0, ELF size=24 直读) @0xd2dc20 → 解出 {ptr,len,cap}
                    event.ID = v                                     // [event+0x18/0x20/0x28] @0xd2dc41-0xd2dc67（gcWriteBarrier2 @0xd2dc57）
                }
            } else {
                c.LastEventID.Store(event.ID)                        // convTslice(event.ID{+0x18,+0x20,+0x28}) @0xd2dc75 → Value.Store(&c.LastEventID, iface{[]uint8, ptr}) @0xd2dc93（RAX=&c+0x70, RBX=0xf293e0）
            }
            if len(event.ID) != 0 || len(event.Data) != 0 || len(event.Event) != 0 || len(event.Retry) != 0 {
                                                                         // [event+0x20]/[+0x38]/[+0x50]/[+0x68] 四 len 槽联判 @0xd2dcb3-0xd2dcce
                outCh <- event                                          // chansend1(outCh, &event) @0xd2dce0
            }
        }
    }
}
```
**语义注记（EOF 分支）**：err==io.EOF 时发送的静态 16B（0x1af1490）ELF 直读为全零，即向 erChan 发送 **nil error**（E2）——func1 的 select 收到后以 nil 返回 RetryNotify，重试循环以"成功"结束（推断 B：干净关闭=正常结束语义；上游 r3labs/sse v2 同位置发送 io.EOF 本身，为 fork 差异，E4）。非 EOF 错误发送原 err（&[rsp+0x68]）。

## 协议语义（SSE 生命周期角色）
事件读循环主体（生命周期第 5 步，常驻读 goroutine）：逐行从 EventStreamReader 取原始行（ReadEvent→[]uint8），交 processEvent 解析为 Event 结构；首次成功读取触发 connectedcb（连接建立通知）；SSE `id:` 行经 processEvent 后驱动 LastEventID 的存取（有 id→atomic.Value.Store 记住，供重连时 `Last-Event-ID` 头使用；无 id→回填上次 id）；全空事件（ID/Data/Event/Retry 均 0，即仅注释/心跳行）被丢弃不投递；错误路径区分干净 EOF（nil error=正常终局）与异常断开（disconnectcb+原错误上抛）。这是 SSE"服务器→客户端"方向的唯一数据泵。

## 并发面
- 运行于 startReadLoop 派生的专用 goroutine；与订阅方 goroutine 仅经 outCh/erChan（均 unbuffered）通信。
- `c.LastEventID`（sync/atomic.Value @c+0x70）为 **原子访问**（Load/Store，含 firstStoreInProgress 哨兵检查）——重连循环中订阅方 goroutine 读（request 侧组头用，待 request 报告确认）、本 goroutine 写，原子性正确。
- `c.Connected`（bool @c+0x91）与 connectedcb/disconnectcb funcval（c+0x30/c+0x28）由本 goroutine 无锁读写。回调字段由订阅调用方在 NewClient/Subscribe 装配期写入（早于 goroutine 启动，时序安全，推断 B）；**若未来批发现运行期改写回调或读 Connected 的其他 goroutine，需升 P10 候选**——组 a 范围内 request/ServeHTTP 的 asm 无 +0x91 访问（grep 核对），当前不登记。
- chansend 阻塞点：outCh 无缓冲，handler 消费慢会反压读循环（协议背压面）。

## 未决项
1. ReadEvent 的行语义（一行=一个 SSE 字段行还是整事件缓冲）属 grp_c（FUNC-0xd2f5a0）报告范围；本报告只钉扎其 ([]uint8, error) 返回契约与调用点寄存器映射。
2. nil-error-on-EOF 的解释（干净结束=成功）为推断 B，需 func1（已证返回值直通 RetryNotify）+调用方批次（openai/so GetResult 如何消费 SubscribeWithContext 返回值）最终确认。
3. connectedcb/disconnectcb 在两个 GetResult 调用方中的设置位点（+0x30 处有疑似 store 但结构归属未定）属调用方批次范围。
