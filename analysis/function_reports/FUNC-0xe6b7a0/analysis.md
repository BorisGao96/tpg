// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkParamForImagesPanoramaGen
// function_id: FUNC-0xe6b7a0
# FUNC-0xe6b7a0 — `middleware.(*middleware).checkParamForImagesPanoramaGen`（PanoramaGen 校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名/骨架 | 图片族骨架见 FUNC-0xe675e0 对比表 |
| 源位 | middle_param_validate.go:1457 |
| 指令数 | 681（entry 0xe6b7a0，body_end(excl) 0xe6c679，body 3801B；槽位 3808B；asm 头部 body_end 0xe6c678 含端误导值弃采） |
| 调用方 | ParamValidateForImagesPanoramaGen.func1（FUNC-0xe689c0 @0xe689f7，DB 唯一入边） |
| 参数结构 | entity.ImagesPanoramaGenParam（0x60=96B，5 字段：Model required enums 360CV_S0_V5、Prompt required 1..500、Width *int required、SafetyChecker *bool@+0x28、MMApiBaseParam@+0x30） |

## 本核语义
家族纯骨架：Body 读/重置 → ShouldBindJSON（型 0xf15de0）→ Body 重装 → ApiKeyString → GetKeyInfo → **SafetyChecker [p+0x28] @0xe6bd24（全家族最小偏移）** → 模型授权 → zap/qps → GetPreReportAction → 三岔/Set(pid) → (200,0,"")。**无任何枚举/范围白名单**（asm 全量扫无 mapassign 白名单、无 countrunes、无范围立即数——全家族独此一家无独有检）。

## 与 E1 schema 互证
- Model/Prompt/Width `binding:"required"` 由 gin validator 层执行 ✓。
- Prompt `maxLength:"500"`、Model `enums:"360CV_S0_V5"`、SafetyChecker `default:"true"`：核心未强制（tag 仅声明）——与 Doodle（prompt 500 同样未检）一致，反差项记 P08。

## 骨架对比
家族最小实现（独有检 = 空集）；作为骨架基线参照有效——其指令数 681 为家族中除委托型外最少。

## 跨批依赖
唯一调用方 FUNC-0xe689c0（B10 已析）。

## 未决问题
1. GetKeyInfo err 极性细节留 EV 复核（同族）。

## 证据分级
E1/E2/E3/E5 同族惯例。
