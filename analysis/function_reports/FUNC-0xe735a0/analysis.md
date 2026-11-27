// analysis.md — P06-B11 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe735a0 — `middleware.(*middleware).checkParamForImagesSamClickMatting`（SamClickMatting 端点参数校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF 原型) | `func (m *middleware) checkParamForImagesSamClickMatting(c core.Context) (int, int, string)`——同族返回布局 RAX/RBX/RCX(ptr)+RDI(len) |
| 源位 | middle_param_validate.go:2179（DWARF） |
| 指令数 | 673（entry 0xe735a0，end_excl 0xe74499=末条指令 0xe74494 `JMP` 5B，body 3833B；master pclntab 槽位 3840B=含 7B 填充，两口径并存） |
| 调用方 | FUNC-0xe6a280（ParamValidateForImagesSamClickMatting.func1，B9）@0xe6a2b7 CALL（DB 唯一直接入边）；出边 65 直呼+10 间接 |
| 参数实体 | entity.ImagesSamClickMattingParam（型 0x10afe40，264B/17 字段） |

## 语义（伪源码重建；asm/伪代码/DB 三方一致 E5；骨架=FUNC-0xe72c40 同族，差异集见矩阵与流程注释）
```go
func (m *middleware) checkParamForImagesSamClickMatting(c core.Context) (int, int, string) {
    /* 骨架段（坐标=本函数）：bodyReadAll fun[37]@0xe735e0→ReadAll@0xe7362e→回填#1 @0xe7366c-0xe73777
       →ShouldBindJSON fun[50] @0xe73788-0xe737a2（型 0x10afe40 newobject）
       →绑定失败：err.Error+RequestID fun[39]+log.Error @0xe738c7→return 400/1001/36B（0x11199dc；EAX@0xe738cc/EBX@0xe738d1/LEA@0xe738d6）
       →回填#2 @0xe7390c-0xe73a18→ApiKeyString 0xd1ab20 @0xe73a28（结果存 [RSP+0x160/0xf8] 供 KeyVal）
       →GetKeyInfo itab fun[0]（[m+0x18]→[itab+0x18]）@0xe73a7b-0xe73a95 */
    if err != nil {   // GetKeyInfo 失败：QpsCountLog @0xe73c14（静态 Arg 0x1b01828）→Marshal(convT 0x1042620)→NewLogger→zap @0xe73d94
        /* 与 FUNC-0xe72c40 不同：**不在此返回 200，落穿至 output_format 检查**（伪代码 if/else 后续共享段实证） */
    } else {
        if reply.SafetyChecker != nil {                     // CMP [reply+0xa8],0（SamClickMattingParam 偏移）
            log.Error(c, "check param part param not allow:"(0x1af1a10@0xe73b63), "safety_checker"(0x1af1b00@0xe73b72))  // CALL @0xe73b98
            return 400, 1001, "非法参数safety_checker"       // EAX@0xe73b9d/EBX@0xe73ba2/LEA 0x110b1e3 26B@0xe73ba7
        }
        /* 模型授权循环同族：admKeyInfo.Data.RateLimit[].Model，memequal；失败 log（静态 0x1af1a30@0xe743d8）@0xe74448
           →return 400/1001/32B（0x11139c5@0xe74457；EAX@0xe7444d/EBX@0xe74452） */
    }
    if reply.OutputFormat != nil && *OutputFormat ∉ {"matting_result","matting_result_contours"} {
        // 建白名单 map 0xf8c4a0 @0xe73e43-0xe73e8d（键 "matting_result"(14B@0x10fbdd1)/"matting_result_contours"(23B@0x11072bb)）
        // mapaccess2 @0xe73eb3；miss→log.Error(c,"check param range not allow:"(0x1af1ab0@0xe742f4)) @0xe7431a
        return 400, 1001, "非法参数output_format"            // EAX@0xe7431f/EBX@0xe74324/LEA 0x1109cc5 25B@0xe73ede
    }
    if reply.ClickFinish {                                   // bool 值字段（@+0xa0）
        action := adm_manage_api_repo.GetPreReportAction(c)  // 0xd1de40 @0xe73f0a
        preReportParam := PreReportUseParam{KeyVal: apiKey, Model: reply.Model, Images: 1, ImgW: 512, ImgH: 512, Action: action}
        // duffzero 0x474379 @0xe73f2a；填充 @0xe73f33-0xe73f9e（[RSP+0x410]=0x1 Images、[0x418]=0x200 ImgW、[0x420]=0x200 ImgH、[0x448/0x450]=Action；UseTokensReq/Rep/ReqId/UserId/Quality/OrgId=0）
        preReportRet, err, code := m.admManageApi.PreReportUse(preReportParam)   // itab fun[4]（[itab+0x38]）@0xe73fae-0xe73feb（duffcopy 0x4746c2 传参）
        if err != nil {   // 打点失败：QpsCountLog @0xe7412d→Marshal(PreReportUseResponse 0x100f760)@0xe74150→NewLogger @0xe74175→zap @0xe742b4→**继续**（不中止）
        } else {
            if preReportRet.Errno == 30104 {                 // CMP @0xe74020 JZ 0xe740a3
                return 401, 1004, codeText[1004]             // mapaccess1_fast64(0x2262398 codeText,0x3ec) @0xe740b6；EAX=0x191@0xe740c2 EBX=0x3ec@0xe740c7
            }
            if preReportRet.Errno == 30103 {                 // CMP @0xe74029 JZ 0xe74071
                return 401, 1006, codeText[1006]             // mapaccess @0xe74084；EAX=0x191@0xe74090 EBX=0x3ee@0xe74095
            }
            c.Set("adm_pre_report_use_pid", int(preReportRet.Data.Pid))   // fun[43]（[itab+0x170]）@0xe74042-0xe7406a；键 22B@0x1105cac；*int 型 0xf3a640
        }
    }
    return 200, 0, ""                                        // @0xe742b9（EAX=0xc8，XOR EBX/ECX/RDI）
}
```
- morestack 存根 @0xe74480。GetKeyInfo-err 路径落穿后仍执行 output_format 检查与 PreReportUse（err==nil 分支专属的 safety/model 检查被跳过）。

