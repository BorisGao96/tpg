# FUNC-0xa5e360 — `(*cacheRepo).ZAdd`（ZADD 写有序集合）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) ZAdd(key string, members []*redis.Z) error`（DWARF 形参 c/key/members([]\*redis.Z, 24B)/~r0 error） |
| 源位 | redis.go:140（DWARF decl_line 140；局部 err@141） |
| 指令数 | 66（entry 0xa5e360，排他端 0xa5e488（末条 `JMP` @0xa5e483 长 5），body 296B=0x128；function_master.function_size=320（=0x140，pclntab 槽位口径 entry..next entry 0xa5e4a0，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0；经 itab 0x1b0dec8 fun[15] 接口派发 |
| 出边 | CALL_DIRECT：0x9931e0 go-redis cmdable.zAdd（小写 zAdd，symtab 证实）、0x40fd20 runtime.convTstring、0xa573a0 pkg/errors.Wrapf、0x471de0 morestack_noctxt |

## 语义（伪源码重建；asm+反编译一致，E2/E4）
```go
func (c *cacheRepo) ZAdd(key string, members []*redis.Z) error {
    cmd := c.wclient.cmdable.zAdd(            // 0xa5e38f-0xa5e393 c→[c+8]=wclient→[wclient+8]=cmdable（写客户端）
        context.TODO(),                       // 0xa5e3ae/0xa5e3b8：zerobase 0x2298dc0 + itab 0x1b008c8
        key, members)                         // key ptr/len 经 RDI/RBX 转递（0xa5e3a8/0xa5e3b5）；members [](*Z) 经栈/寄存器原样转递
                                              // 0xa5e3c0 CALL 0x9931e0（cmdable.zAdd）
    if cmd.err != nil {                       // 0xa5e3c5 RDX=[RAX+0x28]（IntCmd.baseCmd.err.tab）
        return errors.Wrapf(cmd.err,          // 0xa5e42c CALL errors.Wrapf
            "redis zadd key: %s err", key)    // 0xa5e412 `LEA RCX,[0x1105c28]` + `MOV EDI,0x16`（rodata 直读 22B 'redis zadd key: %s err'）
    }
    return nil                                // 0xa5e437
}
```
- members 形参类型 []*redis.Z（DWARF 0xfdf90：24B 切片，元素为 *Z 指针）——调用方预构造 Z{Score,Member} 切片，本函数不拆箱重组（与 ZRangeWithScores 的 ZRangeArgs 装箱形成对照）。
- 错误处理与 Set 同策略：Wrapf 上抛，args=[key]（0xa5e3dc XMM15 清 [RSP+0x70]、0xa5e3f2 convTstring(key)）。
- 无成员数下限检查：members 为 nil/空时行为由 cmdable.zAdd 内部决定（库内事实，E4；本函数无长度断言——asm 未见 len 判断）。

## 语义段（在 Redis 封装层中的角色）
有序集合写原语（ZADD，支持一次多成员）：排行榜/时间线类数据的写入入口。错误统一 `redis zadd key: %s err` 前缀。无 trace 闭包（对比 Del/Incr 家族），写追踪在此函数不存在。

## 并发面
- 无 goroutine/channel/mutex；单命令同步往返（成员在服务端事务化落盘属 redis 协议语义）。
- wclient 指针只读；无共享状态。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| wclient 路由链 | 0xa5e38f-0xa5e393 |
| zAdd 调用 | 0xa5e3c0 CALL 0x9931e0（symtab：cmdable.zAdd 小写内部名） |
| Wrapf 格式串 | 0xa5e412 `LEA RCX,[0x1105c28]`、`MOV EDI,0x16`（rodata 22B，与 zrem 串 0x1105c3e 连续排布） |
| members 形参类型 | DWARF DIE 0xfdf90 = []*redis.Z（24B） |

## 未决问题
1. zAdd（小写）在 go-redis 内部按 ZAddArgs 分发（NX/XX/GT/LT/Ch/Incr 选项皆零值——asm 未见显式构造），具体命令形状为库内事实；如需逐字节确认需 go-redis 源比对（依赖登记范围）。
2. 排行榜类消费方（哪些 key 被用于 ZAdd）待上层模块分析。

## 证据分级
E1 symtab + rodata 直读；E2 asm 逐坐标；E4 go-redis cmdable.zAdd；E3 DB 无直接入边（接口派发）；DWARF 形参类型（E1/E5）。
