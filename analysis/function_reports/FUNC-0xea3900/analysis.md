# FUNC-0xea3900 — `chat_handler.(*handler).Completions.func1`（POST /v1/chat/completions 请求期控制器）

## 身份

| 字段 | 值 |
|---|---|
| function_id | FUNC-0xea3900 |
| 名称 | app/internal/web/controller/chat_handler.(*handler).Completions.func1 |
| 模块 | MOD-013, P0_CRITICAL |
| 批次 | P06-B1, 会话 S-20261126-005 |
| 入口/结束(VA) | 0xea3900 / 0xea4165（381 条指令，body 2149B；master pclntab 槽位 2176B=entry..next entry 含对齐填充，两口径并存） |
| DWARF 源 | /go/src/app/internal/web/controller/chat_handler/func_completions.go:30 |
| 签名(DWARF) | `func1(gin-core.Context c)`；闭包捕获 `h *handler` |
| 调用 ABI 观察 | 入口 RAX=c 接口 itab、RBX=c 接口 data、RDX=闭包 funcval（`[RDX+8]` 取捕获 h）；具体类型 `*gin-core.context`（itab 符号 `go:itab.*...gin-core.context,...gin-core.Context` @0x1b13918） |

## 源码级语义重建（伪代码）

```go
func(c core.Context) {
    param := new(chat_service.CompletionsParam)          // 类型 @0x10c59e0, 344B/31 字段
    if err := c.ShouldBindJSON(param); err != nil {       // itab fun[50] @+0x1a8
        log.Error(c, err.Error(), c.Mid())                // 0xd1bea0; fun[27]=Mid 返回 string
        code := 1001
        codeText := app/internal/web/code.codeText[code]  // 全局 map[int]string @0x2262398
        c.AbortWithStatusJSON(400, openai_model_entity.OpenaiNotStreamErrorResponse{
            Error: openai_model_entity.OpenaiNotStreamError{Code: "1001", Message: codeText},
        })                                                // itab fun[2] @+0x28
        return
    }
    apiKeyPart := intid.ApiKeyString(c)                   // 0xd1ab20, 取前 min(len,6) 字符掩码
    prometheus.Wrapper.QpsCountLog(prom.QpsCountLogArg{   // 0xcf9940; 全局 Wrapper @0x22623b0
        Count: 1.0, Model: param.Model, Route: "Completions", ApiKey: apiKeyPart, Status: 200,
    })
    raw, err, code := h.chatService.Completions(c, *param) // itab fun[0] @+0x18; param 栈上按值传递
    if err != nil {
        prometheus.Wrapper.QpsCountLog(arg{Model: strconv.Itoa(code), Route: "Completions", ApiKey: "", Status: 200})
        text := code.codeText[code]
        msg := err.Error()
        switch code {                                      // 业务码→HTTP 状态映射
        case 10101, 10111, 10114:                          // 0x2795/0x279f/0x27a2
            c.AbortWithStatusJSON(429, resp{Error{Code: itoa(code), Message: msg}})
        case 10104, 10105:                                 // 0x2798/0x2799
            c.AbortWithStatusJSON(400, resp{Error{Code: itoa(code), Message: msg}})
        case 10100, 10102, 10103, 10109, 10110:            // 0x2794/0x2796/0x2797/0x279d/0x279e
            c.AbortWithStatusJSON(500, resp{Error{Code: itoa(code), Message: msg}})
        case 1004, 1006, 1007, 1008:                       // 0x3ec/0x3ee/0x3ef/0x3f0（鉴权类）
            c.AbortWithStatusJSON(401, resp{Error{Code: itoa(code), Message: codeText}}) // 不调 err.Error()
        default:
            c.AbortWithStatusJSON(500, resp{Error{Code: itoa(code), Message: codeText}})
        }
        return
    }
    if !util.ContextIsNil(c) && (param.Stream == nil || !*param.Stream) {
        c.JSON(200, json.RawMessage(raw))                  // itab fun[23] @+0xd0
    }
    // 流式请求：此处不写响应——响应由 chat_service 经 Context 流式写出
}
```

## 关键证据坐标

