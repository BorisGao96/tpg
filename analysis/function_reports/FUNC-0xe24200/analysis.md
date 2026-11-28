// analysis.md — P06-B13 组 D 语义分析（人工分析，非工具输出）
# FUNC-0xe24200 — `processSensitiveAnswerNewForNotStream.func2`（go 跳板）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | func2(void)——newproc 兼容跳板（捕获 {func1 funcval, i int}） |
| 源位 | service_completions.go:4277（DWARF） |
| 指令数 | 23（entry 0xe24200，body_end(excl) 0xe24245，body 69B；master 槽位 96B，两口径并存） |
| DB 直呼入边 | 0（newproc 入口） |

## 语义
与 0xe219c0 孪生同构（69B/23 指令逐条对位）：解引用捕获的 func1 funcval 并尾调 func1(i)（newproc ABI，R14=g）。

## 证据分级
E2 asm 全量；E5 与 func1 DWARF 签名一致。
