# FUNC-0xd1c4a0 — `log.New.WithInfoLevel.func1`（vendor logger Option 闭包：置 InfoLevel）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func WithInfoLevel.func1(opt *pkg/logger.option)`（DWARF：app/internal/pkg/log.New.WithInfoLevel.func1(option *opt)，closure func(.context)） |
| 源位 | function_master.source_line=56（pcfile 槽位口径，批次权威对齐字段）；DWARF decl_line=57（声明行口径），两者并存——/go/src/app/vendor/v.src.corp.qihoo.net/soweb/go-lego/pkg/logger/logger.go |
| 指令数 | 2（entry 0xd1c4a0，排他端 0xd1c4a4，body 4B；function_master.function_size=32（=0x20，pclntab 槽位口径 entry..next entry，含对齐填充），两口径并存） |
| 入边 | DB 入边 0 条——经静态 funcval 0x19c0990（.rodata 直读内容=0xd1c4a0，自证）以 Option 值形式传入 NewJSONLogger（FUNC-0xd1c0c0 @0xd1c2af） |
| 出边 | 0 条（无调用） |

## 语义（伪源码重建；反汇编直读，E2）
```go
// logger.go:57 附近：func WithInfoLevel() Option { return func(opt *option) { opt.level = InfoLevel } }
func New_WithInfoLevel_func1(opt *option) {
    *opt = InfoLevel(0)          // MOV byte ptr [RAX],0x0 @0xd1c4a0；RET @0xd1c4a3
}
```
- opt 首字节（option 偏移 0）清零——按 pkg/logger Option 约定（zapcore 等级 Debug=-1/Info=0/Warn=1/Error=2），即把日志等级置为 **InfoLevel(0)**（字段名推断，字节写为直接证据）。
- Option 形态：`func(*option)`——FUNC-0xd1c0c0 将其 funcval（0x19c0990）作为切片元素直接传入 NewJSONLogger。

## Go 专项（§4.2）
- 闭包无捕获（上下文未使用，仅 RAX=opt 形参）→ 编译为 8B 静态 funcval{code}，驻留 .rodata 0x19c0990。
- 2 指令/4 字节：lea/mov 缺席，无栈检查（NOSPLIT 叶函数）。

## 并发面
- Option 在 NewJSONLogger 内单次执行（构造期）；opt 为该次构造的局部结构，无竞争。
- 无 P10 候选。

## 未决问题
1. option 结构首字节的准确字段名（level）与 pkg/logger 内部对该字节的解释，待 vendor logger 模块分析批次（THIRD_PARTY 范畴）核对。
2. function_master（logger.go:56）与 DWARF（logger.go:57）行号差异已并存声明，不影响身份（binary_id+entry 主键）。

## 证据分级
E1 ELF .rodata funcval 0x19c0990→0xd1c4a0 直读自证 + DWARF 源位；E2 asm 全文 2 指令逐坐标；E3 DB 零边（funcval 静态引用）。
