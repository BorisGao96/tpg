// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# GetSkillCategoryByRagModeration（技能分类 RAG 路）
（`app/internal/router/middleware.(*middleware).GetSkillCategoryByRagModeration`，源位 middle_process_web_search.go:585；entry 0xe99ca0，指令数 305，body 排他端 0xe9a2a5，body 1541B）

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
签名 (m, c, param) string（无 datasetIds/docIds 入参）；唯一 DB caller GetSkillCategoryWithRagModeration @rel32 ✓；下游 datasets.Search 同槽位。

## 本函数专有契约
- 固定 datasetId "7683fa07-b35e-454a-909a-3cee97257931"(36B@0x1119a6c)（无入参传入→写死）；scene 槽位同 "intent_rag_moderation"@0x1104ad4（RDI/ESI 0xe99edc）。
- 解析：rstMap{Category `json:"类别"`}←Unmarshal(Records[0].Segment.Answer)；err==nil→**直接 return Category**（无阈值、无 Split、无 Set）；err→log.Error("unmarshal skill category rag moderation map err res:"(箱 0x1af1bf0), Answer)→""；无 Records→""。
- 与意图 RAG 路的差异：意图路有 RAG:conf 解析+0.5 阈值+search/llm 判定；技能路直透类别字符串。

## 证据
E2 305 指令全坐标；E3 caller/callee；置信 A。
