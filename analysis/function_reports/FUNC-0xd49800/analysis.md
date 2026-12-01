# FUNC-0xd49800 — `app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).UniSensitive`（通用敏感词文本检查主流程）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) UniSensitive(c core.Context, word string, abilityList []string, src_j string) (UniResult, error, int)`（DWARF 原型：(*repo).UniSensitive(repo *r, gin_core.Context c, string word, []string abilityList, string src_j, UniResult ~r0, error ~r1, error ~r1, int ~r2, int ~r2)；RTTI：`func (*repo) UniSensitive(core.Context, string, []string, string) (sensitive_word_repo.UniResult, error, int)`，方法属 *sensitive_word_repo.repo @0x1058d00。导出方法；返回值整体 UniResult 结构（Code+ErrMsg 等）+err+errCode） |
| 源位 | /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:352（导出日志 Golang source 行与组表一致；DWARF per_function_map 无本函数 decl 条目） |
| 指令数 | 824（entry 0xd49800，排他端 0xd4aab9，body 4793B=0x12b9；asm 头部标签 body_end(excl)=0xd4aab8 为含端值（P06-CAL 定性），排他端=标签+1，与组表 end_excl 一致） |
| 槽位口径 | function_master.function_size=4800（=0x12c0，pclntab 槽位口径 entry..next entry 0xd4aac0，含对齐填充 7B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED——导出方法跨包经 repo 接口 itab 动态派发，静态边集无收录（同批导出方法同形态，非缺失） |
| 出边 | 直呼 30 个去重目标（完整逐坐标见证据表）：duffzero 入口 0x474362（208B）@0xd4988a / intid.IsPrivateBool(0xd1a0a0) @0xd498ae / duffzero 0x4742f8（512B）@0xd498cc / config.GetCnf(0xd17160) @0xd498d5 / duffcopy 0x474580（512B）×2 @0xd498ef、@0xd4992a / intid.AppString(0xd17a20) @0xd49a34、@0xd49a60 / intid.LocationString(0xd17c60) @0xd49a85、@0xd49ad7 区 / intid.IsOpenLocationSuffixBool(0xd19fe0) @0xd49b40 区 / runtime.concatstring2(0x459480) @0xd49b6c 区 / newobject(0x412380) @0xd49bf0 区 / intid.ExternalAppString(0xd17ae0) @0xd49c0d / intid.AppNameString(0xd17ba0) @0xd49c32 / buildPassthrough(0xd48960) @0xd49c4d / buildUniSensitiveForm(0xd48ac0) @0xd49ca3 / mapassign_faststr(0x417e60)、growslice(0x4556e0)、gcWriteBarrier2(0x473cc0) 多处 / intid.RequestIdString(0xd17720) @0xd49dd6 区 / getUniSensitiveDomain(0xd47760) @0xd49f3a / concatstring2(0x459480) @0xd49e39 区 / convTstring(0x40fd20) / fmt.Sprintf(0x5001c0) @0xd49fa0 / getTimeout(0xd47520) @0xd49fc1 / context.WithTimeout(0x53ea60) @0xd49fd7 / httplib.NewBeegoRequestWithCtx(0xd08240) @0xd4a009 / net/url.Values.Encode(0x58e200) @0xd4a020 / httplib.(*BeegoHTTPRequest).Body(0xd08580) @0xd4a040 / net/textproto.CanonicalMIMEHeaderKey(0x741300) ×3 @0xd4a06b、@0xd4a160 区、@0xd4a26c 区 / httplib.(*BeegoHTTPRequest).Bytes(0xd0a560) @0xd4a4e5 / log.Error(0xd1bea0) ×3 / encoding/json.Unmarshal(0x51b400) @0xd4a6b5 / log.NewLogger(0xd1b960) @0xd4a8c6 / zap.(*SugaredLogger).Info(0xad4940) @0xd4a987 / runtime.morestack_noctxt.abi0(0x471de0) @0xd4aa6f；**间接 4 条**：0xd49cc8 CALL RDX（表单错误 err.Error itab）、0xd4a50a CALL RCX（Bytes 错误 err.Error）、0xd4a6e0 CALL RCX、0xd4a9e6 CALL RCX（cancel 函数值/错误处理共用块，与伪代码多路径渲染对应，不逐一断言行级映射）。morestack 回环 0xd4aab4→入口 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:352
func (r *repo) UniSensitive(c core.Context, word string, abilityList []string, src_j string) (UniResult, error, int) {
    var result UniResult                            // 返回值区 duffzero 208B（0x474362 实测，E5）
    isPrivate := intid.IsPrivateBool(c)             // 0xd498ae CALL 0xd1a0a0；结果存 [RSP+0x206]
    cfg, err := config.GetCnf()                     // 0xd498cc duffzero 512B + 0xd498d5 GetCnf + 0xd498ef/0xd4992a duffcopy 512B×2
    uniSensPath := "/v1/moderations/text"           // 0xd4997c LEA 0x1104358 len0x14；isPrivate=true 时 len=0/ptr=nil（0xd49988 区 CMOV）
                                                    // 即公网拼路径、内网仅用配置域名
    if err == nil {                                 // 0xd499xx：从副本读三个缺省字段（DW 名 saasKey/defaultApp/defaultLocation）
        saasKey/defaultApp/defaultLocation = cfg.<三字段>   // 出错时：saasKey=""、defaultApp="default"(0x10f3cb9 len7)、defaultLocation="default"
    }
    app := intid.AppString(c)                       // 0xd49a34/0xd49a60 双调用（Ghidra 重复渲染同一调用）；空则取 defaultApp
    location := intid.LocationString(c)             // 0xd49a85/0xd49ad7 区；空则取 defaultLocation
    if intid.IsOpenLocationSuffixBool(c) {          // 0xd49b40 区
        if src_j == "tpg_ipa_1" {                   // 0xd49b5c 区：前缀 8B 立即数 0x5f6970615f677074（LE="tpg_ipa_"）+ 末字节 '1'
            location += "_1"                        // concatstring2(location,"_1")；"_1" 2B 内联
        } else if src_j == "tpg_ipa_2" {            // 末字节 '2'
            location += "_2"                        // 与上文同构
        }
    }
    result := new(UniResult)                        // 0xd49bf0 区 newobject（类型 0x106a020 UniResult 216B，E5）
    externalId := intid.ExternalAppString(c)        // 0xd49c0d
    appName := intid.AppNameString(c)               // 0xd49c32
    passthrough := buildPassthrough(externalId, appName)          // 0xd49c4d CALL 0xd48960
    qs, err := buildUniSensitiveForm(app, location, word, abilityList, passthrough)   // 0xd49ca3 CALL 0xd48ac0
    if err != nil {                                 // 0xd49cc8 CALL RDX（err.Error①）
        log.Error(c, "marshal uni sensitive ability li…", err.Error(), word)   // gostr 消息（Ghidra 符号）
        return *result, err, 10160                  // errCode 0x27b0；cancel 未武装（WithTimeout 未调用）故无 cancel
    }
    qs["trace_id"] = [intid.RequestIdString(c)]     // 0xd49ce1 区 newobject?；0xd49d13 区 mapassign("trace_id"@0x10f5687 len8)
    addr := fmt.Sprintf("%s",                       // 0xd49fa0 CALL 0x5001c0；0xd49e39 区 concatstring2
        getUniSensitiveDomain(c, "uni_sensitive_result") + uniSensPath)   // 0xd49f3a CALL 0xd47760；scene 0x110436c len0x14
    timeout := getTimeout("uni_sensitive_result")   // 0xd49fc1 CALL 0xd47520（scene 同上 0x110436c）
    ctx, cancel := context.WithTimeout(context.Background(), timeout)      // 0xd49fd7 CALL 0x53ea60（cancel 此后武装）
    req := httplib.NewBeegoRequestWithCtx(ctx, addr, "POST")              // 0xd4a009 CALL 0xd08240
    req.Body(qs.Encode())                           // 0xd4a020 CALL 0x58e200；0xd4a040 CALL 0xd08580
    req.Header["Content-Type"] = ["application/x-www-form-urlencoded"]    // 0xd4a06b Canonical；值 0x11150c5 len0x21
    req.Header["Authorization"] = ["Bearer " + src_j]     // 0xd4a160 区 Canonical("Authorization"@0x10fabe4)；
                                                          // "Bearer " 7B 内联前缀 + param_5（src_j/saasApikey，DW 两名并存）
    req.Header["X-Aisg-Api-Key"] = [intid.AisgApiKeyString(c)]            // 0xd4a26c 区 Canonical("x-aisg-api-key"@0x10fbe09 len0xe)；
                                                          // 0xd4a232 CALL intid.AisgApiKeyString(0xd1abe0)
    req.SetTransport(http.DefaultTransport)
    req.AddFilter(PrometheusBuilder{Api: "/v1/moderations/text", Module: "sensitive_result"})
                                                    // 0xd4a36b 区闭包 0xfd9fe0/方法值 0xd257c0/Builder 0xff3100；Api=0x1104358、Module=0x10fed38
    res, err := req.Bytes()                         // 0xd4a4e5 CALL 0xd0a560
    if err != nil {                                 // 0xd4a50a CALL RCX（err.Error②）
        log.Error(c, "get uni sensitive word api err", err.Error(), word)  // gostr 消息
        cancel()
        return *result, err, 10160                  // 0x27b0
    }
    if err := json.Unmarshal(res, result); err != nil {   // 0xd4a6b5 CALL 0x51b400；err.Error③@0xd4a6e0 区
        log.Error(c, "unmarshal sensitive response err", err.Error(), word, string(res))  // 4 参
        cancel()
        return *result, err, 10161                  // 0x27b1
    }
    log.NewLogger(c).Info("uni sensitive log info", word, string(res))    // 0xd4a8c6 NewLogger；0xd4a987 zap Info(0xad4940)
    cancel()                                        // 0xd4a9e6 CALL RCX
    return *result, nil, 0                          // 成功：整个 UniResult 值返回（Code/ErrMsg 由 duffcopy 0x47468a 208B 装载），errCode=0
}
```
- 返回值语义：把 uni-sensitive 文本检查的完整 UniResult（服务端 Code/ErrMsg/Result 等）原样返回给上层（无 Suggest→PASS 判定，判定权在调用方）；errCode：表单/HTTP 错误 10160（0x27b0）、Unmarshal 错误 10161（0x27b1）、成功 0。
- 请求编排：POST `getUniSensitiveDomain(c,"uni_sensitive_result") + "/v1/moderations/text"`（内网 isPrivate=true 时不拼路径，仅域名），表单=buildUniSensitiveForm+trace_id，鉴权头 Authorization: Bearer <src_j 参数>、X-Aisg-Api-Key: <AisgApiKeyString(c)>，超时 getTimeout("uni_sensitive_result")。
- src_j 参数（DWARF 原型名 src_j；DW 未解析局部名 saasApikey——两名并存如实登记）：用于 location 后缀（"tpg_ipa_1"/"tpg_ipa_2"→"_1"/"_2"）与 Bearer 令牌。前缀立即数 0x5f6970615f677074 LE 字节序="tpg_ipa_"（E5 核实）。
- Go 专项：返回值区 208B duffzero + UniResult 装载 208B duffcopy（0x47468a 实测）；cancel 三路显式调用（表单错误路径 cancel 未武装不调）；错误路径 errCode 立即数 0x27b0/0x27b1 与 Check 同值（本函数内事实）。
- 帧大小 0x8a8 级（asm [RSP+0x8a8] 溢出槽）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 返回值区清零 | 0xd4988a CALL 0x474362（duffzero 入口实测 208B/17 指令，E5） |
| 内网判定+配置副本 | 0xd498ae IsPrivateBool；0xd498cc duffzero 512B；0xd498d5 GetCnf；0xd498ef+0xd4992a duffcopy 512B×2 |
| 路径选择 | 0xd49988 区 CMOV：公网 len=0x14 ptr=0x1104358（"/v1/moderations/text"，E5）/内网 0/nil |
| 缺省三字段 | err==nil 副本字段读 / err!=nil → "default" 0x10f3cb9 len7 |
| location 后缀 | 0xd49b5c 区 "tpg_ipa_"（0x5f6970615f677074 LE）+ '1'/'2' → "_1"/"_2" concatstring2 |
| 表单与透传 | 0xd49c4d buildPassthrough；0xd49ca3 buildUniSensitiveForm；0xd49cc8 err.Error①；errCode 0x27b0 |
| addr/timeout/ctx | 0xd49f3a getUniSensitiveDomain（scene 0x110436c "uni_sensitive_result"）；0xd49fa0 Sprintf；0xd49fc1 getTimeout；0xd49fd7 WithTimeout |
| 请求三头 | Content-Type 0x11150c5；Authorization "Bearer "+src_j（"Bearer " 内联 7B）；X-Aisg-Api-Key 0xd4a232 AisgApiKeyString + 0x10fbe09 |
| 过滤器 | 0xd4a36b 区（Api=0x1104358 常量、Module=0x10fed38） |
| 错误/成功路径 | 0xd4a4e5 Bytes；0xd4a50a err.Error②；0xd4a6b5 Unmarshal；0xd4a6e0 区③；zap 0xd4a987；cancel 0xd4a9e6；errCode 0x27b0/0x27b1/0 |
| 栈扩容检查 | 0xd49800-0xd4980c 前导；0xd4aa6f CALL 0x471de0 + 0xd4aab4 JMP 回入口 |

## 并发面（Go 专项）
- 无 goroutine/channel/锁/原子构造（824 指令逐查）。cancel 显式三路（表单错误路径在 WithTimeout 之前返回故不调 cancel——armed 标志 [RSP+0x207] 编译器检查形态）；HTTP 同步阻塞；GetCnf 每次调用重读配置（副本为局部）。

## 未决问题
1. UniResult（216B，rtype 0x106a020）字段级语义归 R04；本函数按整结构透传登记。
2. 第 4 参双名（DWARF 原型 src_j / DW 未解析局部 saasApikey）的最终命名归 R02 签名恢复复核；行为事实（tpg_ipa_1/2 后缀 + Bearer 值）已登记。
3. "marshal uni sensitive ability li…"/"get uni sensitive word api err"/"uni sensitive log info" 三条消息的 rodata 坐标未逐一直读（Ghidra gostr 符号，E2），如需 R02 可补。

## 证据分级
E1 symtab/段表（30 个去重直呼目标）；E2 asm/伪代码逐坐标；E3 DB 调用边（0 静态入边——接口派发形态）；E5 ELF 数据直读（路径常量 0x1104358/场景 0x110436c/"default" 0x10f3cb9/"tpg_ipa_" 立即数字节序核验、UniResult 类型、duffzero 208B/512B/duffcopy 512B/208B 逐指令实测、errCode 立即数）。
