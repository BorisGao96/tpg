// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForOpenaiImagesGenerations.func1
// function_id: FUNC-0xe62680
# FUNC-0xe62680 — `middleware.(*middleware).ParamValidateForOpenaiImagesGenerations.func1`（请求期参数校验闭包，轻量中止骨架）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func1(gin-core.Context c)`；捕获 `m *middleware`（闭包型 0xfd86e0 = `struct {F uintptr; X0 *middleware}`，同族） |
| 源位 | middle_param_validate.go:348（DWARF=pclntab function_master 一致） |
| 指令数 | 109（entry 0xe62680，body_end(excl) 0xe628a5，body 549B；master pclntab 槽位 576B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | wrapper FUNC-0xe62600（DB 0 直接边入本函数——经 funcval 闭包调用，实证） |

## 源码级语义重建（反编译可用，三方一致 E5；偏移为本批 10 个标准 func1 通用骨架偏移）
```go
func(c core.Context) {
    httpCode, errCode, reason := m.checkParamForOpenaiImagesGenerations(c)   // CALL 0xe628c0 @0xe626b7（rel32 0x204 自证：0xe626bc+0x204=0xe628c0 ✓，与 DB 边一致）；ABI RAX=m（@+0x2a `MOV RDX,[RDX+0x8]` 自闭包 ctx 取捕获）、(RBX,RCX)=c
    if httpCode == 200 { return }                          // @+0x40 `CMP RAX,0xc8` + @+0x46 JZ +0x1FA（直接返回=放行；链推进机制为 gin-core 约定推断，留 P10 动态互证）
    h := c.ResponseWriter().Header()                         // Context itab fun[42]@+0x168 @+0x68（ART-P06-094）；RW itab fun[2]@+0x28 @+0x79
    h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}   // "Content-Type"@0x10f9b9d(12B) @+0x8d CALL 0x741300；newobject [1]string(0xf4d800) @+0xad；串@0x111230e(31B)；mapassign_faststr（型 textproto.MIMEHeader @0x1038960）@+0xe2
    codeStr := strconv.FormatInt(int64(errCode), 10)         // CALL 0x48d160 @+0x12a（base 10）
    msg := app/web/code.codeText[errCode] + ":" + reason     // mapaccess1_fast64 @+0x14f：hmap 全局 0x2262398（反编译符号 app_internal_web_code_codeText 实证，型 map[int]string @0xf8f2c0）；":"@0x1aedc30(1B)；CALL concatstring3 @+0x1a0
    errRes := OpenaiNotStreamErrorResponse{Error:{Code: codeStr, Message: msg}}   // 型 @0xfc75a0（32B：Error OpenaiNotStreamError@+0x0 json:"error"；Error.Code/Message string json:"code"/"message"，字段表运行时解码）
    c.AbortWithStatusJSON(httpCode, errRes)                  // itab fun[2]@+0x28 CALL RDX @+0x1ef；HTTP 码=核心返回 httpCode
}
```
- 无绑定/无请求体读取（与 B9 FreqLimit 图片闭包族不同）：参数 schema 校验全部下沉核心；请求期成本=1 次核心调用+（失败时）信封/中止。
- 无耗时打点、无 NewLogger、无 getCompletionTraceLogData（0xe592a0/0xd1b960 零命中）——比全链版 FUNC-0xe5ed00（166 指令，B2）轻。

## 骨架对比
归一化口径：指令序列按（助记符+操作数形态）比对，跳转目标按入口相对位移归一，CALL 目标按被调者身份归一。与同批 10 个标准 func1 及 B2 基线 FUNC-0xe5f120（ParamValidateForNoFilter.func1，109 指令）骨架逐指令一致，差异恰为 1 处身份操作数=核心 CALL 目标 VA（@+0x37）；9 个共享 callee 逐边相同（CanonicalMIMEHeaderKey/newobject/mapassign_faststr/gcWriteBarrier2/FormatInt/mapaccess1_fast64/concatstring3/convT/morestack）。

## 跨批依赖（显式记录，AGENTS §8）
核心 `(*middleware).checkParamForOpenaiImagesGenerations` = FUNC-0xe628c0（middle_param_validate.go:364，pclntab 槽位 2880B，analysis_status=F01_DISCOVERED）——校验哪些字段/范围/必选、错误码值域、httpCode 决策逻辑全在核心内，留后续批次分析。errCode 为 `app/internal/web/code` 错误码（codeText 互证，见 B2 EV-P06-013/016 口径）。

## 未决问题（置信声明）
1. `checkParamForOpenaiImagesGenerations` 内部语义（核心域，未决）。
2. 注册 URL（MOD-010/P08）。

## 证据分级
E1 类型/字段（OpenaiNotStreamErrorResponse 字段表运行时解码；codeText hmap 符号）；E2 asm/伪代码逐坐标；E3 DB 调用边（核心直呼 rel32 自证 + 0 直接边入本函数）；E5 三方一致 + 族内骨架互证。
