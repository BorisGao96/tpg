# FUNC-0xe06b60 — `(*service).streamInit`（流式会话初始化）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*service) streamInit(c core.Context) (string, error, int)`（DWARF 原型） |
| 源位 | service_completions.go:1688 |
| 指令数 | 169（entry 0xe06b60，body_end(excl) 0xe06eae，body 846B；槽位 864B） |
| 调用方 | doProcessQuestionStream @DB 唯一直呼（0xe048e0，C 组） |

## 语义（伪源码 E2）
```go
func (s *service) streamInit(c core.Context) (string, error, int) {
    streamId, err, errCode := s.getStreamId(c)                     // 0xe06b87→FUNC-0xdf8b60
    if err != nil { goto fail(errCode, err) }                      // JNZ 0xe06d34
    err, errCode = s.setStreamParams(c, streamId)                  // 0xe06bba→FUNC-0xdf8d40；err.tab RCX 判
    if err != nil { goto fail(errCode, err) }
    return streamId, nil, 0
fail:
    c.Set("status", strconv.FormatInt(errCode, 10))                // 键@0x10efff8(6)；FormatInt(0x48d160)
    c.Set("http_code", 500)                                        // 键@0x10f69e9(9)；int eface{0xf3a640, &rodata 0x1f4}（E1 实读=500）
    c.Set("reply_rst", string(getErrorEventDataFromErrCode(errCode)))   // 0xe18fe0→FUNC-0xe18fe0
    log.NewLogger(c).Info(s.getCompletionTraceLogData())           // 0xe19380（D 组）1 参
    return "", err, errCode
}
```
- 两条失败路径代码块完全同构（asm 镜像 0xe06bd8-0xe06e40 / 0xe06d46-0xe06e40）。
- Set 全部走 Context itab fun[43]@0x170（ART-P06-094 slot43=Set，E5）。
- 意义：流式链入口统一错误出口——任何 streamId/参数失败都以 http_code=500 + codeText JSON 落上下文，由后续流式写出器消费。

## 证据分级
直接证据：asm 169 条、DB 27 出边（直呼 21/间呼 6=3×Set+2×?+fun 槽位）、常量 status/http_code/reply_rst/500。推断：getCompletionTraceLogData 返回值作为 Info 单参（E2 寄存器流）。

## 未决问题
无。
