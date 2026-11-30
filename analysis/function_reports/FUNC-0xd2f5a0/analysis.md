# FUNC-0xd2f5a0 — `sse.(*EventStreamReader).ReadEvent`（单事件读取 + 错误归一化）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (e *EventStreamReader) ReadEvent() ([]byte, error)`（DWARF 原型：void ReadEvent(EventStreamReader * e, []uint8 ~r0, error ~r1)；RTTI 方法表 @*sse.EventStreamReader） |
| 源位 | /go/src/app/pkg/r3labs/sse/event.go:102 |
| 指令数 | 85（entry 0xd2f5a0，排他端 0xd2f6cf，body 303B；asm 头部 body_end(excl) 0xd2f6ce=含端口径；pclntab 槽位 320B 含填充） |
| 入边 | 1：(*Client).readLoop @0xd2dae0（DB CALL_DIRECT） |
| 出边 | 4 条全 CALL_DIRECT：bufio.(*Scanner).Scan @0xd2f5c0、runtime.ifaceeq ×2（0xd2f5f9/0xd2f640）、runtime.morestack_noctxt @0xd2f6c0 |

## 语义（伪源码重建；asm+反编译一致，全局符号经 symtab 直读，E5）
```go
func (e *EventStreamReader) ReadEvent() ([]byte, error) {
    if e.scanner.Scan() {                                   // 0xd2f5b7 解引用 scanner；0xd2f5c0 CALL Scan；TEST AL
        return e.scanner.token, nil                         // 0xd2f69c-0xd2f6b9：token={ptr@[sc+0x20], len@[sc+0x28], cap@[sc+0x30]}，err=nil（RDI/RSI 置零）
    }
    if e.scanner.err == io.EOF || e.scanner.err == context.Canceled {
        // io.EOF 全局 @0x2242e10（itab 快路径 CMP @0xd2f5e0，慢路径 ifaceeq @0xd2f5f9）
        // context.Canceled 全局 @0x2242350（itab 快路径 CMP @0xd2f620，慢路径 ifaceeq @0xd2f640）
        return nil, io.EOF                                  // 0xd2f681-0xd2f69b / 0xd2f666-0xd2f680：RDI=[0x2242e10], RSI=[0x2242e18]
    }
    return nil, e.scanner.err                               // 0xd2f653-0xd2f665：err.tab=[sc+0x60]→RDI, err.data=[sc+0x68]→RSI
}
```

## 协议语义
- 客户端 readLoop（FUNC-0xd2dae0）逐事件循环即以本函数为源：成功路径返回一个完整 SSE 事件 token（由 FUNC-0xd31e80 分词，含事件头字段 data:/id:/event:/retry: 原始字节），错误路径以 `io.EOF` 终止读取循环。
- **错误归一化**是本函数的语义要点：`context.Canceled`（readLoop 侧取消订阅/关闭连接的常规信号）被吞掉改写为 `io.EOF`，与自然流结束不可区分；其余错误（网络错误、bufio token 超长 ErrTooLong 等）原样透传。ifaceeq 的 itab 指针快路径（先比较全局接口的 tab 字）是 Go 编译器对 `err == io.EOF` 接口相等比较的标准形态。
- bufio.Scanner 字段偏移实证：err @+0x60/+0x68、token @+0x20/0x28/0x30、scanCalled @+0x78，与 Go ≥1.21 stdlib Scanner 布局（r@0/split@0x10/maxTokenSize@0x18/token@0x20/buf@0x38/start@0x50/end@0x58/err@0x60/empties@0x70/scanCalled@0x78/done@0x79，size 128）一致（E4：本地 go1.21.5/1.23.2/1.24.9 源码核对）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Scan 调用与真假分支 | 0xd2f5c0 CALL；0xd2f5c5 TEST AL；0xd2f5c7 JNZ 0xd2f69c（成功） |
| token 三字组返回 + nil err | 0xd2f6a4-0xd2f6ac `[sc+0x20/0x28/0x30]`；0xd2f6b0/0xd2f6b2 XOR EDI/ESI |
| io.EOF 全局（symtab 29155, 16B .data） | itab 快路径 0xd2f5e0 `CMP [0x2242e10],RAX`；数据字 0xd2f5f2 `MOV RCX,[0x2242e18]` |
| context.Canceled 全局（symtab 28769） | 快路径 0xd2f620 `CMP [0x2242350],R8`；数据字 0xd2f633 `MOV RCX,[0x2242358]` |
| 归一化返回 (nil, io.EOF) | 0xd2f666-0xd2f66d / 0xd2f681-0xd2f688 |
| 原样透传 | 0xd2f653-0xd2f657（nil slice）+ 0xd2f65a/0xd2f65d（err iface） |

注：二进制同时存在 golang.org/x/net/context.Canceled @0x2263c90，但本函数比较的是标准库 context.Canceled @0x2242350（坐标直证）。

## 并发面
本方法自身无锁无 channel；约束是 EventStreamReader 不得跨 goroutine 并发使用（bufio.Scanner 同样不安全）。实测调用方唯一（readLoop 单 goroutine），约束成立。无 P10 候选。

## 未决项
无。
