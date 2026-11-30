# FUNC-0xa5ea00 — `(*cacheRepo).ZRangeWithScores`（ZRANGE 带分查询；错误文案复制痕迹）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) ZRangeWithScores(key string, start int64, stop int64) ([]redis.Z, error)`（DWARF 形参 c/key/start int64/stop int64/~r0 []redis.Z/~r1 error；局部 val@186、err@186） |
| 源位 | redis.go:185（DWARF decl_line 185） |
| 指令数 | 95（entry 0xa5ea00，排他端 0xa5ec0b（末条 `JMP` @0xa5ec06 长 5），body 523B=0x20b；function_master.function_size=544（=0x220，pclntab 槽位口径 entry..next entry 0xa5ec20，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0；经 itab 0x1b0dec8 fun[18] 接口派发 |
| 出边 | CALL_DIRECT：0x40fca0 runtime.convT64×2、0x996540 go-redis cmdable.ZRangeArgsWithScores、0x40fd20 runtime.convTstring、0xa573a0 pkg/errors.Wrapf、0x471de0 morestack_noctxt |

## 语义（伪源码重建；asm+反编译+DWARF 一致，E5）
```go
func (c *cacheRepo) ZRangeWithScores(key string, start, stop int64) ([]redis.Z, error) {
    var args redis.ZRangeArgs                 // 0xa5ea3c-0xa5ea60：[RSP+0x90..0xd8] 共 72B XMM15 清零（ZRangeArgs DWARF 72B 完整清零）
    args.Key = key                            // 0xa5ea69/0xa5ea71 [RSP+0x90/+0x98]=key.ptr/len（DWARF Key@0）
    args.Start = start                        // 0xa5ea79 RAX=RDI(start)→0xa5ea80 convT64→iface{type=0xf3a700(int64, ELF 直读 kind6 ExtraStar), data}
                                              // 0xa5ea8c/0xa5ea94 存 [RSP+0xa0/+0xa8]（DWARF Start@16）
    args.Stop = stop                          // 0xa5ea9c RAX=[RSP+0x68](原 RSI=stop)→0xa5eaa1 convT64→[RSP+0xb0/+0xb8]（DWARF Stop@32）
                                              // ByScore@48/ByLex@49/Rev@50/Offset@56/Count@64 保持零值（XMM15 清零域内）
    cmd := c.wclient.cmdable.ZRangeArgsWithScores( // 0xa5ea2f-0xa5ea33 c→[c+8]=wclient→[wclient+8]=cmdable
        context.TODO(), args)                 // 0xa5eb02/0xa5eb09：itab + zerobase；args 72B 整体拷入栈实参区 [RSP+0..0x48]（五段 MOVUPS，0xa5eabd-0xa5eaf8）
                                              // 0xa5eb10 CALL 0x996540（symtab：cmdable.ZRangeArgsWithScores）
    if cmd.err != nil {                       // 0xa5eb15 RCX=[RAX+0x28]（ZSliceCmd）
        return nil, errors.Wrapf(cmd.err,     // 0xa5eb93 CALL errors.Wrapf
            "redis zincrby key: %s err", key) // 0xa5eb76 `LEA RCX,[0x1109c48]` + `MOV EDI,0x19`——与 ZIncrBy 同一串同一长度（复制粘贴痕迹，见语义段）
                                              // 错误返回：0xa5eba0 `LEA RAX,[0x2298dc0]`（切片 ptr=runtime.zerobase）、RBX=RCX=0、RDI=err.tab、RSI=err.data
    }
    return cmd.val, nil                       // 0xa5ebb3-0xa5ebbf：RAX=[RAX+0x48](ptr)、RBX=[+0x50](len)、RCX=[+0x58](cap)；RDI/ESI=0
}
```
- 语义等价 `ZRANGE key start stop WITHSCORES`，但实际经 ZRangeArgs 泛化命令（go-redis 把 start/stop 装箱为 interface{} 字段）：convT64 装箱 ×2 是直接证据；Rev/ByScore/Offset/Count 全零保证退化为基础 ZRANGE 行为（该等价为库内事实+全零参数的直接观察，E2/E4）。
- **错误文案复制痕迹（E2 直接证据）**：0xa5eb76 的 Wrapf 串 0x1109c48/25B 与 ZIncrBy 的 0xa5e978 完全相同（'redis zincrby key: %s err'）；rodata 窗口（0x1109c30..0x1109cb0）确认其后无 'zrangewithscores' 变体串——源码级复制粘贴缺陷，错误前缀误导调用方日志归因。
- 成功返回 []redis.Z（DWARF 0xfbf18=24B 切片）；错误返回空切片但 ptr 指向 runtime.zerobase（非 nil 切片，Go 零长切片惯例——RAX=zerobase 的直接证据）。

## 语义段（在 Redis 封装层中的角色）
榜单读取原语：取排名区间 [start,stop] 的成员+分数切片，是 ZAdd/ZIncrBy 写入后回显排行榜的主出口。本函数是 27 函数中唯一构造复合参数结构（ZRangeArgs 72B）并调用泛化命令的封装方法。

## 并发面
- 无 goroutine/channel/mutex；单命令同步往返；wclient 只读；无共享状态。
- 读语义经写客户端（同 ZCard/ZScore 组）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| ZRangeArgs 72B 清零/装配 | 0xa5ea3c-0xa5ea71（XMM15 五段）；Key@0xa5ea69、Start/Stop convT64@0xa5ea80/0xa5eaa1 |
| int64 类型描述符 | 0xa5ea85/0xa5eaad `LEA RCX,[0xf3a700]`（ELF 直读 size8 kind6 tflag0xf） |
| 72B 实参拷贝 | 0xa5eabd-0xa5eaf8 五段 MOVUPS → [RSP+0..0x48] |
| 调用 | 0xa5eb10 CALL 0x996540（cmdable.ZRangeArgsWithScores） |
| 复制的错误串 | 0xa5eb76（=0x1109c48/0x19，与 ZIncrBy@0xa5e978 同串） |
| zerobase 空切片返回 | 0xa5eba0 `LEA RAX,[0x2298dc0]` |

## 未决问题
1. 错误文案复制痕迹已按原程序行为钉扎；是否登记为独立 erratum（文案级，非功能性）建议由 registrar 权衡（本批不写 issue_tracker——纪律禁改 tracking）。
2. start/stop 取负值（倒序语义）时 ZRangeArgs 行为与旧版 ZRANGE 的差异属 go-redis 库内兼容层，未在本批展开。

## 证据分级
E1 symtab + rodata 直读（含复制串同址证明）+ ZRangeArgs DWARF 布局；E2 asm 逐坐标；E4 cmdable.ZRangeArgsWithScores/convT64；E3 DB 无直接入边（接口派发）；E5 类型描述符与 DWARF 交叉。