## E1 请求 schema（型 0x10afe40，264B/17 字段，本批解码）
| 偏移 | 字段 | 类型 | tag |
|---|---|---|---|
| +0x00 | Model | string | `json:"model" binding:"required" enums:"360CV_C0_V5"` |
| +0x10 | ImgId | string | `json:"imgid" binding:"required"` |
| +0x20 | SamStep | string | `json:"sam_step" binding:"required" enums:"sam_mask_with_imgfea"` |
| +0x30 | InitImage | string | `json:"init_image" binding:"required"` |
| +0x40 | ImageFormat | *string | `json:"image_format" enums:"url,base64" default:"url"` |
| +0x48 | PointCoords | [][2]float64 | `json:"point_coords" binding:"required"` |
| +0x60 | PointLabels | []int | `json:"point_labels" binding:"required"` |
| +0x78 | Boxes | []float64 | `json:"boxes" binding:"required"` |
| +0x90 | OrigImSize | [2]int | `json:"orig_im_size" binding:"required"` |
| +0xa0 | ClickFinish | bool | `json:"click_finish" example:"true"` |
| +0xa8 | SafetyChecker | *bool | `json:"safety_checker" default:"true"` |
| +0xb0 | OutputFormat | *string | `json:"output_format" enums:"matting_result,matting_result_contours"` |
| +0xb8 | SafetyCheckScene | *string | `json:"safety_check_scene" enums:"1,2,3"` |
| +0xc0 | MasksIndex | *[]int | `json:"masks_index"` |
| +0xc8 | SrcS3 | *string | `json:"src_s3" enums:"aimember,zhitu"` |
| +0xd0 | SrcS3OriginalName | *string | `json:"src_s3_original_name"` |
| +0xd8 | MMApiBaseParam | struct 48B | {ApiUser,Qid,Mid} |
（B9 FUNC-0xe51d80 偏移表逐字段一致——互证 A。）

