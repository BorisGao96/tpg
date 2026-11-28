// analysis.md — P06-B13 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe19380 — `chat_service.(*service).getCompletionTraceLogData`（chat trace 日志全景组装·巨核）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (s *service) getCompletionTraceLogData(c core.Context)`（AX=s、BX/CX=c） |
| 源位 | service_completions.go:3363 |
| 指令数 | 2453（entry 0xe19380，排他端 0xe1cef9，body 15225B；槽位 15232B=7B 填充） |
| 出边 | 268 直呼+17 间接==DB |
| 入边 | **55 条直接入边全部来自 chat_service 内部**（CompletionsEvaluate(.func1)/CompletionsEval(.func1)/doProcessQuestionForEvaluate(.func1)/doProcessQuestionForEval(.func1)/doProcessWhiteAnswer(NotStream)/doProcessSensitiveInputReject(NotStream)/processSensitiveInput/processModelGenerate(NotStream)/doProcessQuestionStream/streamInit/processMain/processMainNotStream/doProcessQuestionNotStream/doProcessQuestionNotStreamForEvaluate/doProcessQuestionNotStreamForEval） |
| decompile | FAILED（Ghidra `Joined varnode does not match size of record`）→ asm-first E1/E2 分析；伪代码产物=exporter marker 文件 |

## 对任务书表述的 DB 实测修正
任务书称「被 B2–B12 全部中间件 func1 引用（getCompletionTraceLogData+NewLogger+zap 链）」——DB v1.2 CALL_DIRECT 入边实测 **0 条来自 middleware 包**（55 条全在 chat_service 0xdf6760–0xe13ac0 区间）。中间件侧引用的是同构的「NewLogger+zap 打点链」（如 UpdateLog.func1 模式，FUNC-0xea0920），并非调用本函数。本组按「chat_service 内部 trace 打点唯一权威全展开」执行，表述修正已同步登记 evidence。

## 主干流程（分段实读 + DB 出边序全景）
```go
func (s *service) getCompletionTraceLogData(c core.Context) {
    // ① apiKey 归一化 0xe193cb-0xe19486
    apiKey := intid.ApiKeyString(c)
    if len(apiKey) > 16 { apiKey = apiKey[:16] }                    // 截断 0xe193d0
    if strings.HasPrefix(apiKey, "fk") { apiKey = apiKey[2:] }      // 0xe193e0-0xe19434
    apiKey = strings.SplitN(apiKey, ".", -1)[0]                     // genSplit sep="." @0xe19443-0xe19458
    // ② 模板参数合并 0xe194a0-0xe1976x
    m3 := map[string]string{}                                       // makemap×3（两 *map 盒+一实map）
    for src := range {intid.ParamSystemPromptTplParamString(c), intid.ParamUserPromptTplParamString(c)} {
        if src != "" { tmp := map[string]string{}; json.Unmarshal([]byte(src), &tmp)  // 型 0xf26420
            for k, v := range tmp { m3[k] = v } }                   // mapiterinit/iternext/assign ×2
    }
    // ③ 耗时基准与字段提取（0xe197b7-0xe1aeb0，DB 出边序）
    //    json.Marshal（m3 副本）→ ParamSystemPromptIdString/ParamUserPromptIdString
    //    time.Now/InitTime(c)/Time.Sub  = time.Since(InitTime(c))           // 0xe1980f-0xe19866
    //    getTraceFieldData(c,<key>) ×45 / getTraceFieldDataInt(c,<key>) ×10  // 包级助手 0xe19080/0xe19120
    //    strconv.Atoi、DstUrlString+net.SplitHostPort、genSplit、
    //    BuildSecurityTrace(entity 0xd31fa0 @0xe19fe0)、os.Getenv、
    //    textproto.MIMEHeader.Get、CreatedInt→time.Time.Format、
    //    21 相位 Cost 读取块 @0xe1a5c0-0xe1a840（见下表）+ 第二结构 4 Cost 复读 @0xe1a8f0-0xe1a947、
    //    CompletionReplyRstSourceString/ProxyModelString/DemoteLevelInt/ModelUsageFloat/
    //    IsContentFilterBool/IsStreamBool/HttpCodeInt/GetModelParamCostInt/PromptTokensInt/
    //    CompletionTokensInt/IsThirdRiskBool/HttpResString/HttpReqString/IsSafetyModelPromptOversizedBool
    // ④ 打点与落盘 0xe1b284-0xe1c2xx
    //    concatstring2/3 拼接 → json.Marshal → log.New(0xd1c0c0) → zap.(*Logger).Info(0xad2120)
    //    prometheus：QpsCountLog(0xcf9940) ×4（ApiKeyShortString(c) 分键）@0xe1bb6b-0xe1c30d
    //               LatencyLog(0xcf9c60) @0xe1c0cb
    //    log.Error 分支 ×3 @0xe1c647/0xe1cd22/0xe1ce80（GetCnf@0xe1c353 参与拼串）
    // ⑤ 异步派发 0xe1ca05-0xe1cb29
    //    go func1(<string>)：func1 funcval(0x1061200)→func2 funcval(0x1003380)→newproc
    //    （trampoline 机制详见 FUNC-0xe1cf00 报告）
    // ⑥ 尾部 0xe1cb33-0xe1ce8x：CALL_INDIRECT×4、Index、convTstring、Marshal、log.Error×2、
    //    panicdivide×2（0xe1ceb4/0xe1ceb9——存在除法算式，如均值/百分比）
}
```

