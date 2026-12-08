// Reconstruction of app/internal/web/repository/api_repo/openai_model_repo
// — MOD-022（P07-B37 全四波实施轮：传输/助手族 7 函数 + Repo 接口/repo 载体包骨架类型面，
// repos 业务层放量批第四例；第二波 GetResult 流式族 11 函数；第三波非流式主路径
// GetResultNotStream 双函数 + UploadFile 三函数；第四波收批——嵌入/图片双函数 + 文件族
// 四方法 12 函数 + Repo 第 9 方法/var _ Repo 断言，37 函数全量 R06）。深度 R02..R06：
// 真实源码实现 + 包级真实行为测试（repo_result_test.go）。
//
// 语义依据（P06-B17 五件套，逐函数坐标见各函数头注释）：
//
//	analysis/function_reports/FUNC-0xd33ae0, FUNC-0xd33ba0, FUNC-0xd33d80, FUNC-0xd33f40,
//	FUNC-0xd36e80, FUNC-0xd375c0, FUNC-0xd40920/
//	    {analysis.md, disassembly.asm, metadata.json, evidence.json, pseudocode_ghidra.c}
//
// 函数序（DWARF decl 行号序，与原源文件布局一致）：glob..func1:50 / init:57 /
// hostsFirstDialContext:62 / lookupLocalHosts:73 / getDomain:107 / GetResult:122 /
// getFreeEndpoint:288 / removeImageMarkdown:338 / GetResultNotStream:350 /
// GetEmbeddingResult:525 / GetImagesGenerationsResult:561 / UploadFile:598 / ListFiles:651 /
// RetrieveFile:690 / DeleteFile:727 / RetrieveFileContent:764（含各闭包 decl 行见尾注释块）。
//
// ── 关键判定（报告逐条落实+ELF 直读勘误）─────────────────────────────────────────
//
//  1. Repo 接口方法集全量直证（B37 第四波收口，缩口解除）：goresym Types VA 0x1021ac0
//     Interface Reconstructed（9 业务方法+i()）+ go:itab.*repo,Repo @0x1b06ae8（ELF .rodata
//     直读：inter=0x1021ac0/type=0x1076700，fun[0..8]=DeleteFile/GetEmbeddingResult/
//     GetImagesGenerationsResult/GetResult/GetResultNotStream/ListFiles/RetrieveFile/
//     RetrieveFileContent/UploadFile 字母序逐项，fun[9]=0x4101a0 runtime.unreachableMethod=i()
//     空方法链接器置换——源码落 i()，与 B35 sensitive_word_repo 同形）。方法签名参数名 =
//     各函数 Ghidra 伪码头 DWARF 原型直读（fileId/purpose/modelType/modelParam/replySig/
//     replyChan/fileInfo/fileHeader/model/input）。第 9 方法 GetEmbeddingResult 随
//     bert_model_entity 包（本波前置批）补入，签名=DWARF 原型 :525 逐字——首返回
//     bert_model_entity.OpenaiEmbeddingsResponse 72B 结构值（与余 8 方法 RawMessage 形态
//     分叉，goresym Func 类型 0xfb7dc0 直证）；9/9 齐后补 `var _ Repo = (*repo)(nil)`
//     编译期断言（R4V 措辞勘误的「临时不完整」态就此解除）。
//
//  2. repo 载体双字段：goresym Types VA 0xff2f20 Struct（cache cache.Repo @0x00 /
//     admManageApi adm_manage_api_repo.Repo @0x10）；getDomain asm [r+0x10]/[r+0x18] 接口双字
//     读取互证（0xd33f7f/0xd33f83）。admManageApi 类型跨包接口含未导出 i()，赋值方需实现
//     adm 全方法集（adm_manage_api_repo 已交付面）。构造函数不在 37 函数内亦无独立符号（nm
//     穷举）：注册期构造被编译器整体内联（B35 判 3 同形缺口），如实登记不编造；测试以包内
//     字面量 &repo{} 构造（等价形态）。
//
//  3. defaultDialer ELF 静态直读（勘误报告推断 B）：nm -S 直证包级符号 @0x2242168 尺寸 8B
//     （指针形态 *net.Dialer），指向 .data 静态结构 @0x2253840——Timeout@+0x00=30000000000
//     （30s）、KeepAlive@+0x40=30000000000（30s），FallbackDelay@+0x38=0，其余字段全零
//     （ELF 字节直读）。字段身份以二进制自身 DWARF 为权威（debug/dwarf 提取 net.Dialer
//     112B：FallbackDelay@+0x38、KeepAlive@+0x40、mptcpStatus@+0x68，go1.21.5 相符）。
//     即 var defaultDialer = &net.Dialer{Timeout: 30s, KeepAlive: 30s} 静态合成初始化：
//     零代码路径（init 仅 16 指令只写 modelTransport 互证），链接器落 .data。
//     报告面「初值应为零值 Dialer——推断 B，未逐字段核验」按 ELF 直读修正；
//     复核 P1 勘误：初版将 +0x40 的 30s 误判作 FallbackDelay（按非二进制源的字段序推断），
//     KeepAlive 才是 +0x40 字段——已按 DWARF 修正落码与测试。
//
//  4. init（FUNC-0xd40920）/glob..func1（FUNC-0xd33ae0）= 包级 var 装配对：源码形态
//     `var modelTransport = func() *http.Transport {...}()`——编译器将闭包编为 glob..func1
//     （decl :50）、将赋值编入 init（decl :57，合并 init 体恰为 CALL 闭包+写屏障存全局 16 指令，
//     0xd4092a/0xd4094b）。显式空 init() 与纯 var 装配在 asm 上不可区分（合并后体相同），
//     源码按 var 装配落码（MOD-008 log.go:79 init/包级 var 载体拆分形态先例），不编造空 init。
//     闭包语义三方一致（asm+伪代码+ELF funcval）：Clone DefaultTransport（itab 断言 0x1af7200，
//     失败 panicdottypeI 0xd33b8a）→ tls.Config{InsecureSkipVerify:true}（newobject 0x10c5320，
//     [t+0xa0]=1）→ DialContext=hostsFirstDialContext（静态 funcval 0x19c1270 ELF .rodata 直读
//     内容=0xd33ba0，无捕获）。产物 modelTransport @0x2262b38（nm B）由 GetResult @0xd347b0
//     每请求读取（后续波次消费点）。
//
//  5. getDomain scene 死参（E2 直接观察，报告未决 1 如实落码）：入口仅 spill RAX/RBX/RCX/R8/R9
//     （0xd33f52-0xd33f6b），第 3 参 scene（RDI/RSI）全程零读取；路由外层键=第 4 参 modelType
//     （mapaccess2 键 [RSP+0x60/0x68]）。四个调用点传入的 scene 静态串（openai_model/so_model）
//     在编译产物中被丢弃——源码意图（按 scene 分组）与编译行为（按 modelType 键）分叉，函数
//     签名按 DWARF 原型保留 scene 形参，登记 issue 跟踪（P09 数据映射确认 GetModelRoute 键空间）。
//     intid.ApiKeyString 双调用点（0xd33fd5/0xd34002）+ mapaccess1 双查找——编译器未缓存，
//     源码逐点调用形态如实保留（UniSensitive AppString 双调用点同形先例）。
//
//  6. getFreeEndpoint（1856B，本波最复杂）：①JSON 往返借局部 rateLimitCfg
//     map[string]struct{ApiUrl string `json:"api_url"`}（匿名结构 tag 由 Ghidra 类型名直证
//     `struct_{_ApiUrl_string_"json:\"api_url\""_}`），map 为调用栈局部（内联 makemap+fastrand
//     hash0 实证），非跨调用缓存；②配置源 GetCnf().OpenaiResource[modelType] 缺省 "default"
//     键（configs.OpenaiResourceCfg 112B 与 openai_model_entity.ApiKeyBaseUrl 112B 逐字段同
//     布局同 JSON tag——Marshal 产物可被 []ApiKeyBaseUrl 反序列化，E5 双源）；③oneapi 渠道过滤
//     （len==6 CMP 先行+memequal）按 OrganizationId mapassign_faststr 去重（runtime.wbMove 112B 静态类型特化——复核 P3 符名勘误）；④
//     选择循环 mapiterinit 后单元素直落（无 mapiternext、无回跳——break 编译形态），选中值
//     ApiBase 空回退 OrganizationId；⑤rand.Intn(2) 在选中渠道 ApiKey 切片随机取一条——
//     len(ApiKey)<2 时 panicIndex（0xd37528 JNC 0xd3756b）：len=0 恒 panic、len=1 五成概率
//     （报告风险点/P10 候选，测试以 recover 钉扎 len=0 恒 panic 面）；⑥maxToken 第 4 参全程
//     未消费（E2：R8 无 spill/读取）——预留参数如实保留。Quota/Tpm/Rpm/ContentFilter 字段
//     随 JSON 往返携带但零消费——"空闲度" 判定未实现，仅随机选键（报告未决 2 如实登记）。
//
//  7. lookupLocalHosts：/etc/hosts 路径串 ELF 直读（0x10f7fb6/10）；逐行 Split("\n")（genSplit
//     sepSave=0 n=-1 形态）→ TrimSpace → 空行/首字节 '#'(0x23) 跳过 → Index("#") 行内注释
//     截断（越界 panicSliceAlen 为编译器守卫，静态不可达）→ Fields → 字段数>1 时对除首列外
//     全别名 EqualFold 匹配，命中返回首列（IP）。大小写不敏感=hosts 语义。
//
//  8. hostsFirstDialContext：SplitHostPort 错误→defaultDialer 直拨原地址（0xd33bed JNZ
//     0xd33ceb）；hosts 命中改写 addr：IndexByte(ip,':')<0（0x3a 立即数）→ concatstring3(ip,
//     ":",port)，含冒号（IPv6 字面量）→ concatstring4("[",ip,"]:",port)（"["@0x1aedc68 1B、
//     "]:"@0x10e8e3f 2B，ELF 直读）。defaultDialer.DialContext 方法值调用（0x55e240）两处
//     （0xd33ce0 命中/改写路径、0xd33d20 错误路径）。
//
//  9. removeImageMarkdown：正则模式 ELF 直读 `!\[.*?\]\(.*?\)`（0x10fd824/15）；每次调用
//     重新 MustCompile（非包级缓存正则——功能正确、重复编译开销，性能观察如实登记）；替换串
//     零串；三段清洗=完整图片语法删除 + 残留 "![" 两字节前缀（0x5b21 小端立即数，len>=2 先行）
//     切除 + 残留 "!"（0x21）单字节前缀切除；panicSliceB 两处为编译器下标守卫（len 已先判，
//     静态不可达）。GetResultNotStream @0xd3a2eb 唯一入边（第三波已消费）。
//
//  10. GetResultNotStream（FUNC-0xd376c0，14208B 槽位/2444 指令，本模块最大业务函数；闭包
//     FUNC-0xd3ae40=defer#2 方法值编译件，repo_result.go:428）逐项判定（全部本包 asm 独立
//     复核，非转抄报告模板）：
//     (a) beego httplib 直用（sensitive_word_repo 同面独立复核）：NewBeegoRequestWithCtx
//     @0xd08240/Body @0xd08580/getResponse @0xd09920 调用边 symtab 直证；Response() 单行
//     包装内联后直呼 getResponse（asm CALL 0xd09920 @0xd38bd8）。
//     (b) setting.Transport 写入裁定为 SetTransport 内联：asm 直写 [req+0x58/0x60] iface 双字
//     （itab RoundTripper 0x1af7200 @0xd37cf1 + 全局 [0x2262b38] @0xd37cea）零 CALL——
//     beego v2.1.6 SetTransport 为单行字段写 setter（httplib.go 亲读），必内联；直接字段
//     源码形态不可编译（BeegoHTTPRequest.setting 非导出）。
//     (c) FilterChain 装配裁定（外审重点核验项）：asm 0xd3812e-0xd382c8 = 方法值 funcval
//     装配（newobject 0xfd9fe0 写 0xd257c0 + 捕获 pb @0xd381c8）+ pb 两字段（Api=domain
//     @0xd38158/Module="openai_not_stream" 17B @0x11001af）+ AddFilters 内联体（读
//     [req+0x88/0x90/0x98]=setting.FilterChains、growslice 0x4556e0 容量分支 @0xd381f8/
//     0xd38211、typedslicecopy 0x418c60 @0xd38268、写回+写屏障）——与 beego v2.1.6 上游
//     httplib.go AddFilters 单行 append setter 逐字对齐（模块缓存亲读）。源码裁定
//     `client.AddFilters(pb.FilterChain)`（adm_manage_api_repo/sensitive_word_repo 两先例
//     同形裁定）；报告伪源码 `client.setting.FilterChains = append(...)` 不可编译（跨包
//     访问非导出字段），按 asm+上游证据裁定勘误。
//     (d) 四请求头 + Zhinaoextra 透传 + saes 覆写形态与 sensitive_word_repo 逐字同形：
//     GetRequest().Header[CanonicalMIMEHeaderKey(key)] = []string{value}（mapassign_faststr
//     0x417e60 ×5，req 指针链 [client+0x10]+0x38 逐点重载×4——源码逐语句 GetRequest() 形态
//     直证）；透传循环双 memequal（0xd388d6/0xd3892e）=HasPrefix+TrimPrefix 内联形（wave-1
//     GetResult 同形），vv[0] 仅首值；入站头 h 经 Header.Clone 内联展开（nv 累计+makeslice+
//     makemap hint=len(h)+sv[:n:n]，@0xd38536-0xd387fd，wave-1 同形）。
//     (e) saes 覆写条件勘误（asm 直读修正报告伪源码）：0xd38a73-0xd38aa9 仅双条件
//     modelType memequal(31B) + saesApiKey len TEST——零 useSaes 复测（对照 S4 改写分支
//     0xd37a60 明确 TEST R8B useSaes）。源码落 `modelType == "360gpt-turbo-32k-responsibility"
//     && saesApiKey != ""`（wave-1 GetResult Saas 覆写同形）；报告伪代码多写的 useSaes &&
//     不落码。语义分叉披露：cfg.SaasApikey 非空且 useSaes=false 时二进制仍覆写 Authorization。
//     (f) 错误码族（asm 立即数逐个复核，共 11 装载点）：0x2794=10132×4（路由缺失 @0xd384ec/
//     读体错误 @0xd38df1/Body 空 @0xd39cf1/发送默认 @0xd3a17c）、0x2795=10133×2（S12
//     Code=="429" @0xd39a12/S9 429 文本 @0xd39f93）、0x2796=10134×2（双 Unmarshal 失败
//     @0xd3921b/0xd39baa）、0x2797=10135 @0xd39831、0x2798=10136 @0xd39471、0x2799=10137
//     @0xd3969b——十进制换算与报告面一致；与 wave-1 GetResult 初版已交付码值（10100/10101/
//     10102/10104/10105）相差 0x20 偏移，该分叉系 FUNC-0xd340c0 报告面十六进制换算误差
//     带入（其 asm 同为 0x2794 族=10132 族，GetResult asm @0xd349d7/0xd357fe/0xd35bbc/
//     0xd35d5d/0xd35ea7/0xd3608f 直证；chat_service 侧 10133→HTTP429 映射 B13 交叉印证）。
//     本函数按 asm 落 10132 族；GetResult 码值勘误经主会话独立复核（同三证）裁定成立，
//     已随 R4W 轮修正 GetResult 五返回点+头注+wave-2 测试断言（详见其头注 R4W 勘误块）。
//     (g) S12 Code=="429" 比较系运行时 strconv.FormatInt(http.StatusTooManyRequests, 10)
//     调用（0x48d160 @0xd3926f，EAX=0x1ad/EBX=0xa）——编译器不折叠，源码按调用形态落码
//     非字面量 "429"。S9 429 文本同源 http.StatusText(0x1ad)（0x7b6660 @0xd39d6c）。
//     (h) reply.Usage 逐字段装配（asm 直读修正报告伪源码 Usage: response.Usage 整体拷贝）：
//     @0xd3a987-0xd3a9a3 仅拷 Completion/Prompt/Total 三字段（24B）——Usage 结构后两字段
//     PromptCacheHitTokens/PromptCacheMissTokens 不回填（duffzero 后零值）。源码按组合
//     字面量三字段落码。
//     (i) 超时/责任模型配置三字段与 wave-1 GetResult 同槽：GetCnf 副本基 0xb98，ConstCfg
//     +0xf8=248 mapaccess2("openai_model_not_stream_timeout" 31B，缺省 600，v>0 才采纳
//     @0xd37a11 JG)、SaasApikey +0x1a0=416（CMOV len 归一化 @0xd37a3a）、
//     UseAscendSafetyReplyModel +0x1b1=433——configs.Config 字段偏移逐一吻合。
//     (j) S10 Body 空日志文案 ELF 直读全文勘误：0x1af55f0 → "get openai not stream response
//     body empty"（41B @0x112157b），报告面截断作 "…b…"。
//     (k) 闭包谱系：defer#2 = `defer resp.Body.Close()` 方法值编译件 FUNC-0xd3ae40（funcval
//     {0xd3ae40, Body.tab, Body.data} @0xd38c19-0xd38c50，repo_result.go:428，22 指令，
//     fun[0]=Close 单方法 itab 槽 + panic-argp 编译器样板）——折叠落码 defer 语句（B28/B35
//     折叠先例）；defer#1 = defer cancel()（deferprocStack @0xd37c6f，14 出口统一
//     deferreturn）。
//
//  11. UploadFile（FUNC-0xd3c860，4160B 槽位/730 指令；闭包 FUNC-0xd3d900/0xd3d8a0=两分支
//     defer res.Body.Close() 方法值编译件，repo_result.go:633/642）：
//     (a) 传输面=裸 net/http（asm 独立裁定，非转抄报告）：new(http.Client) @0xd3cd35 +
//     http.NewRequestWithContext(context.Background(), "POST",
//     "https://api.moonshot.cn/v1/files" 32B @0x11148a5, payload) @0xd3cd79(0x7a0980) +
//     client.Do(0x761960) @0xd3d097——零 NewBeegoRequestWithCtx/AddFilters/sse 调用边；
//     与流式（r3labs/sse）/非流式（beego httplib）三分天下，Moonshot 文件链路直连不经
//     getDomain 路由池。
//     (b) purpose 形参编译期死值（入口 spill 仅 RBX/RCX/R8/R9/R10，RDI/RSI 零 spill 零读取
//     ——按 DWARF 原型保留形参）；multipart 字段 purpose 硬编码 "file-extract"
//     （0x10fa761/12B @0xd3ca19）——入参 purpose 不入请求体。
//     (c) multipart 面：multipart.NewWriter(payload)（randomBoundary 0x746c80 @0xd3c97a，
//     w/boundary 双赋值内联）+ WriteField("purpose","file-extract") @0xd3ca19 +
//     CreateFormFile("file", filepath.Base(fileHeader.Filename)) @0xd3ca4c + io.CopyBuffer
//     (0x481180 @0xd3ca98，buf nil) + Close(0x747820 @0xd3cbe6)。
//     (d) 头部两形态（asm 直读）：Authorization = Header.Add（Canonical 0x741300 @0xd3cee0 +
//     mapassign 0x417e60 @0xd3cefa + growslice append @0xd3cf29——append 追加形）；
//     Content-Type = Header.Set（[1]string newobject 0xf4d800 @0xd3cfec + mapassign
//     @0xd3d044——单值覆写形），值=writer.FormDataContentType()（0x746be0 @0xd3cfa0）。
//     (e) 串头分配勘误（asm 直读修正报告面）：Do 错误分支 log 串头 0x1af56f0→"file upload
//     request upload interface do request error "（54B @0x112d114）+ Wrap msg
//     0x112c299/53B → 10804 @0xd3d801；两条 ReadAll 错误路径（200/非 200 分支）共用
//     0x1af5700→"file upload request upload interface get response error "（56B
//     @0x112e899）+ Wrap msg 0x112dcd6/55B → 10805（@0xd3d25a/@0xd3d62c）——报告面
//     「非 200 读错=0x1af56f0、Do=0x1af5700」恰好写反，按 asm 坐标 0xd3d1aa/0xd3d57c
//     （0x1af5700）与 0xd3d751（0x1af56f0）修正。非 200 成功读体分支：log 串头
//     0x1af5710 与 errors.New msg 0x112b8eb/52B 同址复用（52B 含尾空格，"file retrieve
//     request upload interface code not 200 "）→ 10805 @0xd3d420。
//     (f) 错误码族：10801（CopyBuffer @0xd3cb9a）/10802（writer.Close @0xd3ccea）/10803
//     （NewRequestWithContext @0xd3ce7a）/10804（Do @0xd3d801）/10805（两 ReadAll
//     @0xd3d25a/0xd3d62c + 非 200 @0xd3d420）；成功 0（200 分支读体成功 @0xd3d670）。
//     R4W 复核 P1 勘误：初版 10769..10773 系 FUNC-0xd3c860 报告面十六进制换算误差带入
//     （10769=0x2a11≠0x2a31，报告 analysis.md 多行「10769…code 0x2a31」同行自相矛盾，
//     evidence.json 仅钉 hex 正确；本波任务简报同样携带该误差）——对抗复核三证独立裁定
//     （ELF objdump 七坐标 0x2a31..0x2a35 直读/code.go:266-270 早已登记 10801..10805 全表
//     无 1076x 段/0x2a31=10801 算术）后随轮修正七返回点+判 11f 本块+测试断言。
//
//  12. GetEmbeddingResult（FUNC-0xd3aea0，560 指令）/GetImagesGenerationsResult
//     （FUNC-0xd3bba0，536 指令）嵌入/图片双函数（第四波，判定全链各函数头注）：
//     (a) 传输面=beego httplib（逐边独立复核非转抄）：NewBeegoRequestWithCtx 0xd08240/Body
//     0xd08580/Bytes 0xd0a560 调用边直证——嵌入族 context.Background 直入无 WithTimeout
//     （超时走 SetTimeout，(b)），图片族 WithTimeout ctx 传入（可配超时+defer cancel，(e)）。
//     (b) SetTimeout(5s,5s) 静态写（嵌入族）：asm 单常量 0x12a05f200 @0xd3b523 装载后双存
//     [req+0x38]/[req+0x40]（beego BeegoHTTPSettings UserAgent@0/ConnectTimeout@0x10/
//     ReadWriteTimeout@0x18、setting@req+0x28 上游 setting.go 亲读核对；判 10b Transport
//     偏移同表互证）——SetTimeout 双字段 setter 必内联；报告面「req.Setting.ConnectTimeout=…」
//     直写形态不可编译（跨包未导出字段），勘误按 setter 落码。
//     (c) AddFilters 装配形态与判 10c 同构：newobject 0xfd9fe0+FilterChain_fm 0xd257c0+
//     builder 0xff3100+Module 捕获（"openai_embeddings" 17B@0x11001c0 / "openai_images_
//     generations" 25B@0x110a990 ELF 直读）+内联 append（growslice/typedslicecopy）——报告面
//     NewPrometheusBuilder(api,…) 系简写（httplib_filter 包无该构造函数，B36 交付面直证），
//     按组合字面量+方法值落码。
//     (d) 差异面：嵌入族零 SetTransport（asm 全文零 [0x2262b38]/0x1af7200 读——beego 缺省
//     传输+5s 超时）；图片族 SetTransport(modelTransport) 内联（判 10b 同构）。双族仅双头
//     （Content-Type/Authorization，无 org/request-id 头）；嵌入族 Authorization 键取
//     getFreeEndpoint 第二/三返回（Channel 首返回零保存 @0xd3b1c2 区重载直证——报告伪码
//     「apiBase,apiKey,_ :=」三绑定序与返回序错位，勘误按 `_, apiBase, apiKey :=`）。
//     (e) 图片族 defer cancel（勘误报告伪码「三路径显式 cancel()」）：open-coded defer
//     形态——cancel funcval [RSP+0x780]+武装标志 [RSP+0x207]=1 @0xd3bf10/0xd3bf18，三出口
//     统一清零后调用（0xd3c786/0xd3c5b0/0xd3c70a）；10702 出口 Wrap @0xd3c6c1 先于 cancel
//     @0xd3c70a——显式调用不可编译为此序，defer 落码。
//     (f) 图片族 "%s gpu busy" Sprintf 双调用（0xd3c400 log + 0xd3c54c Wrap msg，编译器零
//     CSE）——报告伪码 msg 单变量复用形态勘误，源码两处独立调用落码（getDomain ApiKeyString
//     双调用点同形先例）。429 判定=err 文本含 http.StatusText(0x1ad)（0xd3c380/0xd3c3a0）。
//     (g) maxToken 面：嵌入族=intid.PromptTokensInt(c)（0xd3b173）；图片族=0 编译期常量
//     （XOR R8D,R8D @0xd3bcf5——报告未决 4 按直读落定）；两族 Channel 返回均未消费
//     （getFreeEndpoint 判 6⑤ 风险点同源）。
//     (h) 错误码族（asm 立即数亲手换算+code 表交叉核对，本波零勘误）：嵌入 0x27df=10207/
//     0x27e0=10208/0x27e1=10209（@0xd3b136/0xd3b8a0/0xd3ba76）；图片 0x29cd=10701/
//     0x29ce=10702（@0xd3c591/0xd3c6eb）——code.go:107-109/264-265 段在案；嵌入三错误路径
//     均回 *response 零值（72B MOVUPS 区直读），Unmarshal 错误为 errors.New 内联
//     fundamental（callers 0xa58220 直证）。
//
//  13. 文件族四方法（ListFiles 0xd3d960/DeleteFile 0xd3f120/RetrieveFile 0xd3e520/
//     RetrieveFileContent 0xd3fd20，482/493/493/490 指令，第四波；判定全链各函数头注）：
//     (a) 传输面=裸 net/http（UploadFile 判 11a 同面独立复核，非套用模板）：每调用新建
//     new(http.Client)（Transport 零值→http.DefaultTransport 全局读取面）+ context.Background
//     + http.NewRequestWithContext（0x7a0980）+ client.Do（0x761960）——零 beego/sse 调用边；
//     ListFiles GET 全量文件表/RetrieveFile GET /files/{id}/DeleteFile DELETE /files/{id}/
//     RetrieveFileContent GET /files/{id}/content（concatstring3，"/content" 8B@0x10f6057），
//     与 UploadFile POST 五路三分 Moonshot /v1/files 面。fileId 直拼无转义（url.PathEscape
//     不在出边，P10 候选）；出站无超时（零值 Client+Background——P10 挂起候选）。
//     (f) ListFiles purpose 死参勘误（var _ Repo 编译期断言揭出）：DWARF 原型
//     ListFiles(r,c,purpose string)+from_rtti_method 双源直证二参形态——FUNC-0xd3d960 报告
//     身份表/伪码漏载 purpose（asm 入口 RDI/RSI 零 spill 零读取=死参），判 11b UploadFile
//     purpose 同形保留；第一波接口声明（判 1 直读）本已正确，本波落码初版误从报告面照抄
//     单参形态，编译断言即时拦截。
//     (b) 错误码族（asm 立即数亲手换算+code 表核对，本波零勘误）：ListFiles 0x2a36=10806/
//     0x2a37=10807/0x2a38=10808；RetrieveFile 0x2a39=10809（NewRequest 与 Do 共用）/
//     0x2a3b=10811；DeleteFile 0x2a3c=10812/0x2a3d=10813/0x2a3e=10814；RetrieveFileContent
//     0x2a3f=10815/0x2a40=10816/0x2a41=10817——0x2a3a=10810 全族跳号系二进制事实
//     （code.go:275 已登记段位存在、无消费函数）；四坐标族逐函数 MOV 钉扎（10806..10817
//     各 @0xd3db8a/0xd3e77f/0xd3f37f/0xd3ff8b 区起）。响应体不解析整体 RawMessage 透传
//     （DELETE 确认 JSON/文件流同口径，RawMessage 仅容器语义）。
//     (c) Authorization=Header.Add(moonshotAuthorization)（Canonical+mapassign+growslice
//     追加形四方法同构）——静态 Bearer 字面量与 UploadFile 共用同 58B @0x112fa40 rodata
//     串（四方法+上传五调用点同址直证），§12 脱敏常量复用（判 11d 同款，密钥处置同
//     issue 跟踪）。
//     (d) 两分支 defer res.Body.Close() 方法值编译件（func1=非 200 路径 continuation/
//     func2=200 分支，各 22 指令 itab fun[0] 单方法槽+argp 样板）+ open-coded defer 机制
//     （deferBits [RSP+0x47] bit0/bit1、每出口手工清零调用——与图片族 [RSP+0x207] 同机制
//     不同槽位）：折叠 defer 语句落码（B28/B35/R4W 先例）。Do 错误出口 deferBits 未武装
//     （两 defer 均在 StatusCode 分支后）——源码序直证。
//     (e) 原源码 copy-paste 遗留串两处如实落码（ELF 直读证实非逆向歧义）：DeleteFile Do
//     错误日志 label="file delete request **retrieve** interface do request error "（56B
//     @0x112e8d1，同函数 wrap 为正确 delete 族 53B @0x112c2ce）；RetrieveFileContent 非 200
//     分支 ReadAll 错误 wrap=RetrieveFile 49B "file retrieve request retrieve get response
//     error"（@0x11294b2，同函数其余文案均 content 族）。非 200 日志 label 与 fundamental
//     msg 同址复用（46B/54B/50B/62B 四函数一致形态，UploadFile 52B 同款）——报告伪码
//     label 截断显示勘误（按 ELF 全文直读落码）。
//
// ── §12 注记：本文件无凭据形字面量、无内网地址字面量。"/etc/hosts" 为系统配置路径非内网
// 端点；"oneapi"/"default" 为渠道/路由键业务字面量；正则/日志文案全量 ELF 直读入源。
// UploadFile 与文件族四方法的 Authorization 值（二进制内嵌 58B "Bearer sk-…" @0x112fa40/
// 0x3a，五调用点同址直证）按凭据红线等长脱敏落码（moonshotAuthorization 常量，长度/前缀
// 形状可测、真实值不落盘）——字节保真让位于凭据红线，密钥处置登记 issue 跟踪；
// https://api.moonshot.cn/v1/files 及其派生路径（/v1/files/{id}[/content]）为上游业务端点
// 如实落码（api.moonshot.cn 公网端点非内网地址）。
//
// 依赖：app/internal/pkg/{cache,config,httplib_filter,intid,log}、app/internal/web/repository/
// api_repo/{adm_manage_api_repo,bert_model_repo/bert_model_entity,openai_model_repo/openai_model_entity}、
// app/pkg/r3labs/sse
// （Repo 签名面，MOD-038 已交付）、gin-core（DEP-082 类型面）、go-lego pkg/env（B35 判 6a
// 同机制）、go-lego prometheus（Wrapper 0x22623b0）、beego v2.1.6 client/httplib（DEP-003，
// GetResultNotStream 判 10）、标准库 bytes/context/crypto-tls/encoding-json/fmt/io/math-rand/
// mime-multipart/net/net-http/net-textproto/os/path-filepath/regexp/strconv/strings/time。
// go.mod/go.sum 零改动；不新增任何第三方依赖。
package openai_model_repo

