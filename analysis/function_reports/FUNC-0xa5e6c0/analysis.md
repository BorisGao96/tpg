# FUNC-0xa5e6c0 — `(*cacheRepo).ZRemRangeByRank`（按排名区间删除）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) ZRemRangeByRank(key string, start int64, stop int64) error`（DWARF 形参 c/key/start int64/stop int64/~r0 error） |
| 源位 | redis.go:162（DWARF decl_line 162；局部 err@163） |
| 指令数 | 58（entry 0xa5e6c0，排他端 0xa5e7b7（末条 `JMP` @0xa5e7b2 长 5），body 247B=0xf7；function_master.function_size=256（=0x100，pclntab 槽位口径 entry..next entry 0xa5e7c0，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0；经 itab 0x1b0dec8 fun[20] 接口派发 |
| 出边 | CALL_DIRECT：0x9978e0 go-redis cmdable.ZRemRangeByRank、0x40fd20 runtime.convTstring、0xa573a0 pkg/errors.Wrapf、0x471de0 morestack_noctxt |

## 语义（伪源码重建；asm+反编译一致，E2/E4）
```go
func (c *cacheRepo) ZRemRangeByRank(key string, start, stop int64) error {
    cmd := c.wclient.cmdable.ZRemRangeByRank( // 0xa5e6dc-0xa5e6e0 c→[c+8]=wclient→[wclient+8]=cmdable（写客户端）
        context.TODO(),                       // 0xa5e6ed/0xa5e6f7：zerobase + itab 0x1b008c8
        key, start, stop)                     // key：RDI→R8、RCX→RSI；start/stop 原样转递；0xa5e700 CALL 0x9978e0
    if cmd.err != nil {                       // 0xa5e705 RDX=[RAX+0x28]
        return errors.Wrapf(cmd.err,          // 0xa5e766 CALL errors.Wrapf
            "redis zremrangebyrank key: %s err", key) // 0xa5e74c `LEA RCX,[0x11153dd]` + `MOV EDI,0x21`（rodata 直读 33B）
    }
    return nil                                // 0xa5e771
}
```
- start/stop 为 int64 直接转递（无装箱——与 ZRangeWithScores 的 convT64 装箱不同，ZRemRangeByRank 走原生 int 形参命令）。
- IntCmd 删除计数同样被丢弃（无计数返回槽）。
- 错误策略与包内写路径一致：Wrapf 上抛（args=[key]，0xa5e71c XMM15 清槽、0xa5e72c convTstring(key)）。

## 语义段（在 Redis 封装层中的角色）
按排名裁剪有序集合（ZREMRANGEBYRANK）：典型用法「只保留前 N 名」（如 `ZRemRangeByRank(key, 0, -(N+1))`），与 ZAdd 构成榜单容量控制对。错误统一 `redis zremrangebyrank key: %s err`（本批最长错误文案，33B）。

## 并发面
- 无 goroutine/channel/mutex；单命令同步往返；wclient 只读；无共享状态。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| wclient 路由链 | 0xa5e6dc-0xa5e6e0 |
| 调用 | 0xa5e700 CALL 0x9978e0 |
| Wrapf 格式串 | 0xa5e74c `LEA RCX,[0x11153dd]`、`MOV EDI,0x21`（rodata 直读 'redis zremrangebyrank key: %s err'，33B） |
| 计数丢弃 | DWARF 仅 ~r0 error；[RAX+0x48]（val）未读取 |

## 未决问题
1. 裁剪区间参数的实际取值约定（正负索引混用模式）由调用方决定，待上层分析。

## 证据分级
E1 symtab + rodata；E2 asm 逐坐标；E4 cmdable.ZRemRangeByRank；E3 DB 无直接入边（接口派发）。
