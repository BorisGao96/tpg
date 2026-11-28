// analysis.md — P06-B13 组 C 语义分析（人工分析，非工具输出）
# doProcessQuestionForEvaluate（MOD-033 chat_service 流式评测编排核心，六核之一）

## 身份
| 项 | 值 |
|---|---|
| 源位 | service_completions.go:645 |
| 指令数 | 2134（entry 0xdf9040，排他端 0xdfbbdf，body 11167B；槽位 11168B） |
| 反编译 | OK；本核 CALL 148 条==DB 集合精确相等（+10 处 itab 间接分发 CALL RDX/CALL RCX 不入直呼表） |

## 骨架段表
| 段 | 坐标 | 语义 |
|---|---|---|
| S1 参数拷贝+通道创建 | 0xdf9094 newobject(*params)/0xdf90c0 wbMove/0xdf90ea duffcopy 0x47468a → makechan×5 @0xdf9100/0xdf9111/0xdf912a/0xdf9140/0xdf9156 | 22 字段参数拷贝（MessageForEvaluate 模型参）+5 通道（评测流事件通道族） |
| S2 派生模型流 goroutine | 0xdf916a newobject(closure)→funcval=0xdfbbe0 @0xdf916f → newproc @0xdf9220 | func1=模型流发起核（见 func1 节） |
| S3 事件消费主循环 | 0xdf9276 selectgo → 0xdf932c chanrecv2 | select 双通道接收模型流事件 |
| S4 事件解析 | 0xdf93ad newobject → 0xdf93e1 json.Unmarshal | sse 事件载荷 → OpenaiForEvaluateResponse 结构 |
| S5 内容审核门 | 0xdf9510 contentAuditEnabledForContext(0xdf5440，D 组) → 0xdf9589 processSensitiveAnswerNewForStream(0xe25400，D 组) → 0xdf9631 growslice 追加 | 增量答案审核+累积 |
| S6 事件二次解析 | 0xdf96a4/0xdf96e0 json.Unmarshal | choices 增量解析 |
| S7 白答案回退 | 0xdf9c65 GetRandomSensitiveAnswerReply(0xd47640，sensitive_word_repo) | 命中敏感词白答案 |
| S8 结果发布×3 | Publish @0xdf9a78/0xdf9df6/0xdfa8eb（r3labs/sse 0xd30ee0）| SSE 向客户端增量发布 |
| S9 打点/日志族 | ContextIsNil+FormatInt+convTstring→Set("success"/"status"/"reply"/"reply_rst"/"c"/"http_code")×多组（0xdf99bb-0xdf9f45 串区）+ NewLogger/getCompletionTraceLogData/Info @0xdf9be0-0xdfa1e7 | 响应字段逐项入 gin context + 全量 trace 日志（B 组 getCompletionTraceLogData 语义衔接） |
| S10 映射归并循环×8 | 0xdfa30a-0xdfba61 区（duffzero 0x47438b+mapiterinit/mapiternext/concatstring2/panicIndex）| map[string]X 遍历拼接（choices/message/tool_calls 多形态归并，8 处同构循环） |
| S11 stop 处理 | "stop" 常量 @0xdfaca3 区 | 模型 stop 序列判定 |
| S12 token 记账 | intid.PromptTokensInt/CompletionTokensInt/PromptCacheHitTokensInt @0xdfab20-0xdfabe0 | usage 三类 token 入 intid（B7 打点语义参照） |
| S13 收尾 | 0xdfae64 convT→0xdfae73 Marshal→Publish→0xdfaeda Sleep→NewLogger+Info（"completions evaluate response:" 箱 0x1af3e40）| 终帧发布+汇总日志 |
| 尾 | morestack_noctxt @0xdfbbad | |

## 被调族
- D 组：contentAuditEnabledForContext@0xdf9510、processSensitiveAnswerNewForStream@0xdf9589——审核编排语义见 D 组
- B 组（并行）：getCompletionTraceLogData@0xdf9c1a/0xdfa005/0xdfa1a5(0xe19380)
- sensitive_word_repo.GetRandomSensitiveAnswerReply@0xdf9c65（B11 敏感词契约衔接）
- 本组：func1（模型流发起）+func1.1（panic-recover）
- SSE：r3labs/sse.(*Server).Publish×3；intid token 族×7；zap/log 族
- itab：模型流经 self.soModel/openaiModel 接口 **GetResult** 分发（func1 内，间接调用不入直呼表）；gin Set/Copy 槽位引 ART-P06-094

## 错误出口与信封
- 信封 (json.RawMessage, error, int)。错误路径：func1 模型发起失败（报告块+通道信号）、事件 Unmarshal err、审核 err——经评测响应通道回传；主循环侧错误短路返回 errorInfo 型信封。成功路径经 Publish 增量下发+Marshal 终帧。
- 与 NotStreamForEvaluate 的信封差异：流式版本逐事件 Publish、终帧 Marshal；非流式一次性 Marshal。

## 未决/证据
① selectgo/chanrecv2 的通道槽位与 5 makechan 的对应表未逐一钉扎（control-flow 由伪代码承载）；② map 归并 8 循环的目标 map 字段名（choices/tool_calls 推断）未逐一解码——P07 重建期对齐 openai_model_entity schema；③ "c"（1B）Set 键与 0xdf9d0e 坐标已解码，语义（completion id?）留 P08；④ func1 模型发起的 GetResult 槽位号未解码（itab 只引 ART-P06-094，槽位表属模型 repo 接口，非 gin 表）——登记为间接调用证据即可。
