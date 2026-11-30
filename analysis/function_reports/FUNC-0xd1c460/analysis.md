# FUNC-0xd1c460 — `log.init`（包级日志缓存 map 初始化）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func init()`（DWARF：app/internal/pkg/log.init(void)） |
| 源位 | /go/src/app/internal/pkg/log/log.go:79（DWARF） |
| 指令数 | 16（entry 0xd1c460，排他端 0xd1c49b，body 59B；function_master.function_size=64（=0x40，pclntab 槽位口径 entry..next entry，含对齐填充），两口径并存） |
| 入边 | DB 入边 0 条——由 Go runtime 经包 inittask 链调用（`app/internal/pkg/log..inittask` @0x21fb000，symtab D，登记本包 init 序列） |
| 出边 | 3 条全 CALL_DIRECT：runtime.makemap_small(0x412de0)@0xd1c46a、runtime.gcWriteBarrier2(0x473cc0)@0xd1c478、morestack_noctxt@0xd1c494 |

## 语义（伪源码重建；反汇编直读，E2）
```go
// log.go:79：var mlog = make(map[string]*zap.Logger)
func init() {
    mlog = make(map[string]*zap.Logger)             // makemap_small @0xd1c46a → RAX
    // 带写屏障存全局：
    if writeBarrier.enabled != 0 {                  // CMP dword [0x22995e0] @0xd1c46f
        gcWriteBarrier2(); *R11 = RAX; *R11+8 = mlog // 0xd1c478-0xd1c487
    }
    mlog = RAX                                      // MOV [0x2262390],RAX @0xd1c48b
}
```
- 写入全局 `app/internal/pkg/log.mlog` @0x2262390（symtab B）——即 log.New 双检锁缓存的 map。
- `mmux`（0x2299110）为零值 sync.Mutex，无需显式 init（BSS 零初始化，推断级：init 体无 mmux 写）。

## Go 专项（§4.2）
- runtime inittask 机制：包级变量初始化被编译器收集为 `..inittask` 函数引用，runtime 串行执行——本函数并发面仅限 init 期单线程。
- makemap_small：小 map 快速分配路径（无 hint）。

## 并发面
- init 由 runtime 串行调度（inittask），无并发；init 完成前任何 New 调用不可达（Go 包初始化顺序保证）。
- 无 P10 候选。

## 未决问题
1. 无未决项；mlog map 的并发使用风险归 log.New（其 P10 候选）。

## 证据分级
E1 symtab（mlog 全局地址、..inittask 存在性）；E2 asm 逐坐标（makemap/写屏障/存全局）；E3 DB 出边 3 条全 DETERMINED。