## 字段提取全景表（来源→坐标；DB 出边序，键名串地址已提取者为实证，未提取者以助手+坐标定位）
| # | 字段/组 | 数据来源（c.Get 键名/派生算式） | 坐标 |
|---|---|---|---|
| 1 | api_key | ApiKeyString→截 16→剥 "fk"→"." 分段取首 | 0xe193cb-0xe19486 |
| 2 | 模板参数映射 | ParamSystemPromptTplParamString/ParamUserPromptTplParamString→JSON map 合并 | 0xe194a0-0xe1968d |
| 3 | 系统提示 id/用户提示 id | ParamSystemPromptIdString/ParamUserPromptIdString | 0xe197e0/0xe197fa |
| 4 | 总耗时 | time.Since(InitTime(c))（time.Now+Sub） | 0xe1980f-0xe19866 |
| 5 | dst_url 拆分 | DstUrlString→net.SplitHostPort | 0xe19952-0xe199a6 |
| 6 | 字符串字段 ×14 | getTraceFieldData ×14（键串在 0xe19a50-0xe19d49 区） | 0xe19a50-0xe19d49 |
| 7 | map 条目 ×7 | newobject+mapassign_faststr 循环 | 0xe19d65-0xe19ecc |
| 8 | security trace | entity.BuildSecurityTrace | 0xe19fe0 |
| 9 | bool/int 字段 ×8+4 | getTraceFieldData ×8+Int ×4 | 0xe1a009-0xe1a1ef |
| 10 | prompt tokens | PromptPrefixTokensInt | 0xe1a20c |
| 11 | real/model/path | RealModelString/PathString/ModelString | 0xe1a280-0xe1a2ca |
| 12 | request_id/ip/created | RequestIdString/IpString/CreatedInt→Time.Format | 0xe1a325-0xe1a3ce |
| 13 | 21 相位耗时 | InterfaceFirstWordCost/WhitelistCost/ProcessPromptCost/ProcessWebSearchCost/ProcessWebSearchIntentCost/ProcessWebSearchSplitWordCost/ProcessWebSearchSearchCost/ProcessRetrievalCost/ProcessWebSearchAndRetrievalCost/FreqLimitCost/ModelRedirectCost/ParamValidateCost/ModelDispatchCost/PreReportCost/ReportCost/VectorCost/SensitiveInputCost/ModelFirstWordCost/ModelCost/ModelIntervalCost/InterfaceCost（全部 Intid XxxCostInt） | 0xe1a5c0-0xe1a840 |
| 14 | 第二结构 4 Cost | InterfaceFirstWord/ModelFirstWord/Interface/Model Cost（复读） | 0xe1a8f0-0xe1a947 |
| 15 | 回复源/代理模型/降级 | CompletionReplyRstSourceString/ProxyModelString/DemoteLevelInt | 0xe1a964-0xe1a9ae |
| 16 | usage/flags | ModelUsageFloat/IsContentFilterBool/IsStreamBool/HttpCodeInt/GetModelParamCostInt | 0xe1aa28-0xe1aac0 |
| 17 | tokens 对账 | PromptTokensInt/ModelCostInt/CompletionTokensInt/ModelFirstWordCostInt | 0xe1ab0f-0xe1abac |
| 18 | 第三风险/Http 摘要 | IsThirdRiskBool/HttpResString/HttpReqString/os.Getenv/PathString | 0xe1abd1-0xe1ac9a |
| 19 | MIME 头 | textproto.MIMEHeader.Get | 0xe1ad21 |
| 20 | 安全截断标志 | IsSafetyModelPromptOversizedBool | 0xe1aeb0 |
| 21 | prom 分键 | ApiKeyShortString ×4 | 0xe1baa9-0xe1c322 |
| 22 | 异步出参 | func1 派发（"api安全审核"/content/err 三出参） | 0xe1ca05-0xe1cb29 |

