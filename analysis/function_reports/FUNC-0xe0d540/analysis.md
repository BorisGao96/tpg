// analysis.md — P06-B13 组 A 语义分析（人工分析，非工具输出）
# FUNC-0xe0d540 — `chat_service.(*service).processMainNotStream`（非流式主核；2401 指令）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (s *service) processMainNotStream(c gin_core.Context, params CompletionsParam, reply encoding/json.RawMessage) (encoding/json.RawMessage, error, int)`（返回最终应答 JSON/err/errCode——与流式版 void 相反，错误经返回值上抛 doProcessQuestionNotStream） |
| 源位 | service_completions.go:2215（DWARF） |
| 指令数 | 2401（entry 0xe0d540，end_va_exclusive 0xe108da=末条指令 0xe108d5+5B，body 13210B；master pclntab 槽位 13216B 含填充，两口径并存） |
| 调用方（DB 确定边，仅 2 条） | doProcessQuestionNotStream FUNC-0xe108e0 @0xe114b3、@0xe11672（C 组并行分析中） |
| CALL 统计 | 直呼 200 CALL（47 唯一目标）全部 e8 rel32 自证 ✓（200/200 零失败）；接口间接 CALL 18：Context.Set×16（itab fun+0x170，ART-P06-094 slot 43）+ admManageApi.GetModelConfig×1（CALL R8 @0xe0d628，itab fun+0x20）+ potApi.GetResult×1（CALL R11 @0xe0fba0，itab fun+0x18）；ReportAgentBehavior 为 CALL R11 @0xe0df5b（同流式版接口） |

## 与流式版 processMain（FUNC-0xe07040）逐段差异对照表

| 维度 | processMain（流式） | processMainNotStream（本函数） |
|---|---|---|
| 输入 | replyChan 事件流（chanrecv2 主循环） | 一次性 RawMessage reply（Unmarshal@0xe0d5c3→OpenaiNotStreamResponse，Choices[].**Message** 而非 Delta） |
| 返回 | void（goroutine，副作用=Publish） | (RawMessage, error, int)——完整应答 JSON 返回调用方 |
| SSE 转发 | es.Publish/getStream+等流环 300×10ms+ [DONE]（×10 Publish） | **无任何 Publish/getStream**（0 条 sse 出边，DB 证实） |
| 缓冲 | bufferData 增量缓冲+阈值冲刷（CMP 0x14） | 无缓冲 |
| 模型配置 | —（模型调用在上游 goroutine） | **GetModelConfig**@0xe0d628（usePot 判定）+**potApi.GetResult**@0xe0fba0（content 含 "<<" 且 ">>" 时取 PotVarString("all_outputs")@0xe0fbc8 回填 Message.Content；pot 错误→Role="assistant"+Content=兜底 141B 的错误应答@0xe0ff17-0xe0ff2c+`Info("completions response:",兜底)`@0xe1016f/0xe10186→return json）——**流式版无 pot 链路** |
| 多 Choice 聚合 | 单事件单 Choice 处理 | Choices 循环：reply 按 `"|"` 连接（0xe0d88d-0xe0da99 concat），Content=="" 跳过（efaceeq 空串@0xe0d920 比较 0x1af1490），reasoning/content 双累加 |
| token 取数 | intid.Prompt/Completion/CacheHit + getCompletionTokens | getTraceFieldDataInt("completion_tokens"/"prompt_tokens"/"total_tokens")@0xe0e345-0xe0e397 + intid 族 + PotVar 0xd18340 |
| tool_calls | 分片累积 accumMap→drain→审计 | Message.ToolCalls 直接整体审计：GetCnf@0xe0ddd5+abilityList（defaultBehaviorAuditAbility 兜底）+"assistant"@0xe0df4b 前后（LEA 0x10f6ffe）+**ReportAgentBehavior@0xe0df5b**（行为串 "PRE_TOOL"@0x10f5b3f 8B）→`c.Set("behavior_pre_tool",trace)`@0xe0e12c；**BLOCK→阻断应答**（Content=ActionMsg‖Reason，FinishReason="content_filter"@0xe0e...串，Role=assistant）+Set reply_rst/http_res→`Info("completions response: tool_call blocked by agent behavior moderation")`（hdr[0]@0x1af3fb0 LEA@0xe0e7a6，1 参）→return json |
| 敏感审计 | 每 4 事件增量+掩码按 rune 重排回缓冲 | 一次性：contentAuditEnabledForContext@0xe0e80d→**processSensitiveAnswerNewForNotStream**@0xe0e860→(isHit,isMask,replyNew,errCode,err)；err→Set status/http_code/reply_rst(getErrorEventDataFromErrCode@0xe18fe0)@0xe0edxx→return (nil,err,errCode)；isHit→组 content_filter 应答（Content=兜底 141B@0x1af3fe0，Set reply_rst@0xe0edb8，双 log hdr[1]+hdr[3]@0xe0eefd/0xe0ef14）→return json；isMask→reply 整体替换为 replyNew（0xe0f2xx） |
| 首字指标 | interface_first_word_cost/output_delay_cost+LatencyLog | **无**（非流式无首字概念） |
| c.Set 键 | behavior_pre_tool/status/http_code/reply/reply_rst/reasoning_content/http_res/interface_first_word_cost/output_delay_cost | behavior_pre_tool/status/reply/reply_rst/reasoning_content/http_res（无 http_code 常量 Set？——有：审计 err 路径 Set http_code@0x1af1148；无首字两键） |
| 终止保证 | Publish [DONE]+100ms Sleep | 直接 return JSON（调用方写 HTTP 响应） |

