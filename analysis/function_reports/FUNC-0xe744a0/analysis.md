// analysis.md — P06-B11 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe744a0 — `middleware.(*middleware).checkParamForImagesSamAutoMask`（SamAutoMask 端点参数校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF 原型) | `func (m *middleware) checkParamForImagesSamAutoMask(c core.Context) (int, int, string)` |
| 源位 | middle_param_validate.go:2265（DWARF） |
| 指令数 | 488（entry 0xe744a0，end_excl 0xe74f46=末条指令 0xe74f41 `JMP` 5B，body 2726B；master pclntab 槽位 2752B=含 26B 填充，两口径并存） |
| 调用方 | FUNC-0xe6a540（ParamValidateForImagesSamAutoMask.func1，B9）@0xe6a577 CALL（DB 唯一直接入边）；出边 50 直呼+8 间接 |
| 参数实体 | entity.ImagesSamAutoMaskParam（型 0x1097d20，160B/11 字段） |

## 语义（伪源码重建；骨架=FUNC-0xe72c40 同族口径；三方一致 E5）
```go
func (m *middleware) checkParamForImagesSamAutoMask(c core.Context) (int, int, string) {
    /* 骨架段：bodyReadAll fun[37]→ReadAll @0xe7452e→回填#1 →ShouldBindJSON（型 0x1097d20）
       →绑定失败：log.Error @0xe747c7 区→return 400/1001/36B（0x11199dc；EAX@0xe747cc/EBX@0xe747d1/LEA@0xe747d6）
       →回填#2→ApiKeyString @0xe74980 区→GetKeyInfo itab fun[0]（[m+0x18]）@0xe7495b/0xe74963 */
    if err == nil {   // GetKeyInfo 成功：
        if reply.SafetyChecker != nil {                     // CMP [reply+0x48],0（SamAutoMaskParam 偏移）
            log.Error(c, "check param part param not allow:"(0x1af1a10@0xe74a40), "safety_checker"(0x1af1b00@0xe74a4f))  // CALL @0xe74a55 区
            return 400, 1001, "非法参数safety_checker"       // EAX@0xe74a7a/EBX@0xe74a7f/LEA 0x110b1e3 26B@0xe74a84
        }
        /* 模型授权循环（admKeyInfo.Data.RateLimit[].Model）；失败 log（静态 0x1af1a30@0xe74e8a）→return 400/1001/32B
           （0x11139c5@0xe74f09；EAX@0xe74eff/EBX@0xe74f04） */
    } else {          // GetKeyInfo 失败：QpsCountLog @0xe74af1（静态 Arg 0x1b01828 @0xe74ab8-0xe74aea）→Marshal(convT 0x1042620 @0xe74af6/0xe74b0d)→NewLogger @0xe74b39→zap @0xe74c51 区（静态 0x1af1990 errCode@0xe74c11）
        /* **落穿**至 output_format 检查（不返回） */
    }
    if reply.OutputFormat != nil && *OutputFormat ∉ {"mask_auto_generate_cnt","mask_auto_generate_matting"} {
        // 建白名单 map 0xf8c4a0 @0xe74cf3-0xe74d52（键 "mask_auto_generate_cnt" 22B@0x1105d04 LEA@0xe74d1e / "mask_auto_generate_matting" 26B@0x110b24b LEA@0xe74d41）
        // mapaccess2 @0xe74d73；miss→log.Error(c,"check param range not allow:"(0x1af1ab0@0xe74da7))→
        return 400, 1001, "非法参数output_format"            // EAX@0xe74dd2/EBX@0xe74dd7/LEA 0x1109cc5 25B@0xe74ddc
    }
    return 200, 0, ""                                        // @0xe74d7c（output_format 通过即成功；无 PreReportUse——出边无 0xd1de40，参数无 ClickFinish）
}
```
- morestack 存根 @0xe74f0e 区（末条前）。GetKeyInfo-err 落穿后仍执行 output_format 检查（err==nil 分支专属 safety/model 被跳过）。

