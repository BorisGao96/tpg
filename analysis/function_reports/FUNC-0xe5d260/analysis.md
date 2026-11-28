# FUNC-0xe5d260 — `middleware.(*middleware).ModelRedirect`（中间件 getter 闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) ModelRedirect() core.HandlerFunc`（RTTI from_rtti_method；Ghidra DWARF 头注释返回 **gin-core.HandlerFunc**） |
| 源位 | middle_model_redirect.go:20（DWARF） |
| 边界 | entry 0xe5d260，end_va_exclusive 0xe5d2c2（末条 `JMP 0xe5d260`@0xe5d2c0+2B），body 98B，26 指令；master 槽位 128B=entry..next entry 含对齐填充，两口径并存已声明 |
| 调用方 | 无 CALL_DIRECT 入边——经 middleware.Middleware itab 槽 30 注册，setWebRouter 中间件 getter 接口调用取回 HandlerFunc（P05 route_registration_evidence itabs slots[30]）；调用点即 gin 链组装期 |
| 被调 | runtime.newobject 0x412380、runtime.gcWriteBarrier1 0x473ca0、runtime.morestack_noctxt 0x471de0 |

## 语义（伪源码重建；asm+伪代码+DB 三方一致 E5）
```go
func (m *middleware) ModelRedirect() core.HandlerFunc {
    fv := new(struct{ uintptr; m *middleware })     // newobject(闭包型 0xfd86e0) 0xe5bfba
    fv.fn = FUNC-0xe5d2e0 (ModelRedirect.func1)     // LEA RCX,[0xe5d2e0]@0xe5d27f 存 [fv+0x0]
    fv.m = m                                        // 写屏障保护 [fv+0x8]（CMP wt 0x22995e0）
    return fv                                       // HandlerFunc = funcval 指针
}
```
26 指令骨架与 B6/B8/B9 wrapper 家族同构（B9 口径「闭包型 0xfd86e0」同型地址）；请求期行为全在 func1（FUNC-0xe5d2e0）。链位：POST /v1/chat/completions 中间件序[3]（P05 EV-P05-002）；itab slots[30]。

## CALL 统计
DIRECT 3（newobject/gcWriteBarrier1/morestack_noctxt；rel32 字节级自证==DB 边，双向精确相等）；无 INDIRECT；func1 地址经 LEA 型引用（0xe5bfbf LEA,[func1]）非 CALL 边。

## 未决问题
无（骨架无分支；型 0xfd86e0 字段布局 {fn, m} 由写入序自证，置信 A）。

## 证据分级
E2 asm 逐坐标；E3 DB 边（出 3）；E5 三方一致；注册链位引自 P05 route_registration_evidence。
