# FUNC-0xd376c0 — `openai_model_repo.(*repo).GetResultNotStream`（非流式 OpenAI 上游调用主路径；2444 指令，项目迄今最大业务函数）

> P06-B17 组 b 深析（人工分析，非工具输出）。参照 B13 主链路双巨核段表先例（processMain 4712 指令段表化），按控制流分 12 个语义段，逐段钉扎坐标。

## 身份

| 项 | 值 |
|---|---|
| 签名(DWARF/RTTI) | `func (*repo) GetResultNotStream(c gin_core.Context, modelType string, modelParam json.RawMessage) (json.RawMessage, error, int)`（pseudocode 头 `from_rtti_method` 直证；DWARF 原型含双 error/double int 返回槽） |
| 源位 | /go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:350（DWARF） |
| 边界（asm 末条指令排他端口径） | entry 0xd376c0，end_va_exclusive 0xd3ae28（末条 0xd3ae23 `JMP 0x00d376c0` 5B 之尾），body 14184B=0x3768，2444 指令 |
| 口径差异声明 | funcs_full.tsv/function_master size 列 14208B=0x3780 为 pclntab 槽位口径（entry..next entry 0xd3ae40=func1，含对齐填充）；asm 头部 `body_end(excl): 0xd3ae27` 标签为含端 getMaxAddress（恒小 1，P06-CAL 定性），禁用未采用；三口径并存，本报告一律用末条指令排他端 |
| 调用方（DB 确定边） | **0 条直接确定入边**（business_call_graph node caller_count_determined=0；call_graph_determined 无 `to=0xd376c0` 边）。调用经接口 itab 间接分派：Repo 接口 itab（VA 0x1b06ae8：inter 0x1021ac0、_type=*repo 0x1076700 与 B13 所记类型一致、hash 0xdecb3a88）fun[4]=itab+0x38 → 0xd376c0（fun[0..4]=DeleteFile/GetEmbeddingResult/GetImagesGenerationsResult/GetResult/GetResultNotStream，字母序，ELF rodata 直读 0x1b06b00±） |
| 调用方（B13 交叉实证） | chat_service.(*service).processModelGenerateNotStream（FUNC-0xe03ee0）：soModel itab fun+0x28 CALL R11 @0xe04385 / openaiModel itab fun+0x38 CALL R11 @0xe04600（见 analysis/function_reports/FUNC-0xe03ee0/analysis.md 入边与 S3 段）；上游链 doProcessQuestionNotStream 0xe108e0/@0xe115b2 + 其 func3 闭包 0xe11900/@0xe11a72 |
| CALL 统计 | 出边 60 唯一目标（DB callee_count_determined=60），全 DETERMINED 直呼；高频：gcWriteBarrier2×33、newobject×32、convTstring×21、deferreturn×14、log.Error×11、errors.callers×10、slicebytetostring×10、mapassign_faststr×8、CanonicalMIMEHeaderKey×6、json.Unmarshal×3、json.Marshal×2、Sprintf×3、time.Now×3、panicSlice×3、duffcopy/duffzero 多处 |

## 段表（12 段；段锚点=段首地址；跳转关系显式）

