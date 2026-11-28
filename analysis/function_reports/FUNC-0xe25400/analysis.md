# FUNC-0xe25400 — `(*service).processSensitiveAnswerNewForStream`

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*service) processSensitiveAnswerNewForStream(c core.Context, word string) (bool, bool, string, error, int)`（DWARF 原型 5 返回） |
| 源位 | service_completions.go:4419 |
| 指令数 | 25（entry 0xe25400，body_end(excl) 0xe25464，body 100B；槽位 128B 含对齐填充） |
| 调用方 | DB 3 直呼：doProcessQuestionForEvaluate、doProcessQuestionForEval、processMain（MOD-033 内） |

## 语义（伪源码 E2）
```go
func (s *service) processSensitiveAnswerNewForStream(c core.Context, word string) (bool, bool, string, error, int) {
    return s.processSensitiveAnswerCommon(c, word)     // FUNC-0xe24940（D 组，2752B 主体）
}
```
纯委托包装器：new→Common 的实现共用（流式入口别名）。25 指令 = morestack 序言 + 参数寄存器直通 + 尾跳。

## 证据分级
直接证据：asm 25 条、单一直呼出边 0xe24940。

## 未决问题
Common 主体语义归 D 组（0xe24940），本组不重复分析。
