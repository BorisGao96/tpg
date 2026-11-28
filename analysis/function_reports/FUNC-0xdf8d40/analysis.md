# FUNC-0xdf8d40 — `(*service).setStreamParams`

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*service) setStreamParams(c core.Context, streamId string) (string, error, int)`（RTTI from_rtti_method 一致） |
| 源位 | service_completions.go:633 |
| 指令数 | 157（entry 0xdf8d40，body_end(excl) 0xdf9025，body 741B；槽位 768B） |
| 调用方 | streamInit ×1、CompletionsEvaluate ×1、CompletionsEval ×1（DB 3 直呼） |

## 语义（伪源码 E2）
```go
func (s *service) setStreamParams(c core.Context, streamId string) (string, error, int) {
    req := c.Request()
    params := make(url.Values)                       // duffzero+fastrand 映射头
    m, err := url.parseQuery(req.URL.RawQuery)       // net/url 内部 parseQuery（Ghidra 形态 (Values,string)）
    if err == nil {
        m["stream"] = []string{streamId}             // mapassign_faststr + [1]string
        req.URL.RawQuery = params.Encode()           // 回写请求 query
        return "", nil, 0
    }
    log.Error(c, "completion parse query error:", err.Error())
    return "", errors.Wrap(err, "completion parse query error"), 0x277f   // 10111
}
```
- 语义：把 streamId 作为 query 参数 `stream` 注入当前请求（供上游/会话追踪），错误码 0x277f=10111。
- 与 MOD-011 ParamValidate 族无同名函数（属服务内会话态，非参数校验）。

## 证据分级
直接证据：asm 157 条、"stream"(6)/"completion parse query error"(28) 常量、0x277f。推断：parseQuery 实为 url.ParseQuery 路径（Ghidra 符号）；(string,error,int) 的 string 返回恒空（asm 返回点零值）。

## 未决问题
无。
