// analysis.md — P06-B12 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe8ec20 — `middleware.(*middleware).ProcessRetrieval.func1`（Retrieval 链 gin handler 闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func1(c gin-core.Context)`；m=[RDX+0x8] |
| 源位 | middle_process_retrieval.go:31（DWARF） |
| 指令数 | 122（entry 0xe8ec20，body_end(excl) 0xe8ee97，body 631B；master 槽位 640B，两口径并存） |
| 上游 | wrapper FUNC-0xe8eba0；下游 doProcessRetrieval 0xe8eea0 @0xe8ec80（rel32 自证 ✓） |

## 语义（伪源码重建；骨架同 browser func1，唯一整链级差异=无 trace 日志链）
```go
func(c core.Context) {
    start := time.Now()                                      // 0xe8ec53
    httpCode, errCode, reason := m.doProcessRetrieval(c)     // 0xe8ec80
    c.Set("process_retrieval_cost", time.Since(start).Milliseconds())  // 键 22B@0x1105d5c @0xe8eced；÷1e6 0xe8ecb0；convT64 0xe8ecd9；Set fun[43]@+0x170
    if httpCode != 200 {
        w := c.ResponseWriter(); h := w.Header()             // fun[42]/RW fun[2]
        h["Content-Type"] = []string{"application/json; charset=utf-8"}   // 0xe8ed54/0xe8ed6d/0xe8eda2（同 browser/prompt 常量集 0xf4d800/0x111230e/0x1038960）
        errRes := entity.ErrorRes{ strconv.FormatInt(errCode,10), reason }   // FormatInt 0xe8edea→[0x90]，reason→[0xa0]（0xfc75a0）
        // 无 getCompletionTraceLogData / NewLogger / zap / convTstring（asm 0 命中）
        c.AbortWithStatusJSON(httpCode, interface{}(errRes)) // convT 0xe8ee3a + fun[2]@+0x28 0xe8ee65
    }
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Set 键 | 0xe8ecf6? LEA 0x1105d5c + ECX=0x16 @0xe8ed06 |
| 信封 | FormatInt @0xe8edea；[0xa0]=[0x60] reason.ptr / [0xa8]=[0x30] reason.len；convT @0xe8ee3a |
| 无日志链 | 全函数 16 CALL 直接目标清单中无 0xd1b960/0xe592a0/0xad58c0（本报告 asm 文件可复核） |

## 未决问题（置信声明）
1. "retrieval 链无 trace 日志"为有意省略还是历史遗漏 → 无源码不可判，行为级问题留 P10 动态验证（asm 事实 A；意图 C）。

## 证据分级
E1 键串原图解码；E2 asm/伪代码逐坐标；E3 DB 边（→0xe8eea0 DIRECT）；E5 三方一致；接口槽位引自 ART-P06-094。
