// analysis.md — P06-B13 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe15000 — `chat_service.(*service).getModelParamForEvaluate`（Evaluate 参数组装）

## 身份
| 项 | 值 |
|---|---|
| 返回契约 | `([]byte json, error, int code)`（RAX/RBX/RCX=json；RDI:SI=err；R8=code；asm @0xe151a4/0xe15545/0xe1564b 实证） |
| 实读实参 | model string([+0x318])、messages []Message([+0x328/0x330/0x338=cap])、*Temperature(+0x368)、*TopP(+0x370)、*RepetitionPenalty(+0x3b8)、*TopK(+0x3c0)、*NumBeams(+0x3d0)；receiver 与 c 不触达（c 经 log.Error 透传）；+0x340..0x360 区间 2 槽未读（ABI 留 P07） |
| 源位 | service_completions.go:2796 |
| 指令数 | 330（entry 0xe15000，排他端 0xe156a8，body 1704B；槽位 1728B=24B 填充） |
| 调用方 | DB 入边 2：doProcessQuestionForEvaluate.func1 @0xdfbc93、doProcessQuestionNotStreamForEvaluate @0xe12353 |

## 语义（伪源码重建；asm 逐坐标 E2）
```go
func (s *service) getModelParamForEvaluate(c core.Context, model string, msgs []Message, temp, topP, repPen *float64, topK, beams *int) ([]byte, error, int) {
    if !strings.HasPrefix(model,"360GPT") && !strings.Contains(model,"360gpt") {  // 0xe1502d-0xe15083
        return nil, nil, 0                                  // 非零全零返回 @0xe151a4
    }
    m := map[string]string{"USER":"user", "BOT":"system"}   // 0xe150ef-0xe1517a；键 0x10ea54f/0x10e994c
    newMsgs := make([]Message, 0)                           // fastrand@0xe150e3([0x1ec] 疑为请求 id 槽, 未再读)
    for _, msg := range msgs {                              // 0xe151c3-0xe15376
        role := m[msg.Role]                                 // mapaccess1_faststr@0xe15285（缺键→""）
        newMsgs = append(newMsgs, Message{Role: role, Content: msg.Content})  // wbMove@0xe15353
    }
    p := SoModelParams{Message: newMsgs}                    // 结构栈基 RSP+0x160；模板 0x1b0a350 duffcopy 清零
    if model == "360GPT_S_V9.3" { p.TopP = 0.7 }            // 14B 立即数拼串@0xe153d6-0xe153fc；0.7@0x1af0fe0
    p.RepetitionPenalty = 1.0                               // 0x1af0e78
    if temp != nil && 0 < *temp < 1.0 { p.Temperature = *temp }        // 0xe15437-0xe1547a
    if topP != nil && 0 < *topP < 1.0 { p.TopP = *topP }               // 0xe1547c-0xe154a4（覆盖默认）
    if topK != nil && 1 <= *topK <= 1024 { p.TopK = *topK }            // 0xe154a5-0xe154c5
    if repPen != nil && 1.0 <= *repPen <= 2.0 { p.RepetitionPenalty = *repPen }  // 0xe154c6-0xe154f3
    if beams != nil && 1 <= *beams <= 5 { p.NumBeams = *beams }        // 0xe154f4-0xe1551a
    b, err := json.Marshal(p)                               // 0x1099520 型@0xe15529
    if err != nil {
        log.Error(c, "marshal model template param err"(0x1af3ff0), err.Error(), p)  // 3 元 @0xe15579-0xe15646
        return nil, err, 10120                              // R8D=0x2788 @0xe1565f
    }
    return b, nil, 0
}
```
- Morestack 存根 @0xe1566e；duffzero/duffcopy 序列 0xe150a6-0xe150cf。

## SoModelParams（型 0x1099520，so_model_entity，E1 typelink 解码）
| 偏移 | 字段 | 类型 | 本函数赋值 |
|---|---|---|---|
| +0x00 | Message | []openai_model_entity.Message | role 重写副本 |
| +0x18 | MaxTokens | *int | 未设 |
| +0x20 | Temperature | *float64 | (0,1.0) 开区间 |
| +0x28 | TopP | *float64 | (0,1.0)；360GPT_S_V9.3 默认 0.7 |
| +0x30 | TopK | *int | [1,1024] |
| +0x38 | RepetitionPenalty | *float64 | [1.0,2.0]；默认 1.0 |
| +0x40 | NumBeams | *int | [1,5] |
| +0x48..+0x88 | Functions/FunctionCall/Tools/ToolChoice | — | 未设 |

## 与 Eval 变体差异（本批三变体对照，详表见 FUNC-0xe156c0 报告）
1. 无 GetModelConfig 前置查询（Eval 有，fun[1]）。
2. 无 cfg 旗标特型路径/SoModel10BParams（Eval 双型）。
3. role 映射 {USER→user, BOT→system}（Eval 常规 {user→user, model→system}；特型不重写）。
4. 参数域：本变体 Temperature/TopP/(0,1.0)、TopK≤1024、NumBeams≤5、RepetitionPenalty 默认 1.0；Eval 只有 MaxTokens≤2048（常规）或 Stop/Stream/0.1/0.2（特型）。
5. V9.3 TopP 默认 0.7 为本变体独有。

## 未决问题
1. fastrand 结果落 [RSP+0xcc] 后未再读——疑为请求 id 生成遗留或被优化消费，留 P07/复审。
2. mapaccess1（非 mapaccess2）缺键 role→""（静默置空非 USER/BOT 角色）——是否刻意留 P10 行为对照。
3. marshal 失败分支第 3 参 10120 的错误码表归属 MOD-012（codeText 族）。

## 证据分级
E1 结构 0x1099520/0x1068120 typelink+rodata 串全提取；E2 asm 330 指令全读；E3 DB 入边 2 条 1:1；E5 与 Eval 变体（FUNC-0xe156c0）结构对照+B10/B11/B12 Evaluate 变体家族模式一致（marshal 失败契约同构）。