## 字段校验矩阵
| 字段 | tag 层 | 运行时 | 坐标 | 失败三元组 |
|---|---|---|---|---|
| JSON 整体 | required 集合 | ShouldBindJSON | @0xe73788-0xe738c7 | (400,1001,0x11199dc 36B) |
| SafetyChecker | default:"true" | 非 nil 即拒 | [reply+0xa8] 分支 | (400,1001,0x110b1e3 26B) |
| Model | enums:"360CV_C0_V5" | ∈key.Data.RateLimit[].Model | 同族循环 | (400,1001,0x11139c5 32B) |
| OutputFormat | enums:"matting_result,matting_result_contours" | ∈{"matting_result","matting_result_contours"}（非 nil 才查） | 建表 @0xe73e43-0xe73e8d；access @0xe73eb3 | (400,1001,0x1109cc5 25B) |
| GetKeyInfo | — | err→QpsCountLog+zap 后**继续**（落穿） | @0xe73c14-0xe73d94 | （无返回，继续） |
| ClickFinish→PreReportUse | — | true 时 GetPreReportAction+PreReportUse(Images=1,ImgW=ImgH=512,KeyVal=apiKey)；err→zap+继续；Errno 30104→(401,1004,codeText[1004])；30103→(401,1006,codeText[1006])；成功 Set pid | @0xe73f0a-0xe742b9 | (401,1004/1006,codeText[·]) |
| SamStep/PointCoords/PointLabels/Boxes/OrigImSize/ImageFormat/SrcS3/MasksIndex/… | enums/binding | 无运行时检查 | — | —（binding 库行为） |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定失败 | log @0xe738c7；返回 @0xe738cc-0xe738d6 |
| GetKeyInfo | ApiKey @0xe73a28；itab @0xe73a7b/0xe73a83；调用 @0xe73a95 区 |
| GetKeyInfo 失败 | QpsCountLog @0xe73c14；zap @0xe73d94 |
| safety_checker | 静态串 @0xe73b63/0xe73b72；log @0xe73b98；返回 @0xe73b9d-0xe73ba7 |
| output_format | 键 @0x10fbdd1/@0x11072bb；LEA @0xe73e5e/0xe73e81；access @0xe73eb3；失败返回 @0xe7431f-0xe74324 |
| PreReportUse | GetPreReportAction @0xe73f0a；填充 @0xe73f33-0xe73f9e；fun[4] @0xe73fb6；CALL @0xe73feb；errno @0xe74020/0xe74029；Set pid @0xe74049 |
| PreReportUse 失败 | QpsCountLog @0xe7412d；Marshal 型 0x100f760 @0xe74132/0xe74150；zap @0xe742b4 |
| 成功返回 | @0xe742b9 |
| morestack | @0xe74480 |

## 未决问题（置信声明）
1. GetKeyInfo-err 落穿语义（继续 output_format+PreReportUse）=伪代码 if/else 结构+asm 地址序实证（A）。
2. codeText[1004]/[1006] 文案=MOD-012（code 包）未解码范围；errCode 值 1004/1006 与 B1 Completions.func1 错误码域共族（401 族）——文案留 MOD-012 批次。
3. Images=1/ImgW=ImgH=512 为本端点固定计费/尺寸参数（asm 常量，A）；KeyVal=apiKey（[RSP+0x160/0xf8] 来源 @0xe73a2d 实证）。

## 证据分级
E1 类型（0x10afe40/0x1042620/0x100f760/0xf16560 解码）；E2 asm 673 指令+伪代码逐坐标；E3 DB 边（65 直呼 1:1 rel32；入边 1 @0xe6a2b7）；E5 asm+伪代码+DB+类型四方一致。
