// analysis.md — P06-B10 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe86c40 — `middleware.(*middleware).ParamValidateForProxyModelPermission.func1`（参数校验请求期闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func1(gin-core.Context c)`；闭包型 0xfd86e0 = `struct {F uintptr; X0 *middleware.middleware}`，捕获 `m *middleware`；ABI 同族（RAX=c itab, RBX=c data, RDX=funcval） |
| 源位 | middle_param_validate.go:4102（DWARF） |
| 指令数 | 109（entry 0xe86c40，body_end(excl) 0xe86e65，body 549B；master pclntab 槽位 576B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | wrapper FUNC-0xe86bc0（DB 0 直接边——经 funcval 闭包调用，实证）；本闭包唯一语义依赖 checkProxyModelPermission（0xe86e80，1152B，跨批依赖） |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架=B2 轻量变体 FUNC-0xe5f120 同构 109 指令）
```go
func(c core.Context) {
    httpCode, errCode, reason := m.checkProxyModelPermission(c)      // 0xe86c77 CALL 0xe86e80（rel32 自证 0x204：0xe86c7c+0x204=0xe86e80；实参 RAX=m（0xe86c6a [RDX+0x8] 闭包 ctx 第二字）,RBX/RCX=c 接口对）
    if httpCode == 200 { return }                     // 0xe86c80 `CMP RAX,0xc8` + 0xe86c86 JZ 0xe86e3a（放行）
    h := c.ResponseWriter().Header()                  // fun[42]=ResponseWriter @itab+0x168 0xe86ca8；RW fun[2]=Header @+0x28 0xe86cb9/0xe86cc0
    key := textproto.CanonicalMIMEHeaderKey("Content-Type")        // 12B @0x10f9b9d；CALL 0x741300 0xe86cd4
    val := []string{"application/json; charset=utf-8"}             // newobject([1]string 0xf4d800) 0xe86ced；串 31B @0x111230e；len=cap=1
    h[key] = val                                      // mapassign_faststr(textproto.MIMEHeader 0x1038960) 0xe86d22；writeBarrier 门 0xe86d37/0xe86d49
    codeStr := strconv.FormatInt(int64(errCode), 10)  // 0x48d160 0xe86d6a（base 10）
    text := code.codeText[errCode]                    // 全局 code.codeText @0x2262398 0xe86d79；mapaccess1_fast64(map[int]string 0xf8f2c0) 0xe86d8f
    msg := text + ":" + reason                        // concatstring3(nil, ·, ":" 1B @0x1aedc30, reason) 0xe86de0
    errRes := openai_model_entity.OpenaiNotStreamErrorResponse{Error: {Code: codeStr, Message: msg}}   // 32B 栈对象 @RSP+0x88（0xe86d9b/0xe86da2 零化；0xe86dad-0xe86ded 填 Code/Message）
    c.AbortWithStatusJSON(httpCode, errRes)           // fun[2] @itab+0x28 0xe86e11；convT(0xfc75a0,&errRes) 0xe86e04；CALL RDX 0xe86e2f；接口对 (RCX=0xfc75a0, RDI=convT 结果)
}
```
### 请求 schema（E1/E2，核心内读请求属性；无请求体绑定）
checkProxyModelPermission 不 newobject 参数结构（DB v1.2 全函数 217 指令核对：仅 [1]string 0xf4d800 @0xe86f85 与 [2]interface{} 0xf4c320 @0xe87217 两处分配）：
- 0xe86c77 CALL checkProxyModelPermission；核心 0xe86e80：0xe86c77 前的实参仍为 (RAX=m, RBX=c.itab, RCX=c.data)。
- 核心 fun[37] Request @itab+0x140 @0xe86ec0 → net/url.(*URL).Query 0x58f400 @0xe86f20 → Values.Get("ref_prom" 8B @0x10f5677) 0x58dc00 @0xe86f31；
  空则回退 CanonicalMIMEHeaderKey("Ref-Prom" 8B @0x10f567f) 0x741300 @0xe86f70，并把解析值 mapassign_faststr 写回 req.Header（textproto.MIMEHeader 型 0x1038960 @0xe86fe3，[RAX+8]/[RAX+0x10]=1）。
- 权限判定：intid.ApiKeyString 0xd1ab20 @0xe87069；code.codeText 查表 @0xe8716b；memequal @0xe871d6。
- 钉扎到的返回常量：0xe8717e `MOV EAX,0x1f4`（500，reason=codeText 文本）；0xe872a7 `MOV EAX,0x190`（400）+0xe872ac `MOV EBX,0x3e9`（1001）+0xe872b1 `LEA`("请求模型未授权" 21B @0x1104a95，`MOV EDI,0x15`)；log.Error 0xd1bea0 @0xe872a2。
- B6 代理链对照（精确化，P3 整改）：FreqLimit 层 checkApikeyLimitForProxies（FUNC-0xe53320，middle_freq_limit.go:1156，51 指令）取值序=查询串 ref_prom 先（0xe53351-0xe53360 `url.Values.Get`），空则回退 `c.GetHeader("Ref-Prom")`（slot14 @+0x88，0xe5336f-0xe53387），命中后 `c.Set("model",…)`（slot43 @0xe533bd）透传；本核心 0xe86e80（217 指令）取值序**相反**——先 `req.Header.Get("Ref-Prom")`+`strings.TrimSpace`（0x73ebc0 @0xe86ee0 / 0x514780 @0xe86ef5，非空即取 @0xe86eff-0xe86f0f JMP 0xe87040），查询串 ref_prom 为回退（0xe86f25-0xe86f31 `Values.Get`），解析值经 `CanonicalMIMEHeaderKey`+`mapassign_faststr` 写回 req.Header（0xe86f70/0xe86fea）。两函数**无逐字节同构关系**（51 vs 217 指令，取值优先序镜像、写入目标不同：c.Set vs req.Header）；仅共享常量（"ref_prom"/"Ref-Prom" @0x10f5677/0x10f567f）与 URL/头访问 API（0x58f400/0x58dc00）。核心内部完整控制流归核心批次。

