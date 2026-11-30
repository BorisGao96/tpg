# FUNC-0xa5ed20 — `(*cacheRepo).Expire`（重设过期时间；错误吞掉）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) Expire(key string, ttl time.Duration) bool`（DWARF 形参 c/key/ttl time.Duration/~r0 bool；局部 ok@205） |
| 源位 | redis.go:204（DWARF decl_line 204） |
| 指令数 | 31（entry 0xa5ed20，排他端 0xa5ed9b（末条 `JMP` @0xa5ed99 长 2），body 123B=0x7b；function_master.function_size=128（=0x80，pclntab 槽位口径 entry..next entry 0xa5eda0，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0；经 itab 0x1b0dec8 fun[4] 接口派发 |
| 出边 | CALL_DIRECT：0x97bfc0 go-redis cmdable.expire（小写内部名，symtab 证实）、0x471de0 morestack_noctxt；无 Wrapf/convT（错误无包装、key 无装箱） |

## 语义（伪源码重建；asm 全量 31 条，E2/E4）
```go
func (c *cacheRepo) Expire(key string, ttl time.Duration) bool {
    cmd := c.wclient.cmdable.expire(          // 0xa5ed33-0xa5ed37 c→[c+8]=wclient→[wclient+8]=cmdable（写客户端）
        context.TODO(),                       // 0xa5ed47/0xa5ed51：zerobase + itab
        key, ttl, 0, 0)                       // key：RDI←RBX、RSI←RCX、R8←RDI(ttl)；R9D/R10D 显式清零（0xa5ed41/0xa5ed44）——
                                              // go-redis 内部 expire(ctx,key,seconds,nargs,args…) 展开形态的零参数尾（E2 观察，具体拆解属库内）
                                              // 0xa5ed58 CALL 0x97bfc0（cmdable.expire）
    return cmd.val                            // 0xa5ed5d `MOVZX EAX,byte [RAX+0x48]`（BoolCmd.val@+0x48）；直接返回
}
```
- **无错误返回**：签名仅 bool，cmd.err 完全被忽略——键不存在（false）、redis 错误（val 零值 false）与真实过期失败在调用方不可区分。
- 31 指令为全 27 函数中除 Client 外最短：无错误包装、无 key 装箱（0x40fd20 convTstring 不出现）、无 trace 闭包。
- R9/R10 双零寄存器实参：cmdable.expire 为带 nargs/args 的内部展开（symtab 小写名证实），封装层固定传 0——语义上等价裸 EXPIRE 命令（推断，依据为参数全零观察+cmdable.expire 命令构造，E4）。

## 语义段（在 Redis 封装层中的角色）
过期续期/重设原语（EXPIRE）：滚动过期（如会话续期）入口。错误吞掉策略使 bool 语义过载（false = 键不存在 ∨ redis 错误 ∨ 命令失败），调用方无法诊断。

## 并发面
- 无 goroutine/channel/mutex；单命令同步往返；wclient 只读；无共享状态。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| wclient 路由链 | 0xa5ed33-0xa5ed37 |
| 零参数尾 | 0xa5ed41 `XOR R9D,R9D`、0xa5ed44 `XOR R10D,R10D` |
| 调用 | 0xa5ed58 CALL 0x97bfc0（symtab：cmdable.expire 小写） |
| 错误忽略 | 全函数无 [RAX+0x28] 读取；仅 0xa5ed5d 读 val@+0x48 |

## 未决问题
1. 错误吞掉是否有意（调用方容忍）待上层确认；如需错误可见性，P07 重建应如实复刻 bool-only 签名。

## 证据分级
E1 symtab（cmdable.expire 小写名）；E2 asm 全量逐条；E4 cmdable.expire 内部展开特征；E3 DB 无直接入边（接口派发）。
