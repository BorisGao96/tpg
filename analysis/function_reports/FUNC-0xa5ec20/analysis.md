# FUNC-0xa5ec20 — `(*cacheRepo).TTL`（键剩余存活时间；错误返回 -1）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) TTL(key string) (time.Duration, error)`（DWARF 形参 c/key/~r0 time.Duration/~r1 error；局部 ttl@195、err@195） |
| 源位 | redis.go:194（DWARF decl_line 194） |
| 指令数 | 56（entry 0xa5ec20，排他端 0xa5ed0e（末条 `JMP` @0xa5ed09 长 5），body 238B=0xee；function_master.function_size=256（=0x100，pclntab 槽位口径 entry..next entry 0xa5ed20，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0；经 itab 0x1b0dec8 fun[14] 接口派发 |
| 出边 | CALL_DIRECT：0x97eb40 go-redis cmdable.TTL、0x40fd20 runtime.convTstring、0xa573a0 pkg/errors.Wrapf、0x471de0 morestack_noctxt |

## 语义（伪源码重建；asm+反编译一致，E2/E4）
```go
func (c *cacheRepo) TTL(key string) (time.Duration, error) {
    cmd := c.rclient.cmdable.TTL(             // 0xa5ec3c `MOV RDX,[RAX]`=rclient（读客户端！）→[rclient+8]=cmdable
        context.TODO(), key)                  // ctx TODO（0xa5ec49/0xa5ec50）；0xa5ec57 CALL 0x97eb40
    if cmd.err != nil {                       // 0xa5ec5c RDX=[RAX+0x28]（DurationCmd）
        return -1, errors.Wrapf(cmd.err,      // 0xa5eccb `MOV RAX,-0x1`（0xffffffffffffffff 立即数）+ 0xa5ecc0 CALL errors.Wrapf
            "redis get key: %s err", key)     // 0xa5eca3 `LEA RCX,[0x1104a41]` + `MOV EDI,0x15`——与 Get 同串（复制痕迹，见语义段）
    }
    return cmd.val, nil                       // 0xa5ecd8 `MOV RAX,[RAX+0x48]`（DurationCmd.val@+0x48，int64 ns）；EBX/ECX=0
}
```
- 错误哨兵 **-1**：错误时返回 Duration=-1（0xa5eccb 立即数），而非零值——调用方可用 -1 判错（与 redis 语义中 -1=无过期、-2=键不存在的惯例并存，调用方需区分封装层 -1 与 redis -1/-2 的不同来源；该区分属调用方语义，本函数只保证错误时 -1+非 nil err 同时返回）。
- **错误文案复制痕迹（E2 直接证据）**：Wrapf 串 0x1104a41/0x15 与 Get 的 0xa5e2f7 同址同串（'redis get key: %s err'）——TTL 出错的日志会显示 "get"，rodata 窗口确认无 'ttl' 变体（0x1104a2c set/0x1104a41 get 相邻排布，其后为其他业务串）。
- 读路径走 rclient：读语义路由正确组（与 Get/TTL/Exists/HGetAll 同组）。

## 语义段（在 Redis 封装层中的角色）
过期元数据查询（TTL）：缓存驱逐策略、键健康检查的辅助原语。错误哨兵 -1 的设计使调用方可不经解包错误直接判断，但掩盖了错误细节（需读 err 才知原因）。

## 并发面
- 无 goroutine/channel/mutex；单命令同步往返；rclient 只读；无共享状态。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| rclient 路由链 | 0xa5ec3c `MOV RDX,[RAX]`（+0x0） |
| 调用 | 0xa5ec57 CALL 0x97eb40 |
| DurationCmd val/err | 0xa5ec5c（err.tab@+0x28）、0xa5ecd8（val@+0x48） |
| -1 哨兵 | 0xa5eccb `MOV RAX,0xffffffffffffffff`（48 c7 c0 ff ff ff ff） |
| 复制的错误串 | 0xa5eca3（=0x1104a41/0x15，与 Get@0xa5e2f7 同址） |

## 未决问题
1. 错误文案复制痕迹与 ZRangeWithScores 同性质，建议 registrar 统一权衡是否登记 erratum。
2. 封装层 -1 与 redis 协议 -1/-2 的消费方区分逻辑待上层分析。

## 证据分级
E1 symtab + rodata；E2 asm 逐坐标（-1 立即数为关键直接证据）；E4 cmdable.TTL/DurationCmd；E3 DB 无直接入边（接口派发）。
