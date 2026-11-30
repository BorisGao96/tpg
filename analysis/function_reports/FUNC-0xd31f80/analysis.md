# FUNC-0xd31f80 — `(*Client).processEvent.func1`（FieldsFunc 拆分谓词）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(r rune) bool`（FieldsFunc 谓词；无 DWARF 原型头——8 指令小函数，形态由 processEvent @0xd2e60e 静态 funcval 0x19bfcc0 引用终证） |
| 源位 | client.go:360（funcs_full.tsv DWARF decl_line；processEvent 内 FieldsFunc 实参闭包） |
| 指令数 | 8（entry 0xd31f80，排他端 0xd31f95=末条 RET 0xd31f94(1B) 推导，body 21B；asm 头部标签 0xd31f94 含端口径偏小 1；pclntab 槽位 32B 含对齐填充，三口径并存） |
| 入边 | 0 条 CALL_DIRECT（静态 funcval @0x19bfcc0 内容=0xd31f80；仅被 bytes.FieldsFunc 经函数值间接调用，processEvent 装载 @0xd2e60e-0xd2e615） |
| 出边 | 0 条（纯算术，DB 无出边） |

## 语义（伪源码重建；asm 直接读证，E2）
```go
func(r rune) bool {                       // 入参：EAX=rune
    return r == 0x0a || r == 0x0d         // CMP EAX,0xa @0xd31f80；CMP EAX,0xd + SETZ @0xd31f8c-0xd31f8f；结果 CL→EAX @0xd31f92
}
```
即**按 LF/CR 切分**事件块为行。无栈检查（叶函数）、无捕获（静态 funcval，0 捕获——0x19bfcc0 仅 8B 代码指针）。

## 协议语义（SSE 生命周期角色）
processEvent 的行切分器：决定事件块→行的边界（LF 或 CR 均可作为分隔，兼容 \r\n）。上游 r3labs/sse v2 同位置谓词为 `c == '\u0000'`（按 NUL 切，E4 推断 B：上游依赖 ReadEvent 内部按 NUL 预切；本 fork 改为按真实换行切，配合 ReadEvent 返回整块的形态）。

## 并发面
无状态纯函数，无并发面。

## 未决项
无。