| 段 | 地址范围 | 语义职责 | 关键调用/常数（ELF 直读核对） | 关键分支与去向 |
|---|---|---|---|---|
| S1 入口+模型前缀选择 | 0xd376c0-0xd377f2 | 栈检查（0xd376c0-0xd376cc，帧 0xf98）→ 保存寄存器实参（0xd376dd-0xd3770d，RAX=r、RBX/RCX=c iface、RDI/RSI=modelType、R8-R10=modelParam）→ `len(modelType)==0x1f` @0xd37740 → memequal("360gpt-turbo-32k-responsibility" 31B @0x1112a14) @0xd3776e | memequal 0x407780；串 0x1112a14 ✓ | 命中→前缀 `so_model`(8B @0x10f5b77) EDX=8/R11 @0xd377a4；否则 `openai_model`(12B @0x10fa73d) @0xd377da；→ getDomain(r, c, prefix, modelType) @0xd377ed（FUNC-0xd33f40，组 a）→ TEST RBX（返回串 len）@0xd377f2：**非 0 → S3；0 → S2** |
| S2 域名缺失错误闸 | 0xd38371-0xd38535 | ApiKeyShortString @0xd38381 → [3]any @0xd383a0 → log.Error("request openai api route not found :" 36B @0x1af5540→0x111a8c4, modelType, apiKeyShort) @0xd38467 → errors.fundamental{msg="未找到业务模型路由配置" 33B @0x1116397, stack=errors.callers} @0xd3846c-0xd38497 | log.Error 0xd1bea0；errors.callers 0xa58220；fundamental itab 0x1af6520 | errCode **0x2794(10132)** @0xd384ec → deferreturn @0xd384f8 → RET @0xd38535（reply=nil） |
| S3 上下文标记+配置读取 | 0xd3780b-0xd37a5f | convTstring(domain)→c.Set("dst_url", domain)（itab fun+0x170）@0xd3780b-0xd3783d；NewLogger @0xd3784f；Info("request openai not stream api " 30B @0x1af55d0→0x1111bef, domain) @0xd378d4；**start=time.Now()** @0xd378d9；ApiKeyShortString @0xd37906；c.Set("real_model", modelType) @0xd3795d；duffzero 384B+**config.GetCnf @0xd3797a**（0xd17160，608B 值返回，duffcopy×2 装载）@0xd3795f-0xd379cf | c.Set=itab+0x170；GetCnf 0xd17160；mapaccess2_faststr 0x417a80；键 "openai_model_not_stream_timeout" 31B @0x111309e ✓ | map nil→JZ @0xd379d6→超时=600(0x258) @0xd379db；mapaccess2("openai_model_not_stream_timeout") @0xd37a02：!ok 或值<1（JG/JZ @0xd37a09-0xd37a11）→600 @0xd37a13；saesApiKey{ptr, len}/useSaes bool CMOVNZ 装配 @0xd37a18-0xd37a5f；→ S4 |
| S4 责任模型参数改写 | 0xd37a60-0xd37b8f | `useSaes` TEST R8B @0xd37a60 → memequal(modelType,"360gpt-turbo-32k-responsibility") 复核 @0xd37a8f → newobject(OpenaiModelParams 264B 类型 0x10b8300) @0xd37ae0 → json.Unmarshal(modelParam, &p) @0xd37b0f（**err 未检查**）→ p.Model="responsibility"(14B @0x10fc691) @0xd37b38-0xd37b3f → convT+json.Marshal(p) @0xd37b49-0xd37b58（err 亦未取用） | Unmarshal 0x51b400；Marshal 0x521c60；convT 0x40fac0 | 双条件任一不满足→0xd37b5f/0xd37ab8 直通（modelParam 原样）；→ S5（0xd37b77 汇合） |
| S5 参数日志+超时上下文 | 0xd37b90-0xd37c76 | NewLogger @0xd37ba0；slicebytetostring→Info("get openai model params:" 24B @0x1af5550→0x110959c, params) @0xd37bef-0xd37c28；**context.WithTimeout(context.Background() itab 0x1b007b0/zerobase 0x2298dc0, timeout×1e9)**（IMUL 0x3b9aca00 @0xd37c35）@0xd37c4a(0x53ea60) | WithTimeout 0x53ea60；deferprocStack 0x43b860 | **defer#1 cancel**：deferprocStack @0xd37c6f（记录 @RSP+0x3d0）；TEST EAX JNZ @0xd37c74→0xd38333（deferreturn 罕见路径）；→ S6 |
| S6 请求构造（beego+5 头） | 0xd37c7c-0xd381c8 | NewBeegoRequestWithCtx(ctx, domain, "POST" 4B @0x10e9ef7) @0xd37ca9(0xd08240)；Body(params) @0xd37ce5(0xd08580)；setting.Transport=全局 modelTransport（读 [0x2262b38] @0xd37cea，itab RoundTripper 0xf293e0 @0xd37cd3）@0xd37cf8-0xd37d15；头 Content-Type(12B @0x10f9b9d): application/json(16B @0x10fe188) @0xd37d33-0xd37ddf；头 Authorization(13B @0x10fabe4): "Bearer "(7B @0x10f3cdc)+ApiKeyString @0xd37df2-0xd37eff；头 360GPT-Organization(19B @0x110200c): FormatInt(RealOrgIdInt,10) @0xd37f12-0xd38017；头 u-request-id(12B @0x10fa749): RequestIdString @0xd3802a-0xd3811f；PrometheusBuilder{Api:domain, Module:"openai_not_stream" 17B @0x11001af} newobject(0xfd9fe0/0xff3100) @0xd3812e-0xd381c8 | concatstring2 0x459480；FormatInt 0x48d160；RealOrgIdInt 0xd1aee0；ApiKeyString 0xd1ab20；RequestIdString 0xd17720；growslice 0x4556e0；typedslicecopy 0x418c60 | FilterChains append（growslice 容量分支 @0xd381f8 JNC / 0xd38211 growslice）→ S7 |
| S7 入站头透传+saes 覆盖 | 0xd381d4-0xd38bd4 | h=c.Header()（itab fun+0xb0）@0xd382e0：nil→0xd38805 跳过；第一遍 mapiterinit 汇总 Σlen(vv) @0xd38536-0xd3857c；makeslice(string,Σ) @0xd3858b；makemap(hint=len(h)) @0xd38612；第二遍逐键 typedslicecopy 拷入大缓冲再 `h2[k]=buf[off:off+n]`（vv==nil→h2[k]=nil @0xd387ae-0xd387e8；越界 panicSlice3Acap/B @0xd38706/0xd3878b/0xd3adae-0xd3adc8）@0xd3866c-0xd387fd；第三遍：`len(k)>=12 && k[:12]=="Zhinaoextra-"(12B @0x10fa755) && len(vv)>0` @0xd388b7-0xd38955 → 剥前缀 `k[12:]` → 请求头赋 **vv[0]**（仅首值）@0xd3897e-0xd38a63；saes 覆盖：memequal(modelType,31B) @0xd38a91 && saesKey!=""（TEST [RSP+0x260] @0xd38a9e）→ "Bearer "+saesKey → 头 Authorization @0xd38ac5-0xd38bd4 | mapiterinit/next 0x4141c0/0x414460；MIMEHeader mapassign_faststr 0x417e60 | 透传循环回边 @0xd38854/0xd38883；→ S8（0xd38bd5） |
| S8 HTTP 发送与读取 | 0xd38bd5-0xd38e3d | `resp, err = client.getResponse()` @0xd38bd8(0xd09920)；Body iface 取自 resp+0x40/0x48 @0xd38be9-0xd38c00 | getResponse 0xd09920；deferprocStack 0x43b860；convI2I 0x40fe80；ReadAll 0x481b20 | **err≠0 → S9**（JNZ @0xd38be3→0xd39d3e）；**Body.tab==nil → S10**（JZ @0xd38bf0→0xd39c32）；**defer#2 func1(Body.Close)**：funcval{0xd3ae40, Body.tab, Body.data} @0xd38c04-0xd38c30，deferprocStack @0xd38c50；convI2I(io.Reader 0xfa5aa0) @0xd38c80；io.ReadAll @0xd38c8d；**读 err → 0xd38c9b-0xd38e00 错误块**（log.Error("get openai not stream response read body err" 44B @0x1af5600→0x1124c38, resp.StatusCode+0x10) @0xd38d33；errors.New(err.Error()) @0xd38d60-0xd38d8c；errCode 0x2794 @0xd38df1；RET @0xd38e00）；读成功 → S11 |
| S9 发送错误分类 | 0xd39d3e-0xd3a1c5 | msg=err.Error()（itab fun+0x18=Error）@0xd39d55 → **strings.Index(msg, http.StatusText(429))**（EAX=0x1ad @0xd39d67；StatusText 0x7b6660；Index 0x515200）@0xd39d6c-0xd39d87 | Index≥0→"gpu busy" 块：Sprintf("%s gpu busy" 11B @0x10f9367, modelType) @0xd39de6；log.Error @0xd39ed9；errors.New(msg) @0xd39f04-0xd39f7c；errCode **0x2795(10133)** @0xd39f93；RET @0xd39fdd。Index<0（JL @0xd39d8f→0xd39fde）→ strings.Index(msg, "context canceled" 16B @0x10fde88) @0xd3a000：**<0 才打日志** log.Error("get openai not stream error:" 28B @0x110ee23, msg) @0xd3a0c2-0xd3a0ed（JGE @0xd3a008 跳过）→ errors.New(msg)，errCode **0x2794(10132)** @0xd3a17c，RET @0xd3a1c5 |
| S10 Body 空错误 | 0xd39c32-0xd39d3d | log.Error("get openai not stream response b…" 1 参 @0xd39c6e)；errors.fundamental{msg="model body error body null" 26B @0x110bf31} @0xd39c73-0xd39c94 | — | errCode **0x2794(10132)** @0xd39cf1 → RET @0xd39d00 |
| S11 耗时统计+响应解析 | 0xd38e3e-0xd3901c | 保存 body @0xd38e3e-0xd38e4e；time.Now−start→÷1e6（魔数 0x431bde82d7b634db @0xd38e82）=ms @0xd38e56-0xd38e9c；c.Set("model_cost" 10B @0x10f820e, ms) @0xd38ed2；第二次 Now−Sub @0xd38ed4-0xd38ef1；**prom.LatencyLog(modelType, "Not Stream Res" 14B @0x10fc2a1, apiKeyShort, d)**（receiver=[0x22623b0] Wrapper）@0xd38fab(0xcf9c60)；newobject(OpenaiNotStreamResponse 168B 类型 0x107e860) @0xd38fb7；**json.Unmarshal(body, &response)**（类型 0xf15620）@0xd38fe6 | LatencyLog 0xcf9c60；Sub 0x4d7c40；Now 0x4d8300 | Unmarshal err≠0（JNZ @0xd38fee→0xd39a5e）→ 0xd39a5e-0xd39bb6：err.Error @0xd39a75；log.Error("unmarshal openai not stream response is error message " 54B @0x1af5620→0x112d0de, body, errMsg) @0xd39b5a；**errors.Wrap(err, "unmarshal openai not stream response err" 40B @0x11201ef)** @0xd39b80(0xa57240)；errCode **0x2796(10134)** @0xd39baa；RET @0xd39bb6。成功→`len(Choices)==0`（[resp+8] TEST @0xd38ffc-0xd39003）→ **S12**（0xd3901d）；>0 → JMP @0xd39018→**S13 循环头 0xd3a206** |
| S12 空 Choices 错误分类 | 0xd3901d-0xd39a20 | newobject(OpenaiNotStreamErrorResponse 32B 类型 0xfc75a0) @0xd3901d-0xd39024；清零 Code/Message 首字 @0xd39031-0xd39038；json.Unmarshal(body, &errorResponse)（类型 0xf15560）@0xd39062 | — | **err**→0xd39070-0xd39227：log.Error(54B 串, body, errMsg)；errors.New(body)（slicebytetostring+fundamental）；errCode **0x2796** @0xd3921b；RET @0xd39227。OK→四岔：① `Error.Code=="429"`（FormatInt(0x1ad,10) @0xd3926f + memequal @0xd39291，JNZ @0xd39298→0xd3987e）：Sprintf("%s gpu busy", modelType) @0xd398cf；log.Error @0xd39957；errors.New(body)；errCode **0x2795** @0xd39a12；RET @0xd39a20。② `Error.Code=="content_filter"`（len==0xe @0xd392a6 + 立即数 0x5f746e65746e6f63/0x746c6966/0x7265 @0xd392b4-0xd392dc）：c.Set("third_risk" 10B @0x10f8218, 静态 true @0x2212ac8) @0xd39317；Sprintf("hit azure content management policy" 35B @0x1118f00) @0xd3932d；log.Error @0xd393b2；errors.New(body)；errCode **0x2798(10136)** @0xd39471；RET @0xd39480。③ `Error.Message==""`（[err+0x18] TEST JZ @0xd394be→0xd396e5）：log.Error("unmarshal openai not stream response empty" 42B @0x1122711, body)；errors.New(body)；errCode **0x2797(10135)** @0xd39831；RET @0xd39840。④ Message≠""（0xd394c9-0xd396a7）：`channelId=resp.Header.Get("Channel-Id" 10B @0x10f86aa)` @0xd394e1(0x73ebc0，Header@resp+0x38)；log.Error(54B 串, body, " channel:" 9B @0x10f73e5+channelId)；errors.New(body)；errCode **0x2799(10137)** @0xd3969b；RET @0xd396a7 |
| S13 Choices 清洗循环 | 0xd3a206-0xd3a5c5 | 循环头 @0xd3a206-0xd3a223（i≥len→0xd3a5d4 成功尾）；choice 144B duffcopy(0x4746c2) @0xd3a251 → **Content iface 类型三岔** @0xd3a25a-0xd3a2e5：nil→""；hash 0x778cdb8 且 type==0xf3a4c0（string）→直取 @0xd3a2ba-0xd3a2ce；hash 0xd99de76 且 type==0xf29fe0（[]interface{}）→ JMP 0xd3ab74 内层循环 @0xd3ab65-0xd3ad54（元素 string 直拼 concatstring2 @0xd3abcb；元素 map[string]interface{} 时 hiter 二次迭代、value 为 string 才拼 @0xd3ac33-0xd3ad4f）→ **removeImageMarkdown(input)** @0xd3a2eb(0xd375c0，repo_result.go:338)；重组 choice：duffzero(0x474379) @0xd3a30a + 逐字段拷 @0xd3a326-0xd3a43a + Content=convTstring(清洗串) 装回 @0xd3a366-0xd3a37a；append：growslice([]Choices 类型 0x1042320，elem 144B：LEA ×9+SHL 4) @0xd3a452-0xd3a480 + 写末位（typedmemmove 0x418b20）@0xd3a4c1-0xd3a4d3 + 回拷 @0xd3a4f8(0x4746c2) | removeImageMarkdown 0xd375c0；growslice 0x4556e0；typedmemmove 0x418b20 | **`ch.FinishReason=="content_filter"`**（len==0xe @0xd3a513 + 同款立即数 @0xd3a52e-0xd3a560）→ c.Set("third_risk", true) @0xd3a597 →继续循环（0xd3a1c6）；不命中→0xd3a5c5 继续；循环出口 JGE @0xd3a223→S14 |
| S14 token 上报+应答重组返回 | 0xd3a5d4-0xd3ab64 | **QpsCountLog#1**：Usage.PromptTokens(+0x58) CVTSI2SD，(modelType, "Token Usage NotStream" 21B @0x1b01f18→0x1105110, apiKeyShort, v, R10D=1) @0xd3a6a0(0xcf9940)；**QpsCountLog#2**：Usage.CompletionTokens(+0x50)，R10D=0 @0xd3a775；paramMsg=ParamMessageOuterString(c)（0xd17de0；len>0 且 **json.Valid**(0x52b3a0) 通过才保留 []byte，否则 nil）@0xd3a78a-0xd3a7f8；datasets=ResponseDatasetsInfoString(c)（0xd17ec0；len>0 即 []byte）@0xd3a820-0xd3a864；id=RequestIdString(c)，resp.Id(+0x28)≠"" 时 **concatstring3(id,"\|",resp.Id)** @0xd3a880-0xd3a8b4(0x459520)；model=RequestModelString(c) @0xd3a8d9(0xd17960)；**应答重组**（栈上 168B @RSP+0x9a0，duffzero 0x474374 @0xd3a90a）：Choices=新切片 @0xd3a957-0xd3a97f、Created=resp+0x18 @0xd3a91b、Id=id、Model=model @0xd3a947、Usage{Completion/Prompt/Total}=resp+0x50/0x58/0x60 @0xd3a987-0xd3a9a3、**Messages=json.RawMessage(paramMsg) @0xa18**、**Context=json.RawMessage(datasets) @0xa30**（Object 字段不回填=零值）@0xd3a9ab-0xd3aa03 | QpsCountLog 0xcf9940；json.Valid 0x52b3a0；concatstring3 0x459520；convT 0x40fac0；Marshal 0x521c60 | Usage 各值>0 时 c.Set("prompt_tokens" 13B @0x10faed6 / "completion_tokens" 17B @0x10ff599 / "total_tokens" 12B @0x10f9d71, 值) @0xd3aa14-0xd3aad5（int 装箱类型 0xf3a640）；convT(0x107e860)+**json.Marshal(reply) @0xd3aaf5（err 未检查）**；返回 (marshalBytes, nil, **errCode 0**) @0xd3ab04-0xd3ab1b → deferreturn @0xd3ab27 → RET @0xd3ab64 |

