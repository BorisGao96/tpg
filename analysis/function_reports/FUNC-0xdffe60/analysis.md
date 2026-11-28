// analysis.md — P06-B13 组 D 语义分析（人工分析，非工具输出）
# FUNC-0xdffe60 — `chat_service.(*service).doProcessWhiteAnswer`（白名单答·流式透传）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (s *service) doProcessWhiteAnswer(c core.Context, streamId string, param CompletionsParam, rstContent string)` |
| 源位 | service_completions.go:1013（DWARF） |
| 指令数 | 396（entry 0xdffe60，body_end(excl) 0xe00788，body 2344B；master 槽位 2368B，两口径并存） |
| DB 直呼入边 | doProcessQuestionStream ×1（调用点属 doProcessQuestionStream 函数域，B13-C）；NotStream 变体由 doProcessQuestionNotStream 调 |

## 语义（伪源码重建；asm+伪代码一致，E5）
```go
func (s *service) doProcessWhiteAnswer(c, streamId, param, rstContent string) {
    s.getCompletionTokens()
    time.Sleep(time.Duration(rand.Intn(6000)) * time.Millisecond)    // 起始伪延迟 0-6s
    runes := []rune(rstContent)
    for _, r := range runes {                                        // 逐 rune 逐事件
        model := intid.RequestModelString(c)
        prompt := intid.PromptTokensInt(c); comp := intid.CompletionTokensInt(c)
        hit := intid.PromptCacheHitTokensInt(c)
        id := intid.RequestIdString(c); created := intid.CreatedInt(c)
        usage := OpenaiNotStreamResponseUsage{PromptTokens: prompt, CompletionTokens: comp,
                     TotalTokens: prompt+comp, PromptCacheHitTokens: hit, PromptCacheMissTokens: prompt-hit}
        if i == len(runes)-1 {                                       // 末字符：usage 从上下文富化
            inputMessage := intid.ParamMessageOuterString(c)          // json.Valid 门
            datasets := intid.ResponseDatasetsInfoString(c)
            usage = <按上下文 token 值重建>
        }
        resp := OpenaiResponse{Model: model, Id/Created..., Choices: []OpenaiResponseChoices{{Delta: {Content: string(r)}}, Usage: usage}}
        replyJson := json.Marshal(resp)
        s.es.Publish(streamId, &sse.Event{Data: replyJson})           // @0xdfff4b
        time.Sleep(time.Duration(rand.Intn(100)) * time.Millisecond)  // 逐字 0-100ms 模拟打字
    }
    if !util.ContextIsNil(c) {
        c.Set("status", "0")                                          // 0xe005c8 LEA status(6)
        c.Set("reply_rst", rstContent)                                // 0xe0060c LEA reply_rst(9)
        c.Set("http_res", string(replyJson 末事件))                    // 0xe0064d LEA http_res(8)
        log.NewLogger(c).Info(s.getCompletionTraceLogData(s))
    }
    time.Sleep(time.Duration(rand.Intn(100)) * time.Millisecond)
}
```

## 与敏感拒绝处置（0xe00e00）的判别差异
| 维度 | doProcessWhiteAnswer（本函数） | doProcessSensitiveInputReject |
|---|---|---|
| 粒度 | 逐 rune 逐 SSE 事件（模拟 LLM 打字） | 单事件整答 |
| 起始延迟 | rand 0-6s | rand 0-2s |
| FinishReason | 无 content_filter 常量（choices 不带该字段常量引用） | "content_filter"(14B) |
| http_res | 有 | 有 |
| 语义 | 白名单答**透传**（内容原样逐字播出） | 拒绝信封（随机敏感答一次性下发） |

## 与 B12-C retrieval 白名单答对照
B12-C getRetrievalResult 的 c.Set("retrieval_white_answer") 为检索域白名单（intid.RetrievalWhiteAnswer 读键关系仍为跨批开放问题）；本函数白名单答来自敏感系统 hitAction=="white_answer" 链（QuestionNew→processSensitiveInput Swap("3-1")→doProcessQuestionStream→本函数），rstContent 即 QuestionNew 返回的白名单答内容。两条"白名单"通路不同域、不同键。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 逐字循环 | 0xdfff00 stringtoslicerune；循环体 0xdffe??-0xdfff60（convTstring(intstring(rune)) 单字符 Content） |
| Publish | 0xdfff4b sse.(*Server).Publish |
| 上下文富化 | 0xe0000d ParamMessageOuterString；0xe002e5 json.Valid；0xe00280 countrunes |
| 三键 | 0xe005c8/0xe0060c/0xe0064d LEA status/reply_rst/http_res |
| 延迟 | rand.Intn(6000) 起始；逐字 rand.Intn(100) |

## 证据分级
E1 常量全解；E2 asm/伪代码逐坐标；E3 DB 边（←doProcessQuestionStream DIRECT）；E5 三方一致。

## 未决问题（置信声明）
1. 末字符 usage 富化的上下文 intid 键完整清单（ParamMessageOuterString/ResponseDatasetsInfoString 的键名属 intid 批次）→ asm 调用事实 A；键名 C。
