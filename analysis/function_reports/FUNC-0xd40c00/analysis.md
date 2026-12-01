# FUNC-0xd40c00 — `app/internal/web/repository/api_repo/openai_tokenize_repo.(*repo).GetResult`（token 计数转发 POST）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (r *repo) GetResult(c gin_core.Context, modelType string, messages json.RawMessage, text string, source string) (int, error, int)`（DWARF 原型 + RTTI：func (*repo) GetResult(core.Context, string, json.RawMessage, string, string) (int, error, int)） |
| 源位 | /go/src/app/internal/web/repository/api_repo/openai_tokenize_repo/repo_result.go:46（DWARF decl 与伪代码头一致） |
| 类别 | PROJECT_BUSINESS |
| 指令数 | 500（entry 0xd40c00，排他端 0xd41752，body 2898B；asm 头部标签 body_end(excl)=0xd41751 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1；pclntab 槽位 2912B（function_master.function_size 口径），含对齐填充 14B） |
| 入边 | DB CALL_DIRECT 入边=0（Repo 接口方法经 itab 分发），非缺口 |
| 出边 | 直呼 50 条全 DETERMINED（见 evidence）；关键业务边：log.NewLogger(0xd1b960) ×2 @0xd40cb3/0xd40d50 / zap.(*SugaredLogger).Info ×2 @0xd40d40/0xd40dd4 / memequal @0xd40e00 / 本包 getDomain(0xd40ac0) @0xd40e37 / concatstring2 @0xd40e67 / convT(0x40fac0) @0xd40f60 / json.Marshal(0x521c60) @0xd40f6f / log.Error @0xd41031 / errors.Wrap(0xa57240) @0xd4104f / 本包 getTimeout(0xd40ae0) @0xd410b5 / context.WithTimeout @0xd410cb / NewBeegoRequestWithCtx @0xd410f7 / CanonicalMIMEHeaderKey @0xd41122 / mapassign_faststr @0xd41180 / convTslice @0xd411d4 / httplib.Body @0xd411eb / growslice @0xd412e6 / typedslicecopy @0xd4133a / httplib.Bytes @0xd41397 / json.Unmarshal(0x51b400) @0xd41520 / log.Error @0xd41458/0xd415c0 / errors.Wrap @0xd41476 / errors.callers(0xa58220) @0xd415c5 / morestack @0xd41720；间接 0 |

