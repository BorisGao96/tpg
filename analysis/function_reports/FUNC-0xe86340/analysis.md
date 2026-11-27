// analysis.md — P06-B11 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe86340 — `middleware.(*middleware).checkParamForListRuns`（ListRuns 校验核心：与 ListAssistants 指令级同构）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (m *middleware) checkParamForListRuns(c gin-core.Context) (int, int, string)` |
| 源位 | middle_param_validate.go:4060 |
| 指令数 | 402（entry 0xe86340，body_end(excl) 0xe86bbb，body 2171B；master 槽位 2176B，两口径并存） |
| 调用方 | wrapper 闭包 FUNC-0xe86100 @0xe86351 区（CALL 0xe86340，B10 已钉） |
| 与 e7fe20 关系 | **指令级同构双胞胎**（同为 402 指令；常量集一致；差异=身份操作数：param 类型 0x1042920/*0xf16a20、栈偏移平移、callee rel32 重算） |

## 语义（伪源码重建；与 e7fe20 逐段同构，仅实体类型不同）
```go
func (m *middleware) checkParamForListRuns(c core.Context) (int, int, string) {
    var bodyBytes []byte
    if c.Request().Body != nil { bodyBytes, _ = io.ReadAll(...) }          // 0xe86377/0xe863a1；0xe863d5 区 convI2I(0xfa5aa0)+io.ReadAll 0xe863c7
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))            // 回卷① 0xe863f2-0xe8650c 区（常量族同）
    reply := new(entity.ListRunsParam)                                     // 0xe86505 LEA 0x1042920（B10 E1 互证 56B，字段族=ListAssistantsParam）+ newobject；*Param 类型 0xf16a20
    if err := c.ShouldBindQuery(reply); err != nil {                       // fun[52] @itab+0x1b8 0xe86521→CALL 0xe8653d
        log.Error(c, []interface{}{err.Error(), c.Mid()})                  // error.Error itab+0x18 0xe86550；fun[27] Mid 0xe86576；log.Error 0xe86637
        return 400, 1001, "请检查参数类型和必传参数"                         // {0x11199dc,36B}（0xe86646）
    }
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))            // 回卷② 0xe86672-0xe86762 区
    if reply.Limit == 0 { reply.Limit = 20 }                               // 默认 20（坐标见下表）
    if !(reply.Limit-1 <= 99) { return reject("limit参数应大于等于1，小于等于100") }   // 45B@0x1125275（0xe86843）
    if reply.Order == "" { reply.Order = "desc" }                          // 默认 "desc"（0x10ea577，0xe8685a）
    if !(reply.Order == "asc" || reply.Order == "desc") { return reject("order参数应取值asc或者desc") }  // 33B@0x1115482（0xe86938）
    // 违例公共尾：log.Error(c, ["check param range not allow", reason])（0x1af1a40 0xe869ad）→ (400,1001,reason)
    replyNew := reply（含默认值）
    b, _ := json.Marshal(interface{}(replyNew))                            // 0xe86a51 json.Marshal
    c.Request().Body = io.NopCloser(bytes.NewBuffer(b))                    // 回卷③ 0xe86a7c-0xe86b6a 区
    return 200, 0, ""
}
```

## 字段校验矩阵（ListRunsParam 0x1042920 56B，B10 E1：limit/order/after/before）
| 字段 | 规则 | 失败三元组 |
|---|---|---|
| Limit | 默认 0→20；[1,100] | (400,1001,"limit参数应大于等于1，小于等于100" 45B) |
| Order | 默认 ""→"desc"；{asc,desc} | (400,1001,"order参数应取值asc或者desc" 33B) |
| After/Before | 透传 | — |
| 整体查询串 | ShouldBindQuery | (400,1001,"请检查参数类型和必传参数" 36B) |
| — | 全部通过 | (200,0,"") + 请求体重写 |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| limit 默认 20 | 0xe86806 区 CMP + MOV 0x14（判据坐标与 e7fe20 平移对应） |
| limit 违例串 | 0xe86843 LEA 0x1125275 |
| order 默认 desc | 0xe8685a LEA 0x10ea577 |
| order 违例串 | 0xe86938 LEA 0x1115482 |
| 公共尾 | 0xe869ad LEA 0x1af1a40；log.Error 0xe86a11 |
| 收尾 | 0xe86a51 json.Marshal；0xe86a7c Request；回卷③；200 尾 |

## List* 三核骨架对比（收束）
| 核 | param 类型 | 指令数 | 增量 |
|---|---|---|---|
| e7fe20 ListAssistants | 0x1042860/*0xf169a0 | 402 | 基准 |
| e831e0 ListMessages | 0x1056a00/*0xf169e0（+run_id @+0x38） | 413 | RunId 透传搬运 +11 |
| e86340 ListRuns | 0x1042920/*0xf16a20 | 402 | 与基准指令级同构（身份操作数差异） |
三者共享：默认 20/"desc"、上限 100、枚举 {asc,desc}、违例串 0x1125275/0x1115482、公共尾 0x1af1a40+"check param range not allow"、marshal 重写、200。

## 未决问题（置信声明）
1. 与 e7fe20 的"同构"为归一化判定：常量集/CALL 目标集/控制流结构全同，指令数相同；逐指令操作数 diff 未在本批展开成表（归一化口径：结构+常量集+Callee 集合三级全等，置信 A）。
2. limit 负数下溢推演同 e7fe20（置信 B）。

## 证据分级
E1（0x1042920 B10 互证）；E2 逐坐标；E3 DB 边（0xe86100→本核）；E5 三方一致。槽位 fun[18]/fun[27]/fun[37]/fun[52] 引自 ART-P06-094。
