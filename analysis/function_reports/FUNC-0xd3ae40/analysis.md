# FUNC-0xd3ae40 — `openai_model_repo.(*repo).GetResultNotStream.func1`（defer#2 闭包：resp.Body.Close）

> P06-B17 组 b（人工分析，非工具输出）。主函数 FUNC-0xd376c0 的第二个 defer（S8 段装配）。

## 身份

| 项 | 值 |
|---|---|
| 签名(Golang stacktrace) | `func (*repo) GetResultNotStream.func1()`（无参闭包；DWARF prototype "params_missing, closure"，实际经 context 寄存器取闭包上下文） |
| 源位 | /go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:428（DWARF） |
| 边界（asm 末条指令排他端口径） | entry 0xd3ae40，end_va_exclusive 0xd3ae83（末条 0xd3ae81 `JMP` 2B 之尾），body 67B，22 指令 |
| 口径差异声明 | funcs_full.tsv/function_master end 列 0xd3aea0、size 列 96B=0x60 为 pclntab 槽位口径（entry..next entry 0xd3aea0=GetEmbeddingResult，含 0x1d 对齐填充），两口径并存已声明；asm 头部 `body_end(excl): 0xd3ae82` 标签为含端 getMaxAddress（恒小 1，P06-CAL 定性），禁用未采用 |
| 调用方（DB） | **0 条 CALL 确定入边**（call_graph_determined 无 to=0xd3ae40；business_call_graph 无本函数节点）。唯一引用：主函数 FUNC-0xd376c0 @0xd38c19 `LEA RBX,[0xd3ae40]` 装配 funcval（数据引用非 CALL 边），经 defer#2 于主函数各出口 deferreturn 时调用 |
| 出边 | 1 条：runtime.morestack 0x471d40 @0xd3ae6b |

## 语义（伪源码重建；asm+伪代码两方一致，E2）

```go
// 主函数内装配（FUNC-0xd376c0 @0xd38c04-0xd38c50）：
//   funcval{fn=0xd3ae40, Body.tab, Body.data} 存 [RSP+0x6a0]   // Body 取自 http.Response +0x40/+0x48
//   deferprocStack @0xd38c50（defer 记录 @RSP+0x388）           // 即 defer resp.Body.Close()

func GetResultNotStream.func1(ctx *closure) {
    if RSP <= g.stackguard0 { runtime.morestack(); retry }        // 0xd3ae40-0xd3ae44；0xd3ae6b(0x471d40)+回跳 0xd3ae70
    if g._panic != nil && g._panic.argp == &ctx+0x8 {             // 0xd3ae72-0xd3ae81：deferred-func 标准样板
        g._panic.argp = 帧基址                                     // panic 跨 defer 时修正 argp
    }
    bodyIface := ctx{[+0x8]=Body.tab, [+0x10]=Body.data}          // 0xd3ae57/0xd3ae5b（闭包捕获双字）
    bodyIface.itab.fun[0](+0x18)()                                // 0xd3ae5f/0xd3ae63 CALL RCX = resp.Body.Close()
}
```

- `fun[0]=Close` 判定：itab.fun 数组按方法名字母序排列，io.ReadCloser 方法集 {Close, Read}，故 itab+0x18（fun[0]）为 Close（E2 偏移实证 + 方法序推断，置信 A）。
- panic-argp 调整为 runtime 为含 defer 的闭包生成的标准样板（Ghidra 伪代码直证 `_panic.argp` 比对/改写，E2）。

## 并发面（Go 专项）

无 goroutine/channel；本闭包与 io.ReadAll 同 goroutine 串行（defer 于函数出口执行，Body 读写后关闭，无竞态）；defer#2 采用 funcval+deferprocStack（非 open-coded，因捕获变量）；无共享可变状态，无 P10 竞争候选。

## 未决问题

无。fun[0]=Close 的方法序推定若需 A 级闭环，可读该 io.ReadCloser itab 的 fun[0] 目标符号名（归 Go stdlib 接口批次，不阻塞本结论）。

## 证据分级

E2 asm 22 指令+伪代码（decompile=OK，Ghidra 12.2）逐坐标；E3 主函数 funcval 装配点交叉（0xd38c04-0xd38c50）；E5 nm 符号+DWARF 源位自证。
