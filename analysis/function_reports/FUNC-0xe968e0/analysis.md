// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# GetIntentResult（意图分类核心·旧版）
（`app/internal/router/middleware.(*middleware).GetIntentResult`，源位 middle_process_web_search.go:302；entry 0xe968e0，指令数 1009，body 排他端 0xe97ca5，body 5061B）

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

## 调用形态
无直接 CALL 入边：DATA 引用 0x10d6fa0/fa4（middleware 方法表，类型 0x10d6da0 见 B11）与 0x1fa76b8（itab fun[] 槽）——**经接口分发**，接口类型识别→E1 跟进（见未决）。

## 本函数专有契约（坐标级）
- 历史构建：仅 Role=="user"(0x72657375,len4) 消息，前缀 "human:"(6B@0x10f2548)；Join("\n")（0x511f40 strings.Join）。
- Set 时序：LLM 调用**前**（ContextIsNil 0xd174c0 守卫）c.Set("web_search_auto_intent"(22B@0x1105c80), "语言模型"(箱 0x1af1b70))；解析成功且 Category!=""→Set("web_search_auto_intent_category"(31B@0x111232d), Category)（0xe97380）；Intent=="{搜索}"(8B qword 0x7da2b4e79c90e67b 整体比较)→Set("web_search_auto_intent","搜索"(箱 0x1af1bb0))@0xe97404。
- 判定：Intent 严格 == "{搜索}"（含花括号）→return ("search", Category)；否则 ("llm", Category)；Unmarshal map 失败→("llm", Category)；上游错误→("llm", "")。
- 4 条 log.Error 键（箱表 0x1af1b80-0x1af1bc0）："post intent completions marshal param err"/"unmarshal llm model response err res:"/"unmarshal llm model response choice empty "/"unmarshal llm model response map err res:"，均 [2]any{键, err 或 string(res)}。
- RequestModelParam{Model:"360gpt-turbo-intent", MaxTokens:0x200=512, Messages json.RawMessage}（uStack_e0=0x200 @0xe96f9? 区；asm [RSP+0x150..] 结构构造）。

## 未决
1. PromptJsonStruct 首字段语义（19B 字面量 "a556529166598537216"）：字段名 DWARF 未解码，**推断**为提示词模板/场景 ID（置信 C）。
2. llmModelApi 接口静态类型（fun[0]=GetResult 单槽）→E1 typelink 跟进。
3. 调用方（接口分发）→E1 跟进（itab 0x1fa76b8 区）。

## 证据
E2 1009 指令全坐标+伪代码+箱表实读；E5（asm+伪代码+DB 边界一致）；置信 A。
