// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesStyleTransfer
// function_id: FUNC-0xe67320
# FUNC-0xe67320 — `middleware.(*middleware).ParamValidateForImagesStyleTransfer`（方法值包装器（注册期））

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF/RTTI) | `func (m *middleware) ParamValidateForImagesStyleTransfer() v.src.corp.qihoo.net/soweb/go-lego/gin-core.HandlerFunc` |
| 源位 | middle_param_validate.go:1043（DWARF；pclntab function_master 同行） |
| 指令数 | 26（entry 0xe67320，body_end(excl) 0xe67382，body 98B；master pclntab 槽位 128B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | DB 0 直接边入本函数（路由注册期方法值装配；P05 route_registration_evidence.json dispatch 表 slot 60，itab_off 504，锚定 MOD-010，URL 归 P08） |

## 语义（源码形态 `func (m *middleware) ParamValidateForImagesStyleTransfer() core.HandlerFunc { return func(c core.Context) { ... } }` 的外层方法值包装器）
1. 栈扩容序（morestack loop，@0xe67375 `CALL runtime.morestack_noctxt`）。
2. `runtime.newobject(funcval 类型 @0xfd86e0 = *struct { F uintptr; X0 *middleware.middleware })`（16B，@0xe6733a CALL 0x412380，rel32 -0xa54fbf 自证通过）。
3. `F = 0xe673a0`（请求期闭包代码指针，@0xe6733f `LEA RCX,[0xe673a0]`，rel32 0x5a 自证：0xe67346+0x5a=0xe673a0 ✓）；`X0 = m`（接收者捕获 @[RAX+0x8]，gcWriteBarrier1 分支 @0xe67359）。
4. 以 (itab, data) 接口对返回 `gin-core.HandlerFunc`。
- 请求期行为全在 func1 = FUNC-0xe673a0。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| funcval 类型 | 0xe67333 `LEA RAX,[0xfd86e0]`（rel32 0x1713a6；类型名经 rtype 解码，E1，nameOff 基 0xeab001 口径） |
| 闭包分配 | 0xe6733a `CALL runtime.newobject`（0x412380） |
| F 槽 | 0xe6733f `LEA RCX,[0xe673a0]` → `MOV [RAX],RCX` @0xe67320 +0x26 处（见 asm） |
| X0 槽 | `MOV [RAX+0x8],RCX` @+0x46（gcWriteBarrier1 @0xe67359 分支） |

## 骨架对比
本批 12 个 wrapper 归一化逐指令一致（26 指令），差异恰为 1 处身份操作数=`LEA RCX,[func1]` 目标 VA；闭包型 0xfd86e0 与 B2/B6/B8/B9 wrapper 全同。

## 未决问题
1. 具体 URL 归 MOD-010/P08（本包装器语义不依赖 URL）。

## 证据分级
E1 闭包型（0xfd86e0 运行时解码）；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条直接边=实证）；E5 三方一致 + 12 wrapper 同构互证。
