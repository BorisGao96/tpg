# FUNC-0xa5f2a0 — `(*cacheRepo).Incr`（INCR 计数自增 + 功能性选项 + defer 追踪）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) Incr(key string, options ...Option) int64`（DWARF 形参 c/key/options []Option/两个 int64 ~r0（其一为返回值暂存槽，另一为开放编码 defer 记账）——见 Del 同构说明；局部 opt@250、value@264、f@261） |
| 源位 | redis.go:248（DWARF decl_line 248） |
| 指令数 | 88（entry 0xa5f2a0，排他端 0xa5f48b（末条 `JMP` @0xa5f486 长 5），body 491B=0x1eb；function_master.function_size=512（=0x200，pclntab 槽位口径 entry..next entry 0xa5f4a0，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0；经 itab 0x1b0dec8 fun[10] 接口派发。Incr.func1 边：DB COMPUTED_CANDIDATE 自本函数（0xa5f421 调用点） |
| 出边 | CALL_DIRECT：0x4d8300 time.Now、0x412380 runtime.newobject、0x97fce0 go-redis cmdable.Incr、0x471de0 morestack_noctxt；间接 `CALL RSI` @0xa5f3b7（options[i]）；间接 `CALL R8` @0xa5f421（deferred Incr.func1） |

## 语义（伪源码重建；asm+反编译一致，E2/E5）
```go
func (c *cacheRepo) Incr(key string, options ...Option) int64 {
    start := time.Now()                       // 0xa5f2fa CALL 0x4d8300；wall/ext/loc 暂存 [RSP+0x48/0x40/0x58]
    opt := new(option)                        // 0xa5f30f `LEA RAX,[0xfe6d60]` + 0xa5f316 newobject
    deferClosure := {Incr_func1, opt, key, start} // 0xa5f320-0xa5f392：[RSP+0x60..0x98] 装配 56B 闭包（F=0xa5f4a0 @0xa5f33b、opt@0xa5f347、
                                                  // key@0xa5f34c-0xa5f361（[RSP+0x70/0x78]）、time 三字@0xa5f366-0xa5f385）；
                                                  // funcval 地址 [RSP+0x98]；0xa5f39a armed 标志 [RSP+0x2f]=1
    for _, o := range options {               // 0xa5f3d6-0xa5f3e3：RCX < [RSP+0xd0](len)
        o(opt)                                // 0xa5f3b0-0xa5f3b7：`MOV RDX,[RBX+RCX*8]` → `MOV RSI,[RDX]` → `CALL RSI`（RAX=opt）
    }
    value = c.wclient.cmdable.Incr(           // 0xa5f3e5-0xa5f3f1 c→[c+8]=wclient→[wclient+8]=cmdable
        context.TODO(), key)                  // ctx TODO（0xa5f3f5/0xa5f3fc）；0xa5f403 CALL 0x97fce0（cmdable.Incr）
    value = cmd.val                           // 0xa5f408 `MOV RDX,[RAX+0x48]`（IntCmd.val）→ 0xa5f40c [RSP+0x30]（返回值暂存槽）
    deferClosure()                            // 0xa5f411-0xa5f421：armed→0（0xa5f40c 后）+ `MOV R8,[RDX]` + `CALL R8`
    return value                              // 0xa5f424 `MOV RAX,[RSP+0x30]`
}
```
- 与 Del 同构的功能性选项+延迟追踪形态，差异：无空键短路（空 key 照发 INCR）、返回 IntCmd.val 原值（计数而非 bool 折叠）、armed 标志位于 [RSP+0x2f]（帧布局不同）。
- cmd.err 不读：redis 错误时 val=0 → 返回 0（错误信息丢失——计数语义过载：0 = 新键首次自增 ∨ 错误）。

## 语义段（在 Redis 封装层中的角色）
原子计数器（INCR）：限流计数、频次统计入口。与 Del/IncrBy 同属「带追踪的计数/删除族」；返回值直接暴露服务端计数。

## 并发面
- 无 goroutine/channel/mutex；defer 闭包栈对象同 goroutine；opt 堆对象生命周期同 Del.func1 报告说明。
- INCR 的原子性由 redis 单命令保证；并发调用同一 key 的计数准确性属服务端语义。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 闭包装配（56B） | 0xa5f320-0xa5f392（F=0xa5f4a0、opt、key、time） |
| Option 循环 | 0xa5f3b0-0xa5f3b7（`CALL RSI` 间接） |
| 命令调用 | 0xa5f403 CALL 0x97fce0（cmdable.Incr） |
| val 暂存与返回 | 0xa5f408 `[RAX+0x48]`、0xa5f40c [RSP+0x30]、0xa5f424 回读 |
| defer 手动调用 | 0xa5f416-0xa5f421（`MOV R8,[RDX]` + `CALL R8`） |

## 未决问题
1. 错误归并为 0 的消费方区分（0=首增 vs 错误）待上层。
2. opt.Redis nil 崩溃契约同 Del（见 FUNC-0xa5eee0 未决 1）。

## 证据分级
E1 symtab（time.Now/cmdable.Incr）；E2 asm 逐坐标；E3 DB COMPUTED_CANDIDATE 边 + 接口派发；E4 IntCmd；E5 闭包 56B DWARF noalg 布局吻合。
