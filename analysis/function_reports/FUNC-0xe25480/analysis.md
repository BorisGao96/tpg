# FUNC-0xe25480 — `(*service).getCompletionTokens`（token 结算）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*service) getCompletionTokens(c core.Context, <两 string 参数>) int`（DWARF 原型返回 int；两 string 形参为 tokenize 输入，Ghidra 栈参 [0x138]/[0x148] 域，字段名未定——见未决 1） |
| 源位 | service_completions.go:4423 |
| 指令数 | 220（entry 0xe25480，body_end(excl) 0xe259b5，body 1333B；槽位 1344B） |
| 调用方 | DB 10 直呼 15 调用点：processMain ×4、doProcessQuestionForEvaluate ×2、doProcessQuestionForEval ×2、doProcessWhiteAnswer/NotStream、doProcessSensitiveInputReject/NotStream、processMainNotStream、doProcessQuestionNotStreamForEvaluate/Eval |

## 语义（伪源码 E2）
```go
func (s *service) getCompletionTokens(c core.Context, s1, s2 string) int {
    tokenNum := intid.CompletionTokensInt(c)                       // 0xd1a8e0（上下文 trace 读取）
    val := tokenNum
    if tokenNum < 1 {
        val, _, _ = s.soModelTokenize.GetResult(c, s1, s2)          // itab fun[0]@0x18（so_model_tokenize_repo），tokenize 兜底
    }
    c.Set("completion_tokens", val)                                 // fun[43]=Set（ART-P06-094）；int eface{0xf3a640,&staticuint64s[val]}（大值走 heap，形态同）
    prompt := getTraceFieldDataInt(c, "prompt_tokens")              // FUNC-0xe19120
    c.Set("total_tokens", prompt+val)                               // 键@0x10f9d71(12)
    log.NewLogger(c).Info("get completion tokenize:", val)          // 前缀头@0x1af40d0
    start := time.Now()
    param := adm_manage_api_entity.ReportUseParam{
        UseTokensReq/Pid/UseTokensRep/PromptCacheHitTokens/Images/IP: …,
        // 装配：AdmPreReportUsePidInt(c)、getTraceFieldDataInt(c,"prompt_tokens")、PromptCacheHitTokensInt(c)、IpString(c)（asm 调用序直证；字段↔值映射受 Ghidra 偏移混叠限制，见未决 2）
    }
    resp := s.admManageApi.ReportUse(<ctx>, param)                  // admManageApi itab fun[6]@0x48（asm 0xe2576f-0xe25782）
    if resp.<code 字段@+24> != 0 {                                   // 上报失败
        b, _ := json.Marshal(param)
        log.NewLogger(c).With("request_param", string(b)).Info("ReportUse fallback")
    }
    c.Set("report_cost", int64(time.Since(start).Milliseconds()))   // Sub/1e6 + int64 type
    return val
}
```
- 作用：回答 token 数结算 + 用量上报（ReportUse）+ 耗时落上下文；tokenize 兜底保证 completion_tokens≥1 有值。

## 证据分级
直接证据：asm 220 条、ReportUse fun[6]/GetResult fun[0] 槽位（asm 偏移直读）、键 completion_tokens/total_tokens/report_cost/request_param、前缀 "get completion tokenize:"/"ReportUse fallback"。推断：ReportUseParam 六字段↔值映射（Ghidra 字段名混叠——字段名集合确定，配对按 asm 顺序给出，中置信）。

## 未决问题
1. 本函数两 string 形参名（推测 model/text 传给 tokenize）——由 so_model_tokenize_repo.GetResult 形参表（仓库批次）反推；不阻塞语义。
2. ReportUseParam 字段配对精确表：P07 从类型元数据 offset 落盘后回填。
