// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::(*middleware).WhitelistForEvaluate
// function_id: FUNC-0xe9f7a0
# FUNC-0xe9f7a0 — `middleware.(*middleware).WhitelistForEvaluate`（getter：m 捕获闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) WhitelistForEvaluate() core.HandlerFunc` |
| 源位 | middle_whitelist.go:91 |
| 指令数 | 26（entry 0xe9f7a0，排他端 0xe9f802，body 98B；master 槽位 128B 含对齐填充，两口径并存） |
| 调用方 | DB 0 条（itab slot76） |

## 语义（伪源码重建；反编译一致 E5；与 Whitelist getter 同构）
- 闭包型 0xfd86e0（0xe9f7b3 LEA）；newobject@0xe9f7ba；func1 0xe9f7bf `LEA RCX,[0xe9f820]`（rel32：0xe9f7bf+7+0x5a=0xe9f820 ✓）；m→[RAX+0x8]@0xe9f7e6。
- Middleware itab fun[76]@+0x278=0xe9f7a0（全表重读）；不在 chat 五链。

## 未决问题
1. evaluate 路由组归属属 P08。

## 证据分级
E1 闭包型；E2 asm；E3 DB 3 直呼；E5 反编译一致。
