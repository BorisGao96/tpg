# FUNC-0xe69fc0 — `middleware.(*middleware).ParamValidateForImagesExtractImageFeature.func1`（请求期参数校验闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包：RDX=funcval 上下文，[RDX+0x8]=m；同 B2/B6/B8/B9 族） |
| 源位 | middle_param_validate.go:1321（DWARF） |
| 指令数 | 109（entry 0xe69fc0，end_excl 0xe6a1e5=末条指令 0xe6a1e0 `JMP` 5B，body 549B；master pclntab 槽位 576B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | wrapper FUNC-0xe69f40（DB 0 直接入边——经 funcval 闭包调用，实证同 B9） |
| 核心 | checkParamForImagesExtractImageFeature（FUNC-0xe72c40，槽位 2400B@:2128）@+0x37 CALL 直呼 |

## 语义（伪源码重建；反编译可用，三方一致 E5；109 指令轻量骨架与 B2 FUNC-0xe5f120 同构——12 对身份操作数仅核心 CALL 目标；无耗时打点、无绑定/默认值逻辑，全部校验下沉核心）
```go
func(c core.Context) {
    httpCode, errCode, reason := m.checkParamForImagesExtractImageFeature(c)     // prologue 读闭包 ctx [RDX+0x8]=m @+0x2a；寄存器整形 RBX=c.itab/RCX=c.data/RAX=m @+0x2e..+0x36
                                                 // @+0x37 CALL 0xe72c40（rel32 +0x8c44 (bytes e8 448c0000)→0x00e72c40 自证通过）；返回 (int,int,string)=RAX,RBX,RCX(ptr)/RDI(len)
    if httpCode == 200 { return }               // @+0x40 `CMP RAX,0xc8`；@+0x46 `JZ 0xe6a1ba`（pass 出口直 RET）
    h := c.ResponseWriter().Header()             // fun[42]=ResponseWriter @+0x168（ART-P06-094）@+0x68 CALL RDX；RW itab fun[2]=Header @+0x28 @+0x80 CALL RCX → http.Header
    h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
                                                 // @+0x94 CALL 0x741300（"Content-Type" 12B@0x10f9b9d）；@+0xad newobject(string 型 0xf4d800) 承载 31B@0x111230e 作 1 元素 backing array
                                                 // @+0xe2 CALL 0x417e60（runtime.mapassign_faststr，maptype 0x1038960=map[string][]string）→ 值槽 {堆串 ptr(写屏障 @+0x100/+0x109), len=1, cap=1}
    codeStr := strconv.FormatInt(int64(errCode), 10)   // @+0x12a CALL 0x48d160（EBX=0xa）
    msg := codeText[errCode] + ":" + reason            // @+0x14f CALL 0x416540（runtime.mapaccess1_fast64；codeText 全局 @0x2262398=app/internal/web/code.codeText，symtab）
                                                       // @+0x1a0 CALL 0x459520（runtime.concatstring3；分隔符 ":" 1B@0x1aedc30；reason=[RSP+0x68]/[RSP+0x40]）
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{Code: codeStr, Message: msg}})
                                                 // 栈上 32B 错误体 [RSP+0x88..0xa8]={Code,Message}；@+0x1c4 CALL 0x40fac0（runtime.convT，型 0xfc75a0）
                                                 // ctx itab fun[2]=AbortWithStatusJSON @+0x28；@+0x1ef CALL RDX（httpCode=[RSP+0x48]）
}                                                // 骨架与 B2/B6/B8/B9 信封同族（0xfc75a0 同型）
```
- 栈增长路径 @+0x203：保存 RAX/RBX→CALL 0x471d40（runtime.morestack）@+0x20d→重载→`JMP` 回入口 @+0x220。
- 出边 10 条直呼（核心+信封组）与 asm CALL 全量 1:1；间接边仅 itab fun[42]/fun[2]（DB UNRESOLVED，符合预期）。

## 骨架族对照（B10 全族归一化）
12 对 func1 逐指令零差异；身份操作数=核心 CALL 目标（+0x37）与相对跳转编码：
ImagesInPaint→checkParamForImagesInPaint@0xe70f60; ImagesInfer→checkParamForImagesInfer@0xe71e60; ImagesSamClickMatting→checkParamForImagesSamClickMatting@0xe735a0; ImagesSamAutoMask→checkParamForImagesSamAutoMask@0xe744a0; AudioSpeech→checkParamForAudioSpeech@0xe7a7c0; ImagesChangeBg→checkParamForImagesChangeBg@0xe74f60; ImagesColor→checkParamForImagesColor@0xe75d80; ImagesOcr→checkParamForImagesOcr@0xe76dc0; ImagesAutoRmWatermark→checkParamForImagesAutoRmWatermark@0xe77b00; ImagesOcrTable→checkParamForImagesOcrTable@0xe78840; ImagesSimpleDraw→checkParamForImagesSimpleDraw@0xe79700。
- 跨组：A 组同批 FUNC-0xe69200（IDPicture→0xe6e440）/FUNC-0xe694c0（AdsPicture→0xe6f240）/FUNC-0xe69780（SR→0xe70180）与本体同构（asm 逐指令核对）；B2 FUNC-0xe5f120（NoFilter→0xe60be0）同骨架先行落档。
- 归一化口径：以「B2 109 指令轻量骨架」为准，差异集=核心 CALL 目标+相对跳转目标；信封常量全族共享（"Content-Type"@0x10f9b9d/31B json@0x111230e/":"@0x1aedc30/codeText@0x2262398/型 0xfc75a0/0x1038960/0xf8f2c0）。

## 与限流族分工（对照 B7）
本函数不做绑定/默认值/限流计数——校验全部下沉 checkParamForImagesExtractImageFeature；对应限流端点 func1（如 B7 FreqLimitForAudioSpeech.func1 381 指令型（2091B））在闭包内自带 AudioSpeechParam 绑定与 samples 计数。两族共享同一 0xfc75a0 信封与 codeText 错误码互证（EV-P06-016 沿革）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| m 捕获 | @+0x2a `MOV RDX,[RDX+0x8]`（funcval ctx 第二字） |
| 核心调用 | @+0x37 CALL 0xe72c40（rel32 +0x8c44 (bytes e8 448c0000)→0x00e72c40 自证通过）；DB DETERMINED 边一致 |
| 200 放行 | @+0x40 `CMP RAX,0xc8`；@+0x46 `JZ 0xe6a1ba` |
| Content-Type | @+0x94 CALL 0x741300；mapassign @+0xe2；写屏障 @+0x100/+0x109 |
| codeText/msg | @+0x12a FormatInt；@+0x14f mapaccess1_fast64；@+0x1a0 concatstring3 |
| 中止 | @+0x1c4 convT(0xfc75a0)；@+0x1ef CALL RDX（fun[2]） |

## 未决问题（置信声明）
1. checkParamForImagesExtractImageFeature 内部（绑定字段/范围/默认值/错误码分支）= 跨批依赖，留核心子批（B2 先例）；本批仅证调用契约 `(m,c)→(httpCode,errCode,reason)` 与返回寄存器布局（RAX/RBX/RCX/RDI 溢出槽逐一核对）。
2. 注册 URL（P08）。

## 证据分级
E2 asm/伪代码逐坐标；E3 DB 调用边（出边 10 直呼 1:1；入边 0 经 funcval）；E5 asm+伪代码+DB 三方一致，109 指令骨架族归一化逐指令零差异。
