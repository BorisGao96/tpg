// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::(*middleware).DisableLog.func1
// function_id: FUNC-0xea2140
# FUNC-0xea2140 — `DisableLog.func1`（最小中间件体：关闭 trace）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（静态 funcval 无捕获） |
| 源位 | middle_disablelog.go:6 |
| 指令数 | 20（entry 0xea2140，排他端 0xea2186，body 70B；master 槽位 96B 含对齐填充，两口径并存） |
| 调用方 | DB 0 入边；出边 1 直呼（morestack）+1 间接（disableTrace 接口调用）==DB 边 |

## 语义（伪源码重建；反编译一致 E5）
```go
func(c core.Context) {
    c.disableTrace()   // Context itab fun[61]@+0x200（0xea2158 MOV RCX,[RAX+0x200]；slot61=disableTrace，ART-P06-094 槽位表）
}                      // 0xea2163 CALL RCX；receiver=c.data（MOV RAX,RBX@0xea2160）
```
- 单动作中间件：为路由组声明性关闭链路追踪（与 slot61 unexported 方法对应——ART-P06-094 记录 Context 73 方法含小写 disableTrace/setTrace 等）。

## 与 P05 链序互证
slot0（DisableLog）不在 chat 五链；与 FreqLimit（slot1）同为「装饰型链成员」候选。

## 未决问题
1. 使用本中间件的路由组归属属 P08。

## 证据分级
E1 Context 槽位表（ART-P06-094）；E2 asm；E3 DB 边（1+1）；E5 反编译一致。
