# FUNC-0xd31520 — `sse.(*Stream).close.func1`（Once 回调：close(quit)）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func1(void)`（DWARF 原型：void close.func1(void)；闭包，捕获 str） |
| 源位 | /go/src/app/pkg/r3labs/sse/stream.go:92 |
| 指令数 | 13（entry 0xd31520，排他端 0xd31548，body 40B；asm 头部 body_end(excl) 0xd31547=含端口径；pclntab 槽位 64B 含填充） |
| 入边 | 0 条 CALL_DIRECT——经 sync.(*Once).doSlow 的函数指针调用（funcval 在 FUNC-0xd314c0 @0xd314f2 栈上构造：{F=0xd31520, 捕获 str}） |
| 出边 | 2 条全 CALL_DIRECT：runtime.closechan @0xd31536、runtime.morestack @0xd31541 |

## 语义（伪源码重建；E2）
```go
func() {
    close(str.quit)   // RCX=context+0x8（捕获的 *Stream）@0xd3152e
                      // RAX=[str+0x18]（Stream.quit，chan struct{}，DWARF 证实）@0xd31532
                      // 0xd31536 CALL runtime.closechan
}
```
单语句回调：唯一动作是 close 掉 Stream 的 quit channel（DWARF：quit @24，chan struct{}）。close 语义使泵 goroutine select 的 `<-str.quit` case 就绪，触发全订阅者清理与泵退出。funcval 为栈上对象（close 栈帧内），经 doSlow 指针调用，生命周期由 Once.done 兜底（二次 close 不再进入）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 捕获解引用 | 0xd3152e `MOV RCX,[RDX+0x8]` |
| quit channel 加载 | 0xd31532 `MOV RAX,[RCX+0x18]` |
| closechan | 0xd31536 `CALL 0x40ada0`（DB：runtime.closechan） |

## 并发面
回调在 doSlow 持 Once 锁期间执行；close(quit) 与泵 goroutine 的 select 接收之间为标准 channel close 发布（closechan 内含锁与调度）。无 P10 候选。

## 未决项
无。
