// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::getCompletionTraceLogData
// function_id: FUNC-0xe592a0
# FUNC-0xe592a0 — `middleware.getCompletionTraceLogData`（chat 完成链路追踪数据组装）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getCompletionTraceLogData(c core.Context, httpCode int, errCode int, errRes any) string` |
| 源位 | middle_init_param.go:87（DWARF） |
| 指令数 | 1446（entry 0xe592a0，body_end(excl) 0xe5b688，body 9192B；master pclntab 槽位 9216B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | FreqLimit.func1 @0xe44676、ParamValidate.func1（B2 家族表——两闭包中止前组装 trace 供 zap 记录）；返回值经 convTstring 装箱（B2 已证） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func getCompletionTraceLogData(c core.Context, httpCode int, errCode int, errRes any) string {
    b, _ := json.Marshal(errRes)                              // 0xe59324 convT + 0xe59333 Marshal(0x521c60)
    req := c.Request()                                         // fun[37]@itab+0x140（0xe59360/0xe59388）
    body := ""
    if req.Body != nil { bb, _ := io.ReadAll(io.Reader(req.Body)); body = string(bb) }
    // convI2I 0xe593a1（*io.Reader @0xfa5aa0）+ ReadAll 0xe593ae；Buffer 还原 assertI2I2 0xe5944f；
    // body 字符串化 slicebytetostring 0xe59520
    p := &chat_service.CompletionsParam{}                    // newobject 0xe595da（0x10c59e0）
    if err := c.ShouldBindJSON(p); err != nil { log.Error(c, err.Error(), c.Mid()) }   // 0xe59612-0xe5964d 区段；失败仅记日志
    s := chat_service/entity.CompletionTraceStruct{ ... }     // ~83 字段
    // 字段来源五组（伪代码行区段见下表）：
    //  · intid 上下文 getter 群（RealModelString/ModelString/RequestIdString/AppString/ExternalAppString/
    //    AppNameString/LocationString/RequestModelString/ParamUserPromptIdString/ParamUserPromptTplParamString/
    //    OrgId/ParamUserPromptIdVersionString/AdmQidInt/DemoteLevelInt/ModelUsageFloat/
    //    CompletionReplyRstSourceString/ProxyModelString/PathString@0xe595ae 等）
    //  · getTraceFieldData/getTraceFieldDataInt 11 键（首用 0xe59551/0xe59589）：sensitive_input_mask/
    //    sensitive_strategy/sensitive_label/web_search_auto_intent/web_search_auto_intent_category/
    //    web_search_search_keywords/current_rpm/current_tpm/freq_limit_rule/freq_limit_rule_id/
    //    freq_limit_hit_metrics
    //  · ~20 个耗时 getter（InterfaceFirstWord/Whitelist/ProcessPrompt/ProcessWebSearch×4/ProcessRetrieval/
    //    ProcessWebSearchAndRetrieval/FreqLimit/ModelRedirect/ParamValidate/ModelDispatch/PreReport/Vector/
    //    SensitiveInput/ModelFirstWord/ModelInterval/Model/Interface/GetModelParam/OutputDelay Cost）
    //  · 差值字段：InterfaceFirstWordCost−ModelFirstWordCost、InterfaceCost−ModelCost
    //  · codeText[errCode]（map 类型 LEA @0xe5a77f）；pkg/env.active；空完成分支 prometheus QpsCountLog
    j, err := json.Marshal(s)
    if err != nil {
        log.Error(c, "marshal trace log data err:", err.Error())
        return ""
    }
    log.New("chat_completion").Info(string(j))                 // zap Logger.Info（独立模块日志）
    return "chat completion service trace log:" + string(j)    // concatstring2（B2 所见返回串）
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 入参 Marshal | 0xe59324 convT + 0xe59333 json.Marshal |
| Body 读与还原 | 0xe59360/0xe59388 fun[37]；0xe5939a/0xe593a1 convI2I；0xe593ae ReadAll；0xe593ec Buffer newobject；0xe5944f assertI2I2；0xe59520 slicebytetostring |
| TraceId 解引用 | 伪代码 589 行 `convTstring(->TraceId)`（*string 双解引用区段） |
| getTraceFieldData 首用 | 0xe59551/0xe59589 `CALL 0xe5b6a0` |
| 绑定区段 | 0xe595da newobject(0x10c59e0)；0xe59612-0xe5964d fun[50]/err.Error/fun[27] |
| 字段批量读取 | 伪代码 778-1000 行区段（intid getter 群+getTraceFieldData 11 键+CostInt 群）；asm 0xe595ae 起 PathString 等 |
| codeText 查表 | 0xe5a77f `LEA RAX,[0xf8f2c0]`（mapaccess 区段） |
| 差值字段 | 伪代码 1002-1004 行区段（两处 SUB） |
| prometheus 分支 | 伪代码 1183-1197 行区段 QpsCountLog("Completion Empty", AdmQid/DemoteLevel FormatInt) |
| Marshal/日志/返回 | 伪代码 1199-1210 行区段：Marshal(CompletionTraceStruct)→err→log.Error("marshal trace log data err:")→return ""；log.New("chat_completion").Info；concatstring2 |

（本函数 asm 1446 条已全量导出并在提交树中；上表混合 asm 地址与伪代码行区段标注，逐指令坐标以 disassembly.asm 为准——E2。）

## 未决问题（置信声明）
1. CompletionTraceStruct 的 ~83 字段完整字段名表属后续批次/类型清单工作，本批记录字段来源五组与坐标区段。
2. prometheus.Wrapper 全局（@0x22623b0 附近，log.Error 内亦引用）计数语义属后续模块。
3. intid getter 的具体取值逻辑（Context 键集）属 intid 包分析（后续模块）。

## 证据分级
E1 类型/接口（CompletionTraceStruct、Context 槽位）；E2 asm 1446 条+伪代码区段坐标；E3 DB 调用边（B2 EV-P06-015 已登记本函数被两闭包调用）；E5 三方一致。
