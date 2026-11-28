// analysis.md — P06-B13 组 A 语义分析（人工分析，非工具输出）
# FUNC-0xe07040 — `chat_service.(*service).processMain`（流式主链路巨核，全程序最大函数；4712 指令）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (s *service) processMain(c gin_core.Context, params CompletionsParam, replySig chan struct{}, replyChan chan *sse.Event, streamId string)`（无返回值；goroutine 体，全部出口为日志+Publish 后 return） |
| 源位 | service_completions.go:1738（DWARF） |
| 指令数 | 4712（entry 0xe07040，end_va_exclusive 0xe0d525=末条指令 0xe0d520+5B，body 25829B；master pclntab 槽位 25856B=entry..next entry 含填充，两口径并存） |
| 调用方（DB 确定边，仅 2 条） | doProcessQuestionStream FUNC-0xe048e0 @0xe0564a、@0xe0592a（C 组并行分析中；两调用点均见 RBX=静态 itab 0x1b13918、RDI=replySig、RSI=replyChan、R8/R9=streamId、params 走栈传参——0xe055e8-0xe0564a 现场取证） |
| CALL 统计 | 直呼 440 CALL（69 唯一目标）全部 e8 rel32 自证 ✓（逐条 440/440 零失败，字节级复算）；接口间接 CALL 34：Context.Set×33（itab fun+0x170，槽位 43 引 ART-P06-094）+ admManageApi.ReportAgentBehavior×1（CALL R11 @0xe0c366，[RDX+0x78]→[+0x40] 双跳，目标不落本组）；DB 层另有 0 CALL_COMPUTED |

## 角色与上游契约（E3/E5）

processMain 是 **/v1/chat/completions 流式链路的消费-改发（consume-and-republish）主核**：由 doProcessQuestionStream（C 组，未落盘）在 goroutine 侧调用，从 `replyChan`（模型侧 goroutine 产出，生产者为 processModelGenerate→openaiModel/soModel `GetResult`，本批 FUNC-0xe034e0 已证其将 `(c, newModel, modelParams, replySig, replyChan)` 传入模型接口）逐事件接收 `*sse.Event`，做增量敏感词审计、tool_calls 聚合与行为审计、token/首字指标统计，再把（可能改写过的）OpenaiResponse JSON 事件经 `s.es.Publish(streamId, ev)` 转发给 SSE 服务端（app/pkg/r3labs/sse fork），最终以 `Publish([DONE])` 收尾。流读取侧（HTTP 响应写回）为 streamServerRun FUNC-0xe06ec0（由 doProcessQuestionStream.func5/6/7/9 启动，C 组范围）。

注意：**processMain 不直接调用 doProcessQuestion\* 六核**——调用方向为 Completions(0xdf5580)→doProcessQuestionStream(0xe048e0)→processMain（DB 确定边，与批次简报假设相反，已按 DB/asm 实证修正）。

## 分段表（段锚点法；反编译 OK，asm/伪代码/DB 三方一致 E5；物理块序经编译器重排，下表为逻辑分段，每段给出已验证 asm 锚点）

