// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# GetIntentResultNew（意图分类核心·新版）
（`app/internal/router/middleware.(*middleware).GetIntentResultNew`，源位 middle_process_web_search.go:624；entry 0xe9a2c0，指令数 1060，body 排他端 0xe9b826，body 5478B）

## New-vs-Old 对照表（GetIntentResultNew vs GetIntentResult，逐项 asm 实证）
| 维度 | 旧版 GetIntentResult (0xe968e0) | 新版 GetIntentResultNew (0xe9a2c0) |
|---|---|---|
| LLM 模型 | 360gpt-turbo-intent (19B@0x1101f87) | **360gpt-turbo-intent-240823** (26B@0x110b299) |
| prompt 字面量 | "a556529166598537216" | "a610797043991969792" (@0x1101fad) |
| history 构建 | 仅 user→"human:" 前缀 | user "human:" + **system "\nsystem:"（0x10f56b7,8B concatstring3）+ assistant 线索（"assistan" qword 比较链）**；**7000 rune 门控**：len>1 消息时 countrunes(history)>0x1b58 → 门控分支（0xe9a6e7） |
| 响应结构 | {意图识别, 类别} | **{意图识别}**（无类别） |
| 命中判定 | Intent=="{搜索}" 严格比较 | **val 形如 "<intent>RAG:<conf>"：Split("RAG:") len==2→ParseFloat→conf≥0.6**(0x1af0f08, UCOMISD JNC@0xe9ae73)→search |
| Set 行为 | 调用前预置 "语言模型"；命中改写 "搜索"+Set(category) | 命中 Set("web_search_auto_intent","搜索"(箱 0x1af1bb0))@0xe9aedc；无 category、无预置 |
| 返回 | (search/llm, Category) | "search"/"llm"（单值） |
| 样本回流 | 无 | **任何成功解析即 go func1**：datasets.BatchInsert 灌样本（datasetId 按 len(contentMsgArr)>1 分库） |
| goroutine | 无 | func1(0xe9b840)+func1.1 recover |
| MaxTokens | 512 | 512 |
共同：同骨架（history→PromptJsonStruct→[user]→RequestModelParam→llmModelApi.GetResult→OpenaiNotStreamResponse→Content 抽取）；同 4 键 log.Error 族（map err 变体 "unmarshal llm model response map err res : " 带尾空格，箱 0x1af1ba0）。

## 调用形态
无直接 CALL 入边（DATA 0x10d6fc0/fc4 + itab 区 0x1fa76f0——接口分发，同族）。

## 解析细节（坐标）
- content 抽取（string/[]interface 同前）→rstMap.Intent；valArr=genSplit(val,"RAG:")；conf=ParseFloat(valArr[1],0x40)；
- newproc func1@0xe9ae60（在 conf 判定**之前**：解析+拆分成功即采集，低置信样本也入库）；
- conf≥0.6→ContextIsNil 守卫→Set(key 22B, "搜索")→return "search"（0x10f253c,6B）；否则 return "llm"(0x10e9964,3B)；
- Unmarshal map err 路：log.Error(c,"unmarshal llm model response map err res : ",string(res))→"llm"。

## 未决
1. 7000 rune 门控的确切分支语义（门内为截断还是跳过 LLM——asm 门控位 SIL 进入历史拼接循环选择，置信 B）；2. assistant 前缀字面量（qword 比较链，完整字符串未拼出，置信 B）；3. 接口分发调用方 E1 跟进；4. PromptJsonStruct.9/RequestModelParam.10 字段名（匿名类型 DWARF 未解码，置信 C）。

## 证据
E2 1060 指令全坐标；E5；置信 A（对照表各项）/B（未决 1、2）。

【勘误 S-20261214-002（波5 7847574 披露，本轮 ELF 程序化直读复核）】map err 键串两盒混同勘误：本函数键盒 0x1af1ba0 ELF 直读="unmarshal llm model response map err res:"（冒号前无空格、无尾空格）；上段带尾空格的 "unmarshal llm model response map err res : " 实为 GSKR（FUNC-0xe9ba60）键盒 0x1af1c20 直读（其同族 err 键盒 0x1af1c10="unmarshal llm model response err res : "）——报告面行 18/27 的串与盒号系跨函数混同，以本注记为准。