## 分段表（段锚点法；逻辑分段，锚点已验证）

| 段 | 起始锚点 | 主题 | 关键调用/写入 | 分支出口 |
|---|---|---|---|---|
| S0 序言+解析 | 0xe0d540 | 参数落栈；newobject OpenaiNotStreamResponse@0xe0d594→`json.Unmarshal(reply)`@0xe0d5c3→response；`intid.RealModelString`@0xe0d5d8；duffzero@0xe0d5ef | Unmarshal | — |
| S1 模型配置 | 0xe0d628 | **admManageApi.GetModelConfig**（CALL R8@0xe0d628，itab fun+0x20）→(ModelConfigData,err,errCode)；err→return(nil,err,errCode)@0xe0d64a-0xe0d66d duffcopy 前；usePot=cfg 布尔字段 | GetModelConfig | err→直接上抛 |
| S2 pot 链路（流式版无） | 0xe0d72a（LAB 锚） | usePot && Message.Content 含 "<<"（strings.Index——物理实现于 0xe10407/0xe10647 双 Site，编译器共享块）且含 ">>"：展平 Content→**potApi.GetResult**（CALL R11@0xe0fba0，itab fun+0x18，入参 c+内嵌串）→err→**pot 错误应答**：组 OpenaiNotStreamResponse{Role="assistant"@0xe0ff17,Content=兜底 141B@0xe0ff2c,Usage=getTraceFieldDataInt 三元+intid@0xe0fd57-0xe0fe03}→Set reply_rst=兜底@0xe10025+http_res→双 log@0xe1016f/0xe10186（hdr[1]+hdr[3]）→return json；ok→`PotVarString("all_outputs")`@0xe0fbc8→非空则覆写 Message.Content@0xe0f??? | potApi.GetResult、PotVarString 0xd18340 | pot 错误→错误应答终止 |
| S3 多 Choice 聚合 | 0xe0d920 | Choices 循环（duffcopy_004746c2@0xe0d86b）：reply=join(Content 展平值, "|"@idx>0)；Content 为 string 且 efaceeq==""（0x1af1490 零值 iface）→跳过累加；reasoningContent=concat(ReasoningContent)；logInfo/logInfoForTokenNum 累加 | efaceeq@0xe0d920、concatstring2 族 | — |
| S4 trace 基线 | 0xe0dc17 | c.Set status="0"/reply/reasoning_content（0x170 站点 0xe0dc17/0xe0dc5b/0xe0dca0）+`getCompletionTokens`@0xe0dcf7 | — | — |
| S5 tool_calls 审计 | 0xe0ddd5 | Message.ToolCalls 非空→`config.GetCnf`@0xe0ddd5→abilityList（nil→defaultBehaviorAuditAbility）→assistantMsg{Role="assistant",ToolCalls,Content}（newobject Message 数组@0xe0de92+wbMove@0xe0dec0/0xe0dfb1+duffcopy@0xe0deea/0xe0dfd3）→**ReportAgentBehavior CALL R11@0xe0df5b**→trace{Payload,Action,HitInfo=Reason,RiskType,RiskLevel}（newobject@0xe0df75）→`c.Set("behavior_pre_tool",trace)`@0xe0e12c；**BLOCK**→阻断应答（Content=ActionMsg‖Reason@0xe0e...，FinishReason="content_filter"，Role=assistant@0xe0e111 LEA 0x10ff588 邻区）+Usage(getTraceFieldDataInt@0xe0e345+intid)→Set reply_rst@0xe0e672+http_res@0xe0e6f7→Marshal→`Info(hdr[0] 1 参)`@0xe0e7a6 区→return json | ReportAgentBehavior、GetCnf | BLOCK→阻断应答终止 |
| S6 敏感审计 | 0xe0e80d | contentAuditEnabledForContext@0xe0e80d→**processSensitiveAnswerNewForNotStream**@0xe0e860→(isHit,isMask,replyNew,errCode,err)：err→ContextIsNil@0xe0e8c8→Set status/http_code(500)/reply_rst(getErrorEventDataFromErrCode@0xe0f017/0xe0f0e1)→log→**return (nil,err,errCode)**@0xe0f0e1 后；isHit→组 content_filter 应答（Content=兜底@0xe0ecac/0xe0edb8，双 log@0xe0eefd/0xe0ef14+0xe0f145）→return json；isMask→reply=[replyNew]（local_a70/ba8 替换@0xe0f2xx） | processSensitiveAnswerNewForNotStream 0xe23680 | err 上抛/isHit 终止 |
| S7 终态 trace+返回 | 0xe0e991（LAB 锚） | !ContextIsNil→Unmarshal(reply 或 replyNew)@0xe0e90f→tmpReplyRst 展平→`c.Set("reply_rst",tmpContent)`@0xe0ee46+`reasoning_content`@0xe0efda+`http_res`@0xe0f00d+log(1 参 trace)；LAB_00e0f107：`Info("completions response:",reply)`（hdr[1]@0xe0f145 邻区）→**return (reply, nil, 0)** | Unmarshal、Set×3 | 正常返回（唯一正常出口） |

