// analysis.md — P06-B13 组 A 语义分析（人工分析，非工具输出）
# FUNC-0xe034e0 — `chat_service.(*service).processModelGenerate`（流式模型调度对·流式侧；432 指令）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (s *service) processModelGenerate(c gin_core.Context, dispatchMap *sync.Map, params CompletionsParam, replySig chan struct{}, replyChan chan *sse.Event) (error, int)` |
| 源位 | service_completions.go:1328（DWARF） |
| 指令数 | 432（entry 0xe034e0，end_va_exclusive 0xe03ed0=末条指令 0xe03ecb+5B，body 2544B；master pclntab 槽位 2560B 含填充，两口径并存） |
| 调用方（DB 确定边，仅 2 条） | doProcessQuestionStream.func8 0xe05c20 @0xe05ce0、doProcessQuestionStream.func3 0xe06160 @0xe062e3（闭包，C 组并行分析中；无其它入边——goroutine 闭包形态，与 newproc 装配一致） |
| CALL 统计 | 直呼 47 CALL（19 唯一目标）全部 e8 rel32 自证 ✓（47/47 零失败）；接口间接 CALL 15：Context.Set×13（itab fun+0x170，ART-P06-094 slot 43）+ 模型 GetResult×2（soModel CALL R12 @0xe0399a itab fun+0x20 / openaiModel CALL R12 @0xe03c13 itab fun+0x30） |

## 语义结论（与主链衔接点）

本函数是流式链路的**模型调用包装器**（在 goroutine 闭包内执行），三步状态机：

**S1 模型参数解析**（0xe034e0-0xe037xx）：`time.Now`@0xe0352d 起表→**getModelParam**（FUNC-0xe16380，本组未分析）@0xe0358e→(newModel string, modelParams RawMessage, err, errCode)；!ContextIsNil→`c.Set("get_model_param_cost"(20B@0x1103c8c), 耗时 ms)`@0xe03664（convT64@0xe03632+Time.Sub@0xe03609）。

**S2 错误处理**（getModelParam err≠nil，0xe0374e-0xe03845）：!ContextIsNil→`c.Set("status",Itoa(errCode))`@0xe0370b + `c.Set("http_code",500@0x1af1148)`@0xe03725 区 + errCode==0x27a2(10146)→`http_code=429@0x1af1150`@0xe03747 区 + `c.Set("reply_rst",string(getErrorEventDataFromErrCode(errCode)))` + `log.NewLogger(c).Info(trace)`（getCompletionTraceLogData@0xe037d4）→ `dispatchMap.Swap("4-0", true)`@0xe03840 → **return (err, errCode)**。

**S3 模型分派**（0xe0388a-0xe03e96）：`config.GetCnf`@0xe03893→useSaasSafetyReplyModel/useAscendSafetyReplyModel 双布尔（cfgContent duffcopy@0xe038ad/0xe038d0）；判定 `!useSaas && !useAscend && newModel=="360gpt-turbo-32k-responsibility"`（31B@0x1112a14，memequal@0xe0392c，TEST AL/JZ@0xe03933）：
- **三条件全真（特例）**→ `soModel.GetResult`（service iface 字段 +0x18/+0x20，fun 槽 itab+0x20，CALL R12@0xe0399a；入参 (c, newModel, modelParams, replySig, replyChan)）——安全兜底专用模型通道；
- **否则（常规）**→ `openaiModel.GetResult`（字段 +0x28/+0x30，itab+0x30，CALL R12@0xe03c13）。

GetResult err≠nil→与 S2 同构错误块（openaiModel 侧 errCode==0x2795(10133)→429@0xe03c9a 区；soModel 侧 errCode==0x279f(10143)→429@0xe0458d 区——本函数 0xe03f?? 不适用，坐标 0xe03a49/0xe03a92）+Swap("4-0",true)+return (err,errCode)；**成功→`dispatchMap.Swap("4-1", true)`@0xe03e40→return (nil,0)**。

## 上游/下游契约（B10/B12→本组→processMain）

- 入口：dispatchMap 为 doProcessQuestionStream 侧并发状态表（键 "4-0"=失败/"4-1"=成功，值 bool true @0x2212ac8；false @0x2212ac0 与 B12 证静态 bool 同址族）；params 即 B10/B12 已证的中间件链改写后 CompletionsParam（栈传参）；replySig/replyChan 与 processMain 的第 3/4 参同源——**GetResult 的模型响应事件生产者**。
- 出口：replyChan 事件流由 FUNC-0xe07040 processMain 消费（本批已证 chanrecv2 主循环），dispatchMap 状态键由闭包调用方（func3/func8）轮询。
- 模型接口 GetResult 的实现归 openai_model_repo 仓库批次；本组只证调用契约（入参 5 元组、出参 (error,int)）。

## c.Set 键清单（13×0x170 站点：0xe03664 0xe036d8 0xe0370b 0xe0374e 0xe0379d 0xe03a22 0xe03a55 0xe03a99 0xe03ae8 0xe03cd2 0xe03d05 0xe03d48 0xe03d97）

`get_model_param_cost`(int64 ms)；`status`(string)；`http_code`(int，500@0x1af1148/429@0x1af1150)；`reply_rst`(string)。

## 常量解码表（E1）

0x1103c8c="get_model_param_cost"(20B)；0x1112a14="360gpt-turbo-32k-responsibility"(31B)；串表 0x1af3f10="4-0"/0x1af3f20="4-1"（dispatchMap 键）；0x1af1148/0x1af1150=int 500/429；0x2212ac8=静态 bool true。错误码：0x27a2=10146（getModelParam）、0x2795=10133（openaiModel）、0x279f=10143（soModel）→http_code 429 特判。

## 未决问题（置信声明）

1. getModelParam（0xe16380）内部语义未在本批展开（返回 4 元组由调用侧寄存器用法实证：~r0=newModel string/~r1=modelParams RawMessage/~r2=error/~r3=errCode int）——建议后续批次或与本组 NotStream 对合并分析。asm A。
2. dispatchMap "4-0"/"4-1" 键的读取方（func3/func8 闭包，C 组范围）——本组只证写入。asm A。
3. useSaas/useAscend 双布尔与 ConfigExtCnfFile 字段名（DWARF 局部变量名，cfg 结构字段偏移未逐一映射）——E2 A，字段名 C。

## 证据分级

E1 常量 6 项原图解码；E2 asm 432 指令+伪代码（decompile=OK）；E3 DB v1.2 确定边 47 直呼+2 入边+15 间接调用点；E5 与 FUNC-0xe03ee0（NotStream 对）同构互证+与 FUNC-0xe07040 的 chanrecv2 消费契约互证。
