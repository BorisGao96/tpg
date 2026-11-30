# FUNC-0x8c0920 — `configs.init`（包级配置全局初始化）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func init()`（Go 包初始化函数，runtime init 链调用） |
| 源位 | configs.go:14（DWARF——即包级 `var config *Config` 声明行） |
| 指令数 | 19（entry 0x8c0920，body_end(excl) 0x8c096a，body 74B；master pclntab 槽位 96B，两口径并存） |
| 调用方 | DB 0 直接入边（Go runtime 包初始化链 `.init` 调度，属编译器装配语义） |
| 出边 | 3 条 CALL_DIRECT：runtime.newobject / runtime.gcWriteBarrier2 / morestack_noctxt |

## 语义（伪源码重建；E5）
```go
var config = new(Config)   // configs.go:14 → init: config = runtime.newobject(*configs.Config)
```
- 类型描述符：`LEA RAX,[0x1085240]` @0x8c092e = *configs.Config 指针类型描述符；与 Init/func1 Unmarshal 实参 itab 0xf0caa0 的 elem 字段（0x1085240）交叉一致（E5）。
- 结果经写屏障存全局 0x2261700（app/configs.config，symtab 28765）：init 先于 main.main→configs.Init 执行，保证 Unmarshal 目标指针非 nil。
- 这是 `config` 全局的唯一写入位（DB references v1.2 中 0x2261700 的 WRITE 边仅此一处 0x8c0956）——单写者实证，其余全部为 READ（Init/checkConfigValidation/Init.func1/cache.New×2/config.GetCnf/NewHTTPServer/main.main）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 类型描述符 | 0x8c092e `LEA RAX,[0x1085240]` |
| newobject | 0x8c0935 `CALL 0x412380` |
| 全局写入（含写屏障） | 0x8c0956 `MOV [0x2261700],RAX`（屏障路径 0x8c0943-0x8c0952） |

## 未决问题
无。

## 证据分级
E2 asm/伪代码；E3 DB references（0x2261700 全局唯一 WRITE 边）；E5 类型描述符双位交叉 + symtab。
