# FUNC-0xea4200 — `chat_handler.(*handler).CompletionsEvaluate.func1`（模型评估控制器闭包）

## 身份

| 字段 | 值 |
|---|---|
| function_id | FUNC-0xea4200 |
| 名称 | app/internal/web/controller/chat_handler.(*handler).CompletionsEvaluate.func1 |
| 模块 | MOD-013, P0_CRITICAL |
| 批次 | P06-B1, 会话 S-20261126-005 |
| 入口/结束(VA) | 0xea4200 / 0xea4765（237 条指令，body 1381B；master pclntab 槽位 1408B=entry..next entry 含对齐填充，两口径并存） |
| DWARF 源 | /go/src/app/internal/web/controller/chat_handler/func_completions.go:111 |
| 签名(DWARF) | `func1(gin-core.Context c)`；闭包捕获 `h *handler`；调用 ABI 与 FUNC-0xea3900 相同（RAX=c itab, RBX=c data, RDX=funcval） |

## 源码级语义重建（伪代码）

```go
func(c core.Context) {
    param := new(chat_service.CompletionsEvaluateParam)   // 类型 @0x10b6720, 208B/20 字段, 堆分配
    if err := c.ShouldBindJSON(param); err != nil {       // itab fun[50]
        log.Error(c, err.Error(), c.Mid())                // 0xd1bea0 / fun[27]
        text := code.codeText[1001]                       // mapaccess @0xea438e, 无 FormatInt
        c.AbortWithStatusJSON(200, openai_model_entity.OpenaiForEvaluateResponse{
            Status: "failed",                             // 常量串 @0x10f2500 = "failed"(6B)
            Reason: text,                                 // codeText[1001]
        })                                                // fun[2]; 响应类型 @0x1056140 (88B, 5 字段)
        return
    }
    apiKeyPart := min6(intid.ApiKeyString(c))             // 0xea4451 + CMP 6 截断
    prometheus.Wrapper.QpsCountLog(arg{Count: 1.0, Model: param.Model,
        Route: "CompletionsEvaluate", ApiKey: apiKeyPart, Status: 200})  // 常量块 @0x1b019e8
    raw, err, code := h.chatService.CompletionsEvaluate(c, *param) // itab fun[2] @+0x28; param 栈上按值
    if err != nil {
        prometheus.Wrapper.QpsCountLog(arg{Model: strconv.Itoa(code),
            Route: "CompletionsEvaluate", ApiKey: "", Status: 200})      // 常量块 @0x1b01a28
        text := code.codeText[code]                       // @0xea46a0
        c.AbortWithStatusJSON(200, OpenaiForEvaluateResponse{
            Status: "failed", Reason: text,               // 不调 err.Error()
        })                                                // @0xea4739, EBX=0xc8
        return
    }
    if !util.ContextIsNil(c) {                            // 0xea4576
        c.JSON(200, json.RawMessage(raw))                 // fun[23] @0xea45c2
    }
}
```

## 与 Completions.func1 的差异（本模块三闭包对比结论）

| 维度 | Completions | CompletionsEvaluate |
|---|---|---|
| 请求参数 | CompletionsParam（344B/31 字段，含 TraceId/Seed/StreamOptions/ExtraBody/App/Location） | CompletionsEvaluateParam（208B/20 字段，无 TraceId/Seed/StreamOptions/FallbackThreshold/ExtraBody/App/Location/ToolChoice/TopLogprobs/StreamOptions） |
| 服务方法 | chatService fun[0]=Completions | chatService fun[2]=CompletionsEvaluate |
| 流式分支 | 有（param.Stream 非空且为 true → 不写响应） | **无**（评估接口非流式） |
| 错误响应 | OpenaiNotStreamErrorResponse{Error{Code,Message}}，HTTP 400/429/401/500 按 code 分流 | OpenaiForEvaluateResponse{Status:"failed", Reason:codeText[code]}，**一律 HTTP 200**（业务码在响应体内） |
| 绑定错误码 | 1001 + FormatInt | 1001 + codeText 直查（无 FormatInt） |

## CompletionsEvaluateParam 请求 schema（运行时类型元数据，E1）

Model string@0；Messages slice@16 `json:"messages"`；Functions slice omitempty@40；FunctionCall@64 omitempty；Temperature float64@80；TopP@88；N@96；Stream *bool@104；Stop@112；MaxTokens@120；PresencePenalty@128；FrequencyPenalty@136；LogitBias@144；User@152；RepetitionPenalty@160；TopK@168；Beam@176；NumBeams@184；ContentFilter *bool@192；ContentFilterAzure *bool@200。

## OpenaiForEvaluateResponse 响应 schema（E1，88B/5 字段）

Content string `json:"content"`@0；Reply string@16；Choices slice `json:"choices"`@32；Status string@56；Reason string@72。错误路径只写 Status/Reason。

## 关键证据坐标

| 断言 | 证据 |
|---|---|
| Bind | 0xea4255 `[itab+0x1a8]`=fun[50] ShouldBindJSON；类型 @0xf157e0=`*chat_service.CompletionsEvaluateParam`（E1 运行时类型名） |
| "failed" 常量 | rodata @0x10f2500 = `failed`（objdump -s 直接读取，E1） |
| 200 包裹错误 | 0xea441e MOV EBX,0xc8；0xea4435 fun[2]=AbortWithStatusJSON；响应类型 @0x1056140=OpenaiForEvaluateResponse（E1） |
| Status@+0x38=56 / Reason@+0x48=72 | 栈布局 0x258/0x260 与 0x268/0x270 写入（E2），字段表 offset 互证（E1） |
| 服务方法 fun[2] | 0xea4515 `[tab+0x28]`；ChatService 接口方法字典序 Completions<CompletionsEval<CompletionsEvaluate（E2+接口元数据方法序惯例） |
| 错误路径 prom | 常量块 @0x1b01a28：Model 槽覆写 strconv.Itoa(code)，ApiKey 空串（E2） |

## 未决问题

1. Status/Reason 的 JSON tag（解析器 tag 对齐缺陷致个别 tag 截断；字段名已由类型元数据确证）。
2. 路由 URL（evaluate 端点路径）待 MOD-010/MOD-040 注册批次；P05 仅复原了 /v1/chat/completions。
3. codeText[1001] 等文案——MOD-012。

## 证据分级

- 直接证据：asm 237 条；DB 确定边（直接 12 条/间接 7 调用点）；类型元数据（E1）；反编译（E2 辅助）。
- 推断（高置信）：错误路径"不调 err.Error()"（0xea46a0 后直接 convT 栈结构，无 Error() 调用）。

> 【勘误（R5W 对抗复核，S-20261211-004 裁定成立）】本报告 QpsCountLog 实参形 `prom.QpsCountLogArg{Count,Model,Route,ApiKey,Status}` 系语义标签误记——asm 两调用点同 CALL 0xcf9940，实参实为 prometheus.QPSRecord 64B{Times,Api,Module,Method,Code}（交付侧字段映射 Model→Api/Route→Module/ApiKey→Method 已在 func_completions.go 头注落明并按 asm 落码）。
