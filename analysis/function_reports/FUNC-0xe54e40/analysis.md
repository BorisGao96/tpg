// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::func1
// function_id: FUNC-0xe54e40
# FUNC-0xe54e40 — `middleware.(*middleware).FreqLimitForImagesColor.func1`（图片限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包型 0xfd86e0 = `struct {F uintptr; X0 *middleware.middleware}`，同 B6/B8 族） |
| 源位 | middle_freq_limit.go:1301（DWARF） |
| 指令数 | 384（entry 0xe54e40，body_end(excl) 0xe5568b，body 2123B；master pclntab 槽位 2144B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | wrapper FUNC-0xe54dc0（DB 0 直接边入本函数——经 funcval 闭包调用，实证）；核心 checkApikeyLimitForImages（FUNC-0xe49ac0，middle_freq_limit.go） @0xe55480 直呼 |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架与 B8 384 指令型 func1 归一化逐指令零差异、与 B8 AdsPicture(389) 差异恰为 samples 覆盖块 5 指令缺省——关键坐标逐函数钉扎如下）
```go
func(c core.Context) {
    req := c.Request(); var bodyBytes []byte                       // fun[37]=Request @+0x140（ART-P06-094）
    if req.Body != nil { bodyBytes, _ = io.ReadAll(io.Reader(req.Body)) }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))   // WriterTo 双分支同构
    reply := &images_service_entity.ImagesColorParam{}                          // newobject 0x1090780 @0xe55027→CALL @0xe5502e（10 字段已解码）
    if err := c.ShouldBindJSON(reply); err != nil {               // fun[50]=ShouldBindJSON @+0x1a8：MOV RDX,[RCX+0x1a8] @0xe55043；型 0xf15ba0 @0xe5504a；CALL RDX @0xe55060;TEST @0xe55062;JZ @0xe55065→0xe55324
        log.Error(c, err.Error(), c.Mid())                          // err.Error() itab+0x18 间接；fun[27]=Mid @+0xf0；CALL log.Error @0xe55160
        h := c.ResponseWriter().Header()                            // fun[42]=ResponseWriter @+0x168；RW itab fun[2]=Header @+0x28
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{Error:{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」}})   // FormatInt MOV EAX,0x3e9 @0xe55242→CALL @0xe5524c；MOV EBX,0x190 @0xe552ff→CALL RDX(fun[2]) @0xe55319
        return
    }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    samples := 1                                                    // @0xe5544b `MOV qword [RSP+0x60],0x1`（栈局部；类型无 Samples 字段——10 字段全解码核对，无条件覆盖块）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, &samples)
// 0xe55454 RDX=[RSP+0x100]（reply）/0xe5545c RDI=[RDX]/0xe5545f RSI=[RDX+0x8]（Model 串 @0x0）/0xe55463 RAX=[RSP+0xb0]（m，prologue 自闭包 ctx [RDX+0x8] 捕获）/0xe5546b RBX/0xe55473 RCX（c 两字）/0xe5547b LEA R8,[RSP+0x60]（&samples）；CALL 0xe49ac0 @0xe55480（rel32 自证 -0xb9c5 (bytes e8 3b46ffff)）
    if httpCode == 200 { return }                                 // @0xe55485 `CMP RAX,0xc8`+@0xe5548b JZ 0xe55664
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason}})
}
```
- ImagesColorParam（0x1090780 运行时解码 10 字段，size 0x88，tflagExtraStar 名称基址 0xeab000 自证于 0x1073fa0 已知型）：Model(@0x0)/InitImage(@0x10)（2×string）/ImageFormat(@0x20 *string)/ColorType(@0x28 *string)/SafetyChecker(@0x30 *bool)/ApplyType(@0x38 *string)/SafetyCheckScene(@0x40 *string)/SrcS3(@0x48 *string)/SrcS3OriginalName(@0x50 *string)/MMApiBaseParam(@0x58)。
- 无默认值块/Marshal 回填（与 B6/B8 同族对照，asm 缺省核对）。
- 限流核心为 V1 checkApikeyLimitForImages（B5 已落档）；核心内部 prometheus 打点、c.Set 模型写入等属核心函数行为（B5 报告），本闭包 39 条直接调用边全量核对无 prom/Set 调用。
- 闭包 ctx 布局实证：func1 prologue `MOV RDX,[RDX+0x8]`→[RSP+0xb0]=m（funcval {F,X0 *middleware} 第二字），核心调用 RAX 复用之——与闭包型 0xfd86e0 字段序一致。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 型 0xf15ba0 @0xe5504a；参数对象 newobject 0x1090780 @0xe55027→@0xe5502e |
| samples 计额 | @0xe5544b `MOV qword [RSP+0x60],0x1`（常量初始化；类型无 Samples 字段——恒 &1，逐指令核实：default→LEA R8 间仅 reply.Model 两字读取与寄存器装载） |
| 限流调用 | 0xe55454 RDX=[RSP+0x100]/0xe5545c RDI=[RDX]/0xe5545f RSI=[+0x8]（Model）/0xe5547b LEA R8,[RSP+0x60]（&samples）；CALL 0xe49ac0 @0xe55480（rel32 -0xb9c5 (bytes e8 3b46ffff)→目标自证通过，与 DB 边一致） |
| 放行 | @0xe55485 `CMP RAX,0xc8`+@0xe5548b JZ 0xe55664 |
| 400 错误路径 | @0xe55065 JZ 0xe55324（绑定失败）；log.Error @0xe55160；400 @0xe552ff→@0xe55319 |

## 未决问题（置信声明）
1. samples 计额恒为栈局部 &1（@0xe5544b 常量初始化；ImagesColorParam 10 字段全解码无 Samples 字段；default→CALL 区间无 reply 字段解引用——逐指令核实，与 B8 AdsPicture 反例对照成立）。
2. 核心为 V1 checkApikeyLimitForImages，签名/返回语义沿用 B5 落档（(m,c,Model,&samples)→(httpCode,errCode,reason)；缓存 Get 返回串长度门控等）。

## 证据分级
E1 类型（ImagesColorParam 10 字段运行时解码）；E2 asm/伪代码逐坐标；E3 DB 调用边（核心直呼 + 0 直接边入本函数）；E5 三方一致（asm+伪代码+DB；骨架与 B8 族归一化逐指令零差异）。