import (
	"bytes" // GetResult bytes.NewBuffer（newobject 0x100a7e0 @0xd34699 直证）；GetResultNotStream/UploadFile payload 同型（0xd3c96c）
	"context"
	"crypto/tls" // glob..func1（tls.Config newobject 0x10c5320 直证）
	"encoding/json"
	"fmt"       // GetResult Sprintf（0x5001c0 @0xd35666/0xd35906/0xd35a7a 直证）；GetResultNotStream "%s gpu busy"（0xd39de6/0xd398cf）
	"io"        // GetResultNotStream io.ReadAll 0x481b20 @0xd38c8d；UploadFile CopyBuffer 0x481180 @0xd3ca98
	"math/rand" // getFreeEndpoint rand.Intn(2) 0x671c20
	"mime/multipart"
	"net"           // hostsFirstDialContext DialContext 0x55e240/SplitHostPort 0x571620；defaultDialer
	"net/http"      // glob..func1 Clone 0x7bbaa0/DefaultTransport 0x22426d0；UploadFile NewRequestWithContext 0x7a0980/Client.do 0x761960
	"net/textproto" // GetResultNotStream CanonicalMIMEHeaderKey 0x741300 @0xd37d40（四头+透传+saes 覆写）
	"os"            // lookupLocalHosts ReadFile 0x4f6520
	"path/filepath" // UploadFile filepath.Base 0x53a420 @0xd3ca2d
	"regexp"        // removeImageMarkdown MustCompile 0x61b740
	"strconv"       // GetResult FormatInt 0x48d160 @0xd345cd（基数 10）；GetResultNotStream S12 FormatInt(0x1ad,10) @0xd3926f
	"strings"       // IndexByteString 0x407c80/genSplit 0x511740/TrimSpace/Index/Fields/EqualFold；GetResultNotStream Index 0x515200/HasPrefix/TrimPrefix
	"sync"          // GetResult once（newobject sync.Once 0xfe7620 @0xd34160 直证）
	"time"          // defaultDialer 30s 静态初值（ELF 30000000000 直读）

	"github.com/beego/beego/v2/client/httplib" // DEP-003 v2.1.6（GetResultNotStream：NewBeegoRequestWithCtx 0xd08240/Body 0xd08580/Response→getResponse 0xd09920；头注判 10）
	"github.com/pkg/errors"                    // DEP-039 v0.9.1（GetResult fundamental itab 0x1af6520+callers 0xa58220/Wrap 0xa57240 直证）
	backoff "gopkg.in/cenkalti/backoff.v1"     // DEP-076 v1.1.0（GetResult StopBackOff itab 0x1afc4e0 直证）

	"app/internal/pkg/cache"
	"app/internal/pkg/config"
	"app/internal/pkg/httplib_filter" // GetResultNotStream PrometheusBuilder{Api,Module}（newobject 0xff3100 @0xd38153）+FilterChain 方法值（0xd257c0/闭包 0xfd9fe0）
	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/bert_model_repo/bert_model_entity" // GetEmbeddingResult 签名/请求/响应面（B37 第四波实体前置批交付）
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/pkg/r3labs/sse"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core" // DEP-082（仅 Context 类型面）
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/env"           // getDomain env.active 全局（头注判 5 兜底键）
	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"        // DEP-082（GetResult QpsCountLog 0xcf9940/func1 LatencyLog 0xcf9c60，Wrapper @0x22623b0；GetResultNotStream LatencyLog @0xd38fab/QpsCountLog @0xd3a6a0/0xd3a775）
)

// Repo — OpenAI 模型上游服务仓储接口（B37 第四波收口：9/9 全量声明态）。
// 证据面=goresym Types VA 0x1021ac0 Interface Reconstructed+itab @0x1b06ae8 fun[0..9]
// 全量直证（9 业务方法+i()）；第 9 方法 GetEmbeddingResult 随 bert_model_entity 包交付
// 补入（签名=DWARF 原型 :525 逐字，返回值形态与其余方法不同——首返回 72B 结构值非
// RawMessage），方法按字母序插入；全方法齐后补 `var _ Repo = (*repo)(nil)` 编译期断言。
// 签名面 = 各函数 Ghidra 伪码头 DWARF 原型（参数名逐一亲读）；i() 未导出密封标记。
type Repo interface {
	DeleteFile(c gin_core.Context, fileId string) (json.RawMessage, error, int)
	GetEmbeddingResult(c gin_core.Context, model string, input interface{}) (bert_model_entity.OpenaiEmbeddingsResponse, error, int)
	GetImagesGenerationsResult(c gin_core.Context, modelType string, modelParam json.RawMessage) (json.RawMessage, error, int)
	GetResult(c gin_core.Context, modelType string, modelParam json.RawMessage, replySig chan struct{}, replyChan chan *sse.Event) (error, int)
	GetResultNotStream(c gin_core.Context, modelType string, modelParam json.RawMessage) (json.RawMessage, error, int)
	ListFiles(c gin_core.Context, purpose string) (json.RawMessage, error, int)
	RetrieveFile(c gin_core.Context, fileId string) (json.RawMessage, error, int)
	RetrieveFileContent(c gin_core.Context, fileId string) (json.RawMessage, error, int)
	UploadFile(c gin_core.Context, purpose string, fileInfo multipart.File, fileHeader *multipart.FileHeader) (json.RawMessage, error, int)
	i()
}

// var _ Repo — 编译期断言：*repo 方法集全覆盖 Repo 9 业务方法+i()（B37 第四波收口补入，
// 头注判 1 缩口披露随即解除）。itab @0x1b06ae8 fun[] 基址 0x1b06b00、fun[1]=GetEmbeddingResult
// 0xd3aea0 与本声明互证。
var _ Repo = (*repo)(nil)

// repo — Repo 唯一实现（goresym Types VA 0xff2f20：cache.Repo @0x00 + adm_manage_api_repo.
// Repo @0x10，getDomain asm [r+0x10]/[r+0x18] 互证）。构造点缺口见头注判 2。
type repo struct {
	cache        cache.Repo
	admManageApi adm_manage_api_repo.Repo
}

// i() — 接口密封标记（itab fun[9]=runtime.unreachableMethod 0x4101a0：空方法从未被调用，
// 链接器置换直证；与 B35/B34 先例同形）。
func (r *repo) i() {}

// defaultDialer — hostsFirstDialContext 直拨器（nm -S @0x2242168 8B 指针 → .data 静态结构
// @0x2253840：Timeout@+0x00=30s + KeepAlive@+0x40=30s，FallbackDelay@+0x38=0，其余全零——
// 头注判 3 ELF 直读+二进制自身 DWARF 字段身份勘误报告推断 B；复核 P1 勘误详见头注）。
var defaultDialer = &net.Dialer{
	Timeout:   30 * time.Second, // +0x00 = 30000000000（ELF 直读）
	KeepAlive: 30 * time.Second, // +0x40 = 30000000000（ELF 直读；DWARF 字段身份，复核 P1 勘误）
}

