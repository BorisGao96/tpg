# FUNC-0xa5fa60 — `(*cacheRepo).HGet`（HGET 读哈希字段；走写客户端）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) HGet(key string, field string) string`（DWARF 形参 c/key/field/~r0 string；局部 ret@294） |
| 源位 | redis.go:293（DWARF decl_line 293） |
| 指令数 | 34（entry 0xa5fa60，排他端 0xa5faec（末条 `JMP` @0xa5fae7 长 5），body 140B=0x8c；function_master.function_size=160（=0xa0，pclntab 槽位口径 entry..next entry 0xa5fb00，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0；经 itab 0x1b0dec8 fun[7] 接口派发 |
| 出边 | CALL_DIRECT：0x985200 go-redis cmdable.HGet、0x471de0 morestack_noctxt |

## 语义（伪源码重建；asm 全量 34 条，E2/E4）
```go
func (c *cacheRepo) HGet(key, field string) string {
    cmd := c.wclient.cmdable.HGet(            // 0xa5fa78-0xa5fa7c c→[c+8]=wclient（写客户端！读语义）→[wclient+8]=cmdable
        context.TODO(),                       // 0xa5fa8c/0xa5fa93：itab + zerobase
        key, field)                           // key：RDI←RBX、RSI←RCX；field：R8←RDI、R9←RSI（平移）；0xa5fa9a CALL 0x985200
    return cmd.val                            // 0xa5fa9f-0xa5faa7：RAX=[RAX+0x48](val.ptr)、RBX=[RAX+0x50](val.len)（StringCmd）
}
```
- **客户端路由异常点**：HGet 为读语义却走 wclient（对比 HGetAll 走 rclient，见 FUNC-0xa5fb00）——同包内哈希族读写路由不一致的直接证据。
- 无错误返回（签名仅 string）：cmd.err 不读；键/字段不存在（go-redis 返回 redis.Nil 错误，val 为空串）与 redis 错误均归并为空串。与 Get 的「Nil 特判+错误包装」形成对照：HGet 连 Nil 都不区分，统一空串。
- 无 Wrapf、无 trace 闭包。

## 语义段（在 Redis 封装层中的角色）
哈希字段读取（HGET 单字段）。调用方契约：不存在=空串（无法区分「字段值为空串」与「字段不存在」——两态合并）。路由走写客户端，读写分离部署下该读落在写实例（与 ZCard 同组，意图推断）。

## 并发面
- 无 goroutine/channel/mutex；单命令同步往返；wclient 只读；无共享状态。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| wclient 路由链 | 0xa5fa78-0xa5fa7c（`MOV RDX,[RAX+0x8]`） |
| 调用 | 0xa5fa9a CALL 0x985200 |
| StringCmd val 取值 | 0xa5fa9f `[RAX+0x48]`/0xa5faa3 `[RAX+0x50]` |
| 错误忽略 | 全函数无 [RAX+0x28] 读取 |

## 未决问题
1. 路由到写实例是否有意（新鲜度）同 ZCard 未决项 1，可与 ZCard 合并观察。
2. 「空串合并两态」的消费方影响待上层。

## 证据分级
E1 symtab；E2 asm 全量逐条（路由偏移为关键）；E4 cmdable.HGet/StringCmd；E3 DB 无直接入边（接口派发）。
