// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# doProcessWebSearchAndRetrieval.func2（retrieval goroutine）
（`app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval.func2`，源位 middle_process_web_search_and_retrieval.go:73；entry 0xe9dfa0，指令数 169，body 排他端 0xe9e398，body 1016B）

## 身份/边界
funcval{0xe9dfa0, reply, replyRetrieval, errRetrieval, errCodeRetrieval, m, c, chRetrieveHit, chRetrieve}；源位 :73；下游 updateParamByRetrieval 0xe8f760（跨批）、util.ContextIsNil、c.Set、intid.IsRetrievalEmptyBool、chansend、func2.1 recover defer（直呼 0xea0f60 ✓）。

## 语义（伪源码 E2/E5）
```go
func() {
    defer func2.1()                                          // recover 模板
    t0 := time.Now()
    replyTmp := *reply                                       // **JSON 往返深拷贝**：Marshal(reply)→Unmarshal(&replyRetrieval)
    replyRetrieval = &unmarshal(marshal(reply))
    if retrieval 管道前置（QuerySplit 等 C 组契约） {
        *replyRetrieval, *errRetrieval, *errCodeRetrieval = m.updateParamByRetrieval(c, *replyRetrieval)
    }
    if !util.ContextIsNil(c) { c.Set("process_retrieval_cost"(22B@0x1105d5c), ms) }
    if intid.IsRetrievalEmptyBool(c) { chRetrieve <- struct{}{} } else { chRetrieveHit <- struct{}{} }
}
```
（深拷贝动机：replyRetrieval 与 replyWebSearch 各自独立改写，避免共享底层 map/slice。）

## 证据
E2 169 指令全坐标；E3 DB callee 0xea0f60×1；置信 A。