| 段 | 起始锚点 | 主题 | 关键调用/写入 | 分支出口 |
|---|---|---|---|---|
| S0 序言+初始化 | 0xe07040 | 栈检查(0xe0704a-0xe0705a, RSP-0x1150)→参数落栈(R8/R9→0x1358/0x1360, RAX/RBX/RCX→0x1330-0x1340, RSI(replyChan)→0x810)；`intid.ApiKeyShortString`@0xe070a0→apikeyShort；duffzero@0xe070ea+`fastrand`@0xe07103；状态位初始化 isFirst/modelFirstWordFlag=1、inToolCallMode=0、count=0、accumMap=nil、bufferData 空 | apikeyShort | — |
| S1 事件主循环头 | 0xe07267 | `runtime.chanrecv2`@0xe07267(replyChan,&ev)：**ok=false(通道关闭)→直接 return**；isFirst→`time.Now`@0xe072b7 记 modelFirstWordTime | chanrecv2 | 通道关闭→return（无副作用收尾） |
| S2 "message" 事件块（热路径） | 0xe07359 | 判别：ev 字段@+0x48(ptr)/+0x50(len) 字符串=="message"(len7，字节比较 0x7373656d/0x6761/'e')；`newobject(OpenaiResponse)`@0xe07359+`json.Unmarshal(ev.Data)`@0xe0738d→Choices[0].Delta.Content 展平（string 直取 / []interface{}→map[string]interface{} 值 concat，inputStr/val/val2）追加 reply；ReasoningContent 追加 reasoningContent；replyAndReasoningContent=两者拼接 | Unmarshal@0xe0738d、concatstring2 族(0xe07ec0/0xe083d2/0xe084c3…) | Choices.len==0→panicIndex 守卫 |
| S3 tool_calls 增量累积（冷块，物理 0xe0cd80-0xe0d300） | 0xe07df1 锚（newobject） | Delta.ToolCalls 非空→逐 tc：`mapaccess2_fast64`(accumMap,tc.Index) miss→`newobject(toolCallAccum)`+`mapassign_fast64`@0xe0cfe1；`mapaccess1_fast64`@0xe0d031 取 acc 后 tc.Function.Arguments **追加 acc.argsBuf**（strings.Builder 语义：addr!=&argsBuf→`gopanic("strings: illegal use of non-zero Builder copied by value")`@0xe0d1b6；growslice@0xe0d0c7+memmove@0xe0d109；panicunsafestring@0xe0ce8d/0xe0ce92）；置 inToolCallMode=1 | mapaccess2/mapaccess1/mapassign_fast64 | Builder 误用→panic |
| S4 tool_calls 终态：行为审计（冷块，物理 0xe0be80-0xe0c8xx） | 0xe0be80 | FinishReason=="tool_calls"(len10)→按 key 升序 drain accumMap→[]OpenaiMessageToolCalls（makeslice@0xe0be80+mapaccess2@0xe0bf40+growslice@0xe0c033+wbMove@0xe0c087）→`json.Marshal`@0xe0c140=toolCallsJson→`config.GetCnf`@0xe0c1f3 取 behaviorAbilityList（nil/err→defaultBehaviorAuditAbility 兜底）；组 assistantMsg（Role="assistant"@0xe0c173 LEA 0x10f6ffe）→**admManageApi.ReportAgentBehavior CALL R11@0xe0c366**→AgentBehaviorResponse；`newobject(BehaviorSecurityItemTraceStruct)`@0xe0c380→{Payload:[assistantMsg], Action, HitInfo=Reason, RiskType, RiskLevel=RiskLevelCode}→`c.Set("behavior_pre_tool",trace)`@0xe0c537（0x170） | ReportAgentBehavior(接口)、GetCnf、Marshal | Action=="BLOCK"(0x434f4c42+'K')→S5；否则 inToolCallMode 复位、count++ |
| S5 工具阻断出口 | 0xe0c599 区域 | blockMsg=(ActionMsg 非空?ActionMsg:Reason)；c.Set status="0"/reply/reply_rst/reasoning_content（0xe0c64c-0xe0c79b 五连）+`getCompletionTokens`@0xe0c754+http_res+`log.NewLogger`@0xe0c7ad+`getCompletionTraceLogData`@0xe0c7d2+Info；组 OpenaiResponse{Choices[1]{Content=blockMsg,FinishReason="content_filter"},Usage=intid 五元}→`Marshal`@0xe0cbf9→**Publish@0xe0ccda**→newobject [DONE]字节组(0x5b 44 4f 4e 45 5d)→**Publish@0xe0cd64**→`time.Sleep(100ms)`@0xe0cd6e（EAX=0x5f5e100@0xe0cd69）→`Info("completions response: tool_call blocked by agent behavior moderation")`（1 参，串表 hdr[0]@0x1af3fb0，LEA@0xe0cdd4，CALL 0xad4940@0xe0cdf3）→**RET@0xe0ce00**。modelFirstWordFlag==false 直跳本尾；true 时 break 回主循环→S7 等待环后再入本类尾 | Publish×2、Sleep | 阻断即终止（事件循环退出） |
| S6 内容审计门（每 4 个 message 事件或非 message 事件） | 0xe0757b | `contentAuditEnabledForContext(c,*flag)`@0xe0758e（flag=参数区 bool 指针解引用，MOVZX@0xe0757b）；reply 非空 && (事件非"message" ‖ (count&3)==0) 才进审计 | contentAuditEnabledForContext | 关/未到期→跳 S8 |
| S7 缓冲长度统计+敏感审计 | 0xe09fd5（LAB 锚） | 逐 bufferData 事件 Unmarshal@0xe09f39→countrunes(reasoning+content)→bufferDataLenArr；tmpAnswer=concat；**processSensitiveAnswerNewForStream**@0xe0a019→(isSensitive,isMask,maskData,errCode,err) | Unmarshal、countrunes@0xe0abd2 族、processSensitiveAnswerNewForStream | err→S7e；isSensitive→S7s；isMask→S7m |
| S7e 审计错误出口 | 0xe0a0c6 | c.Set status(=errCode)/http_code(500@0x1af1148)/reply/reply_rst(=getErrorEventDataFromErrCode)/reasoning_content/http_res（0x170 站点 0xe0a0c6-0xe0a22a）+NewLogger@0xe0a240+trace+Info@0xe0a2a7→**return**（直接退出，不发 [DONE]） | getErrorEventDataFromErrCode@0xe18fe0 | 进程级错误终止 |
| S7s 敏感命中出口 | 0xe0a04e | `sensitive_word_repo.GetRandomSensitiveAnswerReply`@0xe0a04e→randomReply；c.Set status="0"/reply/reply_rst(=replyRst+randomReply)/reasoning_content+getCompletionTokens@0xe0a1e3+http_res（0xe0a738-0xe0a880 Set 块）+log；组 OpenaiResponse{Content=randomReply,FinishReason="content_filter",Usage=intid 五元}(inputMessage=json.Valid 过的 ParamMessageOuter@0xe0a2f5-0xe0a38d、datasets=ResponseDatasetsInfo)→Marshal@0xe0a699→**modelFirstWordFlag==false→LAB_00e0a907 尾；true→LAB_00e0ab20 等待环** | GetRandomSensitiveAnswerReply | 敏感阻断终止 |
| S7m 掩码重排 | 0xe0ac07 | maskData 的 rune 数==ΣbufferDataLenArr 时（countrunes@0xe0ae1a/0xe0afa5/0xe0b0cd）：[]rune(maskData)（stringtoslicerune@0xe0ac07）按原事件 rune 边界切片回填——逐事件 Unmarshal@0xe0acc0→ReasoningContent 空?替换 Delta.Content:替换 ReasoningContent（slicerunetostring@0xe0ae74/0xe0b000）→逐事件 `Marshal`@0xe0af05 **原地写回 bufferData[i].Data**（后续正常通道原样发布） | slicerunetostring、Marshal | rune 总数不匹配→不重排 |
| S8 非 message 事件缓冲 | 0xe07696 | **appendBufferData**@0xe07696→(新 bufferData,err) | appendBufferData | err→S8e |
| S8e 缓冲错误出口 | 0xe07f21 | ContextIsNil@0xe07f21→getCompletionTokens@0xe07f62/0xe07fe7；inputMessage(ParamMessageOuter→stringtoslicebyte@0xe078e0+json.Valid@0xe078e5)/datasets；组 OpenaiResponse{Choices[1]{Delta.Content=**流式兜底答案 45B"解题过程出现错误，请重新生成。"**@0xe082da LEA 0x1af3fd0（hdr[2]，与 replyRst 附加语同串去重；P06-B13 复审 P2-c 修正——初版误标 141B，141B 属 NotStream 系）},Id=RequestId@0xe08117,Model=RequestModel@0xe08140,Created@0xe080fa,Usage=PromptTokens±CacheHit 五元@0xe08165-0xe08220}→Marshal@0xe08405→**Publish@0xe0848f**；replyRst+="解题过程出现错误，请重新生成。"（45B@0x1125680）；c.Set status="0"/reply/reply_rst/reasoning_content/http_res（0xe08537-0xe08648）→[DONE] Publish@0xe0874c+Sleep@0xe08756→`Info("completions response:",replyRst)`（hdr[1]@0x1af3fc0 LEA@0xe08799）→return | Marshal/Publish | 错误应答终止 |
| S9 冲刷判定 | 0xe07700 | `CMP RBX,0x14`@0xe07700：len(bufferData)≤20 && (*auditFlag ‖ len≤1)→仅累积不发布；否则→S10 | — | — |
| S10 逐段发布（modelFirstWordFlag 时含首字指标） | 0xe0777d（LAB 锚） | Unmarshal bufferData[len-1]@0xe077c6→replyRst+=Content；首字（modelFirstWordFlag）：inputMessage/datasets 组装（0xe078e0-0xe080cd）+Usage{CompletionTokens=1,PromptTokens±CacheHit}+`interface_first_word_cost`(InitTime→now ms, convT64@0xe07c03)+`output_delay_cost`(modelFirstWordTime→now ms@0xe07c54)+`prometheus.LatencyLog("Completion First Res",apikeyShort,ms)`@0xe07dba（20B 名@0x1103cc8）→**等流环**：300×`Sleep(10ms)`+`es.getStream(streamId)`@0xe08860（CMP RDX,0x12c@0xe08820）→Publish→modelFirstWordFlag=false、bufferData 弹出末事件 | convT64/Time.Sub/LatencyLog/getStream/Publish | — |
| S11 "end" 事件收尾 | 0xe08b5f（LAB 锚；判别 ev+0x50==3 且 =="end"） | ContextIsNil→getCompletionTokens；逐 bufferData 事件回放循环（Unmarshal@0xe08be8→replyRst+=Content）：**末事件或首字**时补 Usage(Prompt/Completion/CacheHit 五元)+Messages/Context→Marshal@0xe08fe3/0xe09950→Publish；首字事件：Set `interface_first_word_cost`/`output_delay_cost`@0xe090bb/0xe09135+LatencyLog@0xe09244+等流环(0xe09ba0/0xe09c0d+getStream@0xe09bda/0xe09c48)；循环毕首字残留→同指标再记@0xe093xx | getCompletionTokens、Publish | — |
| S12 正常收尾 | 0xe092c8（LAB 锚） | c.Set status="0"/reply/reply_rst/reasoning_content/http_res+log Info(1 参 trace)（0xe0a738-0xe0a8f9 区块）；*finalFlag（参数区第 2 个 bool 指针）非空且 *finalFlag→组**空 Choices 终响应**{Id,Model,Created,Usage 五元,Choices=array=&runtime.zerobase len0}→Marshal→Publish→httpRes+=；[DONE] Publish@0xe09ac0+Sleep@0xe09aed+`Info("completions response:",replyRst)`（hdr[1]@0xe09b30）→return | Publish、Marshal | 正常终止（唯一全员通过的出口） |

