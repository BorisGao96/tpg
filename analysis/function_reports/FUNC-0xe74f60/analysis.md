// analysis.md — P06-B11 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe74f60 — `middleware.(*middleware).checkParamForImagesChangeBg`（ChangeBg 端点参数校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF 原型) | `func (m *middleware) checkParamForImagesChangeBg(c core.Context) (int, int, string)` |
| 源位 | middle_param_validate.go:2317（DWARF） |
| 指令数 | 638（entry 0xe74f60，end_excl 0xe75d79=末条指令 0xe75d74 `JMP` 5B，body 3609B；master pclntab 槽位 3616B=含 7B 填充，两口径并存） |
| 调用方 | FUNC-0xe7d220（ParamValidateForImagesChangeBg.func1，B10）@0xe7d257 CALL（DB 唯一直接入边）；出边 60 直呼+10 间接 |
| 参数实体 | entity.ImagesChangeBgParam（型 0x1097a20，152B/11 字段） |

## 语义（伪源码重建；骨架=FUNC-0xe72c40 同族口径；三方一致 E5）
```go
func (m *middleware) checkParamForImagesChangeBg(c core.Context) (int, int, string) {
    /* 骨架段：ReadAll @0xe74fee→绑定失败 log @0xe75287 区→return 400/1001/36B（0x11199dc；EAX@0xe7528c/EBX@0xe75291/LEA@0xe75296）
       →GetKeyInfo itab fun[0] @0xe7543b/0xe75443 */
    if err == nil {
        if reply.SafetyChecker != nil {                     // CMP [reply+0x48],0
            log.Error(c, …静态 0x1af1a10@0xe75520 / 0x1af1b00@0xe7552f…)
            return 400, 1001, "非法参数safety_checker"       // EAX@0xe7555a/EBX@0xe7555f/LEA 0x110b1e3@0xe75564
        }
        /* 模型授权循环；失败 log（0x1af1a30@0xe75cb8）→return 400/1001/32B（0x11139c5@0xe75d37；EAX@0xe75d2d/EBX@0xe75d32） */
    } else {          // QpsCountLog（Arg 0x1b01828）→Marshal→NewLogger→zap（errCode 静态 0x1af1990@0xe756f1）→**落穿**
    }
    if reply.Size != nil && (*reply.Size < 0 || *reply.Size > 10) {   // 0xe75793 载入 [RSP+0x460]；TEST nil@0xe757a0；CMP qword [RCX],0xa@0xe757a5 JBE 过——**无符号单比较**（(u64)v≤10 ≡ v≥0∧v≤10；v<0 按无符号为巨数→拒）
        failed = true; reason = "size参数应>=0且<=10"          // 0xe757ab-0xe757b5：CL=1；EDX=0x17(23B)；RBX=0x11072d2
        log.Error(c, "check param range not allow:"(0x1af1ab0@0xe75bd4))  // @0xe75bae 块
        return 400, 1001, "size参数应>=0且<=10"               // EAX@0xe75bff/EBX@0xe75c04/LEA 0x11072d2 23B@0xe757b5
    }
    /* ClickFinish 无（本参数无该字段），但 PreReportUse 段存在： */
    action := adm_manage_api_repo.GetPreReportAction(c)      // 0xd1de40 @0xe757e0（[RSP+0x4d8/0x4e0] 入参区）
    preReportParam := PreReportUseParam{KeyVal: apiKey, Model: reply.Model, Images: 1, ImgW: 512, ImgH: 512, Action: action}
    //（与 SamClickMatting 同参模式：[+0x30]=1 Images、[+0x38/0x40]=0x200 ImgW/ImgH、UseTokensReq/Rep=0）
    preReportRet, err, code := m.admManageApi.PreReportUse(...)   // itab fun[4]（[itab+0x38]）@0xe7588e/0xe75896
    if err != nil { /* QpsCountLog+Marshal(0x100f760)+NewLogger+zap（0x1af1990@0xe75b31）→**继续** */ }
    else {
        if preReportRet.Errno == 30104 { return 401, 1004, codeText[1004] }   // CMP@0xe75900 JZ；EAX=0x191@0xe759a2 EBX=0x3ec@0xe759a7
        if preReportRet.Errno == 30103 { return 401, 1006, codeText[1006] }   // CMP@0xe75909 JZ；EAX=0x191@0xe75970 EBX=0x3ee@0xe75975
        c.Set("adm_pre_report_use_pid"(22B@0x1105cac LEA@0xe75929), int(Pid))  // fun[43]（[itab+0x170]）
    }
    return 200, 0, ""                                        // @0xe75b99
}
```
- morestack 存根 @0xe75d4e 区。GetKeyInfo-err 落穿后仍执行 Size 检查与 PreReportUse。

