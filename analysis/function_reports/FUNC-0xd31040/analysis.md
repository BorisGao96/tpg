# FUNC-0xd31040 — `sse.(*Server).TryPublish`（非阻塞广播）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (s *Server) TryPublish(id string, event *Event) bool`（DWARF：(s, string id, Event * event, bool ~r0)；RTTI：func (*Server) TryPublish(string, *sse.Event) bool） |
| 源位 | server.go:131（DWARF） |
| 指令数 | 46（entry 0xd31040，排他端 0xd310ea=末条 0xd310e5 JMP rel32 +5B，body 170B；pclntab 槽位 192B） |
| 入边 | 冻结 DB 入边=0（无直接调用方；indirect_call_inventory 无间接入边——业务路径未见调用，标 B） |
| 出边 | 直呼 4 目标：sse.(*Server).getStream@0xd31100（0xd31060）、sse.(*Server).process@0xd31280（0xd31080）、runtime.selectnbsend@0x40bb20（0xd31094）、runtime.morestack_noctxt.abi0@0x471de0（0xd310cc）；无间接出边 |

## 语义（伪源码重建；asm+Ghidra 伪代码+ELF 符号一致，E5）
```go
func (s *Server) TryPublish(id string, event *Event) bool {   // server.go:131
    stream := s.getStream(id)                                  // 0xd31060
    if stream == nil { return false }                          // TEST/JZ @0xd31065-0xd31068；false @0xd310b0
    ev := s.process(event)                                     // 0xd31080（同 Publish：EncodeBase64 时就地编码）
    if runtime.selectnbsend(stream.event, &ev) {               // RAX=[str+0x10] @0xd3106a/0xd3108a；RBX=&ev @0xd3108f；CALL 0x40bb20
        return true                                            // AL!=0 → 0xd3109d MOV EAX,1
    }
    return false                                               // 通道满（或 quit 已关）→ 0xd310a8 XOR EAX,EAX
}
```
- selectnbsend 等价于 `select { case stream.event <- ev: return true; default: return false }` 的编译器特化（go1.21 runtime.selectnbsend@0x40bb20，符号表直证）。

## 协议语义
非阻塞广播变体：流不存在或事件通道已满时立即 false，不阻塞不排队。与 Publish（阻塞双 select）互补；本业务（chat_service）当前只接 Publish，TryPublish 为库 API 保留。

## 并发面
- 无阻塞点：selectnbsend 单次尝试；投递失败零副作用。
- process 就地变异 *Event 的竞争面与 Publish 相同（P10 候选，见 FUNC-0xd30ee0 未决项 2）。

## 未决项
无
