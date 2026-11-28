// analysis.md — P06-B13 组 C 语义分析（人工分析，非工具输出）
# doProcessQuestionNotStream（MOD-033 chat_service 非流式问答编排核心，六核之一）

## 身份
| 项 | 值 |
|---|---|
| 源位 | service_completions.go:2440 |
| 指令数 | 785（entry 0xe108e0，排他端 0xe118ec，body 4108B；槽位 4128B） |
| 反编译 | OK；DWARF 原型 `(s, core.Context, CompletionsParam) (json.RawMessage, error, int)` |
| 本核 CALL | 83 条直呼==DB 集合精确相等 |

## 骨架段表
| 段 | 坐标 | 语义 |
|---|---|---|
| S1 共享状态堆分配 | 0xe10920-0xe10a88（newobject×12）| 同 Stream 但无通道（12 槽：params 拷贝/dispatchMap/errorInfo/白答案×2/tmpErr×3/tmpErrCode×3/reply）|
| S2 预上报 | 0xe10af6 preReportUse(0xdff2e0,B 组) → 0xe10b8d Set("pre_report_cost") | errCode!=0 → errors.New 型 errorInfo 发布（0xe10bc8）|
| S3 入口标志探测 | Load("1-0")/Load("1-1")（箱 0x1af3e90/0x1af3e80）| 空 map 必 miss；"1-1" ok 捕获进 func3 |
| S4 早退信封 | 0xe10ca7 ContextIsNil→Set(status)/Set(http_code)→NewLogger+TraceLog+Info | (nil,errorInfo.Error,errorInfo.ErrorCode) |
| S5 派生 goroutine×3 | newproc 0xe10ec0(func1)/0xe10faa(func2)/0xe110b4(func3) | 向量/敏感词/模型回退 |
| S6 10ms 轮询 | 0xe110c0 Sleep(10ms)→Load×10（"2-0","2-1","2-2","3-0","3-1","3-4","3-3","3-2","4-0","4-1"，箱 0x1af3f30..0x1af3f20）| 错误短路 2-0/3-0/4-0 → errorInfo 信封；循环头 0xe110b9 |
| S7 拒绝分发 | 2-2&&3-4 → Set(reply_rst_source,"RiskQuestionReject" @0xe11334) → 0xe113b0 doProcessSensitiveInputRejectNotStream(0xe01760，D 组) → 白答案串回填 reply → 信封返回 | 返回非零值信封（reply=json）|
| S8 模型生成路 | 2-2&&3-1 → Set("ModelGenerate" @0xe11443) → 0xe114b3 processMainNotStream(0xe0d540，A 组) → reply 回填 → 信封 | |
| S9 安全模型路 | 2-2&&3-3 → Set("RiskQuestionSafeModel" @0xe11546) → 0xe115b2 processModelGenerateNotStream(0xe03ee0，A 组)；err==0 → 信封直返；err!=0 → 0xe11672 processMainNotStream 兜底 → 信封 | 与 Stream 的 selectgo 双通道机制不同：直接同步回退 |
| S10 白答案收尾 | 循环退出 → Set("VectorWhiteAnswer" @0xe1172e 箱 0x1af3f40 / "RiskQuestionWhiteAnswer" @0xe117b2 箱 0x1af3f50) → 0xe11819 doProcessWhiteAnswerNotStream(0xe007a0，D 组) → reply 回填 → 信封 | 返回非零值信封 |

## 被调族
- B 组：preReportUse@0xe10af6、getCompletionTraceLogData@0xe10d64
- D 组：doProcessSensitiveInputRejectNotStream@0xe113b0(0xe01760)、doProcessWhiteAnswerNotStream@0xe11819(0xe007a0)——见 D 组
- A 组：processMainNotStream@0xe114b3/0xe11672(0xe0d540)、processModelGenerateNotStream@0xe115b2(0xe03ee0)——见 A 组
- 本组：func1/func2/func3（+各自 .1 叶闭包）
- 运行时：newproc×3、Sleep(10ms)@0xe110c0、newobject×12、morestack_noctxt@0xe118ca、zap/log 族
- itab：Context iface 0x1b13918；Set/Copy itab 槽位引 ART-P06-094

## 错误出口与信封
- 信封 (json.RawMessage, error, int)：与 Stream 关键差异——NotStream 各分发路**同步取得 reply 并回填** *reply 槽后返回非零值信封 (reply,err,code)；Stream 恒零值信封异步下发。
- 错误源：preReportUse、轮询短路（2-0/3-0/4-0）、白答案/拒绝/模型路被调 err（errorInfo 共享槽）。

## 未决/证据
① dispatchMap 写者归属 D/A 组（全组无 mapassign 写 dispatchMap；func1 RDI=dispatchMap @0xe12053→0xe12072 已证）；② "1-0"/"1-1" 空 map 必 miss 的语义后果（早退支路死码性）留 P10 动态验证候选；③ poll 循环 10 标志栈槽 [RSP+0x18e..0x195] 与分发条件矩阵已按伪代码+锚点双证，逐字节条件表留 P07 重建期；④ 白答案串选取规则（vector 串 vs sensitive 串优先级）由 0xe116f6-0xe117cd 分支矩阵承载，已钉扎。
