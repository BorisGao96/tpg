# FUNC-0xa5e200 — `(*cacheRepo).Client`（写客户端存取器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) Client() *redis.Client`（DWARF 形参 c */cache.cacheRepo/~r0 */redis.Client；RTTI 同） |
| 源位 | redis.go:126（DWARF decl_line 126） |
| 指令数 | 2（entry 0xa5e200，排他端 0xa5e205（末条 `RET` @0xa5e204 长 1），body 5B；function_master.function_size=32（=0x20，pclntab 槽位口径 entry..next entry 0xa5e220，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0；经 itab 0x1b0dec8 fun[0] 接口派发（fun 表首项，E5） |
| 出边 | 无（RET 直返，无栈检查/无 morestack——叶函数） |

## 语义（伪源码重建；asm 全量 2 条指令即语义，E2）
```go
func (c *cacheRepo) Client() *redis.Client {
    return c.wclient            // 0xa5e200 `MOV RAX,[RAX+0x8]`（RAX=*cacheRepo，+0x8=wclient）；0xa5e204 RET
}
```
- 返回的是**写客户端**指针（非读客户端）：字段选择的直接证据为偏移 +0x8（cacheRepo{rclient@0, wclient@8}，DWARF @0x101be4）。

## 语义段（在 Redis 封装层中的角色）
暴露底层 go-redis 客户端的逃逸口：让持有 Repo 接口的调用方绕过封装直接操作 *redis.Client（如 Publish/Subscribe、Pipeline、自定义命令等本封装未覆盖的能力）。itab fun[0] 表明接口方法名按字母序 Client 居首。

## 并发面
- 无；返回指针后客户端的生命周期与并发安全完全交给调用方（封装层不再约束）。
- 与 Close 交互：调用方若经 Client() 拿到 wclient 后调用 cacheRepo.Close，两者操作同一实例（go-redis Close 幂等性属库内事实，E4；本批不展开）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 全部语义 | 0xa5e200 `MOV RAX,[RAX+0x8]`；0xa5e204 RET |
| wclient 偏移 | cacheRepo+0x8（DWARF DW_AT_data_member_location 8） |
| itab fun[0] | 0x1b0dec8+0x18 = 0xa5e200（ELF 直读） |

## 未决问题
1. 调用方是谁（哪个业务经 Client() 逃逸）待上层模块分析；本批只能证明该能力存在。

## 证据分级
E2（asm 全量）+ E5（DWARF 字段偏移 + itab fun 表交叉）。
