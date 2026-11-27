// analysis.md — P06-B11 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe77b00 — `middleware.(*middleware).checkParamForImagesAutoRmWatermark`（AutoRmWatermark 端点参数校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF 原型) | `func (m *middleware) checkParamForImagesAutoRmWatermark(c core.Context) (int, int, string)` |
| 源位 | middle_param_validate.go:2570（DWARF） |
| 指令数 | 589（entry 0xe77b00，end_excl 0xe78826=末条指令 0xe78821 `JMP` 5B，body 3366B；master pclntab 槽位 3392B=含 26B 填充，两口径并存） |
| 调用方 | FUNC-0xe7da60（ParamValidateForImagesAutoRmWatermark.func1，B10）@0xe7da97 CALL（DB 唯一直接入边）；出边 57 直呼+10 间接 |
| 参数实体 | entity.ImagesAutoRmWatermarkParam（型 0x107e980，120B/8 字段） |

## 语义（伪源码重建；骨架=FUNC-0xe72c40 同族口径；三方一致 E5）
```go
func (m *middleware) checkParamForImagesAutoRmWatermark(c core.Context) (int, int, string) {
    /* 骨架段：绑定失败 return 400/1001/36B（EAX@0xe77e2c/EBX@0xe77e31/LEA 0x11199dc@0xe77e36）
       →GetKeyInfo itab fun[0] @0xe77fdb/0xe77fe3 */
    if err == nil {
        if reply.SafetyChecker != nil {                     // CMP [reply+0x28],0 @0xe78084
            log.Error(c, …0x1af1a10@0xe780c0 / 0x1af1b00@0xe780cf…)
            return 400, 1001, "非法参数safety_checker"       // EAX@0xe780fa/EBX@0xe780ff/LEA 0x110b1e3@0xe78104
        }
        /* 模型授权循环；失败 log（0x1af1a30@0xe7876a）→return 400/1001/32B（0x11139c5@0xe787e9；EAX@0xe787df/EBX@0xe787e4） */
    } else { /* QpsCountLog→Marshal→NewLogger→zap（0x1af1990@0xe78291）→**落穿** */ }
    /* 无端点专属白名单 */
    action := adm_manage_api_repo.GetPreReportAction(c)      // 0xd1de40 @0xe78309
    preReportParam := PreReportUseParam{KeyVal: apiKey, Model: reply.Model, Images: 1, ImgW: 512, ImgH: 512, Action: action}
    preReportRet, err, code := m.admManageApi.PreReportUse(...)   // itab fun[4] @0xe783ae/0xe783b6
    if err != nil { /* QpsCountLog+Marshal+NewLogger+zap（0x1af1990@0xe78651）→**继续** */ }
    else {
        if preReportRet.Errno == 30104 { return 401, 1004, codeText[1004] }   // EAX=0x191@0xe784c2 EBX=0x3ec@0xe784c7
        if preReportRet.Errno == 30103 { return 401, 1006, codeText[1006] }   // EAX=0x191@0xe78490 EBX=0x3ee@0xe78495
        c.Set("adm_pre_report_use_pid"(LEA@0xe78449), int(Pid))
    }
    return 200, 0, ""                                        // @0xe786b9
}
```
- morestack 存根 @0xe787fc 区。GetKeyInfo-err 落穿后仍执行 PreReportUse。

## E1 请求 schema（型 0x107e980，120B/8 字段，本批解码）
| 偏移 | 字段 | 类型 | tag |
|---|---|---|---|
| +0x00 | Model | string | `json:"model" binding:"required" enums:"360CV_C0_V5"`（C0——与 Ocr W0 对照） |
| +0x10 | InitImage | string | `json:"init_image" binding:"required"` |
| +0x20 | ImageFormat | *string | `json:"image_format" enums:"url,base64" default:"url"` |
| +0x28 | SafetyChecker | *bool | `json:"safety_checker" default:"true"` |
| +0x30 | SafetyCheckScene | *string | `json:"safety_check_scene" enums:"1,2,3"` |
| +0x38 | SrcS3 | *string | `json:"src_s3" enums:"aimember,zhitu"` |
| +0x40 | SrcS3OriginalName | *string | `json:"src_s3_original_name"` |
| +0x48 | MMApiBaseParam | struct 48B | {ApiUser,Qid,Mid} |
（B9 FUNC-0xe56000 偏移表逐字段一致——互证 A。）

## 字段校验矩阵
| 字段 | tag 层 | 运行时 | 坐标 | 失败三元组 |
|---|---|---|---|---|
| JSON 整体 | required | ShouldBindJSON | — | (400,1001,0x11199dc 36B) |
| SafetyChecker | default:"true" | 非 nil 即拒 | CMP @0xe78084 | (400,1001,0x110b1e3 26B) |
| Model | enums:"360CV_C0_V5" | ∈key.Data.RateLimit[].Model | 同族循环 | (400,1001,0x11139c5 32B) |
| GetKeyInfo | — | err→zap 后**落穿继续** | — | （无返回） |
| PreReportUse | — | 同族契约（30104→401/1004；30103→401/1006；Set pid；err→zap 继续） | @0xe78309-0xe786b9 | (401,1004/1006,codeText[·]) |
| ImageFormat/SrcS3/SafetyCheckScene/… | enums | 无运行时检查 | — | — |

## 与同族对照
与 FUNC-0xe76dc0（Ocr）同构（见 Ocr 报告对照节）：差异集=参数类型 VA（0x107e980 vs 0x107ece0）+Model 枚举（C0 vs W0）+坐标平移；指令数一致（589/589）、成功/失败返回结构一致。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定失败 | 返回 @0xe77e2c-0xe77e36 |
| safety_checker | CMP @0xe78084；返回 @0xe780fa-0xe78104 |
| GetKeyInfo 失败 | zap 区 0x1af1990 @0xe78291 |
| PreReportUse | GetPreReportAction @0xe78309；fun[4] @0xe783b6；errno 返回 @0xe78490-0xe784c7；Set pid @0xe78449 |
| 成功返回 | @0xe786b9 |

## 未决问题（置信声明）
同 Ocr 报告未决 1/2（同构口径与 codeText 文案）。

## 证据分级
E1 类型（0x107e980 解码）；E2 asm 589 指令+伪代码；E3 DB 边（57 直呼 1:1；入边 1 @0xe7da97）；E5 四方一致。
