// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkParamForImagesDocument
// function_id: FUNC-0xe6d620
# FUNC-0xe6d620 — `middleware.(*middleware).checkParamForImagesDocument`（Document 校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名/骨架 | 图片族骨架见 FUNC-0xe675e0 对比表 |
| 源位 | middle_param_validate.go:1629 |
| 指令数 | 639（entry 0xe6d620，body_end(excl) 0xe6e439，body 3609B；槽位 3616B；asm 头部 body_end 0xe6e438 含端误导值弃采） |
| 调用方 | ParamValidateForImagesDocument.func1（FUNC-0xe68f40 @0xe68f77，DB 唯一入边） |
| 参数结构 | entity.ImagesDocumentParam（0x98=152B，10 字段：Model required enums 360CV_W0_V5、Sector required 1..10、Keyword required 1..50、Content required、SafetyChecker *bool@+0x40、Samples *int@+0x48 max 10、Src *string@+0x50 enums kuaizixun_ai/new_chacha、DocNum@+0x58 1..50、DocKeypoint@+0x60 0..50、MMApiBaseParam@+0x68） |

## 本核语义（伪源码重建；三方一致 E5）
```go
    if p.SafetyChecker != nil { → (400,1001,'非法参数safety_checker') }      // [p+0x40] @0xe6dba4
    <授权 + zap req + qps>
    if p.Samples != nil && (*p.Samples < 1 || *p.Samples > 10) {              // [RSP+0x470] 解引用 DEC/CMP9 @0xe6de53-0xe6de6f
        return (1, 26B 'samples参数应>=1且<=10'@0x110b231)                     // @0xe6de71-0xe6de7b
    }
    <违规汇合 → 'check param range not allow:' + (400,1001,reason)>
    <PreReport（duffcopy @0xe6de4a）三岔 + Set(pid) + zap resp + (200,0,"")>
```

## 与 E1 schema 互证
- Samples `maximum:"10"`（tag 无 minimum）== 核心强制 [1,10] ✓（核心比 tag 更严：补了下界 1）。
- Src enums {kuaizixun_ai,new_chacha}、DocNum/DocKeypoint 长度限值、Sector/Keyword 长度限值：核心未强制（tag 仅声明）——反差项记 P08。

## 骨架对比
家族骨架 + 单范围检型（同 IDPicture 形态）。

## 跨批依赖
唯一调用方 FUNC-0xe68f40（B10 已析）。

## 未决问题
1. GetKeyInfo err 极性细节留 EV 复核（同族）。

## 证据分级
E1/E2/E3/E5 同族惯例。