// modelTransport — OpenAI 模型出站共享 RoundTripper（nm B @0x2262b38）：克隆 DefaultTransport
// 并关闭 TLS 证书校验（内网/私有化自签场景）+ 注入 hosts 优先拨号。Reconstruction of
// FUNC-0xd33ae0 (P06-B17) — evidence: analysis.md (E1/E5); R-state: R06，repo_result.go:50
// （包级 var 初始化闭包 glob..func1，无捕获，funcval 0x19c1270 静态直读）。init
// （FUNC-0xd40920，repo_result.go:57）为编译器生成的本 var 装配（CALL 0xd33ae0 @0xd4092a +
// 写屏障存 0x2262b38 @0xd4094b，头注判 4）。
var modelTransport = func() *http.Transport {
	t := http.DefaultTransport.(*http.Transport).Clone()      // 0xd33af2 断言（itab 0x1af7200）+ 0xd33b0c CALL Clone；失败 0xd33b8a panicdottypeI
	t.TLSClientConfig = &tls.Config{InsecureSkipVerify: true} // 0xd33b16 LEA 0x10c5320 + 0xd33b20 newobject + 0xd33b25 MOV byte [RAX+0xa0],0x1
	t.DialContext = hostsFirstDialContext                     // 0xd33b65 funcval 0x19c1270 → 0xd33b6c MOV [RCX+0x80]
	return t
}()

// Reconstruction of FUNC-0xd33ba0 (P06-B17) — evidence: analysis.md (E2/E5); R-state: R06
// repo_result.go:62。/etc/hosts 优先拨号（93 指令）：modelTransport.DialContext 注入体——
// host:port 形目标先查本地 hosts 映射，命中改写为映射 IP（IPv6 加方括号）后直连，未命中/
// 解析失败保持原地址直连。私有化部署把模型域名固定到内网 IP 的地址改写层。
func hostsFirstDialContext(ctx context.Context, network string, addr string) (net.Conn, error) {
	host, port, err := net.SplitHostPort(addr) // 0xd33be5 CALL 0x571620
	if err != nil {                            // 0xd33bea TEST RSI(err.tab)；0xd33bed JNZ 0xd33ceb
		return defaultDialer.DialContext(ctx, network, addr) // 0xd33ceb 装载原三参 + 0xd33d20 CALL 0x55e240
	}
	if ip := lookupLocalHosts(host); ip != "" { // 0xd33c00 CALL 0xd33d80；0xd33c05 TEST RBX(len)——空串保持原 addr（0xd33c0a 区回载）
		if strings.IndexByte(ip, ':') < 0 { // 0xd33c37 CALL 0x407c80（':' 0x3a @0xd33c32）；0xd33c49 CMP [RSP+0x18],0
			addr = ip + ":" + port // 0xd33c87 区 → 0xd33ca9 concatstring3(nil,ip,":"@0x1aedc30,port)
		} else {
			addr = "[" + ip + "]:" + port // 0xd33c51 区 → 0xd33c80 concatstring4(nil,"["@0x1aedc68,ip,"]:"@0x10e8e3f,port)
		}
	}
	return defaultDialer.DialContext(ctx, network, addr) // 0xd33cae MOV RDX,[0x2242168] + 0xd33ce0 CALL 0x55e240
}

// Reconstruction of FUNC-0xd33d80 (P06-B17) — evidence: analysis.md (E2/E5); R-state: R06
// repo_result.go:73。/etc/hosts 本地映射解析（113 指令）：逐行解析跳过空行/注释行、按 # 截断
// 行内注释，字段数≥2 时对除首列外所有别名 EqualFold 匹配，命中返回首列 IP，否则空串。
func lookupLocalHosts(host string) string {
	data, err := os.ReadFile("/etc/hosts") // 0xd33da3 LEA 0x10f7fb6/10（ELF 直读）+ 0xd33daf CALL 0x4f6520
	if err != nil {                        // 0xd33db4 TEST RDI；0xd33db7 JNZ 0xd33dee
		return "" // 0xd33dee 双零串
	}
	for _, line := range strings.Split(string(data), "\n") { // 0xd33dc1 slicebytetostring + 0xd33de0 genSplit（sep "\n"@0x1aed8f8、sepSave=0、n=-1）
		s := strings.TrimSpace(line) // 0xd33e2b CALL 0x514780
		if s == "" || s[0] == '#' {  // 0xd33e30 TEST RBX(len==0) / 0xd33e3c CMP byte [RAX],0x23
			continue // 0xd33e44 JNZ 0xd33df8 下一行
		}
		if idx := strings.Index(s, "#"); idx >= 0 { // 0xd33e50 LEA 0x1aede18 + 0xd33e60 CALL 0x515200；0xd33e65 TEST RAX
			s = s[:idx] // 0xd33e6a-0xd33e7e 守卫（越界 0xd33f16 → 0xd33f19 panicSliceAlen）
		}
		fields := strings.Fields(s) // 0xd33e86 CALL 0x511a00
		if len(fields) > 1 {        // 0xd33e8b CMP RBX,2；JL 下一行
			for i := 1; i < len(fields); i++ { // 0xd33ed0 CMP RCX,RSI(=len-1 归一)；0xd33ed3 JGE 外层
				if strings.EqualFold(fields[i], host) { // 0xd33efa CALL 0x514f80（fields[i]=RAX/RBX、host=RCX/RDI）
					return fields[0] // 0xd33f04-0xd33f10 首列返回
				}
			}
		}
	}
	return "" // 0xd33eab 外层耗尽
}

// Reconstruction of FUNC-0xd33f40 (P06-B17) — evidence: analysis.md (E2/E5); R-state: R06
// repo_result.go:107。模型路由域解析·私有化门（92 指令）：非私有化/GetModelRoute 错误/
// dependency[modelType] 未命中一律空串；命中组内先按请求 api-key 取域名（空则退回环境名
// env.Active() 键）。scene 第 3 参编译期死值（头注判 5——按 DWARF 原型保留，asm RDI/RSI 零读取）。
func (r *repo) getDomain(c gin_core.Context, scene string, modelType string) string {
	if intid.IsPrivateBool(c) { // 0xd33f71 CALL 0xd1a0a0；0xd33f78 JZ 0xd33fb9 → ""
		dependency, err, _ := r.admManageApi.GetModelRoute(c) // 0xd33f7f/0xd33f83 [r+0x10]/[r+0x18] iface 双字；0xd33f87 MOV RDX,[RSI+0x28]=itab fun[2]；0xd33f95 CALL RDX
		if err == nil {                                       // 0xd33f97 TEST RBX(err.tab)；0xd33f9a JNZ 0xd33fb9
			if val, ok := dependency[modelType]; ok { // 0xd33fb0 mapaccess2_faststr（map[string]map[string]string 0xf8c5c0）键=[RSP+0x60/0x68]=第 4 参 modelType（scene 死参——头注判 5）
				if val[intid.ApiKeyString(c)] != "" { // 0xd33fd5 CALL 0xd1ab20（调用点 #1）+ 0xd33fec mapaccess1_faststr（0xf8c260）；0xd33ff1 CMP [RAX+8],0（v.len）
					return val[intid.ApiKeyString(c)] // 0xd34002 CALL 0xd1ab20（调用点 #2——编译器未缓存，逐点形态）+ 0xd34019 mapaccess1
				}
				return val[env.Active()] // 0xd3402e/0xd34035 env.active 全局 [0x2263160/0x2263168] + 0xd3403c [itab+0x28]=fun[2]；0xd34054 mapaccess1
			}
		}
	}
	return "" // 0xd33fb9 双零串（非私有化/错误/未命中三路汇入）
}

