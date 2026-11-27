# FUNC-0xea4180 — `chat_handler.(*handler).CompletionsEvaluate`（方法值包装器）

## 身份

| 字段 | 值 |
|---|---|
| function_id | FUNC-0xea4180 |
| 名称 | app/internal/web/controller/chat_handler.(*handler).CompletionsEvaluate |
| 模块 | MOD-013, P0_CRITICAL |
| 批次 | P06-B1, 会话 S-20261126-005 |
| 入口/结束(VA) | 0xea4180 / 0xea41e2（26 条指令，body 98B；master pclntab 槽位 128B=entry..next entry 含对齐填充，两口径并存） |
| DWARF 源 | /go/src/app/internal/web/controller/chat_handler/func_completions.go:110 |
| 签名(DWARF) | `func (h *handler) CompletionsEvaluate() gin_core.HandlerFunc` |

## 语义结论

与 FUNC-0xea3880 同构的**注册期方法值包装器**：

1. `runtime.newobject(类型 @0xfd8a60)` —— 与 Completions/Eval 共用同一闭包结构类型 `{F uintptr; X0 *handler}`（同一 16B 匿名结构类型被编译器去重共享）。
2. `F = 0xea4200`（CompletionsEvaluate.func1）、`X0 = h`。
3. 返回 funcval 作为 HandlerFunc。

## 调用关系（DB 确定边 3 条）

runtime.newobject(0xea419a)、runtime.gcWriteBarrier1(0xea41b9)、runtime.morestack_noctxt(0xea41d5)。本批 DB 查询中该函数 0 条确定入边（经 funcval 间接调用；注册调用点位于 MOD-010/MOD-040 侧，Completions 的注册 caller 0xea55c0 已证模式）。

## P07 重建提示

方法值包装器，与同文件另两个完全同构；可与 FUNC-0xea3880/0xea4780 一并还原。

## 证据分级

- 直接证据：asm、DB 确定边、DWARF 行号 110。
- 推断（高置信）：闭包目标 F=0xea4200 由 LEA 立即数直接给出（0xea419f）。
