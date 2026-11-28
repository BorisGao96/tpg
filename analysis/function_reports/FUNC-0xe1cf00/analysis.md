// analysis.md — P06-B13 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe1cf00 — `chat_service.getCompletionTraceLogData.func2`（goroutine 传参 trampoline）

## 身份
| 项 | 值 |
|---|---|
| 结构 | 编译器生成 trampoline；funcval 型 **0x1003380 = `struct { F uintptr; X0 func(string); X1 string }`**（typelink 实证） |
| 源位 | service_completions.go:3621（与 func1 同行——编译器生成标记） |
| 指令数 | 25（entry 0xe1cf00，排他端 0xe1cf4c，body 76B；槽位 96B=20B 填充） |
| 调用关系 | DB 入边 0（funcval 数据引用型）；出边 CALL_INDIRECT@0xe1cf29 + morestack |

## 语义（asm 全读）
```go
// go func1(str) 的落地机制：runtime.newproc 启动的闭包体为 func2，
// func2 从 funcval 捕获中取出 func1 的 funcval 与 str，转发调用：
DX := funcval 指针                        // 闭包上下文
cap0 := [DX+0x08]                         // = func1 的 *funcval（装配于 0xe1caa1-0xe1ca32，对象 [RSP+0x710]）
fn   := [cap0+0x00]                       // func1 代码指针（[RCX]→RSI@0xe1cf1b）
str  := ([DX+0x10], [DX+0x18])            // capture1/capture2 = 串 (ptr,len)（装配@0xe1caf6-0xe1cb25，源 [RSP+0x260]/[RSP+0x620]）
CALL fn  with AX=str.ptr, BX=str.len      // → func1(string)
```

## goroutine 传参约定全链（E5，本组关键闭环证据）
1. getCompletionTraceLogData @0xe1ca05-0xe1ca32：newobject(0x1061200) 装配 func1 funcval `{fn=0xe1cf60, X0=s, X1=c.tab, X2=c.data, X3/X4/X5=三个出参指针}`（型元数据 `struct{F; X0 *chat_service.service; X1 core.Context; X2 *string; X3 *string; X4 *error}`）。
2. @0xe1cac5-0xe1cb25：newobject(0x1003380) 装配 func2 funcval `{fn=0xe1cf00, X0=func1 funcval, X1/X2=待传串}`。
3. @0xe1cb29：`CALL runtime.newproc`（AX=func2 funcval）——**newproc 实启动 func2**。
4. func2 转发 → func1 以 (AX, BX)=string 寄存器实参进入（func1 入口 0xe1cf87/0xe1cf8f 存 AX/RBX 即此串）。
5. DB references：func1 数据引用 @0xe1ca05/0xe1ca0c；func2 @0xe1cac5/0xe1cacc——两条 CALL 入边均为 0（funcval 型引用自证）。

## 未决问题
1. func1 的第二捕获槽（型中 X3 *string）与 [DX+0x28]（capture4）的对应关系见 FUNC-0xe1cf60 报告；func2 只转发一个串。
2. [RSP+0x260]/[RSP+0x620] 源串内容的上游赋值点在 getCompletionTraceLogData 主干 0xe1cb66 前区（本组骨干已定位，逐字节内容留复审）。

## 证据分级
E1 funcval 双型 typelink 实证；E2 asm 25 指令全读；E3 DB references/edges 1:1；E5 与 func1/getCompletionTraceLogData 装配区三方互证。
