// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkParamForImagesInPaint
// function_id: FUNC-0xe70f60
# FUNC-0xe70f60 — `middleware.(*middleware).checkParamForImagesInPaint`（局部重绘校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名/骨架 | 图片族骨架见 FUNC-0xe675e0 对比表 |
| 源位 | middle_param_validate.go:1962 |
| 指令数 | 673（entry 0xe70f60，body_end(excl) 0xe71e59，body 3833B；槽位 3840B；asm 头部 body_end 0xe71e58 含端误导值弃采） |
| 调用方 | ParamValidateForImagesInPaint.func1（FUNC-0xe69a40 @0xe69a77，DB 唯一入边） |
| 参数结构 | entity.ImagesInPaintParam（0x88=136B，9 字段：Model required enums 360CV_C0_V5、InitImage required、MaskImage required、ImageFormat、SafetyChecker *bool@+0x38、SafetyCheckScene、SrcS3@+0x48 enums aimember/zhitu、SrcS3OriginalName、MMApiBaseParam@+0x58） |

## 本核语义（伪源码重建；三方一致 E5）
```go
    if p.SafetyChecker != nil { → (400,1001,'非法参数safety_checker') }      // [p+0x38] @0xe714e4
    <授权 + zap req + qps>
    ok := srcS3Whitelist[*p.SrcS3]                                            // map[string]bool{aimember 8B@0x10f569f, zhitu 5B@0x10eeee0} @0xe71793-0xe71873
    if !ok { return (1, 18B '非法参数src_s3'@0x1100a59) }                      // mapaccess2 @0xe71873；@0xe7188c-0xe7189e
    <违规→'check param range not allow:' + (400,1001,reason) @0xe71c8e 汇合>
    pid, err := GetPreReportAction(c, <参>)                                   // CALL 0xd1de40
    <三岔 1006/1004 @0xe71a25-0xe71a87 + Set(pid) + zap resp + (200,0,"") @0xe71c79>
```
- MaskImage required：validator 层（tag）执行；SafetyCheckScene enums 1,2,3 核心未强制（对照 SR 委托形态——同字段不同核策略不同，见对比表）。

## 与 E1 schema 互证
SrcS3 enums == 白名单 2 键逐值一致 ✓；SafetyCheckScene enums 核心未强制（反差项记 P08）。

## 骨架对比
家族骨架 + 白名单型（map[string]bool，同 StyleTransfer/Doodle 形态）；与 SR/Infer 的「委托助手」形态对照——本核选择内联白名单而非委托，同家族内两种落法并存。

## 跨批依赖
唯一调用方 FUNC-0xe69a40（B10 已析）。

## 未决问题
1. GetKeyInfo err 极性细节留 EV 复核（同族）。

## 证据分级
E1/E2/E3/E5 同族惯例。
