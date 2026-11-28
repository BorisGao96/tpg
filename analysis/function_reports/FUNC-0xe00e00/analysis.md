// analysis.md — P06-B13 组 D 语义分析（人工分析，非工具输出）
# FUNC-0xe00e00 — `doProcessSensitiveInputReject`（敏感输入拒绝·流式）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (s *service) doProcessSensitiveInputReject(c core.Context, streamId string, param CompletionsParam, rstContent string)` |
| 源位 | service_completions.go:1115（DWARF） |
| 指令数 | 404（entry 0xe00e00，body_end(excl) 0xe01754，body 2388B；master 槽位 2400B，两口径并存） |
| DB 直呼入边 | doProcessQuestionStream ×1 |

## 语义（伪源码重建；asm+伪代码一致，E5）
```go
s.getCompletionTokens()
time.Sleep(rand.Intn(2000) ms)                                // 伪思考延迟 0-2s
if rstContent != "" {
    runes := []rune(rstContent); total := countrunes(rstContent)
    model := intid.RequestModelString(c); created := intid.CreatedInt(c); id := intid.RequestIdString(c)
    usage := Usage{PromptTokens, CompletionTokens, TotalTokens=prompt+comp, Hit, Miss=prompt-hit}   // 上下文 intid 取值
    if total-1 == <尾判> {                                     // usage 富化：ParamMessageOuterString(json.Valid 门)+ResponseDatasetsInfoString
        usage = <按上下文重建>
    }
    resp := OpenaiResponse{Model, Id, Created, Usage,
             Choices: []OpenaiResponseChoices{{Delta: {Content: rstContent 整答}, FinishReason: "content_filter"(14B)}}}
    replyJson := json.Marshal(resp)
    s.es.Publish(streamId, &sse.Event{Data: replyJson})         // @0xe014e6：单事件整答下发
    httpRes := string(replyJson)
    time.Sleep(rand.Intn(100) ms)
}
if !util.ContextIsNil(c) {
    c.Set("status", "0"); c.Set("reply_rst", rstContent); c.Set("http_res", httpRes)
    log.NewLogger(c).Info(s.getCompletionTraceLogData(s))
}
time.Sleep(rand.Intn(100) ms)                                  // 收尾伪延迟
```

## 处置矩阵（D 组四处置函数对照）
| 处置函数 | 触发链 | SSE 行为 | FinishReason | Set 键 |
|---|---|---|---|---|
| 本函数 | hitAction=="reject"→doProcessQuestionStream | 单事件整答 | content_filter | status/reply_rst/http_res |
| 0xe01760 | 同上 NotStream | —（Marshal 返回） | —（NotStream 型无该字段引用） | status/reply_rst |
| 0xdffe60 | white_answer→doProcessQuestionStream | 逐 rune N 事件 | 无 | status/reply_rst/http_res |
| 0xe007a0 | white_answer NotStream | — | — | status/reply_rst |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 延迟 | 0xe00e75/0xe01522/0xe016c0 rand.Intn（2000/100/100） |
| usage 富化 | 0xe011ef/0xe01212/0xe0124b ParamMessageOuterString；0xe0122a json.Valid；0xe01280/0xe012a2 ResponseDatasetsInfoString |
| content_filter | 0xe0113e LEA 0x10fbd8b(14B) |
| Publish | 0xe014e6 |
| 三键 | 0xe01594/0xe015d8/0xe01619 LEA status/reply_rst/http_res |

## 证据分级
E1 常量全解；E2 asm/伪代码逐坐标；E3 DB 边（←doProcessQuestionStream DIRECT）；E5 三方一致。

## 未决问题（置信声明）
1. rand 延迟的业务动机（拟真 LLM 时序/防自动化探测）→ asm 事实 A；意图 B，留 P10 行为对照。
