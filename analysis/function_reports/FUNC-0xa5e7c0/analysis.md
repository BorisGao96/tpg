# FUNC-0xa5e7c0 — `(*cacheRepo).ZScore`（ZSCORE 成员分数查询）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) ZScore(key string, member string) (float64, error)`（DWARF 形参 c/key/member/~r0 float64/~r1 error；局部 val@170、err@170） |
| 源位 | redis.go:169（DWARF decl_line 169） |
| 指令数 | 60（entry 0xa5e7c0，排他端 0xa5e8c5（末条 `JMP` @0xa5e8c0 长 5），body 261B=0x105；function_master.function_size=288（=0x120，pclntab 槽位口径 entry..next entry 0xa5e8e0，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0；经 itab 0x1b0dec8 fun[21] 接口派发 |
| 出边 | CALL_DIRECT：0x998d20 go-redis cmdable.ZScore、0x40fd20 runtime.convTstring、0xa573a0 pkg/errors.Wrapf、0x471de0 morestack_noctxt |

## 语义（伪源码重建；asm+反编译一致，E2/E4）
```go
func (c *cacheRepo) ZScore(key, member string) (float64, error) {
    cmd := c.wclient.cmdable.ZScore(          // 0xa5e7e4-0xa5e7e8 c→[c+8]=wclient→[wclient+8]=cmdable（写客户端；读语义走写实例，同 ZCard）
        context.TODO(),                       // 0xa5e7f8/0xa5e7ff：itab 0x1b008c8 + zerobase 0x2298dc0
        key, member)                          // key：RDI←RBX、RSI←RCX；member：R8←RDI、R9←RSI（形参寄存器平移）；0xa5e806 CALL 0x998d20
    if cmd.err != nil {                       // 0xa5e80b RDX=[RAX+0x28]（FloatCmd.baseCmd.err.tab）
        return 0, errors.Wrapf(cmd.err,       // 0xa5e86c CALL errors.Wrapf；0xa5e871 `XORPS XMM0,XMM0`（浮点返回槽清零）
            "redis zscore key: %s err", key)  // 0xa5e852 `LEA RCX,[0x110884c]` + `MOV EDI,0x18`（rodata 直读 24B 'redis zscore key: %s err'）
    }
    return cmd.val, nil                       // 0xa5e87a `MOVSD XMM0,[RAX+0x48]`（FloatCmd.val@+0x48）+ EAX/EBX=0
}
```
- float64 返回经 XMM0（Go ABIInternal 浮点寄存器约定），错误路径显式 `XORPS XMM0,XMM0` 清零（0xa5e871）。
- morestack 慢路径额外保存 XMM0（0xa5e9bf 邻域属 ZIncrBy；本函数 0xa5e898-0xa5e8c0 无 XMM 保存——其形参全为 int/指针）。
- member 读取走 wclient：与 ZCard 同属「读语义走写客户端」组。

## 语义段（在 Redis 封装层中的角色）
查询单个成员当前分数（ZSCORE）：榜单排名回显、分数校验。成员不存在时 go-redis 以 redis.Nil 报错，本函数**不做 Nil 特判**（对比 Get 的吞错）——未命中将以 `redis zscore key: %s err` 包装错误上抛，调用方需自行识别底层 redis.Nil。

## 并发面
- 无 goroutine/channel/mutex；单命令同步往返；wclient 只读；无共享状态。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| wclient 路由链 | 0xa5e7e4-0xa5e7e8 |
| 调用 | 0xa5e806 CALL 0x998d20 |
| FloatCmd val/err | 0xa5e80b（err.tab@+0x28）、0xa5e87a（val@+0x48，MOVSD） |
| 错误浮点清零 | 0xa5e871 `XORPS XMM0,XMM0` |
| Wrapf 格式串 | 0xa5e852 `LEA RCX,[0x110884c]`、`MOV EDI,0x18`（24B） |

## 未决问题
1. 未命中（redis.Nil）上抛语义的消费方处理方式待上层确认（是否普遍接受错误驱动）。

## 证据分级
E1 symtab + rodata；E2 asm 逐坐标；E4 cmdable.ZScore/FloatCmd；E3 DB 无直接入边（接口派发）。
