# FUNC-0xe1f940 — `getSplitMessages`（问题切分）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getSplitMessages(messages []Message) ([]string, int)` |
| 源位 | service_completions.go:3867 |
| 指令数 | 361（entry 0xe1f940，body_end(excl) 0xe1ffdb，body 1691B；槽位 1696B） |
| 调用方 | processSensitiveQuestionNew @DB 唯一直呼（0xe1ffe0，D 组） |

## 语义（伪源码 E2）
```go
func getSplitMessages(messages []Message) ([]string, int) {
    textArr, splitIdx := getMultiModalText(messages)          // 0xe1f965→FUNC-0xe1df80
    out := []string{}
    for idx, val := range textArr {
        if idx == splitIdx { splitIdx = len(out) }             // splitIdx 重映射：末消息首片在输出数组的下标
        runes := []rune(val)                                    // stringtoslicerune
        if len(runes) < 301 {                                   // 0x12d
            out = append(out, string(runes))
        } else {
            for len(runes) >= 301 {
                cut := -1
                for j := 299; j >= 250; j-- {                   // 0xfa=250 下限
                    if runes[j] 断点字符 { cut = j; break }      // 断点：',' '.' '。'(E3 80 82) '，'(EF BC 8C)——intstring 逐字节比（E1 常量直读）
                }
                if cut >= 0 { out = append(out, string(runes[:cut+1])); runes = runes[cut+1:] }
                else        { out = append(out, string(runes[:300])); runes = runes[300:] }
            }
            out = append(out, string(runes))                    // 余段 <301
        }
    }
    return out, splitIdx
}
```
- 切分目的：把末条问题文本按 ≤300 rune 分片（敏感词/审计分片处理粒度），断点优先在标点处断开。
- splitIdx 消费方为 D 组 processSensitiveQuestionNew（区分历史文本与当前问题分片）。

## 证据分级
直接证据：asm 361 条、301/300/250 阈值、4 个断点字符字节比对（0xBCEF/0x80E3/','/'.'）、growslice 追加形态。

## 未决问题
无。
