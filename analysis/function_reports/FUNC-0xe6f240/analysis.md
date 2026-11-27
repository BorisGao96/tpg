// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkParamForImagesAdsPicture
// function_id: FUNC-0xe6f240
# FUNC-0xe6f240 — `middleware.(*middleware).checkParamForImagesAdsPicture`（广告图校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名/骨架 | 图片族骨架见 FUNC-0xe675e0 对比表 |
| 源位 | middle_param_validate.go:1795 |
| 指令数 | 688（entry 0xe6f240，body_end(excl) 0xe70179，body 3897B；槽位 3904B；asm 头部 body_end 0xe70178 含端误导值弃采） |
| 调用方 | ParamValidateForImagesAdsPicture.func1（FUNC-0xe694c0 @0xe694f7，DB 唯一入边） |
| 参数结构 | entity.ImagesAdsPictureParam（0x78=120B，7 字段：Model required enums 360CV_W0_V5、Kw required 1..20、Whratio *int@+0x20 enums 0,161,56,100,178,235、Samples *int@+0x28 1..30、Src string required enums new_chacha@+0x30、SafetyChecker *bool@+0x40、MMApiBaseParam@+0x48） |

## 本核语义（伪源码重建；三方一致 E5）
```go
    if p.SafetyChecker != nil { → (400,1001,'非法参数safety_checker') }      // [p+0x40] @0xe6f7c4
    <授权 + zap req + qps>
    ok := whratioWhitelist[*p.Whratio]                                        // map[int]bool 字面量 {0,0xa1,0x38,0x64,0xb2,0xeb} mapassign 0x416880（型 0xf8e9c0）@0xe6fad2-0xe6fb85
    if !ok {                                                                  // mapaccess 0x4166e0 @0xe6fba7；TEST BL @0xe6fbac
        return (1, 54B 'whratio参数值应为0,161,56,100,178,235中的一个'@0x112c8da) // @0xe6fbb8-0xe6fbc2
    }
    <违规→'check param range not allow:' + (400,1001,reason) @0xe6ffae 汇合>
    pid, err := GetPreReportAction(c, <参>)                                   // CALL 0xd1de40 @0xe6fbe1
    <三岔 1006/1004 @0xe6fd45-0xe6fda7 + Set(pid) + zap resp + (200,0,"") @0xe6ff99>
```

## 与 E1 schema 互证
- Whratio `enums:"0,161,56,100,178,235"` == map[int]bool 6 键 **逐值一致** ✓（家族中唯一 int 键白名单）。
- Kw 1..20、Samples 1..30、Src enums：核心未强制（tag 仅声明）——反差项记 P08。

## 骨架对比
家族骨架 + int 白名单型（唯一 map[int]bool；其余白名单均为 map[string]bool）。

## 跨批依赖
唯一调用方 FUNC-0xe694c0（B10 已析）。

## 未决问题
1. GetKeyInfo err 极性细节留 EV 复核（同族）。

## 证据分级
E1/E2/E3/E5 同族惯例。
