// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# GetSkillCategoryWithRagModeration（RAG+LLM 竞速）
（`app/internal/router/middleware.(*middleware).GetSkillCategoryWithRagModeration`，源位 middle_process_web_search.go:498；entry 0xe98f80，指令数 158，body 排他端 0xe992ee，body 878B）

## 身份/边界
签名 (m, c, param) string；无直接 CALL 入边（接口分发，同族 DATA 引用）；下游 GetSkillCategoryByRagModeration 0xe99ca0（直呼 rel32 ✓）、go func1（newproc）、sync.WaitGroup.Add/Wait、util.ContextIsNil、c.Set。

## 语义（伪源码 E2/E5）
```go
func (m *middleware) GetSkillCategoryWithRagModeration(c core.Context, param CompletionsParam) string {
    paramCopy := param                                   // 336B 堆拷
    category := new(string)                              // *string 共享槽
    wg := new(sync.WaitGroup); wg.Add(1)
    go func() {                                          // func1 0xe99300
        defer wg.Done()                                  // func1.2 0xe99460
        *category = m.GetSkillCategoryResult(c, paramCopy)
    }()
    rag := m.GetSkillCategoryByRagModeration(c, paramCopy)   // 同步 RAG 路
    if rag != "" {
        if !util.ContextIsNil(c) { c.Set("web_search_auto_intent_category", rag) }   // convTstring+Set(0x111232d,31B)
        return rag
    }
    wg.Wait()                                            // RAG 未命中→等 LLM 路
    if *category != "" {
        if !util.ContextIsNil(c) { c.Set("web_search_auto_intent_category", *category) }
        return *category
    }
    return ""
}
```
竞速语义：RAG 同步优先（命中即用、LLM 结果作废）；RAG 空→等 LLM。func1 内 LLM 失败→*category=""→Wait 后返回 ""。

## 未决
接口分发调用方同族 E1 跟进。

## 证据
E2 158 指令全坐标；E3 DB：callee 0xe99ca0×1/0xe99300 经 funcval（无直呼边）；置信 A。
