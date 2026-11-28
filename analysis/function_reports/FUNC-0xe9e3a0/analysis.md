// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# doProcessWebSearchAndRetrieval.func1（webSearch goroutine）
（`app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval.func1`，源位 middle_process_web_search_and_retrieval.go:58；entry 0xe9e3a0，指令数 158，body 排他端 0xe9e74a，body 938B）

## 身份/边界
funcval{0xe9e3a0, reply, replyWebSearch, errWebSearch, errCodeWebSearch, m, c, chSearch}；源位 :58；下游 updateParamByWebSearch 0xe93500（本组核心，rel32 ✓）、util.ContextIsNil、c.Set、chansend、func1.1 recover defer（直呼 0xea0e40 ✓）。

## 语义（伪源码 E2/E5）
```go
func() {
    defer func1.1()                                          // recover 模板
    t0 := time.Now()
    replyWebSearch = &unmarshal(marshal(*reply))             // JSON 往返深拷贝（同 func2）
    *replyWebSearch, *errWebSearch, *errCodeWebSearch = m.updateParamByWebSearch(c, *replyWebSearch)
    if !util.ContextIsNil(c) { c.Set("process_web_search_cost"(23B@0x1107317), ms) }
    chSearch <- struct{}{}
}
```
与 func2 骨架逐段同构（158 vs 169 指令），差异：目标管线（webSearch/retrieval）、Set 键、信道数（1/2）与 IsRetrievalEmptyBool 分流。

## 证据
E2 158 指令全坐标；E3 DB callee 0xea0e40×1、caller 无直呼（funcval）；置信 A。
