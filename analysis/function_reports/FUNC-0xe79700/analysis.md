// analysis.md — P06-B11 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe79700 — `middleware.(*middleware).checkParamForImagesSimpleDraw`（SimpleDraw 端点参数校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF 原型) | `func (m *middleware) checkParamForImagesSimpleDraw(c core.Context) (int, int, string)` |
| 源位 | middle_param_validate.go:2736（DWARF） |
| 指令数 | 626（entry 0xe79700，end_excl 0xe7a4f9=末条指令 0xe7a4f4 `JMP` 5B，body 3577B；master pclntab 槽位 3584B=含 7B 填充，两口径并存） |
| 调用方 | FUNC-0xe7dfe0（ParamValidateForImagesSimpleDraw.func1，B10）@0xe7e017 CALL（DB 唯一直接入边）；出边 61 直呼+10 间接 |
| 参数实体 | entity.ImagesSimpleDrawParam（型 0x1090a40，136B/10 字段） |
| 下沉助手 | **checkParamRangeForImagesSimpleDraw（FUNC-0xe7bae0，本批）**@0xe79f33 CALL——唯一调用 Range 助手的图片核心 |

## 语义（伪源码重建；骨架=FUNC-0xe72c40 同族口径；三方一致 E5）
```go
func (m *middleware) checkParamForImagesSimpleDraw(c core.Context) (int, int, string) {
    /* 骨架段：绑定失败 return 400/1001/36B（EAX@0xe79a2c/EBX@0xe79a31/LEA 0x11199dc@0xe79a36）
       →GetKeyInfo itab fun[0] @0xe79bdb/0xe79be3 */
    if err == nil {
        if reply.SafetyChecker != nil {                     // CMP [reply+0x38],0（SimpleDrawParam 偏移）
            log.Error(c, …0x1af1a10@0xe79cc0 / 0x1af1b00@0xe79ccf…)
            return 400, 1001, "非法参数safety_checker"       // EAX@0xe79cfa/EBX@0xe79cff/LEA 0x110b1e3@0xe79d04
        }
        /* 模型授权循环；失败 log（0x1af1a30@0xe7a438）→return 400/1001/32B（0x11139c5@0xe7a4b7；EAX@0xe7a4ad/EBX@0xe7a4b2） */
    } else { /* QpsCountLog→Marshal→NewLogger→zap（0x1af1990@0xe79e91）→**落穿** */ }
    /* 端点专属：字段值域下沉 Range 助手 */
    if failed, reason := checkParamRangeForImagesSimpleDraw(reply.ApplyType, reply.InitText, reply.InitImage, reply.SrcS3); failed {
        // CALL 0xe7bae0 @0xe79f33（duffcopy 0x4746ec 展开传参 @0xe79f38 区）；TEST AL,AL @0xe79f40 JNZ 0xe7a32e
        log.Error(c, "check param range not allow:"(0x1af1ab0@0xe7a354))       // 1 元素 []any @0xe7a33e；CALL 0xd1bea0 @0xe7a37a
        return 400, 1001, reason                             // EAX@0xe7a37f/EBX@0xe7a384；reason ptr/len=助手返回 RBX/RCX（[RSP+0x120/0xb0] 暂存 @0xe7a32e/0xe7a336）
    }
    action := adm_manage_api_repo.GetPreReportAction(c)      // 0xd1de40 @0xe79f58
    preReportParam := PreReportUseParam{KeyVal: apiKey, Model: reply.Model, Images: 1, ImgW: 512, ImgH: 512, Action: action}
    preReportRet, err, code := m.admManageApi.PreReportUse(...)   // itab fun[4] @0xe79ff7/0xe79fff
    if err != nil { /* QpsCountLog+Marshal+NewLogger+zap（0x1af1990@0xe7a2b1）→**继续** */ }
    else {
        if preReportRet.Errno == 30104 { return 401, 1004, codeText[1004] }   // EAX=0x191@0xe7a122 EBX=0x3ec@0xe7a127
        if preReportRet.Errno == 30103 { return 401, 1006, codeText[1006] }   // EAX=0x191@0xe7a0f0 EBX=0x3ee@0xe7a0f5
        c.Set("adm_pre_report_use_pid"(LEA@0xe7a0a9), int(Pid))
    }
    return 200, 0, ""                                        // @0xe7a319
}
```
- morestack 存根 @0xe7a4c2 区。GetKeyInfo-err 落穿后仍执行 Range 助手检查与 PreReportUse。

