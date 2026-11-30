# FUNC-0xa5eda0 — `(*cacheRepo).ExpireAt`（按绝对时间设过期；错误吞掉）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) ExpireAt(key string, ttl time.Time) bool`（DWARF 形参 c/key/ttl time.Time(24B, DIE 0x913df)/~r0 bool；局部 ok@211） |
| 源位 | redis.go:210（DWARF decl_line 210） |
| 指令数 | 36（entry 0xa5eda0，排他端 0xa5ee35（末条 `JMP` @0xa5ee30 长 5），body 149B=0x95；function_master.function_size=160（=0xa0，pclntab 槽位口径 entry..next entry 0xa5ee40，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0；经 itab 0x1b0dec8 fun[5] 接口派发 |
| 出边 | CALL_DIRECT：0x97c220 go-redis cmdable.ExpireAt、0x471de0 morestack_noctxt |

## 语义（伪源码重建；asm 全量 36 条，E2/E4/E5）
```go
func (c *cacheRepo) ExpireAt(key string, ttl time.Time) bool {
    cmd := c.wclient.cmdable.ExpireAt(        // 0xa5edb8-0xa5edbc c→[c+8]=wclient→[wclient+8]=cmdable（写客户端）
        context.TODO(),                       // 0xa5edcc/0xa5edd6：zerobase + itab
        key, ttl)                             // key：RDI→R8、RCX→RSI；ttl time.Time{wall,ext,loc} 三字按寄存器拆解转递：
                                              //   0xa5edc0 R9←RSI(ext)、0xa5edc3 R10←R8(loc)、0xa5edc9 R8←RDI(wall)
                                              //   （time.Time=DWARF 24B struct{wall uint64, ext int64, loc *Location}，拆解为 ABI 直接证据）
                                              // 0xa5ede0 CALL 0x97c220
    return cmd.val                            // 0xa5ede5 `MOVZX EAX,byte [RAX+0x48]`（BoolCmd.val）
}
```
- 与 Expire 同构：无错误返回（bool only）、无 Wrapf、无 key 装箱；差异仅在 ttl 形参类型——time.Time（绝对时间戳）而非 Duration（相对时长），对应 redis EXPIREAT 命令。
- 时间形参的寄存器拆解顺序（wall→R8、ext→R9、loc→R10）是 time.Time 内存布局经 ABIInternal 落地的直接观察（E2），与 DWARF time.Time 24B 布局交叉吻合（E5）。

## 语义段（在 Redis 封装层中的角色）
绝对时间过期原语（EXPIREAT）：与外部时间基准对齐的失效控制（如「当日 23:59 过期」场景）。错误吞掉语义与 Expire 相同（bool 过载）。

## 并发面
- 无 goroutine/channel/mutex；单命令同步往返；wclient 只读；无共享状态。
- time.Time 按值传递且 loc 为指针——调用方构造的 Time 若为本地时区，loc 指向 runtime 全局 Local（库内事实，E4；go-redis 内部会统一转 UTC/Unix 时间戳，未在本批展开）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| wclient 路由链 | 0xa5edb8-0xa5edbc |
| time.Time 拆解转递 | 0xa5edc0/0xa5edc3/0xa5edc9（ext/loc/wall 三寄存器） |
| 调用 | 0xa5ede0 CALL 0x97c220（cmdable.ExpireAt） |
| 错误忽略 | 全函数无 [RAX+0x28] 读取；仅 0xa5ede5 读 val |
| ttl 类型 | DWARF DIE 0x913df = time.Time typedef |

## 未决问题
1. 与 Expire 同样的 bool 过载问题（键不存在/错误不可区分）。

## 证据分级
E1 symtab + DWARF（time.Time）；E2 asm 全量逐条（寄存器拆解为关键）；E4 cmdable.ExpireAt；E3 DB 无直接入边（接口派发）；E5 寄存器拆解与 DWART 布局交叉。
