# FUNC-0xd3e4c0 — `(*repo).ListFiles.func1`（ListFiles 非 200 分支 defer 闭包：res.Body.Close）

## 身份
| 项 | 值 |
|---|---|
| 签名 | 无参闭包 `func()`（DWARF stacktrace：func ...ListFiles.func1()；Ghidra：func(_closure *_context)，签名标注 [params_missing, closure]） |
| 源位 | repo_result.go:672（DWARF）——ListFiles 非 200 分支的 defer 字面量 |
| 指令数 | 22（entry 0xd3e4c0，排他端 0xd3e503，body 0x43=67B；symtab st_size=67 与排他端一致；pclntab 槽位 0x60=96B 含对齐填充） |
| 入边 | DB CALL_DIRECT 入边=0；唯一引用方为父函数 ListFiles（FUNC-0xd3d960）：代码地址作为 funcval 立即数装配（LEA RSI,[0xd3e4c0] @0xd3dcf0 → funcval 栈槽 RSP+0x148，指针存 [RSP+0x188] @0xd3dd17），经 open-coded defer 手工调用（RDX=funcval，CALL R8 @0xd3de65/0xd3e039） |
| 出边 | 1 条：runtime.morestack @0xd3e4eb（栈增长循环回 jmp 0xd3e4c0）；主体调用为接口动态分发 CALL RCX |

## 语义（伪源码重建；反汇编+反编译一致，E2；调用约定 E3）
```go
defer func() {
    res.Body.Close()   // RCX=funcval+0x8（捕获的 res.Body.tab，itab）；RAX=funcval+0x10（res.Body.data）；
                       // RCX=[itab+0x18]=fun[0]；CALL RCX（接收者 RAX=data）   // 0xd3e4d7-0xd3e4e3
}()
```
- 捕获布局：funcval{code=0xd3e4c0 @+0x0, Body.tab @+0x8, Body.data @+0x10}（父函数装配坐标 0xd3dcf0-0xd3dd07：[RSP+0x148]=code、[RSP+0x150]=RDX=Body.tab、[RSP+0x158]=RCX=Body.data，取自 http.Response+0x40/0x48）。
- io.ReadCloser 接口方法按字母序 fun[0]=Close、fun[1]=Read；此处调 fun[0]=Close（itab+0x18）。
- 序言含编译器生成的 open-coded defer panic 记账：`R12=g._panic（[R14+0x20]）；若非 nil 且 _panic.argp==RSP+0x18 则改写 argp=RSP`（0xd3e4ce-0xd3e501；Ghidra 伪代码明确字段名 argp）。
- 与 ListFiles.func2（FUNC-0xd3e460）指令序列同构（仅地址/跳转偏移不同），因源码在两个分支各写了一个相同闭包字面量。

## 闭包用途
ListFiles 非 200 分支的响应体释放：在 io.ReadAll 前装配 defer，该分支三条返回路径（ReadAll 错误 0x2a38、非 200 fundamental 错误 0x2a38）与成功读完后（非该分支）各调用一次，防止连接泄漏。无日志、无 panic/recover、无返回值。

## 并发面
无 goroutine/channel；Close 为 net/http body 内部实现，函数本身无并发结构、无竞态嫌疑。

## 未决问题
1. 若 io.ReadAll 提前 panic（如内存耗尽），open-coded defer 由 runtime 展开（panic.argp 记账路径），行为依赖 runtime 版本语义，建议 P10 隔离验证一项"响应体关闭在 panic 下是否执行"。

## 证据分级
E2 asm/伪代码逐坐标；E3 父函数 funcval 装配/调用坐标 + DB 出边（morestack）；E5 symtab st_size 与排他端交叉一致。
