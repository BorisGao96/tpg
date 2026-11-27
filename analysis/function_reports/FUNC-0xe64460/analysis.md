// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::getPromptTokens
// function_id: FUNC-0xe64460
# FUNC-0xe64460 — `middleware.(*middleware).getPromptTokens`（私有链路 prompt token 计数）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) getPromptTokens(c core.Context, model string, messages []Message, functions []FunctionStruct) int` |
| 源位 | middle_param_validate.go:554（DWARF） |
| 指令数 | 114（entry 0xe64460，body_end(excl) 0xe646b7，body 599B；master pclntab 槽位 608B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | checkApikeyLimit @0xe46361、checkApikeyLimitForEvaluate @0xe47a87（P06-B3）；第三处调用点见 DB 调用边 |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) getPromptTokens(c core.Context, model string,
        messages []Message, functions []FunctionStruct) int {
    tokens := 0
    if intid.IsPrivateBool(c) {                        // 0xe644a8 → 0xd1a0a0
        texts := getMultiModalText(messages)            // 0xe644cd → 0xe646c0
        tokens = utf8.RuneCountInString(strings.Join(texts, ""))   // 0xe644d6 Join + 0xe644e0 countrunes
    }
    c.Set("prompt_tokens", tokens)                       // fun[43]（0xe6451c 区段）
    c.Set("total_tokens", tokens)
    log.NewLogger(c).log("get request tokenize:", tokens)          // 0xe64567/0xe645e3（convT64 装箱）
    log.NewLogger(c).log(…tokens…)                        // 第二条 zap（format 渲染不全，同 B2 zap 注记）
    return tokens
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 私有门 | 0xe644a8 `CALL 0xd1a0a0`（IsPrivateBool） |
| 聚合计数 | 0xe644cd `CALL 0xe646c0`（getMultiModalText）；0xe644d6 strings.Join(0x511f40)；0xe644e0 runtime.countrunes(0x468f20) |
| Sets | 0xe6451c 区段 Set ×2（"prompt_tokens" 13B/"total_tokens" 12B，convT64 装箱 0xe644ea） |
| 日志 | 0xe64567/0xe645e3 NewLogger+zap ×2（gostr "get_request_tokenize_"；第二条 format Ghidra 渲染不全，置信 B） |
| 返回 | tokens（RAX）；model/functions 参数在反编译流中未使用（私有计数仅依赖 messages 文本——置信 A） |

## 未决问题（置信声明）
1. 公开链路 tokens=0 仍 Set(prompt_tokens/total_tokens=0)——真实计费计数在下游（p1/openai tokenize 仓库链，后续批次）。
2. 第二条 zap 日志的完整格式串未定（置信 B）。

## 证据分级
E1/E2/E3/E5 同批惯例（asm 114 条全量+伪代码+DB 调用边）。
