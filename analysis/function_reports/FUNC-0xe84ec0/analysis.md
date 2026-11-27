// analysis.md — P06-B10 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe84ec0 — `middleware.(*middleware).ParamValidateForCreateThreadAndRun`（参数校验闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF/RTTI) | `func (m *middleware) ParamValidateForCreateThreadAndRun() v.src.corp.qihoo.net/soweb/go-lego/gin-core.HandlerFunc` |
| 源位 | middle_param_validate.go:3950（DWARF） |
| 指令数 | 26（entry 0xe84ec0，body_end(excl) 0xe84f22，body 98B；master pclntab 槽位 128B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | DB 0 直接边（注册期方法值经 funcval 间接装配，同 B2/B6/B8/B9 wrapper 族） |

## 语义（源码形态 `func (m *middleware) ParamValidateForCreateThreadAndRun() core.HandlerFunc { return func(c core.Context) { … } }` 的外层方法值包装器）
1. 栈扩容序（morestack loop）。
2. `runtime.newobject(funcval 类型 @0xfd86e0 = struct { F uintptr; X0 *middleware.middleware }，16B)`。
3. `F = 0xe84f40`（请求期闭包代码指针）；`X0 = m`（接收者捕获）。
4. 以 (itab, data) 接口对返回 `gin-core.HandlerFunc`。
与 B9 范本 FUNC-0xe51420 及 B2 FUNC-0xe5ec80 同族 26 指令骨架逐指令同构；组内 10 wrapper 归一化对比差异恰为 5 处身份操作数（4 处入口相对控制流 JBE/JNZ/JMP/JMP-back + func1 地址 LEA），见 func1 报告对比节。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| func1 装配 | 0xe84edf `LEA RCX,[rip+0x5a]`（bytes 488d0d5a000000）→ 0xe84edf+7+0x5a=0xe84f40=FUNC-0xe84f40 入口（rel32 自证）；`MOV [RAX],RCX` @0xe84ee6 |
| 闭包类型 | 0xe84ed3 `LEA RAX,[0xfd86e0]`；newobject @0x412380（0xe84eda CALL） |
| m 捕获 | 0xe84f06 `MOV [RAX+0x8],RCX`（writeBarrier 分支 0xe84ef9/0xe84f03） |

## 未决问题（置信声明）
1. 路由 URL 与注册点属 MOD-010/P08 域（同族未决，本包装器语义不依赖 URL）。

## 证据分级
E1 闭包型 0xfd86e0（B9 同族已解码）；E2 asm/伪代码逐坐标；E3 DB 调用边（0 条直接边=实证）；E5 三方一致（asm+伪代码+DB）。
