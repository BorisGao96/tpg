// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForEvaluate.func1
// function_id: FUNC-0xe5f3e0
# FUNC-0xe5f3e0 — `middleware.(*middleware).ParamValidateForEvaluate.func1`（请求期参数校验闭包，Evaluate 变体：HTTP 200 常量 + Status/Reason 信封）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func1(gin-core.Context c)`；捕获 `m *middleware`（闭包型 0xfd86e0 同族） |
| 源位 | middle_param_validate.go:76（DWARF=pclntab 一致） |
| 指令数 | 104（entry 0xe5f3e0，body_end(excl) 0xe5f5e5，body 517B；master pclntab 槽位 544B，两口径并存） |
| 调用方 | wrapper FUNC-0xe5f360（DB 0 直接边——funcval 闭包调用，实证） |

## 源码级语义重建（反编译可用，三方一致 E5）
```go
func(c core.Context) {
    httpCode, errCode, reason := m.checkParamForEvaluate(c)   // CALL 0xe63400 @0xe5f417（rel32 0x3fe4 自证 ✓）；RAX=m、(RBX,RCX)=c；返回 RAX,RBX,RCX,RDI=(httpCode,errCode,reason.ptr,reason.len)
    if errCode == 0 { return }                               // @0xe5f420 `TEST RBX,RBX` + @0xe5f423 JZ 0xe5f5ba（放行）——门控=errCode==0，与标准骨架的 httpCode==200 不同
    h := c.ResponseWriter().Header()                           // fun[42]@+0x168 @0xe5f440；RW fun[2]@+0x28 @0xe5f451
    h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}   // 同标准骨架：0x10f9b9d/0x111230e/0x1038960，@0xe5f465..0xe5f4ed
    msg := app/web/code.codeText[errCode] + ":" + reason       // mapaccess1_fast64 @0xe5f503（hmap 0x2262398，web/code.codeText）；concatstring3 @0xe5f566（":"@0x1aedc30）
    errRes := OpenaiForEvaluateResponse{Status: "failed", Reason: msg}   // 型 @0x1056140（88B）字段表运行时解码：Content string@+0x0 json:"content"、Reply string@+0x10 json:"reply"、Choices []Choices@+0x20 json:"choices"、Status string@+0x38 json:"status"、Reason string@+0x48 json:"reason"；duffzero(runtime.duffzero 0x474390 @0xe5f52a，零 80B)+`MOVUPS [RSP+0x70],XMM15`（16B）= 88B 全零初始化，随后仅填 Status="failed"（0x10f2500,6B）@0xe5f533..0xe5f542 与 Reason=msg @0xe5f56b
    c.AbortWithStatusJSON(200, errRes)                         // @0xe5f598 `MOV EBX,0xc8` 常量 200；itab fun[2]@+0x28 CALL RDX @0xe5f5af——HTTP 状态恒 200，失败以响应体 Status/Reason 表达
}
```

## 与标准骨架（109 指令）的结构差异（归一化 diff=7 块，共 5 指令净差）
1. 帧 0xc8/栈检 -0x50（标准 0xa8/-0x30），溢出槽 0xd8/0xe0（标准 0xb8/0xc0）。
2. 放行门控 `TEST RBX,RBX`（errCode==0）替代 `CMP RAX,0xc8`（httpCode==200）。
3. 无 `strconv.FormatInt`（OpenaiForEvaluateResponse 无 code 字符串字段）；标准骨架有（Code 字段）。
4. 信封改 duffzero 全零初始化 + 仅填两字段（标准为 XMM15 零 32B + Code/Message 就地构造）。
5. 信封型 0x1056140 OpenaiForEvaluateResponse(88B) 替代 0xfc75a0 OpenaiNotStreamErrorResponse(32B)。
6. AbortWithStatusJSON 首参=常量 0xc8(200) 替代核心返回 httpCode——httpCode 返回值被忽略。
7. 多一个 NOP/寄存器选择差异（RCX→RDX 写屏障槽），语义等价。

## 骨架对比
归一化口径同族（助记符+形态；跳转按相对位移；CALL 按被调者）。与 10 个标准 func1 骨架差异=上述 7 块身份/契约差异；共享 callee 8 个（较标准少 FormatInt、多 duffzero），codeText/MIMEHeader/信封装配序一致。

## 跨批依赖（显式记录，AGENTS §8）
核心 `(*middleware).checkParamForEvaluate` = FUNC-0xe63400（middle_param_validate.go:438，pclntab 槽位 4192B，F01_DISCOVERED）——评估接口的字段/范围校验与错误码值域在核心内，留后续批次。errCode 为 `app/internal/web/code` 错误码。

## 未决问题（置信声明）
1. "HTTP 200 + Status:failed" 是否为 Evaluate API 全局响应契约（需 P08 响应映射/其他 Evaluate 链函数互证）。
2. `checkParamForEvaluate` 内部语义（核心域）。

## 证据分级
E1 类型/字段（OpenaiForEvaluateResponse 5 字段表运行时解码；"failed" 串实证）；E2 asm/伪代码逐坐标（反编译输出含常量 200 与 errCode 门控直接互证）；E3 DB 调用边（核心直呼 rel32 自证 + 0 直接边）；E5 三方一致。
