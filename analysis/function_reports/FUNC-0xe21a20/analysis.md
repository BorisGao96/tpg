// analysis.md — P06-B13 组 D 语义分析（人工分析，非工具输出）
# FUNC-0xe21a20 — `processSensitiveQuestionNew.func1`（逐片检测协程）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (s *service) processSensitiveQuestionNew.func1(i int)`；闭包捕获 wg/c/safetyReplyMode *string/s/safeReplyEnabled *bool/isSafetyReplyModelAdrNull *bool/textNum/splitIdx/splitIdxImg/questionAllArr []string/imgUrlArr []string/sensitiveRst []SensitiveRst |
| 源位 | service_completions.go:3935（DWARF；func1.1 :3936） |
| 指令数 | 1173（entry 0xe21a20，body_end(excl) 0xe23545，body 6949B；master 槽位 6976B，两口径并存） |
| DB 直呼入边 | 0（经 func2 跳板 newproc） |

## 语义（伪源码重建；asm+伪代码一致，E5）
```go
defer processSensitiveQuestionNew_func1_1()          // panic 守卫 + wg.Add(-1)（开放式 defer）
time.Sleep(time.Duration(i) * 20ms)                  // 错峰：i*20000000ns @0xe21b57
imageAbilityStage := map[string][]string{            // 0xe21b95 makemap_small
    "image": {"IMG-01"(6B@0x10f294a)},
    "ocr":   {"SW-01"(5B@0x10ef2af)},
}
if !intid.IsPrivateBool(c) {                         // 私有化门 @0xe21cb9
    cfg := config.GetCnf()                            // @0xe21d13
    if cfg.<field> == 0 {                             // 0xe21d?? 判空
        _ = intid.AisgApiKeyString(c)
        if k, ok := cfgMap[<key>]; ok { ... }         // mapaccess2_faststr @0xe21d84/0xe21e11
        if resp := s.admManageApi.GetKeyInfo(c, <aisgKey>); ok { ... }
        if routes := s.admManageApi.GetModelRoute(c); err == nil {
            if routes["zhinao"][env.Active()] == "" { *isSafetyReplyModelAdrNull = true }   // mapaccess×2 + env.active
        }
    }
}
var result sensitive_word_repo.UniResult; var err error; var errCode int
if i-textNum < len(imgUrlArr) {                       // 图像片（0xe220c3 JNC 分支）
    result, err, errCode = s.sensitiveWord.UniSensitiveImage(c, imgUrlArr[i-textNum], imageAbilityStage, ...)   // fun[4] itab+0x38，CALL @0xe22236
} else {                                              // 文本片
    result, err, errCode = s.sensitiveWord.UniSensitive(c, "tpg_api_1"(9B@0x10f702b), questionAllArr[i], textAbilityList=["SW-01","LLM-01"], ...)   // fun[3] itab+0x30，CALL @0xe22124
}
if err != nil {
    sensitiveRst[i] = SensitiveRst{Err: err, ErrCode: errCode}    // duffzero SensitiveEvidences 后写（伪代码 :585）
    return
}
switch result.Level {
case "REJECT":
    sensitiveRst[i] = SensitiveRst{HitAction: "reject", Reply: sensitive_word_repo.GetRandomSensitiveAnswerReply(),   // @0xe223f8
                     Question: join(questionParts,"|"), Words: join(...), Level 原文...}     // 模板 0x1b0b820
case "REVIEW":
    if intid.PromptTokensInt(c) > 30999 {
        c.Set("is_safety_model_prompt_oversized"(32B@0x1114005), <值>)   // fun[43] @0xe228a2
        sensitiveRst[i] = {HitAction: "none", ...}                       // 模板 0x1b0b980
    } else {
        sensitiveRst[i] = {HitAction: "safe_model", ...}                 // 模板 0x1b0b8d0
    }
case "DATAMASK":
    sensitiveRst[i] = {HitAction: "data_mask", Mask 字段, ...}           // 模板 0x1b0ba30
case "OBSERVE":
    sensitiveRst[i] = {HitAction: "observe", ...}                        // 模板 0x1b0bae0
case "PASS":
    sensitiveRst[i] = {HitAction: "none", ...}                           // 模板 0x1b0b980
default:
    sensitiveRst[i] = SensitiveRst{Err: nil, ErrCode: errCode}           // 与 err 形同（Err 空）
}
```

## Level→HitAction 矩阵（静态模板 + 伪代码分支双证）
见主函数报告「HitStrategy 矩阵」表；本函数为唯一写入方。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 错峰 | 0xe21b57 time.Sleep（乘数 20000000=20ms，伪代码 :315） |
| 能力表 | "IMG-01"/"SW-01"/"LLM-01" LEA 0xe21bbe/0xe21c42/0xe21d??；mapassign_faststr ×5 |
| 私有化门 | 0xe21cb9 IsPrivateBool；0xe21d13 GetCnf；duffcopy_004742f8(320B cfg) |
| 路由核 | GetKeyInfo + GetModelRoute + env.active（伪代码 :474-499）；zhinao 键 mapaccess1 |
| 双仓调用 | fun[3] UniSensitive CALL @0xe22124（text）；fun[4] UniSensitiveImage CALL @0xe22236（image）；s.sensitiveWord=service+0x38/0x40（0xe220d1/0xe220d6） |
| 超限键 | 0xe22888 LEA 0x1114005(32B) "is_safety_model_prompt_oversized"；Set @0xe228a2 |
| defer | 入口 func1.1 装配（LEA 0xe23560 @0xe21b25）；8 个出口块各自 flag 清零+wg.Done 形（IND RAX @0xe223b0 等 ×8） |

## 证据分级
E1 常量全解（能力表/阶段键/32B 超限键）；E2 asm/伪代码逐坐标；E3 DB 边（出边 94 直呼）；E5 三方一致；接口槽位 UniSensitive fun[3]/UniSensitiveImage fun[4]（itab 偏移实证）。

## 未决问题（置信声明）
1. textAbilityList ["SW-01","LLM-01"] 与 imageAbilityStage 的键控语义（"image"/"ocr" 键 vs 数组通道名）→ asm A；能力字典全义 C（MOD-028 仓储批）。
2. UniSensitive/UniSensitiveImage 入参完整形状（第 4-6 参）→ 仓储批（槽位/寄存器 A；结构 C）。
