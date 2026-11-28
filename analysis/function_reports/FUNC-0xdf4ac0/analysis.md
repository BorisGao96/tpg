# FUNC-0xdf4ac0 — `buildPlatformURL`

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func buildPlatformURL(req *nethttp.Request) string` |
| 源位 | agent_tools_report.go:15 |
| 指令数 | 100（entry 0xdf4ac0，body_end(excl) 0xdf4c9c，body 476B；槽位 480B） |
| 调用方 | Completions @0xdf5716（唯一 DB 入边）——tools kafka 上报的 URL 参数 |

## 语义（伪源码 E2）
```go
func buildPlatformURL(req *nethttp.Request) string {
    if req == nil { return "" }
    scheme := "http"
    if req.TLS != nil || strings.EqualFold(req.Header.Get("X-Forwarded-Proto"), "https") {
        scheme = "https"
    }
    host, port, err := net.SplitHostPort(req.RemoteAddr)
    if err != nil || host == "" || port == "" { return "" }
    var hostport string
    if strings.IndexByte(host, ':') < 0 { hostport = host + ":" + port }        // concatstring3
    else { hostport = "[" + host + "]:" + port }                                 // concatstring4，IPv6 括号
    return scheme + "://" + hostport                                            // concatstring3
}
```
- 常量："X-Forwarded-Proto"(17)、"https"(5)、"http"(4)、"["、"]:"、"://"（asm LEA 直读 E1）。
- 用途：为 agent tools 上报构造 `scheme://host:port` 平台回址；任何取不到 host/port 的场景静默返空串（上报 payload URL 为空）。

## 证据分级
直接证据：asm 100 条 + 反编译一致（E5）；textproto/EqualFold/SplitHostPort/IndexByteString/concatstring3/4 调用边 DB 全直呼。

## 未决问题
无。
