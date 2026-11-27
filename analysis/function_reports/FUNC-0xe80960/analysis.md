// analysis.md — P06-B11 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe80960 — `middleware.(*middleware).checkParamForModifyAssistant`（ModifyAssistant 参数校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (m *middleware) checkParamForModifyAssistant(c gin-core.Context) (int, int, string)` |
| 源位 | middle_param_validate.go:3602 |
| 指令数 | 514（entry 0xe80960，body_end(excl) 0xe81465，body 2821B；master 槽位 2848B，两口径并存） |
| 调用方 | wrapper 闭包 FUNC-0xe80720 @0xe80b77（CALL 0xe80960，B10 已钉） |
| 下游 | checkParamRangeForModifyAssistant FUNC-0xe81480 @0xe8106e（rel32=1037 自证 0xe81073+0x40D=0xe81480 ✓） |

## 语义（伪源码重建；与 e7e4e0 全链骨架同构，差异=Model 空串门+无 content_filter）
```go
func (m *middleware) checkParamForModifyAssistant(c core.Context) (int, int, string) {
    // body 读+回卷①：与 e7e4e0 同构（io.ReadAll 0xe809ee；NopCloser 回卷 0xe80a22-0xe80b5a；常量同族）
    reply := new(entity.ModifyAssistantParam)                     // 0xe80b44 LEA 0x1068720（B10 E1 互证 56B/ptrdata 0x38）+ newobject；*Param 类型 0xf16a60
    if err := c.ShouldBindJSON(reply); err != nil {               // fun[50] 0xe80b66→CALL 0xe80b82
        log.Error(c, []interface{}{err.Error(), c.Mid()})         // 0xe80b94 error.Error；0xe80bbd fun[27] Mid；0xe80c87 log.Error
        return 400, 1001, "请检查参数类型和必传参数"               // （{0x11199dc,36B}）
    }
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))   // 0xe80cc2-0xe80df4 回卷②
    if reply.Model != "" {                                        // ★ Model 空串门（ModifyAssistantParam.Model tag 无 binding:"required" 与之互证）
        apiKey := intid.ApiKeyString(c)                           // 0xe80e00 CALL 0xd1ab20
        admKeyInfo, err, errCode = m.admManageApi.GetKeyInfo(c, apiKey)  // fun[0]@itab+0x18 0xe80e43→CALL 0xe80e60；duffzero 0xe80e2a；duffcopy 0xe80e8a/0xe80eca
        if err != nil { return 500, errCode, code.codeText[errCode] }    // 0xe80f12 mapaccess（0x2262398/0xf8f2c0）
        for _, mm := range admKeyInfo.<models> { /* memequal×2 + RequestModelString 0xd17960 0xe80fd2；元素 32B */ }
        if !found {
            log.Error(c, []interface{}{"check param model not allow:", reply.Model})  // 静态串头 0x1af1a30
            return 400, 1001, "model参数对应模型未授权"            // {0x11139c5,32B}
        }
    }
    replyNew, hitRange, reason, err2, errCode2 := m.checkParamRangeForModifyAssistant(c, *reply)  // 0xe8106e CALL 0xe81480（56B 值栈传参）
    if err2 != nil { return 500, errCode2, code.codeText[errCode2] }     // CMP [RSP+0x48],0 同 e7e4e0 口径
    if hitRange {
        log.Error(c, []interface{}{"check param range not allow", reason})   // 0x1af1a40
        return 400, 1001, reason
    }
    b, _ := json.Marshal(interface{}(replyNew))                   // json.Marshal 0xe811ef
    c.Request().Body = io.NopCloser(bytes.NewBuffer(b))           // 0xe81223- 回卷③
    return 200, 0, ""
}
```

## 字段校验矩阵（核心本体；数值规则在 FUNC-0xe81480）
| 字段(ModifyAssistantParam 0x1068720 56B，B10 E1) | 规则 | 坐标 | 失败三元组 |
|---|---|---|---|
| 整体 JSON | ShouldBindJSON | fun[50] 0xe80b82 | (400,1001,"请检查参数类型和必传参数") |
| Model | **条件白名单**：仅当 Model!="" 才校验；空=放行（binding tag 无 required，E1 互证） | 门 0xe80e00 前（伪代码 line119 `Model.len != 0`）；循环 memequal×2 | (400,1001,"model参数对应模型未授权") |
| Name/Description/Instructions/Temperature/TopP | 长度+范围在 Range 助手 0xe81480 | CALL 0xe8106e | hitRange→(400,1001,reason)；err→(500,errCode,codeText) |
| — | GetKeyInfo err | 0xe80f12 | (500,errCode,codeText) |
| — | 全部通过 | — | (200,0,"") + 请求体重写 |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 0xe80b44 LEA 0x1068720；0xe80b66 fun[50]；0xe80b82 CALL |
| Model 门 | ApiKeyString 0xe80e00 仅在门内（伪代码 line 119/123 顺序） |
| GetKeyInfo | 0xe80e2a duffzero；0xe80e43 fun[0] 装载；0xe80e60 CALL |
| 500 路 | 0xe80f0b LEA 0xf8f2c0；0xe80f12 CALL mapaccess1_fast64 |
| 白名单 | 0xe80fd2 RequestModelString；memequal ×2 |
| Range 调用 | 0xe8106e CALL rel32=1037 ✓；0xe81073/0xe81078 reason；0xe8107d err CMP |
| model-not-allow 串 | 0xe813a7 LEA 0x1af1a30；0xe81426 LEA 0x11139c5 |

## 与 e7e4e0 骨架对比
- 逐段同构（绑定路/回卷×3/GetKeyInfo/白名单/Range/收尾，常量集相同，含 0x11199dc/0x11139c5/0x1af1a30/0x1af1a40）。
- 唯一骨架差异：**Model!="" 门包住 ApiKeyString→GetKeyInfo→白名单整段**（e7e4e0 无门）；原因与 ModifyAssistantParam.Model 无 binding:"required"（B10 E1）一致。无 content_filter 段（实体无该字段）。

## 跨批依赖 / 未决问题
- 同 e7e4e0（Range 助手改 0xe81480 本组已析；白名单 slice 元素 32B 待 E1）。
- Model=="" 时 Range 助手的 360GPT 分支判定对象为空串（strings.Index("",..)=-1 → 走非 360GPT 常量分支）→ 行为如实声明（E2 推演，置信 A）。

## 证据分级
E1（0x1068720 B10 互证）；E2 逐坐标；E3 DB 边（0xe80720→0xe80960；0xe80960→0xe81480 rel32 自证）；E5 三方一致。槽位 fun[18]/fun[27]/fun[37]/fun[50] 引自 ART-P06-094。
