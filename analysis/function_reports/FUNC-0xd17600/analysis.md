# FUNC-0xd17600 — `app/internal/web/code.init`（包 init 桩）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func init()`（DWARF 原型：void app/internal/web/code.init(void)；Golang info @0x21c3470 "Flags: []"） |
| 源位 | /go/src/app/internal/web/code/code.go:508（DWARF；与包级复合字面量同源位） |
| 指令数 | 9（entry 0xd17600，排他端 0xd17618，body 24B=0x18；asm 头部标签 body_end(excl)=0xd17617 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=32（=0x20，pclntab 槽位口径 entry..next entry 0xd17620，含对齐填充 8B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条。推断（置信 B）：init 函数由 runtime 初始化链经 inittask 数据结构间接调度（runtime.doInit 读 inittask 列表），不经普通 CALL，故 CALL 图无边。此为 Go 运行时标准机制的推断，非本仓库动态验证 |
| 出边 | 直呼 2 条：code.map.init.0（0xd17620 @0xd1760a）/ runtime.morestack_noctxt.abi0（0x471de0 @0xd17611）；间接 0 条 |

## 语义（伪源码重建；反汇编+反编译一致，E2）
```go
// code.go:508 —— 编译器生成的包 init 包装
func init() {                 // 0xd17600 栈检查；0xd17606 PUSH RBP
    map.init.0()              // 0xd1760a CALL 0xd17620（本包唯一 map 初始化器）
}
```
- 典型 Go 包 init 桩：除 morestack 序与尾调用外无其他逻辑（9 条指令逐条核对）。包内声明的 `var codeText = map[int]string{...}`（304 项复合字面量）被编译器拆出为 `code.map.init.0`（FUNC-0xd17620），init 仅转调。
- code.init 无独立语义；实质初始化内容见 FUNC-0xd17620 分析。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 栈检查+morestack | 0xd17600-0xd17604；0xd17611-0xd17616 |
| 唯一实质调用 | 0xd1760a `CALL 0x00d17620`（rel32 直呼 map.init.0） |

## 并发面（Go 专项）
- 无并发面：init 由 runtime 在单 goroutine 初始化序列中调用；无 goroutine/channel/defer/panic。

## 未决问题
1. 无实质未决（桩函数）。codeText 的消费方分布见 FUNC-0xd17620 报告。

## 证据分级
E1 DWARF/符号；E2 asm/伪代码逐坐标（9 条指令全覆盖）；E3 DB 调用边（入 0 出 2）。