## 主流程状态机叙述

`for ev := range replyChan` 主循环（S1）按 SSE 事件名分派：**"message"**（S2-S7：模型增量→reply/reasoning 累加；tool_calls 分片进 accumMap，遇 FinishReason=tool_calls 聚合并送行为审计，BLOCK 即以 content_filter 兜底收尾；缓冲每满 21 条或流控标志放宽时逐段转发，首段附首字时延三指标）→**"end"**（S11-S12：停止接收新模型事件，按原缓冲顺序回放补 Usage 后转发，发终响应与 [DONE]）→**其他事件**（S8-S10：appendBufferData 入缓冲，出错即以兜底答案终止）。安全面三道闸独立于主通道：①输入侧审计开关在 processMain 之前的链路（preReportUse/doProcessQuestion 前置，C 组/B12-E 组范围）；②输出侧每 4 个 message 事件全量敏感词审计（S7），命中即整段替换为随机敏感回复；③工具调用经 adm_manage 行为审计（S4），BLOCK 即阻断。所有终止路径（除审计 err）都保证 `[DONE]` 事件发布+100ms 缓冲后退出，保证客户端 SSE 正常收尾。

## c.Set 键清单（33×itab fun+0x170，键为 asm 解码字符串）

`behavior_pre_tool`(17B, *BehaviorSecurityItemTraceStruct)；`status`(string)；`http_code`(int, 500@0x1af1148 / 命中 0x2795/0x279f/0x27a2 族时 429@0x1af1150)；`reply`/`reply_rst`/`reasoning_content`/`http_res`(string×4)；`interface_first_word_cost`(25B, int64 ms)；`output_delay_cost`(17B, int64 ms)。

