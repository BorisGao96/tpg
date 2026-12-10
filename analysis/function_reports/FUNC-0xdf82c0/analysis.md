// analysis.md — P06-B13 组 D 语义分析（人工分析，非工具输出）
# FUNC-0xdf82c0 — `CompletionsEval.func1`（Eval 流式协程体）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | 闭包 `func(c core.Context, param *CompletionsEvalParam, s *service, streamId string)` |
| 源位 | service_completions.go:560（DWARF；func1.1 :561） |
| 指令数 | 385（entry 0xdf82c0，body_end(excl) 0xdf8b4a，body 2186B；master 槽位 2208B，两口径并存） |
| DB 直呼入边 | 0（newproc 起协程） |

## 语义（与 CompletionsEvaluate.func1 同构；差异逐条）
1. 角色映射 **{"user":"user"(0x10ea553,4B), "model":"system"(0x10f2512,6B)}**（0xdf83cb/0xdf8412 mapassign_faststr）——Evaluate 族为 {"USER":"user","BOT":"system"}，键词表不同。
2. 审计门第二参取 param+0x38（0xdf8345 MOV R9,[RSI+0x38]；Evaluate 族 +0xc0）。
3. 检测核同为 processSensitiveQuestionNew @0xdf86c8；reject 短路同构（GetRandomSensitiveAnswerReply @0xdf8748 + FinishReason=content_filter + es.Publish @0xdf8913）；safe_model 分支 getModelRedirect(c,"360gpt-turbo-32k-responsibility")（31B@0x1112a14，LEA RDI @0xdf8965 直证；【W8 外审勘误（S-20261210-017）】初稿误作 getModelRedirect(c,"zhinao")——本函数 asm 无 "zhinao" 常量引用，31B responsibility 名即重定向实参）；落 doProcessQuestionForEval @0xdf84b4。
4. 错误三键/trace log/defer func1.1（0xe2a920，出口 ×3 @0xdf84c0/0xdf8920/0xdf8b20）与 Evaluate.func1 对位。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 审计门 | 0xdf8345 MOV R9,[RSI+0x38]；0xdf834d CALL 0xdf5440 |
| reject 分支 | 伪代码 :262（len6 'reje'+'ct'）；safe_model :329（len10 'safe_mod'+'le'） |
| defer 记账 | 0xdf8340 MOV byte [RSP+0x6f],1；出口置 0 |

## 证据分级
E1 常量全解；E2 asm/伪代码逐坐标；E3 DB 边；E5 三方一致。

## 未决问题（置信声明）
1. "user"/"model" 键词表的上游生产方（请求 SenderType 取值域由 Eval 契约决定）→ 请求 schema 批次（P08）。
