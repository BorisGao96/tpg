// analysis.md — P06-B13 组 D 语义分析（人工分析，非工具输出）
# FUNC-0xe23560 — `processSensitiveQuestionNew.func1.1`（func1 延迟 panic 守卫 + wg 记账）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | defer func()（开放式 defer；捕获 wg@[RDX+8]） |
| 源位 | service_completions.go:3936（DWARF） |
| 指令数 | 58（entry 0xe23560，body_end(excl) 0xe2367e，body 286B；master 槽位 288B，两口径并存） |
| DB 直呼入边 | 0（宿主 func1 开放式 defer，8 出口块） |

## 语义（asm 全量）
```go
defer func() {
    wg.Add(-1)                                   // [RDX+8]→wg；0x480560 sync.(*WaitGroup).Add；RBX=-1（无条件，先于 recover）
    if r := recover(); r != nil {                // 0x43d300 gorecover；TEST RAX
        zap.S().log(Error(2), "panic recover. err:"(19B 静态串头 0x1af1c60→0x1101ff9),
                    r, string(debug.Stack()))    // 0xad58c0 SugaredLogger.log；EBX=2；args 3 个
    }
}()
```
- wg.Add(-1) 先于 recover：无论 panic 与否都完成 WaitGroup 记账（保证主核 wg.Wait 不悬挂）。
- 与 0xe24820（AnswerNewForNotStream.func1.1）286B/58 指令孪生同构；与 0xe2aa40/0xe2a920（Completions*）差异=无 wg 捕获。

## 证据分级
E2 asm 全量（58 指令逐条）；E5 与宿主 deferBits 序言/出口对位一致。
