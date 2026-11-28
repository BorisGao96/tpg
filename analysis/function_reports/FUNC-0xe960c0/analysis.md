// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# updateParamByWebSearch.func2（action 解析 goroutine）
（`app/internal/router/middleware.(*middleware).updateParamByWebSearch.func2`，源位 middle_process_web_search.go:158；entry 0xe960c0，指令数 69，body 排他端 0xe961e5，body 293B；master 槽位口径见 metadata，两口径并存）

## 身份/边界
funcval{0xe960c0, cfg, action, chIntent, chIntentSearch}（newproc 0xe93dc4）；源位 :158；caller 无直呼（funcval）；下游 chansend1、func2.1（defer，直呼 ✓）。

## 语义（伪源码 E2/E5）
```go
func() {
    if webSearchCfg.SearchMode == "always" || webSearchCfg.SearchMode == "" { *action = "search" }   // 0x61776c61 0x7379 / len==0
    else if webSearchCfg.SearchMode == "none" { *action = "llm" }                                     // 0x656e6f6e
    if *action == "llm" { chIntent <- struct{}{} } else { chIntentSearch <- struct{}{} }              // chansend1 0x40a4e0（两分支 @0xe961a0/@0xe961b1 均 CALL 0x40a4e0；本函数无 makechan 0x40a300——chan 由父级 funcval 捕获传入）
    defer func2.1()                                                                                   // 共享 recover 模板（直呼 0xea12c0 ✓）
}
```
（实际 chansend 值为 runtime.gcbits. 零对象——chan bool 发信号。）
注意 SearchMode 值域 {"", "always", "none", "auto", "original_search_prioritize"}：func2 里 "auto"/"original_search_prioritize" 落 else 分支→action 保持零值（""）→chansend(chIntentSearch)——**与主流程 S3 的语义衔接（auto 已在 S3 被要求白名单模型并改写，original_search_prioritize 同）**，action!=""search" 时 S6 门会早退；即 auto/prioritize 配置实际上也走 search 主链——asm 顺序：func2 else 分支发 chIntentSearch，主 select case1 放行后 *action 判定……（此处 *action 为 ""，S6 早退）→ **推断**：SearchMode auto/prioritize 时 action 既非 search 也非 llm，主流程 S6 直接早退（置信 B，冷路寄存器路径，需动态验证确认 auto 是否另有赋值点——S3 曾把 SearchMode 改写为 "auto" 而非 action）。

## 证据
E2 69 指令全坐标；E3 newproc funcval；置信 A（action 值域衔接细节置信 B 已声明）。