## 信封类型（E1 解码，asm 布局互锁）
`openai_model_entity.OpenaiNotStreamErrorResponse`（0xfc75a0，Struct 32B）= { Error OpenaiNotStreamError `json:"error"` }（**值字段，非指针**——E2 栈对象 32B=Error 值 32B 互锁）；`OpenaiNotStreamError`（0xfee4c0，32B）= { Code string `json:"code"` @0x00；Message string `json:"message"` @0x10 }。

## 骨架归一化对比（组内 10 func1 + B2 参照）
- 组内 10 个 func1 逐指令同构：109 指令流完全一致；25 个解析目标中恰 6 处差异，全部为身份操作数——5 处入口相对控制流（JBE 0xe86e43=E+0x203、JZ=E+0x1fa、JNZ=E+0x109、JMP=E+0x11d、morestack 回跳=entry）+ 1 处 checker CALL 目标（0xe86e80，本对身份）。
- 与 B2 轻量变体参照 FUNC-0xe5f120（ParamValidateForNoFilter.func1，109 指令）逐指令同构：全部常量/类型/运行时 callee 解析目标集合相同（0x10f9b9d/0x741300/0xf4d800/0x412380/0x111230e/0x1038960/0x417e60/0x22995e0/0x48d160/0x2262398/0xf8f2c0/0x416540/0x1aedc30/0x459520/0xfc75a0/0x40fac0），差异同上（checker=0xe60be0 为彼身份）。
- 与 B2 全链版 FUNC-0xe5ed00（166 指令）差异：无耗时打点、无 NewLogger 0xd1b960、无 getCompletionTraceLogData 0xe592a0、无 c.Set（asm 零命中，同 B2 结论口径）。

## 跨批依赖（显式记录，AGENTS §8；核心状态 F01_DISCOVERED/R00_NOT_STARTED，未入任何 B10 组）
`(*middleware).checkProxyModelPermission`（FUNC-0xe86e80, 0xe86e80, pclntab 1152B, middle_param_validate.go）——本批初始钉扎（DB v1.2 指令流）：绑定方法 无（核心不绑定请求体参数；fun[37] Request 读请求属性）；参数类型 无参数结构（fun[37] Request 读请求属性）。核心内部校验逻辑（默认值、字段规则、上下游 service 调用）留后续核心子批（同 B2→B3 模式）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| checker 调用 | 0xe86c77 `CALL 0xe86e80`（bytes e804020000，rel32 自证 0xe86c7c+0x204=0xe86e80 ✓；与 DB 边一致） |
| 放行 | 0xe86c80 `CMP RAX,0xc8`；0xe86c86 `JZ 0xe86e3a` |
| Content-Type 头 | 0xe86ccd LEA 0x10f9b9d(12B)；0xe86cd4 CALL 0x741300；0xe86cff LEA 0x111230e(31B)；0xe86d22 CALL 0x417e60 |
| codeText/信封 | 0xe86d79 全局 0x2262398；0xe86d8f CALL 0x416540；0xe86de0 CALL 0x459520；0xe86e04 CALL 0x40fac0；0xe86e2f CALL RDX(fun[2]) |

## 未决问题（置信声明）
1. `checkProxyModelPermission` 内部校验/权限逻辑（默认值回填、ref_prom/apikey 判定细节、service 调用）→ 核心子批（本批仅钉扎绑定方法+参数类型+信封契约）。
2. 各端点 URL（MOD-010/P08）；code.codeText 文案表（MOD-012）。
3. checkProxyModelPermission 的 (500,errCode,codeText 文本) 与 (400,1001,"请求模型未授权") 两条返回路径的触发条件需核心批全控制流核实（本批只钉扎返回常量坐标）。

## 证据分级
E1 类型/全局（核心无参数实体（[1]string 0xf4d800/[2]interface{} 0xf4c320 分配坐标见上）、信封 0xfc75a0、codeText 0x2262398 symtab 实证）；E2 asm/伪代码逐坐标；E3 DB 调用边（wrapper→funcval 0 直接边；func1→checker 直呼 1 边）；接口槽位 fun[2]/fun[27]/fun[37]/fun[42]/fun[50]/fun[52] 均引自 ART-P06-094（analysis/metadata/gin_core_interface_methods.json）；E5 三方一致（asm+伪代码+DB+类型元数据互锁）。
