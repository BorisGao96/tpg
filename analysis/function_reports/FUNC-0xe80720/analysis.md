// analysis.md — P06-B10 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe80720 — `middleware.(*middleware).ParamValidateForModifyAssistant.func1`（参数校验请求期闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func1(gin-core.Context c)`；闭包型 0xfd86e0 = `struct {F uintptr; X0 *middleware.middleware}`，捕获 `m *middleware`；ABI 同族（RAX=c itab, RBX=c data, RDX=funcval） |
| 源位 | middle_param_validate.go:3587（DWARF） |
| 指令数 | 109（entry 0xe80720，body_end(excl) 0xe80945，body 549B；master pclntab 槽位 576B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | wrapper FUNC-0xe806a0（DB 0 直接边——经 funcval 闭包调用，实证）；本闭包唯一语义依赖 checkParamForModifyAssistant（0xe80960，2848B，跨批依赖） |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架=B2 轻量变体 FUNC-0xe5f120 同构 109 指令）
```go
func(c core.Context) {
    httpCode, errCode, reason := m.checkParamForModifyAssistant(c)      // 0xe80757 CALL 0xe80960（rel32 自证 0x204：0xe8075c+0x204=0xe80960；实参 RAX=m（0xe8074a [RDX+0x8] 闭包 ctx 第二字）,RBX/RCX=c 接口对）
    if httpCode == 200 { return }                     // 0xe80760 `CMP RAX,0xc8` + 0xe80766 JZ 0xe8091a（放行）
    h := c.ResponseWriter().Header()                  // fun[42]=ResponseWriter @itab+0x168 0xe80788；RW fun[2]=Header @+0x28 0xe80799/0xe807a0
    key := textproto.CanonicalMIMEHeaderKey("Content-Type")        // 12B @0x10f9b9d；CALL 0x741300 0xe807b4
    val := []string{"application/json; charset=utf-8"}             // newobject([1]string 0xf4d800) 0xe807cd；串 31B @0x111230e；len=cap=1
    h[key] = val                                      // mapassign_faststr(textproto.MIMEHeader 0x1038960) 0xe80802；writeBarrier 门 0xe80817/0xe80829
    codeStr := strconv.FormatInt(int64(errCode), 10)  // 0x48d160 0xe8084a（base 10）
    text := code.codeText[errCode]                    // 全局 code.codeText @0x2262398 0xe80859；mapaccess1_fast64(map[int]string 0xf8f2c0) 0xe8086f
    msg := text + ":" + reason                        // concatstring3(nil, ·, ":" 1B @0x1aedc30, reason) 0xe808c0
    errRes := openai_model_entity.OpenaiNotStreamErrorResponse{Error: {Code: codeStr, Message: msg}}   // 32B 栈对象 @RSP+0x88（0xe8087b/0xe80882 零化；0xe8088d-0xe808cd 填 Code/Message）
    c.AbortWithStatusJSON(httpCode, errRes)           // fun[2] @itab+0x28 0xe808f1；convT(0xfc75a0,&errRes) 0xe808e4；CALL RDX 0xe8090f；接口对 (RCX=0xfc75a0, RDI=convT 结果)
}
```
### 请求 schema（E1，运行时类型元数据解码；绑定发生在核心，本闭包不触参数）
绑定证据（核心 0xe80960，DB v1.2 指令流）：fun[50] ShouldBindJSON (itab+0x1a8) 加载 @0xe80b66；参数实体 newobject（0xe80960 内 LEA rip→0x1068720 → newobject @0x412380）：
**entity.ModifyAssistantParam**（0x1068720，Struct 56B，ptrdata=0x38）：
| 偏移 | 字段 | 类型 | tag |
|---|---|---|---|
| +0x00 | Model | string | `json:"model"` |
| +0x10 | Name | *string | `json:"name"` |
| +0x18 | Description | *string | `json:"description"` |
| +0x20 | Instructions | *string | `json:"instructions"` |
| +0x28 | Temperature | *float64 | `json:"temperature"` |
| +0x30 | TopP | *float64 | `json:"top_p"` |
- 类型列判定口径（P06-B10 复审 P1-1 整改）：逐字段以字段 rtype 的 **kind/size 为准**（kind=Pointer→真指针；kind=string/int/float64/bool→值类型；kind=Struct→值内嵌），不采信名串 blob 的前导 '*' 伪影（ExtraStar 型 blob 含 '*T' 字面，如 0xf3a4c0 blob='*string' 而 kind=string/size=16=值）；ptrdata 互锁：本结构 ptrdata=0x38，最后指针字段边界与上表逐字段核对一致；CreateRunParam.Instructions 另有复审 DWARF 交叉证据（*string@0x20）。
- 校验规则声明：tag 层规则（binding:"required"/form 标签）随类型元数据解码；运行时实际执行的校验分支（含默认值回填、字段级规则）在 checkParamForModifyAssistant（跨批依赖）内部，本批不落结论。JSON 体绑定（ShouldBindJSON），闭包侧无任何参数解引用。

