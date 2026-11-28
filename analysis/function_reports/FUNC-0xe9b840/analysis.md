// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# GetIntentResultNew.func1（样本采集 goroutine）
（`app/internal/router/middleware.(*middleware).GetIntentResultNew.func1`，源位 middle_process_web_search.go:717；entry 0xe9b840，指令数 94，body 排他端 0xe9ba4b，body 523B）

## 身份/边界
funcval{0xe9b840, history string, val string, contentMsgArr []string, m, c}（newproc@0xe9ae60）；源位 :717；下游 datasets.BatchInsert（m.datasets 接口，槽位 [itab+0x?]，BatchInsertResponse 多值返回）、func1.1 recover defer（直呼 0xea1080 ✓）。

## 语义（伪源码 E2/E5）
```go
func() {
    defer func() { if r := recover(); r != nil { zap.S().Error("panic recover. err:", r, string(debug.Stack())) } }()
    datasetId := "be59e408-e5ae-4e5b-b3f2-ca952984099e"        // 36B@0x1119ab4（默认=单轮库）
    if len(contentMsgArr) > 1 { datasetId = "952aa6a8-b24d-48c8-b35f-423a60111131" }  // 36B@0x1119ad8（多轮库）
    documentId := "640cb3fd-f29c-459f-8d98-a3aad72c85fa"        // 36B@0x1119a90（写死）
    expire := time.Now().Add(0x9356907420000).Format("2006-01-02T15:04:05")   // 0x9356907420000ns=2,629,800s≈30.4 天
    params := datasets_entity.BatchInsertParam{ DatasetId: datasetId, DocumentId: documentId,
        Segments: [1]BatchInsertParamSegments{ {Content: history, <Label>: val, <Expire>: expire} } }  // 段构造 3+3 字段装配（asm 0xe9ae08-0xe9ae60）
    m.datasets.BatchInsert(c, params)                          // 结果忽略（mVar6 多值不消费）
}
```

## 语义
意图分类样本回流：把（历史, LLM 意图输出）写入 datasets 知识库（单/多轮两个固定 dataset），带 30 天过期时间戳——闭环训练数据采集。goroutine 化（不阻塞主链）；失败仅 recover 日志。

## 未决
BatchInsertParam/Segments 字段名（DWARF 类型名已恢复 datasets_entity.BatchInsertParam/.Segments，字段级偏移实证、命名推断置信 B）；BatchInsert 接口槽位号（itab 偏移待 E1）。

## 证据
E2 94 指令全坐标；E3 callee 0xea1080×1；三个固定 UUID + 30 天常量字面实读；置信 A。
