// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# doProcessWebSearchAndRetrieval（WSR 组合编排）
（`app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval`，源位 middle_process_web_search_and_retrieval.go:40；entry 0xe9d4a0，指令数 533，body 排他端 0xe9df85，body 2789B）

## 身份/边界
签名 (m, c) (httpCode, errCode int, reason string)；caller ProcessWebSearchAndRetrieval.func1 @0xe9d460 区（rel32 ✓）；下游 updateParamByRetrieval 0xe8f760（C 组，跨批 ✓）、updateParamByWebSearch 0xe93500（本组 ✓）、intid.IsRetrievalEmptyBool、util.ContextIsNil、log.Error、json.Marshal/Unmarshal。

## 语义（伪源码 E2/E5）
```go
func (m *middleware) doProcessWebSearchAndRetrieval(c core.Context) (int, int, string) {
    bodyBytes, _ := io.ReadAll(c.Request().Body)             // 三次 c.Request（slot37）+两次 NopCloser 重置，同单族
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))
    reply := new(CompletionsParam)
    if err := c.ShouldBindJSON(reply); err != nil {          // slot50
        log.Error(c, err.Error(), c.Mid())
        return 400, 1001, "请检查参数类型和必传参数"
    }
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))    // 重置原始字节
    replyWebSearch := new(CompletionsParam); replyRetrieval := new(CompletionsParam)
    errWebSearch, errRetrieval := new(error), new(error)
    errCodeWebSearch, errCodeRetrieval := new(int), new(int)
    chSearch := make(chan bool,1); chRetrieveHit := make(chan bool,1); chRetrieve := make(chan bool,1)
    go func1{reply,replyWebSearch,errWebSearch,errCodeWebSearch,m,c,chSearch}()    // webSearch 路
    go func2{reply,replyRetrieval,errRetrieval,errCodeRetrieval,m,c,chRetrieveHit,chRetrieve}()  // retrieval 路
    select {
    case <-chRetrieve:      // case0（asm scase0@0xe9dbcc/dc）：retrieval 空 → 再收 chSearch【勘误 S-20261214-001】
    case <-chRetrieveHit:   // case1（scase1）：retrieval 命中 → 不等 webSearch（读 *errWebSearch/*replyWebSearch 竞争面）
    }
    err, errCode := *errWebSearch, *errCodeWebSearch
    if *errRetrieval != nil { err, errCode = *errRetrieval, *errCodeRetrieval }   // retrieval 错误优先
    if err != nil {
        if errCode ∈ {10104,10105,10116,10117,10118,10119,10153,10154} { return 400, 1001, codeText[errCode] }
        return 500, errCode, codeText[errCode]
    }
    if intid.IsRetrievalEmptyBool(c) { reply.Model = replyWebSearch.Model; copy }   // retrieval 空→用 webSearch 结果
    else                             { reply.Model = replyRetrieval.Model; copy }
    body, _ := json.Marshal(reply)
    c.Request().Body = io.NopCloser(bytes.NewBuffer(body))
    return 200, 0, ""
}
```

## 与单族组合逻辑对照（lead 指定项）
1. 前置（读体→重置→绑定→错误三元组）与 doProcessWebSearch/doProcessRetrieval **完全同构**（同 36B 错误串、同 [2]any log、同 ShouldBindJSON 槽位）。
2. 单族内联调用 updateParamByXxx；WSR **JSON 往返深拷贝**（Marshal→Unmarshal）出两份独立 reply，两 goroutine 各跑一条 updateParamByXxx——技术间互不污染。
3. 结果合并唯一输出 Model 字段（duffcopy 仅 Model 槽），其余字段保持原 reply——即两技术仅允许改写"检索上下文承载字段"。
4. 400 码表 8 项（单族 webSearch 5 项 + 10118/10153/10154——10153/10154 为 retrieval 侧错误码）。

## 发现（P2 级，需动态验证）
case1（chRetrieve，retrieval 空）路径**不等待** chSearch 即读 *errWebSearch/*errCodeWebSearch/replyWebSearch.Model（asm 0xe9dc08 TEST RAX,JNZ 跳过 chanrecv；0xe9dc16-0xe9dc3c 读三槽）——与 func1 goroutine 构成数据竞争（Go 内存模型下未同步跨 goroutine 读写）。实际影响受时序影响（retrieval 空时 webSearch 大概率未完成）——登记 ISSUE 建议（本组不写 tracking/，由 registrar/主会话决定）。

## 证据
E2 533 指令全坐标；E3 DB caller 0xe9d140×1、callee 两 updateParamByXxx（跨文件）；E5。置信 A（编排）/B（竞态实际影响）。

【勘误 S-20261214-001（R5AA 波2 复核）】上段 select case0/case1 方向原记颠倒——asm 直证 scase0=chRetrieve（检索空）→再收 chSearch；scase1=chRetrieveHit（命中）→不等 webSearch（读 *errWebSearch/*replyWebSearch 存在跨程竞争，asm 保真）。func2 发送极性：Empty==true→chRetrieve@[0x300]（0xe9e33d）、false→chRetrieveHit@[0x2f8]（0xe9e353）。
