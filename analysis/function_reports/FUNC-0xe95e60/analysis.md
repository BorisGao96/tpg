// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# updateParamByWebSearch.func3（检索词 goroutine）
（`app/internal/router/middleware.(*middleware).updateParamByWebSearch.func3`，源位 middle_process_web_search.go:176；entry 0xe95e60，指令数 105，body 排他端 0xe960ab，body 587B；master 槽位口径见 metadata，两口径并存）

## 身份/边界
funcval{0xe95e60, cfg, searchKeywords, m, c, query, param, chSplit}（newproc 0xe93ec9）；源位 :176；下游 GetSearchKeywordsResult 0xe9ba60、util.ContextIsNil、c.Set、chansend、func3.1 defer（直呼 ✓）。

## 语义（伪源码 E2/E5）
```go
func() {
    t0 := time.Now()
    if webSearchCfg.QuerySplit == nil || *webSearchCfg.QuerySplit != false {   // 解引用 bool 指针
        paramCopy := *param                                                    // CompletionsParam 336B 全字段 duffcopy（字段序见主函数报告）
        *searchKeywords = m.GetSearchKeywordsResult(c, query, paramCopy)
    }
    if !util.ContextIsNil(c) { c.Set("process_web_search_split_word_cost"(34B@0x1116cb2), ms) }   // time.Since ms convT64；key 表明语义为拆词计时
    chSplit <- struct{}{}
    defer func3.1()
}
```

## 证据
E2 105 指令全坐标（336B 字段序即本函数 duffcopy 逐字段恢复——CompletionsParam 布局的直接证据源）；E3 DB 直呼 0xea13e0 func3.1 ✓。置信 A。