## 信封类型（E1 解码，asm 布局互锁）
`openai_model_entity.OpenaiNotStreamErrorResponse`（0xfc75a0，Struct 32B）= { Error OpenaiNotStreamError `json:"error"` }（**值字段，非指针**——E2 栈对象 32B=Error 值 32B 互锁）；`OpenaiNotStreamError`（0xfee4c0，32B）= { Code string `json:"code"` @0x00；Message string `json:"message"` @0x10 }。

## 骨架归一化对比（组内 10 func1 + B2 参照）
- 组内 10 个 func1 逐指令同构：109 指令流完全一致；25 个解析目标中恰 6 处差异，全部为身份操作数——5 处入口相对控制流（JBE 0xe80923=E+0x203、JZ=E+0x1fa、JNZ=E+0x109、JMP=E+0x11d、morestack 回跳=entry）+ 1 处 checker CALL 目标（0xe80960，本对身份）。
- 与 B2 轻量变体参照 FUNC-0xe5f120（ParamValidateForNoFilter.func1，109 指令）逐指令同构：全部常量/类型/运行时 callee 解析目标集合相同（0x10f9b9d/0x741300/0xf4d800/0x412380/0x111230e/0x1038960/0x417e60/0x22995e0/0x48d160/0x2262398/0xf8f2c0/0x416540/0x1aedc30/0x459520/0xfc75a0/0x40fac0），差异同上（checker=0xe60be0 为彼身份）。
- 与 B2 全链版 FUNC-0xe5ed00（166 指令）差异：无耗时打点、无 NewLogger 0xd1b960、无 getCompletionTraceLogData 0xe592a0、无 c.Set（asm 零命中，同 B2 结论口径）。

## 跨批依赖（显式记录，AGENTS §8；核心状态 F01_DISCOVERED/R00_NOT_STARTED，未入任何 B10 组）
`(*middleware).checkParamForModifyAssistant`（FUNC-0xe80960, 0xe80960, pclntab 2848B, middle_param_validate.go）——本批初始钉扎（DB v1.2 指令流）：绑定方法 fun[50] ShouldBindJSON (itab+0x1a8)；参数类型 entity.ModifyAssistantParam（LEA rip→0x1068720）。核心内部校验逻辑（默认值、字段规则、上下游 service 调用）留后续核心子批（同 B2→B3 模式）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| checker 调用 | 0xe80757 `CALL 0xe80960`（bytes e804020000，rel32 自证 0xe8075c+0x204=0xe80960 ✓；与 DB 边一致） |
| 放行 | 0xe80760 `CMP RAX,0xc8`；0xe80766 `JZ 0xe8091a` |
| Content-Type 头 | 0xe807ad LEA 0x10f9b9d(12B)；0xe807b4 CALL 0x741300；0xe807df LEA 0x111230e(31B)；0xe80802 CALL 0x417e60 |
| codeText/信封 | 0xe80859 全局 0x2262398；0xe8086f CALL 0x416540；0xe808c0 CALL 0x459520；0xe808e4 CALL 0x40fac0；0xe8090f CALL RDX(fun[2]) |

## 未决问题（置信声明）
1. `checkParamForModifyAssistant` 内部校验/权限逻辑（默认值回填、ref_prom/apikey 判定细节、service 调用）→ 核心子批（本批仅钉扎绑定方法+参数类型+信封契约）。
2. 各端点 URL（MOD-010/P08）；code.codeText 文案表（MOD-012）。


## 证据分级
E1 类型/全局（参数实体 0x1068720、信封 0xfc75a0、codeText 0x2262398 symtab 实证）；E2 asm/伪代码逐坐标；E3 DB 调用边（wrapper→funcval 0 直接边；func1→checker 直呼 1 边）；接口槽位 fun[2]/fun[27]/fun[37]/fun[42]/fun[50]/fun[52] 均引自 ART-P06-094（analysis/metadata/gin_core_interface_methods.json）；E5 三方一致（asm+伪代码+DB+类型元数据互锁）。
