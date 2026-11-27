// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkParamForImages
// function_id: FUNC-0xe66200
# FUNC-0xe66200 — `middleware.(*middleware).checkParamForImages`（Text2Img 校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名/骨架 | `func (m *middleware) checkParamForImages(c core.Context) (httpCode int, errCode int, reason string)`；图片族骨架见 FUNC-0xe675e0 报告对比表 |
| 源位 | middle_param_validate.go:910 |
| 指令数 | 651（entry 0xe66200，body_end(excl) 0xe67059，body 3673B；master pclntab 槽位 3680B 含对齐填充；asm 头部 body_end 0xe67058 含端误导值弃采） |
| 调用方 | ParamValidateForImages.func1（FUNC-0xe65f20 @0xe65f57，DB 唯一入边） |
| 参数结构 | entity.ImagesText2ImgParam（0xc8=200B，15 字段；Style enums papercut/realistic/cartoon/CG/realistic3；prompt maxLength 1000；width/height 8..2048；samples 1..4；steps 20..50；guidance 7.5..15；strength 0..1） |

## 本核语义（伪源码重建；三方一致 E5）
```go
func (m *middleware) checkParamForImages(c core.Context) (int, int, string) {
    <家族骨架：Body 读/重置→ShouldBindJSON(*ImagesText2ImgParam 型 0xf15f60)→Body 重装→ApiKeyString→GetKeyInfo>
    if p.SafetyChecker != nil { → (400,1001,'非法参数safety_checker') }      // [p+0x80] @0xe66784
    if !授权(keyInfo, p.Model) { → (400,1001,'model参数对应模型未授权') }      // 文案 @0xe67017
    <zap req + qps>
    if out, reason := checkParamRangeForImages(*p); out {                     // duffcopy 0xc8 整参展栈 @0xe66a2a + CALL 0xe67060 @0xe66a33
        log.Error(c, "check param range not allow:")                           // 1 参 @0xe66eca
        return 400, 1001, reason
    }
    pre := PreReportArg{apiKey, p.Model, N:*p.Samples|1, H:*p.Height|512, W:*p.Width|512, ...}
    // 三可选字段缺省 @0xe66a48-0xe66a99：[p+0x60] Samples|1、[p+0x58] Height|512、[p+0x50] Width|512
    pid, err := GetPreReportAction(c, pre)                                    // CALL 0xd1de40 @0xe66ab1
    <三岔 1006/1004 + Set('adm_pre_report_use_pid') @0xe66c25-0xe66c87 + zap resp>
    return 200, 0, ""                                                         // @0xe66e79
}
```

## 与 E1 schema 互证
全部 9 项范围/枚举（style 5 枚举、prompt/negative ≤1000、width/height/samples/steps/seed/guidance/strength）由 checkParamRangeForImages 落地，与 json tag 逐项互证一致（详见 FUNC-0xe67060 报告互证表）。

## 骨架对比
家族骨架 + 委托型（与 SR/Infer 同为「整参委托 Range 助手」形态；区别：委托目标为已分析核心 FUNC-0xe67060，而 SR/Infer 委托目标为新发现核心 0xe7b5a0/0xe7b7e0）。PreReport 缺省三参数（1/512/512）取自 param 可选字段，StyleTransfer 核则为常量 {1,512,512}——家族内 PreReport 参数策略两形态。

## 跨批依赖（显式记录）
- 唯一调用方 FUNC-0xe65f20（B10 已析）；委托目标 FUNC-0xe67060（本批已析）。

## 未决问题（置信声明）
1. GetKeyInfo err 极性细节留 EV 复核（同族）。

## 证据分级
E1/E2/E3/E5 同族惯例（坐标见上）。
