// analysis.md — P06-B13 组 D 语义分析（人工分析，非工具输出）
# FUNC-0xe24260 — `processSensitiveAnswerNewForNotStream.func1`（逐片答案检测协程）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (s *service) processSensitiveAnswerNewForNotStream.func1(i int)`；捕获 wg/[]int32 questionAllRune/s/c/sensitiveRst/共享 content+reasoning 串指针/分支标记 |
| 源位 | service_completions.go:4277（DWARF；func1.1 :4278） |
| 指令数 | 290（entry 0xe24260，body_end(excl) 0xe24808，body 1448B；master 槽位 1472B，两口径并存） |
| DB 直呼入边 | 0（经 func2 跳板 newproc） |

## 语义（伪源码重建；asm+伪代码一致，E5）
```go
defer processSensitiveAnswerNewForNotStream_func1_1()        // panic 守卫 + wg.Add(-1)
time.Sleep(time.Duration(i) * 20ms)                          // @0xe2436f（错峰）
end := min(i+300, len(questionAllRune))                      // :106-107 min
chunk := string(questionAllRune[i:end])                      // slicerunetostring @0xe243e0
isHit, isMask, maskContent, err, errCode := s.processSensitiveAnswerCommon(c, chunk)   // @0xe24400
if err != nil {
    sensitiveRst[i/300] = SensitiveAnswerRst{IsHit: false, IsMask: false, Err: err, ErrCode: errCode}
    return
}
if maskContent != "" {                                        // :143 掩写串非空
    if *branchFlag == 0 {                                     // Content 分支
        *contentPtr = strings.Replace(*contentPtr, chunk, maskContent, -1)   // @0xe24545
    } else {                                                  // ReasoningContent 分支
        *reasoningPtr = strings.Replace(*reasoningPtr, chunk, maskContent, -1) // @0xe2460c
    }
    isHit, isMask = <回读返回值>
}
if isHit  { sensitiveRst[i/300] = {IsHit: true,  IsMask: false}; return }
if !isMask{ sensitiveRst[i/300] = {IsHit: false, IsMask: false}; return }
sensitiveRst[i/300] = {IsHit: false, IsMask: true}
```
- 掩写为**共享可变串指针原位替换**（跨协程数据竞争设计如此；分片不重叠使文本冲突面有限——asm 事实，非并发安全声明）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 错峰 | 0xe2436f time.Sleep（×20000000） |
| 双串择一 | *local_28==0 分支（伪代码 :145/:164）；slicerunetostring ×3 |
| Replace | 0xe24545/0xe2460c strings.Replace(-1) |
| defer | LEA 0xe24820 @0xe24343 |

## 证据分级
E2 asm/伪代码逐坐标；E3 DB 边（出边 22 直呼含 AnswerCommon）；E5 三方一致。
