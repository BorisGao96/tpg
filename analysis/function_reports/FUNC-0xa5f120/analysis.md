# FUNC-0xa5f120 — `(*cacheRepo).Del.func1`（Del 的延迟追踪闭包：trace.Redis 记录上报）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func Del.func1()`——编译器生成闭包，无显式形参；捕获 {opt *option, key string, start time.Time}（56B funcval，DWARF noalg.struct @0x101ce8）；DWARF 标注 closure、源行 226 |
| 源位 | redis.go:226（DWARF decl_line 226；Golang function info @0x210f7a0） |
| 指令数 | 85（entry 0xa5f120，排他端 0xa5f28b（末条 `JMP` @0xa5f286 长 5），body 363B=0x16b；function_master.function_size=384（=0x180，pclntab 槽位口径 entry..next entry 0xa5f2a0，含对齐填充），两口径并存已声明） |
| 调用方 | Del @0xa5eee0——两处手动调用（0xa5f042、0xa5f0ac，DB call_edges 记 COMPUTED_CANDIDATE）；funcval 地址经 `LEA RCX,[0xa5f120]`@0xa5ef7a 装配 |
| 出边 | CALL_DIRECT：0xa58b80 go-lego time_parse.CSTLayoutString、0x4d7e20 time.Since、0xa5d340 go-lego trace.(*Trace).AppendRedis、0x473cc0/0x473ca0 gcWriteBarrier2/1（×2 组）、0x471d40 morestack（context 栈检查形态） |

## 语义（伪源码重建；asm+反编译+DWARF trace.Redis 布局一致，E5）
```go
func (closure)() {                             // 闭包槽位：RDX→[+8]=opt、[+0x10/+0x18]=key、[+0x20/0x28/0x30]=time.Time（0xa5f132-0xa5f146 六取）
    if closure.opt.Trace != nil {              // 0xa5f14a `CMP qword [RAX],0x0`（opt.Trace@0）；nil → 直接返回（0xa5f27b）
        r := closure.opt.Redis                 // 0xa5f177/0xa5f17c `[RCX+0x8]`=opt.Redis（*trace.Redis，80B：DWARF @0x10162d）
        r.Timestamp = CSTLayoutString()        // 0xa5f172 CALL CSTLayoutString(0xa58b80)；0xa5f180 `MOV [RDX+8],RBX`（Timestamp.len@8；ptr@0 写屏障包裹）
        r.Handle = "del"                       // 0xa5f1c0 `LEA RSI,[0x10e993d]` + 0xa5f1a3 `MOV [RDX+0x18],3`（rodata 直读 b'del' 3B）
        r.Key = closure.key                    // 0xa5f1cf/0xa5f1d4：[RDX+0x20/0x28]=key.ptr/len（DWARF Key@32 ✓）
        dur := time.Since(closure.start)       // 0xa5f211 CALL time.Since(0x4d7e20)（参数 wall/ext/loc 自闭包恢复）
        r.CostSeconds = float64(dur/1e9) + float64(dur%1e9)/1e9
                                              // 0xa5f229-0xa5f247：魔法数 0x44b82fa09b5a52cc + SAR 0x1c + IMUL 0x3b9aca00(=1e9) 求商/余；
                                              // 0xa5f25a `MOVSD XMM2,[0x1af0e88]`（ELF 直读 float64 1e9）除余数；0xa5f26a `MOVSD [RSI+0x48],XMM0`（CostSeconds@72 ✓）
        trace.AppendRedis(closure.opt.Trace, r) // 0xa5f233 RBX=opt（闭包 opt 槽回读）；0xa5f26f `MOV RAX,[RBX]`=opt.Trace（*Trace，方法接收者）、0xa5f272 `MOV RBX,[RBX+8]`=opt.Redis（实参），CALL 0xa5d340（静态调用 (*Trace).AppendRedis，symtab）
    }
}
```
- 本闭包是 Del 的延迟体：Del 两个出口各手动调用一次（开放编码 defer 形态，闭包栈对象由 Del 装配、funcval 指针 [RSP+0xa8]）。
- CostSeconds 的浮点换算为编译器强度约简：有符号除以 1e9 以乘法逆（0x44b82fa09b5a52cc，SAR 0x1c）+ 校正实现，余数转 double 后除 1e9 常量（0x1af0e88 直读 1000000000.0）——「秒+亚秒」合成，非 Round 精度。
- opt.Trace 与 opt.Redis 的契约：仅判 Trace 非 nil；Redis 直接解引用（Trace 非 nil 而 Redis 为 nil 将崩溃——Del 报告未决项 1）。

## 语义段（在 Redis 封装层中的角色）
Del 操作的 Redis 追踪上报器：向 go-lego trace 系统追加 {Timestamp(CST 时间串), Handle:"del", Key, CostSeconds} 记录。它是本包「写路径追踪」三闭包（del/incr/incrby）之一，Handle 串为本闭包唯一身份标识。

## 并发面
- 闭包在 Del 的 goroutine 内同步执行（非新 goroutine——调用点为直接 CALL），无并发窗口。
- AppendRedis 内部若操作共享 trace 结构，其锁/原子性属 go-lego trace 实现（E4，未展开）；本闭包自身只写 opt.Redis 指向的记录对象（由 Option 注入，所有权模型待上层）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 闭包六段解包 | 0xa5f132-0xa5f146（RDX 间接：opt/key/time） |
| Trace 非空闸 | 0xa5f14a `CMP [RAX],0` |
| Timestamp 装配 | 0xa5f172 CALL 0xa58b80、0xa5f180 写屏障包裹存储 |
| Handle "del" | 0xa5f1c0 `LEA RSI,[0x10e993d]`（rodata 直读 'del'）+ 0xa5f1a3 len=3 |
| 1e9 除法/常量 | 0xa5f229 魔法数、0xa5f240 IMUL 0x3b9aca00、0xa5f25a [0x1af0e88]=1e9(float64) |
| AppendRedis | 0xa5f276 CALL 0xa5d340 |

## 未决问题
1. AppendRedis 之后记录的消费（导出/上报）属 go-lego trace 模块，不在本批。
2. opt.Redis 为 nil 的崩溃契约（同 Del 未决项 1）。

## 证据分级
E1 symtab（CSTLayoutString/AppendRedis/time.Since）+ rodata（'del'、1e9）；E2 asm 逐坐标；E3 DB call_edges 两条候选边（调用点）；E4 go-lego 包符号特征；E5 DWARF trace.Redis 六字段布局与存储偏移逐项吻合（Timestamp@0/Handle@16/Key@32/CostSeconds@72）。
