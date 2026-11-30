# FUNC-0x8c0860 — `configs.checkConfigValidation`（配置校验闸）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func checkConfigValidation() error`（DWARF 原型 error 返回；小写未导出，包内私有） |
| 源位 | configs.go:241（DWARF） |
| 指令数 | 19（entry 0x8c0860，body_end(excl) 0x8c08a8，body 72B；master pclntab 槽位 96B，两口径并存） |
| 调用方 | configs.Init @0x8c07c0（DB 入边=1，唯一） |
| 出边 | 3 条 CALL_DIRECT：validator.New / StructCtx / morestack_noctxt |

## 语义（伪源码重建；E2+E5）
```go
func checkConfigValidation() error {
    validate := validator.New()                          // 0x8c0875 github.com/go-playground/validator/v10.New
    return validate.StructCtx(context.Background(), config) // 0x8c0896；config 装箱为 iface{*configs.Config 类型, data}
}
```
- `context.Background()` 编译为静态值：itab(context.backgroundCtx implements context.Context) + runtime.zerobase（伪代码 `cVar4.data=&zerobase` 直证），非函数调用。
- 校验规则载体（B14-R1 勘误，原"全二进制零 validate 标签→恒返回 nil"系负证据取错介质，反相）：validator/v10 v10.20.0（BuildInfo）默认下潜嵌套 struct；全文件 ELF 字节扫描 `validate:"` 恰 1 处 @0xf05014，即 **configs.RedisConfig.Addr 的运行时结构体标签 `mapstructure:"addr" validate:"required"`**（紧邻字段名 "Addr" 与相邻字段 ExpireDuration 的 tag 串，运行时类型元数据而非 DWARF——DWARF 对具名 struct 不内嵌字段标签，故此前 DWARF 零命中推不出"无规则"）。StructCtx 实参=*configs.Config（0xf0caa0）→ Config.Redis.{Read,Write} 均为 RedisConfig → 嵌套下潜命中该规则：**redis read/write 任一 addr 为空即返回 ValidationError → Init 第三闸 gopanic**。即 checkConfigValidation 返回 nil 当且仅当配置合法（redis addr 非空）。重建工程必须保留该闸与 required 规则。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| validator 构造 | 0x8c0875 `CALL 0x63c400`（validator/v10.New，option 参数 0） |
| StructCtx 调用 | 0x8c0896 `CALL 0x63e3e0`（RAX=validate，RBX/RCX=ctx iface，RDI/RSI=config iface） |
| config 全局读取 | 0x8c087a `MOV RCX,[0x2261700]` |
| 返回 | 0x8c08a0 `RET`（error 在 RAX/RBX 对中透传） |

## 未决问题
1. Config 其余 8 个顶层字段及 RedisConfig 其他字段当前无 validate 标签（同介质 ELF 扫描，仅 Addr 1 处命中）；后续若在 ext/主配置引入新标签，本闸语义随之扩展（规则载体=运行时类型元数据，P08 config_dictionary 应登记校验规则列）。

## 证据分级
E2 asm/伪代码逐坐标；E3 DB 调用边（入 1 出 3）；E5 运行时类型元数据（ELF 字节级唯一 validate 标签直读）+ validator v10.20.0 嵌套语义 + BuildInfo 版本三方交叉。
