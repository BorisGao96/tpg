# FUNC-0xa5f840 — `(*cacheRepo).IncrBy.func1`（IncrBy 的延迟追踪闭包：Handle="incrby"）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func IncrBy.func1()`——编译器生成闭包，捕获 {opt *option, key string, start time.Time}（56B funcval）；源行 271（DWARF decl_line 271） |
| 源位 | redis.go:271 |
| 指令数 | 85（entry 0xa5f840，排他端 0xa5f9ab（末条 `JMP` @0xa5f9a6 长 5），body 363B=0x16b；function_master.function_size=384（=0x180，pclntab 槽位口径 entry..next entry 0xa5f9c0，含对齐填充），两口径并存已声明） |
| 调用方 | IncrBy @0xa5f620（0xa5f7b7 手动调用，DB COMPUTED_CANDIDATE；funcval 经 `LEA RCX,[0xa5f840]`@0xa5f6c8 装配） |
| 出边 | CALL_DIRECT：0xa58b80 go-lego CSTLayoutString、0x4d7e20 time.Since、0xa5d340 trace.(*Trace).AppendRedis、0x473cc0/0x473ca0 gcWriteBarrier、0x471d40 morestack |

## 语义（伪源码重建；asm 与 Del.func1/Incr.func1 同构，差异为 Handle 串与长度，E2）
```go
func (closure)() {
    if closure.opt.Trace != nil {              // 0xa5f86a `CMP qword [RAX],0`
        r := closure.opt.Redis                 // 0xa5f89c `[RCX+0x8]`
        r.Timestamp = CSTLayoutString()        // 0xa5f892 CALL 0xa58b80；0xa5f8a0 `[RDX+8]`（写屏障）
        r.Handle = "incrby"                    // 0xa5f8e0 `LEA RSI,[0x10f24ee]` + 0xa5f8c3 `MOV [RDX+0x18],6`（rodata 直读 b'incrby' 6B）
        r.Key = closure.key                    // 0xa5f8eb-0xa5f8f4：[RDX+0x20/0x28]
        dur := time.Since(closure.start)       // 0xa5f931 CALL 0x4d7e20
        r.CostSeconds = float64(dur/1e9) + float64(dur%1e9)/1e9
                                               // 0xa5f949 魔法数；0xa5f960 IMUL 0x3b9aca00；0xa5f97a [0x1af0e88]=1e9；0xa5f98a `[RSI+0x48]`
        trace.AppendRedis(closure.opt.Trace, r) // 0xa5f98f-0xa5f996：RAX=[RBX]=opt.Trace、RBX=[RBX+8]=opt.Redis，CALL 0xa5d340
    }
}
```
- 与 Del.func1/Incr.func1 机器码同构，稳定差异：Handle 串 0x10f24ee "incrby"/6B（长度立即数 6，0xa5f8c3）。三个追踪闭包的串互不相同（0x10e993d del / 0x10ea53f incr / 0x10f24ee incrby，rodata 直读各自核验）。

## 语义段（在 Redis 封装层中的角色）
IncrBy 操作的追踪上报器：{Timestamp, Handle:"incrby", Key, CostSeconds}。写追踪族的第三个成员。

## 并发面
- 同步执行于 IncrBy 的 goroutine；无并发窗口；AppendRedis 内部并发性属 go-lego（E4）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Trace 非空闸 | 0xa5f86a |
| Handle "incrby" | 0xa5f8e0 `LEA RSI,[0x10f24ee]` + 0xa5f8c3 len=6 |
| AppendRedis | 0xa5f996 CALL 0xa5d340 |

## 未决问题
1. opt.Redis nil 契约同前。

## 证据分级
E1 symtab + rodata（'incrby'）；E2 asm 逐坐标；E3 DB 边；E4 go-lego 符号；E5 trace.Redis 布局交叉。
