// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::(*middleware).UpdateLog
// function_id: FUNC-0xe9e760
# FUNC-0xe9e760 — `middleware.(*middleware).UpdateLog`（getter：静态 funcval 方法值工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) UpdateLog() core.HandlerFunc` |
| 源位 | middle_update_log.go:32 |
| 指令数 | 2（entry 0xe9e760，排他端 0xe9e768，body 8B；master 槽位 32B 含对齐填充，两口径并存） |
| 调用方 | DB 0 条（itab slot74） |

## 语义（伪源码重建；反编译一致 E5）
- 0xe9e760 `LEA RAX,[0x19bfc80]`；0xe9e767 `RET`；ELF 实读 0x19bfc80={0xea0920}=FUNC-0xea0920（UpdateLog.func1）✓。
- 注意目录布局：UpdateLog.func1（0xea0920）位于 New（0xea02e0）之后的相邻代码区；静态 funcval 块（0x19bfc40-0x19bfcb0+）密集排列本包全部无捕获闭包 funcval。

## 与 P05 链序互证
Middleware itab fun[74]@+0x268=0xe9e760；不在 chat 五链。

## 未决问题
1. UpdateLog 的注册路由组归属属 P08。

## 证据分级
E1 静态 funcval ELF 实读；E2 asm；E3 DB 0 边；E5 反编译一致。
