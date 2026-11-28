// analysis.md — P06-B13 组 D 语义分析（人工分析，非工具输出）
# FUNC-0xe1ffe0 — `processSensitiveQuestionNew`（问题侧敏感检测聚合核）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (s *service) processSensitiveQuestionNew(c core.Context, messages []Message) (hitAction string, rstContent string, err error, errCode int)` |
| 源位 | service_completions.go:3900（DWARF；func1/func2 :3935，func1.1 :3936） |
| 指令数 | 1195（entry 0xe1ffe0，body_end(excl) 0xe219b1，body 6609B；master 槽位 6624B，两口径并存） |
| DB 直呼入边 | CompletionsEvaluate.func1 ×1；CompletionsEval.func1 ×1；processSensitiveInput ×1；doProcessQuestionNotStreamForEvaluate ×1；doProcessQuestionNotStreamForEval ×1 |

## 语义（伪源码重建；asm+伪代码一致；E5。Ghidra 12 处 unreachable 块告警已用 asm 对位消解）
```go
questionAllArr, imgUrlArr, textNum := s.getSplitMessages(messages)     // @0xe20040
_ = s.getImgUrl(messages)                                              // @0xe20080（imgAction 计数）
total := textNum + len(imgUrlArr)
wg := new(sync.WaitGroup); wg.Add(total)
sensitiveRst := make([]SensitiveRst, total)                            // 0xb0=176B/元素
safetyReplyMode := new(string); *safetyReplyMode = "normal_model"(12B) // 共享可改写缺省
safeReplyEnabled := new(bool); *safeReplyEnabled = true
isSafetyReplyModelAdrNull := new(bool)
for i := 0; i < total; i++ { go processSensitiveQuestionNew_func1(i) } // 经 func2 跳板 newproc
wg.Wait()
// —— 优先级归并（各策略取“最后一个命中元素”索引；Err 元素跳过）——
var hitQ []string; idxWA,idxRej,idxSM,idxDM,idxObs,idxNone,idxErr := -1,-1,-1,-1,-1,-1,-1
for i, rst := range sensitiveRst {
    if rst.Err != nil { idxErr = i; continue }
    switch rst.HitAction {
    case "reject":       hitQ = append(hitQ, strings.Split(rst.SensitiveInput, "|")...)   // genSplit "|"
    case "white_answer": idxWA = i
    case "safe_model":   idxSM = i
    case "data_mask":    idxDM = i
    case "observe":      idxObs = i
    case "none":         idxNone = i
    }
}
final := idxErr; if final==-1 { final = idxWA }; if final==-1 { final = idxRej }
if final==-1 { final = idxSM }; if final==-1 { final = idxDM }; if final==-1 { final = idxObs }
if final==-1 { final = idxNone }
if final == -1 { return "none", "", nil, 0 }                           // 无命中
if !util.ContextIsNil(c) {                                             // 命中元素 6+1 键落盘
    c.Set("sensitive_input", rst.SensitiveInput); c.Set("sensitive_input_mask", ...)
    c.Set("sensitive_label", ...); c.Set("sensitive_word", ...); c.Set("sensitive_suggest", ...)
    c.Set("content_security_risk_level", rst.SensitiveRiskLevel /*convT64 int*/)
    c.Set("sensitive_pos", "question"(8B@0x10f5b47))                   // 静态串头 0x1af4030
}
if hitAction ∈ {safe_model, reject, data_mask, observe} && !ContextIsNil { c.Set("sensitive_pos", "question") }  // 同键复写（伪代码 :514-516）
// —— safe_model 改写段 ——
if final.HitAction == "safe_model" {
    if *isSafetyReplyModelAdrNull || !*safeReplyEnabled {
        switch *safetyReplyMode {
        case "reject":       final.HitAction = "reject"; final.Reply = sensitive_word_repo.GetRandomSensitiveAnswerReply()
        case "normal_model": final.HitAction = "none"
        case "observe":      final.HitAction = "observe"
        }
    }
    for m := range messages {                                          // 多模态图像内容扫描
        if arr, ok := m.Content.([]interface{}); ok {
            for it := range arr { if it.(map[string]interface{})["type"] == "image_url" {
                final.HitAction = "reject"; final.Reply = GetRandomSensitiveAnswerReply(); goto done } }
        }
    }
}
if final.HitAction == "safe_model" && final.IsHistory {                // 历史会话改写
    _ = intid.AisgApiKeyString(c)
    if resp, _, _ := s.admManageApi.GetKeyInfo(c, <aisgKey>); resp-ok {
        final.HitAction = "reject"
        final.Reply = "历史上下文存在违规，请新开会话。"(48B@0x1128185)
    }
}
if final.HitAction == "data_mask" {                                    // 掩写映射聚合
    m := map[string]string{}
    for rst := range sensitiveRst { if rst.HitAction=="data_mask" { m[rst.K] = rst.V } }
    final.Reply = string(json.Marshal(m))
}
if final.HitAction == "reject" {                                       // 拒绝库随机应答
    app := intid.AppString(c); loc := intid.LocationString(c)
    seen := map[string]struct{}{}; var uniq []string
    for q := range hitQ { if _,ok := seen[q]; !ok { seen[q]=struct{}{}; uniq = append(uniq, q) } }
    resp, err2, code := s.randomRejectLibrary.GetRandomRejectLibrary(c,
        GetRandomRejectLibraryParam{Location: loc, TenantId: app, LabelList: uniq, Evidences: final.SensitiveEvidences, App: app})
    if err2 == nil && resp.StatusCode == 0 && resp.Data != "" { final.Reply = resp.Data }
    if final.IsHistory { <GetKeyInfo 二次改写，同 safe_model 段（Reply 固定 48B 串）> }
}
return final.HitAction, final.Reply, final.Err, final.ErrCode
```

