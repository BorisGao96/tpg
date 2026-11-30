# FUNC-0xe42b60 — `app/internal/web/repository/api_repo/browser_result_repo.trimHtml`（远程主块提取：HTML 剥离服务客户端）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func trimHtml(c gin-core.Context, html string, rstUrl string) (string, error, int)`（DWARF 原型同序（c, html, rstUrl, ~r0 string, ~r1 error, ~r2 int）；Golang stacktrace: func ...trimHtml(struct? {8,8}, struct? {8,8}, struct? {8,8}) ???）——注意与 datasets_repo.trimHtml（FUNC-0xd28620，单参纯本地正则管道）完全不同：本函数为远程服务客户端 |
| 源位 | /go/src/app/internal/web/repository/api_repo/browser_result_repo/repo_result.go:88（DWARF decl 与 pclntab pcfile 双口径一致，行号均 88，无分歧） |
| 指令数 | 408（entry 0xe42b60，排他端 0xe43445=组表 end_excl，body 2277B=0x8E5；asm 末条 JMP@0xe43440 长 5B 实算收口于 0xe43445；asm 头部标签 body_end(excl)=0xe43444 为 getMaxAddress 含端值恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=2304（=0x900，pclntab 槽位口径 entry..next entry 0xe43460（DoZlibUnCompress），含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED：GetResult FUNC-0xe42180 @0xe42a80（本包内成功路径委托） |
| 出边 | 直呼 36 条（全部 symtab 解析）：runtime.convT 0x40fac0 @0xe42c08（TrimParam 类型 0xfeeec0）/ encoding/json.Marshal 0x521c60 @0xe42c17 / getDomain 0xe42160 @0xe42c2e / runtime.concatstring2 0x459480 @0xe42c47（"/url_mainblock" @0x10fc2f5 14B）/ getTimeout 0xe42040 @0xe42c65（key "browser_trim_html" @0x10ffc92 17B ELF 直读）/ context.WithTimeout 0x53ea60 @0xe42c80 / httplib.NewBeegoRequestWithCtx 0xd08240 @0xe42cac / runtime.convTslice 0x40fdc0 @0xe42ccb / httplib.(*BeegoHTTPRequest).Body 0xd08580 @0xe42ce2 / net/textproto.CanonicalMIMEHeaderKey 0x741300 @0xe42d0d / runtime.newobject 0x412380 ×5（@0xe42d26 [1]string、@0xe42df6 filter 闭包、@0xe42e14 builder、@0xe43113 BrowserTrimHtmlResponse、@0xe42fb3 [3]any）/ runtime.mapassign_faststr 0x417e60 @0xe42d61 / gcWriteBarrier2 0x473cc0 ×5（0xe42d89、0xe42dcf、0xe42e6e、0xe42f58、0xe43003）/ gcWriteBarrier1 0x473ca0 @0xe42e35 / runtime.growslice 0x4556e0 @0xe42ecf / runtime.typedslicecopy 0x418c60 @0xe42f20 / httplib.(*BeegoHTTPRequest).Bytes 0xd0a560 @0xe42f7a / err.Error CALL RCX @0xe42f9d / runtime.convTstring 0x40fd20 ×4（0xe42fe2、0xe43024、0xe432a5、0xe432ee）/ log.Error 0xd1bea0 ×2（0xe43074、0xe43340）/ errors.Wrap 0xa57240 ×2（0xe43092、0xe43360）/ encoding/json.Unmarshal 0x51b400 @0xe43143 / DecodeB64 0xe435c0 @0xe431c4 / runtime.stringtoslicebyte 0x4599c0 @0xe431d1 / DoZlibUnCompress 0xe43460 @0xe431d6 / runtime.slicebytetostring 0x459800 ×2（0xe431e3、0xe432e9）/ morestack_noctxt.abi0 0x471de0 @0xe43419。间接 4 条：CALL R8 @0xe430c9、0xe43397（cancel，两错误出口）/ CALL RCX @0xe4321a（成功出口 cancel）/ CALL RAX @0xe43190（空块出口 cancel）与 CALL RCX @0xe43260（成功返回前 cancel——见语义段坐标归并） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:88
func trimHtml(c Context, html string, rstUrl string) (string, error, int) {
    trimParam := TrimParam{Html: html, Url: rstUrl}              // 栈上 [RSP+0x118..]（TrimParam 类型 0xfeeec0——32B Struct{Html string@0; Url string@16}，ELF 字段表直读）
    paramJson, _ := json.Marshal(trimParam)                      // 0xe42bf9-0xe42c17：convT + Marshal；err 未检验（汇编直证）
    browserTrimHtmlUrl := getDomain(c) + "/url_mainblock"        // 0xe42c2e getDomain（恒空串）+ 0xe42c47 concat（路径 @0x10fc2f5 14B）——URL 实为相对路径（如实记录）
    timeout := getTimeout("browser_trim_html")                   // 0xe42c65（key @0x10ffc92 17B——固定常量）
    ctx, cancel := context.WithTimeout(context.Background(), timeout)  // 0xe42c80；cancel=[RSP+0x138]
    req := httplib.NewBeegoRequestWithCtx(ctx, browserTrimHtmlUrl, "POST")  // 0xe42cac
    req.Body(paramJson)                                          // 0xe42ccb convTslice + 0xe42ce2 Body
    req.Req.Header["Content-Type"] = []string{"application/json"}  // 0xe42d0d-0xe42d61（仅此一头，同 datasets 组形态）
    req.Setting.Retries = 1                                      // pseudocode 直证（[RAX+0x78]=1）
    req.Setting.Transport = net/http.DefaultTransport
    req.Setting.FilterChains = append(req.Setting.FilterChains, (&httplib_filter.PrometheusBuilder{
        Api: browserTrimHtmlUrl,                                 // 动态 Api（0xe42e3c-0xe42e62 区）
        Module: "browser_trim_html",                             // 固定 17B
    }).FilterChain)                                              // 0xe42df6-0xe42f58 闭包+append
    res, err := req.Bytes()                                      // 0xe42f7a；0xe42f80 TEST RDI
    if err != nil {
        log.Error(c, "get browser trim html api err", err.Error(), browserTrimHtmlUrl)
            // 0xe42f9d CALL RCX；[3]any @0xe42fb3：elem0 gostr@0x1af47b0（29B "get browser trim html api err"）；0xe43074 log.Error
        return "", errors.Wrap(err, "get browser trim html api err"), 10145
            // 0xe43092 Wrap（msg 29B @0x110ff68）；空串返回 + code 0x27a1=10145 @0xe430b0；cancel CALL R8 @0xe430c9；RET
    }
    response := new(BrowserTrimHtmlResponse)                     // 0xe4310c LEA 0xfcd1a0（16B Struct{Values struct{Mainblock string}@0}——ELF 字段表直读）→ 0xe43113 newobject；0xe43120 Mainblock 置 nil
    if err := json.Unmarshal(res, response); err != nil {        // 0xe43143（iface{*BrowserTrimHtmlResponse 0xf1de20, response}）
        log.Error(c, "unmarshal browser trim html response err", err.Error(), string(res))
            // CALL RCX；elem0 gostr@0x1af47c0（40B）；0xe43340 log.Error
        return "", errors.Wrap(err, "unmarshal browser trim html response err"), 10139
            // 0xe43360 Wrap（msg 40B @0x111fddf）；code 0x279b=10139 @0xe4337e；cancel @0xe43397；RET
    }
    if len(response.Values.Mainblock) == 0 {                     // 0xe43159 MOV RBX,[RCX+8] + 0xe43160 TEST + 0xe43163 JNZ 0xe431c1
        cancel()                                                 // 0xe43190 CALL RAX
        return "", nil, 0                                        // 0xe43165-0xe431b0 全零装配；RET @0xe431c0
    }
    s := DecodeB64(response.Values.Mainblock)                    // 0xe431c4 CALL FUNC-0xe435c0
    b := DoZlibUnCompress([]byte(s))                             // 0xe431d1 stringtoslicebyte + 0xe431d6 CALL FUNC-0xe43460
    rst := string(b)                                             // 0xe431e3 slicebytetostring
    cancel()                                                     // 0xe4321a CALL RCX（成功路径显式）
    return rst, nil, 0                                           // 0xe431f0-0xe4321b 区装配；RET
}
```
- 命名与行为的差异（如实记录）：函数名 trimHtml，实际行为=远程 HTML 主块提取——把 html+rstUrl 打包 TrimParam POST 到 /url_mainblock 服务，响应 Values.Mainblock 为 base64+zlib 双重编码，解码链 DecodeB64→DoZlibUnCompress→string 后返回；**无任何本地正则清洗**（与 datasets_repo.trimHtml 的 5 正则本地管道完全不同，两函数同名异实，各自独立报告）。
- rstUrl 参数的唯一用途：装入 TrimParam.Url 随请求发出（本函数内无其他消费点，全函数逐查）。
- 返回寄存器映射：~r0 string=RAX/RBX；~r1 error=RCX/RDI；~r2 int=RSI（0xe43192-0xe431af 加载序列）。
- 业务码：Bytes 失败 10145（0x27a1）、Unmarshal 失败 10139（0x279b）、成功 0（含空 Mainblock 情形——返回空串+nil+0，不视为错误）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| TrimParam 装配+Marshal | 0xe42bf9 LEA 0xfeeec0 → 0xe42c08 convT → 0xe42c17 Marshal |
| URL/超时 key | 0xe42c47（"/url_mainblock"@0x10fc2f5 14B）；0xe42c65（"browser_trim_html"@0x10ffc92 17B） |
| 单头/表单体 | 0xe42d61（application/json @0x10fe188）；0xe42ccb-0xe42ce2 Body |
| 错误出口 | 10145：0xe430b0+0xe430c9；10139：0xe4337e+0xe43397 |
| 空块出口 | 0xe43159-0xe43163 检查；0xe43190 cancel；0xe431c0 RET |
| 解码链 | 0xe431c4 DecodeB64 → 0xe431d6 DoZlibUnCompress → 0xe431e3 string |
| 成功出口 | 0xe4321a cancel；0xe4321b 后 RET |

## 并发面（Go 专项）
- 无 goroutine/channel/锁/defer/panic 构造（错误上抛）；cancel 四出口显式 CALL（两错误、空块、成功）。
- map 写：仅 req 头 mapassign×1（局部对象）。
- 全局读（无锁）：net/http.DefaultTransport、runtime.writeBarrier @0x22995e0；不读 env.active。

## 未决问题
1.（非阻塞）Mainblock 的 base64+zlib 双重编码为服务端契约（本函数只按序解码）；DecodeB64/DoZlibUnCompress 内部的错误忽略（各自报告已登记）在本链路的传播效果属上游组合行为，不外推。
2.（非阻塞）getDomain 恒空串 → 请求 URL 为相对路径 "/url_mainblock"（同 GetResult 观察项）。

## 证据分级
E1 nm symtab（全部直呼目标）；E2 asm/伪代码逐坐标；E3 DB 冻结调用图（1 条 DETERMINED 入边）；E5 ELF 数据直读（"/url_mainblock"/"browser_trim_html"/两 Wrap 消息/TrimParam 0xfeeec0 与 BrowserTrimHtmlResponse 0xfcd1a0 及 *指针 0xf1de20 类型与字段表/gostr 头 0x1af47b0、0x1af47c0）。