## 并发/间接调用说明
- CALL_INDIRECT ×17：c.Set 类 itab 调用（0xe198c1/0xe19920/0xe19993/0xe1cb66/0xe1cc01/0xe1cc4c/0xe1cc87/0xe1cd74/0xe1cde0 等）+ 接口方法分发；与 itab 只引 ART-P06-094 的口径一致（本函数未依赖槽位顺序假设，槽位语义以该表为准）。
- newproc 派发的 func1 为**异步 safe-review**（详见 FUNC-0xe1cf60），本函数对其出参指针的后续读取在 0xe1cb33-0xe1cb66 区（旗标 [0x202]/[0x203] 门控）——goroutine 与主干的同步原语未在本区见锁/channel（`go` 后主干直接读出参属**数据竞争嫌疑点**，已列入未决并建议 P10 动态对照）。

## 未决问题
1. getTraceFieldData/getTraceFieldDataInt 的键名→context 键映射属助手函数域（FUNC-0xe19080/0xe19120 本体 141/133B，其键串批量解码建议随 MOD-033 收尾批补齐——本批已录全部调用点坐标）。
2. trace 输出 JSON 的目标 schema（结构体型）未逐字段绑定（Marshal 型字 0x1061200 为 funcval 型；主 Marshal 的目标类型字在 0xe197b7/0xe1992d/0xe1b9cf 处，型号未解码）——P07 绑定。
3. goroutine 出参数据竞争嫌疑（上节）：主干无显式同步，等待 func1 写出参的机制未实证（可能依赖 isNeedSafeReview==false 时 func1 先返回，或 channel 藏于未读区）——P10。
4. panicdivide×2 处的除法算式（0xe1ceb4 区）未逐字节展开。
5. B2–B12 中间件 func1 引用表述修正（见上）。

## 证据分级
E2 asm 分段全读（0xe19380-0xe1aeb0 逐指令；0xe1b284-0xe1c4xx 结构级；0xe1c5xx-0xe1cefx 结构级+关键点全读）；E3 DB 出边 268+17 全列、入边 55 全列（1:1）；E1 rodata 键串/类型 0x1061200、0x1003380 实证；E5 与 FUNC-0xea0920（MOD-011 同构链）对照+三闭包互证。**深度声明：主干流程与全部调用边为 A 级实证；0xe1b284 后半区为骨架级（B 级），已在 evidence.json 标注 PARTIAL，不得据此宣称全分支 F06。**
