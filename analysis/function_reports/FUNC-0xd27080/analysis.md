# FUNC-0xd27080 — `app/internal/web/repository/api_repo/datasets_repo.(*repo).BatchInsert`（数据集批量插入 HTTP 客户端）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (r *repo) BatchInsert(c gin-core.Context, datasetId string, documentId string, params datasets_entity.BatchInsertParam, scene string) (datasets_entity.BatchInsertResponse, error, int)`（DWARF 原型同序；Golang signature [from_rtti_method]: func (*repo) BatchInsert(core.Context, string, string, datasets_entity.BatchInsertParam, string) (datasets_entity.BatchInsertResponse, error, int)；方法属于 *datasets_repo.repo @0xfdf920） |
| 源位 | /go/src/app/internal/web/repository/api_repo/datasets_repo/repo_result.go:109（DWARF decl 与 pclntab pcfile 双口径一致，行号均 109，无分歧） |
| 指令数 | 586（entry 0xd27080，排他端 0xd27d65=组表 end_excl，body 3301B=0xCE5；asm 末条 JMP@0xd27d60 长 5B 实算收口于 0xd27d65；asm 头部标签 body_end(excl)=0xd27d64 为 getMaxAddress 含端值恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=3328（=0xD00，pclntab 槽位口径 entry..next entry 0xd27d80（Crawl），含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED（candidate 亦 0）：经 `repo` 接口由 service 层间接调用，间接边不在直呼图，如实声明 |
| 出边 | 直呼 55 条（全部 symtab 解析）：runtime.convTslice 0x40fdc0 @0xd2712b、0xd276c2 / encoding/json.Marshal 0x521c60 @0xd2713a / runtime.newobject 0x412380 @0xd27158、0xd27520、0xd27613、0xd27728、0xd27746、0xd278e0、0xd27ac0 / intid.AdmQidInt 0xd1aa60 @0xd27180 / strconv.FormatInt 0x48d160 @0xd2718a、0xd271e0 / intid.RealOrgIdInt 0xd1aee0 @0xd271ac、0xd271d5 / runtime.concatstring2 0x459480 @0xd27240、0xd27260、0xd27420、0xd275c0 / runtime.memequal 0x407780 @0xd272d9、0xd27399 / runtime.concatstring3 0x459520 @0xd273f3 / strings.Replace 0x514980 @0xd27449、0xd27472 / datasets_repo.getTimeout 0xd25fe0 @0xd27493 / context.WithTimeout 0x53ea60 @0xd274a9 / httplib.NewBeegoRequestWithCtx 0xd08240 @0xd274d8 / net/textproto.CanonicalMIMEHeaderKey 0x741300 @0xd27503、0xd275f7 / runtime.mapassign_faststr 0x417e60 @0xd27560、0xd2766e / httplib.(*BeegoHTTPRequest).Body 0xd08580 @0xd276d9 / runtime.growslice 0x4556e0 @0xd277e4 / runtime.typedslicecopy 0x418c60 @0xd27840 / httplib.(*BeegoHTTPRequest).Bytes 0xd0a560 @0xd278a2 / runtime.convTstring ×4（0xd27912、0xd27960、0xd27af2、0xd27b40）/ runtime.slicebytetostring ×2（0xd27956、0xd27b36）/ log.Error 0xd1bea0 @0xd279ae、0xd27b8e / errors.Wrap 0xa57240 @0xd279cf、0xd27baf / runtime.gcWriteBarrier2 0x473cc0 ×6（0xd27588、0xd27696、0xd276f9、0xd27783、0xd27933、0xd27982）/ runtime.gcWriteBarrier1 0x473ca0 @0xd27634 / json.Unmarshal 0x51b400 @0xd27a80 / morestack_noctxt.abi0 0x471de0 @0xd27d2e。间接 5 条：CALL RCX @0xd27207（env.active.fun[0]）、@0xd278c7、0xd27aa5（err.Error()）、CALL R8 @0xd27a28、0xd27c08 与 CALL RAX @0xd27c8e（cancel 三出口显式调用） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:109
func (r *repo) BatchInsert(c Context, datasetId, documentId string, params BatchInsertParam, scene string) (BatchInsertResponse, error, int) {
    paramsJson, _ := json.Marshal(params)                // 0xd27113-0xd2712b convTslice(params，栈传参槽 [RSP+0x1e8..0x200)，24B 单 slice 字段结构) + 0xd27133 类型 0xfc7920 + 0xd2713a Marshal；err 未检验（RDI/RSI 未存）
    response := new(BatchInsertResponse)                 // 0xd27151 LEA 0xfc79a0（24B Struct）+ 0xd27158 newobject；0xd27165 Segments 置 nil
    qid := strconv.FormatInt(intid.AdmQidInt(c), 10)     // 0xd27180/0xd2718a
    org := intid.RealOrgIdInt(c)                         // 0xd271ac；0xd271b1 TEST；非零则 0xd271d5/0xd271e0 重复调用+FormatInt
    uidStr := qid; if org != 0 { uidStr = FormatInt(org,10) }
    if env.IsTest() {                                    // 0xd271f2/0xd271f9 读 env.active @0x2263160/0x2263168；0xd27207 CALL RCX；0xd27209 TEST AL
        uidStr = "test" + uidStr                         // 0xd27240 concatstring2([RSP+0xe0], "test"@0x10ea593, uidStr)——结果被消费（与 Search 的死拼接+固定字面量不同）
    }
    token := "user-" + uidStr                            // 0xd27260 concatstring2([RSP+0xc0], "user-"@0x10ef2e6, uidStr)
    switch scene {                                       // scene ptr/len=[RSP+0x238]/[RSP+0x240]（栈传参）
    case "moderation":                                   // 0xd2726d len==0xa + 0xd27273 u64 + 0xd2728a u16
        token = "<已脱敏>"         // 0xd27297 LEA 0x1114145（32B ELF 直读已核对，值按 AGENTS §12 脱敏）
    case "intent_rag_moderation":                        // 0xd272b7 len==0x15 + 0xd272d9 memequal(0x1104ad4)
        token = "<已脱敏>"         // 0xd27303 LEA 0x1114165（32B，ELF 直读已核对，值按 AGENTS §12 脱敏）
    }
    var host string
    if scene == "apikb" || scene == "" {                 // 0xd27340/0xd27346/0xd2734e + 0xd27359 前 TEST（与 Search 同构块）
        host = "http://apikb.rag.qihoo.net"              // 0xd2735e LEA 0x110baed 26B
    } else if scene == "moderation" || scene == "intent_rag_moderation" {  // 0xd2736a-0xd273b3 复判
        host = "http://moderation.rag.qihoo.net"         // 0xd273c9 LEA 0x1112a90 31B
    } else {
        host = "http://" + scene + ".rag.qihoo.net"      // 0xd273f3 concatstring3([RSP+0xa0], "http://"@0x10f3ba8, scene, ".rag.qihoo.net"@0x10fc2d9)
    }
    insertUrl := host + "/v1/datasets/{dataset_id}/documents/{document_id}/segments"
        // 0xd27420 concatstring2(nil, host, 模板 0x112f666 58B ELF 直读)
    insertUrl = strings.Replace(insertUrl, "{dataset_id}", datasetId, -1)      // 0xd27449 Replace（old=0x10fa431 12B；n=-1 全替换）
    insertUrl = strings.Replace(insertUrl, "{document_id}", documentId, -1)    // 0xd27472 Replace（old=0x10fb45f 13B）
    timeout := getTimeout("datasets_batch_insert")       // 0xd27487 LEA 0x110518e（21B ELF 直读）+ 0xd27493 CALL——固定 scene 常量，非与 scene 参数拼接（与 Search 不同）
    ctx, cancel := context.WithTimeout(context.Background(), timeout)
        // 0xd274a9 CALL；parent=backgroundCtx{itab 0x1b007b0, zerobase 0x2298dc0}；cancel 存 [RSP+0x1d0]，存活标记 [RSP+0x3f]
    req := httplib.NewBeegoRequestWithCtx(ctx, insertUrl, "POST")  // 0xd274d8（"POST" 沿用 0x10e9ef7）
    h := req.Req.Header
    h["Content-Type"] = []string{"application/json"}     // 0xd27503 Canonical(0x10f9b9d)；0xd27520 newobject([1]string 0xf4d800)；0xd27535 "application/json"@0x10fe188；0xd27560 mapassign（MIMEHeader 0x1038960）
    h["Authorization"] = []string{"Bearer " + token}     // 0xd275c0 concat("Bearer "@0x10f3cdc)；0xd275f7 Canonical("Authorization"@0x10fabe4)；0xd2766e mapassign
                                                         // 注意：无 X-Request-ID 头（与 Search 的三头不同，全函数逐查无该调用点）
    req.Body(paramsJson)                                 // 0xd276c2 convTslice + 0xd276d9 CALL Body（[]uint8 0xf293e0）
    req.Setting.Transport = net/http.DefaultTransport    // 0xd276de/0xd276e5 读全局 @0x22426d0/d8 → setting+0x58/+0x60
                                                         // 注意：无 Setting.Retries=1 写（Search 有 [+0x78]=1；本函数全函数逐查无该偏移写，Retries 保持零值=beego 默认）
    req.Setting.FilterChains = append(req.Setting.FilterChains, (&httplib_filter.PrometheusBuilder{
        Api: "/v1/datasets/search",                      // 0xd2774b-0xd2775a：Api={0x110285c（"/v1/datasets/search" 19B），0x13}——与本函数业务路径不符，ELF 直读如实记录（源码原样观察项）
        Module: "datasets_batch_insert",                 // 0xd2775d-0xd2776c：Module={0x110518e，0x15}——固定常量，不与 scene 参数拼接
    }).FilterChain)
        // 闭包 0xd27721 newobject(struct{F uintptr; R *PrometheusBuilder} 0xfd9fe0 16B)；0xd27735 [闭包]=0xd257c0（FilterChain_fm）；0xd2779b [闭包+8]=builder
        // 0xd277e4 growslice（elem 0xf84820 httplib.FilterChain）+ 0xd27840 typedslicecopy；len/cap/ptr @ setting+0x90/0x98/0x88
    res, err := req.Bytes()                              // 0xd278a2
    if err != nil {                                      // 0xd278a2 后 TEST RDI（err.tab）
        log.Error(c, "datasets batch insert api err", err.Error(), string(paramsJson))
            // 0xd278c7 CALL RCX（err.Error()）；0xd278e0 newobject([3]interface{} 0xf4f480)；elem0 gostr@0x1af4750（29B "datasets batch insert api err" ELF 直读）；0xd279ae log.Error
        return response.Segments, errors.Wrap(err, "datasets batch insert api err"), 10147
            // 0xd279cf Wrap（msg 0x110ff4b 29B）；code 0x27a3=10147 @0xd27a0f；cancel CALL R8 @0xd27a28
    }
    if err := json.Unmarshal(res, response); err != nil {    // 0xd27a80 CALL Unmarshal（iface{*BatchInsertResponse 指针类型, response}）
        log.Error(c, "unmarshal datasets batch insert response err", err.Error(), string(res))
            // 0xd27aa5 CALL RCX；0xd27ac0 newobject；elem0 gostr@0x1af4760（44B）；0xd27b8e log.Error
        return response.Segments, errors.Wrap(err, "unmarshal datasets batch insert response err"), 10148
            // 0xd27baf Wrap（msg 0x1124500 44B）；code 0x27a4=10148 @0xd27bef；cancel CALL R8 @0xd27c08
    }
    cancel()                                             // 0xd27c8e CALL RAX（成功路径显式）
    return *response, nil, 0                             // Segments 三字拷贝 + code 0 @0xd27c75；RET
}
```
- 与 Search（FUNC-0xd26100）结构同构的块：uid/token/host 三态选择、请求头装配、Prometheus filter 闭包 append、Bytes+Wrap 错误出口模式；但以下为本函数实测差异（逐函数如实，不设家族概括）：(1) IsTest 分支 uidStr="test"+uidStr 且结果被消费（Search 为死拼接+固定字面量 "2678692278"）；(2) 路径为模板+两次 strings.Replace 填 datasetId/documentId；(3) getTimeout 固定常量 "datasets_batch_insert"（Search 为 "datasets_search"+scene 拼接）；(4) 仅两个请求头（无 X-Request-ID）；(5) 无 Setting.Retries=1 写、无成功 Info 日志、无空 Segments 日志；(6) PrometheusBuilder.Api 硬编码 "/v1/datasets/search"（0x110285c，与本函数路径模板不同——ELF 直读如实记录）；(7) Module 为固定常量不拼 scene；(8) 业务码 10147/10148。
- BatchInsertParam 类型描述符 @0xfc7920（24B，Kind=25 Struct，单 slice 字段布局 ptr/len/cap）——json.Marshal 经 convTslice 装箱（结构体布局与 slice 头一致）；BatchInsertResponse @0xfc79a0（24B，单字段 Segments）。
- 返回值寄存器映射：~r0 = RAX/RBX/RCX（Segments slice，帧槽 [RSP+0x1a8/0x1b0/0x1b8]）；~r1 = RDI/RSI；~r2 = R8（0xd27a28 出口加载序列）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| params 序列化 | 0xd27113-0xd2712b convTslice（栈槽 [RSP+0x1e8..0x200)）→ 0xd27133 LEA 0xfc7920 → 0xd2713a Marshal |
| response 分配 | 0xd27151 LEA 0xfc79a0 → 0xd27158 newobject；0xd27165 置 nil |
| IsTest 分支（消费型拼接） | 0xd27207 CALL RCX；0xd27240 concat("test"@0x10ea593, uid)→RAX/RBX 直接流至 0xd27245 |
| token 三态 | 0xd27260 "user-"+uid；0xd27297 token1 0x1114145；0xd27303 token2 0x1114165 |
| host 三态 | 0xd2735e/0xd273c9/0xd273f3（同 Search 字面量坐标） |
| 模板路径+Replace | 0xd27410 LEA 0x112f666（58B）+0xd27417 len 0x3a → 0xd27420 concat；0xd27449/0xd27472 Replace（old 0x10fa431 12B/0x10fb45f 13B，n=-1） |
| 固定 timeout scene | 0xd27487 LEA 0x110518e（21B）→ 0xd27493 getTimeout |
| 两请求头 | Content-Type 0xd27560 / Authorization 0xd2766e（无 X-Request-ID 调用点） |
| Transport/无 Retries | 0xd276de-e DefaultTransport→[+0x58]；全函数无 [+0x78] 偏移写（grep 逐查） |
| builder（Api 观察项） | 0xd2774b Api={0x110285c,0x13}；0xd2775d Module={0x110518e,0x15} |
| 错误出口 | 10147：0xd27a0f+0xd27a28 cancel；10148：0xd27bef+0xd27c08 cancel；成功：0xd27c75+0xd27c8e cancel |

## 并发面（Go 专项）
- 无 goroutine 创建、无 channel、无锁调用、无 defer（无 deferproc/deferreturn；cancel 三出口显式 CALL @0xd27a28/0xd27c08/0xd27c8e）。
- panic 面：无 gopanic 构造；错误上抛。
- map 写：mapassign_faststr ×2 作用于局部 req 头，无共享态。
- 全局读（无锁）：env.active @0x2263160（0xd271f2）、net/http.DefaultTransport @0x22426d0（0xd276de）、runtime.writeBarrier @0x22995e0（写屏障分支）——只读消费，写侧不在本函数范围。
- strings.Replace ×2 纯字符串操作，无共享态。

## 未决问题
1.（非阻塞）PrometheusBuilder.Api 硬编码 "/v1/datasets/search" 与本函数业务路径不一致——二进制事实清楚（0xd2774b），源级为疑似复制粘贴（推断不落 claim）；指标归属影响属 Prometheus filter 分析范围（httplib_filter 模块），本报告不外推。
2.（非阻塞）Setting.Retries 保持 beego 默认（零值）是否为有意行为，二进制不可判定。

## 证据分级
E1 nm symtab（全部直呼目标+env.active/DefaultTransport/zerobase/writeBarrier）；E2 asm/伪代码逐坐标；E3 DB 冻结调用图（0 DETERMINED 如实声明）+ rtti 方法签名；E5 ELF 数据直读（6 个 .rodata 字面量、2 个 gostr 头、2 个类型描述符逐一核对；与 Search 的同构块差异逐项复核）。
