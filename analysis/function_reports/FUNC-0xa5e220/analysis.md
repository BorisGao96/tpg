# FUNC-0xa5e220 — `(*cacheRepo).Get`（GET 读缓存；redis.Nil 吞错语义）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) Get(key string) (string, error)`（DWARF 形参 c/key/~r0 string/~r1 error；局部 value@132、err@132） |
| 源位 | redis.go:131（DWARF decl_line 131） |
| 指令数 | 71（entry 0xa5e220，排他端 0xa5e34e（末条 `JMP` @0xa5e349 长 5），body 302B=0x12e；function_master.function_size=320（=0x140，pclntab 槽位口径 entry..next entry 0xa5e360，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0；经 itab 0x1b0dec8 fun[6] 接口派发 |
| 出边 | CALL_DIRECT：0x97f340 go-redis cmdable.Get、0x47c740 errors.Is、0x40fd20 runtime.convTstring、0xa573a0 pkg/errors.Wrapf、0x471de0 morestack_noctxt |

## 语义（伪源码重建；asm+反编译+ELF 直读一致，E5）
```go
func (c *cacheRepo) Get(key string) (string, error) {
    cmd := c.rclient.cmdable.Get(             // 0xa5e242 `MOV RDX,[RAX]`→rclient（读客户端！偏移 +0x0）→[rclient+8]=cmdable；
        context.TODO(), key)                  // ctx TODO（0xa5e24f/0xa5e256）；0xa5e260 CALL 0x97f340
    val := cmd.val                            // 0xa5e269/0xa5e26d：StringCmd.val@+0x48(ptr)/+0x50(len)
    if cmd.err != nil {                       // 0xa5e265 RDX=[RAX+0x28]=err.tab
        if errors.Is(cmd.err, redis.Nil) {    // 0xa5e28e-0xa5e2a0：RAX=err.tab、RBX=err.data；target=iface{
                                              //   itab 0x1af7720 = go:itab proto.RedisError,error（symtab 邻域），
                                              //   data 0x1af1910 = redis.Nil 全局串头（ELF 直读 → "redis: nil"，10B）}
                                              // 0xa5e2a0 CALL errors.Is(0x47c740)；TEST AL
            return val, nil                   // 命中 redis.Nil：0xa5e2b3 返回 (val="", RAX=R8=val.ptr=0, err=nil)
        }
        return "", errors.Wrapf(cmd.err,      // 0xa5e311 CALL errors.Wrapf
            "redis get key: %s err", key)     // 0xa5e2f7 `LEA RCX,[0x1104a41]` + `MOV EDI,0x15`（21B，紧邻 Set 的 0x1104a2c）
    }
    return val, nil                           // 0xa5e2a9-0xa5e2b3：RBX=[RSP+0x40](val.len)、RAX=[RSP+0x50](val.ptr)，ECX/EDI 清零
}
```
- 关键行为差异：err == redis.Nil（键不存在）时返回 **(空串, nil)**——缓存未命中被吞掉、不向上抛错；其他错误按 `redis get key: %s err` 包装上抛。调用方以「空串」判未命中。
- redis.Nil 目标构造：itab（proto.RedisError 实现 error）+ 数据指针指向静态串头 0x1af1910（{ptr=0x10f7c46, len=10} → b'redis: nil'，ELF 直读自证）。

## 语义段（在 Redis 封装层中的角色）
读路径主原语（GET），且是本封装中「读客户端路由 + redis.Nil 特判」的唯一完整实现（对比 HGet/ZCard 等的客户端选择差异）。未命中吞错将 go-redis 的哨兵错误转化为 Go 惯用的零值返回，简化调用方——代价是调用方无法区分「键不存在」与「值为空串」。

## 并发面
- 无 goroutine/channel/mutex；单命令同步往返。
- 读经 rclient：与写路径（wclient）物理隔离时天然读写分离；批内无共享可变状态。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| rclient 路由链 | 0xa5e242 `MOV RDX,[RAX]`（+0x0=rclient）→ 0xa5e245 `[RDX+0x8]`=cmdable |
| redis.Nil 特判 | 0xa5e291 `LEA RCX,[0x1af7720]`（itab）、0xa5e298 `LEA RDI,[0x1af1910]`（数据）、0xa5e2a0 CALL errors.Is |
| Nil 吞错返回 | 0xa5e2a5 `TEST AL,AL` → 0xa5e2b3（err 置零 ECX/EDI） |
| Wrapf 格式串 | 0xa5e2f7 `LEA RCX,[0x1104a41]`、`MOV EDI,0x15`（rodata 直读 'redis get key: %s err'） |

## 未决问题
1. StringCmd.val 在 err==redis.Nil 时的实际内容（go-redis 返回零串）为库内事实（E4 推断），本批未动态验证；若该假设失效，「未命中=空串」契约仍由本函数显式维持（返回槽取 val 槽）。
2. 消费方如何处理空串语义（是否存在把空串当合法缓存值的场景）待上层分析。

## 证据分级
E1 symtab（errors.Is/cmdable.Get）+ rodata/串头直读（redis.Nil）；E2 asm 逐坐标；E4 go-redis StringCmd/proto.RedisError 特征；E3 DB 无直接入边（接口派发）；E5 errors.Is 两参 iface 构造与 ELF 数据交叉自洽。
