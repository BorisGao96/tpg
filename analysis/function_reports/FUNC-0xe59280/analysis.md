// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::(*middleware).InitParam
// function_id: FUNC-0xe59280
# FUNC-0xe59280 — `middleware.(*middleware).InitParam`（getter：静态 funcval 方法值工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) InitParam() core.HandlerFunc` |
| 源位 | middle_init_param.go:25 |
| 指令数 | 2（entry 0xe59280，排他端 0xe59288，body 8B；master 槽位 32B 含对齐填充，两口径并存） |
| 调用方 | DB 0 条（itab 接口分派） |

## 语义（伪源码重建；反编译一致 E5）
```go
func (m *middleware) InitParam() core.HandlerFunc {
    return InitParam.func1   // 静态 funcval，无捕获
}
```
- 0xe59280 `LEA RAX,[0x19bfc78]`；0xe59287 `RET`；ELF 实读 0x19bfc78={0xea1740}=FUNC-0xea1740（InitParam.func1）✓。

## 与 P05 链序互证（E5 级）
- Middleware itab(0x1b13de8) **fun[27]@+0xf0 = 0xe59280** —— 与 P05 route_registration_evidence.json 的 setWebRouter InitParam 槽位（itab_offset 0xf0/slot 27）**逐字一致**（E1 itab 重读 vs P05 objdump 路径，双独立证据）。
- P05 链序位 1（InitParam→Whitelist→FreqLimit→ModelRedirect→ParamValidate）；本函数=链头工厂，func1（FUNC-0xea1740）为每请求中间件体。

## 未决问题
1. 无（本函数层）。

## 证据分级
E1 itab/静态 funcval；E2 asm；E3 DB 0 边=实证；E5 反编译一致+P05 互证。