## 策略优先级（终结索引选取顺序，先到先得）
err 命中 > white_answer > reject > safe_model > data_mask > observe > none >（全空→("none","",nil,0)）

## HitStrategy 矩阵（func1 写入，静态模板实证）
| func1 内 Level 判定 | 写入 HitAction | 模板 |
|---|---|---|
| "REJECT"(6) | "reject" | 0x1b0b820（+8 "reject"） |
| "REVIEW"(6) 且 PromptTokens>30999 | 先 c.Set("is_safety_model_prompt_oversized",...) 再 "none" | 0x1b0b980（+8 "none"） |
| "REVIEW"(6) 其余 | "safe_model" | 0x1b0b8d0（+8 "safe_model"） |
| "DATAMASK"(8) | "data_mask" | 0x1b0ba30（+8 "data_mask"） |
| "OBSERVE"(7) | "observe" | 0x1b0bae0（+8 "observe"） |
| "PASS"(4) | "none" | 0x1b0b980（+8 "none"） |
| default/err | {Err,ErrCode}（Err=nil 时同形） | —（duffzero 后写 Err/ErrCode） |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 分片 | 0xe20040 getSplitMessages；0xe20080 getImgUrl；total=textNum+imgNum（0xe200ad LEA 和） |
| 协程循环 | 0xe2014a-0xe20183；funcval 0x10a0620（F=func1）；func2 跳板 0x10032e0；newproc @0xe20160 |
| 归并 switch | 0xe204b8-0xe204cc（"reject" 判定）；0xe20412 循环头；duffcopy 0xb0 @0xe2046a |
| 优先级链 | 0xe2078d 起 if 瀑布（伪代码 :412-444） |
| 6+1 键 | 0xe20866/0xe208b4/0xe20902/0xe20954/0xe209a8/0xe209f4 LEA（sensitive_input/input_mask/label/word/suggest/content_security_risk_level）+0xe20b2c sensitive_pos |
| safe_model 段 | 伪代码 :522-623（safetyReplyMode 三态 + image_url 扫描 efaceeq/mapaccess "type"） |
| 48B 固定答 | 0x1128185 = "历史上下文存在违规，请新开会话。"（UTF-8 48B） |
| 拒绝库 | 0xe2052f genSplit；GetRandomRejectLibraryParam{Location,TenantId,LabelList,Evidences,App}（伪代码 :794-804） |

## 证据分级
E1 常量与静态模板全解（5×0xb0 模板 + 48B 串 + 5 阶段策略词）；E2 asm/伪代码逐坐标（1195 指令全段锚定）；E3 DB 边（5 入边 + 出边 75 直呼）；E5 三方一致；接口槽位 s.sensitiveWord fun[3]=UniSensitive（itab+0x30）/fun[4]=UniSensitiveImage（itab+0x38）（0xe220d1+0xe220db / 0xe221fa），s.admManageApi fun[0]=GetKeyInfo（0xe20de6 [itab+0x18]），s.randomRejectLibrary.GetRandomRejectLibrary（伪代码 :789 Ghidra itab 名解析），sensitive_word_repo 包级 GetRandomSensitiveAnswerReply ×2（0xe20c24/0xe217b7）。

## 未决问题（置信声明）
1. 归并 switch 的 "white_answer" 分支只记索引不聚合 hitQ（伪代码 :385-388 puVar31=puVar25 赋值链）——白名单答内容仅经 final.Reply 上抛 → asm A；语义 B。
2. SensitiveRst 各字段精确名/偏移全表（DWARF 已证 SensitiveInput/InputMask/Label/Word/Suggest/RiskLevel/Evidences/Err/ErrCode/IsHistory/HitAction/Reply）→ E1 专项收口（偏移 A；全名 C）。
3. GetRandomRejectLibraryResponse.StatusCode 语义域（freq_limit_info_repo，MOD-028 族未分析）→ 仓储批。