## 常量解码表（E1，原图字节）

| 坐标 | 值 |
|---|---|
| 0x10f6ffe(9B) | `"assistant"`（行为审计 assistantMsg Role） |
| 0x1125680(45B) | `"解题过程出现错误，请重新生成。"`（缓冲错误 replyRst 附加语） |
| 0x1103cc8(20B) | `"Completion First Res"`（LatencyLog 指标名） |
| 0x1af3fb0(串表 hdr[0]) | `"completions response: tool_call blocked by agent behavior moderation"`(68B) |
| 0x1af3fc0(hdr[1]) | `"completions response:"`(21B) |
| 0x1af3fd0(hdr[2]) | 45B 中文（同 0x1125680 去重存储）＝S8e 错误应答 Delta.Content（流式兜底答案，LEA@0xe082da） |
| 0x1af3fe0(hdr[3]) | 141B 兜底答案（"作为一个人工智能语言模型，您这个问题我暂时无法回答，但您可以问一些其他问题，我会努力帮您解决。"）——**本函数 0 条 LEA 未引用**，属 NotStream 系（processMainNotStream@0xe0ecac/0xe0edb8/0xe0ff2c/0xe10025 及 ForEvaluate/Eval），此处仅作串表区分注记 |
| 0x1af1148 / 0x1af1150 | int 500 / 429（http_code 兜底/限流） |
| 0x10ff588(16B) | `"behavior_pre_tool"` |
| [DONE] 字面 | 字节序 0x5b 0x44 0x4f 0x4e 0x45 0x5d="[DONE]"（newobject(6)+逐字节赋值，非串引用） |

