# FUNC-0xd448c0 — `search_result_repo.(*repo).GetResult`（360 搜索结果仓储主流程）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) GetResult(c gin-core.Context, word string, searchKeywords []string) ([]search_result_entity.SearchResultRst, error, int)`（DWARF 原型 void (*repo).GetResult(repo * r, core.Context c, string word, []string searchKeywords, []SearchResultRst ~r0, error ~r1, int ~r2)；from_rtti_method 同形；方法表 *search_result_repo.repo @0xfaa3a0） |
| 源位 | /go/src/app/internal/web/repository/api_repo/search_result_repo/repo_result.go:75（DWARF decl_line 75 与 pcfile 一致） |
| 指令数 | 640（entry 0xd448c0，排他端 0xd456aa，body 3562B=0xDEA；asm 头部标签 0xd456a9 为含端口径，排他端=标签+1（P06-CAL）） |
| 槽位口径 | function_master.function_size=3584（=0xE00，pclntab 槽位口径 entry..next entry 0xd456c0，含对齐填充 22B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED：本函数为 Repo 接口方法（go:itab.*search_result_repo.repo,search_result_repo.Repo @0x1afb720，E1），调用方经 itab 动态分发（服务层），DB 只录 DETERMINED/DETERMINED_THUNK 两类边，故接口方法无直呼入边——如实声明，不做调用方推断 |
| 出边 | 直呼 58 条（关键 rel32 逐坐标，runtime 辅助从略全表见证据坐标段）：0xd44967 MIMEHeader.Get / 0xd44982 strings.genSplit / 0xd449a9 getDomain(FUNC-0xd44660) / 0xd449d3、0xd44a51 net/url.escape（mode=6=QueryEscape）/ 0xd44a09 concatstring4 / 0xd44a47 strings.Join / 0xd44a77、0xd44aa5、0xd44b18 concatstring3 / 0xd44ac7、0xd44af2 intid.RequestIdString（同参两次调用）/ 0xd44b2a time.Now / 0xd44baa time.Time.Format / 0xd44bcb getTimeout(FUNC-0xd44540) / 0xd44be1 context.WithTimeout / 0xd44c0d beego httplib.NewBeegoRequestWithCtx / 0xd44c38、0xd44d60 CanonicalMIMEHeaderKey / 0xd44cb2、0xd44de0 mapassign_faststr / 0xd44d29 generateAuthorizationHeader(FUNC-0xd44680) / 0xd44f31、0xd45516 growslice / 0xd44f88 typedslicecopy / 0xd44fe8 BeegoHTTPRequest.Bytes / 0xd450ef、0xd45384 log.Error / 0xd45110、0xd453a5 errors.Wrap / 0xd451ae newobject(SearchResultResponse) / 0xd451e0 json.Unmarshal / 0xd4548a duffcopy(0x4746de=112B 实测) / 0xd454cc trimHtml(FUNC-0xd456c0) / 0xd45678 morestack_noctxt.abi0；间接 6 条：0xd44955 CALL RDX（c itab fun[+0x170 槽]=Request()→*http.Request）、0xd4500d/0xd452a0 CALL RCX=[err.tab+0x18]（fun[0]=Error()）、0xd45156/0xd453eb/0xd455dd CALL R8/R8/RAX（context.CancelFunc funcval） |

