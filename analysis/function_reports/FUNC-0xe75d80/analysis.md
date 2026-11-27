// analysis.md — P06-B11 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe75d80 — `middleware.(*middleware).checkParamForImagesColor`（Color 端点参数校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF 原型) | `func (m *middleware) checkParamForImagesColor(c core.Context) (int, int, string)` |
| 源位 | middle_param_validate.go:2400（DWARF） |
| 指令数 | 724（entry 0xe75d80，end_excl 0xe76db9=末条指令 0xe76db4 `JMP` 5B，body 4153B；master pclntab 槽位 4160B=含 7B 填充，两口径并存；**本组最大核心**） |
| 调用方 | FUNC-0xe7d4e0（ParamValidateForImagesColor.func1，B10）@0xe7d517 CALL（DB 唯一直接入边）；出边 69 直呼+10 间接 |
| 参数实体 | entity.ImagesColorParam（型 0x1090780，136B/10 字段） |

## 语义（伪源码重建；骨架=FUNC-0xe72c40 同族口径；三方一致 E5）
```go
func (m *middleware) checkParamForImagesColor(c core.Context) (int, int, string) {
    /* 骨架段：绑定失败 return 400/1001/36B（EAX@0xe760ac/EBX@0xe760b1/LEA 0x11199dc@0xe760b6）
       →GetKeyInfo itab fun[0] @0xe7625b/0xe76263 */
    if err == nil {
        if reply.SafetyChecker != nil {                     // CMP [reply+0x30],0（ColorParam 偏移）
            log.Error(c, …0x1af1a10@0xe76340 / 0x1af1b00@0xe7634f…)
            return 400, 1001, "非法参数safety_checker"       // EAX@0xe7637a/EBX@0xe7637f/LEA 0x110b1e3@0xe76384
        }
        /* 模型授权循环；失败 log（0x1af1a30@0xe76cf8）→return 400/1001/32B（0x11139c5@0xe76d77；EAX@0xe76d6d/EBX@0xe76d72） */
    } else { /* QpsCountLog→Marshal→NewLogger→zap（0x1af1990@0xe76511）→**落穿** */ }
    if reply.ColorType != nil && *ColorType ∉ {"real","colorful"} {
        // 值串白名单 map 0xf8c4a0：键 "real"(4B@0x10ea567 LEA@0xe7663e EDI=4)/"colorful"(8B@0x10f56a7 LEA@0xe76661 EDI=8)
        // access @0xe76693；miss @0xe766a2 JZ
        failed; reason = "非法参数color_type"                 // 0xe767ac-0xe767b6：CL=1；EDX=0x16(22B)；RBX=0x1105d1a
    }
    if reply.ApplyType != nil && *ApplyType ∉ {"noface"} {   // 键 "noface"(6B@0x10f252a LEA@0xe7673e EDI=6)；access @0xe76770
        failed; reason = "非法参数apply_type"                 // 0xe76791-0xe7679b：CL=1；EDX=0x16(22B)；RBX=0x1105d30
    }
    if failed { log.Error(c,"check param range not allow:"(0x1af1ab0@0xe76c14)); return 400, 1001, reason }  // EAX@0xe76c3f/EBX@0xe76c44
    action := adm_manage_api_repo.GetPreReportAction(c)      // 0xd1de40 @0xe767d8
    if reply.Model == "360CV_S0_V5" {                        // 0xe7686f len==11；0xe76882 R8=0x30535f5643303633("360CV_S0" LE)；0xe76891 word "_V"；0xe76899 byte '5'
        reply.Model = "360CV_C0_V5"                          // 0xe7689f LEA 0x10f8d21(11B)→覆写 [RSP+0x490/0x498]——**PreReportUse 上报模型映射**
    }
    preReportParam := PreReportUseParam{KeyVal: apiKey, Model: reply.Model(映射后), Images: 1, ImgW: 512, ImgH: 512, Action: action}
    preReportRet, err, code := m.admManageApi.PreReportUse(...)   // itab fun[4] @0xe768ba-0xe768ef（duffcopy 0x4746c2）
    if err != nil { /* QpsCountLog+Marshal+NewLogger+zap→**继续** */ }
    else {
        if preReportRet.Errno == 30104 { return 401, 1004, codeText[1004] }   // EAX=0x191@0xe769e6 EBX=0x3ec@0xe769eb
        if preReportRet.Errno == 30103 { return 401, 1006, codeText[1006] }   // EAX=0x191@0xe769b4 EBX=0x3ee@0xe769b9
        c.Set("adm_pre_report_use_pid"(LEA@0xe7696d), int(Pid))
    }
    return 200, 0, ""                                        // @0xe76bd9
}
```
- morestack 存根 @0xe76d8e 区。GetKeyInfo-err 落穿后仍执行 color_type/apply_type 检查与 PreReportUse。