## 被调清单（跨组函数，全 DB CALL_DIRECT，坐标自证）

sse.Publish 0xd30ee0（×10）；sse.getStream 0xd31100（×5）；appendBufferData 0xe25f60@0xe07696；processSensitiveAnswerNewForStream 0xe25400@0xe0a019；getCompletionTokens 0xe25480（×4）；getCompletionTraceLogData 0xe19380（×5）；contentAuditEnabledForContext 0xdf5440@0xe0758e；sensitive_word_repo.GetRandomSensitiveAnswerReply 0xd47640@0xe0a04e；config.GetCnf 0xd17160@0xe0c1f3；util.ContextIsNil 0xd174c0（×8）；intid.*（ApiKeyShort 0xd1ad60、RequestId 0xd17720、RequestModel 0xd17960、ParamMessageOuter 0xd17de0、ResponseDatasetsInfo 0xd17ec0、Created 0xd187e0、InitTime 0xd18a20、PromptTokens 0xd1a520、PromptCacheHit 0xd1a5e0、CompletionTokens 0xd1a8e0）；log.NewLogger 0xd1b960（×9）；zap.Info 0xad4940（×9）；prometheus.LatencyLog 0xcf9c60（×3）；json.Unmarshal/Marshal/Valid 0x51b400/0x521c60/0x52b3a0。preReportUse（0xdff2e0）与 getModelParam（0xe16380）**不在本函数被调中**（分属 doProcessQuestion\* 与 processModelGenerate，DB 边证实）。

## 未决问题（置信声明）

1. replySig（DWARF 第 3 参，RDI）在本函数体内未见消费点——疑为签名对称占位（与 processModelGenerate 同形）；asm A、意图 B，留 P10。
2. S7m 掩码重排要求 maskData rune 数与缓冲 rune 总数严格相等，不等的静默不重排——降级语义确认留 P10 行为对照（asm A，意图 C）。
3. S12 空 Choices 终响应的触发条件字段（参数区第 2 个 bool 指针）语义命名（疑似 CompletionsParam 字段，名待 B12-E 组 Completions 分析互证）——asm A，命名 C。
4. ReportAgentBehavior 接口实现在 adm_manage_api_repo，本组只证调用契约（入参 c+assistantMsg+abilityList+两 string，出参 AgentBehaviorResponse+err）；其语义归该仓库批次。asm A。
5. fastrand@0xe07103 的精确用途（hiter 种子 or 随机化）未单独考证——E2 A，意图 C。

## 证据分级

E1 常量 11 项原图解码；E2 asm 4712 指令逐锚点+伪代码（decompile=OK，Ghidra 12.2）；E3 DB v1.2 确定边 440 直呼+2 入边+34 间接调用点（asm 复核）；E5 asm/伪代码/DB 三方一致。接口槽位 fun+0x170=Context.Set 引 ART-P06-094（slot 43）。
