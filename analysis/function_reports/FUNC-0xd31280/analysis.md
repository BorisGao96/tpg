# FUNC-0xd31280 — `sse.(*Server).process`（事件预处理：可选 base64 编码）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (s *Server) process(event *Event) *Event`（DWARF：(s, Event * event, Event * ~r0)，返回 *Event；RTTI 参数缺失/返回缺失——以 DWARF ~r0 与机器码为准：返回同一 *Event 指针） |
| 源位 | server.go:151（DWARF） |
| 指令数 | 78（entry 0xd31280，排他端 0xd313c5=末条 0xd313c0 JMP rel32 +5B，body 325B；pclntab 槽位 352B） |
| 入边 | 冻结 DB 入边=2：Publish@0xd30ee0（0xd30f3a）、TryPublish@0xd31040（0xd31080）——仅广播路径使用 |
| 出边 | 直呼 4 目标：runtime.makeslice@0x455600（0xd31320）、encoding/base64.(*Encoding).Encode@0x4bb7e0（0xd31356）、runtime.gcWriteBarrier2@0x473cc0（0xd31380）、runtime.morestack_noctxt.abi0@0x471de0（0xd313ae）；无间接出边。另读全局 encoding/base64.StdEncoding@0x2261cc8（符号表直证） |

## 语义（伪源码重建；asm+Ghidra 伪代码+DWARF 字段+ELF 符号/全局四方一致，E5）
```go
func (s *Server) process(event *Event) *Event {   // server.go:151
    if s.EncodeBase64 {                            // [s+0x18] @0xd31292；关闭则直通 @0xd3139b（MOV RAX,RBX 返回原指针）
        n := len(event.Data)                       // [event+0x38] @0xd312a8（Event.Data []byte @+0x30..0x48）
        m := base64.StdEncoding.EncodedLen(n)      // padChar@[StdEncoding+0x140] 判 -1 分支 @0xd312ac（StdEncoding 带 '=' 填充 → 取 (n+2)/3*4 分支 0xd312e5-0xd31308；
                                                   //   无填充分支 0xd312b5-0xd312e0 为同一表达式的 NoPadding 形式——编译器双路径展开）
        output := make([]byte, m)                  // makeslice(uint8 类型 0xf3a800) @0xd31320
        base64.StdEncoding.Encode(output, event.Data)  // @0xd31356（RAX=enc, dst{ptr,len,cap}, src=event.Data 三字寄存器传参逐项对位）
        event.Data = output                        // 就地回写：+0x30=ptr（写屏障 0xd3136d-0xd31395）、+0x38=len、+0x40=cap @0xd3135b-0xd31369
    }
    return event                                   // 0xd3139b 返回同一 *Event
}
```
- EncodedLen 乘 magic 0xAAAAAAAAAAAAAAAA（-0x5555555555555555=除 3 魔数）@0xd312c0/0xd312e9——有填充分支 SHL RDX,0x2（×4）、无填充分支 SAR 移位链，两分支均直接来自 base64.EncodedLen 的分支常量传播。

## 协议语义
广播前的事件规范化：EncodeBase64（服务器级开关）开启时把事件负载转为 base64 文本（SSE data 行二进制安全的本地化派生特征）。**就地变异**传入 Event 并返回同一指针——Publish/TryPublish 发送的是该指针（chan *Event），订阅者收到的是同一对象。

## 并发面
- **就地变异无锁**：event.Data 三字段回写发生在任何流锁之外（getStream 读锁已在 Publish 查表后释放）。
- P10 候选（静态嫌疑，登记 ISSUE 候选）：同一 *Event 若被并发 Publish（跨流或同流）或调用方在发送后继续读 event.Data，将与本函数的写构成数据竞争。本组两处调用（Publish/TryPublish）传入的 event 来自 chat_service 调用方构造——是否复用需 chat_service 侧核对（processMain 0xe07e87 站点等）。
- 单流内事件依次经缓冲通道串行化，同 goroutine 顺序调用时无竞争。

## 未决项
1. 上游 r3labs/sse 是否同构存在 Server.process+EncodeBase64 链路（E4 核对，标 B）。
2. 调用方事件对象复用情况待 chat_service（MOD-033，已 COMPLETED）报告交叉核对。
