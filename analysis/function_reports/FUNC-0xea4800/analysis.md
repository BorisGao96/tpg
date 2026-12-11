# FUNC-0xea4800 — `chat_handler.(*handler).CompletionsEval.func1`（模型 Eval 控制器闭包）

## 身份

| 字段 | 值 |
|---|---|
| function_id | FUNC-0xea4800 |
| 名称 | app/internal/web/controller/chat_handler.(*handler).CompletionsEval.func1 |
| 模块 | MOD-013, P0_CRITICAL |
| 批次 | P06-B1, 会话 S-20261126-005 |
| 入口/结束(VA) | 0xea4800 / 0xea4d54（237 条指令，body 1364B；master pclntab 槽位 1376B=entry..next entry 含对齐填充，两口径并存） |
| DWARF 源 | /go/src/app/internal/web/controller/chat_handler/func_completions.go:157 |
| 签名(DWARF) | `func1(gin-core.Context c)`；闭包捕获 `h *handler`；调用 ABI 与本模块另两闭包相同（RAX=c itab, RBX=c data, RDX=funcval） |

## 源码级语义重建（伪代码）

```go
func(c core.Context) {
    param := new(chat_service.CompletionsEvalParam)       // 值类型 @0x10564c0 (64B), 指针类型 @0xf157a0
    if err := c.ShouldBindJSON(param); err != nil {       // itab fun[50] @0xea4871
        log.Error(c, err.Error(), c.Mid())                // 0xea4971; fun[27]=Mid
        text := code.codeText[1001]                       // 0xea4989, ECX=0x3e9, 无 FormatInt
        c.AbortWithStatusJSON(200, openai_model_entity.OpenaiForEvalResponse{
            Status: "failed",                             // @0x10f2500
            Reason: text,
        })                                                // 0xea4a28, EBX=0xc8; 响应类型 @0x1042020
        return
    }
    apiKeyPart := min6(intid.ApiKeyString(c))             // 0xea4a43; CMP 6 截断 (0xea4a4e)
    prometheus.Wrapper.QpsCountLog(arg{Count: 1.0, Model: param.Model,
        Route: "CompletionsEval", ApiKey: apiKeyPart, Status: 200})      // 常量块 @0x1b01a68
    raw, err, code := h.chatService.CompletionsEval(c, *param)  // itab fun[1] @+0x20 (0xea4b12)
    if err != nil {
        prometheus.Wrapper.QpsCountLog(arg{Model: strconv.Itoa(code),
            Route: "CompletionsEval", ApiKey: "", Status: 200})          // 常量块 @0x1b01aa8
        text := code.codeText[code]                       // 0xea4c88
        c.AbortWithStatusJSON(200, OpenaiForEvalResponse{
            Status: "failed", Reason: text,
        })                                                // 0xea4d2b, EBX=0xc8; 类型 @0x1042020
        return
    }
    if !util.ContextIsNil(c) {                            // 0xea4b6f
        c.JSON(200, json.RawMessage(raw))                 // fun[23] @0xea4bb5
    }
}
```

## 与 CompletionsEvaluate.func1 的差异（唯一结构性变体）

| 维度 | CompletionsEvaluate | CompletionsEval |
|---|---|---|
| 请求参数 | CompletionsEvaluateParam（208B/20 字段） | **CompletionsEvalParam（64B，子集，字段表待 MOD-033 批次全解）** |
| 服务方法 | fun[2]=CompletionsEvaluate | **fun[1]=CompletionsEval** |
| 错误响应类型 | OpenaiForEvaluateResponse（88B/5 字段：Content/Reply/Choices/Status/Reason） | **OpenaiForEvalResponse（72B/4 字段：Content string@0 / Choices slice@16 / Status string@40 / Reason string@56，无 Reply）** |
| 其余（Bind→200 包裹失败、成功 JSON(200, RawMessage)、无流式分支、QpsCountLog 结构） | 同 | 同 |

## 关键证据坐标

| 断言 | 证据 |
|---|---|
| param 堆分配 | 0xea4839 `LEA RAX,[0x10564c0]` + 0xea4840 newobject；类型名 `chat_service.CompletionsEvalParam`（运行时类型名解码，E1；Ghidra 伪代码将其显示为栈变量属于槽位别名，堆分配以 newobject 调用为准） |
| Bind | 0xea485c `LEA RBX,[0xf157a0]`=`*CompletionsEvalParam`；0xea4871 fun[50] |
| 服务 fun[1] | 0xea4b03 `[h+0x20]`=chatService.data、0xea4b12 `[tab+0x20]`=fun[1]；param 按值栈传（MOVUPS ×N @0xea4b0f–0xea4b27） |
| 响应类型 | 0xea4cec/0xea4d24 `LEA RCX,[0x1042020]`=`openai_model_entity.OpenaiForEvalResponse`（E1 解码 72B/4 字段） |
| 200 包裹 | 0xea4a11/0xea4b9e/0xea4d11 `MOV EBX,0xc8`（绑定错误、成功、服务错误三路均 200） |
| prom 常量块 | ok=@0x1b01a68（route 串 "CompletionsEval", 0x10fce88/0xf）、err=@0x1b01aa8（E1/E2） |

## 未决问题

1. CompletionsEvalParam（64B）全字段表——MOD-033 批次解析（本批次已确认其类型地址与指针类型）。
2. Evaluate/Eval 两个端点的注册 URL——MOD-010/MOD-040 注册批次（P05 仅复原 /v1/chat/completions）。
3. Status/Reason JSON tag 精确串（tag 对齐解析器待修，字段名已确证）。

## 证据分级

- 直接证据：asm 237 条；DB 确定边（直接 12 条/间接 7 调用点）；运行时类型元数据（E1）；反编译（E2 辅助）。
- 推断（高置信）：param 堆分配（newobject 调用序）；错误路径不调 err.Error()（直接 convT codeText 文本）。

> 【勘误（R5W 对抗复核，S-20261211-004 裁定成立）】本报告 QpsCountLog 实参形 `prom.QpsCountLogArg{Count,Model,Route,ApiKey,Status}` 系语义标签误记——asm 两调用点同 CALL 0xcf9940，实参实为 prometheus.QPSRecord 64B{Times,Api,Module,Method,Code}（交付侧字段映射 Model→Api/Route→Module/ApiKey→Method 已在 func_completions.go 头注落明并按 asm 落码）。