## E1 请求 schema（型 0x1090a40，136B/10 字段，本批解码）
| 偏移 | 字段 | 类型 | tag |
|---|---|---|---|
| +0x00 | Model | string | `json:"model" binding:"required" enums:"360CV_C0_V5"` |
| +0x10 | InitImage | *string | `json:"init_image"`（**无 required**——可选） |
| +0x18 | ImageFormat | *string | `json:"image_format" enums:"url,base64" default:"url"` |
| +0x20 | InitText | *string | `json:"init_text" minLength:"1" maxLength:"50"` |
| +0x28 | ApplyType | string | `json:"apply_type" binding:"required" enums:"image,文本"`（值 string，非指针） |
| +0x38 | SafetyChecker | *bool | `json:"safety_checker" default:"true"` |
| +0x40 | SafetyCheckScene | *string | `json:"safety_check_scene" enums:"1,2,3"` |
| +0x48 | SrcS3 | *string | `json:"src_s3" enums:"aimember,zhitu"` |
| +0x50 | SrcS3OriginalName | *string | `json:"src_s3_original_name"` |
| +0x58 | MMApiBaseParam | struct 48B | {ApiUser,Qid,Mid} |

## 字段校验矩阵
| 字段 | tag 层 | 运行时 | 坐标 | 失败三元组 |
|---|---|---|---|---|
| JSON 整体 | required | ShouldBindJSON | — | (400,1001,0x11199dc 36B) |
| SafetyChecker | default:"true" | 非 nil 即拒 | [reply+0x38] | (400,1001,0x110b1e3 26B) |
| Model | enums:"360CV_C0_V5" | ∈key.Data.RateLimit[].Model | 同族循环 | (400,1001,0x11139c5 32B) |
| ApplyType/InitText/InitImage/SrcS3 | enums:"image,文本" / minLength:1 maxLength:50 / — / enums:"aimember,zhitu" | 全部下沉 Range 助手 FUNC-0xe7bae0（值域详该报告矩阵；**tag「文本」运行时被 "text" 白名单拒绝**） | CALL @0xe79f33；TEST @0xe79f40 | (400,1001,助手 reason：0x1105d30/0x1125248/0x111e28d/0x1100a59) |
| GetKeyInfo | — | err→zap 后**落穿继续** | — | （无返回） |
| PreReportUse | — | 同族契约（30104→401/1004；30103→401/1006；Set pid；err→zap 继续） | @0xe79f58-0xe7a319 | (401,1004/1006,codeText[·]) |

## 与同族对照
9 图片核心中**唯一**调用 Range 助手者（与 AudioSpeech 共有下沉模式）；其余图片核心端点专属检查为内联白名单（SamClickMatting/SamAutoMask 的 output_format、OcrTable 的 apply_type、Color 双白名单）。Range 失败日志为 1 元素 log.Error（不带 reason——reason 仅入返回值），与 Moderations 的 2 元素（带 reason）不同（asm 参数计数实读）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定失败 | 返回 @0xe79a2c-0xe79a36 |
| safety_checker | 静态串 @0xe79cc0/0xe79ccf；返回 @0xe79cfa-0xe79d04 |
| Range 助手调用 | duffcopy @0xe79f38 区；CALL @0xe79f33；TEST AL @0xe79f40；失败块 @0xe7a32e-0xe7a399 |
| PreReportUse | GetPreReportAction @0xe79f58；fun[4] @0xe79fff；errno 返回 @0xe7a0f0-0xe7a127；Set pid @0xe7a0a9 |
| 成功返回 | @0xe7a319 |

## 未决问题（置信声明）
1. tag「文本」vs 运行时 "text" 不一致（与 FUNC-0xe7bae0 报告互证，A）——行为差异留 P10。
2. codeText[1004]/[1006] 文案留 MOD-012。

## 证据分级
E1 类型（0x1090a40 解码）；E2 asm 626 指令+伪代码；E3 DB 边（61 直呼 1:1，含助手边 0xe79f33；入边 1 @0xe7e017）；E5 四方一致+与 FUNC-0xe7bae0 双向互证（唯一入边）。