段间跳转总览：S1→(S2|S3)；S3→S4；S4→S5；S5→S6；S6→S7；S7→S8；S8→(S9|S10|读错块→RET|S11)；S11→(S12|S13)；S12 四岔全 RET；S13→(S14|自环)；S14→RET 成功。S2/S9/S10/S11-err/S12 与 S8-读错块共 11 个错误出口（见映射表），成功出口唯一（S14）。

## 全函数语义伪源码（Go；每语句坐标钉扎；E2+E5 三方一致）

```go
func (r *repo) GetResultNotStream(c gin_core.Context, modelType string, modelParam json.RawMessage) (json.RawMessage, error, int) {
    prefix := "openai_model"                                                          // 0xd3774b/0xd377da（12B @0x10fa73d）
    if len(modelType) == 0x1f && modelType == "360gpt-turbo-32k-responsibility" {     // 0xd37740-0xd37775（31B @0x1112a14）
        prefix = "so_model"                                                           // 0xd377a4（8B @0x10f5b77）
    }
    domain := r.getDomain(c, prefix, modelType)                                       // 0xd377ed → FUNC-0xd33f40（组 a）
    if domain == "" {                                                                 // 0xd377f2
        log.Error("request openai api route not found :", modelType, intid.ApiKeyShortString(c)) // 0xd38467
        return nil, errors.New("未找到业务模型路由配置"), 10132                          // 0xd38479-0xd38535
    }
    c.Set("dst_url", domain)                                                          // 0xd3783d（itab+0x170）
    log.NewLogger(c).Info("request openai not stream api ", domain)                   // 0xd3784f/0xd378d4
    start := time.Now()                                                               // 0xd378d9
    apiKeyShort := intid.ApiKeyShortString(c)                                         // 0xd37906（0xd1ad60）
    c.Set("real_model", modelType)                                                    // 0xd3795d
    cfg := config.GetCnf()                                                            // 0xd3797a（608B 值返回；字段名未决见§未决 2）
    timeout := 600                                                                    // 0xd379db/0xd37a13
    if v, ok := cfg.<map[string]int>["openai_model_not_stream_timeout"]; ok && v >= 1 { // 0xd37a02（mapaccess2_faststr）
        timeout = v
    }
    saesKey, useSaes := cfg.<string>, cfg.<bool>                                      // 0xd37a18-0xd37a5f（CMOVNZ）
    if useSaes && modelType == "360gpt-turbo-32k-responsibility" {                    // 0xd37a60/0xd37a8f
        var p entity.OpenaiModelParams                                                // 0xd37ae0（264B）
        _ = json.Unmarshal(modelParam, &p)                                            // 0xd37b0f（err 忽略）
        p.Model = "responsibility"                                                    // 0xd37b38（14B @0x10fc691）
        modelParam, _ = json.Marshal(p)                                               // 0xd37b58（err 忽略）
    }
    log.NewLogger(c).Info("get openai model params:", string(modelParam))             // 0xd37ba0/0xd37c28
    ctx, cancel := context.WithTimeout(context.Background(), time.Duration(timeout)*time.Second) // 0xd37c4a（IMUL 1e9）
    defer cancel()                                                                    // defer#1 @0xd37c6f
    client := httplib.NewBeegoRequestWithCtx(ctx, domain, "POST")                     // 0xd37ca9
    client.Body(modelParam)                                                           // 0xd37ce5
    client.SetTransport(modelTransport)                                               // 0xd37cea-0xd37d15（全局 *net/http.Transport @0x2262b38）
    client.req.Header["Content-Type"] = []string{"application/json"}                  // 0xd37d33-0xd37ddf
    client.req.Header["Authorization"] = []string{"Bearer " + intid.ApiKeyString(c)}  // 0xd37df2-0xd37eff
    client.req.Header["360GPT-Organization"] = []string{strconv.FormatInt(int64(intid.RealOrgIdInt(c)), 10)} // 0xd37f12-0xd38017
    client.req.Header["u-request-id"] = []string{intid.RequestIdString(c)}            // 0xd3802a-0xd3811f
    client.setting.FilterChains = append(client.setting.FilterChains,
        (&httplib_filter.PrometheusBuilder{Api: domain, Module: "openai_not_stream"}).FilterChain) // 0xd3812e-0xd382c8
    // 入站头透传：两遍迭代（先计数后拷贝，保持 h→h2 等形）
    h := c.Header()                                                                   // 0xd382e0（itab+0xb0）
    var h2 net_http.Header
    if h != nil { /* Σlen @0xd38536 → makeslice @0xd3858b → makemap @0xd38612 → 逐键 typedslicecopy @0xd3866c-0xd387fd */ }
    for k, vv := range h2 {
        if strings.HasPrefix(k, "Zhinaoextra-") && len(vv) > 0 {                      // 0xd388b7-0xd38955（12B @0x10fa755）
            client.req.Header[k[12:]] = []string{vv[0]}                               // 0xd3897e-0xd38a63（仅取首值）
        }
    }
    if useSaes && modelType == "360gpt-turbo-32k-responsibility" && saesKey != "" {   // 0xd38a6b-0xd38aa9
        client.req.Header["Authorization"] = []string{"Bearer " + saesKey}            // 0xd38ac5-0xd38bd4
    }
    resp, err := client.getResponse()                                                 // 0xd38bd8
    if err != nil {                                                                   // 0xd38be0 → 0xd39d3e
        msg := err.Error()
        if strings.Contains(msg, http.StatusText(429)) {                              // 0xd39d6c-0xd39d8f（Index+StatusText(0x1ad)）
            log.Error(fmt.Sprintf("%s gpu busy", modelType), msg)                     // 0xd39de6/0xd39ed9
            return nil, errors.New(msg), 10133                                        // 0xd39f93
        }
        if !strings.Contains(msg, "context canceled") {                               // 0xd3a000-0xd3a008（16B @0x10fde88）
            log.Error("get openai not stream error:", msg)                            // 0xd3a0c2-0xd3a0ed
        }
        return nil, errors.New(msg), 10132                                            // 0xd3a17c
    }
    if resp.Body == nil {                                                             // 0xd38be9（tab@+0x40）
        log.Error("get openai not stream response b…")                                // 0xd39c6e
        return nil, errors.New("model body error body null"), 10132                   // 0xd39cf1
    }
    defer resp.Body.Close()                                                           // defer#2：funcval{0xd3ae40,Body.tab,Body.data} @0xd38c19-0xd38c50 → FUNC-0xd3ae40
    body, err := io.ReadAll(resp.Body)                                                // 0xd38c8d（convI2I io.Reader @0xd38c80）
    if err != nil {                                                                   // 0xd38c92
        log.Error("get openai not stream response read body err", resp.StatusCode)    // 0xd38d33
        return nil, errors.New(err.Error()), 10132                                    // 0xd38df1
    }
    c.Set("model_cost", time.Since(start).Milliseconds())                             // 0xd38e56-0xd38ed2（÷1e6 魔数 @0xd38e82）
    prom.LatencyLog(modelType, "Not Stream Res", apiKeyShort, time.Since(start))      // 0xd38fab（receiver @0x22623b0）
    var response entity.OpenaiNotStreamResponse                                       // 0xd38fb7（168B）
    if err := json.Unmarshal(body, &response); err != nil {                           // 0xd38fe6
        log.Error("unmarshal openai not stream response is error message ", string(body), err.Error()) // 0xd39b5a
        return nil, errors.Wrap(err, "unmarshal openai not stream response err"), 10134 // 0xd39b80/0xd39baa
    }
    if len(response.Choices) == 0 {                                                   // 0xd38ffc-0xd39003
        var errorResponse entity.OpenaiNotStreamErrorResponse                         // 0xd3901d（32B）
        if err := json.Unmarshal(body, &errorResponse); err != nil {                  // 0xd39062
            log.Error("unmarshal openai not stream response is error message ", string(body), err.Error())
            return nil, errors.New(string(body)), 10134                               // 0xd3921b
        }
        switch {
        case errorResponse.Error.Code == "429":                                       // 0xd39265-0xd39298
            log.Error(fmt.Sprintf("%s gpu busy", modelType))                          // 0xd398cf/0xd39957
            return nil, errors.New(string(body)), 10133                               // 0xd39a12
        case errorResponse.Error.Code == "content_filter":                            // 0xd392a6-0xd392dc
            c.Set("third_risk", true)                                                 // 0xd39317（静态 true @0x2212ac8）
            log.Error("hit azure content management policy")                          // 0xd3932d/0xd393b2
            return nil, errors.New(string(body)), 10136                               // 0xd39471
        case errorResponse.Error.Message == "":                                       // 0xd394be
            log.Error("unmarshal openai not stream response empty", string(body))
            return nil, errors.New(string(body)), 10135                               // 0xd39831
        default:
            channelId := resp.Header.Get("Channel-Id")                                // 0xd394e1
            log.Error("unmarshal openai not stream response is error message ", string(body), " channel:"+channelId)
            return nil, errors.New(string(body)), 10137                               // 0xd3969b
        }
    }
    var choices []entity.OpenaiNotStreamResponseChoices                               // 追加式（growslice）
    for i := range response.Choices {                                                 // 0xd3a206-0xd3a5c5
        ch := response.Choices[i]                                                     // duffcopy 144B @0xd3a251
        var input string
        switch v := ch.Message.Content.(type) {                                       // 0xd3a25a-0xd3a2e5（hash 0x778cdb8/0xd99de76）
        case string:
            input = v
        case []interface{}:
            for _, it := range v { /* string 直拼 @0xd3abcb；map[string]interface{} 时仅 value 为 string 者拼接 @0xd3ac33-0xd3ad4f（map 迭代序随机） */ }
        }
        ch.Message.Content = removeImageMarkdown(input)                               // 0xd3a2eb → FUNC-0xd375c0；回装 @0xd3a366
        choices = append(choices, ch)                                                 // 0xd3a452-0xd3a50a
        if ch.FinishReason == "content_filter" {                                      // 0xd3a513-0xd3a560
            c.Set("third_risk", true)                                                 // 0xd3a597
        }
    }
    prom.QpsCountLog(modelType, "Token Usage NotStream", apiKeyShort, float64(response.Usage.PromptTokens), true)     // 0xd3a6a0（R10D=1）
    prom.QpsCountLog(modelType, "Token Usage NotStream", apiKeyShort, float64(response.Usage.CompletionTokens), false) // 0xd3a775（R10D=0）
    var paramMsg []byte
    if s := intid.ParamMessageOuterString(c); s != "" && json.Valid([]byte(s)) {      // 0xd3a78a-0xd3a7f8（0x52b3a0）
        paramMsg = []byte(s)
    }
    var datasets []byte
    if s := intid.ResponseDatasetsInfoString(c); s != "" {                            // 0xd3a820-0xd3a864
        datasets = []byte(s)
    }
    id := intid.RequestIdString(c)                                                    // 0xd3a880
    if response.Id != "" { id = id + "|" + response.Id }                              // 0xd3a891-0xd3a8b4（concatstring3）
    reply := entity.OpenaiNotStreamResponse{                                          // 0xd3a8de-0xd3aa03（栈上 168B）
        Choices: choices, Created: response.Created, Id: id,
        Model: intid.RequestModelString(c),                                           // 0xd3a8d9
        Usage:   response.Usage,                                                      // +0x50/0x58/0x60
        Messages: json.RawMessage(paramMsg), Context: json.RawMessage(datasets),      // @0xa18/@0xa30；Object 零值不回填
    }
    if response.Usage.PromptTokens > 0     { c.Set("prompt_tokens", response.Usage.PromptTokens) }     // 0xd3aa14
    if response.Usage.CompletionTokens > 0 { c.Set("completion_tokens", response.Usage.CompletionTokens) } // 0xd3aa59
    if response.Usage.TotalTokens > 0     { c.Set("total_tokens", response.Usage.TotalTokens) }        // 0xd3aaa0
    replyJson, _ := json.Marshal(reply)                                               // 0xd3aaf5（err 未检查）
    return replyJson, nil, 0                                                          // 0xd3ab04-0xd3ab64
}
```