// Reconstruction of FUNC-0xd340c0 (P06-B17) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:122。OpenAI 流式对话主入口（1458 指令/8480B 槽位，本模块最大函数；复核 P3 勘误：1450 系报告口径，objdump 实测 1458）：路由解析
// getDomain（空→10132）→ sse 客户端装配（6 个 opts 闭包：Method=POST/四头/Body，连接复用
// modelTransport——TLS 不校验+hosts 优先拨号）→ Zhinaoextra-* 头透传（剥前缀取首值）→
// responsibility 模型 Saas 态覆写 Authorization+改写请求体 model 字段 → 关闭自动重连
// （StopBackOff）、超时取 ConstCfg["openai_model_stream_timeout"]（缺省 600s）→ 订阅流
// （每事件经 func1 中继 replyChan，终态补发 "end"/"ok"）→ 错误分类 429→10133 /
// 400+content_filter→10136 / 400+Message→10137 / 400+不可解析→10134 / 其余→10132。
// errno 映射（asm 五处立即数钉扎；R4W 勘误轮修正：0x2794=10132（路由缺失/默认）、
// 0x2795=10133、0x2796=10134、0x2798=10136、0x2799=10137——初版 10100 族系 FUNC-0xd340c0
// 报告面十六进制换算误差带入（10100=0x2774≠0x2794，报告 analysis.md:109 同行自相矛盾）；
// R4W 实施轮判 10f 抓出，主会话独立复核三证裁定：①本函数 asm 六坐标直读（0xd349d7/
// 0xd357fe/0xd35bbc/0xd35d5d/0xd35ea7/0xd3608f 全为 0x2794 族）；②调用方 FUNC-0xe034e0
// 流式分派以 errCode==0x2795(10133)→HTTP429 特判（@0xe03c9a 区，10101 无归宿）；
// ③code 表语义（10133=使用人数过多/10136=命中外部模型敏感词策略；10104=score 参数/
// 10105=knowledge_id 属他系统）。错误对象统一 pkg/errors.fundamental{msg,
// callers()}（itab 0x1af6520）。cancel 在全部 6 个返回点显式调用（0xd3581d/0xd35bdb/
// 0xd35ec6/0xd360ae/0xd360f9/0xd35d7c，无 deferreturn——[RSP+0x207] 编译器武装标志）。
// asm 直读勘误报告面三点：①首片分支含 c.Set("model_first_word_cost",ms)（0xd36517 键
// 21B ELF 直读，报告伪代码未载）；②透传键来源系 strings.TrimPrefix（第二段 memequal
// 0xd34dee+未命中保原键 0xd34e17 JZ 直证——报告面 k[len(prefix):] 形态仅 HasPrefix 下等价）；
// ③GetCnf 双调用（0xd34273 saas 面/0xd35213 超时面，DWARF cfg,err:136 单 err 复用）。
// 闭包谱系：func1（:189，13 字捕获布局见其头注）+func1.1/1.2/1.3（:191/:213/:249，三个
// once.Do 字面量折叠）+ClientRequestMethodPost.func2/ClientRequestHeader.func3..func6/
// ClientRequestBody.func7（decl_file=sse client.go:31/37/43 分叉——符号归属本包、闭包类型
// 声明在被内联的 sse 工厂，沿 B28/B35 折叠先例落 GetResult 体内 opts 字面量；登记照录
// decl_file 事实）。FUNC-0xd409c0（160B GENERATED type:.eq）不在本波、不落源码。
func (r *repo) GetResult(c gin_core.Context, modelType string, modelParam json.RawMessage, replySig chan struct{}, replyChan chan *sse.Event) (error, int) {
	once := &sync.Once{}                                // newobject(sync.Once 0xfe7620) @0xd34160 → [RSP+0x470]（func1/1.1/1.2/1.3 共享）
	scene := "openai_model"                             // 0xd3417b/0xd34180（12B @0x10fa73d ELF 直读）
	if modelType == "360gpt-turbo-32k-responsibility" { // 0xd34175 CMP len,0x1f + 0xd341a0 memequal（31B @0x1112a14）
		scene = "so_model" // 0xd341b1/0xd341b6（8B @0x10f5b77）——scene 为 getDomain 编译期死值（getDomain 头注判 5）
	}
	api := r.getDomain(c, scene, modelType) // :128 @0xd341f9（scene 经 RDI/RSI 传参如实保留）
	if api == "" {                          // 0xd34200 TEST RBX → 0xd34871
		apikeyShort := intid.ApiKeyShortString(c)                                    // 0xd1ad60 @0xd34881
		log.Error(c, "request openai api route not found :", modelType, apikeyShort) // 串头 0x1af5540→36B ELF 直读；EDI=3 @0xd34967
		return errors.New("未找到业务模型路由配置"), 10132                                      // msg 33B@0x1116397；fundamental itab 0x1af6520 + callers @0xd3496c；0x2794 @0xd349d7（R4W 勘误 10100→10132）
	}
	c.Set("dst_url", api)              // 键 7B@0x10f4231；convTstring @0xd34219；Set fun[43]（itab+0x170）@0xd3424b
	cfg, err := config.GetCnf()        // 0xd17160 @0xd34273 + 双 512B duffcopy（0xd3428d/0xd342b0）——GetCnf 调用点 #1（saas 面）
	var saasApikey string              // DWARF saasApikey:134
	var useAscendSafetyReplyModel bool // DWARF :135
	if err == nil {                    // 0xd342b9 TEST RAX；非零双零值（0xd342be-0xd342c5）
		saasApikey = cfg.SaasApikey                               // 副本 0x848 基+0x1a0=416（0xd342c7/0xd342cf）；len==0 归一化 CMOV @0xd342e8/0xd342f1
		useAscendSafetyReplyModel = cfg.UseAscendSafetyReplyModel // 副本+0x1b1=433（MOVZX @0xd342d7）
	}
	paramBytes := modelParam                                                         // 0xd34357 区三字直拷（[RSP+0xc90/c98/ca0] → 0x2a0/0x2a8/0x3c8）
	if useAscendSafetyReplyModel && modelType == "360gpt-turbo-32k-responsibility" { // 0xd34305 TEST DIL；0xd34316 len 0x1f + memequal @0xd34336
		p := &openai_model_entity.OpenaiModelParams{} // newobject 0x10b8300 @0xd34380
		json.Unmarshal(modelParam, p)                 // 0xd343af（err 忽略，报告面如实）
		p.Model = "responsibility"                    // 14B@0x10fc691 @0xd343bc-0xd343df（写屏障慢路 0xd343cd）
		paramBytes, _ = json.Marshal(p)               // convT 0x40fac0 @0xd343e9 + Marshal @0xd343f8（err 忽略）
	}
	log.NewLogger(c).Info("get openai model params:", string(paramBytes)) // NewLogger @0xd34440；串头 0x1af5550→24B；slicebytetostring @0xd3448f；zap Info EDI=2 @0xd344c8
	hdrAuth := "Bearer " + intid.ApiKeyString(c)                          // 0xd1ab20 @0xd34540 + concatstring2 @0xd34559（"Bearer "@0x10f3cdc/7）
	hdrOrg := strconv.FormatInt(int64(intid.RealOrgIdInt(c)), 10)         // 0xd1aee0 @0xd345c3 + FormatInt @0xd345cd（EBX=0xa 基数）
	hdrReqID := intid.RequestIdString(c)                                  // 0xd17720 @0xd34637
	body := bytes.NewBuffer(paramBytes)                                   // newobject(bytes.Buffer 0x100a7e0) @0xd34699 + buf 三字装配 @0xd3469e-0xd346d9
	client := sse.NewClient(api,                                          // :151 @0xd34797；opts[0..5] @0xd346dd-0xd34794（[RSP+0x5c0..0x5f0] 六字 funcval 数组，NewClient 选项循环 CALL RSI @0xd2d0d7 逐项应用）
		// Reconstruction of FUNC-0xd40960 (P06-B17) — evidence: analysis.md (E2/E5); R-state: R06（折叠，B28/B35 先例）
		// decl_file=sse client.go:31（分叉：符号归属本包、闭包类型声明在被内联工厂 sse.ClientRequestMethodPost——
		// 二进制身份按 binary_id+entry 归本包）。18 指令/96B 槽位；零捕获静态 funcval 0x19c1268（.rodata
		// 直读 8B=0xd40960 自证，ELF 直读）经 opts[0] @0xd34718 LEA 传入。职责：SSE 默认 GET 唯一
		// 运行时覆盖点——Method 改写 POST（[c+0xa0]="POST"@0x10e9ef7/4、len [c+0xa8]=4 @0xd4098d-0xd40994，
		// 指针字写屏障 0x473ca0 @0xd4097e）。同型实例 so_model_repo 侧未覆盖（funcs_full 在案）。
		func(c *sse.Client) { c.Method = "POST" }, // 0xd40960：[RAX+0xa0]/[RAX+0xa8] 双字写
		// Reconstruction of FUNC-0xd36e00 (P06-B17) — evidence: analysis.md (E2/E5); R-state: R06（折叠）
		// decl_file=sse client.go:37（分叉，同上机制；命名=Caller.<被内联工厂>.funcN 编译器改名——推断 B，
		// so_model_repo 同型闭包旁证）。33 指令/128B 槽位；捕获 key="Content-Type"（12B@0x10f9b9d）/
		// value="application/json"（16B@0x10fe188）ELF 直读，闭包 ctx @[RSP+0x568..0x588] 装配
		// @0xd344ce-0xd3452e，opts[1] @0xd34727。职责：mapassign_faststr（0xf8c260）写 c.Headers
		// （[c+0x40]）@0xd36e33——request() 逐头 CanonicalMIMEHeaderKey 后 Set（MOD-038 FUNC-0xd2ddc0）。
		func(c *sse.Client) { c.Headers["Content-Type"] = "application/json" }, // 0xd36e00：[RAX+0x40] map + 键值写入
		// Reconstruction of FUNC-0xd36d80 (P06-B17) — evidence: analysis.md (E2/E5); R-state: R06（折叠）
		// decl_file=sse client.go:37（分叉）。33 指令/128B；捕获 key="Authorization"（13B@0x10fabe4）/
		// value=hdrAuth（concatstring2 0x459480 @0xd34550-0xd34559 产物），ctx @[RSP+0x540..0x560]
		// @0xd3455e-0xd345ab，opts[2] @0xd34737。职责同 func3（mapassign @0xd36db3）。responsibility
		// Saas 态由下方 0xd34f40 mapassign 覆写同键。
		func(c *sse.Client) { c.Headers["Authorization"] = hdrAuth }, // 0xd36d80
		// Reconstruction of FUNC-0xd36d00 (P06-B17) — evidence: analysis.md (E2/E5); R-state: R06（折叠）
		// decl_file=sse client.go:37（分叉）。33 指令/128B；捕获 key="360GPT-Organization"（19B@0x110200c）/
		// value=hdrOrg（FormatInt 产物），ctx @[RSP+0x518..0x538] @0xd345d2-0xd3462f，opts[3] @0xd34747。
		func(c *sse.Client) { c.Headers["360GPT-Organization"] = hdrOrg }, // 0xd36d00：mapassign @0xd36d33
		// Reconstruction of FUNC-0xd36c80 (P06-B17) — evidence: analysis.md (E2/E5); R-state: R06（折叠）
		// decl_file=sse client.go:37（分叉）。33 指令/128B；捕获 key="u-request-id"（12B@0x10fa749）/
		// value=hdrReqID（RequestIdString 产物），ctx @[RSP+0x4f0..0x510] @0xd3463c-0xd34689，opts[4] @0xd34757。
		func(c *sse.Client) { c.Headers["u-request-id"] = hdrReqID }, // 0xd36c80：mapassign @0xd36cb3
		// Reconstruction of FUNC-0xd36c20 (P06-B17) — evidence: analysis.md (E2/E5); R-state: R06（折叠）
		// decl_file=sse client.go:43（分叉；工厂=被内联 sse.ClientRequestBody）。19 指令/96B 槽位；
		// 捕获 body *bytes.Buffer 1 字，ctx @[RSP+0x498..0x4b0] @0xd346dd-0xd346f5（ctx[+0x08]=@0xd346f5），
		// opts[5] @0xd34767。职责：c.Body=body（[c+0x98] @0xd36c4c；nil 守卫 TEST byte [RAX],AL
		// @0xd36c2a + 写屏障 0x473cc0）——request() 以 io.Reader 读出 POST 体（MOD-038）。注：
		// SubscribeWithContext.func1 每轮重试以 stream 名重建 Body（client.go:106 fork 特有），本
		// 捕获值与 stream 实参同源（paramBytes），行为一致。
		func(c *sse.Client) { c.Body = body }, // 0xd36c20
	)
	client.Connection = &http.Client{Transport: modelTransport} // newobject(http.Client 0x103e120) @0xd347ab；RoundTripper itab 0x1af7200 + 全局 [0x2262b38] → client+0x58 @0xd347d2/0xd347f9
	if h := c.Header(); h != nil {                              // fun[19]（itab+0xb0）@0xd34814；nil 直落 0xd34cc5
		h2 := h.Clone()        // net/http Header.Clone 编译器全量内联展开（0xd3482d-0xd34cbd：nv 累计循环+makeslice(string,nv,nv) @0xd34a59+makemap(0x1085600,len(h)) @0xd34ad2+copy/sv[:n:n] 共享底层数组——go stdlib header.go Clone 形态逐段吻合，nil 值保持分支 @0xd34c6e）
		for k, v := range h2 { // :159（0xd34cc5-0xd34ea6 mapiterinit/mapiternext）
			if strings.HasPrefix(k, "Zhinaoextra-") && len(v) != 0 { // 前缀 12B@0x10fa755 ELF 直读：两段 memequal 0xd34d96/0xd34dee——第二段为 TrimPrefix 内联（未命中保原键 0xd34e17 JZ 直证）
				client.Headers[strings.TrimPrefix(k, "Zhinaoextra-")] = v[0] // client+0x40 mapassign_faststr @0xd34e67；v[0] 首元素 [RSI]/[RSI+8] @0xd34e43-0xd34e52；k[12:] 切片守卫 panicSliceAlen @0xd36125
			}
		}
	}
	if modelType == "360gpt-turbo-32k-responsibility" && saasApikey != "" { // 0xd34ebd len 0x1f + memequal @0xd34ed1 + 0xd34ee6 TEST saas.len
		client.Headers["Authorization"] = "Bearer " + saasApikey // concatstring2 @0xd34f05（"Bearer "@0x10f3cdc）+ mapassign @0xd34f40——Saas 态覆写 func4 值
	}
	log.NewLogger(c).Info("request openai stream api ", api) // NewLogger @0xd34f8e；串头 0x1af5560→26B；zap Info EDI=2 @0xd35014
	client.ReconnectStrategy = &backoff.StopBackOff{}        // StopBackOff itab 0x1afc4e0 → client+0x18 @0xd35028 + zerobase 0x2298dc0 → client+0x20 @0xd35048（零尺寸值指针装配，关闭 sse 自动重连）
	isFirst := true                                          // [RSP+0x206]=1 @0xd3504c（func1 首片清零——闭包指针捕获）
	sTime := time.Now()                                      // :172 @0xd35054 → [RSP+0x4b8..0x4d0]（func1 指针捕获/回写）
	t2 := time.Now()                                         // @0xd35071 → [RSP+0x2c8/0x2d0/0x420]（订阅耗时基准）
	apikeyShort := intid.ApiKeyShortString(c)                // :174 @0xd350a0
	var modelWordMaxIntervalCost int64                       // :175 [RSP+0x260]=0 @0xd350b5（func1 维护最大片间隔，订阅后回读）
	c.Set("real_model", modelType)                           // 键 10B@0x10f8222；convTstring @0xd350d1；Set @0xd35103
	promptTokens := intid.PromptTokensInt(c)                 // 0xd1a520 @0xd35115
	prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{     // Wrapper 全局 [0x22623b0] @0xd3511a；CALL 0xcf9940 @0xd351e7；64B 模板 0x1b01ec0..0x1b01ef0 duffcopy @0xd35129-0xd3515d
		Times:  float64(promptTokens), // CVTSI2SD @0xd35124 → +0x00 @0xd35165
		Api:    modelType,             // +0x08/+0x10 @0xd35176/0xd35186
		Module: "Token Usage",         // 模板 +0x18/+0x20（0x10f9351/11，ELF 直读——模板四 XMM 直证仅 Module 非零）
		Method: apikeyShort,           // +0x28/+0x30 @0xd35196/0xd351a6
		Code:   1,                     // +0x38 @0xd351ae
	})
	timeout := 600                                  // :178（0x258 @0xd3525e/0xd35291 双落点）
	if cfg2, err2 := config.GetCnf(); err2 == nil { // GetCnf 调用点 #2 @0xd35213 + 双 duffcopy（0xd3522d/0xd35250）；err!=nil 直落 600（0xd3525c）
		if v, ok := cfg2.ConstCfg["openai_model_stream_timeout"]; ok && v > 0 { // :181；ConstCfg@248（副本 0x848+0xf8 @0xd35265）；map[string]int 0xf8c440 + mapaccess2_faststr @0xd35280；键 27B@0x110d680 @0xd3527b；v>0 JG @0xd3528f
			timeout = v
		}
	}
	ctx, cancel := context.WithTimeout(context.Background(), time.Duration(timeout)*time.Second) // :187 @0xd352ab（IMUL 0x3b9aca00 @0xd35296；backgroundCtx 0x1b007b0 + zerobase）；武装标志 [RSP+0x207]=1 @0xd352c8
	handler := func(msg *sse.Event) {
		// Reconstruction of FUNC-0xd361e0 (P06-B17) — evidence: analysis.md (E2/E3/E5); R-state: R06
		// repo_result.go:189。SSE 逐事件处理器闭包（448 指令/2432B 槽位；复核 P3 勘误：440 系报告口径 objdump 实测 448；经 funcval @[RSP+0x690]
		// 13 字 ctx @0xd352d8-0xd353bf 传入 SubscribeWithContext handler 形参，读循环在
		// SubscribeWithContext.func1 select 内同步 CALL RCX @0xd2d752——与 GetResult 同 goroutine，
		// MOD-038 FUNC-0xd2d240）。闭包捕获布局（GetResult 装配坐标→偏移）：+0x00 code=0xd361e0
		// （LEA @0xd352f8）/+0x08 once/@0xd35307/+0x10 replySig/@0xd35317/+0x18 &isFirst（LEA
		// [RSP+0x206] @0xd35327——闭包引用捕获）/+0x20/+0x28 c（@0xd35337/0xd3534f）/+0x30 &sTime（LEA
		// [RSP+0x4b8] @0xd35357）/+0x38/+0x40 modelType（@0xd35377/0xd35367）/+0x48/+0x50
		// apikeyShort（@0xd35397/0xd35387）/+0x58 &modelWordMaxIntervalCost（LEA [RSP+0x260]
		// @0xd353a7）/+0x60 replyChan（@0xd353b7）。msg.Data 为 *sse.Event Data 槽（+0x30/+0x38，
		// MOD-038 Event 布局）。asm 直读勘误报告面：首片分支含 c.Set("model_first_word_cost",
		// ms)（键 21B@0x1105014 @0xd36517，报告伪代码未载——E2 直读补正）。
		if string(msg.Data) == "[DONE]" { // len==6 CMP [RAX+0x38],0x6 @0xd36289 + dword 0x4e4f445b @0xd36298 + word 0x5d45 @0xd362a6（"[DON"/"E]" 立即数）
			once.Do(func() { replySig <- struct{}{} }) // FUNC-0xd36be0（func1.1，repo_result.go:191，13 指令/64B 槽位——折叠：funcval {0xd36be0, replySig} 栈装配 @0xd362b2-0xd362ca，doSlow 0x47f080 @0xd362e3；闭包体 chansend1 0x40a4e0 @0xd36bf7，捕获 chan [RDX+0x8] @0xd36bee）——共享 once 保证 replySig 全生命周期至多一次
			if isFirst {                               // *捕获解引用 CMP byte [R13],0 @0xd362fd
				log.Error(c, "request openai err first done") // 串头 0x1af55a0→29B ELF 直读；EDI=1 @0xd36340——done 先于任何内容片到达的异常路径
			}
			return // @0xd36345
		}
		resp := &openai_model_entity.OpenaiResponse{} // newobject 0x10978a0(160B) @0xd3634e
		json.Unmarshal(msg.Data, resp)                // 0xd36383（err 忽略——不可解析片丢弃）
		if resp.Usage != nil {                        // +0x50 指针 @0xd36390-0xd36394
			if resp.Usage.PromptTokens > 0 { // +0x8 JLE @0xd363a4
				c.Set("prompt_tokens", resp.Usage.PromptTokens) // 键 13B@0x10faed6；int 0xf3a640 @0xd363d5
			}
			if resp.Usage.CompletionTokens > 0 { // +0x0 @0xd363e6
				c.Set("completion_tokens", resp.Usage.CompletionTokens) // 键 17B@0x10ff599 @0xd3641a
			}
			if resp.Usage.TotalTokens > 0 { // +0x10 @0xd3642c
				c.Set("total_tokens", resp.Usage.TotalTokens) // 键 12B@0x10f9d71 @0xd36460
			}
		}
		if len(resp.Choices) == 0 { // +0x8 @0xd3646a
			once.Do(func() { replySig <- struct{}{} }) // FUNC-0xd36ba0（func1.2，repo_result.go:213——折叠：funcval {0xd36ba0, replySig} @0xd36471-0xd36489，doSlow @0xd364ac；体同 func1.1 @0xd36bb7）——空片同样触发完成信号后丢弃
			return                                     // @0xd364b1
		}
		if isFirst { // @0xd364c2 CMP byte 0 → 0xd36649 非首片
			firstCost := time.Now().Sub(sTime).Milliseconds()       // @0xd364cb-0xd36506（Now+Sub+魔除 0x431bde82d7b634db）
			c.Set("model_first_word_cost", firstCost)               // 键 21B@0x1105014 @0xd36517-0xd36535（asm 直读补正报告面缺载——首字延迟落 Context）
			prometheus.Wrapper.LatencyLog(prometheus.LatencyRecord{ // Wrapper @0xd36554；CALL 0xcf9c60 @0xd36603；56B 记录栈装配 @0xd3655b-0xd365d4
				Time:   time.Now().Sub(sTime), // 二次 Sub @0xd3654f（源级重算直证）→ +0x00 @0xd3657f
				Api:    modelType,             // +0x08/+0x10 @0xd36587/0xd3659c
				Module: "First Res",           // 9B@0x10f7058 @0xd365a4-0xd365b3
				Method: apikeyShort,           // +0x28/+0x30 @0xd365bf/0xd365cf
			})
			sTime = time.Now() // @0xd36608-0xd36635（loc 指针写屏障 @0xd36625）——首字基准切换为逐字基准
			isFirst = false    // byte [RDX]=0 @0xd36641
		} else { // @0xd36649
			if modelWordMaxIntervalCost < time.Now().Sub(sTime).Milliseconds() { // CMP [RAX],RDX @0xd36689；JGE 跳过 @0xd3668c——首片不计入最大间隔（func1 报告未决 3）
				modelWordMaxIntervalCost = time.Now().Sub(sTime).Milliseconds() // 重算 @0xd366a6-0xd366ce（源级二次调用直证）
			}
			prometheus.Wrapper.LatencyLog(prometheus.LatencyRecord{ // CALL 0xcf9c60 @0xd367a0；记录装配 @0xd366f5-0xd3676e
				Time:   time.Now().Sub(sTime), // 第三次计算 @0xd366d1-0xd366e9
				Api:    modelType,             // @0xd36721/0xd36736
				Module: "Every Res",           // 9B@0x10f7061 @0xd3673e-0xd3674d
				Method: apikeyShort,           // @0xd36759/0xd36769
			})
			sTime = time.Now() // @0xd367a5-0xd367d2
		}
		if len(resp.Choices) != 0 && resp.Choices[0].FinishReason == "content_filter" { // Choices.len 复判 @0xd367de + [R8+0x68]==0xe + 三段立即数（0x5f746e65746e6f63/0x746c6966/0x7265）@0xd367e8-0xd36816
			c.Set("third_risk", true) // 键 10B@0x10f8218；true 静态 0x2212ac8（.noptrdata 0x01 ELF 直读）；bool 0xf3a500 @0xd36846
		}
		id := intid.RequestIdString(c) // 0xd17720 @0xd36856
		if resp.Id != "" {             // +0x28 len @0xd36867
			id = id + "|" + resp.Id // concatstring3 @0xd3688a（"|"@0x1aede20 1B；reqId/{RDI,RSI}、resp.Id/{R8,R9}）——Id 改写为 requestId|resp.Id
		}
		prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // CALL 0xcf9940 @0xd36961；模板复拷 @0xd368a4-0xd368d8
			Times:  1.0,           // 常量 0x1af0e78 @0xd368e0（ELF 0x3ff0000000000000 直读）
			Api:    modelType,     // +0x08/+0x10 @0xd368f9/0xd36906
			Module: "Token Usage", // 模板 +0x18/+0x20（0x10f9351/11）
			Method: apikeyShort,   // +0x28/+0x30 @0xd3690e/0xd36923
			Code:   0,             // +0x38 [RSP+0x1c0]=0 @0xd3692b（与 GetResult 侧 Code=1 区分）
		})
		model := intid.RequestModelString(c)         // 0xd17960 @0xd36973——Model 取请求模型（非响应 model）
		reply := openai_model_entity.OpenaiResponse{ // 栈 160B duffzero @0xd3698e + 字段装配 @0xd36997-0xd369f3
			Choices: resp.Choices, // +0x00..0x10 @0xd369d8-0xd369f3（[RDX]/[RDX+8]/[RDX+0x10]）
			Created: resp.Created, // +0x18 @0xd369af
			Id:      id,           // +0x20 @0xd369bb-0xd369d0
			Model:   model,        // +0x30 @0xd36997/0xd3699f
		}
		b, _ := json.Marshal(reply)                                // convT 0x40fac0 @0xd36a0a + Marshal @0xd36a19（err 忽略）
		replyChan <- &sse.Event{Event: []byte("message"), Data: b} // "message" 7B 内联 @0xd36a44-0xd36a4a（0x7373656d/0x65676173）；Event 装配 Data{+0x30..0x40}/Event{+0x48..0x58} @0xd36a51-0xd36ad0；chansend1 @0xd36aec
		once.Do(func() { replySig <- struct{}{} })                 // FUNC-0xd36b60（func1.3，repo_result.go:249——折叠：funcval {0xd36b60, replySig} @0xd36af1-0xd36b09，doSlow @0xd36b2c；体同 func1.1 @0xd36b77）——正常 message 发送后的完成信号
	}
	err = client.SubscribeWithContext(ctx, string(paramBytes), handler) // CALL 0xd2d140 @0xd3540b（RAX=client 实参 @0xd353fb）；stream 实参 0xd353e0 stringtoslicebyte（buf [RSP+0x320]）；handler=LEA [RSP+0x690] @0xd353f3——stream/body 同源 paramBytes，client.go:106 fork 特有
	c.Set("model_cost", time.Now().Sub(t2).Milliseconds())              // 键 10B@0x10f820e；Now @0xd35420 + Sub(t2) @0xd35440 + 魔除 + convT64 @0xd35466；Set @0xd354a0
	c.Set("model_interval_cost", modelWordMaxIntervalCost)              // 键 19B@0x1102765；[RSP+0x260] 回读 @0xd354a3 + convT64 @0xd354ab；Set @0xd354e3
	replyChan <- &sse.Event{Event: []byte("end"), Data: []byte("ok")}   // "end"/"ok" 内联字节（0x656e+0x64 / 0x6b6f）@0xd354fa-0xd35517；Event 装配 @0xd35528-0xd35593；chansend1 @0xd355af——终态事件无条件发送
	if err == nil {                                                     // 0xd355c0 TEST err.tab → 0xd360d1
		cancel()      // @0xd360f9
		return nil, 0 // [RSP+0x208]=0 @0xd360da
	}
	msg := err.Error()                                                        // itab fun[0]=Error() 间接 @0xd355d5
	if strings.Index(msg, http.StatusText(http.StatusTooManyRequests)) >= 0 { // 0x1ad @0xd355e7 → StatusText 0x7b6660 @0xd355ec；Index 0x515200 @0xd35607；JL 0xd35841
		log.Error(c, fmt.Sprintf("%s gpu busy", modelType), err.Error()) // 格式串 11B@0x10f9367 ELF 直读；Sprintf @0xd35666；Error 再调 @0xd3568f；EDI=2 @0xd35759
		cancel()                                                         // @0xd3581d
		return errors.New(err.Error()), 10133                            // Error 三调 @0xd35772；callers @0xd35784；0x2795 @0xd357fe——GPU 过载分类（R4W 勘误 10101→10133，调用方 0xe034e0 以 10133→429 特判）
	}
	if strings.Index(err.Error(), http.StatusText(http.StatusBadRequest)) >= 0 { // Error 再调 @0xd35855；0x190 @0xd35867 → StatusText @0xd3586c；Index @0xd35887；JL 0xd35c09
		body := strings.TrimPrefix(err.Error(), fmt.Sprintf("could not connect to stream: %s ", http.StatusText(http.StatusBadRequest))) // Error 再调 @0xd358a9；格式串 32B@0x1114885 @0xd358ea；Sprintf @0xd35906；memequal+切片 @0xd3590b-0xd35985（越界 panicSliceB 守卫 0xd3611c）
		var er openai_model_entity.OpenaiNotStreamErrorResponse                                                                          // newobject 0xfc75a0 @0xd35994
		if err2 := json.Unmarshal([]byte(body), &er); err2 != nil {                                                                      // stringtoslicebyte @0xd359c2 + Unmarshal @0xd359d6（*0xf15560）
			log.Error(c, "unmarshal openai stream response err", err2.Error(), body) // 串头 0x1af5570→36B；err2.Error() @0xd35ef0；EDI=3 @0xd35fd6
			cancel()                                                                 // @0xd360ae
			return errors.New(string([]byte(body))), 10134                           // stringtoslicebyte @0xd35ff3 + slicebytetostring @0xd36000 双转换（源码 []byte 往返直证，语义透明保留）；callers @0xd36015；0x2796 @0xd3608f（R4W 勘误 10102→10134）
		}
		if er.Error.Code == "content_filter" { // len==0xe @0xd359f1 + 三段立即数 @0xd359ff-0xd35a2d（"content_"/"filt"/"er"）
			c.Set("third_risk", true)                                        // 键 10B@0x10f8218；true 静态 0x2212ac8；bool 0xf3a500 @0xd35a64
			log.Error(c, fmt.Sprintf("hit azure content management policy")) // 格式串 35B@0x1118f00；Sprintf @0xd35a7a（零实参）；EDI=1 @0xd35b00
			cancel()                                                         // @0xd35bdb
			return errors.New(string([]byte(body))), 10136                   // 双转换 @0xd35b20/0xd35b2d；callers @0xd35b42；0x2798 @0xd35bbc——内容风控分类（R4W 勘误 10104→10136，code 表 10136=命中外部模型敏感词策略）
		}
		if er.Error.Message != "" { // [RDX+0x18] Message.len @0xd35bfe
			log.Error(c, "unmarshal openai stream response is error message ", body) // 串头 0x1af5580→50B；EDI=2 @0xd35e28
			cancel()                                                                 // @0xd35ec6
			return errors.New(body), 10137                                           // body 直传（无双转换）；callers @0xd35e2d；0x2799 @0xd35ea7（R4W 勘误 10105→10137）
		}
	}
	log.Error(c, "request openai err:", err.Error()) // 串头 0x1af5590→19B；Error 再调 @0xd35cd1；EDI=2 @0xd35cb8
	cancel()                                         // @0xd35d7c
	return errors.New(err.Error()), 10132            // callers @0xd35ce3；0x2794 @0xd35d5d——默认分类（R4W 勘误 10100→10132）
}

