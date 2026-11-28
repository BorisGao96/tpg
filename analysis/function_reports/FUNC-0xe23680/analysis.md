// analysis.md — P06-B13 组 D 语义分析（人工分析，非工具输出）
# FUNC-0xe23680 — `processSensitiveAnswerNewForNotStream`（答案侧非流式检测）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (s *service) processSensitiveAnswerNewForNotStream(c core.Context, answer json.RawMessage) (bool, bool, json.RawMessage, error, int)`（isHit, isMask, reply, err, errCode） |
| 源位 | service_completions.go:4244（DWARF；func1/func2 :4277，func1.1 :4278） |
| 指令数 | 606（entry 0xe23680，body_end(excl) 0xe241eb，body 2923B；master 槽位 2944B，两口径并存） |
| DB 直呼入边 | processMainNotStream ×1；doProcessQuestionNotStreamForEvaluate ×1；doProcessQuestionNotStreamForEval ×1 |

## 语义（伪源码重建；asm+伪代码一致，E5）
```go
var resp OpenaiNotStreamResponse
if err := json.Unmarshal(answer, &resp); ...                     // @0xe2370f
content, reasoning := "", ""
for _, ch := range resp.Choices {                                // 逐 Choice 平铺
    content += flatten(ch.Message.Content)                       // string / []interface{}(string+map 迭代)
    reasoning += <reasoning 平铺>                                 // concatstring2 ×4
}
questionAllRune := []rune(content)                               // stringtoslicerune @0xe23a00
numChunks := ceil(len(questionAllRune)/300)                      // 除法+修正（伪代码 :209-212）
wg := new(sync.WaitGroup); wg.Add(numChunks)
sensitiveRst := make([]SensitiveAnswerRst, numChunks)
for i := 0; i < len(questionAllRune); i += 300 {
    go processSensitiveAnswerNewForNotStream_func1(i)            // 经 func2 跳板 @0xe23da9
}
wg.Wait()
// 共享串掩写已完成于 func1（strings.Replace 原位）
resp.Choices[0].Message.Content = <掩写后 content>                // convTstring 回填 :271
resp.Choices[0].Message.ReasoningContent = <掩写后 reasoning>
replyJson := json.Marshal(resp)                                   // :292；Marshal err→沿用原 answer 字节
for _, rst := range sensitiveRst {                                // 首个命中归并（:302-346）
    if rst.ErrCode != 0 { return rst.IsHit?, rst.IsMask?, 原answer, rst.Err, rst.ErrCode }
    if rst.IsHit       { return true,  false, replyJson, nil, 0 }
    if rst.IsMask      { return false, true,  replyJson, nil, 0 }
}
return false, false, replyJson, nil, 0
```

## 与问题侧（0xe1ffe0）的结构对照
| 维度 | QuestionNew（问题侧） | 本函数（答案侧） |
|---|---|---|
| 分片单位 | 分片消息（getSplitMessages）+图片 URL | 300 rune 定长内容分片 |
| 错峰 | i*20ms | chunk*20ms（func1 内） |
| 仓库 | UniSensitive("tpg_api_1")/UniSensitiveImage | UniSensitive("tpg_api_2") 经 AnswerCommon |
| 归并 | 策略优先级链+安全应答改写 | 首个命中三元归并（errCode>IsHit>IsMask） |
| 处置 | hitAction 上抛调用方 | 内容原位掩写+信封返回 |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 分片除法 | 伪代码 :209-212（len/300 + 修正）；makeslice SensitiveAnswerRst :213 |
| 协程 | funcval F=0xe24260；跳板 F=0xe24200；newproc @0xe23da9 |
| 回填 | Choices[0].Message.Content/ReasoningContent convTstring @0xe23bb5/:265 |
| 归并 | 伪代码 :302-346（pb[0]=IsHit, pb[1]=IsMask, pb+8=ErrCode 步进 0x20） |

## 证据分级
E1 常量（300 分片常数）；E2 asm/伪代码逐坐标；E3 DB 边（3 入边）；E5 三方一致。

## 未决问题（置信声明）
1. SensitiveAnswerRst 精确字段序（IsHit/IsMask/Err/ErrCode 的 DWARF 全名与 0x20 步进布局）→ E1 专项（偏移 A；全名 C）。
2. reasoning 平铺分支的 Choice 选择（多 Choice 时归并域）→ asm 形态 A；意图 B。
