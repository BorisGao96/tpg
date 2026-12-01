# FUNC-0xd4aac0 — `app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).UniSensitiveImage`（通用敏感词图片检查主流程）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) UniSensitiveImage(c core.Context, imageUrl string, abilityStage map[string]UniSensitiveAbilityStage, src_j string) (UniResult, error, int)`（DWARF 原型：(*repo).UniSensitiveImage(repo *r, gin_core.Context c, string imageUrl, map[string]...UniSensitiveAbilityStage abilityStage, string src_j, UniResult ~r0, error ~r1, error ~r1, int ~r2, int ~r2)；RTTI：`func (*repo) UniSensitiveImage(core.Context, string, map[string]sensitive_word_repo.UniSensitiveAbilityStage, string) (sensitive_word_repo.UniResult, error, int)`。导出方法） |
| 源位 | /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:423（导出日志 Golang source 行与组表一致；DWARF per_function_map 无本函数 decl 条目） |
| 指令数 | 824（entry 0xd4aac0，排他端 0xd4bd79，body 4793B=0x12b9；asm 头部标签 body_end(excl)=0xd4bd78 为含端值（P06-CAL 定性），排他端=标签+1，与组表 end_excl 一致；与 UniSensitive 同为 824 条/4793B，互为同构对但各自独立登记） |
| 槽位口径 | function_master.function_size=4800（=0x12c0，pclntab 槽位口径 entry..next entry 0xd4bd80，含对齐填充 7B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED——导出方法跨包经 repo 接口 itab 动态派发，静态边集无收录（同批导出方法同形态，非缺失） |
| 出边 | 直呼 30 个去重目标（与 UniSensitive 同构成组，差异处单列）：duffzero 0x474362（208B）@0xd4ab4a / intid.IsPrivateBool(0xd1a0a0) @0xd4ab6e / duffzero 0x4742f8（512B）@0xd4ab8c / config.GetCnf(0xd17160) @0xd4ab95 / duffcopy 0x474580（512B）×2 @0xd4abaf、@0xd4abea / intid.AppString/LocationString/IsOpenLocationSuffixBool 同构成组 / runtime.concatstring2(0x459480) / newobject(0x412380) / intid.ExternalAppString(0xd17ae0) @0xd4aecd / intid.AppNameString(0xd17ba0) @0xd4aef2 / buildPassthrough(0xd48960) @0xd4af0d / buildUniSensitiveImageForm(0xd49160) @0xd4af50 / mapassign/growslice/gcWriteBarrier2 多处 / intid.RequestIdString @0xd4b0ed 区 / getUniSensitiveDomain(0xd47760) @0xd4b1e8 / concatstring2 / convTstring / fmt.Sprintf(0x5001c0) @0xd4b24b / **strings.Replace(0x514980) @0xd4b271** / getTimeout(0xd47520) @0xd4b292 / context.WithTimeout(0x53ea60) @0xd4b2a8 区 / httplib.NewBeegoRequestWithCtx(0xd08240) @0xd4b2da 区 / net/url.Values.Encode(0x58e200) @0xd4b2ef 区 / httplib.(*BeegoHTTPRequest).Body(0xd08580) @0xd4b30b 区 / net/textproto.CanonicalMIMEHeaderKey(0x741300) ×3 / httplib.(*BeegoHTTPRequest).Bytes(0xd0a560) @0xd4b7ab / log.Error(0xd1bea0) ×3 / encoding/json.Unmarshal(0x51b400) @0xd4b975 / log.NewLogger(0xd1b960) @0xd4bb86 / zap.(*SugaredLogger).Info(0xad4940) @0xd4bc47 / runtime.morestack_noctxt.abi0(0x471de0) @0xd4bd2f；**间接 4 条**：0xd4af75 CALL RDX（表单错误 err.Error）、0xd4b7d0 CALL RCX、0xd4b9a0 CALL RCX、0xd4bca6 CALL RCX（err.Error/cancel 共用块，同 UniSensitive 形态）。morestack 回环 0xd4bd74→入口 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5；与 UniSensitive 同构，仅记差异与自有坐标）
```go
// repo_result.go:423
func (r *repo) UniSensitiveImage(c core.Context, imageUrl string,
        abilityStage map[string]UniSensitiveAbilityStage, src_j string) (UniResult, error, int) {
    // 同构段（与 UniSensitive 逐段对应，坐标见证据表）：返回值区 duffzero 208B；IsPrivateBool；
    // GetCnf+512B 副本×2；缺省 saasKey/defaultApp/defaultLocation；app/location 缺省回退；
    // IsOpenLocationSuffixBool + src_j=="tpg_ipa_1"/"tpg_ipa_2" → location+"_1"/"_2"；
    // result := new(UniResult)；externalId/appName → buildPassthrough。
    qs, err := buildUniSensitiveImageForm(app, location, imageUrl, abilityStage, passthrough)
                                                    // 差异①：0xd4af50 CALL buildUniSensitiveImageForm(0xd49160)
                                                    // （content=imageUrl、ability_stage=Marshal(map)，见该函数报告）
    if err != nil {                                 // 0xd4af75 CALL RDX（err.Error①）
        log.Error(c, "marshal uni sensitive ability …", err.Error(), imageUrl)
        return *result, err, 10160                  // 0x27b0；cancel 未武装
    }
    qs["trace_id"] = [intid.RequestIdString(c)]
    path := "/v1/moderations/image"                 // 差异②：0xd4abf6-0xd4ac1d CMOV——公网 len=0x15=21 ptr=0x1105515（E5 直读 21B）、
                                                    // 内网 len=0/ptr=nil（与 UniSensitive 的 0x14/0x1104358 不同）
    addr := fmt.Sprintf("%s", getUniSensitiveDomain(c, "uni_sensitive_result") + path)
                                                    // 0xd4b1e8 CALL 0xd47760（scene 0x110436c 同 UniSensitive）；0xd4b24b Sprintf
    addr = strings.Replace(addr, "/text", "/image", -1)
                                                    // 差异③：0xd4b271 CALL strings.Replace(0x514980)；old="/text"(0x10ef57f 5B)、
                                                    // new="/image"(0x10f2dbe 6B)、n=-1（E5 直读两串）——对公网路径为文本无操作，
                                                    // 仅当配置域名串内含 "/text" 时才产生改写；机制如实登记
    timeout := getTimeout("uni_sensitive_result")   // 0xd4b292 CALL 0xd47520（scene 同 0x110436c）
    ctx, cancel := context.WithTimeout(context.Background(), timeout)
    req := httplib.NewBeegoRequestWithCtx(ctx, addr, "POST")
    req.Body(qs.Encode())
    req.Header["Content-Type"] = ["application/x-www-form-urlencoded"]
    req.Header["Authorization"] = ["Bearer " + src_j]
    req.Header["X-Aisg-Api-Key"] = [intid.AisgApiKeyString(c)]
    req.SetTransport(http.DefaultTransport)
    req.AddFilter(PrometheusBuilder{Api: "/v1/moderations/text", Module: "sensitive_result"})
                                                    // 差异④（事实登记）：过滤器 Api 标签仍为 "/v1/moderations/text"
                                                    // （0xd4b663 LEA 0x1104358；Ghidra (paVar7->Api).len=0x14）——非 image 常量
    res, err := req.Bytes()                         // 0xd4b7ab CALL 0xd0a560
    if err != nil {                                 // 0xd4b7d0 CALL RCX（err.Error②）
        log.Error(c, "get uni sensitive word api err", err.Error(), imageUrl)
        cancel(); return *result, err, 10160        // 0x27b0
    }
    if err := json.Unmarshal(res, result); err != nil {   // 0xd4b975 CALL 0x51b400；③@0xd4b9a0 区
        log.Error(c, "unmarshal sensitive response err", err.Error(), imageUrl, string(res))
        cancel(); return *result, err, 10161        // 0x27b1
    }
    log.NewLogger(c).Info("uni sensitive log info", imageUrl, string(res))   // 0xd4bb86/0xd4bc47
    cancel()                                        // 0xd4bca6 CALL RCX
    return *result, nil, 0
}
```
- 与 UniSensitive 的差异全集（本函数内核实）：①表单构造器为 buildUniSensitiveImageForm（map[string]UniSensitiveAbilityStage→ability_stage）；②公网路径常量 "/v1/moderations/image"（0x1105515，21B）；③addr 经 strings.Replace("/text"→"/image", -1) 后处理；④Prometheus 过滤器 Api 标签为 "/v1/moderations/text"（与请求路径不一致，事实登记）；其余编排（鉴权头、超时、错误码 10160/10161、UniResult 透传、zap 日志）逐段同构。
- src_j 参数与 Bearer/location 后缀行为同 UniSensitive（"tpg_ipa_1"/"tpg_ipa_2" 立即数同值）。
- 帧大小 0x8a8 级（asm [RSP+0x8a8] 溢出槽同构）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 返回值区清零 | 0xd4ab4a CALL 0x474362（208B 实测，E5） |
| 内网判定+配置副本 | 0xd4ab6e/0xd4ab8c/0xd4ab95/0xd4abaf+0xd4abea |
| image 路径选择 | 0xd4abf6 `MOV ECX,0x15`/0xd4abfb `MOV EDX,0x0`/0xd4ac00 `CMOVNZ`；0xd4ac0c `LEA RSI,[0x1105515]`（21B，E5）/0xd4ac13+0xd4ac19 CMOVNZ nil |
| 表单构造 | 0xd4af0d buildPassthrough；0xd4af50 buildUniSensitiveImageForm；0xd4af75 err.Error① |
| addr 与 Replace | 0xd4b1e8 getUniSensitiveDomain；0xd4b24b Sprintf；0xd4b251 `LEA RCX,[0x10ef57f]`（"/text" 5B）；0xd4b25d `LEA RSI,[0x10f2dbe]`（"/image" 6B）；0xd4b271 CALL 0x514980（Replace） |
| 过滤器 Api 标签 | 0xd4b663 `LEA RCX,[0x1104358]`（"/v1/moderations/text"——image 流程仍用 text 标签，事实登记） |
| 错误/成功路径 | 0xd4b7ab Bytes；0xd4b7d0②；0xd4b975 Unmarshal；0xd4b9a0 区③；zap 0xd4bc47；cancel 0xd4bca6；errCode 0x27b0/0x27b1/0 |
| 栈扩容检查 | 0xd4aac0-0xd4aacc 前导；0xd4bd2f CALL 0x471de0 + 0xd4bd74 JMP 回入口 |

## 并发面（Go 专项）
- 同 UniSensitive：无 goroutine/channel/锁/原子构造（824 指令逐查）；cancel 三路显式（表单错误路径不调）；HTTP 同步阻塞。

## 未决问题
1. 过滤器 Api 标签 "/v1/moderations/text" 与 image 请求路径不一致是否为源码笔误不可从二进制判定，事实登记（监控指标维度差异归 httplib_filter 包分析）。
2. strings.Replace 的实际改写条件（配置域名含 "/text" 时）属行为复核点，静态登记机制。
3. UniResult 字段级语义、第 4 参双名问题同 UniSensitive 报告（各自独立登记）。

## 证据分级
E1 symtab/段表（30 个去重直呼目标，含 strings.Replace）；E2 asm/伪代码逐坐标；E3 DB 调用边（0 静态入边——接口派发形态）；E5 ELF 数据直读（"/v1/moderations/image" 0x1105515 21B、"/text" 0x10ef57f 5B、"/image" 0x10f2dbe 6B、"/v1/moderations/text" 0x1104358 20B、场景/缺省/Bearer 同 UniSensitive 已读坐标、duffzero 208B/512B 实测）。
