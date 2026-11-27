// analysis.md — P06-B10 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe7fbe0 — `middleware.(*middleware).ParamValidateForListAssistants.func1`（参数校验请求期闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func1(gin-core.Context c)`；闭包型 0xfd86e0 = `struct {F uintptr; X0 *middleware.middleware}`，捕获 `m *middleware`；ABI 同族（RAX=c itab, RBX=c data, RDX=funcval） |
| 源位 | middle_param_validate.go:3530（DWARF） |
| 指令数 | 109（entry 0xe7fbe0，body_end(excl) 0xe7fe05，body 549B；master pclntab 槽位 576B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | wrapper FUNC-0xe7fb60（DB 0 直接边——经 funcval 闭包调用，实证）；本闭包唯一语义依赖 checkParamForListAssistants（0xe7fe20，2176B，跨批依赖） |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架=B2 轻量变体 FUNC-0xe5f120 同构 109 指令）
```go
func(c core.Context) {
    httpCode, errCode, reason := m.checkParamForListAssistants(c)      // 0xe7fc17 CALL 0xe7fe20（rel32 自证 0x204：0xe7fc1c+0x204=0xe7fe20；实参 RAX=m（0xe7fc0a [RDX+0x8] 闭包 ctx 第二字）,RBX/RCX=c 接口对）
    if httpCode == 200 { return }                     // 0xe7fc20 `CMP RAX,0xc8` + 0xe7fc26 JZ 0xe7fdda（放行）
    h := c.ResponseWriter().Header()                  // fun[42]=ResponseWriter @itab+0x168 0xe7fc48；RW fun[2]=Header @+0x28 0xe7fc59/0xe7fc60
    key := textproto.CanonicalMIMEHeaderKey("Content-Type")        // 12B @0x10f9b9d；CALL 0x741300 0xe7fc74
    val := []string{"application/json; charset=utf-8"}             // newobject([1]string 0xf4d800) 0xe7fc8d；串 31B @0x111230e；len=cap=1
    h[key] = val                                      // mapassign_faststr(textproto.MIMEHeader 0x1038960) 0xe7fcc2；writeBarrier 门 0xe7fcd7/0xe7fce9
    codeStr := strconv.FormatInt(int64(errCode), 10)  // 0x48d160 0xe7fd0a（base 10）
    text := code.codeText[errCode]                    // 全局 code.codeText @0x2262398 0xe7fd19；mapaccess1_fast64(map[int]string 0xf8f2c0) 0xe7fd2f
    msg := text + ":" + reason                        // concatstring3(nil, ·, ":" 1B @0x1aedc30, reason) 0xe7fd80
    errRes := openai_model_entity.OpenaiNotStreamErrorResponse{Error: {Code: codeStr, Message: msg}}   // 32B 栈对象 @RSP+0x88（0xe7fd3b/0xe7fd42 零化；0xe7fd4d-0xe7fd8d 填 Code/Message）
    c.AbortWithStatusJSON(httpCode, errRes)           // fun[2] @itab+0x28 0xe7fdb1；convT(0xfc75a0,&errRes) 0xe7fda4；CALL RDX 0xe7fdcf；接口对 (RCX=0xfc75a0, RDI=convT 结果)
}
```
### 请求 schema（E1，运行时类型元数据解码；绑定发生在核心，本闭包不触参数）
绑定证据（核心 0xe7fe20，DB v1.2 指令流）：fun[52] ShouldBindQuery (itab+0x1b8) 加载 @0xe80001；参数实体 newobject（0xe7fe20 内 LEA rip→0x1042860 → newobject @0x412380）：
**entity.ListAssistantsParam**（0x1042860，Struct 56B，ptrdata=0x30）：
| 偏移 | 字段 | 类型 | tag |
|---|---|---|---|
| +0x00 | Limit | int | `form:"limit" json:"limit"` |
| +0x08 | Order | string | `form:"order" json:"order"` |
| +0x18 | After | string | `form:"after" json:"after"` |
| +0x28 | Before | string | `form:"before" json:"before"` |
- 类型列判定口径（P06-B10 复审 P1-1 整改）：逐字段以字段 rtype 的 **kind/size 为准**（kind=Pointer→真指针；kind=string/int/float64/bool→值类型；kind=Struct→值内嵌），不采信名串 blob 的前导 '*' 伪影（ExtraStar 型 blob 含 '*T' 字面，如 0xf3a4c0 blob='*string' 而 kind=string/size=16=值）；ptrdata 互锁：本结构 ptrdata=0x30，最后指针字段边界与上表逐字段核对一致；CreateRunParam.Instructions 另有复审 DWARF 交叉证据（*string@0x20）。
- 校验规则声明：tag 层规则（binding:"required"/form 标签）随类型元数据解码；运行时实际执行的校验分支（含默认值回填、字段级规则）在 checkParamForListAssistants（跨批依赖）内部，本批不落结论。分页参数族（limit/order/after/before）经 fun[52] ShouldBindQuery 绑定查询串——闭包侧无任何参数解引用，List* 校验薄如预期，如实声明。

