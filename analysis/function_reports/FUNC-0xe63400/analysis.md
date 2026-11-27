// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkParamForEvaluate
// function_id: FUNC-0xe63400
# FUNC-0xe63400 — `middleware.(*middleware).checkParamForEvaluate`（Evaluate 校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkParamForEvaluate(c core.Context) (httpCode int, errCode int, reason string)` —— RAX=m、(RBX,RCX)=c（B10 闭包调用约定一致） |
| 源位 | middle_param_validate.go:438（DWARF=pclntab 一致） |
| 指令数 | 794（entry 0xe63400，body_end(excl) 0xe6445d，body 4189B；master pclntab 槽位 4192B 含对齐填充；asm 头部 body_end 0xe6445c 含端误导值弃采） |
| 调用方 | ParamValidateForEvaluate.func1（FUNC-0xe5f3e0 @0xe5f417，DB 唯一入边；B10 已钉扎） |
| 返回 | (httpCode, errCode, reason(RCX,RDI))；放行 =(0xc8, 0, "") @0xe6421c-0xe64230 |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) checkParamForEvaluate(c core.Context) (int, int, string) {
    req := c.Request()                                        // fun[37]@itab+0x140 @0xe63435
    var body []byte
    if req.Body != nil {                                      // [req+0x40] Body.itab 判 @0xe63442
        b, _ := io.ReadAll(io.Reader(req.Body))               // convI2I(io.Reader 型 0xfa5aa0)@0xe6347a + io.ReadAll 0x481b20 @0xe6348e
    }
    req.Body = <nopCloser 二态重装>(bytes.Buffer 0x100a7e0 包装 body) // assertI2I2(io.WriterTo 0xfa5fa0, itab(io.Reader,*bytes.Buffer)=0x1af6aa0)@0xe6352f
                                                              // → nopCloserWriterTo(0x1009ee0/itab 0x1afb398) 或 nopCloser(0xffca80/itab 0x1afb3c0)；写 [req+0x40]/[req+0x48] @0xe635c1-0xe635e6
    p := &chat_service.CompletionsEvaluateParam{}             // newobject 0x10b6720 @0xe635ea（0xd0=208B，20 字段）
    if err := c.ShouldBindJSON(p); err != nil {               // fun[50]@itab+0x1a8 @0xe6361f（eface{0xf157e0=*p, p}）
        log.Error(c, err.Error(), c.Mid())                    // err.Error itab+0x18 @0xe63634；Mid fun[27]@itab+0xf0 @0xe6365d；[2]iface 0xf4c320{型 0xf3a4c0}=convTstring ×2；log.Error 0xd1bea0 @0xe63727
        return 400, 1001, "请检查参数类型和必传参数"           // 36B@0x11199dc @0xe6372c
    }
    req.Body = <同型二态重装>(原始 body 字节)                  // 第二次 Buffer+assert+NopCloser @0xe6374b-0xe63877
    p.Model = "360GPT_S2_V9"                                  // 强制覆盖 [p+0x00]=0x10f9d89、[p+0x08]=0xc @0xe63878-0xe638a3（评测端点固定模型）
    apiKey := intid.ApiKeyString(c)                           // 0xd1ab20 @0xe638b6
    keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // [m+0x18]→[itab+0x18]=fun[0] 间接 @0xe638f3-0xe63920；128B 栈返回 duffzero/duffcopy
    if err != nil {                                           // TEST RAX @0xe63993
        return 500, errCode, codeText[errCode]                // codeText map[int]string 全局 0x2262398 @0xe63ac1-0xe63acf；返回 @0xe63adb-0xe63af0（errCode@[RSP+0xf8]）
    }
    if p.ContentFilter != nil {                               // [p+0xc0] @0xe639a4
        log.Error(c, "check param part param not allow:", "content_filter")  // 静态 *string 0x1af1a10('check param part param not allow:')/0x1af1a20('content_filter') @0xe63a4a-0xe63a95
        return 400, 1001, "非法参数content_filter"             // 26B@0x110b195 @0xe63a9a
    }
    if p.ContentFilterAzure != nil {                          // [p+0xc8] @0xe639b2
        log.Error(c, "check param part param not allow:", "content_filter_azure")  // 0x1af1ac0 @0xe639db-0xe63a26
        return 400, 1001, "非法参数content_filter_azure"       // 32B@0x11139e5 @0xe63a2b
    }
    if !contains(keyInfo.授权模型列表, p.Model) {              // 元素步长 0x20、元素+0x00 串与 Model memequal @0xe63af8-0xe63b5e；列表 (ptr,count)=[RSP+0x248]/[RSP+0x250]
        log.Error(c, "check param model not allow:", p.Model) // 0x1af1a30 + convTstring(Model) @0xe64381-0xe64411
        return 400, 1001, "model参数对应模型未授权"             // 32B@0x11139c5 @0xe64416
    }
    if out, reason := checkParamRangeForEvaluate(*p); out {    // duffcopy 0x47468a 展参 @0xe63b8a + CALL 0xe659e0 @0xe63b93；TEST AL @0xe63ba0
        log.Error(c, "check param range not allow:")           // 1 参 [1]iface{0xf3a4c0, 0x1af1ab0} @0xe6431c-0xe64358
        return 400, 1001, reason                              // reason 经 [RSP+0x148]/[RSP+0xd8] 保存回填 @0xe64367-0xe6436f
    }
    promptTokens := intid.PromptTokensInt(c)                   // 0xd1a520 @0xe63bb8
    budget, ctxLimit := 4000, 2048                             // 非 360 非 gpt 缺省 @0xe63d5f
    if is360(p.Model) { budget, ctxLimit = 4096-promptTokens, 4096 }       // @0xe63d15-0xe63d27（NEG 惯例）
    if strings.HasPrefix(p.Model,"gpt") { limit := gptMap[p.Model]; budget, ctxLimit = limit-promptTokens, limit } // @0xe63d2c-0xe63ea3（4 键字面量表）
    if p.MaxTokens != nil { budget = *p.MaxTokens }            // [p+0x78] 覆盖 @0xe63ebb-0xe63ec5
    if is360(p.Model) && promptTokens > 1024 {                 // CMP @0xe63f40
        return 400, 1001, "messages参数过长，消耗token长度需低于" + itoa(1024)  // 49B 前缀@0x11289fa + FormatInt @0xe63f45-0xe63f63
    }
    if promptTokens + budget > ctxLimit {
        return 400, 1001, "messages参数过长或max_tokens参数值过大，两者消耗token长度和需低于" + itoa(ctxLimit)  // 86B 前缀@0x1137d7e @0xe642d0-0xe642ee
    }
    requestId := intid.RequestIdString(c)                      // 0xd17720 @0xe63feb
    pid, err := m.admManageApi.GetPreReportAction(c, PreReportArg{apiKey, p.Model, promptTokens, budget, requestId, p.User...}) // fun[4]@itab+0x38 间接 @0xe640a2-0xe640e4（192B 参结构 [RSP+0x328..0x3e8]，duffcopy 0x4746c2 上栈）
    if err != nil { return 500, errCode', codeText[errCode'] } // @0xe64295-0xe642cf
    if pid == 30071 { return 401, 1006, codeText[1006] }       // 0xe64100/0xe64231
    if pid == 30072 { return 401, 1004, codeText[1004] }       // 0xe640ef/0xe64263
    c.Set("adm_pre_report_use_pid", pid)                       // fun[43]@itab+0x170，键 22B@0x1105cac，值 convT64 @0xe6410c-0xe64141
    if vipMap[p.User] { c.Set("is_vip_qid", <全局 0x2212ac8>) } // map[string]bool 0xf8c4a0 mapaccess2_faststr @0xe641e0；键 [p+0x98]；Set @0xe64200-0xe6421a（本 build 观察为空 map 字面量，命中分支未观察到赋值——低置信细节）
    return 200, 0, ""
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Body 读/重置 ×2 | 0xe63435-0xe6348e / 0xe6374b-0xe63877；nopCloser 二态 itab 0x1afb398(nopCloserWriterTo)/0x1afb3c0(nopCloser) @0xe63575/0xe635ba |
| ShouldBindJSON | fun[50]@itab+0x1a8 @0xe6361f；型 0xf157e0=*CompletionsEvaluateParam @0xe6360d |
| Model 强制覆盖 | 0xe63878-0xe638a3（"360GPT_S2_V9" 12B@0x10f9d89） |
| GetKeyInfo | [m+0x18]/[m+0x20] itab fun[0] @0xe638f3-0xe63920 |
| 双 ContentFilter 拒收 | [p+0xc0]@0xe639a4 / [p+0xc8]@0xe639b2；文案 0x110b195/0x11139e5 |
| 模型授权 | 列表 [RSP+0x248]/[RSP+0x250]，步长 0x20 @0xe63af1-0xe63b5e；文案 0x11139c5 |
| 范围委托 | CALL 0xe659e0 @0xe63b93；违规→400/1001/reason @0xe6430c-0xe6437f |
| token 双检 | 1024 上限 @0xe63f30-0xe63f63；总长检 @0xe63f89-0xe63fa3/0xe642d0-0xe642ee；常量 0x400/0xfa0/0x800/0x1000 @0xe63c37-0xe63eb6 |
| PreReport | fun[4] 间接 @0xe640e4；30071→(401,1006) 0xe64231；30072→(401,1004) 0xe64263；Set(pid) fun[43] @0xe64141 |
| 字段表 | CompletionsEvaluateParam 20 字段 json tag 运行时解码（Model string@+0x0、Messages@+0x10、MaxTokens *int@+0x78、User *string@+0x98、ContentFilter *bool@+0xc0、Azure@+0xc8、size 0xd0；asm 访存 0x78/0x98/0xc0/0xc8 逐项互证） |

