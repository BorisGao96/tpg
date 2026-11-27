// analysis.md — P06-B11 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe85180 — `middleware.(*middleware).checkParamForCreateThreadAndRun`（CreateThreadAndRun 校验核心：全链+content_filter+嵌套委托）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (m *middleware) checkParamForCreateThreadAndRun(c gin-core.Context) (int, int, string)` |
| 源位 | middle_param_validate.go:3967 |
| 指令数 | 542（entry 0xe85180，body_end(excl) 0xe85ce5，body 2917B；master 槽位 2944B，两口径并存） |
| 调用方 | wrapper 闭包 FUNC-0xe84f40 @0xe85397 区（CALL 0xe85180，B10 已钉） |
| 下游 | checkParamRangeForCreateThreadAndRun FUNC-0xe85d00 @0xe8592b（rel32=976 自证 ✓） |

## 语义（伪源码重建；与 e83d80 同构 + 96B 参数 duffcopy 委托）
```go
func (m *middleware) checkParamForCreateThreadAndRun(c core.Context) (int, int, string) {
    // body 读+回卷①②：0xe851c0/0xe851e8 Request；0xe8520e io.ReadAll；回卷 0xe85242-0xe8535e 区（常量族同）
    reply := new(entity.CreateThreadAndRunParam)                   // 0xe8536a LEA 0x107f280（B10 E1 互证 96B/ptrdata 0x60：Thread 值内嵌 24B）+ newobject；*Param 类型 0xf16960
    if err := c.ShouldBindJSON(reply); err != nil {                // fun[50] 0xe85386→CALL 0xe853a2
        log.Error(c, []interface{}{err.Error(), c.Mid()})          // 0xe853b4/0xe853dd/0xe854a7
        return 400, 1001, "请检查参数类型和必传参数"                 // {0x11199dc,36B}（0xe854b6）
    }
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))    // 回卷② 0xe854e2-0xe85620 区
    if reply.Model != "" {                                         // ★Model 空串门（B10 E1：model 无 required）
        apiKey := intid.ApiKeyString(c)                            // 0xe85620 CALL 0xd1ab20
        admKeyInfo, err, errCode = m.admManageApi.GetKeyInfo(c, apiKey)  // fun[0]@itab+0x18 0xe85663→CALL 0xe85680；duffzero 0xe8564a；duffcopy 0xe856aa/0xe856ea
        if err != nil { return 500, errCode, code.codeText[errCode] }    // 0xe8572b/0xe85732
        for _, mm := range admKeyInfo.<models> { /* memequal 0xe857a1/0xe85814；RequestModelString 0xe857f3 */ }
        if !found {
            log.Error(c, []interface{}{"check param model not allow:", reply.Model})  // 0x1af1a30（0xe85c24 冷路引用）
            return 400, 1001, "model参数对应模型未授权"              // {0x11139c5,32B}
        }
        if reply.ContentFilter != nil && *reply.ContentFilter == false {   // ★同 e83d80 判据
            log.Error(c, []interface{}{"check param part param not allow:", "content_filter"})  // 0x1af1a10 0xe85875/0x1af1a20 0xe85884；log.Error 0xe858aa
            return 400, 1001, "非法参数content_filter"               // 26B@0x110b195（0xe858b9）
        }
    }   // ★门外包：Thread.Messages 的 role 校验在 Range 助手（e85d00）——Model=="" 时 messages 仍被校验
    replyNew, hitRange, reason, err2, errCode2 := m.checkParamRangeForCreateThreadAndRun(c, *reply)  // duffzero 0xe858ea(0x47438b)+duffcopy 0xe8590a(0x4746ec) 准备 96B 栈传值；0xe8592b CALL；返回 duffcopy 展开 0xe8594a/0xe8596d
    if err2 != nil { return 500, errCode2, code.codeText[errCode2] }       // extraout_RDI_00 判定 → codeText 路（0xe85be4 区）
    if hitRange {                                                  // (char)pmVar8 寄存器位
        log.Error(c, []interface{}{"check param range not allow", reason}) // 0x1af1a40 0xe859b7；log.Error 0xe85a22
        return 400, 1001, reason
    }
    b, _ := json.Marshal(interface{}(replyNew))                    // 0xe85a68 json.Marshal
    c.Request().Body = io.NopCloser(bytes.NewBuffer(b))            // 回卷③ 0xe85a9c-0xe85bxx 区
    return 200, 0, ""
}
```