## 信封类型（E1 解码，asm 布局互锁）
`openai_model_entity.OpenaiNotStreamErrorResponse`（0xfc75a0，Struct 32B）= { Error OpenaiNotStreamError `json:"error"` }（**值字段，非指针**——E2 栈对象 32B=Error 值 32B 互锁）；`OpenaiNotStreamError`（0xfee4c0，32B）= { Code string `json:"code"` @0x00；Message string `json:"message"` @0x10 }。

## 骨架归一化对比（组内 10 func1 + B2 参照）
- 组内 10 个 func1 逐指令同构：109 指令流完全一致；25 个解析目标中恰 6 处差异，全部为身份操作数——5 处入口相对控制流（JBE 0xe7fde3=E+0x203、JZ=E+0x1fa、JNZ=E+0x109、JMP=E+0x11d、morestack 回跳=entry）+ 1 处 checker CALL 目标（0xe7fe20，本对身份）。
- 与 B2 轻量变体参照 FUNC-0xe5f120（ParamValidateForNoFilter.func1，109 指令）逐指令同构：全部常量/类型/运行时 callee 解析目标集合相同（0x10f9b9d/0x741300/0xf4d800/0x412380/0x111230e/0x1038960/0x417e60/0x22995e0/0x48d160/0x2262398/0xf8f2c0/0x416540/0x1aedc30/0x459520/0xfc75a0/0x40fac0），差异同上（checker=0xe60be0 为彼身份）。
- 与 B2 全链版 FUNC-0xe5ed00（166 指令）差异：无耗时打点、无 NewLogger 0xd1b960、无 getCompletionTraceLogData 0xe592a0、无 c.Set（asm 零命中，同 B2 结论口径）。

## 跨批依赖（显式记录，AGENTS §8；核心状态 F01_DISCOVERED/R00_NOT_STARTED，未入任何 B10 组）
`(*middleware).checkParamForListAssistants`（FUNC-0xe7fe20, 0xe7fe20, pclntab 2176B, middle_param_validate.go）——本批初始钉扎（DB v1.2 指令流）：绑定方法 fun[52] ShouldBindQuery (itab+0x1b8)；参数类型 entity.ListAssistantsParam（LEA rip→0x1042860）。核心内部校验逻辑（默认值、字段规则、上下游 service 调用）留后续核心子批（同 B2→B3 模式）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| checker 调用 | 0xe7fc17 `CALL 0xe7fe20`（bytes e804020000，rel32 自证 0xe7fc1c+0x204=0xe7fe20 ✓；与 DB 边一致） |
| 放行 | 0xe7fc20 `CMP RAX,0xc8`；0xe7fc26 `JZ 0xe7fdda` |
| Content-Type 头 | 0xe7fc6d LEA 0x10f9b9d(12B)；0xe7fc74 CALL 0x741300；0xe7fc9f LEA 0x111230e(31B)；0xe7fcc2 CALL 0x417e60 |
| codeText/信封 | 0xe7fd19 全局 0x2262398；0xe7fd2f CALL 0x416540；0xe7fd80 CALL 0x459520；0xe7fda4 CALL 0x40fac0；0xe7fdcf CALL RDX(fun[2]) |

## 未决问题（置信声明）
1. `checkParamForListAssistants` 内部校验/权限逻辑（默认值回填、ref_prom/apikey 判定细节、service 调用）→ 核心子批（本批仅钉扎绑定方法+参数类型+信封契约）。
2. 各端点 URL（MOD-010/P08）；code.codeText 文案表（MOD-012）。


## 证据分级
E1 类型/全局（参数实体 0x1042860、信封 0xfc75a0、codeText 0x2262398 symtab 实证）；E2 asm/伪代码逐坐标；E3 DB 调用边（wrapper→funcval 0 直接边；func1→checker 直呼 1 边）；接口槽位 fun[2]/fun[27]/fun[37]/fun[42]/fun[50]/fun[52] 均引自 ART-P06-094（analysis/metadata/gin_core_interface_methods.json）；E5 三方一致（asm+伪代码+DB+类型元数据互锁）。