## 错误分类与状态码映射表（P08 素材口径；文案全部 ELF .rodata 直读核对，readelf -S：.rodata Addr 0xeab000 / File off 0xaab000）

| # | 触发条件（坐标） | HTTP 状态关联 | errCode（十/hex，钉扎） | error 载体 | 文案（ELF 直读） | 日志 |
|---|---|---|---|---|---|---|
| 1 | getDomain 返回空串（0xd377f2→0xd38371） | 未发出 HTTP 请求 | **10132 / 0x2794** @0xd384ec | errors.fundamental | "未找到业务模型路由配置"（33B UTF-8 @0x1116397） | "request openai api route not found :" + modelType + apiKeyShort（36B @0x111a8c4） |
| 2 | getResponse err 且 msg 含 StatusText(429)="Too Many Requests"（0xd39d6c-0xd39d8f） | 语义关联 HTTP 429（上游文本匹配） | **10133 / 0x2795** @0xd39f93 | errors.New(err.Error()) | 原始 err 文本 | fmt.Sprintf("%s gpu busy", modelType)（11B @0x10f9367）+ msg |
| 3 | getResponse err 其余（0xd39fde-0xd3a1c5） | 无 | **10132 / 0x2794** @0xd3a17c | errors.New(err.Error()) | 原始 err 文本 | 仅当 msg **不含** "context canceled"（16B @0x10fde88）才打 "get openai not stream error:"（28B @0x110ee23）+ msg |
| 4 | resp.Body==nil（0xd38bf0→0xd39c32） | 已有响应但体缺失 | **10132 / 0x2794** @0xd39cf1 | errors.fundamental | "model body error body null"（26B @0x110bf31） | "get openai not stream response b…"（1 参 @0xd39c6e） |
| 5 | io.ReadAll err（0xd38c92→0xd38c9b） | 无 | **10132 / 0x2794** @0xd38df1 | errors.New(err.Error()) | 原始 err 文本 | "get openai not stream response read body err"（44B @0x1124c38）+ resp.StatusCode |
| 6 | json.Unmarshal(OpenaiNotStreamResponse) err（0xd38fee→0xd39a5e） | 无 | **10134 / 0x2796** @0xd39baa | **errors.Wrap(err, "unmarshal openai not stream response err" 40B @0x11201ef)** | wrapped err | "unmarshal openai not stream response is error message "（54B @0x112d0de）+ body + errMsg |
| 7 | Choices 空 + errorResponse Unmarshal err（0xd3906a→0xd39070） | 无 | **10134 / 0x2796** @0xd3921b | errors.New(body 原文) | 响应原文 | 同 54B 串 + body + errMsg |
| 8 | Choices 空 + Error.Code=="429"（0xd39265-0xd39298→0xd3987e） | 上游业务码 429 | **10133 / 0x2795** @0xd39a12 | errors.New(body 原文) | 响应原文 | fmt.Sprintf("%s gpu busy", modelType) |
| 9 | Choices 空 + Error.Code=="content_filter"（0xd392a6-0xd392e0） | 无（内容安全） | **10136 / 0x2798** @0xd39471 | errors.New(body 原文) | 响应原文 | "hit azure content management policy"（35B @0x1118f00）；副作用 c.Set("third_risk",true) @0xd39317 |
| 10 | Choices 空 + Error.Message==""（0xd394be→0xd396e5） | 无 | **10135 / 0x2797** @0xd39831 | errors.New(body 原文) | 响应原文 | "unmarshal openai not stream response empty"（42B @0x1122711）+ body |
| 11 | Choices 空 + Error.Message≠""（0xd394c9-0xd396a7） | 无 | **10137 / 0x2799** @0xd3969b | errors.New(body 原文) | 响应原文 | 54B 串 + body + " channel:"+Channel-Id 响应头（10B @0x10f86aa，Header@resp+0x38 @0xd394d1） |
| ✓ | 成功（Choices>0 清洗完成） | — | **0** @0xd3ab04 | nil | — | LatencyLog/QpsCountLog/c.Set×5 副作用 |

