// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkParamForImagesSR
// function_id: FUNC-0xe70180
# FUNC-0xe70180 — `middleware.(*middleware).checkParamForImagesSR`（超分校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名/骨架 | 图片族骨架见 FUNC-0xe675e0 对比表 |
| 源位 | middle_param_validate.go:1878 |
| 指令数 | 620（entry 0xe70180，body_end(excl) 0xe70f59，body 3545B；槽位 3552B；asm 头部 body_end 0xe70f58 含端误导值弃采） |
| 调用方 | ParamValidateForImagesSR.func1（FUNC-0xe69780 @0xe697b7，DB 唯一入边） |
| 参数结构 | entity.ImagesSRParam（0x90=144B，11 字段：Model required enums 360CV_C0_V5、InitImage required、ImageFormat、Factor *float64@+0x28 1..4、SafetyChecker *bool@+0x30、ApplyType *string@+0x38 enums noface、SafetyCheckScene/SrcS3/SrcS3OriginalName/SkipCache、MMApiBaseParam@+0x60） |

## 本核语义（伪源码重建；三方一致 E5）
```go
    if p.SafetyChecker != nil { → (400,1001,'非法参数safety_checker') }      // [p+0x30] @0xe70704
    <授权 + zap req + qps>
    if out, reason := checkParamRangeForImagesSR(*p); out {                   // duffcopy 0x90（0x4746c2）@0xe7098e + CALL 0xe7b5a0 @0xe70997
        log.Error(c, "check param range not allow:")                           // 1 参 @0xe70dca
        return 400, 1001, reason
    }
    pid, err := GetPreReportAction(c, <参>)                                   // CALL 0xd1de40 @0xe709b8
    <三岔 1006/1004 @0xe70b25-0xe70b87 + Set(pid) + zap resp + (200,0,"") @0xe70d79>
```

## 委托目标（新发现核心，跨批依赖）
`middleware.checkParamRangeForImagesSR` = **FUNC-0xe7b5a0**（middle_param_validate.go:2995，113 指令，F01→本批钉扎；唯一调用方=本核心）：factor∈[1,4]（'factor参数应>=1且<=4' 24B@0x11088ac）、ApplyType∈{noface}（6B@0x10f252a；违规 '非法参数apply_type' 22B@0x1105d30）、SrcS3∈{aimember,zhitu}（违规 '非法参数src_s3' 18B@0x1100a59）。返回 (bool, string) 同族约定。**该助手属 B11 后续子批分析对象，本批已坐标化其入口/检查项/文案。**

## 与 E1 schema 互证
factor `minimum:1 maximum:4`、ApplyType/SrcS3 enums 均由委托助手逐值强制 ✓（互证表随助手子批归档）。

## 跨批依赖（显式记录）
唯一调用方 FUNC-0xe69780（B10 已析）；**FUNC-0xe7b5a0 新发现核心 → 登记 B11 后续子批**。

## 未决问题
1. GetKeyInfo err 极性细节留 EV 复核（同族）。

## 证据分级
E1/E2/E3/E5 同族惯例。
