// analysis.md — P06-B11 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe76dc0 — `middleware.(*middleware).checkParamForImagesOcr`（Ocr 端点参数校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF 原型) | `func (m *middleware) checkParamForImagesOcr(c core.Context) (int, int, string)` |
| 源位 | middle_param_validate.go:2487（DWARF） |
| 指令数 | 589（entry 0xe76dc0，end_excl 0xe77ae6=末条指令 0xe77ae1 `JMP` 5B，body 3366B；master pclntab 槽位 3392B=含 26B 填充，两口径并存） |
| 调用方 | FUNC-0xe7d7a0（ParamValidateForImagesOcr.func1，B10）@0xe7d7d7 CALL（DB 唯一直接入边）；出边 57 直呼+10 间接 |
| 参数实体 | entity.ImagesOcrParam（型 0x107ece0，120B/8 字段） |

## 语义（伪源码重建；骨架=FUNC-0xe72c40 同族口径；三方一致 E5）
```go
func (m *middleware) checkParamForImagesOcr(c core.Context) (int, int, string) {
    /* 骨架段：绑定失败 return 400/1001/36B（EAX@0xe770ec/EBX@0xe770f1/LEA 0x11199dc@0xe770f6）
       →GetKeyInfo itab fun[0] @0xe7729b/0xe772a3 */
    if err == nil {
        if reply.SafetyChecker != nil {                     // CMP [reply+0x28],0（OcrParam 偏移）@0xe77344
            log.Error(c, …0x1af1a10@0xe77380 / 0x1af1b00@0xe7738f…)
            return 400, 1001, "非法参数safety_checker"       // EAX@0xe773ba/EBX@0xe773bf/LEA 0x110b1e3@0xe773c4
        }
        /* 模型授权循环；失败 log（0x1af1a30@0xe77a2a）→return 400/1001/32B（0x11139c5@0xe77aa9；EAX@0xe77a9f/EBX@0xe77aa4） */
    } else { /* QpsCountLog→Marshal→NewLogger→zap（0x1af1990@0xe77551）→**落穿** */ }
    /* 无端点专属白名单（本参数 8 字段除 safety 外无枚举槽位需查——asm 键串零命中） */
    action := adm_manage_api_repo.GetPreReportAction(c)      // 0xd1de40 @0xe775c9
    preReportParam := PreReportUseParam{KeyVal: apiKey, Model: reply.Model, Images: 1, ImgW: 512, ImgH: 512, Action: action}
    preReportRet, err, code := m.admManageApi.PreReportUse(...)   // itab fun[4] @0xe7766e/0xe77676
    if err != nil { /* QpsCountLog+Marshal+NewLogger+zap（0x1af1990@0xe77911）→**继续** */ }
    else {
        if preReportRet.Errno == 30104 { return 401, 1004, codeText[1004] }   // EAX=0x191@0xe77782 EBX=0x3ec@0xe77787
        if preReportRet.Errno == 30103 { return 401, 1006, codeText[1006] }   // EAX=0x191@0xe77750 EBX=0x3ee@0xe77755
        c.Set("adm_pre_report_use_pid"(LEA@0xe77709), int(Pid))
    }
    return 200, 0, ""                                        // @0xe77979
}
```
- morestack 存根 @0xe7abb 区末。GetKeyInfo-err 落穿后仍执行 PreReportUse。

## E1 请求 schema（型 0x107ece0，120B/8 字段，本批解码）
| 偏移 | 字段 | 类型 | tag |
|---|---|---|---|
| +0x00 | Model | string | `json:"model" binding:"required" enums:"360CV_W0_V5"`（**W0** OCR 族） |
| +0x10 | InitImage | string | `json:"init_image" binding:"required"` |
| +0x20 | ImageFormat | *string | `json:"image_format" enums:"url,base64" default:"url"` |
| +0x28 | SafetyChecker | *bool | `json:"safety_checker" default:"true"` |
| +0x30 | SafetyCheckScene | *string | `json:"safety_check_scene" enums:"1,2,3"` |
| +0x38 | SrcS3 | *string | `json:"src_s3" enums:"aimember,zhitu"` |
| +0x40 | SrcS3OriginalName | *string | `json:"src_s3_original_name"` |
| +0x48 | MMApiBaseParam | struct 48B | {ApiUser,Qid,Mid} |
（B9 FUNC-0xe55720 偏移表逐字段一致——互证 A。）

## 字段校验矩阵
| 字段 | tag 层 | 运行时 | 坐标 | 失败三元组 |
|---|---|---|---|---|
| JSON 整体 | required | ShouldBindJSON | — | (400,1001,0x11199dc 36B) |
| SafetyChecker | default:"true" | 非 nil 即拒 | CMP @0xe77344 | (400,1001,0x110b1e3 26B) |
| Model | enums:"360CV_W0_V5" | ∈key.Data.RateLimit[].Model | 同族循环 | (400,1001,0x11139c5 32B) |
| GetKeyInfo | — | err→zap 后**落穿继续** | — | （无返回） |
| PreReportUse | — | 同族契约（30104→401/1004；30103→401/1006；Set pid；err→zap 继续） | @0xe775c9-0xe77979 | (401,1004/1006,codeText[·]) |
| ImageFormat/SrcS3/SafetyCheckScene/… | enums | 无运行时检查 | — | — |

## 与同族对照
与 FUNC-0xe77b00（AutoRmWatermark）**参数集逐字段同构**（同为 8 字段 120B，Model 枚举 W0/C0 之差为唯一 schema 差异），核心骨架亦同型（指令数同为 589）——差异集=参数类型 VA+成败坐标平移。与 SimpleDraw 差异=无 Range 助手调用（Ocr 无 apply_type 值域检查）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定失败 | 返回 @0xe770ec-0xe770f6 |
| safety_checker | CMP @0xe77344；静态串 @0xe77380/0xe7738f；返回 @0xe773ba-0xe773c4 |
| GetKeyInfo 失败 | zap 区 0x1af1990 @0xe77551 |
| PreReportUse | GetPreReportAction @0xe775c9；fun[4] @0xe77676；errno 返回 @0xe77750-0xe77787；Set pid @0xe77709 |
| 成功返回 | @0xe77979 |

## 未决问题（置信声明）
1. 与 AutoRmWatermark 的同构判定为「助记符+操作数形态+身份操作数差异集」口径（A——两函数 asm 已并读）；逐指令全等留 batch 附录复核。
2. codeText[1004]/[1006] 文案留 MOD-012。

## 证据分级
E1 类型（0x107ece0 解码）；E2 asm 589 指令+伪代码；E3 DB 边（57 直呼 1:1；入边 1 @0xe7d7d7）；E5 四方一致。