## 字段校验矩阵（CreateThreadAndRunParam 0x107f280 96B，B10 E1：8 字段含 Thread 值内嵌）
| 字段 | 规则 | 坐标 | 失败三元组 |
|---|---|---|---|
| 整体 JSON | ShouldBindJSON（assistant_id required 绑定层） | fun[50] 0xe853a2 | (400,1001,"请检查参数类型和必传参数" 36B) |
| Model | 条件白名单（Model!="" 门） | 门→0xe85620 | (400,1001,"model参数对应模型未授权" 32B) |
| ContentFilter | !=nil && ==false 拒绝（★仅在 Model!="" 门内——与 e83d80 同布局；Model=="" 时 content_filter 不检） | 0xe85875-0xe858b9 | (400,1001,"非法参数content_filter" 26B) |
| Thread.Messages[].Role | 枚举 {user,assistant}——**在 Range 助手 0xe85d00 内**（本核不直接校验） | CALL 0xe8592b | hitRange→(400,1001,"role参数取值应为user或assistant") |
| Thread.Messages[].Content | 助手不检（e85d00 口径）；助手亦无消息数组非空门 | — | — |
| Instructions/Temperature/TopP | 助手 0xe85d00（[0,1]/[0,1] vs [0,2]/(0,1]） | CALL 0xe8592b | hitRange/err 同上族口径 |
| — | GetKeyInfo err | 0xe85732 | (500,errCode,codeText) |
| — | 全部通过 | — | (200,0,"") + 请求体重写 |

## 与 e83d80 骨架对比
- 段序全同（门→ApiKeyString→GetKeyInfo→白名单→content_filter→Range→marshal）；差异：96B 参数（duffzero/duffcopy 栈桥 0xe858ea/0xe8590a/0xe8594a/0xe8596d vs e83d80 的 72B 寄存器+栈混合）、Range 目标 0xe85d00、返回附加值全寄存器化（RAX=bool 等）。
- ★语义级差异点（对照声明）：content_filter 检查位于 Model 门内——Model=="" 的请求（模型由服务端默认路由）同时跳过白名单与 content_filter 禁用检查（E2 实证，与 e83d80 同布局）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 0xe8536a LEA 0x107f280；0xe85386 fun[50]；0xe853a2 CALL |
| GetKeyInfo | 0xe8564a duffzero；0xe85663 fun[0]；0xe85680 CALL |
| content_filter | 0xe85875/0xe85884 静态串头；0xe858aa log.Error；0xe858b9 LEA 0x110b195 |
| Range 委托 | 0xe858ea duffzero(0x47438b)；0xe8590a duffcopy(0x4746ec)；0xe8592b CALL rel32=976 ✓；0xe8594a/0xe8596d 返回展开 |
| hitRange 路 | 0xe859b7 LEA 0x1af1a40；0xe85a22 log.Error |
| 收尾 | 0xe85a68 json.Marshal；0xe85a9c Request；回卷③；200 尾 |

## 未决问题（置信声明）
1. Model=="" 时 Thread.Messages role 仍校验（Range 助手无条件执行）——助手侧 E2 实证；与 content_filter 的门内布局形成不对称（如实声明，业务动机不落）。
2. GetKeyInfo 模型 slice 元素类型同族（32B/首字段 string，待 E1）。

## 证据分级
E1（0x107f280 B10 互证，含 Thread kind=Struct 值内嵌 24B 口径）；E2 逐坐标；E3 DB 边（0xe84f40→本核；本核→0xe85d00 rel32 自证）；E5 三方一致。槽位 fun[18]/fun[27]/fun[37]/fun[50] 引自 ART-P06-094。
