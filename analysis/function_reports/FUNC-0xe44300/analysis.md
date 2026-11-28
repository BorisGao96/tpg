// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::(*middleware).DisableLog
// function_id: FUNC-0xe44300
# FUNC-0xe44300 — `middleware.(*middleware).DisableLog`（getter：静态 funcval 方法值工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) DisableLog() core.HandlerFunc` |
| 源位 | middle_disablelog.go:5（DWARF/pclntab） |
| 指令数 | 2（entry 0xe44300，排他端 0xe44308，body 8B；master pclntab 槽位 32B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | DB 0 条（Middleware itab slot0 方法值，注册期接口分派装配） |

## 语义（伪源码重建；反编译一致 E5）
```go
func (m *middleware) DisableLog() core.HandlerFunc {
    return DisableLog.func1   // 静态 funcval，无捕获
}
```
- 与 B9 wrapper 家族（newobject 闭包捕获 m，26 指令）不同构：func1 不使用 m，编译器产出**静态 funcval**（rodata 单词 {0xea2140}），getter 退化为 `LEA RAX,[0x19bfc60]; RET`。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 静态 funcval 返回 | 0xe44300 `LEA RAX,[0x19bfc60]`；0xe44307 `RET` |
| funcval 内容 | ELF 实读 0x19bfc60 = {0xea2140} = FUNC-0xea2140（DisableLog.func1）✓ |
| itab 槽位 | middleware.Middleware itab(0x1b13de8) fun[0]@+0x18 = 0xe44300（本会话全表重读） |

## 与 P05 链序互证
slot0=DisableLog **不在** chat/completions 五链（链成员=slot27/75/1/30/32）；属其余路由组的可选装饰成员。

## 未决问题（置信声明）
1. DisableLog 的注册路由组归属（哪个 Group 使用它）属 P08 路由映射域（置信 A 的事实边界声明）。

## 证据分级
E1 静态 funcval ELF 实读；E2 asm 逐坐标；E3 DB 调用边（0 条=实证）；E5 反编译一致。
