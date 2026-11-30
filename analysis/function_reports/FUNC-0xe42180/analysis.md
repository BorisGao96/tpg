# FUNC-0xe42180 — `app/internal/web/repository/api_repo/browser_result_repo.(*repo).GetResult`（浏览器结果 HTTP 客户端）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (r *repo) GetResult(c gin-core.Context, queryUrl string) (string, error, int)`（DWARF 原型同序；Golang signature [from_rtti_method]：func (*repo) GetResult(core.Context, string) (string, error, int)；方法属于 *browser_result_repo.repo @0xfaa120） |
| 源位 | /go/src/app/internal/web/repository/api_repo/browser_result_repo/repo_result.go:54（DWARF decl 与 pclntab pcfile 双口径一致，行号均 54，无分歧） |
| 指令数 | 467（entry 0xe42180，排他端 0xe42b57=组表 end_excl，body 2519B=0x9D7；asm 末条 JMP@0xe42b52 长 5B 实算收口于 0xe42b57；asm 头部标签 body_end(excl)=0xe42b56 为 getMaxAddress 含端值恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=2528（=0x9E0，pclntab 槽位口径 entry..next entry 0xe42b60（trimHtml），含对齐填充 9B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED（candidate 亦 0）：经 `repo` 接口由 service 层间接调用，如实声明 |
| 出边 | 直呼 44 条（全部 symtab 解析，按执行序）：getDomain 0xe42160 @0xe421e7 / runtime.concatstring2 0x459480 @0xe42200（"/common_download" @0x10fe868 16B）/ duffzero 0x474334 @0xe4224a（url.Values 内联 hmap 构造区）/ runtime.fastrand 0x45a600 @0xe42263（map hint）/ runtime.mapassign_faststr 0x417e60 ×2（@0xe4228b "url"、@0xe4235a "proxy"；Values map 类型 0x104a9c0=url.Values，8B Kind=21 ELF 直读）/ runtime.growslice 0x4556e0 ×2（@0xe422c0、0xe42389，elem string）/ gcWriteBarrier2 0x473cc0 ×5（0xe422da、0xe423a3、0xe424e9、0xe42550、0xe426ec）/ gcWriteBarrier1 0x473ca0 ×2（0xe423e0、0xe425c2）/ getTimeout 0xe42040 @0xe42400（key "browser_result" @0x10fc2e7 14B）/ context.WithTimeout 0x53ea60 @0xe42416 / httplib.NewBeegoRequestWithCtx 0xd08240 @0xe42442 / net/textproto.CanonicalMIMEHeaderKey 0x741300 @0xe4246d / runtime.newobject 0x412380 ×5（@0xe42486 [1]string、@0xe42580 filter 闭包、@0xe425a0 builder、@0xe428a6 BrowserResponse、@0xe42907 [3]any）/ mapassign_faststr @0xe424c1（Content-Type 头，MIMEHeader 0x1038960）/ net/url.Values.Encode 0x58e200 @0xe4250b / runtime.convTstring 0x40fd20 ×5（0xe42510、0xe42775、0xe427b7、0xe42936、0xe42980）/ httplib.(*BeegoHTTPRequest).Body 0xd08580 @0xe42527 / runtime.growslice @0xe42661 / runtime.typedslicecopy 0x418c60 @0xe426b2 / httplib.(*BeegoHTTPRequest).Bytes 0xd0a560 @0xe4270e / err.Error CALL RCX ×2（0xe42730、0xe428f1）/ errors.Wrap 0xa57240 ×2（0xe42825、0xe429ec）/ log.Error 0xd1bea0 ×2（0xe42807、0xe429ce）/ encoding/json.Unmarshal 0x51b400 @0xe428cf / runtime.slicebytetostring 0x459800 @0xe4297a / trimHtml 0xe42b60 @0xe42a80 / morestack_noctxt.abi0 0x471de0 @0xe42b34。间接 3 条：CALL R8 @0xe4285c、0xe42a23（cancel，错误出口）与 CALL R9 @0xe42ab7（cancel，成功出口） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:54
func (r *repo) GetResult(c Context, queryUrl string) (string, error, int) {
    browserResultUrl := getDomain(c) + "/common_download"        // 0xe421e7 getDomain（恒空串，FUNC-0xe42160 报告）+ 0xe42200 concat（路径 @0x10fe868 16B）——URL 实为相对路径 "/common_download"（无 scheme/host，如实记录）
    param := url.Values{}                                        // 0xe4224a duffzero（0x474334，内联 hmap 构造区）+ 0xe42263 fastrand（hint）
    param["url"] = append(param["url"], queryUrl)                // 0xe4228b mapassign（key "url" @0x10e98fe 3B）+ 0xe422c0 growslice append
    param["proxy"] = append(param["proxy"], "1")                 // 0xe4235a mapassign（key "proxy" @0x10ef2f0 5B）+ 值 "1"（1B，append @0xe42389）
    timeout := getTimeout("browser_result")                      // 0xe42400（key @0x10fc2e7 14B ELF 直读——固定常量）
    ctx, cancel := context.WithTimeout(context.Background(), timeout)  // 0xe42416（itab 0x1b007b0/zerobase 0x2298dc0）；cancel=[RSP+0x2a0]
    req := httplib.NewBeegoRequestWithCtx(ctx, browserResultUrl, "POST")  // 0xe42442
    req.Req.Header["Content-Type"] = []string{"application/x-www-form-urlencoded"}  // 0xe4246d Canonical + 0xe42486 newobject([1]string) + 0xe42493 len=0x21 + 0xe4249b LEA 0x11150c5（33B ELF 直读）+ 0xe424c1 mapassign
    body := param.Encode()                                       // 0xe4250b CALL url.Values.Encode（0x58e200）+ 0xe42510 convTstring
    req.Body(body)                                               // 0xe42527 CALL Body（string 形式表单体）
    req.Setting.Retries = 1                                      // 0xe4252d [RAX+0x78]=1
    req.Setting.Transport = net/http.DefaultTransport            // 0xe42535-0xe42568（全局 @0x22426d0/d8 → [+0x58]/[+0x60]）
    req.Setting.FilterChains = append(req.Setting.FilterChains, (&httplib_filter.PrometheusBuilder{
        Api: browserResultUrl,                                   // 动态 Api（0xe425a5-0xe425d2 从 [RSP+0xa0/0x68] 装载）
        Module: "browser_result",                                // 固定常量（0xe425d5-0xe425e4，0x10fc2e7,0xe）
    }).FilterChain)                                              // 闭包 0xe42578-0xe42618（0xfd9fe0/F=0xd257c0）+ append 0xe42661/0xe426b2
    res, err := req.Bytes()                                      // 0xe4270e；0xe42713 TEST RDI
    if err != nil {
        log.Error(c, "get browser result api err", err.Error(), browserResultUrl)
            // 0xe42730 CALL RCX（err.Error）；0xe42746 [3]any（0xf4f480）：elem0 gostr@0x1af4790（26B）、elem1 err.Error、elem2 browserResultUrl；0xe42807 log.Error
        return "", errors.Wrap(err, "get browser result api err"), 10109
            // 0xe42825 Wrap（msg 26B @0x110bb07）；返回空串（0xe4282a XMM15 清零 [RSP+0x110/0x118]）+ code 0x277d=10109 @0xe42843；cancel CALL R8 @0xe4285c；RET @0xe4288c
    }
    response := new(BrowserResponse)                             // 0xe4289f LEA 0xff3740（40B Struct：Data@0 32B{Html string; Url string}、Status@32 int——ELF 字段表直读）→ 0xe428a6 newobject
    if err := json.Unmarshal(res, response); err != nil {        // 0xe428cf（iface{*BrowserResponse 0xf1dda0, response}）
        log.Error(c, "unmarshal browser result response err", err.Error(), string(res))
            // 0xe428f1 CALL RCX；elem0 gostr@0x1af47a0（37B）；0xe4297a/0xe42980 string(res)；0xe429ce log.Error
        return "", errors.Wrap(err, "unmarshal browser result response err"), 10138
            // 0xe429ec Wrap（msg 37B @0x111b9e4）；code 0x279a=10138 @0xe42a0a；cancel @0xe42a23；RET @0xe42a53
    }
    html := response.Data.Html                                   // 0xe42a5c/0xe42a5f（[response+0]/[+8]）
    rstUrl := response.Data.Url                                  // 0xe42a63/0xe42a67（[response+0x10]/[+0x18]）
    html = trimHtml(c, html, rstUrl)                             // 0xe42a80 CALL FUNC-0xe42b60（三参签名（c, html, rstUrl））——其 error/int 返回被忽略（0xe42a85-0xe42aa7 仅取 RAX/RBX 字符串，err 槽清零）
    cancel()                                                     // 0xe42ab7 CALL R9（成功路径显式）
    return html, nil, 0                                          // code 0 @0xe42a9e；RET @0xe42ae7
}
```
- 与 datasets 组 HTTP 客户端同构的块：WithTimeout→请求→两段 log.Error+Wrap 出口→Prometheus filter 闭包。本函数差异（逐项实测）：表单 POST（url.Values{url,proxy:"1"} Encode 后作为 string Body，Content-Type: application/x-www-form-urlencoded）；无 Authorization/X-Request-ID 头；URL 前缀恒空串（getDomain 存根）；Module 固定 "browser_result"；成功路径委托 trimHtml(c, html, rstUrl) 并丢弃其 error/int（仅返回字符串）。
- 返回寄存器映射（三出口一致）：~r0 string = RAX/RBX；~r1 error = RCX/RDI；~r2 int = RSI（0xe4285f-0xe42884 / 0xe42aba-0xe42adf 加载序列）。
- 业务码：Bytes 失败 10109（0x277d）、Unmarshal 失败 10138（0x279a）、成功 0——与 datasets_repo.Crawl 相同码值（各自独立登记）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| URL 拼接 | 0xe421e7 getDomain + 0xe421ef LEA 0x10fe868（"/common_download" 16B）+ 0xe42200 concat |
| Values 构造+两键 | 0xe4224a duffzero/0xe42263 fastrand；0xe4228b "url"（0x10e98fe）；0xe4235a "proxy"（0x10ef2f0）+ 值 "1" |
| 固定超时 key | 0xe423ff LEA 0x10fc2e7 → 0xe42400 getTimeout |
| 表单头+体 | 0xe4249b LEA 0x11150c5（33B）；0xe4250b Encode → 0xe42527 Body |
| Retries/Transport | 0xe4252d / 0xe42535 |
| filter 闭包 | 0xe42578-0xe42618（Api 动态 @0xe425a5；Module "browser_result" @0xe425dd） |
| 错误出口 | 10109：0xe42843+0xe4285c cancel+0xe4288c RET；10138：0xe42a0a+0xe42a23 cancel+0xe42a53 RET |
| trimHtml 委托 | 0xe42a5c-0xe42a67 取 Data.Html/Data.Url；0xe42a80 CALL；error/int 丢弃（0xe42a95 XMM15 清零） |
| 成功出口 | 0xe42a9e code 0；0xe42ab7 cancel；0xe42ae7 RET |

## 并发面（Go 专项）
- 无 goroutine 创建、无 channel、无锁调用、无 defer（cancel 三出口显式 CALL）；无 panic 构造（错误上抛）。
- map 写：param（url.Values 局部 map）mapassign×2+append×2、req 头 mapassign×1——全部局部对象。
- 全局读（无锁）：net/http.DefaultTransport @0x22426d0、runtime.writeBarrier @0x22995e0。本函数不读 env.active（无该间接调用点）。

## 未决问题
1.（非阻塞）URL 恒为相对路径 "/common_download"（getDomain 存根）；beego 对相对 URL 的行为属 httplib 模块范围。
2.（非阻塞）trimHtml 的 error/int 返回被丢弃（汇编直证）——上游失败被降级为空串返回，源级意图不可判定。

## 证据分级
E1 nm symtab（全部直呼目标+Values.Encode/fastrand/DefaultTransport/zerobase/writeBarrier）；E2 asm/伪代码逐坐标；E3 DB 冻结调用图（0 DETERMINED 如实声明）+ rtti 方法签名；E5 ELF 数据直读（"/common_download"/"url"/"proxy"/"browser_result"/33B 表单类型串/两 Wrap 消息/gostr 头 0x1af4790/0x1af47a0/url.Values 类型 0x104a9c0/BrowserResponse 0xff3740 字段表/*BrowserResponse 0xf1dda0）。