调用方侧 HTTP 映射（B13 交叉，非本函数）：processModelGenerateNotStream 将 errCode 10146/10133/10143 → http 429；本函数 #2/#8 产出的 10133 即该映射的上游来源之一（FUNC-0xe03ee0 analysis.md「错误码特判」行）。

## 请求/响应 JSON 字段表（DWARF 直读；与 B1 CompletionsParam 口径一致：结构体 DIE 偏移+字段偏移逐项核对）

**请求体（发往上游；body=modelParam）** 常规路径字节级透传不解析；仅 S4 双条件命中时按 `OpenaiModelParams`（264B，DIE 0x1750b2）重组：

| 字段 | 偏移 | 类型 | 字段 | 偏移 | 类型 |
|---|---|---|---|---|---|
| Model | 0 | string | Stream | 168 | bool |
| Messages | 16 | []…（0x170212） | Stop | 176 | interface{} |
| Functions | 40 | []FunctionStruct | N | 192 | int |
| FunctionCall | 64 | interface{} | Logprobs | 200 | bool |
| Tools | 80 | []…（0x16f26b） | TopLogprobs | 208 | int |
| ToolChoice | 104 | interface{} | Seed | 216 | int |
| MaxTokens | 120 | int | ExtraBody | 224 | 0x94f3e |
| Temperature | 128 | float64 | ChatTemplateKwargs | 232 | interface{} |
| TopP | 136 | uint | User | 248 | string |
| TopK | 144 | int | （FrequencyPenalty 152 / PresencePenalty 160：uint） | | |

