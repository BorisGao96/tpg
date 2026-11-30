# FUNC-0xd1c4c0 — `log.New.WithDisableGlobalLogger.func2`（vendor logger Option 闭包：禁用全局 logger）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func WithDisableGlobalLogger.func2(opt *pkg/logger.option)`（DWARF：closure func(.context)，参数 option *opt） |
| 源位 | function_master.source_line=145（pcfile 槽位口径，批次权威对齐字段）；DWARF decl_line=146（声明行口径），两者并存——/go/src/app/vendor/v.src.corp.qihoo.net/soweb/go-lego/pkg/logger/logger.go |
| 指令数 | 2（entry 0xd1c4c0，排他端 0xd1c4c5，body 5B；function_master.function_size=32（=0x20，pclntab 槽位口径 entry..next entry，含对齐填充），两口径并存） |
| 入边 | DB 入边 0 条——经静态 funcval 0x19c0988（.rodata 直读内容=0xd1c4c0，自证）以 Option 值形式传入 NewJSONLogger（FUNC-0xd1c0c0 @0xd1c2c6，opts 第 3 元素） |
| 出边 | 0 条（无调用） |

## 语义（伪源码重建；反汇编直读，E2）
```go
// logger.go:146 附近：func WithDisableGlobalLogger() Option { return func(opt *option) { opt.disableGlobalLogger = true } }
func New_WithDisableGlobalLogger_func2(opt *option) {
    opt.disableGlobalLogger = true   // MOV byte ptr [RAX+0x31],0x1 @0xd1c4c0；RET @0xd1c4c4
}
```
- option 偏移 0x31 字节置 1——与 func3 的偏移 0x30 相邻，两布尔字段并排（0x30=DisableConsole、0x31=DisableGlobalLogger 的布局推断，字节写为直接证据）。
- 业务效果（推断级）：该模块日志不再挂接到 vendor logger 的全局 logger 单例。

## Go 专项（§4.2）
- 无捕获闭包 → 8B 静态 funcval{code} @0x19c0988；NOSPLIT 叶函数。

## 并发面
- 构造期单次执行，opt 为局部结构；无竞争，无 P10 候选。

## 未决问题
1. option+0x31 字段在 NewJSONLogger 内的下游消费点（全局 logger 旁路逻辑）归 vendor logger 批次核对。
2. function_master/DWARF 行号差异（145/146）已并存声明。

## 证据分级
E1 ELF .rodata funcval 0x19c0988→0xd1c4c0 直读自证 + DWARF 源位；E2 asm 全文 2 指令逐坐标；E3 DB 零边。
