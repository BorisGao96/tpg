# FUNC-0xd3e460 — `(*repo).ListFiles.func2`（ListFiles 200 分支 defer 闭包：res.Body.Close）

## 身份
| 项 | 值 |
|---|---|
| 签名 | 无参闭包 `func()`（DWARF stacktrace：func ...ListFiles.func2()；Ghidra：func(_closure *_context)，[params_missing, closure]） |
| 源位 | repo_result.go:681（DWARF）——ListFiles 200 分支的 defer 字面量 |
| 指令数 | 22（entry 0xd3e460，排他端 0xd3e4a3，body 0x43=67B；symtab st_size=67 一致；pclntab 槽位 0x60=96B 含对齐填充） |
| 入边 | DB CALL_DIRECT 入边=0；唯一引用方为父函数 ListFiles（FUNC-0xd3d960）：LEA RSI,[0xd3e460] @0xd3e090 → funcval 栈槽 RSP+0x130{code,Body.tab,Body.data}，指针存 [RSP+0x180] @0xd3e0b7，deferBits[RSP+0x47]=bit1(2) @0xd3e0bf；手工调用 @0xd3e202/0xd3e275（RDX=funcval，CALL R8/RAX） |
| 出边 | 1 条：runtime.morestack @0xd3e48b；主体调用为接口动态分发 CALL RCX |

## 语义（伪源码重建；反汇编+反编译一致，E2）
```go
defer func() {
    res.Body.Close()   // RCX=funcval+0x8（Body.tab）→ [itab+0x18]=fun[0]；RAX=funcval+0x10（Body.data）；CALL RCX   // 0xd3e477-0xd3e483
}()
```
- 与 func1（FUNC-0xd3e4c0）同构（仅地址/偏移不同）：源码在 200/非 200 两分支各写了一个相同闭包字面量，各自捕获 res.Body。
- 序言同含 open-coded defer panic 记账（g._panic.argp==RSP+0x18 → argp=RSP，0xd3e46e-0xd3e4a1）。
- 装配自 http.Response+0x40(tab)/+0x48(data)（父函数 0xd3e071-0xd3e0a7）。

## 闭包用途
ListFiles 200 分支的响应体释放：ReadAll 前装配 defer，该分支两条返回路径（ReadAll 错误 0x2a38、成功返回 body/nil/0）各调用一次。无日志、无返回值。

## 并发面
无 goroutine/channel；无竞态嫌疑。

## 未决问题
1. 同 func1：panic 下 defer 展开行为留 P10 一项验证（与 func1 合并）。

## 证据分级
E2 asm/伪代码逐坐标；E3 父函数 funcval 装配/调用坐标 + DB 出边；E5 symtab st_size 一致。