改写内容仅一项：`Model="responsibility"`（0xd37b38，14B @0x10fc691）。

**成功响应解析结构 `OpenaiNotStreamResponse`**（168B，DIE 0x176c0d）：

| 字段 | 偏移 | 类型 | 说明 |
|---|---|---|---|
| Choices | 0 | []OpenaiNotStreamResponseChoices（len@8/cap@16） | len==0 触发 S12 错误分类 |
| Created | 24 | int64 | 重组透传 |
| Id | 32 | string | 重组为 requestId+"\|"+Id |
| Model | 48 | string | 重组替换为 RequestModelString(c) |
| Object | 64 | string | 解析可入、重组不回填（零值） |
| Usage | 80 | OpenaiNotStreamResponseUsage（40B） | 见下 |
| Messages | 120 | json.RawMessage（0x95dcf） | 重组=ParamMessageOuterString(c)（json.Valid 过滤） |
| Context | 144 | json.RawMessage | 重组=ResponseDatasetsInfoString(c) |

**Choices 元素 `OpenaiNotStreamResponseChoices`**（144B，DIE 0x1766dd）：Message@0（96B）、FinishReason@96（string）、Index@112（int）、Logprobs@120（0x95dcf）。
**`OpenaiMessage`**（96B，DIE 0x1756f0）：Role@0（string）、**Content@16（interface{}——本函数类型三岔处）**、ReasoningContent@32（string）、FunctionCall@48（interface{}）、ToolCalls@72（interface{}）。
**`OpenaiNotStreamResponseUsage`**（40B，DIE 0x175882 区）：CompletionTokens@0、PromptTokens@8、TotalTokens@16、PromptCacheHitTokens@24、PromptCacheMissTokens@32（asm 读 +0x50/+0x58/+0x60 = Usage@80+0/8/16 ✓）。

