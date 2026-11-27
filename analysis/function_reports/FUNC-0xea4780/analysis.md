# FUNC-0xea4780 — `chat_handler.(*handler).CompletionsEval`（方法值包装器）

## 身份

| 字段 | 值 |
|---|---|
| function_id | FUNC-0xea4780 |
| 名称 | app/internal/web/controller/chat_handler.(*handler).CompletionsEval |
| 模块 | MOD-013, P0_CRITICAL |
| 批次 | P06-B1, 会话 S-20261126-005 |
| 入口/结束(VA) | 0xea4780 / 0xea47e2（26 条指令，body 98B；master pclntab 槽位 128B=entry..next entry 含对齐填充，两口径并存） |
| DWARF 源 | /go/src/app/internal/web/controller/chat_handler/func_completions.go:156 |
| 签名(DWARF) | `func (h *handler) CompletionsEval() gin_core.HandlerFunc` |

## 语义结论

与 FUNC-0xea3880/0xea4180 同构的**注册期方法值包装器**：

1. `runtime.newobject(类型 @0xfd8a60)`（三包装器共享同一 `{F uintptr; X0 *handler}` 闭包结构类型）。
2. `F = 0xea4800`（CompletionsEval.func1，LEA @0xea479f）、`X0 = h`。
3. 返回 funcval 作为 HandlerFunc。

## 调用关系（DB 确定边 3 条）

runtime.newobject(0xea479a)、runtime.gcWriteBarrier1(0xea47b9)、runtime.morestack_noctxt(0xea47d5)。0 条确定入边（funcval 间接调用）。

## 证据分级

- 直接证据：asm、DB 确定边、DWARF 行号 156。
- 推断（高置信）：闭包目标 F=0xea4800 由 LEA 立即数直接给出。