// getFreeEndpoint 前插入边界（GetResult 族 decl 序：122/189/191/213/249 + client.go:31/37/43
// 折叠件已全部落码；本注释仅为登记定位锚，无源码语义）。

// Reconstruction of FUNC-0xd36e80 (P06-B17) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:288。oneapi 渠道端点/密钥选择器（339 指令，头注判 6 全链）：GetCnf.
// OpenaiResource[modelType]（缺省 "default" 键）→ 经局部 rateLimitCfg JSON 往返为
// []ApiKeyBaseUrl → Channel=="oneapi" 过滤 + OrganizationId 去重 → map 遍历取单元素
// （break 编译形态）→ ApiBase 空回退 OrganizationId → rand.Intn(2) 随机取 ApiKey 一条。
// 返回 (Channel, ApiBase, ApiKey[idx])；maxToken 未消费（头注判 6⑥）。
func (r *repo) getFreeEndpoint(c gin_core.Context, modelType string, maxToken int) (string, string, string) {
	rateLimitCfg := map[string]struct {
		ApiUrl string `json:"api_url"` // 匿名结构 tag：Ghidra 类型名 struct_{_ApiUrl_string_"json:\"api_url\""_} 直证
	}{} // 0xd36ebd-0xd36f07 内联 makemap：XMM15 清零 hmap@RSP+0x278 + duffzero 48B 桶@RSP+0x428 + 0xd36f07 fastrand
	cfgContent, err := config.GetCnf() // 0xd36f33 CALL 0xd17160 + 双 512B duffcopy（0xd36f4d/0xd36f70）
	if err != nil {                    // 0xd36f79 TEST RAX(err.tab)；0xd36f7c JZ
		log.Error(c, "model openai resource config read fail") // 0xd36f85 newobject [1]eface 0xf4c840 + 0xd36f94 串头 0x1af55b0→0x111d900/38 + 0xd36fc0 CALL（EDI=RSI=1）
	} else {
		val, ok := cfgContent.OpenaiResource[modelType] // 0xd36fda 类型 0xf8c320（map[string][]configs.OpenaiResourceCfg）+ 0xd36ff1 mapaccess2_faststr 键=modelType
		if !ok {
			val = cfgContent.OpenaiResource["default"] // 0xd37016 "default"@0x10f3cb9/7 + 0xd37022 mapaccess1_faststr
		}
		tmp, err := json.Marshal(val) // 0xd37040 convTslice 0x40fdc0 + 类型 0xf26560 + 0xd3704f CALL 0x521c60
		if err != nil {               // 0xd37054 TEST RDI
			log.Error(c, "model openai resource config read fail:"+modelType) // 0xd37071 0x111f01c/0x27 + 0xd3708f concatstring2 + 0xd370e3 CALL（EDI=RSI=1）
		} else {
			rateLimitCfg[modelType] = struct {
				ApiUrl string `json:"api_url"`
			}{ApiUrl: string(tmp)} // 0xd370f2 slicebytetostring + 0xd37126 mapassign_faststr（类型 0xf96dc0）[RAX+8]=len
		}
	}
	apiKeyBaseUrl := []openai_model_entity.ApiKeyBaseUrl{}                 // 0xd3716d newobject 0xf303c0 + 0xd3717a zerobase@0x2298dc0（非 nil 空切片）
	apiUrl := rateLimitCfg[modelType].ApiUrl                               // 0xd371a3 mapaccess1_faststr（0xf96dc0）
	if err := json.Unmarshal([]byte(apiUrl), &apiKeyBaseUrl); err != nil { // 0xd371b1 stringtoslicebyte 0x4599c0 + 0xd371c5 CALL 0x51b400（iface 数据 0xf30400）
		log.Error(c, "unmarshal api key base url err", err.Error()) // 0xd37259 itab+0x18 Error() + 0xd37290 串头 0x1af55c0→0x1111bd1/30 + 0xd37300 CALL（EDI=2）
		return "", "", ""                                           // 0xd37305-0xd37312 三零串
	}
	apiKeyBaseUrlMap := map[string]openai_model_entity.ApiKeyBaseUrl{} // 0xd371ee STOSQ.REP 1040B 桶@RSP+0x968（DWARF noalg bucket 印证）+ 0xd37210 fastrand
	for _, val := range apiKeyBaseUrl {                                // 0xd3723b 切片头装载；0xd3731e ADD RBX,0x70（112B 步长）
		if len(val.Channel) == 6 && val.Channel == "oneapi" { // 0xd37353 CMP len,6 先行 + 0xd37376 "oneapi"@0x10f2da6 + 0xd37382 memequal 0x407780
			apiKeyBaseUrlMap[val.OrganizationId] = val // 0xd373a8 键=OrganizationId@+0x60（[RSP+0x3d8/0x3e0]）+ 0xd373c7 mapassign_faststr（0xf96d60，复核 P3 符名勘误）+ 0xd373f1 runtime.wbMove（类型 0x107e740，112B 去重覆写）
		}
	}
	var random openai_model_entity.ApiKeyBaseUrl
	for _, val := range apiKeyBaseUrlMap { // 0xd3746f mapiterinit 0x4141c0（唯一动态表项）；0xd37474 iter.key 判空跳过
		if val.ApiBase == "" { // 0xd374b3 CMP [RSP+0x320],0（ApiBase.len@+0x18 槽）
			val.ApiBase = val.OrganizationId // 0xd374be OrganizationId@+0x60（[RSP+0x368/0x370]）→ ApiBase（[RSP+0x318/0x320]）
		}
		random = val // 0xd374de duffcopy 112B（0x4746de）[RSP+0x308] → [RSP+0x3e8]
		break        // 无 mapiternext、无回跳（后向边删除——单元素遍历即出）
	}
	idx := rand.Intn(2)                                       // 0xd37513 MOV EAX,2 + 0xd37518 CALL 0x671c20
	return random.Channel, random.ApiBase, random.ApiKey[idx] // 0xd37525 CMP RAX,RCX(ApiKey.len@RSP+0x410)；0xd37528 JNC 0xd3756b panicIndex（len<2 边界——头注判 6⑤）；0xd3752a-0xd3755f SHL 4 装配三串
}

// Reconstruction of FUNC-0xd375c0 (P06-B17) — evidence: analysis.md (E1/E2/E5); R-state: R06
// repo_result.go:338。响应后处理：剥离 markdown 图片语法（67 指令，头注判 9）。唯一入边
// GetResultNotStream @0xd3a2eb（后续波次）。GetImagesGenerationsResult 负责出图请求，本函数
// 负责文本响应的图片语法清理（互补关系拼接在 GetResultNotStream 报告确认）。
func removeImageMarkdown(input string) string {
	re := regexp.MustCompile(`!\[.*?\]\(.*?\)`) // 0xd375dc LEA 0x10fd824/15（ELF 直读）+ 0xd375e8 CALL 0x61b740（每调用重编译——头注判 9）
	result := re.ReplaceAllString(input, "")    // 0xd37600 CALL 0x61c2c0（替换串零串 0xd375f7/0xd375f9）
	if len(result) >= 2 && result[:2] == "![" { // 0xd37606 CMP RBX,2 + 0xd3760c CMP word [RAX],0x5b21（小端 "!["）+ 0xd37618 TEST DL
		result = result[2:] // 0xd37620 区切除；越界守卫 0xd37624 JC 0xd3767e → 0xd37686 panicSliceB
	}
	if len(result) >= 1 && result[0] == '!' { // 0xd37640 TEST RBX + 0xd37645 CMP byte [RAX],0x21
		result = result[1:] // 0xd37653 区切除；越界守卫 0xd37657 JC 0xd37672 → 0xd37679 panicSliceB
	}
	return result
}

