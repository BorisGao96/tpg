// analysis.md — P06-B11 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe83d80 — `middleware.(*middleware).checkParamForCreateRun`（CreateRun 参数校验核心：全链+content_filter 禁用路）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (m *middleware) checkParamForCreateRun(c gin-core.Context) (int, int, string)` |
| 源位 | middle_param_validate.go:3876 |
| 指令数 | 548（entry 0xe83d80，body_end(excl) 0xe84939，body 3001B；master 槽位 3008B，两口径并存） |
| 调用方 | wrapper 闭包 FUNC-0xe83b40 @0xe83f97 区（CALL 0xe83d80，B10 已钉） |
| 下游 | checkParamRangeForCreateRun FUNC-0xe84940 @0xe84514（rel32=1063 自证 ✓）；组内最长核（548） |

## 语义（伪源码重建；= e7e4e0 全链骨架 + Model 门 + content_filter==false 拒绝）
```go
func (m *middleware) checkParamForCreateRun(c core.Context) (int, int, string) {
    // body 读+回卷①②：0xe83dc0/0xe83de8 Request；0xe83e0e io.ReadAll；回卷 0xe83e42-0xe83f5e 区（常量族同）
    reply := new(entity.CreateRunParam)                            // 0xe83f6a LEA 0x1074420（B10 E1 互证 72B/ptrdata 0x48）+ newobject；*Param 类型 0xf168e0
    if err := c.ShouldBindJSON(reply); err != nil {                // fun[50] 0xe83f86→CALL 0xe83fa2
        log.Error(c, []interface{}{err.Error(), c.Mid()})          // 0xe83fb4/0xe83fdd/0xe840a7
        return 400, 1001, "请检查参数类型和必传参数"                 // {0x11199dc,36B}（0xe840b6）
    }
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))    // 回卷② 0xe840e2-0xe84220 区
    if reply.Model != "" {                                         // ★Model 空串门（CreateRunParam.Model tag 无 required，B10 E1 互证；伪代码 line 118）
        apiKey := intid.ApiKeyString(c)                            // 0xe84220 CALL 0xd1ab20
        admKeyInfo, err, errCode = m.admManageApi.GetKeyInfo(c, apiKey)  // fun[0]@itab+0x18 0xe84263→CALL 0xe84280；duffzero 0xe8424a；duffcopy 0xe842aa/0xe842ea
        if err != nil { return 500, errCode, code.codeText[errCode] }    // 0xe8432b/0xe84332（0x2262398/0xf8f2c0）
        for _, mm := range admKeyInfo.<models> { /* memequal×2；RequestModelString 0xe843f3；元素 32B */ }
        if !found {
            log.Error(c, []interface{}{"check param model not allow:", reply.Model})  // 0x1af1a30
            return 400, 1001, "model参数对应模型未授权"              // {0x11139c5,32B}
        }
        if reply.ContentFilter != nil && *reply.ContentFilter == false {   // ★禁用判定：显式 false 才拒绝（nil/true 放行）
            log.Error(c, []interface{}{"check param part param not allow:", "content_filter"})  // 静态串头 0x1af1a10={0x1115440,33B}/0x1af1a20={0x10fbd8b,14B}（0xe84475/0xe84484）；log.Error 0xe844aa
            return 400, 1001, "非法参数content_filter"               // 26B@0x110b195（0xe844b9，len 0x1a）；EAX=0x190/EBX=0x3e9
        }
    }
    replyNew, hitRange, reason, err2, errCode2 := m.checkParamRangeForCreateRun(c, *reply)  // 0xe844ce-0xe844fc 复制 72B 值 + 0xe84514 CALL
    if err2 != nil { return 500, errCode2, code.codeText[errCode2] }       // 0xe8452e CMP [RSP+0x60],0 JNZ → codeText 路（0xe84837 区）
    if hitRange {                                                  // 0xe84528 MOVZX R15D,[RSP+0x48]
        log.Error(c, []interface{}{"check param range not allow", reason}) // 0x1af1a40；log.Error 0xe84674
        return 400, 1001, reason
    }
    b, _ := json.Marshal(interface{}(replyNew))                    // 0xe846ba json.Marshal
    c.Request().Body = io.NopCloser(bytes.NewBuffer(b))            // 回卷③ 0xe846ee-0xe848xx 区
    return 200, 0, ""
}
```

## 字段校验矩阵（CreateRunParam 0x1074420 72B，B10 E1）
| 字段 | 规则 | 坐标 | 失败三元组 |
|---|---|---|---|
| 整体 JSON | ShouldBindJSON（assistant_id required 在绑定层） | fun[50] 0xe83fa2 | (400,1001,"请检查参数类型和必传参数" 36B) |
| Model | 条件白名单（Model!="" 门）：GetKeyInfo 模型 slice 命中（自身或 RequestModelString） | 门→0xe84220；循环 memequal×2 | (400,1001,"model参数对应模型未授权" 32B) |
| ContentFilter | **!= nil && ==false 拒绝**（显式关闭禁用；nil/true 放行）★ | 0xe84475-0xe844cd | (400,1001,"非法参数content_filter" 26B) |
| Instructions/Temperature/TopP | 范围在 Range 助手 0xe84940（无默认回填） | CALL 0xe84514 | hitRange→(400,1001,reason)；err→(500,errCode,codeText) |
| — | GetKeyInfo err | 0xe8432b 区 | (500,errCode,codeText) |
| — | 全部通过 | — | (200,0,"") + 请求体重写 |

## 与 e7e4e0/e85180 骨架对比（Create* 全链四核之三）
- 相对 e7e4e0：+Model 空串门、+content_filter 段（在白名单路内、Range 前）、Range 助手换 0xe84940、param 72B（栈传值 0xe844ce-0xe844fc 五段 MOVUPS 覆盖 0x00-0x47）。
- 与 e85180（ThreadAndRun）几乎全同：门/白名单/content_filter/Range/marshal 顺序一致；差异仅实体类型/Range 目标/无 Thread 嵌套字段。content_filter 判据（==false）与 reason 串（0x1af1a10/0x1af1a20/0x110b195）两核共用。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 0xe83f6a LEA 0x1074420；0xe83f86 fun[50]；0xe83fa2 CALL |
| Model 门 | 伪代码 line 118（`(local_1d0->Model).len != 0`） |
| GetKeyInfo | 0xe8424a duffzero；0xe84263 fun[0]；0xe84280 CALL |
| 白名单 | 0xe843f3 RequestModelString；memequal ×2 |
| content_filter | 0xe84475/0xe84484 静态串头；0xe844aa log.Error；0xe844af-0xe844c0 返回（0x190/0x3e9/{0x110b195,0x1a}） |
| Range 调用 | 0xe84514 CALL rel32=1063 ✓；0xe84519-0xe84528 返回读法（R15D=[RSP+0x48] hitRange；CMP [RSP+0x60] err） |
| hitRange 路 | 0x1af1a40 + log.Error 0xe84674 |
| 收尾 | 0xe846ba json.Marshal；0xe846ee Request；回卷③；200 尾 |

## 未决问题（置信声明）
1. content_filter==false 拒绝的业务动机（"允许未设置与开启、禁止显式关闭"）为 E2 行为实证；动机推断不落。
2. GetKeyInfo 模型 slice 元素类型同 e7e4e0（32B/首字段 string，待 E1 命名）。

## 证据分级
E1（0x1074420 B10 互证）；E2 逐坐标；E3 DB 边（0xe83b40→本核；本核→0xe84940 rel32 自证）；E5 三方一致。槽位 fun[18]/fun[27]/fun[37]/fun[50] 引自 ART-P06-094。