## E1 请求 schema（型 0x1090780，136B/10 字段，本批解码）
| 偏移 | 字段 | 类型 | tag |
|---|---|---|---|
| +0x00 | Model | string | `json:"model" binding:"required" enums:"360CV_S0_V5"`（**S0**，非 C0） |
| +0x10 | InitImage | string | `json:"init_image" binding:"required"` |
| +0x20 | ImageFormat | *string | `json:"image_format" enums:"url,base64" default:"url"` |
| +0x28 | ColorType | *string | `json:"color_type" enums:"colorful,real"` |
| +0x30 | SafetyChecker | *bool | `json:"safety_checker" default:"true"` |
| +0x38 | ApplyType | *string | `json:"apply_type" enums:"noface"` |
| +0x40 | SafetyCheckScene | *string | `json:"safety_check_scene" enums:"1,2,3"` |
| +0x48 | SrcS3 | *string | `json:"src_s3" enums:"aimember,zhitu"` |
| +0x50 | SrcS3OriginalName | *string | `json:"src_s3_original_name"` |
| +0x58 | MMApiBaseParam | struct 48B | {ApiUser,Qid,Mid} |
（B9 FUNC-0xe54e40 偏移表逐字段一致——互证 A。）

## 字段校验矩阵
| 字段 | tag 层 | 运行时 | 坐标 | 失败三元组 |
|---|---|---|---|---|
| JSON 整体 | required | ShouldBindJSON | — | (400,1001,0x11199dc 36B) |
| SafetyChecker | default:"true" | 非 nil 即拒 | [reply+0x30] | (400,1001,0x110b1e3 26B) |
| Model | enums:"360CV_S0_V5" | ∈key.Data.RateLimit[].Model；**命中 "360CV_S0_V5" 时 PreReportUse 上报前映射为 "360CV_C0_V5"** | 映射 @0xe7686f-0xe768ae | (400,1001,0x11139c5 32B) |
| ColorType | enums:"colorful,real" | ∈{"real","colorful"}（非 nil 才查） | 键 @0x10ea567/@0x10f56a7；access @0xe76693 | (400,1001,0x1105d1a 22B "非法参数color_type") |
| ApplyType | enums:"noface" | ∈{"noface"}（非 nil 才查） | 键 @0x10f252a；access @0xe76770 | (400,1001,0x1105d30 22B "非法参数apply_type") |
| GetKeyInfo | — | err→zap 后**落穿继续** | — | （无返回） |
| PreReportUse | — | 同族契约（Errno 30104→401/1004；30103→401/1006；Set pid；err→zap 继续） | @0xe767d8-0xe76bd9 | (401,1004/1006,codeText[·]) |
| SrcS3/ImageFormat/SafetyCheckScene/… | enums | 无运行时检查 | — | — |

## 与同族对照
与 SamClickMatting/SamAutoMask 差异集：双白名单（color_type+apply_type，两失败 reason 经 CL 标志汇合单出口）、**模型映射分支（S0→C0，全族唯一）**、safety 偏移 +0x30。骨架段同型。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定失败 | 返回 @0xe760ac-0xe760b6 |
| safety_checker | 静态串 @0xe76340/0xe7634f；返回 @0xe7637a-0xe76384 |
| color_type | 键 LEA @0xe7663e/0xe76661；access @0xe76693；miss @0xe766a2 |
| apply_type | 键 LEA @0xe7673e；access @0xe76770；miss @0xe76777 |
| 双失败汇合 | CL 判 @0xe767c0 JNZ 0xe76bee；返回 @0xe76c3f-0xe76c44 |
| 模型映射 | len==11 @0xe7686f；8B 比较 @0xe7688c；"_V" @0xe76891；'5' @0xe76899；覆写 @0xe7689f-0xe768ae |
| PreReportUse | GetPreReportAction @0xe767d8；fun[4] @0xe768ba 区；errno 返回 @0xe769b4-0xe769eb；Set pid @0xe7696d |
| 成功返回 | @0xe76bd9 |

## 未决问题（置信声明）
1. S0→C0 映射仅影响 PreReportUse 上报值（覆写发生在 GetPreReportAction 之后、参数填充之前，asm 顺序实读 A）；响应侧不回写。
2. codeText[1004]/[1006] 文案留 MOD-012。

## 证据分级
E1 类型（0x1090780 解码）；E2 asm 724 指令+伪代码；E3 DB 边（69 直呼 1:1；入边 1 @0xe7d517）；E5 四方一致。
