// analysis.md — P06-B13 组 C 语义分析（人工分析，非工具输出）
# doProcessQuestionStream（MOD-033 chat_service 流式问答编排核心，六核之一）

## 身份
| 项 | 值 |
|---|---|
| 源位 | service_completions.go:1474 |
| 指令数 | 888（entry 0xe048e0，排他端 0xe05bae，body 4814B；槽位 4832B，两口径并存） |
| 反编译 | OK（Ghidra 12.2）；DWARF 原型 `(s, core.Context, CompletionsParam) (json.RawMessage, error, int)` |
| 本核 CALL | 102 条直呼，全部与冻结 DB CALL_DIRECT 集合精确相等（0 缺/0 多/0 重） |

## 骨架段表（段锚点=调用坐标）
| 段 | 坐标 | 语义 |
|---|---|---|
| S1 共享状态堆分配 | 0xe04920-0xe04a74（newobject×11）| *CompletionsParam 拷贝（duffcopy 0x47461a @0xe0498a，112B 栈参片段口径见未决⑤）、*sync.Map dispatchMap、*ErrorInfoStr errorInfo、白答案串×2（vector/sensitive）、tmpErr×3、tmpErrCode×3、*json.RawMessage reply |
| S2 通道创建 | 0xe04a8d/0xe04aa6/0xe04ac0/0xe04ad9（makechan×4）| replyChan(chan *sse.Event,4096)、replySig(chan struct{},1)、replyChanSafe(Event,4096)、replySigSafe(struct{},1) |
| S3 上下文复制+预上报 | 0xe04b40 preReportUse(0xdff2e0，B 组) → 0xe04bcf Set("pre_report_cost",ms) | cReq.Copy()（itab 槽位见 ART-P06-094）；preReportUse 返回 (httpCode,errCode,msg)，errCode!=0 → errorInfo 发布（0xe04c09 errors.New 型构造） |
| S4 入口标志探测 | Load("1-0")/Load("1-1")（串箱 0x1af3e90/0x1af3e80）| 全新 sync.Map 必 miss；两 ok 值被捕获进 func3（见未决①）|
| S5 早退信封 | 0xe04ce7 ContextIsNil→0xe04d2a Set(status)/0xe04d64 Set(http_code)→NewLogger+getCompletionTraceLogData+Info | 返回 (nil,errorInfo.Error,errorInfo.ErrorCode) |
| S6 派生 goroutine×4 | newproc 0xe04f00(func1)/0xe04fea(func2)/0xe05108(func3)/0xe051a4(func4) | func1=向量核、func2=敏感词核、func3=模型回退核、func4=断连监视核（各自节） |
| S7 流初始化 | 0xe05124 streamInit(0xe06b60，E 组)→err 即返 | streamId 获取 |
| S8 10ms 轮询 | 0xe051c9 time.Sleep(10ms)→Load("2-0","2-1","2-2","3-0","3-1","3-4","3-3","3-2","4-0")（串箱 0x1af3f30..0x1af3f10）| 错误短路：2-0/3-0/4-0 任一置位 → 返回 errorInfo 信封|
| S9 拒绝分发 | 2-2&&3-4 → Set("reply_rst_source","RiskQuestionReject" @0xe05433 箱 0x1af3f60) → newproc func6 @0xe054b4 → 0xe05520 doProcessSensitiveInputReject(0xe00e00，D 组) → 零值信封 | 敏感问题拒绝路 |
| S10 模型生成路 | 2-2&&!3-4 → 0xe053c7 selectnbrecv(replySig)→命中则 Set("ModelGenerate" 箱 0x1af3f70) → newproc func7 @0xe058ad → 0xe0564a processMain(0xe07040，A 组) → 零值信封 | func3 已发回退信号 |
| S11 安全模型路 | 2-2&&!3-4&&!3-3&&3-2 → new tmpErrSafeModel/tmpErrCodeSafeModel/replySigSafeError(makechan 0xe056a0) → newproc func8 @0xe055d8 → 0xe05804 selectgo{replySigSafe,replySigSafeError}→case0 返回 (*tmpErrCodeSafeModel,*tmpErrSafeModel) 信封；否则 Set("RiskQuestionSafeModel" 箱 0x1af3f80) → newproc func9 @0xe057ae → 0xe0592a processMain(A 组) → 零值信封 | 责任模型重试 |
| S12 白答案收尾 | 循环退出（2-1 白答案置位等）→ Set("VectorWhiteAnswer"/"RiskQuestionWhiteAnswer" 箱 0x1af3f40/0x1af3f50) → newproc func5 @0xe05ac9 → 0xe05b34 doProcessWhiteAnswer(0xdffe60，D 组) → 零值信封 | 白答案兜底 |

