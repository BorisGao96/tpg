// analysis.md — P06-B13 组 D 语义分析（人工分析，非工具输出）
# FUNC-0xe24940 — `processSensitiveAnswerCommon`（答案侧单段检测公共核）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (s *service) processSensitiveAnswerCommon(c core.Context, word string) (bool, bool, string, error, int)`（isHit, isMask, maskContent, err, errCode） |
| 源位 | service_completions.go:4380（DWARF） |
| 指令数 | 479（entry 0xe24940，body_end(excl) 0xe253f0，body 2736B；master 槽位 2752B，两口径并存） |
| DB 直呼入边 | processSensitiveAnswerNewForNotStream.func1 ×1；processSensitiveAnswerNewForStream ×1 |

## 语义（伪源码重建；asm+伪代码一致，E5）
```go
textAbilityList := []string{"SW-01"(5B)}                        // 缺省能力表
if intid.IsPrivateBool(c) {                                     // 私有化门 @0xe249c0
    cfg := config.GetCnf()
    if cfg.<field> == 0 {
        if lst, ok := cfgMap["output"(6B)]; !ok || len(lst)==0 {  // mapaccess2_faststr @0xe24a91
            // 保持 ["SW-01"]
        } else { textAbilityList = lst }
    }
}
result, err, errCode := s.sensitiveWord.UniSensitive(c, "tpg_api_2"(9B@0x10f703d), word, textAbilityList, ...)   // fun[3] itab+0x30，CALL R13 @0xe24ba7
if err != nil { return false, false, "", err, errCode }
if result.Level ∈ {"REJECT","REVIEW","DATAMASK","OBSERVE"} {     // 伪代码 :201-207
    if !util.ContextIsNil(c) {
        c.Set("sensitive_pos", "answer"(6B))                     // 静态串头 0x1af4040→0x10f2962
        c.Set("sensitive_word", join(result.Words, "|"))         // strings.Join ×2 @0xe24d27/0xe24e11
        c.Set("sensitive_input", word)
        c.Set("sensitive_input_mask", result.SensitiveInputMask)
        c.Set("sensitive_label", join(result.Labels, "|"))
        c.Set("sensitive_suggest", result.Level)
    }
    log.NewLogger(c).
        With("messages", intid.ParamMessageString(c)).
        With("reply_rst", intid.CompletionReplyRstString(c)).
        With("sensitive_pos", getTraceFieldData(c,"sensitive_pos")).
        With("sensitive_word", ...).With("sensitive_input", ...).
        With("sensitive_strategy", getTraceFieldData(c,"sensitive_strategy")).
        With("sensitive_label", ...).
        Info("sensitive_reject")                                  // @0xe252e0：B5/B7 打点语义
    if result.Level ∈ {"REJECT","REVIEW"} { return true, false, "", nil, 0 }
    if result.Level == "DATAMASK" { return false, true, result.SensitiveInputMask, nil, 0 }   // 掩写串上抛
}
return false, false, "", nil, 0                                  // PASS/none
```

## 敏感库调用与键矩阵（问题侧/答案侧对照）
| 维度 | QuestionNew（问题侧） | AnswerCommon（答案侧） |
|---|---|---|
| 通道 | "tpg_api_1" | "tpg_api_2" |
| sensitive_pos | "question"(8B) | "answer"(6B) |
| 风险级键 | content_security_risk_level（convT64 int） | —（无 risk level Set） |
| suggest 值 | result.SensitiveSuggest | result.Level |
| 打点 | 无 Info（键落盘后由调用方处置） | Info("sensitive_reject") 7×With |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 能力表 | 0xe24ad2 区 ["SW-01"]；"output" 键 0xe24a85 区 |
| 仓库调用 | s.sensitiveWord=service+0x38（0xe24b5b [R11+0x38]→itab；+0x30→fun[3]）；CALL R13 @0xe24ba7 |
| 六键 | 0xe24ce6/0xe24d87/0xe24dcc/0xe24d40/0xe24e2a/0xe24e74 LEA（pos/word/input/input_mask/label/suggest） |
| 打点 | 0xe24f2b-0xe25209 SugaredLogger.With ×7；0xe252e0 Info("sensitive_reject") |

## 证据分级
E1 常量全解；E2 asm/伪代码逐坐标；E3 DB 边（2 入边）；E5 三方一致；UniSensitive fun[3]（itab+0x30）实证。

## 未决问题（置信声明）
1. cfgMap["output"] 的键域与 GetCnf 字段名 → 配置字典批（P08）。
2. "sensitive_strategy" 上下文键的写入方（本组函数未写该键；疑 QuestionNew 上游或 B10/B11 链）→ 跨批开放（getTraceFieldData 读值事实 A）。