// Reconstruction of FUNC-0xd376c0 (P06-B17) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// repo_result.go:350。OpenAI 非流式对话主路径（2444 指令/14208B 槽位，本模块最大业务函数；
// 判定全链见头注判 10，逐项 asm 独立复核）：路由解析 getDomain（空→10132）→ 配置三字段
// （超时 map 键 openai_model_not_stream_timeout 缺省 600/saesApiKey/useSaes，判 10i）→
// responsibility 双条件参数改写（Model="responsibility"，仅 useSaes 门控）→ WithTimeout+
// defer cancel → beego httplib POST（SetTransport=modelTransport 判 10b + 四头 + AddFilters
// PrometheusBuilder 判 10c）→ 入站头 Clone+Zhinaoextra-* 透传 + saes Authorization 覆写
// （无 useSaes 门控，判 10e）→ getResponse 错误分类（429 文本→10133/context canceled 免日志/
// 其余→10132）→ Body 空 10132（判 10j）/ReadAll 错误 10132 → 双 Unmarshal 错误闸（Wrap
// 10134；Choices 空时四岔 10133/10136+third_risk/10135/10137）→ Choices 清洗循环（Content
// iface 三岔抽取 + removeImageMarkdown + FinishReason==content_filter 置标）→ QpsCountLog
// prompt/completion token 对 → reply 逐字段重组（Id=requestId|resp.Id、Model=RequestModelString、
// Usage 三字段不回填 cache 对、Messages/Context=RawMessage 注入，判 10h）返回 (reply,nil,0)。
func (r *repo) GetResultNotStream(c gin_core.Context, modelType string, modelParam json.RawMessage) (json.RawMessage, error, int) {
	prefix := "openai_model"                            // 0xd3774b/0xd377da（12B @0x10fa73d ELF 直读）
	if modelType == "360gpt-turbo-32k-responsibility" { // 0xd37740 CMP len,0x1f + 0xd3776e memequal（31B @0x1112a14）
		prefix = "so_model" // 0xd377a4（8B @0x10f5b77）——getDomain scene 死参同形（getDomain 头注判 5）
	}
	domain := r.getDomain(c, prefix, modelType) // 0xd377ed CALL 0xd33f40（prefix 经 RDI/RSI 传参）
	if domain == "" {                           // 0xd377f2 TEST RBX → 0xd38371
		apikeyShort := intid.ApiKeyShortString(c)                                    // 0xd1ad60 @0xd38381
		log.Error(c, "request openai api route not found :", modelType, apikeyShort) // 串头 0x1af5540→36B ELF 直读；EDI=3 @0xd38467
		return nil, errors.New("未找到业务模型路由配置"), 10132                                 // msg 33B@0x1116397；fundamental itab 0x1af6520 + callers @0xd3846c；0x2794 @0xd384ec（判 10f）
	}
	c.Set("dst_url", domain)                                        // 键 7B@0x10f4231；convTstring @0xd3780b；Set fun+0x170 @0xd3783d
	log.NewLogger(c).Info("request openai not stream api ", domain) // NewLogger @0xd3784f；串头 0x1af55d0→30B；zap Info EDI=2 @0xd378d4
	start := time.Now()                                             // 0x4d8300 @0xd378d9 → [RSP+0x358/0x360/0x630]
	apikeyShort := intid.ApiKeyShortString(c)                       // 0xd1ad60 @0xd37906
	c.Set("real_model", modelType)                                  // 键 10B@0x10f8222；convTstring @0xd3792b；Set @0xd3795d
	cfg, err := config.GetCnf()                                     // 0xd17160 @0xd3797a + 双 512B duffcopy（0xd37994/0xd379ca）——副本基 0xb98（判 10i）
	timeout := 600                                                  // 0x258 @0xd379db/0xd37a13
	var saesApiKey string                                           // 副本 +0x1a0=416 槽；err!=nil 零值直落 @0xd379d8-0xd379e5
	var useSaes bool                                                // 副本 +0x1b1=433（MOVZX @0xd37a28）
	if err == nil {                                                 // 0xd379d3 TEST RAX → err!=nil 直落 0xd37a47
		if v, ok := cfg.ConstCfg["openai_model_not_stream_timeout"]; ok && v > 0 { // mapaccess2_faststr（0xf8c440 map[string]int）键 31B@0x111309e @0xd37a02；JG @0xd37a11
			timeout = v
		}
		saesApiKey = cfg.SaasApikey             // +0x1a0 装配 @0xd37a18-0xd37a43（len==0 归一化 CMOV，wave-1 同形）
		useSaes = cfg.UseAscendSafetyReplyModel // +0x1b1 MOVZX @0xd37a28
	}
	if useSaes && modelType == "360gpt-turbo-32k-responsibility" { // 0xd37a60 TEST R8B（useSaes 门控）+ 0xd37a8f memequal 复核
		p := &openai_model_entity.OpenaiModelParams{} // newobject 0x10b8300 @0xd37ae0
		json.Unmarshal(modelParam, p)                 // 0xd37b0f（err 忽略，报告面如实）
		p.Model = "responsibility"                    // 14B@0x10fc691 @0xd37b38（写屏障慢路 0xd37b2d）
		modelParam, _ = json.Marshal(p)               // convT 0x40fac0 @0xd37b49 + Marshal 0x521c60 @0xd37b58（err 忽略）
	}
	log.NewLogger(c).Info("get openai model params:", string(modelParam))                                                                               // NewLogger @0xd37ba0；串头 0x1af5550→24B；slicebytetostring @0xd37bef；Info EDI=2 @0xd37c28
	ctx, cancel := context.WithTimeout(context.Background(), time.Duration(timeout)*time.Second)                                                        // :385 同构 @0xd37c4a（IMUL 0x3b9aca00 @0xd37c35；backgroundCtx itab 0x1b007b0 + zerobase）
	defer cancel()                                                                                                                                      // defer#1：deferprocStack @0xd37c6f（[RSP+0x3d0]，14 出口统一 deferreturn 0x43be40）
	client := httplib.NewBeegoRequestWithCtx(ctx, domain, "POST")                                                                                       // 0xd08240 @0xd37ca9（"POST" 4B@0x10e9ef7）
	client.Body([]byte(modelParam))                                                                                                                     // 0xd08580 @0xd37ce5（convTslice 0x40fdc0 @0xd37cce + iface 类型字 []uint8 0xf293e0 @0xd37cd3——RawMessage 定义类型不过 beego Body 的 case []byte 判定，源码显式 []byte 转换；rtype 身份 MOD-038/B10/B13 三独立批一致裁定+本轮 kind=0x17/size=24 描述符直读吻合）
	client.SetTransport(modelTransport)                                                                                                                 // 判 10b：单行 setter 内联——itab 0x1af7200 @0xd37cf1 + 全局 [0x2262b38] @0xd37cea → setting.Transport [req+0x58/0x60] @0xd37cf8/0xd37d1d（写屏障慢路 0xd37d05）
	client.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json"}                                         // 0xd37d21-0xd37ddf：req 指针链 [client+0x10]+0x38 + Canonical 0x741300 @0xd37d40 + [1]string 0xf4d800 + mapassign 0x417e60 @0xd37da0
	client.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Authorization")] = []string{"Bearer " + intid.ApiKeyString(c)}                         // ApiKeyString @0xd37df2 + concatstring2 @0xd37e0b（"Bearer "@0x10f3cdc）+ Canonical @0xd37e45 + mapassign @0xd37ec0
	client.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("360GPT-Organization")] = []string{strconv.FormatInt(int64(intid.RealOrgIdInt(c)), 10)} // RealOrgIdInt @0xd37f12 + FormatInt @0xd37f20（EBX=0xa）+ Canonical @0xd37f5a + mapassign @0xd37fd4
	client.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("u-request-id")] = []string{intid.RequestIdString(c)}                                   // RequestIdString @0xd3802a + Canonical @0xd38064 + mapassign @0xd380e0
	pb := &httplib_filter.PrometheusBuilder{Api: domain, Module: "openai_not_stream"}                                                                   // 判 10c：newobject 0xff3100 @0xd38153 + Api 装配 @0xd38158 + Module 17B@0x11001af @0xd38192
	client.AddFilters(pb.FilterChain)                                                                                                                   // 方法值 funcval{0xd257c0, pb} @0xd3812e-0xd381c8（newobject 0xfd9fe0 + 捕获写屏障）+ AddFilters 内联体：[req+0x88/0x90/0x98] 读 @0xd381dc-0xd381ee + growslice 0x4556e0 容量分支 @0xd381f8/0xd38211 + typedslicecopy 0x418c60 @0xd38268 + 写回 @0xd3827d-0xd382c1
	h := c.Header()                                                                                                                                     // fun+0xb0 @0xd382e0；nil 直落 0xd38805
	if h != nil {                                                                                                                                       // 0xd382e2 TEST RAX
		h2 := h.Clone()         // net/http Header.Clone 编译器全量内联展开（nv 累计循环 @0xd38536-0xd3857c + makeslice(string,Σ) @0xd3858b + makemap hint=len(h) @0xd38612 + 逐键 typedslicecopy/sv[:n:n] @0xd386f6/0xd38740——wave-1 GetResult 同形）
		for k, vv := range h2 { // 0xd38845 mapiterinit（0x1085600 map[string][]string）
			if strings.HasPrefix(k, "Zhinaoextra-") && len(vv) > 0 { // 前缀 12B@0x10fa755：双 memequal 0xd388d6/0xd3892e（第二段=TrimPrefix 内联）+ len>0 TEST @0xd3890d
				client.GetRequest().Header[textproto.CanonicalMIMEHeaderKey(strings.TrimPrefix(k, "Zhinaoextra-"))] = []string{vv[0]} // k[12:] 切片守卫 @0xd38964 JC 0xd3adae；vv[0] 首值 @0xd3897e-0xd3898e；Canonical+mapassign @0xd389a9/0xd38a23
			}
		}
	}
	if modelType == "360gpt-turbo-32k-responsibility" && saesApiKey != "" { // 判 10e：0xd38a73 len 0x1f + 0xd38a91 memequal + 0xd38a9e TEST [RSP+0x260]——零 useSaes 复测（报告面勘误）
		client.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Authorization")] = []string{"Bearer " + saesApiKey} // concatstring2 @0xd38ac5 + Canonical @0xd38b00 + mapassign @0xd38b80——覆写前值
	}
	resp, err := client.Response() // getResponse 0xd09920 @0xd38bd8（Response() 单行包装内联，判 10a）
	if err != nil {                // 0xd38be0 TEST RBX → 0xd39d3e
		msg := err.Error()                                                        // itab fun[0]=Error @0xd39d55
		if strings.Index(msg, http.StatusText(http.StatusTooManyRequests)) >= 0 { // StatusText 0x7b6660 @0xd39d6c（0x1ad）+ Index 0x515200 @0xd39d87（判 10g）
			log.Error(c, fmt.Sprintf("%s gpu busy", modelType), err.Error()) // 格式串 11B@0x10f9367 + Sprintf @0xd39de6；Error 再调 @0xd39e0f；EDI=2 @0xd39ed9
			return nil, errors.New(err.Error()), 10133                       // Error 三调 @0xd39ef2；callers @0xd39f04；0x2795 @0xd39f93（判 10f）——GPU 过载分类
		}
		if strings.Index(err.Error(), "context canceled") < 0 { // 0xd3a000 Index（16B @0x10fde88）——Error 再调 @0xd39ff2 非 msg 复用；JGE @0xd3a008 免日志
			log.Error(c, "get openai not stream error:", err.Error()) // 串头 0x1af55e0→28B ELF 直读；Error 再调 @0xd3a022；EDI=2 @0xd3a0c2
		}
		return nil, errors.New(err.Error()), 10132 // Error 四调 @0xd3a0db；callers @0xd3a0ed；0x2794 @0xd3a17c（判 10f）——默认分类（context canceled 静默路径同码）
	}
	if resp.Body == nil { // +0x40 tab TEST @0xd38bed → 0xd39c32
		log.Error(c, "get openai not stream response body empty")   // 判 10j：串头 0x1af55f0→41B @0x112157b ELF 全文直读（报告面截断 "b…" 勘误）；EDI=1 @0xd39c6e
		return nil, errors.New("model body error body null"), 10132 // fundamental msg 26B@0x110bf31 @0xd39c73-0xd39c94；0x2794 @0xd39cf1（判 10f）
	}
	defer resp.Body.Close()            // defer#2：方法值编译件 FUNC-0xd3ae40（repo_result.go:428）——funcval{0xd3ae40, Body.tab, Body.data} @0xd38c19-0xd38c30 + deferprocStack @0xd38c50（判 10k）
	body, err := io.ReadAll(resp.Body) // convI2I io.Reader 0xfa5aa0 @0xd38c80 + ReadAll 0x481b20 @0xd38c8d
	if err != nil {                    // 0xd38c92 TEST RDI
		log.Error(c, "get openai not stream response read body err", resp.StatusCode) // [2]any：串头 0x1af5600→44B + StatusCode +0x10 int 装箱 0xf3a640 @0xd38cf7；EDI=2 @0xd38d33
		return nil, errors.New(err.Error()), 10132                                    // Error @0xd38d4c；callers @0xd38d60；0x2794 @0xd38df1（判 10f）
	}
	c.Set("model_cost", time.Now().Sub(start).Milliseconds()) // Now @0xd38e56 + Sub(start) @0xd38e73 + 魔除 0x431bde82d7b634db + convT64 @0xd38ea0；键 10B@0x10f820e；Set @0xd38ed2
	prometheus.Wrapper.LatencyLog(prometheus.LatencyRecord{   // Wrapper 全局 [0x22623b0] @0xd38ef6；CALL 0xcf9c60 @0xd38fab；56B 记录寄存器装配 @0xd38efd-0xd38f9c（wave-1 同形）
		Time:   time.Now().Sub(start), // 二次 Sub @0xd38ed4-0xd38ef1（源级重算直证）
		Api:    modelType,             // +0x08/+0x10 @0xd38f29/0xd38f41
		Module: "Not Stream Res",      // 14B@0x10fc2a1 @0xd38f49-0xd38f58（ELF 直读）
		Method: apikeyShort,           // +0x28/+0x30 @0xd38f64/0xd38f74
	})
	response := &openai_model_entity.OpenaiNotStreamResponse{} // newobject 0x107e860 @0xd38fb7
	if err := json.Unmarshal(body, response); err != nil {     // 0xf15620 @0xd38fe6；JNZ @0xd38fee → 0xd39a5e
		log.Error(c, "unmarshal openai not stream response is error message ", string(body), err.Error()) // 串头 0x1af5620→54B；EDI=3 @0xd39b5a
		return nil, errors.Wrap(err, "unmarshal openai not stream response err"), 10134                   // Wrap 0xa57240 @0xd39b80（40B @0x11201ef）；0x2796 @0xd39baa（判 10f）
	}
	if len(response.Choices) == 0 { // +0x8 TEST @0xd39000 → 0xd3901d
		errorResponse := &openai_model_entity.OpenaiNotStreamErrorResponse{} // newobject 0xfc75a0 @0xd39024
		if err := json.Unmarshal(body, errorResponse); err != nil {          // 0xf15560 @0xd39062
			log.Error(c, "unmarshal openai not stream response is error message ", string(body), err.Error()) // 同 54B 串头；EDI=3 @0xd39160
			return nil, errors.New(string(body)), 10134                                                       // slicebytetostring 双调 @0xd39109/0xd39177（源级 []byte→string 往返直证）；callers @0xd3918c；0x2796 @0xd3921b（判 10f）
		}
		switch {
		case errorResponse.Error.Code == strconv.FormatInt(http.StatusTooManyRequests, 10): // 判 10g：FormatInt 0x48d160 @0xd3926f（EAX=0x1ad/EBX=0xa——运行时调用非编译期常量）+ len/memequal @0xd39280-0xd39291
			log.Error(c, fmt.Sprintf("%s gpu busy", modelType)) // Sprintf 单参 @0xd398cf（"%s gpu busy" 11B）；EDI=1 @0xd39957
			return nil, errors.New(string(body)), 10133         // 0x2795 @0xd39a12（判 10f）——上游业务码 429 分类
		case errorResponse.Error.Code == "content_filter": // len==0xe @0xd392a6 + 三段立即数 @0xd392b4-0xd392dc（"content_"/"filt"/"er"）
			c.Set("third_risk", true)                                        // 键 10B@0x10f8218；true 静态 0x2212ac8；bool 0xf3a500 @0xd39317
			log.Error(c, fmt.Sprintf("hit azure content management policy")) // 零实参 Sprintf @0xd3932d（35B @0x1118f00）；EDI=1 @0xd393b2
			return nil, errors.New(string(body)), 10136                      // 0x2798 @0xd39471（判 10f）——内容风控分类
		case errorResponse.Error.Message == "": // +0x18 TEST JZ @0xd394be → 0xd396e5
			log.Error(c, "unmarshal openai not stream response empty", string(body)) // 42B@0x1122711；EDI=2
			return nil, errors.New(string(body)), 10135                              // 0x2797 @0xd39831（判 10f）
		default:
			channelId := resp.Header.Get("Channel-Id")                                                                  // Header@resp+0x38 @0xd394d1 + Get 0x73ebc0 @0xd394e1（10B @0x10f86aa）
			log.Error(c, "unmarshal openai not stream response is error message ", string(body), " channel:"+channelId) // concatstring2 @0xd3958c（" channel:" 9B@0x10f73e5）；EDI=3 @0xd395xx 区（0xd397c0 区汇入）
			return nil, errors.New(string(body)), 10137                                                                 // 0x2799 @0xd3969b（判 10f）
		}
	}
	var choices []openai_model_entity.OpenaiNotStreamResponseChoices // 追加式（growslice elem 144B）——nil 起始 @0xd39010-0xd39016 四寄存器清零
	for i := range response.Choices {                                // 循环头 @0xd3a206（JGE @0xd3a223 → S14）
		ch := response.Choices[i] // duffcopy 144B（0x4746c2）@0xd3a251
		var input string
		switch v := ch.Message.Content.(type) { // 类型三岔 @0xd3a25a-0xd3a2e5：itab hash dword @+0x10 直读（0x778cdb8=string/0xd99de76=[]interface{}，类型字 0xf3a4c0/0xf29fe0）
		case string:
			input = v // 直取 @0xd3a2ba-0xd3a2ce
		case []interface{}:
			for _, it := range v { // 内层循环 0xd3ab74-0xd3acb7（16B iface 步长）
				switch e := it.(type) { // 元素二岔 @0xd3aba0/0xd3ac33（hash 0x778cdb8/0x38a195a4，类型字 0xf3a4c0/0xf8c800）
				case string:
					input += e // concatstring2 @0xd3abcb
				case map[string]interface{}:
					for _, mv := range e { // hiter 二次迭代 0x4141c0/0x414460 @0xd3ac85/0xd3acd7
						if s, ok := mv.(string); ok { // comma-ok @0xd3ad07-0xd3ad1b（双失败路径均跳过——非 panic 断言）
							input += s // concatstring2 @0xd3ad30
						}
					}
				}
			}
		}
		ch.Message.Content = removeImageMarkdown(input) // 0xd375c0 @0xd3a2eb + convTstring 回装 @0xd3a366-0xd3a37a（重组其余字段直拷 @0xd3a326-0xd3a43a）
		choices = append(choices, ch)                   // growslice 0x4556e0（0x1042320）@0xd3a480 + typedmemmove 0x418b20 @0xd3a4d3 + duffcopy 回写 @0xd3a50a
		if ch.FinishReason == "content_filter" {        // len==0xe @0xd3a513 + 三段立即数 @0xd3a52e-0xd3a560
			c.Set("third_risk", true) // @0xd3a597
		}
	}
	prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // #1 CALL 0xcf9940 @0xd3a6a0；64B 模板 0x1b01f00..0x1b01f30 duffcopy（Module 模板承载）
		Times:  float64(response.Usage.PromptTokens), // +0x58 CVTSI2SD @0xd3a5e2
		Api:    modelType,                            // +0x08/+0x10 @0xd3a62c/0xd3a644
		Module: "Token Usage NotStream",              // 模板 21B @0x1105110（ELF 直读）
		Method: apikeyShort,                          // +0x28/+0x30 @0xd3a654/0xd3a664
		Code:   1,                                    // [RSP+0x7b8]=1 @0xd3a66c——prompt 侧 Code=1
	})
	prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // #2 CALL 0xcf9940 @0xd3a775
		Times:  float64(response.Usage.CompletionTokens), // +0x50 CVTSI2SD @0xd3a6bb
		Api:    modelType,                                // @0xd3a705/0xd3a725
		Module: "Token Usage NotStream",                  // 模板复拷
		Method: apikeyShort,                              // @0xd3a726/0xd3a73d
		Code:   0,                                        // [RSP+0x778]=0 @0xd3a745——completion 侧 Code=0
	})
	var paramMsg []byte
	if s := intid.ParamMessageOuterString(c); s != "" && json.Valid([]byte(s)) { // 三调形态 @0xd3a78a/0xd3a7ac/0xd3a7e6（编译器零 CSE）+ json.Valid 0x52b3a0 @0xd3a7c5；不合法/空 → nil
		paramMsg = []byte(s) // stringtoslicebyte 0x4599c0 @0xd3a7f3
	}
	var datasets []byte
	if s := intid.ResponseDatasetsInfoString(c); s != "" { // 双调 @0xd3a820/0xd3a842
		datasets = []byte(s) // stringtoslicebyte @0xd3a84f
	}
	id := intid.RequestIdString(c) // 0xd17720 @0xd3a880
	if response.Id != "" {         // +0x28 TEST @0xd3a891
		id = id + "|" + response.Id // concatstring3 0x459520 @0xd3a8b4（"|"@0x1aede20 1B）——Id 改写为 requestId|resp.Id
	}
	reply := openai_model_entity.OpenaiNotStreamResponse{ // 栈 168B duffzero（0x474374）@0xd3a90a + 逐槽装配 @0xd3a913-0xd3aa03
		Choices: choices,                     // [RSP+0x538/0x308/0x310] → +0x00..0x10
		Created: response.Created,            // +0x18 → reply+0x18 @0xd3a91b
		Id:      id,                          // → +0x20 @0xd3a927
		Model:   intid.RequestModelString(c), // 0xd17960 @0xd3a8d9 → +0x30 @0xd3a947
		Usage: openai_model_entity.OpenaiNotStreamResponseUsage{ // 判 10h：asm 仅三字拷贝 @0xd3a987-0xd3a9a3——cache 对字段零回填（零值）
			CompletionTokens: response.Usage.CompletionTokens, // +0x50
			PromptTokens:     response.Usage.PromptTokens,     // +0x58
			TotalTokens:      response.Usage.TotalTokens,      // +0x60
		},
		Messages: json.RawMessage(paramMsg), // → +0x78 @0xd3a9ab-0xd3a9c3
		Context:  json.RawMessage(datasets), // → +0x90 @0xd3a9cb-0xd3aa03；Object 不回填（零值）
	}
	if response.Usage.PromptTokens > 0 { // +0x58 JLE @0xd3aa12
		c.Set("prompt_tokens", response.Usage.PromptTokens) // 键 13B@0x10faed6；int 装箱 0xf3a640 @0xd3aa14
	}
	if response.Usage.CompletionTokens > 0 { // +0x50 JLE @0xd3aa57
		c.Set("completion_tokens", response.Usage.CompletionTokens) // 键 17B@0x10ff599 @0xd3aa59
	}
	if response.Usage.TotalTokens > 0 { // +0x60 JLE @0xd3aa9c
		c.Set("total_tokens", response.Usage.TotalTokens) // 键 12B@0x10f9d71 @0xd3aaa0
	}
	replyJson, _ := json.Marshal(reply) // convT 0x40fac0 @0xd3aae6 + Marshal 0x521c60 @0xd3aaf5（err 忽略）
	return replyJson, nil, 0            // [RSP+0x688/0x690/0x698] 装配 @0xd3ab04-0xd3ab0a；err=nil errCode=0 @0xd3ab12-0xd3ab1b
}

// Reconstruction of FUNC-0xd3aea0 (P06-B17) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// repo_result.go:525。OpenAI embeddings 端点（560 指令；判定链头注判 12）：beego httplib POST
// （context.Background 直入，无 WithTimeout——超时走 SetTimeout 5s 静态写，判 12b）+
// EmbeddingsBertParam{model,input} 请求体 + Authorization=getFreeEndpoint 随机键 + AddFilters
// PrometheusBuilder（判 12c）→ Bytes → Unmarshal 到 OpenaiEmbeddingsResponse 值返回；三错误
// 路径均返回刚 newobject 的零值 *response（asm 72B MOVUPS 区直读）。错误码族（asm 立即数
// 亲手换算+code 表交叉核对）：0x27df=10207（Marshal）/0x27e0=10208（Bytes）/0x27e1=10209
// （Unmarshal，errors.New 内联 fundamental）——与报告面一致零勘误。
func (r *repo) GetEmbeddingResult(c gin_core.Context, model string, input interface{}) (bert_model_entity.OpenaiEmbeddingsResponse, error, int) {
	response := new(bert_model_entity.OpenaiEmbeddingsResponse)                // newobject 0x1046a60 @0xd3af39（三错误路径 *response 零值回源）
	param := bert_model_entity.EmbeddingsBertParam{Model: model, Input: input} // 栈 32B @RSP+0x158 装配 @0xd3af58-0xd3af90
	paramJson, err := json.Marshal(param)                                      // convT 0x40fac0（类型 0xff5900）@0xd3afa7 + Marshal 0x521c60 @0xd3afb6
	if err != nil {                                                            // 0xd3afc2 TEST
		log.Error(c, "post openai embeddings marshal param err", err.Error())                 // 串头 0x1af5640→40B @0x1120217 ELF 直读；EDI=2
		return *response, errors.Wrap(err, "post openai embeddings marshal param err"), 10207 // Wrap 0xa57240 @0xd3b096（40B @0x1120217）；0x27df @0xd3b136（判 12 码面）
	}
	maxToken := intid.PromptTokensInt(c)                                                                      // 0xd1a520 @0xd3b173——仅透传 getFreeEndpoint 第 4 参（该参未被其消费，getFreeEndpoint 判 6⑥）
	_, apiBase, apiKey := r.getFreeEndpoint(c, model, maxToken)                                               // 0xd36e80 @0xd3b1a3（Channel 首返回 RAX/RBX 零保存直证——asm @0xd3b1c2 区重载覆盖）
	api := r.getDomain(c, "openai_model", model) + "/v1/embeddings"                                           // scene 12B@0x10fa73d @0xd3b1e2 + getDomain 0xd33f40 @0xd3b1f6 + 路径 14B@0x10fc69f @0xd3b1fe + concatstring2 @0xd3b20f
	log.NewLogger(c).Info("request openai embeddings api ", api, apiBase)                                     // NewLogger 0xd1b960 @0xd3b231；串头 0x1af5650→30B 含尾空格；Info EDI=3 @0xd3b2e1
	req := httplib.NewBeegoRequestWithCtx(context.Background(), api, "POST")                                  // backgroundCtx itab 0x1b007b0 + zerobase @0xd3b2e8-0xd3b2ef；0xd08240 @0xd3b310——无 WithTimeout（判 12b）
	req.Body(paramJson)                                                                                       // paramJson 系纯 []byte（Marshal 产物）：convTslice []uint8 0xf293e0 为装箱非显式转换（与 RawMessage 判 10 波次显式转换形态区分）；Body 0xd08580 @0xd3b346
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json"}  // req 链 [req+0x10]+0x38 逐点重载 @0xd3b353-0xd3b35b + Canonical 0x741300 @0xd3b371 + [1]string 0xf4d800 + mapassign 0x417e60 @0xd3b3cb
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Authorization")] = []string{"Bearer " + apiKey} // concatstring2 @0xd3b428（"Bearer "@0x10f3cdc）+ req 链重载 @0xd3b43a-0xd3b44a + Canonical @0xd3b460 + mapassign @0xd3b4e0（双头止——无 org/request-id 头）
	req.SetTimeout(5*time.Second, 5*time.Second)                                                              // 判 12b：beego SetTimeout 双字段 setter 内联——单常量 0x12a05f200 @0xd3b523 → setting.ConnectTimeout [req+0x38] @0xd3b535 + ReadWriteTimeout [req+0x40] @0xd3b539（报告面 req.Setting 直写系对内联形态的简写，跨包未导出字段不可编译，判 10b 同口径）
	pb := &httplib_filter.PrometheusBuilder{Api: api, Module: "openai_embeddings"}                            // 判 12c：newobject 0xfd9fe0 闭包 @0xd3b549 + FilterChain_fm 0xd257c0 @0xd3b55d + builder 0xff3100 @0xd3b567 + Api 捕获 @0xd3b573 + Module 17B@0x11001c0 @0xd3b5aa（报告面 NewPrometheusBuilder(api,…) 系简写——包内无该构造函数，B36 交付面直证；装配形态=组合字面量+方法值，判 10c 同构）
	req.AddFilters(pb.FilterChain)                                                                            // 内联体：[req+0x88/0x90/0x98] FilterChains 读 @0xd3b5f4-0xd3b606 + growslice 0x4556e0（elem 0xf84820）@0xd3b629 + typedslicecopy 0x418c60 @0xd3b680
	res, err := req.Bytes()                                                                                   // 0xd0a560 @0xd3b6e2
	if err != nil {                                                                                           // 0xd3b6e8 TEST
		log.Error(c, "openai embeddings api err", err.Error(), input)          // 串头 0x1af5660→25B @0x110a977；EDI=3 @0xd3b7d5（input eface 原样透传第三参）
		return *response, errors.Wrap(err, "openai embeddings api err"), 10208 // Wrap @0xd3b800（25B @0x110a977）；0x27e0 @0xd3b8a0
	}
	if err := json.Unmarshal(res, response); err != nil { // *0xf20ba0 LEA @0xd3b8c8 + Unmarshal 0x51b400 @0xd3b8d7
		log.Error(c, "unmarshal openai embeddings response err res:", string(res))      // 串头 0x1af5670→45B @0x1125b6c（"...err res:" 全文 ELF 直读）；EDI=2
		return *response, errors.New("unmarshal openai embeddings response err"), 10209 // fundamental 内联：callers 0xa58220 @0xd3b980 + newobject 0x1005b80 @0xd3b994 + msg 40B@0x112023f @0xd3b9a1；0x27e1 @0xd3ba76
	}
	return *response, nil, 0 // 72B MOVUPS 装配 @0xd3b805-0xd3b848 区同形；零值回源直证
}

