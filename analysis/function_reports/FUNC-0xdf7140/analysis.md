// analysis.md — P06-B13 组 D 语义分析（人工分析，非工具输出）
# FUNC-0xdf7140 — `CompletionsEvaluate.func1`（Evaluate 流式协程体）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | 闭包 `func(c core.Context, param *CompletionsEvaluateParam, s *service, streamId string)`（捕获 X0=c,X1=param,X2=s,X3=streamId） |
| 源位 | service_completions.go:468（DWARF；func1.1 :469） |
| 指令数 | 379（entry 0xdf7140，body_end(excl) 0xdf79ea，body 2218B；master 槽位 2240B，两口径并存） |
| DB 直呼入边 | 0（经 newproc 起协程，入口由 CompletionsEvaluate funcval 装配） |

## 语义（伪源码重建；asm+伪代码一致，E5）
```go
defer func1.1()                                             // 开放式 defer，deferBits@[RSP+0xff]，入口置 1
audit := contentAuditEnabledForContext(c, *param.ContentFilter)  // 0xdf71d9；*ptr@[param+0xc0]
if audit {
    sendTypeMap := map[string]string{"USER": "user", "BOT": "system"}   // 0xdf726a/0xdf72b2 mapassign_faststr
    messsages := make([]Message, 0, len(param.Messages))
    for _, m := range param.Messages {                       // MessageForEvaluate→Message 换型
        messsages = append(messsages, Message{Role: sendTypeMap[m.SenderType], Content: m.Text})  // mapaccess1_faststr
    }
    hitAction, rstContent, err, errCode := s.processSensitiveQuestionNew(c, messsages)  // @0xdf756e
    if err != nil {
        if !util.ContextIsNil(c) {
            c.Set("status", strconv.Itoa(errCode))           // 0xdf78bc fun[43]
            c.Set("http_code", <静态>)
            c.Set("reply_rst", string(getErrorEventDataFromErrCode(errCode)))
            log.NewLogger(c).Info(s.getCompletionTraceLogData(s))
        }
        return                                               // 走 func1.1（SSE 无事件）
    }
    if hitAction == "reject" {                               // 6B 0x656a6572/0x7463
        id := intid.CreatedInt(c); reqId := intid.RequestIdString(c)
        reply := sensitive_word_repo.GetRandomSensitiveAnswerReply()      // @0xdf75e8（包级函数）
        resp := OpenaiResponse{Choices: []OpenaiResponseChoices{{Delta: {Content: reply}, FinishReason: "content_filter"}}}
        s.es.Publish(streamId, &sse.Event{Data: json.Marshal(resp)})      // @0xdf77b9
        return                                               // 短路：不落模型管线
    }
    if hitAction == "safe_model" {                           // 10B 0x646f6d5f65666173/0x6c65
        param.Model = s.getModelRedirect(c, "zhinao")        // @0xdf7815
    }
}
s.doProcessQuestionForEvaluate(c, *param, s, streamId)       // @0xdf7360（audit=false 直入）/@0xdf7951 后（audit 通过）
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 审计门 | 0xdf71ce MOV R9,[RSI+0xc0]；0xdf71d5 MOVZX ECX,[R9]；0xdf71d9 CALL contentAuditEnabledForContext(0xdf5440)；TEST AL JZ→直通 |
| 角色映射 | key "USER"(4)@0x10ea54f→val "user"(4)@0x10ea553；key "BOT"(3)@0x10e994c→val "system"(6)@0x10f2512 |
| reject SSE | FinishReason "content_filter"(14B)@0xdf76e1 LEA 0x10fbd8b；Publish @0xdf77b9 |
| safe_model | "zhinao"(6B)@0xdf7809 LEA 0x10f2950；getModelRedirect |
| 错误三键 | 0xdf789e/0xdf78d5/0xdf791f LEA status(6)/http_code(9)/reply_rst(9) |
| defer 记账 | 入口 0xdf71c6 MOV byte [RSP+0xff],1；出口置 0 后 CALL 0xe2aa40 ×3（0xdf736d/0xdf77c6/0xdf79c3） |

## 证据分级
E1 常量全解；E2 asm/伪代码逐坐标；E3 DB 边（入边 0=goroutine；出边 45 直呼含 processSensitiveQuestionNew/GetRandomSensitiveAnswerReply/doProcessQuestionForEvaluate）；E5 三方一致。

## 未决问题（置信声明）
1. contentAuditEnabledForContext 内部（0xdf5440，未在 D 组范围；契约：读取上下文/开关布尔与传入 *ContentFilter 合议）→ 契约 A；内部 C。
2. param+0xc0 字段名（ContentFilter per Ghidra DWARF 变量恢复；偏移 asm A，字段名 C）。
