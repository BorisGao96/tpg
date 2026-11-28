// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::(*middleware).InitProxyParam
// function_id: FUNC-0xe5b7e0
# FUNC-0xe5b7e0 — `middleware.(*middleware).InitProxyParam`（getter：pathModels 闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) InitProxyParam() core.HandlerFunc` |
| 源位 | middle_init_param.go:289 |
| 指令数 | 38（entry 0xe5b7e0，排他端 0xe5b885，body 165B；master 槽位 192B 含对齐填充，两口径并存） |
| 调用方 | DB 0 条（itab slot28 接口分派） |

## 语义（伪源码重建；反编译一致 E5）
```go
func (m *middleware) InitProxyParam() core.HandlerFunc {
    pathModels := map[string]string{              // makemap_small 0x412de0@0xe5b7f2
        "/v2/datasets/search": "360knowledge-search",   // 键 0x1101ec9(19B)/值 0x1101edc(19B) ELF 实读
    }
    return func(c core.Context) { … }             // func1=FUNC-0xe5b8a0
}
```
- 闭包型 **0xfd85e0**（0xe5b83d LEA）= `struct {F uintptr; X0 map[string]string}`——**无 m 捕获**（与 Whitelist 族 0xfd86e0 型对照：捕获项是 map 而非接收者）。
- mapassign_faststr 0x417e60@0xe5b812；func1 地址 0xe5b849 `LEA RCX,[0xe5b8a0]`（rel32 自证：0xe5b849+7+0x50=0xe5b8a0 ✓）→[RAX]；map 写 [RAX+0x8]@0xe5b870。
- 出边 6 条直呼==asm E8 清单（makemap_small/mapassign_faststr/gcWriteBarrier2×2/newobject/morestack）。

## 与 P05 链序互证
Middleware itab fun[28]@+0xf8=0xe5b7e0；**不在** chat 五链；代理端点（/v2/datasets/search 等）参数初始化工厂。与 B6 FreqLimitForProxy 闭包（FUNC-0xe52f40→checkApikeyLimitForProxies ref_prom 透传 c.Set("model")）形成同键上下游：本 func1 同样写 c.Set("model")/c.Set("api-key")（详见 func1 报告）。

## 未决问题
1. pathModels 当前仅 1 项静态注册；其余代理路径模型解析走 ref_prom 回退（全路径实证，无更多 mapassign）。

## 证据分级
E1 闭包型/字符串字面量 ELF 实读；E2 asm；E3 DB 6 直呼；E5 反编译一致。
