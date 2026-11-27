// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForFiles.func1
// function_id: FUNC-0xe661e0
# FUNC-0xe661e0 — `middleware.(*middleware).ParamValidateForFiles.func1`（退化壳：单指令直通）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func1(gin-core.Context c)`；捕获 `m *middleware`（wrapper 仍按 16B 闭包型 0xfd86e0 分配） |
| 源位 | DWARF 原型标注 middle_param_validate.go:907；pclntab function_master 行 894（两源不一致，差异 13 行，如实并存记录） |
| 指令数 | 1（entry 0xe661e0，body_end(excl) 0xe661e1，body 1B=单条 `RET`；master pclntab 槽位 32B=entry..next entry 含填充，两口径并存） |
| 调用方 | wrapper FUNC-0xe66160（DB 0 直接边——funcval 闭包调用，实证） |

## 语义（asm 实证，不臆测）
1. 函数体=单条 `C3 RET` @0xe661e0：**零出边**（DB determined/candidate 出边=0，asm 无 CALL/JMP、无间接调用）。
2. 请求期行为：闭包被调即返回、不触碰 c → 链条继续推进（**推断**：gin-core 中间件链机制约定，本批未静态验证该机制，留 P10 动态互证）→ **Files 路径不做任何参数校验**（不绑参、不信封、不中止，此为本函数体 1 指令的直接实证）。
3. wrapper FUNC-0xe66160 仍按 16B 闭包型 0xfd86e0 分配并捕获 m@[RAX+0x8]（@0xe6617f `LEA RCX,[0xe661e0]` rel32 0x5a 自证：0xe66186+0x5a=0xe661e0 ✓）——即编译前端仍捕获 m，而编译体已无 m 使用（捕获死变量）。

## 骨架对比
与族内任何骨架无可比体（1 指令）；差异=整函数级退化。

## 未决问题（置信声明）
1. 源码形态不可从二进制唯一恢复。两种假设（不改结论，仅登记）：(a) 闭包体内对 m 的引用被完全优化（如对已被内联为常量的空检查函数调用）；(b) 源码即为空闭包但保留了 m 引用的死代码。两假设下二进制行为相同=直通。
2. Files 路由是否本就无参数校验需求（业务语义域，需 P08 路由映射互证）。

## 证据分级
E2 asm（1 指令实证）+ DB 边（0 出边实证）+ 反编译输出 `{ return; }` 一致；E5 三方一致。
