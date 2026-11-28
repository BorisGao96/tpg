// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# updateParamByWebSearch（WebSearch 参数改写总核心，1899 指令，分段法）
（`app/internal/router/middleware.(*middleware).updateParamByWebSearch`，源位 middle_process_web_search.go:99；entry 0xe93500，指令数 1899，body 排他端 0xe95aae，body 9646B；master 槽位口径见 metadata，两口径并存）

## 段锚点表（entry 0xe93500，全部坐标经 asm 逐段核实）
| 段 | 区间锚点 | 内容 |
|---|---|---|
| S0 序言 | 0xe93500-0xe93626 | 栈参数 CompletionsParam 336B（duffcopy/wbMove 堆拷 [RSP+0x1b0]）；open-coded defer func1 注册（deferBits [RSP+0x4f]，funcval{0xe96200,param} [RSP+0x1d0/0x320]） |
| S1 Tools 扫描 | 0xe93628-0xe93855 | len(Tools)==0 早退；扫 param.Tools[Type=="web_search"(10B)] 计数+末位索引（0x30 步长 ToolStruct）；cnt==0 早退；cnt>1→errors.New(codeText[10116]) 返回（errCode=10116） |
| S2 query 提取 | 0xe93856-0xe93a1f | webSearchCfg=Tools[idx].WebSearch；SearchQuery 空→取末条 user 消息 Content（string 直取 / []interface{} 逐段+map[string]interface{} 迭代 concat）；query 空→早退（defer 清占位） |
| S3 SearchMode 门 | 0xe93a0b-0xe93b6b | =="original_search_prioritize"(26B@0x110b27f)→要求 Model∈{deepseek-chat(13B 内联 qword 对比 0xe93a47), gpt-4o(6B 0xe93a75), SenseChat-5(11B 0xe93a95), 360GPT 前缀/Index("360gpt")}，不满足→早退；满足→SearchMode 改写 "auto"(4B@0x10ea563) [RCX+8]=4；=="none"(4B)→早退 |
| S4 扇出 | 0xe93c80-0xe93f9f | 4×makechan(chan bool,1)；&action=new(string)/&searchKeywords=new([]string)/&rstLen=new(int)=500；go func2(cfg,action,chIntent 0x1d0,chIntentSearch 0x1d8)@0xe93dc4；go func3(cfg,keywords,m,c,query,param,chSplit 0x1e0)@0xe93ec9；go func4(param,m,c,rstLen,chConfig 0x1c8)@0xe93f87 |
| S5 select | 0xe93fa6-0xe93fff | selectgo(0x450080,2 cases,block) over {chIntent,chIntentSearch}；case0→chanrecv(chConfig)+chanrecv(chSplit)（两管道全等） |
| S6 action 门 | 0xe94003-0xe94095 | *action!="search"(6B 内联)→早退；t0=time.Now；searchRst=m.getWebSearchResult(...)@0xe94096（rel32 ✓）；!util.ContextIsNil→c.Set("process_web_search_search_cost"(30B@0x1110e75), ms) |
| S7 注入 | 0xe9416a-0xe94843 | searchRst 空→早退；weekdays[7]（静态 gostr_HAN_ duftab）+dayOfWeek（time.abs 日历算术）+currentTime=Format("2006年1月2日 15:04"@0x1104aaa,21B)；tmp=currentTime+"，\n\n"(3B@0x10e9961)+weekdays[dow]（panicIndex≤7 守卫）；首条 system 消息含 "{{#context#}}"(13B)→Replace(占位→searchRst) 回写 Messages[0].Content；末条 user 同法（0x70 步长 Message，字段偏移 -0x60/-0x58 写回 eface{string}） |
| S8 system 注入 | 0xe94843-0xe94843+ | 注入未发生（bVar9=false）：Messages[0] 非 system→**头部插入**新 system 消息{Role:"system"(6B@0x10f2512), Sprintf(894B 中文提示@0x1140c28, searchRst, tmp)}（makeslice+growslice+typedslicecopy 平移 0x70×len）；是 system→Content=原内容+"\n"+Sprintf(192B 引用提示@0x113bc5e, searchRst, tmp) 回写 |
| S9 出口 | 0xe94843-0xe95aae | 返回改写后 param（堆拷 [RSP+0x1b0]），err=nil, errCode=0；各早退点 defer func1 内联执行（CALL [funcval] 0xe93695 等）剥离残留 "{{#context#}}" |

