# FUNC-0xd44240 — `robot_repo.(*repo).SendMessage.func1`（deferred resp.Body.Close 闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func1(.context)`（闭包；Golang signature [params_missing, return_info_missing, closure]；capture 表 = {itab, data}） |
| 源位 | /go/src/app/internal/web/repository/api_repo/robot_repo/repo_result.go:89（DWARF decl） |
| 类别 | PROJECT_BUSINESS（手写 defer 语句的编译器闭包体） |
| 指令数 | 22（entry 0xd44240，排他端 0xd44283，body 67B；asm 头部标签 body_end(excl)=0xd44282 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1；pclntab 槽位 96B（function_master.function_size 口径），含对齐填充 29B） |
| 入边 | DB CALL_DIRECT 入边=0；唯一引用 = FUNC-0xd438a0 @0xd43e44 `LEA R8,[0xd44240]`（defer 闭包 fn 字段装配） |
| 出边 | 1 条 DETERMINED：runtime.morestack @0xd4426b；间接 1 条：`CALL RCX`（itab.fun[0]）@0xd44263 |

## 语义（伪源码重建；反汇编+反编译一致，E5）
```go
// repo_result.go:89（defer resp.Body.Close() 的闭包体；闭包布局 {fn@0, Body.itab@8, Body.data@0x10}）
func1(closure RDX) {
    // 开放编码 defer 的 panic argp 重校准：R12 = g._panic（[R14+0x20]）
    if g._panic != nil && g._panic.argp == &frame { g._panic.argp = &frame-8 }   // 0xd4424e/0xd44252/0xd44255/0xd44272-0xd4427d
    itab := closure[+0x8]     // 0xd44257 MOV RCX,[RDX+8]
    data := closure[+0x10]    // 0xd4425b MOV RAX,[RDX+0x10]
    fn := itab[+0x18]         // 0xd4425f MOV RCX,[RCX+0x18]（itab.fun[] 基址 0x18 → fun[0] = 接口按字母序首方法）
    CALL fn(data)             // 0xd44263 CALL RCX（io.ReadCloser.fun[0]=Close，方法表字母序 Close<Read；B15 先例 fun[0] 槽位语义）
}
```
- 语义：SendMessage 的 `defer resp.Body.Close()`——经接口表间接调 Close（fun[0]），接收字 data 由闭包捕获；panic argp 调整为开放编码 defer 的标准前导。
- 与 FUNC-0xea5420（B14 NewHTTPServer.func1.1）同一 defer 闭包形态（argp 重校准 + 间接 CALL），逐指令独立核对。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 闭包装载 | 0xd44257 `MOV RCX,[RDX+8]`；0xd4425b `MOV RAX,[RDX+0x10]` |
| fun[0] 槽 | 0xd4425f `MOV RCX,[RCX+0x18]`；0xd44263 `CALL RCX` |
| argp 重校准 | 0xd4424e `MOV R12,[R14+0x20]`；0xd44255 `JNZ 0xd44272`；0xd44272-0xd4427d |
| 栈扩容 | 0xd44244 JBE；0xd4426b CALL morestack + 0xd44270 JMP 回入口 |

## 并发面（Go 专项）
- defer 单次执行、无共享写；Close 语义属 *http.Body 标准库（幂等）。

## 未决问题
1. 无（捕获接口的 itab 由运行时 resp.Body 赋值决定，静态不解析——fun[0]=Close 由 io.ReadCloser 方法序保证）。

## 证据分级
E1 DWARF（repo_result.go:89、closure 形体）；E2 asm/伪代码逐坐标；E3 DB 出边 + FUNC-0xd438a0@0xd43e44 引用边；E5 itab 槽位语义（B15 0x18=fun[0] 先例 + 方法字母序）。
