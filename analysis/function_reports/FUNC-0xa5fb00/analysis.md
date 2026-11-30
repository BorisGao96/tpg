# FUNC-0xa5fb00 — `(*cacheRepo).HGetAll`（HGETALL 读全哈希；走读客户端）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) HGetAll(key string) map[string]string`（DWARF 形参 c/key/~r0 map[string]string(DIE 0x966e7)；局部 ret@299） |
| 源位 | redis.go:298（DWARF decl_line 298） |
| 指令数 | 25（entry 0xa5fb00，排他端 0xa5fb62（末条 `JMP` @0xa5fb60 长 2），body 98B=0x62；function_master.function_size=128（=0x80，pclntab 槽位口径 entry..next entry 0xa5fb80，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0；经 itab 0x1b0dec8 fun[8] 接口派发 |
| 出边 | CALL_DIRECT：0x9853c0 go-redis cmdable.HGetAll、0x471de0 morestack_noctxt |

## 语义（伪源码重建；asm 全量 25 条，E2/E4）
```go
func (c *cacheRepo) HGetAll(key string) map[string]string {
    cmd := c.rclient.cmdable.HGetAll(         // 0xa5fb13 `MOV RDX,[RAX]`=rclient（读客户端）→[rclient+8]=cmdable
        context.TODO(), key)                  // ctx TODO（0xa5fb20/0xa5fb27）；0xa5fb2e CALL 0x9853c0
    return cmd.val                            // 0xa5fb33 `MOV RAX,[RAX+0x48]`（MapStringStringCmd.val@+0x48，map 头指针）
}
```
- 全 27 函数中最短的功能方法（25 指令）：无错误返回（签名仅 map）、无 Wrapf、无 trace。
- cmd.err 不读：错误时 go-redis val 为 nil map → 返回 nil；空哈希与错误在调用方不可区分（nil vs 空 map 的区分在 Go 中 len 均为 0，但 nil map 写入会 panic——本函数只读返回，风险在调用方写入时）。
- 与 HGet 的路由对比（rclient vs wclient）是哈希族路由不一致的另一半直接证据。

## 语义段（在 Redis 封装层中的角色）
全量哈希读取（HGETALL）：对象化缓存的整体回读。读路径路由正确（rclient 组）。

## 并发面
- 无 goroutine/channel/mutex；单命令同步往返；rclient 只读；无共享状态。
- 返回 map 由 cmdable.HGetAll 内部构造，调用方只读使用为安全契约（库内构造、无并发写——E4）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| rclient 路由链 | 0xa5fb13 `MOV RDX,[RAX]`（+0x0） |
| 调用 | 0xa5fb2e CALL 0x9853c0 |
| map 取值 | 0xa5fb33 `[RAX+0x48]` |
| 错误忽略 | 全函数无 [RAX+0x28] 读取 |
| 返回类型 | DWARF DIE 0x966e7 = map[string]string |

## 未决问题
1. nil map 返回的消费方（是否只读遍历）待上层确认。

## 证据分级
E1 symtab + DWARF；E2 asm 全量逐条（路由偏移为关键）；E4 cmdable.HGetAll/MapStringStringCmd；E3 DB 无直接入边（接口派发）。
