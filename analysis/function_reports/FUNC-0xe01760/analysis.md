// analysis.md — P06-B13 组 D 语义分析（人工分析，非工具输出）
# FUNC-0xe01760 — `doProcessSensitiveInputRejectNotStream`（敏感输入拒绝·非流式）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (s *service) doProcessSensitiveInputRejectNotStream(c core.Context, param CompletionsParam, rstContent string) (json.RawMessage, error, int)` |
| 源位 | service_completions.go:1179（DWARF） |
| 指令数 | 268（entry 0xe01760，body_end(excl) 0xe01d95，body 1589B；master 槽位 1600B，两口径并存） |
| DB 直呼入边 | doProcessQuestionNotStream ×1 |

## 语义（asm+伪代码一致，E5）
```go
s.getCompletionTokens()
// getTraceFieldDataInt ×3：completion_tokens/prompt_tokens/total_tokens
// intid：ParamMessageOuterString ×3（json.Valid 门→inputMessage RawMessage）、
//        ResponseDatasetsInfoString ×2（datasets RawMessage）、
//        CreatedInt/RequestIdString/RequestModelString/PromptTokensInt/PromptCacheHitTokensInt
res := json.Marshal(OpenaiNotStreamResponse{
    Id, Model, Created, Choices[0].Message{Role: "assistant"(9B), Content: rstContent 整答},
    Usage{...}, InputMessage, Datasets})       // 无随机延迟、无 Publish（与流式差异）
if !util.ContextIsNil(c) {
    c.Set("status", "0"); c.Set("reply_rst", rstContent)   // 无 http_res
    log.NewLogger(c).Info(s.getCompletionTraceLogData(s))
}
return res, nil, 0
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| token 追踪 | 0xe01940/0xe01969/0xe01992 getTraceFieldDataInt（completion_tokens/prompt_tokens/total_tokens） |
| assistant | 0xe01a81 LEA 0x10f6ffe（"assistant" 9B，与后继常量连排） |
| 二键 | 0xe01c39/0xe01c7d LEA status/reply_rst；Set @0xe01c57/0xe01c9b |
| 无延迟 | math/rand 0 命中、time.Sleep 0 命中（digest 全量核过） |

## 证据分级
E1 常量全解；E2 asm/伪代码逐坐标；E3 DB 边（←doProcessQuestionNotStream DIRECT）；E5 三方一致。