## E1 请求 schema（型 0x1097a20，152B/11 字段，本批解码）
| 偏移 | 字段 | 类型 | tag |
|---|---|---|---|
| +0x00 | Model | string | `json:"model" binding:"required" enums:"360CV_C0_V5"` |
| +0x10 | InitImage | string | `json:"init_image" binding:"required"` |
| +0x20 | InitMask | string | `json:"init_mask" binding:"required"` |
| +0x30 | ImageFormat | *string | `json:"image_format" enums:"url,base64" default:"url"` |
| +0x38 | Size | *int | `json:"size" binding:"required" enums:"0,1,2,3,4,5,6,7,8,9,10"` |
| +0x40 | BgKeyword | *string | `json:"bg_keyword" enums:"温馨室内,岩石海岸,…(29 值)"` |
| +0x48 | SafetyChecker | *bool | `json:"safety_checker" default:"true"` |
| +0x50 | SafetyCheckScene | *string | `json:"safety_check_scene" enums:"1,2,3"` |
| +0x58 | SrcS3 | *string | `json:"src_s3" enums:"aimember,zhitu"` |
| +0x60 | SrcS3OriginalName | *string | `json:"src_s3_original_name"` |
| +0x68 | MMApiBaseParam | struct 48B | {ApiUser,Qid,Mid} |
（B9 FUNC-0xe54560 偏移表逐字段一致——互证 A。）

## 字段校验矩阵
| 字段 | tag 层 | 运行时 | 坐标 | 失败三元组 |
|---|---|---|---|---|
| JSON 整体 | required 集合 | ShouldBindJSON | — | (400,1001,0x11199dc 36B) |
| SafetyChecker | default:"true" | 非 nil 即拒 | [reply+0x48] | (400,1001,0x110b1e3 26B) |
| Model | enums:"360CV_C0_V5" | ∈key.Data.RateLimit[].Model | 同族循环 | (400,1001,0x11139c5 32B) |
| Size | `binding:"required" enums:"0..10"` | 非 nil 时 ∈[0,10]（JBE 无符号单比较：v<0 与 v>10 同经一比较拒收，与违例文案一致；required-nil 归 binding 层） | CMP @0xe757a5 | (400,1001,0x11072d2 23B "size参数应>=0且<=10") |
| GetKeyInfo | — | err→zap 后**落穿继续** | — | （无返回） |
| PreReportUse | — | GetPreReportAction+PreReportUse(Images=1,ImgW=ImgH=512)；Errno 30104→(401,1004)；30103→(401,1006)；Set pid | @0xe757e0-0xe75b99 | (401,1004/1006,codeText[·]) |
| BgKeyword/InitMask/ImageFormat/SrcS3/… | enums（29 值）等 | 无运行时检查（asm 零命中） | — | — |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定失败 | 返回 @0xe7528c-0xe75296 |
| safety_checker | 静态串 @0xe75520/0xe7552f；返回 @0xe7555a-0xe75564 |
| Size 上界 | nil @0xe757a0；CMP 0xa @0xe757a5；reason @0xe757b5；返回 @0xe75bff-0xe75c04 |
| PreReportUse | GetPreReportAction @0xe757e0；fun[4] @0xe75896；errno @0xe75900/0xe75909；Set pid @0xe75929 |
| PreReportUse 失败 | zap 区 @0xe75b31 前后 |
| 成功返回 | @0xe75b99 |

## 未决问题（置信声明）
1. Size 值域 [0,10] 强制=JBE 无符号语义实读（复审 P1 勘误：v1 误读「仅上界、负值放行」——JBE 为无符号比较，负值按无符号巨数同被拒收；Go 原源 `v>=0 && v<=10` 被编译器合并为无符号单比较，与违例文案逐字一致，A）；required-nil 归 binding 层。
2. codeText[1004]/[1006] 文案留 MOD-012。

## 证据分级
E1 类型（0x1097a20 解码；BgKeyword 29 值枚举串随类型元数据落档）；E2 asm 638 指令+伪代码；E3 DB 边（60 直呼 1:1；入边 1 @0xe7d257 B10 报告互证）；E5 四方一致。
