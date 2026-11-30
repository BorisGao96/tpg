# FUNC-0xd408c0 — `(*repo).RetrieveFileContent.func1`（RetrieveFileContent 非 200 分支 defer 闭包：res.Body.Close）

## 身份
| 项 | 值 |
|---|---|
| 签名 | 无参闭包 `func()`（DWARF stacktrace：func ...RetrieveFileContent.func1()；[params_missing, closure]） |
| 源位 | repo_result.go:782（DWARF）——RetrieveFileContent 非 200 分支 defer 字面量 |
| 指令数 | 22（entry 0xd408c0，排他端 0xd40903，body 0x43=67B；symtab st_size=67 一致；pclntab 槽位 0x60=96B） |
| 入边 | DB CALL_DIRECT 入边=0；唯一引用方 RetrieveFileContent（FUNC-0xd3fd20）：LEA RSI,[0xd408c0] @0xd400f1 → funcval@RSP+0x158{code,Body.tab,Body.data}，指针存 [RSP+0x198] @0xd40118，deferBits bit0；手工调用 @0xd4025a/0xd4042e |
| 出边 | 1 条：runtime.morestack @0xd408eb；主体为接口动态分发 CALL RCX（itab.fun[0]=Close） |

## 语义（伪源码重建；E2）
```go
defer func() { res.Body.Close() }()   // 0xd408d7-0xd408e3：RCX=funcval+0x8（Body.tab）→ [itab+0x18]=fun[0]；RAX=funcval+0x10（Body.data）；CALL RCX
```
- 与同族闭包指令同构；序言含 g._panic.argp 记账（0xd408ce 块）。
- 捕获值取自 http.Response+0x40(tab)/+0x48(data)（父函数 0xd400dc-0xd40118）。

## 闭包用途
RetrieveFileContent 非 200 分支响应体释放：该分支三条返回路径（ReadAll 错误 0x2a41、非 200 fundamental 0x2a41）各调用一次。无日志、无返回值。

## 并发面
无 goroutine/channel；无竞态嫌疑。

## 未决问题
无独立未决项（同族闭包合并观察）。

## 证据分级
E2 asm/伪代码逐坐标；E3 父函数 funcval 装配/调用坐标 + DB 出边；E5 symtab st_size 一致。
