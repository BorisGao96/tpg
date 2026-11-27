// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::func1
// function_id: FUNC-0xe49280
# FUNC-0xe49280 — `middleware.(*middleware).FreqLimitForImages.func1`（图片通用端点限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包：RAX=c.itab，RBX=c.data，RDX=closure.ctx；m=[ctx+0x8]） |
| 源位 | middle_freq_limit.go:446（DWARF） |
| 指令数 | 379（entry 0xe49280，body_end(excl) 0xe49aa5，body 2085B；master pclntab 槽位 2112B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | wrapper FUNC-0xe49200（闭包指针数据装配，DB 无直接边）；调用目标 checkApikeyLimitForImages（FUNC-0xe49ac0 @0xe498a2 直呼，B5 契约 (m,c,Model,Samples) 落地） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func(c core.Context) {
    req := c.Request()                                            // slot37 @+0x140（0xe492c3/0xe492eb/0xe49340 三次）
    var bodyBytes []byte
    if req.Body != nil {                                          // 0xe492c5 `CMP [RAX+0x40],0`（http.Request.Body 字段）
        bodyBytes, _ = io.ReadAll(io.Reader(req.Body))             // convI2I 0x40fe80（0xfa5aa0=io.Reader）+0x481b20 ReadAll
    }
    req = c.Request()                                             // 0xe49340
    buf := bytes.NewBuffer(bodyBytes)                              // newobject([]byte 头 0x100a7e0)→bytes.Buffer 填充
    if _, ok := io.WriterTo 断言(buf); ok {                        // 0xe493ac assertI2I2（0xfa5fa0=io.WriterTo）
        req.Body = io.NopCloserWriterTo(buf)                       // itab 0x1afb398/装箱型 0x1009ee0 @0xe493b6-0xe493f2
    } else {
        req.Body = io.NopCloser(buf)                               // itab 0x1afb3c0/装箱型 0xffca80 @0xe493fb-0xe49437
    }                                                             // →[req+0x40]/[req+0x48]（0xe49446/0xe49463 写屏障）
    reply := &images_service_entity.ImagesText2ImgParam{}         // 0xe49467 newobject 0x10aa2c0（15 字段已解码）
    if err := c.ShouldBindJSON(reply); err != nil {               // slot50 @+0x1a8（0xe494a0；型 0xf15f60）
        log.Error(c, err.Error(), c.Mid())                          // 0xe494b2 err.Error（err itab fun@+0x18）；0xe494d8 Mid（slot27 @+0xf0）；
                                                                    // 0xe49599 log.Error（0xd1bea0，[2]interface{}）
        h := c.ResponseWriter().Header()                            // slot42 ResponseWriter @+0x168（0xe495b5）→RW slot2 Header @+0x28（0xe495c0）
        h[textproto.CanonicalMIMEHeaderKey("Content-Type")] =       // 0xe495d7（12B@0x10f9b9d；0x741300）
            []string{"application/json; charset=utf-8"}            // 31B@0x111230e；0xe4962b mapassign_faststr（[1]string）
        c.AbortWithStatusJSON(400, OpenaiNotStreamErrorResponse{    // slot2 @+0x28（0xe49745；0x190=400；型 0xfc75a0）
            Error: {Code: strconv.FormatInt(1001, 10),             // 0xe49677（0x3e9=1001；0x48d160）
                     Msg: codeText[1001] + ":" + "请检查参数类型和必传参数"},   // mapaccess1_fast64（0x2262398）+concatstring3
        })                                                         // （":"1B@0x1aedc30、24B@0x11199dc）
        return
    }
    req = c.Request()                                             // 0xe49767（第三次）
    req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))             // 0xe49771-0xe49873（同 WriterTo 分支形态重回填）
    httpCode, errCode, reason := m.checkApikeyLimitForImages(c, reply.Model, reply.Samples)
                                                                    // 0xe498a2（RDI=[reply+0x0] Model.ptr/RSI=len/R8=[reply+0x60] Samples *int）
    if httpCode == 200 { return }                                 // 0xe498a7 `CMP RAX,0xc8`/JZ 0xe49a7c（放行）
    h := c.ResponseWriter().Header()                                // 0xe498d2-0xe498ea（同上）
    h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{   // 0xe49a71
        Error: {Code: strconv.FormatInt(errCode, 10),              // 0xe4999f（errCode=[RSP+0x58]）
                 Msg: codeText[errCode] + ":" + reason},           // reason=[RSP+0xa0]/[RSP+0x48]（核心返回 RCX/RDI）
    })
}
```
- ImagesText2ImgParam（0x10aa2c0 运行时解码 15 字段）：Model/Style/Prompt/NegativePrompt/InitImage(5×string @0x0-0x40)/
  Width/Height/Samples/NumInferenceSteps/Seed(5×*int @0x50-0x70)/GuidanceScale(*f64)/SafetyChecker/EnhancePrompt(2×*bool)/
  Strength(*f64)/MMApiBaseParam(@0x98)。
- OpenaiNotStreamErrorResponse（0xfc75a0）：单字段 Error（openai_model_entity.OpenaiNotStreamError，{Code string; Msg string}）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| body 读取 | 0xe492c5 Body nil 判；0xe492fd convI2I+0xe49311 ReadAll（0x481b20）；错误返回忽略 |
| NopCloser 双分支 | 0xe493ac assertI2I2（WriterTo）JZ→0xe493fb；itab 0x1afb398/0x1afb3c0→[req+0x40]/[+0x48] |
| 绑定 | 0xe4947b `MOV RDX,[m+…]`—c.itab+0x1a8；0xe4948a 型 0xf15f60；0xe494a2 TEST RAX/JZ 0xe49750（err==nil 跳成功路径） |
| 绑定错误信封 | 0xe494b2 err.Error；0xe494d8 Mid；0xe49599 log.Error；0xe49677 FormatInt(0x3e9)；0xe496a0 codeText[1001]；0xe496f6 concatstring3；0xe49745 AbortWithStatusJSON(0x190) |
| 限流调用 | 0xe4987d `MOV RDI,[reply]`/`RSI=[reply+8]`/`R8=[reply+0x60]`；0xe498a2 `CALL 0xe49ac0`（RAX=m/RBX=c.itab/RCX=c.data） |
| 放行 | 0xe498a7 `CMP RAX,0xc8`+0xe498ad JZ 0xe49a7c |
| 超限信封 | 0xe4999f FormatInt(errCode)；0xe499cc codeText[errCode]；0xe49a22 concatstring3；0xe49a71 AbortWithStatusJSON |

## 未决问题（置信声明）
1. Context 槽位名（slot2 AbortWithStatusJSON/slot27 Mid/slot37 Request/slot42 ResponseWriter/slot43 Set/slot50 ShouldBindJSON）出自登记解码表 ART-P06-094（置信 A）；RW slot2 Header 同表（置信 A）。
2. http.Request.Body 偏移 +0x40/+0x48 与 URL +0x10 为 net/http 结构布局（伪代码互证，置信 A）。
3. 同族 func1（e48740/e4bbc0）与本函数骨架一致、差异逐条列于各自报告（置信 A，asm 逐行核对）。

## 证据分级
E1 运行时类型（ImagesText2ImgParam/OpenaiNotStreamErrorResponse/io itab/闭包型）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