## E1 请求 schema（型 0x1097d20，160B/11 字段，本批解码）
| 偏移 | 字段 | 类型 | tag |
|---|---|---|---|
| +0x00 | Model | string | `json:"model" binding:"required" enums:"360CV_C0_V5"` |
| +0x10 | ImgId | string | `json:"imgid" binding:"required"` |
| +0x20 | SamStep | string | `json:"sam_step" binding:"required" enums:"sam_auto_mask"` |
| +0x30 | InitImage | string | `json:"init_image" binding:"required"` |
| +0x40 | ImageFormat | *string | `json:"image_format" enums:"url,base64" default:"url"` |
| +0x48 | SafetyChecker | *bool | `json:"safety_checker" default:"true"` |
| +0x50 | OutputFormat | *string | `json:"output_format" enums:"mask_auto_generate_cnt,mask_auto_generate_matting"` |
| +0x58 | SafetyCheckScene | *string | `json:"safety_check_scene" enums:"1,2,3"` |
| +0x60 | SrcS3 | *string | `json:"src_s3" enums:"aimember,zhitu"` |
| +0x68 | SrcS3OriginalName | *string | `json:"src_s3_original_name"` |
| +0x70 | MMApiBaseParam | struct 48B | {ApiUser,Qid,Mid} |
（B9 FUNC-0xe52660 偏移表逐字段一致——互证 A。）

## 字段校验矩阵
| 字段 | tag 层 | 运行时 | 坐标 | 失败三元组 |
|---|---|---|---|---|
| JSON 整体 | required 集合 | ShouldBindJSON | — | (400,1001,0x11199dc 36B) |
| SafetyChecker | default:"true" | 非 nil 即拒 | [reply+0x48] 分支 | (400,1001,0x110b1e3 26B) |
| Model | enums:"360CV_C0_V5" | ∈key.Data.RateLimit[].Model | 同族循环 | (400,1001,0x11139c5 32B) |
| OutputFormat | enums:"mask_auto_generate_cnt,mask_auto_generate_matting" | ∈同名双值白名单（非 nil 才查） | 键 @0x1105d04/@0x110b24b；access @0xe74d73 | (400,1001,0x1109cc5 25B) |
| GetKeyInfo | — | err→QpsCountLog+zap 后**落穿继续** | QpsCountLog @0xe74af1；zap @0xe74c51 区 | （无返回） |
| SamStep/InitImage/ImageFormat/SrcS3/… | enums/binding | 无运行时检查 | — | — |

## 与同族对照
与 FUNC-0xe735a0（SamClickMatting）差异集：白名单键集（mask_auto_generate_* vs matting_result*）、无 ClickFinish/PreReportUse 段、safety 检查偏移（+0x48 vs +0xa8）、成功返回位置（output_format 通过即 200）。骨架段逐指令同型。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定失败 | 返回 @0xe747cc-0xe747d6 |
| GetKeyInfo | itab @0xe7495b/0xe74963；ApiKeyString @0xe74980 区 |
| GetKeyInfo 失败 | QpsCountLog @0xe74af1；Marshal @0xe74b0d-0xe74b14；NewLogger @0xe74b39；zap @0xe74c51 区 |
| safety_checker | 静态串 @0xe74a40/0xe74a4f；返回 @0xe74a7a-0xe74a84 |
| output_format | 键 LEA @0xe74d1e/0xe74d41；access @0xe74d73；失败返回 @0xe74dd2-0xe74ddc |
| 成功返回 | @0xe74d7c |

## 未决问题（置信声明）
1. GetKeyInfo-err 落穿（继续 output_format 检查）=asm 地址序+伪代码结构实证（A）。
2. codeText[1004]/[1006] 不适用本函数（无 PreReportUse）；codeText 文案留 MOD-012。

## 证据分级
E1 类型（0x1097d20 解码）；E2 asm 488 指令+伪代码；E3 DB 边（50 直呼 1:1；入边 1 @0xe6a577）；E5 四方一致。
