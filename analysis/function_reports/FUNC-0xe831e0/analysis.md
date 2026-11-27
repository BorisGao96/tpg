// analysis.md — P06-B11 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe831e0 — `middleware.(*middleware).checkParamForListMessages`（ListMessages 校验核心：limit/order + RunId 透传）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (m *middleware) checkParamForListMessages(c gin-core.Context) (int, int, string)` |
| 源位 | middle_param_validate.go:3819 |
| 指令数 | 413（entry 0xe831e0，body_end(excl) 0xe83ab3，body 2259B；master 槽位 2272B，两口径并存） |
| 调用方 | wrapper 闭包 FUNC-0xe82fa0 @0xe832d2（CALL 0xe831e0，B10 已钉） |
| 与 e7fe20 关系 | 同骨架（402 指令）+ RunId 字段搬运 11 指令；非逐指令同构（RunId 拷贝/字段偏移差异） |

## 语义（伪源码重建；asm+伪代码+DB 三方一致 E5）
```go
func (m *middleware) checkParamForListMessages(c core.Context) (int, int, string) {
    var bodyBytes []byte
    if c.Request().Body != nil { bodyBytes, _ = io.ReadAll(...) }          // 0xe83253/0xe8327d；0xe8329c-0xe83379 回卷①（常量族同）
    reply := new(entity.ListMessagesParam)                                 // 0xe833a5 LEA 0x1056a00（B10 E1 互证 72B/ptrdata 0x40）+ newobject；*Param 类型 0xf169e0
    if err := c.ShouldBindQuery(reply); err != nil {                       // fun[52] @itab+0x1b8 0xe833c1→CALL 0xe833e0 区
        log.Error(c, []interface{}{err.Error(), c.Mid()})                  // error.Error itab+0x18 / fun[27] Mid / log.Error 0xd1bea0
        return 400, 1001, "请检查参数类型和必传参数"                         // {0x11199dc,36B}（0xe834e6）
    }
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))            // 回卷②
    if reply.Limit == 0 { reply.Limit = 20 }                               // 0xe83686 CMP [RSP+0x158],0；0xe83691 MOV ,0x14
    if !(reply.Limit-1 <= 99) {                                            // 0xe836a5 DEC；0xe836a8 CMP 0x63；JBE 0xe83714
        return reject("limit参数应大于等于1，小于等于100")                   // 45B@0x1125275（0xe83708）
    }
    if reply.Order == "" { reply.Order = "desc" }                          // 0xe83714 CMP [RSP+0x168],0；0xe8371f LEA 0x10ea577；0xe8372e MOV ,4
    if !(reply.Order == "asc" || reply.Order == "desc") {                  // 同 e7fe20 内联立即数比较
        return reject("order参数应取值asc或者desc")                          // 33B@0x1115482（0xe83820）
    }
    // 违例公共尾：log.Error(c, []interface{}{"check param range not allow", reason})（0x1af1a40）→ (400,1001,reason)
    replyNew := reply（含默认值；RunId 原样携带）                            // 0xe83866 区 72B 值拷贝（RunId @+0x38 不校验）
    b, _ := json.Marshal(interface{}(replyNew))
    c.Request().Body = io.NopCloser(bytes.NewBuffer(b))                    // 回卷③
    return 200, 0, ""
}
```

## 字段校验矩阵（ListMessagesParam 0x1056a00 72B，B10 E1：limit/order/after/before/run_id）
| 字段 | 规则 | 坐标 | 失败三元组 |
|---|---|---|---|
| 整体查询串 | ShouldBindQuery | fun[52] 0xe833c1 区 | (400,1001,"请检查参数类型和必传参数") |
| Limit | 默认 0→20；[1,100] | 0xe83686/0xe83691；0xe836a5-0xe836ac | (400,1001,"limit参数应大于等于1，小于等于100" 45B) |
| Order | 默认 ""→"desc"；{asc,desc} | 0xe83714-0xe8372e | (400,1001,"order参数应取值asc或者desc" 33B) |
| After/Before | 透传 | 值拷贝携带 | — |
| RunId | **不校验，透传**（B10 E1 form:"run_id" @+0x38；asm 无对应比较） | 值拷贝携带 | — |
| — | 全部通过 | — | (200,0,"") + 请求体重写 |

## 与 e7fe20/e86340 骨架对比
- 校验块判据、默认值、违例串与两兄弟完全同集（limit 0x14/0x63；order "desc"/asc/desc 内联立即数；串 0x1125275/0x1115482/0x10ea577/0x1af1a40）。
- 增量：RunId 字段搬运（+11 指令）——param 72B vs 56B，值拷贝区/字段偏移相应平移（limit 槽 0x158 vs 0x138 等）。
- ListRuns（e86340）与 ListAssistants（e7fe20）互为指令级同构双胞胎；ListMessages 与二者为"同骨架+增量字段"关系。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| limit 默认/上界 | 0xe83686；0xe83691 MOV ,0x14；0xe836a5 DEC；0xe836a8 CMP 0x63 |
| order 默认/枚举 | 0xe83714；0xe8371f LEA 0x10ea577；0xe8372e MOV ,4；枚举比较 0xe83751 区 |
| 违例串 | 0xe83708 LEA 0x1125275；0xe83820 LEA 0x1115482 |
| 公共尾 | 0x1af1a40 引用 + log.Error（0xe83887 区） |
| 收尾 | json.Marshal + 回卷③ + 200（0xe83960 区起） |

## 未决问题（置信声明）
1. RunId 仅透传（无格式/存在性校验）为 E2 实证（全函数无 run_id 相关比较）；业务过滤在下游 service（MOD 范围外）。
2. limit/order 边界语义与 e7fe20 相同（含负数下溢推演，置信 B）。

## 证据分级
E1（0x1056a00 B10 互证）；E2 逐坐标；E3 DB 边（0xe82fa0→本核）；E5 三方一致。槽位 fun[18]/fun[27]/fun[37]/fun[52] 引自 ART-P06-094。
