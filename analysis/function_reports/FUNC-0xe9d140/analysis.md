// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# app/internal/router/middleware.(*middleware).ProcessWebSearchAndRetrieval.func1（WSR HandlerFunc 体）

## 身份
| 项 | 值 |
|---|---|
| 源位 | middle_process_web_search_and_retrieval.go:22 |
| 指令数 | 153（entry 0xe9d140，body 排他端 0xe9d494，body 852B） |
| 下游 | doProcessWebSearchAndRetrieval 0xe9d4a0（rel32 自证 ✓）；time.Now/time.Time.Sub/convT64（ms 打点）；textproto.CanonicalMIMEHeaderKey/mapassign_faststr；strconv.FormatInt；convT；AbortWithStatus |

## 语义（伪源码；与 ProcessWebSearch.func1 逐段同构，仅 doProcess 目标与打点 key 不同）
```go
func(c core.Context) {{
    t0 := time.Now()
    httpCode, errCode, reason := m.doProcessWebSearchAndRetrieval(c)
    c.Set("process_web_search_and_retrieval_cost", time.Since(t0).Milliseconds())  // key 37B@0x111b2cf,slot43=Set(itab+0x170)
    if httpCode == 200 {{ return }}
    h := c.Writer().Header()                       // slot42 Writer(itab+0x168)→slot2 Header(+0x28)
    h["Content-Type"] = []string{{"application/json; charset=utf-8"}}  // CanonicalMIMEHeaderKey+mapassign_faststr
    errRes := openai_model_entity.OpenaiNotStreamErrorResponse{{  // convT type 0xfc75a0 栈 32B=双 string
        /*字段0*/ strconv.FormatInt(errCode, 10),
        /*字段1*/ reason,
    }}
    c.AbortWithStatus(httpCode, errRes)            // slot2(itab+0x28)（gin-core 表槽2）
}}
```

## 边界口径
- 打点无条件（200 也打）；Set 值为 int64 装箱（convT64）。
- AbortWithStatus 仅非 200 路；200 路函数直接返回，响应由下游 handler 写。

## 证据
E2 asm+伪代码全坐标（LEA+len 成对自证：0x111b2cf/0x25、0x10f9b9d/0xc、0x111230e/0x1f）；E5 与 DB v1.2 调用边一致；gin 槽位引 ART-P06-094（Set=43/Writer=42/Header=2/AbortWithStatus=2，fun[i]@itab+0x18+8i）。置信 A。

【勘误 S-20261214-001（R5AA P2-1 整改随记）】非 200 路无条件 zap/trace 段（NewLogger 0xe9d380+getCompletionTraceLogData 0xe9d3c7+zap.log 0xe9d420）已落码——报告面伪代码本段若有缺漏以本注记为准；槽 2 记名 AbortWithStatusJSON（ART-P06-094 表）。
