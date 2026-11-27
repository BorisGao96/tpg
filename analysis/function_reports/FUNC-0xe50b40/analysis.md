// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::FreqLimitForImagesInfer
// function_id: FUNC-0xe50b40
# FUNC-0xe50b40 — `middleware.(*middleware).FreqLimitForImagesInfer`（通用推理限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForImagesInfer() core.HandlerFunc` |
| 源位 | middle_freq_limit.go:983（DWARF） |
| 指令数 | 26（entry 0xe50b40，body_end(excl) 0xe50ba2，body 98B；master pclntab 槽位 128B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | 同 B6 wrapper（0 直接边，间接装配） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) FreqLimitForImagesInfer() core.HandlerFunc {
    return func(c core.Context) { … }     // func1 = FUNC-0xe50bc0
}
```
- 0xe50b53 `LEA RAX,[0xfd86e0]`+newobject；0xe50b5f `LEA RCX,[0xe50bc0]` 写 [RAX]；m 捕获。
  与 B6 四 wrapper 逐字节同构（仅 func1 地址不同）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| func1 装配 | 0xe50b5f `LEA RCX,[0xe50bc0]`→`MOV [RAX],RCX` |
| 闭包类型 | 0xe50b53 `LEA RAX,[0xfd86e0]` |

## 未决问题（置信声明）
1. 同 B6 wrapper 未决 1。

## 证据分级
E1 闭包型；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
