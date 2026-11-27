// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::FreqLimitForAudioSpeech
// function_id: FUNC-0xe57a20
# FUNC-0xe57a20 — `middleware.(*middleware).FreqLimitForAudioSpeech`（语音合成限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForAudioSpeech() core.HandlerFunc` |
| 源位 | middle_freq_limit.go:1485（DWARF） |
| 指令数 | 26（entry 0xe57a20，body_end(excl) 0xe57a82，body 98B；master pclntab 槽位 128B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | DB 直接调用边 0 条——wrapper 以 HandlerFunc 接口值参与中间件装配（B6 同族实证形态） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) FreqLimitForAudioSpeech() core.HandlerFunc {
    return func(c core.Context) { … }     // func1 = FUNC-0xe57aa0
}
```
- 0xe57a33 `LEA RAX,[0xfd86e0]`（同族闭包型）+newobject；0xe57a3f `LEA RCX,[0xe57aa0]` 写 [RAX]；
  m 捕获 [RAX+0x8]（写屏障同族）。与 B6 四 wrapper 逐字节同构（仅 func1 地址不同）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| func1 装配 | 0xe57a3f `LEA RCX,[0xe57aa0]`→`MOV [RAX],RCX` |
| 闭包类型 | 0xe57a33 `LEA RAX,[0xfd86e0]` |

## 未决问题（置信声明）
1. 同 B6 wrapper 未决 1（装配点属余批，0 直接边实证）。

## 证据分级
E1 闭包型；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
