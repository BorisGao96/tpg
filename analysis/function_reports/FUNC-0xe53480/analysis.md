// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::func1
// function_id: FUNC-0xe53480
# FUNC-0xe53480 — `middleware.(*middleware).FreqLimitForModerations.func1`（内容审核限流闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包布局同 B6） |
| 源位 | middle_freq_limit.go:1168（DWARF） |
| 指令数 | 129（entry 0xe53480，body_end(excl) 0xe53754，body 724B；master pclntab 槽位 736B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | wrapper FUNC-0xe53400；调用目标 checkApikeyLimitForModerations（FUNC-0xe53860 @0xe5352a 直呼）与 func1.1（defer） |

## 语义（伪源码重建；反编译可用，三方一致 E5；形态=Proxy func1（无 body/绑定；open-coded defer 延时打点）——审核核心自带绑定）
```go
func(c core.Context) {
    t := time.Now()                                                  // 同 e52f40（0x4d8300）
    defer func() { prom.LatencyLog(time.Since(t), "FreqLimit", "moderations_api") }()   // func1.1=0xe53760
    if code, errCode, reason := m.checkApikeyLimitForModerations(c); code != 200 {
                                                                    // 0xe5352a `CALL 0xe53860`（RAX=m/RBX=c.itab/RCX=c.data）
        h := c.ResponseWriter().Header()
        h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
        c.AbortWithStatusJSON(code, OpenaiNotStreamErrorResponse{Error:{FormatInt(errCode), codeText[errCode]+":"+reason}})
    }                                                               // 双出口均运行 defer（同 e52f40 形态）
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| defer 闭包 | 同 e52f40 形态（{fn=0xe53760, t 捕获}；[RSP+0x3f] 旗标） |
| 核心调用 | 0xe5352a `CALL 0xe53860`；同族 `CMP RAX,0xc8` |
| 信封 | 同族 Content-Type+AbortWithStatusJSON（型 0xfc75a0 @0xe536e9） |

## 未决问题（置信声明）
1. 与 Proxy func1 逐字节同构差异仅核心目标与 defer 闭包地址（asm 核对，置信 A）。

## 证据分级
E1 闭包/defer 形态；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
