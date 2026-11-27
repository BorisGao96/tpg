// analysis.md — P06-B11 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe81de0 — `middleware.(*middleware).checkParamForCreateThread`（CreateThread 校验核心：嵌套 messages 循环）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (m *middleware) checkParamForCreateThread(c gin-core.Context) (int, int, string)` |
| 源位 | middle_param_validate.go:3713 |
| 指令数 | 378（entry 0xe81de0，body_end(excl) 0xe82545，body 1893B；master 槽位 1920B，两口径并存） |
| 调用方 | wrapper 闭包 FUNC-0xe81ba0 @0xe81fd7（CALL 0xe81de0，B10 已钉） |
| 结构 | body-简核：无 ApiKeyString/GetKeyInfo/白名单/Range 助手；校验=绑定 + messages 循环（role 枚举 + content 非空） |

## 语义（伪源码重建；asm+伪代码+DB 三方一致 E5）
```go
func (m *middleware) checkParamForCreateThread(c core.Context) (int, int, string) {
    var bodyBytes []byte
    if c.Request().Body != nil { bodyBytes, _ = io.ReadAll(...) }          // 0xe81e14/0xe81e3c；0xe81e55 convI2I(0xfa5aa0)；0xe81e62 io.ReadAll
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))            // 回卷① 0xe81e8d-0xe81f90 区（常量族同 Create*）
    reply := new(entity.CreateThreadParam)                                 // 0xe81fa4 LEA 0xfc78a0（B10 E1 互证 24B/ptrdata 0x8：Messages []*CreateMessageParam 单字段）+ newobject；*Param 类型 0xf16920
    err := c.ShouldBindJSON(reply)                                         // fun[50] @itab+0x1a8 0xe81fc7→CALL 0xe81fe3
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))            // 回卷②（0xe82005-0xe820fa；★布局差异：回卷在错误分支判定前，与 e7e4e0 错误路内回卷不同，语义等价）
    if err != nil {
        log.Error(c, []interface{}{err.Error(), c.Mid()})                  // 0xe82141 error.Error（error itab+0x18）；0xe82167 fun[27] Mid；0xe82231 log.Error
        return 400, 1001, "请检查参数类型和必传参数"                         // {0x11199dc,36B}
    }
    for _, msg := range reply.Messages {                                   // 循环（伪代码 uVar4/uVar5=Messages.array/len；元素 *CreateMessageParam）
        if !((msg.Role.len == 4 && *(uint32*)msg.Role.ptr == 0x72657375 /*"user"*/) ||
             (msg.Role.len == 9 && *(uint64*)msg.Role.ptr == 0x6e61747369737361 /*"assistan"*/ && msg.Role.ptr[8] == 't')) {
            reason = "role参数取值应为user或assistant"; goto reject         // 38B@0x111c944（0xe824e6；内联立即数比较，无 memequal）
        }
        if msg.Content.len == 0 {                                          // content 非空检查（CreateMessageParam.Content @+0x10）
            reason = "content参数不能为空"; goto reject                     // 25B@0x1109d42（0xe824ff，len 0x19）
        }
    }
    // 放行：
    b, _ := json.Marshal(interface{}(*reply))                              // 0xe82322 convTslice(Messages)（0x40fdc0）+ 0xe82339 json.Marshal（type 0xfc78a0）
    c.Request().Body = io.NopCloser(bytes.NewBuffer(b))                    // 回卷③ 0xe8234d-0xe824xx 区
    return 200, 0, ""
// reject（0xe82255 区→0xe8226e-0xe82305）:
//   log.Error(c, []interface{}{"check param range not allow", reason})（静态串头 0x1af1a40={0x110df97,28B} 0xe82282；convTstring 0xe82297）
//   return 400, 1001, reason（0xe822e9 EAX=0x190/0xe822ee EBX=0x3e9/reason=[RSP+0x28/0x50]）
}
```

## 字段校验矩阵（CreateThreadParam 0xfc78a0 24B，B10 E1：messages []*CreateMessageParam）
| 字段 | 规则 | 坐标 | 失败三元组 |
|---|---|---|---|
| 整体 JSON | ShouldBindJSON | fun[50] 0xe81fe3 | (400,1001,"请检查参数类型和必传参数" 36B) |
| Messages[].Role | 枚举 {user, assistant}（4B/8B+1B 内联立即数；编译器无 memequal） | 循环区 0xe823xx-0xe824xx；违例串 0xe824e6 | (400,1001,"role参数取值应为user或assistant" 38B) |
| Messages[].Content | 非空（len==0 拒绝；无长度上限） | 违例串 0xe824ff LEA 0x1109d42 len 0x19 | (400,1001,"content参数不能为空" 25B) |
| Messages 数组为空 | **放行**（循环零次；无"messages 非空数组"门——census 中 "messages参数不能为空数组" 串不在本函数引用集） | — | — |
| — | 全部通过 | — | (200,0,"") + 请求体重写 |

违例共性：log.Error(c, ["check param range not allow", reason])（0x1af1a40）→ (400,1001,reason)。与 Create* 全链核不同：**无 model 白名单路、无 500/codeText 路**（全函数无 admManageApi 调用）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 0xe81fa4 LEA 0xfc78a0；0xe81fc7 fun[50]；0xe81fe3 CALL |
| 回卷②提前 | 0xe82005 Request→0xe820fa（先于 0xe82141 err.Error 判定区） |
| 绑定失败路 | 0xe82141/0xe82167/0xe82231；0xe82240 LEA 0x11199dc |
| role 内联比较 | 0xe823xx 区（立即数 0x72657375/0x6e61747369737361+'t'，伪代码 piVar2 渲染） |
| role 违例串 | 0xe824e6 LEA 0x111c944（38B） |
| content 检查 | 0xe824ff LEA 0x1109d42 + 0xe824fa MOV ECX,0x19 |
| 公共违例尾 | 0xe8226e newobject [2]interface{}；0xe82282 LEA 0x1af1a40；0xe82297 convTstring；0xe822e4 log.Error；0xe822e9-0xe822f8 返回 |
| 收尾 | 0xe82322 convTslice 0x40fdc0；0xe82339 json.Marshal；回卷③；200 |

## 与 e82820（CreateMessage）/e85d00 骨架对比
- 与 e82820 同为 body-简核（同常量集、同违例公共尾）；差异：本核循环于 reply.Messages（嵌套），e82820 校验单条 reply.Role（无 content 长度项差异——见 e82820 报告）。
- 与 e85d00（ThreadAndRun 的 Range 助手）共享 role 枚举逻辑与串 0x111c944，但 e85d00 **无 content 检查**、本核**有**——同一 role 规则两处落点，校验深度不对称（E2 实证，如实声明）。

## 跨批依赖 / 未决问题
- convTslice 0x40fdc0、json.Marshal 0x521c60、log.Error 0xd1bea0；role/content 串为 census 实证。
- messages 元素 nil 指针解引用行为同 e85d00（原源码语义，如实声明）。
- Content 无长度上限、无数组上限 → 大 payload 风格风险属业务语义，不落安全结论（P10 可验证）。

## 证据分级
E1（0xfc78a0 B10 互证）；E2 逐坐标；E3 DB 边（0xe81ba0→本核）；E5 三方一致。槽位 fun[18]/fun[27]/fun[37]/fun[50] 引自 ART-P06-094。