## 与 B10 变体信封呼应
闭包 FUNC-0xe5f3e0 的 200 放行 / OpenaiForEvaluateResponse+failed 中止契约的全部 errCode/reason 源头在本核心：1001 六类（bind/content_filter×2/model/range/messages 过长）+ 1004/1006（PreReport）+ codeText 动态串（GetKeyInfo err）。B10 EV-P06-013/016 的 codeText 口径在此闭环。

## 骨架对比
与 FUNC-0xe45320（checkApikeyLimit，B1）共享 Body 读/重置 + ShouldBindJSON + GetKeyInfo + codeText 错误返回骨架（同族先例）；差异：本函数无 license 门/限流/token 计费链，新增双 ContentFilter 拒收、RangeForEvaluate 委托、Model 强制覆盖与 PreReport-Set(pid) 尾段。与 10 个图片核心（本批）骨架同构（详见 StyleTransfer 报告对比表），差异=ContentFilter 对（图片族为 SafetyChecker 单检）与 token 预算段（图片族无）。

## 跨批依赖（显式记录）
- checkParamRangeForEvaluate=FUNC-0xe659e0（本批已析）；PromptTokensInt=0xd1a520、ApiKeyString=0xd1ab20、RequestIdString=0xd17720（MOD-013 intid，已识别）；GetKeyInfo=admManageApi fun[0]、GetPreReportAction=admManageApi fun[4]（接口方法，间接调用，实现体=0xd1de40 直接形态已见于图片核心）。
- 新发现依赖核心：无（本组 15 个全覆盖）。

