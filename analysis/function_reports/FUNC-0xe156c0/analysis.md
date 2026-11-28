// analysis.md — P06-B13 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe156c0 — `chat_service.(*service).getModelParamForEval`（Eval 参数组装·双路径）

## 身份
| 项 | 值 |
|---|---|
| 返回契约 | `([]byte, error, int code)`（同 ForEvaluate；asm @0xe15c31/0xe15c4a/0xe15ff8 实证） |
| 实读实参 | model string([+0x7d8])、messages []Message([+0x7e8/0x7f0/0x7f8])、*MaxTokens(+0x808)、*Stream byte(+0x800)；帧 0x7c8 |
| 源位 | service_completions.go:2852 |
| 指令数 | 462（entry 0xe156c0，排他端 0xe16046，body 2438B；槽位 2464B=26B 填充） |
| 调用方 | DB 入边 2：doProcessQuestionForEval.func1 @0xdfef01、doProcessQuestionNotStreamForEval @0xe13b28 |

## 语义（伪源码重建；asm 逐坐标 E2）
```go
func (s *service) getModelParamForEval(c core.Context, model string, msgs []Message, maxTokens *int, stream *bool) ([]byte, error, int) {
    cfg, err, code := s.admManageApi.GetModelConfig(model, c)     // fun[1]@0xe1571e；112B 值返回 duffcopy×2 @0xe1573f-0xe15772
    if err != nil { return nil, err, code }                        // 0xe15c31 直通
    if cfg.Flag {                                                  // byte @cfg+0x3a（[RSP+0x582]）JNZ 0xe15912
        // —— 特型路径（绕过 360 门控，不 role 重写）——
        p := SoModel10BParams{                                     // 模板 0x1b0b770 duffcopy@0xe1594a
            Message: msgs,                                         // 原样 @0xe15953-0xe1597b
            Stop: json.RawMessage(`["<eod>"]`),                    // 9B 数组 0x223e646f653c225b+0x5d @0xe1591e-0xe1592b；eface 型 0xf80ec0
        }
        if model ∈ {"text-360gpt-turbo-safegen-2k-231113"(35B@0x11187c1),
                    "360gpt-pro-responsibility-2k-240116"(35B@0x11187e4),
                    "360gpt-turbo-32k-responsibility"(31B@0x1112a14)} {
            p.Temperature, p.TopP = 0.1, 0.2                       // 0x1af0e68/0x1af1158 @0xe15a4a-0xe15a63
        }
        if cfg.Stop != "[]" { p.Stop = convTslice(cfg.Stop) }      // cfg+0x20 串@0xe15a6c-0xe15aa9（"[]" 视为空）
        if maxTokens != nil && 1 <= *maxTokens <= 2048 { p.MaxTokens = *maxTokens }  // 0xe15ab1-0xe15ac9
        if stream != nil { p.Stream = *stream }                    // byte @0xe15ac9-0xe15ae0
        b, err := json.Marshal(p)                                  // 型 0x10adec0 @0xe15ae0-0xe15b05
        if err != nil { log.Error(c,"marshal model template param err",err,p); return nil, err, 10120 }
        return b, nil, 0
    }
    // —— 常规路径 ——
    if !strings.HasPrefix(model,"360GPT") && !strings.Contains(model,"360gpt") { return nil, nil, 0 }  // 0xe1578d-0xe157e5
    m := map[string]string{"user":"user", "model":"system"}        // 键 0x10ea553/0x10eeec2(5B "model") @0xe1584f-0xe158da
    newMsgs := make([]Message,0); for _, msg := range msgs {       // 0xe15cc0-0xe15e45（同 ForEvaluate 循环模式）
        newMsgs = append(newMsgs, Message{Role: m[msg.Role], Content: msg.Content})
    }
    p := SoModelParams{Message: newMsgs}                           // 模板 0x1b0a350 @0xe15e4a-0xe15e8b
    if maxTokens != nil && 1 <= *maxTokens <= 2048 { p.MaxTokens = *maxTokens }        // 0xe15e93-0xe15eb5
    b, err := json.Marshal(p)                                      // 型 0x1099520 @0xe15ebd-0xe15ee0
    if err != nil { log.Error(c,"marshal model template param err",err,p); return nil, err, 10120 }
    return b, nil, 0
}
```
- Morestack @0xe1601e。

## SoModel10BParams（型 0x10adec0，so_model_entity，E1 16 字段解码）
| 偏移 | 字段 | 类型 | 特型路径赋值 |
|---|---|---|---|
| +0x00 | Message | []Message | 原样（不重写 role） |
| +0x30 | Temperature | *float64 | 0.1（三特型模型） |
| +0x38 | TopP | *float64 | 0.2（三特型模型） |
| +0x48 | MaxTokens | *int | [1,2048] |
| +0x50 | Stream | *bool | *arg（byte） |
| +0x58 | Stop | interface{} | json.RawMessage(["\<eod\>"])；cfg.Stop≠"[]" 时覆盖 |
| 其余 | N/BestOf/UseBeamSearch/TopK/PresencePenalty/FrequencyPenalty/Tools/ToolChoice/RepetitionPenalty/PrefixCacheLength | — | 未设 |

## 三变体差异表（getModelParamForEvaluate / ForEval / 主 getModelParam）
| 维度 | ForEvaluate(0xe15000) | ForEval(0xe156c0) | 主 getModelParam(0xe16380) |
|---|---|---|---|
| GetModelConfig 前置 | 无 | fun[1]，err 直通 | fun[1]@0xe16cf0（重定向后模型），同 cfg 旗标分叉 |
| 360 门控 | 有（不满足零返回） | 仅常规路径；特型绕过 | 有（重定向后模型再门控） |
| cfg 旗标特型路径 | 无 | 有：SoModel10BParams+Stop+Stream+0.1/0.2 | 有：特型模型 360GPT_S2_V10.2.72/…1.72（0xe16dd0 区） |
| role 重写 | {USER→user, BOT→system} | 常规 {user→user, model→system}；特型不重写 | 有（0xe17113 区 messages[0].Role==system 分支合并提示） |
| 参数域 | Temp/TopP∈(0,1)、TopK≤1024、RepPen[1,2] 默认 1.0、NumBeams[1,5]、V9.3 TopP=0.7 | MaxTokens≤2048；特型 +Stop/Stream | QID/模型配置查表+GPU 门控+zhinao 提示注入+function≤0x800+回退 AGENT 模型 |
| 错误契约 | marshal 失败→log.Error 3 元+10120 | 同左 | GPU 超限→codeText[10146]+errors.callers（独立契约） |
| 返回码 | 10120 | 10120 | 10146（GPU）/10120（同族 marshal，见主函数 0xe17615/0xe18611 Marshal 块） |

## 未决问题
1. SoModel10BParams 的命名 "10B" 为型名实证（so_model_entity.SoModel10BParams）；与 B10/B11/B12 Evaluate 变体家族（SoModelParams 同型）的关系：同 entity 包双型并存，边界=cfg.Flag。
2. 特型三模型字符串与 Temperature 0.1/TopP 0.2 的对应关系为前缀相等匹配（memequal 非 HasPrefix）——全名精确匹配实证。
3. cfg.Stop 字段（cfg+0x20）语义按「串≠"[]"则作为 Stop 覆盖」实录，字段名推断留 P07。

## 证据分级
E1 双型 0x10adec0/0x1099520 typelink 全解码+rodata 全量串；E2 asm 462 指令全读；E3 DB 入边 2 条 1:1；E5 与 ForEvaluate 结构对照+B11 admManageApi fun[1]=GetModelConfig 方法表互证。
