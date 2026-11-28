# FUNC-0xdf5440 — `contentAuditEnabledForContext`

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func contentAuditEnabledForContext(c core.Context, contentFilter bool) bool` |
| 源位 | service_completions.go:154 |
| 指令数 | 75（entry 0xdf5440，body_end(excl) 0xdf557f，body 319B；槽位 320B） |
| 调用方 | DB 10 直呼：doProcessQuestionNotStreamForEvaluate ×2、doProcessQuestionNotStreamForEval ×2、CompletionsEvaluate.func1、CompletionsEval.func1、doProcessQuestionForEvaluate、doProcessQuestionForEval、processSensitiveInput、processMain、processMainNotStream、getCompletionTraceLogData（均在 MOD-033 包内） |

## 语义（伪源码 E2）
```go
func contentAuditEnabledForContext(c core.Context, contentFilter bool) bool {
    if !contentFilter { return false }
    keyInfo := adm_manage_api_repo.ContextKeyInfo(c)      // 上下文取 KeyInfoResponse
    if keyInfo == nil { return true }                     // 无 KeyInfo → 缺省开启
    // keyInfo.Data 内字符串列表逐项：
    for _, item := range keyInfo.Data.<列表字段> {
        if len(item) == 13 && item == "content_audit" { return true }
    }
    return false
}
```
- "content_audit" 常量 memequal(len 13)（E2 asm）；KeyInfoResponse.Data 经两跳 duffcopy（0x4746ec，48B 块）。
- 语义：内容审核 = 用户显式 contentFilter 开 且（无 key 信息 或 key 白名单含 content_audit）。

## 证据分级
直接证据：asm/反编译一致（E5）；ContextKeyInfo 为 adm_manage_api_repo 包函数（DB 边）。

## 未决问题
KeyInfoResponse.Data 内部字段名（列表字段）未逐一落盘（Ghidra 字段符号，P07 可从类型元数据补全）；不阻塞语义结论。