## 关键契约
- 模型白名单（S3）：asm 逐字节常量 `deepseek-chat`=`0x6b65657370656564|0x6168632d|'t'`、`gpt-4o`=`0x2d747067|0x6f34`、`SenseChat-5`=`0x61684365736e6553|0x2d74|'5'`、`360GPT` memequal@0xe93ad8 / `360gpt` strings.Index SETGE@0xe93b0f（与 B11 Range 助手共享常量对 0x10f2506/0x10f250c）。
- 工具槽：ToolStruct{Type string(+0),Function(+16),WebSearch(+24),Retrieval(+32),Browser(+40)} 步长 0x30（S1 循环 R9+0x30、字段 +0x18/0x20/0x28 装载）；WebSearchStruct 含 SearchQuery/SearchMode/QuerySplit *bool 字段（E2 偏移：+0 SearchQuery、SearchMode len@+0x? 于 S3 读取、QuerySplit 于 func3 X0 解引用）。
- Message 结构 0x70=112B{Role eface(+0),Content eface(+16),...}（S7 写回偏移 -0x60/-0x58=Content 槽）。
- CompletionsParam 336B=0x150 全字段序（func3 duffcopy 逐字段恢复）：Model(16) Messages(24,0x70 步长) Functions(24) FunctionCall(16) Tools(24) ToolChoice(16) Temperature..TopLogprobs(20×8) TraceId(16) RepetitionPenalty..FallbackThreshold(5×8) ExtraBody(8) App(16) Location(16)。
- 打点：c.Set("process_web_search_search_cost", ms)（util.ContextIsNil 0xd174c0 守卫）。

## goroutine 协作时序（E3）
func2 先解析 action：SearchMode=="always"(0x61776c61 0x7379)或空→"search"；=="none"→"llm"；chansend：llm→chIntent（主 select case0 等 func3/func4），search→chIntentSearch（主 select case1 立即放行）。func3 在 *QuerySplit!=false 时调 GetSearchKeywordsResult。func4 求 rstLen（360GPT 族经 getModelRedirect 0xe5e960 跨批 + admManageApi.GetModelConfig itab+0x20 槽1；其余 config.GetCnf().prompt_tokens[model]，取半）。

## 与 C 组单族对照
结构镜像 updateParamByRetrieval（0xe8f760，C 组范围）：同为「束工具检查→查询改写→结果注入 system/user」，本函数为 web_search 工具链；共享 {{#context#}} 占位协议与 defer 清理模式。

## 未决（置信声明）
1. SearchMode/QuerySplit 在 WebSearchStruct 内的精确字节偏移：S3 以 len 加载（-0x1a 邻域）未钉死字段序号（置信 B，E2 局部）。
2. func2 case1（chIntentSearch 放行）后 func3/func4 未等：其写 searchKeywords/rstLen 与主流程 S6 读取存在理论竞态——但 S6 仅用 query+getWebSearchResult，searchKeywords 只被 func3→GetSearchKeywordsResult 内部用、rstLen 同样只被 func4 传递后由 getWebSearchResult 实参使用（S6 调用点实参含 rstLen——asm 0xe94096 前装载）；**wait：S6 在 select 之后、func4 可能未完成**，rstLen 读取构成真竞态（置信 B，需动态验证）。
3. 894B/192B 中文提示串全文字节实读见常量表（0x1140c28/0x113bc5e 截前 96B 可读；全文按 len 字段引用）。

## 证据
E2 asm 1899 指令全坐标+伪代码+常量池实读；E3 DB 调用边（caller doProcessWebSearch/WSR.func1 各 1；内部直呼 func1/func4 0xe94096 getWebSearchResult 等）；E5 三方一致。741 条本组直呼 rel32 全部自证（含本函数 116 条）。置信 A。
