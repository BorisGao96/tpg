// analysis.md — P06-B11 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe78840 — `middleware.(*middleware).checkParamForImagesOcrTable`（OcrTable 端点参数校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF 原型) | `func (m *middleware) checkParamForImagesOcrTable(c core.Context) (int, int, string)` |
| 源位 | middle_param_validate.go:2653（DWARF） |
| 指令数 | 661（entry 0xe78840，end_excl 0xe796f9=末条指令 0xe796f4 `JMP` 5B，body 3769B；master pclntab 槽位 3776B=含 7B 填充，两口径并存） |
| 调用方 | FUNC-0xe7dd20（ParamValidateForImagesOcrTable.func1，B10）@0xe7dd57 CALL（DB 唯一直接入边）；出边 65 直呼+10 间接 |
| 参数实体 | entity.ImagesOcrTableParam（型 0x10741e0，112B/7 字段） |

## 语义（伪源码重建；骨架=FUNC-0xe72c40 同族口径；三方一致 E5）
```go
func (m *middleware) checkParamForImagesOcrTable(c core.Context) (int, int, string) {
    /* 骨架段：绑定失败 return 400/1001/36B（EAX@0xe78b6c/EBX@0xe78b71/LEA 0x11199dc@0xe78b76）
       →GetKeyInfo itab fun[0] @0xe78d1b/0xe78d23 */
    if err == nil {
        if reply.SafetyChecker != nil {                     // CMP [reply+0x30],0（OcrTableParam 偏移）
            log.Error(c, …0x1af1a10@0xe78e00 / 0x1af1b00@0xe78e0f…)
            return 400, 1001, "非法参数safety_checker"       // EAX@0xe78e3a/EBX@0xe78e3f/LEA 0x110b1e3@0xe78e44
        }
        /* 模型授权循环；失败 log（0x1af1a30@0xe79638）→return 400/1001/32B（0x11139c5@0xe796b7；EAX@0xe796ad/EBX@0xe796b2） */
    } else { /* QpsCountLog→Marshal→NewLogger→zap（0x1af1990@0xe78fd1）→**落穿** */ }
    if reply.ApplyType != nil && *ApplyType ∉ {"table","chart"} {
        // 值串白名单 map 0xf8c4a0：键 "table"(5B@0x10eeee5 LEA@0xe790de)/"chart"(5B@0x10eeeea LEA@0xe79101)
        // access @0xe7900 区；miss→log.Error(c,"check param range not allow:"(0x1af1ab0@0xe79554))
        return 400, 1001, "非法参数apply_type"                // ECX=0x16(22B)@0xe79149；RBX=0x1105d30 LEA@0xe7914e
    }
    action := adm_manage_api_repo.GetPreReportAction(c)      // 0xd1de40 @0xe7916d
    preReportParam := PreReportUseParam{KeyVal: apiKey, Model: reply.Model, Images: 1, ImgW: 512, ImgH: 512, Action: action}
    preReportRet, err, code := m.admManageApi.PreReportUse(...)   // itab fun[4] @0xe7920e/0xe79216
    if err != nil { /* QpsCountLog+Marshal+NewLogger+zap（0x1af1990@0xe794b1）→**继续** */ }
    else {
        if preReportRet.Errno == 30104 { return 401, 1004, codeText[1004] }   // EAX=0x191@0xe79322 EBX=0x3ec@0xe79327
        if preReportRet.Errno == 30103 { return 401, 1006, codeText[1006] }   // EAX=0x191@0xe792f0 EBX=0x3ee@0xe792f5
        c.Set("adm_pre_report_use_pid"(LEA@0xe792a9), int(Pid))
    }
    return 200, 0, ""                                        // @0xe79519
}
```
- morestack 存根 @0xe796c2 区。GetKeyInfo-err 落穿后仍执行 apply_type 检查与 PreReportUse。

## E1 请求 schema（型 0x10741e0，112B/7 字段，本批解码）
| 偏移 | 字段 | 类型 | tag |
|---|---|---|---|
| +0x00 | Model | string | `json:"model" binding:"required" enums:"360CV_W0_V5"`（W0——与 Ocr 同族枚举） |
| +0x10 | InitImage | string | `json:"init_image" binding:"required"` |
| +0x20 | ImageFormat | *string | `json:"image_format" enums:"url,base64" default:"url"` |
| +0x28 | ApplyType | *string | `json:"apply_type" enums:"table,chart"` |
| +0x30 | SafetyChecker | *bool | `json:"safety_checker" default:"true"` |
| +0x38 | SafetyCheckScene | *string | `json:"safety_check_scene" enums:"1,2,3"` |
| +0x40 | MMApiBaseParam | struct 48B | {ApiUser,Qid,Mid}（无 SrcS3 槽位——本端点无 S3 直传） |
（B9 FUNC-0xe568e0 偏移表逐字段一致——互证 A。）

## 字段校验矩阵
| 字段 | tag 层 | 运行时 | 坐标 | 失败三元组 |
|---|---|---|---|---|
| JSON 整体 | required | ShouldBindJSON | — | (400,1001,0x11199dc 36B) |
| SafetyChecker | default:"true" | 非 nil 即拒 | [reply+0x30] | (400,1001,0x110b1e3 26B) |
| Model | enums:"360CV_W0_V5" | ∈key.Data.RateLimit[].Model | 同族循环 | (400,1001,0x11139c5 32B) |
| ApplyType | enums:"table,chart" | ∈{"table","chart"}（非 nil 才查） | 键 @0x10eeee5/@0x10eeeea；LEA @0xe790de/@0xe79101 | (400,1001,0x1105d30 22B "非法参数apply_type") |
| GetKeyInfo | — | err→zap 后**落穿继续** | — | （无返回） |
| PreReportUse | — | 同族契约（30104→401/1004；30103→401/1006；Set pid；err→zap 继续） | @0xe7916d-0xe79519 | (401,1004/1006,codeText[·]) |
| ImageFormat/SafetyCheckScene | enums | 无运行时检查 | — | — |

## 与同族对照
apply_type 白名单与 B 组 Range 助手族（SR {noface}/Infer {human,object}/SimpleDraw {image,text}）同为值域复刻模式；OcrTable 的 {table,chart} 为端点专属值。骨架段同型；无 SrcS3 检查（参数无该字段）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定失败 | 返回 @0xe78b6c-0xe78b76 |
| safety_checker | 静态串 @0xe78e00/0xe78e0f；返回 @0xe78e3a-0xe78e44 |
| apply_type | 键 LEA @0xe790de/0xe79101；reason len @0xe79149；LEA @0xe7914e |
| PreReportUse | GetPreReportAction @0xe7916d；fun[4] @0xe79216；errno 返回 @0xe792f0-0xe79327；Set pid @0xe792a9 |
| 成功返回 | @0xe79519 |

## 未决问题（置信声明）
1. codeText[1004]/[1006] 文案留 MOD-012。

## 证据分级
E1 类型（0x10741e0 解码）；E2 asm 661 指令+伪代码；E3 DB 边（65 直呼 1:1；入边 1 @0xe7dd57）；E5 四方一致。
