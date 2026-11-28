// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# GetIntentResultByRagModeration（意图 RAG 审核路）
（`app/internal/router/middleware.(*middleware).GetIntentResultByRagModeration`，源位 middle_process_web_search.go:530；entry 0xe994c0，指令数 370，body 排他端 0xe99c92，body 2002B）

## 五核心契约表（对照行；详细坐标见各报告）
| 函数 | 模型 | MaxTokens | PromptJsonStruct 首字段(19B 字面量) | 响应解析结构 | Set 键 | 返回 |
|---|---|---|---|---|---|---|
| GetIntentResult | 360gpt-turbo-intent(19B) | 512(0x200) | "a556529166598537216" | {意图识别,类别} | web_search_auto_intent / …_category | (search/llm, 类别) |
| GetSkillCategoryResult | 360gpt-turbo-intent-240823(26B) | 512 | "a610797392333111296" | {类别} | web_search_auto_intent_category | 类别 / "" |
| GetIntentResultNew | 360gpt-turbo-intent-240823 | 512 | "a610797043991969792" | {意图识别} | web_search_auto_intent(值=搜索) | search/llm |
| GetIntentResultByRagModeration | —（datasets.Search） | — | — | {意图识别}（读 Segment.Answer） | —（无 Set） | search/llm/"" |
| GetSkillCategoryByRagModeration | —（datasets.Search） | — | — | {类别} | —（无 Set） | 类别 / "" |
| GetSearchKeywordsResult | 360gpt-turbo-query-rewrite(26B) | — | （PromptJsonStruct.12） | content 直 Split(",") | web_search_search_keywords | []string |

## 共同骨架（本组五核心同构，置信 A）
1. user 消息（Role=="user" 精确匹配）content 抽取（string 直取 / []interface{} 段迭代 + map[string]interface{} 值 concat）；
2. history := strings.Join(contentMsgArr, "\n")（New 版含 system/assistant 扩展 + 7000 rune 门控）；
3. promptContent := PromptJsonStruct{<19B 字面量>, history} → json.Marshal → 作为 [1]Message{{Role:"user"}} 的 Content 再 Marshal → messagesJson；
4. params := RequestModelParam{Model:<模型>, MaxTokens:512, Messages:json.RawMessage(messagesJson)} → paramJson；Marshal 失败→log.Error(c, "post … marshal param err", err)→fallback；
5. m.llmModelApi.GetResult(c, paramJson)（itab+0x18 槽0）→ res []byte；err→log.Error→fallback；
6. json.Unmarshal(res, &OpenaiNotStreamResponse)；err/len(Choices)==0→log.Error（"unmarshal llm model response err res:" / "…choice empty "）→fallback；
7. Choices[0].Message.Content（string/[]interface 抽取）→json.Unmarshal 至响应结构（中文 tag）→业务判定→c.Set→返回。
LLM 调用失败族一律 fallback（"llm"/""），不阻断主链。

## 身份/边界
签名 (m, c, param, datasetIds []string, docIds []string) string；无直接 CALL 入边（接口分发同族）；下游 m.datasets 接口 Search 槽2（[m+0x78/0x80]，[itab+0x28]）。

## 本函数专有契约（坐标级）
- SearchParam（栈 0x90B 区 [RSP+0x168..0x1f8] 逐字段）：Query=query、+0x1a8 "hybrid_search"(13B@0x10faf65)、+0x1b8 true、+0x1c0 "qiyuan"(6B@0x10f2536)、+0x1d0 "bge-reranker-base"(17B@0x10ff5bb)、+0x1e0 1(TopK)、+0x1e8 true、+0x1f0 f64 0.95(0x1af0f18，ScoreThreshold 推断)；寄存器尾参 scene="intent_rag_moderation"(21B@0x1104ad4, RDI/ESI@0xe9973e)。
- 调用：res,errCode := m.datasets.Search(c, scene, SearchParam)；结果 Records[0].Segment.Answer 作为 JSON。
- 解析：rstMap{Intent `json:"意图识别"`}←Unmarshal([]byte(Answer))；失败→log.Error("unmarshal intent rag moderation map err res:"(箱 0x1af1be0), Answer)→return ""。
- 判定：val=Intent；若尾字符 "}"→去尾（TrimSuffix 手工实现 len-1）；Split("RAG:")（4B sep）；len==2→ParseFloat(valArr[1],64)；err==nil 且 conf<0.5(箱 0x1af0f18 邻域——本函数阈值 0.5，New 版 0.6)→"llm"；conf≥0.5→"search"；其余（无 Records/无 Intent/拆分失败/Parse 失败）→return ""。
- 无 c.Set、无打点。

## 未决
SearchParam 字段名（Query/RetrievalType/Index/Rerank/TopK/ScoreThreshold 等）为偏移实证+语义推断（置信 B）；0.95 阈值语义（ScoreThreshold/相似度下限，置信 C）。

## 证据
E2 370 指令全坐标；E5（asm+伪代码+箱表）；置信 A。
