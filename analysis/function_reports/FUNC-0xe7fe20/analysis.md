// analysis.md — P06-B11 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe7fe20 — `middleware.(*middleware).checkParamForListAssistants`（ListAssistants 校验核心：limit/order 内联）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (m *middleware) checkParamForListAssistants(c gin-core.Context) (int, int, string)`（DWARF 局部：reply ListAssistantsParam*、replyNew、bodyBytes、reason、hitRange、err、errCode） |
| 源位 | middle_param_validate.go:3545 |
| 指令数 | 402（entry 0xe7fe20，body_end(excl) 0xe8069b，body 2171B；master 槽位 2176B，两口径并存） |
| 调用方 | wrapper 闭包 FUNC-0xe7fbe0 @0xe7ff12（CALL 0xe7fe20，B10 已钉） |
| 下游 | 无业务下游（Range 助手逻辑**内联**于本核，无独立 checkParamRangeForListAssistans* 函数——组内核+助手两级仅在 Create*/Modify* 族存在） |

## 语义（伪源码重建；asm+伪代码+DB 三方一致 E5）
```go
func (m *middleware) checkParamForListAssistants(c core.Context) (int, int, string) {
    var bodyBytes []byte
    if c.Request().Body != nil { bodyBytes, _ = io.ReadAll(...) }          // 0xe7fe57/0xe7fe81 Request；0xe7fe9a convI2I(0xfa5aa0)；0xe7fea7 io.ReadAll
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))            // 0xe7fed2-0xe7ffd1 回卷①（常量族与 Create* 全同：0x100a7e0/0x1af6aa0/0xfa5fa0/0x1009ee0/0xffca80/0x1afb398/0x1afb3c0）
    reply := new(entity.ListAssistantsParam)                               // 0xe7ffe5 LEA 0x1042860（B10 E1 互证 56B/ptrdata 0x30）+0xe7ffec newobject；*Param 类型 0xf169a0
    if err := c.ShouldBindQuery(reply); err != nil {                       // ★fun[52] @itab+0x1b8 0xe80001→CALL 0xe8001d（查询串绑定，B10 互证）
        log.Error(c, []interface{}{err.Error(), c.Mid()})                  // 0xe80030 error.Error（error itab+0x18）；0xe80056 fun[27] Mid；0xe80117 log.Error
        return 400, 1001, "请检查参数类型和必传参数"                         // {0x11199dc,36B}
    }
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))            // 0xe80152-0xe80242 回卷②
    if reply.Limit == 0 { reply.Limit = 20 }                               // 0xe802b1 CMP [RSP+0x138],0；0xe802bc MOV qword,0x14 —— 默认 20
    if !(reply.Limit-1 <= 99) {                                            // 0xe802d0 DEC RCX；0xe802d3 CMP RCX,0x63；JBE 0xe8032f 放行 —— limit ∈ [1,100]
        return limitReject(400, 1001, "limit参数应大于等于1，小于等于100")   // 45B@0x1125275（0xe80323，EAX=0x1+ECX=0x2d+RDX=ptr → 0xe8041f 公共违例尾）
    }
    if reply.Order == "" { reply.Order = "desc" }                          // 0xe8032f CMP [RSP+0x148],0；0xe8033a LEA 0x10ea577 +0xe80349 len=4 —— 默认 "desc"
    if !(reply.Order == "asc" || reply.Order == "desc") {                  // 0xe80365 len==3+word 0x7361"as"+byte 'c'；0xe80378 len==4+dword 0x63736564"desc"（内联立即数比较，无 memequal）
        return orderReject(400, 1001, "order参数应取值asc或者desc")          // 33B@0x1115482（0xe80418）
    }
    // 公共违例尾 0xe8041f-0xe804f6：log.Error(c, []interface{}{"check param range not allow", reason})（静态串头 0x1af1a40={0x110df97,28B}；newobject [2]interface{} 0xf4c320 0xe80479；convTstring 0xe804a2；log.Error 0xe804f1）→ return (400,1001,reason)
    replyNew := reply（含默认值）                                           // 0xe80386 区 56B 值拷贝到 [RSP+0xc8..0xf8]
    b, _ := json.Marshal(interface{}(replyNew))                            // 0xe80522 convT + 0xe80531 json.Marshal 0x521c60
    c.Request().Body = io.NopCloser(bytes.NewBuffer(b))                    // 0xe8055c-0xe8064a 回卷③（重写查询参数化后的 body）
    return 200, 0, ""                                                      // 0xe8067d 区（EAX=0xc8/EBX=0/ECX=0）
}
```

