// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# ProcessWebSearch.func1（WebSearch HandlerFunc 体）

## 身份
| 项 | 值 |
|---|---|
| 源位 | middle_process_web_search.go:54 |
| 指令数 | 122（entry 0xe92b80，body 排他端 0xe92df7，body 631B） |
| 下游 | doProcessWebSearch 0xe92e00 @0xe92be0（rel32=0x21b ✓）；time.Now 0x4d8300×2/time.Time.Sub 0x4d7c40；convT64 0x40fca0；textproto.CanonicalMIMEHeaderKey 0x741300；mapassign_faststr 0x417e60；newobject 0x412380；convT 0x40fac0；strconv.FormatInt 0x48d160；gcWriteBarrier2/morestack |

## 语义（伪源码；asm+伪代码+DB 三方一致 E5）
```go
func(c core.Context) {
    t0 := time.Now()
    httpCode, errCode, reason := m.doProcessWebSearch(c)
    c.Set("process_web_search_cost", time.Since(t0).Milliseconds())   // key 23B@0x1107317；slot43 Set（itab+0x170）；convT64 装箱
    if httpCode == 200 { return }                                     // CMP 0xc8 @0xe92c72
    h := c.Writer().Header()                                          // slot42 Writer（itab+0x168）→slot2 Header（+0x28）
    h["Content-Type"] = []string{"application/json; charset=utf-8"}   // CanonicalMIMEHeaderKey(12B@0x10f9b9d)+mapassign_faststr；[]string{31B@0x111230e} newobject+写屏障
    errRes := openai_model_entity.OpenaiNotStreamErrorResponse{       // convT type 0xfc75a0；栈 32B=双 string
        /*字段0*/ strconv.FormatInt(errCode, 10),                     // 0xe92d4a
        /*字段1*/ reason,
    }
    c.AbortWithStatus(httpCode, errRes)                               // slot2 AbortWithStatus（itab+0x28，gin-core 表槽2）
}
```

## 边界口径
- 打点无条件（含 200 路）；Set 值 int64 装箱。
- AbortWithStatus 仅非 200；200 路直接返回（响应由下游写）。字段名为推断（OpenaiNotStreamErrorResponse 字段 DWARF 未解码，布局 32B 双 string 实证）；errRes 变量名/类型来自 DWARF 未解析局部变量表（errRes OpenaiNotStreamErrorResponse）。

## 证据
E2 asm+伪代码全坐标（LEA+len 对自证 3 组）；E5；gin 槽位引 ART-P06-094。置信 A。

【勘误 S-20261214-002（波3残量 526e87f 同族落码披露，asm 槽位亲证）】非 200 路信封形态：asm 实为 ResponseWriter(fun[42]@itab+0x168)→Header(+0x28) mapassign 写 Content-Type + AbortWithStatusJSON(fun[2]@+0x28)（ART-P06-094 表槽 2 记名 AbortWithStatusJSON）——上伪代码行 24 "AbortWithStatus" 记名不准，落码按同族 writeJSONContentType+AbortWithStatusJSON 形态。
