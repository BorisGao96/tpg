# FUNC-0xdf5580 — `(*service).Completions`（MOD-033 服务入口）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*service) Completions(c core.Context, param CompletionsParam) (json.RawMessage, error, int)`（DWARF 原型+RTTI from_rtti_method 一致） |
| 源位 | service_completions.go:176 |
| 指令数 | 325（entry 0xdf5580，body_end(excl) 0xdf5cf3，body 1907B；master pclntab 槽位 1920B 含对齐填充，两口径并存） |
| 调用方 | 无直接调用者（DB v1.2 零入边）——经 B1 控制器 `chat_handler.(*handler).Completions.func1` 的 chatService 接口 itab fun[] 间接分派（FUNC-0xea3900 报告 0xea3c0d-0xea3c20，E5 互证） |

## 全控制流（伪源码重建；asm/反编译/DB 三方一致 E5）
```go
func (s *service) Completions(c core.Context, param CompletionsParam) (json.RawMessage, error, int) {
    // 1) 默认指针填充（4× runtime.newobject @0xdf55c9/0xdf5600/0xdf563a/0xdf5674）
    if param.Stream == nil             { param.Stream = new(bool) }                  // 缺省 false
    if param.ContentFilter == nil      { param.ContentFilter = new(bool); *param.ContentFilter = true }
    if param.ContentFilterAzure == nil { param.ContentFilterAzure = new(bool); *param.ContentFilterAzure = true }
    if param.FallbackThreshold == nil  { param.FallbackThreshold = new(float64); *param.FallbackThreshold = 1.0 }  // 常量 @0x1af0e78
    // 2) azure 过滤标志入上下文
    if param.ContentFilterAzure != nil { c.Set("content_filter_azure", *param.ContentFilterAzure) }   // bool eface；Set=Context itab fun[43]@0x170（ART-P06-094）
    // 3) tools 上报（kafka）
    if len(param.Tools) != 0 {
        req := c.Request()                                   // fun[37]@0x140（ART-P06-094）
        url := buildPlatformURL(req)                         // 0xdf5716→FUNC-0xdf4ac0
        payload := agentToolsReportPayload{Tools: param.Tools, URL: url}   // convTslice+convT @0xdf574c/0xdf57a9
        if b, err := json.Marshal(payload); err == nil {     // 0xdf57b8 Marshal
            kafka_reporter.ReportAgentTools(b)               // 0xdf57c5
        }
    }
    s.reportToolCallMessages(c, param.Messages)              // 0xdf57fa→FUNC-0xdf5d00
    // 4) 参数深拷贝 + 图片 base64 瘦身
    paramJson, _ := json.Marshal(param)                      // 0xdf5820
    tmpParam := new(CompletionsParam); json.Unmarshal(paramJson, tmpParam)   // 0xdf5873
    tmpParam.Messages = trimMessagesImgBase64(tmpParam.Messages)             // 0xdf588c→FUNC-0xe1e9a0
    paramTmpJson, _ := json.Marshal(tmpParam)                // 0xdf58d7
    messagesTmpJson, _ := json.Marshal(tmpParam.Messages)    // 0xdf5915
    // 5) 日志 + 上下文注入
    var userVal string; if param.User != nil { userVal = *param.User }
    log.NewLogger(c).Info("completions request params:", string(paramJson))  // 0xdf59ee；原始（未 trim）参数
    c.Set("params",         string(paramTmpJson))            // 0xdf5a3c
    c.Set("messages",       string(messagesTmpJson))         // 0xdf5a87
    c.Set("messages_outer", string(messagesTmpJson))         // 0xdf5ad7（同值双键）
    c.Set("user",           userVal)                         // 0xdf5b1b
    c.Set("trace_id",       param.TraceId)                   // 0xdf5b60
    if param.ContentFilter != nil { c.Set("is_content_filter", *param.ContentFilter) }  // 0xdf5ba8（bool eface，staticuint64s@0x2212ac0）
    if param.Stream != nil        { c.Set("is_stream", *param.Stream) }                // 0xdf5bf0
    // 6) 流式/非流式分派（param 整体 344B duffcopy 0x47461a 后按值传递）
    if !*param.Stream { return s.doProcessQuestionNotStream(c, param) }   // 0xdf5cab→FUNC-0xe108e0（C 组）
    return s.doProcessQuestionStream(c, param)                            // 0xdf5c4b→FUNC-0xe048e0（C 组）
}
```
常量串实证（VA→文件偏移直读，E1）：content_filter_azure@0x110350c(20)、params@0x10f251e(6)、messages@0x10f568f(8)、messages_outer@0x10fbddf(14)、user@0x10ea553(4)、trace_id@0x10f5687(8)、is_content_filter@0x10ffbd7(17)、is_stream@0x10f6fda(9)、"completions request params:" 头@0x1af3df0。

## 与 B1 控制器调用点互证（E5）
- B1 FUNC-0xea3900：`h.chatService.Completions(c, *param)`（itab fun[] 分派；param 344B 栈上按值 duffcopy 0x47461a；Stream *bool@+144 非空且 *Stream≠false 时控制器跳过写响应）——本函数恰以 *Stream 选路且流式响应由 doProcessQuestionStream 写出，行为闭合。
- 本函数 4 条默认指针填充与 B1 侧 `param.Stream *bool` 判空读完全一致（读侧只见非 nil 指针）。
- DB v1.2 出边 46（直呼 37/间呼 9：7×c.Set/c.Request/fun 分派 + CALL R8/R9/RDX itab 槽位全部对上 fun[43]/fun[37]）。

## 证据分级
直接证据：asm 325 条、DB v1.2 边表、DWARF 原型、rodata 常量直读。推断（高置信）：agentToolsReportPayload 字段序 Tools→URL（convT 栈布局）；报告未落盘该结构字段名（类型元数据未逐一解码）。

## 未决问题
1. agentToolsReportPayload 的 Tools/URL 字段名自 Ghidra 类型符号名得出，字段 offset 表未单独落盘（不阻塞，P07 可按栈布局重建）。
2. ReportAgentTools 的 kafka topic/异步语义属 MOD-03x kafka_reporter 包，不在本组范围。