## 语义（伪源码重建；反汇编+反编译+ELF 直读三方一致，E5）
```go
// repo_result.go:75
func (r *repo) GetResult(c core.Context, word string, searchKeywords []string) ([]SearchResultRst, error, int) {
    ips := c.Request().Header.Get("X-Forwarded-For")        // 0xd4494b MOV RDX,[RBX+0x140]（c iface itab fun 槽）；0xd44955 CALL RDX；0xd44957 MOV RAX,[RAX+0x38]（http.Request.Header @0x38）
                                                            // 0xd4495b LEA RBX,[0x10fcde3]（15B 直读）；0xd44967 CALL MIMEHeader.Get
    ipArr := strings.Split(ips, ",")                        // 0xd4496d LEA RCX,[0x1aed9f8]（1B 直读=","）；0xd44982 CALL strings.genSplit
    ip := ""                                                // 0xd4498a TEST RBX,RBX；len>0 时取 ipArr[0]（0xd4498c/0xd44990），存 [RSP+0xe8]/[RSP+0x90]
    domain := getDomain()                                   // 0xd449a9 CALL 0xd44660（恒返 ""，见 FUNC-0xd44660）
    esc := url.QueryEscape(word)                            // 0xd449d3 CALL 0x58b0e0（net/url.escape，ECX=6=encodeQueryComponent）
    url := domain + "/apis/qss/l1eng/aisearcher?d=pc&src=zhinao_api&from=searcher&ai_c=30" + "&oq=" + esc
                                                            // 0xd44a09 concatstring4；路径 68B @0x11346ae、"&oq=" 4B @0x10eaa13（均 ELF 直读）
    if len(searchKeywords) != 0 {                           // 0xd44a0e MOV RCX,[RSP+0x258]（kw len，入参区 [RSP+0x248..0x260]）；0xd44a16 TEST
        url += "&q=" + url.QueryEscape(strings.Join(searchKeywords, "|"))
                                                            // 0xd44a47 strings.Join（sep="|" 1B @0x1aede20）；0xd44a51 escape；0xd44a77 concatstring3（"&q=" 3B @0x10e9aed）
    }
    if ip != "" { url += "&a=" + ip }                       // 0xd44a7c MOV R9,[RSP+0x90]；TEST；0xd44aa5 concatstring3（"&a=" 3B @0x10e9af0）
    if sid := intid.RequestIdString(c); sid != "" {         // 0xd44ac7 CALL 0xd17720；0xd44acc TEST RBX
        url += "&sid=" + intid.RequestIdString(c)           // 0xd44af2 第二次 CALL 0xd17720（同参重复调用，源码形态如实记录）；0xd44b18 concatstring3（"&sid=" 5B @0x10ef2f5）
    }
    date := time.Now().Format("Mon, 02 Jan 2006 15:04:05 GMT")  // 0xd44b2a time.Now；0xd44b5f MOV RDX,0xdd7b17f80（wall→unix 秒偏移 62135596800 内联）；0xd44baa Time.Format（布局串 29B @0x110f349）
    timeout := getTimeout("search_result")                  // 0xd44bbf LEA RAX,[0x10fb493]（13B）；0xd44bcb CALL 0xd44540
    ctx, cancel := context.WithTimeout(context.Background(), timeout)  // 0xd44bd0 LEA RBX,[0x2298dc0]（zerobase）+0xd44bda LEA RAX,[0x1b007b0]（backgroundCtx itab）；0xd44be1 CALL WithTimeout；cancel funcval 存 [RSP+0x210]
    req := httplib.NewBeegoRequestWithCtx(ctx, url, "GET")  // 0xd44c00 LEA RSI,[0x10e9364]（"GET" 3B）；0xd44c0d CALL 0xd08240
    req.req.Header["Date"] = []string{date}                 // 0xd44c31 LEA RAX,[0x10e9f27]（"Date"）；0xd44c38 Canonical；0xd44c54 newobject([1]string 类型 0xf4d800)；0xd44cb2 mapassign_faststr（MIMEHeader 类型 0x1038960）
    authHeader := generateAuthorizationHeader(              // 0xd44cf4-0xd44d23 四实参装配：ak 20B @0x1103de0、sk 40B @0x111fe07（内嵌凭据，按 AGENTS §12 值脱敏）、date、requestUri 26B @0x110bb21="/apis/qss/l1eng/aisearcher"
        "ak_…（20B，坐标 0x1103de0）", "sk_…（40B，坐标 0x111fe07）", date, "/apis/qss/l1eng/aisearcher")
    req.req.Header["Authorization"] = []string{authHeader}  // 0xd44d54 LEA RAX,[0x10fabe4]（"Authorization" 13B）；0xd44d60 Canonical；0xd44de0 mapassign
    req.Setting.Retries = 1                                 // 0xd44e2b MOV qword [RCX+0x78],0x1（BeegoHTTPRequest.Setting.Retries）
    req.Setting.Transport = http.DefaultTransport           // 0xd44e33/0xd44e3a MOV RDX/RBX,[0x22426d0/0x22426d8]（iface 全局）；写 req+0x58/+0x60 带写屏障
    builder := &httplib_filter.PrometheusBuilder{Api: "/apis/qss/l1eng/aisearcher?d=pc&src=zhinao_api&from=searcher&ai_c=30", Module: "search_result"}
                                                            // 0xd44e75 newobject(struct{F,R} 0xfd9fe0)、0xd44e93 newobject(PrometheusBuilder 0xff3100)；Api 68B/Module 13B 直读同上
    req.Setting.FilterChains = append(req.Setting.FilterChains, builder.FilterChain)  // 方法值包装 {F=0xd257c0 PrometheusBuilder.FilterChain fm, R=builder}；0xd44f31 growslice（FilterChain 类型 0xf84820）+0xd44f88 typedslicecopy 1 elem
    res, err := req.Bytes()                                 // 0xd44fe8 CALL 0xd0a560；0xd44fed TEST RDI（err.tab）
    if err != nil {
        log.Error(c, "get_search_result_api_err", err.Error(), url)  // 0xd4500d CALL RCX=[RDI+0x18]（fun[0]=Error）；0xd45026 newobject([3]interface{} 0xf4f480)；0x1af4920 静态头→25B "get search result api err"；0xd450ef log.Error
        return nil, errors.Wrap(err, "get search result api err"), 10121  // 0xd45110 errors.Wrap（25B @0x110a4e0）；返回 {RAX=&zerobase,RBX=0,RCX=0, err, 0x2789}（0xd45115 LEA RDX,[0x2298dc0]）；0xd45156 CALL cancel
    }
    response := &SearchResultResponse{}                     // 0xd451ae newobject(0xfcd220)
    if err := json.Unmarshal(res, response); err != nil {   // 0xd451e0 CALL json.Unmarshal（RDI=iface tab 0xf1e020 *SearchResultResponse）
        log.Error(c, "unmarshal_search_result_response", err.Error(), string(res))  // 0xd45332 slicebytetostring
        return nil, errors.Wrap(err, "unmarshal search result response err"), 10122  // 0xd453a5 Wrap（36B @0x111a3fc）；0xd453eb CALL cancel；码 0x278a
    }
    results := response.Data.OutputResults
    if len(response.Data.OneboxResults) > 0 {               // 0xd451fa-0xd45204：R9=[resp+0x00] OutputResults.array、R10=[resp+0x08] len、R8=[resp+0x20] OneboxResults.len、RCX=[resp+0x18] array
        one := response.Data.OneboxResults[0]               // 0xd4520a MOV RCX,[RCX+0x18]?? → elem0（元素基址=数组首址）
        if one.Type == "weather" || one.Type == "poem_card" {  // Type string @elem+0x60/0x68；0xd45218-0xd45232 逐字节比较 "weather"（0x74616577/'weat'+he+r）；0xd4523a-0xd45250 "poem_card"（0x7261635f6d656f70+‘d’）
            results = response.Data.OneboxResults           // 命中：保持 RCX/R8=onebox（0xd45270）
        } else { results = response.Data.OutputResults }    // 0xd45252/0xd4525a/0xd45262: RCX=R9,R8=R10
    }
    var rst []SearchResultRst
    for i := 0; i < len(results); i++ {                     // 0xd4544c CMP RAX,R8；JGE 0xd4559a
        out := results[i]                                   // 0xd4547d/0xd45480 RSI/RCX=源；0xd45472 LEA RDI,[RSP+0x1a0]；0xd4548a duffcopy 0x4746de=112B（SearchResultOutput 7×string 字段实测）
        rst = append(rst, SearchResultRst{Url: out.Url, Content: trimHtml(out.Content)})
                                                            // Url=out.field@+0x00（0xd4549f/0xd454a7）；Content=out.field@+0x30（0xd454af/0xd454bf）；0xd454cc CALL 0xd456c0 trimHtml
                                                            // 0xd45516 growslice（SearchResultRst 32B 类型）；元素写 +0x00/+0x08/+0x10/+0x18（0xd4553e-0xd45589，指针字带写屏障 0xd45560 gcWriteBarrier4）
        if len(rst) >= 30 { break }                         // 0xd4558e CMP RDX,0x1e；JL 循环 → len 达 30 即止
    }
    cancel()                                                // 0xd455d2-0xd455dd MOV RAX,[RDX];CALL RAX（[RSP+0x210]）
    return rst, nil, 0                                      // 0xd455a3-0xd455c4；[RSP+0x50]=0（码）
}
```
- SearchResultOutput 元素 112B（duffcopy 0x4746de 逐指令解码=7×16B），Url@+0x00、Content@+0x30、Type@+0x60（OneboxResults[0].Type 判定用）；SearchResultRst 32B={Url,Content}（元素写 stride=0x20，0xd45535 SHL R8,5）。
- 结果上限 30 条：append 后 len<30 才继续（0xd4558e），与伪代码 `if len>29 break` 一致。
- 输出切片空返回约定：三错误路径返回 array=&runtime.zerobase（0xd45115/0xd45279/…LEA 0x2298dc0），len=cap=0——非 nil 空切片。
- cancel 非 defer：三条返回路径各自显式 CALL（0xd45156/0xd453eb/0xd455dd）；标志字节 [RSP+0x4f] 记录 ctx 是否已建（0xd4491f=0、0xd44bee=1、返回前置 0）。
- 重复调用事实：intid.RequestIdString(c) 在非空分支被连续调用两次（0xd44ac7 试探 + 0xd44af2 取值），源码双调用形态如实记录。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| X-Forwarded-For 提取 | 0xd4495b LEA RBX,[0x10fcde3]（15B 直读）；0xd44967 CALL 0x73ebc0 |
| URL 装配 | 0xd44a09 concatstring4（68B 路径 @0x11346ae、"&oq=" @0x10eaa13）；0xd44a47 Join("|" @0x1aede20) |
| 签名四实参 | ak @0x1103de0(20B)/sk @0x111fe07(40B)/requestUri @0x110bb21(26B)，0xd44cf4-0xd44d23 |
| 内嵌凭据 | 值按 AGENTS §12 脱敏；坐标与长度如上（ELF 直读复核即可见值，勿入提交报告） |
| Date/Authorization 头 | 0xd44cb2 / 0xd44de0 mapassign_faststr（MIMEHeader 类型 @0x1038960） |
| Transport/Retries | 0xd44e2b [req+0x78]=1；0xd44e33/0xd44e3a DefaultTransport @0x22426d0 |
| FilterChains 方法值 | 0xd44e7a LEA RCX,[0xd257c0]（PrometheusBuilder.FilterChain fm）；元素类型 0xf84820 |
| 错误码 | 0xd4513d MOV [RSP+0x50],0x2789（10121）；0xd453d2 MOV [RSP+0x50],0x278a（10122） |
| 静态日志 tag 头 | 0x1af4920→{0x110a4e0,25}；0x1af4930→{0x111a3fc,36}（ELF 头直读） |
| Onebox Type 判定 | "weather" @0xd45218-0xd45232；"poem_card" @0xd4523a-0xd45250（立即数逐字节） |
| 30 条上限 | 0xd4558e CMP RDX,0x1e / 0xd45592 JL |
| duffcopy 112B | 0xd4548a CALL 0x4746de（57 次迭代后入口，7×16B 实测） |

