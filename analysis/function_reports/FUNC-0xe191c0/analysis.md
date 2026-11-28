# FUNC-0xe191c0 — `ParseEndpoint`

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func ParseEndpoint(endpoint string) (string, string)` |
| 源位 | service_completions.go:3332 |
| 指令数 | 114（entry 0xe191c0，body_end(excl) 0xe19365，body 421B；槽位 448B） |
| 调用方 | DB 2 直呼：getCompletionTraceLogData ×1 + 自递归 ×1（missing port 补 :80 重入） |

## 语义（伪源码 E2）
```go
func ParseEndpoint(endpoint string) (string, string) {
    if u, err := url.Parse(endpoint); err == nil && u.Host != "" { endpoint = u.Host }
    host, port, err := net.SplitHostPort(endpoint)
    if err != nil {
        if !strings.Contains(err.Error(), "missing port") { return "", "" }   // Index<0 → 空
        return ParseEndpoint(endpoint + ":80")                                 // 递归
    }
    if net.ParseIP(host) != nil { return host, port }                          // 直连 IP
    ips, err := net.LookupIP(host)
    if err != nil || len(ips) == 0 { return "", "" }
    return ips[0].String(), port                                               // DNS 首地址
}
```
- 常量 "missing port"(12)、":80"(3)（asm LEA 直读 E1）。

## 证据分级
直接证据：asm 114 条、url.Parse/SplitHostPort/ParseIP/LookupIP/IP.String 边（DB 全直呼）、递归边。

## 未决问题
无。
