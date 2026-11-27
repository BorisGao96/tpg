// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::1
// function_id: FUNC-0xe53220
# FUNC-0xe53220 — `middleware.(*middleware).FreqLimitForProxy.func1.1`（defer 延时打点闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func()`（闭包：RDX=ctx；捕获 t=[ctx+0x8..0x18] 3 词 time.Time） |
| 源位 | middle_freq_limit.go:1134（DWARF） |
| 指令数 | 43（entry 0xe53220，body_end(excl) 0xe53305，body 229B；master pclntab 槽位 256B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | FUNC-0xe52f40（defer 内联调用，DB 边 1 条） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func() {
    t1 := t（捕获）                                     // 0xe5323a-0xe53250（[ctx+8/+0x10/+0x18]→[RSP+0x48/0x40/0x58]）
    prom := <包级实例>                                   // 0xe53255 `MOV RBX,[0x22623b0]`（prometheus 包级 prom 实例，紧邻 codeText@0x2262398）
    t2 := time.Now()                                     // 0xe53261 `CALL 0x4d8300`
    d := t2.Sub(t1)                                      // 0xe53275 `CALL 0x4d7c40`（time.Time.Sub：RAX/RCX/RBX=t2，RDI/RSI/R8=t1）
    prom.LatencyLog(d, "FreqLimit", "moderations_api")    // 0xe532ec `CALL 0xcf9c60`（RAX=prom 实例；RBX=d；RCX/RDI="FreqLimit" 9B@0x10f693e；
                                                          // RSI/R8="moderations_api" 15B@0x10fce10；R9/R10=空变参）
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 捕获装载 | 0xe5323a/0xe53243/0xe5324c（t 3 词） |
| time.Since | 0xe53261 Now+0xe53275 Sub（符号解析实证 0x4d8300/0x4d7c40） |
| 打点调用 | 0xe532a1 "FreqLimit" 9B@0x10f693e；0xe532af "moderations_api" 15B@0x10fce10；0xe532ec `CALL 0xcf9c60`（prometheus.(*prom).LatencyLog） |
| prom 实例 | 0xe53255 `MOV RBX,[0x22623b0]`（全局；接收器类型由方法符号 prom.(*prom) 实证） |

## 未决问题（置信声明）
1. 全局 @0x22623b0 的源码变量名未追认（其类型/用途由 LatencyLog 方法接收器实证为 prometheus prom 实例，置信 A；命名不落）。
2. 标签 "moderations_api" 用于 Proxy 路径（同 e52f40 未决 2，坐标实证）。

## 证据分级
E1 闭包捕获/时间布局；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
