# FUNC-0xd3fcc0 — `(*repo).DeleteFile.func1`（DeleteFile 非 200 分支 defer 闭包：res.Body.Close）

## 身份
| 项 | 值 |
|---|---|
| 签名 | 无参闭包 `func()`（DWARF stacktrace：func ...DeleteFile.func1()；[params_missing, closure]） |
| 源位 | repo_result.go:745（DWARF）——DeleteFile 非 200 分支 defer 字面量 |
| 指令数 | 22（entry 0xd3fcc0，排他端 0xd3fd03，body 0x43=67B；symtab st_size=67 一致；pclntab 槽位 0x60=96B） |
| 入边 | DB CALL_DIRECT 入边=0；唯一引用方 DeleteFile（FUNC-0xd3f120）：LEA RSI,[0xd3fcc0] @0xd3f4ed → funcval@RSP+0x158{code,Body.tab,Body.data}，指针存 [RSP+0x198] @0xd3f514，deferBits bit0；手工调用 @0xd3f658/0xd3f82e |
| 出边 | 1 条：runtime.morestack @0xd3fceb；主体为接口动态分发 CALL RCX（itab.fun[0]=Close） |

## 语义（伪源码重建；E2）
```go
defer func() { res.Body.Close() }()   // 0xd3fcd7-0xd3fce3：RCX=funcval+0x8（Body.tab）→ [itab+0x18]=fun[0]；RAX=funcval+0x10（Body.data）；CALL RCX
```
- 与 DeleteFile.func2 同构；序言含 g._panic.argp 记账（0xd3fcce 块，见 disassembly 0xd3fcce-0xd3fd01）。
- 捕获值取自 http.Response+0x40(tab)/+0x48(data)（父函数 0xd3f4d8-0xd3f514）。

## 闭包用途
DeleteFile 非 200 分支响应体释放：该分支三条返回路径（ReadAll 错误 0x2a3e、非 200 fundamental 0x2a3e）各调用一次。无日志、无返回值。

## 并发面
无 goroutine/channel；无竞态嫌疑。

## 未决问题
无独立未决项（同族闭包合并观察）。

## 证据分级
E2 asm/伪代码逐坐标；E3 父函数 funcval 装配/调用坐标 + DB 出边；E5 symtab st_size 一致。
