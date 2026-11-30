# FUNC-0xa5e5c0 — `(*cacheRepo).ZCard`（ZCARD 有序集合基数；读操作走写客户端）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) ZCard(key string) (int64, error)`（DWARF 形参 c/key/~r0 int64/~r1 error；局部 val@155、err@155） |
| 源位 | redis.go:154（DWARF decl_line 154） |
| 指令数 | 58（entry 0xa5e5c0，排他端 0xa5e6bd（末条 `JMP` @0xa5e6b8 长 5），body 253B=0xfd；function_master.function_size=256（=0x100，pclntab 槽位口径 entry..next entry 0xa5e6c0，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0；经 itab 0x1b0dec8 fun[16] 接口派发 |
| 出边 | CALL_DIRECT：0x993b80 go-redis cmdable.ZCard、0x40fd20 runtime.convTstring、0xa573a0 pkg/errors.Wrapf、0x471de0 morestack_noctxt |

## 语义（伪源码重建；asm+反编译一致，E2/E4）
```go
func (c *cacheRepo) ZCard(key string) (int64, error) {
    cmd := c.wclient.cmdable.ZCard(           // 0xa5e5df `MOV RDX,[RAX+0x8]`=wclient（注意：非 rclient！）→[wclient+8]=cmdable
        context.TODO(), key)                  // ctx TODO（0xa5e5ed/0xa5e5f4）；0xa5e600 CALL 0x993b80
    val := cmd.val                            // 0xa5e609 R8=[RAX+0x48]（IntCmd.val）
    if cmd.err != nil {                       // 0xa5e605/0xa5e610：RDX=[RAX+0x28]
        return val0, errors.Wrapf(cmd.err,    // 0xa5e672 CALL errors.Wrapf；val0=错误分支前已读出的 val 槽（见下注）
            "redis zcard key: %s err", key)   // 0xa5e658 `LEA RCX,[0x1107276]` + `MOV EDI,0x17`（rodata 直读 23B 'redis zcard key: %s err'）
    }
    return val, nil                           // 0xa5e688：RAX=R8(val)、EBX/ECX=0
}
```
- **客户端路由异常点**：ZCard 是读语义（基数查询），却经 wclient（写客户端）发出——与 Get/TTL/Exists/HGetAll 的 rclient 路由不同。读写分离部署下该读操作落到写实例（推断：主从架构中写实例=主库，读主库保证基数新鲜度；此为意图推断，非直接证据）。
- 错误路径寄存器：0xa5e612 先把 R8(val) 暂存 [RSP+0x40]，Wrapf 返回后 0xa5e67d `MOV RAX,[RSP+0x40]`——错误返回的第一返回值仍是旧 val 槽（R8 在错误分支前已读出），数值语义上应视为未定义（err 非 nil 时调用方不应消费 val）；伪源码写作 return 0 是保守表述，汇编事实是「回传错误前读到的 val 槽」。

## 语义段（在 Redis 封装层中的角色）
有序集合基数查询原语（ZCARD）：排行榜长度/时间线条数。错误统一 `redis zcard key: %s err`。路由到写客户端是本函数区别于其他读操作的结构特征。

## 并发面
- 无 goroutine/channel/mutex；单命令同步往返；wclient 只读；无共享状态。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| wclient 路由（读走写实例） | 0xa5e5df `MOV RDX,[RAX+0x8]`（对比 Get 的 `MOV RDX,[RAX]`@0xa5e242） |
| ZCard 调用 | 0xa5e600 CALL 0x993b80 |
| IntCmd val 读取 | 0xa5e609 `[RAX+0x48]`；错误路径回传旧 val 槽 0xa5e67d |
| Wrapf 格式串 | 0xa5e658 `LEA RCX,[0x1107276]`、`MOV EDI,0x17`（23B） |

## 未决问题
1. 「读走写实例」是否有意为之（新鲜度优先）还是笔误，静态不可定案——若上游主从拓扑中 wclient 实为唯一实例则无差异；P10 动态验证候选（双实例环境对比路由），但优先级低于功能性缺陷。
2. 错误路径 val 槽回传的语义（0 还是旧值）在调用方消费后才有可观察后果，待上层分析。

## 证据分级
E1 symtab + rodata；E2 asm 逐坐标（路由偏移 +0x8 为核心直接证据）；E4 cmdable.ZCard；E3 DB 无直接入边（接口派发）；路由意图为推断（标注）。
