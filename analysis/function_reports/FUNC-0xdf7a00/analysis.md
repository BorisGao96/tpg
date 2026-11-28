// analysis.md — P06-B13 组 D 语义分析（人工分析，非工具输出）
# FUNC-0xdf7a00 — `chat_service.(*service).CompletionsEval`（Eval 分发入口）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF/RTTI) | `func (s *service) CompletionsEval(c core.Context, param CompletionsEvalParam) (json.RawMessage, error, int)` |
| 源位 | service_completions.go:529（DWARF） |
| 指令数 | 407（entry 0xdf7a00，body_end(excl) 0xdf82be，body 2238B；master 槽位 2240B，两口径并存） |
| DB 直呼入边 | 0（控制器 0xea4780/0xea4800 经 service 接口 itab 间接调用——MOD-013 衔接点） |

## 语义（与 CompletionsEvaluate 同构；差异逐条）
1. 参数类型 CompletionsEvalParam；**缺省补齐后无 Model 覆写**（asm 无 0x10f9d89 引用；Model 按请求透传，见伪代码 :123-124 仅 duffcopy）。
2. Info 消息常量 "completions eval request params:"（32B，静态头 0x1af3e10→ptr 0x1114045）；Set("params")/Set("messages") 同构。
3. ContentFilter 字段偏移不同（func1 侧读 param+0x38；Evaluate 族 param+0xc0——DWARF 字段名 C，偏移 asm A）。
4. 非流式直通 doProcessQuestionNotStreamForEval @0xdf8288（rel32 自证 ✓）；流式闭包 F=0xdf82c0，其余（getStreamId/setStreamParams/X-Accel-Buffering/ServeHTTP/恒 200 信封/status+http_code+reply_rst 三键）逐指令对位同 Evaluate。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 闭包装配 | 0xdf7d40 newobject；0xdf7d45 LEA 0xdf82c0→[RAX]；0xdf7de4 newproc |
| X-Accel-Buffering | 0xdf7e19 LEA 0x10ffc2c(17B) |
| NotStream 直通 | 0xdf8288 CALL doProcessQuestionNotStreamForEval |
| 错误信封 | 0xdf7f9f/0xdf7fd6/0xdf801d LEA status/http_code/reply_rst（两处：getStreamId 失败@0xdf7f2f 起与 setStreamParams 失败@0xdf80f5 起） |

## 证据分级
E1 常量原图解码（32B 消息）；E2 asm/伪代码逐坐标（407 指令与 Evaluate 447 指令结构对位）；E3 DB 边（0 入边）；E5 三方一致。

## 未决问题（置信声明）
1. CompletionsEvalParam 与 CompletionsEvaluateParam 全字段差集（除已证 ContentFilter 偏移差与 Model 处理差）→ DWARF 类型表专项（偏移 A；字段名 C）。