// Reconstruction of FUNC-0xd3bba0 (P06-B17) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// repo_result.go:561。OpenAI images/generations 端点（536 指令；判定链头注判 12）：非流式
// 图片生成 POST（beego httplib + modelTransport 注入判 12d + ConstCfg 可配超时 + defer
// cancel 判 12e）→ Bytes 原样 json.RawMessage 透传（零 Unmarshal）。错误分类：err 文本含
// http.StatusText(429)→10701（"%s gpu busy"，Wrap msg 复用同格式串）/否则→10702。
// 错误码族（asm 亲手换算+code 表核对）：0x29cd=10701 @0xd3c591 / 0x29ce=10702 @0xd3c6eb /
// 成功 0——与报告面一致零勘误；getFreeEndpoint maxToken 实参=0 常量（XOR R8D,R8D @0xd3bcf5，
// 报告未决 4 按直读落定）。
func (r *repo) GetImagesGenerationsResult(c gin_core.Context, modelType string, modelParam json.RawMessage) (json.RawMessage, error, int) {
	log.NewLogger(c).Info("get openai images generations params:", string(modelParam)) // NewLogger；串头 0x1af5680→37B 无尾空格 @0x111c040；Info EDI=2 @0xd3bcc8
	_, apiBase, apiKey := r.getFreeEndpoint(c, modelType, 0)                           // 0xd36e80 @0xd3bcf8——maxToken=0 编译期常量（XOR R8D @0xd3bcf5）；Channel 首返回零保存（@0xd3bd1d 区重载）
	api := r.getDomain(c, "openai_model", modelType) + "/v1/images/generations"        // scene @0xd3bd3d + getDomain @0xd3bd51 + 路径 22B@0x1106a56 @0xd3bd59 + concatstring2 @0xd3bd6a
	log.NewLogger(c).Info("request openai images generations api ", api, apiBase)      // 串头 0x1af5690→38B 含尾空格；Info EDI=3 @0xd3be45
	cfg, err := config.GetCnf()                                                        // 0xd17160 @0xd3be73 + duffcopy 对
	timeout := 600                                                                     // 0x258 @0xd3bebe/0xd3bef1 双落点
	if err == nil {                                                                    // TEST RAX @0xd3beb9
		if v, ok := cfg.ConstCfg["openai_model_images_generations_timeout"]; ok && v > 0 { // mapaccess2 0x417a80 @0xd3bee0；键 39B@0x111f043 @0xd3bed4；JG @0xd3beef
			timeout = v
		}
	}
	ctx, cancel := context.WithTimeout(context.Background(), time.Duration(timeout)*time.Second)              // backgroundCtx @0xd3befd-0xd3bf04；IMUL 0x3b9aca00 @0xd3bef6；0x53ea60 @0xd3bf0b
	defer cancel()                                                                                            // 判 12e：open-coded defer——cancel funcval [RSP+0x780] @0xd3bf10 + 武装标志 [RSP+0x207]=1 @0xd3bf18，三出口（0xd3c786/0xd3c5b0/0xd3c70a）统一清零后调用；报告面「三路径显式 cancel()」伪源码形态勘误（10702 出口 Wrap @0xd3c6c1 先于 cancel @0xd3c70a——显式调用不可编译为此序）
	req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")                                                   // WithTimeout ctx 传入 @0xd3bf40（与 GetEmbeddingResult Background 直入分叉）
	req.Body([]byte(modelParam))                                                                              // RawMessage 显式 []byte 转换（convTslice []uint8 0xf293e0 @0xd3bf6a——判 10 波次同形）；Body @0xd3bf80
	req.SetTransport(modelTransport)                                                                          // 判 12d：itab 0x1af7200 @0xd3bf8c + 全局 [0x2262b38] @0xd3bf85 → setting.Transport [req+0x58/0x60] @0xd3bf93/0xd3bfba（判 10b 同构内联）
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json"}  // Canonical @0xd3bfe0 + mapassign @0xd3c040
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Authorization")] = []string{"Bearer " + apiKey} // concatstring2 @0xd3c0a0 + Canonical @0xd3c0da + mapassign @0xd3c154（双头止）
	pb := &httplib_filter.PrometheusBuilder{Api: api, Module: "openai_images_generations"}                    // 闭包装配 @0xd3c1a6-0xd3c1c4 + Api 捕获 + Module 25B@0x110a990 @0xd3c20a（判 12c）
	req.AddFilters(pb.FilterChain)                                                                            // growslice @0xd3c289 + typedslicecopy @0xd3c2e0
	res, err := req.Bytes()                                                                                   // 0xd0a560 @0xd3c342
	if err == nil {                                                                                           // TEST RDI @0xd3c347 → 0xd3c746 成功出口（defer cancel 后装配 RawMessage 三字返回）
		return res, nil, 0 // 0xd3c746-0xd3c767 结果槽 + 0x29 码零 @0xd3c767；defer cancel @0xd3c786
	}
	if strings.Index(err.Error(), http.StatusText(http.StatusTooManyRequests)) >= 0 { // err.Error() itab fun[0] @0xd3c367；StatusText 0x7b6660 @0xd3c380（0x1ad @0xd3c379）；Index 0x515200 @0xd3c3a0；未命中 JL 0xd3c5ec
		log.Error(c, fmt.Sprintf("%s gpu busy", modelType), err.Error())           // 判 12f：Sprintf 调用 #1 @0xd3c400（格式串 11B@0x10f9367）；Error itab @0xd3c429；EDI=2 @0xd3c4f6
		return nil, errors.Wrap(err, fmt.Sprintf("%s gpu busy", modelType)), 10701 // Sprintf 调用 #2 @0xd3c54c（编译器零 CSE——源码两处独立调用，报告面 msg 单变量复用形态勘误）；Wrap 0xa57240 @0xd3c567；0x29cd @0xd3c591——GPU 过载分类
	}
	log.Error(c, "get openai images generations error:", err.Error())          // 串头 0x1af56a0→36B @0x111a90c；Error itab @0xd3c600；EDI=2 @0xd3c6a0
	return nil, errors.Wrap(err, "get openai images generations error"), 10702 // Wrap 0xa57240 @0xd3c6c1（35B @0x1118f23）；0x29ce @0xd3c6eb——默认分类；defer cancel @0xd3c70a
}

// Reconstruction of FUNC-0xd3c860 (P06-B17) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// repo_result.go:598。multipart 文件上传 → Moonshot /v1/files（730 指令，判定链见头注判 11）：
// 裸 net/http 传输（判 11a）+ purpose 死参（判 11b）+ multipart 四件套（判 11c）+ Add/Set
// 双头形态（判 11d）+ 三错误码分支串头勘误（判 11e）。凭据 §12 等长脱敏见
// moonshotAuthorization 常量注。闭包 FUNC-0xd3d900/0xd3d8a0 = 两分支 defer res.Body.Close()
// 方法值编译件（repo_result.go:633/642，判 11 尾注）。
func (r *repo) UploadFile(c gin_core.Context, purpose string, fileInfo multipart.File, fileHeader *multipart.FileHeader) (json.RawMessage, error, int) {
	log.NewLogger(c).Info("get moonshot file upload params : ", fileHeader.Filename) // NewLogger @0xd3c8da；串头 0x1af56b0→34B；FileHeader.Filename@+0 解引 @0xd3c91f；convTstring @0xd3c929；Info EDI=2 @0xd3c960
	payload := new(bytes.Buffer)                                                     // newobject 0x100a7e0 @0xd3c96c
	writer := multipart.NewWriter(payload)                                           // randomBoundary 0x746c80 @0xd3c97a + newobject 0x100bda0（w=iface{0x1af6e60,payload}/boundary 双赋值内联 @0xd3c998-0xd3c9fd）
	writer.WriteField("purpose", "file-extract")                                     // 0x747760 @0xd3ca19（7B@0x10f468a/12B@0x10fa761——purpose 形参死值不入体，判 11b）
	part2, err := writer.CreateFormFile("file", filepath.Base(fileHeader.Filename))  // Base 0x53a420 @0xd3ca2d + CreateFormFile 0x747260 @0xd3ca4c（"file" 4B@0x10e9eeb）
	if _, err := io.CopyBuffer(part2, fileInfo, nil); err != nil {                   // convI2I io.Reader 0xfa5aa0 @0xd3ca70 + CopyBuffer 0x481180 @0xd3ca98（buf nil）
		log.Error(c, "copy file info to part2 error ", err.Error())          // 串头 0x1af56c0→30B 含尾空格；EDI=2 @0xd3cb52
		return nil, errors.Wrap(err, "copy file info to part2 error"), 10801 // Wrap 0xa57240 @0xd3cb70（29B @0x11105dd）；0x2a31 @0xd3cb9a（判 11f）
	}
	if err := writer.Close(); err != nil { // 0x747820 @0xd3cbe6
		log.Error(c, "file upload writer close error ", err.Error())          // 串头 0x1af56d0→31B；EDI=2 @0xd3cca0
		return nil, errors.Wrap(err, "file upload writer close error"), 10802 // Wrap（30B @0x1111c49）@0xd3ccc0；0x2a32 @0xd3ccea（判 11f）
	}
	client := new(http.Client)                                                                                        // newobject 0x103e120 @0xd3cd35——Transport 零值 → http.DefaultTransport 全局读取面
	req, err := http.NewRequestWithContext(context.Background(), "POST", "https://api.moonshot.cn/v1/files", payload) // 0x7a0980 @0xd3cd79（URL 32B@0x11148a5 ELF 直读；判 11a 直连不经路由池）
	if err != nil {
		log.Error(c, "file upload request upload interface new request error ", err.Error())          // 串头 0x1af56e0→55B；EDI=2 @0xd3ce32
		return nil, errors.Wrap(err, "file upload request upload interface new request error"), 10803 // Wrap（54B @0x112d14a）@0xd3ce50；0x2a33 @0xd3ce7a（判 11f）
	}
	req.Header.Add("Authorization", moonshotAuthorization)       // 判 11d：Canonical @0xd3cee0 + mapassign @0xd3cefa + growslice append @0xd3cf29（Add 追加形）；凭据 §12 脱敏——二进制原文 "Bearer sk-…" 58B @0x112fa40 不落盘
	req.Header.Set("Content-Type", writer.FormDataContentType()) // FormDataContentType 0x746be0 @0xd3cfa0 + Canonical @0xd3cfd3 + [1]string 0xf4d800 @0xd3cfec + mapassign @0xd3d044（Set 单值覆写形，判 11d）
	res, err := client.Do(req)                                   // 0x761960 @0xd3d097
	if err != nil {                                              // 0xd3d0a0 TEST RBX → 0xd3d710
		log.Error(c, "file upload request upload interface do request error ", err.Error())          // 判 11e：串头 0x1af56f0→54B @0x112d114（报告面误植 0x1af5700，勘误）；EDI=2 @0xd3d7b9
		return nil, errors.Wrap(err, "file upload request upload interface do request error"), 10804 // Wrap（53B @0x112c299）@0xd3d7d7；0x2a34 @0xd3d801（判 11f）
	}
	if res.StatusCode == 200 { // CMP [res+0x10],0xc8 @0xd3d0b1 → 0xd3d49f
		defer res.Body.Close()            // defer（200 分支）：方法值编译件 FUNC-0xd3d8a0（repo_result.go:642）——funcval{0xd3d8a0, Body.tab, Body.data} @0xd3d4be-0xd3d4d5 + deferprocStack @0xd3d4f2
		body, err := io.ReadAll(res.Body) // convI2I @0xd3d520 + ReadAll @0xd3d52d
		if err != nil {                   // 0xd3d532 TEST RDI
			log.Error(c, "file upload request upload interface get response error ", err.Error())          // 判 11e：串头 0x1af5700→56B @0x112e899；EDI=2 @0xd3d5e4
			return nil, errors.Wrap(err, "file upload request upload interface get response error"), 10805 // Wrap（55B @0x112dcd6）@0xd3d602；0x2a35 @0xd3d62c（判 11f）
		}
		return body, nil, 0 // [RSP+0x1f0/0x1f8/0x200] 三字返回 @0xd3d670-0xd3d680；deferreturn @0xd3d69a
	}
	defer res.Body.Close()            // defer（非 200 分支）：方法值编译件 FUNC-0xd3d900（repo_result.go:633）——funcval{0xd3d900, Body.tab, Body.data} @0xd3d0de-0xd3d0f5 + deferprocStack @0xd3d115
	body, err := io.ReadAll(res.Body) // convI2I @0xd3d140 + ReadAll @0xd3d154
	if err != nil {                   // 0xd3d160 TEST RDI
		log.Error(c, "file upload request upload interface get response error ", err.Error())          // 判 11e：同 0x1af5700/56B（报告面误植 0x1af56f0，勘误）；EDI=2 @0xd3d212
		return nil, errors.Wrap(err, "file upload request upload interface get response error"), 10805 // Wrap 同 0x112dcd6 @0xd3d230；0x2a35 @0xd3d25a（判 11f）
	}
	log.Error(c, "file retrieve request upload interface code not 200 ", http.StatusText(res.StatusCode), string(body)) // 串头 0x1af5710→52B（与 fundamental msg 0x112b8eb 同址复用）；StatusText 0x7b6660 @0xd3d2b7；slicebytetostring @0xd3d345；EDI=3 @0xd3d397
	return nil, errors.New("file retrieve request upload interface code not 200 "), 10805                               // fundamental callers @0xd3d3a0 + msg 52B @0x112b8eb @0xd3d3c1；0x2a35 @0xd3d420（判 11f）
}

// moonshotAuthorization — UploadFile Authorization 头值（二进制内嵌字面量 @0x112fa40/0x3a=58B，
// "Bearer sk-" 前缀形状 ELF 直读核对）。§12 凭据红线等长脱敏：占位串保形 58 字节（"Bearer "
// 前缀保留 + REDACTED_TOKEN 形体，真实值不落盘不可还原）——字节保真让位于凭据红线，密钥处置
// 登记-issue 跟踪（敏感词包 checkKeyVal 等长脱敏先例同口径）。
const moonshotAuthorization = "Bearer REDACTED_TOKEN_S12_0X112FA40_______________________" // §12：真实 58B @0x112fa40 已脱敏

// Reconstruction of FUNC-0xd3d960 (P06-B17) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// repo_result.go:651。Moonshot 文件列表（482 指令；判定链头注判 13）：裸 net/http GET 直连
// https://api.moonshot.cn/v1/files（不经 getDomain 路由池，UploadFile 判 11a 同面独立复核：
// new(http.Client) 零值 + context.Background + NewRequestWithContext 调用边），Authorization
// = Header.Add(moonshotAuthorization)（判 13c 静态字面量共享）；响应体不解析整体 json.RawMessage
// 透传。purpose 形参编译期死值（判 13f：DWARF 原型+from_rtti_method 双源直证
// ListFiles(c,purpose string)——asm 入口 RDI/RSI 零 spill 零读取，UploadFile purpose 判 11b
// 同形；报告身份表/伪码漏载该形参，勘误按二进制原型保留）。两分支 defer res.Body.Close()
// 方法值编译件（非 200=FUNC-0xd3e4c0 :672 / 200=FUNC-0xd3e460 :681，22 指令 itab fun[0]
// 单方法槽+argp 样板——折叠 defer 语句，B28/B35/R4W 先例）。错误码族（asm 立即数亲手换算+
// code 表核对）：0x2a36=10806（NewRequest）/0x2a37=10807（Do）/0x2a38=10808（两分支 ReadAll
// 错+非 200 fundamental）——@0xd3db8a/0xd3e3a1/0xd3de4c/0xd3e020/0xd3e1ec，与报告面一致零勘误；
// code.go:271-273 段在案。label "get moonshot list files params : " 暗示曾有参数传递、现版仅
// 两参（URL 字面量直入 Info）——原源码文案遗留如实落码。
func (r *repo) ListFiles(c gin_core.Context, purpose string) (json.RawMessage, error, int) {
	log.NewLogger(c).Info("get moonshot list files params : ", "https://api.moonshot.cn/v1/files")               // NewLogger @0xd3d9c8；串头 0x1af5720→33B @0x11163b8；convTstring(URL) @0xd3da11；Info EDI=2 @0xd3da45
	client := new(http.Client)                                                                                   // newobject 0x103e120 @0xd3da51——Transport 零值（判 13a）
	req, err := http.NewRequestWithContext(context.Background(), "GET", "https://api.moonshot.cn/v1/files", nil) // backgroundCtx @0xd3da5f 区；"GET" 3B@0x10e9364；URL 32B@0x11148a5；0x7a0980 @0xd3da8c
	if err != nil {
		log.Error(c, "file list request list interface new request error ", err.Error())          // 串头 0x1af5730→51B 含尾空格 @0x112accc；EDI=2 @0xd3db40
		return nil, errors.Wrap(err, "file list request list interface new request error"), 10806 // Wrap 50B @0x112a0bd @0xd3db60；0x2a36 @0xd3db8a/0xd3dbb6
	}
	req.Header.Add("Authorization", moonshotAuthorization) // 判 13c：Canonical 0x741300 @0xd3dbe9（13B @0x10fabe4）+ mapassign @0xd3dc03 + growslice append @0xd3dc32（Add 追加形，判 11d 同构）；凭据 §12 脱敏常量复用（同 0x112fa40 58B 字面量，四文件方法共享）
	res, err := client.Do(req)                             // 0x761960 @0xd3dcad
	if err != nil {                                        // 0xd3dcb5 TEST → 0xd3e359
		log.Error(c, "file list request list interface do request error ", err.Error())          // 串头 0x1af5740→50B @0x112a08b；EDI=2 @0xd3e359 区
		return nil, errors.Wrap(err, "file list request list interface do request error"), 10807 // Wrap 49B @0x1129481 @0xd3e377；0x2a37 @0xd3e3a1/0xd3e3cd（此出口 deferBits 未武装——两 defer 均在 StatusCode 分支内，判 13d）
	}
	if res.StatusCode == 200 { // CMP [res+0x10],0xc8 @0xd3dcb → 0xd3e090 200 分支
		defer res.Body.Close()            // defer（200 分支）：方法值编译件 FUNC-0xd3e460（repo_result.go:681）——funcval{0xd3e460, Body.tab, Body.data} @0xd3e090-0xd3e0b7 + deferBits [RSP+0x47]=2 @0xd3e0bf（判 13d open-coded）
		body, err := io.ReadAll(res.Body) // convI2I 0xfa5aa0 @0xd3e0d4 + ReadAll 0x481b20 @0xd3e0ed
		if err != nil {                   // 0xd3e0f2 TEST RDI
			log.Error(c, "file list request list get response error ", err.Error())          // 串头 0x1af5750→42B @0x112273b；EDI=2 @0xd3e1a4
			return nil, errors.Wrap(err, "file list request list get response error"), 10808 // Wrap 41B @0x11215a4 @0xd3e1c2；0x2a38 @0xd3e1ec；defer 先调 @0xd3e205
		}
		return body, nil, 0 // 原始响应体不解析整体透传 @0xd3e23e-0xd3e256；defer 先调 @0xd3e278
	}
	defer res.Body.Close()            // defer（非 200 分支）：方法值编译件 FUNC-0xd3e4c0（repo_result.go:672）——funcval{0xd3e4c0, Body.tab, Body.data} @0xd3dcf0 区 + deferBits bit0
	body, err := io.ReadAll(res.Body) // convI2I + ReadAll @0xd3dd40/0xd3dd4d
	if err != nil {                   // 0xd3dd52 TEST
		log.Error(c, "file list request list get response error ", err.Error())          // 同 42B 串头；EDI=2 @0xd3de04
		return nil, errors.Wrap(err, "file list request list get response error"), 10808 // Wrap 同 41B @0x11215a4 @0xd3de22；0x2a38 @0xd3de4c；defer 先调 @0xd3de5a
	}
	log.Error(c, "file list request list interface code not 200 ", http.StatusText(res.StatusCode), string(body)) // 串头 0x1af5760 与 fundamental msg 46B @0x1126c9a 同址复用；StatusText 0x7b6660 @0xd3deb7；slicebytetostring @0xd3df45；EDI=3 @0xd3df97
	return nil, errors.New("file list request list interface code not 200 "), 10808                               // fundamental callers @0xd3dfa0 + msg 46B @0x1126c9a；0x2a38 @0xd3e020；defer 先调 @0xd3e039
}

