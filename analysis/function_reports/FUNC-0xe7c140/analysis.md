# FUNC-0xe7c140 — `middleware.(*middleware).ParamValidateForModerations`（ParamValidate 闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) ParamValidateForModerations(c core.Context)`（gin 中间件注册形态；编译器生成闭包工厂） |
| 源位 | middle_param_validate.go:3204（DWARF；func1 :3205、内嵌 func1.1 :3207） |
| 指令数 | 26（entry 0xe7c140，end_excl 0xe7c1a2=末条指令 0xe7c1a0 `JMP` 2B，body 98B；master pclntab 槽位 128B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | DB 0 直接入边——经路由中间件链 itab fun[] 间接调用（正式路由映射留 P08） |
| 产出 | func1=FUNC-0xe7c1c0（@+0x1f `LEA RCX,[0xe7c1c0]` 自证）；闭包型 0xfd86e0 |

## 语义（伪源码重建；三方一致 E5；26 指令与 B9 范本 FUNC-0xe51420 及本批 12 工厂逐指令同构，差异仅 func1 LEA 目标与相对跳转编码）
```go
func (m *middleware) ParamValidateForModerations(c core.Context) {
    fv := new(closureType0xfd86e0)      // @+0x13 LEA RAX,[0xfd86e0]；@+0x1a CALL 0x412380
    fv.F = 0xe7c1c0                          // @+0x1f LEA RCX,[0xe7c1c0]；@+0x26 MOV [RAX],RCX
    fv.X0 = m                           // @+0x46 MOV [RAX+0x8],RCX（gcWriteBarrier1 守卫 @+0x29/+0x30/+0x39）
    return fv
}
```
- 栈增长路径 @+0x50：CALL 0x471de0（morestack_noctxt）@+0x55→`JMP` 回入口 @+0x60。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 闭包类型/func1 | @+0x13 LEA 0xfd86e0；@+0x1f `LEA RCX,[0xe7c1c0]` |
| m 捕获 | @+0x46 `MOV [RAX+0x8],RCX`；写屏障 @+0x39 |

## 未决问题（置信声明）
1. 注册 URL 与链序（P08）。
2. func1/func1.1 语义见 FUNC-0xe7c1c0/FUNC-0xe7c4a0；核心 checkParamForModerations（FUNC-0xe7c5a0，槽位 3072B@:3229）留跨批依赖。

## 证据分级
E2 asm/伪代码逐坐标；E3 DB 调用边；E5 与 B9 范本+本批 12 工厂逐指令同构。
