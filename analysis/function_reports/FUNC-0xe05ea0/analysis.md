// analysis.md — P06-B13 组 C 语义分析（人工分析，非工具输出）
# doProcessQuestionStream.func4（客户端断连监视 goroutine 体）

## 身份
| 项 | 值 |
|---|---|
| 源位 | service_completions.go:1559 |
| 指令数 | 140（entry 0xe05ea0，排他端 0xe0615e，body 702B；槽位 704B） |
| 派生点 | Stream 父核 0xe051a4（newproc，streamInit 成功后） |
| 本闭包 CALL | 12 条直呼==DB 集合精确相等 |

## 角色与捕获
goroutine 体。捕获 2 字段：X0=cReq（原始 Context iface）、X1=c（拷贝 Context）。defer func4.1（panic-recover）。

## 执行序列
1. `cReq.Request()`（Context itab 方法分发）→ `request.Context()`（nil→context.Background 兜底，itab 分发）
2. `<-ctx.Done()`（chanrecv1 @0xe05f27 阻塞等客户端断连/取消）
3. `intid.CompletionReplyRstString(c)` @0xe05f38（0xd184e0）——已有回复内容则静默退出（len!=0 跳过日志）
4. 否则：NewLogger(c) → now_ms − intid.InitTime(c)（0xe05fe1，0xd18a20）= wait_cost → `logger.With("wait_cost", …).Info("debug_info_stream_request_cancel", "api_key_short", intid.ApiKeyShortString(c))`（0xe060cf/0xd1ad60）
5. defer func4.1 收尾

## 被调族
intid 三函数（CompletionReplyRstString/InitTime/ApiKeyShortString）；pkg/log.NewLogger；zap With/Info；chanrecv1；gin Context itab 方法（Request 槽位引 ART-P06-094）；context.Context Done itab 分发。

## 语义
流式请求客户端主动断开时的观测打点：仅在尚无回复内容时记 cancel 日志（wait_cost 毫秒差 + api_key 短码）。与 B5/B7 打点语义同族（打点时机=cancel 而非完成）。

## 未决/证据
InitTime 存取点（intid 包内部）非本组范围；wait_cost 单位换算（wall/ext→unix milli 差）已按 asm 钉扎。置信 A。
