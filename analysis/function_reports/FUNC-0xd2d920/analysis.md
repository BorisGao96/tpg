# FUNC-0xd2d920 — `(*Client).SubscribeWithContext.func1.1`（defer resp.Body.Close 闭包·非 200 分支）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func()`（无参闭包；Ghidra 伪代码无 DWARF 原型头——22 指令小函数，DWARF 未提供 prototype 行；形态由调用点 func1 @0xd2d3b6 的 funcval 构造与捕获布局终证） |
| 源位 | client.go:121（funcs_full.tsv DWARF decl_line；对应 func1 非 200 分支的 `defer resp.Body.Close()`） |
| 指令数 | 22（entry 0xd2d920，排他端 0xd2d963=末条 JMP 0xd2d961(2B) 推导，body 67B；asm 头部标签 0xd2d962 含端口径偏小 1；pclntab 槽位 96B 含对齐填充，三口径并存） |
| 入边 | 0 条 CALL_DIRECT（闭包仅经 funcval 引用：func1 @0xd2d3b6 `LEA RSI,[0xd2d920]` 装入 defer 闭包 +0 槽，出口点 CALL RAX @0xd2d451/0xd2d536 经 funcval 间接调用） |
| 出边 | CALL RCX @0xd2d943（间接：io.ReadCloser itab.fun[0] = Close 方法）；morestack（0xd2d94b→0x471d40） |

## 语义（伪源码重建；asm 直接读证，E2）
```go
func() {                                   // 闭包捕获（func1 @0xd2d3c5-0xd2d3cd 构造）：+0x00 code、+0x08 resp.Body.tab、+0x10 resp.Body.data
    // 入口栈检查 + runtime 栈/panic 守卫序列
    body := resp.Body                      // RCX=[RDX+0x8]=Body.tab @0xd2d937；RAX=[RDX+0x10]=Body.data @0xd2d93b
    body.Close()                           // RCX=[Body.tab+0x18]=itab.fun[0] @0xd2d93f → CALL RCX（io.ReadCloser 方法表首项=Close）
}                                          // Close 返回的 error 丢弃（defer 语义）；RET
```
- 入口守卫序列（0xd2d92e-0xd2d961）：`R12=[g+0x20]`（=g._panic，Ghidra 对同构序列的类型化证据见 FUNC-0xd2da80 伪代码 `CURRENT_G._panic`）；非空时 `CMP [_panic+0],RSP+0x18` 相等则 `[_panic+0]=RSP`——panic.argp 栈帧重定向守卫（编译器为本闭包"手动 CALL 形态执行的 defer 闭包"生成，panicking 时把 panic 记录的实参帧指针改指当前帧保持回溯一致；字段级语义经 Ghidra DWARF 类型化伪代码交叉，推断 B→中高）。
- itab.fun[0] 语义：io.ReadCloser 接口方法表按方法名序为 Close,Read，fun[0]=Close；RAX 传接收者（Body.data）。

## 协议语义（SSE 生命周期角色）
func1（连接尝试闭包）的 **defer resp.Body.Close() 实现**，专用于非 200 响应分支（client.go:121）：读 body/构造错误前登记，两个 return 点（ReadAll 出错 @0xd2d451、fmt.Errorf 出错 @0xd2d536）出口执行，保证错误路径释放响应体连接。与 func1.2（FUNC-0xd2d8c0，成功路径的 Close）逻辑逐字节同构，仅地址与捕获实例不同。

## 并发面
无 goroutine/锁/channel；Close 在 func1 所在 goroutine 出口点同步执行。若响应体是流式连接，Close 关闭底层连接会间接触发读循环 goroutine 的 Read 出错返回——该联动属 startReadLoop/readLoop 的通道错误路径，本函数不直接操作 channel，无静态竞争。

## 未决项
无（守卫序列 runtime 语义已由同构函数 FUNC-0xd2da80 的 Ghidra 类型化伪代码交叉为 g._panic.argp 重定向，残余不确定性为 runtime 内部细节，不影响本函数 SSE 协议语义）。
