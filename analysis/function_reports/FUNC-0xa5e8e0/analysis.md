# FUNC-0xa5e8e0 — `(*cacheRepo).ZIncrBy`（ZINCRBY 分数增量）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) ZIncrBy(key string, increment float64, member string) (float64, error)`（DWARF 形参 c/key/increment float64/member/~r0 float64/~r1 error；局部 val@178、err@178） |
| 源位 | redis.go:177（DWARF decl_line 177） |
| 指令数 | 63（entry 0xa5e8e0，排他端 0xa5e9f8（末条 `JMP` @0xa5e9f3 长 5），body 280B=0x118；function_master.function_size=288（=0x120，pclntab 槽位口径 entry..next entry 0xa5ea00，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0；经 itab 0x1b0dec8 fun[17] 接口派发 |
| 出边 | CALL_DIRECT：0x994140 go-redis cmdable.ZIncrBy、0x40fd20 runtime.convTstring、0xa573a0 pkg/errors.Wrapf、0x471de0 morestack_noctxt |

## 语义（伪源码重建；asm+反编译一致，E2/E4）
```go
func (c *cacheRepo) ZIncrBy(key string, increment float64, member string) (float64, error) {
    cmd := c.wclient.cmdable.ZIncrBy(         // 0xa5e907-0xa5e90b c→[c+8]=wclient→[wclient+8]=cmdable（写客户端）
        context.TODO(),                       // 0xa5e91b/0xa5e922：itab + zerobase
        key, increment, member)               // increment 在 XMM0（Go ABI 浮点形参；morestack 慢路径 0xa5e9bf `MOVSD [RSP+0x20],XMM0` 保存自证）；
                                              // key/member 寄存器平移同 ZScore；0xa5e929 CALL 0x994140
    if cmd.err != nil {                       // 0xa5e92e RDX=[RAX+0x28]（FloatCmd）
        return 0, errors.Wrapf(cmd.err,       // 0xa5e992 CALL errors.Wrapf；0xa5e997 `XORPS XMM0,XMM0`
            "redis zincrby key: %s err", key) // 0xa5e978 `LEA RCX,[0x1109c48]` + `MOV EDI,0x19`（rodata 直读 25B）
    }
    return cmd.val, nil                       // 0xa5e9a1 `MOVSD XMM0,[RAX+0x48]`
}
```
- 返回增后分数（ZINCRBY 语义）。increment 为第一浮点形参，XMM0 直传 ZIncrBy（寄存器约定直接证据：慢路径 spill + 恢复）。

## 语义段（在 Redis 封装层中的角色）
原子加分原语（ZINCRBY）：投票/计分/热度涨落的唯一封装入口，与 ZAdd（置分）、ZScore（查分）、ZRemRangeByRank（裁剪）共同构成榜单族。错误统一 `redis zincrby key: %s err`。注意该串被 ZRangeWithScores 复用（见 FUNC-0xa5ea00 报告），此处为本串的定义位点（地址最早的使用者）。

## 并发面
- 无 goroutine/channel/mutex；增量原子性由 redis 单命令保证。
- wclient 只读；无共享状态。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| wclient 路由链 | 0xa5e907-0xa5e90b |
| 调用 | 0xa5e929 CALL 0x994140 |
| XMM0 形参证据 | 0xa5e9bf/0xa5e9e3 morestack spill/restore `MOVSD XMM0,[RSP+0x20]` |
| FloatCmd val/err | 0xa5e92e（err）、0xa5e9a1（val MOVSD） |
| Wrapf 格式串 | 0xa5e978 `LEA RCX,[0x1109c48]`、`MOV EDI,0x19`（25B 'redis zincrby key: %s err'） |

## 未决问题
1. 负 increment（减分）是否被上层使用属调用方语义；本函数无符号/范围检查。

## 证据分级
E1 symtab + rodata；E2 asm 逐坐标；E4 cmdable.ZIncrBy/FloatCmd；E3 DB 无直接入边（接口派发）。
