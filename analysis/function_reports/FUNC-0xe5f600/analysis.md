// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkParam
// function_id: FUNC-0xe5f600
# FUNC-0xe5f600 — `middleware.(*middleware).checkParam`（参数校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkParam(c core.Context) (httpCode int, errCode int, reason string)` |
| 源位 | middle_param_validate.go:90（DWARF） |
| 指令数 | 1026（entry 0xe5f600，body_end(excl) 0xe60bcc，body 5580B；master pclntab 槽位 5600B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | ParamValidate.func1（FUNC-0xe5ed00，B2；放行判定 httpCode==200） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) checkParam(c core.Context) (int, int, string) {
    req := c.Request(); var body []byte                        // fun[37]@+0x140（0xe5f647/0xe5f66f）
    if req.Body != nil { body, _ = io.ReadAll(io.Reader(req.Body)) }   // 0xe5f695 ReadAll
    req.Body = io.NopCloser(bytes.NewBuffer(body))
    p := &chat_service.CompletionsParam{}
    if err := c.ShouldBindJSON(p); err != nil {               // 0xe5f6c9
        log.Error(c, err.Error(), c.Mid())                     // 0xe5f832/0xe5f844/0xe5f937
        return 400, 1001, "请检查参数类型和必传参数"
    }
    req.Body = io.NopCloser(bytes.NewBuffer(body))             // 原始体二次还原
    apiKey := intid.ApiKeyString(c)                            // 0xe5fa99
    keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey)   // fun[0]（0xe5fadb [RCX+0x18]）；call 0xe5fb00
    if err != nil { return 500, errCode, codeText[errCode] }
    if p.ContentFilter != nil && *p.ContentFilter == false {
        log.Error(c, "check param part param not allow", "content_filter")
        return 400, 1001, "非法参数content_filter"              // 26B（0xe5fbfa MOV EDI,0x1a）
    }
    allowed := false
    for _, am := range keyInfo.模型白名单 {
        if p.Model == am || intid.RequestModelString(c) == am { allowed = true; break }   // memequal 0xe5fca5；RequestModelString 0xe5fd00
    }
    if !allowed {
        log.Error(c, "check param model not allow:", p.Model)
        return 400, 1001, "model参数对应模型未授权"             // 32B@0x11139c5
    }
    bad, reason, errCode2, err2 := m.checkParamRange(c, p.Model, ...)   // 0xe5fdd1 → 0xe64ce0（duffcopy 0xe5fdb0/0xe6002a 参数副本）
    if err2 != nil { return 500, errCode2, codeText[errCode2] }
    if bad {
        log.Error(c, "check param range not allow", reason)
        return 400, 1001, reason                                // 动态 reason；另有一 12B"非法参数"返回（0xe6020e MOV EDI,0xc）
    }
    promptTokens := intid.PromptTokensInt(c)                    // 0xe5ff3a
    var totalLimit, promptLimit int
    if 360GPT 前缀/含 {                                         // 0xe5ff9x-0xe6003x（Index 0xe5ff90）
        mc, err3, errCode3 := m.admManageApi.GetModelConfig(c, p.Model)
        if err3 != nil { return 500, errCode3, codeText[errCode3] }
        totalLimit, promptLimit = mc.总额, mc.额                // ModelConfigData 栈返回（duffcopy）
    } else {
        cnf := config.GetCnf()                                  // 0xe60193
        totalMap := cnf.OpenaiModelConfig["total_tokens"]; promptMap := cnf.OpenaiModelConfig["prompt_tokens"]  // 0xe60213 mapaccess1_faststr（map[string]map[string]int @0xf8c500）
        promptLimit = promptMap[p.Model]; if promptLimit < 1 { promptLimit = 1024 }
        totalLimit = totalMap[p.Model]; if totalLimit < 1 { totalLimit = 2048 }
    }
    maxTokens := totalLimit - promptTokens
    if p.MaxTokens != nil { maxTokens = *p.MaxTokens }
    n := 1; if p.N != nil { n = *p.N }
    if promptLimit < promptTokens && 360GPT {
        return 400, 1001, "messages参数过长，消耗token长度需低于" + strconv.Itoa(promptLimit)
    }
    if orgTok := intid.PromptOrgTokensInt(c); promptLimit < orgTok {
        log.NewLogger(c).log("tokenizer update affect", orgTok)  // 0xe60451/0xe60479/0xe60514（convT64 装箱 0xe604cb）
    }
    if totalLimit < promptTokens + maxTokens || maxTokens < 1 {
        if 360GPT { return 400, 1001, "messages参数过长或max_tokens参数值过大，两者消耗token长度和需低于" + strconv.Itoa(totalLimit) }
    }
    if orgTok2 := intid.PromptOrgTokensInt(c); totalLimit < maxTokens + orgTok2 {
        log.NewLogger(c).log("tokenizer update affect", orgTok2)
    }
    vip := map[string]bool{"3429579045": true, ..., "3429579053": true}   // makemap 0xe60708（hint 9）+ mapassign_faststr 0xe6072b ×9（QID@0x10f7c78）
    if p.User != nil && vip[*p.User] { c.Set("is_vip_qid", true) }   // mapaccess2_faststr 0xe60880
    c.Set("default_max_tokens", maxTokens); c.Set("completions_param_n", n)   // convT64 装箱
    req.Body = io.NopCloser(bytes.NewBuffer(json.Marshal(p)))   // 0xe60953 Marshal→规范化回写
    return 200, 0, ""                                           // 0xe60a9d
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定失败 | 0xe5f6c9 ShouldBindJSON；0xe5f937 log.Error；返回 (0x190,0x3e9,0x24@0x11199dc) |
| content_filter 门 | `!= nil && == false`（伪代码 439-455 行区段对应形态）；0xe5fbfa `MOV EDI,0x1a`（26B@0x110b195） |
| 白名单循环 | memequal 0xe5fca5；RequestModelString 0xe5fd00；model 未授权返回 32B@0x11139c5 |
| checkParamRange | 0xe5fdd1 `CALL 0xe64ce0`；参数副本 duffcopy 0xe5fdb0/0xe6002a；err→500 路径；bad→动态 reason；12B"非法参数"返回 0xe6020e |
| token 预算 | 0xe5ff3a PromptTokensInt；0xe5ff90 strings.Index(360gpt)；360GPT→GetModelConfig（间接 fun[1]，栈返回 duffcopy）；GetCnf 0xe60193；mapaccess1_faststr 0xe60213（"total_tokens" 12B/"prompt_tokens" 13B）→默认 0x400/0x800 |
| 超限文案构建 | 0xe60409 FormatInt ×2 + 0xe60422 concatstring2 ×2（前缀 49B@0x11289fa / 86B@0x1137d7e） |
| tokenizer 观测 | 0xe60451 PromptOrgTokensInt+0xe60479 NewLogger+0xe60514 zap（"tokenizer update affect"，convT64 0xe604cb） |
| VIP QID | 0xe60708 makemap(map[string]bool @0xf8c4a0, hint 9)；0xe6072b mapassign_faststr ×9；0xe60880 mapaccess2_faststr；Set("is_vip_qid") bool 装箱 |
| 上下文 Sets | default_max_tokens(18B)/completions_param_n(19B) convT64 装箱（fun[43]@+0x170） |
| 规范化回写 | 0xe60953 Marshal→Buffer→NopCloser→[req+0x40/0x48]；返回 (0xc8,0,0) 0xe60a9d |

## 未决问题（置信声明）
1. `checkParamRange`（FUNC-0xe64ce0，下批依赖）内部范围规则未展开（frequency_penalty/repetition_penalty/max_tokens/top_k 等文案已在本函数 rodata 出现，属其动态 reason 集）。
2. GetModelConfig 返回 `adm_manage_api_entity.ModelConfigData` 字段命名（Ghidra 局部名置信 B）。
3. cnf.OpenaiModelConfig（map[string]map[string]int @0xf8c500）外层键 "total_tokens"/"prompt_tokens" 已证；内层结构即 map[string]int。
4. 12B"非法参数"（0xe6020e）与 26B"非法参数content_filter"（0xe5fbfa）两条返回的分支归属已按坐标注明。

## 证据分级
E1 类型/接口（CompletionsParam、GetKeyInfo/GetModelConfig 接口表、map 类型）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