## 被调族（跨组标注）
- B 组（并行分析）：preReportUse@0xe04b40(0xdff2e0)、getCompletionTraceLogData@0xe04da4(0xe19380)
- D 组：doProcessSensitiveInputReject@0xe05520(0xe00e00)、doProcessWhiteAnswer@0xe05b34(0xdffe60)——语义衔接见 D 组
- A 组（并行分析）：processMain@0xe0564a/0xe0592a(0xe07040)——语义衔接见 A 组
- E 组：streamInit@0xe05124(0xe06b60)
- 本组：func1/func2/func3/func4/func5/func6/func7/func8/func9
- 运行时：newproc×9、makechan×5、selectgo@0xe05804、selectnbrecv@0xe053c7、Sleep(10ms)@0xe051c9、morestack_noctxt@0xe05b8c
- duffzero 内部入口 0x474334/duffcopy 0x47461a、zap/log 族（Info/convTstring/convT64）
- itab：Context iface 构造 itab 0x1b13918（*gin-core.context→core.Context，方法表引 ART-P06-094）；cReq.Copy()、Set() 经 itab 槽位分发

## 错误出口与信封
- 返回信封 (json.RawMessage, error, int)：流路成功恒返回零值信封 (nil,nil,0)（内容经 SSE Publish 异步下发）；错误经 errorInfo 共享槽返回 (nil, err, code)。
- 错误源三处：preReportUse errCode、streamInit err、轮询错误短路（2-0/3-0/4-0，由 D/A 组被调写入 dispatchMap——写者归属见未决②）。

## 未决/证据
① Load("1-0")("1-1") 在全新空 map 上必 miss（0xe04?? 区 Load 结果直接捕获进 func3 的 X1），早退与 func3 门控的真实触发条件依赖 dispatchMap 后续写入者；② dispatchMap "2-x/3-x/4-x" 写者不在本组 36 函数（全组 mapassign_faststr 仅 e12300/e13ac0 的本地 sendTypeMap），归属 D 组 processVector/processSensitiveInput/processSensitiveQuestionNew 与 A 组 processModelGenerate——func1 传 dispatchMap 已证：Stream.func1 RDI=[RSP+0x358]@0xe068b3→CALL 0xe01da0@0xe068d2，NotStream.func1 RDI=同槽@0xe12053→CALL@0xe12072（0x358=X6=dispatchMap 经 func1 闭包槽位 unpack 实证，且两实例指令流同构：170 指令 33 处仅 reloc 差异）；③ poll 循环回边 0xe110b9 同构段在 Stream 为 0xe051?? 区（asm 回边坐标未逐一钉扎，控制流以伪代码+分发锚点双证）；④ func3/func8 的 processModelGenerate 调用传参含 replySig/replyChan 通道（寄存器证据见 func3 节），精确签名 A 组定案；⑤ *CompletionsParam 拷贝与栈参片段的 112B duffcopy 口径（7×16B 块）已实证，完整 344B 参数再生规则留 P07 重建期对齐 B1 schema。
