// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::func1
// function_id: FUNC-0xe52f40
# FUNC-0xe52f40 — `middleware.(*middleware).FreqLimitForProxy.func1`（代理端点限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 e49280） |
| 源位 | middle_freq_limit.go:1132（DWARF） |
| 指令数 | 129（entry 0xe52f40，body_end(excl) 0xe53214，body 724B；master pclntab 槽位 736B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | wrapper FUNC-0xe52ec0；调用目标 checkApikeyLimitForProxies（FUNC-0xe53320 @0xe52fea 直呼，DB 边 1 条）与 func1.1（FUNC-0xe53220，defer 间接，DB 边 1 条） |

## 语义（伪源码重建；反编译可用，三方一致 E5；与图片 func1 差异=无 body/绑定，多 open-coded defer）
```go
func(c core.Context) {
    t := time.Now()                                                 // 0xe52f82 `CALL 0x4d8300`（time.Now，3 词返回）
    defer func() {                                                  // func1.1=FUNC-0xe53220；闭包 {fn=0xe53220, t}：
        prom.LatencyLog(time.Since(t), "FreqLimit", "moderations_api")   // 0xe52f99 `LEA RDX,[0xe53220]`+
    }(t)                                                                // [RSP+0xb8]=fn/[RSP+0xc0..0xd0]=t（3 词捕获）；
                                                                         // 0xe52fc8 [RSP+0xd8]=&closure；0xe52fd0 [RSP+0x3f]=1（defer 旗标）
    if code, errCode, reason := m.checkApikeyLimitForProxies(c); code != 200 {
                                                                    // 0xe52fd5-0xe52fea（RAX=m/RBX=c.itab/RCX=c.data）；
                                                                    // 0xe52fef `CMP RAX,0xc8`/JZ 0xe531cd（200→运行 defer 后返回）
        h := c.ResponseWriter().Header()                             // 0xe53017-0xe5302f（slot42→RW Header 同族）
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
        c.AbortWithStatusJSON(code, OpenaiNotStreamErrorResponse{    // 0xe531b0（code=[RSP+0x50]）
            Error: {Code: strconv.FormatInt(errCode, 10),           // 0xe530e7（errCode=[RSP+0x58]）
                     Msg: codeText[errCode] + ":" + reason},         // 0xe53111 codeText；0xe53161 concatstring3
        })
    }
    // 两出口均执行 defer：0xe531b2-0xe531c2（超限）/0xe531cd-0xe531dd（放行）；[RSP+0x3f] 旗标清零
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| time.Now | 0xe52f82 `CALL 0x4d8300`（符号解析实证） |
| defer 闭包装配 | 0xe52f99 `LEA RDX,[0xe53220]`→[RSP+0xb8]；t 捕获 [RSP+0xc0]/[+0xc8]/[+0xd0]；0xe52fc8 &[RSP+0xb8]→[RSP+0xd8]；0xe52f74/0xe52fd0/0xe531b2/0xe531cd [RSP+0x3f] 旗标 |
| 限流调用 | 0xe52fd5-0xe52fea 参数装填；0xe52fea `CALL 0xe53320`；0xe52fef `CMP RAX,0xc8` |
| 双出口 defer | 0xe531b7/0xe531d2 `MOV RDX,[RSP+0xd8]`→`CALL [RDX]`/`CALL [RDX]` |
| 超限信封 | 0xe530e7 FormatInt；0xe53111 codeText[errCode]；0xe53161 concatstring3；0xe531b0 AbortWithStatusJSON |

## 未决问题（置信声明）
1. open-coded defer（[RSP+0x3f] 旗标+两出口内联调用）为 Go 1.14+ 标准形态（置信 A）；defer 在两出口均执行（超限信封后与放行返回前）。
2. LatencyLog 第三参字面量为 "moderations_api"（15B@0x10fce10）——Proxy 路径打 moderations_api 标签系源码级复用痕迹（如实记录，业务意图未追认，置信 A：串坐标实证）。

## 证据分级
E1 闭包/defer 形态；E2 asm/伪代码逐坐标；E3 DB 调用边（2 条）；E5 三方一致。
