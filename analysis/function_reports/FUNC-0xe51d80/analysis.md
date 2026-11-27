// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::func1
// function_id: FUNC-0xe51d80
# FUNC-0xe51d80 — `middleware.(*middleware).FreqLimitForImagesSamClickMatting.func1`（图片限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包型 0xfd86e0 = `struct {F uintptr; X0 *middleware.middleware}`，同 B6/B8 族） |
| 源位 | middle_freq_limit.go:1058（DWARF） |
| 指令数 | 384（entry 0xe51d80，body_end(excl) 0xe525cb，body 2123B；master pclntab 槽位 2144B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | wrapper FUNC-0xe51d00（DB 0 直接边入本函数——经 funcval 闭包调用，实证）；核心 checkApikeyLimitForImages（FUNC-0xe49ac0，middle_freq_limit.go） @0xe523c0 直呼 |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架与 B8 384 指令型 func1 归一化逐指令零差异、与 B8 AdsPicture(389) 差异恰为 samples 覆盖块 5 指令缺省——关键坐标逐函数钉扎如下）
```go
func(c core.Context) {
    req := c.Request(); var bodyBytes []byte                       // fun[37]=Request @+0x140（ART-P06-094）
    if req.Body != nil { bodyBytes, _ = io.ReadAll(io.Reader(req.Body)) }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))   // WriterTo 双分支同构
    reply := &images_service_entity.ImagesSamClickMattingParam{}                          // newobject 0x10afe40 @0xe51f67→CALL @0xe51f6e（17 字段已解码）
    if err := c.ShouldBindJSON(reply); err != nil {               // fun[50]=ShouldBindJSON @+0x1a8：MOV RDX,[RCX+0x1a8] @0xe51f83；型 0xf15ea0 @0xe51f8a；CALL RDX @0xe51fa0;TEST @0xe51fa2;JZ @0xe51fa5→0xe52264
        log.Error(c, err.Error(), c.Mid())                          // err.Error() itab+0x18 间接；fun[27]=Mid @+0xf0；CALL log.Error @0xe520a0
        h := c.ResponseWriter().Header()                            // fun[42]=ResponseWriter @+0x168；RW itab fun[2]=Header @+0x28
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{Error:{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」}})   // FormatInt MOV EAX,0x3e9 @0xe52182→CALL @0xe5218c；MOV EBX,0x190 @0xe5223f→CALL RDX(fun[2]) @0xe52259
        return
    }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    samples := 1                                                    // @0xe5238b `MOV qword [RSP+0x60],0x1`（栈局部；类型无 Samples 字段——17 字段全解码核对，无条件覆盖块）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, &samples)
// 0xe52394 RDX=[RSP+0x100]（reply）/0xe5239c RDI=[RDX]/0xe5239f RSI=[RDX+0x8]（Model 串 @0x0）/0xe523a3 RAX=[RSP+0xb0]（m，prologue 自闭包 ctx [RDX+0x8] 捕获）/0xe523ab RBX/0xe523b3 RCX（c 两字）/0xe523bb LEA R8,[RSP+0x60]（&samples）；CALL 0xe49ac0 @0xe523c0（rel32 自证 -0x8905 (bytes e8 fb76ffff)）
    if httpCode == 200 { return }                                 // @0xe523c5 `CMP RAX,0xc8`+@0xe523cb JZ 0xe525a4
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason}})
}
```
- ImagesSamClickMattingParam（0x10afe40 运行时解码 17 字段，size 0x108，tflagExtraStar 名称基址 0xeab000 自证于 0x1073fa0 已知型）：Model(@0x0)/ImgId(@0x10)/SamStep(@0x20)/InitImage(@0x30)（4×string）/ImageFormat(@0x40 *string)/PointCoords(@0x48 [][2]float64)/PointLabels(@0x60 []int)/Boxes(@0x78 []float64)/OrigImSize(@0x90 [2]int)/ClickFinish(@0xa0 bool)/SafetyChecker(@0xa8 *bool)/OutputFormat(@0xb0 *string)/SafetyCheckScene(@0xb8 *string)/MasksIndex(@0xc0 *[]int)/SrcS3(@0xc8 *string)/SrcS3OriginalName(@0xd0 *string)/MMApiBaseParam(@0xd8)。
- 无默认值块/Marshal 回填（与 B6/B8 同族对照，asm 缺省核对）。
- 限流核心为 V1 checkApikeyLimitForImages（B5 已落档）；核心内部 prometheus 打点、c.Set 模型写入等属核心函数行为（B5 报告），本闭包 39 条直接调用边全量核对无 prom/Set 调用。
- 闭包 ctx 布局实证：func1 prologue `MOV RDX,[RDX+0x8]`→[RSP+0xb0]=m（funcval {F,X0 *middleware} 第二字），核心调用 RAX 复用之——与闭包型 0xfd86e0 字段序一致。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 型 0xf15ea0 @0xe51f8a；参数对象 newobject 0x10afe40 @0xe51f67→@0xe51f6e |
| samples 计额 | @0xe5238b `MOV qword [RSP+0x60],0x1`（常量初始化；类型无 Samples 字段——恒 &1，逐指令核实：default→LEA R8 间仅 reply.Model 两字读取与寄存器装载） |
| 限流调用 | 0xe52394 RDX=[RSP+0x100]/0xe5239c RDI=[RDX]/0xe5239f RSI=[+0x8]（Model）/0xe523bb LEA R8,[RSP+0x60]（&samples）；CALL 0xe49ac0 @0xe523c0（rel32 -0x8905 (bytes e8 fb76ffff)→目标自证通过，与 DB 边一致） |
| 放行 | @0xe523c5 `CMP RAX,0xc8`+@0xe523cb JZ 0xe525a4 |
| 400 错误路径 | @0xe51fa5 JZ 0xe52264（绑定失败）；log.Error @0xe520a0；400 @0xe5223f→@0xe52259 |

## 未决问题（置信声明）
1. samples 计额恒为栈局部 &1（@0xe5238b 常量初始化；ImagesSamClickMattingParam 17 字段全解码无 Samples 字段；default→CALL 区间无 reply 字段解引用——逐指令核实，与 B8 AdsPicture 反例对照成立）。
2. 核心为 V1 checkApikeyLimitForImages，签名/返回语义沿用 B5 落档（(m,c,Model,&samples)→(httpCode,errCode,reason)；缓存 Get 返回串长度门控等）。

## 证据分级
E1 类型（ImagesSamClickMattingParam 17 字段运行时解码）；E2 asm/伪代码逐坐标；E3 DB 调用边（核心直呼 + 0 直接边入本函数）；E5 三方一致（asm+伪代码+DB；骨架与 B8 族归一化逐指令零差异）。