**错误响应结构 `OpenaiNotStreamErrorResponse`**（32B，DIE 0x16d77a）：Error@0 → `OpenaiNotStreamError`（32B，DIE 0x16d617）：Code@0（string）、Message@16（string）。asm 取用 [err+8]（Code.len）@0xd3927c、[err+0x18]（Message.len）@0xd394be ✓。

**重组 reply**：同 OpenaiNotStreamResponse 形状（栈上 @RSP+0x9a0），Object 恒零值；Marshal 后作为 RawMessage 返回给 chat_service（消费链：processMainNotStream FUNC-0xe0d540 对 reply 再 Unmarshal，B13 已析）。

## 接口/Goroutine/Channel/Defer/Panic（Go 专项）

- **interface 间接调用**：gin_core.Context（Set=itab fun+0x170 @0xd3783d/0xd3795d/0xd39317/0xd3a597/0xd3aa46/0xd3aa8b/0xd3aad5；Header=fun+0xb0 @0xd382e0）；error.Error（itab fun+0x18 @0xd39d55/0xd39e0f/0xd39ef2/0xd39077/0xd39a75）；io.Reader（convI2I 0xfa5aa0 @0xd38c80）；context.Context（backgroundCtx itab 0x1b007b0 @0xd37c3c）；http.RoundTripper（modelTransport 装入 setting.Transport，itab 0xf293e0 @0xd37cd3，实际由 beego 内部调用）；FilterChain func 值（beego 内部）。本函数自身入口即被 Repo 接口 itab fun+0x38 间接调用（见身份表）。
- **goroutine/channel**：**无**（无 go/chan/chansend；对照流式版 GetResult 的 goroutine 形态——本函数同步一次性返回）。
- **defer ×2**（均为 deferprocStack 栈分配 + 出口统一 runtime.deferreturn 14 处）：#1 WithTimeout cancel @0xd37c6f；#2 func1(resp.Body.Close) @0xd38c50（funcval 静态捕获 Body iface → FUNC-0xd3ae40）。
- **panic 位点**：切片越界守卫 runtime.panicSliceB ×2（0x474120 @0xd3adb3/0xd3adc0）+ panicSlice 族第三处（0x4741a0 @0xd3adc8），均集中在 S7 透传拷贝与 S13 内层拼接的边界检查；morestack 尾 @0xd3adce/0xd3adf6。
- **静态竞争嫌疑（P10）**：本函数内**无新增候选**——无共享可变状态写入；读全局 modelTransport @0x2262b38、prom.Wrapper @0x22623b0、静态 true 装箱 @0x2212ac8 均只读（Transport/std 单例并发安全按 stdlib 契约）。观察项（非竞争）：① S13 Content 为 map[string]interface{} 时按 Go map 迭代序随机拼接，**同输入结果顺序不稳定**（0xd3ac33-0xd3ad4f）；② modelTransport 的 DialContext 侧（hostsFirstDialContext/lookupLocalHosts，组 a FUNC-0xd33ba0/0xd33d80）若含共享可变结构则为候选，留组 a 判定；③ 入站头双遍迭代间 c.Header() 返回的 map 未加锁快照（单 goroutine 内安全，登记备查）。

