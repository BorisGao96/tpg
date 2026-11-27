// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkParamForImagesInfer
// function_id: FUNC-0xe71e60
# FUNC-0xe71e60 — `middleware.(*middleware).checkParamForImagesInfer`（推理校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名/骨架 | 图片族骨架见 FUNC-0xe675e0 对比表 |
| 源位 | middle_param_validate.go:2045 |
| 指令数 | 620（entry 0xe71e60，body_end(excl) 0xe72c39，body 3545B；槽位 3552B；asm 头部 body_end 0xe72c38 含端误导值弃采） |
| 调用方 | ParamValidateForImagesInfer.func1（FUNC-0xe69d00 @0xe69d37，DB 唯一入边） |
| 参数结构 | entity.ImagesInferParam（0xa0=160B，13 字段：Model required enums 360CV_C0_V5、InitImage required、ImageFormat、ApplyType *string@+0x28 enums human/object、SafetyChecker *bool@+0x30、SafetyCheckScene、ImageOutputFormat@+0x40（tag `req_model_protocl` 键名拼写有误的 ReqModelProtocol@+0x68 enums http/rpc）、SelectOutput@+0x48 enums url/base64、SrcS3/SrcS3OriginalName/SkipCache、MMApiBaseParam@+0x70） |

## 本核语义（伪源码重建；三方一致 E5）
```go
    if p.SafetyChecker != nil { → (400,1001,'非法参数safety_checker') }      // [p+0x30] @0xe723e4
    <授权 + zap req + qps>
    if out, reason := checkParamRangeForImagesInfer(*p); out {                 // duffcopy 0xa0（0x4746b4）@0xe7266e + CALL 0xe7b7e0 @0xe72677
        log.Error(c, "check param range not allow:")                           // 1 参 @0xe72aaa
        return 400, 1001, reason
    }
    pid, err := GetPreReportAction(c, <参>)                                   // CALL 0xd1de40 @0xe72698
    <三岔 1006/1004 @0xe72805-0xe72867 + Set(pid) + zap resp + (200,0,"") @0xe72a59>
```

## 委托目标（新发现核心，跨批依赖）
`middleware.checkParamRangeForImagesInfer` = **FUNC-0xe7b7e0**（middle_param_validate.go:3032，141 指令，F01→本批钉扎；唯一调用方=本核心）：ApplyType∈{human 5B@0x10eeeef, object 6B@0x10f0064}（违规 '非法参数apply_type' 22B@0x1105d30）、ImageOutputFormat∈{matting_only 12B@0x10f9da1}、SrcS3∈{aimember,zhitu}（'非法参数src_s3' 18B@0x1100a59）、SelectOutput 违规 '非法参数select_output' 25B@0x1109cde。返回 (bool, string) 同族约定。**属 B11 后续子批分析对象，本批已坐标化。**

## 与 E1 schema 互证
ApplyType/ImageOutputFormat/SrcS3/SelectOutput 的 enums 均由委托助手逐值强制 ✓（互证表随助手子批归档）；ReqModelProtocol enums http/rpc 核心未强制（反差项记 P08）。

## 跨批依赖（显式记录）
唯一调用方 FUNC-0xe69d00（B10 已析）；**FUNC-0xe7b7e0 新发现核心 → 登记 B11 后续子批**。

## 未决问题
1. GetKeyInfo err 极性细节留 EV 复核（同族）。

## 证据分级
E1/E2/E3/E5 同族惯例。
