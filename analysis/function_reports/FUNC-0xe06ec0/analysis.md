# FUNC-0xe06ec0 — `(*service).streamServerRun`（SSE 运行）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*service) streamServerRun(c core.Context)`（DWARF 原型） |
| 源位 | service_completions.go:1708 |
| 指令数 | 80（entry 0xe06ec0，body_end(excl) 0xe07025+5→0xe0702a，body 362B；槽位 384B） |
| 调用方 | DB 4 直呼：0xe05bc0(func9)/0xe05d80(func7)/0xe05de0(func6)/0xe05e40(func5)（C 组 96B goroutine 包装）——`go s.streamServerRun(c)` 形态 |

## 语义（伪源码 E2）
```go
func (s *service) streamServerRun(c core.Context) {
    w := c.ResponseWriter()                                  // itab fun[42]@0x168（ART-P06-094 slot42=ResponseWriter）
    h := w.Header()                                          // http.ResponseWriter itab fun[2]@0x28（ART-P06-094：ResponseWriter fun[2]=Header）
    key := textproto.CanonicalMIMEHeaderKey("X-Accel-Buffering")   // 常量@0x10ffc2c(17)，E1
    h[key] = []string{"no"}                                  // mapassign_faststr + [1]string
    req := c.Request()                                       // fun[37]@0x140
    rw := http.ResponseWriter(convI2I(w))                    // 0x5219xx convI2I（E2）
    s.es.ServeHTTP(rw, req)                                  // app/pkg/r3labs/sse Server.ServeHTTP（vendored SSE）
}
```
- SSE 会话生命周期闭环：doProcessQuestionStream→streamInit（id/参数）→func5/6/7/9 goroutine 包装→streamServerRun→r3labs/sse 事件泵。
- `X-Accel-Buffering: no` 显式禁用 nginx 类反代缓冲（SSE 必需头）。

## 证据分级
直接证据：asm 80 条、常量 "X-Accel-Buffering"/"no"、fun[42]/fun[37]/fun[2] 槽位（ART-P06-094 互证 E5）。

## 未决问题
r3labs/sse Server.ServeHTTP 的事件产生源（channel 写入方）在 C 组 doProcessQuestionStream 侧，本组不追。
