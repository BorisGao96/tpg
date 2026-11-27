// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkParamForImagesIDPicture
// function_id: FUNC-0xe6e440
# FUNC-0xe6e440 — `middleware.(*middleware).checkParamForImagesIDPicture`（证件照校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名/骨架 | 图片族骨架见 FUNC-0xe675e0 对比表 |
| 源位 | middle_param_validate.go:1712 |
| 指令数 | 633（entry 0xe6e440，body_end(excl) 0xe6f225，body 3557B；槽位 3584B；asm 头部 body_end 0xe6f224 含端误导值弃采） |
| 调用方 | ParamValidateForImagesIDPicture.func1（FUNC-0xe69200 @0xe69237，DB 唯一入边） |
| 参数结构 | entity.ImagesIDPictureParam（0xb0=176B，12 字段：Model required enums 360CV_W0_V5、InitImage required、ImageFormat、Samples 1..10、BgColor [3]int required@+0x30、GradientColor *bool required@+0x48、Size [2]int required max 8000@+0x50、SafetyChecker *bool@+0x60、SafetyCheckScene/SrcS3/SrcS3OriginalName、MMApiBaseParam@+0x80） |

## 本核语义（伪源码重建；三方一致 E5）
```go
    if p.SafetyChecker != nil { → (400,1001,'非法参数safety_checker') }      // [p+0x60] @0xe6e8a4
    <授权 + zap req + qps>
    for i := 0; i < 3; i++ {                                                  // BgColor 三元素循环 @0xe6ec5f-0xe6ec93
        if p.BgColor[i] < 0 || p.BgColor[i] > 255 {                           // JL/CMP 0xff JLE @0xe6ec74-0xe6ec87
            return (46B 'bg_color参数每个元素值应>=0并且<=255'@0x1126062, i)    // EAX=0x2e @0xe6ec93
        }
    }
    <违规→'check param range not allow:' + (400,1001,reason)；JL 汇合 @0xe6ecac>
    pid, err := GetPreReportAction(c, <duffcopy 0x4746a6 展参 @0xe6ec56>)      // CALL 0xd1de40 @0xe6ecb2
    <三岔 1006/1004 @0xe6ed32-0xe6ee5d + Set(pid) + zap resp + (200,0,"") @0xe6f03d>
```
（bind 失败返回 400/1001/'请检查参数类型和必传参数' @0xe6ec1d-0xe6ec2e。）

## 与 E1 schema 互证
- BgColor `binding:"required"`（validator）+ 每元素 [0,255] **核心独有强制**（tag 未声明范围）✓。
- Size `maximum:"8000"`、Samples 1..10、GradientColor required：**核心未检**（asm 无 0x1f40 常量；GradientColor 的 required 由 validator 层执行）——反差项记 P08。

## 骨架对比
家族骨架 + 数组逐元素范围型（全家族唯一固定次数循环检）。

## 跨批依赖
唯一调用方 FUNC-0xe69200（B10 已析）。

## 未决问题
1. GetKeyInfo err 极性细节留 EV 复核（同族）。

## 证据分级
E1/E2/E3/E5 同族惯例。
