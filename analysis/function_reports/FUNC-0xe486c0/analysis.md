// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::FreqLimitForOpenaiImagesGenerations
// function_id: FUNC-0xe486c0
# FUNC-0xe486c0 — `middleware.(*middleware).FreqLimitForOpenaiImagesGenerations`（OpenAI 图片生成限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForOpenaiImagesGenerations() core.HandlerFunc` |
| 源位 | middle_freq_limit.go:379（DWARF） |
| 指令数 | 26（entry 0xe486c0，body_end(excl) 0xe48722，body 98B；master pclntab 槽位 128B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | 同 e49200（0 直接边，间接装配） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) FreqLimitForOpenaiImagesGenerations() core.HandlerFunc {
    return func(c core.Context) { … }     // func1 = FUNC-0xe48740
}
```
- 0xe486d3 `LEA RAX,[0xfd86e0]`（同一闭包型）+newobject；0xe486df `LEA RCX,[0xe48740]` 写 [RAX]；
  0xe48706 m 捕获 `[RAX+0x8]`（写屏障同族）。与 e49200 逐字节同构（仅 func1 地址不同）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| func1 装配 | 0xe486df `LEA RCX,[0xe48740]`→`MOV [RAX],RCX`；m 捕获 0xe48706 |
| 闭包类型 | 0xe486d3 `LEA RAX,[0xfd86e0]` |

## 未决问题（置信声明）
1. 同 e49200 未决 1（装配点属余批，0 直接边实证）。

## 证据分级
E1 闭包型；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
