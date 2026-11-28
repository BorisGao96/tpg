# FUNC-0xdf7a00 的 func1.1 — `CompletionsEval.func1.1`（func1 延迟 panic 守卫）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | defer func()（开放式 defer；无显式参返） |
| 源位 | service_completions.go:561（DWARF） |
| 指令数 | 53（entry 0xe2a920，body_end(excl) 0xe2aa25，body 261B；master 槽位 288B，两口径并存） |
| DB 直呼入边 | 0（宿主 func1 开放式 defer，3 调用点 0xdf84c0/0xdf8920/0xdf8b20） |

## 语义（asm 逐指令；两函数 261B/53 指令孪生同构，仅入口差）
```go
defer func() {
    if r := recover(); r != nil {                    // gorecover @+0x22（TEST RAX 分支）
        zap.S().log(Error(2), "panic recover. err:"(19B, 静态串头 0x1af1c60→0x1101ff9),
                    r, string(debug.Stack()))        // SugaredLogger.log @+0x1eb，EBX=2
    }
}()
```
- 与 QuestionNew.func1.1(0xe23560)/AnswerNewForNotStream.func1.1(0xe24820) 同模板；差异：本守卫**无 wg 记账**（SSE 协程不参与 WaitGroup，且无 [RDX+8] 捕获解引用）。
- 调用点：宿主 func1 的 3 个函数出口（开放式 defer；deferBits 置位字节见宿主报告）。
