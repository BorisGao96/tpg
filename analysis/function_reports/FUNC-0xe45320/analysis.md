// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkApikeyLimit
// function_id: FUNC-0xe45320
# FUNC-0xe45320 — `middleware.(*middleware).checkApikeyLimit`（chat 路径限流核心检查）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkApikeyLimit(c core.Context) (httpCode int, errCode int, reason string)` |
| 源位 | middle_freq_limit.go:89（DWARF） |
| 指令数 | 871（entry 0xe45320，body_end(excl) 0xe4666d，body 4941B；master pclntab 槽位 4960B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | FreqLimit.func1（FUNC-0xe443a0 @0xe44408，B2） |

## 语义（伪源码重建，逐坐标见下表；反编译伪代码可用，三方一致 E5）
```go
func (m *middleware) checkApikeyLimit(c core.Context) (int, int, string) {
    req := c.Request()                                     // fun[37]@itab+0x140
    var body []byte
    if req.Body != nil {                                  // [req+0x40]（Body.itab）nil 判
        body, _ = io.ReadAll(io.Reader(req.Body))          // convI2I(*io.Reader @0xfa5aa0)
    }
    p1 := &chat_service.CompletionsParam{}               // 31 字段结构 @0x10c59e0（本批解码）
    json.Unmarshal(body, p1)                               // 错误忽略
    p1.Messages = trimMessagesImgBase64(p1.Messages)
    c.Set("http_req", string(json.Marshal(p1)))            // fun[43]@itab+0x170
    req.Body = io.NopCloser(bytes.NewBuffer(body))         // assertI2I2(io.WriterTo) 二态 nopCloser(.WriterTo)
    p2 := &chat_service.CompletionsParam{}
    if err := c.ShouldBindJSON(p2); err != nil {          // fun[50]@itab+0x1a8
        log.Error(c, err.Error(), c.Mid())                 // fun[27]@itab+0xf0；log.Error(ctx, ...any) 变长 2 参
        return 400, 1001, "请检查参数类型和必传参数"
    }
    req.Body = io.NopCloser(bytes.NewBuffer(json.Marshal(p2)))  // 规范化 JSON 回写请求体
    if v, _ := m.cache.Get(c, "license_status"); v != "1" {       // cache.Repo fun[6]@itab+0x48
        return 403, 1002, "license失效"
    }
    c.Set("model", p2.Model); c.Set("app", p2.App)
    meta := resolveAppMetadata(m.cache /*appInfoGetter*/, p2.App)   // → FUNC-0xe44160
    c.Set("app", meta.app)
    if meta.externalApp != "" { c.Set("external_app", meta.externalApp) }
    if meta.appName != "" { c.Set("app_name", meta.appName) }
    c.Set("location", p2.Location)
    apiKey := intid.ApiKeyString(c)
    keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey)   // admManageApi.Repo fun[0]；结构体栈返回
    if err != nil { return 500, errCode, codeText[errCode] }
    cnf := config.GetCnf()
    freqNew := false
    if err == nil { freqNew = cnf.ModuleSkipConfig["freq_limit_new"] } // 【R5X 勘误（S-20261211-008）】初稿 MapStrBool 字段名误记——map 型 0xf8c4a0
                                                                       // 为 map[string]bool 共享型；asm 定窗：map 头 [RSP+0x680]-copy 基 0x5d0=0xb0
                                                                       // =offset176=configs.ConfigExtCnfFile.ModuleSkipConfig（0xe45cc4 mapaccess1_faststr，
                                                                       // 键 14B@0x10fbd6f；GetCnf err 分支 XOR EDX,EDX=false @0xe45ca0/0xe45ca5）
    rpm, tpm := 100, 120000                                          // 覆盖缺省值
    for _, it := range keyInfo.Data.RateLimit {                      // 【R5X 勘误（S-20261211-008）】初稿「cnf.模型覆盖表」来源误记——
        if it.Model == p2.Model { rpm, tpm = it.Rpm, it.Tpm }        // 覆盖表真实来源=GetKeyInfo 栈返回 KeyInfoResponse.Data.RateLimit
    }                                                                // （asm [RSP+0x4f0] 全函数唯一写面=0xe45c03 duffcopy 128B；元素 32B Model/Rpm/Tpm
                                                                     //  与已交付 KeyInfoRateLimit 字段表逐项吻合）
    _ = strconv.FormatInt(intid.RealOrgIdInt(c), 10)
    xff := req.Header.Get("X-Forwarded-For")                        // textproto MIMEHeader.Get（Header@req+0x38）
    fr, err2 := m.freqLimitInfoApi.GetFreqInfo(c, FreqInfoParam{p2.Model, xff, user, apiKey2})
    key := strconv.FormatInt(intid.RealOrgIdInt(c), 10)             // 默认限流键
    reqMsg, tokMsg := "请求次数超出分钟限制", "请求token数超出分钟限制"
    reqLimit, tokLimit := 30, 32                                    // 默认窗口限值
    if err2 == nil && fr.Data != nil {
        key = strings.Join([]string{intid.OrgId(c), xff, "|", user, "|", apiKey3}, "")  // concatstrings 6 元素
        rpm, tpm = fr.Data.RPM, fr.Data.TPM
        ruleName, ruleId = fr.Data.FrequencyName, fr.Data.ID
        if fr.Data.文案字段 != "" { reqMsg = tokMsg = fr.Data.文案字段; 限值覆盖 }
    }
    c.Set("freq_limit_rule", ruleName); c.Set("freq_limit_rule_id", ruleId)
    promptTokens := m.getPromptTokens(c, p2.Model, p2.Messages, p2.Functions)  // → FUNC-0xe64460
    budget := 0
    if 360GPT 前缀/含 { budget = 1024 } else if len(p2.Model) < 3 { } else if "gpt" 前缀 { budget = 4000 }
    if p2.MaxTokens != nil { budget = *p2.MaxTokens }
    n := 1; if p2.N != nil { n = *p2.N }
    logger := log.NewLogger(c)
    budget *= n; budget += promptTokens
    flagKey := p2.Model + "_" + key + "_flag"
    logger.log(fmt.Sprintf("freq limit check start key:%s", flagKey))          // zap SugaredLogger
    if freqNew { return 200, 0, "" }                                          // freq_limit_new 开关直通
    return m.freqLimitFunc(c, key, p2.Model, budget, rpm, tpm, reqMsg, reqLimit, tokMsg, tokLimit)
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Body nil 判 | 0xe45360/0xe45388 `CALL RDX`（fun[37]）；0xe45362 `CMP [RAX+0x40],0` |
| ReadAll | 0xe4539a `LEA RAX,[0xfa5aa0]`+0xe453a1 convI2I；0xe453ae io.ReadAll(0x481b20) |
| 参数结构 | 0xe453cb `LEA RAX,[0x10c59e0]` newobject；0xe45401 json.Unmarshal(0x51b400) |
| http_req Set | 0xe4546f Marshal(0x521c60)；0xe45485 convTstring；0xe454b7 `CALL RDX`（fun[43]@+0x170，键 8B@0x10f563f "http_req"） |
| Body 重置 | 0xe45540 assertI2I2(io.WriterTo)；0xe455da/0xe455f7 写 [req+0x40]/[req+0x48]（nopCloser 二态 0xe4554a/0xe4558f） |
| 二次绑定失败 | 0xe45633 ShouldBindJSON（fun[50]@+0x1a8）；0xe45645 err.Error()；0xe4566e Mid（fun[27]@+0xf0）；0xe45738 log.Error(0xd1bea0, 变长 2 参)；0xe4573d 返回 (0x190,0x3e9,0x24@0x11199dc) |
| 规范化回写 | 0xe4575c-0xe458c5 Marshal+Buffer+NopCloser 回写 Body |
| license 门 | 0xe458e9 cache fun[6]@+0x48 Get（键 14B@0x10fbd61 "license_status"）；0xe458eb `CMP RBX,1`+0xe458f1 `CMP byte[RAX],'1'`；0xe458f6 返回 (0x193,0x3ea,0xd@0x10faec9) |
| 元数据 Sets | 0xe45956 model(5B@0x10eeec2)；0xe459a0 app(3B@0x10e9940)；0xe45a40 app；0xe45a89 external_app(12B@0x10f9d59)；0xe45ad2 app_name(8B@0x10f5647)；0xe45b1c location(8B@0x10f545f) |
| GetKeyInfo | 0xe45b2e ApiKeyString(0xd1ab20)；0xe45b93-0xe45ba3 `[m+0x18]`→`[itab+0x18]`=fun[0]；0xe45bc0 `CALL R10`；栈返回 duffcopy 0xe45bea/0xe45c2a；0xe45c33 `TEST RAX`（err.tab）；0xe45d02-0xe45d39 (0x1f4, errCode, codeText[errCode]) |
| 配置与开关 | 0xe45c57 GetCnf(0xd17160)；0xe45cc4 mapaccess1_faststr（map[string]bool @0xf8c4a0，键 14B@0x10fbd6f "freq_limit_new"）→ [RSP+0x207] |
| 模型覆盖循环 | 0xe45cf5 ECX=0x1d4c0(120000)/0xe45cfa EBX=0x64(100)；0xe45d41-0xe45e13 步长 0x20 memequal |
| XFF | 0xe45e60 fun[37]→0xe45e62 `[RAX+0x38]`（Header）；0xe45e72 textproto.Get（键 15B@0x10fcde3 "X-Forwarded-For"） |
| GetFreqInfo | 0xe45f37 `MOV R8,[RDI+0xc8]`（m.freqLimitInfoApi）+0xe45f45 `[R8+0x18]`=fun[0]；0xe45f8c `CALL R8`（64B 参数结构 [RSP+0x420..0x458]） |
| 限流键 | 0xe461ea concatstrings(0x459240, n=6)：[OrgId@0xd1ae20, xff, "\|"@0x1aede20, *p2.User(0xe0 解引用 0xe45b3b-0xe45b4e), "\|", ApiKeyString] |
| 默认限值/文案 | 0xe46025/0xe4602b 与 0xe46074/0xe4607a R13D=0x1e(30)/R12D=0x20(32)；文案 0x1110dc1/0x1113965；Data!=nil 覆盖 CMOV 0xe461ef-0xe4623f |
| 规则 Sets | 0xe462cb freq_limit_rule(15B@0x10fcdf2)；0xe46312 freq_limit_rule_id(18B@0x1100a11) |
| token 预算 | 0xe46361 getPromptTokens(0xe64460)；0xe4636e-0xe4641b 360GPT(6B@0x10f2506)/360gpt(Index@0x515200)/gpt(3B@0x10e9943)→0x400/4000/0；0xe4641d-0xe46429 MaxTokens(@0xa0)；0xe46434-0xe4644f N(@0x88)；0xe46484 IMUL |
| 直通/委托 | 0xe4658f `MOVZX CL,[RSP+0x207]`+0xe46599 JZ→0xe4659b 返回 (0xc8,0,0)；0xe46637 freqLimitFunc(0xe46680)：RDI/RSI=key, R8/R9=Model, R10=预算, R11=rpm, 栈 [RSP..+0x20]=tpm/reqMsg/reqLimit/tokMsg/tokLimit |
| 日志 | 0xe46467 NewLogger(0xd1b960)；0xe464d6 concatstring4(0x4595e0,"_"@0x1af0ef8,"_flag"5B@0x10eeec7)；0xe46518 Sprintf(0x5001c0, 29B@0x110f5e4)；0xe4658a zap.log(0xad58c0) |

## 未决问题（置信声明）
1. `freqLimitFunc`（FUNC-0xe46680，body 2072B）内部算法未在本批范围——调用契约（11 参布局）已逐寄存器记录；其分析留 B3+ 前缀族后续子批。
2. GetFreqInfo 返回结构 `freq_limit_info_entity.GetFreqInfoResponse/FrequencyData`（RPM/TPM/FrequencyName/ID/文案字段）字段名由 Ghidra DWARF 重建，`[Data+0x28]` 非零时限值覆盖语义置信 B。
3. 【已闭合（R5X 定窗，S-20261211-009；初稿 cnf/ConfigExtCnfFile 来源结论撤销）】步长 0x20 {Model string, Rpm, Tpm int} 覆盖表真实来源=GetKeyInfo 栈返回 KeyInfoResponse.Data.RateLimit（asm 定窗：[RSP+0x4f0] 全函数唯一写面=0xe45c03 duffcopy 128B；元素 32B 与已交付 adm_manage_api_entity.KeyInfoRateLimit 字段表逐项吻合）——非 cnf/ConfigExtCnfFile 字段（Ghidra 局部名「cnf 模型覆盖表」为误导性命名）；R06 实现（middleware_handlers.go 0225 v2）已按本结论落码。置信 A（E2 asm 定窗+E5 字段表双证）。
4. `codeText` 全表内容属 MOD-012 code 包（B1 未决延续；本批只记录访问序列 @0x2262398）。

## 证据分级
E1 运行时类型/接口元数据（CompletionsParam 31 字段、middleware 14 字段、cache.Repo 23 方法、admManageApi 8 方法、freqLimitInfoApi 3 方法、Context 槽位 2/27/37/43/50）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 asm+反编译+元数据三方一致。

> 【勘误总注（R5X 复核，S-20261211-008）】本报告伪代码两处来源描述已同步 R06 实现（B42 三次整改 dd2d28f/76b7340）：
> ①freq_limit_new 开关真实读取面=cnf.ModuleSkipConfig（非 MapStrBool——该名系伪代码字段名误记，map 型 0xf8c4a0 为共享型）；
> ②RPM/TPM 覆盖表真实来源=keyInfo.Data.RateLimit（非 cnf 配置字段——「模型覆盖表」为语义化误记）。证据坐标见上两处行内勘误；
> 报告第 90 行「配置与开关」坐标（0xe45cc4/0xf8c4a0/键 14B）仍准确，仅字段归属结论修正。
