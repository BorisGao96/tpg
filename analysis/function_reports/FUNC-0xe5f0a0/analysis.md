# FUNC-0xe5f0a0 — `middleware.(*middleware).ParamValidateForNoFilter`（方法值包装器（注册期））

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF/RTTI) | `func (m *middleware) ParamValidateForNoFilter() v.src.corp.qihoo.net/soweb/go-lego/gin-core.HandlerFunc` |
| 源位 | middle_param_validate.go:58 |
| 指令数 | 26（entry 0xe5f0a0，body_end(excl) 0xe5f102，body 98B；master pclntab 槽位 128B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | MOD-010 路由注册函数（注册期方法值调用；P05 路由证据锚定 FreqLimit/ParamValidate 位于 chat 链 InitParam→Whitelist→FreqLimit→ModelRedirect→ParamValidate，`analysis/modules/route_registration_evidence.json`） |

## 语义（源码形态 `func (m *middleware) ParamValidateForNoFilter() core.HandlerFunc { return func(c core.Context) { ... } }` 的外层方法值包装器）
1. 栈扩容序（morestack loop）。
2. `runtime.newobject(funcval 类型 @0xfd86e0 = *struct { F uintptr; X0 *middleware.middleware })`（16B）。
3. `F = 0xe5f120`（请求期闭包代码指针）；`X0 = m`（接收者捕获）。
4. 以 (itab, data) 接口对返回 `gin-core.HandlerFunc`。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| funcval 类型 | 0xe5f0b3 `LEA RAX,[0xfd86e0]`；类型名由 rtype.str 解码（E1，nameOff 基址 0xeab001） |
| 闭包分配 | `CALL runtime.newobject`（0x412380） |
| F 槽 | 伪代码 `psVar1->F = 0xe5f120` |
| X0 槽 | `X0 = self`（接收者） |
| RTTI 方法签名 | Ghidra DWARF 注释 `func (*middleware) ParamValidateForNoFilter() core.HandlerFunc`，middleware 类型 @0x10d6da0 |

## 未决问题
- 具体 URL 由 MOD-010 注册批次提供；本包装器语义不依赖 URL。
- 中间件 `middleware` 结构体字段全表（类型 @0x10d6da0）留 B3（闭包未直接解引用字段，全部经 checkXxx 依赖访问）。
