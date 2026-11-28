// analysis.md — P06-B13 组 D 语义分析（人工分析，非工具输出）
# FUNC-0xe007a0 — `doProcessWhiteAnswerNotStream`（白名单答·非流式）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (s *service) doProcessWhiteAnswerNotStream(c core.Context, param CompletionsParam, rstContent string) (json.RawMessage, error, int)` |
| 源位 | service_completions.go:1072（DWARF） |
| 指令数 | 271（entry 0xe007a0，body_end(excl) 0xe00dec，body 1612B；master 槽位 1632B，两口径并存） |
| DB 直呼入边 | doProcessQuestionNotStream ×1 |

## 语义（asm+伪代码一致，E5）
```go
s.getCompletionTokens()
time.Sleep(rand.Intn(6000) ms)                          // 单次起始伪延迟（无逐字循环）
// getTraceFieldDataInt ×3：completion_tokens/prompt_tokens/total_tokens
// intid：ParamMessageOuterString ×3（json.Valid 门）、ResponseDatasetsInfoString ×2、
//        CreatedInt/RequestIdString/RequestModelString/PromptTokensInt/PromptCacheHitTokensInt
res := json.Marshal(OpenaiNotStreamResponse{Id, Model, Created, Choices[0].Message.Content = rstContent 整答, Usage})
if !util.ContextIsNil(c) {
    c.Set("status", "0"); c.Set("reply_rst", rstContent)      // 无 http_res（与流式差异）
    log.NewLogger(c).Info(s.getCompletionTraceLogData(s))
}
return res, nil, 0
```

## 流式/非流式变体差异（与 0xdffe60 对照）
| 维度 | NotStream（本函数） | Stream（0xdffe60） |
|---|---|---|
| 返回 | (replyJson, nil, 0) 信封 | 无返回（SSE 事件流） |
| Publish | 无 | 逐 rune |
| Set 键 | status/reply_rst（2 键） | status/reply_rst/http_res（3 键） |
| 延迟 | 单次 rand 0-6s | 起始 0-6s + 逐字 0-100ms |
| rand.Intn | ×1 | 起始 ×1 + 逐字 ×N |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 延迟 | 0xe0080b rand.Intn；0xe00843 time.Sleep |
| token 追踪 | 0xe009a1/0xe009d5/0xe009fe LEA completion_tokens/prompt_tokens/total_tokens |
| 二键 | 0xe00c8d/0xe00cd4 LEA status/reply_rst；Set @0xe00cab/0xe00cf2 |

## 证据分级
E1 常量全解；E2 asm/伪代码逐坐标；E3 DB 边（←doProcessQuestionNotStream DIRECT）；E5 三方一致。
