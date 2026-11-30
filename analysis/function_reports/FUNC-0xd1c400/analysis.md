# FUNC-0xd1c400 — `log.New.func4`（New 的 defer 解锁闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func New.func4()`（闭包 `func(){ mmux.Unlock() }`；DWARF：closure func(.context)，[partial][error] 标注） |
| 源位 | /go/src/app/internal/pkg/log/log.go:97（DWARF） |
| 指令数 | 21（entry 0xd1c400，排他端 0xd1c443，body 67B；function_master.function_size=96（=0x60，pclntab 槽位口径 entry..next entry，含对齐填充），两口径并存） |
| 入边 | DB 入边 0 条——仅经 New 内构造的 funcval{code=0xd1c400, ctx=&mmux}（[RSP+0x88]/[0x90]，0xd1c1bc/0xd1c1d2）以 open-coded defer 间接调用（New 出口 0xd1c22b/0xd1c36e） |
| 出边 | 2 条全 CALL_DIRECT：sync.(*Mutex).Unlock(0x47ef20)@0xd1c420、runtime.morestack(0x471d40)@0xd1c42b |

## 语义（伪源码重建；反汇编直读，E2）
```go
// defer 体（log.go:97 处 defer 注册，New 返回路径执行）
func New.func4(ctx funcval) {                       // 闭包上下文经 RDX 传入（[RDX+8]=&mmux）
    if g._panic != nil && g._panic.argp == &frame { // 0xd1c40e-0xd1c43b：R12=g._panic；argp==RSP+0x18 → argp=RSP @0xd1c43d
        g._panic.argp = RSP                         // panic 期间 defer 执行的 argp 修正（defer/recover 标准样板）
    }
    mmux.Unlock()                                   // MOV RAX,[RDX+8] @0xd1c417；CALL sync.(*Mutex).Unlock @0xd1c420
}
```
- panic argp 修正保证：若 New 的临界区内 panic 且上层 recover，recover 匹配 frame 正确（deferred call 与 panic.argp 关联），否则 `recover()` 无法捕获。
- 闭包上下文 = `&app/internal/pkg/log.mmux`（0x2299110，由 New 在 [RSP+0x90] 存入 funcval 第二字）。

## Go 专项（§4.2）
- **defer/panic/recover 协同**：本函数是 defer 机制三要素的完整实例——注册（New 中 deferBits+funcval）、argp 修正（panic 传播）、实际解锁副作用。
- 闭包捕获：`&mmux` 单指针，funcval 布局 {F uintptr; prev *Mutex}（24B 内联于 New 栈帧）。

## 并发面
- 无独立并发行为；仅作为 New 临界区退出点执行 Unlock。Unlock 本身线程安全（sync.Mutex）。
- 与 New 的 P10 候选（锁外 map 读）无叠加风险。

## 未决问题
1. 无——函数语义完整闭合。若 New 的 P10 竞争候选成立，本函数不引入新风险（Unlock 在持锁前提下执行）。

## 证据分级
E2 asm 逐坐标（funcval 引用关系由 FUNC-0xd1c0c0 的 0xd1c1bc 交叉印证）；E3 DB 无入边（funcval 间接引用形态）；E5 funcval 双字布局（code/ctx）× New 内构造坐标 × symtab mmux 地址交叉。
