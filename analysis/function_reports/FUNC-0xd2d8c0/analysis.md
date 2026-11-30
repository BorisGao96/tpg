# FUNC-0xd2d8c0 — `(*Client).SubscribeWithContext.func1.2`（defer resp.Body.Close 闭包·成功路径）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func()`（无参闭包；22 指令小函数，Ghidra 伪代码无 DWARF 原型头，形态由 func1 调用点 funcval 构造终证） |
| 源位 | client.go:128（funcs_full.tsv DWARF decl_line；对应 func1 成功路径读循环前的 `defer resp.Body.Close()`） |
| 指令数 | 22（entry 0xd2d8c0，排他端 0xd2d903=末条 JMP 0xd2d901(2B) 推导，body 67B；asm 头部标签 0xd2d902 含端口径偏小 1；pclntab 槽位 96B 含对齐填充，三口径并存） |
| 入边 | 0 条 CALL_DIRECT（闭包仅经 funcval 引用：func1 @0xd2d58d `LEA RSI,[0xd2d8c0]` 装入 defer 闭包 +0 槽，出口点 CALL RAX @0xd2d86d（select 错误通道返回时）经 funcval 间接调用） |
| 出边 | CALL RCX @0xd2d8e3（间接：io.ReadCloser itab.fun[0] = Close 方法）；morestack（0xd2d8eb→0x471d40） |

## 语义（伪源码重建；asm 直接读证，E2）
```go
func() {                                   // 闭包捕获（func1 @0xd2d594-0xd2d5a4 构造）：+0x00 code、+0x08 resp.Body.tab、+0x10 resp.Body.data
    body := resp.Body                      // RCX=[RDX+0x8]=Body.tab @0xd2d8d7；RAX=[RDX+0x10]=Body.data @0xd2d8db
    body.Close()                           // RCX=[Body.tab+0x18]=itab.fun[0] @0xd2d8df → CALL RCX
}                                          // Close 返回 error 丢弃
```
- 入口守卫序列（0xd2d8ce-0xd2d901）与 func1.1（FUNC-0xd2d920）逐指令同构（仅地址差）：`R12=[g+0x20]`（g._panic）、`CMP [_panic+0],RSP+0x18` / `MOV [_panic+0],RSP`——panic.argp 栈帧重定向守卫（Ghidra 对同构序列的类型化证据见 FUNC-0xd2da80 伪代码；推断 B→中高）。
- 与 func1.1 的差异仅为：捕获的是成功路径 resp.Body 实例、登记位置在读循环建立之前（client.go:128）、唯一执行出口为 select 错误通道分支的 return @0xd2d86d。

## 协议语义（SSE 生命周期角色）
func1 成功路径的 **defer resp.Body.Close() 实现**（client.go:128）：在 NewEventStreamReader/startReadLoop/readLoop 事件循环建立后登记，当 select 收到 errorChan 错误（连接断开/读错误）退出 func1 时执行，关闭响应体=断开底层 HTTP 连接，随后 backoff 按策略重连（重连循环的收尾半环）。

## 并发面
无 goroutine/锁/channel 直接操作。Close 由 func1 所在 goroutine（RetryNotify 循环）在出口同步执行；关闭响应体会使读循环 goroutine（startReadLoop 派生）的 Read 返回错误——读循环经 errorChan 上报错误即本闭包被触发的先行事件，时序上 Close 晚于 errorChan 交付，无同一对象的并发读写窗口（所有权已移交）；与 func1.1 同理不构成静态竞争。

## 未决项
无（守卫序列 runtime 语义已由同构函数 FUNC-0xd2da80 的 Ghidra 类型化伪代码交叉为 g._panic.argp 重定向，残余不确定性为 runtime 内部细节，不影响本函数 SSE 协议语义）。