## 字段校验矩阵（ListAssistantsParam 0x1042860 56B，B10 E1：form:"limit/order/after/before"）
| 字段 | 规则 | 坐标 | 失败三元组 |
|---|---|---|---|
| 整体查询串 | ShouldBindQuery 绑定失败 | fun[52] 0xe8001d；分支 0xe80020 区 | (400,1001,"请检查参数类型和必传参数" 36B) |
| Limit | **默认 0→20**；有效域 [1,100]（DEC+CMP 0x63 口径，无负数通道——query 绑定整数为截断语义，非负性由 DEC 下溢承接） | 0xe802b1/0xe802bc/0xe802d0-0xe802d7 | (400,1001,"limit参数应大于等于1，小于等于100" 45B) |
| Order | **默认 ""→"desc"**；枚举 {"asc","desc"}（4B/3B 内联立即数） | 0xe8032f-0xe80384 | (400,1001,"order参数应取值asc或者desc" 33B) |
| After/Before | 不校验，原样透传（分页游标） | 0xe80386 区值拷贝携带 | — |
| — | 全部通过 | — | (200,0,"") + 请求体重写 |

违例共性：log.Error(c, ["check param range not allow", reason])（静态串头 0x1af1a40）→ (400,1001,reason)。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| limit 默认 20 | 0xe802b1 CMP；0xe802bc MOV ,0x14 |
| limit 上界 100 | 0xe802d0 DEC；0xe802d3 CMP 0x63；0xe802d7 JBE |
| limit 违例串 | 0xe80323 LEA 0x1125275 + EAX=0x1/ECX=0x2d 0xe80319/0xe8031e |
| order 默认 desc | 0xe8032f CMP；0xe8033a LEA 0x10ea577；0xe80349 MOV ,4 |
| order 枚举 | 0xe80365/0xe8036b/0xe80372（asc 3B 内联）；0xe80378/0xe8037e（desc dword 0x63736564） |
| order 违例串 | 0xe80418 LEA 0x1115482 |
| 违例公共尾 | 0xe80479 newobject；0xe804a2 convTstring；0xe804f1 log.Error；0xe8048d LEA 0x1af1a40 |
| 收尾 | 0xe80531 json.Marshal；0xe8055c Request；回卷③ 至 0xe8064a；0xe8067d+ 200 |

## List* 三核骨架对比（e7fe20 / e831e0 / e86340）
- 三者骨架逐段同构：读体+回卷×3、ShouldBindQuery、绑定失败路（同常量集）、limit/order 校验块、违例公共尾、marshal+重写、200。
- 差异：e831e0（ListMessages）多 RunId 字段透传（+11 指令，413 vs 402；limit/order 判据坐标平移：默认 20 @0xe83691、上界 @0xe836a8、默认 desc @0xe8371f/0xe8372e、违例串 0xe83708/0xe83820）；e86340（ListRuns）与 e7fe20 指令数相同（402）且常量集一致（param 0x1042920/*0xf16a20 vs 0x1042860/*0xf169a0），为指令级同构双胞胎（身份操作数差异）。
- 与 Create* 全链四核对比：无 ApiKeyString/GetKeyInfo/白名单/Range 助手（List 族无 Range 助手函数，校验内联）；绑定改 fun[52] ShouldBindQuery；校验对象为分页族而非业务字段。

## 跨批依赖 / 未决问题
- code.codeText 未用（List 族无 500 路——全函数无 admManageApi 调用，E2 实证）。
- limit 负数输入（query "limit=-1"）经绑定截断为负 int → DEC 下溢 CMP：`-1-1=0xFF..FE ≤ 0x63` 不成立（无符号比较）→ 违例拒收 ✓（推演自 JBE 无符号语义，置信 B，动态验证留 P10）。
- 重写后的 body（marshal ListParam）与 ShouldBindQuery 的关系（下游若再绑 query 不受 body 影响；重写意义=审计/透传一致化）→ P07/P10 核实（置信 B）。

## 证据分级
E1（0x1042860 B10 互证；0x10ea577 "desc" 4B census 实证）；E2 逐坐标；E3 DB 边（0xe7fbe0→本核）；E5 三方一致。槽位 fun[18]/fun[27]/fun[37]/fun[52] 引自 ART-P06-094。
