# FUNC-0xea3880 — `chat_handler.(*handler).Completions`（方法值包装器）

## 身份

| 字段 | 值 |
|---|---|
| function_id | FUNC-0xea3880 |
| 名称 | app/internal/web/controller/chat_handler.(*handler).Completions |
| 模块 | MOD-013 (app/internal/web/controller/chat_handler), P0_CRITICAL |
| 批次 | P06-B1, 会话 S-20261126-005 |
| 入口/结束(VA) | 0xea3880 / 0xea38e2（\1 条指令，body 98B；master pclntab 槽位 128B=entry..next entry 含对齐填充，两口径并存） |
| DWARF 源 | /go/src/app/internal/web/controller/chat_handler/func_completions.go:29 |
| 签名(DWARF) | `func (h *handler) Completions() gin_core.HandlerFunc`（返回 go-lego gin-core HandlerFunc） |

## 语义结论

这是一个**注册期方法值包装器**，不是请求期处理函数：

1. `runtime.newobject(类型 @0xfd8a60)` 分配 16 字节闭包结构 `{F uintptr; X0 *handler}`（该类型被三个路由包装器共用，见 FUNC-0xea4180/0xea4780 同址引用）。
2. `F = 0xea3900`（Completions.func1 代码指针）、`X0 = h`（接收者），写屏障 `runtime.gcWriteBarrier1`。
3. 返回该 funcval 指针作为 `gin_core.HandlerFunc`。

即源码形态为 `func (h *handler) Completions() core.HandlerFunc { return func(c core.Context) {...} }` 的外层——Ghidra DWARF 注释中的 itab 方法表也证实返回类型方法 `func (*handler) Completions() core.HandlerFunc`。

## 调用关系（DB v1.2 确定边，3 条）

| 调用点 | 目标 | 名称 |
|---|---|---|
| 0xea389a | 0x412380 | runtime.newobject |
| 0xea38b9 | 0x473ca0 | runtime.gcWriteBarrier1 |
| 0xea38d5 | 0x471de0 | runtime.morestack_noctxt（栈扩序言） |

**唯一确定 caller**：`0xea55c0 @ 0xea5806`（MOD-010 app/internal/router，路由注册函数，直接调用）——与 P05 路由注册证据（route_registration_evidence.json）中"注册期构造闭包"一致（E5 交叉验证）。

## P07 重建提示

- 三参包装器可还原为方法值语义；注意 funcval 结构类型 @0xfd8a60 与 Evaluate/Eval 共享。
- 请求期行为全部在 FUNC-0xea3900。

## 未决问题

- 无阻塞项。请求期入口见 FUNC-0xea3900 报告。

## 证据分级

- 直接证据：asm（26 条指令）、DB 确定边、DWARF 原型/行号。
- 推断：`{F,X0}` 结构解释为 Go 方法值闭包（Go runtime funcval 惯例，与调用侧行为互证）。