## 语义（伪源码重建；反汇编+反编译+ELF 直读三方一致，E5）
```go
// repo_result.go:46
func (r *repo) GetResult(c gin_core.Context, modelType string, messages json.RawMessage, text string, source string) (int, error, int) {
    // 日志分支：source=="messages"（8B，0x736567617373656d）→ 记录 messages 原文，否则记录 text
    logger := log.NewLogger(c)                          // 0xd40cb3 / 0xd40d50 两分支各建一次
    if source == "messages" {                           // 0xd40e00 memequal("messages",8)（len==8 前置）
        logger.Info("get openai tokenize params:", string(messages))   // 0xd40d02 slicebytetostring + 0xd40d07 convTstring + 0xd40d40 Info
    } else {
        logger.Info("get openai tokenize params:", text)               // 0xd40da0 convTstring + 0xd40dd4 Info
    }
    if len(modelType) < 3 || modelType[:3] != "gpt" {   // 0xd40e00 memequal("gpt",3)
        modelType = "gpt-3.5-turbo"                     // 13B 字面量（0xd40e1x）
    }
    domain := getDomain()                               // 0xd40e37 CALL（恒 ""，见 FUNC-0xd40ac0）
    if domain == "" { domain = "http://10.217.124.30:5000" }   // 25B fallback @0x110a4c7（E5 直读，内网端点）
    api := domain + "/count"                            // 0xd40e67 concatstring2（6B "/count"）
    var paramJson []byte
    if source == "messages" { param = OpenaiTokenizeParams{Messages: messages, Model: modelType} }
    else                     { param = OpenaiTokenizeParams{Prompt: text, Model: modelType} }
                                                        // convT @0xd40f60（OpenaiTokenizeParams 结构类型 0xf1d9xx 经 LEA 装载）
    paramJson, err := json.Marshal(param)               // 0xd40f6f
    if err != nil {
        log.Error(c, "post openai tokenize marshal param:", err.Error())   // 0xd41031；tag @0x1af1c..（gostr）
        cancel-safe return 0, errors.Wrap(err, "post openai tokenize marshal param err"), 0x27ba   // 0xd4104f；38B wrap msg；0xd4106d `MOV ...,0x27ba`（10170）
    }
    timeout := getTimeout("openai_tokenize")            // 0xd410a9 LEA RAX,[0x10fd419]（15B，E5）+ 0xd410b5 CALL
    ctx, cancel := context.WithTimeout(context.Background(), timeout)   // 0xd410cb；cancel 槽 [RSP+0x...]
    req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")   // 0xd410f7（真实 URL=domain+"/count"）
    req.Header["Content-Type"] = []string{"application/json"} // 0xd41122/0xd41140/0xd41180
    req.Body(paramJson)                                 // 0xd411d4 convTslice；0xd411eb CALL Body
    pb := &PrometheusBuilder{Api: api, Module: "openai_tokenize"}   // 0xd41229 newobject（Api=api 15B+域名、Module="openai_tokenize" 15B）
    req.setting.FilterChains = append(..., FilterChain 方法值闭包)   // 0xd4120b/0xd41229 newobject ×2（{F=0xd257c0, R=pb}）+ 0xd412e6 growslice + 0xd4133a typedslicecopy
    res, err := req.Bytes()                             // 0xd41397
    if err != nil {
        log.Error(c, "post openai tokenize api err:", err.Error())   // 0xd41458
        cancel()
        return 0, errors.Wrap(err, "post openai tokenize api err"), 0x27bb   // 0xd41476；0xd41494 `MOV ...,0x27bb`（10171）
    }
    response := new(openai_tokenize_entity.OpenaiTokenizeResponse)   // 0xd414ec newobject（TokenModel 置零 @0xd414f9）
    if err := json.Unmarshal(res, response); err == nil {   // 0xd41520（目标指针类型 0xf1df60 @0xd4150a）
        cancel()
        return response.TokenNum, nil, 0                // TokenNum 字段（int）
    }
    log.Error(c, "unmarshal openai tokenize response:", string(res))   // 0xd41566 slicebytetostring + 0xd4156b convTstring + 0xd415c0 log.Error
    err = <pkg/errors 携栈包装>                          // 0xd415c5 CALL errors.callers（取调用栈）+ 0xd415d9 newobject（错误对象装配，pkg/errors 带栈路径）
    cancel()
    return 0, err, 0x27bc                               // 0xd41637 `MOV ...,0x27bc`（10172）
}
```
- 业务错误码三元组：10170（0x27ba，Marshal 失败）/ 10171（0x27bb，API 失败）/ 10172（0x27bc，Unmarshal 失败）；成功返回 (TokenNum, nil, 0)。unmarshal 路径用 pkg/errors 带栈包装（errors.callers），与 marshal/api 路径的 errors.Wrap 不同——如实落档。
- 端点：`http://10.217.124.30:5000/count`（getDomain 恒空 + fallback 内网 IP，25B @0x110a4c7 E5 直读）+ POST + application/json。
- 与 llm_model GetResult 同族（beego POST + PrometheusBuilder 过滤链 + getTimeout + WithTimeout + 三码错误面），但 URL 真实、pb.Api=api、无 Authorization 头（无凭据面）——逐项差异核对，不合并登记。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 日志分支 | 0xd40e00 memequal("messages")；0xd40cb3/0xd40d50 NewLogger；0xd40d40/0xd40dd4 Info |
| gpt 前缀缺省 | 0xd40e00 memequal("gpt",3)；"gpt-3.5-turbo" 13B |
| 域名 fallback | 0xd40e37 CALL getDomain（恒 ""）；fallback 25B @0x110a4c7（E5 "http://10.217.124.30:5000"）；0xd40e67 concatstring2 "/count" |
| Marshal 错误 | 0xd41031 log.Error；0xd4104f Wrap；0xd4106d/0xd41086 `0x27ba` |
| 超时链 | 0xd410a9 LEA 0x10fd419（"openai_tokenize" 15B，E5）；0xd410b5 CALL；0xd410cb WithTimeout |
| 请求装配 | 0xd410f7 NewBeegoRequest；0xd41180 mapassign；0xd411eb Body；0xd41229 pb newobject；0xd412e6/0xd4133a append |
| 响应解析 | 0xd41397 Bytes；0xd41520 Unmarshal（类型 0xf1df60）；0xd415c5 errors.callers；0xd41637 `0x27bc` |

## 端点/协议语义
POST `http://10.217.124.30:5000/count`，体 OpenaiTokenizeParams JSON（messages 或 prompt + model，gpt 前缀校验缺省 gpt-3.5-turbo）；响应 OpenaiTokenizeResponse{TokenNum,...}；错误码 10170/10171/10172，成功 0。

## 并发面（Go 专项）
- 无 goroutine/channel/mutex；cancel 显式调用贯穿各出口；FilterChain 闭包在 Bytes() 请求期间接执行（FUNC-0xd257c0 链）。

## 未决问题
1. OpenaiTokenizeParams/Response 的字段名（Messages/Prompt/Model/TokenNum/TokenModel）经 Ghidra 类型引用核对，完整 DWARF 字段表留 P07 类型映射（不入业务分母口径争议）。
2. getDomain 恒空 → fallback 内网 IP 为唯一生产路径；域名字面量是否曾由配置注入（param.go 桩的历史形态）无证据，保持现状登记。

## 证据分级
E1 symtab/DWARF；E2 asm/伪代码逐坐标；E3 DB 出边 50 条全 DETERMINED；E5 ELF 直读（fallback 端点、scene 串、错误码立即数、结构类型 0xf1df60）。