// Reconstruction of FUNC-0xd3e520 (P06-B17) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// repo_result.go:690。Moonshot 文件元信息查询（493 指令，ListFiles 同构，判 13）：GET
// /v1/files/{fileId}（fileId 运行时拼接无转义——url.PathEscape 不在出边，P10 候选）。错误码族
// （asm 亲手换算）：0x2a39=10809（NewRequest 与 Do 两阶段共用 @0xd3e77f/0xd3efa1）/0x2a3b=10811
// （ReadAll 错+非 200 @0xd3ea4a/0xd3ec20/0xd3edec）——0x2a3a=10810 跳号系二进制事实（本族四函数
// 均未出现，code.go:275 已登记段位存在），如实落码。闭包 func1=FUNC-0xd3f0c0（非 200，:708）/
// func2=FUNC-0xd3f060（200，:717）折叠 defer 语句。
func (r *repo) RetrieveFile(c gin_core.Context, fileId string) (json.RawMessage, error, int) {
	url := "https://api.moonshot.cn/v1/files/" + fileId                           // concatstring2 @0xd3e598（base 33B@0x11163d9 ELF 直读）
	log.NewLogger(c).Info("get moonshot file retrieve params : ", url)            // 串头 0x1af5770→36B @0x111a930；EDI=2 @0xd3e638
	client := new(http.Client)                                                    // @0xd3e644
	req, err := http.NewRequestWithContext(context.Background(), "GET", url, nil) // "GET" @0x10e9364；0x7a0980 @0xd3e680
	if err != nil {
		log.Error(c, "file retrieve request retrieve interface new request error ", err.Error())          // 串头 0x1af5780→59B 含尾空格；EDI=2 @0xd3e737
		return nil, errors.Wrap(err, "file retrieve request retrieve interface new request error"), 10809 // Wrap 58B @0x112fab4 @0xd3e755；0x2a39 @0xd3e77f/0xd3e7ab
	}
	req.Header.Add("Authorization", moonshotAuthorization) // Canonical @0xd3e7c4 区 + mapassign + growslice（判 13c）
	res, err := client.Do(req)                             // 0x761960 @0xd3e8a4
	if err != nil {                                        // 0xd3e8ac TEST → 0xd3ef4c
		log.Error(c, "file retrieve request retrieve interface do request error ", err.Error())          // 串头 0x1af5790→58B；EDI=2 @0xd3ef4c 区
		return nil, errors.Wrap(err, "file retrieve request retrieve interface do request error"), 10809 // Wrap 57B @0x112f100 @0xd3ef77；0x2a39 @0xd3efa1/0xd3efcd（与 NewRequest 同码——不同于 ListFiles 分码）
	}
	if res.StatusCode == 200 { // CMP [res+0x10],0xc8
		defer res.Body.Close()            // defer（200 分支）：funcval{0xd3f060, ...}（repo_result.go:717）装配 @0xd3ec90 区
		body, err := io.ReadAll(res.Body) // convI2I + ReadAll @0xd3ece0/0xd3eced
		if err != nil {
			log.Error(c, "file retrieve request retrieve get response error ", err.Error())          // 串头 0x1af57a0→50B；EDI=2
			return nil, errors.Wrap(err, "file retrieve request retrieve get response error"), 10811 // Wrap 49B @0x11294b2 LEA @0xd3edb6；0x2a3b @0xd3edec；defer 先调
		}
		return body, nil, 0
	}
	defer res.Body.Close()            // defer（非 200 分支）：funcval{0xd3f0c0, ...}（repo_result.go:708）装配 @0xd3e8ed 区
	body, err := io.ReadAll(res.Body) // @0xd3e938/0xd3e945
	if err != nil {
		log.Error(c, "file retrieve request retrieve get response error ", err.Error())          // 同 50B 串头；EDI=2 @0xd3ea04 区
		return nil, errors.Wrap(err, "file retrieve request retrieve get response error"), 10811 // Wrap 同 49B @0x11294b2 LEA @0xd3ea12；0x2a3b @0xd3ea4a；defer 先调
	}
	log.Error(c, "file retrieve request retrieve interface code not 200 ", http.StatusText(res.StatusCode), string(body)) // 串头 0x1af57b0 与 fundamental msg 54B @0x112d180 同址复用（ELF 全文直读——报告伪码 label 截断显示）；StatusText @0xd3deb7 区；EDI=3 @0xd3eae5
	return nil, errors.New("file retrieve request retrieve interface code not 200 "), 10811                               // fundamental callers @0xd3eba0 + msg 54B @0x112d180；0x2a3b @0xd3ec20；defer 先调
}

// Reconstruction of FUNC-0xd3f120 (P06-B17) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// repo_result.go:727。Moonshot 文件删除（493 指令，RetrieveFile 同构；判 13）：DELETE /v1/files/
// {fileId}（"DELETE" 6B @0x10f24e8 ELF 直读）。原源码 copy-paste 遗留串如实落码：Do 错误日志
// label = "file delete request **retrieve** interface do request error "（56B @0x112e8d1，
// retrieve 族——同函数 wrap msg 为正确 delete 族 53B @0x112c2ce，ELF 直读证实非逆向歧义）。
// 错误码族（asm 亲手换算）：0x2a3c=10812（NewRequest @0xd3f37f）/0x2a3d=10813（Do @0xd3fba1）/
// 0x2a3e=10814（ReadAll 错+非 200 @0xd3f64a/0xd3f820/0xd3f9ec）。闭包 func1=FUNC-0xd3fcc0
// （非 200，:745）/func2=FUNC-0xd3fc60（200，:754）折叠 defer 语句。
func (r *repo) DeleteFile(c gin_core.Context, fileId string) (json.RawMessage, error, int) {
	url := "https://api.moonshot.cn/v1/files/" + fileId                              // concatstring2 @0xd3f198（base 同 33B）
	log.NewLogger(c).Info("get moonshot file delete params : ", url)                 // 串头 0x1af57c0→34B @0x1117972；EDI=2 @0xd3f238
	client := new(http.Client)                                                       // @0xd3f244
	req, err := http.NewRequestWithContext(context.Background(), "DELETE", url, nil) // "DELETE" 6B@0x10f24e8 @0xd3f259 区；0x7a0980 @0xd3f280
	if err != nil {
		log.Error(c, "file delete request delete interface new request error ", err.Error())          // 串头 0x1af57d0→55B；EDI=2 @0xd3f337
		return nil, errors.Wrap(err, "file delete request delete interface new request error"), 10812 // Wrap 54B @0x112d1b6 @0xd3f355；0x2a3c @0xd3f37f/0xd3f3ab
	}
	req.Header.Add("Authorization", moonshotAuthorization) // 判 13c 同构 @0xd3f3c4 区
	res, err := client.Do(req)                             // 0x761960 @0xd3f4a4
	if err != nil {                                        // 0xd3f4ac TEST → 0xd3fb59
		log.Error(c, "file delete request retrieve interface do request error ", err.Error())        // 判 13e：串头 0x1af57e0→56B @0x112e8d1 = retrieve 族文案（原源码 copy-paste 遗留，ELF 直读；同函数 wrap 为 delete 族）；EDI=2 @0xd3fb59 区
		return nil, errors.Wrap(err, "file delete request delete interface do request error"), 10813 // Wrap 53B @0x112c2ce（delete 族正确面）@0xd3fb77；0x2a3d @0xd3fba1/0xd3fbcd
	}
	if res.StatusCode == 200 { // CMP [res+0x10],0xc8 @0xd3f4b2
		defer res.Body.Close()            // defer（200 分支）：funcval{0xd3fc60, ...}（repo_result.go:754）装配 @0xd3f890 区 + deferBits bit1
		body, err := io.ReadAll(res.Body) // @0xd3f8e0/0xd3f8ed
		if err != nil {
			log.Error(c, "file delete request delete get response error ", err.Error())          // 串头 0x1af57f0→46B；EDI=2
			return nil, errors.Wrap(err, "file delete request delete get response error"), 10814 // Wrap 45B @0x1125b99 LEA @0xd3f9b6；0x2a3e @0xd3f9ec；defer 先调
		}
		return body, nil, 0 // DELETE 确认 JSON 原样透传
	}
	defer res.Body.Close()            // defer（非 200 分支）：funcval{0xd3fcc0, ...}（repo_result.go:745）装配 @0xd3f4ed 区 + deferBits bit0
	body, err := io.ReadAll(res.Body) // @0xd3f538/0xd3f545
	if err != nil {
		log.Error(c, "file delete request delete get response error ", err.Error())          // 同 46B 串头
		return nil, errors.Wrap(err, "file delete request delete get response error"), 10814 // Wrap 同 45B @0x1125b99 LEA @0xd3f612；0x2a3e @0xd3f64a；defer 先调
	}
	log.Error(c, "file delete request delete interface code not 200 ", http.StatusText(res.StatusCode), string(body)) // 串头 0x1af5800 与 fundamental msg 50B @0x112a121 同址复用；EDI=3 @0xd3f797
	return nil, errors.New("file delete request delete interface code not 200 "), 10814                               // fundamental callers @0xd3f7a0 + msg 50B @0x112a121；0x2a3e @0xd3f820；defer 先调
}

// Reconstruction of FUNC-0xd3fd20 (P06-B17) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// repo_result.go:764。Moonshot 文件内容下载（490 指令，RetrieveFile 同构；判 13）：GET
// /v1/files/{fileId}/content（concatstring3 @0xd3fda5；"/content" 8B @0x10f6057 ELF 直读）。
// 原源码 copy-paste 遗留串如实落码：非 200 分支 ReadAll 错误 wrap = RetrieveFile 的 49B
// "file retrieve request retrieve get response error"（@0x11294b2，不含 content——同函数其余
// 文案均 content 族，ELF 直读证实）。错误码族（asm 亲手换算）：0x2a3f=10815（NewRequest
// @0xd3ff8b）/0x2a40=10816（Do @0xd407a1）/0x2a41=10817（ReadAll 错+非 200 @0xd4024c/
// 0xd40420/0xd405ec）。闭包 func1=FUNC-0xd408c0（非 200，:782）/func2=FUNC-0xd40860（200，
// :791）折叠 defer 语句。文件内容为二进制时 json.RawMessage 仅容器语义（无 JSON 校验）。
func (r *repo) RetrieveFileContent(c gin_core.Context, fileId string) (json.RawMessage, error, int) {
	url := "https://api.moonshot.cn/v1/files/" + fileId + "/content"              // concatstring3 @0xd3fda5（base 33B + "/content" 8B@0x10f6057）
	log.NewLogger(c).Info("get moonshot file retrieve content params : ", url)    // 串头 0x1af5810→44B @0x1124c64；EDI=2 @0xd3fe45
	client := new(http.Client)                                                    // @0xd3fe51
	req, err := http.NewRequestWithContext(context.Background(), "GET", url, nil) // "GET" @0x10e9364；0x7a0980 @0xd3fe8c
	if err != nil {
		log.Error(c, "file retrieve content request retrieve interface new request error ", err.Error())          // 串头 0x1af5820→67B @0x11341ee；EDI=2 @0xd3ff43
		return nil, errors.Wrap(err, "file retrieve content request retrieve interface new request error"), 10815 // Wrap 66B @0x1133e09 @0xd3ff61；0x2a3f @0xd3ff8b/0xd3ffb7
	}
	req.Header.Add("Authorization", moonshotAuthorization) // 判 13c 同构 @0xd3ffd4 区
	res, err := client.Do(req)                             // 0x761960 @0xd400ae
	if err != nil {                                        // 0xd400b6 TEST → 0xd40759
		log.Error(c, "file retrieve content request retrieve interface do request error ", err.Error())          // 串头 0x1af5830→66B @0x1133dc7；EDI=2 @0xd40759 区
		return nil, errors.Wrap(err, "file retrieve content request retrieve interface do request error"), 10816 // Wrap 65B @0x113348b @0xd40777；0x2a40 @0xd407a1/0xd407cd
	}
	if res.StatusCode == 200 { // CMP [res+0x10],0xc8 @0xd400bc
		defer res.Body.Close()            // defer（200 分支）：funcval{0xd40860, ...}（repo_result.go:791）装配 @0xd40490 区 + deferBits bit1
		body, err := io.ReadAll(res.Body) // @0xd404e0/0xd404ed
		if err != nil {
			log.Error(c, "file retrieve content request retrieve get response error ", err.Error())          // 串头 0x1af5840→58B @0x112faee（content 族）；EDI=2 @0xd405a4
			return nil, errors.Wrap(err, "file retrieve content request retrieve get response error"), 10817 // Wrap 57B @0x112f139（content 族）LEA @0xd405b6；0x2a41 @0xd405ec；defer 先调
		}
		return body, nil, 0 // 文件流原样透传（json.RawMessage 容器语义，无 JSON 校验）
	}
	defer res.Body.Close()            // defer（非 200 分支）：funcval{0xd408c0, ...}（repo_result.go:782）装配 @0xd400f1 区 + deferBits bit0
	body, err := io.ReadAll(res.Body) // @0xd40140/0xd4014d
	if err != nil {
		log.Error(c, "file retrieve content request retrieve get response error ", err.Error())  // 同 58B content 族串头；EDI=2 @0xd40204
		return nil, errors.Wrap(err, "file retrieve request retrieve get response error"), 10817 // 判 13e：wrap 复用 RetrieveFile 49B 串 @0x11294b2（不含 content——原源码 copy-paste 遗留，ELF 直读）LEA @0xd40216；0x2a41 @0xd4024c；defer 先调
	}
	log.Error(c, "file retrieve content request retrieve interface code not 200 ", http.StatusText(res.StatusCode), string(body)) // 串头 0x1af5850 与 fundamental msg 62B @0x1131d33 同址复用；EDI=3 @0xd40397
	return nil, errors.New("file retrieve content request retrieve interface code not 200 "), 10817                               // fundamental callers @0xd403a0 + msg 62B @0x1131d33；0x2a41 @0xd40420；defer 先调
}

// ── 函数-波次规划（MOD-022 全量 37 业务函数分母：四波全量收批，37/37 R06 落码；
// 沿 B35 指针包装零结论登记风格，仅列清单不下结论）─────────────────────────────
//
// GetResult 族（SSE 流式，11 函数）【第二波已交付】：
//	FUNC-0xd340c0 (*repo).GetResult            8480B  repo_result.go:122
//	FUNC-0xd361e0 (*repo).GetResult.func1      2432B  repo_result.go:189
//	FUNC-0xd36be0 (*repo).GetResult.func1.1      64B  repo_result.go:191
//	FUNC-0xd36ba0 (*repo).GetResult.func1.2      64B  repo_result.go:213
//	FUNC-0xd36b60 (*repo).GetResult.func1.3      64B  repo_result.go:249
//	FUNC-0xd36e00 (*repo).GetResult.ClientRequestHeader.func3   128B  sse client.go:37
//	FUNC-0xd36d80 (*repo).GetResult.ClientRequestHeader.func4   128B  sse client.go:37
//	FUNC-0xd36d00 (*repo).GetResult.ClientRequestHeader.func5   128B  sse client.go:37
//	FUNC-0xd36c80 (*repo).GetResult.ClientRequestHeader.func6   128B  sse client.go:37
//	FUNC-0xd36c20 (*repo).GetResult.ClientRequestBody.func7      96B  sse client.go:43
//	FUNC-0xd40960 (*repo).GetResult.ClientRequestMethodPost.func2 96B sse client.go:31（复核 P2 勘误：64B 系笔误，function_master/nm -S 均为 96B 槽位/78B 实体）
// 非流式（2 函数）【第三波已交付；func1=defer resp.Body.Close() 方法值编译件，判 10k 折叠】：
//	FUNC-0xd376c0 (*repo).GetResultNotStream   14208B  repo_result.go:350
//	FUNC-0xd3ae40 (*repo).GetResultNotStream.func1  96B  repo_result.go:428
// 嵌入/图片（2 函数）【第四波已交付；判 12 判定链。GetEmbeddingResult 前置 bert_model_entity
// 包（本波前置批交付，types.go/types_test.go），Repo 接口第 9 方法与 var _ Repo 断言随批补入
// ——头注判 1 缩口解除】：
//	FUNC-0xd3aea0 (*repo).GetEmbeddingResult    3328B  repo_result.go:525
//	FUNC-0xd3bba0 (*repo).GetImagesGenerationsResult 3264B  repo_result.go:561
// 文件族（15 函数）【第三/四波交付齐；func1/func2=两分支 defer res.Body.Close() 方法值编译件
// 判 11/判 13 折叠】：
//	FUNC-0xd3c860 (*repo).UploadFile            4160B  repo_result.go:598
//	FUNC-0xd3d900 (*repo).UploadFile.func1         96B  repo_result.go:633
//	FUNC-0xd3d8a0 (*repo).UploadFile.func2         96B  repo_result.go:642
//	FUNC-0xd3d960 (*repo).ListFiles             2816B  repo_result.go:651
//	FUNC-0xd3e4c0 (*repo).ListFiles.func1          96B  repo_result.go:672
//	FUNC-0xd3e460 (*repo).ListFiles.func2          96B  repo_result.go:681
//	FUNC-0xd3e520 (*repo).RetrieveFile          2880B  repo_result.go:690
//	FUNC-0xd3f0c0 (*repo).RetrieveFile.func1       96B  repo_result.go:708
//	FUNC-0xd3f060 (*repo).RetrieveFile.func2       96B  repo_result.go:717
//	FUNC-0xd3f120 (*repo).DeleteFile            2880B  repo_result.go:727
//	FUNC-0xd3fcc0 (*repo).DeleteFile.func1         96B  repo_result.go:745
//	FUNC-0xd3fc60 (*repo).DeleteFile.func2         96B  repo_result.go:754
//	FUNC-0xd3fd20 (*repo).RetrieveFileContent   2880B  repo_result.go:764
//	FUNC-0xd408c0 (*repo).RetrieveFileContent.func1 96B  repo_result.go:782
//	FUNC-0xd40860 (*repo).RetrieveFileContent.func2 96B  repo_result.go:791
// 另：FUNC-0xd409c0 GENERATED type:.eq 等式包装（P03 分类范围外，不入业务分母不落源码，
// 沿 MOD-011/MOD-015 先例）。