## 关键证据坐标（速查）

| 事实 | 坐标 |
|---|---|
| 模型名 31B/改写名 14B | 0x1112a14 / 0x10fc691（ELF 直读 ✓） |
| 前缀二选一 | "openai_model"@0x10fa73d / "so_model"@0x10f5b77 @0xd377da/0xd377a4 |
| 超时键/缺省 | "openai_model_not_stream_timeout"@0x111309e；600 @0xd379db/0xd37a13 |
| 5 个请求头 | Content-Type@0xd37d33；Authorization@0xd37df2；360GPT-Organization@0xd37f12；u-request-id@0xd3802a；Zhinaoextra-* @0xd388c2/0xd38922 |
| Prometheus 模块名 | "openai_not_stream"@0x11001af @0xd38192 |
| 11 个 errCode 装载 | 0x2794@0xd384ec/0xd38df1/0xd39cf1/0xd3a17c；0x2795@0xd39a12/0xd39f93；0x2796@0xd3921b/0xd39baa；0x2797@0xd39831；0x2798@0xd39471；0x2799@0xd3969b |
| c.Set 键族 | dst_url@0x10f4231；real_model@0x10f8222；model_cost@0x10f820e；third_risk@0x10f8218；prompt_tokens@0x10faed6；completion_tokens@0x10ff599；total_tokens@0x10f9d71 |
| Repo 接口 itab fun+0x38→本函数 | fun 数组 VA 0x1b06b00（fun[4]=0xd376c0），itab 基 0x1b06ae8 |
| defer funcval | 0xd38c19 `LEA RBX,[0xd3ae40]` → FUNC-0xd3ae40 |

## 未决问题

1. **getDomain 内部语义**（路由表来源、domain 拼装）归组 a FUNC-0xd33f40；本报告仅钉扎调用契约（r, c, prefix∈{"openai_model","so_model"}, modelType → string，E2 寄存器重建）。
2. **GetCnf 返回结构中被读 3 字段的具体名称**（map[string]int 超时表 / string saesKey / bool useSaes）：duffcopy 按值装载后按栈偏移取用（[RSP+0xc90] hmap、[RSP+0xd38/0xd40/0xd49]），Ghidra 未给字段名 → 字段角色为**推断（B 级）**。待 P08 config_dictionary 以 B14 FUNC-0x8c0640 已恢复的 configs.Config 608B 布局核对；注意 B14 列出的 9 个顶层字段中无 map[string]int，GetCnf 返回类型本身也待与 configs.GetCnf（FUNC-0xd17160）报告核对。
3. **接口名 `openai_model_repo.Repo`**：类型名串在名字池与 *openai_model_repo.repo 相邻直读（E1），itab 结构（inter 0x1021ac0/_type 0x1076700）直读；但 nameoff→VA 换算未逐字节闭环（moduledata types 基址未解）→ 名字绑定 **推断（B 级）**，槽位绑定 **实证（A 级）**。
4. http.Response 实测偏移 Body@+0x40/0x48、Header@+0x38、StatusCode@+0x10（@0xd38be9/0xd38c00/0xd394d1/0xd38c9b 区）与 go1.21.5（DWARF producer）stdlib 布局的字段对应未逐字段核对——本报告按实测偏移记录，不影响语义结论。
5. QpsCountLog/LatencyLog 的参数序（modelType, name, key, float64, flag）为寄存器/栈重建**推断（B 级）**；go-lego prometheus 包语义归第三方分析批次。
6. S13 map 分支拼接顺序不确定性（迭代序随机）是否被上游生产方约束（Content 是否实际产出 map 形态）待上游链（B10-B13 中间件族）核实。
7. 上下游 JSON 契约的运行时行为对照（正常/边界/错误/超时/非流式）按 AGENTS §12 留验证阶段；本报告为静态语义。

## 证据分级

E1 ELF 字符串/符号/itab 数据直读（nm+readelf+rodata）；E2 asm 2444 指令+伪代码逐坐标（decompile=OK，Ghidra 12.2）；E3 DB v1.2 确定边 60 出边+caller_count=0+B13 交叉调用点（0xe04385/0xe04600）；E5 DWARF 五结构 DIE+ELF rodata/itab 直读+B13 消费契约三方交叉。