## 未决问题（置信声明）
1. GetKeyInfo 返回结构字段名（授权列表在其中 [RSP+0x248]/[RSP+0x250] 槽位，元素 32B、+0x00 串与 Model 比较）——结构体名/字段名置信 B（Ghidra DWARF 局部名，未运行时解码）；比较语义置信 A。
2. `is_vip_qid` 分支的 map[string]bool 字面量在 asm 观察为空 map（0xe64143-0xe641a3 仅 duffzero+fastrand，未见 mapassign）——命中分支实际不可达为本 build 行为（置信 B，留 P10 动态互证）。
3. 非 360 非 gpt 授权模型的缺省 budget=4000 与 ctxLimit=2048 组合：不显式设 MaxTokens 时 4000+prompt>2048 恒违例——疑似"此类模型必须显式传 max_tokens"的隐式约束（asm 路径置信 A，设计意图置信 B）。
4. gpt 分支的 `360GPT_S1_V9_PLUGIN`(8192,16384)/`360GPT_S2_V10_AGENT`/`360GPT_S2_V10.1_AGENT`(5000,7000) 常量对 @0xe63c5b-0xe63d10 在 Model 已被强制为 "360GPT_S2_V9" 的链路中不可达（保留：该函数可能被其它调用方复用——当前 DB 唯一入边为 Evaluate 闭包，故为死支；置信 A）。

## 证据分级
E1 运行时类型/字段表（CompletionsEvaluateParam、itab 槽位 27/37/43/50=Mid/Request/Set/ShouldBindJSON，ART-P06-094）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致 + B1 同族先例对照 + B10 信封闭环。