| 断言 | 证据 |
|---|---|
| ShouldBindJSON(param) | asm 0xea3955 `[c.itab+0x1a8]` → itab fun[50]；接口元数据方法表第 50 项 = `ShouldBindJSON`（E1）；返回 iface（RAX,RBX），TEST RAX→错误分支 |
| 绑定错误→log.Error(c, errStr, midStr) | 0xea397c `[err.tab+0x18]`=error fun[0]=Error()；0xea399d `[c.itab+0xf0]`=fun[27]=`Mid`（返回 string，convTstring ×2）；0xea3a76 → log.Error（0xd1bea0，变参数组类型 [2]interface{} @0xf4c320，E1） |
| 绑定错误响应 400/1001 | 0xea3a85 strconv.FormatInt(1001)；0xea3ab0 mapaccess1_fast64(codeText, 1001)；0xea3b35 fun[2]=AbortWithStatusJSON，EBX=0x190=400；响应类型 @0xfc75a0 = `OpenaiNotStreamErrorResponse`（运行时类型名解码，E1），嵌入 `OpenaiNotStreamError{Code, Message}`（字段表解析，E1） |
| ApiKeyString + 6 字符掩码 | 0xea3b51 → 0xd1ab20（`app/internal/pkg/intid.ApiKeyString`，E1 函数名）；0xea3b56 `CMP RBX,6; JL` 截断 |
| QpsCountLog 成功路径 | 常量块 @0x1b01968（qwords: 1.0, "", "", "Completions", "", "", 200）+ 覆写 [base+8]=param.Model、[base+0x28]=apiKeyPart（E2） |
| 服务调用 | 0xea3c0d `[h+0x18]`=chatService.tab、0xea3c11 `[h+0x20]`=data、0xea3c20 `[tab+0x18]`=fun[0]=`Completions`（DWARF itab 重构，E2）；RAX=data, RBX=c.tab, RCX=c.data, param 24~0x58B 栈上按值（duffcopy 0x47461a） |
| 返回三元组 | (json.RawMessage{RAX,RBX,RCX}, error{RDI,RSI}, code int R8)；TEST RDI 分流 |
| 错误路径 QpsCountLog | 常量块 @0x1b019a8（Model 槽被覆写为 strconv.Itoa(code)，ApiKey 置空串 ptr 0x1af0e48, len 0）（E2） |
| 业务码→HTTP 映射 | cmp 链 0xea3dc6–0xea3f47：0x2795/0x279f/0x27a2→0x1ad(429)；0x2798/0x2799→0x190(400)；0x2794/0x2796/0x2797/0x279e/0x279d→0x1f4(500)；0x3ec/0x3ee/0x3ef/0x3f0→0x191(401)；默认→0x1f4(500)。鉴权组与默认组不调 err.Error()，Message 用 codeText[code]（E2） |
| 成功路径守卫 | 0xea40d4 util.ContextIsNil（0xd174c0，E1 函数名）；0xea40e2 `[param+0x90]`=Stream *bool（CompletionsParam 字段表 offset 144 互证，E1）非空且 *Stream≠false → 跳过写响应 |
| 成功响应 | 0xea410e runtime.convTslice → fun[23]=`JSON`(c, 200, json.RawMessage)；RawMessage 类型 @0xf80ec0（E1 解码 size=24 slice） |
| CompletionsParam 请求 schema | 运行时类型元数据字段表（E1）：Model string@0；Messages (slice)@16 `json:"messages" binding:"required"`；Functions slice omitempty@40；FunctionCall@64 omitempty；Tools slice omitempty@80；ToolChoice@104；Temperature float64@120；TopP@128；N@136；Stream *bool@144；Stop@152；MaxTokens@160；PresencePenalty@168；FrequencyPenalty@176；LogitBias@184；Logprobs@192；TopLogprobs@200 `json:"top_logprobs"`；StreamOptions@208；Seed@216；User@224；TraceId string `json:"trace_id"`@232；RepetitionPenalty@248；TopK@256；Beam@264 `json:"beam"`；NumBeams@272；ContentFilter *bool@280；ContentFilterAzure *bool@288 `json:"content_filter_azure"`；FallbackThreshold@296；ExtraBody@304；App string@312；Location string@328 |

## 出边汇总（DB 确定边 20 条直接 + 22 条间接调用点）

直接：runtime.newobject ×2、convTstring ×2、gcWriteBarrier2 ×2、log.Error、strconv.FormatInt ×2、mapaccess1_fast64 ×2、runtime.convT ×5、intid.ApiKeyString、prometheus.(*prom).QpsCountLog ×2、runtime.duffcopy、util.ContextIsNil、runtime.convTslice、morestack。间接：Context 接口方法（ShouldBindJSON/Error/Mid/AbortWithStatusJSON/JSON）、chatService.Completions（itab fun[0]）。

## P08 线索（配置/API 映射）

- 路由：POST /v1/chat/completions（P05 route_registration_evidence.json 注册期证据）+ 本函数请求期行为（E5 互证）。
- 配置消费：无直接配置读取；`code.codeText`（业务码文案 map）为运行时全局 @0x2262398；文案键值表待 MOD-012 (app/internal/web/code) 批次解析。
- 业务码语义名（1001/1004/1006/1007/1008/10101..10114）待 MOD-012 给出常量名；本批次仅记录数值→HTTP 映射。

## 未决问题

1. `QpsCountLogArg` 字段命名（go-lego prometheus 包，MOD-040 框架级）——本报告按栈偏移记录语义位。
2. codeText 各业务码文案与常量名——MOD-012。
3. `Mid()` 返回的 string 内容（中间件链标识/trace 串）——MOD-011/MOD-040。
4. 闭包调用 ABI（RAX=itab/RBX=data/RDX=funcval）的调用方（go-lego 路由分发点）属于未解析间接调用集合——P06 后续批次沿 MOD-040 分发器补证。

## 证据分级

- 直接证据：asm 381 条指令逐条；DB v1.2 确定边 20 条；运行时类型/接口元数据解码（E1）；Ghidra 12.2 反编译（E2，仅作可读性辅助）。
- 推断（高置信）：QpsCountLogArg 字段语义位（栈偏移+常量块互证）；`h.chatService` 字段名（Ghidra DWARF itab 重构显示 Completions 方法名）。
- 待验证：JSON tag 全量核对（部分 tag 解码截断，建议 P07 前 replay 提取器修复 tag 对齐）。

> 【勘误（R5W 对抗复核，S-20261211-004 裁定成立）】本报告 QpsCountLog 实参形 `prom.QpsCountLogArg{Count,Model,Route,ApiKey,Status}` 系语义标签误记——asm 两调用点同 CALL 0xcf9940，实参实为 prometheus.QPSRecord 64B{Times,Api,Module,Method,Code}（交付侧字段映射 Model→Api/Route→Module/ApiKey→Method 已在 func_completions.go 头注落明并按 asm 落码）。