## 主流程叙述

单发式主核：拿到上游（doProcessQuestionNotStream.func3→processModelGenerateNotStream→GetResultNotStream，本批 FUNC-0xe03ee0 已证）产出的完整 reply JSON 后，依次过 **模型配置（pot 决策）→pot 变量链路（可选）→多 Choice 聚合→tool_calls 行为审计（BLOCK 即断）→输出侧敏感词审计（isHit 即断，isMask 整体替换）**，终态补齐 trace Set 与日志后把最终应答 JSON 返回调用方。安全闸语义与流式版一致，但审计粒度从"每 4 事件增量"退化为"一次性整体"，且无首字/时延指标（无流式时间轴）。

## 常量解码表（E1，与流式版共享去重存储）

0x10f6ffe="assistant"；0x10f5b3f="PRE_TOOL"(8B)；0x10ff588="behavior_pre_tool"(16B)；0x1af3fb0=hdr[0]"completions response: tool_call blocked by agent behavior moderation"(68B)；0x1af3fc0=hdr[1]"completions response:"(21B)；0x1af3fe0=hdr[3] 兜底答案 141B；0x1af1490=16 零字节（空串 iface 比较基准）；0x1af1148=int 500。`"<<"`/`">>"`(2B)、`"all_outputs"`(11B)、`"content_filter"`(14B)、`"completion_tokens"/"prompt_tokens"/"total_tokens"`(17/13/12B) 为指令内嵌串。

## 被调清单（跨组函数）

processSensitiveAnswerNewForNotStream 0xe23680@0xe0e860（唯一业务被调核心）；getTraceFieldDataInt 0xe19120（×9）；getErrorEventDataFromErrCode 0xe18fe0（×2）；getCompletionTraceLogData 0xe19380（×5）；getCompletionTokens 0xe25480@0xe0dcf7；contentAuditEnabledForContext 0xdf5440@0xe0e80d；config.GetCnf 0xd17160@0xe0ddd5；util.ContextIsNil（×4）；intid.*（RealModel 0xd1b1e0、PotVar 0xd18340、RequestId 0xd17720、RequestModel 0xd17960、ParamMessageOuter 0xd17de0、ResponseDatasetsInfo 0xd17ec0、Created 0xd187e0、PromptTokens 0xd1a520、PromptCacheHit 0xd1a5e0）；log.NewLogger 0xd1b960（×9）；zap.Info 0xad4940（×9）；strings.Index 0x515200（×2）；json.Unmarshal/Marshal/Valid。**无 sse.\* 出边**（DB 证实，与流式版最大结构差异）。

## 未决问题（置信声明）

1. GetModelConfig 第二参（栈上传入串，Ghidra in_stack_f110/f118）的语义（realModel?）——asm A，命名 C，留 adm_manage 仓库批次互证。
2. pot 链路 "<<"..">>" 定界协议与 PotVarString("all_outputs") 的业务语义（外部 pot 推理服务变量回填）——asm A，协议意图 B。
3. isMask 时 replyNew 直接替换 reply 后不再回写 response 结构，Usage/Messages 维持原值——降级一致性留 P10（asm A）。
4. S2 pot 错误应答不携带 FinishReason（与 BLOCK/sensitive 应答不同）——asm A，意图 C。

## 证据分级

E1 常量 9 项原图解码；E2 asm 2401 指令逐锚点+伪代码（decompile=OK）；E3 DB v1.2 确定边 200 直呼+2 入边+18 间接调用点；E5 asm/伪代码/DB 三方一致+与 FUNC-0xe07040 结构互证。
