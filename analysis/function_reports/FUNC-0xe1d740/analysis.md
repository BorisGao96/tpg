// analysis.md — P06-B13 组 D 语义分析（人工分析，非工具输出）
# FUNC-0xe1d740 — `isNeedSafeReview`（LLM 安全复审判定）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (s *service) isNeedSafeReview(c core.Context, replyRst string) bool` |
| 源位 | service_completions.go:3670（DWARF） |
| 指令数 | 418（entry 0xe1d740，body_end(excl) 0xe1df65，body 2085B；master 槽位 2112B，两口径并存） |
| DB 直呼入边 | getCompletionTraceLogData.func1 ×1（trace 日志协程消费） |

## 语义（伪源码重建；asm+伪代码一致，E5）
```go
func (s *service) isNeedSafeReview(c, replyRst string) bool {
    promptContent := PromptJsonStruct{PromptId: "a616649719694753792"(19B@0x110279e)}   // 预配置判别 prompt
    messages := []Message{{Role: "user", Content: string(json.Marshal(promptContent))}}
    qid := intid.AdmQidInt(c)
    params := RequestModelParam{Model: "360gpt-pro"(10B), MaxTokens: 0x200(512), ..., User: "user_"+itoa(qid), Messages: messages}
    paramJson, err := json.Marshal(params)
    if err != nil { log.Error(c, "is_need_safe_review_marshal_para", err.Error()); return false }
    respBytes, err := s.llmModelApi.GetResult(c, paramJson, ...)      // LLM 判别调用（itab 名解析）
    if err != nil { return false }                                    // 静默 fail-open
    var resp OpenaiNotStreamResponse
    if err := json.Unmarshal(respBytes, &resp); err != nil {
        log.Error(c, "unmarshal_llm_model_response_err", string(respBytes)); return false
    }
    if len(resp.Choices) == 0 { return false }
    content := flatten(resp.Choices[0].Message.Content)               // string 或 []interface{}(string/map 迭代) 拼接
    var rst struct{ Type string `json:"type"`; Safety string `json:"safety"`; Topic string `json:"topic"` }
    if err := json.Unmarshal([]byte(content), &rst); err != nil {
        log.Error(c, "unmarshal_llm_model_response_map", string(respBytes)); return false
    }
    return rst.Type == "Sensitive"(9B) && rst.Safety == "Dangers"(9B)
}
```

## 判定条件矩阵
| 条件 | 结果 |
|---|---|
| Marshal/LLM/Unmarshal(外层) 任一错误 | false（前两类打 log.Error，LLM 错误静默） |
| Choices 空 | false |
| content 解析错误 | false（log.Error "unmarshal_llm_model_response_map"） |
| Type=="Sensitive" 且 Safety=="Dangers" | **true** |
| 其余（Topic 任意；Safety 其他值） | false |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| prompt 常量 | 0xe1d7ab LEA 0x110279e（19B "a616649719694753792"）；PromptJsonStruct Marshal @0xe1d804 |
| 判别模型 | 0xe1d835 区 "360gpt-pro"（伪代码 :162 local_b0） |
| 双串判等 | 0xe1dcc3 区 "Sensitive"/"Dangers"（0x76697469736e6553/0x756f7265676e6144，伪代码 :337-343） |
| log 键 | 0x1af1ba0 区（"is_need_safe_review_marshal_para"/"unmarshal_llm_model_response_err"/"..._map" gostr 族） |
| "user_" 前缀 | 0xe1d95a LEA 0x10ef2b4(5B) + AdmQidInt FormatInt 拼接 |

## 证据分级
E1 常量全解（prompt_id/模型名/判别词对）；E2 asm/伪代码逐坐标；E3 DB 边（←getCompletionTraceLogData.func1）；E5 三方一致。

## 未决问题（置信声明）
1. replyRst 参数在本函数体内未被直接引用为判别输入（判别对象=固定 prompt 的模型应答；replyRst 疑经 llmModelApi.GetResult 间接载荷）→ asm 形态 A；数据流 P08/P10 核。
2. RequestModelParam 字段全集（DWARF 恢复部分）→ E1 专项（偏移 A；命名 C）。
