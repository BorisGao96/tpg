// analysis.md — P06-B12 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe8eba0 — `middleware.(*middleware).ProcessRetrieval`（Retrieval 链 wrapper / closure 工厂）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (m *middleware) ProcessRetrieval() core.HandlerFunc`（RTTI `Golang signature [from_rtti_method]` 实证） |
| 源位 | middle_process_retrieval.go:30（DWARF） |
| 指令数 | 26（entry 0xe8eba0，body_end(excl) 0xe8ec02=末条指令 0x…c0 `JMP` +2B，body 98B；master pclntab 槽位 128B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | DB 0 直接边入（路由注册期方法值间接装配，同 B6/B8/B9 wrapper 族；装配点属 MOD-010/P08 域） |

## 语义（伪源码重建；asm+伪代码+RTTI 三方一致 E5；与 FUNC-0xe51420（B9 范本）及另两条 Process* wrapper 逐指令同构）
```go
func (m *middleware) ProcessRetrieval() core.HandlerFunc {
    return func(c core.Context) { … }   // func1 = FUNC-0xe8ec20
}
```
- `LEA RAX,[0xfd86e0]`+newobject @0x412380：闭包型 `struct{F uintptr; X0 *middleware.middleware}`（与 B9 频控 wrapper 同一运行时类型，E1 互证）。
- func1 装配 rel32 自证：`LEA RCX,[0xe8ec20]` @entry+0x1f，disp32=0x5a，0xe8ebbf+7+0x5a=0xe8ec20 ✓；m 捕获 [RAX+0x8]（gcWriteBarrier1 0x473ca0 路径）。
- morestack 0x471de0 存根在尾部。

## 三链同构结论（本批口径）
三条 Process* wrapper（e87300/e89560/e8eba0）互 diff：仅基址/rel32 立即数与 func1 目标不同，指令序列 26 条完全一致 → 同一源码模板三次实例化（差异=数据源与字段集，在本批 func1/doProcess/updateParamBy* 各层落证）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 闭包类型 | LEA RAX,[0xfd86e0] @entry+0x13 |
| func1 装配 | LEA RCX,[0xe8ec20] @entry+0x1f（rel32=0x5a ✓）→ MOV [RAX],RCX @entry+0x26 |
| m 捕获 | MOV [RAX+0x8],RCX @entry+0x46 |

## 未决问题（置信声明）
1. 路由注册期装配点（哪个中间件组挂载 Retrieval）→ MOD-010/P08 路由映射域（本批不展开；0 直接边=实证 A）。

## 证据分级
E1 闭包型 0xfd86e0（与 B9 范本运行时同型互证）；E2 asm/伪代码逐坐标；E3 DB 0 直接边（实证）；E5 三方一致。
