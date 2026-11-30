# FUNC-0xd3fc60 — `(*repo).DeleteFile.func2`（DeleteFile 200 分支 defer 闭包：res.Body.Close）

## 身份
| 项 | 值 |
|---|---|
| 签名 | 无参闭包 `func()`（DWARF stacktrace：func ...DeleteFile.func2()；[params_missing, closure]） |
| 源位 | repo_result.go:754（DWARF）——DeleteFile 200 分支 defer 字面量 |
| 指令数 | 22（entry 0xd3fc60，排他端 0xd3fca3，body 0x43=67B；symtab st_size=67 一致；pclntab 槽位 0x60=96B） |
| 入边 | DB CALL_DIRECT 入边=0；唯一引用方 DeleteFile（FUNC-0xd3f120）：LEA RSI,[0xd3fc60] @0xd3f890 → funcval@RSP+0x148{code,Body.tab,Body.data}，指针存 [RSP+0x190] @0xd3f8b7，deferBits bit1；手工调用 @0xd3f9fa/0xd3fa6d |
| 出边 | 1 条：runtime.morestack @0xd3fc8b；主体为接口动态分发 CALL RCX（itab.fun[0]=Close） |

## 语义（伪源码重建；E2）
```go
defer func() { res.Body.Close() }()   // 0xd3fc90-0xd3fcea：RCX=funcval+0x8（Body.tab）→ [itab+0x18]；RAX=funcval+0x10（Body.data）；CALL RCX
```
- 指令序列与 ListFiles.func1/func2 同构（仅地址/偏移不同）；序言含 g._panic.argp 记账（0xd3fcce-0xd3fcfd）。
- 装配自 http.Response+0x40/+0x48（父函数 0xd3f840-0xd3f8b7 块）。

## 闭包用途
DeleteFile 200 分支响应体释放：该分支两条返回路径（ReadAll 错误 0x2a3e、成功返回）各调用一次。无日志、无返回值。

## 并发面
无 goroutine/channel；无竞态嫌疑。

## 未决问题
无（与同族闭包合并观察：panic 下 defer 展开行为留 P10）。

## 证据分级
E2 asm/伪代码逐坐标；E3 父函数 funcval 装配/调用坐标 + DB 出边；E5 symtab st_size 一致。
