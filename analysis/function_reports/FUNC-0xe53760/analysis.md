// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::1
// function_id: FUNC-0xe53760
# FUNC-0xe53760 — `middleware.(*middleware).FreqLimitForModerations.func1.1`（defer 延时打点闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func()`（闭包：捕获 t 3 词） |
| 源位 | middle_freq_limit.go:1170（DWARF） |
| 指令数 | 43（entry 0xe53760，body_end(excl) 0xe53845，body 229B；master pclntab 槽位 256B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | FUNC-0xe53480（defer 内联调用） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func() {
    d := time.Since(t)                                   // Now（0x4d8300）+Sub（0x4d7c40）同 e53220
    prom.LatencyLog(d, "FreqLimit", "moderations_api")    // CALL 0xcf9c60；本链即 moderations——标签合法
}                                                        // 标签 "FreqLimit" 9B@0x10f693e（0xe537da）/
                                                          // "moderations_api" 15B@0x10fce10（0xe537ef）
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 打点调用 | 0xe537da/0xe537ef 标签；CALL 0xcf9c60（prometheus.(*prom).LatencyLog）；prom 实例 @0x22623b0（同 e53220） |

## 未决问题（置信声明）
1. 与 Proxy func1.1 同构（标签串相同——本链即 moderations，非复用痕迹；置信 A）。
2. prom 全局 @0x22623b0 变量名不落（同 e53220 未决 1）。

## 证据分级
E1 闭包捕获；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
