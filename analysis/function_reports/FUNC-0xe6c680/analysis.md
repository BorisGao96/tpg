// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkParamForImagesBoxTextGen
// function_id: FUNC-0xe6c680
# FUNC-0xe6c680 — `middleware.(*middleware).checkParamForImagesBoxTextGen`（BoxTextGen 校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名/骨架 | 图片族骨架见 FUNC-0xe675e0 对比表 |
| 源位 | middle_param_validate.go:1543 |
| 指令数 | 722（entry 0xe6c680，body_end(excl) 0xe6d605，body 3973B；槽位 4000B；asm 头部 body_end 0xe6d604 含端误导值弃采） |
| 调用方 | ParamValidateForImagesBoxTextGen.func1（FUNC-0xe68c80 @0xe68cb7，DB 唯一入边） |
| 参数结构 | entity.ImagesBoxTextGenParam（0x98=152B，8 字段：Model required、Prompt required 1..500、Boxes [][]float64 required@+0x20、Phrases []*string required@+0x38、Samples *int@+0x50 1..4、AlphaType *[3]float64@+0x58、SafetyChecker *bool@+0x60、MMApiBaseParam@+0x68） |

## 本核语义（伪源码重建；三方一致 E5）
```go
    if p.SafetyChecker != nil { → (400,1001,'非法参数safety_checker') }      // [p+0x60] @0xe6cc04
    <授权 + zap req + qps>
    for _, box := range p.Boxes {                                             // 外层步长 0x18（内层 slice 头）@0xe6d402-0xe6d416
        if len(box) != 4 { return (1, 30B 'boxes参数应为4个坐标值'@0x1110e39) } // CMP [RDX+0x8],4 @0xe6d411；违规 @0xe6d418-0xe6d422
    }
    if len(p.Boxes) > 0 && len(p.Phrases)>>2 != < boxes 计数槽位 [RSP+0x468] > {  // @0xe6d42e-0xe6d448（SHR 2 + 相等检）
        return (1, 52B 'boxes的4个坐标值应与phrases参数一一对应'@0x112b0ff)     // @0xe6d44a-0xe6d454
    }
    if p.Samples != nil && (*p.Samples < 1 || *p.Samples > 4) {               // [RSP+0x478] 解引用 DEC/CMP3 @0xe6d465-0xe6d47c
        return (1, 25B 'samples参数应>=1，<=4'@0x1109cac)
    }
    <违规汇合 0xe6cf00 → 'check param range not allow:' 1 参日志 + (400,1001,reason) @0xe6d38e-0xe6d401>
    <PreReport 三岔 + Set(pid) + zap resp + (200,0,"") @0xe6d379>
```

## 与 E1 schema 互证
- Samples `minimum:1 maximum:4` == [1,4] ✓。
- Boxes/Phrases `binding:"required"` validator 层 ✓；「4 坐标/一一对应」约束 tag 未声明，**核心独有强制**（反差项记 P08）。

## 骨架对比
家族骨架 + 结构化数组校验型（全家族唯一校验嵌套切片）。

## 跨批依赖
唯一调用方 FUNC-0xe68c80（B10 已析）。

## 未决问题（置信声明）
1. 对应关系检的准确操作数身份（`len(phrases)>>2` vs `[RSP+0x468]` 槽位=boxes 数）——asm 行为 A 级、语义解读（倍数关系）置信 B，留 P07/R02 复核。

## 证据分级
E1/E2/E3/E5 同族惯例。
