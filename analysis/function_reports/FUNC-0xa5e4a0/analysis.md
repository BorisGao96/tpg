# FUNC-0xa5e4a0 — `(*cacheRepo).ZRem`（ZREM 删有序集合成员）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) ZRem(key string, members ...interface{}) error`（DWARF 形参 c/key/members([]interface{}, 24B)/~r0 error） |
| 源位 | redis.go:147（DWARF decl_line 147；局部 err@148） |
| 指令数 | 62（entry 0xa5e4a0，排他端 0xa5e5b5（末条 `JMP` @0xa5e5b0 长 5），body 277B=0x115；function_master.function_size=288（=0x120，pclntab 槽位口径 entry..next entry 0xa5e5c0，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0；经 itab 0x1b0dec8 fun[19] 接口派发 |
| 出边 | CALL_DIRECT：0x9976c0 go-redis cmdable.ZRem、0x40fd20 runtime.convTstring、0xa573a0 pkg/errors.Wrapf、0x471de0 morestack_noctxt |

## 语义（伪源码重建；asm+反编译一致，E2/E4）
```go
func (c *cacheRepo) ZRem(key string, members ...interface{}) error {
    cmd := c.wclient.cmdable.ZRem(            // 0xa5e4c7-0xa5e4cb c→[c+8]=wclient→[wclient+8]=cmdable（写客户端）
        context.TODO(),                       // 0xa5e4db/0xa5e4e5：zerobase + itab 0x1b008c8
        key, members)                         // key：RDI→R8、RCX→RSI 转递；members 切片原样；0xa5e4ec CALL 0x9976c0
    if cmd.err != nil {                       // 0xa5e4f1 RDX=[RAX+0x28]
        return errors.Wrapf(cmd.err,          // 0xa5e55a CALL errors.Wrapf
            "redis zrem key: %s err", key)    // 0xa5e540 `LEA RCX,[0x1105c3e]` + `MOV EDI,0x16`（rodata 直读 22B 'redis zrem key: %s err'）
    }
    return nil                                // 0xa5e565
}
```
- members 为 []interface{}（DWARF 0x93207=24B 切片，元素 iface）——与 ZAdd 的 []*redis.Z 形参类型不同（variadic 展开形态），调用方传任意可转串值。
- IntCmd 的删除计数返回值被丢弃（无 `~r0 int` 返回槽，DWARF 仅 error）：调用方拿不到「实际删除几个成员」。
- 错误策略与 Set/ZAdd 相同：Wrapf 上抛（args=[key]，0xa5e508 XMM15 清槽 + 0xa5e520 convTstring(key)）。

## 语义段（在 Redis 封装层中的角色）
有序集合成员删除原语（ZREM）：与 ZAdd 成对维护有序集合（时间线收缩、退榜等）。错误统一 `redis zrem key: %s err` 前缀。删除计数丢弃是封装层信息损失的直接证据（调用方无法据此判断成员本就不存在还是删除成功）。

## 并发面
- 无 goroutine/channel/mutex；单命令同步往返；wclient 只读；无共享状态。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| wclient 路由链 | 0xa5e4c7-0xa5e4cb |
| ZRem 调用 | 0xa5e4ec CALL 0x9976c0（symtab：cmdable.ZRem） |
| Wrapf 格式串 | 0xa5e540 `LEA RCX,[0x1105c3e]`、`MOV EDI,0x16`（22B） |
| IntCmd 计数丢弃 | DWARF 返回槽仅 ~r0 error；asm 0xa5e4f1 后未读取 [RAX+0x48]（val） |

## 未决问题
1. 成员本不存在与删除成功的区分需求是否存在，取决于上层（本封装选择丢弃计数）。

## 证据分级
E1 symtab + rodata；E2 asm 逐坐标；E4 cmdable.ZRem；E3 DB 无直接入边（接口派发）；DWARF 形参类型（E5）。
