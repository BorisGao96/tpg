// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkParamForImagesDoodle
// function_id: FUNC-0xe6a780
# FUNC-0xe6a780 — `middleware.(*middleware).checkParamForImagesDoodle`（Doodle 校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名/骨架 | 图片族骨架见 FUNC-0xe675e0 对比表 |
| 源位 | middle_param_validate.go:1371 |
| 指令数 | 737（entry 0xe6a780，body_end(excl) 0xe6b799，body 4121B；槽位 4128B；asm 头部 body_end 0xe6b798 含端误导值弃采） |
| 调用方 | ParamValidateForImagesDoodle.func1（FUNC-0xe68700 @0xe68737，DB 唯一入边） |
| 参数结构 | entity.ImagesDoodleParam（0x80=128B，8 字段：Model required enums 360CV_S0_V5、Prompt required 1..500、InitImage required、ImageFormat、SafetyChecker *bool@+0x38、Style *string@+0x40 enums dopamine_tuya/fu、Ratio *int@+0x48 enums 1,2、MMApiBaseParam@+0x50） |

## 本核语义（伪源码重建；三方一致 E5）
```go
func (m *middleware) checkParamForImagesDoodle(c core.Context) (int, int, string) {
    <家族骨架至 GetKeyInfo/授权>
    if p.SafetyChecker != nil { → (400,1001,'非法参数safety_checker') }      // [p+0x38] @0xe6ad04；文案 0x110b1e3 @0xe6ad84
    <授权循环 + zap req + qps>
    ok := styleWhitelist2[p.Style]                                            // map[string]bool{dopamine_tuya, fu} @0xe6b043-0xe6b092（mapassign ×2：13B@0x10faf3e、2B@0x10e906c）
    if !ok { return (1, 35B 'style参数指定的风格不支持'@0x111819a) }           // mapaccess2_faststr @0xe6b0c3 @0xe6b12f-0xe6b139
    if p.Style == "fu" && runtime.countrunes(p.Prompt) > 4 {                  // word 比较 0x7566 @0xe6b0e2；countrunes 0x468f20 @0xe6b100；CMP 4/SETG @0xe6b105
        return (1, 28B 'prompt参数最多4个字符'@0x110e007)                      // @0xe6b114-0xe6b11e
    }
    <违规→'check param range not allow:' 1 参日志 + (400,1001,reason)；经 0xe6b5ce 汇合>
    <PreReport 三岔 + Set(pid) + zap resp + (200,0,"") @0xe6b5b9>
}
```

## 与 E1 schema 互证
- Style `enums:"dopamine_tuya,fu"` == 白名单 2 键 ✓ 逐值一致。
- `fu`→prompt≤4：**核心强制、tag 未声明**（Prompt tag maxLength=500 反而核心未检——反差项记 P08）。
- Ratio enums 1,2：核心未强制（无白名单/比较）。

## 骨架对比
家族骨架 + 白名单型（同 StyleTransfer/InPaint 形态，键集不同）；独有 fu-条件 countrunes 分支为全家族唯一「枚举条件触发二级检」。

## 跨批依赖
唯一调用方 FUNC-0xe68700（B10 已析）；runtime.countrunes 0x468f20。

## 未决问题（置信声明）
1. GetKeyInfo err 极性细节留 EV 复核（同族）。

## 证据分级
E1/E2/E3/E5 同族惯例。
