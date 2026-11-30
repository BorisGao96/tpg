# FUNC-0xd2d980 — `(*Client).startReadLoop`（读循环 goroutine 派生器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *Client) startReadLoop(reader *EventStreamReader) (<-chan *Event, <-chan error)`（DWARF 原型：`Client * c, EventStreamReader * reader, chan *Event ~r0, chan error ~r1`） |
| 源位 | client.go:234（DWARF decl_line 234） |
| 指令数 | 53（entry 0xd2d980，排他端 0xd2da65=末条 JMP 0xd2da60(5B) 推导，body 229B；asm 头部标签 0xd2da64 含端口径偏小 1；pclntab 槽位 256B 含对齐填充，三口径并存） |
| 入边 | 1 条 CALL_DIRECT：FUNC-0xd2d240（SubscribeWithContext.func1）@0xd2d607 |
| 出边 | CALL_DIRECT：runtime.makechan ×2（0xd2d9a5/0xd2d9b8→0x40a300）、runtime.newobject（0xd2d9c9→0x412380）、runtime.gcWriteBarrier4（0xd2d9f8→0x473d00）、runtime.newproc（0xd2da30→0x448540）、morestack_noctxt（0xd2da4f）；无间接调用边（goroutine 经 newproc funcval 交接） |

## 语义（伪源码重建；asm+伪代码一致，E2/E5）
```go
func (c *Client) startReadLoop(reader *EventStreamReader) (<-chan *Event, <-chan error) {
    outCh := make(chan *Event)                       // makechan(Chan 类型@0xf3f040, buf=0) @0xd2d99c-0xd2d9a5 → [rsp+0x10]
    erChan := make(chan error)                       // makechan(Chan 类型@0xf3e140, buf=0) @0xd2d9b1-0xd2d9b8 → [rsp+0x18]
    fn := new(struct{ F uintptr; c *Client; reader *EventStreamReader; outCh chan *Event; erChan chan error })
                                                     // newobject(40B funcval 结构类型@0x104e2a0) @0xd2d9c9
    fn.F = startReadLoop.func1                       // [fn+0]=0xd2da80 @0xd2d9ce-0xd2d9d5
    fn.c, fn.reader, fn.outCh, fn.erChan = c, reader, outCh, erChan   // +8/+0x10/+0x18/+0x20 @0xd2da20-0xd2da2c（指针写入经 gcWriteBarrier4 @0xd2d9f8）
    go fn()                                          // runtime.newproc(fn) @0xd2da30 —— 新 goroutine 执行 func1
    return outCh, erChan                             // RAX=[rsp+0x10], RBX=[rsp+0x18] @0xd2da35-0xd2da3a
}
```
- funcval 闭包体 5 字段（F+4 捕获）= `go func1(c, reader, outCh, erChan)` 的 ABI 编码（Ghidra 结构名 `struct___F_uintptr__X0__sse_Client__X1__sse_EventStreamReader__X2_chan__sse_Event__X3_chan_error__` 与 DWARF 一致）。
- makechan 实参：RAX=chan 类型描述符、RBX=0（无缓冲）——两通道均为同步（unbuffered）channel。

## 协议语义（SSE 生命周期角色）
读循环派生器（生命周期第 4 步）：在 func1（连接成功后）被调用，创建事件/错误两条无缓冲通道并 `go func1` 启动读循环 goroutine（func1 → readLoop，FUNC-0xd2da80/0xd2dae0），把两条通道返回给 func1 供 select 消费。它是"连接尝试"与"流读取"两条并发生命线的分叉点；断线后 func1 返回错误，上层 backoff 重连时再次进入本函数创建全新通道与 goroutine（旧 goroutine 随 resp.Body.Close 触发的 Read 错误自行退出）。

## 并发面
- **goroutine 派生点**：runtime.newproc（0xd2da30）——本包唯一的 goroutine 启动 API 调用（组 a 范围内唯一；server 侧待组 b 确认）。
- 新 goroutine 与调用方仅经 outCh/erChan 通信（无共享可变捕获：闭包捕获 c/reader/两 chan；c 为共享指针，读循环内对 c 的访问见 readLoop/processEvent 报告）。
- 两通道 unbuffered：发送/接收同步会合，事件交付与错误上报天然背压。

## 未决项
无。
