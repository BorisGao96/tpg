// analysis.md — P06-B13 组 A 语义分析（人工分析，非工具输出）
# FUNC-0xe03ee0 — `chat_service.(*service).processModelGenerateNotStream`（非流式模型调度；440 指令）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (s *service) processModelGenerateNotStream(c gin_core.Context, dispatchMap *sync.Map, params CompletionsParam) (encoding/json.RawMessage, error, int)` |
| 源位 | service_completions.go:1390（DWARF） |
| 指令数 | 440（entry 0xe03ee0，end_va_exclusive 0xe048dd=末条指令 0xe048d8+5B，body 2557B；master pclntab 槽位 2560B 含填充，两口径并存） |
| 调用方（DB 确定边，仅 2 条） | doProcessQuestionNotStream 0xe108e0 @0xe115b2（直接）、doProcessQuestionNotStream.func3 0xe11900 @0xe11a72（闭包；C 组并行分析中） |
| CALL 统计 | 直呼 50 CALL（19 唯一目标）全部 e8 rel32 自证 ✓（50/50 零失败）；接口间接 CALL 15：Context.Set×13（itab fun+0x170，ART-P06-094 slot 43）+ 模型 GetResultNotStream×2（soModel CALL R11 @0xe04385 itab fun+0x28 / openaiModel CALL R11 @0xe04600 itab fun+0x38） |

## 语义结论（与流式对 FUNC-0xe034e0 逐项差异）

同构三步状态机，差异如下表：

| 维度 | processModelGenerate（流式对） | 本函数 |
|---|---|---|
| 模型方法 | `GetResult`（itab fun+0x20/+0x30） | `GetResultNotStream`（itab fun+0x28/+0x30+8=fun+0x38）@0xe04385（soModel）/0xe04600（openaiModel） |
| 入参 | +replySig chan+replyChan chan | **无 chan 参数**（模型结果一次性返回） |
| 返回 | (error, int)——结果经 replyChan 异步流 | (**RawMessage reply**, error, int)——完整应答同步返回 |
| 错误路径返回值 | (err, errCode) | **(getErrorEventDataFromErrCode(errCode) bytes, err, errCode)**——错误事件数据作为 reply 返回（0xe04158 族调用后装填） |
| 分派判定 | 同一 triple 条件 | `!useSaas && !useAscend && newModel=="360gpt-turbo-32k-responsibility"`（memequal@0xe0432c，JZ@0xe04333）：全真→soModel（字段 +0x18，fun+0x28，CALL R11@0xe04385）；否则→openaiModel（字段 +0x28，fun+0x38，CALL R11@0xe04600） |
| 错误码特判 | 10146/10133/10143→429 | 相同：getModelParam err 0x27a2(10146)、openaiModel err 0x2795(10133)@0xe046b5 区、soModel err 0x279f(10143)@0xe04440 区→`http_code=429` |
| 成功返回 | Swap("4-1",true)+return(nil,0) | Swap("4-1",true)@0xe04860→**return (reply, nil, 0)** |

## 分段表（段锚点法）

| 段 | 起始锚点 | 主题 | 关键调用 | 分支出口 |
|---|---|---|---|---|
| S1 参数解析 | 0xe03ee0 | `time.Now`@0xe03f20→**getModelParam**（0xe16380）@0xe03f8b→(newModel,modelParams,err,errCode)；`c.Set("get_model_param_cost",ms)`@0xe04061（Time.Sub@0xe04006+convT64@0xe0402f） | getModelParam | — |
| S2 getModelParam 错误块 | 0xe040d7 | Set status/http_code(500→0x27a2 时 429)/reply_rst@0xe040d7-0xe0410a+log（trace@0xe041d3）→`Swap("4-0",true)`@0xe04240→**return (getErrorEventDataFromErrCode(errCode),err,errCode)**@0xe04158 区 | getErrorEventDataFromErrCode@0xe18fe0 | 上抛 |
| S3 分派 | 0xe04385 | `config.GetCnf`@0xe04293→双布尔→triple 判定→soModel（0xe04385）/openaiModel（0xe04600）`GetResultNotStream(c,newModel,modelParams)`→(reply,err,errCode) | GetResultNotStream 接口 | — |
| S4 模型错误块 ×2 | 0xe0440c / 0xe046ec | 同 S2 结构：Set×5@0xe0440c-0xe044d7（soModel，0x279f→429）/0xe046ec-0xe047b7（openaiModel，0x2795→429）+Swap("4-0",true)@0xe04580/0xe04785→return (getErrorEventData...,err,errCode) | — | 上抛 |
| S5 成功返回 | 0xe04860 | `Swap("4-1",true)`@0xe04860→**return (reply,nil,0)** | sync.Map.Swap | 正常出口 |

## 上游/下游契约

- 入口：dispatchMap 同流式对（"4-0" 失败/"4-1" 成功，值 true@0x2212ac8）；params=B10/B12 中间件链改写后 CompletionsParam；**无 chan**——非流式一次性。
- 出口：reply 交 doProcessQuestionNotStream→**processMainNotStream**（FUNC-0xe0d540，本批已证其 Unmarshal(reply)@0xe0d5c3 起步），错误时 reply=getErrorEventDataFromErrCode JSON 同样进入该链。
- 调用方双形态：doProcessQuestionNotStream 直呼@0xe115b2 + func3 闭包@0xe11a72（并发形态，C 组互证）。

## c.Set 键清单（13×0x170 站点：0xe04061 0xe040d7 0xe0410a 0xe0414d 0xe0419c 0xe0440c 0xe04440 0xe04483 0xe044d7 0xe046ec 0xe04720 0xe04763 0xe047b7）

`get_model_param_cost`/`status`/`http_code`/`reply_rst`——与流式对完全一致。

## 常量解码表（E1）

0x1103c8c="get_model_param_cost"(20B，与流式对共享)；0x1112a14="360gpt-turbo-32k-responsibility"(31B)；0x1af3f10="4-0"/0x1af3f20="4-1"；0x1af1148/0x1af1150=500/429；0x2212ac8=static bool true。错误码 0x27a2=10146/0x2795=10133/0x279f=10143。

## 未决问题（置信声明）

1. getModelParam 内部语义（同流式对未决 1，两函数合并后可一次覆盖）——asm A。
2. 错误路径 reply=getErrorEventDataFromErrCode 的消费端兼容性（processMainNotStream 对该 JSON 不做 OpenaiNotStreamResponse Unmarshal 成功假设——其 S1 Unmarshal 后 Choices 空即走短路径，行为一致性留 P10）——asm A，意图 B。
3. GetResultNotStream itab 槽位（fun+0x28/0x38）与 GetResult（fun+0x20/0x30）为同一接口对不同方法——接口定义归 openai_model_repo 批次（槽位实证 A，接口名 C）。

## 证据分级

E1 常量 6 项原图解码；E2 asm 440 指令+伪代码（decompile=OK）；E3 DB v1.2 确定边 50 直呼+2 入边+15 间接调用点；E5 与 FUNC-0xe034e0 同构互证+与 FUNC-0xe0d540 消费契约互证。
