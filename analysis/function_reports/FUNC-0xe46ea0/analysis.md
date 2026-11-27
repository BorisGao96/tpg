// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkApikeyLimitForEvaluate
// function_id: FUNC-0xe46ea0
# FUNC-0xe46ea0 — `middleware.(*middleware).checkApikeyLimitForEvaluate`（评估路径限流核心检查）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkApikeyLimitForEvaluate(c core.Context) (httpCode int, errCode int, reason string)` |
| 源位 | middle_freq_limit.go:283（DWARF） |
| 指令数 | 1117（entry 0xe46ea0，body_end(excl) 0xe486b9，body 6169B；master pclntab 槽位 6176B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | FreqLimitForEvaluate.func1（FUNC-0xe447c0，B2；放行判定 errCode==0，响应信封 OpenaiForEvaluateResponse 88B） |
| 反编译 | **FAILED**：`Low-level Error: Joined varnode does not match size of record`（Ghidra 12.2）；本报告以 asm 清单（E1/E2）+ 符号/类型解码为准，伪代码工件为导出器失败标记文件 |

## 语义（伪源码重建；全部坐标出自 asm 清单逐行读）
```go
func (m *middleware) checkApikeyLimitForEvaluate(c core.Context) (int, int, string) {
    req := c.Request(); var body []byte                     // fun[37]@+0x140 ×2（0xe46ee0/0xe46f08）
    if req.Body != nil { body, _ = io.ReadAll(io.Reader(req.Body)) }   // 0xe46f1a/0xe46f21/0xe46f2e
    ep := &chat_service.CompletionsEvalParam{}            // 5 字段 @0x10564c0（本批解码）
    req.Body = io.NopCloser(bytes.NewBuffer(body))          // 0xe46fbe-0xe47086
    if err := c.ShouldBindJSON(ep); err != nil {           // 0xe470c2（fun[50]@+0x1a8，类型 *CompletionsEvalParam @0xf157a0）
        log.Error(c, err.Error(), c.Mid())                  // 0xe470d4/0xe470fd/0xe471c7
        return 400, 1001, "请检查参数类型和必传参数"          // 0xe471cc-0xe471dd
    }
    req.Body = io.NopCloser(bytes.NewBuffer(body))          // 0xe4720c-0xe47314（原始体重回）
    ep.Model = "360gpt-pro"                                  // 0xe47318-0xe47346
    b2 := json.Marshal(ep); req.Body = NopCloser(NewBuffer(b2))  // 0xe47346-0xe474a6（模型强制后规范化回写）
    c.Set("model", ep.Model)                                 // 0xe474eb（fun[43]@+0x170）
    apiKey := intid.ApiKeyString(c)                          // 0xe47500
    keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey)  // 0xe47533-0xe47560（fun[0]，栈返回+duffcopy）
    if err != nil { return 500, errCode, codeText[errCode] }      // 0xe47606-0xe47641
    rpm, tpm := 100, 120000                                   // 0xe475fa-0xe475ff（ECX=0x64=100=rpm 配置→[RSP+0xe8]/EBX=0x1d4c0=120000=tpm 配置→[RSP+0xc8]；v4 槽位追认）
    for _, am := range keyInfo.模型白名单 { ... }            // 0xe47649-0xe47715 步长 0x20 memequal
    admQid := strconv.FormatInt(intid.AdmQidInt(c), 10)       // 0xe4772a/0xe47734
    roleMap := map[string]string{"USER": "user", "BOT": "system"}   // map @0xf8c260；mapassign 0xe477ca/0xe47812
    dialogue := make([]Message, 0, len(ep.Dialogue))
    for _, msg := range ep.Dialogue {                        // 0xe47865-0xe47a45（0x70B Message，growslice+wbMove）
        msg.Role = roleMap[msg.Role]                          // mapaccess1_faststr 0xe47960
        dialogue = append(dialogue, msg)
    }
    promptTokens := m.getPromptTokens(c, ep.Model, dialogue, &dialogue)   // 0xe47a87 → 0xe64460
    budget := 0
    if 360GPT 前缀/含 { budget = 1024 } else if len(ep.Model) < 3 { } else if "gpt" 前缀 { budget = 4000 }  // 0xe47a9c-0xe47b40
    if ep.MaxTokens != nil { budget = *ep.MaxTokens }       // 0xe47b42-0xe47b4e（@0x30 解引用）
    logger := log.NewLogger(c)                                // 0xe47b66
    flagKey := ep.Model + "_" + admQid + "_flag"              // concatstring4 0xe47bb9
    logger.log(fmt.Sprintf("freq limit check start key:%s", flagKey))      // 0xe47bf8/0xe47c6b
    needed := promptTokens + budget                           // 0xe47c22-0xe47c36
    if ok := m.cache.SetNX(flagKey, "|", 5000000); !ok {     // 0xe47ced（fun[13]@itab+0x80；值 1B"\|"@0x1aedeb8，TTL 0x4c4b40）
        logger.log("hit minute req limit")                    // 0xe484dd-0xe48569（20B@0x11034e4）
        return 429, 1005, "api-key请求次数超出分钟限制"        // 0xe4856e-0xe4857f
    }
    now := 时间取整到分钟（unix [RSP+0x130]/绝对 [RSP+0xc0]）            // 0xe47d08-0xe47d93
    sv := m.cache.Get(ep.Model+"_"+admQid+"_status")                  // Get fun[6]@+0x48 0xe47de3；err 返回未测
    if len(sv) != 0 {                                                  // 命中路径：0xe47de6 `TEST RBX,RBX`（Get 返回串长度，非 err）+0xe47de9 `JNZ 0xe47e05`——非空才解析折算（R2 补守卫/R3 拆路径）
        parts := strings.Split(sv, "_")                               // 0xe47e20 genSplit（len≤1/2/3 → runtime.panicIndex 0xe48685/0xe48675/0xe48668 防御）
        rpm0, tpm0, ts0 := ParseInt(parts[0]), ParseInt(parts[1]), ParseInt(parts[2])   // 0xe47e52/0xe47e8c/0xe47ecc（base 10, bits 64）
        elapsed := now - ts0                                          // 0xe47ed1-0xe47ee6 `SUB`（仅命中路径）
        adjRpm = min(rpm 配置, rpm0 + elapsed 折算); adjTpm = min(tpm 配置, tpm0 + elapsed 折算)   // ÷60e9 魔数除法 0xe47ee9-0xe47f9c + CMOVG 取 min（仅命中路径；0xe47f9c 落空入汇合点；v4 配对实锚：rpm0=[RSP+0xf0]（0xe47e6a 存）×rpm 配置 [RSP+0xe8]（0xe47ee9 取）→min 0xe47f92→RCX→[RSP+0xf8]；tpm0=[RSP+0xd8]（0xe47eaa 存）×tpm 配置 [RSP+0xc8]（0xe47f42 取）→min 0xe47f99→RSI→[RSP+0xe0]）
    } else {                                                           // miss 路径：0xe47deb/0xe47df3 取预存配置槽（[RSP+0xc8]/[RSP+0xe8]，初值 120000/100 @0xe475fa-0xe475ff，白名单命中后为匹配值）
        adjRpm, adjTpm = rpm 配置, tpm 配置                            // 0xe47e00 `JMP 0xe47fa0`（全函数唯一入汇合点跳转）——解析+elapsed+折算全程（0xe47e05-0xe47f9f）均不执行
    }
    // 0xe47fa0 汇合：RSI→[RSP+0xe0]=adjTpm/RCX→[RSP+0xf8]=adjRpm（命中=CMOVG 折算结果；miss=配置值；槽位用途经下游分支追认 0xe48125/0xe48136，v4）
    logger.log(fmt.Sprintf("token use data %d,prompt_token:%d,max_token:%d,token_count:%d,req_count:%d", ...))  // 0xe480c8（74B@0x11360fb，5 参 convT64）
    if adjRpm <= 0 {                                          // 0xe48125-0xe48130（读 [RSP+0xf8]=RPM 槽；v4 修正 v1-v3 的 adjTpm 误名，复审 P06-B5-R3）
        logger.log(fmt.Sprintf("hit minute req limit req_count:%d", adjRpm))    // 0xe483fc-0xe484b9（33B@0x11153fe）
        return 429, 1005, "api-key请求次数超出分钟限制"        // 0xe484be-0xe484cf（37B@0x111b260）
    }
    if adjTpm < needed {                                      // 0xe48136-0xe48149（读 [RSP+0xe0]=TPM 槽 vs [RSP+0x158]=needed；JGE 0xe4829b 放行）
        if adjRpm <= 0 { → 同 429/1005 次数路径（0xe4814f TEST RAX 复用 [RSP+0xf8]=RPM；0xe48152→0xe483fc） }
        logger.log(fmt.Sprintf("hit minute token limit prompt_token:%d,max_token:%d,token_count:%d", ...))  // 0xe48158-0xe48220（66B@0x113385d；token_count 实参 [RSP+0xe0]=adjTpm @0xe481dc）
        return 429, 1005, "api-key请求token数超出分钟限制"     // 0xe4827c-0xe4828d（39B@0x111e218）
    }
    // 放行：0xe4829b-0xe483fb
    newStatus := 三段整数（"_" 连接，concatstring5 0xe483a9）
    m.cache.Set(ep.Model+"_"+admQid+"_status", newStatus, 60000000000)       // Set fun[12]@itab+0x78 0xe483be/call 0xe483e5；TTL=0xdf8475800=60s（0xe483c8）
    return 200, 0, ""                                          // 0xe483e7-0xe483fb
    // SetNX err 路径：0xe4858d err.Error()+[2]interface{} log.Error → (500, 1003, codeText[1003])（0xe48636-0xe48667）
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定失败返回 | 0xe471cc (0x190,0x3e9) + 0xe471d6 (0x24@0x11199dc) |
| 模型强制 | 0xe47318 `MOV qword [RBX+8],0xa`；0xe4733c `LEA RCX,[0x10f7c50]`（"360gpt-pro" 10B） |
| 角色映射表 | 0xe477ca mapassign（键 "USER" 4B@0x10ea54f → 值 "user" 4B@0x10ea553）；0xe47812（"BOT" 3B@0x10e994c → "system" 6B@0x10f2512） |
| 消息循环 | 0xe47865-0xe47a45；duffcopy 0x70B（Message @0x1068120）；mapaccess1_faststr 0xe47960；growslice 0xe479cf；wbMove 0xe47a20 |
| SetNX | 0xe47cba `MOV RDX,[RCX+0x8]`+0xe47cc2 `[RSI+0x80]`（fun[13]）；0xe47cc9 `LEA RDI,[0x1aedeb8]`（值 1B "\|"）+0xe47ce8 ESI=1；0xe47cd0 R8D=0x4c4b40(5000000)；0xe47cf0 TEST RBX（err）/0xe47d00 TEST AL（ok） |
| status 键 | 0xe47db2 "_status" 7B@0x10f3cd5；0xe47de3 cache Get（fun[6]@+0x48）；**守卫+双路径（v2 补守卫/v3 拆路径）** 0xe47de6 `TEST RBX,RBX`（返回串长度，非 err）+0xe47de9 `JNZ 0xe47e05`（非空→命中路径）；miss 0xe47deb-0xe47e00 取预存槽→`JMP 0xe47fa0`（唯一入汇合点跳转）跳过解析与折算全程 0xe47e05-0xe47f9f（预存槽写入 0xe47649/0xe47651；P06-B5-R2 同类排查/R3 复审拆分） |
| 解析与折算 | 0xe47e20 genSplit(0x511740, sep "_"@0x1af0ef8)；0xe47e52/0xe47e8c/0xe47ecc ParseInt(0x488480, base 10 bits 64)；0xe47d2d 分钟取整（BT RAX,0x3f, 0xdd7b17f80）；0xe47ee9-0xe47f9c 魔数除法（÷60e9）+CMOVG 取 min（0xe47f92-0xe47f9c）——**v3 控制流**：仅命中路径执行，0xe47ed1 `SUB` elapsed→折算→0xe47f9c 落空 0xe47fa0 汇合（存 RSI/RCX）；miss 不经本段 |
| token 超限 | 0xe48136 读 [RSP+0xe0]=adjTpm 槽 vs 0xe4813e [RSP+0x158]=needed；0xe48146 CMP+0xe48149 JGE 放行；0xe48220 Sprintf 66B@0x113385d（token_count 实参 [RSP+0xe0] @0xe481dc）；0xe4827c 返回 (0x1ad,0x3ed,39B@0x111e218)；v4 修正 v1-v3 的 adjRpm 误名（复审 P06-B5-R3） |
| 次数超限 | 0xe48125 读 [RSP+0xf8]=adjRpm 槽+0xe4812d TEST+0xe48130 JLE→0xe483fc；0xe48446 Sprintf 33B@0x11153fe；0xe484be 返回 (0x1ad,0x3ed,37B@0x111b260)；SetNX 拒绝路径 0xe484dd-0xe4857f（0xe4850d Sprintf 20B@0x11034e4，同返回）；v4 修正 v1-v3 的 adjTpm 误名（复审 P06-B5-R3） |
| 放行回写 | 0xe4829b-0xe483a9 FormatInt×3(0xe482a3/0xe482d3/0xe482f5)+concatstring5(0x4596e0)；0xe483be `[RDX+0x78]`（fun[12] Set）；0xe483e5 `CALL RDX`；0xe483c8 R8=0xdf8475800(60s)；0xe483e7 返回 (0xc8,0,0) |
| SetNX 错误 | 0xe4858d-0xe48631 err.Error()+log.Error(0xe48631)；0xe48644 codeText 键 0x3eb(1003)；0xe48655 返回 (0x1f4,0x3eb) |

## 未决问题（置信声明）
1. 反编译失败（工具内部错误，字符串已如实登记）；语义全部出自 asm 逐行读 + 符号/接口解码，关键分支均给出坐标（E2 置信 A；折算公式细节置信 B）。
2. 窗口折算的精确除法链（÷60e9 + CMOVG min）只记录形状，未命名源码表达式。
3. status 值三段整数的语义命名（计数/计数/时间戳）由 parse/rewrite 对称性推断（置信 B）。
4. `getPromptTokens`（FUNC-0xe64460）本批只记录调用契约（另见 checkApikeyLimit/e592a0 引用）。
5.（v4 全闭环：R2 指正控制流/R3 指正映射）miss 路径控制流已实锚：0xe47e00 `JMP 0xe47fa0` 为唯一入汇合点跳转，0xe47e05-0xe47f9f（解析+elapsed+折算）miss 全程不执行。槽位映射已追认（v4，置信 A）：[RSP+0xf8]=adjRpm——0xe48125 读取/0xe4812d TEST/0xe48130 JLE 次数路径；[RSP+0xe0]=adjTpm——0xe48136 读取 vs needed/0xe48149 JGE 放行、0xe481dc 作 token_count 实参；0xe4814f TEST RAX 复用 [RSP+0xf8]（RPM）。配对链：rpm0 [RSP+0xf0]（0xe47e6a）×rpm 配置 [RSP+0xe8]（0xe47ee9）→RCX；tpm0 [RSP+0xd8]（0xe47eaa）×tpm 配置 [RSP+0xc8]（0xe47f42）→RSI。

## 证据分级
E1 运行时类型（CompletionsEvalParam 5 字段、Message 0x70B、roleMap map[string]string @0xf8c260）；E2 asm 逐坐标（无伪代码，失败已登记）；E3 DB 调用边；E4/E5 以 asm+元数据两方一致为上限（伪代码缺失，见 metadata.decompile_status）。
