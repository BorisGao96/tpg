// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::(*middleware).Whitelist
// function_id: FUNC-0xe9e780
# FUNC-0xe9e780 — `middleware.(*middleware).Whitelist`（getter：m 捕获闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) Whitelist() core.HandlerFunc` |
| 源位 | middle_whitelist.go:17 |
| 指令数 | 26（entry 0xe9e780，排他端 0xe9e7e2，body 98B；master 槽位 128B 含对齐填充，两口径并存） |
| 调用方 | DB 0 条（itab slot75 接口分派；P05 链位 2） |

## 语义（伪源码重建；反编译一致 E5；与 B9 wrapper 逐指令同构，仅 func1 地址不同）
```go
func (m *middleware) Whitelist() core.HandlerFunc {
    return func(c core.Context) { … }   // 捕获 m
}
```
- 闭包型 **0xfd86e0**（0xe9e793 LEA）= `struct {F uintptr; X0 *middleware.middleware}`（同 B9 exemplar）；newobject 0x412380@0xe9e79a；func1 0xe9e79f `LEA RCX,[0xe9e800]`（rel32 自证：0xe9e79f+7+0x5a=0xe9e800 ✓）→[RAX]；m 写 [RAX+0x8]@0xe9e7c6（gcWriteBarrier 分支 0xe9e7b9）。
- 出边 3 条直呼==asm（newobject/gcWriteBarrier2/morestack）。

## 与 P05 链序互证（E5）
Middleware itab fun[75]@+0x270=0xe9e780 —— 与 P05 route_registration_evidence 的 Whitelist itab_offset **0x270/slot75 逐字一致**；链位 2（InitParam→**Whitelist**→FreqLimit→…）。

## 未决问题
1. 无（本函数层；func1 白名单数据源结论见 FUNC-0xe9e800）。

## 证据分级
E1 闭包型 ELF 实读；E2 asm；E3 DB 3 直呼；E5 反编译一致+P05 互证。
