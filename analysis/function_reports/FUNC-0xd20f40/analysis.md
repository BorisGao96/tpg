# FUNC-0xd20f40 — `app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).GetPromptTemplate`（提示词模板拉取 + 本地缓存）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (r *repo) GetPromptTemplate(c gin_core.Context, promptId string, …) ([]adm_manage_api_entity.PromptTemplateMessage, string, adm_manage_api_entity.PromptTemplateModelParams, adm_manage_api_entity.PromptTemplateVarParams, adm_manage_api_entity.PromptTemplateDatasetsParams, []openai_model_entity.ToolStruct, string, error, int)`（DWARF 原型列 promptId string + 多返回；rtti：func (*repo) GetPromptTemplate(core.Context, string) ([]PromptTemplateMessage, string, PromptTemplateModelParams, PromptTemplateVarParams, PromptTemplateDatasetsParams, []openai_model_entity.ToolStruct, string, error, int)；完整形参表 rtti 未展开——记 PARTIAL） |
| 源位 | /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:314（DWARF decl 与伪代码头 Golang source 行一致，无双口径分歧） |
| 指令数 | 1037（entry 0xd20f40，排他端 0xd22712，body 6098B=0x17D2；asm 头部标签 body_end(excl)=0xd22711 实为含端值（导出器 getMaxAddress），排他端=标签+1） |
| 槽位口径 | function_master.function_size=6112（=0x17E0，pclntab 槽位口径 entry..next entry 0xd22720，含对齐填充 14B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED——Repo 接口（itab）调用形态（组内大方法同口径） |
| 出边 | 直呼 30 类 100 条（全经 symtab 解析，主要条目）：duffzero 入口 0x474390（80B）@0xd20fca、@0xd21bea、@0xd220f6、@0xd223ca、@0xd22595 / intid.IsPrivateBool(0xd1a0a0) @0xd21048 / getDomain(0xd1e5a0) @0xd21055 / concatstring2(0x459480) @0xd2106e / getTimeout(0xd1dd20) @0xd2108c / context.WithTimeout(0x53ea60) @0xd210a2 / httplib.NewBeegoRequestWithCtx(0xd08240) @0xd210ce / CanonicalMIMEHeaderKey(0x741300) @0xd210f9 / mapassign_faststr(0x417e60) @0xd2114d（MIMEHeader）、@0xd2125a、@0xd2130a（params map 0xf8c560）/ mapaccess2_faststr(0x417a80) @0xd211af / growslice(0x4556e0) @0xd211e0、@0xd21480 / typedslicecopy(0x418c60) @0xd214ce / newobject(0x412380) @0xd212ac、@0xd213a0、@0xd213c0、@0xd215a0、@0xd216e8、@0xd2176e、@0xd21860、@0xd21aed、@0xd22008、@0xd220a1、@0xd222ba / Bytes(0xd0a560) @0xd21528 / strings.Index(0x515200) @0xd2156a / log.Error(0xd1bea0) @0xd21620、@0xd218f1、@0xd21997、@0xd21b76、@0xd22088、@0xd22380 / sync.(*Map).Load(0x47d220) @0xd21660、@0xd219e7（config.PromptTemplateFallback @0x2265ca0，E1 nm）/ stringtoslicebyte(0x4599c0) @0xd21691、@0xd21a1a / convTslice(0x40fdc0) @0xd218a0、@0xd21b26 / json.Unmarshal(0x51b400) @0xd21711、@0xd21a40 / convTstring(0x40fd20) @0xd217e5、@0xd21d94、@0xd21db5 / errors.Wrap(0xa57240) @0xd223a0 / errors.callers(0xa58220) @0xd21b80、@0xd2208d / convT64(0x40fca0) @0xd22038 / sync.(*Map).Store(0x47d3e0) @0xd21dd6（0x2265ca0）/ duffcopy 入口 0x4746fa（80B）@0xd21c6a、@0xd21e0a、@0xd22176、@0xd2244a / morestack @0xd226e0；间接 8 条：CALL RCX @0xd2155c/0xd21589/0xd21758/0xd222a4（err.Error()，[itab+0x18]）、CALL RAX @0xd21d34/0xd21fb0/0xd22240、CALL R8 @0xd2250d（cancel Funcval，标志字节 [RSP+0x47]） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:314
func (r *repo) GetPromptTemplate(c gin_core.Context, promptId string, …) (…多返回…) {
    if intid.IsPrivateBool(c) {                                   // 0xd21048 CALL；0xd2104f JNZ 0xd2255e
        return 零值包, nil, 0                                     // 0xd2255e-0xd22660：Messages=&zerobase（0x2298dc0 @0xd2255e/0xd225dd）、其余 MOVUPS XMM15 清零
                                                                  // + duffzero 80B（0x474390@0xd22595）；errno [RSP+0x48]=0（0xd22607）；标志未置无 cancel
    }
    api := getDomain() + "/adminu/info"                           // 0xd21055/0xd2106e（后缀 0x10fa3dd/0xc=12，ELF 直读="/adminu/info"，E5）
    timeout := getTimeout("prompt_template_result")               // 0xd2108c（场景 0x1106544/0x16=22，ELF 直读="prompt_template_result"，E5）
    ctx, cancel := context.WithTimeout(context.Background(), timeout)   // 0xd210a2；cancel→[RSP+0x470]，标志字节 [RSP+0x47]（0xd210af 置 1）
    req := httplib.NewBeegoRequestWithCtx(ctx, api, "GET")        // 0xd210ce（method 0x10e9364/3="GET"，E5）
    req.req.Header[Canonical("Content-Type")] = []string{"application/json"}
                                                                  // 0xd210f9（0x10f9b9d/0xc）；0xd21112+0xd2114d（值 0x10fc277/16，E5）
    params, ok := req.params["prompt_id"]                         // 0xd211af mapaccess2_faststr（map[string][]string 0xf8c560，E5；键 0x10f704f/9="prompt_id"，E5 直读）
    if !ok { req.params["prompt_id"] = []string{…初值…} }         // 0xd2125a mapassign（[1]string newobject @0xd212ac 区域）
    else   { params = append(params, …); req.params["prompt_id"] = params }
                                                                  // 0xd211e0 growslice（elem string 0xf3a4c0）+ 0xd2130a mapassign 回写
                                                                  // 源值来自入参溢出槽 [RSP+0x578/0x580]（promptId {ptr,len}，0xd20f67/0xd20f7f，E2）
    req.setting.Transport = http.DefaultTransport                 // 0xd21378 writeBarrier（全局 0x22426d8=net/http.DefaultTransport 数据字，E1 nm/E5）
    req.setting.FilterChains = append(…, PrometheusBuilder{Api: api, Module: "prompt_template_result"}.FilterChain)
                                                                  // 0xd213a0/0xd213c0 闭包 0xfd9fe0{F=0xd257c0, R=pb 0xff3100}；0xd21480+0xd214ce
    res, err = req.Bytes()                                        // 0xd21528 CALL Bytes
    if err != nil {
        if strings.Index(err.Error(), "context canceled") < 0 {
            log.Error(c, "get prompt template api err interface ", err.Error())
                                                                  // 0xd2155c/0xd21589 CALL RCX；0xd2156a Index（0x10fde88/0x10，E5）；[2]any @0xd215a0；
                                                                  // hdr @0x1af41c0→{0x111d22c,38}（E5）；0xd21620 log.Error 2 参
        }
        if v, ok := config.PromptTemplateFallback.Load(promptId); ok && v 是 string {
            res = []byte(v.(string))                              // 0xd21660 Load（键=promptId，E2：0xd2162d/0xd21635 从入参溢出槽回载）；0xd21691 stringtoslicebyte
        }
    }
    rsp := new(adm_manage_api_entity.PromptTemplateResponse)      // 0xd216e8 newobject
    err2 := json.Unmarshal(res, rsp)                              // 0xd21711 CALL Unmarshal（iface{*PromptTemplateResponse 0xf16760, rsp}，E5）
    if err2 != nil {                                              // 0xd21758 CALL RCX；[3]any @0xd2176e
        log.Error(c, "unmarshal prompt template result response err interface ", err2.Error(), string(res))
                                                                  // hdr @0x1af41d0→{0x112e471,56}（E5）；0xd21837 log.Error 3 参
    } else if rsp.Errno == 0 && len(rsp.Data.Message) == 0 {
        log.Error(c, "prompt template result response message empty interface ", rsp.Data.Message)
                                                                  // 0xd21860 `CMP [RDX+0x30],0`（Data.Message.len @+0x30，切片 @+0x28，E2）；convTslice @0xd218a0
                                                                  // （elem 类型 0xf28620=[]PromptTemplateMessage）；hdr @0x1af41f0→{0x112e4a9,56}（E5）；0xd218f1 log.Error 2 参
    } else if rsp.Errno != 0 {
        log.Error(c, "prompt template result response not zero interface ", rsp.Errno)
                                                                  // convT64 @0xd21947；hdr @0x1af41e0→{0x112b50f,52}（E5）；0xd21997 log.Error 2 参
    }
    if v, ok := config.PromptTemplateFallback.Load(promptId); ok && v 是 string {
        res = []byte(v.(string)); err2 = json.Unmarshal(res, rsp) // 0xd219e7 Load → 0xd21a1a → 0xd21a40 CALL Unmarshal（覆盖 rsp）
    }
    // 终判（0xd21ac0 起，三分支互斥）：
    if err2 != nil {                                              // 0xd21ac0 TEST RAX; JNZ 0xd22290
        log.Error 3 参 + err2 = errors.Wrap(err2, "unmarshal prompt template result response err")
                                                                  // errors.Wrap(0xa57240)@0xd223a0（msg {0x11256ad,0x2d=45}，ELF 直读，E5）
        duffzero 80B（0x474390@0xd223ca）+ duffcopy 80B（0x4746fa@0xd2244a，ModelParams 装配）
        cancel(); return 零值包, wrapErr, 0x278e=10126            // errno @0xd224f4；exit CALL R8 @0xd2250d
    }
    if rsp.Errno != 0 {                                           // 0xd21ad5 CMP [RSI],0; JNZ 0xd22001
        log.Error(c, "prompt template result response not zero interface ", rsp.Errno)   // hdr @0x1af4210/40B；convT64@0xd22038；0xd22088 log.Error
        err2 = errors.New-with-stack("prompt template result response not zero")
                                                                  // 0xd2208d callers + 0xd220a1 fundamental（msg {0x111fd8f,0x28=40}，ELF 直读，E5）
        duffzero 80B（0x474390@0xd220f6）+ duffcopy 80B（0x4746fa@0xd22176）
        cancel(); return 零值包, err2, 0x2791=10145               // errno @0xd22227；exit CALL RAX @0xd22240
    }
    if len(rsp.Data.Message) == 0 {                               // 0xd21adb CMP [RSI+0x30],0（len==0 落入）；len!=0 → JNZ 0xd21d84 成功
        log.Error(c, "prompt template result response message empty", rsp.Data.Message)
                                                                  // [2]any @0xd21aed（hdr @0x1af4220→{0x11256da,45}，E5）；convTslice Message @0xd21b26（0xf28620）
                                                                  // 0xd21b76 log.Error 2 参
        err2 = errors.New-with-stack("prompt template result response message empty")
                                                                  // 0xd21b80 callers + 0xd21b94 fundamental（msg {0x11256da,0x2d=45}，E5）
        duffzero 80B（0x474390@0xd21bea）+ duffcopy 80B（0x4746fa@0xd21c6a）
        cancel(); return 零值包, err2, 0x2781=10113               // errno @0xd21d1b；exit CALL RAX @0xd21d34
    }
    // 成功（0xd21d84 起）：
    config.PromptTemplateFallback.Store(promptId, string(res))    // 0xd21d94/0xd21db5 slicebytetostring+convTstring → 0xd21dd6 Store（0x2265ca0）
    // rsp.Data 全字段装配多返回（0xd21e40-0xd21f8e：从 rsp [RBX+0x28..0x140] 逐字段 MOVUPS/寄存器装载——
    // Messages @0x28、ModelParams 80B（duffcopy 0x4746fa @0xd21e0a）、VarsData/VarsData2 @0xd0/0xe8、
    // DatasetsIds @0x100、Tools @0x118（R9/R10/R11）、模板 string @0xe0 等）
    cancel(); return rsp.Data 展开, nil, 0                        // errno [RSP+0x48]=0 @0xd21f97；exit CALL RCX @0xd21fb0
}
```
- 缓存与键：`config.PromptTemplateFallback`（sync.Map @0x2265ca0，E1 nm）以 promptId 为键存 JSON 串；Load 于 API 错误后回落（0xd21660）与终判前兜底重解析（0xd219e7）；成功路径 Store 回写（0xd21dd6）。
- 错误分级（errno，三分支互斥判定链 0xd21ac0/0xd21ad5/0xd21adb 逐坐标实测）：
  | 出口 | 条件 | 错误构造 | errno | 出口坐标 |
  |---|---|---|---|---|
  | unmarshal 终败 | err2!=nil（0xd21ac0 JNZ 0xd22290） | errors.Wrap（0xa57240@0xd223a0） | 0x278e=10126（@0xd224f4） | CALL R8 @0xd2250d |
  | response not zero | rsp.Errno!=0（0xd21ad5 JNZ 0xd22001） | callers+fundamental 'prompt template result response not zero'（40B） | 0x2791=10145（@0xd22227） | CALL RAX @0xd22240 |
  | message empty | rsp.Data.Message.len==0（0xd21adb 落入） | callers+fundamental 'prompt template result response message empty'（45B） | 0x2781=10113（@0xd21d1b） | CALL RAX @0xd21d34 |
  | 成功 | Message.len!=0（0xd21ae0 JNZ 0xd21d84） | 无 | 0（@0xd21f97） | CALL RCX @0xd21fb0 |
- 上游请求特征：GET `/adminu/info`、Content-Type 头、params["prompt_id"]（map[string][]string，初值含 promptId）、Transport=DefaultTransport、PrometheusBuilder（Api=URL，Module="prompt_template_result"）。
- rsp.Data.Message（[]PromptTemplateMessage @+0x28）为空是独立错误级；Data 其余字段（ModelParams 80B duffcopy、VarsData/VarsData2、DatasetsIds/Query/RetrievalModel、Tools）在各错误出口仍经 duffzero/duffcopy 部分装配，成功出口全量展开（0xd21e40-0xd21f8e）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 私有渠道零值出口 | 0xd21048 CALL IsPrivateBool；0xd2104f `JNZ 0xd2255e`；0xd2255e-0xd22660 清零块（Messages=&zerobase @0xd2255e；errno=0 @0xd22607） |
| URL 后缀（E5 直读） | 0xd2106e concatstring2（0x10fa3dd/12="/adminu/info"） |
| timeout 场景（E5 直读） | 0xd2108c（0x1106544/22="prompt_template_result"） |
| prompt_id params（E5） | 0xd211af mapaccess2（0xf8c560=map[string][]string，0x10f704f/9="prompt_id"）；growslice @0xd211e0；回写 @0xd2125a/0xd2130a |
| DefaultTransport 全局 | 0xd21378 `MOV RBX,[0x22426d8]`（net/http.DefaultTransport+8 数据字，nm @0x22426d0） |
| Fallback sync.Map（E1） | 0xd21660/0xd219e7 Load、0xd21dd6 Store @0x2265ca0（nm=app/internal/pkg/config.PromptTemplateFallback）；键=promptId（0xd2162d/0xd21635 入参溢出槽回载） |
| 终判三分支 | 0xd21ac0 `TEST RAX,RAX`（err2）/ 0xd21ad5 `CMP [RSI],0`（Errno）/ 0xd21adb `CMP [RSI+0x30],0`（Message.len）；0xd21ae0 `JNZ 0xd21d84`=成功 |
| 四出口 errno | 0x278e=10126（@0xd224f4，Wrap）/ 0x2791=10145（@0xd22227，not zero）/ 0x2781=10113（@0xd21d1b，message empty）/ 0（@0xd21f97，成功）；出口 CALL @0xd2250d/0xd22240/0xd21d34/0xd21fb0 |
| 日志头（E5 直读） | @0x1af41c0（38B api err interface ）/@0x1af41d0（56B unmarshal…interface ）/@0x1af41e0（52B not zero interface ）/@0x1af41f0（56B message empty interface ）/@0x1af4210（40B not zero）/@0x1af4220（45B message empty） |
| Wrap/fundamental msg（E5） | 0x11256ad/45="unmarshal prompt template result response err"（Wrap@0xd223a0）；0x111fd8f/40="…not zero"（fundamental@0xd220ae）；0x11256da/45="…message empty"（fundamental@0xd21ba1） |
| Unmarshal iface（E5） | 0xd21711/0xd21a40 `LEA RDI,[0xf16760]` |
| 成功装配 | 0xd21d84 成功入口；0xd21dd6 Store；0xd21e40-0xd21f8e 从 rsp [RBX+0x28..0x140] 逐字段装载 + duffcopy 80B（0x4746fa，E5 实测）@0xd21e0a |
| cancel 手工展开 | [RSP+0x470] 存 @0xd210a7；标志字节 [RSP+0x47]（0xd210af 置 1、各出口清 0）；出口 CALL RAX/RCX/R8 @0xd21d34/0xd21fb0/0xd22240/0xd2250d |

## 并发面（Go 专项）
- sync.Map（PromptTemplateFallback）Load/Store 并发安全（E2）；读入的 map[string][]string（req.params）为本请求局部，无共享。无 goroutine/channel/mutex 直接构造；cancel 标志字节 [RSP+0x47] 手工展开覆盖 5 个出口（无 defer 结构）。日志参数装箱（convTslice/convTstring）均在调用线程，无逃逸共享证据。

## 未决问题
1. 完整形参表（promptId 之后的参数）rtti 未展开，DIE 级签名还原未做（记 PARTIAL）。
2. PromptTemplateResponse.Data 字段偏移（Message@0x28、ModelParams、VarsData@0xd0、Tools@0x118、模板 string@0xe0）按伪代码视图登记，DIE 级布局归 P08。
3. `/adminu/info` 上游协议无仓库内 schema 证据；三 errno 与具体 HTTP 语义的映射无文档证据。

## 证据分级
E1 symtab/段表；E2 asm/伪代码逐坐标；E3 DB 调用边（0 DETERMINED——接口调用形态）；E5 ELF 数据直读（类型 0xf8c560/0xf16760/0xf28620、字符串 12 条、duff 80B 实测、DefaultTransport 全局、zerobase、sync.Map 符号名）。
