# FUNC-0xd2f200 — `sse.NewEventStreamReader`（SSE 事件流读取器构造）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func NewEventStreamReader(eventStream io.Reader, maxBufferSize int) *EventStreamReader`（DWARF 原型：void NewEventStreamReader(io.Reader eventStream, int maxBufferSize, EventStreamReader * ~r0)） |
| 源位 | /go/src/app/pkg/r3labs/sse/event.go:35 |
| 指令数 | 93（entry 0xd2f200，排他端 0xd2f39a，body 410B；asm 头部 body_end(excl) 标签 0xd2f399 为含端口径=排他端−1；function_master pclntab 槽位 416B=entry..next entry 含对齐填充） |
| 入边 | 1：(*Client).SubscribeWithContext.func1 @0xd2d240（DB CALL_DIRECT） |
| 出边 | 10 条全 CALL_DIRECT：runtime.newobject ×2（0xd2f22e/0xd2f320）、runtime.makeslice（0xd2f2a7）、runtime.gopanic ×2（0xd2f359/0xd2f36c）、runtime.gcWriteBarrier1 ×3 / gcWriteBarrier2 ×1（写屏障桩）、runtime.morestack_noctxt（0xd2f381） |

## 语义（伪源码重建；asm+反编译逐坐标一致，E2；panic 串与类型描述符经 ELF 直读交叉，E5）
```go
func NewEventStreamReader(eventStream io.Reader, maxBufferSize int) *EventStreamReader {
    scanner := bufio.NewScanner(eventStream)
    // 内联 NewScanner：newobject(bufio.Scanner 类型 @0x10966a0, size 128) @0xd2f22e
    // [sc+0x00/0x08]=eventStream iface @0xd2f233-0xd2f238；split=bufio.ScanLines（funcval 0x19bfcd8→0x5a9a00, symtab 5712）@0xd2f261-0xd2f268
    // maxTokenSize=0x10000 @0xd2f26c
    initBufferSize := minNonNegInt(maxBufferSize, 4096)
    // 内联 clamp @0xd2f274-0xd2f298：maxBufferSize<0→0x1000；0≤x<0x1000→x；x≥0x1000→0x1000
    buf := make([]byte, initBufferSize)                    // makeslice(uint8 elem 类型 @0xf3a800) @0xd2f2a7
    scanner.Buffer(buf, maxBufferSize)                     // 内联 bufio.(*Scanner).Buffer：
    //   scanCalled 检查 byte [sc+0x78] @0xd2f2b1，命中→gopanic("Buffer called after Scan") @0xd2f36c
    //   s.buf={array@0x38, len@0x40, cap@0x48}=buf（len=cap=initBufferSize）@0xd2f2c0-0xd2f2e1
    //   s.maxTokenSize=maxBufferSize @0xd2f2ea
    scanner.Split(sseSplitFunc)                            // 内联 bufio.(*Scanner).Split：
    //   scanCalled 检查 [sc+0x78] @0xd2f2ef，命中→gopanic("Split called after Scan") @0xd2f359
    //   s.split=funcval 0x19bfcd0（→FUNC-0xd31e80）@0xd2f30a-0xd2f311
    return &EventStreamReader{scanner: scanner}            // newobject(EventStreamReader 类型 @0xfc17a0, size 8) @0xd2f320；[ret+0]=scanner @0xd2f342
}
```

## 协议语义
- 本函数是 SSE 客户端事件流的**读取器工厂**：把任意 io.Reader（客户端侧为 HTTP 响应 body）包成按 SSE 事件边界分词的 bufio.Scanner。分词函数为本包闭包 FUNC-0xd31e80（event.go:40，static funcval 0x19bfcd0），它以"双换行序列"为事件分隔符、兼容 CRLF 与纯 LF 两种行风格（见 FUNC-0xd2f3a0）。
- 与 SSE 行协议字段（data:/id:/event:/retry:）的关系：本函数不做字段解析，只负责把字节流切成"单事件"token；字段级解析在 (*Client).processEvent（不在本组）。
- bufio 侧两处 panic 守卫（Buffer/Split called after Scan）为 Go 标准库 bufio.Scanner.Buffer/Split 被内联后的产物；字面量与 guard 字段布局经本地 go1.21.5/go1.23.2/go1.24.9 源码三方核对完全一致（scanCalled @+0x78、err @+0x60、Scanner size 128）→ stdlib 该两方法未被修改（E4）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Scanner 分配 + Reader iface 拷贝 | 0xd2f227 `LEA RAX,[0x10966a0]` → 0xd2f22e CALL newobject；0xd2f233-0xd2f238 |
| split=bufio.ScanLines（0x19bfcd8→0x5a9a00） | 0xd2f261-0xd2f268 |
| maxTokenSize=0x10000 | 0xd2f26c `MOV qword [RAX+0x18],0x10000` |
| initBufferSize 三分支 clamp | 0xd2f274-0xd2f298（<0→0x1000；<0x1000→自身；≥0x1000→0x1000） |
| scanCalled 守卫 ×2 + panic 串 | 0xd2f2b1→0xd2f35e（"Buffer…"）；0xd2f2ef→0xd2f34b（"Split…"） |
| 串对象 ELF 直读 | 0x1af1ca0="Buffer called after Scan"(24B)；0x1af1cb0="Split called after Scan"(23B)，.rodata gostring{ptr,len} |
| panic 值装箱类型 = string | 0xf3a4c0 rtype：size=16, kind=24(String)（ELF 直读） |
| s.buf 三字段写入 | [sc+0x38]/[sc+0x40]/[sc+0x48] @0xd2f2e1/0xd2f2c0/0xd2f2c4 |
| 返回对象 | 0xd2f315 `LEA RAX,[0xfc17a0]` → 0xd2f320 CALL newobject；0xd2f342 `[RAX]=scanner` |

## 并发面
无锁、无 goroutine 启动、无 channel 操作；单 goroutine 构造语义。bufio.Scanner 非 goroutine 安全，但其使用被限制在客户端 readLoop 单 goroutine（调用链 SubscribeWithContext.func1→readLoop→ReadEvent，见 FUNC-0xd2f5a0）。无 P10 候选。

## 未决项
1. `minNonNegInt(maxBufferSize, 4096)` 助手函数名系行为等价推断（B 级）：二进制内联无独立符号；三分支行为本身为直接证据（A 级）。
2. 本二进制 Buffer 先于 Split 调用（存储序实证）；r3labs 上游源码未随仓库提供，调用次序的 E4 对照仅记录存证不判差异（不影响语义）。
