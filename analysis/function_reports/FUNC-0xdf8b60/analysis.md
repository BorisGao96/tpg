# FUNC-0xdf8b60 — `(*service).getStreamId`

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*service) getStreamId(c core.Context) (string, error, int)`（DWARF 原型） |
| 源位 | service_completions.go:622 |
| 指令数 | 93（entry 0xdf8b60，body_end(excl) 0xdf8d25，body 453B；槽位 480B） |
| 调用方 | streamInit ×1、CompletionsEvaluate ×1、CompletionsEval ×1（DB 3 直呼） |

## 语义（伪源码 E2）
```go
func (s *service) getStreamId(c core.Context) (string, error, int) {
    uid, err := uuid.NewUUID()                       // github.com/google/uuid（v1 时间戳 UUID）
    if err == nil {
        buf := make([]byte, 36)                      // dst len 0x24
        text := uuid 文本化（36 字符连字格式；callee 为 uuid 包文本编码路径，Ghidra 符号 encodeHex 与 36 长度矛盾——见未决 1）
        streamId := md5.Encrypt(text)                // go-lego pkg/md5.(*md5).Encrypt（DEP-082，FUNC-0xdf4940 同包）
        return streamId, nil, 0
    }
    log.Error(c, "completion streamId uuid generat…", err.Error())   // 2 参
    return "", errors.Wrap(err, "completion streamId uuid generate error"), 0x277e   // 10110
}
```
- 错误码 0x277e=10110（asm MOV 0x277e 直证）；Wrap 消息 39 字符（0x27）。
- streamId 最终进入 setStreamParams 的 query 注入与 SSE 会话标识。

## 证据分级
直接证据：asm 93 条、NewUUID/encodeHex/md5.Encrypt/log.Error/errors.Wrap 调用边、0x277e 常量。推断（需注意）：36 字符文本格式按 dst 长度推定（8-4-4-4-12 连字格式）。

## 未决问题
1. Ghidra 将 uuid 文本化 callee 标为 `uuid.encodeHex(dst,uuid)`，但 encodeHex 产出 32 字符而 dst=36——实际应为 String()/MarshalText 连字格式；以被调地址反汇编复核为 P07 项（不阻塞：36 长度为硬证据）。
2. md5.Encrypt 内部算法属 go-lego 第三方（版本匹配级），不在业务重建分母。
