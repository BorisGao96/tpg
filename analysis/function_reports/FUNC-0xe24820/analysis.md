// analysis.md — P06-B13 组 D 语义分析（人工分析，非工具输出）
# FUNC-0xe24820 — `processSensitiveAnswerNewForNotStream.func1.1`（func1 延迟 panic 守卫 + wg 记账）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | defer func()（开放式 defer；捕获 wg@[RDX+8]） |
| 源位 | service_completions.go:4278（DWARF） |
| 指令数 | 58（entry 0xe24820，body_end(excl) 0xe2493e，body 286B；master 槽位 288B，两口径并存） |
| DB 直呼入边 | 0（宿主 func1 开放式 defer） |

## 语义
与 0xe23560 孪生同构（286B/58 指令逐条对位）：`wg.Add(-1)`（无条件，先于 recover）→ `if r:=recover(); r!=nil { zap.S().log(Error,"panic recover. err:",r,debug.Stack()) }`。

## 证据分级
E2 asm 全量；E5 孪生对位。
