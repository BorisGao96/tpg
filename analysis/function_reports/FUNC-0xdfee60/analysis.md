// analysis.md — P06-B13 组 C 语义分析（人工分析，非工具输出）
# doProcessQuestionForEval.func1（模型流发起 goroutine 体）

## 身份
| 项 | 值 |
|---|---|
| 源位 | service_completions.go:812 |
| 指令数 | 215（entry 0xdfee60，排他端 0xdff2d8，body 1144B；槽位 1152B） |
| 派生点 | ForEval 父核 0xdfc4c2（newproc） |
| 本闭包 CALL | 27 条直呼==DB 集合精确相等；模型请求经 soModel/openaiModel 接口 **GetResult** 间接分发（不入直呼表） |

## 角色与捕获
goroutine 体。捕获含 params(22 字段 MessageForEvaluate 拷贝)、cReq(Context iface)、事件通道（父核 makechan 之一）、report 槽族。defer cs.(*service).doProcessQuestionForEval.func1.1（panic-recover）经静态 funcval 0x19c09c0 区。

## 执行序列
1. getModelParamForEval(0xe156c0，B 组) 调用 → 模型参 (modelParams, err, errCode)
2. err → 报告块（ContextIsNil 守卫→Set(status/http_code/reply_rst)×3+getErrorEventDataFromErrCode(0xe18fe0)+NewLogger+getCompletionTraceLogData+Info）→ defer cs.(*service).doProcessQuestionForEval.func1.1 → return
3. params.Model 三态分发：前缀 "gpt"（memequal）→ self.openaiModel.GetResult(...)（接口间接）；前缀 "360GPT" 或含 "360gpt"（memequal+strings.Index）→ self.soModel.GetResult(...)（接口间接）；**均不匹配 → 不发起模型请求直接返回（静默空转支路）**
4. GetResult err → 报告块 → defer → return
5. defer cs.(*service).doProcessQuestionForEval.func1.1 收尾

## 被调族
B 组：getModelParamForEval@0xe156c0、getCompletionTraceLogData（0xe19380）；D 组：getErrorEventDataFromErrCode(0xe18fe0)；soModel/openaiModel.GetResult（接口间接）；pkg/log/zap 族；strings.Index；memequal；morestack。

## 语义
评测流管线的模型侧发起核：取模型参→按模型名路由 360 系（soModel）或 openai 系（openaiModel）流式接口→事件经通道回灌父核 selectgo 主循环。退出路径各带报告块与 panic-recover。

## 未决/证据
GetResult 槽位号未解码（模型 repo 接口 itab，非 ART-P06-094 gin 表范围，间接调用证据已登记）；模型名不匹配空转支路的上游保证——B 组 getModelParam* 契约衔接。置信 A。
