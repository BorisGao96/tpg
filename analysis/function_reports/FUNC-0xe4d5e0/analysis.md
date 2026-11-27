// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::FreqLimitForImagesBoxTextGen
// function_id: FUNC-0xe4d5e0
# FUNC-0xe4d5e0 — `middleware.(*middleware).FreqLimitForImagesBoxTextGen`（文字框图生成限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForImagesBoxTextGen() core.HandlerFunc` |
| 源位 | middle_freq_limit.go:758（DWARF） |
| 指令数 | 26（entry 0xe4d5e0，body_end(excl) 0xe4d642，body 98B；master pclntab 槽位 128B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | 同 B6 wrapper（0 直接边，间接装配） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) FreqLimitForImagesBoxTextGen() core.HandlerFunc {
    return func(c core.Context) { … }     // func1 = FUNC-0xe4d660
}
```
- 0xe4d5f3 `LEA RAX,[0xfd86e0]`+newobject；0xe4d5ff `LEA RCX,[0xe4d660]` 写 [RAX]；m 捕获。
  与 B6 四 wrapper 逐字节同构（仅 func1 地址不同）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| func1 装配 | 0xe4d5ff `LEA RCX,[0xe4d660]`→`MOV [RAX],RCX` |
| 闭包类型 | 0xe4d5f3 `LEA RAX,[0xfd86e0]` |

## 未决问题（置信声明）
1. 同 B6 wrapper 未决 1。

## 证据分级
E1 闭包型；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
