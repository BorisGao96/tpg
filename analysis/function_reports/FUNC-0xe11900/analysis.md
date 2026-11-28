# FUNC-0xe11900 — `doProcessQuestionNotStream.func3`（后台生成 goroutine）

## 身份
| 项 | 值 |
|---|---|
| 签名 | 闭包 funcval `{F; X0 *sync.Map(dispatchMap); X1 bool(等待标志); X2 *json.RawMessage(reply); X3 *error(tmpErrModel); X4 *int(tmpErrCodeModel); X5 *service; X6 Context; X7 *CompletionsParam; X8 *ErrorInfoStr}`（asm funcval 类型名 9 字段直证） |
| 源位 | service_completions.go:2496 |
| 指令数 | 107（entry 0xe11900，body_end(excl) 0xe11b3e，body 574B；槽位 576B） |
| 调用方 | 无直接调用者（funcval 被 doProcessQuestionNotStream 0xe108e0 引用，C 组） |

## 语义（伪源码 E2）
```go
func.func3(dispatchMap *sync.Map, wait bool, reply *json.RawMessage, tmpErr *error, tmpErrCode *int,
           s *service, c core.Context, params *CompletionsParam, errorInfo *ErrorInfoStr) {
    defer func3.1()                                   // FUNC-0xe29ba0（C 组）——defer funcval @0x19c09e0
    for {
        time.Sleep(10_000_000)                        // 10ms @0xe119b6
        _, ok2 := dispatchMap.Load("2-2")             // 0x47d220；键 "2-2"（gostr_2_2 头）
        _, ok3 := dispatchMap.Load("3-3")             // 键 "3-3"
        if wait && ok2 && ok3 { break }
    }
    replyV, err, errCode := s.processModelGenerateNotStream(c, *params...)   // 0xe03ee0（C 组），duffcopy 344B param
    *reply, *tmpErr, *tmpErrCode = replyV, err, errCode
    if err != nil { errorInfo.Error = err /* …错误回填（写屏障×3） */ }
}
```
- **分派屏障语义**：processVector 置 "2-1"/"2-2"，另一流程置 "3-3"；本 goroutine 10ms 轮询两者就绪才发起模型生成——非流式链的并发汇聚点。
- 与 processVector 的 dispatchMap 协作构成生产者（分派决策）→消费者（生成）管线。

## 证据分级
直接证据：asm 107 条、Load 键常量 "2-2"/"3-3"、Sleep 10e6 常量、9 字段 funcval。推断：X1 布尔名（等待标志，控制是否轮询——false 时循环条件恒假立即退出？asm 结构为 do-while 外层，X1 在循环条件内（E2），具体直呼方语义归 C 组 doProcessQuestionNotStream）。

## 未决问题
"3-3" 键的置位方在 C 组（doProcessQuestionNotStream 主体），本组仅证消费端。
