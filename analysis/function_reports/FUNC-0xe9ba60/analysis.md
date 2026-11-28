// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# GetSearchKeywordsResult（检索词改写核心）
（`app/internal/router/middleware.(*middleware).GetSearchKeywordsResult`，源位 middle_process_web_search.go:756；entry 0xe9ba60，指令数 1092，body 排他端 0xe9d0a5，body 5701B）

## 身份/边界
签名 (m, c, query string, param CompletionsParam) []string（func3 实参序）；caller updateParamByWebSearch.func3 @rel32 ✓；下游 m.locationApi.GetResult（槽0）、m.llmModelApi.GetResult（槽0）、log.Error×5、c.Set、strconv/strings 族。

## 语义（伪源码 E2/E5，骨架同五核心）
```go
func (m *middleware) GetSearchKeywordsResult(c core.Context, query string, param CompletionsParam) []string {
    forwardFor := c.GetHeader?("X-Forwarded-For")            // 25B@0x10fcde3 区（头名/取值槽位 asm 段 0xe9bb?）；ipArr=split(","); ip=ipArr[0]
    location := m.locationApi.GetResult(c, ip, ...)          // 位置上下文
    dow := <time.Now().Weekday 日历算术>; weekdays[7]; currentTime := time.Now().Format("2006-01-02 15:04:05"@0x1101b39,19B)
    tmp := <拼接 location/时间/星期上下文>
    history := join(内容消息, "\n")
    promptContent := PromptJsonStruct.12{<19B 字面量>, history}; messages := [user]{Marshal(promptContent)}
    params := RequestModelParam.13{Model:"360gpt-turbo-query-rewrite"(26B@0x110b2b3), MaxTokens:<asm 段 0xe9c1? 常量>, Messages:raw}
    res, err := m.llmModelApi.GetResult(c, paramJson)
    if err/marshal/unmarshal 失败 → log.Error（5 键族：post generate search keyword completions marshal param err / unmarshal llm model response err res : / … map err res : 等）→ 返回部分/空
    content := Choices[0].Message.Content（抽取）
    keywords := strings.Split(content, ",")                  // genSplit sep=","(0x1aed9f8)
    c.Set("web_search_search_keywords"(26B@0x110b17b), keywords)
    return keywords
}
```

## 五 log.Error 契约（坐标）
0xe9c2e0/0xe9c4b5/0xe9c560/0xe9c659/0xe9c780 五处 log.Error；键取自共享箱表 0x1af1bd0/0x1af1c00/0x1af1c10/0x1af1c20 区（"post generate search keyword completions marshal param err"/"unmarshal llm model response err res : "/"unmarshal llm model response map err res : "）+ 本函数专有键（asm [2]any 构造逐一 LEA）。

## 与主链衔接
被 func3 在 QuerySplit!=false 时调用；关键词经 &searchKeywords 共享槽交主流程（S7 未消费——见主函数未决 2 的竞态讨论）。

## 未决
1. RequestModelParam.13 MaxTokens 常量值未钉（asm 段 0xe9c1e? 后续 MOV，置信 B）；2. locationApi 调用实参序（ip 之外是否含 location 上下文，置信 B）；3. keywords 除 "," 外 '，'(0xefbc8c)/'|'/'"' 分隔清理是否在 Set 前二次处理（asm 有字符常量装载，语义路径未全钉，置信 B）；4. PromptJsonStruct.12 首字段字面量（本函数 19B 常量未单独解码，同族形态置信 B）。

## 证据
E2 1092 指令全坐标；E3 caller 0xe95e60×1；置信 A（骨架）/B（未决项）。
