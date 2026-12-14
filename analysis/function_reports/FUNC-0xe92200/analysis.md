// analysis.md — P06-B12 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe92200 — `middleware.(*middleware).getRetrievalResult`（知识库检索取数）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (m *middleware) getRetrievalResult(c gin-core.Context, query string, retrievalCfg *openai_model_entity.RetrievalStruct, rstLen int) string` |
| 源位 | middle_process_retrieval.go:223（DWARF） |
| 指令数 | 403（entry 0xe92200，body_end(excl) 0xe92ae5，body 2277B；master 槽位 2304B，两口径并存） |
| 调用方 | updateParamByRetrieval @0xe906ed（同步、单点，rel32 自证 ✓） |

## 语义（伪源码重建；asm+伪代码一致）
```go
func (m *middleware) getRetrievalResult(c core.Context, query string, cfg *RetrievalStruct, rstLen int) string {
    resp, err := m.datasets.Search(c, SearchParam{Query: query, …})     // m.datasets=m+0x78/+0x80；itab fun[2]@+0x28=Search @0xe92355→CALL 0xe92385；SearchResponse{Records []Record}
    if err != nil { return "" }                                          // 0xe92387 TEST RDI
    acc := ""; budget := rstLen
    var outers []SearchResponseRecordsOuter
    whiteAnswer := ""
    for i, rec := range resp.Records {
        s := "问题：" + query + "
答案：" + rec.Content     // concatstring4：9B@0x10f69a1 "问题："+10B@0x10f7cdc "
答案："
        if cfg.RerankMode=="interleave"（cfg+0x48/+0x50，len9 0x6e65767265746e69+'e'） && whiteAnswer=="" {
            whiteAnswer = rec.Content                       // 首条记录内容留作白答案候选
        }
        used := min(len([]rune(s)), budget)                 // rune 预算消耗（0xe926?? 切片+panicSliceAcap 守卫）
        budget -= used
        acc += s[:used] + "
###
"                          // 5B 分隔符；outers=append(outers, Outer{DatasetId: rec.DatasetId,…})（growslice）
    }
    if whiteAnswer != "" && !util.ContextIsNil(c) {
        c.Set("retrieval_white_answer"(22B), whiteAnswer)    // fun[43]（伪代码 [0xb] itab 调用）
    }
    if !util.ContextIsNil(c) {
        c.Set("datasets"(8B), string(json.Marshal(SearchResponseOuter{Records: outers,…})))   // 0xe9299a Marshal 0x521c60
    }
    if strings.HasSuffix(acc, "###
") { acc = acc[:len-4] } // 尾分隔符剥除（memequal "###\n" 4B）
    return acc
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Search 接口 | 0xe9234a MOV RDX,[m+0x78]；0xe92355 fun[2]@+0x28；0xe92385 CALL RDX；0xe92387 err 门 |
| 拼接常量 | 0x10f69a1（问题：）/0x10f7cdc（\n答案：）/\n###\n |
| interleave 白答案 | cfg+0x48/0x50 判定 + 首条捕获 + c.Set retrieval_white_answer |
| datasets 落盘 | 0xe9299a json.Marshal + Set("datasets") |
| 尾剥除 | memequal("###\n",4) + len-4 |

## 安全/资源关注点
- 外部知识库调用点（datasets.Search 实现=仓储层，跨批）：超时/规模边界在实现层；本层 rune 预算（rstLen）为唯一长度控制。隔离验证建议同 getUrlContent（mock Search，断言预算口径与拼装格式；禁真实内网知识库）。

## 未决问题（置信声明）
1. SearchParam 字段集与 SearchResponse.Records 元素结构命名 → datasets 仓储批/E1（偏移 A；命名 C）。
2. retrieval_white_answer 与 intid.RetrievalWhiteAnswer(c)（主核 S9）的键耦合：前者写、后者读？→ B5 GetKeyInfo 语义参照系外，键名同族但函数不同——跨批开放问题（写入事实 A；读写配对 C）。
3. 预算耗尽后是否继续迭代（后续记录截为 0 长仍 append outers）→ asm 形态 A；行为意图 P10。

## 证据分级
E1 常量原图解码；E2 asm/伪代码逐坐标；E3 DB 边（←0xe8f760 DIRECT）；E5 一致；接口槽位 fun[43]/fun[2] 引自 ART-P06-094。

【勘误 S-20261214-001（R5AA）】拼接串实参 b=RDI/RSI=rec.Segment.Content（0xe924a6 [RAX] 直载）、d=Answer——query 不在拼接串（仅入 SearchParam），报告面 "问题：+query+…" 记法勘误。
