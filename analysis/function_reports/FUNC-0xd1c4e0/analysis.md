# FUNC-0xd1c4e0 — `log.New.WithDisableConsole.func3`（vendor logger Option 闭包：禁用控制台输出）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func WithDisableConsole.func3(opt *pkg/logger.option)`（DWARF：closure func(.context)，参数 option *opt） |
| 源位 | function_master.source_line=139（pcfile 槽位口径，批次权威对齐字段）；DWARF decl_line=140（声明行口径），两者并存——/go/src/app/vendor/v.src.corp.qihoo.net/soweb/go-lego/pkg/logger/logger.go |
| 指令数 | 2（entry 0xd1c4e0，排他端 0xd1c4e5，body 5B；function_master.function_size=32（=0x20，pclntab 槽位口径 entry..next entry，含对齐填充），两口径并存） |
| 入边 | DB 入边 0 条——经静态 funcval 0x19c0980（.rodata 直读内容=0xd1c4e0，自证）以 Option 值形式传入 NewJSONLogger（FUNC-0xd1c0c0 @0xd1c2d5，opts 第 4 元素） |
| 出边 | 0 条（无调用） |

## 语义（伪源码重建；反汇编直读，E2）
```go
// logger.go:140 附近：func WithDisableConsole() Option { return func(opt *option) { opt.disableConsole = true } }
func New_WithDisableConsole_func3(opt *option) {
    opt.disableConsole = true   // MOV byte ptr [RAX+0x30],0x1 @0xd1c4e0；RET @0xd1c4e4
}
```
- option 偏移 0x30 字节置 1（与 func2 的 0x31 相邻；0x30=DisableConsole 布局推断，字节写为直接证据）。
- 业务效果（推断级）：zhinao_common_service 模块日志只写文件（lumberjack 旋转，见 FUNC-0xd1c0c0），不落控制台。

## Go 专项（§4.2）
- 无捕获闭包 → 8B 静态 funcval{code} @0x19c0980；NOSPLIT 叶函数。

## 并发面
- 构造期单次执行，无竞争，无 P10 候选。

## 未决问题
1. option+0x30 字段在 NewJSONLogger 的消费点（console writer 旁路）归 vendor logger 批次核对。
2. function_master/DWARF 行号差异（139/140）已并存声明。

## 证据分级
E1 ELF .rodata funcval 0x19c0980→0xd1c4e0 直读自证 + DWARF 源位；E2 asm 全文 2 指令逐坐标；E3 DB 零边。
