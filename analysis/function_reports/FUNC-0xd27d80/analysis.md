# FUNC-0xd27d80 — `app/internal/web/repository/api_repo/datasets_repo.(*repo).Crawl`（数据集 URL 抓取 HTTP 客户端）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (r *repo) Crawl(c gin-core.Context, url string) (string, error, int)`（DWARF 原型：void ...(*repo).Crawl(repo * r, gin-core.Context c, string url, string ~r0, error ~r1, int ~r2)；Golang signature [from_rtti_method]: func (*repo) Crawl(core.Context, string) (string, error, int)；方法属于 *datasets_repo.repo @0xfdf920） |
| 源位 | /go/src/app/internal/web/repository/api_repo/datasets_repo/repo_result.go:153（DWARF decl 与 pclntab pcfile 双口径一致，行号均 153，无分歧） |
| 指令数 | 383（entry 0xd27d80，排他端 0xd28616=组表 end_excl，body 2198B=0x896；asm 末条 JMP@0xd28611 长 5B 实算收口于 0xd28616；asm 头部标签 body_end(excl)=0xd28615 为 getMaxAddress 含端值恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=2208（=0x8A0，pclntab 槽位口径 entry..next entry 0xd28620（trimHtml），含对齐填充 10B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED（candidate 亦 0）：经 `repo` 接口由 service 层间接调用，如实声明 |
| 出边 | 直呼 30 条（全部 symtab 解析）：runtime.convT 0x40fac0 @0xd27e40 / encoding/json.Marshal 0x521c60 @0xd27e4f / runtime.newobject 0x412380 @0xd27e6d、0xd27f99、0xd280a0、0xd280c0、0xd28240、0xd283e0 / runtime.concatstring3 0x459520 @0xd27ed1（死分支）/ runtime.concatstring2 0x459480 @0xd27ef0 / datasets_repo.getTimeout 0xd25fe0 @0xd27f0e / context.WithTimeout 0x53ea60 @0xd27f24 / httplib.NewBeegoRequestWithCtx 0xd08240 @0xd27f50 / net/textproto.CanonicalMIMEHeaderKey 0x741300 @0xd27f80 / runtime.mapassign_faststr 0x417e60 @0xd27fd4 / runtime.gcWriteBarrier2 0x473cc0 ×5（0xd28000、0xd2806c、0xd28100、0xd28290、0xd282d9）/ runtime.convTslice 0x40fdc0 @0xd2802c / httplib.(*BeegoHTTPRequest).Body 0xd08580 @0xd28043 / runtime.growslice 0x4556e0 @0xd28160 / runtime.typedslicecopy 0x418c60 @0xd281ae / httplib.(*BeegoHTTPRequest).Bytes 0xd0a560 @0xd28208 / runtime.convTstring ×4（0xd2826f、0xd282b8、0xd2840f、0xd28458）/ runtime.slicebytetostring ×2（0xd282b3、0xd28453）/ log.Error 0xd1bea0 @0xd28305、0xd284a5 / errors.Wrap 0xa57240 @0xd28323、0xd284c3 / datasets_repo.trimHtml 0xd28620 @0xd28540 / json.Unmarshal 0x51b400 @0xd283a7 / morestack_noctxt.abi0 0x471de0 @0xd285f3。间接 5 条：CALL RCX @0xd2822a、0xd283c9（err.Error()）、CALL R8 @0xd2835a、0xd284fa 与 CALL RCX @0xd28577（cancel 三出口显式调用）；注：无 env.active 谓词间接调用（本函数不读 env） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:153
func (r *repo) Crawl(c Context, url string) (string, error, int) {
    param := datasets_entity.CrawlParam{        // 0xd27dfa-0xd27e25 栈上装配 [RSP+0x138..0x160]
        Url:     url,                           // 0xd27dfa/0xd27e02 = 入参 RDI/RSI
        Timeout: 0x278d00,                      // 0xd27e0a MOV qword,0x278d00（=2591488，源级常量，单位语义二进制不可判）
        Source:  "zhinao_api",                  // 0xd27e16 LEA 0x10f829a（10B ELF 直读）+ 0xd27e25 len=0xa
    }                                           // CrawlParam 类型 @0x100fca0（40B Struct：Url@0/Timeout@16/Source@24，ELF 字段表直读）
    paramsJson, _ := json.Marshal(param)        // 0xd27e31 LEA 类型 + 0xd27e40 convT + 0xd27e4f Marshal；err 未检验
    response := new(CrawlResponse)              // 0xd27e66 LEA 0xfeed80（32B Struct：Name@0/Content@16）+ 0xd27e6d newobject；0xd27e7a/0xd27e81 Name/Content 置 nil
    host := "http://apikb.rag.qihoo.net"        // 0xd27e89 MOV ECX,0x6b697061; 0xd27e8e CMP ECX,ECX——编译器常量折叠（"apik"=="apik" 恒真），0xd27e94 JNZ 恒不跳 → 恒取 0x110baed 26B
        //（死分支 0xd27ea4-0xd27ed1：concatstring3("http://"@0x10f3ba8, "apikb"@0x10ef2eb 5B, ".rag.qihoo.net"@0x10fc2d9)——两分支结果相同，死代码保留于二进制）
    crawlUrl := host + "/v1/urls/upload"        // 0xd27ef0 concatstring2(nil, host, 0x10fd3fb 15B ELF 直读)
    timeout := getTimeout("browser_result")     // 0xd27f02 LEA 0x10fc2e7（14B ELF 直读）+ 0xd27f0e CALL——固定常量
    ctx, cancel := context.WithTimeout(context.Background(), timeout)  // 0xd27f24（itab 0x1b007b0/zerobase 0x2298dc0）；cancel=[RSP+0x160]，标记 [RSP+0x3f]
    req := httplib.NewBeegoRequestWithCtx(ctx, crawlUrl, "POST")       // 0xd27f50
    req.Req.Header["Content-Type"] = []string{"application/json"}
        // 0xd27f80 Canonical("Content-Type"@0x10f9b9d)；0xd27f99 newobject([1]string 0xf4d800)；0xd27fd4 mapassign（MIMEHeader 0x1038960）
        // 仅此一个请求头：无 Authorization（无 "Bearer " 拼接调用点）、无 X-Request-ID（全函数逐查）
    req.Body(paramsJson)                        // 0xd2802c convTslice + 0xd28043 CALL Body
    req.Setting.Retries = 1                     // 0xd28049 [RAX+0x78]=1
    req.Setting.Transport = net/http.DefaultTransport  // 全局 @0x22426d0/d8 → [+0x58]/[+0x60]（0xd2806c 写屏障）
    req.Setting.FilterChains = append(req.Setting.FilterChains, (&httplib_filter.PrometheusBuilder{
        Api: "/v1/urls/upload",                 // 0xd280a0 newobject(builder 0xff3100)；Api={"/v1/urls/upload"@0x10fd3fb, 0xf}
        Module: "browser_result",               // Module={"browser_result"@0x10fc2e7, 0xe}——固定常量
    }).FilterChain)
        // 闭包 @0xd280c0（struct{F;R} 0xfd9fe0，fm=0xd257c0）；0xd28160 growslice（elem 0xf84820）+ 0xd281ae typedslicecopy；len/cap/ptr @+0x90/0x98/0x88
    res, err := req.Bytes()                     // 0xd28208
    if err != nil {
        log.Error(c, "browser crawl api err", err.Error(), string(paramsJson))
            // 0xd2822a CALL RCX；elem0 gostr@0x1af4770（21B）；0xd28305 log.Error
        return "", errors.Wrap(err, "browser crawl api err"), 10109
            // 0xd28323 Wrap（msg 0x11051a3 21B @0xd28317）；返回空串（零值 string，uVar 槽 [RSP+0x118/0x120] 初始化 0）+ code 0x277d=10109 @0xd28341；cancel CALL R8 @0xd2835a；RET @0xd2838a
    }
    if err := json.Unmarshal(res, response); err != nil {   // 0xd283a7（iface{*CrawlResponse 指针类型, response}）
        log.Error(c, "unmarshal browser crawl response err", err.Error(), string(res))
            // 0xd283c9 CALL RCX；elem0 gostr@0x1af4780（36B "unmarshal browser crawl response err"）；0xd284a5 log.Error
        return "", errors.Wrap(err, "unmarshal browser crawl response err"), 10138
            // 0xd284c3 Wrap（msg 0x111a3d8 36B @0xd284b7）；code 0x279a=10138 @0xd284e1；cancel @0xd284fa；RET @0xd2852a
    }
    content := trimHtml(response.Content)       // 0xd28540 CALL FUNC-0xd28620（src=response.Content [response+0x10]）
    cancel()                                    // 0xd28577 CALL RCX（成功路径显式）
    return content, nil, 0                      // code 0 @0xd28579 前；RET @0xd285a6
}
```
- 与本组 Search/BatchInsert 同构的块：getTimeout→WithTimeout→NewBeegoRequestWithCtx→Content-Type 头→Body/Retries/Transport→PrometheusBuilder 闭包 append→Bytes→两段 log.Error+Wrap 错误出口。本函数差异（逐项实测）：URL/超时 scene/Module 均固定常量（无 scene 参数参与）；host 经编译器常量折叠恒取 apikb（含保留死分支）；仅一个请求头；请求体为 CrawlParam{Url,Timeout:0x278d00,Source:"zhinao_api"}；成功路径返回 trimHtml(response.Content) 字符串（response 的 Name 字段被解析但未使用——asm 仅读 [response+0x10]=Content）。
- 返回值寄存器映射：~r0 string = RAX(ptr)/RBX(len)（帧槽 [RSP+0x118/0x120]）；~r1 error = RDI/RSI... （0xd28579-0xd285a4 加载序列：RSI=code? 具体映射：出口处 RAX=content.ptr、RBX=content.len（0xd2857e-0xd285a4 序列），err 零值）；~r2 int = 0xd28579 加载。错误出口 (空串, wrapped err, 10109/10138)。
- Timeout 字段常量 0x278d00=2591488：汇编直证（0xd27e0a）；其单位/语义属 datasets_entity 布局与调用方语义，本函数只装配序列化，不判定。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| CrawlParam 装配 | Url 0xd27dfa/0xd27e02；Timeout 0xd27e0a（0x278d00）；Source 0xd27e16-0xd27e25（0x10f829a,10B） |
| Marshal | 0xd27e31 LEA 0x100fca0 → 0xd27e40 convT → 0xd27e4F Marshal |
| 常量折叠 host | 0xd27e89 MOV ECX,0x6b697061；0xd27e8e CMP ECX,ECX；0xd27e94 JNZ（恒不跳）；0xd27e96-0xd27e9b host=0x110baed 26B；死分支 0xd27ea4-0xd27ed1 |
| crawlUrl | 0xd27ed9-0xd27ef0 concat2(0x10fd3fb 15B "/v1/urls/upload") |
| 固定 timeout scene | 0xd27f02 LEA 0x10fc2e7（"browser_result" 14B）→ 0xd27f0e |
| 单请求头 | 0xd27f80 Canonical + 0xd27fd4 mapassign（无 Authorization/X-Request-ID 调用点） |
| Retries/Transport | 0xd28049 [+0x78]=1；0xd28043 后 DefaultTransport→[+0x58] |
| builder | 0xd280a0/0xd280c0；Api="/v1/urls/upload"；Module="browser_result" |
| 错误出口 | 10109：0xd28341+0xd2835a cancel+0xd2838a RET；10138：0xd284e1+0xd284fa cancel+0xd2852a RET |
| 成功路径 | 0xd28540 trimHtml(0xd28620)；0xd28577 cancel；0xd285a6 RET |

## 并发面（Go 专项）
- 无 goroutine 创建、无 channel、无锁调用、无 defer（cancel 三出口显式 CALL @0xd2835a/0xd284fa/0xd28577）。
- panic 面：无 gopanic 构造。
- map 写：仅局部 req 头 mapassign ×1。
- 全局读（无锁）：net/http.DefaultTransport @0x22426d0、runtime.writeBarrier @0x22995e0。本函数不读 env.active（无该间接调用点，与 Search/BatchInsert 不同）。

## 未决问题
1.（非阻塞）CrawlParam.Timeout=0x278d00（2591488）常量的单位与意图：汇编直证其值，语义不可从二进制进一步判定（服务端契约）。
2.（非阻塞）host 选择死分支保留（常量折叠）说明源级曾有变量参与比较；现恒为 http://apikb.rag.qihoo.net，两分支字符串结果一致。

## 证据分级
E1 nm symtab（全部直呼目标+DefaultTransport/zerobase/writeBarrier）；E2 asm/伪代码逐坐标；E3 DB 冻结调用图（0 DETERMINED 如实声明）+ rtti 方法签名；E5 ELF 数据直读（"/v1/urls/upload"/"browser_result"/"zhinao_api"/"apikb"/两 Wrap 消息、CrawlParam/CrawlResponse 类型与字段表、gostr 头 0x1af4770/0x1af4780）。
