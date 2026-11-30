# FUNC-0xa5f4a0 — `(*cacheRepo).Incr.func1`（Incr 的延迟追踪闭包：Handle="incr"）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func Incr.func1()`——编译器生成闭包，捕获 {opt *option, key string, start time.Time}（56B funcval，DWARF noalg.struct）；源行 251（DWARF） |
| 源位 | redis.go:251（Golang function info @0x210f868 邻域，本报告以 DIE decl_line 为准） |
| 指令数 | 85（entry 0xa5f4a0，排他端 0xa5f60b（末条 `JMP` @0xa5f606 长 5），body 363B=0x16b；function_master.function_size=384（=0x180，pclntab 槽位口径 entry..next entry 0xa5f620，含对齐填充），两口径并存已声明） |
| 调用方 | Incr @0xa5f2a0（0xa5f421 手动调用，DB COMPUTED_CANDIDATE；funcval 经 `LEA RCX,[0xa5f4a0]`@0xa5f33b 装配） |
| 出边 | CALL_DIRECT：0xa58b80 go-lego CSTLayoutString、0x4d7e20 time.Since、0xa5d340 trace.(*Trace).AppendRedis、0x473cc0/0x473ca0 gcWriteBarrier2/1、0x471d40 morestack |

## 语义（伪源码重建；asm 与 Del.func1 同构、唯一稳定差异为 Handle 串与长度，E2）
```go
func (closure)() {
    if closure.opt.Trace != nil {              // 0xa5f4ca `CMP qword [RAX],0`
        r := closure.opt.Redis                 // 0xa5f4f7-0xa5f4fc `[RCX+0x8]`
        r.Timestamp = CSTLayoutString()        // 0xa5f4f2 CALL 0xa58b80；0xa5f500 `[RDX+8]`=len（写屏障）
        r.Handle = "incr"                      // 0xa5f540 `LEA RSI,[0x10ea53f]` + 0xa5f523 `MOV [RDX+0x18],4`（rodata 直读 b'incr' 4B）
        r.Key = closure.key                    // 0xa5f54b-0xa5f554：[RDX+0x20/0x28]
        dur := time.Since(closure.start)       // 0xa5f591 CALL 0x4d7e20
        r.CostSeconds = float64(dur/1e9) + float64(dur%1e9)/1e9
                                               // 0xa5f5a9 魔法数 0x44b82fa09b5a52cc；0xa5f5c0 IMUL 0x3b9aca00；0xa5f5da [0x1af0e88]=1e9；0xa5f5ea `[RSI+0x48]`
        trace.AppendRedis(closure.opt.Trace, r) // 0xa5f5ef-0xa5f5f6：RAX=[RBX]=opt.Trace（接收者）、RBX=[RBX+8]=opt.Redis，CALL 0xa5d340
    }
}
```
- 与 Del.func1（FUNC-0xa5f120）的机器码形态逐段同构；稳定差异仅两处：Handle 串（0x10ea53f "incr"/4B vs 0x10e993d "del"/3B）与对应长度立即数（4 vs 3）。两闭包的独立存在由源码 defer 各自生成闭包决定。

## 语义段（在 Redis 封装层中的角色）
Incr 操作的追踪上报器：{Timestamp, Handle:"incr", Key, CostSeconds} 追加进 go-lego trace。计数类操作的耗时与键名审计入口。

## 并发面
- 同步执行于 Incr 的 goroutine（直接 CALL），无并发窗口；AppendRedis 内部并发性属 go-lego trace（E4）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Trace 非空闸 | 0xa5f4ca `CMP [RAX],0` |
| Handle "incr" | 0xa5f540 `LEA RSI,[0x10ea53f]` + 0xa5f523 len=4 |
| 1e9 换算组 | 0xa5f5a9/0xa5f5c0/0xa5f5da/0xa5f5ea |
| AppendRedis | 0xa5f5f6 CALL 0xa5d340 |

## 未决问题
1. opt.Redis nil 契约同 Del.func1。

## 证据分级
E1 symtab + rodata（'incr'）；E2 asm 逐坐标（与 Del.func1 差异仅为串地址/长度立即数——该比较为两函数各自 asm 的直接对照）；E3 DB 边；E4 go-lego 符号；E5 trace.Redis 布局交叉。
