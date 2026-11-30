# FUNC-0xd2da80 — `(*Client).startReadLoop.func1`（读循环 goroutine 入口）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c *Client, reader *EventStreamReader, outCh chan *Event, erChan chan error)`（闭包；DWARF 原型 `func1(void)`+closure 标记；形态由 startReadLoop funcval 构造（40B 结构 F+4 捕获）与 Ghidra 类型化伪代码终证） |
| 源位 | client.go:237（DWARF decl_line 237） |
| 指令数 | 24（entry 0xd2da80，排他端 0xd2dacc=末条 JMP 0xd2dac7(5B) 推导，body 76B；asm 头部标签 0xd2dacb 含端口径偏小 1；pclntab 槽位 96B 含对齐填充，三口径并存） |
| 入边 | 0 条 CALL_DIRECT（经 runtime.newproc funcval 启动：startReadLoop @0xd2d9ce `LEA RCX,[0xd2da80]` 装入 funcval +0 槽） |
| 出边 | CALL_DIRECT：readLoop @0xd2daa7→0xd2dae0（4 参全寄存器直传）；morestack（0xd2dab2→0x471d40）；无间接调用 |

## 语义（伪源码重建；asm+伪代码一致，E2）
```go
func1 := func() {                        // funcval：+0 code、+8 c、+0x10 reader、+0x18 outCh、+0x20 erChan
    // 入口栈检查 + panic.argp 守卫（R12=[g+0x20]=g._panic；非空且 argp==帧址则改指当前帧——0xd2dab9-0xd2dac6，Ghidra 类型化伪代码直证）
    c, reader, outCh, erChan := ctx[+8], ctx[+0x10], ctx[+0x18], ctx[+0x20]   // @0xd2da97-0xd2daa3
    c.readLoop(reader, outCh, erChan)    // CALL 0xd2dae0 @0xd2daa7（RAX..RDI 四参直传，结果丢弃）
}
```
- 这是 `go func1` 的目标体：新 goroutine 从这里进入 readLoop 直到连接断开退出；返回值（error）被丢弃——readLoop 的错误只经 erChan 通知（goroutine 根函数返回即 goroutine 终止）。

## 协议语义（SSE 生命周期角色）
读循环 goroutine 的真实入口（生命周期第 4.5 步）：纯 trampoline（解包 funcval 四捕获→调 readLoop），自身不含协议逻辑。goroutine 生命期=readLoop 生命期：resp.Body.Close（func1.2 defer）触发 Read 错误 → readLoop 经 erChan 上报后返回 → 本函数 RET → goroutine 结束。

## 并发面
- 本函数体即 goroutine 起点（newproc 目标）； panic.argp 守卫为编译器对"作为 goroutine 体/defer 目标的直接 CALL 闭包"的运行期守卫（Ghidra `CURRENT_G._panic` 类型化直证，推断中高）。
- 捕获的 c 为与订阅方共享的指针；outCh/erChan 为 channel 通信边界；本函数帧上无其他共享可变状态，无静态竞争。

## 未决项
无。
