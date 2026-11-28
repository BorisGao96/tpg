// analysis.md — P06-B13 组 C 语义分析（人工分析，非工具输出）
# doProcessQuestionNotStreamForEvaluate（MOD-033 chat_service 非流式评测编排核心，六核之一）

## 身份
| 项 | 值 |
|---|---|
| 源位 | service_completions.go:2570 |
| 指令数 | 1044（entry 0xe12300，排他端 0xe13aaa，body 6058B；槽位 6080B） |
| 反编译 | OK；本核 CALL 116 条==DB 集合精确相等 |

## 骨架段表
| 段 | 坐标 | 语义 |
|---|---|---|
| S1 参数拷贝 | 0xe12300 区 duffcopy 0x47468a（22 字段 MessageForEvaluate）| |
| S2 模型参获取 | 0xe12353 getModelParamForEvaluate(0xe15000，B 组) | err → 错误报告块（0xe124f0-0xe1264f：ContextIsNil→Set(status/http_code/reply_rst)+getErrorEventDataFromErrCode+NewLogger+TraceLog+Info）→ 信封直返 |
| S3 内容审核门 | 0xe123a0 contentAuditEnabledForContext(c,*params.ContentFilter) | 启用时进入 S4-S6 |
| S4 发送方映射表 | 0xe1242a/0xe12472 mapassign_faststr：sendTypeMap{"USER"→"user","BOT"→"bot"(0x10f2512)} | 本地 map |
| S5 消息改写循环 | Messages 遍历：SenderType 经 mapaccess1_faststr 重映射 → growslice 追加 Message | |
| S6 敏感问题核 | 0xe1286b processSensitiveQuestionNew(0xe1ffe0，D 组) | 返回 (isHit string, replySensitive OpenaiForEvaluateResponse, err, errCode)；err → 报告块+信封 |
| S7 命中分发 | isHit=="reject"（memequal 0x656a6572/0x7463 @0xe128fd 区）→ 构造 OpenaiForEvaluateResponse{静态 0x113a986/0x8d,"success"} → 0xe12991 区 Marshal → 信封直返；isHit=="safe_model"（0x646f6d5f65666173/0x6c65 @0xe129c9 区）→ 0xe12996 getModelRedirect(0xe16060，E 组)("360gpt-turbo-32k-responsibility") → params.Model 重定向 | B11 敏感词/审核契约衔接 |
| S8 模型分发 | Model 前缀 "gpt"（memequal@0xe12ac5 区）→ self.openaiModel.GetResultNotStream（itab 间接）；含 "360GPT"/"360gpt"（memequal+strings.Index）→ self.soModel.GetResultNotStream；否则 content=nil（不发模型请求）| err → 报告块×2（0xe12e00-0xe12f61 两路） |
| S9 响应解析 | newobject→Unmarshal→OpenaiNotStreamResponse；Choices[0].Message.Content 类型开关（string 直取 / []interface{} 遍历 MessageForEvaluate 拼接（map string 与 map[string]interface{} 两形态，concatstring2）/其它→""）| efaceeq 空串判定 0xe131?? |
| S10 成功打点 | ContextIsNil→Set(status,"0")/Set(reply_rst)→0xe13224 getCompletionTokens | |
| S11 答案审核 | 0xe13244 contentAuditEnabledForContext → 0xe13280 processSensitiveAnswerNewForNotStream(0xe23680，D 组)；err → 报告块+信封；isHit → 构造 OpenaiForEvaluateResponse{"success","success"} → Marshal → Info("completions evaluate response:",...) → 信封直返 | |
| S12 终帧 | Set(reply_rst) → NewLogger+TraceLog+Info ×2（0xe1356b/0xe13624 区）→ 构造 OpenaiForEvaluateResponse{content,"success","success"} → Marshal → 信封 (json,nil,0) | |

## 被调族
- B 组：getModelParamForEvaluate@0xe12353、getCompletionTraceLogData×6（0xe12600/0xe12bcf/0xe130c0/0xe1332c/0xe13590/0xe137e9）
- D 组：contentAuditEnabledForContext×2、processSensitiveQuestionNew@0xe1286b、processSensitiveAnswerNewForNotStream@0xe13280——见 D 组
- E 组：getModelRedirect@0xe12996("360gpt-turbo-32k-responsibility" 硬编码)
- 本组：无（本核无闭包子函数——六核中唯一无派生闭包的两核之一，见矩阵）
- cs.getErrorEventDataFromErrCode×10（0xe18fe0；5 报告块×2 调用形态：Set 值 + 信封值）；pkg/log/zap 族；intid getCompletionTokens
- itab：self.openaiModel/self.soModel GetResultNotStream 间接分发；gin Set 槽位引 ART-P06-094

## 错误出口与信封
- 信封 (json.RawMessage, error, int)：成功=(OpenaiForEvaluateResponse.Marshal, nil, 0)；错误=(nil,err,code) 经 5 处报告块统一封套（每块=ContextIsNil 守卫+Set×3+NewLogger+TraceLog+Info+错误信封直返；getErrorEventDataFromErrCode 每块两次调用）。
- 报告块模板 ×5（getModelParam 错/model 两路 err/敏感答案 err/白答案?）——与 ForEval 变体逐一对应。

## 未决/证据
① GetResultNotStream 槽位号未解码（模型 repo 接口，非 gin 表）；② Choices[0] 类型开关中 map[string]interface{} 形态拼接的键序（map 迭代无序）对确定性输出的影响——P10 候选；③ "USER"/"BOT"→"user"/"bot" 映射表与上游 processMain 的消息构造耦合，A 组对照。
