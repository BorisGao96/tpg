// analysis.md — P06-B13 组 D 语义分析（人工分析，非工具输出）
# FUNC-0xdf6760 — `chat_service.(*service).CompletionsEvaluate`（Evaluate 分发入口）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF/RTTI) | `func (s *service) CompletionsEvaluate(c core.Context, param CompletionsEvaluateParam) (json.RawMessage, error, int)` |
| 源位 | service_completions.go:427（DWARF） |
| 指令数 | 447（entry 0xdf6760，body_end(excl) 0xdf7133=末条 JMP+5B，body 2515B；master 槽位 2528B，两口径并存） |
| DB 直呼入边 | 0（控制器 chat_handler.(*handler).CompletionsEvaluate.func1 0xea4200 经 service 接口 itab 间接调用——MOD-013 上下游衔接点，非 DB DIRECT 边） |

## 语义（伪源码重建；asm+伪代码一致，E5）
```go
func (s *service) CompletionsEvaluate(c core.Context, param CompletionsEvaluateParam) (json.RawMessage, error, int) {
    p := new(CompletionsEvaluateParam); *p = param          // duffcopy 0x47468a
    if p.Stream == nil { p.Stream = new(bool) }             // 缺省 false
    if p.ContentFilter == nil { v := new(bool); *v = true; p.ContentFilter = v }        // 缺省 true
    if p.ContentFilterAzure == nil { v := new(bool); *v = true; p.ContentFilterAzure = v }
    c.Set("content_filter_azure", *p.ContentFilterAzure)    // fun[43]，bool 值
    paramJson := json.Marshal(*p); messageJson := json.Marshal(p.Messages)  // []MessageForEvaluate
    log.NewLogger(c).Info("completions evaluate request params:"(36B@0x1af3e00), paramJson)
    c.Set("params", paramJson); c.Set("messages", messageJson)
    p.Model = "360GPT_S2_V9"(12B@0x10f9d89)                 // 无条件覆写默认 Model
    if !*p.Stream {                                          // 非流式直通
        return s.doProcessQuestionNotStreamForEvaluate(c, *p)   // @0xdf70eb rel32 自证
    }
    streamId, err, errCode := s.getStreamId()
    if err != nil { goto envErr }                            // envErr 见下
    if err, errCode = s.setStreamParams(c, streamId); err != nil { goto envErr }
    go CompletionsEvaluate_func1(c, p, s, streamId)          // newproc @0xdf6c20，闭包 {F=0xdf7140,c,param,s,streamId}
    w := c.ResponseWriter()                                  // fun[42]
    w.Header().Set("X-Accel-Buffering"(17B@0x10ffc2c), "no") // gin.ResponseWriter fun[2]=Header + mapassign_faststr
    s.es.ServeHTTP(w, c.Request())                           // fun[37]；sse.(*Server).ServeHTTP @0xdf6d8f
    return nil, nil, 0                                       // 恒 200 信封：HTTP 体交给 SSE
envErr:
    // 【W8 外审勘误（S-20261210-017）】初稿误加 ContextIsNil 门——asm 两处 envErr epilogue（0xdf6dac 区/0xdf6f2f 区）
    // 均无 0xd174c0 调用，直入 c.Set 序；门仅存在于 func1 侧 reportStreamErrBlock（0xdfbdc9）
    c.Set("status", strconv.FormatInt(int64(errCode), 10))   // 0x48d160 FormatInt 基 10（0xdf6dcc 直证）
    c.Set("http_code", <静态值 @0x1af1148，类型 0xf3a640>)
    c.Set("reply_rst", string(getErrorEventDataFromErrCode(errCode)))
    log.NewLogger(c).Info(s.getCompletionTraceLogData(s))
    return nil, err, errCode
}
```

## 与 B10/B11/B12 Evaluate 变体家族模式对照
| 维度 | middleware ProcessParamValidateForEvaluate（B10 特例 ForEvaluate 104 指令） | 本入口（service 层） |
|---|---|---|
| 恒 200 | 200+failed 信封（中间件内拼 JSON） | 流式分支恒 (nil,nil,0) + SSE；非流式透传管线 (res,err,errCode) |
| 失败承载 | failed 字段 | c.Set(status/http_code/reply_rst) + errCode 返回值 |
| 改写目标 | param 校验/改写 | param 缺省补齐 + Model 覆写 + SSE 装配 |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 三缺省补齐 | 0xdf67f3/+0x70/+0x78 CMP nil → newobject(bool)（Stream@+0x68, ContentFilter@+0x70, ContentFilterAzure@+0x78） |
| Set("content_filter_azure") | 0xdf690b LEA 0x110350c(20B)，0xdf6920 CALL R9（fun[43]），值型 0xf3a500=bool |
| Info 消息常量 | 0x1af3e00 = {ptr 0x111a2dc, len 36} "completions evaluate request params:" |
| Model 覆写 | 0xdf6adc MOV [RSI+8],0xc；0xdf6af8 LEA 0x10f9d89；0xdf6aff MOV [RSI],RDX（无条件） |
| 闭包装配 | 0xdf6b78 newobject；0xdf6b7d LEA 0xdf7140→[RAX]；X0=c,X1=param,X2=s,X3=streamId；0xdf6c20 newproc |
| X-Accel-Buffering | 0xdf6c55 LEA 0x10ffc2c(17B)；CanonicalMIMEHeaderKey + mapassign_faststr ["no"] |
| SSE 交棒 | 0xdf6d6f convI2I(net_http.ResponseWriter)；0xdf6d8f sse.(*Server).ServeHTTP |
| NotStream 直通 | 0xdf70eb CALL doProcessQuestionNotStreamForEvaluate（rel32 自证 ✓） |

## 证据分级
E1 常量原图解码（36B/17B/12B 消息与键全解）；E2 asm/伪代码逐坐标；E3 DB 边（0 入边=接口分发，出边 32 目标）；E5 三方一致；接口槽位 fun[37]/fun[42]/fun[43] 引自 ART-P06-094。

## 未决问题（置信声明）
1. http_code Set 的静态值语义（@0x1af1148 前 16B = {0x1f4,0x1ad}，类型 0xf3a640 非常见标量——疑静态 struct/数组；getCompletionTraceLogData 域跨批 B12-B/D 外）→ asm 事实 A；类型名 C。
2. getStreamId/setStreamParams 内部语义（跨批，未在 D 组范围）→ 调用契约 A；内部 C。
