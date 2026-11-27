// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::func1
// function_id: FUNC-0xe54560
# FUNC-0xe54560 — `middleware.(*middleware).FreqLimitForImagesChangeBg.func1`（图片限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包型 0xfd86e0 = `struct {F uintptr; X0 *middleware.middleware}`，同 B6/B8 族） |
| 源位 | middle_freq_limit.go:1264（DWARF） |
| 指令数 | 384（entry 0xe54560，body_end(excl) 0xe54dab，body 2123B；master pclntab 槽位 2144B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | wrapper FUNC-0xe544e0（DB 0 直接边入本函数——经 funcval 闭包调用，实证）；核心 checkApikeyLimitForImagesV2（FUNC-0xe58580，middle_freq_limit_v2.go:74） @0xe54ba0 直呼 |

## 语义（伪源码重建；反编译可用，三方一致 E5；骨架与 B8 384 指令型 func1 归一化逐指令零差异、与 B8 AdsPicture(389) 差异恰为 samples 覆盖块 5 指令缺省——关键坐标逐函数钉扎如下）
```go
func(c core.Context) {
    req := c.Request(); var bodyBytes []byte                       // fun[37]=Request @+0x140（ART-P06-094）
    if req.Body != nil { bodyBytes, _ = io.ReadAll(io.Reader(req.Body)) }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))   // WriterTo 双分支同构
    reply := &images_service_entity.ImagesChangeBgParam{}                          // newobject 0x1097a20 @0xe54747→CALL @0xe5474e（11 字段已解码）
    if err := c.ShouldBindJSON(reply); err != nil {               // fun[50]=ShouldBindJSON @+0x1a8：MOV RDX,[RCX+0x1a8] @0xe54763；型 0xf15b60 @0xe5476a；CALL RDX @0xe54780;TEST @0xe54782;JZ @0xe54785→0xe54a44
        log.Error(c, err.Error(), c.Mid())                          // err.Error() itab+0x18 间接；fun[27]=Mid @+0xf0；CALL log.Error @0xe54880
        h := c.ResponseWriter().Header()                            // fun[42]=ResponseWriter @+0x168；RW itab fun[2]=Header @+0x28
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{Error:{FormatInt(1001), codeText[1001]+":"+「请检查参数类型和必传参数」}})   // FormatInt MOV EAX,0x3e9 @0xe54962→CALL @0xe5496c；MOV EBX,0x190 @0xe54a1f→CALL RDX(fun[2]) @0xe54a39
        return
    }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))
    samples := 1                                                    // @0xe54b6b `MOV qword [RSP+0x60],0x1`（栈局部；类型无 Samples 字段——11 字段全解码核对，无条件覆盖块）
    httpCode, errCode, reason := m.checkApikeyLimitForImagesV2(c, *reply.Model, &samples)
// 0xe54b74 RDX=[RSP+0x100]（reply）/0xe54b7c RDI=[RDX]/0xe54b7f RSI=[RDX+0x8]（Model 串 @0x0）/0xe54b83 RAX=[RSP+0xb0]（m，prologue 自闭包 ctx [RDX+0x8] 捕获）/0xe54b8b RBX/0xe54b93 RCX（c 两字）/0xe54b9b LEA R8,[RSP+0x60]（&samples）；CALL 0xe58580 @0xe54ba0（rel32 自证 +0x39db (bytes e8 db390000)）
    if httpCode == 200 { return }                                 // @0xe54ba5 `CMP RAX,0xc8`+@0xe54bab JZ 0xe54d84
    h := c.ResponseWriter().Header(); h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason}})
}
```
- ImagesChangeBgParam（0x1097a20 运行时解码 11 字段，size 0x98，tflagExtraStar 名称基址 0xeab000 自证于 0x1073fa0 已知型）：Model(@0x0)/InitImage(@0x10)/InitMask(@0x20)（3×string）/ImageFormat(@0x30 *string)/Size(@0x38 *int)/BgKeyword(@0x40 *string)/SafetyChecker(@0x48 *bool)/SafetyCheckScene(@0x50 *string)/SrcS3(@0x58 *string)/SrcS3OriginalName(@0x60 *string)/MMApiBaseParam(@0x68)。
- 无默认值块/Marshal 回填（与 B6/B8 同族对照，asm 缺省核对）。
- 限流核心为 **V2**（B5 已落档 FUNC-0xe58580：SlidingWindowLimiter 60s/10000 + Lua 脚本 509B@0x113f8d2、类型自愈、超限返 429/1005「api-key请求图片数超出分钟限制」）；核心内部 prometheus 打点、c.Set 模型写入等属核心函数行为（B5 报告），本闭包 39 条直接调用边全量核对无 prom/Set 调用。
- 闭包 ctx 布局实证：func1 prologue `MOV RDX,[RDX+0x8]`→[RSP+0xb0]=m（funcval {F,X0 *middleware} 第二字），核心调用 RAX 复用之——与闭包型 0xfd86e0 字段序一致。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 型 0xf15b60 @0xe5476a；参数对象 newobject 0x1097a20 @0xe54747→@0xe5474e |
| samples 计额 | @0xe54b6b `MOV qword [RSP+0x60],0x1`（常量初始化；类型无 Samples 字段——恒 &1，逐指令核实：default→LEA R8 间仅 reply.Model 两字读取与寄存器装载） |
| 限流调用 | 0xe54b74 RDX=[RSP+0x100]/0xe54b7c RDI=[RDX]/0xe54b7f RSI=[+0x8]（Model）/0xe54b9b LEA R8,[RSP+0x60]（&samples）；CALL 0xe58580 @0xe54ba0（rel32 +0x39db (bytes e8 db390000)→目标自证通过，与 DB 边一致） |
| 放行 | @0xe54ba5 `CMP RAX,0xc8`+@0xe54bab JZ 0xe54d84 |
| 400 错误路径 | @0xe54785 JZ 0xe54a44（绑定失败）；log.Error @0xe54880；400 @0xe54a1f→@0xe54a39 |

## 未决问题（置信声明）
1. samples 计额恒为栈局部 &1（@0xe54b6b 常量初始化；ImagesChangeBgParam 11 字段全解码无 Samples 字段；default→CALL 区间无 reply 字段解引用——逐指令核实，与 B8 AdsPicture 反例对照成立）。
2. 核心为 V2 checkApikeyLimitForImagesV2（本族 9 对中唯二：ChangeBg/SimpleDraw）——调用点 R8=&1 栈局部为 B5 报告中 V2 第三参 *T「用途未定（置信 B）」的调用侧补证：两调用点均传 *int 栈局部（值恒 1），V2 内部对 *T 的解引用行为仍属 B5 域。

## 证据分级
E1 类型（ImagesChangeBgParam 11 字段运行时解码）；E2 asm/伪代码逐坐标；E3 DB 调用边（核心直呼 + 0 直接边入本函数）；E5 三方一致（asm+伪代码+DB；骨架与 B8 族归一化逐指令零差异）。
