// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::FreqLimitForImagesSamClickMatting
// function_id: FUNC-0xe51d00
# FUNC-0xe51d00 — `middleware.(*middleware).FreqLimitForImagesSamClickMatting`（图片限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForImagesSamClickMatting() core.HandlerFunc` |
| 源位 | middle_freq_limit.go:1057（DWARF） |
| 指令数 | 26（entry 0xe51d00，body_end(excl) 0xe51d62，body 98B；master pclntab 槽位 128B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | DB 0 直接边（同 B6/B8 wrapper——路由注册期方法值间接装配） |

## 语义（伪源码重建；反编译可用，三方一致 E5；与 B6/B8 wrapper 逐指令同构，仅 func1 地址不同）
```go
func (m *middleware) FreqLimitForImagesSamClickMatting() core.HandlerFunc {
    return func(c core.Context) { … }     // func1 = FUNC-0xe51d80
}
```
- 0xe51d13 `LEA RAX,[0xfd86e0]`+newobject @0xe51d1a（闭包型 `struct {F uintptr; X0 *middleware.middleware}`，同 B6/B8 族）；0xe51d1f `LEA RCX,[0xe51d80]` 写 [RAX]（rel32 自证：0xe51d1f+7+0x5a=0xe51d80=func1 ✓）；m 捕获 [RAX+0x8] @0xe51d46。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| func1 装配 | 0xe51d1f `LEA RCX,[0xe51d80]`→`MOV [RAX],RCX` @0xe51d26 |
| 闭包类型 | 0xe51d13 `LEA RAX,[0xfd86e0]` |

## 未决问题（置信声明）
1. 同 B6/B8 wrapper 未决 1（路由注册期装配点属 MOD-010/P08 路由映射域）。

## 证据分级
E1 闭包型（0xfd86e0 运行时解码）；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
