# FUNC-0xd26100 — `app/internal/web/repository/api_repo/datasets_repo.(*repo).Search`（数据集检索 HTTP 客户端）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (r *repo) Search(c gin-core.Context, params datasets_entity.SearchParam, scene string) (datasets_entity.SearchResponse, error, int)`（DWARF 原型：void ...(*repo).Search(repo * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, datasets_entity.SearchParam params, string scene, SearchResponse ~r0, error ~r1, int ~r2)；Golang signature [from_rtti_method]: func (*repo) Search(core.Context, datasets_entity.SearchParam, string) (datasets_entity.SearchResponse, error, int)；方法属于 *datasets_repo.repo 类型 @0xfdf920） |
| 源位 | /go/src/app/internal/web/repository/api_repo/datasets_repo/repo_result.go:61（DWARF decl 与 pclntab pcfile 双口径一致，行号均 61，无分歧） |
| 指令数 | 682（entry 0xd26100，排他端 0xd27076=组表 end_excl，body 3958B=0xF76；asm 末条 JMP@0xd27071 长 5B 实算收口于 0xd27076；asm 头部标签 body_end(excl)=0xd27075 为 getMaxAddress 含端值恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=3968（=0xF80，pclntab 槽位口径 entry..next entry 0xd27080（BatchInsert），含对齐填充 10B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED（candidate 图亦 0 条）：本方法经 `repo` 接口（Search 为接口方法）由 service 层间接调用，间接调用边不在直呼调用图内，如实声明 |
| 出边 | 直呼 58 条（按出现序，全部 symtab 解析）：runtime.convT 0x40fac0 @0xd26182 / encoding/json.Marshal 0x521c60 @0xd26191 / runtime.newobject 0x412380 @0xd261b5、0xd26560、0xd26653、0xd26753、0xd26a60、0xd26878、0xd26896 / intid.AdmQidInt 0xd1aa60 @0xd261d9 / strconv.FormatInt 0x48d160 @0xd261e3、0xd26238 / intid.RealOrgIdInt 0xd1aee0 @0xd26205、0xd2622e / runtime.concatstring2 0x459480 @0xd262a0、0xd262cb、0xd26499、0xd264cf、0xd26600 / runtime.memequal 0x407780 @0xd26342、0xd26406 / runtime.concatstring3 0x459520 @0xd26460 / datasets_repo.getTimeout 0xd25fe0 @0xd264d4 / context.WithTimeout 0x53ea60 @0xd264ea / httplib.NewBeegoRequestWithCtx 0xd08240 @0xd26516 / net/textproto.CanonicalMIMEHeaderKey 0x741300 @0xd26541、0xd26637、0xd26737 / runtime.mapassign_faststr 0x417e60 @0xd265a0、0xd266ae、0xd267ae / intid.RequestIdString 0xd17720 @0xd26700 / runtime.gcWriteBarrier2 0x473cc0 ×8（0xd265c8、0xd266d6、0xd267d6、0xd26849、0xd268f7、0xd26a00、0xd26ab3、0xd26b02）/ runtime.gcWriteBarrier1 0x473ca0 @0xd26674、0xd26774 / runtime.gcWriteBarrier4 0x473d00 @0xd268f7 / runtime.convTslice 0x40fdc0 @0xd26808 / httplib.(*BeegoHTTPRequest).Body 0xd08580 @0xd26820 / runtime.growslice 0x4556e0 @0xd26968 / runtime.typedslicecopy 0x418c60 @0xd269c0 / httplib.(*BeegoHTTPRequest).Bytes 0xd0a560 @0xd26a22 / runtime.convTstring 0x40fd20 ×5（0xd26a92、0xd26ae0、0xd26c65、0xd26c95、0xd26e92、0xd26ee0）/ runtime.slicebytetostring 0x459800 ×4（0xd26ad9、0xd26c60、0xd26c90、0xd26ed6）/ log.Error 0xd1bea0 @0xd26b2e、0xd26f2e / errors.Wrap 0xa57240 @0xd26b4f、0xd26f4f / log.NewLogger 0xd1b960 @0xd26c03、0xd26d20 / zap.(*SugaredLogger).Info 0xad4940 @0xd26cc9、0xd26da5 / encoding/json.Unmarshal 0x51b400 @0xd26cef / morestack_noctxt.abi0 0x471de0 @0xd27044。间接 5 条：CALL RCX @0xd26262（env.active itab.fun[0]，IsTest 谓词）、CALL RCX @0xd26a47、0xd26e46（err.Error() itab.fun[0]）、CALL R8 @0xd26ba8、0xd26fa8 与 CALL RAX @0xd26df7（context.CancelFunc 三出口显式调用，非 defer） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:61
func (r *repo) Search(c Context, params SearchParam, scene string) (SearchResponse, error, int) {
    paramsJson, _ := json.Marshal(params)                    // 0xd26182 convT(SearchParam 类型 0x1042c20, Size=144 ELF)+0xd26191 Marshal；错误返回（RDI/RSI）未检验未存储（汇编坐标 0xd26196-0xd261a6 只存 ptr/len/cap）
    response := new(SearchResponse)                          // 0xd261b5 newobject(0xfc7aa0，Size=24 Kind=25 名 datasets_entity.SearchResponse)；0xd261c2 [RAX]=0（Records 置 nil）
    qid := strconv.FormatInt(intid.AdmQidInt(c), 10)         // 0xd261d9 + 0xd261e3
    org := intid.RealOrgIdInt(c)                             // 0xd26205 TEST RAX @0xd2620a
    uidStr := qid
    if org != 0 { uidStr = strconv.FormatInt(org, 10) }      // 0xd2620d JNZ → 0xd2622e 重复调用 + 0xd26238 FormatInt（编译器未缓存首调结果）
    if env.IsTest() {                                        // 全局 env.active @0x2263160/0x2263168（iface tab/data）；0xd2625b fun[0]；0xd26262 CALL RCX；0xd26264 TEST AL
        _ = "test" + uidStr                                  // 0xd262a0 concatstring2("test"@0x10ea593 4B, uidStr)——返回值 RAX/RBX 在 0xd262a5/0xd262aa 即被覆盖，拼接结果未消费（编译器保留的副作用调用）
        uidStr = "2678692278"                                // 0xd262a5 MOV EAX,0xa + 0xd262aa LEA RCX,[0x10f8290]（ELF 直读 10 字节=2678692278）
    }
    token := "user-" + uidStr                                // 0xd262cb concatstring2("user-"@0x10ef2e6 5B, uidStr)（buf [RSP+0xf0]）
    switch scene {                                           // scene ptr/len=[RSP+0x338]/[RSP+0x340]
    case "moderation":                                       // 0xd262d8 CMP len,0xa；0xd262de u64="moderatio"；0xd262f5 u16="on"
        token = "<已脱敏>"            // 0xd26302 LEA 0x1114145（32B，ELF 直读已核对，值按 AGENTS §12 脱敏）
    case "intent_rag_moderation":                            // 0xd26320 CMP len,0x15；0xd26342 memequal(0x1104ad4, 21B "intent_rag_moderation")
        token = "<已脱敏>"            // 0xd2636a LEA 0x1114165（32B，ELF 直读已核对，值按 AGENTS §12 脱敏）
    }
    var host string
    if scene == "apikb" || scene == "" {                     // 0xd263a7 len==5；0xd263ad dword="apik"；0xd263b5 byte[4]=='b'；0xd263c0 TEST len（空串并入）
        host = "http://apikb.rag.qihoo.net"                  // 0xd263ca LEA 0x110baed（26B，ELF 直读）
    } else if scene == "moderation" || scene == "intent_rag_moderation" {  // 0xd263d6/0xd263e0/0xd263e5 与 0xd263ed/0xd26406 memequal 复判
        host = "http://moderation.rag.qihoo.net"             // 0xd26433 LEA 0x1112a90（31B，ELF 直读）
    } else {
        host = "http://" + scene + ".rag.qihoo.net"          // 0xd26460 concatstring3("http://"@0x10f3ba8, scene, ".rag.qihoo.net"@0x10fc2d9)
    }
    searchUrl := host + "/v1/datasets/search"                // 0xd26499 concatstring2(nil, host, 0x110285c 19B)
    module := "datasets_search" + scene                      // 0xd264cf concatstring2([RSP+0xb0], 0x10fd3ec 15B, scene)
    timeout := getTimeout(module)                            // 0xd264d4 CALL FUNC-0xd25fe0
    ctx, cancel := context.WithTimeout(context.Background(), timeout)
        // 0xd264ea CALL WithTimeout；parent=backgroundCtx{itab 0x1b007b0, runtime.zerobase 0x2298dc0}（nm: 0x2298dc0=runtime.zerobase）；cancel 存 [RSP+0x278]，存活标记 [RSP+0x3f]=1 @0xd264f7
    req := httplib.NewBeegoRequestWithCtx(ctx, searchUrl, "POST")  // 0xd26516（"POST"@0x10e9ef7 4B）
    h := req.Req.Header                                      // 0xd26523 [RAX+0x10]=req.Req；0xd26527 [RDX+0x38]=Header
    h["Content-Type"] = []string{"application/json"}         // 0xd26541 Canonical("Content-Type"@0x10f9b9d)；0xd26560 newobject([1]string 0xf4d800)；0xd26575 "application/json"@0x10fe188 16B；0xd265a0 mapassign_faststr(MIMEHeader 类型 0x1038960)；写屏障分支 [0x22995e0]（runtime.writeBarrier）
    h["Authorization"] = []string{"Bearer " + token}         // 0xd26600 concat("Bearer "@0x10f3cdc, token)；0xd26637 Canonical("Authorization"@0x10fabe4)；0xd266ae mapassign
    h["X-Request-ID"] = []string{intid.RequestIdString(c)}   // 0xd26700 CALL RequestIdString；0xd26737 Canonical("X-Request-ID"@0x10f9d7d)；0xd267ae mapassign
    req.Body(paramsJson)                                     // 0xd26808 convTslice；0xd26820 CALL (*BeegoHTTPRequest).Body（[]uint8 类型 0xf293e0）
    req.Setting.Retries = 1                                  // 0xd26826 [RAX+0x78]=1
    req.Setting.Transport = net/http.DefaultTransport        // 全局 @0x22426d0/0x22426d8（nm: net/http.DefaultTransport）→ setting.Transport @+0x58/+0x60
    builder := &httplib_filter.PrometheusBuilder{Api: "/v1/datasets/search", Module: "datasets_search" + scene}
        // 0xd26896 newobject(0xff3100，Size=32 Kind=25 名 httplib_filter.PrometheusBuilder，ELF 字段表 Api@0/Module@16)；Api={0x110285c,0x13} @0xd268a3-b2；Module concat @0xd268d3 → +0x10/+0x18
    req.Setting.FilterChains = append(req.Setting.FilterChains, builder.FilterChain)
        // 0xd26878 newobject(struct{F uintptr; R *httplib_filter.PrometheusBuilder} 0xfd9fe0，Size=16 ELF 直读)；0xd26885 [RAX]=0xd257c0（FilterChain 方法包装 funcval）；0xd2691f [闭包+8]=builder
        // append：0xd26968 growslice（elem 类型 0xf84820 名 httplib.FilterChain Kind=19 Func）+ 0xd269c0 typedslicecopy；FilterChains len/cap/ptr @ setting+0x90/0x98/0x88
    res, err := req.Bytes()                                  // 0xd26a22 CALL Bytes
    if err != nil {                                          // 0xd26a27 TEST RDI（err.tab）
        log.Error(c, "datasets search api err", err.Error(), string(paramsJson))
            // 0xd26a47 CALL RCX（err.Error()，itab.fun[0]=[itab+0x18]）；0xd26a60 newobject([3]interface{} 0xf4f480 Size=48)
            // elem0={string 0xf3a4c0, gostr@0x1af4710}（ELF 直读 23B "datasets search api err"）；elem1=convTstring(err.Error())；elem2=convTstring(paramsJson)；0xd26b2e CALL log.Error
        return response.Records, errors.Wrap(err, "datasets search api err"), 10114
            // 0xd26b4f errors.Wrap（msg 23B @0x1107bb7）；Records 三字拷贝 @0xd26b54-b8f；code 0x2782=10114 @0xd26b8f；cancel() CALL R8 @0xd26ba8；RET @0xd26be0
    }
    log.NewLogger(c).Info("datasets search response ", string(paramsJson), string(res))
        // 0xd26c03 NewLogger；0xd26cc9 zap.Info([3]interface{})；elem0 gostr@0x1af4720（ELF 直读 ptr 0x110a495 len 25="datasets search response "，含尾空格）；elem1/2=paramsJson/res 转 string
    if err := json.Unmarshal(res, response); err != nil {    // 0xd26cef CALL Unmarshal（iface{*SearchResponse 0xf16fa0 Kind=22, response}）
        log.Error(c, "unmarshal datasets search response err", err.Error(), string(res))
            // 0xd26e46 CALL RCX；elem0 gostr@0x1af4730（38B）；0xd26f2e log.Error
        return response.Records, errors.Wrap(err, "unmarshal datasets search response err"), 10115
            // 0xd26f4f Wrap（msg 38B @0x111d278）；code 0x2783=10115 @0xd26f8f；cancel() @0xd26fa8；RET @0xd26fe0
    }
    if len(response.Records) == 0 {                          // 0xd26d05 CMP qword[response+8],0（Records.len）
        log.NewLogger(c).Info("datasets search response empty ", string(res))
            // [2]interface{}；elem0 gostr@0x1af4740（ELF 直读 ptr 0x1112aaf len 31="datasets search response empty "，含尾空格）；0xd26da5 zap.Info
    }
    cancel()                                                 // 0xd26df7 CALL RAX（非 defer，成功路径显式调用）
    return *response, nil, 0                                 // Records 三字拷贝 @0xd26db2-dd5；code 0 @0xd26dde；RET @0xd26e2e
}
```
- 返回值寄存器映射（三出口一致）：~r0 SearchResponse（Size=24 ELF，单字段 Records slice）= RAX/RBX/RCX（array/len/cap，帧槽 [RSP+0x210/0x218/0x220]）；~r1 error = RDI(tab)/RSI(data)；~r2 int = R8（0xd26b98-0xd26bd0 加载序列直证）。
- 业务码：HTTP 请求失败 10114（0x2782）、JSON 解析失败 10115（0x2783）、成功 0。
- token 选择逻辑：默认 Bearer token = "user-"+uidStr（uidStr=RealOrgId（无则 AdmQid）十进制串；测试环境固定 "2678692278"）；scene=="moderation"→硬编码 token "<已脱敏，32B 静态字面量>"；scene=="intent_rag_moderation"→"<已脱敏，32B 静态字面量>"（32B 均 ELF 直读）。两个特殊 scene 同时路由到专用主机 http://moderation.rag.qihoo.net，"apikb"/空串路由 http://apikb.rag.qihoo.net，其余 scene 拼 http://<scene>.rag.qihoo.net（ELF 直读逐一核对）。
- json.Marshal(params) 的 error 被忽略（0xd26191 调用后 RDI/RSI 未检验未存储——汇编直证，Go 源用 `_` 接收）。
- 日志字符串实测含尾随空格（"datasets search response " 25B、"datasets search response empty " 31B，ELF 直读）；log.Error/Info 为 app/internal/pkg/log 包装（接受 gin-core.Context 首参）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| params 序列化 | 0xd26173 LEA 0x1042c20（SearchParam 144B）→ 0xd26182 convT → 0xd26191 json.Marshal |
| response 分配 | 0xd261ae LEA 0xfc7aa0（SearchResponse 24B）→ 0xd261b5 newobject；0xd261c2 Records 置 nil |
| uid 选择 | 0xd261d9 AdmQidInt+0xd261e3 FormatInt；0xd26205 RealOrgIdInt；0xd2620a TEST；0xd2622e 重复调用 |
| env.IsTest 全局读 | 0xd2624d/0xd26254 MOV [0x2263160]/[0x2263168]（nm: env.active）；0xd26262 CALL RCX |
| 测试环境固定 uid | 0xd262a0 死拼接 "test"；0xd262a5/0xd262aa (0x10f8290,10)="2678692278"（ELF 直读） |
| token 三态 | 0xd262cb "user-"+uid；0xd26302 token1 0x1114145；0xd2636a token2 0x1114165（均 32B ELF 直读） |
| scene 分支比较 | "moderation" u64/u16 比较 0xd262de-0xd262fb；"intent_rag_moderation" memequal 0xd26342（21B @0x1104ad4）；"apikb" dword+byte 0xd263ad-b9；空串 0xd263c0 |
| host 三态 | 0xd263ca 26B @0x110baed；0xd26433 31B @0x1112a90；0xd26460 concatstring3 |
| timeout/getTimeout | 0xd264d4 CALL 0xd25fe0 |
| WithTimeout+cancel 槽 | 0xd264ea CALL 0x53ea60（itab 0x1b007b0/zerobase 0x2298dc0）；cancel=[RSP+0x278]；三出口 CALL @0xd26ba8/0xd26df7/0xd26fa8 |
| 三请求头 | Content-Type 0xd265a0 / Authorization 0xd266ae / X-Request-ID 0xd267ae（mapassign_faststr，MIMEHeader 类型 0x1038960） |
| Body/Retries/Transport | 0xd26820 Body；0xd26826 [+0x78]=1；0xd2682e DefaultTransport@[0x22426d0]→[+0x58] |
| Prometheus filter 闭包 | 0xd26878 newobject 0xfd9fe0（struct{F uintptr; R *PrometheusBuilder} 16B）；[RAX]=0xd257c0；0xd26896 newobject 0xff3100；append 0xd26968/0xd269c0 |
| 错误出口 | 10114：0xd26b8f+0xd26be0；10115：0xd26f8f+0xd26fe0；成功：0xd26dde+0xd26e2e |
| 间接调用 | 0xd26262 env 谓词；0xd26a47/0xd26e46 err.Error()；0xd26ba8/0xd26df7/0xd26fa8 cancel |

## 并发面（Go 专项）
- 无 goroutine 创建（无 newproc）、无 channel、无锁调用、无 defer（无 deferproc/deferreturn；cancel 为三出口显式 CALL，非 `defer cancel()`）。
- panic 面：全函数无 gopanic 直接构造；错误一律经返回值上抛。
- map 写：mapassign_faststr ×3 均作用于本次请求的 req.Req.Header（局部对象），无跨调用共享态。
- 全局读（无锁）：env.active @0x2263160（接口读，0xd2624d）、net/http.DefaultTransport @0x22426d0（0xd2682e）、runtime.writeBarrier 标志 @0x22995e0（编译器写屏障分支，非业务）。均为只读消费；env.active 的写侧行为属 env 包范围，本函数不判定（如实声明，不设跨包 P10 推断）。
- context.WithTimeout 内部由 context 标准库管理超时（内部 timer，非本函数指令面）。

## 未决问题
1.（非阻塞）测试环境 uid 字面量 "2678692278" 与 "test"+uidStr 死拼接（0xd262a0 结果未消费）的源级意图：反汇编+反编译双证一致，但「为何编译器保留无消费拼接」无法从二进制进一步判定（拼接可能触发 panic 的副作用使编译器保留，属编译器行为推断，HYPOTHESIS 不落 claim）。
2.（非阻塞）Search 的 service 层接口调用方不在 DB 直呼图（0 DETERMINED），接口表引用未在本函数范围登记。

## 证据分级
E1 nm symtab（全部直呼目标+env.active/DefaultTransport/zerobase/writeBarrier 全局）；E2 asm/伪代码逐坐标；E3 DB 冻结调用图（0 DETERMINED 如实声明）+ rtti 方法签名（0xfdf920）；E5 ELF 数据直读（20 个 .rodata 字面量逐一核对、4 个 gostr 头、9 个类型描述符、PrometheusBuilder 字段表；duff/写屏障口径沿 B18）。
