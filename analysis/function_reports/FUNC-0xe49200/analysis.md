// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::FreqLimitForImages
// function_id: FUNC-0xe49200
# FUNC-0xe49200 — `middleware.(*middleware).FreqLimitForImages`（图片通用端点限流闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) FreqLimitForImages() core.HandlerFunc`（DWARF 原型：返回闭包指针） |
| 源位 | middle_freq_limit.go:445（DWARF） |
| 指令数 | 26（entry 0xe49200，body_end(excl) 0xe49262，body 98B；master pclntab 槽位 128B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | DB 直接调用边 0 条——wrapper 以 HandlerFunc 接口值参与中间件装配（闭包指针作数据引用，调用为间接）；装配方属 MOD-011 余批 |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) FreqLimitForImages() core.HandlerFunc {
    return func(c core.Context) {          // func1 = FUNC-0xe49280
        …
    }
}
```
- 0xe49213 `LEA RAX,[0xfd86e0]`（闭包类型 `*struct {F uintptr; X0 *middleware.middleware}`，kind Ptr，"
  已解码）+0xe4921a newobject（0x412380）；0xe4921f `LEA RCX,[0xe49280]` 写 [RAX]（fun 槽）；"
  0xe49246 `MOV [RAX+0x8],RCX`（m 捕获，经 0x22995e0 写屏障旗标→0x473ca0 gcWriteBarrier2）；RET。
- 0xe49250-0xe49260：栈检查失败路径 morestack（0x471de0）后跳回入口（标准 Go 序言）。

## 关键证据坐标（v2 修正：0xe491a→0xe4921a/0xe491f→0xe4921f，复审 P06-B6 指正；兄弟 wrapper e486c0/e4bb40/e52ec0 同类位坐标已逐一对照 asm 核对无误）
| 事实 | 坐标 |
|---|---|
| 闭包类型 | 0xe49213 `LEA RAX,[0xfd86e0]`——运行时解码 name=`*struct { F uintptr; X0 *middleware.middleware }` |
| func1 装配 | 0xe4921f `LEA RCX,[0xe49280]`→`MOV [RAX],RCX`；m 捕获 0xe49246 `[RAX+0x8]` |
| 写屏障 | 0xe49229 `CMP [0x22995e0],0`/JNZ→0xe49239 `CALL 0x473ca0`（gcWriteBarrier2）+`MOV [R11],RCX` |

## 未决问题（置信声明）
1. wrapper 装配点（哪个路由注册函数引用本 HandlerFunc）属 MOD-011 余批（DB 无直接调用边，间接引用不落边，置信 A——"0 条边"为实证）。
2. 四个 wrapper（e49200/e486c0/e4bb40/e52ec0）形态逐字节同构（仅 func1 地址不同），逐个 asm 核对（置信 A）。

## 证据分级
E1 运行时类型（闭包 struct 0xfd86e0）；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条=实证）；E5 三方一致。