## 并发面（Go 专项）
无 goroutine/channel/mutex（640 条指令逐查）；顺序执行。context.WithTimeout 的 cancel 为手工调用非 defer——若未来在循环/panic 路径扩展需注意泄漏（当前三路返回均覆盖，静态无泄漏证据）。http 请求经 beego httplib 同步执行；FilterChains/PrometheusBuilder 为请求级对象，无跨调用共享。无静态竞争嫌疑；P10 候选：无（超时由 WithTimeout+Setting.Retries=1 控制）。

## 未决问题
1. interface 分发调用方（哪个 service 调 Repo.GetResult）不在 DETERMINED 调用图内，待服务层批次以 itab 引用反查补全。
2. SearchResultOutput/OneboxResults 完整字段表（112B/7 串字段名）属实体结构 DWARF 恢复任务，本报告只钉 Url@0x00/Content@0x30/Type@0x60 三个消费偏移。
3. 内嵌 ak/sk 的 issue 登记（二进制凭据风险）建议随批次收口统一落 issue_tracker（沿 B15/B16 先例）。

## 证据分级
E1 symtab/段表（beego/json/intid/log/errors 全链符号、三个 Repo itab）；E2 asm/伪代码逐坐标（640 指令全走查）；E3 DB 调用边（入 0 如实声明+出 58 直呼坐标全列）；E5 ELF 直读（15 条字符串、2 个 funcval、DefaultTransport 全局）+ duff 链逐指令解码（112B）+ DWARF（签名/ConfigExtCnfFile.TimeoutConfig@0xc0 沿 B14）。
